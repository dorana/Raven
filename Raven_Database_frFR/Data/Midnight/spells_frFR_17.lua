local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "frFR" then return end

local spells = {
["[DNT] Say to Player"] = {
413359,
},
["Angoisse terminale"] = {
413363,
},
["Pisteur de personnage-joueur de Raszageth"] = {
413368,
413369,
},
["Send Event  [DNT]"] = {
413370,
461293,
},
["Salut !"] = {
413371,
417120,
},
["Pleurer à la demande"] = {
413372,
417122,
},
["Plus de rugissements !"] = {
413373,
417126,
},
["Voyons comment vous riez !"] = {
413374,
417127,
},
["Dansons !"] = {
413375,
417128,
},
["[DNT]Tactical Destruction"] = {
413377,
},
["Face Player Area Trigger  [DNT]"] = {
413383,
},
["Surcharge de champ d’immobilisation"] = {
413385,
413386,
413465,
},
["Intermission Missiles to Shadowflame Vial [DNT]"] = {
413391,
},
["Vision véritable"] = {
413394,
},
["Téléportation temporelle vers Dalaran"] = {
413401,
},
["[DNT] Power Stack Test + Credit Tracker (Minor Finds)"] = {
413408,
},
["Drake des Chevaucheurs d’Azeroth"] = {
413409,
},
["[DNT] Ride Urantwo"] = {
413412,
},
["Glyphe des Shath’Yar"] = {
413413,
416125,
416137,
},
["[DNT] Conversation: Q02 Pre-Quest"] = {
413414,
},
["Désassembler"] = {
413418,
},
["Cœur tonnerre"] = {
413419,
},
["Battement tonitruant"] = {
413423,
},
["Renforcer le brevet"] = {
413424,
},
["Hymne ondulatoire"] = {
413426,
},
["Rayon temporel"] = {
413427,
413428,
},
["[DNT] Exit Urantwo"] = {
413435,
},
["Anneau infini"] = {
413436,
},
["Lancement de 3e spé. d’évocateur"] = {
413441,
413484,
},
["Expulsion de somnolence"] = {
413442,
426851,
},
["Gardien de vie"] = {
413443,
423459,
425794,
428983,
428984,
},
["Sables déphasés"] = {
413444,
},
["Invocation de glisseuse de la mort"] = {
413450,
413531,
},
["Détection de Gueule-de-dragon"] = {
413452,
},
["Délai d’Orée de la tempête"] = {
413455,
},
["Onde de malédiction"] = {
413458,
413464,
},
["Téléportation temporelle vers Dun Algaz"] = {
413459,
},
["Valuneï protégée"] = {
413461,
},
["Dé-dynamisation"] = {
413467,
},
["Cumuls"] = {
413478,
442521,
},
["[DNT] Make it Bearable"] = {
413480,
},
["Tranche de vie"] = {
413481,
413577,
420892,
420898,
420915,
420920,
423360,
423361,
423362,
423370,
423455,
423456,
425120,
425214,
},
["Flamme offensive"] = {
413485,
},
["Attache du Rêve"] = {
413486,
413534,
413539,
413540,
413572,
422074,
422076,
422097,
422143,
422147,
422167,
423854,
},
["Chapeau glaciaire"] = {
413490,
},
["Épaulettes glaciaires"] = {
413491,
},
["Attache glaciaire"] = {
413492,
},
["Jambières glaciaires"] = {
413494,
},
["Chaussures glaciaires"] = {
413495,
},
["Casque polaire"] = {
413496,
},
["Spallières polaires"] = {
413497,
},
["Ceinture polaire"] = {
413498,
},
["Jambières polaires"] = {
413499,
},
["Chauffe-pieds polaires"] = {
413500,
},
["Couronne glacécaille"] = {
413501,
},
["Protège-épaules glacécaille"] = {
413502,
},
["Baudrier glacécaille"] = {
413503,
},
["Jambières glacécaille"] = {
413504,
},
["Croquenots glacécaille"] = {
413505,
},
["Camail plaie-de-glace"] = {
413506,
},
["Mantelet plaie-de-glace"] = {
413507,
},
["Sangle plaie-de-glace"] = {
413508,
},
["Jambières plaie-de-glace"] = {
413509,
},
["Pataugeurs plaie-de-glace"] = {
413510,
},
["Épée de guerre de Caer Darrow"] = {
413511,
},
["Dague de Darrow"] = {
413512,
},
["Protecteur de Comté-de-Darrow"] = {
413513,
},
["Berceuse de Mirah"] = {
413514,
},
["Esquille changeante"] = {
413515,
},
["Heaume de puissance rémanente"] = {
413516,
},
["Coiffure de fureur-du-ciel"] = {
413517,
},
["Force de Menethil"] = {
413518,
},
["Scrute-âme"] = {
413519,
},
["Pâture de Minuit"] = {
413520,
},
["Croc de la tisseuse"] = {
413521,
},
["Larme de la veuve"] = {
413522,
},
["Lame d’ombre"] = {
413523,
},
["Édit du croisé racheté"] = {
413524,
},
["[DNT] Hot Potato Vehicle Aura"] = {
413526,
},
["Détortiller"] = {
413529,
413532,
413536,
},
["Grenade à ferraille surchargée"] = {
413530,
},
["[DNT] Check Unstable Essence Casts"] = {
413541,
},
["[DNT] Timeport to Naxxramas"] = {
413549,
},
["[DNT]  Check Unstable Essence Casts"] = {
413551,
},
["Colère de tempête"] = {
413552,
413592,
},
["Lancer la grenade à ferraille surchargée"] = {
413553,
},
["[DNT] Demonic Eyes"] = {
413554,
413598,
413793,
},
["Attirer la cible"] = {
413556,
},
["Mère Esthra suspendue"] = {
413558,
},
["[DNT] Summon Grenade"] = {
413559,
421109,
},
["Publicité de suivi de bot d’IA"] = {
413569,
422131,
422354,
422355,
422356,
422357,
422358,
422359,
422360,
422361,
422362,
423677,
423678,
423679,
424126,
424127,
424129,
424130,
424131,
424133,
424134,
424135,
424533,
424561,
427219,
427220,
427221,
427257,
427562,
429401,
433117,
447082,
454720,
460984,
463694,
1232482,
1241150,
1243920,
1243927,
1244327,
1249713,
1268838,
},
["Create Note [DNT]"] = {
413571,
},
["[DNT] Throw Potato At Rift"] = {
413574,
419786,
},
["[DNT] Throw Potato Select Target"] = {
413575,
},
["Quest Giver [DNT]"] = {
413576,
},
["[DNT] Threatening Roar"] = {
413578,
},
["Grande araignée suspendue"] = {
413581,
},
["Matrice verdoyante"] = {
413587,
418423,
420554,
420563,
423316,
423318,
424842,
425292,
425295,
425296,
426759,
426760,
426761,
427127,
},
["Éjection nocive"] = {
413588,
413590,
},
["Réflexion sur la pierre de vœu"] = {
413595,
},
["[DNT] Heat Wave"] = {
413599,
},
["Plus d’eau"] = {
413601,
413707,
},
["Arrêt de l’eau"] = {
413602,
},
["Connexion d’essence"] = {
413608,
413610,
415184,
},
["Malédiction intemporelle"] = {
413618,
413619,
413620,
413621,
},
["Rapporter les pages"] = {
413625,
},
["Ardenthal"] = {
413645,
413646,
},
["[DNT] Extra Action Blocker Aura"] = {
413647,
},
["[DNT] Hot Potato Time Rift Aura"] = {
413649,
},
["[DNT] Time Rift Ping"] = {
413650,
},
["[DNT] Time Rift Impact"] = {
413653,
},
["Effet d’écran de faille temporelle"] = {
413656,
},
["Chromiestase"] = {
413657,
414262,
417460,
},
["Time Rift Spawn FX"] = {
413661,
417614,
417615,
},
["Time Rift Spawn FX (Large)"] = {
413662,
},
["Time Rift Spawn FX (Extra Large)"] = {
413663,
},
["Time Rift Spawn FX (Huge)"] = {
413665,
},
["Fabrication de grappin"] = {
413666,
},
["Tic-tac !"] = {
413667,
},
["Ranger le grappin"] = {
413668,
},
["Augmentation Evoker NPC Booster"] = {
413669,
},
["[DNT] Capacitor Charge"] = {
413675,
},
["[DNT] Control Panel Stacks Up"] = {
413678,
},
["[DNT] Capacitor Ping On"] = {
413680,
},
["[DNT] Capacitor Ping Off"] = {
413681,
},
["Condensateur de coups"] = {
413682,
},
["Create Smelly Cheese  [DNT]"] = {
413691,
},
["[DNT] Control Panel Stacks Down"] = {
413696,
},
["Piégé dans le temps !"] = {
413699,
413705,
413706,
417136,
},
["Lancer les jouets"] = {
413703,
413704,
414056,
},
["Widget Icons - Fire [DNT]"] = {
413708,
},
["[DNT]  Summon Rotpaw"] = {
413709,
},
["Fragment paracausal de Seschenal"] = {
413710,
413711,
414838,
418896,
},
["[DNT] Hadwin Reacts to  Rotpaw Death"] = {
413713,
},
["[DNT] Update Phase Shift"] = {
413714,
},
["Décomposition entravante"] = {
413717,
418550,
},
["[DNT] Shades of Scarlet Guardian"] = {
413718,
},
["[DNT] Shades  of Scarlet Guardian"] = {
413719,
},
["[DNT] Kill Credit: Speak to Fearful Crusader"] = {
413721,
},
["[DNT] Gear Distributed"] = {
413723,
},
["Distribuer l’équipement"] = {
413724,
},
["[DNT] Kill Credit: Crusader Fades Away"] = {
413725,
},
["[DNT] Kill Credit: Speak to Dathrohan"] = {
413726,
},
["[DNT] Kill Credit: Dathrohan Fades Away"] = {
413727,
},
["[DNT] Travard goes to HQ"] = {
413728,
},
["[DNT] Kill Credit: Speak to Suzannah"] = {
413729,
},
["[DNT] Kill Credit: Suzannah Fades Away"] = {
413730,
},
["Induction observée"] = {
413731,
},
["[DNT]Lava Wave"] = {
413732,
},
["Lâcher la clé à molette"] = {
413734,
},
["Confluence de ligne temporelle"] = {
413737,
413809,
413810,
416888,
417482,
419379,
419380,
419383,
421080,
1291696,
1291697,
},
["Persuasion nérubienne"] = {
413738,
},
["Lame de pouvoir impie"] = {
413739,
},
["Hache des os fracassés"] = {
413740,
},
["Le rote-peste"] = {
413741,
},
["Brassards de vengeance"] = {
413742,
},
["Gemme des Nérubiens"] = {
413743,
},
["Le dernier rêve"] = {
413744,
},
["Cage thoracique d’assemblage en plaques"] = {
413745,
},
["Lame du séraphin déchu"] = {
413746,
},
["Manchettes de l’âme moissonnée"] = {
413747,
},
["Cœur algide enchâssé"] = {
413748,
},
["Le visage du destin funeste"] = {
413749,
},
["Héraut de mort"] = {
413750,
},
["Regard glacé du wyrm de givre"] = {
413751,
},
["Regard algide du wyrm de givre"] = {
413752,
},
["Aube du décès"] = {
413753,
},
["Robe longue nécrotique"] = {
413754,
},
["Gantelets de l’Implacable"] = {
413755,
},
["Bottes de déplacement"] = {
413756,
},
["Pari de la mort"] = {
413757,
},
["Ceinture du mentor"] = {
413758,
},
["Servobras remplacé"] = {
413759,
},
["Semelles perdues de Lucien"] = {
413761,
},
["[DNT] Controller Aura"] = {
413762,
},
["Modificateur de menace de tank"] = {
413765,
},
["Technique passive défensive générale – Plaques"] = {
413766,
463152,
1223210,
1226381,
},
["Retrouver Chromie"] = {
413770,
},
["Création de portail : temple de l’Ordre"] = {
413773,
},
["Création de portail : Repos de Galakrond"] = {
413774,
},
["Création de portail : Empire noir"] = {
413775,
},
["Voile de magie interdite"] = {
413788,
},
["[DNT] Kill Credit: Talthis and Valunei Through Portal"] = {
413789,
},
["[DNT] Charged Aura"] = {
413790,
},
["[DNT] Pylon Explosion Ping"] = {
413791,
},
["[DNT] Kill Credit: Thomas Turn-In Ready"] = {
413794,
},
["[DNT] RTC - MRC"] = {
413795,
},
["[DNT] Kill Credit: Hadwin and Nolaki Through Portal"] = {
413796,
},
["[DNT] Kill Credit: Travard Through Portal"] = {
413799,
},
["[DNT] Terrified Shade Conversation 01"] = {
413801,
},
["[DNT] Terrified Shade Conversation 02"] = {
413802,
},
["Bulle guérisseuse"] = {
413804,
},
["Forme de requin redoutable"] = {
413805,
},
["Mâchouille redoutable"] = {
413806,
413807,
},
["[DNT] Whisper to Player"] = {
413812,
},
["Saper l’énergie"] = {
413813,
},
["[DNT] Terrified Shade Conversation 03"] = {
413820,
},
["[DNT] Mad Shade Conversation 01"] = {
413821,
},
["[DNT] Berserk Energy"] = {
413822,
},
["[DNT] Antlered Skull"] = {
413823,
},
["Céréales pestiférées"] = {
413824,
},
["Pterreurdactyle écarlate"] = {
413825,
},
["(DNT) Channel: Void Ray"] = {
413826,
},
["Griffon du port"] = {
413827,
},
["Récolte de céréales"] = {
413828,
},
["Impact sinueux"] = {
413829,
417532,
},
["Voyage en cours"] = {
413832,
418261,
418264,
424382,
},
["Conversion de flamme"] = {
413840,
417840,
420056,
427135,
},
["Carrying Papers [DNT]"] = {
413842,
},
["Cancel Conversations [DNT]"] = {
413844,
1249955,
1282925,
1282927,
1282929,
1282938,
},
["Fire Conversation 01 [DNT]"] = {
413845,
},
["[DNT] Zul - Area Trigger"] = {
413846,
},
["Time Signature - Start Coffee Conversation [DNT]"] = {
413847,
},
["[DNT] Oil Puddle Visual"] = {
413849,
},
["Emplacement menacé"] = {
413855,
415441,
415471,
415487,
415538,
},
["Time Signature - Start Five-Eon Energy Conversation [DNT]"] = {
413856,
},
["Time Signature - Start Eonized Latte Conversation [DNT]"] = {
413857,
},
["[DNT] Start Escape"] = {
413858,
},
["Morchiestatut"] = {
413859,
},
["Nettoyer la flaque de naphte"] = {
413862,
},
["Time Displaced Titanic Device 001 [DNT]"] = {
413863,
},
["Time Displaced Titanic Device 002 [DNT]"] = {
413864,
},
["Time Displaced Titanic Device 003 [DNT]"] = {
413865,
},
["[DNT] Oil Puddle - Control Aura"] = {
413866,
},
["[DNT] Summon Oil Creature"] = {
413867,
},
["[DNT] Oman Teleport Wrapper"] = {
413868,
},
["Révéler un parchemin ancien"] = {
413869,
413906,
},
["(DNT) Eyes of N'zoth"] = {
413870,
},
["Regen IA / Crit"] = {
413873,
420130,
420181,
430779,
458019,
},
["Pluie toxique"] = {
413875,
413885,
413887,
413888,
413947,
1300709,
1300710,
1300711,
1300712,
1300713,
1307316,
1307317,
1307318,
},
["Identifier un casque"] = {
413876,
},
["Identifier des épaulettes"] = {
413877,
},
["Identifier un plastron"] = {
413878,
},
["Identifier des brassards"] = {
413879,
},
["Identifier des gantelets"] = {
413880,
},
["Identifier une ceinture"] = {
413881,
},
["Identifier des jambières"] = {
413882,
},
["Identifier des bottes"] = {
413883,
},
["Mur de flamme"] = {
413891,
413892,
413893,
413894,
},
["Chef de groupe"] = {
413899,
},
["Mantelet glacial singulier"] = {
413903,
},
["Robot moissonneur animé"] = {
413907,
},
["Chronoportail vers le Bastion de Tyr"] = {
413908,
418278,
},
["Coup de tête de Bravoure"] = {
413909,
},
["Party Imp Burning Rush [DNT]"] = {
413911,
},
["Diablotin fêtard"] = {
413912,
413913,
},
["Ruée ardente de madame Ombre"] = {
413914,
},
["Teleport to Current Target [DNT]"] = {
413915,
},
["[DND] Camera Flash"] = {
413916,
},
["Conversation Aura: Talk/Point/Question/Yes/No/ [DNT]"] = {
413917,
},
["Octroyer Bravoure"] = {
413918,
},
["Extraction d’essence perdue dans le temps"] = {
413920,
},
["Killed Fel Illidan [DNT]"] = {
413921,
414246,
},
["Party Hat[DNT]"] = {
413926,
},
["[DND] On Quest Complete"] = {
413929,
},
["[DNT] To the Black Empire Timeway"] = {
413930,
},
["[DNT] Kick Bot"] = {
413933,
},
["Barrage de fracasse-pierre"] = {
413943,
},
["Minor Find - Excavation Area Trigger [DNT]"] = {
413945,
},
["[DNT] Jaina Wand"] = {
413946,
},
["[DNT] Clue Spot - Spawn Spell"] = {
413948,
415550,
415890,
416295,
416359,
416632,
418368,
418701,
421549,
},
["Mécaniquement actif"] = {
413951,
},
["Ennui mortel"] = {
413958,
},
["Pousser doucement"] = {
413960,
},
["Burning Shader [DNT]"] = {
413963,
},
["[DNT] Subjugator Subjugate Demon Push"] = {
413971,
},
["Réceptacle d'essence"] = {
413973,
414513,
414514,
414515,
414895,
414896,
},
["Cancel Bunny Visual [DNT]"] = {
413974,
},
["Soul Despawn Visual"] = {
413980,
},
["[DNT] Kill Credit: First Black Empire Conversation"] = {
413985,
},
["Eye of Kilrogg Aura Cancel [DNT]"] = {
413988,
},
["Transactions mutuellement bénéfiques"] = {
413989,
},
["Arrachage de flagellant terminé"] = {
413990,
},
["[DNT] Dummy Aura - Combat Phase"] = {
413998,
},
["Time Rift Opens [DNT]"] = {
414002,
},
["Plante arrachée"] = {
414005,
416826,
430465,
430466,
454771,
},
["[DNT] Kill Credit: Valunei & Iriska Black Empire Conversation"] = {
414006,
},
["[DNT] Magnifying Glass Visual"] = {
414008,
},
["Gain d’indice juteux"] = {
414021,
414023,
414027,
414034,
415600,
415601,
415602,
415607,
415912,
415913,
415915,
415916,
416312,
416313,
416314,
416315,
416475,
416477,
416478,
416480,
416668,
416669,
416671,
416672,
418393,
418394,
418395,
418396,
418706,
418707,
418708,
418709,
421553,
421555,
421589,
421590,
},
["Café de deuil"] = {
414024,
},
["Altar of Storms Teleport Return [DNT]"] = {
414025,
},
["Temps errant"] = {
414031,
414032,
414033,
421012,
},
["Sillage de la terre"] = {
414035,
},
["Lancer Irion"] = {
414043,
414054,
},
["Tenir le Dragonnet Irion"] = {
414045,
},
["(DNT) Darkmoon Faire - Madam Shadow's Stagecoach (MA)"] = {
414048,
},
["Inspection de l’indice"] = {
414051,
414733,
414735,
415788,
415981,
416305,
416348,
416622,
418362,
418712,
418713,
418714,
430539,
430541,
430903,
430904,
430925,
430926,
430937,
430938,
430945,
430946,
1284819,
},
["(DNT) Kill Credit: Leave the City (MA)"] = {
414052,
},
["(DNT) Darkmoon Faire Teleport - Periodic Trigger"] = {
414058,
},
["[DNT] Kill Credit: Iriska Illusion Dispelled"] = {
414063,
},
["Aube glorieuse"] = {
414065,
461246,
},
["Absence temporelle"] = {
414069,
419450,
},
["[DNT] Valunei vs Iriska"] = {
414072,
},
["Sentence de la Lumière"] = {
414073,
},
["Flamboiement brûlant"] = {
414078,
414189,
},
["Desecrate Cloth Item (DNT)"] = {
414089,
},
["Desecrate Leather Item (DNT)"] = {
414092,
},
["Desecrate Mail Item (DNT)"] = {
414093,
},
["Desecrate Plate Item (DNT)"] = {
414094,
},
["Profanation avec étoffe maudite"] = {
414097,
},
["Profanation avec cuir dépéri"] = {
414098,
},
["Profanation avec écailles flagellées"] = {
414099,
},
["Profanation avec métal de non-mort"] = {
414100,
},
["Motte fongique"] = {
414101,
},
["Masse fongique"] = {
414102,
},
["Coiffe de réflexion élaborée"] = {
414103,
},
["[DNT] Dowsing - Concord Observatory"] = {
414104,
},
["Purification de casque"] = {
414105,
},
["Purification d’épaulières"] = {
414106,
},
["Purification de plastron"] = {
414107,
},
["Purification de brassards"] = {
414108,
},
["Purification de gantelets"] = {
414109,
},
["Purification de ceinture"] = {
414110,
},
["Purification de jambières"] = {
414111,
},
["Purification de bottes"] = {
414112,
},
["Jugement juste"] = {
414113,
},
["Checkpoint 1 [DNT]"] = {
414115,
},
["Checkpoint 2 [DNT]"] = {
414116,
},
["Checkpoint 3 [DNT]"] = {
414117,
},
["Checkpoint 4 [DNT]"] = {
414118,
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
["Lumière intarissable"] = {
414127,
414133,
461244,
461499,
},
["Gain de morceaux d’indice"] = {
414128,
414129,
414130,
414331,
415775,
415776,
415777,
415972,
415974,
415976,
416301,
416302,
416303,
416343,
416345,
416346,
416623,
416624,
416625,
418363,
418364,
418365,
418690,
418691,
418692,
421561,
421563,
421564,
},
["Libération d’Adamanthia"] = {
414134,
414137,
},
["Projectile de terre fouisseur"] = {
414135,
},
["Radiance scintillante"] = {
414139,
461245,
1241805,
1241866,
},
["[DNT] TRAIN IF NEEDED"] = {
414142,
},
["Ombres étouffantes"] = {
414144,
420472,
422806,
422811,
424728,
425581,
431293,
431294,
},
["Vol de la tempête"] = {
414145,
417048,
417335,
},
["10.1.5 Warlock Expansion - A Dark Summons Push - Alliance (NJS)"] = {
414146,
},
["[DNT] Flamethrower Turret Control Aura"] = {
414147,
},
["Racine paraside"] = {
414148,
},
["[DNT] Lava Beam Main Aura Caster - Direction+"] = {
414149,
},
["[DNT] Flame Jet Periodic Aura"] = {
414150,
},
["[DNT] Rotate+"] = {
414151,
},
["[DNT] Flame Jet Area Trigger"] = {
414153,
},
["Time Rift Death FX"] = {
414156,
},
["Lancer le Dragonnet Irion"] = {
414157,
},
["[DNT] Flame Jet Area Trigger - Rotated 90"] = {
414159,
},
["[DNT] Flame Jet Periodic Aura - Rotated 90"] = {
414160,
},
["[DNT] Flamethrower Explosion"] = {
414163,
},
["[DNT] Rotate-"] = {
414165,
},
["[DNT] Lava Beam Main Aura Caster - Direction-"] = {
414166,
},
["Courroux de l’Incarnation"] = {
414167,
414171,
414172,
414174,
},
["Time Rift Despawn FX"] = {
414168,
},
["Aube"] = {
414170,
414176,
},
["Oblitération cataclysmique"] = {
414177,
414182,
414183,
414184,
414205,
414241,
414243,
414285,
414482,
414483,
414652,
},
["Transcendance de ligne temporelle"] = {
414178,
414293,
417384,
417385,
},
["Poussée onirique montante"] = {
414194,
418560,
421783,
422114,
},
["Lâcher la batterie chargée"] = {
414201,
},
["Spawn Titan Disc [DNT]"] = {
414202,
414209,
},
["Soleil montant"] = {
414204,
461250,
1277651,
},
["Protecteur de collectionneur"] = {
414210,
},
["Le Cœur de la montagne"] = {
414212,
414223,
},
["[DNT] Destroy Creature"] = {
414215,
},
["Confluence des voies temporelles"] = {
414216,
},
["[DNT] Explode - Missile"] = {
414218,
},
["Préhenseurs d’ombracine"] = {
414219,
},
["Destroy Whistle [DNT]"] = {
414220,
},
["Spawn Mechanized Item [DNT]"] = {
414221,
414222,
},
["[DNT] Explode - Transform"] = {
414224,
},
["[DNT] Summon Bolts"] = {
414225,
},
["[DNT]Cancel Black Whelp Intro Conversation"] = {
414227,
},
["Ebyssian Dummy Nuke"] = {
414229,
},
["Téléportation à l’Œil d’Ysera"] = {
414231,
414233,
414236,
},
["(DNT) Darkmoon Faire Teleport - Periodic Trigger - Org"] = {
414232,
},
["Rêves cendrés"] = {
414235,
414239,
414244,
414248,
},
["[DNT] Q03 - Small Clue Line Ping"] = {
414237,
},
["[DNT] Q03 - Clue Line Ping"] = {
414240,
},
["Blizzard [DNT]"] = {
414247,
},
["Préhenseurs sombracine"] = {
414250,
},
["Grappling Hook [DNT]"] = {
414251,
},
["Spawn Murloc alexstrasza [DNT]"] = {
414252,
},
["Données initiales - Génération de créature victime de mal temporel"] = {
414258,
},
["Chronoportail vers Tanaris"] = {
414260,
},
["Chronoportail depuis Tanaris"] = {
414261,
},
["Suppression de Chromiestase"] = {
414263,
},
["Origine du Rêve cendré"] = {
414264,
},
["[DNT] Periodic Fire the Missiles"] = {
414265,
},
["10.1.5 Warlock Expansion - A Dark Summons Push - Horde (NJS)"] = {
414270,
},
["[PH] Calibrate Thinking Hat"] = {
414272,
415588,
},
["Main de la divinité"] = {
414273,
1242008,
},
["[DNT] Tint Aura - Blue"] = {
414274,
},
["[DNT] Thomas Ghostly Cosmetic"] = {
414275,
},
["Flamme stimulante"] = {
414279,
414282,
414284,
414286,
},
["[DNT] Ride Vehicle - Invisible Man"] = {
414283,
},
["10.0.7 Intro / 10.1.0 Intro Quest Launch"] = {
414287,
},
["[DNT] Grasp Family Clones"] = {
414295,
},
["Rock Transformation [DNT]"] = {
414296,
},
["Dérouler"] = {
414303,
414304,
414305,
},
["Moissonneur Rémi invoqué – Abandon du véhicule"] = {
414313,
},
["Bâton d'outrepassement de bombe d'urgence"] = {
414314,
},
["Loup de guerre blanc"] = {
414316,
},
["Rôtisseur d’insectes"] = {
414317,
414318,
},
["Idole sur la tête"] = {
414320,
},
["Direction d’idole"] = {
414322,
},
["Griffon noir vorace"] = {
414323,
},
["Albatros à palmes dorées"] = {
414324,
418938,
},
["[DNT] Create Quest Item"] = {
414325,
},
["Dragon gangrorage"] = {
414326,
418941,
},
["Chien de soufre"] = {
414327,
},
["Mastodonte perfectionné"] = {
414328,
418890,
},
["Vainqueur lié au Fléau"] = {
414334,
},
["Saut de Rémi"] = {
414335,
414344,
},
["Lames trempées"] = {
414336,
414339,
414340,
414342,
},
["Idole d’Ohn’ahra"] = {
414338,
459700,
},
["Lâcher le bâton de déclenchement de bombe en cas d’urgence"] = {
414341,
},
["Interagir (utiliser le propulseur pour gagner le pont du Brûleciel)"] = {
414345,
},
["Interagir (utiliser le propulseur pour gagner le pont du navire de la Horde)"] = {
414348,
},
["[DNT] Quest Credit"] = {
414352,
},
["Atterrissage de saut de Rémi"] = {
414354,
},
["[DNT] Doomsday Device - Control Aura"] = {
414355,
},
["Posture du couteau et de l’épée"] = {
414357,
},
["[DNT] Doomsday Device Expoision Aura"] = {
414358,
},
["Soulèvement d’élémentaire"] = {
414359,
},
["ShowOff(Shadow)>Applaud [DNT]"] = {
414360,
},
["Conversation Aura: Talk/Question/Exclaim/ShowOff(Shadow) [DNT]"] = {
414361,
},
["[DNT] Lightning Orb Attack"] = {
414362,
},
["[DNT] Lightning Orb Aura"] = {
414364,
},
["[DNT] Summon Raygun"] = {
414366,
},
["Tourment rassemblé"] = {
414367,
414371,
},
["[DNT] Despawn Family Clones"] = {
414373,
414471,
},
["Sol perforé"] = {
414375,
414376,
},
["Rusziona"] = {
414377,
},
["Pierre de Vol de tempête résonnante"] = {
414380,
},
["Oman Letter Quest Push [DNT]"] = {
414384,
},
["Griffon corrompu"] = {
414386,
},
["Télécommande"] = {
414394,
459652,
},
["[DNT] Timeport to Val'sharah"] = {
414395,
},
["Cosmetic Aura: Book Creature [DNT] - Fade Out"] = {
414402,
414404,
},
["[DNT] Dowsing - Dragonskull Cave"] = {
414405,
},
["Vague rafraîchissante"] = {
414409,
414410,
},
["[DNT] Slow Up Jump Test"] = {
414413,
414418,
414432,
414441,
424672,
424676,
424681,
425185,
},
["Interact with Jetpack [DNT]"] = {
414414,
},
["Courge-grappin"] = {
414415,
414417,
},
["Sarbacane à bulles"] = {
414419,
414636,
424612,
424636,
},
["[DNT] Slow Up Jump Test - fall to ground"] = {
414421,
424677,
425186,
},
["Off the Page Despawn Visual"] = {
414423,
414517,
},
["Lance suppurante"] = {
414425,
414426,
414427,
414572,
414888,
424663,
424664,
425414,
426155,
426185,
426202,
426263,
427230,
427269,
},
["Belastrasza"] = {
414428,
},
["[DNT] Spellvis for Pitted Blade"] = {
414429,
},
["Droiture rayonnante"] = {
414443,
414444,
414445,
414448,
414450,
},
["[DNT] Summon Hostile Elemental"] = {
414453,
415415,
417203,
419317,
427703,
},
["Branchies dentelées"] = {
414466,
},
["Bombe à encre verte"] = {
414468,
},
["Surface de distribution de frappe"] = {
414473,
},
["Contrebande de la Flamme fracturée"] = {
414474,
},
["Mode affichage de malefeu"] = {
414475,
},
["Mode Générateur de tunnel spatiotemporel"] = {
414477,
},
["[DNT] Firehurts Display Mode - Summon"] = {
414484,
},
["Killed HvA Varian [DNT]"] = {
414487,
},
["[DNT] Soulstone Cosmetic"] = {
414490,
414495,
},
["Feux d’artifice de malefeu"] = {
414491,
},
["Explosion de malefeu"] = {
414492,
},
["Présence préoccupante"] = {
414501,
414505,
},
["[DNT] Kill Shade on Removal"] = {
414518,
},
["Marque de Fyr’alath"] = {
414532,
417443,
417457,
417630,
422805,
},
["Barrage craquepierre"] = {
414535,
414580,
414581,
414582,
414583,
414604,
414605,
414625,
414656,
416717,
416718,
416720,
},
["Rugissement de douleur"] = {
414544,
414545,
},
["[DNT] Tracking Quest: Forsaken Heritage"] = {
414546,
},
["[DNT] Tracking Quest: Night Elf Heritage"] = {
414550,
},
["Métronographe de Melly"] = {
414551,
},
["Craquepierre"] = {
414552,
},
["Invocations flamboyantes"] = {
414558,
414561,
},
["Adamanthia - Conséquences"] = {
414563,
416033,
},
["Étoffe maudite"] = {
414564,
},
["Cuir dépéri"] = {
414565,
},
["Écailles flaellées"] = {
414566,
},
["Métal de non-mort"] = {
414567,
},
["Nettoyage d’Adamanthia"] = {
414568,
},
["Artifact Transformation [DNT]"] = {
414571,
415390,
417155,
417977,
419255,
427414,
427497,
428183,
428441,
},
["Sumac vénéneux"] = {
414579,
},
["Traînée de fleurs"] = {
414584,
414587,
414588,
424618,
},
["Boule de lave"] = {
414586,
},
["Frappes chargées de foudre"] = {
414589,
414591,
},
["Passeurs d’arme à gauche"] = {
414590,
},
["Riverbed - Clear All + Despawn [DNT]"] = {
414594,
},
["Nuée toxique"] = {
414595,
},
["[DNT] Thorny Vine Visual"] = {
414596,
},
["Ailes fondues"] = {
414603,
414606,
414608,
},
["Vitesse de recharge"] = {
414611,
},
["Bannière de combat"] = {
414612,
},
["Apprentissage d’Iggy"] = {
414631,
},
["Entièrement poussiéreux"] = {
414633,
415022,
},
["Modérément poussiéreux"] = {
414637,
415101,
},
["Catcher 1 [DNT]"] = {
414638,
414639,
447436,
1255576,
1255578,
},
["Generic Ride Aura Seat 1 - 1000 yard range"] = {
414640,
},
["À peine poussiéreux"] = {
414641,
415103,
},
["Generic Ride Aura Seat 2 - 1000 yard range"] = {
414643,
},
["Generic Ride Aura Seat 3 - 1000 yard range"] = {
414645,
},
["Generic Ride Aura Seat 4 - 1000 yard range"] = {
414646,
},
["Empowering [DNT]"] = {
414648,
414649,
},
["Un froid glacial"] = {
414658,
414659,
},
["Barrière de masse"] = {
414660,
},
["Frappe poissonneuse"] = {
414665,
},
["Fournitures trouvées"] = {
414667,
414682,
},
["Potion de mana d’Arathor"] = {
414668,
},
["S’équiper d’une championne en vrai-argent"] = {
414669,
414670,
},
["[DNT] Tint Aura - Frozen - Blue"] = {
414672,
},
["Invocation de courge géante"] = {
414674,
414676,
429477,
429478,
},
["Score Area Trigger"] = {
414675,
},
["[DNT] Area Trigger Enter Spell - Summon Clone"] = {
414681,
},
["Attacher la courge géante"] = {
414685,
},
["[DNT] Player Clone"] = {
414688,
1261929,
1261930,
},
["[DNT] Player Clone - Reverse Cast"] = {
414690,
},
["[DNT] Frozen Time Rift Spawn - No Missile"] = {
414699,
},
["Rouage-o-mètre"] = {
414701,
},
["Focalisation bénie"] = {
414708,
},
["Killed Black Empire Boss [DNT]"] = {
414709,
},
["[DNT] Clone Summoned"] = {
414710,
},
["[DNT] Ping Lysander and Arko'narin in Stormwind"] = {
414712,
},
["Zéphyrs de la poussée onirique"] = {
414731,
},
["Plateforme de saut fongique"] = {
414744,
414745,
414746,
414781,
414797,
414997,
416776,
1269267,
1282870,
1282872,
},
["[DNT] 20% Ping"] = {
414749,
},
["[DNT] 40% Ping"] = {
414750,
},
["[DNT] 60% Ping"] = {
414752,
},
["[DNT] 80% Ping"] = {
414753,
},
["Heurt de scories"] = {
414758,
414761,
414765,
},
["[DNT] Player Clone - Dracthyr"] = {
414759,
},
["Copieusement poussiéreux"] = {
414767,
415088,
},
["Appel d’infernaux"] = {
414768,
},
["Tourment caustique"] = {
414770,
},
["Supplice lancinant"] = {
414777,
414834,
},
["[DNT] Research Familiar - Transfer Info"] = {
414788,
414790,
},
["Magnamite en fusion"] = {
414793,
414794,
414795,
},
["Channel [DNT]"] = {
414798,
472042,
},
["Elemental Energize Ping - Minor Finds [DNT]"] = {
414804,
},
["Elemental De-Energize Ping - Minor Finds [DNT]"] = {
414805,
},
["[DNT] Channel to Minor Find"] = {
414807,
},
["Souffle de citrouille"] = {
414817,
414820,
414839,
414841,
414842,
414843,
414844,
414851,
},
["Don de l’arbrisseau de vie"] = {
414819,
418783,
},
["[DNT] Summon Collider"] = {
414821,
414822,
416764,
},
["Transform: Visage -> Dragon (Vyranoth) [DNT]"] = {
414833,
414835,
419533,
419534,
},
["[DNT] Quest Launch"] = {
414840,
},
["Transform: Visage -> Dragon (Fyrakk) [DNT]"] = {
414845,
414846,
},
["[DNT] Suffusion Camp Complete"] = {
414847,
},
["Aura de torche"] = {
414848,
424115,
},
["Monnaie de finale"] = {
414849,
416275,
},
["Masquer le nom"] = {
414853,
},
["Fragment paracausal de Sulfuras"] = {
414856,
414857,
414858,
418894,
},
["Effet"] = {
414859,
},
["Invocation d’Expert"] = {
414861,
},
["Saut fongique"] = {
414862,
422351,
},
["Boffins Following Player [DNT]"] = {
414863,
},
["Choc de Sulfuras"] = {
414864,
},
["Impact de Sulfuras"] = {
414865,
},
["Décharge de Sulfuras"] = {
414866,
},
["Torch Aura (beam)"] = {
414868,
},
["Flagellant caché"] = {
414871,
},
["Fragment paracausal de Val’anyr"] = {
414872,
418892,
},
["Bénédiction des rois éternels"] = {
414873,
},
["Toucher de fragment de Val’anyr"] = {
414875,
414912,
},
["Torch Aura (Energized)"] = {
414876,
},
["Evoker Augmentation 10.1 Class Set 2pc"] = {
414877,
},
["Evoker Augmentation 10.1 Class Set 4pc"] = {
414878,
},
["Darkmoon Faire Teleport - Phineas [DNT]"] = {
414879,
},
["Regard ardent de Fyrakka"] = {
414885,
},
["[DNT] Ruska Ping - Artifact Found"] = {
414886,
},
["[DNT] Ruska Ping - Monster Found"] = {
414889,
},
["[DNT] Ruska Ping - Rock Found"] = {
414890,
},
["BIG Bunny Visual [DNT]"] = {
414894,
},
["[DNT] Ruska Ping - Unique Find Unearthed"] = {
414897,
},
["Tonneau détonant"] = {
414910,
},
["Impulsion de détection de personnage-joueur"] = {
414911,
417451,
430364,
461768,
1216234,
},
["[DNT] Q07b - Despawn Clone"] = {
414927,
},
["Fragment paracausal de Marteau-du-Destin"] = {
414928,
418898,
},
["Q03 - Abandon"] = {
414930,
},
["Conversation - Quête de Ferronus 01"] = {
414931,
},
["Princesse Vorquistrasza"] = {
414934,
416679,
},
["Frappe funeste"] = {
414935,
},
["Chocs martiaux"] = {
414936,
414951,
},
["Killed Mite Event [DNT]"] = {
414941,
},
["Parure illusoire : rêves"] = {
414946,
414947,
},
["[PH] Torch Area Trigger (locked object)"] = {
414948,
},
["Torch Aura (beam) Locked Object"] = {
414954,
},
["Frappe royale"] = {
414955,
},
["[DNT] Niffen Wagon - Full, Meat"] = {
414956,
},
["[DNT] Hologram Aura"] = {
414958,
1225831,
1259857,
},
["Épines de flamme"] = {
414959,
},
["[DNT] Travard Returns"] = {
414960,
},
["[DNT] Summon Hologram"] = {
414961,
},
["Zhusadormu"] = {
414962,
},
["[DNT] Hologram Rotation"] = {
414963,
},
["[DNT] Ping Hologram Projector"] = {
414964,
},
["Champication"] = {
414965,
414987,
415298,
415366,
},
["Fragment paracausal d’Azzinoth"] = {
414968,
418899,
},
["Rêve du printemps"] = {
414969,
},
["Onde déplacée dans le temps"] = {
414970,
},
["[DNT] Test Glide Events Relative to Max Velocity Mod"] = {
414971,
},
["Zalethgos"] = {
414973,
},
["Racines brûlantes"] = {
414974,
417660,
417662,
417663,
418654,
422614,
},
["Rage d’Azzinoth"] = {
414976,
},
["Feux d’Azzinoth"] = {
414977,
417468,
},
["Onde invisible déplacée dans le temps"] = {
414978,
},
["Killed Titan Boss [DNT]"] = {
414984,
},
["Écu onirique de dragonnet enchanté"] = {
414985,
},
["Faux-bourdon royal"] = {
414986,
},
["Écu onirique de wyrm enchanté"] = {
414988,
},
["Écu onirique d’Aspect enchanté"] = {
414989,
},
["Posidriss"] = {
414991,
},
["Courroux brûlant"] = {
414992,
422696,
423259,
424771,
},
["Orbe aspergeant"] = {
414998,
414999,
415000,
415017,
415145,
417269,
},
["Fragment paracausal de Deuillegivre"] = {
415006,
418897,
},
["Marche de la vigne"] = {
415009,
415011,
415047,
},
["Mangeur d'âmes"] = {
415010,
},
["Posture de l’épée"] = {
415020,
},
["[DNT]Aurantia Summon Zone Aura Version"] = {
415026,
},
["[DNT]Aurantia Maintain Guardian Zone Aura Version"] = {
415027,
},
["[DNT]Ping Aurantia for Guardian"] = {
415030,
},
["Major Find Excavation Area Trigger [DNT]"] = {
415031,
416223,
417370,
},
["Forme de liche"] = {
415033,
415133,
415170,
},
["Répit froid"] = {
415035,
},
["Eternus Explained [DNT]"] = {
415039,
},
["Toucher de liche"] = {
415052,
},
["Elemental Energize Ping [DNT}"] = {
415053,
},
["Kill Credit Timer [DNT]"] = {
415056,
415418,
417196,
417236,
417247,
420970,
427574,
430663,
472257,
},
["[DNT]Incense Brew Accept Aura"] = {
415060,
},
["[DNT]Cancel Incense Brew Aura"] = {
415061,
},
["[DNT]Cancel Incense Herbs Aura"] = {
415064,
},
["[DNT]Cancel Incense Crystals Aura"] = {
415065,
},
["[DNT]Cancel All Incense Auras"] = {
415067,
},
["[DNT]Incense Slime Mix In Kill Credit"] = {
415074,
},
["Fouilles commencées !"] = {
415075,
},
["Posture de la hache"] = {
415090,
},
["Posture du couteau"] = {
415094,
},
["Reprise du temps"] = {
415095,
417816,
418758,
},
["Légèrement poussiéreux"] = {
415102,
},
["Riverbed - Despawn De-Energize Objects [DNT]"] = {
415107,
},
["[DNT] Back En-masse"] = {
415110,
},
["[DNT] Valunei Hammer of Wrath Event"] = {
415111,
},
["Éjection malveillante"] = {
415117,
415189,
},
["Mort incarnée"] = {
415130,
415245,
},
["Givre de liche"] = {
415132,
},
["Accumulation de givre"] = {
415136,
},
["[DNT] Torch Unlock"] = {
415137,
},
["Apaisement de bébé vorquin"] = {
415141,
},
["Time Signature - Q4/Q5 Complete Ping [DNT]"] = {
415146,
},
["Chaos des séléniens"] = {
415147,
415151,
},
["[DNT] Moonkin Summon 1"] = {
415148,
},
["Capture de libellonne"] = {
415149,
},
["Capture de bébé bufflacien"] = {
415152,
},
["Lunettes de soleil dorées périodiques"] = {
415163,
},
["Portail vers Exoramas"] = {
415164,
},
["Protections stabilisantes"] = {
415166,
},
["Livre « emprunté »"] = {
415167,
},
["Step 04 Weeds [DNT]"] = {
415171,
},
["Général du Fléau"] = {
415172,
415195,
},
["Métronographe++ de Melly"] = {
415175,
},
["Create Melly's Metronographer++ item [DNT]"] = {
415178,
},
["Commandement de la non-mort"] = {
415180,
},
["Spawn Mantid Item [DNT]"] = {
415181,
415183,
},
["Bond de sélénien"] = {
415185,
415186,
},
["Tsunami primordial"] = {
415187,
},
["Tombelune"] = {
415188,
415190,
},
["Vague d’invocations"] = {
415191,
},
["Fatigue sélène"] = {
415192,
},
["Lames purulentes"] = {
415193,
415196,
415197,
415199,
},
["Killed Scourge Boss [DNT]"] = {
415194,
},
["Eye of Kilrogg Aura Cance - Selfl [DNT]"] = {
415198,
},
["Ordre direct - Achever"] = {
415200,
},
["Arrachage de mauvaise herbe"] = {
415201,
1277321,
},
["Arrachage de mauvaise herbe terminé"] = {
415202,
},
["[DNT] Send Event: To Wisp"] = {
415203,
},
["[DNT] Tracking Quest"] = {
415206,
436735,
436766,
436768,
436777,
436778,
438930,
466959,
1232626,
},
["Fils de la trame éternelle"] = {
415207,
418220,
418491,
420889,
},
["Fils de vie"] = {
415208,
415209,
418490,
420890,
423094,
423357,
425745,
425746,
425753,
425772,
425773,
425778,
425780,
425781,
426244,
427136,
427137,
427138,
427139,
427140,
427141,
427186,
427741,
427870,
},
["[DNT] Tracking Quest: Reset Quests"] = {
415210,
},
["[DNT] Ping Spell: Q03 Conversation"] = {
415211,
},
["Cadavre touché par la magie gangrenée purifié"] = {
415212,
},
["Rituel d’incantateur"] = {
415213,
},
["Flore-cœur de la poussée onirique"] = {
415216,
415224,
415225,
415239,
},
["Ensemble de classe d’évocateur Augmentation 10.0 (4 pièces)"] = {
415221,
},
["Ensemble de classe d’évocateur Augmentation 10.0 (2 pièces)"] = {
415222,
},
["Vortex de vent"] = {
415226,
415227,
415228,
415229,
},
["Boulet de canon à déchets"] = {
415234,
415235,
},
["Compteur de vagues"] = {
415238,
},
["Portail ping"] = {
415248,
},
["Bomb Lobber Visual"] = {
415255,
},
["Bouclier semperardent"] = {
415256,
},
["Shrapnel Spreader Visual"] = {
415258,
},
["[DNT] Test Inebriation (Movement Only)"] = {
415261,
},
["Ricanement insidieux"] = {
415262,
415272,
418131,
418132,
418135,
422280,
},
["Rassemblement de flammes"] = {
415263,
415265,
415266,
415278,
},
["Flamethrower Visual"] = {
415271,
},
["Sniper Rifle Visual"] = {
415273,
},
["Hibernation de la poussée onirique"] = {
415275,
415277,
},
["Chaingun Visual"] = {
415276,
},
["[DNT] Despawn Phase"] = {
415283,
},
["Fragment paracausal de Nage-tonnerre, épée humide du Cherche-marée"] = {
415284,
415410,
418893,
},
["Vine Visual [DNT]"] = {
415285,
},
["[DNT] Send Event: Conversation at Jaedenar"] = {
415286,
},
["Bomb Visual"] = {
415291,
},
["Eruption [DNT]"] = {
415293,
},
["Graines de feu dispersées"] = {
415294,
415296,
415302,
},
["Tête brûlée"] = {
415295,
415300,
415301,
415313,
415314,
415316,
415318,
415329,
415330,
416342,
423621,
423623,
423626,
},
["Pousse enchevêtrée"] = {
415307,
},
["Germination brûlante"] = {
415310,
},
["[DNT] Dowsing - Igira's Watch"] = {
415317,
},
["Summon Murloc You [DNT]"] = {
415321,
415323,
},
["Invocation de Vous en Murloc"] = {
415322,
415324,
},
["Kill Credit: Larodar [DNT]"] = {
415328,
},
["Cataclysme du Cherche-marée"] = {
415339,
415395,
},
["Intervalle"] = {
415347,
415348,
415350,
415351,
415353,
},
["Rêves déchargés"] = {
415349,
},
["Lames terrifiantes"] = {
415355,
415360,
415365,
415367,
},
["Temps chaotique"] = {
415357,
415359,
},
["Summon (DNT)"] = {
415376,
418277,
461206,
1307514,
},
["Death Ping [DNT]"] = {
415379,
},
["Start Conversation: Talking Heads 4 [DNT]"] = {
415381,
},
["Start Conversation: Talking Heads 5 [DNT]"] = {
415382,
},
["Start Conversation: Talking Heads 8 [DNT]"] = {
415384,
},
["Start Conversation: Talking Heads 7 [DNT]"] = {
415385,
},
["Start Conversation: Talking Heads 6 [DNT]"] = {
415386,
},
["Start Conversation: Talking Heads 9 [DNT]"] = {
415387,
},
["Start Conversation: Talking Heads End [DNT]"] = {
415389,
},
["Plus de secousses"] = {
415393,
415394,
},
["Arrêt des secousses"] = {
415396,
415397,
},
["Tower - Clear All + Despawn [DNT]"] = {
415400,
},
["Minor Find Excavation Area Triggers [DNT]"] = {
415402,
417198,
422665,
},
["Champête"] = {
415404,
415406,
425293,
},
["Tonnerre du Cherche-marée"] = {
415412,
},
["Bienveillance"] = {
415416,
},
["History Viewed [DNT]"] = {
415417,
417249,
},
["Chemin du Rêve de la Flamme"] = {
415419,
},
["Invocation de mite (TIMIDE)"] = {
415432,
},
["Tache de poisson"] = {
415433,
},
["Tache poissonneuse"] = {
415434,
},
["Trait infini"] = {
415435,
},
["Sables corrompus"] = {
415436,
},
["Canalisation des arcanes avec portail"] = {
415440,
},
["[DNT] Kill Credit: Bear Cleansed"] = {
415443,
},
["[DNT] Escort: Talked with Maiev"] = {
415447,
},
["Lames astrales"] = {
415455,
415458,
415463,
415464,
},
["Porte des boulets de canon lourds"] = {
415461,
},
["Rembobinage !"] = {
415468,
},
["Bunny Visual + Area Trigger [DNT]"] = {
415476,
417152,
417972,
422633,
},
["Step 06 Mulch [DNT]"] = {
415477,
},
["Dévoreur d’essence"] = {
415479,
415673,
415676,
},
["Despawn De-Energize Objects [DNT]"] = {
415485,
},
["Disparition de portail de faille temporelle"] = {
415490,
},
["Charge fongique"] = {
415491,
415492,
415493,
415494,
415496,
},
["Champignon gluant"] = {
415495,
},
["Habits de scelle-faille"] = {
415497,
},
["Destruction de bombe"] = {
415500,
415501,
415529,
},
["Médailles"] = {
415504,
415655,
419953,
466687,
},
["[DNT] Kill Credit: Nolaki Freed"] = {
415505,
},
["Eboulement de débris"] = {
415506,
415537,
},
["Bond fongique"] = {
415508,
415509,
415510,
},
["Défense de l’arbre"] = {
415512,
},
["[DNT] Tree Defender Aura"] = {
415514,
415542,
},
["Étreinte de marcherêve"] = {
415516,
415649,
415651,
},
["Soutien de la poussée onirique"] = {
415520,
415615,
415627,
415840,
415841,
420429,
420432,
420433,
420434,
420435,
420436,
420437,
420438,
420439,
420440,
},
["Mine shrapnel"] = {
415521,
415522,
415523,
415524,
},
["Limite des vagues"] = {
415526,
},
["[DNT] Tree Defender"] = {
415527,
},
["[DNT] EAB Spot Rewind"] = {
415528,
},
["[DNT] Tree Defender 2"] = {
415534,
},
["Maccarbre d’ombres"] = {
415536,
415547,
},
["Temps des courses : Boucle du sanctuaire de l’Essence rubis"] = {
415541,
},
["Conduire le véhicule – Superfloraison"] = {
415546,
},
["Portal Visual [DNT]"] = {
415548,
},
["Bombe de cendre"] = {
415555,
415556,
415557,
415559,
},
["Cœur-de-loup"] = {
415558,
},
["[DNT] Wickerman of Shadows Cosmetic"] = {
415563,
},
["Arrow Visual [DNT]"] = {
415565,
415572,
},
["Argent"] = {
415566,
},
["Potion de soins de Marcherêve"] = {
415569,
415628,
},
["[DNT] Summon Guardian: Lysander Starshade"] = {
415573,
415583,
418649,
418650,
},
["[DNT] Summon Guardian: Arko'narin Starshade"] = {
415574,
415580,
},
["Maccarbre d’illusions"] = {
415575,
415577,
},
["[DNT] Wickerman of Delusions Cosmetic"] = {
415578,
},
["[DNT] Skull of Guldan Aura"] = {
415579,
},
["Communion avec la pierre"] = {
415582,
},
["Binding Visual [DNT]"] = {
415584,
415586,
},
["Vigilance des Gardiennes"] = {
415592,
415597,
},
["[DNT] Small Clue Line Ping"] = {
415595,
415910,
416309,
416460,
416661,
418376,
},
["Destinée encapsulée"] = {
415603,
421662,
},
["[DNT] Medium Clue Line Ping"] = {
415608,
415917,
416310,
416470,
416662,
418375,
},
["Maccarbre d’épines"] = {
415611,
415612,
},
["Destinée encapsulée supérieure"] = {
415613,
415621,
415622,
417275,
417276,
},
["[DNT] Wickerman of Thorns Cosmetic"] = {
415618,
},
["Activate Murloc Heroes [DNT]"] = {
415619,
},
["[DNT] Spellvis for Djaradin Spear"] = {
415620,
},
["Cœur immobile"] = {
415623,
415624,
415636,
426420,
426447,
},
["Maccarbre de braises"] = {
415629,
415630,
},
["[DNT] Wicker man of Embers Cosmetic"] = {
415631,
},
["[DNT] Felemental Boss Aura"] = {
415634,
},
["Temps des courses : Slalom du domaine Sauvage"] = {
415638,
},
["Temps des courses : Vol de Ruisse-Braise"] = {
415639,
},
["Temps des courses : Descente de rapides de la canopée de l’Apogée"] = {
415640,
},
["Temps des courses : Circuit d’Uktulut"] = {
415641,
},
["Temps des courses : Tour de Trêve-Ailée"] = {
415642,
},
["Temps des courses : Survol de givréclair"] = {
415643,
},
["Temps des courses : Circuit du domaine Sauvage"] = {
415644,
},
["Comme prévu"] = {
415646,
416874,
},
["Temps des courses : Parcours du taillis Soltavel"] = {
415650,
},
["Temps des courses : Traversée des marais"] = {
415652,
},
["Temps des courses : Descente des gorges"] = {
415653,
},
["Temps des courses : Ascension des jardins d’Émeraude"] = {
415654,
},
["Temps des courses : Marathon de Maruukaï"] = {
415656,
},
["Temps des courses : Marathon du miroir céleste"] = {
415657,
},
["Temps des courses : Descente des rapides"] = {
415658,
},
["Temps des courses : Sprint de la travée d’Azur"] = {
415659,
},
["Temps des courses : Slalom de la travée d’Azur"] = {
415660,
},
["Temps des courses : Ascension du Vakthros"] = {
415661,
},
["Temps des courses : Tour d’Iskaara"] = {
415662,
},
["Temps des courses : Survol glaciaire"] = {
415663,
},
["Temps des courses : Domaine des Archives"] = {
415664,
},
["Temps des courses : Vol de la forêt Ondoyante"] = {
415665,
},
["Temps des courses : Épreuve du bastion de Tyr"] = {
415666,
},
["Secousse tellurique"] = {
415667,
},
["Temps des courses : Circuit des falaises"] = {
415668,
},
["Temps des courses : Ascension de l’académie"] = {
415669,
},
["Temps des courses : Promenade des jardins"] = {
415670,
},
["Temps des courses : Réseau des grottes"] = {
415671,
},
["Râtelier à fusils de la Horde de sang"] = {
415686,
415687,
415688,
},
["Râtelier à fusils de la Grande et Glorieuse Alliance"] = {
415689,
415690,
415691,
},
["Meule à fumée"] = {
415692,
},
["Tirage de bombe géante"] = {
415694,
415695,
},
["Déplacement de bombe"] = {
415696,
},
["Mine de sang"] = {
415698,
415700,
415701,
415702,
},
["Bouclier infranchissable de la Lumière"] = {
415721,
415722,
},
["Salve de traits infinis"] = {
415770,
},
["[DNT] Listener"] = {
415772,
},
["Détonation temporelle"] = {
415773,
1240105,
},
["[DNT] Large Clue Line Ping"] = {
415779,
415977,
416311,
416471,
416663,
418374,
},
["Chaînes de prisonnier de guerre"] = {
415784,
415785,
},
["Temps des courses : Circuit du cratère Trombéclat"] = {
415789,
},
["Temps des courses : Ascension de Morqut"] = {
415790,
},
["Temps des courses : Croisière du gouffre des Aires"] = {
415791,
},
["Temps des courses : Route méridionale des confins"] = {
415792,
},
["Temps des courses : Circuit de la caldeira"] = {
415793,
},
["Temps des courses : Poursuite des confins Interdits"] = {
415794,
},
["Temps des courses : Circuit de cristal"] = {
415795,
},
["Temps des courses : Croisière de la caldeira"] = {
415796,
},
["Temps des courses : Excursion de Soufre"] = {
415797,
},
["Temps des courses : Slalom chatoyant"] = {
415798,
},
["Temps des courses : Virée à Terreau"] = {
415799,
},
["Temps des courses : Sprint sulfureux"] = {
415800,
},
["[DNT] Arcane Familiar - Split Up"] = {
415802,
415807,
415809,
415855,
415856,
415857,
416472,
416473,
416474,
416664,
416665,
416667,
418382,
418391,
418392,
418686,
418687,
418688,
},
["Potion des rêves flétris"] = {
415810,
423414,
423416,
},
["Armure cérémonielle du Valhalas"] = {
415811,
},
["Haubert de discipline"] = {
415814,
},
["Vêtements du donneur de vie"] = {
415823,
},
["Vêtements convenables"] = {
415824,
},
["Sort d’apparition du capitaine de la garde"] = {
415825,
444462,
},
["Triangulation"] = {
415826,
455620,
},
["Foulée onirique"] = {
415827,
},
["[DNT] Horseman Aura A"] = {
415830,
},
["[DNT] Horseman Aura B"] = {
415831,
},
["[DNT] Horseman Aura C"] = {
415832,
},
["[DNT] Horseman Aura D"] = {
415833,
},
["[DNT] Horseman Aura E"] = {
415834,
},
["[DNT] Horseman Unique Auras"] = {
415844,
},
["Armageddon sacrée"] = {
415847,
},
["Tiens, l’ami !"] = {
415849,
416105,
},
["Venin de flammes"] = {
415850,
},
["Léthargique"] = {
415854,
},
["Malédiction de braise"] = {
415858,
415861,
415862,
415865,
415923,
415925,
415930,
415941,
415944,
415949,
415955,
415956,
415957,
415958,
415960,
415961,
415984,
415985,
415987,
415990,
416019,
416021,
416022,
416024,
416164,
416165,
416167,
416168,
416172,
416173,
416175,
416177,
416178,
416179,
416180,
416181,
},
["[DNT] Earth Site Marker Aura"] = {
415859,
},
["[DNT] Water Site Marker Aura"] = {
415860,
},
["Ombre de maccarbre"] = {
415864,
},
["Temps des courses : Survol de Gangrebois"] = {
415866,
},
["Temps des courses : Balade hivernale"] = {
415867,
},
["Temps des courses : Spirale de Nordrassil"] = {
415868,
},
["Temps des courses : Brûlepied d’Hyjal"] = {
415869,
},
["Temps des courses : Parcours en fusorail"] = {
415870,
},
["Temps des courses : Domaine d’Orneval"] = {
415871,
},
["Temps des courses : Tour de Durotar"] = {
415872,
},
["Temps des courses : Serpentin du Rouletoile"] = {
415873,
},
["Temps des courses : Dérive de Désolace"] = {
415874,
},
["Temps des courses : Plongeon de la Grande division"] = {
415875,
},
["Temps des courses : Tour de Tranchebauge"] = {
415876,
},
["Temps des courses : Enfilade des Mille pointes"] = {
415877,
},
["Temps des courses : Randonnée des ruines de Féralas"] = {
415878,
},
["Temps des courses : Circuit d’Ahn’Qiraj"] = {
415879,
},
["Temps des courses : Tour d’Uldum"] = {
415880,
},
["Temps des courses : Circuit du cratère d’Un’Goro"] = {
415881,
},
["[DNT] Banshee Queen Aura"] = {
415882,
},
["Projectile test"] = {
415884,
},
["Don du lLoup de guerre blanc"] = {
415887,
},
["Remove 1 Out of Sync Stack [DNT]"] = {
415888,
},
["[DNT] Dragon Isles - Sound Enabler- WAR Machine"] = {
415889,
},
["Lobe-bombe"] = {
415893,
415894,
415951,
416725,
417214,
417215,
},
["Épandeur de shrapnel"] = {
415896,
416476,
416726,
417227,
},
["(DNT) Shadow Channelling"] = {
415897,
},
["Canon électrique"] = {
415900,
416556,
416728,
417243,
466574,
},
["Tire-levier"] = {
415902,
415903,
415904,
415905,
416564,
416730,
},
["[DNT]Whelp: Sleep Zzz (small)"] = {
415911,
},
["Invisibilité de masse améliorée"] = {
415945,
},
["[DNT] Credit Event"] = {
415950,
},
["Time Slime Prime Combat Start Conversation [DNT]"] = {
415952,
},
["Application de barre de compétences de rouage-o-mètre"] = {
415964,
},
["[PH] Cogs  Area Trigger"] = {
415965,
},
["Breuvages pétillants"] = {
415967,
415968,
1220448,
1220492,
1220502,
1220503,
},
["Annuler les bulles de Valdrakken"] = {
415969,
},
["Avertissements d’évocateur"] = {
415970,
416016,
416025,
416026,
416107,
416110,
},
["[DNT] Spellvis for Tuskarr Scaling Knife"] = {
415979,
},
["[DNT] Spellvis for Kebab"] = {
415982,
},
["Entrer dans le mini-donjon"] = {
415983,
},
["Thé de paix léthargique"] = {
416001,
},
["[DNT] Kill Credit: Fel Portal Closed"] = {
416018,
},
["Signal à Lysander"] = {
416036,
},
["Dévotion onirique"] = {
416047,
416120,
416122,
416123,
416127,
416132,
},
["Empalement douloureux"] = {
416052,
426765,
},
["L’inquiétude de Lysander"] = {
416061,
416070,
},
["Bassin pourrissant"] = {
416067,
416071,
416072,
},
["Phase Blocker [DNT]"] = {
416078,
},
["BIG Bunny Visual + Area Trigger [DNT]"] = {
416088,
418597,
418677,
},
["Alimenter le feu"] = {
416094,
},
["Surcharge d’éon"] = {
416096,
},
["[DNT] On the Move"] = {
416097,
417853,
434979,
441721,
441774,
444457,
447896,
},
["[DNT] Cancel On the Move"] = {
416098,
417854,
},
["Effondrement de la poussée onirique"] = {
416101,
416103,
},
["Don du griffon noir vorace"] = {
416104,
},
["Récupération fongique"] = {
416108,
},
["(DNT) Channel: Amber"] = {
416109,
},
["[DNT] Centaur Site Marker Aura"] = {
416119,
},
["Appel des voies temporelles"] = {
416121,
416130,
},
["Event Push [DNT]"] = {
416126,
424112,
424118,
425744,
425776,
427232,
427903,
428899,
429041,
430911,
431155,
431237,
431369,
431930,
432848,
434667,
436959,
437170,
454639,
455204,
458394,
458451,
458837,
458862,
459354,
459701,
460481,
461469,
464214,
464436,
468155,
470144,
472274,
472586,
472857,
472967,
473404,
474403,
1214045,
1222198,
1222200,
1223045,
1223208,
1223737,
1223849,
1224820,
1224846,
1225289,
1225821,
1227970,
1230625,
1252011,
1256669,
1261450,
1264647,
1265401,
1265975,
1266771,
1266959,
1267224,
1269174,
1270950,
1286811,
},
["RTC 1st Pass [DNT]"] = {
416129,
},
["(DNT) Summon Klaxxi Warriors"] = {
416131,
},
["Tirer sur la vrille de gangrèche"] = {
416138,
},
["Souffle temporel"] = {
416139,
},
["Moissonneur – Parler"] = {
416140,
},
["Exposition pestifère"] = {
416142,
},
["Plateau de fête amovible"] = {
416145,
416149,
},
["Red Eyes [DNT]"] = {
416146,
},
["[DNT] Bloodfeast Aura"] = {
416147,
},
["Invocation d’un gardien infini"] = {
416148,
416152,
420049,
420058,
},
["[DNT] Clue Spot, Jackpot"] = {
416161,
416163,
416169,
416176,
416193,
417001,
},
["(DNT) Amber Pool"] = {
416171,
},
["Radiance de ligne temporelle"] = {
416182,
416184,
416185,
},
["Prouesse diabolique"] = {
416183,
},
["[DNT] Meat Missiles"] = {
416187,
},
["Désactivation de butins"] = {
416190,
},
["Porter un morceau d’abomination"] = {
416191,
},
["[DNT] Infinite Summoner Enter Combat Lockout"] = {
416195,
},
["[DNT] Encounter: In Lower Floor Area Trigger"] = {
416202,
},
["[DNT] Test Mounting in Combat"] = {
416203,
},
["[DNT]Cancel Red Whelp Intro Conversation"] = {
416204,
},
["Déplacé dans le temps"] = {
416205,
419648,
},
["Lancer dans la faille"] = {
416208,
},
["[DNT] Meat Rift Impact"] = {
416211,
},
["Couvert de dessins grossiers"] = {
416214,
},
["Restez un instant"] = {
416217,
1258030,
1258037,
1258063,
1287332,
1287334,
1287635,
},
["[DNT] Send Event: Conversation in Shadow Hold's Lower Floor"] = {
416218,
},
["Pierre d’âme du seigneur Creuseplaie"] = {
416219,
416229,
416694,
},
["[DNT] Bloody Time Rift Aura"] = {
416222,
},
["Remède nain"] = {
416224,
419775,
421373,
449197,
458119,
460909,
1226262,
},
["[DNT] Bloody Rift Explosion"] = {
416226,
},
["Projection temporelle"] = {
416231,
},
["Tower - Major Find - Clear All + Despawn [DNT]"] = {
416235,
},
["Ténèbres asphyxiantes"] = {
416236,
416238,
416857,
},
["Observer le déroulement de l’histoire"] = {
416240,
},
["[DNT]Cancel Bronze Whelp Intro Conversation"] = {
416243,
},
["Ping De-Energize Creature [DNT]"] = {
416248,
},
["De-Energize Stomp Aura [DNT]"] = {
416249,
},
["[DNT] Create Item: Waking Lotus"] = {
416253,
},
["[DNT] Dormant Temporal Rift"] = {
416260,
},
["Effondrement de faille temporelle"] = {
416261,
},
["Corruption infinie"] = {
416263,
416264,
416265,
416266,
416290,
},
["Armure corrodée"] = {
416268,
418345,
},
["Immobilisation éternelle indiscriminée 2"] = {
416269,
},
["Honneur des Réprouvés"] = {
416270,
},
["[DNT] RP Aura"] = {
416279,
435549,
},
["[DNT] Elemental Familiar - Split Up"] = {
416286,
416289,
416291,
},
["Tête brûlée maudite"] = {
416327,
416331,
416332,
416334,
416335,
},
["Grimoire du diablotin gangrené des Flammes infernales"] = {
416330,
},
["Grimoire du diablotin gangrené touché par le Vide"] = {
416336,
},
["Grimoire du diablotin gangrené entourloupeur"] = {
416339,
},
["Impact maléfique"] = {
416341,
},
["Grimoire du diablotin diabolique"] = {
416344,
},
["Grimoire du diablotin de sombrefeu"] = {
416352,
},
["[DNT] Book Storm"] = {
416353,
},
["Grimoire du diablotin de gangregivre"] = {
416360,
},
["Acolyte d’ombreflamme"] = {
416361,
},
["[DNT] Book Aura"] = {
416362,
},
["[DNT]Cancel Blue Whelp Intro Conversation"] = {
416363,
},
["Grimoire du diablotin brûle-effroi"] = {
416364,
},
["[DNT]Cancel Green Whelp Intro Conversation"] = {
416365,
},
["Grimoire du diablotin du Néant"] = {
416366,
},
["[DNT] Book Storm Area Trigger FX"] = {
416367,
},
["Grimoire du diablotin du Brasier infernal"] = {
416368,
},
["Givre aveuglant"] = {
416369,
},
["Pelle marteau-piqueur"] = {
416370,
},
["De-Energize Self [DNT]"] = {
416371,
},
["[DNT] Delusion Curse Visual"] = {
416479,
},
["[DNT] Delusion Clone Mirror"] = {
416555,
},
["Eclair"] = {
416557,
416729,
417210,
},
["[DNT] Area Trigger Ping"] = {
416559,
},
["Cœur-de-Rêve fumant"] = {
416560,
},
["Cœur-de-Rêve cendré"] = {
416561,
},
["Cœur-de-Rêve flamboyant"] = {
416562,
},
["Cœur-de-Rêve tourmenté"] = {
416563,
},
["Cœur-de-Rêve végétal"] = {
416565,
},
["[DNT] Ride Book Vehicle"] = {
416566,
},
["Arracher les pages"] = {
416592,
420230,
},
["Gambit de Xavius"] = {
416615,
},
["Invocation de corveffroi"] = {
416616,
},
["[DNT] Nest Interact"] = {
416617,
},
["Fleur du destin"] = {
416621,
416699,
},
["[DNT] Despawn Bunny"] = {
416666,
},
["[DNT] Delusions AT Cosmetic Despawn"] = {
416670,
416674,
416677,
416680,
416698,
416700,
416702,
416703,
416704,
416705,
},
["[DNT] Book Destroyed"] = {
416673,
},
["Apprendre la princesse Vorquistrasza"] = {
416678,
},
["Lame courte intrépide"] = {
416682,
},
["Lame courte vaillante"] = {
416683,
},
["Nexus plaie-des-mages"] = {
416684,
},
["Tire-flammes fumé"] = {
416685,
},
["Guette-tempête"] = {
416686,
},
["Gardien sacré"] = {
416687,
},
["Tranche-ichor"] = {
416688,
},
["Gourdin crânepierre"] = {
416689,
},
["Guide de la Montagne errante"] = {
416690,
},
["Purificateur remis à neuf"] = {
416691,
},
["Chapeau en cuir sanctifié"] = {
416692,
},
["Apprendre Annuna"] = {
416693,
},
["Apprendre Pallibrius"] = {
416695,
},
["Apprendre Somnius"] = {
416696,
},
["Objet identifié"] = {
416697,
},
["Console de la Légion neutralisée"] = {
416701,
},
["[DNT] Test Required Mount Capability Flags"] = {
416707,
},
["[DNT] Ping: Start Ceremony"] = {
416711,
},
["[DNT] Play Scene: Facial Marking Runes"] = {
416712,
},
["Essence nécrotique"] = {
416713,
},
["Flamme intensifiée"] = {
416714,
419800,
},
["Zone d’explosion"] = {
416719,
451755,
},
["[DNT] Slain"] = {
416723,
},
["Arme de la Horde de sang"] = {
416731,
},
["Arme de la Grande et Glorieuse Alliance"] = {
416732,
},
["[DNT] Facial Marking: Conversation Start"] = {
416733,
},
["[DNT] Facial Marking: Completed"] = {
416734,
},
["[DNT] Facial Marking: Cancel Scene"] = {
416735,
},
["Téléportation : Ulderoth"] = {
416736,
},
["Téléportation : Azerage"] = {
416737,
},
["Téléportation : Azq’roth"] = {
416738,
},
["Téléportation : Les terres Belliqueuses"] = {
416739,
},
["Téléportation : A.Z.E.R.O.T.H."] = {
416740,
},
["Arracher la chair"] = {
416743,
},
["Mandibules venimeuses"] = {
416744,
},
["Poison anub’ar"] = {
416745,
},
["Lancer piégeux"] = {
416750,
},
["Miasme de peste"] = {
416751,
417220,
},
["[DNT] Test Sound Titan Nova Heavy"] = {
416755,
},
["[DNT] Test Sound Titan Channel Omni"] = {
416756,
442996,
},
["[DNT] Test Sound Titan Bolt"] = {
416757,
416758,
416759,
},
["[DNT] Ice Block Aura"] = {
416762,
},
["Malice de Menethil"] = {
416766,
},
["Fracas glacial"] = {
416773,
},
["[DNT] Ghostly Cosmetic"] = {
416779,
423645,
},
["[DNT] Kick Ice Block Extra Action Aura"] = {
416781,
},
["[DNT] Infinite Summoner - Cosmetic Channel - Out of Combat"] = {
416783,
},
["Frapper le cristal vibrant"] = {
416784,
},
["[DNT] Trigger Spot"] = {
416786,
},
["Échauffement terminé"] = {
416787,
},
["Placer la torche de moisson"] = {
416791,
416794,
},
["Lance récupérée"] = {
416795,
416823,
416824,
},
["Torche de moisson de rechange"] = {
416796,
},
["[DNT] Face Crystal"] = {
416797,
},
["[DNT] Ice Block Enters Portal"] = {
416801,
},
["[DNT] Fightin' Greens"] = {
416802,
419586,
421864,
},
["[DNT] Into the Portal"] = {
416808,
},
["Rouste de pterreurdactyle"] = {
416810,
},
["Créature onirique"] = {
416811,
420351,
424811,
429610,
434250,
},
["Retirer les objets – Pommes de pin gangrenées"] = {
416815,
},
["Décimation infernale"] = {
416817,
},
["Explosion de dévastateur"] = {
416819,
},
["[DNT] Ice Block Eject All Passengers"] = {
416821,
},
["[DNT] Exit Ice Block"] = {
416822,
},
["Éclipse lunaire"] = {
416827,
416833,
416845,
416855,
1233272,
},
["Marque du chaos – Copie"] = {
416829,
416830,
},
["Monstruosité malléable"] = {
416831,
},
["[DNT] Ride Frost Giant"] = {
416832,
},
["[DNT] Despawn Ping"] = {
416835,
429035,
433965,
1232525,
},
["10.1 Loamm Niffen Alt Rep Buff Quick Change [DNT]"] = {
416836,
417362,
},
["Temps des courses : Gambit gilnéen"] = {
416839,
},
["Temps des courses : Boucle du Loch Modan"] = {
416840,
},
["Temps des courses : Slalom incandescent"] = {
416841,
},
["Temps des courses : Terreur du Crépuscule"] = {
416842,
},
["Temps des courses : Course de Deuillevent"] = {
416843,
},
["Temps des courses : Sprint de la forêt d’Elwynn"] = {
416844,
},
["Temps des courses : Gala gurubashi"] = {
416846,
},
["Temps des courses : Fulgurance de Forgefer"] = {
416847,
},
["Temps des courses : Tournée des terres Foudroyées"] = {
416848,
},
["Temps des courses : Marathon des Maleterres"] = {
416849,
},
["Temps des courses : Balade de Baie-du-Butin"] = {
416850,
},
["Temps des courses : Vol de nuit de Luimèche"] = {
416851,
},
["Temps des courses : Kourse du Kraazar"] = {
416852,
},
["Temps des courses : Cross des Carmines"] = {
416853,
},
["[DNT] Frost Giant Dissolve"] = {
416854,
},
["Malédiction de l’ombre"] = {
416856,
416864,
416865,
416987,
416988,
417019,
417020,
417224,
417228,
417233,
},
["[DNT] Shadow Fire Cosmetic"] = {
416860,
},
["Métamorphose en seigneur de l’effroi"] = {
416862,
},
["Siège de l’idole – Acquérir des cibles"] = {
416866,
},
["Bénédiction de sancteforge"] = {
416871,
},
["Inspiration de Sancteforge"] = {
416872,
416873,
},
["Harmonisation avec le Rêve"] = {
416877,
422306,
422812,
426871,
426931,
426932,
426933,
427352,
},
["[PH] Interact with Idol Objective"] = {
416878,
},
["Souffle de la terre"] = {
416879,
416880,
},
["[DNT] Active Temporal Rift"] = {
416883,
},
["[DNT] Through the Rift"] = {
416884,
416885,
},
["[DNT] Open Rift"] = {
416886,
},
["Réparation des voies temporelles"] = {
416959,
},
["Val’kyr entravée"] = {
416961,
},
["Lâcher la Val’kyr en herbe"] = {
416985,
},
["Lancer val’kyr"] = {
416986,
},
["[DNT] Summon Unborn"] = {
416989,
420227,
},
["[DNT] Grasp of Shadow Cosmetic"] = {
416992,
},
["[DNT] Rift Impact"] = {
416995,
},
["[DNT] Test Force Equip"] = {
416997,
},
["Fyr’alath le Pourfendeur de rêve"] = {
417000,
420248,
},
["[DNT] Tracking Quest - Small"] = {
417005,
},
["[DNT] Tracking Quest - Medium"] = {
417006,
},
["[DNT] Tracking Quest - Large"] = {
417007,
},
["[DNT] On Death"] = {
417008,
},
["[DNT] Q03 - Medium Clue Line Ping"] = {
417009,
},
["[DNT] Q03 - Large Clue Line Ping"] = {
417010,
},
["Conversion d’informations"] = {
417012,
433811,
},
["10.1.5 Secrets - Idol - 00"] = {
417015,
},
["Bar Tab Covered [DNT]"] = {
417021,
},
["[DNT] Frozen Shackles"] = {
417022,
417031,
417032,
},
["Jeu d’ingrédients – Actif"] = {
417034,
},
["Incantation IA à effet de zone"] = {
417035,
},
["Jeu d’ingrédients actif – Annuler"] = {
417036,
},
["Invocation de donneur de quête d’ingrédient"] = {
417037,
417070,
420743,
420745,
433985,
433986,
444245,
444246,
469016,
1230669,
1230670,
1246613,
1246615,
1287491,
1287492,
},
["[DNT] Bolvar Exit Vehicle"] = {
417038,
},
["Bénédiction de Freya"] = {
417041,
},
["[DNT] Sentinel React"] = {
417047,
},
["Pierre-écaille prophétique"] = {
417049,
417050,
417069,
417139,
417290,
417356,
},
["Chevauchée d’un homme et de son cheval"] = {
417055,
},
["Sablier imprégné"] = {
417124,
417140,
417144,
417153,
417154,
417156,
},
["Habits des Frôlelunes"] = {
417130,
},
["Rage de Fyr’alath"] = {
417131,
417132,
417134,
417138,
420564,
424094,
},
["Attraper le sablier"] = {
417133,
},
["Placer le sablier"] = {
417137,
},
["Ajout d’ingrédient C"] = {
417143,
417163,
},
["Séchage"] = {
417150,
417151,
},
["Sable de sablier imprégné"] = {
417160,
},
["Ajout d’ingrédient B"] = {
417167,
},
["Ajout d’ingrédient A"] = {
417168,
},
["Suivi de progression"] = {
417172,
1257904,
},
["Tiered Medallion Setting - Upgrade (DNT)"] = {
417175,
417176,
417177,
417178,
417179,
},
["Plus de vent"] = {
417180,
417181,
},
["Trigger Stalker D"] = {
417186,
},
["Ingredient A,B,C,D Visuals"] = {
417187,
1287750,
},
["Trigger Stalker C"] = {
417188,
},
["Trigger Stalker B"] = {
417189,
},
["Trigger Stalker A"] = {
417190,
},
["Prêtre initial"] = {
417191,
},
["Arrêt du vent"] = {
417193,
417194,
},
["Rewind Viewed [DNT]"] = {
417195,
},
["Minor Finds - Clear All Auras [DNT]"] = {
417197,
},
["Blistering Shalewing: Target Selector [DNT]"] = {
417200,
},
["Boîte de réalité altérée"] = {
417205,
},
["Boîte de réalité volatile"] = {
417207,
},
["Boîte de réalité effondrée"] = {
417208,
},
["[DNT] Banshee Aura"] = {
417209,
},
["[DNT] Summon Vereesa"] = {
417216,
},
["[DNT] Vereesa Spawn"] = {
417217,
},
["(DNT) Void Prison Breaking"] = {
417219,
},
["Apparition de base – Mort ennemie"] = {
417221,
},
["Despawn and Scene Cleanup [DNT]"] = {
417222,
},
["[DNT] Shadows Curse Visual"] = {
417232,
},
["Observer le déroulement des évènements"] = {
417235,
},
["Poisson d’Anguilli’dan"] = {
417237,
417241,
417242,
},
["Spawn Scourge Item [DNT]"] = {
417238,
417239,
},
["Création de glyphe de pierre d’âme du seigneur Creuseplaie"] = {
417240,
},
["Killed Death Knight You [DNT]"] = {
417244,
},
["Sabot-fourchu ancestral"] = {
417245,
},
["Grillade tranquille"] = {
417246,
},
["Une affaire douteuse"] = {
417250,
},
["Invocation de fruit"] = {
417253,
417287,
417289,
417291,
422215,
422216,
},
["Gelée perdue"] = {
417254,
417255,
417256,
417257,
417258,
417259,
},
["[DNT] Clearing the Skies Credit"] = {
417261,
},
["Retrouver Éternia"] = {
417268,
},
["[DNT] Dowsing - Academy Tutorial"] = {
417270,
},
["[DNT] Spellvis for Nirobin's Specs"] = {
417271,
},
["Parchemin de forme liquide"] = {
417273,
417277,
},
["Phylactère du zélote"] = {
417274,
},
["[DNT] Travard flies to Brackenhide"] = {
417279,
},
["[DNT] Sky Time"] = {
417281,
},
["[DNT] Lich Aura"] = {
417284,
},
["[DNT] Marithos Chains"] = {
417286,
},
["Tourbillon aquatique"] = {
417292,
},
["[DNT] Kill Credit: Travard Eternus Chromie"] = {
417295,
},
["Observer l’histoire… à nouveau"] = {
417296,
},
["[DNT] Flower Wave"] = {
417298,
417588,
},
["Impact aquatique"] = {
417301,
},
["[DNT] Dowsing - Tutorial - Zenata Specs Scene"] = {
417306,
},
["Temps en pause"] = {
417309,
418718,
419298,
},
["Tourbillon humide"] = {
417313,
417314,
},
["[DNT] Revive Ping"] = {
417317,
},
["Academy Tutorial Scene Complete [DNT]"] = {
417318,
},
["Gloire à l’Alliance"] = {
417320,
417321,
417322,
417337,
},
["[DNT] Destroy Channel"] = {
417323,
},
["[DNT] Emberbloom Cosmetic Aura"] = {
417324,
417341,
},
["[DNT] Carrying Marithos"] = {
417328,
},
["Nettoyage au seau d’eau"] = {
417331,
},
["[DNT] Damage Phylactery"] = {
417334,
},
["Personnage bien nourri"] = {
417336,
439608,
442522,
451916,
451917,
451918,
451920,
451921,
454137,
454177,
454178,
454179,
454180,
455369,
456406,
456410,
457049,
457284,
461845,
461853,
461854,
461855,
461856,
461857,
461858,
461859,
461860,
461861,
461922,
461924,
461925,
461927,
461937,
461938,
461939,
461940,
461942,
461943,
461944,
461945,
461946,
461947,
461948,
461949,
461957,
461958,
461959,
461960,
},
["[DNT] Phylactery Destroyed"] = {
417340,
},
["Secousse tellurique 2"] = {
417344,
},
["Waking Dream Visual"] = {
417351,
},
["Esprit disjoint"] = {
417353,
417354,
417357,
417359,
417361,
417371,
417600,
417616,
417628,
},
["Inégalable"] = {
417360,
},
["Esprit disjoint prend la fuite"] = {
417364,
417366,
},
["Cliffside - Major Find - Clear All + Despawn [DNT]"] = {
417369,
},
["Chaman initial"] = {
417374,
},
["[DNT] Air Site Marker Aura"] = {
417375,
},
["[DNT] Niffen Site Marker Aura"] = {
417376,
},
["[DNT] Dragonkin Site Marker Aura"] = {
417377,
},
["[DNT] Despawn EVERYTHING ping"] = {
417379,
434898,
434912,
},
["Invite textuelle"] = {
417380,
},
["Druide initial"] = {
417382,
},
["Paladin initial"] = {
417383,
},
["Lancer ténébreux"] = {
417386,
417496,
},
["Brevet de l’Aube d’argent surpuissant"] = {
417391,
},
["Bordée aérienne"] = {
417393,
417394,
417395,
417396,
},
["Cosmetic - Reading Book"] = {
417397,
425593,
435565,
441838,
448184,
450339,
1214683,
},
["[DNT] Cancel Scene"] = {
417398,
422946,
},
["Cosmetic - Sleep Zzz Breakable (Dead Anim)"] = {
417399,
},
["Aura d’activation de colère de tempête"] = {
417405,
},
["Venin de sang"] = {
417406,
417409,
},
["Giving Farewell [DNT]"] = {
417408,
},
["Cicatrice temporelle"] = {
417412,
417413,
417414,
},
["Peurloc"] = {
417417,
417418,
},
["Flaque de bave d’Azmerloth"] = {
417420,
417421,
},
["[DNT] Dream Teleport"] = {
417422,
421619,
},
["Fontaine d’évolution"] = {
417423,
},
["[DNT] Peace Phase"] = {
417424,
421497,
},
["Forge purificatrice"] = {
417426,
417427,
},
["Morsure de Fyr’alath"] = {
417431,
417445,
417446,
421506,
},
["Tirer sur la grande vrille de gangrèche"] = {
417435,
},
["Surprise épineuse"] = {
417436,
417889,
417896,
417897,
417898,
417900,
417901,
417905,
417907,
417908,
417910,
417922,
},
["Storm Snatch Target Aura Cancel [DNT]"] = {
417442,
},
["Sable vitrifié d’accélération"] = {
417449,
417452,
417456,
417458,
},
["Déchirure du Rêve"] = {
417455,
419161,
419217,
420644,
425481,
428956,
428957,
428958,
429002,
},
["Wrathion Invites to Valdrakken [DNT]"] = {
417459,
},
["Rusardeau"] = {
417464,
},
["Indicator [DNT]"] = {
417465,
},
["Indicator Visible [DNT]"] = {
417466,
},
["Inflammation"] = {
417467,
},
["Soutien de Loszkeleth"] = {
417469,
},
["Barrière de déplacement"] = {
417474,
417475,
},
["Déplacement de chronoséquence"] = {
417481,
},
["Renforcement algide"] = {
417487,
417488,
},
["Explosion engourdissante"] = {
417490,
},
["Cryopathie"] = {
417491,
417492,
},
["Frimaire rigoureux"] = {
417493,
},
["[DNT]Searing Slam Lockout Aura"] = {
417494,
},
["Tache de vase"] = {
417497,
},
["Examiner le sol"] = {
417504,
417506,
422714,
422716,
422725,
422727,
422728,
422729,
422730,
422731,
422754,
422755,
422756,
422757,
422758,
422760,
422762,
422763,
422764,
422765,
422766,
422767,
422768,
422769,
422770,
422771,
422772,
422773,
422774,
422775,
422777,
422780,
422781,
423157,
423158,
423982,
423983,
424287,
424288,
},
["À la poussière"] = {
417507,
1271098,
},
["Graine onirique gigantesque"] = {
417508,
417526,
417550,
417867,
425848,
},
["Skardyn"] = {
417509,
},
["Rituel du chasseur corrompu gueule-du-Vide"] = {
417510,
},
["To Dust (DNT)"] = {
417515,
},
["Checkpoint 5 Signpost [DNT]"] = {
417519,
},
["Visions de N’Zoth"] = {
417520,
},
["Dragonskull Island - Abereth Betrayal Scene [DNT]"] = {
417523,
},
["Abereth Betrayal Scene Complete [DNT]"] = {
417525,
},
["Clone Check [DNT]"] = {
417528,
419542,
444038,
444041,
1216724,
1216726,
},
["Grimoire du chasseur corrompu xorothien"] = {
417529,
},
["Trigger 1 [DNT]"] = {
417530,
419547,
},
["Trigger 2 [DNT]"] = {
417531,
419548,
},
["Retreat (Visual Only)"] = {
417533,
},
["Gambit du voleur de temps"] = {
417534,
417545,
},
["Araignée écrabouillée !"] = {
417535,
417536,
},
["Araignée écrabouillée – Annuler"] = {
417538,
},
["[DNT] Ground Check"] = {
417541,
},
["(DNT) Aqir Egg Breaking"] = {
417542,
},
["Ronces brûlantes"] = {
418657,
},
["Grimoire du chasseur corrompu antoréen"] = {
417546,
},
["Grimoire du gangregueule vorace"] = {
417547,
},
["Proto-drake des Chevaucheurs d’Azeroth"] = {
417548,
},
["[DNT] Flame Beam"] = {
417551,
421127,
},
["Vélocidrake des Chevaucheurs d’Azeroth"] = {
417552,
},
["Drake-sauvage des Chevaucheurs d’Azeroth"] = {
417554,
},
["Glissedrake des Chevaucheurs d’Azeroth"] = {
417556,
},
["Kill Credit: Solve the Mystery"] = {
417558,
418438,
},
["Fire on Eye of Ysera [DNT]"] = {
417559,
},
["Choisir une monture"] = {
417560,
417563,
417564,
417565,
417566,
431051,
431052,
},
["Eligibility Check [DNT]"] = {
417562,
},
["Pieds gelé"] = {
417568,
},
["Gurrbllluurrbbblluurrr gangrené"] = {
417570,
417573,
417574,
},
["Canalisation d’attaque en feu de Dragon vert"] = {
417572,
},
["Credit Aura [DNT]"] = {
417576,
},
["Kill Credit: Larodar (Aura) [DNT]"] = {
417580,
},
["Présence à combustion"] = {
417583,
417585,
1283546,
1283547,
},
["10.1.5 Secrets - Day 1 - Tutorial - Create Mystery Box"] = {
417584,
},
["Glisse, éclabousse et tranche"] = {
417586,
},
["Bannière fumante des Aspects"] = {
417591,
},
["Sablier minute"] = {
417592,
},
["Voile déplacé dans le temps"] = {
417593,
419566,
},
["Grappin drakônide"] = {
417594,
417597,
},
["Décharge de folie"] = {
417598,
417626,
},
["Dreamseed Sapling - Unused"] = {
417599,
417601,
},
["Tap List - Reward World Text [DNT]"] = {
417603,
428149,
428201,
429764,
},
["Primaliste convaincu…"] = {
417607,
},
["Calice remis en place"] = {
417608,
},
["Bourdonnez d’activité !"] = {
417609,
},
["[DNT] FX Test Spell"] = {
417613,
},
["Sablier d’une minute"] = {
417618,
},
["Drain de blurrgggllbbluub"] = {
417619,
},
["Croissance envahissante"] = {
417622,
},
["Enveloppé dans les ombres"] = {
417623,
417651,
},
["Chasse à l’Alliance"] = {
417635,
},
["Chasse à la Horde"] = {
417636,
},
["Chapel quantique"] = {
417639,
},
["Petite graine onirique"] = {
417642,
417643,
417644,
417886,
425872,
},
["Graine onirique ronde"] = {
417645,
417646,
417647,
417885,
},
["Force de la nature embrasée"] = {
417652,
417653,
417654,
422611,
426522,
},
["Time Rift Boss Visual"] = {
417655,
417657,
417658,
417659,
417661,
417669,
},
["Cosmetic - Dream Disperse [DNT]"] = {
417656,
},
["Tréant enflammé"] = {
417666,
},
["Tréant calciné"] = {
417667,
1288354,
},
["Tréant reconstitué"] = {
417668,
},
["Tentacule énorme"] = {
417671,
417673,
417674,
},
["Menu Épique A"] = {
417672,
},
["Bling-bling grossissant"] = {
417675,
},
["M.O.D.E. festif"] = {
417677,
},
["Discombobulateur organique"] = {
417678,
},
["[DNT] Send Start Event"] = {
417679,
1263630,
},
["[DNT] Transform Cards"] = {
417681,
},
["Entrer dans Aberrus"] = {
417682,
},
["Appel de tentacules"] = {
417683,
},
["Distributeur de douleur électro-accéléré"] = {
417689,
},
["[DNT] Hearthstone Card Pile"] = {
417690,
},
["Quitter Aberrus"] = {
417693,
},
["Appel d’invocation d’Oman"] = {
417695,
417696,
},
["Jardin de corruption"] = {
417697,
417698,
417704,
417717,
418251,
418252,
418253,
418254,
},
["Vous n’êtes pas réparé"] = {
417701,
},
["Nid d’échine-de-tonnerre"] = {
417705,
},
["[DNT]DOES NOT WORK Closing Portal"] = {
417707,
},
["Grant Kill Credit"] = {
417708,
},
["Une transaction généreuse et attentionnée"] = {
417709,
},
["Canalisation de puissance"] = {
417711,
429116,
1216457,
},
["Lumière montante, nuit tombante"] = {
417712,
},
["Lumière montante, nuit tombante - jour"] = {
417714,
},
["Lumière montante, nuit tombante - nuit"] = {
417715,
},
["Splatch !"] = {
417718,
},
["Mount, Flying - Proto-Dragon, fire [DNT]"] = {
417720,
},
["Vous n’êtes pas réparés"] = {
417721,
},
["Lentilles oculaires en cristal"] = {
417722,
},
["Barre de divinobidules"] = {
417728,
},
["Ajustement automatique…"] = {
417729,
},
["Fusil à ambre 2000, brevet en cours d’homologation"] = {
417732,
},
["Donner une graine onirique gigantesque"] = {
417734,
},
["Treillis mycélien"] = {
417735,
},
["Occupez-vous de vos genoux"] = {
417738,
},
["Ardoise réglée"] = {
417739,
},
["Donner des gouttes de rosée d’émeraude"] = {
417746,
},
["Vindicte de Sancteforge"] = {
417747,
},
["Vent circulaire"] = {
417748,
},
["Hyper giga-zappeur"] = {
417752,
417754,
417757,
},
["Cacher A"] = {
417756,
},
["Organicide 3000"] = {
417763,
417765,
417767,
417770,
},
["Morsure de l’effroi surpuissante"] = {
417764,
},
["[DNT]Vapor Lord Power Bar Color"] = {
417766,
},
["Retirer les lunettes"] = {
417768,
417844,
},
["[DNT]Dreadstalker Power Bar"] = {
417769,
},
["Invocation de gangregarde surpuissant"] = {
417774,
},
["Tout assembler"] = {
417775,
},
["Sauvetage temporel"] = {
417776,
417842,
418093,
418176,
419928,
420114,
},
["Base de l’ancre"] = {
417779,
},
["Déflagration de rayon"] = {
417780,
},
["Très gros aimant"] = {
417781,
417813,
},
["Martèlement définit peur"] = {
417782,
},
["[DNT]Druid Portal Kill Credit"] = {
417783,
},
["GOTO souffrance"] = {
417784,
},
["Ping Sol – Mineur"] = {
417787,
},
["Ping Sol – Majeur"] = {
417788,
},
["Agonie ravageuse"] = {
417791,
417794,
417797,
417798,
},
["Les ténèbres…"] = {
417796,
},
["Moins de 20 % de vie"] = {
417801,
},
["NAK Test Spell 6 [DNT]"] = {
417804,
},
["Esprit de coopération"] = {
417805,
},
["Décharge fourchue"] = {
417808,
},
["Transfert du Rêve"] = {
417809,
},
["Cacher B"] = {
417810,
},
["Cacher C"] = {
417811,
},
["Trompeuse temporelle"] = {
417814,
},
["Une amitié prévisible"] = {
417815,
},
["Item Push - Sundered Shackles Key [DNT]"] = {
417817,
},
["Cacher A annuler"] = {
417818,
},
["Cacher B annuler"] = {
417819,
},
["Cacher C annuler"] = {
417820,
},
["Cacher D"] = {
417821,
},
["Cacher E"] = {
417822,
},
["Cacher F"] = {
417823,
},
["Cacher G"] = {
417824,
},
["Cacher H"] = {
417825,
},
["Cacher I"] = {
417826,
},
["Cacher J"] = {
417827,
},
["Cacher D annuler"] = {
417828,
},
["Cacher E annuler"] = {
417829,
},
["Cacher F annuler"] = {
417830,
},
["Cacher G annuler"] = {
417831,
},
["Cacher H annuler"] = {
417832,
},
["Cacher I annuler"] = {
417833,
},
["Rembobinage perturbé"] = {
417834,
},
["Cacher J annuler"] = {
417835,
},
["Portail vers Stormheim"] = {
417836,
},
["Entourage d’Irion"] = {
417837,
417841,
},
["Ancre à fil"] = {
417839,
},
["Charge de pollen"] = {
417846,
},
["Transfert de pollen"] = {
417847,
},
["Fascination"] = {
417855,
},
["Poussière du Rêve"] = {
417860,
},
["Rêve profond"] = {
417861,
},
["Aiding the Accord - Time Rifts - Quest Complete [DNT]"] = {
417862,
},
["Coffre actif"] = {
417863,
},
["(DNT) Darkness"] = {
417864,
},
["Fourrépines"] = {
417868,
},
["Luxuriance spontanée"] = {
417872,
417873,
417881,
},
["Nettoyer A"] = {
417874,
432370,
},
["Time Bubble Visual [DNT]"] = {
417878,
},
["Diablotins diaboliques"] = {
417884,
},
["Chevaucheur de tempête algarien"] = {
417888,
},
["Griffe putride"] = {
417899,
},
["Sablier de deux minutes"] = {
417902,
},
["Sablier de cinq minutes"] = {
417903,
},
["Bénédiction de la Garde de Tyr"] = {
417904,
},
["Sablier de dix minutes"] = {
417906,
},
["Sablier de trente minutes"] = {
417909,
},
["Sablier de soixante minutes"] = {
417912,
},
["[DNT] Fel Corruption Title"] = {
417913,
},
["[DNT] Faction Traitor Title"] = {
417914,
},
["(DNT) Activate Beacon"] = {
417916,
},
["(DNT) Beacon Light, Dispell Darkness"] = {
417918,
},
["Graine onirique active"] = {
417921,
},
["(DNT) Light"] = {
417923,
},
["Frappe imprégnée d’ordre"] = {
417926,
417932,
417933,
417936,
},
["Nettoyer B"] = {
417935,
432371,
},
["Trépas cramoisi"] = {
417937,
},
["Courroux de vaillance"] = {
417938,
418568,
418569,
418570,
418571,
418572,
},
["Pierre de Tyr résonnante"] = {
417939,
417957,
417959,
417960,
417961,
417967,
418080,
418115,
418127,
418268,
418291,
},
["Ruée de gladiateur"] = {
417940,
417941,
},
["Gerithus channel on fire attack [DNT]"] = {
417942,
},
["[DNT] Change Bear Name"] = {
417943,
},
["Nettoyer C"] = {
417947,
432372,
},
["10.0.7 - promo - WAR Machine - TOY - Dissolve In"] = {
417951,
},
["Purge des intrus"] = {
417955,
418010,
},
["Green dragon channel, flight fly [DNT]"] = {
417956,
},
["Épaulières quantiques"] = {
417963,
},
["Gants quantiques"] = {
417964,
},
["Plastron quantique"] = {
417965,
},
["Jambières quantiques"] = {
417966,
},
["Épée quantique"] = {
417968,
1286293,
},
["Masse quantique"] = {
417969,
1286292,
},
["Hache quantique"] = {
417973,
1286291,
},
["Estramaçon quantique"] = {
417974,
1286290,
},
["Bardiche quantique"] = {
417975,
1286289,
},
["Grand marteau quantique"] = {
417976,
1286288,
},
["Bâton quantique"] = {
417978,
1286287,
},
["Arme d’hast quantique"] = {
417979,
1286277,
},
["Arrêt de la chaleur"] = {
417980,
417981,
422656,
422659,
},
["Arc quantique"] = {
417982,
1286286,
},
["Arbalète quantique"] = {
417983,
1286285,
},
["Arme à feu quantique"] = {
417984,
1286284,
},
["Couteau quantique"] = {
417985,
1286283,
},
["Minor Find - Only Extra Action Area Triggers [DNT]"] = {
417986,
},
["Coup de poing quantique"] = {
417987,
1286282,
},
["Glaives de guerre quantiques"] = {
417988,
1286281,
},
["Baguette quantique"] = {
417989,
1286280,
},
["Focalisateur quantique"] = {
417990,
1286279,
},
["Bouclier quantique"] = {
417991,
1286278,
},
["Chaleur douce"] = {
417992,
417993,
},
["Tutorial - Clear All + Despawn [DNT]"] = {
417995,
},
["[DNT] Fire Site Marker Aura"] = {
417998,
},
["[DNT] Tutorial Site Marker Aura"] = {
417999,
437993,
},
["Amplification de vie"] = {
418011,
418012,
},
["Acquisitions et évaluations"] = {
418013,
},
["Retour de produit"] = {
418014,
},
["Cendres du crépuscule"] = {
418016,
},
["En-cas de pique-nique"] = {
418023,
},
["Corruption de Porte-Cendres"] = {
418024,
},
["Sceau des corrompus"] = {
418025,
},
["Bébé roncecorne"] = {
418029,
418955,
},
["Appel de la Sentinelle"] = {
418031,
},
["Embrassez les ténèbres"] = {
418033,
},
["Kill Credit: Grapple Used [DNT]"] = {
418035,
},
["Anguilli’dan"] = {
418036,
418939,
},
["Palsambleu"] = {
418038,
418931,
},
["Porte-ruine"] = {
418039,
418950,
},
["Invocation d’un arbre"] = {
418040,
418044,
418048,
424045,
},
["Exterminabot 9000"] = {
418041,
418905,
},
["Menu Rare A"] = {
418042,
},
["Menu Commun A"] = {
418043,
},
["Dragonnet de guerre d’obsidienne"] = {
418045,
418902,
},
["POUR LA HORDE !"] = {
418046,
},
["POUR L’ALLIANCE !"] = {
418047,
},
["N’Rubis"] = {
418050,
418904,
},
["Attracteur commun"] = {
418052,
},
["Attracteur épique"] = {
418053,
},
["Attracteur rare"] = {
418055,
},
["Menu Rare B"] = {
418064,
},
["Menu Épique B"] = {
418066,
},
["Menu Commun B"] = {
418067,
},
["Menu Rare C"] = {
418068,
},
["Frottis de la tablette"] = {
418069,
},
["Menu Épique C"] = {
418070,
},
["Sens de combat"] = {
418071,
419609,
419611,
419616,
},
["Menu Commun C"] = {
418072,
},
["Miroir des lendemains fracturés"] = {
418076,
418527,
418773,
418774,
418775,
418776,
},
["Placeholder: Damage Debuff [DNT]"] = {
418077,
},
["Pattie"] = {
418078,
},
["Tobias"] = {
418079,
},
["Voies temporelles tordues"] = {
418083,
418092,
},
["Boulet de canon kultirassien"] = {
418088,
},
["10.1.7 Prologue / 10.2.0 Intro Quest Launch"] = {
418090,
},
["Lancer de rêves"] = {
418096,
},
["Force d’Attrape-rêves"] = {
418097,
},
["Rêverie légère"] = {
418098,
},
["Mixage"] = {
418099,
},
["Cueilleur du Rêve"] = {
418100,
},
["Puissant mana"] = {
418101,
},
["Gruge temporelle"] = {
418102,
418103,
418148,
},
["Contribution"] = {
418104,
418175,
418214,
418215,
418300,
},
["Nathanos Portal [DNT]"] = {
418106,
},
["Sélection des dégâts du tank"] = {
418116,
},
["Poussée de monnaie"] = {
418117,
418118,
},
["Current Target - Reward World Text [DNT]"] = {
418130,
},
["Gloire à l’Alliance !"] = {
418137,
418152,
},
["Sélection importante"] = {
418141,
},
["Le pouvoir doit être à moi"] = {
418145,
},
["Self - Reward World Text [DNT]"] = {
418146,
429425,
429840,
430259,
430268,
1235310,
1235474,
1240299,
1240515,
},
["Max A FX Test Priest less lesser shadowform"] = {
418150,
},
["Tempête de lames de scie"] = {
418159,
418160,
418162,
418171,
},
["Blizzard zélé"] = {
418161,
418163,
},
["Minor Find Tutorial Energize Area Trigger [DNT]"] = {
418165,
},
["Influx de vie"] = {
418166,
},
["Minor Find Tutorial De-Energize Area Triggers [DNT]"] = {
418168,
},
["[DNT] Area Trigger: In Traitor's Rest"] = {
418170,
434914,
},
["Tutorial - Used Energize Ability [DNT]"] = {
418172,
},
["Tutorial - Used De-Energize Ability [DNT]"] = {
418173,
},
["[DNT] AA Collection - Surveying Relic 01; Riverbed"] = {
418174,
},
["[DNT] AA Collection - Dowsing Relic 01; Observatory"] = {
418177,
},
["Peur des fanatiques"] = {
418178,
},
["Plaques de Vengeur de la Lumière"] = {
418179,
},
["Armes de Vengeur de la Lumière"] = {
418181,
},
["Secrets de la secte anonyme"] = {
418182,
},
["Lames d’Onyx de sang"] = {
418183,
},
["Torch Area Trigger"] = {
418186,
423240,
423241,
423242,
423243,
423244,
423245,
423254,
423255,
423272,
423421,
423443,
423449,
423453,
423966,
1215465,
},
["Gangrène algide"] = {
418188,
},
["Purge gangrenée"] = {
418192,
418193,
418194,
419244,
423012,
},
["[DNT] Kill Credit: Apply Heat"] = {
418196,
},
["[DNT] Kill Credit: Stop Heat"] = {
418197,
},
["Minor Find Tutorial Excavating Only Area Trigger [DNT]"] = {
418198,
},
["Brûlure infinie"] = {
418200,
},
["Bulle de pluie"] = {
418201,
},
["Chute dans le Rêve"] = {
418203,
},
["Chronodécalage"] = {
418204,
},
["Summon Dream Creature 1 [DNT]"] = {
418205,
},
["Force Cast Summon [DNT]"] = {
418206,
429850,
429851,
},
["Summon Dream Creature 2 [DNT]"] = {
418207,
},
["Flamme renforcée"] = {
418216,
},
["Catcher 2 [DNT]"] = {
418219,
418221,
447434,
},
["Destruction d’âmes"] = {
418222,
418231,
},
["[DNT] Green Channel"] = {
418223,
},
["Combat Ready [DNT]"] = {
418224,
},
["Protection de maccarbre"] = {
418228,
418230,
},
["Essaim amer"] = {
418233,
418234,
},
["[DNT] Controller: Area Trigger 01"] = {
418239,
},
["[DNT] Controller: Area Trigger 02"] = {
418242,
},
["[DNT] Controller: Ping from Area Trigger 01"] = {
418248,
},
["Rain Bubble Jump [DNT]"] = {
418255,
},
["Enchaîneur gangrené"] = {
418257,
},
["We're Walking! [DNT]"] = {
418260,
418349,
},
["Emprise du Vide"] = {
418262,
1234560,
1242623,
1250054,
1250055,
},
["En attente d’Épicime"] = {
418270,
},
["Pointe ravageuse"] = {
418271,
418330,
418414,
418415,
419769,
419809,
419811,
419812,
},
["Superfloraison"] = {
418272,
430459,
},
["Override Aura DNT"] = {
418273,
466756,
467107,
467116,
},
["Victime désignée du supplice"] = {
418274,
418290,
422334,
422776,
422783,
422784,
422786,
422793,
422794,
422795,
422803,
422954,
422961,
424136,
425669,
425705,
425708,
426088,
426104,
426107,
430672,
430673,
430674,
},
["Fracasser le verrou temporel"] = {
418276,
},
["Kill Credit: Time Lock DNT"] = {
418279,
},
["Frappe de suzerain"] = {
418280,
},
["[DNT] Create Skip"] = {
418281,
},
["[DNT] Campaign Skip Check"] = {
418282,
},
["Wyrm arborescent de bon augure"] = {
418286,
},
["Dowsing - Igira's Watch - Trader Scene [DNT]"] = {
418293,
},
["Step 03 Focus [DNT]"] = {
418299,
},
["Summon Geology Textbook [DNT]"] = {
418301,
},
["Maintain Summoned Geology Textbook [DNT]"] = {
418303,
},
["Igira's Watch Scene Complete [DNT]"] = {
418305,
},
["En souvenir de Garrosh Hurlenfer"] = {
418306,
},
["La commande est prête !"] = {
418317,
},
["Les Ténèbres et comment les lancer"] = {
418319,
},
["Chronovolée"] = {
418328,
418331,
418338,
},
["Triomphe de Gjalerbron"] = {
418329,
},
["Puissance du roi"] = {
418333,
},
["Ruine d’Ymiron"] = {
418335,
},
["Poussière onirique"] = {
418336,
425311,
},
["Marteau chronoforgé"] = {
418340,
},
["Menu Épique D"] = {
418341,
},
["Cancel: Dream [DNT]"] = {
418342,
},
["[DNT] Fade Back"] = {
418343,
},
["[DNT] Transition to Party"] = {
418344,
},
["Poussée onirique"] = {
418351,
433831,
},
["Menu Épique E"] = {
418352,
},
["Menu Rare D"] = {
418353,
},
["Menu Rare E"] = {
418354,
},
["Menu Commun D"] = {
418355,
},
["Menu Commun E"] = {
418356,
},
["Expert"] = {
418357,
418416,
},
["Pousser l’avantage"] = {
418359,
418360,
418361,
},
["Fleur magique"] = {
418397,
422945,
},
["Rain Bubble Spawn [DNT]"] = {
418398,
},
["Invocation de la pluie"] = {
418399,
422616,
},
["Summon Rain [DNT]"] = {
418400,
},
["Nettoyer D"] = {
418401,
432373,
},
["Faveur des terres de Feu"] = {
418402,
418403,
423050,
423052,
},
["Cancel: Rain [DNT]"] = {
418404,
},
["Éclaboussure de bulle"] = {
418405,
419086,
419130,
},
["[DNT] Override Bubble Button"] = {
418407,
},
["[DNT] Final conversation complete"] = {
418409,
418994,
},
["Conduit verdoyant"] = {
418410,
418523,
418562,
418579,
},
["When Revenge Burns Green - Blocker Aura [DNT]"] = {
418413,
},
["Cible lumineuse"] = {
418419,
},
["[DNT]Calamitous Strike"] = {
418421,
},
["Donne une note"] = {
418422,
419099,
},
["Invocation de diablotin surpuissant"] = {
418425,
},
["Invocation de chasseur corrompu surpuissant"] = {
418426,
},
["Tutorial - Major Find JUST Excavation Area Trigger [DNT]"] = {
418429,
},
["Nettoyer E"] = {
418432,
432374,
},
["Fabrication de tablette"] = {
418446,
},
["Maillet mécanique"] = {
418448,
},
["Gangrorage surpuissant"] = {
418453,
418455,
1279575,
},
["Trahison dentelée"] = {
418454,
},
["Morsure de l’ombre surpuissante"] = {
418467,
},
["[DNT] Flame Dryad Aura"] = {
418475,
},
["Nourriture du Rêve"] = {
418478,
418482,
418484,
},
["Lâcher le fragment"] = {
418479,
},
["Drain d’âmes"] = {
418493,
418497,
418498,
},
["Bruine légère"] = {
418499,
},
["Feu de bibliothèque"] = {
418502,
},
["Tutorial - Major Find - Clear All + Despawn [DNT]"] = {
418504,
},
["Assign Kill Credit to Player Target ONLY - Points 0 [DNT]"] = {
418512,
},
["Idole face à la cible"] = {
418517,
465853,
},
["[DNT] Start Scene"] = {
418519,
1223954,
1233371,
1281513,
},
["Échardes suppurantes"] = {
418520,
418522,
},
["Bond du chaos"] = {
418526,
418528,
418553,
},
["[DNT]Make Druids Attack Player"] = {
418529,
},
["[DNT] Summon Unborn - Own Dest"] = {
418530,
},
["Éclatement de viscères"] = {
418531,
418532,
418533,
419134,
424344,
424456,
426976,
429346,
430477,
430479,
430482,
},
["Écorce explosive"] = {
418534,
418535,
418536,
418537,
418538,
431579,
},
["Invocation de traqueffrois"] = {
418540,
418543,
},
["Tutorial - Major Find Area Trigger [DNT]"] = {
418551,
},
["Teleport to Krokuun [DNT]"] = {
418552,
419594,
},
["Tutorial - Excavation Started For Real Ping [DNT]"] = {
418556,
},
["19e anniversaire de WoW"] = {
418563,
},
["Graines de corruption"] = {
418564,
418565,
418574,
418575,
418586,
},
["Barrel Ride [DNT]"] = {
418567,
419264,
422468,
1219006,
1219008,
1219710,
1219718,
},
["Mi-temps"] = {
418573,
418577,
},
["Quart-temps"] = {
418580,
418581,
},
["Métamorphose – Exemplaire d’Alex S."] = {
418583,
},
["Enchaînement de sable"] = {
418588,
},
["Rênes quantiques"] = {
418593,
},
["[DNT] Gnolls Defeated"] = {
418594,
},
["Assign Kill Credit to Player and Group - Points 0 [DNT]"] = {
418596,
},
["Gelée temporelle"] = {
418602,
418603,
},
["Feux follets serviables"] = {
418604,
418739,
418751,
418762,
422449,
427362,
427363,
427364,
430777,
},
["Illusory Scroll of Youth - gossip adds to player bag [DNT]"] = {
418606,
},
["Fin désastreuse"] = {
418610,
419048,
419100,
419125,
422177,
429607,
429620,
},
["Summon Disturbed Earth [DNT]"] = {
418612,
},
["Maintain Disturbed Earth [DNT]"] = {
418613,
},
["Gangrarmure surpuissante"] = {
418616,
},
["Backup Vindicaar Teleport [DNT]"] = {
418618,
},
["[DNT] Rotpaw Engaged Credit"] = {
418620,
},
["Dévotion fanatique"] = {
418621,
},
["Rafale de mandibules"] = {
418622,
418623,
},
["Nettoyer F"] = {
418626,
432375,
},
["Menu Épique F"] = {
418627,
},
["Menu Commun F"] = {
418628,
},
["Menu Rare F"] = {
418629,
},
["Grondebond de la poussée onirique"] = {
418630,
418631,
418633,
418638,
},
["Donner A"] = {
418634,
418646,
418648,
},
["Annulation d’incantation"] = {
418643,
},
["Mal des failles"] = {
418644,
1250953,
1252698,
1252699,
1252740,
1252908,
},
["Flore-furie de la poussée onirique"] = {
418652,
},
["Barrière de ronces renouvelée"] = {
418653,
},
["Ronces calcinées"] = {
418655,
},
["Pies de la poussée onirique"] = {
418656,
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
["Soulstone CD Clear [DNT]"] = {
418678,
},
["[DNT] Departed Camp Credit"] = {
418679,
},
["Dépassement des limites"] = {
418683,
430839,
430849,
430861,
430929,
430932,
431133,
431134,
431138,
431139,
431144,
},
["Déployer les bombardiers nains"] = {
418684,
419634,
419643,
},
["Assistants de la poussée onirique"] = {
418694,
418699,
},
["Monter Ab’leth"] = {
418715,
},
["Unpause [DNT]"] = {
418721,
},
["Combat Phase - Enter [DNT]"] = {
418722,
432506,
1227660,
},
["Unpause Timer [DNT]"] = {
418723,
},
["Nettoyer G"] = {
418724,
432376,
},
["Combat Phase - Cancel [DNT]"] = {
418725,
432507,
1227661,
},
["Pause Timer [DNT]"] = {
418726,
},
["Menu Commun G"] = {
418727,
},
["Donner G"] = {
418728,
418734,
418737,
},
["Menu Rare G"] = {
418729,
},
["Menu Épique G"] = {
418730,
},
["Arzaal Guardian [DNT]"] = {
418731,
418732,
426049,
},
["Rayon fracassant"] = {
418733,
418735,
1281789,
},
["Verrouillage A"] = {
418741,
},
["Verrouillage B"] = {
418742,
},
["Verrouillage C"] = {
418743,
},
["Apprentissages de la poussée onirique"] = {
418744,
},
["Verrouillage D"] = {
418745,
},
["Verrouillage E"] = {
418746,
},
["Verrouillage F"] = {
418747,
},
["Verrouillage G"] = {
418748,
},
["Verrouillage K"] = {
418749,
420643,
},
["Verrouillage I"] = {
418750,
},
["Verrouillage J"] = {
418752,
},
["Puissante berceuse"] = {
418754,
418756,
418759,
424613,
424682,
424683,
},
["Bloqueur de métamorphose"] = {
418760,
},
["Marcheur vert de la poussée onirique"] = {
418769,
418770,
418777,
418786,
419077,
},
["[DNT] Summon T0 - Aura"] = {
418771,
},
["Nettoyer H"] = {
418780,
432377,
},
["Nettoyer I"] = {
418781,
432378,
},
["Nettoyer J"] = {
418782,
432380,
},
["Menu Rare H"] = {
418785,
},
["Donner H"] = {
418788,
418800,
418801,
},
["Menu Commun I"] = {
418789,
418963,
},
["Menu Épique H"] = {
418799,
},
["Défenseur de la vraie voie temporelle"] = {
418806,
},
["Private Conversation and Send Event [DNT]"] = {
418809,
},
["Loups solitaires de la poussée onirique"] = {
418810,
},
["[DNT] Play Whelp Racing Client Scene"] = {
418811,
},
["Autonome"] = {
418813,
418814,
418834,
418838,
},
["Artéfact perdu dans le temps"] = {
418815,
418832,
418840,
418959,
419114,
419187,
419188,
419189,
419190,
},
["[DNT] Teleport Race 001 - Repeatable"] = {
418817,
},
["[DNT] Teleport Race 002 - Repeatable"] = {
418818,
},
["[DNT] Teleport Race 003 - Repeatable"] = {
418819,
},
["[DNT] Teleport Race 004 - Repeatable"] = {
418820,
},
["[DNT] Teleport Race 005 - Repeatable"] = {
418821,
},
["[DNT] Delay Race Quit Teleport"] = {
418823,
},
["[DNT] Spellvis for Destroyed Spear"] = {
418825,
},
["Porter les lunettes de soleil de Pedgi"] = {
418826,
},
["Menu Rare I"] = {
418839,
},
["Meute de chasseurs de la poussée onirique"] = {
418842,
},
["Grant Pedgi's Sunglasses [DNT]"] = {
418845,
},
["Calot de belliciste"] = {
418848,
},
["Robe de belliciste"] = {
418849,
},
["Éventreur de belliciste"] = {
418850,
},
["Sac de matériel de belliciste en plaques"] = {
418851,
},
["Sac d’équipement de belliciste en plaques"] = {
418852,
},
["Sac d’armure de belliciste en plaques"] = {
418853,
},
["Culotte de belliciste"] = {
418854,
},
["Sac de matériel de belliciste en mailles"] = {
418855,
},
["Sac d’équipement de belliciste en mailles"] = {
418856,
},
["Sac d’armure de belliciste en mailles"] = {
418858,
},
["Cuissards de belliciste"] = {
418859,
},
["Garde-jambes de belliciste"] = {
418860,
},
["Jambières de belliciste"] = {
418861,
},
["Sac d’habillement de belliciste en cuir"] = {
418862,
},
["Sac de matériel de belliciste en cuir"] = {
418863,
},
["Sac d’équipement de belliciste en cuir"] = {
418864,
},
["Sac d’armure de belliciste en cuir"] = {
418865,
},
["Bassinet de belliciste"] = {
418866,
},
["Grand heaume de belliciste"] = {
418867,
},
["Sac de matériel de belliciste en tissu"] = {
418868,
},
["Sac d’équipement de belliciste en tissu"] = {
418869,
},
["Sac d’armure de belliciste en tissu"] = {
418870,
},
["Cotte de mailles de belliciste"] = {
418871,
},
["Cabasset de belliciste"] = {
418872,
},
["Menu Épique I"] = {
418873,
},
["Cuirasse de belliciste"] = {
418874,
},
["Tabard du Fléau victorieux"] = {
418875,
},
["Garde-paix du Valhalas"] = {
418876,
},
["Frappe-cœur du Valhalas"] = {
418877,
},
["Tabard utopique"] = {
418878,
},
["Pierre tombale soulevée"] = {
418879,
},
["Bras d’une horreur inconnue"] = {
418880,
},
["Sablier titanesque"] = {
418881,
},
["Lame courte de gardien titan"] = {
418882,
},
["Laisse de chien de soufre"] = {
418883,
},
["Bouclier de subjugateur"] = {
418884,
},
["Système de verrouillage doublé d’acier"] = {
418885,
},
["Parasite dentelé"] = {
418886,
},
["Rênes de vainqueur lié au Fléau"] = {
418887,
},
["Rênes de griffon noir vorace"] = {
418888,
},
["Bâton touché par la peste"] = {
418889,
},
["Espauliers du seigneur du Feu"] = {
418891,
421695,
421697,
421698,
421699,
421706,
421707,
421708,
421710,
421711,
421712,
421714,
421715,
421716,
421717,
421718,
421719,
421720,
421721,
421722,
421723,
421724,
421725,
421726,
421728,
421729,
421731,
421732,
421733,
421734,
421736,
421737,
421738,
421739,
},
["Fragment paracausal de Shalamayne"] = {
418895,
},
["Canon à main suralimenté"] = {
418900,
},
["Mécalame à énergie de l’Ordre"] = {
418901,
},
["Baliste nord"] = {
418903,
},
["Tranchoir de chauvin"] = {
418906,
},
["Robe de chauvin"] = {
418907,
},
["Sac de matériel de chauvin en plaques"] = {
418908,
},
["Sac d’équipement de chauvin en plaques"] = {
418909,
},
["Sac d’armure de chauvin en plaques"] = {
418910,
},
["Culotte de chauvin"] = {
418911,
},
["Sac d’habillement de chauvin en mailles"] = {
418912,
},
["Sac de matériel de chauvin en mailles"] = {
418913,
},
["Sac d’équipement de chauvin en mailles"] = {
418914,
},
["Sac d’armure de chauvin en mailles"] = {
418915,
},
["Cuissards de chauvin"] = {
418916,
},
["Garde-jambes de chauvin"] = {
418917,
},
["Jambières de chauvin"] = {
418918,
},
["Sac de matériel de chauvin en cuir"] = {
418919,
},
["Sac d’équipement de chauvin en cuir"] = {
418920,
},
["Sac d’armure de chauvin en cuir"] = {
418921,
},
["Chaperon de chauvin"] = {
418922,
},
["Bassinet de chauvin"] = {
418923,
},
["Gand heaume de chauvin"] = {
418924,
},
["Thorax de chauvin"] = {
418925,
},
["Sac de matériel de chauvin en tissu"] = {
418926,
},
["Sac d’équipement de chauvin en tissu"] = {
418927,
},
["Sac d’armure de chauvin en tissu"] = {
418928,
},
["Cabasset de chauvin"] = {
418929,
},
["Cuirasse de chauvin"] = {
418930,
},
["Son regard focalisé"] = {
418932,
},
["Baguette d’Infiero"] = {
418933,
},
["Cor du Loup de guerre blanc"] = {
418934,
},
["Martelet hérétique"] = {
418935,
},
["Taillecœur"] = {
418936,
},
["Main de l’Ordre"] = {
418937,
},
["Givreflèche"] = {
418940,
},
["Cognée couverte de gangrène"] = {
418942,
},
["Arme d’hast gangrimprégnée"] = {
418943,
},
["Ensemble : armure cérémonielle du Valhalas"] = {
418944,
},
["Ensemble : vêtements du donneur de vie"] = {
418945,
},
["Ensemble : haubert de discipline"] = {
418946,
},
["Ensemble : vêtements convenables"] = {
418947,
},
["Régulateur de projection d’énergie"] = {
418948,
},
["Couteau énergétique"] = {
418949,
},
["Écraseur d’os démoniaque"] = {
418951,
},
["Outil de retrait de défaut"] = {
418952,
421659,
},
["Lame du Fléau maudite"] = {
418953,
},
["Griffes dévorantes"] = {
418954,
},
["Grand maillet marqué"] = {
418956,
},
["Bardiche trombe-d’os"] = {
418957,
},
["Grand arc chancreux"] = {
418958,
},
["Invocation de boutures nocives"] = {
418960,
},
["Time-Soaked Aura [DNT]"] = {
418964,
},
["Dépôt d’artéfact perdu dans le temps"] = {
418965,
},
["Mentalité de groupe"] = {
418966,
418970,
},
["[DNT]Cancel All Whelp Daycare Fetch Finale Convos"] = {
418968,
},
["[DNT] Kill Credit - Delay"] = {
418971,
},
["Menu Rare J"] = {
418979,
},
["Menu Épique J"] = {
418982,
},
["Quest - Downbeat Data - Abandon or Complete [DNT]"] = {
418983,
},
["Menu Commun J"] = {
418984,
},
["Ping Owlbear Cub [DNT]"] = {
418987,
},
["Transform into Adult Owlbear [DNT]"] = {
418989,
},
["Malédiction du maccarbre"] = {
418990,
},
["[DNT] Q03 - Dummy Aura"] = {
418998,
},
["Bouclier de sable"] = {
418999,
},
["Pennon de pilote en bronze"] = {
419002,
},
["Amulette du combattant verdoyant sertie de joyaux"] = {
419004,
},
["Chevalière du combattant verdoyant sertie de joyaux"] = {
419005,
},
["Masque résistant du combattant verdoyant"] = {
419006,
},
["Plastron résistant du combattant verdoyant"] = {
419007,
},
["Chausses résistantes du combattant verdoyant"] = {
419008,
},
["Protège-épaules résistants du combattant verdoyant"] = {
419009,
},
["Gants résistants du combattant verdoyant"] = {
419010,
},
["Bottes résistantes du combattant verdoyant"] = {
419011,
},
["Bandelettes résistantes du combattant verdoyant"] = {
419012,
},
["Ceinture résistante du combattant verdoyant"] = {
419013,
},
["Capuche adamantine du combattant verdoyant"] = {
419014,
},
["Cotte de mailles adamantine du combattant verdoyant"] = {
419015,
},
["Jambières adamantines du combattant verdoyant"] = {
419016,
},
["Épaulettes adamantines du combattant verdoyant"] = {
419017,
},
["Gantelets adamantins du combattant verdoyant"] = {
419018,
},
["Bottines adamantines du combattant verdoyant"] = {
419019,
},
["Crispins adamantins du combattant verdoyant"] = {
419020,
},
["Ceinturon adamantin du combattant verdoyant"] = {
419021,
},
["Pelisse du combattant verdoyant en trame-sauvage"] = {
419022,
},
["Tunique du combattant verdoyant en trame-sauvage"] = {
419023,
},
["Bottines du combattant verdoyant en trame-sauvage"] = {
419024,
},
["Gants du combattant verdoyant en trame-sauvage"] = {
419025,
},
["Chaperon du combattant verdoyant en trame-sauvage"] = {
419026,
},
["Jambières du combattant verdoyant en trame-sauvage"] = {
419027,
},
["Protège-épaules du combattant verdoyant en trame-sauvage"] = {
419028,
},
["Écharpe du combattant verdoyant en trame-sauvage"] = {
419029,
},
["Poignets du combattant verdoyant en trame-sauvage"] = {
419030,
},
["Garde-bras du combattant verdoyant en draconium"] = {
419031,
},
["Cuirasse du combattant verdoyant en draconium"] = {
419032,
},
["Gantelets du combattant verdoyant en draconium"] = {
419033,
},
["Grèves du combattant verdoyant en draconium"] = {
419034,
},
["Heaume du combattant verdoyant en draconium"] = {
419035,
},
["Espauliers du combattant verdoyant en draconium"] = {
419036,
},
["Solerets du combattant verdoyant en draconium"] = {
419037,
},
["Sangle du combattant verdoyant en draconium"] = {
419038,
},
["Médaillon du combattant verdoyant"] = {
419039,
},
["Insigne d’empressement du combattant verdoyant"] = {
419040,
},
["Emblème du combattant verdoyant"] = {
419041,
},
["Lunettes du combattant verdoyant en tissu"] = {
419042,
},
["Lunettes du combattant verdoyant en cuir"] = {
419043,
},
["Lunettes du combattant verdoyant en mailles"] = {
419044,
},
["Lunettes du combattant verdoyant en plaques"] = {
419045,
},
["Fel Magic [DNT]"] = {
419049,
},
["Sables régénérateurs"] = {
419052,
420532,
},
["Venin en fusion"] = {
419054,
419056,
427052,
},
["Ping Oman seigneur Creuseplaie"] = {
419055,
},
["Fel Empowered [DNT]"] = {
419064,
},
["[DNT] To Headquarters"] = {
419065,
},
["Fel Channel Large [DNT]"] = {
419067,
},
["Cosmetic - Spit Water"] = {
419074,
},
["Décret du Primat désigné"] = {
419075,
},
["Défenseurs de la poussée onirique"] = {
419079,
419081,
419092,
419147,
419148,
419149,
419151,
},
["[DNT] - Area Trigger Spell"] = {
419083,
1219597,
1219720,
},
["Annuler pose"] = {
419085,
},
["Consomption temporelle"] = {
419087,
},
["[DNT] Grow Missile"] = {
419088,
},
["[DNT] Grow Aura"] = {
419090,
},
["Boss Cosmetic [DNT]"] = {
419093,
},
["Crystal Visual [DNT]"] = {
419096,
419366,
443807,
},
["Vainqueur – Pose c"] = {
419098,
},
["Winner - Pose 1h"] = {
419101,
},
["[DNT] Kill Credit: Lord Hel'nurath Slain"] = {
419108,
},
["Crescendo séraphique"] = {
419110,
},
["[DNT] RTC: Cinematic Canceled or Completed"] = {
419111,
},
["[DNT] Kill Credit: Lysander Protected"] = {
419112,
},
["Piège bâillonnant"] = {
419116,
},
["Forme de Dragon"] = {
419117,
1240864,
},
["Play Scene TBB [DNT]"] = {
419120,
},
["Descente en flammes"] = {
419123,
440473,
},
["Brew Barrel Cosmetic [DNT]"] = {
419131,
},
["Rolling Barrel Cosmetic [DNT]"] = {
419133,
},
["Voie temporelle contractée"] = {
419136,
},
["[DNT] Kill Credit: Portal Closed"] = {
419137,
},
["[DNT] Exit Boss Instance Aura"] = {
419138,
},
["Avant-garde glorieuse – Son uniquement"] = {
419139,
},
["Cancel Hammer [DNT]"] = {
419141,
},
["[DNT] Generic Sound Squisher - NPC Combat Reducer"] = {
419143,
},
["Charge Visual [DNT]"] = {
419145,
},
["10.1.5 Secrets - Idol Secret 1 - Complete Spell"] = {
419146,
},
["Mot de pouvoir : Mrglflurg"] = {
419150,
},
["Area Trigger Circle Visual [DNT]"] = {
419152,
},
["Fanatisme gangrené"] = {
419153,
},
["Trigger RTC [DNT]"] = {
419154,
419455,
431174,
432339,
1226884,
1227758,
1227940,
1227947,
1236509,
1255628,
},
["[DNT] Kill Credit: Moonwell Visited"] = {
419156,
},
["Cri de remontrance"] = {
419157,
},
["Cratère"] = {
419158,
419507,
419508,
},
["[DNT] Teleport: To Moonwell"] = {
419159,
},
["Créer une étincelle des rêves"] = {
419168,
429179,
},
["Poison déchirant"] = {
419169,
419173,
},
["Ember Visual [DNT]"] = {
419170,
},
["[DNT] Quantum Teleport: Location 002"] = {
419171,
},
["[DNT] Quantum Teleport: Location 003"] = {
419172,
},
["Entaille chaotique"] = {
419174,
},
["Spawn Visual [DNT]"] = {
419175,
464206,
464302,
473217,
474074,
1232171,
1244053,
1251518,
},
["Despawn Visual [DNT]"] = {
419176,
},
["[DNT] Quantum Teleport: Location 001"] = {
419177,
},
["Soies de la secte anonyme"] = {
419178,
},
["Inspiration valeureuse"] = {
419179,
},
["[DNT] Quantum Teleport: Location 004"] = {
419180,
},
["[DNT] Summon T2 - Aura"] = {
419192,
},
["Play Scene TTT [DNT]"] = {
419193,
},
["Feux follets de la poussée onirique"] = {
419195,
},
["Montrez-moi"] = {
419197,
},
["Marcheur feu follet"] = {
419198,
419222,
},
["Play Scene TPT [DNT]"] = {
419200,
},
["(DNT) Cancel Red Dragon Egg Carrying Aura (MA)"] = {
419208,
},
["Souffle profanateur"] = {
419210,
419211,
455931,
455932,
1217646,
1217648,
},
["[DNT] Fel Corrupted Champion Name"] = {
419213,
},
["Déverrouille la nourricerie draconique."] = {
419215,
},
["[DNT] Fel Corrupted You"] = {
419218,
},
["Destruction de pierre d’âme"] = {
419219,
419642,
419653,
419656,
419905,
420287,
420322,
420323,
},
["Uniforme d’onyx de sang"] = {
419220,
},
["Send Start Event [DNT]"] = {
419224,
},
["[DNT] No Laughing Matter Guardian - Suzannah"] = {
419225,
419226,
},
["Send Complete Event [DNT]"] = {
419227,
},
["Sortie de pause !"] = {
419228,
419319,
},
["[DNT] EAB Spot Unpause"] = {
419233,
419318,
},
["Mode d’analyse"] = {
419234,
423560,
},
["Luxuriance de la poussée onirique"] = {
419236,
},
["Throw Forge Ember [DNT]"] = {
419238,
},
["Vents oniriques"] = {
419239,
},
["Battement gangrené"] = {
419241,
},
["Archives d’Azeroth"] = {
419242,
},
["Ironus Reforges [DNT]"] = {
419243,
},
["Fish Guardian [DNT]"] = {
419245,
},
["Carpe courageuse"] = {
419246,
},
["Arcanes du haut érudit"] = {
419249,
},
["Sword Visual [DNT]"] = {
419250,
},
["Holding Tongs [DNT]"] = {
419251,
},
["Bulle courageuse"] = {
419253,
419272,
419947,
419948,
419950,
419951,
420589,
},
["Protection d’Ysera"] = {
419256,
},
["Hold Up Sword [DNT]"] = {
419257,
},
["Ysera's Ward - effect on invis bunny in temple [DNT]"] = {
419258,
},
["Ysera's Ward - effect on invis bunny in temple - FLOAT [DNT]"] = {
419260,
},
["Lacération du chef de guerre"] = {
419261,
419262,
},
["Nova horrifiante"] = {
419263,
},
["Lumière du lion"] = {
419267,
419268,
},
["Rewinding Time [DNT]"] = {
419269,
},
["[DNT] Screen Effect: Blackout"] = {
419270,
},
["Chronostase"] = {
419271,
},
["Immolation solaire"] = {
419274,
},
["Time Charge [DNT]"] = {
419276,
},
["[DNT] Ping!: Fight Me"] = {
419283,
},
["[DNT] Ping!: Ignore Me"] = {
419284,
},
["[DNT] Area Trigger: Fight Arko'narin"] = {
419285,
},
["Missile Trail [DNT]"] = {
419286,
},
["Brèche chaotique"] = {
419289,
419292,
419370,
},
["[DNT] Suzannah Confronts Cultist"] = {
419291,
},
["Plant Seeds [DNT]"] = {
419293,
},
["Exercice actif"] = {
419295,
419296,
},
["Pénitence ultime"] = {
419305,
421256,
421354,
421434,
421453,
421543,
421544,
421602,
432154,
},
["[DNT] Marking: Timeline Warning"] = {
419310,
},
["[DNT] Remove 1 stack"] = {
419311,
},
["[DNT] Marking: Change Display"] = {
419312,
},
["10.1.5 Secrets - Thinking Cap Tutorial - Complete Spell"] = {
419320,
},
["10.1.5 Secrets - Thinking Cap Secret 1 - Complete Spell"] = {
419321,
},
["10.1.5 Secrets - Torch Tutorial - Complete Spell"] = {
419322,
},
["10.1.5 Secrets - Torch Secret 1 - Complete Spell"] = {
419323,
},
["10.1.5 Secrets - Idol Tutorial - Complete Spell"] = {
419324,
},
["Donne la liste"] = {
419325,
},
["Gouffre d’infinité"] = {
419327,
419328,
},
["Expiration brûlante"] = {
419329,
},
["Colère de la Légion"] = {
419331,
419332,
419333,
419334,
419335,
419336,
1247004,
1247005,
1247006,
1247007,
1247008,
1272245,
},
["Rempart du désordre"] = {
419337,
419338,
},
["Gouffre radieux"] = {
419339,
},
["Hurlesang, la puissance du chef de guerre"] = {
419341,
},
["Chevaucheur terrifiant de la veillée"] = {
419345,
},
["Expiration de bronze"] = {
419351,
},
["Name Override [DNT]"] = {
419353,
429841,
1223559,
1260578,
1263646,
1263650,
1297864,
1297868,
1299259,
1299260,
1299261,
1299262,
},
["Gangrepierre fragile"] = {
419355,
},
["Fracas infernal"] = {
419356,
419509,
},
["Treant Spawn Spell [DNT]"] = {
419359,
},
["[DNT]Ping Buri to Walk Away"] = {
419361,
},
["Teleport Out [DNT]"] = {
419365,
443334,
},
["Charme de soigneur du Rêve"] = {
419368,
420740,
420750,
420751,
420754,
},
["[DNT]Make Portal Give Credit"] = {
419369,
},
["Cible de vol à dos de Dragon"] = {
419371,
1235384,
},
["Ping Treant [DNT]"] = {
419372,
},
["[DNT] Ping!: Gotcha Back"] = {
419375,
},
["Remplacement de lunettes"] = {
419376,
},
["[DNT]Vyranoth Appear FX"] = {
419377,
},
["Ping Gardener [DNT]"] = {
419382,
},
["[DNT] Player: Portal to Stormwind"] = {
419384,
},
["Suprématie aérienne"] = {
419385,
},
["[DNT] Aerial Supremacy Credit"] = {
419387,
},
["[DNT] Sky Battle Time"] = {
419389,
432310,
},
["Brûleur infernal"] = {
419390,
},
["Green Dragon Breath at Treant [DNT]"] = {
419392,
},
["Cast Grow at Treant [DNT]"] = {
419395,
},
["Cacher K"] = {
419397,
},
["Cacher L"] = {
419398,
},
["Cacher M"] = {
419399,
},
["Cacher N"] = {
419400,
},
["Cacher O"] = {
419401,
},
["Cacher P"] = {
419402,
},
["Cacher Q"] = {
419403,
},
["Cacher R"] = {
419404,
},
["Cacher S"] = {
419406,
},
["Cacher T"] = {
419407,
},
["Cacher K annuler"] = {
419408,
},
["Le feu de l’action"] = {
419413,
419471,
},
["Place Crystal [DNT]"] = {
419414,
},
["Cast on Ember [DNT]"] = {
419415,
},
["[DNT]Kill Credit Vyranoth Appear"] = {
419418,
},
["Domaine infini"] = {
419421,
419423,
},
["Plant Seeds - Firehawk Intercept [DNT]"] = {
419426,
},
["Représailles enflammées"] = {
419429,
419437,
420337,
420420,
},
["[DNT]Lethka Leaves"] = {
419431,
},
["Fontaine de magma"] = {
419435,
419436,
419441,
419442,
419906,
420010,
420015,
},
["[DNT]Buri Flies Away to RTC"] = {
419438,
},
["Move Crystal [DNT]"] = {
419443,
},
["Radiance de bronze"] = {
419447,
},
["Radiance infinie"] = {
419448,
421057,
},
["Salut à la torche"] = {
419452,
},
["Affronter Odyn"] = {
419454,
419887,
},
["Trigger Spell and Cancel Auras, conditioned [DNT]"] = {
419456,
424358,
},
["Mortification de la chair"] = {
419457,
419462,
419465,
419468,
419469,
419470,
419472,
428596,
},
["Coalescence de la poussée onirique"] = {
419459,
430264,
},
["Option 1 [DNT]"] = {
419463,
},
["Option 2 [DNT]"] = {
419464,
},
["Option 3 [DNT]"] = {
419466,
},
["Fyrn"] = {
419467,
},
["Représailles démoniaques"] = {
419473,
},
["Ping Fyrakk [DNT]"] = {
419474,
},
["Chapel quantique en plaques"] = {
419476,
},
["Chapel quantique en mailles"] = {
419477,
},
["Chapel quantique en cuir"] = {
419478,
},
["Chapel quantique en tissu"] = {
419479,
},
["Épaulières quantiques en plaques"] = {
419480,
},
["Épaulières quantiques en mailles"] = {
419481,
},
["Épaulières quantiques en cuir"] = {
419482,
},
["Épaulières quantiques en tissu"] = {
419483,
},
["Dragon Breath at Gardener [DNT]"] = {
419484,
},
["Rempart de la nature"] = {
419485,
420906,
420926,
420953,
432326,
},
["Gants quantiques en plaques"] = {
419486,
},
["Gants quantiques en mailles"] = {
419487,
},
["Gants quantiques en cuir"] = {
419488,
},
["Gants quantiques en tissu"] = {
419489,
},
["Plastron quantique en plaques"] = {
419490,
},
["Plastron quantique en mailles"] = {
419491,
},
["Plastron quantique en cuir"] = {
419492,
},
["Plastron quantique en tissu"] = {
419493,
},
["Jambes quantiques en plaques"] = {
419494,
},
["[DNT] Play Scene 02"] = {
419495,
},
["Jambes quantiques en mailles"] = {
419496,
},
["[DNT] Play Scene 03"] = {
419497,
},
["Jambes quantiques en cuir"] = {
419498,
},
["Jambes quantiques en tissu"] = {
419499,
},
["Ping Gardener - Firehawk Version [DNT]"] = {
419501,
},
["Éruption chronologique"] = {
419516,
419517,
},
["Intro SL"] = {
419518,
},
["Intro DF"] = {
419519,
},
["[DNT] Done"] = {
419522,
444463,
444992,
457884,
},
["Temps résiduel"] = {
419523,
419524,
419526,
419527,
},
["Entrelacs purifiant"] = {
419528,
419537,
419538,
419559,
419561,
},
["Cape d’épines de la poussée onirique"] = {
419530,
419535,
419563,
},
["[DNT]Vyranoth Breadcrumb Exit"] = {
419531,
},
["Goût de l’infinithé"] = {
419536,
},
["[DNT]Ping Vyranoth to Appear"] = {
419541,
},
["Consume Infinitea [DNT]"] = {
419543,
},
["[DNT]Trash the Camp Kill Credit Spell Game Object"] = {
419545,
},
["Carapace en fusion"] = {
419546,
},
["Métronographe+++ de Melly"] = {
419549,
},
["Create Melly's Metronographer+++ item [DNT]"] = {
419551,
},
["[DNT]Boss Battle Ping Vyranoth Leave"] = {
419553,
},
["[DNT]Flame Prison Kill Credit"] = {
419556,
},
["Remove Melly's Metronographer+++ item [DNT]"] = {
419557,
},
["Des chatons !"] = {
419560,
419562,
},
["Smithing Aura [DNT]"] = {
419564,
1214770,
},
["Grrloc gigantissime"] = {
419567,
},
["Ajout de publicité"] = {
419568,
419592,
427149,
},
["Bartender Blob visual aura [DNT]"] = {
419570,
},
["Gourde"] = {
419583,
419662,
419698,
419699,
419819,
419830,
},
["[DNT] Research Familiar - Missile Test"] = {
419585,
},
["Conversation Trigger"] = {
419593,
},
["Soldat du magma"] = {
419595,
},
["[DNT] Summon Whelp"] = {
419597,
419605,
419613,
419620,
419622,
},
["[DNT] Maintain Summon Whelp"] = {
419598,
419606,
419614,
419621,
419623,
},
["Animation inactive"] = {
419599,
},
["Ouverture de portail"] = {
419600,
421205,
423825,
456358,
473417,
1239175,
1241170,
1247317,
1278761,
1293106,
},
["Invocation de volcan"] = {
419601,
},
["Gantelets de berserker"] = {
419607,
},
["[DNT] Generic: Blocker Aura"] = {
419608,
1226264,
},
["[DNT] Generic: Blocker Aura Cancel"] = {
419610,
},
["Transform into Cub Owlbear [DNT]"] = {
419612,
},
["[DNT]Friendly Check for Betrayal"] = {
419619,
},
["Bouclier d’ombreflamme"] = {
419626,
},
["[DNT] Show Energy UI"] = {
419628,
},
["Focalisation du maître-dynamiteur"] = {
419633,
419640,
},
["[DNT] Fire + Smoke Ground Pattern - Cosmetic Channel"] = {
419635,
},
["[DNT] Soulstone One Cooldown"] = {
419641,
},
["[DNT]Ping Suzska Return to Buri"] = {
419644,
},
["[DNT]Remove Peace Phase Aura"] = {
419645,
},
["Faisceau de canalisation du vide"] = {
419646,
},
["Kill Credit - Small [DNT]"] = {
419650,
433414,
},
["Kill Credit - Big [DNT]"] = {
419651,
},
["Monastère Écarlate d’antan"] = {
419654,
},
["[DNT] Soulstone Three  Cooldown"] = {
419655,
},
["La Clé écarlate"] = {
419657,
},
["Claire"] = {
419658,
},
["Tempête d’étincelles"] = {
419663,
419665,
419668,
419669,
419709,
},
["Technique du 90"] = {
419674,
419701,
419706,
419707,
419708,
419842,
419861,
420180,
},
["[DNT] Inside Light"] = {
419676,
},
["Mannequins merveilleux"] = {
419682,
419683,
},
["Flamme nourricière"] = {
419684,
419688,
419693,
},
["Bombe d’onde de choc"] = {
419686,
419689,
419690,
419692,
419694,
1256550,
1256551,
1256552,
1256554,
},
["Attune Teleporter [DNT]"] = {
419687,
},
["[DNT] Gear Checker"] = {
419691,
},
["Équipement"] = {
419696,
419717,
1288454,
},
["Tête"] = {
419700,
419711,
419735,
419756,
420019,
420041,
420043,
420045,
},
["Transformation de Vyranoth"] = {
419703,
419705,
419712,
419713,
},
["Invocation de Blongobombe"] = {
419714,
419721,
},
["Hauteurs"] = {
419715,
465420,
1256574,
},
["Ensemble : costume supplémentaire de champion des Réprouvés"] = {
419716,
},
["Scene Cleanup [DNT]"] = {
419718,
},
["Unpause and Cleanup [DNT]"] = {
419719,
},
["Téléportation temporelle vers le palais Sacrenuit"] = {
419720,
},
["Anneaux de fumée"] = {
419723,
},
["Quitter le scénario du palais Sacrenuit"] = {
419725,
},
["BlongoBOUM !"] = {
419726,
},
["Default Stance"] = {
419729,
},
["Un appétit d’oiseau"] = {
419730,
1257208,
1257777,
},
["Finir le scénario du palais Sacrenuit"] = {
419733,
},
["Bague inébranlable"] = {
419734,
},
["Solarlin"] = {
419736,
1256746,
},
["Amulette de San’layn"] = {
419738,
},
["Sceau de théurge"] = {
419739,
},
["Invocation d’élémentaires de vapeur"] = {
419740,
},
["Banane mythique"] = {
419741,
419831,
},
["Nuage de vapeur"] = {
419742,
419746,
419749,
419753,
419804,
419805,
419821,
},
["[DNT] Cosmetic Visuals"] = {
419745,
1257186,
},
["Anomalie dimensionnelle"] = {
419751,
419993,
419994,
419998,
419999,
420192,
},
["Munitions harmonisées"] = {
419755,
},
["Ping Nuo"] = {
419757,
},
["Épaules"] = {
419762,
419764,
419766,
419767,
420063,
420064,
420065,
420066,
},
["Barrière de peaux"] = {
419763,
},
["[DNT] Soulstone Focus Cosmetic"] = {
419765,
},
["Tentacouacs"] = {
419768,
419772,
419777,
1257187,
1257188,
1257189,
1257215,
1257232,
},
["P’tit Aile-de-Givre"] = {
419773,
},
["[DNT] Slime Glob Looted Event"] = {
419776,
},
["Torse"] = {
419778,
419781,
419783,
419784,
420068,
420069,
420070,
420071,
},
["[DNT] Buff 1 - Add 10"] = {
419779,
},
["[DNT] Buff 1 - Add 50"] = {
419780,
},
["[DNT] Buff 1 - Add 100"] = {
419782,
},
["[DNT] Kill Cultist Cosmetic"] = {
419785,
},
["Balles rouges"] = {
419787,
419788,
},
["Tourbillon de vents violents"] = {
419789,
419791,
},
["[DNT]Big Banana Missile"] = {
419799,
419801,
419814,
},
["Mark Elemental with Frost [DNT]"] = {
419802,
},
["Inspection de tenue !"] = {
419806,
420177,
},
["Désastre de la mode"] = {
419807,
},
["[DNT]Big Banana Missile Target Stalker"] = {
419808,
},
["[DNT] On Looted Send Event"] = {
419813,
419816,
},
["Ensemble : tenue de parade d’acolyte infini"] = {
419820,
421485,
421486,
421487,
},
["Feu de joie embrasé"] = {
419822,
},
["Ping Vyranoth [DNT]"] = {
419825,
},
["Vyranoth Breath at Elemental [DNT]"] = {
419827,
},
["Vyranoth Ping Elemental [DNT]"] = {
419828,
},
["Flamme de ruine"] = {
419836,
},
["[DNT] Give 1 Stack"] = {
419837,
},
["[DNT] Give 15 Stacks"] = {
419838,
},
["Balles de bronze"] = {
419848,
419850,
},
["Tir imprégné : basique"] = {
419853,
},
["[DNT] Moon Pool"] = {
419854,
},
["Boisson bruyante"] = {
419855,
},
["Bombe de téléportation"] = {
419856,
419857,
419862,
419864,
},
["Tir imprégné : rouge"] = {
419858,
},
["Tir imprégné : noir"] = {
419859,
},
["Réparation de pelle"] = {
419860,
},
["Réparation de pelles"] = {
419869,
},
["Placement de pelle"] = {
419874,
419881,
},
["Aura d’écho de bronze"] = {
419878,
},
["Tir imprégné"] = {
419883,
},
["[DNT] Smoldering Bulb Visual"] = {
419884,
},
["Bombe Fond-le-matos"] = {
419885,
419901,
419912,
419913,
419917,
},
["[DNT] Extingiushed Bulb Visual"] = {
419886,
},
["Peaux de banane"] = {
419893,
419896,
419898,
},
["Peau de banane"] = {
419899,
},
["[DNT] Update Interactions - Bulb"] = {
419904,
},
["Ça tourne !"] = {
419908,
419927,
},
["[DNT] Summon Rocks"] = {
419909,
419910,
419915,
},
["Transport de fragment de rocher"] = {
419914,
},
["Retour en jeu (bref)"] = {
419916,
},
["Lancer un fragment de rocher"] = {
419918,
},
["Renforcement de la poussée onirique"] = {
419919,
419921,
},
["La Tempête"] = {
419920,
419923,
419924,
1256648,
1256649,
1256650,
},
["[DNT] Destroy Soulstone"] = {
419922,
},
["Interruption de l’action"] = {
419925,
},
["[DNT] Time Rift Body Catcher Perimeter Area Trigger Visual"] = {
419932,
},
["[DNT] Chronoforged Hammer Ironus"] = {
419933,
},
["En route vers le bastion de Tyr"] = {
419937,
},
["[DNT] Despawn Boulders"] = {
419939,
},
["Coin !"] = {
419940,
420409,
424323,
1257209,
},
["Entaille ailée"] = {
419952,
},
["Feuilletage de livre"] = {
419955,
},
["Lien mental"] = {
419956,
},
["Tri des livres"] = {
419958,
419961,
419963,
419968,
},
["Hydrocanon"] = {
419960,
419962,
419964,
419976,
1257190,
1257191,
1257193,
1257195,
},
["Frozen [DNT]"] = {
419965,
},
["Tir imprégné : bronze"] = {
419966,
},
["Placement de livre"] = {
419967,
},
["20 % des points de vie"] = {
419973,
},
["Coup de pompe"] = {
419977,
},
["Livraison de ravitaillement"] = {
419981,
419987,
419990,
420011,
420012,
420111,
1256643,
1256644,
1256645,
1256646,
1256647,
1256671,
},
["Bombe disco"] = {
419992,
419995,
419996,
1256658,
1256660,
1256661,
},
["Gloupserie"] = {
420001,
},
["Pillarde renégate"] = {
420008,
1256544,
},
["Étincelles corruptrices"] = {
420009,
420136,
},
["Kill Credit for Optional Item Use [DNT] - UNUSED"] = {
420014,
},
["Bock ploc"] = {
420017,
420018,
},
["[DNT] Time Rifts Complete Cooldown Aura"] = {
420021,
},
["Quadruple fusée"] = {
420022,
420023,
420024,
420025,
1256651,
1256652,
1256653,
1256654,
},
["J’ai un seau."] = {
420026,
},
["[DNT] Begin Scenario"] = {
420031,
},
["Frappe de banane"] = {
420033,
},
["Dévorer les jeunes"] = {
420035,
420060,
},
["Équiper Fyr’alath"] = {
420036,
},
["Déchiqueteur sylvestre"] = {
420038,
},
["Fureur du Couacken"] = {
420039,
420093,
420109,
420112,
1257207,
1257212,
1257334,
1257335,
},
["Fragrances des spores"] = {
420046,
},
["Remplir le seau"] = {
420048,
},
["Baume cénarien"] = {
420050,
},
["Remplissage de seau"] = {
420052,
421030,
},
["Tir résonnant"] = {
420055,
},
["Santé mentale réduite"] = {
420059,
},
["Checkpoint 1 Aura [DNT]"] = {
420076,
},
["Médaille de conquête"] = {
420078,
432160,
455075,
471864,
471865,
1263647,
1317434,
},
["Gorgée de sang"] = {
420079,
},
["Checkpoint 2 Aura [DNT]"] = {
420080,
},
["Checkpoint 3 Aura [DNT]"] = {
420081,
},
["Checkpoint 4 Aura [DNT]"] = {
420082,
},
["Fleur vacillante"] = {
420085,
},
["Glacemonde azur"] = {
420097,
},
["Trouver son soi perdu dans le temps"] = {
420098,
},
["Rêve à demi matérialisé"] = {
420105,
},
["Domination silencieuse"] = {
420110,
},
["Lancer de vêtements !"] = {
420116,
420172,
420173,
420174,
},
["Circulation de la connaissance"] = {
420118,
420325,
420327,
},
["Re-gloup"] = {
420121,
420175,
1256178,
1256179,
},
["[DNT] Chest Cosmetic"] = {
420126,
},
["[DNT]Ping Vyranoth to leave Defector Camp"] = {
420127,
},
["Emballage des déjeuners"] = {
420132,
},
["Arrosage de plante"] = {
420134,
420153,
469643,
},
["Livraison de déjeuner"] = {
420135,
420140,
435801,
},
["Juste une pierre"] = {
420137,
},
["Livre le déjeuner !"] = {
420139,
420272,
},
["Pierre d’importance archéologique"] = {
420143,
},
["Éruption d’épines"] = {
420147,
420148,
420154,
1256772,
1256773,
1256775,
},
["Génie de la mode"] = {
420150,
},
["Arroser la plante"] = {
420151,
},
["Fragments collectés"] = {
420155,
},
["DNT]Remove Override Spel Aura Barrier"] = {
420156,
},
["Traqueur de transformation"] = {
420160,
1261167,
},
["[DNT]Vapor Lord Power Bar"] = {
420161,
},
["Énergiser Gloup"] = {
420166,
},
["Throw Rock [DNT]"] = {
420168,
},
["Tempête de neige furieuse"] = {
420169,
},
["Gloupsie"] = {
420176,
1256193,
},
["Invention instable"] = {
420185,
420186,
420191,
},
["Parasitoïde"] = {
420188,
420190,
},
["Anomalie éruptive"] = {
420189,
},
["Hostile"] = {
420193,
},
["[DNT] Hallowed Darkness Cosmetic"] = {
420194,
},
["[DNT] Despawn"] = {
420199,
454196,
1216640,
1224565,
1259807,
1267042,
},
["[DNT] Spawn Script"] = {
420200,
},
["Émergence parasitoïde"] = {
420201,
},
["Toucher d’anomalie"] = {
420202,
},
["Compte à rebours d’invocation"] = {
420204,
},
["[DNT] Secrets - Toast - Found Clue"] = {
420213,
},
["[DNT] Hallow - Phase Check - Foci One"] = {
420214,
},
["[DNT] Secret Complete"] = {
420215,
470796,
471715,
},
["Écusson de mérite de la Lame d’ébène"] = {
420223,
},
["Recul des ténèbres"] = {
420229,
},
["Solenfflame"] = {
420238,
420239,
420240,
428673,
},
["Fragments d’étoile"] = {
420241,
422503,
424945,
1240204,
},
["Lueur de bougie"] = {
420250,
420256,
420296,
420307,
420316,
422807,
424714,
424721,
426125,
426866,
435270,
1217779,
},
["Récolte de hurlements"] = {
420251,
},
["Déjeuner en cours"] = {
420255,
},
["Déjeuner terminé"] = {
420261,
},
["Bols vides"] = {
420264,
},
["Throw Food [DNT]"] = {
420265,
420278,
},
["Incubation contre-nature"] = {
420267,
420279,
420336,
420569,
},
["Dépose des bols vide"] = {
420268,
},
["Tyr restauré"] = {
420269,
},
["[TAC]"] = {
420271,
},
["[DNT] Cancel Auras/Summons"] = {
420273,
},
["Passive de chaman"] = {
420276,
},
["[DNT] Bee Haw"] = {
420280,
420909,
},
["Monter Ronce de bouleau"] = {
420288,
420294,
},
["Entaille statique"] = {
420289,
},
["Tourbillons de vent tranchants"] = {
420292,
420293,
},
["[DNT] Otter Familiar - Split Up"] = {
420302,
420303,
420304,
},
["Conversation Arrival Delay [DNT]"] = {
420317,
},
["Push conversation [DNT]"] = {
420318,
430690,
1256796,
1262275,
1262276,
1284611,
1284612,
},
["[DNT] Hallow - Phase Check - Foci Three"] = {
420319,
},
["Épandage"] = {
420324,
420328,
},
["Braises dégoulinantes"] = {
420326,
420331,
420332,
420339,
},
["[DNT] Plant Jokes - Set 1 - Random"] = {
420333,
},
["Réapparition d’adversaire périodique"] = {
420338,
},
["[DNT] Tossing pineshrew"] = {
420341,
},
["Miroir d’humilité"] = {
420343,
},
["[DNT] Summon Pineshrew"] = {
420344,
},
["[DNT] Kill Credit Impact"] = {
420345,
},
["Esprit de Barbe-de-Bronze"] = {
420349,
},
["[DNT] Kill Cultist"] = {
420354,
},
["Aile-de-schiste caustique"] = {
420356,
},
["Habit de renaissance d’Ashamane"] = {
420359,
},
["Bénédictions de renaissance d’Ashamane"] = {
420361,
},
["Exosquelette en saronite entoilée"] = {
420362,
},
["[DNT] Summon Daughter"] = {
420364,
420523,
},
["Armement en saronite entoilée"] = {
420365,
},
["Flammes de blasphémateur de Nathreza"] = {
420366,
},
["Glaives de blasphémateur de Nathreza"] = {
420367,
},
["Semblance de veilleur possédé"] = {
420368,
},
["Arsenal de veilleur possédé"] = {
420369,
},
["Joyaux de l’appel envoûtant"] = {
420370,
},
["Instruments de l’appel envoûtant"] = {
420371,
},
["Trophées du champion sauvage"] = {
420372,
},
["Agressivité du champion sauvage"] = {
420373,
},
["Reconquête corrosive"] = {
420374,
420376,
421361,
},
["Blackened Bulb Visual"] = {
420375,
},
["Rafale de glands"] = {
420377,
420382,
420446,
},
["Placeholder Advert"] = {
420383,
},
["[DNT] Hide World Effect"] = {
420384,
},
["[DNT] Summon Timeway Bunny"] = {
420386,
},
["[DNT] Timeway Bunny Time Tracker"] = {
420387,
},
["Boule de glace"] = {
420388,
420390,
420392,
420393,
420414,
420423,
},
["Raging Inferno Max A FX Test"] = {
420394,
},
["Max A FX Test Raging Inferno Radial"] = {
420395,
},
["[DNT] Spreading Knowledge - Cancel"] = {
420396,
420400,
},
["[ETE]"] = {
420402,
},
["Pourriture concentrée"] = {
420403,
},
["Max A Fx Test Raging Inferno Area Trigger No Decal"] = {
420404,
},
["Impact de Brûlequeue"] = {
420410,
420411,
420412,
420415,
420421,
420424,
420425,
421356,
421359,
421684,
428137,
428142,
},
["Max A Fx Test Raging Inferno Halp"] = {
420416,
},
["Pierre de foyer en terre de rôdeur des profondeurs"] = {
420418,
},
["Tranche de nuage"] = {
420419,
},
["Max A Shader Test Spell - Shader"] = {
420427,
},
["Manifestation d’ombre"] = {
420428,
420430,
420478,
420480,
420485,
420487,
1257175,
1257197,
1318256,
1318258,
1318281,
1321031,
},
["Pique-bouleau"] = {
420441,
426403,
},
["Rafale glaciale"] = {
420442,
420444,
},
["[DNT] 10.2.0 Mount Unlock - Stage 1 -> Stage 2 Tracking Quest Timer (SMART)"] = {
420447,
},
["Sol corrupteur"] = {
420457,
},
["Chute de stalactite"] = {
420468,
},
["Collision de ronces"] = {
420475,
420827,
422347,
422367,
422369,
},
["Malédiction indicible"] = {
420488,
},
["Fissure fouisseuse"] = {
420490,
},
["10.2.0 Mount Unlock - Dewy Sapling Cosmetic - Stage 3+"] = {
420491,
},
["Sceau tordu"] = {
420492,
},
["Apparition de Sans-pitié"] = {
420494,
},
["Défense des druides"] = {
420496,
},
["Piétinement d’ancien"] = {
420500,
},
["Flammes entrelacées"] = {
420501,
},
["Embullé"] = {
420503,
},
["Area Trigger Visual [DNT]"] = {
420505,
453107,
},
["Brasier débordant"] = {
420509,
420528,
420533,
459937,
459938,
},
["Mise au vert"] = {
420511,
},
["Rune de siphonnage"] = {
420512,
420514,
},
["La défense de l’ancien"] = {
420513,
},
["[DNT]Cancel Going Green"] = {
420515,
},
["Attacker Ping [DNT]"] = {
420516,
},
["Ping attaquant de l’arène"] = {
420519,
},
["Tenue de parade de magistère de bataille"] = {
420520,
},
["Enchantement de magistère de bataille"] = {
420521,
},
["[DNT] Maintain Summon Daughter"] = {
420522,
423542,
},
["Fidèle fouet"] = {
420530,
421285,
433627,
450443,
},
["Attaque contre Racine-Noueuse"] = {
420534,
},
["Incarnation : sélénien"] = {
420540,
},
["Poursuite brûlante"] = {
420544,
420545,
420546,
420548,
420549,
424353,
},
["Puissance grandissante du Rêve"] = {
420553,
},
["Inflorescence"] = {
420557,
422615,
422819,
423195,
428112,
429087,
429127,
429150,
429178,
430524,
430525,
},
["Attaque contre Chant-des-Nuages"] = {
420559,
},
["Attaque contre Sage-Rameau"] = {
420560,
},
["[DNT] Override Button"] = {
420562,
431694,
433685,
436795,
454571,
455217,
455372,
1235488,
1240538,
},
["[DNT] Collect Essence"] = {
420565,
},
["[DNT] Give 100 Stacks"] = {
420566,
},
["[DNT] Growth Beam on Soil"] = {
420567,
},
["[DNT] Shield Break"] = {
420568,
},
["Énergie de Ja’serah"] = {
420573,
},
["Énergie de départ de Ja’serah"] = {
420574,
461582,
},
["Totem druidique"] = {
420578,
},
["Bouclier parfait"] = {
420579,
459279,
},
["Culture funeste"] = {
420580,
421013,
421090,
421421,
422366,
422370,
426623,
426652,
427005,
},
["Poison siphonnant"] = {
420581,
},
["[DNT] 10.2.0 Mount Unlock - Druidic Totem - Create Area Trigger"] = {
420582,
},
["Bouteille de foudre"] = {
420585,
459274,
},
["Aura de foudre"] = {
420586,
},
["Ciblé par le totem druidique"] = {
420587,
},
["Projectile de drain de totem druidique"] = {
420591,
424761,
},
["Écailles de l’amasseur argenté"] = {
420596,
},
["Trésor de l’amasseur argenté"] = {
420597,
},
["Camouflage de guerrier trotte-bois"] = {
420598,
},
["Préférence de guerrier trotte-bois"] = {
420599,
},
["Imminence d’exécuteur de Krag’wa"] = {
420600,
},
["Outils d’exécuteur de Krag’wa"] = {
420601,
},
["[DNT] Druid Totem Energy Release - COSMETIC"] = {
420607,
},
["Morsure gangrimprégnée"] = {
420613,
},
["[DNT] Druid Totem Energy Release 1. Periodic Trigger"] = {
420614,
},
["Cécité entropique"] = {
420615,
},
["Salve purificatrice"] = {
420616,
421380,
433620,
434854,
434855,
452552,
452566,
457730,
},
["Traction d’émeraude"] = {
420617,
425413,
},
["[DNT] 10.2.0 Mount Unlock - Q3 Complete - Play Scene"] = {
420621,
},
["[DNT] 10.2.0 Mount Unlock - Q3 Complete - Scene Complete (SMART)"] = {
420622,
},
["Chargeur d’écailles"] = {
420624,
},
["Menu Rare K"] = {
420627,
},
["Menu Épique K"] = {
420628,
},
["Menu Commun K"] = {
420629,
},
["Nettoyage K"] = {
420631,
432379,
},
["[DNT] Time Rift Boss Kill Credit to Taplist"] = {
420632,
420635,
},
["[DNT] Time Rift Boss Kill Credit Cast Self"] = {
420633,
420634,
420636,
420637,
420638,
420639,
420640,
},
["Cacher L annuler"] = {
420641,
},
["Verrouillage L"] = {
420642,
},
["Firehawk Breath [DNT]"] = {
420647,
},
["Établir les notes d’Eadward"] = {
420649,
},
["Potion de chapardage"] = {
420653,
},
["[DNT]  Prologue Skip Prompt"] = {
420654,
420655,
},
["Trigger Treasure check"] = {
420658,
},
["Moules étranges"] = {
420659,
420665,
420676,
420677,
420918,
420919,
420949,
422119,
426011,
},
["Floraison nocive"] = {
420671,
420701,
420713,
420714,
420715,
420722,
422130,
426402,
429119,
},
["Continuum"] = {
420672,
420846,
420849,
421430,
421431,
421473,
422413,
423375,
423670,
425337,
428465,
428786,
428929,
428936,
},
["Vents de tornade"] = {
420679,
420680,
},
["Floraisons nocives"] = {
420690,
},
["Cire fondue"] = {
420691,
420959,
420963,
421067,
},
["Brûlure de bougie"] = {
420694,
420894,
420913,
421152,
421153,
421156,
455881,
455884,
463576,
},
["Soulever la pioche"] = {
420695,
421037,
421042,
421043,
421046,
},
["Lancer de flamme-noire"] = {
420696,
421145,
421146,
421250,
453278,
},
["Entromorphe"] = {
420698,
},
["10.2.0 Mount Unlock - Dewy Sapling Cosmetic - Stage 2"] = {
420699,
},
["Résonance entropique"] = {
420700,
},
["Quitter le Gouffre"] = {
420703,
420706,
},
["[DNT] 10.2.0 Mount Unlock - Q2 - Fertilizer Complete Credit"] = {
420704,
},
["[DNT] Conversation: Cancel All"] = {
420705,
},
["[DNT] 10.2.0 Mount Unlock - Stage 2 -> Stage 3 Tracking Quest Timer (SMART)"] = {
420707,
},
["Flammes solaires"] = {
420712,
422693,
},
["[DNT] 10.2.0 Mount Unlock - Stage 3->4 Tracking Quest Timer"] = {
420717,
},
["[DNT] 10.2.0 Mount Unlock - Q3 Scene Watch Complete"] = {
420720,
},
["[DNT] Teleport Near Horseman"] = {
420723,
420730,
},
["Le feu au secours de l’ombre, l’ombre au secours du feu"] = {
420724,
},
["Tourments sans fin"] = {
420726,
},
["Lance de boguelin"] = {
420727,
422631,
},
["Flammes phtisiques"] = {
420731,
463503,
463504,
},
["Bûcher inextinguible"] = {
420734,
},
["[DNT] Teleport Near Suzannah"] = {
420735,
420736,
},
["Fées de feu"] = {
420737,
},
["[DNT] Thomas Spawn-In Visual"] = {
420741,
},
["Summon Shandris"] = {
420747,
420748,
},
["[DNT] Summon Pet"] = {
420756,
427049,
427164,
427166,
},
["Nettoyage L"] = {
420757,
},
["Pollen de soigneur du Rêve"] = {
420762,
},
["Menu Commun L"] = {
420763,
},
["Menu Épique L"] = {
420764,
},
["Menu Rare L"] = {
420765,
},
["Appel de sporoptère"] = {
420777,
420778,
},
["Entrée du Gouffre"] = {
420779,
},
["Arrivée dans le Gouffre"] = {
420780,
420786,
},
["Tempête de magma"] = {
420782,
420788,
420789,
421754,
421757,
421759,
},
["Coup balayant"] = {
420797,
},
["Scenario Ready Prompt (DNT)"] = {
420800,
420801,
},
["Delves Arrival Debug"] = {
420809,
},
["Regain de puissance"] = {
420812,
},
["Fureur des Kaldorei"] = {
420817,
},
["Influence d’Aile de mort"] = {
420821,
},
["Fenêtre de construction : établir les notes d’Eadward"] = {
420824,
},
["Essaim d’alliés"] = {
420826,
420837,
420838,
420842,
420852,
},
["Coup de poing d’arbre"] = {
420828,
424937,
},
["Flammes enroulées"] = {
420833,
421207,
421228,
421264,
421269,
421284,
421286,
421441,
421443,
422105,
423148,
424342,
424361,
424362,
424363,
424364,
},
["Transe onirique"] = {
420834,
},
["[DNT] Push Ash's Recipe Book to Player"] = {
420835,
},
["Change Creature Display [DNT]"] = {
420839,
466139,
},
["Apparition de dragon féerique"] = {
420841,
},
["[DNT] Despawn Events"] = {
420844,
},
["Transfert vers l’Invisible"] = {
420847,
433486,
447478,
447485,
447545,
456836,
},
["Appel de somnichouette"] = {
420851,
},
["Javelot empoisonné"] = {
420856,
420857,
420858,
420859,
},
["Appel d’Alexstrasza"] = {
420864,
},
["Extra Action Button [DNT]"] = {
420865,
438579,
468747,
1246108,
1264206,
1265525,
1266484,
1279229,
1286481,
},
["Alexstrasza Dragon Breath [DNT]"] = {
420869,
},
["Play Scene FBB [DNT]"] = {
420870,
},
["Cleanup After Cutscene FBB [DNT]"] = {
420871,
},
["Dérobade de tréant"] = {
420874,
},
["Summon Lilian"] = {
420880,
420887,
421845,
421846,
},
["Piétinement volcanique"] = {
420881,
420888,
},
["Coup étourdi"] = {
420895,
},
["[DNT] Hide Suzannah and Thomas"] = {
420897,
},
["[DNT] Whelp Racing Tracking Aura"] = {
420905,
},
["Pluie viridienne"] = {
420907,
420908,
420911,
422597,
},
["[DNT] Hold Your Horses"] = {
420916,
},
["Accès de rage destructeur"] = {
420921,
420925,
420942,
420945,
422570,
422581,
422752,
},
["Racines rampantes"] = {
420923,
420924,
},
["[DNT] Prevent Soulstone Interaction"] = {
420927,
420928,
},
["Inondation des terres de Feu"] = {
420929,
420930,
420933,
420934,
420952,
421047,
421049,
421142,
422096,
},
["Morceau de cire"] = {
420932,
},
["[DNT] Nymue Effects"] = {
420936,
},
["Barrage implacable"] = {
420937,
421016,
421018,
421189,
421190,
},
["[DNT] Cancel Summon Daughter"] = {
420943,
423541,
},
["Fragmenter"] = {
420944,
454609,
454683,
454684,
454685,
462972,
462973,
},
["Impact tonitruant"] = {
420966,
},
["Croissance fulgurante"] = {
420971,
420977,
423858,
424481,
424598,
425357,
429829,
429983,
430099,
430102,
430284,
},
["[DNT] Spawn Fearful Shade"] = {
420972,
420973,
},
["[DNT] Hallow - Phase Check - Fearful Crusader"] = {
420974,
},
["[DNT] Wisp Visibility"] = {
420980,
},
["In Tunnel [DNT]"] = {
420981,
},
["[DNT] Spawn Deception Shade"] = {
420982,
420983,
},
["[DNT] Hallow - Phase Check - Dathrohan"] = {
420984,
},
["[DNT] Spawn Guilt Shade"] = {
420985,
420987,
},
["[DNT] Hallow - Phase Check - Suzannah"] = {
420986,
},
["[DNT] 10.2 Legendary - Push Quest Starter"] = {
420991,
},
["[DNT] Summon Snaggle 1"] = {
420992,
},
["Ping Bunny [DNT]"] = {
420995,
422399,
424386,
},
["Fenêtre de construction : suite des notes d’Eadward"] = {
420996,
420997,
421034,
421362,
421363,
421422,
421709,
},
["Exit Scenario [DNT]"] = {
420999,
427334,
},
["Flames [DNT]"] = {
421000,
421002,
421004,
},
["Flag Breadcrumb [DNT]"] = {
421003,
},
["Contrôler l’emplacement"] = {
421005,
421007,
421050,
421053,
},
["Caprice teigneux"] = {
421006,
421015,
421017,
421052,
421055,
421059,
421061,
421902,
},
["[DNT] Smoldering Bulb Cosmetic Visual"] = {
421025,
},
["Pousser le tonneau"] = {
421028,
},
["Chant draconique"] = {
421029,
421031,
421236,
421252,
421261,
423036,
426956,
427097,
427098,
},
["Finale captivant"] = {
421032,
},
["Seau plein"] = {
421033,
},
["Canalisation de rayon de nature"] = {
421035,
},
["[DNT] Fill the Bucket - Aura"] = {
421036,
},
["Calcination de braises"] = {
421038,
425002,
},
["Charbon fracassant"] = {
421045,
421064,
421350,
421427,
425957,
426287,
},
["[DNT] Summon Podling"] = {
421056,
},
["Vainqueur – Pose"] = {
421062,
},
["BCT Fire [DNT]"] = {
421066,
},
["Lames kaldorei de traditionaliste"] = {
421070,
},
["Channeling Fire From [DNT]"] = {
421073,
},
["[DNT] Kill Credit: Alexstrasza Nozdormu and Tyr"] = {
421074,
},
["[DNT] Summon Snaggle 2"] = {
421075,
},
["[DNT] Summon Snaggle 3"] = {
421076,
},
["[DNT] Dryad Daughter Spawn"] = {
421077,
},
["Furoncle infernal"] = {
421082,
},
["[DNT] Picked"] = {
421083,
421086,
421087,
},
["Invocation de disque de Titan"] = {
421085,
421101,
},
["[DNT] Kill Credit: Depart for HQ"] = {
421102,
},
["[DNT] 10.2.0 Mount Unlock - Q3 - Scene Watch Phasing 1. Cover/Delay Spell"] = {
421103,
},
["Drew Test Trigger"] = {
421105,
421106,
},
["Récupération d’artéfact érédar"] = {
421107,
},
["[DNT] Kill Credit: Speak to Tyr"] = {
421111,
421313,
},
["Ping Elemental for VO [DNT]"] = {
421112,
},
["[DNT] Depart Tyrhold"] = {
421123,
},
["Donner I"] = {
421124,
421125,
421126,
},
["Figurine Color (DNT)"] = {
421128,
},
["Donner J"] = {
421129,
421130,
421132,
},
["[DNT] Channeling"] = {
421131,
421143,
421171,
},
["Décl. (attaque)"] = {
421133,
},
["[DND] Proc (Kill)"] = {
421134,
},
["[DND] Transmurked"] = {
421135,
},
["[DND] Proc Kill VFX"] = {
421137,
},
["Donner K"] = {
421139,
421144,
421157,
},
["Pierre de foyer de Medivh"] = {
421147,
},
["Donner L"] = {
421150,
421151,
421154,
},
["Transboué"] = {
421158,
425176,
},
["[DNT] Kill Credit: Speak to Travard"] = {
421160,
},
["[DND] Face 01"] = {
421161,
},
["[DND] Face 02"] = {
421165,
},
["[DND] Eye 01"] = {
421167,
},
["Menu Rare M"] = {
421168,
},
["Menu Épique M"] = {
421169,
},
["Menu Commun M"] = {
421170,
},
["[DND] Eye 02"] = {
421172,
},
["Pergélisol"] = {
421173,
},
["[DND] Head 01"] = {
421174,
},
["[DND] Accessory Selector"] = {
421178,
},
["Sécheresse"] = {
421182,
},
["Nettoyage M"] = {
421186,
},
["Verrouillage M"] = {
421187,
},
["Cacher M annuler"] = {
421193,
},
["Donner M"] = {
421194,
421195,
421198,
},
["[DND] Head 02"] = {
421196,
},
["[DND] Head 03"] = {
421199,
},
["[DND] Head 04"] = {
421200,
},
["[DND] Head 05"] = {
421201,
},
["[DND] Head 06"] = {
421202,
},
["[DND] Head 07"] = {
421203,
},
["[DNT] Fireball Cosmetic Aura"] = {
421204,
},
["[DNT] Firestorm Cosmetic Aura"] = {
421206,
},
["[DND] Head 08"] = {
421208,
},
["[DND] Head 09"] = {
421209,
},
["[DNT] Surging Bloom"] = {
421210,
},
["[DND] Head 10"] = {
421211,
},
["[DND] Head 11"] = {
421212,
},
["[DND] Head 12"] = {
421214,
},
["[DND] Head 13"] = {
421215,
},
["[DNT] Summon Clone"] = {
421217,
427302,
429720,
448595,
},
["[DNT] RC Mirror"] = {
421219,
427308,
429719,
448596,
1243498,
},
["Backup Krokuun Teleport [DNT]"] = {
421220,
},
["[DNT] Bubble Target Aura"] = {
421222,
},
["Fiery Ancient - Test Create Root"] = {
421223,
},
["Préparation du parcours"] = {
421225,
},
["Piste de course"] = {
421230,
},
["Valunei Letter Quest Push [DNT]"] = {
421231,
},
["[DNT] Carpe Diem Complete Cancel Aura"] = {
421232,
},
["Dépôt du colis surprise"] = {
421234,
},
["Peloton"] = {
421235,
},
["[DNT] Sylvan Slalom Abandon Cancel Aura"] = {
421237,
},
["Tête de peloton"] = {
421240,
},
["[DND] Head 14"] = {
421243,
},
["Gisement de sérévite vivant"] = {
421244,
},
["Rugissement endormi"] = {
421245,
421260,
},
["[DND] Head 15"] = {
421246,
},
["Gisement de draconium vivant"] = {
421247,
},
["[DND] Back 01"] = {
421253,
},
["Clé des Titans de Tyr"] = {
421255,
},
["[DND] Back 02"] = {
421257,
},
["[DND] Back 03"] = {
421258,
},
["[DND] Eye 06"] = {
421259,
},
["[DNT]Clues Kill Credit"] = {
421263,
},
["[DND] Eye 07"] = {
421265,
},
["[DND] Eye 08"] = {
421266,
},
["[DND] Back 04"] = {
421267,
},
["[DND] Back 05"] = {
421272,
},
["[DND] Back 06"] = {
421273,
},
["Pioche flamme-noire"] = {
421274,
421277,
421282,
421283,
422648,
},
["[DND] Eye 12"] = {
421275,
},
["Fin de recherche de sol brûlant"] = {
421278,
},
["Sommeil sans défense"] = {
421279,
},
["[DND] Eye 13"] = {
421287,
},
["[DND] Eye 14"] = {
421288,
},
["Cancel Scene [DNT]"] = {
421290,
1221431,
1266121,
},
["Scene Credit [DNT]"] = {
421291,
426324,
433275,
433527,
440711,
460652,
463951,
471032,
1224984,
1266498,
},
["Fourré étrangleur"] = {
421292,
421298,
421337,
},
["[DND] Face 03"] = {
421293,
},
["[DND] Face 04"] = {
421294,
},
["[DND] Face 05"] = {
421296,
},
["[DND] Face 06"] = {
421297,
},
["[DND] Face 07"] = {
421301,
},
["[DND] Face 08"] = {
421307,
},
["[DND] Face 09"] = {
421308,
},
["Excavate Dragon Bones [DNT]"] = {
421309,
},
["Charge de la garde de Tyr"] = {
421314,
},
["Retour fumant"] = {
421318,
421591,
429973,
},
["Terre des cendres"] = {
421319,
421320,
421834,
423690,
423691,
},
["Papillon"] = {
421321,
},
["Cendre incendiaire"] = {
421323,
421324,
421407,
421409,
},
["Appel des cendres"] = {
421325,
421950,
421951,
422461,
},
["Côté gauche"] = {
421330,
425611,
},
["Côté droit"] = {
421331,
425612,
},
["Armes éveillées"] = {
421340,
421341,
},
["Marque de damnation"] = {
421343,
421429,
421450,
422048,
427969,
428036,
},
["Channeling Fire Missiles - Pylon 1 [ DNT]"] = {
421345,
},
["Destroy Communicator [DNT]"] = {
421349,
421353,
},
["[DNT] Check for Dragon"] = {
421358,
},
["Décoration piégée dans le temps"] = {
421364,
},
["Channeling Fire Missiles - Pylon 2 [ DNT]"] = {
421365,
},
["Channeling Fire Missiles - Master [ DNT]"] = {
421366,
},
["Relique d’Uldum"] = {
421376,
449326,
461281,
462761,
464467,
464802,
},
["Trente mètres de corde"] = {
421378,
423419,
433621,
},
["Channeling Fire Missiles - Pylon 3 [ DNT]"] = {
421379,
},
["Œuf épique de Brann"] = {
421382,
432647,
432648,
433907,
},
["Laisse de singe"] = {
421387,
433402,
463413,
},
["Fournitures d’urgence"] = {
421395,
432514,
432515,
433622,
433991,
464136,
},
["Harnais de combat de Gryphadin"] = {
421397,
433428,
433603,
},
["Bulles d’eau"] = {
421411,
},
["Primalist Attack [DNT]"] = {
421413,
},
["Cueillette de fruit"] = {
421414,
},
["Primalist Pyremancer Attack [DNT]"] = {
421417,
421418,
},
["[DNT] 10.2.0 Mount Unlock - Q2 - Ash's Book Read"] = {
421426,
},
["Mâchoires tranchantes"] = {
421432,
},
["Fel Beam [DNT]"] = {
421435,
},
["Prêt2m"] = {
421444,
},
["Fel Smoke [DNT]"] = {
421445,
},
["Bénédiction de Mylune"] = {
421446,
},
["Marque du brasier"] = {
421454,
},
["Souvenirs de la Ffin d’Ysera"] = {
421457,
},
["Souvenir du don refusé"] = {
421458,
},
["Souvenir du Tourment intérieur"] = {
421459,
},
["Souvenir du pacte de Bwonsamdi"] = {
421460,
},
["Enfermement dans la cendre"] = {
421463,
426739,
426743,
426746,
426777,
426781,
427306,
427529,
427530,
427531,
427535,
427536,
427538,
427539,
427541,
427542,
427543,
},
["Souvenir de Revendreth"] = {
421464,
},
["Souvenir de Sylvarden"] = {
421465,
},
["Souvenir de Raszageth et Alexstrasza"] = {
421466,
},
["Souvenir des secrets des confins Interdits"] = {
421468,
},
["Channeling Fire Missiles - Generic Pylon [ DNT]"] = {
421471,
},
["Barrière florissante"] = {
421474,
423369,
429762,
},
["Chances d’invoquer"] = {
421481,
421578,
},
["Fantasme perturbé"] = {
421482,
433033,
},
["[DNT] Quest Complete: Send Letter"] = {
421483,
},
["Travail"] = {
421496,
421499,
425779,
1260503,
1286545,
1303769,
},
["[DNT]RTC Kill Credit"] = {
421503,
465548,
},
["[DNT] Edge Area Trigger Visual"] = {
421504,
},
["Tirer sur la corde"] = {
421505,
421507,
421514,
421517,
421518,
421537,
421538,
},
["Annulation de tir sur la corde A"] = {
421511,
},
["Tirer la corde A"] = {
421512,
},
["P’tit Maggz"] = {
421516,
},
["[DNT] Triflesnatcher's Bounty"] = {
421519,
421559,
421574,
421620,
},
["Tirer la corde B"] = {
421520,
},
["Annulation de tir sur la corde"] = {
421521,
},
["Sol fumant"] = {
421527,
421532,
425604,
427999,
},
["Transition Info Dummy"] = {
421528,
},
["[DNT] Kill Credit: Area Trigger Entered"] = {
421534,
},
["[DNT] Kill Credit: RTC Viewed"] = {
421536,
},
["Tirer la corde C"] = {
421542,
},
["Tirer la corde D"] = {
421546,
},
["Tirer la corde E"] = {
421547,
},
["Tirer la corde F"] = {
421548,
},
["[DNT] Area Trigger: Stand Here"] = {
421552,
},
["Assister à la cérémonie"] = {
421556,
421573,
},
["Barrière miraculeuse"] = {
421557,
421676,
},
["Coagulation de rêves"] = {
421562,
},
["Portail des Primalistes"] = {
421571,
},
["[DNT] Finale: Ceremony Witnessed"] = {
421576,
},
["Suffocation ardente"] = {
421594,
423787,
423807,
423814,
423834,
423838,
},
["On Proc - Trigger Emote by SD0"] = {
421595,
},
["Flacon d’eau de puits de lune"] = {
421601,
421612,
422282,
422283,
422298,
422299,
422314,
422315,
426003,
426004,
},
["Incarnation : chouette de la Flamme"] = {
421603,
425582,
427654,
},
["Participation de feu de l’action"] = {
421604,
},
["Victoire de feu de l’action"] = {
421605,
},
["10FX - Raid3 - KeeperOfFlame - Ash Shader"] = {
421607,
},
["Régurgitation volcanique"] = {
421613,
421614,
421615,
421616,
421847,
421848,
421849,
},
["Fyrakka approche"] = {
421621,
},
["Cendres flammes-noires"] = {
421622,
},
["Barrage brûlemèche"] = {
421627,
421631,
421637,
421638,
421817,
422759,
},
["[DNT]Lord Banehollow Healing Increase"] = {
421629,
},
["Cueillette… ?"] = {
421632,
421818,
422040,
422042,
422043,
422044,
422045,
422046,
},
["[DNT]Frost Ground State"] = {
421634,
},
["Coupe de Kalimdor"] = {
421640,
},
["Marque de Braisentaille"] = {
421643,
},
["Chapeauchope"] = {
421645,
},
["Cire maudite"] = {
421648,
421653,
422079,
422087,
422088,
},
["Chapeau DS"] = {
421649,
},
["Chapeau VD"] = {
421650,
},
["Chapeau ProtoD"] = {
421651,
},
["Chapeau GD"] = {
421652,
},
["Vent puissant"] = {
421654,
},
["Énorme turbulence"] = {
421655,
},
["Blessure cautérisante"] = {
421656,
},
["[DNT]Yeet Area Trigger Visual"] = {
421657,
},
["Tribut de l’émissaire"] = {
421658,
421660,
},
["Not in Use [DNT]"] = {
421663,
},
["Flammebougie attirante"] = {
421664,
421816,
421842,
421844,
422162,
422163,
423039,
423693,
460839,
},
["Briseur de pierres"] = {
421665,
422245,
422246,
},
["Ensemble : parure de protecteur kaldorei"] = {
421666,
},
["Chapeau large d’archéologue"] = {
421670,
421673,
},
["Fureur du serpent"] = {
421671,
421672,
1285834,
1285836,
1297367,
1301161,
1305620,
1305621,
1305624,
1305680,
},
["Vertèbres brûlantes"] = {
421674,
421675,
},
["Place le disque"] = {
421677,
},
["Discuter du deuxième plan"] = {
421678,
},
["Formation de la poussée onirique"] = {
421679,
422680,
},
["Évasion d’Élisande vers les voies temporelles"] = {
421680,
},
["Fenêtre de construction : plateau de fête amovible"] = {
421681,
},
["[DNT] Dummy Nuke"] = {
421682,
458682,
},
["[DNT] World Quest Unlock"] = {
421687,
},
["[DNT] \"The Voice of Thunder\" Backup Credit"] = {
421690,
},
["Esprit de coordination"] = {
421691,
},
["Griffon des tempêtes de bac à sable"] = {
421692,
},
["[DNT]AdvFlyFlapForward"] = {
421700,
},
["Courroux du serpent"] = {
421702,
421703,
421705,
},
["[ph] Root Fire Explosion"] = {
421704,
},
["Conseil d’émeraude"] = {
421713,
421748,
},
["Amirdrassil brûle"] = {
421741,
425231,
425232,
429870,
429871,
429872,
},
["Crachat magmatique instable"] = {
421746,
421747,
421749,
},
["Analyse du disque"] = {
421750,
},
["[DNT] Adamanthia Defeated"] = {
421751,
},
["Création de casque"] = {
421763,
1270711,
},
["[DNT] 10.2.5 AA - Traitor's Rest - Cancel Analysis"] = {
421768,
},
["Dummy Ping [DNT]"] = {
421769,
433147,
433235,
464855,
465287,
465351,
466682,
1224568,
1227141,
1246716,
1256740,
1281435,
},
["Entretien récent"] = {
421771,
},
["[DNT] Ceremony: Create Trigger Aura"] = {
421774,
},
["Crachat scintillant"] = {
421777,
421778,
},
["Avec les Loas"] = {
421781,
},
["Langue (terrestre)"] = {
421782,
},
["Faune frénétique"] = {
421784,
},
["Subjugation d’ombreflamme"] = {
421785,
424916,
425257,
},
["Sol sûr"] = {
421791,
},
["[DNT] Combat: In Combat"] = {
421804,
},
["Voyage avec Lukou"] = {
421812,
431852,
432568,
432642,
432643,
432829,
432830,
432831,
432835,
447265,
447457,
},
["[DNT]Defector Camp Ping Vyranoth and Buri"] = {
421813,
},
["Vague d’eau"] = {
421814,
},
["Surchauffe !"] = {
421819,
},
["Arsenal : cache d’armes cosmiques"] = {
421823,
},
["Buisson"] = {
421837,
421877,
},
["Floraison déferlante"] = {
421838,
},
["Agonie déracinée"] = {
421840,
424734,
425083,
430324,
},
["Arrosoir enchanté"] = {
421843,
},
["[DNT] Flame Teleport"] = {
421853,
},
["Feu de l’action – Équipe violette"] = {
421854,
},
["Feu de l’action – Équipe or"] = {
421855,
},
["[Test] Renvoi de Gardien invoqué"] = {
421856,
},
["Essence enflammée"] = {
421858,
421859,
},
["Aller à Bambala"] = {
421861,
},
["[DNT]Buri and Vyranoth End of Convo Trigger"] = {
421866,
},
["Overgrown Bubble Poppy Visual"] = {
421868,
},
["Feu de l’action – Mécanisme de départ"] = {
421872,
},
["Appel au Kol-lectif"] = {
421875,
425348,
425349,
425350,
425352,
425354,
425355,
425356,
445629,
},
["Nightmare [DNT]"] = {
421878,
},
["Cancel Cast on Rider [DNT]"] = {
421880,
},
["Crystal Spawns [DNT]"] = {
421881,
},
["Crystal Despawns [DNT]"] = {
421882,
},
["Trombe d’émeraude"] = {
421884,
426511,
},
["Lilian guardian trigger"] = {
421885,
},
["Sources frémissantes"] = {
421888,
421893,
421897,
},
["Cristal de focalisation des Titans"] = {
421889,
},
["Hand Fel [DNT]"] = {
421890,
},
["Clé de bloc des Titans"] = {
421891,
},
["Cube d’énergie des Titans"] = {
421892,
},
["Grand condensateur des Titans"] = {
421894,
},
["Pestilence enflammée"] = {
421898,
421956,
421960,
421962,
425366,
425506,
427163,
427165,
429982,
},
["Aller à Zul’Gurub"] = {
421900,
},
["[DNT]Wake Furbolg"] = {
421905,
},
["Bourrasque d’extinction"] = {
421910,
422407,
422480,
422700,
423080,
423573,
429113,
1218321,
},
["Bulles tenaces"] = {
421911,
427707,
461106,
},
["Overgrown Hochenblume Visual"] = {
421917,
},
["Overgrown Saxifrage Visual"] = {
421918,
},
["Overgrown Writhebark Visual"] = {
421919,
},
["Déguisement de Mérithra très authentique"] = {
421920,
},
["Crystal Trail [DNT]"] = {
421921,
},
["Cancel Convos [DNT]"] = {
421926,
471037,
1221792,
},
["Aller aux îles de l’Écho"] = {
421927,
},
["Plume brûlante"] = {
421928,
421929,
424053,
424054,
424138,
},
["Panache brûlant"] = {
421930,
421939,
424052,
},
["Arbre enflammé"] = {
421933,
422324,
422325,
424089,
},
["Orbes d’ombreflamme"] = {
421937,
430417,
},
["Ombreflamme condensée"] = {
421940,
425485,
429931,
429933,
431975,
},
["Orbe d’ombreflamme"] = {
421942,
},
["[DNT] AdvFlyDown"] = {
421943,
},
["[DNT]Create Edge"] = {
421945,
},
["[DNT]Create Flame Walls"] = {
421946,
},
["Aiding the Accord - Dreamsurge - Quest Complete [DNT]"] = {
421947,
},
["Ping de dragon"] = {
421949,
},
["Flamme-noire !"] = {
421953,
425956,
425960,
426008,
},
["[DNT] Druid Energy Controller"] = {
421955,
},
["Invocation d’Yvelyn"] = {
421959,
421963,
},
["[DNT] Forcecast Resolve"] = {
421964,
},
["Ride Mole Cosmetic Aura"] = {
421966,
},
["[DNT] Aura Removed"] = {
421967,
},
["Incendie contrôlé"] = {
421971,
421972,
421973,
422091,
},
["Éclaboussures caustiques"] = {
421975,
421976,
421979,
},
["Flamme fatale"] = {
421978,
},
["Capture Point Timer [DNT]"] = {
421980,
},
["Floraison souillée"] = {
421981,
421986,
},
["Explosion de la nature"] = {
421982,
421985,
422078,
},
["Ombreflamme focalisée"] = {
421984,
},
["[DNT] Olivia Test Scenario Aura"] = {
421988,
},
["Don de la vengeance ursine"] = {
421990,
434257,
},
["Kill Credit: Plushy Lasher"] = {
421991,
},
["Représailles ursines"] = {
421996,
},
["[DNT] Conversation Start Spell (RRN)"] = {
421997,
1270431,
1284753,
1284754,
},
["Avatar de cendre"] = {
421998,
},
["Jauge du breuvage"] = {
421999,
},
["Souvenir de la bataille de Shattrath"] = {
422001,
},
["UNUSED Dummy Ping to Bunny [DNT]"] = {
422002,
},
["[DNT] Olivia Test Scenario - Join Scenario"] = {
422003,
},
["Souvenir de Thrall contre Garrosh"] = {
422004,
},
["Souvenir du finale du rivage Brisé Alliance"] = {
422005,
},
["Souvenir du finale du rivage Brisé Horde"] = {
422006,
},
["Souvenir du finale d’Antorus"] = {
422007,
},
["Placement discret de chapeau"] = {
422008,
},
["[DNT] Olivia Test Scenario - Exit Scenario"] = {
422009,
},
["Soutenir de la terreur de la Furie-du-Sud"] = {
422010,
},
["Souvenir de rétorsion"] = {
422011,
},
["Souvenirs des Visions de N’Zoth"] = {
422014,
},
["Fureur d’Urctos"] = {
422016,
434251,
},
["Waxbeard/Mole Copy Damage Aura [DNT]"] = {
422019,
426098,
},
["Terre brûlée par l’ombre"] = {
422023,
},
["Esprits des Kaldorei"] = {
422024,
422029,
422032,
428366,
431392,
431394,
431886,
},
["Cri torturé"] = {
422026,
},
["Trépas"] = {
422030,
427645,
427646,
},
["Colère intérieure"] = {
422033,
},
["Applique une aura : Porter coffre"] = {
422035,
},
["Esprit du Rêve angoissé"] = {
422036,
},
["Enchaînement d’ombreflamme"] = {
422039,
424791,
429753,
},
["[DNT]Finish Lethka Vyranoth RP"] = {
422041,
},
["Applique une aura : Porter coffre (non affiché)"] = {
422047,
},
["[DNT]Night elf transform"] = {
422049,
},
["[DNT] Conversation Start Spell and Give Kill Credit(RRN)"] = {
422050,
},
["Épines ombreuses"] = {
422053,
422464,
422466,
},
["Volcoross"] = {
422056,
},
["Porte-chaos"] = {
422057,
},
["[DNT] Summon Dream"] = {
422058,
},
["Initiateur de téléportation"] = {
422059,
},
["Fardeau de la trame"] = {
422066,
426519,
427721,
427722,
},
["Transformation d’Yvelyn"] = {
422068,
422069,
},
["[DNT] Aura: Block Interaction"] = {
422073,
},
["Sorbet d’eau-de-feu sans sucre"] = {
422075,
},
["Incarnation : Sélénien"] = {
422080,
},
["Bouture fumante"] = {
422081,
422083,
426566,
},
["[DNT] Aura: Cancel Block Interaction"] = {
422082,
},
["Mer en ébullition"] = {
422085,
422086,
},
["[DNT] Council of Dreams"] = {
422089,
422099,
422100,
},
["Flore agressive"] = {
422102,
422136,
423856,
423857,
423864,
424329,
424477,
424936,
424940,
},
["Creuset du serpent"] = {
422104,
423759,
424102,
429278,
430358,
432363,
},
["Summon Nightmare [DNT]"] = {
422107,
},
["Hanté par un cauchemar"] = {
422108,
422109,
},
["Infernapocalypse"] = {
422110,
},
["[DNT] Missile: Portal Ping"] = {
422113,
},
["Incarnation : Arbre de la Flamme"] = {
422115,
422120,
},
["Poussée ignée"] = {
422117,
470177,
},
["[DNT] Missile: Player Ping"] = {
422118,
},
["[DNT] enbiggen"] = {
422121,
},
["Malédiction de Mueh’zala"] = {
422124,
},
["Aide de chemin"] = {
422126,
},
["[DNT] Mod Phase Shift"] = {
422127,
453045,
464644,
},
["Romuul Working [DNT]"] = {
422128,
},
["Living Serevite Visual"] = {
422129,
},
["[DNT] Spriggan Reveal"] = {
422132,
},
["Minage… ?"] = {
422133,
422134,
422153,
422154,
423210,
},
["Belor’relos, le Mande-soleil"] = {
422141,
},
["Recrutement d’élémentaire"] = {
422145,
422236,
},
["Maelström solaire"] = {
422146,
425417,
},
["Répare les soufflets"] = {
422148,
},
["[DND] Proc Kill Summon"] = {
422149,
},
["[DNT] Private Conversation"] = {
422151,
422214,
422239,
422240,
459564,
459807,
460028,
},
["[DND] Clean Up"] = {
422155,
},
["Living Draconium Visual"] = {
422160,
},
["Dépôt d’ingrédient"] = {
422164,
422418,
422431,
422433,
422434,
422435,
},
["[ph] Activate Lashers"] = {
422165,
425061,
},
["[DND] Player was killed proc"] = {
422166,
},
["Rgl ! Rgl !"] = {
422170,
},
["Graine de la vie"] = {
422173,
422184,
426389,
426393,
426394,
426399,
426441,
426517,
426536,
426696,
},
["Assistant Archaeologist Name Override [DNT]"] = {
422180,
},
["Attraper la graine"] = {
422181,
422456,
426543,
},
["Dépassé par les responsabilités !"] = {
422182,
},
["Step 3: Spawn Elites [DNT]"] = {
422186,
429290,
429292,
},
["Rain Bubble Interact [DNT]"] = {
422194,
},
["[DNT] Boss Emote - Rain Bubble"] = {
422196,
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
["Talthonei Murmecendre"] = {
422213,
422217,
},
["Celebrant Reaction [DNT]"] = {
422223,
},
["Accessoire – Lunettes"] = {
422224,
},
["[DNT] Movement"] = {
422225,
423832,
},
["Moule d’arme"] = {
422226,
},
["Vague d’ombreflamme"] = {
422227,
422228,
422229,
},
["Choc cristallin"] = {
422233,
},
["Kill Credit: Forging 3"] = {
422235,
},
["Kill Credit: Forging 2"] = {
422237,
},
["Kill Credit: Forging 1"] = {
422238,
},
["Coupe au burin"] = {
422241,
},
["Ajout des granulés rouges poussiéreux"] = {
422248,
422252,
},
["Téléportail expérimental"] = {
422251,
422253,
},
["Ajout du flux igné"] = {
422254,
422255,
},
["Cosmetic - Holding Relic"] = {
422256,
},
["[DND] Player got a kill"] = {
422257,
},
["[DNT] Completion: Lysander Leaves"] = {
422259,
},
["[DNT] Don't Tread on Me"] = {
422262,
},
["Impact d’ombreflamme"] = {
422264,
},
["Racines ardentes"] = {
422276,
422320,
422321,
422322,
},
["[DNT] Repairing The Bellows Cover"] = {
422281,
},
["Pierre de foyer de la Flamme"] = {
422284,
},
["[DNT] Area Trigger: Eligible for Conversation"] = {
422286,
},
["[DNT] Cancel Shadows Curse Visual"] = {
422292,
},
["Surcharge d’herbe luxuriante"] = {
422293,
},
["Véhicule goutte – Utilisation"] = {
422296,
},
["Cartouchière des Lames perverties"] = {
422297,
},
["DNT TRAINING Apply Invisible Aura"] = {
422300,
},
["Esprit onirique en colère"] = {
422301,
},
["Lame plantée"] = {
422303,
},
["Tient de la racine orange"] = {
422304,
422391,
},
["Véhicule goutte – Utilisation forcée"] = {
422307,
},
["[DNT] Phase: In Combat Area"] = {
422313,
},
["Champignon flamboyant"] = {
422323,
423260,
423264,
424576,
424577,
424578,
424662,
},
["Soutien d’Erden"] = {
422326,
423317,
},
["Soutien de Lydiara"] = {
422327,
424303,
},
["Soutien de Shalasar"] = {
422328,
424317,
},
["Effacer les auras de maître artisan"] = {
422329,
},
["Poigne de spores lumineuses d’Erden"] = {
422330,
},
["Étincelle incendiaire"] = {
422331,
422332,
},
["Conseils de Erdène - Retirer"] = {
422335,
},
["Conseils de Shalasar - Retirer"] = {
422336,
},
["Rune de lien de Lydiara"] = {
422337,
},
["Vélin sophique de Shalasar"] = {
422338,
},
["Conseils de Lydiara - Retirer"] = {
422340,
},
["[DNT] Conversation: Start 001"] = {
422341,
},
["[DNT] Conversation: Start 002"] = {
422342,
},
["[DNT] Conversation: Start 003"] = {
422343,
},
["[DNT] Conversation: Start 004"] = {
422344,
},
["[DNT] Conversation: Start 005"] = {
422345,
},
["[DNT] Conversation: Start 006"] = {
422346,
},
["Tempête de fureur"] = {
422352,
443725,
},
["Scorched [DNT]"] = {
422363,
422364,
},
["Fouet de dragon"] = {
422365,
},
["Répit de la Lune"] = {
422371,
424424,
},
["Lissage de plumes"] = {
422372,
423225,
},
["Terreau toxique"] = {
422373,
424970,
},
["Dragon féerique"] = {
422374,
},
["Explosion féerique"] = {
422375,
},
["Marque de Vyranoth"] = {
422377,
},
["Célérité de spore"] = {
422379,
},
["[DNT] Fearful Shade Conversation"] = {
422383,
},
["Cancel Stealth [DNT]"] = {
422384,
},
["[DNT] Deception Shade Conversation"] = {
422385,
},
["[DNT] Guilt Shade Conversation"] = {
422386,
},
["Racines cendrées"] = {
422389,
422451,
422452,
422459,
},
["[DNT]Cancel Mark of Vyranoth"] = {
422422,
},
["Tient des légumes sauvages"] = {
422423,
422425,
},
["Tenir un melon écaille de rubis"] = {
422424,
422439,
},
["[DNT]Make Elementals Aggro"] = {
422436,
},
["Ensemble : costume de champion des Réprouvés"] = {
422437,
},
["[DNT] Channel: Read Floating Book, Subtle (Dracthyr)"] = {
422438,
},
["Branche de l’ancien tourmenté"] = {
422440,
},
["Racines de l’ancien tourmenté"] = {
422441,
425515,
425551,
425570,
425643,
425644,
425645,
},
["Dummy Aura - rare elite greedy gessie is active [DNT]"] = {
422442,
},
["Saccage botanique"] = {
422443,
422444,
422445,
422448,
},
["Tréant cendré"] = {
422450,
},
["[DNT]Instant Kill adds"] = {
422455,
},
["Cœur d’Amirdrassil"] = {
422457,
425227,
425228,
425229,
425230,
426254,
426292,
429375,
},
["Cœur ardent"] = {
422458,
},
["Contributeur de la poussée onirique"] = {
422460,
},
["[DNT] Dream Channel"] = {
422463,
},
["[DNT] Conversation: Heard Spawn Conversation"] = {
422467,
},
["[DNT] Wall of Flame"] = {
422474,
},
["Remède de brasseur"] = {
422476,
},
["Marque sigillaire cataclysmique"] = {
422479,
},
["Armoredon verdoyant"] = {
422486,
},
["[DNT]Instant Kill adds self"] = {
422489,
},
["[DNT] Override Display"] = {
422490,
422492,
422493,
},
["Ancien en feu"] = {
422491,
422494,
424313,
},
["10.1.5 Secrets – Influenceur – Toast – Indice trouvé"] = {
422506,
},
["10.1.5 Secrets – Influenceur – Feux d’artifice"] = {
422507,
},
["[DNT]Dummy Nuke"] = {
422508,
},
["Plume renforcée"] = {
422509,
422510,
424372,
425095,
425646,
427651,
428629,
},
["10.1.5 Secrets – Influenceur – Zone des feux d’artifice"] = {
422511,
},
["10.1.5 Secrets – Influenceur – Caméra"] = {
422512,
},
["10.1.5 Secrets – Influenceur – Panoramique"] = {
422513,
},
["10.1.5 Secrets - Influencer - Camera Pan Force Cast"] = {
422514,
},
["10.1.5 Secrets - Influencer - Camera Pan2"] = {
422515,
},
["Dévastation d’ombreflamme"] = {
422516,
422524,
422525,
422526,
429956,
432388,
432389,
},
["Noyau palpitant"] = {
422517,
422523,
},
["Tempête de feu supérieure"] = {
422518,
422519,
422520,
422522,
},
["Les Grands Dragons"] = {
422521,
430433,
430435,
430436,
430437,
430438,
430439,
430440,
430953,
},
["Flammes montantes"] = {
422528,
422529,
},
["Drain de lumière"] = {
422541,
422692,
427176,
439010,
},
["Augmentation du % des dégâts subis évités"] = {
422544,
},
["[DNT] Boom"] = {
422545,
},
["Dessin"] = {
422546,
},
["Champ de décomposition"] = {
422550,
453506,
},
["[DNT] Override Name: Warden Commander"] = {
422551,
},
["[DNT] Override Name: Warden Initiate"] = {
422552,
},
["[DNT] Override Name: Novice Darnassian Mage"] = {
422553,
},
["Ensemble : holo-binocles à calibrage chromatique"] = {
422554,
},
["Sky Change [DNT]"] = {
422555,
},
["Ensemble : lunettes de soleil tueuses bio-optiques à calibrage chromatique"] = {
422556,
},
["Ensemble : armure rétinienne à calibrage chromatique"] = {
422557,
},
["Push Reagent Quest"] = {
422561,
422674,
},
["Dévoreuse des morts"] = {
422564,
422628,
457535,
457536,
457537,
},
["Lancement de quête – Un flambeau transmis"] = {
422569,
},
["[DNT] Scorching Slash"] = {
422576,
},
["Conséquences incandescentes"] = {
422577,
422578,
},
["Ensemble : canons crâniens à calibrage chromatique"] = {
422579,
},
["Ensemble : bésicles ectoplasmiques à calibrage chromatique"] = {
422580,
},
["Graine de formation"] = {
422582,
422590,
422637,
422638,
426695,
426699,
427653,
},
["Bonus de force vitale"] = {
422584,
426701,
},
["[DNT] Conversation: Start A2/S2"] = {
422592,
},
["[DNT] Cosmetic: Lysander Idle"] = {
422599,
},
["<DNT>"] = {
422602,
463086,
463129,
463131,
463132,
463136,
463138,
463140,
463156,
463157,
463158,
463613,
464398,
466902,
467852,
468121,
468123,
471523,
1223527,
1223574,
1223672,
1224014,
1224354,
1224511,
1224561,
1225186,
1225601,
1245538,
1270924,
1271483,
1298995,
1302978,
1306863,
1306864,
1307209,
1308842,
1308847,
1309257,
1309368,
1309893,
1309895,
1309896,
},
["Barrière de force vitale"] = {
422605,
},
["Tempête en fusion"] = {
422606,
422608,
},
["[DNT] Shadow Hold: Conversation 001"] = {
422618,
},
["Rapportée"] = {
422622,
422623,
},
["[DNT] Shadow Hold: Conversation 002"] = {
422625,
},
["[DNT] Shadow Hold: Conversation 003"] = {
422626,
},
["[DNT] Shadow Hold: Conversation 004"] = {
422627,
},
["[DNT] Shadow Hold: Conversation 005"] = {
422629,
},
["[DNT] Shadow Hold: Conversation 006"] = {
422630,
},
["Summon Cloud [DNT]"] = {
422636,
},
["Porter les nuages"] = {
422642,
},
["[DNT] Abandon: Interrupt Conversation"] = {
422646,
},
["Ragecœur corrompu"] = {
422652,
},
["Plus de chaleur"] = {
422653,
422654,
},
["Ensemble : costume de chevaucheur de tempête"] = {
422666,
},
["Push Enchanting Reagent Quest"] = {
422675,
},
["Dummy Close Spell"] = {
422676,
},
["Charger le symbiote brûlé"] = {
422677,
422678,
},
["[DNT] Override Weapon"] = {
422679,
},
["Armes rudimentaires"] = {
422682,
425555,
425565,
443694,
},
["Flamme dévastatrice"] = {
422685,
},
["Brume somnolente"] = {
422686,
422687,
423773,
423775,
},
["[DNT] Prevention Aura"] = {
422688,
},
["Geysers de lave"] = {
422691,
422742,
422823,
},
["Transfert d’orbe de puissance"] = {
422695,
},
["[DNT] Beam: Nethus -> Sentinel"] = {
422697,
},
["Release [DNT]"] = {
422705,
},
["Esprit du Rêve purifié"] = {
422706,
425521,
},
["[DNT]Liang Test Spell 3"] = {
422712,
},
["Libération d’esprit du Rêve"] = {
422713,
},
["Piétinement de magma"] = {
422717,
422720,
},
["Épanouissement radial"] = {
422721,
425370,
426848,
430309,
430311,
430312,
},
["Ensemble : costume de chevaucheur de tempête tonitruante"] = {
422722,
},
["Attaques combinées"] = {
422734,
422735,
422745,
422782,
422801,
422804,
422808,
422814,
422816,
422817,
},
["Téléportation vers la scène"] = {
422736,
423053,
},
["Forcer les Kobolds à fuir"] = {
422738,
},
["Combiner des restes d’élémentaire"] = {
422739,
},
["Power Collector - Area Trigger"] = {
422740,
},
["Instakill Rider [DNT]"] = {
422741,
},
["Compteur de collectionneur de boules de puissance"] = {
422743,
},
["[DNT] Olivia Test Scenario - Contribution Tracker"] = {
422744,
},
["Druid Feral 10.2 Class Set 2pc"] = {
422747,
},
["Druid Feral 10.2 Class Set 4pc"] = {
422748,
},
["Rage d’ombreflamme"] = {
422750,
425703,
},
["Frénésie fumante"] = {
422751,
},
["[DNT] Olivia Test Scenario Aura - Corpse Catcher Teleport"] = {
422753,
},
["[DNT] Immunity"] = {
422761,
425063,
1240065,
1249664,
},
["Tourment coupant"] = {
422798,
430172,
},
["Tourment tranchant"] = {
422799,
},
["Tourment écorcheur"] = {
422800,
426527,
426534,
},
["Surcharge de gisement vivant"] = {
422809,
},
["Notes compilées"] = {
422818,
},
["Push Shard [DNT]"] = {
422822,
},
["Donner des gouttes de rosée émeraude"] = {
422824,
},
["[DNT]Dismount"] = {
422827,
},
["Dispersion de Feu de brousse"] = {
422832,
},
["Spreading Fire [ DNT]"] = {
422833,
},
["[DNT] Target Guardian"] = {
422834,
422888,
},
["(DNT) Kill Credit - Cave Scuttler"] = {
422835,
},
["Rugissement apocalyptique"] = {
422837,
422839,
},
["Apprenez la recette légendaire : Travail du cuir"] = {
422838,
},
["Champignon sain"] = {
422840,
},
["Barrier - Channel: Fire to Target [DNT]"] = {
422841,
},
["Champignon de Maîtrise"] = {
422842,
},
["Champignon hâtif"] = {
422843,
},
["Niveau d’objet"] = {
422844,
},
["[DNT] KC: Felflame Brazier"] = {
422845,
},
["Barrier Channel: Fire Missiles 2. [DNT]"] = {
422846,
},
["Barrier Channel: Fire Missiles [DNT]"] = {
422847,
},
["Fire Missiles [DNT]"] = {
422848,
422931,
},
["[DNT]Fire Missiles 1"] = {
422849,
},
["Death Knight Blood 10.2 Class Set 2pc"] = {
422850,
},
["Death Knight Blood 10.2 Class Set 4pc"] = {
422851,
},
["Death Knight Frost 10.2 Class Set 2pc"] = {
422852,
},
["Death Knight Frost 10.2 Class Set 4pc"] = {
422853,
424350,
},
["Death Knight Unholy 10.2 Class Set 2pc"] = {
422854,
},
["Death Knight Unholy 10.2 Class Set 4pc"] = {
422855,
},
["Demon Hunter Havoc 10.2 Class Set 2pc"] = {
422857,
},
["Badge d’amitié émeraude de Pip"] = {
422858,
},
["Demon Hunter Havoc 10.2 Class Set 4pc"] = {
422859,
},
["Demon Hunter Vengeance 10.2 Class Set 2pc"] = {
422860,
},
["Demon Hunter Vengeance 10.2 Class Set 4pc"] = {
422861,
},
["Druid Balance 10.2 Class Set 2pc"] = {
422862,
},
["Druid Balance 10.2 Class Set 4pc"] = {
422863,
},
["Druid Guardian 10.2 Class Set 2pc"] = {
422864,
},
["Druid Guardian 10.2 Class Set 4pc"] = {
422865,
},
["Druid Restoration 10.2 Class Set 2pc"] = {
422866,
},
["Druid Restoration 10.2 Class Set 4pc"] = {
422867,
},
["Evoker Augmentation 10.2 Class Set 2pc"] = {
422868,
},
["Evoker Augmentation 10.2 Class Set 4pc"] = {
422869,
},
["Ensemble de classe d’évocateur Dévastation 10.2 (2 pièces)"] = {
422870,
},
["Ensemble de classe d’évocateur Dévastation 10.2 (4 pièces)"] = {
422871,
},
["Evoker Preservation 10.2 Class Set 2pc"] = {
422872,
},
["Evoker Preservation 10.2 Class Set 4pc"] = {
422873,
},
["Hunter Beast Mastery 10.2 Class Set 2pc"] = {
422874,
},
["Hunter Beast Mastery 10.2 Class Set 4pc"] = {
422875,
},
["Hunter Marksmanship 10.2 Class Set 2pc"] = {
422876,
},
["Hunter Marksmanship 10.2 Class Set 4pc"] = {
422877,
},
["Hunter Survival 10.2 Class Set 2pc"] = {
422878,
},
["Hunter Survival 10.2 Class Set 4pc"] = {
422879,
},
["Mage Arcane 10.2 Class Set 2pc"] = {
422880,
},
["Mage Arcane 10.2 Class Set 4pc"] = {
422881,
},
["Mage Fire 10.2 Class Set 2pc"] = {
422882,
},
["Mage Fire 10.2 Class Set 4pc"] = {
422883,
424289,
},
["Mage Frost 10.2 Class Set 2pc"] = {
422884,
},
["Mage Frost 10.2 Class Set 4pc"] = {
422885,
},
["Monk Brewmaster 10.2 Class Set 2pc"] = {
422886,
},
["Monk Brewmaster 10.2 Class Set 4pc"] = {
422887,
},
["Monk Mistweaver 10.2 Class Set 2pc"] = {
422889,
},
["Monk Mistweaver 10.2 Class Set 4pc"] = {
422890,
},
["Monk Windwalker 10.2 Class Set 2pc"] = {
422891,
},
["Monk Windwalker 10.2 Class Set 4pc"] = {
422892,
},
["Paladin Holy 10.2 Class Set 2pc"] = {
422893,
},
["Paladin Holy 10.2 Class Set 4pc"] = {
422894,
},
["Paladin Protection 10.2 Class Set 2pc"] = {
422895,
},
["Paladin Protection 10.2 Class Set 4pc"] = {
422896,
},
["Priest Discipline 10.2 Class Set 2pc"] = {
422899,
},
["Priest Discipline 10.2 Class Set 4pc"] = {
422900,
},
["Priest Holy 10.2 Class Set 2pc"] = {
422901,
},
["Priest Holy 10.2 Class Set 4pc"] = {
422902,
},
["Priest Shadow 10.2 Class Set 2pc"] = {
422903,
},
["Priest Shadow 10.2 Class Set 4pc"] = {
422904,
},
["Rogue Assassination 10.2 Class Set 2pc"] = {
422905,
},
["Rogue Assassination 10.2 Class Set 4pc"] = {
422906,
},
["Rogue Outlaw 10.2 Class Set 2pc"] = {
422907,
},
["Rogue Outlaw 10.2 Class Set 4pc"] = {
422908,
},
["Rogue Subtlety 10.2 Class Set 4pc"] = {
422909,
},
["Rogue Subtlety 10.2 Class Set 2pc"] = {
422910,
},
["Shaman Elemental 10.2 Class Set 2pc"] = {
422911,
},
["Shaman Elemental 10.2 Class Set 4pc"] = {
422912,
},
["Shaman Enhancement 10.2 Class Set 2pc"] = {
422913,
},
["Shaman Enhancement 10.2 Class Set 4pc"] = {
422914,
},
["Shaman Restoration 10.2 Class Set 2pc"] = {
422915,
},
["Shaman Restoration 10.2 Class Set 4pc"] = {
422916,
},
["Warlock Affliction 10.2 Class Set 2pc"] = {
422917,
},
["Warlock Affliction 10.2 Class Set 4pc"] = {
422918,
},
["Warlock Demonology 10.2 Class Set 2pc"] = {
422919,
},
["Warlock Demonology 10.2 Class Set 4pc"] = {
422920,
},
["Warlock Destruction 10.2 Class Set 2pc"] = {
422921,
},
["Warlock Destruction 10.2 Class Set 4pc"] = {
422922,
},
["Warrior Arms 10.2 Class Set 2pc"] = {
422923,
},
["Warrior Arms 10.2 Class Set 4pc"] = {
422924,
},
["Warrior Fury 10.2 Class Set 2pc"] = {
422925,
},
["Warrior Fury 10.2 Class Set 4pc"] = {
422926,
},
["Warrior Protection 10.2 Class Set 2pc"] = {
422927,
},
["Warrior Protection 10.2 Class Set 4pc"] = {
422928,
},
["Bosquets flamboyants"] = {
422929,
423722,
423728,
423824,
424090,
424091,
424092,
424302,
},
["[DNT]Fire Missiles 3"] = {
422930,
},
["[DNT] Fire Missiles 2"] = {
422933,
},
["Particules de couverture chaude"] = {
422934,
},
["Tempête de feu éternelle"] = {
422935,
423706,
423707,
423708,
423751,
425524,
425525,
429782,
432420,
},
["Kill Credit: Orb"] = {
422936,
422967,
},
["Téléportation vers le bastion de Tyr"] = {
422937,
},
["Récolté"] = {
422938,
},
["Réinitialisation de la forge"] = {
422942,
},
["Graines d’Amirdrassil"] = {
422944,
430427,
},
["Surge Countdown Timer [DNT]"] = {
422947,
},
["Barrier Channel: Flame Thrower [DNT]"] = {
422951,
},
["Fuseau démêleur de Nymue"] = {
422953,
422956,
427072,
},
["DNT TRAINING Apply Aura"] = {
422958,
},
["Dynamisation du baron Braunpique"] = {
422963,
},
["Rune de fréquence"] = {
422968,
},
["Colère vindicative"] = {
422969,
},
["[DNT]Ping Buri and Suzska Fly"] = {
422971,
},
["Frozenheart's Wrath - 1 [DNT]"] = {
422973,
},
["Frozenheart's Wrath - 3 [DNT]"] = {
422974,
},
["Camarade d’étude"] = {
422975,
},
["[DNT] Smolderon Power Bar Color"] = {
422977,
},
["Débordement arcanique"] = {
422979,
422980,
422981,
1231408,
1231469,
1253597,
1253648,
},
["Frozenheart's Wrath - 2 [DNT]"] = {
422984,
},
["Orbe de Rathmus"] = {
422986,
},
["Courroux du Cœur gelé"] = {
422988,
},
["[DNT] Minor Find: Instigator Aura"] = {
422989,
},
["[DNT] Quest: Nethus Defeated"] = {
422990,
},
["Reprise"] = {
422993,
},
["[DNT] Creature Actions: Invisibility Trigger"] = {
422995,
},
["Shout>Laugh [DNT]"] = {
423006,
},
["Shout>Shout [DNT]"] = {
423007,
},
["Conversation Aura: Talk/Laugh/Shout [DNT]"] = {
423009,
},
["Bouclier de fustigateur"] = {
423015,
444731,
444732,
446645,
446649,
},
["Détonation de fustigateur"] = {
423018,
423019,
},
["Superfloraison réussie"] = {
423020,
},
["Cendres de la braisâme"] = {
423021,
426906,
426911,
427958,
},
["Menu Épique N"] = {
423022,
},
["Menu Rare N"] = {
423023,
},
["Menu Commun N"] = {
423024,
},
["Menu Épique O"] = {
423025,
},
["Menu Rare O"] = {
423026,
},
["Menu Commun O"] = {
423027,
},
["Graine onirique"] = {
423029,
425856,
429182,
429183,
},
["Menu Épique P"] = {
423030,
},
["Menu Rare P"] = {
423031,
},
["Menu Commun P"] = {
423032,
},
["Confluence de feu-sorcier"] = {
423033,
423035,
423038,
423040,
423041,
423042,
423044,
423045,
423059,
423084,
423085,
},
["Regard du vigilant"] = {
423034,
},
["[DNT] Minibloom"] = {
423043,
431270,
},
["Invocation de gangreflamme"] = {
423048,
},
["Infusion de gangreflamme"] = {
423049,
},
["La voie du sang"] = {
423054,
},
["[DNT]Barrier Magic Fly Ping"] = {
423056,
},
["[DNT] Area Trigger: Spell Visual"] = {
423057,
423600,
435014,
},
["Barrière de soins"] = {
423058,
},
["[DNT] Shaking Pineshrew"] = {
423060,
},
["Musaraigne des pins tremblante"] = {
423061,
},
["Marteau de pureté"] = {
423062,
423072,
423076,
423121,
446587,
446598,
458280,
458281,
458283,
458284,
},
["Passenger Aura [DNT]"] = {
423065,
425015,
426356,
438990,
440416,
443948,
448077,
453290,
457041,
459832,
460639,
461249,
1255186,
},
["Ensemble : grande tenue d’Amirdrassil"] = {
423067,
},
["Corruption de gangreflamme"] = {
423073,
},
["Cristal chatoyant"] = {
423074,
446749,
},
["Vol de puissance"] = {
423077,
},
["Dummy Aura for imbuement [DNT]"] = {
423083,
},
["[DNT] - Area Trigger Spell - Obstacle Effect - Stand"] = {
423090,
},
["Cible de la cible de taupe"] = {
423095,
423096,
},
["10.1.5 Secrets - Influencer - Lightning Thief Spawn in"] = {
423098,
},
["Fournaise d’embrasement"] = {
423099,
423109,
423582,
423627,
423745,
429106,
443812,
443969,
1218308,
},
["Jaillissement de feu de brousse"] = {
423102,
423104,
423105,
423125,
},
["Frappe cruelle"] = {
423108,
423110,
},
["Mâchoires du cataclysme"] = {
423117,
423118,
423119,
424156,
424159,
},
["Augure de la flamme primordiale"] = {
423124,
},
["Mérithra"] = {
423126,
431679,
},
["[DNT] RP: Cancel Summon"] = {
423137,
423138,
423139,
},
["Vérification périodique de camarade de jeu"] = {
423141,
},
["Bouleversement du Néant"] = {
423145,
423305,
423356,
428126,
440207,
457972,
},
["Phase Change"] = {
423146,
},
["Cacher N annuler"] = {
423153,
},
["Verrouiller N"] = {
423154,
},
["Verrou"] = {
423155,
423275,
423276,
423289,
423290,
423291,
423292,
423293,
423295,
423296,
},
["Puissance détournée"] = {
423156,
423162,
423163,
423165,
441219,
},
["Celebrant Reaction - Warning [DNT]"] = {
423167,
},
["Cancel: Sprucecrown Walking Auras [DNT]"] = {
423169,
},
["Auras ambulantes"] = {
423170,
},
["Appel de voleur"] = {
423171,
},
["Lightning Thief - Area Trigger and Aura"] = {
423172,
},
["Herbes récoltées"] = {
423173,
423182,
423183,
423184,
},
["Maladresse avec boule de puissance"] = {
423180,
},
["Aura de camarade de jeu"] = {
423181,
},
["Recherche d’appel"] = {
423185,
},
["Nettoyer N"] = {
423188,
432383,
432384,
},
["Nettoyer O"] = {
423189,
432387,
},
["Nettoyer P"] = {
423190,
432385,
},
["Carapace fortifiée"] = {
423200,
423228,
426181,
426215,
426251,
429976,
439600,
445409,
452837,
452840,
},
["Auto-Adjuster Highlight - 2. Highlighting [DNT]"] = {
423201,
},
["[DNT] Seeker Mode Highlight"] = {
423202,
},
["Gerithus channel - post imbuement [DNT]"] = {
423203,
},
["Cancel Auto-Adjuster Highlight [DNT]"] = {
423204,
},
["[DNT] 10.2.5 AA - Dowsing - Tutorial - Q0 - Cancel Seeker Mode Highlight"] = {
423205,
},
["[DNT] Remove Goggles Highlight"] = {
423206,
},
["[DNT] 10.2.5 AA - Dowsing - Tutorial - Q0 - Cancel Remove Goggles Highlight"] = {
423207,
},
["Minerai récolté"] = {
423209,
},
["Sanguinaire courroucé"] = {
423211,
},
["Verrouiller O"] = {
423215,
},
["Cacher O annuler"] = {
423216,
},
["(DNT) Power Orb (generic)"] = {
423219,
},
["Verrouiller P"] = {
423223,
},
["Cacher P annuler"] = {
423224,
},
["Donner N"] = {
423229,
423232,
423233,
},
["[DEBUG] Duck Polymorph"] = {
423231,
},
["Brise-rêve verdoyant"] = {
423234,
423250,
428764,
428769,
430379,
430381,
430382,
430384,
},
["[DNT] Trigger Every Curse"] = {
423235,
},
["[DNT] Remove Every Curse"] = {
423236,
},
["Observation Mode Highlight [DNT]"] = {
423238,
},
["Cancel Observation Mode Highlight [DNT]"] = {
423239,
},
["[DNT] Cancel All Harmful Auras"] = {
423247,
},
["Transfert d’énorme orbe de puissance"] = {
423248,
},
["Énorme orbe de puissance"] = {
423249,
},
["Germination flamboyante"] = {
423265,
423266,
423270,
427928,
},
["Braise bouillonnante"] = {
423267,
423268,
423269,
423286,
423287,
},
["Torch Aura (coming out of combat)"] = {
423271,
},
["10.1.5 Secrets - Influencer - Fireworks Bunny"] = {
423273,
},
["Floraison flamboyante"] = {
423294,
},
["10.1.5 Secrets - Influencer - Fireworks Bunny Area"] = {
423297,
},
["Esprit gardien d’ours"] = {
423306,
423315,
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
["Apprenez la recette légendaire : Calligraphie"] = {
423313,
},
["Apprenez la recette légendaire : Enchantement"] = {
423314,
},
["Aura persistante"] = {
423320,
},
["Alchimie de Khaz Algar"] = {
423321,
423322,
},
["10.1.5 Secrets - Influencer -Firework Area Trigger  Bunny - pn"] = {
423325,
},
["Aura d’échelonnage de The War Within"] = {
423329,
1221149,
},
["Instant Shield [DNT]"] = {
423331,
},
["Forge de Khaz Algar"] = {
423332,
423344,
},
["Cuisine de Khaz Algar"] = {
423333,
423345,
},
["Enchantement de Khaz Algar"] = {
423334,
423346,
},
["Ingénierie de Khaz Algar"] = {
423335,
423347,
},
["Pêche de Khaz Algar"] = {
423336,
423348,
},
["Calligraphie de Khaz Algar"] = {
423338,
423350,
},
["Joaillerie de Khaz Algar"] = {
423339,
423351,
},
["Travail du cuir de Khaz Algar"] = {
423340,
423352,
},
["Minage de Khaz Algar"] = {
423341,
423353,
},
["Dépeçage de Khaz Algar"] = {
423342,
423354,
},
["Couture de Khaz Algar"] = {
423343,
423355,
},
["Herboristerie de Khaz Algar"] = {
423349,
},
["Time-Stuck Cosmetic Effect"] = {
423358,
},
["Disparition des clones et annulation des discussions"] = {
423372,
428395,
440741,
458805,
467129,
1314579,
},
["Lancer de dynamite !"] = {
423374,
423384,
},
["Réverbération sacrée"] = {
423377,
423379,
},
["Cristal de dispersement"] = {
423385,
},
["[DNT]Cancel Heal Barrier Aura"] = {
423388,
},
["Surcharge de gisement renforcée"] = {
423394,
},
["Surcharge d’herbe renforcée"] = {
423395,
},
["Frénésie en fusion"] = {
423396,
423397,
},
["[DNT] Area Trigger Warning"] = {
423398,
},
["Cristal de dispersion pillé"] = {
423404,
},
["[DNT] Inflorescence (Melee Denial)"] = {
423405,
},
["Flots embrasés"] = {
423407,
423476,
423494,
423897,
423898,
423899,
423900,
},
["Orbe restauré"] = {
423408,
},
["Enveloppe"] = {
423412,
},
["Tourbillon enflammé"] = {
423417,
423423,
},
["Floraison d’Amirdrassil"] = {
423418,
426678,
426718,
426726,
429204,
},
["Énigmentaire"] = {
423425,
},
["[DNT] Despawn Player Clones"] = {
423426,
},
["[DNT] Despawn Area Triggers"] = {
423430,
435579,
},
["Harmonie avec le Chi"] = {
423439,
423458,
448392,
448554,
448555,
457013,
457110,
},
["Léthargie apaisante"] = {
423469,
},
["Transformation brûlante"] = {
423473,
423559,
424256,
429335,
},
["Éclair brûlemèche"] = {
423479,
425674,
428043,
441035,
},
["Bélier rôti"] = {
423483,
},
["Concord Observatory - Attune Scene [DNT]"] = {
423486,
},
["Concord Observatory - Attune Scene COMPLETE [DNT]"] = {
423487,
},
["Finale captivante"] = {
423488,
},
["Vague de brûlure"] = {
423491,
},
["[DNT] Horseman Skybox"] = {
423493,
},
["Torgnole de cire"] = {
423498,
},
["Notes d’Eadweard"] = {
423499,
},
["Torgnole sauvage"] = {
423501,
427955,
},
["[DNT] Relic Liftoff"] = {
423502,
},
["Combustion finale"] = {
423503,
},
["Chevaucheur de tempête cuirassé algarien noir et rouge"] = {
423504,
},
["[DNT]Vyranoth Ping Cinder Summit"] = {
423505,
},
["Chevaucheur de tempête cuirassé algarien doré et bleu"] = {
423506,
},
["Chevaucheur de tempête cuirassé algarien argent et jaune"] = {
423507,
},
["Chevaucheur de tempête cuirassé algarien bronze et violet"] = {
423508,
},
["Révérence sacrée"] = {
423510,
427810,
},
["Retombée ardente"] = {
423511,
423512,
423514,
430416,
},
["Annonce de spécialiste en histoire honoraire"] = {
423513,
},
["[DNT] Iskaara Tuskar Spirit - Chef Aura"] = {
423515,
},
["Fusible ardent"] = {
423517,
},
["Soulèvement de gros griffe-saillante"] = {
423518,
},
["Balayage d’agonie"] = {
423523,
},
["Porté par la pluie"] = {
423525,
},
["[DNT] Award Kill Credit Periodic"] = {
423526,
},
["Aggravation angoissée"] = {
423529,
},
["Geignement tourmenté"] = {
423531,
},
["Murmures diffus du Rêve"] = {
423532,
},
["Renforcement élémentaire !"] = {
423533,
},
["[DNT] Spawn Sentinel Ghost"] = {
423535,
},
["Murmures tangibles du Rêve"] = {
423537,
},
["Impact instable"] = {
423538,
429907,
443838,
},
["DNT Blob Vehicle - Riding"] = {
423540,
},
["Tourbillon de vent fantasque"] = {
423548,
423551,
},
["Saut haut lent JcJ"] = {
423554,
424642,
},
["[DNT]Ping Vyranoth and Protos to Fly Away - Final"] = {
423555,
},
["Fragments instables"] = {
423557,
443405,
},
["[DNT] 10.2.5 AA - Traitor's Rest - Cancel RUNE Analysis"] = {
423563,
},
["[DNT] Heal Flower Visual"] = {
423565,
},
["Cape ténébreuse"] = {
423566,
},
["Blocker Trigger"] = {
423567,
},
["Frénésie démoniaque"] = {
423576,
1294770,
1294774,
},
["Empreinte profondes"] = {
423578,
423581,
},
["Fiel funeste"] = {
423585,
},
["Échos du courroux"] = {
423590,
},
["[DNT] Abandon Quest: Teleport to Top of Shadow Hold"] = {
423594,
},
["[DNT] Area Trigger: Maiev Point At Me"] = {
423595,
423681,
},
["[DNT] Guardian: Teleport to Demon Creator"] = {
423597,
},
["Graine flamboyante"] = {
423598,
423720,
},
["[DNT] Seed of Amirdrassil - Pickup Trigger"] = {
423599,
},
["Graine d’Amirdrassil"] = {
423601,
423700,
423702,
423709,
429858,
429861,
429862,
430293,
},
["[DNT] Teleport: Back to Safety"] = {
423603,
423604,
},
["Fin de course"] = {
423609,
},
["Transport de soupe"] = {
423616,
},
["Cascade d’étoiles"] = {
423617,
},
["Explosion de Trait gangrené"] = {
423619,
},
["Invocation de Trait gangrené"] = {
423620,
},
["Distribuer de la soupe"] = {
423622,
424586,
424591,
},
["Outil de barre d’énergie du cavalier draconique"] = {
423624,
},
["[DNT/UNUSED] Kill Credit"] = {
423625,
},
["Summon Firehawk Strafe [DNT]"] = {
423630,
},
["Potion de Marche sur l’eau instable"] = {
423637,
},
["Pépé de fête"] = {
423638,
423641,
423674,
423698,
},
["Cosmetic Aura: Denizens 1 [DNT]"] = {
423644,
},
["Ruse gracieuse"] = {
423647,
},
["Éjection explosive"] = {
423648,
423650,
423651,
},
["Vestige radieux"] = {
423652,
430843,
431966,
433279,
},
["Ouille !"] = {
423654,
1215576,
},
["Frénésie d’émeraude"] = {
423657,
},
["Ping Flamethrower Target [DNT]"] = {
423658,
},
["Grande frénésie d’émeraude"] = {
423659,
},
["Frénésie d’émeraude massive"] = {
423660,
},
["Voile paisible"] = {
423662,
},
["Ignore"] = {
423666,
},
["[DNT] Area Trigger: Controller Spell"] = {
423667,
1226223,
1226224,
},
["On Fire [DNT]"] = {
423671,
},
["Minor Finds - Artifact Transformation Controller [DNT]"] = {
423672,
},
["Minor Finds - Kill Credit Controller [DNT]"] = {
423673,
},
["[DNT] Reveal Hr'qoth"] = {
423675,
},
["Cristal de dispersion"] = {
423680,
},
["Pieds légers"] = {
423683,
},
["[DNT] Local Event"] = {
423684,
},
["[DNT] AHHHH"] = {
423696,
},
["Fardeau du Rêve"] = {
423697,
425323,
},
["Épanouissement de tourment"] = {
423699,
428628,
},
["Mixture supérieure"] = {
423701,
},
["Spécialiste du tir"] = {
423703,
424254,
},
["Étincelles incandescentes"] = {
423711,
423712,
423713,
423715,
426150,
},
["Coup de poing rocailleux"] = {
423718,
},
["Poussée onirique à moitié oubliée"] = {
423721,
},
["Light Maintain Aura - Kyron Warstone"] = {
423723,
},
["Light Trigger - Lamplighter"] = {
423724,
},
["Supplice de la mort"] = {
423726,
423760,
1240364,
},
["Salve de traits funestes"] = {
423734,
1251989,
},
["Bénédiction d’Athianne"] = {
423735,
423742,
423744,
},
["Forger la hache"] = {
423736,
},
["[DNT]Barrier Primalist Random Fire Missiles"] = {
423740,
},
["Spawn Spell - Artifact Bunny 1[DNT]"] = {
423743,
427027,
427194,
},
["Créer une dague de parlépine"] = {
423747,
423748,
423749,
},
["Proximity Discovery - Highlight Aura [DNT]"] = {
423750,
},
["[DNT] Discovered 50%"] = {
423752,
},
["Explosion dispersive"] = {
423753,
423768,
},
["[DNT] Discovered 33%"] = {
423756,
},
["Capteur d’afflux"] = {
423764,
},
["Tison d’ombrefeu"] = {
423765,
},
["Coups fracturant"] = {
423766,
},
["Outrepasser le nom"] = {
423767,
423769,
423776,
},
["Phase Shift Normal"] = {
423770,
},
["À mort"] = {
423777,
},
["Portable Party Platter Desserts (DNT)"] = {
423780,
},
["[DNT] Arena Phase Shift Normal"] = {
423782,
},
["[DNT]Suzska Water Missile to Random Target"] = {
423791,
},
["Faveur de Tyr"] = {
423792,
},
["[DNT]Periodic Trigger - Suzska Water Missiles"] = {
423794,
},
["Indispensables pour les fêtes"] = {
423797,
},
["[DNT]Buri Wind Missile to Random Target"] = {
423799,
},
["[DNT]Periodic Trigger - Buri Wind Missiles"] = {
423800,
},
["Invocation de cerf"] = {
423806,
},
["[DNT]Center Visual"] = {
423810,
},
["Évase-toile"] = {
423816,
440399,
440426,
460426,
},
["Cosmetic - WAGuard03 Breakable"] = {
423818,
},
["Racines rampantes carbonisées"] = {
423820,
423822,
},
["Barrière prismatique de masse de Khadgar"] = {
423821,
},
["[DNT] Nightmare"] = {
423823,
},
["Métamorphose de démangeaison de Khadgar"] = {
423831,
},
["Vengeance de la tempête"] = {
423839,
464271,
},
["Racines entravantes de l’Archidruide"] = {
423840,
},
["Lacération verdoyante"] = {
423842,
429798,
},
["Loir Écila"] = {
423852,
},
["[DNT] Nymue RP Approach"] = {
423855,
},
["Supplanter le saut rapide lié à une touche"] = {
423859,
},
["Connaissance des voies temporelles"] = {
423860,
471543,
1229052,
1258529,
1269517,
},
["Maîtrise des voies temporelles"] = {
423861,
471544,
1229050,
1258528,
1269518,
},
["Défenseurs de la poussée amicale"] = {
423865,
},
["Set Health 80%, No Regen - Self [DNT]"] = {
423866,
},
["Cerf du Rêve bourgeonnant"] = {
423871,
},
["Cleanup After Cutscene TTT [DNT]"] = {
423872,
},
["Cerf du Rêve solegrâce"] = {
423873,
},
["Invocation d’un gardien du printemps"] = {
423875,
},
["Invocation du rempart de l’hiver"] = {
423876,
},
["Cerf du Rêve ravivé"] = {
423877,
},
["Marque de Q’onzu"] = {
423878,
423895,
},
["Tourbillon infectieux"] = {
423879,
},
["Gardien du printemps"] = {
423880,
423881,
},
["Overload Test Deposit"] = {
423882,
},
["Vos paupières se font lourdes…"] = {
423887,
423889,
431391,
},
["Cerf du Rêve lunaire"] = {
423891,
},
["[DNT] Gotcha!"] = {
423892,
423922,
},
["Petite lueur"] = {
423901,
},
["Le rempart de l’hiver"] = {
423902,
423903,
},
["Floraisons de rêve dansantes"] = {
423905,
423906,
},
["Grand bond (Devant, Grand)"] = {
423911,
},
["_QID76398 Accept Spell [DNT]"] = {
423913,
},
["Cancel Maintain Summon [DNT]"] = {
423914,
425163,
428801,
444465,
},
["Gagné !"] = {
423918,
454821,
454830,
},
["Rocher préféré de Moragh"] = {
423920,
423932,
},
["Plume verdoyante d’Ori"] = {
423921,
424141,
},
["Croc de griffenuit frénétique"] = {
423923,
423925,
},
["Rune de Criniombre"] = {
423926,
424173,
424175,
424177,
},
["Pincée de magie de Rêve"] = {
423927,
},
["Both _QID76389/76398 Complete [DNT]"] = {
423928,
},
["_QID76398 Complete Spell [DNT]"] = {
423929,
},
["Flaque de cire"] = {
423931,
423934,
},
["10.2.0 [VCO] Frozen Area Decal - IGC"] = {
423938,
},
["Colle de Tisserande"] = {
423940,
},
["Fouet empoisonné"] = {
423941,
},
["Grand bond (Devant, Grand, Autre)"] = {
423943,
},
["Grand bond (Devant, Grand, Zone)"] = {
423944,
},
["[DNT] Remove Auras"] = {
423946,
},
["Partager la songefeuille en lambeaux"] = {
423947,
},
["[DNT] Deputize Player - Leatherworking"] = {
423948,
423962,
},
["Chevaucher le feu d’artifice"] = {
423949,
423955,
424049,
},
["Grand bond (Devant, Droit)"] = {
423950,
},
["Tir accidentel !"] = {
423951,
},
["Grand bond (Devant, Tir accidentel)"] = {
423952,
},
["[DNT] Deputize Player - Enchanting"] = {
423961,
423977,
},
["Ermite du Crépuscule"] = {
423963,
},
["Kill Credit for Gnarlroot [DNT]"] = {
423964,
},
["Songefeuille en lambeaux"] = {
423965,
},
["Cosmetic - Void Lightning"] = {
423968,
423969,
},
["<DNT> Hat"] = {
423970,
423971,
},
["lié à l’ombre"] = {
423972,
},
["Ombrelien tendu"] = {
423973,
423974,
424812,
424830,
424832,
424843,
424844,
},
["Ombreflamme rugissante"] = {
423975,
},
["Partager les notes de Shalasar"] = {
423976,
},
["Camarade d’étude : éclats radieux des cendres"] = {
423978,
},
["Nettoyer Q"] = {
423984,
432386,
},
["Verrouillage Q"] = {
423987,
},
["Cacher Q annuler"] = {
423988,
},
["Menu Épique Q"] = {
423989,
},
["Menu Rare Q"] = {
423990,
},
["Menu Commun Q"] = {
423991,
},
["Échappement du Rêve"] = {
423993,
423994,
428480,
428481,
},
["[DNT] Infectious Whirl, Other"] = {
423996,
},
["Donner Q"] = {
423998,
424001,
},
["[DNT] Hide"] = {
423999,
},
["Sporogenèse"] = {
424002,
424003,
424773,
},
["Apparition de spore"] = {
424005,
424008,
},
["Pyroseigneur runique"] = {
424009,
},
["Channel: Herbalism Loop Cosmetic [DNT]"] = {
424014,
},
["Près d’un circuit de course"] = {
424018,
},
["Canalisation de nature enflammée"] = {
424020,
},
["Bannière des Réjouissances glaciales"] = {
424022,
424023,
},
["Poigne de spores lumineuses symbiotiques"] = {
424024,
425065,
425077,
427446,
429135,
},
["[DNT] Sparkle Ring Visual"] = {
424025,
},
["Gestion de monture"] = {
424026,
},
["État de traque sur une monture volante"] = {
424027,
},
["Graine onirique éternelle"] = {
424029,
424031,
424042,
},
["Lancer d’orbe de puissance"] = {
424032,
},
["Lancer d’énorme orbe de puissance"] = {
424033,
},
["<DNT> Health"] = {
424038,
424040,
},
["Avantage sournois"] = {
424044,
},
["Faisceau de canalisation de feu"] = {
424046,
427970,
427988,
},
["[DNT] Poly Lockout"] = {
424048,
},
["Chapelet de spécialités culinaires"] = {
424051,
},
["Voile de somnichouette"] = {
424056,
424408,
},
["Clair de lune infini"] = {
424058,
425206,
425217,
425219,
428682,
},
["[DNT]Area Trigger Visuals - Green Column of Light"] = {
424059,
},
["Avantage sournois (SnD)"] = {
424066,
},
["Didacticiel du menu"] = {
424068,
424098,
424099,
},
["Kriss flamboyant de Fystia"] = {
424073,
424075,
},
["Balafre du feu"] = {
424074,
},
["Avantage sournois (Déluge de lames)"] = {
424080,
},
["Avantage sournois (Poussée d’adrénaline)"] = {
424081,
},
["Réacteurs de saut de Mimiron"] = {
424082,
},
["Fusion de réacteurs de saut"] = {
424084,
},
["DNT Mimiron's Booster Part"] = {
424085,
},
["Grand heurt"] = {
424086,
1307116,
},
["Points% vie"] = {
424088,
},
["DNT Lightning Thief Despawn Visual"] = {
424093,
},
["Détection des adversaires"] = {
424096,
},
["Ensemble : fardeaux temporels"] = {
424097,
},
["Libération des ténèbres"] = {
424100,
},
["10.1.5 Secrets - Toast - Found Clue"] = {
424103,
424232,
},
["Régénération de vigueur accélérée"] = {
424104,
},
["Racine de feu"] = {
424105,
424107,
},
["Location Marker Visibility Aura [DNT]"] = {
424109,
},
["Lune éternelle"] = {
424113,
},
["Cancel Location Marker Visibility Aura [DNT]"] = {
424114,
},
["[DNT] Rooted"] = {
424116,
424121,
},
["Pas d’adversaire restant"] = {
424117,
},
["Nexus Point - BLUE ARROW and HEXAGON Marker [DNT]"] = {
424119,
},
["Invocation d’un zombie de lumière"] = {
424122,
425021,
},
["Souvenir d’Ursoc"] = {
424123,
424125,
424273,
424475,
},
["Voie du chasseur des marées"] = {
424142,
},
["WoW Remix: Mists of Pandaria"] = {
424143,
},
["Annonces de Fyrakka"] = {
424150,
},
["Voie des horreurs antiques"] = {
424153,
},
["Trance d’émeraude"] = {
424155,
424402,
},
["Souvenir de L’ghorek"] = {
424157,
424158,
424231,
},
["Voie du seigneur du Cauchemar"] = {
424163,
},
["Trajet en chariot de mine terrestre"] = {
424166,
424383,
},
["Voie du Fléau du cœur"] = {
424167,
},
["NOODLING NOT FINAL - Summon Artifact Bunny 1 [DNT]"] = {
424171,
},
["NOODLING NOT FINAL - Maintain Artifact Bunny 1 [DNT]"] = {
424172,
},
["Éruption tempétueuse"] = {
424174,
},
["Impact ancien"] = {
424176,
},
["Voie du tombeau doré"] = {
424187,
},
["Restraining Ancient - Right Hand [DNT]"] = {
424188,
1286051,
},
["Voie du temps détourné"] = {
424197,
},
["NOODLING NOT FINAL - Summon Artifact Bunny 2 [DNT]"] = {
424200,
},
["NOODLING NOT FINAL - Maintain Artifact Bunny 2 [DNT]"] = {
424204,
},
["NOODLING NOT FINAL - Summon Monster Bunny 1 [DNT]"] = {
424206,
},
["NOODLING NOT FINAL - Maintain Monster Bunny 1 [DNT]"] = {
424207,
},
["Inciter les flammes"] = {
424212,
424223,
426446,
426448,
426451,
426456,
426482,
1228004,
},
["Bénédiction de L’ghorek"] = {
424215,
424216,
},
["Rage incinérante"] = {
424218,
424221,
424222,
},
["Appliquer le jus de fruit"] = {
424219,
},
["Barrière d’ombreflamme"] = {
424224,
424226,
},
["Pincée de magie de Rêve : cerf du Rêve"] = {
424228,
},
["Mauvaise image"] = {
424229,
},
["Bonne image"] = {
424230,
},
["Explosion cautérisée"] = {
424233,
424255,
},
["Ensemble : fardeaux temporels (B)"] = {
424247,
},
["Lier la clé mythique au donjon Trône des marées"] = {
424249,
},
["[DNT] Trigger Despawn - Cultist and Self"] = {
424257,
},
["Renforcement par le Vide"] = {
424259,
1257582,
},
["Shadowflame Corpse Fire [DNT]"] = {
424262,
},
["Restraining Ancient - Left Hand [DNT]"] = {
424263,
1286049,
},
["Restraining Ancient - Chest Back [DNT]"] = {
424264,
1286047,
},
["Restraining Ancient - Chest Front [DNT]"] = {
424265,
1286048,
},
["Restraining Ancient - Breath [DNT]"] = {
424266,
1286046,
},
["Restraining Ancient - Mammoth [DNT]"] = {
424267,
1286045,
},
["[DEBUG] Noxious Blossoms"] = {
424268,
},
["Pincée de magie de Rêve : ours runique"] = {
424272,
},
["Pincée de magie de Rêve : fougeserre"] = {
424274,
},
["Pincée de magie de Rêve : sabre de rêve"] = {
424275,
},
["Pincée de magie de Rêve : serre de rêve"] = {
424276,
},
["PvP Rune Feather Visual (New)"] = {
424279,
},
["Sauvetage de serre de rêve"] = {
424281,
},
["[DNT] Summon Sabertooth"] = {
424282,
},
["Passive"] = {
424283,
},
["Rage incandescente"] = {
424285,
},
["[DNT] Ballista Handles"] = {
424286,
},
["Prévoyance"] = {
424293,
},
["Pousser la baliste"] = {
424294,
},
["[DNT] Push the Ballista - +1 Stack"] = {
424295,
},
["[DNT] Push the Ballista - -1 Stack"] = {
424296,
},
["Manteau chaud d’Henri"] = {
424297,
424316,
},
["[DNT] Eject Player"] = {
424298,
},
["[DNT] Plant Poems - Set 1 - Random"] = {
424300,
},
["[DNT] Client Scene: Dracthyr Reconciliations Capper"] = {
424304,
},
["[DNT] Opening"] = {
424305,
427979,
427982,
},
["[DNT] Ancient Freed"] = {
424306,
},
["Despawn Cleanup [DNT]"] = {
424311,
426907,
},
["Friendly Fire Protection Aura [DNT]"] = {
424312,
},
["Ombreflamme affamée"] = {
424320,
424324,
},
["Flamme explosive"] = {
424322,
426770,
426773,
426779,
469604,
},
["Tisse destin"] = {
424325,
443374,
443568,
1219422,
1240695,
},
["Throw Wax [DNT]"] = {
424330,
},
["Artillerie arcanique"] = {
424331,
424624,
},
["Consecrating Light [DNT]"] = {
424332,
},
["Chariot de mine rouillé"] = {
424333,
424335,
},
["Batterie arcanique"] = {
424334,
1218253,
1218256,
},
["Kill Credit for Elderbranch [DNT]"] = {
424337,
},
["Sac de friandises pour serres"] = {
424341,
},
["Kill Credit for Cloudsong [DNT]"] = {
424349,
},
["[DNT] Freeze Thomas Guardian"] = {
424351,
},
["Barrage de feu effroyable"] = {
424352,
424355,
424366,
426106,
426108,
},
["[DNT] Clear Warden Aura"] = {
424356,
},
["Tourbillon des arcanes"] = {
424359,
},
["[DNT] Spawn Area Trigger"] = {
424360,
441639,
456069,
},
["Kill Credit for Shadebough [DNT]"] = {
424365,
},
["La vengeance de la tempête"] = {
424371,
442345,
442355,
442456,
460190,
460194,
463423,
},
["BattleRoar>Cower [DNT]"] = {
424374,
},
["Sparring Aura: BattleRoar [DNT]"] = {
424375,
},
["Flux givrant"] = {
424379,
424384,
},
["Jaillissement de cire"] = {
424387,
424389,
424393,
424422,
},
["Shadebough Knockback [DNT]"] = {
424390,
},
["Flammes errantes"] = {
424391,
424396,
424398,
424415,
424416,
424418,
430285,
430286,
430287,
},
["[DNT] Conifera's Fishing Pole"] = {
424404,
},
["Griffe de mande-épines"] = {
424406,
425177,
},
["Commande déliée(Autre, Lent)"] = {
424409,
},
["Commande déliée(Autre, Moyen)"] = {
424412,
},
["Commande déliée(Autre, Rapide)"] = {
424413,
},
["Commande déliée(Attraper)"] = {
424417,
},
["Déflagracendre"] = {
424420,
},
["[DND] Proc Kill response from followers"] = {
424427,
},
["[DNT]Aura for Vyranoth Phasing"] = {
424434,
},
["[DNT]Cancel aura for Vyranoth Phasing"] = {
424435,
},
["[DNT] Aura"] = {
424441,
463190,
463755,
},
["Artéfact explosif"] = {
424444,
433283,
433681,
435478,
},
["[DNT]Suzska Fly to Buri Event Spell"] = {
424452,
},
["Renforcement du voile noir"] = {
424454,
},
["Tempête de braises"] = {
424460,
424462,
424463,
424466,
424467,
454744,
},
["Réservoir des marées"] = {
424461,
424464,
},
["Bufflecorne"] = {
424465,
426751,
426752,
426753,
},
["Embuscade d’admirateur"] = {
424471,
424478,
424483,
},
["[DNT] Q03 Disconnect Protection - Horseman Returns"] = {
424473,
},
["Sabre de rêve du soir ombragé"] = {
424474,
},
["Sabre de rêve de la nuit hiémale"] = {
424476,
},
["Sabre de rêve du soleil couchant"] = {
424479,
},
["Sabre de rêve de l’éclosion matinale"] = {
424482,
},
["Anu’relos, Guide de la Flamme"] = {
424484,
},
["<DNT> Power Essence"] = {
424488,
424831,
},
["Éviscération de l’ombre"] = {
424491,
431297,
},
["Poudre d’ombre"] = {
424492,
431298,
},
["Kill Credit for Air Defense Pylon 1 [DNT]"] = {
424500,
},
["Kill Credit for Air Defense Pylon 2 [DNT]"] = {
424501,
},
["Kill Credit for Air Defense Pylon 3 [DNT]"] = {
424502,
},
["[DNT] Whirlpool"] = {
424503,
},
["Schisme"] = {
424509,
},
["Paladin Retribution 10.2 Class Set 2pc"] = {
424513,
},
["[DNT] Water Trail"] = {
424514,
},
["[DNT] Disconnect Test - Conversation"] = {
424515,
},
["Bassin de ponte"] = {
424522,
424523,
1258343,
1258384,
1258393,
1258396,
},
["Éveil de l’émissaire"] = {
424524,
},
["Bufflacien frénétique"] = {
424528,
424585,
},
["Cargaison de hochenblume"] = {
424529,
},
["Empêcher la charge statique"] = {
424531,
},
["Bête lunaire vicieuse"] = {
424534,
424535,
},
["Cargaison d’herbes inhabituelles"] = {
424538,
},
["Drake du gladiateur draconique"] = {
424539,
},
["Tenue de soirée de capitaine des cieux"] = {
424542,
},
["[DNT] Disconnect Test - Clones"] = {
424543,
},
["Tenue de bal masqué de capitaine des cieux"] = {
424544,
},
["Dépose des bols vides"] = {
424547,
},
["Dream Bolt - Impact [DNT]"] = {
424549,
},
["Propulsion putride"] = {
424551,
424560,
},
["Propulsion puante"] = {
424552,
424555,
},
["Méditation de canalisation de feu"] = {
424559,
},
["Gland explosif"] = {
424565,
425245,
},
["Lancer un gland"] = {
424566,
425246,
},
["Panier de glands explosifs"] = {
424568,
425247,
},
["Paladin Retribution 10.2 Class Set 4pc"] = {
424572,
},
["Braise répressive"] = {
424579,
},
["Croissance enflammée"] = {
424581,
424712,
426207,
427339,
},
["Braise persistante"] = {
424582,
},
["[DNT] Toy Racing Cleanup"] = {
424583,
},
["Fouet frénétique"] = {
424584,
1258391,
},
["Lune mineure"] = {
424588,
},
["Sanction courroucée"] = {
424590,
},
["[DNT] Root 2 Seconds"] = {
424593,
},
["Grâce de la forêt"] = {
424599,
},
["Bakar hérissé à fourrure brune"] = {
424601,
},
["[DNT] Wall"] = {
424604,
},
["Taïvan"] = {
424607,
457317,
},
["[PH] White-Furred Bakar"] = {
424608,
},
["[PH] Yellow-Furred Spiky Bakar"] = {
424610,
},
["[PH] YellowBlack-Furred Bakar"] = {
424611,
},
["Connecter le dispositif"] = {
424620,
424623,
},
["Ataanya Welding [DNT]"] = {
424633,
},
["[PH] Torch Area Trigger"] = {
424639,
},
["Spawn Spell - Artifact Bunny 2 [DNT]"] = {
424651,
427199,
},
["[DNT]Akritai Kagan Power Bar Color"] = {
424652,
},
["[DNT]Akritai Kagan Energy"] = {
424653,
},
["[DNT]Amira Devrim Energy"] = {
424656,
},
["[DNT]Tarkan Dogu Energy"] = {
424657,
},
["[DNT]Elina Eser Energy"] = {
424658,
},
["[DNT]Amira Devrim Power Bar Color"] = {
424659,
},
["[DNT]Tarkan Dogu Power Bar Color"] = {
424660,
},
["[DNT]Elina Eser Power Bar Color"] = {
424661,
},
["[DNT] Racing Flourish"] = {
424667,
},
["Braves du seigneur Andestrasz"] = {
424668,
},
["Vedette du seigneur Andestrasz"] = {
424669,
},
["[DNT] Tracing Flourish"] = {
424670,
},
["Bulle éclatée"] = {
424673,
},
["Embullement"] = {
424675,
430912,
1306837,
1307022,
},
["Débordement farouche"] = {
424687,
424822,
424835,
},
["Fongiculture"] = {
424688,
424692,
},
["Examiner le fruit"] = {
424691,
424693,
},
["Cargaison de sérévite"] = {
424694,
},
["Cargaison de draconium"] = {
424695,
},
["Apaisement de l’esprit"] = {
424702,
},
["Coups cruels"] = {
424704,
424710,
},
["Appel de serre de rêve"] = {
424705,
424707,
},
["Marque de D’ore"] = {
424717,
},
["[DNT] 10.2.0 Mount Unlock - Druidic Totem - Remove Corrupting Flames"] = {
424722,
},
["Apparition de Skardyn"] = {
424723,
424725,
424758,
424866,
448154,
},
["Allumage de bougie"] = {
424724,
424755,
424756,
424767,
424770,
424775,
424777,
424779,
424781,
424783,
},
["Breuvage de Fyrakka"] = {
424727,
},
["Taille-racines étourdi"] = {
424729,
},
["Extraire le jus du fruit"] = {
424730,
},
["Brasero auchenaï"] = {
424731,
424733,
},
["Cargaison de cuir"] = {
424736,
},
["Corruption chaotique"] = {
424737,
424739,
424766,
461976,
462418,
},
["Spores infectieuses"] = {
424738,
424741,
424750,
440185,
440187,
},
["[DNT] Summon Daughter BACKUP"] = {
424740,
},
["Capitaine du champ de bataille"] = {
424742,
},
["Candles Lit [DNT]"] = {
424745,
424747,
},
["Large Candle 1 [DNT]"] = {
424751,
},
["Medium Candle 1 [DNT]"] = {
424753,
},
["Small Candle 1 [DNT]"] = {
424754,
},
["Pouce vert"] = {
424757,
},
["Riddle A Correct [DNT]"] = {
424763,
},
["Riddle A Wrong [DNT]"] = {
424764,
},
["Large Candle 2 [DNT]"] = {
424768,
},
["Large Candle 3 [DNT]"] = {
424769,
},
["Sanctuaire de la lueur des bougies"] = {
424772,
},
["Medium Candle 2 [DNT]"] = {
424774,
},
["Medium Candle 3 [DNT]"] = {
424776,
},
["Medium Candle 4 [DNT]"] = {
424778,
},
["Small Candle 2 [DNT]"] = {
424780,
},
["Small Candle 3 [DNT]"] = {
424782,
},
["Grant Kill Credit: Riddle (any) [DNT]"] = {
424784,
},
["Fixer à la cible"] = {
424786,
1252094,
},
["Appel de Pince-bec"] = {
424789,
424790,
},
["Prune épineuse"] = {
424792,
424802,
424813,
},
["Brasier lunaire"] = {
424793,
424808,
424819,
425796,
},
["Rayon de réfraction"] = {
424795,
424805,
448207,
452738,
464888,
},
["Biche roussie"] = {
424796,
},
["Vulnérabilité chaotique"] = {
424797,
},
["Ballonnement éruptif"] = {
424798,
},
["Ballonnement instable"] = {
424801,
},
["Fiery Metamorphosis - PUBLIC - do not display auras [DNT]"] = {
424806,
},
["Cargaison de tissu"] = {
424810,
},
["Porter la cire"] = {
424814,
},
["Collision à grande vitesse"] = {
424815,
424817,
424818,
424821,
},
["Jet de cire"] = {
424816,
450330,
},
["Feu éteint"] = {
424820,
428516,
},
["Cargaison de nourritures"] = {
424823,
},
["Plumes incandescentes"] = {
424825,
},
["Plume incandescente"] = {
424826,
424827,
424828,
424829,
},
["Souvenirs lancinants"] = {
424833,
},
["Spawn Bosses [DNT]"] = {
424834,
},
["Cosmetic Aura: Dragons 1 [DNT]"] = {
424839,
},
["Commandant du champ de bataille"] = {
424840,
},
["Attache de bobine de lien"] = {
424845,
424917,
},
["Mange-rêve"] = {
424846,
},
["Visions de l’Au-delà"] = {
424847,
426515,
427403,
},
["Rêves les plus fous"] = {
424848,
425243,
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
["Majesté colossale"] = {
424852,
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
["Ravitaillement entassé à la hâte"] = {
424858,
424859,
424860,
424873,
424874,
424875,
424880,
424894,
},
["Riddle B Correct [DNT]"] = {
424861,
},
["Riddle B Wrong [DNT]"] = {
424862,
},
["Minor Finds - Monster Transformation Controller [DNT]"] = {
424865,
},
["Minor Finds - Rock Transformation Controller [DNT]"] = {
424867,
},
["Riddle C Correct [DNT]"] = {
424868,
},
["[DNT] AI Cast Cover"] = {
424869,
424878,
424928,
425761,
},
["Riddle C Wrong [DNT]"] = {
424870,
},
["Légumes aériens du Rêve"] = {
424871,
},
["Cargaison de khaz’gorite"] = {
424876,
},
["Escargot aux trois épices"] = {
424877,
},
["Fracasse-terre"] = {
424879,
448218,
448220,
},
["Cargaison de peau"] = {
424881,
},
["Cart Ride Dummy Aura [DNT]"] = {
424882,
428805,
428806,
428807,
428815,
},
["Lance de lierre"] = {
424890,
424891,
424897,
424944,
424950,
424954,
},
["Spawn Spell - Monster Bunny 1 [DNT]"] = {
424898,
427032,
427205,
},
["Cargaison de dorades nageoire-des-îles"] = {
424899,
},
["Spawn Spell - Monster Bunny 2 [DNT]"] = {
424900,
427034,
427207,
},
["Bobine de lien stricte"] = {
424902,
},
["Pointe instable"] = {
424903,
424908,
424909,
448195,
452161,
},
["Ils ont tous les pouces verts"] = {
424911,
},
["Être aimé"] = {
424912,
1236669,
},
["Spawn Spell - Rock Bunny [DNT]"] = {
424914,
427036,
427213,
},
["Riddle D Correct [DNT]"] = {
424915,
},
["Bombe d’ombreflamme"] = {
424920,
424960,
425300,
425313,
425316,
430034,
},
["Riddle E Correct [DNT]"] = {
424922,
},
["Riddle F Correct [DNT]"] = {
424923,
},
["Riddle G Correct [DNT]"] = {
424926,
},
["Bon bol de soupe"] = {
424927,
},
["Riddle H Correct [DNT]"] = {
424929,
},
["Cosmetic Aura: FISH [DNT]"] = {
424938,
},
["Lâcher de fruits"] = {
424942,
424943,
},
["Ride Taxi [DNT]"] = {
424952,
426358,
438989,
457039,
457082,
460642,
461247,
},
["Dragon de choc"] = {
424955,
},
["Bougie enchantée"] = {
424956,
438363,
},
["Réalité écrasée"] = {
424958,
425113,
451843,
451868,
},
["Esprit épineux"] = {
424965,
},
["Vents de la non-sagesse"] = {
424974,
},
["Tactique du Rêve"] = {
424975,
},
["Protection de Mérithra"] = {
424985,
},
["Halo de flammes"] = {
424986,
},
["Rien"] = {
424987,
},
["[DNT]Mellek Energy"] = {
424995,
},
["[DNT]Mellek Power Bar Color"] = {
424996,
},
["Fin de recherche de graine onirique"] = {
425000,
},
["Clair de lune"] = {
425004,
425006,
},
["[DNT]Summon Light Zombie Ping"] = {
425019,
},
["Songefeuille réparée"] = {
425023,
425024,
},
["Accès de rage furieux"] = {
425025,
},
["Frénésie d’immolation"] = {
425033,
425034,
},
["Recherche d’alliés ou alliées"] = {
425036,
},
["Explosion en cascade"] = {
425038,
425039,
426147,
426154,
},
["Salve de moisissure"] = {
425040,
448276,
},
["faerie knock up [DNT]"] = {
425041,
},
["Vague de spores"] = {
425042,
},
["Répit de Velen"] = {
425046,
425049,
1240363,
},
["Gravité sombre"] = {
425048,
425052,
426160,
},
["Fana des berceuses"] = {
425051,
},
["[DNT] Join the Fight!"] = {
425053,
425058,
},
["[DNT] Plant Jokes - Set 2 - Random"] = {
425056,
},
["[DNT] Plant Poems - Set 2 - Random"] = {
425057,
},
["[DNT] Dummy Hit"] = {
425059,
},
["Heurtoir chargé d’ombre"] = {
425062,
},
["[DNT] 10.2.0 Mount Unlock - All Stages - 120 Hours"] = {
425064,
},
["Création de cire"] = {
425076,
425331,
428231,
443864,
443869,
},
["Cire"] = {
425084,
},
["Cosmetic Aura: TREE  [DNT]"] = {
425086,
},
["Sur le dos de Q’onzu"] = {
425087,
},
["Résidu d’ombreflamme"] = {
425093,
425368,
},
["Grant Kill Credit: Skip Riddles [DNT]"] = {
425097,
},
["[DNT] Send Event for Vyranoth to Fly"] = {
425104,
425105,
},
["Oiseaux de bon augure"] = {
425109,
},
["Rage ursine"] = {
425114,
},
["Bougie de moi !"] = {
425116,
438654,
},
["Barrage de graines"] = {
425117,
425118,
},
["Apparition de cire"] = {
425123,
443872,
},
["Transform into sprite [DNT]"] = {
425125,
},
["Plume féerique de Q’onzu"] = {
425126,
},
["Récupération récente"] = {
425128,
},
["Image de la copie"] = {
425129,
},
["Cosmetic - Q'onzu Disappear [DNT]"] = {
425130,
},
["Flamme fraternelle"] = {
425132,
425134,
425144,
},
["Retour d’élément résolu"] = {
425135,
},
["Test WS Replacement"] = {
425150,
},
["Rugissement galvanisant"] = {
425152,
},
["Marque cruelle"] = {
425154,
425180,
},
["Marque rayonnante"] = {
425156,
},
["Maintain Summons [DNT]"] = {
425157,
463219,
},
["Dummy Ping - Done [DNT]"] = {
425159,
},
["Trigger Spell, Controller [DNT]"] = {
425160,
},
["Sky Battle Time [DNT]"] = {
425161,
},
["Dummy Aura, validates client scene [DNT]"] = {
425162,
},
["Ping to cancel summoned dragon mount [DNT]"] = {
425164,
},
["Grant Kill Credit: Q'onzu Rumor [DNT]"] = {
425167,
},
["Abandon Spell - Cancel Aura [DNT]"] = {
425174,
434631,
436283,
436572,
1219042,
1220397,
},
["Téléportation personnelle"] = {
425175,
},
["[DNT ]Moonkin Jump Cancel All"] = {
425192,
},
["Le métier à tisser superbe"] = {
425196,
},
["Velen Guardian [DNT]"] = {
425199,
425201,
},
["Hatuun Guardian [DNT]"] = {
425202,
425203,
},
["Destroy First Crystal [DNT]"] = {
425208,
},
["Marquage de l’emplacement"] = {
425220,
},
["Destroy Crystal [DNT]"] = {
425221,
425286,
425287,
425320,
425322,
},
["Cover [DNT]"] = {
425222,
425223,
1229006,
1229009,
1229010,
1229011,
1229012,
1251422,
1295931,
},
["Stabilité éveillée"] = {
425240,
425244,
425248,
426924,
426927,
426928,
},
["Feu instable"] = {
425241,
},
["Portail vers le Rêve d’émeraude"] = {
425242,
},
["Floraison du Rêve"] = {
425249,
425468,
425469,
425470,
425596,
425793,
425962,
425963,
425964,
426161,
426334,
},
["Somnichouette"] = {
425250,
},
["Contrat : Gardiens du Rêve"] = {
425263,
425305,
425306,
425308,
},
["Fel Effects [DNT]"] = {
425278,
},
["Posture hache et couteau"] = {
425282,
},
["Posture hache et épée"] = {
425283,
},
["Création de bougie"] = {
425288,
425289,
},
["Rêves calcinés"] = {
425298,
425299,
},
["Champixplosion"] = {
425315,
425318,
425319,
},
["Affaiblissement de bougie"] = {
425324,
425328,
428230,
443870,
},
["Drake fantasque épanoui"] = {
425338,
},
["[DNT] Dream Surge Diminishing Returns Reset"] = {
425342,
},
["Flamme de Fyr’alath"] = {
425345,
428960,
428961,
429014,
430442,
431300,
431301,
431302,
},
["Racines d’Amirdrassil"] = {
425346,
432427,
432428,
},
["Bonbombe !"] = {
425347,
},
["Équipe de Rêve"] = {
425360,
425361,
425362,
425389,
},
["Feu de cautérisation"] = {
425363,
},
["Apparition de tréant"] = {
425369,
},
["[DNT] Sleepy Sheep Kill Credit"] = {
425371,
},
["Traquenard pyroclastique"] = {
425374,
425376,
},
["[DNT] Make player eligible for superbloom"] = {
425375,
},
["[DNT] Rambleshire Conversation Starter"] = {
425377,
},
["[DNT] Overheated"] = {
425378,
427558,
},
["Impulsion flamboyante"] = {
425381,
425384,
},
["[DNT] Give players stuff for Seed Planting"] = {
425383,
},
["[DNT] Rambleshire Training Aura"] = {
425387,
},
["Cœur du brasier"] = {
425388,
425390,
},
["Explosions de flammes"] = {
425392,
425395,
425396,
430040,
},
["Souffle extincteur"] = {
425394,
425459,
},
["Télécommande d’O.D.I.E."] = {
425399,
428367,
430206,
430227,
},
["Épines du Rêve"] = {
425402,
425407,
},
["Guardian Despawn Ping [DNT]"] = {
425404,
425405,
},
["Esprit gardien de loup"] = {
425406,
425408,
},
["[DNT] Channel to De-Energize Object"] = {
425409,
},
["[DNT] Teleport to superbloom"] = {
425411,
},
["Glissedrake du gladiateur verdoyant"] = {
425416,
},
["Enduit de résine"] = {
425420,
},
["Esprit gardien de panthère"] = {
425426,
425427,
},
["Esprit gardien ailé"] = {
425432,
425434,
},
["Vrilles torrides"] = {
425437,
},
["[DNT] Abominable Crush Target Visual"] = {
425439,
},
["Épines ardentes"] = {
425441,
425448,
426203,
426206,
426209,
},
["Sergent Garnouille"] = {
425454,
},
["Tempête de pétales"] = {
425455,
425456,
425457,
1259716,
},
["Dans le besoin"] = {
425471,
},
["Bénédiction du Rêve"] = {
425478,
425479,
426309,
429709,
},
["Sombres braises"] = {
425484,
426375,
},
["Cosmétique – fantomatique"] = {
425486,
431487,
1263251,
},
["Parfum fort"] = {
425488,
},
["[DNT] Reveal Yourself!"] = {
425490,
},
["[DNT] Go away!"] = {
425491,
},
["Gueule infernale"] = {
425492,
425494,
429672,
},
["Forme de canard"] = {
425493,
},
["Agressivité acculée"] = {
425495,
425496,
},
["Graine à croissance rapide"] = {
425503,
},
["[DNT] Rambleshire Training Aura 2"] = {
425505,
},
["Braises sectionnées"] = {
425509,
},
["Idle Ping [DNT]"] = {
425511,
},
["Explosion de rêve"] = {
425516,
},
["Délivrance de la Lumière"] = {
425518,
431562,
433674,
433732,
},
["[DNT] Spawn a Smelly"] = {
425523,
},
["Tempête de feu tourbillonnante"] = {
425527,
425530,
429707,
},
["Fatigue du Rêve"] = {
425531,
},
["Message urgent de Melsysra"] = {
425532,
},
["Morsure fervente"] = {
425534,
},
["[DNT] Clean-up"] = {
425535,
},
["Taupes frénétiques"] = {
425536,
},
["Répit du vent"] = {
425537,
425663,
},
["Survol rapide"] = {
425539,
},
["Explosion de rêve lourde"] = {
425540,
},
["Maintain Aura: Melsysra [DNT]"] = {
425542,
},
["[DNT] Recently Smelled"] = {
425543,
},
["La Flamme sacrée"] = {
425544,
},
["Protective Ward [DNT]"] = {
425545,
},
["En action"] = {
425546,
1265393,
},
["[DNT] Spawn first clue"] = {
425558,
},
["[DNT] Spawn second clue"] = {
425559,
},
["[DNT] Spawn third clue"] = {
425560,
},
["Vilain mordillement"] = {
425561,
427929,
},
["[DNT] Ultimate Solve Warning"] = {
425566,
},
["Mur de haine"] = {
425571,
},
["Collecte de cire"] = {
425577,
},
["Présence nourricière"] = {
425579,
425707,
425849,
425850,
425851,
},
["[DNT] Summon Ice Patch"] = {
425583,
},
["Insigne des Gardiens du Rêve"] = {
425586,
425587,
425588,
425590,
429240,
},
["Explosion nocturne"] = {
425594,
},
["[DNT] Cosmetic - Runebear Wear Glasses"] = {
425599,
},
["Left Beam [DNT]"] = {
425605,
},
["Flamme amplificatrice"] = {
425606,
425610,
},
["Cosmetic Aura: STINK [DNT]"] = {
425608,
},
["Cosmetic Aura: STINK 2 [DNT]"] = {
425613,
},
["[DNT] Sansok Greeting - Welcome"] = {
425620,
},
["[DNT] Sansok Greeting - Can you help?"] = {
425622,
},
["[DNT] Sansok Greeting - Thank you"] = {
425623,
},
["[DNT] Summon Spriggan"] = {
425625,
428328,
},
["Axe Corpse"] = {
425632,
},
["Sword Corpse"] = {
425633,
},
["Knife Corpse"] = {
425634,
},
["[DNT] First Clue Found"] = {
425635,
},
["[DNT] Second Clue Found"] = {
425636,
},
["[DNT] Third Clue Found"] = {
425637,
},
["[DNT] Their Moss Our Gain Kill Credit"] = {
425640,
},
["Bonbombes envoyées !"] = {
425641,
},
["[DNT] Get Bombs"] = {
425642,
},
["Racines funestes"] = {
425648,
425659,
425660,
},
["Toxine de boguelin"] = {
425650,
425658,
},
["Plume tombée"] = {
425655,
425656,
425657,
427652,
429592,
429908,
},
["PvP Rune Stealth Visual (New)"] = {
425661,
},
["PvP Rune Cooldown Visual (New)"] = {
425662,
},
["Projectile de Fouet d’ombreflamme"] = {
425664,
},
["Totem prêt !"] = {
425665,
},
["Remove Corpse"] = {
425666,
},
["Invocation de totem de Roska"] = {
425667,
},
["Right Beam [DNT]"] = {
425670,
},
["Runes [DNT]"] = {
425675,
},
["Invocation d’ombregriffe insaisissable"] = {
425678,
},
["Invocation d’ombregriffe bec-de-fer insaisissable"] = {
425679,
},
["Invocation de serre de rêve insaisissable"] = {
425680,
},
["Invocation de hoursute insaisissable"] = {
425682,
},
["Invocation de hoursute cuir-de-ronces insaisissable"] = {
425683,
},
["Invocation de sabre de rêve insaisissable"] = {
425684,
},
["Invocation de cerf de la cerf de la clairière insaisissable"] = {
425687,
},
["Invocation de sabre de rêve croc-de-Lune insaisissable"] = {
425688,
},
["Invocation de cerf de la clairière sabot-agile insaisissable"] = {
425689,
},
["Berceau de la nature"] = {
425693,
},
["[DNT] Look Normal"] = {
425696,
},
["Fondu au Rêve"] = {
425699,
},
["Repère d’évènement"] = {
425700,
465907,
465911,
465912,
465913,
465914,
465915,
465916,
465918,
465919,
465920,
465921,
465922,
465923,
465924,
465925,
465926,
465927,
465928,
465929,
465930,
465931,
465932,
465933,
465934,
465935,
465936,
465937,
},
["Fouet d’ombreflamme"] = {
425701,
},
["Folie montante"] = {
425709,
},
["Décomposition cendrée"] = {
425719,
425721,
},
["Spawn Crystals [DNT]"] = {
425731,
},
["Grosse fatigue"] = {
425739,
},
["Exsangue"] = {
425748,
1300791,
1300792,
1300793,
1300795,
1300806,
1301035,
1301397,
1313778,
1313783,
1313789,
1315736,
1315737,
},
["Perdu dans le noir"] = {
425751,
},
["Fruit du dragon confit iridescent"] = {
425763,
},
["Cancel Rider Cast [DNT]"] = {
425766,
},
["[DNT] Mass Cancel WAT"] = {
425767,
},
["De-Energize Object Clone Ping [DNT]"] = {
425768,
},
["Don de Camouflage dans l’ombre"] = {
425769,
425775,
},
["Sagesse âgée"] = {
425770,
},
["Pousser Second souffle vers la barre d’actions"] = {
425783,
},
["[DNT] Caerheart 02 Phasing"] = {
425784,
},
["[DNT] Caerheart 02 Phasing Undo"] = {
425785,
},
["Collision Warning Trigger"] = {
425786,
},
["Souvenir flou"] = {
425788,
},
["Invocation de peau-d’épine en fleurs insaisissable"] = {
425792,
},
["Voile de protecteur ou protectrice"] = {
425795,
},
["Invocation de gardien de clairière verdoyante insaisissable"] = {
425799,
},
["Brasier engloutissant"] = {
425800,
425822,
},
["[DNT] Caerheart 04 Phasing"] = {
425802,
},
["[DNT] Caerheart 04 Phasing Undo"] = {
425803,
},
["[DNT] Received Tracing Instructions"] = {
425811,
},
["[DNT] Received Racing Instructions"] = {
425812,
},
["Bouteille de lumière"] = {
425813,
},
["Summon Dark Entity [DNT]"] = {
425814,
},
["Pollen flamboyant"] = {
425816,
},
["Sève enflammée"] = {
425819,
425820,
},
["Brûlure de pollen"] = {
425821,
},
["Approche des ténèbres"] = {
425825,
449667,
451026,
451032,
453859,
},
["Frappes furieuses"] = {
425830,
},
["Base transbouée"] = {
425837,
},
["Essence incandescente"] = {
425838,
426327,
430170,
},
["[DND] Summon Magical Monument"] = {
425839,
},
["Promenade en bateau - Fondu au noir"] = {
425840,
425981,
},
["[DND] Magical Murloc Monument"] = {
425843,
},
["Bourbimorphose"] = {
425846,
},
["Souffle du Rêve"] = {
425847,
},
["Wave Phase [DNT]"] = {
425852,
},
["Spawn Wave 1 [DNT]"] = {
425855,
},
["Graine onirique dodue"] = {
425871,
},
["Festin dans l’obscurité"] = {
425875,
},
["Flag Account Tracking Quest"] = {
425878,
},
["Brasier chercheur"] = {
425880,
425884,
425885,
426010,
426018,
426067,
426074,
426144,
426146,
428892,
430327,
},
["Croissance incendiaire"] = {
425888,
425889,
425890,
428636,
430020,
},
["Rune de Vantus : Racine-Noueuse"] = {
425896,
425905,
425917,
425925,
425934,
425943,
},
["Rune de Vantus : Igira la Cruelle"] = {
425897,
425906,
425918,
425926,
425935,
425944,
},
["Rune de Vantus : Volcoross"] = {
425898,
425907,
425919,
425927,
425936,
425945,
},
["Rune de Vantus : Conseil des rêves"] = {
425899,
425908,
425920,
425928,
425937,
425946,
},
["Rune de Vantus : Larodar"] = {
425900,
425909,
425921,
425929,
},
["Rune de Vantus : Tindral Vifsage"] = {
425901,
425912,
425923,
425932,
425941,
425948,
},
["Rune de Vantus : Fumeron"] = {
425902,
425911,
425931,
425940,
425950,
425951,
},
["Rune de Vantus : Fyrakka le Flamboyant"] = {
425903,
425913,
425924,
425933,
425942,
425949,
},
["Rune de Vantus : Nymue"] = {
425904,
425910,
425922,
425930,
},
["Rune de Vantus : Amirdrassil, l’Espoir du Rêve"] = {
425914,
425915,
425916,
425954,
},
["Rune de Vantus : Larodar, gardien de la flamme"] = {
425938,
425947,
},
["Rune de Vantus : Nymue, la trame du cercle"] = {
425939,
},
["[DNT] Reverse cast ring visual"] = {
425952,
},
["Jeune secouru"] = {
425953,
428261,
},
["Glissedrake méandrique : menton poilu"] = {
425958,
},
["Drake de l’Aile-du-Néant cavernicole : mâchoire hérissée"] = {
425959,
},
["Drake de l’Aile-du-Néant cavernicole : tentacules de menton"] = {
425961,
},
["Livre d’amélioration"] = {
425968,
},
["[DNT] I'm on a Bird"] = {
425976,
429421,
},
["[DNT] Ping Bird"] = {
425979,
},
["Pennon de légende verdoyant"] = {
425994,
},
["Renforcement des éphémères résonnantes"] = {
425996,
},
["Pacifique léthargique"] = {
426001,
},
["Cleansed Dream Spirit"] = {
426009,
},
["Rupture vitale"] = {
426017,
426032,
426056,
429174,
},
["Temps des courses : Invitation d’Ysera"] = {
426026,
},
["Temps des courses : Fuite fumante"] = {
426027,
},
["Temps des courses : Slalom smaragdin"] = {
426028,
},
["Temps des courses : Rivage retors"] = {
426029,
},
["Temps des courses : Corridor de la canopée"] = {
426030,
},
["Temps des courses : Émoi d’émeraude"] = {
426031,
},
["Rêverie"] = {
426037,
},
["[DNT] VS Mode Start"] = {
426041,
},
["[DNT] VS Mode Client Scene Aura"] = {
426046,
},
["Validation Aura [DNT]"] = {
426050,
440074,
465043,
1226626,
1231187,
},
["Kill Credit Send [DNT]"] = {
426051,
428132,
428133,
428134,
428135,
429156,
},
["Kill Credit Send Offering Choice [DNT]"] = {
426052,
},
["[DNT] Combat Threat Reset"] = {
426054,
426055,
},
["Changement de personnalité"] = {
426057,
},
["Velen Beam [DNT]"] = {
426058,
},
["Hatuun Beam [DNT]"] = {
426059,
},
["Bluélou"] = {
426060,
},
["Arôme toxique"] = {
426071,
},
["Sir Waxbeard/Mole Copy Damage Aura [DNT]"] = {
426073,
},
["Marque de la somnichouette léthargique"] = {
426075,
},
["Aiding the Accord - Superbloom - Quest Complete [DNT]"] = {
426077,
},
["Aiding the Accord - Emerald Bounty - Quest Complete [DNT]"] = {
426078,
},
["Salve de toxine"] = {
426079,
},
["[DNT] VS Mode Vehicle Interact"] = {
426081,
},
["[DNT] VS Mode Vehicle Controller Aura"] = {
426089,
},
["[DNT] Sleepy Sheep Renaming"] = {
426095,
},
["[DNT] VS Mode Vehicle Target Channel"] = {
426099,
},
["(DNT) Cargo - Crystal"] = {
426105,
},
["[DNT] Force Face Camera Creature"] = {
426112,
},
["Retour de lame"] = {
426113,
},
["Lame pervertie"] = {
426114,
426253,
427430,
},
["[DNT] Sleepy Sheep Charged"] = {
426118,
},
["[DNT] Ping Ducks"] = {
426120,
436279,
},
["Téléportation : Aube de l’Infini"] = {
426121,
},
["Lier la clé mythique au donjon Aube de l’Infini : Repos de Galakrond"] = {
426122,
},
["Lier la clé mythique au donjon Aube de l’Infini : cime de Murozond"] = {
426123,
},
["[DNT] Weapon Visual Cosmetic Aura"] = {
426124,
},
["Lumière sombre"] = {
426127,
426152,
},
["Téléportation : Trône des marées"] = {
426132,
426464,
},
["Druid of the Flame - Flamethrower"] = {
426134,
},
["Scarabée issu du Rêve"] = {
426137,
},
["[DNT] Rambleshire Basilisk Sleep"] = {
426138,
},
["[DNT] Cone Attack"] = {
426141,
},
["[DNT] Periodic Attack Aura Cone"] = {
426142,
},
["Esprit paranoïaque"] = {
426145,
},
["Sabot-du-Rêve"] = {
426148,
},
["[DNT] Face Dest Top Down"] = {
426151,
},
["Lierre"] = {
426156,
},
["Souvenirre"] = {
426168,
},
["Créer un brin de plume de somnichouette"] = {
426169,
},
["Test Target Cover Spell"] = {
426170,
},
["Créer une marque de la somnichouette léthargique"] = {
426172,
},
["[DNT ]Play Conversation"] = {
426177,
},
["Dérober des plumes avec précaution"] = {
426183,
},
["Siaiste"] = {
426187,
},
["Rompillette"] = {
426193,
},
["Statue Shrine Visual"] = {
426204,
},
["Résurrection récente"] = {
426208,
465627,
},
["Flux de vie"] = {
426211,
},
["Wolf Treasure Stalker [DNT]"] = {
426216,
},
["[DNT] Abort"] = {
426220,
},
["Velen Stone [DNT]"] = {
426222,
},
["Hatuun Stone [DNT]"] = {
426224,
},
["Romuul Stone [DNT]"] = {
426226,
},
["Ataanya Stone [DNT]"] = {
426227,
},
["Arzaal Stone [DNT]"] = {
426228,
},
["Boros Stone [DNT]"] = {
426229,
},
["Nobundo Stone [DNT]"] = {
426230,
},
["Ishanah Stone [DNT]"] = {
426231,
},
["Naielle Stone [DNT]"] = {
426234,
},
["Akama Stone [DNT]"] = {
426238,
},
["Coalescence flamboyante"] = {
426242,
426249,
426256,
431314,
431315,
},
["[DNT] Beckon Trigger"] = {
426248,
},
["Stone Credit [DNT]"] = {
426255,
},
["Pyrotorgnole"] = {
426259,
426260,
440627,
},
["Flamme perpétuelle"] = {
426261,
426265,
440625,
},
["Rêverie ardente de Larodar"] = {
426262,
},
["Chi Ji, la Grue rouge"] = {
426268,
437072,
437108,
},
["Barrière de ronces"] = {
426269,
426297,
426382,
},
["Récemment arrachée"] = {
426272,
},
["Marées de Kul Tiras"] = {
426274,
},
["Clé à une main"] = {
426275,
426277,
426278,
426619,
440490,
443781,
448026,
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
["Folie des grandeurs de Fumeron"] = {
426288,
},
["Rage flamboyante"] = {
426289,
426306,
},
["Attache enflammée"] = {
426295,
},
["Flaming Tether [DNT]"] = {
426296,
},
["Strong-arm [DNT]"] = {
426299,
426300,
426635,
},
["Rising Flames [DNT]"] = {
426304,
},
["Infection du Vide"] = {
426308,
426314,
},
["Quintessence onirique"] = {
426312,
},
["Kal’andu"] = {
426319,
},
["Ronces revitalisantes"] = {
426321,
},
["Ronces revigorantes"] = {
426322,
},
["Plumes amicales"] = {
426328,
},
["Casque de rêve épanouissant"] = {
426332,
426386,
},
["Party Visible [DNT]"] = {
426333,
},
["Marque de criniombre"] = {
426335,
},
["Extinction !"] = {
426337,
426342,
},
["Cruel cauchemar d’Igira"] = {
426339,
},
["[DNT] Gossip Ping"] = {
426340,
},
["Fantaisie volatile de Tindral"] = {
426341,
},
["Pique-trotte"] = {
426343,
},
["Explosion contenue"] = {
426344,
},
["Salve de cristal"] = {
426345,
449069,
449070,
},
["Poisse"] = {
426352,
1315378,
},
["Marque de sabre de rêve œil-de-lynx"] = {
426354,
},
["Poussiérite"] = {
426355,
},
["Somnolet"] = {
426357,
},
["Torche de caverne d’Attica"] = {
426360,
443037,
},
["TEST - Fast AI Cooldown Rate Totem"] = {
426363,
},
["Froides ténèbres"] = {
426365,
},
["[dnt] spawn visuals"] = {
426367,
},
["Enchaînement flamme-noire"] = {
426368,
426369,
426370,
426371,
426373,
426374,
426392,
},
["Chaussettes festives"] = {
426377,
426379,
},
["Flacon de parfum abandonné"] = {
426380,
},
["Examiner la caisse suspecte"] = {
426381,
},
["[DNT] Toxic Visual"] = {
426383,
},
["Racines protectrices"] = {
426385,
},
["Roncépine brûlante"] = {
426387,
427160,
},
["Rêve endormi"] = {
426388,
426603,
},
["Pollen corrosif"] = {
426390,
},
["Rêve épanouissant"] = {
426391,
426409,
426411,
426412,
},
["Torchsnarl Target [DNT]"] = {
426395,
426396,
},
["Métamorphose ardente"] = {
426398,
429143,
},
["Explosion d’épines"] = {
426405,
},
["Salve de pierres"] = {
426407,
426408,
426417,
},
["Téléportation : la Flore éternelle"] = {
426410,
},
["[DNT]Empowered Feather Visual"] = {
426413,
432367,
},
["Sootsnout Target [DNT]"] = {
426418,
426419,
},
["Projection dans le Rêve"] = {
426425,
426430,
427282,
427284,
429712,
429722,
},
["Marque de sabre de rêve sempervirent"] = {
426426,
},
["Portail onirique"] = {
426427,
426428,
426529,
426530,
428959,
429343,
429849,
430411,
430412,
},
["Habitant ou habitante de la Flamme"] = {
426431,
426486,
},
["Sur des ailes de feu"] = {
426432,
426480,
426481,
},
["Attache verdoyante"] = {
426434,
426468,
426474,
426552,
426554,
},
["[DNT] Rambleshire Durzan Interaction"] = {
426435,
},
["Kobold Lt Réduction de dégâts de Lt"] = {
426436,
},
["Cosmetic - Fire (with Sound) - Small"] = {
426437,
},
["Dissipation de masse améliorée"] = {
426438,
},
["Marque du serre de rêve sable"] = {
426439,
},
["[DNT] Conversation Trigger"] = {
426440,
428396,
428640,
428754,
428755,
428756,
1227057,
},
["Récupération d’explosion d’épines"] = {
426450,
},
["Marque de la matriarche serre de rêve"] = {
426455,
},
["Marque de serre de rêve prospère"] = {
426457,
},
["Écaille de moustanche prismatique"] = {
426459,
},
["Marque du hoursute verdoyant"] = {
426460,
},
["Échantillon de fourrure d’hoursute amalgamée de pollen"] = {
426462,
},
["Marque de l’ombregriffe de glaise"] = {
426465,
},
["Q'onzu Cave Name Override [DNT]"] = {
426471,
},
["Marque de l’ombregriffe neigeuse"] = {
426473,
},
["Marque du cerf onirique luxuriant"] = {
426475,
},
["Marque du cerf onirique aurique"] = {
426476,
427956,
},
["Marque de cerf onirique incandescent"] = {
426477,
},
["Plume de la somnichouette flamboyante"] = {
426478,
},
["Marque de l’ours runique en hibernation"] = {
426483,
},
["Rune surchargée"] = {
426484,
},
["Griffe bénie par la Lune"] = {
426485,
},
["[DNT] Tracking Quest: Draenei Heritage"] = {
426497,
},
["[DNT] Send Local Event"] = {
426499,
430757,
},
["Racines noueuses"] = {
426500,
426513,
426514,
463433,
},
["[DNT] Tracking Quest: Troll Heritage"] = {
426505,
},
["DNT - Valdrakken Accord - Rank 26 - Netherdrake and Whimsydrake Armor Fixup"] = {
426509,
},
["DNT - Loamm Niffen - Rank 19 - Netherdrake and Whimsydrake Helm Fixup"] = {
426510,
},
["[DNT] Beckon Ping"] = {
426518,
},
["Test de fée de feu"] = {
426528,
},
["Conversation enflammée"] = {
426531,
426533,
426538,
429067,
429083,
429496,
},
["Apparition de flagellant"] = {
426532,
},
["Tourment brûlant"] = {
426535,
},
["Sabron"] = {
426539,
},
["Elmer"] = {
426540,
},
["[DNT] Show Gossip Ping"] = {
426542,
},
["Épicéa"] = {
426544,
},
["Genévrier"] = {
426545,
},
["Teleport to Q'onzu [DNT]"] = {
426546,
},
["Ronces incendiaires"] = {
426548,
426616,
426617,
},
["[DNT] Music Aura"] = {
426550,
},
["Flamme annihilatrice"] = {
426553,
426564,
},
["Panneaux d’avertissement"] = {
426555,
},
["Échantillon gratuit !"] = {
426556,
},
["Hydromel Brassecendre"] = {
426557,
426558,
426562,
434695,
},
["Gift>Cheer [DNT]"] = {
426559,
},
["Conversation Aura: Talk/Question/Gift [DNT]"] = {
426560,
},
["Lien éphémère"] = {
426563,
},
["EN FEU !"] = {
426565,
},
["Chancrenature"] = {
426568,
},
["Douleur de Lukou"] = {
426572,
},
["Trouver une attache"] = {
426573,
},
["Remède de bouture"] = {
426575,
},
["Charge de la fournaise"] = {
426578,
},
["Explosion envenimeuse"] = {
426581,
},
["Secret étourdissant"] = {
426588,
},
["Bile gloutonne"] = {
426590,
},
["Sombreruse"] = {
426594,
},
["Techniques des ombres"] = {
426595,
},
["[DNT] Heart Fireworks"] = {
426610,
},
["[DNT]Fire Beam Area Trigger Check"] = {
426615,
},
["Assaut glissant"] = {
426618,
428291,
},
["Hologemme de rechange"] = {
426620,
426621,
426622,
},
["Gratitude de bouture"] = {
426624,
426631,
},
["Méthode forte"] = {
426628,
426632,
},
["[DNT] Face Dest Client Cast Spell Aura"] = {
426634,
},
["Virée romantique"] = {
426636,
},
["Virée palpitante"] = {
426637,
},
["Virée relaxante"] = {
426638,
},
["Bouture de tréant fumante"] = {
426642,
427177,
},
["Barrage d’acide"] = {
426645,
426727,
432393,
432394,
},
["[DNT] Flower Kill Credit"] = {
426646,
},
["Pip est votre meilleur ami"] = {
426647,
},
["Bâton chantant de la grue"] = {
426648,
},
["Virée dans les Grisonnes"] = {
426654,
},
["Dépose"] = {
426657,
},
["Feu follet serviable"] = {
426658,
},
["Mâchoires rasoirs"] = {
426659,
426660,
},
["[DNT] Flower Cleanup"] = {
426661,
},
["[DNT] Flower Random Encounters"] = {
426665,
},
["Champignons sauvages"] = {
426669,
429680,
},
["[DNT] Summon Norana Morninglight"] = {
426671,
},
["Urctos est votre meilleur ami"] = {
426672,
},
["Mâchoires électriques"] = {
426673,
426675,
426681,
448002,
},
["Aerwynn est votre meilleure amie"] = {
426676,
},
["Éclair flammebougie"] = {
426677,
},
["Poste à chouette"] = {
426679,
},
["Écorce d’Amirdrassil"] = {
426680,
},
["Kobold Lt Ping [DNT]"] = {
426682,
},
["Éclair volatil"] = {
426684,
426685,
},
["Éclaboussures volatiles"] = {
426689,
},
["[DNT] Bee Flower"] = {
426704,
},
["[DNT] Lasher Flower"] = {
426705,
},
["[DNT] Critter Flower"] = {
426706,
},
["Créature curieuse"] = {
426709,
427314,
},
["Ce n’était pas une fleur !"] = {
426711,
},
["Effondrement des ténèbres"] = {
426712,
426713,
426714,
426715,
426717,
426719,
426720,
426721,
426722,
426723,
426724,
445996,
446008,
},
["Destruction envahissante"] = {
426725,
},
["Naz'jar Spiritmender Cosmetics"] = {
426728,
},
["Emblème de gardien du Rêve"] = {
426729,
427623,
428818,
428836,
428839,
428890,
428980,
428982,
},
["Flamme corruptrice"] = {
426733,
427429,
},
["Brise-carapace"] = {
426741,
},
["[DNT] Fiery Ancient Achievement Stalker - Spawn Cosmetics"] = {
426744,
},
["[DNT] Fiery Ancient Achievement Stalker - Area Trigger"] = {
426749,
},
["[DNT] Fiery Ancient Achievement Stalker - On Fire Aura"] = {
426750,
},
["[DNT] Despawn Sprucecrown and Clarelle"] = {
426755,
},
["Assistance pour le donjon"] = {
426756,
},
["Appareil photo emprunté"] = {
426767,
426769,
},
["Prendre une photo"] = {
426772,
1256054,
1283401,
},
["Naz'jar Tempest Witch Cosmetics"] = {
426774,
},
["Décomposition de l’ombre"] = {
426787,
426793,
451101,
451102,
},
["Explosion vide"] = {
426796,
426797,
426808,
426835,
},
["Pot détruit"] = {
426799,
426856,
426857,
},
["10.2 Raid - Dream - Critter - Firelands Moth - JZM"] = {
426807,
},
["Spores réplicantes"] = {
426809,
},
["Don d’Urctos"] = {
426810,
432329,
},
["Corruption d’ombreflamme"] = {
426815,
},
["Fleur inoffensive"] = {
426817,
},
["PH.Melee spell"] = {
426818,
},
["Idole de serpent torsadé"] = {
426827,
426840,
427056,
427057,
427058,
},
["Portée"] = {
426828,
426829,
426830,
},
["Faux de Sainte-Chute"] = {
426838,
426839,
429417,
429419,
432470,
},
["Fusion à froid"] = {
426845,
426846,
426849,
},
["Sas"] = {
426853,
460685,
462053,
1246744,
},
["Volée de nature"] = {
426854,
428995,
},
["Chair fumante"] = {
426858,
},
["Virée en Nagrand"] = {
426859,
},
["Void earth elemental Cosmetic"] = {
426862,
},
["Dissolution d’épandeur de flammes"] = {
426864,
426867,
426868,
426870,
},
["Super ruée"] = {
426875,
426876,
},
["Greenstone Stalactite (DNT)"] = {
426877,
},
["Porte-cire"] = {
426879,
426885,
},
["Conversion ombreuse"] = {
426880,
},
["[DNT] Gift Delivery"] = {
426881,
},
["Sacoche scintillante d’écus oniriques de drake"] = {
426882,
},
["Bam !"] = {
426883,
432135,
456823,
1233209,
1236781,
},
["Virée en Féralas"] = {
426886,
},
["Dévoration de lumière"] = {
426887,
},
["Porte une bougie"] = {
426892,
426896,
},
["Meurtre"] = {
426895,
},
["Tient une épée"] = {
426899,
},
["[DNT] Clone Despawn"] = {
426903,
427614,
445253,
1237034,
1245147,
1266352,
},
["[DNT] Durzan Stun"] = {
426904,
},
["[DNT] Durzan Fed"] = {
426909,
},
["Harmonisation récente avec"] = {
426910,
},
["Tient une lettre"] = {
426915,
},
["Tient des fleurs"] = {
426918,
443809,
},
["Air instable"] = {
426921,
},
["Tient un Livre des faveurs"] = {
426922,
},
["Miettes de poisson"] = {
426934,
428109,
},
["[DNT] Summon Nae'dra"] = {
426935,
},
["Pogne chatoyante d’écus oniriques de wyrm"] = {
426937,
},
["Bouquet smaragdin d’écus oniriques d’Aspect"] = {
426939,
},
["Tas de cire"] = {
426941,
},
["Obscurité grandissante"] = {
426943,
},
["Soulevé de poisson"] = {
426948,
},
["Keep Battlefield Active [DNT]"] = {
426949,
},
["Tunnel secret intérieur"] = {
426954,
},
["Serre de rêve printanier"] = {
426955,
},
["Transform: Invisible Stalker + ImmunePC/NPC"] = {
426957,
},
["Dissolution de pierres mémorielles"] = {
426959,
426960,
431426,
},
["Invocation de granule du Rêve"] = {
426961,
},
["Sacoche d’écus oniriques de drake"] = {
426966,
},
["Whisper"] = {
426970,
426971,
},
["Perturbation spatiale"] = {
426974,
426982,
},
["Cendrechute"] = {
426986,
426989,
1281525,
1281526,
},
["Braises flamboyantes"] = {
426991,
},
["Porte un tonneau de vin"] = {
427003,
},
["[DNT] Sword Trigger"] = {
427004,
},
["Conduit un chiot"] = {
427006,
},
["[DNT] Cosmetic - Intermission FX"] = {
427008,
427019,
},
["[DNT] Puppy Trigger"] = {
427009,
},
["Déflagration de l’ombre"] = {
427011,
427014,
427015,
427017,
447949,
447950,
461476,
},
["[DNT] Rum Trigger"] = {
427013,
},
["Ordre de Pip"] = {
427016,
},
["[DNT] Polymorph Bomb Blocker"] = {
427018,
},
["Barrière du Rêve"] = {
427021,
},
["Spawn Spell - Artifact Bunny 2[DNT]"] = {
427029,
},
["Frénésie d’essaim"] = {
427035,
},
["[DNT] Despawn Puppy"] = {
427039,
},
["Serre de rêve ocre"] = {
427041,
},
["Serre de rêve douceneige"] = {
427043,
},
["Totem de vent de Roska"] = {
427046,
427048,
},
["Yvelyn"] = {
427050,
427051,
427827,
427839,
427845,
},
["Opportuniste"] = {
427054,
427055,
436462,
444774,
456120,
},
["[DNT] Ping Current Target"] = {
427060,
},
["Ankh de réincarnation"] = {
427064,
427071,
443858,
443988,
},
["Étreinte de Fyr’alath"] = {
427075,
},
["[DNT]Dream Ephemera Infusion Kill Credit"] = {
427077,
},
["Quartz crépitant"] = {
427079,
},
["[DNT]Player Lost Dream Infusion"] = {
427083,
},
["[DNT] Fungarian Mind Rot"] = {
427085,
427094,
427095,
},
["(DNT) Knockback!"] = {
427092,
},
["Snorri"] = {
427104,
},
["Blue Bandana [DNT]"] = {
427105,
},
["Red Bandana [DNT]"] = {
427107,
},
["Purple Bandana [DNT]"] = {
427108,
},
["Cargaisons de gemmes rares"] = {
427109,
},
["Lieur de rêve, Métier à tisser du Grand cycle"] = {
427110,
},
["Cargaisons de diamants"] = {
427111,
},
["Toile de rêves"] = {
427113,
427209,
427212,
427796,
},
["Orange Bandana [DNT]"] = {
427115,
},
["[DNT] Nymue Energy Controller"] = {
427122,
},
["Xena, le moustanche fantaisiste"] = {
427125,
427126,
},
["Ensemble : vêtements d’extérieur élégants du dragon vert"] = {
427129,
},
["Essence de poisson abyssal"] = {
427130,
},
["Essence de poisson-lune"] = {
427134,
},
["Pêche harmonisée"] = {
427145,
},
["[DNT] Sitting and Fishing"] = {
427146,
},
["Renforcement radieux"] = {
427147,
427148,
},
["Renforcement effroyable"] = {
427153,
427154,
},
["Les Ténèbres"] = {
427155,
427156,
473435,
},
["Appel de ténébreux"] = {
427157,
427158,
},
["Changeforme : dent de sabre"] = {
427159,
},
["Recombinateur d’essence"] = {
427161,
427206,
},
["Changeforme : ohuna"] = {
427162,
},
["Canalisation lumineuse"] = {
427167,
1243706,
1243714,
1243718,
1243724,
1243735,
1252131,
1252160,
},
["Changeforme : mordeuse"] = {
427169,
},
["L1 Credit [DNT]"] = {
427171,
},
["Expérience sauvage"] = {
427174,
},
["Crystal Beams [DNT]"] = {
427178,
},
["Peur de l’obscurité"] = {
427180,
},
["Imprégnation de mojo dans le rush’kah"] = {
427181,
},
["Thunder Clap Visual Mod"] = {
427183,
},
["Pierre d’alchimiste algarie"] = {
427185,
432421,
},
["Puissance renforcée"] = {
427187,
427192,
},
["Éruption enroulée"] = {
427197,
427201,
427204,
429184,
},
["[DNT] Charging Up That Hill Ending"] = {
427198,
},
["Régler l’énergie sur 50 %"] = {
427210,
},
["Flammes d’éviscération"] = {
427211,
},
["Décoctions neutralisées"] = {
427214,
},
["Entraves du Rêve"] = {
427215,
},
["Délugène"] = {
427222,
},
["Volée d’éclairs cendrés"] = {
427223,
427225,
},
["Serr"] = {
427224,
},
["Broutétoiles"] = {
427226,
},
["Totem de terre de Roska"] = {
427228,
427229,
},
["[DNT] Seeking Inferno"] = {
427233,
},
["Cosmetic - Run, 500%"] = {
427236,
},
["10.2 Dream Wardens Alt Rep Buff Quick Change [DNT]"] = {
427237,
427240,
},
["Remplacement de mort par noyade (puis Gel)"] = {
427239,
},
["[DNT] Intermission Teleport"] = {
427243,
427244,
},
["Poing fongique"] = {
427245,
},
["[DNT] Platform Portal Visual"] = {
427246,
},
["Contenu du chariot de nourriture"] = {
427248,
430343,
},
["Commune Visual [DNT]"] = {
427249,
},
["[DNT] Durzan Go Away"] = {
427250,
},
["[DNT] Despawn Self"] = {
427251,
1223937,
},
["[DNT] Failure Teleport"] = {
427253,
},
["Rebond !"] = {
427254,
427255,
},
["[DNT] Intermission Precast Periodic"] = {
427261,
},
["[DNT] Lightning Aura"] = {
427264,
},
["Taille-rêve cruel"] = {
427265,
},
["Protection du serpent d'émeraude"] = {
427266,
},
["Collier ouroboréal"] = {
427267,
},
["Protection du serpent de rubis"] = {
427268,
},
["Rage de Raszageth"] = {
427270,
},
["Flamme jumelle"] = {
427271,
427276,
1265979,
1265980,
1265991,
},
["[DNT] Durzan Guardian"] = {
427281,
},
["Braise dimensionnelle"] = {
427285,
460805,
},
["Lit de feuilles improvisé"] = {
427288,
},
["Mitzy"] = {
427289,
},
["[DNT] Durzan Guardian Aura"] = {
427291,
},
["[DNT] Spellvis for Garden Shears"] = {
427295,
},
["Afflux de flammes"] = {
427297,
427298,
427311,
427544,
427547,
},
["[DNT] Platform Area Trigger Creation"] = {
427301,
434637,
434638,
},
["Vision de spriggan"] = {
427303,
},
["[DNT] Conversation Visible"] = {
427320,
},
["Bombardement chargé"] = {
427323,
427325,
427331,
427332,
432595,
432605,
},
["Appuis naturels"] = {
427324,
},
["Chasseur gloubelin"] = {
427326,
},
["Spirit Return [DNT]"] = {
427340,
430941,
},
["Rêve projeté"] = {
427349,
427358,
},
["Ignorer"] = {
427355,
436736,
442611,
465239,
},
["Traversée de sphère magmatique"] = {
427371,
},
["Prendre la pose"] = {
427375,
},
["Cicatrices sombres"] = {
427378,
460135,
},
["Orbe sombre renforcé"] = {
427379,
450857,
},
["[DNT] Spellvis for Drakonid Brush 01"] = {
427380,
},
["Champignon des grands espaces"] = {
427381,
},
["Ensemble : ornements de zélote écarlate"] = {
427383,
},
["Morose"] = {
427385,
},
["Côtés"] = {
427387,
},
["[DNT] Spellvis for Drakonid Cup"] = {
427388,
},
["[DNT] Spellvis for Drakonid Jar 01"] = {
427389,
},
["[DNT] Spellvis for Drakonid Bowl 01"] = {
427390,
},
["[DNT] Spellvis for Drafting Compass 01"] = {
427391,
},
["[DNT] Spellvis for Drakonid Fork"] = {
427392,
},
["[DNT] Spellvis for Drakonid Goblet 01"] = {
427393,
},
["Spawn Spell - Repeatable - Artifact Bunny 1[DNT]"] = {
427394,
427481,
427501,
},
["Spawn Spell - Repeatable - Artifact Bunny 2 [DNT]"] = {
427395,
427502,
},
["Spawn Spell - Repeatable - Monster Bunny 2 [DNT]"] = {
427398,
427488,
427504,
},
["Spawn Spell - Repeatable - Monster Bunny 1 [DNT]"] = {
427399,
427486,
},
["Spawn Spell - Repeatable - Rock Bunny [DNT]"] = {
427400,
427489,
427505,
},
["[DNT] Sunny Skies"] = {
427401,
},
["Écrasement crépitant"] = {
427402,
},
["[DNT] Respect"] = {
427405,
},
["[DNT] Fight Aura"] = {
427408,
},
["[DNT] Vernon Kill Credit"] = {
427409,
},
["[DNT] Has Sword"] = {
427410,
},
["Fusion des ombres"] = {
427411,
427442,
},
["[DNT] Flower Gift Kill Credit"] = {
427412,
},
["Fervante opposition"] = {
427413,
},
["Vortextincteur"] = {
427415,
427416,
428997,
429000,
},
["[DNT] Dump Gifts"] = {
427418,
},
["Bourse d’écus oniriques de Dragonnet"] = {
427431,
},
["Onguent rafraîchissant adaptatif"] = {
427434,
},
["Mantelume écarlate"] = {
427435,
},
["Memory Credit [DNT]"] = {
427436,
},
["Major Finds - Artifact Transformation Controller [DNT]"] = {
427438,
},
["Spawn Spell - Repeatable - Unique Find Bunny [DNT]"] = {
427440,
427499,
428184,
},
["Major Finds - Kill Credit Controller [DNT]"] = {
427443,
},
["Soutien de la Lumière"] = {
427445,
},
["Limon figé"] = {
427451,
427452,
427674,
},
["Limon éveillé"] = {
427456,
429344,
},
["Gelée visqueuse"] = {
427458,
},
["Floraison toxique"] = {
427459,
427460,
},
["Emblème de gardien ou gardienne du Rêve"] = {
427475,
},
["Pogne d’écus oniriques de wyrm"] = {
427476,
},
["Barrière des arcanes"] = {
427479,
427480,
},
["Spawn Spell - Repeatable - Artifact Bunny 2[DNT]"] = {
427485,
},
["[DNT] Fury"] = {
427492,
},
["[DNT] Making Flower Crown"] = {
427493,
},
["Fureur torrentielle"] = {
427498,
427500,
},
["Spawn Spell - Repeatable -  Monster Bunny 1 [DNT]"] = {
427503,
},
["Fureur terrestre"] = {
427508,
427509,
},
["Charge néfaste"] = {
427510,
427511,
427512,
428477,
428478,
},
["Décharge néfaste"] = {
427513,
428459,
444919,
444953,
444956,
1244455,
1269169,
},
["[DNT] Conversation Debug"] = {
427520,
},
["Amour propre"] = {
427521,
},
["[DNT] Challenge to Duel"] = {
427523,
430121,
},
["[DNT] Matley Kill Credit"] = {
427524,
},
["[DNT] Choice: Challenge"] = {
427532,
},
["[DNT] Choice: Treats"] = {
427533,
},
["[DNT] Choice: Rest"] = {
427534,
},
["[DNT] Spellvis for Duck Carving 01"] = {
427537,
},
["[DNT] Spellvis for Magnifying Glass 01"] = {
427540,
},
["Mammythe"] = {
427546,
},
["Ombre des Loas"] = {
427548,
},
["Imaginaile"] = {
427549,
},
["[DNT] Check Self Care Credit"] = {
427550,
},
["[DNT]Area Aura"] = {
427551,
},
["Atterrissage lourd"] = {
427554,
1313317,
1313319,
},
["[DNT] Sparkles"] = {
427561,
430983,
},
["Fissure bouillonnante"] = {
427563,
427565,
427672,
},
["Virée au bord du lac"] = {
427568,
},
["Aura Periodic Talk>Laugh (STRINGID target) [DNT]"] = {
427570,
448288,
},
["Épreuve rituelle des Loas"] = {
427573,
},
["Ritual Done [DNT]"] = {
427575,
},
["Coup costaud"] = {
427580,
427581,
},
["[DNT] Training Dummy Credit Aura"] = {
427582,
},
["Rage inébranlable"] = {
427585,
427590,
427591,
},
["Éruption de gravats"] = {
427588,
427589,
427593,
427594,
427595,
},
["Sceau de furie de la Lumière"] = {
427596,
427597,
},
["WAShovelLoop Channel"] = {
427598,
},
["Mount Mana Ray [DNT]"] = {
427600,
},
["Rassemblement de l’équipe de Rêve"] = {
427604,
427605,
427606,
427607,
},
["Faction Override [DNT]"] = {
427608,
},
["Fiole remplie"] = {
427610,
427615,
427617,
427618,
427619,
427620,
},
["Totem de feu de Roska"] = {
427611,
427613,
428523,
428525,
428541,
},
["Barrage énergisé"] = {
427616,
429987,
},
["[DNT] Flower Crown"] = {
427624,
},
["Taxi Follower [DNT]"] = {
427636,
},
["Démonstration de gorille"] = {
427638,
427666,
},
["Druide ou druidesse de la Flamme"] = {
427655,
},
["Choc primordial"] = {
427656,
427657,
427658,
427659,
427660,
},
["Onde de choc putrescente"] = {
427668,
},
["[DNT] Durzan Stun Aura"] = {
427673,
},
["[DNT] Relaxation Zone"] = {
427675,
},
["Alara’shinu"] = {
427676,
},
["[DNT] Cancel Relax"] = {
427677,
},
["Détente"] = {
427679,
1298312,
},
["[DNT] Relax Kill Credit"] = {
427680,
428423,
},
["Déflagration flamboyante"] = {
427681,
},
["P’tit Irion"] = {
427682,
},
["Règne tyrannique"] = {
427684,
427687,
1276748,
},
["Superbloom: Flag Fruit Quests [DNT]"] = {
427685,
},
["[DNT] Generate Steamy Romance Novel"] = {
427689,
},
["Bombardement de cailloux"] = {
427690,
427692,
},
["[DNT] Generate Lore Book"] = {
427691,
},
["[DNT] Portal Aura"] = {
427695,
},
["Spawn Spell - Tutorial - Artifact Bunny 1[DNT]"] = {
427698,
},
["[DNT] Thunderstorm"] = {
427699,
},
["J’ai attrapé le bouquet !"] = {
427701,
},
["Spawn Spell - Tutorial - Monster Bunny [DNT]"] = {
427704,
},
["Health Drain (DNT)"] = {
427705,
1217575,
},
["Courants fatals"] = {
427708,
427709,
},
["Loaned Dragonriding Mount [DNT]"] = {
427716,
428350,
428352,
428353,
428354,
428355,
428365,
428440,
},
["[DNT] Aggro Spriggans"] = {
427720,
},
["Spawn Spell - Tutorial - Rock Bunny [DNT]"] = {
427723,
},
["Salatrance"] = {
427724,
},
["Start Convo [DNT]"] = {
427730,
428560,
428701,
436862,
436917,
436920,
},
["Souvenir pillé"] = {
427731,
},
["Fel Visual [DNT]"] = {
427734,
1253165,
},
["Distance Tracker [DNT]"] = {
427749,
435344,
435426,
435427,
438612,
1215177,
},
["Déferlement de l’hiver"] = {
427759,
427760,
427761,
427762,
427763,
},
["Geysers"] = {
427771,
},
["Un feu intérieur"] = {
427775,
427918,
1224451,
},
["Danse de déviation"] = {
427776,
427901,
},
["Raie de mana cherche-cœur"] = {
427777,
},
["[DNT] Heart Visuals"] = {
427778,
428645,
},
["D’yeux que pour vous"] = {
427779,
},
["Invocation d’un modulateur de simulateur romantique"] = {
427782,
},
["Shooting Fire [DNT]"] = {
427784,
},
["Shoot Fire at Air Target [DNT]"] = {
427786,
},
["[DNT] Casting Rebirth"] = {
427787,
},
["[DNT] Donate 1"] = {
427788,
},
["[DNT] Donate 2"] = {
427789,
},
["[DNT] Donate 3"] = {
427790,
},
["[DNT] Donate 4"] = {
427791,
},
["Coriace"] = {
427794,
},
["Fureur du Rêve"] = {
427795,
},
["Foie de sanglier très rare en parfait état"] = {
427797,
427801,
},
["Moruud"] = {
427798,
},
["[DNT] Ringing Bell"] = {
427799,
},
["[DNT] Group Cheer"] = {
427806,
},
["[DNT] Defeated RP VO"] = {
427809,
},
["[DNT] Smolderon + Fyrakk Defeated RP Conversation"] = {
427811,
},
["Combiner les fioles"] = {
427813,
},
["[DNT] Donate 4 - Tracker"] = {
427814,
},
["[DNT] Donate 3 - Tracker"] = {
427815,
},
["[DNT] Donate 2 - Tracker"] = {
427816,
},
["[DNT] World State Script"] = {
427818,
},
["[DNT] Create Item - Generic"] = {
427819,
},
["[DNT] Visible Aura"] = {
427820,
},
["Flamme déguisée"] = {
427821,
},
["[DNT] Spellvis for Painter's Palette 01"] = {
427822,
},
["Rétribution entropique"] = {
427823,
427828,
427852,
427854,
},
["Éclat de sargerite"] = {
427824,
},
["[DNT] Smell Visual"] = {
427829,
},
["[DNT] Send O.D.I.E."] = {
427830,
},
["Crystal Ping [DNT]"] = {
427831,
427832,
427833,
427834,
427835,
},
["Renforcement de l’immunité"] = {
427836,
},
["Écroumerang"] = {
427837,
427841,
427861,
427864,
427877,
427889,
},
["[DNT] Reset Kill Count"] = {
427838,
},
["Spores réactives"] = {
427842,
},
["[DNT] Boar Liver Scenario Marker"] = {
427843,
},
["Clair de lune coalescent"] = {
427844,
},
["[DNT] Reveal Clues"] = {
427847,
},
["Heaume pillé"] = {
427849,
},
["[DNT] Technoscrying - WQ"] = {
427850,
},
["Crystal Visible [DNT]"] = {
427855,
},
["Vide débridé"] = {
427865,
427869,
},
["Vide exposé"] = {
427872,
427879,
427880,
427882,
427883,
1226709,
1228151,
},
["[DNT] Stitches Scenario Marker"] = {
427874,
},
["Crystal Credit [DNT]"] = {
427881,
},
["Raviver la forge"] = {
427894,
},
["Tempête d’éclairs cendrés"] = {
427899,
427919,
427920,
427921,
427922,
439640,
},
["[DNT] Pumpkin Scenario Marker"] = {
427923,
},
["Copies de Pip"] = {
427925,
427926,
427927,
},
["Crystal Location [DNT]"] = {
427935,
},
["Objet 1 – Appliquer/Maintenir l’aura"] = {
427936,
},
["10.2.5 AA Dowsing - Item 1 - 2. Summon"] = {
427937,
},
["Fauteurs de troubles en pagaille de Baie-de-Lune"] = {
427939,
},
["Objet 2 – Appliquer/Maintenir l’aura"] = {
427941,
},
["10.2.5 AA Dowsing - Item 2 - 2. Summon"] = {
427942,
},
["Objet 3 – Appliquer/Maintenir l’aura"] = {
427943,
},
["10.2.5 AA Dowsing - Item 3 - 2. Summon"] = {
427944,
},
["Première lueur"] = {
427946,
},
["Miasme lucide"] = {
427949,
428012,
428474,
},
["Sceau des flammes"] = {
427950,
427951,
427952,
1230657,
1230658,
},
["Current Target RP Point [DNT]"] = {
427953,
},
["[DNT] Aura - Disable Autoattack"] = {
427959,
},
["[DNT] Prototype - Attack 01"] = {
427961,
},
["Lien flamboyant"] = {
427964,
},
["Reveal Felspreaders [DNT]"] = {
427965,
},
["Enquêter avec Tordboulon"] = {
427966,
427967,
430204,
430205,
},
["Charme de Kevo ya Siti"] = {
427968,
},
["Invocation de bufflards"] = {
427972,
427973,
},
["Infusion Unlock Tracking Quest [DNT]"] = {
427978,
},
["[DNT] Hogger Scenario Marker"] = {
427981,
},
["[DNT] Prototype - Attack Generic"] = {
427990,
},
["Fusée de factionnaire"] = {
427993,
433949,
},
["Bufflards grésillants"] = {
427995,
},
["Mâchoires"] = {
427996,
},
["[DNT] Hakkar Scenario Marker"] = {
427997,
},
["[DNT] Prototype - Attack 02"] = {
427998,
},
["Entrer dans la salle de l’Éveil"] = {
428002,
459284,
},
["Scarabée en cuivre orné de joyaux"] = {
428005,
},
["Appel de Romuul"] = {
428007,
428008,
431236,
},
["Incognitro, le gangrecycle indéchiffrable"] = {
428013,
},
["Marche bufflonne"] = {
428015,
428016,
},
["Quitter la salle de l’Éveil"] = {
428017,
},
["Fil de puissance"] = {
428022,
443201,
443211,
443221,
452596,
452604,
452612,
452620,
},
["Colère du Rêve"] = {
428023,
428055,
},
["Please Clap [DNT]"] = {
428040,
},
["Generator Teleports [DNT]"] = {
428044,
},
["Marque du serre de rêve boréal"] = {
428045,
},
["Orbe de choc"] = {
428046,
428048,
},
["Champion bufflouille"] = {
428049,
},
["Marque du serre de rêve de l’aurore"] = {
428050,
},
["Scarabée royal doré"] = {
428060,
},
["Scarabée en saphir orné de joyaux"] = {
428062,
},
["Scarabée en jade orné de joyaux"] = {
428065,
},
["Rugissement bouleversant"] = {
428066,
},
["Cyclobraise forgé par la haine"] = {
428067,
},
["Cyclomort Feu-du-Vide"] = {
428068,
1231057,
},
["Apparaître / disparaître"] = {
428070,
},
["Éclairs de tempête"] = {
428071,
428078,
436162,
},
["[DNT] Dream Ephemera Reset"] = {
428073,
},
["Ensemble : fardeau de justice implacable"] = {
428081,
},
["Fusion glaciale"] = {
428082,
428083,
428084,
},
["[DNT] Southshore vs Tarren Mill Scenario Marker"] = {
428085,
},
["Charge bondissante de Murloc"] = {
428087,
428107,
},
["Heritage Troll 1st Pass Info Dump [DNT]"] = {
428091,
428093,
},
["Écu onirique de Dragonnet"] = {
428095,
},
["[DNT] Fish 1 Ridden"] = {
428098,
},
["[DNT] Guardian: Scenario Summon"] = {
428099,
},
["[DNT] Fish 2 Ridden"] = {
428104,
},
["[DNT] Fish 3 Ridden"] = {
428105,
},
["[DNT] Fish 4 Ridden"] = {
428106,
},
["Mordillement de Nae’dra"] = {
428110,
},
["Flaque d’eau"] = {
428114,
},
["Self - Reward World Text [DNT] + Cooldown"] = {
428115,
},
["Cire illimitée"] = {
428117,
},
["[DNT] Prototype - Minus Attack"] = {
428118,
},
["Ensemble : nécessaire de pisteur bat-le-désert"] = {
428119,
},
["Canon de lave"] = {
428120,
429114,
449129,
449130,
449167,
449169,
},
["Médaille d’honneur glorieuse"] = {
428121,
432165,
},
["Lentille de Faë"] = {
428124,
},
["Camouflage."] = {
428125,
},
["[DNT] Bomb Credit"] = {
428127,
},
["[DNT] Spellvis for Dragon Sign Placard 01"] = {
428129,
},
["[DNT] Prototype - Attack 03"] = {
428136,
},
["Compression spatiale"] = {
428139,
428148,
428207,
},
["[DNT] Summon Faerie Dragon"] = {
428141,
},
["[DNT]Dragon Green Cast Hand Low"] = {
428145,
},
["Collision à faible vitesse"] = {
428147,
428152,
428156,
428157,
428159,
428163,
},
["Rune d’ombrelien remuante"] = {
428153,
},
["[DNT] Test Conversation"] = {
428154,
434615,
434617,
434618,
434619,
434620,
434621,
434623,
434813,
434815,
434816,
434817,
434818,
434819,
434821,
434822,
463983,
464222,
1226078,
},
["[DNT] Prototype - Enemy Spell 01"] = {
428158,
},
["[DNT] Cinder Q'onzu Transformation"] = {
428162,
},
["[DNT] Guardian: Dagran Thaurissan II"] = {
428164,
428165,
},
["[DNT] Guardian: Magni Bronzebeard"] = {
428166,
428167,
},
["Suffoque"] = {
428168,
},
["[DNT] Scalding Mornbrew Scenario Marker"] = {
428176,
},
["Infestation croissante"] = {
428177,
},
["Affinité instable"] = {
428179,
},
["Thé brûlant"] = {
428180,
429916,
455019,
},
["Omni-tempête"] = {
428181,
428197,
428198,
428199,
},
["[DNT] Summon Spiders"] = {
428185,
},
["Jaillissement d’araignée"] = {
428186,
428187,
},
["Sables de désagrégation"] = {
428188,
428191,
436523,
436524,
1232807,
1232808,
},
["Icône de Mueh’zala"] = {
428189,
},
["Appeler Lilian"] = {
428190,
},
["Mueh'zala's Icon [Remove] [DNT]"] = {
428192,
},
["[DNT] Q'onzu Revert Transformation"] = {
428193,
},
["Rênes d’Anu’relos, Guide de la Flamme"] = {
428195,
},
["Lancer de thé brûlant"] = {
428196,
},
["Chant de ferraille"] = {
428202,
428204,
428212,
428213,
428242,
428670,
430016,
430017,
},
["Anéantissement arachnide"] = {
428203,
},
["Image de spore"] = {
428205,
428206,
},
["[DNT] Reset"] = {
428210,
460431,
461729,
463600,
1266955,
},
["[DNT] Durzan Go Away Test"] = {
428211,
},
["[DNT] Prototype - Ability 2"] = {
428214,
428250,
},
["Invocation d’orbes"] = {
428215,
428217,
428870,
428875,
},
["Lilian en filature"] = {
428216,
},
["Ensemble : armure de plaques de brise-drake"] = {
428218,
},
["Aura de brûlure d’âme"] = {
428219,
428245,
},
["[DNT] Summon Daughter Validate"] = {
428220,
},
["Ensemble : armure de plaques de garde-écaille"] = {
428222,
},
["Sanctuaire de bougie"] = {
428225,
},
["Cicatrices de souffrance"] = {
428232,
},
["Ensemble : cotte de mailles de brise-drake"] = {
428234,
},
["Ensemble : cotte de mailles de garde-écaille"] = {
428236,
},
["Grilles d’aération"] = {
428239,
428819,
428820,
429467,
443954,
445541,
462372,
471583,
471646,
},
["Ensemble : armure de brise-drake en cuir"] = {
428240,
},
["[DNT] Summon Scalding Mornbrew Keg"] = {
428244,
},
["Ensemble : armure de garde-écaille en cuir"] = {
428246,
},
["Ensemble : armure de brise-drake en tissu"] = {
428247,
},
["Ensemble : armure de garde-écaille en tissu"] = {
428248,
},
["[DNT] Hide Me"] = {
428249,
},
["[DNT] Big Relax Kill Credit"] = {
428251,
},
["[DNT] Slippery Missiles"] = {
428253,
428254,
430357,
},
["Défibrillateur d’expédition"] = {
428256,
},
["Arsenal : marteau à pointes de brise-drake"] = {
428259,
428262,
},
["Arsenal : massue de brise-drake"] = {
428260,
},
["Arsenal : couteau de brise-drake"] = {
428264,
},
["Arsenal : glaive de guerre de brise-drake"] = {
428265,
},
["Tactique vis-cieuse"] = {
428268,
429093,
429138,
442334,
},
["Arsenal : hache de brise-drake"] = {
428270,
},
["Arsenal : bouclier de brise-drake"] = {
428272,
},
["Résonance tissée"] = {
428273,
},
["Arsenal : arme d’hast de brise-drake"] = {
428274,
},
["Arsenal : estramaçon de brise-drake"] = {
428275,
},
["Arsenal : gourdin de brise-drake"] = {
428277,
},
["Fin du rendement décroissant de la plantation de graines"] = {
428280,
},
["Invocation de Skardyn"] = {
428281,
453049,
453054,
453259,
},
["Soi – Fin du rendement décroissant de la plantation de graines"] = {
428282,
},
["Tutorial - Started Q02 [DNT]"] = {
428284,
},
["Arsenal : main gauche de brise-drake"] = {
428286,
},
["Arsenal : baguette de brise-drake"] = {
428287,
},
["Accompanied by Vyranoth [dnt]"] = {
428288,
428290,
},
["Arsenal : fusil de brise-drake"] = {
428289,
},
["Optimisation de configuration"] = {
428292,
},
["Déluge de tridents"] = {
428293,
428294,
},
["[DNT] Spellvis for Djaradin - Broken Torch 01"] = {
428295,
},
["[DNT] Spellvis for Djaradin - Bloody Mug"] = {
428296,
},
["Dynamite Cosmetic [DNT]"] = {
428298,
},
["[DNT] Spellvis for Djaradin - Ancient Bolt 01"] = {
428299,
},
["[DNT] Spellvis for Djaradin - Deteriorated Banner 01"] = {
428300,
},
["Arsenal : fusil de garde-écaille"] = {
428301,
},
["Arsenal : baguette de garde-écaille"] = {
428302,
},
["[DNT] Spellvis for Djaradin - Brittle Leather 01"] = {
428303,
},
["Arsenal : main gauche de garde-écaille"] = {
428305,
},
["Arsenal : gourdin de garde-écaille"] = {
428306,
},
["[DNT] Spellvis for Djaradin - Dessicated Scroll 01"] = {
428307,
},
["Arsenal : estramaçon de garde-écaille"] = {
428308,
},
["Arroser les fleurs"] = {
428309,
},
["[DNT] Spellvis for Djaradin - Necklace 01"] = {
428310,
},
["Arsenal : arme d’hast de garde-écaille"] = {
428311,
},
["[DNT] Spellvis for Djaradin - Amulet 01"] = {
428312,
},
["Arsenal : bouclier de garde-écaille"] = {
428313,
},
["Accompanied by Vyranoth Cancel  [dnt]"] = {
428314,
},
["Arsenal : hache de garde-écaille"] = {
428315,
},
["[DNT] Spellvis for Djaradin - Trinket 01"] = {
428317,
},
["Arsenal : glaive de guerre de garde-écaille"] = {
428318,
},
["Arsenal : dague de garde-écaille"] = {
428319,
},
["[DNT] Leper Gnomes Scenario Marker"] = {
428320,
},
["Arsenal : masse de garde-écaille"] = {
428321,
},
["Arsenal : massue de garde-écaille"] = {
428322,
},
["Arsenal : épée courte de garde-écaille"] = {
428323,
},
["[DNT] Cancel Order Up"] = {
428325,
},
["[DND] Altar Spawn In Effect"] = {
428330,
},
["Invocation de Gnomes lépreux"] = {
428333,
428335,
},
["Piqûre en fusion"] = {
428338,
428339,
430044,
},
["[DNT] Scene: Play Placeholder"] = {
428340,
465231,
473863,
1213938,
1216165,
},
["Griffes en fusion"] = {
428345,
},
["Invocation d’un boss d’encre"] = {
428346,
428347,
428348,
428349,
428356,
428357,
428590,
},
["Invocation gangrenée"] = {
428351,
},
["Piétinement en fusion"] = {
428360,
},
["[DNT] Send O.D.I.E. Find Crown"] = {
428368,
},
["[DNT] Summon Scalding Mornbrew Keg - Steam 10+ Seconds (DTM)"] = {
428369,
},
["[DNT] Summon Scalding Mornbrew Keg - Steam 5+ Seconds (DTM)"] = {
428370,
},
["[DNT] Kill Credit: Departure Witnessed"] = {
428371,
},
["[DNT] Tour Credit"] = {
428372,
},
["Tempête focalisée"] = {
428374,
428375,
428376,
471424,
471425,
},
["Botté !"] = {
428378,
428386,
428418,
430631,
430632,
443826,
454564,
460648,
1214313,
1214314,
1249062,
1249063,
1250046,
1250047,
1252951,
1252977,
1253089,
},
["Bougie pillée"] = {
428379,
453791,
},
["Kill Credit to Tap List - Prophet [DNT]"] = {
428385,
},
["Cadence terrifiante"] = {
428387,
428389,
},
["Prepare to Trigger FBB [DNT]"] = {
428390,
},
["Generic - Cannot Follow Player"] = {
428391,
},
["Reconstruction malveillante"] = {
428394,
},
["Barrage séchant"] = {
428399,
428401,
428405,
428406,
428407,
},
["Noyau explosif"] = {
428400,
1251837,
1251845,
},
["Ténèbres séchantes"] = {
428404,
},
["Channel: Ancient Channel Green Magic [DNT]"] = {
428408,
},
["Invocation du trésor"] = {
428411,
428432,
430742,
433657,
433661,
452835,
452851,
452852,
462631,
462632,
465330,
469206,
469335,
1213906,
1213907,
1213908,
1213909,
1216180,
1216854,
1217086,
1217428,
1238068,
1247231,
1247232,
1247238,
1247239,
1247240,
1247241,
1247242,
1247243,
1247245,
1247246,
1247248,
1257001,
1257002,
1259133,
1259134,
1259272,
1271461,
1278145,
1278146,
1280878,
1286133,
1294167,
1294169,
1298265,
1299575,
1309593,
1309594,
1309622,
1309623,
1309809,
1314035,
1317775,
1320397,
1322662,
1322663,
1322664,
1322665,
1322666,
},
["C’est l’heure de la castagne !"] = {
428412,
},
["Pas d’eau dans le gaz"] = {
428413,
428414,
},
["Vision des Auchenaï"] = {
428417,
430922,
},
["[DNT] Research - Site 02 - Aura"] = {
428419,
},
["[DNT] Cancel Fishing"] = {
428421,
},
["[DNT] Goggles"] = {
428422,
},
["Maladaar Teleport [DNT]"] = {
428436,
},
["Rope Bindings - Akuda [DNT]"] = {
428443,
},
["[DNT] Pumpkin Ping"] = {
428445,
},
["Spawn Spell - Unique Find Bunny [DNT]"] = {
428446,
},
["Rope Bindings - Otharia [DNT]"] = {
428447,
},
["Bandage du cours du temps"] = {
428448,
},
["[DNT] Get Plagued"] = {
428449,
},
["Présence infernale"] = {
428453,
428455,
},
["Arsenal : marteaux-tempête de chevaucheur de tempête"] = {
428460,
},
["Cancel All Candles [DNT]"] = {
428467,
430876,
},
["Décimation éveillée"] = {
428471,
},
["Wind Tunnel Visual [DNT]"] = {
428475,
},
["Wind Cower Visual [DNT]"] = {
428476,
},
["Vulnérabilité lucide"] = {
428479,
},
["Exécution exaltante"] = {
428486,
428487,
428488,
},
["Humeur chaotique"] = {
428492,
428493,
},
["[DNT] Rose Buff"] = {
428494,
},
["Rose de la romance"] = {
428495,
},
["[DNT] Teleport to Scenario"] = {
428496,
433190,
465496,
},
["Crescendo flamboyant"] = {
428508,
428519,
428520,
428535,
},
["Ingredient A Visual"] = {
428509,
},
["Ingredient B Visual"] = {
428511,
},
["Ingredient C Visual"] = {
428512,
},
["Ingredient D Visual"] = {
428513,
},
["Rituel diabolique"] = {
428514,
470479,
},
["Âmes fendues"] = {
428517,
},
["Secrets du convent"] = {
428518,
},
["Art démoniaque : suzerain"] = {
428524,
},
["Explosion d’encre"] = {
428526,
},
["Shadow Aura (DNT)"] = {
428529,
},
["Crachat de boue"] = {
428530,
},
["Cleanup After Cutscene TPT [DNT]"] = {
428534,
},
["10.2.5 AA Technoscrying - Scenario - Step 6578 - Conversation - Hidden Runes Instructions"] = {
428536,
},
["10.2.5 AA Technoscrying - Scenario - Step 6195 - Conversation - Relic Analysis Instructions"] = {
428537,
},
["Vérificateur de combat"] = {
428539,
437423,
1249144,
},
["[DNT] Mythic Add Energy Controller"] = {
428543,
},
["Tréants lunaires"] = {
428544,
},
["Détecteur de tremblements"] = {
428546,
428551,
429264,
429276,
431696,
},
["Cube de ferraille"] = {
428547,
428555,
},
["[DNT] Teleport Out of Scenario Completed"] = {
428550,
},
["Cancel Fire Totem [DNT]"] = {
428552,
},
["[DNT] RP Scene"] = {
428554,
1281314,
1282065,
},
["Sigils illuminés"] = {
428557,
428595,
},
["Tiki Mask Visual"] = {
428559,
},
["Lancement de festin"] = {
428562,
},
["Suffusion de flammes"] = {
428564,
428566,
},
["Invocation : mère du chaos"] = {
428565,
},
["Invocation : suzerain"] = {
428571,
},
["Lancement de chasse"] = {
428573,
},
["Lancement de siège"] = {
428574,
},
["Lancement de quête hebdomadaire"] = {
428575,
},
["Lancement de caveaux"] = {
428576,
},
["Lancement de chercheurs"] = {
428578,
},
["Lancement de recherches olfactives"] = {
428579,
},
["Lancement de suffusion"] = {
428580,
},
["Lancement de faille temporelle"] = {
428581,
},
["Lancement de poussée onirique"] = {
428582,
},
["Lancement de superfloraison"] = {
428583,
},
["Lancement de manne d’émeraude"] = {
428584,
},
["[DNT] Green Hills Scenario Marker"] = {
428585,
},
["Fel Spreader Decal [DNT]"] = {
428586,
},
["Écho de Nihilam"] = {
428587,
},
["Bruit exaspérant"] = {
428588,
},
["Sparring Aura: Attack2H [DNT] - interruptable"] = {
428592,
},
["Attaque à deux mains>Blessure de combat – interruptible"] = {
428593,
},
["Déluge de crasse"] = {
428594,
428616,
428617,
428618,
428619,
428632,
},
["Solution de repli du lancement"] = {
428599,
449866,
},
["Flamme ascendante"] = {
428603,
},
["Forge des flammes"] = {
428605,
},
["Vivre par le glaive"] = {
428607,
428608,
},
["[DNT] Hold Camera"] = {
428614,
471546,
},
["Jaillissement d’encre"] = {
428621,
428627,
428809,
},
["Plume de la lune de fumée rouge"] = {
428622,
},
["Rayon de Croissance envahissante"] = {
428624,
},
["Stormrider Ping <DNT>"] = {
428630,
},
["[DNT] Giant Robo Rust"] = {
428635,
},
["Port de rush’kah"] = {
428638,
448177,
},
["Quitter les salles de l’Éveil"] = {
428649,
},
["Contrecoup ardent"] = {
428650,
},
["Frénésie chocolatière"] = {
428653,
},
["La lumière d’Élune"] = {
428655,
},
["Cancel All Holding Ingredient Auras [DNT]"] = {
428662,
},
["[DNT]Cosmetic Salute"] = {
428664,
},
["[DNT]Cosmetic Fireball"] = {
428666,
},
["Révélation des présages"] = {
428667,
},
["Flux de purification"] = {
428668,
428672,
428674,
428694,
429332,
431368,
},
["[DNT] Void Zone - Creature Control - Aura - Disable Autoattack"] = {
428671,
},
["[DNT]Cosmetic Flamestrike"] = {
428675,
428676,
428677,
},
["11.0 Dungeon - Kobold - Track Indicator - JZM"] = {
428678,
},
["Arsenal : lames du temple des Murmures"] = {
428681,
},
["Event if Gilneas Reclaim Q3a/b Both Accepted [DNT]"] = {
428684,
},
["Largage de flammes"] = {
428689,
},
["Bulle d’air"] = {
428690,
430239,
465541,
1306514,
1306516,
},
["Lancer de fruit de léthargie"] = {
428702,
},
["Appel de la machine"] = {
428704,
},
["[DNT]Create Mini-Boss Location"] = {
428705,
1226845,
1226846,
},
["Marteau igné"] = {
428711,
},
["Group Visible [DNT]"] = {
428712,
},
["[DNT]Kagan Dummy"] = {
428714,
},
["Objective 1 - Step 3 Event [DNT]"] = {
428719,
},
["Arène herbeuse"] = {
428725,
},
["Objective 2- Step 3 Event [DNT]"] = {
428727,
},
["Ping d’attaquant de l’arène"] = {
428729,
442634,
467623,
},
["Harmonie du Bosquet"] = {
428731,
428735,
428737,
},
["Ensemble : héritage des Draeneï"] = {
428734,
1270287,
},
["Cendre de la camaraderie"] = {
428736,
},
["Ensemble : jetons de Telhamat supplémentaires"] = {
428742,
},
["Ensemble : jetons de l’Embaari perdu supplémentaires"] = {
428744,
},
["Ensemble : endurance du temple de Telhamat"] = {
428745,
},
["Rejeton de feu"] = {
428748,
428749,
},
["[DNT] Ahh, Bees!"] = {
428752,
},
["[DNT] Druid Owl RP Ability"] = {
428757,
},
["Port [DNT]"] = {
428759,
},
["Blocage de monture"] = {
428760,
},
["Bombe de plumes"] = {
428765,
428766,
428767,
428770,
},
["Chapelet divin"] = {
428768,
},
["Quête Aider le concordat acceptée"] = {
428772,
},
["Uninteractible Dummy Spell"] = {
428777,
428778,
},
["Dragonnet secouru"] = {
428781,
},
["Carapace de scarabée"] = {
428788,
},
["Fournitures d’archéologie"] = {
428790,
},
["Gigantificateur"] = {
428791,
},
["Cancel Carrying Supplies [DNT]"] = {
428798,
},
["[DNT]Cosmetic Forge Blast"] = {
428799,
},
["[DNT]Forge Cosmetic Missile"] = {
428800,
},
["Purified [DNT]"] = {
428808,
},
["Dancing Dreamtalon Kits Summon 2 NE[DNT]"] = {
428810,
},
["Dancing Dreamtalon Kits Summon 3 NW[DNT]"] = {
428811,
},
["Purifier Death [DNT]"] = {
428812,
},
["Serres de rêve dansantes"] = {
428814,
428883,
},
["Rose de l’amitié"] = {
428817,
},
["Generic Hint"] = {
428821,
},
["Éruption verdoyante"] = {
428822,
428823,
428825,
428834,
},
["Dancing Dreamtalon Kits Summon 1 N[DNT]"] = {
428824,
},
["Rose de la pureté"] = {
428826,
},
["Rose de la joie"] = {
428827,
},
["Rose de l’indépendance"] = {
428830,
},
["Rose des rêves réalisés"] = {
428831,
},
["Rose de la tragédie"] = {
428832,
},
["[DNT]Make the Kits Dance"] = {
428833,
},
["[DNT] Licking Salt"] = {
428835,
},
["Clouage au sol"] = {
428852,
},
["Puissance de la nature"] = {
428859,
428866,
449001,
},
["[DNT] Superbloom Dome Area Trigger Visual"] = {
428862,
},
["Dancing Dreamtalon Kits Summon 1 N BUNNY"] = {
428867,
},
["Rugissement putride"] = {
428868,
},
["Activer la ventilation"] = {
428871,
428877,
},
["[DNT]Dreamtalon Kit 1 Maintain"] = {
428873,
},
["[DNT]Dreamtalon Kit 2 Maintain"] = {
428874,
},
["[DNT]Dreamtalon Kit 3 Maintain"] = {
428876,
},
["Fracas de roche"] = {
428879,
},
["Suppression d’immobilisation"] = {
428880,
},
["[DNT] Summon Tiger"] = {
428882,
},
["Tempête d’éclats"] = {
428884,
},
["Livraison d’artéfacts pour Zenata !"] = {
428891,
},
["Frappe brise-pierre"] = {
428894,
},
["Dévastation cendreuse"] = {
428896,
428901,
428902,
428904,
},
["Forsaken Attack [DNT]"] = {
428897,
},
["Trésor du Rêve en herbe"] = {
428903,
},
["Trésor du Rêve bourgeonnant"] = {
428905,
},
["Trésor du Rêve en fleur"] = {
428906,
},
["Page vendue aux enchères"] = {
428910,
},
["Cercles gravés dans l’âme"] = {
428911,
},
["[DNT] Apply Costume"] = {
428923,
471666,
},
["Tentacules vigoureux"] = {
428926,
428939,
428942,
},
["Enchères en vrac"] = {
428928,
428978,
428981,
},
["Quitte la superfloraison"] = {
428931,
},
["Prémonition de perspicacité"] = {
428933,
438734,
},
["Prémonition de soulagement"] = {
428934,
438854,
443526,
459971,
},
["Printemps anticipé"] = {
428937,
},
["Cosmetic - Holy Precast and Holy Flash Cast [DNT]"] = {
428945,
},
["Corde de sécurité défectueuse"] = {
428947,
},
["Épanouissement vibrant"] = {
428948,
428949,
428951,
},
["Zenata Delivery Conversationn [DNT]"] = {
428950,
},
["Waxbeard Kill Taunt [DNT]"] = {
428953,
},
["Ombres flammes-noires"] = {
428954,
430441,
},
["[DNT] Sprucecrown Beam"] = {
428955,
},
["Gantelet de fusion"] = {
428962,
428963,
428964,
},
["Gantelet d’ombre"] = {
428965,
428966,
428967,
},
["Cage d’ombre"] = {
428968,
428969,
428970,
429946,
},
["Channel: Sleep Zzz (With Aggro Change) - Breath (Scale 0.75, Up 0.2) - Pets"] = {
428975,
},
["[DNT] Force Walk"] = {
428976,
},
["Fourré violent"] = {
428987,
428992,
},
["Elemental Death [DNT]"] = {
428990,
},
["Ramasser la page"] = {
429004,
},
["Épreuve des Loas"] = {
429013,
448476,
},
["Présence du changement"] = {
429015,
},
["Lames corruptrices"] = {
429016,
429017,
},
["Dispersion de bougie"] = {
429019,
},
["[DNT] Summon Mount Set [Dragonriding]"] = {
429022,
},
["Surcharge de corruption"] = {
429029,
},
["Téléportation vers le campement Central (Valdrakken)"] = {
429033,
},
["Portail vers le campement Central"] = {
429034,
},
["Totem de déluge tempétueux"] = {
429036,
429037,
},
["Stun Visuals - Cloudsong [DNT]"] = {
429042,
},
["Caneton courageux"] = {
429053,
},
["Caneton sauvage"] = {
429055,
},
["Dermite"] = {
429058,
},
["Delay for Stun Visuals - Cloudsong [DNT]"] = {
429059,
},
["[DNT] Fiery Entrance"] = {
429060,
429065,
},
["Transform Invisible [DNT]"] = {
429061,
1281991,
},
["Feuillage concentré"] = {
429062,
},
["Cerf tellurique"] = {
429064,
},
["Soulagement de la frustration"] = {
429066,
},
["Jeune fol’ya"] = {
429068,
},
["Ronge-sève"] = {
429070,
},
["Barrière de pierre en fusion"] = {
429071,
},
["Tumulte annihiléen"] = {
429072,
},
["Escarlate"] = {
429073,
},
["Carapierre"] = {
429074,
},
["[DNT] Threat Assignment"] = {
429076,
},
["Stun Visuals - Gnarlroot [DNT]"] = {
429080,
},
["Aura de Mueh’zala"] = {
429081,
},
["Delay for Stun Visuals - Gnarlroot [DNT]"] = {
429082,
},
["Stun Visuals - Elderbranch [DNT]"] = {
429084,
},
["Delay for Stun Visuals - Elderbranch [DNT]"] = {
429085,
},
["Reset Trigger"] = {
429089,
},
["[DNT] Special Attack Enable Aura"] = {
429094,
},
["It's Gonna Blow! [DNT]"] = {
429095,
429096,
},
["[DNT] Invis Vision"] = {
429097,
473228,
},
["Accablement"] = {
429099,
445836,
451896,
1236150,
1240101,
1266468,
},
["Lukou Aura (DNT)"] = {
429100,
},
["Contrôleur du scénario de zone de maître"] = {
429102,
445299,
450755,
},
["Avancée du scénario de zone de maître"] = {
429104,
445296,
450753,
},
["Heurt chancelant"] = {
429108,
429180,
},
["Métaux de restauration"] = {
429109,
},
["Boulon en alliage"] = {
429110,
},
["[DNT] Void Zone - Creature Control - Spawn Spell"] = {
429111,
},
["Arrêt du scénario de zone de maître"] = {
429112,
445298,
450751,
},
["Vitalité infernale"] = {
429115,
434559,
},
["[DNT] Periodic Scaling Spawn"] = {
429126,
429371,
429464,
429471,
432097,
432336,
432337,
432342,
433320,
433393,
433394,
436164,
436165,
436166,
436167,
440109,
440110,
440111,
440112,
445775,
445888,
463177,
464057,
1218296,
1234204,
1234205,
1234206,
1234207,
1237383,
},
["[DNT] Summon Envoy Spirit"] = {
429129,
},
["Rempart infernal"] = {
429130,
434561,
},
["[DNT] Elemental Barrage - Fire"] = {
429132,
},
["Rune d’ombrelien"] = {
429136,
},
["Vélin sophique concentré"] = {
429137,
429239,
},
["Glyphe du caméléon lunaire"] = {
429140,
429149,
},
["Le caméléon lunaire"] = {
429141,
},
["[DNT] Update Phases on Aura Removed"] = {
429148,
},
["Roussissement sinueux"] = {
429153,
},
["Set ImmuneNPC OFF"] = {
429161,
},
["Chaleur astrale"] = {
429166,
},
["Vision terrifiante"] = {
429172,
},
["Aquaprojection"] = {
429176,
},
["Invocation de marchand langue-de-wyrm"] = {
429181,
},
["[DNT] Blazing Soul"] = {
429185,
},
["[DNT] Normal Loot"] = {
429186,
429702,
},
["[DNT] Elite Loot"] = {
429187,
},
["[DNT] Rare Elite Loot"] = {
429188,
},
["[DNT] Zone Boss Loot"] = {
429189,
463134,
463142,
},
["Coucher de soleil romantique"] = {
429190,
},
["Maintenir Coucher de soleil romantique"] = {
429191,
},
["Lucioles à minuit"] = {
429192,
},
["[DNT] Ram Brother Butting"] = {
429193,
},
["Maintenir Lucioles à minuit"] = {
429194,
},
["Maintenir Pluie torrentielle"] = {
429197,
},
["Dancer Lukou Aura (DNT)"] = {
429203,
},
["Invisible Channel Beam [DNT]"] = {
429205,
},
["[DNT] Witness Ram Brothers Reunited"] = {
429208,
},
["Champion du glaive"] = {
429211,
},
["Épanouissement de Haut-Soleil"] = {
429214,
429216,
436465,
},
["Bénédiction du Rêve d’émeraude"] = {
429219,
429223,
429226,
429929,
429943,
},
["[DNT] Sound Smoketest Beam"] = {
429220,
},
["Spores empressées"] = {
429225,
},
["Durabilité de la nature"] = {
429227,
},
["Bouclier de maître-bricoleur"] = {
429230,
429231,
429232,
436466,
},
["Commande déliée(Autre, Soi)"] = {
429235,
},
["[DNT] Replay Conversation"] = {
429236,
463898,
},
["Sang de génésaure coagulé"] = {
429244,
},
["Genèse primordiale"] = {
429246,
},
["Found Special Rock [DNT]"] = {
429253,
},
["Remplissage aqueux"] = {
429257,
429648,
429649,
429650,
},
["[DNT] Local Stories Quest Unlock"] = {
429258,
},
["Enrichissement aqueux"] = {
429262,
},
["À l’aide !!!"] = {
429266,
},
["Défense de Xeri’tac"] = {
429267,
429268,
429594,
429595,
},
["[DNT] Portal Active"] = {
429269,
},
["Lame d’arcaniste"] = {
429270,
429273,
436459,
},
["Protection antique"] = {
429271,
},
["Résurgence antique"] = {
429272,
},
["Portail vers Vashj’ir"] = {
429274,
},
["Sol épais"] = {
429279,
},
["Gnarlroot Name Change [DNT]"] = {
429285,
},
["Portail vers Val’sharah"] = {
429286,
433025,
},
["Elderbranch Name Change [DNT]"] = {
429287,
},
["Cloudsong Name Change [DNT]"] = {
429289,
},
["Livraison d’artéfacts pour Roska !"] = {
429291,
},
["Livraison d’artéfacts pour Nirobin !"] = {
429293,
},
["Nirobin Delivery Conversation [DNT]"] = {
429294,
},
["Courage du loup solitaire"] = {
429296,
},
["Rétribution de la nature"] = {
429297,
429300,
429324,
429326,
},
["Roska Delivery Conversation [DNT]"] = {
429299,
},
["Noyau calciné"] = {
429301,
429700,
},
["Portail vers Drustvar"] = {
429302,
},
["Résonance onirique"] = {
429316,
429317,
429323,
429325,
},
["Portail vers les voies temporelles"] = {
429322,
},
["Effacer les auras de travail du cuir"] = {
429331,
},
["Effacer les auras d’enchantement"] = {
429333,
},
["Effacer les auras de calligraphie"] = {
429334,
},
["Suppression d’esquive et de parade"] = {
429342,
},
["Gilgoblin Cosmetics"] = {
429345,
},
["Return to Default Cosmetic"] = {
429362,
},
["Bannière onirique des Aspects"] = {
429364,
},
["Souvenirs du manque d’équipement"] = {
429376,
},
["[DNT] Hitch"] = {
429392,
},
["[DNT] Heart Visual Aura"] = {
429395,
429397,
},
["[DNT] Heart Visual"] = {
429396,
},
["Expansion"] = {
429399,
},
["Inspiration du bosquet"] = {
429402,
},
["[DNT] Defias Bandanas++"] = {
429403,
},
["Feu de victoire"] = {
429410,
429412,
436467,
},
["Bénédiction de la dryade"] = {
429415,
},
["Enchantements efficaces"] = {
429420,
},
["Tilet"] = {
429423,
},
["Clairvoyance du loup solitaire"] = {
429424,
},
["Totem d’explosion de terre"] = {
429427,
},
["Not Used"] = {
429430,
455992,
},
["Imprégnation florissante"] = {
429433,
429438,
429474,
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
["La quête du savoir !"] = {
429461,
},
["[DNT] Defias Bandanas Quest Activate"] = {
429463,
},
["Grand site – Préparation pour le boss – Tête parlante"] = {
429465,
},
["[DNT] Any Quest Completed"] = {
429466,
},
["Ensemble : héritage des Sombrelances"] = {
429468,
},
["Flotter"] = {
429472,
429473,
},
["Estoc cauchemardesque"] = {
429476,
},
["Crochet écrabouilleur"] = {
429481,
429561,
442382,
},
["[DNT] Alliance Approach Harbor"] = {
429482,
},
["Korgran stealthing to cave"] = {
429484,
},
["Fire Conversation [DNT]"] = {
429486,
429915,
429923,
},
["Pousser les rochers"] = {
429488,
},
["Courge attirée"] = {
429489,
},
["Pile de débris"] = {
429490,
429494,
429495,
},
["[DNT] Devour Essence"] = {
429492,
},
["Teleport to Rubble [DNT]"] = {
429500,
440763,
},
["Rubble Pile Backup [DNT]"] = {
429502,
},
["Clear Rubble [DNT]"] = {
429506,
429508,
},
["Theater Troupe: OPT-IN Aura [DNT]"] = {
429507,
},
["Reset Auras [DNT]"] = {
429509,
453362,
},
["[DNT] Spellvis for Shovel 01"] = {
429510,
},
["Rock Eject [DNT]"] = {
429512,
},
["[DNT] Spellvis for Blacksmith Hammer 02"] = {
429513,
},
["Rubble Despawn [DNT]"] = {
429514,
},
["[DNT] Spellvis for Test Tube 02"] = {
429515,
},
["[DNT] Question Mark"] = {
429516,
},
["Invocation de mite aigre-ombre"] = {
429517,
429518,
},
["Gardien lunaire"] = {
429520,
430581,
},
["Appel lunaire"] = {
429523,
1253852,
},
["Unleash Corruption - (Reuse)"] = {
429525,
},
["Korgran walks back home"] = {
429527,
},
["Perspective lunaire"] = {
429530,
},
["Exposition atmosphérique"] = {
429532,
430589,
},
["Fourrure scintillante"] = {
429533,
},
["[DNT] Gold Dust++"] = {
429534,
},
["[DNT] Love Letters++"] = {
429535,
},
["Inspiration astrale"] = {
429536,
},
["Lunaison"] = {
429539,
},
["Équipement de censure"] = {
429545,
452897,
},
["Terrain corrompu"] = {
429546,
},
["[DNT] Love Letter"] = {
429554,
},
["Énergiser la magnétite"] = {
429555,
},
["Chaussures piétinantes"] = {
429558,
},
["Gear Area Trigger"] = {
429562,
429564,
429574,
},
["Orange !"] = {
429569,
429885,
},
["[DNT] Gold Dust Quest Activate"] = {
429571,
},
["[DNT] Love Letters Quest Activate"] = {
429572,
},
["10.7 - promo - WAR Machine - Foil Heal up"] = {
429577,
},
["Krak"] = {
429579,
},
["Domination abyssale"] = {
429581,
456323,
},
["[DNT] Sleepy Sheep Zzzs"] = {
429584,
},
["Phase Shift Aura [DNT]"] = {
430469,
},
["[DNT] Spellvis for Drakonid Spoon 01"] = {
429585,
},
["[DNT] Spellvis for Drakonid Brush 02"] = {
429587,
},
["Flaque de sang empoisonné"] = {
429588,
},
["[DNT] Spellvis for Garden Shovel 02"] = {
429590,
},
["[DNT] Spellvis for Blacksmith Tongs 01"] = {
429591,
},
["[DNT] Summon Faerin and Anduin"] = {
429605,
},
["[DNT]Beetle Pen Rewards Medium"] = {
429606,
},
["[DNT] Summon Faerin"] = {
429609,
},
["[DNT] Relaxed Sit with Drink"] = {
429612,
430464,
},
["Métier à tisser imminent"] = {
429615,
429681,
429682,
429684,
429714,
429785,
},
["Totem de maléfice"] = {
429622,
429623,
},
["Puissance colossale"] = {
429634,
440989,
449821,
},
["Domination du colosse"] = {
429636,
},
["Envers et contre tout"] = {
429637,
},
["Virtuose de la guerre"] = {
429638,
},
["Tremble-os"] = {
429639,
458480,
},
["Vague pugnace"] = {
429641,
},
["Montagne de muscles et de cicatrices"] = {
429642,
},
["Adepte de la douleur"] = {
429644,
},
["La puissance engendre la puissance"] = {
429645,
},
["Poumons puissants"] = {
429646,
},
["Frappes habiles"] = {
429647,
1243658,
},
["[DNT] Cancel Summon Faerin and Anduin"] = {
429653,
},
["Chaussures pillées"] = {
429656,
},
["Bruit d’enragement"] = {
429664,
},
["[DNT]Award Currency 500 Beetle"] = {
429665,
},
["Commandement stellaire"] = {
429668,
},
["[DNT] Loom Node"] = {
429669,
},
["Flamme de bougie"] = {
429670,
429675,
429706,
431203,
},
["[DNT] Near a City Guard"] = {
429689,
},
["Café froid"] = {
429691,
},
["[DNT] Marker Aura - Searing Gorge"] = {
429693,
},
["Évènement théâtral [NNF]"] = {
429698,
},
["[DNT] Void Zone - Ranged Attacker Behavior Area Trigger Aura"] = {
429703,
},
["[DNT]Snail Go Home Ping"] = {
429705,
},
["[DNT] Void Zone - Ranged Attacker Flee Aura"] = {
429708,
},
["Flammes en formation"] = {
429710,
},
["Scénario de la zone principale – Boss de pré-évènement + publicité"] = {
429715,
445297,
450750,
},
["Saut de Kobold"] = {
429717,
429718,
429727,
},
["Coup du Vide"] = {
429728,
1264576,
1264581,
1264583,
1271976,
1272295,
1280326,
},
["[DNT] Void Zone Creature Init"] = {
429738,
},
["Rémi"] = {
429739,
451914,
},
["Chaleur palpitante"] = {
429740,
429742,
},
["Cristal chargé"] = {
429741,
429744,
432902,
1236135,
1236169,
1236279,
1241240,
},
["[DNT] Beetle Health Reset"] = {
429745,
},
["Jaina Channel [DNT]"] = {
429751,
429752,
},
["[DNT]Award Small Amount of Beetle Currency"] = {
429755,
},
["[DNT] Elemental Barrage - Water"] = {
429767,
},
["Barrage d’air"] = {
429769,
429771,
},
["[DNT] Elemental Barrage - Air"] = {
429770,
},
["Barrage de terre"] = {
429774,
429776,
},
["[DNT] Elemental Barrage - Earth"] = {
429775,
},
["Feu consumant"] = {
429777,
429778,
429779,
429780,
429783,
429784,
},
["[DNT] Summon ODIE"] = {
429786,
},
["[DNT] Trade District Aura"] = {
429789,
},
["Sandwich de coups de poing"] = {
429799,
},
["Coup de poing de Brax"] = {
429802,
},
["Survivor Credit [DNT]"] = {
429810,
},
["Void Beam [DNT]"] = {
429814,
451443,
451810,
453198,
1254308,
1263483,
},
["[DNT] 10.2.5 AA Technoscrying - WQ - Cancel Scrying Mode"] = {
429815,
},
["Hanneton de monte"] = {
429816,
},
["Crédit de conservation / mort"] = {
429817,
},
["[DNT]Egg Sac Spell Visual"] = {
429833,
},
["Souvenirs de Teldrassil"] = {
429873,
},
["Esprit de Teldrassil"] = {
429874,
431585,
},
["Orbes d’ombre"] = {
429876,
},
["Sanctuaire d’air"] = {
429880,
430280,
443868,
443871,
452743,
452746,
},
["Air respirable"] = {
429881,
},
["Lancer une potion de mana"] = {
429882,
429883,
},
["Lancement des recherches"] = {
429887,
430355,
430889,
430898,
430920,
430933,
},
["[DNT]Controller Cast See Egg Sac"] = {
429888,
},
["[DNT] Surging Growth"] = {
429891,
429981,
430575,
},
["Toucher de Rancora"] = {
429893,
},
["[DNT] Mythic Feather Dest Visual"] = {
429897,
},
["Obscurité de Nathreza"] = {
429899,
},
["[DNT] Ramulost Rumors Kill Credit Kiespuch"] = {
429901,
},
["Cruauté de Kerxan"] = {
429902,
},
["Lien de flammes"] = {
429903,
452413,
},
["Dagran Credit [DNT]"] = {
429904,
},
["[DNT] Angry Chicken - Auto Attack"] = {
429909,
},
["Utiliser la pierre d’âme"] = {
429911,
},
["Soulstone Visual [DNT]"] = {
429912,
},
["[DNT]Player Cast View Egg Sacs"] = {
429914,
},
["Machine infernale"] = {
429917,
},
["[DNT] Witherbark Raptor - Auto Attack"] = {
429918,
},
["Tas de choux"] = {
429920,
},
["Créer une étincelle d’éveil"] = {
429921,
},
["[DNT] Target Point"] = {
429922,
},
["Trop de café"] = {
429924,
},
["Traînée de Troggs !"] = {
429925,
},
["Ramasser la truffe"] = {
429927,
},
["Chou"] = {
429928,
429957,
},
["Lancer d’antidote"] = {
429935,
429938,
},
["Écu éveillé de wyrm enchanté"] = {
429945,
},
["Écu éveillé d’Aspect enchanté"] = {
429947,
},
["Écu éveillé de Dragonnet enchanté"] = {
429948,
},
["Arcane Beam [DNT]"] = {
429954,
456511,
},
["[DNT] Ramulost Rumors Kill Credit 3X"] = {
429962,
},
["[DNT] Ramulost Rumors Kill Credit Kinnisant"] = {
429963,
},
["[DNT] Ramulost Rumors Kill Credit Langan"] = {
429964,
},
["[DNT] Ramulost Rumors Kill Credit Fuoleim"] = {
429965,
},
["[DNT] Ramulost Rumors Kill Credit Tofstrun"] = {
429966,
},
["[DNT] Ramulost Rumors Kill Credit Silbarspra"] = {
429967,
},
["[DNT] Ramulost Rumors Kill Credit Buhisan"] = {
429968,
},
["Tas de carottes"] = {
429971,
},
["[DNT] Awake"] = {
429977,
},
["[DNT]Make Beetle Animkit"] = {
429978,
},
["Creuse, hanneton, creuse !"] = {
429979,
},
["[DNT] Impending Loom"] = {
429986,
430367,
430368,
430369,
430370,
430371,
430372,
},
["Projectiles sauvages"] = {
429992,
429993,
},
["[DNT] Mysterious Entity"] = {
429994,
},
["[DNT] Slumbering Druid"] = {
429995,
},
["Ferraille enflammée"] = {
429996,
429999,
430000,
462373,
462376,
},
["Maléfice aquatique"] = {
430001,
430634,
452528,
1242668,
},
["Relic Cosmetic [DNT]"] = {
430015,
},
["Traction de calmar terminée"] = {
430022,
},
["Des pelles pour Eadweard !"] = {
430028,
},
["Des livres pour Eadweard !"] = {
430033,
},
["Cris incendiaires"] = {
430051,
430052,
430053,
430444,
431887,
431888,
},
["[DNT] Talking Head"] = {
430054,
445173,
464218,
1241054,
1242029,
1245165,
},
["Amulette du combattant draconique sertie de joyaux"] = {
430055,
},
["Chevalière du combattant draconique sertie de joyaux"] = {
430056,
},
["Masque résistant du combattant draconique"] = {
430057,
},
["Plastron résistant du combattant draconique"] = {
430058,
},
["Chausses résistantes du combattant draconique"] = {
430059,
},
["Protège-épaules résistants du combattant draconique"] = {
430060,
},
["Gants résistants du combattant draconique"] = {
430061,
},
["Bottes résistantes du combattant draconique"] = {
430062,
},
["Bandelettes résistantes du combattant draconique"] = {
430063,
},
["Ceinture résistante du combattant draconique"] = {
430064,
},
["Capuche adamantine du combattant draconique"] = {
430065,
},
["Cotte de mailles adamantine du combattant draconique"] = {
430066,
},
["Jambières adamantines du combattant draconique"] = {
430067,
},
["Épaulettes adamantines du combattant draconique"] = {
430068,
},
["Gantelets adamantins du combattant draconique"] = {
430069,
},
["Bottines adamantines du combattant draconique"] = {
430070,
},
["Crispins adamantins du combattant draconique"] = {
430071,
},
["Ceinturon adamantin du combattant draconique"] = {
430072,
},
["Pelisse du combattant draconique en trame-sauvage"] = {
430073,
},
["Tunique du combattant draconique en trame-sauvage"] = {
430074,
},
["Bottines du combattant draconique en trame-sauvage"] = {
430075,
},
["Gants du combattant draconique en trame-sauvage"] = {
430076,
},
["Chaperon du combattant draconique en trame-sauvage"] = {
430077,
},
["Jambières du combattant draconique en trame-sauvage"] = {
430078,
},
["Protège-épaules du combattant draconique en trame-sauvage"] = {
430079,
},
["Écharpe du combattant draconique en trame-sauvage"] = {
430080,
},
["Poignets du combattant draconique en trame-sauvage"] = {
430081,
},
["Garde-bras du combattant draconique en draconium"] = {
430082,
},
["Cuirasse du combattant draconique en draconium"] = {
430083,
},
["Gantelets du combattant draconique en draconium"] = {
430084,
},
["Grèves du combattant draconique en draconium"] = {
430085,
},
["Heaume du combattant draconique en draconium"] = {
430086,
},
["Espauliers du combattant draconique en draconium"] = {
430087,
},
["Solerets du combattant draconique en draconium"] = {
430088,
},
["Sangle du combattant draconique en draconium"] = {
430089,
},
["Médaillon du combattant draconique"] = {
430090,
},
["Insigne d’empressement du combattant draconique"] = {
430091,
},
["Emblème du combattant draconique"] = {
430092,
},
["Lunettes du combattant draconique en tissu"] = {
430093,
},
["Lunettes du combattant draconique en cuir"] = {
430094,
},
["Lunettes du combattant draconique en mailles"] = {
430095,
},
["Lunettes du combattant draconique en plaques"] = {
430096,
},
["[DNT] Death"] = {
430106,
430158,
430290,
1219173,
1330019,
},
["Working: Using Rope [DNT]"] = {
430111,
},
["Skardyn Void Visual"] = {
430112,
},
["Attack2HL Modified: Rope Pull [DNT]"] = {
430114,
},
["Trousse de réparation détrempée"] = {
430115,
},
["Conduite à distance"] = {
430118,
433180,
436009,
446117,
1286576,
},
["Canon anti-kobyss"] = {
430119,
430137,
430162,
430176,
},
["[DNT] Challenge to Duel 2"] = {
430122,
},
["Siège alternatif"] = {
430123,
},
["[DNT] Teleport to Golem Factory"] = {
430124,
},
["Décharge ciblée"] = {
430129,
430147,
},
["[DNT] Make Durzan Exhausted"] = {
430130,
},
["[DNT] Make Durzan Unexhausted"] = {
430132,
},
["8.0 Transport de bûche"] = {
430135,
},
["Canon de secours"] = {
430138,
},
["Branche de Fanécorce"] = {
430142,
},
["Blizzcon 2023 Footage Phase (DTM)"] = {
430143,
},
["[DNT]Lost Whelp 1 RP Line Aura"] = {
430144,
},
["[DNT] Rubble Spawn Trigger"] = {
430145,
},
["Hacking Torment"] = {
430150,
},
["[DNT] Void Zone Pirate Captain Visuals"] = {
430151,
},
["[DNT]Lost Whelp 2 RP Line Aura"] = {
430152,
},
["[DNT]Lost Whelp 3 RP Line Aura"] = {
430153,
},
["[DNT]Lost Whelp 4 RP Line Aura"] = {
430154,
},
["[DNT]Lost Whelp 5 RP Line Aura"] = {
430155,
},
["[DNT]Lost Whelp 6 RP Line Aura"] = {
430156,
},
["Conversation Aura: Talk/Point/Cheer [DNT]"] = {
430159,
},
["Créer de la vase élémentaire"] = {
430164,
},
["Rafale d’extinction"] = {
430171,
},
["[DNT] Phase Start Teleport"] = {
430187,
},
["Trousse pillée"] = {
430190,
},
["Montée de niveau par mentorat en bataillon"] = {
430191,
},
["Mueh'zala Ritual (DNT)"] = {
430196,
},
["[DNT] Pogg Kill Credit"] = {
430198,
},
["[DNT] Make Sheep Unexposed"] = {
430200,
},
["[DNT] Rest Fail"] = {
430201,
},
["[DNT] Rest Success"] = {
430203,
},
["Point de capture Contrôle du chariot Unité est"] = {
430211,
},
["Aura de conduite"] = {
430214,
},
["Point de capture Contrôle du chariot Unité ouest"] = {
430216,
},
["Rôdeur gilnéen"] = {
430225,
},
["[DNT] Bone Pile Spawn Trigger"] = {
430233,
},
["Bubbles (DNT)"] = {
430235,
},
["[DNT] Create Box"] = {
430237,
},
["De cire et de flamme"] = {
430241,
},
["Purification zélée"] = {
430247,
430248,
430249,
430250,
430267,
430270,
430272,
430545,
430548,
},
["Commande du Vide"] = {
430256,
432638,
432914,
469962,
},
["Healed a Soldier [DNT]"] = {
430258,
},
["Souvenirs de Gilnéas"] = {
430265,
},
["Ram Carrying Crate [DNT]"] = {
430269,
},
["Ram Pulling Wagon [DNT]"] = {
430271,
},
["[DNT] Bad Liver"] = {
430273,
},
["Émergence glaciale"] = {
430274,
},
["Soigneur arathi"] = {
430281,
},
["Ensemble : costume de noble gilnéen"] = {
430283,
},
["[PH] Spider"] = {
430294,
430295,
430296,
430297,
},
["[DNT] Reforge Started"] = {
430300,
},
["[DNT] Slag Scatter"] = {
430304,
430305,
430306,
430307,
},
["Choix du Gouffre"] = {
430308,
},
["Thaumaturgie"] = {
430315,
},
["Gouffre"] = {
430317,
},
["[DNT] Sword Trigger - H"] = {
430326,
},
["[DNT] Hug"] = {
430328,
},
["[DNT] All Done"] = {
430329,
},
["Invocation de Rémi"] = {
430330,
},
["Lancer la palourde"] = {
430333,
},
["Tas de palourdes"] = {
430336,
},
["[DNT] Ringing Bell - Right Hand"] = {
430337,
},
["[DNT] Pirate Jump - Grounded Tracker Aura"] = {
430338,
},
["[DNT] Pirate Double Jump - Cast Aura - Calculate Destination"] = {
430339,
},
["Des runes pour Eadweard !"] = {
430344,
},
["Expérience méticuleuse"] = {
430345,
},
["Stomp Bugs - Damage Spell [DNT]"] = {
430349,
1246469,
1288327,
},
["Book Bug Stomp Aura [DNT]"] = {
430350,
},
["Instructions de réparation"] = {
430351,
430765,
},
["Honey Collected [DNT]"] = {
430359,
},
["Agrippement"] = {
430360,
430450,
430451,
431061,
431078,
431116,
436272,
449973,
452765,
460783,
462621,
472805,
472821,
1295604,
1295605,
1295607,
},
["Brossage d’os"] = {
430361,
},
["Charged Crystal [DNT]"] = {
430365,
},
["[DNT] Ram Brother Permanent FX"] = {
430418,
},
["[DNT] Summon Guardian: Magni Bronzebeard"] = {
430423,
430424,
},
["[DNT] Summon Guardian: Dagran Thaurissan II"] = {
430428,
430429,
},
["[DNT] Streamer Visual"] = {
430446,
},
["Téléportation…"] = {
430447,
430448,
},
["[DNT] Pirate Jump - Air Override Aura"] = {
430460,
},
["Runes Appear [DNT]"] = {
430461,
},
["Fracassement radieux"] = {
430462,
1280394,
},
["[DNT] Player Appearance Aura - Default"] = {
430467,
},
["[DNT] Pirate Double Jump - Jump Charge Dest"] = {
430468,
},
["Item Level"] = {
430470,
},
["Rancune alimentée par la flamme"] = {
430474,
430478,
},
["L2 Credit [DNT]"] = {
430480,
},
["R1 Credit [DNT]"] = {
430481,
},
["R2 Credit [DNT]"] = {
430483,
},
["Canot de l’amour délicieux"] = {
430487,
430488,
430489,
},
["Lodestone Interact [DNT]"] = {
430490,
},
["Protection des Coursevent"] = {
430498,
430500,
431428,
431429,
444048,
444049,
452425,
452429,
},
["Vomissement d’ombreflamme"] = {
430503,
430507,
430519,
431065,
431252,
431253,
},
["[DNT] ARTC - KAD"] = {
430505,
1248119,
},
["Pennon de légende draconique"] = {
430508,
},
["Montrer la lumière"] = {
430509,
430551,
},
["Ragged Retch [DNT]"] = {
430514,
430520,
},
["[DNT] Ephemeral Flora"] = {
430521,
430531,
430547,
430553,
430560,
430562,
},
["[DNT] Smoking"] = {
430527,
},
["Auto-Adjuster Highlight 1. Delay Spell [DNT]"] = {
430528,
},
["Flore éphémère"] = {
430533,
430563,
},
["[DNT] To Telogrus"] = {
430536,
},
["KC : Équipement de mine"] = {
430540,
},
["10.2.5 HSAnn - HS Board - Minion Visual"] = {
430544,
},
["Crate Credit [DNT]"] = {
430552,
440439,
440472,
},
["10.2.5 HSAnn - Whizbang Portal"] = {
430556,
},
["Apparition de Mystifix !"] = {
430557,
},
["Montrer la lampe"] = {
430558,
},
["CM : porte ouverte"] = {
430561,
},
["Ping – Recrue"] = {
430564,
},
["Invocation de Valeir Fusacier"] = {
430567,
430568,
},
["[DNT] In Normal Phase"] = {
430569,
},
["Transport de draenite"] = {
430572,
430578,
},
["Draenite Credit [DNT]"] = {
430577,
},
["Aura de germination"] = {
430583,
430588,
},
["Potion de soins algarie"] = {
430590,
431416,
},
["Potion de mana algarie"] = {
430591,
431418,
},
["Délice cavernicole"] = {
430592,
431419,
},
["Sérum de l’âme assoupie"] = {
430593,
431422,
},
["Breuvage de pas silencieux"] = {
430594,
},
["Breuvage de révélations choquantes"] = {
430595,
431432,
431438,
},
["Flacon grotesque"] = {
430596,
460074,
460076,
},
["Potion de concentration inébranlable"] = {
430597,
431914,
},
["Potion de ligne de front"] = {
430598,
431925,
},
["Potion tempérée"] = {
430599,
431932,
},
["Potion du guépard relevé"] = {
430600,
431941,
},
["Flacon d’agressivité tempérée"] = {
430601,
431971,
},
["Flacon de rapidité tempérée"] = {
430602,
431972,
},
["Flacon de polyvalence tempérée"] = {
430603,
431973,
},
["Flacon de maîtrise tempérée"] = {
430604,
431974,
},
["Flacon de chaos alchimique"] = {
430605,
432021,
},
["Flacons vicieux d’esprits classiques"] = {
430607,
432403,
},
["Flacon vicieux d’honneur"] = {
430608,
432430,
},
["Désamorçage de cache"] = {
430609,
},
["Flacon vicieux de boulet de démolition"] = {
430611,
432452,
},
["Flacon de grâce salvatrice"] = {
430612,
432473,
},
["Flasque d’inventivité concentrée"] = {
430614,
432306,
},
["Flasque de vision véritable"] = {
430615,
432265,
},
["Flasque d’ambidextrie améliorée"] = {
430616,
432304,
},
["Flasque des saisons abondantes"] = {
430617,
432286,
},
["Bénédictions mercuriennes"] = {
430618,
},
["Tempêtes mercuriennes"] = {
430619,
},
["Tissage instable"] = {
430620,
},
["Pierre instable"] = {
430621,
},
["Appel inquiétant"] = {
430622,
},
["Obscurité inquiétante"] = {
430623,
},
["Gloire resplendissante"] = {
430624,
},
["Scene Placeholder"] = {
430625,
},
["Mains de bougie"] = {
430629,
},
["Génération de Vigueur"] = {
430633,
},
["Invocation de Gaeret Velhan"] = {
430637,
430639,
},
["Invocation de Lallie Mantefeu"] = {
430640,
430641,
},
["[DNT] Take Gift"] = {
430642,
},
["Phéromones d’Anub’azal"] = {
430649,
440812,
},
["Apparition de yéti noroît !"] = {
430653,
432249,
},
["Apparition de Dr Boum !"] = {
430654,
432251,
},
["Canon aérien arathi"] = {
430655,
},
["Apparition de Neunœil !"] = {
430656,
432248,
},
["[DNT] Spellvis for Drakonid Blade"] = {
430660,
},
["[DNT] Spellvis for Drakonid Spyglass"] = {
430661,
},
["10.2.5 HSAnn - Whizbang - Despawn Visual"] = {
430662,
},
["[DNT] Credit send"] = {
430665,
437031,
445155,
446347,
448408,
459334,
463649,
463965,
1243625,
1243837,
1244948,
1247727,
1248188,
1252627,
1258674,
1258675,
1258821,
1264965,
1266780,
1275844,
},
["Signe des tempêtes éveillées"] = {
430666,
},
["Signe des braises éveillées"] = {
430668,
},
["Signe des rêves éveillés"] = {
430669,
},
["[DNT] Clone clear"] = {
430670,
},
["Apparition de Ro’Boum !"] = {
430675,
430691,
430693,
},
["Add Boom Area Trigger"] = {
430676,
},
["Tempête de faille du Vide"] = {
430679,
430683,
1252565,
1252577,
},
["Soul Ritual [DNT]"] = {
430680,
},
["Tonnerre ambulant"] = {
430681,
430684,
},
["Appel aux Loas"] = {
430682,
},
["Faille du Vide instable"] = {
430685,
1252578,
},
["Soul Ritual Beam [DNT]"] = {
430688,
},
["Major Finds - Clear All Auras [DNT]"] = {
430689,
},
["Acceptation de l’entropie"] = {
430692,
},
["Loa Ritual [DNT]"] = {
430695,
},
["Riverbed Repeatable- Clear All + Despawn + Trading Post Credit [DNT]"] = {
430697,
},
["Cliffside - Clear All + Despawn [DNT]"] = {
430698,
},
["Tower Repeatable- Clear All + Despawn + Trading Post Credit [DNT]"] = {
430699,
},
["Cliffside Repeatable- Clear All + Despawn + Trading Post Credit [DNT]"] = {
430700,
},
["Étreinte des ombres"] = {
430704,
442417,
451569,
451571,
},
["Cliffside Repeatable - Major Find - Clear All + Despawn + Trading Post [DNT]"] = {
430705,
},
["Tower Repeatable - Major Find - Clear All + Despawn + Trading Post [DNT]"] = {
430706,
},
["Molosses de l’ombre"] = {
430707,
},
["Riverbed Repeatable - Major Find - Clear All + Despawn + Trading Post [DNT]"] = {
430708,
},
["Taxi Visual [DNT]"] = {
430710,
},
["Entraves des ténèbres"] = {
430712,
442391,
442392,
442396,
442399,
},
["[DNT] Create Game Object"] = {
430724,
442540,
442796,
442911,
448414,
451972,
462378,
},
["[DNT] Flowers Trigger"] = {
430725,
430960,
},
["[DNT] Bront Kill Credit"] = {
430726,
},
["Portail : Gala des cadeaux… ?"] = {
430728,
430729,
1216696,
1216697,
},
["[DNT] Attention Trigger"] = {
430730,
},
["Dialogue de Rizzi"] = {
430731,
},
["Poursuite de son dialogue"] = {
430732,
},
["Combien de temps cela va-t-il encore durer ?"] = {
430733,
},
["Enfin !"] = {
430734,
},
["Déguisement : Kobold"] = {
430737,
430738,
431011,
431012,
431023,
},
["Pas de course de boss 2"] = {
430739,
},
["Téléportation au pas de course de boss 2"] = {
430740,
},
["[DNT] Pirate Double Jump - Knockback Dest"] = {
430743,
},
["Pas de course de boss 3"] = {
430744,
},
["Téléportation au pas de course de boss 3"] = {
430745,
},
["Attendez une minute…"] = {
430746,
448350,
458107,
},
["Vérification de Ro’Boum"] = {
430749,
},
["Bulle abyssale"] = {
430750,
430761,
},
["Générateur de Ro’Boums"] = {
430751,
},
["WQ - COMPLETE - Cancel Scrying AND Track for Trading Post [DNT]"] = {
430752,
},
["[DNT] Pirate Double Jump - Landing Recovery Aura"] = {
430753,
},
["Plongée dans un début de profondeur"] = {
430755,
},
["Grant Kill Credit: Taelloch Investigation [DNT]"] = {
430756,
},
["Smite [DNT]"] = {
430759,
},
["Cor des abysses"] = {
430760,
},
["[DNT] Throw Pillow"] = {
430763,
},
["Ping: Knock Door A [DNT]"] = {
430766,
},
["Tire-loin d’Auebry"] = {
430770,
430772,
430775,
430778,
460610,
},
["Chapel Phase"] = {
430774,
},
["Essence"] = {
430780,
},
["Ping: Knock Door B [DNT]"] = {
430783,
},
["Ping: Knock Door C [DNT]"] = {
430784,
},
["Ping: Knock Door D [DNT]"] = {
430785,
},
["Ping: Knock Door E [DNT]"] = {
430786,
},
["Ping: AT 1 - Enter Town [DNT]"] = {
430787,
},
["Ping: AT 2 - Market Stall [DNT]"] = {
430788,
},
["Ping: AT 3 - Fountain [DNT]"] = {
430789,
},
["Ping: AT 4 - Rubble [DNT]"] = {
430790,
},
["Ping: AT 5 - Forge [DNT]"] = {
430791,
},
["Ping: AT 6 - Tools [DNT]"] = {
430792,
},
["Ping: Interact 1 - Slate [DNT]"] = {
430793,
},
["Ping: Interact 2 - Cart [DNT]"] = {
430794,
},
["Bidule d’Exgi"] = {
430795,
430801,
},
["Ping: Interact 3 - Slate [DNT]"] = {
430796,
},
["Ping: Interact 4 - Dead Wildlife [DNT]"] = {
430797,
},
["Ping: Interact 5 - Slate [DNT]"] = {
430798,
},
["Inertie entropique"] = {
430799,
},
["Ping: Interact 6 - Slate [DNT]"] = {
430800,
},
["Bidule d’Egzi"] = {
430802,
},
["Ping de bougie"] = {
430804,
},
["[DNT] Pirate Jump - Jump Fall Override Aura"] = {
430807,
},
["Détruire les tables de jeu"] = {
430808,
},
["Attraction d’ombres"] = {
430812,
430814,
430834,
452932,
},
["Loa Ritual Bwonsamdi [DNT]"] = {
430813,
},
["Il commence à faire sombre ici"] = {
430815,
430819,
438868,
438873,
},
["Memory Despawn [DNT]"] = {
430821,
},
["[DNT] Pirate Double Jump - Face Dest"] = {
430822,
},
["Table détruite (Repoussement)"] = {
430824,
},
["Conduite d’eau"] = {
430826,
430838,
},
["Tonneau d’eau"] = {
430827,
},
["[DNT] Arcane Pop & Dissolve Effect"] = {
430829,
},
["Ruse de Tisserande"] = {
430831,
430832,
},
["Premiers soins"] = {
430836,
462162,
462163,
462164,
462165,
462167,
1223978,
1229383,
1229384,
1259311,
1259318,
1293411,
1293412,
},
["Jani Aura (DNT)"] = {
430840,
},
["Korgran Running to Terrace"] = {
430842,
},
["KC: Weapon Crate [DNT]"] = {
430845,
},
["Envol renforcé"] = {
430846,
},
["Ping Speaker [DNT]"] = {
430848,
431132,
},
["Interact with Weapon Crate [DNT]"] = {
430850,
},
["Lukou Impact (Impact Only - Large) [DNT]"] = {
430853,
},
["[DNT] Oops - H"] = {
430854,
},
["[DNT] Oops - A"] = {
430855,
},
["Ping Speaker via Event [DNT]"] = {
430857,
},
["[DNT] Arcane Pop & Dust Cloud"] = {
430860,
},
["Nourrir un freux de la nuée"] = {
430862,
},
["[DNT] Gurnot Guardian Aura"] = {
430863,
},
["[DNT] Pirate Double Jump - Face Vehicle Air Tracker Aura"] = {
430869,
},
["Invocation d’une table de jeu"] = {
430884,
},
["Test du Gouffre"] = {
430885,
1223297,
1224507,
1250727,
1265893,
},
["Approcher d’une autre table"] = {
430887,
},
["10.2.5 HSAnn - HS Table - Child Channel"] = {
430891,
},
["Learn Empowered Soaring [DNT]"] = {
430892,
},
["Interact with Weapon Crate 1 [DNT]"] = {
430893,
},
["Absorption de cire"] = {
430894,
},
["[DNT] Letter Trigger"] = {
430897,
},
["[DNT] Yellow Tint"] = {
430899,
430971,
},
["[DNT] Pirate Double Jump - Uncontrollable Speed Air Dodge"] = {
430900,
},
["Interact with Weapon Crate 2 [DNT]"] = {
430901,
},
["Interact with Weapon Crate 3 [DNT]"] = {
430902,
},
["Large Candle Final [DNT]"] = {
430905,
},
["Medium Candle Final [DNT]"] = {
430906,
},
["Small Candle Final [DNT]"] = {
430907,
},
["[DNT] Pirate Double Jump - Land Recovery Impact - Ground"] = {
430908,
},
["[DNT] Pirate Double Jump - Land Recovery Impact - Water"] = {
430909,
},
["[DNT] Dragon Isles - Sound Squisher - Creature Crusher"] = {
430910,
443942,
},
["Déposer les graines"] = {
430913,
430914,
},
["Feindre la mort permanent (étourdissement, impossible à pister, insensible, WADead04 boucle à 0 %)"] = {
430916,
},
["Lancer de pupille de verre"] = {
430921,
430924,
},
["Jouer une carte commune"] = {
430923,
},
["Décollage expéditif"] = {
430935,
},
["Invocation de Velhan"] = {
430956,
},
["Compagnie de Velhan"] = {
430957,
},
["[DNT] Gave Flowers"] = {
430961,
},
["[DNT] Flowers in Hair"] = {
430962,
},
["[DNT] Fishing"] = {
430963,
1224346,
},
["[DNT] Lush Bee Flower"] = {
430964,
},
["[DNT] Lush Lasher Flower"] = {
430965,
},
["Frisson sauvage"] = {
430966,
},
["Jouer une carte rare"] = {
430968,
},
["Jouer une carte épique"] = {
430969,
},
["Jouer une carte légendaire"] = {
430970,
},
["10.2.5 HSAnn - HS Minion  - Transform - Chillwind Yeti"] = {
430972,
},
["10.2.5 HSAnn - HS Table onSpawn"] = {
430973,
},
["[DNT] Void Zone - Grant Experience - Kill Player"] = {
430974,
449492,
449495,
449496,
449499,
},
["Aide de trotteuse"] = {
430977,
430978,
},
["Gelée mémorielle"] = {
430980,
},
["[DNT] Evil Smashed"] = {
430986,
},
["[DNT] Despawn bugs"] = {
430987,
},
["Arrangement d’oreiller"] = {
430988,
},
["Aura de sicaire"] = {
430993,
},
["[DNT] Proc Test Reaction"] = {
430994,
},
["[DNT] Aura - Proc Surge Forward"] = {
430995,
},
["[DNT] Knockback on Spawn"] = {
430997,
},
["[DNT] Fluff Pillow"] = {
430998,
},
["[DNT] Void Zone - Set Next Level Experience"] = {
431002,
},
["[DNT] Bugs"] = {
431004,
},
["[DNT] Aura - Proc Skyward Ascent"] = {
431006,
},
["[DNT] Aura - Proc Whirling Surge"] = {
431007,
},
["Create Item and Kill Credit [DNT]"] = {
431009,
},
["Balai de plafond"] = {
431013,
},
["Entoilage !"] = {
431014,
},
["Ping – Repli !"] = {
431016,
},
["Jouer un joker"] = {
431019,
},
["10.2.5 HSAnn - HS Minion  - Transform - Grover Tender"] = {
431020,
},
["Cosmetic Aura: Crown"] = {
431021,
},
["Invocation de Brinthe"] = {
431024,
431025,
432314,
432315,
},
["Invocation de Moira"] = {
431026,
431027,
435188,
435189,
},
["Candle Convo Ping 1"] = {
431028,
},
["Candle Convo Ping 2"] = {
431029,
},
["Holding Sargerite [DNT]"] = {
431036,
},
["10.2.5 HSAnn - HS Board - Minion Visual - Dies"] = {
431037,
},
["Maîtrise du givrefeu"] = {
431038,
},
["Maîtrise du givre"] = {
431039,
},
["Maîtrise du feu"] = {
431040,
},
["Drake de l’Aile-du-Néant des Chevaucheurs d’Azeroth"] = {
431049,
},
["Drake fantasque des Chevaucheurs d’Azeroth"] = {
431050,
},
["[DNT] Motes of Storm Rooks"] = {
431053,
},
["[DNT] Stormrider Mount Up"] = {
431054,
},
["[DNT] Remove Motes of Storm Rooks"] = {
431055,
},
["[DNT] Spiral Triburst Fireworks"] = {
431056,
},
["[DNT] Pink Fireworks"] = {
431057,
},
["Lancer une explosion lumineuse rose"] = {
431058,
},
["Affinité avec le givrefeu"] = {
431064,
},
["Protection imprégnée"] = {
431066,
},
["Affinité élémentaire"] = {
431067,
},
["Degrés fluctuants"] = {
431068,
},
["Vestiges d’enchevêtoile"] = {
431070,
455520,
},
["Invocation de pièce de jeu 1"] = {
431080,
},
["Téléportation de faille du Vide"] = {
431081,
431082,
431083,
431084,
431085,
431104,
431107,
456364,
},
["Cœur isotherme"] = {
431095,
},
["Flamme et givre"] = {
431105,
431112,
},
["Maintain Summon - Moira [DNT]"] = {
431113,
431114,
431115,
},
["Conditionnement thermique"] = {
431117,
},
["Maintain Summon - Dagran [DNT]"] = {
431120,
431121,
431122,
},
["Maintain Summon - Apply both Moira and Dagran [DNT]"] = {
431123,
},
["Marquer la quête"] = {
431124,
431126,
431127,
431130,
1248019,
},
["[DNT] Pirate - Scale Aura"] = {
431128,
},
["[DNT] Starter Pirate Gear - Health Poition"] = {
431140,
},
["Gueule de poltergeist"] = {
431141,
},
["Cancel Summon - Moira and Dagran [DNT]"] = {
431143,
},
["Échange d’entaille"] = {
431149,
},
["[DNT] Kill Credit - Orders"] = {
431153,
},
["Copie de cire"] = {
431158,
431160,
431163,
431180,
431211,
459963,
},
["Maintain Summon - stormrook mount 1 [DNT]"] = {
431159,
431502,
431512,
},
["Échange de coup de pied"] = {
431161,
},
["Imprégnation de givrefeu"] = {
431166,
431171,
},
["Ensemble de classe de chasseur Précision 10.2 (2 pièces)"] = {
431168,
},
["Invocation de pièce de jeu 2"] = {
431170,
},
["Ensemble de classe de chasseur Précision 10.2 (4 pièces)"] = {
431172,
},
["Renforcement de givrefeu"] = {
431176,
431177,
431186,
},
["Brûlure par le gel"] = {
431178,
1278079,
},
["Statue de cire"] = {
431179,
454203,
},
["Summon Elemental [DNT]"] = {
431185,
},
["Steam - Cosmetic - All Versions"] = {
431188,
},
["Températures extrêmes"] = {
431189,
431190,
},
["Quitter le véhicule actuel et conduire le véhicule de la cible"] = {
431193,
},
["Steam - Cosmetic - 0d rotation"] = {
431194,
},
["Steam - Cosmetic - 45d rotation"] = {
431196,
},
["Steam - Cosmetic - 90d rotation"] = {
431197,
},
["Steam - Cosmetic - 135d rotation"] = {
431198,
},
["Steam - Cosmetic - 225d rotation"] = {
431199,
},
["Steam - Cosmetic - 270d rotation"] = {
431201,
},
["Steam - Cosmetic - 315d rotation"] = {
431202,
},
["Steam - Cosmetic - Top Angle Versions"] = {
431204,
},
["[DNT] Random Fireworks"] = {
431208,
},
["Lightning Spark - Cosmetic - Top Angle Versions"] = {
431209,
},
["[DNT] Fireworks Glow"] = {
431210,
431215,
},
["Candle Convo Ping 3"] = {
431212,
},
["Create Backup Trigger [DNT]"] = {
431213,
},
["Spawn Portal [DNT]"] = {
431214,
},
["Spawn Portal Large [DNT]"] = {
431217,
},
["[DNT] 11.0 Z1 - Max Level - Storm Rook Sidewinder (RPS)"] = {
431234,
},
["[DNT] Void Zone - Cancel Racial Passives - BRUTE FORCE - Offset Racial Stats"] = {
431235,
},
["Fusée du Vide"] = {
431240,
431241,
431249,
431259,
434210,
434211,
},
["Candle Convo Ping 4 - All Out"] = {
431242,
},
["Rappel de déguisement"] = {
431243,
},
["Ping de conversation Entrer dans la salle de cire"] = {
431244,
},
["Ping de conversation Ciremaxime est mort"] = {
431245,
},
["Ping de conversation Entrer dans la salle du trône"] = {
431246,
},
["Ping de conversation Alfondant meurt"] = {
431247,
},
["Ping de conversation Obtenir la couronne"] = {
431248,
},
["Tir de canon !"] = {
431255,
},
["Faiseuse de quêtes"] = {
431258,
},
["[DNT]Barn Debris Kill Credit"] = {
431265,
},
["[DNT] Summon Void Monsters"] = {
431267,
431269,
},
["[DNT]Barn Dust Missiles"] = {
431275,
},
["Bosse – Ralentissement"] = {
431276,
},
["[DNT]Periodic Aura - Barn Dust Missiles"] = {
431279,
},
["Carte de bataillon de Partout en même temps"] = {
431280,
},
["Recommandation draconique"] = {
431284,
},
["Fusée ardente"] = {
431285,
431288,
431295,
431353,
431643,
431700,
},
["Heurt de bougie"] = {
431291,
},
["KCtP: Weapon Crate [DNT]"] = {
431292,
},
["Blocs obscurs"] = {
431304,
431305,
},
["Ping Farmers to Equip via Event [DNT]"] = {
431306,
},
["Interact with Weapon Crate - Placing [DNT]"] = {
431307,
},
["Ombres d’enracinement"] = {
431309,
},
["[DNT] Large Fire"] = {
431310,
},
["[DNT] 11.0 Z1 - Giant Robot - Homing Missile (RPS)"] = {
431313,
},
["[DNT] Missile Target Strike"] = {
431316,
},
["Weapon Visual Swap [DNT]"] = {
431317,
431327,
431328,
},
["Bombe de connaissance"] = {
431318,
431321,
431343,
431344,
431361,
},
["Brasero d’ombre"] = {
431319,
},
["Éclair de cire"] = {
431322,
461879,
},
["[DNT] Cosmic Void Channeling"] = {
431324,
443653,
1220963,
1252378,
},
["Ensemble : tenue de parade plaie-des-ombres de seigneur de l’effroi"] = {
431325,
},
["Ensemble : tenue de parade plaie-des-venins de seigneur de l’effroi"] = {
431326,
},
["Ensemble : costume de sorcière de l’amour"] = {
431329,
},
["Ensemble : costume de sorcière du ciel"] = {
431330,
},
["Ensemble : costume de sorcière du crépuscule"] = {
431331,
},
["Cible de chasse"] = {
431332,
1225784,
1250947,
},
["Faisceau tourmenteur"] = {
431333,
},
["Inspection de la houe"] = {
431334,
},
["Étourdissement de givre"] = {
431336,
},
["Brasero gangrené"] = {
431338,
},
["Brasero de flammes"] = {
431339,
},
["[DNT] To Eredath"] = {
431342,
1310415,
},
["Évènement de feu"] = {
431345,
},
["Atours des Tishataan"] = {
431346,
},
["Dump Area Trigger"] = {
431347,
1220532,
},
["Éruption tourmentante"] = {
431349,
431350,
431352,
452972,
},
["[DNT] Pirate Double Jump - Landing Recovery Jump Override"] = {
431351,
},
["[DNT] Pirate Double Jump - Knockback Gravity"] = {
431356,
},
["Renard amicalin"] = {
431357,
},
["Renard-du-ciel majestueux"] = {
431359,
},
["Rôdeur du ciel crépusculaire"] = {
431360,
},
["[DNT] Alleria Shoots Bow - Missile"] = {
431363,
443861,
443863,
443873,
1233608,
1233872,
},
["Rayon tourmenteur"] = {
431364,
431365,
},
["[DNT] Pirate Double Jump - Lock Player Jump Action"] = {
431367,
},
["Transporter Chance"] = {
431370,
},
["Inspection de la lampe"] = {
431374,
},
["Posture de garde"] = {
431378,
471660,
1279959,
1279960,
},
["Inspection du sac"] = {
431379,
},
["Vérification de zone"] = {
431385,
431387,
448641,
},
["Marteau empyréen"] = {
431398,
431625,
},
["Saut de transport"] = {
431400,
431403,
},
["Oh, hisse !"] = {
431401,
442209,
446126,
446759,
},
["Luminosité"] = {
431402,
},
["Grâce solaire"] = {
431404,
},
["Volonté de l’aube"] = {
431406,
431462,
431467,
431752,
456779,
},
["Radiance rémanente"] = {
431407,
},
["[DNT] Set Faction Reputation"] = {
431408,
431409,
434530,
434728,
434960,
434961,
434962,
434963,
436709,
436710,
436711,
436712,
436714,
442193,
442194,
444927,
},
["[DNT] Decoration"] = {
431410,
},
["[DNT] TEMPLATE - Set Faction Rep - Friendly"] = {
431411,
},
["[DNT] TEMPLATE - Set Faction Rep - Hostile"] = {
431412,
},
["Incandescence solaire"] = {
431413,
431414,
431415,
},
["10.2.5 HSAnn - Boss Fight - Trash Mob Dies"] = {
431417,
},
["Avance prudente"] = {
431424,
},
["Avatar solaire"] = {
431425,
431907,
431910,
431911,
431939,
463073,
463074,
463075,
},
["Laisse de lynx"] = {
431430,
431465,
},
["Runic Circle [DNT]"] = {
431431,
},
["Atours de cérémonie draeniques"] = {
431434,
},
["Invocation de Milronron"] = {
431437,
431440,
},
["Grimoire"] = {
431439,
1259550,
},
["Flamme temporelle"] = {
431442,
431483,
431582,
431583,
431584,
},
["Flammes temporelles"] = {
431443,
1237591,
},
["Stone Trigger Visual [DNT]"] = {
431445,
},
["Soleil éternel"] = {
431452,
},
["Guard Reassurance Choice Ping 01"] = {
431453,
},
["Guard Reassurance Choice Ping 02"] = {
431454,
},
["Guard Reassurance Choice Ping 03"] = {
431455,
},
["Guard Reassurance Choice Ping 04"] = {
431456,
},
["Justification zélée"] = {
431463,
},
["Veille du templier"] = {
431464,
431469,
},
["Invocation de bondisseur des ombres"] = {
431471,
431472,
},
["Hidden Aura [DNT]"] = {
431475,
},
["Rayons resplendissants"] = {
431480,
431481,
},
["Étoile du matin"] = {
431482,
431539,
431568,
},
["Matrice d’instabilité"] = {
431484,
},
["Lancer de poudrière"] = {
431485,
},
["Lumière de la tour de l’aube"] = {
431486,
441966,
},
["[DNT] 11.0 Z1 - Theater - Award Participation (RPS)"] = {
431490,
469235,
},
["Entaille souillée"] = {
431491,
},
["Sombrelame"] = {
431493,
},
["Tranchant noir"] = {
431494,
453860,
},
["Appât illusoire"] = {
431495,
431521,
431528,
445131,
445135,
445136,
463312,
463313,
},
["Ping le véhicule pour lancer une illusion"] = {
431499,
445128,
},
["Sphère de mana"] = {
431501,
431510,
431513,
431540,
431541,
431542,
432725,
432726,
432727,
432728,
432729,
432730,
432731,
432732,
432733,
432734,
432736,
432737,
432738,
432739,
432740,
432741,
432742,
432744,
440975,
},
["Souvenir naissant"] = {
431503,
431506,
431509,
},
["Émanations étranges"] = {
431504,
431516,
},
["Voir le souvenir"] = {
431505,
431507,
431508,
},
["Créature alpha d’appât kobyss"] = {
431511,
452170,
},
["[DNT] Void Zone - Teleport - Lobby"] = {
431514,
},
["[DNT] Void Zone - Teleport - Game"] = {
431515,
},
["Maintain Summon - stormrook mount 2 [DNT]"] = {
431523,
431524,
431525,
},
["Conteneur étrange"] = {
431530,
431545,
},
["Cieux ébranlés"] = {
431533,
431536,
},
["[DNT] Holding Flowers"] = {
431535,
},
["Puissance précise"] = {
431548,
},
["Pleurs de rédemption"] = {
431550,
},
["Descente courroucée"] = {
431551,
},
["Jarre pillée"] = {
431553,
},
["Brimade"] = {
431554,
431555,
431558,
431561,
440022,
440023,
440026,
},
["Invocation d’un zombie"] = {
431563,
440281,
443105,
443914,
},
["Hanche brisée"] = {
431569,
},
["Festin de chair"] = {
431571,
442794,
1217635,
1217643,
},
["Calcification de Cordyceps"] = {
431578,
},
["Visual: Impaled Human"] = {
431580,
},
["Lancement de conversation"] = {
431590,
},
["Archives d’Azeroth : lit de la rivière, observatoire du Concordat et Athénée perdu"] = {
431591,
},
["Archives d’Azeroth : perchoir de l’Altesse-ailée, site des confins Interdits"] = {
431592,
},
["Archives d’Azeroth : île du Crâne-de-Dragon, site des confins Interdits"] = {
431593,
},
["Archives d’Azeroth : guet d’Igira, site de la grotte de Zaralek"] = {
431594,
},
["Archives d’Azeroth : Œil de Neltharion, site de la grotte de Zaralek"] = {
431595,
},
["Pousser le chariot"] = {
431596,
459047,
459048,
},
["Destruction de vestige radieux"] = {
431597,
431598,
},
["Invocation de compagnons"] = {
431599,
},
["Dynamite !"] = {
431603,
431609,
447288,
},
["[DNT] Unpainted Scenery"] = {
431607,
},
["Pris dans la toile"] = {
431612,
},
["Grant Kill Credit: Interact 1 - Slate [DNT]"] = {
431614,
},
["[DNT] Theater - Painter (RPS)"] = {
431626,
},
["[DNT] Theater - Cancel Painter (RPS)"] = {
431627,
},
["Grant Kill Credit: Interact 2 - Minecart [DNT]"] = {
431628,
},
["[DNT/UNUSED] AICast"] = {
431629,
},
["[DNT] Glitched"] = {
431631,
},
["Grant Kill Credit: Interact 3 - Slate [DNT]"] = {
431632,
},
["Grant Kill Credit: Interact 4 - Dead Creature [DNT]"] = {
431634,
},
["Ruée ombreuse"] = {
431637,
431638,
431660,
},
["Direct brutal"] = {
431639,
451238,
451239,
},
["Grant Kill Credit: Interact 5 - Slate [DNT]"] = {
431642,
},
["Pierre du foyer"] = {
431644,
},
["Grant Kill Credit: Interact 6 - Slate [DNT]"] = {
431646,
},
["Primauté"] = {
431654,
431657,
},
["Grant Kill Credit: Knock on Door E [DNT]"] = {
431661,
},
["Canalisation : magie aquatique sombre vers cible"] = {
431665,
452280,
},
["Void Zone - Loot Chest - Kill Credit and Object Tracker"] = {
431671,
},
["Trille de la triche"] = {
431674,
},
["Phéromones de lucane"] = {
431682,
},
["Phéromones de voltigeur"] = {
431686,
},
["Vocation supérieure"] = {
431687,
},
["Entraves de mornetoile"] = {
431697,
456866,
},
["[DNT] Challenge Arathi Recruit"] = {
431701,
},
["Fouille de l’esprit"] = {
431702,
456748,
},
["Annuler l’incantation : défier la recrue arathie"] = {
431703,
},
["Possibilités infinies"] = {
431709,
1248240,
1248244,
},
["Câble tranchant en soie"] = {
431713,
431714,
},
["Disciple de Nozdormu"] = {
431715,
},
["Fil du destin"] = {
431716,
432895,
432896,
443515,
443519,
443578,
443579,
443580,
443581,
443582,
443590,
454360,
454363,
454398,
454399,
454400,
454401,
},
["[DNT] Credit"] = {
431717,
460776,
462022,
464737,
1240317,
1253823,
1258369,
1266532,
1268776,
1286312,
1287502,
1293676,
},
["Mine rampante invoquée"] = {
431719,
},
["Explosifs chapardés"] = {
431721,
431722,
431723,
431724,
431726,
},
["[DNT] Theater - Carver (RPS)"] = {
431728,
},
["[DNT] Theater - Cancel Carver (RPS)"] = {
431729,
},
["Croisade sacro-sainte"] = {
431730,
461867,
461885,
461926,
},
["Cliffside Complete - Clear All + Despawn [DNT]"] = {
431736,
},
["Tower Complete - Clear All + Despawn [DNT]"] = {
431737,
},
["Riverbed Complete - Clear All + Despawn [DNT]"] = {
431738,
},
["Recrutement…"] = {
431739,
},
["Cape de potentiel infini"] = {
431760,
},
["Sculpture"] = {
431762,
453120,
458980,
},
["Grant Kill Credit: Investigate Cry for Help [DNT]"] = {
431763,
},
["Lancer CTR : Magni protège Dagran"] = {
431764,
1267075,
},
["Canalisation de rets"] = {
431770,
},
["Membres engourdis"] = {
431773,
},
["Create Area Trigger [DNT]"] = {
431780,
431784,
431787,
432066,
432067,
432166,
434703,
452878,
452880,
452886,
457019,
458202,
466711,
467288,
474405,
1215160,
},
["Canon – Test de Nathan"] = {
431782,
},
["11.0 Z1 - Q02 - Accept - Korgran (YGR)"] = {
431786,
},
["Pogne d’écus éveillés de wyrm"] = {
431789,
},
["Feindre la mort permanent (étourdissement, impossible à pister, insensible)"] = {
431790,
441883,
441884,
},
["Temps des courses : Fuite des Flammes infernales"] = {
431798,
},
["Temps des courses : Galop de Glissecroc"] = {
431799,
},
["Temps des courses : Tournée des Tranchantes"] = {
431800,
},
["Temps des courses : Trot de Telaar"] = {
431801,
},
["Temps des courses : Excursion de l’éminence de Tranchépine"] = {
431802,
},
["Temps des courses : Cavalcade d’Auchindoun"] = {
431803,
},
["Temps des courses : Course du donjon de la Tempête"] = {
431804,
},
["Temps des courses : Sprint de Shattrath"] = {
431805,
},
["Temps des courses : Concours d’Ombrelune"] = {
431806,
},
["Temps des courses : Excursion de l’Écodôme"] = {
431807,
},
["Temps des courses : Circuit des Cogneguerres"] = {
431808,
},
["Temps des courses : Sentier de Skettis"] = {
431809,
},
["Temps des courses : Galop des Gangrefosses"] = {
431810,
},
["Cœur éruptif"] = {
431811,
},
["Update Player Phase/Auras and Tracking Quest [DNT]"] = {
431814,
},
["Se pencher"] = {
431815,
1286439,
},
["Apparition d’Ogre rochepoing !"] = {
431817,
432250,
},
["Apparition de brute"] = {
431818,
},
["Prestation"] = {
431819,
},
["Invocation d’un canot de falotier"] = {
431822,
431823,
444969,
444971,
447507,
447509,
447511,
},
["Instructions de voie d’eau"] = {
431824,
},
["Pogne vive d’écus oniriques de wyrm"] = {
431825,
},
["Pièce de moissonneur"] = {
431828,
431830,
431837,
},
["Invocation d’un canot de falotier, réinitialisation"] = {
431831,
442145,
442154,
447524,
447527,
447528,
448059,
448070,
},
["[DNT] Kobold Steals Sack"] = {
431836,
},
["[DNT] Player Appearance Aura - Party Leader"] = {
431838,
},
["Maîtrise du destin"] = {
431840,
431846,
436156,
},
["Cheminement"] = {
431844,
},
["Pimenter la situation"] = {
431847,
},
["[DNT] EAB Spot Transport"] = {
431850,
432641,
432826,
432833,
447263,
},
["Mécanisme de commande principal"] = {
431855,
},
["Panier béant d’écus éveillés d’Aspects"] = {
431857,
},
["Sacoche agitée d’écus éveillés de drake"] = {
431859,
},
["Taupe mécanique imprévisible"] = {
431860,
},
["Immuable"] = {
431864,
},
["[DNT] Summons Ride Skiff"] = {
431866,
441170,
441997,
442049,
442050,
447924,
447925,
},
["Pogne vive d’écus éveillés de wyrm"] = {
431867,
},
["[DNT] Item Purchase Check"] = {
431869,
},
["Invocation de Faerin"] = {
431871,
439068,
},
["Temporalité"] = {
431872,
431873,
},
["Tempo doublé"] = {
431874,
460688,
},
["[DNT] 11.0 Z1 - Theater - Award Participation to Target - 1 (RPS)"] = {
431877,
},
["[DNT] Void Zone - Grant Experience - Kill Creature - T0"] = {
431878,
},
["[DNT] Void Zone - Grant Experience - Kill Creature - T1"] = {
431879,
},
["[DNT] Void Zone - Grant Experience - Kill Creature - T2"] = {
431880,
},
["Copieux élan"] = {
431881,
},
["[DNT] Starter Pirate Gear - Consumable"] = {
431882,
},
["[DNT] Blunted Weapons Collected"] = {
431889,
},
["[DNT] Theater - Weapon Collector (RPS)"] = {
431890,
},
["[DNT] Theater - Cancel Weapon Collector (RPS)"] = {
431891,
},
["Flammeclé inférieure"] = {
431892,
436047,
436048,
},
["Transport de Brassecendre"] = {
431895,
437165,
},
["Cri de chahut"] = {
431896,
431897,
452418,
},
["Jet de Brassecendre"] = {
431902,
431906,
},
["Flair"] = {
431908,
431909,
431922,
431959,
431961,
431967,
432025,
432482,
432485,
432488,
432516,
432517,
432518,
432523,
432578,
432583,
432612,
432614,
432617,
432618,
432653,
432654,
432657,
432659,
432660,
432666,
432667,
432792,
433227,
433228,
433270,
449473,
462622,
462677,
462678,
463026,
463027,
463028,
463029,
463030,
463031,
463032,
463033,
463034,
463035,
463036,
463037,
463038,
463039,
1287178,
1295428,
},
["Blessure critique"] = {
431918,
},
["Détection de transcendance"] = {
431920,
},
["[DNT] Barrel Explosion - On Hit"] = {
431923,
},
["Désencirement"] = {
431924,
},
["Quest Objective Push [DNT]"] = {
431928,
431956,
},
["Convoy move Timer [DNT]"] = {
431929,
431955,
},
["[DNT] Trigger Faerin and Anduin to Despawn"] = {
431933,
},
["Désengagement entoilé"] = {
431934,
431935,
},
["Bénédiction du falotier"] = {
431936,
431937,
431963,
},
["[DNT] Pirate Double Jump - Lock Player Jump Action - Ground Cancel"] = {
431938,
},
["[DNT] Barrel Roll - Cancel"] = {
431940,
},
["[DNT] Barrel Roll - Area Trigger Collider"] = {
431943,
},
["Rituel diabolique : suzerain"] = {
431944,
},
["Clients chahuteurs"] = {
431948,
},
["Parasol délicat en soie"] = {
431949,
},
["Soins du falotier"] = {
431953,
},
["À bout de souffle"] = {
431958,
},
["Appel d’ouvriers"] = {
431960,
449072,
458271,
},
["Cire volante"] = {
431968,
431997,
432000,
},
["Flacon"] = {
431970,
},
["[DNT] Win BULL-E"] = {
431976,
},
["[DNT] Win Barrels o' Fun"] = {
431977,
},
["Détecteur de chariot de mine"] = {
431978,
},
["Phase Out"] = {
431979,
},
["Ping de zone proche"] = {
431983,
},
["Convergence temporelle"] = {
431984,
431991,
},
["[DNT] Theater - Set Striker (RPS)"] = {
431986,
},
["[DNT] 11.0 Z1 - Theater - Award Participation - 10 (RPS)"] = {
431987,
},
["[DNT] Theater - Cancel Striker (RPS)"] = {
431988,
},
["Phase Out (Delay Trigger)"] = {
431989,
},
["Rose des vents"] = {
431992,
},
["Parasol jade délicat"] = {
431994,
},
["Parasol cramoisi délicat"] = {
431998,
},
["Parasol ébène délicat"] = {
432001,
},
["Occasion en or"] = {
432004,
},
["Granules d’accélération"] = {
432008,
432060,
432061,
432101,
},
["Ping de zone proche (2)"] = {
432010,
},
["Fragment de carapace"] = {
432026,
},
["Croc brutal"] = {
432028,
},
["Croc à venin"] = {
432030,
1254032,
},
["Sang avide"] = {
432031,
433662,
},
["Entaille menaçante"] = {
432035,
432036,
},
["Guérison brûle-bougie"] = {
432037,
432038,
},
["Lire le livre"] = {
432040,
},
["Temps des courses : Courbe du cap du Forban"] = {
432043,
},
["Temps des courses : Course de Coiffedague"] = {
432044,
},
["Temps des courses : Murmure de la rivière Noire"] = {
432045,
},
["Temps des courses : Zéphyr de Zul’Drak"] = {
432046,
},
["Horaires de la course : Périple des concepteurs"] = {
432047,
},
["Temps des courses : Chahut du Chant de cristal"] = {
432048,
},
["Temps des courses : Déambulation à la Désolation des Dragons"] = {
432049,
},
["Temps des courses : Sortie de la citadelle"] = {
432050,
},
["Temps des courses : Départ de Sholazar"] = {
432051,
},
["Temps des courses : Balade géothermale"] = {
432052,
},
["Faerin – Aura d’apparition"] = {
432053,
},
["Temps des courses : Envolée de Gundrak"] = {
432054,
},
["Temps des courses : Franchissement de Frimarra"] = {
432055,
},
["[DNT] Void Zone - Creature Control - Aura - Rare Tracker"] = {
432057,
},
["Brûlure de lueur de bougie"] = {
432059,
456263,
},
["Chaleur intensifiée"] = {
432065,
},
["Gelée contaminante"] = {
432073,
432074,
},
["[DNT] Whizbang Kill Credit"] = {
432081,
},
["[DNT] 10.2 - Weekly Seed Wrapper Quest Flagger"] = {
432102,
},
["Bon arrosage"] = {
432103,
},
["[DNT] - Seedbloom Grant Spell"] = {
432104,
},
["[DNT] Creature Storm Aura"] = {
432107,
},
["[DNT] Hold Picket Sign - Right Arm"] = {
432108,
},
["[DNT] Creature Storm Aura Kill"] = {
432110,
},
["[DNT] Hold Picket Sign - Left Arm"] = {
432111,
},
["[DNT] Creature Storm Fly"] = {
432112,
},
["Singularité cosmique"] = {
432117,
439680,
439683,
447504,
},
["Croc brouilleur"] = {
432118,
444260,
},
["Apparence diffuse"] = {
432119,
},
["Enchaînement pernicieux"] = {
432120,
432220,
},
["Lancer de roche mère"] = {
432121,
432122,
},
["10.2.5 HSAnn - HS Minion  - Transform - Ancient of Lore"] = {
432123,
},
["Sécrétion toxique"] = {
432124,
442621,
},
["10.2.5 HSAnn - HS Minion  - Transform - Baron Geddon"] = {
432126,
},
["Carapace envenimée"] = {
432127,
449896,
},
["10.2.5 HSAnn - HS Spell  - Buff - Blessing of Kings"] = {
432128,
},
["Rets éruptifs"] = {
432130,
432132,
432161,
433843,
433844,
433845,
},
["Rempart brûle-bougie"] = {
432131,
432133,
},
["Direct entoilé"] = {
432136,
},
["Entaille algide"] = {
432141,
},
["Entaille venimeuse"] = {
432142,
1303443,
1308546,
},
["Dragonriding: AdvFlyFlapUp - Mounted (One-Shot) [DNT]"] = {
432157,
},
["Dragonriding: AdvFlyDown (+AdvFlyDownEnd) - Mounted [DNT]"] = {
432158,
},
["Alarme"] = {
432159,
1248717,
},
["Event if Ch3 Q05a/b Both Accepted [DNT]"] = {
432169,
},
["Chevauchons"] = {
432170,
},
["Désistement"] = {
432172,
},
["Ordres aux troupes"] = {
432173,
},
["Mark Target (DNT)"] = {
432174,
432175,
},
["Carrying A Box [DNT]"] = {
432176,
},
["Lancer de Brassecendre"] = {
432179,
432182,
432183,
434573,
434704,
434706,
434707,
450393,
},
["Dragonriding: AdvFlyRollEnd >AdvFlyDown (+AdvFlyDownEnd) - Mounted [DNT]"] = {
432184,
},
["Miel chaud"] = {
432186,
432194,
432196,
},
["Unwanted Heroes Personal Phase [DNT]"] = {
432188,
},
["Channel Void Bubble [DNT]"] = {
432192,
432200,
432201,
465601,
},
["Vomissement flamboyant"] = {
432198,
432203,
},
["Horticulture harmonieuse"] = {
432204,
},
["[DNT] Pick Up Loot Animation"] = {
432221,
},
["[DNT] Standing Still With Cane"] = {
432224,
},
["Volée de venin"] = {
432227,
433841,
449031,
458104,
458369,
1291480,
1291482,
1291483,
1305396,
1317258,
},
["[DNT] Killed a Lynchpin"] = {
432230,
},
["Libérer le soigneur du monument"] = {
432244,
},
["Appeler Brann"] = {
432245,
433122,
440350,
440351,
},
["Sur un chariot"] = {
432247,
432253,
},
["Voie de la prison primordiale"] = {
432254,
},
["Voie de l’héritage amer"] = {
432257,
},
["Voie du Rêve brûlant"] = {
432258,
},
["[DNT] Pirate Recovery Aura"] = {
432267,
},
["[DNT] Wheelchair"] = {
432278,
432279,
},
["[DNT] Wheels"] = {
432280,
},
["[DNT] Cancel Wheelchair"] = {
432282,
},
["[DNT] Wheelchair Moving"] = {
432283,
},
["[DNT] Wheelchair Still"] = {
432284,
},
["High Speaker Guard Ping [DNT]"] = {
432285,
},
["[DNT] Standing + Talking With Cane"] = {
432287,
},
["Whizbang Area Trigger"] = {
432307,
},
["Whizbang Track Taplist and Kill Credit"] = {
432309,
},
["[DNT] Cane Standing"] = {
432311,
},
["Excellent sens de l’observation"] = {
432313,
},
["Carrying Crate [DNT]"] = {
432316,
432319,
435275,
436812,
464262,
1216926,
1297047,
},
["Channel: Lava Orb (Above Head - Omni) [DNT]"] = {
432318,
},
["[DNT] Adventurer Class Double Jump Visuals HARDCODED"] = {
432320,
},
["[DNT] Cane Walking"] = {
432321,
},
["[DNT] Cane"] = {
432322,
},
["[DNT] Creature - Attack Cooldown"] = {
432327,
},
["Guardian Brinthe Ping [DNT]"] = {
432331,
},
["Chantefer blessée"] = {
432335,
432358,
},
["Repas d’ouvrier"] = {
432341,
},
["[DNT] Periodic Scaling Summons"] = {
432343,
432344,
432345,
432346,
1288017,
1288019,
1288022,
1288023,
1288025,
1288026,
},
["Arsenal : Quel’Serrar, lames nées-du-ciel"] = {
432347,
},
["Teleport Cosmetic [DNT]"] = {
432349,
},
["Passer à la dernière étape du scénario"] = {
432350,
},
["Ping de brasero"] = {
432354,
432390,
440891,
440932,
},
["Azeek on Shoulder [DNT]"] = {
432355,
},
["Teleport Cosmetic to Shoulder [DNT]"] = {
432357,
},
["Vestige énorme"] = {
432359,
432361,
432621,
432622,
443119,
443120,
443178,
},
["Nettoyer L"] = {
432381,
},
["Nettoyer M"] = {
432382,
},
["Brasero ardent"] = {
432391,
432392,
432397,
432398,
},
["[DNT] Convince Actor 01A"] = {
432395,
},
["[DNT] Convince Actor 02A"] = {
432396,
},
["[DNT] Theater - Cancel Actors Dispute (RPS)"] = {
432399,
},
["[DNT] Convince Actor 02B"] = {
432400,
},
["[DNT] Convince Actor 02C"] = {
432401,
},
["Esprits classiques"] = {
432404,
},
["Concentration spirituelle"] = {
432405,
},
["Morsure d’immobilisation"] = {
432406,
},
["10.2.5 HSAnn - HS Spell  - Attack - Arcane Shot"] = {
432408,
},
["[DNT] Convince Actor 02D"] = {
432409,
},
["[DNT] Convince Actor 01B"] = {
432410,
},
["[DNT] Convince Actor 01C"] = {
432411,
},
["[DNT] Convince Actor 01D"] = {
432412,
},
["Toile cinglante"] = {
432414,
},
["Coup traître"] = {
432416,
},
["[DNT] Life Beam"] = {
432418,
},
["Flacon vicieux"] = {
432429,
},
["Enchaînement cruel"] = {
432432,
},
["[DNT] Void Zone - Grant Experience - Kill Creature - T2 - Rare Elite"] = {
432436,
},
["Terreur incendiaire"] = {
432437,
432438,
432441,
433360,
1249422,
1316407,
1316408,
1316409,
1316857,
},
["Graine stygienne"] = {
432448,
432454,
},
["Œufs nérubiens"] = {
432451,
459303,
},
["[DNT] Remove a Poster"] = {
432453,
},
["Tapis volant noble"] = {
432455,
},
["Eaux qui démangent"] = {
432458,
},
["Vengeur destructeur"] = {
432460,
},
["10.2.5 HSAnn - HS Spell  - Buff - Preparation"] = {
432464,
},
["10.2.5 HSAnn - HS Spell  - Buff - Jive Insect"] = {
432469,
},
["Combiner les moitiés de clé"] = {
432471,
},
["Grâce salvatrice"] = {
432475,
},
["[DNT] Read Message"] = {
432476,
},
["[DNT] Create Message"] = {
432477,
},
["Supplantation de l’Armement sacré"] = {
432478,
1289922,
1289943,
},
["Event to spawn mage [DNT]"] = {
432481,
436282,
},
["Mage Arrival [DNT]"] = {
432483,
},
["[DNT] Ping Guardian Alleria"] = {
432489,
443000,
},
["Hache incandescente"] = {
432490,
432493,
432751,
432752,
432753,
432754,
432755,
432756,
1256549,
},
["Déguisement de canard"] = {
432494,
434348,
436280,
437723,
437729,
437731,
437735,
437736,
437738,
1292630,
},
["Flacon vicieux de fureur manifestée"] = {
432497,
},
["10.2.5 HSAnn - Table - Stool - Aura"] = {
432498,
},
["Trigger RTC and apply Combat Phase [DNT]"] = {
432500,
},
["Naaru Cosmetic [DNT]"] = {
432501,
},
["Vol à l’étranger"] = {
432503,
},
["Redresser la plante"] = {
432504,
432505,
},
["Jambières de la mer"] = {
432519,
},
["Barrière ombreuse"] = {
432520,
432522,
1249714,
1251612,
},
["10.2 Dream - World Boss- Aurostor - Push Loot on WQ Complete [DNT] - UNUSED"] = {
432521,
},
["[DNT] Change Name"] = {
432524,
},
["[DNT] Actor Dispute Delay 01B"] = {
432533,
},
["[DNT] Actor Dispute Resolved 01"] = {
432534,
},
["[DNT] Actor Dispute Resolved 02"] = {
432535,
},
["[DNT] Actor Dispute Delay 02B"] = {
432536,
},
["Jeter la camelote"] = {
432540,
},
["Chausse-trapes explosives"] = {
432541,
432542,
432544,
432758,
432759,
432761,
432762,
432763,
432764,
440628,
440629,
450015,
450024,
450026,
450027,
450028,
450029,
450030,
450032,
450033,
450035,
},
["[DNT] Despawn Channel Target"] = {
432543,
},
["Cultist Death [DNT]"] = {
432545,
},
["Disparition dans l’ombre"] = {
432547,
432765,
432766,
432767,
},
["[DNT] Name/Title Override - Aspects"] = {
432548,
432552,
432554,
432556,
432557,
432560,
},
["Paon azur majestueux"] = {
432558,
},
["Silex et amadou"] = {
432561,
1272120,
},
["Paon d’éclat du soleil"] = {
432562,
},
["Fureur manifestée"] = {
432563,
},
["Paon du crépuscule étoilé"] = {
432564,
},
["Grêle noire"] = {
432565,
432603,
432606,
},
["Barrière sous-marine"] = {
432566,
432570,
},
["Aucune tâche"] = {
432567,
432683,
},
["Salve du chaos"] = {
432569,
432592,
432596,
},
["[DNT] Return"] = {
432572,
},
["Rage dissipée"] = {
432574,
},
["Salle d’attente"] = {
432575,
},
["Guardian Ping [DNT]"] = {
432584,
432587,
432588,
1215187,
1215188,
1215189,
1215190,
1215191,
1215192,
},
["Chevaucher Flairan"] = {
432590,
432591,
},
["Élimination de chair à canon"] = {
432593,
},
["Faëmorphe"] = {
432594,
432768,
432769,
432770,
448906,
},
["Dig Visual: Urn (Sm)"] = {
432599,
},
["[DNT] Kill Credit - Golden Egg"] = {
432604,
},
["Trotte-bois argileux"] = {
432610,
},
["Courroux infini"] = {
432615,
452244,
},
["Contribuer au vestige énorme"] = {
432623,
432632,
},
["Verdict unanime"] = {
432626,
432629,
},
["Cieux judicieux"] = {
432630,
},
["Hors combat"] = {
432631,
1247606,
},
["[DNT] Start RP"] = {
432634,
433370,
1223683,
1223684,
1224069,
1224071,
1254315,
1254316,
1271659,
1271664,
1271665,
1272156,
1279345,
1279346,
},
["[DNT] Lukou Visual"] = {
432635,
},
["[DNT] Lukou Transport Aura"] = {
432636,
},
["[DNT] Throw Rotten Apple"] = {
432649,
},
["En proie à la terreur"] = {
432663,
466943,
466945,
},
["[DNT] Weaver Rep Turn-In"] = {
432669,
434577,
434583,
434804,
434805,
434806,
434807,
},
["Invocation de bouche-rasoir"] = {
432670,
},
["Cosmetic Transform [DNT]"] = {
432672,
437483,
438307,
438314,
},
["Fauchage du butin"] = {
432673,
},
["Invocation de pillard"] = {
432676,
432677,
},
["Excavation de repli"] = {
432678,
},
["Fouille des vestiges"] = {
432684,
432780,
},
["Intelligence des arcanes"] = {
432778,
},
["Art démoniaque : mère du chaos"] = {
432794,
},
["Art démoniaque : seigneur des abîmes"] = {
432795,
},
["Solidarité"] = {
432802,
},
["Sergent périodique"] = {
432803,
},
["Mise en garde"] = {
432804,
},
["Training Spell - Kill Credit"] = {
432808,
},
["Sort d’entraînement : lancer la conversation"] = {
432809,
},
["Frappe tactique"] = {
432813,
439147,
439148,
439149,
},
["Rituel diabolique : mère du chaos"] = {
432815,
},
["Rituel diabolique : seigneur des abîmes"] = {
432816,
},
["Test de catégorie d’alchimie"] = {
432817,
},
["Visual: Faerin Channeled shield"] = {
432819,
},
["Embuscade de requin Tell"] = {
432820,
432823,
432853,
},
["Résolution partagée"] = {
432821,
},
["Mépris du mal"] = {
432834,
1265541,
},
["Idole de la volonté finale"] = {
432842,
458053,
459028,
459029,
459033,
459034,
459038,
459039,
},
["Nelle"] = {
432844,
},
["Ping: Foreman's office found [DNT]"] = {
432849,
},
["Sort d’entraînement : aura visible"] = {
432850,
},
["Sort d’entraînement : aura invisible"] = {
432851,
},
["Sort d’entraînement : doubles effets"] = {
432852,
},
["Éclats noirs"] = {
432854,
432855,
432856,
},
["Jeter des fleurs"] = {
432857,
432859,
},
["[DNT] On Throw Flowers"] = {
432858,
},
["[DNT] Theater - Cancel Throw Flowers (RPS)"] = {
432860,
},
["Grant Kill Credit: Office object investigated [DNT]"] = {
432861,
},
["Rempart des faibles"] = {
432868,
432870,
432874,
432905,
432953,
448352,
448354,
448370,
},
["10.2.5 HSAnn Send Mailer"] = {
432869,
},
["Chant profond"] = {
432871,
},
["Bassin de gelée"] = {
432875,
432910,
432913,
436856,
436868,
},
["Orbe de Sang noir"] = {
432876,
443029,
443030,
443041,
},
["Préparation de chaudron de flacon algari"] = {
432877,
432878,
432879,
},
["Dig Visual: Jaw Bone (Med)"] = {
432880,
},
["Dig Visual: Tuskarr Figurine (Lg)"] = {
432881,
},
["Dig Visual: Tuskarr Box (Sm)"] = {
432882,
},
["Dig Visual: Tuskarr Dummy (Med)"] = {
432883,
},
["Fenêtre de construction : chaudron de flacon algari"] = {
432884,
},
["Dig Visual: Statue Foot (Lg)"] = {
432885,
},
["[DNT] Ping Arathi Captive"] = {
432886,
},
["Dig Visual: Smith Hammer (Med)"] = {
432887,
},
["Rosiptère"] = {
432888,
},
["Dig Visual: Djaradin Jar (Sm)"] = {
432889,
},
["Dig Visual: Djaradin Tablet (Lg)"] = {
432890,
},
["Algari Flask Cauldron Tracker (DNT)"] = {
432893,
432894,
},
["[DNT] Summon Guardians: Magni & Dagran"] = {
432900,
},
["Ténèbres visqueuses"] = {
432909,
441216,
441222,
441289,
443150,
447146,
459961,
},
["Aura de Dieu très ancien"] = {
432918,
},
["Résonance de Chant profond"] = {
432926,
432928,
},
["Carry Egg basket [DNT]"] = {
432927,
441480,
},
["Create Flask of Tempered Aggression (DNT)"] = {
432930,
432937,
432944,
},
["Create Flask of Tempered Swiftness (DNT)"] = {
432931,
432938,
432945,
},
["Create Flask of Tempered Versatility (DNT)"] = {
432932,
432939,
432946,
},
["Create Flask of Tempered Mastery (DNT)"] = {
432933,
432940,
432947,
},
["Create Flask of Alchemical Chaos (DNT)"] = {
432934,
432941,
432948,
},
["Create Flask of Rampant Toxicity (DNT)"] = {
432935,
432942,
432949,
},
["Create Flask of Saving Graces (DNT)"] = {
432936,
432943,
432950,
},
["Grimoire de l’observateur antique"] = {
432954,
},
["Sauvetage de personnage terrestre blessé"] = {
432955,
},
["[DNT] Kevo ya Siti's Empowerment"] = {
432956,
432983,
},
["Drew's Test Reverse Cone"] = {
432958,
432961,
},
["Chaudron de flacon algari"] = {
432962,
},
["Chaudron de potion algarie"] = {
432963,
},
["Cri d’alerte strident"] = {
432967,
},
["Fente phasique"] = {
432969,
435403,
435410,
446819,
},
["Prayer Visual [DNT]"] = {
432970,
},
["Crachat révoltant"] = {
432982,
439177,
},
["Gunked! [DNT]"] = {
432986,
},
["Charge incessante"] = {
432990,
442221,
442264,
},
["Relique profilée"] = {
432994,
439688,
439732,
440951,
459121,
459122,
459123,
459124,
459125,
459126,
459127,
459128,
459129,
459130,
459131,
459132,
},
["[DNT] Activate Keg Taps"] = {
432996,
},
["[DNT] Deactivate Keg Taps"] = {
432997,
},
["Éclair pestilentiel"] = {
432998,
},
["Frappe de suivi"] = {
433003,
},
["[DNT]End Fight"] = {
433004,
433005,
467189,
467190,
},
["Bénédiction de la forge"] = {
433011,
434132,
434255,
},
["Téléportation d’Amirdrassil vers Hurlevent"] = {
433012,
},
["Assurance bénie"] = {
433015,
433019,
},
["Siphon de souffle"] = {
433016,
433027,
},
["Téléportation d’Amirdrassil vers Hyjal"] = {
433017,
},
["Portail vers le mont Hyjal"] = {
433018,
},
["Téléportation vers Sombrivage"] = {
433020,
},
["Téléportation d’Amirdrassil vers Sombrivage"] = {
433021,
433022,
},
["Portail vers Sombrivage"] = {
433023,
},
["Téléportation d’Amirdrassil vers Val’sharah"] = {
433024,
},
["Brouillard épais"] = {
433026,
},
["[DNT] Safe Landing + Movement Slow"] = {
433032,
},
["[DNT] On Actor Dispute"] = {
433034,
},
["[DNT] Theater - Cancel Actor Dispute (RPS)"] = {
433035,
},
["[DNT] Void Zone Quest Step Complete"] = {
433036,
},
["Téléportation de Sombrivage vers Bel’ameth"] = {
433037,
444643,
},
["Portail vers Bel’ameth"] = {
433038,
433049,
433056,
433175,
433911,
444644,
444649,
444655,
444658,
444663,
1252942,
},
["[DNT] Large Site - Pick Stones - Rock Visual"] = {
433039,
},
["Pas d’illusion"] = {
433040,
444915,
444920,
},
["Illusion blafarde"] = {
433041,
444928,
},
["Téléportation de Hyjal vers Bel’ameth"] = {
433050,
444646,
},
["Fin nécrotique"] = {
433054,
433057,
445252,
445255,
},
["Téléportation de Val’sharah vers Bel’ameth"] = {
433055,
444654,
},
["Sac à dos rempli de cailloux"] = {
433061,
},
["Cancel Rock Backpack [DNT]"] = {
433062,
},
["Erreur de mélange"] = {
433063,
},
["Ça poisse !"] = {
433068,
433647,
453243,
453254,
453426,
},
["Carry Ribbon [DNT]"] = {
433069,
},
["Fishing (Blue Fishing Pole + Azsuna Bobber) [DNT]"] = {
433070,
},
["Hearthstone victoire"] = {
433071,
},
["Quelque chose ne va pas"] = {
433072,
433648,
},
["Fishing (Blue Fishing Pole + Suramar Bobber) [DNT]"] = {
433073,
},
["Hearthstone défaite"] = {
433074,
},
["Fishing (Bamboo Fishing Pole + Valsharah Bobber) [DNT]"] = {
433075,
},
["Grimoire du tyran infâme"] = {
433076,
},
["Grimoire du tyran ragesang"] = {
433077,
},
["Grimoire du tyran gangrebrute"] = {
433081,
},
["Grimoire du tyran du Néant"] = {
433083,
},
["Caneton ravissant"] = {
433085,
},
["Courage concocté"] = {
433087,
},
["10.2.5 HSAnn - HS Minion  - Transform - Ragnaros"] = {
433092,
},
["[DNT] Highlight Aura"] = {
433093,
1268725,
},
["Beillatrice"] = {
433098,
},
["Putride"] = {
433099,
433649,
},
["10.2.5 HSAnn - HS Minion  - Transform - Abomination"] = {
433101,
},
["10.2.5 HSAnn - HS Minion  - Deathrattle - Abomination"] = {
433103,
},
["Conseil divin"] = {
433106,
433807,
433808,
460822,
1228455,
1310389,
},
["[DNT] Character Fix"] = {
433108,
},
["Bénédiction de Jani"] = {
433109,
},
["Point d’apparition"] = {
433110,
1248809,
},
["Canaliser l’œil"] = {
433111,
433487,
433489,
433491,
433494,
433497,
},
["Cliquer sur l’œil"] = {
433112,
},
["Porteur de la Flamme"] = {
433114,
466730,
466731,
466733,
467320,
467324,
467325,
1237817,
},
["[DNT] Ping Arathi Area Trigger Holder"] = {
433118,
1224482,
1263290,
},
["[DNT] Teleport: Skip Scenario"] = {
433119,
},
["Rope Visual [DNT]"] = {
433121,
457576,
463436,
463553,
1253490,
},
["Minor Finds - Artifact Loot Controller [DNT]"] = {
433125,
},
["10.2.5 HSAnn - HS Minion  - Transform - Scarlet Crusader"] = {
433127,
},
["Ping: Interrupt [DNT]"] = {
433129,
},
["Grant Kill Credit: conversation heard [DNT]"] = {
433130,
},
["[DNT] Interjection Override Aura"] = {
433131,
},
["Les laisser finir"] = {
433132,
},
["Intervenir"] = {
433133,
},
["10.2.5 HSAnn - HS Minion  - Divine Shield"] = {
433134,
},
["[DNT] Finish Investigating pt. 2"] = {
433136,
},
["[DNT] Finish Investigating pt. 1"] = {
433137,
},
["10.2.5 HSAnn - HS Minion  - Transform - Alleycat"] = {
433138,
},
["Ping: outbreak started [DNT]"] = {
433139,
},
["Grant Kill Credit: magni dagran retreated [DNT]"] = {
433140,
},
["[DNT] Delayed kill credit: magni & dagran retreat"] = {
433141,
},
["[DNT] MDD post-scene teleport"] = {
433142,
},
["[DNT] Attach investigation area trigger"] = {
433143,
},
["[DNT] Guardian Ping + Root w/anim + Remove leash"] = {
433145,
},
["[DNT] Fog Aura"] = {
433148,
},
["[DNT] Magni's Mystery Blast"] = {
433149,
},
["10.2.5 HSAnn - HS Minion  - Transform - Tabby Cat"] = {
433150,
},
["Lancer la carte non collectionnable"] = {
433151,
},
["Grant Kill Credit: Clue Slate 01 [DNT]"] = {
433153,
},
["Grant Kill Credit: Clue Slate 02 [DNT]"] = {
433154,
},
["Grant Kill Credit: Clue Slate 03 [DNT]"] = {
433155,
},
["Grant Kill Credit: Clue Slate 04 [DNT]"] = {
433156,
},
["Grant Kill Credit: Clue Slate 05 [DNT]"] = {
433157,
},
["Grant Kill Credit: Clue Slate 06 [DNT]"] = {
433158,
},
["Grant Kill Credit: Clue Slate 07 [DNT]"] = {
433159,
},
["Grant Kill Credit: Clue Slate 08 [DNT]"] = {
433160,
},
["Grant Kill Credit: Foreman scroll Found (any) [DNT]"] = {
433161,
},
["[DNT] Taelloch Cave COMBAT PHASE aura"] = {
433162,
},
["Ping: Blockage inspected [DNT]"] = {
433163,
},
["[DNT] blockage destroyed"] = {
433164,
},
["Grant Kill Credit: Memory viewed [DNT]"] = {
433165,
},
["[DNT] Timeline Scene: The Foreman's Memory"] = {
433166,
},
["Grant Kill Credit: gem examined [DNT]"] = {
433167,
},
["Ping: Q8 accepted [DNT]"] = {
433168,
},
["Comme un poisson dans l’eau"] = {
433170,
433650,
},
["Téléportation d’Amirdrassil vers Pennelune"] = {
433171,
},
["Portail vers le bastion de Pennelune"] = {
433173,
},
["Téléportation de Pennelune vers Bel’ameth"] = {
433174,
444662,
},
["Lance-flammes sacré"] = {
433176,
},
["Minerai pillé"] = {
433179,
},
["Examiner l’éclaireur"] = {
433181,
},
["Débordement de potion"] = {
433187,
},
["Débordement de flacon"] = {
433188,
},
["10.2.5 HSAnn - HS Minion  - Transform - Cairne Bloodhoof"] = {
433192,
},
["10.2.5 HSAnn - HS Minion  - Transform - Baine Bloodhoof"] = {
433193,
},
["Carte de Hearthstone : Croisée écarlate"] = {
433197,
},
["Sombreflux"] = {
433198,
433691,
442657,
448225,
466926,
466937,
467328,
467335,
1225399,
1230931,
1253569,
1258788,
1269636,
1279519,
1286883,
},
["Rayon dangereux"] = {
433200,
442528,
462892,
462898,
462922,
},
["[DNT] Quest - Kill Credit - Picked Up - Item"] = {
433201,
},
["Carte de Hearthstone : Mot de l’ombre, Ruine"] = {
433202,
},
["[DNT] Quest - Kill Credit - Picked Up - Spell"] = {
433203,
},
["[DNT] Theater - Builder (RPS)"] = {
433218,
},
["[DNT] Theater - Cancel Builder (RPS)"] = {
433222,
},
["Aura visible"] = {
433223,
},
["Aura invisible"] = {
433229,
},
["Débordement de flasque"] = {
433230,
},
["Conversation/Kill Credit"] = {
433231,
},
["Destruction de stalactite"] = {
433236,
433238,
433260,
},
["[DNT] Darkness wave"] = {
433241,
433276,
},
["Rubble Credit [DNT]"] = {
433242,
},
["Invocation de Noctegriffe"] = {
433243,
433247,
},
["Explosion de chariot de mine"] = {
433245,
},
["[DNT] Scenario Aura"] = {
433250,
},
["Explosion Timer [DNT]"] = {
433258,
433259,
},
["Volonté de la machine"] = {
433261,
},
["[DNT] Combat Phase - Aura"] = {
433262,
},
["Kuldas Channel [DNT]"] = {
433266,
},
["[DNT] Rocket Item"] = {
433268,
},
["[DNT] Rocket Item - Jump Charge"] = {
433269,
},
["[DNT] Rocket Item - Jump Charge - Land - Eject Passengers"] = {
433272,
},
["[DNT] Darkness wave visual"] = {
433277,
},
["Face à la cible"] = {
433280,
},
["Tortue bleue de bataille sauvage"] = {
433281,
},
["Coup de nourriture"] = {
433286,
},
["Spider Kill Credit [DNT]"] = {
433289,
},
["Nebb and Snubjaw Conversation [DNT]"] = {
433291,
},
["Préparation de chaudron de potion algarie"] = {
433292,
433293,
433294,
},
["Fenêtre de construction : chaudron de potion algarie"] = {
433295,
},
["Algari Potion Cauldron Tracker (DNT)"] = {
433296,
433297,
},
["Carte de Hearthstone : Yéti noroît"] = {
433298,
},
["Carte de Hearthstone : Chat de gouttière"] = {
433299,
},
["Carte de Hearthstone : Sylvenier du Bosquet"] = {
433300,
},
["Infestation de parasite"] = {
433301,
},
["Carte de Hearthstone : Abomination"] = {
433302,
},
["Carte de Hearthstone : Golem arcanique"] = {
433303,
},
["Carte de Hearthstone : Ancien du savoir"] = {
433304,
},
["Carte de Hearthstone : Lardeur"] = {
433305,
},
["Carte de Hearthstone : Baron Geddon"] = {
433306,
},
["Carte de Hearthstone : Bénédiction des rois"] = {
433307,
},
["Holding an Egg [DNT]"] = {
433308,
},
["Carte de Hearthstone : Projectiles des Arcanes"] = {
433309,
},
["Carte de Hearthstone : Explosion des Arcanes"] = {
433310,
},
["Carte de Hearthstone : Tir des Arcanes"] = {
433311,
},
["Carte de Hearthstone : Explosion pyrotechnique"] = {
433312,
},
["Carte de Hearthstone : Blizzard"] = {
433313,
},
["Carte de Hearthstone : Piété"] = {
433314,
},
["Carte de Hearthstone : Préparation"] = {
433315,
},
["Carte de Hearthstone : Diablosaure chargé"] = {
433316,
},
["Carte de Hearthstone : Danse, insecte !"] = {
433317,
},
["Not Visible Aura [DNT]"] = {
433318,
},
["Kill Credit and Conversation [DNT]"] = {
433319,
},
["Create Algari Mana Potion (DNT)"] = {
433322,
433332,
433342,
},
["Create Cavedweller's Delight (DNT)"] = {
433323,
433333,
433343,
},
["Create Slumbering Soul Serum (DNT)"] = {
433324,
433334,
433344,
},
["Create Draught of Silent Footfalls (DNT)"] = {
433325,
433335,
433345,
},
["Create Draught of Shocking Revelations (DNT)"] = {
433326,
433336,
433346,
},
["Create Grotesque Vial (DNT)"] = {
433327,
433337,
433347,
},
["Create Potion of Unwavering Focus (DNT)"] = {
433328,
433338,
433348,
},
["Create Frontline Potion (DNT)"] = {
433329,
433339,
433349,
},
["Create Tempered Potion (DNT)"] = {
433330,
433340,
433350,
},
["Create Potion of the Reborn Cheetah (DNT)"] = {
433331,
433341,
433351,
},
["Ensemble : collection lavande de joie du printemps"] = {
433352,
},
["[DNT] Item - Rocket - Land"] = {
433353,
},
["Retour à l’entrée du donjon"] = {
433367,
},
["[DNT] Item - Rocket - Mount"] = {
433372,
},
["[DNT] Item - Rocket - Boost"] = {
433379,
},
["[DNT] Item - Rocket - Boost - Start"] = {
433381,
},
["Mur de piques de nuées"] = {
433382,
433383,
433384,
433385,
},
["[DNT] Item - Rocket - Boost - Gravity"] = {
433386,
},
["[DNT] Bind"] = {
433388,
443315,
443316,
},
["Extraction d’une gemme"] = {
433397,
436521,
1223467,
},
["[DNT] Tutorial Complete"] = {
433399,
},
["Charge de trotteuse"] = {
433403,
433405,
433406,
450194,
450197,
450198,
},
["[DNT] Tracking"] = {
433404,
1245832,
1245944,
},
["Mine de toile"] = {
433409,
433419,
},
["Cri perçant effroyable"] = {
433410,
},
["Kill Credit - Large [DNT]"] = {
433415,
},
["Override Bar [DNT]"] = {
433416,
460465,
472569,
},
["Descendre du freux de la tempête"] = {
433420,
434516,
},
["Mine flottante en soie nérubienne – Longue"] = {
433423,
},
["Invocation de Gryphadin"] = {
433424,
},
["Disparition de toile – 2,5"] = {
433429,
433437,
},
["Toile – 2,5"] = {
433430,
},
["Apparition de marqueur de cadavre"] = {
433431,
},
["Toile – 5"] = {
433435,
453926,
},
["[DNT] Alleria holding blade"] = {
433439,
},
["Toile – 10"] = {
433440,
453944,
},
["Disparition de toile – 10"] = {
433441,
},
["Lancement de toile"] = {
433448,
433449,
433450,
433513,
458982,
459000,
459004,
459006,
459012,
},
["Grimoire de l’observateur foudroyé"] = {
433451,
},
["Grimoire de l’observateur zélé"] = {
433452,
},
["Nérubien"] = {
433453,
433454,
434110,
439808,
441551,
446312,
446315,
449503,
449699,
451030,
452752,
452753,
452763,
453240,
453501,
455388,
455390,
456681,
456683,
464869,
1295497,
},
["Grimoire de l’observateur gavé de mana"] = {
433456,
},
["Grimoire de l’observateur redoutable"] = {
433467,
},
["Grimoire de l’observateur pestiféré"] = {
433468,
},
["Grimoire de l’observateur murmurant"] = {
433469,
},
["[DNT] Revive Teammate - Override"] = {
433470,
},
["[DNT] Revive"] = {
433471,
},
["Lames de phase"] = {
433475,
433517,
433518,
433519,
433869,
433877,
433880,
433897,
434155,
434860,
435143,
442984,
454721,
460161,
464224,
464225,
464227,
464231,
464232,
464233,
1235246,
1235576,
},
["Decor Item Test"] = {
433476,
},
["Teleport to Coreway [DNT]"] = {
433477,
},
["End Scene [DNT]"] = {
433478,
},
["Clic sur l’œil"] = {
433488,
433490,
433492,
433495,
433498,
},
["[DNT] Web Wall - Aura"] = {
433493,
},
["Chevaucher le voltigeur d’évasion"] = {
433496,
},
["Torche pillée"] = {
433500,
436338,
440810,
},
["Morsure de croc"] = {
433509,
},
["Résurrection de membre d’équipage"] = {
433515,
434438,
436758,
},
["[DNT]Give Player Conch Whistle"] = {
433516,
},
["Frost Cosmetic [DNT]"] = {
433525,
},
["Grimoire du regard-noir xorothien"] = {
433532,
},
["Grimoire du regard-noir d’Érédath"] = {
433533,
},
["Grimoire du regard-noir abyssal"] = {
433534,
},
["Grimoire du regard-noir brûlefaille"] = {
433535,
},
["Kneel Working with Nail [DNT]"] = {
433538,
},
["Brushing [DNT]"] = {
433540,
471611,
1301524,
},
["Carte de Hearthstone : Cairne Sabot-de-Sang"] = {
433543,
},
["Cache de vigueur"] = {
433547,
},
["Rite de sanctification"] = {
433550,
433568,
},
["10.2.5 HSAnn - HS Minion  - Transform - Arcane Golem"] = {
433553,
},
["Tirage d’œuf doré"] = {
433555,
433556,
443308,
443463,
},
["10.2.5 HSAnn - HS Minion  - Transform - Hogger"] = {
433557,
},
["Golden Egg Visual"] = {
433561,
},
["Scrit Follower Summon [DNT]"] = {
433562,
},
["Déplacement d’œuf doré"] = {
433563,
443467,
},
["10.2.5 HSAnn - HS Minion  - Battlecry - Grover Tender"] = {
433564,
},
["Nebb Follower Maintain Aura [DNT]"] = {
433566,
},
["Entrée de taupe mécanique"] = {
433567,
},
["10.2.5 HSAnn - HS Minion  - Battlecry - Arcane Golem"] = {
433570,
},
["Rite de supplication"] = {
433583,
433584,
433682,
},
["Éclaboussure !"] = {
433600,
433651,
},
["10.2.5 HSAnn - HS Table - Table Turn Aura"] = {
433601,
},
["Flame Visual"] = {
433602,
},
["Fil de Coup critique"] = {
433609,
443197,
443207,
443216,
452599,
452607,
452615,
463469,
},
["Fil de Hâte"] = {
433610,
443195,
443205,
443214,
452593,
452601,
452609,
452617,
},
["Fil de Ponction"] = {
433611,
443194,
443204,
443213,
452594,
452602,
452610,
452618,
},
["Fil de Maîtrise"] = {
433612,
443193,
443202,
443212,
452595,
452603,
452611,
452619,
},
["Fil de Vitesse"] = {
433613,
443200,
443210,
443220,
452623,
452624,
452625,
452626,
},
["Fil d’Endurance"] = {
433614,
443199,
443209,
443218,
452597,
452605,
452613,
452621,
},
["Fil de Polyvalence"] = {
433615,
443198,
443208,
443217,
452598,
452606,
452614,
452622,
},
["Pour qui sonne le glas"] = {
433618,
},
["Appel de taupe mécanique"] = {
433642,
433643,
435558,
1217905,
1217906,
},
["Ensemble : tenue lavande de joie du printemps"] = {
433644,
},
["Alternate End [DNT]"] = {
433645,
},
["10.2.5 HSAnn - HS Minion  - Transform - Gnoll - Hogger End of Your Turn"] = {
433652,
},
["Trésor pillé"] = {
433659,
436108,
436238,
436250,
},
["10.2.5 HSAnn - HS Minion - Buff - Taunt"] = {
433663,
},
["[DNT] Ozumat"] = {
433664,
},
["10.2.5 HSAnn - HS Minion  - End of Your Turn - Baron Geddon"] = {
433675,
},
["Totem d’eau de Roska"] = {
433676,
},
["[DNT] Clues Kill Credit"] = {
433680,
},
["Saluer"] = {
433684,
454618,
454620,
454649,
466501,
},
["[DNT] Player - Game Starting Aura"] = {
433686,
},
["Cancel Totem Marker Aura [DNT]"] = {
433687,
},
["Shadow Orb Visual"] = {
433690,
},
["Quitter le chariot de mine"] = {
433694,
},
["Despawn Totem Ping [DNT]"] = {
433695,
},
["Minor Find - Totem Area Trigger - Need Excavation Aura [DNT]"] = {
433696,
},
["[DNT] Pages Acquired"] = {
433697,
433698,
},
["10.2.5 HSAnn - HS Spell  - Ragnaros - EndYourTurn"] = {
433701,
},
["Channel: Show-Off (Shadow) [DNT]"] = {
433709,
},
["Trancheterre"] = {
433712,
433714,
433715,
},
["Union avec les Ténèbres"] = {
433716,
},
["Égide de Forgefer"] = {
433720,
434904,
463154,
},
["Eau de source primordiale"] = {
433726,
},
["Couper les toiles"] = {
433727,
433756,
433836,
},
["Eau de source purifiée"] = {
433734,
434218,
},
["[DNT] Eadweard Area"] = {
433735,
},
["Lance-gravité gnome"] = {
433743,
433744,
433783,
433784,
433787,
433789,
433793,
433851,
},
["Essaim perpétuel"] = {
433746,
433747,
433781,
450969,
450981,
1242046,
},
["Croissance protectrice"] = {
433748,
},
["[DNT]Pen Plant Kill Credit"] = {
433750,
},
["Holy Visual [DNT]"] = {
433754,
},
["10.2.5 HSAnn - HS Spell - Arcane Explosion"] = {
433760,
},
["Ambition du traître ressuscitée"] = {
433763,
},
["Gryphon Ride [DNT]"] = {
433764,
433767,
439842,
1312039,
1312041,
},
["Œil de l’essaim"] = {
433765,
433766,
433779,
434408,
435151,
},
["10.2.5 HSAnn - HS Minion  - Battlecry - Ancient of Lore"] = {
433775,
},
["[DNT] 10FX Void Beam, Cosmic -> STATE_OMNI"] = {
433782,
},
["Entaille saisissante"] = {
433785,
},
["Immune to Prey [DNT]"] = {
433788,
},
["Sacoche d’écus éveillés de drake"] = {
433790,
},
["Reese"] = {
433791,
},
["Énergie erratique"] = {
433795,
433796,
433798,
1246224,
},
["Bourse d’écus éveillés de Dragonnet"] = {
433800,
},
["Hap’he"] = {
433802,
},
["[DNT] Play Anduin Struggle RTC"] = {
433812,
},
["Défaite !"] = {
433816,
},
["TEMP [DNT]"] = {
433818,
1217174,
},
["Ensemble : nécessaire de générale forestière-sombre"] = {
433822,
},
["Peau de la terre"] = {
433823,
},
["Givre de source"] = {
433826,
433829,
},
["Huge Shadow Portal Visual"] = {
433833,
},
["Kill Credit and Dummy Ping [DNT]"] = {
433837,
455517,
1225374,
},
["Phase: Kobyss Stealthed"] = {
433838,
},
["Regard des Sentinelles"] = {
433839,
},
["Rituels des flammes"] = {
433846,
},
["Rituels de l’éclair"] = {
433847,
},
["Rituels du métal"] = {
433848,
},
["Test d’angle"] = {
433849,
},
["Sleep Zzz [DNT]"] = {
433852,
},
["Toiles"] = {
433853,
446550,
448567,
453477,
457781,
1266741,
},
["10.2.5 HSAnn - HS Spell  - Attack - Forbidden Words"] = {
433854,
},
["Lightning Strike - Impact [DNT]"] = {
433860,
},
["Ping d’aggro"] = {
433867,
433893,
},
["Currency Drop [DNT]"] = {
433870,
},
["Currency Award [DNT]"] = {
433872,
},
["Crystal Cover Just for Spell FX [DNT]"] = {
433876,
},
["Technique de compagnon"] = {
433878,
},
["Vitesse supérieure !"] = {
433881,
},
["10.2.5 HSAnn - HS Spell  - Attack - Shadow Word: Ruin"] = {
433886,
},
["Éclair infernal"] = {
433891,
434506,
},
["Frappe vampirique"] = {
433895,
433899,
433901,
434422,
434674,
445669,
},
["Excoriation"] = {
433896,
439632,
},
["10.2.5 HSAnn - HS Spell  - Attack - Pyroblast"] = {
433902,
},
["Soulèvement de chat"] = {
433904,
440657,
440659,
440660,
472374,
},
["Volonté du prophète"] = {
433905,
},
["[DNT] Summon Cat"] = {
433906,
},
["Téléportation de Hurlevent vers Bel’ameth"] = {
433910,
444656,
},
["Téléportation : chemin du Rêve"] = {
433913,
},
["Téléportation : Amirdrassil"] = {
433914,
},
["[DNT] Get Thread"] = {
433916,
439862,
},
["[DNT] Kuldas Machine Speaker Ritual - Cosmetic Channel"] = {
433923,
},
["Warlock Visual [DNT]"] = {
433926,
},
["WAMarteau (peut être interrompu) – À genoux – 01"] = {
433927,
},
["Moonwell Prayer [DNT]"] = {
433929,
},
["Tir de barrage instable"] = {
433930,
434021,
434022,
434070,
434071,
434072,
},
["Nature Beam [DNT]"] = {
433933,
},
["Transformation récente"] = {
433934,
433981,
434493,
},
["Reading [DNT]"] = {
433937,
},
["[DNT] Play Restore the Flame RTC"] = {
433941,
},
["Petit gobelet draconique"] = {
433944,
},
["Rapide comme l’éclair"] = {
433946,
},
["[DNT] Awakening The Machine Start/Teleport"] = {
433947,
},
["Journal"] = {
433948,
},
["[DNT] Helm Credit - Elemental"] = {
433950,
},
["Application de cataplasme"] = {
433951,
434045,
},
["Mage Visual [DNT]"] = {
433952,
433959,
},
["[DNT] Summon - Random Chance"] = {
433953,
433960,
455506,
},
["Déterrement !"] = {
433964,
},
["Bombe arathie"] = {
433966,
434670,
434671,
434675,
434676,
434677,
448462,
448465,
448630,
448835,
451077,
451089,
451090,
451093,
},
["[DNT] Alt Skip"] = {
433967,
},
["[DNT] Broadcast Text"] = {
433971,
},
["Petit chapeau d’exploration"] = {
433972,
},
["Petit cache-oreilles"] = {
433975,
},
["[DNT] Teleport: Vale of Eternal Blossoms"] = {
433979,
441157,
},
["Dragging Webbed Victim [DNT]"] = {
433999,
434002,
},
["Traîner"] = {
434006,
434010,
474682,
},
["10.2.5 HSAnn - HS Spell  - Buff - Righteousness"] = {
434016,
},
["Forme de vol de Worgen"] = {
434017,
},
["Prospection algarie"] = {
434018,
},
["Broyage algari"] = {
434020,
},
["RAF No AI Re-evaluate"] = {
434023,
},
["[DNT] Mechano-Hog Timer"] = {
434026,
},
["Expéditions et mode Aventure"] = {
434027,
1234841,
},
["[DNT] Player Tracker - Has Not Killed"] = {
434032,
},
["Sol maculé de sang"] = {
434033,
434034,
},
["[DNT] Hold Dream Orb"] = {
434035,
},
["[DNT] Hold Nature Orb"] = {
434036,
},
["Widget Icons - Water [DNT]"] = {
434039,
},
["Widget Icons - Earth [DNT]"] = {
434040,
},
["Widget Icons - Air [DNT]"] = {
434041,
},
["Technique du Gouffre"] = {
434042,
434043,
434240,
},
["Targeting Trigger"] = {
434046,
434848,
436131,
436135,
436137,
442369,
462793,
},
["[DNT] Summon - Drakonid"] = {
434047,
},
["Piège de flammes"] = {
434048,
},
["Barrage de sombrefeu"] = {
434049,
434053,
434109,
434116,
},
["[DNT] Summon - Djaradin"] = {
434052,
},
["Summon Spiders from Grub Eggs [DNT]"] = {
434054,
},
["[DNT] Summon - Tuskarr A"] = {
434055,
},
["[DNT] Summon - Tuskarr B"] = {
434056,
},
["[DNT] Summon - Centaur"] = {
434057,
},
["[DNT] Summon - Scarabs"] = {
434058,
},
["[DNT] Summon - Gnolls"] = {
434059,
},
["10.2.5 HSAnn - HS Table - Stool - Your Turn"] = {
434066,
435764,
},
["10.2.5 HSAnn - HS Table - Stool - NOT Your Turn"] = {
434067,
},
["Invocation de véhicule à canon"] = {
434068,
},
["Grand site – Arracher les mauvaises herbes 1 – Tête parlante"] = {
434074,
},
["Grand site – Arracher les mauvaises herbes 2 – Tête parlante"] = {
434076,
},
["Sombre rebond"] = {
434077,
434078,
},
["[DNT] Awakening The Machine End/Teleport"] = {
434082,
},
["10.2.5 HSAnn - HS Minion - Buff - Hand of Protection"] = {
434086,
},
["Carte de Hearthstone : Main de protection"] = {
434088,
},
["Fils de fileur"] = {
434089,
434090,
434091,
434093,
434113,
439779,
439781,
439782,
439783,
439784,
439801,
442037,
442038,
451124,
456170,
459649,
465674,
},
["Temps en bouteille"] = {
434097,
434099,
434104,
434117,
434134,
},
["Conversation Aura - Sitting: Talk/Point/Question/Yes/No/Cry/Cheer [DNT]"] = {
434103,
},
["Tenir le parasol"] = {
434106,
},
["Domptage de hanneton"] = {
434115,
},
["Hanneton dompté"] = {
434118,
},
["Toile de fileur claquée"] = {
434119,
439778,
},
["[DNT]Cancel Beetle Lasso"] = {
434121,
},
["[DNT]Wrangle Beetle Kill Credit"] = {
434124,
},
["Robustesse sanglante"] = {
434136,
},
["Floraison onirique"] = {
434141,
},
["Earthen Healing Pool VFX [DNT]"] = {
434142,
},
["Traitement de douleur"] = {
434143,
434144,
460049,
},
["Casse-croûte pour perroquet"] = {
434146,
434148,
434149,
434219,
434221,
434224,
},
["[DNT]Beetle Phase Kill Credit"] = {
434147,
435179,
},
["[DNT] Void Zone - Parrot Snacks - Spawn Setup"] = {
434150,
},
["Don des San’layn"] = {
434152,
434153,
},
["Ordres de travail"] = {
434156,
434158,
434161,
},
["Force viscérale"] = {
434157,
434159,
461130,
1234532,
1237848,
},
["[DNT] Research Site 02 – Complete Cover"] = {
434169,
},
["[DNT] Research Site 02 – Tracking"] = {
434170,
434171,
434172,
},
["Bonbon drakônide ancien"] = {
434173,
},
["Dent ébréchée"] = {
434174,
},
["[DNT] Research Site 01 – Tracking"] = {
434175,
434176,
434177,
},
["[DNT] Research Site 01 – Complete Cover"] = {
434178,
},
["[DNT] Research Site 03 – Tracking"] = {
434179,
434180,
434181,
},
["[DNT] Research Site 03 – Complete Cover"] = {
434182,
},
["[DNT] Research Site 04 – Tracking"] = {
434183,
434184,
434185,
},
["[DNT] Research Site 04 – Complete Cover"] = {
434186,
},
["[DNT] Research Site 05 – Tracking"] = {
434187,
434188,
434189,
},
["[DNT] Research Site 05 – Complete Cover"] = {
434190,
},
["[DNT] Research Site 06 – Tracking"] = {
434191,
434192,
434193,
},
["[DNT] Research Site 06 – Complete Cover"] = {
434194,
},
["Channel: Read Floating Book [DNT]"] = {
434195,
},
["[DNT] Weekly Wrapper – Complete Cover"] = {
434197,
434198,
434199,
434200,
434201,
434202,
434203,
},
["[DNT] Dummy Aura – VFX"] = {
434204,
434205,
434206,
434207,
},
["Vide ambiant"] = {
434213,
},
["[DNT] Dome"] = {
434214,
1232898,
},
["[DNT] Player Tracker"] = {
434216,
434217,
},
["Puissance du Rêve"] = {
434220,
},
["Étrange bonhomme de neige"] = {
434228,
434243,
434247,
},
["Bête de sang"] = {
434237,
439226,
460605,
},
["[DNT] Build the Set - Rock01"] = {
434241,
},
["Caillot sanguin"] = {
434242,
439209,
439210,
},
["Le sang est la vie"] = {
434246,
434260,
434273,
},
["Contrôle du Rêve"] = {
434249,
},
["Ruée sombre d’Alleria"] = {
434253,
},
["[DNT] Build the Set - Rock02"] = {
434256,
},
["[DNT] Build the Set - Haystack"] = {
434258,
},
["[DNT] Build the Set - Tree"] = {
434259,
},
["Pacte des San’layn"] = {
434261,
},
["[DNT]Complete Beetle Ranch Tracking Quests"] = {
434262,
},
["Odeur sanguine"] = {
434263,
},
["Éruption de Brassecendre"] = {
434264,
},
["Rope Beam [DNT]"] = {
434265,
},
["Changement de focalisation"] = {
434266,
},
["Canardement glacial"] = {
434268,
434269,
},
["Coup de lance de Faerin"] = {
434277,
},
["10.2.5 HSAnn – HS Table – Tabouret – Asseoir sur le tabouret"] = {
434278,
},
["Saisir une mèche"] = {
434279,
450651,
450652,
450653,
},
["Écho de Renilash"] = {
434281,
434299,
},
["Devenir une ombre"] = {
434283,
},
["[DNT]Ping Beetle Aura"] = {
434286,
},
["Lecture du catalogue"] = {
434292,
},
["Frappe de baliste"] = {
434294,
434296,
434364,
434365,
434366,
445458,
},
["Bombardements"] = {
434300,
434301,
434319,
434473,
434481,
441661,
442161,
443788,
},
["[DNT]Scarab Lord Energy"] = {
434302,
},
["Une hospitalité orientale"] = {
434303,
},
["[DNT]Scarab Lord Power Bar Color"] = {
434304,
},
["Jeune araignée territoriale"] = {
434311,
440396,
1277788,
},
["[DNT] Actor Dispute Delay 01D"] = {
434328,
},
["[DNT] Actor Dispute Delay 02D"] = {
434329,
},
["[DNT] Ping Guardian"] = {
434337,
441389,
442326,
443587,
445939,
448320,
448945,
471224,
1238268,
1261479,
1268968,
},
["[DNT] 11.0 Z1 - Theater - Build the Set Increment (RPS)"] = {
434338,
},
["Cristal d’Abondabîme"] = {
434339,
},
["[DNT] Currency Reward"] = {
434340,
434341,
},
["Apply Poultice Poison Splash [DNT]"] = {
434349,
},
["Invocation de canards"] = {
434351,
434352,
},
["Attaches surekis"] = {
434353,
441584,
441667,
442384,
442449,
442632,
442814,
442863,
},
["Ignition de braise"] = {
434360,
434362,
434363,
},
["[DNT] CTF Turn In Circle Visual"] = {
434368,
},
["[DNT] Horde Capture"] = {
434375,
},
["Tonneau d’hydromel Brassecendre"] = {
434378,
437172,
},
["Au secours !"] = {
434379,
434386,
},
["Piratage de lance-ombre"] = {
434380,
},
["[DNT] Holographic Emitter Projection"] = {
434389,
},
["Acide roulant"] = {
434401,
434406,
434407,
434410,
434441,
439786,
439789,
439790,
439791,
455399,
459648,
},
["Event if Ch3 Q08a/b Both Accepted [DNT]"] = {
434411,
},
["Raid éveillé"] = {
434417,
},
["[DNT] Grave Res Monitor"] = {
434419,
},
["Fauchage suralimenté"] = {
434421,
},
["Âme divisée"] = {
434424,
},
["Waterworks Final Lever Activation Credit [DNT]"] = {
434440,
},
["Forme cachée"] = {
434448,
},
["Rescue Arathi Villager  [DNT]"] = {
434450,
434472,
},
["Boss hors instance – Strunraan"] = {
434451,
},
["Boss hors instance – Basrikron"] = {
434452,
},
["Placer du cendremiel collant"] = {
434453,
},
["Boss hors instance – Bazual"] = {
434455,
},
["Boss hors instance – Liskanoth"] = {
434456,
},
["Boss hors instance – Anciens zaqalis"] = {
434457,
},
["Boss hors instance – Aurostor"] = {
434458,
},
["Armoredon infini"] = {
434462,
},
["Rescue Arathi Villager [DNT]"] = {
434463,
},
["Placer la Brassecendre bouillonnante"] = {
434464,
},
["Placer le pollen explosif"] = {
434467,
},
["Serre de rêve vicieuse"] = {
434470,
434477,
},
["[DNT] RP Chat Bubble on Wrathion"] = {
434478,
},
["[DNT] Finale Client Scene - Unit Kill Credit"] = {
434480,
},
["Airship Client Scene"] = {
434483,
434797,
},
["Scènes parentes"] = {
434490,
437144,
},
["[DNT] Scene Complete"] = {
434491,
1261257,
},
["Entrer dans le scénario"] = {
434492,
},
["Summon Spiders on Infested Worm Death [DNT]"] = {
434494,
},
["Marque lunaire"] = {
434496,
434497,
434499,
434501,
},
["[DNT] Serving Cinderbrew"] = {
434502,
},
["Rasade de Brassecendre"] = {
434505,
},
["Plein de Brassecendre"] = {
434507,
},
["[DNT] Ladder Interact Kill Credit"] = {
434509,
},
["11.0 Z2 – Niveau maximum – Ch 3 – Moulin à eau – Tornade d’eau"] = {
434510,
},
["Defense Credit [DNT]"] = {
434511,
},
["[DNT] Teleport Out Of Scenario"] = {
434513,
434515,
464530,
},
["Meadery Defense [DNT]"] = {
434514,
},
["Mettre les préparatifs en pause"] = {
434517,
},
["Supprimer les défenses"] = {
434525,
},
["WAShovelLoop Channel w/ Shovel"] = {
434529,
1251327,
},
["Ambre massif"] = {
434536,
},
["Ambre mortel"] = {
434537,
},
["Ambre rapide"] = {
434538,
},
["Ambre magistral"] = {
434539,
},
["Ambre polyvalent"] = {
434540,
},
["Émeraude mortelle"] = {
434541,
},
["Émeraude rapide"] = {
434542,
},
["Émeraude magistrale"] = {
434543,
},
["Émeraude polyvalente"] = {
434544,
},
["Onyx mortel"] = {
434545,
},
["Onyx rapide"] = {
434546,
},
["Onyx magistral"] = {
434547,
},
["Onyx polyvalent"] = {
434548,
},
["Rubis mortel"] = {
434549,
},
["Rubis rapide"] = {
434550,
},
["Rubis magistral"] = {
434551,
},
["Rubis polyvalent"] = {
434552,
},
["Saphir mortel"] = {
434553,
},
["Saphir rapide"] = {
434554,
},
["Saphir magistral"] = {
434555,
},
["[DNT] 11.0 Z1 - Theater - Award Participation - 3 (RPS)"] = {
434556,
},
["[DNT] RP Chat Bubble on Kalecgos"] = {
434557,
},
["Œuf de rampante"] = {
434558,
},
["Saphir polyvalent"] = {
434563,
},
["[DNT] Spider Vehicle"] = {
434564,
},
["Tir de toile"] = {
434571,
1232646,
},
["Adjust Credit [DNT]"] = {
434572,
},
["Pousser le chariot vide"] = {
434575,
},
["Stupeur acide"] = {
434576,
439787,
},
["Reset Credit [DNT]"] = {
434580,
},
["Bassins d’eau minérale"] = {
434581,
448314,
},
["Cancel Defense Scene [DNT]"] = {
434585,
},
["[DNT] Spiderling Summon"] = {
434590,
434591,
434592,
},
["[DNT] RP Chat Bubble on Shaw"] = {
434594,
},
["[DNT] Self Web Spinning"] = {
434596,
},
["Defense Blocker [DNT]"] = {
434597,
},
["Pièges d’acier"] = {
434598,
434642,
434679,
434680,
434681,
434682,
434683,
434684,
449137,
449138,
449181,
449189,
449195,
450579,
1226270,
},
["[DNT] RP Chat Bubble on Emberthal"] = {
434601,
},
["Hache-tempête"] = {
434603,
434609,
434610,
},
["[DNT] Summon Vehicle"] = {
434605,
436212,
},
["Teleport Down [DNT]"] = {
434616,
},
["Plume de freux de la tempête"] = {
434625,
},
["[DNT] Mask Carved"] = {
434626,
454569,
},
["[DNT] 11.0 Z1 - Theater - Award Participation - 5 (RPS)"] = {
434629,
},
["Event if Ch3 Q02a/b Both Accepted [DNT]"] = {
434641,
435225,
},
["Bain minéral"] = {
434646,
434647,
434648,
},
["Bombes arathies"] = {
434653,
434655,
434726,
},
["[DNT] Summon Nerubian"] = {
434658,
},
["Jump to Random Location [DNT]"] = {
434660,
},
["Cosmetic Blue Aura [DNT]"] = {
434663,
},
["View Telescope [DNT]"] = {
434665,
},
["Bombe arathie étincelante"] = {
434668,
},
["Lâcher de bombe arathie"] = {
434669,
},
["Fléchette nécrotique"] = {
434673,
},
["[DNT] Drink Tray"] = {
434685,
},
["Peur d’éclaireur"] = {
434686,
},
["Courage d’éclaireur"] = {
434687,
},
["Verre renversé"] = {
434692,
434694,
470006,
470007,
},
["Faveur des freux de la tempête"] = {
434696,
434708,
434843,
461849,
461868,
465354,
},
["Écrasement brutal"] = {
434697,
434702,
},
["Transport de Terrestre"] = {
434699,
434719,
434720,
},
["Dégainement rapide"] = {
434701,
},
["Chair attendrie"] = {
434705,
},
["Cancel Carry Earthen [DNT]"] = {
434716,
},
["Zekvir"] = {
434718,
463425,
464114,
470782,
},
["(DNT) Swirling Debris"] = {
434729,
},
["[DNT] Summon Rock Elementals"] = {
434730,
},
["Phéromones d’Azj-Kahet"] = {
434733,
434977,
434978,
434980,
434981,
434982,
434983,
443240,
443248,
443295,
},
["P2 Health Trigger"] = {
434735,
434976,
},
["Bombe incendiaire antifongique"] = {
434736,
},
["Compliments du chef"] = {
434743,
434745,
},
["[DNT] Weekly Wrapper - Complete Cover"] = {
434750,
434928,
434929,
434930,
434931,
434932,
434933,
434934,
434936,
434937,
434938,
434939,
434940,
434944,
434945,
},
["Lancer de chaise"] = {
434756,
434758,
1264263,
1264310,
1264315,
1264320,
},
["[DNT] Summon Elemental Visual"] = {
434759,
},
["[DNT] Aggro Ping"] = {
434760,
434810,
434811,
434812,
},
["TBD Earthen DPS Trinket effect"] = {
434764,
},
["Marque de la faucheuse"] = {
434765,
436304,
439594,
439843,
448473,
},
["TBD Earthen DPS Trinket Spell"] = {
434768,
},
["Discours apocalyptique"] = {
434769,
434770,
},
["Vilaine chope"] = {
434773,
},
["Transcendance : esprits liés"] = {
434774,
},
["Jeu carnivore"] = {
434776,
434778,
434799,
434803,
441155,
449268,
457668,
458129,
458458,
470667,
},
["Air Sand Elemental Channel [DNT]"] = {
434780,
},
["Destruction de la toile"] = {
434781,
434783,
434785,
442227,
442243,
},
["Pollen explosif"] = {
434784,
},
["Ground Credit [DNT]"] = {
434787,
},
["Large Credit [DNT]"] = {
434788,
},
["Play ATU Client Scene"] = {
434789,
434809,
474185,
},
["Flying Credit [DNT]"] = {
434790,
},
["Play ATU ARTC part 2"] = {
434791,
},
["Filou"] = {
434792,
},
["Barrage de résonance"] = {
434793,
434796,
439347,
},
["Corde de la Ligue des explorateurs"] = {
434794,
443458,
444733,
444734,
444738,
444739,
446021,
459223,
1217163,
1220720,
1220722,
1247736,
},
["[DNT] Cancel Minigame"] = {
434795,
446037,
},
["Recul de pique des nuées"] = {
434798,
446036,
},
["Stridulence horrifiante"] = {
434802,
},
["[DNT] Passenger Ping"] = {
434820,
434823,
},
["Attack Blocker [DNT]"] = {
434825,
},
["Cancel Attack Blocker [DNT]"] = {
434826,
},
["Endoctrinement vociférant"] = {
434829,
434832,
},
["10.2.5 HSAnn - HS Spell  - Wounded"] = {
434836,
},
["10.2.5 HSAnn - HS Minion  - Transform - Charged Devilsaur"] = {
434840,
},
["[DNT] 11.0 Z1 - Max Level - 01B - Phasing Undo"] = {
434845,
},
["Generic - WAHammer"] = {
434847,
},
["[DNT] 11.0 Z1 - Max Level - 01 - Triage Conversation"] = {
434850,
},
["TBD Earthen Flower"] = {
434852,
},
["[DNT] 11.0 Z1 - Max Level - Triage Conversation Ends"] = {
434853,
},
["[DNT] Void Zone - Teleport - Game - With Fall"] = {
434861,
},
["[DNT] Void Zone - Teleport - Game - With Glide"] = {
434862,
},
["Atterrissage en catastrophe !"] = {
434863,
},
["[DNT] Fall - Land- Explosion"] = {
434866,
},
["[DNT] 11.0 Z1 - Max Level - Lufsela Cornered"] = {
434870,
},
["[DNT] Void Zone - Ride Squad Leader Vehicle"] = {
434872,
},
["[DNT] Webbed Up Visual"] = {
434873,
},
["[DNT] 11.0 Z1 - Max Level - Lufsela Recruitment Conversation Ends"] = {
434874,
},
["Work Channel W/ Pickaxe"] = {
434875,
},
["[DNT] Player Vehicle Aura - Barrel"] = {
434878,
},
["[DNT] Ride Party Leader"] = {
434879,
},
["Bombe d’étoiles"] = {
434880,
434892,
434894,
434908,
434972,
434975,
435029,
435030,
435031,
435032,
435033,
435034,
1215075,
1215085,
},
["[DNT] Teleport to Party Leader"] = {
434885,
},
["Objet de test A"] = {
434886,
434891,
},
["Objet de test B"] = {
434887,
434893,
434895,
434897,
434899,
},
["[DNT] Barrel Glider"] = {
434902,
},
["Faucheuse sinistre"] = {
434905,
441733,
443761,
},
["DNT In the game!"] = {
434911,
},
["Cheat to Hunger Phase"] = {
434913,
},
["Chapeau de désinsectisation"] = {
434916,
},
["Zirix Credit [DNT]"] = {
434917,
},
["En terminer avec Zirix !"] = {
434918,
},
["Rapide et pénible"] = {
434919,
443560,
469169,
},
["Éclair non calibré"] = {
434921,
435516,
},
["Influence rémanente"] = {
434923,
434926,
},
["Décharge récente"] = {
434925,
},
["Void Swirl Visual [DNT]"] = {
434952,
},
["[DNT] Lufsela Guardian"] = {
434955,
},
["[DNT] Lufsela Guardian Aura"] = {
434956,
},
["[DNT] 11.0 Z1 - Max Level - 01C - Phasing Undo"] = {
434958,
},
["Aussi inébranlable que les pics"] = {
434970,
437152,
456303,
},
["P3 Health Trigger"] = {
434984,
434985,
},
["Sniffe les truffes"] = {
434989,
},
["[DNT] 11.0 Z1 - Max Level - 01D - Phasing Undo"] = {
434991,
},
["[DNT] 11.0 Z1 - Max Level - 01 - Phasing Undo"] = {
434992,
},
["[DNT]Generic One-off Heart Visual"] = {
434997,
},
["Haute cuisine"] = {
434998,
434999,
435000,
435003,
435004,
},
["Offense étouffante"] = {
435005,
},
["Torrent létal de givre"] = {
435010,
439539,
},
["[DNT] Hold"] = {
435019,
474099,
1216187,
1216857,
1217007,
1217319,
},
["[DNT] Absorb Time"] = {
435026,
},
["Fiole d’huile essentielle"] = {
435035,
435055,
455009,
},
["Discus doré"] = {
435044,
},
["Braisebrume mogu"] = {
435082,
},
["Ondoyeur céleste"] = {
435084,
},
["Bénédiction de la Flamme sacrée"] = {
435088,
435093,
},
["Event if Ch3 Q08a/b Both Completed or ready to hand in [DNT]"] = {
435089,
},
["[DNT] 11.0 Z1 - Max Level - 01 - Fly and Talk Conversation"] = {
435090,
},
["[DNT] 11.0 Z1 - Shraubendre Corkscrew (RPS)"] = {
435092,
},
["(DNT) dont use"] = {
435094,
},
["Broyage de brique d’argile"] = {
435096,
},
["[DNT] Kill Credit Clay"] = {
435098,
435529,
436300,
},
["Palefroi des vents élégant"] = {
435103,
},
["Palefroi des vents sylvestre"] = {
435107,
},
["Palefroi des vents foudrejour"] = {
435108,
},
["Volvent à plumes"] = {
435109,
},
["Pas de propriétaire"] = {
435114,
},
["Quilen gardien"] = {
435115,
},
["Quilen marbré"] = {
435118,
},
["[DNT]Feral Beetle Dig Visual"] = {
435121,
},
["Grue de monte mordorée"] = {
435123,
},
["Grue de monte somptueuse"] = {
435124,
},
["Grue de monte tropicale"] = {
435125,
},
["Grue de monte argentée"] = {
435126,
},
["Grue de monte rosée"] = {
435127,
},
["Grue de monte pâle"] = {
435128,
},
["Assaisonnement du chef"] = {
435129,
435130,
435311,
},
["Chèvre de monte des neiges"] = {
435131,
},
["Petite chèvre de monte rousse"] = {
435133,
},
["Délicieux"] = {
435135,
},
["Fouet venimeux"] = {
435136,
},
["[DNT] Player In Ulgrax Arena"] = {
435137,
},
["Dans la machine – Abandon"] = {
435140,
},
["Pacte du Porte-mort"] = {
435141,
440476,
443920,
},
["Dans la machine – Abandon – Téléportation"] = {
435142,
},
["Hurleciel sanglant"] = {
435145,
},
["Pterreurdaile de minuit"] = {
435146,
},
["Pterreurdactyle de jade"] = {
435147,
},
["Mastodonte de cobalt"] = {
435149,
},
["Mastodonte de gangrefer"] = {
435150,
},
["Tigre de monte pandashan violet"] = {
435153,
},
["Miel-feu entre les mains"] = {
435155,
},
["Expulsion de lumière"] = {
435156,
},
["Mushan marche-rivière"] = {
435160,
},
["Mushan pâle"] = {
435161,
},
["[DNT] Bronze Hands"] = {
435170,
},
["[DNT] 11.0 Z1 - Max Level - 03 - Phasing Undo"] = {
435171,
435554,
},
["[DNT] Spark"] = {
435172,
1285712,
},
["[DNT] Growing"] = {
435174,
},
["[DNT] Timerunning Spawn"] = {
435176,
},
["[DNT] 11.0 Z1 - Max Level - 03 - Despawn Clones"] = {
435181,
},
["[DNT] Champion of Eternus"] = {
435182,
},
["[DNT] Summon Eternus"] = {
435183,
},
["[DNT]Niffen Researcher"] = {
435184,
},
["Shadow Whirl Visual"] = {
435194,
},
["[DNT] Fall - Land - Explosion - Damage"] = {
435202,
},
["Waterworks - Wax Left Destruction Credit [DNT]"] = {
435207,
},
["[DNT] Unwind Injury - Cover"] = {
435209,
},
["[DNT] Void Zone - Teleport with Facing Script Effect"] = {
435216,
},
["Sloshmuck Wet Impact Dummy"] = {
435220,
},
["Lumière cristallisée"] = {
435228,
435269,
},
["[DNT] Helm Credit - Dragonkin"] = {
435229,
},
["Blasphémite perspicace"] = {
435230,
435488,
},
["Invocation de ZZ-01-47"] = {
435231,
435236,
441581,
441582,
441753,
441754,
},
["Brise-peur"] = {
435238,
435240,
435242,
},
["Frénésie pourrissante"] = {
435239,
},
["Activation de l’hologramme de Dagran"] = {
435264,
},
["11.0 Z2 – CH3 – Q8 – Dagran Holo Creation"] = {
435266,
},
["Cosmetic Swirl"] = {
435267,
},
["Libérer le vent de Freya"] = {
435273,
435773,
},
["Verrouillage de force"] = {
435274,
1254729,
},
["Flèche glaçante"] = {
435276,
435278,
435287,
435288,
435289,
435290,
435293,
435295,
},
["Carrying Plank [DNT]"] = {
435277,
},
["Carrying Plank B [DNT]"] = {
435281,
},
["Masse de Skardyn"] = {
435282,
},
["Shadowvein Power Substation Activation Credit [DNT]"] = {
435284,
},
["Modificateurs de tank"] = {
435285,
1266066,
1266073,
},
["Ensemble : Fardeau de justice implacable scintillant"] = {
435299,
},
["Ensemble : fardeau de justice implacable au clair de lune"] = {
435300,
},
["Émission toxique"] = {
435301,
},
["Émission toxique (dégâts)"] = {
435302,
},
["Kill Credit and Summon"] = {
435303,
},
["Propagation des ombres"] = {
435304,
435305,
435307,
435309,
},
["Eternal Flame Corrupted [DNT]"] = {
435306,
},
["Célérité lumineuse"] = {
435308,
441804,
453563,
1248158,
},
["Piège de liane"] = {
435310,
},
["Speech Client Scene"] = {
435315,
},
["[DNT] Speech Client Scene - Unit Kill Credit"] = {
435316,
},
["Blasphémite culminante"] = {
435318,
435500,
},
["Blasphémite insaisissable"] = {
435319,
435501,
},
["Pierre de sang endurante"] = {
435320,
435550,
435551,
},
["Pierre de sang cognitive"] = {
435321,
},
["Pierre de sang déterminée"] = {
435322,
},
["Fiole dorée"] = {
435323,
},
["Taille-gemmes gravé"] = {
435324,
},
["Lentille décorative"] = {
435325,
},
["Pierre marbrée"] = {
435326,
},
["Prisme inversé"] = {
435327,
},
["Sable de caverne tamisé"] = {
435329,
},
["Cristal d’énergie sinistre"] = {
435330,
},
["Lentille de focalisation élémentaire"] = {
435331,
461177,
461180,
461185,
461190,
461191,
461192,
461193,
},
["Pierre du Néant prismatique"] = {
435332,
435992,
436023,
},
["Lumière stellaire capturée"] = {
435333,
460521,
460527,
460529,
},
["Magnifique monture de joaillier"] = {
435334,
438737,
},
["Prisme d’ambre algari"] = {
435337,
},
["Prisme d’émeraude algari"] = {
435338,
},
["Prisme de rubis algari"] = {
435339,
},
["[DNT] Play Faerin Rallying Speech RTC"] = {
435340,
},
["Plantation de graine de Khaz Algar"] = {
435343,
},
["[DNT] Kill Credit Combine Honey + Clay"] = {
435345,
},
["Mélange de miel et d’argile"] = {
435347,
},
["[DNT] 11.0 Z1 - Max Level - 03A - Totem Backpack (RPS)"] = {
435364,
},
["[DNT] 11.0 Z1 - Max Level - 03A - Remove Totem (RPS)"] = {
435365,
},
["Interaction avec le mortier"] = {
435368,
},
["Prisme d’onyx algari"] = {
435369,
},
["Prisme de saphir algari"] = {
435370,
},
["Lunettes de joaillerie rayonnantes"] = {
435371,
},
["Lunettes de joaillerie extravagantes"] = {
435372,
},
["Éclat d’incantation"] = {
435373,
},
["Cristal d’enchantement"] = {
435374,
},
["Loupe pour droitier"] = {
435375,
},
["Lunettes grossissantes de maître faussaire"] = {
435376,
},
["Lunettes de conteur"] = {
435377,
},
["Bésicles de romancière"] = {
435378,
},
["Anneau malléable"] = {
435379,
},
["Pendentif malléable"] = {
435380,
},
["Lien bienfaiteur"] = {
435382,
436132,
436159,
},
["Médaillon à gemme fracturée"] = {
435383,
},
["Anneau d’artisanat terrestre"] = {
435384,
},
["Amulette d’artisanat terrestre"] = {
435385,
},
["Chevalière de compétition algarie"] = {
435386,
},
["Amulette de compétition algarie"] = {
435387,
},
["Pierre de réminiscence"] = {
435389,
435792,
},
["Iris d’embellissement"] = {
435391,
435608,
},
["Blasphémite cubique"] = {
435392,
438874,
},
["Nuit sans-étoile"] = {
435405,
435411,
435413,
435414,
435415,
436705,
438113,
440709,
},
["Détonation de mine fongique"] = {
435409,
},
["Saisir l’ennemi"] = {
435412,
},
["Pression grandissante…"] = {
435416,
},
["Et ça monte…"] = {
435421,
},
["Sélection bleue"] = {
435422,
},
["Fuse Warning [DNT]"] = {
435424,
},
["[DNT] Override Honey In Hands"] = {
435429,
},
["[TCC]"] = {
435433,
},
["Le cristal change"] = {
435434,
},
["[DNT] 11.0 Z1 - Max Level - 04B - Pilgrim Saved (RPS)"] = {
435435,
},
["Battery Ping [DNT]"] = {
435436,
435497,
435498,
},
["Infection toxique"] = {
435437,
435440,
},
["Apparition de Feindre la mort (sous des insectes)"] = {
435438,
},
["Battery Visible [DNT]"] = {
435441,
},
["Mycophobie"] = {
435453,
},
["Dépôt du miel-feu"] = {
435456,
},
["Baril de Brassecendre"] = {
435458,
},
["Second de qualité"] = {
435460,
},
["(DNT) Cancel Aura - Cinderbrew Keg"] = {
435464,
},
["Piège abyssal"] = {
435475,
440771,
441228,
441229,
},
["Flûte d’ami fongique"] = {
435479,
},
["(DNT) Nerubian Burrow Explosion"] = {
435480,
},
["Tissage en soie"] = {
435482,
439897,
},
["[DNT] Area Target Aura"] = {
435483,
},
["Bombe de ferfusion"] = {
435485,
435499,
},
["Régicide"] = {
435486,
435534,
436596,
436606,
436663,
436664,
436665,
436666,
436671,
436677,
436787,
440676,
},
["Sérum de plaisirs débridés"] = {
435487,
438592,
},
["Sifflet d’Huberta"] = {
435490,
},
["Concoction : Baiser de la mort"] = {
435493,
440235,
},
["Bonne chance !"] = {
435494,
436686,
},
["Ceinture de fioles"] = {
435496,
},
["Couteau rituel liant les ombres"] = {
435502,
440389,
},
["Reliure"] = {
435503,
1252125,
},
["Bouteille de Brassecendre"] = {
435504,
435505,
451970,
},
["Apply Override Button (DNT)"] = {
435507,
},
["[DNT] NPC Credit"] = {
435508,
},
["Exclamation>Talk [DNT]"] = {
435517,
},
["Conversation Aura: Talk/Laugh/Exclaim [DNT]"] = {
435518,
},
["Canalisation : cuisine (casserole arathie)"] = {
435519,
},
["Random Picker [DNT]"] = {
435521,
465280,
},
["Application du baume au miel"] = {
435528,
},
["[DNT] 11.0 Z1 - Max Level - 03 Phasing"] = {
435553,
},
["[DNT] 11.0 Z1 - Max Level - 03A - Undo All (RPS)"] = {
435555,
},
["Voir la zone d’atterrissage @ lac de la Rupture"] = {
435559,
},
["Répandre l’amour !"] = {
435560,
435566,
435567,
439517,
452705,
},
["[DNT] Kill Credit Throw Honey"] = {
435561,
},
["Crac de mandibules"] = {
435568,
},
["Ensemble : 5.0 – CLOTH_DUNGEONCLOTH_C_06 – Original"] = {
435574,
},
["Ensemble : 5.0 – CLOTH_DUNGEONCLOTH_C_06 – Violet"] = {
435575,
},
["Ensemble : 5.0 – CLOTH_DUNGEONCLOTH_C_06 – Rouge"] = {
435576,
},
["Ensemble : 5.0 – CLOTH_PANDA_B_01 – Bleu"] = {
435577,
},
["Ensemble : 5.0 – CLOTH_PANDA_B_01 – Vert"] = {
435578,
},
["Ensemble : 5.0 – CLOTH_PANDA_B_01 – Rouge"] = {
435580,
},
["Ensemble : 5.0 – CLOTH_PANDA_B_02 – Bleu"] = {
435581,
},
["Ensemble : 5.0 – CLOTH_PANDA_B_02 – Original"] = {
435582,
},
["Ensemble : 5.0 – CLOTH_PANDA_B_02 – Blanc"] = {
435587,
},
["[DNT] Cinderbrew Bomb"] = {
435588,
},
["Ensemble : 5.0 – CLOTH_RAIDMAGE_L_01 – Vert"] = {
435589,
},
["Ensemble : 5.0 – CLOTH_RAIDMAGE_L_01 – Violet"] = {
435590,
},
["Ensemble : 5.0 – CLOTH_RAIDMAGE_L_01 – Rouge"] = {
435591,
},
["Ensemble : 5.0 – CLOTH_RAIDMAGE_M_01 – Bleu"] = {
435592,
},
["Ensemble : 5.0 – CLOTH_RAIDMAGE_M_01 – Vert"] = {
435593,
},
["Ensemble : 5.0 – CLOTH_RAIDMAGE_M_01 – Rouge"] = {
435594,
},
["Ensemble : 5.0 – CLOTH_RAIDMAGE_N_01 – Bleu"] = {
435595,
},
["Ensemble : 5.0 – CLOTH_RAIDMAGE_N_01 – Original"] = {
435596,
},
["Ensemble : 5.0 – CLOTH_RAIDMAGE_N_01 – Violet"] = {
435597,
},
["Ensemble : 5.0 – CLOTH_RAIDPRIEST_L_01 – Vert"] = {
435598,
},
["Ensemble : 5.0 – CLOTH_RAIDPRIEST_L_01 – Rouge"] = {
435599,
},
["Ensemble : 5.0 – CLOTH_RAIDPRIEST_L_01 – Ocre"] = {
435600,
},
["Ensemble : 5.0 – CLOTH_RAIDPRIEST_M_01 – Bleu"] = {
435601,
},
["Ensemble : 5.0 – CLOTH_RAIDPRIEST_M_01 – Sombre"] = {
435602,
},
["Ensemble : 5.0 – CLOTH_RAIDPRIEST_M_01 – Original"] = {
435603,
},
["Ensemble : 5.0 – CLOTH_RAIDPRIEST_N_01 – Discipline"] = {
435604,
},
["Ensemble : 5.0 – CLOTH_RAIDPRIEST_N_01 – Ombre"] = {
435605,
},
["Ensemble : 5.0 – CLOTH_RAIDPRIEST_N_01 – Sacré"] = {
435606,
},
["Ensemble : 5.0 – CLOTH_RAIDWARLOCK_L_01 – Vert"] = {
435612,
},
["Ensemble : 5.0 – CLOTH_RAIDWARLOCK_L_01 – Violet"] = {
435613,
},
["Ensemble : 5.0 – CLOTH_RAIDWARLOCK_L_01 – Rouge"] = {
435614,
},
["Ensemble : 5.0 – CLOTH_RAIDWARLOCK_M_01 – Marron"] = {
435616,
},
["Ensemble : 5.0 – CLOTH_RAIDWARLOCK_M_01 – Violet"] = {
435617,
},
["Ensemble : 5.0 – CLOTH_RAIDWARLOCK_M_01 – Gris"] = {
435618,
},
["Ensemble : 5.0 – CLOTH_RAIDWARLOCK_N_01 – Or"] = {
435619,
},
["Ensemble : 5.0 – CLOTH_RAIDWARLOCK_N_01 – Rouge"] = {
435621,
},
["Que tombe la grêle !"] = {
435622,
436958,
442482,
442483,
442484,
},
["Ensemble : 5.0 – CLOTH_RAIDWARLOCK_N_01 – Bleu"] = {
435623,
},
["Ensemble : 5.0 – CLOTH_REPUTATION_C_01 – Noir"] = {
435624,
},
["Ensemble : 5.0 – CLOTH_REPUTATION_C_01 – Bleu"] = {
435625,
},
["Ensemble : 5.0 – CLOTH_REPUTATION_C_01 – Jaune"] = {
435626,
},
["Ensemble : 5.0 – CLOTH_SHADOWPAN_A_01 – Sombre"] = {
435627,
},
["Ensemble : 5.0 – CLOTH_SHADOWPAN_A_01 – Original"] = {
435628,
},
["Ensemble : 5.0 – LEATHER_DUNGEONLEATHER_C_06 – Noir"] = {
435629,
},
["Ensemble : 5.0 – LEATHER_DUNGEONLEATHER_C_06 – Original"] = {
435630,
},
["Ensemble : 5.0 – LEATHER_DUNGEONLEATHER_C_06 – Rouge"] = {
435631,
},
["Ensemble : 5.0 – LEATHER_DUNGEONLEATHER_C_06 – Jaune"] = {
435632,
},
["Constriction fongique"] = {
435633,
},
["Ensemble : 5.0 – LEATHER_PANDA_B_01 – Sombre"] = {
435634,
},
["Ensemble : 5.0 – LEATHER_PANDA_B_01 – Clair"] = {
435635,
},
["Ensemble : 5.0 – LEATHER_PANDA_B_01 – Original"] = {
435636,
},
["Ensemble : 5.0 – LEATHER_PANDA_B_01 – Rouge"] = {
435637,
},
["[DNT] Blow Up!"] = {
435639,
},
["[DNT] Shoot Bomb"] = {
435640,
},
["Ensemble : 5.0 – LEATHER_PANDA_B_02 – Noir"] = {
435641,
},
["Ensemble : 5.0 – LEATHER_PANDA_B_02 – Marron"] = {
435642,
},
["Ensemble : 5.0 – LEATHER_PANDA_B_02 – Cramoisi"] = {
435643,
},
["Ensemble : 5.0 – LEATHER_PANDA_B_02 – Indigo"] = {
435644,
},
["Ensemble : 5.0 – LEATHER_PANPROG_B_01 – Bleu (Pas de tête / épaules)"] = {
435645,
},
["Ensemble : 5.0 – LEATHER_PANPROG_B_01 – Rouge (Pas de tête / épaules)"] = {
435646,
},
["Ensemble : 5.0 – PLATE_RAIDDEATHKNIGHT_L_01 – Rouge"] = {
435752,
},
["Ensemble : 5.0 – LEATHER_PANPROG_B_01 – Blanc (Pas de tête / épaules)"] = {
435647,
},
["Ensemble : 5.0 – LEATHER_REPUTATION_C_01 – Bleu"] = {
435648,
},
["Ensemble : 5.0 – LEATHER_REPUTATION_C_01 – Marron"] = {
435650,
},
["Ensemble : 5.0 – LEATHER_REPUTATION_C_01 – Rouge"] = {
435652,
},
["Ensemble : 5.0 – LEATHER_RAIDDRUID_L_01 – Turquoise"] = {
435653,
},
["Ensemble : 5.0 – LEATHER_RAIDDRUID_L_01 – Jaune"] = {
435654,
},
["Ensemble : 5.0 – LEATHER_RAIDDRUID_L_01 – Rouge"] = {
435656,
},
["Ensemble : 5.0 – LEATHER_RAIDDRUID_M_01 – Vert"] = {
435658,
},
["Ensemble : 5.0 – LEATHER_RAIDDRUID_M_01 – Rouge"] = {
435659,
},
["Ensemble : 5.0 – LEATHER_RAIDDRUID_M_01 – Bleu"] = {
435660,
},
["Cendre-BOUM !"] = {
435661,
435788,
435797,
435804,
436900,
},
["Ensemble : 5.0 – LEATHER_RAIDDRUID_N_01 – Sombre"] = {
435662,
},
["Ensemble : 5.0 – LEATHER_RAIDDRUID_N_01 – Original"] = {
435663,
},
["Ensemble : 5.0 – LEATHER_RAIDDRUID_N_01 – Clair"] = {
435664,
},
["Ensemble : 5.0 – LEATHER_RAIDMONK_L_01 – Blanc"] = {
435665,
},
["Ensemble : 5.0 – LEATHER_RAIDMONK_L_01 – Marron"] = {
435666,
},
["Ensemble : 5.0 – LEATHER_RAIDMONK_L_01 – Noir"] = {
435667,
},
["Ensemble : 5.0 – LEATHER_RAIDMONK_M_01 – Jaune"] = {
435668,
},
["Ensemble : 5.0 – LEATHER_RAIDMONK_M_01 – Noir"] = {
435669,
},
["Ensemble : 5.0 – LEATHER_RAIDMONK_M_01 – Rouge"] = {
435670,
},
["Ensemble : 5.0 – LEATHER_RAIDMONK_N_01 – Bleu"] = {
435671,
},
["Ensemble : 5.0 – LEATHER_RAIDMONK_N_01 – Original"] = {
435672,
},
["Ensemble : 5.0 – LEATHER_RAIDMONK_N_01 – Rouge"] = {
435673,
},
["Ensemble : 5.0 – LEATHER_RAIDROGUE_L_01 – Bleu"] = {
435674,
},
["Ensemble : 5.0 – LEATHER_RAIDROGUE_L_01 – Noir"] = {
435675,
},
["Ensemble : 5.0 – LEATHER_RAIDROGUE_L_01 – Blanc"] = {
435676,
},
["Ensemble : 5.0 – LEATHER_RAIDROGUE_M_01 – Original"] = {
435677,
},
["Ensemble : 5.0 – LEATHER_RAIDROGUE_M_01 – Ombre"] = {
435678,
},
["Ensemble : 5.0 – LEATHER_RAIDROGUE_M_01 – Blanc"] = {
435679,
},
["Ensemble : 5.0 – LEATHER_RAIDROGUE_N_01 – Vert"] = {
435680,
},
["Ensemble : 5.0 – LEATHER_RAIDROGUE_N_01 – Bleu"] = {
435681,
},
["Ensemble : 5.0 – LEATHER_RAIDROGUE_N_01 – Rouge"] = {
435682,
},
["Ensemble : 5.0 – MAIL_DUNGEONMAIL_C_06 – Noir"] = {
435683,
},
["Ensemble : 5.0 – MAIL_DUNGEONMAIL_C_06 – Or"] = {
435684,
},
["Ensemble : 5.0 – MAIL_DUNGEONMAIL_C_06 – Jade"] = {
435685,
},
["Ensemble : 5.0 – MAIL_KORKRONSHAMAN_D_01 – Froid"] = {
435686,
},
["Ensemble : 5.0 – MAIL_KORKRONSHAMAN_D_01 – Chaud"] = {
435687,
},
["Ensemble : 5.0 – MAIL_KORKRONSHAMAN_D_01 – Jaune"] = {
435688,
},
["Ensemble : 5.0 – MAIL_PANDA_B_01 – Noir"] = {
435689,
},
["Ensemble : 5.0 – MAIL_PANDA_B_01 – Or"] = {
435690,
},
["Ensemble : 5.0 – MAIL_PANDA_B_01 – Vert"] = {
435691,
},
["Ensemble : 5.0 – MAIL_PANDA_B_01 – Blanc"] = {
435692,
},
["Ensemble : 5.0 – MAIL_PANDA_B_02 – Bleu"] = {
435693,
},
["Ensemble : 5.0 – MAIL_PANDA_B_02 – Violet"] = {
435694,
},
["Ensemble : 5.0 – MAIL_PANDA_B_02 – Rouge"] = {
435695,
},
["Ensemble : 5.0 – MAIL_PANPROG_B_01 – Vert (Pas de tête / épaules)"] = {
435696,
},
["Ensemble : 5.0 – MAIL_PANPROG_B_01 – Rouge (Pas de tête / épaules)"] = {
435697,
},
["Ensemble : 5.0 – MAIL_PANPROG_B_01 – Jaune (Pas de tête / épaules)"] = {
435698,
},
["Ensemble : 5.0 – MAIL_REPUTATION_C_01 – Bleu"] = {
435699,
},
["Ensemble : 5.0 – MAIL_REPUTATION_C_01 – Marron"] = {
435700,
},
["Ensemble : 5.0 – MAIL_REPUTATION_C_01 – Rouge"] = {
435701,
},
["Ensemble : 5.0 – MAIL_REPUTATION_C_01 – Jaune"] = {
435702,
},
["Ensemble : 5.0 – MAIL_RAIDHUNTER_L_01 – Original"] = {
435703,
},
["Ensemble : 5.0 – MAIL_RAIDHUNTER_L_01 – Noir"] = {
435704,
},
["Ensemble : 5.0 – MAIL_RAIDHUNTER_L_01 – Rouge"] = {
435705,
},
["Ensemble : 5.0 – MAIL_RAIDHUNTER_M_01 – Rouge"] = {
435706,
},
["Ensemble : 5.0 – MAIL_RAIDHUNTER_M_01 – Vert"] = {
435707,
},
["Ensemble : 5.0 – MAIL_RAIDHUNTER_M_01 – Bleu"] = {
435708,
},
["Ensemble : 5.0 – MAIL_RAIDHUNTER_N_01 – Gris"] = {
435709,
},
["Ensemble : 5.0 – MAIL_RAIDHUNTER_N_01 – Noir"] = {
435710,
},
["Ensemble : 5.0 – MAIL_RAIDHUNTER_N_01 – Rouge"] = {
435711,
},
["Ensemble : 5.0 – MAIL_RAIDSHAMAN_L_01 – Vert"] = {
435712,
},
["Ensemble : 5.0 – MAIL_RAIDSHAMAN_L_01 – Noir"] = {
435713,
},
["Ensemble : 5.0 – MAIL_RAIDSHAMAN_L_01 – Rouge"] = {
435714,
},
["Ensemble : 5.0 – MAIL_RAIDSHAMAN_M_01 – Rouge"] = {
435715,
},
["Ensemble : 5.0 – MAIL_RAIDSHAMAN_M_01 – Noir"] = {
435717,
},
["Ensemble : 5.0 – MAIL_RAIDSHAMAN_M_01 – Bronze"] = {
435719,
},
["Ensemble : 5.0 – MAIL_RAIDSHAMAN_N_01 – Vert"] = {
435720,
},
["Ensemble : 5.0 – MAIL_RAIDSHAMAN_N_01 – Bleu"] = {
435721,
},
["Ensemble : 5.0 – MAIL_RAIDSHAMAN_N_01 – Orange"] = {
435722,
},
["Ensemble : 5.0 – PLATE_DUNGEONPLATE_C_07 – Sombre"] = {
435723,
},
["Ensemble : 5.0 – PLATE_DUNGEONPLATE_C_07 – Clair"] = {
435724,
},
["Ensemble : 5.0 – PLATE_DUNGEONPLATE_C_07 – Original"] = {
435725,
},
["Ensemble : 5.0 – PLATE_PANDA_B_01 – Bleu"] = {
435726,
},
["Ensemble : 5.0 – PLATE_PANDA_B_01 – Or"] = {
435727,
},
["Ensemble : 5.0 – PLATE_PANDA_B_01 – Argent"] = {
435728,
},
["Ensemble : 5.0 – PLATE_PANDA_B_02 – Vert"] = {
435730,
},
["Ensemble : 5.0 – PLATE_PANDA_B_02 – Violet"] = {
435732,
},
["Ensemble : 5.0 – PLATE_PANDA_B_02 – Rouge"] = {
435734,
},
["Ensemble : 5.0 – PLATE_PANDA_B_02 – Jaune"] = {
435735,
},
["Ensemble : 5.0 – PLATE_REPUTATION_C_01 – Noir"] = {
435736,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Phasing Undo"] = {
435738,
},
["Ensemble : 5.0 – PLATE_REPUTATION_C_01 – Bleu"] = {
435739,
},
["Ensemble : 5.0 – PLATE_REPUTATION_C_01 – Vert"] = {
435740,
},
["Ensemble : 5.0 – PLATE_REPUTATION_C_01 – Rouge"] = {
435741,
},
["Ensemble : 5.0 – ROBE_PANDA_A_02 – Marron"] = {
435743,
},
["Ensemble : 5.0 – ROBE_PANDA_A_02 – Vert"] = {
435744,
},
["Ensemble : 5.0 – ROBE_PANDA_A_02 – Rouge"] = {
435745,
},
["Ensemble : 5.0 – ROBE_PANDA_A_02 – Jaune"] = {
435746,
},
["Ensemble : 5.0 – ROBE_PANPROG_B_01 – Bleu"] = {
435747,
},
["Ensemble : 5.0 – ROBE_PANPROG_B_01 – Vert"] = {
435748,
},
["Ensemble : 5.0 – ROBE_PANPROG_B_01 – Blanc"] = {
435749,
},
["Ensemble : 5.0 – PLATE_RAIDDEATHKNIGHT_L_01 – Bleu"] = {
435750,
},
["Ensemble : 5.0 – PLATE_RAIDDEATHKNIGHT_L_01 – Original"] = {
435751,
},
["Ensemble : 5.0 – PLATE_RAIDDEATHKNIGHT_M_01 – Vert"] = {
435753,
},
["Ensemble : 5.0 – PLATE_RAIDDEATHKNIGHT_M_01 – Rouge"] = {
435754,
},
["Ensemble : 5.0 – PLATE_RAIDDEATHKNIGHT_M_01 – Bleu"] = {
435755,
},
["Ensemble : 5.0 – PLATE_RAIDDEATHKNIGHT_N_01 – Vert"] = {
435756,
},
["Ensemble : 5.0 – PLATE_RAIDDEATHKNIGHT_N_01 – Bleu"] = {
435759,
},
["Ensemble : 5.0 – PLATE_RAIDDEATHKNIGHT_N_01 – Rouge"] = {
435760,
},
["Canalisation de miel-feu"] = {
435765,
},
["Ensemble : 5.0 – PLATE_RAIDPALADIN_L_01 – Rouge"] = {
435766,
},
["Ensemble : 5.0 – PLATE_RAIDPALADIN_L_01 – Noir"] = {
435767,
},
["Ensemble : 5.0 – PLATE_RAIDPALADIN_L_01 – Blanc"] = {
435768,
},
["Ensemble : 5.0 – PLATE_RAIDPALADIN_M_01 – Blanc"] = {
435769,
},
["Ensemble : 5.0 – PLATE_RAIDPALADIN_M_01 – Or"] = {
435770,
},
["Ensemble : 5.0 – PLATE_RAIDPALADIN_M_01 – Argent"] = {
435771,
},
["Ensemble : 5.0 – PLATE_RAIDPALADIN_N_01 – Bleu"] = {
435772,
},
["Ensemble : 5.0 – PLATE_RAIDPALADIN_N_01 – Original"] = {
435774,
},
["Ensemble : 5.0 – PLATE_RAIDPALADIN_N_01 – Sombre"] = {
435775,
},
["Ensemble : 5.0 – PLATE_RAIDWARRIOR_L_01 – Or"] = {
435776,
},
["Ensemble : 5.0 – PLATE_RAIDWARRIOR_L_01 – Noir"] = {
435777,
},
["Ensemble : 5.0 – PLATE_RAIDWARRIOR_L_01 – Rouge"] = {
435778,
},
["Ensemble : 5.0 – PLATE_RAIDWARRIOR_L_01 – Argent"] = {
435779,
},
["Ensemble : 5.0 – PLATE_RAIDWARRIOR_M_01 – Or"] = {
435780,
},
["Ensemble : 5.0 – PLATE_RAIDWARRIOR_M_01 – Argent"] = {
435781,
},
["Ensemble : 5.0 – PLATE_RAIDWARRIOR_M_01 – Sombre"] = {
435782,
},
["Ensemble : 5.0 – PLATE_RAIDWARRIOR_N_01 – Violet"] = {
435783,
},
["Ensemble : 5.0 – PLATE_RAIDWARRIOR_N_01 – Rouge"] = {
435784,
},
["Ensemble : 5.0 – PLATE_RAIDWARRIOR_N_01 – Marron"] = {
435785,
},
["Goutte de miel-feu"] = {
435786,
},
["Conversation – Bras 1re partie"] = {
435787,
},
["Coupures braisées"] = {
435789,
},
["Conversation – Bras 2e partie"] = {
435790,
},
["Jaillissement collant"] = {
435793,
439792,
439793,
},
["Conversation en cours"] = {
435795,
},
["Annuler l’aura Conversation en cours"] = {
435796,
},
["Annuler toutes les conversations et auras"] = {
435798,
},
["Bombardement de feu-sacré"] = {
435799,
},
["Conversation – Bras 3e partie"] = {
435805,
},
["Jury soudoyé"] = {
435807,
},
["Couverture – Bras 3e partie"] = {
435808,
},
["Couverture – Bras 2e partie"] = {
435809,
},
["Couverture – Bras 1ère partie"] = {
435810,
},
["Champifleur"] = {
435811,
},
["Champifleur luxuriant"] = {
435812,
},
["Couverture – Famille de Faerin"] = {
435814,
},
["Conversation – Famille de Faerin"] = {
435815,
},
["Détruire l’évènement"] = {
435817,
},
["Pose-appât"] = {
435821,
},
["Orbinide"] = {
435822,
},
["Floraison bénie"] = {
435823,
},
["Conversation – Empire de Faerin"] = {
435824,
},
["Couverture – Empire de Faerin"] = {
435825,
},
["Lance d’Arathor"] = {
435826,
},
["Pose-appât luxuriante"] = {
435829,
},
["Orbinide luxuriant"] = {
435830,
},
["Floraison bénie luxuriante"] = {
435834,
},
["Lance d’Arathor luxuriante"] = {
435836,
},
["Champifleur cristallisé"] = {
435838,
},
["Champifleur altéré"] = {
435840,
},
["Champifleur irradié"] = {
435843,
},
["Conversation – Anduin jeux de société"] = {
435845,
},
["Couverture – Anduin jeux de société"] = {
435846,
},
["Champifleur fusiospore"] = {
435850,
},
["Champifleur camouflé"] = {
435851,
},
["Conversation – Anduin jeux de société 2e partie"] = {
435852,
},
["Couverture – Anduin jeux de société 2e partie"] = {
435853,
},
["Conversation – Anduin jeux de société 3e partie"] = {
435855,
},
["Couverture – Anduin jeux de société 3e partie"] = {
435856,
},
["Pose-appât cristallisée"] = {
435857,
},
["Pose-appât altérée"] = {
435858,
},
["Pose-appât irradiée"] = {
435859,
},
["Pose-appât camouflée"] = {
435860,
},
["Pose-appât fusiospore"] = {
435861,
},
["Orbinide cristallisé"] = {
435862,
},
["Descente en parachute"] = {
435863,
},
["Orbinide altéré"] = {
435864,
},
["Orbinide irradié"] = {
435865,
},
["Orbinide camouflé"] = {
435866,
},
["Orbinide fusiospore"] = {
435867,
},
["Floraison bénie cristallisée"] = {
435870,
},
["Floraison bénie irradiée"] = {
435871,
},
["Floraison bénie camouflée"] = {
435872,
},
["Floraison bénie fusiospore"] = {
435873,
},
["Conversation – Anduin Hurlevent"] = {
435875,
},
["Couverture – Anduin Hurlevent"] = {
435876,
},
["Lance d’Arathor cristallisée"] = {
435877,
},
["Lance d’Arathor irradiée"] = {
435878,
},
["Lance d’Arathor camouflée"] = {
435879,
},
["Lance d’Arathor fusiospore"] = {
435880,
},
["Bougie parfumée au café"] = {
435882,
435885,
435889,
},
["Encens allumé"] = {
435883,
},
["Conversation – Anduin Irion"] = {
435887,
},
["Couverture – Anduin Irion"] = {
435888,
},
["Prendre le temps"] = {
435987,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Thrall CDI Swap (RPS)"] = {
435988,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Olbarig CDI Swap (RPS)"] = {
435989,
},
["Parasitic Infestation Jump Dummy"] = {
435990,
},
["Moussaillon vulgaire"] = {
436005,
},
["[DNT] Purchase Buckle"] = {
436007,
},
["[DNT] Conversation Begin"] = {
436010,
},
["Flutouille !"] = {
436012,
},
["[DNT] Conversation Finish"] = {
436015,
},
["[DNT] PvP Pit Recovery Stun Aura"] = {
436016,
},
["Gambit de la Lumière"] = {
436019,
448612,
457033,
457040,
457332,
},
["[DNT] Anvil Spark"] = {
436021,
436022,
},
["Chaînes de chasse"] = {
436029,
436031,
436049,
436052,
436062,
436173,
436174,
436211,
436213,
436215,
436223,
436224,
436229,
436231,
436232,
436233,
436234,
436240,
436241,
436242,
436243,
436244,
443253,
443778,
443780,
443782,
443789,
},
["Invocation de pièce de jeu 0"] = {
436034,
},
["Éclaireur Heaumevoie – Aura d’apparition"] = {
436038,
},
["Invocation de pièce adverse 1"] = {
436040,
457035,
457335,
},
["Publicité pour le chapeau de désinsectisation"] = {
436045,
},
["Assaut sacré"] = {
436054,
436056,
436057,
436060,
449190,
},
["[DNT] Keg Leg Pose"] = {
436055,
},
["Arcane Debuff [DNT]"] = {
436058,
},
["Avancée de chasse"] = {
436061,
436063,
436144,
436225,
436226,
436227,
436235,
436236,
436237,
436245,
436247,
436248,
},
["TalkNoSheathe>TalkNoSheathe [DNT]"] = {
436066,
},
["Conversation Aura: TalkNoSheathe/Exclamation [DNT]"] = {
436067,
},
["[DNT] Salty Sima Pose"] = {
436071,
},
["Apparition d’un carreau de baliste"] = {
436077,
440713,
},
["[DNT] Pincushion Pose"] = {
436079,
},
["Établir le lien bienfaiteur"] = {
436085,
436088,
},
["Garde de Flambarc"] = {
436086,
436092,
},
["[DNT] Jib Pirate Pose"] = {
436087,
},
["Lien bienfaiteur établi"] = {
436089,
},
["Défaire le lien bienfaiteur"] = {
436090,
},
["[DNT] Gretchen Pose"] = {
436093,
},
["Laisser la pièce de jeu"] = {
436095,
448594,
448767,
},
["Déposer"] = {
436096,
},
["Flammes sacrées placées"] = {
436099,
},
["Holding Healthstone [DNT]"] = {
436101,
},
["Fel Cosmetic [DNT]"] = {
436102,
},
["Burrow Spawn [DNT]"] = {
436105,
463265,
},
["Base de sable"] = {
436107,
},
["Generic Beam [DNT]"] = {
436109,
1282569,
},
["Rayon d’eau bouillonnante"] = {
436110,
},
["Sandstorm Beam [DNT]"] = {
436111,
461619,
},
["[DNT] Cosmetic Lightning Beam"] = {
436113,
},
["Déchirure de causalité"] = {
436117,
},
["Fragmentation inexplicable"] = {
436118,
436121,
436122,
436125,
436839,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Thrall Rename (RPS)"] = {
436119,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Olbarig Rename (RPS)"] = {
436120,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Thrall Axe Swap (RPS)"] = {
436123,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Olbarig Hammer Swap (RPS)"] = {
436126,
},
["Pioche brise-poussière"] = {
436133,
436134,
436151,
},
["Arcane Missile [DNT]"] = {
436140,
},
["Courant terrestre"] = {
436148,
},
["Puissance de Thorim"] = {
436152,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Weapon Swaps (RPS)"] = {
436154,
},
["Actions adverses"] = {
436155,
457070,
457391,
},
["Charades…"] = {
436160,
},
["Jaina Teleport [DNT]"] = {
436163,
449029,
},
["Screen Shake [DNT]"] = {
436169,
},
["Aspersion de phéromones d’agressivité"] = {
436175,
441623,
},
["Fiole de phéromones agressives"] = {
436176,
441670,
455949,
456629,
},
["[DNT] Barrel Glider - Gravity Force"] = {
436184,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Post RTC (RPS)"] = {
436185,
},
["Very Dead [DNT]"] = {
436187,
},
["Mastodonte attaque sol"] = {
436188,
},
["[DNT] Trigger RTC"] = {
436196,
},
["[DNT] RP Spawn Trigger"] = {
436199,
},
["Accumulation de nuages"] = {
436201,
},
["Piétinement féroce"] = {
436205,
436246,
459229,
459230,
},
["[DNT] Spawn Jump"] = {
436206,
439065,
1217329,
1217363,
},
["[DNT] Vehicle Anim"] = {
436210,
},
["Vehicle Power Bar [DNT]"] = {
436218,
436221,
436259,
},
["File d’attente d’incantation : Égide de Forgefer"] = {
436219,
},
["Changer de pièce"] = {
436222,
},
["[DNT[ Vomit"] = {
436253,
},
["Claquereau toxique"] = {
436254,
436298,
436307,
436308,
436309,
436310,
436311,
436312,
443991,
443994,
443996,
443997,
},
["Aperçu de Renilash"] = {
436260,
436262,
436264,
},
["Toile de traqueur"] = {
436261,
439502,
441451,
441452,
},
["Sombrefeu"] = {
436265,
436267,
436269,
},
["Vous avez gagné !"] = {
436266,
457584,
457585,
},
["Avez-vous perdu ?"] = {
436268,
448539,
458005,
},
["Vous avez perdu !"] = {
436270,
457582,
457583,
},
["Éclaboussure de géant des montagnes"] = {
436273,
},
["Éveil grondant"] = {
436275,
},
["Transform: Visage -> Dragon (Eternus, Infinite) [DNT]"] = {
436290,
},
["[DNT] Infinite Breath"] = {
436291,
},
["Écho infini"] = {
436292,
},
["Tension aquatique"] = {
436294,
},
["[DNT] Kobold Carry"] = {
436296,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Summoning Conversation Triggers (RPS)"] = {
436297,
},
["[DNT] Alt Skip - Teleport"] = {
436299,
},
["Application de baume élémentaire"] = {
436302,
436845,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Remove Summoning Conversation Triggers (RPS)"] = {
436303,
},
["Bonus de lumière"] = {
436305,
455669,
},
["Bottes légères"] = {
436313,
436317,
436318,
},
["Charge légère"] = {
436314,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Rook Ritual Approach Convo (RPS)"] = {
436315,
},
["Heurtoir de lumière"] = {
436316,
},
["Réapplication de bonus de lumière"] = {
436319,
},
["[DNT] Da'kash Idle Pose"] = {
436320,
},
["[DNT] Time Anomaly"] = {
436328,
},
["[DNT]Summon"] = {
436331,
1246967,
1259095,
1280325,
},
["[DNT] Trigger RP"] = {
436337,
},
["Hyper productivité"] = {
436339,
},
["Structure forgée par les Titans"] = {
436340,
},
["Ingurgiter des minerais"] = {
436341,
460840,
},
["Afflux d’azérite"] = {
436344,
451897,
451903,
451940,
452128,
},
["Kill Credit - XSmall [DNT]"] = {
436350,
},
["Gemme mémorielle oubliée depuis longtemps"] = {
436352,
},
["Assister aux derniers instants"] = {
436354,
},
["Scissions terrestres"] = {
436356,
},
["Memory Gem Visual"] = {
436357,
},
["Démolissage"] = {
436358,
440884,
440886,
440888,
464112,
464113,
1218055,
1218056,
1221384,
},
["Ping de bolet-collet"] = {
436361,
},
["[DNT]Summon Bloodfeasters"] = {
436362,
},
["[DNT] Void Zone Tutorial Proc Aura"] = {
436363,
},
["Présence masquée"] = {
436366,
},
["[DNT] Void Zone Tutorial - Use Item Kill Credit"] = {
436369,
},
["[DNT] Abandon Q6"] = {
436384,
},
["[DNT] 11.0 Z1 - Max Level - 06A - Trigger Sparring (RPS)"] = {
436388,
},
["[DNT] Void Zone Tutorial Complete"] = {
436389,
},
["[DNT] Alliance Movie + Port"] = {
436396,
},
["[DNT] 11.0 Z1 - Max Level - 07A - Trainee Rename (RPS)"] = {
436397,
},
["AAARH !"] = {
436401,
},
["[DNT] Detection Aura"] = {
436402,
458897,
},
["[DNT] Summon Ghost"] = {
436406,
442544,
},
["Summon Spiders on Egg Trap [DNT]"] = {
436407,
},
["[DNT] Ghost Spawn Spell"] = {
436409,
},
["[DNT] 11.0 Z1 - Max Level - Fight Circle Chosen (RPS)"] = {
436410,
},
["[DNT] Kobold Back Dynamite"] = {
436411,
},
["[DNT] Ghost Copy Appearance"] = {
436415,
},
["Masquage de phéromones"] = {
436416,
},
["Kobyss Killed [DNT]"] = {
436417,
436418,
},
["Bowblayze Armaments [DNT]"] = {
436423,
439063,
1250977,
},
["[DNT] Revived Spell"] = {
436424,
},
["Supplanter Extraction d’une gemme"] = {
436522,
},
["Supplanter Sables de désagrégation"] = {
436525,
},
["Combiner les gemmes"] = {
436535,
436544,
436546,
436547,
436548,
436549,
436550,
436551,
436552,
436553,
436554,
436555,
436556,
436557,
436558,
436559,
436560,
436561,
445307,
445308,
445309,
445310,
445313,
445315,
},
["Souvenir de vengeance"] = {
436583,
436584,
436585,
},
["Lucioles dispersées"] = {
436591,
},
["Canon à argent"] = {
436592,
436598,
436599,
436600,
436624,
436977,
436978,
436989,
},
["[DNT] Damage Proc Value Print"] = {
436593,
},
["[DNT] Coin Ricochet"] = {
436594,
},
["Roquettes de colle gobeline"] = {
436601,
436602,
436603,
436604,
},
["[DNT] Captain Hozen Idle"] = {
436607,
},
["[DNT] Big Jim Idle"] = {
436613,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - 2HL1 (RPS)"] = {
436615,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - 2HL2 (RPS)"] = {
436616,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - 2HL3 (RPS)"] = {
436617,
},
["(DNT) Kill Credit: Burrow Collapsed"] = {
436618,
},
["L’embuscade"] = {
436625,
436626,
436632,
436648,
436744,
436747,
436754,
436798,
443073,
443074,
},
["[DNT]Wayward Niffen Kill Creddit"] = {
436628,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - S&B1 (RPS)"] = {
436629,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - S&B2 (RPS)"] = {
436630,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - S&B3 (RPS)"] = {
436631,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - S&B0 (RPS)"] = {
436633,
},
["[DNT] Starter Pirate Gear - Offhand"] = {
436635,
},
["Conversation d’apprentissage"] = {
436636,
436638,
},
["Ricochet ardent"] = {
436637,
436640,
436642,
436644,
436646,
436647,
436662,
437857,
463182,
463183,
},
["[DNT] Wargame Tutorial pt 1 kill credit"] = {
436639,
},
["(DNT) Wargame: Knight Spell Override"] = {
436649,
},
["[DNT]Ping Niffen to Talk"] = {
436650,
},
["Objet de test C"] = {
436651,
},
["Tir de pièce"] = {
436654,
},
["Durée de la tâche de rechange"] = {
436656,
},
["[DNT] Learn Timerunning Utility Spells"] = {
436658,
},
["(DNT) Wargame: Cleric Spell Override"] = {
436659,
},
["(DNT) Wargame: Castle Spell Override"] = {
436660,
},
["Glacé et braisé"] = {
436661,
},
["Lancer de miel-feu"] = {
436681,
},
["Dire à l’adversaire de commencer ses actions"] = {
436682,
},
["Nav Aura [DNT]"] = {
436683,
},
["[DNT] Invis Transform"] = {
436684,
},
["Serres lugubres"] = {
436687,
443586,
443595,
},
["Réparation de la soie"] = {
436688,
},
["Pointes ravageuses"] = {
436697,
436698,
436745,
436746,
436769,
},
["Monture vicieuse de joaillier"] = {
436700,
1261765,
},
["Monture vicieuse de joaillier – amélioration"] = {
436701,
436702,
436725,
436726,
436727,
1280773,
1280775,
1280776,
},
["Monture vicieuse de joaillier – plus aucune amélioration"] = {
436703,
},
["Zed-Zed ZZ examine la centrale électrique"] = {
436716,
},
["Appât à jeune araignée"] = {
436717,
},
["Effet de zone énorme"] = {
436719,
},
["Analyse ZZ de Zed-Zed"] = {
436721,
},
["Hologramme de Dagran – Centrale électrique d’Ombreveine"] = {
436729,
},
["[DNT] Cosmetic Bite"] = {
436733,
},
["[DNT] Cosmetic Bite (Jump)"] = {
436734,
},
["[DNT] RP Detection Aura"] = {
436738,
1238032,
},
["Essence de mana"] = {
436740,
},
["[DNT] 11.0 Z1 - Max Level - Equip the Earthen - Give Shield (RPS)"] = {
436752,
},
["Silence des morts"] = {
436753,
},
["<DNT> Spawn Portal"] = {
436755,
},
["<DNT> Teleport"] = {
436756,
439607,
440200,
440284,
440302,
445008,
445009,
445010,
445011,
447493,
449041,
451057,
463308,
1223508,
1228300,
1228307,
1240261,
1270978,
1270984,
1270986,
1270987,
1300070,
1300498,
1311617,
1311621,
1311623,
1311625,
},
["[DNT] Sonic Channel RP"] = {
436760,
436761,
436767,
},
["On Quest Accept - Korgran"] = {
436765,
},
["[DNT]Taking it to go"] = {
436772,
},
["[DNT] Maintain Stasis"] = {
436773,
},
["[DNT]Wrapping it up"] = {
436774,
},
["Pattes d’araignée"] = {
436775,
},
["Coup fourré"] = {
436776,
436786,
},
["Void Crystal [DNT]"] = {
436780,
1218397,
},
["Essaim infestant"] = {
436781,
436782,
436783,
436784,
},
["[DNT] Cosmetic Explosion"] = {
436788,
},
["Holding Bottle [DNT]"] = {
436790,
},
["Holding Mead Mug [DNT]"] = {
436791,
439015,
442720,
457734,
},
["Acclamation"] = {
436796,
451432,
451433,
},
["On Quest Accept - Urtago"] = {
436797,
},
["Liquefy"] = {
436801,
440883,
440885,
},
["[DNT] Override Button 2"] = {
436803,
},
["Acide"] = {
436805,
437077,
437078,
441087,
449816,
449823,
452376,
},
["Acclamation rugissante"] = {
436808,
},
["Infusing Honey [DNT]"] = {
436809,
},
["Carrying Keg [DNT]"] = {
436810,
},
["[DNT] Harmot Elemental Channel"] = {
436811,
},
["Don de vestige brisé"] = {
436814,
436815,
},
["[DNT] Hold Earth Magic"] = {
436832,
464183,
464185,
},
["[DNT] Summon Elemental"] = {
436838,
465313,
1285463,
1285464,
},
["[DNT] 11.0 Z1 - Max Level - Equip the Earthen - Give Rifle (RPS)"] = {
436840,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - Ranged - Fire (RPS)"] = {
436842,
},
["Vignette Jump Aura [DNT]"] = {
436843,
},
["[DNT] Brew Pick Ups"] = {
436846,
},
["Vignette Send Event Spawn [DNT]"] = {
436847,
},
["Mention de canalisation de putréfaction"] = {
436857,
},
["Raining Gold Visual (DNT)"] = {
436860,
},
["Gemmes fracturées"] = {
436869,
},
["[DNT] 11.0 Z1 - Max Level - 06B - Give Player Rifle (RPS)"] = {
436871,
},
["Gemmes inertes"] = {
436875,
},
["Émeraude renforcée"] = {
436878,
},
["Onyx renforcé"] = {
436879,
},
["Rubis renforcé"] = {
436880,
},
["Saphir renforcé"] = {
436881,
},
["Grondement étrange"] = {
436883,
},
["[DNT] 11.0 Z1 - Max Level - 06B - Give Player Shield (RPS)"] = {
436884,
},
["[DNT] 11.0 Z1 - Max Level - 06B - Give Player Sword (RPS)"] = {
436885,
},
["[DNT] 11.0 Z1 - Max Level - 06B - Give Player Axe (RPS)"] = {
436886,
},
["Accept Ping [DNT]"] = {
436887,
439635,
},
["[DNT] 11.0 Z1 - Max Level - Equip the Earthen - Give Sword (RPS)"] = {
436888,
},
["Vignette Boss Rumble [DNT]"] = {
436894,
},
["Play Convo [DNT]"] = {
436898,
468254,
},
["Fil déchirant"] = {
436905,
436910,
436911,
436921,
},
["Accès au tunnel"] = {
436913,
436983,
451993,
},
["Strange Rumbling Visual [DNT]"] = {
436918,
},
["Tissage"] = {
436922,
},
["[DNT] 11.0 Z1 - Max Level - Equip the Earthen - Give Axe (RPS)"] = {
436924,
},
["Tissé"] = {
436925,
},
["Vignette Boss Alive Check [HCR]"] = {
436947,
},
["On Quest Accept - Fallside Outpost -  Q11"] = {
436948,
},
["Old God Aura stack = 1"] = {
436953,
},
["Old God Aura stack = 2"] = {
436954,
},
["Warband Bank Summon CD Reduction 1 (DNT)"] = {
436955,
},
["Old God Aura stack = 3"] = {
436957,
},
["Old God Aura stack = 4"] = {
436960,
441188,
},
["Old God Aura stack = 5"] = {
436961,
},
["[DNT] Award Approval"] = {
436962,
437453,
},
["[DNT] Bullet Ricochet"] = {
436965,
},
["Déterrer un ami vert"] = {
436967,
},
["Strange Rumble Periodic Aura [DNT]"] = {
436974,
},
["Warband Bank Summon CD Reduction 2 (DNT)"] = {
436976,
},
["Plumage de l’espoir"] = {
436984,
437007,
437065,
437092,
},
["Outil arathi"] = {
436988,
},
["Bannière de guerre sureki"] = {
436991,
436994,
436995,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry Crate 01"] = {
436992,
},
["[DEPRECATED][DNT] Random Summon Cover"] = {
437000,
},
["Accompagnement"] = {
437004,
},
["[DNT] Ushering"] = {
437006,
},
["Tempête de vie"] = {
437011,
437014,
437016,
437064,
437084,
437125,
438313,
438829,
438831,
443338,
443340,
},
["Cage à crabes"] = {
437012,
437015,
},
["Chat !"] = {
437013,
},
["Collecte de minerai"] = {
437017,
451027,
},
["Bannière de guerre kaheti"] = {
437019,
437020,
437021,
},
["Nerubian Swarmer - Carry Mine [DNT]"] = {
437022,
},
["Temp Explosion [DNT]"] = {
437026,
},
["Blasphémite inerte"] = {
437034,
},
["[DNT] Portal to the Windward Isle"] = {
437035,
},
["[DNT] Portal to Paw'don Village"] = {
437036,
},
["[DNT] 11.0 Z1 - Max Level - 06A - Go Away Aura (RPS)"] = {
437037,
},
["Finale de téléportation"] = {
437038,
},
["[DNT] Acquire Renewed Proto-Drake"] = {
437039,
},
["[DNT] Acquire Windborne Velocidrake"] = {
437040,
},
["[DNT] Acquire Highland Drake"] = {
437041,
},
["[DNT] Acquire Cliffside Wylderdrake"] = {
437042,
},
["Vie en noyade"] = {
437044,
437046,
},
["[DNT] 11.0 Z1 - Max Level - Spar with Earthen - Spot Chosen (RPS)"] = {
437045,
},
["[DNT] 11.0 Z1 - Max Level - Spar with Earthen - Spot Occupied by Rifle (RPS)"] = {
437047,
},
["[DNT] 11.0 Z1 - Max Level - Spar with Earthen - Spot Occupied by 2H (RPS)"] = {
437048,
},
["[DNT] 11.0 Z1 - Max Level - Spar with Earthen - Spot Occupied by S&B (RPS)"] = {
437049,
},
["[DNT] 11.0 Z1 - Max Level - Spar with Earthen - Spot Occupied by Unarmed (RPS)"] = {
437050,
},
["[DNT] 11.0 Z1 - Max Level - Spar with Earthen - Spot Occupied by Fight Circle (RPS)"] = {
437051,
},
["Lumière de bougie !"] = {
437052,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - Ranged - Load (RPS)"] = {
437056,
},
["Enfants arathis"] = {
437060,
437080,
1303863,
},
["[DNT] Dragonriding Tutorial 1"] = {
437061,
},
["Rétablissement visqueux"] = {
437062,
},
["[DNT] Containment - Cover - Gliding"] = {
437066,
},
["Ami fongique vert"] = {
437069,
437196,
},
["Corroded Veins"] = {
437070,
437071,
},
["Lecture de plans"] = {
437076,
437085,
},
["Cieux crépitants"] = {
437079,
},
["[DNT] Containment - Aura"] = {
437081,
},
["[DNT] Dragonriding Tutorial 2"] = {
437082,
},
["[DNT] Containment - Gliding Force"] = {
437083,
},
["Noxious Rupture"] = {
437086,
437456,
},
["[DNT] Dragonriding Tutorial 3"] = {
437088,
},
["Cosmetic Channel - Sleep Zzz - Canceled Upon Combat [DNT]"] = {
437091,
},
["[DNT] Dragonriding Tutorial 4"] = {
437094,
},
["Lancer de colle"] = {
437096,
},
["Mérou sombrœil"] = {
437097,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - Unarmed - Trigger 01 (RPS)"] = {
437098,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - Unarmed - Trigger 02 (RPS)"] = {
437099,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - Unarmed - Trigger 03 (RPS)"] = {
437100,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - Unarmed - Trigger 04 (RPS)"] = {
437101,
},
["JdR Bulle de dialogue d’Umbric"] = {
437109,
},
["Canonnade de Labarrique"] = {
437110,
437112,
437113,
437117,
437126,
437128,
437133,
437135,
437136,
},
["Entraînement de Valarjar"] = {
437111,
},
["JdR Bulle de dialogue de l’Arpenteur des ombres"] = {
437115,
},
["Sursaut de puissance"] = {
437118,
437121,
},
["[DNT] Dragonriding Alt Skip"] = {
437119,
},
["JdR Bulle de dialogue de Khadgar"] = {
437120,
},
["Enjolivement"] = {
437127,
},
["Hates nerubians [DNT]"] = {
437130,
},
["Hates kobyss [DNT]"] = {
437131,
},
["Signe au personnage-joueur"] = {
437137,
},
["Déterrer un ami bleu"] = {
437139,
},
["Déterrer un ami rouge"] = {
437140,
},
["Ami fongique bleu"] = {
437141,
438702,
},
["Ami fongique rouge"] = {
437142,
438800,
453024,
},
["[DNT] Korgran Lantern"] = {
437145,
},
["[DNT] Keg Leg's Cannonade Exclusion Aura"] = {
437150,
},
["[DNT] Beat Up"] = {
437154,
469607,
},
["Réalignez la console !"] = {
437155,
437973,
},
["Resserrez le tuyau !"] = {
437156,
437947,
},
["[DNT] Korgran Horn"] = {
437157,
},
["Vérifiez les mesures !"] = {
437158,
437975,
},
["Relâchez la pression !"] = {
437159,
437977,
},
["Réparations terminées"] = {
437160,
},
["Polly l’Emplumée"] = {
437162,
},
["Apprendre le sort : Polly l’Emplumée"] = {
437164,
},
["[DNT] Korgran Shutdown"] = {
437166,
},
["Conversation: NPCs Move"] = {
437178,
443366,
},
["[DNT] Spotlight On Me"] = {
437208,
},
["Caisse de poulets"] = {
437263,
437273,
437274,
437279,
437282,
437290,
441225,
441226,
},
["[DNT] Horde Movie + Port"] = {
437288,
},
["[DNT] Portal to Honeydew Village"] = {
437297,
},
["[DNT] Client - Harvestbot - Rush"] = {
437298,
437408,
},
["Summary Text [DNT]"] = {
437308,
},
["Extraction des glandes à venin"] = {
437318,
},
["Plaie des reines"] = {
437342,
437343,
437469,
448862,
463273,
463276,
470503,
},
["Fantôme du Néant"] = {
437371,
438748,
471174,
1235278,
1235279,
},
["Giberne à munitions rapide"] = {
437373,
},
["[DNT] Jetpack"] = {
437414,
461893,
461999,
1219056,
},
["[DNT] Rigged Chest Stalker"] = {
437422,
},
["Mineur invoqué"] = {
437437,
441233,
},
["Au bout d’une toile"] = {
437447,
437448,
},
["Sac à en-cas"] = {
437460,
437591,
437879,
},
["[DNT] Cleaning Mug"] = {
437466,
444817,
},
["[DNT] 11.0 Z1 - Max Level - 06 - Quest Pair Complete - Horde (RPS)"] = {
437484,
},
["[DNT] 11.0 Z1 - Max Level - 06 - Quest Pair Complete - Alliance (RPS)"] = {
437485,
},
["[DNT] 11.0 Z1 - Max Level - 06 - Quest Pair Started - Horde (RPS)"] = {
437486,
},
["[DNT] 11.0 Z1 - Max Level - 06 - Quest Pair Started - Alliance (RPS)"] = {
437488,
},
["[DNT] 11.0 Z1 - Max Level - 06 - Conversations - Start (RPS)"] = {
437492,
},
["[DNT] 11.0 Z1 - Max Level - 06 - Conversations - End (RPS)"] = {
437493,
},
["Hologramme de Dagran – Accepter la quête – Centrale électrique d’Ombreveine"] = {
437494,
},
["Transformation élémentaire"] = {
437495,
437655,
437727,
437750,
437929,
437979,
437989,
438005,
438120,
438384,
438389,
438390,
438484,
438489,
},
["Sac de deniers pillés"] = {
437507,
},
["Coffre de deniers pillés"] = {
437510,
},
["Apprendre le sort : Étalon des marées argenté"] = {
437516,
},
["Apprendre le sort : Plumocéan royal"] = {
437517,
},
["Toxine réactive"] = {
437534,
437586,
437592,
437602,
440462,
441622,
451321,
451324,
452219,
452220,
452258,
452278,
453786,
453787,
454044,
454866,
455946,
455950,
456012,
456623,
460820,
},
["11.0 Z2 - Max Level - Q8 - PING - Dagran Quest Accept Conversation"] = {
437536,
},
["Ping a Creature with a StringID that’s Near You"] = {
437548,
},
["Lithification"] = {
437550,
},
["Attrapable"] = {
437578,
},
["11.0 Z2 - Max Level - Q8 - PING - Dagran Inside Station Conversation 1"] = {
437588,
},
["[DNT] Duck Boss Summon"] = {
437599,
},
["Glamrok"] = {
437601,
439955,
},
["Parangon du pillage"] = {
437606,
},
["[DNT] 11.0 Z1 - Max Level - 07 - Stray Kill Credit (RPS)"] = {
437608,
},
["Nettoyage des débris"] = {
437612,
},
["Reactive Froth"] = {
437614,
},
["Pulling Overgrowth KC [DNT]"] = {
437623,
},
["Arrachage des broussailles"] = {
437624,
437626,
},
["Réaction toxique"] = {
437625,
460133,
},
["Fusée de signalisation de Sainte-Chute"] = {
437628,
437643,
},
["Toxine écumeuse"] = {
437632,
451703,
464638,
},
["Fusée de signalisation de l’Audacieux"] = {
437636,
},
["Zed-Zed ZZ examine la salle des tuyaux"] = {
437667,
},
["11.0 Z2 - Max Level - Q8 - PING - Dagran Inside Pipe Room Conversation"] = {
437672,
},
["[DNT] Void Zone - Grant Experience - Plunder Chest - Small"] = {
437675,
},
["[DNT] Void Zone - Grant Experience - Plunder Chest - Medium"] = {
437676,
},
["[DNT] Void Zone - Grant Experience - Plunder Chest - Large"] = {
437678,
},
["Explosif murmurant"] = {
437681,
},
["[PH] Explosive"] = {
437687,
},
["Heurt de secousses"] = {
437700,
438512,
438515,
447271,
447273,
447275,
},
["Vagues toxiques"] = {
437704,
438475,
438481,
441740,
457981,
464669,
464673,
},
["Annulations de gardien"] = {
437706,
},
["Déguiseur en canard"] = {
437726,
},
["Explosifs pillés"] = {
437759,
},
["Grief aérien"] = {
437777,
437798,
438814,
438815,
438816,
438817,
438818,
438819,
},
["(DNT) Kill Credit: Log Entry Found"] = {
437782,
},
["Atomisation"] = {
437786,
437790,
1219223,
1221110,
1225444,
1225445,
1225448,
1226334,
1231092,
1245758,
1245760,
1246120,
1260890,
1310026,
},
["Bombardement de Lumière"] = {
437815,
},
["[DNT] Client - Airship Bombardment"] = {
437816,
437946,
},
["Atteindre 0 % à 0,6 s"] = {
437826,
},
["[DNT] Containment Knockback - Cover"] = {
437827,
},
["[DNT] Containment Knockback - Knockback"] = {
437828,
},
["11.0 Z2 – Niveau max. – Ch 3 – Q3 – Désembouage de ZZ"] = {
437836,
441586,
},
["Rayon de désembouage"] = {
437842,
},
["Creating Storm [DNT]"] = {
437858,
437980,
},
["Timer [DNT]"] = {
437895,
1252182,
},
["Déverrouiller le déguisement de canard noir"] = {
437903,
},
["Déverrouiller le déguisement de canard marron"] = {
437910,
},
["Déverrouiller le déguisement de canard colvert"] = {
437911,
},
["Get New Job [DNT]"] = {
437940,
},
["Fail Job [DNT]"] = {
437941,
},
["[DNT] Teleport - Distract - Face Center of Map"] = {
437942,
},
["[DNT] Break My Leg"] = {
437945,
},
["Éruption de fournaise"] = {
437956,
},
["Émetteur d’arc"] = {
437962,
},
["[DNT] Player Spawn Mount - Cancel Aura"] = {
437966,
},
["Déverrouiller le déguisement de canard rose"] = {
437967,
},
["Déverrouiller le déguisement de canard blanc"] = {
437970,
},
["Déverrouiller le déguisement de canard jaune"] = {
437974,
},
["Moussaillon"] = {
438007,
},
["Beuglements affamés"] = {
438012,
458073,
458074,
},
["Balafre de lumière"] = {
438015,
},
["Casse-croûte"] = {
438025,
438593,
438651,
1227444,
1227695,
},
["Second"] = {
438029,
},
["Boucanier"] = {
438034,
},
["Matelot"] = {
438037,
},
["Tricorne empanaché minuscule"] = {
438055,
},
["Void Aura [DNT]"] = {
438060,
},
["Rannan and the party are heading to the island [DNT]"] = {
438067,
},
["Massacre du crépuscule"] = {
438139,
438141,
438145,
438153,
438245,
440685,
1237106,
1237107,
1237108,
1237109,
},
["Appel de Grignote-bougie"] = {
438174,
},
["[DNT] Timerunning Safe Zone"] = {
438209,
},
["Shadowvein - Rubble Cleared Credit [DNT]"] = {
438213,
},
["Chaîne du Vide"] = {
438232,
},
["Ping de chariot de mine"] = {
438242,
},
["Seigneur de l’essaim"] = {
438247,
},
["[DNT]Peaceful Beetle"] = {
438251,
},
["Renforcement de porteur"] = {
438253,
440978,
},
["La fête nœud fait que commencer !"] = {
438264,
},
["[DNT] On Fire!"] = {
438265,
446266,
},
["Grenade odoriférante"] = {
438274,
},
["[DNT] Fire Trail"] = {
438278,
},
["Invocation de boule de poils"] = {
438281,
438284,
},
["Ping Orb [DNT] (reuse)"] = {
438311,
},
["[DNT]Niffen Kill Credit Spell"] = {
438315,
},
["Entropie cataclysmique"] = {
438355,
460629,
460630,
},
["[PH] Antitoxin"] = {
438359,
},
["[DNT] Out of Bounds!"] = {
438373,
443719,
452667,
},
["Nuages de spores corruptrices"] = {
438392,
},
["Bière de vie"] = {
438407,
439354,
439399,
},
["[DNT] Match Quest Started"] = {
438411,
},
["[DNT] Match Quest Ended"] = {
438412,
},
["[DNT] Daily Bonus Quest Started"] = {
438417,
},
["[DNT] Daily Bonus Quest Ended"] = {
438418,
},
["Aura de synchro d’Épandeur de fournaise"] = {
438444,
438500,
},
["Tourelle d’épandeur de fournaise"] = {
438445,
},
["[DNT] Fire Explosion"] = {
438448,
},
["Assaut diaphane"] = {
438473,
438954,
438958,
438959,
438960,
438966,
},
["Alerte stridente"] = {
438476,
438494,
438495,
439040,
439046,
439059,
},
["Épandeur de fournaise"] = {
438483,
},
["Renom de l’équipage de Labarrique"] = {
438485,
},
["Sens des secousses"] = {
438486,
},
["En combat"] = {
438492,
449843,
449844,
450207,
450208,
450209,
450210,
462978,
462979,
462981,
463060,
465179,
465180,
1227387,
1227391,
1232997,
1232998,
1232999,
1233000,
1233001,
1233002,
1250104,
1250206,
1251217,
1251218,
1254065,
1254072,
1262399,
1263844,
1264641,
1293105,
1301573,
},
["Dame du lac"] = {
438496,
},
["Gros viscères"] = {
438502,
438503,
438504,
438632,
438657,
456764,
},
["Rannan et Tuberros sont enthousiastes à propos de l’orbe des Titans"] = {
438509,
},
["Échec de l’interaction avec l’orbe"] = {
438510,
},
["Succès de l’interaction avec l’orbe"] = {
438511,
},
["[PH] Pheromones"] = {
438518,
438616,
},
["Phéromones violentes"] = {
438519,
},
["Panneau d’avertissement brun"] = {
438546,
},
["Rainstorm [DNT]"] = {
438559,
468770,
},
["Poigne du cours du temps"] = {
438566,
438570,
},
["Apprentissage du vol"] = {
438573,
},
["Cible de projectile"] = {
438577,
},
["La pelle dans la pierre"] = {
438578,
},
["Faire un signe à Kelestra"] = {
438580,
},
["Trille"] = {
438582,
},
["[DNT] Honey Barrel Spawn Cosmetics/Trigger"] = {
438585,
},
["Grêle acide"] = {
438586,
439673,
441184,
441195,
441200,
441202,
},
["Éruption de masse"] = {
438587,
438588,
},
["Garder les pieds sur terre"] = {
438590,
438591,
},
["Surcharge de feu"] = {
438595,
438624,
},
["Coup hémorragique"] = {
438599,
1242153,
},
["Hologemme draenique"] = {
438606,
},
["[DNT] Flight Aura Removals"] = {
438610,
470273,
470513,
},
["Itchy Waters Warning Visual"] = {
438613,
},
["[DNT] Sessile"] = {
438614,
},
["[DNT]Niffen Ride Vehicle"] = {
438617,
},
["Sloop à l’épreuve des tempêtes"] = {
438619,
438791,
438836,
},
["[DNT]Niffen Exit Spell"] = {
438621,
},
["Amplification !"] = {
438622,
464119,
466364,
473555,
473641,
473748,
1216111,
1216122,
1216230,
1216262,
},
["Rupture toxique"] = {
438623,
438675,
},
["[DNT] Void Zone - Rare Elite Boss - Gold Elemental - Spawn Aura"] = {
438627,
},
["Toucher amical"] = {
438630,
},
["[DNT] Void Zone - Rare Elite Boss - Gold Elemental - Spawn Spell"] = {
438631,
},
["[DNT] Void Zone - Rare Elite Boss - Gold Elemental - Shed Treasure"] = {
438655,
},
["[DNT] Void Zone - Rare Elite Boss - Gold Elemental - Shrink Aura"] = {
438661,
},
["[DNT] Summon Bees Passive"] = {
438663,
438665,
},
["NPC Teleport [DNT]"] = {
438664,
438666,
},
["Condamnation royale"] = {
438667,
438970,
438974,
438976,
438983,
439028,
441213,
},
["[DNT] Void Zone - Rare Elite Boss - Gold Elemental - Shrink and Damage"] = {
438668,
},
["Abort Conversation + Reset Choice [DNT]"] = {
438670,
1248673,
},
["Essaim d’insectes piqueurs"] = {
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
["Septicémie noire"] = {
438679,
438682,
438696,
445582,
},
["Trésor de la douleur"] = {
438681,
438705,
438712,
},
["Touche attentive"] = {
438684,
},
["À la dure"] = {
438685,
453022,
},
["[DNT] Client Scene: Meeting The High Speaker"] = {
438686,
},
["[DNT] Void Zone - Rare Elite Boss - Gold Elemental - Attack - Treasure Missile 2a Items"] = {
438703,
},
["[DNT] Client - Gate B"] = {
438707,
},
["[PH] Pheromone Ping"] = {
438709,
},
["[DNT] Void Zone - Rare Elite Boss - Gold Elemental - Attack - Treasure Missile 2b Spells"] = {
438711,
},
["Create Conversation, conditioned [DNT]"] = {
438729,
},
["Prémonition de piété"] = {
438733,
},
["[DNT] Lufsela Supercharges Rooks"] = {
438736,
},
["Magnifique monture de joaillier – amélioration"] = {
438738,
438739,
438741,
438742,
438743,
},
["Magnifique monture de joaillier – plus aucune amélioration"] = {
438740,
},
["Conduire l’abeille"] = {
438745,
},
["Ensemble : armure entaillée de gladiateur"] = {
438746,
},
["Ensemble : armure endommagée de gladiateur"] = {
438747,
},
["Fixation de scarabée"] = {
438749,
465172,
},
["Web Channel [DNT]"] = {
438750,
},
["[DNT] Void Zone - Rare Elite Boss - Gold Elemental - Self Damage"] = {
438752,
},
["Cor de déclaration"] = {
438753,
},
["[DNT]George Beetle Summon"] = {
438754,
},
["Recherche de truffes avec Héliocéros"] = {
438755,
},
["[DNT]Paul Beetle Summon"] = {
438756,
},
["Recherche de truffes avec Rafflésien"] = {
438757,
},
["[DNT]John Beetle Summon"] = {
438758,
},
["Recherche de truffes avec Titannirum"] = {
438759,
},
["[DNT]Ringo Beetle Summon"] = {
438760,
},
["Recherche de truffes avec Bulbophyll"] = {
438761,
},
["[DNT]Stuart Beetle Summon"] = {
438762,
},
["Dard-dard"] = {
438763,
438797,
438813,
439418,
},
["Recherche de truffes avec Durania"] = {
438764,
},
["[DNT]Yoko Beetle Summon"] = {
438765,
},
["Recherche de truffes avec Stapellia"] = {
438766,
},
["[DNT] Client - Gate C"] = {
438774,
},
["Titille"] = {
438775,
},
["[DNT] Maintain Summons 01"] = {
438776,
470441,
},
["[DNT] Summon - 01"] = {
438777,
470442,
},
["[DNT]Change Soil to Mushroom"] = {
438778,
},
["10.2.0 Mount Unlock - Flag Tracking Quest 77759"] = {
438779,
},
["Hold Opal Tongs [DNT]"] = {
438780,
},
["[DNT] DEBUG - Repel - AC"] = {
438782,
},
["Boumblons"] = {
438783,
},
["Despawn Grubtender [DNT]"] = {
438785,
},
["[DNT] 11.0 Z1 - Max Level - 10 - Teleport to Start"] = {
438786,
},
["[DNT] Client - Gate D"] = {
438788,
},
["[DNT] Wearing Quiver"] = {
438790,
},
["Marque de phéromones"] = {
438792,
},
["[DNT] Emote Salute"] = {
438793,
},
["Fracasse-carapace"] = {
438794,
},
["Ignite Hot Spring [DNT]"] = {
438796,
},
["[DNT] Candle King Ambushes Player at Dungeon"] = {
438798,
445589,
459241,
460018,
},
["[DNT] Magical Weapons"] = {
438799,
},
["Sillage corrompu"] = {
438803,
438984,
438986,
1214853,
1232105,
},
["Cosmetic - WASit02 (Lower/Upper Body - High/Low Priority) (Anim Kit)"] = {
438805,
},
["[DNT]Ping Eels"] = {
438806,
},
["Et que ça brille"] = {
438808,
438809,
438810,
},
["[DNT]Cancel Bug Auras"] = {
438820,
},
["Choc de l’or"] = {
438821,
},
["Éclair diabolique"] = {
438823,
},
["Suintement de ténèbres"] = {
438837,
438838,
438839,
438841,
438842,
439339,
461570,
461572,
461587,
1214371,
1214372,
1214401,
},
["Toss Dice [DNT]"] = {
438840,
1220507,
1249167,
1253097,
1253100,
},
["Lots of Box on board [DNT]"] = {
438843,
},
["Écume réactive"] = {
438844,
438846,
451312,
451701,
452242,
452257,
452277,
452287,
452300,
452370,
453768,
453811,
454305,
454308,
455953,
455954,
455955,
460150,
460791,
460794,
464642,
464723,
464922,
},
["Disparition de l’ami vert"] = {
438851,
},
["Prémonition de clairvoyance"] = {
438855,
440725,
},
["Tissage ombreux"] = {
438860,
439323,
439324,
440803,
446717,
446718,
446719,
459877,
459881,
},
["[DNT] Target Emote Salute"] = {
438867,
},
["[DNT] Flavor Conversation"] = {
438869,
438876,
},
["[DNT] Conversation and Prevention Aura"] = {
438870,
},
["Lancer de bombe arathie"] = {
438875,
438946,
464911,
},
["[DNT] Push Socket Gem Tutorial"] = {
438882,
},
["[DNT] Socket Gem Tutorial Credit"] = {
438884,
},
["Rat sur l’épaule"] = {
438887,
},
["Jambières de compétition algaries en tissu"] = {
438889,
},
["Protège-épaules de compétition algaris en tissu"] = {
438890,
},
["Bottines de compétition algaries en tissu"] = {
438891,
},
["Poignets de compétition algaris en tissu"] = {
438892,
},
["Chaperon de compétition algari en tissu"] = {
438893,
},
["Gants de compétition algaris en tissu"] = {
438894,
},
["Tunique de compétition algarie en tissu"] = {
438895,
},
["Écharpe de compétition algarie en tissu"] = {
438896,
},
["Cape de compétition algarie en tissu"] = {
438897,
},
["Bottes de compétition algaries en cuir"] = {
438898,
},
["Plastron de compétition algari en cuir"] = {
438899,
},
["Masque de compétition algari en cuir"] = {
438900,
},
["Protège-épaules de compétition algaris en cuir"] = {
438901,
},
["Ceinture de compétition algarie en cuir"] = {
438902,
},
["Chausses de compétition algaries en cuir"] = {
438903,
},
["Gants de compétition algaris en cuir"] = {
438904,
},
["Bandelettes de compétition algaries en cuir"] = {
438905,
},
["Bottines de compétition algaries en anneaux"] = {
438906,
},
["Cotte de mailles de compétition algarie en anneaux"] = {
438907,
},
["Capuche de compétition algarie en anneaux"] = {
438908,
},
["Épaulettes de compétition algaries en anneaux"] = {
438909,
},
["Ceinturon de compétition algari en anneaux"] = {
438910,
},
["Jambières de compétition algaries en anneaux"] = {
438911,
},
["Gantelets de compétition algaris en anneaux"] = {
438912,
},
["Crispins de compétition algaris en anneaux"] = {
438913,
},
["Cuirasse de compétition algarie en plaques"] = {
438914,
},
["Solerets de compétition algaris en plaques"] = {
438915,
},
["Gantelets de compétition algaris en plaques"] = {
438916,
},
["Heaume de compétition algari en plaques"] = {
438917,
},
["Grèves de compétition algaries en plaques"] = {
438918,
},
["Espauliers de compétition algaris en plaques"] = {
438919,
},
["Sangle de compétition algarie en plaques"] = {
438920,
},
["Garde-bras de compétition algaris en plaques"] = {
438921,
},
["Lunettes de compétition algaries en tissu"] = {
438922,
},
["Lunettes de compétition algaries en cuir"] = {
438923,
},
["Lunettes de compétition algaries en mailles"] = {
438924,
},
["Lunettes de compétition algaries en plaques"] = {
438925,
},
["Brassards de compétition algaris en tissu"] = {
438926,
},
["Brassards de compétition algaris en cuir"] = {
438927,
},
["Brassards de compétition algaris en mailles"] = {
438928,
},
["Brassards de compétition algaris en plaques"] = {
438929,
},
["Engluage"] = {
438931,
438932,
438933,
},
["Push Loot - Nebb's Improved Poultice [DNT]"] = {
438936,
},
["Fog Wither Runaway Ping [DNT]"] = {
438939,
},
["Apply Poultice Healing Splash [DNT]"] = {
438943,
},
["Surcharge d’herbe cristallisée"] = {
438952,
},
["Surcharge d’herbe altérée"] = {
438953,
},
["Surcharge d’herbe irradiée"] = {
438955,
},
["Flaques acides"] = {
438957,
439776,
439777,
457444,
457467,
},
["Surcharge d’herbe fusiospore"] = {
438961,
},
["Bouillie instantanée (Soi)"] = {
438964,
},
["Canalisation d’abus"] = {
438967,
},
["Piqûre déchiqueteuse"] = {
438971,
438975,
441410,
441413,
},
["Client C"] = {
438972,
},
["Kobold Insta-Gib Name Change [DNT]"] = {
438977,
},
["[DNT] Push Scrapping Tutorial"] = {
438978,
},
["Client B"] = {
438981,
},
["Client D"] = {
438982,
},
["Arc de la capitaine des forestiers"] = {
438985,
},
["[DNT] Talk to Momentus"] = {
438991,
},
["Box on board [DNT]"] = {
438992,
441819,
450067,
1277433,
},
["Acid"] = {
439000,
439943,
440130,
},
["Huddle Ch01->Ch02"] = {
439004,
},
["Apprivoisement."] = {
439006,
},
["[DNT] Flight Course Complete"] = {
439007,
},
["Alyza Ping (DNT)"] = {
439008,
},
["Purge destructrice"] = {
439009,
},
["Kill Credit: Improved Poultice Acquired [DNT]"] = {
439011,
},
["[DNT] Missile Range Complete"] = {
439013,
},
["[DNT] Bombing Run Complete"] = {
439014,
},
["Accepter le mandataire absent"] = {
439018,
},
["Canalisation du Vide de Skardyn"] = {
439019,
},
["Bac de douleur"] = {
439020,
439033,
},
["[DNT] Summon - 02"] = {
439022,
449653,
},
["[DNT] Maintain Summons 02"] = {
439023,
449654,
},
["[DNT] Summon - 03"] = {
439025,
},
["[DNT] Maintain Summons 03"] = {
439026,
},
["[DNT] Spawn Eggs"] = {
439027,
439034,
439039,
453216,
453222,
453224,
},
["Run From Fog Drogher Ping [DNT]"] = {
439030,
},
["Hydromel percutant"] = {
439031,
},
["[DNT] Endless Possbility Fixup Flag Account Quest"] = {
439032,
},
["[DNT] Screenshake"] = {
439035,
1217866,
1242569,
1266600,
1271395,
1275966,
1278153,
},
["Royal Condemnation"] = {
439036,
441235,
},
["Harmonisation azérothienne"] = {
439038,
441369,
},
["Portail cristallin"] = {
439043,
439055,
441371,
441373,
},
["Terrestre – Découpe"] = {
439049,
},
["Méta-gemme"] = {
439052,
},
["Roue dentée précieuse"] = {
439053,
},
["[DNT] Bomb Target Strike"] = {
439057,
},
["Aile d’éveil en pierre"] = {
439058,
},
["Aile d’éveil rubis"] = {
439060,
},
["Polishing [DNT]"] = {
439062,
},
["Jump to box [DNT]"] = {
439071,
457037,
457074,
461864,
},
["Caisse pas du tout suspecte"] = {
439075,
457038,
457358,
},
["[DNT] Summon Vignette"] = {
439076,
},
["Condemned"] = {
439136,
},
["Ralliement des troupes"] = {
439137,
},
["Lycodrac en voyage"] = {
439138,
},
["Influence arcanique"] = {
439139,
439169,
439185,
439186,
},
["Terrestre – Forge"] = {
439142,
449183,
},
["Terrestre – Pelle"] = {
439144,
},
["Terrestre – Mine"] = {
439146,
},
["[DNT] Stormrook Overloaded Override - Wider Cone"] = {
439150,
},
["Des bubulles !"] = {
439152,
},
["Glam"] = {
439153,
},
["[DNT] Summon T3 Skardyn"] = {
439160,
},
["[DNT] Bronze Doorway"] = {
439161,
},
["Invocation de Toudoux"] = {
439162,
439163,
},
["Tenez !"] = {
439167,
439173,
},
["[DNT] Summon arcane visual"] = {
439168,
},
["Surcharge de mutagène"] = {
439172,
441538,
},
["Sous une couche de poussière"] = {
439174,
439213,
},
["Covered in Dirt"] = {
439175,
439212,
},
["Arrachage de soie"] = {
439178,
439180,
439184,
439206,
},
["[DNT] Cooking Pot"] = {
439179,
},
["Repoussement de charge de taupe"] = {
439181,
},
["Charge de taupe"] = {
439182,
},
["Gear Palanquin Cosmetic"] = {
439187,
},
["Duplication arcanique"] = {
439189,
439190,
},
["Duplication arcanique – champifleur"] = {
439192,
},
["Classe – chevalier de la mort – invocation – bête de sang"] = {
439193,
},
["Duplication arcanique – orbinide"] = {
439194,
},
["Duplication arcanique – pose-appât"] = {
439195,
},
["Duplication arcanique – floraison bénie"] = {
439196,
},
["Duplication arcanique – lance d’Arathor"] = {
439197,
},
["Venin persistant"] = {
439198,
},
["Fil de soie"] = {
439201,
},
["Fermentation brûlante"] = {
439202,
439325,
439330,
},
["[DNT] Lobby Pirate Weapon Visual Swap"] = {
439204,
},
["[DNT] Lobby Pirate Weapon Idle"] = {
439207,
},
["Transcendance récente"] = {
439211,
},
["[DNT] Fog Beast Red Visual"] = {
439225,
440039,
},
["[DNT] Fog Beast Black Visual"] = {
439227,
},
["Sablier fugace"] = {
439228,
},
["Pierre de bronze accélérée"] = {
439229,
},
["Chronographe décélérant"] = {
439230,
},
["Hypersphère éphémère"] = {
439231,
},
["Brin de temps synchrone"] = {
439232,
},
["Idole de la Terre-Mère"] = {
439237,
439256,
439668,
439818,
458916,
458917,
458918,
458919,
458921,
458922,
458923,
458924,
458925,
458926,
458927,
458928,
},
["[DNT] Lobby Pirate Weapon Disarm Ranged"] = {
439240,
},
["[DNT] Lobby Pirate Weapon Disarm Melee"] = {
439242,
},
["FX Poison Wave Test - SK [DNT]"] = {
439253,
},
["[DNT] Player Appearance Aura - Tier 1"] = {
439255,
},
["[DNT] Player Appearance Aura - Tier 2"] = {
439259,
},
["[DNT] Player Appearance Aura - Tier 3"] = {
439264,
},
["Couronne-bougie"] = {
439279,
439322,
439346,
439351,
},
["Conversation Aura: Talk [DNT]"] = {
439280,
1236768,
},
["Lames de toile"] = {
439299,
439306,
439315,
439334,
439359,
439387,
439417,
439427,
439444,
439525,
439526,
439535,
439536,
439751,
439759,
},
["[DNT] Underwater Mount Rope Beam"] = {
439326,
},
["Idole touchée par la Lumière"] = {
439327,
439329,
439674,
458966,
458967,
458968,
458969,
458970,
458971,
458972,
458973,
458974,
},
["Bancal"] = {
439328,
441711,
},
["Combat Ping [DNT]"] = {
439340,
},
["Épissage"] = {
439341,
},
["[DNT] Combat Protection"] = {
439344,
439345,
},
["Lunette de chasse"] = {
439348,
439352,
439353,
439374,
445598,
459025,
459026,
459027,
459030,
459031,
459032,
459035,
459036,
459037,
},
["Apprendre la transmogrification : casque de Seigneur du pillage"] = {
439355,
},
["Periodic Bow Shoot [DNT]"] = {
439356,
439357,
},
["10.2.5 HSAnn – HS Table – Tabouret – Nom du miroir"] = {
439358,
},
["Ruée fusiospore"] = {
439360,
439466,
},
["Je suis Zed-Zed maintenant !"] = {
439361,
},
["Periodic Smite [DNT]"] = {
439362,
439363,
},
["Ready Bow [DNT]"] = {
439364,
},
["Bière brune jaillissante"] = {
439365,
439645,
439649,
439650,
439652,
439654,
439657,
439988,
439991,
439997,
440019,
440020,
442042,
},
["Ralliez les troupes !"] = {
439366,
439367,
},
["Apprendre la transmogrification : robe de Seigneur du pillage"] = {
439370,
},
["Apprendre la transmogrification : pieds de Seigneur du pillage"] = {
439372,
},
["Apprendre la transmogrification : taille de Seigneur du pillage"] = {
439373,
},
["Apprendre la transmogrification : poignet de Seigneur du pillage"] = {
439375,
},
["Apprendre la transmogrification : main de Seigneur du pillage"] = {
439377,
},
["Apprendre la transmogrification : jambes de Seigneur du pillage"] = {
439378,
},
["Apprendre la transmogrification : cape de Seigneur du pillage"] = {
439379,
},
["Apprendre la transmogrification : épaules de Seigneur du pillage"] = {
439380,
},
["Apprendre la transmogrification : bâton de Seigneur du pillage"] = {
439382,
},
["Apprendre la transmogrification : épée 1 de Seigneur du pillage"] = {
439383,
},
["Apprendre la transmogrification : épée 2 de Seigneur du pillage"] = {
439384,
},
["Apprendre la transmogrification : hache de Seigneur du pillage"] = {
439386,
},
["Apprendre la transmogrification : pistolet de Seigneur du pillage"] = {
439388,
},
["Apprendre la transmogrification : dague"] = {
439389,
},
["Apprendre la transmogrification : épée 1"] = {
439390,
},
["Apprendre la transmogrification : épée 2"] = {
439391,
},
["Apprendre la transmogrification : hache"] = {
439392,
},
["Apprendre la transmogrification : pistolet 1"] = {
439393,
},
["Apprendre la transmogrification : pistolet 2"] = {
439394,
},
["Invoquer Zed-Zed pour devenir un véhicule"] = {
439400,
},
["Anomalies changeantes"] = {
439401,
439415,
439481,
439483,
439486,
439501,
439513,
},
["Abandon ZZ Vehicle and Return [DNT]"] = {
439402,
},
["[DNT] Assent Bloke"] = {
439404,
},
["[DNT] Agree Gentleman"] = {
439405,
},
["[DNT] Concur Sir"] = {
439406,
},
["Viscères sombres"] = {
439408,
439409,
1232116,
1232118,
},
["Courage audacieux"] = {
439413,
},
["Appel de chevaucheur de tempête"] = {
439416,
439425,
439433,
},
["Filet de traqueur"] = {
439419,
440987,
455816,
},
["Ring Visual [DNT]"] = {
439421,
1225674,
1226789,
1227273,
},
["Ring Credit [DNT]"] = {
439422,
453117,
1223738,
},
["Lightning Trail [DNT]"] = {
439424,
},
["Turbo boost"] = {
439432,
},
["Turbo Boost Cosmetic"] = {
439442,
},
["Apprendre la transmogrification : casque 1"] = {
439445,
},
["Apprendre la transmogrification : casque 2"] = {
439446,
},
["Apprendre la transmogrification : pieds 1"] = {
439448,
},
["Apprendre la transmogrification : pieds 2"] = {
439450,
},
["Apprendre la transmogrification : jambes 1"] = {
439451,
},
["Apprendre la transmogrification : jambes 2"] = {
439452,
},
["Apprendre la transmogrification : torse"] = {
439453,
},
["Apprendre la transmogrification : chemise"] = {
439454,
},
["Apprendre la transmogrification : cape 1"] = {
439455,
},
["Apprendre la transmogrification : cape 2"] = {
439456,
},
["Apprendre la transmogrification : gant 1"] = {
439457,
},
["Apprendre la transmogrification : gant 2"] = {
439458,
},
["Tendance baissière"] = {
439467,
439468,
439474,
},
["Relique du chercheur ancien"] = {
439470,
439690,
459086,
459087,
459088,
459089,
459090,
459091,
},
["Apprendre le sort : Heureux"] = {
439475,
},
["Apprendre le sort : Bubulle"] = {
439477,
},
["Apprendre le sort : Glamrok"] = {
439478,
},
["[DNT] Failsafe Match Teleport (OJF)"] = {
439487,
},
["Void Beam - Cosmetic [DNT]"] = {
439489,
443690,
444512,
},
["Apprendre à fabriquer le jouet : Panneau d’avertissement"] = {
439490,
},
["Barrage de feu-sacré"] = {
439496,
439549,
439554,
1312162,
1312201,
1312202,
},
["[DNT] Maintain Teleport and Ride Aura"] = {
439499,
},
["Interact Blocker [DNT]"] = {
439508,
453354,
},
["Botte de capitaine"] = {
439511,
},
["[DNT] Cancel Pandaria Event Shard"] = {
439514,
},
["Invocation de sillage d’ombre"] = {
439515,
439516,
443460,
1240990,
},
["[DN] Saut vers le sol"] = {
439519,
439533,
441308,
441310,
},
["Pas synergique"] = {
439522,
439534,
439983,
439985,
439989,
440049,
440153,
441381,
441384,
},
["Trépas du crépuscule"] = {
439523,
},
["Battements d’aile"] = {
439524,
439586,
},
["Croissance florissante"] = {
439528,
},
["Lianes sanguinaires"] = {
439531,
},
["Update Interactions [DNT]"] = {
439532,
440454,
},
["[DNT] Fog Beast Green Visual"] = {
439537,
},
["Recherche active"] = {
439538,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Player Detected - 1. Ping Area Trigger Creator"] = {
439541,
},
["Mutinerie !"] = {
439544,
},
["Projectiles des arcanes"] = {
439546,
439548,
454365,
1215053,
1215059,
1220382,
1220406,
1233606,
1233610,
1233614,
1238304,
1238305,
1284547,
1284548,
},
["Web Blades"] = {
439547,
},
["Conduire le véhicule et changer la réaction"] = {
439550,
},
["Annulation de l’incantation du siège 1 (CRÉATEUR DE DÉMONS) – Unique"] = {
439551,
},
["Dame ou Seigneur du pillage"] = {
439552,
},
["Sens du devoir"] = {
439556,
},
["11.0 Z2 – Niveau max. – Ch 3 – Q2 – Désembouage de ZZ"] = {
439557,
},
["Nuage de spores infectieuses"] = {
439561,
442372,
442381,
},
["Pit Lord - Cosmetic - Portal"] = {
439562,
441337,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Player Detected - INSIDE POI 2. PING BACK TO VEHICLE"] = {
439563,
},
["Periodic duck despawn [DNT]"] = {
439564,
},
["Crépitement !"] = {
439565,
},
["Résidu dévorant"] = {
439569,
450905,
1252064,
1252065,
},
["Résidu vorace"] = {
439570,
450903,
},
["Résidu affamé"] = {
439571,
450904,
},
["Lance-fusées de factionnaire"] = {
439572,
439573,
},
["Nexus de dagues"] = {
439576,
440149,
440197,
1245219,
1245240,
1245241,
1245242,
1245291,
1246203,
1250849,
1250850,
1250853,
1250854,
1250855,
1250938,
},
["Mandataire sans voix"] = {
439577,
457144,
},
["Brume écarlate"] = {
439579,
440063,
},
["Wild Magic [DNT]"] = {
439580,
},
["Drain périodique d’énergie"] = {
439582,
},
["[DNT] Can Start Q01/02 Conversation"] = {
439583,
},
["Appel de golem"] = {
439584,
},
["[DNT] Start Q01/02 Conversation"] = {
439585,
},
["Pollinisation, immolation"] = {
439592,
},
["[DNT] Flamethrower Trigger"] = {
439593,
},
["Ramassage de lance-flammes"] = {
439596,
},
["Abeille amicale"] = {
439597,
},
["Affecter"] = {
439602,
},
["[DNT] Flamethrower Visual"] = {
439603,
},
["Brume verte"] = {
439604,
},
["Brume obscure"] = {
439605,
},
["Flower Cosmetic"] = {
439609,
450701,
450702,
450703,
450704,
450705,
},
["Déploiement de phéromones"] = {
439610,
},
["Appel des troupes"] = {
439611,
439612,
439613,
439614,
},
["[DNT]Valdrakken Citizen Kill Credit Spell"] = {
439615,
},
["Barrage de fusées (Ligne)"] = {
439617,
439618,
439622,
},
["Gemme mémorielle pillée"] = {
439619,
},
["[DNT] Hit Reaction - VFX - Damage"] = {
439620,
},
["Entaille d’ombre"] = {
439621,
439686,
439687,
},
["Grappin en toile"] = {
439628,
440695,
},
["[DNT] Hit Confirmation - VFX - Damage"] = {
439631,
},
["[DNT] Hit Reaction - VFX - Poison"] = {
439633,
},
["Ensemble : tenue de corsaire sans peur"] = {
439634,
},
["[DNT] Hit Reaction - VFX - Knockback"] = {
439636,
},
["Ombre à écho"] = {
439637,
439647,
439746,
439752,
447254,
1227006,
1227010,
},
["[DNT] Hit Reaction - VFX - Stun"] = {
439638,
},
["[DNT] Hit Reaction - VFX - Pull"] = {
439639,
},
["[DNT] Hit Reaction - VFX - Slow"] = {
439641,
},
["[DNT] Hit Reaction - VFX - Silence"] = {
439642,
},
["Processus d’élimination"] = {
439644,
439646,
439763,
439764,
},
["Thrall Leap [DNT]"] = {
439653,
439656,
},
["Distorsion d’ombreflamme"] = {
439658,
439660,
},
["Summon Lilian [DNT]"] = {
439662,
},
["Summon Y'tekhi [DNT]"] = {
439664,
},
["Maintain Lilian + Y'tekhi Guardians [DNT]"] = {
439665,
},
["Stormrook Takeoff [DNT]"] = {
439666,
},
["Idole de fer incassable"] = {
439669,
439837,
439883,
440997,
452727,
458046,
458939,
458940,
458941,
458942,
458943,
458945,
458946,
458947,
458948,
458949,
458951,
458952,
458953,
458954,
458955,
},
["Invocation de Miral Pattes-de-Tuerie"] = {
439675,
439676,
},
["[DNT] Timerunning Test Spell"] = {
439677,
},
["[DNT] Summon Test Aura 2"] = {
439678,
},
["[DNT] Return to Dragonriding Tutorial"] = {
439679,
},
["Crépusculaire"] = {
439692,
439695,
439696,
439697,
},
["[DNT] Hit Reaction - Camera Shake - Extra Small"] = {
439699,
},
["[DNT] Hit Reaction - Camera Shake - Small"] = {
439700,
},
["[DNT] Catch"] = {
439701,
},
["Projectiles du Vide"] = {
439702,
439706,
439730,
1282109,
1282112,
},
["Bismuth"] = {
439705,
},
["Aqirite"] = {
439707,
},
["Griffefer"] = {
439708,
},
["Bismuth riche"] = {
439709,
},
["Aqirite riche"] = {
439710,
},
["Griffefer riche"] = {
439711,
},
["Veine de bismuth"] = {
439712,
},
["Veine d’aqirite"] = {
439713,
},
["Veine de griffefer"] = {
439714,
},
["Bismuth cristallisé"] = {
439715,
},
["Aqirite cristallisée"] = {
439716,
},
["Griffefer cristallisé"] = {
439717,
},
["Bismuth larmoyant"] = {
439718,
},
["Aqirite larmoyante"] = {
439719,
},
["Griffefer larmoyant"] = {
439720,
},
["Bismuth Mine-Trankil"] = {
439721,
},
["Aqirite Mine-Trankil"] = {
439722,
},
["Griffefer Mine-Trankil"] = {
439723,
},
["Bismuth camouflé"] = {
439724,
},
["Aqirite camouflée"] = {
439725,
},
["Griffefer camouflé"] = {
439726,
},
["Bismuth entoilé"] = {
439727,
},
["Aqirite entoilée"] = {
439728,
},
["Griffefer entoilé"] = {
439729,
},
["Thème : riche"] = {
439735,
},
["Thème : veines"] = {
439736,
},
["Thème : cristallisé"] = {
439737,
},
["Thème : larmoyant"] = {
439738,
},
["Thème : Mine-Trankil"] = {
439739,
},
["Thème : camouflé"] = {
439740,
},
["Thème : entoilé"] = {
439741,
},
["Surcharge de cristallisations"] = {
439742,
},
["Surcharge de larmoiement"] = {
439743,
},
["Surcharge d’explosifs"] = {
439744,
},
["Surcharge de gisements entoilés"] = {
439747,
},
["Aurore"] = {
439760,
},
["Silken Tomb"] = {
439762,
439769,
439835,
439846,
439847,
440665,
441929,
},
["Toile de déprédation"] = {
439794,
439795,
445494,
},
["Chute ralentie"] = {
439802,
},
["[DNT] Celormu Up"] = {
439803,
},
["[DNT] Celormu Down"] = {
439804,
},
["Discussion avec Vanathia"] = {
439805,
},
["[DNT] Restart Tutorial"] = {
439806,
},
["[DNT] Restart Tutorial No Breadcrumb"] = {
439807,
},
["[DNT] Archaios is Alive"] = {
439810,
},
["Vaporisation érosive"] = {
439811,
440191,
448887,
448888,
451471,
451479,
451499,
},
["Rejeton infesté"] = {
439812,
439815,
439817,
455284,
455373,
459658,
},
["Tombeau soyeux"] = {
439813,
439814,
439825,
439827,
439829,
439852,
439865,
439869,
439932,
439934,
439935,
440229,
},
["Agiter la torche"] = {
439816,
},
["Bougie de Sang noir"] = {
439819,
},
["[DNT] Push Essence Tutorial"] = {
439828,
},
["Miasme sanglant"] = {
439832,
1305735,
1305745,
1305769,
1305778,
},
["Courge A pillée"] = {
439833,
441446,
},
["Riposte glaciale"] = {
439834,
439836,
439840,
},
["Courge B pillée"] = {
439839,
},
["Courge C pillée"] = {
439844,
},
["Gemmes mémorielles pillées"] = {
439849,
},
["[DNT] Storm Sudden Death Aura - Intensity One"] = {
439850,
439936,
},
["[DNT] Storm Sudden Death Aura"] = {
439853,
439909,
439937,
439938,
},
["Vieille botte récupérée"] = {
439855,
},
["Éclair violent"] = {
439856,
1257565,
1257566,
1257569,
1257576,
},
["Sermon sombre"] = {
439857,
439858,
439861,
1301145,
1301146,
1301155,
},
["[DNT] Push Thread Tutorial"] = {
439863,
},
["[DNT] Scare Spiderlings"] = {
439864,
},
["Élémentaire en colère"] = {
439866,
},
["Chasse à ciel ouvert"] = {
439868,
},
["Main verte"] = {
439871,
1221172,
1270565,
},
["Persévérance de traqueur sauvage"] = {
439874,
},
["KC: Tab News Delivered [DNT]"] = {
439876,
},
["KC: Bosh [DNT]"] = {
439877,
},
["KC: Tab Cleared [DNT]"] = {
439878,
},
["KC: Innkeeper [DNT]"] = {
439879,
},
["Floraison persistante"] = {
439880,
},
["[DNT] Reverse Cast Mirror Image"] = {
439881,
},
["Système racinaire"] = {
439882,
439887,
439888,
},
["Infusion stratégique"] = {
439890,
439891,
},
["Bombing Credits [DNT]"] = {
439892,
},
["Vortex enchevêtrant"] = {
439895,
},
["[DNT] Client Scene: Brinthe Becomes High Speaker"] = {
439896,
465025,
},
["Invocation d’un fouisseur cavernicole à deux têtes"] = {
439898,
},
["Porte lombric"] = {
439899,
439900,
},
["Foulée fleurie"] = {
439901,
439902,
},
["KC: Shalea [DNT]"] = {
439906,
},
["KC: Valyka [DNT]"] = {
439907,
},
["KC: Svart [DNT]"] = {
439908,
},
["KC: Coal Delivered [DNT]"] = {
439910,
},
["KC: Tools Delivered [DNT]"] = {
439911,
},
["[DNT] Storm Sudden Death Aura - Intensity Two"] = {
439912,
},
["[DNT] Storm Sudden Death Aura - Intensity Three"] = {
439913,
},
["Monter le ver"] = {
439914,
439916,
439923,
439925,
},
["[DNT] Storm Sudden Death Aura - Intensity Four"] = {
439915,
},
["Dague mortelle"] = {
439919,
},
["Arme par défaut"] = {
439921,
},
["Fendoir en fer ensanglanté"] = {
439922,
},
["Claymore calcifiée"] = {
439924,
},
["Puissance de Traqueur sauvage"] = {
439926,
},
["Sabre en noiracier"] = {
439927,
},
["Sceau doré de seigneur du pillage"] = {
439928,
},
["Lien avec la nature"] = {
439929,
},
["Belle rapière de seigneur du pillage"] = {
439930,
},
["Sabre d’abordage en argent de seigneur du pillage"] = {
439931,
},
["Tranche-cou de seigneur du pillage"] = {
439933,
},
["Foulée de l’ombre"] = {
439940,
439941,
440417,
440418,
},
["Carapace inhibitrice"] = {
439948,
440739,
},
["Canon à main de seigneur du pillage"] = {
439949,
},
["Canon en cuivre"] = {
439950,
},
["Multicoup merveilleux"] = {
439951,
},
["Pistolet par défaut"] = {
439952,
},
["Decoy_OLD [DNT]"] = {
439957,
},
["[DNT] Niffen Clone"] = {
439962,
443289,
455579,
},
["Quêtes journalières : territoire du Lion"] = {
439963,
439965,
},
["Quêtes journalières : halte de la Domination"] = {
439964,
439966,
},
["Quêtes journalières : Klaxxi"] = {
439967,
439969,
},
["[DNT] Reverse Cast Copy Brann"] = {
439968,
},
["[DNT] Undead Clone Shimmer"] = {
439970,
},
["Quêtes journalières : ordre du Serpent-nuage"] = {
439972,
439973,
},
["Quêtes journalières : île du Temps figé"] = {
439974,
439975,
},
["Quêtes journalières : île du Tonnerre"] = {
439976,
439977,
439978,
439979,
},
["Invocation de clone zombie"] = {
439980,
},
["Barrière de flamme"] = {
439984,
},
["Barrage enflammé"] = {
439986,
440000,
},
["[DNT] Free Priest"] = {
439993,
},
["Invocation de Profondim"] = {
439994,
439999,
},
["Toiles liantes"] = {
440001,
464748,
},
["Machine fantastique"] = {
440003,
},
["Fièvre sanglante"] = {
440005,
440769,
},
["Barrage terrestre"] = {
440007,
440101,
440102,
},
["Paix sur les pairs"] = {
440008,
440016,
},
["Brosse à cheveux poussiéreuse"] = {
440009,
},
["Blood Burst [DNT]"] = {
440011,
},
["[DNT] Priest Follow"] = {
440017,
},
["Nettoyeur de toiles"] = {
440018,
},
["Beguiling Lure Aura [DNT]"] = {
440024,
},
["Appât captivant"] = {
440025,
},
["[DNT] Barrel Explosion - Cancel"] = {
440029,
},
["Entrave des ténèbres"] = {
440031,
443532,
},
["Emprise tenace"] = {
440033,
440035,
},
["Reduced Wild Wallop Damage [DNT]"] = {
440038,
},
["Cruauté de Xalan"] = {
440040,
},
["Âme assombrie"] = {
440042,
441572,
},
["Âme noircie"] = {
440043,
441638,
445731,
445736,
},
["Férocité de Xalan"] = {
440044,
},
["Marque de Peroth’arn"] = {
440045,
},
["Marque de Xavius"] = {
440046,
},
["Activité éveillée hebdomadaire"] = {
440047,
},
["Rituel de Fielfurie"] = {
440048,
},
["Tactique mornecœur"] = {
440051,
},
["Graines de leur destruction"] = {
440055,
},
["Malédiction des Satyres"] = {
440057,
442804,
},
["Aura d’affaiblissement"] = {
440059,
449587,
},
["Résilience de Zevrim"] = {
440065,
},
["Création de Malsabot"] = {
440070,
},
["Remove Validation [DNT]"] = {
440075,
},
["[DNT] Pet Test"] = {
440076,
},
["Miel dégoulinant"] = {
440082,
440087,
441171,
441179,
449702,
},
["Grande sacoche d’écus oniriques de drake"] = {
440088,
},
["Pas de schiste"] = {
440099,
440100,
},
["Grande bourse d’écus éveillés de Dragonnet"] = {
440103,
},
["Flight Aura [DNT]"] = {
440115,
460471,
1215271,
1256804,
},
["Constitution harmonieuse"] = {
440116,
},
["Pousses jumelées"] = {
440117,
},
["Lianes vigoureuses"] = {
440119,
},
["Croissance effrénée"] = {
440120,
440121,
440122,
},
["[DNT] Desecrated Ground"] = {
440125,
},
["[DNT] Command Priest Override Aura"] = {
440127,
},
["[DNT] Consecrate Ground"] = {
440128,
},
["Faux-de-Glace"] = {
440129,
440132,
440135,
440136,
440145,
440218,
440234,
440238,
},
["[DNT] Call Priest"] = {
440133,
},
["Marinade de miel"] = {
440134,
440138,
440140,
440141,
463746,
},
["Web Muck"] = {
440142,
440144,
},
["[DNT] Fire Impact Visual"] = {
440146,
},
["Explosion de ferfusion"] = {
440152,
449750,
},
["[DNT] Parrot Glider"] = {
440155,
},
["[DNT] Fall - Land- Explosion - Parrot"] = {
440157,
},
["Bassin de sang nérubien"] = {
440165,
},
["Glyphe de piétinement de ligne faë"] = {
440170,
},
["Collection de spores"] = {
440173,
440174,
},
["Prêt à nourrir"] = {
440177,
},
["Impact téméraire"] = {
440178,
},
["Renforcement cristallin"] = {
440183,
},
["Tape-m’en cinq !"] = {
440186,
440198,
440199,
447014,
447015,
447459,
447463,
447505,
447534,
458653,
},
["[DNT] Player Vehicle Aura - Parrot"] = {
440190,
},
["Érosion rémanente"] = {
440193,
463428,
},
["[DNT] Ping Portal"] = {
440201,
},
["Ligne de bombardement"] = {
440203,
},
["Infliger la mort"] = {
440205,
470593,
},
["Notes Event Started Ping [DNT]"] = {
440209,
},
["[DNT] Summon Lava Slug"] = {
440211,
},
["Toiles corrodées"] = {
440214,
},
["Poison horrifique"] = {
440215,
},
["Feindre la mort (Pas d’anim., Soi)"] = {
440216,
},
["[DNT] Juiced Up"] = {
440223,
440536,
},
["[DNT] Nature Beam"] = {
440228,
445267,
},
["Une vieille botte"] = {
440230,
},
["[DNT] Air Root Then Boost"] = {
440237,
},
["Sous les araignées"] = {
440239,
},
["Extraction de la toile"] = {
440240,
},
["[DNT]Survey the Surveyors Kill Credit"] = {
440241,
},
["Event Ended Ping [DNT]"] = {
440242,
},
["<DNT> Despawn"] = {
440243,
1245460,
1287695,
},
["Brouette"] = {
440244,
},
["Balai"] = {
440245,
},
["Filet de Kobold"] = {
440248,
445925,
},
["Glyphe de la lance du Bastion"] = {
440250,
},
["Glyphe de la traque"] = {
440251,
},
["Glyphe d’offrande aux flammes"] = {
440255,
},
["Glyphe de décret élyséen"] = {
440256,
},
["Glyphe des jeux d’esprit"] = {
440257,
},
["Glyphe de membre abominable"] = {
440258,
},
["Glyphe de chakram de mort"] = {
440261,
},
["Glyphe de puissance fluctuante"] = {
440262,
},
["Glyphe d’étincelle radieuse"] = {
440264,
},
["Glyphe d’armes de l’Ordre"] = {
440265,
},
["Glyphe de glas divin"] = {
440267,
},
["Glyphe de bénédiction des saisons"] = {
440268,
},
["Glyphe de réprimande retentissante"] = {
440270,
},
["Glyphe de septicémie"] = {
440272,
},
["Glyphe de flagellation"] = {
440275,
},
["Glyphe de vague primordiale"] = {
440276,
},
["Rage surpuissante"] = {
440277,
},
["Glyphe de pourriture d’âme"] = {
440278,
},
["Ouverture de la grille"] = {
440280,
},
["Plaques runiques"] = {
440282,
440289,
440290,
},
["Glyphe de convocation des esprits"] = {
440286,
},
["Glyphe d’essaim adaptatif"] = {
440287,
},
["Hurlement de renforcement"] = {
440288,
},
["Peculiar Fungi"] = {
440294,
},
["Étrange champignon : inspecter"] = {
440298,
},
["Alchemy Event Started Ping [DNT]"] = {
440303,
},
["Explosions d’ombre"] = {
440308,
},
["Exfiltration"] = {
440320,
},
["Invocation d’appareil à poison 01"] = {
440322,
440323,
440325,
},
["Cadeau de Xal’atath"] = {
440328,
1216944,
1221061,
1221063,
},
["Parchemin intemporel d’intelligence"] = {
440354,
},
["Parchemin intemporel de robustesse"] = {
440355,
},
["[DNT] Tank"] = {
440356,
},
["[DNT] Assist"] = {
440358,
},
["Parchemin intemporel du fauve"] = {
440361,
},
["Parchemin intemporel de Cri de guerre"] = {
440364,
},
["Vision améliorée"] = {
440365,
441000,
},
["Pistolet banane de Douk Noukem"] = {
440369,
440374,
},
["Visions fusiospores"] = {
440371,
440379,
},
["Déchiqueteurs du Vide"] = {
440377,
440403,
440407,
440413,
440521,
440566,
453683,
},
["Explosion fusiospore"] = {
440378,
},
["Elekk rose : véhicule"] = {
440382,
},
["Dans la poussière de cinglonite jusqu’aux genoux"] = {
440383,
},
["Dans la poussière de cinglonite jusqu’au cou"] = {
440385,
},
["Couvée d’araignées"] = {
440387,
},
["[DNT] Storm Sudden Death Aura - V2"] = {
440392,
},
["Avantage du cours du temps"] = {
440393,
},
["Charge d’elekk rose"] = {
440394,
},
["Tainted"] = {
440404,
440405,
},
["[DNT] Negatively Charged"] = {
440410,
},
["Monter un elekk rose"] = {
440415,
440423,
},
["Pas éclairs de l’ombre"] = {
440419,
440425,
440434,
440437,
},
["Sombre paranoïa"] = {
440420,
441285,
441286,
441391,
},
["Dosage expérimental"] = {
440421,
440435,
442526,
442659,
442660,
},
["[DNT]Red Flower Kill Credit Spell"] = {
440428,
},
["Déguisement parfait"] = {
440429,
443348,
},
["[DNT]Blue Flower Kill Credit Spell"] = {
440430,
},
["[DNT]Green Flower Kill Credit Spell"] = {
440431,
},
["[DNT]Bronze Flower Kill Credit Spell"] = {
440432,
},
["[DNT]Black Flower Kill Credit Spell"] = {
440433,
},
["Cache-cache"] = {
440436,
440542,
448524,
448753,
448796,
},
["Force Cast Ceaseless Flame [DNT]"] = {
440441,
},
["Incantation forcée de Pyrotorgnole"] = {
440443,
},
["Mangeur d’âmes de Zovaal"] = {
440444,
},
["Déblocage des Terrestres"] = {
440450,
440463,
},
["Evidence Credit [DNT]"] = {
440455,
},
["Kobold Mini-boss Jump Charge Approach [DNT]"] = {
440457,
},
["[PH] Rescuing"] = {
440461,
},
["Web Beam - Left Hand [DNT]"] = {
440464,
},
["Hide and Seek Ping (DNT)"] = {
440465,
448535,
468333,
468334,
468335,
1303782,
1305355,
},
["Terreur de la mort"] = {
440466,
440469,
},
["Dague glaçante"] = {
440468,
441295,
441305,
},
["Web Beam - Right Hand [DNT]"] = {
440475,
},
["[DNT] Kill Credit - Provide Rations"] = {
440478,
},
["[DNT] Investigate Override Aura"] = {
440480,
},
["Teleport + Kill Credit [DNT]"] = {
440482,
},
["Invoque un hanneton nérubien"] = {
440485,
},
["[DNT] Investigate Fail Ping"] = {
440500,
456315,
},
["Éruption empalante"] = {
440503,
440504,
},
["Pal"] = {
440507,
},
["11.0 Z2 – Niveau max. – Ch 3 – Q2 – Transport à l’accès au conduit 1"] = {
440512,
},
["<DNT> Start Conversation>"] = {
440515,
},
["Poche d’air"] = {
440516,
},
["[DNT] Air Pocket Visuals"] = {
440517,
},
["<DNT> Play Scene"] = {
440518,
441593,
442155,
444955,
446026,
446855,
446875,
448196,
},
["Je te vois !"] = {
440525,
448799,
1303808,
},
["<DNT> Phase Shift"] = {
440530,
1226958,
},
["Écaille de l’Éveil"] = {
440532,
440537,
440572,
440573,
},
["Fire Blink Visual [DNT]"] = {
440534,
440540,
},
["11.0 Z2 – Niveau max. – Ch 3 – Q2 – Accès au conduit – Version FPath"] = {
440535,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Pipe 1 Ingress - Teleport Version [DNT]"] = {
440539,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Pipe 2 Ingress - Teleport Version [DNT]"] = {
440541,
},
["Abeille de feu"] = {
440544,
440546,
440548,
440565,
440568,
},
["Port de fournitures"] = {
440550,
},
["Kobold Lt Death Ping [DNT]"] = {
440554,
},
["Invocation d’un appât kobyss"] = {
440555,
},
["<DNT> Anduin Follow"] = {
440556,
440559,
},
["<DNT> Send Anduin to Turn in Spot"] = {
440570,
},
["Volant nérubien"] = {
440571,
},
["Mascotte de WOTLK déverrouillée"] = {
440575,
},
["Incision abyssale"] = {
440576,
440577,
},
["Monture de WOTLK déverrouillée"] = {
440578,
},
["Towing Egg Movement Check [DNT]"] = {
440582,
443462,
},
["[DNT] Drop Loot In Place"] = {
440587,
},
["Présence âcre"] = {
440607,
440608,
445281,
},
["[DNT] Positively Charged"] = {
440611,
},
["Cauldron as Spell Focus (DNT)"] = {
440612,
},
["[DNT]Intel Report Kill Credit Spell"] = {
440614,
},
["Projectile de toile"] = {
440619,
},
["Tour de lumière"] = {
440621,
},
["Lueur de lampe"] = {
440635,
442048,
},
["Invocation de Sang noir"] = {
440644,
},
["Par tâtonnements"] = {
440647,
},
["Donner les ordres"] = {
440649,
},
["Flamme jaillissante"] = {
440652,
440653,
},
["Terminer le suivi de quête"] = {
440654,
},
["Renforcement !"] = {
440655,
},
["Mesures préventives"] = {
440662,
},
["Sauver la mise"] = {
440669,
458650,
},
["Plumes divines"] = {
440670,
},
["Soins préventifs"] = {
440671,
},
["Impératif"] = {
440681,
},
["[DNT] Holding Mug"] = {
440682,
},
["Pink Elekk Aura Cancel"] = {
440686,
},
["Volée de miel"] = {
440687,
},
["[DNT]Emberthal Turn-in Conversation Aura"] = {
440688,
},
["Nuit éternelle"] = {
440689,
442275,
442276,
442277,
442278,
442584,
464923,
},
["Bombardement alchimique"] = {
440691,
440694,
},
["Combinaison de pierre du Néant"] = {
440698,
},
["Arcane Spell Visual"] = {
440706,
},
["Arcane Spell Visual 2"] = {
440708,
},
["Baliste"] = {
440714,
1244182,
1244213,
1244615,
1254395,
1254396,
},
["Baguette d’harmonisation"] = {
440716,
445550,
},
["Sceau proche"] = {
440717,
},
["[DNT] Node Kill Credit"] = {
440718,
1232053,
},
["Brinthe Takeoff [DNT]"] = {
440719,
},
["Nœud d’alignement"] = {
440723,
440736,
440737,
},
["Bandages récupérés"] = {
440729,
},
["Fixer les étagères"] = {
440732,
},
["Étagères branlantes"] = {
440733,
},
["Augmentation de modificateur d’apparence"] = {
440735,
},
["Évènements prévisibles"] = {
440738,
},
["[DNT] Cancel Beckon Conversation"] = {
440740,
},
["Vision jumelée"] = {
440742,
},
["Courbe-destin"] = {
440743,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Decoy Detected - 1. Ping Area Trigger Creator"] = {
440750,
},
["[DNT] Void Zone - Grant Experience - Pirate Loot"] = {
440758,
},
["Téléportation vers quelque part"] = {
440765,
446148,
},
["Sécurité assurée"] = {
440766,
},
["Traîner à l’abri"] = {
440767,
440770,
},
["Retour d’Alekk"] = {
440787,
},
["Arsenal : armement touché par le Vide"] = {
440797,
},
["[DNT] Wenren Helped Kill Credit"] = {
440799,
},
["Réduction obscure"] = {
440800,
440801,
454762,
457818,
458117,
458183,
},
["Choc sombrefaille"] = {
440805,
440806,
440807,
458849,
458850,
},
["Clé d’invocation"] = {
440808,
440811,
},
["Porteur de parchemin"] = {
440814,
},
["No NPC Damage Below 100%"] = {
440816,
},
["Tir de canot"] = {
440819,
},
["Fil d’Expérience"] = {
440831,
443196,
443206,
443215,
452592,
452600,
452608,
452616,
},
["Bonté de Chi Ji"] = {
440834,
440839,
},
["Rage méprisante"] = {
440849,
},
["[DNT] Unlearn Timerunning Utility Spells"] = {
440850,
},
["Parchemin intemporel de chaos"] = {
440851,
},
["Parchemin intemporel de puissance mystique"] = {
440852,
},
["Prière de désespoir purifié"] = {
440853,
},
["Prière de doute purifié"] = {
440854,
},
["Prière de peur purifiée"] = {
440855,
},
["Un festin d’âmes"] = {
440861,
444072,
444842,
},
["Pipe Cap [DNT]"] = {
440863,
},
["Apparition de verrou runique"] = {
440866,
},
["Porte principale nérub’ar"] = {
440867,
},
["Mâchoire glaireuse"] = {
440869,
},
["Aura de barrage"] = {
440871,
440894,
},
["Put Me in the Water Aura [DNT]"] = {
440872,
440979,
},
["Sanctuaire nérub’ar"] = {
440875,
},
["Pluie de miel"] = {
440876,
440880,
440881,
440887,
},
["Kill Trigger"] = {
440877,
},
["Caserne nérub’ar"] = {
440878,
},
["Pont nérub’ar"] = {
440879,
},
["En route vers les Terriers"] = {
440889,
440890,
440893,
440960,
},
["[DNT] Mount Up Kill Credit"] = {
440901,
},
["[DNT] Advance Objective and Start Client Scene"] = {
440902,
},
["Remettez-moi à l’eau"] = {
440905,
440980,
},
["[DNT] Fearbreaker Aura"] = {
440907,
443627,
},
["Chambres d’évolution nérub’ar"] = {
440908,
},
["Phase: Murmuring Guards [DNT]"] = {
440909,
},
["Salle d’opulence nérub’ar"] = {
440910,
},
["Bassins de sang nérub’ar"] = {
440911,
},
["Chaos intemporel"] = {
440916,
},
["Bouclier en fer"] = {
440917,
},
["Fist Weapons [DNT]"] = {
440918,
},
["Toucher intemporel"] = {
440920,
},
["Champ de glace"] = {
440933,
},
["Poigne de givre"] = {
440939,
},
["Violence purifiée"] = {
440940,
},
["Raffinage de chitine – |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
440942,
},
["Raffinage de chitine – |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
440943,
},
["Ensemble : plaque du Vengeur sacré"] = {
440944,
},
["Ensemble : soies du culte abyssal"] = {
440946,
},
["Ensemble : uniforme d’onyx igné"] = {
440947,
},
["Ensemble : habit de renaissance d’Ela’lothen"] = {
440948,
},
["Ensemble : flammes de blasphémateur des Aldrachi"] = {
440949,
},
["Ensemble : semblance de veilleur pandashan"] = {
440950,
},
["Ensemble : appel des joyaux de tentation"] = {
440952,
},
["Ensemble : trophées du champion fanatique"] = {
440953,
},
["Ensemble : exosquelette forgé d’âmes entoilé"] = {
440954,
},
["Ensemble : tenue de parade de magistère sin’dorei"] = {
440955,
},
["Ensemble : écailles de l’amasseur d’or"] = {
440956,
},
["Ensemble : camouflage de chasseur corveffroi"] = {
440957,
},
["Ensemble : imminence de disciple de Krag’wa"] = {
440958,
},
["Arsenal : armement de Vengeur sacré"] = {
440959,
},
["Arsenal : secrets du culte abyssal"] = {
440961,
},
["Arsenal : lames d’onyx ignées"] = {
440962,
},
["Arsenal : bénédictions de renaissance d’Ashamane"] = {
440963,
},
["Arsenal : glaives de blasphémateur des Aldrachi"] = {
440964,
},
["Arsenal : arsenal de veilleur pandashan"] = {
440965,
},
["Arsenal : appel des instruments de tentation"] = {
440966,
},
["Arsenal : agressivité du champion fanatique"] = {
440967,
},
["Arsenal : armement forgé d’âmes entoilé"] = {
440968,
},
["Arsenal : enchantement de magistère sin’dorei"] = {
440969,
},
["Arsenal : trésor de l’amasseur d’or"] = {
440970,
},
["Arsenal : préférence de chasseur corveffroi"] = {
440971,
},
["Abandon du personnage-joueur"] = {
440972,
1269063,
},
["Arsenal : outils de disciple de Krag’wa"] = {
440973,
},
["Bougie en train de fondre"] = {
440974,
},
["Ramassez-moi"] = {
440976,
},
["Aiguiser votre couteau"] = {
440977,
1223388,
},
["Destroy Fish On Abandon [DNT]"] = {
440982,
},
["Offensif : Flèche glaçante"] = {
440983,
},
["Entrave de l’Ordre de la nuit"] = {
440984,
440985,
440986,
},
["Cosmetic - EmoteWave Sitting"] = {
440988,
},
["Déblocage de porte"] = {
440990,
440994,
},
["Vitalité de vétéran"] = {
440993,
},
["Saignement artériel"] = {
440995,
},
["Impulsion envenimée"] = {
440999,
441145,
},
["Je suis là !"] = {
441002,
1260813,
},
["Porte une cape"] = {
441006,
},
["Porte des gants"] = {
441007,
},
["Porte l’appareil des Titans"] = {
441009,
},
["Holding Weapons [DNT]"] = {
441013,
},
["Phéromones fortifiantes"] = {
441015,
},
["Phéromones de berserker"] = {
441016,
},
["Phéromones rances"] = {
441019,
441021,
},
["Chaînes de falotier"] = {
441020,
},
["Falotier"] = {
441022,
464575,
},
["Phéromones nérubiennes"] = {
441023,
441428,
441430,
441507,
441508,
441690,
441696,
441700,
},
["Dressing [DNT]"] = {
441025,
},
["Donner une cape"] = {
441026,
},
["Donner des gants"] = {
441027,
},
["Donner des armes"] = {
441028,
},
["Donner l’appareil des Titans"] = {
441029,
441854,
},
["Bouteille pillée"] = {
441031,
},
["Deliver Cinderbrew KC [DNT]"] = {
441034,
},
["[DNT] Create Cinderbrew Sampler"] = {
441036,
},
["Phéromones instables"] = {
441037,
441038,
441039,
441040,
},
["Haine purifiée"] = {
441046,
},
["Orgueil purifié"] = {
441048,
},
["Colère purifiée"] = {
441050,
},
["Tunique marquée de runes"] = {
441051,
},
["Demi-bottes marquées de runes"] = {
441052,
},
["Poignées marquées de runes"] = {
441053,
},
["Chaperon marqué de runes"] = {
441054,
},
["Jambards marqués de runes"] = {
441055,
},
["Mantelet marqué de runes"] = {
441056,
},
["Baudrier marqué de runes"] = {
441057,
},
["Bracières marquées de runes"] = {
441058,
},
["Cuirasse gravée de glyphes"] = {
441059,
},
["Croquenots gravés de glyphes"] = {
441060,
},
["Gantelets gravés de glyphes"] = {
441061,
},
["Semblance gravée de glyphes"] = {
441062,
},
["Cuissières gravées de glyphes"] = {
441063,
},
["Épaulettes gravées de glyphes"] = {
441064,
},
["Lien gravé de glyphes"] = {
441065,
},
["Protège-bras gravés de glyphes"] = {
441066,
},
["[DNT] Cancel Stealth"] = {
441071,
},
["Aimant à souvenir"] = {
441075,
441078,
441095,
},
["Tambours intemporels"] = {
441076,
},
["Fiole du cours du temps"] = {
441079,
},
["Explosion d’acide"] = {
441080,
441083,
441084,
442111,
460782,
},
["Explosion magnétique"] = {
441098,
441101,
441104,
441105,
},
["[DNT]Send Event - Ping Kalecgos and Cindrethresh to Walk"] = {
441102,
},
["Lances Visual"] = {
441107,
},
["Philtre de puissance du cours du temps"] = {
441108,
},
["Breuvage de santé du cours du temps"] = {
441109,
},
["Stratégies antiques"] = {
441111,
},
["Friandise pour drake"] = {
441117,
1225965,
},
["Lance-abeille"] = {
441119,
441123,
441344,
},
["Invocation d’araignée sur le visage"] = {
441121,
},
["[DNT] Combat Section 1!"] = {
441122,
447530,
},
["Trille de la couvée rassasiée"] = {
441131,
460613,
},
["Petit œuf"] = {
441138,
444332,
452661,
453962,
457547,
},
["Weapon Visual [DNT]"] = {
441139,
},
["Piqûres"] = {
441141,
},
["Œuf moyen"] = {
441142,
442723,
446400,
452664,
453968,
458956,
},
["Lame invisible"] = {
441144,
441146,
459485,
},
["Des abeilles ?"] = {
441148,
},
["Bon de Nostwin"] = {
441154,
1225967,
},
["Réponse normale de Zed-Zed ZZ-01-47"] = {
441156,
},
["Réponse brusque de Zed-Zed ZZ-01-47"] = {
441158,
},
["Bips de réponse – Zed-Zed ZZ-01-47"] = {
441159,
},
["Parchemin d’invocation"] = {
441169,
},
["Gros œuf"] = {
441174,
442691,
452665,
453969,
},
["Appât skardyn"] = {
441178,
441218,
441220,
},
["Frénésie vertueuse"] = {
441197,
441198,
441199,
},
["Commande d’escadre"] = {
441206,
},
["Martyr sacré"] = {
441207,
441208,
441209,
441210,
},
["Renversement de boisson"] = {
441214,
},
["Aura palpitante"] = {
441217,
},
["Study the Altar [DNT]"] = {
441223,
441349,
441350,
},
["Tisserande amicale"] = {
441227,
465376,
465720,
465721,
},
["Cosmetic - EmoteTalk Upper"] = {
441232,
441234,
},
["Cryptogramme : Coup critique"] = {
441236,
},
["Cryptogramme : Hâte"] = {
441237,
},
["Cryptogramme : Maîtrise"] = {
441238,
},
["Cryptogramme : Polyvalence"] = {
441239,
},
["Des échantillons gratuits ?"] = {
441242,
},
["Siège impitoyable"] = {
441246,
441248,
},
["Reset Combat [DNT]"] = {
441249,
},
["Miroirs"] = {
441250,
},
["Trousse de réparation"] = {
441251,
446113,
},
["Vol agile"] = {
441253,
},
["Miel régénérant"] = {
441254,
441311,
441627,
441646,
},
["Kill Ping [DNT]"] = {
441258,
},
["Harpon de toile"] = {
441261,
},
["Boss Ping [DNT]"] = {
441262,
},
["Diversions sournoises"] = {
441263,
},
["Saccage total"] = {
441264,
},
["Créature de la grotte"] = {
441267,
},
["Linceul d’énergie statique"] = {
441269,
},
["Zap [DNT]"] = {
441271,
463861,
},
["Frappes déroutantes"] = {
441273,
},
["Frappes désorientantes"] = {
441274,
},
["Kobold caché"] = {
441278,
},
["Kobold invoqué"] = {
441279,
},
["Skardyn invoqué"] = {
441280,
},
["Catalyzing Froth"] = {
441291,
441293,
},
["[DNT] Burning Flames"] = {
441292,
441393,
},
["Gravure de pioche"] = {
441296,
},
["À toute vitesse"] = {
441301,
},
["11.0 Z2 – Niveau max. – Ch 3 – Q2 – Période de grâce de détection"] = {
441309,
},
["Plaie lacérée"] = {
441314,
},
["Extraction [DNT]"] = {
441317,
},
["Forme parfaite"] = {
441321,
441326,
453917,
},
["[DNT] Investigation Success"] = {
441322,
},
["[DNT] Vehicle Test Spell"] = {
441323,
},
["Griffon doré remémoré"] = {
441324,
},
["Coursier du vent remémoré"] = {
441325,
},
["Véhicule à siège d’auberge"] = {
441328,
},
["Œuf délicieux"] = {
441330,
},
["Spawn Sound [DNT]"] = {
441331,
},
["[DNT] Attack2HL>CombatWound"] = {
441332,
},
["Spores corruptrices"] = {
441333,
442694,
},
["Éveil explosif"] = {
441334,
},
["[DNT] Zarein Zaps Victims"] = {
441338,
},
["Mille coupures"] = {
441346,
},
["Courroux d’abeille"] = {
441351,
441353,
},
["[DNT] Time Bubble"] = {
441356,
1241140,
},
["Écoute de leur chant"] = {
441358,
},
["Frappe vacillante"] = {
441359,
},
["[DNT] Mechanohog Water Check"] = {
441361,
},
["Waterworks - Left Waterwheel Credit [DNT]"] = {
441363,
},
["Waterworks - Right Waterwheel Credit [DNT]"] = {
441364,
},
["Waterworks - Wax Right Destruction Credit [DNT]"] = {
441365,
},
["Propagande de l’Ordre de la nuit"] = {
441366,
},
["Rafale agile"] = {
441367,
459497,
},
["Étourdissement de spores"] = {
441374,
},
["[DNT] 11.0 Z1 - Max Level - 10 - Post RTC (RPS)"] = {
441386,
441411,
},
["Venin d’abeille"] = {
441394,
441397,
},
["Froid concentré"] = {
441396,
441400,
441402,
},
["Sans scrupules"] = {
441398,
},
["Fourberies"] = {
441403,
},
["Enragement par les ombres"] = {
441405,
},
["[DNT] Countdown Aura"] = {
441407,
},
["N’ayez pas l’air suspect"] = {
441415,
},
["Pousse mortelle"] = {
441422,
},
["Phase Transition P2 -> P1"] = {
441427,
},
["Couverture nuageuse"] = {
441429,
441587,
},
["Cuvée ratée"] = {
441434,
441496,
441501,
441505,
},
["Mode arachnophobie"] = {
441437,
},
["Bar clandé des mandataires des machines"] = {
441438,
},
["Spawn Machine Speaker [DNT]"] = {
441440,
},
["Manne de la Lumière"] = {
441442,
},
["Moule savoureuse"] = {
441443,
},
["Sac d’épices"] = {
441444,
},
["Phase Transition P1 -> P2"] = {
441445,
1230231,
},
["Manche d’arme bénie"] = {
441460,
443743,
447005,
},
["Bande d’armure frémissante"] = {
441461,
443902,
},
["[DNT] Infinites Disguise"] = {
441463,
441468,
},
["[DNT] Cosmetic Black Shadow Edge Glow"] = {
441473,
},
["Important Location [DNT]"] = {
441474,
},
["Genèse sauvage"] = {
441476,
},
["Start Conversation if conditions are true[DNT]"] = {
441484,
453330,
453449,
461813,
466942,
1225920,
},
["Winter Veil Suit [DNT]"] = {
441486,
},
["Poussiérateur"] = {
441488,
},
["Fin de l’histoire !"] = {
441494,
446746,
},
["Thérapie de spores"] = {
441503,
},
["<DNT> Start Private Conversation"] = {
441509,
},
["Couverts"] = {
441521,
},
["Invocation de couverts"] = {
441523,
441524,
441528,
},
["Web Beam - Between Bombs [DNT]"] = {
441525,
},
["[DNT] Spellvis for Clogged Delve Drain"] = {
441526,
},
["Volonté de Xalan"] = {
441531,
},
["[DNT] Move to Shooting Vehicle"] = {
441533,
1216658,
},
["Noblegarden Suit [DNT]"] = {
441535,
},
["[DNT]Summon Husband"] = {
441536,
},
["[DNT]Husband Maintain Summons"] = {
441537,
},
["Ensemble : loyauté des Sombrelances"] = {
441539,
},
["Vision de l’archimage"] = {
441541,
},
["Débouchage de canalisation"] = {
441542,
441550,
},
["Retirer les chaînes"] = {
441544,
},
["Traction de toile"] = {
441546,
441547,
441548,
450900,
450901,
},
["Traction de canalisation terminée"] = {
441549,
},
["Drain Area Trigger [DNT]"] = {
441552,
},
["Traumatisme réactif"] = {
441554,
441692,
461638,
464628,
},
["Invocation de boss de varech"] = {
441555,
},
["Vapeur réactive"] = {
441556,
441703,
451275,
451315,
},
["Contrôleur de Rémi"] = {
441563,
},
["Surcharger les cryptogrammes"] = {
441573,
},
["Frappe sureki"] = {
441579,
441611,
441621,
},
["Aspiration à air"] = {
441580,
},
["Old God Aura stack = 0"] = {
441588,
},
["<DNT> KC"] = {
441592,
457131,
457499,
460844,
},
["Dôme de foudre"] = {
441608,
},
["Suppression d’aura de Dieu très ancien"] = {
441610,
},
["Vile décharge"] = {
441612,
450394,
450395,
450522,
465175,
},
["Vortex de rets"] = {
441624,
441626,
441634,
441644,
441788,
457327,
},
["Motherlode Accept - Ping ZZ"] = {
441629,
},
["Hologramme de Dagran – Accepter la quête du Filon"] = {
441632,
},
["[DNT]Ping Wife to Eat Husband"] = {
441637,
},
["Rivepatte remémorée"] = {
441643,
449777,
},
["Furie sanguinaire surnaturelle"] = {
441645,
},
["[DNT]Kill and Eat Husband"] = {
441648,
},
["KC: Shinies Collected [DNT]"] = {
441649,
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
["Démarrage d’histoire"] = {
441651,
442246,
442546,
442978,
443072,
462299,
462302,
462323,
462324,
462325,
},
["Vapeurs néfastes"] = {
441653,
},
["Shadowvein Mine Final Lever Activation Credit [DNT]"] = {
441655,
},
["Tremblement d’écran auto retardé"] = {
441658,
},
["Magni ?"] = {
441660,
},
["Grenade de phéromones"] = {
441663,
},
["Bougie entoilée"] = {
441664,
},
["Baeny la Barrique"] = {
441665,
},
["Source de puissance"] = {
441675,
1288077,
},
["Plateforme de saut pour elekk"] = {
441677,
},
["Maîtrise des formes sauvages"] = {
441678,
441685,
441686,
441688,
},
["PH. Le Dieu très ancien vous hait"] = {
441687,
},
["Transformation renforcée"] = {
441689,
},
["Afflux de puissance sauvage"] = {
441691,
441704,
442562,
},
["Vide oppressant"] = {
441693,
441699,
441706,
442192,
1226952,
},
["Motherlode Complete - Ping ZZ"] = {
441694,
},
["Potentiel ursin"] = {
441695,
441698,
},
["Hologramme de Dagran – Fin de la quête du Filon"] = {
441697,
},
["Potentiel félin"] = {
441701,
441702,
},
["Puissance du Vol draconique noir"] = {
441705,
},
["Images étranges"] = {
441707,
441710,
},
["Annuler Magni"] = {
441708,
},
["Relâcher le contrôle"] = {
441709,
},
["Membre de l’expédition invoqué"] = {
441713,
},
["Rythme de la victoire"] = {
441714,
},
["Chute entoilée"] = {
441715,
},
["[DNT] Q6 Client Scene"] = {
441718,
},
["Embuscade contre les victimes appâtées"] = {
441720,
},
["[DNT] Shraubendre Supercharge"] = {
441723,
},
["Laisse de toile"] = {
441724,
},
["[DNT] Robot Attack Complete"] = {
441729,
},
["Carreau obscurci"] = {
441730,
},
["[DNT] 11.0 Z1 - Max Level - 15 - Teleport to Start"] = {
441734,
},
["Dynamite Mine-Trankil"] = {
441736,
441737,
441738,
441750,
441901,
441902,
441903,
},
["[DNT] Damage Titan Construct"] = {
441743,
470509,
},
["Piège à grenouilles de Roche-Tranquille"] = {
441756,
441761,
},
["[DNT] Pass Damage"] = {
441758,
470510,
},
["11.0 Z2 – Niveau max. – Ch 3 – Q11 – Interaction avec le golem abandonné"] = {
441768,
},
["Rayon de maintenance"] = {
441770,
441864,
442748,
},
["Claquement de piège"] = {
441771,
},
["Barrage entropique"] = {
441775,
460599,
460600,
},
["[DNT] \"Go Loud\" Explosion Timeline Scene"] = {
441778,
},
["Corps pris dans la pierre"] = {
441779,
},
["Brins de réalité"] = {
441780,
441782,
445510,
},
["Lame ascendante"] = {
441786,
},
["Éruption enfouie"] = {
441791,
460360,
1223006,
1223007,
1223008,
1226289,
1226290,
1226291,
1227777,
1227779,
1227789,
},
["Pterreurdactyle d’ambre"] = {
441794,
},
["Voile de phéromones"] = {
441795,
442178,
442185,
},
["11.0 Z2 – Niveau max. – Ch 3 – Q11 – G1 – Dernière vague prête"] = {
441797,
},
["Explosifs ténébreux"] = {
441803,
},
["Relique d’ombre"] = {
441805,
},
["Blessure effroyable"] = {
441809,
441812,
451177,
470159,
},
["Accident impliquant une pioche"] = {
441813,
},
["Agressivité impitoyable"] = {
441814,
441817,
},
["Enclos d’ombre"] = {
441820,
},
["Coups létaux"] = {
441824,
441825,
441827,
},
["Play Conversation [DNT]"] = {
441826,
},
["11.0 Z2 – Niveau max. – Ch 3 – Q11 – G2 – Dernière vague prête"] = {
441828,
},
["Aggravation des blessures"] = {
441829,
},
["Send Event, conditioned [DNT]"] = {
441830,
459823,
459824,
464822,
1223920,
1238312,
1238314,
1251103,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - G1 Ping to ZZ Interact"] = {
441831,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - G2 Ping to ZZ Interact"] = {
441832,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - G3 Ping to ZZ Interact"] = {
441833,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - G4 Ping to ZZ Interact"] = {
441834,
},
["Saccage des griffes"] = {
441835,
},
["11.0 Z2 – Niveau max. – Ch 3 – Q11 – G3 – Dernière vague prête"] = {
441836,
},
["11.0 Z2 – Niveau max. – Ch 3 – Q11 – G4 – Dernière vague prête"] = {
441837,
},
["Chaise de plage colorée"] = {
441839,
},
["Force bestiale"] = {
441841,
},
["Endurance de la harde"] = {
441844,
},
["Frappe en plein cœur"] = {
441845,
458724,
},
["Destruction du pouvoir"] = {
441846,
},
["[DNT] Finich combat section 1"] = {
441858,
},
["Entraves royales"] = {
441859,
441860,
441865,
441867,
441870,
441877,
441881,
441882,
},
["Ping ZZ pour la batterie"] = {
441863,
},
["[DNT] Finish combat either section"] = {
441866,
442121,
442148,
447525,
},
["Œil de l’Éveil"] = {
441871,
},
["Cocon royal"] = {
441872,
},
["Marionnette"] = {
441879,
},
["Carrying Y'tekhi[DNT]"] = {
441886,
},
["Fire - cosmetic [DNT]"] = {
441888,
},
["Ping pour faire exploser la batterie"] = {
441889,
},
["Explosion de batterie"] = {
441890,
},
["Mine à toile nérubienne suspendue longue"] = {
441892,
},
["Étiolement"] = {
441894,
},
["[DNT] Whiskerlash Skull Hat"] = {
441898,
},
["Bombe de Brassecendre"] = {
441906,
441925,
442053,
},
["Corps broyé par la pierre"] = {
441926,
},
["Nourriture gratuite"] = {
441950,
},
["Déguisement invisible"] = {
441952,
},
["Capture de papillons"] = {
441953,
},
["Papillons voletants"] = {
441954,
},
["<DNT> Play Conversation"] = {
441956,
442189,
451182,
451184,
451186,
451192,
1226750,
1238146,
1272117,
1272386,
1272963,
1276297,
1276955,
},
["Soie saisissante"] = {
441957,
441958,
460182,
460184,
460187,
460203,
464593,
468690,
468693,
},
["Jarre de lumiptères"] = {
441962,
442094,
442099,
442101,
442106,
},
["Technique de pacte"] = {
441963,
},
["Techniques anciennes"] = {
441965,
},
["Sauvagerie ancienne"] = {
441967,
},
["Rapidité ancienne"] = {
441968,
},
["Offensif : Brise-Terre"] = {
441970,
},
["Offensif : Tourbillon de feu"] = {
441971,
},
["Offensif : Bouclier sacré"] = {
441972,
},
["Offensif : Sphère de mana"] = {
441973,
},
["Offensif : Hache incandescente"] = {
441974,
},
["Offensif : Vents tranchants"] = {
441975,
},
["Offensif : Bombe d’étoiles"] = {
441976,
},
["Faim ancienne"] = {
441977,
1233463,
1233464,
1233466,
},
["Offensif : Claquereau toxique"] = {
441978,
},
["Utilitaire : Chausse-trapes explosives"] = {
441979,
},
["Utilitaire : Disparition dans l’ombre"] = {
441980,
},
["Manœuvres antiques"] = {
441981,
},
["Utilitaire : Faëmorphe"] = {
441982,
},
["Utilitaire : Chaînes de chasse"] = {
441983,
},
["Utilitaire : Bond sismique"] = {
441984,
},
["Utilitaire : Repoussement"] = {
441985,
},
["Utilitaire : Éclat de glace"] = {
441986,
},
["Ensemble: masque de Lukou"] = {
441987,
},
["Ensemble : masque de Kevo ya Siti"] = {
441988,
},
["[DNT] Drain Cosmetic Phase"] = {
441989,
},
["Une lumière dans l’ombre"] = {
441991,
},
["Accès au laboratoire"] = {
441992,
},
["Maintain Pheromone Aura [DNT]"] = {
441993,
},
["Utilitaire : Pièges d’acier"] = {
441995,
},
["Utilitaire : Tempête de vent"] = {
441996,
},
["[DNT] Combat Section 2!"] = {
442000,
},
["[DNT] Finish combat section 2"] = {
442035,
},
["Détection d’illusion"] = {
442036,
},
["Cocon tissé"] = {
442039,
442040,
442303,
442305,
442323,
},
["Décoction instable : sommeil"] = {
442044,
},
["Destruction d’illusions"] = {
442046,
444095,
},
["[DNT] Splash Visual"] = {
442051,
},
["Tranchefer fracassant"] = {
442052,
},
["Objet : temps en bouteille"] = {
442057,
},
["Objet : tonneau"] = {
442070,
},
["Objet : caisse de poulets"] = {
442071,
},
["Objet : lance-gravité gnome"] = {
442072,
},
["Objet : roquettes de colle gobeline"] = {
442073,
},
["Objet : canonnade de Labarrique"] = {
442074,
},
["Objet : mécabécane"] = {
442075,
},
["Objet : casse-croûte pour perroquet"] = {
442076,
},
["Commande prête !"] = {
442077,
442078,
1219198,
},
["Commande prête"] = {
442079,
},
["Objet : coffre piégé"] = {
442080,
},
["Objet : bombe fumigène"] = {
442081,
},
["Objet : sloop à l’épreuve des tempêtes"] = {
442082,
},
["Objet : étrange bonhomme de neige"] = {
442083,
},
["Objet : l’embuscade"] = {
442085,
},
["Apparition de morceaux de minerai"] = {
442086,
442087,
442088,
442089,
442090,
442091,
},
["Éclat pillé"] = {
442093,
},
["Torrent aquatique"] = {
442095,
442098,
442100,
1272335,
1272336,
1280112,
1282742,
1291261,
},
["Déchaînement de l’essence vitale"] = {
442105,
},
["[DNT] Summon Parrot"] = {
442109,
},
["Web Beam - Left Leg [DNT]"] = {
442110,
},
["Web Beam - Right Leg [DNT]"] = {
442112,
},
["[DNT] Summon Parrot - Only Summoner"] = {
442113,
},
["Mort ténébreuse"] = {
442114,
442115,
},
["Mousseuse"] = {
442117,
442122,
},
["Trou creusé trop haut"] = {
442118,
442165,
},
["[DNT] Awakening The Machine End/Teleport/Failstate"] = {
442120,
},
["Point sur la situation"] = {
442123,
},
["First Ascended Name Override [DNT]"] = {
442127,
},
["Décoction instable : flétrissement"] = {
442128,
},
["Décoction instable : exécution"] = {
442129,
},
["Décoction instable : régénération"] = {
442130,
},
["Décoction instable : souffrance"] = {
442131,
},
["Décoction instable : indomptable"] = {
442132,
},
["Décoction instable : vorace"] = {
442133,
442202,
},
["Éclat luminescent"] = {
442136,
},
["<DNT> Placeholder Text"] = {
442137,
472799,
473884,
1220652,
1223369,
1227871,
1235680,
1262285,
},
["Salve d’éclairs"] = {
442142,
442922,
442943,
450925,
451129,
458958,
458959,
},
["[RP]Boule du Vide"] = {
442143,
442151,
},
["Infection mycotique"] = {
442146,
},
["<DNT> Send Event"] = {
442152,
},
["<DNT> Placeholder text"] = {
442160,
},
["Douce lueur"] = {
442167,
},
["Obscurcissement total"] = {
442169,
},
["Honorer le Terrestre inerte"] = {
442170,
},
["Extraction élémentaire"] = {
442171,
},
["Extraction de sable"] = {
442174,
442181,
},
["Extraction de varech"] = {
442175,
},
["Extraction d’eau"] = {
442176,
},
["Extraction de mer"] = {
442182,
},
["Extraction aquatique"] = {
442183,
},
["Flammes flamboyantes"] = {
442186,
1216687,
},
["Ciel menacé"] = {
442187,
},
["[DNT]Cancel Husband Nerubian Summon"] = {
442195,
},
["La voie est libre !"] = {
442196,
},
["Aide de Klaskin"] = {
442198,
},
["Channel: Dark Water Magic to Target and cosmetic stun"] = {
442199,
},
["Summon Webslinger [DNT]"] = {
442200,
461340,
},
["Seringue de souilleur"] = {
442205,
},
["Toile réactive"] = {
442208,
442228,
442229,
442230,
442231,
442232,
442234,
},
["Liens de soie"] = {
442210,
},
["[DNT] Player Mounts Shraubendre - 12"] = {
442220,
},
["Réprimandes du désespoir"] = {
442237,
},
["Bannière draconique des Aspects"] = {
442240,
},
["Allumer l’encens"] = {
442244,
1270474,
1300835,
},
["Small Distraction - Credit"] = {
442245,
},
["Effroi en cascade"] = {
442248,
442269,
442270,
442271,
},
["Appel d’arantéliste"] = {
442249,
},
["[DNT] Cosmetic Spawn State Emerge Freeze"] = {
442252,
},
["[DNT]Hailing Klaskin"] = {
442256,
},
["[DNT] Clothing Shifter"] = {
442258,
},
["[DNT]Cancel Hail Klaskin Root Aura"] = {
442260,
},
["Apparition de parasites"] = {
442261,
},
["Énergie à 100"] = {
442262,
1311506,
},
["Mutation : accélérée"] = {
442263,
458207,
},
["Despawn Me (DNT)"] = {
442265,
},
["Éruption de mine fongique"] = {
442266,
442273,
442279,
},
["Furie sanguinaire du souilleur"] = {
442267,
},
["Sang répugnant"] = {
442268,
},
["[DNT]Player Aura for Combat Tracking"] = {
442281,
},
["[DNT]Husband Aura for Combat Tracking"] = {
442282,
},
["[DNT]Cancel Combat Tracking Aura on Husband"] = {
442283,
},
["Revêtement corrompu"] = {
442285,
},
["[DNT]Coast is Clear Kill Credit"] = {
442286,
},
["Rafale transcendée"] = {
442287,
},
["Arme dégainée de test"] = {
442288,
},
["Fin sanglante"] = {
442289,
},
["Art du glaive"] = {
442290,
444661,
444810,
},
["Chavaucher le voltigeur d’évasion"] = {
442291,
},
["Glaive de saccageur"] = {
442294,
444686,
444764,
1283344,
},
["[DNT]Returned Husband Kill Credit Spell"] = {
442298,
},
["[DNT] Cosmetic Spell"] = {
442302,
},
["Enveloppe de toile"] = {
442304,
442309,
},
["Reconnaissance du lieu"] = {
442307,
442311,
442313,
},
["Reconnaissance du bazar Ombreux"] = {
442308,
442310,
},
["Reconnaissance de la gorge Frémissante"] = {
442312,
},
["[DNT] Haimaz Flower Hat"] = {
442314,
},
["Rivières invoquées"] = {
442315,
455493,
1282440,
},
["[DNT] 11.0 Z1 - Max Level - Stormriders Assessed"] = {
442317,
},
["Une simple histoire"] = {
442318,
442322,
},
["[DNT] Healer Threat Reduction"] = {
442320,
},
["Électrisation"] = {
442324,
444247,
1231544,
},
["[DNT] Trigger Shraubendre"] = {
442325,
},
["Assemblage remémoré"] = {
442327,
},
["Raffinage de bismuth – |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
442328,
},
["Raffinage de bismuth – |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
442329,
},
["Raffinage d’aqirite – |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
442330,
},
["Raffinage d’aqirite – |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
442331,
},
["Raffinage de griffefer – |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
442332,
},
["Raffinage de griffefer – |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
442333,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Pipe 1 Egress - Teleport Version [DNT]"] = {
442335,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Pipe 2 Egress - Teleport Version [DNT]"] = {
442336,
},
["Engeance remémorée"] = {
442337,
},
["Lancer les îles aux Dragons"] = {
442340,
},
["[DNT]Ping Guardian Klaskin to Despawn"] = {
442341,
},
["Lancer la grotte de Zaralek et la faille temporelle"] = {
442342,
},
["Lancer le Rêve d’émeraude"] = {
442343,
},
["[DNT]Ping Snack Klaskin to Teleport"] = {
442344,
},
["[DNT] Hearing Whispers"] = {
442346,
},
["Tirer au canon"] = {
442347,
},
["Dummy Interact with Point Anim"] = {
442349,
},
["[DNT]Cancel Maintain Aura Klaskin"] = {
442350,
},
["Gossip NPC Appearance - Noblegarden"] = {
442352,
},
["Gossip NPC Appearance - Love is in the Air [DNT]"] = {
442353,
},
["[DNT]Ping Husband and Wife to Clone for RP"] = {
442356,
},
["[DNT] Talk and Fly Delay"] = {
442357,
},
["Mécarmure cavepierre"] = {
442358,
},
["[DNT]Aura for Player to see Snack Husband"] = {
442359,
},
["[DNT]Cancel Snack Husband Aura"] = {
442360,
},
["Sortie aléatoire proche"] = {
442361,
},
["[DNT] Despawn Personal Clones"] = {
442365,
471708,
1265503,
1265946,
1278015,
},
["De l’eau !"] = {
442366,
},
["Invocation d’Elmo Germecœur"] = {
442368,
442370,
},
["Rempart de foudre"] = {
442371,
442379,
442380,
442402,
442403,
442404,
442405,
442406,
442407,
442409,
442410,
442411,
443239,
},
["Water - Cosmetic - 0d rotation"] = {
442374,
},
["Water - Cosmetic - 0d rotation - Red 1"] = {
442375,
},
["Water - Cosmetic - 0d rotation - Yellow 2"] = {
442376,
},
["Water - Cosmetic - 0d rotation - Blue 3"] = {
442377,
},
["<DNT> Choice"] = {
442383,
1261392,
1296066,
1301559,
1310051,
1310070,
},
["[DNT]Feign Death"] = {
442386,
},
["Lancer de Lueur stellaire"] = {
442388,
},
["Lueur stellaire"] = {
442389,
},
["<DNT> Delay Test"] = {
442394,
},
["Burrow Effect [DNT]"] = {
442398,
},
["Tome d’éveil draconique"] = {
442401,
},
["Don de la messagère"] = {
442408,
},
["Terre retournée"] = {
442412,
},
["Utilitaire : Rempart de foudre"] = {
442413,
},
["On dégage !"] = {
442414,
442415,
1281715,
},
["Lance Tisse-fer"] = {
442418,
},
["Molosse sombre"] = {
442419,
},
["[DNT] Player Tracker - Teammate In Storm"] = {
442420,
},
["Feindre la mort permanent (petite flaque de sang sombre, pas d’animation)"] = {
442423,
442425,
442426,
},
["Du calme !"] = {
442427,
},
["Mèche de flambée"] = {
442429,
442801,
},
["Ingestion de Sang noir"] = {
442430,
442432,
442437,
446848,
449128,
450545,
453953,
466895,
},
["Papillote du Voile d’hiver"] = {
442433,
},
["Archonte des tempêtes"] = {
442434,
442445,
442485,
442486,
442494,
442550,
442551,
442552,
442575,
442594,
442597,
442598,
442599,
442600,
442601,
442816,
442819,
442820,
442821,
442822,
442823,
442824,
442825,
442826,
442827,
442828,
442829,
442830,
442831,
442832,
442833,
442834,
442835,
442836,
442837,
442838,
442839,
442840,
442841,
442842,
442843,
442844,
442845,
442846,
442855,
442856,
442857,
442858,
442859,
442860,
442861,
442862,
442864,
442865,
442866,
442867,
442868,
442869,
},
["Rafale de glaive"] = {
442435,
},
["Boîte de jouets à botter"] = {
442444,
},
["Compagnon de Gouffre"] = {
442446,
},
["KC: Helped Small [DNT]"] = {
442447,
},
["Cage de mornetoile"] = {
442453,
442455,
442457,
442493,
450754,
},
["Corne-de-Pierre de la Main d’argent"] = {
442454,
},
["[DNT] Lightning Absorb"] = {
442458,
},
["Puissance du Sang noir"] = {
442464,
},
["[DNT] Die Already"] = {
442467,
},
["[DNT] Summon Reward"] = {
442468,
457952,
457954,
458231,
458232,
458234,
458236,
458237,
458239,
458240,
458241,
458242,
},
["File d’attente pour Bataille en haute mer : mode héroïque"] = {
442477,
442478,
},
["File d’attente pour L’attaque de Zan’vess"] = {
442479,
442480,
},
["KC: Helped Large [DNT]"] = {
442481,
},
["Fils de protection"] = {
442489,
},
["Forcer"] = {
442490,
},
["Lame incisive"] = {
442492,
},
["[DNT]Trash RP Fear"] = {
442496,
},
["Engagement intense"] = {
442497,
},
["Cruel [DNT]"] = {
442499,
442500,
},
["Explosefer tissé"] = {
442501,
442510,
},
["Faim de Lame de guerre"] = {
442502,
442503,
442507,
463765,
},
["Purification de Terrestre moussu"] = {
442513,
},
["Aspérité"] = {
442517,
453038,
},
["[DNT]Control Hulk"] = {
442520,
},
["La tournée du patron"] = {
442525,
442542,
442545,
},
["Illumination scintillante"] = {
442529,
},
["Flamme ardente"] = {
442533,
442534,
},
["Décharge de mornetoile"] = {
442536,
},
["[DNT] Summon Sweets-smelling mole"] = {
442537,
},
["Cosmetic Piece"] = {
442538,
442554,
442555,
442556,
442557,
1248618,
1248634,
1248635,
1248654,
1248656,
1248778,
},
["[DNT] Batzvara - Terrace Randoms - START PING"] = {
442541,
},
["[DNT] Push Actionset"] = {
442547,
},
["Corruption d’ombres"] = {
442553,
},
["Chatoiement scintillant"] = {
442564,
},
["Chitine sinistre"] = {
442566,
},
["Cuir chargé par la tempête"] = {
442567,
},
["Convo Launcher - Midpoint [DNT]"] = {
442568,
},
["Carapace sans-soleil"] = {
442569,
},
["Maintain Summon - Batzvara [DNT]"] = {
442570,
442571,
},
["Peau tonnante"] = {
442572,
},
["[DNT] Time Boss Non Interactable"] = {
442576,
},
["Feindre la mort (assis + arme dégainée)"] = {
442588,
},
["Cire d’abeille"] = {
442589,
},
["Storm Energy [DNT]"] = {
442590,
442591,
},
["Désagrégation de mornetoile"] = {
442596,
},
["Sceau du règne"] = {
442602,
},
["Teleport and sound Only [DNT]"] = {
442610,
},
["Excitation des sens"] = {
442614,
},
["Révélation de phéromones"] = {
442618,
},
["Marque du saccageur"] = {
442624,
442679,
},
["Expérience de l’affûtage"] = {
442626,
1226060,
},
["Maîtrise de l’affûtage"] = {
442630,
1226061,
},
["Gerbe sanglante"] = {
442631,
442635,
442656,
442987,
445936,
454848,
464223,
},
["Expérience de la découpe"] = {
442637,
},
["Expertise de la découpe"] = {
442639,
},
["Maîtrise de la découpe"] = {
442640,
},
["Surprise grouillante"] = {
442641,
442995,
},
["Qu’est-ce que c’est ?"] = {
442642,
442653,
},
["Appât à poisson arc-en-ciel spéculaire"] = {
442644,
451523,
},
["Appât à bar muet des rivières"] = {
442645,
451525,
},
["Appât à brochet de Dorn"] = {
442646,
451526,
},
["Appât à poisson-marteau d’Arathor"] = {
442647,
451527,
},
["Appât à cherchepêche rugissant"] = {
442648,
451528,
},
["Imprégnation : cristal"] = {
442649,
},
["Imprégnation : spores"] = {
442650,
},
["Imprégnation : frémissement"] = {
442651,
},
["Leurre à créature insaisissable"] = {
442652,
442680,
},
["Odeur de leurre à bête"] = {
442654,
442807,
},
["Leurre à bête suprême"] = {
442655,
460482,
},
["Delve Key Pickup Credit"] = {
442658,
},
["Toile curative"] = {
442661,
442662,
452162,
},
["File d’attente pour Démolissez ce mur !"] = {
442667,
442668,
},
["File d’attente pour Débarcadère de la mer des Tempêtes"] = {
442669,
},
["File d’attente pour L’assaut de Shaol’mara"] = {
442670,
},
["File d’attente pour L’assaut de Zeb’tula"] = {
442671,
},
["File d’attente pour En route vers les cieux !"] = {
442672,
442673,
},
["File d’attente pour La chute de Shan Bu"] = {
442674,
442675,
},
["File d’attente pour Le fabuleux trésor du roi-tonnerre"] = {
442676,
},
["Mole Target [DNT]"] = {
442677,
},
["Marker Guide [DNT]"] = {
442681,
},
["Imprégnation cristalline"] = {
442682,
},
["Tactiques des Aldrachi"] = {
442683,
},
["Imprégnation frémissante"] = {
442684,
},
["Fusiospore"] = {
442685,
},
["Frisson du combat"] = {
442686,
442688,
442695,
1227062,
},
["Soutien de Xuen"] = {
442687,
},
["Alleria Timeline [DNT]"] = {
442692,
},
["Naissance d’araignée colossale"] = {
442696,
442697,
},
["AlleriaRemovedVoidBubble [ DNT]"] = {
442698,
443187,
},
["Larve juteuse"] = {
442700,
},
["Esprit vengeur du feu"] = {
442701,
443099,
443100,
443102,
},
["Vide d’Alleria"] = {
442707,
},
["Aucune visite !"] = {
442709,
},
["11.0 Z2 – Niveau max. – Ch 3 – Q11 – Détente sans visiteur"] = {
442712,
},
["Q06 Cancel [DNT]"] = {
442713,
},
["Armée dédiée"] = {
442714,
},
["Rempart de lames"] = {
442715,
},
["File d’attente pour Trouver l’ingrédient secret"] = {
442716,
},
["File d’attente pour L’heure des nouilles"] = {
442717,
},
["Fureur des Aldrachi"] = {
442718,
444806,
},
["Équilibre rétabli"] = {
442719,
},
["Naissance de ver vorace"] = {
442721,
442722,
},
["Explosion de fournaise"] = {
442725,
469815,
},
["Naissance de parasites de sang"] = {
442727,
442732,
442733,
442734,
442737,
463634,
},
["Parasites de sang"] = {
442728,
},
["[DNT] Cosmetic Dust Visual Attack No Target"] = {
442729,
},
["Esprit incorruptible"] = {
442736,
442788,
},
["Lycodrac avec panier à œufs"] = {
442741,
},
["Entraînement du temple"] = {
442743,
},
["En-cas énergétique !"] = {
442746,
442751,
},
["Ensemble : savoir d’éducateur rouge cardinal"] = {
442753,
},
["Ensemble : savoir d’éducateur lilas"] = {
442754,
},
["Ensemble : savoir d’éducateur feuillu"] = {
442755,
},
["Ensemble : savoir d’éducateur cobalt"] = {
442756,
},
["Ensemble : savoir d’éducateur de minuit"] = {
442757,
},
["Ensemble : tenue du quotidien sable"] = {
442758,
},
["Ensemble : tenue du quotidien bordeaux"] = {
442759,
},
["Ensemble : tenue du quotidien terreuse"] = {
442760,
},
["Ensemble : tenue du quotidien Sienne"] = {
442761,
},
["Ensemble : tenue du quotidien taupe"] = {
442762,
},
["Ensemble : élégance mondaine vermillon"] = {
442763,
},
["Ensemble : élégance mondaine royale"] = {
442764,
},
["Ensemble : élégance mondaine verdoyante"] = {
442765,
},
["Ensemble : élégance mondaine céleste"] = {
442766,
},
["Ensemble : élégance mondaine de la cour"] = {
442767,
},
["Ensemble : bijoux de colporteur passe-partout"] = {
442768,
},
["Ensemble : bijoux de colporteur hermétiques"] = {
442769,
},
["Ensemble : bijoux de colporteur curieux"] = {
442770,
},
["Ensemble : bijoux de colporteur particuliers"] = {
442771,
},
["Ensemble : bijoux de colporteur occultes"] = {
442772,
},
["Ensemble : uniforme de manouvrier kaki"] = {
442773,
},
["Ensemble : uniforme de manouvrier ocre"] = {
442774,
},
["Ensemble : uniforme de manouvrier bordeaux"] = {
442775,
},
["Ensemble : uniforme de manouvrier sable"] = {
442776,
},
["Ensemble : uniforme de manouvrier marine"] = {
442777,
},
["Ensemble : talent d’artisan formé"] = {
442778,
},
["Ensemble : talent d’artisan tissé"] = {
442779,
},
["Ensemble : talent d’artisan moulé"] = {
442780,
},
["Ensemble : talent d’artisan taché"] = {
442781,
},
["Ensemble : talent d’artisan noirci"] = {
442782,
},
["Ensemble : orientation de cartographe safran"] = {
442783,
},
["Ensemble : orientation de cartographe océanique"] = {
442784,
},
["Ensemble : orientation de cartographe écarlate"] = {
442785,
},
["Ensemble : orientation de cartographe profonde"] = {
442786,
},
["Ensemble : orientation de cartographe moussue"] = {
442787,
},
["11.0 Z2 – Ch 3 – Q11 – Boss – 2. Fort"] = {
442791,
},
["Emblème terrestre estimé"] = {
442792,
443238,
},
["Débordement sanguin"] = {
442795,
442799,
442802,
442810,
463067,
463071,
463096,
463295,
463318,
},
["[DNT] Summon Guidebian"] = {
442797,
},
["Quest Accept Timeline [DNT]"] = {
442798,
},
["11.0 Z2 – Ch 3 – Q11 – Boss – 1. Fort"] = {
442805,
},
["Proie blessée"] = {
442806,
442808,
474339,
},
["Offensif : Archonte des tempêtes"] = {
442809,
},
["[DNT] War Golems Awaken [WGA]"] = {
442815,
},
["Vénérable dynastie"] = {
442818,
442850,
},
["Plantation de graine cristalline de Khaz Algar"] = {
442854,
},
["Plantation de graine irradiée de Khaz Algar"] = {
442888,
},
["Plantation de graine fusiospore de Khaz Algar"] = {
442889,
},
["[DNT] Ping Beast Captive"] = {
442899,
},
["Keep Ending Scene Active [DNT]"] = {
442907,
},
["Assaut éclair"] = {
442914,
442917,
},
["[DNT] The Water Flows"] = {
442920,
},
["Téléportation : prieuré de la Flamme sacrée"] = {
442923,
},
["Téléportation : la colonie"] = {
442925,
},
["Téléportation : la Cavepierre"] = {
442926,
},
["Téléportation : cité des Fils"] = {
442927,
},
["Téléportation : Ara-Kara, la cité des Échos"] = {
442929,
},
["Téléportation : faille de Flamme-Noire"] = {
442930,
},
["Téléportation : le Brise-Aube"] = {
442931,
},
["Téléportation : hydromellerie de Brassecendre"] = {
442932,
},
["Lier la clé mythique au donjon Prieuré de la Flamme sacrée"] = {
442933,
},
["Lier la clé mythique au donjon La colonie"] = {
442934,
},
["Lier la clé mythique au donjon La Cavepierre"] = {
442935,
},
["Lier la clé mythique au donjon Cité des Fils"] = {
442936,
},
["11.0 Z2 – Niveau max. – Dénouement – PERSONNEL – Éveil du golem de guerre"] = {
442937,
},
["Lier la clé mythique au donjon Ara-Kara, la cité des Échos"] = {
442938,
},
["Lier la clé mythique au donjon Faille de Flamme-Noire"] = {
442939,
},
["Lier la clé mythique au donjon Le Brise-Aube"] = {
442940,
},
["Lier la clé mythique au donjon Hydromellerie de Brassecendre"] = {
442941,
},
["[DNT] Robot Attack Conversation 04"] = {
442954,
},
["[DNT] Robot Attack Conversation 05"] = {
442955,
},
["[DNT] Robot Attack Conversation 06"] = {
442956,
},
["[DNT] Robot Attack Conversation 07"] = {
442957,
},
["[DNT] Robot Attack Conversation 08"] = {
442958,
},
["[DNT] Giant Robot Health Thresholds"] = {
442959,
},
["Torche de patrouille"] = {
442962,
442963,
},
["[DNT] Ludwin VFX"] = {
442964,
},
["[DNT] Camera flash"] = {
442965,
1217569,
},
["[DNT] Fog 1"] = {
442966,
},
["[DNT] 11.0 Z1 - Max Level - 11 - Lufsela Rename (RPS)"] = {
442967,
},
["Faire de la soupe de nouilles « Les Trésors de la Pandarie »"] = {
442976,
442977,
},
["[DNT] Bronze Channeling"] = {
442979,
},
["Tutelle de la Tisserande"] = {
442981,
},
["Phalange du général"] = {
442982,
442999,
443026,
},
["Jugeote du vizir"] = {
442983,
},
["[DNT] Test Sound Honey Bolt"] = {
442985,
442991,
442993,
},
["Paillis magique"] = {
442988,
443019,
1221179,
1223396,
},
["Paillis imprégné"] = {
442989,
443023,
1221180,
1223395,
},
["Paillis renforcé"] = {
442990,
443024,
1221181,
1223394,
},
["Rappel de souvenirs"] = {
442997,
},
["Jaillissement de mornetoile"] = {
442998,
450675,
},
["Éclair de toile toxique"] = {
443001,
456868,
},
["Faerin Combat Name Override [DNT]"] = {
443008,
},
["Faerin Override Force Reaction (DNT)"] = {
443009,
},
["Passer un moment intemporel tous ensemble"] = {
443013,
443025,
},
["Bogue fongique brûlante"] = {
443018,
},
["Tornade tisse-fer"] = {
443027,
443036,
},
["Canalisation astrale"] = {
443028,
443038,
443039,
448380,
1248989,
1248992,
},
["Emprise de l’Au-delà"] = {
443031,
443042,
443053,
443061,
},
["[DNT] Weaver - Level 1 Unlock"] = {
443033,
},
["(DNT) Kill Credit: Horde Banner Placed"] = {
443035,
},
["[DNT] Weaver Minus 1500"] = {
443045,
},
["Grâce d’Élune"] = {
443046,
},
["Expertise de la surcharge"] = {
443047,
449025,
1223016,
1225600,
},
["Dégagement"] = {
443051,
},
["Heurtoir distordu"] = {
443052,
},
["Heurtoir de prédateur"] = {
443054,
443057,
},
["[DNT] Invisible"] = {
443055,
1266671,
1290623,
1314304,
},
["Sanctuaire de jade"] = {
443059,
448508,
},
["Récupération du bâton"] = {
443062,
},
["Pêcher"] = {
443066,
},
["Botter l’assistant"] = {
443067,
},
["Éruption de pointes"] = {
443068,
443071,
443081,
443089,
443090,
443091,
443092,
451329,
451330,
451331,
},
["Puits de flamme"] = {
443069,
443075,
443080,
},
["Invocation d’assistants"] = {
443077,
443078,
},
["Courage du Tigre blanc"] = {
443087,
443088,
443106,
457917,
460127,
},
["[DNT] End Q03/04 Conversation"] = {
443094,
},
["[DNT] Can Start Q03/04 Conversation"] = {
443095,
},
["Palourde"] = {
443097,
},
["[DNT] Ausgazur - Wax Gossip - START PING"] = {
443098,
},
["Tirer l’œuf doré"] = {
443101,
443103,
443307,
},
["[DNT] Set Thread Count to Expected"] = {
443104,
},
["[DNT] Brewery Cosmetic RP - Feed Bees"] = {
443108,
},
["Mycélium perverti par les radiations"] = {
443109,
},
["Charge de bélier"] = {
443114,
443185,
},
["Ram Charge"] = {
443115,
},
["Charge d’élan"] = {
443116,
443146,
},
["Moose Charge"] = {
443117,
},
["[DNT] Papillote du Voile d’hiver – Butin poussé"] = {
443121,
},
["Gloutonnerie abyssale"] = {
443124,
446067,
455162,
},
["Mandat de la reine folle"] = {
443128,
},
["Accessoire de « défaite »"] = {
443129,
},
["Aucune flammeclé"] = {
443131,
},
["[DNT] See Bonus Objective"] = {
443132,
},
["Tourelle automatique"] = {
443133,
},
["Fusée automatique"] = {
443134,
443135,
},
["[RP]Apparition de boss"] = {
443136,
443257,
443261,
443262,
443266,
},
["Pulsation enveloppante"] = {
443138,
443151,
443156,
443172,
},
["Invocation d’assistants infects"] = {
443139,
443140,
443141,
},
["Invocation de yéti"] = {
443142,
},
["Invocation de mini-bonhomme de neige"] = {
443144,
443145,
},
["Invocation de bébé grinche"] = {
443148,
443149,
},
["[DNT] Remove Threat"] = {
443152,
},
["Débloquer l’assistant infect"] = {
443153,
},
["[DNT] Player Appearance Aura - Force Worgen Form"] = {
443155,
},
["Bobine de soie"] = {
443159,
},
["[DNT] World State Script - Public Event - Skardyn Swarm Kill Increment"] = {
443160,
},
["Débloquer le yéti de boule à neige"] = {
443161,
},
["Débloquer le mini-bonhomme de neige"] = {
443164,
},
["Débloquer le bébé grinche"] = {
443165,
},
["Dissipation de forme"] = {
443166,
},
["Désengagement de fil"] = {
443167,
},
["Sombre festin"] = {
443170,
443171,
443175,
},
["Grant Kill Credit: Fog sample collected - ANY [DNT]"] = {
443173,
},
["[UNUSED] Viscous Darkness"] = {
443174,
},
["Lames profanatrices"] = {
443179,
443181,
443182,
},
["(DNT) Kill Credit: Horde Decorations Placed"] = {
443180,
},
["SMAAAAASH! (Creature) [DNT]"] = {
443186,
},
["Phéromones révélées"] = {
443190,
444905,
},
["Anub'zekt Insect RP [DNT]"] = {
443191,
},
["Pluie cramoisie"] = {
443203,
443305,
459953,
459955,
459956,
459969,
},
["Ajustement de l’équipement"] = {
443219,
},
["Gloire à la flamme !"] = {
443231,
},
["Onguent gélatineux"] = {
443241,
443269,
443310,
},
["Élixir tourbillonnant"] = {
443242,
443268,
443271,
},
["Philtre malodorant"] = {
443243,
443270,
},
["Membrane vulnérable"] = {
443245,
443258,
443298,
443304,
446003,
446016,
},
["Frappes profanes"] = {
443246,
443247,
},
["Prepare and Port"] = {
443249,
443251,
},
["Préparation et téléportation"] = {
443250,
443252,
445903,
454035,
454036,
454038,
454039,
454520,
},
["Vol de la Grue rouge"] = {
443255,
443263,
443272,
443611,
443614,
457459,
},
["[DND] Neutral Firework"] = {
443267,
},
["Prise lâchée"] = {
443277,
443306,
452994,
},
["Invocation de Dandre"] = {
443280,
443281,
},
["[DNT] Ping POI blob bunny"] = {
443283,
1224483,
},
["Flèches d’ombre"] = {
443284,
443285,
443286,
443288,
},
["Cœur du Serpent de jade"] = {
443294,
443421,
443424,
443506,
443616,
456368,
1238904,
},
["Course somnambulesque"] = {
443301,
457026,
},
["Skardyn Jump [DNT]"] = {
443313,
454664,
},
["Danger pour les grimpeurs"] = {
443314,
443477,
},
["[DNT] Timerunning - Set Bind to Hub 1"] = {
443317,
},
["[DNT] Tell Seagulls to Move"] = {
443318,
},
["SMAAAAASH! (Quest Object) [DNT]"] = {
443319,
},
["[DNT] Tell Seagulls to Disembark"] = {
443321,
},
["[DNT] Tell Seagulls to Board"] = {
443322,
},
["SMAAAAASH! (Helpful Spell-Giving Object) [DNT]"] = {
443323,
},
["Munitions d’aéronef"] = {
443326,
},
["Lancer de munitions"] = {
443327,
},
["[DNT] Cancel Sleep"] = {
443332,
},
["Teleport Outside (DNT)"] = {
443335,
},
["Plumet de freux de la tempête chargé"] = {
443337,
448892,
460469,
},
["[DNT]Trash RP Sleep"] = {
443339,
},
["Nuée de Skardyns – Atterrissage de charge bondissante"] = {
443341,
},
["Déguisement d’élémentaire de vent"] = {
443343,
},
["Ombre noire"] = {
443346,
443352,
443362,
},
["Map Icon Debug"] = {
443349,
},
["Placer le collecteur de brume"] = {
443370,
},
["[RP]Trash étourdissement RP"] = {
443372,
},
["Faerin Vertex Alpha 0 [DNT]"] = {
443373,
},
["Apprendre la transmogrification : tabard de seigneur du pillage"] = {
443375,
},
["Apprendre la transmogrification : cache-œil de seigneur du pillage"] = {
443376,
},
["[DNT]Trash RP Cocoon"] = {
443377,
},
["Sceau de concordance algari"] = {
443378,
452310,
452318,
452325,
452457,
452459,
452496,
452498,
},
["[DNT] Fog Collector summon"] = {
443379,
},
["Noyau de Skardyn entropique"] = {
443380,
449259,
449267,
},
["Chope de Brassecendre"] = {
443381,
446648,
446866,
450493,
450502,
450610,
},
["Aiguille tisse-destin"] = {
443384,
},
["Giclée d’obscurité"] = {
443386,
443390,
443391,
443396,
},
["Bourdonneur de miel vorace"] = {
443387,
448903,
448904,
448909,
450038,
456830,
469579,
},
["Siège du pouvoir"] = {
443389,
443408,
443410,
443413,
443417,
443426,
1316427,
1316430,
1316431,
},
["Biéraliseur synergétique"] = {
443393,
449376,
449381,
449490,
},
["Bile septique"] = {
443398,
443402,
443777,
},
["CTR : tour sombre"] = {
443400,
443406,
471096,
},
["Fragment de Skarmorak"] = {
443407,
443409,
449799,
},
["Lanceur d’écroumerang"] = {
443411,
449842,
},
["Symphonie du chante-ferraille"] = {
443414,
450002,
},
["Accrétion du haut-mandataire"] = {
443415,
450921,
450922,
451247,
462035,
},
["Réverbération élémentaire"] = {
443418,
},
["Transport de bobine de toile"] = {
443419,
},
["Ordre ancien"] = {
443423,
},
["Inertie spirituelle"] = {
443425,
},
["Lien de soie"] = {
443430,
443431,
443432,
},
["Pensées perverties"] = {
443433,
443434,
443435,
},
["Frappes énergisantes"] = {
443439,
443440,
},
["Communion terrestre"] = {
443441,
},
["Communication régulière"] = {
443445,
},
["Domination du Maelström"] = {
443447,
},
["Sagesse latente"] = {
443449,
},
["Offrande de l’au-delà"] = {
443451,
},
["Rapidité ancestrale"] = {
443454,
448861,
448866,
},
["Prière de colère purifiée"] = {
443455,
},
["Prière d’orgueil purifié"] = {
443456,
},
["Prière de haine purifiée"] = {
443457,
},
["Surlignage de l’hélico"] = {
443466,
},
["[DNT] Oil well go dark"] = {
443470,
},
["Marquer la quête test"] = {
443474,
},
["[DNT] Korgran CDI change"] = {
443476,
},
["Feindre la mort permanent (flaque de sang + flèches)"] = {
443479,
},
["Suicide en douceur"] = {
443480,
443481,
},
["Prière de violence purifiée"] = {
443483,
},
["[DNT] Summon - South"] = {
443484,
},
["[DNT] Maintain Summons - South"] = {
443485,
},
["Cycle de la mort"] = {
443488,
1290864,
},
["[DNT] Safety Teleport"] = {
443489,
},
["[DNT] Q01 - Accept Cover Spell"] = {
443490,
},
["[DNT] Giant Robot Calls Sundraskeld"] = {
443496,
},
["Lier la clé mythique au donjon Grim Batol"] = {
443501,
},
["[DNT] Beehive Stalker Aura"] = {
443504,
},
["[DNT] Beehive"] = {
443505,
448243,
448254,
},
["Fulguro-flamme 7000"] = {
443512,
443513,
443514,
},
["[DNT] Mount Up on Supercharged Rook - North"] = {
443517,
},
["[DNT] Giant Robot Calls Austraskeld"] = {
443521,
},
["[DNT] Giant Robot Calls Nurdraskeld"] = {
443522,
},
["Sifflet de conducteur de bougie"] = {
443525,
450416,
450458,
450459,
450460,
},
["Cire de Blazikon sculptée"] = {
443527,
},
["Burin du roi-bougie"] = {
443529,
451808,
451856,
462044,
},
["Vestiges de ténèbres"] = {
443530,
451602,
},
["Lumière galvanisante"] = {
443531,
},
["Tome de dévotion à la lumière"] = {
443533,
443535,
450674,
},
["Fragment de lumière détonant"] = {
443536,
450916,
450930,
},
["Pierre de pacte du Vide"] = {
443537,
450962,
},
["Cristal de renforcement d’Anub’ikkaj"] = {
443538,
},
["Glas de Mereldar"] = {
443539,
450551,
450561,
450641,
},
["Essaim d’œufs d’Ara-Kara"] = {
443541,
},
["[DNT] Summon - East"] = {
443542,
},
["[DNT] Maintain Summons - East"] = {
443543,
},
["Module de réfraction des agressions"] = {
443544,
451779,
},
["Glande de l’essaim perpétuel"] = {
443545,
},
["[DNT] Summon - North"] = {
443547,
},
["[DNT] Maintain Summons - North"] = {
443548,
},
["Oraison oppressive"] = {
443552,
451015,
},
["Repoussement de charge d’élan"] = {
443553,
},
["Instruments à doubles crocs"] = {
443556,
450044,
450157,
450204,
},
["Coaglam visqueux"] = {
443557,
},
["Membrane coagulée"] = {
443558,
},
["Concoctoire de Cirral"] = {
443559,
452368,
452371,
},
["Transport de seringue suspecte"] = {
443561,
},
["Transport de ciseaux de couture"] = {
443562,
},
["Libération de rouilleurs"] = {
443563,
},
["Trépas douloureux"] = {
443564,
},
["Rapidité de Chi Ji"] = {
443566,
443569,
},
["Lanterne liée à la pierre"] = {
443570,
453265,
},
["Boussole interne"] = {
443571,
},
["Posture de la grue"] = {
443572,
},
["Posture du buffle"] = {
443574,
455068,
455071,
},
["Posture du tigre"] = {
443575,
},
["Posture du serpent"] = {
443576,
},
["Verser la toxine"] = {
443583,
},
["Souffrance inévitable"] = {
443585,
},
["Unité interne"] = {
443589,
443591,
443592,
},
["Déguisement d’élémentaire d’eau"] = {
443597,
},
["Rage incontrôlable"] = {
443598,
},
["Lancer de breuvage paralysant"] = {
443599,
443600,
443601,
},
["Swimmer Aura [DNT]"] = {
443607,
},
["[DNT] Ping Celle"] = {
443610,
},
["Régurgitation sordide"] = {
443612,
444363,
459801,
463968,
},
["Dornogal Portal Cosmetic [DNT]"] = {
443618,
},
["Déguisement de militaire peu gradé"] = {
443619,
461974,
},
["Déguisement de civil de Dornogal"] = {
443624,
461975,
},
["Savoir de Yu’lon"] = {
443625,
},
["Impact réparateur"] = {
443628,
},
["Impact protégé"] = {
443629,
},
["[DNT] Fog Collector Override Aura"] = {
443633,
},
["Salutation récente"] = {
443642,
},
["Canon titanesque"] = {
443644,
444899,
},
["Canon titanesque : démarrer"] = {
443645,
},
["[DNT] Giant Robot Cosmetic Cannon"] = {
443648,
},
["[DNT] Homing Missile Aura"] = {
443651,
},
["[DNT] Shield"] = {
443652,
1253693,
},
["Messager charmeur"] = {
443660,
},
["Ferveur nérubienne"] = {
443661,
},
["Tristéclat infesté"] = {
443667,
443718,
},
["Victoire ingénieuse"] = {
443669,
443671,
},
["[DNT] Weaver - Level 2 Unlock"] = {
443674,
},
["[DNT] Weaver - Level 3 Unlock"] = {
443675,
},
["[DNT] Weaver - Level 4 Unlock"] = {
443676,
},
["[DNT] General - Level 1 Unlock"] = {
443677,
},
["[DNT] General - Level 2 Unlock"] = {
443679,
},
["[DNT] General - Level 3 Unlock"] = {
443680,
},
["[DNT] General - Level 4 Unlock"] = {
443681,
},
["[DNT] Vizier - Level 1 Unlock"] = {
443682,
},
["[DNT] Vizier - Level 2 Unlock"] = {
443683,
},
["[DNT] Vizier - Level 3 Unlock"] = {
443684,
},
["[DNT] Vizier - Level 4 Unlock"] = {
443686,
},
["Désolation des Dragons : aura du scénario de Sseratus"] = {
443687,
},
["Victoire toxique"] = {
443689,
443711,
},
["Pourpoint en cuir de spéléologie"] = {
443695,
},
["Souliers en cuir de spéléologie"] = {
443696,
},
["Mitaines de spéléologie assurées"] = {
443697,
},
["Chapeau de spéléologie assuré"] = {
443698,
},
["Braies de spéléologie assurées"] = {
443699,
},
["Épaulières de spéléologie assurées"] = {
443700,
},
["Écharpe de spéléologie assurée"] = {
443701,
},
["Bandes en cuir de spéléologie"] = {
443702,
},
["Haubert de pistage en chitine"] = {
443703,
},
["Galoches de pistage en chitine"] = {
443704,
},
["Garde-mains de pistage raffermis"] = {
443705,
},
["Couvre-chef de pistage raffermi"] = {
443706,
},
["Liens de pistage raffermis"] = {
443707,
},
["Garde-épaules de pistage raffermis"] = {
443708,
},
["Ceinturon de pistage raffermi"] = {
443709,
},
["Crispins de pistage en chitine"] = {
443710,
},
["Glamrok Pet Unlock <DNT>"] = {
443712,
},
["Title Unlock <DNT>"] = {
443713,
},
["Pepe Unlock <DNT>"] = {
443714,
},
["Toy Unlock <DNT>"] = {
443715,
},
["Quest Unlock <DNT>"] = {
443716,
},
["Bébé-araignée sinistre"] = {
443720,
443723,
443726,
443728,
443733,
464936,
},
["Pisteur de bêtes de brume"] = {
443721,
},
["Fragment de givre"] = {
443722,
},
["Trésor secret"] = {
443732,
},
["Braise unificatrice"] = {
443735,
447303,
},
["Étincelle de Beledar"] = {
443736,
446224,
446234,
},
["Flamme rituelle"] = {
443737,
1218411,
1218431,
},
["11.0 Porter une caisse – Arathi"] = {
443738,
},
["Sorcellerie fragmentée"] = {
443739,
},
["Protection de Sseratus"] = {
443741,
443746,
},
["[DNT] Play Fight"] = {
443744,
},
["Ping Stormguard Death [DNT]"] = {
443756,
},
["On Quest Accept - Urtago to Outpost"] = {
443757,
},
["Afflux surrénal"] = {
443762,
446108,
455571,
},
["Étreinte de la cendrabeille"] = {
443764,
451698,
451699,
451980,
451983,
},
["[DNT] Scorpion Boss Summon"] = {
443765,
},
["Glow Visual [DNT]"] = {
443767,
},
["Déguisement de civil de Gundargaz"] = {
443769,
461972,
},
["Tissevent"] = {
443770,
443771,
443787,
},
["Fureur des freux de la tempête"] = {
443773,
449440,
449441,
},
["Tempête fragmentée"] = {
443783,
1247908,
},
["Collecte de bénédiction"] = {
443791,
},
["Inachevé"] = {
443792,
},
["Dysfonctionnement de la console"] = {
443799,
443800,
443802,
},
["[DNT] Summon Niffen"] = {
443805,
},
["Décharge mémorielle"] = {
443810,
443811,
445955,
445957,
},
["Alimentation de Freya"] = {
443814,
460657,
},
["[DNT] 11.0 Z1 - Ultra Rare Robot Attack - On Quest (RPS)"] = {
443815,
},
["[DNT] Cosmetic - Sleeping Giants"] = {
443817,
443821,
},
["[DNT] Giant Robot Fight Aura Removals"] = {
443818,
470512,
},
["[DNT] ARTC - ALW"] = {
443820,
},
["[DNT] Kill Credit Sheep"] = {
443822,
},
["Ténèbres engloutissantes"] = {
443831,
443833,
443842,
445980,
451409,
451411,
451412,
},
["Communion aphotique"] = {
443832,
445138,
449986,
450020,
450051,
450054,
450072,
450073,
450166,
450174,
461078,
461218,
},
["Tempêtes flamboyantes"] = {
443835,
},
["Afflux de désolation"] = {
443839,
443840,
443841,
},
["Reuse [DNT] - DJT"] = {
443843,
},
["Dispersion du purificateur d’air"] = {
443844,
},
["Gleaming [DNT]"] = {
443845,
},
["Vapeurs suffocantes"] = {
443850,
443851,
443852,
},
["Dragonblight - Purge Corpses - Scenario Aura [DNT]"] = {
443859,
},
["Air purifié"] = {
443860,
443862,
1217812,
},
["Porte un granule de feu"] = {
443865,
},
["Lancer de carburant"] = {
443867,
},
["Création d’un totem"] = {
443874,
443875,
1217842,
1217860,
},
["Qu’est-ce que j’ai reçu ?!"] = {
443876,
},
["Totem d’air"] = {
443880,
},
["[DNT] Remove Giant Auras"] = {
443883,
443884,
443885,
},
["Invocation d’un paquet du Fléau"] = {
443886,
},
["Infusion abyssale"] = {
443888,
443891,
443896,
443903,
443905,
443906,
443907,
444011,
444297,
445941,
454037,
454040,
456811,
456812,
456815,
463936,
},
["[DNT] Slow"] = {
443890,
},
["Void Touched"] = {
443893,
443922,
},
["[DNT] Death Board Conversation"] = {
443894,
},
["Portalkeeper Visual [DNT]"] = {
443904,
1218711,
1238025,
},
["[DNT] Cover Spell Nourishment"] = {
443912,
},
["Fragments de métal"] = {
443913,
},
["Conduit abyssal"] = {
443915,
443919,
444306,
444309,
444310,
444356,
444429,
444456,
444460,
444495,
444690,
450850,
454028,
463667,
465007,
471319,
},
["Garrot tisse-fer"] = {
443924,
443926,
},
["[DNT] Disable Player Auto Attack"] = {
443927,
},
["[DNT] Player Idle Anim Replacement"] = {
443928,
},
["Scarabées chercheurs"] = {
443929,
443943,
450364,
450365,
},
["[DNT] Deviate Fish Scenario Marker"] = {
443932,
},
["Délié"] = {
443938,
},
["Spirit Transform [DNT]"] = {
443946,
443989,
444003,
444012,
},
["Spirit Visual [DNT]"] = {
443947,
},
["Bandelettes en plumes de freux"] = {
443949,
},
["Serres Frappe-tonnerre grondantes"] = {
443950,
},
["Gilet usé du front orageux"] = {
443951,
},
["Soul Burst [DNT]"] = {
443955,
},
["Boucle de l’abeille affairée"] = {
443958,
},
["Soies volantes renforcées"] = {
443960,
},
["Haubert de pollen fumant"] = {
443961,
},
["Brigade sainte"] = {
443962,
443963,
443965,
450909,
450964,
},
["Guardians: Baron (DNT)"] = {
443966,
},
["[DNT] Deviate Fish Buff Randomizer"] = {
443967,
444025,
},
["Gardiens"] = {
443968,
443974,
},
["Traqueur de brouillard"] = {
443970,
},
["Toxine glacesang"] = {
443978,
443981,
445974,
},
["Gorgée de miel"] = {
443983,
},
["Enveloppe arcanique"] = {
443985,
},
["Summon: Disc [DNT]"] = {
443987,
},
["Toile diaphane"] = {
443998,
444000,
444029,
444030,
453149,
453152,
},
["[DNT] Talk To Me"] = {
444004,
1215607,
1224470,
1261314,
1265796,
1273012,
1280619,
},
["Champion du cavalier"] = {
444005,
},
["Teleport to Hillside [DNT]"] = {
444006,
},
["Teleport to HIllside (2s Delay) [DNT]"] = {
444007,
},
["Monture blafarde"] = {
444008,
444932,
444936,
445163,
448936,
455044,
},
["Charge mortelle"] = {
444010,
444347,
461461,
},
["[DNT] Normal Phase"] = {
444013,
444014,
},
["Chest Blocker [DNT]"] = {
444015,
},
["Administration de sérum antiparalytique"] = {
444021,
451574,
},
["[DNT] 11.0 Z1 - WQ - Giant Robot Fight - Teleport to Start - South"] = {
444026,
},
["Culture de nuages"] = {
444027,
},
["[DNT] Cloud Farming Credit"] = {
444028,
},
["Flamme malfaisante"] = {
444031,
},
["[DNT] Aggro Puppets"] = {
444032,
},
["Famine de Blanchetête"] = {
444033,
},
["Torche d’Olakin"] = {
444035,
444036,
},
["Soif insatiable"] = {
444037,
},
["Apocalypse totale"] = {
444040,
444244,
},
["Puissance de Mograine"] = {
444047,
444505,
},
["Conquête de Nazgrim"] = {
444052,
},
["Kill Credit: Drills Powered [DNT]"] = {
444053,
},
["[DNT] Shadowy Fog Beast"] = {
444058,
449478,
},
["[DNT] Giant Robot Fight Accessibility Aura Removals"] = {
444060,
},
["Faire vos adieux"] = {
444061,
444062,
},
["Despawn Shadeling [DNT]"] = {
444064,
},
["[DNT]Fireworks Celebration"] = {
444065,
},
["Contrat de faucheuse du Vide"] = {
444067,
448621,
448643,
},
["Protège-bras de ténèbres croissantes"] = {
444068,
},
["Fureur cavalière"] = {
444069,
},
["Fermoir d’afflux surrénal"] = {
444070,
},
["Godillots de la Flamme unificatrice"] = {
444071,
},
["Poignes de porte-torche sanctifiées"] = {
444073,
},
["Secours cavalier"] = {
444074,
},
["Peau à carapace"] = {
444075,
},
["Peau fontecristal"] = {
444076,
},
["Peau frémissante"] = {
444077,
},
["Peau sporée"] = {
444078,
},
["Peau tellurique"] = {
444079,
},
["[DNT] King Mosh Scenario Marker"] = {
444080,
},
["Pacte de l’apocalypse"] = {
444083,
444726,
453773,
},
["[DNT] 11.0 Z1 - WQ - Giant Robot Fight - Teleport to Start - East"] = {
444084,
},
["Bande d’armure en chitine"] = {
444086,
},
["Barde d’arme tempétueuse"] = {
444087,
},
["Dragonblight - Rescue Tadpoles - Scenario Aura [DNT]"] = {
444092,
},
["[DNT] 11.0 Z1 - WQ - Giant Robot Fight - Teleport to Start - North"] = {
444093,
},
["Grêle caustique"] = {
444094,
456762,
456841,
456853,
},
["Cage de têtard aileron-d’hiver ouverte – Incant PJ"] = {
444096,
},
["Fureur gelée de Trollemort"] = {
444097,
444834,
},
["Menace antrelige"] = {
444099,
},
["Prise de contrôle fongique"] = {
444100,
},
["Renfort d’armure lié à la tempête"] = {
444102,
},
["Renfort d’armure de défense"] = {
444103,
},
["Renfort d’armure à double couche"] = {
444104,
},
["Chapeau d’apothicaire"] = {
444105,
},
["Chapeau d’alchimiste nérubien"] = {
444106,
},
["Tablier d’acierfèvre"] = {
444107,
},
["Tablier de maître-forge terrestre"] = {
444108,
},
["Gants de rapiéçage"] = {
444110,
},
["Gantelets de ferrailleur chargés"] = {
444111,
},
["Panier de jardinage"] = {
444112,
},
["Sac d’herboristerie lié à la pierre"] = {
444113,
},
["Tablier de taille-gemmes"] = {
444114,
},
["Tablier de joaillerie terrestre"] = {
444115,
},
["Tablier de corroyeur"] = {
444116,
},
["Blouse arathie de travail du cuir"] = {
444117,
},
["Sac de cherchepeau"] = {
444118,
447888,
456864,
},
["Sac de pistage des profondeurs"] = {
444119,
},
["Chapeau de cherchepeau"] = {
444120,
},
["Chapeau de pistage des profondeurs"] = {
444121,
},
["Tambours tonitruants"] = {
444122,
444257,
},
["[DNT] Summon Guardian: Noli Marlen"] = {
444125,
444126,
},
["Esprit infatigable"] = {
444128,
444136,
444137,
455126,
},
["[DNT] Fog Tracer Override Aura"] = {
444129,
},
["Water Heal [DNT]"] = {
444130,
444133,
},
["Lame de distorsion de la faucheuse du Vide"] = {
444135,
},
["[DNT] King Gordok Scenario Marker"] = {
444138,
},
["Temps des courses : Derby de Dornogal"] = {
444141,
},
["Temps des courses : Survol du guet de la Tempête"] = {
444142,
},
["Temps des courses : Canal de dérivation"] = {
444143,
},
["Temps des courses : Élan de la lande"] = {
444144,
},
["Détonation incontrôlée"] = {
444145,
444173,
444175,
},
["Temps des courses : Piste du Tête-tonnerre"] = {
444146,
},
["Temps des courses : Virages de Mineroc"] = {
444147,
},
["Temps des courses : Virages des Ouvrages terrestres"] = {
444148,
},
["Temps des courses : Cours des abîmes Retentissants"] = {
444149,
},
["Temps des courses : Course cliquetante"] = {
444150,
},
["Temps des courses : Croisière de la Cataracte"] = {
444151,
},
["Temps des courses : Approche de Taelloch"] = {
444152,
},
["Tempête de chancre"] = {
444153,
444160,
444172,
444174,
444177,
444180,
},
["Temps des courses : Parcours de la halte de l’Aubaine"] = {
444154,
},
["Temps des courses : Détour de Dunelle"] = {
444155,
},
["Temps des courses : Traversée de Tenir"] = {
444156,
},
["Temps des courses : Descente de la redoute de la Lumière"] = {
444157,
},
["Temps des courses : Slalom de Roche-Tranquille"] = {
444158,
},
["Temps des courses : Méandre de Mereldar"] = {
444159,
},
["Temps des courses : Virée de Velhan"] = {
444161,
},
["Temps des courses : Approche de la cité des Fils"] = {
444162,
},
["Temps des courses : Descente des profondeurs Démentielles"] = {
444163,
},
["Temps des courses : Trot de la Tisserande"] = {
444164,
},
["Instruments de cruauté de Ky’veza"] = {
444166,
},
["Temps des courses : Ruée de Rak-Ahat"] = {
444167,
},
["Temps des courses : Folie de la Fosse"] = {
444168,
},
["Temps des courses : Cavalcade de bastion du Siège"] = {
444169,
},
["Apparition de lucane vorace"] = {
444170,
444179,
},
["Flamme voyageuse"] = {
444176,
},
["Mouture de Khaz Algar"] = {
444181,
},
["Traité algari d’herboristerie"] = {
444182,
},
["Traité algari de minage"] = {
444183,
},
["Traité algari de forge"] = {
444184,
},
["Traité algari de travail du cuir"] = {
444185,
},
["Traité algari de couture"] = {
444186,
},
["Traité algari d’alchimie"] = {
444187,
},
["Traité algari d’enchantement"] = {
444188,
},
["Traité algari de joaillerie"] = {
444189,
},
["Vert-bois codifié"] = {
444190,
},
["Formule infinie"] = {
444191,
},
["Cachet de Sombrelune : Sublimation"] = {
444192,
},
["Cachet de Sombrelune : Brillance"] = {
444193,
},
["Cachet de Sombrelune : Symbiose"] = {
444194,
},
["Cachet de Sombrelune : Vivacité"] = {
444195,
},
["Torche de l’inquisitrice"] = {
444196,
},
["Torche de vagabondage"] = {
444197,
},
["Béquille prudente de vagabondage"] = {
444198,
},
["Férule de vagabondage"] = {
444199,
},
["Béquille de l’inquisitrice"] = {
444200,
},
["Bâton de l’inquisitrice"] = {
444201,
},
["Rune de Vantus : palais des Nérub’ar"] = {
444203,
457609,
458642,
458667,
458668,
458674,
458694,
},
["Plume de scribe légère"] = {
444204,
},
["Plume des beaux discours"] = {
444205,
},
["Spatule d’alchimiste pressé"] = {
444206,
},
["Spatule d’alchimiste patient"] = {
444207,
},
["Rouleau à pâtisserie brûlé"] = {
444208,
},
["Rouleau à pâtisserie gravé"] = {
444209,
},
["Missive algarie de l’aurore"] = {
444210,
},
["Missive algarie de la poussée de fièvre"] = {
444211,
},
["Missive algarie des Éclats-de-feu"] = {
444212,
},
["Missive algarie de l’harmonie"] = {
444213,
},
["Missive algarie des Incomparables"] = {
444214,
},
["Missive algarie de la prestelame"] = {
444215,
},
["Contrat : Assemblée des profondeurs"] = {
444217,
454934,
454935,
454936,
},
["Contrat : Arathis de Sainte-Chute"] = {
444218,
454937,
454938,
454939,
},
["Contrat : les Fils tranchés"] = {
444219,
454940,
454941,
454942,
},
["Contrat : conseil de Dornogal"] = {
444220,
454931,
454932,
454933,
},
["Encre d’ombre"] = {
444221,
},
["Encre chauffée au soleil"] = {
444222,
},
["Traité algari d’ingénierie"] = {
444223,
},
["Transcription : Sublimation"] = {
444224,
},
["Transcription : Vivacité"] = {
444225,
},
["Transcription : Symbiose"] = {
444226,
},
["Transcription : Brillance"] = {
444227,
},
["Missive algarie d’inventivité"] = {
444229,
},
["Missive algarie d’ingéniosité"] = {
444230,
},
["Missive algarie de fabrication multiple"] = {
444231,
},
["Missive algarie de vitesse d’artisanat"] = {
444232,
},
["Missive algarie de finesse"] = {
444233,
},
["Missive algarie de perception"] = {
444234,
},
["Missive algarie d’adresse"] = {
444235,
},
["Traité algari de dépeçage"] = {
444236,
},
["[DNT] Gahz'rilla Scenario Marker"] = {
444237,
},
["Ingredient A Visuals"] = {
444239,
1246523,
},
["Ingredient B Visuals"] = {
444240,
1246525,
},
["Ingredient C Visuals"] = {
444241,
1246526,
},
["Orbes fragmentés"] = {
444256,
},
["Chélicère du béhémoth fétide"] = {
444258,
},
["[DNT] Spider Eyes Scenario Marker"] = {
444262,
},
["Venin digestif"] = {
444264,
},
["Boussole de la famille Barbe-de-Bronze"] = {
444265,
444266,
444312,
},
["[DNT] Desk Jump"] = {
444267,
444268,
},
["La voix d’Azeroth"] = {
444270,
},
["Coagulation rampante"] = {
444271,
444282,
},
["Ping: First fog trace hit [DNT]"] = {
444272,
},
["Arme à feu de falotier"] = {
444274,
444277,
},
["Seringue macabre"] = {
444276,
452839,
},
["[DNT] Spider Eyes Credit Normal"] = {
444279,
444300,
},
["Kobold Carry Scrap [DNT]"] = {
444281,
},
["Téléportation de robot"] = {
444283,
463322,
},
["Archivage des souvenirs"] = {
444287,
},
["Fléchette de toile"] = {
444288,
},
["Autorité du seigneur de l’essaim"] = {
444292,
},
["Ficelles du maître des marionnettes"] = {
444294,
452778,
},
["PushActionset Spawn Kobold Scrounger [DNT]"] = {
444295,
},
["Offers Sargerite [DNT]"] = {
444299,
},
["Descendre du fil"] = {
444305,
},
["Fiole givrée"] = {
444308,
},
["Fiole de phéromones"] = {
444311,
},
["[DNT] Cancel Beckon Conversation + Despawn Clones + Send Event"] = {
444315,
},
["Démotivation"] = {
444317,
},
["[DNT] Rummaging"] = {
444320,
},
["[DNT] Become Active"] = {
444321,
},
["Cendres vitales"] = {
444322,
444323,
},
["Cœur de tempête"] = {
444324,
444325,
444326,
444411,
},
["Venin nérubien"] = {
444330,
444331,
},
["[DNT] Cloud Farming Time"] = {
444334,
},
["[DNT] Check for Mount"] = {
444335,
},
["Médaillon de compétition algari"] = {
444336,
},
["Insigne d’empressement de compétition algari"] = {
444337,
},
["Emblème de compétition algari"] = {
444338,
},
["[DNT] Spawn Shadeling Event"] = {
444339,
},
["[DNT] Summon Shadeling Periodic Aura"] = {
444340,
},
["[DNT] Spider Eyes Credit Large"] = {
444342,
444343,
},
["[DNT] Spider Eyes Credit Small"] = {
444344,
444345,
},
["Détonation des cristaux de carburant"] = {
444348,
},
["Déclenchement à la mort"] = {
444350,
},
["Need Sparks of War [DNT]"] = {
444352,
1305834,
},
["Étincelle de guerre"] = {
444353,
1305835,
},
["(DNT) Zen Pilgrimage"] = {
444357,
},
["Lumière du prophète"] = {
444358,
444361,
},
["[DNT] Unkillable"] = {
444359,
},
["Force des Krokuls"] = {
444360,
444362,
},
["[DNT] Apply Volatile Fuel Periodic"] = {
444365,
},
["(DNT) Ride Earthen Power Suit"] = {
444367,
444371,
},
["[DNT] Volatile Fuel Dummy"] = {
444369,
},
["Sombre veille"] = {
444374,
},
["[DNT] Cosmetic - Black Cloud, Desaturate, Vertex (HCR)"] = {
444375,
449814,
},
["Hématémèse"] = {
444376,
1269127,
},
["[DNT] Alleria Defend Dive"] = {
444384,
},
["Fureur de mandataire"] = {
444408,
444438,
444442,
444446,
444451,
444452,
},
["Grant Kill Credit: Photo taken [DNT]"] = {
444412,
},
["Décharge pestilentielle"] = {
444414,
},
["Charge féroce"] = {
444415,
444421,
444422,
1214529,
1214530,
},
["Open Lock, Trigger Rummaging [DNT]"] = {
444417,
},
["Citoyen à l’honneur"] = {
444428,
},
["DNT Flag tracker"] = {
444437,
457755,
457812,
457823,
457824,
457825,
457826,
1279795,
1280735,
1280744,
1285663,
},
["[DNT] Event"] = {
444440,
1223233,
1223237,
1230107,
1244598,
1246373,
1300075,
},
["[DNT] Say"] = {
444441,
463524,
1266963,
},
["[DNT] Pause Idle Animation"] = {
444443,
},
["(DNT) Cancel Summons"] = {
444450,
1224103,
1231359,
1232476,
},
["Dragonblight - Champion's Call - Scenario Aura [DNT]"] = {
444459,
},
["Wave Spawn Blocker [DNT]"] = {
444472,
},
["Hurlement hystérique"] = {
444473,
},
["[DNT] Fog teleport"] = {
444475,
},
["Volée de sombrefeu"] = {
444479,
},
["Instincts maîtrisés"] = {
444483,
444487,
444720,
454214,
463192,
},
["[DNT] Quilboar Scenario Marker"] = {
444485,
},
["Bourrasque de tempête"] = {
444486,
},
["Organe corrosif de terreur-du-ciel"] = {
444488,
},
["Marque d’acide"] = {
444489,
1284494,
1284499,
1284500,
},
["Hydrobulle"] = {
444490,
},
["Aspire bourdon à miel"] = {
444491,
444657,
444729,
444730,
444745,
444753,
},
["Gloutonnerie écumante"] = {
444492,
445422,
445491,
445506,
445511,
445531,
445535,
445539,
445561,
445574,
445585,
445632,
445719,
445724,
445763,
445777,
445778,
445790,
445797,
445818,
445820,
445946,
445947,
445948,
445950,
445952,
454014,
458056,
460043,
462020,
},
["Intégration de PNJ au groupe de joueurs"] = {
444493,
},
["Invoquer la terreur"] = {
444497,
444712,
},
["Lynx arathi"] = {
444498,
444499,
},
["Lire l’invitation du vizir"] = {
444500,
444501,
},
["Effondrement de conduit"] = {
444502,
},
["Turbocompresseur feu de la forge"] = {
444503,
},
["Éjections de conduit"] = {
444504,
444506,
444507,
444510,
},
["Distribution de phéromones"] = {
444514,
},
["Stay a While [DNT]"] = {
444516,
1235106,
1240473,
1252763,
},
["Delayed Update Zone Auras and Phase Shift and Start Convo"] = {
444560,
444562,
444564,
},
["Transport de torche arathie"] = {
444572,
444630,
},
["Aviver la flamme"] = {
444609,
444610,
444611,
444612,
460838,
460871,
460872,
},
["Chaleur de la Flamme éternelle"] = {
444614,
},
["[DNT] Science Magic"] = {
444615,
},
["Lumière purificatrice renforcée"] = {
444617,
444618,
444619,
},
["Canon titanesque : missile"] = {
444620,
},
["Gardien du salut"] = {
444621,
444622,
444628,
444693,
445055,
},
["Symbiosis: Dummy Spell"] = {
444623,
},
["Vivacity: Dummy Spell"] = {
444627,
},
["Evolution: Dummy Spell"] = {
444629,
},
["Shine: Dummy Spell"] = {
444632,
},
["Aura - PushActionset Spawn Kobold Scrounger [DNT]"] = {
444635,
},
["Trait de plasma titanesque"] = {
444638,
},
["Trigger aggro {DNT}"] = {
444639,
},
["Flèches infinies"] = {
444640,
444641,
444645,
444648,
444684,
},
["[DNT] Flame Emergence"] = {
444642,
},
["Herbe à lynx"] = {
444650,
},
["Discard Junk [DNT]"] = {
444660,
},
["Éclats fluctuants"] = {
444675,
},
["Vitesse enivrante"] = {
444685,
1217500,
},
["[DNT] Cave Escaped Credit"] = {
444689,
},
["Combinaison des offrandes"] = {
444691,
},
["Blessure sauvage"] = {
444697,
444702,
444704,
458067,
},
["[DNT] Summon Rare"] = {
444699,
},
["Invocation de la mort"] = {
444700,
},
["Invocation d’un orbe des Titans"] = {
444708,
444811,
},
["Décharge d’orbe"] = {
444709,
444710,
444714,
},
["Porte du miel-feu"] = {
444711,
},
["Déplacement de Dorn"] = {
444718,
},
["Tractage de Dorn"] = {
444721,
444725,
},
["[DNT] Cave Escort ongoing"] = {
444723,
444724,
},
["Courroux du templier"] = {
444728,
},
["Objective Completed [DNT]"] = {
444742,
444744,
444748,
444750,
},
["Perte d’amour"] = {
444746,
},
["[PH] Summoning Eligibility"] = {
444749,
},
["Lancer glissant"] = {
444752,
444754,
},
["Cire bouillonnante"] = {
444755,
448000,
448001,
},
["Regardez à nouveau"] = {
444756,
},
["Conquête apocalyptique"] = {
444763,
},
["Appétit meurtrier"] = {
444770,
445630,
},
["Impitoyable"] = {
444771,
},
["Lames accablantes"] = {
444772,
},
["Séquence féroce"] = {
444773,
458689,
},
["Récolte de la tempête"] = {
444775,
446005,
},
["Agilité vicieuse"] = {
444777,
},
["Cyclone accablant"] = {
444778,
},
["Malveillance d’assassin"] = {
444779,
},
["Idle .5 sec - Explode [DNT]"] = {
444782,
1257686,
},
["Image fantasmatique"] = {
444784,
},
["Perche sanglante"] = {
444785,
},
["Esturgeon cristallin"] = {
444786,
},
["Rhodeus bismuth"] = {
444787,
},
["Vairon grignoteur"] = {
444788,
},
["Mirétoile murmurant"] = {
444789,
456158,
},
["Truite à branchies dorées"] = {
444790,
},
["Poisson arc-en-ciel spéculaire"] = {
444791,
},
["Mulet perlé traînard"] = {
444792,
},
["Brochet de Dorn"] = {
444793,
},
["Cherchepêche rugissant"] = {
444794,
},
["Poisson-marteau d’Arathor"] = {
444795,
456584,
456585,
},
["Pseudochromide"] = {
444796,
},
["Requin-misère kaheti"] = {
444797,
},
["Poisson-coque pâle"] = {
444798,
},
["Roussette sanguine"] = {
444799,
},
["Hémitriptère hérissé"] = {
444800,
},
["Poisson-appât de la reine"] = {
444801,
},
["Poisson-goule maudit"] = {
444802,
},
["Cœlacanthe éveillé"] = {
444803,
},
["[DNT] Cancel All Convos + Update Phase + Zone Auras"] = {
444818,
},
["Arathi Carry Crate (DEPRECATED)"] = {
444819,
},
["Piège de forestier-sombre"] = {
444820,
444824,
},
["[DNT] Power Crystals Scenario Marker"] = {
444821,
},
["Canette d’encouragement terrestre"] = {
444822,
},
["Enregistrement du souvenir"] = {
444823,
445897,
445898,
449632,
},
["Barrière réactive"] = {
444827,
},
["Convocation de la reine"] = {
444829,
444833,
444907,
444908,
444910,
444911,
444940,
444965,
445037,
445045,
445047,
445049,
445050,
455288,
},
["Invocation d’un gardien perdu"] = {
444830,
},
["Invocation de messager oublié"] = {
444835,
},
["[DNT] Abandon Lamplighter's Duty"] = {
444837,
444838,
465149,
},
["[DNT] Abandon 2A or 2B"] = {
444839,
},
["Canalisation des flammes"] = {
444843,
},
["Capacité pulmonaire amplifiée"] = {
444845,
},
["Demon Visual [DNT]"] = {
444847,
},
["Flame Visual [DNT]"] = {
444848,
},
["[DNT] Lightning Bolt - Target Lock - Cone - A1"] = {
444897,
},
["[DNT] Lightning Bolt - Target Lock - Aura"] = {
444898,
},
["[DNT] Flak Bunny Aura"] = {
444900,
},
["<DNT> Cover"] = {
444902,
445519,
1300062,
1300499,
1311618,
1311622,
1311624,
1311626,
},
["Bénédiction de la flamme"] = {
444912,
444914,
},
["Redundant Update Zone Auras, Phase Shift, and Interactions"] = {
444913,
},
["Puissance du pylône"] = {
444924,
},
["Manœuvre d’esquive"] = {
444926,
444929,
},
["Dragonblight - Jaraxxus - Scenario Aura [DNT]"] = {
444930,
},
["Assaut irréfrénable"] = {
444931,
},
["Déguisement d’insecte parfait"] = {
444933,
},
["[DNT] Isle of Dorn - Sound Squisher - Zone Tone -12db"] = {
444934,
},
["Planter de drapeau"] = {
444937,
},
["Flasques spécialisées"] = {
444939,
},
["Charge de cristal"] = {
444941,
444943,
},
["[DNT] Bug Disguise - Flappy"] = {
444942,
},
["Déchirure de serre"] = {
444944,
470383,
1216056,
1295274,
},
["Restauration de cristal"] = {
444945,
},
["[DNT] Bug Disguise - Sturdy"] = {
444948,
},
["Force de cristal"] = {
444949,
},
["Flèche de cristal"] = {
444950,
},
["Rendement de cristal"] = {
444952,
},
["Précipice de la folie"] = {
444954,
444977,
444982,
444983,
1287686,
1290736,
},
["Toile de la maîtresse de l’espionnage"] = {
444958,
444959,
},
["Courroux de l’archimage"] = {
444968,
},
["Épicurisme"] = {
444970,
},
["Maîtrise sans faille"] = {
444974,
444976,
444981,
},
["Frappe préventive"] = {
444979,
444997,
},
["[DNT] Pheromone Cloud"] = {
444984,
444989,
444990,
},
["Écrasement venimeux"] = {
444985,
1278987,
1295940,
},
["Enseignements de givre-sort"] = {
444986,
458411,
460568,
471742,
},
["[DNT] Web Rim Ring"] = {
444993,
},
["Priory Chest Spawn Ping [DNT]"] = {
444994,
},
["Totem déferlant"] = {
444995,
455593,
455630,
456356,
456359,
458600,
1221347,
1221348,
},
["Exosquelette toxique"] = {
444998,
445015,
},
["<DNT> In Aegwynn's Chamber"] = {
444999,
},
["Être putride"] = {
445001,
445005,
},
["Victoire sur les sombres profondeurs"] = {
445002,
445003,
},
["<DNT> Start Conversation"] = {
445004,
445520,
445873,
471840,
1226931,
},
["PvP War Mode Event Chest [DNT]"] = {
445007,
},
["[DNT] Run Script"] = {
445012,
463430,
},
["Heurtoir spectral"] = {
445016,
},
["Matraque remémorée"] = {
445018,
445057,
445058,
},
["Consomption vorace"] = {
445019,
445132,
},
["Victoire fongique"] = {
445020,
445139,
445156,
},
["[DND]Kill Credit"] = {
445022,
},
["Éléments tourbillonnants"] = {
445024,
453399,
453400,
453403,
453404,
},
["Rebond totémique"] = {
445025,
458269,
458270,
},
["Totems surdimensionnés"] = {
445026,
458016,
},
["Rappel rapide"] = {
445027,
457676,
457678,
457679,
457680,
},
["Maîtrise des imprégnations"] = {
445028,
},
["Noyau d’amplification"] = {
445029,
456369,
},
["Barrière de vent"] = {
445031,
457387,
457390,
},
["Condensateur à pulsation"] = {
445032,
},
["Imprégnations d’assistance"] = {
445033,
},
["Totems vivants"] = {
445034,
458101,
458221,
461242,
467306,
},
["Flux divisé"] = {
445035,
},
["Coordination totémique"] = {
445036,
},
["Lean Anim [DNT]"] = {
445044,
},
["Essence d’acolyte"] = {
445051,
445079,
445129,
445152,
445161,
445162,
445164,
445177,
445208,
451848,
},
["[DNT] Lazy Peons Scenario Marker"] = {
445056,
},
["Invocation d’enfant mystérieux"] = {
445059,
445061,
},
["Retrait de ferraille"] = {
445060,
},
["[DNT] Waxy Goo Aura"] = {
445062,
},
["Fighter Ping [DNT]"] = {
445063,
450775,
450970,
450996,
451013,
},
["Désolation des Dragons : aura du scénario de Thorim"] = {
445064,
},
["Invocation d’un chien de chasse"] = {
445065,
},
["Œuf mercurien d’Ovi’nax"] = {
445066,
},
["Canalisation de toile"] = {
445067,
},
["Wax-coated [DNT]"] = {
445072,
},
["Forme de la flamme"] = {
445074,
445075,
445134,
},
["Filet à la broche"] = {
445082,
},
["Ragoût simple"] = {
445083,
},
["Filet sans assaisonnement"] = {
445084,
},
["Champifleur rôti"] = {
445085,
},
["Champifleur frit à la poêle"] = {
445086,
},
["Chili de Sainte-Chute"] = {
445087,
},
["Kébab de la galerie Primaire"] = {
445088,
},
["Filet saisi"] = {
445089,
},
["Viande et patates"] = {
445090,
},
["Travers collants"] = {
445091,
},
["Boulettes aigres-douces"] = {
445092,
},
["Tendre viande séchée au crépuscule"] = {
445093,
},
["Amuse-bouches piquants"] = {
445094,
},
["Bâtonnets de poisson épicés"] = {
445095,
},
["Filet confit au gingembre"] = {
445096,
},
["Mataf"] = {
445097,
},
["Hachis nagegouffre"] = {
445098,
},
["Soupe sucrée épicée"] = {
445099,
},
["Le spécial sushi"] = {
445100,
457302,
},
["Poisson-frites"] = {
445101,
457301,
},
["Fruits de mer au sel"] = {
445102,
},
["Filets marinés"] = {
445103,
},
["Rôti au miel crépitant"] = {
445104,
},
["Risotto au champifleur"] = {
445105,
},
["Poivrons des grottes farcis"] = {
445106,
},
["Délice du pêcheur"] = {
445107,
},
["Manne de Beledar"] = {
445108,
},
["Adieux de l’impératrice"] = {
445109,
},
["Planche de bouffon"] = {
445110,
},
["Provisions d’étrangers"] = {
445111,
},
["Festin du Jour divin"] = {
445112,
457283,
},
["Festin de la Mascarade de minuit"] = {
445113,
457285,
},
["Ragoût à tout"] = {
445115,
455960,
},
["Thé vivifiant"] = {
445116,
},
["Champifleur émincé"] = {
445117,
},
["Pièce de viande"] = {
445118,
},
["Bouillon de viande épicé"] = {
445119,
},
["Lance du magma"] = {
445122,
},
["Crac enflammé"] = {
445125,
},
["Filet frais"] = {
445127,
},
["Exosquelette ardent"] = {
445130,
445133,
},
["[DNT] 11.0 Z1 - Giant Robot - Homing Missile - 1 (RPS)"] = {
445137,
},
["(DNT) Rubble Explosion"] = {
445140,
},
["Kill Credit: Sturdy Disguise Chosen [DNT]"] = {
445141,
},
["Kill Credit: Spiky Disguise Chosen [DNT]"] = {
445142,
},
["Kill Credit: Flappy Disguise Chosen [DNT]"] = {
445143,
},
["[DNT] Clear Disguise Tracking Quests"] = {
445144,
},
["Charge explosive arathie"] = {
445145,
445165,
446015,
},
["Projection de phéromones"] = {
445146,
},
["[DNT] EAB Spot"] = {
445147,
},
["[DNT] Crawling Brawl"] = {
445150,
445224,
445225,
},
["[DNT] Credit Timer"] = {
445157,
448407,
459333,
463966,
1248189,
1264963,
},
["[DNT]4.0 Dungeon - Grim Batol - General Umbriss Cosmetic Visual - ML"] = {
445160,
},
["[DNT] 11.0 Z1 - Giant Robot - Homing Missile FX"] = {
445166,
},
["[DNT] Cute Animals Scenario Marker"] = {
445167,
},
["Victoire brûle-bougie"] = {
445169,
445179,
},
["[DNT] Kill Credit: Speak to Nebb"] = {
445172,
},
["Horreur manifestée"] = {
445174,
445197,
},
["[DNT] Bug Disguise Area Aura"] = {
445175,
},
["Virée astrale"] = {
445176,
},
["Baston rampante"] = {
445180,
454488,
454489,
},
["Apparition de feu"] = {
445186,
},
["Salve brûlemèche"] = {
445191,
445195,
},
["Destrier de la mort d’Achérus"] = {
445194,
},
["[DNT] Maintain Scrit Summon"] = {
445196,
},
["Arsenal infini de Sikran"] = {
445203,
447970,
},
["Dard en fusion"] = {
445205,
445213,
},
["Cible d’une attaque !"] = {
445215,
},
["Piqûre brûlante"] = {
445217,
445218,
},
["(DNT) Kill Credit: Rubble Destroyed"] = {
445219,
},
["[DNT]Boss spawn Fire ball"] = {
445221,
445226,
},
["(DNT) Throwing Coal"] = {
445228,
},
["[DNT] Teleport VFX"] = {
445229,
448016,
},
["Chest Spawn Ping [DNT]"] = {
445231,
445232,
445233,
},
["[DNT] Summon Brawl"] = {
445234,
445241,
445243,
},
["Piqûre statique"] = {
445236,
},
["Assaut réverbérant"] = {
445237,
445238,
445239,
445242,
445244,
445250,
},
["Pelletage de charbon"] = {
445240,
},
["Barrage de gangrenoix"] = {
445245,
445254,
445258,
},
["Bélier de monte"] = {
445246,
},
["Rafale d’eau !"] = {
445248,
},
["Canon à eau extrême B.L."] = {
445249,
},
["Morsure de rupture"] = {
445251,
1270873,
1281713,
},
["Souvenir de l’Âme-monde"] = {
445256,
461913,
461941,
},
["Idole en pointe de flèche en porcelaine"] = {
445259,
445260,
446839,
458441,
458442,
458443,
458445,
458446,
458447,
458448,
458449,
458450,
},
["Voie de la fonderie corrompue"] = {
445269,
},
["Lance de Lumière de Faerin"] = {
445271,
},
["[DNT]Flag Pixy Defeated"] = {
445274,
},
["[DNT] Open Web Barrier"] = {
445277,
},
["Bougie lance-flammes"] = {
445293,
},
["[DNT] Cancel All Conversations"] = {
445294,
464253,
},
["[DNT] Screen Smoke and Fire"] = {
445295,
},
["[DNT] Marker Aura - Dustwallow Marsh"] = {
445300,
},
["Aura de poudrière"] = {
445301,
},
["[DNT] Candle Credit"] = {
445302,
},
["Onde de choc cruelle"] = {
445304,
445305,
},
["Victime du canon à eau extrême !"] = {
445306,
},
["Taillade de pince"] = {
445311,
},
["(DNT) Autopilot Return"] = {
445316,
},
["Fureur de chevaucheur de tempête"] = {
445317,
449095,
449096,
449097,
449099,
},
["Huile de grâce de Beledar"] = {
445318,
451925,
451926,
451927,
451928,
451932,
451933,
},
["Glamour enjoué : Orc"] = {
445319,
1236477,
},
["Hâte radieuse"] = {
445320,
},
["Force d’assermenté"] = {
445321,
},
["Intelligence du conseil"] = {
445322,
449436,
449437,
449438,
},
["Bâtonnet runique en pierre du Néant"] = {
445323,
462040,
},
["Baguette enchantée en bois de lance"] = {
445324,
},
["Chant de ponction cuirassée"] = {
445325,
},
["Glamour enjoué : Troll"] = {
445326,
1236480,
},
["Parure illusoire : cristal"] = {
445327,
463679,
},
["Finesse algarie"] = {
445328,
},
["Glamour enjoué : Vulpérin"] = {
445329,
1236483,
},
["Chant de vitesse cuirassée"] = {
445330,
},
["Autorité de l’air"] = {
445331,
448830,
448831,
448832,
448833,
448834,
},
["Glamour enjoué : Gobelin"] = {
445332,
1236468,
},
["Rayonnement cristallin"] = {
445333,
},
["Chant d’évitement cuirassé"] = {
445334,
},
["Marche de cavalerie"] = {
445335,
449433,
449434,
449435,
},
["Autorité des tempêtes"] = {
445336,
449018,
449019,
449020,
449022,
449023,
449024,
},
["Parure illusoire : ombre"] = {
445337,
463678,
},
["Huile de mana algarie"] = {
445338,
451869,
451873,
451874,
},
["Autorité de puissance radieuse"] = {
445339,
448623,
448710,
448714,
448716,
448730,
448744,
},
["Polyvalence scintillante"] = {
445340,
},
["Autorité des profondeurs"] = {
445341,
449218,
449221,
449222,
449223,
},
["Glamour enjoué : Kul Tirassien"] = {
445342,
1236471,
},
["Glamour enjoué : Draeneï sancteforge"] = {
445343,
1236472,
},
["Murmure d’évitement soyeux"] = {
445344,
},
["Glamour enjoué : Troll zandalari"] = {
445345,
1236485,
},
["Huile de toxines profondes"] = {
445346,
451882,
451901,
451902,
451904,
451905,
451909,
451910,
451911,
451912,
},
["Écu runique enchanté de messagère"] = {
445347,
},
["Murmure de ponction soyeuse"] = {
445348,
},
["Polyvalence radieuse"] = {
445349,
},
["Glamour enjoué : Mort-vivant"] = {
445350,
1236481,
},
["Ténacité d’assermenté"] = {
445351,
449116,
449117,
449118,
449120,
},
["Glamour enjoué : Humain"] = {
445352,
1236470,
},
["Agilité de chevaucheur de tempête"] = {
445353,
},
["Écu doré enchanté de messagère"] = {
445354,
},
["Sceptre des magies radieuses"] = {
445355,
},
["Glamour enjoué : Elfe du Vide"] = {
445356,
1236482,
},
["Glamour enjoué : Mécagnome"] = {
445357,
1236474,
},
["Coups critiques scintillants"] = {
445358,
},
["Maîtrise maudite"] = {
445359,
448331,
448332,
448333,
},
["Parure illusoire : runes"] = {
445360,
463677,
},
["Bâtonnet runique en bismuth"] = {
445361,
},
["Glamour enjoué : Gnome"] = {
445362,
1236467,
},
["Glamour enjoué : Elfe de la nuit"] = {
445363,
1236475,
},
["Adresse algarie"] = {
445364,
},
["Glamour enjoué : Pandaren"] = {
445365,
1236478,
},
["Glamour enjoué : Tauren"] = {
445366,
1236479,
},
["Glamour enjoué : Elfe de sang"] = {
445367,
1236461,
},
["Marche d’éclaireur"] = {
445368,
},
["Attaquer Ctar’nis"] = {
445369,
},
["Glamour enjoué : Orc mag’har"] = {
445370,
1236473,
},
["Poudre miroir"] = {
445371,
},
["Bâtonnet runique en griffefer"] = {
445372,
},
["Murmure de vitesse soyeuse"] = {
445373,
},
["Murmure de ponction cuirassée"] = {
445374,
},
["Maîtrise radieuse"] = {
445375,
},
["Murmure de vitesse cuirassée"] = {
445376,
},
["Glamour enjoué : Tauren de Haut-Roc"] = {
445377,
1236469,
},
["Inventivité algarie"] = {
445378,
},
["Fourberie du conseil"] = {
445379,
449055,
449056,
449059,
449088,
},
["Perception algarie"] = {
445380,
},
["Maîtrise scintillante"] = {
445381,
},
["Glamour enjoué : Terrestre"] = {
445382,
1236594,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
