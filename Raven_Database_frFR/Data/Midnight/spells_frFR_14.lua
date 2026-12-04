local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "frFR" then return end

local spells = {
["Corruption - Efficace 2"] = {
324852,
},
["Corruption - Efficace 1"] = {
324853,
},
["Corruption - Invalidation 3"] = {
324854,
},
["Âme vulnérable"] = {
324855,
324971,
},
["Corruption - Invalidation 2"] = {
324856,
},
["Corruption - Invalidation 1"] = {
324857,
},
["Corruption - Magistral 3"] = {
324858,
},
["Enchevêtrement de roncépine"] = {
324859,
},
["Corruption - Magistral 2"] = {
324860,
},
["Corruption - Magistral 1"] = {
324861,
},
["Corruption - Polyvalent 1"] = {
324862,
},
["Vision du futur"] = {
324863,
324876,
347818,
347820,
},
["Corruption - Polyvalent 2"] = {
324864,
},
["Corruption - Polyvalent 3"] = {
324865,
},
["Corruption - Drastique 1"] = {
324866,
},
["Corruption - Drastique 2"] = {
324868,
},
["Corruption - Drastique 3"] = {
324870,
},
["Confinement d’anima"] = {
324871,
},
["Corruption - Évitant 3"] = {
324874,
},
["Corruption - Évitant 2"] = {
324875,
},
["Corruption - Siphonneur 1"] = {
324877,
},
["Suppression de charge"] = {
324878,
398387,
417183,
1257919,
},
["Corruption - Siphonneur 2"] = {
324879,
},
["Corruption - Siphonneur 3"] = {
324880,
},
["Corruption - Éclair de lucidité"] = {
324881,
},
["Corruption - Rituel du Vide 1"] = {
324882,
},
["Corruption - Rituel du Vide 2"] = {
324884,
},
["Corruption - Rituel du Vide 3"] = {
324885,
},
["Corruption - Appendice dénaturé 1"] = {
324886,
},
["Corruption - Appendice dénaturé 2"] = {
324887,
},
["Corruption - Appendice dénaturé 3"] = {
324888,
},
["Corruption - Étoiles infinies 1"] = {
324889,
},
["Corruption - Étoiles infinies 2"] = {
324890,
},
["Corruption - Étoiles infinies 3"] = {
324891,
},
["Corruption - Déferlement de vitalité 1"] = {
324892,
},
["Corruption - Déferlement de vitalité 2"] = {
324893,
},
["Corruption - Déferlement de vitalité 3"] = {
324894,
},
["Corruption - Évitant 1"] = {
324895,
},
["Corruption - Emballement du pouls 1"] = {
324896,
},
["Corruption - Emballement du pouls 2"] = {
324897,
},
["Corruption - Emballement du pouls 3"] = {
324898,
},
["Corruption - Esprit affûté 1"] = {
324899,
},
["Corruption - Esprit affûté 2"] = {
324900,
},
["Corruption - Esprit affûté 3"] = {
324901,
},
["Corruption - Blessure hémorragique"] = {
324902,
},
["Corruption - Vérité ineffable 1"] = {
324903,
},
["Corruption - Vérité ineffable 2"] = {
324904,
},
["Corruption - Dévastation du Crépuscule 1"] = {
324905,
},
["Corruption - Dévastation du Crépuscule 2"] = {
324906,
},
["Corruption - Dévastation du Crépuscule 3"] = {
324907,
},
["Charge galopante"] = {
324908,
324910,
324911,
324912,
324913,
331909,
332798,
386656,
386657,
386658,
400428,
419409,
419410,
419411,
419412,
420935,
420938,
421851,
421852,
448942,
448944,
448946,
448949,
1321951,
1321956,
1321962,
},
["Lacération furieuse"] = {
324909,
324922,
337683,
340818,
340819,
},
["Nourrir la forêt"] = {
324914,
},
["Send Event - Ta'eran"] = {
324916,
},
["Lancer de globule"] = {
324920,
453129,
453130,
473918,
473921,
473923,
473933,
},
["Explosion de ronces"] = {
324923,
325006,
325027,
341895,
341896,
341898,
426587,
1234743,
},
["[DNT] Summon Spell Focus"] = {
324925,
324942,
},
["Play RTC: Soulbind with Mikanikos"] = {
324927,
},
["Volonté de Lysonia"] = {
324929,
},
["Porter des matières premières"] = {
324930,
},
["Start Private Conversation"] = {
324931,
324934,
324935,
324936,
324938,
324939,
324940,
324941,
324943,
324944,
324945,
324949,
324950,
324951,
324952,
324953,
327165,
},
["[DNT] Kill Credit: Raw Materials"] = {
324932,
},
["[DNT] Cancel Carry Aura"] = {
324933,
},
["Dépoussiérage"] = {
324937,
},
["[DNT] Summon Alluvium"] = {
324947,
},
["Extraction de moelle osseuse maldraxxi"] = {
324948,
},
["Breakable BarSweepStand"] = {
324954,
},
["[DNT] Sika Read Scroll"] = {
324957,
},
["[DNT] Mod Phase Shift : Cave Forge with Heirmir"] = {
324958,
},
["[DNT] Sophone Holds the Flame"] = {
324961,
},
["[DNT] Kill Credit: Creatures"] = {
324965,
324967,
324969,
},
["Bannière du Primat"] = {
324966,
324968,
324970,
},
["Allumé"] = {
324977,
324978,
},
["Recherche du catalyseur"] = {
324981,
324985,
},
["Morsure de voile-de-brume"] = {
324986,
324987,
},
["Tir ciblé : tête"] = {
324992,
325033,
},
["Tir ciblé : bras"] = {
324993,
325034,
},
["Tir ciblé : jambe"] = {
324994,
325036,
},
["Lames aux nombreux yeux"] = {
325001,
325002,
},
["Drinking Tea (Sitting) [DNT]"] = {
325003,
450327,
},
["Essence vide"] = {
325011,
},
["Temps d’introspection"] = {
325012,
},
["Talent Access [DNT]"] = {
325014,
},
["Ardenweald - Garden - Tutorial - Phase 6 abandon"] = {
325017,
},
["Sitting [DNT]"] = {
325018,
},
["Minage d’Ombreterre"] = {
325019,
},
["Nova transcendée"] = {
325020,
325041,
},
["Déchirure de voile-de-brume"] = {
325021,
},
["Balayage acéré"] = {
325022,
329321,
342250,
344993,
358224,
},
["Mâchoires de pierre"] = {
325024,
329324,
},
["State FX"] = {
325026,
},
["Chakram de mort"] = {
325028,
325037,
325507,
325553,
335932,
361756,
440343,
},
["Piètre illusion"] = {
325035,
},
["Identification du catalyseur"] = {
325039,
},
["Norfendre sélectionné"] = {
325042,
},
["Extraction des péchés"] = {
325063,
326542,
},
["Vices et souffrance"] = {
325064,
339615,
342288,
},
["Charge de l’Hallali"] = {
325065,
325296,
325303,
325304,
325305,
325321,
},
["Tactiques de l’Hallali"] = {
325066,
343594,
},
["Cor de l’Hallali"] = {
325067,
325268,
325270,
},
["Techniques d’aiguisage vorkaï"] = {
325072,
325485,
325486,
},
["Summon Warlord Grimaxe (DNT)"] = {
325075,
325076,
},
["Champion ascendant"] = {
325077,
334704,
},
["Combat dans l’arène"] = {
325078,
},
["[DNT] Test Sound Anima Bastion Nova Heavy"] = {
325079,
},
["Signaler les trajets aériens"] = {
325083,
325086,
},
["Ping Guardians: Go Away [DNT]"] = {
325088,
},
["Maintain Summon: Chitchat [DNT]"] = {
325089,
},
["Summon Chitchat [DNT]"] = {
325090,
},
["Chi purifié"] = {
325092,
},
["Quitter la mission de bombardement avec Xandria"] = {
325096,
},
["Visuel d’illusion de porte"] = {
325097,
},
["[DNT] Empower Pauldrons"] = {
325098,
},
["[DNT] Empower Pauldrons Visual"] = {
325100,
},
["Flatté"] = {
325101,
},
["Flattery Access [DNT]"] = {
325103,
},
["Compliment"] = {
325104,
},
["Barre d’énergie de Lamevenin"] = {
325105,
},
["[DNT] Gorger Stomp"] = {
325106,
},
["Summon Throg (DNT)"] = {
325107,
},
["Summon Throg - Combat Training (DNT)"] = {
325108,
},
["[DNT] Despawn Kleia"] = {
325110,
},
["Interact (Send Event) - Witherfall Ruins [DNT]"] = {
325111,
},
["Parasol volé"] = {
325112,
},
["[DNT] Abandon Quest"] = {
325113,
361681,
468976,
470481,
1223584,
1260509,
1260510,
},
["Transfusion impie"] = {
325118,
325203,
},
["Flamme vaillante"] = {
325119,
327131,
342543,
},
["Kill Credit: Find Parasol [DNT]"] = {
325120,
},
["[DNT] Ping: Crucible Complete"] = {
325123,
},
["AICast: Place Parasol [DNT]"] = {
325124,
},
["Horde Introduction (DNT)"] = {
325125,
},
["Prélude à la scène du parasol"] = {
325126,
},
["Invocation de mangeur d’âmes"] = {
325127,
325176,
347222,
},
["Flatterie"] = {
325129,
},
["Chercher les outils"] = {
325132,
},
["AICast: Loot Crate [DNT]"] = {
325134,
},
["Mission Disabled [DNT]"] = {
325138,
},
["Restes kyrians"] = {
325141,
325152,
},
["Carillon d’onction"] = {
325142,
},
["Talent Visual [DNT]"] = {
325144,
325146,
},
["Ouvrir le conteneur d’anima"] = {
325145,
},
["AICast: Place Toolkit [DNT]"] = {
325148,
},
["Poser les outils de Vulca"] = {
325149,
},
["Morceaux défaits"] = {
325151,
},
["Lance-soie"] = {
325154,
325155,
325637,
},
["AICast: Loot Teapot [DNT]"] = {
325156,
},
["Récupérer la théière égarée"] = {
325157,
},
["Contenir le goliath"] = {
325158,
},
["Purotin conscrit"] = {
325160,
},
["AICast: Place Teapot [DNT]"] = {
325161,
},
["Poser la théière de Tubbins"] = {
325162,
},
["[DNT] Anima Barrier - Parallel to Ground"] = {
325167,
},
["Teleport to Finale Scenario [DNT]"] = {
325168,
},
["Assassin de la couvée"] = {
325170,
332314,
},
["Bouclier vaillant"] = {
325171,
},
["Check: Skip to Start 3 Location [DNT]"] = {
325172,
},
["Check: Skip to Start 4 Location [DNT]"] = {
325173,
},
["Visuel fantôme ténébreux"] = {
325175,
},
["Flammes célestes"] = {
325177,
325190,
1263353,
1263641,
1263661,
1263667,
},
["[DNT] Dummy - Nothing Happens"] = {
325178,
351618,
},
["Animation d’un chiropteffroi"] = {
325179,
325185,
325187,
},
["Summon Grimaxe - Combat Training (DNT)"] = {
325180,
325181,
},
["Frappe lésionnelle"] = {
325183,
},
["Bouclier abandonné"] = {
325189,
325191,
328050,
328051,
328397,
},
["Invocation de négociant"] = {
325192,
325193,
},
["Kill Credit - Freed Soul"] = {
325195,
},
["Invocation de Chi Ji, la Grue rouge"] = {
325197,
325211,
331645,
343818,
343820,
343821,
344035,
358522,
},
["Écorce"] = {
325204,
368364,
},
["Screen Effect: Bright Light [DNT]"] = {
325206,
},
["Screen Effect: Dark Spot [DNT]"] = {
325207,
},
["Breuvage poussière-d’os"] = {
325216,
325217,
325218,
328296,
335937,
386274,
386275,
386276,
},
["Glyphe de destruction"] = {
325219,
325236,
325324,
325331,
325361,
},
["Cryptogramme chaotique"] = {
325220,
},
["Injection d’anima"] = {
325223,
325224,
},
["Brèche du conteneur"] = {
325225,
327101,
327102,
},
["Détonation d’anima"] = {
325226,
349999,
},
["Éventail de lames-venin"] = {
325230,
},
["[DNT] Vision"] = {
325231,
358840,
},
["Tir d’anima"] = {
325233,
},
["Tral’ruthen"] = {
325235,
},
["Breakable WAScrubbing 01 (Upper Only)"] = {
325237,
},
["Tient une pierre tombale"] = {
325239,
},
["Porter une pile de caisses (2)"] = {
325242,
},
["Porter une pile de caisses (3)"] = {
325244,
},
["Porter une spore"] = {
325247,
331837,
},
["Prospection de l’Ombreterre"] = {
325248,
},
["Impact fouisseur"] = {
325250,
326463,
326530,
408830,
},
["Vice d’orgueil"] = {
325251,
},
["Balise d’orgueil"] = {
325252,
},
["Ping Emeni Stitchyard"] = {
325253,
},
["Pointes en fer"] = {
325254,
325257,
325260,
325261,
325262,
351867,
351872,
},
["Récupération orgueilleuse"] = {
325255,
},
["Explosion ralentissante"] = {
325256,
},
["Maître de la mort"] = {
325258,
325274,
325279,
325281,
325288,
334913,
345676,
408375,
},
["Convoitise brûlante"] = {
325263,
325265,
},
["Opportunisme"] = {
325264,
394745,
},
["Coup parfait"] = {
325266,
},
["Chargez !"] = {
325271,
325273,
357760,
357763,
357764,
382431,
1259633,
},
["Courroux dévot"] = {
325272,
},
["250 stygies"] = {
325275,
},
["Puissance sédentaire"] = {
325276,
},
["Célérité paresseuse"] = {
325282,
},
["Déflagration d’ascension"] = {
325283,
325315,
},
["Corps d’assemblage : « Cordier »"] = {
325284,
},
["Barre de puissance"] = {
325285,
},
["[DNT] Energize Missile"] = {
325286,
},
["Trait de décimation"] = {
325289,
325299,
327059,
327070,
327072,
335942,
386696,
386698,
386699,
386704,
386705,
},
["[DNT] Ping: Jaina Found"] = {
325290,
},
["Dévotion fervente"] = {
325291,
},
["[DNT] Energize Medium"] = {
325292,
},
["[DNT] Event: DKs Advance to Calcis"] = {
325293,
},
["Kill Credit: Alexandros Area Secured"] = {
325295,
},
["Summon Warlord Breka (DNT)"] = {
325301,
325302,
},
["Choix de l’Antre"] = {
325310,
},
["Tir entravant"] = {
325312,
325336,
325362,
325369,
325425,
327806,
345045,
},
["Activer la rune d’élite"] = {
325313,
325317,
},
["Mouvement hâtif"] = {
325316,
},
["3 âmes libérées"] = {
325318,
},
["Vice d’envie"] = {
325320,
},
["Miasme envieux"] = {
325322,
},
["[DNT] Scene - Kyrian Ambush"] = {
325323,
},
["Éruption d’ascension"] = {
325326,
347625,
},
["Soins avides"] = {
325327,
},
["9.0 Jewelcrafting - Gem Counter (DNT)"] = {
325328,
},
["9.0 Jewelcrafting - Cut Blue Gem (DNT)"] = {
325329,
},
["Cercles des Faë"] = {
325330,
},
["Fermer le conteneur d’anima"] = {
325332,
},
["Dissolution de Maldraxxus"] = {
325334,
},
["Straddling Jewel Doublet - Aura (DNT)"] = {
325335,
},
["Apparition à l’impact"] = {
325337,
1221950,
},
["Dynamisation moyenne"] = {
325339,
},
["Dynamisation de projectile"] = {
325340,
},
["Forcer l’incantation de la dynamisation"] = {
325342,
},
["[DNT] Heirmir Moves to Forge"] = {
325343,
},
["Torghast - Elite Rune Boss Aura"] = {
325344,
},
["Redimensionneur surchargé"] = {
325347,
325348,
},
["Envie dévorante"] = {
325349,
},
["Fragments destructeurs"] = {
325350,
325351,
325357,
},
["Immunité au Glyphe de destruction"] = {
325353,
},
["Lance antrelige"] = {
325355,
325423,
325604,
331241,
335027,
335063,
335064,
352195,
353406,
},
["[DNT] Placeholder RTC - Week 7"] = {
325358,
},
["Rite de suprématie"] = {
325360,
325371,
325390,
325723,
325724,
325791,
327440,
},
["Tir de redimensionneur"] = {
325364,
},
["Re-Sizer Blast (DNT)"] = {
325365,
},
["Points de combo"] = {
325367,
},
["Re-sizer Slaughter (DNT)"] = {
325368,
},
["Transport de Mograine"] = {
325370,
326631,
},
["Taux de régénération d’énergie"] = {
325372,
},
["[DNT] Test Sound Anima Bastion Forsworn Bolt"] = {
325373,
},
["[DNT] Test Sound Anima Bastion Forsworn Channel Beam"] = {
325375,
},
["Consommer un point de combo"] = {
325376,
},
["[DNT] Placeholder RTC : Ossium Horror Spawn"] = {
325377,
333529,
347266,
},
["Grâce revitalisante"] = {
325378,
},
["Dévoiler les désirs"] = {
325379,
325914,
325915,
326256,
331911,
331968,
331969,
331970,
339529,
341621,
},
["Désirs déformés"] = {
325382,
339528,
},
["Choix"] = {
325383,
325409,
325410,
414880,
422092,
422101,
428561,
442306,
449861,
463366,
1228224,
1267127,
1299491,
1299492,
},
["Volte-face"] = {
325384,
340452,
340569,
},
["Fardeau de rage"] = {
325385,
},
["Kill Credit - Construct Parts"] = {
325387,
},
["Couvert de spriggans"] = {
325388,
},
["Annuler 1 charge de Couvert de spriggans"] = {
325389,
},
["Bouton d’action supplémentaire"] = {
325391,
336664,
},
["Spriggans supprimés"] = {
325392,
},
["Temp Objective Check (DNT)"] = {
325394,
},
["Tissage de clones d’ombre"] = {
325396,
},
["Ralentissement cumulable de Tir entravant"] = {
325397,
},
["Open Door + Reset All [DNT]"] = {
325398,
},
["Étincelle hyperluminique"] = {
325399,
350796,
355922,
},
["Sélection : Outreterre"] = {
325400,
},
["Rough Landing (DNT)"] = {
325401,
},
["[DNT] Validated Conversation Begin"] = {
325402,
},
["[DNT] Calcis Teleport"] = {
325403,
325405,
325411,
325412,
},
["Lame runique chargée"] = {
325404,
335589,
352724,
352725,
},
["[DNT] Bootus Conversation"] = {
325414,
},
["Shadowlands Soul - Anim Replacements [DNT]"] = {
325416,
},
["Frappe drainante"] = {
325419,
377629,
377633,
},
["Vide d’anima"] = {
325420,
},
["Réabsorption d’anima"] = {
325424,
325433,
344840,
},
["Invocation de Hache-Sinistre"] = {
325428,
325429,
},
["Voler avec Kynthia"] = {
325431,
},
["[DNT] Body Burst"] = {
325432,
},
["[DNT] In Range"] = {
325434,
},
["[DNT] Out of Range"] = {
325435,
334303,
},
["[DNT] Range Trigger"] = {
325436,
334304,
},
["Lancer une friandise"] = {
325438,
},
["[DNT] Summon Jaina"] = {
325439,
326478,
326479,
327512,
},
["Frappe de victoire"] = {
325440,
},
["Spawn FX"] = {
325441,
327231,
328335,
328599,
336544,
336548,
336557,
339293,
},
["Incubation terminée"] = {
325445,
},
["Guerrier - initial"] = {
325446,
},
["[DNT] Goo Pool"] = {
325449,
},
["Corps d’assemblage : « Bonne-Bouille »"] = {
325451,
},
["Corps d’assemblage : « Marz »"] = {
325452,
},
["Corps d’assemblage : « Dionée »"] = {
325453,
},
["Corps d’assemblage : « Atticus »"] = {
325454,
},
["Invocation de la Main du courage"] = {
325455,
},
["Corps d’assemblage : « Miru »"] = {
325458,
},
["Couvert de substance visqueuse"] = {
325460,
},
["Téléportation : Tombe-Fierté"] = {
325462,
},
["Clones kyrians"] = {
325463,
},
["Cosmetic - Kneel With Plate (Meats, Long Plate) (Dredger)"] = {
325466,
},
["Dévoration"] = {
325470,
1234344,
1252049,
1276292,
1288123,
1292443,
1300248,
1300249,
1300404,
1302574,
1302629,
},
["[DNT] Riding Necropolis"] = {
325471,
},
["[DNT] Summon Thrall"] = {
325472,
326488,
326491,
327517,
},
["[DNT] Calcis Escort"] = {
325473,
},
["Rempart de garde-de-pierre"] = {
325474,
},
["[DNT] Event: Calcis Ambush 01"] = {
325475,
},
["9.0 Jewelcrafting - Cut Green Gem (DNT)"] = {
325480,
},
["9.0 Jewelcrafting - Cut Orange Gem (DNT)"] = {
325481,
},
["9.0 Jewelcrafting - Cut Purple Gem (DNT)"] = {
325482,
},
["9.0 Jewelcrafting - Cut Red Gem (DNT)"] = {
325483,
},
["9.0 Jewelcrafting - Cut Yellow Gem (DNT)"] = {
325484,
},
["Creuset des âmes"] = {
325487,
},
["Invocation d’un acarus dévoreur"] = {
325488,
325603,
345885,
345951,
},
["[DNT] Summon DK 01"] = {
325489,
},
["[DNT] Summon DK 02"] = {
325490,
},
["Conversation - Blightbone Entrance"] = {
325491,
},
["[DNT] Summon DK 03"] = {
325493,
327564,
},
["[DNT] Summon DK 04"] = {
325494,
327566,
},
["[DNT] Summon DK 05"] = {
325495,
327567,
},
["Libération de fardeaux"] = {
325498,
325504,
325516,
336572,
},
["[DNT] Extractor FX"] = {
325499,
},
["[DNT] Extractor FX 02"] = {
325500,
},
["TEST - Experience Bonus +5%"] = {
325505,
},
["Choc commotionnant"] = {
325506,
341308,
341471,
341472,
427382,
464876,
474223,
},
["[DNT] Summon DK 06"] = {
325508,
327568,
},
["Anima d’Halkias"] = {
325509,
},
["[DNT] Summon DK 07"] = {
325510,
327569,
},
["[DNT] Summon DK 08"] = {
325511,
},
["[DNT] Mikanikos Rune Display"] = {
325515,
},
["[DNT] Summon DK 09"] = {
325517,
},
["[DNT] Summon DK 10"] = {
325518,
},
["[DNT] Summon DK 11"] = {
325520,
},
["[DNT] Summon DK 12"] = {
325521,
},
["Poussée mortelle"] = {
325523,
},
["[DNT] Phase Exclusion"] = {
325525,
329824,
1327647,
},
["Vecteur de peste"] = {
325527,
325548,
1313767,
},
["Fardeau commun"] = {
325528,
},
["Sélection : Pandaria"] = {
325530,
},
["[DNT] Event: Calcis Ambush 02"] = {
325532,
},
["[PH] Extractor Shenanigans"] = {
325533,
325540,
},
["Sélection : Draenor"] = {
325534,
},
["Sélection : Cataclysm"] = {
325537,
},
["Visions tordues"] = {
325538,
},
["Sélection : Legion"] = {
325539,
},
["Voile d’anima"] = {
325541,
325542,
343948,
348736,
350924,
350926,
350932,
},
["Libération de fardeau"] = {
325544,
327133,
},
["Rempart d’ombresoie"] = {
325545,
},
["[DNT] Event: Calcis Ambush 03"] = {
325546,
},
["Lames-venin"] = {
325550,
325551,
331742,
},
["Entaille cytotoxique"] = {
325552,
333434,
333437,
333438,
},
["See Summons [DNT]"] = {
325555,
},
["Phased [DNT]"] = {
325559,
342265,
},
["Don't See Summons [DNT]"] = {
325561,
},
["9.0 Transport de munitions de baliste"] = {
325562,
},
["Volonté éternelle"] = {
325563,
325564,
325565,
325568,
325569,
325570,
325572,
326744,
},
["Interact  (Summon Saddle Ready Tauralus)"] = {
325573,
},
["Bénédiction de la reine de l’hiver"] = {
325582,
326599,
},
["Attendre la bénédiction de la reine"] = {
325583,
},
["Bénédiction en cours"] = {
325584,
},
["Béni par la reine de l’hiver"] = {
325585,
},
["Fureur de Bwonsamdi"] = {
325587,
327891,
330101,
334663,
},
["Invocation : menaces des purotins"] = {
325588,
345906,
345954,
},
["Déflagration teigneuse"] = {
325590,
},
["Javelots fidèles"] = {
325591,
327132,
},
["Fragments d’ombre"] = {
325593,
325596,
325611,
327125,
335307,
},
["Brûlure d’anima"] = {
325595,
},
["Traversée vers le cœur de la Forêt"] = {
325602,
},
["Choc résonnant"] = {
325605,
325632,
},
["Traversée vers la crête Croulante"] = {
325607,
},
["Extraction de souvenir"] = {
325609,
329017,
329019,
329021,
334021,
336568,
336571,
336678,
336679,
337132,
337138,
337365,
337366,
337487,
337489,
339387,
339388,
339568,
339569,
339817,
339821,
340372,
340373,
340386,
340387,
},
["[DNT] Mirror Channel"] = {
325610,
325978,
},
["Traversée vers Champ-Dormant"] = {
325614,
345302,
},
["Traversée vers les rives de la Vie"] = {
325616,
},
["Traversée vers le bosquet du Brunant"] = {
325617,
},
["Traversée vers la Gormelière"] = {
325618,
},
["Traversée vers Tirna Scithe"] = {
325619,
},
["Traversée vers le séjour des Anciens"] = {
325620,
},
["Traversée vers la Lisière"] = {
325621,
},
["[DNT] Ping: DKs Run"] = {
325622,
},
["Cryptogramme de déplacement"] = {
325624,
325848,
334775,
},
["Traversée vers l’Inconnu"] = {
325626,
325627,
325628,
325629,
325657,
325658,
325660,
325663,
336475,
336480,
343559,
343573,
},
["[DNT] Lysonia Transform"] = {
325630,
332728,
},
["Ping Dead Kyrian"] = {
325633,
344151,
},
["Crystal FX"] = {
325638,
},
["Au cœur de l’Anneau"] = {
325641,
325668,
325669,
325670,
325671,
325672,
325674,
325675,
325676,
325677,
325678,
325679,
325680,
325681,
325682,
325683,
325685,
325686,
325688,
355203,
},
["[DNT] Janet Transform"] = {
325643,
},
["[DNT] Summon DK A"] = {
325646,
325648,
},
["Effondrement cosmique"] = {
325647,
325691,
1234261,
1234263,
1234264,
1234265,
1234269,
1234270,
1234271,
1234273,
1247002,
},
["[DNT] Summon DK B"] = {
325649,
325652,
},
["Conversation - Blightbone Exit"] = {
325650,
},
["Résonateur archonique"] = {
325651,
325653,
325656,
},
["Conversation - Amarth Approach"] = {
325654,
},
["Invocation d’infuseuse"] = {
325655,
},
["Âme scindée"] = {
325661,
},
["Conversation - Amarth/Xandria Encounter"] = {
325664,
},
["Conversation - Amarth Death"] = {
325666,
},
["Conversation - Zolramus Entrance"] = {
325667,
},
["Cosmetic Sin Removal"] = {
325689,
},
["Conversation - Nalthor Intro"] = {
325690,
},
["Toiles de soie"] = {
325692,
},
["Shadowlands - Ambient Sound State - Core"] = {
325693,
},
["Shadowlands - Ambient Sound State - Override Positive"] = {
325695,
},
["Appel au chaos"] = {
325696,
325698,
325706,
403382,
408487,
},
["Collecte de vices"] = {
325700,
},
["[DNT] Summon Flight"] = {
325703,
325712,
},
["Regroupement de lance-soie"] = {
325707,
},
["Absorption du vice"] = {
325708,
325715,
},
["Shadowlands - Ambient Sound State - Override Negative"] = {
325709,
},
["Shadowlands - Ambient Sound State - Nearby Threat"] = {
325710,
},
["[DNT] Drop Combat"] = {
325711,
325746,
},
["Anima rémanent"] = {
325713,
325718,
332669,
339553,
339554,
342281,
},
["Mal libéré"] = {
325717,
325750,
325754,
},
["Ajouter un point de combo"] = {
325720,
},
["Apaiser le trottesoie"] = {
325722,
326008,
},
["Artifice cosmique"] = {
325725,
},
["Confluence d’anima"] = {
325726,
337263,
},
["Essaim adaptatif"] = {
325727,
325733,
325748,
335935,
391888,
391889,
391891,
440342,
446701,
},
["Grenade éclat-d’os"] = {
325728,
},
["Cristaux drainés"] = {
325729,
},
["[DNT] Summon Mikanikos"] = {
325730,
},
["Couvre-œil d’Herne"] = {
325734,
},
["Barrière d’anima"] = {
325735,
331021,
},
["[DNT] Anima Shield"] = {
325736,
},
["Activation de cocon de graine sauvage"] = {
325739,
},
["[RP ONLY] Cosmetic Transform: Revendreth Statues"] = {
325741,
},
["Graine de Maldraxxus"] = {
325743,
},
["Donner de la soie"] = {
325744,
326098,
},
["Porter un plateau"] = {
325745,
325824,
325825,
},
["Faction Check (DNT)"] = {
325749,
},
["Summon Mithdran + Stalker (DNT)"] = {
325751,
325753,
},
["Effets de lumière : salle de Skoldus"] = {
325755,
},
["Téléportation : terrasse Éternelle"] = {
325756,
},
["Effets de lumière : chambres aux Fractures"] = {
325759,
},
["Effets de lumière : Forges des Âmes"] = {
325760,
},
["Effets de lumière : Interstice Cœur-algide"] = {
325761,
},
["Effets de lumière : Mort’regar"] = {
325762,
},
["Effets de lumière : Les étages supérieurs"] = {
325766,
},
["Anima en bouteille"] = {
325768,
325769,
325774,
325917,
326257,
329620,
331975,
331976,
331977,
331980,
339075,
339555,
339556,
339557,
342280,
},
["Approach [DNT]"] = {
325770,
},
["[DNT] Ping Mikanikos - Cache 01"] = {
325771,
},
["[DNT] Ping Mikanikos - Cache 02"] = {
325772,
},
["Lancer les quêtes d’intro d’Oribos"] = {
325773,
},
["Quête d’intro Oribos"] = {
325775,
},
["Insigne de l’armée des Ténèbres"] = {
325776,
},
["Téléportation : salles de l’Expiation"] = {
325777,
348534,
},
["Téléportation : Malbois"] = {
325778,
},
["Missiles de cristal"] = {
325779,
},
["Téléportation : donjon de la Domination"] = {
325780,
},
["Téléportation : fourré des Dévoreurs"] = {
325781,
},
["[DNT] Ping Steward"] = {
325785,
1270496,
},
["Gloire"] = {
325787,
326068,
353577,
364934,
},
["Forgé par l’honneur"] = {
325792,
325794,
325795,
325796,
341517,
341518,
347579,
349965,
349966,
349967,
349968,
349969,
349970,
349971,
354537,
354595,
354596,
354599,
354604,
354606,
354608,
372875,
372876,
372877,
372878,
372879,
372880,
372881,
},
["Flasque de Lumière"] = {
325800,
},
["Flasque de souffrance"] = {
325801,
},
["Cosmos infini"] = {
325807,
},
["Récolte de soie"] = {
325813,
325843,
},
["Summon Tamable Pet (DNT)"] = {
325816,
325817,
},
["[DNT] Cosmetic Spawn State Dead"] = {
325819,
344800,
387851,
398936,
413591,
421412,
421906,
421907,
463462,
},
["Tissage de trottesoie"] = {
325822,
},
["[DNT] Kill Credit: Gain Entry"] = {
325826,
},
["Marqueur de liste"] = {
325828,
},
["Puissance nécrotique"] = {
325829,
325832,
},
["Calice sans fond"] = {
325830,
325865,
},
["Sur la liste"] = {
325837,
},
["Trait dissolvant"] = {
325844,
},
["Graine de Revendreth"] = {
325845,
},
["Vices aggravants"] = {
325846,
},
["État de Givre"] = {
325847,
},
["Poids du vice"] = {
325851,
},
["Ping de marqueur de liste"] = {
325853,
},
["Tornade d’os"] = {
325854,
},
["Orbe caustique"] = {
325855,
325858,
325921,
325927,
325960,
},
["Couleur de puissance"] = {
325856,
},
["Race Check for Critter (DNT)"] = {
325857,
325945,
},
["Anima répliqué"] = {
325859,
},
["Lancer l’évènement de commérage"] = {
325864,
336505,
},
["Consommer le vice"] = {
325866,
326838,
326840,
},
["Pierre parlementaire"] = {
325867,
325870,
},
["[DNT] Cosmetic Spawn State HandsClosed"] = {
325871,
},
["Malédiction d’oblitération"] = {
325872,
325879,
},
["Traction de la chaîne de cellule"] = {
325874,
329129,
},
["Marque d’oblitération"] = {
325876,
},
["Drainer le cadavre"] = {
325880,
},
["Cris angoissés"] = {
325881,
325885,
326038,
326042,
},
["Tirer sur la chaîne"] = {
325882,
},
["Envol de Thanikos"] = {
325884,
},
["Réplique des anciens"] = {
325886,
326062,
326076,
326083,
337446,
343607,
343626,
},
["Strigidium"] = {
325887,
},
["Puissance maldraxxi"] = {
325888,
325889,
},
["Orbes de sombrevision"] = {
325890,
},
["Vice consommé"] = {
325891,
},
["Flag Anima Service [DNT]"] = {
325894,
},
["Anima Pending [DNT]"] = {
325895,
},
["Anima Reward [DNT]"] = {
325896,
},
["Flag Souls Service [DNT]"] = {
325902,
},
["Souls Pending [DNT]"] = {
325903,
},
["Souls Reward [DNT]"] = {
325904,
},
["[DNT] Ping: Calcis Ambush 01"] = {
325905,
},
["[DNT] Ping: Calcis Ambush 02"] = {
325906,
},
["[DNT] Ping: Calcis Ambush 03"] = {
325907,
},
["Cognition partagée"] = {
325908,
325936,
},
["Insensibilisé"] = {
325910,
},
["Mograine est proche"] = {
325911,
},
["Trigger Fighting [DNT]"] = {
325918,
},
["Trigger Healing [DNT]"] = {
325919,
},
["Trigger Buffing [DNT]"] = {
325920,
},
["Anima concentré"] = {
325922,
325923,
326258,
331588,
331589,
331590,
332664,
332665,
332674,
332675,
332676,
342321,
},
["Péchés du passé"] = {
325924,
325925,
326036,
326040,
326259,
332494,
332495,
332496,
339609,
339610,
342308,
},
["Invocation d’un colosse - Véhicule"] = {
325930,
},
["Fatuité débridée"] = {
325932,
331935,
},
["Immobilisé."] = {
325933,
},
["Compte à rebours avant spriggans"] = {
325944,
325951,
},
["Lancer de gelée"] = {
325946,
325947,
1284660,
},
["Téléportation vers l’arène"] = {
325949,
325950,
334133,
334134,
351893,
357627,
},
["Picked Up Orb Cosmetics"] = {
325954,
},
["Récupération de souvenir"] = {
325955,
},
["[DNT] AOE Kill Credit"] = {
325956,
},
["Forcer la sortie du véhicule"] = {
325957,
},
["Éclaireur ombreux"] = {
325958,
},
["Invocation de Thanikos"] = {
325962,
},
["Rituel de Dimitri"] = {
325963,
},
["Saut de l’Antre vers Ve’nari"] = {
325968,
325969,
},
["[DNT] Dummy Missile"] = {
325970,
325991,
327171,
},
["Anima Disabled [DNT]"] = {
325971,
},
["Souls Disabled [DNT]"] = {
325972,
},
["Fighting Disabled [DNT]"] = {
325973,
},
["Healing Disabled [DNT]"] = {
325974,
},
["Venimillons"] = {
325975,
325977,
},
["Buffing Disabled [DNT]"] = {
325976,
},
["Mort rituelle"] = {
325982,
},
["Téléportation vers la salle de l’Arbitre"] = {
325986,
},
["Blocker Aura: Lord Chamberlain Talking Head [DNT]"] = {
325987,
},
["Transport de Gertie junior"] = {
325989,
325996,
},
["Annuler le transport de Gertie junior"] = {
325990,
325997,
},
["Préparer la joute"] = {
325992,
330687,
330689,
},
["Anima reçu"] = {
325995,
},
["Marche du pénitent"] = {
325999,
328117,
328122,
328222,
328264,
328274,
328276,
328277,
},
["Profil bas"] = {
326002,
},
["Rayon de cadavre"] = {
326004,
326006,
326025,
},
["Indignation"] = {
326005,
332724,
332734,
332746,
332749,
},
["Heaume en bois"] = {
326007,
},
["Tissage de soie"] = {
326009,
453888,
453889,
},
["P4 Transition PH [UNUSED]"] = {
326010,
},
["[DNT] Kill Credit: Help Kleia"] = {
326014,
},
["[DNT] Blue Jade Lightning State"] = {
326015,
},
["Flaque de décomposition"] = {
326016,
326308,
337182,
},
["Acide de décomposition"] = {
326017,
326309,
},
["Rempli d’acide"] = {
326018,
},
["9.0 Carry Ballista Ammo"] = {
326019,
},
["Globule d’acide"] = {
326020,
326021,
326022,
},
["Healing Aura [DNT]"] = {
326023,
},
["Flasque de soins"] = {
326024,
},
["Buffing Aura [DNT]"] = {
326026,
},
["Flasque de maîtrise"] = {
326027,
},
["Cosmetic - Ready Spell Directed Channel (Holy)"] = {
326028,
},
["Flammes du supplice"] = {
326031,
357232,
357234,
357236,
},
["Festin implacable"] = {
326032,
326047,
326050,
},
["Summon Herbert + Throg (DNT)"] = {
326033,
326034,
326035,
},
["[DNT] Revendreth Hologram"] = {
326037,
},
["Flageller"] = {
326041,
},
["Summon Bo (DNT)"] = {
326045,
326070,
326072,
},
["Stimulation de résistance"] = {
326046,
},
["[DNT] Convo: Boss RP"] = {
326051,
},
["Distillation d’essence"] = {
326052,
},
["Vague primordiale"] = {
326059,
327161,
327162,
327163,
327164,
335941,
375982,
375984,
375985,
375986,
398809,
428332,
440347,
},
["Téléportation depuis la salle de l’Arbitre"] = {
326060,
},
["Téléportation : maison des Yeux"] = {
326061,
},
["Téléportation : maison des Rituels"] = {
326063,
},
["Pierre de foyer de Sylvarden"] = {
326064,
},
["Téléportation : maison de la Peste"] = {
326065,
},
["Téléportation : retraite Sextuple"] = {
326071,
},
["Orbe de l’infuseuse"] = {
326073,
326075,
335173,
},
["[DNT] Trigger Event"] = {
326074,
474723,
},
["Faveur de l’infuseuse"] = {
326078,
},
["Téléportation vers le conteneur"] = {
326084,
326086,
},
["Attaque cinglante"] = {
326090,
},
["Bannière aux innombrables yeux"] = {
326091,
},
["Toile d’anima"] = {
326094,
326138,
326139,
326538,
339612,
339613,
339614,
},
["[DNT] Fragment Shader"] = {
326095,
},
["Invocation de Croc-de-Mort"] = {
326097,
326111,
334867,
},
["[DNT] Delay Transition Out"] = {
326100,
326101,
},
["Essence de Lysonia"] = {
326102,
},
["[DNT] Create Conversation"] = {
326103,
326130,
326131,
436228,
441030,
441069,
441194,
444637,
447452,
447454,
447455,
448321,
453272,
457488,
467191,
467192,
467193,
471498,
471501,
471502,
471503,
1296482,
},
["Mueh’zala"] = {
326104,
326107,
326108,
326148,
326150,
326211,
327429,
327442,
327443,
327444,
327554,
330612,
331575,
334565,
334578,
334740,
334807,
334813,
},
["Invocation d’Apolon"] = {
326109,
},
["[DNT] Conversation Begin + Despawn Clones"] = {
326110,
},
["Apolon en position"] = {
326112,
},
["Artémède en position"] = {
326113,
},
["Invocation d’Artémède"] = {
326114,
},
["Téléportation : Gargote"] = {
326115,
},
["Cancel Curse [DNT]"] = {
326116,
},
["Dans les clous"] = {
326118,
},
["Baine Cosmetic"] = {
326121,
},
["Souvenirs brisés"] = {
326123,
326124,
},
["Frappe de nécro-feu"] = {
326125,
326126,
},
["Porter de la gelée"] = {
326128,
},
["Randomize Name: Pride [DNT]"] = {
326129,
},
["Entrer dans l’arène"] = {
326132,
1303061,
},
["Souffrance continue"] = {
326134,
339605,
},
["Bunny Aura [DNT]"] = {
326137,
},
["Placement du heaume"] = {
326140,
326141,
336284,
},
["Near Cage [DNT]"] = {
326142,
},
["Cage d’humilité"] = {
326144,
326145,
},
["Souvenir perçant"] = {
326146,
329437,
362154,
},
["Open Object [DNT]"] = {
326147,
},
["Close Object [DNT]"] = {
326149,
},
["Choc frontal"] = {
326156,
326163,
},
["Destruction de la réalité"] = {
326171,
326221,
327147,
334192,
},
["Invocation d’un volion de transport"] = {
326172,
326716,
326717,
},
["[DNT] Zap Construct"] = {
326189,
328752,
},
["Sculpter l’anima"] = {
326206,
},
["[DNT] Mod Speed Flight 150%"] = {
326214,
},
["À terre"] = {
326217,
350006,
350009,
383718,
451306,
471265,
471269,
1253998,
1293353,
},
["Credit - Anima Container Emptied [DNT]"] = {
326218,
},
["Anxiétés insidieuses"] = {
326227,
326261,
326262,
326264,
329436,
329439,
329440,
},
["Sagesse naturelle"] = {
326228,
},
["Invocation du seigneur de guerre Berka"] = {
326232,
},
["Summon Shuja Grimaxe (DNT)"] = {
326233,
},
["Summon Herbert Gloomburstl (DNT)"] = {
326234,
},
["Summon Wrathion (DNT)"] = {
326235,
},
["Son du cor"] = {
326236,
326237,
},
["Maintain Summons: Soulbinds [DNT]"] = {
326238,
},
["Invocation de Tisse-Rêves"] = {
326240,
},
["Invocation de Korayn"] = {
326241,
330505,
330506,
330979,
},
["Jouer du luth"] = {
326244,
},
["Lancer de substance visqueuse"] = {
326245,
},
["Effets tactiques"] = {
326246,
},
["Lancer la quête 4"] = {
326250,
},
["Conversation - Workshop Event A"] = {
326255,
},
["Dominant"] = {
326260,
326267,
345180,
345181,
359710,
360697,
},
["Appréhender les âmes"] = {
326265,
},
["Conversation - Workshop Event B"] = {
326268,
},
["Conversation - Workshop Event C"] = {
326269,
},
["Conversation - Workshop Event D"] = {
326270,
},
["Refroidissement de forge"] = {
326282,
},
["[DNT] Gutter Out"] = {
326283,
},
["[DNT] Bad Event Cooldown"] = {
326284,
},
["Credit - Tithed Anima from Interaction [DNT]"] = {
326286,
},
["Enfoncer la porte"] = {
326288,
326292,
1257218,
1257219,
},
["Frappes sans pareilles"] = {
326293,
},
["Kill Credit: Soul Well"] = {
326296,
},
["Hit Me! [DNT]"] = {
326299,
},
["Send Gossip Event"] = {
326300,
},
["[DNT] Phase Set: Stunned Shade Boss"] = {
326301,
},
["Ride Wyvern (DNT)"] = {
326304,
},
["Auto-téléportation de piège de stase"] = {
326305,
},
["Ride Wyvern Confirm (DNT)"] = {
326306,
},
["Téléportation d’Orgrimmar"] = {
326311,
},
["Cor de guerre du baron"] = {
326314,
326315,
},
["[DNT] Summon Shade"] = {
326317,
326318,
1254390,
1254391,
},
["[DNT] Shackled"] = {
326320,
},
["Rituel d’anima"] = {
326321,
326327,
326331,
},
["[DNT] Convo: Shade Boss Stunned"] = {
326323,
},
["[DNT] Convo: Shade Stunned"] = {
326324,
},
["[DNT] Convo: Shade Boss Aggro"] = {
326325,
},
["[DNT] Despawn Pelagos"] = {
326328,
},
["[DNT] Ping: 10 Started"] = {
326330,
},
["Steward Name Override [DNT]"] = {
326333,
326336,
326337,
326338,
326339,
326340,
326341,
326342,
326343,
326344,
326345,
326346,
326347,
326348,
326349,
326350,
326351,
326352,
326353,
326354,
326355,
326356,
326357,
326358,
326359,
326361,
326363,
326364,
326365,
326366,
},
["[DNT] Shackle Shade"] = {
326334,
},
["[DNT] Clear Cooldown"] = {
326335,
},
["Credit - Double Tithed Anima from Interaction [DNT]"] = {
326378,
},
["Corps d’assemblage : « Neena »"] = {
326379,
},
["Corps d’assemblage : « Le Ballonné »"] = {
326380,
},
["[DNT] Summon Minion"] = {
326382,
338693,
},
["Téléportation derrière Kael’thas"] = {
326383,
326384,
},
["Cosmetic Channeling on Kael'thas"] = {
326385,
},
["[DNT] Dominating"] = {
326388,
},
["Incinérateur fumécaille"] = {
326390,
},
["Chaotic Spark Proc Aura"] = {
326391,
},
["Salve de javelots fidèles"] = {
326392,
326393,
},
["Couverture d’Étincelle chaotique"] = {
326395,
},
["16e anniversaire de WoW"] = {
326396,
},
["Drink Tea (Sitting) [DNT]"] = {
326401,
},
["[DNT] Ping: Calcis Escort End"] = {
326402,
},
["[DNT] Event: Calcis Escort End"] = {
326403,
},
["Corps d’assemblage : « Professeur »"] = {
326406,
},
["Corps d’assemblage : « Cure-Dents »"] = {
326407,
},
["Corps d’assemblage : « Mama Tomalin »"] = {
326408,
},
["Gâteau surprise rafistolé"] = {
326411,
326448,
},
["Preserve summon (DNT)"] = {
326414,
},
["Ailes kyrianes"] = {
326415,
},
["Vents de la sagesse"] = {
326419,
369687,
},
["Braises persistantes"] = {
326430,
461145,
},
["Credit - Tithed Anima from Interaction Donation [DNT]"] = {
326431,
},
["Téléportation vers la salle de transport"] = {
326435,
},
["9.0 - Oribos - Intro - Credit for Quest 8"] = {
326436,
},
["Secousse de vice"] = {
326438,
326440,
326441,
},
["[DNT] Athanos Periodic Heal"] = {
326439,
},
["Ping Stoneborn [DNT]"] = {
326442,
},
["Cancel Followers [DNT]"] = {
326443,
},
["Ouverture prudente"] = {
326445,
},
["Renforcement de lien"] = {
326446,
326462,
326647,
},
["Part animée"] = {
326447,
},
["Prendre une part"] = {
326449,
},
["Bêtes loyales"] = {
326450,
},
["Animation de vice"] = {
326451,
326452,
},
["Vestiges incandescents"] = {
326456,
},
["Lancer la gerbe"] = {
326457,
326458,
},
["Singularité assombrie"] = {
326461,
326465,
326472,
326473,
},
["Pointe fouisseuse"] = {
326464,
326575,
},
["Tourment : Chaleur de la forge des Âmes"] = {
326469,
},
["[DNT] Carry Jello Mold"] = {
326471,
},
["[DNT] DO NOT USE, REUSE ME"] = {
326476,
},
["[DNT] Holding Shard"] = {
326477,
},
["Invocation d’objet récupérable"] = {
326481,
},
["Ramasser un objet récupérable"] = {
326485,
326487,
},
["[DNT] Quest Accept"] = {
326492,
464492,
464622,
1223274,
1223276,
1223279,
1223340,
1223463,
1223465,
1223833,
1224024,
1237704,
1265792,
1265811,
1277419,
},
["[DNT] Quest Complete"] = {
326493,
332579,
461889,
469857,
469858,
469859,
1239296,
1239298,
1239299,
1239301,
1239477,
1246448,
1248018,
1248671,
1248768,
1266009,
1277213,
1277217,
1277542,
1284594,
},
["Orbe étrange"] = {
326494,
326496,
326497,
329252,
},
["Objet récupérable"] = {
326495,
},
["Téléportation d’Oribos"] = {
326498,
326524,
329260,
329263,
329264,
339944,
347650,
347652,
347657,
347661,
},
["Clé utilisée"] = {
326499,
326500,
326501,
329245,
329247,
329253,
},
["Spallières dentelées"] = {
326504,
326939,
},
["[DNT] Generic - Kyrian Nova"] = {
326505,
},
["Steward Spawn VFX [DNT]"] = {
326506,
},
["Recomposition des chairs ingénieuse"] = {
326507,
326866,
},
["Arsenal d’Heirmir : pendentif vorace"] = {
326509,
326946,
},
["Arsenal d’Heirmir : croquenots sanglants"] = {
326511,
327158,
327159,
},
["Éperons runeforgés"] = {
326512,
327852,
},
["Sacoche de forge-os"] = {
326513,
},
["Rêveries forge-nées"] = {
326514,
327140,
327654,
327676,
327677,
328225,
347831,
348272,
348303,
348304,
},
["[DNT] Anima Hands"] = {
326515,
},
["Appeler Cordier"] = {
326517,
326525,
},
["[DNT] Chosen Steward"] = {
326519,
326522,
326535,
},
["Technique distinctive"] = {
326526,
},
["[DNT] Maintain Summon: Pelagos"] = {
326528,
},
["EotJ: Add Points (1500)"] = {
326533,
},
["[DNT] Teleport Up"] = {
326537,
334706,
359064,
366349,
400306,
},
["[DNT] Teleport Down"] = {
326539,
334705,
359063,
},
["Drinking Tea (Sitting Chair) [DNT]"] = {
326541,
},
["[DNT] Bell Missile 01"] = {
326543,
},
["[DNT] Vesiphone Channel"] = {
326545,
},
["[DNT] Bell Missile 02"] = {
326548,
},
["[DNT] Bell Missile 03"] = {
326549,
},
["Vol vers le temple du Courage"] = {
326551,
},
["Timbre apaisant"] = {
326552,
326555,
},
["Invocation du garde-œuf Leh’go"] = {
326554,
},
["Fatalité embrasée"] = {
326563,
326580,
},
["Lancer CTR : attaque de Maldraxxus"] = {
326566,
326567,
},
["[DNT] Ping: Anduin/Sylvanas Scene"] = {
326569,
},
["Armes liées"] = {
326570,
},
["Téléportation sur la plateforme supérieure"] = {
326571,
326587,
},
["Arsenal d’Heirmir : gemme médullaire"] = {
326572,
347690,
},
["testevent (DNT)"] = {
326573,
},
["Libérer l’ombre immortelle"] = {
326576,
326577,
},
["Ambassadeur de Tourment"] = {
326579,
},
["Rafale cramoisie"] = {
326583,
326584,
326586,
341473,
341474,
341475,
},
["[DNT] Fix Beacon"] = {
326585,
},
["Tempête glaciale"] = {
326588,
326589,
389158,
389159,
389287,
389289,
},
["Réparation de la balise"] = {
326594,
},
["[DNT] Beacon Working"] = {
326595,
},
["Œil du Geôlier :|CFFff2020 +1000 |R"] = {
326596,
},
["Test |CFF1eff00Stygie |R"] = {
326601,
},
["Fléchettes de carapace"] = {
326602,
326606,
326610,
},
["Projectile de Frappes rapides"] = {
326603,
326621,
326622,
},
["[DNT] Credit: Mawforged Lock Opened"] = {
326604,
},
["[DNT] Activating Beacon"] = {
326605,
},
["[DNT] Chained Anims"] = {
326608,
},
["Épée de guerre"] = {
326609,
},
["[DNT] Credit: Right Lock Opened"] = {
326611,
326614,
},
["[DNT] Credit: Left Lock Opened"] = {
326615,
326616,
},
["Vol de souvenirs"] = {
326619,
326633,
},
["Frappe ravageuse"] = {
326623,
},
["Riding Choppy Booster Mk 5 (DNT)"] = {
326624,
326625,
},
["[DNT] Summon Anduin"] = {
326627,
326628,
327520,
429611,
},
["Veines de pierre"] = {
326632,
326636,
},
["Summon Cork Fizzlepop (DNT)"] = {
326634,
},
["Summon Cork (DNT)"] = {
326635,
},
["Jet de glaive"] = {
326637,
326638,
327386,
},
["Éviscération véloce"] = {
326641,
326642,
326644,
},
["[DNT] Ping: Shackled Soul"] = {
326649,
},
["Décroissance d’aggro > 60 m"] = {
326652,
326653,
},
["Anima recouvré"] = {
326655,
},
["Berceuse d’Indri"] = {
326656,
326662,
},
["Pieux emportement"] = {
326657,
},
["Barrière effroyable"] = {
326661,
},
["Kyrian renforcé"] = {
326663,
},
["Éclaboussure verte"] = {
326671,
},
["[DNT] Well 1 Cosmetic Fighters"] = {
326673,
},
["Cosmetic Sin Chanel"] = {
326676,
},
["Cri du grand maître"] = {
326682,
},
["Forcer un super événement en jeu"] = {
326685,
},
["Hast sacré"] = {
326686,
},
["Fardeau du péché"] = {
326693,
326699,
326700,
338569,
361607,
361608,
361609,
365318,
365320,
},
["[DNT] Break Will"] = {
326695,
334881,
},
["[DNT] Scary Pose"] = {
326702,
},
["Nerf The Drust [DNT]"] = {
326704,
},
["Renforcement de l’envie"] = {
326706,
326708,
326709,
326714,
326715,
326719,
342472,
},
["Souffrance purificatrice"] = {
326707,
326797,
326798,
327040,
337785,
},
["Porte-orbe"] = {
326711,
},
["Vehicle Aura"] = {
326720,
346154,
350341,
},
["Barrage envieux"] = {
326721,
326722,
326723,
326781,
},
["[DNT] Ping: Tremaculum Portal Found"] = {
326724,
},
["Téléportation ensommeillée"] = {
326728,
},
["Diffusion de pollen"] = {
326729,
},
["Mains de médication"] = {
326734,
},
["Faveur du ritualiste"] = {
326735,
},
["Faveur du public"] = {
326736,
326738,
326740,
},
["Faveur du ligelame"] = {
326737,
},
["Faveur de l’assemblage"] = {
326739,
},
["Lame runique de Kein"] = {
326741,
},
["Sac d’affreuses bestioles"] = {
326750,
326751,
326752,
326753,
326754,
326755,
326762,
},
["Affreuse gelée"] = {
326763,
},
["[DNT] Test Spell TJS"] = {
326765,
},
["Kill Credit: Slimed Player"] = {
326766,
},
["Expéditions JcJ - suivi de mort"] = {
326767,
},
["Door of Shadows Cosmetic Dissolve In (Infinite Wave Creature)"] = {
326768,
},
["Guetteur de pierre"] = {
326771,
1235808,
1235809,
1237660,
1237670,
},
["Esprits de druides en mouvement"] = {
326772,
},
["Annuler Esprits de druides en mouvement"] = {
326773,
},
["Feu de joie"] = {
326774,
327922,
},
["[DNT] Summon Theonara"] = {
326779,
},
["Chaleur rémanente"] = {
326786,
},
["Cosmetic - ChannelCastOmni (Revendreth Anima + Devourer Magic)"] = {
326789,
},
["Recharge de radiance"] = {
326790,
},
["Tire à l’arc sur une cible"] = {
326800,
},
["Rune d’exsanguination"] = {
326801,
326805,
326808,
333114,
},
["[DNT] Well 2 Cosmetic Fighters"] = {
326803,
},
["Écho du vice"] = {
326807,
326810,
},
["[DNT] Negative Ping"] = {
326811,
387750,
},
["Cosmetic Illusion Behavior"] = {
326812,
},
["Armes kyrianes"] = {
326813,
},
["Armes maldraxxi"] = {
326814,
},
["Armes faë"] = {
326815,
},
["Armes venthyrs"] = {
326816,
},
["Sylvetoile faë ouvragée"] = {
326818,
},
["Vénérable défenseur kyrian"] = {
326819,
},
["Os-lame maldraxxi chargée d’histoire"] = {
326820,
},
["Ancienne relique venthyr"] = {
326821,
},
["Présence dominante"] = {
326825,
326826,
448843,
},
["Entraves d’effroi"] = {
326827,
326831,
346537,
346538,
},
["[DNT] Play RTC: Meet the Archon"] = {
326828,
},
["Durcissement de carapace"] = {
326830,
1214238,
},
["Succombe au doute"] = {
326834,
328441,
334039,
},
["Malédiction de suppression"] = {
326836,
},
["Lâcher la clé"] = {
326839,
326841,
326842,
326843,
326844,
326845,
329250,
329251,
},
["Dispersion du vice"] = {
326846,
326847,
},
["Couvée gênante"] = {
326848,
},
["Vice dispersé"] = {
326849,
},
["Prix du sang"] = {
326851,
326857,
326858,
326988,
326994,
327373,
327436,
328527,
328842,
339188,
339196,
},
["Rempart délabré"] = {
326853,
326863,
357897,
357898,
},
["Teleport - Sinfall"] = {
326854,
},
["Rune de protection des sorts"] = {
326855,
326864,
326867,
333115,
356337,
},
["Invocation : transporteur de Tombe-Vice"] = {
326856,
},
["Maintien d’invocation : transporteur de Tombe-Vice"] = {
326859,
},
["Ordre des défunts"] = {
326860,
327001,
327004,
327005,
327006,
328284,
329434,
330905,
335684,
339482,
347826,
},
["Cosmetic Ready2HL Aura"] = {
326862,
},
["TEST - Generic Bunny Spawn Aura (DNT)"] = {
326865,
},
["Nulle part où se cacher : emprunter le véhicule de maître Foreski"] = {
326870,
},
["Perturbation organique soudaine"] = {
326871,
},
["Tentacule visqueux"] = {
326872,
326873,
329667,
329673,
},
["Morsures de mollet"] = {
326874,
326875,
326878,
326879,
326922,
},
["Chevilles lacérées"] = {
326876,
},
["Kirin brille-sabot"] = {
326877,
},
["Kirin brille-sabot de monte"] = {
326880,
},
["Traqueur vulpin de monte"] = {
326882,
},
["Volion de monte"] = {
326883,
},
["Traqueur vulpin"] = {
326884,
},
["Volion"] = {
326885,
},
["Sprint insaisissable"] = {
326886,
},
["Vol sauvage"] = {
326887,
},
["Rayon violet de la Couronne de glace"] = {
326893,
},
["Influence du Geôlier"] = {
326894,
328048,
347790,
},
["Absorption de Venthyr mort"] = {
326895,
},
["[DNT] Ward Activated"] = {
326896,
344379,
},
["[DNT] Ping: By and Down Started"] = {
326897,
},
["Illusion de brume glorieuse"] = {
326898,
},
["Ankyloser"] = {
326900,
},
["Ankylosé"] = {
326901,
},
["[DNT] Kleia is Near"] = {
326902,
},
["Bandelettes d’anima"] = {
326903,
},
["[DNT] Pelagos is Near"] = {
326907,
},
["Cosmetic Devourer Rift"] = {
326908,
},
["Corrompre l’œuf"] = {
326910,
},
["Rune d’hystérie"] = {
326911,
326913,
326918,
333113,
},
["Ciblage restrictif"] = {
326912,
355426,
},
["Absorption de gardes venthyrs"] = {
326916,
},
["[DNT] Conversation: Assist Helene"] = {
326917,
},
["[DNT] Movement Force Cancel"] = {
326919,
},
["Cosmetic - Stealth Ready1H Breakable (Out of Combat)"] = {
326921,
},
["Devourer Absorb VFX Review"] = {
326927,
},
["[DNT] Broken Ground"] = {
326928,
},
["[DNT] Canoe"] = {
326929,
},
["Missile: Summon Manifestation - Darkhaven [DNT]"] = {
326931,
},
["[DNT] Cookfire"] = {
326932,
},
["Détection de l’invisibilité"] = {
326934,
330665,
330718,
},
["[DNT] Big Drum"] = {
326935,
},
["Chains [DNT]"] = {
326936,
},
["Triple coup de lame"] = {
326941,
326947,
326949,
326954,
326978,
326981,
327025,
327038,
327054,
327156,
327212,
},
["[DNT] Helya's Tentacles"] = {
326942,
326943,
},
["[DNT] Baby Tauren"] = {
326944,
},
["Sortilège d’embrasement"] = {
326952,
},
["Start Private TH Conversation"] = {
326955,
326957,
},
["[DNT] Ping Pelagos"] = {
326956,
336058,
367660,
},
["Cosmetic Writing w/ Quill"] = {
326962,
},
["Invocation de gladiateur déchaîné"] = {
326963,
},
["Injured Ally - Kill Credit"] = {
326964,
},
["Longe nécrotique"] = {
326965,
},
["Injured Ally - Credit Aura"] = {
326966,
},
["Déferlante d’âmes"] = {
326970,
326972,
326979,
327008,
327009,
434711,
435802,
439851,
442664,
443404,
455804,
455857,
},
["Fermer la porte"] = {
326976,
350941,
},
["Rune de soif intarissable"] = {
326977,
326984,
},
["Cosmetic - Eat/Drink (Trigger Emote)"] = {
326985,
},
["Knockback Test"] = {
326986,
},
["Holding Chisel + Slime Work (Sitting)"] = {
326989,
},
["Absolution de Keltesh"] = {
326990,
},
["Jonc épineux"] = {
326991,
338388,
338389,
},
["Periodic: Cast Missile  [DNT]"] = {
326992,
},
["Summon Manifestation - Darkhaven[DNT]"] = {
326995,
},
["Invocation de limon miscible"] = {
326996,
},
["Abom Rider - Anim Overrides"] = {
326998,
},
["Appeler Dionée"] = {
327002,
327003,
},
["Cosmetic - Eat Breakable (Orc Steak)"] = {
327010,
},
["Cosmetic Anima Drain (Venthyr Target)"] = {
327011,
},
["Cosmetic Anima Drain (Ghoul Target)"] = {
327015,
},
["Flèche directrice de Tourment"] = {
327017,
},
["Depraved Harvest [DNT]"] = {
327018,
},
["Renforcement lié"] = {
327022,
327139,
338411,
338525,
344991,
},
["Rafale de coups de bec"] = {
327023,
327024,
},
["Marche lente"] = {
327029,
},
["Motivation hâtive"] = {
327030,
},
["Credit - Participated in Atonement Ritual [DNT]"] = {
327031,
},
["Protection liée"] = {
327037,
},
["[DNT] Clear Tracking Quests"] = {
327043,
327045,
327046,
398640,
417004,
422471,
},
["Confluence d’anima récupérée"] = {
327048,
},
["Bercer la larve de ver à soie"] = {
327049,
},
["Plaque éternelle récupérée"] = {
327050,
},
["Résonateur archonique récupéré"] = {
327051,
},
["[DNT] Eridia's Hammer"] = {
327053,
},
["Bercer le gormelin"] = {
327060,
},
["Chargement de gemme médullaire"] = {
327066,
},
["Amélioration de gemme médullaire"] = {
327069,
},
["Concentration liée"] = {
327071,
327148,
327149,
},
["Gemme terne"] = {
327073,
},
["Runecarver Backstory Converstation (DNT)"] = {
327074,
},
["Morceau gélatineux"] = {
327076,
327077,
327305,
327311,
327589,
327590,
327591,
327593,
327594,
327595,
339213,
339214,
339215,
339216,
345681,
345689,
346107,
},
["Rune de l’apocalypse"] = {
327082,
327087,
333116,
},
["Rêve de l’Ombre"] = {
327083,
},
["Après le rêve"] = {
327084,
},
["Réparation d’assemblage"] = {
327090,
329065,
329066,
},
["Soutien abominable"] = {
327091,
331389,
},
["Credit - Questioned Soul of Keltesh [DNT]"] = {
327094,
},
["Bwonsamdi"] = {
327103,
327117,
327742,
327743,
327744,
327745,
327747,
327756,
327862,
329919,
329938,
331583,
334097,
334101,
334552,
334628,
334635,
334744,
},
["Piétinement de ligne faë"] = {
327104,
327195,
327257,
327264,
327276,
329481,
329578,
329604,
331840,
337436,
345727,
347480,
440169,
440196,
},
["Repousser Kaal au loin - 1re partie"] = {
327106,
},
["Repousser Kaal au loin - 2e partie"] = {
327109,
},
["Repousser Kaal au loin - introduction"] = {
327111,
},
["Atténuation par le feu"] = {
327112,
},
["Dans le Rêve"] = {
327113,
},
["Manifestation en bouteille"] = {
327114,
327120,
328087,
},
["Cancel Tempered by Fire Aura"] = {
327115,
},
["[DNT] Force Demon Creator to Summon Enemy"] = {
327118,
},
["[DNT] Summon Enemy"] = {
327119,
},
["[DNT] Fly Wounded"] = {
327121,
},
["[DEBUG] Add Sin Stack"] = {
327124,
},
["[DEBUG] Remove Sin Stack"] = {
327126,
},
["Réparation de la chair"] = {
327127,
327130,
327134,
327884,
},
["Sabrielle l’Ostéoclaste"] = {
327136,
},
["[DNT] Corrupted Bell"] = {
327141,
327142,
327143,
},
["Appelé par la pierre"] = {
327145,
},
["Maw Base Layer"] = {
327150,
},
["[DNT] Talking Heads 01B"] = {
327152,
},
["Croquenots sanglants satisfaits"] = {
327160,
},
["Chasse aux rêves"] = {
327166,
},
["Premier ennemi tué"] = {
327167,
},
["Ping Overburdened Soul [DNT]"] = {
327168,
},
["[DNT] Ping Controller"] = {
327170,
473479,
1216752,
},
["[DNT] Kill Credit: All Burdens"] = {
327174,
},
["[DNT] Kill Credit: Fragment"] = {
327175,
},
["Voler jusqu’au boss 1"] = {
327176,
345725,
},
["Réparation de miroir"] = {
327180,
},
["Voler jusqu’au départ"] = {
327181,
},
["Menace de spore putréfiée"] = {
327182,
327254,
},
["Voler jusqu’au boss 3"] = {
327183,
327184,
},
["Monstrueux"] = {
327187,
},
["Create Fractured Anima Crystal [DNT]"] = {
327190,
},
["Totem"] = {
327191,
},
["Emote Work"] = {
327198,
},
["UI: Miserable [DNT]"] = {
327199,
},
["UI: Uncomfortable [DNT]"] = {
327200,
},
["UI: Happy [DNT]"] = {
327201,
},
["UI: Elated [DNT]"] = {
327202,
},
["Appeler Atticus"] = {
327203,
327204,
},
["[DNT] Scene: Jailer Intro"] = {
327205,
327206,
},
["[DNT] Carry Baine"] = {
327208,
},
["[DNT] Credit: Anduin Defended"] = {
327213,
},
["Ambiance : négligée"] = {
327214,
},
["Ambiance : propre"] = {
327215,
},
["Ambiance : sûre"] = {
327216,
},
["Ambiance : dangereuse"] = {
327217,
},
["Ambiance : simple"] = {
327218,
},
["Ambiance : décadente"] = {
327219,
},
["Ambiance : effervescente"] = {
327220,
},
["Ambiance : relaxante"] = {
327221,
},
["Ambiance : détendue"] = {
327222,
},
["Ambiance : protocolaire"] = {
327223,
},
["Lua Table Test"] = {
327226,
},
["Ordre : Ravage"] = {
327227,
},
["Vomissement de peste"] = {
327233,
327234,
327235,
327236,
327237,
327238,
327239,
327272,
},
["Brise-vertèbres"] = {
327240,
},
["[DNT] Cinematic Scale"] = {
327244,
},
["Charge d’anima"] = {
327246,
327247,
327248,
327249,
327251,
327252,
327253,
339806,
350636,
350913,
},
["Voler jusqu’au boss 4"] = {
327250,
327265,
327266,
327268,
327269,
327281,
327283,
},
["Marque de pénitence"] = {
327255,
338950,
},
["Évacuation d’anima"] = {
327256,
},
["Lancer de gormelin"] = {
327259,
339634,
346010,
},
["Impact sur gormelin"] = {
327260,
339635,
},
["Ride Gryphon Confirm (DNT)"] = {
327261,
},
["Déflagration d’anima chargé"] = {
327262,
},
["Piège d’anima"] = {
327271,
327287,
327295,
327322,
327621,
327622,
},
["Redirection élémentaire"] = {
327273,
327277,
327282,
},
["Rayon de sectateur vert"] = {
327279,
},
["Coup de froid"] = {
327284,
327327,
327330,
382110,
382113,
382114,
413275,
413292,
436573,
436574,
436575,
436577,
451989,
1316445,
1316446,
1316447,
},
["Saut à droite"] = {
327285,
327286,
327288,
327290,
327292,
327293,
},
["1500 stygies"] = {
327289,
},
["[DNT] Toss Gormling"] = {
327291,
336070,
},
["Discover: VIP 16 [DNT]"] = {
327297,
},
["Select: VIP 16 [DNT]"] = {
327298,
},
["Carton d’invitation : Tête-de-Caillasse"] = {
327299,
},
["Unselect: VIP 16 [DNT]"] = {
327300,
},
["Select: VIP 17 [DNT]"] = {
327301,
},
["Discover: VIP 17 [DNT]"] = {
327302,
},
["Carton d’invitation : VIP 17"] = {
327303,
},
["Unselect: VIP 17 [DNT]"] = {
327304,
},
["Select: VIP 18 [DNT]"] = {
327306,
},
["Discover: VIP 18 [DNT]"] = {
327307,
},
["Carton d’invitation : VIP 18"] = {
327308,
},
["Unselect: VIP 18 [DNT]"] = {
327309,
},
["Select: VIP 19 [DNT]"] = {
327310,
},
["Discover: VIP 19 [DNT]"] = {
327312,
},
["Carton d’invitation : VIP 19"] = {
327313,
},
["Unselect: VIP 19 [DNT]"] = {
327314,
},
["Select: VIP 20 [DNT]"] = {
327316,
},
["Discover: VIP 20 [DNT]"] = {
327317,
},
["Carton d’invitation : VIP 20"] = {
327318,
},
["Unselect: VIP 20 [DNT]"] = {
327319,
},
["[DNT] Forsworn Avoidance"] = {
327323,
327324,
},
["Déluge de givre"] = {
327325,
327326,
327338,
},
["[DNT] Picking Up"] = {
327328,
},
["Baigné d’anima"] = {
327329,
},
["Arme imprégnée"] = {
327331,
327653,
},
["[DNT] Can Pick Up Gormling"] = {
327335,
},
["Invocation : restitution de gormelin"] = {
327337,
339636,
346011,
},
["Négligée"] = {
327339,
327446,
},
["Propre"] = {
327340,
327447,
336512,
},
["Sûre"] = {
327341,
327448,
336268,
},
["Dangereuse"] = {
327342,
327449,
},
["Simple"] = {
327343,
327450,
333163,
},
["Décadente"] = {
327344,
327451,
},
["Effervescente"] = {
327346,
327452,
},
["Relaxante"] = {
327347,
327453,
336502,
},
["Détendue"] = {
327348,
},
["Protocolaire"] = {
327349,
327455,
335870,
},
["Déformation temporelle"] = {
327351,
327355,
386539,
386540,
390627,
},
["Loir Ecila"] = {
327352,
},
["Emprise primitive"] = {
327353,
327359,
327418,
327555,
335033,
344378,
344380,
344397,
344399,
344416,
},
["Invocation de chasse-cadavres"] = {
327360,
333524,
},
["[DNT] Splints"] = {
327362,
},
["Torche d’humilité"] = {
327363,
},
["Ordre disciplinaire"] = {
327365,
327371,
},
["Disciplinary Command - Frost Aura (DNT)"] = {
327366,
},
["Amanite comestible"] = {
327367,
},
["Disciplinary Command - Fire Aura (DNT)"] = {
327368,
},
["Disciplinary Command - Arcane Aura (DNT)"] = {
327369,
},
["Trinary Efflux"] = {
327372,
},
["Star Shower"] = {
327374,
},
["Chase the Sun"] = {
327376,
},
["Dark Star"] = {
327377,
},
["Steel Leaves"] = {
327378,
},
["Ethereal Shape"] = {
327379,
},
["Personal Growth"] = {
327380,
},
["Master of Shapes"] = {
327381,
},
["Continuing Stampede"] = {
327382,
},
["Controlled Affinity"] = {
327383,
},
["High Winds"] = {
327384,
},
["Vents de peste"] = {
327391,
327392,
327394,
327395,
327398,
327431,
327543,
329964,
329966,
},
["Agonie partagée"] = {
327399,
327400,
327401,
327402,
328763,
1259825,
1272038,
1273338,
},
["Fauche-griffe colossal"] = {
327405,
},
["Infusion de mojo"] = {
327406,
335032,
},
["Araignée de guerre vicieuse"] = {
327407,
327408,
},
["Sphere of Displacement Cosmetics"] = {
327410,
},
["Marcheur dimensionnel"] = {
327412,
},
["Poing rebelle"] = {
327413,
},
["Balayer le doute"] = {
327417,
},
["Vous étiez prévenus…"] = {
327421,
},
["Grâce lugubre"] = {
327425,
},
["Empire brisé"] = {
327426,
327427,
},
["Aller en Sylvarden"] = {
327428,
},
["Empreinte de l’Antre"] = {
327430,
327433,
},
["Ping Tirnenn Greeter"] = {
327434,
},
["Chute de feuilles"] = {
327435,
328768,
},
["[DNT] Ping Paragon"] = {
327445,
},
["Détendu"] = {
327454,
},
["[DNT] Instructor Ping"] = {
327460,
},
["Anima turbulent"] = {
327462,
327464,
},
["État de Peste"] = {
327466,
},
["Giclée d’anima"] = {
327476,
},
["Cosmetic Sleep State"] = {
327477,
},
["Lance noire"] = {
327481,
},
["Plague Cosmetic"] = {
327484,
},
["Récupération de runes"] = {
327486,
},
["Canalisation de peste"] = {
327487,
},
["Sumon Area Trigger"] = {
327488,
},
["Potentiel étendu"] = {
327489,
327495,
},
["Slimed Cosmetic"] = {
327490,
327494,
328964,
},
["Fragments glaciaires"] = {
327492,
327498,
},
["Fente d’évitement"] = {
327497,
327503,
327610,
},
["\"Welcome to Ardenweald\" Conversation"] = {
327500,
},
["[DNT] Uther Callout"] = {
327502,
},
["À la faveur de la nuit"] = {
327507,
327530,
327533,
},
["Fers à plumes"] = {
327513,
},
["Pister"] = {
327514,
},
["Dard des tourbières"] = {
327515,
},
["[DNT] Cauldron Escort"] = {
327522,
328597,
},
["Portail pour le Bastion"] = {
327523,
462556,
},
["Immunité aux dégâts"] = {
327526,
},
["Bulle de cage de négociant"] = {
327529,
},
["Invocation de phalène"] = {
327534,
},
["9.0 Ardenweald - Garden - Deity - Generic - Thank you"] = {
327535,
},
["Glorieuse prière"] = {
327536,
327562,
327563,
},
["Attisement éthérique"] = {
327541,
},
["Dangereusement méfiant"] = {
327542,
},
["Slime Tentacle Cosmetic"] = {
327544,
327545,
327546,
327547,
},
["Appeler Marz"] = {
327556,
327557,
},
["Baie-de-Lune en mouvement"] = {
327558,
},
["Annuler Baie-de-Lune en mouvement"] = {
327559,
},
["Baie-de-Lune suivie"] = {
327560,
},
["Play Movie - Teleport"] = {
327570,
},
["Rayon de main gauche"] = {
327572,
},
["Rayon de cage de négociant"] = {
327573,
},
["Ping Guards"] = {
327575,
327576,
},
["[DNT] Play RTC: Soulbind with Kleia"] = {
327578,
},
["Rayon de main droite"] = {
327579,
},
["Appeler Bonne-Bouille"] = {
327580,
331279,
351967,
},
["[DNT] Ping: DK Last Stand"] = {
327582,
},
["[DNT] Event: DK Last Stand"] = {
327583,
},
["Invocation : Souffrance"] = {
327588,
},
["Suppression de lys nocturne"] = {
327592,
},
["Expérimentation"] = {
327596,
},
["Impeding Brood Spell Visuals"] = {
327602,
},
["Valse de sang"] = {
327615,
327616,
327619,
327721,
327722,
327723,
327724,
327725,
327726,
327727,
327728,
342848,
342852,
342853,
346800,
346824,
346833,
346836,
},
["Siffler"] = {
327618,
},
["Kill Credit: Start Scenario [DNT]"] = {
327620,
},
["Écraseur d’âme"] = {
327646,
},
["Lutte interne"] = {
327647,
327648,
},
["Âme écrasée"] = {
327649,
},
["Jeter le tonneau de peste"] = {
327650,
327739,
},
["Bienvenue en Sylvarden"] = {
327652,
},
["Gardiens faë"] = {
327661,
337439,
},
["Cancel Hjalmar (DNT)"] = {
327663,
},
["[DNT] Event: Shacklers Spawn"] = {
327673,
},
["Fée protectrice"] = {
327694,
},
["Invocation de spriggan"] = {
327696,
328425,
},
["[DNT] Conversation"] = {
327698,
327717,
327718,
327719,
328001,
348149,
348150,
348151,
348152,
348153,
348154,
348155,
348156,
358350,
358351,
365114,
365115,
365116,
365118,
365164,
365197,
365415,
368933,
368934,
368988,
406224,
406228,
406679,
406748,
406749,
406750,
407328,
407861,
407863,
416280,
417849,
421610,
421611,
421735,
422537,
429366,
429368,
434390,
455964,
455998,
456008,
456013,
456018,
456483,
456582,
456583,
456734,
457885,
459288,
462396,
462397,
463546,
472608,
472609,
472610,
472611,
472942,
473835,
473879,
473888,
473894,
473905,
1216510,
1226878,
1226985,
1227188,
1227774,
1231789,
1238157,
1239381,
1239463,
1239473,
1239474,
1240096,
1241605,
1241681,
1241726,
1241802,
1241803,
1242809,
1243280,
1243283,
1243284,
1247634,
1247646,
1247694,
1248476,
1250883,
1259917,
1260234,
1260246,
1261582,
1261701,
1261848,
1262091,
1262296,
1262347,
1263024,
1264519,
1270912,
1276208,
1280885,
1282092,
1286095,
1286152,
1286195,
1286220,
1286227,
1286374,
1286392,
1286409,
1286546,
1286587,
1286660,
1287007,
1287037,
1292409,
1292410,
1292411,
},
["Fée courroucée"] = {
327703,
342132,
},
["Fée bienveillante"] = {
327710,
},
["À travers le miroir"] = {
327712,
338738,
},
["Surimposition"] = {
327713,
},
["[DNT] Conversation Cover"] = {
327716,
400778,
400795,
},
["Trajet en calèche de Sombrehavre - nettoyage"] = {
327720,
},
["[DNT] Cosmetic Channel"] = {
327729,
327730,
327734,
343505,
1226593,
1226615,
1259405,
1259406,
1259448,
1259449,
1259478,
1259479,
1264056,
1264057,
},
["Icône"] = {
327735,
327736,
327737,
327738,
},
["[DNT] Giggling"] = {
327746,
},
["[DNT] Summon Shackler 01"] = {
327748,
},
["[DNT] Summon Shackler 02"] = {
327749,
},
["[DNT] Summon Shackler 03"] = {
327750,
},
["[DNT] Summon Shackler 04"] = {
327751,
},
["[DNT] Summon Shacklers"] = {
327752,
},
["Piège broyeur d’âmes"] = {
327753,
327754,
327755,
336575,
336579,
},
["Armes de brisespoir"] = {
327758,
327759,
},
["Puits de négation"] = {
327761,
327762,
327765,
348040,
356922,
361254,
},
["Décret : faveur de la baronne Vashj"] = {
327766,
},
["Décret : estime de la baronne Vashj"] = {
327767,
},
["Chant de la fin"] = {
327768,
},
["Décret : bienveillance de la baronne Vashj"] = {
327769,
},
["Cloches dissonantes"] = {
327775,
327794,
327801,
327802,
327805,
},
["Kill Credit: First Cave"] = {
327776,
},
["Kill Credit: Followed the Fairy"] = {
327777,
},
["Sphère de lien"] = {
327778,
},
["Chasseur nocturne"] = {
327779,
327796,
327804,
327810,
327815,
327849,
332213,
334873,
361742,
361743,
361744,
361745,
361746,
361783,
361785,
366161,
366162,
366163,
366164,
366174,
378766,
},
["Hymne de destruction"] = {
327780,
},
["UI: Very Happy [DNT]"] = {
327781,
},
["Détermination inébranlable"] = {
327782,
327783,
327785,
329570,
},
["[DNT] Carry Maldraxxus Crate"] = {
327784,
},
["[DNT] Ping: Soul Anchor"] = {
327791,
328610,
},
["Conversation Start"] = {
327792,
327833,
327834,
327835,
327836,
},
["Complainte chaotique"] = {
327793,
},
["Animations d’urne"] = {
327798,
},
["Urne investie"] = {
327803,
},
["Invocation de Cork"] = {
327807,
327964,
},
["Lien énigmatique"] = {
327809,
327816,
327817,
367321,
},
["Night Hunter"] = {
327813,
},
["Update Score [DNT]"] = {
327819,
},
["Kill Credit: Search For Clues"] = {
327822,
},
["Pousse de tréant"] = {
327824,
},
["Piment de la mort en décomposition"] = {
327825,
327829,
},
["Rameau régénérateur"] = {
327831,
343656,
343657,
},
["Toucher de la Nuit"] = {
327842,
361784,
},
["Faveur de la baronne Vashj"] = {
327847,
},
["Abandonner la camelote"] = {
327848,
469258,
},
["Estime de la baronne Vashj"] = {
327850,
},
["Bienveillance de la baronne Vashj"] = {
327856,
},
["Sacoche de saronite"] = {
327857,
330001,
},
["Création de cercle rituel"] = {
327859,
},
["[DNT] Activating"] = {
327866,
327871,
327896,
},
["Fouiller les décombres"] = {
327867,
},
["Cork Popbulle"] = {
327873,
343534,
},
["Chancrebec"] = {
327878,
327882,
328029,
369254,
},
["[DNT] Kill Workshop Trash"] = {
327883,
},
["Éruption de tourment"] = {
327885,
1236962,
1236964,
1236965,
1236973,
},
["Crystal of Phantasms Cosmetics"] = {
327886,
},
["Cristal des fantasmes"] = {
327887,
328133,
328171,
},
["INUTILISÉ"] = {
327888,
330020,
330061,
330074,
332167,
333908,
},
["Ferveur de Bwonsamdi"] = {
327893,
331547,
},
["Frappe de saronite"] = {
327897,
},
["Inscription terminée"] = {
327898,
},
["Esprits fugaces"] = {
327899,
340756,
340758,
},
["Pose dramatique"] = {
327900,
},
["Invocation d’un esprit fugace"] = {
327901,
},
["Fixate Cosmetics and Whisper"] = {
327903,
},
["Upgrade Catalyst To Epic (temp name)"] = {
327904,
},
["Vandaliser"] = {
327907,
327909,
352300,
352301,
400218,
414764,
414766,
},
["VIPs: First Greeting [DNT]"] = {
327908,
},
["Graine de Sylvarden"] = {
327910,
342202,
347694,
347758,
347759,
},
["[DNT] Boss Emote at Self"] = {
327917,
327919,
327931,
413949,
413950,
433730,
434632,
450897,
454994,
454995,
473908,
473914,
1237027,
1271781,
1280278,
1280592,
1308899,
1308900,
1308901,
1308920,
1308921,
1312015,
},
["Anneau ombrepeur"] = {
327920,
332039,
332074,
338978,
},
["Collier ombrepeur"] = {
327921,
332040,
332075,
338977,
},
["Entraver Méphilès"] = {
327923,
},
["Graine du Bastion"] = {
327924,
},
["Trigger the Trap"] = {
327927,
327929,
346740,
},
["[DNT] Hold Chains"] = {
327933,
},
["Goule des cendres"] = {
327936,
},
["Drainer le colosse"] = {
327950,
327951,
},
["Fiole d’anima condensé"] = {
327955,
327956,
327957,
327958,
327961,
},
["Bell Tribute Tracking Aura 01"] = {
327966,
},
["Bénédiction de grâce purifiée"] = {
327974,
},
["Bénédiction de puissance purifiée"] = {
327975,
},
["Bénédiction de robustesse purifiée"] = {
327976,
},
["Steward Cooldown Reset [DNT]"] = {
327978,
},
["[DNT] Ping Clones"] = {
327986,
355399,
359441,
362004,
369242,
369245,
383702,
385433,
386337,
392852,
472669,
},
["[DNT] Cancel Conversation 01"] = {
327987,
},
["[DNT] Cancel Conversation 02"] = {
327988,
},
["[DNT] Cancel Conversation 03"] = {
327989,
},
["Écorce améliorée"] = {
327993,
},
["Transport résonnant"] = {
327994,
},
["Souvenirs incohérents"] = {
327996,
},
["[DNT] Override Volatile Faction"] = {
327997,
},
["Vitesse modifiée : -20%"] = {
327998,
},
["Vitesse modifiée : 50%"] = {
327999,
},
["Transport de détritus"] = {
328006,
},
["Missile: Summon Trash Pile [DNT]"] = {
328007,
},
["Summon Trash Pile [DNT]"] = {
328008,
},
["Dump Trash [DNT]"] = {
328009,
},
["Smelly Trash Visuals [DNT]"] = {
328011,
},
["Lien fongique"] = {
328012,
329917,
340635,
340636,
340637,
340639,
},
["Champignon stagnant"] = {
328013,
329918,
},
["Éclosion du marais"] = {
328017,
},
["Charge de pou de sang"] = {
328018,
},
["Forage pestiféré"] = {
328019,
329001,
329240,
},
["Base de ronge-peste"] = {
328020,
},
["Éclat lunaire amélioré"] = {
328023,
},
["Croissance sauvage améliorée"] = {
328025,
},
["Porter un tonneau de gelée bleue et le verser"] = {
328026,
},
["Porter un tonneau de gelée bleue en étant agenouillé"] = {
328027,
},
["Victime de la peste dévorée"] = {
328028,
},
["Questioned Bela [DNT]"] = {
328030,
},
["Lancer d’anima"] = {
328034,
},
["Bombardement de saronite"] = {
328038,
328039,
328040,
328043,
},
["\"Aid for the Forest\" Conversation"] = {
328045,
},
["Écrasement d’âme"] = {
328046,
},
["Cocons dans un chariot"] = {
328049,
},
["[DNT] Teleport to Safe Loc"] = {
328052,
337273,
337279,
465544,
465691,
465797,
},
["Zone incendiaire"] = {
328054,
328055,
328056,
},
["Canalisation d’arme"] = {
328058,
328415,
},
["9.0 Ardenweald - Garden - DEBUG - Gardentaur - 1h bag"] = {
328059,
},
["Fureur plumassière"] = {
328062,
},
["9.0 Ardenweald - Garden - DEBUG - Gardentaur - 4h bag"] = {
328063,
},
["9.0 Ardenweald - Garden - DEBUG - Gardentaur - 8h bag"] = {
328064,
},
["9.0 Ardenweald - Garden - DEBUG - Gardentaur - weekly bag"] = {
328065,
},
["Kill Credit: Wagonmaster"] = {
328068,
},
["Arrachage d’armure"] = {
328069,
},
["Morsure bestiale"] = {
328072,
328084,
},
["Annulation de maintien du véhicule"] = {
328073,
},
["Oribos Intro - Teleport to Arbiter's Room"] = {
328075,
},
["Oribos Intro - Teleport From Arbiter's Room"] = {
328076,
},
["Chute des (in)dignes"] = {
328079,
328086,
328089,
328090,
328091,
328103,
329864,
329866,
346432,
346436,
},
["Tir oblitérant"] = {
328080,
},
["Explosion de mort de l’âme"] = {
328092,
328822,
},
["Trait pestilentiel"] = {
328094,
},
["Chute des indignes"] = {
328096,
328098,
334015,
},
["Choufa"] = {
328097,
332649,
334756,
},
["Marteau de forge oublié"] = {
328099,
328126,
328128,
328130,
328131,
345608,
},
["Lame runique terminée"] = {
328115,
},
["Annulation de l’incantation du siège 8"] = {
328121,
},
["Bénédiction de l’été"] = {
328123,
328620,
337438,
388007,
388009,
448227,
},
["Pierre immortelle"] = {
328124,
},
["Transformation volatile"] = {
328125,
},
["Offrande aux flammes"] = {
328127,
328606,
329554,
329621,
329622,
329625,
329626,
329627,
329633,
330846,
330874,
330910,
333483,
335934,
336862,
342357,
350570,
350631,
350644,
391429,
391430,
},
["Renvoyer le cristal des fantasmes"] = {
328134,
},
["Influence impressionnante"] = {
328136,
},
["Raid Rot Object Cosmetics"] = {
328157,
},
["Annulation de l’incantation du siège 1"] = {
328162,
330655,
438460,
438461,
438462,
438463,
438464,
438465,
438466,
438467,
438468,
438469,
438470,
1303444,
},
["[DNT] Reset Ping Aura"] = {
328164,
387568,
},
["Maintenir la distance"] = {
328165,
328168,
328182,
},
["Flag Flight Points"] = {
328167,
328194,
328200,
328202,
328207,
328223,
328226,
328227,
328238,
328246,
328247,
328249,
328255,
328267,
328356,
328358,
328359,
328361,
328364,
328366,
328371,
328373,
328375,
328376,
328379,
328381,
328384,
328385,
328386,
328387,
328388,
328419,
328420,
328426,
328428,
328449,
328455,
328459,
328460,
328469,
328478,
344387,
344390,
},
["[DNT] Player Tier Choice: Boss 1"] = {
328169,
},
["[DNT] Scene: Maw Exit"] = {
328172,
328173,
},
["Tempête fongique"] = {
328176,
328177,
330422,
330423,
340480,
340481,
340492,
340633,
340634,
461446,
461447,
},
["Froidure glaciale"] = {
328179,
328181,
},
["Infection enveloppante"] = {
328180,
},
["État du contour"] = {
328183,
328184,
328185,
328186,
328187,
328188,
328189,
},
["Sergent Krashj"] = {
328191,
},
["Corne creuse de chiropteffroi"] = {
328192,
},
["Annulation de Choufa"] = {
328199,
},
["Marteau du vainqueur"] = {
328204,
335939,
375884,
},
["[DNT] Ping Xandria to Fly Up in Separation Chamber"] = {
328208,
},
["[DNT] Begin Sin'dane Convo"] = {
328209,
},
["Échardes de glace"] = {
328211,
328212,
},
["9.0 Ardenweald - Garden - Tutorial - Harvest Pod Kill Credit"] = {
328213,
},
["Clairon d’ébène"] = {
328215,
328216,
328218,
328221,
328224,
},
["Kill Credit: Master Sha'lor"] = {
328228,
},
["Chisel Stone [DNT]"] = {
328229,
},
["Esprits sauvages"] = {
328231,
328757,
328837,
337434,
},
["Standing Portal Visual A"] = {
328232,
},
["9.0 Oribos intro - Activate Bastion Gate - Credit"] = {
328234,
},
["Grounded Portal Visual A"] = {
328235,
},
["Trigger Portal Cosmetics A"] = {
328237,
},
["Outils de purotin"] = {
328241,
},
["[PH] Potency Conduit - Class - Spec - Potency Trait 1"] = {
328242,
},
["Rubis explosif"] = {
328254,
335540,
},
["Renoncement au passé"] = {
328257,
328868,
328900,
},
["Proactivité"] = {
328258,
328925,
328926,
},
["[DNT] Set World State: Tier 1"] = {
328259,
},
["Mantra de concentration"] = {
328261,
328738,
},
["Habits purifiés"] = {
328263,
},
["Lien d’amitié"] = {
328265,
458791,
},
["Méditation de combat"] = {
328266,
328908,
328913,
328917,
345861,
},
["[DNT] Set World State: Tier 2"] = {
328268,
},
["[DNT] Set World State: Tier 3"] = {
328269,
},
["[DNT] Set World State: Tier 4"] = {
328270,
},
["Marque sauvage"] = {
328275,
},
["Bénédiction des saisons"] = {
328278,
329720,
329722,
388014,
388015,
388017,
395355,
440338,
},
["Bénédiction de l’hiver"] = {
328281,
328506,
388011,
388012,
417489,
432602,
},
["Bénédiction du printemps"] = {
328282,
388013,
},
["Esquive agile"] = {
328286,
},
["Bénédiction d’arme"] = {
328288,
328292,
328293,
},
["Arme bénie"] = {
328289,
328290,
},
["Abomination kyriane"] = {
328294,
},
["Guérison supérieure"] = {
328295,
},
["[DNT] Maldracite Tracking Aura"] = {
328297,
},
["[DNT] Remove a Stack of Maldracite Tracking Aura"] = {
328298,
},
["[DNT] Maldracite Ping"] = {
328299,
},
["Restauration sacrée"] = {
328301,
},
["Cinglage"] = {
328302,
},
["Septicémie"] = {
328305,
328306,
337440,
347037,
385408,
394026,
440332,
1269128,
},
["Invocation du tunnel spatiotemporel A"] = {
328308,
},
["Wormhole A Area Trigger"] = {
328309,
},
["Wormhole B Area Trigger"] = {
328310,
},
["[DNT] Summon Gormling"] = {
328311,
},
["Invocation de tunnel spatiotemporel B"] = {
328312,
},
["Téléportation de tunnel spatiotemporel A à B"] = {
328313,
},
["Téléportation du tunnel spatiotemporel B à A"] = {
328315,
},
["Frappe furieuse"] = {
328318,
456278,
1251952,
},
["Noyau de goliath surchargé"] = {
328321,
},
["Trait infâme"] = {
328322,
},
["Clarification"] = {
328324,
362730,
362732,
},
["Javelot sanglant"] = {
328325,
328351,
328392,
328393,
328396,
},
["Araignée grimpante"] = {
328326,
},
["Anima revigorant"] = {
328328,
},
["Récurage du mur (avec brosse et bulles)"] = {
328329,
},
["Sombres secrets"] = {
328332,
328336,
},
["Téléportation de l’ombre vers l’arène"] = {
328333,
},
["Entrée incendiaire"] = {
328337,
345775,
},
["Appeler une croc-venin"] = {
328338,
328651,
},
["Croc-venin"] = {
328339,
402124,
},
["Crocs-venin"] = {
328342,
328343,
},
["Cercle rituel"] = {
328346,
344211,
346453,
401445,
428052,
1259801,
},
["Refrain du sadique"] = {
328348,
},
["Invocation de Konkass"] = {
328349,
},
["Maintien de gardien : Konkass"] = {
328350,
},
["[DNT] Ping Krusher"] = {
328352,
},
["Update PZone Auras - Demon Creator - Long Range"] = {
328354,
},
["Invocation terminée"] = {
328355,
},
["Signal du départ"] = {
328357,
348445,
1218046,
},
["[DNT] Sylvanas Poof"] = {
328360,
},
["Invocation d’horreur"] = {
328368,
},
["[DNT] Flag Quest: Jaina's Staff"] = {
328372,
},
["Perce-venin"] = {
328380,
328394,
328395,
334900,
},
["Carapace figée"] = {
328383,
},
["Intensification de l’invocation"] = {
328389,
},
["Anima déchargé"] = {
328398,
328399,
328404,
328406,
},
["Camouflins"] = {
328400,
328401,
328402,
},
["Camouflin"] = {
328403,
},
["Maw Corpses (DNT)"] = {
328405,
},
["Summon Shandris Feathermoon (DNT)"] = {
328407,
328408,
},
["Entoilage enveloppant"] = {
328409,
328475,
},
["Fardeau du chagrin"] = {
328413,
},
["Wormhole Teleport A to B Cover"] = {
328422,
},
["Wormhole Teleport B to A Cover"] = {
328423,
},
["Anima touché par le vice"] = {
328424,
328494,
},
["Forge une lame runique"] = {
328427,
},
["Explosion de Baie-de-Lune"] = {
328430,
},
["Invocation : tisse-peur"] = {
328433,
},
["Aura d’intimidation"] = {
328435,
},
["Étourdi / Mort (permanent)"] = {
328436,
},
["Déchirure dimensionnelle"] = {
328437,
328448,
328468,
328545,
342310,
362612,
362613,
362614,
362615,
362721,
364396,
364670,
1226909,
1227005,
1227020,
},
["[DNT] Teleport: Forlorn Respite"] = {
328439,
328440,
335263,
},
["Noyé / Pendu (permanent)"] = {
328443,
},
["[DNT] Ping: Mouths of Madness Started"] = {
328444,
},
["Montée en crescendo"] = {
328450,
328451,
},
["Diminuendo"] = {
328452,
328458,
334811,
336420,
351733,
},
["Oppression"] = {
328453,
328454,
362617,
1242182,
1252846,
1252848,
1252860,
1252861,
1260216,
1260217,
1273084,
1273085,
1273086,
1281780,
1281783,
},
["Soulèvement de chaînes"] = {
328456,
},
["Noyé / Empalé (permanent)"] = {
328457,
334963,
334965,
343650,
343651,
},
["Empalé / Étourdi (permanent)"] = {
328464,
},
["Plongeon empyréen"] = {
328474,
328488,
},
["[DNT] Teleport LFG Dungeon: Path of Ascension"] = {
328476,
333914,
336473,
342278,
},
["Rivé sur la cible"] = {
328477,
328479,
},
["Danse macabre"] = {
328480,
328485,
328495,
328497,
328500,
330959,
331006,
344181,
347215,
347217,
382528,
393969,
1217068,
1221039,
1221040,
1318836,
1318837,
1318838,
1318840,
1318841,
1318844,
1318960,
1320875,
1320876,
1320877,
1327885,
1327886,
1327887,
1327896,
1327914,
1327928,
1327977,
1328561,
1328562,
1328563,
1328564,
1328566,
1328571,
1328941,
1328942,
1328943,
},
["[DNT] Ping: Tentacles Kill DKs"] = {
328481,
},
["[DNT] Ping: DK Death"] = {
328482,
},
["Kill Credit: Droman Krelnor"] = {
328484,
},
["Vapeurs vivifiantes"] = {
328490,
},
["Pommandre féerique"] = {
328491,
328499,
},
["Mot sacré supérieur : Sanctuaire"] = {
328492,
328493,
},
["[DNT] Ping: Baine Recovers"] = {
328502,
},
["Souvenirs volés"] = {
328504,
},
["Festin d’anima"] = {
328505,
339886,
},
["Bénédiction du sombre orateur"] = {
328507,
},
["Peinture de guerre vorkaï"] = {
328508,
},
["Toile soporifique"] = {
328511,
328513,
},
["Chuchoteur gorm"] = {
328515,
},
["Invocation d’exogarde"] = {
328516,
},
["[DNT] Revendreth Anima Cloud"] = {
328517,
},
["Grâce de l’archonte"] = {
328521,
331963,
331965,
332422,
332463,
332645,
347460,
},
["Discussion illuminée"] = {
328522,
},
["Offrir une stèle du vice"] = {
328524,
},
["Ascension divine"] = {
328530,
329541,
329543,
387560,
},
["Vents tranchants"] = {
328541,
389874,
391731,
397037,
433082,
433084,
433088,
433089,
433102,
433104,
433105,
433184,
433185,
433186,
435232,
435233,
435234,
435235,
435237,
435241,
435243,
435244,
435245,
435246,
435247,
435248,
435249,
435250,
435251,
435252,
435253,
435254,
1217407,
1217408,
1217409,
1217410,
1217411,
1217412,
1217413,
1248946,
},
["Balle de l’effroi"] = {
328543,
328558,
341864,
},
["Ciblage impossible"] = {
328544,
},
["Collision de statue"] = {
328551,
1237645,
},
["Invocation de la croisée Renn"] = {
328552,
328554,
},
["Troupes de Mueh’zala"] = {
328560,
328594,
333057,
},
["Ambush Phase"] = {
328561,
435506,
},
["Téléportation : donjon du Maître"] = {
328562,
},
["Téléportation : extérieur de Tombe-Vice"] = {
328563,
},
["Ping Crusader Renn"] = {
328564,
328568,
},
["[DNT] Ping: Hidden Knives Complete"] = {
328565,
},
["Summon Quest Boss (DNT)"] = {
328569,
328570,
},
["Maw Explosion (DNT)"] = {
328571,
},
["Geyser incendiaire"] = {
328573,
328574,
329509,
329515,
329518,
345215,
394775,
394785,
},
["Shandris Ping (DNT)"] = {
328577,
},
["Vestiges fumants"] = {
328578,
328579,
328600,
328658,
},
["Nettoyage des déclencheurs et améliorations de zone"] = {
328581,
},
["Gloire kyriane"] = {
328582,
328587,
328588,
},
["Canalisation de brounie"] = {
328589,
},
["Entrechat"] = {
328591,
333835,
343932,
344415,
},
["Boogie"] = {
328592,
333836,
343933,
},
["Déhanchement"] = {
328595,
333837,
343931,
},
["Dandinement"] = {
328596,
333838,
343934,
},
["Ponction du marais des Affres"] = {
328603,
},
["Apprendre Invocation de régisseur"] = {
328604,
},
["Conflit inexorable"] = {
328605,
},
["Group Conversation: Ambush 3 Exit [DNT]"] = {
328608,
},
["Tribute Tracking Aura 02"] = {
328609,
},
["Conversation: Boss Spawn [DNT]"] = {
328611,
},
["Conversation: Boss Death [DNT]"] = {
328612,
},
["Sarah test"] = {
328613,
},
["Group Conversation: Ambush Boss Exit [DNT]"] = {
328617,
},
["Conversation: Speed Up [DNT]"] = {
328618,
},
["Ping: Start Boss [DNT]"] = {
328619,
},
["Theotar Diary: Blocker Aura [DNT]"] = {
328621,
},
["Bénédiction de l’automne"] = {
328622,
388010,
},
["Theotar Diary: Kind [DNT]"] = {
328623,
328676,
},
["Theotar Diary: Funny [DNT]"] = {
328624,
328677,
},
["Theotar Diary: Mean [DNT]"] = {
328625,
328675,
},
["Theotar Diary: Flirty [DNT]"] = {
328626,
328678,
},
["Theotar Diary: Serious [DNT]"] = {
328627,
328674,
},
["Theotar Diary: Read 01 [DNT]"] = {
328628,
},
["Theotar Diary: Read 02 [DNT]"] = {
328631,
},
["Theotar Diary: Read 03 [DNT]"] = {
328632,
},
["Theotar Diary: Read 04 [DNT]"] = {
328633,
},
["[DNT] Kill Credit: Teleport to Second Floor"] = {
328638,
},
["Verser la potion"] = {
328640,
328641,
},
["[DNT] Bors Death Ping"] = {
328642,
},
["[DNT] Bors Lich Ping"] = {
328643,
},
["[DNT] Becoming - To Lich or Not To Lich"] = {
328644,
},
["Invocation d’Adrestès"] = {
328647,
},
["Shandris Linger (DNT)"] = {
328649,
},
["Reset Interaction [DNT]"] = {
328650,
},
["[DNT] Yar Ping"] = {
328652,
},
["Fixation brûlante"] = {
328654,
328655,
},
["Quest Invisibility 29 (DNT)"] = {
328656,
},
["Plumage fumant"] = {
328659,
329470,
341254,
},
["Gelée jaillissante"] = {
328660,
328661,
472679,
},
["Couche poisseuse"] = {
328662,
},
["[DNT] Impact Gormling"] = {
328668,
},
["Roulade améliorée"] = {
328669,
},
["Provocation hâtive"] = {
328670,
},
["Override Energy Bar Color + Energize (Orange)"] = {
328671,
},
["Theotar Diary: Clear All Writing Quests [DNT]"] = {
328672,
},
["9.0 Oribos intro - Activate Bastion Gate"] = {
328679,
},
["Tribute Tracking Aura 03"] = {
328681,
},
["Cancel Aura Points 0 @ Demon Creator [DNT]"] = {
328683,
357384,
},
["[DNT] Ping Steward 01"] = {
328694,
},
["[DNT] Ping Steward 02"] = {
328695,
},
["[DNT] Ping Steward 03"] = {
328696,
},
["[DNT] Ping Steward 04"] = {
328697,
},
["[DNT] Ping Steward 05"] = {
328698,
},
["[DNT] Ping Steward 06"] = {
328699,
},
["Commencer à grimper"] = {
328700,
},
["9.0 Carry Maldraxxus Bomb"] = {
328701,
},
["Espalier de lianes"] = {
328703,
328710,
},
["Scribe"] = {
328706,
328707,
328709,
},
["Transfert fracassant"] = {
328711,
328714,
328715,
328727,
328750,
},
["Lancer CTR : audience avec la reine"] = {
328713,
328716,
},
["Dôme de l’ombre ancienne"] = {
328718,
},
["Danse mortelle"] = {
328725,
356608,
363736,
364438,
},
["Lotus noir"] = {
328726,
328728,
328729,
328740,
},
["Médaillon de route"] = {
328730,
},
["Braises du phénix"] = {
328731,
},
["Rituel aérien"] = {
328734,
},
["Fragment de radiance"] = {
328735,
328737,
328753,
328754,
},
["Suite de Sombrelune : Invincibilité"] = {
328741,
},
["Siroter lentement"] = {
328743,
},
["Lancer CTR : Lien d’âme avec Nadjia"] = {
328744,
},
["AI Cast: Drink Tea [JDA]"] = {
328746,
},
["Kill Credit: Soulbind with Nadjia"] = {
328747,
},
["Remplacement d’animation"] = {
328749,
420089,
},
["[DNT] Placeholder: Glittering Falls"] = {
328751,
},
["Visage repoussant"] = {
328756,
},
["Niveau d’énergie du gland d’anima"] = {
328765,
},
["Instincts de survie améliorés"] = {
328767,
},
["Credit: Speak with Moonberry"] = {
328771,
},
["Embuscade dévorante"] = {
328773,
},
["Malédiction amplifiée"] = {
328774,
},
["Tenir la corde"] = {
328775,
},
["Chant de la tisseuse"] = {
328777,
328778,
328779,
328780,
328781,
328782,
},
["Edge of Annhiliation Cosmetic"] = {
328786,
349296,
},
["Transport d’âme"] = {
328787,
330043,
351708,
},
["Lancer d’âme"] = {
328788,
},
["[DNT] Teleport: Frozen Throne"] = {
328796,
},
["Force cinétique brise-monde"] = {
328798,
},
["9.0 Oribos intro - Activate Bastion Gate - Overseer"] = {
328800,
},
["Force cinétique du tranchant d’annihilation"] = {
328801,
},
["Anima Acorn 01 Empty (DNT)"] = {
328802,
},
["[DNT] Teleport to Middle"] = {
328804,
},
["[DNT] Teleport to Bottom"] = {
328805,
},
["Anima Acorn 01 Full  (DNT)"] = {
328812,
},
["Anima Acorn 02 Empty (DNT)"] = {
328814,
},
["Anima Acorn 02 Full (DNT)"] = {
328816,
},
["Anima Acorn 03 Empty (DNT)"] = {
328817,
},
["Anima Acorn 03 Full (DNT)"] = {
328818,
},
["Anima Acorn 04 Empty (DNT)"] = {
328819,
},
["Anima Acorn 04 Full (DNT)"] = {
328820,
},
["Anima Acorn 05 Empty (DNT)"] = {
328821,
},
["Anima Acorn 05 Full (DNT)"] = {
328823,
},
["Anima Acorn Determiner (DNT)"] = {
328824,
},
["[DNT] Bolvar Stand"] = {
328827,
},
["Ping - Demoralized Soldier"] = {
328828,
328838,
328922,
},
["Acorn Filled (DNT)"] = {
328829,
},
["[DNT] Dummy Interact Aura"] = {
328830,
},
["Danse de la Faucheuse"] = {
328831,
328833,
},
["[DNT] Kill Credit: Chore"] = {
328834,
},
["[DNT] Ping Chore 01"] = {
328835,
},
["Présence autoritaire"] = {
328839,
330545,
330546,
355228,
355231,
1305007,
1305008,
},
["Steward Hold Broom (NOT SWEEPING ANIM)"] = {
328841,
},
["[DNT] Cancel Channel Anima (Ritual Bones)"] = {
328843,
},
["Rage moribonde"] = {
328846,
},
["Pod Filled (DNT)"] = {
328849,
},
["[DNT] Cancel Revendreth Anima Beam"] = {
328850,
},
["[DNT] Anima Canister Ping"] = {
328851,
},
["Lié par le fer"] = {
328852,
},
["[DNT] Nightmare Mist"] = {
328855,
},
["Morsure d’exsanguination"] = {
328857,
328887,
328912,
328914,
328915,
},
["Réveiller Zayhad"] = {
328862,
328881,
331633,
},
["Annulation de Baie-de-Lune"] = {
328863,
},
["[DNT] Shard of Domination 01"] = {
328866,
359553,
},
["Salve de sombres traits"] = {
328869,
329401,
339911,
341390,
342160,
},
["Vices rampants"] = {
328873,
328875,
328879,
328884,
},
["[DNT] Shard of Domination 02"] = {
328874,
359554,
},
["[DNT] Shard of Domination 03"] = {
328876,
359555,
},
["[DNT] Shard of Domination 04"] = {
328877,
359556,
},
["Dormant -> Wake [DNT]"] = {
328883,
},
["Fustigation supérieure"] = {
328885,
328889,
328890,
328894,
332871,
},
["Téléportation : Antre interdite"] = {
328886,
},
["[DNT] Shard Base FX"] = {
328888,
359552,
},
["Perspective dorée"] = {
328891,
},
["[DNT] Shard of Domination Main"] = {
328892,
359557,
},
["Rémornia"] = {
328895,
330871,
378018,
},
["[DNT] Domination Beam"] = {
328896,
},
["Ambition bourgeonnante"] = {
328902,
},
["Détruire la maldracite"] = {
328905,
},
["Miroitement envieux"] = {
328906,
328981,
},
["[DEBUG] Téléportation en bas"] = {
328907,
},
["Épée animée"] = {
328916,
},
["Summon Dreamweaver (DNT)"] = {
328918,
328919,
},
["Weapon Rack [DNT]"] = {
328920,
},
["Voile de sang"] = {
328921,
340036,
343995,
},
["Transfusion faërique"] = {
328923,
328928,
328930,
328933,
337441,
},
["Periodic Check Demon Creator Distance (DNT)"] = {
328924,
},
["Jeter"] = {
328931,
465406,
1218638,
1280594,
1280599,
1280623,
1280653,
1280654,
},
["Suiveur"] = {
328932,
329099,
},
["Invocation de magie noire"] = {
328938,
},
["Summon Spriggan [DNT]"] = {
328942,
342036,
},
["TEMP MAW RUN"] = {
328943,
},
["Fracas d’anima"] = {
328946,
328947,
},
["Zone de décomposition"] = {
328948,
328958,
},
["[DNT] Necro Zone Ping"] = {
328949,
},
["Âmes brisées"] = {
328950,
328951,
328954,
328956,
1223445,
1223448,
1223450,
1227619,
1238732,
1238733,
1238734,
1270641,
1285387,
},
["[DNT] Blood Loss"] = {
328961,
},
["Purin"] = {
328965,
434586,
},
["Distance Check (DNT)"] = {
328966,
328967,
328968,
},
["Renvoyer le martelet du Brise-Monde"] = {
328972,
329775,
},
["Cancel Dreamweaver (DNT)"] = {
328973,
},
["Vitesse animée"] = {
328978,
},
["Hanging Chain [DNT]"] = {
328982,
},
["[DNT] Portal Trigger"] = {
328984,
329018,
},
["Rituel d’agonie"] = {
328985,
},
["Détonation violente"] = {
328986,
},
["Invocation de chien de l’effroi"] = {
328988,
},
["Trigger Portal Cosmetics B"] = {
328989,
},
["Standing Portal Visual B"] = {
328990,
},
["Grounded Portal Visual B"] = {
328991,
},
["[DNT] Ping Chore 02"] = {
328992,
},
["[DNT] Ping Chore 03"] = {
328993,
},
["[DNT] Ping Chore 04"] = {
328995,
},
["[DNT] Ping Chore 05"] = {
328996,
},
["[DNT] Ping Chore 06"] = {
328997,
},
["Annuler Enveloppement d’ombres"] = {
328999,
},
["Sonar résonnant"] = {
329002,
329005,
329362,
343022,
},
["Général Alver"] = {
329003,
333642,
},
["Lancer l’offensive"] = {
329006,
},
["Maestro"] = {
329009,
},
["Ordre de retraite"] = {
329011,
},
["Vices orgueilleux"] = {
329012,
},
["Appétit de vie orgueilleuse"] = {
329014,
},
["Appétit de mana orgueilleux"] = {
329015,
},
["Toiles d’araignée ultra collantes"] = {
329023,
},
["Suivi de quête Boulette"] = {
329025,
335483,
},
["[DNT] Maw Dissolve"] = {
329026,
352986,
},
["Résistance au Sacré limitée"] = {
329028,
},
["Missile: Summon Manifestation (Flavor, Level Up) [DNT]"] = {
329029,
},
["Periodic: Cast Missile (Flavor, Level Up) [DNT]"] = {
329030,
},
["Summon Manifestation (Flavor, Level Up) [DNT]"] = {
329031,
},
["Lever la coupe - Purotins"] = {
329034,
},
["Guillotine <NYI>"] = {
329036,
},
["Sommeil d’émeraude"] = {
329042,
378424,
},
["Jetpack Cosmetic Jump"] = {
329043,
329050,
329051,
329052,
329053,
},
["Plume somptueuse"] = {
329049,
},
["Credit/summon maintains: Speak with Moonberry"] = {
329054,
},
["Shadow Mending <NYI>"] = {
329056,
},
["Patte de lapin ténébreux"] = {
329058,
},
["Spores rétrécissantes"] = {
329059,
},
["Spores d’Endurance"] = {
329060,
},
["Spores fortifiantes"] = {
329062,
},
["Send Event: Flowers placed"] = {
329063,
},
["Credit: Flowers placed"] = {
329064,
},
["Invocation : Baie-de-Lune"] = {
329067,
},
["Water Walk Cosmetic"] = {
329068,
},
["Distance Check Aura"] = {
329069,
},
["Cancel Distance Check Aura"] = {
329070,
},
["Ping Fae to do Start Text (DNT)"] = {
329071,
},
["Ping Fae to do Leave Combat Text (DNT)"] = {
329072,
},
["Ping Fae to do Death Text (DNT)"] = {
329073,
},
["Éventration d’hydre"] = {
329074,
329075,
},
["Credit - Nadjia is hiding [DNT]"] = {
329076,
},
["Update Zone Aura After 0.5 Sec (DNT)"] = {
329077,
345054,
},
["Troublé"] = {
329086,
},
["Bière trouble"] = {
329087,
},
["Graine d’extinction"] = {
329090,
},
["Invocation : Sylvar effrayé"] = {
329091,
},
["Maintien : Sylvar effrayé"] = {
329092,
},
["Cancel Frightened Sylvar"] = {
329093,
},
["Cancel Everything on Abandon"] = {
329094,
},
["Récupération de l’orbe du Conservateur des négociants"] = {
329095,
},
["Téléportation de miroir"] = {
329097,
329203,
329306,
329346,
329456,
332561,
336062,
338073,
338074,
},
["Orbe de négociant récupéré - Enregistrement du véhicule du personnage-joueur"] = {
329101,
},
["Cor de bataille"] = {
329102,
},
["[DNT] Pelagos Vehicle Cancel"] = {
329108,
},
["Assaut télékinétique"] = {
329109,
329113,
329168,
329170,
329171,
329172,
329258,
1237642,
},
["[DNT] Kleia Vehicle"] = {
329114,
345564,
},
["[DNT] Kleia Vehicle Cancel"] = {
329115,
},
["[DNT] Mikanikos Vehicle"] = {
329117,
345565,
345570,
345571,
345724,
},
["[DNT] Mikanikos Vehicle Cancel"] = {
329118,
},
["Boss trésor temporaire"] = {
329119,
},
["[UNUSED]The Battle for Lordaeron: Unlearned Taxi to Nathanos atop the Gates of Orgrimmar"] = {
329120,
},
["Téléportation : quartier du Calice"] = {
329125,
},
["Évadé"] = {
329126,
},
["Piqûre drainante"] = {
329127,
},
["Portail vers Sylvarden"] = {
329128,
462480,
},
["Portail vers Revendreth"] = {
329130,
1251565,
},
["Portail vers Oribos"] = {
329132,
329135,
332557,
359412,
361238,
},
["[DNT] Bron Pet"] = {
329133,
},
["Lâcher la graine d’extinction"] = {
329134,
},
["Ralentissement d’orbe récupéré"] = {
329137,
},
["[DNT] Start Encounter"] = {
329138,
329159,
329160,
343896,
343899,
343900,
343902,
343904,
343906,
343907,
343908,
343909,
343910,
},
["Clé de la Moisson"] = {
329140,
},
["Maintien : chasse aux spriggans"] = {
329141,
329148,
329150,
329152,
},
["Invocation : chasse aux spriggans"] = {
329143,
329149,
329153,
329154,
},
["Cancel Chasing Spriggans"] = {
329144,
},
["Clous forgés d’âmes"] = {
329146,
},
["Animation de gardien"] = {
329151,
},
["Maintien de couverture : chasse aux spriggans"] = {
329155,
},
["Couverture de téléportation"] = {
329157,
},
["Pluie d’essence"] = {
329162,
329164,
329166,
},
["Accélérateur hydrodynamique"] = {
329169,
},
["Je vous aurai prévenus…"] = {
329174,
},
["Assumez les conséquences !"] = {
329175,
},
["Assumer les conséquences"] = {
329176,
},
["Bébêtes !"] = {
329177,
},
["Transport de fragment"] = {
329185,
329254,
329255,
329257,
361730,
361813,
361822,
361825,
},
["Résonance sinistre"] = {
329204,
329205,
329206,
329221,
329231,
},
["Robustesse débridée"] = {
329207,
},
["Appâter les gormelins"] = {
329209,
},
["Lame d’abattage vorace"] = {
329213,
329214,
},
["Impulsion visqueuse"] = {
329215,
329216,
329217,
330026,
},
["Staff Orders Done [DNT]"] = {
329218,
},
["Ping Faun [DNT]"] = {
329219,
},
["Create Guest List Item [DNT]"] = {
329229,
},
["Credit - Elevator Used [DNT]"] = {
329230,
},
["Commander Vorpalia"] = {
329235,
},
["Commandement de Vorpalia"] = {
329236,
},
["Masque de terreur absolue"] = {
329237,
},
["Fantasme volatil"] = {
329241,
329242,
329281,
},
["Racine d’extinction"] = {
329243,
329769,
329770,
329773,
329832,
329982,
},
["Faille explosive"] = {
329256,
329458,
329459,
335013,
355306,
355307,
355308,
362841,
},
["Auto-Ping de Baie-de-Lune"] = {
329259,
},
["Oribos - Portal Between Floors - UP - South"] = {
329261,
},
["Portail entre les étages"] = {
329265,
347653,
347656,
},
["Miroir déformé"] = {
329268,
335253,
},
["[DNT] Play Conversation"] = {
329269,
330878,
359479,
359785,
361129,
361325,
361861,
363802,
363930,
363931,
364054,
364055,
364057,
364067,
364071,
364081,
365077,
365078,
365280,
367957,
367958,
368006,
368705,
368711,
368753,
368827,
368886,
369122,
371661,
373695,
373696,
373718,
373848,
373849,
374072,
374434,
374838,
374970,
377627,
383322,
383449,
383456,
384107,
386234,
389109,
389110,
394380,
414329,
418406,
421347,
429209,
429210,
429212,
429213,
429218,
434535,
435540,
435541,
440700,
440897,
441905,
470570,
470704,
470773,
1239341,
1247300,
1247369,
1249264,
1250237,
1262046,
1279017,
1279055,
1279388,
1279389,
1279390,
1281315,
1287158,
1288556,
1288827,
1320857,
},
["[DNT] Credit: Shard 01"] = {
329270,
},
["[DNT] Credit: Shard 02"] = {
329271,
},
["[DNT] Credit: Shard 03"] = {
329272,
},
["[DNT] Credit: Shard 04"] = {
329273,
},
["Détonation fantasmagorique"] = {
329274,
},
["Pichet hurlant"] = {
329275,
329277,
329278,
347335,
},
["Credit - Other Books Found [DNT]"] = {
329279,
},
["[DNT] Event: Frozen Throne Phase Reset"] = {
329280,
},
["Limite alpha en Revendreth"] = {
329282,
},
["Cornet acoustique ombreux"] = {
329283,
},
["Credit - Book A (Divine) Found Credit  [DNT]"] = {
329285,
},
["Credit - Book B (Logic) Found Credit  [DNT]"] = {
329286,
},
["Credit - Book C (Varietals) Found Credit  [DNT]"] = {
329287,
},
["Musique du Bastion"] = {
329289,
344873,
344893,
344894,
344895,
344896,
344897,
344912,
},
["Harpe kyriane"] = {
329290,
},
["Instruments kyrians : gong de bienveillance"] = {
329291,
},
["Lames vorpales"] = {
329292,
329297,
329311,
},
["Blessure vorpale"] = {
329293,
},
["Mannequin - Pacifique uniquement"] = {
329294,
},
["Miasme glouton"] = {
329295,
329298,
329314,
330287,
330537,
330578,
330590,
332137,
332142,
332900,
339889,
1221190,
1221191,
},
["Jonc du Pandémonium"] = {
329300,
},
["Salve d’anima"] = {
329301,
329304,
},
["Vorpal Blades Sword Cosmetic"] = {
329302,
},
["Couverture de lame vorpale"] = {
329303,
},
["Supplice"] = {
329305,
334282,
358435,
358452,
358524,
365182,
365183,
365184,
365185,
},
["Rayon nécrotique"] = {
329308,
1318847,
},
["Statue Tribute Tracking Aura 001 - Vestibule of Eternity"] = {
329313,
},
["Lame vorpale"] = {
329315,
},
["Dreamtenders Move (DNT)"] = {
329317,
},
["Feindre la mort (assis)"] = {
329320,
},
["Anima arraché"] = {
329323,
},
["Receive Animacone (DNT)"] = {
329327,
329342,
},
["Le débourbage de purotin pour les nuls"] = {
329329,
},
["Crâne bredouillant"] = {
329335,
},
["Fureur du Geôlier"] = {
329338,
329339,
},
["Copy Item Visuals Example"] = {
329341,
},
["Finished Infusing (DNT)"] = {
329343,
},
["Credit: Speak with Korenth"] = {
329344,
},
["Chevalière des rois tourmentés"] = {
329345,
335266,
347829,
382949,
382950,
},
["Harpe harmonieuse"] = {
329348,
329354,
329472,
},
["Phalangiste invincible"] = {
329352,
},
["No Drinking [DNT]"] = {
329355,
},
["Overburdened [DNT]"] = {
329359,
},
["Scoreboard [DNT]"] = {
329363,
},
["[INTERNAL, DNT] Blood Full"] = {
329371,
},
["[INTERNAL, DNT] Blood Empty"] = {
329372,
},
["Credit: Speak with Corl"] = {
329389,
},
["Credit: Speak with Corl 2"] = {
329390,
},
["Piège de traqueur"] = {
329392,
329393,
329394,
},
["Secrets inavouables"] = {
329396,
},
["Lier l’essence"] = {
329397,
},
["Pandémonium"] = {
329398,
387509,
},
["Credit: Speak with Upset Sylvar"] = {
329399,
},
["Credit: Examine Elder"] = {
329400,
},
["Libération ombreuse"] = {
329402,
},
["Annuler tout à l’abandon"] = {
329403,
},
["Pluie noire"] = {
329404,
329407,
329409,
329410,
337021,
337026,
337027,
337028,
337029,
339905,
339906,
339907,
339908,
341353,
341460,
341478,
341479,
},
["Maintien : Sylvar contrariée"] = {
329405,
},
["Invocation : Sylvar contrariée"] = {
329406,
},
["Annulation de Sylvar contrariée"] = {
329408,
},
["Cancel Phase Shift & Despawn"] = {
329412,
331832,
},
["Appel boueux"] = {
329415,
},
["Moissonneur de mort"] = {
329416,
329417,
359117,
},
["Érection de piliers de feu"] = {
329419,
},
["L’art perdu de la miroiterie"] = {
329427,
},
["Balance traumatique"] = {
329428,
329429,
329457,
},
["Suite de Sombrelune : Voracité"] = {
329446,
},
["Léthargie vorace"] = {
329449,
},
["Drop Plate [DNT]"] = {
329451,
},
["Poing d’Ogundimu"] = {
329452,
329454,
},
["Service à thé de Théotar"] = {
329473,
},
["Tenir le plateau de service de Théotar"] = {
329474,
},
["[DNT] Ritual Stance"] = {
329476,
},
["Transport de vaisselle"] = {
329477,
},
["Pierres chantantes de bataille"] = {
329482,
},
["Pierres chantantes de courage"] = {
329483,
},
["Pierres chantantes d’intimidation"] = {
329484,
},
["Pierres chantantes de bravoure"] = {
329485,
},
["Pierres chantantes de terreur"] = {
329486,
},
["Technique de la congrégation de Sylvarden"] = {
329487,
},
["Pierres chantantes de déstabilisation"] = {
329488,
},
["Pierres chantantes"] = {
329489,
},
["Bague en bois-dormant"] = {
329490,
329491,
329492,
},
["Affres de la catastrophe"] = {
329494,
329496,
},
["Barrière de vie"] = {
329510,
},
["Entaille vive"] = {
329516,
381988,
},
["Terre mortifiée"] = {
329534,
},
["Proc"] = {
329535,
329546,
},
["Pousse putréronce"] = {
329536,
329540,
329548,
},
["Essence des ancêtres"] = {
329537,
},
["Rempart astral"] = {
329538,
377933,
},
["Réservoir fissuré"] = {
329539,
},
["Débordement d’essence"] = {
329561,
},
["Grillé !"] = {
329562,
},
["Invocation de réceptacle d’essence"] = {
329565,
},
["Tasse de célébration de Théotar"] = {
329568,
},
["Flammes du Chaudron"] = {
329572,
378266,
},
["Fiole d’eaux apaisantes"] = {
329573,
},
["Relique de tsunami"] = {
329576,
329579,
330988,
},
["Bouteille de maelström tourbillonnant"] = {
329580,
350121,
350122,
},
["À votre santé !"] = {
329581,
},
["Lancer le fragment"] = {
329582,
384279,
},
["Créer des bretzels de la fête des Brasseurs"] = {
329583,
},
["Bol de bretzels de la fête des Brasseurs"] = {
329585,
},
["Kill credit and send swap event 1"] = {
329587,
},
["Fragments d’obscurité"] = {
329588,
},
["Dissonance planaire"] = {
329589,
},
["Noyau élémentaire"] = {
329590,
329591,
329592,
},
["Bretzel de la fête des Brasseurs"] = {
329593,
},
["Envoyer l’échange 2"] = {
329594,
},
["Nénuphar drainant"] = {
329595,
329596,
330512,
},
["Charge déclenchée"] = {
329600,
},
["Irrité"] = {
329610,
},
["Canalisation de fongicien"] = {
329611,
329818,
},
["Aggro Conversation"] = {
329614,
},
["Leave Combat Conversation"] = {
329616,
},
["Volatilité déchaînée"] = {
329618,
339552,
},
["Directive du Geôlier"] = {
329628,
},
["Fixate Ping Spell"] = {
329629,
},
["Assassin sombraile"] = {
329630,
330340,
330341,
330342,
},
["Transformation : assassin sombraile"] = {
329631,
330343,
330344,
330345,
},
["Œuf imprégné de Lumière"] = {
329632,
},
["Combiner les granules"] = {
329634,
},
["Serres de chasse"] = {
329635,
329642,
},
["Forme de pierre durcie"] = {
329636,
329808,
},
["Sapeur d’âme"] = {
329645,
},
["Orgueil explosif"] = {
329652,
329655,
329662,
340873,
342332,
},
["Contrôle de véhicule 1"] = {
329653,
},
["[DNT] Missteps Lich Ping"] = {
329658,
},
["[DNT] Kill Credit: Throwin Skull"] = {
329660,
},
["Morsure teintée d’anima"] = {
329672,
},
["Cri de l’Au-delà"] = {
329679,
},
["Ping - Soldier Talk"] = {
329683,
},
["Visage plaintif"] = {
329689,
},
["Cor de bataille de Draka"] = {
329690,
350532,
350536,
350537,
350539,
350540,
350546,
355358,
},
["Brouilleur gravimétrique"] = {
329692,
330742,
330744,
339672,
341765,
},
["Esprit fort"] = {
329693,
},
["GGO - FX Test Beam"] = {
329694,
},
["Crystal of Phantasms Cosmetic Missile"] = {
329695,
},
["Lancer le chœur"] = {
329697,
},
["Balayage pesant"] = {
329698,
},
["[DNT] Ritual Gone Wrong Inclusion"] = {
329700,
},
["Orbe funeste"] = {
329703,
329704,
329705,
},
["Vrilles insidieuses"] = {
329707,
329709,
329710,
},
["Chœur cramoisi"] = {
329711,
329785,
329807,
329810,
344803,
344806,
344820,
},
["Cible d’orbe funeste"] = {
329712,
},
["\"Origins\" Dreamer Conversation"] = {
329713,
},
["Libérer assemblage asservi"] = {
329714,
},
["\"Future\" Dreamer Conversation"] = {
329715,
},
["Agresseur sombraile"] = {
329716,
342300,
342303,
342304,
},
["Transformation : agresseur sombraile"] = {
329717,
342302,
342305,
342306,
},
["Éliminer"] = {
329719,
329725,
329742,
329758,
365585,
432601,
},
["Moonberry's News (DNT)"] = {
329721,
},
["Anima redirigé"] = {
329724,
342802,
342814,
},
["Givresang"] = {
329726,
329728,
},
["Sculpture de pierre"] = {
329727,
},
["Eaux incorruptibles"] = {
329732,
329767,
},
["Liquide caustique"] = {
329737,
329756,
},
["Ébranler la faille"] = {
329763,
},
["Reconstitution partielle"] = {
329766,
},
["Chaînes de dévastation"] = {
329768,
329771,
329772,
336735,
336736,
336737,
},
["Flasque d’ascendant"] = {
329776,
330752,
},
["Flasque de patience"] = {
329777,
330749,
},
["Courage exemplaire"] = {
329778,
330511,
335171,
335172,
},
["Accolades résonnantes"] = {
329781,
330859,
},
["Faille des dévoreurs"] = {
329782,
356017,
356018,
356019,
356020,
},
["Rites purificatoires"] = {
329784,
330921,
330927,
},
["Fouet de l’augure de mort"] = {
329789,
347646,
},
["Téléportation hystérique"] = {
329790,
329871,
},
["Frappes vaillantes"] = {
329791,
330942,
330943,
330944,
330945,
331449,
347664,
},
["Propulseur activé"] = {
329792,
},
["Rats de l’Antre gelés"] = {
329793,
329794,
},
["Covenant Empower (DNT)"] = {
329795,
329876,
},
["Cascade de crocs et de griffes"] = {
329796,
},
["Apparition de défenseurs"] = {
329797,
},
["Pierre de secousse tellurique"] = {
329798,
336739,
},
["Diadème végétal"] = {
329799,
},
["Plaque de sylvacier"] = {
329800,
},
["Essence d’esprit lunaire"] = {
329802,
},
["Peau pestiferreuse"] = {
329803,
},
["Courant de dérive"] = {
329804,
},
["Bouclier des esprits"] = {
329805,
329806,
},
["Pique du gardien de glace"] = {
329811,
329814,
},
["[DNT] Viren Ping"] = {
329812,
},
["[DNT] Kill Credit: Chest 1"] = {
329813,
},
["Pierres d’affinité"] = {
329815,
334586,
334596,
334597,
334598,
},
["Flux guérisseurs"] = {
329817,
},
["Cosmétique - Ailes"] = {
329819,
},
["Arène du Bastion (JcJ) - déclencheur de réaction"] = {
329820,
},
["Arène du Bastion (JcJ) - glas (son uniquement)"] = {
329821,
},
["[DNT] Random FX"] = {
329822,
329823,
},
["Animation d’arbalète"] = {
329825,
},
["[DNT] Summon Jaina Tornado"] = {
329826,
},
["Trigger Portal Cosmetics C"] = {
329828,
},
["Standing Portal Visual C"] = {
329829,
},
["Grounded Portal Visual C"] = {
329830,
},
["Graines d’extinction"] = {
329834,
340787,
340788,
},
["Faille anéantissante"] = {
329835,
332375,
},
["Récupérateur d’anima"] = {
329837,
},
["Piquet"] = {
329842,
329881,
329882,
329884,
},
["Sécurité anti-détection"] = {
329854,
},
["[DNT] Jaina Tornado Visual"] = {
329856,
},
["Sacoche de l’augure de mort"] = {
329857,
},
["GGO - Test Decal"] = {
329859,
},
["Dépression accablante"] = {
329867,
},
["Totem d’emprise de l’ombre"] = {
329872,
329878,
331523,
331532,
331537,
},
["Tornade des Arcanes"] = {
329874,
},
["Détacher la chaîne"] = {
329880,
},
["Rocher noirci"] = {
329883,
329886,
},
["[DNT] Test"] = {
329891,
373355,
418250,
430110,
438001,
449362,
464459,
465327,
465876,
466293,
1223990,
1226309,
1230329,
1255782,
1264092,
1283963,
},
["[DNT] Jaina Precast"] = {
329892,
},
["[DNT] Arcane Explosion"] = {
329893,
329894,
1300430,
1300447,
1302724,
1302725,
},
["Glimr"] = {
329900,
},
["Téléportation vers Oribos"] = {
329911,
359602,
},
["Grow Cosmetic"] = {
329928,
329931,
330424,
},
["Téléportation vers le Bastion"] = {
329932,
},
["Téléportation vers Maldraxxus"] = {
329935,
},
["Sautoir d’augure de mort"] = {
329937,
329941,
},
["Téléportation vers Sylvarden"] = {
329942,
370341,
},
["Téléportation vers Revendreth"] = {
329945,
},
["Déchirure dimensionnelle - annule les portails actifs"] = {
329947,
},
["Téléportation vers l’Antre"] = {
329948,
332274,
353627,
},
["Sang des héros"] = {
329949,
329950,
},
["Entraînement terminé"] = {
329954,
},
["Annuler la forme de basalte"] = {
329956,
},
["Annuler la forme de granit"] = {
329957,
},
["Anneau de Pétrus"] = {
329959,
},
["Pacte de Lycara"] = {
329960,
329961,
},
["Esprits furieux"] = {
329962,
},
["Rênes de l’augure de mort"] = {
329963,
},
["Serment des druides"] = {
329968,
},
["Charme sylvatican"] = {
329969,
},
["Briseur d’orbite"] = {
329970,
383197,
1303480,
},
["Âmes hurlantes"] = {
329978,
342207,
},
["[Internal, DNT] Cower Safety Infinite"] = {
329979,
},
["Client Scene Check (DNT)"] = {
329980,
},
["Movement Force Immunity Dummy"] = {
329981,
},
["Griffe de roche"] = {
329985,
},
["Minerai de saronite"] = {
329988,
},
["Fauchage rocailleux"] = {
329990,
},
["Clairvoyance profonde"] = {
329991,
329992,
},
["Lames vorpales - boss - périodique"] = {
329993,
},
["Vérification des ennemis vivants"] = {
329995,
},
["+20 à l’ingénierie d’Ombreterre"] = {
329998,
},
["Ride Droman (DNT)"] = {
329999,
347085,
},
["Serviteur purotin"] = {
330002,
330107,
330139,
330294,
},
["Ruse hystérique"] = {
330003,
},
["Boule d’ombre"] = {
330004,
},
["Catch Player (DNT)"] = {
330007,
},
["Dunk réussi"] = {
330009,
},
["Souls Small Placeholder"] = {
330015,
330017,
330018,
},
["Blocker Aura: Random Actions [DNT]"] = {
330028,
},
["Complainte de Gorgoa"] = {
330029,
330030,
341261,
347168,
},
["Clé d’argent de régisseur"] = {
330032,
},
["Ordre : Massacre"] = {
330041,
330042,
},
["Braseros garde-âme"] = {
330046,
},
["Ping Guests"] = {
330047,
},
["Cosmetic Hanging Chain"] = {
330050,
331278,
},
["Activate Brazier [DNT]"] = {
330051,
},
["Ride Stag (DNT)"] = {
330052,
330054,
332776,
},
["Ping Dredger [DNT]"] = {
330053,
},
["Heurté !"] = {
330055,
},
["Peste concentrée"] = {
330065,
330069,
330085,
330133,
},
["Ocarina de mandebrume"] = {
330067,
332299,
332300,
332301,
332304,
332305,
332306,
332307,
},
["[DNT] Hold Runeblade"] = {
330070,
},
["Suivi d’arme"] = {
330075,
},
["Changelin délié"] = {
330080,
330131,
330729,
330730,
330733,
330734,
330747,
330748,
330761,
330762,
330764,
330765,
330768,
},
["Statue Tribute Tracking Aura 002 - Annaros"] = {
330083,
},
["Appelle un serveur"] = {
330084,
},
["Besoin de nourriture"] = {
330086,
},
["Besoin d’une boisson"] = {
330087,
},
["Victime de la peste"] = {
330092,
},
["Réduire la satisfaction"] = {
330093,
},
["Heurtoir autorisé"] = {
330094,
},
["Vorkai Posessed Feign Death (DNT)"] = {
330097,
},
["Source de pestilence"] = {
330100,
330135,
},
["Charge (DNT)"] = {
330108,
330121,
},
["[DNT] Ping: Weapon Rack"] = {
330109,
},
["Transformation : serviteur purotin"] = {
330110,
},
["Servir la nourriture"] = {
330113,
},
["Tourlousine"] = {
330117,
},
["Rugissement d’affliction"] = {
330118,
},
["Ramasser la gemme gauche"] = {
330119,
},
["Kill Credit: Happiness"] = {
330122,
330276,
347778,
},
["Servir les boissons"] = {
330123,
},
["Statue Tribute Tracking Aura"] = {
330124,
330732,
330930,
331020,
331025,
331394,
331397,
331424,
331682,
344036,
},
["Ramasser la gemme droite"] = {
330125,
},
["Œil gauche"] = {
330127,
},
["Œil droit"] = {
330128,
},
["Gâteau de riz lunaire"] = {
330129,
},
["Aria de mandebrume"] = {
330132,
},
["Relique du passé I"] = {
330134,
330144,
330149,
330154,
330159,
330164,
330169,
330174,
330180,
330186,
330191,
330196,
330201,
330206,
330211,
330216,
330222,
330227,
330232,
330237,
330242,
330247,
330252,
330257,
},
["Résolution"] = {
330136,
1222417,
1227958,
},
["Relique du passé II"] = {
330140,
330145,
330150,
330155,
330160,
330165,
330170,
330175,
330181,
330187,
330192,
330197,
330202,
330207,
330212,
330218,
330223,
330228,
330233,
330238,
330243,
330248,
330253,
330258,
},
["Relique du passé III"] = {
330141,
330146,
330151,
330156,
330161,
330166,
330171,
330176,
330183,
330188,
330193,
330198,
330203,
330208,
330213,
330219,
330224,
330229,
330234,
330239,
330244,
330249,
330254,
330259,
},
["Relique du passé IV"] = {
330142,
330147,
330152,
330157,
330162,
330167,
330172,
330177,
330184,
330189,
330194,
330199,
330204,
330209,
330214,
330220,
330225,
330230,
330235,
330240,
330245,
330250,
330255,
330260,
},
["Relique du passé V"] = {
330143,
330148,
330153,
330158,
330163,
330168,
330173,
330178,
330185,
330190,
330195,
330200,
330205,
330210,
330215,
330221,
330226,
330231,
330236,
330241,
330246,
330251,
330256,
330261,
},
["Cœur de l’augure de mort"] = {
330179,
330374,
},
["Call RTC: Move Into Combat Phase 2 [DNT]"] = {
330265,
},
["Kael'thas Prison: Beams [DNT]"] = {
330266,
344833,
344839,
},
["Call RTC: Move Into Combat Phase 2 - Credit [DNT]"] = {
330267,
},
["Call RTC: Move Out of Combat Phase 2 [DNT]"] = {
330268,
},
["Rat des tourbières"] = {
330270,
},
["Kael'thas Prison: Chain Hands [DNT]"] = {
330272,
},
["Remarque le rat des tourbières"] = {
330273,
},
["Écharpe de Lycara"] = {
330274,
},
["Nettoyer"] = {
330275,
},
["Kill Credit: Kael'thas Released [DNT]"] = {
330277,
},
["Kael'thas Prison: Self [DNT]"] = {
330278,
},
["Souls Placeholder"] = {
330282,
},
["Regard du Briseur"] = {
330285,
330289,
},
["Disparition des unités invoquées"] = {
330288,
},
["Puissance indestructible"] = {
330292,
},
["Vestiges de givre"] = {
330296,
},
["Traversée de l’anima"] = {
330297,
},
["[DNT] Delete Armor on Abandon"] = {
330300,
},
["[DNT] Ping - Thales"] = {
330302,
330310,
330311,
},
["Kael'thas Prison: Break Out [DNT]"] = {
330304,
330313,
},
["[DNT] Left Chain"] = {
330308,
},
["[DNT] Right Chain"] = {
330314,
},
["Terre éventrée"] = {
330316,
330317,
330318,
330319,
},
["Vite !"] = {
330320,
},
["Appareil quantique insondable"] = {
330323,
330363,
330364,
330366,
330367,
330368,
330372,
330373,
330376,
330380,
347940,
347941,
348098,
},
["Rafale torrentielle"] = {
330324,
},
["[DNT] Soul Siphon"] = {
330333,
346364,
346367,
346450,
355622,
},
["Âme liée"] = {
330335,
},
["Engager le combat"] = {
330336,
},
["Area Smoke [DNT]"] = {
330339,
},
["[DNT] Torture Soul"] = {
330358,
},
["[DNT] Attack Soul"] = {
330362,
330365,
330369,
},
["Détection d’âmes"] = {
330375,
},
["Cosmetic - Stealth ReadyCrossbow Breakable (Out of Combat)"] = {
330381,
},
["Casse-tête du gardien"] = {
330383,
346052,
381819,
},
["In Forbidden Library Area [DNT]"] = {
330384,
},
["Consomption vampirique"] = {
330390,
338358,
},
["Étriper"] = {
330392,
340376,
344923,
},
["Aura lugubre"] = {
330395,
330396,
},
["Lacération sanglante"] = {
330400,
},
["Cendre aveuglante"] = {
330402,
},
["Décharge sauvage"] = {
330409,
},
["[DNT] Ping - Abom"] = {
330413,
},
["Laisse de lardechair"] = {
330414,
},
["Croissance de champignons funestes"] = {
330425,
},
["Vol test"] = {
330431,
},
["Attraper l’âme"] = {
330436,
},
["Dissolution de la main droite"] = {
330439,
},
["Cri bâillonnant"] = {
330440,
},
["[DNT] Maw Channel Omni"] = {
330444,
},
["Drain Nightseed (DNT)"] = {
330446,
330450,
},
["Coup déchirant"] = {
330457,
},
["Fissure physique"] = {
330459,
},
["Drust Magic Leak (DNT)"] = {
330460,
330465,
},
["Aura de porte"] = {
330463,
},
["[DNT] Thales - Ping END"] = {
330464,
},
["Prophétie de mort"] = {
330471,
330473,
330474,
330477,
},
["Épines tordues"] = {
330475,
},
["Charge bondissante « Repousser »"] = {
330476,
},
["Chassie"] = {
330479,
},
["Projectile de dévoreur - mort instantanée"] = {
330486,
330488,
},
["Zone de mort instantanée"] = {
330489,
},
["Empoigne de gargouille"] = {
330491,
},
["[DNT] Death Plane P2"] = {
330498,
},
["[DNT] Ping: \"Draw Out the Darkness\" Started"] = {
330503,
},
["Kali - Test Enchant Weapons"] = {
330504,
},
["Amour contagieux"] = {
330509,
},
["Crachat de dévoreur"] = {
330510,
},
["Secourir l’âme"] = {
330515,
330517,
331581,
331627,
341826,
342615,
363049,
363066,
},
["Impact du crochet de récolte"] = {
330516,
},
["Bound Soul: Venthyr [DNT]"] = {
330519,
344827,
},
["Harvesting Hook Visual"] = {
330520,
},
["Soul Ritual: Soul to Well (Kael'thas) [DNT]"] = {
330522,
},
["Armure blindée"] = {
330526,
357295,
},
["Tir de projectile du dévoreur - couverture"] = {
330527,
},
["Manger Venthyr"] = {
330528,
},
["Javelot kyrian"] = {
330529,
330530,
342762,
},
["Annulation d’invocation de Korayn"] = {
330531,
},
["Carreau dentelé"] = {
330532,
},
["Quête validée terminée"] = {
330538,
},
["Pierre - palier 3"] = {
330541,
},
["[DNT] Anima Ward"] = {
330543,
},
["[DNT] Escaping Soul"] = {
330547,
},
["Placer l’égaliseur d’anima"] = {
330548,
},
["[DNT] Stun Thrall"] = {
330549,
},
["9.0 Porter un bouclier kyrian de Maldraxxus"] = {
330550,
},
["Mojo du tisse-sort"] = {
330551,
330556,
330558,
330560,
},
["Écoutez !"] = {
330552,
330554,
},
["Éclat givré"] = {
330553,
},
["Soul Ritual: Manifestation to Soul (Kael'thas) [DNT]"] = {
330557,
},
["Kou"] = {
330564,
},
["Koa"] = {
330567,
},
["Drain rachidien"] = {
330568,
330582,
330587,
},
["Faille de trait de mort"] = {
330569,
330571,
330574,
347854,
347855,
},
["[DNT] Channel on Baine"] = {
330570,
},
["Kill Credit - Gurney"] = {
330572,
},
["Bonté de la forêt"] = {
330573,
},
["Suivi par Hipokos"] = {
330575,
},
["Hipokos"] = {
330576,
},
["Œil exercé"] = {
330577,
},
["Jongleur de feu"] = {
330579,
330584,
},
["Liés par le sang"] = {
330580,
},
["Bloodbound [UNUSED]"] = {
330581,
},
["Holding Animacone, 1 (DNT)"] = {
330583,
330591,
},
["Ping - Kua and Kou"] = {
330585,
},
["GGO - Test Spell - Aura"] = {
330588,
},
["Cri aléatoire d’âme de la rivière"] = {
330589,
},
["Holding Animacone, 2 (DNT)"] = {
330594,
},
["Masque du dieu de la mort"] = {
330596,
},
["Venin sinistre"] = {
330604,
330969,
440372,
452119,
},
["PI3G3-4M3 !"] = {
330607,
},
["Fléau d’ébène"] = {
330611,
},
["Main de la destruction"] = {
330613,
330622,
330625,
330627,
330649,
333932,
337854,
337855,
337857,
361786,
361787,
361788,
361789,
361791,
},
["Holding Animacone, 3 (DNT)"] = {
330617,
},
["Pas de brancard"] = {
330620,
},
["Trapped (DNT)"] = {
330623,
},
["Crocs ardents"] = {
330624,
404400,
},
["Pré-incantation avant - Éruption infâme"] = {
330626,
},
["Invocation de géant"] = {
330628,
330629,
330645,
},
["Dynamo gravitationnelle"] = {
330630,
350234,
},
["Frappe du chasseur"] = {
330633,
330679,
330680,
330684,
345313,
435085,
435091,
},
["Oriflotteur"] = {
330634,
},
["Pré-incantation arrière - deux extrémités"] = {
330637,
},
["Fromage appétissant"] = {
330638,
},
["Racines de téléportation"] = {
330639,
330644,
},
["Explosion venimeuse"] = {
330640,
330641,
330642,
330643,
1288662,
},
["Sucs écœurants"] = {
330646,
},
["Convocation du chagrin"] = {
330648,
330650,
330686,
330861,
330862,
330863,
330864,
330869,
330870,
330872,
344850,
},
["Cosmetic - Combat Wound Loop - Breakable"] = {
330651,
},
["Bouteille de clair de lune"] = {
330652,
},
["Cape d’épines"] = {
330653,
330656,
},
["Écrits de Lycara"] = {
330657,
330658,
330661,
330662,
330663,
},
["Cosmetic - Hold Lantern - Breakable (Venthyr, Right Hand)"] = {
330660,
},
["Brindille de Lycara"] = {
330666,
330668,
},
["Cosmetic - Hold Lantern - (Venthyr, Right Hand)"] = {
330667,
},
["Roncière étrange"] = {
330670,
},
["Détonateur de mouton à distance"] = {
330671,
330674,
},
["Dents teintées de sang"] = {
330672,
330673,
},
["Détonation de mouton"] = {
330675,
},
["Teleport (Exit Vehicle) [DNT]"] = {
330688,
},
["Tir de projectile venthyr - couverture"] = {
330690,
},
["Ride (Tauren) [DNT]"] = {
330691,
347764,
},
["Cosmetic Venthyr Missile"] = {
330692,
},
["Fléau putréfiant"] = {
330700,
},
["Peur croissante"] = {
330701,
330704,
330727,
},
["Crasse putréfiée"] = {
330703,
},
["Ping Wracked Scout"] = {
330707,
},
["Lâcher la proie"] = {
330710,
330719,
330731,
330791,
331113,
331919,
},
["Apprendre l’illusion de transmogrification"] = {
330714,
},
["Manger Venthyr - couverture"] = {
330715,
},
["Tempête d’âme"] = {
330716,
330720,
341913,
341914,
357986,
357987,
1303552,
1303554,
1303555,
},
["Voler la lance"] = {
330717,
},
["Blessée"] = {
330726,
346304,
},
["9.0 Maw - Outdoor - Impossible Burden - Passenger - Aura"] = {
330728,
},
["Make Key Active [DNT]"] = {
330735,
},
["Test Swim Animation"] = {
330738,
},
["Runecarver Starting State (DNT)"] = {
330750,
},
["Regal Mistdancer Cosmetic Hands + Growth"] = {
330754,
},
["Remplacements d’animation"] = {
330756,
},
["Drust Magic Dissipate (DNT)"] = {
330758,
330760,
},
["Summon Niya  (DNT)"] = {
330769,
},
["Immortalité"] = {
330770,
},
["Summon Niya (DNT)"] = {
330771,
331841,
},
["Phylactère de liche"] = {
330772,
330782,
330952,
},
["Trouble intérieur"] = {
330776,
330777,
330778,
330779,
330799,
330879,
348411,
},
["Carcasse suintante"] = {
330785,
330786,
340702,
341022,
},
["Frappes aériennes"] = {
330793,
330795,
330808,
330811,
330813,
},
["Ensemble : armure de l’aspirant menaçant en étoffe"] = {
330794,
330798,
},
["[DNT] Mawsworn Lance Visual"] = {
330796,
},
["Cosmetic Channel Behavior"] = {
330797,
},
["[DNT] Kyrian Assault"] = {
330800,
334181,
335067,
},
["Ensemble : armure de l’aspirant menaçant en cuir"] = {
330801,
330802,
},
["Ensemble : cotte de mailles de l’aspirant menaçant"] = {
330803,
330805,
},
["Ensemble : armure de plaques de l’aspirant menaçant"] = {
330806,
330807,
},
["Kill Credit: Broken Mirror Restored"] = {
330809,
},
["Foulée spectrale"] = {
330814,
330816,
330817,
330895,
1238129,
},
["Téléportation : chambre Oubliée"] = {
330818,
},
["Téléportation : asile des Voilés"] = {
330819,
},
["Invocation d’ennemis de l’égaliseur d’anima"] = {
330820,
330834,
},
["Rai oculaire"] = {
330822,
330843,
},
["Ensemble : armure de plaques de l’aspirant sinistre"] = {
330823,
330824,
},
["Ensemble : cotte de mailles de l’aspirant sinistre"] = {
330825,
330826,
},
["Ensemble : armure de l’aspirant sinistre en cuir"] = {
330827,
330828,
},
["Ensemble : armure de l’aspirant sinistre en étoffe"] = {
330829,
330830,
},
["Invocation de Skoldus"] = {
330832,
},
["Grâce kyriane"] = {
330833,
},
["Ensemble : armure de plaques de l’aspirant notoire"] = {
330835,
330836,
},
["Ensemble : cotte de mailles de l’aspirant notoire"] = {
330837,
330838,
},
["Ensemble : armure de l’aspirant notoire en cuir"] = {
330839,
330840,
},
["Ensemble : armure de l’aspirant notoire en étoffe"] = {
330841,
330842,
},
["Invocation d’entrée"] = {
330844,
},
["Intermédiaires surchargés"] = {
330847,
330849,
},
["Faux pas"] = {
330848,
347218,
347219,
},
["Gel rampant"] = {
330855,
330858,
330860,
330888,
},
["Ruses de l’Hallali"] = {
330856,
},
["Invocation de chauve-souris émissaire"] = {
330857,
},
["Quitter le donjon"] = {
330865,
330866,
345721,
345723,
},
["Salve de traits nécrotiques"] = {
330868,
},
["Transition de Rémornia, P3"] = {
330881,
330882,
330885,
},
["[DNT] Sneaky"] = {
330883,
},
["Émergence d’Ekphoras"] = {
330886,
},
["[DNT] Ping - Mevix"] = {
330887,
},
["Invocation d’image de Kaal"] = {
330892,
},
["Faux Flou perçant"] = {
330893,
},
["Téléportation au sommet"] = {
330902,
343197,
},
["Scarabée bois-de-racine"] = {
330904,
330906,
},
["Theater of Pain - Teleporter to the Top Cosmetics"] = {
330908,
},
["Magie de corruption"] = {
330913,
331001,
331058,
332140,
335509,
335511,
335536,
},
["Souffle des brasiers de minuit"] = {
330915,
330916,
},
["Donner des ordres d’exécution aux créatures volantes"] = {
330917,
},
["Invocation de brute"] = {
330918,
},
["Masque enragé"] = {
330919,
333790,
342869,
342870,
342871,
},
["Explosion de Magie de corruption"] = {
330922,
},
["Cosmetic - Explode, then Burn (4 seconds) (Small)"] = {
330925,
},
["[DNT] Cancel Kyrian Assault"] = {
330928,
},
["Activation de gardien d’âmes"] = {
330929,
},
["Ensemble : armure de plaques du gladiateur corrompu"] = {
330932,
},
["Ensemble : cotte de mailles du gladiateur corrompu"] = {
330933,
},
["Ensemble : armure du gladiateur corrompu en cuir"] = {
330934,
},
["Ensemble : armure du gladiateur corrompu en étoffe"] = {
330935,
},
["Frappe ralentissante"] = {
330940,
},
["Faille gelée"] = {
330953,
330954,
330956,
341854,
},
["Éclat d’âme de givre"] = {
330958,
},
["Pas cadencés"] = {
330960,
},
["Fous dansants"] = {
330964,
346826,
346827,
346830,
346846,
346856,
},
["Arroi du castellan"] = {
330965,
346788,
346795,
346796,
},
["Sauter du piédestal"] = {
330974,
},
["Champignon rebondissant"] = {
330975,
331028,
331029,
331030,
331031,
336328,
336332,
336334,
342083,
344442,
1268773,
},
["Spores rebondissantes"] = {
330976,
336326,
342070,
342099,
342105,
},
["Draining (DNT)"] = {
330977,
331053,
},
["Serviteurs purotins"] = {
330978,
},
["Purge de l’orgueil"] = {
330980,
},
["Théâtre de la Souffrance - charge bondissante de petite abomination (JdR)"] = {
330981,
},
["Définir la liste de Myskia"] = {
330983,
},
["Porteur de graine sauvage"] = {
330984,
},
["GGO - Test Spell - Dissolve"] = {
330985,
},
["Phase calme"] = {
330990,
},
["Temp Phase Aura"] = {
330991,
},
["Invocation d’une magistrate de récupération"] = {
330994,
330995,
},
["Summoned Salvaged Praetor - Abandon Vehicle"] = {
330996,
},
["PHA7-YNX"] = {
330997,
331007,
},
["Retour sur la piste de danse"] = {
331004,
},
["Engluement"] = {
331008,
331123,
331125,
},
["Tempête-de-germes"] = {
331011,
},
["Counterspell (DNT)"] = {
331013,
331059,
332136,
332143,
},
["Infection bubonique"] = {
331016,
},
["Effroi manifeste"] = {
331017,
331018,
331019,
340759,
},
["Dame Inerva Sombreveine"] = {
331022,
},
["Appeler le pécheur"] = {
331023,
331391,
},
["Magistrate de récupération"] = {
331024,
331099,
},
["[DNT] Generic - Dark Kyrian Beam Channel Reverse on Stalkers"] = {
331027,
},
["Vehicle: Fake Treasure Chest [DNT]"] = {
331033,
},
["Visual"] = {
331034,
341569,
341939,
341942,
341964,
345131,
345264,
345678,
347559,
349330,
350437,
353076,
354329,
354640,
354679,
354683,
354728,
354729,
354730,
359929,
361486,
361575,
361623,
369907,
369917,
369962,
369963,
369978,
370269,
370331,
370446,
370569,
370869,
371101,
371291,
371734,
371933,
372000,
373591,
376874,
377054,
377055,
377059,
382611,
384198,
384378,
384403,
384674,
384675,
384678,
384680,
385038,
385044,
385045,
385133,
385138,
385140,
385144,
385146,
385148,
385155,
385160,
385163,
385164,
385198,
385199,
385200,
385202,
385203,
385204,
385205,
385206,
385208,
385209,
385246,
385247,
385248,
385249,
385250,
385251,
385252,
385254,
385255,
385257,
393888,
393890,
393906,
393918,
393929,
393932,
393934,
393936,
397366,
403244,
403245,
403246,
403247,
403248,
403249,
403250,
403251,
404995,
405008,
405009,
405010,
405011,
405012,
405013,
405014,
405909,
420620,
425969,
425971,
425972,
425975,
425977,
425978,
425982,
425983,
436657,
443004,
448990,
453931,
453935,
454220,
454282,
454288,
1219737,
1238039,
1238041,
1238043,
1238044,
1238083,
1238172,
1238854,
1239096,
1240234,
1286823,
1291361,
1300798,
1302773,
1302827,
1302832,
1302837,
1302864,
1302877,
1302883,
1302886,
1302896,
1302973,
1303045,
1304388,
1305911,
1306016,
1306019,
1306020,
1306021,
1306023,
1306026,
1306047,
1306051,
1306053,
1306054,
1306057,
1306971,
1307028,
1307031,
1307033,
1307200,
1307201,
1307203,
1307206,
1307214,
1307215,
1307216,
1307218,
1307270,
1307512,
1307513,
1307584,
1308354,
1308617,
1308618,
1308619,
1308622,
1308623,
1308626,
1308628,
1308629,
1308942,
1308943,
1308994,
1308996,
1308997,
1308999,
1309004,
1309019,
1309731,
1309732,
1309733,
1309735,
1309751,
1309778,
1309779,
1309780,
1309781,
1309783,
1310207,
1312207,
1312218,
1316858,
1316860,
1316861,
1316862,
1316863,
1316924,
1316925,
1316929,
1316930,
1317182,
},
["Résurrection par le gardien des âmes"] = {
331035,
},
["Missile: Summon Treasure Chest [DNT]"] = {
331037,
},
["Summon Treasure Chest [DNT]"] = {
331038,
},
["Anim Replacement - Walk over Run"] = {
331039,
},
["Read Floating Necromancy Book [DNT]"] = {
331040,
341438,
356368,
},
["Détruire tous les livres (JDA)"] = {
331041,
},
["Emote - sifflement"] = {
331043,
},
["Just Act Natural: Quest Abandon [DNT]"] = {
331049,
},
["Hide Missiles (DNT)"] = {
331050,
},
["Anima Dispersion (DNT)"] = {
331051,
},
["Mark of Humility: WMO Exit [DNT]"] = {
331055,
},
["You Go First: WMO Exit [DNT]"] = {
331056,
},
["Heart Destroy (DNT)"] = {
331057,
},
["Mark of Knowledge: WMO Exit [DNT]"] = {
331060,
},
["Cancel Personal Phase Trigger"] = {
331062,
},
["Plumage explosif"] = {
331066,
},
["Jet de substance visqueuse"] = {
331067,
331068,
331069,
331245,
331246,
331248,
331270,
331271,
331274,
331292,
331293,
331305,
331481,
340313,
340314,
340315,
},
["[DNT] Ping - Sharrex and Malkrex"] = {
331100,
},
["Invocation du maître-lame Mévix"] = {
331101,
},
["Invocation du secutor Mévix"] = {
331102,
},
["Soulfused Construct - Abandon Vehicle"] = {
331104,
},
["Assemblage fuse-âme"] = {
331105,
331106,
331107,
331208,
332280,
},
["Couche visqueuse"] = {
331108,
331479,
446483,
452133,
1233890,
1300169,
},
["Test Swim Animation 02"] = {
331109,
},
["Annuler Âmetoile"] = {
331112,
},
["Essence de Sylvarden"] = {
331114,
331117,
331119,
331120,
341086,
341089,
341166,
},
["Cosmetic - Drink Breakable (Venthyr Chalice) VISUAL BROKEN DO NOT USE"] = {
331115,
},
["Hold Chalice(Simple) - Venthyr [DNT]"] = {
331116,
},
["Rapport de Tranchecolline"] = {
331118,
},
["Rapport de la barricade de Dranosh’ar"] = {
331121,
},
["GGO - Test Spell - Vertical Impact"] = {
331124,
},
["Engluement extrême"] = {
331126,
331127,
},
["Liane tactique"] = {
331132,
331142,
331723,
},
["Échelle : 180%"] = {
331136,
},
["Faire tomber les barrières"] = {
331138,
334135,
},
["[DNT] Ping: Out of Formation"] = {
331141,
},
["Apply Personal Phase"] = {
331144,
},
["Boggart tué"] = {
331147,
},
["Tourment : Œil de Skoldus"] = {
331148,
331226,
331228,
331229,
},
["Tourment : Forces fracturantes"] = {
331149,
331175,
331176,
331219,
},
["Racine explosive"] = {
331150,
331257,
},
["Tourment : Souffle du Cœur-Algide"] = {
331151,
},
["Châtiment en cascade"] = {
331152,
331157,
331234,
},
["Tourment : Échos de Mort’regar"] = {
331153,
},
["Tourment : Puissance des étages supérieurs"] = {
331154,
},
["Sombre force"] = {
331155,
331156,
419664,
},
["Pouvoir traumatique"] = {
331160,
},
["Grand poing bleu"] = {
331161,
331163,
339391,
339392,
},
["Cancel Boggart Aura"] = {
331164,
},
["Kill Credit: Collector Location"] = {
331167,
},
["Kill Credit: Old Gate Location"] = {
331168,
},
["Consumption Prefight Visual"] = {
331169,
},
["Rapport du poste de Guet-Lointain"] = {
331171,
},
["Falling FX"] = {
331178,
},
["Lunette de perforation"] = {
331183,
342707,
},
["Barbelures d’os"] = {
331185,
},
["Glamour"] = {
331191,
333755,
},
["Ratatrac"] = {
331194,
331195,
331196,
},
["Braises de la forge des Âmes"] = {
331197,
331269,
336745,
336746,
},
["|CFF34ccebNégligence|R"] = {
331198,
332259,
},
["|CFF34ccebPropreté|R"] = {
331199,
332260,
},
["|CFFdb453dSûreté|R"] = {
331200,
332261,
},
["|CFFdb453dDanger|R"] = {
331201,
332262,
},
["|CFF1b8729Simplicité|R"] = {
331202,
332263,
},
["|CFF1b8729Décadence|R"] = {
331203,
332264,
},
["|CFFfbdd52Relaxation|R"] = {
331204,
332266,
},
["|CFFfbdd52Effervescence|R"] = {
331205,
332267,
},
["|CFFfb95ffDétente|R"] = {
331206,
332268,
},
["|CFFfb95ffProtocole|R"] = {
331207,
332269,
},
["Charge insouciante"] = {
331212,
339067,
339068,
339069,
1217300,
1217301,
1217302,
1217303,
},
["Ajuster l’état du monde : chronomètre (JDA)"] = {
331221,
},
["Âme inhumée"] = {
331225,
395798,
},
["Résolution démoniaque"] = {
331227,
},
["[DNT] Kyrian AoE Heal"] = {
331231,
352521,
},
["[DNT] Generic - Flying Kyrian Channel Omni (Maw)"] = {
331233,
},
["Défaillance…"] = {
331239,
331244,
331247,
331250,
331326,
469575,
},
["Connexion profonde"] = {
331249,
331251,
342079,
},
["Sélectionneur de sort d’Échos du carnage"] = {
331252,
},
["Point de vue de Kléia"] = {
331259,
},
["[DNT] Spell Override"] = {
331260,
},
["First Totem Conversation"] = {
331261,
},
["Second Totem Conversation"] = {
331262,
},
["Traqueur de démon de pierre"] = {
331263,
},
["Third Totem Conversation"] = {
331264,
},
["Fourth Totem Conversation"] = {
331265,
},
["Balise d’anima"] = {
331266,
},
["[DNT] Phase Shift Aura"] = {
331267,
},
["Final de Nathanos"] = {
331268,
},
["Kill Credit: Redelav Location"] = {
331272,
},
["Kill Credit: Chalice Location"] = {
331273,
},
["Défense imprenable"] = {
331275,
},
["Jump Back Point 01"] = {
331276,
},
["Jump Back Point 02"] = {
331277,
},
["Test Script (DNT)"] = {
331280,
331327,
426143,
},
["Goudron détonant"] = {
331287,
},
["Extraction du puits d’âme"] = {
331291,
},
["Ping Fae Rider"] = {
331294,
},
["Plume de désavoué"] = {
331296,
331297,
},
["Merlin stygien"] = {
331312,
},
["[DNT] tjs test"] = {
331313,
},
["Impact destructeur"] = {
331314,
332969,
},
["Rafale sauvage"] = {
331316,
331319,
331320,
},
["Korayn en mouvement"] = {
331317,
},
["Annuler Korayn en mouvement"] = {
331318,
},
["Oribos Teleport to Bastion TEMP"] = {
331323,
},
["Oribos - Portal Between Floors - Bastion - TEMP"] = {
331324,
},
["Oribos Teleport to Revendreth TEMP"] = {
331328,
},
["Oribos - Portal Between Floors - Revendreth - TEMP"] = {
331329,
},
["Oribos Teleport to Ardenweald TEMP"] = {
331330,
333645,
},
["Oribos - Portal Between Floors - Ardenweald - TEMP"] = {
331331,
},
["Bave mortelle"] = {
331332,
331333,
331336,
},
["Oribos Teleport to Maldraxxus TEMP"] = {
331334,
},
["Oribos - Portal Between Floors - Maldraxxus - TEMP"] = {
331335,
},
["Nourriture pour familier pétrifiée"] = {
331338,
331339,
331350,
},
["Balayage pestiféré"] = {
331340,
},
["Apparition d’âme emprisonnée"] = {
331342,
},
["Âmes opulentes"] = {
331345,
},
["Frénésie implacable"] = {
331347,
},
["Apparition d’âme inhumée"] = {
331348,
},
["Réserve de l’ambassadeur"] = {
331354,
},
["Credit: Deliver Message"] = {
331364,
},
["Cachet de Skoldus"] = {
331367,
331368,
},
["Pignon en acier d’âme"] = {
331370,
331430,
},
["Esprit revitalisant"] = {
331375,
},
["Salve de traits du spectre"] = {
331377,
},
["Kyrestia l’Aînée"] = {
331378,
},
["Lubrifiant"] = {
331379,
},
["Niveau de propreté"] = {
331380,
336477,
},
["A glissé"] = {
331381,
338762,
},
["Niveau de danger"] = {
331382,
},
["Niveau de décadence"] = {
331383,
},
["Niveau d’effervescence"] = {
331384,
},
["Niveau de protocole"] = {
331385,
336486,
},
["Pouvoir de moine"] = {
331386,
},
["Plumes des cent vols"] = {
331390,
},
["[DNT] Scene: Sylvanas and Anduin"] = {
331392,
331393,
},
["Condensateur instable"] = {
331396,
331398,
},
["Voile d’évasion"] = {
331401,
},
["P’tit Eddie"] = {
331403,
331427,
331437,
331438,
},
["Déguisement d’assemblage"] = {
331404,
331630,
},
["[DNT] Ping Aspirant"] = {
331405,
337454,
},
["[DNT] Ice Figure"] = {
331406,
331436,
331659,
},
["Test personnage-joueur de Sang et gloire"] = {
331408,
},
["Air Phase"] = {
331409,
},
["GGO - Test Breath - Channel"] = {
331410,
},
["Viande (cosmétique)"] = {
331411,
},
["Compassion, lame de l’Humilité"] = {
331413,
331423,
331707,
334831,
},
["Construction de bombe"] = {
331414,
339009,
},
["Credit: Final RP"] = {
331417,
},
["Éclaboussure d’huile"] = {
331422,
},
["Contrôle des zones sûres"] = {
331425,
},
["Technique du tigre fulgurante"] = {
331426,
},
["Bourgeon rebondissant"] = {
331428,
333748,
},
["Pousser P’tit Eddie"] = {
331429,
331435,
},
["Frappes du tigre fulgurantes"] = {
331431,
},
["Récupérer la stygie en fusion"] = {
331434,
},
["Attelles fortifiées"] = {
331439,
},
["[DNT] Ping: Despawn Scene Actors"] = {
331441,
},
["Dynastie céleste"] = {
331442,
331446,
},
["Initial Maze Hint Conversation"] = {
331443,
},
["Appel de P’tit Eddie"] = {
331444,
},
["Lame runique luminescente"] = {
331445,
331795,
},
["Préjugé démoniaque"] = {
331447,
},
["Saisir la rune"] = {
331450,
331567,
},
["Apparition de granule de mort"] = {
331451,
},
["Standing Stone Hint Conversation"] = {
331452,
},
["Maze Door Hint Conversation"] = {
331453,
},
["Maze Mistake Hint Conversation"] = {
331454,
},
["Regard dévié"] = {
331455,
331461,
},
["Destruction du conteneur d’anima"] = {
331456,
},
["Fenêtre de pas de danse"] = {
331458,
343903,
},
["Apparition de stygie en fusion"] = {
331459,
331468,
331867,
},
["Cristal voilé"] = {
331463,
331464,
},
["Maze Mistake Taunt Conversation 1"] = {
331469,
},
["Maze Mistake Taunt Conversation 2"] = {
331470,
},
["Maze Mistake Taunt Conversation 3"] = {
331471,
},
["Maze Correct Answer Conversation 1"] = {
331473,
},
["Maze Correct Answer Conversation 2"] = {
331474,
},
["Maze Correct Answer Conversation 3"] = {
331475,
},
["Sac d’yeux de rats de l’Antre"] = {
331476,
331477,
},
["Souffle étrange"] = {
331478,
},
["Transfiguration élégante"] = {
331480,
331683,
},
["Move Guests [DNT]"] = {
331486,
331487,
331488,
331489,
331490,
331491,
331662,
},
["L’heure la plus sombre"] = {
331492,
331493,
331497,
337539,
},
["Charge valeureuse"] = {
331494,
331495,
331496,
331498,
},
["Cachet de clarté"] = {
331499,
331500,
331501,
331551,
331553,
},
["Déva"] = {
331505,
},
["Supprimer le berceau à esprit"] = {
331509,
},
["Technique des 36 points de pression"] = {
331511,
},
["Bottines de boxeur des ombres"] = {
331512,
387638,
392982,
},
["Culbute acrobatique"] = {
331514,
},
["Améliorer le garde-âmes"] = {
331516,
331571,
},
["Appel des cavaliers"] = {
331519,
},
["[DNT] Event: Sylvanas/Jailer"] = {
331522,
},
["Indemnisation"] = {
331527,
345811,
},
["Dosage corrosif"] = {
331528,
331535,
331536,
},
["Coup de pied mérité"] = {
331529,
},
["Lame-venin"] = {
331530,
},
["Réservoir superchargé"] = {
331538,
331540,
331541,
331544,
},
["[DNT] Rage Gain"] = {
331542,
353705,
359025,
},
["EXPLOSION !"] = {
331543,
},
["Clé de cage"] = {
331545,
},
["Cage Opened [DNT]"] = {
331546,
},
["Assemblage d’anima"] = {
331549,
},
["[DNT] Channel on Collector"] = {
331568,
},
["[DNT] Event: Heroes"] = {
331570,
},
["Mist Caller Defeat Conversation"] = {
331572,
},
["Culpabilité inconcevable"] = {
331573,
},
["Disperser la brume"] = {
331574,
331578,
},
["Agent du chaos"] = {
331576,
331866,
338836,
},
["Joli jeu de jambes"] = {
331577,
331868,
346035,
},
["Amis des bas-fonds"] = {
331579,
},
["Mise au point des préparatifs"] = {
331580,
},
["Embarras habituels"] = {
331582,
},
["Duelliste déterminé"] = {
331584,
382904,
384305,
},
["Concentration d’anima"] = {
331585,
339522,
339525,
339527,
},
["Sensations fortes"] = {
331586,
331939,
},
["[DNT] Event: Souls"] = {
331587,
},
["Brûler les âmes"] = {
331592,
331604,
},
["Piétiner la larve"] = {
331594,
},
["Final Closing RP Conversation"] = {
331599,
},
["Intro Tredova Conversation"] = {
331600,
},
["Squish Aura"] = {
331601,
},
["Bannière oppressante"] = {
331603,
331606,
331613,
331618,
},
["[DNT] Purge Pride"] = {
331608,
},
["Filtre du forgelite"] = {
331609,
332328,
333882,
333940,
},
["Additif chargé"] = {
331610,
332336,
},
["Pinces en acier d’âme"] = {
331611,
332505,
332506,
332507,
},
["Noyau de globe de poussée étincelant"] = {
331612,
332423,
},
["Stratégie offensive"] = {
331620,
331622,
383696,
},
["Faim vorace"] = {
331624,
444947,
445017,
445263,
445264,
445265,
445270,
},
["Sort d’enchaînement HS"] = {
331628,
},
["Larves enflammées"] = {
331629,
331631,
331632,
},
["Sombre récital"] = {
331634,
331636,
331637,
331638,
331639,
334741,
334742,
334743,
334824,
347425,
},
["Commentaires"] = {
331640,
},
["Carte stellaire des constellations"] = {
331641,
},
["Breuvage touché par la mort"] = {
331647,
331649,
},
["Roulades de chi fluides"] = {
331650,
331652,
347703,
},
["Échantillons amplifiés"] = {
331654,
},
["Touche d’élégance"] = {
331655,
},
["Carry Basket (Drust) With Kneeling"] = {
331658,
},
["Mauvais karma"] = {
331660,
},
["Savoir volé"] = {
331661,
331664,
331666,
331678,
364900,
},
["Tigres roulants"] = {
331663,
331665,
},
["Figurines de tigre et de grue"] = {
331667,
346004,
},
["École du Tigre"] = {
331672,
},
["École de la Grue"] = {
331673,
446260,
446264,
},
["Détruire le noyau forgé d’âmes"] = {
331674,
331732,
},
["Rallier les renforts"] = {
331675,
331701,
},
["Guillotine volante fatale"] = {
331679,
394923,
},
["Enchant Visual - Test - GGO"] = {
331680,
},
["Éliminer les désavoués restants"] = {
331685,
},
["Maintien : Frêleplume"] = {
331686,
},
["Invocation : Frêleplume"] = {
331687,
},
["Area Trigger Test"] = {
331691,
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
["[DNT] Summon Draven Lift"] = {
331700,
},
["Lettre écarlate"] = {
331702,
331704,
331705,
331706,
331708,
},
["[DNT] Trigger Draven"] = {
331703,
},
["[DNT] Summon Life Burden"] = {
331709,
},
["Summon Niya  + Vehicle (DNT)"] = {
331710,
},
["Summon Cradle (DNT)"] = {
331711,
},
["[DNT] Channel Start Conversation + Cooldown Aura"] = {
331712,
},
["[DNT] Charge Blade"] = {
331713,
331716,
331744,
331746,
},
["Ping Featherlight [DNT]"] = {
331714,
},
["Annulation du maintien de Frêleplume"] = {
331715,
},
["Tir disruptif"] = {
331717,
331719,
},
["Inévitable (réinitialisation de la provocation)"] = {
331722,
},
["Plumage résistant"] = {
331725,
337697,
338019,
},
["Régénération des matériaux"] = {
331726,
332744,
332766,
},
["Catacomb Dungeon - General Draven Comments on Boss 01 Death"] = {
331727,
},
["PvP Mechanic Pet Saver Aura"] = {
331728,
},
["Summon Spriggan (DNT)"] = {
331729,
331733,
331734,
331750,
331751,
331752,
331753,
},
["Abattre le traître"] = {
331730,
},
["Kill Credit: Sinstone Fragment"] = {
331731,
},
["Check Player Distance (DNT)"] = {
331735,
331755,
331757,
331758,
331761,
},
["Teach Legendary Powers (DNT)"] = {
331736,
},
["La grande révélation"] = {
331737,
},
["Catacomb Dungeon - General Draven Orders Z'rali Pickup, Kaal interjects"] = {
331738,
},
["Ruades ravageuses"] = {
331743,
331745,
},
["Épreuve de foi"] = {
331754,
331843,
342932,
342945,
},
["Kill Credit: Catalyst Chosen"] = {
331756,
},
["[DNT] Transform + Override Name"] = {
331759,
},
["Purian à offrir"] = {
331760,
},
["Bouclier nécrotique"] = {
331762,
339291,
347064,
1280264,
},
["Entraves du gardien"] = {
331763,
},
["Return Tea Set [DNT]"] = {
331764,
},
["[DNT] Summon Burdens Periodic"] = {
331768,
},
["Créer une clé"] = {
331769,
341952,
},
["Quête marquée du déviateur d’anima"] = {
331770,
331771,
},
["Diverter Weather Aura - Bastion - 1"] = {
331772,
},
["Diverter Weather Aura - Ardenweald  - 1"] = {
331773,
},
["Chevaucher le magistrat de gauche"] = {
331774,
},
["Chevaucher le magistrat de droite"] = {
331775,
},
["Arrivée du personnage-joueur devant le boss"] = {
331777,
},
["Assaut funèbre"] = {
331778,
331779,
331781,
},
["Chevaucher une aile-écorchée"] = {
331780,
},
["Convocation du deuil"] = {
331782,
331783,
331784,
331785,
331786,
331787,
331788,
331789,
331790,
331791,
345001,
},
["Ruée de l’exécuteur"] = {
331796,
331799,
331802,
},
["Convocation de la souffrance"] = {
331800,
331801,
331803,
331804,
331805,
331806,
331807,
331808,
331809,
331810,
345000,
},
["Explosion de lumière"] = {
331812,
},
["Assaut divin"] = {
331813,
331814,
331815,
331817,
},
["Vienne le prince"] = {
331816,
},
["Credit - Matyas Journal Found Credit  [DNT]"] = {
331821,
},
["Gemme-tempête tourbillonnante"] = {
331823,
331825,
},
["Rouleau compresseur"] = {
331826,
331828,
331829,
429643,
},
["Poursuivre Draven"] = {
331827,
},
["Enchaînement de sauts chassés"] = {
331830,
331831,
},
["Équilibre du Buffle"] = {
331834,
331835,
},
["Lancer de spore"] = {
331838,
},
["Lâcher le panier"] = {
331839,
},
["Focalisation d’anima"] = {
331844,
331870,
331872,
331873,
332834,
332846,
332848,
332941,
332942,
332943,
343749,
343750,
343751,
344366,
352807,
},
["Jaillissement radieux"] = {
331845,
},
["0U-AF"] = {
331846,
331847,
},
["Ping 10 (DNT)"] = {
331848,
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
["Éclosion crânienne"] = {
331865,
},
["Insigne des Faë nocturnes"] = {
331869,
},
["Toucher pestiféré"] = {
331871,
331874,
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
["Vision d’horreur"] = {
331895,
331925,
},
["Jet de bourbe"] = {
331906,
335244,
335259,
},
["[DNT] Outside Gate"] = {
331908,
},
["[DNT] Inside Gate"] = {
331912,
},
["[DNT] Trigger Conversation: Speak to Kleia 02"] = {
331914,
},
["[DNT] Trigger Conversation: Speak to Kleia 03"] = {
331915,
},
["Crochet de la mort"] = {
331916,
331917,
350557,
},
["Tome d’escrime"] = {
331921,
},
["Adjust World State: Bonus Score (JDA)"] = {
331924,
},
["Kill Credit: Might"] = {
331928,
},
["Kill Credit: Renewal"] = {
331929,
},
["Kill Credit: Power"] = {
331930,
},
["Souche résistante"] = {
331931,
331959,
334974,
390283,
1242078,
1282554,
},
["Adversaire"] = {
331934,
},
["Amalgame de vice"] = {
331936,
331938,
331940,
331941,
331943,
331944,
331945,
331946,
331947,
331948,
331949,
331950,
331951,
331952,
331953,
331954,
331955,
331956,
331957,
331958,
332085,
332086,
332087,
332088,
332089,
332090,
332091,
332092,
332093,
332094,
332095,
332096,
332097,
332098,
332099,
332100,
332101,
332102,
332103,
332104,
332105,
332106,
332107,
332108,
332109,
332110,
332111,
332112,
332113,
332114,
332115,
332116,
332117,
332118,
332119,
332120,
332122,
332123,
},
["Ambition jaillissante"] = {
331960,
332265,
},
["Courroux d’Aliothe"] = {
331961,
331964,
},
["Souhait"] = {
331972,
},
["DNT WIP"] = {
331973,
},
["Potion de soins méditative"] = {
331974,
},
["Potion de mana méditative"] = {
331978,
},
["Bonus Happiness: +10 [DNT]"] = {
331979,
},
["Theater of Pain Dungeon Intro Conversation"] = {
331981,
},
["Ping 20 (DNT)"] = {
331983,
},
["Cracheur de bile"] = {
331984,
331995,
},
["Reflection of Guilt Cosmetic Missile"] = {
331985,
},
["Chaînes de suppression"] = {
331986,
339274,
339288,
339289,
339305,
339306,
339307,
},
["[DNT] Ping Kleia 01"] = {
331987,
},
["[INTERNAL, DNT] Rage Full"] = {
331988,
},
["Theater of Pain Arena Boss Defeated Conversation"] = {
331990,
},
["[INTERNAL, DNT] Rage Empty"] = {
331991,
},
["Bombardement groupé"] = {
331992,
332150,
336231,
340051,
},
["Theater of Pain Wing Boss Defeated Conversation 01"] = {
332000,
},
["Décoction monstrueuse"] = {
332001,
332004,
},
["Dévorer les fantasmes"] = {
332002,
333527,
},
["Theater of Pain Wing Boss Defeated Conversation 02"] = {
332003,
},
["[DNT] Validated Accept Conversation"] = {
332005,
},
["Requiem de mandebrume"] = {
332077,
},
["Marche de mandebrume"] = {
332078,
},
["Ballade de mandebrume"] = {
332079,
},
["Theater of Pain Wing Boss Defeated Conversation 03"] = {
332080,
},
["Bile dissolvante"] = {
332082,
},
["Cycle d’autonettoyage"] = {
332084,
},
["Blocage sacré"] = {
332121,
},
["Horrorscape - TESTING"] = {
332131,
332132,
},
["Stèle du vice croulante"] = {
332134,
},
["Theater of Pain Warlord Boss Approach Conversation"] = {
332135,
},
["Theater of Pain Abom Boss Approach Conversation"] = {
332141,
},
["First Soulweb Conversation"] = {
332144,
},
["Second Soulweb Conversation"] = {
332146,
},
["Third Soulweb Conversation"] = {
332147,
},
["Play Sequenced Conversation"] = {
332148,
335811,
},
["Échec du combat"] = {
332152,
},
["Theater of Pain Lich Boss Approach Conversation"] = {
332154,
},
["Fils supplémentaires"] = {
332158,
},
["Faim de fantasme"] = {
332159,
},
["[DNT] Horse FX"] = {
332161,
},
["Pierre d’avidité"] = {
332163,
348768,
},
["[DNT] Platform Pet Saver"] = {
332166,
},
["Catalyseur d’anima"] = {
332173,
332174,
},
["Mordretha Cosmetic Spawn"] = {
332175,
},
["Credit: Speak with Korenth + Dance [DNT]"] = {
332176,
},
["[DNT] Death Plane P1"] = {
332178,
399503,
399506,
399508,
440442,
463732,
},
["Charge projetée"] = {
332180,
332254,
332289,
332293,
332399,
332442,
},
["Dévoration de masse"] = {
332181,
332273,
332292,
},
["[DNT] Necro Zone End Ping"] = {
332182,
},
["Effondrement structurel"] = {
332184,
332810,
332811,
332812,
332814,
332815,
332817,
},
["Dague tachée de sang"] = {
332185,
332192,
},
["Sac coassant"] = {
332186,
332611,
},
["Mort du personnage-joueur"] = {
332187,
332188,
332189,
332193,
},
["Matériel des confins de l’Exil"] = {
332194,
},
["Theater of Pain Mordretha RP Conversation"] = {
332195,
},
["Peuromones"] = {
332199,
335177,
},
["Cristal de déplacement perpétuel"] = {
332200,
},
["Éclat de téléportation fumant"] = {
332201,
332205,
348403,
},
["Modretha Cosmetic Spawn"] = {
332202,
332203,
},
["Chant et danse"] = {
332204,
},
["Fiole de corruption sanguine"] = {
332206,
332207,
},
["Cancel All Conversations"] = {
332208,
347754,
},
["Ring Visual"] = {
332209,
345617,
389796,
},
["Hurleur du val paradant"] = {
332210,
332218,
},
["Chaîne de gargon rouillée"] = {
332211,
},
["Émetteur occulte"] = {
332212,
},
["Crème hydratante pailletée"] = {
332214,
},
["Ring Credit"] = {
332215,
345618,
},
["Chaînes d’angoisse"] = {
332216,
332217,
332223,
332951,
365209,
365212,
365219,
365221,
365222,
366946,
366947,
369808,
},
["Annuler tout"] = {
332221,
355191,
355255,
355314,
364579,
431167,
448622,
},
["Cancel: Bird vehicle [DNT]"] = {
332222,
},
["Annulation de Z’rali"] = {
332226,
},
["[DNT] Ping Mevix"] = {
332227,
},
["Name Override"] = {
332229,
},
["Après la téléportation de Trancheboyau"] = {
332230,
},
["Offensive aérienne"] = {
332231,
332233,
332237,
332238,
332249,
332279,
},
["Huile essentielle"] = {
332232,
332234,
},
["Couic !"] = {
332235,
},
["Vase saisissante"] = {
332236,
},
["Invocation de Sylvar"] = {
332240,
335579,
},
["Cerf runique sombrefeuille"] = {
332243,
},
["Cerf runique d’éveilleur"] = {
332244,
},
["Cerf runique des frimas"] = {
332245,
},
["Cerf runique sombrefeuille enchanté"] = {
332246,
},
["Cerf runique d’éveilleur enchanté"] = {
332247,
},
["Cerf runique des frimas enchanté"] = {
332248,
},
["Coureur halo-de-brume"] = {
332252,
},
["Phalarden bruissenuit"] = {
332256,
},
["[DNT] Kel'Thuzad Kyrian Ping"] = {
332258,
},
["Déclencheur de saut"] = {
332270,
},
["Évaluation des faiblesses"] = {
332272,
},
["|CFFfbdd52Bonus de satisfaction|R"] = {
332276,
},
["|CFF34ccebBonus de temps|R"] = {
332277,
},
["Toile de la couvée"] = {
332282,
},
["[DNT] Ping - THales"] = {
332283,
},
["[DNT] Maw Portal"] = {
332284,
},
["Possession (DNT)"] = {
332285,
},
["Fallen Tree - Heart - Personal Phase"] = {
332287,
},
["[DNT] Maw Effect"] = {
332290,
},
["Essence dévorée"] = {
332291,
1262534,
},
["Frappes affamées"] = {
332294,
332296,
},
["Faim grandissante"] = {
332295,
367110,
1229674,
},
["Fallen Tree - Heart - Normal Phase"] = {
332298,
},
["Fallen Tree - Heart - Phase Aura"] = {
332302,
},
["Cancel Fallen Tree - Heart - Phase Aura"] = {
332303,
},
["Planeur marcheciel"] = {
332308,
342503,
},
["Bénédiction du chevauche-soleil"] = {
332309,
},
["Proximité incendiaire"] = {
332311,
341599,
341600,
},
["[DNT] Scouting Marker"] = {
332312,
},
["Assassins de la couvée"] = {
332313,
333439,
333440,
333441,
},
["Récupérer le granule de mort"] = {
332315,
},
["Moissonneur d’os"] = {
332316,
},
["Piétinement destructeur"] = {
332318,
332358,
332845,
347761,
},
["Invocation de l’esprit de marche-mort atal’ai"] = {
332319,
},
["Moisson d’os"] = {
332320,
332337,
332346,
},
["Kill Credit: Barrier"] = {
332322,
},
["In Between LightParam (Oribos to Bastion)"] = {
332323,
},
["Assister au tourment de Thrall"] = {
332324,
},
["Ping Sylvar"] = {
332325,
332555,
344065,
1282439,
},
["Sacrifice du dévoué"] = {
332329,
332699,
},
["Parade amoureuse"] = {
332341,
},
["[DNT] Speed Boost"] = {
332342,
421752,
425145,
1217502,
1241902,
1241903,
},
["L’Hallali"] = {
332344,
332345,
},
["Stabbed (DNT)"] = {
332347,
},
["Avoidance Visual"] = {
332352,
},
["Valeshrieker 10% credit [DNT]"] = {
332353,
},
["Cacophonie tonitruante"] = {
332354,
},
["CH03: Don't Need Teleporter POI Marker"] = {
332355,
},
["Valeshrieker 20% credit [DNT]"] = {
332356,
},
["Abandon Quest [DNT]"] = {
332359,
344094,
383030,
429497,
450010,
459172,
1219221,
},
["Boss Emote: Twig Snap! [DNT]"] = {
332363,
},
["Bird Tells player to cancel bird vehicle [DNT]"] = {
332364,
},
["Souffle de drake ancien"] = {
332365,
332366,
332531,
332773,
},
["Dragon de glace fantomatique"] = {
332367,
},
["Misty Forest Screen FX"] = {
332368,
},
["Ciblage furtif"] = {
332369,
},
["Dégâts furtifs"] = {
332370,
},
["Drain de mojo"] = {
332371,
},
["Détection d’anima"] = {
332377,
332383,
332392,
346205,
},
["Hors limites de l’arène, effet de repoussement"] = {
332378,
345665,
},
["Ability Callout: Malignant Spawn"] = {
332380,
332381,
332382,
},
["Ability Callout: Plague Crash"] = {
332384,
332385,
332386,
},
["Ability Callout: Slime Lunge"] = {
332389,
332391,
332395,
},
["Orbe d’anima"] = {
332390,
332393,
332402,
338938,
338952,
342651,
},
["Entoilage de dissimulation"] = {
332397,
},
["Gantelet brisé"] = {
332398,
},
["Mangeur d’âmes du gladiateur impénitent"] = {
332400,
},
["Vestige de l’espoir"] = {
332401,
},
["[DNT] Teleport Maw"] = {
332405,
},
["Chapelet profané"] = {
332407,
},
["Médaillon ailé"] = {
332409,
},
["Passage de l’entrée, effet de repoussement"] = {
332411,
},
["Explosion d’anima volatil"] = {
332412,
},
["[DNT] Sundancer Interact Cover"] = {
332418,
},
["[DNT] Ping Sundancer: One Aura"] = {
332419,
},
["[DNT] Ping Sundancer: Both Auras"] = {
332420,
},
["[DNT] Ping Sundancer: No Auras"] = {
332421,
},
["Échange zélé"] = {
332427,
},
["Le siège du pouvoir"] = {
332428,
},
["Annihilation focalisée"] = {
332430,
348757,
},
["Ailes de Baie-de-Lune"] = {
332434,
},
["In Between LightParam (Bastion to Oribos)"] = {
332438,
},
["Fondation ébranlée"] = {
332443,
332444,
345987,
345988,
},
["In Between LightParam (Oribos to Revendreth)"] = {
332445,
},
["In Between LightParam (Revendreth to Oribos)"] = {
332447,
},
["RP Scene Convo"] = {
332453,
332483,
332486,
332490,
332502,
},
["Grab Ara'lon (DNT)"] = {
332454,
},
["Tauralus dressé au combat"] = {
332455,
},
["Tauralus peste-putride"] = {
332456,
},
["Tauralus sabot-d’os"] = {
332457,
},
["Tauralus élu"] = {
332460,
},
["Écho de Drésælus"] = {
332461,
348957,
},
["Tauralus cuirassé dressé au combat"] = {
332462,
},
["Tauralus peste-putride cuirassé"] = {
332464,
},
["Tauralus sabot-d’os cuirassé"] = {
332466,
},
["Tauralus élu cuirassé"] = {
332467,
},
["Entailles circulaires"] = {
332473,
332499,
332503,
332752,
332768,
332771,
},
["Énergie chancreuse"] = {
332474,
},
["Téléportation vers Orgrimmar (Oribos)"] = {
332475,
1282337,
},
["Ping Theotar"] = {
332476,
},
["Défenses-de-sang cloquéchine"] = {
332478,
},
["Tripépine"] = {
332480,
},
["Saut de nuage"] = {
332481,
338298,
},
["Céphalochère de l’Ostéoclaste"] = {
332482,
},
["Défenses-de-sang macabre"] = {
332484,
},
["Horn Fall (DNT)"] = {
332485,
332488,
},
["Téléportation vers Hurlevent (Oribos)"] = {
332487,
},
["Hold the Horn (DNT)"] = {
332491,
},
["Appel de l’Hallali"] = {
332492,
337361,
345110,
345119,
347742,
},
["Holding Chalices [DNT]"] = {
332493,
},
["Faim d’anima"] = {
332497,
},
["Consommer l’anima"] = {
332498,
},
["Claque-nageoire"] = {
332500,
},
["Dans les vapes"] = {
332501,
},
["Calibrage en cours"] = {
332509,
},
["[DNT] Soothe Spell Override"] = {
332511,
},
["Voir Invisibilité de quête 5"] = {
332512,
},
["Appel à l’action de Bron"] = {
332514,
333950,
333961,
334048,
358136,
359384,
},
["[DNT] Success State Aura"] = {
332515,
},
["Armure de centurion en anima"] = {
332516,
},
["Territoire de la mort"] = {
332517,
332523,
335180,
348761,
},
["[DNT] Push Mount to Taplist"] = {
332518,
},
["Grand saut de nuage"] = {
332522,
338301,
},
["Récupération d’artéfacts"] = {
332524,
},
["Canon d’anima"] = {
332525,
356100,
},
["Trait revitalisant"] = {
332526,
},
["Maintain: Featherlight [DNT]"] = {
332527,
},
["Summon: Featherlight [DNT]"] = {
332528,
},
["Cancel: Featherlight [DNT]"] = {
332529,
},
["Empaqueter la grenouille"] = {
332530,
},
["Robustesse infinie"] = {
332532,
},
["Encensoir forgé d’âmes"] = {
332534,
332536,
},
["Rênes touchées par les âmes"] = {
332539,
},
["Écrit d’ordre antique"] = {
332540,
},
["Essence radieuse"] = {
332541,
},
["Moraillon en acier d’âme"] = {
332542,
},
["Réserve entropique"] = {
332543,
350242,
},
["Anneau de délivrance"] = {
332545,
},
["Animation d’arme"] = {
332546,
332547,
},
["Bile nécromantique"] = {
332548,
},
["Emote de boss - mécanique JcJ"] = {
332549,
},
["Toucher spirituel"] = {
332550,
},
["Hurl Spear 01 (DNT)"] = {
332553,
332554,
},
["Descente de la monture et mise à jour des interactions"] = {
332556,
},
["Infliction d’agonie"] = {
332560,
},
["Stèles du vice"] = {
332563,
},
["Patrol [DNT]"] = {
332564,
},
["Patrol: Proc [DNT]"] = {
332565,
},
["Lance immobilisante"] = {
332568,
332569,
},
["Robe de liche"] = {
332573,
},
["Sérum de croissance osseuse"] = {
332578,
332580,
},
["Mark of Humiliity / Knowledge: Quest Accept Conversation"] = {
332583,
},
["Lame insatiable"] = {
332584,
377637,
},
["Credit: Talk to Te'zan [DNT]"] = {
332586,
},
["Rituel stygien"] = {
332591,
353760,
},
["Théorie de la justice"] = {
332592,
},
["[DNT] Kill Them All Ping"] = {
332593,
},
["Transformation en phalarden"] = {
332595,
332596,
},
["Sinstone Stories [DNT]"] = {
332597,
},
["Brise régénérante"] = {
332599,
},
["Exterminateur"] = {
332603,
332609,
},
["Credit Trigger Visual"] = {
332604,
},
["Clairvoyance pénétrante"] = {
332610,
},
["Nuage allergène"] = {
332613,
},
["Afflux pestilentiel"] = {
332614,
332615,
332616,
332617,
348159,
},
["Souffrance destructrice"] = {
332619,
332620,
332621,
332626,
333223,
339148,
},
["Tribut meurtrier"] = {
332627,
},
["Fronde de traqueur"] = {
332628,
},
["Coup fatal à une main"] = {
332631,
},
["Elevator Hook Visual"] = {
332632,
},
["Suspension au crochet à viande - sauveur de familier"] = {
332633,
},
["Suspension au crochet à viande"] = {
332634,
},
["Abandon du crochet à viande"] = {
332637,
},
["Abandon du crochet à viande - charge bondissante"] = {
332638,
},
["Rentrer au bercail"] = {
332639,
365638,
},
["Lumière du crochet à viande"] = {
332641,
},
["Poussière de rêve"] = {
332642,
},
["Tentation de masse"] = {
332643,
337587,
},
["Glide Home Trigger Visual"] = {
332644,
},
["Sortilèges de givrefeu"] = {
332651,
},
["Sortilège de givre"] = {
332652,
332653,
},
["Sortilège de flammes"] = {
332654,
332655,
},
["Mâchonnage"] = {
332656,
335863,
},
["Crachat de la chimère"] = {
332657,
332658,
332659,
338933,
},
["Annuler le ciblage d’Éclair de braise"] = {
332663,
},
["Abandon du crochet à viande - annuler le sauveur de familier"] = {
332667,
},
["Glorieux combat"] = {
332670,
},
["Ping Storage Warden"] = {
332677,
},
["Approche du boss"] = {
332680,
},
["Cosmetic Draw Back In"] = {
332681,
},
["Porte-Peste"] = {
332685,
332688,
352135,
352136,
390175,
390178,
},
["Fardeau de pénitence"] = {
332686,
},
["Bandeau de défunt camarade"] = {
332691,
},
["Trap Armed [DNT]"] = {
332702,
},
["Rune Trap [DNT]"] = {
332704,
332709,
332711,
339383,
339384,
},
["[DNT] Absorb Power"] = {
332713,
332730,
},
["Force cinétique"] = {
332716,
},
["Entaille de désavoué"] = {
332717,
},
["Slime Visual"] = {
332718,
},
["Credit: Talk to Moonberry [DNT]"] = {
332719,
333043,
},
["Déflagration maléfique"] = {
332720,
332727,
332729,
332745,
332750,
},
["Top Barrier Visual"] = {
332721,
345060,
},
["Limite atteinte"] = {
332722,
},
["Bottom Barrier Visual"] = {
332726,
345061,
354135,
},
["Crasse débilitante"] = {
332731,
},
["Attiser la vengeance"] = {
332733,
332738,
332741,
332765,
},
["Lentille de Ravassombre"] = {
332739,
},
["Abom Trash Missile Gauntlet Target Aura"] = {
332743,
},
["Infection !"] = {
332748,
344401,
},
["Interact (Summon Wicklick) [DNT]"] = {
332751,
},
["Supériorité tactique"] = {
332753,
332922,
332926,
},
["Corps indestructible"] = {
332755,
},
["Chef d’expédition"] = {
332756,
332862,
},
["Kaal Stone Phase End Conversation"] = {
332757,
},
["Reverse Cast Ride: Waiter [DNT]"] = {
332759,
},
["Cosmetic Can't Heal Kael'thas Shader"] = {
332760,
},
["Explosion de décimation"] = {
332761,
332763,
332774,
},
["Talisman gravé de Vide"] = {
332762,
332764,
},
["Teleport: Waiter Vehicle [DNT]"] = {
332767,
},
["Harmonie arcanique"] = {
332769,
332777,
384455,
1244328,
},
["Grand nettoyage"] = {
332770,
342989,
342990,
343578,
},
["Ombre en bouteille"] = {
332775,
332784,
411901,
411902,
411903,
411904,
},
["Teleport Cheat (DNT)"] = {
332779,
337452,
},
["Téléportation initiale"] = {
332780,
332781,
},
["[DNT] Event Incrementer"] = {
332782,
332822,
},
["Servir du gâteau"] = {
332783,
},
["Preuve de pureté"] = {
332785,
},
["Trigger NPCs (DNT)"] = {
332786,
},
["Charge du sanglier"] = {
332788,
},
["Soif"] = {
332789,
441408,
},
["Holding Bastion Bottle [DNT]"] = {
332791,
},
["Finesse fatale"] = {
332793,
332794,
332795,
332796,
332797,
},
["Balise de sang"] = {
332799,
332802,
},
["Visière de Pendrake"] = {
332800,
332801,
},
["Martelet de jugement véritable"] = {
332803,
},
["Jugé digne"] = {
332805,
},
["Écusson du parangon fou"] = {
332806,
},
["Plume cœur-algide"] = {
332807,
333107,
},
["Égide brisée de Pendrake"] = {
332808,
},
["Escort (DNT)"] = {
332809,
333329,
},
["[DNT] Visual State"] = {
332816,
},
["Servir des boissons"] = {
332818,
345368,
345370,
},
["Theater of Pain End of Dungeon RP Conversation"] = {
332819,
},
["Service diligent"] = {
332821,
},
["Aura de la salle de la margrave"] = {
332823,
},
["Absorption des impuretés"] = {
332824,
},
["Récupération de l’Hallali"] = {
332825,
},
["Frappes impitoyables"] = {
332833,
332835,
373923,
},
["Conversation: Stew [DNT]"] = {
332837,
},
["Interrogating [DNT]"] = {
332840,
},
["Conversation: Boxty [DNT]"] = {
332843,
},
["Reflet : Ravage"] = {
332849,
333210,
},
["Invocation de morceaux gélatineux"] = {
332854,
332858,
339212,
339220,
},
["Arène de Trancheboyau"] = {
332859,
},
["Protection de Ravassombre"] = {
332861,
},
["Moissonné"] = {
332867,
343187,
},
["Faille de trappe"] = {
332868,
332875,
332878,
332893,
},
["Artéfact luminescent"] = {
332874,
},
["Emprise mentale"] = {
332877,
},
["Sacoche de poussière d’âme"] = {
332880,
},
["Stage 2 [DNT]"] = {
332881,
},
["Aile de l’effroi horrible"] = {
332882,
},
["Annuler le ciblage de Fustigation supérieure"] = {
332885,
},
["Credit: Talk to Moonberry again after RTC [DNT]"] = {
332886,
},
["Tas de cendres fumantes"] = {
332887,
332896,
},
["Fureur du moissonneur"] = {
332888,
332890,
332891,
},
["Réceptacle d’âme vide"] = {
332897,
},
["Miroir"] = {
332898,
420179,
},
["Close [DNT]"] = {
332901,
},
["Hurleuse des remparts"] = {
332903,
},
["Aile de l’effroi du moissonneur"] = {
332904,
},
["Volant du marais des Affres"] = {
332905,
},
["Ping - Stage 1 [DNT]"] = {
332906,
},
["Amas de racines flétries"] = {
332907,
},
["PH Devourer Mite (Green)"] = {
332908,
},
["Conversation: Draven Approaches"] = {
332914,
},
["Conversing [DNT]"] = {
332916,
},
["Gargon de l’inquisition"] = {
332923,
},
["Tisonnier teinté de sang"] = {
332924,
},
["Gargon de Tombe-Vice"] = {
332927,
},
["Siphon tempétueux"] = {
332928,
332929,
332934,
384187,
384265,
384267,
},
["Gargon des cryptes"] = {
332932,
},
["Doing Ritual (DNT)"] = {
332933,
},
["Center Barrier Visual"] = {
332935,
},
["Victory Trigger Visual"] = {
332938,
},
["Marque de conquête fracassante"] = {
332939,
332940,
},
["Fin de téléportation"] = {
332945,
},
["Broche de Pendrake"] = {
332947,
332948,
},
["Gargon de bataille de Désir"] = {
332949,
},
["Fire Proc (DNT)"] = {
332950,
},
["Morsure de Mâche-Moelle"] = {
332955,
},
["Zappeur corporel"] = {
332958,
},
["Glow (DNT)"] = {
332959,
332994,
},
["Zap corporel"] = {
332960,
332983,
},
["Périmètre respecté"] = {
332961,
},
["Cavaliers, à l’attaque !"] = {
332962,
332971,
332972,
},
["[DNT] Despawn Boss Memory"] = {
332964,
},
["Éclats fracassants"] = {
332965,
371005,
371007,
371021,
},
["Faille de trappe - aucune action"] = {
332970,
},
["Ping Ara'lon"] = {
332973,
},
["Drust tué"] = {
332974,
},
["[DNT] Marileth Flashback RP"] = {
332975,
},
["[DNT] Miso Flashback RP"] = {
332976,
},
["[DNT] Set World State: Boss 1"] = {
332977,
},
["[DNT] Icecrown Teleporter Visual"] = {
332978,
},
["Lance de lien"] = {
332981,
332985,
332990,
337770,
338336,
372561,
372583,
372605,
373540,
373541,
383774,
395540,
},
["Peste paralysante"] = {
332984,
},
["Dreamweaver Knocked Back (DNT)"] = {
332987,
},
["Poussière dissolvante"] = {
332993,
},
["Nightmares (DNT)"] = {
332996,
332999,
},
["[DNT] Teleport: Icecrown Lower"] = {
332997,
},
["Summon: Attacker [DNT]"] = {
332998,
},
["Dissolution d’aspirant"] = {
333001,
},
["Marque grossière"] = {
333002,
},
["Drapeau de faction"] = {
333004,
342843,
},
["Summon: Poison [DNT]"] = {
333005,
},
["Poison soporifique"] = {
333009,
},
["Poison sauvage"] = {
333010,
409651,
},
["Rune du garde-lame"] = {
333011,
333192,
333240,
},
["Libération de poison"] = {
333015,
},
["Aura de Stradama"] = {
333016,
},
["[DNT] Ping Units to Despawn"] = {
333019,
},
["Gargon de bataille en pierre tombale"] = {
333021,
},
["Emprisonnement de Jaina"] = {
333022,
},
["Gargon de bataille Silessa"] = {
333023,
},
["Idole des âmes perdues"] = {
333024,
},
["Goinfre loyal"] = {
333027,
},
["Protège-mains maudits"] = {
333029,
333037,
},
["Incantation enfiévrée"] = {
333030,
333049,
383810,
383811,
},
["Spores curatives"] = {
333032,
1246010,
1256523,
},
["Œil de verre de perfection"] = {
333038,
},
["Crispins incassables"] = {
333041,
},
["Explosion perpétuelle confinée"] = {
333042,
356259,
364938,
},
["Tenir la cuve d’anima"] = {
333044,
},
["Preuve d’humilité"] = {
333045,
},
["Faille de trappe - chute amortie"] = {
333046,
},
["Summon: Ysera Escort Cradle [DNT]"] = {
333050,
333053,
},
["Cancel: spirit cradle [DNT]"] = {
333056,
},
["Allonge de Xandria"] = {
333059,
333062,
333065,
333092,
},
["Preuve de courage"] = {
333063,
},
["Téléportation du cadavre du guerrier (boss)"] = {
333064,
},
["Chasseur de runes"] = {
333067,
},
["Preuve de sagesse"] = {
333068,
},
["Preuve de loyauté"] = {
333070,
334070,
},
["Assaut cœur-algide"] = {
333071,
333072,
333088,
},
["Téléportation du cadavre du démoniste (boss)"] = {
333073,
},
["Téléportation du cadavre du mage (boss)"] = {
333075,
},
["Aura de lien"] = {
333077,
},
["Anima Crystal [DNT]"] = {
333079,
},
["Enchantement d’arme runique"] = {
333080,
},
["[DNT] Ping Shade: Low Health"] = {
333082,
333086,
},
["Lance des ténèbres"] = {
333090,
333091,
},
["Cristal de confinement instable"] = {
333093,
},
["Cérémonie du médaillon"] = {
333094,
333205,
333749,
334384,
},
["Tempête-de-feu"] = {
333097,
333100,
368847,
369372,
369374,
375700,
375701,
},
["Tous ensemble"] = {
333104,
},
["Holding Ooze [DNT]"] = {
333106,
},
["Formality: -5 [DNT]"] = {
333112,
},
["Aube et crépuscule"] = {
333121,
337746,
385125,
409436,
409439,
409441,
},
["Bénédiction du crépuscule"] = {
333123,
337757,
385126,
443482,
458879,
470592,
1241945,
},
["Chancrepierre"] = {
333124,
},
["Scène de la cage"] = {
333125,
333126,
333127,
333128,
333129,
333130,
333131,
333132,
333133,
333134,
333135,
},
["Trap Door RP  Necromancer Cosmetics"] = {
333138,
},
["Téléportation des personnages-joueurs au centre"] = {
333139,
},
["Cosmetic - Slime Party Hat and Cake"] = {
333140,
},
["Ping Dreamweaver (DNT)"] = {
333142,
},
["Fungus: Quest Complete [DNT]"] = {
333143,
},
["Création d’essence"] = {
333144,
333147,
333149,
},
["Annuler le ciblage de Frappes rapides"] = {
333150,
},
["Cosmetic - Necromancer Party Hat"] = {
333151,
},
["Dreamweaver Convo (DNT)"] = {
333152,
345388,
},
["Dreamweaver Ping (DNT)"] = {
333154,
},
["Arena Floor Client Scene"] = {
333156,
},
["Substance instable"] = {
333157,
333162,
333173,
},
["Sinister Reflection (Disarm While Hidden) [DNT]"] = {
333165,
},
["Épreuve de pureté"] = {
333168,
},
["Enduit instable"] = {
333178,
333252,
343627,
},
["[DNT] Send Event: Reward Collected"] = {
333180,
},
["Effets de lumière : entrée"] = {
333183,
},
["Voile de Faë"] = {
333184,
333487,
344012,
},
["Serving Platter [DNT]"] = {
333185,
},
["Aura de test"] = {
333187,
423784,
},
["Tenir le récipient"] = {
333191,
},
["Interface d’aura + chronomètre"] = {
333193,
},
["Cancel Interface Aura + Timer"] = {
333194,
},
["[DNT] Jump"] = {
333197,
448075,
1215853,
1219646,
1220491,
1287597,
1300804,
1313137,
1313760,
1313964,
1314191,
1319274,
},
["[DNT] Set World State: Win Encounter"] = {
333198,
},
["Soulèvement nécrotique"] = {
333199,
333216,
1306112,
1306114,
1306115,
1306117,
1306205,
},
["[DNT] Leave Encounter"] = {
333200,
347051,
347052,
347057,
},
["Forge Permission Slip [DNT]"] = {
333202,
},
["Champyro"] = {
333203,
333204,
},
["[DNT] POI Condition"] = {
333208,
},
["Souliers du héraut"] = {
333209,
333780,
333907,
333916,
335836,
345406,
},
["Affronter les souvenirs"] = {
333211,
333274,
333275,
333277,
333278,
333279,
333280,
333282,
333283,
},
["Charme de robustesse"] = {
333220,
333226,
337260,
},
["Retirer les impuretés"] = {
333224,
},
["Rage sans fin"] = {
333227,
355297,
356490,
356492,
},
["Grashaal Stone Phase End Conversation"] = {
333228,
},
["Trident d’écho profond"] = {
333230,
336818,
337204,
345409,
},
["Mort incendiaire"] = {
333231,
333292,
},
["Activer les liens"] = {
333232,
},
["[DNT] Summon Impurity"] = {
333233,
},
["Ruée transperçante"] = {
333234,
333235,
342589,
342590,
},
["Résidu émotionnel"] = {
333239,
},
["Crise de colère noire"] = {
333241,
333242,
449339,
},
["Saccageur"] = {
333243,
333250,
333641,
333643,
333673,
333680,
},
["Barrage des transcendés"] = {
333244,
333307,
333318,
361276,
},
["Ride Random Dancer Vehicle [DNT]"] = {
333245,
},
["Invocation de coursier du vent"] = {
333254,
398238,
403029,
},
["Aggro [DNT]"] = {
333257,
},
["Hache de jet maldraxxi"] = {
333259,
333260,
333272,
333273,
},
["Apprentissage de plan"] = {
333263,
333378,
333380,
333383,
335616,
335623,
},
["Artisanat : Trident d’écho profond"] = {
333265,
},
["Artisanat : Charme de robustesse"] = {
333266,
},
["Smoke [DNT]"] = {
333267,
414632,
1292091,
1303985,
},
["Smoke (Ground) [DNT]"] = {
333268,
},
["Interact (Send Event) - House Briarbane [DNT]"] = {
333269,
},
["Playing Lute [DNT]"] = {
333271,
},
["Charge hystérique"] = {
333276,
},
["Souvenirs renforcés"] = {
333284,
344953,
},
["Souvenirs rapides"] = {
333285,
},
["Souvenirs prescients"] = {
333286,
343181,
},
["Playing Violin [DNT]"] = {
333291,
},
["Vents de mort"] = {
333294,
333297,
},
["Bone Spear Cosmetic"] = {
333295,
335299,
},
["Malédiction de désolation"] = {
333299,
333300,
333301,
},
["Sens affûtés"] = {
333302,
434734,
440798,
441951,
},
["[DNT] Collect Rune of Banded Strength"] = {
333303,
},
["Activate Stage Element [DNT]"] = {
333310,
},
["Fiole de substance instable"] = {
333311,
333379,
},
["Bénédiction du roi-soleil"] = {
333313,
333314,
333315,
383882,
383886,
},
["Transform: Soul [DNT]"] = {
333316,
},
["Trajectoire de taxi 1 à 2 - droite"] = {
333317,
},
["Flamme d’Agthia"] = {
333320,
333363,
333364,
333365,
},
["Quest Complete: Flute [DNT]"] = {
333321,
},
["Quest Complete: Violin [DNT]"] = {
333323,
},
["Quest Complete: Lute [DNT]"] = {
333326,
},
["Aubier corrompu"] = {
333327,
},
["Fragments d’os fossilisés"] = {
333334,
333337,
},
["Bâtonnet élémentaire fendu"] = {
333339,
333340,
},
["Coffre résonnant"] = {
333341,
333342,
333343,
333345,
333346,
333347,
333650,
333651,
333652,
333653,
333654,
},
["Sablier de poussière d’âme"] = {
333344,
},
["Feuille cristalline"] = {
333348,
},
["Tige épineuse sanglante"] = {
333349,
},
["Désarçonner"] = {
333350,
},
["Esprit courageux"] = {
333351,
},
["Graines de croissance luxuriante"] = {
333352,
356218,
358945,
},
["Gantelet taché de sang"] = {
333355,
},
["Conduction élémentaire"] = {
333357,
356250,
364734,
390388,
390393,
1262845,
},
["Ensorcellement ténébreux"] = {
333358,
},
["Safety Net (DNT)"] = {
333361,
},
["Fiole de givreliche"] = {
333362,
344618,
345411,
},
["Cœur élémentaire cristallisé"] = {
333366,
333371,
333375,
},
["Déguisement de la maison Irebrande"] = {
333367,
333369,
333370,
},
["Canalisation drust"] = {
333368,
},
["Flasque de sérénité"] = {
333372,
344884,
344918,
345413,
},
["Égide forgée par l’esprit"] = {
333374,
343950,
343972,
344013,
345410,
},
["Marque pernicieuse"] = {
333377,
},
["[DNT] Encounter Complete Ping"] = {
333381,
},
["[DNT] Quest Credit to Tap List"] = {
333382,
334120,
},
["Accumulateur toxique"] = {
333388,
},
["Manger !"] = {
333392,
342746,
},
["9.0 Porte une armure de Maldraxxus"] = {
333395,
},
["Conversation: Decline Transformation [DNT]"] = {
333404,
},
["Sosie de Zéna"] = {
333405,
},
["Summon Iven [DNT]"] = {
333408,
},
["Teleport: Iven Vehicle [DNT]"] = {
333409,
},
["Cours de danse"] = {
333410,
},
["Reverse Cast: Iven Ride [DNT]"] = {
333411,
},
["Explosion d’arrogance"] = {
333427,
},
["Levée du tribut"] = {
333435,
333436,
},
["Tuer un personnage-joueur"] = {
333446,
333447,
333448,
},
["Lich Wing Taxi Cosmetic"] = {
333451,
},
["Cancel Lich Wing Taxi Cosmetic and Pacify"] = {
333452,
},
["Taxi Path 1 to 2 Right - Return"] = {
333453,
},
["Trajectoire de taxi 1 à 2 - gauche"] = {
333454,
},
["Taxi Path 1 to 2  Left - Return"] = {
333455,
},
["Taxi Path - 2 Right to 3"] = {
333456,
},
["Taxi Path - 2 Right to 3 - Return"] = {
333457,
},
["Taxi Path - 2 Left to 3"] = {
333458,
},
["Taxi Path - 2 Left to 3 - Return"] = {
333459,
},
["Taxi Path - 3 to 4 Left"] = {
333460,
},
["Taxi Path - 3 to 4 Left - Return"] = {
333461,
},
["Taxi Path - 3 to 4 Right"] = {
333462,
},
["Taxi Path - 3 to 4 Right - Return"] = {
333463,
},
["Taxi Path - 4 Left to 5"] = {
333464,
},
["Taxi Path - 4 Left to 5 - Return"] = {
333465,
},
["Taxi Path - 4 Right to 5"] = {
333466,
},
["Taxi Path - 4 Right to 5 - Return"] = {
333467,
},
["Taxi Path - 5 to 6"] = {
333468,
333826,
},
["Taxi Path - 5 to 6 - Return"] = {
333469,
},
["Couronne du fossoyeur"] = {
333471,
},
["Examiner le corps"] = {
333473,
333474,
333475,
333894,
433842,
444751,
},
["Étripailles"] = {
333477,
333478,
},
["Crachat septique"] = {
333479,
},
["Contrat brûlé par le gangrefeu"] = {
333480,
},
["Sens aux aguets"] = {
333490,
},
["Ara’lon"] = {
333491,
334451,
},
["Ichor nécrotique"] = {
333492,
},
["Interaction (invocation d’un tauralus paré au combat)"] = {
333494,
},
["Allumeur gangrené"] = {
333496,
333497,
},
["Pollen de rose de l’effroi"] = {
333498,
333542,
333597,
},
["Invocation de Ta’lani"] = {
333499,
},
["Pouvoir de voleur"] = {
333500,
},
["Bourse de cendres d’âme"] = {
333501,
},
["Anneau spectral glissant"] = {
333502,
},
["Premiers pas"] = {
333503,
333504,
},
["Pique déchirante"] = {
333505,
},
["Lien de chaîne incessant"] = {
333506,
333507,
},
["Dernière lame"] = {
333508,
},
["Parchemin de mise en garde"] = {
333509,
},
["Graisse de stabilité"] = {
333510,
},
["Poussière ombreuse revigorante"] = {
333511,
340080,
382523,
},
["Géodes d’onyx agitées"] = {
333512,
},
["Générateur I"] = {
333513,
333514,
},
["Skip to Tribute [DNT]"] = {
333515,
},
["Problem 1: Losing Control [DNT]"] = {
333516,
},
["Problem 2: Losing Confidence [DNT]"] = {
333517,
},
["Problem 3: Confused [DNT]"] = {
333518,
},
["Guider Iven"] = {
333519,
},
["Encourager Iven"] = {
333520,
},
["Conseiller Iven"] = {
333521,
},
["Mener la danse"] = {
333522,
},
["Canalisation de monstre drust"] = {
333525,
},
["Huile d’onction"] = {
333530,
},
["Javelot perce-cœur"] = {
333533,
339375,
339378,
339510,
},
["Fontaine de jouvence"] = {
333535,
},
["Ping Corpsehound"] = {
333536,
},
["Frappes d’opportunité"] = {
333537,
333540,
333541,
342055,
},
["Theater of Pain Storm Visual"] = {
333538,
},
["Bump Random Dancer [DNT]"] = {
333539,
},
["Catalyseur de création"] = {
333545,
359534,
368843,
368966,
368967,
368968,
},
["Balise résonante de magistrat"] = {
333546,
},
["Cristal cherche-âme"] = {
333547,
},
["Clé de chutecendre"] = {
333548,
},
["Garde de l’humilité"] = {
333549,
336663,
},
["Appât 10"] = {
333550,
},
["Ping Self - At Vehicle Delivery (DNT)"] = {
333551,
336656,
},
["Souffle du Cœur-Algide"] = {
333553,
},
["Plume de dragon"] = {
333554,
},
["[DNT] Ping Nearby Memory"] = {
333555,
},
["[DNT] Small Memories Trigger"] = {
333556,
},
["Ping - Stage 5 [DNT]"] = {
333557,
},
["[DNT] Transform Ping"] = {
333559,
},
["Voie de la cupidité"] = {
333560,
333563,
333564,
347319,
},
["Vrilles cauchemardesques"] = {
333561,
333608,
},
["[DNT] Jump Charge Dest"] = {
333562,
},
["Jouette"] = {
333570,
420164,
1256770,
},
["Announce Conversation"] = {
333573,
333574,
333576,
},
["Échos de Mort’regar"] = {
333575,
},
["Event Ends Conversation"] = {
333577,
333578,
333586,
333587,
333588,
333589,
},
["Puissance des étages supérieurs"] = {
333579,
},
["Vicéquitation !"] = {
333580,
},
["Nœud coulant frémissant"] = {
333585,
},
["Enclume du brise-orgueil"] = {
333598,
333599,
},
["[DNT] Ping: Darion Exit Portal"] = {
333603,
},
["Rituel d’os"] = {
333604,
333613,
},
["[DNT] Teleport: Acherus"] = {
333607,
},
["[DNT] Summon Death Gate"] = {
333609,
},
["[DNT] Ping Rift"] = {
333611,
334379,
},
["[DNT] Shadow Teleport Effect"] = {
333617,
},
["Distillation du vice"] = {
333620,
333621,
},
["Déguisement de possédé"] = {
333625,
339295,
},
["Déchirure osseuse"] = {
333630,
},
["Échos torturés"] = {
333631,
333632,
333633,
333634,
333637,
},
["[DNT] Final Harvest Eligible"] = {
333636,
333639,
},
["[DNT] Final Harvest Ping"] = {
333638,
},
["Mordretha Cosmetics"] = {
333640,
},
["Oribos - Portal to Zones - Ardenweald - TEMP"] = {
333646,
},
["Scenario End [DNT]"] = {
333647,
333649,
},
["Water Sphere (Large) [DNT]"] = {
333655,
},
["TEST - Optional Reagent Messaging (DNT)"] = {
333656,
333658,
333659,
333660,
},
["Kill Credit: Autumnal Rise Investigated"] = {
333662,
},
["Despawn Bunny Clones [DNT]"] = {
333663,
},
["Fureur de Théotar"] = {
333666,
},
["Animations : vol -> nage (vive-pierre)"] = {
333667,
},
["Suspicion grandissante"] = {
333668,
},
["Despawn All Bunny Clones [DNT]"] = {
333671,
},
["Saut de l’Antre à Revendreth"] = {
333674,
},
["Saut de l’Antre jusqu’en Revendreth"] = {
333675,
},
["Collision !"] = {
333679,
333682,
333687,
},
["Tiercé gagnant"] = {
333683,
333685,
333686,
},
["Bave de gorm"] = {
333684,
},
["Supprimer le tas"] = {
333691,
333884,
},
["Bulle fragile"] = {
333692,
403077,
},
["[DNT] Scroll 01"] = {
333694,
},
["[DNT] Scroll 02"] = {
333695,
},
["[DNT] Scroll 03"] = {
333696,
},
["[DNT] Scroll 04"] = {
333697,
},
["[DNT] Scroll 05"] = {
333698,
},
["[DNT] Scroll 06"] = {
333699,
},
["Diving Plank [DNT]"] = {
333700,
333702,
333970,
},
["[DNT] Send Event: Spawn Echo"] = {
333701,
},
["Interact (Summon Gorm) [DNT]"] = {
333704,
},
["Teleport: Gorm Vehicle [DNT]"] = {
333705,
},
["Reverse Cast Ride: Gorm [DNT]"] = {
333707,
},
["Corruption de l’âme"] = {
333708,
340517,
474013,
},
["Morsure décrépie"] = {
333711,
},
["Despawn Upset House Briarbane [DNT]"] = {
333715,
},
["Explosion pernicieuse"] = {
333716,
},
["Suite de Sombrelune : Quiétude"] = {
333721,
},
["Ride Balthazar (DNT)"] = {
333727,
},
["Frappe-d’os"] = {
333728,
},
["Garde-troll"] = {
333729,
},
["Téléportation vers Tirna Vaal"] = {
333730,
},
["Quiétude sereine"] = {
333732,
},
["Toile de quiétude"] = {
333734,
},
["Arrow Pointing [DNT]"] = {
333738,
333754,
},
["Animation d’étourdissement"] = {
333741,
},
["Shared Ping 1 [DNT]"] = {
333744,
},
["Barrel Piles [DNT]"] = {
333746,
},
["Shared Ping 2 [DNT]"] = {
333750,
},
["Burrowing [DNT]"] = {
333752,
},
["Escape Tunnel [DNT]"] = {
333753,
},
["Shared Ping 3 [DNT]"] = {
333758,
},
["Tablier en cuir"] = {
333759,
333760,
},
["Bola de chasse"] = {
333761,
},
["Fiole de poison invisible"] = {
333763,
333764,
345373,
},
["Charges de diversion"] = {
333765,
333766,
333767,
348267,
},
["Bibelot macabre"] = {
333771,
333772,
},
["Disparition de clone personnel"] = {
333776,
},
["[DNT] Placeholder: Dusty Burrows"] = {
333778,
},
["Regard humble"] = {
333779,
},
["[DNT] Send Event: Turn in Tome"] = {
333781,
},
["[DNT] Soul Snack"] = {
333782,
333784,
},
["Galons gansés de tendons"] = {
333786,
},
["Jeune araignée empourprée"] = {
333794,
},
["Ragelin"] = {
333795,
},
["Rejeton de Lumière lié"] = {
333796,
346419,
},
["Tome animé"] = {
333797,
},
["Temps de recharge de Souche brûlante/Injection de gelée"] = {
333798,
},
["Tourbelin primordial"] = {
333799,
},
["Âme affligée"] = {
333800,
409475,
409489,
1306913,
},
["Émotion brute"] = {
333802,
},
["Démon de pierre pris au piège"] = {
333803,
},
["Messager de la cour"] = {
333804,
},
["Époussetage"] = {
333810,
},
["Pollen de l’effroi"] = {
333811,
343889,
},
["Dal"] = {
333819,
},
["Tome ancien"] = {
333821,
},
["Chevaucher Balthazar"] = {
333824,
},
["Ping Delivery Trigger Bunny (DNT)"] = {
333825,
},
["Invocation de fongeur"] = {
333828,
},
["Fongeur"] = {
333829,
},
["Fongicien furieux"] = {
333831,
},
["Fongeur allié"] = {
333833,
},
["Récolte généreuse"] = {
333842,
333844,
},
["Coup déséquilibrant"] = {
333845,
},
["Encre rouge"] = {
333846,
333847,
},
["Production de gras de gorm"] = {
333848,
},
["Chardonnier"] = {
333851,
333853,
},
["Récolte de pollen"] = {
333852,
417845,
},
["Excroissance agrippante"] = {
333854,
347313,
},
["Déverrouiller le plafond des familiers"] = {
333855,
},
["Pennon repoussant"] = {
333858,
333860,
350605,
},
["[DNT] Drag Soul"] = {
333859,
},
["Lame à ricochets"] = {
333861,
},
["[DNT] Carry Treasure"] = {
333862,
},
["Jeune aile de l’effroi sombre"] = {
333863,
},
["Jeune aile de l’effroi cramoisi"] = {
333865,
},
["Système de téléportation - accès à distance"] = {
333866,
},
["Système de téléportation - sort de suivi"] = {
333867,
},
["Jeune aile de l’effroi violet"] = {
333868,
},
["Système de téléportation à distance"] = {
333873,
333886,
},
["Balise élyséenne"] = {
333876,
333877,
},
["[DNT] Summon Chest"] = {
333880,
334123,
366725,
411166,
411704,
411728,
},
["[DNT] Flag Quest: Tap List"] = {
333881,
},
["Suite de Sombrelune : Putrescence"] = {
333885,
},
["Area Trigger [DNT]"] = {
333888,
399280,
1223714,
1237254,
1248102,
},
["Filet vorkaï"] = {
333890,
351876,
},
["Fétiche haineux"] = {
333891,
333892,
},
["Élixir faë surpuissant"] = {
333893,
},
["Réseau de téléportation - rang 1"] = {
333896,
},
["Vile sécrétion"] = {
333897,
},
["Réseau de téléportation - rang 2"] = {
333898,
},
["Réseau de téléportation - rang 3"] = {
333899,
},
["Dusty Burrows - Cave 1 - Phase Enter"] = {
333900,
},
["Dusty Burrows - Cave 1 - Phase Leave"] = {
333901,
},
["Âme désagrégée"] = {
333903,
333905,
333906,
333928,
334915,
},
["Épreuve de loyauté"] = {
333909,
},
["Fer à marquer"] = {
333911,
},
["Flamme de dévotion"] = {
333912,
333959,
},
["Lacération pernicieuse"] = {
333913,
},
["Essence ténébreuse"] = {
333917,
333926,
},
["Bénédiction de loyauté"] = {
333918,
333922,
333924,
},
["Lampe faë"] = {
333923,
},
["Catalyseur de luxuriance"] = {
333927,
},
["Mâchoire élémentaire"] = {
333931,
},
["Flopping [DNT]"] = {
333933,
},
["Marteau de la genèse"] = {
333935,
333943,
347685,
},
["Pommeau en bois vivant"] = {
333937,
},
["[DNT] Building Anima"] = {
333942,
},
["Distorsion nécrotique"] = {
333944,
333962,
},
["Anima suintant"] = {
333945,
},
["Déployer un fournisseur"] = {
333947,
333960,
356463,
356464,
},
["Draven Vehicle Aura"] = {
333948,
},
["Graine sauvage pétrifiée"] = {
333949,
333953,
},
["Transport de mérou"] = {
333952,
},
["Ping Self - In Water [DNT]"] = {
333954,
},
["Dusty Burrows - Cave 2 - Phase Enter"] = {
333955,
},
["Dusty Burrows - Cave 2 - Phase Leave"] = {
333958,
},
["Guet de Bron"] = {
333963,
},
["Enseigner le trajet aérien d’Oribos"] = {
333965,
},
["Interact (Summon Niya) [DNT]"] = {
333967,
},
["Teleport: Cleaner Vehicle [DNT]"] = {
333971,
},
["ForceCast: Pick Me Up [DNT]"] = {
333972,
333991,
},
["ReverseCast: Pick Me Up [DNT]"] = {
333973,
},
["Enchaînement de gladiateur"] = {
333975,
347645,
},
["Reflet : Massacre"] = {
333978,
333980,
},
["Absorption Aura (DNT)"] = {
333981,
},
["Soul Absorb (DNT)"] = {
333982,
},
["UI: Carrying Grouper [DNT]"] = {
333983,
},
["Cancel: UI: Carrying Grouper [DNT]"] = {
333984,
},
["Frappe accablante"] = {
333985,
},
["Bond précipité"] = {
333986,
333988,
},
["ReverseCast: Collecting [DNT]"] = {
333990,
},
["Transport de gormelin"] = {
333992,
},
["UI: Carrying Gormling [DNT]"] = {
333993,
},
["Cancel: UI: Carrying Gormling [DNT]"] = {
333994,
},
["Ping Self - In Crate [DNT]"] = {
333995,
},
["Antécédents compromettants"] = {
333996,
},
["Coup de tête écrasant"] = {
333997,
445581,
},
["Tunneling [DNT]"] = {
333998,
},
["Dusty Burrows - Matriarch's Den - Phase Enter"] = {
334000,
},
["Réinitialisation du marqueur"] = {
334001,
},
["Barrière du temple de la Loyauté"] = {
334003,
},
["Bond retentissant"] = {
334004,
334009,
334093,
334094,
334106,
334110,
334129,
337644,
339164,
339165,
342566,
344310,
},
["Stèle du vice perpétuelle"] = {
334005,
},
["Bannière de guerre du gladiateur"] = {
334006,
334007,
340404,
},
["Z'rali Riding Player Mod Scale Aura"] = {
334011,
},
["Delivering Supplies [DNT]"] = {
334013,
},
["Z'rali Rides Player Riding Aura"] = {
334014,
},
["[DNT] Maw Dissolve In"] = {
334018,
},
["Assaut sanguinaire"] = {
334023,
334025,
385832,
385833,
385834,
397099,
},
["Drop Target [DNT]"] = {
334026,
},
["Placer l’intermédiaire de stygies"] = {
334027,
},
["Liens de l’aspirant"] = {
334030,
334040,
},
["Visibilité de la porte"] = {
334031,
334032,
334258,
334259,
334260,
},
["Assaut magmatique"] = {
334033,
},
["Assemblage instable"] = {
334034,
},
["Vérification périodique Z - Z’rali"] = {
334035,
},
["Ping Vehicle [DNT]"] = {
334037,
1245741,
1245861,
},
["Invocation d’agonie amalgamée"] = {
334041,
},
["[DNT] Summon Weapon"] = {
334042,
},
["Emote - Grotte de la matriarche 2"] = {
334044,
334045,
},
["Knockback [DNT]"] = {
334047,
454715,
464679,
465455,
471995,
},
["Sinistres présages"] = {
334049,
},
["Captation de mort"] = {
334061,
},
["Progéniture zombie"] = {
334062,
},
["Exhumer l’âme"] = {
334063,
},
["Expulsion instable"] = {
334064,
334191,
334228,
334266,
336408,
336413,
336467,
338614,
338619,
338621,
339257,
1226110,
1226111,
1226165,
1285633,
1285634,
1285635,
},
["Mentorat"] = {
334066,
334067,
334068,
334069,
},
["Soulkeeper Enter (DNT)"] = {
334074,
334075,
},
["[DNT] Equip Herald's Footpads"] = {
334078,
},
["Chant funeste"] = {
334080,
334081,
335814,
335822,
},
["Release (DNT)"] = {
334086,
},
["Toxine explosive"] = {
334089,
334090,
},
["Brouillard caustique"] = {
334091,
334092,
},
["Carry Revendreth Barrel [DNT]"] = {
334102,
},
["[DNT] Ping Hand of Courage"] = {
334104,
},
["Puissance (JcJ) 9.0"] = {
334108,
},
["[DNT] Ping Hand of Courage - Pause"] = {
334113,
},
["[DNT] Pause Control Aura"] = {
334114,
},
["[DNT] Stone Explosion"] = {
334117,
},
["Colère effroyable"] = {
334128,
},
["Éruption résonnante"] = {
334130,
},
["Rune de Vantus : sire Denathrius"] = {
334131,
334136,
},
["Rune de Vantus : Altimor le Veneur"] = {
334132,
334137,
},
["Pataugeuse paisible"] = {
334138,
},
["Héron aile-nacrée"] = {
334139,
},
["[DNT] Malfunction"] = {
334140,
},
["Animacarus dévorant"] = {
334141,
},
["Traqueur gorm"] = {
334142,
},
["Piqueur gorm"] = {
334143,
},
["Piqueracine gorm"] = {
334144,
},
["Crassouille"] = {
334145,
},
["Bloubeur, dans le rôle de G’huun"] = {
334146,
},
["Fouisseur affamé"] = {
334149,
},
["Vent-des-saules"] = {
334150,
},
["Poulain onirique étoilé"] = {
334151,
},
["Phaluisant duveteux"] = {
334153,
},
["Sporillon poudreux"] = {
334154,
},
["Brasillaile ambrée"] = {
334155,
},
["Floufa"] = {
334156,
},
["Petit plume-des-nuées"] = {
334157,
},
["Hurleur du val enjoué"] = {
334158,
},
["Rocky"] = {
334159,
},
["Failles de trait de mort"] = {
334162,
334163,
334167,
336911,
336922,
336924,
342931,
342933,
342934,
},
["Jus tumultueux"] = {
334170,
334171,
334172,
},
["[DNT] Credit: Waystone Open"] = {
334173,
},
["Confectionner un capturêve faë"] = {
334176,
},
["Trépas de la mort"] = {
334177,
},
["Create Trigger"] = {
334178,
395866,
},
["Bonding (DNT)"] = {
334188,
},
["Paramètres lumineux de voyage (Oribos vers Sylvarden)"] = {
334193,
},
["Paramètres lumineux de voyage (Sylvarden vers Oribos)"] = {
334197,
334370,
},
["Apparition d’un clone de Kah-Delen"] = {
334198,
},
["Infection en bouteille"] = {
334200,
},
["Soul Bond (DNT)"] = {
334201,
334202,
334232,
334233,
334235,
334237,
334238,
334240,
},
["Guérison de l’infection"] = {
334204,
},
["Recharge de Suite de Sombrelune : Invincibilité"] = {
334206,
},
["L’Autre côté"] = {
334211,
334218,
334220,
334222,
334224,
334227,
},
["[DNT] Disperse"] = {
334212,
},
["[DNT] Credit: Jailer's Forces Appear 01"] = {
334213,
},
["[DNT] Credit: Jailer's Forces Appear 02"] = {
334214,
},
["[DNT] Credit: Jailer's Forces Encroach"] = {
334215,
},
["Slow Missiles  (DNT)"] = {
334217,
},
["Recharge de Suite de Sombrelune : Putrescence"] = {
334229,
},
["Medium Missiles (DNT)"] = {
334230,
},
["Fast  Missiles (DNT)"] = {
334236,
},
["Impact percutant"] = {
334239,
},
["Recharge de Suite de Sombrelune : Quiétude"] = {
334249,
},
["Recharge de Suite de Sombrelune : Voracité"] = {
334255,
},
["Pris au piège dans la Lumière"] = {
334257,
},
["Breakout [DNT]"] = {
334261,
},
["Extraction d’agonie"] = {
334263,
},
["Ichor cristallisé"] = {
334271,
},
["Conversation [DNT]"] = {
334272,
343557,
343561,
343570,
375316,
447928,
449894,
449898,
449899,
449900,
449901,
462649,
462650,
466430,
467136,
467147,
470150,
470151,
470180,
470181,
470191,
1213802,
1213806,
1213807,
1213808,
1213828,
1213880,
1213881,
1213944,
1213949,
1213962,
1241428,
1254361,
1256878,
1266186,
},
["Projectile de la clé"] = {
334273,
339457,
341338,
344639,
},
["Affamée"] = {
334274,
338351,
},
["Reading Book (Sitting) [DNT]"] = {
334276,
345979,
},
["Fureur d’Alexstrasza"] = {
334277,
},
["Conversation Target"] = {
334279,
},
["Ichor ankylosant"] = {
334284,
334285,
},
["Contrôle de miroir"] = {
334286,
},
["Antagonisme"] = {
334287,
343298,
343299,
},
["Don de patience"] = {
334289,
},
["Don de connaissance"] = {
334291,
},
["Fane-lumière"] = {
334292,
},
["Siphonage d’âme"] = {
334295,
},
["Don de clairvoyance"] = {
334296,
},
["Mirror Base [DNT]"] = {
334297,
},
["Cleanup Conversation"] = {
334299,
339470,
},
["Rune des Rituels"] = {
334300,
334327,
334328,
},
["Métamorphose imparfaite"] = {
334307,
},
["Tempêtes en chaîne"] = {
334308,
},
["Don du jugement"] = {
334310,
},
["Affliction sordide"] = {
334311,
334339,
},
["Activate Mirror [DNT]"] = {
334312,
},
["Breuvage du midi serein"] = {
334314,
},
["Summon: Ash Ghoul [DNT]"] = {
334316,
},
["Shared: Mirror Visuals (Dissolve In Only) [DNT]"] = {
334318,
},
["Pourriture purulente"] = {
334321,
334322,
338470,
348170,
445594,
445597,
},
["Coup de massue de motivation"] = {
334323,
334324,
},
["Attaque assommante"] = {
334326,
},
["Rune des Assemblages"] = {
334330,
334331,
334332,
},
["Ramasser la boîte"] = {
334333,
},
["Bottes surdimensionnées"] = {
334337,
},
["Scrogneugneu"] = {
334340,
},
["Assuré"] = {
334341,
},
["Prouesses martiales limitées"] = {
334343,
},
["Inspiration martiale"] = {
334344,
},
["Prouesses martiales étendues"] = {
334345,
},
["Vaillance martiale"] = {
334346,
},
["[DNT] Blood Splat (Purple)"] = {
334347,
},
["Lecture du journal"] = {
334349,
336076,
336077,
336078,
336079,
336080,
336082,
336083,
336084,
336085,
336086,
336087,
336088,
},
["Cocon à graine sauvage"] = {
334352,
},
["Vision lunaire"] = {
334353,
334414,
},
["[DNT] Obelisk Ping"] = {
334355,
},
["Summon Beam Bunny [DNT]"] = {
334356,
},
["Mâche-prairie gueule-épine"] = {
334364,
},
["Gueule-d’acide blafard"] = {
334365,
},
["Rôdeur mantelume sauvage"] = {
334366,
},
["Avant"] = {
334368,
334374,
371200,
},
["Niya Linger (DNT)"] = {
334376,
},
["Vélin explosif"] = {
334377,
334378,
},
["Libération de spécimen"] = {
334381,
},
["Phalynx de loyauté"] = {
334382,
},
["[DNT] Kill Credit: Rift"] = {
334385,
},
["Phalynx d’humilité"] = {
334386,
},
["Fracasser la prison"] = {
334389,
},
["Technique de la congrégation de Maldraxxus"] = {
334390,
},
["Phalynx de courage"] = {
334391,
},
["Breuvage du crépuscule mourant"] = {
334393,
334400,
},
["Éclats transperçants"] = {
334394,
334489,
435144,
},
["Rassembler les outils"] = {
334397,
},
["Phalynx de pureté"] = {
334398,
},
["[DNT] Smoldering"] = {
334399,
},
["Paramètres lumineux de voyage (Maldraxxus vers Oribos)"] = {
334401,
},
["Paramètres lumineux de voyage (Oribos vers Maldraxxus)"] = {
334402,
},
["Phalynx éternel de pureté"] = {
334403,
},
["Tir à dispersion"] = {
334404,
335230,
},
["Phalynx éternel de courage"] = {
334406,
},
["Noble maintien"] = {
334407,
},
["Phalynx éternel de loyauté"] = {
334408,
},
["Phalynx éternel d’humilité"] = {
334409,
},
["[DNT] Wrong Incense Order"] = {
334410,
},
["Graine de bois de fer préservée"] = {
334412,
},
["Bougie rouge-caboche"] = {
334413,
},
["Explosion gelée"] = {
334418,
334419,
},
["[DNT] Adrestes Summoned"] = {
334424,
},
["[DNT] Medium Fire Effect"] = {
334425,
},
["Barrière du gardien"] = {
334428,
},
["Illusion faë"] = {
334430,
},
["Barrière de sentinelle"] = {
334431,
},
["Esquille d’âme"] = {
334432,
},
["Volion vent-d’argent"] = {
334433,
},
["Mirror Teleport [DNT]"] = {
334434,
334437,
334441,
334442,
334445,
334446,
334449,
334450,
},
["Potion de force inhabituelle"] = {
334436,
},
["Pierre d’âme « empruntée »"] = {
334438,
},
["« Pierre d’âme empruntée »"] = {
334439,
},
["Résidu d’anima"] = {
334443,
},
["Appât à acarus"] = {
334444,
},
["Baume du marais des Affres"] = {
334448,
},
["Hurlement déchaîné"] = {
334452,
},
["Réparation de fortune"] = {
334453,
},
["Miroirs mystérieux"] = {
334454,
},
["Braises de poche"] = {
334458,
},
["Esprit silencieux"] = {
334459,
334460,
},
["Summon: Praetor [DNT]"] = {
334464,
},
["Summon: Elemental [DNT]"] = {
334465,
},
["Summon: Drust Man [DNT]"] = {
334466,
},
["Summon: Drust Female [DNT]"] = {
334467,
},
["Summon: Super Zombie [DNT]"] = {
334468,
},
["Summon: Spriggan Rare [DNT]"] = {
334469,
},
["Cosmetic Ritual Channel  (Omni)"] = {
334471,
},
["Mask 1: Outcast [DNT]"] = {
334472,
},
["Medium 1: Urn [DNT]"] = {
334473,
},
["Mucus d’œuf de gorm"] = {
334477,
},
["Gelée clonée"] = {
334478,
},
["On Spawn Slime Perimeter (DNT)"] = {
334479,
},
["Peur de la gelée"] = {
334480,
},
["Reached Slime Delivery Point (DNT)"] = {
334481,
},
["Marche-mort Restauration"] = {
334482,
},
["Placement du fétiche"] = {
334483,
},
["Tranche chair"] = {
334488,
357091,
357239,
},
["Vérification de l’absorption des dégâts du général Kaal"] = {
334492,
},
["Poussière scintillante soporifique"] = {
334493,
334496,
339777,
},
["Explosion de l’Antre"] = {
334497,
362804,
362807,
363486,
363519,
365901,
},
["Chapeau de fête rose"] = {
334499,
355383,
},
["Puissance de Bryndaor"] = {
334501,
334502,
},
["Lien du veneur"] = {
334504,
334671,
334685,
335118,
344384,
344388,
344394,
344400,
},
["Sommeil de poussière scintillante"] = {
334505,
339769,
},
["[DNT] Ping: First Clue"] = {
334506,
},
["[DNT] Ping: Second Clue"] = {
334507,
},
["[DNT] Ping: Third Clue"] = {
334508,
},
["Heurt du seigneur de guerre"] = {
334509,
},
["Téléportation vers le théâtre de la Souffrance"] = {
334510,
},
["Organe phtisique visqueux"] = {
334512,
345687,
},
["A1/S1"] = {
334514,
},
["A1/S2"] = {
334515,
},
["A2/S1"] = {
334516,
},
["A2/S2"] = {
334517,
},
["A2/S3"] = {
334518,
},
["A3/S1"] = {
334519,
},
["A4/S1"] = {
334520,
},
["A5/S1"] = {
334521,
},
["Membres de rechange"] = {
334524,
334550,
334611,
},
["Arme runique cramoisie"] = {
334525,
334526,
},
["Coup de bois ralentissant"] = {
334529,
334530,
},
["Bouclier de Laguas"] = {
334532,
},
["Lancer de recherches"] = {
334534,
},
["Tranche-bec"] = {
334535,
},
["Colère des Tirnenn"] = {
334536,
334669,
334679,
},
["Masque festif faë"] = {
334537,
},
["Amortissement de la magie"] = {
334538,
},
["Charge vorkaï"] = {
334539,
334699,
334700,
334702,
334715,
},
["Subterfuges d’entourloupeur"] = {
334540,
},
["Malédiction de pétrification"] = {
334541,
},
["Suppression active"] = {
334542,
334544,
334554,
334556,
334562,
338406,
},
["_JKL - Favorite Auto Test"] = {
334543,
},
["Caisse de rechange"] = {
334545,
},
["Couronne du vertueux"] = {
334548,
},
["Quête « Le cœur de l’écu » terminée"] = {
334557,
},
["Credit - Rury Agrees [DNT]"] = {
334560,
},
["Tir funeste"] = {
334567,
},
["Credit - Awool Agrees [DNT]"] = {
334569,
},
["Éclair élémentaire"] = {
334570,
},
["Frapper la bouche d’aération de gauche"] = {
334572,
334574,
},
["Haut fait : Feindre la mort"] = {
334573,
},
["Broyage terrestre"] = {
334575,
407590,
407591,
407596,
407597,
407599,
407601,
},
["Frapper la bouche d’aération de droite"] = {
334576,
334577,
},
["Domination de Fielsang"] = {
334580,
350914,
},
["Faveur de Koltira"] = {
334583,
334584,
},
["Tyran lié"] = {
334585,
},
["Piège de Ta’saran"] = {
334587,
334588,
},
["Ruée de l’ours - Impact"] = {
334590,
},
["Persistance sacrâme"] = {
334592,
352140,
},
["Ruée de l’ours - Ruée"] = {
334593,
},
["Fire Ping"] = {
334594,
334600,
334601,
},
["Corruption drust"] = {
334595,
},
["Bear Rush - Area Trigger"] = {
334599,
},
["Bear Rush - Area Trigger cancel"] = {
334602,
},
["Justice du cartel Ta"] = {
334603,
334648,
},
["Feuille sur l’eau"] = {
334604,
},
["Invocation de membres de rechange"] = {
334607,
334608,
},
["Fixation machinale"] = {
334609,
},
["[DNT] Compassion Spawn Effect"] = {
334621,
},
["Détonation abyssale"] = {
334625,
334626,
343481,
1236343,
},
["Cache féerique insaisissable"] = {
334627,
},
["Conduits brisés"] = {
334630,
334718,
},
["Lancer le don"] = {
334631,
},
["Bound to Bwonsamdi (DNT)"] = {
334632,
},
["Cosmetic Anima Drain"] = {
334633,
},
["Dans les égouts"] = {
334638,
},
["Dans l’amphithéâtre"] = {
334639,
},
["Hors d’œuvre"] = {
334640,
},
["Near Cliff [DNT]"] = {
334642,
},
["Lance du devoir"] = {
334643,
334649,
334652,
334659,
334684,
},
["Nuage de cendres"] = {
334645,
334647,
},
["Area Trigger: Yellow Arrow [DNT]"] = {
334650,
378416,
378419,
378421,
378422,
1225620,
},
["Au sec"] = {
334654,
},
["Brûler les fleurs"] = {
334655,
},
["Amuse-gueules"] = {
334656,
334657,
},
["Volée de lances"] = {
334658,
},
["Cris d’épouvante"] = {
334664,
},
["Cancel: Dragging Thief [DNT]"] = {
334665,
},
["Examiner le don"] = {
334666,
},
["Cendres occultantes"] = {
334667,
},
["Trigger: Cancel [DNT]"] = {
334668,
},
["Lancer de piège traqueur d’âmes"] = {
334670,
347412,
},
["Piège-âme"] = {
334672,
},
["Chroniques cycloniques"] = {
334677,
334680,
},
["Back to Lily Pad (DNT)"] = {
334682,
},
["Bannière faë"] = {
334694,
},
["[DNT] Player Summoned Portal"] = {
334698,
},
["[DNT] Enter Rift - Missile"] = {
334701,
335420,
},
["[DNT] Periodic"] = {
334703,
335419,
392059,
1249360,
1293573,
1298326,
},
["[DNT] Enter Rift - Dissolve"] = {
334707,
335421,
354693,
355469,
},
["[DNT] Transition Aura + Trigger Missile, Phase Aura, Teleport"] = {
334711,
},
["[DNT] Memorial Shrine Tracking Aura"] = {
334719,
},
["Système de ciblage endommagé"] = {
334721,
},
["Poigne de l’éternité"] = {
334722,
334724,
},
["Dummy Targeter [DNT]"] = {
334723,
},
["[DNT] Give Memorial Shrine Key"] = {
334726,
},
["Médaillon de Pendrake"] = {
334730,
334731,
},
["Jaillissement accablant"] = {
334733,
},
["Credit - Slanknen Agrees [DNT]"] = {
334734,
},
["Sombres augures"] = {
334735,
},
["Invocation d’une ombre d’âme"] = {
334736,
},
["Summon: Rare [DNT]"] = {
334737,
},
["Apparition de la reine de l’hiver"] = {
334738,
},
["Apparition de Sylvarden"] = {
334739,
},
["Accès à Tourment"] = {
334746,
},
["Question [DNT]"] = {
334754,
},
["Ombres de Bargast"] = {
334757,
334758,
334759,
334785,
335301,
},
["Shades of Bargast Death Cosmetic"] = {
334760,
},
["Ping Dreamweaver"] = {
334762,
},
["Cosmetic - Healing Circle"] = {
334763,
},
["Lacération du cœur"] = {
334765,
},
["Se nourrir d’un Venthyr mort"] = {
334766,
},
["Bénédiction de Tisse-Rêves"] = {
334767,
},
["Tome de pouvoir"] = {
334768,
386859,
400657,
},
["Hémorragie du cœur"] = {
334771,
},
["Cohésion de l’aile"] = {
334776,
},
["Porter des bouteilles sur un plateau"] = {
334777,
},
["Dégâts collatéraux"] = {
334779,
334783,
},
["Ping Sentry"] = {
334780,
334790,
},
["Cosmetic - Ready Rifle"] = {
334781,
},
["Je vois ma maison d’ici"] = {
334782,
},
["Crâne"] = {
334788,
334822,
},
["Plume-des-nuées doré"] = {
334789,
},
["Barrière de non-mort"] = {
334791,
},
["Commander Bargast"] = {
334792,
335126,
},
["Invocation d’un terogriffe d’argent"] = {
334793,
},
["Énergie sanglante"] = {
334795,
1284727,
},
["Sable"] = {
334796,
},
["Jeune brillécaille"] = {
334798,
},
["Blood Beam (DNT)"] = {
334799,
},
["Présence inspiraile"] = {
334802,
334804,
},
["Remove Barrier - Event [DNT]"] = {
334803,
},
["Connaissances spirituelles"] = {
334809,
},
["Loa captif"] = {
334810,
},
["Invocation de crâne"] = {
334815,
},
["Ripped Soul Ghost Visual"] = {
334816,
},
["Annulation des affaiblissements des personnages-joueurs"] = {
334817,
},
["Bannière drust"] = {
334818,
},
["Boule de feu de rat de l’Antre"] = {
334823,
},
["Sabots vifs"] = {
334829,
354268,
},
["Ping Niya"] = {
334830,
},
["Bénédiction de Niya"] = {
334832,
},
["Fibre enrichie"] = {
334833,
},
["Fétiche imprégné"] = {
334835,
},
["Traînard réanimé"] = {
334836,
},
["Invocation d’une horreur titubante réanimée"] = {
334837,
},
["Annulation de sort"] = {
334838,
334839,
334861,
334892,
},
["Fleur chatoyante"] = {
334840,
},
["Cosmetic - Speed Circle"] = {
334843,
},
["Invocation nécrotique"] = {
334844,
334846,
},
["Pieds gelés"] = {
334845,
334849,
334866,
396713,
407581,
407582,
407648,
},
["Cancel High and Dry (DNT)"] = {
334847,
},
["Entraînement de gargon"] = {
334850,
},
["Nécro-explosion"] = {
334851,
},
["Hurlement pétrifiant"] = {
334852,
334889,
334919,
},
["Jouer de la harpe faë"] = {
334853,
},
["Defend Yourself [DNT]"] = {
334859,
},
["Cosmetic - Damage Circle"] = {
334862,
},
["Boue caustique"] = {
334863,
334864,
357203,
},
["Efficacité du chasseur"] = {
334865,
},
["Bénédiction de Korayn"] = {
334869,
},
["Jouer du tambour faë"] = {
334871,
},
["Lâcher de coffre renforcé"] = {
334876,
334877,
},
["Boue collante"] = {
334878,
334882,
347411,
},
["Charge de victoire"] = {
334879,
},
["Cloned Slime Perimeter (DNT)"] = {
334880,
},
["Appel de guerre"] = {
334885,
},
["Désespoir persistant"] = {
334887,
},
["Monstruosité frénétique"] = {
334888,
334895,
334896,
},
["Feuillétoile azur"] = {
334891,
},
["Songinaire tacheté"] = {
334894,
},
["Tourment de l’âme"] = {
334897,
1216298,
1253700,
1253703,
},
["Certitude de la mort"] = {
334898,
},
["Boule de gelée"] = {
334902,
334903,
},
["Frappe de Xandria"] = {
334904,
334905,
},
["[DNT] Gateway Shard Active Visual"] = {
334906,
},
["Atmosphère oppressante"] = {
334909,
334952,
334955,
},
["Apparition état mort (pas d’animation)"] = {
334911,
},
["Impact ombreux"] = {
334917,
334918,
334921,
},
["Arme d’hast"] = {
334922,
},
["Pituite répugnante"] = {
334926,
334928,
},
["[DNT] Ping: Bridge Reached"] = {
334931,
},
["Colère débordante"] = {
334935,
334937,
},
["Ping Healer"] = {
334946,
},
["Apparition gargantuesque"] = {
334947,
},
["Transfert spatial"] = {
334951,
},
["Invocation de la guetteuse Ryleth"] = {
334954,
},
["Cosmetic - Drust Soul Shade"] = {
334958,
},
["Résonance harmonique"] = {
334959,
},
["Flammes du courage"] = {
334962,
335117,
335987,
335998,
345337,
},
["Chair déchirée"] = {
334964,
},
["Goliath : désactivé"] = {
334966,
},
["Cri irritant"] = {
334967,
},
["Altération d’essence"] = {
334972,
335457,
336614,
338563,
342639,
342644,
342645,
346280,
},
["Chronomètre 1"] = {
334978,
},
["Chronomètre 2"] = {
334979,
},
["Chronomètre 3"] = {
334981,
},
["Invocation d’une libellume bleue"] = {
334982,
},
["Invocation d’un wyrm d’éther bleu"] = {
334985,
},
["Libellume serviable"] = {
334987,
},
["Annihilation de peste"] = {
334988,
342751,
},
["Invocation d’une libellume rose"] = {
334989,
},
["Invocation d’une tortue-dragon bistre"] = {
334991,
},
["Chapelet de perles"] = {
334992,
},
["Gardienne indestructible"] = {
334993,
},
["Lance d’os"] = {
334995,
335296,
342675,
},
["Combat de mascottes - puissance (JcJ)"] = {
334997,
},
["Nuage stellaire"] = {
334999,
335000,
335001,
335002,
335003,
},
["[DNT] Cosmetic Missile"] = {
335006,
395568,
395569,
395570,
395571,
},
["Scie-les-Os"] = {
335009,
},
["Vitalité brutale"] = {
335010,
384036,
},
["Poussière étincelante"] = {
335012,
},
["Ego boursouflé"] = {
335019,
},
["Spectacle outrecuidant"] = {
335020,
},
["Anima volatil"] = {
335021,
341215,
},
["Alerter les gardiens"] = {
335023,
},
["Volonté des Ulterres"] = {
335025,
},
["Lancer de morceau de bois"] = {
335026,
335166,
},
["Début de la conversation de choix de congrégation"] = {
335029,
},
["Fierté toxique"] = {
335030,
335031,
},
["[DNT] Event - Waystone Charged"] = {
335037,
},
["Cherche-vice"] = {
335038,
335114,
335115,
335116,
335304,
},
["Impact de morceau de bois"] = {
335039,
},
["Chair arctique"] = {
335040,
},
["Maldracite chargée"] = {
335041,
},
["Commandement de squelettes"] = {
335042,
335089,
350240,
},
["Rempart de goliath"] = {
335047,
338639,
},
["Invocation d’une tortue carapargent"] = {
335050,
},
["Essence morteflamme"] = {
335051,
},
["Afflictions rampantes"] = {
335052,
},
["Renardeau patte-d’or"] = {
335053,
},
["Braise faiblement luminescente"] = {
335054,
335057,
},
["Opalin"] = {
335056,
},
["EotJ: Set Points (0)"] = {
335058,
},
["Invocation d’un vulpin orange"] = {
335060,
},
["Invocation d’un vulpin roux"] = {
335062,
},
["Cristallisation d’anima"] = {
335068,
335074,
},
["Marque d’énergie négative"] = {
335069,
345693,
},
["Puissance accablante !"] = {
335072,
},
["Maillet de forge cristallin"] = {
335073,
},
["Randomize Name: Violence (Expelled) [DNT]"] = {
335075,
},
["Pataugeur doré"] = {
335076,
},
["Randomize Name: Gluttony (Expelled) [DNT]"] = {
335078,
},
["Enduit de maldracite"] = {
335079,
},
["Invocation d’une grue argentée"] = {
335080,
},
["Rechargement de maldracite"] = {
335081,
},
["Pataugeur dévoré"] = {
335083,
},
["Chaînes du Geôlier"] = {
335084,
335086,
338906,
},
["Indigo"] = {
335085,
},
["Poulain céleste fougueux"] = {
335087,
},
["Petite pointe lisse"] = {
335088,
},
["[DNT] Ping Units"] = {
335093,
335094,
},
["Éclat d’opaline"] = {
335095,
},
["Goinfre influençable"] = {
335102,
},
["[DNT] Cosmetic - Hephaesius Forging"] = {
335104,
},
["À table"] = {
335105,
347399,
1224416,
},
["Credit - Banner Planted [DNT]"] = {
335106,
},
["Drop Anima Canister [DNT]"] = {
335108,
},
["Lâcher de débris"] = {
335109,
335110,
},
["Marque du veneur"] = {
335111,
335112,
335113,
},
["Commander Margore"] = {
335119,
335120,
},
["Invocation de petite gelée"] = {
335121,
354829,
354859,
358997,
358998,
},
["Jagged Claws Dummy"] = {
335122,
},
["Gelée prélevée"] = {
335124,
},
["Rip Soul Dummy"] = {
335125,
},
["Commander Hecutis"] = {
335127,
335129,
},
["Saut de gelée"] = {
335128,
},
["Accumulateur de matériel aqueux"] = {
335130,
335708,
},
["Création de sac à dos"] = {
335131,
},
["[DNT] Ritual Corpse - WADead04"] = {
335132,
},
["Crasher 1: Complete [DNT]"] = {
335133,
},
["[DNT] OmniChannel"] = {
335134,
},
["Crasher 2: Complete [DNT]"] = {
335135,
},
["Crasher 3: Complete [DNT]"] = {
335136,
},
["Crasher 4: Complete [DNT]"] = {
335137,
},
["Crasher 5: Complete [DNT]"] = {
335138,
},
["Lancer de bourbe"] = {
335139,
},
["Couvert de bourbe"] = {
335140,
335245,
335246,
344109,
},
["Soin d’os"] = {
335143,
},
["[DNT] PriestChannel"] = {
335144,
},
["[DNT] Cosmetic Missiles"] = {
335145,
335146,
335147,
336501,
},
["Signe du Néant distordu"] = {
335148,
},
["Signe du Fléau"] = {
335149,
},
["Signe du Destructeur"] = {
335150,
},
["Signe des Brumes"] = {
335151,
},
["Signe de Fer"] = {
335152,
},
["[DNT] Feign Death State"] = {
335153,
335162,
335163,
451019,
1224353,
},
["[DNT] Collapsed Goliath Buff"] = {
335154,
335155,
},
["[DNT] Fix Goliath"] = {
335156,
},
["Chargement de l’amulette"] = {
335167,
},
["[DNT] Ping Hephaesius"] = {
335168,
},
["[DNT] Ping Vashj to Head to Whisperer Vyn"] = {
335169,
},
["Transformation en dissimulé"] = {
335176,
},
["Death Anima [DNT]"] = {
335178,
},
["Lancer CTR : Graine sauvage endommagée"] = {
335179,
},
["Missiles de brume"] = {
335182,
335183,
},
["Frost Anima [DNT]"] = {
335184,
},
["Chaînes droites de Kael’thas"] = {
335185,
},
["Chaînes gauches de Kael’thas"] = {
335186,
},
["Heurt glouton"] = {
335187,
335193,
1216009,
1216013,
},
["Summoner Anima [DNT]"] = {
335188,
},
["[DNT] Hide Chest for RP"] = {
335191,
},
["[DNT] Show Chest"] = {
335192,
},
["[DNT] Start Larion RP"] = {
335194,
},
["[DNT] Cancel Larion RP"] = {
335195,
},
["Chair recomposée améliorée"] = {
335199,
},
["[DNT] Summon Kleia and Uther"] = {
335207,
335213,
},
["Covered in Muck [DNT]"] = {
335212,
},
["Bondisseur"] = {
335214,
},
["Crochet d’attelage"] = {
335216,
335248,
},
["Checkpoint 0 - Mistveil Tangle [DNT]"] = {
335217,
},
["Channel Anima [DNT]"] = {
335224,
},
["Vierge de fer"] = {
335225,
335226,
348465,
348680,
348681,
},
["Checkpoint Failed - Mistveil Tangle [DNT]"] = {
335227,
341992,
},
["Maw Testing"] = {
335228,
347132,
},
["Sire-Tonnerre"] = {
335229,
385840,
},
["Mastodonte des cendres"] = {
335232,
335234,
392536,
392537,
},
["Choc vorace"] = {
335233,
1216012,
1221152,
1221170,
1221174,
},
["Jeu de miroirs mobiles"] = {
335238,
335265,
},
["Le mur"] = {
335239,
},
["Soif d’anima"] = {
335240,
335432,
335434,
},
["Urne de cendres"] = {
335241,
335446,
},
["Fracasseur de remparts"] = {
335242,
},
["[DNT] DK Shadow Channel"] = {
335247,
},
["Invocation de Ve’nari"] = {
335249,
358144,
},
["Souvenirs constricteurs"] = {
335251,
},
["La cour des Braises"] = {
335252,
},
["La comtesse"] = {
335254,
},
["Mikanikos"] = {
335256,
},
["Lettre d’introduction"] = {
335258,
},
["Broyeur d’os impitoyable"] = {
335260,
346574,
383316,
383317,
},
["[DNT] Teleport: The Maw"] = {
335262,
},
["[DNT] Teleport: Detrithos"] = {
335264,
},
["Trait de désavoué"] = {
335268,
},
["Annulation de l’incantation du siège 1 (CRÉATEUR DE DÉMONS)"] = {
335273,
335879,
396761,
416113,
},
["Seigneur de bataille"] = {
335274,
346369,
346370,
386630,
386631,
386632,
},
["Collecteur de la dîme"] = {
335276,
},
["Manifestation Power [DNT]"] = {
335277,
},
["Roc suture-guerre"] = {
335280,
335288,
335701,
},
["Domptage de roc"] = {
335283,
},
["Localisateur de cible de Déchaînement"] = {
335285,
386627,
},
["Intuition fulgurante"] = {
335289,
335290,
335917,
335921,
346548,
},
["Chair paniquée"] = {
335291,
},
["Lien de chaîne"] = {
335293,
335294,
335300,
335468,
335779,
340551,
342430,
},
["Chaîne fracassante"] = {
335295,
},
["Poings géants"] = {
335297,
335298,
},
["Énergie d’Ombres de Bargast"] = {
335302,
},
["Entraves barbelées"] = {
335305,
335306,
342080,
},
["Do Thing [DNT]"] = {
335309,
},
["Protection de la cible de Hurlement pétrifiant"] = {
335310,
},
["Summon: Devourer (Swarmer) [DNT]"] = {
335311,
},
["Summon: Devourer (Mite) [DNT]"] = {
335312,
},
["Égide du gardien"] = {
335313,
},
["Summon: Devourer (Gorger) [DNT]"] = {
335314,
},
["Summon: Devourer (Worldeater) [DNT]"] = {
335315,
},
["Antre des Ulterres"] = {
335316,
},
["Command Margore Conversation"] = {
335318,
},
["Command Bargast Conversation"] = {
335319,
},
["Command Hecutis Conversation"] = {
335320,
},
["Shadow Shift Conversation"] = {
335321,
},
["Désir caché"] = {
335322,
335324,
335375,
335377,
335396,
},
["[DNT] Rift FX"] = {
335323,
},
["Jump [DNT]"] = {
335325,
335329,
355821,
355825,
356428,
356454,
391911,
400951,
1256912,
},
["EotJ: Add Points (1000)"] = {
335333,
},
["Brisespoir"] = {
335344,
357727,
361815,
361816,
361817,
361818,
364237,
},
["Éruption dévorante"] = {
335351,
335445,
335447,
},
["Heurt à la chaîne"] = {
335354,
335470,
335471,
335472,
335473,
339190,
341716,
346269,
347515,
},
["Tremblement de pierre"] = {
335361,
335371,
341101,
348698,
},
["[DNT] Leave Phase"] = {
335363,
335364,
},
["[DNT] Periodic Trigger"] = {
335366,
},
["Anima dévoré"] = {
335370,
350010,
},
["[DNT] Pillar Counter"] = {
335376,
},
["RTC: Meet the Countess [DNT]"] = {
335378,
335384,
},
["Vitesse de déplacement d’âme lacérée"] = {
335379,
335381,
},
["Emote de réaction au succès du personnage-joueur"] = {
335382,
335394,
},
["Ikaran's Promise (DNT)"] = {
335383,
},
["Chair défaillante"] = {
335390,
},
["Brutalize (DNT)"] = {
335393,
},
["Lancer le cristal"] = {
335398,
},
["Impact nécrotique"] = {
335399,
},
["Clora's Promise (DNT)"] = {
335402,
},
["Summon Vol'jin in Beastwarrens (DNT)"] = {
335403,
335410,
},
["Invocation de garde-œuf"] = {
335407,
},
["Hologramme + nom"] = {
335408,
},
["Bear and Dragon Conversation"] = {
335409,
},
["[DNT] Remornia (Clickable Box)"] = {
335411,
},
["Frappe délocalisante"] = {
335412,
},
["Frappe délocalisée"] = {
335413,
},
["Track Hir'eek (DNT)"] = {
335414,
},
["[DNT] Kill Credit: Exit Rift"] = {
335415,
},
["Œil du Geôlier : Guide spirituel"] = {
335417,
},
["[DNT] Transition Aura + Trigger Credit, Cancel Phase Aura, Teleport"] = {
335418,
},
["Ping Vol'jin (DNT)"] = {
335422,
},
["Sujet : Théla Sirotâme"] = {
335423,
},
["Éperons touchés par les âmes"] = {
335424,
},
["Sujet : Creuz Bonnetombe"] = {
335425,
},
["Sujet : Nérith Sombraile"] = {
335426,
},
["Sujet : Pierrot"] = {
335427,
},
["Track Shadra (DNT)"] = {
335428,
},
["Sujet : Kalétar la Soigneuse"] = {
335429,
},
["Sujet : Ayeleth le Démuni"] = {
335430,
},
["Rezan Fades (DNT)"] = {
335436,
},
["Lyre des Âges"] = {
335437,
},
["Rezan's Essence (DNT)"] = {
335440,
},
["Plume dorée"] = {
335441,
},
["Le seigneur Herne se met en position"] = {
335442,
},
["Cendres dévorantes"] = {
335448,
335449,
},
["Clampant cendreux"] = {
335450,
},
["Exploiteur"] = {
335451,
335452,
},
["Track Ashamane Pt 1 (DNT)"] = {
335453,
},
["Track Ashamane Pt 2 (DNT)"] = {
335454,
},
["Track Ashamane Pt 3 (DNT)"] = {
335455,
},
["Frappe persistante"] = {
335458,
},
["Chaîne de maîtrise"] = {
335465,
335476,
},
["[DNT] Anima Crystal Shard Complete 01"] = {
335466,
},
["Âme éreintée"] = {
335474,
335737,
},
["Œil du Geôlier : palier actuel 05"] = {
335478,
},
["Sélection : Battle for Azeroth"] = {
335482,
420122,
420123,
},
["Tête de chauve-souris"] = {
335484,
},
["Sinseeker Conversation"] = {
335488,
},
["[DNT] Summon Aspirant"] = {
335489,
},
["[DNT] Ping: Enter Trigger"] = {
335492,
},
["Rugissement sectionnant"] = {
335495,
335518,
335519,
335521,
},
["[DNT] Ping: Leave Trigger"] = {
335496,
},
["Horion puissant"] = {
335497,
335523,
335553,
335556,
},
["[DNT] Apply Trigger to Unit"] = {
335498,
},
["Obscurcissement"] = {
335500,
382799,
412223,
1254758,
1254824,
},
["Sombres-Confins"] = {
335501,
},
["Œil du Geôlier : ordre de tuer"] = {
335503,
},
["Suivi de quête Pierrot"] = {
335504,
},
["[DNT] Anima Crystal Shard Complete 02"] = {
335506,
},
["[DNT] Anima Crystal Shard Complete 03"] = {
335507,
},
["[DNT] Anima Crystal Shard Complete 04"] = {
335508,
},
["[DNT] Anima Crystal Shard Complete 05"] = {
335510,
},
["[DNT] Anima Crystal Shard Complete 06"] = {
335512,
},
["[DNT] Anima Crystal Shard Complete 07"] = {
335513,
},
["Leda's Promise (DNT)"] = {
335515,
},
["Miroir piégé"] = {
335516,
335527,
350494,
350495,
350497,
350499,
},
["Serment des moissonneurs"] = {
335533,
335539,
},
["Suivi de quête Théla"] = {
335534,
},
["[DNT] Anima Crystal Shard Complete 08"] = {
335535,
},
["[DNT] Anima Crystal Shard Complete 09"] = {
335543,
},
["Empower Area [DNT]"] = {
335545,
},
["Explosion (DNT)"] = {
335547,
},
["Sophone's Promise (DNT)"] = {
335548,
},
["[DNT] Anima Crystal Shard Complete 10"] = {
335551,
},
["Amina restant"] = {
335552,
},
["Suivi de quête Kalétar"] = {
335554,
},
["Cadence de Fujieda"] = {
335555,
335558,
383918,
383919,
},
["Pendule de malédiction imminente"] = {
335557,
},
["[DNT] Anima Crystal Shard Complete 11"] = {
335560,
},
["Lanceurs de chakrams"] = {
335562,
},
["[DNT] Anima Crystal Shard Complete 12"] = {
335563,
},
["[DNT] Anima Crystal Shard Complete 13"] = {
335565,
},
["Sac de munitions"] = {
335566,
356264,
364741,
},
["[DNT] Anima Crystal Shard Complete 14"] = {
335568,
},
["[DNT] Anima Crystal Shard Complete 15"] = {
335569,
},
["[DNT] Anima Crystal Shard Complete 16"] = {
335570,
},
["Taxi Path - Beat Boss"] = {
335571,
},
["[DNT] Anima Crystal Shard Complete 17"] = {
335572,
},
["Disparition de Sylvar"] = {
335573,
},
["Taxi Path - Beat Boss Return"] = {
335575,
},
["Étoile polaire de l’ascendant"] = {
335576,
},
["Protection du sage"] = {
335577,
335704,
335839,
335842,
347580,
347581,
},
["Bourdon de clarté"] = {
335578,
335812,
347628,
356503,
},
["Suivi de quête Ayeleth"] = {
335580,
335585,
},
["Transport de réceptacle d’essence"] = {
335581,
},
["[DNT] Anima Crystal Shard Complete 18"] = {
335583,
},
["[DNT] Anima Crystal Shard Complete 19"] = {
335584,
},
["Extermination immédiate"] = {
335586,
346446,
348969,
348974,
353591,
359383,
},
["[DNT] Anima Crystal Shard Complete 20"] = {
335588,
},
["[DNT] Anima Crystal Shard Complete 21"] = {
335590,
},
["Artisanat : Charme d’empressement"] = {
335591,
},
["Charme d’empressement"] = {
335593,
335596,
338127,
1239928,
1239929,
},
["Volonté du berserker"] = {
335594,
335597,
},
["Sélection du présent"] = {
335595,
335807,
},
["Sacoche de pollen luminescent"] = {
335600,
},
["Éclat de verre argenté"] = {
335601,
},
["Charme de persévérance"] = {
335602,
335603,
338075,
},
["Artisanat : Charme de persévérance"] = {
335605,
},
["Marque de récupération"] = {
335606,
},
["Granule de soif sanguinaire"] = {
335607,
},
["Fragment de ramure majestueuse"] = {
335608,
},
["[DNT] Anima Crystal Shard Complete 22"] = {
335609,
},
["Anima récupéré"] = {
335610,
},
["Capsule de lumière lunaire"] = {
335611,
335614,
},
["[DNT] Anima Crystal Shard Complete 23"] = {
335613,
},
["[DNT] Anima Crystal Shard Complete 24"] = {
335615,
},
["Drinking Chalice (Sitting) [DNT]"] = {
335617,
},
["Charme d’amélioration 4"] = {
335618,
},
["Charme de discorde"] = {
335619,
338128,
338129,
338130,
},
["Pointe de flèche dentelée"] = {
335620,
},
["[DNT] Anima Crystal Shard Complete 25"] = {
335621,
},
["[DNT] Anima Crystal Shard Complete 26"] = {
335622,
},
["Charme d’amélioration 5"] = {
335624,
},
["[DNT] Anima Crystal Shard Complete 27"] = {
335625,
},
["Charme de focalisation"] = {
335626,
335845,
345032,
345034,
345035,
345036,
},
["[DNT] Anima Crystal Shard Complete 28"] = {
335627,
},
["[DNT] Anima Crystal Shard Complete 29"] = {
335628,
},
["Corde d’arc maculée de sang"] = {
335630,
},
["[DNT] Anima Crystal Shard Complete 30"] = {
335631,
},
["Lunette de dispensateur de mort"] = {
335632,
},
["[DNT] Anima Crystal Shard Complete 31"] = {
335634,
},
["[DNT] Anima Crystal Shard Complete 32"] = {
335636,
},
["[DNT] Anima Crystal Shard Complete 33"] = {
335638,
},
["[DNT] Anima Crystal Shard Complete 34"] = {
335639,
},
["[DNT] Anima Crystal Shard Complete 35"] = {
335640,
},
["Sang séché de la bête"] = {
335643,
},
["Granule de pollen blanc"] = {
335644,
},
["Insecte parfaitement conservé."] = {
335645,
},
["Frappe surpuissante"] = {
335646,
404648,
404659,
404665,
404678,
},
["[DNT] Anima Crystal Shard Complete 36"] = {
335647,
},
["[DNT] Anima Crystal Shard Complete 37"] = {
335648,
},
["[DNT] Anima Crystal Shard Complete 38"] = {
335649,
},
["[DNT] Anima Crystal Shard Complete 39"] = {
335650,
},
["[DNT] Anima Crystal Shard Complete 40"] = {
335651,
},
["[DNT] Anima Crystal Shard Complete 41"] = {
335652,
},
["[DNT] Anima Crystal Shard Complete 42"] = {
335653,
},
["[DNT] Anima Crystal Shard Complete 43"] = {
335654,
},
["[DNT] Anima Crystal Shard Complete 44"] = {
335655,
},
["[DNT] Anima Crystal Shard Complete 45"] = {
335656,
},
["[DNT] Anima Crystal Shard Complete 46"] = {
335657,
},
["[DNT] Anima Crystal Shard Complete 47"] = {
335658,
},
["[DNT] Anima Crystal Shard Complete 48"] = {
335659,
},
["[DNT] Anima Crystal Shard Complete 49"] = {
335660,
},
["[DNT] Anima Crystal Shard Complete 50"] = {
335661,
},
["Taxi Path - Shortcut Forward"] = {
335662,
},
["Activation du raccourci vers l’avant"] = {
335663,
},
["[DNT] Teleport: Waystone"] = {
335665,
},
["Parchemin de téléportation : Théâtre de la Souffrance"] = {
335671,
},
["Ripped Soul Despawn Cosmetic"] = {
335672,
},
["CTR : bataille aérienne"] = {
335673,
},
["Retrait des chaînes"] = {
335683,
},
["Steward Hold Broom (NOT SWEEPING ANIM) - Breakable"] = {
335688,
},
["Pétale de fleur séchée"] = {
335689,
},
["Autre moitié"] = {
335691,
},
["Annulation de l’incantation de l’autre moitié (CRÉATEUR DE DÉMONS)"] = {
335692,
},
["Afflux de douleur"] = {
335694,
},
["Artisanat : Kit de forgeron kyrian"] = {
335696,
},
["Charge protégée"] = {
335697,
335815,
335819,
},
["Bras d’Oonar"] = {
335698,
},
["Cachet de souvenirs obsédants"] = {
335700,
335705,
},
["Traversée vers le jardin d’hiver de la Reine"] = {
335702,
},
["Jardin d’hiver de la Reine"] = {
335703,
335787,
},
["Invocation d’un condamné"] = {
335709,
335732,
335835,
},
["Ordre du Geôlier"] = {
335710,
},
["Sombre désespoir"] = {
335713,
},
["Convergence harmonique"] = {
335714,
},
["Sujet : Kythékios"] = {
335715,
},
["Hound Death Conversation 01"] = {
335722,
},
["Hound Death Conversation 02"] = {
335726,
},
["Hound Death Conversation 03"] = {
335727,
},
["Disparition de l’invocateur manquant"] = {
335728,
},
["Indigestion d’anima"] = {
335730,
},
["Lancer surpuissant"] = {
335735,
335736,
},
["Anneau d’amitié jumeau"] = {
335741,
},
["Sujet : Téliah"] = {
335742,
},
["Sujet : Téléthakas"] = {
335743,
},
["Grow Aura"] = {
335745,
},
["Invocation d’une âme"] = {
335746,
},
["Esquille d’écorce durcie"] = {
335747,
},
["Summon Memories [DNT]"] = {
335749,
},
["Missile: Summon Memories [DNT]"] = {
335750,
},
["Défense-d’os corpulent"] = {
335753,
},
["Rouleau de fil"] = {
335754,
335757,
},
["Défense-d’os pernicieux"] = {
335755,
},
["Réverbération sismique"] = {
335758,
335759,
335760,
382956,
424889,
},
["Tisseuse lumineuse"] = {
335762,
},
["Joue une mélodie"] = {
335763,
},
["Jeune tisse-os"] = {
335764,
},
["Crache-venin insaisissable"] = {
335765,
},
["Gouttelette d’esprit amalgamé"] = {
335766,
},
["Traction inexorable"] = {
335767,
},
["Fracture d’âme"] = {
335768,
335794,
335801,
336856,
348071,
348072,
348076,
350022,
350023,
350028,
350030,
350033,
350035,
353986,
353987,
353991,
353993,
358611,
358613,
358616,
362565,
},
["Credit - Gazed into the Mirror [DNT]"] = {
335770,
},
["Cristal de focalisation d’énergie"] = {
335771,
},
["Stand Here [DNT]"] = {
335772,
},
["Valseur venthyr"] = {
335773,
},
["Bouclier inflexible"] = {
335774,
335775,
335776,
335777,
335778,
346693,
346694,
},
["Bataille"] = {
335780,
336014,
336015,
336016,
1310134,
},
["[DNT] Send Event to Khaliiq"] = {
335782,
},
["Recherche de Darion"] = {
335785,
},
["Traversée depuis le jardin d’hiver de la Reine"] = {
335786,
},
["Suivi de quête Kythékios"] = {
335788,
},
["Kill Credit: Soulbind with Draven"] = {
335790,
},
["Ping Spell Bunny"] = {
335797,
},
["Suivi de quête Téliah"] = {
335799,
335818,
335830,
335841,
},
["Jeter la lance sauvage"] = {
335802,
},
["Transport de lance sauvage"] = {
335803,
},
["Troupes de Mograine"] = {
335804,
},
["Bastion de l’Archonte"] = {
335805,
335806,
335809,
335816,
},
["[DNT] Shielded Charging"] = {
335808,
},
["\"Restless Dreamer\" Second Conversation"] = {
335810,
},
["Attaque des Kyrians"] = {
335813,
},
["Tonalité limpide"] = {
335820,
335821,
335826,
},
["Anima Ring [DNT]"] = {
335823,
},
["Charmer une bête"] = {
335825,
},
["[DNT] Fel Reaver Spawn"] = {
335827,
},
["[DNT] Ping Self"] = {
335828,
356473,
},
["Libération de Mograine"] = {
335829,
},
["Utiliser l’équipement"] = {
335832,
},
["Kleia Skill 2 (DNT)"] = {
335833,
},
["Kleia Skill 3 (DNT)"] = {
335834,
},
["Cimetière"] = {
335838,
383269,
383313,
1242218,
1263602,
},
["Fléau-de-chagrin"] = {
335840,
335851,
},
["Kill Credit: Soulbind with Theotar"] = {
335846,
},
["Dissipation d’illusion"] = {
335848,
335850,
},
["Charme énergisant"] = {
335849,
},
["Charme d’amélioration 7"] = {
335852,
335854,
},
["Téléportation de négociant"] = {
335855,
},
["Ride dragon [DNT]"] = {
335860,
},
["Huile de force éthérée"] = {
335861,
},
["Détruire la stèle du vice"] = {
335862,
},
["Bombe de larve"] = {
335865,
335866,
335867,
335869,
335877,
336417,
344005,
},
["Frappe de stèle du vice"] = {
335868,
},
["Quest Complete: Ancient Sinstone [DNT]"] = {
335871,
},
["Élégie du crépuscule"] = {
335875,
},
["Coup d’éperon sur le roc"] = {
335876,
},
["Infestation grimpante"] = {
335881,
335882,
340648,
340649,
},
["Battement d’ailes !"] = {
335883,
},
["Retour de Témel"] = {
335884,
},
["Temel Aura"] = {
335885,
},
["Harmonie terrestre"] = {
335886,
382020,
},
["Après les Sombres-Confins"] = {
335887,
},
["Noyau de marée primordiale"] = {
335889,
382045,
},
["Vol depuis les Sombres-Confins"] = {
335890,
},
["Totem des marées du marcheur des esprits"] = {
335891,
335892,
404522,
404523,
},
["Focalisation naturelle de Jonat"] = {
335893,
335894,
347815,
},
["Catalyseurs de lave primordiale"] = {
335895,
335896,
},
["Os de loup de féticheur"] = {
335897,
},
["Dévoreur de messager"] = {
335898,
},
["Héritage de la sorcière du givre"] = {
335899,
335901,
},
["Allied Forces [dnt]"] = {
335905,
},
["Annulation de Traction inexorable"] = {
335906,
},
["Plat principal"] = {
335908,
},
["Dessert"] = {
335909,
},
["Tourbillon nécrotique"] = {
335918,
},
["Façonnage de toile"] = {
335919,
},
["Réparer l’âmetoile"] = {
335920,
},
["[DNT] Javelin Visual"] = {
335922,
},
["Lien de gelée"] = {
335926,
},
["La dame d’albâtre"] = {
335928,
},
["Poulet spectral sur la tête"] = {
335929,
},
["Jugement cinglant"] = {
335930,
},
["Pulsation givrante"] = {
335938,
335955,
335956,
},
["Membres gelés"] = {
335946,
},
["[DNT] Heraclor Kills a Unit"] = {
335950,
},
["Expulsion dévorante"] = {
335954,
335968,
},
["Pouvoir du Primat"] = {
335958,
335959,
335961,
361409,
361667,
},
["Pogne"] = {
335962,
345955,
},
["Annulation de Sombres-Confins"] = {
335964,
},
["Pustule bouillonnante"] = {
335966,
},
["Melvin le Timide"] = {
335969,
},
["Cancel Stand Here [DNT]"] = {
335971,
},
["Larve de pou de peste"] = {
335972,
},
["Invocation d’une collision de barricade"] = {
335973,
},
["Larve de pou de cadavre"] = {
335974,
},
["Guide du courage"] = {
335975,
},
["Larve goulue"] = {
335977,
},
["Échine tortillante"] = {
335979,
},
["Échine"] = {
335980,
338057,
},
["Fièvre pesteuse"] = {
335982,
},
["Invocation d’un mange-vie"] = {
335985,
},
["Randomize Guests: Group A [DNT]"] = {
335989,
},
["Randomize Guests: Group B [DNT]"] = {
335990,
},
["Randomize Guests: Group C [DNT]"] = {
335991,
},
["Randomize Guests: Group D [DNT]"] = {
335992,
},
["Enchanter l’âmetoile"] = {
335993,
},
["Noctinaire rebondissant"] = {
335994,
335995,
},
["Déliropignon brumeux"] = {
335996,
},
["Courroux fumant"] = {
335997,
336000,
336004,
336007,
336008,
},
["Remove final Barrier - Event [DNT]"] = {
336001,
},
["Courroux de la reine"] = {
336003,
336006,
},
["Le pénitent"] = {
336009,
336011,
},
["Remove: 1 Extra Invitation [DNT]"] = {
336013,
},
["Annulation de batailles"] = {
336017,
},
["Micromancien"] = {
336020,
},
["Oléolat invertébré"] = {
336021,
},
["Palpe-vase"] = {
336022,
},
["Boss 01 JdR - charge vers sa destination"] = {
336023,
},
["Ergot"] = {
336024,
},
["Boss 01 JdR - renversement"] = {
336025,
},
["Lamelliote dépurative"] = {
336026,
},
["Salvocybe ligneux"] = {
336027,
},
["Cardinaire lourd"] = {
336028,
},
["Mu’dud"] = {
336030,
338058,
},
["Bourdonneur aile-fétide"] = {
336031,
},
["Vomissement incontrôlable"] = {
336033,
},
["Suivi de quête Ispiron"] = {
336035,
},
["Croc-de-Moelle"] = {
336036,
},
["Tranchant de l’oubli"] = {
336037,
},
["Aile-écorchée malhabile"] = {
336038,
},
["Aile-écorchée repoussante"] = {
336039,
1263383,
},
["Ballonnement de cardinaire"] = {
336040,
},
["Carneroc suture-os"] = {
336041,
338052,
},
["Rocmort massif"] = {
336042,
},
["Vertige de déliropignon"] = {
336043,
},
["Mal du salvocybe"] = {
336044,
},
["Pesteroc prédateur"] = {
336045,
},
["[DNT] Create Items"] = {
336049,
},
["Aura: Do Things After Exit Scenario [DNT]"] = {
336050,
},
["Expulsion caustique"] = {
336051,
336052,
336056,
},
["Destruction de la barricade"] = {
336053,
336634,
},
["Traqueur sylvestre"] = {
336054,
},
["Compétences de survie"] = {
336055,
},
["Bassin caustique"] = {
336057,
336134,
345630,
},
["Souvenirs enracinés"] = {
336059,
344931,
344932,
},
["Charge gélatineuse"] = {
336061,
336090,
336105,
},
["Résurgence de lave du parlevent"] = {
336063,
336065,
378268,
378269,
},
["Coursenuit intrépide"] = {
336064,
},
["Nuage réfléchissant"] = {
336069,
},
["Mettre dans le sac"] = {
336073,
336260,
338472,
339618,
339680,
339746,
},
["Kaal Statue Stop Intro Conversation"] = {
336081,
},
["Grashaal Statue Stop Intro Conversation"] = {
336089,
},
["Avoir un gormelin empaqueté"] = {
336092,
336109,
339620,
339621,
},
["[DNT] Summon Abomination"] = {
336094,
},
["L’argent d’abord"] = {
336095,
336113,
336198,
},
["Vapeurs désorientantes"] = {
336096,
},
["Fume-follet capturé"] = {
336097,
},
["Mort de l’abomination"] = {
336099,
336106,
},
["Ping de la barricade"] = {
336100,
},
["Cocon d’anima instable"] = {
336108,
},
["Remove Guardian Aura From Player"] = {
336112,
},
["Assaut sombraile"] = {
336114,
336115,
},
["Déflagration de poussière"] = {
336116,
},
["Renforcement rituel"] = {
336117,
336119,
1289191,
1289234,
1307171,
},
["Transport de cocon de gorm"] = {
336118,
},
["Gormones"] = {
336123,
},
["Knockerbocker's Wares [DNT]"] = {
336129,
336189,
336274,
},
["Onde de choc fracassante"] = {
336137,
},
["J’ai fait un rêve : scène côté client"] = {
336138,
},
["Ne marchez pas n’importe où !"] = {
336140,
},
["Prisme d’Ombreflamme"] = {
336142,
336143,
},
["Démarche nonchalante"] = {
336147,
343296,
},
["Style impeccable"] = {
336150,
},
["Expédition active"] = {
336152,
},
["Mettre la grenouille dans le sac"] = {
336156,
},
["Réserves de Draka"] = {
336157,
},
["Transporteur rapide"] = {
336159,
},
["Service expéditif"] = {
336160,
},
["Épais brouillard"] = {
336177,
},
["Robes de collaborateur"] = {
336178,
342094,
},
["Joyful Aura (DNT)"] = {
336179,
},
["Accès de désespoir"] = {
336183,
},
["Ingrédients exquis"] = {
336184,
},
["Scronch scronch scronch !"] = {
336185,
},
["Chopping (DNT)"] = {
336186,
},
["Proie solitaire"] = {
336190,
336258,
},
["Victoire impérissable"] = {
336191,
336642,
},
["Maîtrise des âmes - artisans"] = {
336194,
},
["Maîtrise des âmes - architectes"] = {
336195,
},
["Maîtrise des âmes - tisseuses d’anima"] = {
336196,
},
["Maîtrise des âmes - tous"] = {
336197,
},
["Seul dans la nuit"] = {
336201,
},
["WAWheelBarrowStand [DNT]"] = {
336202,
},
["[DNT] Ping: Darion Pull"] = {
336205,
},
["Éruption basaltique"] = {
336206,
},
["[DNT] Pull Player"] = {
336207,
},
["Piège de négociant"] = {
336208,
336209,
},
["Serment de soldat"] = {
336210,
336212,
},
["Quest Complete: Faulty Fireworks [DNT]"] = {
336213,
},
["Forme de duelliste"] = {
336219,
336236,
},
["Sujet : Euphoraile"] = {
336220,
},
["Sujet : Noctefeuille"] = {
336221,
},
["Frappe de duelliste"] = {
336222,
},
["Sujet : Karynmwylyann"] = {
336223,
},
["Sujet : Chalkyth"] = {
336224,
},
["Sujet : Lloth’wellyn"] = {
336226,
},
["Sujet : Yira’lya"] = {
336227,
},
["Désespoir résonnant"] = {
336228,
},
["Tir de duelliste"] = {
336234,
},
["Commérages"] = {
336238,
336391,
336457,
403451,
},
["Ombre apaisante"] = {
336239,
336808,
336885,
},
["Fin palais"] = {
336243,
},
["Preuve d’estime"] = {
336245,
337470,
337471,
},
["Piétinement visqueux"] = {
336246,
},
["Boute-en-train"] = {
336247,
},
["Suivi de quête Euphoraile"] = {
336248,
},
["Kill Credit: Wayward Gormling"] = {
336251,
},
["Crachat gluant"] = {
336252,
436263,
439459,
439498,
439504,
441575,
},
["Éjection de gelée"] = {
336253,
468725,
},
["Expulsion de bourbe"] = {
336255,
},
["Déflagration de réduction"] = {
336257,
},
["Suivi de quête Noctefeuille"] = {
336259,
},
["Suivi de quête Karynmwylyann"] = {
336261,
},
["Suivi de quête Chalkyth"] = {
336263,
},
["Mord'rethar Aura"] = {
336264,
},
["Suivi de quête Lloth’wellyn"] = {
336265,
},
["Concentration éclair"] = {
336266,
336267,
336269,
373474,
373475,
},
["Épanchement de rage"] = {
336270,
},
["Invocation d’un orbe de téléportation"] = {
336275,
},
["Colère explosive"] = {
336277,
336279,
},
["Récupération de souvenirs"] = {
336278,
},
["[DNT] Set World State: Boss 2"] = {
336280,
},
["[DNT] Player Tier Choice: Boss 2"] = {
336281,
},
["[DNT] Player Tier Choice: Boss 3"] = {
336286,
},
["[DNT] Player Tier Choice: Boss 4"] = {
336287,
},
["[DNT] Player Tier Choice: Boss 5"] = {
336288,
},
["[DNT] Player Tier Choice: Boss 6"] = {
336289,
},
["[DNT] Player Tier Choice: Boss 7"] = {
336290,
},
["[DNT] Player Tier Choice: Boss 8"] = {
336291,
},
["Poursuivre l’offensive"] = {
336293,
350204,
},
["[DNT] Player Tier Choice: Boss 9"] = {
336294,
},
["[DNT] Player Tier Choice: Boss 10"] = {
336295,
},
["[DNT] Set World State: Boss 3"] = {
336297,
},
["[DNT] Set World State: Boss 4"] = {
336298,
},
["[DNT] Set World State: Boss 5"] = {
336299,
},
["[DNT] Set World State: Boss 6"] = {
336300,
},
["[DNT] Set World State: Boss 7"] = {
336302,
},
["[DNT] Set World State: Boss 8"] = {
336303,
},
["[DNT] Set World State: Boss 9"] = {
336304,
},
["[DNT] Set World State: Boss 10"] = {
336305,
},
["Grain de racine sauvage"] = {
336307,
},
["Validated Objectives Completed (DNT)"] = {
336308,
},
["Zayhad Final Credit (DNT)"] = {
336310,
},
["Jeune araignée sanguivore"] = {
336311,
},
["Appareil harmonieux"] = {
336314,
},
["Mandibule perforante"] = {
336315,
},
["Tempête glaçante"] = {
336316,
336318,
336319,
336321,
336380,
372851,
372961,
383925,
383984,
384001,
384002,
384097,
385518,
385621,
395186,
397076,
397077,
401848,
1307308,
1311543,
1312761,
},
["Bébés araignées"] = {
336320,
},
["Teleport From Finale Scenario [DNT]"] = {
336324,
},
["Théière porte-bonheur de Tubbins"] = {
336325,
},
["Dépôt d’anima"] = {
336327,
336456,
336767,
345706,
347555,
360537,
360634,
},
["Bounding Shroom [DNT]"] = {
336329,
336330,
336331,
336333,
336335,
336336,
},
["[DNT] Ping Gormlings"] = {
336346,
338487,
339622,
339731,
342118,
342119,
342120,
342121,
},
["Siphonner les âmes"] = {
336347,
336348,
418617,
},
["Recovering Memories (DNT)"] = {
336353,
},
["Énergie de Feu"] = {
336358,
},
["Invocation de gelées"] = {
336361,
},
["Cadeau généreux"] = {
336362,
336378,
},
["Ping Self: Find Rare Mushroom [DNT]"] = {
336363,
},
["TP Credit"] = {
336366,
},
["Perk 7: Quest Complete [DNT]"] = {
336368,
},
["Stimulant instable"] = {
336369,
},
["Ombres cautérisantes"] = {
336370,
336373,
459990,
459992,
},
["Résistance critique"] = {
336371,
336372,
},
["Globule brûlant"] = {
336374,
},
["[DNT] Return Hammer"] = {
336375,
},
["Offrir le cadeau généreux"] = {
336376,
},
["Refus du mal"] = {
336379,
},
["[DNT] Dummy Visual"] = {
336381,
462561,
},
["Stygie instable"] = {
336383,
},
["Cancel Rooted Memories (DNT)"] = {
336386,
},
["Sphère d’essence scellée"] = {
336387,
},
["Poids de la contrition"] = {
336388,
336404,
},
["Invocation d’une brouette"] = {
336403,
},
["Prédiction de mort"] = {
336409,
},
["Gossip Blocker [DNT]"] = {
336410,
},
["Qualité"] = {
336411,
1264994,
1264995,
1265651,
1265652,
1265653,
1265654,
1265655,
1265656,
1265657,
1265658,
1265710,
1265711,
1265712,
},
["Étincelle de mort"] = {
336412,
},
["Torche du Défi"] = {
336414,
},
["Recouverte de gelée"] = {
336415,
},
["Legendary Crafting - Rune 01 (DNT)"] = {
336419,
},
["Legendary Crafting - Rune 02 (DNT)"] = {
336421,
},
["Legendary Crafting - Rune 03 (DNT)"] = {
336422,
},
["Legendary Crafting - Rune 04 (DNT)"] = {
336423,
},
["Legendary Crafting - Rune 05 (DNT)"] = {
336424,
},
["Legendary Crafting - Rune 06 (DNT)"] = {
336425,
},
["Legendary Crafting - Rune 07 (DNT)"] = {
336426,
},
["Legendary Crafting - Rune 08 (DNT)"] = {
336427,
},
["Legendary Crafting - Rune 09 (DNT)"] = {
336428,
},
["Legendary Crafting - Rune 10 (DNT)"] = {
336429,
},
["Legendary Crafting - Rune 11 (DNT)"] = {
336430,
},
["Legendary Crafting - Rune 12 (DNT)"] = {
336431,
},
["Legendary Crafting - Armor - Boots (DNT)"] = {
336432,
},
["Legendary Crafting - Armor - Bracers (DNT)"] = {
336433,
},
["Legendary Crafting - Armor - Chest (DNT)"] = {
336434,
},
["Legendary Crafting - Armor - Gloves (DNT)"] = {
336435,
},
["Legendary Crafting - Armor - Head (DNT)"] = {
336436,
},
["Legendary Crafting - Armor - Neck (DNT)"] = {
336437,
},
["Legendary Crafting - Armor - Ring (DNT)"] = {
336438,
},
["Legendary Crafting - Armor - Cloak (DNT)"] = {
336439,
},
["Legendary Crafting - Armor - Shoulder (DNT)"] = {
336440,
},
["Legendary Crafting - Armor - Waist (DNT)"] = {
336441,
},
["Allumage de la flamme du Défi"] = {
336442,
},
["Legendary Crafting - Armor - Pants (DNT)"] = {
336443,
},
["Cristallisation de masse"] = {
336448,
},
["Rempart de Maldraxxus"] = {
336449,
336450,
336451,
357426,
357427,
357428,
},
["Fureur intérieure"] = {
336452,
},
["Credit - Asked for Transport to Mushroom Ring [DNT]"] = {
336455,
},
["[DNT] Replace Hammer"] = {
336459,
},
["Froid persistant"] = {
336460,
},
["Met Marasmius (DNT)"] = {
336462,
},
["Explosion d’huile du cœur d’ombre"] = {
336463,
},
["Credit - Met Marasmius [DNT]"] = {
336464,
},
["Bouclier de Lumière palpitante"] = {
336465,
336850,
},
["Conversation d’Emprise gelée"] = {
336468,
},
["Voûte céleste"] = {
336470,
},
["Noyau grelottant"] = {
336472,
},
["[DNT] Slime Trigger"] = {
336474,
},
["Credit Eligible"] = {
336476,
},
["Ambiance de la réception"] = {
336483,
336484,
},
["Cendres d’os de mort-vivant"] = {
336485,
},
["On the Island (DNT)"] = {
336487,
},
["Bougie sanctifiée"] = {
336489,
443688,
},
["Humeurs des invités et tribut"] = {
336490,
},
["Score total"] = {
336491,
},
["Fleur de flammes séchée"] = {
336492,
},
["Feuille morte en parfait état"] = {
336493,
},
["Credit - Got Compost [DNT]"] = {
336495,
},
["Destins liés"] = {
336496,
},
["Intrusion !"] = {
336498,
},
["[DNT] Periodic Dummy Ping"] = {
336500,
},
["Quest Complete: Court Gossip [DNT]"] = {
336503,
},
["[DNT] Dummy Ping"] = {
336504,
340859,
350759,
350781,
450814,
460235,
465263,
467038,
1219693,
1221651,
1221656,
1221667,
1224347,
1224402,
1250001,
},
["Reflet cristallin"] = {
336507,
336509,
},
["Tutorial Scenario Start [DNT]"] = {
336510,
},
["Création de bouteille"] = {
336511,
},
["Quest Complete: Blob of Slime [DNT]"] = {
336513,
},
["Maléfice mineur"] = {
336514,
336519,
},
["Entaille impitoyable"] = {
336515,
},
["Hache runique maldraxxi"] = {
336516,
},
["50% d’augmentation des dégâts critiques/test de soin"] = {
336518,
},
["10% de dégâts critiques de Trait de l’ombre par % de modificateur"] = {
336521,
},
["Propulsion glaciale"] = {
336522,
378433,
},
["Quest Complete: Cluster of Seeds [DNT]"] = {
336523,
},
["Annulation de Maléfice mineur"] = {
336525,
},
["Frappes ciblées"] = {
336526,
},
["Avantage : miroir de courtoisie"] = {
336527,
},
["Avantage : mannequins d’entraînement"] = {
336528,
},
["Avantage : avantage 18"] = {
336529,
},
["Avantage : avantage 19"] = {
336530,
},
["Avantage : Gliss"] = {
336531,
},
["Avantage : avantage 21"] = {
336532,
},
["Visions de sire Denathrius"] = {
336533,
},
["Avantage : chapeau de fête du héraut des festivités"] = {
336534,
},
["Avantage : avantage 24"] = {
336535,
},
["Avantage : avantage 25"] = {
336536,
},
["Avantage : avantage 26"] = {
336537,
},
["Avantage : avantage 27"] = {
336538,
},
["Avantage : avantage 28"] = {
336539,
},
["Avantage : avantage 29"] = {
336540,
},
["Avantage : avantage 30"] = {
336541,
},
["Transposition chronomagique"] = {
336545,
},
["Bâton runique maldraxxi"] = {
336546,
346551,
},
["Verre-argent sanctifié"] = {
336549,
},
["Lame runique maldraxxi"] = {
336550,
},
["Conduit d’anima"] = {
336551,
336555,
},
["Regard purificateur"] = {
336559,
336561,
},
["Jet dévorant"] = {
336560,
336599,
336631,
337492,
337494,
337495,
358116,
358117,
358118,
},
["Anima brûlant"] = {
336563,
},
["Marteau de purification"] = {
336566,
},
["Hurlement discordant"] = {
336567,
},
["Morsure glaciale"] = {
336569,
},
["Colère vertueuse"] = {
336578,
},
["Éclaté fanebosquet"] = {
336586,
336587,
},
["Fronde d’éveilleur"] = {
336588,
},
["Veille de garde de la reine"] = {
336592,
336595,
336791,
},
["Bug - Track target in channel issue"] = {
336594,
},
["Offensive coordonnée"] = {
336598,
336602,
},
["Cris de déconcentration"] = {
336601,
},
["Déblocage de conduit"] = {
336604,
},
["Carreau de l’effroi"] = {
336605,
},
["Racine tamisâme"] = {
336606,
336608,
336609,
336610,
},
["Arbalète de l’effroi"] = {
336611,
},
["Lanière en cuir usée"] = {
336612,
},
["Protection de l’hiver"] = {
336613,
382424,
},
["Braise noircie"] = {
336615,
336619,
},
["Lien de Xuen"] = {
336616,
345690,
392986,
393058,
},
["Chronomètre de la cour des Braises"] = {
336617,
336620,
336622,
336623,
},
["Rempart de loyauté"] = {
336618,
336621,
},
["9.0 Porter une bobine de fil de Maldraxxus"] = {
336624,
},
["Tome des vaincus"] = {
336625,
},
["Canalisation de gelée"] = {
336626,
347552,
},
["Invocation de bobine de fil-rasoir"] = {
336627,
},
["Arme d’hast éternelle"] = {
336628,
336629,
},
["Souffle isolant"] = {
336632,
336637,
336638,
342330,
},
["Faille dévorante"] = {
336641,
336833,
336835,
336837,
337493,
337497,
358085,
358086,
358091,
358093,
358105,
440311,
440313,
440314,
440315,
440316,
440317,
454783,
},
["Sextant calibré"] = {
336643,
},
["Ride Runestag (DNT)"] = {
336644,
},
["Invocation de rempart squelettique - collision"] = {
336645,
},
["Nova de faille"] = {
336646,
336648,
336653,
336654,
},
["Peur de la défaite"] = {
336652,
},
["Épreuve : Mortimer le Dément"] = {
336655,
},
["Sortie du phénix ressuscité"] = {
336658,
},
["Ordre : Saccage"] = {
336659,
},
["Un nouvel ami"] = {
336665,
},
["Piétinement de puissance"] = {
336666,
336667,
336668,
336669,
},
["[DNT] Torch Activated"] = {
336670,
336682,
336683,
336684,
336685,
},
["Interact - Grouper [DNT]"] = {
336672,
},
["[DNT] Summon Trap"] = {
336673,
362598,
411731,
},
["Épreuve : Athanos"] = {
336675,
},
["Théière de cérémonie"] = {
336676,
336689,
},
["Thé des grandes occasions de Stéfan"] = {
336681,
},
["Choose Teapot [DNT]"] = {
336686,
},
["Needs Tea [DNT]"] = {
336690,
},
["Struggling Fish [DNT]"] = {
336691,
},
["Apprendre Forme d’âme"] = {
336692,
},
["Bannière de défi"] = {
336694,
},
["Promu"] = {
336695,
340344,
},
["Annuler l’incantation : Défi (JDA)"] = {
336696,
336698,
340347,
},
["Duel informel"] = {
336697,
},
["Maintain: Moonberry [DNT]"] = {
336699,
},
["Summon: Moonberry [DNT]"] = {
336700,
353106,
},
["Cancel Maintain Moonberry [DNT]"] = {
336701,
},
["Recevoir le don"] = {
336703,
336704,
337624,
},
["No Guard Gossip [DNT]"] = {
336706,
},
["Invocation de rampants"] = {
336709,
},
["Déchets immondes"] = {
336710,
336712,
336713,
336715,
341242,
},
["Cache d’anima dangereuse"] = {
336711,
},
["Potion de fortification"] = {
336714,
},
["Plaque d’os flamboyante"] = {
336716,
},
["Livre des rituels"] = {
336717,
336718,
336719,
},
["Rituel de faiblesse"] = {
336720,
},
["Rituel de décomposition"] = {
336721,
},
["Rituel de destinée"] = {
336722,
},
["Credit - Got Large Candle Stub [DNT]"] = {
336723,
},
["Credit - Got Small Candle Stub [DNT]"] = {
336724,
},
["Credit - Got Candle Drip [DNT]"] = {
336725,
},
["Lien immatériel"] = {
336726,
338060,
},
["Flèche imprégnée"] = {
336728,
336729,
},
["Équilibre élémentaire"] = {
336730,
336731,
336732,
336733,
347348,
347349,
378271,
378272,
378273,
378274,
378275,
378277,
},
["Fin enflammée du Brise-ciel"] = {
336734,
378310,
},
["Éléments profondément enracinés"] = {
336738,
378270,
},
["Réminiscence ancestrale"] = {
336741,
},
["Appareil de trappeur de Nesingwary"] = {
336743,
336744,
378759,
378761,
},
["Cloche élyséenne silencieuse"] = {
336750,
},
["Cosmétique - fantomatique"] = {
336751,
},
["Lance sauvage"] = {
336753,
336754,
424213,
424214,
},
["Lien de manifestation"] = {
336756,
},
["Restauration grouillante"] = {
336757,
},
["Carapace déstabilisée"] = {
336758,
337258,
},
["Bâton de la ronceraie"] = {
336760,
},
["Toucher d’angoisse"] = {
336763,
},
["Consommer l’âme"] = {
336772,
336779,
337754,
348337,
},
["Lien de jade"] = {
336773,
388031,
},
["Summon Devourer [DNT]"] = {
336776,
},
["Afflux isolant"] = {
336777,
},
["[DNT] Glutharn's Chest Locked"] = {
336781,
},
["Clé du nécrorateur"] = {
336784,
},
["Cancel Slaughter Ping"] = {
336785,
},
["Placement Visual"] = {
336786,
},
["Saut du chatouille-cadavres sur le personnage-joueur"] = {
336790,
},
["Mordretha Spawn RP Aura"] = {
336793,
},
["Se débarrasse du chatouille-cadavres"] = {
336795,
},
["Courant immobilisant"] = {
336796,
336797,
336799,
},
["Taxi jusqu’au sommet"] = {
336800,
342640,
},
["Faille d’infestation"] = {
336801,
},
["Scenario Completed [DNT]"] = {
336802,
},
["Évacuation instable"] = {
336804,
1236932,
1236933,
1237072,
1237074,
1243618,
},
["Âme fissurée"] = {
336806,
336807,
336809,
338599,
338601,
342328,
344864,
351505,
},
["Griffes crénelées"] = {
336810,
},
["Heurt rassasiant"] = {
336811,
},
["Brume resplendissante"] = {
336812,
388020,
},
["Équipement endommagé"] = {
336814,
},
["Catalyst Beam Visual"] = {
336815,
},
["Ordre funeste"] = {
336819,
378743,
},
["Âmes libres"] = {
336820,
},
["Cascade infernale"] = {
336821,
336832,
},
["Morsure de cobra d’attise-flammes"] = {
336822,
336826,
},
["[DNT] Generic - Flying Kyrian Channel Omni Special"] = {
336836,
},
["Faim mortelle"] = {
336838,
},
["Ysera Bombing Run (DNT)"] = {
336840,
},
["Feu du combat"] = {
336841,
346746,
},
["Fissures gangrenées"] = {
336842,
336843,
344858,
344860,
344861,
344863,
},
["Crocs transperçants de traqueur de rylak"] = {
336844,
336845,
},
["Image invoquée"] = {
336846,
},
["Glaive Collection (DNT)"] = {
336847,
},
["9.0 Pouvoir de l’archéologie"] = {
336848,
},
["Concentration totale de Serre-d’Aigle"] = {
336849,
336851,
389449,
389450,
},
["Flamme primaire"] = {
336852,
},
["Ingrédients fortifiants"] = {
336853,
336874,
},
["Effondrement dévorant"] = {
336854,
337496,
345636,
},
["Ping Tender"] = {
336855,
},
["Arme gangrenée"] = {
336857,
336859,
},
["Bandages"] = {
336858,
343059,
343070,
343076,
},
["Espion possédé"] = {
336860,
},
["Noyau palpitant d’abomination"] = {
336864,
336865,
336871,
},
["Focalisation de braise"] = {
336866,
},
["Supercherie du traqueur de serpent"] = {
336870,
378888,
},
["Prodige des Arcanes"] = {
336873,
},
["Send Event: Mortal Soul Image [DNT]"] = {
336876,
},
["Send Event: Winter Queen Image [DNT]"] = {
336877,
},
["Secrets de la veille continuelle"] = {
336878,
336892,
},
["Empower Area (soulshape) [DNT]"] = {
336883,
},
["Engourdissement persistant"] = {
336884,
336887,
},
["Précision du Néant"] = {
336886,
336889,
383782,
383783,
},
["Incantation de Brise-volonté"] = {
336888,
},
["Chute étourdissante"] = {
336890,
336891,
},
["Chaos terrifiant"] = {
336893,
},
["Prêtresse des Jumeaux du soleil"] = {
336897,
373466,
},
["Marque du sniper"] = {
336898,
},
["Frappes déconcertantes du traqueur de rylak"] = {
336901,
},
["Injecteurs de poison latent"] = {
336902,
336903,
336904,
},
["Chelra le Mur de lames"] = {
336905,
336906,
},
["Fragments d’os du Boucher"] = {
336907,
336908,
347827,
},
["Le héraut des festivités"] = {
336909,
},
["Bâtiment : bassin à purotins"] = {
336912,
},
["Bâtiment : corps de garde"] = {
336913,
347294,
},
["Personnel : décorateurs purotins"] = {
336914,
},
["Personnel : équipe technique"] = {
336916,
},
["Personnel : ambassadeur"] = {
336918,
336937,
339146,
339147,
},
["Personnel : serveurs"] = {
336925,
},
["Personnels : videurs"] = {
336932,
},
["Adventures Debug - Revendreth"] = {
336944,
336989,
},
["Adventures Debug - Bastion"] = {
336954,
338323,
},
["Volcan actif"] = {
336955,
336956,
337156,
337188,
337196,
337198,
337199,
338289,
},
["Volcans en sommeil"] = {
336957,
},
["Volcan en sommeil"] = {
336958,
},
["Adventures Debug - Ardenweald"] = {
336959,
338350,
},
["Crachat de braise"] = {
336964,
},
["Derviche d’anima"] = {
336966,
336968,
337009,
337013,
337269,
341643,
345655,
345656,
345658,
345659,
345660,
345661,
},
["Né des cendres"] = {
336967,
336969,
342344,
369897,
369898,
369901,
377927,
377928,
377929,
377930,
377931,
377932,
410740,
410743,
1249722,
1249723,
1249724,
},
["Piège aveuglant"] = {
336971,
336975,
336991,
},
["Sols glaciaux"] = {
336973,
},
["Démence hurlante"] = {
336974,
},
["Avantage : hôtes d’accueil"] = {
336980,
},
["Avantage : hors-d’œuvre"] = {
336981,
},
["Avantage : dégustation d’anima"] = {
336982,
},
["Avantage : sièges confortables"] = {
336983,
},
["Infliger la souffrance"] = {
336984,
},
["Soul Warden Spell Visual"] = {
336985,
337016,
337017,
337018,
},
["Amélioration : liste d’invités"] = {
336986,
336987,
336988,
},
["Anima révélé"] = {
336990,
},
["Discipline du bosquet"] = {
336992,
},
["Update Timers [DNT]"] = {
336993,
},
["Don de la liche"] = {
336999,
},
["[DNT] Absorption Complete FX"] = {
337004,
},
["Prise puissante"] = {
337006,
337679,
337711,
341713,
},
["Léthargie de la Rêveuse"] = {
337014,
},
["Graine d’anima"] = {
337015,
337024,
337175,
344447,
},
["Branchet - véhicule - monter à bord"] = {
337019,
337740,
337895,
},
["[DNT] Cosmetic - Purity Beam 01"] = {
337022,
},
["[DNT] Cosmetic - Purity Beam 02"] = {
337023,
},
["[DNT] Bron Vehicle"] = {
337025,
343529,
},
["Vicecœur"] = {
337031,
},
["[DNT] Cosmetic - Purity Beam 03"] = {
337033,
},
["(DNT) Mikanikos FX Aura"] = {
337034,
344027,
},
["[DNT] Cosmetic - Lysonia Beam 01"] = {
337035,
},
["Vortex d’anima"] = {
337036,
337115,
337118,
341649,
344443,
},
["Gain de savoir"] = {
337039,
},
["[DNT] Generic - Kyrian Beam Channel on Stalkers"] = {
337040,
},
["Savoir du ritualiste"] = {
337041,
},
["Transformation épineuse"] = {
337042,
},
["Relique de synergie démoniaque"] = {
337057,
337060,
},
["Ire des Transcendés"] = {
337058,
},
["Technique de classe des Venthyrs"] = {
337059,
},
["Verrouillage de la zone d’accès"] = {
337062,
},
["Salve de traits de cendres"] = {
337063,
},
["Voix oubliée"] = {
337064,
},
["Excision"] = {
337071,
1307498,
},
["Salve de feuillemort"] = {
337072,
},
["Faveur de Mikanikos"] = {
337076,
},
["Estime de Mikanikos"] = {
337077,
},
["Transfert rapide"] = {
337078,
337079,
},
["Bienveillance de Mikanikos"] = {
337080,
},
["Credit - Convinced Nadjia[DNT]"] = {
337081,
},
["Résonance enveloppante"] = {
337082,
},
["Cosmetic FX"] = {
337083,
337094,
},
["Art de la chute"] = {
337084,
},
["Décret : bienveillance de Mikanikos"] = {
337086,
},
["Malice absorbée"] = {
337087,
337090,
},
["Décret : estime de Mikanikos"] = {
337088,
},
["Décret : faveur de Mikanikos"] = {
337089,
},
["Faveur de Baie-de-Lune"] = {
337091,
},
["Estime de Baie-de-Lune"] = {
337092,
},
["Couleur"] = {
337093,
},
["Bienveillance de Baie-de-Lune"] = {
337095,
},
["Ronces épineuses"] = {
337098,
},
["Renaissance du soleil levant"] = {
337099,
337101,
},
["Complainte bouleversante"] = {
337102,
337109,
337112,
337121,
},
["Décret : bienveillance de Baie-de-Lune"] = {
337103,
},
["Décret : estime de Baie-de-Lune"] = {
337104,
},
["Décret : faveur de Baie-de-Lune"] = {
337105,
},
["Agonie perpétuelle d’Azj’Aqir"] = {
337106,
},
["Briser la volonté"] = {
337107,
351907,
352492,
352891,
357157,
},
["Volée de traits d’effroi"] = {
337110,
},
["Tempête d’anima"] = {
337116,
337117,
362132,
362135,
364868,
365180,
365181,
365191,
366232,
366233,
366234,
},
["Courroux maléfique"] = {
337122,
337125,
387013,
387014,
},
["Cryostase"] = {
337123,
382292,
},
["Créer une note"] = {
337127,
},
["Nouvelle recrue"] = {
337129,
342978,
343512,
343515,
},
["Feuillemorts"] = {
337131,
},
["Épreuve : Echthra"] = {
337133,
},
["Effervescence céleste"] = {
337134,
},
["Potentiel implosif"] = {
337135,
337139,
},
["Énergie déviée"] = {
337136,
337137,
382270,
382272,
},
["Appel effroyable de l’inquisiteur sinistre"] = {
337141,
337142,
342997,
},
["Amulette d’Eurydéa"] = {
337143,
337150,
},
["Faveur de la comtesse"] = {
337145,
},
["Forces du cauchemar cornu"] = {
337146,
},
["Estime de la comtesse"] = {
337147,
},
["Bienveillance de la comtesse"] = {
337148,
},
["Décret : bienveillance de la comtesse"] = {
337151,
},
["Décret : estime de la comtesse"] = {
337152,
},
["Décret : faveur de la comtesse"] = {
337153,
},
["Concentration déroutante"] = {
337154,
337155,
384042,
384043,
},
["Chant mélancolique"] = {
337157,
},
["Volcano Cosmetic"] = {
337158,
},
["Noyau ardent de l’araignée torve"] = {
337159,
337161,
},
["Tréfonds de la folie"] = {
337162,
383922,
},
["Invocation de la paillasse du rapiéceur"] = {
337165,
},
["Braises des Azj’Aqir"] = {
337166,
},
["Folie des Azj’Aqir"] = {
337169,
337170,
387400,
387409,
387413,
387414,
},
["Quest Complete: Ember Court Scenario [DNT"] = {
337171,
},
["Conteneur de sombre volonté"] = {
337173,
},
["Credit - Recruiting Poster Placed [DNT]"] = {
337174,
},
["Je suis un oiseau"] = {
337179,
},
["Annulation de Je suis un oiseau"] = {
337181,
},
["Arena Boss - Plague Doctor Spawn Cosmetic"] = {
337185,
},
["Arena Boss - Necromancer Spawn Cosmetic"] = {
337186,
},
["Technique de classe des Kyrians"] = {
337187,
},
["Chagrin infini"] = {
337189,
},
["Technique de classe des nécro-seigneurs"] = {
337190,
},
["Technique de classe des Faë nocturnes"] = {
337191,
339043,
},
["Marque des magi"] = {
337192,
},
["Cosmetic - Rune Lock (DNT)"] = {
337195,
},
["Légende de la Grue"] = {
337201,
},
["Remontée des Arcanes"] = {
337202,
},
["Lance de bannissement"] = {
337207,
},
["[DNT] Equip Deep Echo Trident"] = {
337208,
},
["Ruée de magma"] = {
337211,
337277,
},
["Screen FX"] = {
337213,
},
["Ping First Cave Clones"] = {
337216,
},
["Cosmetic Wall Busting"] = {
337219,
337233,
337236,
},
["Pacification parasitaire"] = {
337220,
337235,
},
["Invocation d’âme partiellement enterrée"] = {
337222,
},
["Warlord Boss - PvP Mechanic - Winner Emote"] = {
337223,
},
["Accrétion de flammes"] = {
337224,
},
["Murmure de Yu’lon"] = {
337225,
337267,
337268,
388038,
388040,
388044,
},
["Agonie convulsive"] = {
337227,
},
["Adventures Debug - All"] = {
337229,
},
["Warlord Boss - PvP Mechanic - Loser Emote"] = {
337230,
},
["Adventures Debug - Maldraxxus"] = {
337232,
341313,
},
["Cancel Phase Shift & Cancel Bird"] = {
337234,
},
["Connexion en cours"] = {
337237,
337385,
337391,
337396,
},
["Section de vitalité"] = {
337238,
},
["Soulshaped Audience [dnt]"] = {
337239,
},
["Artifice de l’archimage"] = {
337240,
337244,
},
["Chi nourrissant"] = {
337241,
337242,
387765,
387766,
},
["REUSE ME [DNT]"] = {
337243,
},
["Obstacle de glace"] = {
337248,
342056,
},
["Incapacité parasitaire"] = {
337249,
337251,
},
["Manœuvre d’évitement"] = {
337250,
343764,
},
["Domination parasitaire"] = {
337253,
337255,
},
["Statue de la Légion de pierre (homme)"] = {
337256,
},
["Tempête du Porteur de Lumière"] = {
337257,
383396,
383427,
423591,
},
["Marche du Buffle"] = {
337264,
387219,
},
["Brawling Flame <NYI>"] = {
337271,
},
["Braises de la grande tenue diabolique"] = {
337272,
},
["Mordretha Floor Test"] = {
337274,
},
["[DNT] Aura of Darkness"] = {
337281,
337284,
},
["Ajout de vérificateur"] = {
337283,
},
["Frappe de clarté"] = {
337286,
},
["Dernier baril de Brune d’Orage"] = {
337288,
383707,
},
["Summon Covenant Ability Bunny"] = {
337289,
},
["Déversement puissant"] = {
337290,
337994,
},
["Condensateur de l’empereur"] = {
337291,
393039,
},
["Condensateur du dernier empereur"] = {
337292,
392989,
1248213,
},
["Barrière tempétueuse"] = {
337293,
337299,
382289,
382290,
},
["Houblon à moelle"] = {
337295,
392987,
},
["Délice de l’invocateur"] = {
337298,
338321,
388661,
388663,
},
["Reflets imprégnés"] = {
337301,
},
["Mépris violent"] = {
337302,
383885,
},
["Voie des Faë"] = {
337303,
},
["Kill Credit: Soulbind with Niya"] = {
337306,
},
["Corruption nécrotique"] = {
337307,
337308,
337309,
337311,
337312,
337316,
337318,
337321,
},
["Credit - Sootible Hat [DNT]"] = {
337314,
},
["Surplus de protéine gorm"] = {
337317,
},
["Assiette de quiche aux gorms"] = {
337319,
},
["Summon Covenant Ability Aura"] = {
337320,
},
["Tactiques de maître"] = {
337322,
337323,
337324,
},
["Runecarver Break Free (DNT)"] = {
337325,
},
["Fluorescence"] = {
337327,
},
["Gelée irradiée"] = {
337328,
},
["Gelée hyper réactive"] = {
337329,
343566,
343567,
343572,
343576,
},
["Effet de cercle"] = {
337330,
338839,
},
["Annuler effet de cercle"] = {
337331,
},
["Paume du tigre fulgurante"] = {
337332,
393049,
},
["Rage entropique"] = {
337333,
},
["Paume céleste de Keefer"] = {
337334,
337340,
344021,
358759,
},
["Paume céleste éreintante"] = {
337341,
},
["Nova de chi"] = {
337342,
393056,
},
["Focalisateur nébuleux"] = {
337343,
337476,
},
["Triple rossée"] = {
337349,
},
["Grille de maléfice"] = {
337355,
},
["Aversion"] = {
337357,
},
["Épreuve : Kalisthène"] = {
337360,
},
["Éclat de mort"] = {
337362,
337364,
337369,
337480,
339350,
339352,
339354,
339355,
342665,
},
["Docilité"] = {
337363,
348242,
},
["Noyau de centurion inerte"] = {
337367,
},
["[DNT] Death Missile"] = {
337370,
342157,
},
["Phædrum fondu"] = {
337374,
},
["[DNT] Charged Core"] = {
337375,
},
["Chargement d’unité"] = {
337376,
},
["Fée vivace"] = {
337378,
},
["Fée fanée"] = {
337379,
},
["[DNT] Unlock Ansid's Cage"] = {
337384,
},
["Apprentissage de Chair recomposée"] = {
337388,
},
["Voir l’usurpatrice Simona à la tour Sombrégide"] = {
337390,
},
["Credit: Examine Elder (Backup)"] = {
337393,
},
["Âmes fissurées"] = {
337397,
344781,
344856,
},
["Credit: \"Granny\" Slain (Backup)"] = {
337398,
},
["Credit: \"Nelwyn\" Confronted (Backup)"] = {
337400,
},
["Credit: Mire Tricksters Slain (Backup)"] = {
337401,
},
["Credit: Found Tirna Vaal (Backup)"] = {
337404,
},
["Étreinte végétale drust"] = {
337405,
},
["Partage de vie"] = {
337407,
337411,
455359,
455360,
},
["Credit: Continued Down Road 1 (Backup)"] = {
337409,
},
["Credit: Speak With Upset Sylvar (Backup)"] = {
337410,
},
["Lien de pierre"] = {
337412,
337465,
337467,
},
["Souffle sépulcral"] = {
337414,
},
["Rage ombréclat"] = {
337419,
},
["Guide recruté"] = {
337421,
},
["Coup ombréclat"] = {
337422,
},
["[DNT] Give Currency"] = {
337423,
},
["AICast: Queue [DNT]"] = {
337424,
},
["Évaluation de la grille"] = {
337425,
337572,
337573,
337574,
340865,
},
["Pointes de flèches brutes"] = {
337426,
},
["Paquet de pointes de flèches traqueuses"] = {
337427,
},
["[DNT] Bron Vehicle Cancel"] = {
337428,
},
["Sauver les prisonniers"] = {
337442,
},
["Boss piégé"] = {
337443,
},
["AICast: Queue (Tutorial) [DNT]"] = {
337447,
},
["Credit (DNT)"] = {
337449,
344959,
345941,
457956,
467577,
468056,
},
["Trapped FX"] = {
337453,
},
["Dévorer une fleur"] = {
337457,
},
["Invocation : collecteur de la tourbière"] = {
337461,
},
["Effet d’apparition"] = {
337464,
350934,
},
["Conversation de Lance fracassante 01"] = {
337468,
},
["Conversation de Lance fracassante 02"] = {
337469,
},
["Larme matinale"] = {
337473,
337992,
337993,
387991,
387994,
387995,
},
["Éruption de granit"] = {
337474,
428703,
428706,
428709,
},
["X’anshi, retour de l’archevêque Benedictus"] = {
337477,
},
["Tirs d’éclats"] = {
337478,
337479,
339349,
},
["Tenue de combat de Xuen"] = {
337481,
392993,
},
["Embrasement de jade"] = {
337483,
392979,
},
["Hymne orophéen"] = {
337485,
337486,
},
["Épreuve : Azaruux"] = {
337488,
},
["Heurt annihilant"] = {
337491,
},
["Pilotage de brouette"] = {
337498,
344651,
348014,
},
["Demande d’arrêt"] = {
337499,
},
["Bâton dans les roues"] = {
337500,
},
["Don't Show Spear [DNT]"] = {
337503,
},
["Angoisse collective"] = {
337504,
390152,
},
["Taste Test"] = {
337505,
},
["Toast: Crasher 1 (Bar Fill) [DNT]"] = {
337507,
},
["Réserve d’anima explosive"] = {
337508,
},
["Piqûre sanguine"] = {
337510,
},
["Éclair de lumebraise"] = {
337511,
},
["Lanterne de lumebraise"] = {
337512,
},
["Tempête de parchemin"] = {
337513,
337530,
337531,
},
["Complete: Event (Normal) [DNT]"] = {
337514,
},
["Complete: Event (Elite) [DNT]"] = {
337515,
},
["Brasier semperardent"] = {
337516,
},
["Lanterne semperardente"] = {
337517,
435473,
},
["Clairvoyance soudaine"] = {
337518,
},
["Toast: Crasher 1 (Boss) [DNT]"] = {
337519,
},
["Cri du guetteur"] = {
337520,
},
["Toast: Crasher 2 (Boss) [DNT]"] = {
337521,
},
["Toast: Crasher 2 (Bar Fill) [DNT]"] = {
337522,
},
["Toast: Crasher 3 (Boss) [DNT]"] = {
337523,
},
["Toast: Crasher 3 (Bar Fill) [DNT]"] = {
337524,
},
["Toast: Crasher 4 (Boss) [DNT]"] = {
337525,
},
["Toast: Crasher 4 (Bar Fill) [DNT]"] = {
337526,
},
["Toast: Crasher 5 (Boss) [DNT]"] = {
337527,
},
["Toast: Crasher 5 (Bar Fill) [DNT]"] = {
337528,
},
["Renforcement de demi-géant"] = {
337532,
345871,
},
["Holding Mug [DNT]"] = {
337533,
345982,
},
["Faveur de Regard-noir"] = {
337534,
350726,
389708,
391345,
},
["Haut-de-forme distingué"] = {
337535,
},
["Swimsuit [DNT]"] = {
337536,
},
["Muck Jump Visuals [DNT]"] = {
337537,
},
["Delay Toggle (5 Min) [DNT]"] = {
337538,
},
["Drapeau de hors-la-loi"] = {
337540,
},
["Fortification de gangreflamme"] = {
337545,
337546,
389705,
393009,
},
["Âme flamboyante"] = {
337547,
389176,
391144,
411008,
422067,
423530,
426898,
},
["Poupée confidente"] = {
337554,
},
["Poupée rose"] = {
337555,
},
["Rage du magma"] = {
337557,
},
["Puissance de Shaohao"] = {
337570,
},
["Chi"] = {
337571,
393057,
},
["Nouvelle fée"] = {
337575,
342612,
342613,
345434,
345685,
},
["Soigne-pousse des fées"] = {
337582,
},
["Aura poussiéreuse"] = {
337583,
},
["Hold Chalice(Fancy) - Venthyr [DNT]"] = {
337584,
346009,
},
["Protection de pierre"] = {
337585,
337590,
347962,
347963,
357524,
357525,
},
["Grimper"] = {
337589,
347549,
398273,
449796,
449802,
465806,
465814,
466610,
466611,
466613,
468800,
1215418,
1297639,
},
["Teleport to Target (Object) [DNT]"] = {
337593,
},
["Parangon fou"] = {
337594,
},
["Gémissement cauchemardesque"] = {
337598,
337635,
337640,
339367,
},
["Dévotion d’Uther"] = {
337600,
},
["[DNT] Channel Necromancy Omni"] = {
337602,
342326,
},
["Bombe d’Anside"] = {
337604,
},
["Explosif d’Anside"] = {
337605,
},
["Charge explosive amorcée"] = {
337606,
},
["Aficionado de l’anima"] = {
337607,
},
["Protected From Light [DNT]"] = {
337609,
},
["Conséquences inéluctables"] = {
337612,
337816,
1234963,
},
["Hurleur erratique"] = {
337613,
348027,
356914,
},
["Hurlement erratique"] = {
337614,
348029,
356915,
},
["Copiez-moi"] = {
337615,
},
["Phylactère de douleur"] = {
337618,
},
["Bouclier kyrian poli"] = {
337619,
},
["Forme instable"] = {
337620,
337622,
347980,
347981,
378965,
1277301,
},
["Bouclier kyrian terni"] = {
337621,
},
["[DNT] Vehicle Cancel and Reapply"] = {
337623,
},
["Bouclier kyrian reforgé"] = {
337626,
},
["Pouvoir : douleur"] = {
337627,
337692,
},
["Phylactère de souffrance"] = {
337628,
},
["Pouvoir : souffrance"] = {
337630,
337693,
},
["Phylactère de mort"] = {
337632,
},
["Pouvoir : mort"] = {
337634,
337695,
},
["Phylactère de destruction"] = {
337636,
},
["Pouvoir : destruction"] = {
337637,
337696,
},
["Impulsion de l’avant-garde"] = {
337638,
345046,
383314,
403081,
416869,
},
["Chance de Finnan"] = {
337639,
},
["Weaken [DNT]"] = {
337642,
},
["Équilibre précaire"] = {
337643,
344502,
},
["Poussière d’os fragiles"] = {
337645,
337646,
},
["Désespoir écrasant"] = {
337648,
},
["Trait nécrotique supérieur"] = {
337649,
342867,
},
["Mot de souffrance"] = {
337650,
},
["Fatalée"] = {
337651,
337653,
337655,
341693,
},
["Production d’énergie"] = {
337652,
},
["Résilience des Tirnenn"] = {
337654,
},
["Écorce durcie"] = {
337656,
},
["Le cinquième crâne"] = {
337657,
337658,
352065,
352067,
357839,
357840,
357841,
},
["Tempête d’os !"] = {
337659,
},
["Drust Vacuum (DNT)"] = {
337660,
},
["Image translucide"] = {
337661,
337662,
373446,
373447,
},
["Destruction ultime"] = {
337664,
},
["Exposition au danger"] = {
337666,
344742,
},
["Summon: Gargoyle [DNT]"] = {
337669,
},
["Exécution inévitable"] = {
337677,
},
["Démarche distinguée"] = {
337678,
343988,
390620,
},
["Jugement du magistrat"] = {
337681,
337682,
},
["Noyau gangrené erratique"] = {
337685,
},
["Réaction fragmentée"] = {
337686,
},
["Téléportation : niveau supérieur"] = {
337688,
},
["Téléportation : niveau inférieur"] = {
337689,
},
["Subjuguer sa proie"] = {
337690,
337691,
},
["Contrat de majordome"] = {
337694,
},
["Linked Wormhole Cosmetics"] = {
337702,
},
["Résilience glacée"] = {
337704,
},
["Dialogue de Yéro"] = {
337706,
},
["[DNT] Despawn Dredgers"] = {
337708,
337713,
},
["Âme charitable"] = {
337715,
337716,
373452,
373453,
},
["Croc cherche-cœur"] = {
337719,
337720,
337721,
348048,
348049,
348050,
},
["Cosmetic - UseStanding Breakable (Revendreth Anima, 3 sec Duration)"] = {
337722,
},
["Cosmetic - Settle Cast"] = {
337725,
},
["Expulsion chargée"] = {
337726,
359313,
},
["Amulette de lacération de Kerim"] = {
337728,
},
["Lacération de Kerim"] = {
337729,
},
["Orbe ionisé"] = {
337730,
},
["Cosmetic Aura Opened"] = {
337731,
},
["Cosmetic Deposit Anima"] = {
337732,
},
["Éventail de désolation"] = {
337734,
337735,
337758,
337769,
337776,
337975,
341868,
341869,
341870,
341901,
342142,
346723,
346724,
346725,
},
["[DNT] Taming Complete"] = {
337736,
},
["[DNT] Place Runic Keystone"] = {
337737,
},
["Fureur rocheuse"] = {
337738,
},
["Combo brise-pierre"] = {
337739,
339645,
},
["Vile déluge"] = {
337742,
337743,
337744,
},
["Soufre enflammé"] = {
337745,
337753,
337755,
337756,
337760,
337761,
345154,
},
["Inspiration de la Lumière"] = {
337748,
337749,
373450,
},
["Appât fantasmatique fracturé"] = {
337750,
},
["[DNT] Flayedwing Taxi"] = {
337751,
},
["Dompter une aile-écorchée"] = {
337752,
},
["[DNT] Begin Taming"] = {
337759,
},
["Protection renforcée"] = {
337764,
},
["Enveloppe d’appât renforcée"] = {
337765,
},
["Charme de célérité"] = {
337766,
337794,
338384,
},
["Explosion d’éclats de lumière"] = {
337768,
},
["Anima Diverter Visual State"] = {
337771,
337772,
337773,
337774,
},
["Inflorescence du Puits de soleil"] = {
337777,
392907,
398901,
},
["Intégrer la congrégation des Kyrians"] = {
337779,
360992,
},
["Intégrer la congrégation des nécro-seigneurs"] = {
337781,
},
["Intégrer la congrégation des Venthyrs"] = {
337782,
361039,
},
["Intégrer la congrégation des Faë nocturnes"] = {
337784,
361041,
},
["Transformation de la douleur"] = {
337786,
337787,
372991,
372994,
},
["[DNT] Energy Level Tracking"] = {
337788,
},
["Ombre libérée"] = {
337789,
},
["Exaltation"] = {
337790,
373042,
1234618,
},
["Rasage de près"] = {
337791,
},
["Belle tignasse"] = {
337792,
},
["Fontaine d’âmes"] = {
337793,
},
["Cheveux gominés"] = {
337795,
},
["Cheveux en brosse"] = {
337796,
},
["Coiffe sur le caillou"] = {
337797,
},
["Torse nu"] = {
337798,
},
["Effets de traqueur - Moraan"] = {
337799,
},
["Chemise à manches courtes"] = {
337800,
},
["Chemise à manches longues"] = {
337801,
},
["Teinture noire"] = {
337802,
},
["Teinture bleue"] = {
337803,
},
["Teinture verte"] = {
337804,
},
["Teinture rouge"] = {
337805,
},
["Teinture à pigment bleu"] = {
337806,
},
["Teinture à pigment vert"] = {
337807,
},
["Teinture à pigment pourpre"] = {
337808,
},
["Torture d’âme"] = {
337809,
338063,
},
["Teinture à pigment rouge"] = {
337810,
},
["Esprit tenace"] = {
337811,
},
["Brisombre, le lever de soleil"] = {
337812,
337815,
},
["Quadrant nord"] = {
337813,
},
["Quadrant est"] = {
337814,
},
["Quadrant sud"] = {
337817,
},
["Quadrant ouest"] = {
337818,
},
["Froidure accélérée"] = {
337822,
},
["Crowd (DNT)"] = {
337823,
344879,
350802,
359966,
},
["[DNT] Taming Step Credit"] = {
337826,
},
["En panique"] = {
337827,
},
["[DNT] Announce Soothe"] = {
337828,
},
["[DNT] Announce Hold"] = {
337829,
},
["[DNT] Announce Praise"] = {
337830,
},
["Sigil gravé du vengeur sacré"] = {
337831,
},
["Secouer les ailes"] = {
337832,
},
["Ce n’est pas si terrible"] = {
337833,
},
["[DNT] Successful Remove Aura Visual"] = {
337834,
},
["Lier la clé mythique au donjon Sillage nécrotique"] = {
337836,
},
["Cramponnement"] = {
337837,
},
["Sanctuaire du protecteur ardent"] = {
337838,
},
["Lier la clé mythique au donjon Malepeste"] = {
337839,
},
["Lier la clé mythique au donjon Brumes de Tirna Scithe"] = {
337840,
},
["Lier la clé mythique au donjon Salles de l’Expiation"] = {
337841,
},
["Lier la clé mythique au donjon Flèches de l’Ascension"] = {
337843,
},
["Lier la clé mythique au donjon Théâtre de la Souffrance"] = {
337844,
},
["Lier la clé mythique au donjon L’Autre côté"] = {
337845,
},
["Lier la clé mythique au donjon Profondeurs Sanguines"] = {
337846,
},
["Rempart de la fureur vertueuse"] = {
337847,
337848,
386652,
386653,
},
["Règne des rois éternels"] = {
337850,
},
["Règne des anciens rois"] = {
337852,
},
["Cape des flammes"] = {
337859,
338600,
343026,
},
["Quadrant central"] = {
337860,
},
["Définition des quadrants"] = {
337861,
},
["Stratégie du contournement"] = {
337862,
337864,
337866,
338156,
},
["Soulkeeper Exit (DNT)"] = {
337863,
},
["Pyroclasme déchaîné"] = {
337865,
343025,
},
["[DNT] Despawn Dredger"] = {
337867,
},
["Appareil de contrôle"] = {
337868,
337882,
338014,
343350,
},
["Vanish (DNT)"] = {
337869,
337871,
},
["Invocation de Darion"] = {
337870,
},
["Expédition des purotins achevée"] = {
337873,
},
["Focalisation entropique"] = {
337874,
337876,
},
["Annihilateur du Vide"] = {
337875,
},
["Utilisation de l’« Arme secrète »"] = {
337877,
},
["Conscience du combat"] = {
337883,
},
["Peste flétrissante"] = {
337884,
},
["Activation des mesures de contrôle"] = {
337885,
},
["[DNT] Bron Spawn Spell"] = {
337886,
},
["[DNT] Send Event: Fight Lost"] = {
337888,
},
["[DNT] Teleport Safety"] = {
337890,
344643,
344648,
},
["Prompte pénitence"] = {
337891,
372997,
},
["Étripeuse"] = {
337892,
},
["Découpeuse et Étripeuse"] = {
337893,
337894,
},
["Animation de stygies"] = {
337896,
},
["Stygies intérieures"] = {
337897,
},
["Existence fugace"] = {
337899,
337904,
346489,
346492,
},
["Balafre du Vide"] = {
337900,
1244642,
},
["Balafres du Vide"] = {
337901,
337902,
337903,
},
["Portail des négociants"] = {
337905,
},
["Stratégie de formation serrée"] = {
337907,
337910,
337911,
338153,
},
["Zombification améliorée"] = {
337912,
},
["[DNT] Generic - Flying Kyrian Channel - ReadySpell Anim"] = {
337913,
},
["Guérison focalisée"] = {
337914,
337939,
372354,
372355,
},
["Invocation d’un cobaye"] = {
337915,
},
["Ping Dreamweaver [DNT]"] = {
337917,
},
["Obscurité instable"] = {
337918,
337919,
337920,
337922,
},
["Massacrance"] = {
337921,
338056,
},
["Puissante glande acide"] = {
337927,
337928,
348025,
348026,
355602,
355603,
},
["DANGER : Contrôle instable"] = {
337931,
},
["Complete [DNT]"] = {
337932,
},
["Coup d’éradication"] = {
337934,
337936,
},
["Forme colossale"] = {
337938,
337940,
337942,
348043,
348044,
348045,
},
["Vol vers le Tremaculum"] = {
337944,
344167,
},
["Mots résonnants"] = {
337947,
337948,
372309,
372313,
},
["Credit - Activated Right Pylon [DNT]"] = {
337949,
},
["Credit - Activated Left Pylon [DNT]"] = {
337951,
},
["Faim de chair"] = {
337952,
},
["Récupération mentale"] = {
337954,
337956,
},
["Credit - Activated Center Pylon [DNT]"] = {
337955,
},
["Vol vers les Terriers"] = {
337962,
},
["Protection astrale"] = {
337964,
},
["[DNT] Set World State: Soulbind Selection"] = {
337965,
},
["Ascension courageuse"] = {
337966,
},
["Rayon hyperluminique"] = {
337967,
346639,
},
["Os endurcis"] = {
337972,
337973,
},
["Eaux rafraîchissantes"] = {
337974,
378211,
393905,
},
["Credit - Got Emeni's Remains [DNT]"] = {
337976,
},
["Invocation de vive-pierre"] = {
337977,
},
["[DNT] Generic - Kyrian Beam Channel (No Aura Cancels)"] = {
337978,
},
["Transfusion purulente"] = {
337979,
},
["Acceptation de la mort"] = {
337980,
},
["Accrétion vitale"] = {
337981,
337984,
},
["Credit - Placing Emeni's Remains [DNT]"] = {
337983,
},
["Rituel de chair"] = {
337987,
},
["Permagivre"] = {
337988,
337989,
376938,
376974,
},
["Réseau de transport aérien"] = {
337990,
},
["First Real Scenario Done [DNT]"] = {
337991,
},
["Colère envahissante"] = {
337995,
},
["Rage explosive"] = {
337996,
337997,
413584,
},
["Cancel Flower Conversation [DNT]"] = {
337999,
},
["Camouflage de Xennir"] = {
338006,
},
["Montée de magma"] = {
338008,
338010,
338020,
},
["Rayon absorbant"] = {
338016,
},
["Bond étincelant"] = {
338017,
338112,
338114,
},
["Protection solitaire"] = {
338018,
},
["Invocation de Bron"] = {
338021,
338132,
},
["Poussière de phalène irritante"] = {
338023,
338024,
338027,
},
["Cape ailée chatoyante"] = {
338029,
},
["Flèche fumigène"] = {
338031,
338032,
},
["Pattes tonitruantes"] = {
338033,
338036,
378075,
378076,
},
["[DNT] Kalisthene Cleanup"] = {
338034,
},
["Méditation solitaire"] = {
338035,
},
["Corps d’assemblage : « Phil Defer »"] = {
338037,
},
["Voile brumeux"] = {
338038,
},
["Corps d’assemblage : « Guillotine »"] = {
338039,
},
["Corps d’assemblage : « Sabrina »"] = {
338040,
},
["Esprit solitaire"] = {
338041,
},
["Afflux totémique"] = {
338042,
381867,
},
["Corps d’assemblage : « Naxx »"] = {
338043,
},
["Lumière de graine d’anima"] = {
338045,
},
["Liens de bien-être"] = {
338046,
342173,
},
["Transport de graine d’anima"] = {
338047,
},
["Résonance spirituelle"] = {
338048,
},
["Incinération ravageuse"] = {
338049,
},
["Ordre du gardien"] = {
338051,
338053,
},
["Maléfice affaiblissant"] = {
338054,
338055,
},
["Sac de friandises pour Branchet"] = {
338059,
},
["[DNT] Cleanup Debuffs"] = {
338061,
},
["Figurine chair-de-pierre"] = {
338062,
338065,
338066,
347982,
347983,
347984,
},
["[DNT] Frozen Ground Initial Pool"] = {
338064,
},
["Appel du général Draven"] = {
338067,
338068,
338083,
338084,
338086,
347696,
},
["Smoke Arrow (DNT)"] = {
338071,
},
["Ongle d’orteil cassé de Gruul"] = {
338072,
338076,
},
["Doute concentré"] = {
338080,
},
["[DNT] Initial Blistering Pool"] = {
338082,
},
["Conversation - appel du général Draven"] = {
338087,
},
["Rasoir d’âme"] = {
338088,
},
["Vent insaisissable"] = {
338089,
338093,
},
["Rasoir lourd renforcé"] = {
338090,
},
["Rasoir lourd et souple"] = {
338091,
},
["Menottes d’orgueil"] = {
338094,
},
["Chaînes de menottes trempées"] = {
338095,
},
["Chaînes de menottes souples"] = {
338096,
},
["[DNT] Remove Darkness"] = {
338098,
347377,
},
["Tarte aux sylvepommes"] = {
338100,
},
["Pâte à tarte à l’avoine"] = {
338101,
},
["Quartiers de sylvepommes"] = {
338102,
},
["Insensible aux distractions"] = {
338104,
},
["Ragoût de régisseur"] = {
338105,
},
["Bouillon d’os d’herbivore"] = {
338106,
},
["Légumes émincés"] = {
338107,
},
["Servante de la peste"] = {
338109,
},
["Viande d’araignée séchée"] = {
338110,
},
["Viande d’araignée épaisse"] = {
338113,
},
["Sauce des braises"] = {
338115,
},
["Brochettes de viande"] = {
338116,
},
["Côtelettes grillées"] = {
338117,
},
["Zappeur d’insectes"] = {
338119,
},
["Lance de visée sûre"] = {
338121,
},
["Cristal incassable"] = {
338123,
},
["Tisonnier semperardent"] = {
338125,
},
["Feign Death (REUSE ME)"] = {
338133,
},
["Énergie faible"] = {
338134,
},
["Rituel de traçage d’âme"] = {
338135,
338136,
338143,
},
["Desséchée"] = {
338137,
},
["Passions calcinées"] = {
338138,
338140,
338141,
347687,
347688,
386954,
386956,
386959,
386963,
386965,
},
["Renforcement solitaire"] = {
338142,
},
["Summon Dogs [DNT]"] = {
338144,
342268,
342269,
},
["[DNT] Ping Group to Fight Borgulla"] = {
338145,
},
["À l’intérieur de la zone de véhicule"] = {
338149,
},
["Pluie écarlate"] = {
338159,
338163,
338165,
338166,
},
["Dégoûtant"] = {
338183,
},
["Shandris Heal (DNT)"] = {
338189,
338206,
},
["Potion de repos hivernal"] = {
338190,
},
["Songes liquides"] = {
338191,
},
["Songeracine en poudre"] = {
338192,
},
["Flacon de discipline mesurée"] = {
338194,
},
["Détermination distillée"] = {
338195,
},
["Alizette pulvérisée"] = {
338196,
},
["Breuvage de force grotesque"] = {
338198,
},
["Huile de brutalité"] = {
338199,
},
["Os broyés"] = {
338200,
},
["Élixir d’humilité"] = {
338202,
},
["Soumission raffinée"] = {
338203,
},
["Jus de roncépine"] = {
338204,
},
["Rune des Élus"] = {
338208,
338209,
338211,
},
["Batterie chargée"] = {
338210,
},
["Câble électrique"] = {
338212,
},
["Assemblage de pistons"] = {
338214,
},
["Boulons durcis"] = {
338216,
},
["Lance-pieux en os"] = {
338217,
},
["Tuyaux en oxxéine renforcés d’os"] = {
338218,
},
["Poignée de boulons en oxxéine"] = {
338219,
},
["Pistolet de duelliste"] = {
338220,
},
["Tonneau de vicevyr"] = {
338222,
},
["Mécanisme de déclenchement de vicevyr"] = {
338223,
},
["S’emparer du siège"] = {
338224,
},
["Hymnaire du répit"] = {
338225,
},
["Parchemin de paroles apaisantes"] = {
338226,
},
["Encre de sylvebaie"] = {
338227,
},
["Invocation du devoir"] = {
338228,
},
["Poème sur le devoir"] = {
338229,
},
["Encre opalescente"] = {
338230,
},
["Litanie de puissance"] = {
338231,
},
["Parchemin de force inflexible"] = {
338232,
},
["Encre nécrotique"] = {
338233,
},
["Catalogue de vices"] = {
338234,
},
["Parchemin de fustigation"] = {
338235,
},
["Encre orgueilleuse"] = {
338236,
},
["Tensions exacerbées"] = {
338237,
},
["Bracelet orné de gemmes"] = {
338238,
},
["Bague en phædrum gravée"] = {
338239,
},
["Gemmes polies"] = {
338240,
},
["Collier en kyranite resplendissant"] = {
338241,
},
["Chaîne en kyranite"] = {
338242,
},
["Câble en solénium"] = {
338243,
},
["Anneau de cristal gravé"] = {
338244,
},
["Cristal creux"] = {
338245,
},
["Cristal à facettes"] = {
338246,
},
["Sautoir sinistre"] = {
338247,
},
["Babiole brillante"] = {
338248,
},
["Chaîne fine en vicevyr"] = {
338249,
},
["Catalyst Beam Missile Visual"] = {
338250,
},
["9.0 Anima Diversion - Grant Channeled Anima"] = {
338251,
},
["Cuir de cerf runique teint"] = {
338253,
},
["Lanière en cuir de cerf runique"] = {
338254,
},
["Carquois de traqueur en cuir"] = {
338255,
},
["DNT - Test Push Currency Spell"] = {
338256,
},
["Harnais en cuir de peau-d’acier"] = {
338257,
},
["Ceinture en cuir de peau-d’acier"] = {
338258,
},
["Lanière en cuir de peau-d’acier"] = {
338259,
},
["Poing clouté d’os"] = {
338260,
},
["Peau nettoyée"] = {
338262,
},
["Bottes de cour en cuir"] = {
338263,
},
["Semelle torturée"] = {
338264,
},
["Cuir assoupli"] = {
338265,
},
["Cape de camouflage"] = {
338267,
},
["Rouleau d’étoffe en sylvesoie"] = {
338269,
},
["Étoffe en sylvesoie"] = {
338270,
},
["Tunique en tulle tissé"] = {
338271,
},
["Rouleau de tulle tissé"] = {
338272,
},
["Tulle"] = {
338273,
},
["Graine d’hydre"] = {
338274,
},
["Chaperon hanteur"] = {
338275,
},
["Rouleau d’étoffe lugubre"] = {
338276,
},
["Étoffe lugubre"] = {
338277,
},
["Tapisserie menaçante"] = {
338278,
},
["Rouleau de tissefierté"] = {
338279,
},
["Étoffe de tissefierté"] = {
338280,
},
["Déposer la graine"] = {
338282,
},
["Implorer"] = {
338294,
},
["Final Cov 6 Quest: Kalisthene Guardian Aura"] = {
338302,
},
["Ping Curator"] = {
338304,
},
["Point d’orgue faë"] = {
338305,
},
["Terre et Ciel"] = {
338307,
},
["On Spawn, Ardenweald Soul Shader [DNT]"] = {
338310,
},
["Poigne interminable"] = {
338311,
338312,
},
["Âme d’ursidé"] = {
338313,
},
["Perceptions brisées"] = {
338315,
391112,
},
["Don d’Aliothe"] = {
338317,
},
["Vents indisciplinés"] = {
338318,
390288,
},
["Apparitions obsédantes"] = {
338319,
373200,
},
["Abandonner la « Bataille du creux Hibernal »"] = {
338320,
},
["[DNT] Cleanse"] = {
338328,
},
["Étreinte de la terre"] = {
338329,
},
["Dévoreur d’esprit"] = {
338332,
338333,
373202,
373204,
},
["Lien de mangeur d’âmes"] = {
338334,
338337,
342176,
342210,
},
["Ombres enragées"] = {
338338,
373426,
},
["Courants tourbillonnants"] = {
338339,
338340,
378094,
},
["Tenir le livre"] = {
338341,
346606,
},
["Échos dissonants"] = {
338342,
343144,
},
["Averse torrentielle"] = {
338343,
338344,
},
["Oraison sacrée"] = {
338345,
372345,
},
["Focalisation de la nature"] = {
338346,
382019,
},
["Nourrie"] = {
338349,
},
["Projection d’entrailles"] = {
338353,
442530,
442603,
442604,
452766,
459066,
461919,
461921,
},
["Stèles du vice d’inquisiteurs"] = {
338354,
},
["Quest Complete [DNT]"] = {
338356,
338826,
343739,
349796,
351087,
351105,
351106,
351107,
351176,
352893,
390818,
404948,
405840,
411875,
411876,
411878,
411879,
411880,
411881,
411882,
411883,
411884,
411885,
411886,
411887,
411888,
411889,
411890,
411891,
413020,
421689,
421745,
421779,
421780,
421787,
421789,
421790,
421792,
421793,
421794,
421795,
421796,
421797,
421798,
421799,
421800,
439942,
473722,
474680,
1223641,
1302388,
},
["Vortex cauchemardesque"] = {
338360,
338361,
},
["Kill Credits: End of Scenario [DNT]"] = {
338364,
},
["Molten Rush Stalker Cosmetic"] = {
338365,
},
["Repoussement volcanique"] = {
338368,
},
["Papotage"] = {
338369,
338373,
338376,
},
["Annuler l’incantation : Papotage (Vitesse) (JDA)"] = {
338370,
},
["Voyageur renommé"] = {
338371,
358112,
},
["Combattant renommé"] = {
338372,
},
["Annuler l’incantation : Papotage (Combat) (JDA)"] = {
338374,
},
["Survivant renommé"] = {
338375,
},
["ReverseCast: Small Talk (Survival) [DNT]"] = {
338377,
},
["Bombardement magique"] = {
338382,
339221,
339222,
339225,
},
["Chapeau de fête"] = {
338383,
400761,
400762,
400763,
400764,
400840,
401047,
421317,
421335,
421336,
421342,
421351,
421403,
421404,
421405,
426012,
426013,
426014,
474275,
474277,
474278,
474295,
1269583,
1324621,
1324641,
1324647,
1324716,
1324733,
},
["Force du sang"] = {
338385,
},
["Service de régisseur : transfert de composants"] = {
338386,
},
["Pierre durcie"] = {
338391,
},
["Protection du vice"] = {
338394,
338396,
},
["Drop Stolen Memento [DNT]"] = {
338398,
},
["Summon Memento [DNT]"] = {
338399,
},
["Invocation d’une image rémanente"] = {
338400,
338402,
338403,
},
["Balayage parasite"] = {
338401,
},
["Refermer les blessures"] = {
338404,
},
["Purification des péchés"] = {
338405,
},
["Vents glaciaires"] = {
338407,
338408,
338412,
338416,
338418,
338420,
338421,
345147,
355055,
355056,
355058,
355059,
355061,
},
["+1 en forge d’Ombreterre"] = {
338413,
},
["Miroir de courtoisie"] = {
338414,
338443,
338497,
338585,
338586,
},
["Torture désinvolte"] = {
338415,
342060,
},
["Ranger le miroir"] = {
338417,
338584,
},
["+1 en alchimie d’Ombreterre"] = {
338422,
},
["Capturer le reflet"] = {
338423,
338583,
},
["+1 en cuisine d’Ombreterre"] = {
338424,
},
["+1 en enchantement d’Ombreterre"] = {
338425,
},
["+1 en ingénierie d’Ombreterre"] = {
338426,
},
["+1 en pêche d’Ombreterre"] = {
338427,
},
["+1 en herboristerie d’Ombreterre"] = {
338428,
},
["+1 en calligraphie d’Ombreterre"] = {
338430,
},
["+1 en joaillerie d’Ombreterre"] = {
338431,
},
["+1 en travail du cuir d’Ombreterre"] = {
338432,
},
["+1 en minage d’Ombreterre"] = {
338433,
},
["+1 en dépeçage d’Ombreterre"] = {
338436,
},
["+1 en couture d’Ombreterre"] = {
338437,
},
["[DNT] Create Lesser Phial"] = {
338441,
},
["[DNT] Cooldown Aura"] = {
338442,
358511,
},
["Cancel All Vanity Auras"] = {
338444,
348832,
},
["Coffre des murmures spectraux"] = {
338446,
},
["Rafraîchissement de l’âme"] = {
338447,
358523,
},
["Atomiseur de bestioles"] = {
338448,
},
["Bras squelettiques allongés"] = {
338449,
},
["Filet fragile"] = {
338450,
},
["Invocation de projectiles de technique de congrégation"] = {
338451,
338478,
},
["Élimination des mastodontes"] = {
338467,
338473,
},
["[DNT] Infectious Attacks"] = {
338475,
342954,
},
["Abandonner la quête ou le véhicule"] = {
338476,
},
["Écho d’Eonar"] = {
338477,
338489,
347458,
347660,
347662,
347663,
347665,
},
["Decoration 2: Quest Complete [DNT]"] = {
338483,
},
["Effet lumineux"] = {
338484,
},
["Invis. quête gormelin"] = {
338485,
},
["Transe de conversion"] = {
338486,
},
["Frénésie débridée"] = {
338492,
338501,
376905,
376907,
},
["Tenir le miroir"] = {
338499,
},
["Brasier en bouteille de Brillétincelle"] = {
338502,
338505,
},
["Réinitialisation de la congrégation"] = {
338503,
},
["Fixation morbide"] = {
338504,
338606,
338610,
343555,
343556,
343558,
},
["Relation symbiotique"] = {
338506,
338507,
474750,
474754,
474760,
1301638,
},
["Chaînes spectrales"] = {
338509,
338514,
},
["Flûte faë"] = {
338511,
338698,
339726,
339733,
},
["Regard de la mort"] = {
338512,
338515,
338524,
},
["Mal débilitant"] = {
338516,
338523,
},
["Glacial Spike Cosmetic"] = {
338517,
346559,
},
["Posséder une flûte faë"] = {
338519,
338521,
339727,
339729,
},
["Increase Danger [DNT]"] = {
338520,
},
["Red Trail [DNT]"] = {
338526,
},
["Sujet : Rahel"] = {
338527,
},
["Sujet : Tête-de-Caillasse"] = {
338528,
},
["Sujet : Simone"] = {
338529,
},
["Sujet : Sybille l’égarée"] = {
338530,
},
["Sujet : Vulca"] = {
338531,
},
["Sujet : Bogdan"] = {
338532,
},
["Sujet : Néméa"] = {
338534,
},
["Sujet : Pélodis"] = {
338535,
},
["Sujet : Sika"] = {
338536,
},
["Sujet : Clora"] = {
338537,
},
["Sujet : Apolon"] = {
338538,
},
["Sujet : Bron"] = {
338539,
},
["Liens du façonneur de chair"] = {
338540,
},
["Sujet : disciple Kosmas"] = {
338541,
},
["Illusion : Colère du vice"] = {
338542,
},
["Sujet : gardienne Kota"] = {
338543,
},
["Sujet : Te’zan"] = {
338544,
},
["Sujet : maître Sha’lor"] = {
338547,
},
["Sujet : Qadarin"] = {
338548,
},
["Sujet : guetteuse Vespérine"] = {
338552,
},
["Convocation des morts"] = {
338553,
},
["Illusion : Tranchant du vice"] = {
338554,
},
["Sujet : Grounoumcrouek"] = {
338555,
},
["Visibility [DNT]"] = {
338557,
},
["Decrease Danger [DNT]"] = {
338558,
},
["Vanish Visual"] = {
338559,
},
["Point d’apparition du mange-vie"] = {
338562,
},
["Peste rémanente"] = {
338566,
},
["Ember Court: Remove Hide Need [DNT]"] = {
338567,
},
["Armure bénie des défunts"] = {
338570,
},
["D’humeur taquine"] = {
338576,
},
["Traumatisme collectif"] = {
338581,
338582,
},
["Statue taillée"] = {
338592,
338594,
338595,
338613,
338713,
341811,
},
["Tir fracassant"] = {
338593,
340641,
},
["Refus de la mort"] = {
338596,
391757,
401304,
401305,
},
["Détruire la clé de tortionnaire"] = {
338603,
},
["Bonus de satisfaction"] = {
338605,
350433,
},
["VIP 3: Quest Complete [DNT]"] = {
338607,
},
["Serment de l’ancien druide"] = {
338608,
338643,
},
["[DNT] Cosmetic - Gormling Burrow"] = {
338611,
338640,
339741,
},
["Trait vicieux"] = {
338615,
},
["Colonie putride palpitante"] = {
338616,
338620,
338623,
353747,
353748,
353749,
},
["Garde de la noblesse"] = {
338618,
},
["Sombre résolution"] = {
338625,
},
["Ailes d’anima"] = {
338626,
},
["Obscurité impénétrable"] = {
338628,
},
["Annulateur de combat 07-X"] = {
338630,
},
["Forme de nuée"] = {
338631,
},
["Scruter Tourment"] = {
338632,
},
["Annulation !"] = {
338633,
},
["Travail d’équipe"] = {
338634,
338635,
1253612,
1253633,
1253635,
1256636,
1256638,
1256641,
},
["Équarrissage"] = {
338636,
},
["Increase Calm [DNT]"] = {
338641,
},
["Increase Excitement [DNT]"] = {
338642,
},
["Testing Complete"] = {
338644,
},
["Capturer les moucherons de braise"] = {
338648,
},
["Increase Cleanliness [DNT]"] = {
338649,
},
["Invocation d’un molosse d’ombre harnaché"] = {
338650,
},
["Étreinte brutale"] = {
338651,
},
["Atomiser les moucherons de braise"] = {
338655,
},
["Main animée"] = {
338656,
340620,
340658,
},
["Cycle de la vie et la mort"] = {
338657,
391969,
400320,
469012,
},
["Breuvage de concentration intense"] = {
338658,
},
["Molosse d’ombre volé"] = {
338659,
},
["Increase Messy [DNT]"] = {
338660,
},
["Vision claire d’Oneth"] = {
338661,
339797,
},
["Aura de mort"] = {
338662,
},
["Cosmetic Steward Sunglasses"] = {
338663,
},
["Prolifération"] = {
338664,
},
["Cognition déformée"] = {
338666,
346468,
},
["Molosse d’ombre oisif"] = {
338667,
},
["Pulsar arcanique primordial"] = {
338668,
338825,
338828,
393960,
393961,
},
["Vol de molosse d’ombre"] = {
338670,
348176,
},
["Défenseur gangrené"] = {
338671,
},
["Tenue protocolaire"] = {
338672,
},
["Tenue détendue"] = {
338673,
},
["Lettre informative, maître des festivités"] = {
338674,
},
["Matériaux d’artisanat récupérés"] = {
338675,
},
["Absorption d’âme"] = {
338676,
},
["Hymne nathrian : Viciendiaire"] = {
338677,
338683,
341728,
341730,
},
["Encre visqueuse"] = {
338682,
},
["Hymne nathrian : Éternombre"] = {
338684,
338685,
341648,
341651,
},
["Hymne nathrian : Brunevide"] = {
338686,
338687,
341637,
341638,
},
["Hymne nathrian : Voilenoir"] = {
338688,
338689,
341714,
341715,
},
["Aspect de brille-sabot"] = {
338691,
338692,
},
["Z-z-z-Zap !"] = {
338699,
338700,
338701,
},
["Chained, Loa (DNT)"] = {
338702,
},
["Charge de zappeur"] = {
338703,
},
["Transmission d’énergie"] = {
338704,
},
["Bouture luxuriante"] = {
338705,
347934,
},
["[INTERNAL] Powerup Exclusion Aura"] = {
338708,
},
["Apparence de vive-pierre"] = {
338711,
},
["Flammes protectrices"] = {
338714,
426313,
},
["Kaja’Esprit !"] = {
338715,
},
["Torche cérémoniale"] = {
338718,
},
["Module de conversion énergétique"] = {
338722,
},
["Accumulation d’énergie"] = {
338724,
},
["Chained Loa, Shadra (DNT)"] = {
338727,
},
["Noyau de centurion instable"] = {
338728,
},
["Anima chargé"] = {
338729,
338731,
},
["Cœur éternellement palpitant"] = {
338733,
347966,
355663,
},
["Lancer de noyau"] = {
338734,
},
["Credit + Play Scene"] = {
338735,
},
["Une petite touche pétillante"] = {
338736,
348800,
348801,
348802,
348803,
},
["[DNT] Reality"] = {
338737,
339197,
},
["Promotion du groupe local"] = {
338740,
},
["Appel divin"] = {
338741,
338748,
},
["Découpe du faucheur"] = {
338742,
},
["Sacrifice de vitalité"] = {
338743,
338746,
},
["Promouvoir le groupe"] = {
338745,
466527,
466534,
1218082,
1218083,
},
["Désactiver le conteneur"] = {
338749,
},
["Activer le conteneur"] = {
338750,
},
["Appel des affamés"] = {
338751,
338761,
},
["Cerf runique majestueux"] = {
338752,
338753,
},
["Apparition de mangeur d’âmes"] = {
338759,
},
["Rogi"] = {
338763,
},
["Grail"] = {
338764,
1221339,
},
["Chiko"] = {
338765,
},
["Ferro"] = {
338766,
},
["Plouk"] = {
338767,
},
["Bouborlin de la Bourbignère III"] = {
338768,
},
["Belvy"] = {
338769,
},
["Wustur"] = {
338770,
},
["Canaï"] = {
338771,
},
["Rakaï"] = {
338772,
},
["Puroval"] = {
338773,
},
["Vairgus"] = {
338774,
},
["Colem"] = {
338775,
},
["Récho"] = {
338776,
},
["Lancer la poursuite"] = {
338777,
},
["Vazar"] = {
338778,
},
["Dobb"] = {
338779,
},
["Plumo"] = {
338780,
},
["Sansou"] = {
338781,
},
["Cape d’âme d’assassin"] = {
338784,
},
["[DNT] Forge Stack Counter"] = {
338785,
},
["[DNT] Forge Cone"] = {
338786,
},
["Mots protecteurs"] = {
338787,
338788,
358829,
},
["Échappement de forge"] = {
338789,
338790,
},
["Promote the Band [DNT]"] = {
338792,
},
["Restauration brisée"] = {
338793,
389824,
},
["Fred"] = {
338794,
},
["Egor"] = {
338795,
},
["Fan de Calice Perdu"] = {
338797,
},
["Machiniste de Calice Perdu"] = {
338798,
},
["Hâte de gangrefeu"] = {
338799,
338804,
389846,
389847,
},
["Mon nom est"] = {
338801,
338805,
338806,
338807,
338808,
338809,
338810,
338811,
338812,
338813,
338814,
338815,
338816,
338817,
338818,
338819,
338820,
338821,
338822,
338823,
338824,
},
["Quest Abandon [DNT]"] = {
338827,
344844,
355470,
355471,
355472,
408142,
1298662,
},
["Infusion verdoyante"] = {
338829,
392410,
},
["Leçon du Titan noir"] = {
338831,
},
["Vision de croissance sans fin"] = {
338832,
},
["Consommation vorace"] = {
338835,
},
["Régurgitation instable"] = {
338840,
338844,
},
["Invocation de projectiles de congrégation - brassard"] = {
338841,
},
["Invocation de projectiles de congrégation - brassard"] = {
338842,
338843,
},
["Enchaînement osseux"] = {
338846,
},
["Échine rampante"] = {
338848,
339122,
},
["Ossements incontrôlables"] = {
338849,
339239,
339240,
339241,
339252,
},
["Seigneur des déchus"] = {
338850,
},
["Implantation"] = {
338852,
338916,
440118,
455496,
},
["Vents affligés"] = {
338854,
339039,
339040,
},
["Graines de chagrin"] = {
338855,
},
["Complainte du sanctum déchu"] = {
338856,
339023,
},
["Poing en pierre"] = {
338858,
342425,
342599,
357218,
1237071,
},
["Vase dégoulinante"] = {
338860,
338861,
},
["Moisson d’envie"] = {
338862,
338869,
338874,
},
["Déflagration rocheuse"] = {
338864,
},
["Placement de charge"] = {
338866,
},
["Déluge de pierres"] = {
338867,
369465,
369466,
},
["Profonde torpeur"] = {
338868,
},
["Tourbière"] = {
338870,
},
["Fange durcie"] = {
338872,
},
["Crasse concentrée"] = {
338901,
338902,
338905,
},
["Porte-rage"] = {
338904,
338913,
},
["Refuge des Damnés"] = {
338907,
339676,
354444,
},
["[DNT] Menacing Stance"] = {
338908,
},
["Hymne de sagesse"] = {
338909,
},
["Hymne d’humilité"] = {
338910,
},
["Hymne de courage"] = {
338912,
},
["Réciter"] = {
338915,
},
["[DNT] Teleport to Quest Start"] = {
338918,
341583,
341930,
344459,
},
["Apparition de goinfre bordemonde"] = {
338919,
},
["Filtrage d’air personnel"] = {
338920,
},
["Sécrétion gluante"] = {
338921,
442627,
442628,
},
["Fermoir garde-âme"] = {
338922,
353743,
},
["Trait de terreur"] = {
338923,
},
["Marteau de vindicte"] = {
338925,
338931,
338932,
390523,
405397,
},
["Ombres gémissantes"] = {
338926,
},
["Énergies curatives"] = {
338927,
},
["Attrape !"] = {
338934,
339033,
465297,
},
["Tranche-pétales"] = {
338935,
},
["Feuille affilée"] = {
338940,
338941,
},
["[DNT] Scene - Kyrian Abduction"] = {
338942,
},
["Protection camouflée"] = {
338945,
},
["Marque de l’Accusatrice"] = {
338947,
},
["Cape de subterfuge de V’lara"] = {
338948,
338949,
347985,
347986,
},
["Dissipation de protection"] = {
338954,
},
["Injection acide"] = {
338955,
},
["Invocation de Xandria"] = {
338961,
},
["Assaut barbelé"] = {
338962,
338967,
},
["Sombre confession"] = {
338964,
338999,
339005,
},
["Anima régénérateur"] = {
338965,
},
["Corps éphémère"] = {
339006,
},
["Cri ahurissant"] = {
339007,
},
["Corps résonnant"] = {
339010,
},
["Grande rupture"] = {
339012,
341784,
},
["Fureur de Draka"] = {
339014,
339017,
339022,
},
["Émanations d’effroi"] = {
339015,
},
["Explosion régalienne"] = {
339016,
344933,
},
["Marque d’affaiblissement"] = {
339018,
},
["Bénédiction sauvage"] = {
339019,
},
["Morsure de dragon"] = {
339021,
},
["Effigie éphémère"] = {
339024,
347961,
},
["Effigie résonnante"] = {
339026,
347960,
},
["Morsure revitalisante"] = {
339028,
339031,
},
["Âme lourde"] = {
339032,
},
["Âme légère"] = {
339034,
},
["Pesée des âmes"] = {
339035,
},
["Appels de congrégation"] = {
339036,
339037,
339038,
339041,
},
["Appel de couvelins"] = {
339042,
},
["Créer un appel de la domination"] = {
339047,
},
["Parole démoniaque"] = {
339048,
339051,
},
["[DNT] Flagquest: Death Gate"] = {
339050,
},
["Souvenir de la fureur d’Ursoc"] = {
339056,
345048,
},
["Troisième œil du Geôlier"] = {
339058,
},
["Libération surpuissante"] = {
339059,
339061,
},
["Étreinte imprégnée de loofa"] = {
339060,
},
["Héritage du dormeur"] = {
339062,
},
["Volonté de l’ordre naturel"] = {
339063,
},
["[DNT] Pillar Respawn Knockback"] = {
339071,
},
["[DNT] Pillar Destruction FX"] = {
339072,
},
["[DNT] Clearquest: Death Gate"] = {
339074,
},
["Apparence de commando"] = {
339076,
},
["Téléportation : zone B"] = {
339079,
},
["Jaillissement d’anima"] = {
339080,
},
["Téléportation : zone C"] = {
339081,
},
["Scenario Trigger Area"] = {
339090,
339135,
339136,
346397,
},
["Fin de la quête « Droit au cœur », nouvelle chambre"] = {
339092,
},
["[DNT] Set Accomplishment - Revendreth"] = {
339094,
},
["[DNT] Set Accomplishment - Maldraxxus"] = {
339095,
},
["[DNT] Set Accomplishment - Bastion"] = {
339096,
},
["[DNT] Set Accomplishment - Ardenweald"] = {
339097,
},
["Ping Ruiners"] = {
339101,
339117,
},
["Anima incendiaire"] = {
339102,
339103,
339106,
339107,
},
["Runecarver Unlock - Teleport Player (DNT)"] = {
339104,
},
["Conversation scénique 01 JdR"] = {
339108,
},
["Harmonisation de l’esprit"] = {
339109,
},
["Noble sauf-conduit"] = {
339111,
},
["Sculpte-cœur"] = {
339112,
},
["Projectiles du cœur"] = {
339115,
339116,
},
["Transfert du cœur"] = {
339118,
},
["Pure concentration"] = {
339124,
},
["Remove Disguise"] = {
339125,
},
["Mandat impérial"] = {
339126,
},
["Insensible aux améliorations de caractéristiques"] = {
339127,
},
["Célérité corrompue"] = {
339130,
},
["Soumission aux ténèbres"] = {
339132,
339133,
},
["Appétit du prédateur dominant"] = {
339139,
339140,
391881,
391882,
},
["Œil de symétrie effroyable"] = {
339141,
339142,
339143,
},
["Bibelot œil-de-chat"] = {
339144,
339145,
},
["Égarement dans les ténèbres"] = {
339149,
389849,
},
["Équipes de purotins"] = {
339150,
},
["Assaut féroce"] = {
339151,
389977,
},
["Clear All Cleaning Tracking Quests [DNT]"] = {
339152,
},
["Flèches venimeuses"] = {
339155,
},
["Pas de parachute"] = {
339158,
},
["Mode facile"] = {
339161,
},
["Fontaine crasseuse"] = {
339168,
},
["Miasme toxique"] = {
339169,
339173,
},
["Invocation de Kyrian"] = {
339171,
355116,
355117,
358877,
},
["Téléportation aux confins du monde"] = {
339177,
},
["Jet nocif"] = {
339179,
339180,
},
["Heurt à la chaîne (immobilisation)"] = {
339181,
},
["Requiem élyséen"] = {
339182,
},
["Extraction essentielle"] = {
339183,
},
["Moisson généreuse"] = {
339185,
},
["Fracas des vagues"] = {
339186,
339187,
382040,
382041,
},
["Saignement à la chaîne"] = {
339189,
},
["[DNT] Kill Credit: Chest 2"] = {
339191,
},
["[DNT] Kill Credit: Chest 3"] = {
339192,
},
["[DNT] Kill Credit: Mantle"] = {
339198,
},
["Renvoi de Mograine"] = {
339200,
},
["Kill Credit: All Jars [DNT]"] = {
339204,
},
["Kill Credit: 1 Jar [DNT]"] = {
339205,
},
["Gelée vivante"] = {
339206,
343785,
343786,
343787,
},
["Flacon de vile résistance"] = {
339227,
},
["Danse avec le destin"] = {
339228,
389978,
},
["Blessure ouverte"] = {
339229,
410147,
},
["Glaive dentelé"] = {
339230,
390154,
390155,
},
["Brasier grandissant"] = {
339231,
390158,
},
["Abomination - visuel - accessoire - pack d’ingénieur"] = {
339233,
},
["Lumière d’expiation"] = {
339234,
339235,
},
["Abomination - visuel - accessoire - pack d’aile"] = {
339236,
},
["Stalker Visual"] = {
339238,
},
["Sujet : Ashraka"] = {
339245,
},
["Sujet : Croque-les-Os"] = {
339246,
},
["Sujet : Talethi"] = {
339247,
},
["Sujet : Xertora"] = {
339248,
},
["Sujet : Sacaclac"] = {
339249,
},
["Sujet : Velkein"] = {
339250,
},
["Malveillante"] = {
339254,
},
["Request of the Highlord Conversation"] = {
339255,
},
["Contrôleur de collision de piédestal"] = {
339258,
},
["Verdict transperçant"] = {
339259,
},
["Frappe malveillante"] = {
339260,
339263,
339266,
},
["Invocation d’un objet de collision"] = {
339261,
366152,
367430,
1271468,
1312653,
1312874,
},
["Avantage du tireur d’élite"] = {
339264,
339284,
},
["Renom du vétéran"] = {
339265,
339267,
},
["Caparaçon de la Lumière"] = {
339268,
},
["Barrière résolue"] = {
339272,
389359,
},
["Abats explosifs"] = {
339277,
},
["Appel de Lysonia"] = {
339278,
},
["Cache clandestine"] = {
339280,
},
["Vitalité accrue"] = {
339282,
339298,
386613,
386614,
},
["[DNT] Apply Phase"] = {
339285,
},
["Transformation de Mortanis"] = {
339286,
},
["Invocation d’abats"] = {
339287,
},
["Aperçu des ténèbres"] = {
339290,
339323,
},
["9.0 Oribos intro - Activate Revendreth Gate - Credit"] = {
339294,
},
["[DNT] Combine Scrolls"] = {
339296,
},
["[DNT] Summon Alderyn"] = {
339299,
339300,
},
["Ronces de froidure éternelle"] = {
339301,
339303,
339309,
},
["Gorm explosif"] = {
339302,
},
["Charge de retour de Frappes rapides"] = {
339308,
},
["[DNT] Summon Myn'ir"] = {
339310,
339312,
},
["Kaal Draven Conversation 1"] = {
339314,
},
["Bénédictions résonnantes"] = {
339316,
387801,
},
["Liberté résonnante"] = {
339321,
394454,
},
["Allumage du brasero"] = {
339327,
1302887,
},
["[DNT] Kill Credit: Restore Instructor"] = {
339328,
},
["Sagacité de Norgannon"] = {
339340,
339443,
339445,
},
["Tombée de la nuit"] = {
339342,
},
["Murmures dans les ténèbres"] = {
339343,
},
["Jugement de l’Arbitre"] = {
339344,
339560,
339567,
339675,
},
["Proclamation de Sephuz"] = {
339348,
339463,
345675,
},
["Appât fantasmatique stable"] = {
339351,
339360,
},
["[DNT] Summon Oculus"] = {
339356,
339357,
},
["Resting Book [DNT]"] = {
339362,
},
["Vérification de haut fait d’Altimor le Veneur - Margore"] = {
339363,
},
["Haut fait d’Altimor le Veneur - Margore terminé"] = {
339365,
},
["[DNT] Phase: Acolyte's Corpse"] = {
339366,
},
["Châtiment éprouvant"] = {
339370,
},
["Chitine impénétrable"] = {
339373,
},
["Sillage de la vérité"] = {
339374,
339376,
383350,
383351,
403695,
403696,
},
["Harmonie des Tortollans"] = {
339377,
},
["Ombre de terreur"] = {
339379,
},
["Semé !"] = {
339394,
},
["Vérification de haut fait d’Altimor le Veneur - Bargast"] = {
339395,
},
["Haut fait d’Altimor le Veneur - Bargast terminé"] = {
339396,
},
["Vent régénérant"] = {
339399,
339400,
385539,
385540,
},
["Vérification de haut fait d’Altimor le Veneur - Hecutis"] = {
339401,
},
["Salve de Vicecœur"] = {
339402,
339405,
339407,
339409,
339410,
},
["Haut fait d’Altimor le Veneur - Hecutis terminé"] = {
339403,
},
["Enquête ouverte"] = {
339404,
429556,
},
["Case Closed [DNT]"] = {
339406,
},
["Élan démoniaque"] = {
339411,
339412,
},
["En cavale"] = {
339413,
},
["Cancel Case Aura [DNT]"] = {
339414,
},
["Ancre d’atterrissage"] = {
339422,
},
["Fournaise d’âme"] = {
339423,
339424,
391165,
391166,
391172,
},
["Vide affamé"] = {
339426,
339958,
339969,
339980,
345218,
345219,
445428,
},
["Orbe affamé"] = {
339427,
339490,
339493,
},
["Détacher le cadavre"] = {
339428,
},
["Explosion de carcan de pierre"] = {
339430,
339437,
340038,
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
["[DNT] Vorkai Run to Spawn"] = {
339435,
},
["Mots magiques"] = {
339436,
339438,
339477,
339491,
},
["[DNT] Ping Instructor"] = {
339442,
},
["[DNT] Ping Tap List"] = {
339449,
1258868,
},
["Appeler Sabrina"] = {
339451,
339456,
},
["Plume précieuse"] = {
339452,
},
["Explosion lige-ténèbres"] = {
339453,
339454,
339789,
339790,
},
["Œillade corruptrice"] = {
339455,
},
["Résilience du chasseur"] = {
339459,
339461,
},
["Commande de sculpture"] = {
339466,
},
["Récupération de tome"] = {
339467,
},
["Surprise 9: Quest Complete [DNT]"] = {
339468,
},
["Ténèbres essoufflées"] = {
339471,
339474,
339478,
341850,
},
["Holding Torch [DNT]"] = {
339473,
},
["Tout annuler"] = {
339479,
},
["Agonie continue"] = {
339481,
},
["Ablation d’anima"] = {
339483,
339489,
339514,
339519,
},
["Protection de basalte"] = {
339486,
},
["Génération d’évènement"] = {
339487,
345336,
359500,
374063,
},
["Protection de granit"] = {
339494,
},
["Déploiement - Choix de la congrégation pour personnage alternatif"] = {
339497,
},
["Déploiement - Choix de la congrégation - Quête pour personnage alternatif"] = {
339499,
},
["Malignité concentrée"] = {
339500,
399668,
},
["[DNT] Loot Aura"] = {
339502,
339503,
},
["Forge Éternelle -> Chapelle de Miri"] = {
339504,
},
["Essence de démon fantasmatique"] = {
339507,
},
["Chapelle de Miri -> Forge Éternelle"] = {
339512,
},
["Mine champignon"] = {
339513,
340851,
},
["Linceul scintillant"] = {
339516,
},
["Commandement vertueux"] = {
339518,
339664,
339669,
383304,
383305,
383307,
},
["Theater of Pain Ghostly Visual"] = {
339520,
},
["Épreuve : Alderyn et Myn’ir"] = {
339523,
},
["Échos du carnage - cible d’entraînement de gladiateur (1 cible 2)"] = {
339524,
},
["9.0 Maw - Torghast - Grant StatSoulkeeper"] = {
339526,
},
["Échos du carnage - cible d’entraînement de gladiateur (2 cible 1)"] = {
339530,
},
["Justification du templier"] = {
339531,
383274,
},
["Éradication désespérée"] = {
339532,
339534,
339579,
},
["NPE - Horde - General Aura"] = {
339533,
},
["Téléportation en lieu sûr"] = {
339535,
},
["[DNT] Carrying Crate"] = {
339539,
404036,
422098,
},
["Transmutation de stygies"] = {
339541,
339549,
},
["[DNT] Ping Vehicle"] = {
339542,
1289157,
},
["[DNT] Fade to Black"] = {
339543,
339544,
339761,
339763,
351474,
351475,
360055,
360056,
365580,
365581,
366208,
366209,
366973,
366997,
369445,
422408,
422411,
447184,
473865,
473866,
1223128,
1247586,
1247587,
1247589,
1247590,
1293629,
},
["Écho de bataille"] = {
339550,
},
["Invocation d’un écho de gladiateur"] = {
339551,
339566,
339792,
339802,
339804,
339807,
339808,
339809,
339853,
},
["Vigueur du guépard"] = {
339558,
},
["Disparition de l’écho de bataille"] = {
339561,
},
["Fed Oats (DNT)"] = {
339562,
},
["Roses sanguines fanées"] = {
339563,
},
["Bouquet de roses sanguines fanées"] = {
339565,
},
["Esprit embrasé"] = {
339570,
341741,
},
["Récupérer un rampant"] = {
339571,
339572,
},
["Échos du carnage"] = {
339573,
339575,
339759,
},
["Bouquet de roses sanguines en fleur"] = {
339574,
},
["Éclair flétrissant"] = {
339576,
386976,
},
["Fruit du sang"] = {
339578,
},
["Cancel Drust Vacuum [DNT]"] = {
339580,
},
["Transmutation d’anima"] = {
339581,
339648,
},
["Déploiement - Congrégation - Quête de rédemption"] = {
339582,
339773,
339774,
339775,
},
["Groomed Blanchy (DNT)"] = {
339583,
},
["Muselière démoniaque"] = {
339587,
339589,
388111,
394933,
1266329,
1266616,
},
["Vicéquin Blanchette"] = {
339588,
},
["Jeune aile de l’effroi peau-de-pierre"] = {
339590,
},
["Jeune araignée à pointe rouge"] = {
339591,
},
["Plume égarée"] = {
339593,
},
["Blanchy Horseshoes (DNT)"] = {
339594,
},
["Watered Blanchy (DNT)"] = {
339595,
},
["Blanket for Blanchy (DNT)"] = {
339597,
},
["[DNT] Detection Circle"] = {
339598,
},
["Massacrer la proie"] = {
339599,
345424,
345425,
},
["Pierre fracturée"] = {
339600,
339601,
339602,
455971,
},
["Revers de pierre"] = {
339604,
},
["Conversation - infernaux de l’Antre vaincus"] = {
339616,
},
["Force écrasante"] = {
339617,
},
["Étripeur d’espoir"] = {
339619,
},
["Explosion [DNT]"] = {
339624,
339628,
},
["Gate Aura"] = {
339627,
},
["Summon Sentry Blair"] = {
339630,
},
["Summon Sentry"] = {
339631,
339641,
},
["Gobeur arboricole"] = {
339632,
},
["Conversation - approche de Kel’Thuzad"] = {
339633,
},
["Dégâts de zone d’Âme lacérée"] = {
339638,
},
["Summon Sentry Lenuvas"] = {
339640,
},
["Vampire Barrel [DNT]"] = {
339653,
},
["Traqueurs carnivores"] = {
339656,
339673,
386194,
386195,
},
["Ravitaillement en décorations"] = {
339657,
},
["Hache spectrale"] = {
339658,
339660,
},
["[DNT] Ping Acolyte"] = {
339659,
339662,
339666,
339667,
},
["Cleaning Complete: Decorations [DNT]"] = {
339661,
},
["Ombres mordantes"] = {
339663,
},
["Infusion de rubis"] = {
339665,
339702,
},
["Le Comte"] = {
339668,
339705,
},
["Hurleuse de Tombe-Vice"] = {
339670,
353587,
},
["Vamp"] = {
339671,
},
["Rokaï"] = {
339674,
},
["Lente de sang"] = {
339677,
},
["Destinée errante"] = {
339681,
339754,
339758,
},
["Summon Stone Fiend [DNT]"] = {
339687,
},
["Faiblesse : bassin caustique"] = {
339688,
},
["[DNT] DK Channel"] = {
339689,
},
["Instakill [DNT]"] = {
339691,
339696,
408587,
},
["Danger : sol givrant"] = {
339692,
},
["Réintégrer la congrégation des Kyrians"] = {
339694,
360991,
},
["Souffle rassasiant"] = {
339695,
339703,
},
["Lumière scintillante"] = {
339698,
339699,
339700,
},
["Appétit féroce"] = {
339704,
},
["Charge fantôme"] = {
339706,
339751,
},
["Kill Credit: Lost Sinstone"] = {
339710,
},
["[DNT] Create Scroll"] = {
339711,
},
["Lumière resplendissante"] = {
339712,
339744,
390765,
392902,
392903,
},
["Ruée galopante"] = {
339713,
340415,
},
["Invocation d’un écho de chevaucheur de taureau"] = {
339714,
339887,
340366,
},
["[DNT] Summon Goliath"] = {
339715,
},
["[DNT] Dispel Disguise"] = {
339716,
},
["Invocation d’arsenal"] = {
339717,
},
["[DNT] Summon Praetor"] = {
339719,
},
["[DNT] Summon Phalynx"] = {
339720,
},
["Jeune rampant des marais"] = {
339722,
},
["Lanterne étoilée"] = {
339723,
},
["Météore destructeur"] = {
339728,
342544,
},
["Ravitaillement en divertissements"] = {
339730,
},
["Cleaning Complete: Entertainment [DNT]"] = {
339732,
},
["Apples for Blanchy (DNT)"] = {
339734,
},
["Guérison de la Rêveuse"] = {
339735,
339738,
},
["Appliquer le charme"] = {
339739,
},
["Arrow [DNT]"] = {
339740,
456279,
472277,
},
["Œuf de l’Antre"] = {
339743,
339752,
},
["[DNT] Create Book"] = {
339748,
},
["[DNT] Create Quill"] = {
339749,
},
["Union bestiale"] = {
339750,
},
["Réintégrer la congrégation des Venthyrs"] = {
339755,
361037,
},
["Réintégrer la congrégation des Nécro-seigneurs"] = {
339756,
361036,
},
["Réintégrer la congrégation des Faë nocturnes"] = {
339757,
361038,
},
["[DNT] Soulseeker Crystal Charge"] = {
339760,
},
["Get Grooming Brush (DNT)"] = {
339765,
},
["Âme du tyran"] = {
339766,
339784,
},
["Skip Oribos Intro (DNT)"] = {
339771,
},
["[DNT] Kill Credit: Soulseeker Crystal Charged"] = {
339779,
},
["Primus Staff Cosmetic"] = {
339780,
},
["Get Horseshoe (DNT)"] = {
339785,
},
["Cleaning Complete: Refreshments [DNT]"] = {
339786,
},
["Ravitaillement en rafraîchissements"] = {
339787,
},
["Inspiration profonde"] = {
339793,
339794,
},
["Perception d’Oneth"] = {
339800,
},
["Fureur trahie"] = {
339801,
339815,
339822,
339834,
},
["Horde de rats"] = {
339803,
},
["Mutilation de rat de l’Antre"] = {
339820,
339828,
},
["Retrieve Staff Cosmetic"] = {
339829,
},
["Bâton du Primat équipé"] = {
339831,
},
["Cleaning Complete: Security [DNT]"] = {
339837,
},
["Ravitaillement en sécurité"] = {
339839,
},
["Bond de rat de l’Antre"] = {
339844,
354346,
},
["Commando gangrené"] = {
339845,
339848,
},
["Sol désavoué"] = {
339846,
339847,
},
["Toast: Amenities - Decoration 1 (Fires) [DNT]"] = {
339850,
351055,
},
["Toast: Amenities - Decoration 2 (Memories) [DNT]"] = {
339851,
},
["Toast: Amenities - Decoration 2 (Thief) [DNT]"] = {
339852,
},
["Toast: Amenities - Decoration 3 (Mirrors) [DNT]"] = {
339854,
},
["Toast: Amenities - Decoration 3 (Prisoners) [DNT]"] = {
339855,
},
["Toast: Amenities - Entertainment 1 (Quiz) [DNT]"] = {
339856,
},
["Toast: Amenities - Entertainment 1 (Ritual) [DNT]"] = {
339857,
},
["Toast: Amenities - Entertainment 2 (Cleaner) [DNT]"] = {
339858,
},
["Toast: Amenities - Entertainment 2 (Ride Gorm) [DNT]"] = {
339859,
},
["Toast: Amenities - Entertainment 3 (Band) [DNT]"] = {
339860,
},
["Toast: Amenities - Entertainment 3 (Dance) [DNT]"] = {
339861,
},
["Toast: Amenities - Refreshment 1 (Serve Tea) [DNT]"] = {
339863,
351076,
},
["Toast: Amenities - Refreshment 2 (Food Fight) [DNT]"] = {
339864,
},
["Toast: Amenities - Refreshment 2 (Waiter) [DNT]"] = {
339865,
},
["Toast: Amenities - Refreshment 3 (Forage) [DNT]"] = {
339866,
},
["Toast: Amenities - Refreshment 3 (Planters) [DNT]"] = {
339867,
},
["Toast: Surprise 1 [DNT]"] = {
339868,
},
["Toast: Surprise 8 [DNT]"] = {
339875,
},
["Toast: Surprise 9 [DNT]"] = {
339876,
},
["Toast: Surprise 10 [DNT]"] = {
339877,
},
["Toast: Surprise 12 [DNT]"] = {
339879,
},
["Toast: Surprise 13 [DNT]"] = {
339880,
},
["Toast: Surprise 14 [DNT]"] = {
339881,
},
["Toast: Surprise 15 [DNT]"] = {
339882,
},
["Énorme orbe d’anima"] = {
339883,
339884,
},
["Infection d’anima"] = {
339885,
},
["Dévastation fourbe"] = {
339890,
},
["Choc dévorant"] = {
339891,
},
["Restes cendrés"] = {
339892,
387252,
},
["Répétition de décret"] = {
339895,
},
["Moteur à combustion"] = {
339896,
339986,
},
["Tourment de l’inquisiteur"] = {
339900,
},
["Effet visuel de téléporteur"] = {
339902,
340888,
},
["Margrave Sin’dane"] = {
339909,
},
["On Spawn, Revendreth Soul Shader [DNT]"] = {
339915,
},
["Lance de la destinée"] = {
339916,
339917,
339919,
339953,
340142,
343479,
},
["Traînée nécromantique"] = {
339918,
339968,
391964,
391979,
391980,
},
["Focalisation de tireur de précision"] = {
339920,
},
["Mantelet de victoire éternelle"] = {
339923,
},
["Projectiles brutaux"] = {
339924,
339928,
339929,
},
["Réverbérations destructrices"] = {
339939,
},
["Abandon de quête - Audience avec l’Arbitre"] = {
339940,
},
["Soul Well Credit"] = {
339941,
},
["Équilibre de toutes choses"] = {
339942,
339943,
339946,
394048,
394049,
394050,
},
["Morsure de phalynx"] = {
339947,
},
["Paix troublée"] = {
339948,
},
["Lieur de rêve usé"] = {
339949,
340049,
},
["Friandise pour volion"] = {
339950,
},
["Aerial Offensive Target Aura"] = {
339951,
},
["Lacération métallique"] = {
339954,
},
["Anima Spawn"] = {
339955,
},
["Destrier antrelige"] = {
339956,
},
["Main d’Hrestimorak"] = {
339957,
},
["Rugissement dominant"] = {
339960,
1291543,
},
["[DNT] Placeholder RTC : Kel'Thuzad Defeated"] = {
339964,
},
["Brumes apaisantes"] = {
339966,
339978,
},
["Troisième œil"] = {
339970,
},
["Enchaînement fatal"] = {
339973,
},
["P’tit Yeul"] = {
339976,
},
["Célérité animatique"] = {
339977,
340139,
340141,
},
["Lecteur assidu"] = {
339979,
340020,
},
["Émile Feuille"] = {
339981,
},
["Groutte"] = {
339982,
},
["Bulbizarb"] = {
339983,
},
["Dévouement intact"] = {
339987,
339990,
387814,
387815,
},
["Conversation de l’armistice"] = {
339988,
},
["Téléportation gorge-sang"] = {
339989,
},
["Conversation du dénouement"] = {
339993,
},
["Choose Bastion (DNT)"] = {
339995,
},
["Despawn [DNT]"] = {
339996,
345212,
1264635,
},
["Bondisseur lumirune"] = {
339997,
},
["Bondisseur des brumes"] = {
339998,
},
["Amasseur de Lumefronde"] = {
339999,
},
["Choose Maldraxxus (DNT)"] = {
340001,
},
["Monsieur Réginald"] = {
340002,
},
["Conversation de la rédemption de Balmedar"] = {
340003,
},
["Choose Ardenweald  (DNT)"] = {
340005,
},
["Choc vengeur"] = {
340006,
340007,
},
["Choose Revendreth (DNT)"] = {
340008,
},
["Rempart d’anima"] = {
340011,
340015,
},
["Châtiment des coupables"] = {
340012,
},
["Shadowlands Alt Check (DNT)"] = {
340017,
340497,
344434,
},
["Dévorer les vices"] = {
340019,
},
["Kel’Thuzad vaincu"] = {
340021,
},
["Certificat de majordome purotin"] = {
340022,
},
["Défenseur résolu"] = {
340023,
385422,
},
["Nika"] = {
340024,
},
["Gémissement de peine"] = {
340026,
347751,
},
["Regard scrutateur intense"] = {
340028,
},
["Décret royal"] = {
340030,
340147,
},
["Fixation aveugle"] = {
340032,
},
["Précision puissante"] = {
340033,
},
["Espauliers impériaux"] = {
340035,
},
["Carcan de pierre instable"] = {
340037,
},
["Aerial Offensive Disable Target Aura"] = {
340039,
},
["Marque d’infernal"] = {
340041,
340045,
340048,
387475,
387476,
387478,
},
["Cryptogramme de dissimulation"] = {
340046,
340050,
},
["Stylish Parasol - WIP"] = {
340052,
},
["Bague de rage"] = {
340053,
},
["Green Parasol - WIP"] = {
340054,
},
["Purple Party Parasol - WIP"] = {
340055,
},
["Perce-cœur"] = {
340058,
393718,
},
["Aperçu éphémère de Lycara"] = {
340059,
340060,
},
["Secouer"] = {
340062,
444659,
444841,
454765,
1254354,
1254378,
},
["Réserve de ressentiment"] = {
340063,
},
["Vérification de critères"] = {
340064,
},
["Marche-mort touché par le vice"] = {
340068,
},
["Rot d’organes"] = {
340071,
340072,
340073,
},
["Marque du maître assassin"] = {
340076,
340094,
},
["Plume de dragon vigoureuse"] = {
340077,
},
["Minuscule lame toxique"] = {
340078,
343474,
381800,
},
["Essence de croc-de-sang"] = {
340079,
},
["Brigand audacieux"] = {
340081,
340426,
381797,
},
["Lame-du-destin"] = {
340082,
381673,
},
["Insigne des Zoldyck"] = {
340083,
},
["Écusson de Marchesoir"] = {
340084,
},
["Osier de Vertepeau"] = {
340085,
340573,
386823,
394131,
},
["Charme fourbe"] = {
340086,
340580,
},
["Tromblon caché"] = {
340088,
340587,
},
["Irrévocabilité"] = {
340089,
382525,
395717,
395718,
395721,
395722,
},
["Fragment d’âme d’Akaari"] = {
340090,
341111,
},
["Les putrides"] = {
340091,
341134,
382015,
394203,
},
["Piste d’astralène"] = {
340093,
},
["Conduits de purification"] = {
340095,
340098,
},
["Capture de luisant"] = {
340097,
},
["Dead End 1 [DNT]"] = {
340099,
},
["Capture d’astralène"] = {
340101,
},
["Lié par l’anima"] = {
340103,
340106,
},
["Capturée"] = {
340104,
},
["Épreuve : Corinth le Pleutre"] = {
340105,
},
["Épreuve : Cauchemar brise-écorce"] = {
340108,
},
["Le Nécronom-i-miam"] = {
340110,
340118,
340161,
340183,
340184,
341640,
},
["Dead End 2 [DNT]"] = {
340113,
},
["Angoisse enrageante"] = {
340117,
},
["Dead End 3 [DNT]"] = {
340123,
},
["Dead End 4 [DNT]"] = {
340124,
},
["Dead End 5 [DNT]"] = {
340125,
},
["Return 2 [DNT]"] = {
340126,
},
["Return 3 [DNT]"] = {
340127,
},
["Return 4 [DNT]"] = {
340128,
},
["Return 5 [DNT]"] = {
340129,
},
["[DNT] Credit: Domination Blade"] = {
340131,
},
["Invocation de belligérant fantomatique"] = {
340132,
},
["Ornate Mirror [DNT]"] = {
340133,
},
["Tourbillon lamevent"] = {
340144,
},
["Trousse de réparation de ceinture"] = {
340145,
344041,
},
["Attaques chargées"] = {
340146,
340148,
},
["Bond céleste"] = {
340149,
},
["[DNT] Waves Done Ping"] = {
340150,
},
["[DNT] Prereq: Broker Caravan"] = {
340151,
},
["Éclats de stygies"] = {
340152,
},
["Ailes kyrianes régurgitées"] = {
340153,
340155,
340156,
},
["Lance céleste"] = {
340154,
340157,
},
["Robustignon délicieux"] = {
340158,
},
["Pierre de service"] = {
340159,
340217,
340223,
340454,
340457,
340462,
340463,
},
["Souffle radieux"] = {
340160,
340163,
340469,
},
["Caractignon savoureux"] = {
340162,
},
["Récupération d’enseignements"] = {
340164,
340181,
340187,
340195,
},
["Éruption cristalline"] = {
340165,
443494,
},
["Flottaison fongique"] = {
340167,
340173,
340178,
340179,
},
["Piétiné !"] = {
340168,
},
["[DNT] Lich Visual"] = {
340175,
},
["Explosion de bombe runique"] = {
340176,
},
["Yeux de la liche"] = {
340177,
},
["Fiole de ténèbres déchaînées"] = {
340180,
340182,
},
["Été prolongé"] = {
340185,
},
["Orgueilleux"] = {
340186,
340384,
340880,
342333,
},
["Bassin de radiance"] = {
340189,
340470,
},
["Blessure mortifère"] = {
340190,
},
["Radiance régénératrice"] = {
340191,
340471,
},
["Puissance pieuse"] = {
340192,
340193,
},
["Ingrédients spéciaux"] = {
340196,
340198,
340199,
},
["Crépitation de l’Antre"] = {
340197,
340201,
341617,
},
["Pierre de foyer de Nécro-seigneur"] = {
340200,
346060,
},
["Malédiction du pacte de Rénagal"] = {
340202,
},
["Discernement sacré"] = {
340203,
340212,
340214,
},
["[DNT] Broker Caravan"] = {
340205,
},
["Malédiction persistante de Teramanik"] = {
340206,
},
["Éclair d’anima"] = {
340207,
},
["Planque patiente"] = {
340215,
340216,
340220,
},
["Clarté retentissante"] = {
340218,
},
["Remove Aura-Learn Special Recipes - Inscription Ardenweald"] = {
340221,
},
["Âme paisible"] = {
340222,
},
["Mutilation implacable"] = {
340224,
340226,
340228,
340236,
340240,
},
["Dîme d’âme"] = {
340229,
340238,
},
["Remove Aura-Learn Special Recipes - Alchemy Revendreth"] = {
340230,
},
["Remove Aura-Learn Special Recipes - Blacksmithing Revendreth"] = {
340231,
},
["Remove Aura-Learn Special Recipes - Cooking Revendreth"] = {
340232,
},
["Remove Aura-Learn Special Recipes - Enchanting Ardenweald"] = {
340233,
},
["Remove Aura-Learn Special Recipes - Engineering Ardenweald"] = {
340234,
},
["Remove Aura-Learn Special Recipes - Jewelcrafting Revendreth"] = {
340235,
},
["Remove Aura-Learn Special Recipes - Leatherworking Revendreth"] = {
340237,
},
["Remove Aura-Learn Special Recipes - Tailoring Revendreth"] = {
340239,
},
["Marmite de la tourbière"] = {
340241,
},
["Grant Covenant Spells (DNT)"] = {
340243,
},
["Remove Aura-Learn Special Recipes - Cooking Ardenweald"] = {
340244,
},
["Remove Aura-Learn Special Recipes - Blacksmithing Ardenweald"] = {
340245,
},
["Remove Aura-Learn Special Recipes - Alchemy Ardenweald"] = {
340246,
},
["Remove Aura-Learn Special Recipes - Tailoring Ardenweald"] = {
340247,
},
["Remove Aura-Learn Special Recipes - Leatherworking Ardenweald"] = {
340248,
},
["Remove Aura-Learn Special Recipes - Jewelcrafting Ardenweald"] = {
340249,
},
["Remove Aura-Learn Special Recipes - Cooking Bastion"] = {
340250,
},
["Remove Aura-Learn Special Recipes - Blacksmithing Bastion"] = {
340251,
},
["Remove Aura-Learn Special Recipes - Alchemy Bastion"] = {
340252,
},
["Remove Aura-Learn Special Recipes - Inscription Bastion"] = {
340253,
},
["Remove Aura-Learn Special Recipes - Engineering Bastion"] = {
340254,
},
["Remove Aura-Learn Special Recipes - Enchanting Bastion"] = {
340255,
},
["Remove Aura-Learn Special Recipes - Tailoring Bastion"] = {
340256,
},
["Remove Aura-Learn Special Recipes - Leatherworking Bastion"] = {
340257,
},
["Remove Aura-Learn Special Recipes - Jewelcrafting Bastion"] = {
340258,
},
["Remove Aura-Learn Special Recipes - Tailoring Maldraxxus"] = {
340259,
},
["Remove Aura-Learn Special Recipes - Leatherworking Maldraxxus"] = {
340260,
},
["Remove Aura-Learn Special Recipes - Jewelcrafting Maldraxxus"] = {
340261,
},
["Remove Aura-Learn Special Recipes - Inscription Maldraxxus"] = {
340262,
},
["Remove Aura-Learn Special Recipes - Engineering Maldraxxus"] = {
340263,
},
["Remove Aura-Learn Special Recipes - Enchanting Maldraxxus"] = {
340264,
},
["Remove Aura-Learn Special Recipes - Cooking Maldraxxus"] = {
340265,
},
["Remove Aura-Learn Special Recipes - Blacksmithing Maldraxxus"] = {
340266,
},
["Remove Aura-Learn Special Recipes - Alchemy Maldraxxus"] = {
340267,
},
["Décimation fatale"] = {
340268,
},
["Remove Aura-Learn Special Recipes - Enchanting Revendreth"] = {
340269,
},
["Remove Aura-Learn Special Recipes - Engineering Revendreth"] = {
340270,
},
["Suppression d’aura - Apprentissage de recettes spéciales - Calligraphie de Revendreth"] = {
340272,
},
["Récitation rapide"] = {
340276,
},
["Cryptogramme d’atténuation"] = {
340284,
},
["Sélectionneur de sorts du lieutenant de la garde d’os"] = {
340287,
},
["Manifestation de l’orgueil"] = {
340290,
340381,
340382,
340383,
},
["Limon palpitant"] = {
340293,
340294,
340295,
},
["Beam Rune to Boss [DNT]"] = {
340296,
},
["Barrière de runes d’ancrage"] = {
340297,
},
["Cancel anchoring rune barrier [dnt]"] = {
340298,
},
["Langue fouetteuse"] = {
340300,
},
["Choc de gelée"] = {
340301,
},
["Do Not Give Butler Credit [DNT]"] = {
340302,
},
["Give Butler Credit [DNT]"] = {
340303,
},
["Sécrétions empoisonnées"] = {
340304,
},
["Initialize Butler [DNT]"] = {
340306,
},
["Frénésie de Balafre-Profonde"] = {
340308,
340309,
},
["Us et coutumes de Sylvarden"] = {
340312,
},
["Origine catastrophique"] = {
340316,
},
["Ciblage de paresse"] = {
340317,
},
["Ciblage de convoitise"] = {
340318,
},
["Ciblage de cupidité"] = {
340319,
},
["Us et coutumes du Bastion"] = {
340323,
},
["Cœur affamé"] = {
340325,
340330,
340332,
340335,
},
["Us et coutumes de Maldraxxus"] = {
340326,
},
["Us et coutumes de Revendreth"] = {
340327,
},
["Majordome physionomiste"] = {
340328,
},
["En pause"] = {
340329,
416633,
420108,
424193,
424437,
},
["Avarice dorée"] = {
340331,
340422,
340423,
},
["Frénésie vénale"] = {
340333,
},
["Enchaînée"] = {
340337,
},
["Bastion Manners - Visuals [DNT]"] = {
340338,
},
["Appeler Phil Defer"] = {
340340,
},
["Limon brûle-cloque"] = {
340341,
340342,
340343,
340345,
},
["Perfectionnement"] = {
340346,
},
["Mangeur d’âmes"] = {
340348,
363324,
363331,
368566,
454949,
454950,
},
["Clairvoyance du duelliste"] = {
340349,
},
["Accès au fort de la Perdition"] = {
340350,
},
["Accès aux Terriers"] = {
340351,
},
["Yeet Self [DNT]"] = {
340353,
},
["Remove Final Barrier [DNT]"] = {
340354,
},
["Recrue loyale"] = {
340360,
340362,
340442,
340443,
},
["Malédiction des rites de Demoltrov"] = {
340361,
},
["[DNT] Necro Dissolve Out"] = {
340368,
},
["[DNT] Necrotic Bolt"] = {
340369,
342620,
},
["Épreuve : Thran’tiok"] = {
340371,
},
["Crise de colère sanglante"] = {
340374,
340375,
},
["[DNT] Generic - Maldraxxus Nova"] = {
340377,
},
["Élu des Nécro-seigneurs"] = {
340378,
},
["Autorité du Nécro-seigneur"] = {
340379,
},
["Entaille de Sabrielle"] = {
340380,
340389,
},
["Ostéoclaste"] = {
340385,
},
["Épreuve : Nuuminuuru"] = {
340388,
},
["Fétiche de purification"] = {
340391,
340418,
},
["Corne puissante"] = {
340392,
},
["Agité"] = {
340394,
364439,
},
["Invocation de monstre"] = {
340396,
},
["Forme drust"] = {
340397,
},
["En selle !"] = {
340399,
442689,
442693,
442699,
442703,
442705,
442706,
464298,
464301,
468391,
1245649,
},
["[DNT] Play Flute"] = {
340400,
},
["Rayon drust"] = {
340402,
},
["[DNT] Ping Rider"] = {
340406,
},
["Vantardise belligérante"] = {
340407,
342466,
342489,
342494,
342495,
342595,
348097,
},
["[DNT] Ping Lunarwind"] = {
340408,
},
["Résidu corrompu"] = {
340409,
340410,
340411,
340412,
},
["Mâchouiller"] = {
340414,
346848,
369828,
385145,
398988,
398997,
420853,
450440,
456138,
456271,
471076,
1227962,
1232610,
1236494,
1244258,
1295920,
1310257,
},
["Focus Empowered [DNT]"] = {
340420,
},
["[DNT] Ping Group to Cancel Fight Against Borgulla"] = {
340427,
},
["[DNT] Ping Group to Finish Fight Against Borgulla"] = {
340428,
},
["Ciblage d’anima"] = {
340432,
},
["Faveur de Tombe-Vice"] = {
340433,
},
["Flacon de ténèbres déchaînées"] = {
340435,
340438,
},
["Shadowlands Complete (DNT)"] = {
340436,
},
["Cancel Bloody Thrash Meteor Visual"] = {
340437,
},
["Suivi de quête Talethi"] = {
340440,
340447,
},
["Suivi de quête Xertorus"] = {
340444,
},
["Encensoir d’ombres suffocantes"] = {
340445,
340585,
},
["Marque d’envie"] = {
340446,
},
["Tenue de danse de Tollar"] = {
340448,
},
["Forme de ténèbres"] = {
340451,
},
["Suivi de quête Velkein"] = {
340455,
},
["Appeler Cure-Dents"] = {
340465,
340466,
},
["Récupération d’arme"] = {
340468,
},
["[DNT] Curator's Mirror Corpse Teleport"] = {
340475,
},
["[DNT] Crypt Corpse Catcher"] = {
340476,
345377,
348039,
},
["Anima hautement concentré"] = {
340477,
342322,
},
["Tempête fongique explosive"] = {
340482,
},
["Houlette d’apaisement"] = {
340485,
340486,
340491,
},
["Changement de brasero"] = {
340490,
},
["Barrage de dards"] = {
340493,
340494,
},
["Haut fait Brasero ardent accompli"] = {
340495,
},
["Haut fait Éclair de braise accompli"] = {
340496,
},
["Haut fait Brasero fumant accompli"] = {
340499,
},
["Heurt terrifiant"] = {
340500,
427001,
427002,
427007,
451115,
451116,
451117,
},
["Haut fait Brasero flamboyant accompli"] = {
340501,
},
["Esprit pacifié"] = {
340502,
},
["Fauche-corne ombreux"] = {
340503,
},
["Zerekriss"] = {
340505,
},
["Familier de la maîtresse"] = {
340506,
},
["Libération de Korinna"] = {
340507,
},
["Test Sparkles"] = {
340510,
},
["Cancel Test Sparkles"] = {
340511,
},
["Regard d’empalement"] = {
340512,
340528,
},
["[DNT] KT Ritual Channel"] = {
340513,
},
["[DNT] Convo: Reagents Placed"] = {
340515,
},
["[DNT] Coffer Opened"] = {
340518,
},
["[DNT] KT Stab"] = {
340521,
},
["[DNT] Event: KT Ritual Fails"] = {
340522,
},
["[DNT] Event: KT Calls Guards"] = {
340523,
},
["[DNT] Necromantic Feedback"] = {
340525,
},
["Dur comme l’écorce"] = {
340529,
},
["Buffet"] = {
340530,
340535,
},
["[DNT] Play IGC: Uther 2.5D"] = {
340531,
},
["Réaction nécromantique"] = {
340532,
},
["[DNT] Kick"] = {
340536,
340537,
340538,
},
["Viande mystère"] = {
340539,
340547,
340548,
},
["Vigueur ursine"] = {
340540,
340541,
377842,
393903,
},
["Résolution innée"] = {
340543,
377811,
},
["Stimulation de régénération"] = {
340544,
},
["Poursuite inlassable"] = {
340545,
340546,
377801,
393897,
},
["Croissance irrésistible"] = {
340549,
382559,
},
["Prêt à tout"] = {
340550,
},
["Agressivité non contenue"] = {
340552,
},
["Instinct infaillible"] = {
340553,
340555,
340556,
377847,
382912,
396425,
},
["Bâton de tourmenteur"] = {
340554,
340650,
},
["Récupération de gland d’anima"] = {
340557,
},
["Phase transitoire de Xy’mox"] = {
340558,
},
["Caillot de sang"] = {
340559,
1302517,
},
["Poussière dérangée"] = {
340561,
},
["Pierre de sang diabolique"] = {
340562,
340563,
},
["Choc de Gieger"] = {
340567,
},
["Fureur de Borgulla"] = {
340568,
},
["Ombres suffocantes"] = {
340571,
1246589,
1246735,
},
["Activate Object - CustomSpell01"] = {
340572,
},
["Activate Object - CustomSpell04"] = {
340574,
345942,
345943,
345944,
345945,
345946,
},
["Activate Object - CustomSpell05"] = {
340575,
},
["Activate Object - CustomSpell06"] = {
340576,
},
["Activate Object - CustomSpell07"] = {
340577,
},
["Pollen contaminé"] = {
340578,
340579,
},
["Heurt tourmenteur"] = {
340581,
},
["Compréhension superficielle"] = {
340582,
},
["Compréhension moyenne"] = {
340583,
},
["Compréhension profonde"] = {
340584,
},
["Tourmenter l’âme"] = {
340586,
345024,
345025,
346990,
},
["Œil ensorceleur"] = {
340590,
},
["Timbre purificateur"] = {
340592,
},
["Heurtoir stupéfiant"] = {
340593,
},
["Renvoi répugnant"] = {
340594,
340596,
},
["[DNT] Launch Quests: Jailbreak"] = {
340595,
340598,
},
["Danse dans les ombres"] = {
340597,
},
["Vérification des points de vie de l’ombre d’âme"] = {
340599,
},
["Irrévocabilité : Rupture"] = {
340601,
385951,
},
["Irrévocabilité : Poudre noire"] = {
340603,
385948,
},
["Pierced Soul Ghost Visual"] = {
340604,
},
["Récupération de cache d’anima"] = {
340606,
},
["Combattant sauvage"] = {
340609,
340613,
},
["Flatulence toxique"] = {
340611,
340625,
},
["Formation 1 correcte"] = {
340615,
},
["Instant de lucidité"] = {
340616,
360428,
392220,
1272262,
},
["Assimilation d’âme inférieure"] = {
340617,
},
["Habiller"] = {
340618,
},
["Recyclage floral"] = {
340621,
},
["Suivi de quête Sacaclac"] = {
340624,
},
["Griffures"] = {
340627,
},
["Formation 2 correcte"] = {
340632,
},
["Flaque fétide"] = {
340638,
},
["Coup létal"] = {
340642,
342924,
},
["Fléau déchaîné de Tollar"] = {
340643,
340644,
340651,
340653,
},
["Pierre craquelée"] = {
340646,
340647,
},
["[DNT] Teleport: KT's Cell"] = {
340652,
},
["Transport de cuve d’anima"] = {
340656,
},
["Anima Charge [DNT]"] = {
340657,
},
["Hammer Throw"] = {
340659,
},
["Cryptogramme de gonflement"] = {
340660,
340661,
340667,
340669,
},
["Pacte létal"] = {
340662,
340670,
},
["[DNT] Summon Balmedar"] = {
340664,
340665,
},
["Rapporter des jetons rares"] = {
340671,
},
["Globule de ténèbres engluantes"] = {
340672,
340673,
},
["Flacon secret de fortification de Tollar"] = {
340676,
340677,
},
["Gratitude du régisseur"] = {
340680,
},
["Rage extériorisée"] = {
340681,
340689,
340693,
340695,
340704,
340713,
},
["[DNT] Summon Sapphrion"] = {
340684,
},
["Chasseur infatigable"] = {
340686,
340688,
},
["Air glacé"] = {
340690,
},
["Embuscade soudaine"] = {
340694,
340698,
384667,
1244483,
},
["Covenant Choice Personal Phase"] = {
340699,
},
["Instinct carnivore"] = {
340705,
390902,
},
["Alignement précis"] = {
340706,
},
["Déchaînement céleste"] = {
340708,
384656,
},
["Examen du fragment"] = {
340709,
},
["Flamb"] = {
340710,
},
["Kill Credit - Broker Corpse"] = {
340711,
},
["Soulèvement distordu"] = {
340712,
342496,
342525,
},
["Un petit coup de main"] = {
340714,
},
["Formation 3 correcte"] = {
340715,
},
["Carpien"] = {
340717,
},
["Intensité ombreuse"] = {
340719,
383195,
},
["Inspiration stellaire"] = {
340720,
383194,
},
["Cancremort de la tour"] = {
340721,
},
["Cancremort sifflant"] = {
340722,
},
["Coupeuse"] = {
340723,
},
["Éruption fantaisiste"] = {
340724,
},
["Membre engorgé"] = {
340725,
},
["Frénésie de la baronne"] = {
340727,
},
["Emprise fatale"] = {
340728,
1256204,
1256210,
},
["Bombe de danse macabre"] = {
340729,
340730,
},
["Ruée arc-en-ciel"] = {
340733,
340734,
340736,
},
["Images fallacieuses"] = {
340737,
340738,
},
["Toxine ténébreuse"] = {
340739,
342904,
},
["Chromie Time Kick (DNT)"] = {
340741,
},
["Sables du désespoir"] = {
340742,
340744,
},
["Jimi"] = {
340743,
},
["Clé étrangement intangible"] = {
340745,
340747,
347967,
},
["Toxine traître"] = {
340746,
},
["Noyau ténébreux"] = {
340749,
},
["Transport de feuilles"] = {
340752,
},
["Élan chromimétrique"] = {
340753,
},
["[DNT] Summon Sapphiron"] = {
340754,
},
["Saisisseur prosthétique"] = {
340755,
},
["Chromie Time Port, Stormwind (DNT)"] = {
340765,
},
["Cape de la mort"] = {
340766,
},
["Parchemin de téléportation de Chromie"] = {
340767,
341154,
341159,
341251,
341259,
341265,
},
["[DNT] Take Staff"] = {
340771,
340780,
},
["Œillères de Tollar"] = {
340774,
},
["Proche de la gemme d’entraînement"] = {
340776,
},
["Apparition de glace"] = {
340778,
},
["[DNT] Hold Staff"] = {
340779,
},
["[DNT] Overpower"] = {
340782,
},
["Portail vers le sommet de la Domination"] = {
340785,
340829,
},
["[DNT] Send Event - Borgulla"] = {
340790,
},
["[DNT] Fight Borgulla - Cover Spell"] = {
340791,
},
["Ping Spawner"] = {
340792,
},
["Salve de flammeffroi"] = {
340799,
342561,
},
["Grondement glacial"] = {
340800,
},
["Gravures rapprochées"] = {
340801,
340804,
340830,
347972,
347973,
347974,
},
["Transfert sismique"] = {
340803,
340817,
341087,
342437,
},
["[DNT] Credit: Kel'Thuzad"] = {
340813,
},
["Rugissement énergique"] = {
340816,
1255385,
},
["Blotti dans les ténèbres"] = {
340823,
},
["Âme calcinée"] = {
340824,
340842,
},
["Tome de lien d’os simplifié"] = {
340825,
},
["Bien éduquer son serpent"] = {
340826,
},
["[DNT] Send Event - Gutter"] = {
340833,
},
["[DNT] Fight Gutter - Cover Spell"] = {
340834,
},
["Ténèbres déchaînées"] = {
340836,
405661,
},
["Appeler Guillotine"] = {
340839,
},
["Portail du sommet de la Domination"] = {
340840,
},
["Appeler Naxx"] = {
340841,
},
["Enduit abrasif"] = {
340844,
340846,
},
["Grappin stygique"] = {
340845,
340853,
340868,
},
["Moissonneur d’ombres"] = {
340850,
340855,
340856,
340861,
},
["Sans pantalon !"] = {
340858,
},
["Ready to Open [DNT]"] = {
340863,
},
["Mot de désavoué : Bouclier"] = {
340867,
340885,
},
["Liens sinistres"] = {
340869,
340871,
},
["Impulsion effroyable"] = {
340875,
1258798,
1258802,
},
["Appel résonnant"] = {
340876,
},
["[DNT] Test Sound Anima Ardenweald"] = {
340878,
},
["Gifle gazeuse"] = {
340879,
},
["Illusion : Faveur de l’Hallali"] = {
340881,
},
["Appeler le Ballonné"] = {
340882,
},
["Invocation des défunts"] = {
340883,
340884,
340887,
},
["[DNT] Ping Pox"] = {
340886,
340889,
341088,
},
["Ivresse du vol"] = {
340890,
348644,
348646,
348647,
348654,
348655,
348656,
},
["Open Chamber Door [DNT]"] = {
340916,
},
["Bourreau informe"] = {
340928,
340969,
},
["Explosion malfaisante"] = {
340975,
357399,
},
["Professions - Reuse"] = {
341000,
},
["Exonération"] = {
341067,
341078,
341079,
342504,
342507,
342508,
},
["Force Door (DNT)"] = {
341077,
},
["Rat de l’Antre incendiaire"] = {
341081,
341082,
},
["Gaz surpuissant"] = {
341083,
},
["Hôte écrasant"] = {
341095,
},
["Amélioration d’assemblage"] = {
341096,
},
["Stabilisateur de flot d’anima"] = {
341097,
341284,
},
["Délivrance de la mort"] = {
341098,
341100,
},
["Affûtage des mains"] = {
341099,
},
["Rocher fracturé"] = {
341102,
341483,
},
["Salve de traits de mort"] = {
341104,
387411,
387412,
455839,
},
["Éclipse totale"] = {
341106,
1240206,
1255743,
1260261,
1260599,
1260778,
1261871,
1270125,
1285562,
1285563,
},
["Charge astrale"] = {
341107,
},
["[DNT] Dragged"] = {
341112,
341119,
341121,
},
["[DNT] Summon Corpse"] = {
341113,
341123,
},
["Déluge cosmique"] = {
341116,
341120,
341122,
341126,
1254387,
1254388,
1254389,
},
["Sabots agiles"] = {
341117,
},
["Perte empathique"] = {
341128,
},
["Harmonisation d’anima"] = {
341132,
341135,
341186,
341253,
},
["Tentacules d’ombre frémissants"] = {
341137,
341138,
341140,
},
["Ping Mushroom"] = {
341139,
341156,
341157,
},
["Compost Aura"] = {
341141,
},
["Anima insoutenable"] = {
341142,
341209,
341262,
},
["Explosion torturée"] = {
341143,
352248,
},
["Maturation fongique"] = {
341144,
},
["Renforcement fulgurant"] = {
341145,
},
["Salve de trait de vice"] = {
341146,
},
["Invocation d’anima résiduel"] = {
341148,
341149,
341216,
341221,
341287,
341288,
},
["Émergence de gorms"] = {
341152,
},
["Magma stygique"] = {
341155,
341173,
343146,
},
["Porter un prisme miroir"] = {
341158,
},
["Défi de Kalisthène"] = {
341162,
341348,
},
["Collecte de spores"] = {
341164,
},
["Sagacité"] = {
341167,
},
["Grimoire abandonné"] = {
341169,
},
["[DNT] Acolyte Disguise: Base"] = {
341171,
},
["Collecte d’échantillon de spores"] = {
341172,
},
["Déguisement d’acolyte"] = {
341175,
341238,
341243,
341244,
341326,
341327,
341328,
341329,
341332,
341333,
341921,
341924,
},
["Frénésie du Vide"] = {
341176,
341177,
469968,
1245952,
},
["Appel de technique : Pluie infectieuse"] = {
341180,
},
["Appeler le Professeur"] = {
341181,
},
["Repu de champignon"] = {
341182,
},
["Confins de la Mort"] = {
341184,
},
["Vestiges d’âme"] = {
341191,
},
["Salle du boss 04 terminée"] = {
341195,
341201,
},
["Ressource du champ de bataille"] = {
341203,
341204,
},
["Carte de reconnaissance - sélection des Kyrians terminée"] = {
341210,
},
["Arbalète antrelige"] = {
341212,
341220,
},
["Invocation de gargon loyal"] = {
341218,
},
["Carte de reconnaissance - sélection de Sylvarden terminée"] = {
341224,
},
["Carte de reconnaissance - sélection de Maldraxxus terminée"] = {
341225,
},
["Carte de reconnaissance - sélection de Revendreth terminée"] = {
341227,
},
["Nidore ocularis"] = {
341228,
},
["Placer la ramure"] = {
341229,
},
["Expérience débordante"] = {
341235,
},
["Vision olfactive"] = {
341236,
},
["Trésor du sous-chef"] = {
341237,
348233,
},
["Forme du Vide améliorée"] = {
341240,
},
["Kael'thas Dummy Data"] = {
341241,
},
["Chœur du chambellan"] = {
341245,
},
["Frappe cinglante"] = {
341246,
},
["Chromie Quest Launch (DNT)"] = {
341247,
344596,
347004,
},
["Repos optimisés"] = {
341248,
341381,
},
["Rage atroce"] = {
341250,
},
["Remove Aura (DNT)"] = {
341252,
348235,
},
["Incantation tissombre"] = {
341267,
341290,
},
["Clear Chromie Time + Scroll (DNT)"] = {
341270,
},
["Fractures soudaines"] = {
341272,
},
["Déferlement de ténèbres"] = {
341273,
341282,
341291,
},
["Illusion : Esprit immortel"] = {
341276,
},
["Seconde naissance"] = {
341280,
341448,
},
["[DNT] Otherside Broker Boss Achievement Visuals"] = {
341281,
},
["Cosmetic - Chef's Hat visual for Dredgers"] = {
341283,
},
["Cryptogramme d’Oublion"] = {
341286,
},
["Rampante de l’Antre"] = {
341289,
},
["Mâchouilleur cendreux"] = {
341292,
},
["Rat de l’Antre frénétique"] = {
341293,
},
["Traqueur de l’Antre"] = {
341295,
},
["Éclair de génie"] = {
341296,
},
["Rôdeur de Tourment"] = {
341298,
},
["Piège magnifique du garde-chasse"] = {
341300,
341304,
341351,
341352,
341520,
341521,
341522,
},
["Grignoteur lavande"] = {
341301,
},
["Volonté de Rémornia"] = {
341302,
},
["Débris fracturés"] = {
341305,
341306,
341307,
},
["Choc septique"] = {
341309,
},
["Marques de fouet"] = {
341310,
},
["Récupérateur"] = {
341312,
378996,
},
["Déplacement auprès de la reine de l’hiver"] = {
341314,
},
["Cancel Move (DNT)"] = {
341315,
},
["Fureur solaire"] = {
341316,
},
["Esprit fugace"] = {
341318,
},
["[DNT]Primus Rock Visual"] = {
341319,
},
["Énergiser une graine d’anima"] = {
341320,
},
["Invocation du traqueur du collecteur d’anima"] = {
341321,
},
["Tree Upgrade Stage 1 (DNT)"] = {
341322,
},
["Tir repoussant"] = {
341323,
341346,
},
["Ténèbres incontrôlées"] = {
341324,
341375,
343174,
},
["Destruction contrôlée"] = {
341325,
383669,
453268,
},
["Décompte d’anima"] = {
341343,
},
["Sol flétrissant"] = {
341344,
},
["[DNT] Throw Spear"] = {
341345,
341568,
341573,
341574,
341575,
341577,
},
["Fermeture de la cage d’anima"] = {
341347,
},
["Tandem mortel"] = {
341350,
},
["Infusion impie"] = {
341358,
341456,
},
["Cherche-âmes"] = {
341359,
341455,
341486,
341487,
},
["Rivière du supplice"] = {
341360,
341454,
341526,
341528,
},
["Flamme gelée"] = {
341362,
341452,
341511,
341512,
341513,
341514,
},
["Sceau de l’archiliche"] = {
341365,
},
["Étreinte ombreuse"] = {
341366,
341371,
341372,
341636,
358827,
},
["Dictate Cosmetic Behavior"] = {
341368,
},
["Carapace réfléchissante"] = {
341369,
},
["Ascension des ténèbres"] = {
341370,
},
["Dissipation des ténèbres"] = {
341373,
},
["Damnation"] = {
341374,
355456,
355458,
356381,
},
["Lancer CTR : mort de la main du courage"] = {
341377,
},
["Allégeance indéfectible"] = {
341378,
},
["Représailles éternelles"] = {
341379,
341665,
},
["Champ de protection"] = {
341382,
341384,
341525,
341527,
348547,
},
["Soif éternelle"] = {
341383,
},
["[DNT] Reset Acolyte Disguise"] = {
341386,
},
["Censure incendiaire"] = {
341391,
341419,
341426,
341731,
341732,
341733,
},
["Redirection sphérique"] = {
341393,
341395,
341396,
341397,
},
["Mise à jour des phases et auras du personnage-joueur au bout de 5 s"] = {
341394,
},
["Pénitence du juge"] = {
341402,
341411,
},
["Soulever délicatement"] = {
341403,
},
["Explosion orbitale"] = {
341404,
341405,
341406,
1252522,
1252701,
},
["Sujet : secutor Mévix"] = {
341412,
},
["Sujet : Gunn Gave-Moelle"] = {
341413,
},
["Sujet : Rencissa la Dynamo"] = {
341414,
},
["Sujet : Khaliiq"] = {
341415,
},
["Allié vulgaire"] = {
341416,
341422,
},
["Sujet : Pesti"] = {
341417,
},
["Sujet : Rathan"] = {
341418,
},
["Lame d’ensorceleur"] = {
341420,
},
["Âmes jumelées"] = {
341423,
},
["Mantelet de ritualiste"] = {
341424,
},
["Location"] = {
341425,
},
["Teinture améthystine"] = {
341428,
},
["Activer la Forge des liens"] = {
341431,
},
["Feu ardent"] = {
341433,
341578,
341579,
341589,
395054,
395243,
},
["Effet au sol"] = {
341434,
},
["Attack2HL (Target Reacts - Randomized)"] = {
341437,
},
["EOTJ Rare Trigger"] = {
341439,
348091,
},
["Confluence des éléments"] = {
341446,
},
["Essaim évolué"] = {
341447,
},
["Tête de la meute"] = {
341450,
377835,
},
["Enfant sauvage"] = {
341451,
},
["9.0 Pré-lancement - Antre - affixe"] = {
341462,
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
["Anima Collected [DNT]"] = {
341476,
},
["Adjust World State: Bonus Happiness - ALL GUESTS (JDA)"] = {
341477,
},
["Shrapnel fracassant"] = {
341480,
341481,
},
["Impact fracturé"] = {
341482,
341484,
},
["Lumière sanglante"] = {
341489,
343306,
343384,
344234,
344235,
346301,
},
["Lanterne de sang"] = {
341490,
341684,
341690,
343303,
344124,
344126,
345307,
},
["Apparitions ténébreuses"] = {
341491,
},
["Cancremort immortel"] = {
341493,
},
["Rat de l’Antre putréfié"] = {
341494,
},
["Tranche-griffe"] = {
341495,
},
["Ensemble : Autorité suturée de Maldraxxus"] = {
341496,
},
["Traque-mort"] = {
341497,
},
["Création d’ensemble : Autorité suturée de Maldraxxus"] = {
341498,
},
["Ensemble : Empressement suturé de Maldraxxus"] = {
341499,
},
["Création d’ensemble : Empressement suturé de Maldraxxus"] = {
341500,
},
["Ensemble : Fourberie suturée de Maldraxxus"] = {
341501,
},
["Création d’ensemble : Fourberie suturée de Maldraxxus"] = {
341502,
},
["Ensemble : Logique suturée de Maldraxxus"] = {
341503,
},
["Création d’ensemble : Logique suturée de Maldraxxus"] = {
341504,
},
["Une paire reconstituée"] = {
341505,
341506,
341507,
341508,
},
["Plumot"] = {
341515,
},
["Tremblote"] = {
341516,
},
["Gormelin gueule-épine"] = {
341519,
},
["Dissimulé dans les ombres"] = {
341529,
341530,
382515,
386165,
},
["Décisions rapides"] = {
341531,
382503,
},
["Estompement"] = {
341532,
341533,
382514,
386237,
},
["Préparation accélérée"] = {
341534,
378803,
},
["Préparé à tout"] = {
341535,
},
["Katar empoisonné"] = {
341536,
},
["Acier bien placé"] = {
341537,
},
["Mutilation estropiante"] = {
341538,
},
["Poisons létaux"] = {
341539,
},
["Triple menace"] = {
341540,
1214935,
},
["Tour de main"] = {
341543,
381839,
391983,
397132,
413407,
},
["Calcul des probabilités"] = {
341546,
},
["Dagues plus longues"] = {
341549,
341550,
382517,
383405,
},
["Bombardement vive-pierre"] = {
341555,
341558,
341561,
341563,
353233,
},
["Exécution planifiée"] = {
341556,
382508,
},
["Staccato au stylet"] = {
341559,
382509,
},
["Veines perforées"] = {
341567,
341572,
382518,
394254,
426602,
},
["[DNT] Attack Player"] = {
341570,
},
["Noyau d’âme hurlant"] = {
341576,
},
["Explosion plaintive"] = {
341580,
},
["Trace de pas"] = {
341581,
},
["Épandeur de chancre expérimental"] = {
341582,
341588,
341613,
},
["Peine de mort de l’œil du Geôlier"] = {
341584,
},
["Emprunt de l’épandeur de chancre expérimental"] = {
341585,
},
["Fluide expérimental"] = {
341591,
},
["[DNT] Reset Scenario and Teleport"] = {
341594,
345762,
1222891,
},
["Cri de douleur"] = {
341596,
397892,
},
["Illusion : Résolution inexorable"] = {
341598,
},
["Chœur d’âmes mortes"] = {
341602,
341645,
341646,
348979,
},
["[DNT] Perfect Strike"] = {
341603,
},
["[DNT] Perfect Sweep"] = {
341604,
},
["[DNT] Perfect Parry"] = {
341605,
355859,
},
["[DNT] Kill Credit: Perfect"] = {
341606,
355846,
},
["Regard perce-voile"] = {
341607,
},
["[DNT] Kill Credit: Miss"] = {
341609,
355847,
},
["Adrestes Summoned Beacon (DNT)"] = {
341610,
},
["Retour à l’existence"] = {
341614,
},
["Sésame - BfA / Shadowlands - téléportation de griffon"] = {
341618,
},
["Dévoiler l’esprit"] = {
341623,
},
["Parasol de la comtesse"] = {
341624,
},
["Dévoiler le cœur"] = {
341625,
},
["Disparition d’âme"] = {
341626,
341633,
344948,
},
["Application du fluide expérimental"] = {
341627,
341628,
},
["Parasol de chute"] = {
341630,
341677,
341680,
431962,
431995,
431999,
432002,
},
["Kill Credit: Focus Placed"] = {
341631,
},
["Surcharge expérimentale"] = {
341632,
},
["Limon iridescent"] = {
341635,
},
["Vicéquin de la cour"] = {
341639,
},
["Page 76 du Nécronom-i-miam"] = {
341641,
},
["[DNT] Reset Buffs"] = {
341642,
},
["[DNT] Summon Carcaeus"] = {
341644,
341647,
},
["Chair ambulante d’Éméni"] = {
341650,
},
["Attrapez si vous pouvez !"] = {
341657,
341702,
},
["Fragment du grand tout"] = {
341658,
341700,
},
["[DNT] Sword and Shield Visual"] = {
341660,
},
["Larves reconnaissantes"] = {
341664,
},
["Giclée de larves"] = {
341666,
341668,
},
["Credit - Offered Invite to Paragon [DNT]"] = {
341667,
},
["Plummet [DNT]"] = {
341669,
341676,
341679,
431982,
},
["Imprégner une graine"] = {
341670,
},
["Volée cuirassée"] = {
341672,
},
["Phylactère miniaturisé"] = {
341673,
341674,
},
["Balayage stygique"] = {
341675,
},
["Parasol noir élégant"] = {
341678,
},
["Dévoration d’anima"] = {
341681,
341683,
341711,
},
["Parasol violet abîmé"] = {
341682,
},
["Invocation de lanterne"] = {
341686,
341687,
},
["Tête à lancer"] = {
341698,
342782,
},
["[DNT] Item Clean Up"] = {
341699,
},
["Amplificateur résonnant"] = {
341710,
},
["Despawn FX"] = {
341712,
},
["Statuettes hurlantes"] = {
341721,
},
["Rage du champion gelé"] = {
341724,
341725,
377076,
377077,
},
["Apaiser l’âme"] = {
341726,
350067,
},
["Pierre de restauration"] = {
341735,
},
["Reset Tracking Quests"] = {
341736,
},
["Fracture auriculaire"] = {
341737,
341738,
},
["Orbe incroyablement changeant"] = {
341745,
},
["Immobilisation animaïque"] = {
341746,
},
["Malheur accablant"] = {
341747,
},
["[DNT] Driver Immunities"] = {
341748,
},
["Extraction violente"] = {
341751,
341752,
341759,
},
["Pendeloque attrape-âme"] = {
341753,
341754,
341756,
},
["C’est gluant !"] = {
341757,
},
["[DNT] Cancel Ritual"] = {
341758,
},
["Subsistance changeante"] = {
341762,
341763,
},
["Orbe volatil"] = {
341764,
341768,
},
["Sombredogue suture-de-guerre"] = {
341766,
},
["Pointe tombale"] = {
341771,
},
["Message ancien"] = {
341773,
},
["Sombre-crin haut-vent"] = {
341776,
},
["Tissage incorporel"] = {
341780,
341783,
},
["Perce-peste"] = {
341785,
341786,
},
["Portail des Ulterres"] = {
341789,
},
["Appel de chancrelin"] = {
341790,
},
["[DNT] Credit: Ritual Completed"] = {
341791,
},
["Aura stratégique"] = {
341794,
},
["Chancrelin"] = {
341797,
},
["Marque d’instabilité"] = {
341798,
341799,
},
["Flaque stygique"] = {
341803,
341809,
341812,
346818,
},
["Contemplation mesurée"] = {
341804,
341824,
343290,
},
["Idole distordue"] = {
341805,
},
["Sablier altéré"] = {
341813,
341814,
},
["Égide des âmes perdues"] = {
341817,
341818,
},
["Ouvrir la cage d’âme"] = {
341819,
},
["Polaris"] = {
341821,
},
["Geist putride"] = {
341825,
},
["Trait stygique"] = {
341828,
},
["Appel stygique"] = {
341830,
341831,
341832,
341846,
341847,
341848,
},
["Success [DNT]"] = {
341834,
456756,
1231337,
1231652,
1231678,
},
["Liste de ponction : aura d’incantation forcée"] = {
341835,
360924,
},
["Bâton du Primat"] = {
341836,
},
["Gloire du Bastion"] = {
341837,
341838,
},
["Apprivoiser"] = {
341841,
},
["Illusion : Âme transcendante"] = {
341842,
},
["Récolte de graines"] = {
341845,
},
["Illusion : Âme sauvage"] = {
341849,
},
["Souffle de Givre-ombre"] = {
341856,
341858,
},
["Absorption de vapeurs"] = {
341866,
},
["Balayage gelé"] = {
341871,
341872,
},
["Éclaboussure d’Éclair de sang"] = {
341877,
},
["Bave glaciale"] = {
341883,
},
["Conversation enrageante"] = {
341888,
},
["Ferveur impie"] = {
341902,
341910,
},
["Encre cendreuse"] = {
341908,
},
["Pigment muqueux"] = {
341909,
},
["Scie à os dentelée"] = {
341911,
},
["Masque de médecin de peste"] = {
341912,
},
["Bombignon"] = {
341915,
341916,
341950,
},
["[DNT] Spear Override"] = {
341917,
},
["Armes d’entraînement"] = {
341925,
},
["[DNT] Sword and Board Override"] = {
341934,
},
["[DNT] Perfect Attack"] = {
341938,
342006,
},
["[DNT] Perfect Block"] = {
341940,
},
["[DNT] Perfect Bash"] = {
341943,
},
["[DNT] Bash Cover"] = {
341944,
},
["Siphonneur d’essence"] = {
341951,
341953,
},
["Mains spectrales d’Arcadné"] = {
341954,
341955,
},
["Bruit de foule"] = {
341956,
},
["Étincelles lumineuses"] = {
341957,
341958,
},
["Peste d’espèce"] = {
341959,
},
["Contrition forcée"] = {
341962,
341970,
341972,
341986,
341989,
342039,
342043,
342044,
},
["Summon Emeni [DNT]"] = {
341963,
},
["Croissance terminée"] = {
341965,
},
["BUG - Large Aura Icons flag doesn't affect target frames"] = {
341967,
},
["Vole-cœur"] = {
341968,
},
["Décharge flétrissante"] = {
341969,
},
["Bulbe de courtisan de la Nuit"] = {
341971,
},
["Charme d’explosion d’âme"] = {
341973,
341976,
341978,
},
["Small Abom Caster Cosmetics"] = {
341974,
346223,
},
["Empower Area (Induction) [DNT]"] = {
341975,
},
["Effort de la Couronne de glace"] = {
341980,
},
["Effort continu"] = {
341981,
},
["(DNT) Kindred Spirits"] = {
341982,
},
["Swearing Oath [DNT]"] = {
341984,
},
["Tenue d’entraînement"] = {
341985,
},
["Marteau de forgelite"] = {
341987,
342042,
343068,
343410,
},
["Hache nécrotique"] = {
341994,
},
["Sac de courtisan de la Nuit"] = {
341996,
},
["[DNT] Credit: Anima Siphoned (Medium)"] = {
341998,
},
["[DNT] Credit: Anima Siphoned (Large)"] = {
341999,
},
["Cosmetic - Cat Boots"] = {
342003,
},
["[DNT] Unarmed Override"] = {
342004,
},
["[DNT] Expecting Attack"] = {
342007,
},
["Marque insatiable d’Arcadné"] = {
342008,
342024,
},
["[DNT] Perfect Kick"] = {
342009,
},
["Torrent de dagues"] = {
342010,
342014,
342020,
342140,
},
["[DNT] Expecting Kick"] = {
342011,
},
["[DNT] Perfect Dodge"] = {
342012,
},
["[DNT] Dodge Cover"] = {
342013,
},
["Vive-pierre loyal"] = {
342021,
342165,
342171,
348444,
},
["Masque rituel d’Arcadné"] = {
342023,
342025,
},
["Organe rance"] = {
342028,
342031,
},
["Lunette espioculaire"] = {
342032,
342035,
},
["Massacrance d’Éméni"] = {
342033,
342087,
},
["Frappe tourmentée"] = {
342038,
},
["Restitution de souvenir"] = {
342040,
367716,
},
["Necropolis Overview Cutscene (DNT)"] = {
342041,
},
["Lame fatale"] = {
342045,
342046,
342047,
342136,
342138,
},
["Bien entraîné"] = {
342051,
},
["Carapace antrelige"] = {
342057,
365594,
},
["Faveur de lien d’âme"] = {
342059,
},
["Élan artistique"] = {
342062,
},
["[DNT] Blood Gain"] = {
342063,
},
["Take Pigment (DNT)"] = {
342064,
},
["Écholocalisation"] = {
342074,
342075,
342077,
342731,
373545,
373547,
409769,
412480,
412550,
412554,
},
["Un nom de moins sur la liste"] = {
342085,
},
["Plaque de neige"] = {
342086,
1236194,
1236412,
1236427,
},
["Appel d’un compagnon de meute"] = {
342100,
},
["Sujet : Molako"] = {
342101,
},
["Sujet : Ispiron"] = {
342102,
},
["Sujet : Hala"] = {
342104,
},
["Slaycation Done [DNT]"] = {
342108,
},
["Remove TBYB Auras"] = {
342111,
},
["Barrier Target - Sound Only"] = {
342117,
344638,
345114,
345975,
346540,
347777,
347852,
},
["Stèle du vice venthyr"] = {
342122,
},
["[DNT] Kyrian Ready Omni"] = {
342123,
},
["Bond brutal"] = {
342124,
342125,
342126,
},
["[DNT] Jail Backup"] = {
342128,
342129,
},
["Ping Defiled Engineer"] = {
342131,
},
["Pluie de sagesse"] = {
342141,
342143,
342148,
342150,
},
["Inconstance"] = {
342146,
},
["Free Transmog [DNT]"] = {
342151,
},
["Montrer l’exemple"] = {
342156,
342181,
},
["Noyau colossal"] = {
342158,
},
["Kill Credit: Charge the Core"] = {
342161,
},
["Prendre le noyau"] = {
342169,
},
["[DNT] Carry Core"] = {
342170,
356063,
},
["Incarnation d’assemblage"] = {
342174,
342179,
342183,
},
["Décharge nauséabonde"] = {
342182,
342184,
342185,
342186,
},
["Insérer le noyau"] = {
342188,
},
["Faveur vive-pierre"] = {
342189,
},
["[DNT] Ping Colossus"] = {
342192,
},
["Le bouton"] = {
342193,
},
["Clés du maître-chien"] = {
342195,
342220,
},
["[DNT] Balmedar's Portal"] = {
342197,
},
["[DNT] Summon Portal"] = {
342198,
413266,
},
["[DNT] Ping: Balmedar Open Portal"] = {
342201,
},
["Dissolution de fuse-âme"] = {
342203,
},
["[DNT] Balmedar Cast Directed"] = {
342206,
},
["[DNT] Fade from White"] = {
342208,
},
["Activation du suivi de quête de Falir"] = {
342211,
},
["Activation de Falir"] = {
342212,
},
["[DNT] Teleport: Seat of the Priumus"] = {
342213,
},
["Glenzu Original (DNT)"] = {
342214,
},
["[DNT] Force Demon Creator to Fade"] = {
342215,
351495,
},
["Gluon de gorm particulièrement poisseux"] = {
342216,
342224,
},
["Accueil du prince déchu"] = {
342217,
},
["Détendez-vous !"] = {
342223,
},
["Trigger Falir Quest"] = {
342226,
},
["TEST - Runecarving (DNT)"] = {
342230,
},
["Écho arcanique"] = {
342231,
342232,
464515,
1228220,
1293543,
},
["Provocation en duel"] = {
342236,
},
["Mise à l’essai des recrues"] = {
342237,
},
["Maître du temps"] = {
342249,
},
["Abattage pernicieux"] = {
342253,
342254,
},
["Appel des troupes de l’ombre"] = {
342256,
342257,
342258,
342259,
342260,
},
["Annuler l’incantation : Duel (JDA)"] = {
342263,
},
["Mis à l’épreuve"] = {
342264,
},
["Veines ardentes"] = {
342266,
},
["[DNT] Kill Credit: Steward"] = {
342267,
},
["Course sans fatigue"] = {
342270,
342309,
},
["Orgueil du roi-soleil"] = {
342272,
342273,
},
["Gratitude des libérés"] = {
342276,
},
["Lancer de nectar"] = {
342279,
},
["Réplication d’anima"] = {
342282,
},
["Cupidité du roi-soleil"] = {
342283,
342307,
},
["Contrôle nécrotique"] = {
342284,
342301,
},
["Extraction des stygies"] = {
342285,
347666,
347667,
347669,
},
["Vices et souffrance inférieurs"] = {
342287,
},
["Vices et souffrance supérieurs"] = {
342290,
},
["Cancel Phase Shift and Despawn [DNT]"] = {
342291,
},
["Faille de l’Antre"] = {
342292,
},
["Impulsion ardente"] = {
342294,
},
["Petit nuage de fumée"] = {
342296,
},
["Broker Curator Phase 1 Spell Rotator"] = {
342297,
},
["Régisseur mécanicien"] = {
342298,
352323,
},
["Donner un filet"] = {
342299,
},
["Fermeture de portail"] = {
342311,
418521,
},
["Intuition éternelle"] = {
342314,
342315,
342316,
},
["Saut de tachyons"] = {
342317,
348275,
348279,
361034,
363125,
366941,
},
["Convoitise du roi-soleil"] = {
342318,
},
["Convoitise"] = {
342319,
},
["Anima légèrement concentré"] = {
342320,
},
["Legendary Crafting - Teach Recipes - Blacksmithing (DNT)"] = {
342323,
},
["Legendary Crafting - Teach Recipes - Jewelcrafting (DNT)"] = {
342324,
},
["Legendary Crafting - Teach Recipes - Leatherworking (DNT)"] = {
342325,
},
["Legendary Crafting - Teach Recipes - Tailoring (DNT)"] = {
342327,
},
["Changement d’accessoire"] = {
342329,
},
["Absorption sans cœur"] = {
342331,
},
["Crin-de-Ciel transcendé"] = {
342335,
},
["En quête de champis"] = {
342337,
},
["Piège à tunnel spatiotemporel"] = {
342338,
342339,
342340,
},
["Mal de tunnel spatiotemporel"] = {
342341,
},
["Venimillon"] = {
342350,
},
["Chant de Chélicère"] = {
342351,
342352,
342353,
},
["Un tour dans les airs"] = {
342361,
342369,
377920,
396737,
441514,
},
["Augmentation de la vitesse de déplacement de l’esprit fugace"] = {
342363,
342364,
},
["Camouflée"] = {
342366,
},
["Wormhole A Lockout Aura"] = {
342367,
},
["Wormhole B Lockout Aura"] = {
342368,
},
["Concentration faë"] = {
342371,
},
["Vrilles faë"] = {
342372,
342373,
},
["Tourments persistants"] = {
342374,
},
["Rumination malveillante"] = {
342376,
},
["Broker Curator Phase 2 Spell Rotator"] = {
342379,
},
["Broker Curator Phase 3 Spell Rotator"] = {
342380,
},
["Graines d’extinction mythiques"] = {
342381,
},
["Infusion de nécroforce"] = {
342382,
342384,
},
["Mythic Crystal of Phantasms Ping"] = {
342383,
},
["Mythic Root of Extinction Ping"] = {
342385,
},
["Éclaboussure de gelée"] = {
342386,
},
["Boucle pestilentielle perdue de la baronne"] = {
342387,
},
["Mythic Edge of Annihilation Ping"] = {
342388,
},
["Contrôle de véhicule 2"] = {
342389,
},
["Explosion d’âme de Maldo"] = {
342390,
},
["Coup pourfendeur"] = {
342391,
},
["Piétinement de défi"] = {
342392,
342393,
},
["Poudre de perlimpinpin"] = {
342397,
342398,
373573,
},
["Lanterne de félicité faë"] = {
342399,
},
["Vol effroyable"] = {
342400,
342401,
342403,
342407,
342408,
342545,
},
["Faë divin"] = {
342402,
},
["Rugissement victorieux"] = {
342404,
},
["État victorieux"] = {
342405,
},
["Champignons file-rêves"] = {
342409,
},
["Gants de spirimancien"] = {
342411,
},
["Ver d’oreille"] = {
342412,
},
["Hurlesprit craquelé"] = {
342413,
342414,
},
["Stratagème de Talbadar"] = {
342415,
342416,
},
["Sac d’ingénierie"] = {
342418,
454801,
},
["Enchaînez-les !"] = {
342419,
342420,
346955,
},
["Manuel d’utilisation"] = {
342421,
},
["Abomination - Visual - Prop - Operational Instructions"] = {
342422,
},
["Armure de danse-lame"] = {
342423,
342426,
},
["Éclaboussure de vent chargé d’anima"] = {
342427,
342428,
},
["Abomination - Visual - Prop - Flower Crown"] = {
342431,
},
["Granule de soleil rémanent"] = {
342432,
342433,
342434,
},
["Étreinte du soleil"] = {
342435,
344412,
},
["Summon Soot (DNT)"] = {
342436,
},
["Éternuement"] = {
342438,
342439,
},
["Breuvage globuleux"] = {
342444,
},
["Gazéification corrosive"] = {
342445,
342446,
},
["Couronne de fleurs"] = {
342447,
},
["Halo de pureté"] = {
342448,
},
["Bouillon d’os non filtré"] = {
342453,
},
["Protège-crâne"] = {
342454,
},
["Lentille d’œil rouge"] = {
342455,
},
["Fièvre dansante"] = {
342456,
342457,
342856,
342859,
342861,
345420,
347342,
347347,
347350,
347355,
347364,
347434,
347488,
},
["Répliques faë"] = {
342458,
342459,
348631,
},
["[DNT] Steward Selfie"] = {
342460,
342461,
},
["Déluge de javelots"] = {
342462,
342464,
},
["C’est juste une égratignure"] = {
342463,
},
["Oiseau du bonheur"] = {
342468,
},
["JdR Kael’thas - Téléportation vers l’arène"] = {
342469,
},
["Anima abondant"] = {
342470,
342471,
},
["JdR Kael’thas - Téléportation"] = {
342473,
342475,
},
["[DNT] Carrying Crystal"] = {
342476,
},
["[DNT] Ping Steward Bard"] = {
342477,
342482,
},
["Atténuateur stygien"] = {
342478,
},
["Abomination - Visual - Prop - Red Eye Lens"] = {
342479,
},
["Sac de six lieues"] = {
342483,
},
["Atténuation stygienne"] = {
342484,
342485,
350884,
},
["Maître des plats Ragou"] = {
342487,
342490,
},
["9.0 Carry Maldraxxus Platter"] = {
342491,
},
["Placer Balise d’observation"] = {
342492,
},
["Bank Access [DNT]"] = {
342501,
},
["[DNT] Remove Items"] = {
342502,
447435,
},
["[DNT] Taming Failure Aura"] = {
342512,
},
["[DNT] Taming Failure Aura Remove Stack"] = {
342517,
},
["Conduire le véhicule"] = {
342518,
344851,
345273,
346805,
355241,
356815,
356880,
364984,
365029,
365854,
365902,
365910,
374909,
417472,
419579,
421644,
422195,
426813,
427336,
427345,
427350,
427426,
427526,
427528,
430116,
430213,
430390,
431395,
432281,
432589,
434061,
436078,
438449,
438450,
438451,
438452,
438453,
438454,
438455,
438456,
438457,
438458,
438459,
438493,
443717,
445780,
452513,
452803,
459291,
464176,
1215210,
1215239,
1223660,
1225956,
1232799,
1233892,
1236204,
1237719,
1270680,
1271207,
1282528,
1285748,
1285900,
1287915,
1299045,
},
["Joug psychique"] = {
342519,
},
["Rafraîchissements empyréens"] = {
342520,
342521,
342523,
},
["Tirs ciblés"] = {
342522,
},
["Tirs encerclants"] = {
342526,
342529,
345635,
},
["Mail Access [DNT]"] = {
342527,
},
["[DNT] Abandon Flayedwing"] = {
342528,
},
["Lich Cosmetic Empowerment Channel"] = {
342533,
},
["Self Channel Cosmetic"] = {
342538,
},
["Améliorateur de familier neural"] = {
342540,
342541,
},
["Glande odorante de rat de l’Antre"] = {
342546,
342547,
},
["Random Thing Happens (DNT)"] = {
342548,
},
["Gavé de rats de l’Antre"] = {
342549,
342556,
},
["[DNT] Corpse Pile Backup"] = {
342550,
},
["Cancel Shift Phase only [DNT]"] = {
342551,
},
["Doigts brûlés"] = {
342552,
},
["Émergence de larve"] = {
342553,
},
["Abandon d’abomination"] = {
342558,
},
["Stygies dimensionnelles"] = {
342571,
347206,
347207,
},
["Summon Kobold Spirit (DNT)"] = {
342573,
344307,
344308,
},
["Morceau de terre"] = {
342574,
342576,
342577,
342578,
342588,
},
["Echo Bullrider Cosmetic Missile"] = {
342575,
},
["Couverture de Horn Rush"] = {
342591,
},
["Invoquer Ombrune"] = {
342592,
},
["Ombrune"] = {
342593,
},
["Gave Revendreth Hat (DNT)"] = {
342594,
},
["Gave Maldraxxus Hat (DNT)"] = {
342596,
},
["Gave Bastion Hat (DNT)"] = {
342597,
},
["Gave Ardenweald Hat (DNT)"] = {
342598,
},
["Prime du combattant impénitent"] = {
342602,
345506,
345507,
345508,
345509,
},
["Prime du compétiteur impénitent"] = {
342603,
345510,
345511,
345512,
345513,
},
["Prime du rival impénitent"] = {
342604,
345514,
345515,
345516,
345517,
},
["Prime du duelliste impénitent"] = {
342605,
},
["Prime du gladiateur impénitent"] = {
342608,
},
["Immunité à Puissance de Maldraxxus"] = {
342610,
},
["Cancel Aura 342610"] = {
342611,
},
["Âme sauvée"] = {
342616,
},
["Frappe abominable"] = {
342618,
1238114,
},
["[DNT] LocReadySpellCast"] = {
342619,
},
["Lancement du scénario - FTB"] = {
342622,
},
["Repousser Kaal au loin - partie 0 v2"] = {
342624,
342627,
},
["Floraison drust"] = {
342625,
342628,
342646,
342649,
},
["Gormelin redoutable"] = {
342631,
342633,
},
["Suture malveillante"] = {
342632,
342662,
},
["Catalyseur fluctuant"] = {
342634,
},
["Vainqueur du duel"] = {
342635,
},
["Flag Stormwind Extraction Complete (DNT)"] = {
342636,
},
["Monture de Fer"] = {
342638,
347220,
},
["Chargé d’anima"] = {
342647,
},
["Chargé d’anima volatil"] = {
342648,
},
["Crafting Access [DNT]"] = {
342650,
},
["Imprégnation d’anima volatil"] = {
342655,
},
["Consommation d’anima volatil"] = {
342659,
},
["Renforcement d’extracteur"] = {
342661,
342663,
},
["Fémur musophobique"] = {
342664,
},
["Phalarden ambré"] = {
342666,
},
["Bruissaile éclatante"] = {
342667,
},
["Chasseur aile-du-désert"] = {
342668,
365050,
},
["Cervidé régalien pâle"] = {
342671,
365040,
},
["PH Progenitor Spider"] = {
342677,
},
["Virevolteuse vespoïdée"] = {
342678,
365046,
},
["Pose de bombe"] = {
342679,
},
["Aurélidé stellaire des profondeurs"] = {
342680,
},
["Éruption de feuilles tranchantes"] = {
342681,
},
["Invocation de goinfre"] = {
342682,
342683,
342684,
342687,
},
["PH Progenitor Wombat"] = {
342686,
},
["Aura de maintien de goinfre"] = {
342688,
342711,
342713,
342714,
},
["[DNT] Maw Gauntlet Clean Up"] = {
342692,
},
["Raton de l’Antre"] = {
342693,
},
["Gorgé d’anima"] = {
342694,
355249,
355258,
355259,
356471,
},
["Rate de l’Antre"] = {
342695,
},
["[DNT] Drop Shard"] = {
342696,
},
["Gorgé d’anima volatil"] = {
342697,
},
["Infection d’anima volatil"] = {
342698,
},
["Ajouter l’affixe Inspirant à la clé mythique"] = {
342699,
343702,
},
["Festin d’anima volatil"] = {
342700,
},
["Tempête putréfiante"] = {
342701,
342703,
342704,
342705,
342706,
},
["Chair volatile"] = {
342710,
342717,
},
["Émanation de fureur rocheuse"] = {
342712,
342722,
},
["Lancer CTR : amélioration de l’écu"] = {
342716,
342724,
},
["Upgrade Heart of the Forest 01 to 02 Credit [DNT]"] = {
342718,
},
["Upgrade Heart of the Forest 01 to 02 [DNT]"] = {
342719,
},
["Upgrade Heart of the Forest 02 to 03 Credit [DNT]"] = {
342720,
},
["Upgrade Heart of the Forest 02 to 03 [DNT]"] = {
342721,
},
["Coercition stygique"] = {
342725,
},
["Invocation d’un coursier du désespoir"] = {
342726,
},
["Monture : coursier du désespoir"] = {
342727,
342756,
},
["Convenablement apprêté"] = {
342730,
},
["Festin féroce"] = {
342732,
342733,
342735,
343271,
343272,
343273,
1290505,
1290516,
1290654,
1290662,
1290722,
1310211,
},
["Feindre la mort permanent (pas d’anim de mort)"] = {
342734,
},
["Balafrerie"] = {
342737,
},
["Cosmetic Slime Missile Volley"] = {
342738,
342739,
},
["Balayage dévorant"] = {
342740,
343274,
},
["Zolramus"] = {
342743,
},
["Bond affamé"] = {
342745,
},
["Gel cryogénique"] = {
342747,
342755,
},
["Nerfs gelés"] = {
342748,
},
["Cosmetic Slime Missile Volley Large"] = {
342749,
342750,
},
["Fardeau larmoyant"] = {
342752,
},
["Brouillard collant"] = {
342757,
342758,
},
["Parchemin de bulles"] = {
342760,
},
["Bubble Easter Egg (DNT)"] = {
342763,
},
["Phantasma Demon Cosmetic (DNT)"] = {
342766,
},
["Invocation d’élémentaires d’eau"] = {
342767,
},
["Inspection du tyran antrelige"] = {
342769,
},
["Graines d’éradication"] = {
342770,
342776,
342777,
},
["Voile de Xennir"] = {
342773,
},
["Puissance des désavoués"] = {
342778,
342784,
342790,
},
["Rêves cristallisés"] = {
342779,
342783,
},
["Tribut du margrave Krexus"] = {
342785,
342786,
},
["Graine sauvage de contrebande"] = {
342789,
},
["Figurine d’Ombreterre : grand maître Vole"] = {
342791,
},
["Socle de présentation pour figurine d’Ombreterre : grand maître Vole"] = {
342792,
},
["Châle murmurant"] = {
342793,
342796,
},
["[DNT] Returned"] = {
342798,
343569,
343577,
},
["Clé noueuse"] = {
342799,
342801,
},
["Meilleur ami de l’assemblage"] = {
342803,
342811,
342825,
},
["Matrice de possibilités"] = {
342815,
},
["Tempête de glaives"] = {
342817,
342857,
1235255,
1235257,
1244557,
},
["Masque de flétrissure"] = {
342818,
342819,
},
["Orteil"] = {
342821,
},
["Credit - Grandmaster Vole Convinced [DNT]"] = {
342827,
},
["Mode difficile terminé"] = {
342828,
342975,
},
["End Scene Event (DNT)"] = {
342831,
},
["Overseer Story Gossip (DNT)"] = {
342832,
},
["Grand Theft Shadehound Credit"] = {
342836,
},
["[DNT] Shadowlands - Sound Squisher"] = {
342837,
},
["Sac du collectionneur Kash"] = {
342841,
},
["Sac à dos de chute amortie"] = {
342842,
},
["Chat collant"] = {
342845,
},
["Papillons"] = {
342846,
},
["Rythme de Revendreth"] = {
342847,
},
["Chapeau de magicien"] = {
342851,
},
["Déchaîner la puissance"] = {
342854,
},
["Bouclier de stase"] = {
342874,
},
["Histornade"] = {
342878,
342880,
},
["Magistrate de récupération invoquée - Abandon du véhicule"] = {
342879,
},
["Poussière du crépuscule"] = {
342886,
},
["Potion de déplacement sans entraves"] = {
342887,
},
["Déplacement sans entraves"] = {
342890,
},
["Détonation de charge"] = {
342892,
368958,
370131,
370380,
},
["Regard inquiétant"] = {
342893,
},
["Adversaire des transcendés"] = {
342894,
},
["Monocle d’intellectuel"] = {
342895,
},
["Langue empoisonnée"] = {
342896,
388747,
},
["Arme de rechange"] = {
342899,
},
["Infusion de puissance illimitée"] = {
342901,
},
["Baroudeur"] = {
342902,
},
["Mucus régurgité"] = {
342906,
342907,
},
["9.0 - Ombreterre - Vol jusqu’au Bastion"] = {
342908,
},
["Fusée d’alerte"] = {
342909,
342910,
},
["Explosion colossale"] = {
342911,
},
["Appel de garde-griffe"] = {
342912,
},
["[DNT] Ping Khaliiq to do RP"] = {
342913,
},
["Ping Shandris"] = {
342917,
342918,
},
["Entaille de givre"] = {
342922,
},
["Lame purulente"] = {
342925,
},
["[DNT] Summon Nelves"] = {
342927,
342944,
},
["Legendary Crafting - Finished - Cancel Auras"] = {
342930,
},
["Statut de chasse : proie"] = {
342940,
},
["Statut de chasse : prédateur"] = {
342942,
},
["DK Mount react Cooldown [DNT]"] = {
342943,
},
["[DNT] Summon Elves"] = {
342946,
342951,
},
["Présence projetée"] = {
342950,
},
["Vehicle Teleport [DNT]"] = {
342956,
},
["Vérification de statut de récompense de chasse"] = {
342959,
342960,
},
["Charge canine"] = {
342963,
342965,
},
["Barrière d’osséine"] = {
342980,
},
["Fils de pureté"] = {
342981,
342983,
342993,
342996,
},
["Mauvaise réponse"] = {
342982,
345057,
1287951,
},
["Effigie pierrevent"] = {
342985,
},
["Réprimande du guetteur"] = {
342987,
},
["Whisper [DNT]"] = {
342994,
},
["Balayage aveugle"] = {
343005,
},
["Visiteur indésirable"] = {
343007,
343008,
},
["Norgannon's Sagacity - Move While Casting Aura (DNT)"] = {
343012,
},
["Récompenses de chasse"] = {
343015,
347101,
347178,
347179,
347180,
348752,
348753,
348754,
348755,
},
["Ruée fulgurante améliorée"] = {
343017,
},
["Descente mortelle"] = {
343020,
343021,
},
["CTR : deuxième bataille aérienne"] = {
343030,
},
["Téléportation primordiale"] = {
343033,
344666,
344668,
344669,
344670,
345883,
345886,
345887,
},
["Send Event - Arena Greeting"] = {
343034,
343066,
},
["Arcanes déchaînées"] = {
343041,
},
["Flag Quest - Great Luckydo Found"] = {
343042,
},
["[DNT] Bugfix Spell"] = {
343045,
343760,
343761,
343762,
343901,
343962,
343985,
344204,
344381,
348028,
1235309,
1235311,
},
["Carapace magique"] = {
343046,
},
["Cleanup Aura"] = {
343049,
},
["Set Ohm Tracking Quest"] = {
343051,
},
["Installation d’Ohm"] = {
343052,
},
["Perceur de cadavre"] = {
343053,
},
["Rayon perce-cadavre"] = {
343054,
},
["Frappe de découpe"] = {
343055,
},
["Canon purificateur"] = {
343056,
354667,
},
["Maître brisespoir"] = {
343061,
},
["Carapace de fer"] = {
343062,
},
["Charge divine"] = {
343064,
343065,
343071,
343079,
},
["Trait de vie"] = {
343069,
},
["Show UI Widget [DNT]"] = {
343073,
348828,
348829,
348980,
350717,
},
["Cadavre percé"] = {
343074,
343075,
},
["Pointe durcie"] = {
343078,
343080,
343081,
},
["Entaille de parangon"] = {
343083,
},
["Shuriken tournoyant"] = {
343085,
343086,
},
["Larmes de douleur"] = {
343091,
343092,
343093,
343094,
},
["Souffle stygien"] = {
343098,
},
["Marque d’artisan I"] = {
343099,
343184,
343195,
343204,
343679,
343684,
343691,
343697,
},
["Marque d’artisan II"] = {
343100,
343185,
343193,
343202,
343678,
343683,
343689,
343696,
},
["Marque d’artisan III"] = {
343102,
343186,
343192,
343201,
343677,
343695,
},
["Marque d’artisan de l’île Enchaînée"] = {
343103,
343188,
343189,
343200,
343676,
343694,
},
["Un écho dans les ténèbres"] = {
343106,
},
["Anneau de bourdon"] = {
343107,
},
["Victoire majeure"] = {
343108,
},
["Victoire mineure"] = {
343109,
},
["Torche explosive"] = {
343112,
},
["Rédemption du rédempteur"] = {
343114,
343116,
},
["Sceau du croisé"] = {
343115,
385723,
385728,
416770,
416771,
},
["Jugement de piété"] = {
343117,
},
["Chant éploré"] = {
343119,
},
["Atticus"] = {
343123,
},
["Cache géante de trésor épique"] = {
343124,
},
["Rempart âme-vice"] = {
343126,
343135,
},
["Tourment d’âme"] = {
343129,
343130,
},
["Retour vers la surface"] = {
343133,
},
["Hache sombre"] = {
343138,
},
["Décoction de chaleur mortelle"] = {
343148,
},
["Piétinement teigneux"] = {
343149,
},
["[DNT] Generic Kyrian Vision Shader"] = {
343156,
},
["The Highlord's Vision Conversation"] = {
343157,
},
["Rune de gel d’âme"] = {
343158,
343166,
343172,
},
["Scolop"] = {
343161,
},
["Pierre jaillissante"] = {
343162,
343164,
343319,
},
["Attaque de Scolop"] = {
343163,
},
["Send Event - Food Vendor Greeting"] = {
343167,
},
["A Mournblade Born Conversation"] = {
343176,
},
["The Jailer's Grasp Conversation"] = {
343178,
},
["The Jailer's Grasp 02 Conversation"] = {
343179,
},
["Nova de givre améliorée"] = {
343183,
},
["Force du feu"] = {
343191,
},
["Fléau retentissant"] = {
343203,
},
["Frappe du chaos améliorée"] = {
343206,
},
["Division focalisée"] = {
343207,
},
["Belligérant disgracié"] = {
343210,
},
["Projection de formation"] = {
343213,
343218,
},
["Éclats d’os fracturés"] = {
343220,
},
["Os creux"] = {
343221,
},
["Appel du roi-soleil"] = {
343222,
},
["Ponction stygienne"] = {
343224,
343613,
},
["Totem d’élémentaire de feu"] = {
343226,
},
["Voyage silencieux"] = {
343227,
343234,
346704,
},
["Taxi bleu"] = {
343229,
343254,
345938,
},
["Bourse d’os à ressort"] = {
343231,
},
["Lambeau amélioré"] = {
343232,
},
["Vestige stygien"] = {
343236,
343623,
},
["Furoncles de poison suppurants"] = {
343237,
},
["Inflammation explosive"] = {
343239,
},
["Berserk : ravage"] = {
343240,
},
["Remède des étendues sauvages"] = {
343242,
384784,
},
["Projection serviable"] = {
343243,
},
["Cartouches de déconcentration"] = {
343244,
459976,
},
["Injecteurs de poison de secours"] = {
343245,
},
["Fuir la réalité"] = {
343249,
343250,
343539,
343543,
394110,
394112,
},
["Ruée empoisonnée"] = {
343251,
},
["Fronde de Massacre"] = {
343255,
343256,
},
["Dernier chapitre"] = {
343258,
},
["Abomination - Visual - Prop - Faction Flag"] = {
343260,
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
["Butins du Vice"] = {
343270,
},
["Abomination - Visual - Prop - Six-League pack"] = {
343275,
},
["Abomination - visuel - accessoire - sac de peste"] = {
343277,
},
["Abomination - Visual - Prop - Hitchhiker"] = {
343278,
},
["Abomination - Visual - Prop - Sticky Cat"] = {
343279,
},
["Abomination - Visual - Prop - Butterflies"] = {
343280,
},
["Abomination - Visual - Prop - Armor Plating"] = {
343281,
},
["Abomination - Visual - Prop - Intellectuals Monocle"] = {
343282,
},
["Abomination - Visual - Prop - Spare Weapons"] = {
343283,
},
["Abomination - visuel - accessoire - chapeau de magicien"] = {
343284,
},
["Abomination - Visual - Prop - Halo of Purity"] = {
343285,
},
["Table basse"] = {
343286,
},
["Dévorer un rat de l’Antre"] = {
343297,
},
["État d’âme volante"] = {
343300,
},
["Meandering Story [DNT]"] = {
343301,
343310,
},
["Ailes de granit"] = {
343302,
},
["Rédaction de lettre"] = {
343305,
},
["Light Reading [DNT]"] = {
343307,
351175,
},
["Bouclier sanguin"] = {
343309,
},
["Cassure sanguine"] = {
343313,
},
["Éveil de pierre"] = {
343314,
343315,
345308,
345309,
345310,
345311,
},
["Malédiction d’Hargitas"] = {
343316,
343317,
343318,
},
["Malédiction de Caramain"] = {
343320,
343321,
},
["Malédiction de Moldovaak"] = {
343322,
343323,
343324,
},
["Malédiction de Sindrel"] = {
343325,
343326,
},
["[DNT] Riding Aura"] = {
343327,
349773,
351276,
355341,
},
["[DNT] - Flavor 1"] = {
343328,
451304,
},
["[DNT] - Flavor 2"] = {
343329,
343800,
451919,
},
["[DNT] - Flavor 3"] = {
343330,
452139,
},
["[DNT] - Flavor 4"] = {
343331,
452173,
},
["[DNT] - Flavor 5"] = {
343332,
465988,
},
["[DNT] - Flavor 6"] = {
343333,
465991,
},
["[DNT] - Flavor 7"] = {
343334,
},
["[DNT] - Flavor 8"] = {
343335,
},
["[DNT] - Flavor 9"] = {
343336,
},
["[DNT] - Flavor 10"] = {
343337,
},
["[DNT] - Flavor 11"] = {
343338,
},
["[DNT] - Flavor 20"] = {
343339,
},
["[DNT] - Flavor 12"] = {
343340,
},
["[DNT] - Flavor 13"] = {
343341,
},
["[DNT] - Flavor 14"] = {
343342,
},
["[DNT] - Flavor 15"] = {
343343,
},
["[DNT] - Flavor 16"] = {
343344,
},
["[DNT] - Flavor 17"] = {
343345,
},
["[DNT] - Flavor 18"] = {
343346,
},
["[DNT] - Flavor 19"] = {
343347,
},
["[DNT] Lantern Riding"] = {
343349,
},
["[DNT] Lantern Teleport Self"] = {
343352,
},
["[DNT] Cancel Lantern Aura"] = {
343354,
},
["Moi faim !"] = {
343356,
},
["Amplification gazeuse"] = {
343357,
343358,
},
["Émanations gazeuses"] = {
343359,
},
["Frappes putrides"] = {
343360,
343362,
},
["Set Lia Tracking Quest"] = {
343361,
},
["Installation de Lia"] = {
343363,
},
["Horreurs voraces"] = {
343365,
343367,
343368,
344761,
344762,
344764,
},
["Renvoi de purotin"] = {
343373,
348799,
},
["Présence du roi"] = {
343376,
},
["Coups de fouet clouté"] = {
343377,
},
["Chronomètre soigneusement calibré"] = {
343378,
},
["Douleur prolongée"] = {
343379,
},
["Fiole de venin assoiffée"] = {
343380,
},
["Sacoche de fioles bien agencée"] = {
343381,
},
["Armes dentelées d’ombre"] = {
343382,
343383,
},
["Cage d’anima débordante"] = {
343385,
343387,
343388,
},
["Souliers silencieux"] = {
343389,
343390,
343391,
},
["Sillage occulté chatoyant"] = {
343392,
343439,
},
["Déchirement d’anima"] = {
343393,
343397,
},
["Cœur de gargouille"] = {
343399,
343401,
},
["Laçage de pierre"] = {
343400,
},
["Service à thé en vicevyr"] = {
343403,
},
["Résistance à toute épreuve"] = {
343404,
343405,
347523,
},
["Plaques d’armure canines"] = {
343406,
343407,
},
["Rapidité de messager"] = {
343408,
343409,
},
["Déchaînement de la tempête d’os"] = {
343411,
},
["Coupures de pénitence"] = {
343412,
343413,
343414,
343437,
343438,
},
["Sensation d’énergie"] = {
343440,
},
["Graine faiblement luminescente"] = {
343441,
},
["Châle prismatique drapé"] = {
343442,
343444,
},
["Sensation d’invulnérabilité"] = {
343443,
},
["Sensation de vitesse"] = {
343445,
},
["Mixture de vif-argent"] = {
343446,
},
["Surpuissance !"] = {
343447,
},
["Sensation de grandeur"] = {
343448,
},
["Bandelettes de potentiel libéré"] = {
343449,
347525,
},
["Sable soporifique chargé de terreur"] = {
343450,
343779,
},
["Éveinage"] = {
343451,
343770,
},
["Métronome assourdi"] = {
343452,
343782,
},
["Lancer de graine faiblement luminescente"] = {
343453,
343457,
},
["Dragonnes célestes"] = {
343454,
},
["Cancel Toss a Faintly Glowing Seed Overlay [DNT]"] = {
343455,
},
["Phalanges tranchantes"] = {
343456,
},
["Bottillons faë"] = {
343458,
},
["Fade Unconscious (DNT)"] = {
343459,
},
["Toss a Faintly Glowing Seed Area Trigger  [DNT]"] = {
343460,
},
["Balance de l’Ordre"] = {
343461,
343825,
},
["Piétinements échelonnés"] = {
343468,
},
["Teleport to Recovery Chamber (DNT)"] = {
343469,
},
["Bouclier fracasse-os"] = {
343470,
344423,
},
["9.0 Runecarver Memory - The Jailer (DNT)"] = {
343477,
471098,
},
["[DNT] Test of Faith Damage Amp"] = {
343480,
},
["[DNT] Send Trigger to Cudgelface"] = {
343482,
},
["L’appel de Chromie"] = {
343485,
343486,
},
["Ombre malveillante"] = {
343488,
343491,
},
["[DNT] What We Ride In the Shadows"] = {
343490,
},
["Jailer Take Memories - Runecarver RTC (DNT)"] = {
343492,
},
["Projection défensive"] = {
343500,
},
["Liens incorporels"] = {
343501,
},
["[DNT] Area Trigger Stun"] = {
343507,
},
["Shadowlands - Sound Squisher"] = {
343510,
},
["Gardien d’âmes"] = {
343511,
343640,
343977,
343978,
344832,
346784,
350136,
},
["Tourbillonnant"] = {
343516,
343517,
343520,
343522,
343533,
343732,
343733,
344429,
345898,
1239203,
},
["[DNT] Waypoint 01"] = {
343523,
344591,
},
["[DNT] Waypoint 02"] = {
343524,
344592,
},
["[DNT] Waypoint 03"] = {
343525,
344593,
},
["[DNT] Waypoint 04"] = {
343526,
344594,
},
["Activate Mirror (DNT)"] = {
343547,
},
["Aquilon chevronné"] = {
343550,
},
["Malveillance dévorante"] = {
343553,
},
["Eau bénite soigneusement mise en bouteille"] = {
343562,
},
["La confirmation"] = {
343563,
},
["Récupération d’eau pure"] = {
343579,
},
["Résonance revitalisante"] = {
343580,
},
["Téléportation hors de la nécropole"] = {
343585,
},
["[DNT] Quaking Shockwave"] = {
343588,
},
["[DNT] Test of Faith Slowfall"] = {
343590,
},
["Invocation de héron assujetti"] = {
343595,
},
["Jaillissement de stygies"] = {
343604,
343605,
},
["[DNT] Showing Lich Assault"] = {
343608,
},
["Activer la rune"] = {
343609,
},
["Rune cruelle"] = {
343611,
343612,
343615,
},
["[DNT] Pelagos Spawn Aura"] = {
343614,
},
["[DNT] Event: \"On Blackened Wings\" Started"] = {
343624,
},
["Lamentation stygienne"] = {
343625,
343633,
},
["Mark 1"] = {
343628,
},
["Mark 2"] = {
343629,
},
["Mark 3"] = {
343630,
},
["Récupération de tissu d’Ombreterre"] = {
343634,
},
["Cruelle réprimande"] = {
343636,
},
["Projectile d’invocation de Valis"] = {
343637,
},
["Cruelle arrivée"] = {
343638,
},
["Verrouillée"] = {
343641,
},
["Cosmetic - Rope (Chest-> LeftHand, Demon Creator)"] = {
343645,
},
["Solstice"] = {
343647,
343648,
},
["[DNT] Racial Callouts"] = {
343649,
},
["[DNT] Ping Clones to Despawn/Update Phase"] = {
343653,
},
["Harmonie céleste"] = {
343655,
1242405,
},
["[DNT] Trigger Despawn/Update with Delay [6s]"] = {
343658,
},
["Marque d’artisan novice"] = {
343659,
343660,
343661,
343662,
343675,
343680,
343686,
343693,
},
["Enchaînement successif"] = {
343664,
},
["[DNT] Lantern Impact Effects"] = {
343665,
},
["Hisser la bannière"] = {
343666,
344444,
},
["Frénésie du conquérant"] = {
343672,
},
["Maîtrise : tissage d’ombre"] = {
343690,
},
["[DNT] Pelagos Ascendant Spell VFX"] = {
343699,
},
["Ajouter l’affixe Tourbillonnant à la clé mythique"] = {
343700,
},
["Ajouter l’affixe Malveillant à la clé mythique"] = {
343701,
},
["Reset Phase"] = {
343703,
355905,
},
["Ping Heron Delivery (DNT)"] = {
343704,
},
["Lamentation du héraut"] = {
343705,
},
["Chagrin accablant"] = {
343706,
343709,
343710,
},
["Communion d’âmes"] = {
343707,
},
["Carry Ingredients (DNT)"] = {
343715,
},
["Trait de tristesse"] = {
343716,
},
["[DNT] Kill Credit: Words have Power"] = {
343717,
},
["Meilleur ami de Tête-de-Caillasse"] = {
343719,
},
["Messager d’humilité"] = {
343720,
},
["Rétorsion finale"] = {
343721,
343723,
},
["Leçons apprises"] = {
343728,
},
["Réflexion intérieure"] = {
343729,
},
["Souffle apaisant"] = {
343737,
},
["Suivi de fournitures de cuisine"] = {
343740,
},
["Infusion purificatrice améliorée"] = {
343743,
},
["Surprise fruitée"] = {
343745,
},
["[DNT] Passenger Leaving Mikanikos Involuntary"] = {
343746,
},
["[DNT] Passenger Leaving Mikanikos Voluntary"] = {
343747,
},
["Soupape supprimante"] = {
343748,
347066,
347093,
},
["Chef visionnaire"] = {
343756,
},
["Mort inopinée"] = {
343769,
423136,
429844,
},
["[DNT] Credit: Tormented Amalgamation"] = {
343771,
343772,
},
["Invitation : Choufa"] = {
343780,
},
["Invitation : grand maître Vole"] = {
343781,
},
["Pierre qui roule à l’infini"] = {
343788,
343789,
348722,
},
["Nuage de plumes"] = {
343790,
343791,
343792,
},
["Vent en bouteille"] = {
343793,
343794,
},
["Bandelettes du maître zen"] = {
343795,
343796,
},
["Theater of Pain - Portal Switch Cosmetics"] = {
343798,
},
["Lich Boss Shortcut [DNT]"] = {
343799,
},
["Anima de vie focalisé"] = {
343816,
},
["Charme de l’hiver éternel"] = {
343817,
},
["Lasso céleste"] = {
343822,
343823,
343824,
},
["Faire descendre"] = {
343826,
},
["Gelée fétide"] = {
343827,
},
["Lame lourde"] = {
343828,
},
["Emprise dominante"] = {
343830,
},
["[DNT] Passenger Begin Riding Bron"] = {
343831,
345671,
},
["[DNT] Passenger Begin Riding Mikanikos"] = {
343832,
},
["[DNT] Follow Trigger"] = {
343834,
},
["Accomplir une expédition - Alchimie - Sylvarden"] = {
343837,
},
["[DNT] Passenger Leaving Bron Involuntary"] = {
343838,
},
["Bien mélanger"] = {
343839,
},
["Accomplir une expédition - Alchimie - Bastion"] = {
343841,
},
["Accomplir une expédition - Alchimie - Maldraxxus"] = {
343843,
},
["Accomplir une expédition - Alchimie - Revendreth"] = {
343844,
},
["Accomplir une expédition - Forge - Bastion"] = {
343845,
},
["Accomplir une expédition - Forge - Maldraxxus"] = {
343846,
},
["Accomplir une expédition - Forge - Revendreth"] = {
343847,
},
["Accomplir une expédition - Forge - Sylvarden"] = {
343848,
},
["Accomplir une expédition - Cuisine - Revendreth"] = {
343849,
},
["Accomplir une expédition - Cuisine - Bastion"] = {
343850,
},
["Accomplir une expédition - Cuisine - Maldraxxus"] = {
343851,
},
["Accomplir une expédition - Cuisine - Sylvarden"] = {
343852,
},
["Accomplir une expédition - Enchantement - Bastion"] = {
343853,
},
["Accomplir une expédition - Enchantement - Maldraxxus"] = {
343854,
},
["Accomplir une expédition - Enchantement - Revendreth"] = {
343855,
},
["Accomplir une expédition - Enchantement - Sylvarden"] = {
343856,
},
["Accomplir une expédition - Ingénierie - Sylvarden"] = {
343857,
},
["Accomplir une expédition - Ingénierie - Bastion"] = {
343858,
},
["Accomplir une expédition - Ingénierie - Maldraxxus"] = {
343859,
},
["Accomplir une expédition - Ingénierie - Revendreth"] = {
343860,
},
["Accomplir une expédition - Calligraphie - Revendreth"] = {
343861,
},
["Accomplir une expédition - Calligraphie - Maldraxxus"] = {
343862,
},
["Accomplir une expédition - Calligraphie - Bastion"] = {
343863,
},
["Accomplir une expédition - Calligraphie - Sylvarden"] = {
343864,
},
["Accomplir une expédition - Joaillerie - Revendreth"] = {
343866,
},
["Accomplir une expédition - Joaillerie - Maldraxxus"] = {
343867,
},
["Accomplir une expédition - Joaillerie - Bastion"] = {
343869,
},
["Accomplir une expédition - Joaillerie - Sylvarden"] = {
343870,
},
["Accomplir une expédition - Travail du cuir - Revendreth"] = {
343871,
},
["Accomplir une expédition - Travail du cuir - Maldraxxus"] = {
343872,
},
["Accomplir une expédition - Travail du cuir - Bastion"] = {
343873,
},
["Accomplir une expédition - Travail du cuir - Sylvarden"] = {
343874,
},
["Accomplir une expédition - Couture - Revendreth"] = {
343875,
},
["Player Is Near Forge of Bonds [DNT]"] = {
344476,
},
["Accomplir une expédition - Couture - Maldraxxus"] = {
343876,
},
["Accomplir une expédition - Couture - Bastion"] = {
343877,
},
["Accomplir une expédition - Couture - Sylvarden"] = {
343878,
},
["Mordretha Spawn RP Conversation"] = {
343880,
},
["Lacération dentelée"] = {
343881,
},
["RotS - Test Copy (DNT)"] = {
343886,
},
["Rafale haineuse"] = {
343893,
343894,
},
["Âme-souillée"] = {
343895,
},
["[DNT] Kill Credit: Destroy Scroll"] = {
343897,
},
["Effigie âme-souillée"] = {
343898,
},
["Sous son œil attentif"] = {
343922,
},
["Time Skip Prompt (DNT)"] = {
343925,
},
["Abomination du Bastion"] = {
343929,
},
["[DNT] Event: \"Though the Shattered Sky\" Started"] = {
343944,
},
["9.0 Maldraxxus - Build Abom - Accessories - Head Visuals (summoned)"] = {
343955,
},
["Lien de stèle du vice"] = {
343960,
344354,
344355,
344356,
},
["[DNT] Bookkeeper Mnemis Spawn"] = {
343961,
},
["Lien val’kyr"] = {
343963,
345928,
345929,
345930,
},
["Effets de mort"] = {
343969,
343970,
343993,
},
["[DNT] Acolyte Spawn"] = {
343974,
},
["Figé sur place"] = {
343980,
},
["Spiritforged Aegis"] = {
343984,
},
["Introduction du remplissage de barre"] = {
343991,
344085,
344105,
344187,
},
["[DNT] Bloodgorge"] = {
343994,
},
["Ronge-chair"] = {
344003,
344004,
346305,
},
["Apprendre escale : Repos du héros"] = {
344010,
},
["[DNT] Equip Spiritforged Aegis"] = {
344014,
},
["9.0 Maldraxxus - Build Abom - Accessories - Shoulder Visuals (summoned)"] = {
344017,
},
["9.0 Maldraxxus - Build Abom - Accessories - Back Visuals (summoned)"] = {
344018,
},
["9.0 Maldraxxus - Build Abom - Accessories - Misc Visuals - Pirate Flag (summoned)"] = {
344024,
},
["[DNT] Summon Sylvar"] = {
344025,
344038,
},
["9.0 Maldraxxus - Build Abom - Accessories - Misc Visuals - Butterflies (summoned)"] = {
344028,
},
["9.0 Maldraxxus - Build Abom - Accessories - Head Visuals (spawned)"] = {
344029,
},
["Fusée d’emprunt"] = {
344032,
},
["Fusée d’emprunt de Brouillecaboche"] = {
344034,
},
["Armure de bataille des Élus"] = {
344051,
},
["Lien approfondi"] = {
344052,
344053,
344057,
344059,
344060,
344061,
344068,
344069,
344070,
344072,
344073,
344074,
344076,
344077,
344078,
344079,
344080,
344081,
344087,
344088,
344089,
344090,
344091,
344093,
353870,
353871,
353886,
353887,
354025,
354026,
354129,
354130,
354195,
354196,
354204,
354205,
354252,
354253,
354257,
354258,
},
["Apparition de chagrin errant"] = {
344055,
},
["[DNT] Ping Andira"] = {
344058,
},
["Pointe gloutonne"] = {
344063,
344153,
344154,
344155,
344158,
},
["Liens renforcés"] = {
344066,
},
["[DNT] Refuge of Revendreth"] = {
344071,
},
["Runes instables"] = {
344075,
},
["Chapeau de Dundae"] = {
344095,
},
["Jolie parure de bougies"] = {
344096,
},
["Pou charognard entraîné"] = {
344097,
},
["Évènement de pêche"] = {
344098,
},
["Chapeau œuf"] = {
344101,
},
["Ombrelle festive"] = {
344107,
},
["Équipement de pêche"] = {
344108,
},
["9.0 Maldraxxus - Build Abom - Accessories - Misc Visuals - Operational Instructions (summoned)"] = {
344115,
},
["Retour synaptique"] = {
344117,
344118,
},
["Clear Chromie Time (DNT)"] = {
344122,
},
["Cancel Polymorph (DNT)"] = {
344123,
},
["Puissante vivelame"] = {
344128,
344130,
},
["[DNT] Kill Credit: Tidy Sparring Area"] = {
344132,
},
["[DNT] Clear Tracking Quest"] = {
344140,
344142,
362557,
443555,
1232810,
1257020,
},
["[DNT] Tracking Quest Cover"] = {
344144,
344145,
362558,
},
["Réserve de gelée contagieuse"] = {
344147,
},
["Formule purifiante"] = {
344148,
344149,
344150,
},
["Vol vers Calcis"] = {
344160,
},
["Vol vers Zovaal"] = {
344161,
350396,
},
["Vol vers le Creuset"] = {
344165,
},
["Piédestal de marche-faille"] = {
344169,
},
["Marche-faille méfiant"] = {
344171,
},
["Grigri de contrefaçon"] = {
344177,
},
["Check Attackers (DNT)"] = {
344178,
344183,
},
["Check Death  (DNT)"] = {
344180,
},
["Honneur et conquête"] = {
344182,
},
["Niveau 60"] = {
344202,
},
["Éclaboussure de globule"] = {
344203,
},
["Phalène de guérison"] = {
344205,
},
["Infusion phtisique"] = {
344221,
344225,
344227,
344229,
},
["9.0 Maldraxxus - Build Abom - Accessories - Misc Visuals - Faction Flag (summoned)"] = {
344223,
},
["9.0 Maldraxxus - Build Abom - Accessories - Misc Visuals - Spare Weapon (summoned)"] = {
344224,
},
["Chien de guerre lié par le combat"] = {
344228,
},
["Millésime sanguin"] = {
344231,
344232,
},
["Miroir lié au mana"] = {
344243,
344244,
344245,
},
["Credit - Finished Art RP [DNT]"] = {
344246,
},
["Scene End  (DNT)"] = {
344267,
344386,
},
["Jardin d'hiver de la Reine"] = {
344292,
344304,
},
["Ysera: Dragon to Elf [DNT]"] = {
344302,
},
["[DNT] Cancel Conversation: Purity Complete"] = {
344306,
},
["Potion de rapidité de la psychopompe"] = {
344314,
344316,
},
["[DNT] Cancel Ride Aura"] = {
344321,
},
["[DNT] Animacones Collected"] = {
344326,
},
["[DNT] Animacone Collected 01"] = {
344327,
},
["[DNT] Cancel Animacones Collected"] = {
344328,
},
["[DNT] Tranquil Pools Bonus Objective Completed"] = {
344329,
},
["[DNT] Animacone Collected 02"] = {
344331,
},
["[DNT] Animacone Collected 03"] = {
344332,
},
["[DNT] Animacone Collected 04"] = {
344333,
},
["Glyphe du caméléon rapide"] = {
344335,
344336,
},
["Caméléon rapide"] = {
344337,
},
["Glyphe du caméléon aquatique"] = {
344338,
344340,
},
["Caméléon aquatique"] = {
344339,
},
["Glyphe du caméléon aérien"] = {
344341,
344342,
},
["Caméléon aérien"] = {
344343,
},
["Sentinelle obstinée"] = {
344345,
347673,
},
["Plumes huileuses"] = {
344350,
},
["Impulsion spirituelle"] = {
344351,
},
["Poussière de sérénité"] = {
344353,
},
["Malveillance surnaturelle"] = {
344358,
389811,
},
["Arts antiques"] = {
344359,
1268932,
1268936,
1268939,
1269163,
1269579,
1269584,
1269592,
},
["Résolution du libérateur"] = {
344395,
},
["Anima Visual Test"] = {
344396,
},
["[DNT] Undeath's Mark"] = {
344398,
},
["Donner le parasol"] = {
344406,
352284,
},
["Molosse d’ombre harnaché"] = {
344410,
},
["Appel des Tourmentés"] = {
344411,
346484,
346485,
346487,
},
["Salle de l’Arbitre"] = {
344420,
351743,
},
["Cendres lénifiantes"] = {
344428,
},
["Lancer de cendres"] = {
344430,
},
["Tourmente de la Gorgoa"] = {
344431,
358325,
},
["Pour vous servir"] = {
344432,
},
["Impact des cendres"] = {
344433,
},
["Tourment gémissant"] = {
344435,
},
["Tourment de fouille de souvenir"] = {
344436,
},
["Invocation d'une cavale de cauchemar"] = {
344437,
344441,
},
["Extraction de souvenirs"] = {
344440,
},
["[DNT] Fixate Warning"] = {
344445,
},
["[DNT] Flight Hygiene"] = {
344446,
},
["Scorie d’âme"] = {
344449,
344458,
344460,
344462,
},
["Shared: Mirror Visuals (Dissolve Out Only) [DNT]"] = {
344450,
},
["[DNT] Unleash Missile"] = {
344468,
},
["Orb Explosion"] = {
344469,
344470,
},
["Tissombre"] = {
344471,
},
["Puissance brute"] = {
344472,
346380,
},
["[DNT] Cosmetic Face Dest"] = {
344480,
},
["Dissiper la vision"] = {
344490,
},
["Éruption réverbérante"] = {
344495,
344496,
344500,
344682,
344685,
344710,
344718,
344719,
},
["Release Margore Conversation"] = {
344499,
},
["Cœur de rechange"] = {
344508,
},
["Cerveau de rechange"] = {
344509,
},
["Œil de rechange"] = {
344511,
},
["Pied de rechange"] = {
344512,
},
["Estomac de rechange"] = {
344513,
},
["Ensemble : écorce de guerre des frimas"] = {
344518,
},
["Ensemble : semblance des frimas"] = {
344519,
},
["Ensemble : grande tenue des frimas"] = {
344520,
},
["Ensemble : tenue de parade des frimas"] = {
344521,
},
["Ensemble : écorce de guerre de conservateur"] = {
344522,
},
["Ensemble : semblance de conservateur"] = {
344523,
},
["Ensemble : grande tenue de conservateur"] = {
344524,
},
["Ensemble : tenue de parade de conservateur"] = {
344525,
},
["Arsenal : armes des frimas"] = {
344526,
},
["Édit des Éternels"] = {
344530,
344532,
344536,
344537,
},
["Polyèdre polymorphique"] = {
344531,
},
["Odorat surdéveloppé"] = {
344533,
},
["Étiquette venthyr"] = {
344551,
},
["Étiquette maldraxxi"] = {
344555,
},
["Étiquette de Sylvarden"] = {
344556,
},
["Étiquette du Bastion"] = {
344557,
},
["Teinture bourbeuse noire"] = {
344558,
},
["Teinture bourbeuse bleue"] = {
344559,
345904,
},
["Teinture bourbeuse verte"] = {
344560,
},
["Teinture bourbeuse bouillonnante"] = {
344561,
},
["Coiffe de purotin en cuir"] = {
344562,
},
["Coupe de cheveux hérissée"] = {
344563,
},
["Coupe de cheveux détachée"] = {
344564,
},
["Coupe classique"] = {
344565,
},
["Doublet à manches longues"] = {
344568,
},
["Doublet à manches courtes"] = {
344569,
},
["Jeune chiropteffroi"] = {
344570,
},
["Poney vicéquin"] = {
344571,
},
["Nécroraie bulbeuse"] = {
344574,
},
["Nécroraie pestilentielle"] = {
344575,
},
["Nécroraie infestée"] = {
344576,
},
["Molosse d’ombre lié"] = {
344577,
},
["Rôdeurs des couloirs"] = {
344578,
},
["Reflet profond"] = {
344580,
},
["Fragments de souvenir déclinant"] = {
344581,
344582,
344583,
},
["Téléportation : Oribos"] = {
344587,
},
["Enseignements en lambeaux"] = {
344588,
},
["Hors limites (avertissement)"] = {
344601,
344652,
428935,
449230,
},
["Effet de portail : Oribos"] = {
344603,
359475,
},
["Création de scène"] = {
344604,
344826,
344940,
},
["Traction de la chaîne de caveau"] = {
344607,
},
["Apprendre escale"] = {
344609,
344610,
344611,
344612,
},
["Tutorial Removal (DNT)"] = {
344616,
344619,
344622,
344630,
344633,
344635,
},
["[DNT] PVP Chaos"] = {
344624,
},
["Renforcement de la mort"] = {
344625,
344626,
344629,
},
["Brouette de course"] = {
344646,
},
["Coup d’envoi de la course"] = {
344647,
},
["Nova de givreliche"] = {
344650,
},
["Maître-mort de l’Antre"] = {
344654,
},
["Vulnérabilité réverbérante"] = {
344655,
},
["[DNT] Periodic PVP Trigger"] = {
344656,
},
["Faille d’Ombreflamme"] = {
344658,
344748,
},
["Goinfre vorace"] = {
344659,
},
["Turalyon Throne Sit"] = {
344660,
},
["Flacon de désagrégation"] = {
344671,
344672,
344673,
},
["9.0 Maldraxxus - Build Abom - Accessories - Shoulder Visuals (spawned)"] = {
344674,
},
["9.0 Maldraxxus - Build Abom - Accessories - Back Visuals (spawned)"] = {
344675,
},
["9.0 Maldraxxus - Build Abom - Accessories - Misc Visuals - Butterflies (spawned)"] = {
344676,
},
["9.0 Maldraxxus - Build Abom - Accessories - Misc Visuals - Faction Flag (spawned)"] = {
344677,
},
["9.0 Maldraxxus - Build Abom - Accessories - Misc Visuals - Spare Weapon (spawned)"] = {
344678,
},
["9.0 Maldraxxus - Build Abom - Accessories - Misc Visuals - Operational Instructions (spawned)"] = {
344679,
},
["9.0 Maldraxxus - Build Abom - Accessories - Misc Visuals - Pirate Flag (spawned)"] = {
344680,
},
["Légionnaire de pierre"] = {
344686,
},
["Maléfice de pestilence"] = {
344713,
},
["Frisson du tombeau"] = {
344715,
},
["Gardiens serpents"] = {
344720,
},
["Annihilation résonnante"] = {
344721,
},
["Réceptacle brûle-effroi"] = {
344732,
349857,
},
["Protection contre la pestilence"] = {
344741,
},
["Actions sur Azeroth : aura de gardien d’Alonsus (fin de quête)"] = {
344749,
},
["Dragonnet du Néant touché par la lune"] = {
344755,
},
["Âme liée : Pélagos"] = {
344756,
},
["Âme liée : Kléia"] = {
344757,
},
["Âme liée : Mikanikos"] = {
344758,
},
["Apprentissage des compétences kyrianes (unique et classe)"] = {
344763,
},
["Tête de citrouille"] = {
344765,
1258787,
},
["Champignon crânien"] = {
344766,
},
["Couronne d’indignité"] = {
344770,
},
["Force Target's Party to Cancel Conversation (Points 0) [DNT]"] = {
344779,
},
["Dépôt dans un réservoir d’anima"] = {
344780,
},
["Décharge d’adrénaline"] = {
344782,
1265359,
1265560,
},
["Arbitre de l’abject"] = {
344785,
},
["Pénitence langagière"] = {
344786,
344787,
344788,
344789,
344790,
},
["Acquisition de stèles du vice"] = {
344791,
},
["Plume d’archiviste"] = {
344792,
},
["Fournisseur de stèles du vice"] = {
344793,
},
["Heaume des dominés"] = {
344795,
},
["Champignons dorsaux"] = {
344796,
},
["Sac à dos de gravité affaibli"] = {
344797,
},
["Pousses scapulaires"] = {
344798,
},
["[DNT] Jump Dest"] = {
344799,
},
["Backdraft"] = {
344801,
},
["Fourberie angélique"] = {
344802,
},
["Réinitialiser l’historique de congrégation des alts"] = {
344804,
},
["Réinitialiser TOUT l’historique de congrégation"] = {
344805,
},
["Réinitialiser le changement de congrégation des alts"] = {
344807,
},
["Faë nocturnes - réinitialiser le changement de congrégation des alts"] = {
344808,
},
["Kyrians - réinitialiser le changement de congrégation des alts"] = {
344809,
},
["Venthyrs - réinitialiser le changement de congrégation des alts"] = {
344810,
},
["Nécro-seigneurs - réinitialiser le changement de congrégation des alts"] = {
344811,
},
["Faë nocturnes- Réinitialiser TOUT l’historique de congrégation"] = {
344812,
},
["Kyrians - Réinitialiser TOUT l’historique de congrégation"] = {
344813,
359348,
359820,
},
["Venthyrs- Réinitialiser TOUT l’historique de congrégation"] = {
344815,
},
["Nécro-seigneurs- Réinitialiser TOUT l’historique de congrégation"] = {
344816,
},
["[DNT] Carry Crate"] = {
344822,
1290500,
1313863,
},
["[DNT] Hold Sack"] = {
344823,
370791,
},
["[DNT] Read Scroll"] = {
344824,
},
["Aura jaune"] = {
344829,
},
["Complete Objective [DNT]"] = {
344834,
},
["[DNT] Shared Health Idle"] = {
344835,
344837,
},
["Fouet d’insanité"] = {
344838,
},
["Quest Abandon: Teleport [DNT]"] = {
344845,
344846,
},
["Élégie discordante"] = {
344847,
344848,
},
["Rupture de l’âme"] = {
344849,
437161,
439143,
440772,
},
["Drifting Sorrow Forecast"] = {
344853,
344855,
},
["Disparition des invoqués des appels"] = {
344877,
364286,
368889,
},
["Cœur brisé d’Al’ar"] = {
344900,
344907,
344909,
344910,
},
["Soulkeeper Attach (DNT)"] = {
344903,
344905,
344906,
},
["Aigrette fumante"] = {
344915,
344916,
344917,
},
["[DNT] Exit Scenario"] = {
344920,
},
["Maux concentrés"] = {
344925,
344926,
344927,
344928,
},
["Repositionnement"] = {
344929,
461092,
461097,
461116,
461117,
466604,
1217879,
1266207,
1266214,
},
["Ambiance"] = {
344937,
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
["Regarder la cinématique de Shadowlands"] = {
344964,
},
["Lien d’âme : Marileth, catalyseur de peste"] = {
344967,
345650,
},
["Lien d’âme : Éméni"] = {
344968,
},
["Lien d’âme : forge-os Heirmir"] = {
344969,
345649,
},
["Espoir perdu"] = {
344971,
344973,
344975,
},
["Averse du malheur"] = {
344986,
344987,
344988,
},
["Calcifier"] = {
345002,
},
["9.0 Maldraxxus - Arena Saftey Trigger - Cancel all Containment Auras (MDE)"] = {
345006,
},
["Inquisition mortelle"] = {
345011,
},
["Forcer conteneurs"] = {
345013,
},
["Prédateur en maraude"] = {
345019,
345020,
345113,
},
["Tourmenter l’âme - JdR"] = {
345022,
},
["Anneau de sauvegarde"] = {
345023,
345026,
345027,
345028,
345412,
345978,
},
["Scène : EàT"] = {
345033,
},
["Flag Tracking Quest: Runecarver Jailer Memory (DNT)"] = {
345039,
},
["Assemblage fuse-âme - abandon du véhicule"] = {
345041,
},
["Placing (DNT)"] = {
345042,
},
["Talking Head (DNT)"] = {
345043,
},
["Houlette de rechange"] = {
345052,
},
["Lancer de pièce"] = {
345053,
345055,
},
["[DNT] Blinded by the Light - Cutscene Complete"] = {
345058,
},
["Mode difficile"] = {
345065,
},
["Contrôle des adjudants"] = {
345066,
},
["Nourriture d’âme"] = {
345068,
},
["Invocation d’objet ramassable"] = {
345069,
345070,
},
["Invocation de réserve d’anima volatil"] = {
345072,
},
["Invocation de cocon d’anima instable"] = {
345073,
},
["Invocation de réserve d’anima explosive"] = {
345074,
},
["Invocation de cache d’anima dangereuse"] = {
345075,
},
["Champ d’anima stoïque"] = {
345076,
345084,
},
["Champ d’anima du maître"] = {
345077,
345083,
},
["Champ d’anima du belliciste"] = {
345078,
345082,
},
["Champ d’anima revigorant"] = {
345079,
345081,
},
["Recrue parée"] = {
345085,
345087,
345088,
345089,
345090,
345091,
345092,
345093,
345094,
345095,
345096,
345097,
},
["Temps de recharge de recrue"] = {
345086,
},
["Arsenal : armes des Maîtres des sutures"] = {
345098,
},
["Envoyez les grogas"] = {
345100,
},
["Aile-Rasoir"] = {
345102,
345182,
345183,
},
["Scie à os"] = {
345105,
345172,
345175,
},
["Amis à plumes"] = {
345107,
},
["Églantines"] = {
345111,
345207,
},
["Poussière de Chatoyaile"] = {
345112,
345168,
345169,
},
["Atours de l’exil insondable"] = {
345124,
345125,
},
["Spell Reflect Test"] = {
345127,
},
["Réanimateur spectrophasique jetable"] = {
345130,
345179,
348477,
},
["Noblesse oblige"] = {
345138,
345199,
345213,
345252,
345254,
345258,
345259,
345260,
345350,
345555,
},
["[DNT] Jailer Holds Baine"] = {
345139,
},
["Stygia Collected (DNT)"] = {
345141,
},
["Fragments brûlants"] = {
345142,
345143,
345151,
},
["Échos du malheur"] = {
345145,
345146,
345148,
345149,
345150,
345152,
345153,
},
["Bénédiction reconnaissante"] = {
345155,
},
["Flammes refroidies"] = {
345156,
345157,
},
["Soulkeeper Obtained (DNT)"] = {
345158,
},
["Contre-canalisation"] = {
345159,
345160,
},
["Défi de Zo’sorg"] = {
345161,
345162,
345921,
345922,
345923,
},
["Défi de Zo’sorg - défaite"] = {
345163,
345164,
},
["Remise de l’artéfact - FX"] = {
345165,
},
["Artéfact caché découvert"] = {
345171,
},
["Complete Daily Rep Tracking Quest"] = {
345184,
},
["[DNT] Maw Channel Omni Hover"] = {
345192,
},
["Soul Ward (DNT)"] = {
345197,
345198,
},
["[DNT] Cooldown Reset and Energy Clear"] = {
345200,
358832,
},
["Amulette de Kel’Thuzad"] = {
345203,
},
["Jouer de la flûte - Purotins (DNT)"] = {
345222,
},
["Invocation de régisseurs"] = {
345224,
},
["Invocation de chasseurs"] = {
345225,
},
["Invocation de groga"] = {
345226,
},
["Arme gravée de runes"] = {
345233,
345234,
1238281,
1238673,
},
["[DNT] Flying Spawn"] = {
345235,
},
["Libération d’âmes"] = {
345240,
345276,
345277,
345278,
348836,
348837,
348838,
348839,
348840,
348841,
348842,
348843,
348844,
348845,
348846,
348847,
348848,
},
["Souls Released (DNT)"] = {
345241,
},
["Reverse Cast: Attack1H (Target Parry) [DNT]"] = {
345247,
},
["Reverse Cast: Attack1H (Target CombatWound) [DNT]"] = {
345248,
},
["Cosmetic - Attack1HPierce (Target CombatWound) [DNT]"] = {
345249,
},
["Reverse Cast: Attack1HPierce (Target CombatWound) [DNT]"] = {
345250,
},
["Duel: Victory [DNT]"] = {
345253,
},
["Special1H>CombatWound [DNT]"] = {
345255,
},
["Tribut de Krexus"] = {
345256,
345257,
345269,
345270,
345271,
345272,
},
["Duel: Defeat [DNT]"] = {
345261,
},
["Reverse Cast: Special1H (Target CombatWound) [DNT]"] = {
345262,
},
["Ping Krexus"] = {
345268,
},
["Cri de guerre de Krexus"] = {
345274,
},
["Crypt Trigger"] = {
345281,
},
["Trait d’éternité"] = {
345286,
345287,
},
["[DNT] Pulse Threat"] = {
345288,
345290,
345830,
},
["Knockback Self 3 [DNT]"] = {
345289,
},
["Griffes poisseuses"] = {
345293,
},
["Traversée vers le Troglobar"] = {
345294,
},
["Traversée vers la grotte Lointaine"] = {
345295,
},
["Traversée vers les bassins Forloin"] = {
345296,
},
["Traversée vers le Réconfort d’Arkélios"] = {
345297,
},
["Traversée vers la retraite Oubliée"] = {
345298,
},
["Traversée vers Basse-Sylve"] = {
345299,
345300,
345301,
},
["À l’intérieur de la nécropole"] = {
345303,
},
["Lancer de vin"] = {
345304,
},
["Vigie du Geôlier"] = {
345312,
},
["Fendoir à crânes"] = {
345315,
},
["Glyphe d’assimilation"] = {
345319,
345320,
345500,
},
["Ping Instructor"] = {
345322,
},
["Faveur du champion"] = {
345323,
},
["Raz le bol de 2020"] = {
345326,
},
["[DNT] Player Buff Enable Footpads"] = {
345327,
},
["Silence du tombeau"] = {
345328,
345329,
345331,
},
["[DNT] Player Buff Enable Spear"] = {
345330,
},
["[DNT] Player Buff Enable Phial"] = {
345332,
},
["[DNT] Player Buff Enable Ring"] = {
345333,
},
["[DNT] Player Buff Enable Vial"] = {
345334,
},
["Charges"] = {
345338,
},
["Silence de mort"] = {
345340,
},
["Élan naturel"] = {
345341,
345342,
345343,
},
["Anima affaiblissant"] = {
345344,
},
["[DNT] PoA Playtest Cheat"] = {
345346,
},
["Copy Me"] = {
345348,
345386,
},
["Tourment hurlant"] = {
345353,
},
["[DNT] Magister Soul Channel"] = {
345355,
},
["Annulation des charges"] = {
345356,
},
["Chaîne haineuse"] = {
345357,
},
["Rage haineuse"] = {
345361,
},
["Infusion de vase"] = {
345364,
},
["En cours de réparation…"] = {
345367,
345369,
},
["[DNT] Shadowlands - Sound Squisher - Cancel Aura"] = {
345374,
},
["Versement en liquide"] = {
345384,
},
["Graines de catalyse"] = {
345387,
},
["Illusion : Esprit fidèle"] = {
345392,
},
["Pierre de foyer kyriane"] = {
345393,
},
["[DNT] Z'rali Rescue Credit"] = {
345394,
},
["Portal Guardian Cosmetic"] = {
345395,
},
["Vague sanglante"] = {
345397,
},
["Défi du parangon"] = {
345398,
345399,
},
["[DNT] Player Buff Enable Aegis"] = {
345403,
},
["Flag Quest - Neena Cage"] = {
345404,
},
["Autel de la Domination"] = {
345405,
},
["Orgueil révélé"] = {
345415,
345418,
},
["[DNT] Prideful Atonement"] = {
345416,
},
["Inquisiteur miséricordieux"] = {
345419,
},
["Ostracisé"] = {
345421,
},
["Saw Bwonsamdi (DNT)"] = {
345430,
},
["Valse sanglante"] = {
345431,
345432,
345436,
345439,
345442,
345443,
345444,
},
["[DNT] Corpse Catcher"] = {
345438,
1243400,
1243402,
},
["[DNT] Ping Brokers"] = {
345440,
},
["Bouclier symbiotique"] = {
345441,
},
["[DNT] Flag Quest: Intro Complete"] = {
345445,
345446,
},
["Bac de Kul Tiras débloqué"] = {
345450,
},
["Point d’orgue de fée protectrice"] = {
345451,
},
["Point d’orgue de fée courroucée"] = {
345452,
345456,
},
["Point d’orgue de fée bienveillante"] = {
345453,
},
["[DNT] Convo: \"Through the Shattered Sky\" Started"] = {
345458,
},
["Maw Intro - Corpse Scene 01"] = {
345460,
},
["Mâchonnage géant"] = {
345461,
},
["Flasque de putréfaction"] = {
345464,
345465,
},
["Limon liquéfiant"] = {
345466,
},
["Maw Intro - Corpse Scene 02"] = {
345467,
},
["Maw Intro - Corpse Scene 03"] = {
345468,
},
["[DNT] Flag Tracking Event"] = {
345470,
345472,
345473,
345475,
345476,
345477,
345478,
345479,
345480,
},
["[DNT] Sire Denathrius Slain"] = {
345481,
},
["Réalité déliée"] = {
345482,
},
["Lancer « Le marché de l’information »"] = {
345486,
},
["Appareil de réalignement spatial"] = {
345487,
},
["Limon miscible à l’infini"] = {
345489,
345490,
},
["Lancer « Interroger les habitants »"] = {
345491,
},
["Is This A Repeat? [DNT]"] = {
345492,
},
["Trait nocif"] = {
345494,
345495,
},
["[DNT] Contrivance Protection"] = {
345518,
},
["Murmure de stupéfaction"] = {
345519,
},
["Coup de gantelet"] = {
345520,
357081,
358748,
365723,
},
["Nova de feu supérieure"] = {
345523,
},
["Confusion du magicien fou"] = {
345524,
},
["[DNT] Ping-Vole"] = {
345529,
},
["Accumulateur d’anima surchargé"] = {
345530,
},
["Émetteur de champ d’anima"] = {
345531,
345533,
345534,
},
["Flammes nécrotiques"] = {
345532,
},
["Afflux empyréen"] = {
345541,
345544,
},
["Toxine d’aile-écorchée"] = {
345545,
345546,
345547,
},
["Crochet à viande de rechange"] = {
345548,
},
["Phylactère chargé"] = {
345549,
},
["Restauration de phylactère"] = {
345550,
},
["Phylactère bouillonnant"] = {
345551,
},
["Bouclier stygien"] = {
345554,
407787,
407816,
413760,
},
["Sacoche de serviteurs défectueux"] = {
345567,
},
["Serviteur défectueux"] = {
345568,
345640,
346032,
},
["[DNT] Equipment VFX Enabler Cover Spell"] = {
345572,
},
["Tête tranchée"] = {
345579,
345597,
},
["Choc pyroclastique"] = {
345594,
409445,
},
["Voracité"] = {
345595,
362637,
},
["Carcasse sans valeur"] = {
345596,
},
["Jeter une graine"] = {
345599,
345605,
345621,
},
["Flag Quest (DNT)"] = {
345600,
},
["[DNT] Lucille Untied"] = {
345601,
},
["[DNT] [ASC] - The Blade is Forged"] = {
345602,
345911,
},
["Rétablissement de l’âme"] = {
345606,
345607,
},
["Toss A Seed Aura [ DNT]"] = {
345610,
},
["[DNT] The Jailer's Grasp"] = {
345611,
345612,
},
["Tempête stygienne"] = {
345613,
345616,
},
["Bénédiction de sérénité"] = {
345615,
345620,
345634,
},
["Tête récupérée"] = {
345619,
},
["Jouer la cinématique d’intro de l’Arbitre"] = {
345622,
},
["Explosion de mort"] = {
345623,
345624,
345625,
},
["Remords"] = {
345632,
},
["La rédemption du rédempteur"] = {
345633,
},
["Abomiboum"] = {
345638,
},
["Lien d’âme : Niya"] = {
345641,
},
["Lien d’âme : Tisse-Rêves"] = {
345643,
},
["Lien d’âme : capitaine de l’Hallali Korayn"] = {
345644,
},
["Lien d’âme : Pélagos"] = {
345645,
},
["Lien d’âme : Kléia"] = {
345646,
},
["Lien d’âme : Mikanikos"] = {
345648,
},
["Lien d’âme : princesse Éméni"] = {
345651,
},
["Lien d’âme : général Draven"] = {
345652,
372692,
},
["Âme liée : Nadjia la Lame fantôme"] = {
345653,
},
["Lien d’âme : Théotar"] = {
345654,
372694,
},
["[DNT] Crystal Active West (MDE)"] = {
345657,
},
["[DNT] Crystal Active East (MDE)"] = {
345663,
},
["Toucher de l’aspirant"] = {
345666,
345667,
345668,
},
["[DNT] Snapped"] = {
345670,
},
["Infusion de chair"] = {
345672,
345673,
},
["[DNT] A Mourneblade Born"] = {
345682,
},
["Avantage des vainqueurs"] = {
345686,
345688,
345691,
},
["Exemple - sur monture"] = {
345692,
},
["Rapidité des Faë"] = {
345694,
345696,
},
["Fiole d’essence spectrale"] = {
345695,
},
["Viscères de haine amalgamée"] = {
345697,
},
["Service rendu"] = {
345702,
},
["Demandes en attente"] = {
345703,
},
["Explosion spectrale"] = {
345704,
},
["Marque d’expiation"] = {
345709,
345710,
},
["Kit de forgeron kyrian"] = {
345713,
},
["Rejoindre les Venthyrs"] = {
345715,
},
["Retournez sur vos pas !"] = {
345717,
345718,
},
["Restrictive Targeting"] = {
345720,
353530,
},
["Groupe rassemblé"] = {
345722,
},
["Visual Effect [DNT]"] = {
345731,
},
["Lancer « Continuer à explorer Tourment »"] = {
345733,
},
["Lancer « Sur la piste de Thrall »"] = {
345736,
},
["Occultation dans l’ombre"] = {
345737,
},
["Faux spectrale"] = {
345739,
},
["Plumette régisseuse"] = {
345740,
},
["Plumette perdue"] = {
345741,
},
["Volion bondissant"] = {
345742,
},
["Jeune volion"] = {
345744,
},
["Foyer d’éternelle abondance"] = {
345745,
},
["[DNT] Gurney Visual"] = {
345752,
},
["Déploiement de brancard"] = {
345753,
},
["Armure de négociant"] = {
345756,
347993,
},
["Sacoche de courrier de régisseur"] = {
345757,
},
["[DNT] RTC - SIN"] = {
345759,
},
["Boulier doré"] = {
345760,
},
["Protocole de confinement"] = {
345766,
347925,
},
["Gardien des faë"] = {
345769,
345771,
},
["Confisquer la contrebande"] = {
345770,
345996,
345997,
346006,
346096,
},
["Soin de Faë"] = {
345772,
},
["Bénédiction faë"] = {
345773,
},
["Sonder"] = {
345780,
},
["[DNT] Summon Memory"] = {
345784,
345785,
},
["Ceinture à outils d’artisan"] = {
345786,
},
["[DNT] Ring"] = {
345792,
},
["Ensemble : armure du gladiateur menaçant en étoffe"] = {
345794,
345796,
},
["Ensemble : armure du gladiateur menaçant en cuir"] = {
345797,
345798,
},
["[DNT] Summon Soothing Vesper"] = {
345799,
},
["Ensemble : cotte de mailles du gladiateur menaçant"] = {
345800,
345831,
},
["Rubis d’effusion d’âmes"] = {
345801,
},
["[DNT] Jaina Teleport"] = {
345813,
},
["[DNT] Jaina Teleport: Thrall"] = {
345816,
},
["[DNT] Jaina Teleport: Mograine"] = {
345817,
},
["[DNT] Jaina Teleport: DK 01"] = {
345818,
},
["[DNT] Jaina Teleport: DK 02"] = {
345819,
},
["[DNT] Stack Counter"] = {
345821,
},
["[DNT] Stack Counter 01"] = {
345822,
},
["[DNT] Stack Counter 02"] = {
345823,
},
["[DNT] Stack Counter 03"] = {
345824,
},
["[DNT] Stack Counter 04"] = {
345825,
},
["[DNT] Prince Renathal - Abandon"] = {
345826,
},
["[DNT] Threat +60% and Pulse 100"] = {
345827,
},
["Codex sinistre"] = {
345828,
345858,
345859,
345877,
},
["Prédestination"] = {
345829,
1224865,
1225003,
1228380,
1245141,
},
["Ensemble : armure de plaques du gladiateur menaçant"] = {
345833,
345835,
},
["[DNT] Harvester of Wrath - Phase"] = {
345834,
},
["Ensemble : armure de plaques du gladiateur sinistre"] = {
345836,
345838,
},
["Appel de régisseur"] = {
345837,
},
["Enchanted Instrument [DNT]"] = {
345839,
345855,
345860,
},
["Ensemble : cotte de mailles du gladiateur sinistre"] = {
345840,
345841,
},
["Ensemble : armure du gladiateur sinistre en cuir"] = {
345842,
345843,
},
["Ensemble : armure du gladiateur sinistre en étoffe"] = {
345844,
345845,
},
["Ensemble : armure de plaques du gladiateur notoire"] = {
345846,
345847,
},
["Ensemble : cotte de mailles du gladiateur notoire"] = {
345849,
345850,
},
["Ensemble : armure du gladiateur notoire en cuir"] = {
345851,
345852,
},
["Ensemble : armure du gladiateur notoire en étoffe"] = {
345853,
345854,
},
["Obsession frénétique"] = {
345862,
1244544,
},
["Marque de pureté"] = {
345863,
},
["Murmure de la mort"] = {
345864,
345963,
1299401,
},
["Mesures de sécurité"] = {
345869,
345870,
363164,
363165,
},
["[DNT] Spawn Note Periodic Controller"] = {
345873,
},
["Vague de mort"] = {
345876,
345889,
351100,
357871,
},
["Carry Winter Veil Gift [DNT]"] = {
345888,
},
["Theotar - Winter Veil [DNT]"] = {
345890,
},
["[DNT] In Jail"] = {
345891,
},
["Médaillon de service"] = {
345894,
},
["Verre de vin"] = {
345895,
1264653,
},
["Jouet préféré de Tremblote"] = {
345897,
345907,
345908,
},
["Articles de fête de Kevin"] = {
345899,
},
["[DNT] Jaina Beam"] = {
345903,
},
["[DNT] Jailer Beam"] = {
345909,
},
["Bourdon d’appel"] = {
345912,
345916,
},
["[DNT] Afterlives: Revendreth"] = {
345913,
},
["Dredger: Hold Paper Airplane [DNT]"] = {
345920,
},
["Fish Head on Invis Stalker [DNT]"] = {
345924,
},
["Arrêt soudain"] = {
345926,
},
["Rupture sombre"] = {
345932,
345933,
345934,
407294,
407296,
407297,
407298,
407299,
1278960,
1278963,
1278964,
1278967,
1278978,
},
["Fiole de gelée régénérante"] = {
345939,
},
["[DNT] Player Appearance"] = {
345940,
345948,
345949,
345950,
345952,
345953,
},
["Ping Slime"] = {
345947,
345959,
345960,
},
["Arsenal : cache d’armes du doute"] = {
345956,
},
["Arsenal : cache d’armes de la sagesse"] = {
345958,
},
["Croissance…"] = {
345961,
376876,
},
["[DNT] Interact Cover"] = {
345967,
},
["Suivi de quête Cronan"] = {
345969,
},
["Arsenal : armes de l’aspirant déférent"] = {
345972,
},
["super"] = {
345974,
},
["Extraction d’essence"] = {
345980,
1268885,
},
["Extracteur d’essence"] = {
345981,
},
["Summon Baby Slime"] = {
345983,
},
["Sac en suaire"] = {
345985,
},
["Bourse en soie enténébrée"] = {
345986,
},
["Protocole d’assaut"] = {
345991,
345993,
345994,
345995,
},
["Sécurité armée"] = {
345992,
346195,
346201,
346204,
348274,
348366,
348731,
},
["Rendre inerte"] = {
345999,
1317846,
},
["[DNT] Test Cooldowns"] = {
346005,
},
["Ignorer les didacticiels de la congrégation"] = {
346015,
346016,
346017,
346018,
},
["Patrons d’armure ombrepeur"] = {
346019,
},
["Dessins de joaillerie ombrepeur"] = {
346020,
},
["Patrons d’armure fracasse-os"] = {
346021,
},
["Patrons d’armure en peau ombreuse"] = {
346022,
},
["Patrons d’armure voilée-de-deuil"] = {
346023,
},
["Play Spotlight Bunny Legion Backup [DNT]"] = {
346024,
},
["Learn Spell - Cosmetic - Caster Only (DNT)"] = {
346025,
},
["Panier d’abondance"] = {
346026,
},
["Capture Players (DNT)"] = {
346031,
},
["Re-apply Aura (DNT)"] = {
346033,
346203,
},
["Tribut du phylactère"] = {
346040,
},
["Destruction des verrous"] = {
346047,
},
["Armes antreforgées"] = {
346048,
346049,
346050,
346051,
346053,
346054,
346056,
354538,
},
["Crypto-sécurité"] = {
346058,
},
["[DNT] Sleep State"] = {
346062,
346063,
},
["Cosmetic Anima Chest"] = {
346064,
},
["Indicateur de portail actif"] = {
346065,
1242879,
},
["Indicateur de portail, cible orange"] = {
346066,
},
["[DNT] Egg Spawn"] = {
346067,
},
["Indicateur de portail, cible jaune"] = {
346068,
},
["Indicateur de portail, cible verte"] = {
346069,
},
["Indicateur de portail, cible bleue"] = {
346070,
},
["Indicateur de portail, cible violette"] = {
346071,
},
["Voir le portail actif"] = {
346072,
},
["Voir l’indicateur de portail, cible orange"] = {
346073,
},
["Voir l’indicateur de portail, cible jaune"] = {
346074,
},
["Voir l’indicateur de portail, cible verte"] = {
346075,
},
["Voir l’indicateur de portail, cible bleue"] = {
346077,
},
["Voir l’indicateur de portail, cible violette"] = {
346078,
},
["[DNT] Summon Devourer"] = {
346079,
},
["[DNT] Reverse Cast"] = {
346081,
449505,
},
["Show Red Portal Area Trigger"] = {
346082,
},
["Show Orange Portal Area Trigger"] = {
346083,
},
["Show Yellow Portal Area Trigger"] = {
346085,
},
["Show Green Portal Area Trigger"] = {
346086,
},
["Show Blue Portal Area Trigger"] = {
346087,
},
["Show Purple Portal Area Trigger"] = {
346088,
},
["Armure de domination"] = {
346095,
},
["Globgrog festif"] = {
346098,
},
["Area Trigger Friction Test"] = {
346099,
},
["Déva festive"] = {
346100,
},
["Denathrius festif"] = {
346101,
},
["Conseil du Sang festif"] = {
346102,
346110,
},
["Ajustement à deux mains de moine marche-vent"] = {
346104,
},
["Condamnation tranchante"] = {
346105,
346106,
346265,
346266,
346267,
350549,
},
["Play Spotlight Bunny Stab World Backup [DNT]"] = {
346108,
},
["Tissage d’ombre"] = {
346111,
},
["Tissage d’ombre - familier - déclenchement passif"] = {
346112,
},
["Play Spotlight Bunny BFA Backup [DNT]"] = {
346114,
},
["Frappes tranchantes"] = {
346116,
346876,
346877,
},
["Vide-boyaux"] = {
346117,
},
["[DNT] Force Cast"] = {
346118,
},
["[DNT] Summon Mite"] = {
346119,
},
["[DNT] Place Egg"] = {
346120,
},
["Toucher de feu"] = {
346121,
346216,
357392,
370176,
},
["Ensemble : habits de la discorde"] = {
346126,
},
["Ensemble : atours de la discorde"] = {
346128,
},
["Ensemble : cotte de mailles de la discorde"] = {
346129,
},
["Ensemble : plaques de guerre de la discorde"] = {
346131,
},
["Chasseur-phasique viridien"] = {
346136,
},
["Serpent visqueux"] = {
346141,
},
["Corrus festive"] = {
346144,
},
["Thanatoratrice festive"] = {
346146,
},
["Longue-Branche festive"] = {
346147,
},
["Zelgar festive"] = {
346148,
},
["Thonar festif"] = {
346149,
},
["Personnages-joueurs dans l’instance - vérification"] = {
346150,
},
["Skoldus festif"] = {
346153,
},
["Missile et go"] = {
346155,
},
["Masse d’âmes festive"] = {
346156,
},
["Festin d’âme"] = {
346157,
},
["Kosarus festif"] = {
346158,
},
["Grand marteleur festif"] = {
346159,
},
["Sentinelle festive"] = {
346161,
},
["Guetteurs de mort festifs"] = {
346162,
},
["Veilleur des âmes festif"] = {
346163,
},
["Lieur Baritas festif"] = {
346164,
},
["History of Corruption [DNT]"] = {
346166,
},
["Portail de poche d’auxiliaire : Le Bastion"] = {
346167,
},
["Portail de poche d’auxiliaire : Oribos"] = {
346168,
},
["Portail de poche d’auxiliaire : Sylvarden"] = {
346170,
},
["Portail de poche d’auxiliaire : Maldraxxus"] = {
346171,
},
["Portail de poche d’auxiliaire : Revendreth"] = {
346173,
},
["On the Hunt (DNT)"] = {
346174,
},
["Synode festif"] = {
346175,
},
["Enlevé."] = {
346176,
346882,
},
["Cromwell festif"] = {
346178,
},
["Enlèvement"] = {
346180,
346892,
1256849,
1256851,
1256853,
1257067,
1257068,
1257128,
1286687,
1286688,
1307153,
1307155,
},
["« Transcendé trognon »"] = {
346181,
},
["« Fée volante »"] = {
346182,
},
["[DNT] PoA Boss Tracker"] = {
346183,
346190,
},
["Personal Phase (DNT)"] = {
346185,
352741,
},
["Tir en pleine âme"] = {
346186,
346189,
},
["Target (DNT)"] = {
346187,
},
["Lucy"] = {
346192,
},
["Clear Stun (DNT)"] = {
346194,
},
["Clear Personal Phase (DNT)"] = {
346196,
},
["Cover (DNT)"] = {
346197,
},
["Wall (DNT)"] = {
346198,
358338,
},
["Absorbing (DNT)"] = {
346206,
346207,
346211,
372189,
},
["Marche-ombre"] = {
346208,
457057,
},
["Attribution de solvant"] = {
346213,
},
["Activer le réservoir du sanctum"] = {
346214,
},
["Player Is Near Sanctum Reservoir [DNT]"] = {
346215,
},
["Accès aux couloirs Distordus de Tourment"] = {
346217,
},
["Base bleue"] = {
346218,
},
["Base jaune"] = {
346220,
},
["Base rouge"] = {
346222,
},
["Souffrance amalgamée"] = {
346224,
346225,
},
["Laisse pour mascotte antrelige"] = {
346226,
},
["Stygies fumantes"] = {
346227,
346228,
346229,
},
["Shutoff Valve"] = {
346231,
},
["Acheminement prioritaire"] = {
346232,
346233,
346355,
346356,
346357,
346371,
},
["Portal Area Trigger Visual"] = {
346234,
},
["Area Trigger Movement Controller"] = {
346235,
},
["Entourloupeuse spriggane"] = {
346236,
},
["Broker Teleport In (DNT)"] = {
346238,
},
["Hébétement inestimable"] = {
346239,
346376,
},
["Soin d’anima"] = {
346240,
346241,
},
["Lancer un conteneur d’anima"] = {
346242,
},
["Démoralisateur"] = {
346243,
},
["[DNT] Archon Invis Aura"] = {
346249,
},
["Clic de portail de la canonnière"] = {
346250,
},
["Create Crypt Key [DNT]"] = {
346254,
},
["Téléportation à l’intérieur"] = {
346256,
1278086,
},
["Caresser une créature"] = {
346258,
},
["Caresser Courage"] = {
346259,
},
["Spriggan feuille-d’hiver"] = {
346260,
},
["[DNT] Immunity Aura"] = {
346261,
346262,
347181,
},
["Nature assombrie"] = {
346263,
346264,
347837,
},
["Display (DNT)"] = {
346271,
346272,
346273,
347351,
347522,
},
["Dummy (DNT)"] = {
346274,
346275,
347299,
},
["Orbe de confinement"] = {
346276,
346277,
346281,
346282,
346290,
},
["Mawrat Strike (DNT)"] = {
346283,
346284,
},
["Liquides dangereux"] = {
346286,
},
["Distribution de courrier : liquides dangereux"] = {
346287,
},
["Distribution de courrier"] = {
346288,
346289,
346291,
346292,
346381,
346382,
1213883,
1213911,
1213920,
1213942,
},
["Courrier de fan"] = {
346293,
346294,
346741,
346742,
347346,
},
["Casier"] = {
346299,
346300,
346302,
},
["Violent tumulte"] = {
346303,
346314,
347537,
},
["[DNT] Credit: Monument Built"] = {
346306,
},
["Mâchonner la chair"] = {
346307,
355392,
},
["[DNT] Credit: Ebon Runeblade"] = {
346309,
},
["Soigner l’âme"] = {
346310,
},
["Bénédiction des Kyrians"] = {
346311,
351992,
},
["Devourer Feed (Flying)"] = {
346313,
},
["Lanterne de Force"] = {
346315,
346319,
},
["[DNT] Shadowlands - Sound Squisher - VO"] = {
346316,
},
["Pile d’âmes"] = {
346317,
},
["Brûlure de lanterne"] = {
346318,
},
["Piège entravant"] = {
346320,
346323,
346325,
},
["Toucher de Maldraxxus"] = {
346321,
},
["Cadeau de négociant"] = {
346326,
},
["Libérer le négociant"] = {
346327,
},
["Trap Protection"] = {
346328,
},
["Liquides répandus"] = {
346329,
346763,
},
["[DNT] Trap Trigger"] = {
346331,
},
["Ramassis de démons"] = {
346332,
346394,
},
["[DNT] Animate Trap"] = {
346333,
},
["Open Cage (DNT)"] = {
346334,
},
["[DNT]  Rope"] = {
346335,
346337,
346341,
},
["Caprice"] = {
346338,
},
["Vague de désintégration"] = {
346339,
360998,
360999,
361000,
361001,
},
["Férocité débridée"] = {
346340,
1296898,
},
["UI: Angry [DNT]"] = {
346342,
},
["Récriminations"] = {
346344,
},
["Lancer CTR : activation des aventures"] = {
346345,
346580,
346582,
346633,
},
["Couinement rugissant"] = {
346347,
346360,
},
["Rats-de-marée"] = {
346348,
},
["Boule-aux-rats"] = {
346349,
346350,
346351,
},
["Sinseeker Soak Visual"] = {
346352,
346353,
346354,
},
["Barrage - 0.25 Seconds - (STM)"] = {
346358,
},
["Broker Barrage (DNT)"] = {
346359,
},
["Broker Teleport Out  (DNT)"] = {
346366,
},
["Cast: EmoteTalk or EmotePoint [DNT]"] = {
346368,
},
["[DNT] Summon Mites"] = {
346378,
366314,
},
["Protecteur mâcheroc"] = {
346379,
},
["[DNT] Visitor Aura"] = {
346383,
},
["Projectile de drain d’anima"] = {
346384,
},
["Cone Line Test"] = {
346388,
},
["Vanishing (DNT)"] = {
346391,
},
["Transaction douteuse"] = {
346392,
},
["Re-Direct (DNT)"] = {
346393,
},
["Return to the Mortal Realm [DNT]"] = {
346398,
346399,
},
["Kill Credit - Spewer Valve"] = {
346400,
},
["Pickup Package Area Trigger"] = {
346401,
},
["Ride Vehicle Aura"] = {
346402,
},
["Marchandise instable"] = {
346403,
346947,
347248,
352542,
356374,
369133,
369134,
1257733,
},
["Lancer de colis"] = {
346404,
369138,
},
["Colis à charge bondissante"] = {
346405,
346406,
369140,
369141,
},
["Tourbillon/Sommeil/Effet spécial de mascotte de monte"] = {
346407,
},
["Effet spécial de mascotte de monte"] = {
346408,
},
["Tourbillon de mascotte"] = {
346409,
},
["[DNT] Package Ignore Gravity"] = {
346412,
},
["Marché conclu"] = {
346416,
},
["Make Active"] = {
346417,
},
["Colis livré"] = {
346420,
},
["Combat forcé"] = {
346425,
},
["Avertissement d’Arme gangrenée"] = {
346426,
},
["Perception des Titans"] = {
346427,
},
["Avertissement de Feuillemorts"] = {
346430,
},
["Lames d’abattage"] = {
346431,
346433,
346439,
},
["Tank Threat Modifier"] = {
346434,
},
["[DNT] Verify Code"] = {
346435,
},
["[DNT] Left Rein"] = {
346440,
356664,
375629,
381596,
382567,
1235626,
},
["[DNT] Right Rein"] = {
346441,
356665,
375628,
1235628,
},
["Avertissement du raid d’Urtz"] = {
346443,
346445,
346448,
},
["Invocation d’augure de mort"] = {
346451,
},
["Avertissement du raid de Drolkrad"] = {
346452,
},
["Blanc"] = {
346454,
},
["Réparation du miroir"] = {
346455,
},
["Active Mirror [DNT]"] = {
346456,
},
["Colère glaciaire"] = {
346459,
346469,
346525,
352999,
353808,
362566,
},
["Âme vengeresse"] = {
346460,
},
["[DNT] Emergency Mirror"] = {
346461,
},
["Avertissement du raid de Diamorta"] = {
346464,
},
["Avertissement du raid de Ti’or"] = {
346465,
},
["Activités suspectes"] = {
346470,
},
["Parcourir les codes"] = {
346471,
},
["Lancer CTR : activation du conducteur d’anima"] = {
346472,
346595,
346641,
346645,
},
["[DNT] Code Display"] = {
346474,
346475,
346476,
346477,
346478,
},
["Explosion douloureuse"] = {
346483,
},
["[DNT] Boss Spawn"] = {
346491,
346493,
346494,
},
["Aile protectrice spectrale"] = {
346495,
},
["Chaîne céleste"] = {
346496,
346546,
346552,
347226,
347230,
},
["Appât : membres du groupe"] = {
346497,
},
["Lancer CTR : activation de la voie de l’Ascension"] = {
346498,
},
["Lancer CTR : activation du réseau de téléportation"] = {
346501,
346568,
346583,
346646,
346647,
},
["Colis caractériels"] = {
346509,
},
["Recouvert de bourbe"] = {
346510,
},
["Quest"] = {
346511,
385659,
385660,
385662,
385666,
385667,
385668,
385669,
385670,
385671,
385672,
385674,
385675,
385676,
385677,
385678,
385679,
385680,
385682,
385683,
385684,
385685,
385686,
385687,
385688,
385689,
385690,
426020,
426021,
426022,
426023,
426024,
426025,
444381,
444382,
444383,
444385,
444386,
444387,
444388,
444389,
444390,
444391,
444392,
444393,
444394,
444395,
444396,
444397,
444398,
444399,
444400,
444402,
444403,
444404,
444405,
444406,
466688,
466689,
466690,
466691,
471806,
471807,
471808,
471809,
},
["Aggravation"] = {
346513,
},
["[DNT] Solution Display"] = {
346515,
346516,
346517,
346518,
346519,
346535,
346553,
346555,
346556,
346557,
},
["Recouvert de cruor"] = {
346520,
},
["Recouvert de pus"] = {
346521,
},
["Recouvert de gelée"] = {
346524,
},
["Destruction gelée"] = {
346530,
348744,
356957,
356958,
},
["Victime de Rémornia"] = {
346533,
},
["Ping Soul"] = {
346536,
},
["Rune stygienne de l’oubli"] = {
346539,
},
["Oubli stygien"] = {
346541,
},
["Courroux de Sin’dane"] = {
346549,
},
["AICast: Start Escort [DNT]"] = {
346550,
},
["Mécaplaneur de Tazavesh"] = {
346554,
},
["Escort: Aura Applied [DNT]"] = {
346560,
},
["Enduire l’arme"] = {
346564,
},
["Clairvoyance volée"] = {
346565,
346566,
},
["Chaîne céleste ancrée"] = {
346569,
},
["Ajustement d’EXP"] = {
346571,
},
["[DNT] Credit: Listen to Bolvar"] = {
346573,
},
["Anchored Check (DNT)"] = {
346577,
},
["Chain Immune (DNT)"] = {
346581,
},
["Véhicule chat de gelée"] = {
346587,
354528,
},
["Étreinte de la mort"] = {
346599,
},
["Lancer CTR : activation de la fabrique à Abominations"] = {
346601,
},
["Toxine fléau-d’âme"] = {
346604,
},
["Souffrance irradiante"] = {
346607,
346610,
346611,
},
["Soul Ward State (DNT)"] = {
346609,
},
["Siphonneur phasique"] = {
346615,
},
["Tourment siphonné"] = {
346616,
346626,
},
["Apprendre escale : redoute Lugubre"] = {
346617,
},
["Apprendre escale : camp de réfugiés"] = {
346618,
},
["Apprendre escale : Sombrehavre"] = {
346620,
},
["[DNT] Credit: Siphoner Full"] = {
346621,
},
["Mâchonnage vorace"] = {
346624,
},
["Âme vidée"] = {
346625,
},
["Molosse d’ombre enragé"] = {
346627,
},
["Découverte du trajet aérien des Kyrians"] = {
346635,
},
["Découverte du trajet aérien des Venthyrs"] = {
346636,
},
["Découverte du trajet aérien des Nécro-seigneurs"] = {
346637,
},
["Découverte du trajet aérien des Faë nocturnes"] = {
346638,
},
["Lancer CTR : activation de la cour des Braises"] = {
346640,
},
["Lancer CTR : activation du jardin d’hiver de la Reine"] = {
346648,
},
["Manigances magiques"] = {
346649,
},
["[DNT] Fox Ping"] = {
346650,
},
["Éruption d’orgueil"] = {
346655,
346656,
346657,
346658,
346660,
346661,
},
["Bombardement stygique"] = {
346659,
346662,
346689,
346691,
},
["Artisanat : Ceinture à outils d’artisan"] = {
346666,
},
["Artisanat : Charme de discorde"] = {
346667,
},
["Artisanat : Charme de focalisation"] = {
346668,
},
["Artisanat : Charme de célérité"] = {
346669,
},
["Artisanat : Rafraîchissements empyréens"] = {
346670,
},
["Artisanat : Boulier doré"] = {
346671,
},
["Artisanat : Médaillon de service."] = {
346672,
},
["Artisanat : Flasque de sérénité"] = {
346673,
},
["Artisanat : Anneau de sauvegarde"] = {
346674,
},
["Artisanat : Planeur marcheciel"] = {
346675,
},
["Artisanat : Égide forgée par l’esprit"] = {
346676,
},
["Artisanat : Sacoche de courrier de régisseur"] = {
346677,
},
["Artisanat : Bourdon d’appel"] = {
346678,
},
["Artisanat : Fiole de givreliche"] = {
346679,
},
["Artisanat : Souliers du héraut"] = {
346680,
},
["Pointes à âmes"] = {
346681,
346685,
346705,
346762,
346775,
346776,
346777,
346778,
},
["Pointes à âmes - Indicateur de dégâts"] = {
346682,
},
["Lancer la bombe"] = {
346683,
346684,
412254,
412258,
412259,
414401,
419743,
419867,
1295797,
1317885,
},
["Transport d’explosifs"] = {
346686,
},
["Expulsion stygique"] = {
346688,
},
["Riposte du duelliste"] = {
346690,
},
["Invocation d’un domestique dévoué"] = {
346692,
346695,
346696,
346698,
},
["Fabriquer un carillon"] = {
346699,
},
["Réaction - emote"] = {
346700,
},
["Invocation de stèle du vice"] = {
346702,
},
["Expiation du ravisseur"] = {
346707,
},
["Expiation du profanateur"] = {
346708,
},
["Expiation du traître"] = {
346710,
},
["Expiation du déshonoré"] = {
346711,
},
["Expiation du vengeur"] = {
346712,
347284,
347288,
},
["Expiation du despote"] = {
346713,
},
["Expiation des archivistes"] = {
346714,
},
["Expiation du conspirateur"] = {
346715,
},
["Expiation du prédateur"] = {
346716,
},
["Expiation du transcendé"] = {
346717,
},
["PH Wolf Serpent"] = {
346718,
},
["Sérénade"] = {
346719,
365072,
},
["Lieu de prière"] = {
346720,
},
["Ping Alexandros"] = {
346721,
},
["Infection stygienne"] = {
346722,
1294993,
1294994,
1295022,
1295080,
1298817,
1299950,
},
["Effets de Garrosh"] = {
346726,
},
["Repair Bell [DNT]"] = {
346729,
346873,
346894,
346896,
346898,
346900,
346902,
346904,
346906,
346908,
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
["Chaînes célestes"] = {
346733,
},
["Morsure cliquetante"] = {
346737,
},
["Feindre la mort permanent (flaque de sang noir et mouches, pas d’animation)"] = {
346738,
},
["Bell Duration [DNT]"] = {
346739,
},
["[DNT] Stanikos Aura"] = {
346743,
},
["Debug (DNT)"] = {
346744,
397078,
},
["Guet-apens"] = {
346747,
1235091,
},
["Repaired: Bell 01 [DNT]"] = {
346749,
},
["En décomposition"] = {
346750,
},
["Salive ombreuse"] = {
346751,
346752,
346753,
346754,
346755,
},
["Ve'rayn Summon (DNT)"] = {
346756,
346757,
},
["Ping Ve'rayn (DNT)"] = {
346759,
},
["Gain Conduit Energy [DNT]"] = {
346760,
356732,
},
["Coup ultra-puissant"] = {
346761,
},
["Cycle d’assainissement"] = {
346766,
366826,
366827,
},
["Ravisseur stygien"] = {
346767,
346769,
},
["Morsure de broyage"] = {
346770,
},
["Rapt soudain"] = {
346771,
346773,
346779,
346780,
},
["Déposer les chaînes célestes"] = {
346772,
},
["Give Loot (DNT)"] = {
346774,
},
["Réquisition de recherches"] = {
346781,
347019,
},
["Porteur de stèles du vice"] = {
346782,
},
["Clés de crypte"] = {
346783,
},
["[DNT] Check Achievements"] = {
346787,
},
["Œil du Geôlier : ravisseurs ailés"] = {
346789,
},
["Lame touchée par le vice"] = {
346790,
346792,
346793,
346794,
},
["Channeling"] = {
346804,
346806,
346815,
},
["Rugissement déchirant"] = {
346807,
355256,
1307109,
},
["Sinstone Chest Looted [DNT]"] = {
346816,
},
["[DNT] Tormented"] = {
346817,
346855,
},
["Terrain de chasse"] = {
346820,
},
["Dissolution de l’Antre"] = {
346821,
},
["Frappe de repos éternel"] = {
346822,
},
["Enchaînement furieux"] = {
346823,
},
["Téléportation et Disparition"] = {
346825,
},
["Champ d’assainissement"] = {
346828,
},
["Tir percutant"] = {
346832,
},
["Marquage d’âme"] = {
346835,
348177,
348178,
},
["[DNT] Achievement Tracking"] = {
346837,
346838,
346839,
346865,
},
["Talisman de défiance destinée"] = {
346841,
346849,
346850,
346864,
},
["Résidu alchimique"] = {
346844,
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
351674,
},
["[DNT] Power Phase: 2"] = {
346851,
},
["[DNT] Power Phase: 3"] = {
346852,
},
["[DNT] Ping Soul"] = {
346858,
},
["Open (DNT)"] = {
346860,
},
["Marque du Geôlier"] = {
346871,
346875,
348168,
348169,
348187,
},
["Rapt stygien"] = {
346880,
346881,
},
["Deux pieds gauches"] = {
346891,
346912,
346932,
},
["Ring Bell [DNT]"] = {
346910,
346911,
},
["Âme flétrie"] = {
346913,
},
["Murmures sans fin"] = {
346914,
},
["Talisman de stabilisation d’âme"] = {
346917,
},
["Fureur du castellan"] = {
346933,
346934,
346935,
},
["Health Check (DNT)"] = {
346936,
},
["Souffrance déformée"] = {
346937,
346939,
},
["Maintenir la gueule"] = {
346941,
},
["Buttons (DNT)"] = {
346943,
},
["Souffrance manifeste"] = {
346944,
346945,
},
["Distribution de courrier : marchandise instable"] = {
346946,
},
["Opérateur du portail actif"] = {
346948,
},
["Apparition d’une arbalète"] = {
346951,
},
["Purification par le feu"] = {
346957,
346959,
346960,
346964,
347036,
348359,
348360,
359415,
},
["Éclat naissant"] = {
346958,
346982,
},
["Champ purificateur"] = {
346961,
},
["Mandat postal"] = {
346962,
346966,
346967,
},
["Cosmetic (DNT)"] = {
346963,
346965,
},
["Superposition de l’activation de Chair recomposée"] = {
346968,
346970,
},
["[DNT] Summon Vault Defender"] = {
346971,
},
["Linceul d’âmes"] = {
346972,
},
["Âme naissante"] = {
346977,
},
["Chaîne de lettres"] = {
346979,
346981,
346984,
347025,
347071,
},
["Défense renforcée"] = {
346980,
347015,
1234686,
1263306,
},
["Armure écrasée"] = {
346986,
374642,
},
["[DNT] Glimmerflies"] = {
346988,
},
["Réactivation de Chair recomposée"] = {
346989,
},
["Réceptacle de tourment - JdR"] = {
346993,
},
["Déplacement haute technologie"] = {
346994,
},
["[DNT] Bron Eject Launch to Point"] = {
346997,
347259,
},
["Vigilance accrue"] = {
346998,
},
["Give Conjured Refreshment [DNT]"] = {
347001,
347002,
347003,
347005,
347006,
347007,
347009,
347010,
347011,
347012,
},
["Technique d’assemblage"] = {
347013,
},
["Déconversion titanesque"] = {
347014,
347028,
},
["Dummy Magic Nuke"] = {
347018,
},
["Cachet de l’Invisible"] = {
347020,
},
["Sutures compactes"] = {
347024,
347050,
},
["[DNT] Wave Tracking Aura"] = {
347026,
358821,
358822,
},
["[DNT] To the Moon"] = {
347027,
},
["Chaîne de lettres V2"] = {
347029,
347030,
347031,
347041,
347114,
347513,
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
["[DNT] Hide North Widget"] = {
347038,
},
["[DNT] Hide South Widget"] = {
347039,
},
["[DNT] Mysteries of Death - Complete"] = {
347040,
},
["Imprégnation stygienne"] = {
347042,
},
["Chaîne de lettres tourbillonnante"] = {
347043,
},
["Corruption stygienne"] = {
347044,
},
["[DNT] Jen's Test Trigger"] = {
347056,
},
["[DNT] Cleanup on Abandon"] = {
347061,
},
["[DNT] Mikanikos Vehicle Self Targetted"] = {
347063,
},
["[DNT] Bron Vent VFX"] = {
347067,
},
["Connexion runique stygienne"] = {
347073,
},
["Essence de marche-faille enchâssée"] = {
347080,
},
["Mot de rappel"] = {
347086,
350687,
352763,
352764,
355318,
357919,
358713,
},
["Assaut cristallin"] = {
347090,
},
["Fracas titanesque"] = {
347094,
},
["Détonation stygienne"] = {
347095,
347096,
},
["Bouclier de sécurité"] = {
347097,
},
["Rockjaw Protector Summon (DNT)"] = {
347098,
},
["Poches extradimensionnelles"] = {
347107,
},
["Bracelet d’ancienneté"] = {
347108,
},
["Loupe au charme insolite"] = {
347109,
},
["Insigne : responsable des achats"] = {
347110,
},
["Réceptacle des esprits infortunés"] = {
347111,
},
["Catalyseur apocalyptique"] = {
347112,
347133,
347144,
},
["Prisme de chance rituel"] = {
347113,
},
["Attaquer l’horreur d’ossium"] = {
347127,
},
["Rupture de carcasse"] = {
347128,
},
["Griffes noircies"] = {
347130,
347131,
},
["Exposure - Right"] = {
347134,
},
["Exposure - Top"] = {
347135,
},
["Exposure - Left"] = {
347136,
},
["Exposure - Bottom"] = {
347137,
},
["Exposure - Top Right"] = {
347138,
},
["Exposure - Top Left"] = {
347139,
},
["Exposure - Bottom Left"] = {
347140,
},
["Exposure - Bottom Right"] = {
347141,
},
["Vague d’appréhension"] = {
347143,
347145,
347146,
},
["Conduit de malheur"] = {
347147,
347186,
},
["Triple technique"] = {
347150,
347152,
348706,
348707,
352343,
1245751,
1245752,
1245756,
},
["Coup de crochet"] = {
347151,
348058,
353595,
353596,
434437,
468587,
},
["Dégoût concentré"] = {
347154,
},
["Forgerune"] = {
347158,
439568,
},
["Rugissement assemblé"] = {
347161,
},
["Vents de l’infini"] = {
347162,
347382,
347383,
347398,
347401,
347521,
},
["Abomination - Mama Tomalin"] = {
347169,
},
["Kill Credit: Mawrat"] = {
347170,
},
["Appel de spécificité de congrégation entendu"] = {
347171,
},
["Lancer une bouteille du Bastion"] = {
347172,
},
["Festin de poisson en croûte très sucré"] = {
347174,
347175,
347176,
347177,
},
["Chant festif"] = {
347182,
347183,
1290303,
1331099,
},
["[DNT] Animation Aura"] = {
347187,
347188,
347189,
},
["Cadeau de fête"] = {
347190,
347192,
},
["Répandre l’esprit des fêtes"] = {
347191,
},
["Sacrifice de l’ancien"] = {
347193,
},
["Visuals [DNT]"] = {
347194,
353850,
353893,
353913,
354418,
},
["Protection de l’ancien"] = {
347195,
},
["Invocation de Stanikos"] = {
347196,
},
["Roses éternelles de Théotar"] = {
347197,
347198,
},
["Drag Geode (DNT)"] = {
347199,
347200,
},
["Chandelles romantiques"] = {
347201,
},
["Éclairage romantique"] = {
347202,
},
["Eau de Cologne envoûtante de Théotar"] = {
347203,
},
["Parfum envoûtant de Théotar"] = {
347204,
},
["Courroux du Geôlier"] = {
347208,
1234582,
},
["Poing recousu"] = {
347209,
},
["Attisé par la violence"] = {
347213,
347214,
383103,
383104,
},
["Barrière fanatique"] = {
347223,
},
["Pas de contournement"] = {
347225,
351225,
},
["test - ljs"] = {
347229,
},
["Rat de l’Antre à la vélocité inhabituelle"] = {
347231,
},
["Miasmes touchés par l’Antre"] = {
347232,
348065,
},
["Infuseur fantasmagorique"] = {
347233,
347234,
347235,
347236,
347237,
347238,
347239,
347240,
},
["Chaîne de lévitation animée"] = {
347241,
},
["Déchirure ombreuse"] = {
347242,
},
["Hurlement creux"] = {
347243,
},
["Entaille abyssale"] = {
347244,
},
["Vide stygien"] = {
347245,
347246,
347247,
},
["Seigneur des mouches nécrophages"] = {
347250,
},
["Rasaile jaillissante"] = {
347251,
},
["Activate Object - Open"] = {
347252,
},
["Activate Object - Close"] = {
347253,
},
["Coasseur de guerre vicieux"] = {
347255,
347256,
},
["Party Hat [DNT]"] = {
347257,
347258,
},
["Afterimage Cosmetics"] = {
347262,
},
["Quest Launch: BFA (DNT)"] = {
347264,
},
["Exclusion [DNT]"] = {
347267,
},
["Relocalisateur"] = {
347268,
347272,
347275,
347276,
347300,
347301,
347302,
347303,
347309,
347310,
347311,
347312,
347729,
347730,
347731,
347732,
347803,
347804,
347805,
347806,
347821,
347823,
347824,
347825,
347838,
347994,
347996,
348261,
348262,
1245210,
},
["Chaînes d’éternité"] = {
347269,
347554,
347556,
350280,
354173,
},
["9.0 Oribos - Azeroth Visitors - Thassarian and Koltira - RA"] = {
347270,
},
["Choc annihilant"] = {
347274,
},
["[DNT] Convo: Withering Presence Aggro"] = {
347278,
},
["[DNT] Convo: Withering Presence Mid-Fight"] = {
347279,
},
["Hurlement prédateur"] = {
347283,
},
["Effroi lancinant"] = {
347286,
},
["[DNT] Cancel Convo: Icecrown Intro"] = {
347287,
},
["Feindre la mort permanent (flaque de sang)"] = {
347289,
},
["Ame fugitive"] = {
347290,
},
["Écho de l’oubli"] = {
347291,
347292,
347454,
347512,
347518,
352997,
355386,
355387,
357621,
362568,
},
["Phylactery Death Cosmetic"] = {
347293,
347505,
},
["Sort d’apparition des progéniteurs"] = {
347304,
},
["Drain d’énergie du gardien des progéniteurs"] = {
347305,
},
["Flammes de fusion"] = {
347314,
},
["Réfraction d’énergie : attaque"] = {
347321,
},
["Energy Core Cosmetics A"] = {
347328,
},
["Rayon amplificateur : attaque"] = {
347330,
347331,
},
["Impulsion disruptive"] = {
347337,
387862,
},
["Réalité désintégrée"] = {
347361,
},
["Regard du Geôlier"] = {
347369,
347939,
348313,
348314,
352342,
352344,
352346,
353630,
353636,
},
["Dance Area Trigger"] = {
347376,
},
["Main squelettique collante"] = {
347378,
},
["Grapple Point"] = {
347379,
},
["[DNT] Energy Coloration"] = {
347380,
},
["Les limbes"] = {
347384,
},
["Déploiement de relocalisateurs"] = {
347392,
1245377,
1246898,
},
["Lancer de relocalisateurs"] = {
347396,
347397,
347997,
},
["Herse"] = {
347404,
356310,
356314,
},
["[DNT] Dionae Defeated"] = {
347406,
},
["Furtivité dimensionnelle"] = {
347407,
347408,
347410,
347773,
},
["Recherche de souvenirs perdus"] = {
347413,
},
["Random Package Visual (Thunderfury)"] = {
347415,
},
["Summon Hand Pet (DNT)"] = {
347420,
},
["Mers mortelles"] = {
347422,
347423,
354497,
},
["Relocalisateurs"] = {
347426,
358783,
},
["Relocalisation"] = {
347427,
354263,
354264,
367351,
417944,
417952,
417954,
418020,
418021,
418022,
427812,
1252702,
},
["Retour en sécurité sur la rive"] = {
347430,
347431,
},
["Arsenal : armes du gladiateur menaçant"] = {
347437,
347438,
},
["Arsenal : armes de l’aspirant menaçant"] = {
347439,
347440,
},
["Arsenal : armes de l’aspirant sinistre"] = {
347441,
347442,
},
["Arsenal : armes du gladiateur sinistre"] = {
347443,
347444,
},
["Arsenal : armes de l’aspirant notoire"] = {
347445,
347446,
},
["Arsenal : armes du gladiateur notoire"] = {
347447,
347448,
},
["Arsenal : armes de l’aspirant corrompu"] = {
347449,
347450,
},
["Arsenal : armes du gladiateur corrompu"] = {
347451,
347452,
},
["[DNT] Summon Blocker"] = {
347453,
},
["Filet très citronné aux herbes"] = {
347455,
347457,
},
["Divinité générique"] = {
347456,
},
["Œil du Geôlier : pas de palier 5"] = {
347459,
},
["Shuri"] = {
347481,
347485,
347610,
352241,
354447,
1245579,
1245580,
1245583,
},
["Voranimeuse"] = {
347491,
},
["Niveau d’objet JcJ non coté"] = {
347492,
347503,
356141,
356142,
},
["Mort squelettique"] = {
347502,
},
["Coursevent"] = {
347504,
347602,
347604,
347605,
347606,
347957,
350426,
350737,
351187,
352211,
352303,
356191,
357216,
358847,
358848,
358964,
358975,
358981,
358990,
358993,
359135,
359471,
},
["The Final Pieces - Quest Kill Credit (DNT)"] = {
347506,
},
["Résurrection additionnelle"] = {
347507,
},
["Festin de Sombrelune sublime"] = {
347508,
347509,
347510,
347511,
},
["Salve carabinée"] = {
347516,
347517,
348551,
},
["Random Package Visual (Ardenweald)"] = {
347530,
},
["Random Package Visual (Bastion)"] = {
347531,
},
["Random Package Visual (Maldraxxus)"] = {
347532,
},
["Random Package Visual (Venthyr)"] = {
347533,
},
["Random Package Visual (Gold)"] = {
347534,
},
["Random Package Visual (Weapons)"] = {
347535,
},
["Marteleur apprivoisé"] = {
347536,
},
["Vérification de vol"] = {
347540,
347547,
},
["Cancel Fade (DNT)"] = {
347541,
},
["Boss Death [DNT]"] = {
347542,
},
["Boss Despawn [DNT]"] = {
347543,
},
["End Wave 1 [DNT]"] = {
347544,
},
["End Wave 2 [DNT]"] = {
347545,
},
["Start Wave 1 [DNT]"] = {
347546,
},
["Tir de forestier"] = {
347548,
1236622,
},
["Start Trail [DNT]"] = {
347557,
377816,
},
["Forestier (arc)"] = {
347560,
},
["Sprigganisation"] = {
347565,
347573,
},
["[DNT] Delayed Credit: Calcis Escort"] = {
347574,
},
["[DNT] Credit: Calcis Escort"] = {
347575,
},
["[DNT] Bron Aggro Aura"] = {
347593,
},
["[DNT] Bron Immune CC Aura"] = {
347595,
},
["Neutraliseur de sentinelle"] = {
347596,
},
["Renversement de la calèche"] = {
347598,
358841,
},
["Suivi de rubis infusé"] = {
347600,
347601,
},
["Marque de la banshee"] = {
347607,
467902,
},
["Sylvanas"] = {
347608,
348143,
349938,
350903,
350904,
350905,
350906,
350943,
351863,
351890,
351928,
352206,
352311,
352312,
352845,
353660,
353687,
354968,
354970,
355073,
355148,
355347,
355348,
355369,
355488,
355490,
355491,
355537,
356562,
356848,
356849,
356850,
356902,
357041,
357097,
357098,
357101,
357104,
357105,
357722,
357723,
357724,
357725,
357734,
357758,
357762,
357765,
357766,
357887,
358485,
358550,
358586,
358703,
358794,
358806,
358815,
358816,
358817,
358844,
358985,
359062,
359429,
359430,
359431,
366539,
400215,
421832,
},
["[DNT] Mikanikos Aura Transfer"] = {
347612,
},
["Prestelame"] = {
347623,
347744,
347780,
355830,
355831,
355832,
355833,
},
["[DNT] Dummy Do Nothing"] = {
347624,
},
["Lame d’énergie"] = {
347632,
347633,
},
["Étoile d’énergie"] = {
347635,
347636,
},
["Phase : sauvetage du poste de garde"] = {
347639,
},
["Burning Impact (Audio Only) [DNT]"] = {
347640,
347641,
347642,
347643,
},
["Invocation d’un phalynx"] = {
347644,
},
["Seed of the Abyss"] = {
347648,
},
["Privilège de Denathrius"] = {
347649,
},
["Oribos - Portal Between Floors - UP - West"] = {
347651,
},
["Anima Charge"] = {
347658,
},
["Oribos - Portal Between Floors - UP - East"] = {
347659,
},
["Dague de l’ombre"] = {
347670,
348089,
353935,
467741,
467745,
},
["Brume affamée"] = {
347671,
347679,
347683,
347712,
347715,
347733,
347737,
347740,
347747,
347755,
352987,
353058,
354080,
354087,
354093,
356064,
},
["Veille nécrotique"] = {
347674,
},
["[DNT] Maw VFX Test Controller"] = {
347689,
},
["[DNT] Maw VFX Test"] = {
347691,
347692,
347693,
347695,
347697,
347699,
},
["Puissance du général Draven"] = {
347698,
347700,
},
["Create Backpack"] = {
347701,
},
["Rappel des relocalisateurs"] = {
347705,
347706,
347708,
347998,
},
["Kill Credit: Security Selected [DNT]"] = {
347707,
},
["Kill Credit: Refreshment Selected [DNT]"] = {
347709,
},
["Kill Credit: Entertainment Selected [DNT]"] = {
347710,
},
["Kill Credit: Decoration Selected [DNT]"] = {
347711,
},
["Coupe-papier"] = {
347716,
},
["Noyau de fission"] = {
347717,
},
["Kassir: +10 Bonus Happiness [DNT]"] = {
347722,
},
["Cot cot cot !"] = {
347727,
347728,
347743,
},
["Dissipation du portail"] = {
347734,
358807,
},
["Ouverture de colis"] = {
347738,
},
["Libération des animaux"] = {
347739,
},
["Music (DNT)"] = {
347753,
347890,
347892,
},
["Relique des Fondateurs"] = {
347760,
},
["Âme démoniaque"] = {
347765,
449614,
449801,
449811,
450510,
1238675,
1238676,
1239715,
},
["[DNT] Hit Stalkers"] = {
347770,
},
["Expédié en courrier prioritaire"] = {
347771,
},
["Zone prioritaire"] = {
347772,
},
["Filtre anti-spam"] = {
347775,
},
["Main du Geôlier"] = {
347795,
353618,
},
["Flèche barbelée"] = {
347807,
351000,
},
["Cuirasaure de béryl"] = {
347810,
},
["Flambeciel saphir"] = {
347812,
},
["Phénix plumefeu"] = {
347813,
},
["Tir de missive"] = {
347814,
347822,
},
["Catalyseur de cendres"] = {
347819,
390370,
390371,
},
["Ligne d'arrivée"] = {
347830,
},
["Ralentissement temporel"] = {
347850,
358791,
},
["[DNT] 9.0 Shadowlands - Steward Song Controller - RTPC Aura"] = {
347853,
},
["[DNT] Credit: Cauldron Escort"] = {
347856,
347857,
},
["[DNT] Flash"] = {
347863,
},
["[DNT] Crowd Meter"] = {
347900,
},
["Augmentation voilée"] = {
347901,
},
["Courrier indésirable"] = {
347902,
347903,
},
["Runecarver RTC - Breaking Free - Broadcast (DNT)"] = {
347911,
},
["Dummy Package Missile"] = {
347922,
},
["Cosmetic Letter Spit"] = {
347931,
347932,
},
["Spy Reveal Enabled"] = {
347937,
},
["Lancer de colis abîmé"] = {
347938,
347942,
},
["Destruction de courrier"] = {
347956,
347959,
},
["Protection du gardien"] = {
347958,
},
["Armure rotative"] = {
347964,
347992,
353422,
365745,
},
["Warlord Lt Safety Aura"] = {
347987,
},
["Dix de tours"] = {
347988,
347990,
347991,
352787,
354172,
},
["Le seigneur de guerre charge la porte"] = {
347995,
},
["Ping Random Unique Customer"] = {
348001,
348002,
},
["Séquestration"] = {
348003,
1216400,
},
["Timbre-poste"] = {
348008,
},
["Forestier (dague)"] = {
348010,
},
["Sac en main"] = {
348015,
},
["Cosmetic Ground Sit/UseStanding Breakable - RZN"] = {
348016,
},
["[DNT] Switch Seats"] = {
348030,
398956,
398957,
},
["Push Loot"] = {
348047,
},
["Trait oculaire"] = {
348054,
348070,
348737,
348981,
351141,
355747,
358271,
},
["VO Aura"] = {
348057,
},
["Samophlange contrefait"] = {
348059,
},
["Samophlangeage positif"] = {
348060,
348061,
},
["Mains mystiques désincarnées"] = {
348063,
348068,
348073,
356919,
},
["Vérification des jouets et mascottes"] = {
348066,
},
["Lance d’assaut"] = {
348074,
},
["Network Maintenance [DNT]"] = {
348079,
},
["Amplification : matrice de défense"] = {
348082,
},
["[DNT] Dummy Spell"] = {
348086,
1236316,
1237358,
1240495,
1240536,
1287361,
1294128,
1294129,
1294247,
},
["Eye of the Jailer: Add Points"] = {
348090,
},
["Tour d’anima"] = {
348101,
348104,
348110,
348111,
348112,
},
["Siphon d’anima…"] = {
348103,
},
["Tour d’anima A"] = {
348105,
},
["Pouvoirs de l’Antre"] = {
348106,
352276,
},
["Tour d’anima B"] = {
348113,
},
["Tour d’anima C"] = {
348114,
},
["Tour d’anima D"] = {
348115,
},
["Purger les pouvoirs de l’Antre"] = {
348116,
348120,
},
["Éjection stygienne"] = {
348117,
348118,
350066,
},
["Comble de courtoisie"] = {
348119,
},
["Réinitialiser le suivi de quêtes"] = {
348122,
},
["À bras le corps"] = {
348124,
348128,
348372,
},
["Sort de monte - droite"] = {
348126,
353415,
},
["Récupération du bras droit"] = {
348127,
},
["Body Armor Left Cosmetic"] = {
348129,
353423,
},
["Hymnaire de la voie"] = {
348135,
348140,
348141,
},
["Lyre de dessein sacré"] = {
348136,
348137,
},
["Cloche divine d’instructeur"] = {
348138,
348139,
367896,
},
["[DNT] Leap Of Faith Cooldown Reset"] = {
348142,
},
["Jeremy's Scene With Text"] = {
348144,
},
["Dislocation"] = {
348145,
353375,
353417,
353418,
353419,
353504,
353510,
353519,
358431,
443921,
444045,
451378,
1233984,
1233986,
},
["Forme de banshee"] = {
348146,
350564,
352690,
353224,
359361,
},
["[DNT] Launch 8.3 Breadcrumb Quest"] = {
348158,
},
["Afflux figé"] = {
348160,
},
["Ancien vagabond"] = {
348162,
},
["Dilatation temporelle"] = {
348173,
348174,
348695,
357170,
361029,
393828,
396194,
},
["Démarrer une conversation privée"] = {
348184,
348185,
348188,
},
["Phase personnelle"] = {
348194,
},
["POI Information 001"] = {
348200,
},
["POI Information 002"] = {
348202,
},
["POI Information 003"] = {
348204,
},
["POI Information 004"] = {
348205,
},
["POI Information 005"] = {
348206,
},
["POI Information 006"] = {
348207,
},
["POI Information 007"] = {
348208,
},
["POI Information 008"] = {
348209,
},
["POI Information 009"] = {
348210,
},
["POI Information 010"] = {
348211,
},
["POI Information 011"] = {
348212,
},
["POI Information 012"] = {
348213,
},
["POI Information 013"] = {
348214,
},
["POI Information 014"] = {
348215,
},
["POI Information 015"] = {
348216,
},
["POI Information 016"] = {
348217,
},
["POI Information 017"] = {
348218,
},
["POI Information 018"] = {
348219,
},
["POI Information 019"] = {
348220,
},
["POI Information 020"] = {
348221,
},
["[DNT] Passenger Protection Aura"] = {
348223,
},
["Safety"] = {
348227,
},
["Valeur inerte"] = {
348236,
},
["Conversation (DNT)"] = {
348237,
348238,
348239,
348240,
351988,
372695,
373289,
394756,
1287506,
1287713,
1287918,
1292167,
1292168,
1292176,
1292181,
1292183,
1292186,
},
["Chromie Time Ejection"] = {
348248,
},
["Initialisation de la grille"] = {
348253,
},
["Pointes activées"] = {
348256,
348257,
},
["Animation pré-incantation du piège à clous"] = {
348258,
},
["Animation d’incantation du piège à clous"] = {
348259,
},
["Activer les traqueurs de pointes"] = {
348260,
},
["[DNT] Leap Into Battle"] = {
348269,
},
["Annihilation ciblée"] = {
348273,
348384,
},
["Purger les pouvoirs"] = {
348287,
348288,
},
["Pouvoir de l’Antre"] = {
348289,
},
["Grande tour"] = {
348291,
},
["Petite tour"] = {
348292,
},
["[DNT] Boundary Fallback"] = {
348294,
},
["[DNT] Boundary Crowd Shove"] = {
348295,
},
["[DNT] Crowd Checker"] = {
348296,
},
["[DNT] Send Wave 01"] = {
348297,
},
["[DNT] Send Wave 02"] = {
348298,
},
["Frappe de forestier"] = {
348299,
},
["Pièges à clous séquentiels"] = {
348301,
},
["[DNT] Drumset EAB"] = {
348308,
},
["Séquence de pointes 01 : échiquier alterné"] = {
348316,
},
["Wakeru"] = {
348326,
348333,
},
["Tombe la pluie !"] = {
348330,
1214135,
1214453,
1214454,
1214455,
1214457,
},
["Forcer pluie"] = {
348332,
},
["Champ de réfraction"] = {
348334,
348339,
348340,
348353,
},
["[DNT] Energy Regen"] = {
348336,
},
["Séquence de pointes 02 : carré tombant"] = {
348351,
},
["[DNT] Spike Balls Area Trigger"] = {
348354,
},
["Sol de cellule de confinement"] = {
348358,
},
["Mirror Teleport"] = {
348362,
},
["Balle cloutée"] = {
348363,
350806,
350872,
},
["Jeremy's Test Path Spell"] = {
348368,
},
["Jeremy's Test Taxi Path Visual Start"] = {
348369,
},
["Jeremy's Test Taxi Path Visual End"] = {
348370,
},
["[DNT] Hit Notes"] = {
348375,
},
["[DNT] Despawn Timer"] = {
348376,
},
["[DNT] Hold Aura"] = {
348377,
},
["Sort d’invocation de noyau d’énergie"] = {
348378,
},
["Rayon amplificateur : défense"] = {
348379,
348380,
},
["Missiles de matrice de défense"] = {
348381,
348382,
348383,
},
["Butoir clouté"] = {
348390,
},
["Soul Shard Cosmetic"] = {
348395,
},
["[DNT] Check Stage Positions"] = {
348397,
359438,
},
["[DNT] Exit Instance"] = {
348404,
348405,
},
["Clé des Yeux"] = {
348408,
},
["Artisanat légendaire"] = {
348409,
},
["Souvenir de N’Zoth"] = {
348416,
},
["Geignement perçant"] = {
348428,
445207,
},
["Copier l’image"] = {
348429,
348430,
362419,
362420,
},
["Extraction de l’éclat d’âme"] = {
348431,
349021,
},
["Épuisement d’âme"] = {
348434,
348978,
348983,
355376,
358164,
1300235,
1300516,
},
["[DNT] Orange Rune Pick Up"] = {
348435,
},
["Code de contournement : Helvète"] = {
348437,
},
["[DNT] Security Panel Trigger"] = {
348438,
},
["Code de contournement : Lys"] = {
348447,
},
["Code de contournement : Skog"] = {
348449,
},
["Code de contournement : Fryse"] = {
348450,
},
["Code de contournement : Morke"] = {
348451,
},
["[DNT] Yellow Rune Pick Up"] = {
348452,
},
["[DNT] Green Rune Pick Up"] = {
348453,
},
["[DNT] Blue Rune Pick Up"] = {
348454,
},
["[DNT] Purple Rune Pick Up"] = {
348455,
},
["Piège serre-flamme"] = {
348456,
348460,
348461,
359261,
359487,
},
["Saut de tachyons - gauche"] = {
348457,
},
["Saut de tachyons - droite"] = {
348458,
},
["Mine d’âme"] = {
348462,
359110,
359111,
},
["Éruption serre-flamme"] = {
348463,
356870,
},
["Cape rémanente de Ve’nari"] = {
348464,
348466,
},
["Capture Target Area Trigger"] = {
348469,
},
["Force cinétique périodique"] = {
348470,
348471,
350147,
350148,
350149,
350150,
},
["Défenseur vigilant"] = {
348472,
},
["Emprise de tourment"] = {
348474,
350144,
350145,
350151,
},
["Dysfonctionnement de réanimateur spectrophasique"] = {
348478,
},
["Remplacement de l’animation oisive"] = {
348480,
},
["Fer de hache ébréché"] = {
348482,
},
["Médaillon terni"] = {
348483,
348484,
348485,
},
["Sceau de vengeance"] = {
348506,
348507,
},
["Marteau réverbérant"] = {
348508,
348513,
348520,
356317,
359035,
},
["[DNT] Green Verification Aura"] = {
348509,
},
["[DNT] Yellow Verification Aura"] = {
348510,
},
["Ponction gorgée de sang"] = {
348511,
348512,
},
["[DNT] Orange Verification Aura"] = {
348514,
},
["[DNT] Blue Verification Aura"] = {
348515,
},
["[DNT] Purple Verification Aura"] = {
348516,
},
["[DNT] Bypass Channel Orange"] = {
348521,
},
["[DNT] Bypass Channel Yellow"] = {
348522,
},
["[DNT] Bypass Channel Green"] = {
348525,
},
["[DNT] Bypass Channel Blue"] = {
348526,
},
["[DNT] Bypass Channel Purple"] = {
348527,
},
["Téléportation : Sillage nécrotique"] = {
348529,
},
["Téléportation : Malepeste"] = {
348531,
},
["Téléportation : Brumes de Tirna Scithe"] = {
348533,
},
["Téléportation : flèches de l’Ascension"] = {
348535,
},
["Téléportation : théâtre de la Souffrance"] = {
348536,
},
["Téléportation : l’Autre côté"] = {
348537,
},
["Téléportation : profondeurs Sanguines"] = {
348538,
},
["Élixir revitalisant"] = {
348541,
348542,
348543,
},
["[DNT] Titan Console Display"] = {
348544,
},
["Orbe de rétablissement"] = {
348545,
348546,
348548,
},
["[DNT] Break Free"] = {
348549,
},
["[DNT] Guitar EAB"] = {
348552,
},
["[DNT] Interact with Instrument"] = {
348553,
},
["Modifier la couleur de la barre d’énergie (grise)"] = {
348555,
},
["Bourse de grumelot"] = {
348560,
},
["Kokopo"] = {
348561,
},
["[DNT] Note Stacks"] = {
348563,
},
["Lancer de boisson"] = {
348566,
},
["Jazzy"] = {
348567,
350319,
},
["Interlude infini"] = {
348568,
},
["Fracas d’âme"] = {
348578,
348579,
},
["Activation des pièges à clous"] = {
348583,
},
["Crédit de mort : Lien d’âme avec Tisse-Rêves"] = {
348589,
},
["Crédit de mort : Lien d’âme avec Korayn"] = {
348590,
},
["Séquence de pointes intermédiaire"] = {
348598,
355110,
355527,
355531,
355532,
359193,
},
["Saut nain"] = {
348601,
},
["Pourrissement d’anima"] = {
348603,
348743,
},
["Colonne de foudre"] = {
348609,
348610,
},
["Explosion des Hinterlands"] = {
348611,
348612,
348613,
},
["Marteau-boomerang"] = {
348614,
348615,
348616,
348657,
348658,
348659,
},
["Invisibilité de quête 10"] = {
348617,
},
["Voir Invisibilité de quête 10"] = {
348618,
},
["[DNT] Bron Driver Record Aura"] = {
348624,
},
["Télétransfert"] = {
348625,
},
["Tir profanateur"] = {
348626,
348627,
350652,
356377,
356378,
356379,
},
["Détection de stygies"] = {
348628,
},
["Sombre conjuration"] = {
348629,
352530,
354162,
355124,
355125,
355449,
},
["Visual (DNT)"] = {
348630,
},
["Siphon de stygies"] = {
348633,
348713,
348714,
},
["GGO - Test Spell - Shield"] = {
348637,
},
["Retour des damnés"] = {
348638,
},
["Broker Curator Teleport Impact [DNT]"] = {
348641,
},
["Ténèbres fracassantes"] = {
348648,
348649,
348650,
1246584,
1246730,
},
["Dark Evocation Cosmetic"] = {
348651,
357954,
},
["Récupération de l’éclat d’âme"] = {
348652,
348653,
},
["Sauter sur le piédestal"] = {
348664,
},
["Entracte - Piège à clous à l’entrée"] = {
348665,
},
["Test Spewl"] = {
348715,
},
["Soul Ignition (Test)"] = {
348718,
},
["[DNT] Ride Strafe Vehicle"] = {
348719,
349020,
},
["[DNT] Cancel Tribute Tracking Aura"] = {
348720,
},
["Cosmetic Arm Left"] = {
348728,
},
["Cosmetic Arm Right"] = {
348729,
},
["Cosmetic Arms Both"] = {
348730,
},
["Lancer Salle de torture : Thrall"] = {
348732,
},
["Broker Curator MoveForce Reduction [DNT]"] = {
348741,
},
["Invocation d’un assassin"] = {
348745,
349921,
350062,
350064,
},
["Gorm de guerre vicieux"] = {
348769,
348770,
},
["Éclat glaciaire"] = {
348774,
348777,
},
["Cosmetic Spawn Spell"] = {
348781,
},
["Évaluation de la menace"] = {
348784,
},
["Entrer dans le phylactère"] = {
348785,
352190,
354539,
},
["Barre d’énergie de rage"] = {
348786,
},
["Proto-verrou cantabilien"] = {
348792,
365840,
366107,
},
["Quitter le phylactère"] = {
348794,
351923,
351924,
352194,
354591,
},
["Grêle assombrie"] = {
348797,
348798,
},
["Bouclier sombre stygien"] = {
348805,
},
["Open Window: Tuskarr Foundation [DNT]"] = {
348849,
},
["Choice: Fishing Raft (Tuskarr) [DNT]"] = {
348850,
},
["Choice: Dummy [DNT]"] = {
348851,
},
["Radeau de pêche rohart"] = {
348852,
348854,
},
["Summon: Fishing Raft [DNT]"] = {
348853,
},
["Petit-lait de phoque aigre"] = {
348855,
},
["Encens ancestral"] = {
348857,
},
["Pêche somnolente"] = {
348858,
},
["Fishing Raft (Construction) [DNT]"] = {
348860,
},
["Site: Foundation (Tuskarr) [DNT]"] = {
348861,
},
["Summon: Platform (Tuskarr) [DNT]"] = {
348862,
},
["Summon: Banner (Tuskarr) [DNT]"] = {
348863,
},
["Summon: Spell Focus (Tuskarr) [DNT]"] = {
348864,
},
["Summon: Fish Rack (Tuskarr) [DNT]"] = {
348866,
},
["Cohésion nécrotique"] = {
348867,
348873,
348880,
348883,
348886,
348887,
348889,
348890,
},
["Intermédiaires"] = {
348869,
},
["Knockback All Nearby (Construction Site Spawn) [DNT]"] = {
348884,
},
["Dest Selector [DNT]"] = {
348888,
},
["Zoom avant du fusil à lunette extra longue portée"] = {
348893,
},
["Fusil à lunette extra longue portée"] = {
348894,
348914,
348918,
348922,
348937,
348938,
348939,
348941,
348945,
348950,
348956,
348973,
},
["Summon: Fishing Pole (Tuskarr) [DNT]"] = {
348895,
},
["Summon: Small Basket (Tuskarr) [DNT]"] = {
348897,
},
["Summon: Large Basket (Tuskarr) [DNT]"] = {
348898,
},
["Summon: Tacklebox (Tuskarr) [DNT]"] = {
348899,
},
["Fishing Raft (Built) [DNT]"] = {
348901,
},
["Construction Done: Ping [DNT]"] = {
348902,
},
["Chitine désolée"] = {
348904,
},
["Construction Finished [DNT]"] = {
348906,
},
["Graine sauvage éthérée"] = {
348908,
348909,
},
["Graine sauvage algide"] = {
348910,
348911,
},
["Summon: Fishing Raft (Interact) [DNT]"] = {
348913,
},
["Summon: Tuskarr Fisher [DNT]"] = {
348917,
348920,
},
["Summon: Foreman (Tuskarr) [DNT]"] = {
348924,
},
["Dégustation de poisson"] = {
348925,
},
["Summon: Fish Lamppost (Tuskarr) [DNT]"] = {
348927,
},
["Raft Launch [DNT]"] = {
348932,
},
["Periodic: On Water Check [DNT]"] = {
348934,
},
["Remove: 2 Infused Rubies [DNT]"] = {
348935,
},
["Zoom arrière du fusil à lunette extra longue portée"] = {
348936,
348946,
},
["Extreme Scope Rifle (Visual Effect)"] = {
348954,
},
["Intro Phase 1 Conversation"] = {
348960,
},
["Grenade chaîne-éclat"] = {
348963,
},
["Nid de tisseuses gangrenées"] = {
348964,
},
["Explosion chaîne-éclat"] = {
348965,
348966,
348967,
348968,
},
["Immune"] = {
348970,
},
["Brouillard annonciateur"] = {
348971,
},
["Téléportation vers les salles de l’Expiation -> SUD"] = {
348975,
},
["Téléportation vers les salles de l’Expiation -> NORD"] = {
348976,
},
["Looted Antonement Crypt Key [DNT]"] = {
348982,
},
["Entraves de combattant"] = {
348985,
350415,
},
["Entrave de combattant"] = {
348986,
348987,
348988,
348989,
348990,
350485,
350778,
350927,
351133,
352769,
353197,
353198,
358842,
},
["Confirm [DNT]"] = {
348991,
348993,
348994,
348995,
348996,
348997,
348998,
348999,
349000,
349001,
358681,
},
["Confirmation Check [DNT]"] = {
348992,
349002,
349003,
349005,
349006,
349007,
349008,
349009,
349010,
349011,
359566,
},
["[DNT] Energy Timer"] = {
349004,
},
["Offre"] = {
349015,
},
["[DNT] Vehicle Check"] = {
349016,
349018,
},
["Bouton d’enchère"] = {
349017,
},
["Annuler l’enchère"] = {
349019,
},
["Summon: Choice Interact (Tuskarr) [DNT]"] = {
349023,
},
["Summon: Construction Interact (Tuskarr) [DNT]"] = {
349024,
},
["Summon: Vignette (Fishing Raft) [DNT]"] = {
349025,
},
["Riff de guitare"] = {
349026,
},
["Regard de mort titanesque"] = {
349028,
349030,
349031,
349035,
352811,
352812,
352814,
352826,
},
["Objective: Collect Wood [DNT]"] = {
349032,
},
["Objective: Collect Rope [DNT]"] = {
349033,
},
["Objective: Collect Fishing Gear [DNT]"] = {
349034,
},
["Summon: Wood Pile (Tuskarr) [DNT]"] = {
349036,
},
["Summon: Rope (Tuskarr) [DNT]"] = {
349037,
},
["Summon: Fishing Gear (Tuskarr) [DNT]"] = {
349038,
},
["Check: Wood Pile (Tuskarr) [DNT]"] = {
349040,
},
["Check: Rope (Tuskarr) [DNT]"] = {
349041,
},
["Check: Fishing Gear (Tuskarr) [DNT]"] = {
349042,
},
["Free Conduit Energy [DNT]"] = {
349043,
},
["Haleur de chantier"] = {
349044,
},
["Controller: Gathering [DNT]"] = {
349045,
},
["Transport de bois"] = {
349048,
},
["[DNT] Listened to Briefing"] = {
349052,
},
["Invocation d’un dragon mécanique"] = {
349062,
349078,
},
["[DNT] Portal Opened"] = {
349075,
},
["Portail vers Tranquillien"] = {
349076,
},
["Grenade annulatrice"] = {
349087,
},
["Cage d’énergie"] = {
349091,
357150,
357832,
},
["Darkmoon Dance Competition - Play Scene - Normal Difficulty"] = {
349094,
},
["Summon: Lord Renard[DNT]"] = {
349097,
},
["Arc rayonnant"] = {
349101,
},
["Écho de l’Ombreterre"] = {
349102,
},
["Danse des canards"] = {
349103,
349633,
},
["Volte"] = {
349104,
349635,
},
["Poing levé"] = {
349105,
349636,
},
["Déguisement humain élégant"] = {
349107,
365767,
},
["Gather: Check Materials [DNT]"] = {
349112,
},
["Téléportation !"] = {
349116,
366105,
1292662,
},
["Gather: Turn In Materials [DNT]"] = {
349126,
},
["Dragon mécanique – descendre"] = {
349128,
349227,
349491,
},
["Dragon mécanique – monter"] = {
349129,
349224,
349489,
},
["Visuel d’apparition"] = {
349138,
},
["Trait radieux"] = {
349141,
},
["Transport de corde"] = {
349144,
},
["Transport d’équipement de pêche"] = {
349148,
},
["Suite du seigneur Goupil"] = {
349151,
349252,
},
["Summon: Lord Renard [DNT]"] = {
349153,
},
["Dragon mécanique"] = {
349155,
},
["Mechanical Dragon - Climb Trigger"] = {
349165,
},
["Mechanical Dragon - Volume1 - Main"] = {
349173,
},
["Mechanical Dragon - Path X-2"] = {
349174,
},
["Mechanical Dragon - Upper to Mid Via Offramp"] = {
349175,
},
["Bénédiction sanguine"] = {
349176,
},
["[DNT] Southeast Arrival"] = {
349182,
},
["[DNT] Southwest Arrival"] = {
349183,
},
["[DNT] North Arrival"] = {
349188,
},
["Remove Disguise Allowed [DNT]"] = {
349245,
},
["Cancel All Auras [DNT]"] = {
349251,
},
["Cancel Entourage [ DNT]"] = {
349253,
},
["Disguise and Summon (dnt)"] = {
349254,
},
["Mechanical Dragon - Volume2"] = {
349255,
},
["Summon: Lady Renata [DNT]"] = {
349256,
},
["Mechanical Dragon - Path 2-3"] = {
349257,
},
["Phase 2 Intro Conversation"] = {
349268,
},
["Lancer la corsèque"] = {
349270,
},
["Corsèque prête"] = {
349271,
349273,
},
["Phase 2 Robot Activation Conversation"] = {
349280,
},
["Construction Done: Remove Auras [DNT]"] = {
349281,
},
["Whistlewind Monitor [DNT]"] = {
349282,
349348,
},
["Whistlewind Hook [DNT]"] = {
349291,
349303,
349329,
},
["Invocation de l’amalgame de colère"] = {
349294,
},
["Crochet sifflevent"] = {
349300,
349378,
349430,
349462,
},
["Visuals: Carrying Rope [DNT]"] = {
349304,
},
["Visuals: Carrying Wood [DNT]"] = {
349312,
},
["Visuals: Carrying Fishing Gear [DNT]"] = {
349314,
},
["Crochet des courants aériens"] = {
349315,
},
["Moustachification !"] = {
349322,
349323,
349352,
349353,
349369,
349371,
349524,
349525,
349526,
366478,
366515,
366527,
},
["Edge of Annihilation Weapon Cosmetic"] = {
349333,
},
["Objective: Kill Attackers [DNT]"] = {
349334,
},
["Objective: Kill Boss [DNT]"] = {
349335,
},
["Controller: Defend [DNT]"] = {
349336,
},
["Défense du chantier"] = {
349338,
},
["Anneau de détermination"] = {
349342,
349343,
},
["[DNT] Ring of Determination - Down"] = {
349349,
},
["[DNT] Ring of Determination - Up"] = {
349350,
},
["[DNT] Entered Ring"] = {
349357,
},
["Voyages"] = {
349367,
349426,
},
["Accélération sonique"] = {
349396,
349453,
},
["Améliorateur de traversée des négociants"] = {
349397,
},
["Transformation corruptrice"] = {
349405,
},
["Chaînes de domination"] = {
349419,
349451,
349458,
352317,
352318,
352319,
356650,
356769,
367931,
368643,
369045,
},
["Check: Wave Attackers (Tuskarr) [DNT]"] = {
349421,
},
["Summon: Murloc (Melee) [DNT]"] = {
349423,
},
["Summon: Murloc (Caster) [DNT]"] = {
349424,
},
["Check: Boss (Tuskarr) [DNT]"] = {
349427,
},
["Summon: Murloc King [DNT]"] = {
349433,
},
["[DNT] Race Won"] = {
349442,
368176,
},
["Cancel Alleria Moustache override [DNT]"] = {
349454,
},
["Cancel Bird Moustache Override [DNT]"] = {
349455,
},
["[DNT] Race Started"] = {
349460,
},
["Invocation de Salandria"] = {
349465,
},
["Entraînement de Salandria"] = {
349466,
},
["Ping Vandellor"] = {
349468,
},
["Ping Salandria"] = {
349476,
},
["Tocsin funeste"] = {
349477,
349481,
},
["Festin vorace"] = {
349496,
349498,
349628,
349629,
350013,
},
["Balle de vent"] = {
349503,
},
["Credit: Valley of Heroes 01 [dnt]"] = {
349509,
},
["Credit: Valley of Heroes 00 [dnt]"] = {
349511,
},
["Credit: Valley of Heroes 02 [dnt]"] = {
349513,
},
["Credit: Valley of Heroes 03 [dnt]"] = {
349514,
},
["Objective: Stomp Pests [DNT]"] = {
349516,
},
["Extermination de chantier"] = {
349517,
},
["Controller: Stomp [DNT]"] = {
349518,
},
["Check: Pests (Tuskarr) [DNT]"] = {
349519,
},
["Summon: Rat [DNT]"] = {
349520,
},
["Summon: Snail [DNT]"] = {
349521,
},
["Piétinement de nuisible"] = {
349527,
349528,
},
["Cancel turalyon Moustache override [DNT]"] = {
349529,
},
["Coup de pied à un nuisible"] = {
349530,
349531,
},
["Site: Foundation (Gnoll Monster) [DNT]"] = {
349541,
},
["Choice: Cages (Gnoll Monster) [DNT]"] = {
349543,
},
["Cages (Construction) [DNT]"] = {
349545,
},
["Cages (Built) [DNT]"] = {
349546,
},
["Summon:  Platform (Gnoll) [DNT]"] = {
349548,
},
["[DNT] Brew 1"] = {
349549,
},
["[DNT] Ranseur Discussion"] = {
349550,
},
["Tenir la sonde"] = {
349552,
},
["[DNT] Brew 2"] = {
349554,
},
["[DNT] Brew 3"] = {
349555,
},
["Réacteurs de dragon mécanique"] = {
349557,
349668,
},
["[DNT] Brew 4"] = {
349558,
},
["[DNT] Brew 5"] = {
349559,
},
["Égide tutélaire"] = {
349562,
372298,
403654,
},
["Enfourcher le destrier"] = {
349567,
},
["Mechanical Dragon - Upper to Mid - Dive"] = {
349583,
},
["Mechanical Dragon - Upper To Mid - Dive"] = {
349592,
},
["Mechanical Dragon - Path 1-1b Cut Right"] = {
349596,
},
["Mechanical Dragon - Volume1 - Cut Right"] = {
349608,
},
["[DNT] Push Engraver"] = {
349611,
},
["Credit: General Hammond [dnt]"] = {
349622,
},
["Sinople Sifflevent"] = {
349631,
349649,
},
["Emprise de la faim"] = {
349653,
349658,
349663,
},
["Déflagration d’azérite de dragon mécanique"] = {
349665,
349673,
349732,
349742,
349758,
},
["[DNT] Final Strike"] = {
349670,
},
["[DNT] Ping Thurgaden"] = {
349676,
},
["Construction Started [DNT]"] = {
349743,
},
["Foundation Spawned  [DNT]"] = {
349745,
},
["Summon: Gnoll Foreman [DNT]"] = {
349749,
},
["Summon: Construction Table (Gnoll Monster) [DNT]"] = {
349751,
},
["Summon: Cage (Gnoll) [DNT]"] = {
349752,
},
["Summon: Banner (Gnoll) [DNT]"] = {
349756,
},
["Summon: Barrel (Gnoll) [DNT]"] = {
349763,
},
["Summon: Crate (Gnoll) [DNT]"] = {
349764,
},
["Summon: Bag (Gnoll) [DNT]"] = {
349765,
},
["Summon: Awning (Gnoll) [DNT]"] = {
349766,
},
["Objective: Workers [DNT]"] = {
349768,
},
["Controller: Workers (Monster) [DNT]"] = {
349769,
},
["Check: Gnoll Worker (Monster) [DNT]"] = {
349770,
},
["Solo de saxo"] = {
349771,
},
["[DNT] Vocal EAB"] = {
349772,
},
["[DNT] Trumpet EAB"] = {
349788,
},
["Slide de trompette"] = {
349789,
},
["Rapport d’évaluation"] = {
349793,
},
["GGO - Test - Line Attack"] = {
349795,
},
["Festin final"] = {
349797,
349798,
349800,
349801,
349803,
349808,
},
["Invocation de transport"] = {
349804,
349884,
349885,
363915,
},
["[DNT] Spawn Dissolve + Bats"] = {
349809,
},
["_JKL - test"] = {
349810,
},
["Test Item Creation"] = {
349812,
},
["Pièce de centurion"] = {
349820,
349828,
349833,
},
["Pièce d’assemblage"] = {
349821,
349822,
349825,
349829,
349830,
349831,
349832,
349834,
349835,
349837,
349838,
353764,
},
["Traqueur de guerre vicieux"] = {
349823,
349824,
},
["[DNT] Note spawning"] = {
349827,
},
["Boost 2.0 [Hunter] - Grant Generic Hunter Pet"] = {
349836,
},
["Matrice de barrière d’énergie"] = {
349839,
349841,
349913,
349930,
},
["Foreman Killed: Ping [DNT]"] = {
349842,
},
["Charge nécrotique"] = {
349845,
},
["Contrôle de centurion surchargé"] = {
349846,
},
["Invocation de centurion surchargé"] = {
349847,
349849,
},
["Summoned Necrotic Bulwark - Abandon Vehicle"] = {
349848,
},
["Invocation de rempart nécrotique (IU)"] = {
349851,
},
["Fleur d’anima"] = {
349852,
350417,
350430,
350432,
350434,
},
["Ascension hautemarche"] = {
349853,
},
["DNT - Test Spell for Descriptions"] = {
349856,
},
["Capuche d’influence"] = {
349859,
},
["Délire stygique"] = {
349864,
},
["Maintien d’âmes"] = {
349870,
349871,
},
["Détecteur de stygies"] = {
349872,
},
["Explosion chargée à bloc"] = {
349874,
350288,
350289,
350425,
},
["[DNT] Rampart Loc 1"] = {
349875,
},
["[DNT] Rampart Loc 2"] = {
349876,
},
["Cône de souffrance A"] = {
349879,
},
["Cône de souffrance B"] = {
349880,
},
["Cône de souffrance C"] = {
349881,
},
["Cône de souffrance D"] = {
349882,
},
["[DNT] Rampart Loc 3"] = {
349883,
},
["Sélectionneur de cône de souffrance"] = {
349888,
},
["[DNT] No Parry"] = {
349892,
},
["[DNT] Client A - Perdition Hold"] = {
349894,
349903,
},
["[DNT] Client B - Perdition Hold"] = {
349896,
349904,
},
["[DNT] Client C - Perdition Hold"] = {
349899,
349905,
},
["[DNT] Client D - Perdition Hold"] = {
349901,
},
["Déplacement runique"] = {
349906,
349931,
},
["Orbe de tourment"] = {
349908,
349909,
350676,
},
["[DNT] Uther Vehicle"] = {
349914,
},
["Test Sound - Broker Music Short Activate [DNT]"] = {
349915,
},
["Pierre runique abîmée"] = {
349916,
349917,
351074,
},
["Invocation d’assassins"] = {
349922,
351124,
351125,
351126,
351127,
},
["Test Sound - Broker Music Short Activate B [DNT]"] = {
349925,
},
["Test Sound - Broker Music Hero Aura [DNT]"] = {
349926,
},
["Autorité du nécro-seigneur"] = {
349928,
},
["Protocole de flagellation"] = {
349933,
349934,
349940,
349942,
},
["Bruffalon distingué"] = {
349935,
},
["Play IGC: Bastion"] = {
349936,
349937,
349946,
},
["Libellonne ambrée"] = {
349943,
},
["Épingle à cheveux en thorium"] = {
349944,
349996,
},
["Cancel Aura - Bastion"] = {
349945,
},
["[DNT] Battle of Ardenweald Completed"] = {
349947,
},
["[DNT] Summon Shackler"] = {
349957,
349958,
349959,
349963,
349964,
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
["Tir du Zerekriss"] = {
349975,
349990,
350014,
350130,
357186,
},
["Chaînes de halage"] = {
349978,
349979,
355180,
356009,
356010,
356073,
358609,
358760,
410299,
},
["Insérer la page"] = {
349982,
349983,
349984,
},
["Éruptions tourmentées"] = {
349985,
352933,
},
["Protocole de vidange"] = {
349987,
},
["Modificateur 1"] = {
349991,
},
["Modificateur 2"] = {
349992,
},
["Modificateur 3"] = {
349993,
},
["Modificateur d’ennemi 1"] = {
349994,
},
["Modificateur d’ennemi 2"] = {
349995,
},
["Brume dense"] = {
349998,
},
["Gloire du Séjour céleste"] = {
350005,
},
["Main brisée de Gargolmar"] = {
350007,
},
["Âme défiante"] = {
350011,
},
["Lame éternelle d’Agatha"] = {
350012,
350016,
350017,
350018,
350024,
350027,
350031,
350032,
350700,
355551,
},
["[DNT] Attendant Work"] = {
350029,
},
["Âme fracturée"] = {
350034,
353069,
354002,
354004,
421873,
1221010,
},
["Regard écrasant d’Arthura"] = {
350036,
350038,
350039,
350040,
355670,
356075,
},
["Noyau d’anima exposé"] = {
350037,
},
["File d’attente pour les Salles de confinement"] = {
350042,
},
["File d’attente pour la descente Cramoisie"] = {
350043,
},
["File d’attente pour le Cœur de la Corruption"] = {
350044,
},
["Anima corrosif"] = {
350045,
},
["File d’attente pour la défense de Dazar’alor"] = {
350046,
},
["File d’attente pour le marché avec la mort"] = {
350047,
},
["File d’attente pour la victoire ou la mort"] = {
350048,
},
["File d’attente pour le siège de Dazar’alor"] = {
350049,
},
["File d’attente pour la chute de l’empire"] = {
350050,
},
["File d’attente pour la puissance de l’Alliance"] = {
350051,
},
["File d’attente pour le Creuset des Tempêtes"] = {
350052,
},
["File d’attente pour la grande réception"] = {
350053,
},
["File d’attente pour les profondeurs des fidèles"] = {
350054,
},
["File d’attente pour le cercle des astres"] = {
350055,
},
["File d’attente pour la vision de la Destinée"] = {
350056,
},
["File d’attente pour les salles de la Dévotion"] = {
350057,
},
["File d’attente pour le don de chair"] = {
350058,
},
["File d’attente pour le rêve éveillé"] = {
350059,
},
["Décombres anciens"] = {
350060,
350061,
350063,
},
["Lame des Mörgestran"] = {
350065,
},
["Emprise de la malveillance"] = {
350076,
350077,
350080,
350082,
350694,
353332,
355123,
357810,
357811,
},
["Frappe descendante d’Aradne"] = {
350078,
350081,
350083,
350084,
350085,
350087,
350093,
350098,
350099,
350674,
355715,
355717,
355722,
355726,
355727,
355728,
},
["Annihilation tourbillonnante"] = {
350086,
350090,
},
["[DNT] Battle Ring"] = {
350092,
467650,
1236925,
1236929,
},
["[DNT] Battle Ring Attacker Ping"] = {
350094,
1236931,
},
["Éruption d’agonie"] = {
350096,
350100,
350110,
350691,
},
["Chaînes de damnation"] = {
350101,
350102,
},
["Terminal"] = {
350103,
350563,
},
["Chant éploré de Brynja"] = {
350104,
350107,
350109,
350111,
351139,
351142,
},
["Agent de malveillance"] = {
350105,
},
["Enclave de chagrin"] = {
350112,
350152,
},
["[NYI] Hot Streak"] = {
350113,
350115,
},
["Tueur de rats de l’Antre"] = {
350116,
350590,
},
["Âme d’archonte"] = {
350117,
350119,
},
["Précognition"] = {
350124,
350135,
377360,
377362,
},
["Cosmetic - Slime Helmet"] = {
350125,
},
["Fantastique"] = {
350127,
},
["Puissance fantastique"] = {
350128,
},
["Sombre technique"] = {
350129,
350131,
350133,
},
["Bannière plantée"] = {
350139,
1277188,
},
["Chevalière d’âme en peine du Vide"] = {
350140,
},
["Âme en peine du Vide"] = {
350141,
350142,
358930,
451234,
451235,
455316,
1279165,
1279281,
},
["Défendre le point"] = {
350153,
},
["Égide brillante d’Annhylde"] = {
350154,
350155,
350157,
350158,
355592,
355594,
},
["Défendre la position"] = {
350156,
350194,
},
["Invocation de la calèche du prince"] = {
350160,
},
["Calèche du prince"] = {
350161,
353343,
353352,
353359,
},
["Transformée"] = {
350162,
},
["Conjonction fatidique"] = {
350167,
350169,
350207,
350355,
350421,
353043,
353425,
353426,
353427,
355509,
},
["Torghast XP Display [DNT]"] = {
350170,
},
["Fantasmes volés"] = {
350177,
350257,
},
["Impact majeur de Daschla"] = {
350179,
350183,
350184,
350185,
},
["Récupération des fantasmes"] = {
350182,
350266,
359341,
},
["Entrée dans le souvenir"] = {
350186,
350187,
350192,
},
["Fantasmes instables"] = {
350188,
},
["Barre d’énergie de tourment"] = {
350189,
},
["Invocation de voleur de fantasmes"] = {
350190,
350420,
},
["Frappe sans fin"] = {
350202,
350205,
},
["Flèche personnelle"] = {
350203,
},
["Entaille à répétition"] = {
350206,
358644,
},
["Fixation malveillante"] = {
350209,
},
["Prévisualisation du cône de souffrance"] = {
350210,
350214,
350215,
350216,
},
["Projectile de prévisualisation de cône de souffrance"] = {
350211,
},
["Indulgente"] = {
350218,
350230,
352819,
353284,
354498,
},
["Magmargot"] = {
350219,
},
["Limace de magma liquide"] = {
350220,
},
["Phase 2 Trigger"] = {
350221,
350222,
},
["Ch 3 Notes (DNT)"] = {
350224,
},
["Phase 3 Trigger"] = {
350225,
350226,
},
["Tir de missile de zone"] = {
350227,
421646,
421661,
},
["Potion de putrification"] = {
350233,
350237,
},
["Toggle 20% Pass Notes (DNT)"] = {
350235,
350236,
},
["Prévisualisation du cône d’Écho de souffrance"] = {
350244,
350245,
350246,
},
["Bobine Tesla épuisée"] = {
350248,
},
["Déruneur"] = {
350250,
350251,
350253,
350256,
350258,
350259,
350589,
350593,
350594,
},
["Noyau élémentaire pur"] = {
350252,
350262,
350263,
},
["Rituel des noyés"] = {
350261,
},
["Protection d’incantateur"] = {
350267,
350269,
},
["Transformation en antrelige"] = {
350268,
},
["Phylactery Exclusion Target"] = {
350272,
},
["Glacial Spike Near Death Cosmetic"] = {
350273,
},
["Invocation d’un molosse d’ombre farouche"] = {
350274,
},
["Molosse d’ombre farouche"] = {
350275,
},
["Carcasse cuirassée"] = {
350276,
},
["Conversion ligenfer"] = {
350279,
},
["Invitation permanente"] = {
350282,
},
["Explosion méditative"] = {
350283,
},
["[DNT] Attendant Hand Orb"] = {
350285,
},
["Chant de dissolution"] = {
350286,
350287,
},
["Bond nécrotique"] = {
350310,
},
["[DNT] Rampart Loc 4"] = {
350340,
},
["Masse informe"] = {
350342,
350343,
357154,
},
["Cancel Vehicle Aura"] = {
350344,
355233,
355235,
},
["Ailes de rage"] = {
350365,
350374,
352756,
352757,
},
["[DNT] Rampart Loc 5"] = {
350376,
},
["Refrain résonnant"] = {
350385,
350462,
352752,
352753,
},
["Procession endeuillée"] = {
350388,
350390,
},
["Décharge à fragmentation"] = {
350389,
350391,
350492,
},
["Protégé des regards"] = {
350395,
},
["Travail des stygies"] = {
350398,
},
["Lingot de stygies"] = {
350399,
},
["Traduction"] = {
350405,
350406,
},
["Lancer CTR"] = {
350410,
353843,
359651,
359732,
361291,
361718,
362530,
363699,
364774,
364959,
},
["Hurlenfer"] = {
350411,
350797,
350798,
351946,
357776,
},
["Vérification d’énergie"] = {
350412,
364918,
},
["[DNT] Eye Ping"] = {
350414,
},
["La chevauchée abyssale : aura de gardien d’hippocampe abyssal"] = {
350416,
},
["Phase de l’enclume"] = {
350418,
},
["Ruinelame"] = {
350422,
350448,
},
["Invocation de rats de l’Antre"] = {
350428,
350431,
},
["Chasse aux œufs de Théotar"] = {
350429,
},
["Egg 1: Quest Complete [DNT]"] = {
350435,
},
["Find Huln Credit [DNT]"] = {
350436,
},
["Connexion interrompue"] = {
350438,
350538,
1287587,
1292858,
},
["Egg 2: Quest Complete [DNT]"] = {
350439,
},
["Liée"] = {
350440,
1295456,
},
["Egg 3: Quest Complete [DNT]"] = {
350442,
},
["Egg 4: Quest Complete [DNT]"] = {
350443,
},
["Amplification offensive"] = {
350444,
350445,
},
["Annulation 350445"] = {
350446,
},
["Réfraction d’énergie : défense"] = {
350450,
350513,
},
["Coqueluche mondaine"] = {
350451,
},
["Cristallin perforant"] = {
350453,
350803,
358526,
},
["Surcharge instable"] = {
350457,
},
["[DNT] Soul Shader"] = {
350460,
},
["Renforcement de transformation"] = {
350463,
352611,
357008,
},
["End Ritual [DNT]"] = {
350471,
},
["Loyauté de Skyja"] = {
350472,
356066,
356067,
356068,
},
["Moratoire"] = {
350473,
350481,
},
["[DNT] Hopper Ping"] = {
350474,
},
["[DNT] Blocker Aura"] = {
350476,
464636,
},
["Déclencheurs à distance"] = {
350477,
},
["Proximité"] = {
350478,
350526,
350533,
},
["Vecteur d’archiviste"] = {
350479,
},
["Canalisation de l’Antre"] = {
350480,
350696,
},
["Lien d’essence"] = {
350482,
350483,
350486,
355380,
355381,
},
["[DNT] Ride Drum Vehicle"] = {
350484,
},
["Obtenir les points"] = {
350487,
},
["Malveillance persistante"] = {
350489,
350490,
},
["[DNT] Relic Detector"] = {
350500,
},
["Speak with Khaliiq Credi [DNT]"] = {
350501,
},
["Assaut nécrotique"] = {
350508,
350509,
350510,
},
["[DNT] Empower Soul"] = {
350512,
},
["Chronodoublement"] = {
350517,
358974,
1240213,
1240214,
},
["Tourment implacable"] = {
350518,
350520,
410511,
410515,
410517,
},
["Seigneur de l’effroi infiltrateur"] = {
350521,
350527,
350531,
351511,
352431,
352432,
352433,
352447,
359943,
364876,
},
["[DNT] Push Horn"] = {
350522,
},
["[DNT] Kill Credit - Enter Altar of Domination"] = {
350528,
},
["Retour au front"] = {
350535,
},
["Fragments du destin"] = {
350541,
350542,
350550,
352744,
356758,
356767,
},
["[DNT] Anim State: Hold"] = {
350543,
},
["Diriger la nécropole"] = {
350547,
},
["Coup de grâce de la banshee"] = {
350552,
},
["Éclat du destin"] = {
350553,
350555,
357159,
},
["Appel d’éternité"] = {
350554,
350568,
350810,
350819,
350832,
351213,
353041,
353430,
356065,
357116,
357732,
357736,
},
["Cosmétique - Sommeil (Zzz seulement) - Petits z [Interrompu en cas de déplacement ou d’attaque]"] = {
350558,
},
["[DNT] Phicks Test Spell"] = {
350565,
},
["[DNT] Conversation Cancel"] = {
350566,
},
["Invocation immatérielle"] = {
350571,
},
["Toilettage nécessaire"] = {
350573,
},
["Voleur d’ossement"] = {
350575,
350576,
350577,
350578,
},
["Bond de la banshee"] = {
350581,
},
["Bouclier de Kléia"] = {
350582,
},
["[DNT] Soul Mirror"] = {
350584,
},
["[DNT] Wooden Explosion"] = {
350585,
},
["Yeux de Zerekriss"] = {
350587,
},
["Détection de duplicité"] = {
350591,
},
["Quête terminée : journalière"] = {
350595,
359319,
},
["Invocation d’aile-écorchée"] = {
350599,
350600,
},
["Speak with Vashj Credit [DNT]"] = {
350601,
},
["Ping Flayedwing"] = {
350602,
},
["Gibet incendiaire"] = {
350603,
},
["Léthargie désespérée"] = {
350604,
350606,
},
["Puissance des Loups-de-Givre"] = {
350607,
},
["Révélation de seigneur de l’effroi !"] = {
350609,
},
["Ping to Start RP [dnt]"] = {
350611,
},
["Annulation d’invocation d’aile-écorchée"] = {
350612,
},
["Invocation d’antrelige"] = {
350615,
},
["Immortellement blessé"] = {
350616,
},
["[DNT] Ceremony Trigger"] = {
350619,
},
["Invocation de souffle-douleur B"] = {
350622,
},
["Invocation de souffle-douleur C"] = {
350623,
},
["Invocation de souffle-douleur D"] = {
350624,
},
["Chase with Danica (DNT)"] = {
350626,
350755,
},
["Theotar - Holidays [DNT]"] = {
350628,
},
["Nova d’agonie"] = {
350629,
351779,
351787,
351794,
},
["Trotte-menu"] = {
350630,
},
["Aura de Nova d’agonie"] = {
350632,
},
["Choice: Parasol [DNT]"] = {
350633,
},
["Thé inspirant de Théotar"] = {
350634,
},
["Choice: Why [DNT]"] = {
350635,
},
["Dredger Juggle Torch [DNT]"] = {
350638,
},
["Torche de jonglage de PNJ (jongleur)"] = {
350639,
},
["Torche de jonglage de PNJ II"] = {
350640,
},
["Reverse Ride Danica (DNT)"] = {
350643,
},
["[DNT] Spawn Visuals"] = {
350645,
368952,
369167,
369253,
1219472,
},
["Marque du tourment"] = {
350647,
350648,
350736,
},
["[DNT] Instrument Rack Visuals"] = {
350651,
},
["Trompettiste"] = {
350655,
},
["Saxophoniste"] = {
350656,
},
["Cor"] = {
350658,
},
["Barre d’énergie de souffle-douleur"] = {
350659,
},
["Gestion du ravitaillement"] = {
350667,
},
["Aura de rancune"] = {
350671,
350672,
354439,
354440,
354441,
354475,
354535,
354632,
},
["Vérification souffle-douleur - 100 points d’énergie"] = {
350673,
},
["Spawn Visual Spell"] = {
350677,
},
["Groupe de chasse de seigneurs de l’effroi"] = {
350683,
},
["Invocation de Kael’thas"] = {
350684,
},
["Âme comestible"] = {
350685,
350686,
350688,
350697,
350699,
},
["Résidu stygien"] = {
350690,
},
["Invocation de la baronne Vashj"] = {
350693,
},
["[DNT] Kill Credit: Ceremony"] = {
350695,
},
["[DNT] Eye Bite Override"] = {
350698,
},
["Chaînes renforcées"] = {
350702,
},
["État de fugue"] = {
350706,
350770,
350948,
351958,
},
["[DNT] Credit: Rare Relic Analyzed"] = {
350707,
},
["Entreprendre les quêtes de l’archiviste (phase 2)"] = {
350709,
},
["Corruption paresseuse"] = {
350713,
351835,
},
["Émissaire"] = {
350714,
},
["Monture visqueuse"] = {
350715,
350716,
350718,
},
["Kevin"] = {
350719,
351050,
},
["Héraut des flammes de Théotar"] = {
350722,
},
["Montée de bile"] = {
350723,
350724,
},
["À dos de gelée"] = {
350725,
350728,
},
["Annulation d’aura"] = {
350727,
},
["[DNT] Ready Spotlight"] = {
350729,
352137,
},
["[DNT] Start Note Sequence"] = {
350730,
358024,
},
["Improvisation au cor"] = {
350731,
359291,
},
["Motif d’élimination"] = {
350735,
},
["Maw Power (Start at 45)  [DNT]"] = {
350739,
},
["Maw Power (Start at 00)  [DNT]"] = {
350740,
},
["Maw Power (Start at 80)  [DNT]"] = {
350741,
},
["Energize (Fills in 45s) [DNT]"] = {
350742,
},
["Energize (Fills in 70s/50s for N and LFR) [DNT]"] = {
350743,
},
["Avancée de Skyja"] = {
350745,
},
["Vol vers le Séjour céleste"] = {
350751,
},
["Ping Passenger"] = {
350753,
},
["Attendant Wounded Visual (DNT)"] = {
350757,
350955,
350956,
351154,
},
["Regard annihilant"] = {
350763,
350764,
351189,
351413,
351421,
},
["Force des damnés"] = {
350765,
},
["[DNT] Kill Credit: Kill Objective"] = {
350767,
350895,
354452,
},
["[DNT] Teleport to Bastion"] = {
350768,
354423,
354454,
357688,
},
["Drain de Val’kyr"] = {
350771,
},
["Send Event: Draka Leaves Loc 1 [DNT]"] = {
350774,
351046,
},
["Jeté dehors !"] = {
350775,
},
["[DNT] Instrument Sheath Visuals"] = {
350776,
},
["[DNT] Vehicle Invis - Hide Driver"] = {
350784,
},
["[DNT] Summon"] = {
350789,
350791,
350792,
350793,
350794,
350795,
368517,
368772,
368780,
368782,
368784,
368786,
368872,
368878,
368879,
368880,
369087,
369115,
369120,
369121,
369171,
375098,
375482,
399781,
399794,
399795,
399796,
399981,
406544,
407080,
408765,
408766,
411063,
417262,
418772,
419191,
419513,
421587,
425826,
425973,
426005,
431529,
434229,
435649,
435716,
436013,
436025,
437179,
437211,
437213,
437217,
441726,
444447,
456794,
456796,
459660,
463041,
1221333,
1225510,
1227138,
1227139,
1231785,
1250160,
1250410,
1267130,
1268712,
1279053,
1279386,
1279391,
1279393,
1281343,
1281367,
1281369,
1281430,
1287203,
1287218,
1297430,
1297434,
1297436,
1298356,
1298358,
1301828,
},
["[DNT] Vocal Area Trigger Visual"] = {
350790,
},
["Tyrannie déchaînée"] = {
350801,
358843,
},
["Énergie d’effondrement"] = {
350804,
},
["Dernière heure"] = {
350805,
350811,
350838,
350841,
350843,
1253805,
},
["Malheur du Geôlier"] = {
350808,
350809,
352559,
355756,
},
["Malheur contagieux"] = {
350816,
351827,
355753,
355754,
},
["Butin bonus : essence de dissimulation"] = {
350818,
},
["Waygate Scene (DNT)"] = {
350821,
},
["Barrière animatique"] = {
350824,
350825,
},
["Écho d’éternité"] = {
350826,
},
["Âme désincarnée"] = {
350829,
354015,
354042,
},
["Start Stitching [DNT]"] = {
350833,
},
["Stitching [DNT]"] = {
350834,
350863,
350864,
350887,
350888,
357838,
},
["Échos de souffrance"] = {
350835,
357733,
},
["Decrement Aura Stack [DNT]"] = {
350836,
},
["[DNT] Death Plane"] = {
350840,
362386,
366746,
385600,
427195,
427196,
429985,
465059,
1234589,
1325797,
1325803,
},
["[DNT] Kill Credit: Champion Chosen"] = {
350845,
},
["Rayon de désolation"] = {
350846,
350847,
355914,
358610,
},
["Invocation de Winslow Chant-du-Cygne"] = {
350848,
350879,
},
["Invocation de Dionée"] = {
350849,
350883,
},
["Invocation du maître des pustules Yetch"] = {
350850,
350881,
},
["Rivière des âmes"] = {
350851,
},
["Invocation de Kearnen la Lame"] = {
350852,
350859,
},
["Invocation d’Aileron-Tranchant"] = {
350853,
350886,
},
["Décharge hyperluminique"] = {
350854,
350856,
350858,
350860,
350875,
350885,
351080,
351493,
356499,
},
["Voile de la banshee"] = {
350857,
},
["9.1 Maw Assault - Maldraxxus - Clean up Champion Quests (MDE)"] = {
350861,
},
["Puissance maudite"] = {
350865,
},
["Éliticide"] = {
350871,
350873,
},
["Téléportation vers Exoramas"] = {
350874,
},
["Téléportation vers la surface"] = {
350876,
},
["[DNT] Sound Loop Intro"] = {
350878,
},
["Cauchemar des serviteurs"] = {
350880,
350882,
},
["Dissolution du Primat"] = {
350890,
},
["[DNT] Conversation Timing Aura"] = {
350891,
},
["Chasse avec Khaliiq"] = {
350896,
350897,
},
["Œil du sculpteur"] = {
350899,
351414,
},
["Drain d’enchantement"] = {
350900,
},
["Explosion de pustule"] = {
350907,
},
["[DNT] Ghost Timing Aura"] = {
350908,
},
["Baume à âme"] = {
350909,
350910,
350911,
356775,
356776,
},
["Vol d’instrument"] = {
350915,
},
["Heurtoir de sécurité"] = {
350916,
359028,
},
["[DNT] Shield Visuals"] = {
350917,
},
["Champion de la mort"] = {
350918,
350930,
},
["Contrôle des foules"] = {
350919,
350921,
},
["Relique des progéniteurs"] = {
350920,
354492,
},
["Effets d’apparition de voleur"] = {
350925,
},
["Siphon à fantasmes"] = {
350928,
},
["Protection fantasmagorique"] = {
350931,
},
["Porte de l’Antre"] = {
350933,
354738,
355107,
470258,
472564,
472940,
},
["Cuirasse d’os éveillé"] = {
350935,
351433,
},
["Équipement mnémonique"] = {
350936,
351687,
351697,
351698,
351699,
351700,
351703,
},
["Ve'nari Summon (DNT)"] = {
350937,
350938,
},
["Assis et picole"] = {
350939,
},
["Ve'nari Stealth Gauntlet (DNT)"] = {
350942,
},
["Picole"] = {
350947,
},
["Korthia Scene (DNT)"] = {
350949,
},
["Ping Ve'nari (DNT)"] = {
350950,
},
["Eye of the Jailer Scene (DNT)"] = {
350953,
},
["Find Clue Credit [DNT]"] = {
350954,
},
["Ve'nari Check for Player Distance (DNT)"] = {
350957,
},
["Sauvée"] = {
350963,
},
["Séquence de pointes 03 : quatre quadrants"] = {
350965,
},
["Séquence de pointes 04 : croisement et inversion"] = {
350966,
},
["Requiem d’effroi"] = {
351043,
351044,
},
["Symphonie de souffrance"] = {
351045,
},
["Frappe par procuration"] = {
351047,
352796,
},
["[DNT] Kill Credit: Incense"] = {
351048,
351784,
},
["[DNT] Kill Credit: Anima"] = {
351049,
},
["Trépas de la gelée"] = {
351053,
},
["Rapprochement"] = {
351060,
351320,
351328,
351330,
395744,
395745,
441481,
},
["Déplacement des reliques"] = {
351061,
},
["Retirer des scénarios"] = {
351065,
},
["Démanteler"] = {
351066,
351067,
351073,
},
["Repoussement périodique"] = {
351069,
},
["Vidange percutante"] = {
351070,
},
["Invocation de déplacement aérien"] = {
351071,
351072,
},
["Mawsworn Troops (DNT)"] = {
351079,
},
["[DNT] Teleporter Visual"] = {
351085,
352548,
429341,
},
["Lien de relique"] = {
351088,
},
["Semelles boueuses"] = {
351089,
351913,
351914,
351915,
351917,
},
["Persécution"] = {
351090,
363952,
366545,
366558,
},
["Sutures résistantes"] = {
351093,
351921,
351922,
},
["Fragmentation énergétique"] = {
351095,
351096,
351098,
351099,
351101,
},
["Annulation d’invocation de Kléia"] = {
351097,
},
["Phase Transition"] = {
351102,
351104,
},
["Shurikens éclairs"] = {
351119,
351120,
351121,
351122,
},
["[DNT] Vehicle Channel"] = {
351128,
},
["Faveur du Dragon"] = {
351135,
352153,
352166,
352168,
352174,
352485,
352699,
354236,
354237,
354320,
},
["Cutscene Test (DNT)"] = {
351137,
},
["Codex de vigueur renouvelée"] = {
351138,
},
["Séquence de pointes 05 : colonnes directionnelles aléatoires"] = {
351144,
},
["Voie des fidèles"] = {
351147,
352874,
352875,
352876,
},
["Nouvelle résolution"] = {
351149,
352916,
352917,
352918,
},
["Appel de brutes"] = {
351150,
},
["[DNT] Impaled by a Spear"] = {
351151,
},
["Ping Kleia"] = {
351152,
352864,
},
["[DNT] Despawn Escort"] = {
351161,
351162,
},
["Invocation de la première créature"] = {
351164,
},
["Lancer la deuxième vague"] = {
351165,
351183,
351184,
},
["[DNT] Summon Kah-Than"] = {
351166,
351167,
351367,
351368,
},
["[DNT] Dismiss Kah-Than"] = {
351168,
351681,
},
["Lance au cœur pur"] = {
351169,
351170,
351188,
351936,
},
["Portal Arrive (DNT)"] = {
351171,
357511,
},
["Bolvar Arrives (DNT)"] = {
351177,
},
["Blessure lacérante"] = {
351180,
},
["Séquence de pointes 06 : rangées directionnelles aléatoires"] = {
351186,
},
["[DNT] Deny Aura"] = {
351192,
},
["Lumière entourant la négociante renforcée"] = {
351196,
},
["Dresser les gibets"] = {
351203,
},
["Révélation de groupe de Chelra"] = {
351204,
},
["Nal’ragas"] = {
351207,
},
["Révélation de groupe de Chelra - nettoyage"] = {
351208,
},
["Enragé !"] = {
351211,
351243,
},
["Souffrance mortuaire"] = {
351215,
351994,
},
["Rappel du tourment"] = {
351216,
351218,
351219,
351220,
351227,
351576,
351577,
351578,
351579,
352304,
352667,
354584,
},
["Kill Credit - True Heart Spear"] = {
351217,
},
["Odyn Informed Conversation [DNT]"] = {
351224,
},
["Âme disloquée"] = {
351229,
351230,
351231,
351232,
352066,
},
["Forme anthropique"] = {
351239,
367996,
368437,
372014,
376785,
376787,
379034,
382916,
1253994,
1253995,
1254008,
},
["Aspirant"] = {
351242,
},
["[DNT] Nikolon and Uther are Near"] = {
351246,
},
["Maintain Guardians [DNT]"] = {
351249,
},
["With Moonberry [dnt]"] = {
351250,
},
["With Cudgelface [dnt]"] = {
351251,
},
["[DNT] Kill Ping Kah-Than"] = {
351254,
},
["[DNT] Artifact Ping Kah-Than"] = {
351255,
351256,
351257,
351258,
},
["[DNT] Kah-Than Delay"] = {
351259,
},
["Forger un cor"] = {
351260,
},
["Forging Minigame Tracking Aura (DNT)"] = {
351261,
1221244,
1253481,
},
["Forging Minigame Failed (DNT)"] = {
351262,
1221248,
1253084,
},
["Add Flux (DNT)"] = {
351263,
},
["Add Bone Dust (DNT)"] = {
351264,
},
["Add Mead (DNT)"] = {
351265,
},
["Trigger Flux Visual (DNT)"] = {
351266,
1221294,
},
["Trigger Bone Dust Visual (DNT)"] = {
351267,
},
["Trigger Mead Visual (DNT)"] = {
351268,
},
["Remove a Stack of Forging Minigame Tracking Aura (DNT)"] = {
351269,
1221297,
1253170,
},
["Trigger Remove Flux (DNT)"] = {
351270,
},
["Trigger Remove Bone Dust (DNT)"] = {
351271,
},
["Trigger Remove Mead (DNT)"] = {
351272,
},
["Credit - Horn Bindings Placed [DNT]"] = {
351273,
},
["Bind Ilskahorn (DNT)"] = {
351274,
},
["Transport de marchandises"] = {
351275,
},
["Darkmoon Dance Competition - Play Scene - Pro"] = {
351277,
},
["Darkmoon Dance Competition - Play Scene - Master"] = {
351278,
},
["Antre"] = {
351279,
352902,
},
["Draka - Spawn Aura"] = {
351280,
},
["Send Event: Dredger Pickup [DNT]"] = {
351282,
},
["PH Leather Glove Cantrip"] = {
351283,
},
["PH Leather Gloves Cantrip"] = {
351284,
},
["Courroux de Rénathal"] = {
351285,
351693,
},
["Ping Prisoners (DNT)"] = {
351286,
},
["Rearm Aura Check"] = {
351289,
},
["Invocation de tourelle"] = {
351290,
},
["Braises de forge"] = {
351293,
351300,
383912,
},
["Évènement en jeu envoyé pour apparition de clone"] = {
351294,
},
["Parasol antrefugé"] = {
351295,
},
["Braises caustiques"] = {
351296,
351298,
},
["[DNT] Ping Nikolon"] = {
351297,
351302,
},
["[DNT] Permanent Feign Death - Protector"] = {
351299,
},
["Scène : apparition de Mal’Ganis"] = {
351303,
},
["Vigueur maudite"] = {
351307,
},
["Première technique"] = {
351308,
351316,
},
["[DNT] Sound Loop Middle"] = {
351309,
},
["[DNT] Sound Loop End"] = {
351310,
},
["Destroying (DNT)"] = {
351311,
},
["[DNT] Kill Credit: Offering"] = {
351312,
},
["[DNT] Kill Credit: Anima Collector"] = {
351313,
},
["[DNT] Set Music to Zero"] = {
351315,
},
["Orbe décrépit"] = {
351317,
351327,
},
["Dragging Attendant (DNT)"] = {
351318,
351321,
},
["[DNT] Cypher: Glyphic (Basic)"] = {
351322,
},
["Permanent Feign Death (Untrackable)"] = {
351325,
},
["Charme vive-pierre"] = {
351329,
},
["Invocation de Navrataal"] = {
351331,
},
["[DNT] Fractal Lore (Small)"] = {
351332,
},
["Chevaucher Navrataal"] = {
351333,
},
["[DNT] Credit: Small Console Activated"] = {
351335,
},
["[DNT] Activate Console: Lore (Small, Random)"] = {
351336,
},
["Aucun dégât de chute"] = {
351342,
397777,
},
["Révélation du scribe du destin"] = {
351344,
},
["Quest Launch - Birds of a Feather [DNT]"] = {
351346,
},
["[DNT] Set Music to One"] = {
351348,
},
["Summon Painphantom"] = {
351349,
351350,
351351,
351774,
351775,
351776,
},
["Transferal (DNT)"] = {
351352,
},
["Invocation d’orbes décrépits"] = {
351353,
},
["Carry Fae Lamp [DNT]"] = {
351356,
352453,
},
["[DNT] Generic - Kyrian Ready Omni 50%"] = {
351361,
},
["Nouvelle partie"] = {
351370,
1252128,
},
["[DNT] Ping Kah-Than Quest Done"] = {
351373,
},
["[DNT] Nothing Happens"] = {
351374,
},
["[DNT] Fractal Lore (Very Small)"] = {
351375,
},
["Marque de Cœur-Algide"] = {
351378,
},
["Marque de Skoldus"] = {
351379,
},
["Marque des chambres aux Fractures"] = {
351382,
},
["Marque des forges des Âmes"] = {
351390,
},
["Ping - Everlasting Flame"] = {
351395,
},
["Marque de Mort’regar"] = {
351396,
},
["Marque des étages supérieurs"] = {
351397,
},
["Bâton brisé"] = {
351398,
},
["[DNT] Chain Pile Visual"] = {
351400,
},
["Proto-verrou mezzonique"] = {
351405,
366042,
366106,
},
["Chef de meute échine-de-tonnerre conféré"] = {
351408,
},
["Actuate Lever on Staff"] = {
351411,
},
["Teleport to Floor"] = {
351418,
},
["Téléportation vers l’étage"] = {
351428,
352495,
},
["Cosmetic - Attack2HL (Target Parry)"] = {
351443,
},
["Téléporteur du flot d’anima"] = {
351448,
},
["Riposte de la première technique"] = {
351450,
},
["Focalisation léthargique"] = {
351452,
},
["Recommencer la partie"] = {
351453,
351478,
351842,
351942,
352349,
},
["Grab [DNT]"] = {
351458,
},
["Maw Dead State (DNT)"] = {
351460,
},
["Jeu de pions"] = {
351461,
},
["[DNT] Dominate"] = {
351463,
365010,
},
["Stunned [DNT]"] = {
351464,
},
["Confusion extrême"] = {
351465,
},
["Chevaucher le centurion"] = {
351467,
351468,
},
["Aura de l’Antre"] = {
351473,
},
["Bénédiction de l’âme véloce"] = {
351486,
},
["Espoir d’éternité"] = {
351489,
353192,
},
["17e anniversaire de WoW"] = {
351490,
},
["Éclairer le chemin"] = {
351491,
352981,
},
["Décharge de centurion"] = {
351494,
351508,
},
["Seigneur de l’effroi - Tavian"] = {
351501,
},
["Bubble Spell and Ping Allies"] = {
351515,
},
["Summon Boss Guardian"] = {
351526,
},
["Charge surnaturelle"] = {
351527,
351531,
351561,
},
["Lancer de rose"] = {
351529,
},
["Heirmir Summon (DNT)"] = {
351530,
351532,
},
["Bénédiction de l’âme résistante"] = {
351534,
},
["Bénédiction de l’âme vengeresse"] = {
351549,
354276,
},
["Coups affaiblissants"] = {
351550,
},
["Tir d’anima longue portée"] = {
351553,
351622,
},
["Appuyer sur le bouton de la poignée"] = {
351558,
},
["Credit - Odyn Informed [DNT]"] = {
351560,
},
["[DNT] Entered Room"] = {
351563,
353838,
},
["Bâton brisé 2"] = {
351566,
},
["Bâton brisé 3"] = {
351568,
},
["Tout essayer"] = {
351569,
},
["Ruse de Baie-de-Lune"] = {
351572,
351688,
351848,
352729,
353364,
},
["Dame de l’effroi - Solivane"] = {
351573,
},
["Dame de l’effroi - Nadras"] = {
351574,
},
["Prévisualisation de Rappel du tourment"] = {
351584,
351585,
351586,
351587,
},
["Réceptacle du tourment"] = {
351588,
},
["Ping Heirmir (DNT)"] = {
351590,
351595,
},
["First Anima Trail (DNT)"] = {
351604,
},
["[DNT] Kill Credit: Anima Channeler"] = {
351606,
},
["[DNT] Kill Credit: Anima Gate Controller"] = {
351608,
},
["Bombardement d’anima"] = {
351609,
},
["[DNT] Loaded"] = {
351611,
},
["[DNT] Play Beam Scene"] = {
351614,
},
["[DNT] Summon Devourer Mauler"] = {
351617,
},
["[DNT] Interact Anima Fissure - Effects"] = {
351619,
},
["Pals"] = {
351621,
449038,
449040,
449045,
449047,
449049,
449050,
449051,
449061,
449062,
449064,
449065,
},
["Forme dracthyr"] = {
351624,
},
["[DNT] Use Item"] = {
351627,
351882,
351883,
351884,
351885,
351886,
351887,
351888,
351889,
},
["Leap to Battle (DNT)"] = {
351628,
},
["Dégâts de glace OU dégâts contre les cibles gelées"] = {
351635,
},
["Ver d’apparat en améthyste sans défaut"] = {
351636,
},
["[DNT] Generic Arbiter Vision Shader"] = {
351638,
},
["Lâcher les marchandises"] = {
351645,
},
["Nova hyperluminique"] = {
351646,
351665,
},
["Primus's Message (DNT)"] = {
351648,
},
["[DNT] Periodic Riding Check"] = {
351656,
},
["Play RTC"] = {
351659,
351660,
352824,
},
["Send Event: Move to Hub 2 [DNT]"] = {
351677,
352892,
},
["Téléportation de la cloche"] = {
351678,
},
["Sacoche instable"] = {
351679,
351682,
367901,
367902,
},
["Invocation du destin"] = {
351680,
351685,
353044,
},
["Stigmates du destin"] = {
351690,
},
["[DNT] Stone Gorging"] = {
351691,
351692,
},
["Téléportation : miroir 1A"] = {
351695,
},
["Marchand"] = {
351704,
352124,
},
["Heal Self Max (DNT)"] = {
351705,
430004,
},
["[DNT] Summon Bell Loc A"] = {
351707,
},
["Téléportation : miroir 1B"] = {
351709,
},
["[DNT] Summon Bell Loc B"] = {
351710,
},
["[DNT] Summon Bell Loc C"] = {
351711,
},
["Téléportation : miroir 2A"] = {
351712,
},
["Téléportation : miroir 2B"] = {
351713,
},
["Téléportation : miroir 3B"] = {
351714,
},
["Téléportation : miroir 4B"] = {
351715,
},
["Téléportation : miroir 3A"] = {
351716,
},
["Leaving Scholar's Den (DNT)"] = {
351718,
},
["Téléportation : miroir 4A"] = {
351720,
},
["Renforcement : Irrésistible"] = {
351721,
351722,
351725,
363245,
363246,
},
["Restauration de relique"] = {
351723,
352332,
356978,
356979,
356980,
356989,
356991,
356992,
356993,
356994,
356996,
356997,
356999,
357000,
357001,
357002,
357005,
357006,
357007,
357009,
357010,
},
["Summon: Anima Wyrm"] = {
351737,
351739,
},
["Gladiateur de la tour"] = {
351738,
},
["Rotation magique de négociante renforcée"] = {
351740,
},
["Cancel Summon: Anima Wyrm"] = {
351741,
},
["[DNT] Message to Player"] = {
351742,
355397,
355878,
},
["[DNT] End Fatescribe Phase"] = {
351745,
},
["[DNT] Reveal Abandon"] = {
351746,
},
["Thé à toute heure"] = {
351747,
353334,
},
["L’appétit de vivre"] = {
351748,
353365,
},
["Focused Light Beam [DNT]"] = {
351749,
351805,
351806,
351807,
351812,
351813,
351814,
351815,
354241,
},
["Cadeaux festifs"] = {
351750,
354024,
359040,
401048,
401049,
},
["Âmes maudites"] = {
351752,
},
["Malédiction du vestige d’âme"] = {
351753,
},
["Balise matricielle"] = {
351754,
},
["Matrix Beacon (DNT)"] = {
351755,
387759,
},
["[DNT] Client A - Zovaal's Cauldron"] = {
351756,
351757,
},
["Lame de fond"] = {
351759,
420162,
},
["Phase 01"] = {
351763,
351764,
351765,
},
["[DNT] Dreadlord Change"] = {
351772,
},
["[DNT] Quest Accept Ping Kah-Than"] = {
351777,
},
["[DNT] Ready For Ruins"] = {
351778,
354437,
},
["[DNT] Dummy Aura"] = {
351780,
395415,
403197,
410782,
431827,
432619,
436281,
450717,
450722,
450723,
450724,
456443,
458323,
459847,
464690,
464891,
464892,
464898,
464900,
464901,
464902,
464913,
1223575,
1223576,
1223577,
1228286,
1233100,
1234715,
1235772,
1235773,
1235774,
1235823,
1240294,
1240467,
1240490,
1240491,
1240492,
1250464,
1250465,
1250466,
1253943,
1300972,
},
["[DNT] Cave Found Ping Kah-Than"] = {
351781,
},
["Portal from Korthia Hub to Ve'nari TEMP(DNT)"] = {
351782,
},
["[DNT] Kill Credit: Journal"] = {
351783,
},
["[DNT] Kill Credit: Search Complete"] = {
351785,
},
["[DNT] Is Search Complete"] = {
351786,
},
["Transfer Failure (DNT)"] = {
351788,
},
["[DNT] Journal Ping Kah-Than"] = {
351789,
},
["[DNT] Incense Ping Kah-Than"] = {
351790,
},
["[DNT] Ruins Complete Ping Kah-Than"] = {
351791,
},
["Protocole de transfert sécurisé"] = {
351792,
},
["Credit - Aural Sequencer 1 Placed [DNT]"] = {
351795,
},
["Credit - Aural Sequencer 2 Placed [DNT]"] = {
351796,
},
["Credit - Aural Sequencer 3 Placed [DNT]"] = {
351797,
},
["Feathers Found [DNT]"] = {
351798,
},
["Ping Helya to React (DNT)"] = {
351800,
},
["Maw Power (Give +40 Energy)  [DNT]"] = {
351801,
},
["Puissance surnaturelle"] = {
351809,
},
["Lancer CTR : mort du boss de l’Antre"] = {
351819,
},
["End RTC: Maw Boss Death [DNT]"] = {
351820,
},
["Aura de bloqueur"] = {
351822,
362592,
362595,
362596,
362597,
368394,
375608,
409869,
418063,
418645,
426614,
432368,
451262,
1216154,
1219454,
1234032,
1271846,
1291420,
},
["Boss Dead [DNT]"] = {
351823,
},
["Amasseur d’anima"] = {
351828,
351829,
351830,
351831,
353225,
353226,
},
["[DNT] Revealed Ping Fatescribe"] = {
351839,
},
["Hidden FX [DNT]"] = {
351846,
353054,
},
["Dynarats à longue queue"] = {
351847,
},
["Cape éthérée"] = {
351849,
457022,
},
["Maladie des dynarats"] = {
351850,
},
["Ethereal Cloak Button [DNT]"] = {
351851,
},
["Explosion de dynarat"] = {
351852,
351859,
},
["Hear Plan Credit [DNT]"] = {
351853,
},
["Disguise Obtained Credit [DNT]"] = {
351854,
},
["Cosmetic - Alpha State 0% (while Dead) (MDE)"] = {
351858,
},
["Portail de sortie du phylactère"] = {
351860,
},
["Fracas de pierre"] = {
351862,
357136,
357137,
357138,
357139,
},
["On ne bouge plus"] = {
351865,
},
["Décoctions chaotiques"] = {
351866,
},
["Vague de hantise"] = {
351869,
351870,
352271,
354070,
359134,
},
["Frappes drainantes"] = {
351871,
382258,
},
["Destruction vengeresse"] = {
351875,
352292,
352293,
},
["Lance de Korayn"] = {
351878,
},
["Force Cast [DNT]"] = {
351879,
},
["Jump to Caster [DNT]"] = {
351880,
},
["Colère persistante"] = {
351881,
352005,
},
["Sonner le cor"] = {
351894,
},
["Ruée temporelle"] = {
351896,
395972,
403540,
405926,
405941,
405943,
406243,
406284,
406367,
406393,
406396,
406492,
406498,
},
["Peau épineuse"] = {
351897,
},
["Nettoyage des Décoctions chaotiques"] = {
351898,
},
["Poulet de la rivière des âmes"] = {
351899,
352919,
353996,
},
["Invocation de Gatamatos"] = {
351900,
351901,
351906,
},
["Invocation d’Andira"] = {
351902,
},
["Récompenses"] = {
351903,
},
["In Scenario (DNT)"] = {
351904,
},
["Enter the Phylactery"] = {
351908,
},
["Inspection d’âme"] = {
351909,
351910,
},
["Âme digne"] = {
351911,
},
["Appear (DNT)"] = {
351925,
},
["Technique secrète de So’leah"] = {
351926,
351927,
351952,
351953,
368509,
368510,
368512,
368513,
},
["Warm Up Primus Scenario - (STM)"] = {
351929,
},
["[DNT] Periodic Wave Spawn Control Aura"] = {
351930,
},
["Porte-souffrance"] = {
351931,
358270,
},
["Mawsworn Invis (DNT)"] = {
351932,
},
["Interact (Summon Tubbins) [DNT]"] = {
351933,
},
["Teleport to Tremaculum Wall [DNT]"] = {
351934,
352298,
352544,
},
["Tubbins à la rescousse !"] = {
351935,
},
["Summon: Gubbins [DNT]"] = {
351940,
},
["[DNT] In Market Tracking Aura"] = {
351943,
},
["Taquin"] = {
351944,
},
["Clue 1 Credit [DNT]"] = {
351947,
},
["Clue 2 Credit [DNT]"] = {
351949,
},
["Clue 3 Credit [DNT]"] = {
351950,
},
["Clue 4 Credit [DNT]"] = {
351951,
},
["Masse exaltante"] = {
351959,
},
["Masse statique"] = {
351961,
358919,
},
["Primus Beam (DNT)"] = {
351963,
},
["Rituel de la cour des Moissonneurs"] = {
351964,
},
["Jailer Beam (DNT)"] = {
351965,
},
["Énergies erratiques"] = {
351966,
351971,
351973,
351974,
353400,
453331,
453332,
453333,
453335,
},
["Invocation de souffle-douleur"] = {
351968,
},
["Réalignement du destin"] = {
351969,
353428,
357739,
},
["Bloodlet Tracker - Girs"] = {
351970,
},
["Sang de la meute"] = {
351977,
},
["Bloodlet Tracker - Frekki"] = {
351980,
},
["Bloodlet Tracker - Hrodvetni"] = {
351981,
},
["Bloodlet Tracker - Vargir"] = {
351982,
},
["Bloodlet Tracker - Vanargun"] = {
351983,
},
["Accréditation frauduleuse"] = {
351986,
351987,
},
["Tir d’ancre"] = {
351995,
352345,
},
["Servir le thé"] = {
351996,
},
["Thé ascendant de Théotar"] = {
351997,
},
["Fissure d’ombre"] = {
351998,
352000,
352002,
355067,
355136,
464507,
464508,
464512,
464513,
},
["Médaillon de la colère"] = {
351999,
356125,
357453,
358534,
},
["[DNT] Client B - Zovaal's Cauldron"] = {
352001,
},
["Invocation de vestiges A"] = {
352006,
352007,
352008,
},
["Invocation de vestiges B"] = {
352009,
352010,
},
["Invocation de vestiges C"] = {
352011,
},
["Invocation de vestiges D"] = {
352012,
},
["Angoissé"] = {
352014,
},
["Seamless Transfer to Scenario (DNT)"] = {
352015,
},
["Tourmenteur d’âmes"] = {
352016,
352037,
352074,
354165,
354166,
},
["Activation du noyau d’énergie A"] = {
352017,
},
["Lien d’énergie"] = {
352020,
352547,
},
["Sauter sur l’extrémité du piédestal"] = {
352024,
},
["Magie pervertie"] = {
352027,
352033,
363239,
},
["Cosmetic - Fireball Always misses"] = {
352050,
},
["Afflux nécrotique"] = {
352051,
362778,
394698,
},
["Balles cloutées"] = {
352052,
358989,
359400,
359495,
},
["Active Energy Core A Player Trigger"] = {
352053,
},
["Protocole de surveillance"] = {
352054,
354245,
355165,
},
["Atterrissage de Xandria"] = {
352056,
},
["Push Cash"] = {
352058,
},
["Cloud Visual (DNT)"] = {
352064,
},
["Ralliement de soldat"] = {
352068,
352078,
1221759,
1221761,
1221789,
},
["Cancel Active Energy Core Trigger Player"] = {
352071,
},
["Rouet des destins"] = {
352075,
352088,
352232,
352235,
352236,
352237,
352243,
352244,
352762,
352765,
352991,
353006,
353007,
353015,
353499,
353549,
353576,
353583,
353600,
356513,
356514,
359356,
},
["Ascenseur vers le haut"] = {
352076,
354967,
356555,
473581,
},
["[DNT] In Combat Ping"] = {
352077,
},
["[DNT] Out of Combat Ping"] = {
352079,
},
["[DNT] Cower Trigger"] = {
352080,
},
["Accréditation acceptable"] = {
352081,
352091,
},
["Pustules tremblantes"] = {
352086,
},
["Exit Arena (DNT)"] = {
352087,
},
["Enter Arena (DNT)"] = {
352089,
},
["Marche des Réprouvés"] = {
352090,
352092,
352094,
352096,
352899,
352900,
352901,
359354,
},
["Mitraillage kyrian"] = {
352093,
352111,
},
["Renforcement de Tourment"] = {
352101,
},
["Traînée visqueuse"] = {
352108,
352427,
},
["Manœuvres ondulantes"] = {
352109,
352561,
352562,
},
["Suinteux de Kevin"] = {
352110,
352500,
358127,
},
["Réanimation collective"] = {
352112,
},
["Délivrés du tourment"] = {
352113,
352114,
},
["Piètre déguisement"] = {
352115,
},
["Persévérance renforcée"] = {
352118,
352577,
352594,
},
["[DNT] Ground Visuals"] = {
352119,
},
["[DNT] Merchant Trade Area Visuals"] = {
352120,
},
["[DNT] Prepurchase Glow"] = {
352121,
},
["[DNT] Player Trade EAB"] = {
352122,
},
["Achat de marchandises"] = {
352123,
},
["Opale terne"] = {
352125,
},
["Tissu élimé"] = {
352127,
},
["Pain rassis"] = {
352128,
1280854,
},
["Épices bon marché"] = {
352129,
},
["Flacon endommagé"] = {
352130,
},
["Marteau de guerre fêlé"] = {
352131,
},
["Journal usé"] = {
352132,
},
["Tambour ordinaire"] = {
352133,
},
["Crâne poussiéreux"] = {
352134,
},
["Ventilation"] = {
352157,
352982,
1218717,
},
["Sortez de là !"] = {
352159,
1219452,
1220604,
},
["Vol en Ombreterre"] = {
352177,
},
["[DNT] Wrapper Phase 2"] = {
352178,
},
["Cosmetic - Sit and Chug (DNT)"] = {
352179,
},
["Noyau forgé dans les flammes"] = {
352181,
},
["Spectromètre brillâme"] = {
352186,
352938,
352939,
352940,
358379,
},
["Modernisation réactive"] = {
352187,
352789,
352790,
352791,
352792,
},
["Accélérateur d’anima jaillissant"] = {
352188,
353248,
353349,
360277,
},
["Dans le phylactère"] = {
352191,
},
["[DNT] Teleport to Spires of Ascension"] = {
352193,
},
["Récupération de fragment d’âme"] = {
352196,
},
["Portal from Skyhold to Oribos (DNT)"] = {
352197,
},
["[DNT] Cancel Dummy Aura"] = {
352200,
},
["Sac plein à craquer"] = {
352201,
359108,
1244017,
},
["Cancel Carrying Venari Bag (DNT)"] = {
352202,
},
["Asked Ve'nari About Bag (DNT)"] = {
352203,
},
["Quest Launch - Overhearing Here [DNT]"] = {
352204,
},
["Révélation de Mal’Ganis"] = {
352207,
},
["Got Newly Forged Horn (DNT)"] = {
352210,
},
["Mélange effroyable"] = {
352214,
352216,
352220,
352238,
352257,
352258,
352269,
355155,
},
["Cris des tourmentés"] = {
352215,
358327,
},
["[DNT] Spirit Transform"] = {
352217,
352218,
352219,
352221,
352222,
358869,
358870,
},
["Piétinement torturé"] = {
352223,
358328,
},
["Quitter le scénario du Primat"] = {
352224,
},
["Posture de gardien"] = {
352226,
},
["Les Nathrezims - Abandon"] = {
352227,
},
["Brouette à thé"] = {
352228,
352294,
},
["Âme condamnée"] = {
352231,
352233,
363250,
363251,
},
["Wyrm d’anima"] = {
352245,
352246,
361261,
362921,
362922,
},
["Soulbind Trait [DNT]"] = {
352247,
},
["Défaite de Mal’Ganis"] = {
352253,
354213,
354221,
},
["Invocation de Marileth"] = {
352254,
352255,
},
["Select Conversation [DNT]"] = {
352256,
369108,
},
["Rituel de souffrance"] = {
352259,
352262,
352264,
352265,
},
["Ping: Kill Credit [DNT]"] = {
352261,
353950,
},
["Soins de première classe"] = {
352270,
352273,
},
["Annulation des invocations"] = {
352272,
363900,
365363,
365364,
365589,
387696,
1215860,
1225124,
1226346,
1269362,
},
["Livraison de première classe"] = {
352274,
},
["La Légion de pierre"] = {
352275,
},
["Move to Front of Primus (DNT)"] = {
352277,
},
["Cœur robuste"] = {
352280,
},
["Bind Val'kyr to Ilskahorn (DNT)"] = {
352281,
},
["Esprit robuste"] = {
352282,
},
["Parasol de bataille de Gubbins"] = {
352285,
},
["Surprised [dnt]"] = {
352286,
},
["Ping Gubbins [DNT]"] = {
352287,
},
["Appel de Choufa"] = {
352289,
},
["Dégustation"] = {
352295,
1231747,
1266884,
},
["Interact (Summon Temel) [DNT]"] = {
352297,
},
["Mission de Témel"] = {
352299,
},
["Poison gormesang"] = {
352302,
},
["[DNT] Inside Boss Death Plane"] = {
352305,
362387,
366747,
},
["Main de Bahmethra"] = {
352309,
},
["Maillons de Bahmeht"] = {
352310,
},
["Gland d’anima"] = {
352315,
},
["Âme marquée"] = {
352316,
450629,
},
["Credit - Ve'nari Consulted About Maw [DNT]"] = {
352324,
},
["Ve'nari Consulted Conversation [DNT]"] = {
352326,
},
["Flammes de la forge des Âmes"] = {
352327,
352331,
355707,
355709,
},
["[DNT] Learn Bananas"] = {
352329,
},
["Soumis !"] = {
352335,
},
["TALK TO sTONEWRIGHT cREDITt [DNT]"] = {
352339,
},
["Trait valeureux"] = {
352347,
},
["Assaut des damnés"] = {
352348,
},
["Jeu de damnation"] = {
352351,
},
["Ping Ve'nari Debug (DNT)"] = {
352352,
},
["[DNT] Incoming Appearance"] = {
352353,
},
["Courroux éternel"] = {
352355,
354848,
},
["Missile: Ground [DNT]"] = {
352359,
},
["Présence des forges des Âmes"] = {
352360,
},
["Présence de Cœur-Algide"] = {
352364,
},
["Peau de pierre régénératrice"] = {
352365,
352802,
},
["Pas lestes"] = {
352366,
354050,
354051,
354052,
},
["Forme de phase"] = {
352367,
},
["Vestiges de tourments oubliés"] = {
352368,
352571,
352573,
352575,
352576,
352578,
352579,
},
["Chemin menant à la clé du bouclier"] = {
352369,
352412,
},
["Chemin de la clé du bouclier"] = {
352370,
},
["Défaut fatal"] = {
352373,
354053,
354054,
},
["Unstable Energy Trigger A"] = {
352376,
},
["Présence des Mort’regar"] = {
352377,
},
["Vestige : Puissance des étages supérieurs"] = {
352382,
352384,
352473,
353651,
353653,
353654,
353655,
353657,
},
["Activation du noyau d’énergie"] = {
352383,
},
["Lien énergisant"] = {
352385,
},
["Énergie rayonnante"] = {
352386,
352394,
},
["Vestige : Échos de Mort’regar"] = {
352387,
352389,
352491,
353668,
353671,
353672,
353673,
353674,
},
["Poigne du tortionnaire"] = {
352388,
352425,
},
["Failles explosives"] = {
352390,
352393,
355331,
},
["Ralliement de guetteurs"] = {
352391,
},
["Vestige : Chaleur de la forge des Âmes"] = {
352392,
352397,
352398,
353676,
353678,
353679,
353680,
353681,
358892,
},
["Grappin modifié"] = {
352396,
352401,
352413,
406255,
441731,
1243006,
},
["Copy"] = {
352399,
},
["Clone Me!"] = {
352402,
},
["Préservation vicieuse"] = {
352405,
352882,
},
["Tactique d’intimidation"] = {
352415,
353210,
353211,
},
["Charge bondissante d’Al’dalil"] = {
352416,
},
["Présence sur le champ de bataille"] = {
352417,
352858,
},
["[DNT] Portal Visual"] = {
352418,
356525,
358479,
358685,
427697,
446560,
451020,
1226766,
1269294,
1318521,
},
["Éploré"] = {
352426,
},
["Kill Credit: Poison Enemy [DNT]"] = {
352428,
},
["Postier-lémentaire miniature dans une enveloppe"] = {
352429,
352436,
352452,
352540,
},
["Blocker: Already Poisoned [DNT]"] = {
352434,
},
["Lancer maldraxxi"] = {
352438,
357780,
},
["Vestige des origines"] = {
352439,
352443,
352444,
352445,
},
["Lancer décontracté"] = {
352440,
},
["Tranche-pattes de l’Hallali"] = {
352441,
},
["Couronne de fleurs de purotin"] = {
352442,
},
["Pellicule visqueuse"] = {
352448,
352451,
},
["Missile: Random [DNT]"] = {
352454,
363011,
363896,
},
["Grieving Visuals (DNT)"] = {
352455,
},
["Fête surprise !"] = {
352456,
},
["Cancel Grieving (DNT)"] = {
352457,
},
["Credit - Tears of the Damned Collected  [DNT]"] = {
352458,
},
["Done: Ping Temel [DNT]"] = {
352459,
},
["Cadeau de bienvenue personnalisé de Baie-de-Lune"] = {
352460,
352642,
},
["Cadeau de bienvenue de Baie-de-Lune"] = {
352461,
352640,
354711,
},
["On Upper Ramparts [DNT]"] = {
352462,
},
["[DNT] Death Plane Suicide"] = {
352464,
352466,
352467,
353943,
363081,
369263,
395208,
409996,
451729,
451753,
1222808,
},
["[DNT] Heart of the Tarragrue"] = {
352468,
},
["[DNT] Cosmetic Kyrian Flying Faked Attack"] = {
352487,
},
["[DNT] Ping Defender"] = {
352488,
},
["[DNT] Cosmetic Stoneborn Flying Faked Attack"] = {
352490,
},
["Altar Activate [DNT]"] = {
352499,
352525,
},
["Ralliement du survivant"] = {
352502,
352857,
352861,
},
["Cœurs liés"] = {
352503,
352871,
352881,
},
["Lead Ritual Wagon [dnt]"] = {
352505,
355221,
},
["Leading wagon [dnt]"] = {
352507,
},
["[DNT] Cosmetic Abomination Faked Attack"] = {
352509,
},
["Winter Queen's Blessing - Summon Creature"] = {
352510,
},
["Courroux de Kevin"] = {
352520,
352528,
352533,
352534,
},
["[DNT] Cosmetic Venthyr Faked Attack"] = {
352529,
},
["Kevin's Wrath Absorb"] = {
352532,
},
["Aide de Kevin"] = {
352536,
},
["[DNT] Ire Visual"] = {
352537,
},
["Second Anima Trail (DNT)"] = {
352539,
},
["Engraisser Fétide"] = {
352541,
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
["Summon: Stinky [DNT]"] = {
352545,
352711,
},
["Ajout d’une apparition"] = {
352557,
},
["La classe intégrale"] = {
352565,
},
["[DNT] Summon Bell Loc D"] = {
352566,
},
["[DNT] Summon Bell Loc E"] = {
352567,
},
["[DNT] Summon Bell Loc D - Delay"] = {
352568,
},
["[DNT] Summon Bell Loc E - Delay"] = {
352569,
},
["Cosmetic Transform: CDI 0 (Accepts Override Points)"] = {
352570,
360001,
389756,
431183,
},
["Droit devant"] = {
352581,
},
["Invocation de Tal-Galan"] = {
352582,
},
["Bâton de Niya"] = {
352583,
},
["Fournitures rituelles"] = {
352585,
352586,
354826,
355195,
},
["Invocation de Kah-Rev"] = {
352587,
},
["Ruine éternelle"] = {
352588,
},
["Barrage de sentinelle"] = {
352592,
352593,
},
["Invocation de Tal-Yor"] = {
352597,
352598,
},
["Invocation de Tal-Rahl"] = {
352599,
352600,
},
["Puissance inexplicable"] = {
352601,
352602,
352603,
352604,
352605,
352606,
},
["Scène de révélation de Vashj"] = {
352608,
},
["Vive la fête"] = {
352609,
352618,
},
["Vision parfaite"] = {
352612,
440661,
},
["Lunettes de vedette"] = {
352613,
352620,
},
["Lunettes de vue"] = {
352614,
352621,
},
["Art de la nonchalance"] = {
352615,
352622,
},
["Pause lecture"] = {
352616,
352623,
},
["Top de la tendance"] = {
352617,
352624,
},
["Ping Gorm: Eat Me! [DNT]"] = {
352625,
},
["Siphon Fury (DNT)"] = {
352626,
},
["Manger les cadavres"] = {
352627,
},
["Mangé"] = {
352628,
406991,
},
["Kill Credit: Eat Corpse [DNT]"] = {
352629,
},
["Gorm Chains [DNT]"] = {
352630,
},
["Projectile tourmenteur A"] = {
352633,
352637,
},
["Projectile tourmenteur B"] = {
352634,
352638,
},
["Projectile tourmenteur C"] = {
352635,
352639,
},
["Projectile tourmenteur D"] = {
352636,
352641,
},
["Ritual Set up Credit [DNT]"] = {
352643,
},
["Ritual ready to Start Credit [DNT]"] = {
352644,
},
["Participation"] = {
352645,
352646,
467002,
1227813,
},
["Participer au rituel"] = {
352647,
},
["Trigger Tyrande Combat"] = {
352648,
},
["Tracœur de forestier"] = {
352649,
352650,
352651,
352652,
352663,
443993,
444001,
444131,
},
["Torment Shackle Cosmetic"] = {
352654,
352656,
352657,
},
["Entraves du tourment"] = {
352658,
},
["Cosmetic Pursuit Beam"] = {
352659,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
