local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "frFR" then return end

local spells = {
["Création de sentinelle"] = {
352660,
355150,
},
["Attack Sentry Creature Visuals"] = {
352661,
},
["Scène de révélation de Vashj terminée"] = {
352662,
},
["Tirs de sentinelle"] = {
352664,
352665,
365305,
365307,
385501,
385517,
385524,
},
["Vision des moissonneurs"] = {
352669,
},
["Collect Sigil Credit [DNT]"] = {
352670,
},
["Cover Spell (DNT)"] = {
352673,
1290608,
},
["Ping Rescuees (DNT)"] = {
352675,
},
["Engraisser Bubulle"] = {
352679,
},
["Engraisser Tubercule"] = {
352680,
},
["Engraisser Rampant"] = {
352681,
},
["Engraisser Géli-gélo"] = {
352682,
},
["Engraisser Ombreux"] = {
352683,
},
["Traîné"] = {
352684,
353255,
},
["Summon: Shadow [DNT]"] = {
352685,
352706,
},
["Summon: Goo Goo [DNT]"] = {
352686,
352707,
},
["Summon: Roots [DNT]"] = {
352687,
352708,
},
["Summon: Creep [DNT]"] = {
352688,
352709,
},
["Summon: Bubbles [DNT]"] = {
352689,
352710,
},
["Ping Guardians (DNT)"] = {
352693,
},
["Charger la lame runique"] = {
352696,
},
["Conversation sombre transcendée"] = {
352701,
},
["Intervention préventive"] = {
352703,
352754,
},
["Redirection fortuite"] = {
352705,
},
["Air Battle [DNT]"] = {
352721,
358743,
358756,
375228,
},
["Area Trigger: Circle Ground [DNT]"] = {
352722,
376695,
400058,
400060,
403258,
406338,
406350,
406383,
406384,
},
["Turn in Gorm [DNT]"] = {
352723,
},
["Dark Ascended Conversation"] = {
352726,
},
["Bubbles [DNT]"] = {
352727,
},
["Soul Devourer Conversation [DNT]"] = {
352730,
},
["Dreadbark Elder Conversation [DNT]"] = {
352731,
},
["Intercessor Conversation [DNT]"] = {
352732,
},
["Malleus Conversation [DNT]"] = {
352733,
},
["Deadsoul Mass Conversation [DNT]"] = {
352735,
},
["Ectoplasmic Devourer Conversation [DNT]"] = {
352736,
},
["Open Vault (DNT)"] = {
352739,
},
["Sombredogue immortel"] = {
352742,
},
["Invocation de doigts animés"] = {
352745,
352746,
352750,
352751,
352758,
352759,
},
["Braise de la forge des Âmes"] = {
352748,
352755,
352767,
354557,
358540,
},
["Coup de main"] = {
352760,
352761,
1255591,
},
["Mains lourdes"] = {
352766,
},
["Braise explosive"] = {
352768,
1242010,
1246574,
},
["Vengeur"] = {
352771,
352783,
363183,
},
["[DNT] Summon Wild Hunt Guardian"] = {
352775,
352777,
352784,
352785,
},
["[DNT] Base Titanic Gaze Vis"] = {
352776,
},
["Rêves éveillés"] = {
352779,
353477,
358122,
},
["Rêves rusés"] = {
352782,
353472,
},
["Arpenteur de rêve"] = {
352786,
353353,
353354,
},
["Pierre de faille déséquilibrée"] = {
352788,
352795,
352915,
353628,
354799,
},
["Fléau de braises"] = {
352793,
},
["Apaisée"] = {
352794,
361217,
},
["Maw Blast (DNT)"] = {
352797,
352801,
},
["Quitter la faille"] = {
352798,
355691,
},
["Embuscade vorkaï"] = {
352800,
353077,
353138,
353733,
353773,
},
["Quest Launch - Focusing the Eye [DNT]"] = {
352804,
},
["Stratagème de l’Hallali"] = {
352805,
353254,
353286,
353793,
},
["Exaltation de l’Hallali"] = {
352806,
353203,
},
["Liens de fraternité"] = {
352810,
432992,
433710,
},
["Spectral Attendant [DNT]"] = {
352815,
},
["Ruse de Baie-de-Lune : rétrécissement"] = {
352817,
},
["Ruse de Baie-de-Lune : agrandissement"] = {
352818,
},
["Scholar Illusion [DNT]"] = {
352821,
353061,
},
["Téléportation de Tal-Galan"] = {
352822,
},
["Scholar Casting FX [DNT]"] = {
352825,
352851,
},
["L’orbe de surveillance"] = {
352827,
},
["[DNT] Guard Stand"] = {
352828,
},
["Piégé par le voile"] = {
352829,
},
["Transport de Boutons"] = {
352832,
},
["Moisson d’âme"] = {
352834,
357085,
388318,
388455,
},
["Bolvar Discussion (DNT)"] = {
352835,
},
["Emprisonnement d’âme"] = {
352838,
358227,
},
["Ramassage délicat"] = {
352839,
},
["Étoile"] = {
352840,
},
["Ombre mature"] = {
352841,
},
["Emprisonnement d’âmes"] = {
352847,
352850,
},
["Déferlante submersive"] = {
352849,
},
["Moriaz la Rouge"] = {
352853,
},
["Cosmetic - Helya Casting"] = {
352855,
},
["Cosmetic - Primus Casting"] = {
352856,
},
["De nouveau réunis"] = {
352859,
},
["Boutons"] = {
352860,
},
["Prime du rival déchaîné"] = {
352862,
355026,
355033,
355036,
355040,
},
["Prime du combattant déchaîné"] = {
352863,
355028,
355034,
355037,
355042,
},
["Prime du compétiteur déchaîné"] = {
352866,
355025,
355031,
355035,
355038,
},
["Prime du gladiateur déchaîné"] = {
352867,
},
["Mâchoire surdimensionnée"] = {
352868,
},
["Prime du duelliste déchaîné"] = {
352869,
},
["Tenue de suinteux"] = {
352870,
},
["[DNT] Summon Uther"] = {
352873,
},
["Runecarver Returns (DNT)"] = {
352877,
},
["Docile"] = {
352880,
},
["Teach Taxi Node (DNT)"] = {
352889,
},
["Keeper's Respite Meeting (DNT)"] = {
352890,
},
["Niveau 4"] = {
352897,
430321,
448925,
457771,
1260950,
1260951,
1260952,
1287584,
},
["Niveau 5"] = {
352898,
430322,
448926,
1260954,
1260955,
1287585,
},
["Canon explosif"] = {
352903,
352906,
352907,
363483,
},
["I Can Drain This Devourer [DNT]"] = {
352904,
},
["9.1 Soul River - FX - Chicken - Terragrue - Aura - EZ"] = {
352913,
},
["[DNT] Maw Blast Instakill"] = {
352920,
},
["[DNT] Maw Fire Instakill"] = {
352922,
},
["Trotte-bois cérulé"] = {
352926,
},
["Récupération de magma"] = {
352934,
352935,
352945,
},
["Confiance en soi"] = {
352937,
352941,
352942,
352943,
352944,
355332,
},
["Auto-ravitaillement"] = {
352946,
352947,
352948,
},
["Piège à câble tranchant"] = {
352953,
},
["Harmonie avec l’anima"] = {
352959,
352960,
},
["Pourfendeur d’élite"] = {
352961,
352963,
352964,
},
["Altération du destin"] = {
352966,
352967,
352968,
356164,
},
["Pilleur d’anima"] = {
352972,
355374,
355375,
355626,
},
["Pro du score"] = {
352973,
},
["Nova surpuissante"] = {
352975,
358000,
},
["Chapter 3 Notes (DNT)"] = {
352983,
},
["Eye of the Jailer Personal Phase (DNT)"] = {
352992,
},
["Ombre de Baie-de-Lune"] = {
352995,
353055,
353056,
},
["Maw Wall [DNT]"] = {
352996,
},
["Play RTC: TEMP Helya Conversation (DNT)"] = {
353008,
},
["Play RTC: TEMP Helya Message (DNT)"] = {
353009,
},
["Play RTC: TEMP Helya (DNT)"] = {
353010,
},
["Credit - Ilskahorn Used  [DNT]"] = {
353011,
},
["Colère d’Odyn"] = {
353012,
354128,
},
["Blow Ilskahorn [DNT]"] = {
353013,
},
["Mécanisme énergique"] = {
353016,
353017,
},
["Periodic Push - Overhearing Here (DNT)"] = {
353018,
},
["Periodic Push - Birds of a Feather (DNT)"] = {
353019,
},
["Ping Maldraxxi Troop 1 (DNT)"] = {
353020,
},
["Ping Maldraxxi Troop 2 (DNT)"] = {
353021,
},
["Maldraxxi Troop Chatter [DNT]"] = {
353022,
},
["Wrath of Odyn Creation (DNT)"] = {
353024,
},
["Wrath of Odyn Creation Visuals (DNT)"] = {
353025,
},
["[DNT] Revendreth Anima"] = {
353026,
353027,
},
["Courier from Oribos to Skyhold (DNT)"] = {
353028,
},
["Periodic Push - Focusing the Eye (DNT)"] = {
353029,
},
["Summon Hostile"] = {
353031,
},
["Invocation de l’érudit Roh-Suir"] = {
353034,
},
["Mangeur d’âmes du gladiateur déchaîné"] = {
353036,
},
["Météores cosmiques"] = {
353038,
353062,
360890,
360892,
360893,
360894,
360896,
},
["Torment Missile Garrosh"] = {
353046,
},
["Torment Missile B"] = {
353047,
},
["Torment Missile C"] = {
353048,
},
["Torment Missile D"] = {
353049,
},
["Start RTC: Allies Captured [DNT]"] = {
353050,
},
["End RTC: Allies Captured [DNT]"] = {
353051,
},
["Memorial Interact"] = {
353052,
},
["Memorial Interact 2"] = {
353053,
},
["Maintain Summon: Scholar Roh-Suir"] = {
353057,
},
["Claustrophobe"] = {
353059,
353060,
363708,
},
["Claustrophobie"] = {
353066,
1301310,
1301565,
1301929,
1301931,
1301932,
1301933,
},
["Piège tranchant"] = {
353067,
353068,
},
["Proie paniquée"] = {
353070,
},
["Cosmic Starfall"] = {
353074,
},
["Quest Tracker Ve'lor"] = {
353078,
},
["Appuyer sur le bouton"] = {
353088,
467162,
},
["Armé - Gain de puissance"] = {
353089,
},
["Frapper la tête"] = {
353092,
},
["Bouton prêt"] = {
353095,
353558,
},
["Levier prêt"] = {
353096,
353559,
},
["Coup à la tête prêt"] = {
353097,
},
["Frappe engourdissante"] = {
353100,
413538,
416809,
},
["Devotion Aura"] = {
353101,
},
["Coup de mallette"] = {
353104,
},
["Regard attentif"] = {
353108,
353270,
353441,
1254622,
},
["Credit - Eye of the Jailer Defeated  [DNT]"] = {
353112,
},
["Ride with Danica to Korthia (DNT)"] = {
353113,
},
["Préservation naturelle"] = {
353114,
362486,
},
["Marée vivifiante"] = {
353115,
},
["Formule stimulante"] = {
353118,
},
["Thanatophobie"] = {
353119,
353121,
355712,
355714,
},
["Insensibilité"] = {
353120,
},
["Execution Order"] = {
353125,
},
["[DNT] Debug all Spikes up"] = {
353126,
355112,
},
["[DNT] Debug all Spikes down"] = {
353127,
},
["Arcanosphère"] = {
353128,
353129,
353132,
361382,
361383,
361384,
397622,
397623,
397624,
397689,
397690,
397693,
397694,
397697,
397698,
},
["Entraves explosives"] = {
353133,
},
["Restraining Blast"] = {
353136,
},
["Summon Defiance Acolyte"] = {
353137,
},
["Assaut désespéré"] = {
353139,
},
["[DNT] Final Battle"] = {
353140,
},
["Summon: Bonesmith Heirmir [DNT]"] = {
353142,
},
["Maintain: Bonesmith Heirmir [DNT]"] = {
353148,
},
["Réalignement : sens horaire"] = {
353149,
358123,
},
["Réalignement : sens antihoraire"] = {
353150,
},
["[DNT] Vehicle Record"] = {
353152,
},
["Summon: Lord Herne [DNT]"] = {
353153,
},
["Maintain: Lord Herne [DNT]"] = {
353154,
},
["Summon: Margrave Sin'dane [DNT]"] = {
353156,
},
["Maintain: Margrave Sin'dane [DNT]"] = {
353157,
},
["Summon: Thiernax [DNT]"] = {
353158,
},
["Maintain: Thiernax [DNT]"] = {
353159,
},
["Fragment de destin"] = {
353160,
353162,
353179,
353182,
353507,
},
["[DNT] Summon Rune - Orange"] = {
353161,
},
["[DNT] Summon Plaguey"] = {
353163,
353166,
},
["Évocateur"] = {
353167,
},
["Chasse avec Huln"] = {
353171,
353172,
},
["Reached Boss Area [DNT]"] = {
353173,
359129,
},
["Brouillard stygien"] = {
353174,
353175,
353183,
355595,
356653,
},
["Boss Killed [DNT]"] = {
353177,
},
["Remove All Guardians [DNT]"] = {
353180,
},
["Archivist Ritual Position [DNT]"] = {
353185,
},
["Diriger Pesti"] = {
353186,
},
["Familier Pesti"] = {
353187,
},
["Harmonisation du bâton filonien"] = {
353188,
},
["Infecter"] = {
353189,
360590,
},
["Ritual Participation [DNT]"] = {
353190,
374745,
391223,
},
["Destin improvisé"] = {
353193,
353194,
353195,
},
["Entrave de combattant en haut à droite"] = {
353199,
},
["Cosmetic Chain Trigger"] = {
353200,
353437,
353438,
353439,
},
["Diversion illusoire"] = {
353201,
},
["Tit’Abom"] = {
353204,
353206,
},
["Empowering the Lodestaff, NPC [DNT]"] = {
353205,
},
["Empowering the Lodestaff, NPC - Large [DNT]"] = {
353207,
},
["Empowering the Lodestaff Cancel"] = {
353212,
},
["Broker Carry Box Aura"] = {
353213,
},
["L’authentique Sans-Entraves"] = {
353214,
},
["[DNT] Summon Rune - Yellow"] = {
353216,
},
["[DNT] Summon Rune - Blue"] = {
353217,
},
["[DNT] Summon Rune - Purple"] = {
353218,
},
["Relocate"] = {
353219,
},
["Solo de batterie"] = {
353221,
412775,
412778,
412781,
},
["[DNT] Kill Credit: Infected"] = {
353222,
},
["Bombardement féerique"] = {
353228,
},
["Wyrm d’éther imprégné"] = {
353230,
},
["Cosmetic - Sit (WASit02) - RZN"] = {
353235,
},
["Read Book Credit [DNT]"] = {
353239,
353240,
353241,
353246,
},
["[DNT] Korthia - Sound Squisher"] = {
353249,
},
["[DNT] Weakened"] = {
353250,
},
["[DNT] Already Infected"] = {
353251,
},
["Enclume solide de Dashcla"] = {
353253,
},
["Contrôle de l’Aquilon"] = {
353257,
},
["Rally the Troops (DNT)"] = {
353258,
},
["[DNT] Teleport: Broker Camp"] = {
353261,
},
["Champ de communication contrôlée"] = {
353262,
353340,
},
["Mécaplaneur de maître de cartel"] = {
353263,
},
["Mécaplaneur d’agent Xy"] = {
353264,
},
["Mécaplaneur de vandale"] = {
353265,
},
["Le thé du duc fou"] = {
353266,
},
["Livre piégé !"] = {
353267,
353268,
353320,
353471,
},
["Communication contrôlée"] = {
353269,
},
["Blocker Aura: No Watchers [DNT]"] = {
353271,
},
["Épreuve de Tal-Galan"] = {
353274,
353275,
353282,
},
["Purging Protocol Pulse Visual"] = {
353276,
},
["[DNT] RTC Bastion"] = {
353277,
},
["Central de téléportation"] = {
353278,
},
["Dispersion d’anima"] = {
353281,
},
["Bénédiction de Nécro-seigneur"] = {
353287,
},
["Explosion purifiante"] = {
353312,
1253638,
},
["Tisse-paix"] = {
353313,
353319,
},
["[DNT] Summon: Mawsworn"] = {
353318,
},
["Piétinement d‘escargot"] = {
353324,
353326,
},
["Ruine de l’âme"] = {
353328,
},
["Ruse de Baie-de-Lune : escargot"] = {
353333,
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
["[DNT] Chaineling"] = {
353336,
353342,
353370,
},
["Piège runique"] = {
353348,
},
["Trap rp [KRB]"] = {
353351,
},
["Portes de renforcement"] = {
353355,
},
["Rêve des Arcanes"] = {
353360,
},
["Kill Credit: Use Wand [DNT]"] = {
353363,
},
["Reinforcements [DNT]"] = {
353369,
},
["Rassurer"] = {
353371,
353479,
353541,
355862,
},
["Quête terminée : Tourmenteur"] = {
353372,
},
["Fino"] = {
353373,
353374,
353450,
},
["Extrapolation animique"] = {
353378,
},
["Pouvoir jaillissant"] = {
353379,
353382,
353383,
353384,
},
["Kill Credit: Treasure"] = {
353380,
360789,
365820,
},
["Enlever heaume"] = {
353385,
},
["Sombre impact"] = {
353386,
},
["Enlever gantelet"] = {
353387,
},
["Anomalie du destin"] = {
353388,
353512,
},
["Enlever cliquethorax"] = {
353389,
},
["Eye of the Jailer Summons (DNT)"] = {
353391,
353392,
353393,
},
["Explosion de l’œil du Geôlier"] = {
353394,
353395,
},
["Explosion résiduelle"] = {
353396,
353397,
353403,
353404,
},
["Déflagration anormale"] = {
353398,
},
["Canalisation de l’œil du Geôlier"] = {
353401,
},
["Summon Interactable Aquilon"] = {
353405,
353407,
},
["Summon: Guard [DNT]"] = {
353408,
},
["Maintain: Guard [DNT]"] = {
353409,
},
["Techniques d’interrogation"] = {
353411,
355145,
},
["Boss Summon"] = {
353412,
},
["Déluge de débris"] = {
353413,
},
["Mesure de sécurité"] = {
353424,
},
["Fardeau du destin"] = {
353431,
353432,
353433,
353434,
353516,
353927,
353928,
354889,
356733,
356734,
},
["Petit dragon mécanique intemporel"] = {
353442,
},
["Profanation incendiaire"] = {
353443,
353444,
},
["Frénésie d’abomination"] = {
353447,
353546,
364754,
},
["Wyrm d’éther dos-cuivré"] = {
353451,
},
["Cancel Auras By Label (DNT)"] = {
353454,
353494,
354525,
354563,
354567,
357468,
},
["Transformation d’entraveur antrelige renforcé"] = {
353455,
},
["Ver d’apparat en rubis"] = {
353456,
},
["Ver d’apparat en turquoise"] = {
353457,
},
["Ver d’apparat en topaze"] = {
353458,
},
["[DNT] Uther Corrupted"] = {
353459,
},
["Gurgl"] = {
353460,
},
["Cancel Convo (DNT)"] = {
353461,
354509,
354523,
371262,
397506,
410370,
438648,
438649,
438650,
438652,
},
["Annulation de transformation de cerbère des âmes antrelige surpuissant"] = {
353462,
},
["Template Trinket Proc Trigger"] = {
353463,
},
["Accablé"] = {
353464,
},
["Lien de téléporteur du flot d’anima"] = {
353465,
},
["Jubilation sadique"] = {
353466,
357588,
358095,
359168,
},
["Piège d’acide"] = {
353467,
1265551,
},
["Livre piégé à l’acide !"] = {
353469,
353470,
},
["Template [DNT]"] = {
353473,
390484,
},
["[DNT] Ping Dests"] = {
353476,
},
["Blocker Aura: No Hint Conversation [DNT]"] = {
353478,
},
["Brûlure de nova"] = {
353481,
},
["In Darkness [DNT]"] = {
353487,
369760,
369761,
369764,
369766,
},
["Tome de nécromancie interdit"] = {
353492,
356351,
},
["<DNT> Kel'Thuzad Mage Cheat Death"] = {
353495,
},
["Annulation de Chasse avec Huln"] = {
353500,
},
["Cosmetic Maw Missile"] = {
353505,
},
["Lamentation de la banshee"] = {
353511,
},
["Summon: Cradle [DNT]"] = {
353520,
},
["Mission de sauvetage de Thiernax"] = {
353521,
},
["Raccompagner les esprits de druide"] = {
353523,
},
["Gizmo"] = {
353525,
},
["Rareté"] = {
353528,
},
["Chair-à-canon"] = {
353529,
},
["Apportez-moi un golem de fer"] = {
353534,
356422,
356426,
356430,
},
["Fail Conversation Trigger"] = {
353536,
353539,
353563,
353564,
353565,
},
["Secourir l’esprit"] = {
353543,
},
["Téléportation vers Korthia"] = {
353544,
},
["Éclos"] = {
353550,
372488,
1302252,
},
["Invocation d’un tyran de résistance"] = {
353551,
353552,
353626,
},
["Résistance contagieuse"] = {
353554,
353562,
},
["Coup de tête prêt"] = {
353560,
},
["Désavantage"] = {
353567,
},
["Bourdonneuse invasive"] = {
353569,
},
["Aiguillonneur amarante"] = {
353570,
},
["NAME"] = {
353571,
},
["Summon: Alpaca [DNT]"] = {
353572,
},
["Berger des égarés"] = {
353575,
},
["Summon: Cat [DNT]"] = {
353579,
},
["Summon: Corgi [DNT]"] = {
353580,
},
["Summon: Frog [DNT]"] = {
353581,
},
["Portail de secours"] = {
353582,
355819,
},
["Ride Cradle [DNT]"] = {
353585,
},
["Waiting for Cradle [DNT]"] = {
353586,
},
["Hook Swipe (Ride Vehicle)"] = {
353593,
},
["Renvoi à Thiernax"] = {
353597,
},
["Ping Druid Spirits (Despawn) [DNT]"] = {
353598,
},
["Cancel Ethereal Cloak (DNT)"] = {
353599,
},
["Sonde du devin"] = {
353603,
353604,
353605,
},
["Aveugler l’œil"] = {
353606,
},
["Cleanup Spawns [DNT]"] = {
353612,
},
["Q03 - Quest Complete [DNT]"] = {
353613,
},
["Guard Stand 2/Ready 2HL"] = {
353615,
},
["Surging Orb 1"] = {
353616,
},
["Détruire l’orbe"] = {
353619,
},
["Nuée d’insectes"] = {
353621,
353633,
},
["Surging Orb 2"] = {
353623,
},
["Surging Orb 3"] = {
353624,
},
["Ping Druid Spirits (Kill Credit) [DNT]"] = {
353625,
},
["Queue Jump"] = {
353634,
},
["Portal Test (DNT)"] = {
353637,
},
["Gantelet agrippant"] = {
353638,
},
["Poigne-de-Fer"] = {
353639,
},
["Mawsworn Missile (DNT)"] = {
353641,
},
["Champ revigorant"] = {
353642,
354175,
},
["Œil doré"] = {
353644,
},
["Niako"] = {
353645,
},
["Repoussement d’Effondrement d’étoile"] = {
353647,
},
["Œil de clairvoyance"] = {
353648,
},
["Œil d’extermination"] = {
353649,
},
["Sombrecavalier doré"] = {
353656,
},
["Serviteur antrelige"] = {
353658,
},
["Mord’al Étoile-du-Soir"] = {
353659,
},
["Spécimen korthien"] = {
353663,
},
["Gronil moussu"] = {
353664,
},
["Aunian domestiqué"] = {
353665,
},
["Grince-dent"] = {
353666,
},
["Trait puissant"] = {
353667,
353669,
},
["[DNT] Guardian Stance"] = {
353670,
},
["Maw Beam [TBD / DNT]"] = {
353677,
353718,
},
["Reforger"] = {
353683,
353684,
354232,
377644,
474698,
},
["Accrétion instable"] = {
353685,
353693,
353696,
354966,
},
["Revirement météo renforcé de la négociante"] = {
353689,
356452,
},
["À l’étude"] = {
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
["Worthy Check [DNT]"] = {
353698,
},
["Throw Ingredient (DNT)"] = {
353700,
1221262,
1253292,
},
["Dérivation de puissance max"] = {
353702,
353776,
},
["[DNT] Visual Only"] = {
353704,
357432,
},
["Bagarreur"] = {
353706,
383765,
},
["[DNT] Leap"] = {
353707,
413611,
413644,
447281,
455267,
},
["Hunting Mawsworn: Spawn Attackers [DNT]"] = {
353712,
},
["Brandons de lave"] = {
353713,
},
["Pourchassé par la dromane Aliothe"] = {
353717,
},
["Prélèvement sanguin"] = {
353721,
353727,
353728,
353734,
353735,
353738,
353739,
353742,
},
["Blocker Aura: No Droman Aura [DNT]"] = {
353722,
},
["Fouet funeste"] = {
353724,
},
["Invocation de conduit funeste"] = {
353730,
353751,
},
["Renforcement : conduits funestes"] = {
353736,
353757,
363207,
},
["Pistage d’anima du caveau"] = {
353737,
},
["Cris d’angoisse"] = {
353741,
353752,
353754,
},
["Marque de tourment"] = {
353746,
354293,
},
["Oribos Assault (DNT)"] = {
353750,
},
["Carrying Ilskahorn (DNT)"] = {
353755,
},
["Estafilade drainante"] = {
353763,
},
["Kael'thas & Vashj Banter 001"] = {
353766,
353789,
},
["Kael'thas & Vashj Banter 002"] = {
353767,
},
["Kael'thas & Vashj Banter 003"] = {
353768,
353804,
},
["Kael'thas & Vashj Banter 004"] = {
353771,
},
["[DNT] Conduit Cleanup"] = {
353774,
},
["[DNT] Kill Credit: Place Soul Shard"] = {
353775,
},
["Effigie énergisante"] = {
353784,
353785,
},
["Cancel Carrying Ilskahorn (DNT)"] = {
353790,
},
["Guard Stand 3/Ready 2HL"] = {
353792,
},
["Pièces de centurion"] = {
353794,
},
["Interact (Summon Krrprripripkraak) [DNT]"] = {
353795,
},
["La balade de Choufa"] = {
353796,
},
["Guard At Attention/Ready 2HL"] = {
353797,
},
["Done: Ping Krrprripripkraak [DNT]"] = {
353798,
},
["Teleport to Crucible of the Damned [DNT]"] = {
353801,
},
["[DNT] Staff Visual"] = {
353805,
1288883,
},
["Summon Choofa [DNT]"] = {
353806,
},
["Summon Awool [DNT]"] = {
353809,
},
["Summon Slanknen [DNT]"] = {
353810,
},
["Summon Rury  [DNT]"] = {
353811,
},
["Sleeping [DNT]"] = {
353814,
},
["Faucon-dragon noir"] = {
353815,
},
["Hâtons-nous !"] = {
353817,
},
["Cancel Disguise Aura"] = {
353818,
},
["Condamnation finale"] = {
353822,
353823,
364748,
},
["Porter une boisson"] = {
353826,
},
["[DNT] Lockout Aura"] = {
353827,
356327,
368816,
369882,
430954,
},
["Message de Helya"] = {
353828,
},
["Deliver Helya's Message Button [DNT]"] = {
353829,
},
["Credit - Helya's Message Delivered [DNT]"] = {
353830,
},
["Cancel Helya Message Button (DNT)"] = {
353831,
},
["Trait hyperluminique"] = {
353836,
354297,
356303,
357196,
361027,
366182,
366706,
},
["[DNT] Eligible Aura"] = {
353837,
},
["[DNT] Cancel Entered Room"] = {
353839,
},
["Éclaboussure de Slanknen"] = {
353841,
353848,
353849,
353990,
},
["Slanknen: Jump Charge [DNT]"] = {
353842,
},
["Slanknen: Bubble [DNT]"] = {
353844,
},
["Limites du champ de bataille"] = {
353847,
},
["Slanknen: Area Trigger [DNT]"] = {
353851,
},
["Feux follets du souvenir"] = {
353852,
},
["Renforcement : réflecteur"] = {
353853,
353861,
353869,
363225,
363709,
},
["Minuscule bâton d’hiver"] = {
353855,
},
["Lycodrac de Sylvarden"] = {
353856,
},
["Lycodrac automnal"] = {
353857,
},
["Lycodrac hivernal"] = {
353858,
},
["Lycodrac estival"] = {
353859,
},
["Lycodrac printanier"] = {
353860,
},
["Challenge Finished (DNT)"] = {
353862,
},
["Announce Challenger (DNT)"] = {
353864,
},
["Cosmetic Broker Teleport [DNT]"] = {
353865,
},
["Tombaile d’obsidienne"] = {
353866,
},
["Tombaile de Tombe-Vice"] = {
353872,
},
["Tombaile pâle"] = {
353873,
},
["Blocker: No Kill Credit [DNT]"] = {
353874,
},
["Aquilon élyséen"] = {
353875,
},
["Kill Credit: Help Ally [DNT]"] = {
353876,
},
["Aquilon désavoué"] = {
353877,
},
["Kill Credit: Hinder Enemy [DNT]"] = {
353879,
},
["Aquilon de l’ascendant"] = {
353880,
},
["Transfert effréné"] = {
353882,
364755,
},
["Mouche nécrophage maldraxxi"] = {
353883,
},
["Mouche nécrophage royale"] = {
353884,
},
["Diptère de guerre"] = {
353885,
},
["Nal'ragas Chase 01"] = {
353888,
353889,
},
["Nal'ragas Chase 02"] = {
353890,
353891,
},
["Nal'ragas Chase 03"] = {
353892,
353895,
},
["Awool: Area Trigger [DNT]"] = {
353894,
},
["Vent régénérant d’Ulul"] = {
353896,
353900,
353953,
},
["Awool: Fly [DNT]"] = {
353897,
},
["Awool: Jump Charge [DNT]"] = {
353898,
},
["Ensemble : atours de l’esprit pur"] = {
353899,
},
["Ensemble : atours du bosquet Crépusculaire"] = {
353901,
},
["Ensemble : atours de la promesse de la Chute"] = {
353902,
},
["Ensemble : atours de la pénombre azurée"] = {
353903,
},
["Présentoir du trophée de Marche-funeste"] = {
353904,
},
["Rury: Area Trigger [DNT]"] = {
353905,
},
["Rury: Slash [DNT]"] = {
353906,
},
["Ensemble : habits de l’assistant de Marileth"] = {
353907,
},
["Rury: Jump Charge [DNT]"] = {
353908,
},
["Ensemble : habits nécroprotecteurs de l’initié"] = {
353909,
},
["Ensemble : habits de nécromancien du front"] = {
353910,
},
["Réveil difficile de Rury"] = {
353911,
353919,
},
["Ensemble : habits du nécromancien en maraude"] = {
353912,
},
["Ensemble : costume de la cour des Moissonneurs"] = {
353914,
},
["Ensemble : habits d’inquisiteur de la cour"] = {
353915,
},
["Ensemble : costume de Venthyr de Tombe-Vice"] = {
353916,
},
["Ensemble : habits d’inquisiteur impénitent"] = {
353917,
},
["Ensemble : costume de bataille de Rénathal"] = {
353918,
},
["Ensemble : habits d’inquisiteur de campagne de Rénathal"] = {
353920,
},
["Ensemble : costume de cour radieux"] = {
353921,
},
["Ensemble : habits d’inquisiteur racheté"] = {
353922,
},
["Ensemble : tenue de parade de l’apprenti aspirant"] = {
353923,
},
["Ensemble : tenue de parade de l’aspirant dévoué"] = {
353924,
},
["Ensemble : tenue de parade du messager de bataille"] = {
353925,
},
["Ensemble : tenue de parade de l’aspirant désavoué"] = {
353926,
},
["Fléau de la banshee"] = {
353929,
353930,
354374,
357882,
},
["Destin déformé"] = {
353931,
354265,
354281,
},
["Play RTC: Defeat of EOTJ (DNT)"] = {
353932,
},
["Listening to Wrap Up (DNT)"] = {
353933,
},
["Good News Wrap Up (DNT)"] = {
353934,
},
["Thé de focalisation foudroyante"] = {
353936,
407058,
},
["Création d’objets essentiels"] = {
353944,
442459,
},
["Renforcement : commandant"] = {
353945,
353946,
353947,
353949,
363203,
363205,
},
["Commandé"] = {
353948,
363204,
},
["Flag Quests"] = {
353954,
354020,
354155,
354156,
354157,
356441,
358753,
358819,
359901,
360421,
360630,
365370,
365377,
365378,
369255,
369256,
369259,
394351,
1270177,
},
["Need Special Buff [DNT]"] = {
353959,
},
["Don de Renom"] = {
353960,
},
["[DNT] Spawn Portal"] = {
353961,
},
["Don d’intermédiaires"] = {
353962,
},
["Entrée"] = {
353963,
354793,
370557,
1276102,
},
["Âmes de Deuillegivre"] = {
353964,
},
["Tracœur de la banshee"] = {
353965,
353966,
353967,
353968,
353969,
},
["Propulsion valeureuse"] = {
353971,
},
["Flèches du fléau"] = {
353972,
354011,
},
["veronica test"] = {
353980,
},
["Mawsworn Hold Crate Visual (DNT)"] = {
353989,
},
["Mort de l’abomination - Gardien"] = {
353995,
},
["Lié et contenu"] = {
353997,
},
["Contrat : Avancée de la mort"] = {
353999,
354000,
},
["Troops March (DNT)"] = {
354007,
},
["Butin de Nathria"] = {
354013,
},
["Thé du duc fou"] = {
354016,
354017,
354018,
},
["Minuscule fiole de gelée"] = {
354019,
},
["Savez-vous planter les Choufa"] = {
354022,
354035,
},
["Choofa: Throw Acorn [DNT]"] = {
354028,
},
["Choofa: Ping Bunny [DNT]"] = {
354029,
},
["[DNT] Ping Harpoon"] = {
354031,
355094,
},
["Terres gelées"] = {
354033,
},
["Ramasser le harpon"] = {
354044,
},
["Sigil Collected Credit [DNT]"] = {
354046,
},
["Harpon valeureux"] = {
354047,
354048,
354119,
},
["Chant revitalisant de Krrprripripkraak"] = {
354056,
354057,
},
["Friandise"] = {
354058,
},
["À manger ?"] = {
354059,
},
["Méfiance"] = {
354061,
457399,
},
["Ping Critter"] = {
354062,
354063,
354111,
358786,
358787,
},
["50% Intermission Trigger"] = {
354064,
},
["Lien énergisant à retardement"] = {
354065,
},
["Intermission Trigger"] = {
354066,
},
["Furie de la banshee"] = {
354068,
357526,
357527,
357692,
},
["Charges de bestiole"] = {
354069,
},
["[DNT] Kill Credit: Critter Fed"] = {
354071,
},
["Verrouillage du protocole de purge"] = {
354072,
},
["Invocation de charognard"] = {
354073,
},
["Lancer les charges de bestiole"] = {
354074,
354075,
354092,
},
["[DNT] Cancel Everything"] = {
354078,
354079,
354089,
362007,
368590,
368881,
369102,
375101,
398954,
399792,
406547,
407657,
416099,
417266,
417283,
419424,
419425,
425829,
425980,
426007,
426812,
430301,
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
["[DNT] Jump Charge"] = {
354084,
1249612,
1295192,
1295204,
1295550,
1295551,
},
["Interaction avec la bestiole"] = {
354090,
},
["Kah-Rev Comments (DNT)"] = {
354095,
},
["Soins aux bestioles"] = {
354096,
},
["Emote de boss après point 0 @ liste de menaces"] = {
354100,
},
["Motivée par la nourriture"] = {
354101,
},
["Hantise implacable"] = {
354103,
354107,
354151,
354159,
355388,
355389,
355390,
355391,
358929,
358938,
358940,
358941,
},
["Ajouter des charges de bestiole"] = {
354104,
354106,
},
["Bestiole très heureuse"] = {
354105,
},
["Charognard tué"] = {
354108,
},
["Indulgence coupable"] = {
354109,
364816,
},
["Ilskahorn Visuals (DNT)"] = {
354113,
},
["Affinité spirituelle"] = {
354115,
355435,
355779,
357564,
364815,
},
["Chagrin insoutenable"] = {
354116,
354117,
354127,
},
["Esprits célestes"] = {
354118,
364819,
},
["En recherche d’attention"] = {
354120,
},
["Essence siphonnée"] = {
354122,
},
["Essaim déchaîné"] = {
354123,
364818,
391951,
442994,
443063,
443064,
},
["[DNT] Generic Ride"] = {
354126,
},
["Afflux vicieux"] = {
354131,
364933,
383241,
383242,
},
["Invocation de la Légion de pierre"] = {
354132,
},
["Utiliser l’ilskacor"] = {
354133,
},
["AI Cast Horn (DNT)"] = {
354134,
},
["Glissement draconique"] = {
354136,
354144,
},
["Immunité du héraut"] = {
354148,
},
["Trépas du héraut"] = {
354149,
},
["Détection d’âme en peine âme-morte"] = {
354150,
},
["Maintain: Wasps [DNT]"] = {
354152,
},
["Summon Wasp 1 [DNT]"] = {
354153,
},
["Summon Wasp 2 [DNT]"] = {
354158,
},
["Illusion Effect [DNT]"] = {
354160,
},
["35% Intermission Trigger"] = {
354169,
},
["Nid de piqueur en colère"] = {
354171,
},
["Piqueurs en colère"] = {
354174,
},
["Défaite cuisante"] = {
354176,
},
["Carcasse nécrotique"] = {
354177,
},
["Invocation d’Aldermeigh"] = {
354182,
354183,
},
["Destroy Ilksahorn (DNT)"] = {
354184,
},
["Écho harmonique"] = {
354186,
354189,
364853,
384683,
384685,
},
["Minuscule stèle du vice"] = {
354188,
},
["Ping Aldermeigh"] = {
354193,
},
["Annuler l’invocation d’Aldermeigh"] = {
354194,
},
["Menace annulée"] = {
354207,
},
["Minuscule paire d’ailes"] = {
354214,
},
["Couronne des Moissonneurs"] = {
354219,
},
["Sort de couverture - portail"] = {
354220,
},
["[DNT] Kill Credit: Plagued Grain Outer"] = {
354224,
},
["Rituel de massacre"] = {
354240,
354246,
354247,
354248,
354249,
354251,
354254,
},
["Hymne du doute"] = {
354242,
354244,
},
["Éclair béni"] = {
354250,
372847,
},
["Siphon de loyauté"] = {
354256,
354260,
},
["Bouclier de dissidence"] = {
354261,
},
["Entaille d’hast"] = {
354270,
354275,
},
["[DNT] Cancel Counter"] = {
354271,
},
["Invocation d’une aporétique"] = {
354274,
354286,
363210,
363211,
},
["Libérer un fantasme"] = {
354282,
354290,
},
["[DNT] Omni Channel Cosmetic"] = {
354287,
},
["Miasme sinistre"] = {
354288,
354289,
359659,
359660,
},
["Hammering Time (DNT)"] = {
354292,
},
["Profondeurs de la Mort"] = {
354294,
364855,
},
["Power Hologram (DNT)"] = {
354296,
354300,
},
["talk to Cudgelface Credit [DNT]"] = {
354298,
},
["Dominance Keep Credit [DNT]"] = {
354299,
},
["Invoquer un double"] = {
354303,
354304,
354305,
},
["Danse avec le danger"] = {
354307,
354323,
},
["[DNT] Spawn"] = {
354308,
421593,
468477,
1217720,
1258289,
1321835,
1321836,
},
["[DNT] Holy Cosmetic"] = {
354309,
},
["[DNT] Ping Summons"] = {
354310,
386948,
386953,
407540,
411636,
414734,
},
["Danse du feu"] = {
354311,
354312,
354313,
354314,
354315,
354316,
354317,
354318,
},
["Invocation d’une barge"] = {
354324,
},
["Aporétique"] = {
354325,
363209,
},
["Barge Cosmetic"] = {
354326,
},
["Dominance Keep Credit, Approach 3 RP [DNT]"] = {
354331,
},
["Bénédiction de l’âme facétieuse"] = {
354332,
},
["Délice coupable"] = {
354333,
364854,
},
["Embroché !"] = {
354334,
},
["Nichée de rats de l’Antre"] = {
354336,
354340,
},
["talk to agitated stoneborn first time Credit [DNT]"] = {
354337,
},
["Ping Revendreth guardians [DNT]"] = {
354338,
},
["Bénédiction de l’âme revigorante"] = {
354342,
},
["Destrier sinistre du sanctum"] = {
354351,
},
["Destrier sinistre lié"] = {
354352,
},
["Destrier déchu"] = {
354353,
},
["Main de Nilganihmaht"] = {
354354,
},
["Main de Salaranga"] = {
354355,
},
["Cuirasaure ambré"] = {
354356,
},
["Cuirasaure écarlate"] = {
354357,
},
["Sombres-griffes"] = {
354358,
},
["Rasaile féroce"] = {
354359,
},
["Rasaile grenat"] = {
354360,
},
["Rasaile de Lumière-du-Soir"] = {
354361,
},
["Biche errante des sylves"] = {
354362,
},
["Summon Rift (DNT)"] = {
354375,
355219,
},
["Coups de pied furieux"] = {
354376,
354407,
},
["Multiboss Summon (DNT)"] = {
354377,
},
["Détecteur d’anima"] = {
354378,
},
["Rift Grow (DNT)"] = {
354379,
354380,
},
["Summon Devourer Boss  (DNT)"] = {
354381,
},
["Invocation du chat espion"] = {
354382,
},
["Rune de Vantus : Sanctum de Domination"] = {
354383,
354394,
},
["Rune de Vantus : Naphtrémens"] = {
354384,
354399,
},
["Rune de Vantus : Œil du Geôlier"] = {
354385,
354398,
},
["Rune de Vantus : Les Neuf"] = {
354386,
354397,
},
["Rune de Vantus : Vestige de Ner’zhul"] = {
354387,
354396,
},
["Rune de Vantus : Étripeur d’âme Dormazain"] = {
354388,
354395,
},
["Rune de Vantus : Mal-ferrant Raznal"] = {
354389,
354404,
},
["Rune de Vantus : Gardien des Fondateurs"] = {
354390,
354403,
},
["Rune de Vantus : Scribe du destin Roh-Kalo"] = {
354391,
354402,
},
["Rune de Vantus : Kel’Thuzad"] = {
354392,
354401,
},
["Rune de Vantus : Sylvanas Coursevent"] = {
354393,
354400,
},
["Souvenir de Korthia"] = {
354408,
354449,
},
["Guide de Fiona"] = {
354409,
},
["Ailes éphémères"] = {
354411,
354413,
},
["Sujet : spore de Marasmius"] = {
354416,
},
["[DNT] Collected"] = {
354419,
},
["Sujet : Ella"] = {
354421,
},
["Sujet : ELGU 007"] = {
354422,
354424,
},
["Sujet : Ryuja Foudrepoing"] = {
354426,
},
["[DNT] Ping Uther"] = {
354427,
354853,
354854,
},
["Pièges et entourloupes"] = {
354428,
354491,
},
["Sujet : Kinessa le Spongieux"] = {
354429,
},
["Sujet : Fermain"] = {
354430,
},
["Sujet : Lassik Courbéchine"] = {
354431,
},
["Fantasmes chargés"] = {
354433,
358729,
},
["Ou sinon !"] = {
354434,
354442,
354443,
354445,
354446,
354448,
},
["Phylactère cendreux"] = {
354435,
},
["Points Tracking"] = {
354436,
},
["[DNT] Ghost Spawn"] = {
354438,
},
["[DNT] Kill Credit: Scared Citizen Saved"] = {
354456,
},
["Aider Baie-de-Lune"] = {
354458,
},
["cancel Assisting Moonberry [DNT]"] = {
354459,
},
["Force antrelige"] = {
354460,
354542,
354565,
},
["Âme émancipée"] = {
354461,
354487,
354564,
},
["Voie des braves"] = {
354462,
},
["Voie des pestiférés"] = {
354463,
},
["Voie de la forêt brumeuse"] = {
354464,
},
["Voie de l’âme impénitente"] = {
354465,
},
["Voie de l’ascendant"] = {
354466,
},
["Voie des invaincus"] = {
354467,
},
["Voie du Loa comploteur"] = {
354468,
},
["Voie du gardien de pierre"] = {
354469,
},
["Assaut toxique"] = {
354473,
364928,
},
["Sauvetage draconique"] = {
354474,
},
["Despawn Summons: Maw Assault [DNT]"] = {
354477,
},
["Taille considérable"] = {
354478,
354550,
354905,
},
["Portail vers l’inconnu"] = {
354480,
354551,
354906,
354969,
354971,
404014,
404043,
404249,
404251,
},
["Âme d’enfant"] = {
354481,
354546,
354902,
354909,
354910,
354911,
354912,
354913,
354914,
354915,
354916,
354917,
354919,
354920,
354922,
354924,
354940,
354941,
354942,
354943,
354944,
354945,
354946,
354947,
354948,
354949,
354950,
354951,
354952,
354953,
354954,
354955,
354956,
354957,
354958,
354959,
354960,
354961,
354962,
355522,
404224,
404226,
473138,
1273334,
1273335,
},
["Réception mondaine"] = {
354482,
354552,
354903,
355338,
355339,
355520,
355521,
358600,
},
["Assassin spectral"] = {
354483,
354543,
354566,
355328,
},
["[DND] Gossip Trigger"] = {
354485,
354502,
354504,
},
["Balayage suppliciel"] = {
354490,
},
["Emergency Hook Display (DNT)"] = {
354499,
},
["Âme explosive"] = {
354511,
},
["Condamnation de zone d’activation de noyau d’énergie"] = {
354520,
},
["Entrer dans les ombres"] = {
354530,
},
["[DNT] Protection"] = {
354536,
},
["Adepte chouettide"] = {
354541,
357745,
},
["Rune de domination"] = {
354544,
356871,
365147,
365150,
365151,
},
["Brume soporifique"] = {
354545,
354556,
},
["Force de la domination"] = {
354553,
},
["Réserve d’anima"] = {
354558,
354559,
354562,
354908,
354965,
},
["Invocation d’une avant-garde"] = {
354560,
354561,
},
["Puissante potion"] = {
354569,
},
["Puissantes potions"] = {
354570,
},
["Sortie prématurée"] = {
354578,
354581,
354582,
},
["Souvenirs de jours radieux"] = {
354583,
},
["Annulation : invocation d’une avant-garde"] = {
354585,
},
["Cérémonial de la haine"] = {
354586,
354594,
354597,
354615,
354617,
354619,
},
["Racines avides"] = {
354587,
354588,
},
["Receive Relic Fragment (DNT)"] = {
354593,
},
["[DNT] Ride Vehicle Bunny"] = {
354598,
},
["Reptation"] = {
354600,
1260358,
},
["Prison d’âme larguée"] = {
354601,
354651,
354652,
354803,
354813,
354814,
354817,
354818,
354819,
354820,
},
["[DNT] Uther Death Vehicle"] = {
354602,
},
["Consulter les osselets"] = {
354603,
},
["[DNT] Uther Death"] = {
354605,
354609,
358886,
},
["Cancel Constume Auras"] = {
354612,
},
["Annulation de Chasse avec Khaliiq"] = {
354613,
},
["Embuscade de rampant"] = {
354614,
},
["[DNT] Ping Arthas"] = {
354630,
357845,
},
["Collision de vaisseau de livraison"] = {
354633,
},
["[DNT] Fight Arthas Aura"] = {
354641,
},
["Faille du chaos"] = {
354642,
354849,
354867,
354887,
},
["Gaz de gorm"] = {
354643,
354646,
},
["Éléments brisés"] = {
354647,
354648,
364736,
},
["Collision et invocation de vaisseau de livraison"] = {
354650,
},
["Essence chancreuse"] = {
354653,
},
["Protection du bosquet"] = {
354654,
354704,
354789,
},
["Effets du sillage de l’embarcation des négociants"] = {
354655,
},
["Destruction de l’embarcation des négociants"] = {
354657,
},
["Détonation chancreuse"] = {
354659,
},
["Runecarver - Memory Version Cosmetic (DNT)"] = {
354660,
},
["Mirage de diversion"] = {
354661,
354665,
354669,
354670,
354673,
354689,
},
["Sentinel Conversation [DNT]"] = {
354662,
},
["Construct Conversation [DNT]"] = {
354664,
},
["Crusher Conversation [DNT]"] = {
354671,
},
["Giant Conversation [DNT]"] = {
354672,
},
["Mirage de diversion : téléportation"] = {
354674,
},
["Bonds renforcés"] = {
354675,
354698,
},
["Impulsion renforcée"] = {
354677,
354690,
357263,
},
["Explosion de fatalée"] = {
354681,
354885,
473919,
},
["Hide Rune (DNT)"] = {
354685,
},
["[DNT] Kill Credit: Meet Adrestes"] = {
354687,
},
["[DNT] Play RTC: TOD - Temple of Devotion"] = {
354688,
},
["Devourer Rift (DNT)"] = {
354691,
},
["Flûte en os blafard"] = {
354692,
354800,
},
["Area Trigger: Draven Flight [DNT]"] = {
354699,
354700,
},
["Toss Relic (DNT)"] = {
354702,
},
["Obéissance"] = {
354703,
364927,
},
["Bouclier d’essence"] = {
354705,
},
["Bravoure renforcée"] = {
354707,
354722,
},
["Régénération renforcée"] = {
354708,
354725,
},
["Fantasmes renforcés"] = {
354709,
354727,
},
["Rare Boss Check (DNT)"] = {
354710,
},
["Voie du héros"] = {
354714,
354715,
354716,
354717,
354718,
354719,
354720,
354721,
367414,
},
["Niya: Hold Tea + Gorm [DNT]"] = {
354734,
},
["Transformation de Nilganihmaht"] = {
354735,
},
["En service"] = {
354736,
358002,
1213673,
1213680,
1213683,
1282696,
},
["Annulation de condamnation de zone d’activation de noyau d’énergie"] = {
354737,
},
["Victime de l’Entre-Deux"] = {
354739,
354740,
},
["Champ de radiation"] = {
354741,
},
["Lumignon"] = {
354743,
},
["Toutes les recherches"] = {
354744,
},
["Détection de fragment"] = {
354745,
},
["Orbe d’autoguérison"] = {
354746,
},
["Transformation de Presto IV"] = {
354758,
},
["Bonbon de pierre ponce"] = {
354759,
354768,
},
["Tourbillon étourdissant"] = {
354762,
},
["Playtesting"] = {
354763,
354771,
365113,
367370,
367371,
381494,
381495,
381502,
381503,
381504,
},
["Thé du crépuscule"] = {
354764,
},
["Pain de farine d’os"] = {
354766,
},
["Diriger Bloup"] = {
354773,
},
["Petit choc traumatique"] = {
354775,
},
["Batterie de portails déchaînés"] = {
354776,
354786,
354824,
},
["La Faille"] = {
354778,
354779,
},
["Livraison de reliques"] = {
354782,
355904,
357844,
392862,
},
["[DNT] Summon Bloop"] = {
354783,
354785,
},
["[DNT] Test Sound - Cry Emote Sound"] = {
354784,
},
["Chasseur de reliques d’Ombreterre"] = {
354790,
},
["Oeil d’anima"] = {
354792,
},
["Pierre de faille réparée"] = {
354795,
},
["Osselets divinatoires blafards"] = {
354797,
},
["Cage scellée par la domination"] = {
354804,
},
["Abri de la faille de l’Antre"] = {
354807,
},
["Lumière prismatique"] = {
354808,
},
["Rapidité renforcée"] = {
354809,
354810,
354811,
},
["Mirage de diversion : lenteur"] = {
354812,
},
["Transformation en ancien"] = {
354816,
},
["Transformation en liche"] = {
354822,
},
["Graine de prolifération"] = {
354823,
},
["Tenir la boîte aux mille tours"] = {
354828,
},
["[DNT] Picked Up"] = {
354833,
},
["[DNT] Screen Effect"] = {
354834,
},
["[DNT] Note Break"] = {
354836,
},
["Clarté résonnante"] = {
354837,
364925,
381622,
},
["Voilé par la faille"] = {
354840,
355763,
},
["Traverser le voile"] = {
354841,
},
["Extraction de la faille"] = {
354842,
},
["Bagarreur endurant"] = {
354843,
354844,
354845,
354847,
},
["Repousser 500 - charge"] = {
354846,
},
["La boîte aux mille tours"] = {
354850,
},
["[DNT] Cancel Ride"] = {
354855,
},
["[DNT] Any Identity"] = {
354856,
},
["Rayon de vigilance"] = {
354858,
},
["[DNT] Kneel and Guard Stand"] = {
354861,
},
["Une brèche dans l’armure"] = {
354868,
},
["[DNT] Summon Ooz"] = {
354869,
354871,
},
["Traversée de la faille"] = {
354870,
},
["Explosion de plante-torche du veilleur"] = {
354872,
354884,
},
["Explosion d’endeuillée"] = {
354873,
354882,
},
["[DNT] Threaten Steward"] = {
354874,
354891,
},
["Explosion de belle-de-l’aube"] = {
354875,
354881,
},
["Diriger Limus"] = {
354876,
},
["Explosion de courgineuse"] = {
354877,
354880,
},
["Réparation de téléporteur"] = {
354878,
356547,
},
["Limus"] = {
354879,
},
["Faille du chaos : ombre"] = {
354883,
},
["Zone de bouton d’action supplémentaire"] = {
354886,
},
["Laisse d’anima"] = {
354888,
355184,
},
["Couronne d’ombre"] = {
354892,
},
["Flotte comme un papillon"] = {
354897,
},
["Hache enflammée"] = {
354898,
354899,
},
["Glyphe de désintégration"] = {
354932,
355020,
},
["Éclats algides"] = {
354933,
354934,
354935,
},
["Barrage de comètes"] = {
354936,
354937,
354938,
},
["Explosion de la porte du bureau de tri"] = {
354939,
},
["[DNT] Vignette Elevator Up"] = {
354963,
},
["Affinité runique"] = {
354964,
357113,
},
["Portail vers un lieu indéterminé"] = {
354972,
354973,
354974,
354975,
354976,
354977,
354978,
354979,
354980,
354981,
354982,
354983,
354984,
354985,
354986,
354987,
354988,
354989,
354990,
354991,
354992,
354993,
354994,
354995,
354996,
354997,
354998,
354999,
355000,
355001,
355002,
355003,
355004,
355005,
355006,
355007,
355008,
355009,
355010,
355011,
355012,
355013,
},
["Destin sectionné"] = {
355014,
},
["Stealth and Invisibility Detection with Circle 1.0 [DNT]"] = {
355015,
},
["Stealth and Invisibility Detection with Circle 4.2 [DNT]"] = {
355016,
},
["[DNT] Shuriken Blitz Visuals"] = {
355018,
355019,
},
["[DNT] Aura Stun Upper With FX"] = {
355021,
},
["Suivi de quête Spore de Marasmius"] = {
355022,
},
["Étincelle de clairvoyance"] = {
355023,
355044,
377099,
},
["Prévention des dégâts de chute"] = {
355024,
},
["Suivi de quête Ella"] = {
355027,
},
["Quest Tracker ELGU - 007"] = {
355029,
},
["Suivi de quête Kiaranyka"] = {
355030,
},
["Suivi de quête Kinessa le Spongieux"] = {
355032,
},
["Suivi de quête Ryuja Foudrepoing"] = {
355039,
},
["Suivi de quête Lassik Courbéchine"] = {
355041,
},
["Suivi de quête Fermain"] = {
355043,
},
["Perce-coque"] = {
355048,
},
["Cri de Mrrggllrrgg"] = {
355057,
},
["Suppression auditive"] = {
355065,
355068,
},
["Concentration du gardien"] = {
355071,
},
["Explosion de douleur"] = {
355072,
},
["Agonie déchirante"] = {
355074,
355077,
356050,
},
["Credits 01"] = {
355076,
},
["Credits 02"] = {
355079,
},
["Credits 03"] = {
355081,
},
["Belle plume de rasaile"] = {
355085,
},
["Plume perçante"] = {
355087,
},
["Teleport: Mirror to Maw [DNT]"] = {
355089,
},
["Égide de ténèbres"] = {
355090,
},
["[DNT] Create Spike Grid"] = {
355097,
},
["Résonance divine"] = {
355098,
355455,
356890,
364724,
367662,
384027,
384028,
384029,
384030,
386730,
386731,
386732,
386738,
387893,
387895,
387896,
1266308,
},
["Martelet de dévotion"] = {
355099,
364719,
367664,
},
["Saisons d’abondance"] = {
355100,
355949,
364715,
367665,
},
["Dissémination de fleurs"] = {
355101,
},
["Dissémination de fleurs parfumées"] = {
355102,
355161,
},
["flower dummy spell [DNT]"] = {
355103,
},
["[DNT] Spikes Despawn"] = {
355106,
},
["[DNT] Spike Pattern Start"] = {
355108,
},
["[DNT] Spikes Up Anim"] = {
355109,
},
["[DNT] Spike Up Anim"] = {
355111,
355528,
355529,
355530,
},
["Barre d’énergie de Zo’phex"] = {
355115,
},
["Bond mrrggrrglrrlr"] = {
355118,
355121,
},
["Annuler l’invocation de Kyrian"] = {
355120,
},
["Sentinel Creature Visuals"] = {
355122,
},
["Bâton-poisson revigorant"] = {
355132,
},
["Frappe ruée"] = {
355134,
355186,
},
["Puissance écrasante"] = {
355135,
},
["Pillard efficace"] = {
355141,
355146,
355149,
356366,
356370,
356455,
},
["Limite de la zone de combat"] = {
355142,
355143,
355144,
},
["Revitalisation poissonneuse"] = {
355147,
},
["Clouage"] = {
355153,
356942,
356943,
},
["[DNT] So'leah Power Play"] = {
355156,
358961,
359002,
},
["[DNT] Rededication"] = {
355158,
355160,
},
["Statue en pierre poreuse"] = {
355159,
355187,
},
["Disséminer des fleurs"] = {
355162,
355164,
355200,
},
["Cancel Override Aura"] = {
355168,
},
["Combattante val’kyr digne"] = {
355170,
},
["[DNT] REUSE ME [MTMM]"] = {
355171,
},
["Statue en pierre ombrée"] = {
355175,
355189,
},
["Secouriste"] = {
355176,
},
["Linceul de ménage"] = {
355183,
},
["Nid tombé"] = {
355185,
},
["Teleport: Mirror to Sinfall [DNT]"] = {
355190,
},
["Test Weather"] = {
355196,
},
["Transport de fleurs"] = {
355197,
},
["Transport d’huiles rituelles faë"] = {
355198,
},
["Transport d’encens faë"] = {
355199,
},
["Cancel flower carrying Aura"] = {
355201,
},
["Traversée vers l’Antre"] = {
355204,
},
["Placer l’huile"] = {
355205,
},
["Annuler le transport des huiles"] = {
355206,
},
["Cessation des hostilités"] = {
355207,
},
["Sort invoqué de sauvetage draconique"] = {
355208,
},
["Teleport: Gateway to Maw [DNT]"] = {
355209,
},
["Gateway: Maw Visuals [DNT]"] = {
355210,
},
["Teleport: Gateway to Elysian Hold [DNT]"] = {
355211,
},
["Jouet pour familier insaisissable"] = {
355215,
355271,
355354,
},
["Send Event: Fly to Necropolis [DNT]"] = {
355217,
},
["Renforcement : fidèle de Klontzas"] = {
355220,
355237,
355239,
363216,
363217,
},
["Drain de consommation"] = {
355222,
355247,
},
["Summon Maw Boss  (DNT)"] = {
355223,
},
["Esprit de subjugation mineure"] = {
355224,
},
["Essence de subjugation mineure"] = {
355226,
},
["Arm Walk Anim Replacement"] = {
355229,
},
["Âme de subjugation mineure"] = {
355230,
},
["Dédain et ire"] = {
355232,
},
["Poisson-globe versatile"] = {
355234,
355420,
},
["Annihilation dédaigneuse"] = {
355246,
},
["Ami"] = {
355248,
},
["Tormentors EOTJ Trigger"] = {
355253,
},
["[DNT] Portal Teleport Tazavesh"] = {
355260,
357783,
},
["Haut fait prêt"] = {
355266,
},
["Choc postal"] = {
355267,
355268,
},
["Cache découverte"] = {
355279,
355286,
355292,
},
["[DNT] Portal Network Area Trigger Aura"] = {
355285,
},
["Invocation de sauvetage draconique"] = {
355287,
},
["Chaînes de maîtrise"] = {
355296,
},
["Devoir éternel"] = {
355298,
356511,
356526,
356535,
359045,
},
["Explosion en chaîne"] = {
355299,
355300,
355302,
366818,
366821,
},
["Relique des terres gelées"] = {
355301,
},
["Appel du seigneur du gel"] = {
355303,
},
["Félin spectral"] = {
355304,
356134,
356140,
358247,
358716,
},
["Anticipation effrontée"] = {
355305,
355984,
355985,
},
["Réécrire le destin"] = {
355309,
357247,
357252,
357581,
357629,
358715,
368205,
368206,
},
["Annuler le transport de l’encens"] = {
355310,
},
["REUSE ME - UNUSED SPELL"] = {
355311,
},
["Nécromancie interdite"] = {
355312,
356212,
356213,
1232556,
},
["Glande oculaire titanesque"] = {
355313,
},
["Égide d’Annhylde"] = {
355316,
358712,
359152,
},
["[DND] Exit Vehicle - 01 - Update Zone Auras, Phase Shift, Combat Removal"] = {
355317,
357964,
},
["Une voix dans les ténèbres"] = {
355319,
357184,
357237,
357249,
357491,
357493,
357494,
357569,
357577,
},
["Logique de canon-sablier d"] = {
355320,
},
["Tourment obscurci"] = {
355321,
356326,
356334,
},
["Canons-sabliers"] = {
355322,
},
["Carafe des hurlements infinis"] = {
355323,
},
["Fragment de ruine du tourmenteur"] = {
355324,
},
["RP Exclusion Aura"] = {
355325,
},
["Cancel RP Exclusion Aura"] = {
355326,
},
["Étau âmébène"] = {
355327,
357558,
},
["Matrice de défense réactive"] = {
355329,
356813,
356857,
356868,
},
["Stonewright RP Exclusion Aura"] = {
355330,
},
["Amplificateur de fusion récupéré"] = {
355333,
},
["Cancel Stonewright RP Exclusion Aura"] = {
355334,
},
["LJS test"] = {
355337,
},
["[DNT] Make Player a Vehicle"] = {
355340,
},
["[DNT] Visuals"] = {
355342,
},
["[DNT] Instrument Periodic Check Self"] = {
355343,
},
["[DNT] Teleport Home"] = {
355344,
},
["Faille d’essence"] = {
355349,
355350,
355351,
355353,
355355,
366326,
366328,
366329,
},
["Énergie titanesque"] = {
355356,
381820,
381826,
381838,
381865,
385707,
404440,
},
["Ready for Finale [DNT]"] = {
355359,
},
["Réaction runique"] = {
355360,
356796,
},
["Force surpuissante"] = {
355361,
355362,
355364,
},
["[DNT] Combat Phase"] = {
355372,
417425,
424857,
},
["Appareil photo P.R.O.F.I.L. récupéré"] = {
355379,
355382,
},
["Annuler appareil photo P.R.O.F.I.L."] = {
355384,
},
["[DNT] Tazavesh Portal Gossip Selector: Mailroom"] = {
355385,
},
["Effondrement d’essence"] = {
355393,
355394,
355395,
355396,
},
["[DNT] Kalisthene Name Change"] = {
355401,
355402,
},
["[DNT] Teleport to Seat of the Archon"] = {
355403,
},
["[DNT] Kill Credit: Ceremony Attended"] = {
355404,
},
["[DNT] Play RTC: BPA - Bastion Paragon Adrestes"] = {
355405,
},
["Vol renforcé"] = {
355408,
356167,
1285035,
1285037,
1285040,
},
["[DNT] Tutorial Message"] = {
355409,
384698,
},
["[DNT] Remove Crowd Meter"] = {
355410,
},
["[DNT] Tazavesh Portal Gossip Selector: Speakeasy"] = {
355411,
},
["[DNT] Tazavesh Portal Gossip Selector: Elevator"] = {
355412,
},
["[DNT] Tazavesh Portal Gossip Selector: Menagerie"] = {
355413,
},
["[DNT] Tazavesh Portal Gossip Selector: So'leah"] = {
355414,
},
["Cuir hérissé"] = {
355415,
355416,
356444,
356445,
},
["Empower Area (9.1 ch6 Ritual) [DNT]"] = {
355421,
},
["Night Warrior Ritual Beams [ DNT]"] = {
355424,
355523,
357482,
357483,
357656,
},
["Rapidité de l’âme"] = {
355425,
358686,
358991,
},
["Flash photo !"] = {
355427,
},
["Menottes antreliges"] = {
355428,
355441,
357843,
},
["Martèlement des marées"] = {
355429,
},
["Étincelle exterminatrice"] = {
355437,
355438,
355439,
355440,
356479,
},
["Frappe guérisseuse"] = {
355444,
355445,
},
["Braises irradiantes"] = {
355447,
364722,
367663,
},
["Play RTC Scene [DNT]"] = {
355448,
},
["Disparition de la reine de l’hiver"] = {
355452,
389586,
},
["Fantasme revigorant"] = {
355457,
},
["Ignorer le chapitre 2 de la congrégation - Tourment"] = {
355460,
},
["Yeux du reliquaire"] = {
355462,
359210,
359211,
},
["Javelot spectral"] = {
355467,
},
["Maw Rift (DNT)"] = {
355468,
},
["Mines étourdissantes"] = {
355473,
355474,
355475,
355476,
1244211,
1244212,
},
["Puissant coup de pied"] = {
355477,
},
["Message urgent de Sylvarden"] = {
355481,
355482,
355483,
355484,
355497,
355498,
},
["Âmes endurcies"] = {
355485,
},
["Maîtrise renforcée"] = {
355486,
},
["Arsenal"] = {
355493,
},
["Credit - Worthy Val'kyr Chosen [DNT]"] = {
355494,
},
["Belle chute"] = {
355499,
355503,
},
["Barrière de lumière foudroyante"] = {
355500,
355501,
355502,
},
["Chaînes en ombre-acier"] = {
355504,
355505,
355506,
355518,
355524,
356847,
357721,
357740,
},
["Battling EOTJ (DNT)"] = {
355510,
},
["Tampon de réorientation"] = {
355511,
355572,
355601,
355604,
355607,
355672,
},
["Cancel Everything [DNT]"] = {
355512,
368807,
368808,
419155,
463682,
1217968,
1218484,
1240762,
1245859,
1254255,
1255684,
1256895,
1256922,
1279797,
1282506,
1282774,
},
["Protocole de suppression : 6"] = {
355513,
355514,
355515,
355516,
355517,
355679,
},
["Ignorer les quêtes de progression de l’histoire de Tourment"] = {
355519,
},
["Forger une arme"] = {
355525,
358922,
359081,
359201,
457664,
},
["Sauter à l’étage"] = {
355533,
359091,
359099,
},
["Braises d’ombre-acier"] = {
355534,
355535,
357716,
357755,
357936,
359116,
},
["Invocation d’une horreur en ombre-acier"] = {
355536,
},
["Bouclier-bombe"] = {
355538,
355539,
},
["Frappe putride"] = {
355542,
},
["Matrice d’interpellation"] = {
355543,
355557,
355565,
},
["Caveau des Secrets"] = {
355547,
},
["Immolation chaotique"] = {
355548,
418578,
418582,
},
["Ping Kyrian"] = {
355549,
},
["Annulation du caveau des Secrets"] = {
355552,
},
["Cieux obscurcis"] = {
355560,
},
["Essaim endormi"] = {
355562,
355563,
355564,
358802,
},
["Langueur déconcentrée"] = {
355566,
},
["Équinoxe"] = {
355567,
},
["Hache crucifix"] = {
355568,
355571,
355573,
356459,
359034,
},
["Travail de précision"] = {
355569,
},
["Sort d’apparition de lieutenant de l’Antre"] = {
355570,
},
["Maw Lieutenant A Interact Condition Aura"] = {
355574,
},
["Ignorer le chapitre 3 de la congrégation - Contemplation des ténèbres"] = {
355576,
},
["Totem de champ statique"] = {
355580,
},
["Plume oubliée"] = {
355582,
},
["[DNT] Duel Sequence"] = {
355593,
},
["Caveaux Impitoyables"] = {
355600,
},
["Amplification de fusion"] = {
355605,
},
["Annuler les pouvoirs d’anima"] = {
355606,
},
["Placement d’œuf"] = {
355610,
355612,
},
["Œuf placé"] = {
355611,
},
["Allonge insoutenable"] = {
355613,
},
["Porter des reliques"] = {
355616,
},
["Explosion de relique"] = {
355617,
355618,
},
["Frappe d’azur"] = {
355627,
362969,
430844,
1237211,
},
["Voile éolien"] = {
355630,
355634,
},
["Champ du phalangiste"] = {
355640,
},
["Scintiller"] = {
355641,
1231309,
},
["Salve hyperluminique"] = {
355642,
355643,
355644,
366938,
},
["Lance de choc"] = {
355645,
},
["Chaîne du coffre-fort de Zovaal"] = {
355647,
355650,
355651,
355661,
355671,
355685,
355687,
355750,
355751,
356113,
398098,
},
["Auction Rename Spawn Spell"] = {
355662,
},
["Croquenots inamovibles en fer"] = {
355665,
},
["Entrée dans la faille"] = {
355666,
},
["Sandales assurées"] = {
355667,
},
["Invocation d’un rasaile"] = {
355669,
},
["Rapière d’entraînement"] = {
355677,
},
["Cri d’outrefaille"] = {
355682,
},
["[DND] Exit Vehicle - 02 - Teleport"] = {
355684,
357966,
},
["Exit the Rift [DNT]"] = {
355692,
},
["Assaut de précision"] = {
355693,
355730,
355744,
},
["Nuage de cendres urticantes"] = {
355694,
355770,
356606,
},
["Coup de rasoir"] = {
355697,
},
["Présence glaçante"] = {
355710,
355711,
375825,
382036,
396207,
396212,
},
["Éclat de Bek"] = {
355721,
},
["Éclat de Jas"] = {
355731,
},
["Âme fondue"] = {
355732,
},
["Éclat de Rev"] = {
355739,
},
["Éclat de Cor"] = {
355741,
},
["Éclat de Kyr"] = {
355743,
},
["Éclat de Tel"] = {
355748,
},
["Assujettissement runique"] = {
355752,
},
["Éclat de Dyz"] = {
355755,
},
["Éclat d’Oth"] = {
355757,
},
["Détruire la statue"] = {
355758,
},
["Boîte de chaînes cliquetantes"] = {
355760,
},
["Éclat de Zed"] = {
355766,
},
["[DNT] Teleport to Elysian Hold"] = {
355777,
},
["Faux à double lame"] = {
355778,
355787,
355788,
356461,
359036,
},
["Force multipliée"] = {
355783,
},
["[DNT] Send Event <Points> On Enter Combat"] = {
355784,
},
["Armure noircie"] = {
355786,
358988,
},
["Yeux de la faille"] = {
355795,
},
["Heurt de faille"] = {
355799,
},
["Torture dévastatrice"] = {
355805,
},
["[DNT] Counter"] = {
355807,
355818,
458396,
},
["[DNT] Death Gate Visual"] = {
355809,
},
["Jaillissement résiduel"] = {
355810,
},
["Certitude"] = {
355812,
355813,
355815,
},
["Test Random Conversations (DNT)"] = {
355816,
},
["Jaillissement incontrôlé"] = {
355820,
},
["Embuscade de dévoreur"] = {
355824,
},
["[DNT] Rapier Override"] = {
355837,
},
["Dead Drop Quest Cleanup"] = {
355852,
},
["Enclume solide de Daschla"] = {
355854,
},
["Stage 2 Started [DNT]"] = {
355856,
},
["Stage 3 Started [DNT]"] = {
355857,
},
["[DNT] Perfect Repost"] = {
355863,
},
["Résolution de Krelva"] = {
355864,
},
["[DNT] Repost Cover"] = {
355865,
},
["Invocation de laquais"] = {
355870,
356106,
356619,
},
["[DNT] Ping: Site Au Event Start"] = {
355871,
},
["Martelet de gardien"] = {
355872,
},
["[DNT] Perfect Lunge"] = {
355873,
},
["[DNT] Lunge Cover"] = {
355874,
},
["Sacrifier le laquais"] = {
355876,
},
["Joute du messager"] = {
355881,
},
["Sacrifier"] = {
355882,
355883,
355932,
355937,
355942,
355944,
355957,
355958,
},
["Porte des caveaux Impitoyables ouverte"] = {
355884,
},
["Anims: ReadyUnarmed-> FlyReadyUnarmed"] = {
355885,
},
["Regard d’agonie"] = {
355886,
364827,
},
["Bâton de lumière opaque"] = {
355888,
355889,
355963,
355964,
},
["Massacre flamboyant"] = {
355890,
355892,
364825,
},
["[DNT] Teleport Out"] = {
355895,
},
["Amélioration métallurgique"] = {
355896,
},
["Ombre intérieure"] = {
355898,
},
["Grenade disruptive"] = {
355899,
355900,
355902,
355903,
355969,
355970,
355971,
355974,
364443,
364444,
364445,
1236971,
1236981,
1240577,
1240579,
1240581,
},
["Source de tourment"] = {
355907,
355908,
355910,
},
["Embuscade nérubienne"] = {
355912,
355933,
},
["Glyphe d’entrave"] = {
355915,
},
["Édit de moissonneur"] = {
355920,
443549,
451055,
451991,
},
["Tempête de la porte-douleur"] = {
355928,
355929,
355931,
},
["Brûlure d’étincelle"] = {
355930,
},
["Barrière de lumière opaque"] = {
355934,
364422,
366185,
366186,
},
["Souffle onirique"] = {
355936,
355941,
363922,
376788,
382614,
400943,
423808,
},
["Bond trembleterre"] = {
355938,
355981,
},
["Interrogatoire dévastateur"] = {
355939,
},
["Sphère de l’Antre explosive"] = {
355947,
},
["Boulet et chaîne personnels"] = {
355953,
355954,
355955,
355967,
},
["Malfaisance"] = {
355960,
355962,
355968,
},
["Malfaisance persistante"] = {
355965,
},
["Imprégnation mortevue"] = {
355975,
358548,
358549,
},
["Orbes imprégnés par l’Antre"] = {
355976,
355977,
355978,
355979,
},
["Bouclier réfracteur"] = {
355980,
356549,
},
["[DNT] Expelling Force"] = {
355983,
},
["Explosion miroitante"] = {
355986,
},
["[DNT] Credit: O'ara"] = {
355988,
},
["Ping - Zovaal's Vault"] = {
355990,
},
["Serment démoniaque"] = {
355996,
364826,
},
["Faisceau segmenteur"] = {
355998,
356001,
356003,
356011,
},
["Cutter Beam Creature Visual"] = {
356000,
},
["Faire signe à Rénathal"] = {
356002,
},
["Surcharge d’artéfact"] = {
356006,
356007,
356008,
356012,
356146,
},
["Fléchettes tranquillisantes"] = {
356015,
356016,
},
["Orbe de terreur"] = {
356022,
356023,
},
["Déflagration fatale"] = {
356025,
356026,
356027,
356028,
},
["Delay: Cleanup Spawns [DNT]"] = {
356034,
},
["Bris d’âme"] = {
356035,
},
["[DND] Make Cat Go"] = {
356036,
356038,
},
["[DND] Make Cat Go 3"] = {
356040,
},
["RP Chat Bubble on Shandris"] = {
356045,
},
["[DNT] Devourer Beam"] = {
356048,
},
["Repairing [DNT]"] = {
356049,
},
["Flaire-espion"] = {
356054,
},
["Shandris/Tyrande RP Heard"] = {
356055,
},
["Cosmetic Shopping!"] = {
356056,
356057,
356058,
356059,
356060,
356061,
},
["Lance cœur-vrai"] = {
356062,
356552,
356553,
358878,
},
["[DNT] Ping: Run to Cradle Door"] = {
356069,
},
["Appel de l’ombre"] = {
356071,
356072,
},
["Bombardement explosif"] = {
356078,
356080,
356081,
},
["[DNT] Pre-trash highlight"] = {
356079,
},
["[DNT] Start Recipe Convo"] = {
356082,
},
["[DNT] Credit: Information Found"] = {
356083,
},
["Lumière et ombre intérieures"] = {
356085,
},
["Spawn Enemy [DNT]"] = {
356086,
356681,
},
["Summon Enemy [DNT]"] = {
356087,
356682,
},
["Broker Energy Shield Cosmetic"] = {
356089,
},
["Threat Neutralization Stalker Cosmetics"] = {
356091,
},
["Munitions corrompues"] = {
356094,
356095,
356096,
356097,
356123,
},
["Frappe au sol lourde"] = {
356099,
},
["Threat Neutralization Empty Dummy"] = {
356102,
},
["Laquais dispensables"] = {
356104,
},
["Déstabilisation de laquais"] = {
356107,
},
["Explosion de laquais"] = {
356108,
},
["Compagnon draconique"] = {
356114,
359744,
359791,
359973,
360324,
360325,
},
["[DNT] Hub RP"] = {
356116,
},
["[DNT] Cancel Hub RP"] = {
356117,
},
["Instrument Being Played [DNT]"] = {
356118,
},
["Play Harp [DNT]"] = {
356119,
},
["Play Drum [DNT]"] = {
356120,
},
["Play Horn [DNT]"] = {
356121,
},
["Jouer de la musique"] = {
356122,
},
["RPT - Intégrer la congrégation des Nécro-seigneurs"] = {
356124,
},
["RPT - Intégrer la congrégation des Venthyrs"] = {
356126,
},
["RPT - Intégrer la congrégation des Kyrians"] = {
356127,
},
["RPT - Intégrer la congrégation des Faë nocturnes"] = {
356128,
},
["Attiré"] = {
356129,
},
["Wilderling Chains [DNT]"] = {
356131,
},
["Super cuvée"] = {
356133,
},
["Toucher spectral"] = {
356136,
356143,
356184,
},
["Dressage de lycodrac"] = {
356137,
},
["Renforcement de lance"] = {
356139,
},
["Phase 2 Trigger Hardmode"] = {
356144,
},
["Phase 3 Trigger Hardmode"] = {
356145,
},
["[DND] Clone Player"] = {
356147,
357980,
412432,
469067,
1282515,
},
["Need [DNT]"] = {
356148,
},
["[DND] Clone Player Hit by Spin"] = {
356149,
},
["Ignorer les quêtes de progression de l’histoire de Tourment - alternative"] = {
356150,
},
["Roll For Relic Drop (DNT)"] = {
356152,
359109,
},
["Progress [DNT]"] = {
356153,
416763,
},
["RP Chat Bubble on Darion"] = {
356155,
},
["Mograines RP Heard"] = {
356156,
},
["Frappe profanatrice"] = {
356158,
356159,
356160,
356183,
365685,
365686,
},
["[DND] Exit Vehicle - 03 - Player Clone Clean Up"] = {
356161,
357984,
},
["Hot Streak [DNT]"] = {
356166,
},
["Remove 1 Stack: Progress (Ping Clones+Summon) [DNT]"] = {
356168,
},
["Rugissement accablant"] = {
356169,
},
["Game Won: Ping Summons [DNT]"] = {
356170,
},
["Give Need to Self + Emote (JDA)"] = {
356171,
358262,
},
["Need: Ping Summons (Including Clones) [DNT]"] = {
356172,
},
["Speed Boost [DNT]"] = {
356173,
1292076,
},
["Rare 19: Loot [DNT]"] = {
356175,
},
["End Game [DNT]"] = {
356176,
358281,
406140,
},
["Start Escort [DNT]"] = {
356177,
},
["Send Local Event: Spawn Attackers [DNT]"] = {
356180,
},
["Atroce supplice"] = {
356181,
},
["Portail de faille"] = {
356182,
356196,
356197,
356497,
},
["Find Relic Gorgers (DNT)"] = {
356185,
},
["[DND] Gurgl Becomes Personal Clone"] = {
356187,
},
["Find Relic Holders (DNT)"] = {
356189,
},
["Puissantes potions de Popo"] = {
356190,
},
["Potion de Popo"] = {
356192,
356193,
},
["Conversation In Progress [DNT]"] = {
356194,
1277710,
},
["Conversation Ended [DNT]"] = {
356195,
},
["Anneau de duplicité"] = {
356199,
356202,
357741,
},
["[DND] Stringfellowe Personal Despawn"] = {
356201,
},
["[DND] Stringfellowe Trigger"] = {
356209,
356211,
},
["RP Chat Bubble on Astarii"] = {
356210,
},
["[DNT] Kill Credit: Defended"] = {
356217,
},
["Summon Enemy Check (DNT)"] = {
356219,
},
["[DNT] Emeni Ping"] = {
356220,
},
["Tyrande/Astarii RP Heard"] = {
356222,
},
["[DNT] From Emeni Ping"] = {
356223,
},
["Summon Invading Scavenger"] = {
356224,
},
["Chasse aux stygies"] = {
356226,
},
["[DNT] Under the Illusion RTC"] = {
356227,
},
["Invocation d’un acarus envahissant"] = {
356228,
},
["Runes korthiennes anciennes"] = {
356229,
},
["Invocation d’une horreur envahissante"] = {
356230,
},
["Invocation d’une ombre envahissante"] = {
356232,
357885,
},
["[DNT] RTC Complete"] = {
356233,
356893,
376400,
},
["Entaille d’outre-tombe"] = {
356236,
},
["Extraction de brandon d’âme"] = {
356237,
356243,
356244,
},
["Enchaînement nécrotique"] = {
356238,
},
["Facette d’emplacement sacrâme"] = {
356242,
},
["DNT - Shards of Domination - Tuning Buff"] = {
356245,
},
["Notification"] = {
356246,
356432,
},
["Incendier l’âme"] = {
356247,
},
["Intermédiaire de l’Au-delà"] = {
356248,
},
["Cellule de confinement hyperluminique"] = {
356251,
356560,
357798,
465119,
},
["[DNT] Broker Dungeon - Speakeasy - Enable AMB Sound"] = {
356252,
},
["Affroptères"] = {
356253,
356440,
356447,
356685,
},
["Chambre de confinement hyperspatiale"] = {
356256,
},
["Givreglace"] = {
356257,
},
["Antrefusion"] = {
356261,
},
["Porter un cadavre"] = {
356266,
356363,
},
["Cosmetic Combat"] = {
356267,
356268,
},
["Find Rifts (DNT)"] = {
356269,
},
["Aura Removed: Cover [DNT]"] = {
356270,
},
["Intermédiaire focalisé"] = {
356271,
356275,
356278,
356286,
356293,
356601,
356602,
358314,
358315,
358316,
366176,
366177,
366178,
},
["Corpse Pile Visuals [DNT]"] = {
356272,
},
["Corpse Pile Counter [DNT]"] = {
356273,
},
["Copie des armes"] = {
356274,
433128,
1264619,
},
["Âme déchiquetée"] = {
356276,
356281,
357785,
357788,
},
["Throw Corpse on Heap [DNT]"] = {
356279,
356371,
},
["Vigilance de compagnon draconique"] = {
356280,
},
["Throw Corpse on Ground [DNT]"] = {
356283,
},
["Ruse du changelin"] = {
356284,
356322,
},
["Agiter un délicieux champignantre"] = {
356287,
},
["[DNT] Summon Gurney"] = {
356288,
356289,
},
["[DNT] Summon Hipokos"] = {
356290,
356291,
},
["Renvoyer le chat"] = {
356294,
},
["Assaut calculé"] = {
356295,
356600,
366175,
},
["Cœur dégelé"] = {
356296,
},
["Kill Credit: Rare"] = {
356301,
359320,
365264,
},
["Éradiquer"] = {
356302,
411755,
1225826,
1225827,
1226033,
1239524,
1245707,
1245711,
1245722,
1245723,
1245724,
1245726,
1245743,
1279200,
},
["Rempart de lumière opaque"] = {
356304,
},
["Éruption hyperluminique"] = {
356308,
},
["[DND] Speedy IV Transformation - Summon Vehicle"] = {
356311,
},
["[DND] Speedy IV Transformation - Summon Clone"] = {
356312,
},
["Trait éprouvant"] = {
356313,
},
["[DND] Abandon Quest"] = {
356315,
},
["Promenade amicale"] = {
356316,
},
["Fers regrettablement insuffisants"] = {
356318,
356323,
},
["Sort d’apparition à renommer"] = {
356319,
},
["Glyphe d’entrave renforcé"] = {
356324,
356537,
},
["Draka and Thrall RP Heard"] = {
356325,
},
["Toucher décapant"] = {
356329,
},
["[DNT] Ping: Cave Found"] = {
356330,
},
["Nourrir le sombres-griffes"] = {
356331,
},
["Find Relic Caches (DNT)"] = {
356333,
357883,
},
["Invocation de Gurgl"] = {
356338,
},
["Héros de Gurgl"] = {
356339,
},
["Hold Torch (Necro)"] = {
356341,
},
["Éclat d’annihilation"] = {
356342,
356344,
364936,
},
["Porter M. Bigglesworth"] = {
356347,
},
["Kill Credit: Key [DNT]"] = {
356348,
},
["Synchronisation sensorielle"] = {
356354,
},
["État du transport de M. Bigglesworth"] = {
356355,
},
["Section par l’épée"] = {
356357,
356360,
},
["Défense sanguine"] = {
356359,
356361,
356365,
},
["Sacoche d’âme moribonde"] = {
356362,
356369,
364935,
},
["Écho de la mort"] = {
356367,
},
["Fragments de la ramure ancestrale"] = {
356375,
364742,
},
["[DNT] Start a Performance"] = {
356380,
},
["Colère amalgamée"] = {
356385,
},
["Griffes de Sath’zuul"] = {
356389,
356394,
},
["Ordre exsangue"] = {
356390,
356418,
356466,
356467,
358364,
364916,
},
["Mot de l’ombre : Manipulation"] = {
356392,
357028,
364914,
},
["Fureur sanguine"] = {
356393,
},
["Harmonie des sphères"] = {
356395,
364913,
},
["Fruits mixés"] = {
356397,
356401,
356402,
},
["Jaina and Uther RP Heard"] = {
356398,
},
["RP Chat Bubble on Uther"] = {
356399,
},
["[DNT] Cosmetic Wait"] = {
356400,
},
["Lancer de fruit"] = {
356403,
425115,
},
["On EOTJ Battle Platform (DNT)"] = {
356409,
},
["FX Test Decal"] = {
356410,
},
["Line Attack Reverse Cast Dummy"] = {
356412,
},
["[DNT] Weapon Picker"] = {
356416,
},
["Moulin’ex"] = {
356417,
},
["Juger une âme"] = {
356419,
356420,
356421,
},
["[DNT] Emanating Heat Rez Check"] = {
356423,
},
["Diffusion de chaleur"] = {
356424,
},
["Résurrection de chien du magma"] = {
356425,
},
["RP Chat Bubble on Thrall"] = {
356429,
},
["Trait impie"] = {
356431,
358543,
358544,
},
["Explosion sidérale"] = {
356433,
356468,
356474,
356517,
356527,
356536,
358124,
358134,
405389,
406430,
421072,
1254384,
},
["Convoi des congrégations"] = {
356434,
356435,
},
["Viande mixée"] = {
356436,
356437,
356438,
},
["Lancer de tentacule"] = {
356439,
},
["Tempête de bec"] = {
356448,
356449,
},
["Bourdon d’harmonie"] = {
356451,
},
["[DNT] Broker Disc Mount"] = {
356462,
},
["Provocation de groupe"] = {
356469,
},
["Morsure du froid"] = {
356470,
},
["[DNT] Ping Quest Complete"] = {
356477,
},
["Légume pourri"] = {
356480,
356481,
},
["Dead: Hide Outline [DNT]"] = {
356483,
391246,
391255,
},
["Jouets mixés"] = {
356484,
356485,
356486,
},
["Lancer de jouet"] = {
356487,
},
["Histoire de Sergent"] = {
356488,
},
["Remettre le chat"] = {
356489,
356491,
},
["Bâtons lumineux mixés"] = {
356493,
356494,
356495,
},
["Lancer de bâton lumineux"] = {
356496,
},
["Mutilateur enragé"] = {
356501,
},
["Bourdon de foi"] = {
356505,
},
["Marchand de sable"] = {
356506,
356507,
356508,
},
["Impression chaotique"] = {
356510,
},
["Éclatement funeste"] = {
356512,
356518,
},
["Imposteur"] = {
356516,
356519,
356524,
},
["Blessures nécrotiques"] = {
356520,
},
["9.1  Maw Assault - Bastion - Quest \"Saved By the Bell\" - Visible Interact Sparkles - West  (MDE)"] = {
356529,
},
["Affrelié"] = {
356530,
356538,
356540,
356541,
356542,
356640,
},
["9.1  Maw Assault - Bastion - Quest \"Saved By the Bell\" - Visible Interact Sparkles - South (MDE)"] = {
356531,
},
["Masque directif"] = {
356532,
},
["Protection des affres"] = {
356533,
},
["9.1  Maw Assault - Bastion - Quest \"Saved By the Bell\" - Visible Interact Sparkles - East (MDE)"] = {
356534,
},
["[DNT] Anima Drop Target"] = {
356543,
},
["Blessures nécrotiques : soins"] = {
356544,
},
["Déployer de l’anima"] = {
356545,
356546,
},
["Impulsion irradiante"] = {
356548,
},
["Technique de champion"] = {
356550,
},
["[DNT] Send Event 78761 On Enter Combat"] = {
356551,
},
["[DNT] Drop Quest Complete?"] = {
356554,
},
["[DNT] Temporal Dragon Spawn In VFX"] = {
356556,
356557,
356558,
},
["Renvoyé !"] = {
356559,
357799,
},
["Inspecter l’œuf"] = {
356561,
},
["Entraves de malédiction"] = {
356565,
356566,
356567,
356568,
},
["Torturé"] = {
356569,
358992,
},
["[DNT] Aura Vendor AreaTrigger"] = {
356570,
356574,
356575,
359442,
},
["[DNT] Ping: Place Animate Cores"] = {
356572,
},
["Sujet : Chachi l’Artiste"] = {
356577,
},
["Sujet : Madame Iza"] = {
356578,
},
["Sujet : Lucia"] = {
356579,
},
["Sujet : Hermeste"] = {
356580,
},
["Sujet :Cromas le Mystique"] = {
356581,
},
["Sujet : guide spirituelle aurique"] = {
356582,
},
["Sujet : Sulanoom"] = {
356583,
},
["Sujet : Elwyn"] = {
356584,
},
["Sujet : Yanlar"] = {
356585,
},
["Sujet : Lyra Grésil"] = {
356586,
},
["Sujet : Encéladus"] = {
356587,
},
["Sujet : Croc-de-Mort"] = {
356588,
},
["Démonstration"] = {
356589,
},
["Rage impénitente"] = {
356590,
},
["Breuvage de surabondance"] = {
356592,
364860,
386949,
},
["Énergie dénouée"] = {
356593,
},
["Korrak's Revenge: On Aura Removed Start Quest"] = {
356595,
},
["Toast"] = {
356596,
356597,
357992,
357993,
357994,
358449,
358450,
},
["[DNT] Credit: Relic Archived"] = {
356603,
},
["Marque du chaos - Ombre"] = {
356604,
},
["Justification complaisante"] = {
356607,
},
["[DNT] Summon Al'firim"] = {
356609,
356610,
},
["[DNT] Ping: Relic Archived"] = {
356611,
},
["Trépan modificateur d’alliage"] = {
356613,
},
["Possession jalouse"] = {
356614,
},
["Marque du chaos - Feu"] = {
356616,
},
["Bourse de fragments acérés"] = {
356618,
356620,
364740,
},
["Marque du chaos - Nature"] = {
356621,
},
["Conversation: No Quiz [DNT]"] = {
356623,
},
["Marque du chaos - Givre"] = {
356626,
},
["Betray Ve'nari Immediately [DNT]"] = {
356627,
},
["Pouvoir octroyé : Assaut calculé"] = {
356628,
},
["Betray Ve'nari Eventually  [DNT]"] = {
356629,
},
["Loyal to Ve'nari [DNT]"] = {
356630,
},
["Invocation d’Air Blade"] = {
356631,
},
["Marque du chaos - Arcanes"] = {
356632,
},
["Lancer de décoction visqueuse"] = {
356633,
},
["Lightning Nitro"] = {
356635,
},
["Destroy Pylon [DNT]"] = {
356636,
},
["500 stygies"] = {
356637,
},
["Lancer de dosage curatif"] = {
356638,
},
["KO Scatterpack"] = {
356639,
356644,
356645,
},
["Suturer les blessures"] = {
356642,
357769,
358403,
},
["Invocation de Vil’thras"] = {
356643,
},
["[DNT] Gate"] = {
356648,
},
["Moving [DNT]"] = {
356655,
1229289,
1250773,
},
["Impression chaotique - Ombre"] = {
356656,
},
["Impression chaotique - Arcanes"] = {
356658,
},
["Impression chaotique - Givre"] = {
356659,
},
["Impression chaotique - Nature"] = {
356660,
},
["Impression chaotique - Feu"] = {
356661,
},
["Bouclier réfringent"] = {
356662,
},
["Éclat réfringent"] = {
356663,
},
["Réfracté"] = {
356669,
},
["Escorte des fournitures d’attaque"] = {
356670,
},
["Lamentation"] = {
356671,
356673,
356674,
356675,
1252796,
},
["Pouvoir octroyé : Bouclier réfringent"] = {
356672,
},
["Carafe sombre de Zovaal"] = {
356676,
356683,
356688,
},
["Dégustation d’anima"] = {
356677,
},
["[DNT] Trade"] = {
356678,
},
["Rogue Missiles"] = {
356679,
},
["Chanteguerre distillé"] = {
356687,
},
["Troisième souffle"] = {
356689,
},
["[DNT] Eligible To Trade"] = {
356691,
},
["Commerçant occupé"] = {
356694,
},
["Complete Steps (DNT)"] = {
356698,
356782,
356861,
356872,
356906,
},
["Harmonie de ligne faë"] = {
356705,
364861,
},
["Royaume sauvage"] = {
356707,
358250,
},
["Champignantres suspects"] = {
356708,
356709,
356715,
356754,
},
["Can I Leave Yet [DNT]"] = {
356710,
356725,
356728,
},
["Marmonnements de Ner’zhul"] = {
356713,
},
["Dégâts de Rogue Missile"] = {
356718,
},
["Piqûre chimérique"] = {
356719,
},
["Venin de scorpide"] = {
356723,
},
["Being Ambushed [DNT]"] = {
356724,
356726,
356729,
},
["Venin d’araignée"] = {
356727,
},
["Venin de vipère"] = {
356730,
},
["Fardeau de Hurlenfer"] = {
356731,
357045,
},
["VK Plasma Rifles"] = {
356735,
},
["Dégâts de VK Plasma Rifles"] = {
356737,
},
["Pari fou"] = {
356740,
356779,
},
["Chapeau mou de rechange de Croupion"] = {
356742,
},
["Petit chapeau ensorcelant"] = {
356743,
},
["Modification de vitesse de monture : compagnon draconique – palier de vitesse 1"] = {
356747,
},
["Modification de vitesse de monture : compagnon draconique – palier de vitesse 2"] = {
356748,
},
["Modification de vitesse de monture : compagnon draconique – palier de vitesse 3"] = {
356749,
},
["Ajuster l’arme"] = {
356750,
356752,
356753,
},
["Sort d’apparition du boss final de Tourment"] = {
356755,
},
["[DNT] Carry Stuff"] = {
356756,
367297,
},
["BF’s Slipsauce"] = {
356757,
357457,
},
["[DND] Oil Slicked"] = {
356761,
},
["[DNT] Carry Food Stuffs"] = {
356762,
},
["Bouclier antrelige"] = {
356764,
356928,
},
["[DNT] Serve Food"] = {
356765,
},
["Rempart antrelige"] = {
356770,
356804,
356805,
356807,
},
["Réparer la charrette"] = {
356771,
},
["Anneau mobile"] = {
356772,
356856,
},
["Exposition faë"] = {
356773,
356774,
},
["Pari gagné"] = {
356778,
},
["Écoute attentive"] = {
356786,
403883,
},
["[DND] Cosmetic - Spin Out"] = {
356787,
},
["Vortex du bourdon déchaîné"] = {
356789,
364733,
},
["Portail de Tazavesh"] = {
356792,
356793,
},
["Malganis Update Credit [DNT]"] = {
356797,
},
["Pari perdu"] = {
356799,
},
["Play Scene [DNT]"] = {
356800,
377238,
377398,
377400,
377430,
400708,
401051,
405187,
406111,
406135,
406136,
406137,
412521,
413102,
416080,
421280,
421869,
424453,
425148,
426326,
428069,
433274,
433529,
434123,
435400,
436050,
440712,
449893,
449902,
449903,
449904,
449905,
459822,
460653,
461334,
461458,
462923,
462925,
462927,
462928,
462943,
462944,
463952,
464238,
466558,
468611,
468678,
469170,
470980,
1215041,
1216396,
1217229,
1217687,
1217809,
1217814,
1218361,
1223136,
1224206,
1224986,
1225169,
1225874,
1232563,
1235138,
1239998,
1256095,
1264208,
1266499,
1271917,
1280214,
1281599,
},
["Trotteur de la Lumière sacré"] = {
356802,
},
["Grab Bunny [DNT]"] = {
356806,
},
["Embroché"] = {
356808,
359112,
359114,
},
["Évocateur Dévastation"] = {
356809,
},
["Évocateur Préservation"] = {
356810,
},
["Démolition agacée"] = {
356812,
},
["Évocateur Primaire"] = {
356816,
},
["Frappe antrelige"] = {
356817,
356819,
357114,
},
["Enseignements sinistres"] = {
356818,
364859,
},
["Flammes mortelles"] = {
356820,
},
["Bear Claw Mine"] = {
356821,
},
["Dégâts de Bear Claw Mine"] = {
356823,
},
["Ballerines minuscules"] = {
356827,
357540,
360831,
},
["Croc dégoulinant"] = {
356828,
356829,
356831,
},
["[DNT] Arm VFX Right"] = {
356830,
},
["[DNT] Arm VFX Left"] = {
356832,
},
["[DNT] Summon Tauralus"] = {
356833,
356834,
},
["[DNT] Cancel Tauralus"] = {
356836,
},
["[DNT] Ping Tauralus"] = {
356837,
},
["Ivresse du combat"] = {
356838,
},
["[DNT] Area Trigger Visual"] = {
356839,
356841,
361642,
400938,
409390,
410347,
410817,
418411,
436813,
437459,
468793,
1239457,
1245548,
1251662,
1265514,
1269262,
1292134,
1293492,
1294196,
1302980,
1308782,
1312074,
},
["Maw Spirit (DNT)"] = {
356840,
},
["[DNT] Blood Stains"] = {
356842,
},
["Flammes noires"] = {
356844,
},
["Sphères de l’Antre explosives"] = {
356853,
},
["Phylactery Revives Kel'Thuzad Cosmetic"] = {
356859,
356876,
356879,
},
["Gros son"] = {
356860,
},
["Sancterune de domination"] = {
356863,
356867,
},
["North Side  Rename Spawn Spell"] = {
356864,
},
["Mort fracassante"] = {
356865,
356869,
356875,
},
["[DNT] Serve Drink"] = {
356866,
473534,
1226651,
},
["Runes de domination"] = {
356873,
},
["Play Movie and Despawn Summons"] = {
356874,
},
["Cœur de Faë"] = {
356877,
356881,
364856,
},
["[DNT] Poorly Forged Security Credentials"] = {
356878,
},
["Vol emprunté"] = {
356883,
},
["[DNT] Ghostly Appearance"] = {
356889,
},
["[DNT] RTC Maldraxxus"] = {
356891,
},
["Cachet de la création des Venthyrs"] = {
356895,
},
["[DNT] Passable Forged Security Credentials"] = {
356899,
},
["initial Khaliiq RP done [DNT]"] = {
356909,
},
["Résonance métallique"] = {
356911,
},
["Baïonnette tauralus"] = {
356912,
},
["Antre du géant"] = {
356913,
},
["Chaîne de garde à vue"] = {
356929,
356930,
356932,
357691,
},
["Livraison de relique"] = {
356931,
356933,
356934,
356935,
356936,
356937,
356938,
356939,
356940,
1245757,
},
["Vents de la Couronne de glace"] = {
356941,
356986,
},
["Émergence des profondeurs"] = {
356944,
356945,
356946,
},
["Maw Lieutenant A Interaction Marker Dummy [DNT]"] = {
356947,
},
["Maw Lieutenant B Interaction Marker Dummy [DNT]"] = {
356948,
},
["Maw Lieutenant C Interaction Marker Dummy [DNT]"] = {
356949,
},
["Maw Lieutenant D Interaction Marker Dummy [DNT]"] = {
356950,
},
["Déchaînement tourmenté"] = {
356951,
},
["Tourment perpétuel"] = {
356952,
356953,
},
["Rituel antre-ombre"] = {
356956,
},
["Recherche du Reliquaire"] = {
356960,
},
["Bêtes liées"] = {
356962,
},
["Cris de terreur"] = {
356963,
356966,
356969,
},
["Fureur antrelige"] = {
356965,
},
["Revers hyperluminique"] = {
356967,
},
["Masque hanté"] = {
356968,
},
["Fureur surnaturelle"] = {
356970,
},
["Frappe de l’effroi profanatrice"] = {
356981,
356982,
357364,
357365,
},
["[DNT] Party Aura"] = {
356983,
},
["Tempête de courroux"] = {
356987,
356988,
1233179,
1233181,
1233196,
1242225,
},
["Équipement d’escalade"] = {
356998,
},
["[DNT] Customs Entrance Teleport"] = {
357004,
},
["Consommer la colère"] = {
357011,
357015,
357017,
},
["Sifflet suraigu"] = {
357012,
},
["Concussion consécutive"] = {
357018,
357021,
357025,
},
["Retraite d’éclats de lumière"] = {
357019,
357197,
357200,
357201,
},
["Préparation de kit d’offrandes"] = {
357020,
},
["[DNT] Aura Update Interact"] = {
357022,
},
["[DNT] Ping The Gang"] = {
357024,
},
["[DNT] Ping: Main Console"] = {
357026,
},
["Bombe hyperluminique"] = {
357029,
357042,
},
["Éclat sinistre de Bek"] = {
357031,
},
["Éclat sinistre de Jas"] = {
357032,
},
["Éclat sinistre de Rev"] = {
357033,
},
["Éclat sinistre de Cor"] = {
357034,
},
["Éclat sinistre de Kyr"] = {
357035,
},
["Éclat sinistre de Tel"] = {
357036,
},
["Éclat sinistre de Dyz"] = {
357037,
},
["Éclat sinistre d’Oth"] = {
357038,
},
["Éclat sinistre de Zed"] = {
357040,
},
["Cœur réchauffé"] = {
357044,
},
["Jump to End Point [DNT]"] = {
357048,
},
["Éclat désolant de Bek"] = {
357049,
},
["Éclat désolant de Jas"] = {
357050,
},
["Éclat désolant de Rev"] = {
357051,
},
["Éclat désolant de Cor"] = {
357052,
},
["Éclat désolant de Kyr"] = {
357053,
},
["Éclat désolant de Tel"] = {
357054,
},
["Éclat désolant de Dyz"] = {
357055,
},
["Éclat désolant d’Oth"] = {
357056,
},
["Éclat désolant de Zed"] = {
357057,
},
["Éclat menaçant de Bek"] = {
357058,
},
["Éclat menaçant de Jas"] = {
357060,
},
["Éclat menaçant de Rev"] = {
357061,
},
["Éclat menaçant de Cor"] = {
357062,
},
["Éclat menaçant de Kyr"] = {
357063,
},
["Éclat menaçant de Tel"] = {
357064,
},
["Éclat menaçant de Dyz"] = {
357065,
},
["Éclat menaçant d’Oth"] = {
357066,
},
["Éclat menaçant de Zed"] = {
357067,
},
["Éclat prémonitoire d’Oth"] = {
357068,
},
["Éclat prémonitoire de Bek"] = {
357069,
},
["Adhérence"] = {
357070,
400672,
403009,
},
["Éclat prémonitoire de Jas"] = {
357071,
},
["Éclat prémonitoire de Rev"] = {
357072,
},
["Éclat prémonitoire de Cor"] = {
357073,
},
["Éclat prémonitoire de Kyr"] = {
357074,
},
["Éclat prémonitoire de Tel"] = {
357075,
},
["Éclat prémonitoire de Dyz"] = {
357076,
},
["Éclat prémonitoire de Zed"] = {
357077,
},
["Chaud au cœur"] = {
357078,
},
["Renverser le thé"] = {
357079,
},
["Délivrance des hurlements"] = {
357087,
357090,
},
["[DNT] Kill Credit: Tea"] = {
357088,
},
["[DNT] Kill Credit: Situation"] = {
357092,
},
["[DNT] Bear Credit"] = {
357093,
},
["[DNT] Moar Bears"] = {
357095,
},
["Cosmetic - Carry Barrel"] = {
357099,
},
["Cosmetic - Carry Box"] = {
357100,
},
["Portail de raid : Oribos"] = {
357102,
},
["Onde statique des Arcanes"] = {
357109,
},
["Chaînes de l’Antre"] = {
357110,
},
["[DNT] Automa Sound Test - Talk Emote"] = {
357111,
},
["Ferveur antrelige"] = {
357115,
},
["[DNT] Automa Sound Test - Talk Question Emote"] = {
357117,
},
["[DNT] Automa Sound Test - Talk Exclaim Emote"] = {
357118,
},
["Hurlement glaçant"] = {
357123,
},
["Moisson d’agonie"] = {
357125,
357126,
357127,
},
["Chaînes de maton"] = {
357128,
357129,
360158,
},
["Faveur de la monstruosité"] = {
357141,
},
["Pic de braise"] = {
357143,
},
["Grand ménage"] = {
357147,
},
["Detecting (DNT)"] = {
357151,
},
["[DNT] Kill Credit: Tea Shenanigans Done"] = {
357156,
},
["Ravigo-thé"] = {
357158,
},
["Compréhension studieuse"] = {
357163,
357168,
},
["[DNT] You Did It"] = {
357164,
},
["Tome des Assemblages monstrueux"] = {
357169,
},
["Salve surpuissante"] = {
357172,
357173,
357177,
},
["Odyn Wants Everyone Silent (DNT)"] = {
357175,
},
["[DNT] Ping Bear"] = {
357176,
},
["Energize (Fills in 70s) [DNT]"] = {
357178,
},
["Cancel Odyn Wants Everyone Silent (DNT)"] = {
357180,
},
["Allégeance fortifiante"] = {
357185,
},
["Technique double"] = {
357188,
357189,
1245669,
1245677,
},
["Vulnérabilité stellaire"] = {
357190,
357700,
},
["Tastethé de Théotar"] = {
357191,
},
["Rafale sombre"] = {
357192,
},
["Invocation de Maraudeur"] = {
357193,
},
["Cancel Auras for Quest on Abort  (DNT)"] = {
357195,
},
["Theotar Gossip (JDA)"] = {
357202,
},
["Bûcher"] = {
357211,
357212,
373467,
373471,
373630,
393568,
431148,
431151,
431152,
1236970,
},
["Empowered Flight (Forced)"] = {
357215,
},
["Libérer les âmes"] = {
357219,
357220,
357221,
1271067,
1271075,
},
["Étoile à la dérive"] = {
357226,
357228,
},
["Améliorateur de chronolumière"] = {
357229,
},
["Pulsar errant"] = {
357238,
357256,
},
["Pulsar Visual"] = {
357241,
},
["Chaleur rugissante"] = {
357242,
357257,
357258,
},
["Invocation de la Créalithe"] = {
357244,
},
["Invocation d’Uther"] = {
357246,
366486,
},
["Invocation de Baie-de-Lune"] = {
357250,
},
["Rassembler les alliés des congrégations"] = {
357251,
372041,
372042,
372043,
},
["Boire l’âme"] = {
357259,
357262,
357270,
},
["[PH] Test Vehicle Summon"] = {
357264,
},
["[DND] Summon - Vehicle - A Triangle Car"] = {
357265,
},
["Coup de queue draconique circulaire"] = {
357266,
},
["Flammes infernales de Zovaal"] = {
357267,
357268,
357269,
357272,
357273,
357324,
},
["Contemplation des étoiles"] = {
357276,
},
["Disparition de pulsar"] = {
357277,
},
["Fontaine de douleur"] = {
357280,
},
["Entaille énergétique"] = {
357281,
1231315,
1231759,
},
["[DNT] Ping Little Bear"] = {
357285,
},
["Emprise de la rivière"] = {
357286,
357288,
},
["Sacoche de sécurité"] = {
357287,
},
["Esprit de Ka-Sha"] = {
357293,
357318,
357326,
357335,
},
["Siphon thermique"] = {
357294,
357297,
357303,
357304,
},
["[DNT] Test Spell"] = {
357296,
400151,
415647,
1294922,
},
["Proie isolée"] = {
357300,
357305,
357323,
388113,
},
["Survoler"] = {
357302,
357332,
357377,
357379,
358267,
358268,
367909,
372563,
393271,
394784,
430762,
},
["Glaive de la Nuit"] = {
357320,
357322,
357529,
357671,
},
["Souffle thermique"] = {
357321,
},
["Torrent de flammes de l’âme"] = {
357327,
357328,
357329,
357331,
357333,
},
["Sundog Beams"] = {
357336,
},
["[[DND] Summon Tracking Missile 1"] = {
357338,
},
["[DND] Summon Tracking Missile 2"] = {
357339,
},
["[DND] Summon Tracking Missile 3"] = {
357342,
},
["[DND] Summon Tracking Missile 1a - Area Trigger"] = {
357344,
},
["Sundog Beam"] = {
357346,
},
["Bouclier du destin"] = {
357354,
},
["Vagues cendrées"] = {
357356,
357357,
357422,
357423,
},
["Cage du Geôlier"] = {
357358,
357363,
},
["Fléau incendiaire"] = {
357359,
357360,
357361,
},
["Phase: Hide Korthia Intro Players [DNT]"] = {
357368,
},
["Acier acéré"] = {
357369,
},
["[DND] Tracking Missile Damage Dummy Signal"] = {
357372,
},
["Condamnation au bannissement"] = {
357374,
357376,
357378,
357380,
357411,
},
["[DND] Target Lock"] = {
357375,
},
["Cage luxueuse du Geôlier"] = {
357381,
357383,
},
["Secrets dévoilés"] = {
357382,
357385,
357386,
},
["Éclats de forge ardents"] = {
357387,
357388,
357389,
357390,
},
["Première rencontre avec Tal-Galan"] = {
357393,
},
["Explosion éprouvante"] = {
357394,
357396,
357397,
357398,
},
["Surprise de sire Denathrius !"] = {
357401,
},
["Salve de traits d’âme"] = {
357402,
},
["Chant dissonant"] = {
357404,
447521,
},
["Invocation de Dirt Devil"] = {
357405,
},
["Invocation de Battle Trak"] = {
357406,
},
["Invocation de Havac"] = {
357407,
},
["Pointes de carapace teintées de givre"] = {
357409,
},
["Champignantres évolués"] = {
357410,
357433,
},
["Stop Scaring [DNT]"] = {
357412,
},
["Start Scaring [DNT]"] = {
357413,
},
["Braises forgeflammes"] = {
357414,
357415,
357416,
357417,
357418,
},
["Ping Theotar: Summon [DNT]"] = {
357420,
},
["Ping Theotar: Desummon [DNT]"] = {
357421,
},
["Invocation de vision"] = {
357424,
},
["Dissipation de vision"] = {
357425,
},
["Graine de feu"] = {
357434,
357583,
},
["Solo contagieux"] = {
357436,
1244563,
},
["Duvet de régisseur"] = {
357437,
357666,
},
["Racines creuses"] = {
357441,
357449,
357455,
},
["Racines affamées"] = {
357442,
357443,
},
["[DNT] Artifact Creation"] = {
357444,
357456,
},
["So'leah Death Effects [DNT]"] = {
357446,
},
["Dérapage en sauce incontrôlé"] = {
357458,
},
["Vue antre-oculaire"] = {
357459,
},
["Royaume des ombres miniature"] = {
357460,
357463,
357470,
357474,
357475,
357476,
357477,
},
["Repu !"] = {
357461,
408747,
408750,
408751,
415032,
},
["Festin infini de Théotar"] = {
357462,
},
["Champ ralentissant"] = {
357464,
},
["Marche de Tal-Galan"] = {
357465,
},
["KO Scatterpack armé"] = {
357466,
},
["Dégâts de KO Scatterpack"] = {
357467,
},
["Bombance éternelle"] = {
357469,
},
["[DND] KO Scatterpack Trigger"] = {
357471,
},
["Relique stellaire accessoire"] = {
357472,
},
["[DNT] Artifact Collection"] = {
357473,
},
["Poussière d’âme"] = {
357478,
365876,
},
["Convocation d’Élune"] = {
357479,
},
["Assaut osseux"] = {
357480,
},
["[DNT] Sax"] = {
357484,
},
["Obsession musicale"] = {
357485,
357572,
},
["Renfort de l’assaut"] = {
357487,
357488,
357490,
},
["Liniment cendreux"] = {
357489,
},
["Covenants Arrive (DNT)"] = {
357492,
},
["Paralysie perpétuelle"] = {
357495,
357500,
},
["Pic de vie"] = {
357497,
},
["REUSE ME - Unused Spell"] = {
357501,
},
["Protection de sentinelle"] = {
357502,
357504,
388057,
393777,
},
["Frappe os-transis"] = {
357507,
357510,
},
["Dérouillée sauvage"] = {
357508,
357509,
},
["Roulement de tambour"] = {
357513,
357517,
412750,
412755,
},
["Tombe os-transis"] = {
357515,
358256,
358258,
358269,
},
["Translation d’âme"] = {
357516,
357521,
},
["[DNT] Sticks"] = {
357519,
},
["[DNT] Guitar"] = {
357523,
},
["Légende du tsunanima"] = {
357528,
358935,
358936,
358937,
358939,
},
["[DNT] Player Pings Emeni"] = {
357530,
},
["Essaim funeste"] = {
357535,
357536,
357539,
357561,
},
["[DNT] Disassemble"] = {
357537,
},
["Invocation de petite abomination"] = {
357538,
},
["Accord déchirant"] = {
357542,
},
["Destin rémanent"] = {
357544,
},
["Relique maldraxxi"] = {
357545,
},
["Modificateur de Racer 19.9.3"] = {
357546,
},
["Relique kyriane"] = {
357548,
},
["Relique de l’Hallali"] = {
357552,
},
["Nécessaire d’auto-embaumement"] = {
357556,
},
["Relique de moissonneur"] = {
357562,
},
["Couleur suivante"] = {
357563,
},
["Gantelets incendiaires"] = {
357565,
357566,
},
["[DNT] Owl Visage"] = {
357568,
},
["[DNT] Emeni Clone Ping"] = {
357570,
},
["Feu stygien"] = {
357573,
357576,
357578,
357580,
},
["Marque du champion"] = {
357575,
},
["[DNT] Teleport to Font of Fealty"] = {
357579,
},
["Maîtrise du champion"] = {
357582,
},
["Brutalité du champion"] = {
357584,
},
["Restitution d’offrande"] = {
357585,
},
["Yeux d’Élune"] = {
357586,
},
["Jugement d’Élune"] = {
357587,
357597,
},
["Fardeau de la divinité"] = {
357589,
357773,
359003,
},
["Armes endormies"] = {
357590,
357592,
357593,
357594,
},
["Déchirure glaçante"] = {
357591,
},
["Couleur précédente"] = {
357599,
},
["Sélectionner et invoquer"] = {
357600,
},
["Fils du destin exposés"] = {
357602,
357611,
357612,
357613,
357614,
357615,
357686,
358546,
},
["Immobilité du brise-siège"] = {
357604,
357607,
},
["[DNT] Emeni Done Ping"] = {
357606,
},
["Dague de blessure nécrotique"] = {
357609,
},
["Grenouille de l’Antre"] = {
357622,
},
["Summon Test Bot"] = {
357624,
357625,
},
["Souffle de froid de la mort"] = {
357631,
357638,
},
["Conseil des guerriers de la Nuit"] = {
357632,
},
["[DNT] Hammering State"] = {
357637,
},
["Protection âme-de-givre"] = {
357641,
},
["Effets de lumière : caveaux Impitoyables"] = {
357642,
},
["Clone d’Uther actif"] = {
357645,
},
["Clone d’Uther désactivé"] = {
357647,
},
["Clone de Jaina actif"] = {
357648,
},
["Clone de Jaina désactivé"] = {
357649,
},
["Modèle suivant"] = {
357654,
},
["Modèle précédent"] = {
357655,
},
["Lancer des éclats de cristal"] = {
357658,
357659,
},
["Maintain: Dragon 1 [DNT]"] = {
357660,
},
["Summon: Dragon 1 [DNT]"] = {
357661,
},
["Clone de Bolvar actif"] = {
357662,
},
["Clone de Bolvar désactivé"] = {
357663,
},
["Chair cristalline"] = {
357664,
357665,
},
["Canon en verre"] = {
357667,
357668,
357669,
357670,
372260,
390428,
},
["Puissance insoutenable"] = {
357672,
357673,
367523,
},
["Tenir un champignantre"] = {
357676,
},
["Sword of Severing (Sound Only)"] = {
357680,
},
["Courroux de la Brise-vœux"] = {
357682,
357683,
357684,
357685,
},
["Regard ravageur"] = {
357687,
},
["[DNT] Ping Lightning"] = {
357690,
},
["So'leah Health Threshold [DNT]"] = {
357693,
},
["Executioner's Idle [DNT]"] = {
357694,
},
["Falling Boulder [DNT]"] = {
357695,
},
["Soulcage [DNT]"] = {
357696,
},
["[DNT] Spike Ball Death"] = {
357698,
359093,
359095,
365538,
},
["Channeling [DNT]"] = {
357699,
},
["[DNT] Spike Ball Precast Swirl"] = {
357702,
},
["Ombretempête"] = {
357703,
357704,
357705,
},
["Nuage volcanique"] = {
357706,
},
["[DNT] Spike Ball Teleport"] = {
357709,
},
["Horreurs torrentielles"] = {
357711,
357712,
357714,
357715,
358861,
},
["[DNT] Devourers Swarm"] = {
357713,
},
["[DNT] Anima Explosion"] = {
357717,
},
["[DNT] Intermission Cleanup"] = {
357718,
1218291,
},
["Blasphème"] = {
357728,
357729,
357730,
357731,
361989,
361990,
361991,
361999,
364239,
366933,
367680,
387161,
},
["Dernier cri"] = {
357735,
359494,
},
["[DNT] Heat Gain"] = {
357737,
},
["Maw Power (Start at 15)  [DNT]"] = {
357744,
},
["[DND] RRR Set My Color"] = {
357746,
},
["Destructeur minimens"] = {
357752,
},
["Cachet des Kyrians"] = {
357753,
359839,
},
["[DNT] Al'dalil Exit with Bow"] = {
357756,
},
["Cachet des Venthyrs"] = {
357767,
359818,
},
["Speed Talents Quests Clear"] = {
357770,
},
["Cachet des Nécro-seigneurs"] = {
357771,
359838,
},
["Cachet des Faë nocturnes"] = {
357772,
359828,
361800,
361802,
},
["[DND] Customizer - summon consoles"] = {
357774,
},
["Miroir brisé"] = {
357778,
},
["Cri de gronil"] = {
357787,
},
["[DNT] Aldalil Arrives"] = {
357789,
},
["Speed Talent 1 Quest Flag"] = {
357790,
},
["Speed Talent 2 Quest Flag"] = {
357791,
},
["Speed Talent 3 Quest Flag"] = {
357792,
},
["Duration Talent Quest 1 Flag"] = {
357793,
},
["Duration Talent Quest 2 Flag"] = {
357794,
},
["Duration Talent Quest 3 Flag"] = {
357795,
},
["Duration Talent Quest Unlimited Flag"] = {
357796,
},
["Flammes venues d’en haut"] = {
357797,
359020,
359027,
359031,
453030,
},
["[DNT] Bounce Check"] = {
357800,
357801,
357802,
357803,
357804,
357805,
357806,
357807,
357808,
357809,
357909,
},
["Champignon régénérant"] = {
357814,
359164,
},
["Cor de veneur"] = {
357817,
357818,
},
["Pendentif du martyr"] = {
357820,
358855,
},
["Martyre"] = {
357821,
362422,
363893,
},
["Boss Spawn Battleroar - SOUND ONLY [DNT]"] = {
357822,
},
["Fiole de désespoir"] = {
357825,
357826,
},
["Marteau de jugement"] = {
357829,
357830,
},
["Marteau de jugement : suspension d’audience"] = {
357831,
},
["Mots de pureté"] = {
357833,
357836,
},
["Petit guide d’incivilités"] = {
357834,
},
["Interruption impudente"] = {
357835,
},
["Auge portable"] = {
357842,
},
["Rassemblement des cachets"] = {
357846,
},
["Stabilisation de l’alambic de diamant"] = {
357847,
},
["Chevalière de galvanisation"] = {
357848,
},
["Courage galvanisant"] = {
357850,
},
["Ajout de mort"] = {
357851,
358114,
},
["Galvanisant"] = {
357852,
},
["Alambic de diamant"] = {
357853,
357855,
},
["[DNT] I'ma Let You Finish But--"] = {
357854,
},
["Activer le renforcement"] = {
357857,
357861,
357868,
357874,
358804,
},
["Ouvrez-moi !"] = {
357858,
},
["Molten Inferno!!!!!!!!"] = {
357859,
},
["Les épines du roi stygien"] = {
357863,
357865,
},
["Hache d’armes enragée"] = {
357864,
357866,
357867,
},
["Torrent âme-morte"] = {
357872,
357880,
},
["Explosion âme-morte"] = {
357873,
357875,
357877,
357878,
357879,
357881,
},
["Cachets obtenus"] = {
357884,
},
["Sphère d’anima condensé"] = {
357888,
357945,
357946,
},
["Piédestal d’arrogance ultime"] = {
357889,
357892,
357894,
359119,
},
["Air: Summon Toy [DNT]"] = {
357893,
},
["En présence d’arrogance"] = {
357895,
},
["Prise du zéphyr"] = {
357899,
},
["Bouteille d’ichor sanguin"] = {
357900,
357901,
},
["Fragment d’armure adaptative"] = {
357902,
357972,
357973,
},
["Hat [dnt]"] = {
357904,
429583,
},
["Play RTC: Maw Escape Helya (DNT)"] = {
357906,
},
["[DNT] Password Remind"] = {
357910,
},
["Earth: Summon Toy [DNT]"] = {
357911,
},
["Longe terrestre"] = {
357912,
357916,
357924,
},
["[DNT] Test Effect 1"] = {
357913,
357917,
357918,
},
["Saccage stygien"] = {
357915,
},
["Gronil truffe-à-or"] = {
357922,
357923,
357939,
357942,
357962,
357968,
357982,
357998,
359009,
359010,
359012,
},
["Broyeur d’âmes"] = {
357925,
357927,
357929,
357931,
358273,
},
["Frénésie bondissante"] = {
357926,
357933,
441316,
441319,
441341,
441343,
},
["Avancée des archivistes"] = {
357930,
},
["Attachement à la terre"] = {
357934,
},
["Codex des archivistes"] = {
357935,
1213428,
},
["Sort d’apparition"] = {
357937,
},
["Pluie stygienne"] = {
357944,
357950,
357951,
},
["Clone de Thrall activé"] = {
357947,
},
["Clone de Thrall désactivé"] = {
357948,
},
["Protection plaie-des-mages"] = {
357955,
357956,
},
["Plaie-des-mages"] = {
357957,
},
["Water: Summon Toy [DNT]"] = {
357958,
},
["Water: Summon Toy (Summon) [DNT]"] = {
357960,
},
["Courant glissant"] = {
357965,
357974,
},
["Chaînes obsédantes"] = {
357967,
357975,
358601,
},
["Cri obsédant"] = {
357970,
},
["[DND] Test Vehicle - Summon Clone"] = {
357976,
},
["Écume glissante"] = {
357978,
357989,
357997,
},
["Tourment collectif"] = {
357979,
357988,
},
["Énergie coalescente"] = {
357981,
},
["Broyée"] = {
357990,
},
["Pillage d’espoir"] = {
357991,
357995,
358038,
},
["Teleport to Odyn's Hall (DNT)"] = {
357999,
},
["[DNT] Cosmetic Smoke Pillar"] = {
358001,
},
["Tempête d’âme déchaînée"] = {
358004,
358005,
358006,
358007,
},
["Fire: Summon Toy [DNT]"] = {
358010,
},
["Tourment entravant"] = {
358014,
},
["Prisme de focalisation"] = {
358016,
358019,
358022,
358036,
358141,
358142,
358143,
358145,
358150,
358151,
358152,
358153,
358156,
358157,
358158,
358159,
358163,
358166,
358172,
358173,
358174,
358175,
358176,
358177,
},
["[DND] Summon - Vehicle - B Muscle Car"] = {
358021,
},
["[DND] Summon - Vehicle - C Bug Car"] = {
358025,
},
["[DND] Summon - Vehicle - D Tank Car"] = {
358027,
},
["[DND] Summon - Vehicle - E Hover Car"] = {
358028,
},
["Essence de l’Antre"] = {
358029,
358030,
358031,
358032,
358033,
},
["Destin sans faille"] = {
358035,
358037,
},
["Limonins coagulés"] = {
358039,
358040,
358043,
358044,
358045,
},
["Tempête furieuse"] = {
358041,
358049,
},
["[DNT] Fe'tajid Interact"] = {
358046,
},
["Brise-reliques"] = {
358047,
358051,
358054,
},
["Ondes de douleur"] = {
358055,
358057,
358061,
},
["Bombardement antrelige"] = {
358063,
358065,
358066,
},
["Bombardement de brume sombre"] = {
358064,
358067,
},
["Invocation du cachet des Faë nocturnes"] = {
358071,
},
["Blizzard lié"] = {
358072,
},
["Poursuite de l’écorcheur"] = {
358073,
358074,
358076,
358078,
},
["Invocation du cachet des Nécro-seigneurs"] = {
358077,
},
["Invocation du cachet des Kyrians"] = {
358080,
},
["Présentation des cachets"] = {
358081,
},
["Cri de désolation"] = {
358082,
},
["Invocation du cachet des Venthyrs"] = {
358083,
},
["Player Running Back to Try Again (DNT)"] = {
358087,
},
["Heurtoir lacérant"] = {
358088,
},
["Tome des menus péchés"] = {
358092,
358309,
360416,
360423,
360431,
360433,
360446,
360556,
360558,
},
["Symphonie de malheur"] = {
358096,
358097,
},
["[DNT] Bounty Escapes"] = {
358099,
},
["Cachets obtenus (fin de la canalisation)"] = {
358100,
},
["Brume sombre"] = {
358101,
358102,
358103,
358104,
},
["Thé préféré de Théotar"] = {
358111,
},
["Tir vorkaï"] = {
358115,
},
["Bénédiction de Krrprripripkraak"] = {
358119,
358120,
358121,
},
["Forge des Progéniteurs"] = {
358128,
358132,
358133,
359692,
359693,
362388,
362389,
364125,
365287,
},
["[DNT] Cage up"] = {
358129,
},
["Surfing [DNT]"] = {
358137,
},
["Surfing: Tuskarr [DNT]"] = {
358138,
},
["Lâcher le prisme de focalisation"] = {
358139,
},
["Tal-Galan and Ve'nari RP Heard"] = {
358146,
},
["Surf"] = {
358147,
},
["RP Chat Bubble on Tal-Galan"] = {
358148,
},
["Interact (Summon Surfboard) [DNT]"] = {
358149,
},
["Kael'thas and Accuser RP Heard"] = {
358161,
},
["RP Chat Bubble on Kael'thas"] = {
358162,
},
["Teleport to Danica After Fight (DNT)"] = {
358169,
},
["Icenado"] = {
358179,
358180,
},
["Lames de la banshee"] = {
358181,
358182,
358183,
},
["Armes de la banshee"] = {
358184,
358185,
},
["[DNT] Missile Visuals to Guardians"] = {
358186,
358187,
},
["Fantasme rémanent"] = {
358193,
358194,
358195,
},
["Faux enflammée"] = {
358196,
},
["Faux incendiaire"] = {
358197,
},
["Chaleur noire"] = {
358198,
358199,
},
["[DNT] Vent Precast Visual"] = {
358200,
},
["[DNT] Vents Controller Aura"] = {
358201,
},
["[DNT] Flame Vent Trigger Visuals"] = {
358202,
},
["Maître des soufflets"] = {
358203,
},
["Flammes des soufflets"] = {
358204,
},
["Enchaînement incinérateur"] = {
358205,
},
["Arme antreforgée"] = {
358206,
358207,
358217,
358218,
358221,
358222,
},
["Hallebarde antreforgée"] = {
358208,
358209,
358210,
},
["Lame antreforgée"] = {
358211,
358212,
358223,
},
["[DNT] Auto-Attack Replacement"] = {
358213,
},
["Hymne de la fin"] = {
358215,
358216,
},
["Renforcement d’arme runique"] = {
358225,
},
["[DNT] Blue Smoke"] = {
358233,
426453,
},
["[DNT] Smoke"] = {
358237,
},
["Invocation de stygies ardentes"] = {
358240,
},
["Planche de surf radicale"] = {
358244,
},
["Surfer"] = {
358246,
},
["Noyauteur de Firim"] = {
358248,
358275,
359562,
359681,
359682,
359683,
360523,
360534,
360540,
360559,
360563,
363366,
363375,
363381,
363389,
363391,
363395,
363397,
363401,
365584,
366760,
366764,
},
["Interact (Summon Restless Wave) [DNT]"] = {
358249,
},
["Chasse-vague de l’Arvillo"] = {
358251,
},
["Adamant Vaults Bonus Toast"] = {
358253,
},
["Morsure de gelée"] = {
358254,
},
["Utiliser attaque de poing 1M gauche"] = {
358257,
},
["Rétablir l’équilibre"] = {
358263,
},
["Ajuster les appuis"] = {
358266,
},
["Néoparticules chargées"] = {
358276,
},
["Murmures des Éternels"] = {
358277,
},
["Déferlantes"] = {
358280,
},
["See Reward [DNT]"] = {
358282,
},
["Reward Received [DNT]"] = {
358283,
},
["Ajouter l’affixe Tourmenté à la clé mythique"] = {
358284,
},
["[DNT] Sound Success"] = {
358287,
358288,
358289,
358290,
358291,
420233,
420391,
},
["[DNT] Sound Fail"] = {
358292,
358293,
358294,
358295,
358296,
},
["Éjection d’essence"] = {
358297,
358300,
358303,
358310,
},
["Perte d’énergie"] = {
358301,
473756,
473757,
},
["Ping Ve'nari To Move (DNT)"] = {
358304,
},
["Détonation entropique"] = {
358307,
},
["Ça swingue !"] = {
358311,
359019,
},
["Marche-mort âme-distordue"] = {
358319,
},
["Pouvoir « emprunté »"] = {
358320,
},
["Chaînes de lien"] = {
358323,
358330,
358331,
358332,
365857,
365897,
},
["Play IGC Scene [DNT]"] = {
358324,
},
["Vortex de souffrance"] = {
358333,
358336,
358337,
},
["Left Arena of Glory (DNT)"] = {
358335,
},
["Cosmetic - ReadySpellDirected Breakable (Water)"] = {
358340,
},
["[DNT] Capture Visual Drab Gromit"] = {
358341,
},
["Pointes brutales"] = {
358342,
358352,
358360,
358365,
},
["Cri de déconcentration"] = {
358344,
384365,
384367,
},
["[DNT] Strength to Weakness Abandon"] = {
358346,
},
["Heurt submergeant"] = {
358348,
},
["Effigie de tourment"] = {
358353,
358357,
358358,
358359,
358361,
},
["Faille mange-monde"] = {
358363,
358374,
358375,
358996,
},
["Orbe mange-monde"] = {
358370,
},
["Fléau tournoyant"] = {
358372,
358373,
358615,
358649,
},
["[DNT] Heirmir Teleport"] = {
358377,
},
["Cancel Aura - Movie"] = {
358378,
},
["channel beam visual [dnt]"] = {
358381,
},
["Ability Callout Enter Phase Start 01"] = {
358383,
},
["Summon Death Gate - Sound Only"] = {
358387,
},
["Ability Callout Enter Phase Start 02"] = {
358389,
},
["Ability Callout Enter Phase Start 03"] = {
358391,
},
["Ability Callout Phase End 01"] = {
358392,
},
["Ability Callout Phase End 02"] = {
358393,
},
["Ability Callout Phase End 03"] = {
358394,
},
["Sabots piétinants"] = {
358396,
},
["Despawn Swagsnout Gromit (DNT)"] = {
358397,
},
["Vision étrange"] = {
358399,
},
["Ability Callout Phylactery Destroyed 01"] = {
358400,
},
["[DNT]Imposter Clean Up"] = {
358401,
},
["Fishing (Cosmetic)"] = {
358402,
},
["Épreuve du doute"] = {
358404,
},
["Ability Callout Phylactery Destroyed 02"] = {
358405,
},
["Ability Callout Dark Evocation 01"] = {
358406,
358513,
},
["Ability Callout Dark Evocation 02"] = {
358407,
358559,
},
["Ability Callout Demolish 01"] = {
358408,
},
["Ability Callout Demolish 02"] = {
358409,
},
["Channel: Lava (CustomSpell03) [DNT]"] = {
358413,
},
["Powerup: Summon Lava Orb [DNT]"] = {
358414,
},
["Powerup: Drop Lava Orb [DNT]"] = {
358415,
},
["Slowing Field"] = {
358416,
},
["Channel: Lava Orb (Can Move) [DNT]"] = {
358417,
378432,
},
["Channel: Lava to Target (Orb) [DNT]"] = {
358418,
},
["Channel: Lava Orb (From Ground) [DNT]"] = {
358419,
},
["Ability Callout Frost Blast 01"] = {
358420,
},
["Ability Callout Frost Blast 02"] = {
358421,
},
["Channel: Sleep Zzz (With Aggro Change) - Head"] = {
358422,
},
["Tempête de la Porte-flamme"] = {
358424,
},
["Boire de l’eau mystique"] = {
358432,
},
["Poignards mortels"] = {
358433,
358434,
358463,
358499,
358516,
},
["Bouclier d’âme figée"] = {
358436,
},
["Souffle forgé d’âmes"] = {
358444,
},
["Flamme forgée d’âmes"] = {
358445,
},
["Cavaliers déchus"] = {
358446,
359018,
},
["Tempête de braises forgées d’âmes"] = {
358448,
358451,
358453,
358454,
358455,
},
["Cavalier déchu"] = {
358456,
358467,
},
["Ability Callout Glacial Wrath 01"] = {
358457,
},
["Ability Callout Glacial Wrath 02"] = {
358458,
},
["Avarice destructrice"] = {
358462,
359014,
},
["9.1 - Torghast Raid - Encounter - Tarragrue - SOUND ONLY [DNT]"] = {
358469,
},
["9.1 - Torghast Raid - Encounter - Eye - SOUND ONLY [DNT]"] = {
358470,
},
["9.1 - Torghast Raid - Encounter - The Nine - SOUND ONLY [DNT]"] = {
358471,
},
["9.1 - Torghast Raid - Encounter - Garrosh Dormazain - SOUND ONLY [DNT]"] = {
358472,
},
["9.1 - Torghast Raid - Encounter - Fatescribe - SOUND ONLY [DNT]"] = {
358473,
},
["9.1 - Torghast Raid - Encounter - Ner'zhul - SOUND ONLY [DNT]"] = {
358474,
},
["9.1 - Torghast Raid - Encounter - Painsmith - SOUND ONLY [DNT]"] = {
358476,
},
["9.1 - Torghast Raid - Encounter - Kel'Thuzad - SOUND ONLY [DNT]"] = {
358478,
},
["Gémissement discordant"] = {
358481,
},
["Afflux cauchemardesque"] = {
358483,
},
["9.1 - Torghast Raid - RP - SOUND ONLY [DNT]"] = {
358487,
},
["9.1 - Torghast Raid - Trash - SOUND ONLY [DNT]"] = {
358489,
},
["9.1 - Torghast Raid - MiniBoss - SOUND ONLY [DNT]"] = {
358490,
},
["9.1 - Torghast Tower - MiniBoss - SOUND ONLY [DNT]"] = {
358491,
},
["9.1 - Torghast Tower - RP - SOUND ONLY [DNT]"] = {
358492,
},
["9.1 - Torghast Tower - Trash - SOUND ONLY [DNT]"] = {
358493,
359213,
},
["Reliquat d’âme"] = {
358495,
},
["Extraction d’éclat"] = {
358498,
},
["[DNT] The Fatescribe Revealed RTC"] = {
358500,
},
["Ability Callout Howling Blizzard 01"] = {
358502,
},
["Ability Callout Howling Blizzard 02"] = {
358503,
},
["Poigne putréfiante"] = {
358506,
},
["Ability Callout Oblivion's Echo 01"] = {
358507,
},
["Ability Callout Oblivion's Echo 02"] = {
358508,
},
["[DNT] Summon Taxi"] = {
358509,
358639,
446629,
},
["Vortex de la mort"] = {
358510,
},
["[DNT] Create Greater Phial"] = {
358512,
},
["Ability Callout Onslaught of the Damned 01"] = {
358514,
},
["Ability Callout Onslaught of the Damned 02"] = {
358515,
},
["Lumière explosive"] = {
358529,
358531,
358533,
358535,
358536,
358537,
},
["Lances valeureuses"] = {
358530,
358799,
},
["Déguisement acceptable"] = {
358541,
358626,
},
["Jaina Conversation Post-RTC"] = {
358542,
},
["Augmentation des chances d’obtenir des reliques"] = {
358545,
361848,
361850,
},
["Kill Credit: Compass Examined"] = {
358547,
},
["Ascenseur"] = {
358551,
},
["[DNT] Summon Pari"] = {
358554,
},
["Mi Obet"] = {
358555,
364807,
364809,
364810,
364813,
364817,
},
["[DNT] Dock Introductions"] = {
358557,
},
["Souffle de compagnon draconique"] = {
358561,
},
["Tutelle implacable"] = {
358562,
358564,
358565,
358566,
358567,
358568,
358569,
358570,
358571,
358572,
359181,
359182,
359183,
359184,
359185,
},
["Faisceau destructeur"] = {
358573,
},
["Copie trompeuse"] = {
358576,
358577,
358578,
358581,
},
["Souffrance déchirante"] = {
358579,
},
["Avancée antrelige"] = {
358580,
358582,
},
["Tempête du Démêleur"] = {
358583,
358584,
358585,
},
["Bombe d’essence"] = {
358587,
1236792,
1236803,
},
["[DNT] Dominated"] = {
358591,
},
["Lame expéditive"] = {
358593,
358594,
358595,
420002,
420003,
420004,
},
["[DNT] Kleia Title Change"] = {
358597,
},
["Nova de douleur"] = {
358598,
},
["Décharge d’anima"] = {
358603,
358604,
358606,
},
["Reset Ritual on Quest Abandon [DNT]"] = {
358605,
},
["Hurlements résonnants"] = {
358612,
358614,
},
["Heurt desséché"] = {
358628,
},
["Jetons du codex des donjons"] = {
358629,
},
["Fardeau érodant"] = {
358636,
},
["Breuvage de lévitation"] = {
358643,
},
["Rupture de stock"] = {
358647,
358650,
},
["[DNT] Nadjia Clone Ping"] = {
358651,
},
["Tourmenteur vaincu"] = {
358652,
},
["[TEMP] Flight"] = {
358658,
},
["[DNT] Placeholder"] = {
358659,
358660,
358661,
358662,
},
["Tourmenteur vaincu - quête achevée"] = {
358664,
},
["[DNT] Update Interactions (Self) (Aura Applied/Removed)"] = {
358675,
},
["[DNT] Generic Spell"] = {
358676,
358677,
358678,
359460,
359461,
359485,
367539,
367540,
367541,
367542,
367543,
367544,
367545,
367546,
367547,
367548,
1288183,
1288898,
},
["[DNT] Necklace Swap"] = {
358680,
},
["Jaithys, la Lame-Prison"] = {
358682,
},
["Pénitence du roi déchu"] = {
358683,
},
["Flammes de l’âme"] = {
358689,
359315,
},
["Ténèbres de l’âme"] = {
358690,
358692,
},
["Rage de l’âme"] = {
358691,
358693,
},
["Festin ombreux"] = {
358695,
358697,
358698,
359253,
359262,
359264,
359266,
},
["Destin fatal"] = {
358699,
},
["Inscription runique"] = {
358700,
358701,
358702,
},
["Autoréplication"] = {
358714,
},
["Morsure subite"] = {
358725,
358730,
},
["Croc aveuglant"] = {
358726,
},
["[DNT] De-level Keystone"] = {
358754,
360058,
418452,
},
["Channel: Earth Orb (From Ground) [DNT]"] = {
358757,
},
["Destin brisé"] = {
358758,
388116,
1237188,
},
["Tourbillon déchaîné"] = {
358762,
358763,
},
["Faim écumante"] = {
358764,
358765,
},
["Création d’ombre"] = {
358767,
},
["[DNT] VO Area Trigger"] = {
358768,
},
["Cri noir"] = {
358769,
},
["Atroce souffrance"] = {
358770,
},
["Liens de malheur"] = {
358773,
358774,
358775,
358776,
358777,
},
["[DNT] Target Check"] = {
358778,
358779,
358781,
358880,
358881,
451806,
},
["Lien de malheur"] = {
358780,
358782,
},
["[DNT] Set Keystone Map: The Necrotic Wake"] = {
358790,
},
["Check for Players - 60 Yards"] = {
358792,
},
["Invocation d’Orkus"] = {
358793,
358795,
},
["Xira la Sournoise"] = {
358796,
358797,
358798,
},
["[DNT] Set Keystone Map: Plaguefall"] = {
358808,
},
["[DNT] Set Keystone Map: Mists of Tirna Scithe"] = {
358809,
},
["[DNT] Set Keystone Map: Halls of Atonement"] = {
358810,
},
["[DNT] Set Keystone Map: Spires of Ascension"] = {
358811,
},
["[DNT] Set Keystone Map: Theater of Pain"] = {
358812,
},
["[DNT] Set Keystone Map: De Other Side"] = {
358813,
},
["[DNT] Set Keystone Map: Sanguine Depths"] = {
358814,
},
["[DNT] Create Rack Area Trigger"] = {
358818,
},
["Vérification des personnages-joueurs - 60 mètres"] = {
358824,
},
["Cosmetic - Hearts Zzz"] = {
358826,
},
["[DNT] Eye Death"] = {
358838,
},
["[DNT] Ping Heart"] = {
358846,
},
["[DNT] Anvil Visual Stuff"] = {
358849,
359363,
},
["Sujet : Ben Howell"] = {
358850,
},
["Surplomb de l’Œil"] = {
358866,
},
["Cornichon"] = {
358882,
},
["Oswald"] = {
358883,
},
["Sassafras"] = {
358884,
},
["Gobelin"] = {
358885,
},
["Moule-à-Gaufres"] = {
358887,
},
["Matefaim"] = {
358888,
},
["Panacée imparfaite"] = {
358889,
358890,
358891,
},
["Potion d’invisibilité"] = {
358900,
463362,
},
["Fiole de sang de Nurgash"] = {
358901,
},
["[DNT] Generic Door Collision Safety"] = {
358902,
},
["L’Histoire de Maldraxxus"] = {
358903,
},
["Journal intime de Denatrius"] = {
358904,
},
["Rouleau de soie"] = {
358905,
},
["Rouleau de richebrocart kyrian"] = {
358906,
},
["Assiette de purians mûrs"] = {
358907,
},
["Gâteau spécial de Kléia"] = {
358908,
},
["Os de Mortanis"] = {
358910,
},
["Morceau de jade"] = {
358911,
},
["Œil de Valinor"] = {
358912,
},
["Flûte vulpérine"] = {
358913,
},
["Harpe de Marasmius"] = {
358914,
},
["Épices aromatiques"] = {
358915,
},
["Épice spéciale d’Au’myza"] = {
358916,
},
["Épée équilibrée"] = {
358917,
},
["Réplique parfaite de Rémornia"] = {
358918,
},
["Porte de la mort en cours de stabilisation"] = {
358921,
},
["[DNT] Hammer"] = {
358923,
359060,
359061,
1314195,
},
["[DNT] Encounter Success Sound/Music"] = {
358924,
},
["[DNT] Encounter Fail Sound/Music"] = {
358925,
},
["Vigilance de garde sacrenuit"] = {
358927,
},
["JZB Test - AT - Level 01"] = {
358932,
},
["[DNT] Scene 11 - Conversation"] = {
358942,
},
["Realign Fate"] = {
358944,
},
["JZB Test - AT - Re-direct"] = {
358946,
},
["JZB Test - AT - Level 02"] = {
358949,
},
["JZB Test - AT - Level 03"] = {
358950,
},
["Chaos Bane Visual Low"] = {
358952,
},
["Chaos Bane Visual High"] = {
358953,
},
["JZB Test - AT - Self Damage"] = {
358955,
},
["JZB Test - AT - Self Damage Trigger"] = {
358956,
},
["Hide [DNT]"] = {
358957,
363702,
395374,
},
["Tendon de feu follet spectral"] = {
358958,
},
["Empennage éthéré"] = {
358959,
},
["Torture éternelle"] = {
358963,
},
["Sombre vent"] = {
358980,
},
["Hurlement perverti"] = {
358983,
},
["[DNT] OOC Visual"] = {
358984,
},
["[DPT] Vérification de disparition"] = {
358987,
},
["JZB Test - AT - Level 04"] = {
359000,
},
["JZB Test - AT - Level 05"] = {
359001,
},
["Dissipation initiale du Sancteforge"] = {
359006,
},
["JZB Test - AT - Player Damage"] = {
359008,
},
["Hippogriffe de Val’sharah"] = {
359013,
},
["[DNT] Hexagon Movement 10 - Summon"] = {
359017,
},
["[DNT] Raid Warning"] = {
359021,
359022,
359023,
359024,
},
["Bouclier d’énergie de négociant - cosmétique"] = {
359026,
},
["Bond vertical de compagnon draconique"] = {
359029,
},
["Stimulateur de Firim"] = {
359037,
359047,
359055,
359088,
359089,
363057,
363064,
363069,
},
["Éruption du sol"] = {
359041,
460449,
1242556,
1242587,
1242588,
},
["JZB Test - Area Trigger Ricochet Object"] = {
359043,
},
["Automa motivé"] = {
359044,
363085,
},
["Kill Credit - POI (+ Conversation) [DNT]"] = {
359048,
},
["Q01 Conversation"] = {
359049,
375714,
},
["JZB Test - Area Trigger Ricochet - Visual Hit"] = {
359050,
},
["Test Aura - Purple Flame"] = {
359052,
},
["Test Aura - Purple Flame (No Icon)"] = {
359054,
},
["Plein"] = {
359057,
359071,
359725,
},
["Annuler les projectiles"] = {
359059,
},
["Legion Timewalking Marker"] = {
359069,
363386,
},
["Afflux d’éternité"] = {
359073,
359077,
359090,
382411,
387839,
431191,
431192,
431238,
431251,
},
["Châssis d’Automa contrôlé"] = {
359074,
359075,
359737,
359738,
359739,
359740,
},
["Smoke Bomb [DNT]"] = {
359080,
},
["Signe de la Légion"] = {
359082,
},
["[DND] RRR Set My Name - Car A"] = {
359083,
},
["[DND] RRR Set My Name - Car B"] = {
359084,
},
["[DND] RRR Set My Name - Car C"] = {
359085,
},
["[DND] RRR Set My Name - Car D"] = {
359086,
},
["[DND] RRR Set My Name - Car E"] = {
359087,
},
["[PH] Worm Boss Phase"] = {
359094,
},
["Charge de destrier déchu"] = {
359096,
},
["[DNT] Credit: Nu-arak"] = {
359097,
},
["Sort d’apparition cosmétique"] = {
359107,
},
["[DNT] Activate GCD"] = {
359115,
391221,
},
["Aura de transport de caisse de négociant"] = {
359120,
},
["[DNT] Kill Credit to Player Only"] = {
359121,
359814,
360359,
440036,
443567,
443797,
443798,
},
["Al’firim"] = {
359125,
},
["Saezurah"] = {
359126,
},
["[DNT] Ping: Automa Console"] = {
359127,
},
["[DNT] Ping: Pari Defended"] = {
359130,
},
["[DNT] Credit: Main Console"] = {
359131,
},
["Kill Credit: Q5 Visit [DNT]"] = {
359133,
},
["Open Window: Black Dragon - Assault Tent [DNT]"] = {
359136,
},
["Contribute: Writ of Construction (1) [DNT]"] = {
359137,
},
["Cryptes Cosmiques 1"] = {
359139,
},
["Cryptes Cosmiques"] = {
359140,
359141,
359268,
},
["Need: Resource 1 [DNT]"] = {
359142,
},
["Cryptes Cosmiques 2"] = {
359143,
},
["Ping Add"] = {
359145,
},
["[DNT] Credit: Pari Defended"] = {
359146,
},
["Phase bestiale"] = {
359148,
},
["Non autorisé"] = {
359149,
},
["[PH] Test: Summon"] = {
359153,
359157,
359161,
359162,
359200,
},
["Fuite d’âme"] = {
359154,
},
["Choice: Black Dragon - Assault Forge [DNT]"] = {
359155,
},
["Choice: Black Dragon - Assault Barricade [DNT]"] = {
359160,
},
["Étape du scénario des terres survoltées"] = {
359163,
},
["Objective: Ritual [DNT]"] = {
359165,
},
["Bouclier du brise-siège"] = {
359166,
},
["Vague sauvage"] = {
359179,
},
["Summon: Baron Flaka [DNT]"] = {
359186,
},
["Contribute: Tempered Djaradin Steel (5) [DNT]"] = {
359207,
},
["Nuage de progénium"] = {
359212,
},
["Assaut sur le donjon du Fléau-des-Dragons"] = {
359214,
},
["Allées du tourment"] = {
359215,
},
["Siège de lave"] = {
359216,
359217,
},
["Grenades d’obsidienne"] = {
359218,
},
["Forgesiège Thrasix"] = {
359219,
},
["Explosif d’obsidienne"] = {
359220,
359221,
},
["Bolstering Visual [DNT]"] = {
359223,
359224,
},
["Open Window: Explorer- Climbing Gear (Dirt) [DNT]"] = {
359225,
},
["Looted Chest [DNT]"] = {
359227,
367344,
},
["Vombata cœur-léger"] = {
359229,
},
["Flaire-cristaux curieux"] = {
359230,
365064,
},
["Vombata assombri"] = {
359231,
365065,
},
["Vombata décoré"] = {
359232,
365068,
},
["Roi-de-magma darjonic"] = {
359234,
},
["Forme de récupération"] = {
359235,
360859,
362610,
368835,
419938,
},
["Forme de transfert"] = {
359236,
361557,
368950,
},
["Open Window: Blue Dragon - Teleport [DNT]"] = {
359239,
},
["Prisme de construction"] = {
359240,
},
["Rayon de réceptacle"] = {
359245,
359254,
},
["Réseau de téléportation du Guet"] = {
359246,
},
["Annulation de Révélation"] = {
359255,
359256,
},
["[DNT] Proto Avian Periodic Bird Call - Sound Only"] = {
359259,
},
["Désintégration focalisée"] = {
359265,
359269,
359270,
1282110,
},
["Cryptes Cosmiques 4"] = {
359267,
},
["[DNT] Generic - Wind Channel Omni"] = {
359272,
},
["[DNT] Generic - Wind Missile with Precast"] = {
359273,
},
["[DNT] Generic - Wind Missile with Precast, Drunken"] = {
359274,
},
["Proto-cerf oint"] = {
359276,
},
["Destrier de Zereth scindé"] = {
359277,
365042,
},
["Coursemort"] = {
359278,
365045,
},
["Granule de genèse"] = {
359281,
},
["[DNT] Kill Credit: Scryer"] = {
359283,
},
["Sac à dos de Navarro"] = {
359307,
},
["Manifestation d’holotype protoformel"] = {
359314,
},
["Wen Lo, Raz des rives"] = {
359317,
},
["Grimoire volant"] = {
359318,
},
["Central Circle Area Trigger Test"] = {
359331,
},
["Pillar Hole Area Trigger Test"] = {
359332,
},
["Marmite de soupe de cailloux vide"] = {
359333,
359340,
364567,
364608,
},
["Trait de rétablissement"] = {
359334,
},
["Fenêtre de construction : marmite de soupe de cailloux vide"] = {
359335,
},
["Préparer la marmite de soupe de cailloux"] = {
359336,
},
["Étoile de déconstruction"] = {
359337,
},
["Déconstruction"] = {
359338,
360246,
},
["Contribute Ingredients - Stone Soup (DNT)"] = {
359342,
359924,
359925,
359927,
},
["[DND] Dance Crew A - Represent!"] = {
359344,
},
["[DND] Dance Crowd Cheer"] = {
359345,
},
["Nécro-seigneurs - Réinitialiser TOUT l’historique de congrégation"] = {
359346,
359823,
},
["Venthyrs - Réinitialiser TOUT l’historique de congrégation"] = {
359347,
359821,
},
["Faë nocturnes - Réinitialiser TOUT l’historique de congrégation"] = {
359349,
359819,
},
["[DNT] Kodah Conversation"] = {
359351,
},
["[DND] Dance Crew B - Represent!"] = {
359352,
},
["[DND] Dance Crew C - Represent!"] = {
359353,
},
["[DNT] Sound Test - LotP Spell Attachment"] = {
359358,
},
["Destruction de plafond"] = {
359360,
},
["Vespoïdé ailes-de-bronze"] = {
359364,
365047,
},
["Credit - Animaflow Used  [DNT]"] = {
359365,
},
["Apix"] = {
359366,
365048,
},
["Morgoptère forgé"] = {
359367,
365049,
},
["[DNT] Send Big Jellyfish Rise Event"] = {
359370,
},
["[DNT] Progenitor Hologram"] = {
359371,
360293,
},
["Raptora antradapté"] = {
359372,
365051,
},
["Raptora planeur"] = {
359373,
365052,
},
["Protection de négation"] = {
359374,
359375,
359414,
},
["Hélicidé de bronze"] = {
359376,
365073,
},
["Prototype de lestopode raté"] = {
359377,
365074,
},
["Hélicidé écarlate"] = {
359378,
365076,
},
["Aurélidé chatoyant"] = {
359379,
},
["Traqueur des profondeurs"] = {
359380,
},
["Aurélidé cryptique"] = {
359381,
},
["[DNT] CastReagentSpell"] = {
359382,
},
["Barrière antrelige"] = {
359386,
},
["[DND] Kill Credit: Easy Pass"] = {
359388,
},
["[DND] Kill Credit: Easy Victory"] = {
359389,
},
["[DND] Kill Credit: Medium Pass"] = {
359390,
},
["[DND] Kill Credit: Medium Victory"] = {
359391,
},
["[DND] Kill Credit: Hard Pass"] = {
359392,
},
["[DND] Kill Credit: Hard Victory"] = {
359393,
},
["[DND] Kill Credit: Fail"] = {
359394,
},
["Clampant de la Genèse"] = {
359401,
365055,
},
["Rampant tarachnidé"] = {
359402,
365056,
},
["Glisseuse ineffable"] = {
359403,
365057,
},
["Marche-mort déformé par le désert"] = {
359407,
},
["Baiser divin d’Ohn’ahra"] = {
359408,
395644,
},
["Loutrèke de marchand d’Iskaara"] = {
359409,
},
["Zone de négation"] = {
359410,
},
["[DNT] Summon Ambusher"] = {
359411,
396863,
397619,
405873,
1255841,
1256128,
1256220,
1267174,
},
["Bufonidé plaque-d’or"] = {
359413,
365058,
},
["Pélagos"] = {
359416,
359417,
365838,
365839,
},
["Aura to check for grouped interact(DNT)"] = {
359418,
},
["[DND] Automa Core"] = {
359419,
},
["Piège de confinement"] = {
359426,
359446,
359447,
359451,
359452,
359717,
360395,
360396,
360615,
365811,
368774,
1218997,
1218998,
1219003,
1219029,
1219031,
},
["Noyau d’Automa"] = {
359427,
359982,
359983,
},
["[DNT] Test Sound Progenitor Bolt"] = {
359428,
},
["[DNT] Ping Clones 2"] = {
359443,
},
["TEST [DNT]"] = {
359444,
},
["credit [DNT]"] = {
359448,
359449,
},
["Vezzeran Teleport [DNT]"] = {
359450,
},
["Données de recherches recueillies"] = {
359456,
},
["[DNT] Sorceress MC Immunity"] = {
359457,
},
["Allonge de phase"] = {
359459,
},
["Recueillir des données"] = {
359462,
},
["Derviche danseur"] = {
359464,
359466,
359468,
359469,
},
["Dispersion émergente"] = {
359474,
},
["Play IGC: Anduin"] = {
359476,
359477,
367159,
},
["Noyau de domination"] = {
359480,
359481,
359483,
359484,
361110,
},
["[DNT] Generic Primus Image Shader"] = {
359482,
},
["Proto-verrou fuguéal"] = {
359488,
366046,
366108,
},
["Broyage de masse de fondalées"] = {
359490,
},
["Prospection de masse de progénium"] = {
359492,
},
["Lien stygien"] = {
359493,
},
["[DNT] Test Sound Progenitor Nova"] = {
359497,
},
["[DNT] Test Sound Progenitor Big Cone"] = {
359498,
},
["[DNT] Test Sound Progenitor Big Bolt"] = {
359499,
},
["[DNT] Wave Event Cover"] = {
359501,
},
["[DNT] Ping Actors"] = {
359504,
359628,
412749,
},
["[DNT] Broker Flare Area Trigger"] = {
359506,
},
["Désobscurateur"] = {
359507,
},
["[DNT] Ping Taelia"] = {
359508,
},
["Anima Cell Spawn Cover [DNT]"] = {
359509,
},
["Heaume de domination"] = {
359513,
359591,
359691,
363749,
},
["[DNT] Fight Me"] = {
359516,
},
["[DNT] Ping Darion"] = {
359519,
361406,
361408,
},
["Interférences statiques"] = {
359525,
},
["Ping de la cible"] = {
359527,
359697,
363153,
444293,
},
["[DNT] Accept Quest Conversation"] = {
359529,
},
["18e anniversaire de WoW"] = {
359530,
},
["Catalyseur de création 1"] = {
359535,
},
["Catalyseur de création 2"] = {
359536,
},
["Heurt de dissuasion"] = {
359538,
},
["[DNT-TEST] Leg Day"] = {
359540,
},
["[DNT-TEST] Temporary Death Screen Effect"] = {
359541,
},
["[DNT-TEST] Time To Save Friends!"] = {
359542,
},
["Mémorisation"] = {
359543,
367488,
},
["Rempart imprégné"] = {
359544,
359547,
359567,
},
["Destrier de Zereth carcinisé"] = {
359545,
},
["Appât à placoderme précurseur"] = {
359558,
},
["Invocation d’archétype de concentration"] = {
359559,
},
["[DNT] First Fragment"] = {
359563,
359564,
359583,
},
["[DNT] Second Fragment"] = {
359568,
359569,
359586,
},
["[DNT] Third Fragment"] = {
359570,
359572,
359588,
},
["Carte de reconnaissance - sélection de Tourment terminée"] = {
359574,
},
["[DNT] Cancel All Fragments"] = {
359576,
},
["[DNT] Cancel First Fragment"] = {
359577,
},
["[DNT] Cancel Second Fragment"] = {
359578,
},
["[DNT] Cancel Third Fragment"] = {
359579,
},
["Saut de l’Antre vers Tourment"] = {
359581,
359582,
},
["JDP - Test - Enchants"] = {
359584,
},
["Picorage sanglant"] = {
359587,
366075,
},
["[DNT] Ping Librarian"] = {
359589,
359598,
},
["Dérésolution"] = {
359590,
359608,
359610,
359686,
359687,
359694,
360375,
364345,
364391,
366365,
368741,
},
["[DNT] Ping Clones in Site Vo"] = {
359594,
},
["[DNT] Add Helm Aura"] = {
359595,
},
["[DNT] Award Kill Credit"] = {
359597,
371645,
405856,
407132,
407140,
407673,
414622,
419847,
421803,
422395,
423524,
465495,
468507,
1213281,
1213775,
1213800,
1225829,
},
["[DNT] Cancel Helm Override"] = {
359603,
},
["Invocation d’écho résonnant"] = {
359604,
},
["Invocation de noyau omnipotentiel"] = {
359605,
},
["Invocation de Géordy"] = {
359606,
},
["Kill Credit: Destroy Rubble 1 [DNT]"] = {
359611,
},
["Kill Credit: Destroy Rubble 2 [DNT]"] = {
359613,
},
["Ping Worker Automa [DNT]"] = {
359614,
},
["Kill Credit: Destroy Rubble 3 [DNT]"] = {
359615,
},
["[DNT] Progenitor Barrier"] = {
359616,
},
["[DNT] Ping Bolvar"] = {
359619,
359646,
},
["Rusarde libérée"] = {
359622,
},
["Préparatifs"] = {
359626,
361416,
361468,
361647,
422072,
},
["Coup flétrissant"] = {
359629,
361415,
361435,
},
["Console référentielle"] = {
359636,
},
["[DNT] Summon Bolvar's Memories"] = {
359645,
364702,
364704,
364705,
364706,
364710,
364711,
},
["[DNT] Rana Frightened"] = {
359652,
},
["Barrage de dispersion"] = {
359653,
359684,
},
["[DNT] Reforge the Helm"] = {
359654,
},
["Égide de la Mange-tempêtes"] = {
359655,
369431,
},
["Ve'nish Flee at Max Level (DNT)"] = {
359656,
},
["Marque d’artisan IV"] = {
359661,
359662,
359663,
359664,
359665,
359666,
},
["[DND] Guardian Pings Automa 01"] = {
359667,
},
["Morsure frénétique"] = {
359668,
},
["Marque d’artisan des Fondateurs"] = {
359669,
359670,
359671,
359672,
359673,
359674,
},
["[DND] Guardian Pings Automa 02"] = {
359675,
373898,
},
["[DNT] Ramasser un colis"] = {
359676,
},
["[DND] Summoner Gossip"] = {
359677,
361494,
363310,
},
["S’équiper du sort"] = {
359678,
359719,
360131,
},
["Nécessaire de renforcement de bouclier"] = {
359679,
},
["[DND] Awaken Visual"] = {
359680,
},
["Kill Credit: Q5 Door [DNT]"] = {
359695,
},
["Vague d’oblitération"] = {
359698,
359704,
},
["Imprégné d’énigments"] = {
359699,
},
["Vestige de l’Éternel"] = {
359700,
359701,
359702,
359703,
},
["Progenityper"] = {
359705,
},
["{DNT} Cancel Shield Repair Aura"] = {
359707,
},
["[DNT] First Complex"] = {
359709,
},
["Invocation d’un géant antrelige"] = {
359711,
359712,
},
["Door Shield [DNT]"] = {
359718,
},
["Rayon de lumière désintégrante"] = {
359720,
360977,
360990,
361298,
361309,
361312,
364231,
364317,
367144,
373760,
},
["[DNT] Cancel Helm of Domination"] = {
359721,
},
["[DNT] Cancel Summoned Giant"] = {
359722,
},
["[DNT] Ping Summoned Giant"] = {
359723,
},
["Cerclage visuel"] = {
359724,
1284549,
},
["Chevaucher Kbato"] = {
359726,
359730,
},
["Contrat : les Éclairés"] = {
359731,
},
["Piétinement ralentissant"] = {
359733,
},
["Déflagration cratériforme"] = {
359734,
360010,
},
["[DNT] Sort générique"] = {
359735,
359736,
},
["Frappe disloquante"] = {
359743,
},
["Assaut résonnant"] = {
359749,
359750,
360064,
},
["Énergie divergente"] = {
359752,
359940,
},
["Quest Launch - Ch 6 Breadcrumb Quest Name TBD [DNT] - DEPRECATED"] = {
359753,
},
["Periodic Push - Breadcrumb Name TBD (DNT)"] = {
359754,
},
["[DNT] Réduction de dégâts"] = {
359757,
359759,
},
["[DNT] Kill Credit to Player"] = {
359758,
466468,
},
["Invocation d’archétype de découverte"] = {
359760,
},
["Placement de vive-pierre"] = {
359762,
},
["Kbato Kai"] = {
359763,
},
["Coup de poing de Kbato"] = {
359764,
359765,
},
["Scarabidé de Pocopoc"] = {
359766,
},
["[DNT] Calèche du prince - nettoyage"] = {
359767,
},
["Push Quest 2 [DNT]"] = {
359769,
},
["Fouissage vorace"] = {
359770,
359777,
364893,
366399,
},
["Chasse dans les Terriers"] = {
359772,
},
["[DNT] Ping Wave Controller"] = {
359773,
365507,
},
["[DNT] Ongoing Wave"] = {
359774,
365508,
366169,
407180,
},
["[DNT] Wave 2 Complete"] = {
359775,
365512,
473500,
},
["[DNT] Wave 4 Complete"] = {
359776,
365514,
473516,
},
["Poussière d’éphémère"] = {
359778,
360104,
360106,
},
["[DNT] Les Nathrezim - Déclencheur du combat contre Mal’Ganis"] = {
359780,
},
["[DNT] Warning Aura B"] = {
359782,
},
["[DNT] Ping Wave Controller- Wave Complete"] = {
359783,
},
["[DNT] Défaite de Mal’Ganis - Incantation forcée"] = {
359784,
},
["Contrat : négociants éclairés"] = {
359786,
},
["[DNT] Warning Aura A"] = {
359787,
},
["Système hydraulique - milieu vers bas"] = {
359788,
},
["Système hydraulique - bas vers milieu"] = {
359789,
},
["Système hydraulique - milieu vers haut"] = {
359790,
},
["Noyau imprégné"] = {
359792,
359800,
359803,
360027,
},
["Boutures virevoltantes"] = {
359793,
361361,
},
["Système hydraulique - haut vers milieu"] = {
359795,
},
["Système hydraulique - bas vers haut"] = {
359796,
},
["Quest Launch - Ch 7 Breadcrumb Quest  \"Our Only Hope\" (MDE)"] = {
359798,
},
["Periodic Push - Breadcrumb Name \"Our Only Hope\""] = {
359799,
},
["Système hydraulique - haut vers bas"] = {
359802,
},
["Murkastrasza"] = {
359805,
},
["[DNT] Second Complex"] = {
359806,
},
["[DNT] Third Complex"] = {
359807,
},
["[DNT] Dust Aura Trigger"] = {
359808,
},
["Chaînes d’oppression"] = {
359809,
359811,
362631,
434691,
434710,
434712,
440310,
},
["[DND] Ride Vehicle"] = {
359810,
363302,
},
["Invocation de vombata fouisseur"] = {
359813,
},
["Aura menaçante"] = {
359815,
364874,
},
["Vol onirique"] = {
359816,
362361,
362362,
363502,
},
["Croissance de Progéniteur"] = {
359822,
362574,
364363,
},
["Auto-désarticulation"] = {
359825,
359827,
359840,
359864,
359865,
359885,
359887,
360401,
360402,
360546,
},
["Contrôler le robot des Progéniteurs"] = {
359826,
},
["Progenitor Bot Area Trigger - Damage"] = {
359830,
},
["Tarachnidé de Pocopoc"] = {
359831,
},
["9.2 Orbe porteur"] = {
359832,
},
["Quitter le robot des Progéniteurs (téléportation)"] = {
359833,
},
["Quitter le robot des Progéniteurs (sans téléportation)"] = {
359834,
},
["Builder Charge [DNT]"] = {
359835,
},
["Hélicidé de Pocopoc"] = {
359836,
},
["Credit - Fractal Formation A Examined  [DNT]"] = {
359837,
},
["9.2 Utiliser l’orbe"] = {
359841,
},
["Tisse-Rêves enchevêtré"] = {
359843,
},
["[DND] Summon Guardian"] = {
359848,
},
["Toutes les colonnes en haut"] = {
359849,
},
["Cosmetic - State Dead (Animation Kit) JIRO"] = {
359850,
},
["Arme improvisée"] = {
359851,
359852,
},
["Toutes les colonnes au milieu"] = {
359853,
},
["Toutes les colonnes en bas"] = {
359854,
},
["Drakks"] = {
359855,
},
["Lancer « d’arme »"] = {
359859,
359860,
},
["Invocation d’archétype de mouvement"] = {
359863,
},
["Vombata de Pocopoc"] = {
359866,
},
["Potion de soins cosmiques"] = {
359867,
359870,
},
["Arabesque excessive"] = {
359871,
359873,
364144,
},
["Géomentaire de Pocopoc"] = {
359878,
},
["Robot de lancer"] = {
359880,
359886,
},
["9.2 Robot porteur"] = {
359884,
},
["Rune de Vantus : sépulcre des Fondateurs"] = {
359889,
359890,
},
["Rune de Vantus : système de défense des Progéniteurs"] = {
359892,
359893,
},
["Invocation d’archétype d’animation"] = {
359898,
},
["Collision de colonne"] = {
359899,
359900,
369387,
369388,
},
["Tunnel spatiotemporel dévorant"] = {
359908,
359913,
},
["Invocation de la cellule d’anima A [DNT]"] = {
359912,
},
["Invocation de la cellule d’anima B [DNT]"] = {
359914,
},
["Invocation de la cellule d’anima C [DNT]"] = {
359915,
},
["Invocation de la cellule d’anima D [DNT]"] = {
359916,
},
["Kill Credit: Q6 Console 1 [DNT]"] = {
359918,
},
["Kill Credit: Q6 Console 2 [DNT]"] = {
359919,
},
["Kill Credit: Q6 Console 3 [DNT]"] = {
359920,
},
["Kill Credit: Q6 Console 4 [DNT]"] = {
359921,
},
["Kill Credit: Q6 Console 5 [DNT]"] = {
359922,
},
["Ping d’Éméni"] = {
359926,
},
["In Area"] = {
359928,
},
["Distribution de codex référentiel"] = {
359931,
},
["[PH] Color Picker"] = {
359935,
},
["Âme de poulet"] = {
359938,
359939,
},
["Cape réfringente"] = {
359942,
},
["Révéler la vérité"] = {
359944,
},
["Embrasement de rayons jumeaux"] = {
359946,
},
["Rayons jumeaux"] = {
359947,
361890,
},
["Courroux d’Automa"] = {
359948,
},
["Invocation d’un annélidé"] = {
359952,
},
["Nom"] = {
359953,
},
["[DNT] Damage Self"] = {
359954,
},
["``[DNT] Damage"] = {
359955,
},
["[DNT] Ping Wave Controller - Quest Accept"] = {
359957,
},
["Griffes sangsues"] = {
359960,
359964,
362714,
366549,
366550,
366553,
},
["Veines ouvertes"] = {
359963,
366551,
},
["Âme de loutre"] = {
359968,
},
["Âme de chat"] = {
359974,
},
["Mâche-faille"] = {
359975,
359976,
},
["Malaxer"] = {
359977,
},
["Dismiss Core Bot (DNT)"] = {
359984,
},
["Impact éphémère"] = {
359985,
359986,
360023,
360024,
360029,
360094,
360129,
360130,
},
["Cascade protoformelle"] = {
359987,
363018,
364652,
368853,
},
["Boulotté"] = {
359991,
},
["Invocation d’un lapin de poussière"] = {
359993,
359994,
},
["[DND] Ride Customizer Vehicle"] = {
359995,
},
["[DND] Ping Customizer Vehicle for Indirect Ride"] = {
359997,
},
["[PH] Override Spells"] = {
360002,
},
["Maintien de confinement"] = {
360005,
360011,
360368,
360383,
360387,
},
["Nuée de charognards"] = {
360006,
360008,
360012,
360015,
360017,
360181,
360182,
360189,
360386,
366573,
366574,
366575,
366578,
368033,
368063,
},
["Noyau d’Automa régulé par magie"] = {
360007,
360072,
360073,
360074,
},
["Cieux familiers"] = {
360009,
366646,
},
["Prototissu cosmique"] = {
360013,
360045,
361020,
361394,
},
["Infusion : purification de cadavre"] = {
360014,
360046,
360065,
360942,
360943,
},
["Pierre d’harmonisation lagammique"] = {
360016,
},
["[DND] Leave Vehicle Customizer"] = {
360018,
},
["[DND] Ping Pocopoc to Leave Customizer Vehicle"] = {
360019,
},
["Identité choisie"] = {
360022,
384590,
403617,
1253989,
1253991,
1253992,
},
["Zone éphémère"] = {
360025,
},
["Ping de Saezurah"] = {
360026,
},
["Recherche de la cache des traîtres"] = {
360030,
},
["Lapin de poussière"] = {
360031,
},
["Annulation d’invocation d’un lapin de poussière"] = {
360032,
360034,
},
["[DND] Aggressive Coroutines Activated"] = {
360033,
},
["[DNT] Ping Summoned Bunny"] = {
360035,
},
["Ping de Pélagos"] = {
360036,
},
["Fiery Death [DNT]"] = {
360038,
},
["Invocation d’un protecteur"] = {
360039,
360040,
366546,
},
["Invocation d’un traqueur"] = {
360041,
360042,
},
["Invocation d’un soigneur"] = {
360043,
360044,
},
["Protocoles offensifs activés"] = {
360048,
},
["Croissance explosive"] = {
360049,
364344,
364347,
},
["Throw Explosive [DEPRECATED]"] = {
360051,
360052,
},
["Trait entravé"] = {
360059,
365353,
1243573,
},
["[DNT] Ping Kyrian"] = {
360060,
},
["[DNT] Cancel All the Things"] = {
360061,
361281,
},
["[DND] Core as Vehicle Mount - Passenger Visual"] = {
360062,
},
["Déploiement de Pocopoc"] = {
360063,
362038,
365521,
},
["Antrelié"] = {
360066,
360294,
361471,
364982,
},
["Biting Cold [DNT]"] = {
360068,
},
["Heurtoir violent"] = {
360070,
},
["Carnage [DNT]"] = {
360071,
},
["Détonation régulée par magie"] = {
360075,
},
["Invocation de Pocopoc"] = {
360078,
362639,
},
["[DNT] Tank Combo"] = {
360079,
406221,
},
["[DNT] Dust Bunny Summoned Text"] = {
360085,
},
["Calibrage de l’oubli"] = {
360087,
360091,
360099,
360116,
360309,
360310,
},
["Extensions de voile air-pur"] = {
360088,
360367,
360975,
},
["Hurlement incapacitant"] = {
360096,
},
["Mal des transferts"] = {
360098,
},
["Réceptacle"] = {
360100,
411422,
},
["Noyau mystérieux"] = {
360103,
},
["Renvoyer le noyau d’Automa"] = {
360105,
},
["Fissure éphémère"] = {
360113,
360114,
361002,
367838,
},
["Intervalle A : mécanisme de l’oubli"] = {
360117,
},
["[DNT] Grant Keystone (Timeworn)"] = {
360118,
1255960,
},
["[DND] [Gossip] Catch a Ride"] = {
360119,
},
["Choisir le soigneur"] = {
360120,
},
["Choisir le traqueur"] = {
360121,
},
["Choisir le protecteur"] = {
360122,
},
["Bannière tourmentée des opportuns"] = {
360123,
360124,
},
["Matrice de la Genèse erratique"] = {
360126,
360370,
361287,
},
["School Absorb Test"] = {
360128,
},
["[DND] Mountable Automa Core"] = {
360132,
},
["Proto-verrou toccatien"] = {
360133,
},
["Intervalle B : mécanisme de l’oubli"] = {
360136,
},
["Intervalle C : mécanisme de l’oubli"] = {
360137,
},
["Poids de la création"] = {
360138,
},
["Intervalle D : mécanisme de l’oubli"] = {
360139,
},
["Intervalle E : mécanisme de l’oubli"] = {
360140,
},
["Intervalle F : mécanisme de l’oubli"] = {
360141,
},
["Sacrifice forcé"] = {
360143,
360147,
},
["Fardeau de la création"] = {
360144,
},
["Appréhension effroyable"] = {
360145,
360146,
366633,
366634,
},
["Détonation d’effroi"] = {
360148,
360212,
366474,
366475,
366635,
},
["Aura de protection contre la dépravation"] = {
360152,
},
["Chest Unlocked"] = {
360153,
364401,
365290,
370679,
},
["Granule instable"] = {
360159,
362601,
362622,
362623,
362932,
364485,
366027,
366708,
366714,
},
["Inversion de la densité"] = {
360160,
360169,
360170,
360424,
},
["Résolution fragmentée"] = {
360162,
360256,
360257,
},
["Oubli"] = {
360180,
362319,
364528,
364531,
368962,
368963,
368964,
370133,
370134,
391567,
401951,
401952,
405291,
405293,
406436,
407222,
410086,
410636,
417537,
1229325,
1229326,
1229327,
1230666,
1249077,
},
["Ailes scintillantes"] = {
360184,
},
["Surcharge cosmique"] = {
360185,
1239578,
1239579,
1239582,
},
["Insatiabilité"] = {
360193,
446788,
446794,
446837,
1252863,
1252865,
},
["Marque létale"] = {
360194,
470679,
1248010,
},
["Proto-verrou glissandien"] = {
360196,
360197,
365273,
},
["Unlock"] = {
360198,
364397,
364411,
},
["Pic de création"] = {
360201,
360202,
360203,
360224,
},
["Désarticulation formelle"] = {
360210,
360211,
360217,
360219,
360220,
360221,
360222,
360225,
360226,
360230,
360805,
360938,
360939,
360940,
360941,
360993,
361026,
361518,
362890,
362900,
},
["Façonnage"] = {
360227,
362005,
366628,
441849,
444278,
},
["Trait cosmique"] = {
360228,
366387,
366685,
470222,
1281764,
1286241,
},
["Bond de la reine de l’hiver"] = {
360231,
},
["Conclusion de Résolution fragmentée"] = {
360236,
},
["Forme effondrée"] = {
360240,
},
["Rêves troublants"] = {
360241,
360262,
},
["Bond du Primat"] = {
360243,
360550,
370047,
},
["Bond de l’archonte"] = {
360245,
360544,
370048,
},
["Repoussement d’Automa"] = {
360247,
},
["[DND] Stats Increased"] = {
360248,
364142,
},
["[DND] Stats Increased 1"] = {
360251,
},
["[DND] Stats Increased 2"] = {
360252,
},
["[DND] Stats Increased 3"] = {
360253,
},
["Interior Locus Formulation Visual (DNT)"] = {
360254,
},
["Teleport to Platform 0 (DNT)"] = {
360255,
364014,
},
["Éclair de mélancolie"] = {
360259,
361251,
364240,
},
["[DNT] Automa Explosion"] = {
360263,
},
["Pylône de confluence"] = {
360264,
360266,
360278,
360297,
},
["Malédiction léthargique"] = {
360265,
457149,
},
["[DNT] Defective"] = {
360267,
},
["Surcharge d’Automa"] = {
360268,
360280,
},
["Oblitération canalisée"] = {
360270,
360271,
360272,
360273,
},
["Rune de damnation"] = {
360279,
360281,
360282,
360336,
},
["[DNT] AIcast Summon Ambusher"] = {
360285,
},
["Teleport to Vessel Chamber (DNT)"] = {
360290,
},
["Credit - Vessel Obtained [DNT]"] = {
360291,
},
["[DNT] Sequence Started"] = {
360296,
},
["Teleport to Firim's Cave [DNT]"] = {
360298,
},
["[DND] Gossip - Pet to Dismount"] = {
360299,
},
["Essaim de décomposition"] = {
360300,
360302,
},
["Paramétrage de la disposition du sol P1"] = {
360301,
},
["Essaim d’ombres"] = {
360303,
360304,
},
["Réinitialiser l’arbre de talents"] = {
360305,
},
["Phase 3 Setup"] = {
360311,
},
["[DNT] Unending Hunger Trigger Check"] = {
360314,
360315,
},
["Pierre d’essence de dévoreur"] = {
360317,
360980,
360984,
368212,
},
["Cire pour armure roborative"] = {
360318,
361118,
},
["Sentinelle de suppression"] = {
360320,
},
["Début de la séquence"] = {
360321,
360330,
360341,
360343,
360344,
360345,
360346,
360347,
},
["Renforcement cosmique"] = {
360322,
361490,
},
["[DNT] Visible Invisibility Aura"] = {
360331,
},
["Éruption cosmique"] = {
360335,
365882,
},
["Modification de vitesse de monture : monture volante/aquatique légendaire"] = {
360339,
},
["Mucus gluant"] = {
360340,
362897,
362899,
401205,
},
["Maintien d’invocation : Nadjia la Lame fantôme"] = {
360342,
},
["Flux reprocesseur"] = {
360349,
360352,
360510,
},
["Visual Effect"] = {
360350,
375645,
},
["Coquille barrière"] = {
360351,
361447,
},
["Rituel d’osséine"] = {
360354,
},
["Conversion énergétique"] = {
360355,
360357,
360361,
360362,
366687,
},
["Porte répulsive"] = {
360363,
},
["Brèche lumineuse"] = {
360364,
},
["[DNT] Site Vo Lock Visual"] = {
360369,
},
["Flagellation de domination"] = {
360372,
},
["Harmonisation impie"] = {
360373,
360379,
364540,
364541,
367290,
367874,
369078,
},
["Essaim ravageur"] = {
360374,
360376,
360377,
},
["Toucher de domination"] = {
360382,
360430,
},
["WIDGET WORKSHOP Dummy Aura - (ADC)"] = {
360385,
},
["Modification de vitesse de monture : monture volante/aquatique épique"] = {
360388,
},
["Invocation d’archétype de sérénité"] = {
360389,
},
["Modification de vitesse de monture : monture volante/aquatique standard"] = {
360390,
},
["[DNT] Summon Al'dalil"] = {
360392,
},
["[DNT] Summon Al'dalil and Rana"] = {
360393,
},
["[DNT] Summon Rana"] = {
360394,
},
["Effondrement lacunaire"] = {
360405,
360411,
366078,
},
["Retombées mortelles"] = {
360406,
},
["Éjection de noyau"] = {
360410,
360413,
},
["Impact pneumatique"] = {
360414,
},
["Sans défense"] = {
360415,
},
["Infiltration d’effroi"] = {
360417,
360717,
366490,
},
["Fracasse-esprit"] = {
360420,
362202,
},
["[DNT] Skolex Beauty Stuff"] = {
360422,
},
["Terre impie"] = {
360425,
374271,
},
["Visite privée"] = {
360426,
360434,
360435,
},
["Invocation de vombata"] = {
360427,
},
["Kill Credit: Q4 Wave Start [DNT]"] = {
360436,
},
["Q4 Wave Start Backup [DNT]"] = {
360437,
},
["Q4 Wave 1 Conversation [DNT]"] = {
360438,
},
["Q4 Wave 2 Conversation [DNT]"] = {
360439,
},
["Q4 Wave 3 Conversation [DNT]"] = {
360440,
},
["Q4 Wave 4 Conversation [DNT]"] = {
360441,
},
["Kill Credit: Q4 Wave Complete [DNT]"] = {
360442,
},
["10.0 Dragon Companion - Racing Minigame - Race Start Gate"] = {
360443,
},
["Sphéra Mortis"] = {
360454,
360463,
360477,
360488,
},
["Respect de Jani"] = {
360455,
},
["Âme de sauride"] = {
360456,
},
["Anim Replacement - Walk ->Walk Backwards - Flip (MDE)"] = {
360460,
},
["CANCEL - Anim Replacement - Walk ->Walk Backwards - Flip (MDE)"] = {
360461,
},
["Déposer le noyau instable"] = {
360462,
},
["Graines magiques"] = {
360464,
},
["Lancer de noyau instable"] = {
360465,
360469,
367630,
},
["Azeroth - Suivi de vie"] = {
360467,
},
["[DNT] Combo Breaker"] = {
360474,
},
["[DNT] Permanent Feign Death (NO Stun, Untrackable, Immune) - Conditioned Anim Visual"] = {
360487,
},
["Déclencher Visibilité d’Azeroth"] = {
360507,
},
["Protomaille à pointes"] = {
360508,
},
["Pointes en protomaille"] = {
360509,
},
["Tendons d’accélération"] = {
360511,
},
["Exo-mucus évolué"] = {
360514,
},
["Carte de reconnaissance de l’Ombreterre"] = {
360518,
},
["[DNT] Abort Conversation"] = {
360519,
360642,
},
["Q4: Kill Credit Backup [DNT]"] = {
360520,
},
["Aura Test (DNT)"] = {
360522,
},
["Q4 Wave End Conversation [DNT]"] = {
360526,
},
["Eau cosmique"] = {
360527,
},
["Carte de reconnaissance des îles Brisées"] = {
360532,
},
["Melee Replacement Aura"] = {
360533,
},
["Mailloche du Geôlier"] = {
360535,
},
["Protection stygique"] = {
360536,
},
["Expulsion dévastatrice"] = {
360538,
},
["Marque du cerf runique du crépuscule"] = {
360539,
360541,
},
["Marque du chiropteffroi sombretraqueur"] = {
360542,
360543,
},
["Marque du phalarden chatoyant"] = {
360545,
360547,
360554,
},
["Marque du corbeau aile-de-nuit"] = {
360548,
},
["Cor de la ruine"] = {
360551,
360557,
},
["[DNT] Start Quest 03 Accept Convo"] = {
360552,
},
["Test Spell [DNT]"] = {
360553,
387726,
},
["[DNT] AIcast Start Q03 Accept Convo"] = {
360555,
},
["Bis’bille"] = {
360567,
},
["Poigne flétrissante"] = {
360568,
360570,
360576,
},
["Forme déstabilisée"] = {
360573,
},
["Estamper"] = {
360574,
360575,
361587,
},
["Carte de reconnaissance de Draenor"] = {
360578,
},
["Carte de reconnaissance de Pandarie"] = {
360579,
},
["Carte de reconnaissance du Cataclysme"] = {
360581,
},
["Carte de reconnaissance du Norfendre"] = {
360582,
},
["Carte de reconnaissance de l’Outreterre"] = {
360583,
},
["Champ de dessèchement"] = {
360586,
360587,
360588,
360621,
360624,
360626,
},
["Spectral Feline"] = {
360592,
},
["Carte de reconnaissance de Kul Tiras et Zandalar"] = {
360593,
},
["[DNT] Injured Wombat Conditioned Anim Visual"] = {
360594,
},
["Matérium fragmenté"] = {
360595,
},
["Carte de reconnaissance de Kalimdor"] = {
360598,
},
["Carte de reconnaissance des royaumes de l’Est"] = {
360599,
},
["[DNT] Cancel SQ03 Convos"] = {
360605,
},
["Portail d’infernal"] = {
360607,
},
["Invasion de la Légion (cosmétique)"] = {
360611,
},
["Siphonneur de Firim"] = {
360614,
},
["En faction"] = {
360616,
},
["Stratagème d’emplacement de vestige"] = {
360617,
366766,
},
["Gravure de précision"] = {
360619,
},
["Arme du Primat"] = {
360620,
},
["Couverture périodique - commandant immortel"] = {
360622,
},
["Sentinelle préfabriquée"] = {
360623,
360651,
360658,
360840,
360846,
360848,
360849,
360870,
360871,
},
["[DNT] Pick Up & Carry Orb"] = {
360627,
},
["Toucher de la mort du runomancien"] = {
360636,
360687,
360688,
360698,
360700,
360877,
366893,
},
["Invocation de démons - commandant immortel"] = {
360637,
},
["[DNT-TEST] Happy Balloon Day!"] = {
360639,
},
["[DNT] Summon Mount Set Training"] = {
360641,
},
["Alignement"] = {
360645,
372769,
377620,
377636,
440749,
440753,
440755,
440756,
1232100,
1232101,
1232102,
1232132,
},
["Reconfiguration"] = {
360649,
360650,
360887,
},
["Carte de reconnaissance - sélection de champs de bataille effectuée"] = {
360652,
},
["Scène : Fierté"] = {
360653,
},
["Drone de défense rapprochée"] = {
360654,
360655,
360682,
},
["Matérium instable"] = {
360656,
360657,
360683,
365315,
368381,
},
["Threads of Fate: Battlegrounds Quest [DNT]"] = {
360660,
},
["Domination téméraire"] = {
360661,
360675,
360681,
},
["Kill Credit: Glittering Nest Material"] = {
360663,
},
["Kill Credit: Forgotten Feather"] = {
360664,
},
["Kill Credit: Lost Memento"] = {
360665,
},
["Kill Credit: Dislodged Nest"] = {
360666,
},
["Kill Credit: Anima Laden Egg"] = {
360667,
},
["Kill Credit: Spectral Bound Chest"] = {
360668,
},
["Kill Credit: Displaced Relic"] = {
360669,
},
["Kill Credit: Jeweled Heart of Ezekiel"] = {
360670,
},
["Kill Credit: Infested Vestige"] = {
360671,
},
["Kill Credit: Offering Box"] = {
360672,
},
["Cuisantes réminiscences"] = {
360673,
360679,
},
["Cuisante réminiscence"] = {
360676,
},
["Flammes fugaces"] = {
360677,
},
["Bottes d’apprenti gluancien"] = {
360685,
360686,
},
["Influence dominante"] = {
360689,
},
["Invocation d’archétype de multiplicité"] = {
360691,
},
["Ruade de destrier de l’Antre"] = {
360692,
},
["Insensible au charme"] = {
360695,
},
["Protection de l’archonte"] = {
360699,
360847,
360853,
360886,
},
["[DNT] Void Zone - Player Control Aura"] = {
360701,
},
["Charge 4 de Faille de la mort"] = {
360714,
},
["[DNT] Fishing AI Cast"] = {
360718,
},
["Infusion instable"] = {
360719,
360740,
443273,
443274,
446246,
450362,
450389,
450397,
},
["Consommation cosmique"] = {
360721,
},
["Frappe de paume"] = {
360726,
389942,
389943,
},
["Apparition de main"] = {
360729,
360774,
361239,
},
["[DNT] Receive Lure"] = {
360745,
},
["[DNT] Receive Lure no Mats"] = {
360746,
},
["Descendre de Kbato"] = {
360747,
},
["Appât à aurélidés"] = {
360750,
368790,
369848,
369849,
},
["[DNT] Ping Conversation"] = {
360756,
360757,
},
["Âme vaporeuse"] = {
360758,
},
["Charge 3 de Faille de la mort"] = {
360761,
},
["Charge 2 de Faille de la mort"] = {
360762,
},
["Charge 1 de Faille de la mort"] = {
360763,
},
["Expulsion d’essence"] = {
360767,
},
["[DNT] Conversation Delay"] = {
360768,
360769,
366851,
378923,
443806,
},
["Nova de faille de la mort"] = {
360770,
360771,
},
["[DNT] RTC"] = {
360772,
361956,
362439,
399691,
},
["Portail de Firim"] = {
360777,
362325,
362367,
362368,
362369,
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
["Cast Visual"] = {
360779,
},
["Frappe d’humilité"] = {
360780,
},
["Progenitor Power [DNT]"] = {
360781,
},
["Bloodthorn Infection [DNT]"] = {
360782,
360987,
360989,
},
["Progenitor Power Bar Empty [DNT]"] = {
360783,
},
["Cancel Aura Stacks - Progenitor Power (DNT)"] = {
360784,
},
["Cancel Aura Stacks - Progenitor Power - 20 (DNT)"] = {
360785,
},
["Kill Credit: Sigil Stone"] = {
360786,
},
["Add Aura Stacks - Progenitor Power (DNT)"] = {
360787,
},
["Add Aura Stacks - Progenitor Power + 5 (DNT)"] = {
360788,
},
["Instabilité cosmique"] = {
360790,
365383,
365989,
},
["Appel de l’ascension"] = {
360791,
360792,
360793,
360794,
360795,
360796,
360797,
360798,
360838,
361066,
362277,
},
["Invocation d’archétype de métamorphose"] = {
360800,
},
["Vol vers le fort de la Perdition"] = {
360802,
360807,
},
["Vol vers Desmotæron"] = {
360803,
360809,
},
["Donner un ordre aux troupes d’invasion"] = {
360812,
},
["Matérialisation d’Automas pourvoyeurs"] = {
360813,
360815,
},
["Synthétiser"] = {
360814,
363032,
363033,
363068,
363130,
363305,
363564,
369789,
},
["Matérialisation d’Automas de précision"] = {
360816,
360817,
360818,
},
["Réminiscence"] = {
360819,
365972,
369285,
369483,
1255183,
1255184,
},
["Invocation du commandant immortel"] = {
360820,
360821,
},
["Verrouillage de balise - aura A"] = {
360822,
},
["Naturalisation"] = {
360823,
},
["Summon Koh Shira [DNT]"] = {
360825,
},
["Écailles torrides"] = {
360827,
360828,
1245013,
1289618,
},
["Pilote d’Éclair du Tigre crépitant"] = {
360832,
},
["Cancel Dancing Shoes [DNT]"] = {
360833,
},
["Summon the Koh Jiro [DNT]"] = {
360834,
},
["Mucus persistant"] = {
360835,
},
["Summon Koh Riva [DNT]"] = {
360836,
},
["Summon Koh Tissa [DNT]"] = {
360837,
},
["Complete: Event (Perk) [DNT]"] = {
360839,
},
["Kill Credit: Perk 19 Toast [DNT]"] = {
360841,
},
["Kill Credit: Perk 17 Toast [DNT]"] = {
360844,
},
["Protection du Bastion"] = {
360845,
361067,
361299,
},
["Rossée haineuse"] = {
360856,
},
["Frénésie guerrière"] = {
360857,
},
["Misère surpuissante"] = {
360862,
},
["Accumulation de misère"] = {
360863,
},
["Phase Slide"] = {
360865,
},
["Slide"] = {
360866,
},
["Réquisition d’holotype protoformel"] = {
360867,
},
["Réquisitionné"] = {
360869,
},
["Baguette de givre"] = {
360872,
},
["Choc tourbillonnant"] = {
360875,
},
["Destruction imminente"] = {
360876,
370781,
411055,
459537,
459574,
},
["Réduction matérielle"] = {
360878,
},
["Défenses anciennes"] = {
360879,
},
["Marque du chiropteffroi royal"] = {
360880,
360881,
},
["Marque de la corneille crépuscaile"] = {
360882,
360883,
},
["Marque du cerf runique de minuit"] = {
360885,
360895,
},
["Halo de création"] = {
360891,
},
["Marque du phalarden de jais"] = {
360899,
360900,
},
["Rafale réfractée"] = {
360906,
366691,
366692,
366693,
},
["Déguisement de seigneur de l’effroi"] = {
360911,
},
["Crescendateur emprunté"] = {
360916,
365387,
365390,
365397,
365404,
365414,
},
["Vents de tempête"] = {
360917,
},
["I Can Drain This Animate [DNT]"] = {
360925,
},
["Attraper le papillonneur du val"] = {
360926,
},
["Utilisation du filet faë"] = {
360936,
},
["Papillon luminescent"] = {
360937,
},
["Surcharge de catalyseur de création"] = {
360945,
367170,
},
["Aura - 7 runes d’or"] = {
360946,
},
["Vision renforcée"] = {
360949,
},
["Drake des hautes-terres"] = {
360954,
},
["Pacte bestial"] = {
360955,
},
["Barrage ahurissant"] = {
360956,
360959,
360960,
360963,
360964,
360981,
360982,
360983,
360985,
361018,
361863,
361881,
361882,
364289,
367882,
},
["Exploration de la zone"] = {
360962,
366319,
366320,
366321,
366322,
},
["Fer-de-lance"] = {
360966,
360972,
378957,
389881,
459690,
1221386,
},
["Examen de relique"] = {
360976,
},
["Invocation d’archétype de prédation"] = {
360986,
},
["Q9 Conversation [DNT]"] = {
360997,
},
["Libération d’éphémères"] = {
361004,
},
["Destructeur de fruits"] = {
361005,
361006,
361007,
361008,
361009,
361046,
},
["Destruction forcée"] = {
361011,
361012,
},
["Téléportation au salon"] = {
361013,
},
["Couvert de fruit"] = {
361014,
},
["Verrouillage de Rune de damnation"] = {
361015,
},
["Factionnaire d’agression"] = {
361016,
},
["Perception de puissance"] = {
361021,
361022,
},
["Embuscade de lumière opaque"] = {
361023,
},
["Lame de voleur"] = {
361024,
},
["Intégrer la congrégation des Nécro-seigneurs"] = {
361033,
},
["Lumière opaque assassine"] = {
361042,
363124,
},
["Cosmetic - Progenitor Beam Channel (DNT)"] = {
361050,
},
["Explosion énergétique des Progéniteurs"] = {
361051,
},
["Crachat pierreux"] = {
361052,
1240561,
},
["Partie terminée !"] = {
361054,
383662,
},
["Invocation d’une salamandre"] = {
361068,
389552,
},
["Invocation d’un élémentaire de varech"] = {
361070,
361087,
},
["Chevaucher un nématracien accéléré"] = {
361071,
361072,
361173,
361174,
},
["Saut en hauteur"] = {
361073,
},
["Invocation d’un potamodonte"] = {
361075,
},
["Invocation d’une hydre"] = {
361076,
},
["Invocation d’une limace"] = {
361077,
412330,
},
["Invocation d’un mordragon"] = {
361078,
},
["Invocation d’un craquépine"] = {
361079,
},
["Saut en longueur"] = {
361080,
},
["Analyse de la faille"] = {
361081,
},
["Plouf !"] = {
361082,
456788,
456789,
456792,
456793,
472688,
1215906,
1215908,
1298522,
1298523,
1304370,
},
["Invocation d’un élémentaire de vapeur"] = {
361083,
361123,
},
["Chute batracienne"] = {
361084,
361086,
},
["Bannière codée des opportuns"] = {
361085,
},
["Hâte hyperluminique"] = {
361088,
367222,
},
["Souvenir : libre arbitre 01"] = {
361089,
},
["Bannière d’ombre des opportuns"] = {
361090,
},
["PH - Banner of the Opportune"] = {
361091,
},
["Souvenir : libre arbitre 02"] = {
361092,
},
["Souvenir : libre arbitre 03"] = {
361093,
},
["Réinitialiser TOUT l’historique de rédemption de la congrégation"] = {
361094,
},
["Pylône de confluence renforcé"] = {
361097,
361099,
361100,
361101,
361109,
361121,
361122,
},
["Langue collante"] = {
361124,
361159,
},
["Invocation de craquépines"] = {
361125,
},
["Credit - Progenitor Power Bar Filled  [DNT]"] = {
361130,
},
["Souvenir : libre arbitre"] = {
361133,
361134,
361674,
364767,
365302,
},
["Vortex aérien"] = {
361148,
},
["Début du tonneau – fin du tonneau"] = {
361153,
},
["[DNT] KC: Channel Rift"] = {
361154,
},
["Froid de l’hiver"] = {
361156,
371776,
385305,
},
["Invocation d’archétype de survie"] = {
361157,
},
["[DNT] Accept Quest QID64778"] = {
361161,
},
["Véhicule"] = {
361163,
361984,
361985,
363315,
369094,
377171,
383367,
383743,
392590,
401565,
401639,
441276,
462520,
1237910,
},
["Retour au sommet"] = {
361164,
},
["Couverture périodique - commandant observateur"] = {
361166,
},
["Invocation de démons - commandant observateur"] = {
361167,
},
["Invocation de lanceur de sorts érédar"] = {
361168,
},
["Calamité contrôlée"] = {
361169,
361188,
361201,
},
["Trait de gangreflamme"] = {
361170,
},
["Appel de bufonidé bondissant"] = {
361171,
},
["Invocation de combattant érédar"] = {
361172,
},
["Animations : mitraillage aérien"] = {
361177,
},
["Rappel de masse"] = {
361178,
461528,
},
["Faiblesse révélée"] = {
361180,
},
["Obtention"] = {
361181,
},
["Not Enough Energy"] = {
361182,
},
["Mal’Ganis"] = {
361185,
},
["Kin’tessa"] = {
361186,
},
["Embuscade ténébreuse"] = {
361189,
361191,
361192,
},
["[DNT] Flying Bot Friend for Jiro"] = {
361194,
},
["Flux reprocesseur renforcé"] = {
361196,
361197,
361198,
},
["Pacification cosmique"] = {
361199,
},
["Réalignement"] = {
361200,
368493,
382129,
},
["[DNT] Hello Darkness"] = {
361202,
361203,
363663,
},
["Domination conquérante"] = {
361210,
361214,
361216,
361225,
363399,
},
["Appel du démembré"] = {
361218,
},
["Poigne douloureuse"] = {
361221,
},
["Voyage vers le Creuset"] = {
361222,
},
["Assistance"] = {
361223,
377375,
413570,
426758,
430254,
1224314,
1263600,
},
["Soutien de Sylvarden"] = {
361224,
},
["Haut les mains"] = {
361228,
361230,
},
["Mine de punisseur"] = {
361231,
361232,
361236,
361257,
367998,
367999,
368001,
368002,
368004,
368005,
},
["Lancer de gantelet"] = {
361233,
},
["Automa Core Summoned by Oracle (DNT)"] = {
361240,
},
["Annulation chute libre"] = {
361247,
},
["[DNT] In the Grotto"] = {
361255,
},
["Soutien de Maldraxxus"] = {
361256,
},
["Soutien du Bastion"] = {
361258,
},
["Repoussement de mine de punisseur"] = {
361260,
368013,
},
["Portail de pêche"] = {
361264,
361265,
361267,
361269,
361328,
361329,
361339,
361344,
361350,
361359,
},
["Chevauche un wyrm d’anima"] = {
361272,
},
["[DNT] Add All Fragments"] = {
361275,
},
["Volée ancrée"] = {
361277,
361278,
362347,
362354,
365894,
},
["[DNT] Kill Credit: Librarian in Place"] = {
361279,
},
["Bond de Denathrius"] = {
361283,
},
["Aspergé d’eau des chutes"] = {
361285,
},
["Bond en hauteur de Denathrius"] = {
361290,
370051,
},
["Dernière décharge"] = {
361292,
},
["Étincelles de puissance"] = {
361293,
361295,
},
["Bond en hauteur de la reine de l’hiver"] = {
361296,
370050,
},
["Consulted with Firim [DNT]"] = {
361297,
},
["Ruée sauvage"] = {
361301,
361302,
361303,
361304,
361305,
361604,
362381,
366914,
366915,
367337,
367340,
367341,
367357,
367397,
367398,
367399,
367400,
},
["Toile de dissimulation"] = {
361306,
361307,
361308,
},
["Mandibule acide"] = {
361310,
361311,
},
["Couverture périodique - commandant araignée"] = {
361314,
},
["Invocation de démons - commandant araignée"] = {
361315,
},
["Invocation d’araignée acide"] = {
361317,
},
["Invocation d’araignée sangsue"] = {
361318,
},
["Invocation du commandant de la Légion"] = {
361319,
},
["Invocation du commandant araignée"] = {
361320,
361321,
},
["Invocation du commandant observateur"] = {
361322,
361323,
},
["Receive Sylvanas (DNT)"] = {
361331,
},
["Zone de destruction"] = {
361334,
361335,
},
["Noyau invoqué"] = {
361336,
361420,
},
["Noyau de destruction"] = {
361338,
361719,
},
["[DND] Create Cypher Anima Cell"] = {
361340,
},
["Noyaux de destruction"] = {
361341,
},
["[DNT] Axolotl Color Transform"] = {
361345,
},
["[DND] Create Cypher Anima Cell - Aura"] = {
361346,
},
["[DND] Create Cypher Anima Cell Maintain Summon"] = {
361347,
},
["Test Geôlier - Sort pylône"] = {
361349,
},
["Disparition du noyau"] = {
361352,
},
["[DNT] Hulk Damaged"] = {
361354,
361355,
},
["Perceptial"] = {
361356,
366353,
367172,
367262,
},
["Rigidial"] = {
361357,
366352,
367171,
367261,
},
["Alacrial"] = {
361358,
366355,
367096,
367260,
},
["[DNT] Generic - Centaur - Falconeer Aura"] = {
361360,
},
["Arc d’oblitération"] = {
361362,
361363,
361366,
361367,
361403,
361418,
361513,
362861,
},
["[DNT] Buff Console Locked - A"] = {
361369,
},
["Frappe dissuasive"] = {
361387,
},
["Cosmetic - Progenitor Spawn Missile (DNT)"] = {
361388,
},
["Sombre dissuasion"] = {
361390,
},
["[DNT] Buff Console Locked - B"] = {
361391,
},
["Image miroir de Mal’Ganis"] = {
361397,
},
["Invocation d’archétype de ruse"] = {
361400,
},
["[DNT] Summon Darion's Memories"] = {
361412,
361414,
364716,
364717,
364718,
364720,
364721,
},
["Explosion de putréfaction"] = {
361417,
385828,
423687,
423692,
423694,
},
["[DNT] Fire Infused"] = {
361422,
},
["Création"] = {
361424,
445276,
},
["[DNT] Blood Infused"] = {
361432,
},
["Fardeau de vie"] = {
361433,
},
["Credit - Fractal Formation B Examined  [DNT]"] = {
361436,
},
["Credit - Fractal Formation C Examined  [DNT]"] = {
361437,
},
["Projectiles de sang"] = {
361438,
},
["Play RTC: Oracle Vision (DNT)"] = {
361440,
},
["[DNT] Repository Entrance"] = {
361446,
},
["Décomposer"] = {
361448,
},
["Teleport In Front of Target [DNT]"] = {
361449,
},
["Expectoration durcie"] = {
361450,
361452,
361453,
},
["Recomplexification de masse"] = {
361455,
},
["Magic Fractal Channel to Oracle Bunny (DNT)"] = {
361457,
},
["Effondrement de quasar"] = {
361461,
},
["Champ d’effondrement de quasar"] = {
361462,
},
["[DNT] Summon Anduin's Memories"] = {
361464,
361465,
361472,
361496,
364725,
364726,
364728,
364729,
364730,
},
["[DNT] Ping Anduin"] = {
361466,
361467,
361645,
361649,
},
["[DNT] Cancel Anduin's Memories"] = {
361473,
},
["Recherche de personnages-joueurs"] = {
361476,
393555,
393558,
},
["Invocation d’Automa protecteur"] = {
361477,
361478,
361480,
361482,
361483,
361484,
},
["[DNT] Enable Toss Shard Extra Button"] = {
361491,
},
["Lancer l’éclat d’antracier"] = {
361493,
365737,
365741,
365753,
365755,
365757,
365782,
365787,
365792,
},
["[DND] Take Over Counter"] = {
361499,
},
["Téléportation au scénario de la Déesse-Reine"] = {
361503,
},
["Téléportation - Néant distordu"] = {
361504,
},
["Téléportation - Antre de la mère des diablotins"] = {
361506,
},
["[DNT] Set Keystone Map: Neltharion's Lair"] = {
361521,
},
["[DNT] Set Keystone Map: Court of Stars"] = {
361522,
},
["[DNT] Set Keystone Map: Darkheart Thicket"] = {
361523,
},
["[DNT] Set Keystone Map: Vault of the Wardens"] = {
361524,
},
["[DNT] Set Keystone Map: Black Rook Hold"] = {
361525,
},
["[DNT] Set Keystone Map: Eye of Azshara"] = {
361526,
},
["Impact ingénique"] = {
361531,
},
["Marqueur automa"] = {
361532,
361561,
},
["Invocation d’un phénix"] = {
361535,
361536,
370787,
1249779,
},
["Invocation d’un corbeau de feu"] = {
361538,
361540,
390337,
},
["Simplification de masse"] = {
361539,
},
["Invocation d’un escargot"] = {
361541,
361543,
367438,
},
["Relique de ciblage"] = {
361542,
},
["Invocation d’un magmammouth"] = {
361545,
361547,
390330,
},
["Système hydraulique - bas vers très haut"] = {
361546,
},
["Invocation d’un élémentaire de lave"] = {
361549,
361550,
},
["Invocation d’un élémentaire de terre"] = {
361551,
361552,
},
["[DND] Pocopoc Sad"] = {
361554,
},
["Système hydraulique - très haut vers bas"] = {
361555,
},
["Crachat irritant"] = {
361556,
362851,
362853,
},
["Ping du marqueur automa"] = {
361558,
},
["Noyau cosmique"] = {
361559,
362770,
366614,
},
["Graine desséchée"] = {
361560,
},
["Trait de l’Antre"] = {
361563,
361564,
366180,
},
["[DNT] Die in Frost"] = {
361565,
},
["Graines desséchées"] = {
361566,
361567,
361568,
},
["Invocation d’archétype de malice"] = {
361572,
},
["Système hydraulique - milieu vers très haut"] = {
361574,
},
["Nova flétrissante"] = {
361579,
361581,
},
["Impulsion tournoyante"] = {
361584,
376359,
442180,
447981,
1225962,
1227921,
},
["[DND] Override Spell - Wombat Ability Rank 00"] = {
361585,
},
["Impulsion gauche"] = {
361586,
},
["Explosion d’éphémères"] = {
361588,
},
["[DND] Pocopoc is sad"] = {
361590,
},
["Énergie de Pocopoc"] = {
361591,
},
["Impulsion droite"] = {
361592,
},
["Réalignement de la densité"] = {
361594,
},
["Éruption éphémère"] = {
361597,
},
["Charge de la matrice"] = {
361599,
},
["Charge sismique"] = {
361602,
368669,
368670,
368746,
463081,
463084,
463088,
463093,
463094,
463099,
},
["[DNT] Grid Test"] = {
361603,
369736,
369737,
},
["Hydrolics XHigh to Medium"] = {
361605,
},
["Système hydraulique - haut vers très haut"] = {
361606,
},
["Système hydraulique - très haut vers haut"] = {
361611,
},
["[DNT] Summon Beetles"] = {
361612,
},
["Liche (cosmétique)"] = {
361615,
},
["Poings de furie de la Terre"] = {
361622,
362349,
398378,
398379,
398382,
398383,
398389,
398390,
},
["Domination inéluctable"] = {
361624,
361644,
361653,
361722,
363490,
363827,
},
["Substance visqueuse d’ambystome"] = {
361627,
},
["Porter un éclat d’antracier"] = {
361631,
},
["Marque de bannissement"] = {
361632,
361636,
},
["[DNT] Ambystan Goop Impact"] = {
361634,
},
["Phil Test Spell"] = {
361639,
},
["[DNT] Maw Infused"] = {
361640,
},
["Siphon de réservoir"] = {
361643,
},
["[DNT] Wave Event Area Visual"] = {
361646,
},
["[DNT] Summon Mawbound Monstrosity"] = {
361648,
},
["Barrière siphonnée"] = {
361651,
363779,
},
["[DNT] KCtP: Metal Fragment Thrown"] = {
361655,
},
["[DND] Summoner Gossip - Coreless JIRO"] = {
361656,
},
["[DNT] Blocking Invader"] = {
361659,
},
["[DNT] Progress Event"] = {
361662,
361665,
},
["Défense de Kodah"] = {
361663,
},
["Pylône en cours d’utilisation"] = {
361664,
},
["Déplacement de pylône hors combat"] = {
361666,
},
["Clone Target (DNT)"] = {
361668,
},
["[DNT] Axolotl Step Damage Aura"] = {
361670,
},
["Poussière de Sphéra Mortis"] = {
361673,
},
["Projectiles brise-terre"] = {
361675,
361676,
361677,
362009,
362011,
365285,
369648,
369649,
369880,
369881,
},
["[DNT] Carrying Mawmetal Shard A (Flag)"] = {
361679,
},
["[DNT] Carrying Mawmetal Shard B (Flag)"] = {
361680,
},
["Visuel d’état de Calamité"] = {
361685,
},
["Visuel d’incantation de Calamité"] = {
361686,
361687,
},
["Avancée énergique"] = {
361691,
361692,
361694,
},
["[DNT] Creature Color Transform - Kill Credit"] = {
361701,
},
["[DNT] Toad Color Transform"] = {
361706,
},
["Conversion d’Automa"] = {
361708,
},
["[DND] Cypher Console Decal - Numeric"] = {
361710,
},
["Votre réputation vous précède"] = {
361711,
},
["[DNT] Wombat Color Transform"] = {
361713,
},
["[DNT] Stag Color Transform"] = {
361714,
},
["[DND] Cypher Console Decal - Verbal 1"] = {
361715,
},
["[DND] Cypher Console Decal - Glyphic"] = {
361716,
},
["[DND] Cypher Console Decal - Interface 1"] = {
361717,
},
["Contrails Test"] = {
361720,
},
["Glyphe de champignon sauvage"] = {
361721,
362412,
},
["Éclat de Calamité"] = {
361723,
},
["Kill Credit: E'rnee"] = {
361725,
},
["[DNT] E'rnee Tiny Shrink Aura"] = {
361726,
},
["[DNT] Destination Marker"] = {
361729,
},
["Kill Credit: Toad"] = {
361731,
},
["Kill Credit: Wombat"] = {
361732,
},
["Kill Credit: Stag"] = {
361733,
},
["Infusion de renom"] = {
361734,
370359,
},
["[DNT] Portal Effect"] = {
361737,
},
["Placer le fragment"] = {
361747,
361812,
361823,
361826,
},
["Halo de désintégration"] = {
361750,
361751,
361752,
362418,
362805,
363198,
363199,
363200,
363890,
365373,
367236,
367450,
368020,
368223,
368224,
368225,
368229,
368231,
368232,
368233,
368234,
368794,
368943,
369322,
},
["Initiateur de portail"] = {
361754,
},
["Vaudouisé"] = {
361755,
},
["Amitiés mutuelles : baronne Vashj"] = {
361758,
},
["Communion harmonique"] = {
361759,
361763,
},
["Trait d’inspiration"] = {
361761,
361964,
},
["Amitiés mutuelles : dame Baie-de-Lune"] = {
361764,
},
["Amitiés mutuelles : Mikanikos"] = {
361765,
},
["Amitiés mutuelles : la comtesse"] = {
361766,
},
["Amitiés mutuelles : Alexandros Mograine"] = {
361767,
},
["Amitiés mutuelles : capitaine de l’Hallali Korayn"] = {
361768,
},
["Amitiés mutuelles : marchedroit Adrestès"] = {
361769,
},
["Amitiés mutuelles : Rondel et Férul"] = {
361770,
},
["Amitiés mutuelles : Choufa"] = {
361771,
},
["Amitiés mutuelles : gardien de la crypte Kassir"] = {
361772,
},
["Amitiés mutuelles : dromane Aliothe"] = {
361773,
},
["[DNT] Prompt Glyph A"] = {
361774,
},
["Amitiés mutuelles : grand maître Vole"] = {
361775,
},
["Amitiés mutuelles : Kléia et Pélagos"] = {
361776,
},
["[DNT] Prompt Glyph B"] = {
361777,
},
["Amitiés mutuelles : catalyseur de peste Marileth"] = {
361778,
},
["Amitiés mutuelles : Sika"] = {
361779,
},
["Amitiés mutuelles : Tête-de-Caillasse"] = {
361780,
},
["Pocopoc Controlled (DNT)"] = {
361781,
},
["Que la fête commence !"] = {
361790,
},
["Le héraut des festivités par excellence"] = {
361792,
},
["[DNT] E'rnee Avg Aura"] = {
361793,
},
["[DNT] E'rnee Big Aura"] = {
361794,
},
["Confirmation: Missing Guest RSVPs [DNT]"] = {
361795,
},
["Cover: Queue + Check if Missing Guests [DNT]"] = {
361796,
},
["Vessel Ping Pocopoc (DNT)"] = {
361797,
},
["Start Vision Quest (DNT)"] = {
361798,
},
["Fractal Channel Orb Bunny to Popopoc (DNT)"] = {
361799,
},
["Bénédiction des Faë nocturnes"] = {
361801,
},
["Cachet du bastion"] = {
361803,
361805,
},
["Bénédiction du bastion"] = {
361804,
},
["Cachet de Revendreth"] = {
361806,
361808,
},
["Empressement des Venthyrs"] = {
361807,
},
["Cachet de Maldraxxus"] = {
361809,
361811,
},
["Puissance des Nécro-seigneurs"] = {
361810,
},
["[DND] Coreless Jiro - Flag Tracking Quest"] = {
361824,
},
["Fléau de l’Exilé"] = {
361829,
},
["Don des creatii"] = {
361831,
364879,
},
["Expulsion cosmique"] = {
361833,
361835,
361838,
368097,
},
["[DNT] Crown of Wills"] = {
361837,
},
["[DNT] Assign Prompts"] = {
361840,
},
["Résistance à la domination"] = {
361841,
},
["Channel from Pylon Bunny to Pocopoc (DNT)"] = {
361842,
},
["Maintien d’invocation : Ara l’Ancienne"] = {
361843,
},
["[DNT] Resist Domination Trigger"] = {
361844,
361845,
},
["[DNT] 1st Prompt"] = {
361846,
},
["[DNT] Aura Clean Up"] = {
361847,
},
["[DNT] Play Glyph A"] = {
361849,
},
["Invocation d’Ara l’Ancienne"] = {
361851,
},
["Secousse cosmique"] = {
361853,
363994,
363996,
},
["Calamité calamiteuse"] = {
361855,
},
["Forge protoformelle"] = {
361856,
},
["[DND] Consume Currency"] = {
361857,
},
["[DNT] Shard FX"] = {
361858,
},
["[DNT] Spawn Random Wave"] = {
361859,
},
["[DND] Coreless Jiro - Push Reward"] = {
361860,
},
["[DNT] Inoculated"] = {
361865,
},
["Protection cinglante"] = {
361868,
361896,
363819,
363821,
},
["Channel Pocopoc to Big Orbs (DNT)"] = {
361878,
},
["Annulation de Puissance nécromantique"] = {
361883,
},
["Rayon quatre-doigts"] = {
361885,
361893,
361894,
},
["10 offrandes reconnaissantes"] = {
361886,
},
["Q4 Wave 3 Death Conversation [DNT]"] = {
361887,
},
["[DND] Coreless Jiro - Interact Visual"] = {
361888,
},
["[DNT] Waterfall Magic Impact"] = {
361892,
},
["Prendre le fragment de pierre-clé"] = {
361899,
},
["Porter un fragment de pierre-clé"] = {
361900,
},
["[DNT] Progenitor Dissolve"] = {
361902,
},
["Manifestation d’ombres"] = {
361913,
361915,
364996,
367881,
},
["FX Test Spell [DNT]"] = {
361914,
406986,
},
["Prisme brisé"] = {
361916,
368363,
368527,
368908,
},
["Pocopoc perspicace"] = {
361917,
361926,
361927,
361928,
361968,
361969,
},
["Porter un bécher plein d’eau"] = {
361919,
365331,
365432,
},
["Prime"] = {
361920,
},
["Charge éphémère"] = {
361922,
361939,
362051,
362314,
362315,
},
["DÉPLOIEMENT"] = {
361936,
361942,
362868,
363786,
363808,
},
["Pylône dominé"] = {
361944,
361994,
},
["Forme complète"] = {
361945,
},
["[DNT] Temp Raid Warning"] = {
361946,
},
["Cosmétique - Pierre-clé en main gauche"] = {
361947,
},
["Langage verbal I"] = {
361948,
361961,
},
["1000 unités d’anima"] = {
361952,
},
["[DNT] Scene - Ch7"] = {
361954,
},
["[DNT] Post RTC RP Event"] = {
361955,
},
["[DNT] Tracking Action (from gossip)"] = {
361957,
},
["[DNT] Trigger Water Effects"] = {
361958,
365329,
365434,
},
["[DNT] Cancel Waterfall Aura"] = {
361959,
},
["Zone d’empoisonnement"] = {
361960,
361962,
},
["Incredible!"] = {
361963,
},
["Frappes imprégnées"] = {
361965,
361966,
374788,
406305,
406311,
406313,
406494,
407300,
1252117,
1260214,
},
["Imprégnation déchaînée"] = {
361967,
},
["[DND] Cooldown"] = {
361971,
},
["[DNT] Carrying Mawmetal Shard C (Flag)"] = {
361972,
},
["[DNT] Carrying Mawmetal Shard D (Flag)"] = {
361973,
},
["[DNT] Awakening Participation"] = {
361977,
},
["Éveil du serviteur"] = {
361978,
},
["[DNT] Awakening Ritual Position"] = {
361980,
},
["[DNT] Ritual Effect"] = {
361982,
},
["Combo d’attaque"] = {
361983,
},
["Hymne des Éternels"] = {
361988,
365382,
},
["Abattement"] = {
361993,
365958,
365962,
365966,
365971,
368660,
},
["Disparition de pylône"] = {
361995,
},
["Apparition de pylône"] = {
361997,
},
["Pioche d’Automa"] = {
361998,
},
["Langue métriale"] = {
362000,
},
["Bâtisseur au travail"] = {
362001,
362002,
},
["Vulnérabilité imprégnée"] = {
362008,
},
["Fin de l’éternité"] = {
362012,
363542,
363543,
365725,
},
["Blasphemy Success Visual"] = {
362014,
},
["Rideau de sang"] = {
362016,
362018,
362021,
362115,
},
["[DNT] Ping: Approach comment"] = {
362017,
362026,
362029,
362032,
1225488,
},
["Don des genesii"] = {
362022,
},
["Don des nascii"] = {
362023,
},
["Domination implacable"] = {
362024,
362028,
362030,
362058,
364250,
364288,
364292,
367851,
},
["[DND] Coreless Jiro - Summon Jump Point"] = {
362027,
},
["[DNT] AIcast Conversation"] = {
362033,
},
["Test cone attack :)"] = {
362034,
},
["Sessile Creature - Player Tester"] = {
362035,
362037,
},
["[DND] Power Bar - Mount"] = {
362036,
},
["[DND] Cancel Pet Upgrades"] = {
362041,
},
["[DNT] Progenitor Heal Cosmetic"] = {
362044,
},
["[DNT] Despawn Ritual Clones"] = {
362045,
},
["Projectiles de Choc sismique"] = {
362048,
369652,
369653,
369654,
369655,
369656,
369657,
},
["Rempart de volonté"] = {
362053,
},
["Givre mordant"] = {
362059,
362060,
388924,
},
["[DNT] Progenitor Visuals"] = {
362061,
},
["Mémorisée"] = {
362062,
362094,
362097,
362100,
},
["Comprendre le Jiro"] = {
362063,
},
["[DNT] Cancel Memorize"] = {
362065,
},
["Langue - métrial"] = {
362066,
},
["Langage glyphique 1"] = {
362067,
},
["Language - Glyphic 1"] = {
362068,
},
["Language - Glyphic 2"] = {
362069,
},
["Language - Interface 1"] = {
362070,
},
["Language - Interface 2"] = {
362071,
},
["Understand Jiro - Text Aura |L291-Title test|l"] = {
362072,
},
["Don de fantasmes"] = {
362073,
},
["Éjection cosmique"] = {
362077,
362081,
364992,
364994,
364995,
365343,
365344,
365345,
365346,
365347,
370159,
},
["Mémoriser"] = {
362082,
362095,
362098,
362101,
},
["Savoir explosif"] = {
362084,
},
["Ralentissement pendant l’incantation."] = {
362087,
},
["Irrégularité cosmique"] = {
362088,
},
["[DNT] Maw Visuals"] = {
362090,
},
["Récupération d’âme"] = {
362091,
},
["Coalescence récalcitrante"] = {
362092,
362280,
},
["[DNT] Progenitor Dissolve Out"] = {
362102,
},
["Pierres-clés visibles"] = {
362104,
},
["[DNT] Push RP Event"] = {
362105,
367304,
},
["Visualisation de portail"] = {
362106,
362107,
},
["Portal Ping (DNT)"] = {
362108,
},
["Traqueur de portail"] = {
362109,
},
["Cosmic Energy Pool R8 (DNT)"] = {
362110,
},
["Add Aura Stacks - Progenitor Power + 3 (DNT)"] = {
362111,
},
["Add Aura Stacks - Progenitor Power +3 (TAP LIST) [DNT]"] = {
362112,
},
["Éphémères surchauffés"] = {
362114,
365389,
365994,
},
["Fragments éphémères"] = {
362116,
362117,
362118,
362119,
365416,
},
["Cadavres explosifs"] = {
362120,
362121,
362122,
362123,
362124,
362126,
362127,
362128,
},
["Foulée sismique"] = {
362129,
362130,
362131,
369883,
393394,
393395,
393397,
393399,
},
["Abri d’anima"] = {
362133,
362134,
362270,
364869,
364870,
364897,
364899,
},
["Frappes corrompues"] = {
362136,
362171,
362184,
364190,
},
["Blessure corrompue"] = {
362137,
362138,
362172,
},
["Lance étripeuse"] = {
362139,
362150,
362188,
},
["Blocker Aura: Ability 1 (Dirt) [DNT]"] = {
362140,
},
["Crampons"] = {
362141,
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
["Autorité incontestée"] = {
362147,
362159,
362160,
364024,
364025,
364028,
},
["Main secourable"] = {
362148,
413237,
},
["Phalange de transcendés"] = {
362149,
},
["Réminiscence douloureuse"] = {
362151,
},
["Maîtrise de l’ombre"] = {
362152,
},
["[DNT] Corpse Catcher Marker"] = {
362153,
},
["Barrage de doute"] = {
362155,
362156,
362157,
},
["Maîtrise de la décomposition"] = {
362158,
},
["Entraide"] = {
362167,
},
["Heurt d’expulsion"] = {
362168,
362175,
},
["Ensemble : harnois de bataille des Corvaltus"] = {
362169,
},
["Initial Monk"] = {
362170,
},
["Monocle de Jeb"] = {
362176,
},
["Magnésie pour adhérence sans faille"] = {
362185,
},
["[DNT] Ping Orb"] = {
362187,
362199,
},
["Grappin automatique"] = {
362191,
367105,
},
["Misère implacable"] = {
362192,
},
["Potion de bouclier"] = {
362197,
372010,
},
["Accès forcé"] = {
362200,
},
["[DNT] Cancel Orbs"] = {
362203,
},
["Fusion de puissance"] = {
362204,
},
["Bond de vombata"] = {
362209,
362210,
362215,
},
["Entreprendre les quêtes du chapitre 4 (phase 8)"] = {
362223,
},
["Aura de l’invocation de Jaina"] = {
362225,
},
["Aura de l’invocation de Thrall"] = {
362226,
},
["Invocation de Dervichane"] = {
362229,
362230,
369730,
},
["Invocation de Tethalash"] = {
362259,
362260,
},
["Invocation de Nethalan"] = {
362262,
362263,
},
["Radiation de quasar"] = {
362271,
362272,
362273,
362274,
},
["Effondrement céleste"] = {
362275,
},
["Transformation de l’hôte dévergondé"] = {
362286,
},
["Séisme imprégné"] = {
362287,
362288,
363964,
},
["Semaine des cryptogrammes 8"] = {
362290,
},
["Expulsion géoprégnée"] = {
362291,
362292,
362294,
},
["Semaine des cryptogrammes 1"] = {
362295,
},
["Semaine des cryptogrammes 2"] = {
362296,
},
["Semaine des cryptogrammes 3"] = {
362299,
},
["Semaine des cryptogrammes 4"] = {
362300,
},
["Semaine des cryptogrammes 5"] = {
362301,
},
["Transformation du seigneur de la Nuit"] = {
362302,
},
["[DNT] Summon Overgrowth"] = {
362303,
},
["Semaine des cryptogrammes 6"] = {
362304,
},
["Semaine des cryptogrammes 7"] = {
362305,
},
["Désactivation de la barrière (est)"] = {
362306,
},
["[DNT] Interact Console - Effects"] = {
362307,
},
["JDP - Test - ScreenEffect"] = {
362311,
},
["[DNT] Enable Energize Orb Extra Button"] = {
362322,
},
["Alimenter un orbe"] = {
362323,
},
["Transformation du concubin zélé"] = {
362324,
},
["Floraison mange-vice"] = {
362328,
362329,
},
["[DNT] KCtP: Orb Energized"] = {
362330,
},
["pscar test trinket"] = {
362332,
},
["Force géoprégnée"] = {
362333,
},
["Éclat de doute"] = {
362334,
362339,
},
["Totem géomentaire"] = {
362338,
},
["Intermédiaire de suppression"] = {
362341,
},
["Fardeau du doute"] = {
362343,
},
["Arme ancrée"] = {
362353,
},
["[DNT] Energized Orb A VFX"] = {
362356,
},
["Cosmic Energy Pool R10 (DNT)"] = {
362358,
},
["Cosmic Energy Pool R12 (DNT)"] = {
362359,
},
["[DNT] Energized Orb B VFX"] = {
362360,
},
["[DNT] Energized Orb C VFX"] = {
362364,
},
["[DNT] Energized Orb D VFX"] = {
362365,
},
["Disparition des objets de butin"] = {
362366,
381612,
},
["Radiation éternelle"] = {
362382,
362384,
364701,
},
["Cosmos manifeste"] = {
362390,
},
["Pluie de désespoir"] = {
362391,
362392,
362393,
362394,
362395,
362396,
},
["Contrainte"] = {
362397,
367198,
368732,
},
["Portail de négociant de Firim"] = {
362398,
362443,
362446,
},
["Image miroir d’Âme égarée"] = {
362402,
},
["Énergie d’âme"] = {
362404,
},
["Faim de Deuilleroi"] = {
362405,
362406,
362407,
},
["Anté-ombre érosive"] = {
362416,
362417,
362429,
},
["Éclat d’âme (cosmétique)"] = {
362421,
},
["[DNT] Poco Scanning"] = {
362423,
},
["Récupération d’éclat d’âme"] = {
362424,
},
["Soul Shard Area Trigger"] = {
362425,
},
["Désintégration de la matière"] = {
362430,
362440,
364881,
366805,
},
["Talents"] = {
362431,
},
["Barrière effondrée"] = {
362432,
},
["[DNT] Spells Equipped Counter - Offensive"] = {
362442,
},
["Retranscription"] = {
362450,
},
["Ping - Eye"] = {
362451,
},
["[DNT] Voice Glyph A"] = {
362452,
},
["Orbs Absorbed (DNT)"] = {
362454,
},
["Amélioration (effet de zone)"] = {
362455,
362571,
362756,
362758,
},
["[DNT] Voice Glyph B"] = {
362457,
},
["[DNT] Voice Glyph C"] = {
362458,
},
["[DNT] Voice Glyph D"] = {
362459,
},
["[DNT] Voice Glyph E"] = {
362460,
},
["[DNT] Voice Glyph F"] = {
362461,
},
["[DNT] Fallen Automa"] = {
362463,
},
["[DNT] Channel Domination"] = {
362464,
362465,
363390,
},
["[DNT] Domination Shaping"] = {
362466,
},
["Mirror Image Spawn (Ignore Phase Shift)"] = {
362473,
},
["Mirror Image (Ignore Phase Shift)"] = {
362474,
},
["Retour au réceptacle"] = {
362476,
},
["Défendre les lieux"] = {
362482,
},
["Détonation surpuissante"] = {
362487,
},
["Mine de punisseur surpuissante"] = {
362488,
362489,
},
["Shade Phase Spawn Visual Cosmetics"] = {
362490,
},
["Invocation de Vive-Plume"] = {
362491,
},
["Météo d’ombre (cosmétique)"] = {
362493,
},
["Cérémonie d’apparition d’ombre"] = {
362496,
362497,
362500,
},
["Surpuissance critique"] = {
362498,
},
["Teleport (INTERNAL)"] = {
362502,
362519,
362522,
},
["Flight (DNT)"] = {
362503,
362520,
362523,
},
["Emprise de la domination"] = {
362505,
365216,
365717,
365720,
365721,
369125,
},
["[DNT] Player Left Circle"] = {
362508,
},
["Annulation de Vive-Plume"] = {
362509,
},
["[DNT] Enemy Entered Circle"] = {
362511,
},
["Console référentielle - Amélioration - Visuel de déclencheur de zone"] = {
362512,
},
["Aura de destruction amplifiée"] = {
362513,
},
["Kodah submergé"] = {
362517,
},
["[DNT] Ping Firim"] = {
362518,
},
["[DNT] Remove Feared"] = {
362526,
},
["[DNT] Exit ZM"] = {
362527,
},
["Désactivation de la barrière (ouest)"] = {
362528,
},
["Désactivation de la barrière (sud)"] = {
362529,
},
["[DNT] Death Aura"] = {
362531,
},
["Primus Arrangement Locus Visual (DNT)"] = {
362533,
},
["Primus Arrangement Locus Gained - Player [DNT]"] = {
362536,
},
["Krav'rel to Azure Archives (DNT)"] = {
362544,
},
["Azure Archives to Camp Antonidas  (DNT)"] = {
362553,
},
["Puissance progressive"] = {
362560,
},
["\"We are Leaving\" Exit Trigger"] = {
362561,
},
["Volée de plumes"] = {
362562,
362594,
},
["[DNT] Attuning"] = {
362563,
362564,
},
["Salivation excessive"] = {
362572,
},
["[DNT] Fallen Mawsworn"] = {
362575,
},
["Bombing Run (DNT)"] = {
362577,
},
["Debout, 0% (cosmétique)"] = {
362578,
},
["[DNT] Progenitor Defense Orb"] = {
362580,
},
["[DNT] Progenitor Defense Bolt"] = {
362583,
},
["Ténèbres coalescentes"] = {
362585,
},
["[DNT] Opening Portal"] = {
362588,
},
["Kalthraz Fortress to Azure Archives (DNT)"] = {
362589,
},
["Échos de Stratholme"] = {
362593,
362609,
362764,
362765,
362767,
364034,
364036,
364037,
364072,
},
["Augmentation de vitesse de Pocopoc"] = {
362600,
},
["Utiliser le catalyseur de création"] = {
362606,
},
["Interior Locus Formation Gained - Player [DNT]"] = {
362607,
},
["Transfert de locus"] = {
362608,
362642,
362648,
362676,
362677,
362678,
362679,
362680,
363385,
363474,
363507,
364413,
366839,
367289,
452286,
452292,
},
["Estramaçon des visions lugubres"] = {
362616,
},
["Mine de proximité éphémère"] = {
362619,
362959,
},
["Boss hors instance"] = {
362621,
372891,
372892,
372893,
372894,
372895,
372896,
1221269,
1298539,
1298541,
},
["Manifestation de granule"] = {
362624,
},
["Aura véritable"] = {
362627,
364872,
364875,
},
["Vengeresse"] = {
362629,
},
["Survol de Kalecgos"] = {
362630,
},
["[DNT] Nesting Hawks Participation Aura"] = {
362632,
},
["[DNT] KC: Grant Talk Credit Exile"] = {
362635,
},
["[DNT] KC: Periodically Trigger KC"] = {
362636,
},
["Relique volée"] = {
362638,
},
["Invocation d’archétype de satisfaction"] = {
362640,
},
["Teleport to Platform 1 (DNT)"] = {
362641,
},
["Teleport to Platform 2 (DNT)"] = {
362645,
},
["Secundus Arrangement Locus Gained - Player [DNT]"] = {
362646,
},
["Secundus Arrangement Locus Visual (DNT)"] = {
362647,
},
["Fuite cosmique"] = {
362650,
},
["Absorption d’énergie cosmique"] = {
362651,
},
["Jet de léporidé"] = {
362655,
},
["[DNT] Grab Bunny"] = {
362656,
},
["[DNT] Exile Name Change"] = {
362658,
},
["Transfert d’alignement"] = {
362659,
},
["[DNT] Energizing Aura"] = {
362660,
},
["Teleport to Platform 4 (DNT)"] = {
362663,
},
["Teleport to Platform 5 (DNT)"] = {
362664,
},
["Teleport to Platform 6 (DNT)"] = {
362665,
},
["Teleport to Starting Chamber (DNT)"] = {
362666,
},
["Tertius Arrangement Locus Gained - Player [DNT]"] = {
362667,
},
["Quartus Arrangement Locus Gained - Player [DNT]"] = {
362668,
},
["Quintus Arrangement Locus Gained - Player [DNT]"] = {
362669,
},
["Ultimus Arrangement Locus Gained - Player [DNT]"] = {
362670,
},
["Tertius Arrangement Locus Visual (DNT)"] = {
362671,
},
["[DNT] Flag Tracking Quest - Exile Name Change"] = {
362672,
},
["Quartus Arrangement Locus Visual (DNT)"] = {
362673,
},
["Quintus Arrangement Locus Visual (DNT)"] = {
362674,
},
["Ultimus Arrangement Locus Visual (DNT)"] = {
362675,
},
["Ride Progenitor Orb One  (DNT)"] = {
362686,
},
["Add Aura Stacks - Progenitor Power + 12 (DNT)"] = {
362687,
},
["Add Aura Stacks - Progenitor Power +8 (TAP LIST) [DNT]"] = {
362688,
},
["Add Aura Stacks - Progenitor Power +5 (TAP LIST) [DNT]"] = {
362689,
},
["Fragments de tunnel spatiotemporel"] = {
362690,
362691,
362693,
},
["Tunnel spatiotemporel interdimensionnel"] = {
362692,
362733,
362734,
362760,
362762,
363167,
363168,
363169,
363170,
363599,
363601,
363602,
363604,
364307,
364387,
364388,
364389,
364390,
364669,
},
["Éphémère fongique"] = {
362694,
},
["Hâte éphémère"] = {
362695,
},
["Summon Summon Energy Orb [DNT]"] = {
362696,
},
["Missile: Summon Cosmic Energy Orb [DNT]"] = {
362697,
},
["Résolution de gladiateur"] = {
362699,
366220,
366221,
366236,
},
["Ping Orb [DNT]"] = {
362703,
},
["Add Aura Stacks - Progenitor Power + 1 (AOE) (DNT)"] = {
362704,
},
["[DND] Cancel Pet Upgrades - Mount"] = {
362707,
},
["Protocoles offensifs"] = {
362708,
365520,
},
["Regarder"] = {
362709,
},
["Balayage en arc de cercle"] = {
362710,
},
["[DND] Cancel Pet Upgrades - Aggressive Coroutines"] = {
362713,
},
["Cycle rotatif"] = {
362715,
362716,
},
["[DNT] Phase: Exile Not Battling Devourers"] = {
362718,
},
["Vision fantôme (cosmétique)"] = {
362719,
368977,
369016,
370833,
},
["Regarder précédent"] = {
362720,
},
["Regarder suivant"] = {
362722,
},
["Area Trigger: Cosmic Leak [DNT]"] = {
362724,
366265,
},
["Énergies dissonantes"] = {
362726,
},
["Plainte du trépas"] = {
362727,
},
["Aura de chute amortie"] = {
362728,
},
["[PH] Reset Pet Upgrades - Action Set Trigger"] = {
362729,
},
["Tunnel spatiotemporel interdimensionnel B à A"] = {
362735,
363603,
},
["[DNT] Hungry Hawk Active Aura"] = {
362736,
},
["[DNT] Ping Wasps"] = {
362737,
},
["Pre-Prod Scene (DNT)"] = {
362742,
},
["[DNT] Ping: Pause Position"] = {
362745,
},
["Échec de la canalisation"] = {
362747,
},
["Élémentaire cosmique"] = {
362748,
},
["Suspension régénératrice"] = {
362751,
},
["Voir Azurathel au cratère Trombéclat"] = {
362752,
},
["Injured (DNT)"] = {
362755,
},
["Compréhension accélérée"] = {
362757,
},
["Puissant savoir"] = {
362759,
369008,
},
["Tunnel spatiotemporel interdimensionnel A à B"] = {
362761,
363600,
},
["Visuel de disparition d’âmes"] = {
362766,
},
["Éjection de tachyons"] = {
362768,
362769,
},
["Détermination forcenée"] = {
362780,
},
["Défense de Pocopoc"] = {
362784,
362865,
},
["Langage verbal 2"] = {
362785,
362786,
},
["Aurélidé colossal vaincu"] = {
362787,
362788,
},
["Interact (Summon Pocopoc) [DNT]"] = {
362789,
},
["Langage glyphique 2"] = {
362790,
},
["Interface linguistique 1"] = {
362791,
},
["Interface linguistique 2"] = {
362792,
},
["[DNT] Use Lure AI Cast"] = {
362793,
},
["Rayon central"] = {
362794,
},
["[DNT] Sand Disturbance"] = {
362796,
},
["Radiation cosmique"] = {
362797,
362798,
364977,
1224401,
1228367,
1228368,
1232894,
1232895,
1237775,
1237776,
1239403,
1260766,
1260771,
1260777,
1260779,
1260781,
1260786,
1260814,
},
["Glyphe de transfert"] = {
362801,
362802,
362803,
362833,
362834,
362835,
},
["Maw Blast Periodic (DNT)"] = {
362808,
},
["Poco-tir"] = {
362809,
362812,
363384,
363387,
365198,
},
["Clé cachée"] = {
362810,
362813,
362816,
},
["Poco-déflagration"] = {
362811,
},
["Set Vignette Record Script Data (DNT)"] = {
362814,
},
["Credit - Ingress Phase Placed [DNT]"] = {
362815,
},
["Set Vignette Record (DNT)"] = {
362817,
},
["Poco-boum !"] = {
362818,
363684,
},
["Muet"] = {
362820,
},
["Poco-protection"] = {
362821,
},
["Channel from Player to Door Bunny (DNT)"] = {
362822,
},
["Déverrouillage 01"] = {
362823,
},
["Déverrouillage 02"] = {
362824,
},
["Déverrouillage 03"] = {
362825,
},
["Aura 01 [DNT]"] = {
362826,
},
["Aura 02 [DNT]"] = {
362827,
},
["Aura 03 [DNT]"] = {
362828,
},
["Teleport to Out of Vessel Chamber (DNT)"] = {
362829,
},
["Channel from Pocopoc to Vessel (DNT)"] = {
362830,
},
["Pocopoc Activates Vessel [DNT]"] = {
362831,
},
["Cancel Aura Stacks - Progenitor Power - 99 (DNT)"] = {
362832,
},
["Fracas retentissant"] = {
362836,
363527,
363531,
363533,
},
["Explosions de faille fracturante"] = {
362838,
362839,
362840,
362842,
362846,
363631,
363691,
365615,
365617,
},
["Visual: Cosmic Leak [DNT]"] = {
362845,
},
["PvP Stats - Spec Stat Template - All Specs (Mage Tower Edition)"] = {
362847,
},
["Pocopoc Preview [DNT]"] = {
362848,
},
["Nova éclair hyperluminique"] = {
362849,
362850,
363718,
363719,
370026,
},
["[DND] Override Spell - Spider Ability Rank 00"] = {
362852,
},
["[DNT] Ping: Comment"] = {
362854,
362856,
},
["Ambience Return (DNT)"] = {
362855,
},
["Échos d’Andorhal"] = {
362863,
362864,
363025,
363026,
},
["[DNT] Progenitor Energy Zap"] = {
362866,
},
["Brillance mystique"] = {
362867,
},
["Exit (Fail) [DNT]"] = {
362869,
},
["[DNT] Ping Birds"] = {
362871,
384728,
432665,
1225002,
1236698,
},
["[DNT] Unstable Progenitor Energy"] = {
362872,
},
["Compression temporelle"] = {
362874,
362877,
377781,
},
["Can Have Elder Ara Guardian Outside Provis Esper [DNT]"] = {
362875,
},
["Ping Elder Ara Guardian [DNT]"] = {
362886,
},
["Oracle Missile (DNT)"] = {
362889,
},
["[DND] Override Spell - snail Ability Rank 00"] = {
362896,
},
["Portail du Primat"] = {
362901,
},
["Open Catalyst Wards Door [DNT]"] = {
362902,
},
["Voyage vers l’Anneau des destins"] = {
362903,
},
["Vérification conservateur - 100 points d’énergie"] = {
362906,
},
["Barre d’énergie de conservateur"] = {
362907,
},
["Conservateur hyperluminique (cosmétique)"] = {
362908,
364027,
},
["Projectiles arcaniques"] = {
362916,
373325,
373326,
387974,
387975,
396390,
404901,
404902,
},
["Invocation de traînard"] = {
362917,
},
["Annulation de Maîtrise de wyrm d’anima"] = {
362925,
},
["Disparition de tous les invoqués"] = {
362926,
},
["Despawn All Summons [DNT]"] = {
362927,
},
["Start RTC: Boss Arrives [DNT]"] = {
362929,
},
["End RTC: Boss Arrives [DNT]"] = {
362930,
},
["Évasion de Pocopoc"] = {
362933,
362954,
},
["Conservateurs hyperluminiques"] = {
362937,
362949,
363252,
363576,
363595,
},
["[DND] Override Spell - Beetle Ability Rank 00"] = {
362938,
},
["Échine épineuse"] = {
362939,
},
["Is On Peak [DNT]"] = {
362950,
},
["[DND] Override Spell - Elemental Ability Rank 00"] = {
362953,
},
["[DNT] Carry Orb through Barrier"] = {
362958,
},
["Régénération de l’infini"] = {
362961,
},
["[DNT] Ping local Enemies"] = {
362964,
1232604,
1233421,
},
["Transport d’orbe cosmique"] = {
362966,
},
["Blocker: Can Get Credit [DNT]"] = {
362967,
},
["Turn-In Orb [DNT]"] = {
362968,
363007,
},
["Lightning Pools Visual"] = {
362971,
},
["Trigger Scene"] = {
362972,
362981,
},
["Suivi de wyrm"] = {
362974,
},
["Suivi de Pélagos"] = {
362975,
},
["Piqûre paralysante"] = {
362976,
},
["Maîtrise : Fléau des géants"] = {
362980,
},
["Paralysé !"] = {
362983,
},
["Écrasement de l’infini"] = {
362984,
362985,
362992,
},
["[DND] Supportive Coroutine Engaged"] = {
362987,
},
["Lumière revitalisante"] = {
362990,
362991,
},
["Protocoles d’assistance enclenchés"] = {
362993,
},
["[DND] Power Bar  - Aura - Supportive Coroutine"] = {
362996,
},
["Summon Orb [DNT]"] = {
362997,
367251,
},
["[DND] Cancel Pet Upgrades - Supportive Coroutine"] = {
362998,
},
["Oracle Missile To Ground (DNT)"] = {
362999,
},
["Ping Corpses [DNT]"] = {
363001,
},
["Oracle Awakens (DNT)"] = {
363002,
},
["Immunité à la paralysie"] = {
363003,
},
["[DNT] Delay for Immunity"] = {
363004,
},
["Kill Credit: Done!"] = {
363008,
},
["En train de boire la potion des Progéniteurs"] = {
363010,
},
["Dropping Stuff [DNT]"] = {
363012,
},
["Surplus infini"] = {
363013,
},
["Approche de la relique"] = {
363014,
},
["Wasps Everywhere [DNT]"] = {
363015,
},
["Ground Opens Up [DNT]"] = {
363016,
},
["Progenitor Drip [DNT]"] = {
363017,
},
["Griffes nécrotiques"] = {
363019,
363020,
364329,
365437,
365438,
},
["Retour à Deuilleroi"] = {
363021,
363022,
},
["Cérémonie de disparition d’ombre"] = {
363023,
},
["Déchiffrage de relique"] = {
363034,
363139,
363258,
363575,
363594,
363961,
365577,
367711,
},
["Tethos Summon [DNT]"] = {
363035,
},
["Zèle éphémère"] = {
363036,
363037,
363100,
363101,
363111,
},
["Fabrication de pierre-clé"] = {
363038,
},
["Trigger Next Phase"] = {
363039,
443486,
},
["Breuvage des défunts"] = {
363041,
},
["Protection enchevêtrée"] = {
363042,
364354,
},
["Aura de pistage - mini-jeu du catalyseur de création"] = {
363043,
},
["Échec de la fabrication de pierre-clé"] = {
363050,
},
["Appuyer sur la case A"] = {
363051,
},
["Appuyer sur la case B"] = {
363052,
},
["Appuyer sur la case C"] = {
363053,
},
["Appuyer sur la case D"] = {
363054,
},
["Appuyer sur la case E"] = {
363055,
},
["Appuyer sur la case F"] = {
363056,
},
["Trigger Remove Tile A"] = {
363059,
},
["Trigger Remove Tile B"] = {
363060,
},
["Trigger Remove Tile C"] = {
363061,
},
["Trigger Remove Tile D"] = {
363062,
},
["Trigger Remove Tile E"] = {
363063,
},
["Trigger Remove Tile F"] = {
363065,
},
["Aura de pistage - suppression de charge du mini-jeu du catalyseur de création"] = {
363067,
},
["Pression"] = {
363070,
367027,
367030,
367031,
367032,
},
["[DNT] AIcast Start Q4 Convo"] = {
363072,
},
["Compteur mobilité"] = {
363074,
},
["Compteur défensif"] = {
363076,
},
["[DNT] Spells Equipped Counter - Utility"] = {
363078,
},
["[DNT] Dragonsmeet to Emerald Gardens"] = {
363083,
},
["Tourmenteur enténébré"] = {
363086,
},
["Add Aura Stacks - Progenitor Power +1 (TAP LIST) [DNT]"] = {
363087,
},
["Transfert cosmique"] = {
363088,
363090,
369005,
},
["Chevaucher Scorxia"] = {
363089,
},
["Élimination de personnage-joueur"] = {
363091,
},
["Invocation de Scorxia"] = {
363097,
},
["Réminiscence : contre-attaque"] = {
363098,
},
["Nascence Attendant Ride (DNT)"] = {
363102,
363103,
},
["Aéronef"] = {
363104,
428758,
431964,
431965,
436030,
436114,
446187,
446546,
449772,
449790,
449791,
450457,
453376,
453847,
453849,
454344,
455589,
460140,
460142,
460221,
460222,
},
["Nascence Attendant Ride Cancel (DNT)"] = {
363105,
},
["Extermination céleste"] = {
363108,
363109,
363110,
},
["Supernova de la Genèse"] = {
363112,
363114,
},
["Kbato"] = {
363113,
363918,
},
["Champ de matière instable"] = {
363115,
365563,
371168,
},
["Résolution rigoureuse de gladiateur"] = {
363117,
},
["Épuisement primordial"] = {
363118,
363119,
},
["Résolution retentissante de gladiateur"] = {
363121,
},
["Fissure des dévoreurs"] = {
363122,
},
["[DNT] Check for Paralyzed"] = {
363127,
},
["Atomisé"] = {
363131,
364945,
},
["Rat de l’Antre griffe-d’ébène colossal"] = {
363136,
},
["Étape 1 terminée"] = {
363137,
},
["La Malebrèche"] = {
363138,
363140,
363180,
363187,
363188,
363189,
363190,
363192,
363193,
363196,
},
["Vérification Xy’mox - 100 points d’énergie"] = {
363141,
},
["Approche de la relique 1"] = {
363142,
},
["Dilatation faible"] = {
363143,
},
["Dilatation moyenne"] = {
363144,
},
["Dilatation élevée"] = {
363145,
},
["Réminiscence du cratère Trombéclat"] = {
363146,
},
["Attaque au fléau - test"] = {
363147,
},
["Sphère de confinement"] = {
363148,
363155,
},
["Invocation d’un orbe des Progéniteurs"] = {
363149,
363150,
},
["Checking Orb [DNT]"] = {
363151,
},
["Checking Orb (Return) [DNT]"] = {
363156,
},
["Cosmic Energy Visual (DNT)"] = {
363157,
},
["Ride Orb Interaction (DNT)"] = {
363160,
},
["Ejected from Progenitor Orb (DNT)"] = {
363161,
},
["Ride Progenitor Orb 2 (DNT)"] = {
363162,
},
["[DNT] Apply Customization"] = {
363163,
},
["Saut de sphère 1"] = {
363166,
},
["Maître des sauts de sphère"] = {
363171,
},
["Mécanisme de l’oubli"] = {
363174,
},
["Appel de l’oubli"] = {
363175,
},
["Apparition d’ombre de l’Antre"] = {
363176,
},
["Rat de l’Antre peau-ombreuse colossal"] = {
363178,
},
["Vengeur (renforcé)"] = {
363181,
},
["Aura de charognards"] = {
363184,
},
["Claustrophobe (renforcé)"] = {
363185,
},
["Aura d’ombres"] = {
363191,
363228,
},
["Pleurs des damnés amplifiés"] = {
363197,
},
["Renforcement : commandant (renforcé)"] = {
363202,
},
["Renforcement : conduits funestes (renforcé)"] = {
363206,
},
["Renfort (renforcé)"] = {
363208,
},
["Durci (renforcé)"] = {
363212,
},
["Renforcement : fidèle de Klontzas (renforcé)"] = {
363215,
},
["Clouage (renforcé)"] = {
363218,
},
["Déchaîné (renforcé)"] = {
363219,
},
["Intervalle - paramétrage de la disposition du sol"] = {
363221,
},
["Renforcement : réflecteur (renforcé)"] = {
363224,
},
["Puissance surnaturelle (renforcé)"] = {
363226,
},
["Thanatophobie (renforcé)"] = {
363227,
},
["Ombres horrifiantes"] = {
363232,
363235,
},
["[DNT] Set Values"] = {
363234,
},
["Pièges et entourloupes (renforcé)"] = {
363237,
},
["Magie pervertie (renforcé)"] = {
363238,
},
["Force distordue (renforcé)"] = {
363240,
},
["Renforcement : Irrésistible (renforcé)"] = {
363244,
},
["Irrésistible (renforcé)"] = {
363247,
},
["Destin explosif (renforcé)"] = {
363248,
},
["Vombasac"] = {
363255,
},
["Invocation de Saezurah"] = {
363260,
363261,
},
["Invocation de Firim"] = {
363262,
363263,
},
["Broken Shore Scene [DNT]"] = {
363268,
},
["Chronoportail vers le rivage Brisé"] = {
363271,
},
["Chronoportail vers la confluence Temporelle"] = {
363277,
},
["Téléportation temporelle vers Azmerloth"] = {
363280,
},
["Faux départ"] = {
363282,
370688,
},
["Dissipation de corruption"] = {
363283,
363284,
},
["[DNT] Low Progenitor Energy"] = {
363286,
},
["Spectateurs"] = {
363287,
},
["Channel Pocopoc to Nascence Attendant Vehicle (DNT)"] = {
363288,
},
["Attendant Vehicle Found - Ping Pocopoc (DNT)"] = {
363289,
},
["À l’intérieur du cercle"] = {
363290,
},
["On 1st Platform (DNT)"] = {
363291,
},
["Cancel On Third Platform (DNT)"] = {
363292,
},
["Casse-roche"] = {
363293,
363294,
},
["Ping Rubble - Locus Shift  (DNT)"] = {
363295,
},
["Portail temporel vers la Guerre des Gnolls"] = {
363296,
},
["Rat de l’Antre lacère-âme colossal"] = {
363297,
},
["Constelleur"] = {
363298,
363629,
363869,
363870,
363871,
365277,
365282,
365286,
365552,
367273,
},
["Réacteur de l’éternité"] = {
363300,
363340,
363407,
363954,
368046,
368146,
368540,
368542,
368965,
},
["Domptage"] = {
363307,
365846,
391080,
391349,
401913,
401924,
417358,
},
["[DNT] Remove Aura"] = {
363308,
1222870,
1293796,
},
["[DNT] Cancel Summons and Debuffs"] = {
363309,
},
["Sceau mystérieux"] = {
363311,
363345,
363347,
363348,
},
["Summon"] = {
363313,
},
["Roped Bird [DNT]"] = {
363314,
},
["[DNT] Console 1 - Is Deactivated - Set Auto Reopen Console Timer"] = {
363316,
},
["Credit - Ingress Fragment 1 Acquired  [DNT]"] = {
363317,
},
["Credit - Ingress Fragment 2 Acquired  [DNT]"] = {
363318,
},
["Credit - Ingress Fragment 3 Acquired  [DNT]"] = {
363319,
},
["[DNT] Console 1 - Cypher No Longer Detected - Reopen Console"] = {
363320,
},
["Ping Rubble - Transport Symbol  (DNT)"] = {
363321,
},
["Ping Rubble - Ingress Phrase  (DNT)"] = {
363322,
},
["Cryptogramme actif"] = {
363326,
},
["Translateurs dimensionnels"] = {
363327,
363328,
},
["Vitesse brute"] = {
363329,
},
["Auto-reconstruction"] = {
363330,
363429,
363430,
364311,
},
["Poigne inébranlable"] = {
363332,
370718,
},
["Créature"] = {
363335,
},
["Bénédiction d’Azeroth"] = {
363337,
363338,
363339,
},
["[DNT] Console 2 - Is Deactivated - Set Auto Reopen Console Timer"] = {
363341,
},
["[DNT] Console 2 - Cypher No Longer Detected - Reopen Console"] = {
363342,
},
["Pocopoc élégante"] = {
363346,
366698,
},
["Guigne"] = {
363352,
},
["Ruée de l’ombre"] = {
363353,
389652,
389655,
},
["Bénédiction d’Azeroth - déclencheur"] = {
363354,
},
["Désalignement protoformel"] = {
363356,
},
["Invocation de schéma de protoforme"] = {
363357,
},
["[DNT] Console 1 - Cypher Detected - Inform Master Controller"] = {
363358,
},
["[DNT] Console 2 - Cypher Detected - Inform Master Controller"] = {
363359,
},
["Ping du nid"] = {
363373,
363383,
},
["Aspiration"] = {
363374,
405467,
441495,
441500,
441516,
441603,
},
["Passager du gardien"] = {
363376,
364273,
},
["[DNT] High Progenitor Energy"] = {
363378,
},
["[DND] Cancel Auras"] = {
363380,
},
["Invocation de schéma protobiotique"] = {
363382,
},
["Mode défensif"] = {
363392,
},
["Conversion de schéma"] = {
363393,
},
["Accroscendo"] = {
363394,
},
["Heurt discordant"] = {
363396,
},
["[DNT] Teleporter"] = {
363398,
},
["Forges des Progéniteurs"] = {
363404,
},
["Assaut arctique"] = {
363411,
364383,
364384,
456230,
},
["Anneaux de Précurseur"] = {
363412,
364393,
364394,
364395,
364465,
365467,
365593,
365603,
365607,
},
["Anneaux de la Genèse"] = {
363413,
363418,
363419,
363520,
363662,
364385,
364604,
365468,
365606,
365609,
365610,
365618,
365619,
365711,
366754,
368892,
},
["Revêtement fractal"] = {
363414,
364229,
368671,
},
["Énergie fractale"] = {
363415,
363416,
},
["[DNT] Death Ping Boss"] = {
363417,
376731,
},
["[DNT] I Know Console 1 is Deactivated"] = {
363421,
},
["[DNT] I Know Wall Is Active"] = {
363422,
},
["[DNT] Energy Wall - Maintain Area Trigger for Active Wall Gossip"] = {
363423,
},
["[DNT] I Know Console 2 is Deactivated"] = {
363424,
},
["Une tâche aisée"] = {
363425,
},
["Bougie allumée"] = {
363426,
1280853,
1281709,
},
["Bougie éteinte"] = {
363427,
},
["Rayon éphémère"] = {
363431,
363514,
363515,
363516,
},
["Checking Golden Orb [DNT]"] = {
363432,
},
["Interférence temporelle"] = {
363434,
},
["Invocation de vespoïdé"] = {
363436,
},
["Checking Golden Orb (Return) [DNT]"] = {
363437,
},
["Chapeau poc"] = {
363442,
},
["Déclencheur général 22"] = {
363443,
},
["Déclenchement de scène de rechange test"] = {
363444,
},
["Poc Test"] = {
363445,
},
["Chronoportail vers la Guerre des Sables changeants"] = {
363446,
},
["Couvert de guêpes"] = {
363450,
363452,
363454,
363459,
363461,
363473,
},
["Forge protobiotique"] = {
363451,
},
["Chronoportail vers les Guerres trolles"] = {
363453,
},
["Chronoportail vers la révolution pandarène"] = {
363455,
},
["Saut désactivé"] = {
363456,
},
["Téléportation : boss des remparts"] = {
363457,
},
["Chronoportail vers l’Empire noir"] = {
363458,
413931,
},
["Téléportation : Dausegne"] = {
363460,
},
["[DNT] Progenitor Energy Sensor"] = {
363462,
},
["Téléportation : Conseil de la mort"] = {
363463,
},
["Téléportation : Lihuvim"] = {
363464,
},
["Téléportation : Skolex"] = {
363465,
},
["Petit noyau"] = {
363467,
363468,
},
["Ombre vivante"] = {
363469,
363574,
363578,
368101,
373381,
373383,
373384,
1221230,
},
["Missile Delayed AoE Test"] = {
363470,
363472,
},
["Noyau dominé"] = {
363476,
363551,
363553,
365632,
},
["Téléportation : artificier Xy’mox"] = {
363477,
},
["Résonateur du gladiateur"] = {
363481,
363489,
363491,
370037,
},
["Prendre les rênes"] = {
363482,
363487,
363488,
363511,
366652,
368703,
368704,
467722,
467833,
467864,
},
["Élite du cartel"] = {
363485,
},
["Téléportation : Halondrus"] = {
363493,
},
["À la lumière"] = {
363494,
},
["Incarnation éphémère"] = {
363495,
},
["Aligneur de l’architecte"] = {
363496,
363789,
363793,
},
["Infusion ombreuse"] = {
363497,
},
["Faucille du lion"] = {
363498,
363830,
},
["Téléportation : Anduin"] = {
363499,
},
["Ruée ignée"] = {
363500,
363508,
364476,
365199,
383634,
383637,
424343,
},
["Téléportation : Zovaal"] = {
363501,
},
["Téléportation : seigneurs de l’effroi"] = {
363504,
},
["Téléportation : Rygelon"] = {
363505,
},
["Agencement du locus intérieur"] = {
363509,
},
["Maîtrise : lien de vie"] = {
363510,
},
["Matière instable"] = {
363517,
363518,
365278,
366160,
366607,
368492,
},
["Égide éternelle du gladiateur"] = {
363522,
},
["Création maudite"] = {
363525,
},
["Heurtoir haineux"] = {
363526,
363536,
},
["Mise en place de tous les pylônes dominés"] = {
363528,
},
["[DNT] Spike Ball Area Trigger"] = {
363529,
},
["Aplati"] = {
363530,
441011,
},
["Malédiction dévorante du gladiateur"] = {
363532,
363581,
367746,
},
["Rayonnement protoformel"] = {
363537,
363538,
},
["Rempart surpuissant"] = {
363540,
363541,
411378,
},
["[DND] Upgrades - Talent - Cooldown reduction - Guardian"] = {
363546,
369273,
},
["[DND] Upgrades - Talent - Cooldown reduction - Guardian 2"] = {
363547,
369272,
},
["[DND] Upgrades - Talent - Cooldown reduction - Guardian 3"] = {
363548,
369271,
},
["[DND] Ability 2 Aura"] = {
363549,
},
["Console 01 activée"] = {
363550,
},
["Console 02 activée"] = {
363552,
},
["Console 03 activée"] = {
363554,
},
["Console 04 activée"] = {
363555,
},
["Désactivation des consoles"] = {
363556,
},
["Le Rugissement du Lion"] = {
363557,
363572,
},
["[DNT] Pretend Dead (Emerge Anim)"] = {
363559,
},
["Moissonnage"] = {
363560,
363885,
363887,
364173,
364392,
367954,
},
["Troll"] = {
363568,
},
["[DND] Guardian Driver Enter"] = {
363570,
369491,
},
["[DNT] Blocked Chest Visual"] = {
363571,
367553,
},
["Décrypteurs Xy"] = {
363573,
363596,
},
["Jailer Moves Out Troops (DNT)"] = {
363577,
},
["[DND] Ability 3 Aura"] = {
363579,
},
["Rétroaction discordante"] = {
363580,
},
["Nous partons"] = {
363583,
363585,
},
["Téléporteur des Progéniteurs"] = {
363584,
},
["Barrière d’urgence"] = {
363586,
},
["[DNT] Broker X - Maintain Area Trigger for Enter Cave/Area One Liner"] = {
363588,
},
["Valse runique éternelle"] = {
363590,
364197,
364399,
366008,
},
["Règlement de comptes"] = {
363591,
364667,
364668,
},
["Déclencheur de tornade"] = {
363592,
364234,
364235,
364238,
364555,
364556,
},
["Antimatière instable"] = {
363593,
363597,
363598,
365279,
},
["Console activée"] = {
363605,
},
["Open Window: Explorer- Zip Line [DNT]"] = {
363606,
},
["Éclair de domination"] = {
363607,
},
["Granule cosmique"] = {
363612,
364337,
364338,
364564,
364566,
364586,
364599,
369695,
},
["Invocation de foule-ruines sancteforge"] = {
363613,
},
["[DNT] Initialize Customization"] = {
363614,
},
["Construction Done [DNT]"] = {
363615,
},
["[DNT] Random Glyph A"] = {
363616,
},
["Apparition de noyau - petit"] = {
363618,
363623,
365233,
},
["Rayon de tyrolienne"] = {
363619,
},
["[DNT] Ping Vfx Bunny"] = {
363620,
},
["[DNT] Cancel Random Glyph Aura"] = {
363621,
},
["[DNT] Random Glyph B"] = {
363624,
},
["[DNT] Random Glyph C"] = {
363625,
},
["[DNT] Random Glyph D"] = {
363626,
},
["[DNT] Random Glyph E"] = {
363627,
},
["[DNT] Random Glyph F"] = {
363628,
},
["Alimenter"] = {
363630,
364356,
365230,
365571,
365688,
366627,
},
["Adaptation morphologique"] = {
363635,
363636,
363637,
363993,
366936,
},
["Transposeur antique"] = {
363638,
},
["Explosion de faille fracturante"] = {
363639,
363643,
363651,
363692,
363694,
363695,
},
["Grand noyau"] = {
363640,
363649,
},
["Aura de verrouillage des failles explosives"] = {
363641,
},
["Actualisation de la configuration"] = {
363642,
},
["Apparition de noyau - grand"] = {
363645,
363647,
},
["Jailer's Attack on Zerith Mortis (DNT)"] = {
363654,
},
["Harmonisation cryptique"] = {
363655,
},
["Tourment de l’esprit"] = {
363656,
366971,
},
["Apparition de noyau - instable"] = {
363657,
363659,
367200,
},
["[DNT] Automa Nudged"] = {
363661,
},
["Frénésie meurtrière"] = {
363665,
363760,
364492,
1222698,
},
["Supercherie ciblée"] = {
363666,
364491,
},
["Bombardier fou"] = {
363667,
363805,
364490,
},
["Esprit de tempête"] = {
363668,
364473,
411100,
},
["Interact (Summon Zip Line Bunny) [DNT]"] = {
363670,
},
["Flammecœur"] = {
363671,
364472,
364523,
460942,
},
["Soin de l’âme"] = {
363672,
364470,
366779,
366780,
369064,
},
["L’aube viendra"] = {
363674,
364306,
364468,
364851,
},
["Dessein glorieux"] = {
363675,
364304,
364305,
},
["Énergie déconstructrice"] = {
363676,
363795,
},
["Explosion déconstructrice"] = {
363681,
},
["Lucidité arcanique"] = {
363682,
363683,
363685,
364539,
},
["Heurt visqueux"] = {
363686,
363764,
413923,
413934,
464285,
464336,
},
["Drop Treasure [DNT]"] = {
363700,
},
["Bufonidé patient"] = {
363701,
365061,
},
["Prototype de bondisseur"] = {
363703,
365062,
},
["Trésor lâché"] = {
363705,
},
["Bufonidé brun-roux"] = {
363706,
365063,
},
["Modèle tourmenté"] = {
363707,
363711,
363712,
363714,
},
["Revigoration gangrenée"] = {
363713,
},
["Tempête soudaine"] = {
363716,
},
["Surcharge des champs catalyseurs"] = {
363717,
},
["Kill Credit: Turn In Chest"] = {
363721,
},
["Turn-In Treasure Chest [DNT]"] = {
363722,
},
["Tourment à répétition"] = {
363725,
363726,
},
["Conversation divine"] = {
363727,
},
["Coup de coquille"] = {
363729,
},
["Thé de la Grande remontée"] = {
363733,
},
["Potentiel primordial"] = {
363734,
363911,
368686,
},
["Faim pressante"] = {
363737,
},
["Destruction frénétique"] = {
363738,
364554,
1265357,
1299944,
},
["Empressement cosmique"] = {
363739,
363741,
},
["Modify PE Timer [DNT]"] = {
363742,
},
["Tourmentin invoqué"] = {
363750,
373546,
},
["Modify PE Progress [DNT]"] = {
363751,
},
["Channel: Lightning Storm [DNT]"] = {
363756,
386112,
419615,
},
["Channel: Water Orb [DNT]"] = {
363761,
},
["[DNT] Teleport Corpses"] = {
363762,
363763,
365863,
},
["Courants sous-marins"] = {
363768,
363769,
363770,
},
["Bourrasques sauvages"] = {
363775,
363778,
},
["[DNT] Ongoing Boss"] = {
363776,
},
["[DNT] Ping Wave Controller Boss"] = {
363777,
},
["Rayon de coupe"] = {
363780,
},
["Primalist Amplifier - Storm"] = {
363781,
},
["[DND] Cypher Console Decal - Verbal 2"] = {
363784,
},
["Asservir la tempête"] = {
363785,
},
["Projectile tempétueux"] = {
363787,
},
["Interaction avec Pocopoc"] = {
363790,
},
["Area Trigger: Tornado [DNT]"] = {
363791,
},
["Ordre : destruction"] = {
363797,
},
["[DNT] Elder Ara Missile"] = {
363798,
363807,
},
["Pierre de foyer dominée"] = {
363799,
},
["[DNT] Reforging RP"] = {
363801,
},
["Floraison éphémère"] = {
363813,
},
["Swimming"] = {
363815,
},
["Racine protubérante"] = {
363816,
365553,
372552,
},
["Chaleur infernale"] = {
363817,
},
["[DNT] Override Trigger"] = {
363820,
},
["Rayon de racine protubérante"] = {
363822,
},
["Ouvrir la pierre d’accès"] = {
363824,
363825,
367326,
},
["[DNT] Kill Credit: Open Ancient Waystone"] = {
363826,
},
["[DNT] Ping Rare"] = {
363828,
},
["Âme sanglante"] = {
363831,
},
["Travailleur mûr"] = {
363836,
363838,
},
["Disparition de purotin"] = {
363841,
},
["Porter un artéfact"] = {
363845,
},
["Player Tester [DNT]"] = {
363846,
363847,
},
["Despawn Demons [DNT]"] = {
363848,
},
["Demon Tester [DNT]"] = {
363849,
363850,
},
["Invasion!"] = {
363851,
363852,
363853,
363854,
363855,
363856,
},
["Firim Stand [DNT]"] = {
363857,
},
["Visual: Shaper Interacting with Orb [DNT]"] = {
363860,
},
["Nuage éphémère"] = {
363861,
},
["Cancel - Carry Orb (DNT)"] = {
363864,
},
["Agencement du locus primus"] = {
363867,
},
["Extraite"] = {
363868,
},
["Invocation d’un excavateur"] = {
363874,
363875,
},
["Automa excavateur"] = {
363877,
363878,
},
["Analyse des crimes"] = {
363888,
},
["Analysé"] = {
363891,
},
["Archétype de découverte"] = {
363894,
},
["Invocation de Bolvar"] = {
363901,
363902,
363903,
363904,
},
["Brassage solo"] = {
363905,
363908,
369691,
392133,
392794,
392795,
392796,
},
["[DND] Cypher Console Decal - Interface 2"] = {
363909,
},
["Empilement"] = {
363913,
363917,
364553,
366769,
},
["Invocation de Firim pour le transport"] = {
363914,
},
["Écailles d’obsidienne"] = {
363916,
},
["[DND] Cypher Console Decal - Glyphic 2"] = {
363921,
},
["Puissance primordiale"] = {
363924,
368685,
389987,
1272937,
1272950,
},
["[DND] Upgrades - Talent - Cooldown reduction"] = {
363929,
369456,
},
["Déflagration réverbérante"] = {
363938,
},
["Soi passé"] = {
363940,
371803,
371869,
419430,
470785,
471109,
},
["[PH] Pocopoc Zone Ability Skill"] = {
363942,
},
["Manifestation du crépuscule"] = {
363943,
},
["[DNT] Orb of Transference"] = {
363946,
},
["Technique immortelle"] = {
363949,
364557,
364676,
},
["Avatar de destruction"] = {
363950,
387159,
456975,
1245089,
},
["Pacte de diablotin malveillant"] = {
363951,
364198,
},
["Crescendo calamiteux"] = {
363953,
364320,
364322,
},
["Saut de sphère 2"] = {
363956,
},
["Saut de sphère 3"] = {
363957,
},
["Maître de l’approche des reliques"] = {
363958,
},
["Approche de la relique 2"] = {
363959,
},
["Approche de la relique 3"] = {
363960,
},
["Égide cristalline"] = {
363962,
},
["Protection cristalline"] = {
363963,
},
["Terraformation"] = {
363967,
363974,
363980,
364048,
364051,
1239789,
1239797,
1250081,
1250091,
},
["Ouvrir la trappe"] = {
363969,
374055,
374056,
},
["Éclair de terraformation"] = {
363975,
363979,
364050,
},
["Fermer la trappe"] = {
363978,
},
["SmokeTest - DO NOT TOUCH - Area Trigger Mastery Aura"] = {
363987,
},
["Cosmic Aura [DNT]"] = {
363988,
},
["Invocation d’Ébyssian"] = {
363990,
363991,
364223,
364224,
377919,
377943,
},
["Annulation de Stellagosa"] = {
363992,
},
["Âme bénie"] = {
363995,
},
["Pulsation effroyable"] = {
363999,
364009,
},
["Accès de rage"] = {
364002,
364010,
364639,
364641,
365646,
422964,
422970,
},
["Annuler Brèche lumineuse"] = {
364003,
},
["Renforts hyperluminiques"] = {
364008,
364016,
364017,
364018,
364019,
364021,
364046,
364047,
364049,
364052,
364976,
369626,
},
["[DND] Upgrades - Talent - Cooldown reduction 2"] = {
364011,
369457,
},
["[DND] Upgrades - Talent - Cooldown reduction 3"] = {
364012,
369458,
},
["Transfert de la fonderie"] = {
364013,
},
["Channel: Earth Spikes [DNT]"] = {
364022,
375412,
419617,
},
["Channel: Lava Ball [DNT]"] = {
364026,
},
["Âme blessée"] = {
364029,
},
["Channel: Fire Pillar [DNT]"] = {
364032,
376295,
},
["Ascension hyperluminique"] = {
364039,
364040,
367509,
},
["Aliothe"] = {
364042,
},
["[DNT] Stay Awhile RP"] = {
364053,
381277,
385931,
},
["Résidu éphémère"] = {
364059,
},
["[DNT] First Conversation"] = {
364065,
},
["[DNT] Third Conversation"] = {
364066,
},
["[DNT] Second Conversation"] = {
364070,
},
["Réaction statique"] = {
364074,
374633,
},
["Cosmétique - état mort (kit d’animation)"] = {
364075,
},
["Channel Temporal Orb [DNT]"] = {
364076,
364077,
370362,
},
["Invocation de Cendrécraz"] = {
364078,
364079,
},
["[DNT] On Approach Conversation"] = {
364080,
},
["Ping Fordragon"] = {
364083,
},
["Puissant concentré de thé de chardon"] = {
364085,
},
["Supprimer l’avantage"] = {
364086,
364355,
},
["Détonation cosmique"] = {
364087,
364467,
},
["Esprit de la marque insaisissable"] = {
364088,
},
["Piétinement de Draven"] = {
364091,
368211,
},
["Ping invocations"] = {
364093,
386929,
386932,
},
["Rayon dégénératif"] = {
364096,
},
["Bottillons d’évitement"] = {
364097,
},
["Channel: Carry Supplies (Sack01/02 + Crate01/02) [DNT]"] = {
364100,
},
["Channel: Carry Sack (Sack01/02) [DNT]"] = {
364102,
},
["Channel: Carry Crate (Crate01/02) [DNT]"] = {
364103,
364352,
366378,
},
["[DNT] Geyser Trigger"] = {
364104,
},
["Impression"] = {
364109,
364110,
},
["Fracasse-sphère"] = {
364111,
364114,
},
["Mécanismes d’impression"] = {
364112,
364113,
},
["Channel: Water [DNT]"] = {
364115,
},
["Channel: Storm [DNT]"] = {
364116,
},
["Channel: Lava [DNT]"] = {
364117,
},
["Channel: Fire [DNT]"] = {
364118,
1298177,
},
["Channel: Earth [DNT]"] = {
364119,
407938,
},
["Seigneurs de l’effroi"] = {
364120,
364123,
},
["Channel: Earth to Target [DNT]"] = {
364121,
},
["Channel: Fire to Target [DNT]"] = {
364122,
421149,
},
["Channel: Lava to Target [DNT]"] = {
364124,
372714,
376855,
392906,
392967,
436627,
452570,
},
["Channel: Storm to Target [DNT]"] = {
364126,
},
["Channel: Water to Target [DNT]"] = {
364127,
371654,
},
["Channel: Water from Target [DNT]"] = {
364128,
},
["Channel: Storm from Target [DNT]"] = {
364129,
},
["Channel: Lava from Target [DNT]"] = {
364130,
},
["Channel: Fire from Target [DNT]"] = {
364131,
},
["Channel: Earth from Target [DNT]"] = {
364132,
},
["Channel: Eat From Bowl [DNT]"] = {
364135,
},
["[DNT] Geyser Bunny Spawn"] = {
364136,
},
["Cosmetic - Eat/Drink (Trigger Emote) (ANIM KIT)"] = {
364137,
},
["Channel: Eat From Bowl (SitGround) [DNT]"] = {
364139,
},
["Channel: Eat From Bowl (SitChairHigh) [DNT]"] = {
364140,
},
["Détection de granule de genèse"] = {
364141,
364143,
},
["Channel: Drink Bottle [DNT]"] = {
364145,
},
["Channel: Drink Bottle (SitGround) [DNT]"] = {
364146,
},
["[DND] Upgrades - Talent - Verbal 2 - Muted Jiro - Rank 2"] = {
364148,
},
["Channel: Drink Bottle (SitChairHigh) [DNT]"] = {
364149,
},
["[DND] Upgrades - Talent - Verbal 2 - Muted Jiro - Rank 3"] = {
364150,
},
["[DND] Upgrades - Talent - Verbal 2 - Muted Jiro - Rank 4"] = {
364151,
},
["Channel: Show-Off (Fire) [DNT]"] = {
364153,
1237854,
},
["Catalyse de granule"] = {
364154,
364191,
},
["Repos de mort"] = {
364157,
},
["[DND] Upgrades - Talent - Glyphic 2 - Cost Decrease - Rank 1"] = {
364158,
},
["[DND] Upgrades - Talent - Verbal 2 - Muted Jiro - Rank 1"] = {
364160,
},
["[DND] Upgrades - Talent - Interface 1 - Increase Energy Cap - Rank 1"] = {
364166,
},
["[DND] Upgrades - Talent - Interface 1 - Increase Energy Cap - Rank 2"] = {
364168,
},
["[DND] Upgrades - Talent - Interface 1 - Increase Energy Cap - Rank 3"] = {
364169,
},
["Granule de genèse instable"] = {
364170,
},
["Brûlure acide enchantée"] = {
364171,
},
["Channel: Show-Off (Lava) [DNT]"] = {
364172,
},
["Invocation de dard ambystome"] = {
364174,
},
["Invocation de scarabidé féroce"] = {
364176,
},
["Channel: Show-Off (Earth) [DNT]"] = {
364177,
},
["Invocation de galliforme violent"] = {
364178,
},
["Channel: Show-Off (Storm) [DNT]"] = {
364179,
376174,
},
["Invocation de multipoulet"] = {
364181,
},
["Invocation de géomentaire stabilisé"] = {
364182,
},
["Invocation de méduse terrifiante"] = {
364184,
},
["[DNT] Kill Credit: Orb Picked Up"] = {
364186,
},
["Channel: Show-Off (Water) [DNT]"] = {
364188,
},
["[DNT] Door FX"] = {
364192,
369738,
369742,
369743,
411652,
},
["Invocation de protofilament"] = {
364193,
},
["Petite Ko"] = {
364195,
375910,
384679,
},
["Channel: Read Scroll [DNT]"] = {
364199,
},
["Channel: Read Scroll (SitGround) [DNT]"] = {
364200,
1277280,
},
["Channel: Read Scroll (SitChairHigh) [DNT]"] = {
364201,
},
["Ping Self and Summons 1 [DNT]"] = {
364202,
},
["Channel: Scroll Ritual (Water) [DNT]"] = {
364203,
},
["Racines fracassantes"] = {
364210,
364215,
},
["[DNT] Teleport Inside Storeroom (Quest)"] = {
364211,
},
["Channel: Scroll Ritual (Earth) [DNT]"] = {
364218,
},
["Frappe déconstructrice"] = {
364219,
},
["Channel: Scroll Ritual (Fire) [DNT]"] = {
364220,
419618,
},
["Channel: Scroll Ritual (Lava) [DNT]"] = {
364221,
},
["Channel: Scroll Ritual (Storm) [DNT]"] = {
364222,
},
["Annulation d’Ébyssian"] = {
364225,
},
["Force de la harde"] = {
364230,
364232,
364233,
},
["Tombe éternelle"] = {
364243,
364244,
364245,
364246,
},
["Sombre zèle"] = {
364247,
364248,
},
["Invocation de léporidé bondissant"] = {
364251,
},
["Invocation de microlicidé"] = {
364252,
},
["Invocation d’archétype de vigilance"] = {
364254,
},
["Invocation de Cokille"] = {
364255,
},
["Invocation de vipéridé menaçant"] = {
364256,
},
["[DNT] Hold Basket"] = {
364258,
370796,
},
["Invocation d’archétype de renouveau"] = {
364259,
},
["À la volée – abandon"] = {
364264,
377607,
},
["Décomposition stellaire"] = {
364267,
364381,
364382,
368524,
368525,
},
["Vague de germination"] = {
364269,
364272,
364280,
364281,
364284,
364285,
},
["[DNT] Teleport Inside Storeroom"] = {
364274,
},
["[DNT] Transference"] = {
364275,
364279,
},
["Pousse carnivore"] = {
364276,
},
["[DNT] Teleport Outside Storeroom"] = {
364278,
},
["[DNT] Oracle Dodecahedron VFX"] = {
364287,
},
["Nature reforgée"] = {
364290,
364291,
364313,
364314,
364315,
364326,
364327,
},
["[DNT] Teleport Tahli"] = {
364293,
364294,
},
["[DNT] Inside Cradle"] = {
364295,
},
["[DNT] Inside Hallway"] = {
364296,
},
["Barrière éphémère"] = {
364312,
365036,
366151,
368809,
},
["Essence accablante"] = {
364318,
},
["Ruissellement cosmique"] = {
364321,
364323,
},
["Channel: Carry Barrel (Barrel01) [DNT]"] = {
364324,
},
["Clarification avancée"] = {
364328,
},
["Bénédiction du bronze"] = {
364342,
381732,
381741,
381746,
381748,
381749,
381750,
381751,
381752,
381753,
381754,
381756,
381757,
381758,
432652,
432655,
432658,
432674,
442744,
},
["[DNT] Hold Torch"] = {
364346,
},
["Rituel de ruine"] = {
364349,
364433,
387156,
387157,
},
["Bulle sûre"] = {
364351,
},
["Bénédiction de Graal"] = {
364353,
},
["Lihuvim"] = {
364357,
367147,
367148,
369554,
370106,
},
["[DNT] Devourer Boss Transform"] = {
364360,
},
["Plan de l’architecte"] = {
364362,
},
["[DNT] Domination Decay"] = {
364364,
364366,
364367,
},
["Floraison de rénovation"] = {
364365,
364686,
},
["Pousse germée"] = {
364368,
},
["[DNT] Stabbed With Maw Weapons"] = {
364369,
},
["Barrage de canonnière"] = {
364373,
},
["Tir de barrage"] = {
364374,
364375,
1260642,
1260643,
1260648,
1260701,
},
["Barrage hyperluminique"] = {
364376,
},
["Glimmercane Outside Untamed Verdure [DNT]"] = {
364377,
},
["Invocation de Brillecane"] = {
364378,
},
["Maintien de l’invocation : Brillecane"] = {
364379,
},
["Effondrement gravitationnel"] = {
364386,
364419,
364420,
1239089,
1239095,
1239098,
1255453,
},
["Channel: Carry Egg (Random color) [DNT]"] = {
364398,
},
["Channel: Carry Dragon Crystal Focus [DNT]"] = {
364400,
},
["Channel: Carry Egg (Black 01) [DNT]"] = {
364402,
},
["Channel: Carry Egg (Blue 01) [DNT]"] = {
364403,
},
["[DNT] Start Puzzle"] = {
364404,
364410,
364412,
},
["Channel: Carry Egg (Bronze 01) [DNT]"] = {
364405,
},
["Channel: Carry Egg (Green 01) [DNT]"] = {
364406,
},
["Channel: Carry Egg (Red 01) [DNT]"] = {
364407,
},
["Souffle du cosmos"] = {
364415,
},
["Réceptacle grandiose"] = {
364417,
},
["Poings de primordium"] = {
364418,
},
["Explosion déchirante"] = {
364421,
},
["Pilier céleste"] = {
364423,
365478,
},
["Esprit assombri"] = {
364424,
373226,
},
["Marque de cartel"] = {
364426,
366183,
},
["Connaissance"] = {
364427,
469926,
1264999,
1265003,
1265614,
1265615,
1265616,
1265617,
1265618,
1265619,
1265620,
1265621,
1265713,
1265714,
1265715,
},
["De l’ombre"] = {
364428,
461890,
},
["Éclair hyperluminique"] = {
364429,
366189,
},
["Ping Self and Summons 2 [DNT]"] = {
364430,
},
["Ping Self and Summons 3 [DNT]"] = {
364431,
},
["Fusion de noyau d’antimatière"] = {
364432,
},
["Ping Self and Summons 4 [DNT]"] = {
364434,
},
["Ping Self and Summons 5 [DNT]"] = {
364435,
},
["Arraché au portail"] = {
364436,
},
["Malice délibérée"] = {
364437,
387056,
},
["Paramétrage de la disposition du sol P2"] = {
364441,
},
["Frappe hyperluminique"] = {
364442,
},
["Auto-désarmement (2 s)"] = {
364450,
},
["Gnomélia Biellehart"] = {
364451,
},
["Victuailles variées de Zovaal"] = {
364474,
364479,
364484,
},
["Téléportation : centre Cosmique"] = {
364475,
},
["Résonance de Pocopoc"] = {
364477,
365159,
},
["Dénicheur de trésors"] = {
364478,
},
["Vision de Zereth"] = {
364480,
},
["Chœur tourmenté"] = {
364482,
364483,
},
["[DNT] Summon Mi"] = {
364486,
},
["Drain d’espoir"] = {
364494,
364495,
364496,
},
["[DNT] Third Quest Started"] = {
364498,
},
["[DNT] Second Quest Started"] = {
364499,
},
["[DNT] Cancel Third Quest Aura"] = {
364500,
},
["[DNT] Cancel Second Quest Aura"] = {
364501,
},
["[DNT] First Quest Started"] = {
364505,
},
["[DNT] Cancel First Quest Aura"] = {
364506,
},
["Ouverture de fenêtre : zone d’artisanat de Vikthrus"] = {
364510,
},
["Sang dévorant"] = {
364511,
364520,
364522,
364530,
364923,
},
["Emote d’apparition"] = {
364513,
},
["Embarquer"] = {
364515,
},
["Victuailles variées de Zovaal x 2"] = {
364516,
},
["Victuailles variées de Zovaal x 3"] = {
364517,
},
["Victuailles variées de Zovaal x 4"] = {
364518,
},
["Rayon jiro"] = {
364519,
},
["Kill Credit: Find a Schematic"] = {
364521,
},
["Réintégration de schéma : dard ambystome"] = {
364524,
},
["Défaire"] = {
364525,
364582,
364583,
1252047,
1252054,
1252130,
},
["[DNT] Despawn Will Farming"] = {
364526,
},
["Dard ambystome"] = {
364527,
},
["Manger la soupe"] = {
364529,
},
["[DNT] Memory Chamber"] = {
364532,
368991,
},
["[DNT] AICast: Despawn Personal Phase"] = {
364533,
},
["Choice: Set Enchanting State (DNT)"] = {
364534,
},
["[DNT] Submerged"] = {
364536,
368267,
374065,
464951,
1230360,
1251658,
1265926,
},
["[DNT] Broker Vanish"] = {
364537,
},
["Clairvoyance de tireur de précision"] = {
364538,
},
["Clairvoyance de tireur de précision x 2"] = {
364542,
},
["Clairvoyance de tireur de précision x 3"] = {
364543,
},
["Clairvoyance de tireur de précision x 4"] = {
364545,
},
["Archétype de métamorphose"] = {
364549,
},
["[DNT] Summon Wind Eagle"] = {
364550,
},
["Archétype de survie"] = {
364551,
},
["Failed (DNT)"] = {
364552,
},
["[DNT] Cancel Memory Chamber"] = {
364560,
},
["Noyau moyen"] = {
364561,
364619,
},
["Apparition de noyau - moyen"] = {
364562,
364565,
365254,
},
["Archétype de mouvement"] = {
364568,
},
["Archétype de satisfaction"] = {
364570,
},
["Archétype d’animation"] = {
364571,
},
["Archétype de concentration"] = {
364572,
},
["Archétype de renouveau"] = {
364573,
},
["Verrouillage de piège de stase"] = {
364574,
364575,
},
["Archétype de multiplicité"] = {
364576,
364677,
},
["Archétype de vigilance"] = {
364578,
},
["Archétype de ruse"] = {
364580,
},
["Archétype de prédation"] = {
364581,
},
["Archétype de sérénité"] = {
364584,
},
["Archétype de malice"] = {
364585,
},
["Channel: Lava (ChannelCastOmni) [DNT]"] = {
364588,
376861,
},
["Invocation : conducteur d’âme"] = {
364589,
},
["Reverse Cast Ride Seat 1 (SUMMON RIDE ME)"] = {
364590,
},
["[DNT] Set Keystone Map: Tazavesh: Streets"] = {
364594,
},
["[DNT] Set Keystone Map: Tazavesh: Gambit"] = {
364595,
},
["[DNT] Light Infused"] = {
364596,
},
["[DNT] On Accept"] = {
364602,
1270442,
},
["Assaut unifié"] = {
364603,
},
["[DND] Upgrades - Talent - Interface 1 - Aggressive Coroutines - Rank 1"] = {
364605,
},
["[DND] Upgrades - Talent - Interface 1 - Aggressive Coroutines - Rank 2"] = {
364606,
},
["[DND] Upgrades - Talent - Interface 1 - Aggressive Coroutines - Rank 3"] = {
364607,
},
["[DND] Upgrades - Talent - Interface 1 - Supportive Coroutine - Rank 1"] = {
364609,
},
["[DND] Upgrades - Talent - Interface 1 - Supportive Coroutine - Rank 2"] = {
364610,
},
["[DND] Upgrades - Talent - Interface 1 - Supportive Coroutine - Rank 3"] = {
364611,
},
["Canalisation de Givre"] = {
364613,
},
["Écho de destruction"] = {
364614,
364615,
},
["Échos de destruction"] = {
364617,
},
["Déclenchement de la scène"] = {
364618,
364969,
},
["[DND] Upgrades - Talent - Interface 1 - Core as Vehicle Mount - Rank 1"] = {
364620,
},
["[DND] Upgrades - Talent - Interface 1 - Core as Vehicle Mount - Rank 2"] = {
364621,
},
["Dévoration finale"] = {
364622,
364627,
},
["Fracas matriciel"] = {
364623,
},
["Bijou imprégné d’arcanes"] = {
364624,
},
["[DND] Upgrades - Talent - Verbal 2 - Stat Increase - Rank 1"] = {
364625,
},
["[DND] Upgrades - Talent - Verbal 2 - Stat Increase - Rank 2"] = {
364626,
},
["Alerter la harde"] = {
364628,
},
["[DND] Upgrades - Talent - Verbal 2 - Stat Increase - Rank 3"] = {
364629,
},
["Infernal Core"] = {
364630,
364638,
},
["[DNT] Primus Cast"] = {
364631,
},
["Bâton enchanté"] = {
364632,
},
["[DND] Upgrades - Talent - Verbal 2 - Take Over Time - Rank 1"] = {
364633,
},
["[DND] Upgrades - Talent - Verbal 2 - Take Over Time - Rank 2"] = {
364634,
},
["Dévoiler les escales"] = {
364635,
},
["[DND] Upgrades - Talent - Verbal 2 - Take Over Time - Rank 3"] = {
364636,
},
["Unité"] = {
364642,
364738,
364743,
364758,
364814,
364824,
364852,
364857,
364911,
364922,
364929,
364939,
387431,
},
["Haine croissante"] = {
364646,
364647,
364648,
},
["[DND] Upgrades - Talent - Verbal 2 - Energy Gain Freq - Rank 1"] = {
364651,
},
["[DND] Upgrades - Talent - Verbal 2 - Energy Gain Freq - Rank 2"] = {
364653,
},
["[DND] Upgrades - Talent - Verbal 2 - Energy Gain Freq  - Rank 3"] = {
364654,
},
["[DNT] Librarian Quest Started"] = {
364655,
},
["[DNT] Completed Librarian Quest"] = {
364656,
},
["Portail vers le Refuge"] = {
364657,
},
["Teach Taxi Node - Resonant Peaks (DNT)"] = {
364659,
},
["Activer l’escale - Berceau de la Genèse bêta"] = {
364660,
},
["Dervichane"] = {
364661,
364662,
},
["Infusion prolongée"] = {
364663,
},
["Scarabidé féroce"] = {
364665,
},
["Éruptions souterraines"] = {
364666,
364919,
364921,
364932,
365201,
},
["Channel: Lava Pool [DNT]"] = {
364671,
376070,
},
["Orbe de lave"] = {
364672,
412221,
424895,
424901,
427365,
427366,
427367,
427368,
427369,
427370,
},
["Channel: Earth (CustomSpell03) [DNT]"] = {
364673,
},
["Channel: Earth (ChannelCastOmni) [DNT]"] = {
364674,
},
["Multipoulet"] = {
364679,
},
["Channel: Earth Orb (Can Move) [DNT]"] = {
364680,
},
["Channel: Earth Pool [DNT]"] = {
364682,
},
["Galliforme violent"] = {
364687,
},
["Géomentaire stabilisé"] = {
364688,
},
["Noyau omnipotentiel"] = {
364689,
},
["Écho résonnant"] = {
364690,
466505,
},
["Protofilament"] = {
364691,
},
["Propagation d’ombres rapide"] = {
364692,
},
["Orbe de terre"] = {
364694,
374084,
},
["Méduse terrifiante"] = {
364695,
},
["Lancer les plantes médicinales"] = {
364696,
},
["Microlicidé"] = {
364697,
},
["Cokille"] = {
364698,
},
["Vipéridé menaçant"] = {
364699,
},
["Vombata fouisseur"] = {
364700,
},
["Léporidé bondissant"] = {
364703,
},
["[DNT] Holding Orb"] = {
364708,
},
["Réintégration de schéma : scarabidé féroce"] = {
364732,
},
["Graines de croissance rampante"] = {
364735,
},
["Énervé par les plantes"] = {
364737,
},
["Réintégration de schéma : multipoulet"] = {
364744,
},
["Réintégration de schéma : galliforme violent"] = {
364745,
},
["Réintégration de schéma : géomentaire stabilisé"] = {
364746,
},
["Réintégration de schéma : noyau omnipotentiel"] = {
364747,
},
["Réintégration de schéma : écho résonnant"] = {
364749,
},
["Réintégration de schéma : protofilament"] = {
364753,
},
["Réintégration de schéma : méduse terrifiante"] = {
364756,
},
["Réintégration de schéma : léporidé bondissant"] = {
364757,
},
["Réintégration de schéma : microlicidé"] = {
364759,
},
["Réintégration de schéma : Cokille"] = {
364760,
},
["Azurathel"] = {
364761,
364762,
},
["Réintégration de schéma : vipéridé menaçant"] = {
364763,
},
["Réintégration de schéma : vombata fouisseur"] = {
364764,
},
["Chasse des loups"] = {
364769,
364886,
},
["[DNT] Pick Up & Carry Orb In Front"] = {
364771,
},
["Icône de sort accessoire Rune de Progéniteur 1 (ADC)"] = {
364772,
},
["Icône de sort accessoire Rune de Progéniteur 4 (ADC)"] = {
364775,
},
["Icône de sort accessoire Rune de Progéniteur 8 (ADC)"] = {
364776,
},
["Corpse Catcher Resonant Peaks [DNT]"] = {
364783,
},
["Cancel Aura Stacks - Progenitor Power - 30 (DNT)"] = {
364789,
},
["Force Learn Taxi Nodes from Area  [DNT]"] = {
364790,
},
["Treasure 1 Locus Gained - Player [DNT]"] = {
364793,
},
["Treasure 2  Locus Gained - Player [DNT]"] = {
364794,
},
["Treasure 3  Locus Gained - Player [DNT]"] = {
364795,
},
["Treasure 4  Locus Gained - Player [DNT]"] = {
364796,
},
["Treasure 5  Locus Gained - Player [DNT]"] = {
364797,
},
["Progenitor Rune 3 Widget Icon Spell (DNT)"] = {
364798,
},
["Progenitor Rune 2 Widget Icon Spell (DNT)"] = {
364799,
},
["Progenitor Rune 5 Widget Icon Spell (DNT)"] = {
364800,
},
["Progenitor Rune 6 Widget Icon Spell (DNT)"] = {
364801,
},
["Progenitor Rune 7 Widget Icon Spell (DNT)"] = {
364802,
},
["Progenitor Rune 9 Widget Icon Spell (DNT)"] = {
364803,
},
["Progenitor Rune 10 Widget Icon Spell (DNT)"] = {
364804,
},
["Progenitor Rune 11 Widget Icon Spell (DNT)"] = {
364805,
},
["Progenitor Rune 12 Widget Icon Spell (DNT)"] = {
364806,
},
["Effusion accablante"] = {
364808,
},
["Barrière d’essence"] = {
364811,
},
["Protection cosmique"] = {
364822,
458247,
458262,
},
["Exilé"] = {
364829,
},
["Frappes d’exil"] = {
364830,
},
["Curiosité attisée"] = {
364831,
368051,
},
["Projection impie"] = {
364839,
364840,
364865,
364866,
364867,
},
["Noyau fracturé"] = {
364843,
364845,
},
["Terminée"] = {
364848,
1286799,
1286803,
},
["Projections impies"] = {
364850,
},
["Dismiss Real Core Bot (DNT)"] = {
364862,
},
["Révélation d’anomalie"] = {
364871,
},
["Ping Poco ouest"] = {
364887,
},
["Assaut illusoire"] = {
364888,
364889,
364890,
364891,
},
["Channel: Lightning to Target PRECAST TEST [DNT]"] = {
364894,
},
["[DND] Cypher Currency - Aura Regen - MAIN"] = {
364896,
},
["[DNT] Skolex Beauty Stuff 2"] = {
364898,
},
["[DND] Cypher Currency - Cancel Aura Stacks"] = {
364901,
},
["Ping Poco sud-ouest"] = {
364903,
},
["Rayon pré-incantation"] = {
364907,
},
["Ping Poco sud"] = {
364909,
},
["Puissance ombreuse"] = {
364920,
365097,
},
["Rafale d’ailes"] = {
364941,
365041,
390861,
466820,
466840,
},
["Chevaucher la Jiro primordiale"] = {
364946,
364947,
},
["[DNT] AIcast Attuning"] = {
364958,
},
["Surcharge de noyau"] = {
364962,
364963,
},
["Réminiscence : libre arbitre 03"] = {
364964,
},
["[DNT] AIcast AiCast Attuning"] = {
364965,
},
["Jiro secouru"] = {
364968,
},
["Déconstructrice"] = {
364971,
365491,
},
["[DNT] Boss Emote - Jiro Will Not Leave"] = {
364973,
},
["Rempart tempétueux"] = {
364974,
393467,
},
["[DNT] Mine Visuals"] = {
364980,
},
["[DND] Pocopoc Energy"] = {
364981,
},
["Annulation de l’incantation du siège 2"] = {
364983,
},
["Morsures béantes"] = {
364985,
},
["Ajout d’un ping de vérification"] = {
364989,
364990,
},
["Forme énergétique"] = {
364991,
365004,
465379,
471555,
1214803,
1214817,
1214894,
1214895,
1214913,
1215306,
},
["Lancer de granule"] = {
364997,
364998,
},
["Cristallisé"] = {
364999,
},
["Test <DNT>"] = {
365003,
},
["Terreur psychique"] = {
365008,
369011,
},
["Étincelle de drain"] = {
365009,
365016,
365192,
},
["Étincelle cosmique"] = {
365011,
},
["Mot de domination : Bouclier"] = {
365013,
},
["Étoile malfaisante"] = {
365017,
365021,
365024,
365030,
365112,
365992,
366674,
373057,
373060,
},
["Supernova éphémère"] = {
365018,
},
["Substance visqueuse paralysante"] = {
365020,
365225,
},
["Armée illusoire"] = {
365022,
365025,
365026,
},
["Chef Pocopoc"] = {
365023,
366694,
},
["Retour de Pélagos"] = {
365027,
365028,
},
["Ad astra"] = {
365031,
365032,
367776,
367777,
},
["Floraison revigorante"] = {
365037,
365038,
365306,
365308,
366846,
},
["Sombres reflets"] = {
365039,
365120,
365121,
365451,
},
["Piétinement autoritaire"] = {
365044,
365053,
},
["[DNT] Start KalirConvo"] = {
365054,
},
["10.0 The Forbidden Reach - Raszageth the Storm-Eater Trigger 002 (Visual)"] = {
365059,
},
["Tempête aveuglante"] = {
365060,
},
["Terminer les quêtes du chapitre 4 (phase 8)"] = {
365066,
},
["Calamité circulaire"] = {
365067,
365152,
365154,
365156,
},
["[DNT] Taelia Stand"] = {
365069,
},
["Réminiscence : libre arbitre 02"] = {
365075,
},
["[DNT] Backup Award Kill Credit"] = {
365081,
365111,
},
["Réintégration de schéma : cervidé régalien pâle"] = {
365082,
},
["Réintégration de schéma : destrier de Zereth scindé"] = {
365084,
},
["Réintégration de schéma : Coursemort"] = {
365085,
},
["Réintégration de schéma : virevolteuse vespoïdée"] = {
365086,
},
["Réintégration de schéma : vespoïdé ailes-de-bronze"] = {
365087,
},
["Réintégration de schéma : Apix"] = {
365088,
},
["Réintégration de schéma : morgoptère forgé"] = {
365089,
},
["Réintégration de schéma : chasseur aile-du-désert"] = {
365090,
},
["Réintégration de schéma : raptora antradapté"] = {
365091,
},
["Réintégration de schéma : raptora planeur"] = {
365092,
},
["Réintégration de schéma : clampant de la Genèse"] = {
365093,
},
["Réintégration de schéma : rampant tarachnidé"] = {
365094,
},
["Réintégration de schéma : glisseuse ineffable"] = {
365095,
},
["Réintégration de schéma : bufonidé plaque-d’or"] = {
365096,
},
["Réintégration de schéma : bufonidé patient"] = {
365098,
},
["Réintégration de schéma : prototype de bondisseur"] = {
365099,
},
["Réintégration de schéma : bufonidé brun-roux"] = {
365101,
},
["Réintégration de schéma : flaire-cristaux curieux"] = {
365102,
},
["Réintégration de schéma : vombata assombri"] = {
365103,
},
["Réintégration de schéma : vombata décoré"] = {
365104,
},
["Réintégration de schéma : Sérénade"] = {
365105,
},
["Réintégration de schéma : hélicidé de bronze"] = {
365106,
},
["Try To Say Something [DNT]"] = {
365107,
368929,
},
["Réintégration de schéma : prototype de lestopode raté"] = {
365108,
},
["Réintégration de schéma : hélicidé écarlate"] = {
365109,
},
["Particule éphémère"] = {
365117,
368672,
368673,
368674,
368676,
368814,
368815,
369168,
},
["Être éphémère"] = {
365119,
},
["Dazzled Screen Effect (DNT)"] = {
365124,
},
["Dazzled Screen Effect Escalation (DNT)"] = {
365125,
},
["[DNT] Unequip Vambraces"] = {
365130,
},
["[DNT] Equip Long Vambraces"] = {
365131,
470806,
},
["[DNT] Equip Diamond Vambraces"] = {
365132,
},
["[DNT] Unequip Face Decoration"] = {
365133,
},
["[DNT] Equip Face Decoration"] = {
365134,
},
["[DNT] Unequip Core Shield"] = {
365135,
},
["[DNT] Equip Core Shield"] = {
365136,
},
["[DNT] Unequip Core Upgrade"] = {
365137,
},
["[DNT] Equip Core Upgrade"] = {
365138,
},
["Need: Resource 2 [DNT]"] = {
365139,
},
["Need: Resource 3 [DNT]"] = {
365140,
},
["Need: Resource 4 [DNT]"] = {
365141,
},
["Need: Resource 5 [DNT]"] = {
365142,
},
["Need: Resource 6 [DNT]"] = {
365143,
},
["Need: Resource 7 [DNT]"] = {
365145,
},
["Need: Resource 8 [DNT]"] = {
365146,
},
["Volonté dominante"] = {
365153,
},
["Gelée affaiblissante"] = {
365155,
365165,
},
["Check: Construction Done [DNT]"] = {
365160,
},
["Construction Table Aura [DNT]"] = {
365163,
},
["Heurt cosmique"] = {
365168,
365171,
365251,
},
["Barrière souillée"] = {
365173,
365293,
365295,
365633,
},
["Frappes protectrices"] = {
365175,
365176,
},
["[DNT] E'rnee Transform"] = {
365178,
365179,
},
["Commandement de Neltharion"] = {
365186,
365498,
},
["Lame de la Mange-tempêtes"] = {
365194,
365413,
375568,
391975,
},
["Quest Accept [DNT]"] = {
365195,
367962,
368981,
465760,
1225495,
1298493,
},
["Prisme d’inversion"] = {
365200,
365202,
365266,
},
["Ping Self and Summons 6 [DNT]"] = {
365203,
},
["Ping Self and Summons 7 [DNT]"] = {
365204,
},
["Voie du Commencement"] = {
365205,
},
["Energy 01 Scene (DNT)"] = {
365206,
},
["Energy 02 Scene (DNT)"] = {
365208,
},
["Amiral Pocopoc"] = {
365211,
366699,
},
["Cancel Aura by Label - Dazzled (DNT)"] = {
365213,
},
["Coup de tête débilitant"] = {
365215,
},
["Espoir d’Anduin"] = {
365218,
},
["Angoisse partagée"] = {
365223,
},
["Brise-chaînes"] = {
365224,
},
["Breaking the Oathmaker Conversation"] = {
365231,
},
["RTC : Libre arbitre"] = {
365232,
},
["Ping Self and Summons 8 [DNT]"] = {
365234,
},
["[DND] Upgrades - Talent - Glyphic 2 - Cost Decrease - Rank 2"] = {
365238,
},
["[DNT] Check for Players"] = {
365244,
464192,
1309573,
},
["Ping d’Automa"] = {
365245,
},
["Noyau"] = {
365247,
},
["[DNT] Backup Kill Credit"] = {
365248,
1291106,
},
["Éveil cosmique"] = {
365249,
365250,
},
["Visuels des gardes"] = {
365253,
},
["[DNT] Hold Carpet Roll"] = {
365256,
},
["Création d’Automa sentinelle"] = {
365257,
366026,
368868,
},
["Automa sentinelle"] = {
365258,
},
["RTC: Free Will Credit"] = {
365259,
},
["Arbre d’émeraude amélioré"] = {
365262,
},
["Spores virulentes"] = {
365267,
365340,
365372,
365554,
},
["Frappes d’humilité"] = {
365269,
365270,
365271,
365272,
366931,
},
["Malveillance fébrile"] = {
365274,
},
["Corpse Catcher Resonant Peaks - Interiors [DNT]"] = {
365275,
},
["Téléporteur - intérieur"] = {
365276,
},
["Décompte du vestige"] = {
365291,
},
["Prisme écrasant"] = {
365294,
365297,
},
["[DNT] Throw Water"] = {
365296,
},
["Protocole d’élimination"] = {
365299,
365301,
409942,
410764,
449155,
449157,
},
["[DNT] Ping Oracle"] = {
365303,
},
["Blessure phasique"] = {
365309,
367176,
},
["[DNT] Skip to Stormheim"] = {
365312,
},
["Faille des dévoreurs (cosmétique)"] = {
365313,
},
["[DNT] Return to Docks"] = {
365314,
370085,
},
["Ignorer l’intro de Zereth Mortis"] = {
365316,
},
["Rebel Leadership Back flag (Dragonspawn) [DNT]"] = {
365319,
},
["Rebel Leadership Back flag (Drakonid) [DNT]"] = {
365322,
},
["Invocation d’E’rnie"] = {
365323,
365326,
365357,
365358,
365366,
366069,
},
["Global - Copy Me - Teleport to Transport Safe Loc"] = {
365327,
},
["[DND] Upgrades - Talent - Glyphic 2 - Duration Increase - Rank 1"] = {
365332,
},
["Chaînes d’angoisse amplifiées"] = {
365333,
},
["Prédateur cosmique"] = {
365334,
},
["[DND] Upgrades - Talent - Glyphic 2 - Duration Increase - Rank 2"] = {
365335,
},
["IGC: Raszageth the Storm-Eater"] = {
365341,
369205,
},
["Invocation d’incube"] = {
365349,
},
["Recharge de Pocopoc"] = {
365351,
},
["Pacte d’incube"] = {
365355,
},
["Pacte de succube"] = {
365360,
},
["Écho tourmenteur"] = {
365368,
365371,
},
["Courroux de la Mange-tempêtes"] = {
365374,
378755,
},
["Protocole de redimensionnement"] = {
365376,
},
["[DND] Ping Pocopoc To Ride Customizer"] = {
365379,
},
["Check if 65330 and 65337 completed to auto complete 64889  (DNT)"] = {
365380,
},
["Nuage nébulaire"] = {
365381,
},
["Instabilité fluctuante"] = {
365384,
},
["Cri d’aversion"] = {
365385,
},
["Trait apocalyptique"] = {
365386,
},
["[DNT] E'rnee Scatter"] = {
365388,
365398,
365407,
365408,
365410,
},
["Gardien résonant actif"] = {
365391,
},
["[DND] Upgrades - Talent - Glyphic 2 - Crystalized Buff - Rank 1"] = {
365392,
},
["[DND] Upgrades - Talent - Glyphic 2 - Cost Decrease - Rank 3"] = {
365393,
},
["[DND] Upgrades - Talent - Glyphic 2 - Duration Increase - Rank 3"] = {
365394,
},
["[DNT] Area Pulse"] = {
365395,
},
["Aspersion embourbante"] = {
365399,
},
["[DND] Upgrades - Talent - Glyphic 2 - Keep More Buffs - Rank 1"] = {
365402,
},
["[DND] Upgrades - Talent - Glyphic 2 - Keep More Buffs - Rank 2"] = {
365403,
},
["[DNT] KC: Grant Meet Credit"] = {
365405,
},
["Domination absolue"] = {
365418,
365444,
365852,
},
["Incarnation du tourment"] = {
365419,
},
["Évacuation éphémère"] = {
365421,
365422,
},
["Séisme submergé"] = {
365424,
365440,
365442,
365574,
},
["Ingestion de vitalité"] = {
365426,
365439,
365441,
365446,
},
["[DNT] Ping E'rnee"] = {
365427,
},
["Décrypteurs du cartel Xy"] = {
365428,
},
["Test Gathered  Item 01"] = {
365430,
},
["Fire Rifle Periodically [DNT]"] = {
365435,
},
["Feindre la mort permanent (désaturé, effets de l’Antre)"] = {
365443,
},
["Âme meurtrie"] = {
365445,
389985,
1242284,
},
["Visuel de réussite de la case de feu"] = {
365448,
},
["[DND] Ping Customizer To Make Player Ping Automa"] = {
365449,
},
["[DND] Ping Pocopoc for Direct Ride"] = {
365450,
},
["Éphémère harmonisé"] = {
365455,
365474,
},
["Pierre d’harmonisation d’éphémère"] = {
365456,
365457,
},
["Vague de haine"] = {
365458,
365463,
365739,
365744,
366142,
366143,
366144,
},
["Crédit de mort : plein d’eau"] = {
365460,
},
["Apparition de revenant des tempêtes"] = {
365461,
},
["[DNT] Channel on Orb"] = {
365462,
},
["Haine intérieure"] = {
365466,
},
["Semaine des cryptogrammes 9"] = {
365471,
},
["Étourdissement."] = {
365472,
372162,
375320,
377605,
378144,
},
["Caresse ombreuse"] = {
365473,
393760,
393763,
},
["Soleil assombri"] = {
365475,
},
["Lune assombrie"] = {
365476,
},
["[DNT] Inside Haven"] = {
365479,
},
["Raszageth contre Ébyssian"] = {
365480,
376452,
},
["[DND] Language - Interface 2"] = {
365481,
},
["Déclencher le visuel de réussite de la case"] = {
365482,
365486,
365487,
365488,
365489,
365490,
},
["Builder Almost Revives [DNT]"] = {
365484,
},
["Cage de transport"] = {
365485,
},
["NoSight [DNT]"] = {
365492,
365493,
},
["Alerted Automa: Searchlight Visual [DNT]"] = {
365494,
},
["Souvenir : dernier commandement de Neltharion"] = {
365496,
},
["Memory: Neltharion's Final Command (Abandon)"] = {
365497,
},
["Assertion de libre arbitre"] = {
365500,
},
["Libre arbitre terminé"] = {
365501,
},
["Le dernier commandement"] = {
365502,
},
["Invocation du traqueur de commandement de Neltharion"] = {
365503,
},
["Commandement de Neltharion observé"] = {
365505,
365506,
},
["[DNT] Ongoing Wave Event"] = {
365509,
},
["[DNT] Ping Controller - Wave 1 Complete"] = {
365510,
407166,
},
["[DNT] Wave 1 Complete"] = {
365511,
366167,
473488,
},
["[DNT] Wave 3 Complete"] = {
365513,
366168,
473510,
},
["Kill Credit: Wave End [DNT]"] = {
365515,
},
["[DNT] Ping Controller - Wave 2 Complete"] = {
365516,
407167,
},
["[DNT] Ping Controller - Wave 3 Complete"] = {
365517,
407168,
},
["[DNT] Ping Controller - Wave 4 Complete"] = {
365518,
407169,
},
["Protocoles d’assistance"] = {
365519,
},
["Osmosial"] = {
365522,
366358,
367092,
367259,
},
["Mucus gluant résonant"] = {
365523,
},
["Adaptial"] = {
365524,
366364,
367084,
367258,
},
["Concentrial"] = {
365527,
366359,
367094,
367257,
},
["Vélocial"] = {
365528,
366361,
367081,
367256,
},
["Summon Ch1 Ending [DNT]"] = {
365529,
},
["Invocation de groupe"] = {
365530,
365532,
365533,
365534,
365535,
365536,
365537,
},
["Cancel Ch1 Ending [DNT]"] = {
365531,
},
["Obscurial"] = {
365539,
366351,
367099,
367255,
},
["Potential"] = {
365540,
366360,
367098,
367254,
},
["Constitial"] = {
365541,
366363,
367085,
367263,
},
["Curacial"] = {
365542,
366356,
367095,
367266,
},
["Toxicial"] = {
365543,
366580,
367086,
367271,
},
["Déviatial"] = {
365544,
365968,
367091,
367265,
},
["Absorptial"] = {
365545,
366362,
367083,
367264,
},
["Réfractial"] = {
365546,
366056,
366584,
367089,
367268,
},
["Extractial"] = {
365547,
366354,
367097,
367267,
},
["Forcitial"] = {
365548,
366130,
366583,
367088,
367270,
},
["Robustial"] = {
365549,
366137,
366585,
367090,
367272,
},
["Infrangial"] = {
365550,
366357,
367093,
367173,
},
["Efficial"] = {
365551,
366582,
367087,
367269,
},
["RPT - préparatifs pour la 9.2"] = {
365555,
},
["Arrachage de racine terminé"] = {
365556,
},
["Pluie de Mortis"] = {
365557,
365558,
365561,
365562,
365565,
365698,
},
["Mangeur d’âmes du gladiateur cosmique"] = {
365559,
},
["Engager la conversation"] = {
365567,
},
["Rafale forcée"] = {
365568,
365569,
},
["Command - Context Text 1"] = {
365573,
},
["Neltharion's Command - Re-issue"] = {
365578,
365579,
},
["[DND] Pocopoc Customizer - JZB"] = {
365586,
},
["Une invitation gravée dans le marbre"] = {
365587,
365588,
},
["Apparition de noyaux - haut fait - Automa déchargé"] = {
365590,
},
["[DND] Test Customizer - Spawn Visual"] = {
365595,
},
["RTC : Fuir les confins Interdits"] = {
365601,
372132,
},
["Émanation curaciale"] = {
365602,
},
["Ajout d’un ping de vérification - mythique"] = {
365604,
365605,
365611,
365612,
365620,
365621,
},
["Effondrement de relique"] = {
365608,
365613,
365622,
365732,
365801,
},
["Afflux revitalisant"] = {
365616,
},
["[DND] Test Customizer - Despawn Fake Bot"] = {
365623,
},
["[DNT] Beam Visual"] = {
365625,
},
["Barrière cosmique"] = {
365626,
1246917,
1246918,
1246925,
1261287,
1261289,
},
["Zone de protection"] = {
365627,
365629,
},
["Debug Âme égarée"] = {
365630,
},
["Visite guidée !"] = {
365635,
},
["Acquisition d’hologramme automa"] = {
365642,
},
["Laser d’hologramme automa"] = {
365643,
369437,
},
["Putréfaction de raid par l’hologramme automa"] = {
365644,
},
["Calcination cosmique"] = {
365645,
},
["Matérialisation de schéma"] = {
365649,
365665,
365675,
365676,
365678,
365679,
365690,
365691,
365692,
},
["Absorption de haine"] = {
365651,
365657,
365661,
365666,
},
["Puissance activée !"] = {
365653,
365655,
},
["Régler le niveau de la clé mythique sur 31"] = {
365654,
},
["Régler le niveau de la clé mythique sur 32"] = {
365656,
},
["Régler le niveau de la clé mythique sur 33"] = {
365658,
},
["Régler le niveau de la clé mythique sur 34"] = {
365659,
},
["Régler le niveau de la clé mythique sur 35"] = {
365660,
},
["Ajouter l’affixe Infernal à la clé mythique"] = {
365664,
},
["Téléportation 01 vague 02"] = {
365668,
},
["Téléportation 02 vague 02"] = {
365669,
},
["Téléportation 03 vague 02"] = {
365670,
},
["Téléportation 01 vague 03"] = {
365671,
},
["Téléportation 02 vague 03"] = {
365672,
},
["Téléportation 03 vague 03"] = {
365673,
},
["Téléportation 04 vague 03"] = {
365674,
},
["Forge des îles aux Dragons"] = {
365677,
365699,
},
["Surveillant (cosmétique)"] = {
365684,
},
["Surveillants du cartel"] = {
365687,
365689,
365694,
365695,
365696,
365697,
},
["Ordres du surveillant"] = {
365700,
365701,
},
["Brèche lumineuse dominée"] = {
365702,
},
["Mise à jour des auras de zone et du changement de phase, protégé"] = {
365706,
},
["Appel des damnés"] = {
365709,
},
["Planeur d’exploration"] = {
365710,
},
["Rempart réfléchissant"] = {
365714,
365715,
365719,
366803,
},
["Corpse Use Test (DNT)"] = {
365716,
365718,
},
["[DND] Anim Kit Test"] = {
365724,
},
["[DNT] Carrying Mawmetal Shard E (Flag)"] = {
365726,
},
["FX Test Prop"] = {
365727,
},
["Glaive de guerre de la fournaise primordial"] = {
365729,
},
["Lame courte de la fournaise primordiale"] = {
365730,
},
["Sorcelame de la fournaise primordiale"] = {
365731,
},
["Bardiche de la fournaise primordiale"] = {
365734,
},
["Alliage en fusion primordial"] = {
365735,
},
["Fermer toutes les trappes"] = {
365736,
},
["[DNT] Enable Toss Shard B Extra Button"] = {
365738,
},
["[DNT] Enable Toss Shard E Extra Button"] = {
365742,
},
["Armure - gauche (cosmétique)"] = {
365746,
},
["Pocopoc pirate"] = {
365747,
366696,
},
["Veilwalking [DNT]"] = {
365748,
},
["Veil Gateway Open Credit [DNT]"] = {
365749,
},
["Teleport Visual [DNT]"] = {
365750,
},
["Échappement ancien"] = {
365751,
365752,
},
["[DNT] Enable Toss Shard A Extra Button"] = {
365754,
},
["[DNT] Enable Toss Shard C Extra Button"] = {
365756,
},
["[DNT] Enable Toss Shard D Extra Button"] = {
365758,
},
["Pocopoc aventurière"] = {
365759,
366697,
},
["Start [DNT]"] = {
365760,
407772,
445148,
},
["Artéfact étrange"] = {
365761,
1222222,
},
["[DNT] Shard E Successfully Tossed"] = {
365764,
},
["[DNT] Ping Bunny for Shard E"] = {
365765,
},
["Étrange harmonie"] = {
365768,
},
["[DNT] Ping Bunny for Shard D"] = {
365769,
},
["[DNT] Shard D Successfully Tossed"] = {
365770,
},
["Invocation d’assemblages"] = {
365771,
365776,
},
["[DNT] Ping Bunny for Shard B"] = {
365772,
},
["[DNT] Shard B Successfully Tossed"] = {
365773,
},
["[DNT] Ping Bunny for Shard C"] = {
365774,
},
["[DNT] Shard C Successfully Tossed"] = {
365775,
},
["[DNT] Ping Bunny for Shard A"] = {
365777,
},
["[DNT] Shard A Successfully Tossed"] = {
365778,
},
["[DNT] Carrying Mawmetal Shard F (Flag)"] = {
365780,
},
["[DNT] Ping Bunny for Shard F"] = {
365781,
},
["[DNT] Enable Toss Shard F Extra Button"] = {
365783,
},
["[DNT] Shard F Successfully Tossed"] = {
365784,
},
["[DNT] Carrying Mawmetal Shard G (Flag)"] = {
365785,
},
["[DNT] Ping Bunny for Shard G"] = {
365786,
},
["[DNT] Enable Toss Shard G Extra Button"] = {
365788,
},
["[DNT] Shard G Successfully Tossed"] = {
365789,
},
["[DNT] Carrying Mawmetal Shard H (Flag)"] = {
365790,
},
["[DNT] Ping Bunny for Shard H"] = {
365791,
},
["[DNT] Enable Toss Shard H Extra Button"] = {
365793,
},
["[DNT] Shard H Successfully Tossed"] = {
365794,
},
["Cage des Éclairés"] = {
365804,
365808,
365812,
365836,
365843,
365845,
},
["Brisespoir renforcé"] = {
365805,
365806,
},
["Summon Attacker (DNT)"] = {
365807,
365856,
365899,
365913,
},
["Déguisement humain ravissant"] = {
365809,
},
["Garde éclairé"] = {
365814,
365815,
365817,
365818,
},
["Fragment d’espoir"] = {
365816,
365827,
365828,
365829,
365990,
366480,
},
["Checking Spawns (DNT)"] = {
365819,
365822,
},
["Gourdin cruel"] = {
365825,
},
["Procédure destructrice"] = {
365830,
365831,
},
["[DND] Enhancement: Deflection"] = {
365832,
},
["Doute incapacitant"] = {
365833,
},
["Peur de l’inconnu"] = {
365834,
},
["[DNT] Maw Channel Directed"] = {
365837,
},
["Apprentissage terminé"] = {
365842,
366043,
366113,
},
["[DNT] Kill Credit - Screechflight Nest Interact"] = {
365844,
},
["Explosion d’artéfact"] = {
365847,
},
["Reconquête"] = {
365850,
415364,
415388,
430485,
},
["Fabrication d’armes"] = {
365851,
365855,
365858,
},
["Protocole de pollinisation"] = {
365859,
365860,
},
["Armes explosives"] = {
365866,
365919,
},
["Dolphin Swimming [DNT]"] = {
365868,
396299,
},
["Dolphin Jump [DNT]"] = {
365869,
396300,
},
["[DNT] Debug Do Not Trigger P2"] = {
365874,
},
["[DNT] Debug Do Not Trigger P3"] = {
365875,
},
["Veil Gateway Open to Mechagon Credit [DNT]"] = {
365878,
},
["Créations rejetées"] = {
365880,
365883,
},
["Domptage primordial : Orixal"] = {
365881,
},
["Déclenchement sur soi et invocation 1"] = {
365884,
},
["Générique - Caméra secouée par séisme (modéré) - 4 s - Visible du seul lanceur"] = {
365885,
},
["Expulsion photonique"] = {
365886,
365887,
},
["Expulsion de l’Antre"] = {
365888,
365889,
},
["Barrière photonique"] = {
365891,
},
["Invocation d’Automa combattant"] = {
365892,
},
["Rafale ténébreuse"] = {
365895,
},
["Dissolution de manifestation"] = {
365898,
},
["Summon the Valkyr (DNT)"] = {
365900,
},
["Espoir brisé"] = {
365904,
},
["Décharge antrelige"] = {
365918,
},
["Modelage de la réalité"] = {
365921,
365924,
365929,
365930,
365957,
},
["[DNT] Flight Orb Visual"] = {
365922,
},
["[DNT] Cancel Carrying Aura"] = {
365927,
365940,
365947,
},
["[DNT] Cancel All Auras"] = {
365931,
365951,
},
["Maîtrise aérienne"] = {
365933,
},
["Pouvoir usurpé"] = {
365934,
},
["FX Test Instant"] = {
365936,
},
["Braises de rubis"] = {
365937,
},
["Domptage primordial : Hadéon le Brise-Pierres"] = {
365941,
},
["Effondrement de la réalité"] = {
365942,
365948,
365949,
365952,
365953,
365954,
},
["Domptage primordial : Garudéon"] = {
365956,
},
["Rope Coil in Hand [DNT]"] = {
365959,
},
["Explosion éphémère"] = {
365975,
365976,
366639,
367100,
367119,
368675,
},
["Essai du prototype"] = {
365977,
},
["Despawn Clone [DNT]"] = {
365979,
367382,
},
["Téléportation d’Automa géant"] = {
365980,
},
["Augmentation"] = {
365981,
413420,
},
["Téléportation au centre Cosmique"] = {
365982,
},
["[DNT] Teleport Trigger"] = {
365983,
},
["All Ch 6 Symbols Found [DNT]"] = {
365988,
},
["aura debug"] = {
366000,
},
["Teleport to Camber Alcove (DNT)"] = {
366002,
},
["Teleport to Repertory Alcove (DNT)"] = {
366003,
},
["Teleport to Rondure Alcove (DNT)"] = {
366004,
},
["Teleport to Dormant Alcove (DNT)"] = {
366005,
},
["Teleport to Fulgor Alcove (DNT)"] = {
366006,
},
["Teleport to Inner Chamber - Treasure Access (DNT)"] = {
366007,
},
["Pluie d’éphémères"] = {
366009,
366010,
366011,
366013,
},
["Ultime granule"] = {
366012,
},
["Goutte éphémère"] = {
366015,
},
["Moteur éphémère"] = {
366016,
366366,
},
["Tyrannie"] = {
366017,
366018,
366019,
366022,
366030,
366132,
376888,
1224822,
1224825,
},
["Marque de tyrannie"] = {
366020,
},
["Ultime barrière"] = {
366021,
368936,
},
["Codé"] = {
366028,
366029,
366032,
366037,
366038,
366039,
366040,
366065,
366124,
366126,
366128,
366576,
},
["Assaut mordant"] = {
366031,
},
["[DNT] Vo Door Kill Credit"] = {
366033,
},
["Grabbing Jeb [DNT]"] = {
366034,
366036,
},
["Équipement de Jeb"] = {
366041,
},
["[DNT] Senses Sync Maintain"] = {
366055,
},
["Sauveur du sépulcre"] = {
366057,
366059,
366061,
366071,
366072,
366088,
},
["Résidu instable"] = {
366058,
366070,
366090,
},
["Cryptogramme de Vy codé"] = {
366060,
},
["Reconstruction complète"] = {
366062,
368917,
},
["Cryptogramme de Wo codé"] = {
366063,
},
["Cryptogramme d’Urh codé"] = {
366064,
},
["Vents hypersoniques"] = {
366066,
366067,
},
["[DNT] Kill Credit - Bluefeather Hatchling Plucked"] = {
366068,
},
["Poussière de dissimulation"] = {
366074,
366076,
},
["Enserrement en piqué"] = {
366077,
367323,
},
["[DNT] Crowd Scene in Oribos"] = {
366079,
},
["Purify (Channel)"] = {
366080,
},
["Enserré"] = {
366082,
},
["Conversation scénique 010 JdR"] = {
366083,
},
["Pocopoc espiègle"] = {
366084,
366700,
},
["Défaillance robustiale"] = {
366085,
},
["Vue éternelle"] = {
366089,
},
["Manastorm's Ego Credit [DNT]"] = {
366098,
},
["Manastorm's Reaction - Lay it on Thick [DNT]"] = {
366099,
},
["Manastorm's Reaction - Vague [DNT]"] = {
366100,
},
["Manastorm's Reaction - Too Awesome Not to be Me [DNT]"] = {
366101,
},
["Poings terreux"] = {
366116,
366117,
366118,
366119,
366120,
},
["Matrice étincelante"] = {
366121,
},
["Décodé"] = {
366122,
368070,
},
["Fragment de Vy"] = {
366123,
},
["Fragment de Wo"] = {
366125,
},
["Fragment d’Urh"] = {
366127,
},
["Défaillance forcitiale"] = {
366129,
},
["Lueur de croissance"] = {
366135,
},
["Sombre sceau"] = {
366139,
},
["Cancel Spells (DNT)"] = {
366140,
},
["Activer le cryptogramme"] = {
366141,
},
["Contrôleur de déclencheur de zone"] = {
366145,
366146,
366147,
},
["Grappin des naissances"] = {
366149,
},
["[DND] Create Cypher Anima Cell Maintain Summon Crystalized"] = {
366154,
},
["Réversion"] = {
366155,
367364,
},
["Pocopoc paisible"] = {
366157,
366695,
},
["Portail des dévoreurs"] = {
366158,
},
["Mesures de sécurité mémorisées"] = {
366159,
366229,
},
["Émanation toxiciale"] = {
366184,
},
["Entaille éruptive"] = {
366187,
},
["Hâte améliorée"] = {
366192,
},
["Frappes de lumière opaque"] = {
366193,
366194,
},
["Héraut du cosmos"] = {
366195,
366311,
},
["Embuscade tachyonique"] = {
366196,
366197,
366198,
366200,
},
["Pillage de reliques"] = {
366201,
},
["Bombardement cosmique"] = {
366203,
366206,
},
["[DNT] Hand Over Flowers"] = {
366205,
1216091,
},
["Translocator - Spell Visual [DNT]"] = {
366207,
368262,
},
["Étoile filante"] = {
366211,
366213,
407003,
420236,
420237,
423017,
424580,
1246948,
1295133,
},
["Changement de couleur"] = {
366212,
376203,
},
["Réplique de piétinement"] = {
366216,
},
["Amas de gravitons"] = {
366217,
366231,
366274,
},
["[DNT] Duplicate Squish"] = {
366218,
},
["[DNT] Crowd Scene in Crucible"] = {
366219,
},
["Invocation de sayaad"] = {
366222,
474381,
},
["[DNT] Visual"] = {
366225,
366226,
369081,
369084,
420029,
420976,
425044,
437364,
442558,
463339,
463706,
463824,
463826,
463827,
463850,
465861,
1214241,
1233679,
1250945,
1269325,
1269333,
1301379,
1307625,
},
["Frappe vorace"] = {
366227,
366228,
},
["[DNT] Ping Pocopoc"] = {
366230,
},
["Purify (Cast)"] = {
366235,
366386,
},
["[DNT] Kill Credit: Chromatic Rosid"] = {
366237,
},
["Vanished (DNT)"] = {
366238,
},
["Travail du cuir des îles aux Dragons"] = {
366239,
366249,
},
["Joaillerie des îles aux Dragons"] = {
366240,
366250,
},
["Calligraphie des îles aux Dragons"] = {
366241,
366251,
},
["Herboristerie des îles aux Dragons"] = {
366242,
},
["Pêche des îles aux Dragons"] = {
366243,
366253,
},
["Ingénierie des îles aux Dragons"] = {
366244,
366254,
},
["Enchantement des îles aux Dragons"] = {
366245,
366255,
},
["Cuisine des îles aux Dragons"] = {
366246,
366256,
},
["Alchimie des îles aux Dragons"] = {
366248,
366261,
},
["Couture des îles aux Dragons"] = {
366258,
366262,
},
["Dépeçage des îles aux Dragons"] = {
366263,
},
["Minage des îles aux Dragons"] = {
366264,
},
["Channel: Earth from Target (Orb) [DNT]"] = {
366266,
},
["Rune de contrainte"] = {
366268,
366284,
366285,
},
["Corps de bronze et or de Pocopoc"] = {
366270,
},
["Spoken to Visage (DNT)"] = {
366271,
},
["Au travail, et qu’ça saute !"] = {
366272,
},
["Channel: Earth to Target (Orb) [DNT]"] = {
366273,
},
["Channel: Lava from Target (Orb) [DNT]"] = {
366276,
},
["Protocole de sécurité"] = {
366277,
366278,
},
["Corps de béryllium et argent de Pocopoc"] = {
366280,
},
["Corps de cobalt et cuivre de Pocopoc"] = {
366281,
},
["Corps de rubis et platine de Pocopoc"] = {
366282,
},
["Composants d’or et rubis de Pocopoc"] = {
366283,
},
["Suppression en chaîne"] = {
366287,
},
["Heurt puissant"] = {
366288,
366289,
},
["Appareil photo d’inventoriste"] = {
366290,
372817,
372822,
385025,
385635,
386070,
386504,
400043,
403115,
404936,
406237,
406238,
420670,
420716,
420896,
444009,
448448,
1221728,
1221734,
1248154,
},
["Composants d’argent et béryllium de Pocopoc"] = {
366291,
},
["Composants de cuivre et cobalt de Pocopoc"] = {
366292,
},
["Protège-bras losanges de Pocopoc"] = {
366293,
},
["Inventorier"] = {
366294,
372815,
406246,
407888,
1221738,
},
["Démantèlement immédiat"] = {
366297,
},
["Décorations faciales de Pocopoc"] = {
366298,
},
["Noyau protégé de Pocopoc"] = {
366299,
},
["Noyau amélioré de Pocopoc"] = {
366300,
},
["Composants de platine et émeraude de Pocopoc"] = {
366301,
},
["Bonus Aura (Accepts Override Points)"] = {
366306,
},
["Entrave d’essence"] = {
366307,
366310,
},
["Jonglerie"] = {
366308,
366313,
465264,
},
["Blocker Aura [DNT]"] = {
366317,
394127,
396899,
398016,
399951,
407414,
428533,
450684,
450686,
450687,
450688,
450689,
450690,
463955,
1224357,
1224376,
1248111,
1308837,
1311116,
},
["Pacte renforcé - succube"] = {
366323,
},
["Jongler avec le noyau"] = {
366324,
},
["Pacte renforcé - incube"] = {
366325,
},
["Sayaad aléatoire"] = {
366330,
},
["Invocation d’un portail des dévoreurs"] = {
366331,
},
["Visuals (DNT)"] = {
366332,
},
["[DNT] Consume Enhancement"] = {
366333,
},
["Lancer jonglé"] = {
366338,
366679,
366683,
},
["Highlight Aura [DNT]"] = {
366340,
398017,
407894,
1279196,
},
["Portal Proximity - Close [DNT]"] = {
366341,
},
["Noyau brisé"] = {
366342,
},
["Summon: Raft [DNT]"] = {
366343,
385027,
385643,
386079,
386500,
387195,
387340,
387346,
387354,
404931,
420663,
420893,
432362,
432365,
447166,
448401,
449615,
449616,
465499,
465502,
1249944,
1265429,
1289996,
},
["Portal Proximity - Medium [DNT]"] = {
366344,
},
["Portal Proximity - Far [DNT]"] = {
366345,
},
["Cancel Bonus Aura [DNT]"] = {
366346,
},
["Buff: Pull Lava Orb From Target (+Damage) (10s) [DNT]"] = {
366347,
},
["Portal Located - Cancel Auras [DNT]"] = {
366348,
},
["Spoken to Ve'nari (DNT)"] = {
366350,
},
["Synthèse de protoforme (monture)"] = {
366367,
},
["Synthèse de protoforme (mascotte de combat)"] = {
366368,
},
["[DNT] Energy Gain"] = {
366370,
387752,
390842,
422982,
440604,
445998,
1217172,
1224576,
1224577,
1225231,
1225235,
1235415,
1235416,
1236167,
1236168,
1243830,
1243831,
1247528,
1247529,
1289859,
1289860,
1289864,
1289869,
1311536,
1315205,
},
["Channel: Carry Barrel [DNT]"] = {
366371,
},
["Broyeur de mondes"] = {
366372,
366374,
366377,
},
["Mysterious Aura (DNT)"] = {
366373,
},
["Channel: Carry Bone Wrap [DNT]"] = {
366375,
},
["Channel: Carry Bag(01/02) [DNT]"] = {
366376,
},
["Suaire stellaire"] = {
366379,
},
["Channel: Carry Cooking Pot [DNT]"] = {
366380,
},
["Channel: Carry Incense [DNT]"] = {
366382,
},
["Can Have Glow and Behold Tracker Aura [DNT]"] = {
366383,
},
["Créer un collier barbelé d’incube"] = {
366384,
},
["Channel: Carry Bone Bin [DNT]"] = {
366385,
},
["[DNT] Kill Credit: Sphere"] = {
366388,
},
["Explosion cosmique"] = {
366389,
},
["Déflagration cosmique"] = {
366390,
1246207,
},
["Déflagration ciblée"] = {
366391,
366392,
},
["Ablation douloureuse"] = {
366393,
366394,
},
["[DNT] Broke Rock 1"] = {
366395,
},
["[DNT] Broke Rock 2"] = {
366396,
},
["Créer un collier barbelé de succube"] = {
366398,
},
["Mémoire défaillante"] = {
366400,
},
["Sang d’Azeroth"] = {
366401,
366404,
},
["Déferlement d’azérite"] = {
366405,
366408,
366410,
},
["Rayon de fusion"] = {
366409,
366415,
},
["Énergie cosmique"] = {
366411,
451704,
},
["Crachat paralysant"] = {
366412,
366413,
366425,
},
["Esper locrien"] = {
366416,
366417,
366426,
366427,
},
["Aiguillonneuse venimeuse"] = {
366419,
},
["Invocation d’un assemblage cerf runique"] = {
366420,
366421,
368484,
368485,
},
["Redistribution d’énergie"] = {
366422,
366424,
366431,
366432,
366433,
368854,
368855,
368856,
368857,
},
["Nova de désintégration"] = {
366423,
},
["[DNT] Jiro Repair Tool"] = {
366429,
},
["Tour de la Genèse"] = {
366436,
369786,
},
["Saisi d’effroi"] = {
366437,
366521,
},
["Effusion éphémère"] = {
366438,
366466,
366467,
366469,
366470,
366471,
366472,
},
["[DND] Enhancement: Avoidance"] = {
366440,
},
["Effroi saisissant"] = {
366441,
366476,
},
["[DND] Enhancement: Robustness"] = {
366442,
},
["[DND] Enhancement: Rigidity"] = {
366443,
},
["[DND] Enhancement: Critical Strike"] = {
366444,
},
["[DND] Enhancement: Toxicity"] = {
366445,
},
["[DND] Enhancement: Fault-Tolerance"] = {
366446,
},
["Threat"] = {
366447,
},
["[DND] Enhancement: Absorption"] = {
366450,
},
["[DND] Enhancement: Efficiency"] = {
366451,
},
["[DND] Enhancement: Extraction"] = {
366452,
},
["[DND] Enhancement: Haste"] = {
366453,
},
["[DND] Enhancement: Leech"] = {
366454,
},
["[DND] Enhancement: Maintainability"] = {
366455,
},
["[DND] Enhancement: Mastery"] = {
366456,
},
["[DND] Enhancement: Power"] = {
366457,
},
["[DND] Enhancement: Reflection"] = {
366458,
},
["[DND] Enhancement: Reliability"] = {
366459,
},
["[DND] Enhancement: Speed"] = {
366461,
},
["[DND] Enhancement: Stamina"] = {
366462,
},
["[DND] Enhancement: Versatility"] = {
366463,
},
["Centaure maruuk"] = {
366465,
},
["Déclencher Armageddon d’Azeroth"] = {
366468,
},
["Annulation d’invocation d’un assemblage cerf runique magique"] = {
366473,
},
["Éjection immédiate !"] = {
366479,
},
["[DNT] Give Repair Tool, Get Hammer"] = {
366488,
},
["Œil averti"] = {
366489,
},
["[DNT] Cancel Rock Auras"] = {
366494,
},
["Scarabée écrasé !"] = {
366495,
366496,
},
["Uther"] = {
366497,
},
["Révélation fracassante"] = {
366518,
366565,
},
["[DND] Create Cypher Anima Cell - Crystalized"] = {
366543,
},
["[DNT] Inside Guardian Area"] = {
366544,
},
["Boucliers"] = {
366548,
},
["Lumière céleste"] = {
366552,
},
["Accélération initiale"] = {
366557,
},
["Retraite grouillante"] = {
366559,
367410,
},
["Rayon de globe d’eau"] = {
366561,
},
["Ajouter l’affixe Ombre à la clé mythique"] = {
366563,
},
["Nova antique"] = {
366564,
366610,
366655,
366858,
366859,
},
["Apprentissage de nœud terrestre 02"] = {
366577,
},
["Highmountain History credit [DNT]"] = {
366589,
},
["Dormant Chamber Treasure 01 [DNT]"] = {
366592,
},
["Dormant Chamber Treasure 02 [DNT]"] = {
366594,
},
["Dormant Chamber Treasure 03 [DNT]"] = {
366595,
},
["Dormant Chamber Treasure 04 [DNT]"] = {
366596,
},
["Dormant Chamber Treasure 05 [DNT]"] = {
366597,
},
["Dormant Chamber Treasure 06 [DNT]"] = {
366598,
},
["Dormant Chamber Treasure 07 [DNT]"] = {
366599,
},
["Plasma radieux"] = {
366606,
368075,
},
["Téléportation : foyer Immortel"] = {
366611,
},
["Extraction d’éphémères"] = {
366612,
366615,
366616,
366618,
},
["Téléportation du ver 1"] = {
366613,
},
["Téléportation du ver 2"] = {
366622,
},
["[DNT] Reset Fight Heartbeat"] = {
366623,
366624,
},
["Ensemble : exosquelette du gangrautomate"] = {
366626,
},
["RTC: Dracthyr Intro - Alliance"] = {
366638,
},
["Salle du ver terminée"] = {
366640,
366641,
},
["[DNT] Set Achievement State"] = {
366642,
},
["[DNT] Cancel Summon Poco"] = {
366644,
},
["Serpent-nuage magenta"] = {
366647,
},
["JdR Bulle de dialogue de Vereesa"] = {
366648,
},
["JdR Coursevent entendues"] = {
366650,
},
["Particule astrale"] = {
366651,
},
["Téléportation du ver principal"] = {
366654,
},
["Assistant préfabriqué"] = {
366656,
368207,
368208,
368210,
},
["Progenitor Rune 3 Widget Icon Spell - Undiscovered (DNT)"] = {
366658,
},
["Icône de sort accessoire Rune de Progéniteur 1 - inconnu (ADC)"] = {
366659,
},
["Icône de sort accessoire Rune de Progéniteur 8 - inconnu (ADC)"] = {
366660,
},
["Progenitor Rune 10 Widget Icon Spell - Undiscovered (DNT)"] = {
366661,
},
["Icône de sort accessoire Rune de Progéniteur 4 - inconnu (ADC)"] = {
366662,
},
["Progenitor Rune 9 Widget Icon Spell - Undiscovered (DNT)"] = {
366663,
},
["Progenitor Rune 12 Widget Icon Spell - Undiscovered (DNT)"] = {
366664,
},
["Éruption impie"] = {
366665,
},
["Accéder aux réserves auriques"] = {
366667,
},
["Récupérer le réservoir d’anima portatif"] = {
366668,
},
["Générer une pièce encodée"] = {
366669,
},
["Rétablir les potentialités génésiaques"] = {
366670,
},
["Mélanger les composants utilitaires"] = {
366671,
},
["Équipement de combat ancillaire de synthèse"] = {
366672,
},
["Impact d’orbe erratique"] = {
366673,
},
["Annulation des anneaux"] = {
366675,
},
["Attribution de schéma"] = {
366676,
},
["Fendeur de mondes"] = {
366677,
366678,
366776,
},
["Penguin Soul"] = {
366680,
},
["Poussière de ver"] = {
366686,
},
["[DNT] Ping Pocopoc Treasure"] = {
366688,
},
["Play Movie [DNT]"] = {
366690,
},
["Fléau gravitationnel"] = {
366701,
},
["Aurélidé de Pocopoc"] = {
366702,
},
["Radiation d’azérite"] = {
366703,
},
["Cosmétique - état mort - visuel conditionné"] = {
366705,
},
["Area Searched - Sound Only"] = {
366707,
},
["Trait infect"] = {
366710,
428889,
},
["Pocopoc intrépide"] = {
366711,
366718,
},
["Ensemble : habits des honorables Valarjar"] = {
366715,
},
["Effondrement spatial"] = {
366716,
},
["[DNT] Search"] = {
366717,
},
["Un passage corrompu dans les limbes du temps : supprime l’aura et lance la quête"] = {
366721,
},
["[DNT] Chest Mount Jelly"] = {
366722,
},
["Carnage excavateur"] = {
366724,
366726,
366727,
366733,
},
["[DNT] Ping Chest"] = {
366728,
},
["Éjection en arc de cercle"] = {
366729,
366730,
366731,
},
["[DNT] Architect's Barrier"] = {
366732,
},
["Pepepec"] = {
366734,
366735,
},
["Vol en Zereth Mortis"] = {
366736,
},
["Libérer Azurathel"] = {
366737,
},
["[DNT] Dimensional Falls Cave"] = {
366740,
},
["Intérêt général - Horde"] = {
366741,
},
["Intérêt général - Alliance"] = {
366742,
},
["Mécanisme luisant"] = {
366743,
},
["Portail vers Tourment"] = {
366748,
},
["[DNT] Jiro Channel Visual"] = {
366751,
},
["Continuum de pièges de stase"] = {
366752,
},
["Arsenal : armes sombrefer"] = {
366756,
},
["Secrets arrachés"] = {
366757,
366884,
},
["Assaut hyperluminique"] = {
366758,
366759,
},
["[DNT] Pet Creature"] = {
366762,
},
["Âme en cours de reconstitution"] = {
366767,
366768,
},
["[DNT]Cancel Pet Creature"] = {
366770,
},
["Départ d’Azurathel"] = {
366771,
},
["Amalgamation d’âmes"] = {
366773,
},
["Azérite consommée"] = {
366777,
366778,
369794,
},
["Azérite viciée"] = {
366781,
366782,
},
["Système hydraulique - haut vers milieu (destruction)"] = {
366785,
},
["Arsenal : lames d’Élune"] = {
366786,
},
["Ensemble : tenue de l’arcanum corrompu"] = {
366787,
},
["Ensemble : ornements de minuit de vagabondage"] = {
366788,
},
["Clampant craquelé"] = {
366789,
},
["Piailleur"] = {
366790,
},
["Tremblote senior"] = {
366791,
},
["Tonneau des cieux"] = {
366792,
366793,
366794,
},
["[DNT] RP Chat Bubble on Taelia"] = {
366795,
},
["[DNT] Taelia/Bolvar RP Heard"] = {
366796,
},
["Rayon de renforcement"] = {
366797,
366798,
366804,
366964,
},
["Cypher Console Interact [DNT]"] = {
366811,
},
["Accélération avant"] = {
366820,
},
["Noyau radioactif"] = {
366822,
366943,
},
["Évocation schématique"] = {
366828,
366829,
366830,
366832,
366922,
},
["P’tit Maka’jin"] = {
366833,
},
["Clé arcanique"] = {
366834,
},
["Verrou de téléporteur"] = {
366835,
366836,
366837,
366838,
},
["Téléportation ascensionnelle"] = {
366840,
367288,
},
["Pippin"] = {
366841,
},
["Drazka’zet la Courroucée"] = {
366842,
},
["Dompter un cervidé"] = {
366843,
366844,
},
["Source corruptrice"] = {
366845,
},
["Mot de domination : Douleur"] = {
366849,
},
["Domination Word: Pain Lockout"] = {
366850,
},
["Throw Fruit: Target Selector [DNT]"] = {
366852,
},
["Espiègle"] = {
366853,
396070,
},
["[DNT] Screechflight Totem Channeling"] = {
366854,
367225,
},
["Bee Soul"] = {
366857,
},
["Sphère de cogitation éclairée"] = {
366861,
},
["[DNT] Start Wave 1 Ping"] = {
366862,
},
["[DNT] Wave Event Reset Ping"] = {
366863,
},
["Ping Merl"] = {
366864,
},
["[DNT] Start Wave 2 Ping"] = {
366865,
},
["Destruction d’Automa"] = {
366868,
366968,
},
["[DNT] Start Wave 3 Ping"] = {
366870,
},
["[DNT] Start Wave 4 Ping"] = {
366871,
},
["Fin misérable"] = {
366872,
},
["[DNT] Start Wave 5 Ping"] = {
366873,
},
["Réinitialisation de phase"] = {
366874,
369827,
},
["[DNT] Orb Charging"] = {
366875,
},
["Lame de flétrissure"] = {
366876,
366890,
},
["Pocopoc régalienne charmante"] = {
366877,
366883,
},
["Déclencheur de zone de l’imprimante 3D"] = {
366878,
},
["[DNT] Orb Charged Explosion"] = {
366879,
},
["Imprimante 3D corrompue"] = {
366880,
},
["Encens d’infinité"] = {
366882,
},
["[DNT] Ping Wave Controller- Wave 1 Complete"] = {
366885,
},
["[DNT] Ping Wave Controller- Wave Complete 2"] = {
366887,
},
["[DNT] Ping Wave Controller- Wave 3 Complete"] = {
366888,
},
["[DNT] Ping Wave Controller- Wave 4 Complete"] = {
366889,
},
["Renommer l’incube"] = {
366891,
},
["Apparition de grunt"] = {
366892,
},
["Exit [DNT]"] = {
366906,
448424,
},
["Barre d’énergie du prototype de l’absolution"] = {
366911,
},
["Pick Up Orb [DNT]"] = {
366912,
},
["Disparition d’auxiliaire"] = {
366913,
},
["Synergie"] = {
366919,
366920,
366921,
},
["Feindre la mort permanent (Endormi)"] = {
366923,
},
["Balise dorée"] = {
366924,
},
["JdR Anduin et Grisetête entendus"] = {
366925,
},
["Balise éthérée"] = {
366927,
},
["JdR Bulle de dialogue de Grisetête"] = {
366928,
},
["De très nombreux coins de pêche"] = {
366929,
},
["Apogée du couvoir"] = {
366930,
},
["JdR Lor’themar et Grisetête entendus"] = {
366932,
},
["JdR Bulle de dialogue de Lor’themar"] = {
366934,
},
["Opérations en Zereth Mortis"] = {
366935,
},
["Gadget de Xy’rath"] = {
366937,
},
["Toile utilitaire de Xy’rath"] = {
366939,
366942,
366944,
},
["Pierre de foyer des Éclairés"] = {
366945,
},
["Main tendue"] = {
366948,
472213,
},
["JdR Lor’themar et Baine entendus"] = {
366952,
},
["JdR Bulle de dialogue de Baine"] = {
366954,
},
["Disloqueur de mondes"] = {
366955,
367050,
367051,
367053,
367054,
},
["Débloquer la compréhension altonienne"] = {
366957,
},
["JdR Pélagos et Kléia entendu"] = {
366958,
},
["JdR Bulle de dialogue de Pélagos"] = {
366959,
},
["Test Reveal Taxi Nodes"] = {
366960,
},
["JdR Bulle de dialogue de Tal-Inara"] = {
366961,
},
["Ash’adar, messager de l’aube"] = {
366962,
},
["Locus secundus révélé"] = {
366963,
},
["Apparition d’Automa"] = {
366965,
},
["Bombe fumigène de Xy’rath"] = {
366972,
},
["Builder Charge 2 [DNT]"] = {
366974,
},
["Gravid Repose Locus Used - Player [DNT]"] = {
366977,
},
["Quasar instable"] = {
366978,
366980,
366992,
367010,
370815,
},
["Quest UI Helper [DNT]"] = {
366981,
},
["Is Above Ground Level [DNT]"] = {
366982,
},
["[DNT] Wave Event Reset Controller Ping"] = {
366984,
},
["Téléportation vers Zereth Mortis"] = {
366985,
366986,
366987,
366988,
366989,
366990,
366991,
},
["Is in Inner Chamber [DNT]"] = {
366993,
},
["[DNT] Pet Safety Trigger"] = {
366998,
367012,
367023,
},
["Crédit - éjection"] = {
367005,
},
["JdR Darion et Bolvar entendus"] = {
367008,
},
["JdR Bulle de dialogue de Bolvar"] = {
367011,
370859,
},
["Matrice de transposition de négociant"] = {
367013,
},
["[DNT] Clones Up"] = {
367018,
},
["[DNT] Cancel Clones Up"] = {
367019,
},
["Cache piégée de Xy’rath"] = {
367021,
},
["[DNT] Pet Exclusion Aura"] = {
367022,
},
["Antreliges tirant sur les Automas (cosmétique)"] = {
367024,
367025,
},
["Trésor ouvert de Xy’rath"] = {
367026,
},
["Teleporter Tile Visual [DNT]"] = {
367028,
367033,
367034,
367035,
},
["Jolie couronne de fleurs"] = {
367029,
},
["Tenue de rechange de Xy’rath"] = {
367036,
453927,
},
["Laser de téléportation de l’Antre"] = {
367038,
367039,
367040,
367044,
367045,
367046,
},
["Laser de téléportation d’Automa"] = {
367041,
367042,
367043,
367047,
367048,
367049,
},
["Spécialité au chocolat"] = {
367052,
367057,
},
["Enlightened Pondering"] = {
367056,
},
["Traversée de la barrière arcanique"] = {
367072,
},
["[DNT] Around Genesis Fields"] = {
367074,
},
["Piège primitif"] = {
367076,
367077,
},
["Barrière de phase"] = {
367078,
},
["Secousses sismiques"] = {
367079,
367080,
367082,
367949,
368744,
368907,
368985,
368987,
369247,
369248,
},
["Change Grip Aura Stacks (Current Target) [DNT]"] = {
367101,
},
["Change Grip Aura Stacks (Self) [DNT]"] = {
367102,
388158,
389428,
},
["[DNT] Senses Sync Area Limit"] = {
367103,
},
["[DNT]  Ping Firim Clone"] = {
367107,
},
["[DNT] Ping Firim RTC Done"] = {
367112,
},
["[DNT] Ping Poco RTC Done"] = {
367113,
},
["[DNT] Destroy All Eggs!"] = {
367116,
},
["[DNT] Carrying Eggs"] = {
367118,
},
["Rune de Vantus : Skolex, l’Insatiable vorace"] = {
367120,
367121,
},
["Rune de Vantus : Dausegne, l’Oracle déchu"] = {
367125,
367126,
},
["Rune de Vantus : panthéon des prototypes"] = {
367127,
367128,
},
["Rune de Vantus : Lihuvim, architecte principal"] = {
367129,
367130,
},
["Rune de Vantus : Halondrus le Récupérateur"] = {
367131,
367132,
},
["Rune de Vantus : Anduin Wrynn"] = {
367133,
367134,
},
["Rune de Vantus : seigneurs de l’effroi"] = {
367135,
367136,
},
["[DNT] Pollinate"] = {
367137,
},
["[DNT] Scale Up"] = {
367138,
},
["Rune de Vantus : Rygelon"] = {
367139,
367140,
},
["Hazard Blocker Check [DNT]"] = {
367141,
387557,
388157,
389427,
391540,
397497,
},
["Rune de Vantus : Zovaal, le Geôlier"] = {
367142,
367143,
},
["[DNT] Pollinate Complete!"] = {
367145,
},
["Éboulement de débris aléatoire"] = {
367146,
},
["[DNT] Summon Treasure"] = {
367149,
367396,
367452,
1284711,
},
["Création de terre éveillée"] = {
367152,
},
["[DNT] Full Scale"] = {
367153,
},
["Vent tutélaire : lézard-tonnerre"] = {
367154,
},
["Perception !"] = {
367155,
},
["Plein de ressources !"] = {
367158,
},
["[DNT] Pollen Visual"] = {
367160,
},
["Création de feu éveillé"] = {
367161,
},
["Utilisation de l’appareil"] = {
367162,
},
["Création d’ordre éveillé"] = {
367163,
},
["Téléportation PNJ transposeur antique (cosmétique)"] = {
367164,
},
["Création d’air éveillé"] = {
367165,
},
["Création de givre éveillé"] = {
367166,
},
["Création de putréfaction éveillée"] = {
367167,
},
["RTC : Dragons !"] = {
367168,
},
["Serviteur naissant vaincu"] = {
367169,
},
["Conversation scénique 0025 JdR"] = {
367174,
369309,
369310,
},
["Construction Site Duration [DNT]"] = {
367182,
},
["Conversation scénique 0031 JdR"] = {
367183,
},
["Conversation scénique 0032 JdR"] = {
367184,
369057,
},
["Jouer la scène 031 ou 032"] = {
367185,
},
["[DNT] Passed Through"] = {
367188,
},
["Robot d’atelier utile"] = {
367189,
},
["JZB Test Mount"] = {
367190,
},
["Sabre fétiche de Xy’rath"] = {
367191,
},
["Rempart des Progéniteurs"] = {
367193,
367194,
},
["Déclencheur de zone de trappe"] = {
367195,
},
["Visual: Taunt [DNT]"] = {
367196,
},
["Aura de trappe"] = {
367197,
},
["Relique des Progéniteurs instable"] = {
367199,
},
["Cercle musical de Jiros"] = {
367202,
367203,
367204,
367205,
367207,
367208,
367209,
367210,
},
["Frappes corruptrices"] = {
367211,
367212,
},
["Ping - Mi"] = {
367213,
367219,
},
["Ping - Fa"] = {
367216,
},
["Ping - Sol"] = {
367218,
},
["Éphémères instables"] = {
367220,
367221,
},
["Porteur de lumière"] = {
367223,
},
["Floraison spirituelle"] = {
367226,
367230,
367231,
382731,
409894,
1244312,
},
["Tourment retentissant"] = {
367227,
367228,
},
["Rayonnement purificateur"] = {
367229,
},
["Ping - amélioration"] = {
367232,
},
["Add Aura Stacks - Progenitor Power + 90 (DNT)"] = {
367233,
},
["Channel: Look Through Right Eye [DNT]"] = {
367234,
},
["Aura: Dirt Climber's Gear [DNT]"] = {
367235,
371800,
},
["Pack de potions portable"] = {
367237,
},
["Summon [DNT]"] = {
367239,
367525,
401028,
425158,
463221,
1214061,
1234854,
1269359,
1279085,
},
["Paramétrage de la disposition du sol P3"] = {
367240,
},
["Le premier cachet"] = {
367241,
},
["Élégie des Éternels"] = {
367246,
369438,
369439,
369544,
},
["La protection brisée"] = {
367247,
},
["Ping Creatures [DNT]"] = {
367249,
},
["Balise viridienne"] = {
367250,
},
["Tentative d’atrophie"] = {
367252,
},
["Tentative de croissance"] = {
367253,
},
["Relique des Progéniteurs massive"] = {
367274,
},
["Éphémères incapacitants"] = {
367275,
367276,
},
["Relique des Progéniteurs corrompue"] = {
367277,
},
["Éphémères affaiblissants"] = {
367278,
367279,
},
["Déclencheur de points de vie P2"] = {
367280,
367282,
},
["Déclencheur de points de vie P3"] = {
367281,
367287,
},
["Nettoyage du sang d’Azeroth"] = {
367284,
},
["[DNT] Place Eggs Visual"] = {
367291,
},
["Offrande aux Fondateurs"] = {
367293,
},
["Sheep Soul"] = {
367295,
},
["Bat Soul"] = {
367296,
},
["Implosion cosmique"] = {
367298,
},
["Donner : caisse de fournitures de chasse"] = {
367300,
},
["Fournitures de chasse des plaines"] = {
367301,
},
["Quest Complete: Climb (Dirt) (JDA)"] = {
367302,
},
["Overload Cache"] = {
367305,
367334,
367335,
},
["Jouer le film : [ARF] fin du raid d’Anduin"] = {
367306,
},
["Ingéniosité de l’architecte"] = {
367307,
368203,
368937,
368976,
},
["Jouer le film : fin du raid du Geôlier"] = {
367308,
},
["Jouer CTR/film : [JPS] intro du raid du Geôlier"] = {
367309,
},
["Bombardement chatoyant"] = {
367310,
367312,
367313,
367314,
},
["[DNT] Abandon - Questgiver Returns"] = {
367311,
},
["Prototypage de gastéropode"] = {
367315,
},
["Vadrouilleur sauvage"] = {
367317,
367338,
},
["Aiguillon surchargé"] = {
367318,
},
["Léchouilles"] = {
367322,
367339,
},
["Anneaux - cosmétique"] = {
367324,
},
["Brillance prismatique"] = {
367325,
},
["Brillant critique"] = {
367327,
},
["Sauter en avant"] = {
367328,
},
["Lancer de coquille"] = {
367329,
},
["Profusion éphémère"] = {
367330,
},
["Cercle de chant"] = {
367331,
},
["Bonnes habitudes"] = {
367332,
367425,
},
["Protoforge de poche"] = {
367333,
368710,
368723,
368726,
},
["Nuée du festin infini"] = {
367336,
},
["Routines adaptatives"] = {
367342,
367343,
},
["Bond puissant"] = {
367346,
390821,
390822,
391733,
418315,
},
["[DND] Upgrades - Talent - Glyphic 2 - Keep More Buffs - Rank 3"] = {
367348,
},
["Ensemble : ornements de minuit de voyage"] = {
367350,
},
["Orbe de haut fait"] = {
367359,
},
["Kill Credit: Archives Rescued"] = {
367360,
},
["Climb: Progression Aura [DNT]"] = {
367362,
},
["Reforging"] = {
367365,
367366,
367367,
},
["[DNT] Nest Hit Ground Validate"] = {
367368,
},
["[DNT] Summon Bees"] = {
367373,
},
["Pocopoc"] = {
367376,
},
["Ride Orb (DNT)"] = {
367378,
},
["Vadrouilleurs sauvages"] = {
367385,
},
["Glyphe du lupin spectral"] = {
367387,
367389,
},
["Lupin spectral"] = {
367388,
},
["Glyphe du vulpin spectral"] = {
367391,
367393,
},
["Vulpin spectral"] = {
367392,
},
["Visuel de haut fait - Rune de damnation"] = {
367401,
},
["Is On Summit [DNT]"] = {
367402,
},
["Mauvaises habitudes"] = {
367403,
367423,
},
["Collection de haut fait"] = {
367404,
},
["Amélioration éternelle"] = {
367405,
},
["Brûlures sodées"] = {
367406,
},
["Endommager l’armure"] = {
367413,
368171,
368174,
368219,
},
["Chemin du Marchand dégourdi"] = {
367416,
},
["Trigger P1 B Broadcast [DNT]"] = {
367644,
},
["[DNT] Boss Emote - Controller Siphoning Power"] = {
367417,
},
["Channel: Push Water Current [DNT]"] = {
367419,
377530,
},
["Ping des clones"] = {
367420,
369420,
369425,
369426,
369428,
369429,
},
["Intermédiaires gratuits"] = {
367421,
},
["Rituel de domination"] = {
367432,
367437,
},
["[DNT] Kicked the Hornet's Nest"] = {
367434,
},
["[DNT] Set to Has Kicked Record"] = {
367435,
},
["[DNT] Cancel Kicked the Hornet's Nest"] = {
367436,
},
["Conversation - Incube de Suramar"] = {
367439,
},
["[DNT] Complete Tracking Quest"] = {
367441,
376589,
376590,
376591,
376594,
376649,
376651,
376652,
376653,
376654,
384555,
384716,
392156,
392588,
396185,
398639,
398644,
398648,
398662,
398670,
398674,
399758,
400048,
408118,
408135,
408329,
420057,
426353,
443002,
1225776,
},
["[DNT] Summon Nest"] = {
367442,
},
["Conversation - Incube d’Azsuna"] = {
367443,
},
["Conversation - Incube de Haut-Roc"] = {
367444,
},
["Conversation - Incube de Tornheim"] = {
367445,
},
["Conversation - Incube de Val’sharah"] = {
367448,
},
["Minimiser"] = {
367453,
367497,
},
["Œuf de guêpe"] = {
367454,
},
["Brillante Maîtrise"] = {
367455,
},
["Pocopoc minimisée"] = {
367456,
},
["Brillante Polyvalence"] = {
367457,
},
["Brillante Hâte"] = {
367458,
},
["Éclosion de guêpe"] = {
367460,
},
["Annuler Minimiser"] = {
367461,
},
["[DNT] Nest Summon Gone Tracker"] = {
367462,
},
["[DNT] Summon Devourers"] = {
367463,
},
["Pile ou face"] = {
367464,
},
["Pile"] = {
367467,
},
["Activer l’escale - Anduin"] = {
367468,
},
["Instrument de dispersion du protecteur"] = {
367470,
367471,
367472,
},
["Barre d’énergie de Pocopoc"] = {
367474,
367475,
},
["Ré"] = {
367477,
},
["[DNT] Do"] = {
367478,
},
["[DNT] Re"] = {
367479,
},
["[DNT] Mi"] = {
367480,
},
["Morsure sanglante"] = {
367481,
384136,
396654,
},
["[DNT] Fa"] = {
367482,
},
["[DNT] Sparkle  Rune"] = {
367483,
},
["Estrogriffe cruelle"] = {
367484,
367485,
384150,
},
["Vague de poussière"] = {
367486,
},
["La"] = {
367487,
},
["Mi"] = {
367490,
},
["Si"] = {
367491,
},
["Do"] = {
367492,
},
["Fa"] = {
367493,
},
["Paratonnerre shikaar"] = {
367498,
},
["Rappel syllabique"] = {
367499,
},
["Ricanement ignoble"] = {
367500,
400386,
1214680,
},
["[DNT] Locks Visual"] = {
367501,
},
["Frappe régulière"] = {
367502,
367522,
},
["Explosion hyperluminique"] = {
367508,
1231674,
},
["Quantité limitée"] = {
367513,
},
["Inspection de la marchandise"] = {
367514,
},
["Suppression de la pile de potions"] = {
367515,
},
["Ping Creatures 2 [DNT]"] = {
367520,
},
["Trait d’os"] = {
367521,
382621,
472072,
},
["Apparition de négociant"] = {
367524,
368400,
471194,
},
["Projectile décimateur"] = {
367527,
},
["RÉUTILISER"] = {
367529,
1285773,
},
["Bouclier de vie déviée"] = {
367530,
368383,
368903,
},
["Portail majeur des dévoreurs"] = {
367531,
},
["Siphon de faille majeur"] = {
367532,
},
["Émergence de Skolex"] = {
367533,
},
["Siphon de faille"] = {
367534,
},
["Grouillement cosmétique"] = {
367535,
},
["Activation de l’extracteur"] = {
367536,
},
["Destruction d’antrelige"] = {
367537,
367538,
367654,
},
["Rafale réformatrice"] = {
367549,
},
["[DNT] Cancel all Rune Auras"] = {
367550,
},
["[DNT] Complete Puzzle Tracking Quest"] = {
367552,
},
["Purge ténébreuse"] = {
367554,
367569,
},
["Température du noyau optimale"] = {
367555,
},
["Dragonhawk Soul"] = {
367558,
},
["Elekk Soul"] = {
367559,
},
["Tallstrider Soul"] = {
367560,
},
["Pig Soul"] = {
367562,
},
["[DNT] Screechflight Beam Channeling"] = {
367564,
},
["Création de courroux éveillé"] = {
367567,
},
["Transformation protopologique"] = {
367568,
},
["Rempart de la genèse"] = {
367573,
},
["Ensemble : clochettes de boute-en-train de Sombrelune"] = {
367579,
},
["Le combattant détecte le personnage-joueur"] = {
367580,
367581,
},
["Ensemble : ornements violets de vagabondage"] = {
367582,
},
["Ensemble : ornements violets de voyage"] = {
367583,
},
["Putréfaction ambiante"] = {
367584,
},
["Épée longue de la fournaise primordiale"] = {
367585,
},
["Masse de la fournaise primordiale"] = {
367586,
},
["Maléfilame calcinée d’obsidienne"] = {
367587,
},
["Hallebarde calcinée d’obsidienne"] = {
367588,
},
["Pilonneur calciné d’obsidienne"] = {
367589,
},
["Claymore calcinée d’obsidienne"] = {
367590,
},
["Écraseur calciné d’obsidienne"] = {
367591,
},
["Invocateur calciné d’obsidienne"] = {
367592,
},
["Tranchoir calciné d’obsidienne"] = {
367593,
},
["Hache runique calcinée d’obsidienne"] = {
367594,
},
["Coup de poing en draconium"] = {
367595,
},
["Miséricorde en draconium"] = {
367596,
},
["Stylet en draconium"] = {
367597,
},
["Grande masse en draconium"] = {
367598,
},
["Épée en draconium"] = {
367599,
},
["Hache en draconium"] = {
367600,
},
["Protège-bras de la fournaise primordiaux"] = {
367601,
},
["Grande ceinture de la fournaise primordiale"] = {
367602,
},
["Espauliers de la fournaise primordiaux"] = {
367603,
},
["Cuissards de la fournaise primordiaux"] = {
367604,
},
["Heaume de la fournaise primordial"] = {
367605,
},
["Gantelets de la fournaise primordiaux"] = {
367606,
},
["Solerets de la fournaise primordiaux"] = {
367607,
},
["Cuirasse de la fournaise primordiale"] = {
367608,
},
["Brassards d’exploration en plaques"] = {
367609,
},
["Bottes d’exploration en plaques"] = {
367610,
},
["Fermoir d’exploration expert"] = {
367611,
},
["Garde-poignets de camaraderie alliés"] = {
367614,
395959,
395965,
396174,
},
["Pansière de générosité alliée"] = {
367615,
},
["Bottes de guerre d’impunité ardentes"] = {
367616,
371841,
},
["Heaume de vengeance ardent"] = {
367617,
},
["Ceinture de givrefeu instable"] = {
367618,
},
["Garde-jambes de préparation en givrefeu"] = {
367619,
},
["Raie des vagues traque-corail"] = {
367620,
},
["Étoile malfaisante renforcée"] = {
367621,
367631,
367632,
367634,
369353,
},
["Défenseur de la fournaise primordial"] = {
367622,
},
["Bouclier de l’âtre"] = {
367623,
372031,
372032,
},
["Aura de miroir"] = {
367626,
},
["Ensemble : munitions du trappeur"] = {
367627,
},
["Ensemble : chaînes des honorables Valarjar"] = {
367633,
},
["[DNT] Check for Senses Sync Already Up"] = {
367635,
},
["{DNT} Cancel Senses Sync Aura"] = {
367636,
},
["Ensemble : ornements azur de voyage"] = {
367637,
},
["Ensemble : ornements azur de vagabondage"] = {
367638,
},
["Annuler Vive-Plume"] = {
367639,
367640,
},
["Trigger P1 A Broadcast [DNT]"] = {
367641,
},
["Manifestation de domination"] = {
367642,
},
["Trigger P2 A Broadcast [DNT]"] = {
367645,
},
["Trigger P2 B Broadcast [DNT]"] = {
367646,
},
["Trigger P3 A Broadcast [DNT]"] = {
367647,
},
["Trigger P3 B Broadcast [DNT]"] = {
367648,
},
["Trigger P3 C Broadcast [DNT]"] = {
367649,
},
["Trigger P3 D Broadcast [DNT]"] = {
367650,
},
["Ténacité du survivant"] = {
367651,
},
["[DNT] Pylon Activation Credit"] = {
367653,
},
["Attirer la lumière"] = {
367658,
},
["Visual: Disappear [DNT]"] = {
367667,
},
["Visual: Time Ending [DNT]"] = {
367668,
},
["Manifestation schématique"] = {
367669,
},
["Lupin féal"] = {
367673,
367704,
},
["Grand wyrm gorgé de Néant"] = {
367676,
},
["Flight Path Backup [DNT]"] = {
367677,
},
["Invocation de blasphème"] = {
367679,
387160,
},
["Coup de tête de vombata"] = {
367682,
367687,
367689,
},
["Azeroth - Suivi des points de vie"] = {
367683,
},
["Azeroth - Déclencheur des points de vie"] = {
367685,
},
["[DNT] Afterlife Core Spawn"] = {
367690,
367691,
},
["Ichabod"] = {
367696,
},
["Lier la clé mythique au donjon de Tazavesh : le stratagème de So’leah"] = {
367697,
},
["Lier la clé mythique au donjon de Tazavesh : les rues des merveilles"] = {
367698,
},
["Mini Ursoc"] = {
367702,
},
["Réintégration de schéma : lupin féal"] = {
367703,
},
["Creuset"] = {
367706,
},
["Alliage de givrefeu"] = {
367712,
},
["Alliage calciné d’obsidienne"] = {
367713,
},
["Alliage ardent"] = {
367714,
},
["Key"] = {
367715,
},
["Lacération de lupin"] = {
367722,
367726,
},
["Appliquer le caparaçon rochenoire"] = {
367725,
367727,
},
["Serviteurs d’Aile de mort : forcer la réaction"] = {
367730,
},
["[DNT] Teleport Out of Vessel Chamber"] = {
367731,
},
["Egbob"] = {
367732,
},
["Sagesse de Raptora"] = {
367733,
367734,
},
["Hum A [DNT]"] = {
367736,
},
["Hum B [DNT]"] = {
367737,
},
["Hum C [DNT]"] = {
367738,
},
["Marmouset omnivoyant"] = {
367743,
},
["Open Window: Explorers - Cataloger's Camp [DNT]"] = {
367744,
},
["Camera: UI Widget + Progression [DNT]"] = {
367745,
448447,
},
["Bourdonnante"] = {
367748,
},
["Pellicule"] = {
367749,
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
["[DNT] Invis"] = {
367757,
},
["[DNT] See Ball"] = {
367758,
},
["Rafale cosmique"] = {
367760,
367761,
367762,
},
["[DNT] Create Item"] = {
367766,
418601,
418764,
418765,
418766,
422645,
422650,
422657,
422658,
422660,
422661,
422664,
451915,
1221554,
1259400,
1284749,
},
["[DNT] Destroy Item"] = {
367767,
397517,
413098,
432328,
433267,
462975,
},
["Garrlok"] = {
367768,
},
["Création d’image miroir (ignore les changements de phase, cosmétique de fantôme)"] = {
367772,
},
["Rayon d’eau 2"] = {
367773,
},
["Annulation d’Âme égarée"] = {
367774,
},
["Âme exilée"] = {
367775,
},
["Bébécraseur"] = {
367778,
},
["Formations cosmiques"] = {
367779,
367780,
367781,
},
["Hidden Cooldown for Glimmer of Satisfaction [DNT]"] = {
367782,
},
["Award Glimmer of Satisfaction [DNT]"] = {
367783,
},
["Recharger la pellicule"] = {
367786,
},
["Brandir la corsèque"] = {
367787,
},
["Shoo Pest [NYI]"] = {
367789,
},
["[DNT] Armored Dog Dissolve In"] = {
367790,
},
["Amélioration de gadget du phototronic"] = {
367791,
},
["Étui à pellicule pratique"] = {
367793,
},
["Caillou porte-bonheur"] = {
367794,
},
["Gardienne de la chasseresse"] = {
367800,
},
["Éclat de faille palpitant"] = {
367802,
368747,
368775,
},
["Cache de trésors acquis"] = {
367804,
367805,
},
["[DNT] Summon: Aethas"] = {
367806,
367845,
367856,
},
["Impact du Brise-terre"] = {
367808,
368634,
369068,
369069,
369070,
},
["[DNT] Ping Summons - SE"] = {
367809,
367810,
367812,
},
["[DNT] Maintain Summons: Aethas - SE"] = {
367811,
},
["Under Construction - Preview Visual (JDA)"] = {
367814,
},
["[DNT] Cancel Summons"] = {
367816,
367849,
367860,
368876,
368882,
407722,
414736,
414737,
414738,
},
["Conversation scénique initiale 009 évènement JdR"] = {
367817,
},
["[DNT] Ping Ward - SE"] = {
367818,
},
["Existence blasphématoire"] = {
367819,
387162,
},
["Interaction générique - Alpha or"] = {
367820,
},
["[DNT] Activating Ward"] = {
367821,
},
["[DNT] Summon: Rommath"] = {
367822,
367846,
367857,
},
["[DNT] Maintain Summons: Rommath - SE"] = {
367823,
},
["Conversation scénique finale 009 évènement JdR"] = {
367825,
},
["Tortue verte de bataille sauvage"] = {
367826,
},
["Salle du conseil terminée"] = {
367827,
367828,
},
["Corruption délibérée"] = {
367831,
},
["Waterfall Splash [DNT]"] = {
367833,
385692,
385821,
385826,
386155,
391697,
391702,
391703,
391704,
391706,
},
["Elder Ara Leaves ZM [DNT]"] = {
367834,
},
["Noyau d’intensité du récupérateur"] = {
367835,
367836,
368894,
368932,
},
["Halondrus"] = {
367837,
},
["Visual: Reading [DNT]"] = {
367839,
407662,
1221514,
1251894,
},
["[DNT] Ping Summons - SW"] = {
367842,
367843,
367844,
},
["[DNT] Maintain Summons: Rommath - SW"] = {
367847,
},
["[DNT] Maintain Summons: Aethas - SW"] = {
367848,
},
["[DNT] Ping Ward - SW"] = {
367850,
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
["[DNT] Ping Summons - N"] = {
367853,
367854,
367855,
},
["[DNT] Maintain Summons: Rommath - N"] = {
367858,
},
["[DNT] Maintain Summons: Aethas - N"] = {
367859,
},
["Élémentaire stabilisé"] = {
367861,
},
["[DNT] Ping Ward - N"] = {
367862,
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
373028,
374652,
396912,
1241510,
1241890,
1242099,
1244612,
1279018,
1279059,
1279737,
1281330,
1281380,
1287160,
1287335,
},
["Kodo de siège cuirassé"] = {
367875,
},
["[DNT] TEST LAUNCHER"] = {
367876,
},
["Composants optionnels de Zereth Mortis"] = {
367878,
},
["Prison mentale intrusive"] = {
367885,
368785,
},
["Xycophante"] = {
367891,
},
["Fontaine de pouvoir éphémère"] = {
367894,
},
["Réceptacle des profondes possibilités"] = {
367898,
},
["[DNT] Side 10 - Pt 1 - Ping Wave Controller"] = {
367899,
},
["Infusion céleste"] = {
367907,
1241059,
},
["Restabilized Area (DNT)"] = {
367908,
},
["Rage résonante"] = {
367910,
367937,
},
["Toile résonante"] = {
367911,
367938,
},
["Carapace résonante"] = {
367912,
367939,
},
["Mucus résonant"] = {
367913,
367940,
},
["Rétablissement résonant"] = {
367914,
367941,
},
["Invocation de putréfaction"] = {
367919,
367920,
367923,
},
["Sinistre éclipse"] = {
367924,
368645,
369287,
369294,
369318,
},
["Stigmates de lutte fratricide"] = {
367929,
367930,
},
["Espoir du Lion"] = {
367950,
368689,
},
["Désespoir du vestige"] = {
367951,
368690,
},
["Singularité suprême"] = {
367952,
368845,
368863,
368865,
},
["Jugement altéré"] = {
367953,
369046,
369067,
369071,
369097,
369163,
369165,
369183,
369238,
},
["[DNT] Frisson Fight"] = {
367956,
},
["Préservation"] = {
367959,
412889,
430635,
},
["[DNT] Trigger Berserk"] = {
367964,
},
["Amorcé"] = {
367965,
367966,
368074,
},
["Ensemble : tenue de combat des honorables Valarjar"] = {
367967,
},
["Untamed Verdure Treasure 01 [DNT]"] = {
367969,
},
["Sable prodigieux"] = {
367971,
367972,
367973,
367977,
367978,
},
["Lancer d’explosifs"] = {
367974,
},
["Contrôle de la sécurité"] = {
367984,
},
["[DNT] On Complete Cover"] = {
367997,
368181,
},
["[DNT] Place Unpowered Keystone Sound"] = {
368008,
},
["Achever la quête d’introduction du Geôlier"] = {
368009,
},
["Achever la quête finale du Geôlier"] = {
368010,
},
["Achever la quête finale d’Anduin"] = {
368011,
},
["Résidu de pourriture boursouflée"] = {
368014,
368015,
},
["Renversement de mine de punisseur"] = {
368017,
},
["Summon Vombata"] = {
368018,
368073,
},
["Résonance cinétique"] = {
368024,
368062,
},
["Résonance fracturante"] = {
368025,
368061,
368441,
},
["Pocopoc Ride Vehicle"] = {
368026,
},
["Despawn Summoned Vehicle"] = {
368028,
},
["Bufonidé sauteur"] = {
368029,
368030,
},
["Cire de Provis"] = {
368038,
},
["Relique de Vy"] = {
368040,
},
["[DNT] Ping Console"] = {
368041,
},
["Sacs de ponte"] = {
368042,
368043,
368044,
},
["Pustules infectées"] = {
368045,
},
["Toile cosmique"] = {
368047,
},
["Relique de Wo"] = {
368049,
},
["Intégration d’Automa"] = {
368050,
},
["Entoilage cosmique"] = {
368052,
},
["Relique d’Urh"] = {
368053,
},
["[DNT] Console A"] = {
368055,
},
["[DNT] Console B"] = {
368056,
},
["[DNT] Console C"] = {
368057,
},
["[DNT] Console D"] = {
368058,
},
["[DNT] Console E"] = {
368059,
},
["Construction d’un Automa"] = {
368064,
368160,
},
["Construction d’un Automa de Vy"] = {
368065,
},
["Construction d’un Automa d’Urh"] = {
368066,
},
["Construction d’un Automa de Wo"] = {
368067,
},
["Conteneur d’échantillon de Firim"] = {
368068,
},
["Préservation ou Dévastation"] = {
368072,
},
["Champ mouvant"] = {
368078,
},
["Champ dynamisant"] = {
368079,
},
["Quasar sombre"] = {
368080,
368082,
368084,
368393,
368461,
368462,
368467,
368468,
368469,
368470,
368471,
368472,
368473,
368474,
368475,
1279420,
1279436,
1281484,
1282469,
1282470,
1285559,
1285560,
1285561,
},
["Rugissement éreintant"] = {
368085,
},
["Conteneur de spécimen de Firim"] = {
368086,
368088,
368107,
368108,
368109,
368110,
368111,
368112,
368113,
368114,
368116,
368118,
368121,
},
["Play RTC: Traitors! [DNT]"] = {
368102,
},
["Champ accélérant"] = {
368103,
368104,
},
["Rat de l’Antre crache-peste colossal"] = {
368105,
},
["Invocation de relique de Vy (A)"] = {
368106,
369306,
},
["Invocation de relique de Wo (B)"] = {
368115,
369307,
},
["Invocation de relique d’Urh (C)"] = {
368117,
369308,
},
["Play RTC: Firing Squad [DNT]"] = {
368119,
},
["Kill Credit / Teleport for Firing Squad [DNT]"] = {
368120,
},
["[DNT] Orb Visual"] = {
368122,
386913,
389589,
1233624,
},
["Quest Complete: Camera (JDA)"] = {
368123,
},
["Pterreurdactyle doré cuirassé"] = {
368126,
},
["Rat de l’Antre spectre-lié colossal"] = {
368128,
},
["Kill Credit / Teleport for Exploding Through [DNT]"] = {
368131,
},
["[DNT] Ping Wave Controller - W1 Start Ping"] = {
368132,
},
["Play RTC: Exploding Through [DNT]"] = {
368133,
},
["Maintien d’invocation : Les vikings perdus : invocation de vikings"] = {
368135,
},
["[DNT] Ping Wave Controller - Side 10 - Wave Reset Ping"] = {
368137,
},
["[DNT] Side 10 - Pt 2 - Ping Wave Controller"] = {
368138,
},
["Aura d’arc"] = {
368139,
},
["[DNT] Ping Wave Controller - W2 Start Ping"] = {
368140,
},
["[DNT] Beetle Enhancement"] = {
368141,
},
["[DNT] Side 10 - Pt 3 - Ping Wave Controller"] = {
368142,
},
["[DNT] Ping Wave Controller - W3 Start Ping"] = {
368143,
},
["[DNT] Ongoing Wave Aura"] = {
368144,
},
["Play RTC: Schnottz So Fast [DNT]"] = {
368148,
},
["Play RTC: Tailgunner! [DNT]"] = {
368150,
},
["[DNT] Ping Wave Controller - W3 Complete Ping"] = {
368151,
},
["[DNT] Reset Teleport"] = {
368152,
},
["Tailgunner! Plane Section [DNT]"] = {
368154,
},
["Surveillant de Zereth"] = {
368158,
},
["Champ de camouflage de Wo"] = {
368162,
368244,
370448,
},
["Venin collant"] = {
368163,
368191,
},
["[DNT] Finish Line"] = {
368164,
},
["[DNT] Summon Chest Cover"] = {
368165,
406424,
},
["Barrage chargé"] = {
368166,
368167,
368168,
368169,
433861,
},
["Drone de défense"] = {
368170,
},
["Examiner la potion"] = {
368173,
},
["Balayage défensif"] = {
368175,
368177,
},
["[DNT] Racing Bell"] = {
368179,
},
["Annulation de fragments"] = {
368180,
},
["Protocole de fortification de Vy"] = {
368183,
},
["Séquence de régénération de Wo"] = {
368184,
},
["[DNT] Conditioned Vis"] = {
368185,
},
["Play RTC: Fall of Neferset City [DNT]"] = {
368189,
},
["Teleport for Fall of Neferset City [DNT]"] = {
368190,
},
["Play RTC: Harrison Jones and the Temple of Uldum [DNT]"] = {
368201,
},
["Teleport for Harrison Jones and the Temple of Uldum [DNT]"] = {
368202,
},
["Armure manquante"] = {
368204,
},
["Œuf écrasé !"] = {
368214,
},
["[DNT] Goodbye"] = {
368217,
},
["Tuer les mange-monde pervertis"] = {
368222,
368227,
},
["Ensemble : noue-écorce du cauchemar de l’archidruide"] = {
368236,
1218925,
},
["Invocation de reliques"] = {
368237,
368628,
369305,
},
["Cryptogramme d’Urh décodé"] = {
368239,
},
["Cryptogramme de Vy décodé"] = {
368240,
368495,
368496,
368499,
},
["Cryptogramme de Wo décodé"] = {
368241,
},
["Locked"] = {
368242,
},
["Furie sanguinaire résonante"] = {
368245,
},
["Ensemble : tenue de la caldeira Ensommeillée"] = {
368248,
},
["Ensemble : ossements de chasse-sang"] = {
368249,
},
["Ensemble : hardes de corsaire intrépide"] = {
368250,
},
["[DNT] Ceremony"] = {
368252,
368266,
375610,
},
["Lancer les excavatrices magiques"] = {
368253,
},
["[DNT] Cancel Ceremony"] = {
368254,
},
["Noyau surmultiplicateur"] = {
368255,
},
["Excavation magique"] = {
368256,
382012,
},
["Surmultiplicateur de l’éternité"] = {
368257,
368529,
368530,
369266,
},
["Ajouter couronne"] = {
368258,
},
["Ping créature"] = {
368260,
},
["Gardien des reliques"] = {
368268,
369304,
},
["[DNT] Waiting for Ch 01 RP to end"] = {
368269,
},
["Ensemble : ornements cramoisis de voyage"] = {
368270,
},
["[DNT] Screechflight Egg Omni-Channeling"] = {
368271,
},
["Ensemble : ornements cramoisis de vagabondage"] = {
368272,
},
["Invoquer et maintenir le monarque gnoll non monté"] = {
368274,
},
["Boisseau de fruits mystérieux"] = {
368278,
368281,
368284,
368290,
368291,
368300,
368302,
},
["Invoquer le monarque gnoll non monté"] = {
368279,
},
["Barrière profanatrice"] = {
368282,
},
["Renvoyer le monarque gnoll"] = {
368285,
},
["Piège toxique"] = {
368286,
368287,
368296,
368297,
368299,
1286728,
1286731,
},
["Conversation avec la squammandante Viridia"] = {
368293,
},
["Sentinelle chargée"] = {
368295,
},
["Ensemble : harnois des honorables Valarjar"] = {
368301,
},
["Invoquer le monarque gnoll monté"] = {
368303,
},
["Invoquer et maintenir le monarque gnoll monté"] = {
368304,
},
["Ensemble : ornements neigeux de voyage"] = {
368305,
},
["Ensemble : ornements neigeux de vagabondage"] = {
368306,
},
["Ensemble : tenue de corsaire allègre"] = {
368307,
},
["Activation d’ŒUFSPLOSION"] = {
368309,
368311,
368795,
},
["[DNT] Cancel Q5 Convos"] = {
368310,
},
["Arsenal : armes de gangrefeu rubis"] = {
368312,
},
["[DNT] Mark Complete"] = {
368313,
430502,
},
["Bouton d’or"] = {
368314,
},
["Noyau d’Automa infecté"] = {
368316,
},
["To’no proche"] = {
368317,
},
["Invocation de To’no"] = {
368318,
},
["Vine-Choked Protector Ping (DNT)"] = {
368319,
},
["Flaque d’acide légère"] = {
368321,
},
["Notes de musique"] = {
368323,
},
["Ajouter l’affixe Codé à la clé mythique"] = {
368328,
},
["Invocation et maintien d’une gelée de monte"] = {
368330,
},
["Invocation d’une gelée de monte"] = {
368331,
},
["Apparition haut fait d’Anduin (cosmétique)"] = {
368333,
},
["Souvenir obsédant"] = {
368335,
432892,
},
["[DNT] Wombat Enhancement"] = {
368336,
},
["[DNT] Snail Enhancement"] = {
368337,
},
["[DNT] Elemental Enhancement"] = {
368338,
},
["[DNT] Spider Enhancement"] = {
368339,
},
["Enchevêtré dans la toile"] = {
368340,
},
["Envenimé par la toile"] = {
368341,
},
["Rétablissement géomentaire"] = {
368342,
},
["Fracas de rétablissement géomentaire"] = {
368343,
},
["Recherche de menaces"] = {
368344,
368345,
},
["Glyphes oméga"] = {
368346,
},
["Glyphe oméga"] = {
368347,
368348,
368349,
368350,
368351,
368352,
368353,
368354,
368358,
},
["Détonation oméga"] = {
368355,
368356,
368357,
368359,
368360,
368361,
368362,
},
["Paramétrage de la disposition ouverte"] = {
368367,
},
["[DNT] Inside Decloaker Area"] = {
368369,
},
["[DNT] Grunt Glitch"] = {
368372,
},
["Faim saisissante"] = {
368373,
368374,
},
["Sol dévoré"] = {
368378,
},
["Imprégnation élémentaire"] = {
368380,
398852,
400655,
400656,
},
["[DNT] Ability 00 - Periodic"] = {
368382,
373142,
375432,
375537,
377784,
378045,
378135,
378931,
},
["Annulation du déclencheur de points de vie P2"] = {
368384,
},
["Annulation du déclencheur de points de vie P3"] = {
368385,
},
["Enseignements des anciens"] = {
368389,
},
["Début du rituel de la source-vive"] = {
368390,
},
["Fin du rituel de la source-vive"] = {
368391,
},
["Attaques transperçantes"] = {
368402,
},
["[DND] Spawn Visual State 00"] = {
368404,
373134,
374962,
375498,
},
["Jet de miel"] = {
368411,
},
["Heures difficiles"] = {
368412,
368415,
368435,
},
["Lancer de viande"] = {
368414,
384415,
384416,
},
["Lancer de tissu"] = {
368417,
},
["[DNT] Proc On Combat"] = {
368419,
373136,
374981,
375534,
377775,
378044,
378133,
378930,
},
["Lancer de protochair"] = {
368421,
},
["Lancer de tarte"] = {
368422,
},
["[DND] Area Trigger Visual"] = {
368426,
373132,
373890,
},
["[DNT] Turn Valve Sound"] = {
368427,
},
["Étincelle de puissance"] = {
368429,
368430,
},
["Restauration de ressources"] = {
368436,
368438,
},
["Marées cosmiques"] = {
368440,
368445,
368446,
368447,
368448,
368449,
},
["Infusion rituelle"] = {
368442,
},
["Jumeau dimensionnel"] = {
368450,
},
["Rempart gardien"] = {
368457,
368458,
},
["Assaut gardien"] = {
368459,
368460,
},
["Protocole de bannissement"] = {
368478,
},
["Q4 Start RP Conversation [DNT]"] = {
368479,
},
["[DNT] Proc On Death"] = {
368480,
373175,
374977,
375524,
377777,
378050,
378138,
378936,
},
["[DNT] Proc On Death Effect"] = {
368482,
373176,
374983,
375527,
376416,
376423,
376424,
376425,
377792,
378052,
378140,
378942,
},
["Destruction de l’avant-garde par Jaina"] = {
368489,
368490,
},
["Carafe de potentiel insoupçonné"] = {
368491,
},
["Restauration d’Urh"] = {
368494,
},
["Dépôt"] = {
368498,
},
["Grimper à l’arbre"] = {
368500,
368501,
368503,
},
["Appel du raptora"] = {
368502,
368504,
},
["Renvoyer le monarque gnoll monté"] = {
368505,
},
["Bourrasque mortelle"] = {
368506,
},
["[DNT] Spell Ping - Lure Matriarch Conversation Over"] = {
368508,
},
["Rafale de dard"] = {
368522,
368523,
},
["Passer la quête - Activer l’escale - Anduin"] = {
368531,
},
["Destruction de l’avant-garde par Thrall"] = {
368532,
368533,
},
["Destruction de l’avant-garde par Sylvanas"] = {
368534,
368535,
},
["Destruction de l’avant-garde par Uther"] = {
368536,
368537,
},
["Destruction de l’avant-garde par Bolvar"] = {
368538,
368539,
},
["Armure divine"] = {
368548,
368549,
368550,
},
["Emprise de la banshee"] = {
368551,
368552,
368553,
},
["Renvoyer la gelée de monte"] = {
368554,
},
["[DNT] Unleashed"] = {
368555,
},
["Generic RP Spell"] = {
368556,
368762,
369082,
369083,
369095,
369096,
369206,
369209,
369211,
369213,
369246,
369249,
369250,
369251,
369311,
369312,
369447,
369450,
369676,
369678,
369692,
},
["Transmission de cryptogramme"] = {
368557,
368558,
},
["Téléportation : Emprise de la domination"] = {
368563,
},
["Sombre bombardement"] = {
368567,
368568,
368569,
},
["Faire monter le personnage-joueur et la monarque sur le véhicule"] = {
368571,
},
["Spirale dévorante"] = {
368572,
368608,
368617,
},
["[DNT] Complete Teleport"] = {
368574,
},
["Technique générique"] = {
368576,
},
["[DNT] Changed Color"] = {
368577,
368578,
368579,
},
["Explosion de lumière foudroyante"] = {
368580,
368582,
368584,
},
["Abandon de la quête de monte de gelée"] = {
368581,
},
["Parfum des âmes"] = {
368585,
368725,
},
["[DNT] Kick Ready"] = {
368586,
368594,
},
["Morsure de dévoreur enragé"] = {
368587,
},
["[DNT] Hold Tight Ready"] = {
368595,
},
["[DNT] Command Ready"] = {
368596,
},
["[DNT] Pull the Reins Ready"] = {
368597,
},
["[DNT] Reins Ready"] = {
368598,
},
["Disrupteur antrelige"] = {
368600,
},
["Larve faufilante"] = {
368602,
},
["[DNT] Side 10 - Matriarch Lure Convo Over"] = {
368603,
},
["Flaque d’acide intermédiaire"] = {
368604,
},
["Flaque d’acide surélevée"] = {
368605,
},
["Visite guidée aéroportée !"] = {
368606,
},
["Pylône de lumière foudroyante"] = {
368607,
},
["[DNT] Side 10 - Abandon Event"] = {
368609,
},
["Débug d’Owen"] = {
368611,
},
["[DND] Ride Vehicle Immunities"] = {
368618,
},
["Venin de mangemort"] = {
368619,
},
["Grâce des Fondateurs"] = {
368622,
},
["[DNT] Kill Credit: Incense Placed"] = {
368625,
},
["Reliques de contrebande"] = {
368627,
},
["[DNT] Tracking Aura"] = {
368629,
374423,
},
["[DNT] Burning Incense"] = {
368630,
},
["Électrocution cosmétique"] = {
368631,
},
["La première rune"] = {
368635,
368850,
},
["La deuxième rune"] = {
368636,
},
["La troisième rune"] = {
368637,
},
["La quatrième rune"] = {
368638,
368639,
},
["La dernière rune"] = {
368641,
368642,
},
["Épée obtenue"] = {
368649,
368657,
},
["Hache obtenue"] = {
368650,
368656,
},
["Masse obtenue"] = {
368652,
368655,
},
["Baguette obtenue"] = {
368653,
368654,
},
["Téléportation jusqu’à Krev’rel"] = {
368658,
},
["Module scapulaire du sépulcre"] = {
368663,
},
["Module thoracique du sépulcre"] = {
368664,
},
["Module crânien du sépulcre"] = {
368665,
},
["Module tibial du sépulcre"] = {
368666,
},
["Module palmaire du sépulcre"] = {
368667,
},
["Envoyer le monarque gnoll se livrer"] = {
368680,
},
["Éphémères"] = {
368682,
368683,
369502,
},
["Faveur de l’Éternel"] = {
368687,
368688,
},
["Bénédiction de l’hiver approchant"] = {
368693,
368698,
},
["Bénédiction du commandement divin"] = {
368694,
368699,
369185,
},
["Bénédiction d’espoir fauché"] = {
368695,
368701,
},
["Bénédiction de victoire assurée"] = {
368696,
369186,
369187,
369188,
},
["Bénédiction de la Fin"] = {
368697,
368702,
369196,
},
["[DNT] Cover Events"] = {
368719,
1293821,
1298529,
1302349,
1312660,
},
["[DNT] Loot Yugosa's Horn Signet"] = {
368721,
},
["Défense protoforgée"] = {
368722,
},
["[DNT] Congress Begun"] = {
368728,
},
["[DNT] Cancel Congress"] = {
368729,
369494,
},
["[DNT] Congress Continued"] = {
368733,
},
["Colère sourde"] = {
368734,
1270547,
},
["Alignement harmonique"] = {
368738,
},
["Alignement mélodique"] = {
368740,
},
["Déguisement hurlevol im-BEC-able"] = {
368743,
},
["Boîtier de confinement"] = {
368749,
368870,
},
["Cascade dissonante"] = {
368750,
},
["Cornered Credit"] = {
368761,
},
["[DNT] Quest Started"] = {
368769,
368770,
422462,
},
["[DNT] Cancel All Summons"] = {
368773,
407545,
},
["OMS [DNT]"] = {
368778,
},
["Foyer à Brill"] = {
368788,
},
["Familier griffon/wyverne - Aura de vérification de la monture"] = {
368791,
},
["Poule mouillée"] = {
368798,
462609,
1311694,
},
["[DNT] Block Test Phys/Melee"] = {
368799,
},
["Speakeasy Exclusion Aura"] = {
368803,
},
["Annulation d’invocation d’un assemblage cerf runique magique (transport)"] = {
368805,
},
["Cancel Tourguide [DNT]"] = {
368806,
},
["Barrière pillée"] = {
368810,
},
["[DNT] Clear Auras on Transition"] = {
368817,
},
["Effondrement de particule"] = {
368818,
368819,
368820,
},
["Écho de lumière désintégrante"] = {
368821,
},
["Mailroom / Market RP Visibility Aura [DNT]"] = {
368825,
},
["[DNT] DC Formed"] = {
368829,
369243,
369244,
},
["Battement d’ailes puissant"] = {
368838,
},
["Protocole d’extraction"] = {
368846,
},
["Patinoire"] = {
368849,
1259456,
},
["Arme - cosmétique"] = {
368851,
},
["Ping Children"] = {
368852,
},
["Dialogue - Decay Warning"] = {
368862,
},
["[DNT] Shield of Faith"] = {
368864,
},
["[DNT] Cancel Choking Gas"] = {
368869,
},
["Prélever un échantillon pur"] = {
368874,
368875,
},
["[DNT] Periodic Drop"] = {
368888,
},
["Frappe de bannissement"] = {
368890,
},
["Relique de la Genèse"] = {
368891,
368900,
},
["Glissedrake méandrique"] = {
368893,
},
["Transformation de carcasse"] = {
368895,
},
["Proto-drake renouvelé"] = {
368896,
},
["[DNT] Periodic Shadowbolt"] = {
368898,
},
["Vélocidrake vogue-vents"] = {
368899,
},
["Drake-sauvage des falaises"] = {
368901,
},
["[DNT] On Final Boss"] = {
368902,
},
["Charge de marteleur"] = {
368906,
},
["Contrebande de reliques"] = {
368909,
},
["Collection de reliques"] = {
368911,
},
["[DNT] Tuskarr Wear Glasses"] = {
368916,
},
["Set Floor Layout P2 [DNT]"] = {
368919,
},
["Altered Form [DNT]"] = {
368922,
},
["Opening Trapdoor Warning [DNT]"] = {
368923,
},
["Boss Despawn Aura [DNT]"] = {
368926,
368928,
},
["Channel: Sleep Zzz (With Aggro Change) - Breath"] = {
368927,
},
["Conflagration d’ombre"] = {
368930,
368931,
},
["Embuscade gnolle (effet)"] = {
368935,
},
["Dynamisation de valse runique éternelle"] = {
368938,
},
["[DNT] Pickup Area Trigger"] = {
368953,
},
["Charge de brise-terre"] = {
368955,
},
["Charges instables"] = {
368957,
},
["Charge instable"] = {
368959,
368960,
368969,
420739,
464978,
},
["Exposition à la charge"] = {
368961,
},
["Claque caudale"] = {
368970,
470723,
470724,
},
["Aura de chevauchée générique, siège 1"] = {
368971,
},
["Monter le monarque"] = {
368974,
},
["Invocation d’une gelée monarque de monte"] = {
368975,
},
["Annuler Force de volonté"] = {
368978,
},
["Forcer le personnage-joueur à abandonner le véhicule"] = {
368979,
},
["Aura de progression d’Anduin"] = {
368992,
},
["Déclencheur de progression d’Anduin"] = {
368993,
},
["Invocation d’Ayasanth"] = {
369007,
},
["Invocation d’Alluss"] = {
369009,
369010,
},
["Poisson obtenu"] = {
369014,
},
["Participer au festin"] = {
369015,
},
["Barrière cible - Son uniquement"] = {
369020,
},
["[DNT] Splash"] = {
369021,
369023,
369024,
375860,
392952,
},
["Moteur thermique"] = {
369026,
369029,
},
["[DNT] Absorb"] = {
369030,
},
["Repas rohart"] = {
369032,
},
["Activer les gardiens"] = {
369033,
369034,
369035,
},
["Boss secondaire"] = {
369037,
},
["Protection titanesque"] = {
369038,
},
["[TBD] Shield Removal"] = {
369040,
},
["[DNT] Ping Alluss"] = {
369047,
369126,
},
["Flamme chercheuse"] = {
369048,
369049,
369052,
369053,
},
["Coup incendiaire"] = {
369061,
369062,
369200,
},
["Dialogue - Decay Okay Now"] = {
369065,
},
["[DNT] Despawn Walk of Faith"] = {
369085,
},
["[DNT] Walk of Faith"] = {
369086,
369469,
},
["[DNT] Collect Pure Sample"] = {
369092,
},
["Interrompre"] = {
369101,
},
["[DNT] Destroy Yugosa's Bloody Journal Page"] = {
369104,
},
["Diffusion d’imprégnation"] = {
369106,
},
["Set Health (Random 40%-60%)"] = {
369109,
},
["Braises instables"] = {
369110,
369116,
369198,
404007,
404010,
404404,
405748,
408447,
1215371,
},
["Appel des chevaucheurs de chauve-souris"] = {
369111,
369112,
},
["[DNT] Called"] = {
369113,
},
["Sol magmatique"] = {
369117,
369118,
},
["[DNT] Pick Up Package"] = {
369124,
},
["Cible cosmétique"] = {
369127,
},
["Vents du destin"] = {
369130,
369139,
369155,
},
["Kill Count Advancement [DNT]"] = {
369131,
},
["Aura Test [DNT]"] = {
369136,
},
["Convo Starter [DNT]"] = {
369137,
373622,
},
["Rempart terrestre"] = {
369151,
369176,
407097,
407098,
},
["Voix mystérieuse"] = {
369152,
369153,
369154,
},
["[DNT] Final"] = {
369172,
},
["[DNT] Teleport Check"] = {
369173,
375100,
417265,
434234,
437209,
457449,
1231794,
1282068,
},
["[DNT] Flight Over"] = {
369174,
375219,
},
["Créer une carte au trésor"] = {
369177,
375917,
375923,
375927,
},
["Transformation de gardien"] = {
369179,
},
["Réoriginer"] = {
369181,
369182,
369189,
369190,
369191,
},
["Bannière debug"] = {
369192,
},
["Guérison de la terre"] = {
369193,
1218080,
},
["Dragonflight (Temp)"] = {
369195,
},
["Éruption de braise"] = {
369199,
1275845,
1275846,
1275851,
},
["Chronoportail vers l’avenir des Primalistes"] = {
369203,
},
["Rayon brise-planète"] = {
369207,
369208,
369210,
370132,
},
["Azeroth Starter Aura (DNT)"] = {
369231,
},
["Hurlement démoralisant"] = {
369232,
369750,
},
["Rain - Light"] = {
369237,
},
["Rage de mort"] = {
369241,
},
["Broker City Intro RP Conversation [DNT]"] = {
369252,
},
["Arbaliste de siège"] = {
369257,
369261,
369265,
369267,
369269,
407585,
412340,
412341,
412342,
412343,
},
["Relique corrompue"] = {
369258,
},
["Porter des munitions d’arbaliste"] = {
369262,
409375,
},
["Renown Level Up"] = {
369270,
},
["Équiper le Gnoll d’une lance"] = {
369274,
},
["[TEST] Summon Test Vehicle Pt. 1"] = {
369275,
},
["[TEST] Summon Test Vehicle Pt. 2"] = {
369276,
},
["Essence de l’éveil"] = {
369277,
369302,
},
["Wicked Star"] = {
369280,
},
["[DNT] Bronze Dragon Return Home START Aura"] = {
369281,
},
["Invocation d’un Dragon de bronze – IU de sort"] = {
369283,
},
["Invocation d’un Dragon de bronze – réinitialisation"] = {
369284,
},
["Bronze Dragon End Aura - Return Home START Aura"] = {
369290,
},
["Appeler un pénombraile d’obsidienne"] = {
369293,
},
["Embuscade gnolle (2e partie)"] = {
369295,
},
["Pénombraile d’obsidienne"] = {
369296,
},
["Anduin Progression Aura"] = {
369317,
369885,
},
["Summon Bronze Dragon, Reset Auras"] = {
369319,
},
["Mouton cloné"] = {
369320,
382471,
},
["Flamme d’obsidienne"] = {
369332,
},
["Périmètre de la bergerie"] = {
369333,
383172,
},
["Anims : anims MontureVolante = course"] = {
369334,
},
["Bulle de sécurité temporelle"] = {
369342,
},
["Congélation avancée"] = {
369343,
},
["Ping Sheep for Finish"] = {
369344,
},
["[DNT] Temporal Destabilizing Beam"] = {
369345,
383521,
},
["Réveiller l’esprit"] = {
369346,
},
["Invocation d’un tonneau"] = {
369354,
},
["Invocation et maintien d’un tonneau"] = {
369355,
},
["Renvoyer le tonneau"] = {
369356,
},
["[DNT] Ghostly Effect"] = {
369357,
},
["Souffle-rafale"] = {
369359,
369506,
},
["Invocation d’une brave bête"] = {
369360,
373763,
},
["Bulle quittée"] = {
369361,
373315,
},
["Sortie de la bulle temporelle"] = {
369362,
},
["Foudre primordiale"] = {
369364,
369442,
1218118,
},
["En proie à la pierre"] = {
369366,
},
["Anduin Kneel Pose [DNT]"] = {
369367,
},
["Quitter la Bulle temporelle"] = {
369369,
},
["Œil de l’infini"] = {
369375,
397565,
411165,
},
["Cape rémanente de l’Exil"] = {
369379,
369380,
},
["JAG Test Spell"] = {
369384,
},
["Channel: Work With Hammer [DNT]"] = {
369391,
376714,
},
["Vents d’Ohn’ahra"] = {
369392,
369393,
381996,
381998,
1215021,
},
["Incarnation de la tempête"] = {
369394,
},
["Channel: Lava Ball (With Pool) [DNT]"] = {
369395,
},
["Protection terrestre"] = {
369400,
375270,
375273,
375276,
451274,
},
["Poids de la responsabilité"] = {
369402,
},
["Carte au trésor : plaines d’Ohn’ahra"] = {
369403,
378946,
379035,
},
["[DNT] LOS Plane"] = {
369413,
},
["Perchoir de chasse"] = {
369414,
},
["Cristaux de ralentissement temporel"] = {
369436,
},
["Jade, présage de bonheur"] = {
369451,
},
["Lien de combat"] = {
369452,
369453,
369454,
},
["Low Health Warning for Living Flame [DNT]"] = {
369460,
369461,
},
["[DNT] Water Spout"] = {
369462,
1213440,
},
["[DNT] Kill Credit - Tart Purchased"] = {
369467,
},
["[DNT] Conversation Start Spell"] = {
369468,
1293594,
1293666,
1293667,
1293668,
1293669,
},
["Façonnage de la terre"] = {
369470,
369471,
371471,
},
["[DNT] Display Aura Spell - Wish Luck"] = {
369472,
},
["Semblance de décombres"] = {
369473,
},
["[DNT] Non Display Aura Spell"] = {
369474,
},
["[DNT] Combo Spell - Kill Credit Sootscale + Talk to Nora"] = {
369475,
},
["Amalgame de rage"] = {
369476,
},
["Taxi d’Andante – réinitialisation"] = {
369479,
},
["Bondisseuse des marais céruléenne"] = {
369480,
},
["Andante Taxi, Reset - No Teleport"] = {
369482,
},
["[DNT] Left Walk of Faith"] = {
369485,
},
["Désintégration de contre-rituel nivelé"] = {
369486,
},
["Désintégration de Dragon"] = {
369487,
},
["Invocation de taxi d’Andante, 2e partie"] = {
369489,
},
["Invocation de taxi d’Andante, 1re partie"] = {
369490,
},
["Descendre et annuler tous les changements de forme"] = {
369493,
1246763,
1271314,
},
["Imprégnation de souffle de feu"] = {
369495,
},
["Écailles d’ébène"] = {
369498,
},
["Étincelle de création"] = {
369505,
370382,
370475,
370487,
370581,
371839,
375050,
375051,
},
["Cosmetic - Chef's Hat visual for Tuskarr"] = {
369507,
},
["Parachute d’urgence d’escalade"] = {
369509,
},
["Channel: Wind to Target [DNT]"] = {
369510,
374236,
374239,
374307,
385946,
426126,
},
["Points de vie de la caravane"] = {
369513,
369522,
},
["Invocation d’un Dragon noir"] = {
369515,
369669,
385107,
},
["Contrôle runique"] = {
369517,
369518,
},
["Armure de lave"] = {
369523,
},
["Déclenchement"] = {
369524,
},
["Climber's Emergency Parachute [DNT]"] = {
369527,
},
["Invocation d’une caisse"] = {
369529,
369805,
},
["Transférer"] = {
369539,
397846,
},
["Energy Form"] = {
369540,
},
["[DNT] Totem Visuals"] = {
369542,
},
["Altération magique"] = {
369545,
},
["Sparring Aura: Attack1H/CombatAbility1HBig01 [DNT]"] = {
369547,
},
["Ajouter la toque"] = {
369551,
},
["Marqueur de la Griffe noire"] = {
369552,
369553,
369559,
},
["Sparring Aura: Attack1H [DNT]"] = {
369555,
369588,
1242739,
},
["Scène de provocation de Kurog Totem-Sinistre"] = {
369556,
},
["Sicaire de la Griffe noire"] = {
369557,
},
["Cancel Beckon Trigger Conversation"] = {
369558,
},
["Conversation Aura: Talk/Question/Flex/Salute [DNT]"] = {
369560,
},
["Voir le rituel au cratère Trombéclat"] = {
369561,
},
["CombatAbility1HBig01>CombatWound [DNT]"] = {
369562,
},
["Talk>Talk [DNT]"] = {
369566,
370694,
392943,
396217,
434092,
449083,
1236769,
},
["Invocation du véhicule volant d’Andante, 2e partie"] = {
369567,
},
["Invocation du véhicule volant d’Andante, 1re partie"] = {
369568,
},
["Véhicule volant d’Andante – réinitialisation"] = {
369569,
},
["Andante Flying Vehicle, Reset - No Teleport"] = {
369570,
},
["Consumée"] = {
369571,
369576,
389068,
},
["Flèche lourde"] = {
369572,
369573,
369582,
455242,
},
["Prêt à lancer"] = {
369578,
369836,
},
["Summon Temporal Mote Pt 2"] = {
369579,
},
["Summon Temporal Mote Pt 1"] = {
369580,
},
["Question>Yes [DNT]"] = {
369583,
434098,
457707,
},
["Question>No [DNT]"] = {
369584,
434101,
457710,
},
["Flex>Cheer [DNT]"] = {
369585,
},
["Salute>Salute [DNT]"] = {
369586,
},
["Roar>Applaud [DNT]"] = {
369587,
},
["Attack2H>CombatWound"] = {
369589,
},
["Sparring Aura: Attack2H [DNT]"] = {
369590,
},
["Summon Giant Temporal Mote Pt 2"] = {
369591,
},
["Summon Giant Temporal Mote Pt 1"] = {
369592,
},
["[DNT] Tuskarr Kid Fishing"] = {
369593,
},
["Conversation Aura: Talk/Point/Roar/Salute/Cheer [DNT]"] = {
369596,
},
["Rempart défensif"] = {
369597,
369601,
369602,
369603,
},
["Roar>Roar [DNT]"] = {
369598,
449085,
},
["Point>Talk [DNT]"] = {
369599,
434095,
449086,
},
["Cheer>Cheer [DNT]"] = {
369600,
434102,
},
["[DNT] Murloc Time Mote Ping"] = {
369604,
},
["Séisme brutal"] = {
369610,
},
["Conversation Aura: Talk/Point/Question/Showoff(FIRE) [DNT]"] = {
369612,
},
["Showoff(Fire)>Applaud [DNT]"] = {
369613,
1300545,
},
["Temporal Mote Destroy"] = {
369614,
},
["Totem sismique"] = {
369615,
369618,
369700,
382302,
382303,
382306,
},
["BVID"] = {
369616,
},
["Aura de berserk"] = {
369617,
369634,
},
["Grande déflagration à retardement"] = {
369621,
},
["Giant Temporal Mote Loot"] = {
369624,
},
["Talk>Talk (Nearest Friendly Humanoid) [DNT]"] = {
369627,
},
["Garde blessé"] = {
369629,
},
["Channel: Show-Off (Air) [DNT]"] = {
369633,
},
["Channel: Show-Off (Ice) [DNT]"] = {
369635,
},
["Showoff(Air)>Applaud [DNT]"] = {
369636,
},
["Conversation Aura: Talk/Point/Question/Showoff(AIR) [DNT]"] = {
369637,
},
["Showoff(Earth)>Applaud [DNT]"] = {
369638,
},
["Conversation Aura: Talk/Point/Question/Showoff(EARTH) [DNT]"] = {
369639,
385957,
},
["Showoff(Ice)>Applaud [DNT]"] = {
369640,
},
["Conversation Aura: Talk/Point/Question/Showoff(ICE) [DNT]"] = {
369641,
},
["Showoff(Lava)>Applaud [DNT]"] = {
369642,
},
["Conversation Aura: Talk/Point/Question/Showoff(LAVA) [DNT]"] = {
369643,
},
["Showoff(Lightning)>Applaud [DNT]"] = {
369644,
},
["Conversation Aura: Talk/Point/Question/Showoff(STORM) [DNT]"] = {
369645,
},
["Showoff(Water)>Applaud [DNT]"] = {
369646,
},
["Conversation Aura: Talk/Point/Question/Showoff(WATER) [DNT]"] = {
369647,
},
["Hurlemors"] = {
369666,
},
["Bouclier à ricochets"] = {
369677,
},
["Traînée de lave"] = {
369685,
369688,
369690,
369710,
385261,
400957,
400958,
456626,
458790,
458793,
},
["Channel: Hold Oar [DNT]"] = {
369689,
},
["[DNT] Jormungar carrying Beaver"] = {
369693,
},
["[DNT] Ping Prey"] = {
369698,
},
["[DNT] Ride Jormungar"] = {
369699,
},
["Peur de mouton"] = {
369701,
369702,
370096,
},
["Question>Exclamation [DNT]"] = {
369704,
457712,
},
["Talk>Exclamation [DNT]"] = {
369705,
457713,
},
["Conversation Aura: Talk/Question/Exclamation [DNT]"] = {
369706,
457704,
},
["Potion d’expérience"] = {
369707,
},
["Arcane Image: Furbolg [DNT]"] = {
369711,
},
["Create Temporal Mote Pt 2 - Create"] = {
369715,
},
["Create Temporal Mote Pt 1 - AICast"] = {
369716,
},
["Invocation d’un Dragon"] = {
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
["[DNT] Jormungar Eating"] = {
369718,
},
["Avance rapide"] = {
369720,
375521,
409039,
409040,
409837,
435474,
},
["Flamme vivante de Zara"] = {
369721,
},
["Extraction de chronocristal"] = {
369722,
},
["Jeune dragonnet d’onyx orné de joyaux"] = {
369723,
374514,
},
["Read Floating Reliquary Book [DNT]"] = {
369726,
},
["Connexion dracthyr"] = {
369728,
},
["Connexion dracthyr : invisibilité"] = {
369729,
},
["Maintien de Dervichane"] = {
369731,
},
["Generic Ping 01"] = {
369732,
},
["Maintien de Dervichane – nettoyage"] = {
369734,
},
["Activation d’objet - Ouvrir"] = {
369739,
},
["Activation d’objet - Fermer"] = {
369741,
},
["Éveil, Dracthyr, abandon de quête"] = {
369744,
},
["Protection oculaire"] = {
369745,
370622,
},
["Imprégnation statique renouvelée"] = {
369752,
369800,
},
["Placer le cristal"] = {
369755,
369798,
371553,
},
["Teleport to Docks (2s Delay) [DNT]"] = {
369757,
385033,
385649,
386085,
386503,
387209,
387419,
407765,
420682,
421181,
447159,
449633,
449635,
465550,
465553,
1249977,
1290056,
},
["The War Creche - Upper Floor"] = {
369772,
},
["Fragment de pierre de vœu"] = {
369773,
},
["[DNT] Laura Training Timeline"] = {
369778,
},
["Forge d’obsidienne"] = {
369783,
371235,
},
["Pierre de vœu d’obsidienne"] = {
369785,
370043,
378834,
},
["Ping - Boss Victims"] = {
369793,
369795,
},
["Pillage de fournitures"] = {
369796,
},
["Usure statique"] = {
369801,
},
["Channel: Arcane (MagReadySpellCast) [DNT]"] = {
369812,
},
["Flammes vengeresses"] = {
369813,
369815,
},
["Long filet polyvalent"] = {
369814,
369816,
},
["Attention : glisse"] = {
369820,
},
["Invocation d’un essaim d’éclatés"] = {
369829,
},
["Transporter avec le Dragon noir"] = {
369832,
369833,
369837,
376334,
376335,
},
["Channel: Frost [DNT]"] = {
369834,
},
["Rendre les fournitures"] = {
369838,
},
["Channel: Frost to Target [DNT]"] = {
369839,
},
["Channel: Frost from Target [DNT]"] = {
369840,
},
["Lost Soul Tracker [DNT]"] = {
369843,
},
["Flammes avivées"] = {
369846,
405874,
411288,
411299,
},
["Souffle de feu terminé"] = {
369847,
},
["Channel: Scroll Ritual (Frost) [DNT]"] = {
369850,
},
["Dans l’attente d’un soigneur"] = {
369851,
},
["Channel: Blizzard [DNT]"] = {
369858,
},
["Meute grondante"] = {
369859,
},
["Attaque de chaloupe !"] = {
369861,
375072,
375074,
375075,
375076,
375092,
375208,
375313,
375322,
375887,
375924,
396216,
},
["Angry Outburst - anim kit [DNT]"] = {
369862,
},
["Blast"] = {
369863,
},
["Modification de vitesse de monture : monture terrestre/aquatique épique"] = {
369869,
},
["Befouled Barrier Success [DNT]"] = {
369871,
},
["Modification de vitesse de monture : monture terrestre/aquatique standard"] = {
369872,
},
["Transport de flotteurs en défense"] = {
369874,
},
["Frappe coordonnée"] = {
369875,
},
["Shiverweb Queen Death [DNT]"] = {
369886,
},
["[DNT] Tusk Outriggers on Ground"] = {
369888,
},
["Visibilité 1"] = {
369895,
},
["Accrochage"] = {
369899,
369915,
},
["Piège de lave"] = {
369900,
369946,
},
["Portail : Lune-d’Argent"] = {
369902,
438381,
1224058,
1225676,
1248490,
1259194,
1259200,
},
["[DNT] Placed Tusk Outriggers"] = {
369905,
},
["Nexus de puissance"] = {
369908,
},
["Serres allongées"] = {
369909,
},
["Convergence naturelle"] = {
369913,
},
["[DNT] Open Dog Cage"] = {
369918,
},
["Lancement de l’éveil, Dracthyr"] = {
369919,
},
["Bec brûlé"] = {
369925,
},
["Grungir Escapes [DNT]"] = {
369926,
},
["[DNT] Cypher Guardian Send Event Despawn Wall"] = {
369929,
369934,
},
["[DNT] Cypher Guardian Ensure Cyphers Exist"] = {
369930,
369933,
},
["Exposed Core"] = {
369931,
},
["[DNT] Have Goop"] = {
369937,
369940,
},
["[DNT] Gleamfish Aura"] = {
369944,
},
["Invoquer un gardien"] = {
369948,
},
["Piétinement broussailleux"] = {
369951,
},
["Visual Cleanup"] = {
369952,
419558,
},
["[DNT] Ghostly Awakening"] = {
369955,
},
["Relic Keeper"] = {
369964,
370017,
},
["Récupération du collier"] = {
369967,
370760,
},
["Course en cours"] = {
369968,
381455,
382177,
382488,
386383,
387551,
387797,
395101,
395124,
395126,
395127,
395128,
395698,
395701,
395702,
398031,
400188,
400197,
},
["Cosmetic - Reciting a Spell - Arcane"] = {
369969,
},
["[DND] No Costume"] = {
369970,
},
["Rune of Compulsion [DNT]"] = {
369975,
369976,
369979,
370535,
},
["Médecine ornithologique"] = {
369991,
},
["Fureur naine"] = {
369993,
369994,
369995,
375069,
381962,
},
["Lancer de charbon"] = {
370002,
1257945,
1257946,
1282650,
1282651,
},
["Compagnon shikaar"] = {
370006,
},
["Redémarrer la course"] = {
370007,
471915,
},
["Claque-lave"] = {
370009,
370010,
370011,
370012,
370013,
458669,
},
["Faveur d‘Al’dalil"] = {
370015,
370016,
},
["Lapisagos tué"] = {
370020,
370022,
},
["Étouffement"] = {
370021,
370610,
400226,
410814,
1294487,
1302703,
1307465,
},
["[DNT] Ancestor RP Kill Credit"] = {
370029,
},
["Toxine hurlevol"] = {
370035,
},
["[DNT] Red Mist"] = {
370038,
},
["Transport d’une pile de livres"] = {
370041,
1271439,
},
["Intro de Lapisagos"] = {
370046,
370064,
},
["Stun"] = {
370052,
},
["Goutte de magma"] = {
370054,
370055,
370056,
412693,
412694,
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
["[DNT] FF3300 Part - Bolts"] = {
370061,
},
["Aura: Carried by Proto-Whelps [DNT]"] = {
370063,
},
["[DNT] Challenge Blacktalon"] = {
370065,
},
["Lost Soul Grace Period Aura [DNT]"] = {
370068,
},
["\"Lapisagoz\" OnAbandon"] = {
370069,
},
["Lapisagoz Dead Phase"] = {
370070,
},
["Coup caudal"] = {
370073,
392304,
392306,
1237932,
},
["Fouilles lucratives"] = {
370090,
370304,
370306,
},
["Athlète des sports de ballon"] = {
370095,
},
["Assembler les morceaux"] = {
370098,
},
["Repositionnement de l’ancrage"] = {
370103,
370107,
},
["Invocation de Kodethi"] = {
370111,
},
["Maintien de Kodethi"] = {
370112,
},
["[DNT] Barrel on Back"] = {
370117,
},
["[DNT] Summon Ice Spiders!"] = {
370119,
},
["[DND] JZB Aura Cancel Test"] = {
370120,
},
["[DNT] Screechflight Harpy Egg Carry (With Hands)"] = {
370123,
},
["Remove Stick"] = {
370125,
},
["Alexstrasza"] = {
370126,
},
["[DNT] Red Fur Backpack"] = {
370127,
},
["Bouclier pâle"] = {
370136,
},
["Appel de salamandre"] = {
370139,
388975,
},
["Barrage de vent"] = {
370140,
391299,
391300,
391301,
},
["Arrachage de plumes"] = {
370150,
388594,
},
["Pierre ancienne"] = {
370152,
},
["Invocation d’un crache-vapeur"] = {
370155,
},
["[DND] Refresh Max Energy"] = {
370157,
},
["Anduin Cleanup [DNT]"] = {
370158,
},
["Cancel Blasphemy [DNT]"] = {
370161,
},
["[DNT] Spirit of Water"] = {
370163,
},
["[DNT] Wind Spirit Visual"] = {
370164,
},
["Jeter « l’œuf »"] = {
370167,
},
["[DNT] Screechflight Saucier - Send Event"] = {
370174,
},
["[DNT] Ruriq carrying Blessing"] = {
370177,
},
["[DNT] Toss the Egg - Aura"] = {
370178,
},
["[Test de Daon]Entraînement au combat ultime"] = {
370183,
},
["[DNT] Summon Gorloc Historian"] = {
370184,
},
["Column Collision (DNT)"] = {
370186,
},
["Retreat to Mid"] = {
370193,
},
["[DNT] Death Rage"] = {
370194,
},
["[DNT] Collect Screechflight Pendant"] = {
370195,
},
["[DNT] Throw Screechflight Necklace"] = {
370196,
},
["[DNT] Kill Credit - Screechflight Pendant Active"] = {
370197,
},
["Vague de vent"] = {
370198,
},
["[DNT] Cancel - Screechflight Disguises"] = {
370199,
},
["[DNT] Re-Cast On Player - Screechflight Cursewive Disguise"] = {
370203,
},
["Placement des os"] = {
370206,
370227,
374798,
},
["Vortex de magma"] = {
370208,
370212,
377963,
},
["[DNT] Gorloc Historian - Create Items"] = {
370213,
},
["[DNT] Cancel Client Scene"] = {
370215,
377818,
377855,
377976,
},
["Lancer de parachute"] = {
370219,
374817,
},
["Combat Detector{DNT}"] = {
370220,
370221,
},
["[Test de Daon]Pierre de combat d’entraînement bestiale"] = {
370240,
},
["[Test de Daon]Pierre de combat élémentaire immaculée"] = {
370241,
},
["Cosmetic Race Flag Overhead"] = {
370243,
370394,
},
["Potion ratée"] = {
370245,
370248,
370250,
370365,
370366,
371207,
371216,
371222,
},
["Conversation scénique 0001 JdR"] = {
370258,
471741,
471750,
},
["Stalagmite perforante"] = {
370259,
},
["Ping - Comment"] = {
370261,
375278,
},
["Besoin de soins"] = {
370264,
370265,
},
["Sindragosa Appears Cosmetic"] = {
370267,
},
["Balises"] = {
370271,
},
["Orpaillage au lance-flammes"] = {
370274,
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
["[DND] Cancel Zoom"] = {
370280,
},
["[DND] Zoom 10"] = {
370281,
},
["[DNT] Curious Chest Found!"] = {
370282,
},
["DND Aura Test"] = {
370284,
},
["[DNT] Screechflight Harpy Egg Carry (With Feet)"] = {
370285,
},
["Kill Credit + Conversation Test"] = {
370286,
},
["Piège hurlevol"] = {
370302,
},
["Armée en déclin"] = {
370305,
370328,
370416,
370461,
370502,
386247,
386248,
386266,
},
["Armée de flammes"] = {
370307,
},
["[DNT] Death Prevention"] = {
370313,
},
["[RTC] Flashes"] = {
370314,
370315,
370317,
},
["Training Conversation"] = {
370316,
},
["[DNT]Gazebo Junk Spell Visual Effect"] = {
370319,
},
["Sort d’entraînement amélioré de Vexagos"] = {
370321,
},
["Fire Breath Training Phase"] = {
370323,
},
["Aide de Basilton"] = {
370324,
},
["Sort super secret de Vexagos"] = {
370325,
},
["Danse murloc"] = {
370327,
},
["Expédition du Dracaret"] = {
370340,
},
["Arrivée d’Ardenthal"] = {
370345,
370350,
},
["Mangeur d’âmes du gladiateur éternel ou de la gladiatrice éternelle"] = {
370346,
},
["[DNT] Screechflight Butcher Swing"] = {
370351,
},
["Téléportation vers les jardins d’Émeraude"] = {
370352,
},
["Maillage imprégné d’éphémères"] = {
370353,
},
["Tribut aux Éclairés"] = {
370356,
},
["Rune of Compulsion Lockout{DNT}"] = {
370358,
},
["Rêve d’émeraude"] = {
370368,
371268,
371269,
373032,
375232,
},
["[DNT] Cancel Emerald Dream"] = {
370369,
371271,
375601,
},
["Cosmetic - Guard Torch Aura"] = {
370373,
},
["Potion apaisante"] = {
370374,
370376,
370405,
371247,
371248,
371249,
371502,
},
["[DNT] Hold Tuskarr Child"] = {
370379,
},
["Most NPCs Dead - Give Kill Credit"] = {
370381,
},
["Outils"] = {
370384,
},
["Cueillir en vol"] = {
370388,
383869,
383870,
383897,
383898,
393580,
416828,
},
["Line Spacer"] = {
370392,
},
["Jouer Veille silencieuse"] = {
370393,
},
["Inscription à la course"] = {
370396,
372229,
386210,
386327,
},
["Contrôleur de course"] = {
370398,
372243,
386207,
386330,
},
["Protection contre Étoile malfaisante"] = {
370400,
},
["Transformation de Khadgar"] = {
370401,
},
["[DNT] Start"] = {
370402,
374102,
374165,
375025,
375598,
400220,
407338,
413817,
414081,
414083,
414085,
414088,
416803,
416805,
418105,
422828,
424864,
},
["[DNT] Play"] = {
370403,
383478,
456451,
456452,
456580,
456581,
457882,
463599,
1215212,
1215847,
1215931,
1223328,
1225462,
1233278,
1241923,
1241924,
1266736,
1271954,
1271957,
1271962,
},
["Imprégnation fatidique : Étincelle de création"] = {
370404,
},
["Blasphemy Grace Period Aura [DNT]"] = {
370407,
},
["Channel: Hold Camera [DNT]"] = {
370411,
},
["Channel: Hold Camera (Track Target)  [DNT]"] = {
370413,
400339,
412877,
},
["Fixe la vitesse"] = {
370414,
},
["[DNT] Kill Credit: Cast a Spell"] = {
370422,
},
["Splendide"] = {
370425,
},
["Vous avez caressé le chien"] = {
370428,
},
["JdR Bulle de dialogue de Jaina"] = {
370429,
},
["Décompte de familier ellam"] = {
370430,
},
["Collapsing Army Trigger"] = {
370432,
397578,
},
["Camaraderie"] = {
370433,
},
["Flasque d’œil de cyclone"] = {
370438,
371354,
},
["Dites quelque chose !"] = {
370442,
},
["Aura of Training"] = {
370447,
},
["Aura of Aura Invisibility"] = {
370449,
},
["[DNT] Kill Credit: Cast a Spell and Conversation"] = {
370450,
},
["Flasque d’air immobile"] = {
370453,
371204,
},
["Flasque de préservation gelée"] = {
370456,
370653,
370661,
370662,
371036,
},
["Flasque glacée de rage corruptrice"] = {
370457,
374000,
},
["Flasque d’isolation chargée"] = {
370460,
371385,
371386,
371387,
384713,
},
["Flasque de fureur glaciale"] = {
370462,
373257,
374241,
},
["Flasque de renforcement statique"] = {
370463,
370652,
},
["Flasque de polyvalence tiède"] = {
370465,
371172,
},
["Terre sismique"] = {
370467,
},
["Teleport: Tazavesh"] = {
370469,
},
["Pilier"] = {
370470,
371053,
371154,
},
["Exhumer le trésor"] = {
370471,
},
["Flasque d’adresse gazéifiée"] = {
370472,
371458,
393700,
393712,
393713,
395803,
},
["Flasque de finesse fumante"] = {
370473,
371457,
393717,
393719,
393721,
395805,
},
["Crochetage magique"] = {
370474,
},
["Flasque d’empressement chargée"] = {
370476,
371186,
},
["Téléportation vers Hurlevent (Valdrakken)"] = {
370477,
},
["Potion de fatalité gelée"] = {
370478,
371644,
371646,
371651,
371653,
},
["Flasque de perception cristalline"] = {
370483,
371454,
393714,
393715,
393716,
395804,
},
["[DNT] Bluefeather Egg Vehicle, Reset"] = {
370484,
},
["[DNT] Enormous Bluefeather \"Egg\", Spawn Vehicle"] = {
370485,
},
["[DNT] Enormous Bluefeather \"Egg\", Vehicle UI"] = {
370489,
},
["[DNT]Kill Credit Spell - Lord Basilton - Apply Aura"] = {
370491,
},
["Téléportation vers Orgrimmar (Valdrakken)"] = {
370493,
},
["Portail vers Valdrakken"] = {
370499,
393589,
393590,
429321,
},
["Ellam Ping"] = {
370500,
},
["[DNT] Killed by Frost"] = {
370503,
384070,
},
["Flasque de chaos élémentaire"] = {
370504,
371339,
},
["Heaume-bulle"] = {
370506,
},
["Sabellian"] = {
370509,
},
["Potion de soins rafraîchissante"] = {
370511,
370539,
},
["Putrescence en bouteille"] = {
370521,
371991,
371993,
372046,
},
["Potion de focalisation gelée"] = {
370524,
371033,
},
["Potion de clarté glacée"] = {
370525,
371052,
371149,
371151,
371152,
},
["Potion de vitalité flétrissante"] = {
370528,
371039,
371850,
},
["Agent de canalisation neurale résiduel"] = {
370533,
371622,
371638,
},
["Suspension de spores délicate"] = {
370536,
371055,
},
["Crochetage arcanique"] = {
370542,
370680,
370681,
},
["Potion élémentaire de puissance ultime"] = {
370543,
371028,
},
["Potion de mana gazéifiée"] = {
370547,
370607,
},
["[DNT]Remove Lord Basilton's Aura"] = {
370549,
},
["Potion élémentaire de puissance"] = {
370551,
371024,
},
["Potion du zéphyr assourdi"] = {
370556,
371125,
371133,
371134,
},
["Potion de bourrasques"] = {
370558,
371164,
371166,
371167,
},
["Potion de révélation choquante"] = {
370561,
},
["Livraison de quête"] = {
370565,
},
["[DNT] Side 10 - Pt 4 - Ping Wave Controller"] = {
370566,
},
["Terre amplifiée"] = {
370567,
},
["Bouchons d’oreilles de sérénité concentrée"] = {
370568,
},
["Gardeterre vivant"] = {
370574,
},
["Présence élémentaire"] = {
370584,
},
["Fidèle d’Élune"] = {
370586,
370588,
370602,
},
["Spawn Thorny Trapper"] = {
370587,
},
["Apparition de trappeur épineux"] = {
370593,
370782,
371326,
},
["Assaut ravageur"] = {
370594,
371562,
},
["[DNT] Guardians On Dummy Aura"] = {
370599,
},
["[DNT] Cancel Aura - Guardians On Dummy Aura"] = {
370600,
},
["Jeter l’œuf dans la marmite"] = {
370601,
},
["Channel: Carry Crate on Shoulder (Explorer 01/02) [DNT]"] = {
370606,
},
["Channel: Carry Barrel (Explorer 01) [DNT]"] = {
370611,
},
["Read Magical Tome(01) [DNT]"] = {
370614,
},
["Frappe en fusion"] = {
370615,
412928,
412963,
412995,
413011,
427432,
},
["Lancer la tourte"] = {
370616,
370937,
},
["Arcane Image Illusion Effect [DNT]"] = {
370617,
},
["Cancel Remorseless Winter [DNT]"] = {
370619,
},
["Faucon-pérégrin émeraude insaisissable"] = {
370620,
},
["Cohésion élémentaire"] = {
370623,
370624,
370625,
370629,
370632,
370643,
},
["Gaz âcres"] = {
370633,
370636,
},
["Trait épineux"] = {
370635,
370639,
},
["Syncope"] = {
370638,
370641,
400224,
400225,
410812,
410813,
},
["Marque ardente"] = {
370640,
370642,
370658,
370659,
373053,
422589,
},
["Miroir ardent"] = {
370644,
},
["Gaz nocifs"] = {
370645,
410816,
},
["Flux de lave"] = {
370648,
370649,
416232,
426992,
426993,
426997,
426998,
1273485,
},
["[DNT] Test Spell - Positioner Documentation"] = {
370651,
},
["Magical Excavation(01) [DNT]"] = {
370655,
},
["Contention"] = {
370656,
1259245,
},
["Émergence de poussière"] = {
370664,
377493,
},
["Chaudron de potion de puissance"] = {
370668,
371513,
371515,
371518,
371519,
371520,
371521,
},
["10.0 Alchemy Recipe Template (DNT)"] = {
370669,
},
["Aura de nettoyage"] = {
370670,
},
["Chaudron de potion de puissance ultime"] = {
370672,
371588,
371608,
371613,
},
["Chaudron des Pookas"] = {
370673,
371711,
371712,
371713,
},
["[DNT] Screechflight Sauciere Disguise"] = {
370674,
},
["Pierre d’alchimiste de soutien"] = {
370676,
372134,
375844,
},
["Pierre d’alchimiste empressée"] = {
370677,
375626,
396047,
},
["Ensemble : dévouement des chevaliers et chevalières de sang"] = {
370686,
},
["Détecteur de métaux de l’expédition"] = {
370687,
},
["Admin"] = {
370689,
},
["« Assaisonner » la nourriture de la matriarche"] = {
370691,
},
["Conversation Aura: Talk/Point/Question/Yes/No/Cry/Cheer [DNT]"] = {
370693,
},
["Attraper une loutre"] = {
370698,
},
["Question>Cry [DNT]"] = {
370699,
},
["Magical Showoff(01) [DNT]"] = {
370702,
},
["Transmutation : feu éveillé"] = {
370707,
},
["Transmutation : givre éveillé"] = {
370708,
},
["Transmutation : terre éveillée"] = {
370710,
},
["Transmutation : air éveillé"] = {
370711,
},
["Transmutation : putréfaction des éléments"] = {
370714,
},
["Transmutation : ordre aux éléments"] = {
370715,
},
["Convergence primordiale"] = {
370717,
},
["Omnium Draconis"] = {
370722,
},
["Encens de sagacité"] = {
370723,
371233,
371234,
371241,
371250,
371282,
371283,
},
["Encens soporifique"] = {
370724,
371239,
371299,
371301,
},
["Encens d’exultation"] = {
370725,
371463,
371467,
371493,
371494,
371497,
371499,
371500,
},
["Encens de ferveur"] = {
370728,
371496,
},
["Draconium fluidique stable"] = {
370729,
},
["Sel de couvée"] = {
370730,
},
["Huile tord-flammes"] = {
370731,
},
["Amélioration de potion d’agitation"] = {
370732,
},
["Ornementation de flasque réactive"] = {
370733,
},
["Clairvoyance illustre"] = {
370735,
375166,
376699,
376700,
382381,
391202,
391781,
391782,
},
["Otter Ping Self"] = {
370736,
370737,
370769,
},
["Inhibiteur d’absorption de potion"] = {
370738,
371700,
},
["Expérimentation avec potion de base"] = {
370743,
},
["Expérimentation avec potion avancée"] = {
370745,
},
["Expérimentation avec flasque de base"] = {
370746,
},
["Expérimentation avec flasque avancée"] = {
370747,
},
["Recyclage de décoctions"] = {
370748,
},
["Dissection…"] = {
370752,
372484,
},
["Whelp Cosmetic"] = {
370756,
},
["Channel: Green [DNT]"] = {
370758,
},
["[DNT] Release the Hounds Kill Credit"] = {
370762,
},
["Rupture cristalline"] = {
370766,
},
["Planeur côtier rohart"] = {
370770,
},
["Renforcement statique"] = {
370772,
},
["Renforcement mobile"] = {
370773,
},
["Channel: Wind [DNT]"] = {
370774,
},
["Wind Missile to Target [DNT]"] = {
370775,
},
["[DNT] Kill Credit - Side 10 - Spawn Matriarch"] = {
370776,
},
["[DNT] Kill Credit - Side 10 - Sauce Egg"] = {
370777,
},
["Ramassage prudent"] = {
370778,
},
["Channel: Wind Missile to Target [DNT]"] = {
370779,
},
["Élevage de phénix"] = {
370784,
},
["[DNT] Mirror Image Cast Visual"] = {
370786,
},
["Givrefeu instable"] = {
370788,
},
["Focus scintillant"] = {
370792,
},
["[DNT] Apply Override Shimmering Focus"] = {
370793,
},
["Étincelle de givre rémanente"] = {
370794,
},
["[DNT] Toss the Egg - To Player"] = {
370795,
},
["[DNT] Chef Self Knockback"] = {
370797,
},
["Injured Cub - AIcast [DNT]"] = {
370799,
},
["Vider le coffre"] = {
370800,
370804,
370882,
370883,
},
["Saisir avec force"] = {
370801,
},
["[DNT] Hold Logs"] = {
370802,
},
["Jouer « Le don de la reine »"] = {
370805,
},
["Révélation choquante"] = {
370816,
370817,
431444,
},
["Ensemble : costume des forestiers et forestières-sombres"] = {
370822,
},
["Talk>Laugh [DNT]"] = {
370824,
371814,
},
["Laugh>Laugh [DNT]"] = {
370825,
},
["Death Plane Safety Aura (DNT)"] = {
370826,
},
["Roar>Cower [DNT]"] = {
370827,
},
["Conversation Aura: Talk/Laugh/Roar/Cower [DNT]"] = {
370828,
},
["Brasier enveloppant"] = {
370837,
},
["Invocation d’une loutre"] = {
370838,
},
["Montée de puissance"] = {
370839,
376850,
},
["Cosmétique – transport de caisse"] = {
370841,
},
["Domination du tisse-sort"] = {
370845,
},
["Dissecting Conversation [DNT]"] = {
370846,
},
["Cosmetic Death Animation (DNT) (OJF)"] = {
370847,
},
["Cargaison de Shari"] = {
370848,
},
["Cosmétique – étourdissement (2 s), pas de tourbillon au-dessus de la tête"] = {
370849,
},
["Column Collision Ejector (DNT)"] = {
370850,
},
["Mats Test Open Object"] = {
370855,
},
["Mats Test Close Object"] = {
370856,
},
["Heartbeat Test For All Enemies Killed"] = {
370857,
},
["Annulation d’invocation de loutre"] = {
370860,
},
["Saturation arcanique"] = {
370861,
370862,
},
["[DNT] Gorloc Stolen Supplies - 1 box"] = {
370865,
},
["Spawn Chains [DNT]"] = {
370866,
},
["Iridescence"] = {
370867,
},
["Transformation scénique 0001 JdR"] = {
370875,
},
["Gelée éveillée"] = {
370880,
},
["Consommer les clés"] = {
370884,
},
["Channel: Read Dragon Book (SitGround) [DNT]"] = {
370885,
},
["Floraison abondante"] = {
370886,
429215,
},
["Embraise"] = {
370887,
},
["Gardiens jumeaux"] = {
370888,
370889,
},
["Restoration [DNT]"] = {
370890,
370896,
370914,
},
["[DNT] Gorloc Stolen Supplies - 3 Boxes"] = {
370894,
374235,
},
["Poumons lacérés"] = {
370895,
},
["[DNT] Gorloc Stolen Supplies - Pick One"] = {
370899,
},
["[DNT] Empty Cast"] = {
370900,
},
["Victime d’un piège"] = {
370902,
372781,
372782,
383780,
383837,
383839,
383841,
383842,
383868,
384057,
429498,
453319,
453320,
453321,
453355,
1216466,
},
["Survole !"] = {
370906,
},
["Cosmetic - Fish"] = {
370907,
370974,
},
["Triple toxine"] = {
370908,
370920,
},
["Fuite d’élémentaire grossièrement lié"] = {
370918,
},
["[DNT] Abandon Quest - Destroy Item, Cancel Auras"] = {
370932,
},
["[DNT] Unused Tyrannikus Fight Animation"] = {
370945,
},
["Plant transform [DNT]"] = {
370959,
},
["Communion d’émeraude"] = {
370960,
370984,
},
["[PH] Teleport to Seat of the Aspects"] = {
370972,
},
["Portail vers la travée d’Azur"] = {
370975,
386387,
400477,
474465,
},
["Déguisement gnoll"] = {
370981,
371170,
371320,
},
["[DNT] Gorloc Shells - On Back"] = {
370983,
},
["Vitesse de course de Dragons"] = {
370985,
370986,
370987,
370988,
370989,
370990,
371188,
371189,
371190,
371191,
371192,
371193,
},
["Dragonspawn Cast While Moving, Bronze [DNT]"] = {
370995,
},
["RONQ - Test - ScreenEffect"] = {
370996,
},
["Hit By Banana [DNT]"] = {
370997,
},
["Carabine de Maddy"] = {
371000,
},
["Catastrophe récente"] = {
371001,
433066,
},
["Commencer à pêcher"] = {
371004,
},
["Test Nova"] = {
371012,
},
["[DNT] Summon Gnoll Scent Cloud"] = {
371014,
},
["Trône d’Obsidienne"] = {
371026,
376397,
},
["Imprégnation d’arbre d’émeraude"] = {
371027,
},
["Kill Credit + Convo Start [DNT]"] = {
371030,
},
["Terreur des cieux"] = {
371032,
372245,
},
["[DNT]Sand Pile Spell Effect"] = {
371035,
},
["Agression cinglante"] = {
371038,
},
["Extraction de liane terminée"] = {
371040,
},
["Antitoxine"] = {
371045,
375865,
400751,
407187,
438357,
441887,
},
["Élixir magique pour péon sujet à la cinétose"] = {
371050,
371051,
},
["Araignée de glace"] = {
371066,
},
["[DNT] Harleen Taxi, Reset"] = {
371067,
},
["[DNT] Summon Harleen's Taxi Pt. 1"] = {
371069,
371155,
},
["Décomposition de l’intérieur"] = {
371070,
},
["[DNT] Summon Harleen's Taxi Pt. 2"] = {
371071,
},
["Terminer les quêtes des Rouges-Pins (phase 2)"] = {
371073,
},
["Récupérer une chevalière à corne"] = {
371074,
371089,
375867,
375869,
},
["Cave Exit Conversation"] = {
371080,
},
["L’auto-planeur de Sarcasiffle"] = {
371083,
},
["Spawn Muck Elemental [DNT]"] = {
371086,
},
["Spores revitalisantes"] = {
371087,
},
["Create Gnawbone Armaments [DNT]"] = {
371088,
},
["Citadelle d’Obsidienne"] = {
371094,
372607,
},
["[DNT] Harleen Taxi, Eject"] = {
371099,
},
["Déguisement hurlevol im-BEC-able v2"] = {
371103,
},
["Trempage de l’œuf dans le ragoût"] = {
371111,
371284,
371285,
},
["[DNT] Pesca's Protection - Summon"] = {
371117,
},
["[DNT] Forcecast Summon 1"] = {
371118,
},
["Bouclier disponible"] = {
371126,
},
["Activer le bouclier"] = {
371127,
},
["Invocation de lianes"] = {
371129,
},
["Suivi de balise"] = {
371135,
371136,
371137,
371138,
401095,
404835,
404836,
455912,
456273,
456673,
456675,
456676,
457198,
457199,
457200,
457201,
457202,
457203,
457204,
457205,
457206,
457207,
457208,
457209,
457210,
457211,
457212,
457213,
457215,
457216,
457217,
457218,
457219,
457220,
457221,
457222,
457223,
457224,
457225,
457226,
457227,
457228,
457229,
457230,
457231,
457232,
457233,
457234,
457235,
457237,
457238,
457239,
457240,
457241,
457242,
457243,
457244,
457245,
457246,
457247,
457248,
457249,
457250,
457251,
457252,
457253,
457254,
457255,
458218,
458222,
458223,
458224,
458225,
473920,
473930,
473931,
473932,
1216727,
1216728,
1216730,
1216732,
1235183,
1248085,
1270975,
1270979,
1271110,
1271113,
1271115,
1271118,
1271120,
1271122,
1271123,
1271133,
1271140,
1271143,
1271148,
1271157,
1271165,
1271166,
1271167,
1271170,
1271174,
1271175,
1271176,
1271178,
1271179,
1271181,
1271182,
1271183,
1271185,
1271186,
1271187,
1271188,
1297189,
1297212,
1297218,
1297219,
1297221,
1297222,
1298345,
1300059,
1313826,
1313831,
1313868,
1313873,
1313876,
1313878,
1313879,
1313880,
1313881,
1313882,
1313883,
1313884,
1313885,
1313886,
1313887,
1313888,
1313889,
1313890,
1313891,
1313893,
1313894,
1313895,
1313898,
1313899,
1313900,
1313901,
1313902,
1313903,
1313904,
1313905,
1313911,
1313913,
1313914,
1313915,
1313916,
1313917,
1313919,
1313920,
1313921,
1313922,
1313954,
1313955,
1313956,
1320592,
},
["Teleport (Cosmetic)"] = {
371139,
},
["Disparition du Kirin Tor"] = {
371142,
},
["Whirling Updraft [DNT]"] = {
371143,
442491,
},
["Lance rohart"] = {
371144,
},
["Entreprendre les quêtes des Rouges-Pins (phase 2)"] = {
371145,
},
["Vine Aura"] = {
371153,
},
["[DNT] Summon Harleen's Taxi Down Pt. 2 - Summon Taxi"] = {
371156,
},
["Tocant"] = {
371157,
},
["[DNT] Kill Credit 100yd"] = {
371162,
},
["Training - Kill Credit Spell"] = {
371165,
},
["Channel: Sleep Zzz (With Aggro Change) - Head (Scale 4,  Down 1)"] = {
371171,
},
["[DNT] Tseg's Tenacity - Summon"] = {
371174,
},
["[DNT] Ping Summon Dog"] = {
371175,
},
["Magmammouth souterrain"] = {
371176,
},
["[DNT] - Zephyr's Zeal - Summon"] = {
371177,
},
["Zèle de Zéphyr"] = {
371178,
},
["Fraternité de Fogl"] = {
371179,
},
["[DNT] Fogl's Friendship - Summon"] = {
371180,
},
["[DNT] Elaichi's Exaltation - Summon"] = {
371181,
},
["Exaltation d’Elaïchi"] = {
371182,
},
["Flamme de commandement"] = {
371185,
},
["Whirling Updraft Visual [DNT]"] = {
371195,
},
["Test Set - Dracthyr Quest B"] = {
371196,
},
["Disparition de pilier terrestre"] = {
371198,
},
["Bise déferlante"] = {
371213,
373700,
},
["[DNT] Harpy Chef Hat - Visual"] = {
371217,
},
["Fonte de draconium"] = {
371224,
},
["Fonte de sérévite"] = {
371225,
},
["Émetteur de reconfiguration"] = {
371226,
371254,
371273,
371275,
371697,
371840,
372629,
373233,
},
["[DNT] Transfer"] = {
371227,
371229,
},
["Furie à huit pattes"] = {
371230,
372497,
372501,
374406,
},
["Présence prédatrice"] = {
371238,
381901,
412583,
},
["Peur prédatrice"] = {
371240,
381900,
412582,
},
["Écritoire"] = {
371242,
453737,
467400,
},
["Tyler's Placeholder Aura (DNT)"] = {
371246,
},
["Préservation gelée"] = {
371251,
},
["[DNT] Harpy - Side 10 - Abandon Spell"] = {
371252,
},
["Préservation brisée"] = {
371253,
},
["[DNT] Glider Down - Aura"] = {
371256,
},
["Souffle de rénovation"] = {
371257,
381923,
},
["Catalyseur onirique"] = {
371258,
},
["Corrupting Rage (OLD DNT)"] = {
371259,
},
["Iced Phial of Corrupting Rage (OLD DNT)"] = {
371260,
},
["Tuer le boss automate"] = {
371261,
},
["Start Training Conversation"] = {
371263,
},
["Cancel Aura, self [DNT]"] = {
371265,
},
["Crystal King (DND)"] = {
371266,
372574,
372589,
},
["Cast Training Aura"] = {
371267,
},
["Raid fatidique"] = {
371278,
},
["Bouteille d’eau de mer saumâtre"] = {
371279,
371323,
},
["Marchandises crin-de-mer"] = {
371281,
},
["Azure Archives Force Reaction (DNT)"] = {
371288,
380484,
},
["Ramassage du butin…"] = {
371292,
},
["Changement de nom de l’assemblage réparé"] = {
371293,
},
["Changement de nom de l’assemblage pacifié"] = {
371294,
},
["Invocation de Toluijin"] = {
371295,
371296,
},
["Réservoir d’excrécollecteur automatique de Sarcasiffle"] = {
371300,
},
["Jeu d’aiguilles en draconium"] = {
371302,
},
["Attache de la ligne"] = {
371303,
},
["Couteau à dépecer en draconium"] = {
371304,
},
["Éclair des arcanes"] = {
371306,
372799,
382101,
395545,
395546,
405925,
406302,
430008,
430011,
439578,
468962,
470926,
471048,
1221555,
1222815,
1227029,
1242187,
1244075,
1244972,
1270108,
1271474,
1271477,
1279626,
1279627,
},
["Training - Conversation Spell"] = {
371307,
},
["[DNT] Scarab Missile"] = {
371308,
},
["Pioche en draconium"] = {
371309,
},
["Vérification du créateur de la course"] = {
371310,
},
["[DNT] Scarab Missile 3"] = {
371311,
},
["Hook Despawn (DNT)"] = {
371316,
},
["Éruption de reconfiguration"] = {
371317,
},
["Surging Breeze (Tracking Aura)"] = {
371324,
},
["Aura de recharge VO de l’arène des Énigmes"] = {
371330,
},
["Orage déchaîné"] = {
371331,
371332,
376323,
377322,
378449,
383106,
385569,
388094,
392797,
395962,
1240856,
1240857,
},
["Couteau de travail du cuir en draconium"] = {
371338,
},
["Training - Aura Spell"] = {
371342,
},
["Faucille en draconium"] = {
371343,
},
["Marteau de forge en draconium"] = {
371344,
},
["Training - Not Displayed Aura Spell"] = {
371345,
},
["Training - Kill Credit Conversation Spell"] = {
371346,
},
["Chaos élémentaire : feu"] = {
371348,
},
["Pointes d’armure"] = {
371349,
372528,
378994,
396581,
},
["Chaos élémentaire : air"] = {
371350,
},
["Chaos élémentaire : terre"] = {
371351,
},
["Chaos élémentaire : givre"] = {
371353,
},
["Œil de cyclone"] = {
371355,
},
["Outils de travail du cuir en draconium"] = {
371360,
},
["Illusion arcanique : Gnoll"] = {
371363,
392964,
},
["Boîte à outils de forge en draconium"] = {
371364,
},
["Faucille en khaz’gorite"] = {
371365,
},
["Pioche en khaz’gorite"] = {
371366,
},
["Couteau à dépecer en khaz’gorite"] = {
371367,
},
["Jeu d’aiguilles en khaz’gorite"] = {
371368,
},
["Couteau de travail du cuir en khaz’gorite"] = {
371369,
},
["Outils de travail du cuir en khaz’gorite"] = {
371371,
},
["Marteau touché par un Dragon noir"] = {
371372,
},
["Boîte à outils de forge en khaz’gorite"] = {
371374,
},
["Imprégnation fatidique : Émetteur de reconfiguration"] = {
371381,
},
["Élémentaires apaisés"] = {
371382,
},
["[DNT] Gorloc Shells - Blowing Conch"] = {
371389,
},
["Passe-partout en sérévite"] = {
371394,
371811,
},
["Marteau de réparation en sérévite"] = {
371395,
371768,
},
["Can Hook (DNT)"] = {
371397,
},
["[DNT]Lord Basilton Summon"] = {
371400,
},
["Enclumette l’enclume"] = {
371402,
371403,
378738,
},
["[DNT]Lord Basilton Guardian"] = {
371404,
},
["[DNT] Cancel Screechflight Disguise"] = {
371408,
396082,
396083,
},
["[DNT]Remove Basilton Summon Aura"] = {
371409,
},
["[DNT] Taxi Engine Flame VFX"] = {
371411,
},
["Marteau de forge en khaz’gorite"] = {
371412,
},
["[DNT] Matriarch Summoned - Aura"] = {
371414,
},
["Quinte de toux"] = {
371415,
},
["Blocage des sauts"] = {
371418,
},
["Vortex d’orage"] = {
371423,
371459,
},
["Flamme du don de vie"] = {
371426,
371441,
371445,
},
["Chapeau citrouille"] = {
371429,
},
["End Climb [DNT]"] = {
371431,
},
["Bénédiction du rempart"] = {
371432,
371437,
},
["Is On Upper Level [DNT]"] = {
371434,
},
["Dans une bulle !"] = {
371436,
374347,
},
["Souffle coupé !"] = {
371440,
371460,
},
["Mets de libellule"] = {
371442,
},
["Ping Hornswog"] = {
371443,
},
["Barrière protoformelle"] = {
371447,
371524,
371597,
371696,
371701,
371796,
371847,
373156,
373206,
},
["COSMETIC - Generic - Golden Torch Fire - (DNT)"] = {
371455,
},
["[DNT] Dismount Aura"] = {
371456,
1300396,
},
["Régénération aqueuse"] = {
371462,
},
["Tuskarr Whaler (DND)"] = {
371464,
},
["[DNT] Abandon Quest - Side 10 - Destroy Item, Cancel Auras"] = {
371468,
},
["Déguisement de harpie im-BEC-able du professeur Sarcasiffle"] = {
371470,
},
["[DND] Attempt Survey"] = {
371478,
},
["Invocation d’un cristal d’eau"] = {
371486,
},
["Froid ankylosant"] = {
371489,
389434,
396088,
396595,
397494,
397495,
397496,
436576,
},
["[DNT] House of Plagues"] = {
371503,
},
["Sous l’eau !"] = {
371505,
},
["Invocation d’un coffre bloqué par les lianes"] = {
371506,
},
["Tracker"] = {
371508,
373807,
},
["Repère"] = {
371510,
425702,
},
["Test : dévoiler les escales"] = {
371511,
371512,
},
["Remove Vine Aura Stack"] = {
371516,
},
["Tirer une boule"] = {
371517,
},
["Lame incendiaire des défenseurs"] = {
371522,
371523,
371530,
371531,
371532,
371533,
},
["Décryptage de cryptogrammes anciens"] = {
371525,
371574,
},
["Loustik"] = {
371534,
},
["Préparation de chaudron de potion de puissance ultime"] = {
371535,
371606,
371611,
406963,
406964,
406965,
},
["[DNT] Safety Trigger"] = {
371536,
},
["[DNT] Safety Aura"] = {
371538,
},
["Jet de pourriture"] = {
371539,
},
["Boisson étrangement trouble"] = {
371541,
371546,
371547,
},
["Saut de poisson"] = {
371542,
371544,
},
["Adorable et à câliner !"] = {
371543,
},
["Carrying Lionfish [DNT]"] = {
371545,
},
["Porte un chariot de boissons"] = {
371549,
386130,
1269901,
},
["Trait de poussière"] = {
371551,
},
["Fenêtre de construction : chaudron de potion de puissance ultime"] = {
371554,
371607,
371612,
},
["Étoile attrapée !"] = {
371557,
372165,
},
["Sauvetage des Caducées"] = {
371568,
},
["Forces primordiales"] = {
371572,
371573,
371580,
},
["[DNT] Spell"] = {
371575,
411850,
411851,
411852,
411853,
411854,
411855,
411856,
412540,
412566,
412602,
414536,
1301235,
},
["Force primordiale"] = {
371577,
},
["Tempétueuse"] = {
371581,
},
["Frapper la balle"] = {
371586,
},
["Aura de Frapper la balle"] = {
371589,
},
["Appel d’esprit"] = {
371592,
},
["[DNT] Summon Brena's Totem"] = {
371593,
371990,
},
["Tizon"] = {
371594,
},
["Tempêtes atmosphériques"] = {
371596,
},
["Freedom Charge [DNT]"] = {
371598,
},
["Déverrouiller le coffre aux lianes"] = {
371600,
},
["Arène des Énigmes - déclencheur de réaction"] = {
371601,
},
["Arène des Énigmes - déclencheur de réaction - PV bas"] = {
371602,
},
["Marteau et clou"] = {
371603,
},
["Despawn Vine Locked Chest Bunny"] = {
371619,
},
["High Society Duck [DNT]"] = {
371620,
},
["Invocation d’une violence violette"] = {
371621,
},
["luke test (DNT)"] = {
371623,
},
["Marque conductrice"] = {
371624,
371631,
371634,
375331,
375332,
376807,
391595,
391600,
391686,
392759,
395281,
395295,
397487,
},
["Channel: Decay to Target [DNT]"] = {
371632,
},
["Invocation d’un canatracien mystérieux"] = {
371636,
},
["S.U.P.E.R."] = {
371637,
},
["Incantation forcée d’invocation"] = {
371639,
},
["Outil amélioré primordial"] = {
371641,
371680,
371681,
},
["[DNT] Ping Tuskarr"] = {
371642,
383985,
395354,
},
["Duckling Ping [DNT]"] = {
371643,
},
["Arme aiguisée en dracothyste"] = {
371647,
371649,
},
["10.0 Azure Span - Ruins of Karnthar - Quest - Dummy Aura (YGR)"] = {
371648,
},
["Pierre à aiguiser primordiale"] = {
371650,
},
["Invocation d’un mini-monstre cristallin"] = {
371655,
},
["[DNT] Dragonwhelp Wear Glasses"] = {
371657,
},
["[DNT] Briefing"] = {
371660,
},
["[DNT] Forcecast Summon 2"] = {
371662,
},
["[DNT] Forcecast Summon 3"] = {
371663,
},
["[DNT] Forcecast Summon 5"] = {
371664,
},
["Sit on Belloc's Head [DNT]"] = {
371665,
},
["Rebond arcanique"] = {
371666,
},
["[DNT] Forcecast Summon 4"] = {
371667,
},
["Private Conversation [DNT]"] = {
371668,
372330,
398281,
405778,
405780,
406931,
411154,
1253619,
1254263,
1256698,
1256917,
},
["[DNT] Summon Tuskarr 1"] = {
371673,
},
["Pierre de lest primordiale"] = {
371674,
},
["Invocation de monsieur Musquoxelès"] = {
371675,
},
["Arme primordiale lestée"] = {
371676,
371677,
371678,
},
["Pierre-rasoir primordiale"] = {
371682,
},
["Wear Belloc's Hat [DNT]"] = {
371683,
},
["Donner une banane"] = {
371685,
371686,
371687,
},
["Sceptre tellurique"] = {
371689,
371690,
371691,
},
["Fouille du sac"] = {
371692,
371831,
456671,
},
["Bag Throw (DNT)"] = {
371693,
},
["Despawn Walls [DNT]"] = {
371694,
},
["Tail Lockout [DNT]"] = {
371695,
},
["Imbuing (DNT)"] = {
371698,
371699,
},
["Imprégnation fatidique : Barrière protoformelle"] = {
371703,
},
["Imprégnation de Survoler"] = {
371704,
371705,
},
["Cave In Clear [DNT]"] = {
371707,
},
["Sacralité"] = {
371708,
371780,
},
["[DNT] Convo 1"] = {
371719,
},
["Explosion de barrière protoformelle"] = {
371720,
},
["Hold Bucket"] = {
371721,
},
["Caisse de fournitures"] = {
371722,
},
["Préparation de chaudron des Pookas"] = {
371723,
371724,
371725,
},
["AttackUnarmed>CombatWound [DNT]"] = {
371730,
373360,
391584,
},
["Sparring Aura: AttackUnarmed [DNT]"] = {
371732,
371733,
428003,
1262214,
},
["Restoration - celina restores shrine [DNT]"] = {
371738,
},
["[DNT] Cancel Aura - Supply Crate"] = {
371739,
},
["[DNT] Summon Tuskarr 2"] = {
371743,
},
["[DNT] Summon Tuskarr 3"] = {
371744,
},
["[DNT] Summon Tuskarr 4"] = {
371745,
},
["[DNT] Summon Tuskarr 5"] = {
371746,
},
["Ramasser la corsèque"] = {
371748,
},
["rleask Test Empowered Spell"] = {
371749,
},
["Ping Water Collector"] = {
371750,
},
["[DNT]Watery Essence"] = {
371752,
},
["Restoration - theramus restores shrine [DNT]"] = {
371754,
},
["Veines gangrimprégnées"] = {
371755,
},
["Cœur entropique"] = {
371758,
},
["Restoration - felina restores shrine [DNT]"] = {
371759,
},
["[DNT] Boss Ward Periodic"] = {
371760,
},
["Swapping"] = {
371765,
371809,
},
["Testing..."] = {
371766,
},
["Conversation Start [DNT]"] = {
371769,
},
["Blizzard primordial"] = {
371774,
371836,
373059,
378751,
391593,
391599,
},
["Kill Credit: Ipko Found [DNT]"] = {
371781,
},
["Aura: Scenario Area [DNT]"] = {
371782,
},
["Send Area Trigger Event [DNT]"] = {
371785,
},
["Tumulte enflammé"] = {
371788,
},
["[DND] Zoom Dummy"] = {
371795,
},
["[DNT] AIcast Dummy Interact"] = {
371810,
},
["[DNT] Ability 01 - Periodic"] = {
371813,
373143,
375434,
375538,
377786,
378046,
378136,
378932,
},
["Conversation Aura: Talk/Question/Flex/Laugh [DNT]"] = {
371815,
},
["Entreprendre les quêtes du chapitre 2 (phase 2) de la travée d’Azur"] = {
371822,
},
["[DNT] Ability 02 - Periodic"] = {
371825,
373144,
375437,
375539,
377787,
378048,
378137,
378933,
},
["Le cycle de la vie"] = {
371832,
371871,
371877,
371879,
381745,
388973,
},
["Éclat d’entropie"] = {
371833,
},
["Play Ambient Scene: Alexstrasza + Raszageth Fight [DNT]"] = {
371835,
},
["Channel: Decay from Ground [DNT]"] = {
371837,
},
["En proie à la terreur !"] = {
371842,
406326,
1234800,
1236609,
1251885,
1265020,
1286549,
},
["Lance glaciale"] = {
371853,
371855,
371856,
371857,
371862,
376306,
},
["Lances glaciales"] = {
371860,
371864,
},
["[DNT] Holding Food - Fish Burger"] = {
371861,
},
["Ambitious Underboss Name Override + Banner [DNT]"] = {
371863,
},
["Supprime les pertes de contrôle"] = {
371870,
},
["Changement de nom du traqueur opportuniste"] = {
371873,
},
["Changement de nom du chaman comploteur"] = {
371874,
},
["Vengeance ardente"] = {
371876,
371886,
371911,
},
["[DNT] Decay Ancient"] = {
371880,
},
["Despawn summoned units [DNT]"] = {
371882,
387697,
},
["Imprégnation de givre"] = {
371887,
372565,
372568,
373727,
385001,
386046,
409196,
409198,
410674,
463408,
1308625,
},
["Summon Reclaimer"] = {
371895,
},
["Explosion flammeliée"] = {
371896,
},
["Échos arcaniques"] = {
371897,
423640,
423642,
423643,
},
["Display [DNT]"] = {
371898,
},
["Élémentaire de flammes lié"] = {
371899,
},
["Connaître son adversaire : les proto-dragons"] = {
371902,
},
["Cancel Know Your Enemy: Proto-Dragons (DND)"] = {
371903,
},
["[DND] Elusive Gnome Found"] = {
371904,
},
["Après l’embrasement"] = {
371905,
371982,
400734,
},
["Channel: MEGA Decay to Target [DNT]"] = {
371906,
},
["[DND] Dragonbane Keep Vista"] = {
371907,
},
["In Scenario Area Trigger [DNT]"] = {
371912,
},
["Le feu sacré !"] = {
371924,
},
["Invocation de Goupilou"] = {
371925,
},
["Coalition"] = {
371926,
371928,
371931,
},
["Rusard perdu dans le temps"] = {
371930,
},
["Envoi Explosion pyrotechnique"] = {
371932,
},
["[DND] Air Elemental Channel"] = {
371934,
413388,
},
["Ping Mags"] = {
371935,
371937,
371941,
371943,
372925,
372927,
372947,
372949,
},
["Envoi Congélation"] = {
371938,
},
["Alvi Initial Approach Trigger"] = {
371940,
},
["Display Aura Test"] = {
371945,
},
["Envoi Prêt à tirer"] = {
371953,
},
["[DNT] Side - Gorloc Village - Final Quest Effects"] = {
371954,
},
["Missile de pierre"] = {
371956,
372802,
373458,
},
["Mèche vivante"] = {
371961,
403561,
403562,
403564,
407053,
},
["Flaque de peste"] = {
371962,
371963,
371964,
371965,
},
["Chaîne ardente"] = {
371966,
371992,
372824,
374451,
387059,
},
["Vagues de gelée"] = {
371967,
371970,
371973,
372028,
372039,
},
["Lancer, délai de ciblage"] = {
371969,
},
["Afflux élémentaire"] = {
371971,
371977,
371981,
397528,
},
["Expulsion de givre"] = {
371979,
},
["Renforcement de totem"] = {
371980,
371997,
1300085,
1300086,
},
["Explosion repoussante"] = {
371983,
371987,
371988,
372157,
373409,
373410,
},
["[DNT] Living Bomb Failure Warning"] = {
371985,
},
["[DNT] Bomb Exclusion Aura"] = {
371994,
},
["Restriction Aura"] = {
371998,
},
["Cercle vicieux"] = {
371999,
372015,
372019,
},
["The Waking Shores Aura [DNT]"] = {
372001,
},
["Dragon Isles Aura [DNT]"] = {
372002,
1251205,
},
["Parfums apaisants"] = {
372003,
372025,
},
["Manifestation onirique"] = {
372006,
427327,
},
["Disparition de nature"] = {
372007,
},
["[DNT] AIcast Placing"] = {
372017,
},
["Summon Vine Locked Chest Invisible Bunny"] = {
372021,
},
["Artéfact de l’expédition du Dracaret"] = {
372022,
388166,
388170,
},
["Artéfacts de l’expédition du Dracaret"] = {
372023,
},
["Doux parfums"] = {
372026,
},
["Victime entoilée"] = {
372044,
374104,
374503,
453856,
},
["Barrage d’acier"] = {
372047,
372794,
1309705,
},
["Rugissement oppressant"] = {
372048,
406971,
},
["Cooking sparkle smoke effect between hands [DNT]"] = {
372049,
},
["Arène des Énigmes"] = {
372050,
372069,
},
["Invocation d’un roc – Coffre verrouillé"] = {
372054,
},
["Rock Aura"] = {
372062,
},
["Image résiduelle A"] = {
372066,
},
["Déverrouiller le coffre de pierre"] = {
372070,
},
["Remove Rock  Aura Stack"] = {
372071,
},
["Despawn Rock Locked Chest Bunny"] = {
372072,
},
["Image résiduelle B"] = {
372073,
},
["Image résiduelle C"] = {
372075,
},
["Image résiduelle D"] = {
372076,
},
["Tâche de l’expédition acceptée"] = {
372078,
372095,
},
["S.U.P.R.A."] = {
372084,
},
["Proto-drake renouvelé : écailles rouges"] = {
372091,
},
["Lanceur d’étoiles filantes"] = {
372092,
},
["Épuration de flaque"] = {
372096,
},
["Création d’objet : tâche"] = {
372097,
},
["En route pour Hurlevent"] = {
372098,
},
["Vous êtes une étoile montante !"] = {
372099,
},
["[DNT] Kill Credit - Tracking Quest - Bolor Collar"] = {
372100,
},
["Invocation d’une entité arcanique"] = {
372101,
},
["[DNT] Kill Credit - Tracking Quest - Zaya Collar"] = {
372102,
},
["Tâche abandonnée"] = {
372103,
},
["Tutaqan starts conversation [DNT]"] = {
372104,
},
["Erreur"] = {
372105,
384454,
384456,
388981,
398070,
399229,
410706,
432915,
432916,
432917,
434310,
442295,
448914,
453005,
458961,
458975,
1291688,
1321882,
1321892,
},
["[DNT] Scenario Border"] = {
372116,
374179,
383775,
388295,
418995,
419875,
420572,
420822,
1227394,
1233928,
1233939,
1234741,
1238842,
1240348,
1285924,
},
["Activer les rochers cibles"] = {
372117,
},
["Désactiver les rochers cibles"] = {
372118,
},
["Poche de saveur alchimique"] = {
372120,
},
["En route pour Orgrimmar"] = {
372131,
},
["Broyage éruptif"] = {
372135,
373406,
376186,
383928,
},
["Flétrissement !"] = {
372141,
378054,
},
["Chieftain RP Convo Start [DNT]"] = {
372145,
},
["Terminer les quêtes du chapitre 2 (phase 2) de la travée d’Azur"] = {
372146,
},
["Lance ravageuse"] = {
372147,
374711,
},
["Tutaqan talk about stones [DNT]"] = {
372150,
},
["Convergence élémentaire"] = {
372153,
375438,
},
["[DNT] Time Travelling"] = {
372154,
372159,
},
["[DNT] Lightning Rod"] = {
372156,
},
["Entreprendre les quêtes du chapitre 2 (phase 3) de la travée d’Azur"] = {
372164,
},
["Pillage des fournitures"] = {
372166,
},
["[DNT] Interact Supplies - Effects"] = {
372167,
},
["[DND] Scenario Area Trigger - XXX"] = {
372168,
398037,
398038,
398039,
398040,
},
["Eurêka !"] = {
372169,
424603,
},
["Start: Boat Boarding RP [DNT]"] = {
372171,
372172,
372175,
383046,
383047,
383048,
},
["Start: Boat Landing  RP [DNT]"] = {
372173,
372174,
372176,
383049,
},
["Stepping Stone"] = {
372177,
},
["Arcane Stepping Stone"] = {
372179,
},
["Arcane Detonation (DNT)"] = {
372181,
},
["Yeux arcaniques"] = {
372192,
},
["Disparition d’image miroir"] = {
372193,
},
["Oathstone (DNT)"] = {
372194,
},
["Ping - Sentry"] = {
372196,
},
["Coup de trompe"] = {
372197,
},
["1. Shrine Restoration, strong blue green effects and impact [DNT]"] = {
372206,
},
["[DNT] Drakonid Wearing Half-Glasses"] = {
372207,
},
["Lave djaradine"] = {
372208,
398200,
},
["Étoile attrapée 2"] = {
372214,
},
["Plaque en fusion"] = {
372219,
372220,
},
["Plaque d’obsidienne"] = {
372221,
},
["Argile réparatrice"] = {
372223,
},
["Hache en os de Dragon"] = {
372224,
372225,
},
["[DNT] Ch 4 - End Phase Aura"] = {
372227,
},
["Invocation d’Ardenthal"] = {
372231,
372232,
373473,
373478,
397637,
397659,
398669,
},
["Boucle d’énergie"] = {
372233,
372234,
},
["Roches inertes"] = {
372236,
},
["Collecte de poissons"] = {
372237,
},
["Appel de jeunes araignées"] = {
372238,
372242,
372770,
372975,
372976,
372978,
},
["Rochers actifs"] = {
372240,
},
["Players Won - Summon Questgiver"] = {
372244,
},
["Summon Fishing Net [DNT]"] = {
372249,
},
["Poignards volants"] = {
372254,
372256,
},
["[DNT] Play Scene"] = {
372258,
372974,
373110,
382008,
398452,
403082,
417211,
417444,
418190,
418841,
419046,
419070,
421502,
426153,
428782,
428804,
428813,
430768,
432559,
432810,
432822,
432824,
432832,
432836,
432863,
432865,
433221,
434209,
436064,
440300,
440481,
440523,
441773,
445183,
446155,
458621,
459233,
459656,
460109,
460241,
460445,
460550,
461442,
462055,
463552,
463624,
463625,
463728,
463752,
464189,
464191,
464194,
464397,
464716,
465549,
465858,
465864,
470346,
474306,
1214651,
1214652,
1223645,
1224062,
1224076,
1225764,
1226296,
1226899,
1226988,
1227098,
1227168,
1227172,
1227579,
1227608,
1227673,
1227790,
1230696,
1230945,
1231226,
1231658,
1231758,
1231986,
1232084,
1232945,
1233646,
1233805,
1239284,
1239290,
1243681,
1243719,
1243734,
1247535,
1257180,
1261505,
1279974,
1283847,
1285757,
1285776,
1295037,
1296321,
},
["Toque de fricasseur novice"] = {
372259,
},
["L’Exécutrice"] = {
372261,
},
["Perce-moelle"] = {
372262,
372266,
},
["Toque de fricasseur de Couac"] = {
372263,
},
["[DNT/Unused] Barrier Argument"] = {
372264,
},
["Examen du plan de bataille"] = {
372265,
372271,
372292,
},
["But"] = {
372267,
1295293,
1295331,
1299355,
1299362,
},
["Permanent Feign Death (Electrocuted)"] = {
372269,
},
["Fin imminente"] = {
372276,
372349,
},
["Dragging Tuskarr (DNT)"] = {
372277,
372278,
},
["Heurt d’étoile 2"] = {
372282,
},
["[DNT] Arrived"] = {
372285,
},
["Essence réplicante"] = {
372286,
372287,
372294,
372321,
372324,
372325,
372327,
372343,
372359,
372421,
372443,
372445,
},
["Batterie déflagrante"] = {
372293,
372295,
372296,
372297,
372316,
372317,
372391,
372393,
372400,
},
["Observation de la citadelle"] = {
372300,
},
["[DNT]Kill Credit"] = {
372304,
},
["Malveillance changeante"] = {
372306,
},
["Véhémence brûlante"] = {
372307,
400370,
},
["Pilon glaciaire"] = {
372310,
},
["But !"] = {
372312,
376311,
396323,
},
["[DNT] Flex Anim"] = {
372318,
},
["[DND] Trigger Mini-Boss Spawn 01"] = {
372320,
},
["Spawn Djaradin Troops [DNT]"] = {
372326,
372328,
},
["Œuf explosif"] = {
372333,
},
["Invocation d’un élémentaire de feu"] = {
372335,
445693,
464366,
469636,
},
["État de siège"] = {
372337,
},
["Pause if Enemies Near [DNT]"] = {
372338,
},
["[DND] Summon Mini-Boss Air 01"] = {
372340,
},
["[DNT] On Death Effect"] = {
372342,
374896,
375095,
375799,
},
["[DNT] Aura Displayed"] = {
372344,
},
["Trapped in Fishing Net [DNT]"] = {
372347,
},
["[DNT] Aura Not Displayed"] = {
372348,
401587,
401590,
401592,
401593,
401618,
401622,
401623,
401624,
},
["Conduit sacré"] = {
372350,
},
["[DNT] Barrier Argument + Kill Credit"] = {
372351,
},
["Carabine de précision"] = {
372352,
},
["Transport draconique vers le sommet"] = {
372356,
382961,
},
["Piété de mana"] = {
372358,
372362,
},
["Braises croissantes"] = {
372360,
},
["Rocher matraqueur"] = {
372361,
},
["Coup de matraque"] = {
372365,
},
["Cosmetic Aura: Periodic Decay Missiles Create Puddles [DNT]"] = {
372367,
372401,
372402,
},
["Tempêtes de chant"] = {
372370,
},
["[DNT] Enable Basic Ranged Attack"] = {
372379,
},
["[DNT] Enable Signature Attack"] = {
372380,
},
["[DNT] Enable Tank Hit"] = {
372382,
},
["[DNT] Enable Secondary Attack"] = {
372386,
},
["Transport draconique vers le sol"] = {
372388,
},
["[DNT] Soak Training"] = {
372396,
},
["Bannière du tournoi"] = {
372403,
401182,
401184,
},
["Retraite rapide"] = {
372409,
401025,
},
["Surin"] = {
372410,
429522,
1297360,
},
["Désintégration totale"] = {
372415,
411348,
411354,
411355,
},
["Jugement catégorique"] = {
372417,
},
["Puissance fatidique : barrière protoformelle"] = {
372418,
},
["Puissance fatidique : émetteur de reconfiguration"] = {
372419,
},
["Essence épuisée"] = {
372422,
372427,
372428,
},
["Imprégnation fatidique : Essence réplicante"] = {
372423,
},
["Puissance fatidique : essence réplicante"] = {
372424,
},
["En compagnie de Zera"] = {
372444,
372446,
},
["Testing Scene"] = {
372447,
},
["Pointe de stalactite"] = {
372448,
},
["Croc tordu"] = {
372449,
},
["[DNT] Summon Bronze Temple Crystal"] = {
372451,
},
["[DNT] AC Testing - tuning test mctest face"] = {
372453,
},
["[DNT] Dragon Crystal Reverse Missile - East"] = {
372455,
},
["Magma imprégné"] = {
372461,
372472,
},
["Channel: Play Harp (Nightborne Female) [DNT]"] = {
372465,
},
["Invocation de MacMag’"] = {
372467,
372468,
},
["Adaptation écarlate"] = {
372469,
372470,
},
["Channel: Look at Map [DNT]"] = {
372471,
},
["[DNT] Time Pull Complete - East"] = {
372475,
},
["Faisceau de déstabilisation temporel"] = {
372477,
372959,
373029,
382253,
383513,
},
["[DNT] Sonava's Conversation Ender"] = {
372479,
},
["[DNT] Kill Credit: Windyfin Corpse"] = {
372480,
},
["Apparition récente"] = {
372482,
},
["Kill Credit: Dissect Soggymaw [DNT]"] = {
372483,
},
["[DNT] RP Kill Credit"] = {
372493,
456907,
},
["Nova d’eau"] = {
372495,
397337,
456716,
},
["Givre imprégné"] = {
372496,
},
["Channel: Look Through Spyglass (Nightborne Male) [DNT]"] = {
372498,
},
["Transport d’un cristal de bronze"] = {
372500,
},
["Projectile de livraison de cristal de Dragon – Siaszerathel"] = {
372504,
},
["Fureur d’Ursoc"] = {
372505,
377210,
},
["[DNT] Ping Beleaguered Explorers"] = {
372506,
},
["Baguette d’ombre"] = {
372508,
},
["Hand materials to Kuliqa [DNT]"] = {
372509,
},
["Équipe verte"] = {
372511,
},
["Équipe dorée"] = {
372512,
},
["Kuliqa makes weapons [DNT]"] = {
372513,
},
["Tome sacré"] = {
372515,
},
["Appeler Zera"] = {
372518,
},
["Renvoyer Zera"] = {
372520,
372521,
},
["Create Decay Puddle [DNT]"] = {
372525,
},
["Seigneur du temps"] = {
372527,
},
["Rire ignoble"] = {
372529,
},
["Lance rubis"] = {
372533,
373203,
},
["Dragonflight Scaling Aura"] = {
372534,
},
["[DNT] Sonava's Conversation Restarter"] = {
372537,
},
["Sommet de glace"] = {
372539,
372540,
395372,
},
["Summon Bronze Temple Crystal - Zera"] = {
372541,
},
["Fusillade brûlante"] = {
372542,
372543,
372548,
373084,
373089,
},
["Dragon Crystal Dropoff Missile - Andantenormu"] = {
372547,
},
["Piège de poison"] = {
372558,
372560,
372562,
432152,
432153,
448536,
448543,
},
["Embuscade intrépide"] = {
372566,
372570,
},
["[DNT] Lathos zapped"] = {
372569,
},
["Heaume-fusée imprégné des éléments"] = {
372573,
372576,
382371,
},
["Connaissance divinatoire"] = {
372578,
},
["Bouclier des tempêtes de Rynea"] = {
372579,
},
["Études antiques"] = {
372580,
373662,
},
["Coup de lance rohart"] = {
372582,
},
["Rituel oublié"] = {
372584,
},
["Pescorpe d’azur"] = {
372585,
},
["Équipement de survivant de l’avenir des Primalistes"] = {
372586,
},
["Teleport Underwater (DNT)"] = {
372588,
},
["Rune de guérison"] = {
372599,
382721,
382728,
},
["Rune de feu"] = {
372602,
375419,
},
["Réveil prématuré"] = {
372603,
},
["Vol draconique"] = {
372604,
},
["Repos du Dragon"] = {
372606,
395116,
},
["Préparatifs de combat"] = {
372612,
395793,
397476,
403063,
405552,
405707,
406511,
406720,
407700,
409251,
409984,
410006,
410677,
414169,
420989,
423326,
423328,
423386,
427238,
427241,
427242,
429853,
429854,
430872,
431589,
437151,
464099,
464110,
1216470,
1216472,
1216873,
1217335,
1217792,
1224727,
1234834,
1241649,
1241654,
1241655,
},
["Invocation de stase"] = {
372613,
},
["Ruée sur le trampoline"] = {
372614,
},
["Allonge de braise"] = {
372615,
},
["Brasier empyréen"] = {
372616,
372617,
},
["Chair vulnérable"] = {
372618,
},
["Éclosion de Dragonnet"] = {
372619,
373159,
},
["Interruption facile"] = {
372620,
373808,
},
["Orbe de résonance"] = {
372623,
372650,
372652,
372684,
382071,
},
["Essence chaotique"] = {
372625,
372626,
372627,
372628,
372630,
372631,
372633,
372634,
372640,
372641,
385020,
},
["Granule chaotique"] = {
372635,
372636,
},
["Destruction chaotique"] = {
372638,
},
["Imprégnation fatidique : Essence chaotique"] = {
372639,
},
["Puissance fatidique : essence chaotique"] = {
372642,
},
["[DND] Create Node Proximity Trigger"] = {
372643,
},
["[DND] Player Approaches"] = {
372644,
},
["Énergie de portail d’accès +1"] = {
372645,
},
["Alimenter le portail d’accès antique"] = {
372646,
},
["Puissance fatidique : étincelle de création"] = {
372647,
},
["[DNT] Client A - Obsidian Citadel"] = {
372649,
372651,
},
["Possible Future You [DNT]"] = {
372654,
372655,
372658,
},
["[DNT] Beam on Eternus Bubble"] = {
372659,
373163,
376610,
},
["Renforcement de l’élémentaire"] = {
372665,
408678,
409188,
425867,
},
["Charger le leurre"] = {
372666,
390568,
390571,
390588,
390589,
390596,
390602,
},
["Crystal Shatter [DNS]"] = {
372668,
372669,
372671,
},
["Lance-traits djaradin"] = {
372670,
},
["[DNT] Phase Out"] = {
372675,
397545,
},
["[DNT] Plains Hunting Party"] = {
372679,
},
["Scène de Khadgar"] = {
372681,
},
["Frisson primordial"] = {
372682,
373589,
},
["Griffes gelées"] = {
372683,
373803,
1305233,
1305234,
},
["Imprégnation primordiale"] = {
372693,
405452,
405453,
406177,
406208,
406240,
406336,
},
["Déflagration extractrice"] = {
372696,
372710,
1305201,
},
["Terre déchiquetée"] = {
372697,
394924,
394925,
394926,
},
["Flaque de boue"] = {
373034,
1254064,
},
["[DNT] Condition check trigger convo delay"] = {
372699,
},
["[DNT] Tyrannikus Fight Animation"] = {
372708,
},
["Start: Boat Landing RP [DNT]"] = {
372712,
383050,
383051,
383052,
},
["Furbolg Smash (DNT)"] = {
372715,
},
["Dynamo antique"] = {
372716,
},
["Éclats terrestres"] = {
372718,
415489,
},
["Dragonscale Basecamp Waygate Recharging [DND]"] = {
372721,
},
["Étape 5 – Recharge du portail d’accès"] = {
372722,
},
["Étape 6 – Recharge du portail d’accès"] = {
372723,
},
["Unlearn Reset Cooldown [DND]"] = {
372724,
},
["Souffle-de-givre"] = {
372727,
},
["Channel: Carry Crate (Reliquary 01) [DNT]"] = {
372729,
},
["Toxic Phial Tracking Aura (DNT)"] = {
372734,
},
["Channel: Carry Barrel (Reliquary 01) [DNT]"] = {
372737,
},
["Channel: Carry Jar (Reliquary 02) [DNT]"] = {
372738,
},
["Channel: Carry Bookstack (Reliquary 03) [DNT]"] = {
372740,
},
["Channel: Carry Reliquary Supplies (Crate,Barrel,Jar,Books) [DNT]"] = {
372741,
},
["Bouclier de glace"] = {
372743,
372749,
384933,
1292220,
},
["Détruire la viande"] = {
372745,
},
["Cible de mitraillage"] = {
372746,
406109,
},
["[DNT] Decay Ancient Destroying"] = {
372747,
},
["Teleport To Safe Loc [DNT]"] = {
372748,
},
["Invocation du poisson porte-bonheur de Jean"] = {
372750,
},
["[DNT] Client B - Obsidian Citadel"] = {
372753,
372754,
},
["Post RTC Conversation [DNT]"] = {
372755,
},
["Geoscanner Test [DNS]"] = {
372758,
},
["Mot divin"] = {
372760,
},
["Faveur divine : Châtier"] = {
372761,
},
["Utiliser le cristal d’azur déchargé"] = {
372762,
},
["Gnoll Ambush Conversation"] = {
372767,
},
["Énergie du cavalier draconique"] = {
372771,
372773,
},
["Teleport To Boat Loc [DNT]"] = {
372772,
},
["Training - Spell Visual (YGR)"] = {
372774,
},
["[DNT] Arcane Door"] = {
372776,
},
["Combat Phase Enabler [DNT]"] = {
372779,
},
["Suite de Sombrelune : Ysera"] = {
372780,
372786,
},
["Faveur divine : Sanctuaire"] = {
372783,
},
["Mot divin : Sanctuaire"] = {
372784,
372787,
},
["Suivi d’objet familier équipé"] = {
372785,
},
["Disque résonant"] = {
372788,
},
["[DNT] Primalist Protection"] = {
372789,
},
["Uktulut Backwater - Force Reaction 1 [DNT]"] = {
372790,
},
["Faveur divine : Sérénité"] = {
372791,
},
["Knockback Big [DNT]"] = {
372792,
},
["Allumer Feu de joie"] = {
372795,
},
["Repas"] = {
372803,
1228451,
1228468,
1228470,
1228471,
1271301,
},
["Nettoyage céleste"] = {
372805,
386563,
386566,
386715,
386716,
414451,
414502,
414528,
414852,
414983,
417213,
},
["Transport d’Ipko"] = {
372806,
},
["Annuler le repas"] = {
372807,
386567,
386718,
},
["Éclat algide"] = {
372808,
},
["Drop Ipko [DNT]"] = {
372813,
},
["Ipko lâchée"] = {
372816,
},
["Poison crache-venin"] = {
372823,
},
["Barrière de boue"] = {
372828,
},
["Mixture rafraîchissante"] = {
372829,
},
["Ipko Not Returned [DNT]"] = {
372833,
},
["Mixture inspirante"] = {
372834,
},
["Pilote de Puits de lumière"] = {
372840,
},
["Stabilisation architecturale"] = {
372841,
},
["Arachnidé souffle-de-givre"] = {
372842,
372843,
373336,
},
["Déclencheur de Puits de lumière"] = {
372845,
},
["Suivi d’objet totem équipé"] = {
372848,
},
["Scène de départ du camp d’Antonidas"] = {
372852,
},
["Coups incendiaires"] = {
372858,
372859,
},
["Bulle asphyxiante"] = {
372862,
454524,
},
["Rituel de lien de feu"] = {
372863,
372864,
372865,
1309540,
},
["Charger le cristal d’azur"] = {
372866,
},
["Fleeing! [DNT]"] = {
372890,
372942,
},
["Wingrest Embassy Waygate Recharging [DND]"] = {
372903,
},
["Affinité de rubis"] = {
372904,
376889,
},
["Emerald Gardens Waygate Recharging [DND]"] = {
372905,
},
["Rechargement du portail du territoire des Fougerobes"] = {
372906,
},
["Torghast Template [DNT]"] = {
372907,
},
["Affinité de rubis x2"] = {
372909,
},
["Affinité de rubis x3"] = {
372910,
},
["Affinité d’émeraude"] = {
372911,
},
["Affinité d’émeraude x2"] = {
372912,
},
["Affinité d’émeraude x3"] = {
372913,
},
["Affinité d’azur"] = {
372914,
376890,
},
["Affinité d’azur x2"] = {
372915,
},
["Affinité d’azur x3"] = {
372916,
},
["Affinité d’obsidienne"] = {
372917,
},
["Affinité d’obsidienne x2"] = {
372918,
},
["Affinité d’obsidienne x3"] = {
372919,
},
["Affinité de bronze"] = {
372920,
},
["Affinité de bronze x2"] = {
372921,
},
["Affinité de bronze x3"] = {
372922,
},
["Subsistance copieuse"] = {
372923,
},
["Héritage de sagesse"] = {
372929,
404408,
},
["(Cosmetic) Blacksmithing"] = {
372930,
372931,
},
["Héritage de savoir"] = {
372932,
},
["Héritage de pouvoir"] = {
372933,
},
["Étape 7 – Recharge du portail d’accès"] = {
372934,
},
["Écaille adamantine usée"] = {
372935,
},
["Suie animée"] = {
372936,
372937,
},
["Égide griffée"] = {
372938,
},
["Coquille d’œuf palpitante"] = {
372939,
},
["Rugissement en bouteille"] = {
372940,
373020,
},
["Sauvagerie indomptée"] = {
372943,
},
["Membrane énergisée"] = {
372946,
},
["Croc colossal"] = {
372948,
},
["Charbons incendiaires"] = {
372950,
},
["Rayon de bulle temporelle"] = {
372952,
},
["Croissance ininterrompue"] = {
372953,
},
["Creuset igné"] = {
372954,
372956,
},
["Pierre de vœu antique"] = {
372958,
},
["Channel: Kirin Tor Falling Debris [DNT]"] = {
372962,
},
["Falling Debris Arcane Bubble [DNS]"] = {
372964,
},
["Hidden (DNT)"] = {
372967,
372968,
},
["Fire Cannon (DNT)"] = {
372977,
372982,
},
["Renforcement du feu"] = {
372979,
},
["[DNT] Procession Kill Credit"] = {
372981,
},
["Montée d’essence"] = {
372983,
409899,
},
["[DNT]Lord Basilton Summon in Hay"] = {
372987,
},
["Rempart de glace"] = {
372988,
},
["Falling Debris Arcane Area [DNS]"] = {
372992,
},
["Drake spectral rapide"] = {
372995,
},
["Chieftain Takes Ipko [DNT]"] = {
373000,
},
["Abandon Ipko [DNT]"] = {
373001,
},
["Ténèbres délectables"] = {
373003,
},
["Jeune pousse spectrale"] = {
373005,
373008,
},
["End RTC: Proto-Dragon Arrival [DNT]"] = {
373006,
},
["Start RTC: Proto-Dragon Arrival [DNT]"] = {
373007,
},
["Scène de départ des collines aux Grands feuillus"] = {
373009,
},
["Elemental Attack [DNT]"] = {
373012,
407716,
},
["[DNT] Release the Hounds Kill Credit Collars"] = {
373013,
},
["Scène de départ de l’avant-poste de pêche"] = {
373014,
},
["Salve ardente"] = {
373017,
},
["Invocation de flagellantes"] = {
373024,
373936,
383062,
},
["En train de rêver"] = {
373030,
421216,
427287,
429721,
1262428,
},
["Renforcement de la défenseure d’Azur"] = {
373031,
},
["Protection des faibles"] = {
373035,
373036,
},
["Éveil des Dragonnets"] = {
373037,
373046,
374016,
374035,
374754,
375490,
384346,
385632,
385641,
396065,
1305839,
},
["Bastion sacré"] = {
373038,
},
["Transformation d’Alexstrasza"] = {
373039,
373044,
373246,
373247,
373306,
373337,
},
["[DNT] Titan Barrier Visual"] = {
373040,
},
["Appétit profane"] = {
373041,
},
["Cancel Ipko Dropped [DNT]"] = {
373045,
},
["[DNT] Time Beam Ping"] = {
373047,
},
["Compensation"] = {
373049,
},
["Solatium"] = {
373050,
},
["Leçon d’humilité"] = {
373052,
},
["Rêverie abyssale"] = {
373054,
},
["Méchanceté"] = {
373058,
374358,
},
["S.U.P.R.E.M.E."] = {
373061,
},
["[DNT] Timelings Spawn"] = {
373062,
},
["Dérouler la corde"] = {
373064,
},
["Lancer la corde"] = {
373068,
383055,
},
["Disparition de la corde"] = {
373070,
},
["Fouet de corde"] = {
373072,
373092,
373112,
},
["Summon Scavengers [DNT]"] = {
373073,
},
["Assaut prêt"] = {
373076,
374326,
},
["Play RTC: Raszageth Entrance [DNT]"] = {
373078,
},
["Summon Timeless Causality - East"] = {
373081,
},
["Library of Alexstrasza Quest KC [DNT]"] = {
373082,
373992,
373993,
373994,
373995,
373996,
},
["Lancement de quête – Prologue de Dragonflight – Uldaman"] = {
373083,
},
["Apostasie"] = {
373086,
},
["Summon Timeless Causality - West"] = {
373090,
},
["Play RTC: Raszageth Retreat [DNT]"] = {
373094,
},
["[DNT] Client C - Obsidian Bulwark"] = {
373095,
373096,
},
["Play RTC: Wrathion Argument [DNT]"] = {
373098,
},
["[DNT] Apply Auras"] = {
373101,
},
["[DNT] Client D - Obsidian Bulwark"] = {
373106,
373107,
},
["Prime : coup critique"] = {
373108,
},
["[DNT]Fire Elemental Steam Effect"] = {
373109,
},
["Serres de scories"] = {
373111,
},
["Prime : hâte"] = {
373113,
},
["Prime : maîtrise"] = {
373116,
},
["Évènement S.U.P.R.E.M.E."] = {
373120,
},
["Prime : polyvalence"] = {
373121,
},
["[DNT]Fire Elemental Beam Cosmetic"] = {
373126,
},
["[PH] Primalist Keystone"] = {
373127,
},
["Sombre réprimande"] = {
373129,
373130,
400169,
400171,
400187,
1232592,
1232615,
},
["Requête des Écailles d’ébène"] = {
373135,
373138,
},
["Souffle du don de vie"] = {
373140,
373141,
},
["Wildlife Name Override [DNT]"] = {
373145,
373146,
373147,
373148,
373149,
373150,
373691,
},
["Raszageth Ambience (DNT)"] = {
373151,
},
["[DNT] Storm POI Visual"] = {
373157,
397393,
},
["[DNT] Wind Lift Visual"] = {
373158,
},
["Absorption des éléments"] = {
373160,
373161,
},
["Absorption élémentaire"] = {
373164,
373166,
373167,
373168,
373169,
373170,
1247253,
},
["Cosmetic Transform: Titan Watcher Maiden [DNT]"] = {
373165,
},
["Released (DNT)"] = {
373174,
383680,
},
["Discipline inflexible"] = {
373180,
373183,
},
["Conversation Sandovren libéré"] = {
373182,
},
["[DNT] Lathos sacrifice"] = {
373186,
},
["[DNT] Kill Credit - Pulling Door Bubble"] = {
373187,
},
["Tombe-la-nuit"] = {
373188,
},
["Voie de sire Denathrius"] = {
373190,
},
["Voie de l’âme tourmentée"] = {
373191,
},
["Voie des Fondateurs"] = {
373192,
},
["[DNT] Chromie Change to Dragon Form - Spell Ping"] = {
373193,
},
["Voie héroïque"] = {
373196,
373263,
373275,
393246,
393258,
393263,
393268,
393274,
393277,
393280,
393285,
393765,
393767,
410072,
410076,
410079,
410081,
424145,
424154,
424164,
424168,
424189,
424199,
440846,
445429,
445430,
445432,
445433,
445437,
445438,
445446,
445447,
445448,
445449,
467547,
467552,
1216783,
1226483,
1239156,
1254401,
1254553,
1254556,
1254558,
1254560,
1254564,
1254574,
1256166,
1286802,
1286805,
1286808,
1286810,
1286813,
1286829,
1286832,
},
["[DNT] Cancel Snowstorm"] = {
373199,
},
["Geyser de vent"] = {
373201,
},
["[DNT] Activate Cage One"] = {
373205,
},
["Règle 1"] = {
373207,
},
["[DNT] Change Gnoll Name"] = {
373209,
},
["Vorace d’esprit"] = {
373210,
},
["Kill Credit: Primalist Portal"] = {
373211,
397433,
397434,
397435,
},
["Courroux insidieux"] = {
373212,
373213,
},
["Règle 2"] = {
373214,
},
["[DNT] Tell Gnoll to go Aggro"] = {
373215,
},
["[DNT] Crystals Empower Player Staff"] = {
373216,
},
["Leçons sanguines"] = {
373218,
},
["[DNT] Activate Cage Two"] = {
373219,
},
["[DNT] Crystals Empower Player Staff - Bunny React"] = {
373220,
},
["Malédiction"] = {
373221,
453087,
1238241,
1283470,
1283474,
1309980,
},
["Invocation de chien cendreux 1"] = {
373222,
373224,
},
["Dîme évitée"] = {
373223,
},
["[DNT] Gnoll says Probably"] = {
373225,
},
["Folie rongeante"] = {
373229,
},
["Appareil didactique"] = {
373230,
},
["Maîtrise du Vide"] = {
373232,
373234,
1228203,
},
["Coup de poing du dragon sacré"] = {
373235,
373236,
397647,
397648,
397649,
397650,
397651,
397652,
},
["Alvi Cave Approach Trigger - Nori Poisoned"] = {
373237,
},
["Règle 3"] = {
373238,
},
["Lien de glace"] = {
373239,
397252,
397253,
397254,
397255,
397256,
397257,
397258,
397259,
397260,
397261,
397262,
},
["Règle 4"] = {
373240,
},
["Règle 5"] = {
373241,
},
["Règle 6"] = {
373242,
},
["Règle 7"] = {
373243,
},
["Répondre à une question"] = {
373244,
},
["Rayon de bulle d’Éternia"] = {
373252,
373254,
},
["[DNT] Kill Credit - Drain Time Crystals"] = {
373260,
},
["Drain du chronocristal"] = {
373261,
},
["Voie du gardien déchu"] = {
373262,
},
["Potentiel fatidique"] = {
373264,
374653,
374654,
},
["Fureur glaciale"] = {
373265,
374087,
},
["Destinée fatidique"] = {
373266,
374656,
374657,
},
["Vie partagée"] = {
373267,
373268,
373270,
},
["Idole de Yogg-Saron"] = {
373273,
373276,
},
["Voie du prince ferrailleur"] = {
373274,
},
["Idole de N’Zoth"] = {
373280,
},
["Arcane Barrage (DNT)"] = {
373282,
},
["Kal Fly In (DNT)"] = {
373283,
},
["Kalec Assault (DNT)"] = {
373284,
},
["Dragons Reunited (DNT)"] = {
373285,
},
["Kal and Khadgar Leave (DNT)"] = {
373286,
},
["Black Dragon Touched Hammer Bonus (DNT)"] = {
373288,
},
["Mur arcanique"] = {
373290,
},
["Protection arcanique"] = {
373291,
373293,
373295,
393089,
395154,
},
["Recharge Waygate [DND]"] = {
373292,
},
["Invocation d’une barrière"] = {
373294,
},
["Group Leaves (DNT)"] = {
373296,
},
["Oathstone Claimed (DNT)"] = {
373297,
},
["Departure Visual [DND]"] = {
373298,
},
["Caddy Leaves (DNT)"] = {
373302,
},
["Cancel 66671 (DNT)"] = {
373303,
},
["Dissipation de croissance"] = {
373307,
373363,
373398,
374009,
406262,
},
["End Caster's Encounter If No Living Players [DNT]"] = {
373308,
373309,
},
["Idole d’Y’Shaarj"] = {
373310,
373316,
},
["Whelp Eating [DNT]"] = {
373311,
},
["Channel: Whelp Eating [DNT]"] = {
373312,
},
["Burst! [DNT]"] = {
373313,
384742,
},
["[DNT] Time Bubble Beam"] = {
373314,
395221,
},
["Fixer verrouillage"] = {
373321,
},
["[DNT] Q04 - Abandon Event"] = {
373322,
},
["Rupture en fusion"] = {
373328,
373329,
373330,
373331,
373415,
373416,
374156,
376326,
376327,
},
["Spawn Whelp [DNT]"] = {
373333,
},
["Egg Reset [DNT]"] = {
373335,
},
["Conversation Aura: Talk/Roar/Laugh/Threaten [DNT]"] = {
373345,
376376,
},
["[DND] Focus Test"] = {
373346,
373350,
},
["Camoufleur 54 défectueux"] = {
373351,
},
["Talk>React2 [DNT]"] = {
373352,
},
["Threaten>React1 [DNT]"] = {
373353,
},
["Dissipation de croissance vers. 2"] = {
373354,
},
["Arrachage de racine"] = {
373356,
373365,
373402,
454568,
},
["Gorloc Wind Cast [DNT]"] = {
373357,
},
["DragonSpit>Dodge (Proto-Dragon Fire) [DNT]"] = {
373361,
},
["Sparring Aura: AttackUnarmed/DragonSpit [DNT]"] = {
373362,
},
["Griffes vampiriques"] = {
373364,
},
["Channel: Perch [DNT]"] = {
373366,
},
["Destruction TOPISSIME"] = {
373367,
},
["[DNT]Air Elemental Spawn on Sand Piles"] = {
373368,
},
["[DNT]Trigger Bloodfeaster Spawn"] = {
373369,
},
["Mort par chute (étourdissement, impossible à pister, insensible)"] = {
373374,
},
["La voie Primordiale"] = {
373378,
},
["Mensonge des Aspects"] = {
373379,
},
["Don des Incarnations"] = {
373382,
},
["Lanterne de Karkut"] = {
373385,
},
["Incandescence de l’ombre"] = {
373386,
373387,
},
["Puissance de la gelée blanche"] = {
373389,
},
["Disoriented [Unused/DNT/Not WAI]"] = {
373390,
},
["KCtP: Totem Placed [DNT]"] = {
373393,
},
["Boss 4 vaincu"] = {
373396,
},
["Absorption temporelle"] = {
373401,
},
["Explosion de toiles d’araignée"] = {
373403,
373405,
373407,
373408,
374017,
390800,
390802,
},
["Dragonriding: AdvFlyDown (+AdvFlyDownEnd) [DNT]"] = {
373404,
},
["Invocation du Téméraire"] = {
373411,
373412,
374979,
374980,
},
["Whirling Updraft Alternate [DNT]"] = {
373413,
},
["Dragonriding: AdvFlyRight [DNT]"] = {
373414,
373956,
390948,
},
["Invocation du Téméraire, réinitialisation"] = {
373421,
},
["Dragonriding: AdvFlyRoll (+AdvFlyRollEnd) [DNT]"] = {
373422,
},
["Tutaqan confirm ritual start [DNT]"] = {
373423,
},
["Lance d’immobilisation"] = {
373424,
373433,
373652,
374476,
374479,
375057,
389160,
389161,
389164,
389166,
396424,
396672,
},
["Tourment inéluctable"] = {
373427,
373441,
373442,
},
["[DNT] Ruriq Ride Boat"] = {
373430,
},
["Can Have Guardian at Fishing Outpost [DNT]"] = {
373431,
},
["Ipko lantern removed [DNT]"] = {
373432,
},
["Maintien de l’invocation : Norukk"] = {
373434,
},
["Invocation de Norukk"] = {
373436,
},
["Kirin Tor Mail Boxes Aura Cosmetic (DND)"] = {
373437,
},
["Invocation de Ruriq"] = {
373439,
373440,
},
["Hit By Mail [DNT]"] = {
373443,
384039,
},
["Lancer le courrier"] = {
373444,
1285576,
},
["Défense élémentaire"] = {
373448,
381650,
},
["Kill Credit: Ipko ritual [DNT]"] = {
373449,
},
["Bénédiction du renouveau"] = {
373455,
},
["DNT] RIVER RAPIDS RIDE VFX: Water Splash"] = {
373459,
},
["Invocation de renforts primordiaux"] = {
373460,
},
["Apparition d’assassin de la Flamme fracturée"] = {
373461,
},
["Essence d’eau concentrée"] = {
373463,
},
["Summon Edress"] = {
373472,
},
["Invocation de l’archiviste Edress"] = {
373476,
},
["(DNT) RIVER RAPIDS RIDE: Override Spells"] = {
373480,
},
["Mot de pouvoir : Vie"] = {
373481,
400054,
440678,
},
["Assaut opulent"] = {
373485,
373486,
},
["Acheminement du courrier !"] = {
373488,
},
["À moi le bûcher !"] = {
373489,
},
["[DND] Scenario Area Trigger - Tirisfall"] = {
373491,
},
["[DND] Scenario Area Trigger - Un'Goro"] = {
373492,
},
["Conversation Launcher [DNT]"] = {
373496,
373522,
373525,
376401,
376402,
376403,
376404,
376405,
376406,
},
["Signal à Sélistra"] = {
373501,
373566,
373567,
373568,
373865,
},
["Kill Credit: Corpses Examined [DNT]"] = {
373510,
},
["[DNT] Heart over Head Cast"] = {
373511,
},
["Portail vers Mécagone"] = {
373517,
1269628,
},
["Carrying Bronze Egg [DNT]"] = {
373518,
},
["Carrying Ruby Egg [DNT]"] = {
373519,
},
["Carrying Green Egg [DNT]"] = {
373520,
},
["Graine de feu semperardent"] = {
373523,
373529,
373538,
373539,
373624,
373625,
373870,
375480,
375481,
387510,
},
["[DNT] Centaur Sign Language"] = {
373524,
374376,
425789,
425791,
425818,
426252,
},
["Vents acérés"] = {
373526,
376802,
384095,
384099,
385484,
385644,
386872,
389266,
},
["Protecteur du caveau animé"] = {
373530,
373533,
373536,
},
["Défense animée"] = {
373531,
},
["Spawn Hunting Tracking Area Trigger"] = {
373534,
},
["Rayon de bronze sur portail"] = {
373542,
},
["[DNT/UNUSED] Receive Air Key"] = {
373543,
},
["DNT] RIVER RAPIDS RIDE VFX: Water Splash FISH"] = {
373548,
},
["Manœuvres d’évasion"] = {
373549,
377067,
457533,
1251526,
},
["[DNT] Rymek's Disc"] = {
373550,
},
["[DNT] RIVER RAPIDS RIDE: Fish Target Visual"] = {
373551,
},
["Hypnoptère"] = {
373552,
373558,
373560,
},
["Volute glaciale"] = {
373556,
373559,
384972,
384976,
},
["Fusion des fragments de flamme"] = {
373564,
},
["Drain de granule temporel"] = {
373569,
},
["Hypnose"] = {
373570,
373618,
},
["Vocation de Sendrax"] = {
373579,
},
["Maintain Summon: Sendrax [DNT]"] = {
373580,
},
["Invocation d’image draconique"] = {
373582,
373658,
384223,
},
["Tutaqan responds to help [DNT]"] = {
373584,
},
["Vents des îles"] = {
373586,
373596,
378392,
},
["Mail Aura Cancel"] = {
373587,
},
["Obtenir la chevalière de la garnison"] = {
373588,
},
["[DNT] Temporal Mote - Cosmetic"] = {
373590,
},
["Déferlante de pas"] = {
373592,
373600,
373604,
},
["[DNT] Temporal Mote Drained"] = {
373594,
},
["Infection corrodante"] = {
373595,
396303,
396304,
396305,
},
["DNT] RIVER RAPIDS RIDE VFX: Water Splash BIG"] = {
373598,
},
["Invocation d’un pince-rivage"] = {
373599,
},
["Formation cendréclat"] = {
373603,
},
["DNT] RIVER RAPIDS RIDE VFX: Water Spray"] = {
373605,
},
["Kill Credit Egg [DNT]"] = {
373609,
},
["Kill Credit Egg 2 [DNT]"] = {
373610,
},
["Kill Credit Egg 3 [DNT]"] = {
373611,
},
["Kill Credit Egg 4 [DNT]"] = {
373612,
},
["Carrying Blue Egg [DNT]"] = {
373613,
},
["Loutrèke territoriale"] = {
373615,
373616,
},
["Fente !"] = {
373617,
},
["Granule de cendre animée"] = {
373619,
},
["[DNT] Ping Dryad"] = {
373620,
},
["Attention œuxtrême"] = {
373623,
},
["[DNT] Destroy Seeds"] = {
373626,
373673,
},
["[DNT] Seed Credit"] = {
373627,
},
["Souffle emprunté"] = {
373629,
},
["Coup de miséricorde"] = {
373632,
373789,
373792,
373978,
},
["Miséricorde"] = {
373633,
},
["Lance-magma djaradin"] = {
373635,
},
["[DNT] Area Damage"] = {
373639,
},
["[DNT] Allied Murloc - Parachute Down"] = {
373640,
},
["Loutrèke paisible"] = {
373641,
373642,
},
["Conduit de lave primordial"] = {
373643,
376703,
},
["Loutrèke dévouée"] = {
373644,
373645,
},
["Summon Tracks Periodic Aura"] = {
373648,
},
["Invocation d’une empreinte"] = {
373649,
},
["Cancel Tracks Periodic Aura"] = {
373650,
},
["Stormsunder Crater Offensive Phase"] = {
373651,
},
["[DND] Storm Marker - Air - Prop Visual"] = {
373655,
},
["Decaying (DNT)"] = {
373656,
373669,
},
["Disparition des empreintes"] = {
373657,
},
["Affronter la proie"] = {
373663,
},
["[DNT] Ping Titan Watcher Interior"] = {
373666,
397786,
},
["Cancel Ottuk auras [DNT]"] = {
373668,
},
["[DNT] Test - Upside Down Static Creature"] = {
373675,
},
["Téléportation au camp d’Antonidas"] = {
373676,
},
["Surcharge de givre"] = {
373680,
373686,
373688,
438600,
438611,
},
["[DNT]Water Elemental Beam Cosmetic"] = {
373682,
412042,
},
["Ping Battlefield Conditions [DNT]"] = {
373683,
373684,
},
["Calling the Hunting Party - Alert [DNT]"] = {
373685,
},
["[DNT] Gelikyr Overlook Water Beam"] = {
373687,
},
["[DNT] Test - Upside Down Basilisk"] = {
373689,
464088,
},
["Bulle emportée par le vent !"] = {
373690,
},
["Toucher putréfiant"] = {
373698,
373804,
},
["[DNT]9.2.5 Season 4 - Boss Tracking Aura"] = {
373701,
},
["Murloc You - 2"] = {
373706,
373708,
},
["Vous, en murloc"] = {
373707,
373709,
},
["Calling the Hunting Party - Quest Launch [DNT]"] = {
373711,
},
["Préparatifs pour la chasse"] = {
373712,
373987,
},
["Géode bourdonnante"] = {
373713,
373714,
373715,
373716,
373717,
},
["Hunt Target Health Tracker Aura"] = {
373720,
},
["Holding Hunting Horn [DNT]"] = {
373721,
},
["Annuler garde – vous, en Murloc"] = {
373723,
},
["Marque de malédiction du Dragon-liche"] = {
373726,
373728,
373730,
},
["[DNT] Sefin - Murloc Cosmetic"] = {
373731,
},
["Frappe draconique"] = {
373733,
373735,
384978,
},
["Annulation du compagnon"] = {
373736,
},
["Spear Impact [DND]"] = {
373738,
},
["Channel: Decay Missiles (DNT)"] = {
373741,
373743,
},
["Jeune Dragonnet vicieux"] = {
373748,
373751,
},
["Dragonriding: Anim Replacements [DNT]"] = {
373750,
},
["Phase: Blacktalons Stealthed"] = {
373752,
},
["[DNT] Bronze Dragon Transform"] = {
373754,
},
["Dragonriding: AdvFlyFlapUp (One-Shot) [DNT]"] = {
373757,
},
["DNT] RIVER RAPIDS RIDE VFX: Fish Caught Splash"] = {
373759,
},
["Test du Vide"] = {
373764,
400885,
},
["Bulle temporelle"] = {
373773,
},
["Deadly Poison"] = {
373774,
},
["Chronostabilisation"] = {
373775,
443010,
443096,
1241269,
},
["Carrying Dolphin [DNT]"] = {
373776,
},
["[DNT] Time Bubble Broken"] = {
373778,
},
["Start Event: Ride to Life Pools [DNT]"] = {
373779,
},
["Weakening Poison"] = {
373784,
},
["Light Handle [DND]"] = {
373787,
},
["Transport draconique vers le champ de bataille"] = {
373788,
},
["Miséricorde prête !"] = {
373790,
},
["Common Handle [DND]"] = {
373791,
},
["Don't Shoot Me [DNT]"] = {
373794,
},
["Invocation de pistage"] = {
373795,
},
["Jouer la scène : réunion de l’Alliance"] = {
373796,
},
["Jouer la scène : réunion de la Horde"] = {
373797,
},
["Repère 2"] = {
373806,
},
["Invocation d’un appât"] = {
373811,
},
["Lure Summon Area Trigger"] = {
373816,
},
["Travail interrompu"] = {
373819,
385102,
},
["[DNT] Murloc You (H) - Idle Summon"] = {
373821,
},
["Treillis céleste"] = {
373822,
373836,
},
["[DNT] Murloc You (H) - Idle Summon - 2"] = {
373825,
},
["[DNT] Murloc You - Idle Summon - 4"] = {
373828,
},
["Conversation on Approach"] = {
373829,
},
["[DNT] Murloc You (A) - Idle Summon - 2"] = {
373830,
},
["[DNT] Murloc You (A) - Idle Summon"] = {
373831,
},
["Signal Flare [DNT]"] = {
373832,
},
["Appel d’Ysera"] = {
373834,
},
["Scène de l’expérience du rivage Gorloc"] = {
373837,
},
["Create Fire Pylon Area Trigger [DNT]"] = {
373838,
},
["Summon Familiar Point 1"] = {
373839,
},
["Illusion céleste"] = {
373840,
373903,
},
["Summon Naleidea's Familiar Aura"] = {
373842,
},
["Create Large Scenario Kill Credit Area Trigger"] = {
373843,
},
["Fardeau de Tyr"] = {
373846,
},
["[DND] Elementally Imbued Vision"] = {
373850,
377737,
},
["[DNT] Teleport to Gleamlet"] = {
373853,
},
["AlCast : cautérisation"] = {
373856,
},
["Magmammouth loyal"] = {
373859,
},
["Amella Carrying Red Egg [DNT]"] = {
373860,
},
["[DND] Create Area Trigger - Chilling Winds"] = {
373863,
},
["Kill Credit Egg 5 [DNT]"] = {
373864,
},
["Chronochargement"] = {
373866,
374309,
386355,
},
["[DNT] Boss Health"] = {
373867,
},
["Clé du Jugement de Tyr"] = {
373871,
},
["Limon jaillissant"] = {
373872,
375318,
381770,
390210,
},
["Vigilance de Tyr"] = {
373874,
373900,
374225,
},
["Cosmetic - Chains (Base -> Chest, Thinner, Straight)"] = {
373875,
},
["Jugement de Tyr"] = {
373876,
373885,
374223,
456115,
456118,
},
["Objets à jeter murlocs"] = {
373877,
373878,
373879,
373880,
373881,
373882,
373883,
373884,
},
["[DNT] Ward"] = {
373888,
},
["[DNT] Ward Periodic"] = {
373889,
},
["[DND] Create Area Trigger - Dustcloud"] = {
373891,
},
["[DNT] Earth Props"] = {
373892,
},
["[PH] Swipe"] = {
373894,
},
["Pourriture flétrissante"] = {
373896,
},
["[DNT] Ping Scaleguard"] = {
373901,
},
["Chemin verglacé"] = {
373904,
},
["Brûlure céleste"] = {
373908,
},
["Énergie céleste"] = {
373910,
},
["[DNT] Finduin's Armor"] = {
373911,
},
["Frappe putréfiante"] = {
373912,
373915,
373917,
},
["[DNT] Gillvanas Shoots Bow - Missile"] = {
373916,
415632,
},
["Givre profond"] = {
373931,
373934,
},
["Bénédiction de Tyr"] = {
373937,
374085,
382573,
382578,
394716,
},
["Crédit embuscade 1 terminée"] = {
373938,
},
["Explosion pourrissante"] = {
373939,
373940,
373941,
454583,
},
["Totem putrexplosif"] = {
373942,
373944,
373950,
},
["Sparring Aura: Attack1H - Faster [DNT]"] = {
373948,
1216540,
1245047,
1284957,
},
["[DNT] Missile: Summon Time Motes"] = {
373949,
},
["[DNT] Summon Time Mote"] = {
373952,
},
["[DND] Warded"] = {
373953,
},
["Apparition de salamandre"] = {
373954,
},
["Invocation de salamandres"] = {
373955,
},
["[DNT] Pick Up Time Mote"] = {
373957,
},
["[DNT] Time Mote Power Bar Empty"] = {
373958,
},
["Dragonriding: AdvFlyForwardGlide [DNT]"] = {
373959,
},
["Débilitation"] = {
373960,
373961,
374186,
387106,
387210,
396161,
454585,
},
["[DNT] Add Aura Stacks - Time Power (AOE +1)"] = {
373962,
},
["[DNT] Add Aura Stacks - Time Power (1)"] = {
373963,
},
["[DNT] Time Power"] = {
373965,
},
["Bruffalon touché par la tempête"] = {
373967,
},
["Charme de grâce ancestrale"] = {
373979,
},
["Remise de prime"] = {
373981,
373982,
373983,
373984,
},
["Miséricorde de main gauche"] = {
373986,
},
["Transformation modèle de dragon"] = {
373989,
373990,
373991,
374003,
374004,
},
["[DNT] Fire Energy Controller"] = {
373997,
},
["[DNT] Earth Energy Controller"] = {
373998,
},
["[DNT] Frost Energy Controller"] = {
373999,
},
["[DNT] Storm Energy Controller"] = {
374001,
},
["Rage corruptrice"] = {
374002,
},
["Credit [ DNT]"] = {
374006,
},
["Transformation de Sabellian"] = {
374007,
374008,
374012,
374014,
374832,
398961,
398962,
405253,
},
["[DNT] Summon Spider"] = {
374010,
1285151,
1295184,
},
["Explosion verdoyante"] = {
374019,
391198,
},
["Carnage incendiaire"] = {
374022,
374023,
374024,
374025,
375452,
376972,
376973,
392149,
392150,
392152,
392192,
392871,
},
["Convo"] = {
374026,
396504,
396506,
396507,
396511,
396512,
396513,
396515,
396517,
396518,
396519,
396521,
396522,
396523,
396524,
396525,
396526,
396527,
396565,
396566,
425066,
425068,
425069,
425070,
425071,
425072,
425074,
425075,
425079,
425080,
425081,
425082,
429549,
429550,
429551,
429552,
445683,
445684,
445685,
445686,
445687,
445688,
445689,
445690,
445691,
445725,
445728,
445729,
445730,
445732,
445735,
445737,
445738,
445739,
445747,
445750,
445752,
445753,
445755,
445756,
445758,
445759,
445760,
445761,
445782,
445783,
1241537,
1241538,
1241541,
1241551,
1241554,
1241558,
1241766,
1241782,
1241789,
1241868,
1241870,
1241876,
1241879,
1241881,
1241882,
1241893,
1242529,
1242531,
1242581,
1266995,
1266998,
1268688,
1268689,
1268695,
},
["[DNT] Spawn Proto Whelp"] = {
374027,
},
["KCtP: Items Investigated [DNT]"] = {
374028,
},
["Énergie de feu"] = {
374031,
},
["Libellonne apprivoisée"] = {
374032,
},
["Énergie terrestre"] = {
374033,
397198,
397199,
},
["Libellonne d’azur"] = {
374034,
},
["Haches météoriques"] = {
374036,
374038,
},
["Hache météorique"] = {
374039,
374041,
374043,
375091,
375214,
375248,
},
["Transformation de Nozdormu"] = {
374040,
374042,
374044,
374046,
},
["[DNT] Scout 1 Kill Credit + Conversation"] = {
374047,
},
["Libellonne verdoyante"] = {
374048,
},
["[DNT] Scout 2 Kill Credit + Conversation"] = {
374051,
},
["Transformation de Chromie"] = {
374053,
374058,
374061,
},
["Affronter l’emplacement de la proie"] = {
374054,
},
["Invocation d’un totem"] = {
374057,
375065,
},
["[DNT] Summon Drake"] = {
374060,
439703,
1256012,
},
["Apparition du boss récupérateur"] = {
374069,
},
["Frôle-sable conféré"] = {
374071,
},
["[DNT] Add Aura Stacks - Time Power (10)"] = {
374077,
},
["[DNT] Ice Wyrm Avoidance Vis"] = {
374079,
},
["Vents de Godoloto"] = {
374081,
},
["Enragée"] = {
374082,
},
["Generic - Quest Credit on Heal Proc 01 - Trigger Spell Aura"] = {
374083,
},
["[DNT] Deploy Instrument"] = {
374086,
},
["[DNT] Summon Instrument 1 - Enchanted Pickaxe"] = {
374089,
},
["Dracamandre antique"] = {
374090,
},
["Hanging [DNT]"] = {
374094,
},
["Dracamandre écalorail"] = {
374097,
},
["Dracamandre cuir-tempête"] = {
374098,
},
["Dead Centaur Investigated [DNT]"] = {
374099,
},
["Sendrax Tanks Beam [DNT]"] = {
374101,
},
["Book Toss [DNT]"] = {
374105,
},
["Transformation d’Ysera"] = {
374106,
374110,
374113,
374114,
},
["Channel: SitChairMed + Read (Reliquary) [DNT]"] = {
374107,
},
["[DNT] Abandon Quest 66006"] = {
374108,
},
["Puissance de Thassarian"] = {
374111,
},
["Transformation de Théramus"] = {
374115,
374116,
374120,
374121,
},
["[DNT] Accept RP"] = {
374119,
374529,
},
["Channel: Inspect Artifact (Dragon Tablet) [DNT]"] = {
374127,
},
["Channel: Hold Compass + TalkQuestion (Reliquary) [DNT]"] = {
374128,
},
["Clé de la Vigilance de Tyr"] = {
374130,
},
["Clé du Fardeau de Tyr"] = {
374131,
},
["Extraction de tempête"] = {
374132,
},
["Roussesillon"] = {
374138,
},
["Garde vigilant"] = {
374139,
},
["Large Fire Area - Cosmetic"] = {
374141,
},
["Channel: Hold Compass + TalkQuestion (Explorer) [DNT]"] = {
374148,
},
["Rayon des arcanes"] = {
374150,
385745,
396545,
398667,
1214224,
1282050,
1282051,
},
["Channel: Read Floating Book (Reliquary) [DNT]"] = {
374151,
413975,
},
["Channel: Read Floating Book (Dragon) [DNT]"] = {
374153,
},
["Coquillack"] = {
374155,
},
["Gastéromentaire baveux"] = {
374157,
},
["Transport d’œuf imprégné"] = {
374160,
},
["Pousse tellurique"] = {
374161,
},
["Escarmonde pugnace"] = {
374162,
},
["Channel: Drink Bottle (Reliquary) [DNT]"] = {
374168,
},
["Channel: Hold Lantern (Reliquary) (Undead Female Only) [DNT]"] = {
374171,
},
["Mammouth fouisseur conféré"] = {
374172,
},
["Drop Infused Egg [DNT]"] = {
374177,
},
["Arcane Crystal Channel [DNT]"] = {
374189,
378878,
},
["Poêle sur la tête"] = {
374190,
},
["Fishing (Tuskarr Pole + Highmountain Bobber) [DNT]"] = {
374191,
},
["Coup de javelot"] = {
374193,
},
["Mammouth moussu"] = {
374194,
},
["Œuf imprégné lâché"] = {
374195,
},
["Porteur marche-plaine"] = {
374196,
},
["Dragonriding: CustomSpell01 [DNT]"] = {
374198,
},
["Fly Kite (To Target) [DNT]"] = {
374199,
},
["Peau-roche de bât d’explorateur"] = {
374204,
},
["Fly Kite (SitGround)(To Target) [DNT]"] = {
374205,
},
["Gorloc Water Cast [DNT]"] = {
374208,
},
["Channel: Hold Jewelry Box(Dragon) + TalkQuestion [DNT]"] = {
374209,
},
["Channel: Hold Duck Plushie + TalkQuestion [DNT] (Large Races not WAI)"] = {
374210,
},
["Channel: Make Explosive Duck [DNT]"] = {
374211,
},
["[DNT] Bronze Cast Omni"] = {
374212,
375514,
441567,
},
["Channel: Hold Duck Plushie (Explosive) + TalkQuestion [DNT]"] = {
374213,
},
["Flamme de Murglrn"] = {
374222,
374231,
387762,
387886,
},
["[DNT] Build boat  Kill Credit"] = {
374226,
},
["[DND] Create Area Trigger - Freezing Rain"] = {
374230,
},
["Pierre enflammée"] = {
374232,
},
["Frisson des profondeurs"] = {
374233,
374249,
374250,
},
["Dragonriding: AdvFlyDownStart to AdvFlyDown (5s Max) [DNT]"] = {
374234,
},
["Channel: Wind from Target  [DNT]"] = {
374242,
},
["Purification de Tyr"] = {
374243,
},
["Crique pourrissante"] = {
374245,
},
["Lizi, piétineuse échine-de-tonnerre"] = {
374247,
},
["Cosmetic - Invisibility - Naleidea Clone 1 Ready1H Breakable (Out of Combat)"] = {
374252,
374665,
},
["Annulation d’invisibilité de Naleïdéa 1"] = {
374253,
},
["Envoyer évènement de jeu"] = {
374254,
},
["Summon Familiar Point 2"] = {
374256,
374674,
374814,
},
["Summon Familiar Point 3"] = {
374257,
374679,
374820,
},
["DNT] Hazard Tornado Water Splash"] = {
374260,
},
["Lien impie"] = {
374261,
},
["Trotte-bois agité"] = {
374263,
},
["Élan impie"] = {
374265,
},
["La fièvre de l’or"] = {
374270,
},
["[DNT] Gelikyr Overlook Arcane Beam"] = {
374274,
},
["Magmammouth déchaîné"] = {
374275,
},
["DNT] Hazard Tornado Wind Burst"] = {
374276,
},
["Frappe de mort améliorée"] = {
374277,
},
["Magmammouth reconstitué"] = {
374278,
},
["Annulation d’invisibilité de Naleïdéa 2"] = {
374280,
},
["Annulation d’invisibilité de Naleïdéa 3"] = {
374281,
},
["[DNT] Ping Ward Bunny"] = {
374282,
},
["[DNT] Create Ward (Quest)"] = {
374285,
},
["Préparation : pourriture purifiée"] = {
374287,
},
["Pourriture purifiée"] = {
374288,
374291,
374293,
},
["L’Appel"] = {
374289,
392206,
},
["Brûlure !"] = {
374294,
},
["[DNT] Time Restored"] = {
374296,
},
["[DNT] Time Punch"] = {
374297,
},
["Conversation Starter"] = {
374298,
374415,
},
["Channel: Sleep Zzz (With Aggro Change) - Submerged (Scale 2, Up 2)"] = {
374310,
},
["Channel: Sleep Zzz (With Aggro Change) - Breath (Scale 2, Up 2)"] = {
374312,
},
["Channel: Sleep Zzz (With Aggro Change) - Breath (Scale 3, Up 3)"] = {
374313,
},
["Channel: Sleep (With Aggro Change) [DNT]"] = {
374314,
374315,
474367,
1217139,
1217140,
},
["Channel: Sleep Zzz (With Aggro Change) - Breath (Scale 4, Up 3)"] = {
374316,
},
["Channel: Sleep (With Aggro Change) - WHELP [DNT]"] = {
374317,
},
["Vision de Ligécaille"] = {
374318,
},
["Channel: Hold Blacksmith Hammer [DNT]"] = {
374319,
},
["Gravier morcelant"] = {
374321,
},
["[DNT] Baine Blrrgfin Outfit"] = {
374328,
},
["[DNT] Kill Credit: Shikaar Provisions"] = {
374330,
},
["[DNT] Druid Transform Visual"] = {
374333,
},
["Consortium Scene Credit [DNT]"] = {
374336,
},
["Éruption de Magmodonte"] = {
374338,
},
["Summon Bubbled Duckling [DNT]"] = {
374340,
374344,
},
["Bombe d’énergie"] = {
374341,
374343,
374350,
374352,
454366,
},
["Intimidation rugissante"] = {
374346,
},
["Brasier de rénovation"] = {
374348,
374349,
},
["Flaming Missile [DNT]"] = {
374351,
},
["Bank Scene Credit [DNT]"] = {
374353,
},
["Frappes brûlantes"] = {
374355,
374395,
374397,
374517,
374533,
374534,
374535,
375291,
375306,
377822,
377858,
},
["Ed Test"] = {
374356,
},
["Inn Scene Credit [DNT]"] = {
374357,
},
["Pousses telluriques"] = {
374360,
374362,
374364,
},
["Trigger Earth Mound - Boulder"] = {
374369,
},
["Halo cruel"] = {
374371,
374385,
},
["Hazard Whirling Updraft Visual [DNT]"] = {
374374,
},
["Assimilation"] = {
374383,
374407,
1300618,
1300686,
1300698,
},
["Toxine de bufflouille gobeuse"] = {
374389,
374405,
},
["Petite bufflouille toxique"] = {
374390,
},
["Restauration de soignécaille"] = {
374392,
},
["Piétinement élémentaire"] = {
374393,
382792,
},
["Cosmetic - Invisibility - Naleidea Clone 2 Ready1H Breakable (Out of Combat)"] = {
374394,
374675,
},
["Cosmetic - Invisibility - Naleidea Clone 3 Ready1H Breakable (Out of Combat)"] = {
374396,
374681,
},
["Pluie de moutons"] = {
374402,
384017,
384018,
},
["Bond arcanique"] = {
374403,
383960,
460312,
460314,
460322,
460323,
460325,
460327,
1286675,
},
["Trigger Earth Mound - Launch Salvo"] = {
374409,
},
["Tentacule de magma"] = {
374410,
},
["Afficher la zone d’impact de la pierre"] = {
374411,
},
["Accepter – caveau Givre-Pierre"] = {
374413,
390962,
391016,
},
["[DNT] Ping Hourglass"] = {
374416,
},
["Rocher !"] = {
374418,
394778,
},
["Launch Boulder (At me!)"] = {
374419,
},
["Summon Boulder Bunny"] = {
374420,
},
["[DNT] Close Rift A"] = {
374422,
},
["Souffle coupé"] = {
374425,
},
["Soulèvement violent"] = {
374430,
374431,
374432,
},
["Convergence énergisée"] = {
374433,
381578,
},
["10.0 Jewelcrafting - Recipe Template (DNT)"] = {
374436,
},
["Rubis régalien ingénieux"] = {
374437,
},
["Saphir zen mystique"] = {
374438,
},
["Émeraude énergisée chatoyante"] = {
374439,
},
["Onyx fracturé de sensei"] = {
374440,
},
["Ambre d’éternité solide"] = {
374441,
},
["Alexstraszite ingénieuse"] = {
374442,
},
["Alexstraszite de sensei"] = {
374443,
},
["Alexstraszite étincelante"] = {
374444,
},
["Alexstraszite mortelle"] = {
374445,
},
["Malygite étincelante"] = {
374446,
},
["Malygite énergisée"] = {
374447,
},
["Malygite zen"] = {
374448,
},
["Malygite orageuse"] = {
374449,
},
["Ysémeraude ingénieuse"] = {
374450,
},
["Ysémeraude effilée"] = {
374453,
},
["Ysémeraude énergisée"] = {
374454,
},
["Ysémeraude véloce"] = {
374455,
},
["Neltharite de sensei"] = {
374456,
},
["Neltharite effilée"] = {
374457,
},
["Neltharite zen"] = {
374458,
},
["Neltharite fracturée"] = {
374459,
},
["Nozdorite dentelée"] = {
374460,
},
["Nozdorite puissante"] = {
374461,
},
["Nozdorite surpuissante"] = {
374462,
},
["Nozdorite stable"] = {
374463,
},
["Diamant insondable gravé"] = {
374465,
},
["Diamant insondable féroce"] = {
374467,
},
["Diamant insondable habile"] = {
374468,
},
["Test de l’orbe de pierre primordiale"] = {
374469,
374524,
},
["Diamant insondable resplendissant"] = {
374470,
},
["Sol en éruption"] = {
374471,
374854,
},
["Monture de médaillon stratifiée"] = {
374472,
376381,
},
["Fermoir chatoyant"] = {
374475,
},
["Fiole draconique"] = {
374477,
},
["Lentille sans monture"] = {
374478,
},
["Pierre luisante"] = {
374480,
},
["Chaîne d’immobilisation"] = {
374482,
374487,
441399,
},
["Sable de séchage"] = {
374483,
},
["Idole de la Lieuse-de-Vie"] = {
374486,
376642,
376837,
},
["Idole du Tisse-sort"] = {
374488,
376640,
376836,
},
["Idole de la Rêveuse"] = {
374490,
376638,
376835,
},
["Idole du Gardeterre"] = {
374493,
376636,
376666,
},
["Pendentif des périls imminents"] = {
374494,
},
["Amulette du combattant écarlate sertie de joyaux"] = {
374495,
},
["Chevalière du combattant écarlate sertie de joyaux"] = {
374496,
},
["Chevalière de perception des Titans"] = {
374497,
},
["Anneau-sablier"] = {
374498,
376300,
376308,
},
["Jonc élémentaire"] = {
374499,
375323,
},
["Sautoir de protection"] = {
374501,
375218,
375285,
},
["Sculpture de narcissique"] = {
374502,
376585,
},
["Gravure rouge revitalisante"] = {
374506,
376020,
},
["Statue du héraut de Tyr"] = {
374508,
376955,
},
["Piñata djaradine"] = {
374509,
376953,
377084,
377085,
},
["Jeune dragonnet rubis orné de joyaux"] = {
374510,
375711,
},
["Jeune dragonnet d’émeraude orné de joyaux"] = {
374511,
375712,
},
["Jeune dragonnet de saphir orné de joyaux"] = {
374512,
375709,
},
["Start: Boat Approach RP [DNT]"] = {
374513,
374515,
383044,
383045,
},
["Jeune dragonnet d’ambre orné de joyaux"] = {
374516,
375710,
},
["Prisme de projection"] = {
374518,
374957,
},
["Élagage"] = {
374519,
},
["Kill Credit: Shrub Pruned [DNT]"] = {
374520,
},
["Offrande de joyaux"] = {
374522,
},
["Sève urticante"] = {
374523,
},
["Prisme convergent"] = {
374525,
376088,
},
["[DNT] Channel the Earth Key Cancel"] = {
374527,
},
["Verres bifocaux pour gros caractères"] = {
374530,
},
["Loupe pour gaucher"] = {
374531,
},
["Lunettes de joaillerie en onyx fracturé"] = {
374532,
},
["Focalisateur chromatique"] = {
374537,
},
["Verres trifocaux pour petits caractères"] = {
374538,
},
["Loupe de magnification magnifique des marges"] = {
374540,
},
["Lunettes de joaillerie en alexstraszite"] = {
374542,
},
["Focalisateur résonant"] = {
374543,
1237122,
1237123,
},
["Décharge de décomposition"] = {
374544,
},
["Vision de la Rêveuse"] = {
374547,
},
["Gloire du vigilant"] = {
374548,
},
["Trésor du Gardeterre"] = {
374549,
},
["Patience de garde-temps"] = {
374550,
},
["Cœur de Dragon orné de joyaux"] = {
374551,
},
["Harmonie élémentaire"] = {
374553,
},
["Ajout d’énergie du feu"] = {
374559,
},
["[DNT] Cancel All Channeled Spells"] = {
374560,
},
["Éblouissement"] = {
374563,
387993,
414378,
1271299,
},
["Ravivement"] = {
374573,
},
["Spell Effect - Thunderstorm - Cosmetic"] = {
374576,
},
["Battement évasif"] = {
374578,
},
["Small Fire Area - Cosmetic"] = {
374580,
},
["Puissance de la forge"] = {
374586,
374594,
374634,
374635,
374714,
374723,
},
["[DNT] Bound Shader"] = {
374589,
},
["Traction forcée"] = {
374599,
1263586,
},
["Mitraille d’Irion"] = {
374601,
},
["[DNT]Titan Keeper 2 Stun"] = {
374602,
},
["[DNT]Remove Keeper 2 Aura"] = {
374603,
},
["Fumigateur"] = {
374604,
},
["Permanent Feign Death (Burning)"] = {
374605,
},
["Calme"] = {
374607,
},
["Channel: Fire Pillar (Small) [DNT]"] = {
374611,
421221,
},
["Bourrasque croissante"] = {
374616,
374617,
},
["Tempête voyageuse"] = {
374621,
374622,
378859,
378860,
389870,
389873,
},
["Liens glaciaux"] = {
374623,
},
["[DNT] Channel"] = {
374626,
1317998,
},
["Prospection des îles aux Dragons"] = {
374627,
},
["Créer une reproduction de la tablette"] = {
374629,
},
["[DNT] Cross Over"] = {
374630,
},
["[DNT] Cancel All Convos"] = {
374636,
377968,
386442,
394610,
396426,
444813,
449243,
473049,
1233410,
1234089,
1238139,
1282239,
1282242,
1293566,
},
["Marteau brûlant"] = {
374640,
374641,
},
["Transformation enflammée"] = {
374645,
},
["Transformation glaciale"] = {
374646,
},
["Transformation terrestre"] = {
374648,
},
["Transformation tempétueuse"] = {
374649,
},
["Salve de micro-épines"] = {
374650,
},
["Neige aveuglante"] = {
374658,
},
["Bibelot du Vol draconique rouge"] = {
374660,
},
["Bibelot du Vol draconique de bronze"] = {
374661,
},
["Bibelot du Vol draconique vert"] = {
374662,
},
["Bibelot du Vol draconique bleu"] = {
374663,
},
["Summon Familiar Point 1 Q4"] = {
374664,
},
["Bibelot du Vol draconique noir"] = {
374666,
},
["Trombe d’annihilation"] = {
374667,
374796,
381915,
381918,
},
["[DNT] Add to Scenario"] = {
374668,
},
["Libérées, délivrées !"] = {
374670,
374671,
},
["Near the Lake [DNT]"] = {
374672,
},
["Énergie du feu"] = {
374673,
403670,
406716,
},
["Zorig voit la lance"] = {
374676,
},
["Cancel Bee Release Aura [DNT]"] = {
374677,
},
["Scout"] = {
374678,
},
["Sélection ultime"] = {
374680,
},
["Kill Credit: Wheel [DNT]"] = {
374682,
},
["Kill Credit: Weeds 01 [DNT]"] = {
374683,
},
["Kill Credit: Banner [DNT]"] = {
374684,
},
["Kill Credit: Fallen Leaves [DNT]"] = {
374685,
},
["Kill Credit: Repair Wagon [DNT]"] = {
374686,
},
["Rupture sismique"] = {
374687,
374689,
374691,
374693,
374694,
374696,
374705,
374707,
375453,
381638,
381639,
},
["Avancer – caveau Givre-Pierre"] = {
374688,
},
["Abandonner – caveau Givre-Pierre"] = {
374690,
},
["Transport du sanctuaire Ombragé aux frondaisons Antiques désactivé"] = {
374692,
},
["Transport des frondaisons Antiques au sanctuaire Ombragé activé"] = {
374695,
},
["Time Buddies! [DNT]"] = {
374697,
374698,
374700,
374827,
374828,
397067,
397068,
397070,
397072,
400056,
},
["Chevaucher Aronus"] = {
374701,
},
["Annulation de Chevaucher Aronus"] = {
374702,
},
["Nope! [DNT]"] = {
374703,
},
["Concentration flamboyante"] = {
374704,
375055,
375056,
375558,
384019,
384047,
396332,
396445,
437458,
},
["Explosion pyrétique"] = {
374706,
},
["Dragonriding: AdvFlyFlapUp [DNT]"] = {
374708,
},
["Polatouche perdu dans le temps"] = {
374710,
},
["[DNT] Clear Fiery Focus"] = {
374712,
},
["Saisie à la toile"] = {
374713,
374716,
374733,
384991,
436353,
},
["Frappe au cœur améliorée"] = {
374717,
},
["Subduction magmatique"] = {
374718,
374724,
},
["Piétinement dévorant"] = {
374720,
374727,
374729,
374731,
},
["Fortification de sang"] = {
374721,
},
["On Abandon Cleanup [DNT]"] = {
374725,
},
["Empêcher Pointe de vitesse"] = {
374726,
},
["CTR : souffler dans la corne draconique"] = {
374728,
},
["Bénédiction de la Mange-tempêtes"] = {
374730,
},
["Toile d’annihilation"] = {
374732,
},
["Pistache"] = {
374734,
},
["Pouvoir des arcanes"] = {
374736,
452548,
},
["Os renforcés"] = {
374737,
},
["Lâcher un grand filet"] = {
374738,
},
["Hunting Party 001 Aura"] = {
374740,
},
["Channel: Wind Orb (From Ground) [DNT]"] = {
374744,
},
["Fertile Soil Ping [DNT]"] = {
374746,
},
["Persévérance de la Lame d’ébène"] = {
374747,
374748,
},
["[DNT] Net Visual"] = {
374749,
},
["On Fail, Reset Player [DNT]"] = {
374750,
},
["Esprit des marées"] = {
374751,
},
["[DNT] Fish Caught Aura"] = {
374752,
390889,
},
["Esprit de poussière"] = {
374755,
},
["Bronze Beam on Soil [DNT]"] = {
374757,
},
["Ice Plow Visual"] = {
374758,
},
["Summon Soil Bunny [DNT]"] = {
374760,
},
["Beaver Setup [DNT]"] = {
374764,
},
["Teleport to Black Wagon Flight [DNT]"] = {
374766,
},
["Watering Soil Bunny [DNT]"] = {
374768,
},
["Channel: Wind Pillar/Tornado [DNT]"] = {
374770,
},
["Soil Bunny Becomes Plant [DNT]"] = {
374771,
420570,
},
["Écailles brillantes"] = {
374778,
},
["Barrière primordiale"] = {
374779,
},
["Ajout d’énergie de la tempête"] = {
374780,
},
["Ajout d’énergie de la glace"] = {
374781,
},
["Ajout d’énergie de la terre"] = {
374782,
},
["10.0 Jewelcrafting Equipped Gem Tracker (DNT)"] = {
374783,
},
["Soil Bunny Growth [DNT]"] = {
374784,
},
["Soil Bunny Grows [DNT]"] = {
374785,
},
["[DNT] Flying Deathing - Wings"] = {
374786,
},
["Red Dragonflight WQ Complete [DNT]"] = {
374787,
},
["Frappe imprégnée"] = {
374789,
375296,
375363,
},
["[DNT] Ordered Conversation Script"] = {
374791,
1255279,
1287022,
},
["First Anchor Conversation"] = {
374793,
},
["Second Anchor Conversation"] = {
374794,
},
["Third Anchor Conversation"] = {
374795,
},
["Autoriser les objectifs de chasse bonus"] = {
374800,
},
["Kill Credit - Seeds Planted [DNT]"] = {
374801,
},
["Summon Familiar Point 1 Q5"] = {
374802,
},
["[DNT] Aggro Tarasek"] = {
374804,
},
["Attaquez-moi !"] = {
374805,
},
["[DNT] Start Gleamlet Story"] = {
374807,
},
["[DNT] Start Gleamfisher Story"] = {
374808,
},
["[DNT] Kill Credit - Locus Found"] = {
374815,
},
["Rescue Marmoset [DNT]"] = {
374818,
},
["Appel du zéphyr"] = {
374823,
374852,
374853,
},
["Bombardement venteux"] = {
374824,
374829,
374831,
},
["Vaeros Carrying Whelp [DNT]"] = {
374830,
},
["Dysfonctionnement de la géosonde"] = {
374833,
},
["[DNT] Send Conditioned Event"] = {
374834,
392373,
392379,
},
["Invocation d’un vautour apprivoisé"] = {
374835,
400575,
},
["Esprit flamboyant"] = {
374840,
},
["[DNT] RIVER RAPIDS RIDE: Boat Animation"] = {
374848,
},
["[DND] Water Elemental Channel"] = {
374850,
},
["Summon Vulture [DNT]"] = {
374851,
},
["[DNT] Grove Defense Conversation"] = {
374857,
},
["[DNT]Titan Lightball Deactivated Aura"] = {
374858,
},
["Variation élémentaire"] = {
374861,
},
["Charge de grand vent"] = {
374863,
374890,
},
["Destruction primordiale"] = {
374864,
},
["Réinitialisation du personnage-joueur"] = {
374866,
},
["Ride with Gerithus Cover Spell [DNT]"] = {
374867,
385319,
},
["Invocation de Gérithus – Véhicule"] = {
374869,
385318,
},
["Incantation forcée du contrôleur du barrage de castor"] = {
374870,
},
["Skip Race Quest [dnt]"] = {
374871,
374904,
374905,
374910,
},
["[DND] Summon Mini-Boss Water 01"] = {
374877,
},
["[DND] Summon Mini-Boss Earth 01"] = {
374878,
},
["[DND] Summon Mini-Boss Fire 01"] = {
374879,
},
["[DND] Summon Mini-Boss Branching"] = {
374880,
},
["Domination brûlante"] = {
374881,
396056,
396062,
396105,
396106,
},
["Projectile de castor"] = {
374882,
},
["Esprit de trombe"] = {
374883,
},
["Grommelie"] = {
374887,
},
["Moustrèke"] = {
374889,
},
["Invocation de Mérithra – Véhicule"] = {
374891,
},
["Bien le plus précieux"] = {
374893,
},
["Cabot"] = {
374895,
471907,
},
["Entracte 01"] = {
374897,
},
["[DNT] AI Cast"] = {
374899,
403885,
403892,
403901,
403904,
404704,
422991,
450367,
474495,
1235046,
},
["Micro-rafale"] = {
374900,
374911,
388782,
},
["[DNT]Reactivate Titan Lightball"] = {
374903,
},
["Sourire béat"] = {
374906,
},
["Rôtir"] = {
374914,
374915,
},
["Domination givrante"] = {
374916,
396072,
396074,
396108,
396109,
},
["Domination terrestre"] = {
374917,
396067,
396068,
396085,
396098,
},
["Domination orageuse"] = {
374918,
396076,
396077,
396111,
396113,
},
["[DNT] Kill Credit: Totem Placed"] = {
374919,
},
["[DNT] Return Artifact"] = {
374920,
},
["Tirer sur le harpon"] = {
374924,
1263604,
},
["Lier la clé mythique au donjon Quais de Fer"] = {
374925,
},
["Lier la clé mythique au donjon Dépôt de Tristerail"] = {
374926,
},
["Longueur de la corde de harpon"] = {
374928,
1263677,
},
["Incarnation flamboyante"] = {
374929,
374930,
374931,
427948,
427957,
427960,
},
["Exclusion d’incarnation flamboyante"] = {
374932,
},
["Incarnation gelée"] = {
374933,
374934,
374935,
},
["Exclusion d’incarnation gelée"] = {
374936,
},
["Incarnation tectonique"] = {
374937,
374938,
374939,
},
["Exclusion d’incarnation tectonique"] = {
374940,
},
["Incarnation foudroyante"] = {
374941,
374942,
374943,
},
["Exclusion d’incarnation foudroyante"] = {
374944,
},
["Gains primordiaux"] = {
374945,
395009,
},
["Renforts de l’entracte supprimés"] = {
374946,
374947,
},
["Déplacement au centre"] = {
374948,
423676,
1227640,
1227963,
},
["Entracte 02"] = {
374949,
},
["[DNT] Summon Scaleguard"] = {
374950,
397745,
},
["Le poisson se débat !"] = {
374952,
},
["Egg Wagon Encounter 01 Completed [DNT]"] = {
374955,
},
["Egg Wagon Encounter 02 Completed [DNT]"] = {
374956,
},
["Bouclier de Sabellian"] = {
374958,
},
["Projection prismatique"] = {
374959,
},
["Channel: Wind to Target (Orb) [DNT]"] = {
374960,
},
["[DNT] Dummy Dest Select"] = {
374964,
408076,
},
["Channel: Wind Orb Move to Target [DNT]"] = {
374965,
},
["Le poisson s’enfuit !"] = {
374967,
386349,
},
["Spirale temporelle"] = {
374968,
375226,
375229,
375230,
375234,
375238,
375240,
375252,
375253,
375254,
375255,
375256,
375257,
375258,
},
["Forgetempête"] = {
374969,
375209,
375211,
375212,
375213,
375241,
375243,
375244,
375957,
375958,
377994,
377995,
381698,
},
["[DNT] Periodic Summon Attackers"] = {
374972,
374973,
374974,
374976,
},
["Hunting Party 001 Phase Aura"] = {
374975,
},
["[DNT]Titan Ward Ball Kill Credit 1"] = {
374978,
},
["Souffle de mort"] = {
374982,
375309,
375435,
375468,
375756,
386928,
469060,
469063,
},
["[DNT] Ohn'ahra Ritual"] = {
374984,
374987,
374988,
374995,
374996,
},
["Channel: Wind to Target (Chest to Chest) [DNT]"] = {
374985,
},
["Champ temporel de bronze"] = {
374990,
375012,
},
["Descente terminée"] = {
374991,
},
["[DNT] Q2ABC Accept Conversation"] = {
374992,
429800,
},
["Fureur de la forge"] = {
374993,
376043,
376089,
376090,
376124,
376125,
376157,
},
["Retour au départ"] = {
374994,
375585,
},
["Impaled Furbolg Visual (DNT)"] = {
374997,
},
["Monsieur Pouêt"] = {
374998,
},
["[DNT] Trigger Seshteng Clone"] = {
374999,
},
["Arcane Tome Trigger"] = {
375000,
},
["Arcane Protector Knockback [DNT]"] = {
375004,
},
["[DNT] Hold Fish Bag"] = {
375006,
},
["Cinématique : Des Dragons !"] = {
375007,
},
["[DNT] Energy Controller"] = {
375013,
376225,
387658,
420044,
421449,
436590,
442516,
471505,
474349,
1217202,
1219441,
1225414,
1239034,
1246122,
1257203,
1257511,
1257527,
1290425,
},
["Channel: Earthquake Punch [DNT]"] = {
375014,
},
["Voie de la foudre"] = {
375016,
375018,
375020,
375022,
379050,
},
["Coup de poing sismique"] = {
375017,
},
["Jeweler's Specs T2 Test"] = {
375023,
},
["Permanent Feign Death (Impaled)"] = {
375026,
},
["Summon: Egg Wagon [DNT]"] = {
375028,
},
["Channel: Earthquake Tremors [DNT]"] = {
375029,
},
["[DNT] Absorbing Boon"] = {
375030,
},
["Summon Random Gem (DNT)"] = {
375031,
},
["Assaut de Kurog"] = {
375032,
},
["Escorte de chariot"] = {
375034,
},
["Flamme spectrale"] = {
375035,
},
["Tome troublant"] = {
375036,
},
["[DNT] Imbu Headdress"] = {
375037,
},
["Make Sabellian Guardian Cast Shield [DNT]"] = {
375038,
},
["Dragon Shovel Long [DNT]"] = {
375039,
},
["Make Sabellian Guardian Stop Shield [DNT]"] = {
375040,
},
["Dragonspawn Herbalism Straw Hat [DNT]"] = {
375042,
381260,
},
["Rosanache"] = {
375043,
},
["Bunbo"] = {
375045,
},
["Skroful"] = {
375047,
},
["End Event [DNT]"] = {
375062,
392062,
},
["Lunettes « strass »"] = {
375063,
},
["Lancer de magma"] = {
375064,
375067,
375068,
375071,
422699,
},
["Tuskarr Carry Wood [DNT]"] = {
375070,
},
["[DNT]Water Elemental Beam"] = {
375073,
},
["Progression de la chasse centaure – légère"] = {
375077,
},
["Clé de la barrière du caveau"] = {
375078,
},
["Fureur tourbillonnante"] = {
375079,
375080,
},
["[DNT]Water Elemental Area Trigger Visuals"] = {
375081,
},
["Jeune araignée"] = {
375083,
452226,
},
["Phénix ailes-à-vœux"] = {
375084,
},
["Cendrel"] = {
375085,
},
["Gérald"] = {
375089,
},
["Iggy"] = {
375090,
408961,
},
["Cosmetic - Love - Mini Heart"] = {
375093,
1304236,
},
["Déchirure tendineuse"] = {
375094,
391871,
},
["Arbalète osseuse"] = {
375102,
},
["Bottes de migration en cuir"] = {
375103,
},
["Garde-poignets de migration en cuir"] = {
375104,
},
["Tunique de migration en cuir"] = {
375105,
},
["Bottes des pionniers en écailles"] = {
375106,
},
["Brassards des pionniers en écailles"] = {
375107,
},
["Gilet des pionniers en écailles"] = {
375108,
},
["Plastron lié par la vie"] = {
375109,
},
["Bottes liées par la vie"] = {
375110,
},
["Gants liés par la vie"] = {
375111,
},
["Chapeau lié par la vie"] = {
375112,
},
["Chausses liées par la vie"] = {
375113,
},
["Protège-épaules liés par la vie"] = {
375114,
},
["Ceinture liée par la vie"] = {
375115,
},
["Manchettes liées par la vie"] = {
375116,
},
["Cotte de mailles touchée par les flammes"] = {
375117,
},
["Bottines touchées par les flammes"] = {
375118,
},
["Garde-mains touchés par les flammes"] = {
375119,
},
["Casque touché par les flammes"] = {
375120,
},
["Garde-jambes touchés par les flammes"] = {
375121,
},
["Spallières touchées par les flammes"] = {
375122,
},
["Chaîne touchée par les flammes"] = {
375123,
},
["Crispins touchés par les flammes"] = {
375124,
},
["Arc de chasse au Dragon"] = {
375125,
},
["Masque résistant du combattant écarlate"] = {
375126,
},
["Plastron résistant du combattant écarlate"] = {
375127,
},
["Chausses résistantes du combattant écarlate"] = {
375128,
},
["Protège-épaules résistants du combattant écarlate"] = {
375129,
},
["Gants résistants du combattant écarlate"] = {
375130,
},
["Bottes résistantes du combattant écarlate"] = {
375131,
},
["Bandelettes résistantes du combattant écarlate"] = {
375132,
},
["Ceinture résistante du combattant écarlate"] = {
375133,
},
["Capuche adamantine du combattant écarlate"] = {
375134,
},
["Cotte de mailles adamantine du combattant écarlate"] = {
375135,
},
["Jambières adamantines du combattant écarlate"] = {
375136,
},
["Épaulettes adamantines du combattant écarlate"] = {
375137,
},
["Gantelets adamantins du combattant écarlate"] = {
375138,
},
["Bottines adamantines du combattant écarlate"] = {
375139,
},
["Crispins adamantins du combattant écarlate"] = {
375140,
},
["Ceinturon adamantin du combattant écarlate"] = {
375141,
},
["Bottes d’expulsion visqueuses"] = {
375142,
},
["Bottillons en épines toxiques"] = {
375143,
},
["Cape d’alliance en fourrure chaude"] = {
375144,
},
["Bandelettes d’esprit antique"] = {
375145,
},
["Faiseurs de boules de neige"] = {
375146,
},
["Corde de bibelots spirituels"] = {
375147,
},
["Chaperon d’esprit ardent"] = {
375148,
},
["Bottillons de compensation ardents"] = {
375149,
},
["Croquenots envenimés"] = {
375150,
},
["Bottines grêle-de-pierre acides"] = {
375151,
},
["Lasso d’esprit du vent"] = {
375152,
},
["Ruisseleuses de rosée ancestrales"] = {
375153,
},
["Poignes de rêne écailleuses"] = {
375154,
},
["Bottes de sursis ardentes"] = {
375155,
},
["Heaume de mailles ardent"] = {
375156,
},
["Garde-jambes d’alliance de la khan Sansok"] = {
375157,
},
["Ornements de croc"] = {
375159,
377708,
},
["Pièce d’armure toxique"] = {
375160,
},
["Renfort d’armure gelé"] = {
375161,
},
["Renfort d’armure féroce"] = {
375162,
},
["Renfort d’armure renforcé"] = {
375164,
},
["Tambours en cuir"] = {
375168,
},
["Tente gnolle"] = {
375171,
},
["Pouf rohart"] = {
375172,
376751,
},
["Peau carcan-de-pierre"] = {
375173,
},
["Peau tourbebourbe"] = {
375174,
},
["Peau ardente"] = {
375176,
},
["Écailles brilleterres"] = {
375178,
},
["Écailles morsure-de-givre"] = {
375179,
},
["Écailles ardentes"] = {
375180,
422836,
423704,
423705,
},
["Panier de fleurs"] = {
375181,
},
["Sac à dos durable"] = {
375182,
},
["Chapeau de dépeçage"] = {
375183,
},
["Tablier de joaillerie"] = {
375184,
},
["Gants protecteurs"] = {
375185,
},
["Blouse résistante"] = {
375186,
},
["Tablier de forge"] = {
375187,
},
["Chapeau d’alchimiste"] = {
375188,
},
["Composition florale de luxe"] = {
375189,
},
["Sac à dos renforcé"] = {
375190,
},
["Chapeau de virtuose en piégeage"] = {
375191,
},
["Tablier resplendissant"] = {
375192,
},
["Gants antichocs"] = {
375193,
},
["Blouse ouvragée"] = {
375194,
},
["Tablier ignifuge de forge"] = {
375195,
},
["Chapeau d’alchimiste expert"] = {
375196,
},
["Capuche flamboyante"] = {
375197,
377075,
377079,
381424,
},
["Tome de flétriputréscence"] = {
375199,
},
["Serre déchirante"] = {
375201,
454613,
},
["[DNT] Fish Storytime Choice"] = {
375203,
},
["[DNT]Transform Water Elementals"] = {
375206,
},
["Elemental Stomp - Jump Land"] = {
375207,
382806,
},
["Protection contre les lancers de magma"] = {
375210,
},
["[DNT]Water Walk Draenor Water Elementals"] = {
375217,
},
["Attaque nokhud"] = {
375221,
},
["Pétale"] = {
375223,
},
["[DNT]Corrupted Springwater Death"] = {
375224,
},
["Send Event Credit Large"] = {
375225,
},
["[DND] Earth Elemental Channel"] = {
375231,
},
["Éléments dormants"] = {
375233,
},
["Dracamandre perdue dans le temps"] = {
375235,
},
["Fers arcaniques"] = {
375237,
392337,
},
["[DNT] Close Rift"] = {
375239,
435396,
},
["Dracamandre rose"] = {
375242,
},
["Distribot-o-matic mod. VI"] = {
375246,
},
["Essence de putréfaction"] = {
375259,
},
["Matérialisation de flamme"] = {
375265,
},
["Lustrage de garde rubis"] = {
375269,
},
["Send Event - Bait"] = {
375271,
},
["Polished! [DNT]"] = {
375277,
425224,
},
["Tir de canon incendiaire"] = {
375279,
375280,
375281,
375282,
375283,
375286,
},
["Tuer l’agneau égaré"] = {
375284,
},
["Fireball (TEST) - ML"] = {
375287,
},
["[DNT]Water Elemental Beam Aura Cancel"] = {
375288,
},
["Tranchant gravé"] = {
375289,
375293,
},
["[DNT] Summon Deep Wyrm"] = {
375294,
},
["Flacon d’eau"] = {
375295,
},
["Ailes portatives de la Griffe noire"] = {
375298,
},
["Chaîne du coffre du Gardeterre"] = {
375300,
375301,
375304,
375305,
376895,
393152,
},
["Souffle tumultueux"] = {
375303,
375307,
375348,
375349,
376580,
377179,
377180,
384997,
},
["[DNT] Ping RP"] = {
375308,
375862,
},
["Caneton colvert"] = {
375312,
},
["Fishing (Mechagon Pole + Azsuna Bobber) [DNT]"] = {
375314,
},
["[DNT] On Abandon, Reset"] = {
375315,
375334,
1220792,
},
["Couac-E"] = {
375321,
382332,
},
["[DNT] Burst!"] = {
375325,
},
["Coffre du Gardeterre"] = {
375326,
393221,
393252,
},
["Souffle tectonique"] = {
375327,
375341,
376677,
},
["[DNT] Empty Energy"] = {
375328,
},
["Jonc élémentaire – Flamme renforcée"] = {
375335,
},
["Caneton perdu dans le temps"] = {
375336,
},
["[DNT] Ping Rymek"] = {
375340,
},
["Jonc élémentaire – Air renforcé"] = {
375342,
},
["Jonc élémentaire – Givre renforcé"] = {
375343,
},
["Canard smaragdin"] = {
375344,
},
["Jonc élémentaire - Terre renforcée"] = {
375345,
},
["Souffle océanique"] = {
375351,
375353,
376670,
},
["[DNT] Kill the Wind"] = {
375354,
},
["Canard perdu dans le temps"] = {
375355,
},
["Pierre de foyer de marcheur du temps"] = {
375357,
},
["[DNT] Generic Sound Squisher - Creature Crusher"] = {
375362,
},
["[DNT] Generic Sound Squisher - Waterfall Silencer"] = {
375364,
},
["Reviviscence"] = {
375365,
383191,
},
["Tremble-terre"] = {
375366,
440992,
},
["[DNT] Instant Transform"] = {
375367,
},
["Cosmetic - Invisibility - Naleidea Clone 4 Ready1H Breakable (Out of Combat)"] = {
375368,
},
["Anneau d’humeur merveilleux"] = {
375369,
},
["Move On [DNT]"] = {
375371,
},
["Rune de tonnerre"] = {
375373,
},
["Mal du pays"] = {
375374,
},
["Activation des runes"] = {
375375,
},
["Second-sabot"] = {
375378,
},
["Fumée de charbon"] = {
375380,
},
["Trousse de secours"] = {
375381,
},
["Kill credit: Ch 03 - 06 -  Funeral Offering"] = {
375382,
},
["[DNT] Ping Murloc"] = {
375383,
},
["[DNT] Hourglass Beam"] = {
375386,
},
["Lance de schiste"] = {
375387,
},
["Flot palpitant"] = {
375388,
375389,
},
["Arracher une mauvaise herbe"] = {
375390,
375531,
375532,
415165,
452941,
462611,
},
["Pulling Weeds [DNT]"] = {
375392,
415162,
453418,
1270896,
},
["Cœur de feu semperardent"] = {
375393,
},
["Merveilleusement inactif"] = {
375394,
},
["Étincelle de feu semperardent"] = {
375395,
375396,
},
["Réarmement rapide"] = {
375398,
},
["[DNT] - Invisible Suicide - Part 1"] = {
375400,
},
["Aventure"] = {
375402,
},
["Frénésie destructrice"] = {
375403,
},
["Look for Things [DNT]"] = {
375404,
},
["[DNT] - Invisible Suicide - Part 2"] = {
375405,
},
["Rempart d’Obsidienne"] = {
375406,
},
["Préparation de la défense"] = {
375407,
},
["[DNT] Summon Ysera"] = {
375410,
},
["Nicheur plume-noire"] = {
375413,
},
["Tourbillon d’eau"] = {
375414,
},
["10.0 Thaldraszus - Main - Ch05 - Race - Speed bump LARGER - KRB"] = {
375415,
},
["Rune de givre"] = {
375421,
},
["Grifforage"] = {
375423,
},
["[DNT] Spawn Lasher"] = {
375425,
},
["Souffle de vie"] = {
375426,
375427,
375523,
375743,
386927,
},
["Invocation de Kriss Tombalo"] = {
375440,
375442,
},
["Balayage féroce"] = {
375443,
},
["Marteau chargé de magma"] = {
375444,
},
["Vive-plume"] = {
375448,
},
["Invocation de Lubic la Commère"] = {
375454,
375456,
},
["Colère glaçante"] = {
375457,
375458,
},
["Magma visqueux"] = {
375460,
},
["zOld - [PH] White Woodpecker (REUSE)"] = {
375464,
},
["Offrande de Sansok"] = {
375466,
},
["Offrande de la khanam matra"] = {
375470,
},
["Globule de magma"] = {
375471,
375483,
375489,
},
["Offrande de Tigari"] = {
375472,
},
["Rongebois nage-dos"] = {
375473,
},
["Flammes éclair cautérisantes"] = {
375485,
375487,
},
["Portail de bronze"] = {
375488,
},
["Somnius"] = {
375496,
414994,
},
["Vents enchantés"] = {
375497,
},
["Bosko"] = {
375499,
},
["Sentinelle de flammes"] = {
375503,
375575,
375578,
},
["Appel de tourmentin"] = {
375504,
},
["[DND] Create Area Trigger - Fire in the skies"] = {
375505,
},
["Rugissement d’exaltation"] = {
375507,
375508,
},
["Emmah"] = {
375511,
},
["Invocation de Sopor"] = {
375512,
376779,
},
["Invocation de Grognon Clénigmatique"] = {
375513,
376026,
},
["Invocation de Doc la Suture"] = {
375515,
375516,
},
["Vol prolongé"] = {
375517,
},
["Kill Credit: Weeds 02 [DNT]"] = {
375518,
},
["Kill Credit: Weeds 03 [DNT]"] = {
375519,
},
["Magie naturelle"] = {
375520,
},
["[DNT] Ping Dragons"] = {
375526,
},
["Forge-montagnes"] = {
375528,
},
["[DNT]Primalist Water Sphere FX"] = {
375530,
},
["Speed 1 [DNT]"] = {
375533,
},
["Patos"] = {
375536,
},
["[DNT] Channel: Water to Target"] = {
375540,
},
["Volubilité"] = {
375542,
},
["Résistance naturelle"] = {
375544,
387227,
},
["Speed 2 [DNT]"] = {
375545,
},
["Speed 3 [DNT]"] = {
375546,
},
["Speed 4 [DNT]"] = {
375548,
},
["[DNT]Bunny Dummy Cave Aura"] = {
375552,
},
["Bérylion"] = {
375553,
},
["Combustion vivante"] = {
375554,
},
["Totem de tempête de vent"] = {
375555,
375559,
375571,
},
["Croissance luxuriante"] = {
375561,
},
["Impaled by Djaradin Spear [DNT]"] = {
375563,
},
["Blade of the Storm-Eater Visual"] = {
375564,
},
["[DNT]Water Pylon Interact Spell"] = {
375566,
},
["Poulain vorquin perdu dans le temps"] = {
375567,
},
["Lancer de râteau"] = {
375570,
},
["Insaisissable !"] = {
375572,
},
["Focalisateurs de vie"] = {
375574,
},
["Vapeur bouillante"] = {
375579,
},
["Heurt de zéphyr"] = {
375580,
376099,
376106,
376107,
376109,
376111,
376114,
389790,
390136,
},
["Portail infini"] = {
375584,
375588,
1233091,
1233092,
1256360,
},
["Dragonriding: AdvFlyLeft [DNT]"] = {
375586,
},
["Protection de vapeur"] = {
375587,
375594,
},
["[DNT] Rescuing Lukh"] = {
375589,
},
["Sol de lave"] = {
375590,
375592,
375612,
452475,
452476,
462441,
},
["[DNT]Cancel Carrying Aura"] = {
375595,
},
["Croissance erratique"] = {
375596,
375602,
375606,
},
["Blizzard intense"] = {
375599,
375621,
376671,
},
["Pallibrius"] = {
375600,
414979,
},
["Esquille"] = {
375605,
383455,
394000,
408551,
463227,
1241149,
},
["Magie bleue bouillonnante"] = {
375607,
},
["Invocation de sol de lave"] = {
375611,
445905,
},
["Focalisation gelée"] = {
375617,
},
["Charge ionisante"] = {
375620,
375630,
375631,
375634,
375637,
376581,
381401,
},
["Egg Wagon Dies [DNT]"] = {
375623,
},
["Gain Egg Wagon Death Area Trigger [DNT]"] = {
375624,
},
["Orbes enflammés"] = {
375632,
410542,
429875,
},
["[PH] Orb Spell"] = {
375635,
375640,
375641,
375643,
},
["Egg Wagon Death Ping [DNT]"] = {
375639,
},
["Kobaldt"] = {
375642,
},
["[PH] Brown Flowered Porcupine"] = {
375644,
},
["Sables flottants"] = {
375646,
},
["Éruption sauvage"] = {
375647,
375650,
375652,
412413,
412417,
412419,
},
["Sables de renforcement"] = {
375648,
375651,
},
["Terre imprégnée"] = {
375649,
},
["Flying Creatures: FlySitGroundDown  [DNT]"] = {
375658,
},
["On Start [DNT]"] = {
375661,
395850,
},
["Egg Wagon Death Insurance Ping [DNT]"] = {
375662,
},
["Dragonriding: Settle (One-Shot) [DNT]"] = {
375663,
},
["[DNT] Ezrigeth Personal Phase"] = {
375665,
},
["Dragonriding : FlyToGroundSettle [DNT]"] = {
375666,
},
["Gnoll 01 Hit [DNT]"] = {
375667,
},
["Gnoll 02 Hit [DNT]"] = {
375668,
},
["[DND] Create Area Trigger - Turret"] = {
375669,
},
["Entrave de glace"] = {
375671,
},
["Gnoll 03 Hit [DNT]"] = {
375673,
},
["Sneaky Phial Duration Enforcer (DNT)"] = {
375674,
},
["[DNT] Cancel Personal Phase"] = {
375675,
},
["Envoi de familier"] = {
375676,
},
["On Ready[DNT]"] = {
375677,
},
["Remove all Debuffs [DNT]"] = {
375678,
},
["Read Magical Tome(01) (ChannelDirected) [DNT]"] = {
375679,
},
["Appliquer la jarre d’épices"] = {
375680,
375681,
375723,
},
["Explorers Wagon Loaded with Dragon Crate [DNT]"] = {
375682,
},
["Tempête supérieure"] = {
375683,
388650,
},
["Magie incendiaire"] = {
375684,
},
["Generic Cast Bronze Magic[DNT]"] = {
375688,
434527,
},
["Souffle incandescent"] = {
375689,
375690,
375691,
},
["Event Conversation"] = {
375692,
375693,
375741,
375745,
376916,
376919,
376985,
376986,
},
["Sauvagerie des tempêtes"] = {
375694,
},
["[DNT] Lukh visibility"] = {
375695,
},
["Player Condition Test Aura [DNT]"] = {
375696,
},
["[DND] Fire Elemental Channel"] = {
375697,
},
["Kurog invoque la tempête"] = {
375704,
},
["Spyragos"] = {
375707,
},
["Tourmentin primordial"] = {
375713,
},
["Frappe lourde"] = {
375719,
387083,
429576,
1231049,
},
["Battlefield - While Running In [DNT]"] = {
375720,
},
["Explosion d’essence d’azur"] = {
375721,
},
["Raffinage de peaux – |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
375731,
440929,
},
["Rituel de stase"] = {
375732,
375738,
},
["Lance bénie par le vent"] = {
375734,
},
["[DNT] Create Healing Trigger"] = {
375735,
},
["[DNT] Create Debuff Trigger"] = {
375737,
},
["(Cosmetic) Blazing Hammer"] = {
375739,
375742,
},
["[DNT] Breath of Life"] = {
375744,
},
["[DNT] Summon Healing Bunny"] = {
375746,
},
["(Cosmetic) Might of the Forge"] = {
375747,
375755,
},
["Éruption des arcanes"] = {
375749,
385037,
385041,
385075,
385076,
385077,
385078,
385079,
398978,
398980,
474414,
1228264,
1246208,
},
["Vapeurs du chaudron"] = {
375753,
391427,
},
["Piège à mammouth"] = {
375754,
375803,
},
["Tranche d’éternité"] = {
375757,
},
["[DNT] Summon Debuff Bunny"] = {
375758,
},
["Marteau en bois gnoll"] = {
375759,
},
["[DNT] Breath of Death"] = {
375760,
},
["[DNT] Periodic Breath of Life"] = {
375761,
},
["[DNT] Periodic Breath of Death"] = {
375762,
},
["Raffinage de peaux – |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
375763,
440934,
},
["Appliquer le panier d’épices"] = {
375764,
375765,
375766,
},
["Hurlements du Vide"] = {
375767,
393919,
},
["Souffle électrique"] = {
375768,
406706,
},
["Appliquer le chaudron d’épices"] = {
375769,
375771,
375774,
},
["Appât à maquereau ventrécaille"] = {
375773,
375779,
},
["[DNT] Strafe Test"] = {
375775,
},
["Causalité"] = {
375777,
},
["Appât à piranha mille-morsures"] = {
375781,
375782,
},
["Appât à tête-de-Dragon temporel"] = {
375784,
375786,
},
["Appât à poisson-hérisson céruléen"] = {
375785,
375787,
},
["Conversation: Left A [DNT]"] = {
375788,
},
["Conversation: Left B [DNT]"] = {
375790,
},
["Despawn Summons - quest abandon spell [DNT]"] = {
375791,
},
["Présence foudroyante"] = {
375792,
396232,
396233,
},
["Essence de sable"] = {
375793,
},
["Tonique shikaar"] = {
375794,
},
["Charme plume-d’aigle"] = {
375795,
},
["Animosité"] = {
375797,
},
["Conversation: Right [DNT]"] = {
375800,
},
["Channel: Carry Raw Meat [DNT]"] = {
375804,
408191,
},
["Cosmetic Timer Overhead"] = {
375807,
},
["Channel: Carry Cooked Meat [DNT]"] = {
375808,
424013,
},
["Lien de la garde-couvée"] = {
375809,
396175,
396177,
},
["Channel: Carry Dead Drakonid [DNT]"] = {
375811,
},
["[DNT] Summon tuskarr Warrior"] = {
375814,
},
["Menace draconienne"] = {
375815,
},
["[DNT] Summon Tuskarr Warrior"] = {
375816,
},
["Transport de victime"] = {
375817,
},
["[DNT] Channel: Water Orb"] = {
375818,
},
["Conversation: Wrathion Leaves [DNT]"] = {
375822,
},
["Garde-couvée"] = {
375823,
376733,
376995,
381429,
381431,
398953,
398975,
398976,
399976,
399977,
399978,
399989,
399992,
399994,
399995,
399996,
399997,
399998,
399999,
400001,
400002,
400003,
400005,
400041,
400042,
400044,
400045,
400211,
400212,
400213,
400214,
400216,
400545,
},
["Présence éclatante"] = {
375824,
396220,
396222,
},
["Djaradin Execute [DNT]"] = {
375826,
},
["Présence torride"] = {
375828,
396197,
396201,
},
["Fureur de la Mère-de-la-Nichée"] = {
375829,
},
["Éruption émergente"] = {
375830,
375847,
375848,
375850,
375851,
},
["Grand bâton de la garde-couvée"] = {
375832,
375834,
375842,
375843,
375946,
379416,
380175,
380178,
380488,
381354,
392310,
},
["Carry Black Dragon Eggs [DNT]"] = {
375833,
},
["Execute Flavor Trigger [DNT]"] = {
375836,
},
["Lapis cristallin"] = {
375845,
},
["[DNT]Mara Channel"] = {
375849,
},
["Channel: Carry Dragon Crystal [DNT]"] = {
375853,
},
["[DNT] Throw Chakram"] = {
375854,
},
["Jarre à insectes de Keshki"] = {
375855,
},
["[DNT] Conjure Sun Orb"] = {
375856,
},
["Channel: Throw Dragon Crystal [DNT]"] = {
375857,
},
["Kill Credit: Weapons [DNT]"] = {
375859,
},
["[DNT] Channel: Earth (ChannelCastOmni)"] = {
375861,
},
["Grand bâton de focalisation"] = {
375863,
381447,
1226487,
},
["Start RP [DNT]"] = {
375866,
399050,
403718,
418768,
422482,
422496,
423893,
},
["Griffes de pierre mortelles"] = {
375870,
378783,
378784,
380180,
},
["Fureur de la garde-couvée"] = {
375879,
},
["[DNT] Generic Sound Squisher - Wind Silencer"] = {
375880,
},
["Courroux du grand bâton"] = {
375882,
375883,
375889,
390710,
398443,
},
["Planter une bannière (incantation)"] = {
375885,
},
["Clairvoyance ténébreuse"] = {
375888,
375981,
1287613,
},
["[DNT] Throw Meat"] = {
375895,
375897,
},
["[DNT]Cancel Mara's Beam"] = {
375896,
},
["Jet de feu"] = {
375898,
375899,
375934,
376248,
378130,
378131,
378132,
},
["Sauvegarder le scénario GUID"] = {
375906,
},
["Carte au trésor : les rivages de l’Éveil"] = {
375918,
},
["Carte au trésor : Thaldraszus"] = {
375920,
387040,
},
["À dos de Ko"] = {
375921,
},
["Removing Egg [DNT]"] = {
375925,
},
["Carte au trésor : la travée d’Azur"] = {
375926,
},
["Rétrécissement masqué"] = {
375930,
412585,
412586,
},
["Grillade"] = {
375932,
375933,
},
["Phéromones en bouteille"] = {
375935,
383128,
},
["[DNT] Channel Water: Pylon"] = {
375940,
},
["Channel: Lava Beam [DNT]"] = {
375941,
},
["Putréfaction"] = {
375942,
376140,
378060,
383173,
383358,
1244332,
1244334,
1245051,
1245055,
1253222,
},
["Afflux glacial"] = {
375951,
375952,
375954,
386559,
386562,
386612,
395426,
454668,
454671,
},
["Tourelle de feu"] = {
375959,
375975,
375977,
},
["Lava Trail [DNT]"] = {
375960,
},
["Vignette de dent de sabre"] = {
375966,
},
["Vignette de trotte-bois"] = {
375980,
},
["[DNT]Visual"] = {
375987,
1264324,
},
["Balayage assuré"] = {
375988,
},
["Appeler Mérithra"] = {
375992,
376006,
376011,
},
["Graines enchantées"] = {
375993,
376004,
376005,
376007,
376010,
376012,
},
["Terreur inférieure"] = {
375997,
375998,
},
["Frénésie inférieure"] = {
375999,
376000,
},
["[DNT] Kill Credit (Eager)"] = {
376001,
},
["Réanimer l’animal"] = {
376002,
},
["Totem Binding Eagle [DNT]"] = {
376009,
},
["Incubation rapide"] = {
376016,
376073,
376074,
376077,
376160,
376198,
376214,
376255,
376256,
376592,
376599,
380181,
},
["[DNT] Boss Ward - Apply Max Stacks"] = {
376017,
},
["Invocation de la khanam matra"] = {
376018,
376019,
376294,
390809,
390811,
},
["End RTC: Ruby Oathstone [DNT]"] = {
376021,
},
["Start RTC: Raszageth Arrival [DNT]"] = {
376022,
},
["Start RTC: Ruby Oathstone [DNT]"] = {
376023,
},
["Revitalisation rouge"] = {
376024,
},
["Invocation de Pétar Faibléclat"] = {
376025,
376028,
},
["Vol dynamique"] = {
376027,
406095,
415581,
445964,
459188,
1227904,
},
["Avatar de la tempête"] = {
376030,
376033,
437134,
},
["Rapport de Belika"] = {
376040,
},
["« Motivation »"] = {
376051,
},
["Aura de la tempête"] = {
376052,
},
["[DNT]Water Elemental Channel"] = {
376057,
},
["Vendémion invoqué"] = {
376064,
},
["Raven Transform [DNT]"] = {
376065,
},
["Châtiment de la tempête"] = {
376069,
},
["Channel: Red Dragon Magic (ChannelCastOmni) [DNT]"] = {
376071,
},
["[DNT] Kill Credit: Frogs Released"] = {
376072,
},
["Lance du champion"] = {
376079,
376080,
376081,
376083,
376084,
1261759,
1271980,
1271981,
1271982,
},
["Chaîne de lance du champion"] = {
376085,
},
["Inclinaison du prisme"] = {
376092,
},
["Rapport de Tomul"] = {
376093,
},
["Ruine de Raszageth"] = {
376094,
376095,
},
["Rapport de Seshteng"] = {
376096,
386067,
},
["Convergent Prism - Beam Visual (Red) (DNT)"] = {
376100,
},
["Life Pools Landing Timeline Scene [DNT]"] = {
376108,
},
["Attack2HL>CombatWound/Parry2HL"] = {
376110,
},
["Sparring Aura: Attack2HL (Wound/Parry)[DNT]"] = {
376112,
},
["Souffle de vent"] = {
376115,
463135,
465539,
1216765,
1217137,
},
["Cosmetic - Storm State and Name Override [DNT]"] = {
376116,
},
["Ignorer le combat jusqu’à 90% des PV"] = {
376119,
},
["Contrecoup du rempart"] = {
376123,
},
["End RTC: Alexstrasza Wrathion Argument [DNT]"] = {
376130,
},
["Start RTC: Alexstrasza Wrathion Argument [DNT]"] = {
376131,
},
["Régénération de trotte-bois"] = {
376132,
},
["Life Pools Landing Timeline Scene End [DNT]"] = {
376135,
},
["Summon Laser Stalker (DNT)"] = {
376136,
},
["Nuage miasmatique asphyxiant"] = {
376137,
376149,
376170,
454584,
454589,
},
["Ping Eagle [DNT]"] = {
376139,
},
["Invocation d’outils enchantés"] = {
376142,
},
["Talk>Salute [DNT]"] = {
376143,
},
["[DNT] Summon decay ooze"] = {
376145,
},
["Talk>Cheer [DNT]"] = {
376146,
},
["Conversation Aura: Talk/Salute/Cheer/Laugh [DNT]"] = {
376147,
},
["Clarté spirituelle"] = {
376150,
},
["Sifflet à mule de bât"] = {
376152,
},
["Rotation du prisme"] = {
376155,
},
["Gueule colossale"] = {
376156,
},
["Channel: Centaur Dig [DNT]"] = {
376161,
},
["Fouille de chien de l’enfer"] = {
376162,
},
["Arcana instinctive"] = {
376164,
},
["Repoussement auto 20-50"] = {
376165,
384077,
1213574,
},
["Héritage draconique"] = {
376166,
},
["Lancer de décoction expérimentale"] = {
376169,
},
["Activation du prisme"] = {
376172,
},
["Zone d’éternité"] = {
376177,
376271,
376273,
376325,
376350,
},
["Convergent Prism - Beam Visual (Green) (DNT)"] = {
376178,
},
["Restitution de vie"] = {
376179,
},
["Convergent Prism - Beam Visual (Blue) (DNT)"] = {
376180,
},
["Invocation du souffle de vent"] = {
376181,
},
["Yeux de l’aigle"] = {
376185,
1236700,
1236701,
},
["Affinité primordiale"] = {
376187,
376574,
376575,
376577,
376578,
376579,
377329,
},
["Orbe d’éternité"] = {
376188,
376194,
376292,
376293,
376319,
376321,
},
["Putréfaction galopante"] = {
376190,
},
["Transformation de putréfaction"] = {
376191,
376201,
},
["Inverser le cours du temps"] = {
376197,
376205,
376208,
376209,
376211,
455346,
},
["Le pouvoir de l’eau"] = {
376206,
376226,
},
["Mal retardé"] = {
376207,
1239574,
},
["Enchaînement d’âme de drake"] = {
376215,
},
["Rapport de Mérithra"] = {
376216,
},
["État de visuel de fantôme ténébreux, bleu avec fers"] = {
376217,
},
["Salve de traits de vapeur"] = {
376218,
376222,
376223,
376230,
},
["Dreadlord Transform Visual"] = {
376219,
},
["Camp Nowhere Quest Aura [DND]"] = {
376220,
},
["Ent putréfié"] = {
376227,
},
["Glaives de guerre d’Azzinoth"] = {
376228,
381618,
},
["Détection d’énergie d’âme"] = {
376229,
},
["Jet de putréfaction"] = {
376231,
376797,
376811,
},
["Camp Antonidas Quest Aura [DND]"] = {
376232,
},
["Bague de nouveau départ"] = {
376233,
},
["Iskaara Quest Aura [DND]"] = {
376234,
},
["Ronin's Shield Quest Aura [DND]"] = {
376235,
},
["Sphère résonnante"] = {
376236,
},
["Enseignements de Nozdormu"] = {
376237,
},
["Période de grâce"] = {
376239,
},
["Magie intemporelle"] = {
376240,
},
["Annuler l’incantation : Défier la Griffe noire"] = {
376243,
},
["Water Elemental Spell>Dodge [DNT]"] = {
376244,
},
["Sparring Aura: AttackUnarmed/Water Elemental Spell [DNT]"] = {
376245,
},
["Ordre runique"] = {
376251,
},
["Lien-de-vie"] = {
376252,
},
["[DNT] Spar"] = {
376253,
376254,
},
["[DNT/Unused] AI Cast Flowery"] = {
376261,
},
["[DNT] Kill Credit (Froggy)"] = {
376262,
},
["[DNT]Leave Area, play RTC1"] = {
376265,
},
["Timeport to Temporal Conflux from race/Black Empire end [DNT]"] = {
376269,
},
["[DNT] Kill Credit (Caring)"] = {
376270,
},
["Channel: Water from Target, Steam on target [DNT]"] = {
376275,
},
["Commotion violente"] = {
376276,
376279,
378833,
381781,
382094,
383415,
387394,
390480,
1300660,
},
["Chasse de prédateur"] = {
376281,
376283,
385742,
},
["Preuve de prouesse"] = {
376282,
376284,
},
["Cor de défi"] = {
376286,
},
["Invocation de Taïvan"] = {
376288,
381939,
381940,
387164,
387825,
387885,
388910,
388934,
389361,
389362,
397181,
397200,
397203,
},
["Summon Storm Elemental [DNT]"] = {
376289,
},
["Peur du vortex"] = {
376290,
},
["Vortex irrésistible"] = {
376291,
},
["[DNT]Podlings Throwing Things"] = {
376297,
},
["Exclamation>Laugh [DNT]"] = {
376298,
},
["Exclamation>No [DNT]"] = {
376299,
},
["Exclamation>Yes [DNT]"] = {
376301,
383206,
},
["Invocation de Basilton"] = {
376302,
},
["Conversation Aura: Talk/Point/Question/Exclaim [DNT]"] = {
376303,
459737,
},
["Channel: Water, swirl on target  [DNT]"] = {
376305,
},
["[DNT] Summon Eagle"] = {
376314,
},
["Charge fulminante"] = {
376315,
377467,
377755,
377881,
377885,
377886,
377888,
377889,
377893,
378829,
399346,
},
["Grimoire de monte"] = {
376316,
376320,
},
["But de feu"] = {
376317,
},
["Grimoire de contrôle"] = {
376318,
},
["Démarrage de quête : comptoir (didactique et mensuelle)"] = {
376322,
},
["Sulfuras, Main de Ragnaros"] = {
376328,
376409,
376414,
376420,
376428,
},
["Kill Credit: Fly to Obsidian Bulwark [DNT]"] = {
376338,
},
["Drawing Eagle Magic [DNT]"] = {
376339,
},
["Channel: Frost Breath to Target [DNT]"] = {
376340,
421625,
},
["Despawn Guardians [DNT]"] = {
376341,
397395,
},
["Maintain Scenario (Power Struggle)"] = {
376342,
},
["Apprendre des techniques de chasse shikaar"] = {
376344,
},
["Rayon d’air cosmétique"] = {
376348,
},
["CTR : activation de la pierre de vœu"] = {
376352,
},
["Channel: Chain of Ice, Self [DNT]"] = {
376353,
},
["Rayon de foudre cosmétique"] = {
376358,
},
["Fireflies [DNT]"] = {
376360,
},
["Dragonspawn Red Flower Crown [DNT]"] = {
376364,
},
["Dragonspawn Glasses  [DNT]"] = {
376365,
},
["[DNT] Quest Shader"] = {
376371,
},
["À la dérive"] = {
376372,
1217321,
1217616,
1217623,
1313487,
},
["Summon Brackenhide Romp Questgivers (DNT)"] = {
376373,
376477,
376479,
376480,
},
["Marque de mort d’Arlin"] = {
376374,
},
["[DNT] Kill Credit + Fade"] = {
376375,
},
["Stand (Var 0 Only, LUltra Low Prio) [DNT]"] = {
376377,
},
["Channel: Arcane Chaos [DNT]"] = {
376378,
},
["Arcane Chaos [DNT]"] = {
376379,
},
["Soif de guerre"] = {
376380,
},
["Tiered Medallion Setting - Upgrade"] = {
376382,
376383,
376384,
376408,
376410,
376411,
376412,
376413,
},
["Time Punch Cover [DNT]"] = {
376386,
},
["[DNT] Ward Remove Stack"] = {
376387,
},
["[DNT] OOC Heal"] = {
376388,
376390,
376391,
},
["Déflagration des arcanes"] = {
376389,
376818,
377268,
377269,
377691,
378312,
378314,
382638,
382639,
382872,
394566,
394569,
394720,
396340,
396345,
400569,
427885,
1239718,
1251215,
1251216,
},
["Désorientation"] = {
376392,
382025,
385185,
1243388,
1243389,
},
["Course rapide"] = {
376393,
390481,
390485,
391738,
392592,
392629,
},
["[DNT] Ward Remove Proc Aura"] = {
376394,
},
["[DNT] Q2AB Completed Conversation"] = {
376395,
},
["But de vent"] = {
376396,
},
["[DNT] Q2AB Accept Conversation"] = {
376398,
},
["Arcane Blast (DNT)"] = {
376415,
376419,
},
["Hornswog Name Override [DNT]"] = {
376417,
},
["Time Punch [DNT]"] = {
376421,
376427,
376433,
376454,
376455,
376460,
376461,
376464,
376465,
376485,
376486,
377121,
377188,
377193,
377200,
377202,
377207,
377208,
377212,
377213,
377215,
377216,
377224,
377225,
377232,
377235,
377240,
377241,
377248,
377249,
377285,
377286,
377287,
377288,
377289,
377290,
377291,
377292,
377293,
377294,
377296,
377297,
377298,
377299,
377300,
377301,
377302,
377303,
377304,
377306,
377307,
386409,
388052,
388216,
389468,
389469,
389471,
394116,
394122,
394124,
394128,
394672,
394674,
394696,
394697,
394793,
394796,
394908,
394909,
395447,
395728,
395735,
},
["Fléchette d’eau"] = {
376426,
1240178,
},
["Enveloppe terreuse"] = {
376430,
391055,
391056,
},
["Chair en dissolution"] = {
376431,
},
["Emulsifying Wave"] = {
376432,
},
["Cosmetic - Attack 1H [DNT]"] = {
376436,
},
["Cor de puissance"] = {
376438,
},
["Charge de tome"] = {
376439,
},
["[DNT] Clans of the Plains - Quest Launch"] = {
376440,
},
["Poignard draconique"] = {
376441,
},
["Open Garrision Tree [DNT]"] = {
376443,
376476,
378853,
},
["Tiered Medallion Setting - No More Upgrades"] = {
376447,
},
["Teleport to Conservatory Outpost [DNT]"] = {
376451,
},
["Boule de neige surprise"] = {
376958,
377028,
},
["Raszageth contre Ébyssian - nettoyage"] = {
376459,
},
["Windfiend Summoning Trigger Visual"] = {
376462,
},
["Apparition de gelées"] = {
376463,
},
["[DNT]Podlings Riding Vorquin"] = {
376466,
},
["Chasseur blessé"] = {
376468,
},
["Flot courroucé"] = {
376469,
},
["Rituel de putréfaction"] = {
376474,
422538,
423198,
436844,
},
["Envolée de Sélistra, camériste de la reine"] = {
376478,
},
["[DNT] Kill Credit: Khansguard Akato"] = {
376481,
},
["[DNT] Play RTC: MOK - Meeting of Khans"] = {
376482,
},
["[DNT]Fire Elementals Throwing Things"] = {
376483,
},
["Rituel corrompu"] = {
376488,
},
["Glowy [DNT]"] = {
376489,
377508,
},
["Scare Ducks [DNT]"] = {
376490,
},
["Chaperon de déferlement temporel"] = {
376492,
393825,
},
["Amict des bleus"] = {
376493,
387143,
387144,
},
["Liens de gesticulation ardents"] = {
376494,
387134,
},
["Jambards des possibles ardents"] = {
376495,
387307,
387318,
387324,
387334,
},
["Semelles de Dragon bleu"] = {
376496,
383200,
},
["Garde-poignets de dilatation temporelle alliés"] = {
376497,
},
["Robe en trame-d’azur"] = {
376500,
},
["Mules en trame-d’azur"] = {
376501,
},
["Mantelet en trame-d’azur"] = {
376502,
},
["Gants en étoffe-du-temps"] = {
376503,
},
["Jambières en étoffe-du-temps"] = {
376504,
},
["Écharpe en étoffe-du-temps"] = {
376505,
},
["Cape de géomètre sur mesure"] = {
376506,
},
["Robe de géomètre en tissu"] = {
376507,
},
["Bottines de géomètre en tissu"] = {
376508,
},
["Poignets de géomètre en tissu"] = {
376509,
},
["Châle en trame-sauvage chatoyante"] = {
376510,
},
["Habits en trame-sauvage chatoyante"] = {
376511,
},
["Mules en trame-sauvage chatoyante"] = {
376512,
},
["Protège-mains en trame-sauvage chatoyante"] = {
376513,
},
["Bassinet en trame-sauvage chatoyante"] = {
376514,
},
["Pantalon en trame-sauvage chatoyante"] = {
376515,
},
["Épaulières à pointes en trame-sauvage chatoyante"] = {
376516,
},
["Ceinturon en trame-sauvage chatoyante"] = {
376517,
},
["Bandelettes en trame-sauvage chatoyante"] = {
376518,
},
["Pelisse du combattant écarlate en trame-sauvage"] = {
376519,
},
["Tunique du combattant écarlate en trame-sauvage"] = {
376520,
},
["Bottines du combattant écarlate en trame-sauvage"] = {
376521,
},
["Gants du combattant écarlate en trame-sauvage"] = {
376522,
},
["Chaperon du combattant écarlate en trame-sauvage"] = {
376523,
},
["Jambières du combattant écarlate en trame-sauvage"] = {
376524,
},
["Protège-épaules du combattant écarlate en trame-sauvage"] = {
376525,
},
["Écharpe du combattant écarlate en trame-sauvage"] = {
376526,
},
["Poignets du combattant écarlate en trame-sauvage"] = {
376527,
},
["Sac en trame-sauvage"] = {
376528,
},
["Sac d’expédition en trame-d’azur"] = {
376529,
},
["Bandage en trame-sauvage"] = {
376530,
},
["Bannière d’exploration en herboristerie"] = {
376531,
387218,
387229,
387249,
387251,
387255,
387257,
},
["Bannière d’exploration en géologie"] = {
376532,
387909,
387911,
387933,
387934,
387935,
387937,
},
["Chiffon de polissage abrasif"] = {
376533,
},
["Chiffon de polissage chatoyant"] = {
376534,
},
["Fil de broderie ardent"] = {
376535,
},
["Fil de broderie chromatique"] = {
376536,
},
["Fil de broderie scintillant"] = {
376537,
},
["Fil ensorcelé chatoyant"] = {
376538,
387284,
387285,
387286,
},
["Fil ensorcelé gelé"] = {
376539,
387291,
387293,
387294,
},
["Fil ensorcelé temporel"] = {
376540,
387295,
387296,
387298,
387302,
387303,
387306,
},
["Doublure en soie bleue"] = {
376541,
387335,
387339,
396377,
},
["Bandelettes de bronze"] = {
376542,
388069,
388081,
388083,
396442,
},
["Robe d’alchimie en trame-sauvage"] = {
376543,
},
["Robe de virtuose en alchimie en trame-sauvage"] = {
376544,
},
["Blouse de couture en trame-sauvage"] = {
376545,
},
["Habits de couture en tissu draconique"] = {
376546,
},
["Toque en trame-sauvage"] = {
376547,
},
["Toque de virtuose en trame-sauvage"] = {
376548,
},
["Chapeau d’enchantement en trame-sauvage"] = {
376549,
},
["Chapeau de virtuose en enchantement en trame-sauvage"] = {
376550,
},
["Coiffe de pêche en trame-sauvage"] = {
376551,
},
["Coiffe de virtuose en pêche en trame-sauvage"] = {
376552,
},
["Chapeau de jardinage en trame-sauvage"] = {
376553,
},
["Chapeau de virtuose en jardinage en trame-sauvage"] = {
376554,
},
["Rouleau de trame-sauvage"] = {
376555,
},
["Rouleau de trame-d’azur"] = {
376556,
},
["Rouleau d’étoffe-du-temps"] = {
376557,
},
["Rouleau de trame-sauvage chatoyante"] = {
376558,
},
["Rouleau de trame-sauvage ardente"] = {
376559,
},
["Sac de composants à coutures simples"] = {
376560,
},
["Sac de composants en étoffe-du-temps"] = {
376561,
},
["Détissage des îles aux Dragons"] = {
376562,
},
["Maniement de ciseaux de couture en draconium"] = {
376563,
},
["Maniement de ciseaux de couture en khaz’gorite"] = {
376564,
},
["Canard en peluche"] = {
376565,
},
["Linceul lugubre"] = {
376566,
383503,
},
["Coussin de voyage temporel"] = {
376567,
387288,
},
["Coussin de froid"] = {
376568,
387381,
},
["Tonnelle pliante"] = {
376569,
},
["Tente d’exploration de l’expédition du Dracaret"] = {
376570,
},
["Dragonriding: AdvFlyFlap (One-Shot) [DNT]"] = {
376572,
},
["Dragonriding: AdvFlySlowFall [DNT]"] = {
376573,
},
["Mâchoire d’Ébyssian"] = {
376576,
},
["Diamant insondable combiné"] = {
376582,
377219,
377470,
377471,
377472,
},
["Ego grandissant"] = {
376583,
376584,
},
["Retreat to Back"] = {
376586,
},
["Retreat to Escape"] = {
376587,
},
["[DNT] Summon Bronze Temple Crystal - No Timeling"] = {
376588,
},
["Start RTC: Alexstrasza Raszageth Fight [DNT]"] = {
376595,
},
["[DNT] Allow Power Crystal Re-Summon"] = {
376596,
},
["Activer les objectifs de chasse bonus"] = {
376597,
},
["[DNT] Ch 4 - Q03 - Despawn Chunks"] = {
376598,
},
["Arcanobombe"] = {
376600,
376607,
},
["Fierté anéantie"] = {
376601,
},
["Au rapport"] = {
376603,
},
["Maintain Amella Outside Wingrest Embassy [DNT]"] = {
376606,
},
["Force Fly Anim Tier In Combat Aura"] = {
376608,
},
["Raffinage de cuir – |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
376611,
440937,
},
["Raffinage de cuir – |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
376612,
440938,
},
["Raffinage d’écailles – |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
376613,
},
["Raffinage d’écailles – |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
376614,
},
["Le troisième gardien"] = {
376616,
},
["Garde-bras du combattant écarlate en draconium"] = {
376617,
},
["Cuirasse du combattant écarlate en draconium"] = {
376618,
},
["Gantelets du combattant écarlate en draconium"] = {
376619,
},
["Grèves du combattant écarlate en draconium"] = {
376620,
},
["Heaume du combattant écarlate en draconium"] = {
376621,
},
["Espauliers du combattant écarlate en draconium"] = {
376622,
},
["Solerets du combattant écarlate en draconium"] = {
376623,
},
["Sangle du combattant écarlate en draconium"] = {
376624,
},
["Start Conversation: Talking Heads 1 [DNT]"] = {
376625,
414498,
},
["Start Conversation: Talking Heads 2 [DNT]"] = {
376626,
415378,
},
["Start Conversation: Talking Heads 3 [DNT]"] = {
376627,
415380,
},
["Killed 3 Shamans Convo (DNT)"] = {
376631,
},
["Rayon d’esprit arcanique"] = {
376632,
376633,
377568,
388587,
388592,
},
["Lance de fer"] = {
376634,
376644,
376660,
376686,
376812,
},
["Immunité à la tempête"] = {
376639,
},
["Channel: Carry Rack Spear [DNT]"] = {
376641,
},
["Don des aspects"] = {
376643,
},
["Déguisement gobelin"] = {
376646,
},
["Summon Lunker (cap)"] = {
376647,
},
["[DNT] Summon Horse"] = {
376650,
},
["Pomme aigre"] = {
376662,
},
["Perchoir d’ohuna"] = {
376664,
},
["Hall of Aspects Attacker Ping 1"] = {
376667,
},
["Conversation 02 [DNT]"] = {
376672,
},
["Conversation 03 [DNT]"] = {
376673,
},
["Conversation 04 [DNT]"] = {
376674,
},
["Connaissances des marcheurs du temps"] = {
376675,
376682,
383034,
385625,
},
["Tempête de Raszageth"] = {
376680,
},
["Cavalcade de fer"] = {
376683,
376684,
376685,
376687,
376688,
376761,
},
["Imprégnation primaliste"] = {
376690,
},
["Égide du temps"] = {
376691,
376693,
},
["Sendrax: Run Away [DNT]"] = {
376692,
},
["Any Book Collected [DNT]"] = {
376694,
},
["Piège temporel"] = {
376696,
},
["Conversation: Lava Pylon Warning [DNT]"] = {
376701,
},
["Sendrax is Tanking [DNT]"] = {
376702,
},
["Dead [DNT]"] = {
376704,
},
["Bouclier crépitant"] = {
376705,
376724,
},
["Cancel Egg Aura + Despawn Egg [DNT]"] = {
376707,
},
["Xius [DNT]"] = {
376709,
},
["Akxall [DNT]"] = {
376710,
},
["Zahkrana [DNT]"] = {
376711,
},
["Mother Elion [DNT]"] = {
376712,
},
["Bring Majordomo in [DNT]"] = {
376713,
},
["Channel: Sharpen Sword [DNT]"] = {
376715,
},
["Vents tempétueux"] = {
376726,
376728,
376729,
376730,
376732,
1288864,
1288869,
1288873,
1288874,
1288885,
1289754,
1289755,
1289756,
1289758,
1289761,
1310720,
1311805,
1311808,
},
["Arcane Shield (DNT)"] = {
376740,
377774,
377778,
377799,
},
["[DNT] Card script"] = {
376741,
},
["Cancel: Invis [DNT]"] = {
376745,
400653,
},
["Spawn In Visuals (From Point) [DNT]"] = {
376746,
},
["Periodic Blasts (DNT)"] = {
376748,
},
["Make Invis [DNT]"] = {
376749,
},
["Souffle de drake"] = {
376750,
376752,
376789,
377319,
377873,
378318,
391423,
391424,
391452,
391454,
393403,
},
["Attaque de puissante trombe"] = {
376758,
},
["Baguette de négation"] = {
376762,
376773,
379020,
},
["Formation de base"] = {
376764,
},
["Channel: Lavastorm [DNT]"] = {
376765,
},
["Holding Offering - Right Hand (DNT)"] = {
376775,
},
["Bases du vol dynamique"] = {
376777,
441143,
},
["Bouclier de magma"] = {
376780,
379420,
},
["Autolevel up to 65 (DNT)"] = {
376782,
},
["[DNT] Sit Ground Channel"] = {
376790,
},
["Pile de trésors"] = {
376791,
},
["Cosmetic - Sleep Zzz Breakable (Djaradin)"] = {
376792,
},
["Lancer l’offrande"] = {
376793,
},
["Apparition d’une balle"] = {
376794,
376795,
1270603,
},
["Carrying Argali  [DNT]"] = {
376796,
},
["OnLunkerr Handler (Harpooned!)"] = {
376798,
},
["Focalisation terrestre"] = {
376799,
376800,
376803,
},
["Croc coloré d’Ekrazathal"] = {
376801,
},
["Channel: Lava (ChannelCastDirected) [DNT]"] = {
376804,
},
["Cor de la grande chasse"] = {
376806,
376810,
},
["Drake Ping (DNT)"] = {
376813,
377872,
378320,
},
["Élixir de bravoure"] = {
376814,
},
["Summon Toddy (Aspects)"] = {
376816,
},
["Application de renfort d’armure gelé"] = {
376819,
376845,
376847,
},
["Ping Toddy Entry (Aspects)"] = {
376820,
},
["Ping Toddy Starts Event"] = {
376821,
},
["Application de renfort d’armure féroce"] = {
376822,
376844,
376848,
},
["Unité touchée par l’offrande"] = {
376824,
},
["[DND] Summon Ice Block Test"] = {
376826,
},
["Frappe conductrice"] = {
376827,
},
["[DNT] Stage Two Visuals"] = {
376828,
},
["Insensible à la neige aveuglante"] = {
376830,
},
["Explosion des arcanes"] = {
376831,
386133,
394411,
405062,
406554,
424314,
461508,
1252448,
1261262,
1270609,
1270610,
1278269,
1285445,
1285450,
1293828,
},
["Essence manifeste"] = {
376833,
},
["Burning [DNT]"] = {
376838,
1236495,
},
["Application de renfort d’armure renforcé"] = {
376839,
376843,
376849,
},
["[DNT] Ch 4 - Q01 - Chromie Area Trigger"] = {
376853,
},
["[DNT] Tell Gnoll 2 to go Aggro"] = {
376854,
},
["Arrivée de Nozdormu"] = {
376856,
376979,
},
["Laser de sécurité"] = {
376857,
},
["Invocation de piles d’or"] = {
376858,
},
["Abandon and Reset Personal Phase [DNT]"] = {
376859,
},
["Salve instable"] = {
376860,
377003,
},
["Lance statique"] = {
376864,
376865,
376866,
376871,
403404,
},
["[DNT]Tyrannikus Podlings Attacking"] = {
376867,
},
["Répandre la terre"] = {
376868,
},
["Concentration de l’Aigle"] = {
376870,
},
["Explosion d’essence de rubis"] = {
376872,
},
["Loutro"] = {
376873,
},
["Loutrèke éclaireuse brune"] = {
376875,
},
["Cage d’âme élémentaire"] = {
376878,
},
["Loutrèke de marchand ivoire"] = {
376879,
},
["Loutrèke éclaireuse jaune"] = {
376880,
},
["Salve de pointes de l’ombre"] = {
376881,
376891,
},
["Extraction du trésor"] = {
376883,
},
["Ping - Earth Warden's Vault"] = {
376886,
398084,
},
["Soulèvement crépitant"] = {
376892,
376894,
376896,
},
["Loutrèke d’avant-garde conférée"] = {
376898,
},
["Nuage crépitant"] = {
376899,
},
["Loutrèke de guerre brune"] = {
376910,
},
["Loutrèke porteuse de loutremonde"] = {
376912,
},
["Loutrèke de guerre jaune"] = {
376913,
},
["Pointe de l’ombre"] = {
376914,
},
["[DND] Fire Beam"] = {
376917,
},
["Boule de neige magique"] = {
376918,
376932,
376944,
393620,
393982,
},
["Verrou élémentaire"] = {
376923,
},
["Célérité de marcheur du temps"] = {
376926,
385482,
},
["Placement des offrandes"] = {
376927,
},
["[DNT]Periodic Trigger for Basilton"] = {
376928,
},
["[DNT]Send Event for Basilton Squeaking"] = {
376929,
},
["Harmonisation au Rêve"] = {
376930,
},
["Détection d’objet magique"] = {
376936,
},
["Entrain des marcheurs du temps"] = {
376939,
},
["Porter la torche"] = {
376940,
408464,
439821,
},
["Faire apparaître une torche"] = {
376941,
376945,
},
["Ping Toddy - Security System Delay"] = {
376946,
},
["Lancer d’élémentaire d’eau en bouteille"] = {
376948,
},
["Activation de la carte : canopée de l’Apogée"] = {
376949,
},
["Deliver Report [DNT]"] = {
376950,
},
["Weapon Spawner"] = {
376951,
},
["Ping Toddy Console 5 Complete"] = {
376952,
},
["Marées montantes"] = {
376954,
376959,
376991,
376994,
1312843,
},
["Création de la carte : canopée de l’Apogée"] = {
376957,
},
["Conversation Aura: Talk/Roar/Cower/Laugh [DNT]"] = {
376960,
},
["Lapisagos's Essence - Cosmetic on Spawn - ML"] = {
376964,
},
["Cosmetic - Spell Hands [DNT]"] = {
376969,
},
["Lapisagos's Essence - Cosmetic on Death - ML"] = {
376970,
},
["[DNT] Root Burst"] = {
376976,
},
["Discours de Nozdormu"] = {
376983,
376984,
},
["Validate Legacy Achievement (DND)"] = {
376987,
},
["Poa Stops Listening (DND)"] = {
376988,
},
["Verify Molten Core Story (DND)"] = {
376989,
},
["Imprégnation d’Envol"] = {
376990,
377758,
},
["Environmental Hazard: Lightning Storm [DNT]"] = {
376992,
},
["Foulée magique"] = {
376993,
},
["Cheval de guerre endurci"] = {
376996,
},
["Coup de bec sauvage"] = {
376997,
},
["Channel: Bronze Beam to Target [DNT]"] = {
376998,
},
["Test Script Aura (DNT)"] = {
377000,
},
["[DNT] Condition check trigger convo - roots pulled"] = {
377007,
},
["Sceau du templier"] = {
377016,
1263252,
},
["[DNT] Tracking Cleanup"] = {
377019,
392562,
},
["Summon Toddy (Samples)"] = {
377020,
},
["Ping Toddy Entry (Samples)"] = {
377021,
},
["Or durci"] = {
377022,
},
["Lightning Strike [DNT]"] = {
377027,
},
["Sort à déclenchement"] = {
377031,
},
["10.0 Dungeon - Azure Vault - Boss 2 - Draconic Illusion Rune 02 Visual"] = {
377032,
},
["Empalement mortel"] = {
377033,
377040,
},
["Bourrasque surpuissante"] = {
377034,
},
["10.0 Dungeon - Azure Vaults - Boss 2 - Draconic Illusion Rune 03 Visual"] = {
377037,
},
["Lightning Strike P0 [DNT]"] = {
377038,
},
["10.0 Dungeon - Azure Vault - Boss 2 - Draconic Illusion Rune 04 Boss Visual"] = {
377039,
},
["Summon Battleground Buff (DNT)"] = {
377041,
},
["Visibilité des Gnolls accrue"] = {
377044,
377051,
},
["Channel: Storm Directed [DNT]"] = {
377045,
},
["Lancer de gemme"] = {
377046,
377050,
},
["[DNT]Lasher Emerge and Submerge Cosmetic"] = {
377049,
},
["[DNT]Lasher Submerge/Emerge/Attack/Submerge Cosmetic"] = {
377052,
},
["Sceau de représailles"] = {
377053,
1302139,
},
["Résonance annihilatrice"] = {
377057,
377166,
377645,
377865,
380151,
380152,
380153,
381775,
386277,
388337,
397420,
},
["Tir de gravitons"] = {
377058,
377151,
},
["Primalist Attack (DNT)"] = {
377064,
},
["Intuition éidolique"] = {
377068,
},
["Déverrouiller l’adaptation du contenu"] = {
377069,
397017,
434024,
434025,
1234839,
1234840,
},
["Ping Toddy Starts Samples Event"] = {
377070,
},
["Drake du gladiateur écarlate"] = {
377071,
},
["Bourreau algide"] = {
377073,
377074,
},
["Rage impitoyable"] = {
377083,
},
["Afflux de vitalité"] = {
377086,
377088,
},
["Holding a Shoe [DNT]"] = {
377089,
},
["Célérité de l’arpente-horizon"] = {
377090,
377143,
393762,
393983,
},
["Tunnel de vent intérieur"] = {
377091,
},
["Gel vivifiant"] = {
377092,
},
["Cyclone intérieur"] = {
377094,
},
["[DNT] Hold Ballista Arrow"] = {
377095,
},
["Frappe d’essence"] = {
377096,
},
["Anti-Summon Yoink [DNT]"] = {
377097,
},
["Explosion grisante"] = {
377100,
377102,
},
["Traction de poisson"] = {
377104,
},
["Tranche-glace"] = {
377105,
},
["Invocation d’Osoria"] = {
377107,
377108,
},
["Ping Osoria"] = {
377109,
},
["Cower From Lightning [DNT]"] = {
377110,
},
["Fire Goal Throw Visuals"] = {
377113,
},
["Soumission élémentaire"] = {
377118,
377157,
377158,
377160,
},
["Wind Goal Throw Visuals"] = {
377119,
},
["Gain de mana de poisson"] = {
377122,
},
["Montée draconique"] = {
377123,
377168,
377178,
421948,
},
["[DND] Cancel Stasis"] = {
377132,
},
["Damage Taken Reduced by 97% [DNT]"] = {
377133,
},
["Hall of Samples Attacker Ping"] = {
377136,
},
["Déplacement d’Osoria"] = {
377139,
},
["Drain du cristal de bronze"] = {
377141,
},
["[DNT] Bronze Precast Visual"] = {
377144,
424716,
},
["Avancée de l’arpente-horizon"] = {
377145,
377146,
},
["Start Event - Quest 66258 [DNT]"] = {
377147,
},
["Ping Naleidea Entry (Samples)"] = {
377148,
},
["Summon Naleidea (Samples)"] = {
377149,
},
["Réaction !"] = {
377150,
},
["Délibération du Titan"] = {
377152,
377726,
},
["Riposte griffue"] = {
377154,
377230,
},
["Jugement du Titan"] = {
377155,
},
["[DNT] Toss Book"] = {
377156,
1271053,
1271054,
1271070,
1271071,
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
377342,
377352,
377425,
},
["Blaster Visual (DNT)"] = {
377162,
},
["[DNT/Unused] Ceremony: Name Override (Flowery)"] = {
377181,
},
["Engagement !"] = {
377182,
},
["Lâcher d’Osoria"] = {
377189,
},
["Force persistante"] = {
377190,
377192,
377195,
},
["[DNT] Toss Cupcake"] = {
377191,
},
["Toddy sait quoi faire sur la console de stase centrale"] = {
377196,
},
["Ping Toddy Delayed Conversation"] = {
377197,
},
["[DNT] Toss Staff"] = {
377198,
},
["Drakonid Tank Eyepatch [DNT]"] = {
377199,
},
["Four du Dragon"] = {
377201,
377204,
379004,
},
["[DNT] Thal - Ch 4 - Q04 - OnAccept Event"] = {
377203,
},
["Malédiction hantée"] = {
377205,
377209,
},
["Bubble Stasis Failure [DNT]"] = {
377211,
},
["Sprint en chaussures de neige"] = {
377217,
377218,
377236,
377246,
},
["[DNT] Summon Book"] = {
377221,
},
["Domaine gelé"] = {
377226,
377253,
},
["Hornswog Eating Sunglasses [DNT]"] = {
377227,
},
["Repos restauré"] = {
377229,
},
["Hornswog Wearing Sunglasses [DNT]"] = {
377231,
},
["Exaltation céleste"] = {
377234,
383366,
1227961,
},
["Soutien du Dragonnet de givre"] = {
377243,
377245,
377250,
},
["[DND] Air Beam"] = {
377247,
},
["Indignation du Dragonnet de givre"] = {
377251,
},
["Knocked Off Cliff - 1 [DNT]"] = {
377271,
},
["Throw Offering at Ground (DNT)"] = {
377273,
},
["Captain Drine Event [DNT]"] = {
377276,
},
["Prototype d’armature de caparaçon régalien"] = {
377280,
},
["Prototype d’armature de caparaçon d’exploration"] = {
377281,
},
["Ohn'ahra Captured Visual Effects [DNT]"] = {
377282,
},
["Runestone Binding Ohn'ahra [DNT]"] = {
377283,
},
["Dispelling Runestone VFX [DNT]"] = {
377284,
},
["Force de Yanikka"] = {
377295,
},
["Dextérité de Yanikka"] = {
377305,
},
["Forget Tale of Yanikk (DND)"] = {
377308,
},
["Explosion de gravitons"] = {
377309,
377310,
},
["Init Yanikk's Stat (DND)"] = {
377311,
},
["Skill Check Stat One (DND)"] = {
377312,
},
["Clear Skill Check Flag (DND)"] = {
377313,
},
["Skill Check Stat Two (DND)"] = {
377314,
},
["Skill Check Stat Three (DND)"] = {
377315,
},
["Barrage des arcanes"] = {
377324,
377325,
377326,
387300,
419165,
450499,
450500,
472785,
473222,
473223,
473226,
473230,
1239671,
1250934,
1250935,
1250936,
1250952,
1284060,
1284061,
1284062,
1284063,
},
["Notes de l’armurier nokhud"] = {
377327,
},
["Knocked Off Cliff - 2 [DNT]"] = {
377330,
},
["Create Chieftain Offering (DNT)"] = {
377332,
},
["Porter Sassa"] = {
377333,
},
["Tension de la corde de harpon"] = {
377334,
1263582,
},
["Knocked Off Cliff - 3 [DNT]"] = {
377336,
},
["[DND] Earth Beam"] = {
377337,
},
["Khadgar Warning (DNT)"] = {
377339,
378071,
},
["Bouffée de rafales"] = {
377340,
377343,
377354,
},
["Divergence des marées"] = {
377341,
377348,
377370,
},
["Ping Hyena (DNT)"] = {
377345,
},
["Explosion de drake"] = {
377346,
},
["Idole de C’Thun"] = {
377349,
377355,
377357,
377358,
},
["Transport de Sassa"] = {
377350,
},
["Froid perçant"] = {
377351,
377359,
},
["Bourrasque vibrante"] = {
377353,
},
["Ourson griffe-neige"] = {
377361,
},
["Renvoyer à la maison"] = {
377374,
1236659,
1237589,
1299512,
},
["Froidure persistante"] = {
377376,
},
["Dragonspawn: Sit Talk>Talk [DNT]"] = {
377377,
},
["Sit Talk>Laugh [DNT]"] = {
377379,
},
["Sit Question>Yes [DNT]"] = {
377382,
},
["Cri de rage"] = {
377389,
1276632,
},
["Offrande en gueule"] = {
377391,
},
["Tortue insectivore"] = {
377392,
},
["[DNT] Play RTC: Centaur Caravan 1"] = {
377393,
},
["Puits temporel"] = {
377395,
377405,
},
["Sit Talk>No [DNT]"] = {
377396,
},
["Conversation Aura: Sitting Talk/Yes/No [DNT]"] = {
377397,
},
["Cendres animées"] = {
377399,
},
["Crabe de diamant"] = {
377401,
},
["Barrière aqueuse"] = {
377402,
},
["Déblocage du Champ temporel de bronze"] = {
377404,
},
["Crabe de saphir"] = {
377407,
},
["Scène de la charge des Primalistes"] = {
377408,
},
["Commune with Ohn'ahra [DNT]"] = {
377412,
404925,
},
["Fumée épaisse"] = {
377413,
},
["Explosion cendrée"] = {
377415,
},
["[DNT] Play RTC: Centaur Caravan 2"] = {
377416,
},
["Morserpent rayé"] = {
377417,
},
["[DNT]10_Thal_PLACEHOLDER_MainCh4LostInTime_JSS"] = {
377418,
},
["Horion crépitant"] = {
377419,
395241,
},
["Flamme bleue incendiaire"] = {
377420,
},
["Grognement effroyable"] = {
377421,
},
["Affres de la douleur"] = {
377422,
377427,
},
["Sautilleuse rosée"] = {
377423,
},
["Tutaqan Conditional Transform [DNT]"] = {
377428,
},
["[DNT] Play RTC: Centaur Caravan 3"] = {
377429,
},
["credit [dnt]"] = {
377431,
382645,
382646,
382647,
382649,
386610,
396603,
445894,
445895,
445896,
},
["Qipi Conditional Transform [DNT]"] = {
377433,
},
["Ping Summons  - Romp Done and Parked (DNT)"] = {
377434,
},
["Flèche de pierre"] = {
377435,
},
["Armes de clerc"] = {
377436,
},
["Ping Summons  - Everyone in Position (DNT)"] = {
377437,
},
["Mots de piété"] = {
377438,
390933,
},
["Crescendo aérien"] = {
377441,
377555,
377556,
377558,
377569,
377766,
377767,
},
["Sous une couche de fruit"] = {
377442,
},
["Lancer un fruit du Dragon"] = {
377443,
},
["Trigger Throw Dragonfruit [DNT]"] = {
377446,
},
["Insigne des flammes"] = {
377449,
382056,
382058,
394369,
394393,
394405,
394409,
397331,
397335,
397346,
397347,
397348,
397349,
397350,
397351,
397352,
397353,
},
["Frimasphère invoquée"] = {
377450,
377451,
381824,
396391,
},
["Icône d’Incarnation murmurante"] = {
377452,
},
["Faveur de la Mange-tempêtes"] = {
377453,
382090,
382091,
382092,
},
["Rubis grondant"] = {
377454,
382095,
382096,
382097,
},
["Piège mortel sang-de-glace"] = {
377455,
382131,
},
["Voie des courants contrôlés"] = {
377456,
381966,
381967,
397621,
},
["Maint-totem magistral"] = {
377457,
},
["Posture élémentaire : terre"] = {
377458,
},
["Posture élémentaire : feu"] = {
377459,
},
["Posture élémentaire : air"] = {
377461,
},
["Promesse de la garde-couvée"] = {
377462,
382280,
394457,
},
["Morneflamme psychotique"] = {
377463,
382135,
382136,
382256,
382257,
394954,
395703,
396434,
},
["Invocation désespérée"] = {
377464,
377465,
382417,
382418,
395715,
},
["Tempête malveillante"] = {
377466,
394849,
396679,
},
["Griffure au visage"] = {
377478,
},
["Corruption des tempêtes"] = {
377480,
377487,
377506,
381564,
400367,
400368,
},
["Kodethi/Dervishian Intro Conversation"] = {
377481,
},
["Coquille-fouet"] = {
377484,
},
["Déblocage de Vents des îles"] = {
377485,
378099,
},
["Lame temporelle"] = {
377486,
},
["Liens de glace"] = {
377488,
},
["[DNT] Decay Ancient Shield"] = {
377491,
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
["Lien glacial"] = {
377501,
},
["Enmrgl"] = {
377502,
},
["Froid condensé"] = {
377503,
},
["Dévastation frénétique"] = {
377505,
377507,
388409,
},
["Projection onirique"] = {
377509,
377543,
377913,
378001,
381414,
},
["Gelée de magma"] = {
377512,
},
["Réinitialisation Partie de chasse 001 Quête de suivi"] = {
377517,
},
["Jet de lance shikaar"] = {
377518,
},
["Poursuite ardente"] = {
377521,
377522,
1253368,
1253511,
},
["Peaux épaisses"] = {
377525,
},
["Sphère crépitante"] = {
377532,
377535,
},
["Harpoon Victory Pull Visual"] = {
377533,
1263587,
},
["[DNT] Rallied to Victory"] = {
377534,
},
["Contrôleur d’aura de maître"] = {
377536,
},
["Pourriture mortelle"] = {
377537,
377540,
},
["Imprégnation de magie rouge"] = {
377544,
377546,
377551,
377552,
},
["Contrôleur de feu"] = {
377545,
},
["Contrôleur de tempête"] = {
377548,
},
["Contrôleur de glace"] = {
377549,
},
["Contrôleur de terre"] = {
377550,
},
["Visage Combat Tracker [DNT]"] = {
377553,
},
["Fouet en liane"] = {
377559,
458493,
458497,
},
["Éruption temporelle"] = {
377561,
377565,
393044,
393045,
394137,
},
["Véhicule galerie de tir"] = {
377564,
},
["Conversation Aura: Talk/Point/Question/Yes/No/Cheer [DNT]"] = {
377567,
},
["Frappe du tsunami"] = {
377570,
},
["[DND] Water Beam"] = {
377575,
},
["Collect Chieftain Offering (DNT)"] = {
377576,
},
["Échos putrides"] = {
377580,
},
["Couronne de vainqueur"] = {
377581,
377797,
401572,
},
["Blessures revigorantes"] = {
377585,
},
["Frénésie macabre"] = {
377587,
377588,
377589,
},
["Morbidité"] = {
377592,
},
["Fated Raid"] = {
377593,
},
["Saut plongeant"] = {
377595,
377604,
377660,
},
["Ancient Hint Convo (DNT)"] = {
377601,
},
["Entaille draconique"] = {
377609,
},
["Aile ouragan"] = {
377612,
377615,
377617,
381968,
1239364,
},
["Fournitures du Consortium d’artisanat"] = {
377621,
},
["[DNT] Ley Line Kill Credit"] = {
377622,
},
["Berserk : agressivité non contenue"] = {
377623,
},
["Ping Toddy Ch2Q1 Accept"] = {
377630,
},
["[DNT] Decay Infection Kill Credit"] = {
377631,
},
["Ping Toddy Ch2Q1 Staff Received"] = {
377632,
},
["Wind Cast - generic, hands, 1.5 second cast [DNT]"] = {
377635,
},
["Jonc porte-bonheur ridiculement luxueux"] = {
377638,
377639,
},
["Disintegration Halo TEST"] = {
377643,
},
["Gargouillis galvanisant"] = {
377646,
},
["Émanations capricieuses"] = {
377648,
},
["Énergisation de la dame de guerre Sargha"] = {
377650,
},
["Battle Roar>Dodge [DNT]"] = {
377653,
},
["Sparring Aura: AttackUnarmed/Battle Roar [DNT]"] = {
377654,
},
["Lacération cardiaque"] = {
377655,
377656,
},
["[DNT] Guidance Visuals"] = {
377657,
378844,
},
["Mâchoire électrifiée"] = {
377658,
388815,
393898,
395906,
395907,
},
["Frappes renforcées par la terre"] = {
377661,
377669,
},
["Titan Door Beam 1"] = {
377664,
},
["Voies temporelles récursives"] = {
377665,
},
["Holding Offering - Left Hand (DNT)"] = {
377666,
},
["[DNT] Gnoll Holding Meet/Channeling Emote"] = {
377667,
},
["Lien immuable"] = {
377668,
},
["[DNT] Nova Visual"] = {
377672,
439029,
},
["Time Mote Visual [DNT]"] = {
377673,
},
["Placement de piège à canard"] = {
377679,
},
["Cosmetic - Stuck in a Trap"] = {
377681,
},
["Lecture des tablettes"] = {
377687,
},
["Mine rampante recyclée"] = {
377689,
377690,
377701,
},
["À fond, à fond !"] = {
377696,
},
["Sésame ouvre-toi"] = {
377698,
},
["Wind Cast - generic, hands, 8 sec cast [DNT]"] = {
377706,
},
["Déblocage d’Impulsion tournoyante"] = {
377709,
},
["Linge d’Aquanos"] = {
377715,
},
["Channel: Earth Pool + Throw Orbs - Missile [DNT]"] = {
377716,
},
["Channel: Earth Pool + Throw Orbs [DNT]"] = {
377717,
},
["Constitution antique"] = {
377723,
},
["Vulnérabilité systémique"] = {
377724,
},
["[DNT] Tuskarr Hold Ladle"] = {
377725,
},
["DEPRECATE - Boy Are My Wings Tired [DNT]"] = {
377730,
},
["Coup de langue"] = {
377731,
},
["Morsure dentelée"] = {
377732,
},
["Spawn Hidden Creature - Event 001"] = {
377733,
},
["[DNT] Funeral Boat Base Visual"] = {
377734,
},
["[DNT] Funeral Boat Visuals"] = {
377735,
},
["[DNT] Funeral Boat QUEST Visual"] = {
377736,
},
["Recently Judged (DNT)"] = {
377740,
},
["Debout, les bourbillons !"] = {
377747,
378121,
},
["Centaur Hunt Hidden Creature Area Trigger 001"] = {
377748,
},
["Bourbillons embourbés"] = {
377750,
},
["Convergent Prism - Beam Visual (Yellow) (DNT)"] = {
377751,
},
["Fabriquer un piège"] = {
377752,
},
["Départ du squammandant Sandovren"] = {
377753,
},
["Convergent Prism - Beam Visual (Orange) (DNT)"] = {
377754,
},
["Convergent Prism - Beam Visual (Purple) (DNT)"] = {
377756,
},
["Explosion vacillante"] = {
377759,
},
["Gel de la bulle de stase"] = {
377764,
},
["Rafale chargée"] = {
377765,
},
["Départ de la squammandante Viridia"] = {
377768,
},
["Marque de tempête"] = {
377771,
},
["[DEPRECATED] Kill Credit: Key [DNT]"] = {
377773,
},
["Berserk : persistance"] = {
377779,
},
["Fractures squelettiques"] = {
377780,
},
["Vision déroutante"] = {
377782,
},
["Donner une baie résurgente"] = {
377783,
377869,
377899,
},
["Remove Aura [DNT]"] = {
377785,
377788,
},
["Dissiper amélioration de personnage-joueur"] = {
377790,
},
["Amélioration de personnage-joueur"] = {
377794,
},
["Ping charme"] = {
377795,
397271,
},
["Récupération naturelle"] = {
377796,
},
["Récemment nourri"] = {
377800,
443857,
},
["Knockdown + Event (DNT)"] = {
377803,
},
["Figurine kalu’ak"] = {
377804,
377823,
378091,
378092,
},
["[DNT] AI Cast: 10Z1-WQ09"] = {
377815,
},
["Reprise de la bulle de stase"] = {
377817,
},
["Entaille rémanente"] = {
377819,
},
["Terre consumante"] = {
377820,
377821,
},
["Crack Open Ice Hole [DND]"] = {
377833,
},
["Ping d’interactivité de Naleïdéa"] = {
377834,
},
["Faveur de la Grande mer"] = {
377836,
378997,
},
["Sable enlisant"] = {
377838,
},
["Pulsation à vers"] = {
377841,
},
["Sand Trap Appearance [DNT]"] = {
377843,
},
["Dracthyr Reaction Aura [DNT]"] = {
377845,
},
["Channel: Sleep Zzz Breakable (With Aggro Change"] = {
377846,
},
["Dracthyr Reaction Ping [DNT]"] = {
377848,
},
["Canard pris au piège"] = {
377851,
},
["Lancer un piège"] = {
377852,
},
["Temps instable"] = {
377853,
389002,
},
["Égorgement"] = {
377854,
},
["Timeport [DNT]"] = {
377856,
},
["Interact (Summon Zip Line Bunny)"] = {
377863,
},
["Defense Lattice Appearance [DNT]"] = {
377866,
},
["Invocation de Gulchak"] = {
377870,
377871,
},
["Tranchoir séquentiel"] = {
377876,
},
["Cosmetic - Ancient of War plus Whelps [DNT]"] = {
377878,
},
["Can Place Net [DNT]"] = {
377882,
},
["Installation du filet…"] = {
377883,
},
["Net Timer Aura [DNT]"] = {
377884,
387086,
387097,
},
["Collecte…"] = {
377887,
401199,
438781,
1295768,
1295784,
1295787,
},
["Junk Lootable [DNT]"] = {
377890,
386903,
387085,
387101,
},
["Net Looted [DNT]"] = {
377891,
386902,
387092,
387102,
},
["Lave gelée"] = {
377892,
},
["Ice Hole Visual [DND]"] = {
377894,
391274,
},
["Recraft Test"] = {
377898,
},
["[DNT] Fire Wave"] = {
377901,
},
["Summon Tuskarr Ghost Vendor (DNT)"] = {
377902,
},
["Crocs paralysants"] = {
377908,
378768,
},
["Expulsion des intrus"] = {
377912,
473383,
},
["Spawn Hidden Creature - Event 002"] = {
377914,
},
["Cœur en bouteille"] = {
377915,
377978,
377981,
377982,
377983,
377984,
377985,
377986,
377987,
377988,
377989,
381803,
381804,
381805,
381806,
381807,
381808,
381809,
381810,
381811,
381812,
381813,
},
["Cône de gel"] = {
377917,
},
["Centaur Hunt Hidden Creature Area Trigger 002"] = {
377918,
},
["Apprentissage du vol à dos de Dragon"] = {
377921,
},
["Au-delà de l’infini"] = {
377922,
},
["Flots de lave"] = {
377923,
},
["Porte un jeune castor blessé"] = {
377935,
},
["Jaillissement d’air"] = {
377936,
},
["Étirement dynamique"] = {
377938,
396756,
},
["Voyage réparateur"] = {
377939,
396758,
},
["Passion du ciel"] = {
377940,
396760,
456123,
},
["Searching Through Bag (DNT)"] = {
377942,
377944,
456665,
456668,
},
["Puzzle Boundaries [DNT]"] = {
377946,
},
["Rapides de soins supérieurs"] = {
377947,
377950,
},
["Pointeur de Gulchak"] = {
377953,
},
["Play Aggro Audio [DNT]"] = {
377958,
},
["Gulchak Move to Location Ping"] = {
377959,
},
["Binocles à double foyer"] = {
377960,
},
["Soif d’exaltation"] = {
377964,
456087,
},
["Frénésie sanguinaire"] = {
377965,
},
["Comme un Dragon dans les airs"] = {
377967,
},
["Descente en profondeur…"] = {
377971,
},
["Aman'thul Chest Shield [DNT]"] = {
377972,
},
["Poser le jeune castor"] = {
377973,
},
["Anomalous Mote Glow [DNT]"] = {
377974,
},
["Enlever le jeune castor"] = {
377979,
},
["Ferveur du chasseur de mages"] = {
377980,
378065,
},
["Taillade tempétueuse"] = {
377991,
392712,
1218087,
},
["Poser le jeune castor blessé"] = {
377992,
},
["Vents mortels"] = {
378003,
378011,
378103,
},
["Générosité"] = {
378006,
378008,
378009,
391254,
},
["Feu primordial"] = {
378012,
397336,
421402,
424162,
1218113,
},
["Rallied to Victory (DNT)"] = {
378013,
},
["Jet de débris"] = {
378017,
378030,
378043,
},
["Barrière arcanique"] = {
378019,
382143,
384046,
385965,
388851,
405929,
462881,
463905,
1231726,
1243656,
1249667,
1250927,
1258558,
1262564,
},
["Frénésie d’entailles"] = {
378020,
378024,
378029,
393981,
454472,
},
["Carquois plein"] = {
378023,
},
["Saut arcanique"] = {
378025,
},
["Pierre de gué arcanique"] = {
378026,
},
["Azure Archives Flight Button - East (DNT)"] = {
378031,
},
["Oliver on the Shoulder [DNT]"] = {
378042,
},
["Nozdormu Orb Hold [DNT]"] = {
378049,
},
["Newsh Test"] = {
378051,
},
["Wyrm Ping (DNT)"] = {
378059,
},
["Crochet arcanique"] = {
378061,
},
["Summon Detector (DNT)"] = {
378068,
378069,
},
["Family Reunion (DNT)"] = {
378070,
},
["Khadgar Rescue (DNT)"] = {
378072,
378073,
},
["Concentration arcanique"] = {
378074,
},
["Tempête primordiale"] = {
378083,
386914,
417812,
1218047,
1218090,
1218125,
},
["[DNT] Wind Elevator Visual"] = {
378086,
},
["Vents ascendants"] = {
378087,
378088,
389035,
389044,
389045,
389046,
396013,
},
["Chocolat de poche"] = {
378093,
},
["Atmosphère écrasante"] = {
378095,
378108,
385803,
385864,
386346,
},
["Kill Credit - Passion Q2/3 [DNT]"] = {
378096,
},
["Kill Credit - Passion Q3 [DNT]"] = {
378098,
},
["Newsh Test Two"] = {
378109,
},
["Bond gelé"] = {
378112,
378113,
},
["Tarasèke portant des boîtes"] = {
378114,
},
["[DNT] Mucklings Arise - 2 - Summon"] = {
378119,
},
["Frappe de la marée"] = {
378128,
378129,
},
["Ralliement victorieux"] = {
378134,
378139,
},
["Glissade feintée"] = {
378147,
},
["Check Supplying the Consortium Already Complete [DNT]"] = {
378148,
},
["Carapace de granit"] = {
378149,
},
["Cape du feu d’enfer"] = {
378150,
378162,
},
["Fusées bondissantes volées"] = {
378171,
383614,
383653,
383654,
383657,
383658,
},
["Fureur primordiale"] = {
378193,
388845,
},
["Éparpillement de graines"] = {
378194,
},
["Making a Gift Bonus Reward Q2 [DNT]"] = {
378195,
},
["Heure dorée"] = {
378196,
378213,
},
["Cible de Boucherie"] = {
378197,
378208,
378229,
378230,
378235,
},
["Hiver perpétuel"] = {
378198,
},
["Summon Toddy (Main Entry)"] = {
378200,
},
["Summon Naleidea (Main Entry)"] = {
378201,
},
["Ping Toddy Entry (Main)"] = {
378203,
},
["Ping Naleidea Entry (Main)"] = {
378204,
},
["Barbelés acérés"] = {
378205,
},
["Ruée vers l’or"] = {
378206,
1225876,
},
["Enchaînement funeste"] = {
378207,
389448,
1250476,
},
["Dressage parfait"] = {
378209,
389654,
424558,
},
["Proie de chasse"] = {
378210,
378215,
468219,
1220815,
},
["Chute d’or"] = {
378214,
378220,
378234,
378982,
},
["Follower Dismiss Ping [DNT]"] = {
378216,
},
["Intoxication"] = {
378218,
378758,
433183,
},
["Vulnérabilité de la fournaise"] = {
378221,
},
["Ch2Q1 : bâton obtenu"] = {
378224,
},
["Aide d’esprit ancien"] = {
378225,
378228,
},
["Catering Test (DNT)"] = {
378227,
},
["Dathea autoattack SpellVisualKit"] = {
378231,
},
["Ténacité de Basran"] = {
378233,
378238,
398064,
},
["Summon Stephanie Turner [DNT]"] = {
378239,
},
["Tuskarr Fishing [DNT]"] = {
378240,
},
["Carry Sack [DNT]"] = {
378242,
399672,
},
["Sens du cobra"] = {
378244,
},
["Réessayer"] = {
378247,
378248,
378251,
378395,
378396,
378398,
378452,
381458,
381487,
381488,
},
["Ping Naleidea Entry (Aspects)"] = {
378249,
},
["Summon Naleidea (Aspects)"] = {
378250,
},
["Has Orb [DNT]"] = {
378252,
},
["Appâter un proto-dragon"] = {
378253,
},
["Proto-dragon appâté"] = {
378254,
378303,
378304,
378305,
},
["Nettoyage fixé"] = {
378263,
},
["Making a Gift Bonus Reward Q3 [DNT]"] = {
378264,
},
["Raszageth Dissolve Aura"] = {
378267,
},
["[DNT] Magma Ball Invis Aura"] = {
378276,
},
["[DNT] Fire Wave Visuals"] = {
378284,
},
["Join Demon Creator's Spawn Group [DNT]"] = {
378288,
},
["Hunting Party 002 Aura"] = {
378289,
},
["Hunting Party 003 Aura"] = {
378290,
},
["Hunting Party 004 Aura"] = {
378291,
},
["Hunting Party 005 Aura"] = {
378292,
},
["Hunting Party 006 Aura"] = {
378293,
},
["Hunting Party 007 Aura"] = {
378294,
},
["Hunting Party 008 Aura"] = {
378295,
},
["Hunting Party 009 Aura"] = {
378296,
},
["Hunting Party 010 Aura"] = {
378297,
},
["Hunting Party 011 Aura"] = {
378298,
},
["Hunting Party 012 Aura"] = {
378299,
},
["Kill Credit: Captured ANY Proto-dragon [DNT]"] = {
378300,
},
["Fondant au chocolat"] = {
378302,
},
["Lichette collante"] = {
378307,
378309,
381908,
},
["Kirin Tor Air Defense (DNT)"] = {
378308,
},
["[DNT] Summon Magma Rock"] = {
378313,
378389,
},
["Inspiration sauvage"] = {
378315,
},
["Pourriture façonnée"] = {
378391,
378393,
},
["Garde saumâtre"] = {
378394,
},
["Garde électrique"] = {
378400,
378403,
},
["Vague hivernale"] = {
378406,
},
["Initiative à dos de Dragon"] = {
378409,
388673,
389959,
396957,
},
["Sous une couche de gelée"] = {
378423,
379011,
410190,
410193,
462249,
},
["Conseil d’Uther"] = {
378425,
},
["Gelée corrosive"] = {
378426,
},
["Troisième gardien"] = {
378431,
},
["Vol sans entrave"] = {
378437,
},
["Flamme décapante"] = {
378438,
},
["Rayon de la porte des Titans 2"] = {
378439,
},
["Invocation de malabar colossal"] = {
378440,
},
["Instincts sauvages"] = {
378442,
424567,
},
["Fougue d’obsidienne"] = {
378444,
},
["Eject (DNT)"] = {
378447,
468719,
},
["Froid fracturé"] = {
378448,
},
["Crédit pour l’ouverture de l’installation"] = {
378450,
},
["Fracture de la terre"] = {
378454,
455255,
455274,
},
["Inside Thomas's Vista [DNT]"] = {
378455,
},
["Victime d’un piège !"] = {
378456,
389570,
431950,
441928,
1246301,
1248772,
1253155,
},
["Faveur brise-monde"] = {
378461,
378462,
},
["Voile d’annulation"] = {
378464,
383610,
383618,
1241352,
},
["[DNT] Eruption - Targetting"] = {
378598,
},
["Voile blanc opaque"] = {
378731,
378746,
378754,
},
["Trait de Titan"] = {
378733,
378735,
},
["Rituel draconique"] = {
378734,
},
["Ordre de meurtre"] = {
378740,
},
["Requin de lave"] = {
378741,
391133,
},
["Summon Illusion Draconic Ritual [DNT]"] = {
378742,
378763,
},
["Meute féroce"] = {
378745,
378747,
},
["Morsure de cobra"] = {
378750,
392296,
},
["Ping Toddy - Hall of Aspects Quest Complete"] = {
378752,
},
["Ferveur de Ferren Marcus"] = {
378762,
},
["Précision assassine"] = {
378765,
},
["Visée focalisée"] = {
378767,
391685,
},
["Coup définitif amélioré"] = {
378769,
},
["Chargement rapide"] = {
378771,
378772,
385646,
},
["Purge supérieure"] = {
378773,
},
["Inondation du maelström"] = {
378776,
378777,
388882,
},
["Capture de proto-drake"] = {
378778,
},
["Entaille fébrile"] = {
378780,
378781,
},
["Griffes de pierre écrasantes"] = {
378787,
},
["Catch - Wait"] = {
378802,
},
["Catch - Hold"] = {
378806,
},
["Course des ombres"] = {
378807,
},
["Célérité de braise"] = {
378811,
},
["Déguisement élémentaire"] = {
378814,
378887,
},
["Catch - Search"] = {
378817,
},
["Déflagration de magma"] = {
378818,
},
["Catch - Throwing"] = {
378822,
},
["Catch - Impact"] = {
378823,
},
["Décoction explosive"] = {
378824,
378827,
378831,
},
["Œil élémentaire"] = {
378830,
},
["Sectionnement magique"] = {
378832,
},
["Décombres fracturés"] = {
378836,
378858,
378861,
378984,
387941,
387945,
387956,
387962,
388027,
388028,
388036,
388041,
388043,
392856,
392858,
392859,
392860,
392863,
392864,
392866,
392869,
392876,
397620,
397701,
},
["Présence d’émeraude"] = {
378837,
},
["Bénédiction de la fournaise"] = {
378841,
410261,
410263,
410265,
},
["[DNT] Interact Corpse - Effects"] = {
378842,
},
["Inimitié ciblée"] = {
378845,
},
["Soif algide"] = {
378848,
378849,
},
["Salve arcanique"] = {
378850,
378851,
384452,
1216250,
1216253,
1242974,
1272965,
1293512,
1293513,
},
["Sortir du couvoir Martial"] = {
378852,
},
["Verglas"] = {
378886,
},
["Gel intense"] = {
378901,
378906,
},
["Tireur de précision"] = {
378907,
},
["Munitions lourdes"] = {
378910,
},
["Munitions légères"] = {
378913,
},
["Froid saisissant"] = {
378919,
},
["Perforation arctique"] = {
378922,
},
["Invocation de gardien du zéphyr"] = {
378926,
},
["Rêve lucide"] = {
378935,
378959,
},
["Lancer réflexe"] = {
378940,
},
["Bords tranchants"] = {
378948,
},
["Avantage tactique"] = {
378951,
1261051,
1261185,
},
["Concentration acérée"] = {
378953,
},
["Loupé !"] = {
378954,
391407,
1263851,
},
["Compagnon de meurtre"] = {
378955,
},
["Generic - Quest Credit on Heal Proc 03 - Remove Aura"] = {
378960,
},
["Alliance énergétique"] = {
378961,
},
["Duo mortel"] = {
378962,
397568,
},
["Bourrasques d’Ohn’ahra"] = {
378967,
388367,
},
["NPC Self Cast Channel:Setting the Defence Quest [DNS]"] = {
378969,
},
["Acrobaties aériennes"] = {
378970,
},
["Generic - Quest Credit on Heal Proc 00 - Aura Applicator"] = {
378972,
},
["Bastion de lumière"] = {
378974,
},
["Dracthyr Starting Experience - Stormwind Gate Scene [DNT]"] = {
378975,
},
["Barrière de la console principale"] = {
378976,
},
["Vents d’ouragan"] = {
378977,
378978,
},
["Splash [DNT]"] = {
378980,
418089,
},
["Final Conversation Credit"] = {
378981,
},
["Final Conversation Credit Delay"] = {
378985,
},
["Enseignements de Lycara"] = {
378988,
378989,
378990,
378991,
378992,
},
["Fureur de la matriarche"] = {
378993,
},
["Ruée mortelle"] = {
378995,
},
["Matraque"] = {
379005,
394119,
},
["Force de conviction"] = {
379008,
},
["Bulle de console arcanique"] = {
379016,
},
["Create Spicy Centaur Recipe (DNT)"] = {
379030,
},
["Rayon de Draconide sur la console"] = {
379031,
},
["Hurlement vicieux"] = {
379033,
404898,
},
["Visage Form Override Aura [DNT]"] = {
379037,
},
["Canalisation de la Manipulatrice des arcanes vers la console"] = {
379038,
},
["Entaille drainante"] = {
379044,
},
["Froid polaire"] = {
379049,
},
["Barrière givrante"] = {
379052,
379080,
381590,
381591,
},
["Breuvage draconique finement vieilli"] = {
379076,
},
["Protection régénératrice"] = {
379134,
381246,
391915,
391916,
},
["Renforcement de sceau"] = {
379256,
},
["[DNT] Create Tuesday Item - Tea Leaves"] = {
379377,
},
["Invocation accélérée"] = {
379391,
},
["[DNT] Create Thursday Item"] = {
379392,
},
["[DNT] Create Sunday Item + Summon"] = {
379393,
},
["Projection d’épines"] = {
379395,
379403,
379405,
379407,
},
["Épines vigoureuses"] = {
379396,
379422,
},
["Anomalie fantasque des ruines de Karnthar"] = {
379398,
},
["Crédit pour le journal d’interaction avec le gardien"] = {
379400,
},
["Brouillard putréfié"] = {
379409,
379425,
},
["Invocation d’imprégnateur instable"] = {
379412,
396000,
},
["Courroux du grand bâton renforcé"] = {
379413,
379419,
380483,
390711,
},
["Dragonriding: AdvFlyDown (+AdvFlyDownEnd) + Speed Aura [DNT]"] = {
379415,
},
["Grand bâton renforcé"] = {
379417,
392194,
},
["Summon Toddy"] = {
379421,
},
["Présence éveillée"] = {
379423,
},
["Anomalie des ruines de Karnthar"] = {
379424,
},
["Courant protecteur"] = {
379494,
381675,
385538,
},
["Lance en os uktulut"] = {
379720,
},
["Summon Illusion Ritual [DNT]"] = {
379757,
},
["Cancel Tuskarr Spear Aura [DNT]"] = {
379787,
},
["Gnoll Daggers in Tuskarr Visual (DNT)"] = {
379890,
},
["[DNT] Fish Interact - Ping 1"] = {
379984,
},
["Puissant venin"] = {
379985,
380148,
395630,
1311516,
1311521,
1311524,
},
["[DNT] Channel Floating Scroll"] = {
379988,
},
["Hall of Aspects Attacker Ping 2"] = {
379989,
},
["Hall of Aspects Attacker Ping 3"] = {
379990,
},
["Hall of Aspects Attacker Ping 4"] = {
379991,
},
["Hall of Aspects Attacker Ping 5"] = {
379992,
},
["Hall of Aspects Ping Construct"] = {
379997,
},
["Permanent Feign Death (Stun, Untrackable, Immune, Dead)"] = {
379998,
},
["Poussée de Hâte"] = {
379999,
},
["Poussée de Coup critique"] = {
380014,
},
["Poussée de Maîtrise"] = {
380015,
},
["Bourrasques résiduelles"] = {
380016,
385346,
},
["Poussée de Polyvalence"] = {
380017,
},
["Hâte sapée"] = {
380038,
},
["Coups critiques sapés"] = {
380061,
},
["Maîtrise sapée"] = {
380083,
},
["Polyvalence sapée"] = {
380115,
},
["Toddy à la salle des Aspects"] = {
380149,
},
["Blue Dragon Battle (DNT)"] = {
380150,
},
["Kill Credit: Dummy Destroyed [DNT]"] = {
380155,
},
["Annulation de la putréfaction de raid"] = {
380156,
},
["Training Dummy Aura A [DNT]"] = {
380157,
},
["Training Dummy Aura B [DNT]"] = {
380158,
},
["Area Trigger: Staff [DNT]"] = {
380159,
},
["Training Dummy Aura D [DNT]"] = {
380160,
},
["Summon Massive Lunker (cap)"] = {
380168,
},
["Summon Lunker (Lava)"] = {
380169,
},
["Grand bâton de la garde-couvée renforcé"] = {
380174,
380176,
380682,
381349,
},
["Forgepierre d’épaulières du caveau"] = {
380183,
},
["Forgepierre de plastron du caveau"] = {
380184,
},
["Forgepierre de gantelets du caveau"] = {
380185,
},
["Forgepierre de jambières du caveau"] = {
380186,
},
["Forgepierre de heaume du caveau"] = {
380187,
},
["Résolution du croisé"] = {
380188,
383843,
},
["Wyrm vorace"] = {
380482,
},
["Éjection rocailleuse"] = {
380485,
380487,
380557,
381298,
383460,
383461,
383462,
386352,
386360,
386381,
389284,
389555,
397725,
1228449,
1228462,
1228473,
1229341,
1230365,
1230480,
},
["Froid absolu"] = {
380717,
381006,
381064,
391634,
},
["Channel: Cook Gorloc Eggs (Goblin Male) [DNT]"] = {
380751,
},
["FX Test Breath Channel [DNT]"] = {
380774,
},
["[DNT] Ping Baby"] = {
381236,
},
["MAD WITH TREASURE!!!"] = {
381239,
},
["Cosmetic - Lunar Aura"] = {
381242,
},
["Grêlons"] = {
381244,
386118,
386120,
386131,
386134,
1247742,
},
["[DNT] MAD WITH TREASURE!!! - Periodic"] = {
381245,
},
["[DNT] Necromancer Cosmetic Aura"] = {
381247,
},
["Écailles électriques"] = {
381249,
381250,
389202,
470712,
470715,
1251538,
1251541,
},
["Fouet électrique"] = {
381251,
391585,
},
["[DND] Call for Boss"] = {
381252,
},
["Terre éveillée"] = {
381253,
381315,
381486,
382537,
382595,
382776,
382812,
382823,
387347,
395686,
397764,
397779,
},
["Aura de verrouillage de Fouet électrique"] = {
381254,
},
["Parchemin de ventes"] = {
381258,
384486,
384487,
385197,
},
["I'm a Template Character"] = {
381259,
},
["Emplacement de la charge 001"] = {
381261,
},
["Enseigne d’artisanat"] = {
381262,
381547,
},
["Emplacement de la charge 000"] = {
381263,
},
["Flasque de dextérité rapide gazéifiée"] = {
381264,
381270,
393665,
393689,
393692,
395802,
},
["Emplacement de la charge 002"] = {
381265,
},
["Emplacement de la charge 003"] = {
381267,
},
["Emplacement de la charge 004"] = {
381268,
},
["Emplacement de la charge 005"] = {
381269,
},
["Cancel Charge Auras"] = {
381271,
},
["Griffe courbe d’Arrache-mort"] = {
381274,
},
["JdR Bulle de dialogue de Mérithra"] = {
381279,
},
["Kid Alert (DNT)"] = {
381283,
},
["Catalogage"] = {
381284,
},
["Summon Kid"] = {
381287,
},
["Pillar of Light"] = {
381291,
},
["Crab Shackle Chain Beam [DNT]"] = {
381295,
},
["Channel: Hold Lantern (Explorers, Uldaman) (Kul Tiran Female Only) [DNT]"] = {
381296,
},
["Oshigol Slap Aura"] = {
381297,
},
["[DNT] Carrying"] = {
381299,
},
["Tambours en peau farouche"] = {
381301,
},
["Repoussement de coup de poing géant"] = {
381303,
},
["Eaux des cascades"] = {
381304,
381312,
},
["[DND] JZB Test Spell Channel"] = {
381309,
},
["[DNT] Channel: Read Floating Book (Dragon)"] = {
381314,
},
["[DND] JZB Test Spell Application Tracker"] = {
381316,
},
["Montage de tente gnolle"] = {
381318,
398159,
398162,
398308,
},
["Maîtriser l’énergie"] = {
381319,
},
["CANAL ACTIF du rayon à balayage"] = {
381324,
},
["Weapons in Mammoth Visual (DNT)"] = {
381325,
},
["[DNT] Teleport to Seat of the Aspects"] = {
381326,
},
["Coup de poing en force"] = {
381327,
},
["[DND] Locked Out"] = {
381330,
},
["Imprégnation du noyau"] = {
381331,
381333,
381334,
381335,
},
["Remove lantern aura [DNT]"] = {
381336,
},
["[DNT] Channel Arcane"] = {
381337,
},
["Channel: A.F Kay Eat Cupcake [DNT]"] = {
381338,
},
["Capture de scintillailes enjoués"] = {
381339,
},
["Filet à scintillailes"] = {
381340,
},
["Le lanceur ou la lanceuse canalise l’énergie vers la console"] = {
381341,
},
["Rayon électrique de Lathos"] = {
381342,
},
["Trahison révélée"] = {
381343,
},
["Summon Ice Fishing Pool [DND]"] = {
381348,
},
["[DNT] Pushing Wind - Audio RTPC Aura"] = {
381350,
},
["[DNT] Pushing Wind - Cancel Audio Aura"] = {
381351,
},
["Dracthyr Starting Experience - Orgrimmar Gate Scene [DNT]"] = {
381355,
},
["Frappe caudale"] = {
381357,
1231061,
},
["Agrégat de sel gemme"] = {
381363,
},
["Assortiment d’épices exotiques"] = {
381364,
},
["Pomme de terre doublement cuite"] = {
381365,
},
["Canard au fromage"] = {
381367,
},
["Terrine de maquereau"] = {
381368,
},
["Probablement des protéines"] = {
381369,
},
["Chaudrée de palourde aigre-douce"] = {
381370,
},
["Petit-déjeuner des champions draconiques"] = {
381371,
},
["Salade d’accompagnement"] = {
381373,
},
["Cancel Aura (DNT)"] = {
381374,
456482,
456672,
456888,
456949,
463809,
1239737,
},
["Couteau de cuisine incroyablement tranchant"] = {
381375,
},
["Cornet de neige"] = {
381376,
382729,
},
["Muffin onctueux"] = {
381377,
382761,
},
["Gâteau festif"] = {
381378,
382880,
},
["Facultés putréfiées"] = {
381379,
381387,
381694,
454471,
},
["Friandise pour oisillon savoureuse"] = {
381380,
382909,
},
["Bave de Dragon délicieuse"] = {
381382,
},
["Thé poissonneux"] = {
381383,
},
["Steaks de bufflacien calcinés"] = {
381385,
},
["Œufs de basilic brouillés"] = {
381386,
},
["Kébab de mammouth aux trois épices"] = {
381388,
},
["Nourriture d’apparence saine"] = {
381389,
},
["Gossip conversation [DNT]"] = {
381390,
},
["Mort opportune"] = {
381391,
},
["Filet de crocs"] = {
381392,
},
["Surprise aux phalènes aquatiques"] = {
381393,
},
["Poisson en croûte de sel"] = {
381395,
},
["Bâtonnets de poissons combattants"] = {
381396,
},
["Plateau de fruits de mer aux aromates"] = {
381397,
},
["Assortiment de fruits de mer brûlants"] = {
381398,
},
["Froide vengeance"] = {
381399,
},
["Coupe-langue mille-arrêtes"] = {
381400,
},
["Grande mer céruléenne"] = {
381402,
},
["Bavette de bruffalon braisée"] = {
381403,
},
["Pique-nique champêtre"] = {
381404,
},
["Suprême de canard rôti"] = {
381407,
},
["Barbillons gelés"] = {
381408,
},
["Training Dummy Aura C [DNT]"] = {
381409,
},
["Hachis de salaisons"] = {
381411,
},
["Gâteau de la chance fatidique"] = {
381412,
},
["Ragoût consistant de Yusa"] = {
381413,
382423,
},
["Révérence de Gral"] = {
381415,
},
["Vénération de Gral"] = {
381417,
},
["Dévotion de Gral"] = {
381418,
},
["Montagne de mets draconiques"] = {
381420,
383141,
},
["Scanner Beam SPELL TRIGGER"] = {
381421,
},
["Generic Target Visual [DNT]"] = {
381422,
444832,
458405,
1262684,
},
["Breath Fire [DNT]"] = {
381425,
},
["Ipko Target Visual [DNT]"] = {
381426,
},
["Pillar of Flame Effect [DNT]"] = {
381428,
},
["Start Quest (DNT)"] = {
381433,
381443,
},
["Debug - Print Caster and Target [DND]"] = {
381434,
},
["Chieftain holding Ipko [DNT]"] = {
381435,
},
["[DNT] Teleport to Tyrhold"] = {
381445,
},
["Fishing (Chen Stormstout Pole + Ducky Bobber) [DNT]"] = {
381448,
},
["Aura: Zen Flight [DNT]"] = {
381449,
381456,
},
["Dragonspawn Cast While Moving, Blue [DNT]"] = {
381450,
},
["Principes du vol"] = {
381451,
},
["[DNT] Monday Item - Send Event"] = {
381452,
},
["[DNT]Whelpling Despawn"] = {
381453,
},
["10.0 Explorers - Ch1Q3 - No Quest to Give - Ping Naleidea to Leave"] = {
381457,
},
["Create Yusa's Hearty Stew Recipe (DNT)"] = {
381459,
},
["Proc Test"] = {
381462,
},
["Sorceruse"] = {
381463,
381466,
},
["Dragonspawn Pink Sunlasses  [DNT]"] = {
381465,
},
["Personal Spotlight [DNT]"] = {
381467,
},
["Attraper un poulain"] = {
381468,
},
["[DNT] Create Monday Item"] = {
381469,
},
["Totem sorceruse"] = {
381470,
},
["Fragment de lance éruptive"] = {
381471,
381475,
381484,
381586,
},
["[DNT] Ultimate Cover"] = {
381477,
},
["Dracthyr Reaction to Flight Ping [DNT]"] = {
381478,
},
["Dracthyr Reaction to Fire Breathing Ping [DNT]"] = {
381479,
},
["[DNT] Create Thursday Item - Summon Fish - 2"] = {
381480,
},
["[DNT] Create Thursday Item w/ Summon Spell"] = {
381481,
},
["Feu de la forge"] = {
381482,
},
["Rétrogradation"] = {
381490,
381491,
381492,
381493,
388387,
443223,
443224,
443225,
443226,
445892,
},
["Rugissement de l’Éveil"] = {
381497,
381507,
381511,
},
["[DNT] Get Scale"] = {
381498,
},
["Playtest Teleport to Waking Shores"] = {
381499,
381510,
383007,
},
["Oublier le vol à dos de Dragon"] = {
381500,
},
["Playtest Teleport to Ohn'ahran Plains"] = {
381505,
},
["Apprendre le vol à dos de Dragon"] = {
381506,
381569,
381571,
},
["Playtest Teleport to Azure Span"] = {
381508,
},
["Playtest Teleport to Thaldraszus"] = {
381509,
},
["Frappement de la tempête"] = {
381512,
381513,
381514,
381515,
},
["Interruption d’explosion nuageuse"] = {
381516,
},
["Souffle de feu rugissant"] = {
381525,
381526,
381969,
1312684,
},
["[DNT] Summon Spellwrought Snowman"] = {
381527,
381544,
},
["Télix le Cornetonnerre"] = {
381529,
},
["Kill Credit - Thomas Softheart [DNT]"] = {
381532,
},
["Impacts lourds"] = {
381535,
381548,
},
["Mucus algide"] = {
381537,
381538,
},
["[DNT] Passive Arcane Pedestal Visual"] = {
381541,
},
["[DNT] Create Sunday Item - Summon Toad"] = {
381546,
},
["[DNT] Create Sunday Item"] = {
381551,
},
["Stick in Mouth (DNT)"] = {
381554,
},
["Réceptacle d’énergie élémentaire temporaire"] = {
381555,
381581,
381715,
381767,
},
["Vents concentrés"] = {
381556,
},
["Invocation d’un aigle des aquilons corrompu"] = {
381557,
},
["Crédit de quête du réceptacle d’énergie élémentaire temporaire"] = {
381561,
},
["Collecte de truffe"] = {
381563,
},
["[DNT] Enable Marked for Butchery"] = {
381565,
},
["[DNT] Enable Gash Frenzy"] = {
381566,
},
["[DNT] Enable Bladestorm"] = {
381567,
},
["[DNT] Enable Greater Healing Rapids"] = {
381568,
},
["Érosion"] = {
381570,
},
["[DNT] 10FX Fire Beam -> STATE_OMNI"] = {
381572,
},
["[DNT] Passive Arcane Energy Visual"] = {
381573,
},
["Assaut sismique"] = {
381576,
381595,
388883,
},
["Déchirure de magie"] = {
381582,
},
["Souffle de foudre en vol"] = {
381583,
},
["Kyrakka"] = {
381589,
382478,
382479,
382480,
382520,
382521,
382677,
398294,
398295,
398299,
},
["[DNT] Enable Ult"] = {
381594,
},
["Crachat du brasier"] = {
381602,
381605,
381606,
381607,
381862,
381864,
382299,
384494,
1309548,
},
["Accélération de montre de gousset"] = {
381609,
},
["[DND] Summon Quaking Spike"] = {
381611,
},
["Glaive de guerre illidari"] = {
381616,
},
["Polyvalence du voleur"] = {
381619,
},
["Embuscade améliorée"] = {
381620,
},
["Parcimonie"] = {
381621,
},
["Précision du lancer"] = {
381629,
},
["Garrot amélioré"] = {
381632,
392401,
392403,
},
["[DNT] In Training Area"] = {
381633,
},
["Venins dangereux"] = {
381634,
},
["Rituel terrestre"] = {
381635,
386923,
},
["[DNT] Backup Renewed Proto-Drake"] = {
381636,
},
["Dose mortelle"] = {
381640,
},
["Mage Portal"] = {
381642,
},
["Dragon Orb Tracker (DNT)"] = {
381643,
},
["Radiance intérieure"] = {
381644,
386405,
450720,
},
["État chaotique"] = {
381645,
},
["[DND] Elemental Artifact"] = {
381646,
381762,
},
["Voyage planaire"] = {
381647,
},
["[DND] Elemental Artifact Turn In"] = {
381648,
381717,
},
["Observatoire du guet du Firmament"] = {
381651,
},
["Défaillance systémique"] = {
381652,
},
["Rune élémentaire"] = {
381656,
},
["Décélération temporelle"] = {
381660,
382801,
383726,
396211,
1230569,
},
["Cosmetic - Holding a Log"] = {
381661,
},
["Tempête incandescente"] = {
381662,
381663,
381670,
},
["Poison amplifiant"] = {
381664,
383414,
394328,
},
["Cosmetic - Holding a Large Stick"] = {
381665,
},
["Inspiration concentrée"] = {
381666,
381668,
},
["[DND] Elemental Artifact Interact"] = {
381671,
381763,
396926,
396931,
},
["Au gré du vent"] = {
381678,
},
["Transport d’énergie instable"] = {
381680,
},
["Achever la proie"] = {
381681,
},
["Retournement"] = {
381682,
},
["Estoc rapide"] = {
381683,
381692,
},
["Débordant de vie"] = {
381684,
381689,
},
["Tourbillon vivant"] = {
381685,
381701,
384327,
384331,
396075,
},
["Vents instables"] = {
381688,
381980,
388557,
388562,
398331,
398335,
},
["Défense tempétueuse"] = {
381690,
},
["Excès de puissance !"] = {
381691,
},
["Énergie arcanique stabilisée"] = {
381695,
383491,
},
["Event Timer [DNT]"] = {
381696,
},
["10.0 Explorers - Ch1Q4 - Ping Naleidea to Leave"] = {
381697,
},
["Forgetempête enflammée"] = {
381699,
381700,
},
["Rayon de la plateforme de saut de terre à feu"] = {
381702,
},
["10.0 Explorers - Ch1Q5 - Ping Naleidea to Leave"] = {
381703,
},
["Écaille de magmammouth muté"] = {
381705,
381727,
},
["Lancer la cinématique"] = {
381709,
408936,
408987,
408988,
408989,
408991,
408993,
408994,
449530,
449531,
453777,
453779,
464991,
465250,
466106,
1214016,
1214017,
1214019,
1217772,
1217774,
1217778,
1225198,
1231650,
1240685,
1253711,
1253712,
1279524,
1279738,
1279761,
1282014,
1282414,
1282866,
1301058,
1301490,
1310042,
1310043,
1310044,
1314052,
1322552,
1322555,
1322572,
1322638,
},
["Cosmetic - Sleep Zzz - Very Small Zs"] = {
381710,
},
["Effrayer les bufflouilles"] = {
381711,
},
["Dragon Orb Tracker 2H (DNT)"] = {
381712,
},
["Éjection des bufflouilles"] = {
381713,
},
["Nuage de pluie triste"] = {
381714,
},
["Temporary Elemental Vessel Quest Credit"] = {
381718,
},
["[DNT] Vision of the Past"] = {
381722,
389172,
403792,
403960,
408613,
411387,
},
["Loot Supplies - No Spawn (DNT)"] = {
381723,
},
["[DNT] Summon Rift - 1a - Timelings"] = {
381728,
},
["[DNT] Summon Rift - 1b - Timeling + Quillboar"] = {
381730,
},
["[DNT] Summon Rift - 3a - Corgi"] = {
381733,
},
["Pierre de protection ancestrale"] = {
381734,
},
["[DNT] Summon Rift - Exit"] = {
381735,
},
["Dragonnets obéissants"] = {
381736,
},
["[DNT] Summon Rift - 2a - Raptor"] = {
381739,
},
["[DNT] Summon Rift - 4a - Murloc"] = {
381744,
},
["Lien primordial"] = {
381755,
1279819,
},
["Frappe de tentacule muté"] = {
381760,
},
["Malédiction du pergélisol"] = {
381765,
},
["Butin de Neltharus"] = {
381766,
381768,
381954,
381955,
381956,
381957,
},
["Robustesse des Kalu’aks"] = {
381769,
},
["[DND] Summon Eruption"] = {
381771,
},
["Fusion de flux"] = {
381776,
381777,
},
["Flammes du seigneur du Feu"] = {
381784,
},
["Toujours plus loin"] = {
381787,
},
["Projectile de terre"] = {
381791,
},
["Charge bondissante de feu à terre"] = {
381792,
},
["Immunités de la plateforme de saut des Titans"] = {
381793,
},
["Retirer les immunités de la plateforme de saut des Titans"] = {
381794,
},
["Visuel de la plateforme de saut des Titans"] = {
381795,
},
["Charge bondissante de terre à feu"] = {
381796,
},
["Recette des Zoldyck"] = {
381798,
},
["Lames trempées de Dragon"] = {
381801,
},
["Carnage aveugle"] = {
381802,
385747,
385754,
},
["[DNT] Dragon Glyph"] = {
381814,
},
["Totem de putréfaction"] = {
381821,
382066,
},
["Raszageth Debug - Kill Elementals"] = {
381829,
},
["[DNT] Summon Rift - 2b - Raptor + Timeling"] = {
381831,
},
["[DNT] Summon Rift - 3b - Timelings + Corgi"] = {
381832,
},
["[DNT] Summon Rift - 4b - Timelings + Murloc"] = {
381833,
},
["Force soudaine"] = {
381836,
},
["Détonation de terre"] = {
381837,
394730,
394731,
},
["[DND] Quest Tracking Data Storage"] = {
381841,
},
["Ice Burrow [DNT]"] = {
381842,
},
["Ping de la fuite de Naleïdéa"] = {
381844,
},
["Moulinet au marteau"] = {
381846,
},
["Prototype de caparaçon régalien achevé"] = {
381848,
},
["Prototype de caparaçon d’exploration achevé"] = {
381849,
},
["Traction de liane"] = {
381850,
412032,
413970,
414125,
414226,
1288383,
},
["[DNT] Wiggly Plant Pully Thing Pull Complete"] = {
381851,
},
["Traversée…"] = {
381853,
381854,
381855,
385795,
385796,
385797,
385798,
385799,
385800,
},
["Bourboculaire"] = {
381856,
},
["Collecteur d’énergie"] = {
381858,
},
["Dryade honoraire"] = {
381859,
},
["[DNT]Summon Whelpling"] = {
381861,
381904,
381905,
381906,
381907,
},
["Tempête de vent vorace"] = {
381863,
},
["Braises enflammées"] = {
381866,
381868,
384773,
1312669,
},
["[DNT] Pulling Wiggly Plant Pully Thing - Beam"] = {
381869,
},
["Culture dynamique"] = {
381870,
},
["Chasse du chevaucheur du ciel"] = {
381871,
},
["Siège passager"] = {
381873,
},
["[DND] Stolen Supplies Target"] = {
381875,
},
["[DNT] Talk to Thomas - Wonders of the World"] = {
381876,
},
["Endurance de combat"] = {
381877,
},
["Manœuvres habiles"] = {
381878,
},
["Perte d’inhibition"] = {
381879,
},
["[DND] Reclaimed Supplies"] = {
381880,
},
["[DNT] NPC Beam - 2 - UI Override Button"] = {
381886,
},
["[DNT] NPC Beam - 1 - Area Trigger"] = {
381889,
},
["[DNT] Photography Mode - Anim 1"] = {
381890,
},
["[DNT] Photography Mode"] = {
381891,
},
["Poche infecte"] = {
381893,
},
["Ruined Wagon [DNT]"] = {
381896,
},
["Blaster Ping (DNT)"] = {
381897,
},
["Heureux !"] = {
381899,
},
["Don de biscuit"] = {
381902,
},
["Dans une tempête de vent vorace"] = {
381909,
},
["[DNT] Rira Energy Controller"] = {
381910,
},
["TDY Test Spell (DNT)"] = {
381912,
},
["Prevent Kick (DNT)"] = {
381917,
},
["Holding Umbrella [DNT]"] = {
381919,
},
["Mote Disappears [DNT]"] = {
381920,
381963,
},
["Ouroboros"] = {
381921,
387350,
},
["Artificier temporel"] = {
381922,
},
["Inhalateur d’âme Zappeur-Gazier"] = {
381924,
387246,
403879,
},
["Create Air Soul (DNT)"] = {
381925,
},
["Create Earth Soul (DNT)"] = {
381926,
},
["Create Fire Soul (DNT)"] = {
381927,
},
["Create Frost Soul (DNT)"] = {
381928,
},
["Chambre magmatique"] = {
381932,
381933,
},
["[DNT] Ping Celormu 1"] = {
381942,
},
["[DNT] Ping Celormu 2"] = {
381943,
},
["[DNT] Ping Celormu 3"] = {
381944,
},
["Mal tellurique"] = {
381947,
385973,
},
["[DNT] NPC Beam - 3 - Cancel Auras"] = {
381948,
},
["[DNT] TEST Pose Anim Kits"] = {
381961,
},
["Électricité statique"] = {
381965,
},
["[DNT] Teleport to Titan Door"] = {
381970,
},
["Defeated [DNT]"] = {
381972,
},
["Channel: Sandstorm [DNT]"] = {
381975,
},
["Perched Sideways on Tree (DNT)"] = {
381976,
},
["Manifest Evil Presence"] = {
381977,
},
["[DNT] Dragonspawn Casting - Crate Hold"] = {
381979,
384599,
},
["[DNT] Path Marker"] = {
381981,
383148,
388096,
398923,
},
["In Range of Dragonspawn Yelling [DNT]"] = {
381983,
},
["10.0 Explorers - Ch1 - Naleidea Offers Next Steps and then Leaves"] = {
381984,
},
["Entailles précises"] = {
381985,
1277804,
},
["Alchemical Breakthrough Bonus Potions (DNT)"] = {
381986,
},
["Alchemical Breakthrough Bonus Phials (DNT)"] = {
381987,
},
["Osselets relancés"] = {
381989,
},
["Exécution sommaire"] = {
381990,
},
["10.0 Explorers - Ch1Q3 - Naleidea Offers Next Steps and then Leaves"] = {
381992,
},
["10.0 Explorers - Ch1Q4 - Naleidea Offers Next Steps and then Leaves"] = {
381994,
},
["10.0 Explorers - Ch1Q5 - Naleidea Offers Next Steps and then Leaves"] = {
381995,
},
["Reunion Scene (DNT)"] = {
381997,
},
["Otter Water Jump (DNT)"] = {
381999,
},
["Bec brûlant"] = {
382002,
382005,
},
["Quaking Cavern [DNT]"] = {
382004,
},
["Cave In [DNT]"] = {
382006,
},
["Lancer la pioche d’Haephesta"] = {
382013,
},
["Abandon Q66729 (DNT)"] = {
382014,
},
["Caresse…"] = {
382016,
},
["Touché par le voile"] = {
382017,
},
["Houle déferlante"] = {
382018,
},
["Arme Viveterre"] = {
382021,
382022,
382023,
382024,
},
["Arme langue de feu améliorée"] = {
382027,
382028,
},
["Maîtrise du totem d’eau"] = {
382030,
},
["Rannan améliore le S.U.P.E.R."] = {
382031,
},
["Chambre d’écho"] = {
382032,
},
["Boucliers déferlants"] = {
382033,
},
["P.A.F."] = {
382034,
},
["Summon Tinnak [DND]"] = {
382037,
},
["Déferlement élémentaire"] = {
382042,
382043,
},
["Vagues incessantes"] = {
382046,
},
["[DNT] Spectral Camera"] = {
382047,
},
["Cœur fissuré de Krânombrel"] = {
382052,
},
["Arcanes instables"] = {
382055,
},
["Quest Controls [DNT]"] = {
382057,
},
["Perturbation d’Uldaman"] = {
382059,
},
["Défense aérienne"] = {
382060,
},
["Ordre : attaque"] = {
382061,
382070,
382077,
382121,
384982,
},
["Summon: Survey Disc [DNT]"] = {
382063,
},
["Croaker Name Override [DNT]"] = {
382064,
},
["Éjection du baril de bufflouilles"] = {
382065,
},
["Tirage de bufflouille"] = {
382068,
},
["Énergies carillonnantes"] = {
382074,
},
["Énergies fredonnantes"] = {
382075,
},
["Énergies chantantes"] = {
382076,
},
["Marque de la terre incarnée"] = {
382078,
},
["Marque du givre incarné"] = {
382079,
},
["Marque du feu incarné"] = {
382080,
},
["Inspiration de la terre"] = {
382081,
},
["Inspiration du givre"] = {
382082,
},
["Inspiration de la flamme"] = {
382083,
},
["Nébulisateur antinuisible"] = {
382084,
383079,
389146,
392624,
392625,
},
["Hommage aux Primalistes"] = {
382085,
},
["Chocs électriques"] = {
382086,
382089,
},
["Improve Harpoon Rope [DND]"] = {
382088,
},
["Inspiration alchimique"] = {
382093,
},
["Weeding [DNT, UNUSED]"] = {
382099,
},
["Éclair conductif"] = {
382100,
1296068,
},
["Ancien tome noir"] = {
382104,
384144,
385183,
385207,
},
["Gangue vitale débordante"] = {
382108,
384646,
385999,
},
["Trait de sentinelle"] = {
382111,
},
["Esquille purulente"] = {
382112,
385830,
385838,
},
["Éjection de geyser"] = {
382115,
},
["Idole de putréfaction pure"] = {
382116,
388603,
388606,
388608,
388611,
},
["[DNT] The Duck's Hat"] = {
382117,
},
["Fusée gnolle frénétique"] = {
382119,
395874,
395875,
},
["Fulmination primordiale"] = {
382120,
},
["Vol de pouvoir"] = {
382126,
},
["Toile cristalline"] = {
382130,
394618,
},
["Piège mortel de diamant"] = {
382132,
397405,
397407,
397510,
397511,
397746,
},
["Posture élémentaire : glace"] = {
382133,
},
["Appât à créature insaisissable"] = {
382134,
383132,
},
["Annulation du repoussement"] = {
382138,
},
["Cor de raid du pays"] = {
382139,
387777,
},
["Matrice résonnante"] = {
382141,
383888,
384037,
384792,
},
["Suite d’ignescence"] = {
382147,
},
["Egg Sparkles [DNT]"] = {
382158,
},
["Faire appel à une bestiole reconnaissante"] = {
382159,
},
["Garde d’auxiliaire"] = {
382161,
},
["Invocation du groupe de chasse"] = {
382163,
382164,
},
["[DNT] Pose"] = {
382165,
},
["[DND] Reclaimed Supplies Credit"] = {
382166,
},
["Bufflouille en fête"] = {
382170,
},
["Rassembler mouton"] = {
382176,
},
["Écrasement arcanique"] = {
382179,
388332,
423688,
1230093,
},
["Apparition d’un festin de bestiole"] = {
382180,
},
["Teleport to Embassy [DNT]"] = {
382181,
},
["Morosité imminente"] = {
382182,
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
["Chercher de la puissance"] = {
382188,
},
["Invocation d’un vent vorace"] = {
382189,
},
["Chercher des personnages alliés"] = {
382190,
},
["Vague primordiale améliorée"] = {
382191,
},
["Repérer des dangers"] = {
382192,
},
["Disque de géomètre"] = {
382193,
},
["Affinité avec le loup ancestral"] = {
382197,
},
["Jump: Dragonriders (JDA)"] = {
382199,
},
["Start RTC: Dragonriders [DNT]"] = {
382200,
},
["Concentration totémique"] = {
382201,
1249675,
},
["Jump Down (JDA)"] = {
382203,
},
["Jump: Djaradin (JDA)"] = {
382204,
},
["Jump: Primalists (JDA)"] = {
382205,
},
["Start RTC: Djaradin [DNT]"] = {
382206,
},
["Start RTC: Primalists [DNT]"] = {
382207,
},
["Clear CDs [DNT]"] = {
382210,
382211,
},
["Vents d’Al’Akir"] = {
382215,
382216,
},
["Piétinement large"] = {
382233,
},
["Létalité"] = {
382238,
1259922,
},
["Assassin au sang froid"] = {
382245,
},
["Livre en feu"] = {
382248,
},
["[DNT] Crystal Beam - East - 2 - UI Override Button"] = {
382254,
},
["[DND] Winter Veil Tree Area Trigger"] = {
382255,
},
["Saupoudrage arcanique"] = {
382259,
},
["Jeu de jambes rapide"] = {
382260,
},
["Orbe de dévastation"] = {
382261,
382262,
418112,
},
["Dummy aura - argali clone applies aura that is despawn timer, 10 sec [DNT]"] = {
382263,
},
["Vol temporel"] = {
382264,
382279,
},
["Charge véhémente"] = {
382265,
382267,
382274,
382276,
382277,
382278,
},
["Régénération de capture de proto-drake"] = {
382271,
},
["[DNT] Console Activate"] = {
382273,
},
["Lame consacrée"] = {
382275,
382522,
404834,
407475,
462970,
},
["[DNT] Spark Waiting"] = {
382283,
},
["[DNT] Flag Achievement Tracking Quest"] = {
382284,
},
["[DNT] Summon Trilvarus"] = {
382285,
},
["Placer le drapeau"] = {
382287,
388269,
1275626,
},
["Drapeau de cartographe"] = {
382288,
},
["Avancée"] = {
382295,
382296,
426302,
},
["Esprit alerte"] = {
382297,
},
["[DNT] Ritual Olias Rivershaw"] = {
382304,
},
["Arcanocristallisation"] = {
382307,
382963,
},
["Piétinement renforcé"] = {
382308,
},
["Éveil ancestral"] = {
382309,
382311,
},
["Fisher Photo Eligibility [DNT]"] = {
382313,
382314,
},
["Arme Viveterre améliorée"] = {
382315,
},
["Manches rallongées tarabiscotées"] = {
382317,
},
["Garde-poignets inutilement complexes"] = {
382318,
},
["Crispins compliqués"] = {
382319,
},
["Protections de poignet difficiles"] = {
382320,
},
["Dézingueur"] = {
382321,
},
["Charge de déconstruction primordiale"] = {
382322,
384382,
384434,
386507,
},
["Grenade gluante"] = {
382323,
384141,
392612,
392613,
},
["Bricolage : souffle de Neltharion"] = {
382324,
},
["Pignon pour projectile à propulsion"] = {
382325,
385775,
385939,
385942,
386127,
386136,
},
["Scanner thermique à haute intensité"] = {
382326,
386152,
386153,
386154,
386156,
386157,
386158,
386159,
},
["Fagot de feux d’artifice"] = {
382327,
},
["É.G.I.D.E."] = {
382328,
385817,
385819,
385820,
394109,
394114,
},
["Canne à pêche en khaz’gorite"] = {
382329,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
