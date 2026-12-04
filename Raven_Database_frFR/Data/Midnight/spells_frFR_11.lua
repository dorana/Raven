local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "frFR" then return end

local spells = {
["Outro Conversation DNT"] = {
243195,
},
["Guitare"] = {
243196,
},
["Get Wyrmtongue's Cache Key DNT"] = {
243198,
},
["Odyn"] = {
243199,
},
["Dragon des tempêtes du gladiateur démoniaque"] = {
243201,
},
["Gardien du Déclin de la Légion"] = {
243202,
},
["Shadow Dome State"] = {
243207,
},
["Pierre de lune en croissant"] = {
243208,
},
["Balayeur chapardé"] = {
243209,
243222,
},
["Canon du courroux"] = {
243211,
243235,
243437,
},
["Invocation d’un Troll de sang"] = {
243213,
},
["Prélever les écailles de K’zlotec"] = {
243216,
},
["World - Send General Trigger 1 To Self - 5s"] = {
243218,
},
["Mépris de Helya"] = {
243223,
},
["Promotion sur le terrain - Le personnage-joueur a tué l’ennemi"] = {
243225,
},
["Promotion sur le terrain"] = {
243226,
439403,
},
["Élixir de tueur de démon très supérieur"] = {
243227,
},
["Gloire d'Odyn"] = {
243228,
},
["Officier"] = {
243230,
},
["Météorite gangrenée"] = {
243232,
},
["Salive gangrimprégnée"] = {
243238,
},
["Kill Credit - Activate Drop Pod"] = {
243239,
},
["Bannière du Déclin de la Légion"] = {
243240,
},
["Saga d'amour torride"] = {
243244,
},
["Éclat dimensionnel étrange"] = {
243246,
},
["Couvre-œil élégant"] = {
243247,
},
["Invocation d'un tonneau de couvre-œil"] = {
243248,
},
["Suivi de couvre-œil élégant"] = {
243249,
},
["Agréablement diverti"] = {
243256,
},
["Modérément stimulé"] = {
243258,
},
["Quelque peu émoustillé"] = {
243259,
},
["Follement excité"] = {
243261,
},
["Renforcement d'Elune"] = {
243262,
},
["Pierre du destin"] = {
243265,
259752,
320929,
},
["Lumière de Velen"] = {
243267,
1227286,
},
["Téléportation : île de Brume-Azur"] = {
243270,
247215,
247217,
},
["Aegwynn Intro RP"] = {
243273,
},
["Khadgar Spawn Cosmetic"] = {
243274,
},
["Antidote à la contagion"] = {
243277,
},
["Knock off all players from Legion Ship"] = {
243278,
243279,
},
["Cosmetic Fel Beam"] = {
243287,
},
["Cosmetic Holy Beam"] = {
243288,
},
["Fureur des âges"] = {
243290,
347490,
},
["Beam Conflict State"] = {
243291,
},
["Tranchoir gangrené"] = {
243292,
243293,
243294,
243295,
243296,
243297,
},
["Fouet de domination"] = {
243298,
},
["Summon Intro Dread Raven"] = {
243303,
},
["13e anniversaire de WoW"] = {
243305,
},
["Biologie des Arcanes"] = {
243307,
},
["Virtos"] = {
243308,
},
["Promotion sur le terrain - Promouvoir généraux"] = {
243309,
},
["Téléportation vers le cap de l'Exode"] = {
243310,
254664,
},
["Général de front de guerre"] = {
243311,
},
["Stage 4 Conversation"] = {
243312,
265211,
},
["Esprits des défunts érédars"] = {
243314,
},
["Stage 2 Room 1 Conversation"] = {
243316,
},
["Costume de trogg"] = {
243317,
},
["Bony Xuk Backup DNT"] = {
243318,
},
["Costume de huran"] = {
243319,
},
["Costume de yéti mécanique paisible"] = {
243321,
},
["Affûtage d’arme"] = {
243322,
322749,
322762,
333484,
369521,
},
["Ours de bataille brun"] = {
243323,
},
["Lancer le jeton"] = {
243325,
},
["Ralliement de guerre"] = {
243327,
},
["Esprits de l’ombre"] = {
243329,
243330,
243331,
},
["Post Trash Explosion Effect"] = {
243332,
},
["All Phases [DNT]"] = {
243335,
},
["Portail vers le quartier général avancé"] = {
243337,
243340,
},
["Portail : quartier général avancé"] = {
243338,
},
["Téléportation vers la Chute du triumvirat"] = {
243339,
},
["Déclin de la Légion"] = {
243341,
},
["Cloche de quart"] = {
243342,
},
["Balise d'attaque"] = {
243345,
243350,
243351,
243352,
243353,
},
["Terreur coalescente"] = {
243346,
},
["Surmonter la terreur"] = {
243349,
},
["Summon Demon"] = {
243354,
243412,
243413,
243414,
243415,
243417,
243418,
243420,
243421,
243422,
243423,
243424,
},
["Avec le sourire"] = {
243355,
},
["Arsenal : armes de la Lame d'ébène"] = {
243366,
},
["Arsenal : armes de la Main d'argent"] = {
243367,
},
["Ping Player Aura - 10 seconds DNT"] = {
243368,
},
["Drain Life"] = {
243369,
},
["Larry Test, Lightbloom"] = {
243372,
},
["Célérité du Vide"] = {
243392,
276779,
276780,
},
["Test Spell 1"] = {
243394,
},
["Piège ombreux"] = {
243395,
243396,
},
["Summon Nethershard Mass"] = {
243403,
},
["Invocation d'un reflet ténébreux : désespéré"] = {
243404,
},
["Flagellant nourrissant"] = {
243406,
},
["Invocation d'un reflet ténébreux : malveillant"] = {
243407,
},
["Invocation d'un reflet ténébreux : gémissant"] = {
243408,
},
["Invocation de jeune navrecorne"] = {
243426,
274348,
},
["Flammes désactivées"] = {
243429,
},
["Portée de Taeshalach"] = {
243431,
244675,
245990,
252584,
},
["Jeune navrecorne"] = {
243432,
243434,
273817,
},
["The Beam (DNT)"] = {
243436,
},
["Eaux claires"] = {
243440,
},
["Murmure - Déclencheur"] = {
243441,
243442,
},
["Explosion de sécurité de pierre du redresseur de torts"] = {
243443,
},
["Gardien navrecorne"] = {
243445,
243446,
243447,
},
["Phase Update Aura"] = {
243449,
},
["Phase Update + Fire Event"] = {
243450,
},
["Infection putride"] = {
243451,
243452,
},
["Ping de jeune navrecorne"] = {
243453,
},
["Bug 485783 - Positioner difference depending on caster 7.2"] = {
243457,
},
["Whispers of a Frightened World Phasing"] = {
243462,
},
["Trait putride"] = {
243463,
243464,
243465,
378835,
392738,
392744,
395946,
},
["Entraînement de navrecorne - Invocation de véhicule"] = {
243475,
281189,
},
["Infusion chaotique"] = {
243476,
243483,
330408,
},
["Ours-garou"] = {
243479,
243595,
},
["Cosmetic Shadow Sky"] = {
243480,
},
["Sholazar Guardian Conversation"] = {
243481,
243482,
},
["Nuit"] = {
243502,
414789,
417680,
},
["Shrieking Hellbat Non-Target Aura"] = {
243504,
},
["Présence du Vide"] = {
243508,
431239,
434208,
},
["Vide inexorable"] = {
243511,
},
["Cherchétoile lumineux"] = {
243512,
},
["Quest Abandon DNT"] = {
243515,
},
["[DNT] General Trigger 53"] = {
243519,
},
["En route !"] = {
243520,
},
["Ombre tourbillonnante"] = {
243529,
},
["Source de Lumière"] = {
243532,
},
["Contemplation du Vide"] = {
243535,
},
["Éruption rémanente"] = {
243536,
},
["Apprendre char de guerre qiraji noir"] = {
243538,
},
["Orbe éruptif"] = {
243542,
},
["Téléportation vers l'incursion ombre-garde"] = {
243543,
},
["Vue de l’esprit"] = {
243544,
},
["Invocation de diablotin furieux"] = {
243547,
},
["Faction"] = {
243548,
249707,
249751,
253673,
260913,
},
["Épreuve du style"] = {
243549,
470923,
},
["Grunt de la Horde"] = {
243551,
281584,
},
["Jet de lance - Ciblage"] = {
243552,
},
["Projectiles sacrés"] = {
243555,
},
["Objective 3 Complete"] = {
243558,
},
["Q:47241 - 47244 Abandon"] = {
243562,
245123,
},
["Permanent Feign Death"] = {
243564,
},
["Idle Actions DNT"] = {
243565,
},
["Cosmetic - Skull Hat DNT"] = {
243567,
},
["Porte un panier de plantes"] = {
243569,
243572,
},
["Étoile de mer collante"] = {
243576,
264742,
},
["Seamless Transfer to Broken Shore Scenario"] = {
243582,
},
["Create Speed Trigger"] = {
243583,
},
["Thal'kiel Dungeons - Try Talking"] = {
243585,
243586,
},
["Dungeon Finale Convo"] = {
243591,
},
["Skirmish Test Buff"] = {
243594,
},
["Cancel Aura DNT"] = {
243609,
},
["Tomb Scene [DNT]"] = {
243614,
},
["Bienvenue à Zuldazar"] = {
243620,
273059,
},
["Espoir persistant"] = {
243621,
},
["Malveillance rémanente"] = {
243622,
},
["Malveillance terrassante"] = {
243623,
},
["Complainte rémanente"] = {
243624,
},
["Poigne gémissante"] = {
243625,
243626,
},
["Caillou"] = {
243631,
},
["Rune mogu"] = {
243632,
248005,
248006,
248007,
248008,
248009,
248010,
248126,
},
["Visuel rune mogu"] = {
243633,
250621,
},
["Teleporter Arrival"] = {
243634,
243787,
},
["Tribune de l’esprit"] = {
243635,
},
["Cimetière inspecté"] = {
243638,
},
["Sisters Intro Conversation"] = {
243640,
},
["Conversation Outro"] = {
243646,
243990,
246499,
249941,
250197,
},
["Manger la nourriture"] = {
243647,
254929,
255124,
263557,
441949,
},
["Ur'zul entravé"] = {
243651,
},
["Vil indomptable"] = {
243652,
},
["Mise à mort de l’âme"] = {
243653,
},
["Peur latente"] = {
243654,
243670,
},
["Marquage à la hulotte"] = {
243655,
},
["Hit Stalactite"] = {
243674,
243692,
},
["VPP Glide Mount Test"] = {
243676,
},
["Anges"] = {
243677,
},
["Tenir la torche"] = {
243679,
247256,
261692,
261772,
282578,
314644,
318431,
338723,
406084,
424548,
424678,
430245,
},
["Échelle : -25% - -35%"] = {
243685,
},
["Visuel de sac à dos"] = {
243686,
},
["Visuel de carquois"] = {
243691,
},
["Invocation de Reade"] = {
243695,
},
["Invocation d’escorte"] = {
243696,
1289982,
},
["Compréhension des séléniens"] = {
243697,
},
["Entraînement du navrecorne au combat"] = {
243698,
},
["Invocation de Masse"] = {
243701,
245271,
},
["Launch Personal Phase Event"] = {
243703,
},
["Invocation d’Abby Lewis"] = {
243704,
},
["Abby est proche"] = {
243706,
},
["Sombre étreinte"] = {
243716,
243717,
252360,
343504,
343509,
343521,
345832,
455656,
},
["Arsenal : les glaives de guerre d'Azzinoth"] = {
243721,
},
["Voile-Blanc"] = {
243724,
},
["Renvoi de masse"] = {
243739,
},
["Activer l'aura de Trompe-la-mort"] = {
243748,
},
["Red Statue Aura"] = {
243752,
},
["Blue Statue Aura"] = {
243753,
},
["Yellow Statue Aura"] = {
243754,
},
["Choix de zone - Zandalar"] = {
243756,
},
["Interact - Apply/Remove Red"] = {
243758,
243760,
252865,
252866,
},
["Bleu"] = {
243761,
261138,
},
["Interact - Apply/Remove Blue"] = {
243763,
243764,
252860,
},
["Interact - Apply/Remove Yellow"] = {
243768,
252873,
},
["Interact- Apply/Remove Yellow"] = {
243769,
252872,
},
["Orange Aura Bun"] = {
243772,
},
["Green Aura Bun"] = {
243773,
},
["Purple Aura Bun"] = {
243774,
},
["Objective 3 - Ambush"] = {
243776,
},
["Dissipation finale de renvoi désespéré"] = {
243778,
},
["Credit - Agatha"] = {
243786,
},
["Âme maudite"] = {
243794,
243803,
243827,
243838,
243839,
243847,
243884,
247118,
287017,
353453,
},
["Cherche-veine sauteur"] = {
243795,
},
["Gangrebombe volcanique"] = {
243796,
},
["Trait de gangrefusion volcanique"] = {
243797,
},
["Repère cartographique"] = {
243801,
},
["Repère cartographique (100 mètres)"] = {
243802,
},
["Temp Fire Visuals"] = {
243804,
},
["Destruction de l’idole"] = {
243807,
},
["Escorte du convoi"] = {
243817,
},
["Invocation de mascotte de combat favorite aléatoire"] = {
243819,
},
["Outro Scene (DNT)"] = {
243824,
},
["Défense du capitaine Longmartel"] = {
243826,
},
["Sprint paniqué"] = {
243830,
},
["Croissance rapide"] = {
243831,
243832,
246881,
282500,
319367,
338853,
347528,
353787,
353832,
353833,
353834,
},
["Nourrissage…"] = {
243833,
244020,
274235,
},
["Laser Field - L to R"] = {
243834,
},
["Les morts de Chromie"] = {
243836,
245930,
245947,
},
["Laser Field - Visual"] = {
243837,
246789,
},
["Invocation de navrecorne juvénile"] = {
243840,
},
["Navrecorne juvénile"] = {
243841,
},
["Laser Field"] = {
243842,
},
["Âme chatoyante"] = {
243844,
243845,
},
["Entraînement de navrecorne - Téléportation lors de l’abandon du véhicule"] = {
243848,
245697,
},
["Spawn Bunny"] = {
243850,
},
["Laser Field - Targeted"] = {
243851,
},
["Âme maudite - Ping"] = {
243852,
},
["Linceul mortuaire"] = {
243853,
331971,
},
["1re embuscade"] = {
243854,
},
["Déclencheur de début d’escorte"] = {
243856,
},
["Safe Rune State 02"] = {
243857,
},
["Hazard Rune State 02"] = {
243863,
},
["Recommencer"] = {
243865,
},
["Hazard Rune State 01"] = {
243866,
},
["Safe Rune State 01"] = {
243868,
},
["Hazard Rune State 03"] = {
243871,
},
["Safe Rune State 03"] = {
243872,
},
["Convo - 1st Ambush"] = {
243873,
},
["Panique !"] = {
243881,
269278,
411635,
424650,
442436,
},
["2e embuscade"] = {
243882,
},
["Vol de wyverne"] = {
243885,
},
["Invocation de Yorrick"] = {
243887,
},
["Poney gonflable bleu"] = {
243888,
347874,
347887,
347891,
},
["Invocation d'un traqueur des ombres"] = {
243890,
248305,
254588,
254589,
254590,
},
["Conversation : escorte de Kaja"] = {
243892,
},
["Vers l’autre côté"] = {
243894,
243895,
244951,
},
["Larve de tique de l’effroi"] = {
243902,
},
["Téléportation vers Andorhal"] = {
243905,
},
["Téléportation vers Stratholme"] = {
243907,
302185,
321674,
},
["Téléportation vers le Puits d'éternité"] = {
243911,
246179,
},
["Poney gonflable orange"] = {
243913,
},
["Poney gonflable vert"] = {
243914,
},
["REUSE ME"] = {
243916,
259865,
293073,
298610,
307198,
356884,
},
["Téléportation vers le Repos du ver"] = {
243918,
247195,
247992,
},
["Pterreurdactyle"] = {
243919,
246244,
262818,
264306,
264307,
264731,
270258,
305241,
305242,
305243,
1266370,
},
["Malédiction de l’âme liée"] = {
243924,
},
["Gain de vitesse de poney gonflable"] = {
243933,
},
["Éclaboussure écumeuse"] = {
243940,
244011,
},
["Corruption insidieuse"] = {
243941,
},
["Lucidité subtilisée"] = {
243942,
},
["Navrecorne"] = {
243944,
},
["Tome de la raison déclinante"] = {
243952,
250998,
},
["Un puissant pirate"] = {
243955,
},
["Aura de contrôle"] = {
243957,
243975,
},
["Endormi"] = {
243958,
246043,
},
["Distance Check"] = {
243959,
},
["Seul dans les ténèbres"] = {
243963,
244326,
},
["Tourment de flammes"] = {
243967,
243968,
},
["Temp Torment Flame Visual"] = {
243969,
},
["Temp Torment Frost Visual"] = {
243970,
},
["Temp Torment Fel Visual"] = {
243971,
},
["Temp Torment Shadow Visual"] = {
243972,
},
["Tourment des ombres"] = {
243973,
243974,
},
["Tourment de givre"] = {
243976,
243977,
},
["Tourment de corruption"] = {
243979,
243980,
},
["Effondrement du monde"] = {
243983,
243984,
},
["Kill Credit: Moonkin Dance Instructor"] = {
243985,
},
["Kill Credit: Moonkin Moonfire Instructor"] = {
243986,
},
["Kill Credit: Moonkin Naptime Instructor"] = {
243987,
},
["Médaillon Brasefurie"] = {
243988,
243991,
243992,
},
["Décapité"] = {
243993,
},
["Démolisseur empyréen"] = {
243994,
243996,
},
["Calmed State"] = {
243995,
},
["Calming Wave Override"] = {
243997,
},
["Test - BJI"] = {
243998,
},
["Barrage de gangrorage"] = {
244000,
244001,
244004,
},
["Éruption sombre"] = {
244006,
248642,
296751,
296753,
296754,
304316,
304321,
361553,
456712,
456713,
456715,
},
["Marquage…"] = {
244009,
},
["Invocation de Notley"] = {
244010,
283398,
},
["Boulet enflammé"] = {
244012,
255247,
255258,
255294,
255783,
255784,
255788,
},
["Bâtons lumineux verts"] = {
244014,
246229,
},
["Bâtons lumineux violets"] = {
244015,
246218,
246228,
},
["Porte : Xoroth"] = {
244017,
244073,
244075,
244111,
244112,
248538,
257939,
},
["Pierre-guide du Prophète"] = {
244018,
},
["Ténèbres éclatantes"] = {
244021,
314777,
314792,
314796,
},
["Invocation d'un familier de seigneur du Vide"] = {
244022,
253698,
},
["Bombardement du vaisseau de commandement"] = {
244030,
244031,
},
["Entaille de flammes"] = {
244033,
244208,
245463,
254654,
256216,
403203,
},
["Ombrecroc émeraude"] = {
244034,
244035,
},
["Instructeur de sieste"] = {
244036,
},
["[DNT] General Trigger 16"] = {
244039,
},
["Proie marquée"] = {
244042,
244068,
244522,
257156,
322563,
1218405,
1263168,
},
["Invocation de chariot de mine A"] = {
244045,
},
["Invocation de chariot de mine B"] = {
244046,
},
["Invocation de chariot de mine C"] = {
244047,
},
["Mine Cart FX"] = {
244048,
},
["Faveur du Destructeur"] = {
244049,
244050,
},
["Fabrication d'équipement"] = {
244052,
},
["Touché par l'âme"] = {
244053,
251444,
},
["Touché par la flamme"] = {
244054,
453699,
},
["Corruption siphonnée"] = {
244056,
244578,
},
["Corruption enflammée"] = {
244057,
244471,
},
["Regard de désolation"] = {
244064,
244441,
244442,
244768,
},
["Folie du traître"] = {
244066,
244067,
},
["Poids des ténèbres"] = {
244069,
244071,
244679,
254429,
254444,
340691,
340692,
},
["Chasseur des ombres"] = {
244070,
252105,
},
["Toucher magmatique"] = {
244072,
244084,
244086,
244092,
244095,
244099,
244100,
249119,
249227,
249241,
},
["Royaume matériel"] = {
244074,
},
["Instructeur d'éclat lunaire"] = {
244076,
},
["Professeur de danse"] = {
244079,
},
["Créature - Invocation de jeune navrecorne"] = {
244080,
},
["Aura chatoyante"] = {
244081,
},
["Physical Realm (Cosmetic)"] = {
244087,
},
["Tremblement d'écran"] = {
244088,
},
["Eredar Brute After Death"] = {
244090,
},
["Étreinte nécrotique"] = {
244093,
244094,
244097,
},
["Mine Cart FX End"] = {
244096,
},
["Plaque épaisse"] = {
244101,
},
["Fronts de guerre - Tarides - Responsable de jour"] = {
244102,
},
["Invocation de Rifu"] = {
244104,
},
["Sphère dévorante"] = {
244107,
244115,
244131,
244159,
254403,
},
["Entraînement de navrecorne - Réinitialisation de parcours"] = {
244117,
},
["Souvenir de Tyrande"] = {
244120,
244134,
},
["État du ver"] = {
244121,
},
["Kill Credit - Beacon Placed"] = {
244123,
},
["Conversation - Notley Grabbed"] = {
244127,
},
["Porte : Rancora"] = {
244129,
244136,
244137,
244138,
244139,
248539,
257941,
},
["Détonation dévorante"] = {
244130,
251366,
258013,
},
["Bwu’ja inspirée"] = {
244140,
},
["Monter dans la cellule"] = {
244141,
},
["Ciel menaçant"] = {
244143,
},
["Porte : Nathreza"] = {
244144,
244145,
244146,
244148,
244149,
248537,
257942,
},
["Bébés séléniens"] = {
244151,
244155,
244157,
244158,
},
["Apprendre le sort"] = {
244156,
244207,
246039,
435312,
},
["Éclat magmatique"] = {
244160,
244162,
244163,
244169,
},
["7.2.5 Raid World Boss - Bonus Roll Prompt"] = {
244164,
244165,
244166,
244182,
244183,
244184,
},
["Abandon - Q47242"] = {
244167,
244462,
244463,
},
["7.2.5 Raid World Boss Bonus Roll"] = {
244168,
244170,
244171,
244185,
244186,
244187,
},
["Assaut psychique"] = {
244172,
314077,
},
["Targeting Prox Dummy"] = {
244173,
244181,
},
["Largage aérien"] = {
244174,
291874,
291880,
291916,
291918,
291922,
291930,
361595,
361596,
371090,
381677,
384380,
},
["Nourrir le bébé sélénien"] = {
244188,
},
["Passer outre la faction (équipe violette)"] = {
244192,
},
["Passer outre la faction (équipe dorée)"] = {
244196,
},
["Rune de vitesse de déplacement"] = {
244198,
468984,
1285615,
},
["Soupe de Murloc"] = {
244199,
},
["Nécropole - Invocation de Bwu’ja"] = {
244201,
},
["Bouton de lys apaisant"] = {
244203,
251122,
},
["Ensemble : armure du gladiateur opiniâtre d'élite en plaques d'effroi"] = {
244210,
244211,
},
["Ensemble : armure du combattant opiniâtre en plaques d'effroi"] = {
244212,
244213,
},
["Ensemble : armure du gladiateur opiniâtre en plaques d'effroi"] = {
244214,
244215,
},
["Ensemble : armure du gladiateur opiniâtre d'élite en gangrepeau"] = {
244216,
244217,
},
["Ensemble : armure du combattant opiniâtre en gangrepeau"] = {
244218,
244219,
},
["Ensemble : armure du gladiateur opiniâtre en gangrepeau"] = {
244220,
244221,
},
["Ensemble : armure du gladiateur opiniâtre d'élite en peau de dragon"] = {
244222,
244223,
},
["Ensemble : armure du combattant opiniâtre en peau de dragon"] = {
244224,
244225,
},
["Ensemble : armure du gladiateur opiniâtre en peau de dragon"] = {
244226,
244227,
},
["Ensemble : cotte d'anneaux du gladiateur opiniâtre d'élite"] = {
244228,
244229,
},
["Ensemble : cotte d'anneaux du combattant opiniâtre"] = {
244230,
244231,
},
["Ensemble : cotte d'anneaux du gladiateur opiniâtre"] = {
244232,
244233,
},
["Ensemble : armure du gladiateur opiniâtre d'élite en soie"] = {
244234,
244235,
},
["Ensemble : armure du combattant opiniâtre en soie"] = {
244236,
244237,
},
["Ensemble : armure du gladiateur opiniâtre en soie"] = {
244238,
244239,
},
["Ensemble : armure du gladiateur opiniâtre d'élite en peau-de-fer"] = {
244240,
244241,
},
["Ensemble : armure du combattant opiniâtre en peau-de-fer"] = {
244242,
244243,
},
["Ensemble : armure du gladiateur opiniâtre en peau-de-fer"] = {
244244,
244245,
},
["Ensemble : armure du gladiateur opiniâtre d'élite en écailles"] = {
244246,
244247,
},
["Ensemble : armure du combattant opiniâtre en écailles"] = {
244248,
244249,
},
["Ensemble : armure du gladiateur opiniâtre en écailles"] = {
244250,
244251,
},
["Ensemble : armure du gladiateur opiniâtre d'élite en satin"] = {
244252,
244253,
},
["Ensemble : armure du combattant opiniâtre en satin"] = {
244254,
244255,
},
["Ensemble : armure du gladiateur opiniâtre en satin"] = {
244256,
244257,
},
["Ensemble : armure du combattant opiniâtre en cuir"] = {
244258,
244259,
},
["Ensemble : armure du gladiateur opiniâtre d'élite en cuir"] = {
244260,
244261,
},
["Ensemble : armure du gladiateur opiniâtre en cuir"] = {
244262,
244263,
},
["Ensemble : armure du gladiateur opiniâtre d'élite en mailles annelées"] = {
244264,
244265,
},
["Ensemble : armure du combattant opiniâtre en mailles annelées"] = {
244266,
244267,
},
["Ensemble : armure du gladiateur opiniâtre en mailles annelées"] = {
244268,
244269,
},
["Ensemble : armure du gladiateur opiniâtre d'élite en tisse-gangrène"] = {
244270,
244271,
},
["Ensemble : armure du combattant opiniâtre en tisse-gangrène"] = {
244272,
244273,
},
["Ensemble : armure du gladiateur opiniâtre en tisse-gangrène"] = {
244274,
244275,
},
["Ensemble : armure de plaques du combattant opiniâtre"] = {
244276,
244279,
},
["Ensemble : armure de plaques du gladiateur opiniâtre d'élite"] = {
244277,
244278,
},
["Ensemble : armure de plaques du gladiateur opiniâtre"] = {
244280,
244281,
},
["Nettoyage de scène"] = {
244285,
},
["Brise-adversaire"] = {
244291,
245458,
254655,
256224,
258686,
},
["Velen Escort 2"] = {
244295,
},
["Attribution de ressources de domaine (4 000)"] = {
244301,
},
["Convo - 2nd Ambush"] = {
244306,
},
["Charge broyeuse"] = {
244307,
245718,
245719,
},
["Portrait d'unité"] = {
244310,
252157,
},
["Téléportation vers les Mortemines"] = {
244311,
},
["Frappe de forge"] = {
244312,
254919,
257978,
},
["Mines incendiaires"] = {
244313,
253310,
253320,
253321,
253322,
256025,
},
["Portail surpuissant : Xoroth"] = {
244316,
244318,
244487,
},
["Portail : Xoroth"] = {
244319,
244320,
244393,
244488,
},
["Piège à esprits"] = {
244322,
244323,
},
["Yeux du chasseur des ombres"] = {
244324,
},
["Invocation de Rokhan"] = {
244325,
262138,
262139,
262140,
285776,
285777,
},
["Réverbération de flammes"] = {
244328,
},
["Apparition d’ombre"] = {
244331,
284743,
284745,
},
["Camp contesté"] = {
244333,
244702,
244703,
},
["3e embuscade"] = {
244334,
},
["Lueur de foudre"] = {
244339,
},
["Lancer un jouet"] = {
244343,
296983,
},
["Canon de poche"] = {
244345,
},
["Fin de déclencheur"] = {
244347,
},
["Jouet pour familier - Baballe - Au pied"] = {
244349,
},
["Intrusion"] = {
244350,
248518,
248519,
262334,
1245416,
1245761,
},
["Nécropole - Maintien de Bwu’ja"] = {
244351,
},
["Barrière détruite"] = {
244380,
},
["Bénédiction de Karabor"] = {
244381,
244386,
},
["Despawn All"] = {
244382,
262561,
272567,
276080,
283351,
},
["Égide de flammes"] = {
244383,
246707,
},
["Ronces piquantes"] = {
244384,
},
["Création de zone - Déclencheur"] = {
244385,
},
["Balafre psychique"] = {
244388,
253306,
253417,
},
["Injecteur de corruption"] = {
244390,
244414,
},
["Barrière qui casse"] = {
244394,
245192,
},
["Barrage incendiaire"] = {
244395,
244398,
244400,
246360,
246368,
246369,
246373,
396865,
396866,
396868,
397100,
454867,
454868,
},
["Décimation"] = {
244399,
244410,
244448,
244449,
244579,
245338,
245768,
245770,
245771,
245772,
245790,
246686,
246687,
246689,
246690,
246691,
252793,
252795,
252796,
252797,
252798,
254946,
254948,
315769,
387176,
387180,
454873,
456985,
457555,
1270704,
},
["Portail : Nathreza"] = {
244401,
246155,
246159,
254514,
254515,
},
["Portail : Rancora"] = {
244404,
244725,
244730,
244734,
246083,
246084,
254510,
254511,
},
["_JKL - Copy in place example"] = {
244409,
},
["Parcours d’entraînement - Phase finale"] = {
244413,
},
["Entraînement de navrecorne - Parcours terminé"] = {
244417,
},
["Impulsion chaotique"] = {
244418,
244419,
244420,
257972,
257973,
257974,
257976,
257977,
},
["Corruption ombreuse"] = {
244433,
247576,
274665,
},
["Tricorne"] = {
244440,
},
["Arc de flammes"] = {
244443,
244714,
},
["Entraînement de navrecorne - Mise à jour des auras"] = {
244446,
},
["Plateforme : Nexus"] = {
244450,
},
["Plateforme : Xoroth"] = {
244454,
244455,
251144,
},
["Credit - Captain Read"] = {
244456,
},
["Interacting with Wardkeeper Malo"] = {
244461,
},
["Mascotte faucheur 50"] = {
244466,
},
["Détermination animique"] = {
244475,
244619,
244633,
244634,
244637,
},
["Null Touch (DEPRECATED)"] = {
244478,
},
["Null Palm (DEPRECATED)"] = {
244479,
244483,
244503,
},
["Credit - Quartermaster Notley"] = {
244482,
},
["Credit - Ensign Yorrick"] = {
244484,
},
["Credit - Lieutenant Mace"] = {
244485,
},
["Entraînement de navrecorne - Terminé"] = {
244491,
},
["Antidote caressé par la lune"] = {
244493,
244495,
244496,
247409,
},
["Transfert d'essence"] = {
244494,
252776,
252777,
},
["Grid Test"] = {
244498,
},
["Kill Credit - Training Course Complete"] = {
244499,
},
["Lien de Manapouf : marche de l'Ouest"] = {
244502,
},
["Lien de Manapouf : cavernes des Lamentations"] = {
244506,
},
["Sororité des Sargereï"] = {
244509,
},
["Vague apaisante"] = {
244510,
},
["Plateforme : Rancora"] = {
244512,
244515,
251145,
},
["Plateforme : Nathreza"] = {
244513,
245055,
245060,
251146,
},
["Contaminé par le Vide"] = {
244519,
251649,
296692,
300204,
304166,
307279,
},
["Convo - Walk Through Gate"] = {
244520,
},
["Prévention vis"] = {
244521,
},
["Vis Prevention - Cancel"] = {
244523,
},
["Tambour de cérémonie"] = {
244524,
244527,
244528,
},
["Salutations de Rastakhan"] = {
244534,
258384,
},
["Conversation à l’approche du trône de Rastakhan"] = {
244535,
},
["Invocation de fruit épineux"] = {
244545,
},
["Mortal Strike Test"] = {
244546,
},
["Chromie"] = {
244549,
},
["L'avenir !"] = {
244550,
},
["Bénédiction d’Akunda - TEMP"] = {
244553,
},
["Mort des restes d’âmes"] = {
244558,
},
["Q: 47248 Accepted"] = {
244564,
},
["Q: 47248 Objective"] = {
244565,
},
["Q: 47248 Chipped Urn"] = {
244566,
},
["Q: 47248 Weathered"] = {
244567,
},
["Jusqu’à ce que la mort nous sépare - Terminé"] = {
244568,
244569,
},
["Tambour des esprits"] = {
244573,
},
["Cosmetic - Raptor Plushie Hat DNT"] = {
244577,
},
["Siphonné"] = {
244583,
248819,
},
["Déversement du Vide"] = {
244588,
},
["Voie de désolation"] = {
244589,
244767,
244825,
244831,
244833,
},
["Corruption magmatique"] = {
244590,
},
["Credit - Escape into Gol Inath"] = {
244592,
},
["Défi"] = {
244594,
283789,
459803,
},
["Ame siphonnée"] = {
244595,
244600,
244615,
},
["Expulsion sombre"] = {
244599,
358241,
1290434,
},
["Vide amalgamé"] = {
244602,
246139,
403459,
403499,
403559,
409403,
1277350,
},
["Coalesced Void Spawn In"] = {
244603,
},
["Ryuli - Clone Prevention Aura"] = {
244604,
},
["Ryuli Area Trigger Aura"] = {
244605,
},
["[DNT] - Credit Ritualists Dead"] = {
244606,
},
["Invocation d’un esprit - Battement de tambour"] = {
244609,
},
["DEBUG"] = {
244611,
},
["Flammes semperardentes"] = {
244612,
244613,
244661,
244664,
245153,
245211,
245277,
},
["Levée de bouclier"] = {
244617,
},
["Déchaînement d'énergie du Vide"] = {
244618,
},
["Tenir l’arme d’hast droite"] = {
244622,
},
["Fusillade"] = {
244625,
244626,
244627,
257257,
},
["Puissance animique"] = {
244629,
338924,
338928,
347054,
347055,
347058,
353744,
353745,
356854,
356855,
},
["Douleur cuisante"] = {
244631,
},
["Fixate Phase Aura"] = {
244646,
},
["Invocation de revenant"] = {
244652,
244654,
244655,
257680,
},
["Masque de Gee’dae"] = {
244658,
},
["Legion Cruiser Cosmetic"] = {
244660,
},
["Send Event: Alleria Appears"] = {
244662,
},
["Braise d'Azzinoth"] = {
244665,
},
["Calming Crystal Draenei Spawn"] = {
244666,
},
["Boss DEBUG Script"] = {
244669,
},
["Vision de Gee’dae"] = {
244671,
},
["Sables enlisants"] = {
244672,
244707,
244726,
},
["Alleria Peers into the Void"] = {
244673,
250677,
},
["Debug Weather"] = {
244674,
},
["Portail de transport"] = {
244677,
244687,
244689,
244692,
244706,
245485,
245486,
246192,
246194,
},
["Éclair ardent"] = {
244681,
245021,
},
["[DNT] - Credit Talk To Tokka"] = {
244683,
},
["[DNT] - Credit Talk To Javani"] = {
244685,
},
["Technique de Taeshalach"] = {
244688,
256208,
},
["Kill Credit - Inspect Abandoned Altar"] = {
244691,
},
["Sillage de feu"] = {
244693,
244718,
244736,
247158,
254257,
},
["Mise au point"] = {
244696,
460116,
465953,
},
["Gain d'énergie"] = {
244697,
},
["Kill Credit - Inspect Naaru Figurine"] = {
244698,
},
["Teleport To Scenario DNT"] = {
244700,
},
["Kill Credit - Inspect Wall Scrawling"] = {
244701,
248862,
},
["Calming Beam Helper Version"] = {
244708,
},
["Invocation de batterie sancteforge"] = {
244710,
255314,
255315,
},
["Pterreurdaile spectral"] = {
244712,
},
["Q: 47250 Accepted"] = {
244715,
244723,
},
["Portail surpuissant : Rancora"] = {
244717,
246081,
246082,
},
["Fin de Kil'jaeden"] = {
244719,
246240,
},
["Incantation IA - Déverrouillage"] = {
244720,
244727,
244873,
244876,
},
["Ejection ombreuse"] = {
244731,
244732,
},
["Tourment de Khaz'goroth"] = {
244733,
},
["TBC Timewalking RAID Marker"] = {
244735,
},
["Lumière transperçante"] = {
244738,
244739,
254302,
254303,
254312,
278236,
278237,
288488,
289128,
},
["Tourment de Norgannon"] = {
244740,
250334,
259069,
},
["Entrer dans Zo’bal"] = {
244741,
},
["Drekal est proche"] = {
244746,
},
["Invocation de Drekal"] = {
244747,
248832,
},
["Chasse des ombres"] = {
244749,
246658,
},
["Ténèbres hurlantes"] = {
244751,
245538,
},
["Vol vers Zul’jan"] = {
244752,
269365,
},
["Prières d'Arkhaan"] = {
244754,
244755,
244757,
244759,
244760,
244822,
},
["Tourment de Golganneth"] = {
244756,
249793,
259070,
},
["Conversation de Gallywix et Nathanos - Zocalo"] = {
244765,
},
["Activation du lien d’âme"] = {
244766,
},
["Tentacules ombreux"] = {
244769,
1263537,
1263538,
1263539,
1268722,
},
["Invocation de tentacules"] = {
244770,
245038,
},
["Summon Tentacle Immunity"] = {
244771,
},
["Remove Summon Tentacle Immunity"] = {
244772,
},
["Pince coupante"] = {
244776,
260651,
388897,
},
["7.0 Dungeon - Cathedral of Eternal Night - Bonus Roll Loot - Boss 01"] = {
244777,
},
["7.0 Dungeon - Cathedral of Eternal Night - Bonus Roll Loot - Boss 02"] = {
244778,
},
["7.0 Dungeon - Cathedral of Eternal Night - Bonus Roll Loot - Boss 03"] = {
244779,
},
["Area Farclip Override"] = {
244780,
245258,
},
["7.0 Dungeon - Cathedral of Eternal Night - Bonus Roll Loot - Boss 04"] = {
244781,
},
["7.0 Dungeon - Cathedral of Eternal Night - Bonus Roll Prompt - Boss 01"] = {
244782,
},
["7.0 Dungeon - Cathedral of Eternal Night - Bonus Roll Prompt - Boss 02"] = {
244783,
},
["7.0 Dungeon - Cathedral of Eternal Night - Bonus Roll Prompt - Boss 03"] = {
244784,
},
["Glaive insatiable"] = {
244785,
257938,
},
["7.0 Dungeon - Cathedral of Eternal Night - Bonus Roll Prompt - Boss 04"] = {
244786,
},
["Tête parlante de Rokhan"] = {
244788,
},
["Entraînement de navrecorne - Abandon du véhicule - Ping du contrôleur"] = {
244791,
},
["Volonté brûlante de Taeshalach"] = {
244792,
},
["Un choix stratégique - Abandon"] = {
244796,
},
["Jeunes baroudeurs"] = {
244797,
},
["Fournaise assombrissante"] = {
244798,
244801,
},
["Anim Replacement - New Drunk"] = {
244807,
282999,
},
["Everybody Scream AoE Dummy"] = {
244815,
},
["Champ de distorsion"] = {
244821,
244824,
},
["Rafale du Néant"] = {
244834,
},
["Pulsation du Vide"] = {
244841,
244842,
244843,
428428,
1262521,
1262522,
},
["Torche flamboyante"] = {
244846,
},
["8.0 Town Crier - Offhand Scroll"] = {
244848,
274049,
},
["8.0 Town Crier - Offhand Scroll Open"] = {
244851,
274048,
},
["Détonation caustique"] = {
244853,
244864,
329748,
},
["Châtiment fracassant"] = {
244854,
244857,
244858,
},
["8.0 Carry Barrel New Anim"] = {
244863,
},
["Knockdown Area Trigger Ping Creator"] = {
244865,
},
["Knockdown Area Trigger"] = {
244866,
},
["8.0 Carry Sack New Anim"] = {
244867,
},
["Scrubbing Floor (w/ brush + bubbles)"] = {
244868,
},
["Q47529 Abandon"] = {
244871,
},
["8.0 Carry Crate New Anim"] = {
244874,
303500,
},
["Fente téméraire"] = {
244884,
244885,
},
["Exploitation de faiblesse"] = {
244892,
},
["Égide de corruption"] = {
244894,
254022,
},
["Visions des ténèbres"] = {
244895,
},
["Rituel réprouvé"] = {
244896,
252462,
},
["Update Interactions DNT"] = {
244897,
},
["Présence catalysante"] = {
244901,
244903,
},
["Emetteur de gangrebouclier"] = {
244902,
255140,
},
["Activation du gangrebouclier"] = {
244907,
},
["Gangrebouclier"] = {
244909,
244910,
253277,
253278,
256055,
1217415,
1217989,
},
["Sombre trépas"] = {
244911,
244913,
244917,
},
["Ponction d'essence"] = {
244915,
244918,
246805,
},
["Fustigation du Vide"] = {
244916,
248733,
255284,
},
["Conversation : Expédition dans les dunes"] = {
244919,
246649,
246651,
246652,
246665,
},
["Hellfire Rune Visual"] = {
244921,
},
["Umbral Lasher Base Visual"] = {
244924,
},
["Entoilage de gangresoie"] = {
244926,
244942,
244946,
244948,
244949,
244952,
},
["Distorsion du Vide"] = {
244934,
244940,
1242840,
1282348,
},
["Invocation de tentacules surpuissants"] = {
244943,
245037,
},
["Invocation d'un pyromancien"] = {
244944,
},
["La grande porte"] = {
244950,
330708,
330709,
454769,
},
["Mur des complaintes"] = {
244953,
244954,
244955,
245001,
},
["Contrer les renforts"] = {
244958,
},
["Plaines sinueuses"] = {
244960,
244961,
},
["Persévérance de l’âme"] = {
244963,
},
["Chariot de dragage"] = {
244964,
},
["Noyau du Vide"] = {
244965,
1282247,
1282248,
1282250,
},
["Consomption de l'ombre"] = {
244966,
},
["Invocation de noyau du Vide"] = {
244967,
},
["Succomber aux ténèbres"] = {
244968,
},
["Offrande au Vide"] = {
244970,
1272410,
},
["Orbe d'âme"] = {
244977,
},
["Ame absorbée"] = {
244978,
},
["Mounting Check Aura"] = {
244981,
},
["Activer les talents de JcJ"] = {
244983,
},
["Azerite Credit"] = {
244990,
},
["Plant Bomb Trigger"] = {
244995,
246354,
246355,
246356,
},
["Kill Bat Trigger"] = {
244997,
},
["Outrepasser la pose de la bombe"] = {
245003,
},
["Tentacule du Vide (proc)"] = {
245006,
},
["Glissé !"] = {
245008,
},
["Peau de banane glissante"] = {
245009,
245012,
},
["Ame de la lame-de-l'ombre"] = {
245011,
247509,
},
["Équilibre du brasseur"] = {
245013,
},
["Éruption latente"] = {
245014,
245018,
},
["Choix du Loa de Nazmir"] = {
245019,
},
["Invocation d’ombre"] = {
245020,
337820,
337821,
422054,
},
["Vestige incandescent"] = {
245022,
245023,
},
["Feu cinglant"] = {
245027,
245033,
245085,
245103,
245292,
347928,
353513,
353514,
353515,
466990,
466991,
},
["Concentration de Vide"] = {
245028,
249346,
1266823,
},
["Accords puissants"] = {
245031,
245032,
245140,
},
["Abasourdissement"] = {
245034,
288933,
307817,
},
["Invocation d'une braise"] = {
245042,
245056,
245057,
},
["Blood Dissolve In"] = {
245044,
},
["Trait noir surpuissant"] = {
245045,
},
["Cosmetic - Raptor Eating - DNT"] = {
245047,
},
["Soigner le griffon"] = {
245048,
},
["Créer le livre de codes de l'armée de la Lumière"] = {
245051,
},
["Appel de l'Ombre"] = {
245052,
245054,
},
["Créer la deuxième missive"] = {
245053,
},
["Destruction sombre"] = {
245059,
245064,
341865,
},
["Amateur"] = {
245063,
},
["Admirateur"] = {
245065,
281372,
},
["Adorateur"] = {
245066,
},
["Rassasiement"] = {
245068,
247783,
335367,
463981,
1227319,
1227566,
1240377,
},
["Sillage d'ombres"] = {
245069,
245083,
245087,
},
["Obscurité dévorante"] = {
245075,
},
["Balafre d'ombre"] = {
245077,
245100,
245149,
245151,
},
["Portail : Temple noir"] = {
245079,
245111,
245173,
245411,
},
["Renvoyer le chariot d’orphelin"] = {
245084,
},
["Water Boss Cosmetic"] = {
245091,
},
["Poudreux"] = {
245092,
},
["Vague démoniaque"] = {
245095,
},
["Libération d'esprit"] = {
245096,
254041,
},
["Plus grand fan"] = {
245102,
},
["Ombres engluantes"] = {
245104,
245118,
},
["Slam"] = {
245105,
246701,
246702,
470094,
470095,
470099,
470100,
},
["Choc assourdissant"] = {
245108,
272824,
272825,
279006,
339415,
383613,
},
["[DNT]Conversation - Post Fight With Jhasan"] = {
245110,
},
["[DNT] - Credit Rescue Mutumba"] = {
245112,
},
["Vilsang"] = {
245114,
},
["Vile rupture"] = {
245115,
},
["Réception d’un message"] = {
245120,
},
["Déflagration entropique"] = {
245121,
246638,
253290,
371823,
371826,
1269378,
},
["Abandon - Q47241 - 47244"] = {
245122,
},
["Sélectionneur de canon"] = {
245124,
},
["Transform Invisible Cannon"] = {
245125,
},
["Debout, antéen"] = {
245132,
},
["Barrage de sable"] = {
245141,
},
["Salve de traits d’eau"] = {
245142,
275853,
275861,
277823,
290084,
303284,
304187,
458161,
},
["Trésor maudit de Zem’lan"] = {
245147,
},
["Plongeon dans le public"] = {
245148,
},
["Ouaiiiis"] = {
245152,
},
["Oh ouaiiiis !"] = {
245154,
},
["Wouaaaaah !"] = {
245155,
},
["Lumière semperardente"] = {
245157,
},
["Kill Credit TK Lahzarrun"] = {
245158,
},
["Mine entropique"] = {
245159,
245161,
245304,
257262,
},
["Basses"] = {
245160,
},
["Obscurité oppressante"] = {
245163,
245240,
},
["Fragment de désespoir"] = {
245164,
245165,
245177,
1261647,
},
["Set Vignette Record Override Points DNT"] = {
245171,
},
["Invocation de balise perturbatrice"] = {
245174,
255147,
},
["Déchirure du Vide ouverte"] = {
245176,
},
["Éruption de désespoir"] = {
245178,
},
["Intro Convo DNT"] = {
245182,
},
["Au-dessus du Repos du ver"] = {
245183,
},
["Crash Targeting Aura"] = {
245187,
},
["Création de peau de banane glissante"] = {
245195,
},
["Voûte du Vide"] = {
245196,
1296936,
},
["Void Tendrils 01"] = {
245197,
},
["Void Tendrils 02"] = {
245198,
},
["Plongeon du feu solaire"] = {
245199,
251219,
},
["Ping Masse"] = {
245201,
},
["Void Tendrils 03"] = {
245202,
},
["Void Tendrils 04"] = {
245203,
},
["Traversée"] = {
245205,
245213,
250841,
373025,
373026,
373033,
413771,
413772,
},
["Extermination du Vide"] = {
245206,
},
["Attaque à deux mains"] = {
245207,
},
["Send Portal Open Event"] = {
245209,
},
["Dummy Ping Boss"] = {
245210,
},
["Boss Stalker Transform"] = {
245212,
},
["Q: 47248 Battered"] = {
245214,
},
["Crash Targeting Aura (No Players)"] = {
245216,
},
["Q: 47248 Broken Urn"] = {
245217,
},
["Q: 47248 Dusty Urn"] = {
245220,
},
["Cannon Shield State"] = {
245222,
},
["Q: 47248 Waterlogged"] = {
245223,
},
["Prise de commandement"] = {
245227,
245229,
},
["Lien d’âme - Mambu"] = {
245232,
},
["Lien d’âme - Gee’dae"] = {
245233,
},
["Issu du Vide"] = {
245235,
245236,
247911,
},
["Void Despair Visual Aura"] = {
245238,
},
["Vestige d'angoisse"] = {
245241,
245242,
245244,
249057,
249058,
},
["Sombre résonance"] = {
245246,
245247,
245487,
307357,
343089,
},
["Annulation de la traversée du Vide"] = {
245248,
253034,
},
["L’heure du thé"] = {
245251,
339166,
339167,
1229293,
},
["Kill Credit: Any Cannon Destroyed"] = {
245252,
255261,
255262,
},
["Courroux du prophète"] = {
245262,
246222,
},
["Récolte…"] = {
245269,
291485,
},
["Contrôleur vis de Masse"] = {
245273,
},
["Annulation contrôleur vis de Masse"] = {
245274,
},
["Piège du Vide"] = {
245278,
245873,
246027,
470698,
1227026,
1234297,
},
["Credit - Crossbows Active"] = {
245279,
},
["Chromie RP: All Convos Done"] = {
245283,
},
["Pioche de mineur"] = {
245284,
},
["Annihilation surpuissante"] = {
245287,
245288,
245354,
},
["Décimation surpuissante"] = {
245294,
},
["Évaporation des ombres"] = {
245295,
255223,
},
["Event - Guards Attack"] = {
245297,
},
["Tempête incendiaire"] = {
245301,
246014,
254653,
256225,
},
["Create Arena Trigger"] = {
245306,
265940,
},
["Tempête de ténèbres"] = {
245307,
245337,
245350,
245444,
252861,
252919,
253020,
254018,
254574,
255232,
},
["Suspicion"] = {
245308,
309746,
338580,
},
["Verse du thé"] = {
245309,
},
["Q: 47248 Ancient Urn"] = {
245313,
},
["Q: 47248 Guranteed Urn"] = {
245318,
},
["Pendu"] = {
245319,
},
["Santé de fer"] = {
245327,
},
["Phase du Néant"] = {
245332,
1223426,
},
["Bouclier d'orbe gangrené"] = {
245334,
},
["Bombardement sacré"] = {
245335,
245336,
},
["Feed Moonkin Hatchling (Visual)"] = {
245342,
},
["Feed Moonkin Hatchling (Visual - Poo)"] = {
245345,
},
["Focalisation titanesque"] = {
245346,
245704,
245825,
251086,
},
["Impulsion titanesque"] = {
245348,
245349,
},
["Ancient Troll Spirit - Visual"] = {
245352,
},
["Chasseur de têtes Jo - Conséquences"] = {
245356,
},
["Désespoir croissant"] = {
245360,
245362,
329619,
329623,
336182,
},
["Puits du Vide"] = {
245361,
245365,
245373,
},
["Barrage imposant"] = {
245366,
245368,
},
["Récupérer un luisant"] = {
245367,
246096,
},
["Main gauche - Bannière"] = {
245369,
},
["Crête de Noirdéclin"] = {
245370,
245371,
250546,
250547,
},
["Mod d'arme prodigieuse des Marcheurs du temps"] = {
245372,
},
["Blood Spirit Cosmetic Spell with Hover"] = {
245374,
},
["Rayon de mojo"] = {
245375,
},
["Rayon de la barrière de mojo"] = {
245378,
},
["Déclencheur de Près du bateau"] = {
245380,
},
["Œil-mort de Flynn"] = {
245381,
245619,
},
["Lame toxique"] = {
245388,
245389,
257281,
257282,
},
["Lamentation des Naaru"] = {
245393,
245396,
248535,
1254256,
},
["À l’attaque !"] = {
245399,
245400,
277702,
292151,
292154,
354339,
392274,
392290,
392428,
392431,
392433,
432511,
444424,
1233584,
1262291,
},
["Credit - Captain Denholm"] = {
245401,
},
["Éclats d'âme"] = {
245402,
},
["Conversation - Enter Drustvar"] = {
245407,
},
["Destruction de jarre d’âme"] = {
245409,
},
["Invocation de contrôleur d’entraînement"] = {
245427,
},
["Patch - Mod Aura Vision - Quest Zone-Specific 1"] = {
245428,
},
["Maintain Controller Bunny"] = {
245429,
},
["Sort canalisé (modèle)"] = {
245430,
},
["Rustine debout"] = {
245432,
},
["Invocation de combat 1 - Portail d’entrée"] = {
245433,
},
["Cancel Aura and Update Phase"] = {
245434,
},
["Combat ouvert 1 - Portail d’entrée"] = {
245435,
},
["Invocation de combat 1 - Portail de sortie"] = {
245436,
},
["Signal du navire"] = {
245437,
},
["Prayer of Healing (Sarah's Precast Missile Test)"] = {
245438,
245448,
},
["Void Rift State"] = {
245439,
},
["JdR - Panneau d’affichage"] = {
245441,
},
["Conversation - Billboard"] = {
245443,
},
["Tour infernale 1"] = {
245447,
},
["Invocation de diablosaure"] = {
245450,
267282,
},
["Prayer of Mending"] = {
245451,
245452,
245453,
},
["Parcours d’entraînement - Ping du diablosaure et des dresseurs"] = {
245454,
},
["Action de dissipation"] = {
245455,
},
["Lancer de piège de givre"] = {
245456,
245457,
},
["Invocation de dresseur 1"] = {
245460,
},
["Invocation de dresseur final"] = {
245461,
},
["Invocation de dresseur 3"] = {
245462,
},
["Offrande au Loa grenouille"] = {
245464,
},
["Recherche de Zulsan"] = {
245465,
},
["Zulsan invoqué"] = {
245466,
},
["Masque d’esprit"] = {
245469,
248675,
},
["Tas de sable"] = {
245476,
280298,
280357,
280414,
280471,
},
["Frappe de la tempête"] = {
245479,
388979,
388980,
389812,
},
["Conversation d'intro d'Aegwynn"] = {
245480,
},
["Sombre expérience"] = {
245483,
252680,
252681,
252683,
252684,
252685,
},
["[DNT] Frog Loa Offering Event Tracking Aura"] = {
245488,
},
["Dissipation d'ombre (lente)"] = {
245490,
},
["Libérer les luisants"] = {
245491,
},
["Piédestal GDI - Vendeur de clés"] = {
245492,
},
["Rayon éthéré"] = {
245493,
461141,
1227305,
1227306,
1245450,
},
["Offrande - Échec de l’évènement"] = {
245494,
},
["Trigger Remove Stack of Throw Meat"] = {
245496,
},
["Trigger Remove Stack of Release Glowflies"] = {
245497,
},
["Écrasement de dragon"] = {
245501,
245503,
},
["Remove Stack of Offering Event Aura"] = {
245502,
},
["Ombres hurlantes"] = {
245504,
249212,
},
["Foudre captive"] = {
245507,
},
["Infernal Tower Visual"] = {
245508,
},
["Vide corrupteur"] = {
245510,
246591,
246592,
249077,
254614,
284395,
},
["Renforcement ombreux"] = {
245512,
245517,
245519,
1229084,
},
["Ejection de canon de décimateur"] = {
245515,
},
["Réinitialisation de la rencontre"] = {
245516,
},
["Update Phase - Delay 10s"] = {
245521,
},
["Brume entropique"] = {
245522,
254613,
1232287,
},
["Ejection de canon d'annihilateur"] = {
245527,
},
["[DNT] Trigger Remove Meat"] = {
245528,
},
["[DNT] Trigger Remove Flies"] = {
245529,
},
["Update Phase - SendEvent + UpdatePhase"] = {
245531,
},
["Cosmetic Transform"] = {
245534,
253847,
253853,
},
["Aura de liche"] = {
245535,
},
["Renvoi d’escorte"] = {
245536,
},
["Forgeage de cristal d'âme"] = {
245537,
},
["Interaction de Chromie OK"] = {
245539,
},
["Adaptation gangrenée"] = {
245542,
},
["Piédestal GDI - Téléportation de PNJ"] = {
245545,
},
["50 000 pièces d'or"] = {
245547,
},
["Piédestal GDI - Vendeur or"] = {
245548,
},
["Cogne-tête"] = {
245549,
1245186,
},
["[DNT] Summon a Bunch of Glowflies"] = {
245553,
},
["[DNT] Trigger Throw Meat Visual"] = {
245554,
},
["[DNT] Throw Meat Visual"] = {
245555,
},
["Combat ouvert 1 - Portail de sortie"] = {
245560,
},
["Coup agressif"] = {
245561,
},
["File d'attente pour les Marcheurs du temps : Temple noir"] = {
245562,
},
["Morsure taquine"] = {
245563,
},
["Choc Reade"] = {
245564,
},
["Combat rapproché 1 - Portail d’entrée"] = {
245567,
},
["Krokuun"] = {
245568,
245569,
},
["Arrivée de la balise sancteforge"] = {
245570,
},
["Choc autres"] = {
245576,
},
["Aura de seigneur de l'effroi"] = {
245577,
},
["Aura de Satyre"] = {
245578,
},
["Aura de dieu du Vide"] = {
245579,
},
["Aura de vérification du personnage-joueur"] = {
245580,
},
["Flammes de Taeshalach"] = {
245581,
245582,
245583,
},
["Téléportation : retour à Karazhan"] = {
245588,
},
["Combat rapproché 1 - Portail de sortie"] = {
245589,
},
["Déchirure énergétique"] = {
245591,
},
["AI Regen / Crit"] = {
245594,
264071,
281824,
284397,
292578,
292657,
292758,
292780,
295235,
295334,
296952,
297414,
430526,
},
["Pyresoul Rune Visual"] = {
245596,
},
["Canon pyrâme"] = {
245598,
},
["Effondrement implosif"] = {
245599,
245602,
},
["Agressivité précipitée"] = {
245600,
247750,
247760,
247902,
247904,
},
["Éclair ombreux"] = {
245601,
249350,
254621,
448912,
1221207,
1236186,
1237745,
1242824,
1246881,
1262510,
1263264,
1271094,
1275583,
1277360,
},
["Détermination du dragon"] = {
245604,
},
["Charisme temporel (passif)"] = {
245607,
},
["Sort de couverture"] = {
245608,
250053,
250055,
250057,
250059,
254449,
255054,
255132,
256868,
273838,
296098,
296427,
307173,
314705,
},
["Broken Shore Treasure Daily [DNT]"] = {
245609,
},
["Pièces d'air"] = {
245616,
245645,
},
["Île terminée"] = {
245618,
},
["Emprisonnement sanglant"] = {
245620,
},
["Araignée descendant du plafond"] = {
245624,
},
["Sabre tournoyant"] = {
245627,
245629,
245630,
245634,
246486,
},
["Flamme avide"] = {
245631,
245632,
246060,
},
["Cosmetic - Question Mark White"] = {
245633,
},
["Equipe violette de l'Alliance"] = {
245635,
},
["Absous"] = {
245637,
},
["Déluge de shurikens"] = {
245639,
245640,
},
["Caster Revamp - Cast Sweep"] = {
245646,
},
["Rage du Vide"] = {
245647,
245648,
245649,
245650,
245651,
},
["Caisse de serpents"] = {
245654,
},
["Arc du Vide"] = {
245655,
245656,
426283,
430805,
1233305,
},
["Placement de la tablette"] = {
245666,
245667,
245668,
245669,
245670,
},
["Flammes de Khaz'goroth"] = {
245671,
245674,
245937,
},
["Caster Revamp - Cast Curse"] = {
245675,
},
["Caster Revamp - Cast Strong"] = {
245676,
},
["Caster Revamp - Cast Strong Up"] = {
245679,
},
["Ensemble : tenue de parade gravée au mana"] = {
245680,
},
["Caster Revamp - Cast Strong Out"] = {
245681,
},
["Caster Revamp - Cast Twist Up"] = {
245682,
},
["Ensemble : atours de rôdeur d'obsidienne"] = {
245683,
},
["Ensemble : armure de Der'izu"] = {
245684,
},
["Ensemble : harnois de bataille vertueux"] = {
245685,
},
["A la mode !"] = {
245686,
},
["Ombres noires"] = {
245687,
324745,
},
["Tenir la rame"] = {
245690,
250943,
278111,
},
["Invocation d’obstacle destructible 1"] = {
245695,
},
["Door Visuals"] = {
245696,
249432,
},
["Legion Assault Scenario Quest Reset [DNT]"] = {
245699,
245700,
245701,
245702,
},
["Frappe désastreuse"] = {
245706,
246660,
246671,
254578,
254579,
254581,
},
["Entraînement de navrecorne - Abandon du véhicule"] = {
245711,
},
["Annulation d'Infusions"] = {
245713,
},
["Invocation d’obstacle destructible 2"] = {
245714,
},
["Ouvrir la barrière"] = {
245716,
245717,
},
["Blessure sombre"] = {
245722,
254582,
},
["Traque-ciel de Hurlevent"] = {
245723,
},
["Intercepteur d’Orgrimmar"] = {
245725,
},
["Suppression d'auras"] = {
245726,
252910,
},
["Urgence vestimentaire"] = {
245730,
},
["Camera: Test - IGC"] = {
245732,
},
["Entraînement de navrecorne - Terminer la quête"] = {
245733,
},
["Sombre flétrissement"] = {
245735,
249080,
},
["Taillade du Vide"] = {
245736,
254583,
260199,
274242,
277525,
309894,
309997,
317021,
},
["Stylé !"] = {
245743,
},
["Inkrot Transmog Test Spell"] = {
245755,
},
["À pleine puissance"] = {
245759,
},
["En-cas de Nomi"] = {
245760,
},
["Nomi Snacks Visual"] = {
245761,
},
["Essence de la Lieuse-de-Vie"] = {
245764,
253875,
},
["Fracas du Vide"] = {
245766,
245773,
},
["Sombre rupture"] = {
245774,
245775,
},
["Feux d'artifice de la ligne de départ"] = {
245776,
},
["Pod Spawn Transition Cosmetic Missile"] = {
245777,
245785,
},
["Effusion ombreuse"] = {
245778,
245780,
},
["Afflux vital"] = {
245781,
245782,
245786,
253874,
254506,
255079,
},
["Sombre transfert"] = {
245783,
245784,
245789,
254070,
254071,
254072,
},
["Défenses endurcies"] = {
245788,
},
["Pod Retreat Transition Cosmetic Missile"] = {
245791,
245793,
},
["Harpon du Vide"] = {
245795,
245796,
245797,
},
["Résidu sombre"] = {
245799,
1233105,
},
["Ténèbres ravageuses"] = {
245800,
245801,
245802,
245803,
245806,
},
["Parchemin d'implorateur du Vide"] = {
245805,
},
["Ruées ombreuses"] = {
245819,
245820,
245821,
245829,
245837,
247245,
247246,
},
["Cauchemar inéluctable"] = {
245822,
},
["Despawn Clone"] = {
245827,
279915,
},
["Sean's Test Spell"] = {
245828,
},
["Puissance du Loa grenouille"] = {
245831,
245832,
265126,
265128,
},
["Broken Shore Nether Portal onDeath [DNT]"] = {
245834,
245846,
},
["Immunité à Ruées ombreuses"] = {
245840,
},
["Caster Revamp - Warlock Ready"] = {
245841,
},
["Caster Revamp - Mage Ready"] = {
245843,
},
["Chronomètre de Tocant"] = {
245845,
},
["Annulation du chronomètre de Tocant"] = {
245847,
},
["Caster Revamp - Druid Ready"] = {
245848,
},
["Caster Revamp - Shaman Ready"] = {
245849,
},
["Lancer la quête Sanctuaire draconique Émeraude"] = {
245850,
},
["Choc ventral"] = {
245852,
245855,
},
["Caster Revamp - Priest1 Ready"] = {
245853,
},
["Caster Revamp - Priest2 Ready"] = {
245854,
},
["Attrape-cauchemar"] = {
245863,
245865,
},
["Démarrage de quête : Mandecroc Sk’eth"] = {
245867,
},
["Bond sombre"] = {
245875,
245880,
245886,
273657,
273658,
324842,
324849,
1215313,
},
["Épave de la Libation"] = {
245876,
245878,
},
["Déflagration de dévastateur"] = {
245879,
248395,
252097,
},
["Planetary Shift"] = {
245881,
245887,
},
["Émanation de poison"] = {
245883,
},
["Frappe d’électrocution"] = {
245884,
},
["Tempête d'ombre"] = {
245888,
245889,
245890,
245891,
254288,
254289,
254290,
254291,
},
["The Libation's Landing - Abandon"] = {
245893,
},
["Canalisation gangrenée omni"] = {
245899,
248706,
},
["Armée spectrale de Norgannon"] = {
245904,
245906,
245908,
245909,
245910,
245921,
246366,
},
["Vestiges en fusion"] = {
245905,
245916,
},
["Forgé dans les flammes"] = {
245911,
265224,
406682,
406686,
406694,
},
["Flammes activées"] = {
245912,
},
["Isolé"] = {
245914,
},
["Saut ciblé"] = {
245925,
245929,
245974,
245976,
1254242,
},
["Résolution de Kruul"] = {
245941,
},
["Parachute miteux"] = {
245942,
245943,
},
["Broken Shore Nether Portal Daily [DNT]"] = {
245944,
},
["Décompression rapide"] = {
245946,
245950,
245954,
},
["Réduction des dégâts de boss hors instance"] = {
245948,
1308596,
1308726,
},
["Descente périlleuse"] = {
245952,
},
["Invocation d'une braise surpuissante"] = {
245955,
245956,
245957,
},
["Empowered Ember Cosmetics"] = {
245958,
},
["Teleport Disconnected Highmountain Scenario Player"] = {
245959,
},
["Éruption flamboyante surpuissante"] = {
245960,
},
["[DNT] General Trigger 1 If Quest Complete"] = {
245961,
},
["Bavardage du sanctuaire draconique rouge achevé"] = {
245962,
245963,
245964,
245965,
},
["Dissipation de l'illusion"] = {
245966,
},
["Planche bancale"] = {
245968,
279979,
279980,
279982,
279985,
},
["Verre d'eau"] = {
245972,
},
["Deux verres d'eau"] = {
245975,
},
["Coureurs en ligne droite"] = {
245979,
245980,
1279528,
},
["Hunted Phase Aura"] = {
245982,
},
["Voile sombre"] = {
245985,
260237,
325476,
335141,
335142,
1282588,
},
["Polir vigoureusement"] = {
245988,
},
["Brasier cuisant"] = {
245993,
245994,
245995,
246036,
},
["Éclat d'acier"] = {
245998,
},
["Déviation d'orbe arcanique"] = {
246005,
},
["Né de la corruption"] = {
246009,
},
["Arcane Orb Volleyball 1"] = {
246010,
},
["Arcane Orb Volleyball 2"] = {
246011,
},
["Restauration de points de vie"] = {
246012,
357514,
358106,
358107,
358108,
},
["Suppression de Voile ombreux"] = {
246013,
},
["Invocation du butin capturé"] = {
246015,
},
["Butin capturé - Visuel"] = {
246017,
246018,
246020,
},
["Bouteille cassée"] = {
246021,
279087,
},
["8.0 Town Crier - Bell and Scroll"] = {
246022,
},
["Parcours d’entraînement - Ping du diablosaure"] = {
246024,
},
["Vérité incontestable"] = {
246025,
},
["Entraînement du navrecorne au combat - Immunité"] = {
246028,
},
["Matrice de cristal"] = {
246031,
},
["Rune d’esprit"] = {
246033,
},
["Rochepoing"] = {
246035,
},
["[DNT] General Trigger 99"] = {
246040,
262416,
1244115,
},
["Générique - Suicide instantané - sanglant"] = {
246041,
},
["Kill Credit Speak to Romuul"] = {
246044,
},
["Kill Credit Vindicator's Stone History"] = {
246045,
},
["Consommation d’essence"] = {
246047,
247784,
273396,
},
["Bénédiction de Sargeras"] = {
246057,
},
["Eredar Spirit Death State"] = {
246059,
},
["Bourse de bastonneur - Floc"] = {
246061,
},
["Bourse de bastonneur - La belle dame et l'ours"] = {
246064,
},
["Faune brutale"] = {
246066,
},
["Bourse de bastonneur - Gros badaboum"] = {
246067,
},
["Bourse de bastonneur - Ty'thar"] = {
246068,
},
["Feux d'artifice de la porte de la course"] = {
246069,
},
["Feux d'artifice de la ligne d'arrivée"] = {
246070,
},
["Bourse de bastonneur - Trancherictus"] = {
246071,
},
["Implosion catastrophique"] = {
246075,
},
["Positionnement d’artillerie"] = {
246076,
},
["Invocation d’artillerie"] = {
246078,
272111,
},
["Bourse de bastonneur - Pépé Rouspéteur"] = {
246080,
},
["Application du baume"] = {
246085,
376906,
431794,
1226636,
1238193,
},
["Power Word: Radiance (Sarah's Precast Missile Test)"] = {
246097,
},
["Ancrage en gangreschiste"] = {
246098,
247700,
},
["Bourse de bastonneur - Méca-Bruce"] = {
246099,
},
["Bourse de bastonneur - Givré et Frappé"] = {
246100,
},
["Reverse Ride ARTILLERY SPECIAL"] = {
246101,
},
["Bourse de bastonneur - Ro-Shambo"] = {
246104,
},
["Fennombre"] = {
246105,
},
["Bourse de bastonneur - Bling-o-tron 3000"] = {
246106,
},
["Felslate Anchor - Cancel Aura"] = {
246107,
},
["Bourse de bastonneur - Mingus Diggs"] = {
246108,
},
["Téléportation de caméra"] = {
246109,
},
["Tenir le bouquet"] = {
246112,
},
["Naga Credit Dummy"] = {
246114,
},
["Rage bestiale"] = {
246116,
1277711,
},
["Bourse de bastonneur - Héros aveugle"] = {
246119,
},
["Item - Hunter T20 Beast Mastery 2P Bonus Driver"] = {
246126,
},
["Tourbillon mortel"] = {
246127,
},
["Rayon divin"] = {
246130,
},
["Paume de vacuité"] = {
246133,
246134,
246135,
246136,
259980,
259982,
259984,
1268916,
},
["Obus à fragmentation"] = {
246140,
246148,
246151,
246158,
248730,
268081,
268082,
},
["Beam Down"] = {
246141,
246866,
},
["Cover Spell - Delay Event"] = {
246142,
},
["Kill Credit - Event"] = {
246143,
},
["Cluster Bomb"] = {
246144,
},
["Parquer"] = {
246145,
},
["Portail surpuissant : Nathreza"] = {
246154,
246157,
},
["Explosion de bombe à fragmentation"] = {
246156,
},
["Essaim de gangroptères"] = {
246160,
},
["Regard destructeur"] = {
246161,
246162,
246171,
},
["Attaque tellurique éclair"] = {
246169,
},
["Puissance d'Argus"] = {
246172,
},
["Vil courroux"] = {
246173,
},
["Cristal détraqué"] = {
246174,
246184,
},
["Canalisation d'Éruption gangrenée"] = {
246176,
},
["Téléportation vers le trône de la reine Azshara"] = {
246178,
},
["Ping Artillery - Cluster"] = {
246181,
},
["Visions de la Défense d’or"] = {
246186,
263442,
},
["Fel Dissolve In"] = {
246187,
},
["Téléportation vers Kil'jaeden"] = {
246189,
},
["Faucheuse note-fatale"] = {
246191,
},
["Riffs mortels résonnants"] = {
246193,
},
["Ping Artillery - AP"] = {
246200,
},
["Charger les munitions"] = {
246201,
246311,
},
["Obus renforcé par l’azérite"] = {
246203,
},
["Toile acide"] = {
246208,
249211,
},
["Flamme éreintante"] = {
246209,
},
["Malédiction d'étreinte de la mort"] = {
246210,
},
["Hurlement des Nés-au-Tombeau"] = {
246211,
},
["Bourse de bastonneur - Clank"] = {
246212,
},
["Barrage sacré"] = {
246213,
246214,
246219,
246254,
},
["Écho de la performance"] = {
246215,
246216,
},
["Grobathan Credit Dummy"] = {
246217,
},
["Item - Mage T20 Arcane 4P Bonus"] = {
246225,
},
["Invocation d’eau"] = {
246232,
424318,
},
["Alleria Wave Event Starter Conversation"] = {
246234,
},
["Costume exquis : « Xavius »"] = {
246237,
},
["Naxxy Cosmetic"] = {
246238,
246239,
},
["Costume de croupe de cheval"] = {
246241,
},
["Costume de tête de cheval"] = {
246242,
},
["Tour infernale 2"] = {
246252,
},
["Écaille-brillante"] = {
246253,
},
["Profit-o-Matic"] = {
246255,
248446,
259503,
259504,
301935,
},
["Argus Dungeon Wave Event Portal Visual Marker"] = {
246258,
},
["Ping Artillery - Default"] = {
246259,
},
["Explosion glaçante"] = {
246265,
},
["Quête de choc JcJ"] = {
246267,
306738,
306739,
369856,
369857,
1286457,
},
["Artillery - Switch to Seat 2"] = {
246268,
},
["Forme de Chromie"] = {
246269,
},
["Malédiction éternelle de Zem’lan"] = {
246270,
248425,
254366,
},
["Artillery - Switch to Seat 3"] = {
246271,
},
["Terreur d’Urok"] = {
246275,
},
["Nous sommes attaqués !"] = {
246278,
246279,
246298,
246300,
246314,
248631,
248632,
248755,
248756,
},
["Agiter le grog"] = {
246282,
},
["Canons de Zeb’ahari"] = {
246285,
},
["Console Hearthstone"] = {
246289,
246351,
},
["Auto-deck"] = {
246290,
},
["Vide entropique"] = {
246291,
246295,
246299,
246306,
},
["Paquet de cartes amélioré"] = {
246292,
},
["Installation du plateau"] = {
246293,
},
["Ranger"] = {
246294,
},
["Colère gangrenée"] = {
246296,
246297,
},
["Frappe d'artillerie"] = {
246305,
246310,
252511,
252512,
252513,
252524,
252536,
253531,
253534,
253536,
254456,
},
["Faire une partie"] = {
246308,
246343,
},
["Blessure sinistre"] = {
246312,
},
["Artillerie du Paraxis"] = {
246313,
246315,
248836,
252510,
},
["Essence de poison"] = {
246316,
},
["Lame négatrice"] = {
246317,
252695,
},
["Drain d’âme (SUPPRIMÉ)"] = {
246320,
},
["Guigne (SUPPRIMÉ)"] = {
246322,
},
["Incantation IA - Ouverture"] = {
246323,
},
["Force entropique"] = {
246324,
246326,
},
["Bâtons lumineux inusables"] = {
246327,
},
["Afflux de brumes"] = {
246328,
},
["Pied vif"] = {
246330,
},
["Éruption du Néant"] = {
246340,
},
["Whisper all players"] = {
246342,
},
["Mort d'un Titan"] = {
246344,
},
["L'hôte gagne"] = {
246346,
},
["L'invité gagne"] = {
246347,
},
["Kill Credit: Hakasi rescued"] = {
246349,
},
["Auto Shot"] = {
246353,
262545,
},
["Kill Credit: Mekaru rescued"] = {
246358,
},
["Kill Credit: Kinaki rescued"] = {
246359,
},
["Kill Credit: Nisha rescued"] = {
246361,
},
["Arcane Shot"] = {
246362,
},
["Hunter's Sight (Hunter Found)"] = {
246363,
},
["Vision du chasseur"] = {
246364,
},
["Hunter's Sight (Hunter Missing)"] = {
246365,
},
["Page du journal de Rakera"] = {
246378,
},
["Rompre la toile"] = {
246388,
328317,
},
["Ensemble d'armure factice"] = {
246407,
246413,
},
["Squelette endormi"] = {
246409,
},
["Parchemin érédun"] = {
246415,
},
["Lien du cœur gangrené"] = {
246421,
248011,
248019,
248022,
248023,
255222,
},
["Le cadeau parfait"] = {
246422,
},
["Fourberie de profanateur"] = {
246423,
},
["Faim de Varimathras"] = {
246424,
},
["Activer le garde du corps et la pierre du redresseur de torts"] = {
246431,
},
["Warn Players of Fragment of Despair"] = {
246435,
249905,
},
["Lancer de baguette"] = {
246438,
},
["Volcano Camera Shake - 4 sec"] = {
246439,
},
["8.0 Wheelbarrow New Anim"] = {
246441,
},
["Activation du raccourci"] = {
246443,
},
["Aura d’écrabouillage de jeune araignée"] = {
246448,
},
["Frappe crépitante"] = {
246450,
274108,
},
["Tocant s’en retourne"] = {
246452,
},
["Q47599 Abandon"] = {
246453,
},
["Attisé par le tourment"] = {
246454,
246455,
247141,
},
["Q 47597 Abandon"] = {
246456,
},
["Masque de guerre peint à la main"] = {
246457,
},
["Invocation de reflet effroyable"] = {
246461,
},
["Commander aux reflets effroyables"] = {
246463,
},
["Torrent effroyable"] = {
246464,
406342,
406343,
406344,
},
["Reflets effroyables"] = {
246466,
},
["Q47601 Accepted - NPC 1"] = {
246468,
},
["Q47601 Accepted - NPC 2"] = {
246469,
},
["Q47601 Accepted - NPC 3"] = {
246470,
},
["Glissement dans le Vide"] = {
246476,
246478,
246483,
252698,
253206,
253207,
1232918,
1269137,
1269138,
1269139,
},
["Dump Auras - Current Complete"] = {
246477,
},
["Musique"] = {
246479,
246750,
246767,
397477,
419584,
419588,
442606,
442607,
442608,
442609,
466941,
473880,
1223523,
1285130,
},
["Q47601 Accepted - NPC 4"] = {
246480,
},
["Q47601 Accepted - NPC 5"] = {
246484,
},
["Q47601 Accepted"] = {
246485,
247967,
247969,
247970,
247971,
},
["Etat polyvalent"] = {
246487,
},
["Hardened Shell (Red Visual)"] = {
246491,
},
["Hardened Shell (Blue Visual)"] = {
246492,
},
["Hardened Shell (Green Visual)"] = {
246493,
},
["Activer la cible du passage du cœur"] = {
246494,
},
["Image Cosmetics"] = {
246495,
},
["Flame State"] = {
246496,
},
["Apparition de saccageur"] = {
246511,
},
["Balise du Néant"] = {
246514,
},
["Destroy 7ER Inn Medium"] = {
246515,
},
["Protocole Apocalypse"] = {
246516,
},
["Sabotage - Invocation d’un chercheur de la Horde"] = {
246517,
},
["Sabotage - Invocation d’un géomètre de l’Alliance"] = {
246518,
},
["Pénitent"] = {
246519,
341421,
},
["Posture de garde tortollan"] = {
246529,
},
["Bouger les pieds"] = {
246546,
},
["Lourd blindage en fer"] = {
246547,
},
["Grille de défense électrocinétique"] = {
246548,
},
["IA Goulet des Chanteguerres - unité en possession du drapeau, IA a besoin d’une aura"] = {
246549,
},
["Composant d'alchimie expérimental"] = {
246551,
246553,
},
["Capsule d'absorption de la foudre"] = {
246554,
},
["Explosifs militaires"] = {
246556,
246557,
},
["Poussée d'adrénaline inférieure"] = {
246558,
},
["Salutations de Rustine"] = {
246565,
},
["Incantation IA - Boire"] = {
246577,
},
["Guitariste"] = {
246583,
350654,
},
["Bassiste"] = {
246584,
},
["Batteur"] = {
246585,
350657,
},
["Apparition - squelette endormi"] = {
246588,
},
["Lames du Vide"] = {
246590,
},
["Eléments focalisés"] = {
246594,
},
["Jugement de la Lumière"] = {
246595,
246596,
247308,
247427,
247985,
248091,
248149,
248150,
248152,
248185,
248186,
248408,
251465,
251483,
251986,
254807,
255647,
256893,
257588,
286550,
288652,
1272809,
1272810,
1272813,
1272814,
},
["Explosion de l'Apocalypse"] = {
246599,
246629,
246634,
251911,
},
["Entropic Mine Radius Cosmetic"] = {
246601,
},
["Disparation du squelette"] = {
246622,
},
["Ping Rune - Despawn"] = {
246627,
},
["Cancel All Auras"] = {
246628,
353819,
},
["Nous sommes encore attaqués !"] = {
246635,
246636,
246637,
248753,
248754,
},
["Field Evaluation - Abandon"] = {
246639,
},
["Salles Infinies"] = {
246640,
247796,
},
["Sombre éclat"] = {
246641,
246653,
254618,
254619,
419936,
},
["Tout en bas"] = {
246642,
},
["Void Tear Visual"] = {
246643,
},
["Passe du prisonnier"] = {
246644,
},
["Empire sephrak"] = {
246647,
},
["Orbe titanesque"] = {
246648,
},
["Aura de durée du scénario de Chromie"] = {
246650,
},
["Explosion titanesque"] = {
246656,
},
["Déflagration d’annihilation"] = {
246666,
303206,
},
["Vide étreignant"] = {
246669,
246672,
246673,
246684,
},
["Teleport Players to Argus Vindicaar on Abandon"] = {
246683,
},
["Porte une citrouille"] = {
246693,
},
["Explosion de saurolisque"] = {
246694,
},
["Summon Mobile Area Trigger (R to L)"] = {
246695,
},
["Caster Revamp - Cast Race"] = {
246696,
},
["Marque neutralisante"] = {
246697,
},
["Porte des carottes"] = {
246699,
},
["Laser Field - Area Trigger Visual"] = {
246700,
},
["Porte des navets"] = {
246703,
},
["Invocation d'un bouclier de Lumière"] = {
246709,
248515,
},
["Breuvage sacrément corsé"] = {
246710,
},
["Propulseur de Cora"] = {
246712,
246716,
247445,
},
["Jaillissement aile-des-dunes"] = {
246713,
},
["Summon Mobile Area Trigger (L to R)"] = {
246718,
},
["Blast Off! DNT"] = {
246720,
},
["Summon Mobile Area Trigger (F to B)"] = {
246721,
},
["Roquettes explosives"] = {
246722,
246723,
},
["Sinistres gargouillis"] = {
246725,
},
["Retour de propulseur"] = {
246727,
255387,
},
["Summon Mobile Area Trigger (B to F)"] = {
246728,
},
["Remède à la gueule de bois"] = {
246730,
},
["Item - Shaman T20 Restoration 2P Bonus Dummy Crit Marker"] = {
246733,
},
["Collecte de l’artéfact"] = {
246734,
},
["Roi Rastakhan"] = {
246736,
246737,
},
["Porte de la viande de yack"] = {
246738,
291074,
},
["Transport d’eau"] = {
246740,
},
["South Rocks Phase"] = {
246741,
},
["North Rocks Phase"] = {
246742,
},
["East Rocks Phase"] = {
246743,
},
["West Rocks Phase"] = {
246744,
},
["Bombe diabolique"] = {
246746,
246754,
246779,
248214,
},
["Essence stabilisée"] = {
246747,
},
["Survoltage critique"] = {
246749,
},
["Angoisse transperçante"] = {
246751,
},
["Boule mortelle arcanique"] = {
246752,
},
["Tranchant de l'oubli"] = {
246765,
},
["Adrénaline à fond"] = {
246766,
},
["Debout, Rastakhan"] = {
246768,
246781,
246782,
},
["Pluie spirituelle"] = {
246771,
},
["Esprit du chaos"] = {
246774,
},
["Orbe de déviation"] = {
246775,
},
["Petite explosion sanglante"] = {
246777,
246838,
258108,
},
["Ping Start Rune"] = {
246778,
},
["Danse des coureurs en ligne droite"] = {
246780,
},
["Désactivation des protections"] = {
246783,
},
["Neige légère"] = {
246784,
281429,
},
["Door Visual"] = {
246786,
332242,
333058,
},
["Cosmétique - mouches"] = {
246790,
},
["Forte neige"] = {
246791,
},
["Pluie fine"] = {
246794,
},
["Averse de cendres"] = {
246796,
},
["Tapis de cendres"] = {
246797,
},
["Item - Warrior T20 Arms 2P Bonus Target Finder"] = {
246799,
},
["Position"] = {
246803,
370621,
},
["Lancer de sphère"] = {
246809,
363403,
},
["Jonglage avec sphère (autre, lent)"] = {
246810,
},
["Jonglage avec sphère (autre, moyen)"] = {
246811,
},
["Jonglage avec sphère (autre, rapide)"] = {
246812,
},
["Lancer de sphère (Ombre), rapide"] = {
246813,
},
["Lancer de sphère (Ombre), moyen"] = {
246814,
},
["Lancer de sphère (Ombre), lent"] = {
246815,
},
["Lancer de sphère (Ombre), soi-même"] = {
246816,
},
["Jonglage avec sphère (soi-même)"] = {
246817,
},
["Insignes distordus dans le temps"] = {
246818,
},
["Réputation auprès de Chromie"] = {
246819,
246827,
246828,
},
["Scene: Out Like Flynn Jailbreak"] = {
246821,
},
["Jonglage avec sphère (attraper)"] = {
246823,
},
["Warfronts Prototype - Troops Spawner"] = {
246825,
},
["Crocs du Vol de bronze"] = {
246830,
},
["Cuir du Vol de bronze"] = {
246831,
},
["Ailes du Vol de bronze"] = {
246832,
},
["Faveur du Vol de bronze"] = {
246835,
},
["Sauvetage de prêtre"] = {
246842,
},
["Noyade agitée"] = {
246844,
},
["Capture de la position"] = {
246845,
246979,
246986,
246993,
247010,
},
["Destruction de diversion"] = {
246848,
247159,
},
["Move Alleria Area Trigger"] = {
246858,
},
["Projectile de vague de faille"] = {
246859,
246860,
246861,
1262304,
1266430,
},
["Danse des coureurs en ligne droite (main gauche)"] = {
246862,
},
["Coureurs en ligne droite (main gauche)"] = {
246864,
},
["Réanimation…"] = {
246868,
246877,
},
["Juggle Sphere (Missed, Explosion Visual)"] = {
246873,
},
["Émergence d’un esprit tourmenté"] = {
246875,
},
["Saprish Calls in Reinforcements 01"] = {
246876,
},
["Saprish Calls in Reinforcements 02"] = {
246878,
},
["Saprish Calls in Reinforcements 03"] = {
246879,
},
["Saprish apparaît"] = {
246880,
},
["Défi mental"] = {
246882,
},
["Explosion de mur de glace"] = {
246883,
},
["Legion Ship - Large"] = {
246885,
},
["Faille chaotique"] = {
246887,
246898,
302256,
350394,
},
["Trigger Nearby Rounds"] = {
246894,
},
["Boulets explosifs de dévastateur"] = {
246895,
},
["Activation des projecteurs"] = {
246899,
},
["Sombre déluge"] = {
246900,
},
["Create Ground Target"] = {
246901,
},
["Lien ancien"] = {
246902,
},
["Déchirement ardent"] = {
246904,
289355,
},
["Channel Spotlight Ground Target"] = {
246905,
},
["Inside Rift Boundary"] = {
246906,
},
["Maudit"] = {
246908,
246932,
247182,
248423,
248917,
258625,
262911,
278677,
288023,
341767,
341770,
},
["Lien : Xoroth"] = {
246911,
},
["Hache calcifiée"] = {
246912,
246914,
},
["Vide phasé"] = {
246913,
},
["Fade to Black - 2 Seconds - Client Scene"] = {
246915,
},
["Lien rompu"] = {
246916,
246927,
246930,
},
["Décimation détraquée"] = {
246919,
246920,
},
["Kevin's Test Spell"] = {
246921,
},
["Confinement du Vide"] = {
246922,
},
["5/5 à chaque œil"] = {
246924,
},
["Lien : Rancora"] = {
246925,
},
["Lien : Nathreza"] = {
246929,
},
["Maintien d’invocation : évasion avec Flynn"] = {
246931,
},
["Invocation de Flynn gardien"] = {
246933,
255486,
},
["Open Lock - Current Target"] = {
246934,
280003,
},
["Téléportation vers l’entrée arrière de Neltharion"] = {
246936,
},
["Téléportation entrée arrière de Neltharion"] = {
246937,
},
["Wave Event - Upper Nether Gate"] = {
246953,
},
["Wave Event - Lower Nether Gate"] = {
246954,
},
["Wave Event - Lower Void Breach"] = {
246955,
},
["Wave Event - Upper Void Breach"] = {
246956,
},
["Wave Event - Ruined Overlook"] = {
246957,
},
["Wave Event - Template Foundation"] = {
246958,
},
["Hâte effroyable"] = {
246962,
},
["Viles épines"] = {
246966,
247008,
},
["Urok dévore"] = {
246967,
},
["Glyphe d'éclats flottants"] = {
246972,
246984,
},
["Jugement du Sacré"] = {
246973,
253806,
},
["Glyphe d'éclats de braise"] = {
246975,
246982,
},
["Warn the Tribes Kill Credit"] = {
246977,
},
["Téléportation du dragon du temps"] = {
246980,
},
["Éclats de braise"] = {
246981,
},
["Éclats flottants"] = {
246983,
},
["Blessures gangrenées"] = {
246989,
},
["Larry Test Shake"] = {
246991,
},
["Impact ravageur"] = {
246994,
},
["Maître des goules"] = {
246995,
},
["Glyphe d'éclats touchés par la magie gangrenée"] = {
246997,
246999,
},
["Éclats touchés par la magie gangrenée"] = {
246998,
},
["Summon TEST"] = {
247000,
},
["Course de relais !"] = {
247005,
},
["Caster Revamp - Cast Shaman"] = {
247011,
},
["Caster Revamp - Cast Mage"] = {
247013,
},
["Caster Revamp - Cast Druid"] = {
247015,
},
["Caster Revamp - Cast Priest"] = {
247016,
},
["Boîte à souvenirs"] = {
247020,
247021,
247022,
247023,
247024,
247025,
},
["Caster Revamp - Cast Priest Forward"] = {
247029,
},
["Aura de phase"] = {
247030,
},
["Accept TH"] = {
247035,
247132,
249010,
249018,
249022,
249025,
249026,
249028,
249030,
249034,
249036,
249038,
249040,
249042,
249988,
250125,
253449,
253451,
253453,
253456,
253458,
253460,
253462,
253464,
253466,
253468,
253470,
253472,
253474,
253476,
253478,
253480,
253482,
253484,
253486,
253488,
253490,
253492,
263566,
263660,
263752,
263797,
264273,
264283,
264393,
265158,
265325,
265340,
265425,
265604,
266046,
267121,
268921,
269080,
269577,
270181,
270204,
270249,
270251,
270257,
270260,
270262,
270550,
270552,
270554,
270556,
286003,
},
["Complete TH"] = {
247036,
247134,
249011,
249019,
249023,
249024,
249027,
249029,
249031,
249033,
249035,
249037,
249039,
249041,
249043,
250126,
253450,
253452,
253454,
253455,
253457,
253459,
253461,
253463,
253465,
253467,
253469,
253471,
253473,
253475,
253477,
253479,
253481,
253483,
253485,
253487,
253489,
253491,
263567,
263661,
263754,
263826,
264274,
264284,
264395,
265159,
265328,
265343,
265426,
265607,
266048,
268922,
269082,
269578,
270182,
270206,
270250,
270252,
270259,
270261,
270263,
270551,
270553,
270555,
270558,
},
["Caster Revamp - Cast Warlock"] = {
247037,
},
["Frénésie démente"] = {
247038,
},
["Familier de Givre"] = {
247042,
257933,
},
["Interaction avec le bateau d’évasion"] = {
247045,
},
["Ghost State V2 (Purple)"] = {
247046,
},
["Éclat d'âme"] = {
247054,
},
["Armement de la bombe"] = {
247056,
},
["Reverse Cast Threat"] = {
247058,
},
["Balise de soufre"] = {
247063,
},
["Entrer dans la faille"] = {
247069,
313923,
},
["Échelle : 50%"] = {
247070,
},
["Ramassez-moi !"] = {
247072,
247080,
},
["Entaille de flammes surpuissante"] = {
247079,
255058,
},
["Lancer de Gobelin"] = {
247081,
},
["Chromie - Player Periodic Aura"] = {
247086,
},
["Dragon Crash Passive"] = {
247089,
247090,
},
["Catalysé"] = {
247091,
},
["Accelerated Aggression Passive"] = {
247092,
},
["Dragon's Determination Passive"] = {
247093,
},
["Fortuité"] = {
247094,
247689,
},
["Téléportation depuis la faille"] = {
247095,
247203,
247234,
},
["Rapid Recovery Passive"] = {
247096,
247097,
},
["Chrono Charisma Passive"] = {
247099,
},
["Insight Passive"] = {
247101,
},
["Time Stop Passive"] = {
247102,
247103,
},
["Acceleration Passive"] = {
247104,
247105,
},
["Manipulate Time Passive"] = {
247107,
},
["Vélocité infinie"] = {
247108,
247110,
},
["Invocation de viande de yack"] = {
247109,
},
["Blessing of the Bronze Dragonflight Passive"] = {
247111,
},
["Lance de mort"] = {
247119,
},
["Marmotte sournoise"] = {
247123,
},
["Manipulation du temps"] = {
247128,
387807,
},
["Ravitaillement d'Azeroth"] = {
247129,
},
["Create Crystal + Kill Credit"] = {
247137,
},
["Hachette sombre"] = {
247138,
},
["Communion effectuée"] = {
247139,
},
["Tout premier éclat de temps terminé"] = {
247144,
},
["Révéler l’âme"] = {
247148,
},
["Ambient Scene - Frog Lair"] = {
247150,
},
["Obtenir la clé"] = {
247151,
},
["Obtenir la balise"] = {
247152,
},
["Obtenir la pierre de lune"] = {
247153,
},
["Obtenir les documents"] = {
247154,
},
["Brûler le drapeau"] = {
247156,
},
["Jobber Kill Credit"] = {
247160,
},
["Anchoring Crystal Kill Credit"] = {
247161,
},
["Dissolution de cadavre"] = {
247163,
},
["Rift Closing Conversation"] = {
247164,
},
["Exit Camera Shake Periodic"] = {
247165,
247166,
},
["Cosmetic Rift Closing Missile"] = {
247168,
},
["Spotlight Ground Bunny"] = {
247170,
},
["Marteau placé"] = {
247171,
},
["Larmes placées"] = {
247172,
},
["Pierre des marées placée"] = {
247173,
},
["Tenir des ustensiles"] = {
247184,
247185,
},
["8.0 Blowdart Anim Replacement"] = {
247187,
},
["Shalamayne en héritage"] = {
247188,
},
["L'attaque de Kil'jaeden"] = {
247190,
},
["De l'art de la survie en Kalimdor"] = {
247191,
},
["L'ouverture de la tombe"] = {
247192,
},
["Potion de croissance monstrueuse"] = {
247193,
},
["L'affrontement du Trompeur"] = {
247194,
},
["Sortie d’Hanzabu"] = {
247199,
},
["Sortie d’Hanzabu - Suppression"] = {
247200,
},
["Surcharge de piège"] = {
247206,
},
["Aimed Shot"] = {
247208,
},
["Visite de Kalimdor aux côtés de la Terre-Mère"] = {
247212,
},
["Blood Troll Army Scene"] = {
247216,
},
["Frappe rageuse"] = {
247218,
1251714,
},
["Masque Mâchoire pendante de Sang-lié"] = {
247219,
},
["Masque Iroquois de Sang-lié"] = {
247220,
},
["Masque Romero de Sang-lié"] = {
247221,
},
["Masque Ruche électrique de Sang-lié"] = {
247222,
},
["Masque Sourire sinistre de Sang-lié"] = {
247223,
},
["Masque Blessures amères de Sang-lié"] = {
247224,
},
["Masque de Devlynn Styx"] = {
247225,
},
["Vide mental"] = {
247226,
},
["La campagne d'Azeroth"] = {
247227,
},
["Getaway Boat Conversation 01"] = {
247230,
},
["Vaisseau de reconnaissance de la Légion"] = {
247233,
250380,
},
["Repéré par la Légion"] = {
247235,
},
["Invocation de haut fait"] = {
247238,
},
["Bête féroce : Grenouille"] = {
247242,
},
["Près du camp"] = {
247243,
247906,
},
["Kate's test spell"] = {
247248,
},
["Point de pression"] = {
247255,
278577,
337482,
393053,
},
["Fioles instables"] = {
247257,
247283,
247307,
},
["Couverture d'éclosion d'œuf mythique"] = {
247258,
},
["Invocation…"] = {
247259,
},
["[DNT] Reverse Cast Ride Seat 1 (Mutumba)"] = {
247263,
},
["Au boulot"] = {
247266,
247296,
247298,
247300,
248389,
248392,
248394,
248707,
248711,
248718,
256100,
257504,
259061,
},
["Pas"] = {
247268,
248454,
322703,
348309,
398149,
1220994,
1231458,
1247949,
1248469,
1249458,
1329899,
},
["Scene: Out Like Flynn Getaway Boat"] = {
247271,
},
["Getaway Boat Conversation 02"] = {
247275,
},
["Miniboss Kill Credit"] = {
247278,
},
["Warn Players of Missed Unchecked Rage"] = {
247281,
},
["Invocation de Turalyon"] = {
247282,
},
["Balayage d’embusqué"] = {
247284,
},
["Maintien d'invocation"] = {
247287,
},
["Cabrer"] = {
247291,
},
["Visuel d’invocation de Kimbul"] = {
247293,
247304,
},
["Crâne couvert de vase"] = {
247294,
},
["Couteau couvert de vase"] = {
247301,
},
["Os couvert de vase"] = {
247302,
},
["Mojo antique"] = {
247309,
},
["Visuel d’invocation de Vunanju"] = {
247311,
},
["Kill Credit Search Arcatraz"] = {
247313,
},
["Absorb Avoidable Damage"] = {
247317,
},
["Orbe rouge"] = {
247321,
},
["Orbe bleu"] = {
247322,
},
["Orbe jaune"] = {
247323,
},
["Orbe violet"] = {
247324,
},
["Orbe vert"] = {
247326,
},
["Petit galop"] = {
247327,
248455,
},
["Bêtes maudites"] = {
247328,
},
["Invocation d'un ur'zul"] = {
247329,
247374,
252303,
252458,
},
["Rune bleue"] = {
247331,
},
["Rune rouge"] = {
247333,
},
["Rune jaune"] = {
247334,
},
["Rune violette"] = {
247335,
},
["Rune verte"] = {
247336,
},
["Red Orb Phase"] = {
247338,
},
["Blue Orb Phase"] = {
247339,
},
["Green Orb Phase"] = {
247340,
},
["Purple Orb Phase"] = {
247341,
},
["Yellow Orb Phase"] = {
247342,
},
["Red Rune Phase"] = {
247343,
},
["Blue Rune Phase"] = {
247344,
},
["Green Rune Phase"] = {
247345,
},
["Purple Rune Phase"] = {
247346,
},
["Yellow Rune Phase"] = {
247347,
},
["Téléportation vers la salle finale"] = {
247348,
},
["Main Room North"] = {
247350,
},
["Main Room South"] = {
247351,
},
["Main Room East"] = {
247352,
},
["Main Room West"] = {
247353,
},
["Battre les tambours"] = {
247356,
247359,
247538,
247562,
},
["Déclenchement de l'éclat de temps"] = {
247357,
247364,
247365,
247366,
},
["Téléportation : conservatorium des Arcanes"] = {
247363,
},
["Grenade à impulsion"] = {
247373,
247375,
247376,
247381,
247386,
247388,
247397,
247668,
247681,
248223,
250002,
},
["Sceller la porte de stase"] = {
247377,
},
["Explosion statique"] = {
247378,
},
["Halètement soporifique"] = {
247379,
247382,
247389,
},
["Couvert de tiques de l’effroi"] = {
247383,
},
["Send Event: Meet Velen Complete"] = {
247385,
},
["Grenade à impulsion surpuissante"] = {
247390,
247398,
247400,
248068,
248154,
248155,
248156,
250006,
250007,
250009,
},
["Permanent Feign Death (Submerged Anim)"] = {
247399,
},
["Présence de brûlure"] = {
247401,
247411,
},
["Cauchemar lucide"] = {
247402,
},
["Show Chronoportals POI"] = {
247405,
},
["Hyjal terminé"] = {
247406,
},
["Stratholme terminé"] = {
247407,
},
["Puits d'éternité terminé"] = {
247408,
},
["Enlever l'insigne"] = {
247422,
},
["Citadelle"] = {
247434,
},
["Bateau de Randall"] = {
247435,
},
["Haut-le-coeur"] = {
247441,
},
["Apparition grotesque"] = {
247443,
247447,
247497,
247498,
247499,
},
["Bobine active"] = {
247446,
},
["Dirigeable de Sombrelune"] = {
247448,
},
["Singe mineur"] = {
247452,
},
["Casquette de capitaine"] = {
247462,
},
["[DNT] Summon Frog Loa for Death Ritual"] = {
247470,
},
["Vol de chapeau"] = {
247471,
},
["Chapeau de marin"] = {
247472,
},
["Rat fouisseur"] = {
247474,
},
["Retour aux grenouilles"] = {
247475,
247478,
247482,
},
["Terminé"] = {
247476,
287862,
417182,
1290785,
1290786,
1298544,
1299083,
},
["Xénédar"] = {
247479,
},
["Bousculade"] = {
247481,
474389,
},
["Infusion œil-du-tigre"] = {
247483,
248643,
248646,
248689,
1261703,
1261724,
1261844,
1261849,
},
["7.0 Dungeon - Seat of the Triumverate - Bonus Roll Loot - Boss 01"] = {
247484,
},
["7.0 Dungeon - Seat of the Triumverate - Bonus Roll Loot - Boss 02"] = {
247485,
},
["7.0 Dungeon - Seat of the Triumverate - Bonus Roll Loot - Boss 03"] = {
247486,
},
["7.0 Dungeon - Seat of the Triumverate - Bonus Roll Loot - Boss 04"] = {
247487,
},
["7.0 Dungeon - Seat of the Triumverate - Bonus Roll Prompt - Boss 01"] = {
247488,
},
["7.0 Dungeon - Seat of the Triumverate - Bonus Roll Prompt - Boss 02"] = {
247489,
},
["7.0 Dungeon - Seat of the Triumverate - Bonus Roll Prompt - Boss 03"] = {
247490,
},
["7.0 Dungeon - Seat of the Triumverate - Bonus Roll Prompt - Boss 04"] = {
247491,
},
["Ensemencement"] = {
247495,
247577,
259857,
259859,
259861,
337577,
340814,
341124,
345428,
345433,
345684,
},
["Annuler la menace"] = {
247500,
248097,
267725,
395114,
},
["Menace fugace"] = {
247501,
247504,
},
["Placer l’encens"] = {
247502,
261418,
267184,
355202,
400696,
},
["Ame de l'archidruide"] = {
247503,
247505,
247506,
247507,
247508,
},
["Installation du mortier"] = {
247514,
265884,
},
["Femme fatale"] = {
247517,
},
["Ame du seigneur de la mort"] = {
247518,
247523,
247524,
247525,
},
["Faire des bonds"] = {
247519,
},
["Ame du tueur"] = {
247520,
247521,
247786,
},
["Livre d'invocation"] = {
247522,
},
["Dump Auras Lite"] = {
247527,
},
["Invocation de Taelia gardienne"] = {
247528,
265766,
277352,
},
["Ame du maître chasseur"] = {
247529,
247530,
247531,
247533,
},
["Maintien d’invocation : visite de la ville avec Taelia"] = {
247532,
},
["Battre les tambours - Battement de tambour"] = {
247539,
},
["Elfe du Vide"] = {
247541,
},
["Écorce entravante"] = {
247543,
},
["Vision de Rastakhan"] = {
247545,
},
["Charme captivant"] = {
247549,
247551,
},
["Bombe de sommeil"] = {
247552,
254244,
255029,
257196,
},
["Ame de l'archimage"] = {
247553,
247554,
247555,
247556,
},
["Ame du grand maître"] = {
247558,
247559,
247560,
247561,
},
["Gaz de léthargie"] = {
247565,
},
["Ame du généralissime"] = {
247566,
247578,
247579,
247580,
},
["Activation des totems"] = {
247581,
247789,
247790,
},
["Hub Tour Conversation 01"] = {
247583,
},
["Graines du chaos"] = {
247585,
247586,
247588,
247589,
247592,
},
["Holy Word: Chastise"] = {
247587,
},
["Ame du grand prêtre"] = {
247591,
247593,
247594,
247595,
},
["Ame du long-voyant"] = {
247598,
247600,
247601,
247602,
},
["Ame du seigneur du Néant"] = {
247603,
247605,
247607,
247608,
},
["Chercher des mineurs"] = {
247606,
},
["Ame du seigneur de bataille"] = {
247610,
247611,
247612,
247618,
},
["Rune de Vantus : Antorus, le Trône ardent"] = {
247614,
247615,
247616,
247617,
},
["Élixir lumine-sang"] = {
247619,
247620,
247622,
247625,
252258,
},
["Debug Wave Portal Teleport"] = {
247626,
},
["Ensemble : atours de chronovoyant"] = {
247627,
},
["Ensemble : habits marqués par la faille"] = {
247628,
},
["Ensemble : armure en mailles de sentinelle d’époques"] = {
247629,
},
["Ensemble : armure en plaques de garde temporel"] = {
247630,
},
["Champ de mort"] = {
247632,
247635,
},
["Eredar Spirit Death State (Large)"] = {
247636,
},
["Objectif atteint : quai du bac"] = {
247639,
},
["Déguisement corsandre"] = {
247642,
247648,
266248,
266466,
},
["Faille volatile"] = {
247643,
},
["Ombre d’Azeroth"] = {
247647,
},
["Soumettre et capturer"] = {
247651,
},
["Hub Tour Conversation 02"] = {
247652,
},
["Force létale"] = {
247653,
355479,
355480,
355487,
},
["Créer un portail de la Légion"] = {
247654,
},
["Hub Tour Conversation 03"] = {
247655,
},
["Cannibalisme de Troll de sang"] = {
247656,
},
["General Trigger 1 to Spider"] = {
247660,
},
["Charred Boulder Spawn"] = {
247661,
},
["Hub Tour Conversation 00"] = {
247663,
},
["Jouer une chanson"] = {
247666,
308656,
},
["Terminer la chanson"] = {
247667,
},
["Conversation pendant la visite de la ville - Bac"] = {
247669,
},
["Création d'une faille infructueuse"] = {
247670,
},
["Rift Completion Tracking"] = {
247671,
},
["Amélioration d'une faille infructueuse"] = {
247672,
},
["Aura de rétorsion"] = {
247675,
},
["Complainte fatale"] = {
247678,
283127,
283129,
286919,
286920,
286947,
287101,
287102,
},
["Troll de sang en train de manger un os"] = {
247682,
},
["Larmes des Naaru"] = {
247686,
247688,
247690,
247691,
},
["Continuum du souvenir"] = {
247692,
247693,
},
["Pierre d'alchimiste astrale"] = {
247694,
247695,
247696,
247697,
},
["Transmutation primordiale : sargerite"] = {
247701,
},
["Fers de la foi"] = {
247702,
247730,
},
["Explosions chargées"] = {
247704,
247707,
247711,
247716,
247727,
248254,
248968,
257197,
},
["Par-dessus l’épaule"] = {
247705,
273994,
},
["Client Scene"] = {
247706,
250914,
255921,
255979,
257835,
260407,
262196,
265706,
268649,
268650,
268732,
271136,
271528,
271529,
274083,
274084,
278754,
279529,
281026,
281694,
281963,
290404,
292173,
398147,
398148,
},
["Canalisation de cristal"] = {
247709,
433729,
},
["Cuirasse en empyrium"] = {
247710,
247713,
247714,
248870,
},
["Crystal State"] = {
247715,
},
["Mules à gravité réduite"] = {
247717,
247732,
},
["Mules à gravité réduite - Saut"] = {
247719,
247720,
247721,
247722,
247723,
247724,
247725,
247726,
247728,
247729,
},
["Aura des dévots"] = {
247735,
},
["Bénédiction des dévots"] = {
247736,
},
["Création d'un attrape-cauchemar"] = {
247738,
},
["Alterac Valley Mob Scaling Aura"] = {
247743,
307483,
},
["Générateur de tunnel spatiotemporel : Argus"] = {
247744,
},
["Arrive in Andorhal Conversation B"] = {
247747,
},
["Objectif atteint : dépôt"] = {
247748,
},
["Conversation pendant la visite de la ville - Dépôt"] = {
247749,
},
["Couronne cosmique en empyrium"] = {
247751,
247754,
247755,
},
["Objectif atteint : maître de vol"] = {
247752,
},
["Conversation pendant la visite de la ville - Maître de vol"] = {
247753,
},
["Couronne profonde en empyrium"] = {
247756,
247757,
247758,
},
["Concourir pour Gnomeregan"] = {
247759,
247768,
},
["Prospection de masse d'empyrium"] = {
247761,
},
["Couronne élémentaire en empyrium"] = {
247762,
247763,
247764,
},
["Couronne des Titans en empyrium"] = {
247765,
247766,
247767,
},
["Charisme temporel"] = {
247769,
247770,
},
["Chemirine profonde mortelle"] = {
247771,
},
["Lumisphène rapide"] = {
247772,
},
["Argulite magistrale"] = {
247773,
},
["Labradorite polyvalente"] = {
247774,
},
["Ether rémanent"] = {
247788,
},
["Lâcher de diablosaure"] = {
247794,
},
["Discussion grenouille 1"] = {
247797,
},
["Absorb Avoidable Damage (Raid)"] = {
247798,
},
["Cancel Absorb Avoidable Damage (Raid)"] = {
247799,
},
["Garde-épaules démoniques"] = {
247800,
247801,
247802,
},
["Spallières démoniques"] = {
247803,
247804,
247805,
},
["Discussion grenouille 2"] = {
247806,
},
["Braies en tisse-lumière"] = {
247807,
247808,
247809,
},
["Discussion grenouille terminée"] = {
247810,
},
["Shoak poignardé"] = {
247811,
},
["Astralée"] = {
247812,
247813,
247814,
247827,
},
["Technique d'herboristerie : Astralée (rang 1)"] = {
247815,
},
["Technique d'herboristerie : Astralée (rang 2)"] = {
247817,
},
["Technique d'herboristerie : Astralée (rang 3)"] = {
247818,
},
["Acclamations de la foule"] = {
247821,
1279763,
1279764,
1279768,
1279769,
},
["Objectif atteint : entrer dans la taverne"] = {
247828,
},
["Invocation d'un gardien de faille supérieure"] = {
247831,
},
["Astral Glory - Heal Effect"] = {
247833,
},
["Lié au Vide"] = {
247835,
434402,
440456,
},
["Argus Dungeon Portal Visual"] = {
247840,
},
["Cuir démonique"] = {
247842,
247843,
247844,
},
["Technique de dépeçage : cuir démonique (rang 1)"] = {
247845,
},
["Technique de dépeçage : cuir démonique (rang 2)"] = {
247846,
},
["Technique de dépeçage : cuir démonique (rang 3)"] = {
247847,
},
["Gisement d'empyrium"] = {
247848,
247849,
247850,
},
["Veine d'empyrium"] = {
247851,
247852,
247853,
},
["Technique de minage : gisement d'empyrium"] = {
247854,
247855,
247856,
},
["Technique de minage : veine d'empyrium"] = {
247857,
247858,
247859,
},
["Warrior Skyjumped"] = {
247860,
},
["Broyage de masse d'astralées"] = {
247861,
},
["Recette : Broyage de masse d'astralées"] = {
247862,
},
["Cosmetic Blood Channel"] = {
247863,
},
["Torture sanglante"] = {
247864,
},
["Paramètre le % de points de vie (ignorer les points) (pas de régénération)"] = {
247866,
},
["Check for Unbound Rifts/Cast Dark Torrent"] = {
247870,
},
["Examen…"] = {
247874,
251293,
263729,
303574,
305512,
305516,
305667,
310140,
371783,
429832,
463465,
},
["Assembler une recette de cuisine"] = {
247875,
},
["Piège à crabes"] = {
247876,
247882,
394272,
},
["Tarissement du Vide"] = {
247878,
},
["Renforcement de familier"] = {
247879,
},
["Point de capture"] = {
247883,
247884,
},
["Téléportation vers le sanctuaire draconique Obsidien"] = {
247885,
},
["Téléportation vers le sanctuaire draconique Azur"] = {
247887,
},
["Téléportation vers le sanctuaire draconique Émeraude"] = {
247889,
},
["Danse des brumes"] = {
247891,
},
["Conversation pendant la visite de la ville - Auberge"] = {
247894,
},
["Invocation de Kaja"] = {
247900,
256629,
258379,
},
["Explosion fumante"] = {
247901,
247908,
},
["Invocation de vides déclinants"] = {
247909,
},
["Islands Health And Damage Increase"] = {
247910,
},
["Invocateur de bouclier"] = {
247919,
},
["Lura Phase Picker"] = {
247920,
},
["Explosion de shrapnel"] = {
247923,
247927,
247929,
247932,
247939,
247944,
247949,
251223,
251224,
255641,
268222,
268223,
268224,
273778,
465089,
},
["Météores de gangréclats"] = {
247925,
},
["Projections ombreuses"] = {
247930,
},
["Play Scene - Goroth Intro"] = {
247931,
},
["Destinations aventureuses de Kalimdor"] = {
247933,
},
["Guide de voyage des royaumes de l'Est"] = {
247936,
},
["Scène d’extermination du Vide"] = {
247942,
},
["Choc d'affliction"] = {
247948,
},
["Téléportation de faille"] = {
247950,
247951,
250466,
251190,
251210,
251213,
251215,
251222,
251226,
251594,
251595,
251674,
251675,
251676,
251677,
251678,
255190,
255214,
255215,
255216,
255217,
255218,
},
["Cannibalisme de Jal’aya"] = {
247952,
},
["Câble de détonation"] = {
247955,
247962,
248237,
},
["Accepter"] = {
247958,
253289,
287861,
290380,
290381,
290383,
290385,
290387,
290389,
306519,
395768,
395773,
395775,
395776,
395777,
395778,
395779,
395780,
397890,
397894,
397902,
397905,
424007,
424011,
424017,
424021,
},
["Lightforged Dissolve In"] = {
247963,
},
["Attirer objet"] = {
247965,
},
["Q47601 - Newt maintain"] = {
247968,
},
["Ping de zone"] = {
247972,
253944,
254142,
254145,
256030,
256601,
},
["Annulation d’invocation"] = {
247973,
247974,
247975,
247976,
247977,
},
["Choix : Taurens de Haut-Roc"] = {
247978,
},
["Choix : Sacrenuit"] = {
247980,
},
["Conversation : Randall se déplace"] = {
247981,
},
["Choisir un allié"] = {
247982,
251726,
},
["Kill Credit: Warguard Rakera"] = {
247986,
248498,
},
["Départ de la balise sancteforge"] = {
247987,
},
["Au pied, cochon !"] = {
247991,
},
["Sautoir enveloppé de mana"] = {
248012,
},
["Chaîne de mana clinquante"] = {
248013,
},
["Chaîne d'angoisse manaforgée"] = {
248014,
},
["Tresse de mana élégante"] = {
248015,
},
["Médaillon des souvenirs magiques"] = {
248016,
},
["Chronomètre subtil"] = {
248017,
},
["Carte managraphique"] = {
248018,
},
["Chromie - Laisse/Téléporteur"] = {
248024,
},
["Invocation d'un proto-dragonnet de bronze"] = {
248025,
},
["Expert des sphères verdoyantes"] = {
248026,
},
["Coeur fumant"] = {
248029,
},
["Chant du caméléon"] = {
248034,
},
["Porte vers Nulle part"] = {
248035,
},
["Feu dans les profondeurs"] = {
248036,
},
["Souffle intérieur"] = {
248037,
},
["Aura d’esprit tortaka"] = {
248038,
},
["Rayon d’esprit"] = {
248039,
248041,
248042,
248043,
283417,
1304586,
},
["Dernier souffle de Brune d'Orage"] = {
248044,
},
["Protocole de purge"] = {
248048,
248061,
258020,
258021,
259493,
350534,
352538,
354742,
456948,
456952,
456956,
456986,
},
["Scission d'essence"] = {
248049,
248232,
},
["War-Adept Essence Visual"] = {
248052,
},
["Carapace ignée"] = {
248053,
453493,
},
["Bénédiction de Pa’ku"] = {
248054,
259241,
260072,
},
["Avancée des ténèbres"] = {
248055,
248057,
248059,
248060,
254598,
254600,
},
["8.0 Wheelbarrow New Anim (Vehicle)"] = {
248056,
},
["Pistolet de Flynn"] = {
248062,
248082,
248115,
274574,
420178,
420187,
},
["Bénédiction de Torcali"] = {
248063,
295286,
},
["Rifts Exit Point Storage"] = {
248064,
},
["Corruption de l’écorcheur d’âmes"] = {
248066,
},
["Frappe imposante"] = {
248067,
248071,
254601,
},
["Explosion de shrapnel surpuissante"] = {
248070,
248076,
248077,
248079,
248080,
248094,
248309,
},
["Théorie du chaos"] = {
248072,
337551,
389687,
390195,
},
["Étreinte de l’oubli"] = {
248074,
},
["Désactiver le passage du cœur"] = {
248078,
},
["Coiffure de béhémoth"] = {
248081,
},
["Fourche-langue"] = {
248084,
248085,
},
["Bénédiction de Gonk"] = {
248086,
},
["Célérité des Coursevent"] = {
248087,
248088,
281297,
},
["Cape du prédateur invisible"] = {
248089,
248212,
},
["Visuel de tonneau"] = {
248090,
},
["Roi des Fosses"] = {
248092,
},
["Invocation du Néant"] = {
248093,
},
["Invocation d'un lieutenant en mêlée"] = {
248095,
},
["Invocation d'un lieutenant lanceur de sorts"] = {
248096,
},
["Barrage des Arcanes peut projeter un orbe arcanique"] = {
248098,
},
["Noyau infernal contenu"] = {
248099,
248146,
},
["Fragments brisés de Sindragosa"] = {
248100,
248176,
},
["Le vent souffle"] = {
248101,
281452,
},
["Piliers de lumière intérieure"] = {
248102,
281291,
},
["Expurgation de l’inquisiteur écarlate"] = {
248103,
248289,
},
["Vaillance de la Horde"] = {
248104,
},
["La couronne vacante"] = {
248106,
248201,
281492,
},
["La malédiction des sans-repos"] = {
248107,
281493,
},
["Send Event Delay"] = {
248108,
},
["Le premier des morts"] = {
248110,
248210,
},
["Mande-foudre de l’Ascension"] = {
248111,
},
["Le maître moissonneur"] = {
248113,
},
["Miroirs de sang d’Ararat"] = {
248117,
},
["L’œil du grand ouragan"] = {
248118,
},
["Hurleurs de mort"] = {
248119,
},
["Berserkers valarjar"] = {
248120,
},
["Rituel : dissipation"] = {
248123,
248125,
},
["Sacrifice de Loa"] = {
248124,
},
["Protégé par une rune"] = {
248127,
},
["Vestige assombri"] = {
248128,
248129,
248130,
1262060,
1262097,
},
["ANIM TEST"] = {
248131,
248991,
248992,
248993,
},
["Stir Anim Test"] = {
248132,
},
["Déflagration stygienne"] = {
248133,
331689,
356204,
356205,
356206,
356207,
},
["Entraves de Rezan"] = {
248134,
248135,
},
["Invocation de rôdeurs des crêtes"] = {
248136,
},
["Sharpen Anim Test"] = {
248138,
},
["Pour Anim Test"] = {
248140,
},
["Maintien au sol"] = {
248141,
263894,
272896,
272897,
},
["Œil du typhon"] = {
248142,
248145,
},
["Near Wave Event Aura"] = {
248143,
},
["Wave Marker Aura Tall"] = {
248144,
},
["Noyau infernal en éruption"] = {
248147,
},
["Chevaucher Rezan"] = {
248162,
},
["Clair de lune radieux"] = {
248163,
394121,
},
["Libérer Rezan"] = {
248164,
272998,
},
["Cône de mort"] = {
248165,
248166,
256457,
333733,
333735,
333736,
342053,
342054,
342583,
342584,
342641,
364643,
364644,
371169,
},
["Brouillard de mort"] = {
248167,
248290,
266981,
266982,
342052,
342582,
371202,
},
["Force du magma"] = {
248168,
248169,
470647,
470648,
},
["Griffe fumante"] = {
248170,
248171,
},
["Bouchère drakecroc"] = {
248172,
248173,
},
["Rage du wyrm de givre"] = {
248177,
},
["Berserker valarjar"] = {
248179,
},
["Rezan"] = {
248180,
},
["Fouet sombre"] = {
248184,
254577,
},
["Aura profane"] = {
248187,
},
["Activer la cible du Vindicaar"] = {
248188,
},
["Conversation avec Rezan et Rastakhan"] = {
248189,
},
["Îles"] = {
248191,
259547,
273902,
286094,
286491,
298511,
},
["Credit - fetish interact"] = {
248192,
},
["Parchemin d’ignescence"] = {
248193,
253210,
},
["Kil'jaeden Farclip Aura"] = {
248197,
},
["Tueuse-de-pierre"] = {
248198,
},
["Cisaille démoniaque"] = {
248199,
},
["Anneau des grandes Arcanes"] = {
248200,
470627,
},
["Tomb of Sargeras - Spirit of Netrezaar - 2"] = {
248202,
},
["Musique - dance"] = {
248203,
248207,
},
["Près du port"] = {
248204,
},
["Tomb of Sargeras - Spirit of Netrezaar"] = {
248206,
},
["Conversation : retrouvailles"] = {
248213,
},
["Update Phase Shift Zone Aura"] = {
248216,
452571,
474395,
},
["Parchemin guide"] = {
248217,
256812,
},
["Armes de maître-chien"] = {
248218,
470629,
},
["Coeur du Vide"] = {
248219,
248296,
},
["Piste du Tortollan"] = {
248220,
},
["Réaction ténébreuse"] = {
248221,
270374,
},
["Plateforme de saut"] = {
248222,
361924,
361925,
361937,
378306,
378390,
386209,
386213,
388481,
1239212,
},
["PH - Teleport to Foundry"] = {
248234,
248235,
},
["Jaillissement de vase"] = {
248236,
},
["Sombre imprégnation"] = {
248239,
248249,
254606,
},
["Invocation d’un drake bronze sans âge"] = {
248240,
},
["Brume du bourbier"] = {
248243,
},
["Choisir le jugement de la Lumière"] = {
248244,
},
["Choisir Lien du cœur gangrené"] = {
248245,
},
["Augmentation du score"] = {
248246,
297815,
},
["Baisse du score"] = {
248247,
},
["Spores catalytiques"] = {
248248,
},
["Atterrissage infernal"] = {
248250,
255472,
},
["Roquettes infernales"] = {
248252,
248255,
},
["Souffle-feu"] = {
248256,
},
["Poing de sang"] = {
248257,
470637,
},
["General Trigger 22 to Self"] = {
248258,
},
["Tesson de tavernier"] = {
248260,
470631,
},
["Déchireuse de Stratholme"] = {
248262,
},
["Keris de Zul'Serak"] = {
248264,
},
["La main cruelle de Timmy"] = {
248265,
},
["Poing des damnés"] = {
248266,
},
["Faux d'âme en peine"] = {
248267,
},
["Lame du misérable"] = {
248269,
},
["Eaux gloutonnes"] = {
248270,
278817,
},
["Invocation d'exossature sancteforge"] = {
248272,
248273,
250436,
255492,
},
["Marteau de feu de Galgann"] = {
248274,
},
["Crache-venin"] = {
248276,
},
["Crochet perforeur"] = {
248277,
},
["Jugement explosif"] = {
248291,
248292,
249981,
249993,
250433,
250889,
},
["La dame d'albâtre"] = {
248295,
},
["Cosmetic Acid Spit"] = {
248299,
},
["Invocation sauvage"] = {
248304,
254592,
281218,
401131,
},
["Invocation de ciaileron"] = {
248306,
},
["Invocation d'un traqueur dimensionnel"] = {
248307,
},
["Destruction d'œufs"] = {
248310,
},
["Kin'garoth Energize Periodic"] = {
248316,
},
["Orbe de fléau de l’âme"] = {
248317,
},
["Explosion de champignon florissant"] = {
248318,
},
["Consume Energy 100%"] = {
248319,
},
["Conversation - Mayor's Bulletin"] = {
248322,
},
["Credit - Farmer's Journal"] = {
248323,
},
["Credit  - Ava's Note"] = {
248324,
},
["Credit - Rancher's Letter"] = {
248325,
},
["Construire des écuries"] = {
248331,
248337,
248341,
248378,
248379,
248380,
},
["Barre de commandement du front de guerre"] = {
248343,
},
["Porter un champignon"] = {
248344,
},
["Talisman du prophète"] = {
248345,
252295,
},
["Signe du second"] = {
248362,
},
["PPLP Active"] = {
248363,
},
["Sillage de corruption"] = {
248365,
248795,
248796,
250151,
250170,
443222,
},
["Fer"] = {
248366,
259942,
260801,
261664,
282542,
282546,
},
["Destin engloutissant"] = {
248370,
},
["Lance naga"] = {
248371,
},
["Credit - Charm Removed"] = {
248372,
},
["Orbe chancreux"] = {
248376,
},
["Acheter"] = {
248377,
248531,
248532,
248533,
248545,
248546,
248822,
248823,
248824,
248825,
248826,
250010,
250724,
250725,
250726,
250727,
406588,
},
["Recette : Élixir lumine-sang"] = {
248381,
},
["Changement de niveau d'objet"] = {
248384,
248385,
248386,
248387,
254483,
},
["Fléau de l’âme"] = {
248396,
},
["Utiliser un attrape-cauchemar"] = {
248398,
},
["Recette : Larmes des Naaru"] = {
248402,
},
["Recette : Pierre d'alchimiste astrale"] = {
248403,
},
["Piège instable"] = {
248411,
248412,
248413,
254595,
254596,
254597,
286911,
},
["Visuel de charme"] = {
248415,
},
["Visuel de charme actif"] = {
248416,
},
["Pour Hold Anim Test"] = {
248418,
},
["Lien du cœur gangrené rompu"] = {
248419,
},
["Visuel de cercle de sorcière"] = {
248420,
},
["Utilisation du parchemin d’ignescence…"] = {
248421,
},
["Chevaucher un cheval"] = {
248426,
248440,
},
["Disparition du feu - générique"] = {
248427,
},
["Credit - Eastern Effigy"] = {
248428,
},
["Credit - Southern Effigy"] = {
248429,
},
["Credit - Western Effigy"] = {
248430,
},
["Stratholme Intro Scene"] = {
248435,
},
["Parchemin de guérison miraculeuse"] = {
248438,
},
["Images funestes"] = {
248442,
248444,
},
["Finesse de forestier"] = {
248443,
408518,
408579,
},
["Itération d’apparition"] = {
248447,
},
["Andorhal Intro Scene"] = {
248448,
},
["Hyjal Intro Scene"] = {
248449,
},
["Well of Eternity Intro Scene"] = {
248450,
},
["Open L'ura's Door Conversation"] = {
248451,
},
["Door Barrier Visual"] = {
248453,
},
["Ouverture de barrière"] = {
248460,
248461,
1265989,
1270790,
},
["Credit - Lesser Effigy"] = {
248462,
},
["Guider Xe'ra"] = {
248463,
},
["Feux d’artifice des Pitons-du-Tonnerre"] = {
248464,
},
["Maîtresse Viss - Intro"] = {
248465,
},
["Feux d’artifice de célébration"] = {
248469,
1252155,
},
["Vol vers Glaucombe"] = {
248470,
},
["Cosmetic - Kneel and Channel"] = {
248472,
305529,
},
["Clairvoyance du champ de bataille"] = {
248473,
},
["Damnemort"] = {
248476,
255674,
271231,
271919,
278242,
},
["Téléportation : royaume de la mort (faux)"] = {
248477,
248560,
},
["Convoitise gangrenée"] = {
248479,
},
["Invocation du bâton de Saprish"] = {
248480,
1266451,
},
["Apparence du bâton de Saprish"] = {
248481,
},
["Invocation de marqueur de saut"] = {
248482,
},
["Dreadlord Spawn"] = {
248493,
},
["Parchemin d’illusion"] = {
248495,
},
["Faux circulaire"] = {
248499,
342050,
342581,
},
["Ciel du Dieu très ancien"] = {
248514,
},
["Apparition de Talgath"] = {
248520,
},
["Visuel d’illusion ténébreuse"] = {
248524,
},
["Forme de Gral"] = {
248527,
},
["Nageur mortel"] = {
248528,
},
["Annuler la forme de requin"] = {
248530,
265418,
265556,
345123,
},
["Offrande de Gral"] = {
248534,
},
["_JKL - AI Behavior Tree Test"] = {
248536,
},
["Téléportation vers le Vindicaar"] = {
248543,
250329,
250362,
250365,
250367,
251898,
251906,
251907,
258297,
258298,
418549,
419500,
423208,
},
["L'arrivée"] = {
248544,
},
["Invocation de boîte de quête cliquable"] = {
248548,
248549,
},
["Disque volant de la Légion"] = {
248550,
},
["Invocation de trompeur des cryptes"] = {
248551,
},
["Téléportation : Havrebrune"] = {
248554,
248561,
265251,
},
["Annuler l’incantation de Chevaucher Chromie"] = {
248555,
},
["Chevaucher Cooper"] = {
248559,
},
["Spire of Woe Trigger"] = {
248564,
},
["Kill Credit: Any Spire Dismantled"] = {
248565,
},
["Coffre d’or"] = {
248568,
248571,
248573,
},
["Boost 2.0 - Immune Damage - Cast Visual"] = {
248570,
},
["Trait de malheur"] = {
248572,
323409,
358098,
},
["Step 2 Start Conversation"] = {
248574,
},
["Warfront Cleanup"] = {
248575,
},
["Dieu très ancien Corne-d’Ebène soumis"] = {
248576,
249007,
},
["Step 3 Start Conversation"] = {
248577,
},
["Step 3 End Conversation"] = {
248578,
},
["Boost 2.0 - Healer - Trigger Heal Event"] = {
248581,
},
["Plans : Ancrage en gangreschiste"] = {
248582,
},
["Carapace de Krubbs"] = {
248584,
},
["Plans : Cuirasse en empyrium"] = {
248589,
},
["Lien des eaux"] = {
248596,
273276,
},
["Schéma : Mules à gravité réduite"] = {
248600,
},
["Invocation d’élémentaire des marées lié"] = {
248605,
272257,
278986,
},
["Chercher des méchants"] = {
248607,
248608,
248611,
267844,
},
["Holy Beam (Base to Base)"] = {
248610,
},
["Talgath Conversation"] = {
248614,
},
["Velen Flashback: Sargeras Appears to the Triumvirate"] = {
248615,
248617,
},
["Despawn Personal Phase"] = {
248618,
254370,
279110,
281308,
285750,
294169,
295156,
295611,
296680,
298541,
309824,
325979,
325980,
325993,
326578,
326591,
326592,
340029,
343583,
346996,
353002,
407400,
430781,
},
["Spin Up Personal Phase"] = {
248619,
},
["Mise à mort"] = {
248621,
248622,
252095,
},
["Dernière prière"] = {
248628,
},
["Le gang au complet"] = {
248630,
},
["Fusée hors de la Travée fracassée"] = {
248633,
},
["Triture prépare la fusée"] = {
248634,
},
["Révéler la fusée"] = {
248635,
},
["Élimination des faibles"] = {
248645,
248662,
315832,
316037,
316077,
329395,
351686,
453056,
1259886,
},
["Q47596 Turn-in"] = {
248647,
248649,
},
["Infusion œil-du-tigre !"] = {
248648,
},
["Fragment d'Argus"] = {
248651,
248653,
248654,
248655,
},
["Schéma : Générateur de tunnel spatiotemporel : Argus"] = {
248661,
},
["Grenja Skull: Gossip Option 1"] = {
248666,
},
["Zèle de la Lumière"] = {
248667,
},
["Geyser d’azérite"] = {
248668,
291100,
291102,
},
["Tourment débridé"] = {
248669,
248671,
},
["TEST Ride Vehicle"] = {
248670,
},
["Grenja Skull: Gossip Option 2"] = {
248673,
},
["Invocation de gisement d’azérite"] = {
248674,
262748,
262749,
},
["Grenja Skull: Gossip Option 3"] = {
248677,
},
["Grenja Skull: Gossip Option 4"] = {
248678,
},
["Volni Skull: Gossip Option 1"] = {
248680,
},
["Volni Skull: Gossip Option 2"] = {
248681,
},
["Volni Skull: Gossip Option 3"] = {
248682,
},
["Volni Skull: Gossip Option 4"] = {
248683,
},
["Man'zul Skull: Gossip Option 1"] = {
248684,
},
["Man'zul Skull: Gossip Option 2"] = {
248685,
},
["Man'zul Skull: Gossip Option 3"] = {
248686,
},
["Man'zul Skull: Gossip Option 4"] = {
248687,
},
["Activation d’azérite"] = {
248688,
305698,
},
["Talgath Encounter End"] = {
248692,
248693,
},
["Chant de la mer"] = {
248694,
248695,
289971,
289974,
289975,
1240083,
1249457,
},
["Objectif atteint : tirer sur le tonneau"] = {
248699,
},
["Chevaucher un âne"] = {
248703,
},
["Tirer sur le tonneau - Conversation"] = {
248704,
},
["_JKL - Behavior Tree - Apply Marker Aura - X"] = {
248723,
},
["Échos funestes"] = {
248725,
248732,
248740,
248835,
},
["_JKL - Behavior Tree - Cancel Marker Aura - X"] = {
248726,
},
["7.3 Argus Dungeon - Void Brute Mythic Image"] = {
248727,
},
["Tonneau de poissons"] = {
248728,
344110,
410949,
},
["Appel ardent"] = {
248729,
},
["L’appel des sirènes : forcer l’incantation de jouer la scène"] = {
248731,
},
["Encordage"] = {
248734,
},
["Crépuscule éternel"] = {
248736,
1286918,
1310752,
1312339,
1313534,
},
["The Siren's Call: Teleport 2"] = {
248738,
},
["Warn Players of Eternal Twilight"] = {
248742,
},
["Nara Wildmane Credit"] = {
248746,
},
["Kador Cloudsong Credit"] = {
248751,
},
["Patron : Braies en tisse-lumière (rang 1)"] = {
248752,
},
["Stratagème des voleurs"] = {
248762,
},
["Occultation du Vindicaar"] = {
248778,
248820,
},
["Voile des échos arcaniques"] = {
248779,
250832,
251491,
251492,
254809,
},
["Décharge de vapeur"] = {
248781,
442487,
442488,
},
["Lance de la calamité"] = {
248789,
248861,
},
["Liste de dessins : Lapidaire d'Argus"] = {
248792,
},
["Aponi Brightmane Credit"] = {
248793,
},
["Liste de dessins : Couronnes d'Argus"] = {
248797,
},
["Liste de patrons : travail du cuir d'Argus"] = {
248798,
},
["Ruée du croisé"] = {
248802,
248803,
249982,
},
["Ping de la Squale"] = {
248805,
},
["Applaudissement"] = {
248806,
},
["Découpe d’oignon"] = {
248808,
250130,
},
["Invocation de Nickel"] = {
248809,
},
["Permanent Feign Death (Stun, Untrackable, Force Var 0)"] = {
248811,
},
["Eligible for Personal Phase"] = {
248816,
254937,
},
["Silence dévorant"] = {
248818,
},
["Chien de chasse"] = {
248828,
},
["Hurlement d'effroi"] = {
248831,
},
["Spawn Event 1 Check"] = {
248834,
},
["Bananes d’invisibilité"] = {
248838,
283930,
},
["Apparition de clone"] = {
248840,
},
["Appel à la Lumière"] = {
248851,
},
["Spawn Event 2 Check"] = {
248852,
},
["Spawn Event 3 Check"] = {
248853,
},
["Spawn Event 4 Check"] = {
248854,
},
["Maîtrise des portes"] = {
248855,
},
["Siphon magique"] = {
248857,
250179,
},
["Eau de vision"] = {
248858,
},
["Rivets en empyrium"] = {
248864,
},
["Cosmetic - Ball On Horn DNT"] = {
248866,
},
["Pansière en empyrium"] = {
248867,
},
["Cosmetic - Flowers On Head DNT"] = {
248868,
},
["Plaque dorsale en empyrium"] = {
248869,
},
["Prototype Gravitational Reduction Slippers - Cover"] = {
248872,
},
["Prototype de mules à gravité réduite"] = {
248873,
248874,
248875,
},
["Calibrage des mules"] = {
248876,
248877,
},
["Prototype Gravitational Reduction Slippers - Jump 01"] = {
248879,
},
["Prototype Gravitational Reduction Slippers - Jump 02"] = {
248880,
},
["Prototype Gravitational Reduction Slippers - Jump 03"] = {
248881,
},
["Pris dans le filet !"] = {
248883,
},
["Porter la sacoche"] = {
248886,
},
["Métamorphose critique"] = {
248888,
},
["Transfert sortant"] = {
248893,
},
["Holy Fade In with Light Beam (Spawn)"] = {
248895,
},
["Téléportation vers la balise de rappel"] = {
248899,
},
["A Harsh Mistress - Clear Auras"] = {
248903,
},
["Potion de renforcement"] = {
248905,
248921,
},
["A Harsh Mistress - Text Aura 01"] = {
248907,
},
["A Harsh Mistress - Text Aura 02"] = {
248908,
},
["Huile de tannage d'Enstraa"] = {
248914,
},
["Destroy Mats - Abandon - Empyrial Breastplate"] = {
248916,
},
["Touché par la tempête"] = {
248918,
257773,
},
["Bénédiction du mandeciel"] = {
248922,
257730,
},
["Jouer la scène du client"] = {
248923,
258631,
258633,
279570,
},
["Feeding Dinos DNT"] = {
248924,
},
["Téléportation d’abandon de véhicule"] = {
248935,
249937,
249939,
},
["Vaudou de la liberté"] = {
248936,
},
["Diadème en empyrium"] = {
248937,
},
["Monture pour hesseline en empyrium"] = {
248938,
},
["Monture pour malachite ouvragée en empyrium"] = {
248939,
},
["Couronne en empyrium"] = {
248940,
},
["Destroy Mats - Abandon - Empyrial Crown"] = {
248943,
},
["Pleurs"] = {
248944,
},
["Fissures"] = {
248946,
288423,
},
["Forme sacrée"] = {
248948,
},
["Cadavre calciné"] = {
248949,
},
["Horde Spawner"] = {
248950,
},
["Grant Light's Judgment Trigger"] = {
248952,
},
["Conférer Lien du cœur gangrené"] = {
248953,
},
["Play Client Scene"] = {
248955,
281154,
},
["Periodic"] = {
248957,
},
["Insectes piqueurs"] = {
248961,
},
["Animation Test - Cauldron"] = {
248963,
},
["Destruction…"] = {
248964,
251805,
313950,
},
["Abandon Scenario - Felwing Ledge"] = {
248966,
},
["Abandon Scenario - Dispersion of the Discs"] = {
248967,
},
["Abandon Scenario - Stirring in the Shadows"] = {
248969,
},
["Troupe d'Argus - gangreroués"] = {
248970,
},
["Abandon Scenario - Throne of the Four Winds"] = {
248971,
},
["Troupe d'Argus - Roué du Vide"] = {
248972,
},
["Abandon Scenario - Trial of Rage"] = {
248973,
},
["Troupe d'Argus - armée de la Lumière"] = {
248974,
},
["Animation Test - Sharpening Stone"] = {
248975,
},
["Animation Test - Jar Hold"] = {
248977,
},
["Gangreroué"] = {
248978,
248979,
},
["Roué du Vide"] = {
248980,
248981,
},
["Armée de la Lumière"] = {
248982,
248983,
},
["Choisir Appel à la Lumière"] = {
248996,
},
["Conférer Appel à la Lumière"] = {
248997,
},
["Animation Test - Troll Wheelbarrow"] = {
248998,
},
["Choisir le système d'occultation du Vindicaar"] = {
248999,
},
["Conférer le système d'occultation du Vindicaar"] = {
249000,
},
["Conférer la balise de téléportation du Vindicaar"] = {
249001,
},
["Choisir la balise de téléportation du Vindicaar"] = {
249002,
},
["Choisir une exossature sancteforge"] = {
249003,
},
["Conférer la mécano-armure sancteforge"] = {
249004,
},
["Apparition de porte"] = {
249005,
249915,
249950,
},
["Basculement magistral"] = {
249009,
},
["Création d’oignon"] = {
249012,
},
["Réaction - Pas infects"] = {
249014,
},
["Réaction - Braises ardentes"] = {
249015,
},
["Réaction - Ciblé"] = {
249016,
},
["Réaction - Singularité arcanique"] = {
249017,
},
["Accepter TP"] = {
249032,
},
["Aura de détection"] = {
249044,
307393,
436330,
},
["Bear Fishing"] = {
249045,
},
["Placed Kill Credit"] = {
249046,
249938,
250116,
258232,
},
["Apocalypse Blast Trigger"] = {
249048,
},
["+2 points de victoire !"] = {
249049,
},
["+1 point de victoire !"] = {
249050,
},
["+16 points de victoire !"] = {
249051,
},
["+12 points de victoire !"] = {
249052,
},
["Renforcement - Jaune"] = {
249053,
249907,
},
["Renforcement - Rouge"] = {
249054,
249908,
},
["Renforcement - Vert"] = {
249055,
249909,
},
["Renforcement - Bleu"] = {
249056,
249910,
},
["Annuler l’aura et actualiser le changement de phase"] = {
249059,
},
["Area Trigger - On Enter Cast Spell On Area Trigger Creator (Only Own Summons)"] = {
249061,
},
["Area Trigger - On Leave Cast Spell On Area Trigger Creator (Only Own Summons)"] = {
249062,
},
["Expurgation"] = {
249063,
256204,
273473,
273476,
273481,
339371,
344067,
383344,
383346,
},
["7.3 Test (Area Trigger Range Check Summons) - ELM"] = {
249064,
},
["Clone d'ombre"] = {
249072,
249073,
},
["Grenouilles capturées"] = {
249076,
},
["Entrée instable"] = {
249082,
},
["Parler à la loyaliste de Zul"] = {
249083,
277176,
277177,
},
["Porte-message"] = {
249092,
249093,
},
["Téléporteur"] = {
249094,
1224523,
1230515,
1230526,
1230527,
1264244,
1264261,
1264267,
},
["Échelle : +40%"] = {
249096,
},
["Battle Suit Cosmetic Field of Fire"] = {
249099,
249100,
},
["Credit - Onion Looted"] = {
249102,
},
["Assaut des portes"] = {
249106,
249107,
},
["Libération des mouches"] = {
249108,
250131,
},
["Administrer le venin"] = {
249110,
250132,
},
["Boss Fell Reaver Approach"] = {
249111,
249112,
},
["Faible Dissipation"] = {
249115,
},
["Boss Fel Reaver Defeated"] = {
249117,
},
["Drain Sapped Voidlord Cosmetic"] = {
249120,
},
["Destin ultime"] = {
249121,
357551,
467900,
},
["Boss Portal Keeper Approach"] = {
249124,
},
["Boss Portal Keeper Defeated"] = {
249125,
},
["Bouclier de maladie"] = {
249129,
},
["Famished Broken Cannibalize Ooze Cosmetic"] = {
249133,
},
["Boss Hounds Approach"] = {
249145,
249424,
},
["Boss Hounds Defeated"] = {
249147,
},
["Boss War Council Approach"] = {
249152,
},
["Boss War Council Defeated"] = {
249154,
},
["Testing 01"] = {
249166,
},
["Chargement attaché"] = {
249197,
249524,
},
["Troll Forest Cafe: Area Trigger Rain F/X"] = {
249199,
},
["Folie de l'ombre"] = {
249228,
},
["Vague d'effroi"] = {
249246,
249248,
},
["Boss Eonar Approach"] = {
249247,
},
["Vagues d'effroi"] = {
249250,
},
["Faille ardente"] = {
249252,
249253,
249254,
},
["Faille gangrenée"] = {
249262,
249265,
249266,
},
["Contre"] = {
249279,
249821,
253683,
255342,
385256,
},
["Invocation d'un combattant démoniaque"] = {
249280,
},
["Oblitération dévorante"] = {
249293,
},
["Void Sludge Screen Effect"] = {
249294,
},
["Transformation d'Eonar"] = {
249296,
},
["Flammes de réorigination"] = {
249297,
249303,
249418,
},
["Frappe démente"] = {
249298,
},
["Invocation de combattant sancteforge"] = {
249321,
255706,
},
["Harmonisation - Jaune"] = {
249323,
},
["Harmonisation - Rouge"] = {
249324,
},
["Harmonisation - Vert"] = {
249325,
},
["Harmonisation - Bleu"] = {
249326,
},
["Reforger la clé de l'armurerie"] = {
249330,
},
["Invocation de gardes éthériens"] = {
249335,
249336,
},
["Transfert planétaire"] = {
249347,
},
["Vitesse de croisière"] = {
249352,
},
["Mode spectral"] = {
249359,
249362,
},
["Pansement…"] = {
249366,
},
["Boss Eonar Saved"] = {
249373,
},
["Cache de fournitures de guerre"] = {
249376,
249378,
},
["Cosmetic Heal Channel"] = {
249402,
},
["Invocation d'orbes explosifs"] = {
249440,
},
["Aile 01 nettoyée"] = {
249441,
249674,
},
["Porte de l'armurerie ouverte"] = {
249444,
},
["Déverrouiller l'armurerie du triumvirat"] = {
249446,
},
["Départ du Vindicaar"] = {
249454,
},
["Arrivée du Vindicaar"] = {
249456,
},
["Déflagration dévastatrice"] = {
249458,
},
["Fragment Cosmetic Cover"] = {
249470,
},
["À bâbord, toutes !"] = {
249489,
},
["À tribord, toutes !"] = {
249490,
},
["Vitesse maximale !"] = {
249491,
},
["Corvette de Kul Tiras"] = {
249498,
},
["Shadow State"] = {
249500,
},
["Générique - publicité de la ville - socialiser avec un passant (se cibler soi-même)"] = {
249526,
},
["Démoli"] = {
249535,
356039,
},
["Moteurs"] = {
249536,
},
["Démolition diabolique"] = {
249539,
249541,
},
["Série d'explosions"] = {
249543,
249544,
249547,
249549,
},
["Débarquer"] = {
249568,
},
["Canons bâbord, feu !"] = {
249592,
},
["Canons tribord, feu !"] = {
249594,
},
["Fel State"] = {
249595,
},
["Vent arrière"] = {
249597,
270001,
284573,
308200,
374149,
374154,
375556,
378105,
391958,
393597,
},
["Essence éruptive"] = {
249629,
},
["Générique - PNJ ville - ouvrier - à pousser - porte un objet à un point de déchargement, soi"] = {
249650,
},
["Sceau de l'armurerie"] = {
249655,
},
["Ouverture de l'armurerie"] = {
249656,
},
["Puits sacré"] = {
249676,
249677,
250707,
},
["Décimation réverbérante"] = {
249680,
249686,
249724,
},
["Générique - PNJ ville - ouvrier - supprimer besoin - porte un objet à un point de déchargement, soi"] = {
249683,
},
["Commencer le match"] = {
249685,
249862,
253671,
253672,
},
["Changer de siège"] = {
249695,
271022,
285924,
286475,
287043,
287348,
287834,
322434,
322448,
322449,
322456,
322739,
322747,
322748,
333256,
348940,
348944,
348949,
1238809,
1238813,
1238828,
1238829,
1238830,
1238831,
1238832,
1238833,
1238835,
1238837,
},
["Hachage de nourriture"] = {
249697,
},
["Réinitialiser la faction"] = {
249708,
253674,
260915,
},
["Bouclier de lumière surpuissant"] = {
249715,
},
["Propulseur"] = {
249716,
249725,
256205,
322353,
326791,
326793,
329046,
329047,
448487,
},
["Lien de douleur"] = {
249755,
},
["Boss Bounty Hunter Approach"] = {
249794,
},
["Boss Engineer Approach"] = {
249802,
},
["Commandant Atalaa tuée"] = {
249805,
},
["Boss Engineer Defeated"] = {
249807,
},
["Visage du Titan"] = {
249863,
},
["Aura d'attaque"] = {
249865,
},
["Gagnant"] = {
249868,
255320,
255335,
369809,
369810,
412514,
},
["Coup de pied de l'âne"] = {
249869,
},
["Factionax"] = {
249870,
249889,
},
["Griffes incendiaires"] = {
249875,
249876,
404939,
404942,
},
["Vague caustique"] = {
249877,
249878,
249879,
249880,
249881,
249882,
},
["Focalisation de Factionax"] = {
249888,
},
["Vindicte sacrée"] = {
249896,
249897,
249901,
249902,
249903,
250366,
250702,
254521,
254523,
},
["Holy Retribution Cosmetic"] = {
249898,
249899,
},
["Invocation d’obstacle destructible 3"] = {
249906,
},
["Parcours d’entraînement - Ping du contrôleur"] = {
249911,
},
["Amélioration des armes"] = {
249920,
370104,
421355,
},
["Fuite gangrenée"] = {
249922,
},
["Masque de féticheur"] = {
249925,
},
["Manifestation d’âme"] = {
249926,
},
["Âme distordue"] = {
249943,
},
["Start the Shadowguard Assault Conversation"] = {
249945,
},
["Émanation noire"] = {
249946,
},
["Destroy the Wall, Start the Assault"] = {
249952,
},
["Oblitérium primordial"] = {
249954,
249956,
249957,
249958,
249959,
249960,
249961,
249962,
249964,
249965,
249966,
},
["Summon Locus Walker After Boss 2"] = {
249955,
},
["Locus Walker Takes the Staff Pt 1 Conversation"] = {
249963,
},
["Despawn Saprish's Staff"] = {
249967,
},
["Arme sacrée"] = {
249976,
432472,
432502,
432616,
432757,
441590,
},
["Ciel flamboyant"] = {
249984,
270758,
},
["Aucun résidu d’azérite"] = {
249986,
},
["Alleria Initial Conversation"] = {
249987,
},
["Puissance des Loas"] = {
249990,
1314933,
},
["Fusée à turbopropulsion"] = {
249991,
},
["Tourbilleau"] = {
249992,
257864,
387732,
389745,
},
["Sombre éjection"] = {
249994,
},
["Vitesse effarante"] = {
249998,
},
["Leeching Power Step 02 Convo"] = {
249999,
},
["Passe-l’ombre"] = {
250000,
},
["Alleria Describes L'ura Conversation"] = {
250011,
},
["Échos de Shadra"] = {
250013,
250020,
250022,
250028,
250050,
256036,
256116,
257066,
257074,
257291,
258611,
258612,
263069,
263092,
263093,
263094,
263096,
263100,
},
["Leeching Power Intro Convo"] = {
250014,
},
["Leeching Power Step 03 Convo"] = {
250015,
},
["Leeching Power Step Outro Convo"] = {
250016,
},
["Start Final Argus Dungeon Scene (No Cutscene)"] = {
250018,
},
["Alleria Transforms Conversation (No Cutscene)"] = {
250019,
},
["Start Final Argus Dungeon Scene (With Cutscene)"] = {
250021,
},
["Charme de contresort"] = {
250023,
},
["Alleria Transforms Conversation (With Cutscene) Pt 1"] = {
250024,
},
["Alleria Transforms Conversation (With Cutscene) Pt 2"] = {
250025,
},
["Flame Conversation"] = {
250026,
},
["Forme du Vide d'Alleria"] = {
250027,
},
["Determine Argus Dungeon Ending"] = {
250029,
},
["Arsenal : armes sancteforge"] = {
250032,
},
["VT"] = {
250035,
},
["Restes ténébreux"] = {
250036,
263098,
},
["ADRPVT Ended"] = {
250038,
},
["Sans défenses"] = {
250044,
},
["Création de gravure"] = {
250052,
250054,
250056,
250058,
},
["Immobile activé"] = {
250061,
},
["Immobile désactivé"] = {
250062,
},
["Parchemin guide de Kajosh"] = {
250082,
},
["Credit - Lucille Waycrest"] = {
250087,
},
["Charge explosive"] = {
250090,
271451,
329598,
337610,
423992,
1233259,
},
["Messager du boulet de canon"] = {
250091,
},
["Livre des morts"] = {
250092,
},
["Machinations d'Aman'Thul"] = {
250095,
},
["Machinations d’Aman’Thul"] = {
250097,
},
["Ping de Reade"] = {
250098,
},
["Conversation - Area Secured"] = {
250099,
},
["Vigilant activé"] = {
250100,
},
["Frappe du squelette"] = {
250102,
},
["Credit - Villager 01 Questioned"] = {
250105,
},
["Credit - Villager 02 Questioned"] = {
250106,
},
["Credit - Villager 03 Questioned"] = {
250107,
},
["Credit - Villager 04 Questioned"] = {
250108,
},
["Credit - Villager 05 Questioned"] = {
250109,
},
["Credit - Villager Questioned"] = {
250110,
},
["Lo’gwush le Vaillant"] = {
250115,
},
["Décollage ! - Impact"] = {
250117,
},
["Ping de Lucille"] = {
250118,
},
["Dire à Rebecca de se rendre en Loc C"] = {
250119,
},
["Marked Shot"] = {
250121,
250133,
},
["Hunter's Mark"] = {
250124,
},
["Toucher de Krag’wa"] = {
250127,
259947,
},
["Dissipation de Toucher de Krag’wa"] = {
250134,
},
["Vulnerable"] = {
250137,
},
["Pas infects"] = {
250139,
250140,
314361,
314363,
314364,
},
["Grenade d’azérite"] = {
250141,
250142,
258672,
258673,
274680,
274686,
282553,
282894,
383675,
},
["Rune de Vantus : Aggramar"] = {
250143,
250144,
},
["Rune de Vantus : Argus l'Annihilateur"] = {
250145,
250146,
},
["Rune de Vantus : Kin'garoth"] = {
250147,
250148,
},
["Rune de Vantus : Eonar, la Lieuse-de-Vie"] = {
250149,
250150,
},
["Rune de Vantus : brise-monde garothi"] = {
250152,
250153,
},
["Poches de sang"] = {
250154,
},
["Rune de Vantus : molosses de Sargeras"] = {
250155,
250156,
},
["Rune de Vantus : Imonar le Chasseur d'âmes"] = {
250157,
250158,
},
["Rune de Vantus : Hasabel la Garde-portail"] = {
250159,
250160,
},
["Rune de Vantus : le Sabbat des shivarra"] = {
250162,
250163,
},
["Rune de Vantus : Varimathras"] = {
250164,
250165,
},
["Rune de Vantus : conseil de guerre"] = {
250166,
250167,
},
["Velen Flashback: Escape from Argus"] = {
250174,
254671,
},
["Sacoche explosive sancteforge"] = {
250175,
250176,
},
["Despawn Velen"] = {
250178,
},
["Amplification de la déchirure du Vide"] = {
250182,
250185,
251115,
251116,
},
["Rayon explosif"] = {
250183,
250186,
253000,
},
["Max Energy"] = {
250189,
},
["Totem de réanimation"] = {
250190,
252720,
252726,
252728,
253626,
},
["Mauvais vaudou"] = {
250192,
255960,
255967,
255968,
255970,
255971,
255972,
272618,
},
["Fragment"] = {
250193,
260258,
302447,
302448,
302449,
302451,
302461,
302463,
303176,
303177,
448610,
},
["Invocation d’une bête de sang, en feu"] = {
250198,
},
["Récupérer le ver d’oreille"] = {
250199,
},
["Pris dans les flammes"] = {
250201,
},
["L'enfant de la Lumière et de l'Ombre"] = {
250203,
254677,
},
["Transfert entrant terminé"] = {
250204,
},
["Bursting Shot"] = {
250205,
250206,
250207,
},
["Totem d’âmes"] = {
250210,
255642,
},
["Chute astrale"] = {
250225,
250226,
250228,
},
["Ancre d’âme"] = {
250229,
256675,
259537,
},
["Event - Onions Cut"] = {
250231,
},
["Event - Flies Released"] = {
250232,
},
["Event - Toxin Given"] = {
250233,
},
["Rayon d'oblitération"] = {
250234,
250235,
250236,
250237,
250239,
250242,
250248,
250249,
252459,
},
["Maléfice mineur : sauride"] = {
250238,
},
["Dilatation de puissance"] = {
250244,
},
["Puissance déclinante"] = {
250246,
427626,
},
["Void Portal Channel"] = {
250250,
},
["Précognition temporelle"] = {
250252,
250253,
252488,
},
["Arme prête"] = {
250254,
},
["Javelot de choc surpuissant"] = {
250255,
},
["Foudroiement surpuissant"] = {
250256,
250257,
},
["Bond toxique"] = {
250258,
250259,
250708,
395961,
395963,
395964,
},
["Transformation de dragon en humanoïde"] = {
250260,
},
["Lâche ça !"] = {
250261,
267134,
},
["Montée de sang"] = {
250262,
250263,
},
["Parchemins volés"] = {
250265,
},
["Generic Energize 50 Energy"] = {
250274,
},
["Œuf de tortue"] = {
250276,
},
["Submergé - NYI"] = {
250277,
},
["Sarbacanes empoisonnées"] = {
250278,
},
["Mécano-armure endommagée"] = {
250279,
250286,
},
["Fléchette enduite de poison"] = {
250280,
267934,
},
["Fureur de la Lumière"] = {
250281,
250282,
250283,
},
["Parchemin d’illusion : canaille"] = {
250284,
250337,
},
["Terreur toxique"] = {
250285,
},
["Empoisonné récemment"] = {
250291,
},
["Recharge du jugement de la Lumière"] = {
250300,
},
["Vérifier si les deux quêtes sont terminées"] = {
250304,
},
["Lâcher la poche de sang"] = {
250308,
250310,
},
["Sancteforge libre"] = {
250325,
},
["Allié sancteforge"] = {
250327,
250336,
250339,
250341,
},
["Tourment de Khaz’goroth"] = {
250333,
259066,
},
["Tourment d’Aman’Thul"] = {
250335,
},
["Invocation d’un esprit zombie"] = {
250338,
},
["Nature Dissolve Out DNT"] = {
250344,
},
["Disciple de Bwonsamdi"] = {
250354,
},
["De poussière à poussière"] = {
250355,
},
["PNJ incinérant des cadavres"] = {
250358,
},
["Projection de traits d’eau"] = {
250359,
},
["Vague de soins de masse"] = {
250360,
},
["Troglodyte"] = {
250364,
},
["Puanteur nocive"] = {
250368,
259572,
301826,
301850,
},
["Nausée persistante"] = {
250372,
259574,
},
["Invocation d'elekk de grand exarque"] = {
250373,
},
["Cœur de lumière"] = {
250383,
},
["Invocation de destrier"] = {
250385,
255236,
},
["Carapace réfringente"] = {
250386,
252207,
252208,
},
["Invocation de vers d’oreille"] = {
250387,
},
["Whirlwind"] = {
250392,
250395,
},
["Charge féline"] = {
250396,
250397,
250398,
250399,
},
["Test Armor"] = {
250400,
},
["7.3 Follower Equipment - Argus - Felbroken - More Than 16"] = {
250401,
},
["7.3 Follower Equipment - Argus - Felbroken - All Missions"] = {
250402,
},
["7.3 Follower Equipment - Argus - Felbroken - Hazards"] = {
250403,
},
["Évacuation"] = {
250404,
278684,
278753,
279114,
279116,
290514,
290515,
319079,
319295,
319760,
433413,
434244,
434245,
1239742,
},
["7.3 Follower Equipment - Argus - Voidscarred - Less Than 16"] = {
250405,
},
["7.3 Follower Equipment - Argus - Voidscarred - Mission Duration"] = {
250406,
},
["7.3 Follower Equipment - Argus - Voidscarred - Spells"] = {
250407,
},
["7.3 Follower Equipment - Argus - Lightforged - Less Than 16"] = {
250408,
},
["7.3 Follower Equipment - Argus - Lightforged - More Than 16"] = {
250409,
},
["7.3 Follower Equipment - Argus - Lightforged - All Missions"] = {
250410,
},
["7.3 Follower Equipment - Argus - Lightforged - Mission Duration"] = {
250413,
},
["7.3 Follower Equipment - Argus - Lightforged - Minions"] = {
250414,
},
["7.3 Follower Equipment - Argus - Legendary - Success/Duration"] = {
250415,
},
["7.3 Follower Equipment - Argus - Legendary - Less Than 16/Minion"] = {
250416,
},
["7.3 Follower Equipment - Argus - Legendary - Less Than 16/Spell"] = {
250417,
},
["7.3 Follower Equipment - Argus - Legendary - More Than 16/Minion"] = {
250418,
},
["7.3 Follower Equipment - Argus - Legendary - More Than 16/Hazard"] = {
250419,
},
["7.3 Follower Equipment - Argus - Legendary - All Missions/Spell"] = {
250420,
},
["7.3 Follower Equipment - Argus - Legendary - All Missions/Hazard"] = {
250421,
},
["Viande crue"] = {
250426,
294947,
},
["Armure détruite"] = {
250427,
},
["Animations d’ivresse"] = {
250429,
},
["Activation de la matrice"] = {
250430,
},
["Matrix Bunny"] = {
250431,
},
["Bond du croisé"] = {
250434,
251484,
251485,
251691,
},
["Exossature sancteforge activée"] = {
250437,
},
["Consommation de nourriture"] = {
250438,
250439,
250493,
},
["Frozen Orb"] = {
250440,
250441,
},
["Transformation du sang"] = {
250451,
258080,
},
["Brise-Terre"] = {
250453,
375685,
397639,
397641,
397643,
408995,
408996,
418119,
433216,
435018,
435020,
435021,
435022,
435023,
435024,
435025,
},
["Dalle à foudre"] = {
250456,
250457,
298303,
},
["Communication de sang"] = {
250465,
},
["A Colorful Key - Kill Credit - Blue Gem"] = {
250468,
},
["A Colorful Key - Kill Credit - Red Gem"] = {
250469,
},
["A Colorful Key - Kill Credit - Green Gem"] = {
250470,
},
["A Colorful Key - Kill Credit - Orange Gem"] = {
250471,
},
["A Colorful Key - Kill Credit - Purple Gem"] = {
250472,
},
["Dalle à pointes"] = {
250477,
250478,
250479,
},
["Pièges mogu"] = {
250480,
},
["Soins et dégâts sur l’île augmentés"] = {
250483,
},
["Prendre la matrice et activer le jugement de la Lumière"] = {
250492,
251548,
},
["AI Avoidance Stalker"] = {
250496,
},
["Escale"] = {
250498,
},
["[DNT] Q: 47696 General Trigger 1"] = {
250506,
},
["[DNT] Q: 47696 General Trigger 2"] = {
250508,
},
["Sombre invocation"] = {
250510,
250511,
412348,
412349,
412356,
1306990,
},
["AI Cast - Blue Gem"] = {
250512,
},
["AI Cast - Green Gem"] = {
250513,
},
["AI Cast - Orange Gem"] = {
250514,
},
["AI Cast - Purple Gem"] = {
250515,
},
["AI Cast - Red Gem"] = {
250516,
},
["AI Cast - Yellow Gem"] = {
250517,
},
["Secousse fulgurante"] = {
250521,
},
["Visuel de courant du Vide"] = {
250522,
},
["Rayon jaune"] = {
250525,
},
["Rayon orange"] = {
250526,
},
["Essence de l’esprit"] = {
250529,
250530,
450595,
450596,
1233447,
1233478,
1284646,
1293072,
1293091,
},
["Invocation de Sancteforge"] = {
250531,
},
["Bouclier de liche"] = {
250532,
419539,
},
["Explosion de l’Apocalypse"] = {
250533,
},
["Rayon final"] = {
250534,
},
["Anim Replacement - Siren Stand"] = {
250535,
},
["Class Hall - Brawlers - Fight 04 - Clear Overmax Reward Credit"] = {
250536,
},
["Class Hall - Brawlers - Fight 03 - Clear Overmax Reward Credit"] = {
250537,
},
["Class Hall - Brawlers - Fight 02 - Clear Overmax Reward Credit"] = {
250538,
},
["Class Hall - Brawlers - Fight 01 - Clear Overmax Reward Credit"] = {
250539,
},
["Class Hall - Brawlers - Intro - Clear Reward Credit"] = {
250540,
},
["7.3 Raid Antorus - Bonus Roll Loot - Boss 01"] = {
250541,
},
["[DNT] Q: 47696 General Trigger 3"] = {
250542,
},
["Chant de Lugeia"] = {
250543,
},
["Pointer la liche"] = {
250544,
},
["Teach Taxi Node: Vindicaar 1"] = {
250545,
},
["Players Cast Ending"] = {
250553,
},
["Rituel de Bwonsamdi"] = {
250560,
},
["Allumage de torche…"] = {
250572,
},
["Rugissement stupéfiant"] = {
250573,
},
["7.3 Raid Antorus - Bonus Roll Loot - Boss 02"] = {
250574,
},
["7.3 Raid Antorus - Bonus Roll Loot - Boss 03"] = {
250575,
},
["7.3 Raid Antorus - Bonus Roll Loot - Boss 04"] = {
250576,
},
["7.3 Raid Antorus - Bonus Roll Loot - Boss 05"] = {
250577,
},
["7.3 Raid Antorus - Bonus Roll Loot - Boss 06"] = {
250578,
},
["7.3 Raid Antorus - Bonus Roll Loot - Boss 07"] = {
250579,
},
["7.3 Raid Antorus - Bonus Roll Loot - Boss 08"] = {
250580,
},
["7.3 Raid Antorus - Bonus Roll Loot - Boss 09"] = {
250581,
},
["7.3 Raid Antorus - Bonus Roll Loot - Boss 10"] = {
250582,
},
["7.3 Raid Antorus - Bonus Roll Loot - Boss 11"] = {
250583,
},
["Canalisation de la stase"] = {
250584,
251046,
},
["7.3 Raid Antorus - Bonus Roll Prompt - Boss 01"] = {
250588,
},
["Traits terrestres"] = {
250593,
},
["Cosmetic - Emote Eat (Blood)"] = {
250594,
},
["Encens de bataille"] = {
250595,
250596,
250597,
250599,
},
["7.3 Raid Antorus - Bonus Roll Prompt - Boss 02"] = {
250598,
},
["7.3 Raid Antorus - Bonus Roll Prompt - Boss 03"] = {
250600,
},
["7.3 Raid Antorus - Bonus Roll Prompt - Boss 04"] = {
250601,
},
["7.3 Raid Antorus - Bonus Roll Prompt - Boss 05"] = {
250602,
},
["7.3 Raid Antorus - Bonus Roll Prompt - Boss 06"] = {
250603,
},
["7.3 Raid Antorus - Bonus Roll Prompt - Boss 07"] = {
250604,
},
["7.3 Raid Antorus - Bonus Roll Prompt - Boss 08"] = {
250605,
},
["7.3 Raid Antorus - Bonus Roll Prompt - Boss 09"] = {
250606,
},
["7.3 Raid Antorus - Bonus Roll Prompt - Boss 10"] = {
250607,
},
["7.3 Raid Antorus - Bonus Roll Prompt - Boss 11"] = {
250608,
},
["État de Vide"] = {
250611,
255954,
256112,
256482,
},
["Kill Credit: Chronicler Arnlek (H)"] = {
250612,
},
["Placeholder Pacing Quest"] = {
250614,
250615,
},
["Summon Turalyon and Event Validation"] = {
250620,
},
["Effondrement de l’âme"] = {
250624,
346878,
346879,
},
["Explosion de phylactère"] = {
250626,
},
["Validated Quest Accept"] = {
250633,
254816,
254831,
},
["Flamme amalgamée"] = {
250634,
250676,
253082,
},
["Black Hole Channel"] = {
250635,
},
["Embarquer - trajet 001"] = {
250636,
},
["Periodic Void Missile"] = {
250640,
250643,
250644,
254745,
254746,
},
["Baume du chef"] = {
250647,
251088,
},
["Toucher du cosmos"] = {
250648,
},
["Void Orb Channel"] = {
250649,
},
["Encounter Start"] = {
250650,
},
["General Trigger 1:  Chronicler Arnlek (H)"] = {
250651,
},
["Void Affliction Channel"] = {
250654,
},
["Xibala Spawned DNT"] = {
250657,
},
["Ping du personnage-joueur - Xibala"] = {
250659,
},
["Choc de faille"] = {
250660,
250661,
250730,
250850,
251679,
251680,
251681,
},
["Hantise fantomatique"] = {
250665,
255281,
255364,
255468,
},
["Teinté de peste"] = {
250674,
250678,
},
["Quelque chose s'agite"] = {
250687,
250688,
250689,
250690,
},
["Puissance amalgamée"] = {
250692,
250740,
250753,
250756,
250759,
250761,
},
["Accumulation des Arcanes"] = {
250693,
},
["Arrival at Wing 03"] = {
250695,
},
["Entrée en terre sacrée"] = {
250698,
},
["Aggramar Boss Approach"] = {
250700,
250728,
},
["Pyrox Trigger Aura"] = {
250705,
},
["Âme torturée"] = {
250709,
},
["Invocation de déclencheur"] = {
250710,
},
["Sphère animée"] = {
250715,
250716,
250717,
255731,
255732,
},
["Fontaine du ruban des âmes"] = {
250719,
256668,
},
["Apprendre escale : Taudis krokul"] = {
250720,
},
["Faille fumante"] = {
250722,
},
["Check World State"] = {
250731,
251553,
},
["Baume de tombelle"] = {
250733,
},
["Relevé géographique"] = {
250734,
},
["Crogg gorgé de sang"] = {
250735,
},
["Appliquer le baume de tombelle"] = {
250736,
},
["Copier l'apparence"] = {
250738,
},
["Vision tombale"] = {
250741,
},
["Force Cast Copy Appearance"] = {
250743,
},
["Projecteur"] = {
250744,
467730,
},
["Sealed Void Cache Visual"] = {
250745,
},
["Shadow Pounce Achievement Effect"] = {
250747,
},
["Regard cosmique"] = {
250752,
250755,
250757,
250758,
250763,
250824,
250900,
250912,
},
["Déversement de vase"] = {
250764,
},
["Vide sangsue"] = {
250765,
250896,
251498,
1262506,
1262507,
},
["Bassin de Vide pur"] = {
250766,
},
["Ponction du Vide"] = {
250767,
451311,
451963,
451964,
},
["Murmures de L'ura"] = {
250768,
},
["Tient une pomme"] = {
250769,
274923,
},
["Tient une potion"] = {
250770,
},
["Munitions explosives"] = {
250771,
250772,
250773,
348497,
},
["Armement du canon"] = {
250774,
252504,
252505,
},
["Saignement réprouvé de Chadwick Paxton"] = {
250778,
},
["Utiliser la liaison matricielle"] = {
250779,
},
["Remettre Chadwick sur pied"] = {
250780,
254820,
},
["Mot de L'ura"] = {
250781,
},
["Récupération de jambes…"] = {
250782,
},
["Ajout forcé de cerveau"] = {
250785,
},
["Faille exothermique"] = {
250789,
},
["Libération d'Alleria"] = {
250791,
},
["Résolution des Coursevent"] = {
250792,
250794,
},
["Vérifier si toutes les quêtes sont terminées"] = {
250795,
},
["Approcher Varimathras"] = {
250797,
},
["Turalyon Talkie 3"] = {
251178,
},
["Lancer scénario permettant de débloquer les Elfes du Vide"] = {
250798,
},
["Impact du rayon d’âme"] = {
250799,
},
["Explosion pyroclastique"] = {
250800,
250805,
250807,
250808,
250818,
252790,
},
["Sabbat de boss vaincu"] = {
250806,
},
["Visuel d’orbe du Vide"] = {
250809,
},
["Entrer dans les ruines - Tête parlante"] = {
250810,
},
["Ventouse cérébrale"] = {
250811,
},
["Gobe-mouche"] = {
250812,
},
["Déclencheur de zone d’invocation d’immixtion"] = {
250816,
255603,
255604,
},
["Tenir le marteau et le clou"] = {
250817,
362776,
},
["Casser…"] = {
250819,
252030,
264391,
},
["Pression croissante"] = {
250820,
},
["Flamme purificatrice"] = {
250823,
250825,
251509,
251510,
251699,
251700,
254651,
254652,
267795,
267802,
267803,
267887,
268173,
268176,
268277,
268392,
268393,
268789,
269921,
269922,
270292,
274192,
286466,
286467,
387317,
393434,
},
["Incité"] = {
250826,
250828,
},
["Cœur gangrené d'Argus"] = {
250827,
251493,
251494,
254810,
},
["Balise de téléportation du Vindicaar"] = {
250831,
},
["Current Complete Talking Head"] = {
250833,
},
["Tentacule du Vide"] = {
250834,
250846,
250848,
277597,
277652,
277654,
277655,
312720,
453395,
473288,
},
["Se présenter"] = {
250837,
},
["Completion Event"] = {
250838,
},
["Current Complete Delay"] = {
250839,
},
["Completion Event Delay"] = {
250842,
250843,
},
["Gemme de mandeciel"] = {
250845,
250849,
250996,
251020,
254999,
},
["Vaisseau détruit"] = {
250851,
},
["Vaisseau accidenté"] = {
250852,
},
["Lueur de grotte"] = {
250854,
},
["Invocation de maccarbre"] = {
250858,
251555,
},
["Déclencheur de zone de vérification de portée"] = {
250861,
},
["Invocation de Joan PNJ d’escorte"] = {
250862,
},
["Piétinement téméraire"] = {
250863,
250868,
290543,
290544,
},
["Embuscade 1"] = {
250864,
},
["Faveur de la mer"] = {
250865,
250866,
255452,
},
["Impact de gangrefeu"] = {
250869,
290545,
},
["Potion de soins côtière"] = {
250870,
252382,
252383,
252384,
},
["Potion de mana côtière"] = {
250871,
252385,
252386,
252387,
},
["Potion de régénération côtière"] = {
250872,
252388,
252389,
252390,
},
["Aura d’exclusion de phase"] = {
250874,
258437,
},
["Annulation de l’aura d’exclusion de phase"] = {
250875,
},
["Incantation d’eau"] = {
250876,
},
["Vindicaar"] = {
250877,
},
["Potion de pied léger"] = {
250878,
252394,
252395,
252396,
},
["Fortification de Halo-du-Néant"] = {
250879,
},
["Bombardement gangrechoc"] = {
250880,
250885,
250887,
250888,
290546,
290547,
290548,
290549,
},
["Soul Beam Visible DNT"] = {
250881,
},
["Cancel Aura: Soul Beam Visible DNT"] = {
250882,
},
["Kill Credit - Crest of Knowledge"] = {
250884,
},
["Embarquer dans la chaloupe"] = {
250886,
},
["Vindicaar Goes Gold"] = {
250890,
250892,
},
["Embuscade 2"] = {
250894,
},
["Transformation de maccarbre temporaire"] = {
250902,
},
["Bond ensanglanté"] = {
250904,
250909,
},
["Apprendre escale : halte de la Destinée"] = {
250905,
},
["Appel du traqueur du Vide"] = {
250908,
250966,
251035,
},
["Mal de cœur"] = {
250911,
},
["Parachute de fusée"] = {
250917,
250921,
361929,
},
["Bursting Dreadflame"] = {
250918,
250919,
},
["Immunité à la vase gangrenée"] = {
250924,
},
["Impact fracassant"] = {
250925,
251276,
385762,
386259,
386462,
386665,
386666,
387635,
423663,
},
["Ambiant"] = {
250928,
250930,
},
["Tourbillonnement de corruption"] = {
250929,
},
["Corruption du Dieu du sang"] = {
250932,
},
["Grande immolation"] = {
250933,
},
["Griffes rouillées"] = {
250937,
250938,
},
["Annuler Embarquer dans la chaloupe"] = {
250940,
},
["Gemme de mandeciel surchargée"] = {
250942,
250959,
250995,
},
["Orbe de l’âme"] = {
250944,
},
["Annuler Tenir la rame (cible)"] = {
250945,
},
["Publicité : je suis une bestiole"] = {
250946,
},
["Mort instantanée : bestiole"] = {
250948,
},
["Éclair du jugement"] = {
250949,
},
["Expulsion vile"] = {
250950,
269813,
269836,
269838,
269842,
269843,
},
["Lames ravageuses"] = {
250951,
250953,
},
["Essence rémanente"] = {
250954,
},
["Potion de camouflage"] = {
250956,
250960,
252400,
252401,
252402,
},
["Écrasement effroyable"] = {
250961,
250962,
},
["Rafale surpassante"] = {
250963,
250964,
254431,
254432,
},
["Annuler l’incantation d’Éclair du jugement"] = {
250965,
},
["Introduction Conversation"] = {
250967,
250968,
250969,
250970,
250973,
250974,
250975,
250976,
250977,
250978,
250979,
250980,
250981,
250982,
250983,
250984,
250986,
250987,
250988,
250989,
250990,
250991,
250992,
250993,
251003,
251004,
251005,
251006,
251010,
251011,
251012,
251013,
251014,
251015,
251016,
},
["Établir la base"] = {
250994,
},
["Avertir de la surcharge de la gemme de mandeciel"] = {
250997,
},
["Armure accrue"] = {
250999,
},
["Traçage du cercle rituel"] = {
251002,
},
["Step Advance Conversation"] = {
251008,
},
["Credit - Cairn interact"] = {
251019,
},
["Livraison de poisson"] = {
251025,
1270655,
},
["Mâchouille caustique"] = {
251026,
},
["Flasque de Flynn"] = {
251027,
},
["Summon Lightforged Combatant Battleground"] = {
251036,
},
["Invocation de Flynn - escorte"] = {
251037,
},
["Apparition d’éthérien du Vide"] = {
251038,
},
["Coupure étripeuse"] = {
251040,
254320,
},
["Téléportation : le Vindicaar"] = {
251041,
},
["Ruée de l'effroi"] = {
251042,
251043,
},
["Gangrerune explosive"] = {
251047,
251048,
},
["Cœur de porc"] = {
251049,
},
["Explosions"] = {
251052,
251060,
},
["Tunnelportation"] = {
251053,
251054,
251055,
251056,
},
["Griffes suintantes"] = {
251058,
},
["Flynn lance sa flasque"] = {
251065,
},
["Métamorphose : talbuk"] = {
251073,
},
["Fureur de la grande lectrice"] = {
251075,
251103,
251111,
},
["Cercle de lumière"] = {
251076,
251077,
348540,
},
["Sombres visions"] = {
251083,
},
["Broyer les ingrédients"] = {
251087,
},
["Ordonner le bombardement"] = {
251091,
},
["Coup de l'effroi"] = {
251094,
},
["Voie violette"] = {
251095,
},
["Voie orange"] = {
251097,
},
["Voie verte"] = {
251098,
},
["Fissure en éruption"] = {
251100,
386660,
394154,
439021,
},
["Traces de pattes de la voie violette"] = {
251101,
},
["Cape des antoréens"] = {
251104,
},
["Torse des antoréens"] = {
251105,
},
["Battre les tambours - Rituel"] = {
251106,
},
["Epaulières des antoréens"] = {
251107,
},
["Heaume des antoréens"] = {
251108,
},
["Jambières des antoréens"] = {
251109,
},
["Gants des antoréens"] = {
251110,
},
["Placer la bombe"] = {
251112,
251174,
251175,
},
["Call of the Void Stalker"] = {
251121,
},
["Spores enchâssées"] = {
251123,
},
["Déchirement arcanétique"] = {
251125,
},
["Sphère glaciaire"] = {
251128,
251130,
},
["Bouclier vertueux"] = {
251133,
251134,
},
["Tempête de Vide d’Elfe du Vide"] = {
251139,
262605,
},
["Plateau"] = {
251140,
280936,
299038,
301745,
312783,
317289,
317830,
318386,
318435,
321977,
323470,
323621,
323634,
333084,
333834,
337506,
466054,
},
["Potion des embruns"] = {
251143,
252397,
252398,
252399,
},
["Whououou !"] = {
251148,
251149,
275326,
275327,
275328,
275329,
275330,
},
["Lame du grand exarque"] = {
251150,
268742,
268753,
343088,
},
["Sporticule"] = {
251153,
},
["Impact éreintant"] = {
251159,
},
["Croix gangrenée"] = {
251160,
422396,
432774,
},
["Éventail gangrené"] = {
251161,
},
["Décoctions instables"] = {
251163,
251164,
},
["Frappe descendante"] = {
251166,
304948,
304949,
316954,
356814,
358871,
},
["Supplanter"] = {
251167,
267009,
338480,
397828,
397829,
397835,
397836,
397837,
397839,
397840,
397841,
397845,
406532,
431710,
431712,
431797,
461552,
461554,
461564,
461565,
461566,
461567,
461624,
461626,
461627,
},
["Corruption crépitante"] = {
251170,
251172,
251173,
},
["Turalyon Talkie 1"] = {
251171,
},
["Turalyon Talkie 2"] = {
251177,
},
["Turalyon Talkie 4"] = {
251179,
},
["Turalyon Talkie 5"] = {
251180,
},
["Turalyon Talkie 6"] = {
251181,
},
["Turalyon Talkie 7"] = {
251182,
},
["8.0 Nazmir Hand-off - Summons Aura"] = {
251183,
},
["Maintien de l’invocation de Rokhan"] = {
251184,
251236,
},
["Rossée bondissante"] = {
251187,
251188,
257969,
257970,
257971,
264682,
264683,
323107,
323110,
330693,
330694,
427292,
427293,
428096,
428097,
454629,
454630,
454634,
},
["Explosion du chantier naval"] = {
251189,
},
["Requin fantôme"] = {
251191,
},
["Déchaînement de Lumière"] = {
251192,
},
["Sorvos State"] = {
251193,
},
["Maintien de l’invocation de Jo’chunga"] = {
251195,
256335,
},
["Invocation de Narez"] = {
251196,
},
["Maintien de l’invocation de Bwu’ja"] = {
251197,
},
["Maintien de l’invocation de Narez"] = {
251200,
},
["Maintien de l’invocation de Zel’duk"] = {
251201,
},
["Invocation de Zel’duk"] = {
251202,
},
["Cosmetic - Demonic Circle (scale x2; Visual in Front)"] = {
251204,
},
["Dire à Rebecca de rejoindre le sentier pour l’escorte"] = {
251207,
},
["Visuel de portail d’âme en peine du Vide - Elfe du Vide"] = {
251208,
},
["Totem chalutier"] = {
251211,
251216,
},
["Apparition du boss de la faille"] = {
251212,
},
["Pointer Rokhan"] = {
251221,
},
["Gangrecristal instable"] = {
251225,
251233,
},
["Baldrazar Intro Convo"] = {
251227,
},
["Réanimer assemblage"] = {
251229,
251237,
},
["Potion peau-d’acier"] = {
251231,
252334,
252335,
252336,
},
["Annulation de l’invocation de Rokhan"] = {
251239,
},
["Annulation d’aura : publicité pour une bestiole"] = {
251241,
},
["Inspiration de l'effroi"] = {
251245,
},
["Coup bestial"] = {
251246,
},
["Destruction de prison des âmes"] = {
251249,
},
["Au secours de Keula"] = {
251253,
251257,
},
["Festin des poissons"] = {
251254,
251258,
},
["Affole-pterreurdactyle"] = {
251262,
251263,
},
["Explosion de fumées gangrenées"] = {
251265,
251266,
},
["Sifflet à alpaga"] = {
251267,
},
["Enfant troll fantomatique - Terminé"] = {
251270,
},
["Rugissement pterrifiant"] = {
251274,
},
["Pterreurdactyle hurlant"] = {
251275,
262764,
},
["Lames corrompues"] = {
251279,
251280,
251281,
251282,
},
["Venez à moi"] = {
251283,
},
["Obéissez"] = {
251284,
},
["Flèche (tir manqué)"] = {
251287,
},
["Fidèle arc rapace de Sezahjin"] = {
251288,
},
["Récupération du cuivre"] = {
251289,
251297,
},
["Invocation de Corbyn"] = {
251291,
},
["Mains griffues"] = {
251292,
},
["Donner le cuivre"] = {
251294,
},
["Labyrinthe"] = {
251301,
251304,
},
["Retour colossal"] = {
251302,
330461,
338362,
},
["Transmutation : herbes en minerai"] = {
251305,
},
["Transmutation : herbes en tissu"] = {
251306,
},
["Transmutation : minerai en gemmes"] = {
251311,
},
["Emeraude de Terradiance"] = {
251315,
},
["Potion de sang explosif"] = {
251316,
252341,
252342,
252343,
265514,
},
["Rayon impérieux"] = {
251317,
251318,
251319,
},
["Forme d’aigle royal"] = {
251320,
},
["Fuite caustique"] = {
251324,
251325,
},
["Crachat de goudron"] = {
251329,
},
["Gifle huileuse"] = {
251330,
},
["Frappe de pénombre"] = {
251337,
251338,
251339,
},
["Hurlement surnaturel"] = {
251341,
300858,
336972,
346652,
},
["Longue-vue de Flynn"] = {
251342,
280097,
},
["Forme de sang"] = {
251344,
254119,
},
["_JKL - EF test"] = {
251351,
},
["Focalisation de puissance"] = {
251356,
},
["Balayage vil"] = {
251358,
316192,
},
["Visuel de fantôme ténébreux en colère"] = {
251361,
},
["Construire un bâtiment"] = {
251362,
251407,
251410,
251476,
251477,
255867,
255868,
255869,
259031,
259176,
259559,
259560,
259992,
260017,
260024,
260039,
264536,
273957,
273964,
274325,
274328,
274331,
274333,
274334,
274378,
274381,
274535,
274537,
},
["Bâton du troglodyte givré"] = {
251364,
253085,
253705,
265287,
265693,
265694,
265695,
},
["Recrutement"] = {
251365,
251994,
252032,
259179,
266063,
266064,
275953,
276694,
281419,
281432,
306433,
351895,
351905,
472491,
472612,
472613,
472614,
},
["Téléportation A : début"] = {
251367,
},
["Téléportation B : portail démantelé"] = {
251368,
},
["Téléportation C : image de Saprish"] = {
251369,
},
["Téléportation D : forge du Vide"] = {
251370,
},
["Seaweed Credit"] = {
251371,
},
["Spores noires"] = {
251378,
251379,
251380,
252072,
252073,
252134,
},
["Téléportation vers le vaisseau"] = {
251381,
},
["Invocation d’Alleria"] = {
251382,
251384,
258930,
258931,
439073,
468564,
1233163,
1233164,
},
["Quadruple frappe"] = {
251386,
251399,
},
["Rayon maléfique"] = {
251388,
},
["Disparition de l’or ancien"] = {
251389,
},
["Destruction de la porte"] = {
251391,
258059,
},
["Frénétique"] = {
251392,
461978,
},
["Ethereal Talkie 01"] = {
251393,
},
["Ethereal Talkie 02"] = {
251394,
},
["Ethereal Talkie 03"] = {
251395,
},
["Ethereal Talkie 04"] = {
251396,
},
["Invocation de portail final"] = {
251397,
},
["Fermer le portail final"] = {
251398,
},
["Porter la faux"] = {
251400,
},
["Sac à dos de parachute"] = {
251403,
},
["Agony"] = {
251404,
},
["Porter le paquet"] = {
251405,
},
["Kill Credit: Peon"] = {
251415,
},
["Fear"] = {
251419,
},
["Invocation de péon"] = {
251420,
258411,
},
["Summon Felhunter"] = {
251422,
},
["Shadow Bite"] = {
251423,
},
["Legion Ship Invasion Spawn"] = {
251446,
},
["Gueule corrompue"] = {
251447,
254760,
},
["Ensemble : armure brunie du triumvirat"] = {
251449,
},
["Ensemble : tenue de parade tisse-lumière du triumvirat"] = {
251451,
},
["Scorie de la fosse"] = {
251452,
251455,
251456,
251457,
},
["Ensemble : armure en anneaux d'argent du triumvirat"] = {
251453,
},
["Ensemble : harnois de bataille vénéré du triumvirat"] = {
251454,
},
["Étreinte abyssale"] = {
251458,
442422,
},
["Traque du Vide"] = {
251459,
251461,
},
["Parcours d’entraînement - Ping du diablosaure et du dresseur final"] = {
251460,
},
["Cristal de la matrice du Vindicaar"] = {
251463,
255529,
},
["Credit - Evelyn Pare"] = {
251464,
},
["Infusion infernale"] = {
251466,
},
["Visuel de transformation du druide"] = {
251471,
},
["Complete Scenario / Teleport To Deliverance Point"] = {
251472,
},
["Enchaînement igné"] = {
251473,
1264093,
},
["Restriction Aura [DNT]"] = {
251474,
282270,
},
["Vindicaar Destroys Door"] = {
251475,
},
["Imprégnation de Lumière"] = {
251479,
1239622,
},
["Ping péon"] = {
251480,
267591,
267650,
267674,
},
["Vil crachement"] = {
251488,
256851,
1286778,
1286785,
1286869,
1286974,
},
["Unstable Affliction"] = {
251502,
},
["Absorption de force vitale"] = {
251503,
268180,
},
["Amélioration de bâtiment"] = {
251511,
251512,
259524,
259525,
260082,
260085,
274329,
274330,
274525,
274526,
274547,
274550,
},
["Offensive sacrée"] = {
251521,
251522,
},
["Spell Lock"] = {
251523,
251922,
},
["Healthstone"] = {
251527,
},
["Drain Soul"] = {
251528,
},
["Retour arcanétique"] = {
251529,
},
["Send Event - Vindicaar Destroys Door"] = {
251530,
},
["Poing divin"] = {
251532,
269919,
},
["Invocation du fantôme libéré de la chasseuse"] = {
251536,
},
["Appeler Sur’jan"] = {
251537,
},
["Don de l’Arpenteur des ombres"] = {
251538,
251539,
251543,
251561,
},
["Anti-éjection"] = {
251540,
},
["Item - Monk T21 Brewmaster 4P Bonus"] = {
251830,
},
["Demander aux chevaucheurs d’abandonner de véhicule"] = {
251544,
},
["Credit - Wicker Burned"] = {
251545,
},
["Chaleur du brasero"] = {
251547,
},
["Aura d’exclusion - phase de chasseur"] = {
251551,
},
["Annulation de l’aura d’exclusion - phase de chasseur"] = {
251552,
},
["Kill Credit - Dangerous Dino"] = {
251554,
},
["Exclusion de phase"] = {
251556,
253002,
253872,
254186,
254939,
259526,
264152,
},
["Annulation d’exclusion de phase"] = {
251557,
253003,
254179,
254187,
254940,
259528,
},
["Ping maccarbre"] = {
251558,
},
["Grappin de Sur’jan"] = {
251559,
},
["Current Complete Conversation"] = {
251560,
},
["Froid affaiblissant"] = {
251563,
251564,
397644,
397700,
397729,
397730,
397761,
},
["Equipe violette"] = {
251567,
251578,
},
["Aura de dissipation"] = {
251568,
},
["Bombe d'âme"] = {
251570,
},
["Détonation de bombe d'âme"] = {
251571,
},
["Détonation d'explosion d'âme"] = {
251572,
},
["Aura d’exclusion - phase de prêtre"] = {
251573,
},
["Annulation de l’aura d’exclusion - phase de prêtre"] = {
251574,
},
["Dire à Clémence d’aller en Loc B"] = {
251576,
},
["Equipe violette de la Horde"] = {
251579,
},
["Cosmetic - Infected Corpse"] = {
251583,
},
["Brûler le totem"] = {
251584,
},
["Bouffée d'ombre"] = {
251585,
},
["Imprégnation d'Ombre"] = {
251587,
},
["Barrage divin"] = {
251590,
251591,
251593,
},
["Trait indicible"] = {
251601,
},
["En feu, dissolution"] = {
251602,
},
["Adoration"] = {
251603,
307003,
337359,
1246713,
},
["Cadavre infecté"] = {
251604,
},
["Cadavre infecté en feu"] = {
251607,
},
["Bâton de Velen"] = {
251608,
},
["Invocation d’hermine"] = {
251610,
},
["Siphonnage des âmes"] = {
251615,
251663,
},
["Lien du sang"] = {
251616,
337957,
337960,
1267028,
1267032,
1267044,
1277365,
},
["Déclencheur de zone d’Urok"] = {
251629,
},
["Rite de lien"] = {
251630,
},
["Conduite divine"] = {
251631,
},
["Puissance incendiaire"] = {
251636,
251914,
254457,
},
["Pointer Urok"] = {
251639,
},
["Radiance de la Lumière"] = {
251640,
251643,
251644,
252712,
252717,
},
["Potion de soins astrale"] = {
251645,
251646,
251651,
251658,
},
["Quitter le maccarbre"] = {
251647,
251648,
},
["Totem de Loti"] = {
251650,
251652,
251685,
272027,
},
["Éjection du maccarbre"] = {
251653,
251655,
251669,
},
["Update Zone Auras and Phase Shift - 1 Second Delay"] = {
251654,
},
["Rune corruptrice"] = {
251656,
},
["Puissance de Sur’jan"] = {
251664,
},
["Check if part 1 quests have all been accepted"] = {
251670,
255816,
},
["Insigne de la grande armée"] = {
251671,
251977,
},
["Fureur de la grande armée"] = {
251673,
251926,
},
["Colère d'ancien"] = {
251683,
},
["Forge du Vide active"] = {
251686,
251688,
},
["Vérifier si les quêtes de la 1re partie ont toutes été terminées"] = {
251687,
},
["Rage de matrone"] = {
251689,
251690,
},
["Baril de poudre d’azérite"] = {
251693,
251694,
251695,
280820,
280821,
280833,
},
["Projection d’eau"] = {
251696,
405440,
405621,
430856,
},
["Trait de courroux"] = {
251703,
},
["Saccage gangrené"] = {
251706,
},
["Training Course - Ping Finale Handler - Bait Event"] = {
251710,
},
["Expulsion de goudron"] = {
251714,
251715,
251716,
},
["Familier de Pa’ku"] = {
251717,
},
["Sale coup"] = {
251718,
},
["Réinitialisation du sort"] = {
251720,
},
["Placage"] = {
251723,
},
["Choix : Elfes du Vide"] = {
251724,
},
["Choix : Draeneï sancteforge"] = {
251725,
},
["Gardien antique"] = {
251727,
},
["Faveur antique"] = {
251728,
},
["Bénédiction antique"] = {
251729,
},
["Orbes gangrenés"] = {
251731,
251732,
251733,
251734,
},
["Vague de destruction"] = {
251736,
},
["Vents de tourment"] = {
251739,
251740,
},
["Ténèbres oppressantes"] = {
251743,
447023,
447025,
447042,
447047,
447049,
447075,
447104,
447107,
447112,
447119,
447120,
447150,
447154,
447236,
447237,
450633,
450635,
463083,
1226947,
1248709,
1270255,
},
["Éruption gangrenée de masse"] = {
251745,
251747,
},
["Ata le Seigneur ailé"] = {
251746,
252916,
257179,
289965,
289967,
},
["Item - Hunter T21 Survival 2P Bonus"] = {
251751,
},
["Item - Hunter T21 Survival 4P Bonus"] = {
251752,
},
["Item - Hunter T21 Marksmanship 4P Bonus"] = {
251753,
},
["Item - Hunter T21 Marksmanship 2P Bonus"] = {
251754,
},
["Item - Hunter T21 Beast Mastery 2P Bonus"] = {
251755,
},
["Item - Hunter T21 Beast Mastery 4P Bonus"] = {
251756,
},
["Item - Shaman T21 Elemental 2P Bonus"] = {
251757,
},
["Item - Shaman T21 Elemental 4P Bonus"] = {
251758,
},
["Faux de l'effroi"] = {
251759,
251763,
251766,
251768,
},
["Mort de draine-sang"] = {
251760,
251775,
251784,
},
["Item - Shaman T21 Enhancement 4P Bonus"] = {
251761,
},
["Item - Shaman T21 Enhancement 2P Bonus"] = {
251762,
},
["Item - Shaman T21 Restoration 2P Bonus"] = {
251764,
},
["Item - Shaman T21 Restoration 4P Bonus"] = {
251765,
},
["Item - Demon Hunter T21 Havoc 2P Bonus"] = {
251767,
},
["Item - Demon Hunter T21 Havoc 4P Bonus"] = {
251769,
},
["Item - Demon Hunter T21 Vengeance 2P Bonus"] = {
251770,
},
["Lave instable"] = {
251772,
251773,
251916,
252649,
},
["Item - Demon Hunter T21 Vengeance 4P Bonus"] = {
251774,
},
["Item - Rogue T21 Assassination 2P Bonus"] = {
251776,
},
["Item - Rogue T21 Assassination 4P Bonus"] = {
251777,
},
["Item - Rogue T21 Outlaw 2P Bonus"] = {
251778,
},
["Tranchant d'oblitération"] = {
251779,
251815,
252049,
252152,
255826,
255839,
},
["Flaque sanglante"] = {
251781,
251782,
252019,
252024,
},
["Item - Rogue T21 Outlaw 4P Bonus"] = {
251783,
},
["Item - Rogue T21 Subtlety 2P Bonus"] = {
251785,
},
["Piloter l'exossature"] = {
251786,
251807,
},
["Item - Rogue T21 Subtlety 4P Bonus"] = {
251788,
},
["Item - Druid  T21 Feral 2P Bonus"] = {
251789,
},
["Item - Druid  T21 Feral 4P Bonus"] = {
251790,
},
["Item - Druid  T21 Guardian 2P Bonus"] = {
251791,
},
["Item - Druid  T21 Guardian 4P Bonus"] = {
251792,
},
["Apprendre escale : Xénédar"] = {
251793,
},
["Rage blessée"] = {
251797,
},
["Rafale étripeuse"] = {
251798,
251799,
},
["Item - Druid  T21 Balance 2P Bonus"] = {
251803,
},
["Monture foule-combe"] = {
251804,
},
["Item - Druid  T21 Balance 4P Bonus"] = {
251809,
},
["Chagrin"] = {
251810,
252921,
253022,
},
["Déguisement de Troll de sang"] = {
251811,
},
["Sagesse de la grande armée"] = {
251812,
251930,
},
["Item - Druid  T21 Restoration 2P Bonus"] = {
251813,
},
["Item - Druid  T21 Restoration 4P Bonus"] = {
251814,
},
["Urgence de la grande armée"] = {
251817,
251929,
},
["Breakable WALean 02 (Female Only, No Weapon Flip)"] = {
251818,
},
["Breakable WALean 02 (Female Only)"] = {
251819,
},
["Breakable WALean 01"] = {
251820,
},
["Item - Monk T21 Windwalker 2P Bonus"] = {
251821,
},
["Item - Monk T21 Windwalker 4P Bonus"] = {
251823,
},
["Item - Monk T21 Mistweaver 2P Bonus"] = {
251825,
},
["Item - Monk T21 Mistweaver 4P Bonus"] = {
251826,
},
["Canon de lumière"] = {
251827,
251828,
},
["Item - Monk T21 Brewmaster 2P Bonus"] = {
251829,
},
["Item - Priest T21 Holy 2P Bonus"] = {
251831,
},
["Transmutation : expulsom"] = {
251832,
},
["Flacon des courants"] = {
251836,
252348,
252349,
252350,
},
["Flacon des profondeurs infinies"] = {
251837,
252351,
252352,
252353,
},
["Flacon du vaste horizon"] = {
251838,
252354,
252355,
252356,
},
["Flacon du ressac"] = {
251839,
252357,
252358,
252359,
},
["Suivi"] = {
251840,
398048,
1218374,
1220409,
1237368,
1245208,
1249168,
1261696,
1267035,
1289420,
1293346,
1293450,
1296364,
1296365,
},
["Item - Priest T21 Holy 4P Bonus"] = {
251842,
},
["Item - Priest T21 Discipline 2P Bonus"] = {
251843,
},
["Item - Priest T21 Discipline 4P Bonus"] = {
251844,
},
["Item - Priest T21 Shadow 2P Bonus"] = {
251845,
},
["Item - Priest T21 Shadow 4P Bonus"] = {
251846,
},
["Item - Warlock T21 Affliction 2P Bonus"] = {
251847,
},
["Item - Warlock T21 Affliction 4P Bonus"] = {
251849,
},
["Item - Warlock T21 Demonology 2P Bonus"] = {
251851,
},
["Item - Warlock T21 Demonology 4P Bonus"] = {
251852,
},
["Breakable WASit"] = {
251853,
},
["Item - Warlock T21 Destruction 2P Bonus"] = {
251854,
},
["Item - Warlock T21 Destruction 4P Bonus"] = {
251855,
},
["Breakable WAGuardStand 01"] = {
251856,
},
["Item - Mage T21 Fire 2P Bonus"] = {
251857,
},
["Item - Mage T21 Fire 4P Bonus"] = {
251858,
},
["Item - Mage T21 Frost 2P Bonus"] = {
251859,
},
["Item - Mage T21 Frost 4P Bonus"] = {
251860,
},
["Item - Mage T21 Arcane 2P Bonus"] = {
251861,
},
["Item - Mage T21 Arcane 4P Bonus"] = {
251862,
},
["Item - Paladin T21 Holy 2P Bonus"] = {
251863,
},
["Breakable WAGuardStand 01 (Casual Head)"] = {
251864,
},
["Item - Paladin T21 Holy 4P Bonus"] = {
251865,
},
["Item - Paladin T21 Retribution 2P Bonus"] = {
251867,
},
["Item - Paladin T21 Retribution 4P Bonus"] = {
251868,
},
["Item - Paladin T21 Protection 2P Bonus"] = {
251869,
},
["Item - Paladin T21 Protection 4P Bonus"] = {
251870,
},
["Item - Death Knight T21 Unholy 2P Bonus"] = {
251871,
},
["Item - Death Knight T21 Unholy 4P Bonus"] = {
251872,
},
["Item - Death Knight T21 Frost 2P Bonus"] = {
251873,
},
["Item - Death Knight T21 Frost 4P Bonus"] = {
251875,
},
["Item - Death Knight T21 Blood 2P Bonus"] = {
251876,
},
["Item - Death Knight T21 Blood 4P Bonus"] = {
251877,
},
["Item - Warrior T21 Arms 2P Bonus"] = {
251878,
},
["Item - Warrior T21 Arms 4P Bonus"] = {
251879,
},
["Item - Warrior T21 Fury 2P Bonus"] = {
251880,
},
["Item - Warrior T21 Fury 4P Bonus"] = {
251881,
},
["Item - Warrior T21 Protection 2P Bonus"] = {
251882,
251883,
},
["Enchanté par le feu"] = {
251888,
251917,
},
["Libération embrasée"] = {
251890,
251891,
252575,
},
["Chitine gangrenée"] = {
251892,
251893,
},
["Pas ardents"] = {
251896,
251900,
251918,
474231,
474234,
474235,
},
["Totem de long-voyant"] = {
251899,
},
["Lave en fusion"] = {
251901,
252735,
},
["Tir de bolas"] = {
251902,
251909,
},
["Retour à la terrasse"] = {
251903,
},
["Jeune chardogne"] = {
251905,
},
["Lancer scénario permettant de débloquer les Sacrenuit"] = {
251908,
},
["Apocalypse imminente"] = {
251910,
253054,
},
["Rune incendiaire"] = {
251915,
},
["Runes incendiaires"] = {
251919,
},
["Mortiers embrasés"] = {
251924,
251931,
251933,
},
["Portails instables"] = {
251925,
},
["Vents de Kareth"] = {
251927,
251928,
251938,
251939,
},
["Expéditions de la forêt Pétrifiée"] = {
251934,
},
["Nova glaciale"] = {
251940,
},
["Armure glacée"] = {
251941,
},
["Rempart de flamme"] = {
251946,
255587,
},
["Forgé au marteau"] = {
251949,
251952,
},
["Vile morsure"] = {
251953,
1282244,
},
["Voix de Pa’ku"] = {
251954,
251956,
251978,
},
["Œil des molosses"] = {
251963,
255768,
255769,
},
["Dégâts à soi-même (90%)"] = {
251965,
},
["Peste d'effroi"] = {
251966,
252063,
},
["Œil de Shatug"] = {
251967,
256718,
},
["Œil de F'harg"] = {
251968,
256719,
},
["Sauver un troupier"] = {
251973,
},
["Auréolé de flammes"] = {
251974,
},
["Traîner un troupier"] = {
251976,
},
["Venin dégoulinant"] = {
251980,
},
["Boulet de canon en azérite transporté"] = {
251982,
},
["Ashvane Cannon Visual"] = {
251983,
},
["Attaquer la proie"] = {
251988,
},
["Explosion de gangréclat"] = {
251995,
},
["Atelier"] = {
251998,
274619,
282599,
285162,
},
["Eonar Cosmetic Wisp"] = {
252003,
},
["Bête infectée"] = {
252004,
},
["Infection squelettique"] = {
252006,
},
["Fissure écrasante"] = {
252008,
252009,
},
["Émanations gangrenées"] = {
252010,
252011,
},
["Dompté"] = {
252012,
316323,
377613,
},
["Apparition du boss"] = {
252015,
313592,
313593,
},
["Déclencheur de zone - Pierre rituelle"] = {
252016,
},
["Rituel de renforcement"] = {
252020,
252028,
252047,
},
["Eonar Cosmetic Fireflies"] = {
252021,
},
["Intermédiaire de Zem’lan"] = {
252022,
},
["Rayons jumeaux corrompus"] = {
252023,
},
["Changement de molosse"] = {
252025,
252074,
252075,
255770,
255771,
},
["Vérifier si les quêtes de la 2e partie ont toutes été terminées"] = {
252026,
},
["Frappe de l'effroi"] = {
252027,
},
["Consommer la sporticule"] = {
252029,
},
["Succor"] = {
252031,
},
["Dispersion explosive"] = {
252035,
252123,
260495,
},
["Rugissement majestueux"] = {
252037,
},
["Déchirure du souverain"] = {
252038,
},
["Eonar Cosmetic Bird"] = {
252039,
},
["Vérifier si les quêtes de la 3e partie ont toutes été terminées"] = {
252043,
},
["Champignon revigorant"] = {
252048,
252050,
252052,
},
["Décharge affaiblissante"] = {
252057,
285478,
},
["Fragment d'âme brisée"] = {
252060,
},
["Essence brisée"] = {
252061,
252062,
},
["Feu purificateur"] = {
252066,
1312161,
1312290,
},
["7.3 Rifts - Blood - Blood Vial Stalker"] = {
252068,
},
["Cosmetic - Interactable"] = {
252082,
},
["Lianes sacrées"] = {
252083,
252084,
252085,
252086,
252093,
},
["Quintette artisanal"] = {
252089,
},
["Flanc exposé"] = {
252094,
459861,
459864,
},
["Foyer chaleureux"] = {
252096,
},
["Effet de courant du Vide"] = {
252102,
252104,
},
["Fracas du chaos"] = {
252106,
},
["Fragment d'ombre"] = {
252108,
},
["Sacrifice de sang à Zem’lan"] = {
252110,
},
["Spore remplie"] = {
252113,
},
["Focalisation ciblée"] = {
252118,
},
["Flaque de spores"] = {
252119,
252120,
252289,
},
["Spores aliénantes"] = {
252121,
252122,
252338,
},
["Incantation IA - Sacrifice de sang à Zem’lan"] = {
252124,
},
["Red Rune State"] = {
252125,
},
["Check if part 2 quests have been accepted"] = {
252127,
},
["Véhicule de lancer de rocher"] = {
252129,
372063,
387305,
387736,
440398,
},
["Blue Rune State"] = {
252133,
},
["Chargé de spores"] = {
252135,
},
["Edge of Obliteration Warning Vis"] = {
252136,
},
["Enragé par la corruption"] = {
252137,
},
["Force terrestre"] = {
252141,
},
["Surcharge de Horion de terre"] = {
252143,
381725,
},
["Invocation d'un familier de mana"] = {
252145,
},
["Surcharge du familier"] = {
252146,
252147,
},
["Eléments exposés"] = {
252151,
260694,
269808,
},
["Transe rituelle"] = {
252155,
252156,
},
["Fureur du Traître"] = {
252165,
},
["Kill Credit: Northeastern Foothold"] = {
252167,
},
["Kill Credit: Southern Foothold"] = {
252168,
},
["Spores consommées"] = {
252173,
},
["Liane énergisée"] = {
252176,
252183,
},
["Sporticule corrompue"] = {
252177,
},
["Garde arcanétique"] = {
252178,
},
["Frappe indicible"] = {
252181,
},
["Grille de défense cristalline"] = {
252184,
252186,
252187,
252188,
},
["Éclair arcanétique"] = {
252189,
},
["Taxi Node: Conservatory of the Arcane"] = {
252192,
},
["Balise sancteforge : conservatorium des Arcanes"] = {
252193,
},
["Balise sancteforge : Retraite du prophète"] = {
252194,
},
["Taxi Node: Prophet's Reflection"] = {
252195,
},
["Balise sancteforge : Incursion ombre-garde"] = {
252196,
},
["Taxi Node: Shadowguard Incursion"] = {
252197,
},
["Gardien du mage supérieur"] = {
252198,
},
["Balise sancteforge : Chute du triumvirat"] = {
252199,
},
["Taxi Node: Triumvirate's End"] = {
252200,
},
["Balise sancteforge : Taudis krokul"] = {
252201,
},
["Balise sancteforge : halte de la Destinée"] = {
252203,
},
["Barrage mystique"] = {
252204,
252205,
},
["Armes en acier"] = {
252214,
},
["Célérité du tigre"] = {
252216,
},
["Taxi Node: City Center"] = {
252219,
254089,
},
["Balise sancteforge : centre"] = {
252220,
},
["Boulet de canon en azérite"] = {
252230,
252231,
},
["Ignore Snare Effects"] = {
252235,
},
["Utiliser le boulet de canon en azérite"] = {
252238,
},
["Piétinement d’Urok"] = {
252239,
},
["Invocation d'un assemblage"] = {
252240,
},
["Appel du feu"] = {
252241,
299391,
378255,
},
["Matrice défensive"] = {
252242,
368021,
},
["Choix de la matrice"] = {
252243,
},
["Blasonné"] = {
252244,
},
["Matrice offensive"] = {
252245,
252247,
},
["Neutral ForceReaction"] = {
252246,
},
["Instabilité temporelle"] = {
252249,
252263,
},
["Teach Taxi Node: Hope's Landing"] = {
252251,
},
["Teach Taxi Node: Northeastern Camp"] = {
252252,
},
["Teach Taxi Node: Southern Camp"] = {
252253,
},
["Carry Bomb"] = {
252260,
},
["Pointe sismique"] = {
252261,
375033,
378040,
381610,
396859,
},
["Sol sismique"] = {
252262,
257624,
257625,
375021,
376267,
376268,
378028,
378037,
},
["Flaque de givre"] = {
252265,
252266,
282410,
282414,
},
["Orbe neigeux"] = {
252267,
252268,
},
["Étourdir"] = {
252273,
256145,
265280,
273244,
281068,
286322,
287442,
305562,
308810,
308811,
326012,
330412,
339172,
341661,
344215,
355052,
358873,
},
["Piste étrange"] = {
252275,
},
["Poisons virulents"] = {
252277,
381543,
},
["Célérité du vizir"] = {
252278,
},
["Grande nova"] = {
252279,
},
["Ame volatile"] = {
252280,
},
["Familiers déchaînés"] = {
252281,
252282,
},
["Déchaînement d'énergie"] = {
252283,
},
["Sabres aiguisés"] = {
252285,
},
["Hurlement révélateur"] = {
252286,
},
["Reverse Cast Ride Ashvane Cannon"] = {
252287,
},
["Chevaucher le canon corsandre"] = {
252288,
},
["Arrêt"] = {
252290,
288774,
1213891,
1213896,
1213898,
1214041,
1221430,
1221432,
},
["Reforging Armory Key Trigger"] = {
252293,
},
["Conversation : départ du chariot"] = {
252294,
},
["Créer un déguisement de Troll de sang"] = {
252296,
},
["Fournitures de la compagnie Corsandre détruites"] = {
252298,
},
["Conversation : Jorak confronté"] = {
252299,
},
["Déclencheur de zone de renversement"] = {
252305,
},
["Conversation : Jorak repéré"] = {
252306,
},
["TEST  - Dripping Wet"] = {
252307,
},
["Test - Decal Wet"] = {
252308,
},
["Impact indicible"] = {
252311,
252312,
252313,
334923,
},
["Brèche d'énergie"] = {
252315,
252316,
252317,
},
["Teach Taxi Node: Stygian Wake"] = {
252319,
},
["Credit Pulse- Stuck in P Phase"] = {
252325,
},
["Doug Test - Dancing Blade"] = {
252326,
},
["Bloody Channel Cosmetic"] = {
252327,
},
["Frappe croisée"] = {
252329,
329764,
329765,
},
["Gangrekriss"] = {
252330,
},
["Potion de requinquage"] = {
252337,
252339,
252340,
252753,
},
["Potion de mort fulgurante"] = {
252344,
252345,
252346,
269853,
271292,
},
["Hurlement du Vide"] = {
252347,
1232343,
1232348,
1232359,
1244917,
1245058,
1245059,
1245070,
1245301,
1245302,
1285374,
1285375,
},
["Teinture infinie du combat renouvelé"] = {
252361,
252362,
252363,
265476,
265477,
},
["Inoculation"] = {
252364,
403021,
433290,
},
["Pierre d’alchimiste de sirène"] = {
252368,
252369,
252370,
},
["Teinture infinie de puissance fractionnée"] = {
252376,
252377,
252378,
},
["Pierre d’alchimiste déferlante"] = {
252379,
252380,
252381,
},
["Breuvage de tromperie de Demitri"] = {
252391,
252392,
252393,
},
["Téléportation gamin"] = {
252404,
},
["Rivebulbe"] = {
252405,
252406,
252407,
},
["Mousse étoilée"] = {
252408,
252409,
252410,
},
["Mâche d’Akunda"] = {
252411,
252412,
252413,
},
["Paume sombre"] = {
252414,
},
["Bise-d’hiver"] = {
252415,
252416,
252417,
},
["Pollen de sirène"] = {
252418,
252419,
252420,
},
["Brin-de-mer"] = {
252421,
252422,
252423,
},
["Ancoracée"] = {
252424,
252425,
252426,
},
["Technique d’herboristerie : Rivebulbe (rang 1)"] = {
252427,
},
["Technique d’herboristerie : Rivebulbe (rang 2)"] = {
252428,
},
["Technique d’herboristerie : Rivebulbe (rang 3)"] = {
252429,
},
["Technique d’herboristerie : Mousse étoilée (rang 1)"] = {
252430,
},
["Technique d’herboristerie : Mousse étoilée (rang 2)"] = {
252431,
},
["Technique d’herboristerie : Mousse étoilée (rang 3)"] = {
252432,
},
["Technique d’herboristerie : Mâche d’Akunda (rang 1)"] = {
252433,
},
["Technique d’herboristerie : Mâche d’Akunda (rang 2)"] = {
252434,
},
["Technique d’herboristerie : Mâche d’Akunda (rang 3)"] = {
252435,
},
["Technique d’herboristerie : Bise-d’hiver (rang 1)"] = {
252436,
},
["Technique d’herboristerie : Bise-d’hiver (rang 2)"] = {
252437,
},
["Technique d’herboristerie : Bise-d’hiver (rang 3)"] = {
252439,
},
["Technique d’herboristerie : Pollen de sirène (rang 1)"] = {
252440,
},
["Technique d’herboristerie : Pollen de sirène (rang 2)"] = {
252441,
},
["Technique d’herboristerie : Pollen de sirène (rang 3)"] = {
252442,
},
["Technique d’herboristerie : Brin-de-mer (rang 1)"] = {
252443,
},
["Technique d’herboristerie : Brin-de-mer (rang 2)"] = {
252444,
},
["Technique d’herboristerie : Brin-de-mer (rang 3)"] = {
252445,
},
["Technique d’herboristerie : Ancoracée (rang 1)"] = {
252446,
},
["Technique d’herboristerie : Ancoracée (rang 2)"] = {
252447,
},
["Technique d’herboristerie : Ancoracée (rang 3)"] = {
252448,
},
["Cosmetic - Chef's Hat visual for Troggs"] = {
252449,
},
["Explosion écrasante"] = {
252450,
252451,
252453,
},
["Frappe de zélote"] = {
252454,
},
["Poing gangrené"] = {
252460,
},
["Coup de chasseur corrompu"] = {
252461,
},
["Cosmetic Fade In"] = {
252464,
},
["Enchaînement de bourreau"] = {
252465,
},
["Déflagration de lumière"] = {
252468,
252469,
},
["Bunker Call Down"] = {
252471,
},
["Force ténébreuse"] = {
252473,
299051,
299055,
299056,
299061,
330890,
},
["Écrasement ombreux"] = {
252474,
254079,
254091,
254092,
272478,
272485,
272488,
},
["Trait d'effroi"] = {
252476,
},
["AI Cast - Moving"] = {
252478,
330066,
},
["Tourment d'Aman'Thul"] = {
252479,
259068,
},
["Tethered Goods Visual (Barrel)"] = {
252480,
},
["Rayon de la corde de Kul Tiras"] = {
252481,
252554,
},
["Marchandises attachées"] = {
252484,
},
["Feindre la mort permanent (flaque de sang et mouches, pas d’animation)"] = {
252486,
},
["Paradoxe temporel"] = {
252487,
},
["Synchronicité"] = {
252490,
},
["Départ du trajet offensif"] = {
252493,
},
["Retour à l'accostage de l'Espoir"] = {
252494,
},
["Cancel Piloting Aura"] = {
252495,
},
["Enter Antorus Credit"] = {
252497,
},
["Infusion d'acide"] = {
252501,
},
["Forgeage"] = {
252506,
252507,
},
["Le Paraxis"] = {
252508,
},
["Bouclier de la Lumière"] = {
252509,
252832,
252973,
},
["Regard des Titans"] = {
252514,
252515,
},
["Les disques de Norgannon"] = {
252516,
},
["Le rituel de la chauve-souris"] = {
252517,
252780,
},
["Activer la faille fumante"] = {
252518,
},
["Tir du Vide"] = {
252519,
470747,
470750,
1220965,
1220966,
1233772,
1260724,
},
["Griffe sombre"] = {
252521,
278919,
397931,
},
["Activer la faille exothermique"] = {
252522,
},
["Life Cosmetic Spell"] = {
252523,
},
["Make Interactible Area"] = {
252525,
},
["Scories brûlantes"] = {
252526,
252528,
252531,
252533,
},
["Quête masquée"] = {
252527,
},
["Chevrotement du Vide"] = {
252529,
},
["Placage ombreux"] = {
252534,
},
["Abandon - Sneaking into Shaldra'mah"] = {
252535,
252853,
252855,
},
["Tethered Goods Visual (Pool Pony)"] = {
252537,
},
["Vortex ombreux"] = {
252539,
252556,
1259772,
1259777,
1259779,
1264309,
},
["Remplissage de la gourde"] = {
252541,
276940,
},
["Souffleur de feuilles"] = {
252542,
},
["Lumière d'Absolarn"] = {
252543,
252545,
252546,
252547,
},
["Tethered Goods Visual (Crate)"] = {
252548,
},
["Flammes de Ruvaraad"] = {
252549,
252550,
252551,
252552,
256415,
},
["Tethered Goods Visual (Bobber)"] = {
252553,
},
["Marchandises attachées - Terminé"] = {
252558,
},
["Saisir les herbes"] = {
252561,
},
["Saisir les viscères"] = {
252562,
},
["Saisir les céréales"] = {
252563,
},
["Saisir le maccarbre"] = {
252564,
},
["Marchandises attachées retirées- Tonneau"] = {
252565,
},
["Saisir les os"] = {
252566,
},
["Lien de Thun’ka"] = {
252567,
},
["Saisir les parchemins"] = {
252568,
},
["Fin de la transition"] = {
252570,
},
["Saisir le fruit"] = {
252572,
},
["Expéditions de Krokuun"] = {
252573,
},
["Expéditions du bastion de Nath'raxas"] = {
252574,
},
["Expéditions des étendues Antoréennes"] = {
252576,
},
["Bourrasque destructrice"] = {
252577,
391115,
},
["Vent tourbillonnant"] = {
252580,
468439,
468440,
468442,
471805,
1213229,
1213233,
1279961,
1279996,
},
["Invocation d'un élémentaire explosif"] = {
252581,
},
["Hypnotiser"] = {
252582,
},
["Signal aux griffons"] = {
252583,
},
["Force Cast: Summon Tethered Barrel"] = {
252587,
},
["Conversation - seigneur des maléfices Raal"] = {
252588,
},
["Invocation de poisson suffocant"] = {
252592,
},
["Visuel de poisson suffocant"] = {
252594,
},
["Bénédiction de Zardrax"] = {
252597,
252601,
},
["Invocation d’Eddie Norwington"] = {
252598,
},
["Eddie est proche"] = {
252599,
},
["Naissance sanglante"] = {
252603,
266269,
},
["Culte de Zardrax"] = {
252605,
},
["Vol vers le Sentinax"] = {
252613,
},
["Balise cosmique"] = {
252616,
},
["Renforcement du sang"] = {
252618,
253682,
261517,
271577,
271578,
},
["Énergie tumultueuse"] = {
252625,
},
["Renverser le totem"] = {
252627,
},
["Téléportation : Siège du triumvirat"] = {
252631,
},
["Expéditions d’Érédath"] = {
252632,
},
["Retrait des offrandes"] = {
252633,
},
["Châtaigne"] = {
252635,
374600,
},
["Meute guerrière"] = {
252636,
252638,
275792,
},
["Marchandises attachées retirées - Poney gonflable"] = {
252639,
},
["Saut de poney"] = {
252642,
},
["Force Cast: Pony Bounce"] = {
252643,
},
["Renforcer Zardrax"] = {
252644,
},
["Marchandises attachées retirées - Caisse"] = {
252645,
},
["Force Cast: Summon Crate Contents"] = {
252646,
},
["Terrie - Decal Test - For Engineering"] = {
252647,
},
["Invocation de contenu de caisse"] = {
252650,
},
["Marchandises attachées retirées - Flotteur"] = {
252652,
},
["Invocation de crabe"] = {
252653,
},
["Taupe mécanique"] = {
252654,
265225,
381847,
381852,
389798,
389835,
390156,
1223742,
},
["Invoque un rayon divin"] = {
252655,
},
["Renforcement des adorateurs"] = {
252658,
},
["Ecart indicible"] = {
252659,
},
["Lame enduite de venin"] = {
252661,
252666,
1289263,
},
["Courroux d'Argus"] = {
252663,
},
["Credit - Offering Given"] = {
252667,
},
["Fureur des érédars"] = {
252668,
252669,
},
["Offering - Entrails"] = {
252671,
},
["Iris ardent"] = {
252672,
},
["Offering - Wicker"] = {
252675,
},
["Terrie - Decal Test - For Engineering (Blendadd)"] = {
252676,
},
["Offering - Bones"] = {
252677,
},
["Offering - Herbs"] = {
252679,
},
["Offering - Grain"] = {
252682,
},
["Offering - Scrolls"] = {
252686,
},
["Frappe croc-venin"] = {
252687,
},
["Chevaucher le saurolisque"] = {
252688,
},
["Poix combustible"] = {
252690,
252691,
},
["Coup surgissant"] = {
252692,
265678,
},
["Tambours"] = {
252693,
1301398,
1301402,
},
["Récolte de sang"] = {
252696,
254762,
261751,
},
["Gaz nocif des marais"] = {
252697,
281034,
},
["Explosion sanglante de totem"] = {
252700,
},
["Uppercut colossal"] = {
252701,
},
["Hachage"] = {
252705,
450830,
1232311,
1243821,
},
["Renforcer la sorcière"] = {
252706,
},
["Rayon cosmique"] = {
252707,
252729,
},
["Projection du Vide"] = {
252708,
297959,
303563,
1299284,
},
["Lacération des ombres"] = {
252709,
},
["Conduit du Vide"] = {
252714,
252716,
299180,
299181,
299215,
299216,
299217,
299226,
299265,
299266,
},
["Brûler le monticule de squelettes"] = {
252718,
},
["Perception des organes vitaux"] = {
252719,
},
["Heurt ténébreux"] = {
252721,
441792,
},
["Explosion obscure"] = {
252722,
326837,
},
["Feu de joie 6FX"] = {
252723,
},
["Brouette de mojo"] = {
252724,
},
["Égide de la Lumière"] = {
252725,
},
["Égide flamboyante"] = {
252727,
374812,
374839,
374842,
374846,
375046,
377165,
377170,
377172,
377174,
377175,
377176,
377185,
377186,
392626,
392666,
},
["Affaiblissement"] = {
252730,
336060,
376834,
378079,
378080,
413470,
421009,
1228290,
1278768,
1283065,
1283069,
1283070,
},
["Mouvements de l'ombre"] = {
252732,
},
["Garde d’honneur somnolent"] = {
252737,
},
["Taillade ombreuse"] = {
252738,
},
["Ténèbres incisives"] = {
252748,
455104,
},
["Persistance"] = {
252749,
},
["Balafre sanglante"] = {
252750,
},
["Propulsion"] = {
252751,
269900,
323390,
},
["Prédateur dominant"] = {
252752,
255984,
1223813,
1277025,
},
["Totem de Sumber"] = {
252754,
},
["Expéditions de la terrasse de Kil'jaeden"] = {
252755,
},
["Talon Firing at Battle Suit Cosmetic"] = {
252756,
252759,
},
["Choix du Loa"] = {
252757,
},
["Expéditions de l’ouest d’Érédath"] = {
252761,
},
["Gonk choisi"] = {
252763,
279561,
},
["Pa’ku choisie"] = {
252764,
279560,
},
["Solstice solaire"] = {
252767,
},
["Pas du Vide"] = {
252771,
450480,
450483,
450497,
450958,
461040,
473215,
473293,
473294,
473295,
1223157,
1227299,
1227355,
1227359,
1227361,
1237205,
1239520,
1239526,
1246916,
},
["Mordillement sombre"] = {
252772,
},
["Attaque des ombres"] = {
252773,
252774,
1251101,
1251102,
1251121,
},
["Cri du Vide"] = {
252775,
1217171,
},
["Dompteur du feu"] = {
252778,
},
["Effondrement de l'ombre"] = {
252779,
},
["Maléfice instable"] = {
252781,
252845,
279118,
},
["Rejeter l’offre de Zardrax"] = {
252782,
},
["Crac"] = {
252783,
320655,
330636,
389572,
393609,
460977,
471185,
1295398,
},
["Ping : élémentaire au totem d’eau"] = {
252786,
},
["Battle Suit Cosmetic Bombardment"] = {
252787,
252789,
252791,
252792,
},
["Jo’chunga parle"] = {
252788,
},
["Lumière foudroyante"] = {
252799,
252801,
},
["Jo’chunga a terminé"] = {
252800,
},
["Suivre Jo’chunga"] = {
252802,
},
["Vaudou affaibli"] = {
252804,
252829,
},
["Impulsion de la Lumière"] = {
252827,
252828,
},
["Restauration d’élémentaire"] = {
252831,
},
["Event - Wickerite Chant"] = {
252836,
},
["Image miroir de Zardrax"] = {
252840,
},
["Projections de Zardrax"] = {
252842,
},
["Invocation d’images miroir"] = {
252843,
252851,
252852,
315111,
},
["Halo de la Lumière"] = {
252844,
252850,
252854,
},
["Cavalcade précipitée"] = {
252847,
},
["Concentration rayonnante"] = {
252848,
454558,
454559,
454560,
454782,
463108,
},
["Signe du consulaire"] = {
252858,
},
["Signe de l'érudit"] = {
252863,
},
["Remise en eau"] = {
252868,
},
["Signe de l'Éveilleur"] = {
252869,
},
["Attraper une larve"] = {
252871,
449228,
},
["Bonus aléatoires"] = {
252876,
},
["Couvert d’abeilles !"] = {
252877,
},
["Battle Suit Firing at Talon Cosmetic"] = {
252878,
252880,
},
["Credit - Edwin Saved"] = {
252881,
},
["Poing du redresseur de torts"] = {
252885,
},
["Ténèbres chaotiques"] = {
252888,
252896,
252897,
},
["Aura de statue bleue"] = {
252902,
},
["Aura de statue rouge"] = {
252903,
},
["Aura de statue jaune"] = {
252904,
},
["Invocation d’image miroir"] = {
252908,
315121,
315122,
315123,
315124,
315125,
},
["Projection fantomatique"] = {
252911,
1250975,
1285430,
},
["Image miroir détruite"] = {
252913,
},
["Breuvage expérimental"] = {
252914,
},
["Chagrins noirs"] = {
252922,
},
["Explosion de venin"] = {
252923,
},
["Flammes d'Antorus"] = {
252926,
},
["Infusion alchimique"] = {
252927,
},
["Thal'kiel's Conversation"] = {
252928,
},
["Conviction du Sabbat"] = {
252929,
},
["Serpent (cosmétique)"] = {
252930,
},
["Argus - Thal'kiel - 01"] = {
252935,
252937,
},
["Agonie tourmentée"] = {
252938,
256807,
},
["Piège de Thun’ka"] = {
252939,
},
["Argus - Thal'kiel - 02"] = {
252940,
252941,
},
["Argus - Thal'kiel - 03"] = {
252942,
252943,
},
["Argus - Thal'kiel - 04"] = {
252944,
252945,
},
["Seat - Thal'kiel - 01"] = {
252947,
252948,
},
["Bannissement du Vide"] = {
252949,
},
["Seat - Thal'kiel - 02"] = {
252951,
252952,
},
["Seat - Thal'kiel - 03"] = {
252953,
252954,
},
["Raid - Thal'kiel - 01"] = {
252955,
252956,
},
["Raid - Thal'kiel - 02"] = {
252957,
252958,
},
["Generic - Spawn Alpha w/ Yellow Vertex Glow (50%)"] = {
252959,
},
["Raid - Thal'kiel - 03"] = {
252960,
252961,
},
["Raid - Thal'kiel - 04"] = {
252962,
252963,
},
["Raid - Thal'kiel - 05"] = {
252964,
252965,
},
["Raid - Thal'kiel - 06"] = {
252966,
252967,
},
["Raptor de guerre"] = {
252968,
},
["Argus - Xal'atath - 01"] = {
252969,
252970,
},
["Argus - Xal'atath - 02"] = {
252971,
252972,
},
["Argus - Xal'atath - 03"] = {
252974,
252975,
},
["Argus - Xal'atath - 04"] = {
252976,
252977,
},
["Argus - Xal'atath - 05"] = {
252978,
252979,
},
["Seat - Xal'atath - 01"] = {
252980,
252981,
},
["Seat - Xal'atath - 02"] = {
252982,
252983,
},
["Seat - Xal'atath - 03"] = {
252984,
252985,
},
["Raid - Xal'atath - 01"] = {
252986,
252987,
254913,
254914,
254915,
254916,
254917,
254918,
254921,
254922,
254923,
254925,
},
["Raid - Xal'atath - 02"] = {
252988,
252993,
},
["Raid - Xal'atath - 03"] = {
252989,
252994,
},
["Raid - Xal'atath - 04"] = {
252990,
252995,
},
["Raid - Xal'atath - 05"] = {
252991,
252996,
},
["Raid - Xal'atath - 06"] = {
252992,
252997,
},
["Bug ID: 501763"] = {
252998,
},
["Foule-ruines améthyste"] = {
253004,
},
["Foule-ruines béryl"] = {
253005,
},
["Foule-ruines brun-roux"] = {
253006,
},
["Foule-ruines céruléen"] = {
253007,
},
["Foule-ruines acajou"] = {
253008,
},
["Incantation IA - Invocation de Thun’ka le Flétrisseur"] = {
253009,
},
["Profaner le sanctuaire"] = {
253010,
253029,
},
["Activation de la réaction d'Alleria"] = {
253013,
},
["Rage de Gul'dan"] = {
253014,
},
["Présence du commandant"] = {
253015,
253023,
315168,
315309,
},
["L’inévitable"] = {
253021,
},
["Retardement de l'inévitable"] = {
253026,
},
["Entaille cherche-sang"] = {
253028,
},
["Coup de harpon"] = {
253030,
},
["Rejoindre le groupe de l’invocateur"] = {
253031,
},
["Appel du pterreurdactyle"] = {
253041,
281048,
},
["S’exercer à la Charge"] = {
253044,
},
["Hommage à Thun’ka"] = {
253045,
},
["Dépecé"] = {
253046,
},
["Libération (JdR)"] = {
253047,
},
["Déclenchement du colosse"] = {
253053,
253067,
253091,
},
["Foule-chaos affolé"] = {
253058,
},
["Battle Suit Firing at Fel Reaver Cosmetic"] = {
253060,
253062,
253066,
},
["Déflagration stellaire"] = {
253061,
},
["Incantation IA - Communion"] = {
253063,
253766,
},
["Arc rapace"] = {
253064,
},
["Prophétie de calamité"] = {
253068,
},
["Lumière salutaire"] = {
253070,
253073,
},
["Exposer les blessures"] = {
253077,
},
["Enchaînement féroce"] = {
253079,
1217524,
},
["Chevaucher Rose"] = {
253086,
290230,
},
["Molosse ombreux antoréen"] = {
253087,
},
["Molosse embrasé antoréen"] = {
253088,
},
["Collision démoniaque"] = {
253089,
},
["Frappe des glaives"] = {
253094,
253095,
},
["Flamme ravivée"] = {
253101,
351385,
},
["Retour à Dazar’alor"] = {
253104,
},
["Raie de mana éclatante"] = {
253106,
},
["Raie de mana diaprée"] = {
253107,
},
["Raie de mana gangreluisante"] = {
253108,
},
["Raie de mana scintillante"] = {
253109,
},
["Plaques de sabots durcies en monélite"] = {
253110,
267557,
267558,
286015,
286016,
},
["Étriers durcis en monélite"] = {
253112,
267559,
267560,
286017,
286018,
},
["Bouclier durci en monélite"] = {
253113,
},
["Bouclier tempête-d’acier"] = {
253116,
253117,
253118,
},
["Ceinturon renforcé"] = {
253119,
332618,
},
["Discombobulateur magnétique"] = {
253122,
},
["Sabre d’abordage durci en monélite"] = {
253125,
},
["9.0 Blacksmithing - Modified Crafting Reagent 02"] = {
253129,
},
["Fracasseur durci en monélite"] = {
253132,
},
["Claymore durcie en monélite"] = {
253135,
},
["Perforeuse durcie en monélite"] = {
253138,
},
["Arme d’hast durcie en monélite"] = {
253141,
},
["Sorcelame du combattant honorable"] = {
253144,
253149,
256786,
},
["Marteau de forge khaz’gorien"] = {
253145,
},
["Régulateur de comportement de précision"] = {
253150,
253151,
253152,
},
["Dague tempête-d’acier"] = {
253156,
253157,
253158,
},
["Lance tempête-d’acier"] = {
253159,
253160,
253161,
},
["Cuirasse durcie en monélite"] = {
253162,
},
["Bottes durcies en monélite"] = {
253165,
},
["Gantelets durcis en monélite"] = {
253168,
},
["Heaume durci en monélite"] = {
253171,
},
["Grèves durcies en monélite"] = {
253174,
},
["Espauliers durcis en monélite"] = {
253177,
},
["Sangle durcie en monélite"] = {
253180,
},
["Garde-bras durcis en monélite"] = {
253183,
},
["Garde-jambes tempête-d’acier"] = {
253186,
},
["Garde-jambes tempête-d’acier imprégnés"] = {
253187,
},
["Garde-jambes tempête-d’acier blasonnés"] = {
253188,
},
["Pacte des shivans"] = {
253189,
253203,
},
["Ceinturon tempête-d’acier"] = {
253190,
},
["Ceinturon tempête-d’acier imprégné"] = {
253191,
},
["Ceinturon tempête-d’acier blasonné"] = {
253192,
},
["Fermeture des portails"] = {
253198,
253199,
},
["Télébombe gnome"] = {
253200,
},
["Marteau khaz’gorien - Réparation"] = {
253201,
},
["Provoquer serre-du-ciel"] = {
253204,
},
["Khaz'gorian Hammer - Aura (DNT)"] = {
253205,
296048,
},
["Ping de prêtresse"] = {
253208,
253209,
253212,
},
["Consumation de flamme"] = {
253211,
444088,
444089,
445495,
},
["Atterrissage d'armure de combat"] = {
253214,
253832,
},
["Éclair pyrotechnique"] = {
253217,
},
["Renforcement d'effigie"] = {
253223,
},
["En intérieur"] = {
253226,
327177,
330891,
},
["Tenue de cavalier"] = {
253231,
258649,
},
["Lancement de la transformation d'Alleria en Elfe du Vide"] = {
253233,
253234,
},
["Invocation de Majo"] = {
253237,
},
["Assaut impitoyable"] = {
253239,
253279,
344956,
344957,
409983,
},
["Check if part 2 quests have all been completed"] = {
253241,
},
["Prototype de décimateur de personnel"] = {
253242,
253243,
255629,
},
["Éviscérer"] = {
253245,
279511,
279512,
332792,
1251228,
},
["Invocation de Joma"] = {
253247,
},
["Bombardement de la Légion"] = {
253248,
255712,
255713,
255724,
256119,
256120,
256135,
256325,
256327,
257364,
257376,
},
["Application du noyau de matrice - Sort de couverture"] = {
253250,
},
["Retrait du noyau de matrice - Sort de couverture"] = {
253252,
},
["Explosion arctique"] = {
253257,
420171,
},
["Vitalité réverbérante"] = {
253258,
},
["Cycle de la Légion"] = {
253259,
253260,
},
["Ferveur de la Légion"] = {
253261,
},
["Amplification spirituelle"] = {
253262,
},
["Rupturing Singularity Stalker Visual"] = {
253267,
},
["Boucle vertueuse"] = {
253268,
253269,
405633,
1270061,
1270062,
1270064,
},
["Peur de Poz’ga"] = {
253271,
253272,
},
["Accepter la quête validée"] = {
253274,
258666,
262110,
272917,
273440,
289392,
298984,
325309,
329079,
330507,
352591,
},
["Clé de Tarratus"] = {
253282,
255924,
256046,
256092,
},
["Donner le poisson"] = {
253283,
454448,
},
["Agonie vivifiante"] = {
253284,
255980,
255981,
},
["Garde-temps du Patriarche"] = {
253285,
253287,
253288,
255932,
},
["Chevauchée de Majo"] = {
253294,
},
["Embarquer - trajet 002"] = {
253298,
},
["Vivacité de la pensée"] = {
253299,
},
["Teleport Visuals"] = {
253303,
},
["Corruption de Shatug"] = {
253304,
253307,
},
["Flammes de F'harg"] = {
253305,
253308,
},
["Convulsion de foudre"] = {
253309,
256067,
},
["Visuel de coup de harpon"] = {
253319,
},
["Écho de Gorshalach"] = {
253326,
253327,
255672,
256647,
},
["Héritage de Gorshalach"] = {
253329,
255673,
255987,
},
["Bouclier de redresseur de torts"] = {
253331,
},
["Gisement de monélite"] = {
253333,
253334,
253335,
},
["Gisement de foudrargent"] = {
253336,
253337,
253338,
},
["Gisement de platine"] = {
253339,
253340,
253341,
},
["Veine de monélite"] = {
253342,
253343,
253344,
},
["Veine de foudrargent"] = {
253345,
253346,
253347,
},
["Technique de minage : gisement de monélite (rang 1)"] = {
253349,
},
["Technique de minage : gisement de monélite (rang 2)"] = {
253350,
},
["Technique de minage : gisement de monélite (rang 3)"] = {
253351,
},
["Technique de minage : gisement de foudrargent (rang 1)"] = {
253352,
},
["Technique de minage : gisement de foudrargent (rang 2)"] = {
253353,
},
["Technique de minage : gisement de foudrargent (rang 3)"] = {
253354,
},
["Technique de minage : gisement de platine (rang 1)"] = {
253355,
},
["Technique de minage : gisement de platine (rang 2)"] = {
253356,
},
["Technique de minage : gisement de platine (rang 3)"] = {
253357,
},
["Technique de minage : veine de monélite (rang 1)"] = {
253358,
},
["Technique de minage : veine de monélite (rang 2)"] = {
253359,
},
["Technique de minage : veine de monélite (rang 3)"] = {
253360,
},
["Technique de minage : veine de foudrargent (rang 1)"] = {
253361,
},
["Technique de minage : veine de foudrargent (rang 2)"] = {
253362,
},
["Technique de minage : veine de foudrargent (rang 3)"] = {
253363,
},
["Equipement de Krokuun"] = {
253365,
},
["Voiles de dévastation"] = {
253367,
},
["Missions de Krokuun"] = {
253368,
},
["Équipement d’Érédath"] = {
253369,
},
["Missions d’Érédath"] = {
253370,
},
["Construire un barrage de rocherouge"] = {
253373,
},
["Téléportation : molosses de Sargeras"] = {
253374,
},
["Equipement de Sancteforge"] = {
253375,
},
["Missions sancteforge"] = {
253376,
},
["Téléportation : conseil de guerre"] = {
253377,
},
["Téléportation : Hasabel la Garde-portail"] = {
253378,
},
["Téléportation : Eonar"] = {
253379,
},
["Téléportation : Imonar le Chasseur d'âmes"] = {
253380,
},
["Maître des runes"] = {
253381,
},
["Ancien combattant"] = {
253382,
},
["Lame lestée"] = {
253383,
347227,
},
["Annuler Assaut psychique"] = {
253386,
},
["Malédiction de Jani"] = {
253391,
253420,
262388,
262414,
262574,
262575,
263002,
263003,
266309,
266311,
268290,
268291,
},
["Bop"] = {
253396,
446024,
449347,
},
["Communion avec Jani"] = {
253397,
262169,
262409,
262563,
262918,
262933,
262954,
262971,
262978,
262998,
266123,
266165,
266189,
266283,
268252,
289079,
294105,
},
["Mordre Nokano"] = {
253398,
},
["Cascade de la mort"] = {
253401,
253402,
253403,
253404,
},
["Drain d'essence de Titan"] = {
253405,
},
["Détruit"] = {
253406,
377941,
390443,
438437,
447513,
},
["Recueillir de l’énergie"] = {
253407,
},
["Balise sancteforge : étendues Dévastées"] = {
253409,
},
["Balise sancteforge : étendues Antoréennes"] = {
253410,
},
["Eonar Cosmetic Globe"] = {
253411,
},
["Balise sancteforge : Prise de la Lumière"] = {
253412,
},
["Balise sancteforge : la tanière Dérobée"] = {
253413,
},
["Curse of Jani Wrap Up"] = {
253414,
253415,
268292,
268293,
},
["Ping de chien - Va chercher"] = {
253419,
},
["Téléportation : Kin'garoth"] = {
253421,
},
["Téléportation : Sabbat des shivarra"] = {
253422,
},
["Téléportation : Varimathras"] = {
253423,
},
["Téléportation : Aggramar"] = {
253424,
},
["Téléportation : Argus l'Annihilateur"] = {
253425,
},
["Annulation de l'approche du boss Aggramar"] = {
253426,
},
["Kill Credit: Meerah"] = {
253427,
265470,
},
["Mur de fer"] = {
253428,
},
["Impulsion fulminante"] = {
253429,
253520,
253538,
},
["Corruption de masse"] = {
253431,
},
["Rêveur"] = {
253432,
},
["Éveillé"] = {
253434,
256049,
365575,
},
["Exaucements"] = {
253437,
391387,
394289,
},
["Cosmetic Life Beam"] = {
253438,
},
["Création de générateur de portail de marcheur du Néant"] = {
253439,
},
["Ombres létales"] = {
253440,
},
["Accepter TH"] = {
253441,
253444,
253446,
263435,
263452,
},
["Terminer TH"] = {
253442,
253445,
253447,
263437,
263454,
},
["Espoir impérissable"] = {
253443,
},
["Brume tranquille"] = {
253448,
},
["Visuel de lancer de bolas"] = {
253495,
},
["Publicité : je suis un personnage-joueur, suivez-moi"] = {
253496,
},
["Invocation du seigneur Kennings"] = {
253497,
},
["Style"] = {
253498,
},
["Communion avec Jani - Nettoyage"] = {
253499,
262170,
262921,
262955,
262956,
262973,
262974,
262979,
262981,
262999,
266125,
266126,
},
["Invocation de Cooper"] = {
253500,
284350,
},
["Kennings est proche"] = {
253501,
},
["Déluge de l'assassin"] = {
253502,
},
["_JKL - Mirror Player Visual Test"] = {
253503,
},
["Renforcement de meute guerrière"] = {
253507,
},
["Déluge de l’Ombre"] = {
253509,
253510,
},
["Mot de soins"] = {
253512,
253517,
},
["Système d’occultation gnome"] = {
253513,
},
["Hexamorsure"] = {
253516,
},
["Sommeil de Trogg"] = {
253518,
},
["Heroic Leap"] = {
253519,
253521,
},
["Appel de la vie"] = {
253522,
383133,
383135,
},
["Téléportation : Antorus, le Trône ardent"] = {
253524,
},
["Coup du vigilant"] = {
253527,
},
["Mur du défenseur"] = {
253528,
253535,
},
["Annuler l’incantation Chevauchée de Cooper"] = {
253529,
},
["Cible de l’invocation de corruption - Côté champ de bataille"] = {
253533,
},
["Bombardement infernal"] = {
253537,
253541,
253542,
253543,
253559,
253560,
253561,
},
["Chargée"] = {
253539,
253546,
253547,
253549,
253550,
},
["Aura maître de spectacle équestre"] = {
253540,
},
["Mantelet de Bwonsamdi"] = {
253544,
253548,
},
["Fin inéluctable"] = {
253545,
253554,
287333,
288576,
454434,
1261409,
},
["Points pour les cibles gnolles"] = {
253551,
253591,
},
["General Trigger 22"] = {
253556,
},
["General Trigger 33"] = {
253557,
},
["General Trigger 44"] = {
253558,
},
["Etoile funeste"] = {
253563,
253568,
253571,
},
["Invocation de Bella"] = {
253565,
253720,
},
["Porter un chapeau de sporticule"] = {
253566,
},
["Négocier"] = {
253567,
},
["Particule de puissance titanesque"] = {
253569,
253580,
},
["Interaction de classe"] = {
253572,
},
["Interaction de sporticule"] = {
253573,
},
["Roulade ranishu"] = {
253574,
262456,
},
["Fourrure régénératrice"] = {
253575,
},
["Invocation d’un esprit d’acolyte"] = {
253576,
},
["Cible de l’invocation de corruption - Côté du lanceur de sorts"] = {
253577,
},
["Éclair de chi"] = {
253581,
},
["Copy Cosmetic Life Beam"] = {
253585,
},
["Offrande de Jorak"] = {
253587,
},
["Explosion fulminante"] = {
253588,
303885,
303886,
},
["Apparition d'hologramme"] = {
253589,
},
["Froideur de la mort"] = {
253590,
},
["Assaut inexorable"] = {
253593,
253594,
253595,
253597,
281043,
},
["Mort de Magura"] = {
253596,
},
["Brûlure d'âme"] = {
253599,
253600,
253601,
},
["Imprégnation corruptrice"] = {
253602,
372674,
372711,
396101,
},
["Achievement Trigger"] = {
253604,
},
["Donjon d'Argus - Expédition de donjon - Créature de donjon - Intro 01"] = {
253608,
},
["Argus Dungeon WQ Dungeon Creature Intro 02"] = {
253615,
},
["Argus Dungeon WQ Dungeon Creature Intro 03"] = {
253616,
},
["Argus Dungeon WQ Dungeon Rift Intro 01"] = {
253617,
},
["Argus Dungeon WQ Dungeon Rift Intro 02"] = {
253618,
},
["Argus Dungeon WQ Dungeon Creature Outro 01"] = {
253619,
},
["Argus Dungeon WQ Dungeon Creature Outro 02"] = {
253620,
},
["Argus Dungeon WQ Dungeon Creature Outro 03"] = {
253621,
},
["Argus Dungeon WQ Dungeon Rift Outro 01"] = {
253622,
},
["Argus Dungeon WQ Dungeon Rift Outro 02"] = {
253623,
},
["Dummy - Can Fite"] = {
253630,
253635,
},
["Téléportation de la marche de la Légion"] = {
253636,
},
["Aile-ensorcelée pourpre"] = {
253639,
},
["Hanging Fiend Trigger"] = {
253642,
253732,
},
["Lancer scénario de déblocage"] = {
253643,
253751,
255266,
273325,
274462,
279743,
279815,
},
["Téléporter les personnages-joueurs à la surface d’Érédath"] = {
253646,
254212,
254899,
},
["Doigts effrayants"] = {
253656,
},
["Sensation effrayante"] = {
253657,
},
["Saignant ou à point - Nettoyage"] = {
253658,
},
["Commencer la démonstration hippique"] = {
253659,
},
["Grince-dents caustique"] = {
253660,
},
["Gueule-écumante cramoisie"] = {
253661,
},
["Crache-acide"] = {
253662,
},
["Fermeture de fissure"] = {
253663,
364952,
},
["Invocation d'un véhicule P Vis"] = {
253668,
},
["Invocation d'un adversaire"] = {
253669,
255336,
},
["Despawn Ping"] = {
253670,
275248,
},
["Résultat"] = {
253689,
376285,
},
["Glyphe de torture"] = {
253699,
},
["Grimpeur d’os"] = {
253702,
},
["Bannissement du porte-destin"] = {
253706,
253707,
253727,
},
["Liens torturés"] = {
253708,
},
["Ortie d'eau douce"] = {
253711,
},
["Couardise"] = {
253714,
253723,
253873,
259911,
263115,
},
["Credit - Supplies Recovered"] = {
253716,
},
["Credit - Barrel Recovered"] = {
253717,
},
["Credit - Lockbox Recovered"] = {
253718,
},
["Credit - Bucket Recovered"] = {
253719,
},
["Rempart de juju"] = {
253721,
258653,
268931,
},
["Obtenir le score du cavalier"] = {
253722,
},
["Invocation de cible gnolle"] = {
253726,
},
["Vision antérieure"] = {
253728,
342968,
345324,
345345,
384861,
384862,
384863,
384864,
384865,
},
["Module de réorigination"] = {
253729,
256389,
},
["Givrebise"] = {
253730,
256537,
},
["Vision postérieure"] = {
253733,
},
["Vision intérieure"] = {
253735,
},
["Dérobade dimensionnelle"] = {
253736,
253737,
253739,
254063,
},
["Vision supérieure"] = {
253738,
253877,
253879,
253882,
253885,
253886,
253887,
355989,
355991,
},
["Au centre du rituel des ténèbres - Rune 1"] = {
253740,
},
["Hanging Fiend Cosmetic"] = {
253741,
253742,
},
["Au centre du rituel des ténèbres - Rune 2"] = {
253743,
},
["Au centre du rituel des ténèbres - Rune 3"] = {
253744,
},
["Invocation de masse de cibles gnolles"] = {
253746,
},
["Lancer de caillou"] = {
253749,
280554,
280556,
462168,
1214199,
},
["Sentiment d'effroi"] = {
253752,
253753,
253757,
253759,
},
["Orbe de vie"] = {
253754,
254155,
254156,
254157,
254158,
},
["Bloqueur de conversation"] = {
253762,
},
["000"] = {
253764,
},
["Doug Test - Reorigination Module"] = {
253769,
},
["Akunda parle"] = {
253770,
},
["Contrôle actif 1"] = {
253775,
},
["Contrôle inactif 1"] = {
253779,
},
["Contrôle actif 2"] = {
253780,
},
["Contrôle actif 3"] = {
253781,
},
["Contrôle inactif 2"] = {
253782,
},
["Contrôle inactif 3"] = {
253783,
},
["Déguisement de collectionneur langue-de-wyrm"] = {
253784,
},
["Minitron"] = {
253788,
},
["La danse du Vide"] = {
253789,
},
["Expérience abandonnée"] = {
253790,
},
["Griffe du Vide"] = {
253793,
253797,
467908,
},
["Feindre la mort permanent (assis au sol, impossible à pister, insensible)"] = {
253798,
},
["Cliquemâchoire"] = {
253799,
},
["Chasseur du Vide"] = {
253802,
1215372,
},
["Afflux sanguin"] = {
253803,
384361,
384362,
1254826,
},
["Sœur du nid du Crépuscule"] = {
253805,
},
["Étreinte du Vide"] = {
253807,
253808,
282738,
283012,
283053,
283156,
283665,
284733,
284734,
286769,
286770,
295174,
312933,
432781,
432799,
432903,
435041,
438848,
445902,
449625,
456468,
1253234,
1253238,
},
["Courant lié"] = {
253809,
},
["Séide sans-visage"] = {
253813,
},
["Prince zéphyrien"] = {
253816,
},
["Raf'al"] = {
253818,
},
["Forme ombreuse"] = {
253819,
253825,
253826,
1290152,
},
["Décharge cuisante"] = {
253827,
269889,
269891,
},
["Appel d'armure de combat"] = {
253829,
253830,
253935,
253936,
},
["Cuisson minute"] = {
253831,
},
["7.3 Follower Equipment - Argus - Felbroken - Less Than 16"] = {
253837,
},
["7.3 Follower Equipment - Argus - Felbroken - Minions"] = {
253838,
},
["7.3 Follower Equipment - Argus - Felbroken - Mission Duration"] = {
253839,
},
["7.3 Follower Equipment - Argus - Felbroken - Spell"] = {
253840,
},
["7.3 Follower Equipment - Argus - Lightforged - Hazards"] = {
253841,
},
["7.3 Follower Equipment - Argus - Lightforged - Spells"] = {
253842,
},
["7.3 Follower Equipment - Argus - Voidscarred - All Missions"] = {
253843,
},
["7.3 Follower Equipment - Argus - Voidscarred - Hazards"] = {
253844,
},
["7.3 Follower Equipment - Argus - Voidscarred - Minions"] = {
253845,
},
["7.3 Follower Equipment - Argus - Voidscarred - More Than 16"] = {
253846,
},
["Crépuscule funeste"] = {
253849,
253850,
},
["Cor de bataille de la montagne"] = {
253855,
253908,
272923,
},
["Kill Credit: Enter The Eternal Spring"] = {
253856,
},
["Champion du concours du plus gros mangeur"] = {
253860,
},
["Accuser"] = {
253861,
253864,
},
["Roi Miam-Miam"] = {
253863,
},
["FAUX"] = {
253869,
},
["Choisir Long-Croc"] = {
253870,
},
["Réparer le générateur de portail"] = {
253871,
},
["Toucher de G’huun"] = {
253876,
262972,
},
["Choisir Brise-Lames"] = {
253878,
},
["Souffle flétrissant"] = {
253880,
},
["Esprit de Khaz'goroth"] = {
253881,
},
["Dissolve In/Out Test"] = {
253883,
},
["Don des cieux"] = {
253884,
257313,
258646,
},
["Barrage débilitant"] = {
253888,
253890,
253891,
},
["Don des mers"] = {
253889,
257306,
258647,
},
["Brise-Lames meurt"] = {
253892,
},
["Masque ranishu dérobé"] = {
253893,
},
["Insigne du Front argusséen"] = {
253894,
253895,
1249746,
},
["Insigne de l'armée de la Lumière"] = {
253896,
253897,
},
["Long-Croc meurt"] = {
253899,
},
["Force des mers"] = {
253901,
},
["Force des cieux"] = {
253903,
},
["Aura de tâcheron rebelle"] = {
253904,
},
["Déclencheur de tâcheron"] = {
253905,
254077,
},
["Salve faiblissante"] = {
253907,
},
["Téléportation vers le vaisseau de Vishax"] = {
253910,
},
["Téléportation depuis le vaisseau de Vishax"] = {
253911,
},
["Molosse du brasier"] = {
253916,
},
["Reclus braisetoile"] = {
253918,
},
["Destruction de la faune"] = {
253919,
253920,
253922,
253923,
253943,
253945,
253946,
253959,
},
["Surgisseur"] = {
253924,
},
["Griffebrasier infernal"] = {
253925,
},
["Fouette-esprit sans-visage"] = {
253926,
},
["Vrille instable"] = {
253928,
},
["Amalgame de destruction"] = {
253929,
},
["Flamboiement du Vide"] = {
253930,
},
["Retour aux ténèbres"] = {
253933,
253934,
},
["Signal krokul argusséen"] = {
253938,
},
["Bave obscure"] = {
253939,
253940,
253942,
253948,
},
["Révéler"] = {
253947,
254382,
263655,
312732,
333677,
362962,
365803,
373128,
373786,
373980,
376656,
376663,
394292,
412237,
418492,
425627,
1255211,
},
["Esprit d'Aman'Thul"] = {
253949,
},
["Esprit de Norgannon"] = {
253950,
},
["Esprit de Golganneth"] = {
253951,
},
["Kill Credit: Trial Passed"] = {
253954,
},
["Le Trône ardent"] = {
253955,
},
["Cosmetic - Water Beam Channel (with Anim)"] = {
253961,
},
["Tuer une chèvre"] = {
253962,
},
["Eonar Cosmetic Flower Growth"] = {
253964,
},
["Yéti mort"] = {
253965,
},
["Bond spectral"] = {
253966,
253967,
253968,
},
["Rituel maccarbre"] = {
253970,
},
["Hurlement terrorisant"] = {
253971,
449693,
},
["Emetteur de portail instable"] = {
253977,
253992,
},
["Catalyzed - Speed Test"] = {
253980,
},
["Visuel bibliothèque"] = {
253981,
},
["Tenir la viande"] = {
253985,
},
["Masque de mangeur ranishu"] = {
253986,
},
["Soulèvement de poussière"] = {
253988,
253989,
269184,
391627,
},
["Charmé"] = {
253996,
},
["Nourrir le roi Miam-Miam"] = {
253998,
254010,
},
["Avertir les personnages-joueurs d'Éruption du Néant"] = {
253999,
},
["Coup de poignard empoisonné"] = {
254011,
},
["Téléporteur de mascotte des égouts de Dalaran"] = {
254013,
},
["Lier par le sang"] = {
254017,
},
["Annuler le projectile"] = {
254019,
},
["Linceul obscurci"] = {
254020,
254021,
},
["Invocation d’un grouillant ranishu"] = {
254023,
},
["Kill Credit: Trolls Questioned"] = {
254025,
},
["Création d'os de démon"] = {
254030,
},
["Création d'os d'ur'zul"] = {
254031,
},
["Vague de vengeance"] = {
254032,
254034,
254035,
254036,
254038,
},
["Création d'os de diablotin"] = {
254033,
},
["Création d'effigie d'os"] = {
254037,
},
["Parchemin de charge sacrée"] = {
254039,
254040,
},
["Bénédiction de la Lieuse-de-Vie"] = {
254042,
254097,
},
["Hurlement fracassant"] = {
254044,
411309,
},
["Crack Shot!"] = {
254048,
},
["Taille de bateau jouet vrykul"] = {
254050,
},
["Perturbation de charge sacrée"] = {
254051,
},
["Briser la défense"] = {
254053,
},
["Truthguard Area Trigger"] = {
254055,
},
["Haut-de-forme muffin"] = {
254059,
},
["Mordu de muffin !"] = {
254060,
254061,
},
["Saprish du Voile d’hiver"] = {
254068,
},
["Gangrebroyeur glorieux"] = {
254069,
},
["Open Door"] = {
254073,
},
["Varimathras du Voile d’hiver"] = {
254076,
},
["Disgusting Feast Spawn Visual"] = {
254078,
},
["Piège d'énergie arcanique"] = {
254084,
},
["Rune augari"] = {
254086,
},
["Conversation : indications"] = {
254087,
},
["Conversation : zombies"] = {
254088,
},
["Introduction de fourrure ensanglantée"] = {
254090,
},
["Base de tentacule"] = {
254095,
271955,
},
["Mother Rosula Hint Area"] = {
254098,
},
["Invocation de cible zeppelin"] = {
254103,
281187,
},
["Flacon de mojo empoisonné"] = {
254104,
},
["Préparer un festin dégoûtant"] = {
254105,
},
["Boîte d'entités corrompues par le Vide"] = {
254107,
254110,
254112,
254113,
254114,
254115,
254116,
254117,
254118,
},
["Poser le festin dégoûtant"] = {
254108,
},
["Goûter au festin dégoûtant"] = {
254109,
},
["Creuset de Halo-du-Néant"] = {
254111,
},
["Kill Credit: Ranah"] = {
254120,
},
["Donjon : Siège du triumvirat"] = {
254121,
},
["Nuage de confusion"] = {
254122,
254125,
},
["Apparition d’élémentaires"] = {
254124,
},
["Maintain Summon - Alleria"] = {
254126,
},
["Abandon du sort"] = {
254127,
279105,
},
["Parchemin scellé"] = {
254129,
},
["Ejection d'intrus"] = {
254130,
254131,
},
["Pod Passenger Cover"] = {
254132,
},
["Summon Mythic Bats Periodic"] = {
254133,
},
["Mojo empoisonné"] = {
254134,
},
["Éclosion des œufs"] = {
254136,
260902,
271053,
295602,
296792,
311255,
1289206,
},
["Invocation d’un sujet grouillant ranishu"] = {
254138,
},
["Ping de liste de menaces"] = {
254139,
256031,
},
["Grande prêtresse Zenja"] = {
254140,
},
["Ping Arkhaan"] = {
254146,
255192,
},
["Casse-dalle en cavale"] = {
254152,
},
["Grizzly dépecé"] = {
254159,
},
["Surpuissance du voile des échos arcaniques"] = {
254161,
},
["Lifebinder Construct Visual"] = {
254167,
},
["Piétinement tellurique"] = {
254168,
333827,
403788,
1257514,
1257517,
1257518,
1257563,
1260174,
1260175,
},
["Invocation de Lucille"] = {
254171,
},
["Agent de l'Omnivoyant"] = {
254174,
},
["Fouet du châtiment"] = {
254176,
254178,
},
["Parchemin de combustion"] = {
254180,
254184,
254726,
267321,
270019,
279534,
},
["Peau calcinée"] = {
254181,
254183,
},
["Parchemin de purge"] = {
254185,
},
["Rituel de sang - Explosion"] = {
254189,
},
["Déclencheur de zone d’ange larmoyant"] = {
254191,
},
["Trogg attaché"] = {
254193,
},
["Kilouche"] = {
254196,
},
["Marsuul orphelin"] = {
254197,
},
["Dégâts de Trogg traîné"] = {
254205,
},
["Étreinte de sang"] = {
254207,
254241,
254246,
254247,
254248,
},
["S'occuper des défunts"] = {
254208,
},
["Drag Trogg Damage Periodic"] = {
254209,
},
["Bénédiction du vertueux"] = {
254210,
},
["Mâchouille répugnante"] = {
254211,
},
["Bond suintant"] = {
254213,
254215,
254216,
},
["Menace invisible"] = {
254214,
},
["Flaque suintante"] = {
254218,
},
["Contre-mesures défensives"] = {
254219,
254221,
},
["Fel Dissolve Out"] = {
254220,
257307,
},
["Sursis à l’exécution"] = {
254222,
},
["Sursis à l’exécution levé"] = {
254223,
},
["Rejeton de Lumière"] = {
254224,
254226,
398342,
},
["Glyphe de rejeton de Lumière"] = {
254225,
254227,
},
["Engeance du Vide"] = {
254230,
254232,
254234,
398364,
1244618,
1244619,
},
["Glyphe d'engeance du Vide"] = {
254231,
254233,
},
["Forme d'ombre"] = {
254235,
},
["Glyphe de sombre absolution"] = {
254236,
254238,
},
["Sombre absolution"] = {
254237,
},
["Faveur des Titans"] = {
254239,
},
["Feu de camp cristallin"] = {
254240,
},
["Griffe brûlante"] = {
254243,
254700,
},
["Déterminé"] = {
254250,
288021,
290020,
},
["Invocation de Torga"] = {
254254,
},
["Marsuul gangregriffe"] = {
254255,
},
["Gangrebroyeur béni"] = {
254258,
},
["Gangrebroyeur vengeur"] = {
254259,
},
["Foule-ruines sabot-morne"] = {
254260,
},
["Frénésie effroyable"] = {
254263,
},
["Entropie gangrenée"] = {
254265,
},
["Cri vorace"] = {
254266,
},
["Balayage sanguinaire"] = {
254268,
292179,
},
["Flagellant gangrené"] = {
254271,
},
["PTR End Game Cheat"] = {
254274,
},
["Conduits"] = {
254275,
254277,
},
["Gueule écumante"] = {
254278,
},
["Gueule acérée"] = {
254280,
256715,
277309,
453947,
},
["Jarre de mojo"] = {
254283,
},
["Check if part 5 quests have been accepted"] = {
254284,
},
["Vipère violente"] = {
254285,
},
["Ombre débilitante"] = {
254286,
},
["Chute de gangrefeu"] = {
254292,
},
["Ciaileron docile"] = {
254295,
},
["Ciaileron atteint par la corruption"] = {
254296,
},
["Manifestation avide"] = {
254297,
},
["Larve bilieuse fouisseuse"] = {
254298,
},
["Embarquer - trajet 003"] = {
254300,
},
["Check if part 6 quests have been accepted"] = {
254305,
},
["Écrasement gangrené"] = {
254306,
},
["Force de la montagne"] = {
254308,
437068,
},
["Protection augari"] = {
254310,
},
["Titans Assemble Movie"] = {
254311,
},
["Event - Frostmange Engaged"] = {
254313,
},
["Boss d'Aggramar vaincu"] = {
254315,
},
["Conversation - araignées"] = {
254321,
},
["Transfert d’âme (cosmétique)"] = {
254322,
},
["Hachette gangrenée"] = {
254323,
},
["Check if part 7 quests have been accepted"] = {
254324,
},
["Barrière de mort"] = {
254326,
289834,
},
["Défenses du périmètre"] = {
254327,
254331,
254494,
},
["Totem sanctificateur placé"] = {
254330,
},
["Pureté de la Lumière"] = {
254332,
},
["Visuel feu de la tour"] = {
254336,
},
["Irréductible"] = {
254339,
},
["Bondir sur Hir’eek"] = {
254343,
},
["Pierre d'âme de démon"] = {
254344,
},
["Purge sacrée"] = {
254345,
254349,
},
["Tome de manipulation nathrezim"] = {
254346,
},
["Play Scene: Vindicaar Shoots Wall"] = {
254355,
},
["Déclencheur de zone de Ju’ngo"] = {
254357,
},
["Pointer Ju’ngo"] = {
254358,
},
["Toucher du Dieu du sang"] = {
254359,
},
["Add Spawn"] = {
254363,
},
["Gemme de contrôle du Radinax fendue"] = {
254365,
},
["Explosion de Ju’ngo"] = {
254367,
},
["Conduire le Radinax"] = {
254372,
},
["Flèche de mépris"] = {
254376,
},
["Déflagration de laser"] = {
254377,
254378,
267896,
267897,
275450,
275451,
275737,
275738,
},
["Learn Explore Argus"] = {
254390,
},
["Explorateur d'Argus"] = {
254392,
},
["Déchaînement de ténèbres"] = {
254394,
474104,
474107,
474123,
474519,
1214628,
1214631,
},
["Tombelle"] = {
254395,
},
["Parchemin d’éternel retour"] = {
254396,
268031,
},
["Micro-artillerie gangrenée"] = {
254397,
},
["Se transformer en Torga"] = {
254401,
},
["Retour éternel"] = {
254404,
},
["Cube de découverte"] = {
254405,
254406,
},
["Cercle corrupteur majeur - Crédit"] = {
254407,
},
["Se transformer en bébé Torga"] = {
254408,
},
["Amulette d'entraînement man'ari"] = {
254409,
},
["Wind Shear"] = {
254410,
},
["Hex"] = {
254412,
},
["Healing Tide Totem"] = {
254413,
},
["Ghost Wolf"] = {
254414,
},
["Earthbind Totem"] = {
254415,
},
["Grounding Totem"] = {
254416,
},
["Earth Shield"] = {
254417,
254425,
},
["Healing Surge"] = {
254418,
},
["Riptide"] = {
254419,
},
["Purify Spirit"] = {
254420,
},
["Healing Wave"] = {
254421,
},
["Healing Stream Totem"] = {
254422,
255017,
},
["Chain Heal"] = {
254423,
},
["Lava Burst"] = {
254424,
},
["Ping Elemental Spawn"] = {
254426,
},
["Transition de vision tombale"] = {
254433,
},
["7.3 Raid World Boss Bonus Roll"] = {
254434,
254436,
254438,
254440,
254442,
254445,
},
["7.3 Raid World Boss - Bonus Roll Prompt"] = {
254435,
254437,
254439,
254441,
254443,
254446,
},
["Yell Passed Points 0"] = {
254447,
356498,
},
["Garde de gangrefeu"] = {
254448,
},
["Brasier vorace"] = {
254451,
254452,
254455,
254458,
254459,
254460,
254461,
},
["Sifflet de vol amélioré"] = {
254462,
},
["Flaque souillée"] = {
254463,
},
["Bride de destrier valeureux"] = {
254465,
254466,
},
["Bride de destrier vengeur"] = {
254467,
254468,
},
["Bride de destrier vigilant"] = {
254469,
254470,
},
["Bride de destrier doré"] = {
254475,
254476,
},
["Corruption caustique"] = {
254477,
254478,
},
["Rune de puissance rouge"] = {
254481,
},
["Butin volé"] = {
254484,
},
["Rune de puissance bleue"] = {
254485,
},
["Rune de puissance jaune"] = {
254486,
},
["Rune de puissance violette"] = {
254487,
},
["Rune de puissance verte"] = {
254488,
},
["Rune de puissance orange"] = {
254489,
},
["Vol depuis la tanière d’Hir’eek"] = {
254490,
},
["Cercle corrupteur mineur - Crédit"] = {
254492,
},
["Adorateur de Bwonsamdi contaminé"] = {
254493,
},
["Bond effroyable"] = {
254496,
254500,
254501,
254502,
},
["Plongée"] = {
254497,
259946,
275479,
},
["1Raid Transition 01"] = {
254498,
},
["Raid Transition 02"] = {
254499,
},
["Lancer la sphère de Lumière"] = {
254503,
},
["Renvoyer la sphère de Lumière"] = {
254504,
},
["Retour à Zo’bal"] = {
254505,
},
["Portail : Xoroth"] = {
254507,
254508,
},
["Générateur de barrière"] = {
254513,
},
["Canon nain"] = {
254516,
},
["Flamearc (Engine Test)"] = {
254517,
},
["Sable scintillant"] = {
254519,
},
["Vision de l'Omnivoyant"] = {
254533,
254541,
},
["Bandage béni supérieur"] = {
254534,
254535,
},
["Territoire hostile"] = {
254536,
},
["Lumépée brisée"] = {
254537,
},
["Redresseur de tort élevé"] = {
254539,
},
["7.3 Raid - Antorus - Push Loot - Boss 11"] = {
254540,
},
["7.3 Raid - Antorus - Push Loot - Boss 05"] = {
254542,
},
["Soléclat"] = {
254544,
},
["Talbuk turbo"] = {
254545,
},
["Briser l’effigie"] = {
254551,
},
["Annuler damnemort"] = {
254558,
255675,
271509,
278243,
},
["Conversation: Fire!"] = {
254561,
},
["Conversation: Assassins Spotted"] = {
254563,
},
["Summon Whisper Stalker"] = {
254569,
},
["Chevaucher la bête de combat"] = {
254571,
254832,
},
["Bouclier de tête de Murloc"] = {
254572,
},
["Pénitence du prophète"] = {
254573,
},
["Le cachet de l'Éveil"] = {
254576,
},
["Faveur de l'inébranlable"] = {
254584,
254591,
},
["+6 à la compétence de pêche"] = {
254605,
},
["Ligne de pêche antique"] = {
254607,
},
["Event Throttle"] = {
254627,
},
["Credit - Feed Burned"] = {
254647,
},
["Approach Varimathras"] = {
254650,
},
["Téléportation vers la position de l'observateur"] = {
254665,
},
["Téléportation depuis la position de l'observateur"] = {
254666,
254669,
},
["Portail vers la position de l'observateur"] = {
254667,
},
["Conversation : la dernière fois, à Érédath"] = {
254668,
},
["Œil démoniaque écrabouillé"] = {
254670,
},
["Pet Cosmetic"] = {
254675,
254676,
254678,
254679,
254680,
254681,
254682,
254683,
254684,
254685,
254686,
254687,
254688,
254689,
254690,
254691,
254692,
254693,
254829,
255032,
255390,
255391,
},
["Déchaîner la manifestation"] = {
254694,
},
["Brasier éternel"] = {
254695,
429032,
},
["Invocation d’exilé assujetti"] = {
254704,
},
["Kill Summoned Combatant"] = {
254705,
254709,
},
["Faveur du Porte-Lumière"] = {
254706,
254707,
},
["Shield Bash Summoned Combatant"] = {
254708,
},
["Extraction du noyau"] = {
254710,
},
["Choc descendant"] = {
254711,
317894,
},
["Fumée piégée"] = {
254716,
},
["Nova défectueuse"] = {
254718,
254719,
},
["Invocation de cobra âme-sombre"] = {
254721,
},
["Cristal d'harmonisation"] = {
254722,
},
["Contournement"] = {
254724,
},
["Charge défectueuse"] = {
254725,
},
["Coup de fouet sombre"] = {
254727,
254728,
254732,
254733,
260256,
},
["Murmures du royaume"] = {
254730,
},
["Cosmetic - Yellow Crystal Cosmetic Aura"] = {
254737,
},
["Viande de talbuk fraîche"] = {
254742,
},
["Ouvrir les rochers"] = {
254743,
},
["Délivrance du Vide"] = {
254744,
1278148,
},
["Diablotin rebelle"] = {
254749,
},
["Intercepteur M.G.U."] = {
254752,
},
["S.F.E. Interceptor Passive"] = {
254753,
},
["Sac à dos - Crédit"] = {
254754,
},
["Journal trouvé - Crédit"] = {
254755,
},
["Orbe de communication de la Légion"] = {
254756,
},
["Uuna"] = {
254763,
260548,
260576,
260578,
262319,
},
["Argus Intro"] = {
254765,
},
["Résurrection de Xe'ra"] = {
254766,
},
["Pioche de mineur krokul"] = {
254767,
},
["Alleria's Encounter"] = {
254768,
},
["Dire à Marcus de se rendre en Loc B"] = {
254770,
},
["Frappe réverbérante surpuissante"] = {
254795,
},
["Bombe diabolique surpuissante"] = {
254796,
},
["Dévastateur surpuissant"] = {
254797,
},
["COSMETIC - Arcane Dissolve Out"] = {
254799,
1244360,
},
["Colère des anciens"] = {
254801,
},
["Credit - Trap Sprung"] = {
254804,
},
["Caquet"] = {
254811,
},
["Plumocéan royal"] = {
254812,
},
["Invocation de Jacasse"] = {
254813,
},
["Libérer T’laartos"] = {
254814,
254817,
254819,
255084,
255085,
},
["Insensibilité du PNJ activée"] = {
254815,
},
["Défenses de Vide-tripes"] = {
254818,
},
["Apparition d’élémentaires de relique"] = {
254821,
},
["Apparition de relique"] = {
254822,
},
["Abandonner le combat"] = {
254823,
290601,
},
["Âmes dévorantes"] = {
254824,
},
["Soupe de tortue fumante"] = {
254825,
},
["Ragoût d’aileron-noir"] = {
254826,
},
["Soupe de vivaneau au tofu"] = {
254827,
},
["Rouleaux de printemps fumants"] = {
254828,
},
["Steak grésillant"] = {
254833,
},
["Crabe à la vapeur"] = {
254834,
},
["Saumon saisi au jade"] = {
254835,
},
["Côtes de porc aux aromates"] = {
254837,
},
["Melon côtier"] = {
254839,
},
["Cobia grillé"] = {
254840,
},
["Riz sauté aux oignons"] = {
254841,
},
["Méli-mélo de riz côtier"] = {
254842,
},
["Raviolis pandarens"] = {
254844,
},
["Sauvagine à la broche"] = {
254845,
},
["Éperlan rôti"] = {
254846,
},
["Jeté de flammes"] = {
254847,
254848,
254850,
254854,
254860,
254864,
},
["Burger de poisson"] = {
254849,
},
["Maïs du pays"] = {
254851,
},
["Nouilles du « dragon de jade »"] = {
254852,
},
["Seau de palourdes"] = {
254853,
},
["Canal d’âme"] = {
254855,
},
["Brochette de calmar"] = {
254856,
},
["Brochette de larves"] = {
254857,
},
["Cafard embroché"] = {
254859,
},
["Mille-pattes en gelée"] = {
254861,
},
["Crustacé rôti"] = {
254862,
},
["Assiette de dégustation sephrak"] = {
254863,
},
["Tour de brochettes sephrak"] = {
254865,
},
["Cheddar bien affiné"] = {
254867,
},
["Fjarnshampis sautés"] = {
254868,
},
["Plateau de bifteck"] = {
254870,
},
["Volonté du tonnerre"] = {
254871,
},
["Recrue des Lamineurs"] = {
254873,
},
["Porte une chope vide"] = {
254878,
267324,
},
["Chope de grog caustique"] = {
254879,
},
["Le dessert préféré du capitaine"] = {
254881,
},
["Charcuterie de pays"] = {
254882,
},
["Assiette gourmet"] = {
254883,
},
["Salade de légumes verts"] = {
254884,
},
["Mélange de noix tropicales"] = {
254885,
},
["Pêche du jour"] = {
254886,
384842,
384847,
384848,
385492,
},
["Duo de croissant-sabre tacheté"] = {
254887,
},
["Perche brillœil"] = {
254888,
},
["Nerka à moitié dévoré"] = {
254889,
},
["Tartare de crabe rouge"] = {
254890,
},
["Seau d’appât"] = {
254891,
},
["Plateau de fruits et de fromages"] = {
254892,
},
["Patte d’hippogriffe à moitié dévorée"] = {
254893,
},
["Poulet aux pommes"] = {
254894,
},
["Tomahawk fondant"] = {
254896,
},
["Côtes de mushan"] = {
254897,
},
["En-cas de bord de mer"] = {
254898,
},
["Raid - Aluneth - 01"] = {
254902,
254903,
},
["Revitaliser l’obélisque des esprits"] = {
254904,
},
["Raid - Aluneth - 02"] = {
254905,
254909,
},
["Raid - Aluneth - 03"] = {
254906,
254910,
},
["Raid - Aluneth - 04"] = {
254907,
254911,
},
["Raid - Aluneth - 05"] = {
254908,
254912,
},
["Triple morsure"] = {
254920,
254924,
254928,
266120,
266121,
266122,
298771,
298772,
330676,
330677,
340288,
340289,
388688,
1248434,
1248436,
},
["Marchand de saucisses maudites"] = {
254930,
},
["Que les esprits vous protègent"] = {
254931,
255728,
},
["Buisson de canneberges"] = {
254936,
},
["Corde de fortune"] = {
254941,
},
["Collet"] = {
254942,
254949,
254950,
254951,
254954,
254955,
},
["Os pétrifiés"] = {
254945,
},
["Suicide du squelette de tyrannosaure géant"] = {
254947,
},
["Assemblage forgé d’âmes"] = {
254958,
254973,
},
["Pluie de pièces"] = {
254960,
285014,
285027,
285046,
405493,
405616,
405617,
},
["Fléchette toxique"] = {
254962,
256480,
313607,
453887,
},
["Délai d’aura"] = {
254968,
450414,
},
["Détache la laisse"] = {
254972,
},
["Âmes collectées"] = {
254974,
},
["Maîtrise du vol à la tire"] = {
254975,
},
["Boule de foudre"] = {
254976,
254985,
254986,
254987,
254988,
254989,
258209,
259325,
471323,
471333,
471337,
},
["Machine volante de poche"] = {
254977,
},
["Tir foudroyant"] = {
254978,
256007,
260740,
283377,
},
["Spawn Skeleton - NOT USED"] = {
254984,
},
["Récompense supplémentaire d'arène"] = {
254990,
255025,
},
["Testing"] = {
254997,
},
["Rotana l’Ancienne"] = {
254998,
271238,
},
["Souvenir de Zem’lan"] = {
255000,
255027,
},
["Encorné"] = {
255004,
255113,
},
["Triple coup de corne"] = {
255009,
},
["Allumage"] = {
255010,
255053,
256870,
284805,
284808,
284810,
285455,
324972,
324974,
324976,
391586,
396954,
418798,
421668,
1228430,
1269492,
1275858,
},
["Glissepeau"] = {
255012,
},
["Porte une caisse - cosmétique"] = {
255013,
},
["Credit - Jar Found"] = {
255014,
},
["Grounding Totem Effect"] = {
255016,
},
["Healing Stream"] = {
255018,
},
["Healing Tide"] = {
255021,
},
["Effigie en feu"] = {
255030,
255031,
255033,
255036,
},
["Herboristerie de Kul Tiras"] = {
255035,
265833,
},
["Dépeçage accéléré"] = {
255038,
},
["Minage de Kul Tiras"] = {
255040,
265852,
},
["Hologram-ify (Blue, 70% Alpha, No Fade In)"] = {
255042,
},
["Flame Shock"] = {
255043,
},
["Frénésie lunaire"] = {
255046,
},
["Appel de Zardrax"] = {
255052,
},
["Brise-adversaire surpuissant"] = {
255059,
255060,
},
["Tempête incendiaire surpuissante"] = {
255061,
255062,
255063,
},
["Dépeçage de Kul Tiras"] = {
255065,
265870,
},
["Archéologie de Kul Tiras"] = {
255066,
},
["Pierre de foyer rapide"] = {
255067,
255068,
267495,
},
["Artisanat accéléré"] = {
255069,
},
["Artisanat de Kul Tiras"] = {
255070,
},
["Sceau de Coup critique"] = {
255071,
255086,
255094,
},
["Sceau de Hâte"] = {
255072,
255087,
255095,
},
["Sceau de Maîtrise"] = {
255073,
255088,
255096,
},
["Sceau de Polyvalence"] = {
255074,
255089,
255097,
},
["Pacte de Coup critique"] = {
255075,
255090,
255098,
309612,
},
["Pacte de Hâte"] = {
255076,
255091,
255099,
309613,
},
["Pacte de Maîtrise"] = {
255077,
255092,
255100,
309614,
},
["Pacte de Polyvalence"] = {
255078,
255093,
255101,
309615,
},
["Aura de lien externe"] = {
255081,
},
["Disparition de Zardrax"] = {
255083,
},
["Paraxis en approche"] = {
255102,
},
["Vague côtière"] = {
255103,
255104,
255105,
255148,
267537,
},
["9.0 Blacksmithing - Modified Crafting Reagent 03"] = {
255106,
},
["9.0 Blacksmithing - Modified Crafting Reagent 04"] = {
255107,
},
["Endurance du voyageur"] = {
255114,
},
["Transmission de pouvoir"] = {
255121,
255125,
},
["Orange"] = {
255126,
291528,
466242,
},
["Torrent des éléments"] = {
255129,
255130,
255131,
255150,
267685,
},
["Incantation IA - Tas d’os de Zem’lan"] = {
255133,
},
["En plein travail"] = {
255134,
263194,
446029,
453055,
469977,
1227346,
1278125,
1297042,
},
["Malédiction de gigantisme"] = {
255135,
},
["Festin d’âme (SUPPRIMÉ)"] = {
255136,
},
["Vitesse d’âme (SUPPRIMÉ)"] = {
255138,
},
["Recrue des damnés"] = {
255139,
},
["Frappe de grand vent"] = {
255141,
255142,
255143,
255151,
267612,
},
["Frappes sectionnantes"] = {
255144,
255146,
277312,
277315,
},
["Ouverture de coffre augari"] = {
255145,
},
["Champ de bataille : la porte de Sang"] = {
255154,
},
["Ping des unités de véhicule"] = {
255156,
},
["Dissiper le vaudou d’Inferno"] = {
255174,
},
["Étreinte de terreur"] = {
255189,
},
["Sancteforge"] = {
255191,
416876,
1251920,
},
["Portes anti-explosion"] = {
255193,
},
["Ping des adds"] = {
255195,
},
["Roi-pirate Zem’lan"] = {
255196,
},
["Avatar d'Aggramar"] = {
255199,
},
["Faveur d'Aggramar"] = {
255200,
},
["Sacrifice d'Aggramar"] = {
255201,
},
["Sacrifier Jamboya"] = {
255202,
},
["Récolte de sang, Zardrax l’Alimenteur"] = {
255204,
},
["8.0 Carry Log"] = {
255205,
},
["Rafale de serres"] = {
255211,
},
["Battle Scene Static"] = {
255219,
},
["Siphon sanguin"] = {
255220,
474341,
474343,
1295229,
},
["Don de la reine"] = {
255227,
278082,
302268,
302269,
302271,
374546,
},
["Métamorphosé"] = {
255228,
},
["Peau réfléchissante"] = {
255229,
},
["Argus Outro"] = {
255233,
255235,
},
["Give Kill Credit"] = {
255238,
257755,
276022,
},
["Dare-dare nectar bizarre"] = {
255243,
},
["Aura explosive"] = {
255250,
},
["C.R.A.M.E."] = {
255251,
255252,
255392,
255393,
255394,
},
["Sort de chauves-souris"] = {
255253,
255269,
255297,
},
["Rame (gauche)"] = {
255263,
},
["Battle Scene War Council Alive"] = {
255264,
},
["Équipage pirate (bicorne, bleu)"] = {
255267,
},
["Projection de phylactère"] = {
255268,
},
["Spirit of Redemption"] = {
255270,
255274,
},
["Quartier-maître Tulmac"] = {
255272,
},
["Capitaine pirate (bleu)"] = {
255273,
},
["Équipage pirate (couvre-œil)"] = {
255275,
},
["Rage cannibale"] = {
255276,
},
["Équipage pirate (couvre-œil, gauche)"] = {
255277,
},
["Dissolution de Kel’vax"] = {
255278,
},
["Vrille tourbillonnante"] = {
255279,
255282,
255307,
255308,
337351,
337352,
},
["Second pirate (bleu)"] = {
255280,
},
["Battle Scene War Council Defeated"] = {
255287,
},
["Battle Scene Portal Keeper Defeated"] = {
255291,
},
["Tient une enseigne de pirate"] = {
255292,
},
["Lié à Bwonsamdi"] = {
255293,
},
["Dissolution du disciple de Bwonsamdi"] = {
255295,
},
["Coup circulaire volant"] = {
255300,
255303,
255305,
},
["Aman'thul Energy Controller"] = {
255306,
},
["Guardian Spirit"] = {
255312,
},
["Répandeur de peste accéléré"] = {
255318,
255319,
},
["Self Combat Ping"] = {
255333,
255334,
255340,
},
["Summon P Vis Vehicle"] = {
255337,
},
["Block Ping"] = {
255338,
},
["Grapple Ping"] = {
255339,
},
["Incantation IA - Totem de Sumber"] = {
255346,
},
["Pichet"] = {
255351,
},
["Holy Word: Sanctify"] = {
255352,
},
["Holy Word: Serenity"] = {
255354,
},
["Cone of Cold"] = {
255360,
},
["Spellsteal"] = {
255361,
},
["Sound"] = {
255362,
371041,
378212,
},
["Os antiques desséchés"] = {
255365,
255444,
},
["Sephrak - Prêt au combat"] = {
255367,
},
["Invocation de Dolly"] = {
255368,
},
["Dolly est proche"] = {
255369,
},
["Sephrak - Attaque en mêlée"] = {
255370,
},
["Invocation de Dingo"] = {
255376,
},
["Dingo est proche"] = {
255377,
},
["Toucher flétrissant"] = {
255378,
318833,
318865,
340849,
340852,
340854,
340860,
1215600,
},
["Hippo d’équipage pirate"] = {
255382,
},
["Masque tiki de Murloc"] = {
255383,
},
["Sephrak - Parade d’attaque en mêlée"] = {
255385,
},
["Suivre"] = {
255386,
1233996,
},
["Propulseur de Ferrini"] = {
255388,
255389,
},
["Répandeur de peste thermoaccéléré"] = {
255395,
255396,
255397,
},
["Grenade de discombobulation organique"] = {
255407,
255408,
255409,
},
["Tir de maccarbre"] = {
255416,
},
["Aura du Balèze bouquet de bombes de Bizmo"] = {
255417,
},
["Vulnérabilité physique"] = {
255418,
},
["Vulnérabilité au Sacré"] = {
255419,
283476,
},
["Restaurer"] = {
255420,
255439,
322074,
322076,
322078,
325143,
1217907,
},
["Piétinement martial"] = {
255424,
},
["Déclencheur de tir de maccarbre"] = {
255426,
},
["Annuler l’incantation de Conduire le véhicule"] = {
255427,
255428,
292278,
296886,
},
["Vulnérabilité à l'Ombre"] = {
255430,
},
["Vulnérabilité aux Arcanes"] = {
255433,
283494,
302999,
303673,
323692,
326127,
340533,
362837,
366381,
},
["Dents de scie"] = {
255434,
454587,
},
["Maître des grogs"] = {
255443,
},
["Credit - large Cairn interact"] = {
255450,
},
["Elemental Cosmetic Channel"] = {
255451,
},
["Destructeur tempête-d’acier réglé avec précision"] = {
255457,
255458,
255459,
},
["Frappe rebelle"] = {
255461,
},
["Déclencheur de zone de videur"] = {
255462,
},
["Vidage"] = {
255463,
},
["Emote de discussion après point 0 @ cible"] = {
255466,
},
["Piétinement de jeune araignée grouillante"] = {
255469,
403230,
},
["Rejeton de sang"] = {
255470,
263794,
263808,
263809,
1266133,
},
["Dépôt interdimensionnel de compagnons"] = {
255473,
256080,
256082,
256084,
},
["Lames de l'éternel"] = {
255478,
},
["Né du sang"] = {
255479,
},
["Maintien d’invocation : Flynn - gardien"] = {
255485,
},
["Ping de Flynn - gardien"] = {
255487,
},
["Credit - Egg sac interact"] = {
255489,
},
["Publicité : je suis un personnage-joueur"] = {
255490,
},
["Rase-surface XA-1000"] = {
255491,
256073,
256074,
256075,
},
["Vitesse de déplacement aléatoire"] = {
255494,
},
["Période du jour"] = {
255495,
264875,
267914,
267915,
274810,
274811,
274812,
313254,
},
["Epée du cosmos"] = {
255496,
},
["Barrage d’eau"] = {
255499,
429766,
429768,
},
["Interaction de zombie"] = {
255501,
},
["Éclosion"] = {
255506,
255513,
264233,
264239,
264240,
266178,
267244,
271815,
273713,
295575,
298112,
298117,
299400,
311252,
318351,
328067,
368035,
368037,
368039,
432656,
435006,
436408,
446769,
458898,
459554,
1215406,
1250203,
1250813,
1257110,
1289205,
1293059,
1293077,
1293079,
1296738,
1298363,
1298585,
1298586,
1299245,
1300624,
1300696,
1303022,
1303024,
1303029,
1303030,
1303033,
1303034,
1304026,
1308863,
},
["Larry VFX Test"] = {
255507,
},
["Explosion de torche"] = {
255508,
436763,
436764,
},
["Apparition de l’œuf éclos"] = {
255509,
},
["Sites d'invasion prioritaires"] = {
255510,
},
["Présence de Bwonsamdi"] = {
255512,
275525,
341843,
},
["Ponte d’œufs"] = {
255516,
367469,
367473,
368265,
1276388,
1276389,
1276390,
1313541,
1313542,
},
["Ruines de Zo’bal"] = {
255519,
},
["Void Channelling"] = {
255522,
},
["Mort de Kel’vax"] = {
255524,
},
["Administrer le tonique"] = {
255525,
},
["Gentil golem"] = {
255527,
},
["Lien incendiaire"] = {
255528,
255530,
},
["Méchant golem"] = {
255531,
},
["Puissance de Zardrax expulsée"] = {
255532,
},
["Visuel de téléportation entrante"] = {
255534,
},
["Mousquet à ferraille scintillant"] = {
255538,
255539,
},
["Canalisation de vent"] = {
255540,
375329,
},
["Check For Players [DNT]"] = {
255547,
},
["Couper la corde"] = {
255548,
},
["Lance sombre"] = {
255553,
255554,
255845,
},
["Corde épaisse"] = {
255561,
255562,
255563,
255564,
272520,
272840,
284448,
},
["Charge frénétique"] = {
255567,
265541,
299914,
299915,
299917,
300550,
357512,
},
["Queue flagellante"] = {
255569,
},
["Crédit de mort : parler à Vorrik"] = {
255570,
},
["Entrée dans le véhicule maccarbre"] = {
255578,
255621,
},
["Griffes dorées"] = {
255579,
255581,
},
["Or en fusion"] = {
255582,
255583,
255584,
255591,
265914,
265915,
287074,
377017,
377018,
473694,
473704,
1218157,
1218158,
1310759,
},
["Crâne siffleur rastari"] = {
255588,
256090,
263018,
263597,
263598,
},
["Apparition de monocle"] = {
255590,
},
["Ciel et mer"] = {
255594,
},
["Temporaire"] = {
255596,
},
["Morsure putréfiée"] = {
255599,
},
["Emote de boss après point 0 @ cible"] = {
255600,
},
["Frappe isolée"] = {
255609,
},
["Frappe d’abordage"] = {
255614,
},
["Morsure de mangouste"] = {
255616,
259387,
265888,
265893,
282222,
},
["Torrent de foudre"] = {
255618,
444034,
444044,
444057,
444123,
444250,
464868,
1214315,
1214322,
1214323,
1238691,
1306359,
1306366,
1307488,
},
["Chaudron d’or tâché de sang"] = {
255619,
255842,
},
["Éruption purulente"] = {
255620,
255626,
},
["Utilisation d’emote"] = {
255623,
},
["Courroux de Lei Shen"] = {
255625,
},
["Coup de lance perforant"] = {
255627,
271841,
},
["Explosion foudroyante"] = {
255630,
265496,
265497,
265512,
265519,
273748,
273750,
273751,
273756,
273757,
281100,
297455,
297457,
297466,
},
["Tonnerre condensé"] = {
255631,
},
["Utiliser le baume"] = {
255633,
},
["Courroux de Golganneth"] = {
255646,
255648,
255683,
255684,
256674,
},
["Forge de Lumière"] = {
255650,
259930,
},
["Providence sacrée"] = {
255651,
},
["Rétribution de la Lumière"] = {
255652,
256896,
},
["Fierté de Corne-de-Fer"] = {
255655,
},
["Faut pas gâcher"] = {
255656,
258851,
},
["Autorisé à fuir"] = {
255657,
414042,
},
["Montagnard"] = {
255658,
},
["Ténacité robuste"] = {
255659,
},
["Sortilèges"] = {
255661,
},
["Histoire ancienne"] = {
255663,
},
["Affinité avec la magie"] = {
255665,
},
["Connexion éthérienne"] = {
255667,
},
["Frisson nocturne"] = {
255668,
},
["Étreinte entropique"] = {
255669,
256374,
259756,
259760,
470224,
1270087,
},
["Calme surnaturel"] = {
255670,
},
["Volonté anéantie"] = {
255671,
},
["Focalisation du chasseur -40%"] = {
255677,
},
["Note déchirante"] = {
255680,
},
["Credit - Seething Cache"] = {
255681,
},
["Ping ID d’entrée"] = {
255682,
277229,
277230,
277231,
},
["Soutien de région - toutes les régions / gestionnaire d'activation de bâtiment"] = {
255686,
},
["Jet énergique"] = {
255687,
},
["Spell Vis Debug"] = {
255694,
},
["Étalon crin-de-mer"] = {
255695,
},
["Ravasaure doré"] = {
255696,
},
["Expulser les vers"] = {
255697,
},
["Explosion de chargeur des sables"] = {
255698,
},
["Tortois"] = {
255702,
},
["Invocation d’un chargeur des sables"] = {
255703,
},
["7.3.5 Nightborne - Void Creep Trail (RKS)"] = {
255704,
},
["Credit - Wicker Man Charmed"] = {
255707,
},
["Apparition - chargeur des sables exhorté"] = {
255708,
},
["Mascaret"] = {
255709,
},
["Prêt"] = {
255719,
271571,
272909,
285203,
290227,
290229,
311891,
369984,
369986,
369987,
369988,
414062,
419346,
419347,
419348,
419349,
437885,
439061,
468544,
1231189,
1276189,
1279080,
1279082,
},
["Invocation de suce-cervelle"] = {
255721,
},
["Soigne à genoux"] = {
255727,
272673,
},
["Forcer le conducteur à passer sur le siège 2"] = {
255734,
296351,
},
["Ruche écrasée"] = {
255735,
312484,
},
["Reflet brûlant"] = {
255737,
255738,
},
["Cosmetic - Vile Corruption"] = {
255739,
257894,
257896,
257898,
257907,
257909,
257910,
},
["Brutalité de la Légion"] = {
255742,
},
["Dissipation de violation"] = {
255743,
},
["Malveillance de la Légion"] = {
255744,
},
["Griffe venimeuse"] = {
255745,
255750,
},
["Forcer le conducteur à abandonner le véhicule"] = {
255748,
},
["Ride Hozen Hang Bunny"] = {
255749,
},
["Torrent de lamentations"] = {
255751,
255752,
255753,
},
["Balayage incandescent"] = {
255755,
},
["Cosmetic - WASit02 and Drink Breakable"] = {
255756,
},
["Cosmetic - Vile Corruption Burst"] = {
255757,
},
["Crachat de naja"] = {
255759,
},
["Tornade destructrice"] = {
255763,
255764,
},
["Emprise de G’huun"] = {
255767,
},
["Création de bois +50"] = {
255774,
},
["Charge ardente"] = {
255780,
263244,
419196,
419203,
},
["Création de fer +50"] = {
255786,
},
["Cadavre souillé"] = {
255789,
255791,
255961,
255963,
290737,
},
["GM - Hidden"] = {
255792,
},
["Renouveau du phénix"] = {
255797,
255798,
},
["Arrimez-moi"] = {
255801,
},
["Necropolis Ghost Scene"] = {
255807,
},
["Choix de la sirène"] = {
255808,
},
["Maillet étripeur"] = {
255814,
270845,
319145,
472196,
1295737,
},
["0"] = {
255818,
463715,
463724,
},
["Rage de fanatique"] = {
255824,
},
["Vision élémentaire"] = {
255825,
},
["Écrabouillé !"] = {
255828,
255833,
},
["Journal de Rakera"] = {
255829,
},
["Armure éthérienne"] = {
255840,
},
["Rempart du soleil"] = {
255841,
},
["Pointer G’huun"] = {
255850,
},
["Massacrer Torga"] = {
255853,
},
["Nullification Totem Periodic"] = {
255862,
},
["Totem d’annulation"] = {
255863,
255876,
},
["Invocation de Brannon"] = {
255864,
},
["Fringale de Crogg"] = {
255865,
1229945,
},
["Nullification Totem Aura Credit"] = {
255866,
},
["Déclencheur A"] = {
255871,
},
["Déclencheur B"] = {
255872,
},
["Déclencheur C"] = {
255873,
},
["Kill Credit: Tortollan Freed"] = {
255874,
},
["Kill Credit: Ranishu Food"] = {
255877,
},
["Bannir le Vide"] = {
255879,
},
["Cage de Koloa - Accepter"] = {
255885,
},
["Plume de phénix"] = {
255891,
},
["Chroniqueur 1"] = {
255892,
},
["Suppression du chroniqueur 1"] = {
255896,
},
["Prisonnier sephrak"] = {
255900,
255902,
},
["Vulnérabilité faiblissante"] = {
255909,
405914,
413597,
},
["Utiliser l’antidote"] = {
255911,
},
["Garde 1"] = {
255912,
},
["Suppression du garde 1"] = {
255913,
},
["Garde 2"] = {
255922,
},
["Suppression du garde 2"] = {
255923,
},
["Vaudou rituel"] = {
255934,
255943,
258727,
},
["Puissance cosmique"] = {
255935,
364821,
431125,
1240158,
},
["Enchantement de ceinture (Projecteur d’horreur holographique)"] = {
255936,
269205,
},
["Enchantement de ceinture (Amplificateur d’espace personnel)"] = {
255940,
269208,
},
["Message d'Illidan"] = {
255942,
},
["Personal Clone Despawn"] = {
255944,
255950,
},
["Libérer Drekal"] = {
255947,
},
["Charrrrrge"] = {
255952,
258773,
268718,
},
["Amplificateur d’espace personnel"] = {
255974,
},
["Vol de bijou"] = {
255977,
337356,
},
["Regard blafard"] = {
255978,
265346,
},
["Barrage d’âmes"] = {
255982,
271031,
271033,
271034,
271038,
275448,
287535,
287548,
287556,
1277099,
1280307,
1292384,
1292391,
},
["Placer le crâne"] = {
255997,
},
["Bombardement répugnant"] = {
256000,
256005,
256035,
256040,
256042,
257272,
257273,
278992,
278993,
},
["Transformation de Troll de sang"] = {
256002,
256004,
256024,
276772,
},
["Poison de chasse-sang"] = {
256003,
},
["Cristal d'Illidan"] = {
256006,
256012,
256015,
},
["Stimulateur de monture à électrochocs"] = {
256008,
256070,
256071,
256072,
},
["Orbe braiseflamme"] = {
256009,
256019,
256022,
},
["Anim Replacement: 1H to 1H Pierce"] = {
256013,
},
["Vil enduit"] = {
256016,
257274,
278994,
},
["Conversation : cœur de Sephraliss"] = {
256027,
},
["Arrivée de la flotte"] = {
256032,
256033,
256081,
},
["Déclencheur de zone"] = {
256048,
306441,
306442,
306937,
306938,
312089,
366492,
},
["Déclencheur - étron"] = {
256052,
},
["Bomballe d’azérite"] = {
256054,
},
["Apparition de perroquet"] = {
256056,
},
["Double embrasement"] = {
256057,
256078,
256079,
256083,
265161,
},
["Drain vampirique"] = {
256058,
330387,
},
["Breuvage revitalisant"] = {
256060,
256064,
263274,
263292,
263296,
263297,
},
["Chevaucheur de la Horde"] = {
256063,
281590,
},
["Tir aux boyaux"] = {
256076,
273470,
384343,
384353,
},
["AI Cast - Goldtusk Visions"] = {
256093,
},
["AI Cast - Goldtusk Visions (After Quest)"] = {
256094,
},
["Chaman de la Horde"] = {
256097,
281589,
},
["Viceroy Nezhar Death Transform [DNT]"] = {
256104,
},
["Tir de poudre d’azérite"] = {
256106,
256107,
},
["Tir fer-de-lance"] = {
256108,
},
["PH Goblin Hovercraft (Blue)"] = {
256121,
},
["Tout-terrain Xiwyllag"] = {
256123,
},
["PH Goblin Hovercraft (Red)"] = {
256124,
},
["PH Goblin Hovercraft (Green)"] = {
256125,
},
["Éclosion de pépiflore"] = {
256127,
},
["Porter une caisse (Zandalari) et s’agenouiller"] = {
256129,
},
["Carry Crate Stack (Zandalari) With Kneeling"] = {
256130,
},
["Moteur suralimenté"] = {
256132,
},
["Potion de célérité spectrale"] = {
256133,
307501,
},
["Potion de pureté d’âme"] = {
256134,
307199,
},
["Feindre la mort permanent (kit d’animation de noyade)"] = {
256136,
},
["Frappe fervente"] = {
256138,
},
["Invisibilité de Jo’chunga"] = {
256139,
},
["Annulation d’invisibilité de Jo’chunga"] = {
256140,
},
["Conversation : affronter Jakra’zet"] = {
256141,
},
["Couvert de miel"] = {
256142,
259798,
},
["Dissiper le déguisement"] = {
256150,
256152,
256168,
309749,
339783,
},
["Réorganisateur d’atours dépliable"] = {
256153,
256154,
256155,
256156,
},
["Drekal affronté"] = {
256157,
},
["Porter un tonneau (Zandalari) et s’agenouiller"] = {
256160,
},
["Azérite incandescente"] = {
256163,
256493,
270882,
},
["Poudre aveuglante"] = {
256165,
291490,
1253884,
1253888,
},
["Invocation du gardelame Tarkaj"] = {
256166,
},
["Servir de l’eau"] = {
256172,
},
["Incantation IA - Donner de l’eau"] = {
256173,
},
["Libération…"] = {
256174,
258544,
408028,
},
["Offrir des bandages"] = {
256175,
},
["Incantation IA - Donner des bandages"] = {
256176,
},
["Incantation IA - Donner de la nourriture"] = {
256178,
},
["Offrir un lit"] = {
256179,
},
["Incantation IA - Offrir un lit"] = {
256180,
},
["Grappin rétractable"] = {
256188,
},
["Bière du Mort"] = {
256190,
},
["Lait de chèvre"] = {
256192,
},
["Chope-crâne de lait"] = {
256195,
},
["Mains du Vide - Cosmétique"] = {
256197,
},
["Munitions en azérite : incendiaires"] = {
256198,
},
["Munitions en azérite : explosives"] = {
256199,
},
["Venin arrête-cœur"] = {
256200,
256211,
256474,
263116,
472895,
},
["Cartouches explosives"] = {
256207,
256227,
},
["Morfale"] = {
256210,
},
["Déploiement de tonneau"] = {
256212,
},
["Lancement de bomballe"] = {
256213,
256214,
269493,
269496,
},
["Broyage de masse de rivebulbe"] = {
256217,
},
["Broyage de masse de mousse étoilée"] = {
256218,
},
["Broyage de masse de mâche d’Akunda"] = {
256219,
},
["Broyage de masse de bise-d’hiver"] = {
256220,
},
["Broyage de masse de pollen de sirène"] = {
256221,
},
["Biquet"] = {
256222,
},
["Broyage de masse de brin-de-mer"] = {
256223,
},
["Codex de l’esprit apaisé"] = {
256229,
256230,
256232,
256233,
256234,
},
["Tome de l’esprit apaisé"] = {
256231,
256235,
256236,
256237,
},
["Carte de Sombrelune de Bataille"] = {
256245,
256246,
278527,
},
["Calice mystique gravé"] = {
256247,
256248,
256249,
},
["Bâton d’empressement en viridium"] = {
256253,
},
["Bâton d’intuition en rubellite"] = {
256254,
},
["Bâton d’empressement en laribole"] = {
256255,
256256,
256257,
},
["Bâton d’intuition en diamant écarlate"] = {
256258,
256259,
256260,
},
["Vision maléficiée"] = {
256274,
},
["Contrat avec l’Amirauté des Portvaillant"] = {
256275,
256276,
256277,
256434,
},
["Contrat avec l’Ordre des Braises"] = {
256278,
256279,
256280,
256451,
},
["Contrat avec le Sillage des tempêtes"] = {
256281,
256282,
256283,
256452,
},
["Contrat avec l’Empire zandalari"] = {
256284,
256285,
256286,
256453,
},
["Contrat avec l’Expédition de Talanji"] = {
256287,
256288,
256289,
256455,
},
["Contrat avec les Volduni"] = {
256290,
256291,
256293,
256456,
},
["Contrat avec les Chercheurs tortollans"] = {
256294,
256295,
256296,
256459,
},
["Contrat avec les Champions d’Azeroth"] = {
256297,
256298,
256299,
256460,
},
["Penne sanguine de Lana’thel"] = {
256301,
},
["Rune de Vantus : Uldir"] = {
256302,
256303,
256304,
256305,
},
["Broyage de masse d’ancoracées"] = {
256308,
},
["Coupe de vie"] = {
256309,
},
["Parchemin de naufrage"] = {
256310,
},
["Frappe barbelée"] = {
256314,
},
["Fureur d’Hir’eek"] = {
256316,
256328,
256530,
256531,
256917,
},
["Tambour instable"] = {
256317,
256318,
256319,
},
["Bedaine renforcée"] = {
256320,
256670,
},
["Tonte"] = {
256323,
389123,
},
["Vérifier si les quêtes Q48800 et Q49078 ont été terminées"] = {
256326,
},
["Le coup d’Etat"] = {
256332,
256345,
},
["Égratignure"] = {
256337,
257258,
328291,
330399,
429932,
434526,
437289,
437829,
448818,
450188,
458361,
},
["Carapace hérissée"] = {
256339,
256340,
},
["Dans un bassin de sang"] = {
256341,
},
["Pointer Jo’chunga"] = {
256348,
},
["Chevauchée d’Hir’eek"] = {
256352,
256353,
},
["Dinofication majeure"] = {
256354,
},
["Mâchouille méchante"] = {
256355,
392006,
444972,
465820,
},
["Lancer de requin"] = {
256358,
256420,
256424,
256477,
256584,
},
["Objectif atteint : Prendre un verre"] = {
256360,
},
["Coup de poing éventreur"] = {
256363,
},
["Coup de poignard toxique"] = {
256364,
256367,
},
["Chevaucher le requin droit"] = {
256368,
},
["Véhicule de plongée d’Hir’eek"] = {
256373,
},
["Dinofication mineure"] = {
256384,
},
["Terres du temple"] = {
256385,
256386,
},
["Sabot maudit"] = {
256387,
288502,
},
["Séquence d'initialisation"] = {
256388,
256397,
},
["Conversation: The Keepers' Keys"] = {
256392,
270489,
},
["Impulsion de réorigination"] = {
256393,
256396,
},
["Dissolution finale des Arcanes"] = {
256395,
256543,
},
["Racines donneuses de vie"] = {
256398,
},
["Racines flétrissantes"] = {
256399,
},
["Annulation de la chevauchée d’Hir’eek"] = {
256400,
},
["Chevaucher le requin gauche"] = {
256402,
},
["Tornade de requins"] = {
256405,
256546,
},
["Effroyable superstition"] = {
256407,
},
["Échange d'essence"] = {
256408,
},
["Chevaucher le requin"] = {
256410,
},
["Recherche en armurerie"] = {
256413,
283318,
285243,
},
["Chercher l’aura de joueur possédé (Vision maléficiée)"] = {
256414,
},
["« Test »"] = {
256416,
},
["Chercher l’aura de joueur possédé (Hurlement déroutant)"] = {
256417,
},
["Chercher l’aura de joueur possédé (Regard blafard)"] = {
256418,
},
["Chercher l’aura de joueur possédé (Sabot maudit)"] = {
256419,
},
["Venin de saurolisque"] = {
256421,
},
["Amélioration des armes en acier"] = {
256433,
},
["Conversation: Singing"] = {
256435,
},
["Summon Shadow Trigger"] = {
256436,
},
["Habutu"] = {
256437,
},
["Zolani"] = {
256438,
},
["Coup au canon"] = {
256446,
256447,
},
["Amélioration de l’armure en acier"] = {
256449,
},
["Lance-corde"] = {
256450,
256465,
262101,
},
["Armure en acier"] = {
256454,
264740,
},
["Déclencher la compétence de Golganneth"] = {
256471,
},
["Effrayer le têtard"] = {
256481,
},
["Éjection du passager 2"] = {
256485,
},
["Réarmer"] = {
256489,
256490,
256494,
256588,
256706,
},
["Conduire le véhicule (corde)"] = {
256491,
},
["Transport de munitions"] = {
256496,
285497,
348494,
462521,
1241255,
},
["Horreur sanglante"] = {
256497,
256548,
},
["Anneau en disthène"] = {
256501,
272230,
},
["Wouf wouf"] = {
256506,
},
["Bague en solstite"] = {
256507,
272226,
},
["Anneau de béryl jaune"] = {
256508,
272227,
},
["Anneau en kubiline"] = {
256509,
272228,
},
["Jonc d’ambraisine"] = {
256510,
256514,
256515,
},
["Jonc en strigolite"] = {
256511,
256516,
256517,
},
["Jonc en améthyste des marées"] = {
256512,
256518,
256519,
},
["Jonc en quartz royal"] = {
256513,
256520,
256521,
},
["Descente de Fred"] = {
256527,
256528,
},
["Délai d’aura de conversation"] = {
256533,
},
["Tomber sur Jo’chunga - Conversation"] = {
256534,
},
["Fausse dérobade"] = {
256540,
256547,
256549,
},
["Fauchage d'âme"] = {
256542,
258399,
},
["La fin de toutes choses"] = {
256544,
314610,
1287477,
},
["Requin frénétique"] = {
256550,
256551,
256552,
256553,
256555,
},
["Pointer Jo’chunga pour activer la surbrillance"] = {
256554,
},
["Quitte le bassin de sang"] = {
256556,
},
["Pointer Jo’chunga pour annuler la surbrillance"] = {
256557,
},
["Finished Gryphon Dummy"] = {
256558,
},
["Dévoré par Hir’eek"] = {
256560,
},
["Surcharge de Horion de givre"] = {
256561,
},
["Sacrifice nourrissant Hir’eek"] = {
256562,
},
["Vomissement sanglant"] = {
256563,
},
["Invocation de griffon - Véhicule"] = {
256566,
256729,
},
["Rixe"] = {
256568,
256569,
286520,
286526,
286532,
286534,
286536,
286548,
286549,
287038,
291078,
},
["Visuel d’avertissement de Brouillard de mort"] = {
256570,
},
["In Spawned WMO"] = {
256571,
},
["Marque des damnés"] = {
256573,
350505,
350837,
351376,
},
["Haut-de-forme de cochon"] = {
256574,
},
["Lunettes de cochon"] = {
256576,
},
["Poser délicatement"] = {
256578,
348496,
},
["Ranishu - Fuite"] = {
256580,
},
["Piétinement !"] = {
256581,
441012,
448351,
463539,
472345,
1233454,
},
["Bonnet de cochon"] = {
256582,
},
["Choc de tonneau"] = {
256589,
256594,
},
["Libération de l’âme"] = {
256593,
256605,
256723,
256724,
256803,
256805,
257522,
305107,
412592,
413009,
413032,
},
["reuseme"] = {
256596,
268707,
268727,
296744,
},
["Ceinture de cochon"] = {
256598,
},
["Explosion à bout portant"] = {
256600,
},
["_JKL - Favorites Auto Add Test"] = {
256602,
},
["Casque de squelette drust"] = {
256604,
},
["Pile d’ossements"] = {
256606,
256608,
256634,
256708,
256720,
257446,
257483,
260679,
324083,
},
["Chevaucher le canon"] = {
256609,
272137,
},
["Prospection de masse de monélite"] = {
256611,
},
["Prospection de masse de foudrargent"] = {
256613,
},
["Matraque électrique"] = {
256615,
261688,
261794,
358766,
},
["Casseur de dents"] = {
256616,
},
["Harpon des Barges"] = {
256617,
256618,
},
["Prospection de masse de platine"] = {
256622,
},
["Heurtoir écumeux"] = {
256627,
},
["Kaja est proche"] = {
256628,
258378,
280395,
},
["Invocation de Rakera"] = {
256630,
},
["Rakera est proche"] = {
256631,
280396,
},
["Raptor réanimé"] = {
256633,
257525,
},
["Mascotte ornementale"] = {
256642,
256643,
260472,
260613,
},
["Contrôleur IA - Suppression du besoin"] = {
256646,
},
["Corruption de Loa"] = {
256652,
},
["Invisibilité de Jomubu"] = {
256654,
},
["Annulation d’invisibilité de Jomubu"] = {
256655,
},
["Totem attrape-âme"] = {
256659,
256725,
},
["Ping de siphon d’âme"] = {
256662,
},
["Carcasse sans âme"] = {
256665,
},
["Outrigger Harpoon Dummy"] = {
256669,
260493,
260494,
},
["Invocation de Kenzou"] = {
256672,
},
["Cochon suspendu"] = {
256677,
},
["Summon Tacha NOT USED"] = {
256680,
},
["Invocation d’Omi"] = {
256684,
},
["Solstite mortelle"] = {
256689,
},
["Disthène polyvalent"] = {
256690,
},
["Viridium combiné"] = {
256691,
},
["Kubiline magistrale"] = {
256692,
},
["Rubellite flottante"] = {
256693,
},
["Béryl jaune rapide"] = {
256694,
},
["Quartz royal polyvalent"] = {
256695,
},
["Ambraisine mortelle"] = {
256696,
},
["Améthyste des marées magistrale"] = {
256698,
},
["Strigolite rapide"] = {
256699,
},
["Œil du kraken de Force"] = {
256700,
},
["Œil du kraken d’Agilité"] = {
256701,
},
["Œil du kraken d’Intelligence"] = {
256702,
},
["Focalisateur du Martel-Gemme"] = {
256703,
},
["Annulation de Voyage de l’esprit"] = {
256704,
},
["Acier chantant"] = {
256709,
},
["Arsenal en feu"] = {
256710,
265688,
},
["Go"] = {
256712,
},
["Move"] = {
256713,
},
["Vision antique"] = {
256714,
},
["Puits de soleil (Vide)"] = {
256717,
256876,
256877,
},
["Ping d’invocation ID d’entrée"] = {
256721,
},
["Vision antique - Hérétique"] = {
256722,
},
["Conversation: Friends"] = {
256726,
},
["Ping String ID NOT USED"] = {
256727,
},
["Conversation: That's Mine!"] = {
256728,
},
["Récupérer le phylactère"] = {
256733,
},
["Aiguillonner"] = {
256738,
279508,
292181,
292191,
292192,
294932,
326640,
326643,
326664,
},
["Barde en cuir rêche"] = {
256739,
256790,
286019,
286021,
},
["Tambours du Maelström"] = {
256740,
256791,
},
["Cristal de focalisation"] = {
256741,
256743,
256744,
256746,
256747,
461257,
},
["Tenue de plongée en scintécaille"] = {
256742,
256792,
},
["Casque de plongée en scintécaille"] = {
256745,
256793,
},
["Bottines en cuir rêche"] = {
256748,
},
["Gilet en cuir rêche"] = {
256749,
},
["Gantelets en cuir rêche"] = {
256750,
},
["Heaume en cuir rêche"] = {
256751,
},
["Jambières en cuir rêche"] = {
256752,
},
["Dissipation d’ombre"] = {
256753,
264928,
},
["Espauliers en cuir rêche"] = {
256754,
},
["Sangle en cuir rêche"] = {
256755,
},
["Garde-bras en cuir rêche"] = {
256756,
},
["Garde-bras en scintécaille"] = {
256757,
},
["Sangle en scintécaille"] = {
256758,
},
["Espauliers en scintécaille"] = {
256759,
},
["Jambières en scintécaille"] = {
256760,
},
["Heaume en scintécaille"] = {
256761,
},
["Gantelets en scintécaille"] = {
256762,
},
["Gilet en scintécaille"] = {
256763,
},
["Bottines en scintécaille"] = {
256764,
},
["Bottes des tempêtes durcies"] = {
256765,
},
["Bottes des tempêtes imprégnées"] = {
256766,
},
["Bottes des tempêtes blasonnées"] = {
256767,
},
["Jambières des tempêtes durcies"] = {
256768,
},
["Jambières des tempêtes imprégnées"] = {
256769,
},
["Jambières des tempêtes blasonnées"] = {
256770,
},
["Bottes en brumécaille"] = {
256771,
},
["Bottes en brumécaille imprégnées"] = {
256772,
},
["Bottes en brumécaille blasonnées"] = {
256773,
},
["Jambières en brumécaille"] = {
256774,
},
["Jambières en brumécaille imprégnées"] = {
256775,
},
["Jambières en brumécaille blasonnées"] = {
256776,
},
["Étrilleur en scintécaille"] = {
256777,
},
["Ceste en cuir rêche"] = {
256778,
},
["Coup de poing en brumécaille"] = {
256779,
256780,
256781,
},
["Coup de poing des tempêtes durci"] = {
256782,
256783,
256784,
},
["Chevaucher l’assemblage"] = {
256785,
272690,
},
["Arc à double courbure de la grève"] = {
256787,
256788,
256789,
},
["Lame d’alène en diamant incurvée"] = {
256794,
},
["Conversation : découverte"] = {
256795,
},
["Ping de mort"] = {
256797,
},
["Surv 8 - Frappe latérale"] = {
256802,
},
["Rayon fantôme"] = {
256804,
1250059,
},
["Apparition d’ombre (très lente)"] = {
256808,
},
["Regard révélateur"] = {
256811,
370223,
370754,
371042,
397215,
},
["Tonneau de grog caustique"] = {
256813,
},
["Marque du Panthéon"] = {
256814,
257233,
},
["Marque d’Aggramar"] = {
256815,
},
["Rempart céleste"] = {
256816,
},
["Marque d’Aman’Thul"] = {
256817,
},
["Illumination fugace"] = {
256818,
},
["Marque de Golganneth"] = {
256819,
256821,
},
["Tempête dévastatrice"] = {
256820,
257286,
},
["Marque d’Eonar"] = {
256822,
256824,
},
["Arbre d’émeraude"] = {
256823,
257442,
257503,
355913,
355916,
365261,
367979,
373766,
},
["Marque de Khaz’goroth"] = {
256825,
},
["Feu du forgeur de mondes"] = {
256826,
257244,
},
["Afflux de connaissances"] = {
256828,
},
["Regard du Panthéon"] = {
256829,
},
["Voie des Titans"] = {
256830,
},
["Robustesse d’Aggramar"] = {
256831,
},
["Grandeur d’Aman’Thul"] = {
256832,
},
["Courroux fulgurant de Golganneth"] = {
256833,
257430,
257671,
},
["Étreinte verdoyante d’Eonar"] = {
256834,
257470,
257471,
257472,
257473,
257474,
257475,
},
["Façonnage de Khaz’goroth"] = {
256835,
},
["Commandement de Norgannon"] = {
256836,
},
["Abandon de Keula"] = {
256837,
},
["Golem : Invocation d’un esprit"] = {
256841,
},
["Assignation de besoin"] = {
256843,
},
["Golem : Invocation d’un esprit - Liste des menaces"] = {
256845,
},
["Chevauchée de Jo’chunga"] = {
256847,
},
["Puissance de dinosaure"] = {
256849,
256850,
},
["Tableau de guerre - Neutre"] = {
256856,
},
["Ping d’apparition de Jo’chunga"] = {
256858,
},
["Animer le golem"] = {
256859,
256860,
286256,
},
["Jo’chunga apparaît sur Hir’eek"] = {
256861,
},
["Appel de Keula"] = {
256862,
},
["Chute amortie du véhicule"] = {
256863,
},
["Éclair ruineux"] = {
256865,
256952,
260696,
260700,
265877,
273150,
277394,
280206,
339120,
386096,
},
["Embuscade de fer"] = {
256866,
257270,
},
["Gros cogneur"] = {
256867,
273681,
381885,
},
["Volée ruineuse"] = {
256871,
265876,
},
["Malédiction de l’âme"] = {
256874,
},
["Éclat d’os"] = {
256880,
266035,
},
["Réfugié tremblant"] = {
256883,
},
["Parchemin des disparus"] = {
256886,
},
["Festoie"] = {
256888,
273717,
396959,
417308,
1217217,
},
["Invocation d’âme affamée"] = {
256891,
},
["Corruption de sang"] = {
256892,
},
["Ame affamée"] = {
256894,
},
["Mâchoires compressantes"] = {
256897,
256928,
},
["Invocation de la gardemort Chala"] = {
256898,
},
["Tenir le casque"] = {
256902,
257943,
},
["Lancer des caisses"] = {
256911,
256967,
},
["Invocation d’un molosse"] = {
256912,
},
["Lame barbelée"] = {
256913,
256914,
},
["Requin-marteau"] = {
256918,
},
["Requin dents-de-scie"] = {
256923,
},
["Invocation de molosse d’épines"] = {
256930,
},
["Invocation du chef Tak"] = {
256933,
},
["Le chef Tak est proche"] = {
256934,
},
["Invocation de roncegarde"] = {
256936,
},
["Nourrir le krolusk"] = {
256943,
},
["Pantheon Intro Movie"] = {
256945,
},
["Dissolution du boss du Vide"] = {
256946,
},
["Faille spatiale"] = {
256948,
257034,
257040,
1247312,
1297867,
},
["Restauration de l’âme"] = {
256949,
256950,
257246,
},
["Toucher putréfié"] = {
256951,
265881,
318312,
339046,
},
["Braiseflamme"] = {
256953,
256955,
257016,
},
["Bad Voodoo - Dummy"] = {
256956,
},
["Enveloppe étanche"] = {
256957,
257069,
},
["Pourriture en décomposition"] = {
256959,
256960,
258722,
258724,
258725,
258726,
368700,
392758,
392760,
},
["Salve épineuse"] = {
256962,
256964,
256965,
265760,
265761,
},
["Parchemin de réfrigération"] = {
256966,
},
["Parchemin de vivacité"] = {
256968,
},
["Mort du maître des bêtes"] = {
256972,
},
["Mort de la bête"] = {
256974,
},
["Porter une âme contenue"] = {
256975,
},
["Tir de poudre"] = {
256979,
274830,
},
["Piétinement effrayé"] = {
256981,
256983,
256991,
256992,
256995,
256996,
262606,
},
["Récupérer la cargaison"] = {
256985,
},
["Âme restaurée"] = {
256987,
},
["Spirit Cosmetic Spell with Hover Lower Body"] = {
256988,
},
["Atterrissage de charge bondissante"] = {
256989,
},
["Tir de mitraille"] = {
256990,
256993,
256994,
258352,
258381,
347366,
347367,
347371,
347373,
347375,
348246,
348247,
348317,
348318,
348322,
348323,
348324,
348325,
348327,
348328,
348329,
348331,
},
["Âme éplorée"] = {
257010,
265878,
},
["Cosmetic Dead Hanging"] = {
257012,
},
["Pointe fracturée"] = {
257015,
257017,
257020,
265757,
265758,
265759,
},
["Cosmetic Dead Hanging While Kneeling"] = {
257018,
},
["Cosmetic Dead Drowned (Drowned Frozen) (DNT)"] = {
257022,
},
["Initialisation de l’île"] = {
257025,
},
["Allume-mèche"] = {
257028,
257033,
258634,
259273,
271839,
271840,
},
["Cosmetic Dead While Chanting"] = {
257029,
},
["Effroi persistant"] = {
257030,
265882,
1251813,
},
["Appel de l’effroi"] = {
257032,
},
["Ablation de l’estomac"] = {
257035,
},
["Charge graisseuse"] = {
257037,
257038,
},
["Lien farouche"] = {
257042,
257043,
},
["Pluie de putréfaction"] = {
257046,
257047,
257051,
257060,
257061,
},
["Fureur de bec"] = {
257054,
},
["Larry Bug Test"] = {
257057,
},
["Sol putréfié"] = {
257065,
},
["Ho, hisse !"] = {
257067,
},
["Dominer les faibles"] = {
257070,
257072,
},
["Dagger Foot Cosmetic"] = {
257071,
},
["Invocation de goliath barbelé"] = {
257085,
},
["Puanteur infâme"] = {
257090,
257094,
},
["Sandales en lin battu par les marées"] = {
257095,
},
["Mitaines en lin battu par les marées"] = {
257096,
},
["Chaperon en lin battu par les marées"] = {
257097,
},
["Pantalon en lin battu par les marées"] = {
257099,
},
["Mandale d’enchaînement"] = {
257100,
},
["Spallières en lin battu par les marées"] = {
257101,
},
["Ceinture en lin battu par les marées"] = {
257102,
},
["Brassards en lin battu par les marées"] = {
257103,
},
["Robe en lin battu par les marées"] = {
257104,
},
["Cape en lin battu par les marées"] = {
257107,
},
["Cape des abysses brodée"] = {
257114,
257115,
257116,
},
["Numéro 7"] = {
257117,
},
["Gants des abysses brodés"] = {
257118,
},
["Gants des abysses imprégnés"] = {
257120,
},
["Gants des abysses blasonnés"] = {
257121,
},
["Braies des abysses brodées"] = {
257122,
},
["Braies des abysses imprégnées"] = {
257123,
},
["Braies des abysses blasonnées"] = {
257124,
},
["Sac des abysses"] = {
257125,
257126,
257127,
},
["Sac des abysses brodé"] = {
257128,
257129,
257130,
},
["Bannière de combat : esprit de liberté"] = {
257131,
257132,
257133,
274827,
},
["Bannière de combat : défense de phalange"] = {
257134,
257135,
257136,
274836,
},
["Bannière de combat : rapidité de ralliement"] = {
257137,
257138,
257139,
},
["REUSE ME (DNT)"] = {
257140,
282541,
282721,
283036,
283037,
283096,
290660,
},
["Pet - Hot Air Balloon (DNT)"] = {
257141,
},
["Le mojo, mec"] = {
257142,
},
["Poigne terrestre"] = {
257143,
275821,
387657,
},
["Collecte de cuir"] = {
257146,
257147,
257148,
},
["Collecte d’écailles"] = {
257149,
257150,
257151,
},
["Collecte d’os"] = {
257152,
257153,
257154,
},
["Technique de dépeçage : collecte de cuir (rang 1)"] = {
257155,
},
["Technique de dépeçage : collecte de cuir (rang 2)"] = {
257158,
},
["Technique de dépeçage : collecte de cuir (rang 3)"] = {
257159,
},
["Technique de dépeçage : collecte d’os (rang 1)"] = {
257162,
},
["Technique de dépeçage : collecte d’os (rang 2)"] = {
257163,
},
["Technique de dépeçage : collecte d’os (rang 3)"] = {
257164,
},
["Technique de dépeçage : collecte d’écailles (rang 1)"] = {
257165,
},
["Technique de dépeçage : collecte d’écailles (rang 2)"] = {
257166,
},
["Technique de dépeçage : collecte d’écailles (rang 3)"] = {
257167,
},
["Entaille maudite"] = {
257168,
},
["Tempête sauvage"] = {
257170,
275775,
},
["Update Phase Shift and Zone Auras and Despawn Summons"] = {
257177,
},
["La monture est morte"] = {
257180,
},
["Invocation de bûcheron gardien"] = {
257194,
257198,
281891,
281892,
},
["Bombe noyau-de-lave"] = {
257199,
257201,
257202,
257211,
},
["Costume de cheval sale"] = {
257204,
257205,
},
["Crémation sacrée"] = {
257206,
},
["Invocation de Golly"] = {
257207,
},
["Check if all quests are accepted (DNT)"] = {
257210,
},
["Barre d’énergie de Khaz’goroth"] = {
257213,
},
["Création des Titans"] = {
257214,
258408,
258419,
258420,
258422,
258423,
258424,
258425,
258431,
258432,
258433,
258434,
258435,
258436,
},
["Forgé par les Titans"] = {
257215,
},
["Ouste"] = {
257217,
279313,
295626,
448147,
448151,
450149,
451408,
451410,
1219657,
1262675,
1271142,
},
["Sac"] = {
257219,
},
["Charge en piqué"] = {
257221,
257222,
257224,
266988,
266989,
},
["Crocs dentelés"] = {
257223,
260455,
314870,
314871,
},
["Griffe épineuse"] = {
257225,
264140,
277395,
},
["Zeecha est morte"] = {
257227,
257245,
},
["Explosion barbelée"] = {
257228,
},
["Rosser un maudit scélérat"] = {
257229,
257230,
},
["Éruption d’ombres"] = {
257238,
257240,
257484,
},
["Boule de feu de Norgannon"] = {
257241,
},
["Éclair de givre de Norgannon"] = {
257242,
},
["Projectile des Arcanes de Norgannon"] = {
257243,
},
["Fuite de Talanji"] = {
257248,
257249,
},
["Peau-de-ronces"] = {
257250,
257251,
},
["Play Chapter 1 Movie (DNT)"] = {
257255,
},
["Invocation de bûcheron"] = {
257259,
257261,
},
["Sabre vent-vif"] = {
257267,
257268,
257269,
257278,
257293,
257454,
413139,
413140,
413143,
413145,
413146,
413147,
413149,
},
["Ciblé"] = {
257277,
309312,
},
["Hunter Focus -40%"] = {
257280,
},
["Murmures mystérieux"] = {
257290,
},
["Nourrir l’ara"] = {
257294,
},
["Ronceforme"] = {
257297,
272285,
},
["Braise de rage"] = {
257298,
257299,
257300,
},
["Shrapnel enflammé"] = {
257308,
},
["Aimed Sjot"] = {
257311,
257312,
},
["Bombe de poudre noire"] = {
257314,
257315,
},
["Halte là !"] = {
257316,
},
["Emprise de Zardrax"] = {
257319,
},
["Les Dazar’ai - Terminé"] = {
257323,
},
["Échappée"] = {
257325,
396224,
},
["Fracas empalant"] = {
257326,
},
["Essence éveillée"] = {
257327,
},
["Garde-âme"] = {
257328,
274458,
274459,
314797,
},
["Vous étiez prévenu"] = {
257329,
257331,
257335,
262038,
},
["Griffe de choc"] = {
257333,
257337,
267551,
275102,
1217294,
1217295,
1217296,
},
["Daim en train de manger"] = {
257341,
},
["Frappe déterminée"] = {
257345,
},
["Jaillissement épineux"] = {
257351,
425181,
},
["Âme immonde"] = {
257359,
},
["none"] = {
257368,
},
["Salve d’âme immonde"] = {
257385,
},
["Fermé"] = {
257386,
},
["Tenir l’arc - Etat"] = {
257389,
},
["Pourriture terrestre"] = {
257390,
257393,
277649,
277650,
},
["Choc pointu"] = {
257396,
},
["Baume de soin"] = {
257397,
},
["Courroux du golem"] = {
257400,
257401,
},
["Dés pipés : Sur le pont !"] = {
257402,
},
["Disparition du crochet"] = {
257406,
257439,
},
["Revers brutal"] = {
257412,
257426,
},
["Flammes de propulseur"] = {
257416,
448491,
1219172,
},
["Javelot épineux"] = {
257429,
},
["Sur le pont !"] = {
257435,
},
["Emprise des damnés"] = {
257438,
323827,
},
["Sephrak - Garde"] = {
257441,
},
["Vengeance d’Ateena"] = {
257443,
257445,
},
["Étreinte verdoyante"] = {
257444,
360995,
361195,
370115,
373514,
396557,
409895,
1242513,
1242514,
},
["Vengeance de Jocasta"] = {
257447,
257449,
},
["Au crochet"] = {
257452,
257459,
321768,
},
["Totem de fracturation"] = {
257455,
257480,
257481,
258475,
268204,
268206,
},
["Pterreurdactyle libéré"] = {
257456,
},
["Lancer d’arêtes"] = {
257457,
},
["Dés pipés : Navire de guerre"] = {
257458,
},
["Débris embrasés"] = {
257460,
347935,
},
["Sephrak - Prêt au combat, Boss"] = {
257463,
},
["Invocation d’un jeune pterreurdactyle"] = {
257466,
},
["Regard de l’âme"] = {
257467,
257468,
257489,
},
["Renforcement de la gemme de mandeciel"] = {
257469,
257486,
257487,
},
["Carapace incrustée"] = {
257477,
},
["Jet de lance chargé"] = {
257490,
257492,
257493,
},
["Sillage des Éperonneurs"] = {
257491,
257494,
},
["Bulle de protection"] = {
257496,
},
["Gardien de la forêt"] = {
257499,
1217474,
1217484,
},
["Hurlement dissuasif"] = {
257502,
},
["Cosmetic - WASit02 and Fish Breakable"] = {
257507,
280186,
},
["Libération du rak’jani"] = {
257509,
266203,
},
["Subjugation du mandeciel"] = {
257512,
},
["Trouver toutes les piles"] = {
257513,
},
["Ossements sans repos"] = {
257515,
},
["Frappe pourrie"] = {
257518,
257519,
},
["Lapin en train de manger"] = {
257529,
},
["Châtiment divin de Norgannon"] = {
257532,
},
["Courroux de Norgannon"] = {
257533,
},
["Sombre éclair de Norgannon"] = {
257534,
},
["Piège de Huran"] = {
257539,
},
["Entaille dentelée"] = {
257543,
257544,
},
["Cosmetic - Boar Eating"] = {
257545,
},
["Invocation du scion de Rakjan"] = {
257547,
},
["Vocifération mortelle"] = {
257548,
358635,
},
["Coup rocailleux"] = {
257549,
},
["Client Scene Start"] = {
257550,
264095,
264346,
},
["Client Scene Aura Cancel"] = {
257551,
},
["Frappe terrestre"] = {
257552,
352671,
404482,
420125,
},
["Pierre tourbillonnante"] = {
257553,
},
["Giroflée"] = {
257556,
},
["[NOT USED] Summon Hatchling (Orange)"] = {
257557,
},
["[NOT USED] Summon Black Hatchling"] = {
257560,
},
["[NOT USED] Summon Hatchling (Brown)"] = {
257562,
},
["L’arrivée"] = {
257565,
},
["Tainted Guardian Idle (DNT)"] = {
257566,
},
["Aura cosmétique"] = {
257568,
},
["Mort du squelette"] = {
257569,
257573,
257574,
257576,
},
["Add All Players in 300 yards to Tap List (Dead or Alive)"] = {
257581,
},
["Regard enragé"] = {
257582,
271526,
},
["Échappée d’Argus"] = {
257586,
},
["Décision du triumvirat"] = {
257587,
},
["Vision des Coursevent"] = {
257589,
},
["Animation terrestre"] = {
257590,
257592,
},
["Don de la Couronne"] = {
257591,
},
["Appel d’enrageterre"] = {
257593,
},
["Apparition d’enrageterre"] = {
257595,
},
["Imprégnation d’azérite"] = {
257596,
257597,
271698,
275806,
275807,
275808,
275812,
275813,
275814,
275817,
275818,
275819,
276102,
276104,
276105,
},
["Pterreurdactyle secouru"] = {
257599,
},
["Perroquet particulier de Perculia"] = {
257603,
},
["Char de Chaud"] = {
257604,
},
["Invocation d’Argus"] = {
257605,
},
["Départ d’Argus"] = {
257606,
},
["Expulsion tourmentée"] = {
257610,
257611,
257613,
257614,
257643,
},
["Éviscération"] = {
257618,
328082,
420051,
1269630,
},
["Tirs piégés"] = {
257621,
257622,
1220290,
1220309,
1220353,
1220370,
1220375,
1222788,
1225925,
1225935,
1226288,
},
["Féticheur - Discours"] = {
257623,
},
["Fracas terrestre"] = {
257629,
},
["Echappement de poussière"] = {
257640,
},
["Ping d’invocation : Mettre fin au bombardement de Rak’jan"] = {
257646,
},
["Crochet sauvage"] = {
257647,
},
["Lâcher de grog"] = {
257648,
257699,
},
["Rage bouillante"] = {
257649,
257650,
283206,
283207,
283208,
377384,
},
["Fumée asphyxiante"] = {
257651,
},
["Rage à la terre"] = {
257659,
257660,
257661,
},
["Invocation de véhicule de Rak’jan l’Indompté"] = {
257668,
},
["Breakable WAHammer 01"] = {
257669,
258240,
260439,
},
["Fureur de G’huun"] = {
257670,
},
["Larry Test Heal"] = {
257672,
},
["Apparition de limons"] = {
257681,
},
["Ping d’apparition de limon"] = {
257682,
},
["Masque tiki"] = {
257685,
277065,
},
["Emote - Voir la dérobade de Venrik"] = {
257686,
},
["Emote - Dérobade de Venrik"] = {
257687,
},
["Brasier tiki"] = {
257689,
257692,
258421,
279247,
279249,
},
["Icône A"] = {
257695,
},
["Icône B"] = {
257696,
},
["Icône C"] = {
257697,
},
["Chope de grog caustique lâchée"] = {
257698,
},
["Téléportation vers Atal’Dazar"] = {
257700,
275277,
293667,
},
["Téléportation à Port-Liberté"] = {
257701,
},
["Pages de thèse sur la défense d’un sanglier"] = {
257706,
},
["Éclaboussure de grog caustique"] = {
257708,
},
["8.0 Blacksmithing"] = {
257709,
},
["8.0 Blacksmithing - Teach"] = {
257710,
},
["Scie à os de cérémonie"] = {
257715,
},
["Tome ancien runelié"] = {
257716,
},
["Faucille d’éviscération"] = {
257717,
},
["Lame dentelée des Drust"] = {
257718,
},
["Fétiche rituel"] = {
257719,
},
["Vase akun’jar"] = {
257720,
},
["Urne de passage"] = {
257721,
},
["Idole de Rezan"] = {
257722,
},
["Chaperon de grand apothicaire"] = {
257723,
},
["Masque vaudou de Bwonsamdi"] = {
257724,
},
["Traversée du voile"] = {
257731,
},
["Beuglement fracassant"] = {
257732,
},
["Réserve personnelle de Raoul"] = {
257734,
},
["Sous la table"] = {
257735,
},
["Grain foudroyant"] = {
257736,
257737,
},
["Rage aveugle"] = {
257739,
257741,
343371,
343372,
420525,
420531,
420604,
422139,
455549,
455551,
455555,
},
["Tir de grappin"] = {
257745,
257746,
261222,
261233,
},
["Appareil photo P.R.O.F.I.L. emprunté"] = {
257750,
262333,
},
["Furie ravageuse"] = {
257756,
257757,
},
["Diplomatie : Amani"] = {
257758,
},
["Flacon de mojo sauvage"] = {
257770,
},
["Maccarbre inactif"] = {
257771,
},
["Pas de peste"] = {
257774,
257775,
},
["Couteau estropiant"] = {
257777,
},
["Frappe d’âme en peine"] = {
257778,
257781,
},
["Diplomatie : Furie-des-sables"] = {
257779,
},
["Enlaidissement"] = {
257780,
},
["Mojo de frappe d’âme en peine"] = {
257782,
},
["Dagues expéditives"] = {
257785,
263019,
263020,
265503,
},
["Phase personnelle d’arène de Port-Liberté"] = {
257786,
},
["Voyage en barge"] = {
257788,
257789,
},
["Peur hurlante"] = {
257791,
422959,
449455,
},
["Disabled Portal Visual"] = {
257792,
},
["Voyage en barge, Invocation d’un Troll"] = {
257794,
},
["Breuvage vampirique"] = {
257798,
},
["Tenue de parade des Éperonneurs"] = {
257800,
},
["Despawn Freehold Arena Personal Phase"] = {
257801,
},
["Mâchoire venimeuse"] = {
257804,
257805,
},
["Azshara"] = {
257809,
},
["Préparer la barge"] = {
257811,
},
["Sous la même bannière"] = {
257821,
},
["[DNT] Summon Ungo"] = {
257822,
},
["[DNT] Despawn Cauldron + WD"] = {
257824,
},
["[DNT] Summon Cauldron"] = {
257825,
257838,
257844,
},
["Graisseux"] = {
257829,
257950,
},
["Attrape-cochon - Manche 1 - Intro"] = {
257830,
282337,
282338,
282339,
282340,
282341,
282342,
},
["Attrape…"] = {
257831,
318682,
},
["Gruik !"] = {
257832,
},
["Worshipper Empower (DNT)"] = {
257836,
},
["[DNT] Summon Iri"] = {
257839,
},
["General Trigger - 132 - Self"] = {
257843,
},
["[DNT] Summon Kor"] = {
257845,
},
["Attrape-cochon - Manche 2 - Intro"] = {
257850,
},
["Feindre la mort permanent (kit d’animation de sommeil + étourdissement) (aucun mouvement)"] = {
257852,
359877,
},
["Sorcière canalisant un sort"] = {
257853,
},
["Phase de barge"] = {
257873,
},
["Squelettes enragés"] = {
257874,
},
["Espèce de sale petit voleur de bonbons !"] = {
257875,
},
["Attrape-cochon - Manche 4 - Intro"] = {
257876,
},
["Fente vaillante"] = {
257878,
},
["Brise-lames"] = {
257882,
257883,
257884,
395167,
395168,
395169,
},
["Flaque d’eau saumâtre"] = {
257886,
279959,
},
["WAMarteau (peut être interrompu) 01"] = {
257888,
390427,
},
["Invocation d’un griffon de fuite"] = {
257897,
},
["Motivation douloureuse"] = {
257899,
},
["Carapace rebondissante"] = {
257900,
257901,
257902,
257904,
257905,
257906,
},
["Lame huilée"] = {
257908,
1214712,
},
["Rage déchaînée"] = {
257911,
284883,
297925,
297929,
297931,
297936,
},
["Esprit de la mère"] = {
257912,
},
["Détruire l’effigie"] = {
257913,
1257871,
1257903,
},
["Attraper un cochon"] = {
257915,
257917,
},
["Défense vaillante"] = {
257916,
},
["Urne aux voix"] = {
257918,
277739,
277740,
},
["Torche de corruption"] = {
257920,
257921,
},
["WAAstiquage (peut être interrompu) 01"] = {
257925,
314020,
},
["Rage de Gul’dan"] = {
257926,
},
["Peur de Sargeras"] = {
257931,
258739,
},
["Dés de Harlan - Murmures de boss 01"] = {
257934,
},
["Dés de Harlan - Murmures de boss 02"] = {
257935,
},
["Appel de la matriarche"] = {
257936,
257951,
261467,
261475,
},
["Dés de Harlan - Murmures de boss 03"] = {
257937,
},
["Dés de Harlan - Murmures de boss 04"] = {
257940,
},
["Frisson de la chasse"] = {
257944,
257946,
312365,
1265051,
},
["Mouvements de l’ombre"] = {
257945,
},
["Effet vaporeux"] = {
257948,
},
["Kill Credit: Voice"] = {
257953,
},
["Kill Credit: Eyes"] = {
257954,
},
["Fel Reaver Hover"] = {
257955,
},
["Masque tiki (zandalari)"] = {
257957,
258061,
},
["Chaînes de Sargeras"] = {
257961,
},
["Condamnation de Sargeras"] = {
257966,
257987,
258088,
},
["Death Titan Floating in Space Visual"] = {
257967,
},
["Hydratation"] = {
257982,
294203,
365873,
431683,
1279690,
1279691,
1280336,
1280337,
1283404,
},
["Contrarier"] = {
257988,
},
["Création en étoffe"] = {
257992,
},
["Création en cuir"] = {
257993,
},
["Création en mailles"] = {
257994,
},
["Création en plaques"] = {
257995,
},
["Brouillard zuvembi"] = {
257998,
259060,
},
["Téléportation vers le portail du Puits de soleil"] = {
257999,
},
["Liens brisés"] = {
258000,
},
["Recherche de flaque"] = {
258002,
},
["Mare de sang"] = {
258003,
258004,
294667,
294669,
1301052,
},
["Fury Subsides"] = {
258006,
},
["Module apocalyptique"] = {
258007,
258206,
258207,
},
["Ascenseur - Audio"] = {
258008,
},
["Dragage des profondeurs"] = {
258009,
258010,
258011,
},
["Sentiment d’effroi"] = {
258018,
},
["Voyage en barge, Invocation d’un Troll squelettique"] = {
258019,
},
["Gangrebroyeur sancteforge"] = {
258022,
},
["Ruche d’aile-de-bile brisée"] = {
258023,
},
["Châtiment collectif"] = {
258026,
258027,
258782,
258783,
},
["Doug Test - Undesaturate Aura"] = {
258028,
},
["Séquence d’initialisation"] = {
258029,
},
["Zone apocalyptique"] = {
258030,
258034,
258035,
},
["AI Whisper Points 0 @ Target"] = {
258031,
314967,
},
["Energy Fill [DNT]"] = {
258032,
265249,
276280,
},
["Energy Drain [DNT]"] = {
258033,
265250,
274558,
274561,
},
["Impulsion apocalyptique"] = {
258037,
258038,
},
["Faux fatale"] = {
258039,
},
["Argus P1 Energy Controller"] = {
258041,
},
["Argus P2 Energy Controller"] = {
258042,
},
["Éclatement d’âme"] = {
258043,
},
["Argus P4 Energy Controller"] = {
258044,
},
["Blood Troll Dive (DNT)"] = {
258048,
},
["Voyage en barge, Invocation d’un chevaucheur de chauve-souris"] = {
258049,
},
["Mignonisé"] = {
258053,
},
["Tourbillon saumâtre"] = {
258054,
},
["Ping d’aggro d’anguille"] = {
258056,
},
["Kill Credit: Zul"] = {
258057,
},
["Pincement"] = {
258058,
297584,
389255,
468672,
468677,
472323,
},
["Sabot-Tonnerre de Haut-Roc"] = {
258060,
},
["Fétiche de mojo d’Hanzabu"] = {
258062,
},
["Une offrande à la mort"] = {
258063,
},
["Voyage en barge, Invocation de Talanji"] = {
258064,
},
["Fureur de Talanji"] = {
258066,
},
["Trigger Talanji Death Beam (DNT)"] = {
258067,
},
["Retrait de Fureur"] = {
258069,
},
["Piqûre urticante"] = {
258075,
260016,
},
["Rayon d’effigie"] = {
258077,
},
["Rugissement glaçant"] = {
258078,
259854,
},
["Mâchouille violente"] = {
258079,
326909,
},
["Cosmetic - Ready Thrown Anim Kit"] = {
258081,
},
["Griffes glaciales"] = {
258082,
390223,
},
["Mythic P1 Cleanup"] = {
258083,
},
["Conversation : soigné"] = {
258091,
},
["Mojo de feu"] = {
258092,
},
["Souffle de Vol’jamba"] = {
258094,
},
["Yeux de Vol’jamba"] = {
258097,
258799,
},
["Spirale funeste"] = {
258103,
473519,
1215787,
1215790,
1215793,
1215810,
1215881,
1215884,
1215889,
1216453,
1216474,
1216745,
1216748,
1223240,
},
["Argus Mythic Transform"] = {
258104,
},
["Œil de Vol’jamba"] = {
258105,
258106,
258109,
},
["Âme purifiée"] = {
258121,
},
["Cellule vide"] = {
258122,
},
["Avertissement de détonation"] = {
258123,
},
["Evénement de repoussement d’effigie"] = {
258127,
},
["Feu de joie 8FX (avec son)"] = {
258131,
},
["Attaque de flagellants"] = {
258132,
},
["Sombre pas"] = {
258133,
389424,
391642,
420886,
1286169,
1286173,
},
["Poigne drainante"] = {
258136,
258137,
258140,
},
["Trait d’eau de mer"] = {
258142,
},
["Phase Prereq - Helena's House"] = {
258145,
},
["Morsure blessante"] = {
258147,
},
["Explosion salée"] = {
258150,
271046,
},
["Dôme d’eau"] = {
258153,
},
["Taz’dingo !"] = {
258154,
265319,
},
["Pencil In Ear - Gnome - Cosmetic"] = {
258161,
},
["Frappe de plaie"] = {
258162,
},
["Conversation : chariot prêt"] = {
258163,
},
["Nova de sable"] = {
258175,
258196,
258211,
},
["Blood Troll Missile (DNT)"] = {
258176,
},
["Grit Nova"] = {
258178,
},
["Enchaînement jumelé"] = {
258183,
258184,
265323,
265324,
265332,
265341,
},
["Déclencheur de sort"] = {
258185,
},
["Enchaînement écrasant"] = {
258186,
},
["Fracture terrestre"] = {
258188,
},
["Fureur du phénix"] = {
258189,
258191,
260427,
},
["Chapeau des Lamineurs"] = {
258192,
},
["Générique - créateur de démon (soin complet)"] = {
258193,
},
["Credit - Cyril White"] = {
258198,
},
["Piquants perforants"] = {
258200,
258201,
258204,
277415,
},
["Décombres"] = {
258202,
322778,
},
["Tir de l’ombre"] = {
258212,
261998,
1226949,
1306170,
},
["Bondir vers Hir’eek"] = {
258213,
258217,
259111,
},
["Discussion de Zala’mar - 01"] = {
258214,
},
["Lancer de sève"] = {
258223,
},
["Lancer de mine"] = {
258224,
258305,
285356,
472633,
},
["Protection de la Cime"] = {
258225,
},
["Gant lesté"] = {
258230,
},
["Piquant-fléchette hypodermique"] = {
258235,
258236,
259226,
261567,
},
["Ruée de pierre"] = {
258237,
},
["Discussion de Zala’mar - 02"] = {
258238,
},
["Digging Through The Past - Deliver Book Credit"] = {
258239,
},
["Au pied !"] = {
258242,
259592,
},
["combat test"] = {
258243,
},
["Discussion de Zala’mar - 03"] = {
258244,
},
["Soumettre le gardien souillé"] = {
258246,
},
["Perché"] = {
258247,
},
["Incantation IA - Donner une arme : épées"] = {
258248,
},
["Incantation IA - Donner un casque"] = {
258251,
},
["Incantation IA - Donner une bannière"] = {
258253,
},
["Porte-clés"] = {
258254,
},
["Explosion de corruption infâme"] = {
258255,
},
["Bombe de piquants"] = {
258257,
258258,
260148,
260149,
},
["Quest Credit - The Sea Shrine - Investigate"] = {
258263,
},
["Nisha est à proximité"] = {
258265,
309504,
},
["Nisha Guardian Spawn - Equipment Check"] = {
258267,
},
["Avec des épées"] = {
258271,
},
["Citrouille"] = {
258273,
258292,
},
["Pistol Shot - Kul Tiran Axe Spell Visual"] = {
258274,
},
["Avec un bâton"] = {
258275,
},
["Has Scythe"] = {
258276,
},
["Avec un heaume"] = {
258277,
},
["Répulsif visqueux anti-piquant"] = {
258278,
},
["Avec une bannière"] = {
258279,
},
["Invocation de P’tit Tika"] = {
258280,
274202,
},
["Gardien de Nisha - Casque"] = {
258281,
},
["Maintien d’invocation - P’tit Tika"] = {
258282,
},
["Ping Raptor Baby - Quest Complete"] = {
258283,
},
["Gardien de Nisha - Bannière"] = {
258284,
},
["Phase Prereq - Tea Party"] = {
258286,
},
["Incantation IA - Donner une arme : bâton"] = {
258287,
},
["AI Cast - Give Weapon: Sethrak Scythe"] = {
258289,
},
["Kill Credit (DNT)"] = {
258293,
1288339,
258294,
258307,
264807,
268043,
288122,
288123,
288287,
289210,
289938,
320090,
321013,
321341,
321668,
323023,
324465,
324491,
331681,
332813,
332925,
333328,
334085,
356617,
356768,
356780,
356858,
356882,
356903,
357395,
361456,
363281,
374266,
375409,
376602,
377275,
377424,
377529,
381898,
382011,
386217,
389187,
390559,
390731,
390735,
390739,
390743,
394755,
396389,
396398,
398146,
398429,
398457,
399737,
403837,
406114,
432811,
468759,
1225313,
1225314,
1226358,
1226409,
1226603,
1226701,
1226722,
1226735,
1226771,
1226775,
1226791,
1226912,
1226959,
1226965,
1227070,
1227392,
1227752,
1227765,
1228089,
1228090,
1228112,
1228118,
1228121,
1228122,
1228123,
1228232,
1228275,
1228276,
1228277,
1228309,
1228310,
1228311,
1228312,
1228346,
1228434,
1228730,
1229022,
1229023,
1229025,
1229027,
1229068,
1229069,
1229070,
1229180,
1229182,
1229184,
1229259,
1229350,
1229355,
1229707,
1229738,
1230191,
1230303,
1230337,
1230348,
1230559,
1230614,
1230991,
1231205,
1231302,
1231419,
1231421,
1231422,
1231423,
1231512,
1231562,
1231563,
1231564,
1231565,
1231666,
1231728,
1231781,
1231905,
1231957,
1231958,
1231960,
1231961,
1231963,
1231973,
1231977,
1231998,
1232381,
1232583,
1232594,
1232595,
1232642,
1232805,
1232827,
1232889,
1233063,
1233068,
1233089,
1233161,
1233180,
1233279,
1233510,
1233658,
1233810,
1233811,
1233812,
1233889,
1233914,
1233961,
1234007,
1234008,
1234081,
1234198,
1234203,
1234711,
1235084,
1235085,
1235086,
1235087,
1235304,
1235697,
1235699,
1235700,
1235702,
1235800,
1235980,
1235981,
1235982,
1235983,
1235991,
1237005,
1237229,
1237243,
1237248,
1237249,
1237250,
1237296,
1237705,
1237733,
1237820,
1237841,
1237946,
1238003,
1238011,
1238148,
1238357,
1238448,
1238464,
1238690,
1238864,
1238992,
1238993,
1239055,
1239056,
1239060,
1239061,
1239064,
1239102,
1239104,
1239105,
1239165,
1239453,
1239561,
1239566,
1239624,
1239636,
1239637,
1239687,
1239690,
1239692,
1239695,
1239698,
1239808,
1240007,
1240230,
1240572,
1240825,
1241055,
1241062,
1241063,
1241071,
1241072,
1241074,
1241081,
1241258,
1241608,
1242360,
1242511,
1242516,
1242538,
1242748,
1243098,
1243099,
1243100,
1243101,
1243269,
1243645,
1243754,
1243869,
1243907,
1243954,
1244044,
1244488,
1244522,
1244938,
1245106,
1245107,
1245108,
1245109,
1245172,
1245185,
1245374,
1245451,
1245488,
1245491,
1245494,
1245512,
1245718,
1245737,
1245738,
1245739,
1245740,
1245799,
1245800,
1245801,
1245804,
1245805,
1245806,
1245807,
1245808,
1245809,
1245810,
1245811,
1245812,
1245813,
1245814,
1245815,
1245816,
1245817,
1245818,
1245819,
1245820,
1245821,
1245822,
1246063,
1246064,
1246339,
1246356,
1246533,
1246534,
1246535,
1246547,
1246624,
1246658,
1246872,
1246994,
1246995,
1246996,
1247023,
1247024,
1247277,
1247541,
1247543,
1247567,
1247680,
1248017,
1248632,
1248767,
1248779,
1248838,
1249532,
1249904,
1250022,
1250474,
1250488,
1250641,
1250643,
1250645,
1250647,
1250863,
1250946,
1251076,
1251078,
1251404,
1251648,
1251810,
1251994,
1252014,
1252015,
1252536,
1252537,
1252562,
1252563,
1252568,
1252569,
1252571,
1252573,
1252583,
1252792,
1253077,
1253955,
1253956,
1254001,
1254003,
1254005,
1254006,
1254009,
1254011,
1254012,
1254014,
1254027,
1254028,
1254029,
1254031,
1254033,
1254267,
1254862,
1254866,
1254868,
1255181,
1255458,
1255561,
1256084,
1256088,
1256094,
1256114,
1256297,
1256377,
1256513,
1256514,
1256515,
1256633,
1256634,
1256662,
1256663,
1256668,
1256670,
1256721,
1257277,
1257331,
1257568,
1257787,
1257805,
1257881,
1257899,
1258000,
1258002,
1258029,
1258059,
1258094,
1258111,
1258187,
1258249,
1258250,
1258259,
1258262,
1258387,
1258388,
1258390,
1258399,
1258477,
1258628,
1258779,
1258785,
1258791,
1258793,
1258795,
1258796,
1258855,
1258943,
1258982,
1258985,
1258999,
1259267,
1259268,
1259269,
1259385,
1259401,
1259414,
1259435,
1259473,
1259506,
1259759,
1260002,
1260014,
1260053,
1260065,
1260240,
1260391,
1260392,
1260433,
1260437,
1260438,
1260468,
1260721,
1260802,
1261054,
1261277,
1261580,
1261581,
1261646,
1261955,
1261964,
1262153,
1262259,
1262874,
1263312,
1263402,
1263418,
1263437,
1263503,
1263596,
1263609,
1264667,
1264672,
1264793,
1264907,
1265373,
1265410,
1266092,
1266114,
1266463,
1266477,
1266550,
1266552,
1266629,
1266812,
1266824,
1266990,
1268719,
1268777,
1268778,
1268779,
1268780,
1269003,
1269296,
1270183,
1270434,
1270785,
1270861,
1270971,
1271200,
1271219,
1271330,
1271345,
1271403,
1271404,
1271591,
1271845,
1272066,
1272303,
1272313,
1272619,
1272654,
1272656,
1272657,
1272659,
1272836,
1272861,
1272954,
1272964,
1273304,
1276194,
1276245,
1276251,
1276254,
1276255,
1277023,
1277435,
1277791,
1277792,
1277850,
1277977,
1278085,
1278120,
1278804,
1278900,
1279061,
1279135,
1279727,
1279733,
1279735,
1279787,
1280100,
1280635,
1281436,
1281898,
1282627,
1282657,
1282867,
1282949,
1283050,
1283784,
1284953,
1284985,
1285011,
1285047,
1285426,
1285654,
1285672,
1285674,
1285679,
1285721,
1285797,
1285806,
1285852,
1285953,
1285959,
1285960,
1285963,
1285967,
1286063,
1286067,
1286101,
1286116,
1286117,
1286157,
1286162,
1286163,
1286230,
1286256,
1286296,
1286300,
1286311,
1286346,
1286376,
1286379,
1286380,
1286382,
1286393,
1286418,
1286494,
1286507,
1286508,
1286548,
1286552,
1286558,
1286575,
1286659,
1286673,
1286692,
1286710,
1286910,
1286975,
1286977,
1287033,
1287039,
1287089,
1287103,
1287307,
1287309,
1287310,
1287341,
1287356,
1287394,
1287417,
1287418,
1287419,
1287699,
1287744,
1287748,
1287777,
1288644,
1288645,
1288650,
1288663,
1289301,
1290164,
1290455,
1290483,
1290484,
1290487,
1290948,
1290951,
1291264,
1291325,
1291422,
1291479,
1291586,
1291666,
1292284,
1292346,
1292462,
1292491,
1293283,
1293621,
1293785,
1293935,
1294045,
1294075,
1294421,
1294538,
1294758,
1295054,
1295375,
1295376,
1295733,
1297669,
1298114,
1298702,
1298703,
1298704,
1298705,
1298706,
1298708,
1298709,
1298710,
1298711,
1298712,
1299978,
1300060,
1300179,
1300182,
1300183,
1300184,
1300203,
1300315,
1300319,
1300368,
1300370,
1300632,
1300688,
1300693,
1300731,
1300758,
1300832,
1300887,
1301985,
1302386,
1303212,
1307879,
1308088,
1308098,
1308099,
1308120,
1310364,
1310368,
1310370,
1313550,
1314944,
1316979,
1316980,
1317220,
1318904,
1318906,
1320859,
1320958,
1320968,
1320988,
1327717,
1288831,
1291625,
1291626,
1291627,
1291628,
1293453,
1293625,
1301251,
1301262,
1301305,
1301321,
1301409,
1301419,
1301542,
1301545,
1301569,
1302021,
1302050,
1302164,
1302168,
1302240,
1308934,
1309753,
1310202,
},
["PAS LA FIGURE !"] = {
258295,
258296,
259375,
272143,
},
["Appeler le balbuzard"] = {
258299,
},
["Joue au chat et à la souris"] = {
258301,
258330,
258331,
258332,
},
["Disparition de Tika"] = {
258302,
},
["Directions de Natal’hakata"] = {
258308,
},
["Bwonsamdi Final Convo (DNT)"] = {
258311,
},
["Invocation de Salton"] = {
258312,
},
["Menotte"] = {
258313,
},
["Kill Credit Loti"] = {
258314,
},
["Téléportation au scénario"] = {
258315,
304327,
},
["Saisir le bras"] = {
258316,
},
["Bouclier d’émeute"] = {
258317,
},
["Opened Bwonsamdi's Gate (DNT)"] = {
258319,
313730,
},
["Saisir la jambe"] = {
258320,
},
["Lame crasseuse"] = {
258321,
},
["Quest Credit - Jewel of the Tides - Talk to Salton"] = {
258322,
},
["Sea Shrine - Glow Effect"] = {
258325,
},
["Vapeurs enrageantes"] = {
258329,
},
["Trousseau de clés de Port-Liberté"] = {
258333,
},
["Abandon - Supprimer le suivi de quêtes"] = {
258335,
},
["Tonneau du voile noir"] = {
258337,
258338,
258874,
258875,
258878,
},
["Boule de neige gelée"] = {
258342,
},
["Apparition gorille endormi"] = {
258343,
},
["Event - Witch Trial Started"] = {
258345,
},
["Port to End Scene Location"] = {
258348,
},
["Téléportation - Disparition"] = {
258351,
},
["Conversation - Fin de combat"] = {
258353,
},
["Rayon de foudre"] = {
258355,
258356,
},
["Despawn Tortollan Summons"] = {
258358,
},
["Lancer du bois"] = {
258362,
443803,
443804,
},
["Tas de ferraille"] = {
258365,
},
["Cosmetic Blood Horror"] = {
258367,
258368,
},
["Death Titan Test"] = {
258369,
},
["Étreinte de l’Annihilateur"] = {
258373,
258375,
},
["Trick Shots Aimed Shot Targeting"] = {
258374,
},
["Trick Shots Rapid Fire Targeting"] = {
258376,
},
["Ping de réinitialisation"] = {
258694,
258708,
259789,
261929,
},
["Quest Credit - The Violet Shrine - Investigate"] = {
258377,
},
["Rakera repérée"] = {
258380,
},
["Conversation : Rakera repérée"] = {
258382,
},
["_JKL - Live Update Test 01"] = {
258385,
},
["Défenses résistantes"] = {
258387,
},
["Etat du photographe"] = {
258389,
258395,
258396,
},
["Contremaître de la scierie"] = {
258391,
},
["Morceaux d’armures"] = {
258393,
258397,
261713,
},
["Kill Credit - Armor Scraps - Normal"] = {
258394,
},
["Voyage en barge, Invocation d’un tyrannosaure"] = {
258400,
},
["Barrage de sang"] = {
258401,
258405,
323064,
323067,
323068,
323108,
323111,
323118,
323156,
323485,
},
["Aura du maccarbre"] = {
258402,
},
["_JKL - SQL - Difficulty"] = {
258407,
},
["General Trigger 4"] = {
258414,
321878,
},
["Clé en primordium"] = {
258417,
},
["Invocation d’une chauve-souris trolle de sang"] = {
258426,
},
["Lien de l’arc-en-ciel"] = {
258428,
},
["Trigger Talanji Take a Breather (DNT)"] = {
258438,
},
["Voyage en barge, Invocation de la sorcière de sang Cazex"] = {
258439,
},
["Invocation de tyrannosaure finale"] = {
258440,
258460,
},
["Trigger Talanji Trigger Finale (DNT)"] = {
258443,
},
["Plan de secours de quête"] = {
258444,
258445,
399651,
},
["Kill Credit - Armor Scraps - Knights"] = {
258446,
},
["Kill Credit - Armor Scraps - Riflemen"] = {
258447,
},
["Kill Credit - Armor Scraps - Harthan Lightblade"] = {
258448,
},
["Kill Credit - Armor Scraps - Delen Brightwood"] = {
258449,
},
["Annulation d’aura d’exclusion de phase d’escorte"] = {
258450,
},
["Dire à Joan de lancer l’escorte"] = {
258451,
},
["Récemment pétrifié"] = {
258453,
},
["Formation de troupes"] = {
258456,
},
["Despawn Blood Troll Ambusher Summons"] = {
258457,
},
["Despawn All Riverboat Summons"] = {
258458,
},
["Mettre à jour le changement de phase - délai de 25s"] = {
258459,
},
["Quest Credit - The Storm Shrine - Investigate"] = {
258461,
},
["Akunda libéré"] = {
258462,
281152,
},
["File d’attente pour les Marcheurs du temps : Ulduar"] = {
258464,
},
["Membre désincarné"] = {
258465,
258466,
},
["Île"] = {
258467,
},
["Se souvenir"] = {
258470,
258471,
},
["Conversation : souvenirs de Rakera"] = {
258476,
},
["Tarides du Nord"] = {
258477,
},
["Orneval"] = {
258479,
258553,
},
["Soumission des éléments"] = {
258480,
},
["Les Serres-Rocheuses"] = {
258481,
258555,
},
["Tarides du Sud"] = {
258482,
258557,
},
["Désolace"] = {
258483,
258558,
},
["Mille pointes"] = {
258484,
258559,
},
["Féralas"] = {
258485,
258560,
},
["Marécage d’Âprefange"] = {
258486,
},
["Tanaris"] = {
258487,
258562,
},
["Gangrebois"] = {
258488,
258563,
1288386,
},
["Berceau-de-l’Hiver"] = {
258489,
258564,
},
["Cratère d’Un’Goro"] = {
258490,
258565,
},
["Silithus"] = {
258491,
258566,
},
["Forêt des Pins-Argentés"] = {
258492,
},
["Les terres Fantômes"] = {
258493,
},
["Contreforts de Hautebrande"] = {
258495,
},
["Hautes-terres Arathies"] = {
258497,
258567,
},
["Strangleronce septentrionale"] = {
258498,
258568,
},
["Hinterlands"] = {
258499,
258569,
},
["Cap Strangleronce"] = {
258500,
258570,
},
["Maleterres de l’Ouest"] = {
258501,
258571,
},
["Marais des Chagrins"] = {
258502,
258572,
},
["Terres Ingrates"] = {
258503,
258573,
},
["Gorge des Vents brûlants"] = {
258504,
258574,
},
["Terres Foudroyées"] = {
258505,
258575,
},
["Steppes Ardentes"] = {
258508,
258576,
},
["Maleterres de l’Est"] = {
258509,
258577,
},
["Péninsule des Flammes infernales"] = {
258510,
258578,
},
["Marécage de Zangar"] = {
258511,
258579,
},
["Forêt de Terokkar"] = {
258512,
258580,
},
["Nagrand"] = {
258513,
258541,
258581,
258608,
455237,
},
["Les Tranchantes"] = {
258514,
258582,
},
["Vallée d’Ombrelune"] = {
258516,
258584,
258604,
455234,
},
["Désolation des dragons"] = {
258519,
258587,
},
["Les Grisonnes"] = {
258520,
258588,
},
["Zul’Drak"] = {
258521,
258589,
},
["Les pics Foudroyés"] = {
258523,
258591,
},
["La Couronne de glace"] = {
258524,
258592,
},
["Mont Hyjal"] = {
258526,
258593,
455229,
},
["Vashj’ir"] = {
258527,
258594,
},
["Le Tréfonds"] = {
258528,
258595,
},
["Uldum"] = {
258529,
258596,
455232,
},
["Hautes-terres du Crépuscule"] = {
258530,
258597,
300078,
300079,
455233,
1219112,
},
["La forêt de Jade"] = {
258531,
258598,
},
["Vallée des Quatre vents"] = {
258532,
258599,
455553,
},
["Étendues sauvages de Krasarang"] = {
258533,
},
["Sommet de Kun-Lai"] = {
258534,
258601,
451776,
},
["Steppes de Tanglong"] = {
258535,
258602,
},
["Terres de l’Angoisse"] = {
258536,
258603,
},
["Crête de Givrefeu"] = {
258537,
},
["Gorgrond"] = {
258538,
258605,
455236,
},
["Talador"] = {
258539,
258606,
},
["Flèches d’Arak"] = {
258540,
258607,
},
["Exit Barge Phase (DNT)"] = {
258545,
258547,
},
["Conversation : plan de Jakra’zet"] = {
258546,
},
["Sombrivage"] = {
258548,
285803,
285804,
285805,
288172,
288174,
290266,
290268,
},
["Marche de l’Ouest"] = {
258549,
},
["Loch Modan"] = {
258550,
},
["Ile de Brume-Sang"] = {
258551,
},
["Les Carmines"] = {
258552,
},
["Bois de la Pénombre"] = {
258554,
1263003,
},
["Les Paluns"] = {
258556,
},
["Marécage d’Aprefange"] = {
258561,
},
["Etendues sauvages de Krasarang"] = {
258600,
},
["Cloche des conscrits"] = {
258609,
},
["Crédit de mort placé"] = {
258613,
},
["Quest Credit - Shrine of the Sands - Investigate"] = {
258619,
},
["Quest Credit - The Shrine of Nature - Investigate"] = {
258620,
},
["Quest Credit - The Crimson Shrine - Investigate"] = {
258621,
},
["Secousse résonante"] = {
258622,
258628,
471894,
1213143,
},
["Prisonnier - Conversation d’intro"] = {
258623,
},
["Prisonnier - Conversation de fin"] = {
258624,
},
["Réplique résonante"] = {
258627,
},
["Danse glaciaire"] = {
258636,
258637,
},
["Eau de mer revigorante"] = {
258638,
},
["Piège des égouts"] = {
258639,
},
["Quest Credit - Not All That Glitters - First Objective"] = {
258641,
},
["Surcharge réactive"] = {
258643,
},
["Soins incomparables"] = {
258644,
},
["Rubellite - Swim Speed Bonus +5% (DNT)"] = {
258645,
},
["Libérer le saurolisque"] = {
258655,
},
["Sarah's Second Spell Test"] = {
258658,
},
["Fire Channel Test"] = {
258659,
},
["Ecuyer d’Argent"] = {
258663,
},
["Anneau d’escalade"] = {
258668,
258669,
259768,
},
["Cosmetic Red Gem - Aura"] = {
258671,
},
["Cosmetic Green Gem - Aura"] = {
258679,
},
["REUSEME"] = {
258680,
259249,
259534,
372720,
372752,
372867,
372889,
},
["Cosmetic Blue Gem - Aura"] = {
258682,
},
["Gruntinet d’Argent"] = {
258683,
258685,
},
["Tranchant d’oblitération"] = {
258687,
342066,
342067,
342068,
342585,
342586,
342587,
342658,
343027,
},
["Jeremy's Test Spell"] = {
258688,
258813,
},
["Distorsion de l’esprit"] = {
258689,
259075,
259228,
1233857,
1233862,
},
["Hachage de viande"] = {
258691,
},
["Backup Credit - Find Edwin"] = {
258692,
},
["Backup Credit - Save  Edwin"] = {
258693,
},
["Glace revigorante"] = {
258697,
},
["Area Death (Non-Players)"] = {
258702,
},
["Or corrompu"] = {
258703,
258709,
277072,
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
["Backup Credit - Save  Edwin, Again"] = {
258710,
},
["Flux d’esprit"] = {
258712,
},
["Trait aquatique"] = {
258713,
},
["Cleanup"] = {
258715,
279923,
280638,
},
["Sauvetage de Gratouille"] = {
258717,
},
["Griffé !"] = {
258718,
},
["Gigantesque joyau - cosmétique"] = {
258720,
},
["Fétiche de cochon suspendu"] = {
258721,
},
["Bassin grotesque"] = {
258723,
},
["Production de véhicules"] = {
258728,
},
["Filtre d’arrière-plan"] = {
258730,
},
["Puissance de Sargeras"] = {
258731,
},
["Sifflet militaire"] = {
258737,
261734,
},
["Pansement appliqué"] = {
258742,
},
["Énergisé"] = {
258745,
263260,
300944,
360054,
362326,
363278,
363279,
370573,
371058,
407213,
441182,
},
["Effet de lumière"] = {
258746,
},
["Filtre terres de Feu"] = {
258749,
258820,
},
["Filtre Deuillegivre"] = {
258750,
258818,
},
["Filtre sha"] = {
258751,
258819,
},
["Filtre Crépuscule"] = {
258752,
258815,
},
["Prêt, à mains nues"] = {
258753,
331507,
331508,
1224866,
1231907,
},
["Trombe de grésil"] = {
258754,
258755,
},
["Coup de coude"] = {
258756,
},
["Lancer la rame"] = {
258757,
},
["Green Jewel - Bunny - Cosmetic"] = {
258759,
},
["Blue Jewel - Bunny - Cosmetic"] = {
258760,
},
["Cosmetic - Ground Smoke Blue (50% scale)"] = {
258761,
},
["Red Jewel - Bunny - Cosmetic"] = {
258762,
},
["Invocation de Baine"] = {
258763,
258764,
285361,
},
["Gemme du coffre - Rayon bleu"] = {
258765,
},
["Gemme du coffre - Rayon vert"] = {
258766,
},
["Gemme du coffre - Rayon rouge"] = {
258767,
},
["Entaille fragmentaire"] = {
258768,
},
["Émeraude brisée"] = {
258774,
},
["Saphir brisé"] = {
258775,
},
["Jet d’eau de mer"] = {
258777,
258778,
258779,
},
["3 premiers sanctuaires terminés - JdR Samuel"] = {
258784,
},
["Impact de popcorn"] = {
258786,
},
["Tenue de bûcheron"] = {
258788,
259335,
259337,
259338,
},
["Invocation de Taelia"] = {
258789,
268414,
268418,
269760,
271253,
272200,
363882,
363883,
363889,
363892,
},
["Invocation de Pike"] = {
258790,
264664,
264784,
283298,
},
["Legion Launch Patch Quest Launch"] = {
258792,
265316,
},
["Cosmetic - Reading Book, Standing"] = {
258793,
273259,
389531,
393603,
397765,
},
["Bloc de glace régénératrice"] = {
258794,
},
["Luiciole"] = {
258796,
258797,
},
["Dessin : Focalisateur du Martel-Gemme"] = {
258800,
},
["Ecto-explosion"] = {
258802,
},
["Filtre Argus"] = {
258803,
258811,
258817,
},
["Brouillard vaudou"] = {
258806,
},
["Chaudron bouillonnant"] = {
258807,
304474,
1282916,
1282918,
1282935,
1285454,
1285455,
1288464,
1288466,
1291787,
1291788,
1291790,
1291814,
},
["Clé en main !"] = {
258812,
},
["Da'jul's Fire Stance (DNT)"] = {
258816,
},
["Testing Testing 123"] = {
258821,
},
["Obliger l’invocateur à utiliser le véhicule"] = {
258827,
302158,
},
["Quitter le bateau"] = {
258828,
259019,
},
["Tranchant d’annihilation"] = {
258832,
258833,
258834,
258835,
328878,
328880,
328899,
328971,
329613,
},
["Âme tranchée"] = {
258836,
258837,
258839,
258939,
260899,
},
["Faux trancheuse d’âme"] = {
258838,
},
["Cosmetic Dead Drowned (DNT)"] = {
258840,
434531,
},
["Cosmetic Blood Melt Away (DNT)"] = {
258842,
},
["GENERIC - Transform Invisible, Uninteractable on Periodic Trigger (DNT)"] = {
258843,
290609,
397462,
409843,
411364,
430251,
430944,
452761,
453579,
454480,
1236771,
1238692,
1245559,
1245893,
1261541,
1269821,
1288320,
1288340,
1291833,
1317512,
},
["Chaudron ruiné"] = {
258844,
},
["Sabre-de-mana sacrenuit"] = {
258845,
},
["Set Threat -1 [DNT]"] = {
258847,
263146,
},
["Vieux casque de plongée"] = {
258852,
},
["Disparition des fantômes"] = {
258853,
},
["Quest Credit - The Missing Chapter - Search for Clues"] = {
258856,
},
["Dégradation d’essence"] = {
258860,
320338,
1245759,
},
["Traduire"] = {
258861,
},
["Fouiller l’assemblage brisé"] = {
258862,
},
["Intervention du prophète"] = {
258870,
},
["S’asseoir et parler"] = {
258872,
},
["Massacreur du chef"] = {
258880,
258884,
},
["Sillage de ruines"] = {
258881,
258883,
},
["Faire son deuil"] = {
258882,
},
["Croc de Gahz’rilla"] = {
258885,
},
["Cycle de Haine"] = {
258887,
1214887,
1214890,
},
["Écrabouiller"] = {
258890,
258891,
258892,
258893,
259242,
259243,
289132,
295063,
296613,
296614,
299041,
299308,
313033,
1239360,
},
["Morsure de Serra’kis"] = {
258896,
},
["Balle perforante"] = {
258901,
},
["Plate-forme PUI-100-T"] = {
258902,
258910,
},
["Ponte"] = {
258904,
},
["Jang’thraze"] = {
258907,
258911,
},
["Oups"] = {
258909,
},
["Sul’thraze"] = {
258933,
258936,
472301,
472302,
},
["Flammes intérieures"] = {
258935,
258938,
329422,
329423,
},
["Invocation d’Aubeclaire"] = {
258940,
263740,
},
["Maintien d’invocations"] = {
258941,
263741,
263759,
263768,
274729,
275696,
283608,
298086,
305503,
305958,
325456,
343589,
1286170,
1286185,
1286422,
1286424,
1287926,
1287939,
},
["La main d’Antu’sul"] = {
258942,
258943,
},
["Kill Credit: Entranced Soldiers rescued"] = {
258944,
},
["Fendrescie"] = {
258946,
},
["First 3 Shrines Complete - Seshuli RP (DNT)"] = {
258947,
},
["En transe"] = {
258951,
267825,
471086,
1214598,
1253318,
},
["Interaction avec le masque 1"] = {
258952,
258961,
},
["Interaction avec le masque 2"] = {
258953,
258962,
},
["Tulwar des eaux sombres"] = {
258954,
},
["Interaction avec le masque 3"] = {
258955,
258963,
},
["Invocation de frère Pike"] = {
258958,
269633,
272446,
},
["Ping d’abandon"] = {
258959,
},
["Cosmetic State Effects"] = {
258964,
},
["(TEST) Legion Blacksmithing"] = {
258965,
},
["(TEST) Legion Blacksmith"] = {
258966,
},
["Fendoir de Glouton"] = {
258969,
},
["Catalyseur d’azérite"] = {
258971,
258973,
258983,
259022,
259023,
259327,
259533,
259787,
270028,
270037,
270042,
270065,
270067,
},
["Vipère cinglante"] = {
258972,
},
["JKL - Missile Test"] = {
258975,
},
["Grand coustil diabolique"] = {
258976,
},
["Lame cruelle"] = {
258978,
},
["Gangrelame du sang maudit"] = {
258981,
},
["Mission spéciale"] = {
258982,
258997,
259025,
259058,
259067,
259077,
259078,
259079,
259080,
259081,
},
["Gantelets-rasoirs"] = {
258984,
},
["Hache du saurien"] = {
258989,
},
["Griffe de Celebras"] = {
259003,
},
["Sceptre de la princesse Theradras"] = {
259004,
},
["Lame des ténèbres éternelles"] = {
259005,
},
["Frappe-venin"] = {
259006,
},
["Dague de Froiderage"] = {
259007,
},
["Fouet de Satyre"] = {
259008,
},
["Frappe de l’hydre"] = {
259009,
1298675,
1298677,
1298683,
},
["Murmure de boss à l’approche de la porte détruite"] = {
259021,
},
["Ping Pike"] = {
259024,
},
["Cancel Avatar of Aggramar"] = {
259033,
},
["Cosmetic - Osprey in Mouth"] = {
259034,
},
["Passer le seau d’eau"] = {
259036,
},
["S’agripper"] = {
259037,
},
["Visuel : S’agripper"] = {
259039,
},
["Invocation de cadavre"] = {
259040,
347053,
356282,
},
["Placer le totem vaudou de Jangalar"] = {
259041,
},
["Apprendre escale : K3, pics Foudroyés"] = {
259042,
},
["Salve de braises"] = {
259043,
},
["Glas lugubre"] = {
259044,
259575,
270149,
270297,
270298,
270299,
277747,
278062,
279222,
279223,
},
["Portes atteintes"] = {
259045,
},
["Porter une caisse (troll mâle)"] = {
259046,
259050,
},
["A une âme"] = {
259048,
277758,
277762,
284212,
325662,
340489,
},
["Jeter la caisse"] = {
259049,
},
["Aiguiser l’arme (troll mâle)"] = {
259051,
},
["Dissipation d’eau"] = {
259053,
1253646,
1291651,
},
["Impact d’eau"] = {
259054,
278761,
451052,
},
["Forward Thrust"] = {
259065,
},
["Bonus Roll 3.0"] = {
259072,
},
["Invocation de travailleur du bataillon"] = {
259073,
},
["Récupération de canon"] = {
259076,
},
["Allumage…"] = {
259082,
275677,
},
["Bûcheron"] = {
259083,
259340,
},
["Reap Soul"] = {
259088,
},
["PNJ de front de guerre"] = {
259089,
277207,
277209,
277210,
277211,
277214,
},
["Zuldazar - Phase finale"] = {
259090,
},
["Zuldazar Finale - Final Stage"] = {
259091,
},
["Kill Credit: Evidence collected"] = {
259093,
},
["Téléportation vers Lordaeron"] = {
259094,
},
["Paramètre des points de vie aléatoires, 30-50%"] = {
259095,
},
["COSMETIC - Bonfire (DNT)"] = {
259096,
280981,
},
["Esquive sournoise"] = {
259099,
259102,
},
["Mal et Fils"] = {
259103,
259107,
259108,
259109,
},
["Éjection du passager 1"] = {
259104,
452050,
1218980,
},
["Bringing Hexy Back"] = {
259112,
259113,
259114,
259115,
},
["Mort du masque tiki"] = {
259116,
},
["Conversation : réaction de Rikal"] = {
259117,
},
["Portail vers Totem-du-Tonnerre"] = {
259122,
},
["Mortellement corrompu"] = {
259123,
},
["Harcèlement"] = {
259126,
274514,
274515,
},
["Flamme tiki"] = {
259127,
259130,
},
["Heavyweight [DNT]"] = {
259134,
},
["Placer le canon"] = {
259137,
},
["DEBUG - Get Cursor Loc"] = {
259142,
},
["Inversion de croissance"] = {
259143,
},
["Rapetissement…"] = {
259144,
},
["Appel des abysses"] = {
259148,
264595,
264940,
446079,
446080,
446081,
464931,
},
["Chope en main"] = {
259149,
},
["Déverrouillage…"] = {
259152,
370789,
370881,
},
["Bonus 2.0 [Chasseur de démons|Dévastation] - Paramétrer CD pour Rayon accablant (entraînement)"] = {
259153,
},
["Enragement…"] = {
259154,
},
["Invocation du lieutenant Bauer"] = {
259155,
},
["Invocation du spécialiste Wembley"] = {
259156,
},
["Bauer est proche"] = {
259157,
},
["Wembley est proche"] = {
259158,
},
["Invocation d’alliés"] = {
259159,
},
["Ruée empalante"] = {
259160,
},
["Vitesse de Gonk"] = {
259161,
},
["Balle tueuse"] = {
259162,
},
["Atterrissage explosif"] = {
259163,
},
["Prêt à ramer"] = {
259164,
},
["Mystérifié"] = {
259167,
259229,
281670,
},
["Credit - Witch Stuff  Destroyed"] = {
259169,
},
["Credit - Carved Stone Clue One"] = {
259170,
},
["Credit - Carved Stone Clue Two"] = {
259171,
},
["Credit - Carved Stone Clue Three"] = {
259172,
},
["Harpon zeth’jir"] = {
259173,
259276,
259305,
259312,
259314,
259316,
},
["Table d’architecte"] = {
259175,
},
["Maître de guerre Zul-ka vaincu"] = {
259177,
},
["Atal’Dazar"] = {
259178,
},
["Bonus 2.0 [Chasseur de démons|Dévastation] - Combat avancé B - Guetteur"] = {
259181,
},
["Kill Credit: Urn"] = {
259183,
259211,
},
["Kill Credit: Potion"] = {
259184,
},
["Kill Credit: Gong"] = {
259185,
},
["Kill Credit: Urn 2"] = {
259192,
},
["Kriss des marées obtenu"] = {
259193,
},
["Absorption de mojo de feu"] = {
259194,
},
["Fanal abyssal obtenu"] = {
259196,
},
["Mantelet d’ondomancien obtenu"] = {
259197,
},
["Kill Credit: Kraken slain"] = {
259198,
},
["Toutes les âmes récupérées"] = {
259199,
},
["Credit - Carved Stone Clue Four"] = {
259200,
},
["Trotteur du Vide astral"] = {
259202,
1272855,
},
["Mantelet d’ondomancien"] = {
259203,
259475,
},
["Toutes les amarres détruites"] = {
259204,
},
["Esprit d’or"] = {
259205,
},
["Dame Chantorage tuée"] = {
259206,
},
["Âme récupérée"] = {
259207,
285222,
331146,
346507,
},
["Amarre détruite"] = {
259208,
},
["Invocation de l’esprit d’or"] = {
259209,
},
["Constellar Combat Checker"] = {
259210,
},
["Étalon de l’amirauté"] = {
259213,
},
["Despawn Summons and Update Phase"] = {
259215,
},
["Vol'Jamba Phasing"] = {
259221,
},
["Chevaucher Har’leena"] = {
259223,
},
["Set Health 10% (DNT)"] = {
259227,
1261556,
},
["Brise-vague"] = {
259232,
277216,
426762,
},
["Barrière vaudou"] = {
259233,
},
["Fétiche de Jin’Tiki"] = {
259234,
},
["Prison de pierres runiques"] = {
259236,
},
["Titan Keeper Malfunction (DNT)"] = {
259237,
},
["Dummy Poof"] = {
259240,
},
["8.0 Carry Barrel New Anim (Upper Body Anim Kit)"] = {
259244,
},
["_JKL - WoS Visual Test"] = {
259245,
},
["Visuel d’approche de faille du Vide"] = {
259248,
},
["Credit - Recruit Inducted"] = {
259251,
},
["Ding !"] = {
259253,
},
["Credit - Captain Cleardawn"] = {
259256,
},
["Credit - Ensign Mace"] = {
259257,
},
["Credit - Ensign Sterntide"] = {
259258,
},
["Credit - Lieutenant Yorrick"] = {
259259,
},
["Credit - Falconter Notley"] = {
259260,
},
["Balayage givré"] = {
259264,
},
["Blood Absorb (DNT)"] = {
259265,
},
["Blood Infuse (DNT)"] = {
259266,
},
["En pleine lumière !"] = {
259267,
259287,
259289,
},
["Invocation de pterreurdactyle"] = {
259268,
},
["Annuler l’aura de taxi"] = {
259269,
},
["Frappe latérale"] = {
259272,
259278,
259516,
269751,
269752,
269754,
462037,
462038,
462039,
462041,
1249903,
},
["Quitter zone RP"] = {
259274,
},
["PRINT ALL INCOMING SPELL DAMAGE"] = {
259280,
},
["Player Objective Advert"] = {
259286,
},
["General Trigger 7"] = {
259288,
270111,
270112,
},
["Éjection retardée"] = {
259292,
},
["Morsure répugnante"] = {
259296,
1282892,
1300263,
},
["Credit - Notes Taken"] = {
259297,
},
["Broyage de tête"] = {
259298,
},
["Poignée de piquants"] = {
259300,
},
["Large frappe"] = {
259302,
295492,
295493,
316855,
344935,
},
["Rayon de faille d’Alleria"] = {
259307,
},
["Rayon de faille arcanique"] = {
259308,
},
["Annuler l’incantation de Chevaucher le canon de la colline de la Vigie"] = {
259310,
},
["Chevaucher le canon de la colline de la Vigie"] = {
259311,
},
["Rage gloutonne"] = {
259313,
},
["Rayon de faille de feu"] = {
259317,
},
["Puissance abyssale"] = {
259318,
},
["Attaques au harpon"] = {
259319,
},
["Mise à jour des auras de zone"] = {
259321,
305124,
306576,
344330,
407339,
},
["Poing glacial"] = {
259323,
},
["Amas d’azérite"] = {
259326,
},
["Tourbillonnement sanguinolent"] = {
259328,
},
["Torrent glacial"] = {
259329,
259352,
},
["Zone de sable"] = {
259330,
413329,
413332,
},
["Dessin : Penne sanguine de Lana’thel"] = {
259346,
},
["Samuel repéré"] = {
259347,
},
["Ordres à Samuel"] = {
259348,
},
["Envoyer Pike chez lui"] = {
259351,
},
["Annulation de frère Pike"] = {
259354,
},
["Credit - Ritual Circle"] = {
259356,
},
["Étendard de bataille des Portvaillant"] = {
259357,
259360,
},
["Penne sanguine de Lana’thel - amélioration d’inventaire"] = {
259358,
},
["Éveil des pierres"] = {
259359,
},
["Ping Raptor Baby - Discover Chief’s Corpse"] = {
259371,
},
["Kill Credit - Rescue Tika"] = {
259372,
},
["Téléportation : faille de Telogrus"] = {
259377,
},
["Lancer une tête de poisson"] = {
259378,
},
["Frappe du commandant"] = {
259380,
},
["Check if part 2 quests have been accepted (DNT)"] = {
259381,
},
["Coquillage lacérant"] = {
259382,
303215,
},
["Étreintes de Yogg-Saron vaincu"] = {
259384,
282121,
},
["Éveil des marées"] = {
259386,
259576,
},
["Fureur de la mangouste"] = {
259388,
282223,
1252708,
},
["Chakrams"] = {
259391,
259396,
259398,
260420,
267605,
267617,
267666,
},
["Don't See Second Titan Keeper (DNT)"] = {
259392,
},
["Cancel Don't See Second Titan Keeper (DNT)"] = {
259393,
},
["Check if part 2 quests have been completed (DNT)"] = {
259394,
},
["Shu Zen, la sentinelle divine"] = {
259395,
},
["Credit - Cellar Explored"] = {
259401,
},
["Faille spatiale - DISSIMULEUR"] = {
259407,
},
["Banquet de coquerie"] = {
259409,
259418,
259419,
259420,
},
["Festin abondant du capitaine"] = {
259410,
259421,
259422,
259423,
},
["Kultiramisu"] = {
259411,
259412,
259413,
},
["Cuissots laqués au miel"] = {
259414,
259415,
259416,
},
["Tartes aux busseroles"] = {
259424,
259425,
259426,
},
["Poisson-frites du marais"] = {
259427,
259428,
259429,
},
["Poisson-chat grillé"] = {
259430,
259431,
259432,
},
["Filets assaisonnés"] = {
259433,
259434,
259435,
},
["Pain des Loas"] = {
259436,
259437,
259438,
},
["Tourte du marin"] = {
259439,
259440,
259441,
},
["Mon’Dazi"] = {
259442,
259443,
259444,
},
["Vivaneau épicé"] = {
259445,
259446,
259447,
},
["Pétoire des Titans"] = {
259461,
259677,
},
["Explosion de tyrannosaure"] = {
259463,
},
["T-Rex Explode - BONE MISSILE (DNT)"] = {
259464,
},
["T-Rex Explode - Spawn Bones (DNT)"] = {
259466,
},
["Don de Gonk"] = {
259473,
},
["Composant incendiaire"] = {
259474,
280497,
},
["Kriss des marées"] = {
259476,
265333,
265336,
265749,
},
["Fanal abyssal"] = {
259477,
264859,
264864,
264868,
265601,
},
["Don de Pa’ku"] = {
259480,
},
["Capitaine allié"] = {
259481,
},
["Âme vagabonde"] = {
259485,
259616,
269834,
269840,
273825,
280204,
326404,
340516,
},
["Essence déguisée"] = {
259488,
},
["Côtelettes graisseuses"] = {
259494,
259498,
},
["Bombe de feu de brousse"] = {
259495,
259496,
263182,
265157,
265163,
269747,
282214,
282216,
282217,
282218,
390382,
1253171,
},
["Libération d’essence"] = {
259497,
},
["Remise des tenues de parade"] = {
259502,
259515,
274958,
278549,
},
["INSPECTION DE SÉCURITÉ"] = {
259506,
},
["Titan Conversation (DNT)"] = {
259508,
},
["Préparer un appât"] = {
259509,
},
["Gardien de la source"] = {
259510,
275263,
},
["Pierre chantante"] = {
259513,
260814,
},
["Montrer la pierre chantante"] = {
259514,
259518,
},
["Renforcer le portail"] = {
259517,
},
["Griffes infâmes"] = {
259519,
472327,
},
["La meute guerrière"] = {
259522,
259567,
259755,
263514,
263518,
},
["Event - Cleardawn Leaves"] = {
259530,
},
["Esprit des Loas"] = {
259535,
},
["Arrivée par téléportation"] = {
259544,
},
["Offrande…"] = {
259546,
},
["Invocation de Gral"] = {
259548,
},
["Siège de pêche de Harold"] = {
259549,
259566,
},
["Signature"] = {
259550,
259695,
259931,
292324,
},
["Coup de poing puissant"] = {
259551,
},
["Téléportation : les terres Fantômes"] = {
259553,
},
["Bloodbound Ledger - Kill Credit"] = {
259555,
},
["Fouillelombre"] = {
259562,
266115,
283105,
301168,
},
["Teleport to outside of Temple (DNT)"] = {
259563,
},
["Client Scene Start (DNT)"] = {
259564,
262199,
262205,
281409,
335769,
},
["Émerger"] = {
259565,
259812,
276688,
316310,
317529,
337265,
337580,
400141,
412219,
414870,
426967,
427765,
432920,
442532,
445720,
448025,
454219,
454897,
457690,
457692,
457694,
463895,
463904,
463918,
466859,
1216960,
1219377,
1219378,
1232783,
1242600,
1290810,
1299756,
1300646,
1306084,
},
["Bouclier du gardien des Titans"] = {
259570,
},
["Blood Troll Army Scene (DNT)"] = {
259571,
},
["Titan Hezrel Ride (STM)"] = {
259577,
},
["Argus Mythic Heal"] = {
259581,
},
["Excrément parabolique"] = {
259582,
},
["Préparatifs de siège"] = {
259585,
},
["Feu de brousse brûlant"] = {
259587,
},
["Bloodbound Ledger - Missile - Left Hand - SCS"] = {
259588,
},
["Accepté"] = {
259589,
282727,
},
["Courroux d’Azshara"] = {
259590,
1234392,
1234393,
1234394,
1234395,
1234396,
},
["Bloodbound Ledger - Missile - Right Hand - SCS"] = {
259591,
},
["Chope-les !"] = {
259593,
},
["Réveillé !"] = {
259594,
},
["Déclenchement sur soi et invocation"] = {
259596,
},
["Tous aux canons !"] = {
259605,
259607,
},
["Apocalypse sanglante"] = {
259610,
},
["Protection d’Hezrel"] = {
259611,
},
["Écrit de sacrifice"] = {
259612,
259624,
259628,
},
["Dilemme du prisonnier"] = {
259614,
260263,
266463,
266465,
266472,
267601,
},
["Attaque de siège"] = {
259615,
259619,
264290,
264301,
270875,
270876,
274125,
},
["Warn about Bloody Apocalypse (DNT)"] = {
259617,
},
["Déchirure atroce"] = {
259618,
},
["Pourriture infinie"] = {
259621,
259727,
259830,
259845,
273055,
273056,
277732,
280567,
},
["Pingoluge"] = {
259622,
281133,
},
["Ateena Kill Credit (DNT)"] = {
259629,
},
["Coup de bol"] = {
259630,
},
["Annulation de glissade de pingouin"] = {
259631,
},
["Faveur de Rastakhan"] = {
259654,
},
["Falloff (Dest)"] = {
259655,
259656,
},
["Chute en douceur de Pied-Plume"] = {
259658,
},
["Falloff (Target)"] = {
259659,
},
["Falloff (Target) Effect"] = {
259660,
},
["Meteor (Aura)"] = {
259661,
259662,
},
["Invocation de gardien - Avatar de sacrifice"] = {
259663,
},
["Avatar de sacrifice"] = {
259664,
},
["Contrat sur le sang : sacrifice"] = {
259665,
259666,
},
["Summon Talanji to ride Hezrel (DNT)"] = {
259667,
},
["Explosion de bogues de spores"] = {
259668,
},
["Ralenti par la neige"] = {
259669,
},
["Soak (Dest)"] = {
259670,
259671,
259672,
259673,
},
["Soak (Dest) Fail"] = {
259674,
},
["Soak (Dest) Effect"] = {
259675,
},
["Soak (Dest) Missile"] = {
259676,
},
["Kite Beam (Highmountain, Triangle)"] = {
259680,
},
["Kite Beam (Highmountain, Eagle)"] = {
259681,
},
["Renforcement…"] = {
259684,
},
["Start Personal Phase (DNT)"] = {
259685,
},
["Carry Crate (Horde) With Kneeling"] = {
259686,
},
["Traque de yéti"] = {
259687,
},
["Ivre de miel"] = {
259688,
},
["Annuler la poursuite du yéti"] = {
259689,
},
["Bénédiction de Gral"] = {
259690,
262556,
299760,
299761,
299763,
299765,
299775,
299782,
},
["Lancer de fruits"] = {
259698,
305991,
367111,
367175,
},
["Téléportation vers le départ de la course de pingoluge"] = {
259699,
},
["Condamnation de zone"] = {
259700,
259701,
259702,
259704,
418218,
},
["Brutosaure de la caravane"] = {
259705,
},
["Ping chien"] = {
259713,
},
["Spores pourrissantes"] = {
259714,
273226,
324883,
},
["Descendre"] = {
259715,
303871,
312655,
364612,
371419,
377042,
442986,
443007,
443012,
473551,
1246642,
1258776,
1289889,
1289891,
1289937,
1289938,
1289945,
1289946,
1294988,
},
["Secousse de la terre"] = {
259721,
304196,
304199,
304201,
},
["Tremblement de Gral"] = {
259722,
},
["Destruction du cercle de lien"] = {
259726,
263864,
},
["Récolte purulente"] = {
259732,
259888,
},
["Réanimation de berserker"] = {
259733,
},
["Bond convulsif"] = {
259734,
259736,
},
["Oreilles bouchées"] = {
259737,
},
["Zone Aura - Screen Effect - Pen and Ink"] = {
259738,
},
["Griffes de pierre"] = {
259739,
343159,
},
["Bondisseuse des marais verte"] = {
259740,
},
["Butineuse dos-de-miel"] = {
259741,
},
["Parchemin de la main du destin"] = {
259742,
259876,
263714,
},
["Black Slime - Aggro Visual"] = {
259743,
},
["Porte de forteresse"] = {
259745,
},
["Uppercut du destin"] = {
259747,
259770,
},
["Black Ink - Aggro Player"] = {
259748,
},
["Héritage de Lei Shen"] = {
259750,
259753,
},
["Invocation de Huran paniqué"] = {
259757,
},
["Fonceur"] = {
259758,
},
["Ciseaux du destin"] = {
259759,
},
["Pierre à aiguiser"] = {
259761,
448794,
},
["Client Scene - Intro - Setup"] = {
259762,
},
["Feuille du destin"] = {
259764,
259818,
},
["Appel de la main du destin"] = {
259769,
},
["Charge sacrée"] = {
259772,
259773,
361395,
361398,
361402,
361407,
361413,
1229246,
1229247,
},
["Trait crépitant"] = {
259774,
},
["Détonation instable"] = {
259776,
259780,
351694,
367903,
389627,
1225306,
},
["Frappe divine"] = {
259777,
259778,
259782,
},
["Fortune du destin"] = {
259779,
259781,
},
["Trait de l’âme"] = {
259786,
},
["Rune 01 - Cosmetic"] = {
259790,
},
["[DNT] Data Analysis"] = {
259791,
259813,
260112,
267615,
},
["Rafraîchissement du destin"] = {
259794,
},
["Brosse à récurer"] = {
259795,
},
["Chanceux (suppression de l’aura)"] = {
259796,
},
["Condamné (suppression de l’aura)"] = {
259797,
},
["[DNT] Entered Central Platform"] = {
259799,
},
["Rune 02 - Cosmetic"] = {
259803,
},
["Rune 03 - Cosmetic"] = {
259804,
},
["Rune 04 - Cosmetic"] = {
259805,
},
["Flacon de feu vulpérin"] = {
259806,
259807,
259814,
259949,
259950,
},
["Trigger Hand of Fate to Stop (DNT)"] = {
259808,
},
["Hand of Fate Appear (DNT)"] = {
259809,
},
["Maintien de l’invocation : Humphrey"] = {
259810,
},
["Hand of Fate Vanish (DNT)"] = {
259811,
},
["Conjured Ancient Trample (DNT)"] = {
259815,
},
["Transporter un pichet"] = {
259816,
},
["Baliste assaciel"] = {
259819,
286399,
},
["Tamiser doucement"] = {
259820,
260035,
268805,
},
["Porter un pichet"] = {
259822,
},
["Griffe lacérante"] = {
259825,
},
["Kill Credit - Dirt Pile"] = {
259826,
},
["Ritual Complete - Kill Credit"] = {
259828,
},
["Glaive colossal"] = {
259832,
277373,
},
["Annonce de Pa’ku"] = {
259834,
},
["Conversation de Rezan"] = {
259835,
},
["Rune activée"] = {
259838,
},
["Orbe sanglant"] = {
259839,
},
["Préparer du feu alchimique"] = {
259841,
},
["S.E.L.F.I.E Pose (Blood Elf Male)"] = {
259842,
},
["Téléportation de retour à la surface"] = {
259843,
},
["Flex Pose (Blood Elf Female)"] = {
259844,
},
["Dissipate (DNT)"] = {
259847,
337933,
},
["Coup retentissant"] = {
259850,
259858,
265969,
265976,
265978,
265980,
265981,
265982,
265983,
265984,
265985,
317272,
317275,
},
["Brûlure chimique"] = {
259852,
259853,
259856,
},
["Croc"] = {
259855,
389112,
},
["Invocation de Lyco"] = {
259860,
},
["Bogue de spore touchée par une technique de boss"] = {
259862,
},
["Poulet cru"] = {
259863,
259866,
259871,
259881,
259882,
},
["Rongé par le doute"] = {
259868,
},
["Perte de confiance"] = {
259869,
322818,
},
["Déclencheur - Retirer le salpêtre"] = {
259877,
},
["Ajouter le salpêtre"] = {
259878,
},
["Échec de la préparation du feu alchimique"] = {
259879,
},
["Aura de pistage - mini-jeu de l’alchimiste de Butte-du-Faucon"] = {
259884,
},
["Essaim bourdonnant"] = {
259885,
259886,
},
["Aura de pistage - suppression de charge du mini-jeu de l’alchimiste de Butte-du-Faucon"] = {
259887,
},
["Head Cosmetic - Idej"] = {
259889,
},
["Installation du noyau"] = {
259890,
473406,
1216649,
},
["Feu de rôtisserie"] = {
259893,
259894,
259896,
259897,
273270,
},
["Gaz nocif"] = {
259898,
304769,
450128,
450131,
450133,
},
["Tannée"] = {
259899,
},
["Invocation de balayeur"] = {
259901,
263033,
},
["Déclencheur - Retirer l’âtreflore"] = {
259902,
},
["Projection de jus de rôti"] = {
259903,
259912,
},
["Ajouter l’âtreflore"] = {
259905,
},
["Balayage en cours"] = {
259906,
259907,
267220,
273630,
315468,
447506,
455216,
455371,
1248750,
1261981,
},
["Invocation de Penny Hardwick"] = {
259908,
},
["Escorte de Penny Hardwick"] = {
259909,
},
["Déclencheur - Retirer le soufre"] = {
259910,
},
["Ajouter le soufre"] = {
259914,
},
["Ajouter la sève instable"] = {
259915,
},
["Déclencheur - Retirer la sève volatile"] = {
259916,
},
["Annuler l’aura de balayage"] = {
259917,
},
["Porte une assiette de tacos (femme zandalari)"] = {
259920,
},
["Carry Plate (Pepper) With Work - Zandalari Female"] = {
259922,
},
["Recrutement de péons"] = {
259923,
},
["File d’attente pour la bataille de Stromgarde"] = {
259925,
275149,
},
["Annuler l’escorte de Penny"] = {
259926,
},
["Ping de la cible du jus"] = {
259927,
},
["Poulet délicieux"] = {
259932,
},
["Ordres de fauconnerie"] = {
259934,
},
["Annuler les ordres de fauconnerie"] = {
259935,
},
["Invocation d’un poulet délicieux"] = {
259936,
},
["Invocation de Winston"] = {
259937,
},
["Botte d’acier"] = {
259939,
},
["Déflagration de propulseur"] = {
259940,
260103,
260154,
260669,
270075,
270099,
1217672,
1217674,
1233590,
},
["Lancer de flacon de feu"] = {
259941,
},
["Void Summons (DNT)"] = {
259951,
263065,
},
["Projectile en os"] = {
259952,
},
["Complètement rassasié"] = {
259953,
},
["Carry Bottle (Monkey) With Work - Zandalari Female"] = {
259954,
},
["Carry Bottle (Skull) With Work - Zandalari Female"] = {
259955,
},
["ÉNORME explosion de bogues de spores"] = {
259958,
},
["Aggro Winston"] = {
259961,
},
["Déclencheur de zone - épervier maudit"] = {
259962,
},
["Attaquer Winston"] = {
259963,
},
["Éjection de l’épervier"] = {
259967,
},
["Rayon de bogue de spore"] = {
259968,
},
["Validation du jeune crogg"] = {
259969,
},
["Urok Fake Devour (DNT)"] = {
259970,
},
["Drum (Goblin Male)"] = {
259972,
},
["Punition"] = {
259973,
275334,
275335,
277208,
309776,
339447,
340042,
383136,
392263,
403530,
},
["Drum (Zandalari Male)"] = {
259974,
},
["Urok Chewing (DNT)"] = {
259976,
},
["Pas de triche !"] = {
259977,
},
["Torrent enflammé"] = {
259978,
259981,
259985,
},
["Invocations de griffons"] = {
259988,
},
["Dreadtick Burst (DNT)"] = {
259989,
259991,
260003,
267941,
},
["Frappe sagace"] = {
259990,
},
["Éclairs statiques"] = {
259993,
260015,
},
["Ruée de serres"] = {
259994,
},
["Lien du jeune crogg"] = {
259996,
},
["Appel de la Reine des sables"] = {
260001,
},
["Lien de livre"] = {
260002,
260004,
260358,
},
["Tambour (femme orque)"] = {
260005,
},
["Choc de tempête"] = {
260008,
},
["Cosmetic - SitHigh and Drink Breakable (Zandalari Bottle)"] = {
260010,
265886,
},
["Rapport d’espionnage du SI:7"] = {
260012,
},
["Vulnerable to Hungering Souls"] = {
260022,
},
["Déclencheur de visuel - salpêtre"] = {
260027,
},
["Déclencheur de visuel - âtreflore"] = {
260028,
},
["Déclencheur de visuel - soufre"] = {
260029,
},
["Déclencheur de visuel - sève volatile"] = {
260030,
},
["Visuel - Jeter l’âtreflore"] = {
260038,
},
["Don't See New Corpses - (DNT)"] = {
260041,
},
["Cancel Don't See New Corpses - (DNT)"] = {
260042,
},
["Toile brûlante"] = {
260043,
},
["Coup jaillissant"] = {
260046,
},
["Rugissement rebelle"] = {
260047,
},
["Brush With Death - Begin Scene A"] = {
260049,
},
["Tient une feuille de palme"] = {
260050,
263286,
},
["Cascade entropique"] = {
260051,
260056,
},
["Lame corrompue"] = {
260059,
260063,
260092,
},
["Fumigène à tiques de l’effroi"] = {
260060,
},
["Dreadtick Bomb (DNT)"] = {
260061,
},
["Sagesse des cieux"] = {
260070,
},
["Visuel - Jeter le soufre"] = {
260071,
},
["Visuel - Jeter le salpêtre"] = {
260076,
},
["Visuel - Jeter la sève instable"] = {
260077,
},
["Appel du jeune crogg"] = {
260078,
},
["Dreadtick Bomb Pull (DNT)"] = {
260080,
260081,
},
["Trait bouillant"] = {
260089,
304821,
449824,
},
["Carreau d’arbalète"] = {
260094,
260095,
260144,
},
["Déclencheur de zone - arbalétrier serficié"] = {
260097,
},
["Saccage déchirant"] = {
260100,
260101,
},
["Boulets de canon chargés"] = {
260104,
260106,
},
["Déclencher les explosifs proches"] = {
260105,
},
["Sur'jan Not Geared (DNT)"] = {
260107,
},
["Sur'jan Left Shoulder (DNT)"] = {
260108,
},
["Sur'jan Both Shoulders (DNT)"] = {
260109,
},
["Sur'jan Fully Geared (DNT)"] = {
260110,
},
["Carnet maculé de miel"] = {
260114,
},
["Brush With Death - Cancel Scene"] = {
260115,
},
["Brush With Death - Cancel Scene - Targeted"] = {
260116,
},
["Plume enchantée - véhicule"] = {
260117,
},
["Brush With Death - Begin Scene C"] = {
260118,
},
["Brush With Death - Slow Speed"] = {
260119,
},
["Intro de Drustvar"] = {
260120,
260121,
},
["Royaume de la mort - disparition"] = {
260122,
},
["Check if part 3 quests have all been accepted"] = {
260124,
},
["Gluttonous Honey Slime Credit Pulse"] = {
260125,
260126,
},
["Mead Barrel Credit"] = {
260127,
},
["Avertissement de la grotte"] = {
260128,
},
["Perle iridescente"] = {
260130,
299098,
},
["Aura de pendu"] = {
260133,
},
["Tondue"] = {
260134,
},
["Dégénérescence cérébrale"] = {
260145,
},
["Perle ternie"] = {
260146,
},
["Siège terminé, amener Aubeclaire auprès du maire"] = {
260150,
},
["S’asseoir et boire"] = {
260152,
},
["Armé et paré au combat"] = {
260153,
260167,
276149,
},
["Check if part 2 quests have all been accepted (DNT)"] = {
260155,
},
["Dire à Aubeclaire de créer un clone puis de se déplacer au site B"] = {
260156,
},
["Lieu sacré"] = {
260157,
},
["Cessez-le-feu"] = {
260158,
},
["Enchanteresse"] = {
260160,
},
["Taillade maniaque"] = {
260163,
},
["Gris truité"] = {
260172,
},
["Destrier anthracite"] = {
260173,
},
["Mule de bât terrifiée"] = {
260174,
},
["Crin d’or"] = {
260175,
},
["Cheval de Portvaillant 2"] = {
260176,
},
["Brush With Death - Rune 01 Credit"] = {
260178,
},
["Brush With Death - Rune 02 Credit"] = {
260179,
},
["Brush With Death - Rune 03 Credit"] = {
260180,
},
["Brush With Death - Begin Scene B"] = {
260181,
},
["Brush With Death - Eject Player"] = {
260187,
},
["Renforcement jambani"] = {
260188,
263558,
},
["Configuration : foreuse"] = {
260189,
},
["Configuration : combat"] = {
260190,
},
["Brûlure du Vide"] = {
260191,
260337,
1266404,
1266413,
},
["Brush With Death - Quest Abandon"] = {
260192,
},
["Coup de foreuse"] = {
260193,
260194,
260202,
261657,
270926,
271456,
},
["Loa Dissolve In (DNT)"] = {
260195,
},
["Morsure du Vide"] = {
260196,
},
["Destin inéluctable"] = {
260197,
1290890,
},
["Loa Dissolve Out (DNT)"] = {
260198,
},
["Appel du Loa"] = {
260203,
271985,
271987,
274920,
},
["Summon Torga (DNT)"] = {
260204,
},
["Regard vaudou"] = {
260205,
},
["Tell player to summon Torga (DNT)"] = {
260206,
},
["Summon Krag'wa  (DNT)"] = {
260207,
},
["Summon Hir'eek  (DNT)"] = {
260208,
},
["Summon Bwonsamdi  (DNT)"] = {
260209,
},
["Tell player to summon Krag'wa  (DNT)"] = {
260210,
},
["Tell player to summon Hir'eek  (DNT)"] = {
260211,
},
["Tell player to summon Bwonsamdi  (DNT)"] = {
260212,
},
["Vide persistant"] = {
260215,
424961,
424966,
1270371,
1287810,
1287812,
},
["Invocation de Brug"] = {
260219,
},
["Tactique de guérilla"] = {
260221,
264332,
},
["Publicité"] = {
260225,
260406,
262185,
272862,
424625,
425677,
428014,
429431,
429772,
429796,
431526,
434504,
443836,
446273,
447157,
447239,
447252,
448069,
448072,
453196,
453279,
454706,
454965,
455828,
455862,
459195,
459757,
459918,
460094,
462505,
462506,
1217699,
1217843,
1217846,
1217932,
1219120,
1263664,
1263702,
},
["Mixture instable"] = {
260230,
},
["Tirs précis"] = {
260240,
260242,
270436,
270437,
1257703,
},
["Morsure d’hydre"] = {
260241,
282907,
282908,
},
["Training Dummy - Zandalari Mask 01"] = {
260245,
},
["Cherche-sang"] = {
260248,
260249,
},
["Training Dummy - Night Elf Mask"] = {
260250,
290181,
},
["Training Dummy - Orc Mask"] = {
260251,
},
["Training Dummy - Zandalari Mask 02"] = {
260252,
},
["Training Dummy - Troll Female Mask"] = {
260253,
281565,
},
["Training Dummy - Troll Male Mask"] = {
260254,
290182,
},
["Rôde…"] = {
260255,
260261,
},
["Arcane Cosmetic"] = {
260259,
},
["Début de vignette de bête maccarbre"] = {
260260,
260296,
},
["Coup dérangé"] = {
260265,
},
["Balayage du Vide"] = {
260269,
260270,
260272,
260273,
},
["Frénésie de M.O.J.O."] = {
260277,
},
["La guerre d’Orchamp - Nettoyage"] = {
260278,
},
["Cosmetic - Sit + Sleep Zzz"] = {
260284,
},
["Pointe de la lance"] = {
260285,
260286,
381653,
381654,
381657,
460852,
471536,
1280140,
},
["Sonne"] = {
260289,
268833,
279725,
308582,
309575,
},
["Coupure lacérante"] = {
260291,
},
["Éventail d’aiguilles"] = {
260293,
},
["Bolas arctiques"] = {
260297,
390231,
390232,
},
["Tisse-âme"] = {
260300,
260301,
260302,
},
["Maître tireur"] = {
260309,
269576,
},
["Spell Training Test"] = {
260314,
},
["Canon alpha"] = {
260318,
260323,
1214799,
1214819,
1216794,
1216795,
},
["Réinitialisation de vignette de bête maccarbre"] = {
260319,
},
["Druidesse de guerre Loti"] = {
260328,
262083,
},
["Marque de la meute guerrière"] = {
260329,
262084,
},
["Oiseaux de proie"] = {
260331,
},
["Conflagration de munitions"] = {
260335,
260336,
260338,
260339,
},
["Kill Credit: Weapon Looted"] = {
260345,
},
["Vent-vif"] = {
260347,
},
["Test Targeting Spell"] = {
260350,
},
["Invocation de tique de sang"] = {
260353,
260768,
},
["Singularité d’annulation"] = {
260354,
260359,
260374,
260378,
},
["Marque de la reine banshee"] = {
260356,
},
["Effet d’impact de missile"] = {
260357,
},
["Visuel d’éclairage du livre de lien"] = {
260361,
},
["Champ de lien"] = {
260363,
260370,
},
["Fente griffue"] = {
260365,
},
["Esquive de griffes"] = {
260366,
265528,
},
["Efficacité accrue"] = {
260367,
342076,
},
["Invocation de tique de sang - crise de colère"] = {
260368,
},
["Bouclier de force"] = {
260371,
260506,
300011,
},
["Tir désintégrant"] = {
260372,
273647,
289386,
289391,
465939,
},
["Porte de la dynamite"] = {
260377,
},
["Clés du triklomoteur de guerre"] = {
260379,
},
["Renforcement par l’azérite"] = {
260380,
268539,
268632,
275507,
275511,
280769,
},
["Tir éclair"] = {
260381,
260382,
473380,
},
["Aggro des Barges"] = {
260383,
},
["Silas' Sphere of Transmutation (DNT)"] = {
260385,
},
["Sauter du bac"] = {
260388,
},
["Invocation de larve - crise de colère"] = {
260390,
},
["Invocation de larve"] = {
260391,
260411,
},
["Barricade Credit"] = {
260392,
},
["Tirs mortels"] = {
260393,
260395,
269502,
},
["Lumber Credit"] = {
260394,
},
["Cosmetic - Hanging Skull"] = {
260396,
},
["Cosmetic - SitGround and Talk Breakable"] = {
260397,
},
["Cosmetic - Sit and Talk Breakable Effect"] = {
260398,
},
["Cosmetic - WASit01 and Talk Breakable"] = {
260399,
435509,
},
["Sphère de transmutation de Silas"] = {
260403,
},
["Instinct du tireur"] = {
260404,
},
["Discours terminé"] = {
260408,
263478,
},
["Vin tourné au vinaigre"] = {
260410,
260428,
},
["Sapeur gobelin"] = {
260413,
},
["Dire à l’assemblée de se disperser"] = {
260417,
},
["Destruction de larve"] = {
260418,
},
["Kaboum !"] = {
260419,
407701,
407715,
407838,
407839,
419629,
419630,
419631,
419632,
},
["Annulation d’attaque auto"] = {
260422,
305739,
305740,
308613,
320724,
320732,
354295,
355796,
390757,
390761,
471484,
},
["Chakrams de jet"] = {
260426,
267933,
279797,
},
["Charge affolée"] = {
260430,
},
["Frappe dédoublée"] = {
260431,
},
["Projection de Vide"] = {
260432,
260434,
313279,
1231935,
1239677,
1278983,
},
["Cosmetic - SitLow and Drink Breakable (Zandalari Bottle)"] = {
260433,
280988,
},
["Instincts primaux"] = {
260440,
265952,
279806,
279807,
279810,
},
["Invocation de larve - charge"] = {
260441,
},
["Instinct primal : férocité"] = {
260442,
267104,
},
["Instinct primal : rapidité"] = {
260443,
267133,
},
["Large Fetish Credit"] = {
260444,
},
["Small Fetish Credit"] = {
260445,
281299,
},
["Invocation de tique de sang - charge"] = {
260446,
},
["Fragments d’Uul"] = {
260448,
260449,
260451,
},
["Cosmetic - SitLow and Throw Seeds Breakable (Zandalari Sack)"] = {
260450,
},
["Cosmetic - Sit and Throw Seeds Breakable Effect"] = {
260452,
},
["Vrilles d’Uul"] = {
260459,
260460,
260461,
260467,
},
["Toucher d’Uul"] = {
260463,
},
["Éruption ténébreuse"] = {
260464,
260465,
260468,
260479,
260481,
260504,
272021,
273363,
334051,
407292,
419685,
1214634,
1214638,
1214645,
1293962,
1293970,
1293972,
},
["Destroying Circle Credit"] = {
260469,
},
["Cosmetic - SpecialUnarmed (With Target)"] = {
260470,
},
["Cosmetic - AttackUnarmed (With Target)"] = {
260471,
340726,
},
["Caisse de parchemins"] = {
260473,
},
["Invocation de totem d’invulnérabilité"] = {
260482,
},
["Bouffée d’ombre"] = {
260483,
},
["Invocation d’une protection anti-sauride"] = {
260485,
},
["Invocation de flamme éternelle"] = {
260486,
},
["Invocation de feux follets murmurants"] = {
260487,
},
["AI Cast - Collecting"] = {
260489,
},
["C’est pas de l’azérite !"] = {
260490,
},
["Dire aux donneurs de quêtes de se déplacer"] = {
260492,
},
["Blood Tick Spawn Visual"] = {
260496,
},
["Analyse du portail"] = {
260497,
303795,
303874,
},
["Breakable WAStandEat 01"] = {
260503,
},
["Tir salant"] = {
260505,
260511,
260513,
},
["Bataille du Sang igné - Début"] = {
260507,
},
["Kill Credit: Defend the Hatching Egg"] = {
260510,
},
["Invocation d’enfant inquiet"] = {
260514,
},
["Maintien d’invocation : enfant inquiet"] = {
260515,
},
["Annulation d’invocation : enfant inquiet"] = {
260517,
},
["Invocation d’Otto"] = {
260518,
},
["Otto est proche"] = {
260519,
},
["Ping du créateur de démons"] = {
260521,
},
["Otto est anxieux"] = {
260523,
},
["Paratonnerre - Cosmétique"] = {
260528,
},
["Paratonnerre - Cible"] = {
260529,
},
["Prise"] = {
260536,
290695,
295903,
317224,
318207,
387987,
387988,
387990,
387992,
1267204,
1269002,
1282839,
},
["Mains de pêcheur"] = {
260537,
},
["Toucher de Gyneth"] = {
260539,
260546,
},
["Paratonnerre - Contrôleur"] = {
260540,
266513,
},
["Broussailles ardentes"] = {
260541,
260547,
},
["Nuu"] = {
260543,
},
["Baguette"] = {
260544,
},
["Couronne"] = {
260545,
},
["Écran orageux"] = {
260549,
1314519,
},
["Piétinement de l’ombre"] = {
260550,
419624,
474206,
},
["Épines de l’âme"] = {
260551,
267907,
267911,
267912,
},
["Soul Thorns (DEPRECATED)"] = {
260552,
260553,
260554,
},
["Interaction possible"] = {
260565,
},
["Transformation du totem de feu"] = {
260571,
},
["Carnet maculé de miel découvert"] = {
260574,
260583,
},
["Invocation de masques vaudous"] = {
260577,
260579,
260580,
260581,
},
["Battle of Bloodfire Ravine - Start Event"] = {
260584,
},
["Contrôle des nuisibles"] = {
260586,
},
["Globule de sang"] = {
260587,
260588,
459379,
1300981,
},
["Hymne de lien"] = {
260589,
260595,
260596,
},
["Valet de ferme manuel"] = {
260590,
},
["Diriger Winston"] = {
260591,
},
["Botte couverte de miel découverte"] = {
260592,
260594,
},
["Amulette à effigie zandalari"] = {
260593,
},
["Kill Credit: Speak with Chronicler Kugro"] = {
260597,
},
["Courroux abyssal"] = {
260598,
},
["Annulation d’invocation sur créateur"] = {
260600,
},
["Marqueur de reconnaissance"] = {
260601,
290484,
},
["Suppression du carnet maculé de miel"] = {
260603,
},
["Catalyseur réactif"] = {
260607,
260608,
260609,
},
["Extrait de distraction mentale"] = {
260616,
260617,
},
["Lancer boueux"] = {
260618,
},
["Set Self to Phase"] = {
260620,
270767,
301743,
},
["Cosmetic - Parrot Pirate Hat"] = {
260621,
},
["Crachat bileux"] = {
260641,
267997,
320593,
320651,
320673,
320676,
326746,
326747,
326748,
326749,
426574,
426576,
1213376,
},
["Aura d’exclusion - phase du maire"] = {
260656,
},
["Annulation de l’aura d’exclusion - phase du maire"] = {
260657,
},
["Solvant d’âme"] = {
260672,
260673,
260674,
260675,
},
["Gorille à lunettes"] = {
260676,
},
["Dire à l’alchimiste de se déplacer"] = {
260680,
},
["Cosmetic Explosion - Casting the First Stone"] = {
260682,
},
["Secousse d’ossements"] = {
260683,
},
["Mixture nocive"] = {
260684,
315807,
},
["Souillure de G’huun"] = {
260685,
},
["Ping de bataille"] = {
260689,
260690,
},
["Trait de ronces"] = {
260697,
260701,
},
["Marque runique instable"] = {
260702,
260703,
},
["Etat de Mangeur d’âmes"] = {
260704,
},
["Lancer le feu liquide"] = {
260705,
260728,
274290,
274291,
274292,
},
["Cutscene"] = {
260706,
260707,
},
["Pile - Vague 0"] = {
260711,
},
["Spawn Wave 1"] = {
260715,
284791,
},
["Armure ancestrale de Haut-Roc"] = {
260718,
},
["Pile - Vague 1"] = {
260719,
},
["Spawn Wave 2"] = {
260721,
},
["Renforcement par la kaja’mite"] = {
260722,
260865,
260868,
260877,
261432,
262045,
287171,
},
["Armure ancestrale des Shal’dorei"] = {
260723,
},
["Armure ancestrale des Ren’dorei"] = {
260724,
},
["Armure ancestrale des Sancteforge"] = {
260725,
},
["Uuna Campfire Periodic"] = {
260726,
260727,
260730,
},
["Cosmetic Explosion - Ocular Extracts"] = {
260729,
},
["Cosmetic Explosion - Changing the Scenery"] = {
260731,
},
["Libérer l’écureuil"] = {
260732,
},
["Cosmetic Effects - Elric Whalgrene"] = {
260736,
260739,
},
["Cosmetic Effects - Smoky"] = {
260737,
},
["Résidu d’azérite"] = {
260738,
273413,
282921,
282980,
282981,
282982,
298499,
},
["Orties acérées"] = {
260741,
},
["Échelle : 130%"] = {
260742,
},
["Linceul mortel"] = {
260750,
265067,
281706,
},
["Gardien de la ruche enragé"] = {
260751,
},
["Attack1H>Parry [DNT]"] = {
260752,
450618,
1216534,
1284955,
},
["Cosmetic - CombatAbility1H01 (Target Parry)"] = {
260754,
},
["Cosmetic - CombatAbility1H01Off (With Target)"] = {
260755,
},
["Cosmetic - CombatAbility1HBig01 (With Target)"] = {
260756,
},
["Bulles de buisson - butin"] = {
260757,
},
["Jinson secouru"] = {
260759,
260761,
},
["Métamorphose - phase 2"] = {
260766,
},
["Métamorphose - phase 3"] = {
260767,
},
["Transmutation : buissons en bulles"] = {
260770,
},
["Tir infaillible"] = {
260771,
},
["Rituel redoutable"] = {
260773,
},
["Disparition du globe"] = {
260774,
},
["Marque de l’esprit"] = {
260775,
},
["Cacher le buisson"] = {
260776,
},
["Araignée suspendue"] = {
260777,
260778,
320532,
328118,
372846,
413182,
413184,
},
["Kill Credit: Find Jinson"] = {
260781,
260784,
},
["Essaim d’abeilles"] = {
260787,
},
["Invocation de Jinson"] = {
260788,
},
["Extinction du feu de camp"] = {
260794,
},
["Déchirer le cocon"] = {
260795,
},
["Soul Eater Actionset"] = {
260796,
261121,
},
["Libération de gorille pacifiste"] = {
260797,
262099,
},
["Fuse-Étoiles"] = {
260799,
282766,
},
["Reine des abeilles honoraire"] = {
260800,
},
["Gisement de fer - Moyen"] = {
260803,
},
["Iris de focalisation"] = {
260805,
370843,
370844,
1232411,
1232412,
1244514,
1250185,
},
["Perte d’efficacité (aura)"] = {
260808,
260810,
},
["Invocation de tique de sang - souffle"] = {
260809,
},
["Invocation de larve - souffle"] = {
260812,
},
["Reine des abeilles honoraire déchue"] = {
260818,
},
["Menace du défenseur"] = {
260824,
},
["Dissolution de totem"] = {
260833,
},
["Frappe vigilante"] = {
260834,
289642,
},
["Belles bottes !"] = {
260841,
},
["[DND] Adventure Calls Flagging"] = {
260842,
},
["Asperger"] = {
260843,
},
["Canalisation de pierre chantante"] = {
260844,
},
["Examen de pierre chantante"] = {
260845,
},
["Tenir la pierre chantante"] = {
260846,
},
["Récolter des champignons de la mort"] = {
260849,
},
["Destruction de pierre chantante"] = {
260850,
},
["Sort de couverture - asperger"] = {
260851,
},
["S’empare de l’iris"] = {
260852,
},
["Lâcher l’iris"] = {
260853,
260854,
},
["Libération de Tsunga"] = {
260858,
},
["Bat Scene Static (DNT)"] = {
260860,
264222,
},
["Au repos"] = {
260861,
421448,
1224911,
1273314,
1285174,
},
["Bataille du Sang igné - Transition affinée"] = {
260864,
},
["Téléportation : île du Voile du destin 1"] = {
260866,
260867,
},
["Invocation de fermier perdu"] = {
260869,
261841,
},
["Maintien d’invocation : fermier perdu"] = {
260870,
261842,
},
["Annulation d’invocation : fermier perdu"] = {
260871,
261843,
},
["Invocation d’un mineur"] = {
260872,
280496,
},
["Rage volcanique"] = {
260876,
},
["Postier-lémentaire"] = {
260887,
},
["Suppression du Vide"] = {
260888,
470126,
1257562,
1284950,
},
["Putréfaction insidieuse"] = {
260889,
260891,
260894,
261496,
261497,
261498,
275062,
275063,
275068,
275103,
1293839,
},
["Invocation d’une jeune araignée"] = {
260892,
260893,
266141,
},
["Puissance illimitée"] = {
260895,
272737,
454391,
454394,
},
["Inspection du sol du Vide"] = {
260898,
},
["Manipulation d’âme"] = {
260900,
260907,
260923,
260926,
},
["Slow Test"] = {
260909,
},
["Hex Grid"] = {
260911,
},
["Y a pas le feu !"] = {
260918,
260950,
261103,
},
["Tempête d’acier"] = {
260924,
273452,
273454,
273455,
382953,
},
["Bougie revient"] = {
260927,
},
["Cosmétique - pingoluge"] = {
260945,
},
["Finale d’Uuna"] = {
260947,
261160,
261161,
261188,
},
["Cosmétique - projectile"] = {
260948,
},
["Regard de fer"] = {
260953,
260954,
},
["Masque du lanceur"] = {
260975,
},
["Lanterne frontale"] = {
260980,
},
["Charge de sabordage - Salle des machines"] = {
260981,
},
["Peur terrassante"] = {
260982,
},
["Savate qui pue"] = {
260988,
},
["Faire gronder le tonnerre"] = {
260990,
},
["Monte de ravasaure"] = {
260992,
},
["Cosmétique - orbe gelé"] = {
260996,
},
["Gelée puante"] = {
261003,
},
["Nechala"] = {
261005,
261006,
},
["Course de ravasaures - Supplanter le saut"] = {
261019,
},
["Buveuse d’âme"] = {
261021,
},
["Zan’ya attaque !"] = {
261024,
},
["Bougie incroyablement lumineuse"] = {
261025,
261189,
},
["Incarnation de la souffrance"] = {
261026,
},
["Tourbillonnement extraordinaire"] = {
261028,
},
["Invocation de botte"] = {
261030,
},
["Explosion puante"] = {
261033,
261036,
},
["Contrarié"] = {
261037,
},
["La tempête arrive"] = {
261040,
},
["Excavation affolée"] = {
261043,
261054,
},
["Regard lointain"] = {
261055,
},
["Invocation de Léon"] = {
261058,
261155,
},
["Up"] = {
261065,
},
["Down"] = {
261066,
},
["Left"] = {
261067,
},
["Right"] = {
261068,
},
["Horrible puanteur"] = {
261082,
261083,
},
["Impact d’ouragan"] = {
261088,
261092,
261107,
261167,
261186,
},
["La Torcanata"] = {
261089,
},
["Atteindre le pont supérieur - étape 2"] = {
261094,
},
["Parade de vermine"] = {
261095,
261099,
},
["Invocation de vermine"] = {
261096,
261098,
},
["Credit - Chest Looted"] = {
261097,
261229,
267259,
},
["Téléportation au scénario d’embuscade (Alliance)"] = {
261105,
},
["Corde de potence"] = {
261106,
261108,
261428,
},
["Lances de rechange"] = {
261116,
},
["Fantastique fantasme"] = {
261117,
},
["Charge de sabordage - Canon principal"] = {
261119,
},
["Torcanata"] = {
261133,
279269,
},
["Vert"] = {
261139,
},
["Monter sur la chauve-souris"] = {
261145,
},
["Filet de chasse"] = {
261148,
261150,
},
["La chasse est ouverte"] = {
261149,
},
["Mur de mort"] = {
261156,
261158,
274232,
290686,
1299379,
},
["Flamme de Torcali"] = {
261157,
},
["Charge de sabordage - Commandes"] = {
261159,
},
["Frappe de berserker"] = {
261163,
},
["Gnomeblitération"] = {
261164,
261740,
},
["Fin du vol en chauve-souris"] = {
261176,
},
["Givre crépitant"] = {
261183,
},
["Armée des morts givrés"] = {
261194,
261197,
},
["Grog corsé"] = {
261196,
},
["Invocation de créateur de démons"] = {
261202,
},
["Frappes chatoyantes"] = {
261216,
261218,
},
["Vomissement nauséabond"] = {
261217,
},
["Exquise éviscération"] = {
261219,
},
["Brigade gob, à l’attaque !"] = {
261223,
},
["Brigade gob - Roxie"] = {
261224,
},
["Brigade gob - Bloxie"] = {
261225,
},
["Brigade gob - Loxie"] = {
261226,
},
["Pioche robuste"] = {
261227,
},
["Suivi de fantôme"] = {
261228,
1290382,
},
["Fusil à grappin"] = {
261230,
261244,
},
["Fusil à grappin (cosmétique)"] = {
261240,
},
["Réfraction stellaire"] = {
261247,
261255,
},
["Réfraction stellaire bleue"] = {
261248,
},
["Réfraction stellaire verte"] = {
261249,
},
["Réfraction stellaire rouge"] = {
261250,
},
["Réfraction stellaire jaune"] = {
261251,
},
["Réfracteur stellaire rond"] = {
261252,
},
["Réfracteur stellaire angulaire"] = {
261253,
},
["Réfracteur stellaire dentelé"] = {
261254,
},
["Détecteur d’azérite"] = {
261256,
},
["Armure d’âme"] = {
261264,
271590,
},
["Bouclier d’écorcefer"] = {
261265,
},
["Flacon de mojo rapido"] = {
261269,
261271,
},
["Foudre incendiaire"] = {
261278,
},
["Inverser le déclencheur général 9"] = {
261281,
},
["Point de contrôle 01 de la Torcanata"] = {
261300,
},
["Point de contrôle 02 de la Torcanata"] = {
261303,
},
["Point de contrôle 03 de la Torcanata"] = {
261304,
},
["Point de contrôle 04 de la Torcanata"] = {
261305,
},
["Point de contrôle 05 de la Torcanata"] = {
261306,
},
["Mordre pour la science"] = {
261313,
},
["TORCANATA !"] = {
261315,
},
["Rayon de lumière d’Uuna"] = {
261316,
},
["Propulsion de fusion"] = {
261331,
},
["Déclencheur d’Uuna"] = {
261332,
261333,
261334,
261335,
261336,
261338,
261339,
261340,
},
["Tableau de guerre"] = {
261341,
},
["Quitter le noyau de fusion"] = {
261345,
261738,
261775,
316691,
316694,
316705,
},
["Extraire l’énergie"] = {
261351,
261356,
261357,
261358,
307014,
310016,
371449,
371540,
},
["Jouet pour chat perdu"] = {
261361,
261362,
},
["Ronronne"] = {
261364,
},
["Griffure de mana"] = {
261365,
},
["Orbe inquiétant"] = {
261370,
},
["Clignotement d’analyse"] = {
261378,
},
["Conscience collective"] = {
261395,
261400,
308166,
313707,
},
["Conscience collective rejointe"] = {
261396,
292555,
},
["Fireball"] = {
261403,
433855,
433856,
433858,
},
["Despawn Shroom"] = {
261404,
},
["Masquer le champi"] = {
261405,
},
["Fiery Blaze"] = {
261406,
},
["Câlin"] = {
261407,
384533,
397575,
},
["Sac de pierres de transmutation"] = {
261416,
261594,
},
["Update Gorilla Gorge Phase"] = {
261419,
},
["Proposer le repas"] = {
261420,
},
["Création de larve"] = {
261422,
},
["Potion de régénération spirituelle"] = {
261423,
307194,
354568,
354706,
},
["Potion d’esprit occulté"] = {
261424,
},
["Vaudou d’amour"] = {
261425,
},
["Ravin du Sang igné - Tanlanji"] = {
261426,
},
["Sang igné de Talanji"] = {
261427,
},
["Carreau d’argent"] = {
261429,
1248605,
1248694,
1248695,
1283542,
1283576,
1283577,
1283578,
1289561,
1289579,
1289613,
1297726,
1327403,
1327458,
},
["Validation de crogg"] = {
261430,
},
["Basilic de guerre vicieux"] = {
261433,
261434,
},
["Désorienté."] = {
261435,
339683,
354330,
},
["Sort de couverture - Vaudou d’amour"] = {
261436,
},
["Méca-nabab Mod. II"] = {
261437,
274621,
},
["Pathogène virulent"] = {
261439,
261440,
261441,
},
["Incrustation d’argent"] = {
261442,
},
["Frappe argentée"] = {
261443,
},
["Cosmetic - SitGround and Drink Breakable (Tankard)"] = {
261444,
},
["Trait insupportable"] = {
261445,
268281,
},
["Transfert de vitalité"] = {
261446,
267953,
},
["Vitalité putride"] = {
261447,
},
["Étincelle - cosmétique"] = {
261457,
261458,
},
["Résonance - cosmétique"] = {
261459,
261460,
261489,
},
["Transformation - cosmétique"] = {
261461,
},
["Create Area Trigger - Transformation Credit"] = {
261462,
261566,
},
["Recette : Sphère de transmutation de Silas"] = {
261463,
},
["Premier évent à vapeur de kaja’mite"] = {
261469,
},
["Sorcicide"] = {
261479,
262094,
},
["Mitraille d’argent"] = {
261482,
261483,
263231,
},
["Aura de conte - Butte-du-Faucon"] = {
261484,
},
["Invocation de Talanji - Visite du port"] = {
261485,
},
["Talanji est proche"] = {
261486,
},
["Grimper dans le chariot de mine"] = {
261487,
},
["Déclencheur général 6 pour soi"] = {
261490,
},
["Bénédiction de dévotion"] = {
261492,
},
["Demander de l’aide"] = {
261499,
},
["Q: 50138 Ping de Talanji - 3"] = {
261500,
},
["Interact - Doodad & Creature Test - Quest Complete Spell"] = {
261501,
},
["Interact - Doodad & Creature Test - Quest Complete Display Spell 01"] = {
261502,
},
["Q: 50138 Ping de Talanji - 2"] = {
261503,
},
["Interact - Doodad & Creature Test - Quest Complete Display Spell 02"] = {
261504,
},
["Q: 50138 Ping de Talanji - 1"] = {
261505,
},
["Tir musclé"] = {
261507,
261787,
},
["Agripper"] = {
261509,
261512,
281472,
},
["Rayon de la corde du Troll de sang"] = {
261513,
},
["Tourelle Sulfatt"] = {
261516,
},
["Lâché de cage"] = {
261520,
},
["Frappe Sulfatt"] = {
261526,
},
["Scène du client"] = {
261530,
261637,
261852,
261853,
298180,
},
["Robot docteur"] = {
261531,
},
["Raclage en douceur"] = {
261533,
261534,
},
["Lancer un tonneau (Zandalari)"] = {
261535,
},
["Déclencheur de tonneau d’hydromel"] = {
261537,
},
["Porte un tonneau (Zandalari)"] = {
261538,
},
["Exposition de Talanji"] = {
261541,
261549,
265711,
},
["Haleine fraîche"] = {
261542,
},
["Création de fiole vide"] = {
261543,
},
["Destruction de fiole vide"] = {
261544,
},
["Prélèvement de gelée"] = {
261545,
335123,
},
["Activation de prélèvement de gelée"] = {
261546,
},
["Silence mental"] = {
261547,
},
["Gémissement de terreur"] = {
261552,
261560,
261718,
},
["Ça bulle"] = {
261553,
},
["Récolte d’écume"] = {
261554,
261555,
},
["Gravitobombe 3000"] = {
261556,
261561,
261562,
261623,
261788,
},
["Cosmétique - S’asseoir en hauteur et parler (peut être interrompu)"] = {
261557,
},
["Invocation d’une vague géante"] = {
261559,
},
["Ping de villageois"] = {
261569,
263649,
},
["Clear Tracking Quests"] = {
261573,
261643,
271851,
273248,
273938,
273939,
273940,
326081,
},
["Essence amalgamée"] = {
261575,
261597,
261600,
278224,
278225,
},
["Porter un seau d’eau"] = {
261577,
350574,
417326,
},
["Tempête d’épées"] = {
261581,
261583,
385512,
388903,
439601,
},
["Jouet sur golem"] = {
261590,
},
["Disparition cosmétique"] = {
261596,
},
["Simple menace 200"] = {
261599,
262207,
},
["Siffletimbre"] = {
261602,
},
["Incendie des toilettes"] = {
261603,
},
["Combustion des esprits"] = {
261605,
261630,
261632,
},
["Évasion de cage"] = {
261606,
},
["Training Dummy - Ogre Male Mask"] = {
261607,
},
["Obus explosif"] = {
261608,
261609,
261611,
},
["Lettre rapide"] = {
261616,
390599,
1230335,
1285160,
},
["Vérification de Siffletimbre"] = {
261617,
},
["Cosmétique - Lecture d’un livre pandaren (Zandalari)"] = {
261619,
},
["Miel stimulant"] = {
261620,
},
["Hologram-ify (Purple, 90% Alpha, No Fade In)"] = {
261627,
},
["Étreinte du crépuscule"] = {
261629,
1268956,
1268960,
},
["Rayon coupant"] = {
261631,
261789,
291626,
291914,
295904,
295912,
295914,
296331,
1226680,
},
["Tir autoguidé"] = {
261634,
261640,
261649,
},
["Potion de bouclier de pierre"] = {
261635,
},
["Nourrir le pterreurdactyle"] = {
261639,
261647,
},
["Arachnobombe 2.0"] = {
261648,
261790,
},
["Tableau de guerre - Alliance"] = {
261654,
},
["Tableau de guerre - Horde"] = {
261655,
},
["Philtre ensorcelant"] = {
261656,
},
["Résine visqueuse"] = {
261658,
261660,
261662,
},
["Rituel sephrak"] = {
261661,
},
["Création d’azérite volée"] = {
261663,
},
[" Suppression du Vide 2"] = {
261666,
},
["Flambe-ciel fracassé"] = {
261668,
},
["Houle sombre"] = {
261669,
261670,
261672,
261674,
261675,
},
["Salve d’artillerie"] = {
261676,
261690,
},
["Choc sismique"] = {
261677,
263114,
270411,
270414,
319292,
443499,
443500,
456254,
456256,
468626,
},
["Maelström stygien"] = {
261679,
261680,
261681,
},
["Lancer de grenade fumigène"] = {
261695,
},
["Airship Cannon Blast Cosmetic Effect"] = {
261696,
},
["Impulsion de foudre en cascade"] = {
261697,
261793,
},
["Validated Completion Event"] = {
261698,
},
["Fruit épineux"] = {
261699,
},
["Étourdissement cosmétique"] = {
261700,
},
["Vortex asphyxiant"] = {
261701,
261770,
261771,
},
["Mail Sorting Credit Small"] = {
261702,
},
["Mail Sorting Credit Large"] = {
261703,
},
["Chariot à viande"] = {
261705,
281554,
},
["Jet de lance zandalari"] = {
261709,
},
["Coup de front"] = {
261711,
264596,
},
["Corde de rappel"] = {
261721,
},
["Champ d’agrandissement d’abeille"] = {
261727,
261733,
261800,
},
["« Régénération » du lance-flammes"] = {
261728,
},
["Préparation de la grenade fumigène"] = {
261729,
261736,
},
["Coup de pelle acéré"] = {
261730,
},
["SCIE bourdonnante"] = {
261731,
},
["Sable aveuglant"] = {
261732,
263914,
269970,
271457,
271777,
273704,
275192,
300474,
389364,
432150,
},
["Sables décapants"] = {
261735,
272655,
274207,
278711,
387217,
1299241,
1310302,
},
["Charge d’X-plosium"] = {
261739,
261741,
261743,
},
["Marée changeante"] = {
261742,
},
["Aura de corde de rappel"] = {
261744,
},
["Conduit de tempête"] = {
261746,
261747,
},
["Cala Strategize Kill Credit"] = {
261749,
},
["Jangalar Strategize Kill Credit"] = {
261750,
},
["Trucidolaser"] = {
261752,
},
["Poor Defenseless Person"] = {
261754,
261757,
},
["Char miniature silithide"] = {
261755,
},
["Sitting + Fishing"] = {
261761,
266042,
281526,
},
["Suivi des tableaux de guerre"] = {
261764,
},
["Force intérieure"] = {
261767,
261769,
272347,
},
["Voile des Loas"] = {
261768,
},
["Outrage"] = {
261778,
},
["Crédit de mort - Essence des tempêtes - Boss du POI"] = {
261781,
},
["Semblance du traqueur de serpent"] = {
261782,
},
["[PH] Temporary Boss Emote"] = {
261784,
407193,
1237119,
1237183,
},
["Motivation de prospecteur"] = {
261785,
},
["Crochet venimeux"] = {
261798,
},
["Invocation d’un élémentaire d’air inférieur"] = {
261799,
},
["Cosmetic - Water Splash on Landing Interrupt (Large)"] = {
261802,
},
["Hir'eek - Switch to Seat 3"] = {
261803,
},
["Lancer d’Hir’eek"] = {
261805,
},
["Évacuez !"] = {
261807,
261808,
283805,
283970,
308046,
},
["Le pacte du fauconnier"] = {
261809,
},
["Frappe d’extraction"] = {
261811,
433002,
},
["Appeler Léonard"] = {
261812,
},
["Invocation d’un élémentaire d’air majeur"] = {
261813,
},
["Invocation d’un élémentaire d’air supérieur"] = {
261814,
},
["Invocation d’un élémentaire de sable inférieur"] = {
261815,
},
["Invocation d’un élémentaire de sable majeur"] = {
261816,
},
["Invocation d’un élémentaire de sable supérieur"] = {
261817,
},
["Eye of Aman'thul Credit"] = {
261818,
},
["Je porte une amulette (proc)"] = {
261819,
},
["Je porte une amulette (aura)"] = {
261820,
},
["Taillade de sabre"] = {
261827,
277399,
},
["Défense solide"] = {
261828,
},
["État orbe vert"] = {
261831,
},
["Grâce de l’épervier"] = {
261834,
},
["Donner le sifflet"] = {
261837,
},
["Winston blessé"] = {
261839,
},
["Frappe chargée"] = {
261840,
359203,
365572,
},
["Reconnaissance terminée"] = {
261844,
},
["Reine des abeilles morte"] = {
261847,
},
["Barricades détruites"] = {
261849,
},
["Mail Sorting Credit Mythic"] = {
261855,
},
["Imploration céleste"] = {
261858,
},
["Chant du destin"] = {
261859,
},
["Coup de taille"] = {
261861,
},
["Incantation IA - Invocation d’un pterreurdactyle affamé en guise de véhicule - hors de la ville"] = {
261862,
},
["Incantation IA - Invocation d’un pterreurdactyle affamé en guise de véhicule - dans la ville"] = {
261863,
},
["Souffle fongique"] = {
261864,
415253,
},
["Elan de rage"] = {
261867,
},
["Don chiche"] = {
261869,
},
["Don raisonnable"] = {
261870,
},
["Don généreux"] = {
261871,
},
["Lancer de piège"] = {
261874,
261878,
276006,
287210,
},
["Incantation IA - Don chiche"] = {
261875,
},
["Incantation IA - Don raisonnable"] = {
261876,
},
["Incantation IA - Don généreux"] = {
261877,
},
["Mâchoire d’acier piégeuse"] = {
261882,
},
["Cage Open Credit"] = {
261885,
},
["Légère pression"] = {
261890,
261891,
},
["Abrasion"] = {
261894,
},
["Englué dans le miel"] = {
261895,
},
["Simulation de blessure"] = {
261896,
},
["Brise-miel"] = {
261898,
},
["Formule d’agressivité vaudou"] = {
261899,
},
["Key Obtained Credit"] = {
261903,
},
["Carapace renforcée"] = {
261904,
275082,
275186,
296650,
296861,
297240,
297299,
300672,
445528,
448050,
450447,
},
["Cosmétique - Sommeil de crogg"] = {
261905,
},
["Griffes bestiales"] = {
261907,
261924,
},
["Création de fiole de gelée à miel"] = {
261908,
},
["Entaille coupante"] = {
261910,
},
["Aura d’adaptation à Azeroth"] = {
261912,
},
["Cosmetic - Stage Fire"] = {
261918,
},
["Cosmetic - Stage Spotlight"] = {
261923,
},
["Fulmination vaudou…"] = {
261926,
},
["Invocation de Huiteco"] = {
261930,
261937,
},
["Disparition de Huiteco"] = {
261931,
},
["Annulation de l’aura de Huiteco"] = {
261933,
},
["Piste de danse de l’épreuve du style"] = {
261935,
},
["Projecteur de l’épreuve du style"] = {
261938,
},
["Flammes de l’épreuve du style"] = {
261939,
},
["Point de charge bondissante"] = {
261940,
272747,
},
["Viande avariée"] = {
261942,
261945,
384953,
384961,
384974,
},
["Cosmetic - SitGround - Lower Body Anim Kit - Breakable"] = {
261943,
},
["Auto-Ping"] = {
261944,
364242,
419373,
424043,
441851,
453346,
1288334,
},
["Credit - Ballaster Rescued"] = {
261946,
},
["Poing du Tigre blanc"] = {
261947,
261977,
261978,
},
["Charge silithide"] = {
261949,
261950,
261958,
261959,
},
["Poison de crogg"] = {
261951,
},
["Récupérer Loulou"] = {
261952,
},
["Tourbillon brutal"] = {
261962,
},
["Cosmetic - In Love Heart State (No Sound)"] = {
261964,
},
["Cosmetic - ArtBowLoop - Full Body No Head Anim Kit - Breakable"] = {
261965,
},
["Cosmetic - SitMed and Laugh Breakable"] = {
261969,
},
["Cosmetic - Sit and Laugh Breakable Effect"] = {
261970,
},
["Donner l’équipement"] = {
261972,
},
["Balayages sauvages"] = {
261973,
},
["Mandibules incisives"] = {
261976,
264209,
264210,
},
["Férocité de la meute"] = {
261983,
},
["Forgeron au travail"] = {
261985,
},
["Ping d’Elsie"] = {
261987,
},
["Le miracle de la publicité - Conversation d’échec"] = {
261990,
},
["Publicité de personnage-joueur"] = {
261992,
},
["Silithus Airships Quest Invisibility 27"] = {
261999,
},
["Ruse de la meute"] = {
262001,
},
["Appât dans l’eau"] = {
262003,
},
["Annuler apaisement"] = {
262005,
},
["Harpons abondants"] = {
262008,
},
["Invocation d’un citoyen hostile"] = {
262010,
},
["Boots Obtained Credit"] = {
262012,
},
["Gauntlet Obtained Credit"] = {
262013,
},
["Sword Obtained Credit"] = {
262015,
},
["Curiass Obtained Credit"] = {
262020,
},
["Tenir Sorcicide"] = {
262021,
},
["Proto-drake du gladiateur menaçant"] = {
262022,
},
["Proto-drake du gladiateur sinistre"] = {
262023,
},
["Proto-drake violet du gladiateur notoire"] = {
262024,
},
["Proto-drake pâle du gladiateur"] = {
262025,
},
["Proto-drake vert du gladiateur"] = {
262026,
},
["Proto-drake du gladiateur corrompu"] = {
262027,
},
["Proto-drake doré du gladiateur"] = {
262028,
},
["Out of Bounds - 02 - Summon Visual: You Were Warned"] = {
262033,
},
["Manque de kaja’mite"] = {
262036,
},
["Credit - Gun Looted"] = {
262037,
},
["Disparition du clone de Taelia"] = {
262039,
},
["8.0 Carry Hay"] = {
262042,
},
["Réajustement tectonique"] = {
262047,
},
["Frapper le poisson-chat"] = {
262049,
},
["Event Delay"] = {
262050,
262051,
262052,
262053,
},
["Canalisation de sorcière"] = {
262055,
266050,
},
["Canon à main"] = {
262058,
271440,
277290,
398632,
},
["Aura de pistage de bernard-l’hermite d’eau douce"] = {
262059,
},
["Sacrenuit"] = {
262061,
},
["Elfes du Vide"] = {
262062,
},
["Taurens de Haut-Roc"] = {
262063,
},
["Draeneï sancteforge"] = {
262064,
},
["Bouclier chargé"] = {
262066,
263628,
1227275,
},
["Dépose le canon"] = {
262067,
},
["Locomotion par trajectoire balistique"] = {
262069,
262070,
},
["Saignement de nez"] = {
262076,
},
["Placer la tête"] = {
262077,
},
["Lien totémique"] = {
262081,
},
["Reconstruction corporelle"] = {
262082,
},
["Territoire inconnu"] = {
262086,
262087,
262088,
262141,
284674,
292374,
292375,
},
["Quitter la plate-forme PUI-100-T"] = {
262091,
},
["Inhalation de vapeurs"] = {
262092,
},
["Essence des tempêtes"] = {
262103,
287111,
},
["Prendre le cœur"] = {
262104,
},
["Ping des alliés"] = {
262106,
},
["Bannissement dans le royaume de la mort"] = {
262109,
262148,
},
["Maîtrise : Blessures profondes"] = {
262111,
},
["Quête « À la revoyure ! » terminée"] = {
262118,
},
["Poudre d’illusion riche"] = {
262119,
},
["Poudre d’illusion légère"] = {
262120,
},
["Attachés"] = {
262121,
},
["Phase de disparition des invocations et mise à jour"] = {
262123,
},
["Cosmétique - affection pour le brutosaure"] = {
262124,
},
["Aiguillon de Murloc"] = {
262126,
},
["Décharge de braises"] = {
262127,
},
["Grondement de crogg"] = {
262129,
},
["Crawg Reposition 1"] = {
262130,
},
["Cliquetis mortel"] = {
262131,
1299053,
1299080,
},
["Amaka dévorée"] = {
262132,
},
["Bond de crogg - Boss"] = {
262133,
262134,
262135,
262137,
},
["Libérer les croggs"] = {
262136,
},
["Griffes voraces"] = {
262142,
262143,
1306333,
1306335,
1306338,
1306341,
1306342,
},
["Quitter la conversation"] = {
262160,
},
["Voir autre"] = {
262163,
},
["Invocation de grouillante de sang"] = {
262167,
},
["Morsure de loup spectral"] = {
262168,
277059,
},
["Terreur sanguinaire"] = {
262171,
},
["Invocation de wyverne"] = {
262172,
262183,
},
["Pas de Régénération de mana"] = {
262173,
},
["Serviteur cassé"] = {
262175,
},
["Dans la tempête"] = {
262177,
},
["Haut-de-forme"] = {
262182,
455574,
1305997,
},
["Jani Cache 01 - Wrap Up 01"] = {
262193,
262961,
266145,
},
["Parchemin de soins"] = {
262194,
},
["Bottes de vitesse"] = {
262195,
},
["Ténacité de la meute"] = {
262197,
},
["Hammers - Forgemaster Zak'aal"] = {
262201,
},
["Communing with Jani Clean-up"] = {
262203,
262410,
262564,
262919,
262934,
262935,
266166,
266168,
266194,
266196,
266284,
268284,
},
["Grande créature amoureuse"] = {
262204,
},
["Interaction - Activation/désactivation"] = {
262209,
},
["Courroux de Rezan"] = {
262210,
},
["Invocations du sang"] = {
262212,
262214,
262215,
},
["Vrilles écrasantes"] = {
262216,
},
["Commandement du sang"] = {
262219,
},
["Phase de Talanji - Activation/désactivation"] = {
262223,
262224,
},
["Malédiction de volesprit"] = {
262229,
},
["Sous les tirs"] = {
262230,
274901,
282669,
288752,
},
["Machine de guerre"] = {
262231,
262232,
},
["Calmer"] = {
262239,
281874,
291331,
360517,
369724,
},
["Aveuglé par la Lumière"] = {
262250,
341701,
345263,
},
["Terreur ravageuse"] = {
262255,
262256,
},
["Viande cuite"] = {
262257,
},
["Sérum de transfiguration"] = {
262259,
263066,
466901,
},
["Miélémentaire"] = {
262261,
},
["Sang volatil"] = {
262263,
273652,
274413,
1225044,
1225046,
1226528,
},
["Cosmetic - Cowering with Seagull on Head"] = {
262264,
262267,
},
["Substance caustique"] = {
262266,
262268,
262270,
1214735,
1214736,
1214737,
},
["Alleria Creates Rift"] = {
262272,
},
["Tophat"] = {
262273,
},
["Terrible rossée"] = {
262274,
262277,
},
["Ce que je pense vraiment de vous"] = {
262275,
},
["Vitalité des marées"] = {
262276,
},
["Maléficié"] = {
262278,
264840,
272229,
},
["Mortier de Stromgarde"] = {
262279,
262884,
275761,
},
["Charge traumatisante"] = {
262282,
262284,
262287,
281621,
463785,
463786,
463790,
463796,
},
["Piétinement de choc"] = {
262288,
},
["Régurgitation putride"] = {
262291,
262292,
},
["Contrôleur d’énergie de la chimère"] = {
262293,
},
["Credit: First Statue"] = {
262294,
},
["Credit: Second Statue"] = {
262295,
},
["Credit: Third Statue"] = {
262296,
},
["Crogg de bât"] = {
262297,
},
["Cosmetic - Alpha State 75% (Allow While Dead)"] = {
262298,
},
["Credit: First Statue Totem"] = {
262299,
},
["Credit: Second Statue Totem"] = {
262300,
},
["Credit: Third Statue Totem"] = {
262301,
},
["Cosmetic - Explode, then Burn (Small)"] = {
262302,
},
["Credit - Flask of Viscous Mojo"] = {
262306,
},
["Téléportation à l’avant-poste des Chercheurs"] = {
262312,
293678,
},
["Miasme malodorant"] = {
262313,
274408,
274409,
},
["Paroxysme putride"] = {
262314,
274417,
},
["Lames crasseuses"] = {
262316,
262326,
277223,
277224,
},
["Introduction de plume de raptor céleste"] = {
262320,
},
["Introduction de peau de daim"] = {
262321,
},
["Ritual  Fetish Credit One"] = {
262322,
},
["Ritual  Fetish Credit Two"] = {
262323,
},
["Invocateur de tempête à temps partiel"] = {
262324,
},
["Ritual  Fetish Credit Three"] = {
262325,
},
["Talanji Credit"] = {
262328,
},
["Dissipation de la tempête"] = {
262329,
},
["Heaume de Baine"] = {
262331,
},
["Traque sanglante"] = {
262336,
262343,
},
["Dernière question - Battre le fer tant qu’il est chaud"] = {
262344,
},
["Impulsion statique"] = {
262347,
300494,
434604,
434611,
434612,
},
["Explosion de mine"] = {
262348,
269560,
275096,
278944,
279826,
306209,
313667,
390578,
463740,
470687,
},
["Totem corrupteur"] = {
262351,
},
["Saut en parachute - Zone inaccessible - Marqueur de déclenchement"] = {
262358,
},
["No Falling Damage"] = {
262359,
},
["Essence attirante"] = {
262364,
},
["Chercher des cosses mûres"] = {
262368,
},
["Consommer la corruption"] = {
262370,
},
["Mine Detection - Fixating"] = {
262372,
275097,
},
["Invocation de fragments de pilier"] = {
262373,
},
["Projectile de fragments de pilier"] = {
262374,
},
["Conduire le démolisseur"] = {
262376,
265117,
},
["Frénésie fétide"] = {
262378,
},
["Mine Detection - Emerge"] = {
262380,
},
["Disparition de fragments"] = {
262381,
},
["Déploiement de mine rampante"] = {
262382,
262383,
262384,
},
["Recul provoqué par l’azérite"] = {
262385,
},
["Festin morbide"] = {
262390,
262393,
262411,
},
["Canalisation de l’ombre V2"] = {
262394,
286727,
},
["Give Ashton Potion Credit"] = {
262403,
},
["Regard perturbateur"] = {
262407,
262408,
},
["Bouclier d’énergie"] = {
262412,
466299,
1236134,
1236278,
1236993,
1241241,
},
["Thumper Thump - Small Add"] = {
262415,
},
["Porte une planche"] = {
262418,
459928,
},
["Marteleur terrestre"] = {
262420,
},
["Porte des bûches"] = {
262422,
},
["Cosmetic - Spellcast (With Target)"] = {
262427,
},
["Cosmetic - MountSpecial (With Target)"] = {
262428,
},
["Rayon d’hydromel"] = {
262429,
267465,
},
["Réacteur de saut"] = {
262430,
262435,
262436,
},
["Ensemble : grande tenue de souffrance mentale"] = {
262431,
},
["Ensemble : armure de la toundra ombrageuse"] = {
262432,
},
["Ensemble : atours de sentinelle cramoisie"] = {
262433,
},
["Ensemble : armure de plaques d’aurépine"] = {
262434,
},
["JKL - Overwrite test"] = {
262437,
},
["Langue (shalassien)"] = {
262439,
},
["Bateaux bus zandalari"] = {
262441,
},
["Le bureau du maître de poste"] = {
262442,
},
["Martèlement de marteleur"] = {
262444,
},
["Transport de boules puantes"] = {
262445,
},
["Chaudron vaudou"] = {
262446,
},
["Voodoo Cauldron Kill Credit"] = {
262447,
},
["Cercle de visée"] = {
262448,
},
["Disparition de Rastakhan"] = {
262450,
262598,
},
["Déclencheur de zone de Rastakhan"] = {
262451,
262599,
},
["Langue (thalassien - Alliance)"] = {
262454,
},
["Thumper Thump - Despawn Bunny"] = {
262455,
},
["Son d’avion larguant des fournitures aériennes"] = {
262457,
},
["Big Hunter Mon Wrap Up"] = {
262459,
262460,
},
["Aura de Rastakhan"] = {
262461,
},
["Annulation de l’aura de Rastakhan"] = {
262462,
},
["LANCE-FLAAAAMMES"] = {
262463,
262471,
},
["Bombe à fragmentation X-ploz"] = {
262464,
262469,
262470,
},
["Annihilateur de bestioles"] = {
262465,
269305,
},
["Fortin portable des Routiers"] = {
262467,
262578,
262585,
},
["Invocation d’un petit ver"] = {
262468,
},
["Apparition d’un ver"] = {
262474,
262475,
},
["Destination… la Perle-maudite"] = {
262476,
278239,
},
["Destination… la Mugambala"] = {
262477,
278394,
},
["Bunny Dust Cosmetic"] = {
262478,
},
["Valider la Perle-maudite"] = {
262479,
},
["Valider le Rastari"] = {
262480,
},
["Départ du Rastari"] = {
262481,
},
["Départ de la Perle-maudite"] = {
262482,
},
["Regard de Jarkadiax"] = {
262492,
262549,
},
["Cosmetic - Stink Bomb 30 sec (RMV)"] = {
262495,
},
["Armure sacrée de Sur’jan"] = {
262496,
},
["Dague rituelle de Sur’jan"] = {
262498,
262519,
},
["Rugissement cacophonique"] = {
262503,
335250,
382954,
},
["Azerite Captured - Alliance Cosmetic FX"] = {
262508,
},
["Crève-cœur d’azérite"] = {
262510,
262513,
262515,
262516,
281534,
},
["Azerite Captured - Horde Cosmetic FX"] = {
262512,
},
["Guetteur expérimenté"] = {
262518,
},
["Ping d’un habitant des bas quartiers"] = {
262520,
},
["Éjecteur d’explosifs automatique"] = {
262523,
},
["Éjection d’explosifs"] = {
262524,
296959,
296973,
},
["Invocation d’un habitant des bas quartiers"] = {
262527,
},
["[NOT USED] AI Cast - Summon Gonk Vehicle - In Lair of Gonk"] = {
262528,
},
["[NOT USED] Accompany Gonk"] = {
262529,
262842,
},
["Lancer l’épervier"] = {
262530,
262553,
263339,
263340,
263355,
},
["Tenir l’épervier"] = {
262531,
262532,
262626,
263337,
263342,
},
["_JKL - Revert Test"] = {
262533,
},
["Trou noir explosif"] = {
262534,
262535,
262536,
262601,
},
["Invoquer l’épervier"] = {
262550,
},
["Forme d’ankylodon"] = {
262551,
},
["Forme de sabre-d’ivoire"] = {
262552,
287362,
},
["Invocation de Rastakhan"] = {
262555,
274243,
279795,
279796,
279808,
},
["Purger la corruption"] = {
262558,
269373,
269406,
},
["Posture provocatrice"] = {
262560,
},
["Départ de Gral"] = {
262562,
},
["Suspension sur bulles"] = {
262566,
},
["Chapeau du marchand troll"] = {
262567,
262583,
},
["Cache mortelle : Invocation de Crochet"] = {
262570,
262651,
262704,
},
["Invocation de Bailey"] = {
262572,
},
["Annuler corde"] = {
262576,
453125,
},
["Lancer le lapin"] = {
262579,
262584,
262586,
},
["Début du duel !"] = {
262581,
262754,
},
["Canal de guérison d’esprit - Rivage Bouillonnant"] = {
262582,
},
["Quitter le fortin portable des Routiers"] = {
262587,
},
["Épanouissement"] = {
262590,
262785,
373628,
1261079,
1261171,
},
["Mordre le brutosaure de la caravane"] = {
262592,
},
["Lièvre suspendu"] = {
262595,
},
["Ping Units 03"] = {
262596,
},
["Armure fracassée"] = {
262600,
},
["Tient l’espar supérieur"] = {
262602,
},
["Annuler l’aura de duel"] = {
262603,
},
["Rayon de Zephyrium"] = {
262607,
262616,
},
["Éteint…"] = {
262609,
},
["Bombe de naphte"] = {
262611,
262615,
},
["Bouclier de croisé"] = {
262617,
},
["Zéphyr explosif"] = {
262619,
262621,
},
["Maintien de l’invocation : Mankrik"] = {
262620,
},
["Annuler l’invocation : Mankrik"] = {
262623,
},
["Esprits élémentaires"] = {
262624,
262629,
262717,
},
["Fiole d’acide"] = {
262625,
284273,
},
["Invocation du « Jumeau »"] = {
262633,
},
["Boire la potion de soins"] = {
262635,
320229,
326087,
415444,
},
["Épilogue de Silithus pour l’Alliance"] = {
262638,
},
["Épilogue de Silithus pour la Horde"] = {
262640,
},
["Éjecter le passager"] = {
262643,
},
["Initialisation du duel initial"] = {
262645,
},
["Voler le chapeau du marchand"] = {
262646,
},
["Bubble Visual"] = {
262650,
},
["Cache mortelle : Disparition de Crochet"] = {
262654,
},
["Forme de pterreurdactyle"] = {
262657,
265524,
},
["The Great Hat Robbery Wrap Up"] = {
262659,
262660,
},
["Invocation de Hank"] = {
262662,
262864,
},
["Repoussé"] = {
262664,
262726,
},
["Burning Adrenaline"] = {
262666,
},
["Beuglement"] = {
262668,
274299,
466716,
},
["Invocation de Barric"] = {
262672,
},
["Coup de semonce"] = {
262673,
262674,
262677,
262678,
278540,
},
["Montée d’adrénaline"] = {
262681,
262686,
262690,
262692,
262699,
262700,
304005,
304006,
304007,
304008,
304009,
304010,
304011,
304012,
444020,
},
["Tourment psychique"] = {
262682,
262685,
262693,
},
["Coup téméraire"] = {
262684,
},
["Robot-boum 9000"] = {
262688,
262702,
},
["Coup final"] = {
262695,
262853,
472293,
472294,
},
["IGC - Suppress Transform Test"] = {
262698,
},
["Hank est proche"] = {
262705,
},
["Barric est proche"] = {
262706,
},
["Leurre de désengagement de Dina"] = {
262707,
},
["Cache mortelle : Invocation de Line"] = {
262709,
262710,
},
["[NOT USED] Summon Gonk"] = {
262711,
},
["Go Fishin' Credit"] = {
262712,
},
["Ormhun Captured - Cosmetic Aura"] = {
262715,
},
["Invocation d’un petit de Gonk"] = {
262716,
262718,
},
["Assaut de ténèbres"] = {
262719,
277468,
277523,
},
["Ping de duelliste"] = {
262720,
},
["Anvil Captured - Cosmetic Aura"] = {
262721,
},
["Enchaînement statique de Zephyrium"] = {
262722,
262725,
},
["Cache mortelle : Disparition de Line"] = {
262724,
275262,
},
["Se souvient"] = {
262729,
262730,
283185,
283803,
},
["Détection de Huran"] = {
262731,
},
["Kill Credit: Vajera the Huntress"] = {
262734,
},
["Cosmetic - Sleep - Lower Body Anim Kit - Breakable"] = {
262738,
},
["Réparer le démolisseur"] = {
262740,
262747,
},
["[NOT USED] Summon Blessed Hatchling 1"] = {
262741,
},
["[NOT USED] Summon Blessed Hatchling 2"] = {
262742,
},
["[NOT USED] Summon Blessed Hatchling 3"] = {
262743,
},
["Kill Credit: Place Egg"] = {
262745,
262795,
},
["[NOT USED] Raptors Defend Zajera"] = {
262746,
},
["Grande clé à molette"] = {
262753,
262781,
285196,
285197,
},
["Generic - Heart over Head Cast"] = {
262755,
},
["Pas d’expérience"] = {
262759,
292242,
},
["Casque de mineur"] = {
262763,
},
["Cancel Aura - Pterrordax Hatchling"] = {
262765,
262821,
},
["Ramasser"] = {
262767,
262820,
268782,
312244,
312290,
312291,
312292,
312293,
312294,
312295,
312296,
312297,
312298,
312299,
312300,
312301,
312302,
312303,
312304,
312305,
312306,
312307,
312308,
338268,
342833,
343139,
346732,
349292,
356345,
356349,
356350,
365920,
365938,
365945,
370480,
377924,
383927,
384768,
386739,
386777,
386974,
387177,
387435,
387794,
388711,
405056,
405471,
405911,
405947,
411996,
439016,
439017,
468174,
1217707,
1217820,
1240806,
1253756,
1265623,
1286986,
1290975,
},
["Alerter les habitants"] = {
262768,
},
["Ping de jeune pterreurdactyle"] = {
262770,
},
["Asservissement d’esclaves de guerre trolls de sang"] = {
262776,
},
["Déséquilibré !"] = {
262777,
},
["Ping dernière place"] = {
262778,
},
["S’équiper du fusil"] = {
262784,
1220876,
},
["[NOT USED] Ping Gonk - Time To Rampage"] = {
262786,
},
["Mountain of Fish Created Credit"] = {
262787,
},
["Tête de bulle d’eau"] = {
262790,
},
["Métamorphose en cours"] = {
262793,
},
["Ormhun choisi"] = {
262796,
},
["Gonk Buff + Vehicle Area Trigger"] = {
262797,
},
["Enclume choisie"] = {
262798,
},
["Globule sangsue"] = {
262804,
262811,
262908,
262937,
262940,
268884,
},
["Repoussement de Gonk"] = {
262805,
},
["Acolyte Mali"] = {
262806,
262807,
},
["Solitaire : retourner au nid"] = {
262808,
},
["Invocation d’Hareth"] = {
262812,
},
["Kill Credit: Invading Headhunter"] = {
262813,
},
["Invocation de Barry"] = {
262814,
},
["Invocation de Saraleigh"] = {
262815,
},
["Nourrir le dino"] = {
262816,
266016,
266089,
},
["Invocation de Gave-Poisson"] = {
262817,
},
["Détection d’invisibilité - quête générique - 1"] = {
262822,
},
["Ping de garde"] = {
262826,
262830,
},
["Pluie de poissons"] = {
262827,
262828,
},
["Ping de duelliste pour l’affrontement final"] = {
262829,
},
["Mankrik observe Pooka"] = {
262831,
},
["Le chapeau ou la vie ! - Abandon"] = {
262832,
},
["Secourir Pa’ku"] = {
262834,
},
["Déclenchement du voyage de Mankrik"] = {
262836,
},
["[NOT USED] Ping Gonk - Boss is Dead"] = {
262843,
},
["General Trigger to Rain of Fish"] = {
262844,
},
["Invocation de Tome-nade"] = {
262855,
},
["Ordre : tourbillon"] = {
262857,
262873,
262874,
267072,
},
["Alliance Wins Point FX"] = {
262858,
311051,
},
["Horde Wins Point FX"] = {
262859,
311040,
},
["Châtiment amélioré"] = {
262861,
},
["Nourriture et boisson en main"] = {
262862,
},
["Update Phases On Expire"] = {
262867,
},
["Apparition de colosse"] = {
262868,
262870,
},
["Micro-entaille"] = {
262875,
},
["Kill Credit Delay"] = {
262877,
262882,
387268,
},
["Lancé de ligne"] = {
262883,
275232,
275733,
275735,
275749,
},
["Peau démonique"] = {
262885,
},
["Attaque décisive"] = {
262887,
262909,
275235,
},
["Lancer de plume"] = {
262890,
},
["Anvil Chosen - Quest Complete"] = {
262891,
},
["Anvil Chosen - Clear Quest"] = {
262893,
},
["Lancer de papier"] = {
262894,
},
["Cache mortelle : Invocation de Plomb"] = {
262895,
262914,
},
["Prêt à sauter"] = {
262896,
},
["Mph"] = {
262897,
262913,
},
["Cache mortelle : Disparition de Plomb"] = {
262899,
278774,
},
["Mph Mph"] = {
262900,
262901,
},
["Maudite"] = {
262912,
},
["Ping du gardien du rucher à la mort"] = {
262915,
},
["Jani Cache 04 - Wrap Up 01"] = {
262922,
},
["No Movement Spell Aura"] = {
262923,
},
["Ping d’Ancel lors de la découverte de la ferme"] = {
262927,
},
["Porte des rochers"] = {
262928,
263662,
267664,
},
["Écailles régénératrices"] = {
262929,
},
["Jani Cache 05 - Wrap Up 01"] = {
262936,
},
["Traquenard toxique"] = {
262938,
262939,
},
["Ordures toxiques"] = {
262941,
262942,
},
["No Arc Blade Spell Aura"] = {
262943,
},
["Coup sourd"] = {
262944,
},
["Appel de la marée"] = {
262945,
262953,
262957,
262959,
},
["Synthèse d’objet légendaire"] = {
262946,
},
["Injection d’azérite"] = {
262947,
},
["Phase Shift - Shrine of Shadra - Clean Up"] = {
262949,
},
["Phase de Yazma"] = {
262950,
},
["Râle d’agonie de Shadra"] = {
262951,
262952,
},
["Baiser aile-de-bile"] = {
262960,
},
["Étourdi."] = {
262964,
},
["Âme disjointe"] = {
262966,
267196,
267622,
278275,
337687,
367769,
},
["Cosmetic - Explosive Timer"] = {
262967,
},
["Cosmetic - Dynamite Fuse"] = {
262969,
},
["Jani Cache 02 - Wrap Up 01"] = {
262975,
266170,
},
["Barrière de sang"] = {
262980,
269185,
269281,
322759,
322766,
322773,
323482,
329840,
329849,
329852,
373724,
},
["Jani Cache 03 - Wrap Up 01"] = {
262982,
266199,
},
["Invocation d’une encyclopédie hostile"] = {
262985,
},
["Invocation d’un grimoire animé"] = {
262986,
},
["Cosmetic - Grilling"] = {
262988,
},
["Dynamite imprégnée d’azérite"] = {
262990,
263796,
},
["Torche ardente"] = {
262991,
262992,
268808,
280141,
},
["Tourbillon de pages"] = {
262994,
},
["Animated Spellbook - Totem - Aura"] = {
262996,
},
["Don des grands fonds"] = {
262997,
303587,
},
["Ping Ancel on Gluttonous Slime"] = {
263001,
},
["Forge classique"] = {
263004,
},
["Forge de l’Outreterre"] = {
263005,
264436,
264437,
},
["Forge du Norfendre"] = {
263006,
264438,
264439,
},
["Forge de Cataclysm"] = {
263007,
264440,
264441,
},
["Forge de Pandarie"] = {
263008,
264442,
264443,
},
["Forge de Legion"] = {
263010,
264446,
264447,
},
["Listen to Ashton Credit"] = {
263011,
},
["Tell Baby Torga to Despawn (DNT)"] = {
263012,
},
["Holding Baby Torga (DNT)"] = {
263013,
289936,
},
["Porter une pièce"] = {
263014,
},
["Training Dummy - Darkspear Troll Mask 01"] = {
263015,
},
["Training Dummy - Darkspear Troll Mask 02"] = {
263016,
},
["Training Dummy - Darkspear Troll Mask 03"] = {
263017,
},
["Ingéniosité de prisonnier"] = {
263022,
},
["Animated Spellbook - Whirlwind - Area Trigger"] = {
263023,
},
["Retirer Porter une pièce"] = {
263024,
},
["Taking the Loa Road Wrap Up"] = {
263025,
263026,
},
["Regard funeste"] = {
263027,
312118,
},
["Sarah Buff Test"] = {
263028,
},
["Cancel Sweeper Aura"] = {
263031,
},
["Conversation : retrait du premier tas de terre"] = {
263034,
},
["Cosmetic - MountSpecial (With AOE Target)"] = {
263035,
},
["Ruche pépiflore brisée"] = {
263036,
},
["Nourrir le flagelle-sang"] = {
263042,
},
["Suppression des boules puantes"] = {
263050,
},
["Void Summon (DNT)"] = {
263051,
},
["Void Dissolve Out W/ Special Script to make invis (DNT)"] = {
263054,
},
["Cosmetic - Plant in Mouth"] = {
263057,
},
["Totem de courroux explosif"] = {
263067,
263083,
},
["Cosmetic Teleport"] = {
263071,
263072,
},
["Void Pull (DNT)"] = {
263075,
},
["Porte un bouclier"] = {
263076,
},
["Esclave mental"] = {
263077,
277498,
},
["Cosmetic Spirit Channel"] = {
263078,
263079,
263081,
263121,
},
["Toxine de flagellant"] = {
263080,
389033,
425528,
},
["Cosmetic Boss Channel"] = {
263082,
},
["Canalisation de Rayon de feu"] = {
263084,
},
["Expérience alchimique"] = {
263086,
264309,
},
["Manipulateur des Titans"] = {
263088,
},
["Porte une botte"] = {
263090,
},
["Sans bottes"] = {
263097,
},
["Create Scene"] = {
263099,
263101,
345167,
345177,
},
["Chalumeau"] = {
263103,
263105,
466906,
466907,
},
["Voler les bottes de Nesingwary"] = {
263104,
},
["Grimoire de l’Autre côté"] = {
263111,
},
["Porter des parchemins"] = {
263118,
310753,
328845,
},
["Cosmetic - Unarmed Drumming - Breakable"] = {
263119,
},
["Lance de chasseur"] = {
263120,
},
["Jet de lance furie-des-sables"] = {
263122,
},
["Appeler le tentacule"] = {
263123,
263124,
},
["Déferlante ténébreuse"] = {
263127,
265451,
265452,
265454,
265530,
265558,
265559,
265560,
267350,
268916,
271030,
271032,
271035,
274730,
275084,
275925,
297822,
297872,
297875,
297880,
306765,
306766,
306767,
},
["[NOT USED] Summon Rhan'ka"] = {
263130,
},
["Hezrel's mount ride (DNT)"] = {
263133,
267567,
},
["Maîtrise : Engagement spirituel"] = {
263135,
459722,
459726,
},
["Banane géante (main droite)"] = {
263136,
},
["Zulsan's Skull (Head)"] = {
263137,
},
["Hezrel Slam Onto Ground (DNT)"] = {
263147,
},
["Libérer l’esprit empêtré"] = {
263158,
},
["Totem de pierre-pointe"] = {
263173,
263174,
},
["Chasseur balèze - Abandon"] = {
263175,
},
["Pierre-pointe"] = {
263180,
263185,
263189,
},
["Porte une pierre"] = {
263184,
263203,
298319,
409788,
},
["Flanker's Advantage [NYI]"] = {
263186,
},
["Enter Briarback Kraul Credit"] = {
263192,
},
["Rafale minante"] = {
263199,
263211,
},
["Javelot de pierre"] = {
263202,
271579,
1215934,
1215943,
1253037,
},
["Éveil spirituel"] = {
263204,
392051,
392066,
1270375,
},
["Entrée refusée"] = {
263205,
1216693,
},
["Fléchette paralysante"] = {
263206,
277356,
},
["[NOT USED] Ping Rhan'ka Guardian"] = {
263210,
263273,
},
["Ride Goblin Pummeler (DNT)"] = {
263213,
},
["Ordonner l’explosion"] = {
263214,
264648,
},
["Bouclier tectonique"] = {
263215,
387337,
389779,
390979,
},
["Prison de la pièce maudite"] = {
263219,
},
["Marque du Dieu du sang"] = {
263224,
},
["Sanie"] = {
263225,
263227,
263334,
269301,
269303,
300965,
},
["Ruche d’aiguillon des sables brisée"] = {
263232,
},
["Arc tranchant"] = {
263234,
},
["Parchemin flottant"] = {
263241,
},
["Introduction de souvenir personnel"] = {
263251,
},
["Lancement du scénario L’extraction de Hurlevent"] = {
263252,
342623,
},
["Conduction"] = {
263256,
263371,
263374,
},
["Crachat de schiste"] = {
263262,
},
["Défensive"] = {
263272,
1235022,
},
["Couverture"] = {
263275,
263276,
263278,
266213,
267048,
267144,
272144,
272564,
},
["Drust King's Shadow kill credit"] = {
263279,
},
["Cosmetic - Cower Breakable"] = {
263280,
},
["Pouvoir du sang"] = {
263284,
},
["Explosion de phénix"] = {
263285,
264404,
},
["Invocation de bête maccarbre"] = {
263293,
263294,
263299,
},
["Order Blast (DNT)"] = {
263301,
263306,
264650,
284391,
288100,
289154,
289158,
338000,
},
["Quitter le M.E.C.H."] = {
263302,
},
["Quitter le méca"] = {
263303,
264649,
264744,
},
["Conversation : histoire du désert"] = {
263305,
},
["Bavardage assommant"] = {
263307,
},
["Credit - Cage Opened"] = {
263308,
},
["Lancer l’évènement - Rhan’ka surgit de sa cachette"] = {
263311,
},
["Chevaucher l’aigle"] = {
263312,
273183,
1258004,
},
["Masse ondulante"] = {
263320,
263321,
263326,
271953,
},
["Dire aux donneurs de quêtes du sud de la forêt de se déplacer"] = {
263322,
},
["Miel fracassé"] = {
263324,
},
["Conversation : temple repéré"] = {
263327,
},
["Libérer Sam Robinson"] = {
263329,
},
["Invocation de déluge empêtré"] = {
263331,
},
["Royaume de la mort - apparition"] = {
263332,
},
["Fauconnerie"] = {
263343,
},
["Déflagration violente"] = {
263345,
365680,
365681,
365682,
369184,
369268,
},
["Vide sombre"] = {
263346,
391450,
},
["Alarm Bot Location Ping location"] = {
263348,
},
["Malédiction de sorcière"] = {
263352,
},
["Tire…"] = {
263353,
428101,
428123,
},
["Faire signe aux canons"] = {
263356,
},
["Cercle des Éléments"] = {
263357,
275109,
},
["Visuel de chaleur"] = {
263359,
},
["Déclencheur général 3 pour la cible actuelle"] = {
263363,
},
["Déclencheur général 6 pour la cible actuelle"] = {
263364,
},
["Lancer l’évènement - Apparition d’esprits"] = {
263366,
},
["Régurgitation ignoble"] = {
263367,
263380,
263384,
},
["Ressource"] = {
263369,
1284946,
},
["Fait une pause"] = {
263370,
},
["Matrice de puissance"] = {
263372,
263418,
263420,
263426,
263433,
274174,
274559,
274566,
},
["Dépôt de la matrice"] = {
263373,
},
["Astiquage debout (peut être interrompu) 01"] = {
263379,
},
["Impulsion d’alarme de robot d’alarme"] = {
263381,
266996,
},
["Kill Credit: Padlock"] = {
263382,
},
["Téléportation : prison"] = {
263386,
269934,
},
["Ruée arquée"] = {
263389,
263391,
263424,
263425,
263432,
263751,
274322,
274342,
},
["Canalisation de l’eau"] = {
263390,
269328,
269329,
269330,
269346,
269386,
271314,
277994,
287914,
299063,
},
["Kill Credit: Gate"] = {
263392,
},
["Lancer de corne"] = {
263398,
},
["Poursuivre la lecture"] = {
263400,
},
["Bâton de feu"] = {
263401,
267517,
},
["Credit - Cannon Fired"] = {
263402,
},
["Impact du bâton de feu"] = {
263403,
},
["En attente"] = {
263404,
263924,
286129,
289603,
299579,
299582,
299675,
302680,
308559,
310814,
310843,
310844,
312032,
312033,
312035,
410543,
418803,
431816,
442811,
446913,
446915,
449822,
449832,
449913,
451458,
1220847,
1252862,
},
["Cocon gélatineux - Périmé"] = {
263407,
},
["Cosmetic - Hold Mug Kul Tiras Tankard"] = {
263410,
369877,
},
["Pierre ocre"] = {
263411,
},
["Lancer la matrice de puissance"] = {
263416,
},
["Riposte du personnage-joueur à la nuée de sauterelles"] = {
263422,
},
["Mâchoire impitoyable"] = {
263423,
},
["Générer des sauterelles"] = {
263428,
263430,
263431,
},
["Cosmetic - Drink Bamboo Mug"] = {
263434,
},
["Physiologie lacunaire"] = {
263436,
273214,
},
["Cosmetic - Eat Sethrak Kebab (Worm)"] = {
263438,
},
["En proie aux flammes"] = {
263439,
},
["Noyau électrique"] = {
263445,
263448,
},
["Ping mannequin"] = {
263451,
},
["Cosmetic - WAHang01 Breakable - With Dead"] = {
263460,
},
["Chain Beam + Shackles"] = {
263464,
},
["Sort de quête"] = {
263465,
},
["Grant Wrex Found Credit"] = {
263466,
},
["Âme sacrifiée"] = {
263469,
},
["Invocation de Wrex"] = {
263470,
},
["Water Shield (DNT)"] = {
263479,
},
["Invocation de créature"] = {
263480,
263486,
},
["Explosion de réorigination"] = {
263482,
263503,
263504,
267761,
269439,
273251,
281444,
},
["Invocation de bestiole (lapin)"] = {
263488,
},
["Invocation de monstre (gelée à miel)"] = {
263490,
},
["Mod Scale -60%"] = {
263498,
},
["Activation du conduit"] = {
263499,
},
["Visuel du puits d’ombre"] = {
263500,
},
["Collecte des informations"] = {
263505,
},
["Courbe-vague"] = {
263509,
},
["6FX Small Fire Purple (Base)"] = {
263515,
},
["Screen Shake + Knockdown"] = {
263516,
},
["Kill Credit + Update Interactions"] = {
263517,
},
["Interaction avec les canalisations"] = {
263522,
263523,
263524,
},
["La cité d’or"] = {
263525,
263526,
},
["Curve Ball (DNT)"] = {
263528,
},
["Obus parabolique"] = {
263529,
},
["Bot AI Follow Advert"] = {
263532,
305743,
306160,
307245,
},
["Charge véloce"] = {
263533,
},
["Courant galvanisant"] = {
263534,
263541,
269641,
269642,
},
["Collecte de l’encre"] = {
263538,
263543,
},
["Forme d’eau"] = {
263545,
},
["Entraînement de navrecorne - Spectateurs du parcours"] = {
263547,
},
["Prise de collecte de l’encre"] = {
263548,
},
["Invocation d’une mascotte masque vaudou"] = {
263549,
},
["Mod Scale -75%"] = {
263551,
},
["Disparition de méduse"] = {
263559,
},
["Palefroi rapide"] = {
263560,
},
["Peut être attiré"] = {
263568,
},
["Impossible à tuer"] = {
263570,
263572,
},
["Porte un panneau"] = {
263582,
},
["Prendre la nourriture"] = {
263584,
420252,
420315,
},
["Ruée broyeuse"] = {
263588,
270823,
},
["Nourriture pourrie"] = {
263592,
268287,
356482,
359222,
},
["Balayage maudit"] = {
263596,
},
["Mesures désespérées"] = {
263601,
281390,
300088,
458718,
},
["Maléfice écrasant"] = {
263604,
},
["Embuscade !"] = {
263608,
322055,
322056,
322058,
322059,
332414,
332416,
332417,
1272296,
},
["Invocation d’un kodo de guerre"] = {
263609,
},
["Anim Override"] = {
263611,
263612,
342429,
360249,
360250,
376629,
},
["Prérogative du roi"] = {
263613,
263615,
},
["Conversation : Raal et Loti"] = {
263614,
263625,
},
["Méchant loup"] = {
263616,
263618,
263620,
},
["Restauration de gemme de mandeciel"] = {
263619,
267376,
},
["Cendres de Theramore"] = {
263623,
},
["Mort du masque"] = {
263624,
},
["Regard de glace"] = {
263626,
},
["Update Phase Shift and Zone Aura"] = {
263631,
344473,
},
["Avatar du désert"] = {
263633,
263851,
},
["Lâcher la nourriture"] = {
263634,
},
["Corde à linge"] = {
263635,
263636,
263637,
},
["General Defensive Passive - Cloth"] = {
263643,
281832,
288257,
290092,
},
["General Defensive Passive - Plate"] = {
263644,
281825,
288261,
290476,
290533,
},
["Supprimer la nourriture pourrie"] = {
263645,
},
["Malédiction de sorcière : triton"] = {
263652,
},
["Sang frémissant"] = {
263657,
263659,
263667,
263669,
263688,
265385,
277155,
},
["Kill Credit: Gem Collected"] = {
263663,
},
["Bénédiction de sorcière : excellence"] = {
263664,
264815,
},
["Create Totem + Kill Credit"] = {
263666,
},
["Ventilateur"] = {
263673,
},
["Tablette de Sulphis #1"] = {
263674,
},
["Nutriments"] = {
263675,
},
["Tablette de Sulphis #2"] = {
263676,
},
["Tablette de Sulphis #3"] = {
263677,
},
["Tablette de Sulphis #4"] = {
263678,
},
["Tablette de Sulphis"] = {
263680,
},
["Plantes médicinales"] = {
263681,
1294511,
},
["Clear Quests"] = {
263683,
},
["Modèle alpha de lancement de banane"] = {
263684,
},
["Poison asphyxiant"] = {
263685,
},
["Maladie terrassante"] = {
263690,
},
["Science de gorille"] = {
263696,
263699,
263702,
},
["Create Whistle + Kill Credit"] = {
263697,
},
["Navrecorne zandalari"] = {
263707,
},
["Bénédiction de sorcière : robustesse"] = {
263708,
264811,
},
["Quitter les canaux"] = {
263709,
},
["Annulation de Parchemin du destin"] = {
263710,
},
["Malédiction de sorcière : ébriété"] = {
263721,
264812,
},
["Summon Enraged Water Elemental (DNT)"] = {
263730,
},
["Summon Tortollan Monster  (DNT)"] = {
263733,
},
["Poke Tortollan Summoner (DNT)"] = {
263734,
},
["Panache de fumée"] = {
263744,
},
["Cancel Check if all quests are accepted (DNT)"] = {
263747,
263749,
},
["Apparition de projectile"] = {
263748,
263755,
311348,
311349,
},
["Barrière de Talanji"] = {
263750,
},
["Apparition de monstre"] = {
263753,
},
["Invocation de maître Ashton"] = {
263760,
},
["Fléchette d’inoculation"] = {
263762,
},
["Invocation de l’apprenti Marten Webb"] = {
263767,
},
["Rotating Ring"] = {
263769,
},
["Tête de l’arène"] = {
263770,
},
["Tient une caisse"] = {
263771,
299356,
407149,
},
["Présence intimidante"] = {
263781,
288641,
288642,
288644,
288653,
288654,
310392,
},
["AI Cast - Sethrak Cannon"] = {
263782,
},
["General Defensive Passive - Mail"] = {
263784,
281829,
284216,
290393,
295529,
},
["Rugissement inquiétant"] = {
263789,
},
["Allonge ancestrale"] = {
263790,
382732,
},
["Brûlure de foudre"] = {
263792,
},
["Honey Bear Vignette Chest Credit"] = {
263793,
},
["Œil de la tempête"] = {
263795,
372963,
387620,
404584,
1235836,
1235840,
1239315,
},
["Control Demolisher Kill Credit"] = {
263798,
},
["Festin-de-Sang"] = {
263801,
},
["Death Realm Phase In"] = {
263802,
},
["Create Dart + Kill Credit"] = {
263810,
264406,
},
["Cataplasme médicinal"] = {
263811,
},
["Tempête de flèches"] = {
263814,
},
["Réduction de perte de durabilité"] = {
263815,
},
["Plus de tête"] = {
263816,
},
["Ailes vigoureuses"] = {
263818,
},
["Invocation de triklomoteur de guerre"] = {
263820,
},
["Stupéfaction"] = {
263822,
307769,
329508,
465696,
1225131,
1225842,
1254937,
1254938,
1301391,
},
["Explosion boursouflée"] = {
263824,
},
["AI Cast - Sethrak Banner (DNT)"] = {
263825,
},
["Brûler la bannière de guerre"] = {
263827,
},
["Dorp - Visual Passive"] = {
263828,
},
["Azerite  Beam Channel"] = {
263830,
},
["Bénédiction de sorcière : rage"] = {
263831,
264814,
},
["Bénédiction de sorcière : ardeur supplémentaire"] = {
263833,
264813,
},
["Apparition de nécrorateur"] = {
263835,
},
["Morsure furieuse"] = {
263840,
303183,
},
["Credit - Journal Read"] = {
263842,
263849,
},
["General Defensive Passive - Leather"] = {
263843,
281831,
288254,
288259,
288260,
290270,
},
["Piège au sol de serviteur maccarbre"] = {
263844,
},
["AI Cast - Sethrak Supplies (DNT)"] = {
263847,
},
["Piqûre toxique"] = {
263858,
},
["Bouclier en écailles"] = {
263865,
},
["Peau d’obsidienne"] = {
263867,
306005,
306070,
314803,
314907,
315198,
316651,
},
["Hirsute"] = {
263869,
},
["Volonté de la reine"] = {
263872,
},
["AI Cast - Krolusk Feed"] = {
263875,
},
["Collecting NOT USED"] = {
263876,
},
["Fourberie de dragon"] = {
263887,
},
["Rossée frénétique"] = {
263889,
263893,
293052,
},
["Nettoyage de l’infection"] = {
263895,
},
["Marmotte"] = {
263897,
},
["Cancel Holding Down (DNT)"] = {
263898,
},
["Éraflure dentelée"] = {
263899,
},
["Rapidité du serpent"] = {
263904,
},
["Enchaînement marquant"] = {
263905,
},
["Terreur du kraal"] = {
263906,
},
["Cosmetic - ChannelCastDirected Breakable"] = {
263907,
},
["Lame couverte d’azérite"] = {
263909,
263919,
},
["Kill Credit - Writings"] = {
263913,
},
["Rafale de plumes"] = {
263916,
},
["Blight Visual 1"] = {
263918,
},
["Gruff"] = {
263920,
263921,
},
["Piège de serviteur maccarbre en attente"] = {
263923,
},
["Fourrure épaisse"] = {
263926,
263934,
},
["Poigne maudite"] = {
263928,
},
["Racines barbelées"] = {
263929,
263930,
263931,
263932,
},
["Send Event: Stage Complete"] = {
263935,
263936,
},
["Dos-argenté"] = {
263938,
263939,
},
["Eaux vivantes"] = {
263944,
},
["Invocation de bûcheron entoilé"] = {
263955,
},
["Énergies instables"] = {
263956,
},
["Hadotoxine"] = {
263957,
},
["Salve d’âmes"] = {
263959,
335783,
},
["Bougies de protection"] = {
263961,
264027,
},
["Protection résonnante"] = {
263962,
269279,
270568,
339324,
387804,
},
["Healing Zalu'To (DNT)"] = {
263967,
},
["Zalu'To Injured (DNT)"] = {
263969,
},
["Invocation d’O’no"] = {
263973,
},
["Disparition d’O’no"] = {
263974,
},
["Latent Fire Power (DNT)"] = {
263976,
},
["Renforcé par l’azérite"] = {
263978,
270813,
271993,
275765,
295050,
296706,
298725,
298732,
302866,
},
["Coalescence"] = {
263980,
313019,
334970,
334984,
393995,
450529,
452058,
452168,
469101,
1241414,
1257987,
1277686,
1283267,
1292919,
1292922,
},
["Vague venimeuse"] = {
263982,
263983,
263985,
263986,
263988,
1287330,
1298376,
1298377,
1298378,
1298379,
1298386,
1298388,
1300451,
1300452,
1300453,
1300457,
1300458,
1300459,
1309406,
1309412,
1315241,
},
["Tourbillon élémentaire"] = {
263984,
268953,
268954,
268955,
268956,
270667,
},
["Entendez mon appel"] = {
263987,
271681,
271685,
271686,
443444,
},
["Invocation de son courroux"] = {
263990,
},
["Mathématiques théoriques"] = {
263991,
},
["Credit - East Gate Opened"] = {
263993,
},
["Credit - South Gate Opened"] = {
263994,
},
["Credit - West Gate Opened"] = {
263995,
},
["Mort insidieuse"] = {
264000,
},
["François"] = {
264001,
},
["Cosmetic - UseStanding (Sethrak Crystal) Breakable"] = {
264005,
},
["Don ténébreux"] = {
264006,
},
["Excursion d’âme"] = {
264007,
},
["Zandalar Finale Scenario Launch"] = {
264009,
},
["Skeleton Freeze State"] = {
264011,
},
["Chute d’eau"] = {
264014,
375250,
375274,
375275,
387442,
403529,
456274,
456277,
456280,
458452,
},
["Torrent ruisselant"] = {
264015,
264016,
454526,
454528,
454529,
454530,
454531,
},
["Mettre les bottes"] = {
264018,
},
["Chevaucher le raptor"] = {
264019,
267373,
285742,
285743,
286011,
286012,
286020,
286025,
286138,
286139,
286580,
286588,
286971,
},
["Summon Zul'Ajin (DNT)"] = {
264020,
264021,
264231,
},
["Bogue des marées"] = {
264025,
268280,
},
["Maintien de l’invocation : O’no"] = {
264030,
},
["Robot médecin"] = {
264031,
},
["Essaim rampant"] = {
264032,
264033,
264039,
279732,
},
["Chevaucher Winston"] = {
264036,
},
["Annuler l’incantation de Chevaucher Winston"] = {
264037,
},
["Épines déracinées"] = {
264040,
},
["Désengagement du leurre ténébreux"] = {
264045,
},
["Stabilisation d’élémentaire de magma"] = {
264046,
},
["Épine infectée"] = {
264050,
},
["Renvoi d’élémentaire de magma"] = {
264051,
},
["AI Cast - Spy on Korthek"] = {
264054,
},
["Brutosaure de caravane puissant"] = {
264058,
},
["8.0 PH Reputation - Nazmir"] = {
264060,
},
["8.0 PH Reputation - Zuldazar - FIX FACTION"] = {
264061,
},
["8.0 PH Reputation - Vol'dun"] = {
264062,
},
["8.0 PH Reputation - Tiragarde"] = {
264063,
},
["Grant Clue Credit"] = {
264065,
},
["8.0 PH Reputation - Drustvar"] = {
264066,
},
["King Freeze State"] = {
264068,
},
["8.0 PH Reputation - Stormsong"] = {
264069,
},
["Frénésie de haches"] = {
264070,
264074,
264075,
},
["8.0 PH Reputation - Tortollan"] = {
264072,
},
["8.0 PH Reputation - Magni"] = {
264073,
},
["8.0 PH Reputation - War Effort - Horde"] = {
264076,
},
["8.0 PH Reputation - War Effort - Alliance"] = {
264077,
},
["Entaille effroyable"] = {
264078,
},
["Cosmetic - Thorn State"] = {
264079,
},
["Parchemin mystérieux"] = {
264081,
265708,
},
["Corne acérée"] = {
264084,
},
["Feu de l’enfer"] = {
264090,
},
["Lunettes corgi suroptimisées"] = {
264091,
},
["Kill Credit: Korthek Meeting"] = {
264093,
},
["Spécialiste des armes"] = {
264096,
},
["Squelette gelé"] = {
264097,
},
["Coup de tête puissant"] = {
264098,
},
["Vague de feu"] = {
264099,
264282,
369025,
395557,
395558,
},
["Speed + Transform"] = {
264100,
},
["Charge déferlante"] = {
264101,
264102,
264155,
274260,
274261,
313169,
313170,
318068,
462234,
462235,
462236,
462237,
},
["Fétiche de feu surpuissant"] = {
264107,
264120,
264142,
},
["Lame assombrie"] = {
264110,
264111,
},
["Flammes des ancêtres"] = {
264113,
},
["Invocation : démon abject"] = {
264119,
474408,
1251778,
1251781,
},
["Électropotence"] = {
264121,
},
["Je suis un cobra"] = {
264124,
},
["Ensorceler"] = {
264127,
264204,
},
["Event - First Witch"] = {
264128,
},
["Éjection"] = {
264129,
280167,
283553,
283592,
283601,
283624,
284704,
284706,
284708,
284710,
284711,
285037,
287515,
288184,
291909,
298764,
298974,
300874,
300929,
301741,
302287,
304096,
304197,
333219,
361385,
363107,
370335,
401690,
464717,
470257,
1221283,
},
["Tuer la sorcière"] = {
264132,
264133,
},
["Event - Second Witch"] = {
264134,
},
["Event - Third Witch"] = {
264136,
},
["Combat des personnages-joueurs"] = {
264139,
},
["Navrecorne vaincu"] = {
264143,
264157,
},
["Lien abyssal"] = {
264147,
264148,
1262320,
},
["Parchemin de transcription"] = {
264149,
},
["_JKL - Scaling Damage Test"] = {
264154,
},
["Cancel Phase Exclusion"] = {
264156,
},
["Souffle putréfié"] = {
264159,
1215738,
},
["(TEST) Legion Engineering"] = {
264160,
264161,
},
["Dinomancie : navrecorne"] = {
264164,
},
["Disparition des clones personnels"] = {
264165,
},
["Burnt (DNT)"] = {
264167,
},
["Undead  Transform (DNT)"] = {
264168,
},
["Scène de la cour"] = {
264169,
264171,
323577,
323578,
323579,
342829,
},
["Âme brûlée"] = {
264170,
},
["Cœur démoniaque"] = {
264173,
267102,
270171,
270176,
},
["Trait de sorcière fatal"] = {
264174,
},
["Summon Jin'Tiki  (DNT)"] = {
264175,
},
["Summon Zalu'To (DNT)"] = {
264176,
264228,
},
["Summon Jin'Tiki (DNT)"] = {
264179,
264229,
},
["Summon Zalu'To  (DNT)"] = {
264180,
},
["À plat"] = {
264181,
},
["Eaux corrosives"] = {
264187,
},
["Bénédiction de Kimbul"] = {
264189,
},
["(TEST) Pandaria Engineering"] = {
264190,
264191,
},
["Ride Raptor (DNT)"] = {
264193,
},
["Mâchoires nécrosées"] = {
264195,
},
["En rythme"] = {
264198,
272733,
407404,
407405,
461797,
},
["Rebond tourbillonnant"] = {
264199,
},
["Ping Lumberjack"] = {
264203,
},
["Zandalar Finale Ambient Scene"] = {
264207,
},
["Alchimie de l’Outreterre"] = {
264213,
264214,
},
["Potion affaiblissante"] = {
264216,
264217,
264218,
},
["Alchimie du Norfendre"] = {
264220,
264221,
},
["Chevaucher K’zlotec l’Ancien"] = {
264223,
264610,
264839,
},
["Trait de feu sauvage"] = {
264224,
264225,
264226,
},
["Cancel All Summons (DNT)"] = {
264227,
264237,
264242,
267568,
270574,
271803,
283180,
283262,
283342,
283400,
283402,
283897,
284756,
285234,
285748,
286111,
287859,
287864,
287867,
288233,
288252,
288255,
288355,
288628,
288664,
288707,
289173,
289969,
289970,
292635,
294028,
298000,
298005,
300729,
305071,
321993,
321994,
322077,
344257,
345379,
345380,
350842,
376336,
376337,
377403,
1226349,
1230294,
},
["[NOT USED] NYI Sethrin Saps OOC Target"] = {
264230,
},
["Mode attaque"] = {
264232,
},
["Alchimie de Cataclysm"] = {
264243,
264244,
},
["Alchimie de Pandarie"] = {
264245,
264246,
},
["Alchimie de Draenor"] = {
264247,
264248,
},
["Alchimie de Legion"] = {
264250,
264251,
},
["Alchimie de Kul Tiras"] = {
264255,
264256,
},
["Détonation visqueuse"] = {
264257,
},
["Grabuge"] = {
264275,
},
["Potion d’habileté martiale"] = {
264276,
},
["Cosmetic - Combat Attack 2HL 02"] = {
264278,
},
["Cosmetic - Sethrak Cleave 2HL - With Impact"] = {
264279,
},
["Force Player Into Seat 4 (DNT)"] = {
264287,
283230,
},
["Force Player Into Seat 1 (DNT)"] = {
264289,
},
["Conversation: Julwaba Found"] = {
264295,
},
["Cosmetic - Sleep"] = {
264296,
1225513,
},
["Ordre d’attaque"] = {
264302,
},
["Taxi sanglier"] = {
264303,
},
["Revers sauvage"] = {
264305,
},
["Conversation : Des alliés improbables"] = {
264308,
},
["Placer la diversion"] = {
264310,
},
["Déduction mortelle"] = {
264311,
},
["Assassin de la Horde"] = {
264314,
},
["Board Vehicle"] = {
264319,
286659,
},
["Ping Raimond on Quest Complete"] = {
264322,
},
["Glace épineuse"] = {
264324,
},
["Summon Invisible Bunny (DNT)"] = {
264329,
},
["Barrière d’attaque"] = {
264330,
264331,
},
["Heurt de tortue"] = {
264333,
},
["Estropié"] = {
264335,
},
["Cosmetic - Attack1H (Target CombatWound)"] = {
264336,
},
["Cosmetic - Attack2H (Target CombatWound)"] = {
264337,
},
["Cosmetic - SitGround and Use - Breakable"] = {
264338,
281130,
},
["Cosmetic - SitGround and Eat Breakable (Sethrak Kebab, Right Hand)"] = {
264339,
},
["Teleport: Start Loc"] = {
264340,
},
["Ping Prisoner"] = {
264341,
271978,
272022,
},
["Sephrak - Porte un sac"] = {
264342,
},
["Kill Credit: Korthek Market"] = {
264347,
},
["Coup de queue du tigre"] = {
264348,
},
["Anabolisation"] = {
264351,
264352,
264353,
286027,
},
["Thrakne Guardian Spawn - Give Staff to Self"] = {
264356,
},
["[NOT USED] Ping Rak'jani Hatchling Guardian"] = {
264357,
},
["Tête parlante d’Inora"] = {
264358,
},
["Barrière mobile"] = {
264359,
},
["Agilité ailée"] = {
264360,
},
["Braise ardente"] = {
264365,
346135,
347798,
374855,
377469,
377473,
377477,
377519,
377531,
456312,
},
["Wisp Credit"] = {
264366,
},
["Empathie du nid"] = {
264368,
},
["Client Scene Start: Korthek Floating"] = {
264370,
},
["Kill Credit: Korthek Spire"] = {
264373,
},
["Kill Credit: West Spire"] = {
264374,
},
["Fragmenter l’âme"] = {
264378,
},
["Bougeoir flamboyant"] = {
264379,
264389,
},
["Kill Credit: East Spire"] = {
264380,
},
["Consumer des fragments"] = {
264384,
264385,
},
["Vulnérable (+200%) aux techniques de commandant (rencontre : 3 ; caché)"] = {
264386,
},
["Fragment d’âme consumé"] = {
264387,
},
["Arrière-goût de houblon"] = {
264394,
264398,
264399,
264403,
},
["Talisman spectral"] = {
264396,
},
["Siphonnage énergique"] = {
264397,
},
["Heurt de la carapace"] = {
264400,
},
["Tonneau vieilli"] = {
264401,
264465,
308346,
},
["Fléchette empoisonnée"] = {
264402,
265651,
273119,
327539,
330037,
},
["Foudre de la flèche ouest"] = {
264405,
},
["Soldat de la Horde"] = {
264408,
},
["Explosif autoguidé"] = {
264411,
264456,
264476,
},
["Assassin de l’Alliance"] = {
264415,
},
["Soldat de l’Alliance"] = {
264420,
},
["Cancel Aura: Nullification Barrier"] = {
264423,
},
["Foudre de la flèche est"] = {
264426,
},
["Qiraji Warrior Fixate Controller"] = {
264428,
264570,
264701,
},
["Sort d’attaque"] = {
264429,
},
["Armure en monélite"] = {
264430,
264519,
},
["Armes en monélite"] = {
264431,
264514,
},
["Forge de Kul Tiras"] = {
264448,
264449,
},
["Armes en foudrargent"] = {
264450,
264513,
},
["Armure en foudrargent"] = {
264451,
264517,
},
["Armure en platine"] = {
264452,
264516,
},
["Armes en platine"] = {
264453,
264515,
},
["Enchantement de l’Outreterre"] = {
264460,
264461,
},
["Enchantement du Norfendre"] = {
264462,
264463,
},
["Enchantement de Cataclysm"] = {
264464,
264466,
},
["Enchantement de Pandarie"] = {
264467,
264468,
},
["Enchantement de Draenor"] = {
264469,
264470,
},
["Enchantement de Legion"] = {
264471,
264472,
},
["Enchantement de Kul Tiras"] = {
264473,
264474,
},
["Étreinte des profondeurs"] = {
264477,
264522,
264526,
336543,
},
["Ingénierie de l’Outreterre"] = {
264479,
264480,
},
["Ingénierie du Norfendre"] = {
264481,
264482,
},
["Ingénierie de Cataclysm"] = {
264483,
264484,
},
["Ingénierie de Pandarie"] = {
264485,
264486,
},
["Ingénierie de Draenor"] = {
264487,
264488,
},
["Libération de Malak"] = {
264489,
},
["Ingénierie de Legion"] = {
264490,
264491,
},
["Ingénierie de Kul Tiras"] = {
264492,
264493,
},
["Calligraphie de l’Outreterre"] = {
264496,
264497,
},
["Calligraphie du Norfendre"] = {
264498,
264499,
},
["Calligraphie de Cataclysm"] = {
264500,
264501,
},
["Calligraphie de Pandarie"] = {
264502,
264503,
},
["Calligraphie de Draenor"] = {
264504,
264505,
},
["Calligraphie de Legion"] = {
264506,
264507,
},
["Calligraphie de Kul Tiras"] = {
264508,
264509,
},
["Réaction irrégulière"] = {
264511,
264512,
},
["[NOT USED] Ping Sethrin + Thrakne Guardians"] = {
264518,
},
["Sectionnement du serpent"] = {
264520,
},
["Ping Raimond on Quest Start"] = {
264523,
},
["Dispositif de Reconnaissance Oculaire Nocturne Embarqué"] = {
264524,
},
["Piège à mitraille"] = {
264525,
264527,
264529,
264531,
},
["Vrilles rampantes"] = {
264528,
264530,
264552,
268165,
268166,
268168,
},
["Joaillerie de l’Outreterre"] = {
264534,
264535,
},
["Joaillerie du Norfendre"] = {
264537,
264538,
},
["Joaillerie de Cataclysm"] = {
264539,
264541,
},
["Joaillerie de Pandarie"] = {
264542,
264543,
},
["Joaillerie de Legion"] = {
264546,
264547,
},
["Joaillerie de Kul Tiras"] = {
264548,
264549,
},
["Éclat fracassant"] = {
264550,
264551,
},
["Attack1H>CombatWound [DNT]"] = {
264554,
391582,
1262593,
},
["Sethrak - 1h Combat Ready (DNT)"] = {
264555,
},
["Frappe déchirante"] = {
264556,
426890,
1272689,
1272726,
},
["Nourrir le bébé"] = {
264559,
},
["Eau salée asphyxiante"] = {
264560,
264703,
264714,
264773,
266920,
268194,
268196,
},
["Crieur public"] = {
264567,
},
["Sethrak Cannon Aura"] = {
264575,
},
["Travail du cuir de l’Outreterre"] = {
264579,
264580,
},
["Travail du cuir du Norfendre"] = {
264581,
264582,
},
["Travail du cuir de Cataclysm"] = {
264583,
264584,
},
["Travail du cuir de Pandarie"] = {
264585,
264586,
},
["Travail du cuir de Legion"] = {
264590,
264591,
},
["Travail du cuir de Kul Tiras"] = {
264592,
264593,
},
["Explosion de flamméclair"] = {
264598,
},
["Tenir le bar"] = {
264605,
},
["Breuvage de Port-Liberté vivifiant"] = {
264608,
264715,
265056,
},
["Œil aveugle"] = {
264611,
264612,
264614,
},
["Ping Event"] = {
264615,
265378,
317720,
},
["Couture de l’Outreterre"] = {
264618,
264619,
},
["Couture du Norfendre"] = {
264620,
264621,
},
["Couture de Cataclysm"] = {
264622,
264623,
},
["Couture de Pandarie"] = {
264624,
264625,
},
["Couture de Legion"] = {
264628,
264629,
},
["Couture de Kul Tiras"] = {
264630,
264631,
},
["Cuisine classique"] = {
264632,
},
["Cuisine de l’Outreterre"] = {
264634,
264635,
},
["Cuisine du Norfendre"] = {
264636,
264637,
},
["Cuisine de Cataclysm"] = {
264638,
264639,
},
["Cuisine de Pandarie"] = {
264640,
264641,
},
["Cuisine de Draenor"] = {
264642,
264643,
},
["Cuisine de Legion"] = {
264644,
264645,
},
["Cuisine de Kul Tiras"] = {
264646,
264647,
},
["Client Scene - Spire Lightning"] = {
264653,
},
["Globule flétrissant"] = {
264655,
},
["Marées écrasantes"] = {
264657,
264658,
1287508,
1287513,
1287520,
1287522,
1287552,
},
["Les navires entrent dans le donjon"] = {
264659,
},
["Bandages putrides"] = {
264660,
264661,
},
["Soif du prédateur"] = {
264663,
284301,
1213511,
1215617,
1220714,
},
["Cœur des bois"] = {
264665,
264666,
},
["Cycle de la vie"] = {
264668,
387228,
},
["Mandibules fétides"] = {
264669,
264670,
},
["Don't Fixate Me Aura"] = {
264671,
},
["Arcana antique"] = {
264672,
264673,
304048,
},
["Début de scène du client : chute de Korphek"] = {
264674,
},
["Cherche-feu"] = {
264675,
264676,
},
["Justice déchaînée"] = {
264677,
264685,
264687,
},
["Le navire entre dans le donjon"] = {
264678,
},
["Touché par l’Ombre"] = {
264679,
264680,
284556,
},
["Piétinement formidable"] = {
264686,
},
["Défense éventreuse"] = {
264688,
},
["8.0 Town Crier - Offhand Goblin Wanted Poster"] = {
264692,
},
["Expulsion putride"] = {
264693,
264694,
264697,
264698,
264712,
268231,
},
["Barre de chrono"] = {
264699,
},
["Écailles raffermies"] = {
264705,
},
["Écailles réfléchissantes"] = {
264706,
},
["Evènement de croissance"] = {
264708,
},
["Krag’wa"] = {
264709,
274970,
},
["Griffes toxiques"] = {
264711,
264713,
},
["Armor Visual - Grunt - Rank 1"] = {
264720,
},
["Tout consumer"] = {
264730,
264734,
},
["Glaive chargé"] = {
264736,
264745,
},
["Eye Beam Stalker Transform"] = {
264738,
264865,
},
["Temps de guerre"] = {
264739,
},
["Ride AFMOD (DNT)"] = {
264743,
},
["Festin sanguin"] = {
264747,
264753,
264757,
},
["Channel Lightning From Staff - DO NOT USE"] = {
264748,
},
["Salve de soins du M.E.C.H.A."] = {
264754,
},
["Ping String ID"] = {
264756,
271308,
272101,
273039,
274370,
275321,
280495,
287516,
},
["Event - Inquisitors Charge"] = {
264758,
},
["Parchemin de bataille d’Intelligence"] = {
264760,
264766,
},
["Parchemin de bataille de Cri de guerre"] = {
264761,
264767,
},
["Pas étincellant"] = {
264763,
264765,
267287,
},
["Parchemin de bataille de Robustesse"] = {
264764,
264769,
},
["Genn arrive"] = {
264770,
264771,
264772,
},
["Encre bleu outremer"] = {
264776,
},
["Encre cramoisie"] = {
264777,
},
["Encre smaragdine"] = {
264778,
},
["Bénédiction d’Akunda"] = {
264780,
265774,
265775,
265776,
272329,
},
["Gros morceau"] = {
264794,
},
["Ping Drone"] = {
264806,
318297,
},
["Quitter le M.E.C.H.A."] = {
264810,
},
["General Proc Aura"] = {
264817,
281826,
},
["Bénédiction de sorcière : sélectionneur d’amélioration de toutes les caractéristiques"] = {
264819,
},
["Bénédiction de sorcière : sélectionneur d’amélioration d’ardeur supplémentaire"] = {
264821,
},
["Malédiction de sorcière : sélectionneur d’amélioration de dégâts"] = {
264823,
},
["Ensemble : armure en plaques de défenseur sha’tari"] = {
264826,
},
["Malédiction de sorcière : sélectionneur d’amélioration de rage apathique"] = {
264827,
},
["Malédiction de sorcière : sélectionneur d’amélioration d’ébriété"] = {
264828,
},
["Armor Visual - Grunt - Rank 2"] = {
264832,
},
["Armor Visual - Grunt - Rank 3"] = {
264833,
},
["Kill Credit: Krag'wa"] = {
264834,
},
["Ensemble : tenue de combat des Loups-de-Givre"] = {
264835,
},
["Talisman lieur"] = {
264836,
264860,
},
["Ensemble : atours de cérémonie de Karabor"] = {
264837,
},
["Combat Player Damage Check"] = {
264841,
},
["Chevaucher Pa’ku"] = {
264845,
},
["Flèche ouest active"] = {
264861,
},
["Flèche est active"] = {
264862,
},
["Dissipation de la foudre"] = {
264866,
},
["Tient une potion à l’odeur infecte"] = {
264870,
},
["Testing Gunpowder (DNT)"] = {
264872,
},
["Cleanup Enraging Vapors"] = {
264873,
},
["Crow's Nest Scope (DND)"] = {
264876,
},
["Lunette du Nid-de-pie"] = {
264877,
264878,
264960,
264961,
264962,
},
["Construction d’horreur d’os"] = {
264879,
},
["Mort statique"] = {
264881,
},
["Dummy Aura: Small Fire"] = {
264882,
},
["Lesser Healing Potion (Not For Combat)"] = {
264883,
},
["Dummy Aura: Medium Fire"] = {
264884,
},
["Dummy Aura: Short Vertical Fire"] = {
264885,
},
["Invocation de Lorash"] = {
264886,
264887,
275297,
},
["Liquidation brutale"] = {
264893,
264906,
264907,
},
["Détecteur de pièces aimanté"] = {
264894,
},
["Horreur d’os"] = {
264895,
},
["Visage horrifiant"] = {
264896,
1255584,
},
["Plein de hargne"] = {
264897,
},
["Jump To Dest"] = {
264901,
},
["Eaux en éruption"] = {
264903,
264911,
264912,
264913,
264941,
264943,
265030,
},
["Invocation d’une horreur d’os"] = {
264905,
},
["Actifs gelés"] = {
264909,
},
["Lâcher le porcelet"] = {
264910,
},
["Trigger Raimond Conversation"] = {
264914,
264915,
},
["Spirale de foudre"] = {
264917,
},
["Frapper"] = {
264918,
381237,
},
["Secouru"] = {
264920,
},
["Mojo de vision de Talanji"] = {
264922,
},
["Mojo de sang"] = {
264924,
},
["Invocation de Moxie Tourneclé"] = {
264925,
264926,
},
["Water Dissolve In"] = {
264929,
},
["Destruction du tentacule"] = {
264930,
},
["Appel de serviteur"] = {
264931,
264936,
},
["Don't Stalk me - Complete"] = {
264935,
267122,
},
["Cosmetic - Dragon Stomp"] = {
264937,
},
["AI Aggro VO Tag"] = {
264939,
},
["Arc sephrak"] = {
264946,
},
["Entaille atroce"] = {
264947,
},
["Consume Servant Ping"] = {
264948,
},
["Cosmetic Titan Spark"] = {
264950,
},
["Etincelle de Titan"] = {
264954,
265061,
266470,
267019,
},
["Lunette d’empressement en monélite"] = {
264957,
264959,
264964,
264966,
264967,
},
["Monelite Scope of Alacrity (DND)"] = {
264958,
},
["Order Vehicle to Eject All Passengers"] = {
264963,
},
["Ping Flynn Guardian 3"] = {
264965,
},
["Old God FX"] = {
264974,
264976,
269587,
269618,
274647,
},
["Effet de souvenir"] = {
264975,
265459,
},
["Aide de soldat"] = {
264982,
},
["Human Corpse Visual"] = {
264983,
265068,
},
["Prière du Loa : Barrière"] = {
264994,
283977,
287465,
287466,
287581,
},
["Hache de guerre embrasée"] = {
265000,
},
["Explosion marine"] = {
265001,
},
["Consumer le serviteur"] = {
265002,
},
["Bâton du bois de la Pénombre"] = {
265003,
},
["Signal Gryphons Credit"] = {
265008,
},
["Geyser Cosmetic"] = {
265012,
},
["Récolte sanglante"] = {
265015,
265016,
},
["Armor Visual - Axe Thrower - Rank 3"] = {
265017,
},
["Armor Visual - Axe Thrower - Rank 2"] = {
265022,
},
["Archeus"] = {
265025,
},
["Armor Visual - Axe Thrower - Rank 1"] = {
265026,
},
["Phytolame"] = {
265027,
},
["Armor Visual - Tauren Warrior - Rank 1"] = {
265033,
},
["Sombrelame runique"] = {
265034,
},
["Préparer une potion"] = {
265035,
265063,
},
["Griffe du ténébromancien"] = {
265036,
},
["Armor Visual - Tauren Warrior - Rank 2"] = {
265038,
},
["Armor Visual - Tauren Warrior - Rank 3"] = {
265039,
},
["Cible de focalisation du feu"] = {
265040,
},
["Sacrifice de sang"] = {
265042,
265283,
268973,
268978,
269003,
269010,
1306517,
1306549,
1306550,
1306641,
1306657,
},
["Appel de crustacé"] = {
265044,
265048,
265050,
},
["Orbes caustiques"] = {
265045,
265047,
265049,
},
["Voguemer"] = {
265051,
},
["Scintillement du butin"] = {
265052,
265054,
},
["Désignation de chef des robots"] = {
265053,
},
["Tenir les fleurs"] = {
265055,
},
["Croissant sanglant"] = {
265057,
},
["Préparation de potion"] = {
265060,
265064,
},
["Talisman de servitude"] = {
265062,
},
["Griffe-sinistre"] = {
265066,
},
["Menace noire"] = {
265071,
},
["Le Ziggler"] = {
265072,
},
["Eventreur silithide"] = {
265073,
},
["Murmures des profondeurs"] = {
265077,
456595,
458863,
},
["Outil de désarmement de Shoni"] = {
265078,
},
["Marteau-tempête de chevaucheur de griffon"] = {
265079,
},
["Epée de légende de Linken"] = {
265082,
},
["Breuvage de Port-Liberté de confiance en soi"] = {
265085,
265086,
265088,
},
["Incendiary Ammunition (DND)"] = {
265090,
},
["Don de G’huun"] = {
265091,
265160,
},
["Flammes du sombre prophète"] = {
265093,
265115,
265120,
265121,
265122,
},
["Frost-Laced Ammunition (DND)"] = {
265094,
},
["Munitions givrées"] = {
265095,
265096,
265100,
265101,
265102,
},
["Baguette du crépuscule enchantée"] = {
265105,
},
["Baguette ombreuse d’enchanteur"] = {
265106,
},
["Sceptre ensorceleur d’enchanteur"] = {
265110,
265111,
265112,
},
["World PvP Currency"] = {
265114,
},
["Déphaseur temporel instable"] = {
265116,
283914,
283915,
283916,
348479,
},
["RP Trigger"] = {
265118,
},
["Lame enduite de poison"] = {
265119,
1239237,
},
["Pillar FX"] = {
265123,
},
["Coin Missile 3"] = {
265125,
},
["Infection rémanente"] = {
265127,
281080,
},
["Vecteur Oméga"] = {
265129,
265130,
265140,
265143,
267158,
267160,
267161,
267162,
267163,
267164,
267165,
267166,
267167,
267168,
267261,
276439,
277764,
277767,
},
["Explose !"] = {
265131,
},
["Armé et prêt à exploser"] = {
265132,
},
["Moxi Bomb Comment"] = {
265134,
},
["Téléportation : Brennadam"] = {
265136,
},
["Investigation de Morph-E"] = {
265141,
},
["Cosmetic - Mine Armed"] = {
265142,
},
["Déflagration hivernale"] = {
265146,
396447,
},
["Anneaux constricteurs"] = {
265150,
},
["Sans-cœur"] = {
265152,
},
["Ping Area"] = {
265155,
},
["Francesco Test - Aura"] = {
265156,
},
["Add Warp In Cosmetic"] = {
265164,
},
["Charge de cornes"] = {
265165,
265166,
},
["Vengeresse d’argent"] = {
265167,
},
["Breuvage de Port-Liberté caustique"] = {
265168,
265171,
278467,
},
["Pointe-de-Darrow"] = {
265174,
},
["Marteau os-transis"] = {
265176,
},
["Affliction évolutive"] = {
265178,
},
["Invocation : tyran démoniaque"] = {
265187,
},
["Summon Shredder Reset Cooldown"] = {
265188,
},
["[DNT] Send Event - RTC Complete"] = {
265191,
},
["Clear Weapons"] = {
265195,
},
["Invocation d’orbe de sang"] = {
265196,
},
["Normalité"] = {
265197,
},
["Periodic Shield Beam"] = {
265198,
},
["Utiliser le remède"] = {
265199,
},
["Dummy Aura: Large Fire"] = {
265200,
},
["Dummy Aura: Smoke Cloud"] = {
265201,
},
["Mot sacré : Salut"] = {
265202,
},
["Kill Credit Rock Wall"] = {
265203,
},
["Explosifs de Moxi"] = {
265204,
},
["Immunosuppression"] = {
265206,
},
["Stormwind Burning"] = {
265207,
},
["Gestation"] = {
265208,
265209,
265212,
265215,
266077,
},
["Vol de Pa’ku"] = {
265210,
},
["Stage 5 Conversation"] = {
265213,
},
["Stage 7 Conversation"] = {
265214,
},
["Zandalar Finale Scenario - Opening Scene"] = {
265216,
},
["Invocation d’un robot d’alarme"] = {
265218,
265411,
},
["Potion remontante"] = {
265219,
},
["Puissance du roi drust"] = {
265220,
},
["Production de masse"] = {
265222,
},
["Arpenteur de donjons"] = {
265223,
},
["Whisper Threat List Points0"] = {
265228,
},
["Marteau de guerre en platine chatoyant"] = {
265230,
},
["Trucideur"] = {
265233,
},
["Tueuse d’Hameya"] = {
265234,
},
["Cracheur d’ichor"] = {
265238,
},
["Lancer les os"] = {
265241,
},
["Tell Cleardawn to Move to Gol Osigr"] = {
265242,
},
["Stage 1"] = {
265244,
},
["Téléportation : vallée Chantorage"] = {
265247,
},
["Quel’Serrar"] = {
265255,
},
["Moxi Magnet comment"] = {
265257,
},
["Secourir Barbe-Infâme"] = {
265262,
},
["AI Cast - Pterrodax Egg"] = {
265263,
},
["Epée de coureur"] = {
265266,
},
["Transfusion sanguine"] = {
265267,
272463,
1301672,
1301677,
},
["Main d’ébène"] = {
265270,
},
["Gelée des égouts"] = {
265271,
},
["Trait de feu démoniaque"] = {
265279,
},
["Geyser de sang"] = {
265281,
265370,
265928,
277438,
},
["Lame d’infini"] = {
265285,
},
["Helm Visual"] = {
265286,
265289,
},
["Coursier du vent"] = {
265288,
265290,
376246,
},
["Liquefy Cancel Cosmetic"] = {
265291,
281103,
},
["[NOT USED] Summon Kiro Guardian"] = {
265298,
265505,
265526,
},
["[NOT USED] Summon Nisha Guardian"] = {
265302,
265500,
},
["Invocation d’une bouture"] = {
265304,
},
["Invocation d’une mauvaise plante"] = {
265305,
},
["Vis’kag le Saigneur noirci"] = {
265310,
},
["Chapeau de terrible pirate"] = {
265313,
},
["Orbe"] = {
265315,
265348,
269487,
269756,
326713,
326769,
326770,
329249,
334774,
423277,
423278,
423279,
423280,
423281,
423282,
423283,
423284,
423285,
459829,
1232134,
1303580,
1303583,
},
["Quel’Serrar resplendissante"] = {
265317,
},
["Quel’Serrar brunie"] = {
265327,
},
["Wrath of Azshara Object"] = {
265329,
},
["Lecture des ordres de renvoi"] = {
265330,
},
["Vis’kag le Saigneur trempé"] = {
265331,
},
["Coup de groin"] = {
265337,
},
["Essaim de diablotins"] = {
265339,
434474,
434476,
434479,
},
["Funérailles souillées"] = {
265342,
},
["Horrifié"] = {
265350,
346308,
},
["Chancre de crapaud"] = {
265352,
265354,
},
["Invocation de K’thir"] = {
265355,
},
["Nettoyage de la souillure des tréfonds Putrides"] = {
265356,
},
["Tromperie frémissante"] = {
265358,
265360,
265361,
265363,
265369,
265402,
265437,
281473,
},
["Langue chancreuse"] = {
265364,
},
["Entaille funeste"] = {
265365,
},
["Lancer de sable"] = {
265367,
275364,
279464,
279465,
},
["Défense fougueuse"] = {
265368,
},
["Libéré"] = {
265373,
272117,
289188,
302489,
},
["Griffure de Kimbul"] = {
265375,
},
["Crochet piégé"] = {
265377,
1266374,
1266378,
1266381,
},
["Par ici !"] = {
265379,
},
["8.0 Drustvar - Corlain - Summon Winston (Vehicle) - Blow Whistle - Audio"] = {
265380,
},
["Marching Death Trigger"] = {
265381,
},
["Prière du Loa : Régénération"] = {
265382,
265647,
},
["Vents de l’hiver"] = {
265383,
355724,
355733,
355735,
357348,
359387,
359423,
359424,
359425,
},
["De la mort naît la vie"] = {
265384,
},
["Zone de souffrance"] = {
265386,
},
["Sacrifice rituel"] = {
265387,
279966,
279968,
279972,
279974,
1259785,
1259786,
1259789,
1259794,
1265767,
1270245,
},
["Posture sacrificielle"] = {
265389,
},
["Lancer de ferraille"] = {
265390,
461315,
474438,
1243275,
},
["Saccage sanglant"] = {
265391,
265392,
265393,
455490,
},
["Pièges givrants"] = {
265394,
},
["Warfront NPC"] = {
265395,
265398,
265399,
265400,
266161,
279514,
},
["Saule pétrifié"] = {
265409,
265413,
292823,
292824,
},
["Tranche-destin de Main-Noire"] = {
265414,
292975,
},
["Dolescie de Main-Noire"] = {
265416,
},
["Chasse au Naga"] = {
265417,
265564,
268597,
273574,
},
["Mornelame de Shahram"] = {
265419,
292991,
},
["Saule dégoulinant"] = {
265420,
265421,
},
["Plans obtenus"] = {
265424,
},
["Attaque de requin"] = {
265430,
},
["Add Shield Block Flat"] = {
265432,
},
["Malédiction flétrissante"] = {
265433,
265468,
},
["Roiling Deceit Stalker Transform"] = {
265434,
265435,
},
["Kiro Complete"] = {
265436,
},
["Viande puante"] = {
265438,
},
["Teinture de puissance fractionnée"] = {
265440,
},
["Scatter Shot Protection Aura"] = {
265441,
},
["Teinture des courants"] = {
265442,
},
["Teinture des profondeurs infinies"] = {
265443,
},
["Teinture du vaste horizon"] = {
265444,
},
["Teinture du ressac"] = {
265446,
},
["Charmeur de serpent"] = {
265447,
},
["Permanent Feign Death On Spawn"] = {
265448,
},
["Cloner un enfant"] = {
265453,
},
["Credit - Ring Looted"] = {
265457,
},
["Langue : binaire gnome"] = {
265460,
},
["Langue : binaire gobelin"] = {
265461,
},
["Langue : kalimag"] = {
265462,
},
["Langue : sélénien"] = {
265463,
},
["Langue : murloc"] = {
265464,
},
["Langue : Shath’Yar"] = {
265465,
},
["Langue : lutin"] = {
265466,
},
["Langue : zombie"] = {
265467,
},
["Rak'jan Ride (DNT)"] = {
265471,
265472,
265548,
273976,
273985,
},
["Module de langue Shath’Yar"] = {
265473,
},
["Foudre enchantée"] = {
265475,
265480,
},
["Repoussement puissant"] = {
265481,
},
["Enfant en fuite"] = {
265483,
},
["Explosion de Moxi"] = {
265484,
},
["Button Trigger"] = {
265485,
340508,
},
["Périmètre des enfants"] = {
265486,
280904,
},
["Despawn Kid Ping"] = {
265492,
},
["Ping Trigger Target"] = {
265494,
268863,
},
["Formeronce"] = {
265501,
},
["[NOT USED] Summon Vorrik Guardian"] = {
265507,
},
["Vapeurs de rage caustique"] = {
265508,
},
["Manger des ordures"] = {
265509,
},
["Administrer l’antivenin"] = {
265510,
},
["Credit - Ceremony Observed"] = {
265513,
},
["A Zandalar"] = {
265516,
265517,
},
["Poigne des abysses"] = {
265518,
265520,
265521,
},
["Forme de raptor"] = {
265522,
271899,
283966,
285889,
},
["Invocation de totem de drain d’esprit"] = {
265523,
},
["Forme de navrecorne"] = {
265527,
284018,
},
["Gueule sanglante"] = {
265533,
},
["Bile pourrie"] = {
265537,
265538,
265540,
265542,
},
["Stab1"] = {
265545,
},
["Stab2"] = {
265546,
},
["HitReact1"] = {
265547,
},
["Rak'jan Ride, Clear (DNT)"] = {
265549,
273981,
},
["Ping Summons (DNT)"] = {
265550,
284557,
1226332,
},
["Barrage de Vorrik"] = {
265551,
},
["Ruée électrique"] = {
265552,
265553,
265555,
},
["Summon Hatchling Questgiver [NOT USED]"] = {
265565,
},
["Sombre présage"] = {
265568,
265625,
354363,
354364,
354365,
354367,
354368,
354369,
354370,
354371,
354372,
357677,
357678,
359326,
},
["HitReact2"] = {
265571,
},
["AttackMelee1"] = {
265572,
},
["AttackCast1"] = {
265573,
},
["Révéler le passé"] = {
265576,
},
["Assis"] = {
265579,
268930,
268934,
432644,
457550,
457551,
},
["Trait de bulles"] = {
265581,
440501,
440502,
},
["Barrage de bulles"] = {
265582,
440506,
440508,
440509,
445412,
445415,
456780,
456783,
456784,
1243790,
1243792,
1243794,
},
["Griffe avide"] = {
265583,
},
["Peau de caméléon"] = {
265585,
},
["Placeholder IGC"] = {
265586,
265587,
},
["Abandon WQ"] = {
265588,
265589,
265590,
265592,
},
["Peinture pour cible"] = {
265593,
},
["Scenario Start FTB"] = {
265595,
},
["Conversation: Temple Arrival"] = {
265599,
},
["Cosmetic: Reclaiming Spear"] = {
265600,
},
["Akunda"] = {
265605,
265623,
272212,
272214,
272215,
},
["Credit - Carved Stone Clue Five"] = {
265606,
},
["Appel d’une jeune araignée"] = {
265613,
265616,
},
["Charge glacée"] = {
265614,
265615,
},
["Balayage dentelé"] = {
265618,
334929,
},
["Bassin de noyade"] = {
265621,
265634,
265681,
},
["Projectiles aquatiques"] = {
265626,
},
["Summon Vorrik (DNT)"] = {
265628,
},
["Maladie de mastiff"] = {
265630,
},
["Victory1"] = {
265631,
},
["Rak'jan Ride, Clear, No teleport  (DNT)"] = {
265632,
},
["Transformation du cadavre"] = {
265635,
},
["Rossée brise-os"] = {
265636,
265638,
},
["Victory2"] = {
265637,
},
["Dissolution du cadavre"] = {
265640,
},
["Invocation de nettoyeur"] = {
265641,
},
["Coup de dent infectieux"] = {
265642,
},
["Interaction de coffre de Maokka"] = {
265643,
},
["Kill Credit: Ask Pa'ku for Help"] = {
265645,
},
["Volonté du Corrupteur"] = {
265646,
},
["Phrase codée"] = {
265652,
265756,
},
["Drainer la cible"] = {
265653,
},
["Souffle négateur"] = {
265654,
265667,
},
["Puissance de Krag’wa"] = {
265655,
265657,
},
["Invocation d’un espion"] = {
265659,
307330,
},
["Pacte du corrupteur"] = {
265662,
},
["Vase infecte"] = {
265663,
265665,
},
["Nettoyeur en approche !"] = {
265671,
},
["Orb of Corruption Area Trigger"] = {
265672,
},
["Barre de croissance"] = {
265674,
265746,
265762,
265768,
268244,
275583,
275593,
275605,
},
["Varigg - Visual Passive"] = {
265675,
},
["[DNT] WQ: 50786 General Trigger 3"] = {
265676,
},
["Dagues véloces"] = {
265679,
329916,
389245,
},
["Voile nocif"] = {
265680,
265682,
325836,
326574,
326629,
327100,
},
["Flag Quest and Add Rep"] = {
265692,
265710,
},
["Énergie d’azérite"] = {
265701,
265702,
265703,
267276,
298757,
298758,
298759,
298761,
299677,
299678,
299679,
299680,
300061,
300062,
300063,
300064,
302923,
302924,
302926,
302927,
},
["Blocker Aura"] = {
265714,
280066,
314028,
314986,
330360,
345050,
352921,
354327,
356509,
374966,
383482,
},
["Impact de sang de mer"] = {
265717,
},
["7.3.5 Boost 110 - Artifact Quest Credit Per Spec [DNT]"] = {
265719,
265727,
265996,
282728,
},
["Toile"] = {
265723,
394428,
394436,
394447,
394950,
440376,
},
["Nether Test"] = {
265728,
},
["Déluge de grenades"] = {
265729,
265730,
265733,
265734,
265744,
},
["Mod Scale 115%"] = {
265731,
},
["Monture de Vorrik"] = {
265732,
},
["Impulsion corruptrice"] = {
265736,
265738,
265740,
429028,
},
["Death Realm Phase Out"] = {
265739,
},
["Drain d’essence d’âme"] = {
265741,
},
["Drain d’essence de goliath"] = {
265743,
},
["_JKL - item expansion test"] = {
265745,
},
["[DNT] WQ: 50613 General Trigger 1"] = {
265747,
},
["Canon dévastateur"] = {
265751,
265752,
267172,
279516,
279517,
280324,
280325,
288289,
288327,
},
["Orbe recouvré"] = {
265755,
},
["Crachat d’or"] = {
265773,
290421,
1306736,
1312104,
},
["Drain de goliath - Ambiance"] = {
265777,
265778,
265779,
},
["Grouillement"] = {
265780,
},
["Bourrasque serpentine"] = {
265781,
1296536,
1311987,
1311988,
},
["Présence d’azérite"] = {
265782,
288187,
},
["Déverrouillage de cage de fortune"] = {
265784,
},
["Ping Crestfallen Villager"] = {
265785,
},
["Ping Nisha Guardian"] = {
265786,
},
["Alchimie de Zandalar"] = {
265787,
265788,
},
["Éveil des pierres - Créature"] = {
265790,
},
["Tempête de sable bleue"] = {
265794,
},
["Captured Villager Channeled Beam"] = {
265797,
},
["Dissolution de la tempête"] = {
265801,
},
["Forge de Zandalar"] = {
265803,
265804,
},
["Enchantement de Zandalar"] = {
265805,
265806,
},
["Ingénierie de Zandalar"] = {
265807,
265808,
},
["Calligraphie de Zandalar"] = {
265809,
265810,
},
["Joaillerie de Zandalar"] = {
265811,
265812,
},
["Travail du cuir de Zandalar"] = {
265813,
265814,
},
["Couture de Zandalar"] = {
265815,
265816,
},
["Cuisine de Zandalar"] = {
265817,
265818,
},
["Herboristerie de l’Outreterre"] = {
265822,
},
["Herboristerie du Norfendre"] = {
265824,
},
["Herboristerie de Cataclysm"] = {
265826,
},
["Herboristerie de Pandarie"] = {
265828,
},
["Herboristerie de Draenor"] = {
265830,
},
["Herboristerie de Zandalar"] = {
265836,
267458,
},
["Minage de l’Outreterre"] = {
265840,
},
["Minage du Norfendre"] = {
265842,
},
["Minage de Cataclysm"] = {
265844,
},
["Minage de Pandarie"] = {
265846,
},
["Minage de Draenor"] = {
265848,
},
["Minage de Zandalar"] = {
265854,
267482,
},
["Dépeçage de l’Outreterre"] = {
265858,
},
["Dépeçage du Norfendre"] = {
265860,
},
["Dépeçage de Cataclysm"] = {
265862,
},
["Dépeçage de Pandarie"] = {
265864,
},
["Dépeçage de Draenor"] = {
265866,
},
["Dépeçage de Zandalar"] = {
265872,
267486,
},
["Generic - Spawn Alpha (10%)"] = {
265873,
},
["Renforcement du capitaine"] = {
265874,
},
["Spy Transform"] = {
265875,
},
["Coup de torche"] = {
265889,
},
["Zeth'jir Cannon Aura"] = {
265890,
},
["Encorné mortellement"] = {
265891,
},
["Korthek Finale Scene (DNT)"] = {
265894,
},
["Blood Stain Credit"] = {
265897,
},
["Instantly Despawn Personal Phase (DNT)"] = {
265899,
},
["Attache"] = {
265901,
265994,
267300,
267302,
268629,
268643,
268645,
1213337,
1215597,
1226278,
1239006,
1249333,
1312429,
1312464,
1312486,
1312488,
},
["Teleport for Korthek Scene (DNT)"] = {
265902,
},
["Emote to Player: Stand var 1"] = {
265907,
},
["Libération de la charge"] = {
265911,
},
["Accumulation de charge"] = {
265912,
1293464,
1310739,
},
["Client Scene: Exposing Ashvane"] = {
265916,
},
["Client Scene Complete/Cancel"] = {
265917,
},
["Appel du lucre"] = {
265923,
},
["Planter une bannière"] = {
265924,
272019,
292178,
375846,
375886,
1218068,
1277187,
1277189,
},
["Bannière vulpérine"] = {
265929,
},
["Lanterne sourde"] = {
265934,
},
["Création d’un tout-terrain Xiwyllag"] = {
265935,
},
["Offrande de poisson"] = {
265936,
},
["Châssis renforcé en monélite"] = {
265937,
},
["9.0 Blacksmithing - Crafted Reagent 05"] = {
265938,
},
["9.0 Blacksmithing - Crafted Reagent 06"] = {
265939,
},
["Frisson affaiblissant"] = {
265942,
},
["Credit - Flowers Placed"] = {
265944,
},
["Bandelettes rituelles"] = {
265946,
},
["Ping Hatchling"] = {
265947,
},
["Denticulé"] = {
265948,
},
["Dents de diablosaure dentelées"] = {
265950,
},
["Credit - Speak to Lord Waycrest"] = {
265951,
},
["Toucher d’or"] = {
265953,
265954,
},
["Ping Roarke on Quest Accept"] = {
265955,
},
["En plein air"] = {
265960,
},
["Cosmetic - Attack2H (Target CombatWound - Emote)"] = {
265961,
},
["Niveau d’énergie"] = {
265970,
265971,
265972,
366484,
},
["Induction"] = {
265974,
265975,
1290531,
1291817,
1309525,
},
["Noyau d’énergie"] = {
265989,
313104,
313106,
313107,
},
["Lustre"] = {
265991,
},
["Absorbing Lifeforce (DNT)"] = {
265993,
},
["Excrétion d’asticots"] = {
265997,
266003,
278437,
278438,
},
["Tonnerre volé"] = {
266000,
},
["Chargement…"] = {
266002,
},
["Pulvérisation immonde"] = {
266004,
266006,
},
["Azerite Test Missile Chest"] = {
266007,
},
["Excavation…"] = {
266014,
},
["Fontaine"] = {
266017,
428001,
},
["Toucher du vaudou"] = {
266018,
280926,
},
["Étincelle chaotique"] = {
266022,
325427,
326386,
},
["Explosion de la gelée"] = {
266023,
},
["Odeur repoussante"] = {
266033,
},
["Hanging Corpse Visual"] = {
266038,
},
["Éruption d’égout"] = {
266039,
266043,
266044,
},
["Hurlement de motivation"] = {
266047,
},
["Hanging Corpse Rope Visual"] = {
266051,
},
["Cri de tortue"] = {
266052,
},
["Decaying Corpse Visual"] = {
266057,
266084,
},
["Traqueur des tombes"] = {
266058,
},
["Charged Bolt Protection Aura"] = {
266060,
},
["Repoussement faible"] = {
266061,
352831,
},
["Reset Ping"] = {
266062,
266138,
280243,
319442,
},
["Scission d’essence"] = {
266067,
266068,
266069,
266080,
278501,
279449,
279450,
},
["Image ténébreuse"] = {
266073,
},
["Placer un poisson"] = {
266075,
},
["Invocation de morceau de ferraille"] = {
266078,
},
["Credit - Lady Waycrest Found"] = {
266085,
},
["Tient un crâne"] = {
266088,
},
["Apparition de vers de cadavre"] = {
266090,
},
["Current Eat Target Tracker"] = {
266092,
},
["Jump Nearby Random"] = {
266093,
},
["Add 700 Rep"] = {
266094,
},
["Dire aux attaquants de se disperser"] = {
266096,
},
["Destruction du chargement fumant"] = {
266098,
},
["Ping Barricade Guard"] = {
266100,
},
["Somme dans le hamac"] = {
266101,
},
["Taxi to the Golden Throne"] = {
266110,
},
["Collecte d’armes"] = {
266111,
},
["Bulles savonneuses"] = {
266112,
},
["Whispering Horror Spawn Cosmetics"] = {
266113,
},
["Crachat de roche"] = {
266114,
266965,
},
["Torche brûlante"] = {
266117,
},
["Vortex barrière"] = {
266119,
266290,
266292,
},
["Murmures de diversion"] = {
266127,
},
["Ombres régurgitées"] = {
266130,
},
["Credit - Assassin Boss Killed"] = {
266131,
},
["Brûlez ça !"] = {
266132,
},
["S’occuper de l’œuf"] = {
266133,
},
["Éclosion d’œuf d’araignée"] = {
266139,
},
["Cosmetic - Goblin with a Flamethrower"] = {
266140,
},
["Chante-guerre"] = {
266143,
},
["Rope Channel (current target, Chest caster, base target)"] = {
266148,
},
["Azerite Test Missile Bar"] = {
266149,
},
["Rayon hanté"] = {
266150,
},
["Briser les fers"] = {
266160,
266300,
272393,
272396,
272398,
272399,
},
["Puissance de l’orage"] = {
266162,
266479,
266480,
274824,
285247,
285434,
285435,
304889,
304890,
},
["Pouvoir galvanisant"] = {
266163,
279634,
281853,
282474,
284517,
284518,
},
["Supprimer la neige"] = {
266169,
},
["Essence d’effroi"] = {
266181,
266184,
272829,
},
["Projectiles de feu croisé"] = {
266182,
266186,
284269,
284270,
},
["Feu alchimique"] = {
266188,
266198,
266211,
},
["Aura de protection - Projectiles de feu croisé"] = {
266193,
},
["Rope Channel (current target, Chest caster, Chest target)"] = {
266195,
},
["Rope Aura (current target, Chest caster, Chest target)"] = {
266197,
},
["AI Cast - Vorrik Release"] = {
266202,
},
["Kul Tiras: Tiragarde Sound; Region: Prison - Sodden Depths - Bloody Explosion Breath"] = {
266205,
},
["Frénésie pernicieuse"] = {
266209,
},
["Invocation de juvénile"] = {
266212,
},
["Fournir du feu alchimique"] = {
266214,
266217,
266219,
},
["Tout effacer"] = {
266215,
266218,
266272,
266274,
267092,
267095,
267097,
267098,
267100,
267145,
267146,
277171,
},
["Ping Juvie"] = {
266221,
},
["Positive Ping"] = {
266222,
267086,
},
["Avatar de Sephraliss"] = {
266223,
1301347,
1302942,
},
["Téléportation de retour au perchoir"] = {
266224,
267094,
},
["Foudre assombrie"] = {
266225,
270464,
},
["Guilde des duellistes"] = {
266226,
266236,
266239,
266242,
266243,
272354,
272410,
273180,
273386,
273777,
},
["Area Trigger Visual - Positive 1"] = {
266227,
},
["Area Trigger Visual - Positive 2"] = {
266228,
},
["Raptor zombifié zinzin"] = {
266229,
},
["Revers débilitant"] = {
266237,
266240,
266241,
},
["Perturber les sépultures"] = {
266244,
266247,
266250,
266251,
},
["Completion Ping"] = {
266246,
266254,
272583,
},
["Balise oubliée"] = {
266249,
},
["Dynamisme périodique"] = {
266255,
415092,
},
["Invocation d’esclavagiste touché par la mort"] = {
266258,
266260,
266264,
266266,
},
["Problèmes de confiance"] = {
266259,
},
["Air rude"] = {
266261,
},
["Negative Area Trigger Visual"] = {
266262,
},
["Drust King Portal Visual"] = {
266263,
},
["Étreinte malveillante"] = {
266265,
},
["Ping Pterro"] = {
266268,
266270,
267088,
267091,
},
["Nettoyage de simulation agricole"] = {
266271,
},
["Friendly Unit Monitor"] = {
266282,
},
["Charge entoilée"] = {
266287,
266289,
266293,
},
["Fin du gardien"] = {
266294,
},
["Cosmetic - Goblin Supply Pile"] = {
266295,
},
["Retour au début"] = {
266296,
266297,
267113,
267114,
274187,
},
["Abandon de la surprise sauride"] = {
266303,
},
["Tell Cleardawn and Webb to Move to Ashton"] = {
266305,
},
["Warn Players of Alchemical Fire"] = {
266307,
},
["Lance-flammes de Baille-Fonds breveté"] = {
266310,
266313,
},
["Âme appauvrie"] = {
266316,
},
["Champ d’arcs électriques"] = {
266318,
},
["Réfréner"] = {
266319,
334533,
},
["Touché par la mort"] = {
266453,
282415,
},
["Jeter des flammes"] = {
266455,
},
["Acquire Alchemist Phase Exclusion Aura"] = {
266456,
},
["Frappe touchée par la mort"] = {
266457,
},
["Acquire Alchemist Phase Exclusion Aura Cancel"] = {
266458,
},
["Trait d’effroi"] = {
266460,
288966,
288970,
289972,
289973,
1307184,
},
["Absorption d’azérite"] = {
266461,
267647,
267655,
267656,
268335,
268340,
269702,
269704,
270330,
277418,
278126,
284236,
284976,
284977,
284978,
284979,
},
["Ping Sezahjin"] = {
266462,
},
["Assaut au canon"] = {
266464,
},
["Invocation d’excroissance osseuse"] = {
266468,
},
["Lentille mortelle"] = {
266474,
266475,
266478,
266482,
266485,
266489,
266724,
268202,
268203,
},
["Invocation d’essaim"] = {
266476,
266477,
},
["Technique d’invocation d’essaim"] = {
266481,
},
["Voler le chapeau du chef"] = {
266484,
},
["Infusion : bataille"] = {
266486,
},
["Explain to Ashton Credit"] = {
266487,
},
["Infusion : intelligence"] = {
266488,
},
["Infusion : robustesse"] = {
266490,
},
["Essence de tempête"] = {
266491,
293271,
293280,
293283,
293284,
293285,
293295,
293297,
293300,
293366,
},
["Ashton spoken to Credit"] = {
266492,
},
["Infusion : sagesse"] = {
266496,
},
["Wisp Visual"] = {
266497,
},
["Éclat d’âme surpuissant"] = {
266504,
},
["Griffe étripeuse"] = {
266505,
289848,
374865,
396476,
1258136,
},
["Réinitialisation d’éclat d’âme"] = {
266507,
},
["Consommer la charge"] = {
266512,
},
["Assaut coordonné"] = {
266779,
360952,
360969,
361735,
361736,
361738,
377572,
1249769,
1249986,
1249989,
},
["Spawn Silithid Warrior"] = {
266913,
},
["Invocation de destrier de Portvaillant"] = {
266914,
},
["Saurid Surprise Wrap Up"] = {
266915,
266916,
},
["Doug Test - Rep Bar"] = {
266919,
},
["Cœur sauvage"] = {
266921,
},
["Monture subadulte"] = {
266922,
},
["Albatros bourbeux"] = {
266925,
},
["Surcharge d’électrochoc"] = {
266927,
},
["Benjin impossible à marquer"] = {
266928,
},
["Totem Tell Player To Create Area Trigger"] = {
266930,
},
["Waouh !"] = {
266931,
},
["Globules d’azérite"] = {
266936,
279955,
279956,
279958,
},
["Flairé !"] = {
266938,
},
["Débarouler"] = {
266939,
266940,
266941,
266951,
267494,
429117,
429120,
429124,
429128,
429930,
1305749,
1305752,
1310760,
1310761,
},
["Foudre volée"] = {
266945,
},
["Fente vicieuse"] = {
266946,
266947,
334939,
334942,
334945,
334953,
389054,
389055,
},
["Tenue de parade de Mort-aux-Dents"] = {
266950,
},
["Tenue de parade des Soutaillons"] = {
266952,
},
["Criminel porté"] = {
266955,
},
["Tell Cleardawn to go back to Mayor"] = {
266956,
},
["Blood Gate Cinematic"] = {
266958,
266959,
},
["Making Alchemical Fire Failed: Jumping"] = {
266960,
},
["Saurid Quest Invisibility 1"] = {
266961,
},
["Brûle"] = {
266963,
266964,
},
["Fiole odorante"] = {
266966,
267232,
},
["Infusé par la tempête"] = {
266980,
278583,
},
["Invocation de Carnage"] = {
266983,
},
["Tirer la corde"] = {
266984,
},
["Collecte d’eau"] = {
266986,
431693,
},
["Statue renversée"] = {
266987,
266997,
},
["Rayon de statue"] = {
266990,
},
["Reverse Cast Statue Beam"] = {
266991,
},
["Brawl Intro Conversation"] = {
266995,
281338,
},
["Explosion de coups de poing"] = {
267000,
267001,
},
["Lame de faille"] = {
267005,
},
["Cosmetic - SitGround and Cry Breakable"] = {
267006,
},
["Cry (Upper Body) Breakable Effect"] = {
267007,
},
["Ralentir le cheval"] = {
267011,
},
["Impact de statue"] = {
267012,
},
["Feign Death With Reverse Death AnimKit After"] = {
267016,
},
["Event - Treadward Appears"] = {
267017,
268000,
},
["Power Bar Test"] = {
267021,
},
["Stranglevignes"] = {
267024,
267039,
},
["Piège à animaux"] = {
267025,
267042,
},
["Fleur gigantesque"] = {
267026,
267043,
},
["Lanterne brillante"] = {
267028,
267044,
},
["Graine luminescente"] = {
267029,
267040,
},
["Caisse lourde"] = {
267030,
267041,
286791,
},
["Étripé"] = {
267032,
},
["Murmures de puissance"] = {
267034,
267037,
},
["Expectoration"] = {
267035,
},
["Porte cognée"] = {
267036,
267073,
267074,
267075,
267076,
267078,
267679,
267681,
},
["Invocation d’un subadulte"] = {
267046,
},
["Éclat de faille"] = {
267052,
},
["Sabres ténébreux"] = {
267054,
270565,
},
["Shadowy Sabers - Visual"] = {
267056,
},
["Void Creature - Whirlwind - Area Trigger"] = {
267061,
},
["Failure: Aura Removal Delay"] = {
267062,
},
["Failure: Aura Cancellation"] = {
267063,
},
["Invocation d’une engeance du Vide"] = {
267065,
},
["Ouverture de la faille instable"] = {
267067,
},
["Heart of Azeroth Scene (DNT)"] = {
267070,
268798,
},
["Chancre de G’huun"] = {
267080,
267103,
274723,
274725,
},
["Suite de Marées"] = {
267081,
276135,
},
["Déplacement jusqu’à l’arène"] = {
267082,
},
["Suite de Bourrasques"] = {
267083,
276123,
},
["Minigame Failure Visual"] = {
267084,
},
["Suite de Fonds"] = {
267085,
276176,
},
["Suite de Blocus"] = {
267087,
276202,
},
["Ping Sub"] = {
267093,
},
["Ping Vulpera Boss Fight Allies - End Fight"] = {
267106,
},
["Création de fief : Zandalar"] = {
267109,
},
["Feu soudain"] = {
267115,
},
["Traces de pas"] = {
267119,
},
["Plus près"] = {
267128,
},
["Tenir le marteau"] = {
267132,
279952,
1265374,
1312024,
},
["Donner un coup de pied à la bouteille"] = {
267135,
},
["Invocation d’un mécanotrotteur"] = {
267136,
},
["Jet de pièces"] = {
267138,
},
["Blindage"] = {
267140,
267141,
},
["Invocation d’un véhicule ptérreurdactyle"] = {
267142,
},
["Invocation de Raal et Ata"] = {
267143,
},
["Aura de Raal"] = {
267147,
267148,
267149,
},
["Transfuge trouvé"] = {
267150,
},
["Sombre inspiration"] = {
267157,
274264,
},
["Gueule cruelle"] = {
267170,
270569,
},
["Force démoniaque"] = {
267171,
},
["Ping d’achèvement"] = {
267173,
},
["Requin mort"] = {
267174,
},
["Tortollan Child Reaction"] = {
267175,
},
["SCS - SQL"] = {
267176,
},
["Petit élémentaire en bouteille"] = {
267177,
},
["Placement de l’encens"] = {
267183,
},
["Projectile de jet de pièces"] = {
267185,
},
["Colère du tigre"] = {
267188,
267254,
},
["Rayon cosmétique d’invocation de lanceur de sorts anub’ar"] = {
267191,
},
["Spawn Nerubian Caster"] = {
267192,
278194,
278196,
},
["Explosion de baril rouge"] = {
267193,
272708,
},
["Invocation d’un canon"] = {
267200,
},
["Bandage en lin battu par les marées"] = {
267201,
},
["Bandage des abysses"] = {
267202,
},
["Lance-fléaux bilieux"] = {
267211,
267212,
267213,
282248,
},
["Âmes sacrifiées"] = {
267214,
272591,
},
["Consomption démoniaque"] = {
267215,
267971,
267972,
},
["Validate Isle 1 Complete"] = {
267219,
},
["Kneel/Use Standing Channel"] = {
267221,
},
["Charme apaisant"] = {
267223,
267224,
267225,
},
["N'Zoth Stalker Transform"] = {
267236,
},
["N'Zoth Ability Stalker Transform"] = {
267238,
},
["Collecte du parchemin"] = {
267240,
},
["8.0 Carry Planks"] = {
267243,
},
["Zandalar Forever - Closing Scene"] = {
267245,
267247,
283883,
289366,
},
["Despawn Silithid Warrior"] = {
267249,
},
["Bombardement aérien de vaisseau"] = {
267250,
267289,
267378,
},
["Jet d’azérite"] = {
267252,
},
["Mur de terre"] = {
267256,
},
["Tenir le butin"] = {
267263,
},
["Largage du butin"] = {
267265,
},
["Kua’fon"] = {
267270,
301841,
},
["Murmure de Jani"] = {
267272,
},
["Loup redoutable mag’har"] = {
267274,
},
["Obstacle : chariot"] = {
267281,
281615,
},
["Obstacle touché"] = {
267286,
},
["Téléportation au début"] = {
267294,
342669,
},
["Invocation de chien fantôme"] = {
267296,
},
["FTB"] = {
267297,
},
["Retour de la flotte"] = {
267298,
},
["Appel de l’abysse"] = {
267299,
267304,
267306,
},
["Obstacle : planche"] = {
267307,
},
["Éruption abyssale"] = {
267310,
267311,
},
["Puissance du Vide"] = {
267312,
301643,
301644,
432225,
432226,
1241715,
},
["Maîtrise : Jugement du généralissime"] = {
267316,
},
["Nazmir Template Fix"] = {
267317,
},
["Barge kultirassienne"] = {
267320,
},
["Obstacle : tas de bois"] = {
267323,
},
["Dé pipé - Maîtrise"] = {
267325,
267326,
},
["Dé pipé - Hâte"] = {
267327,
267329,
},
["Dé pipé - Coup critique"] = {
267330,
267331,
},
["Dé équilibré de Sweete"] = {
267337,
274835,
},
["Annulation de Parchemin de combustion"] = {
267338,
},
["Tir de Priscilla"] = {
267339,
},
["Rempart de Vorrik"] = {
267347,
},
["Colère de Vorrik"] = {
267349,
},
["Bière des Soutaillons"] = {
267351,
281357,
},
["Obstacle : tonneau"] = {
267355,
281617,
},
["Invocation d’un orbe de foudre"] = {
267356,
},
["Boute-en-train des Soutaillons"] = {
267358,
},
["Étreinte de la cité engloutie"] = {
267360,
267425,
267442,
267444,
267542,
274556,
278209,
},
["Recharge de Vorrik"] = {
267361,
},
["Communion voilée"] = {
267362,
},
["[NOT USED] Lightning Orb Collector"] = {
267366,
},
["Silence des Loas"] = {
267369,
},
["Étreinte de la forêt"] = {
267374,
},
["Miel collant"] = {
267375,
267379,
267399,
438980,
438997,
439003,
439005,
},
["Pierre de foyer zuldazari"] = {
267381,
},
["Image du seigneur Chantorage"] = {
267384,
},
["Interaction (invocation du Krolusk de Korphek)"] = {
267386,
},
["Tenir une chope de mendiant"] = {
267387,
},
["Witch Doctor Summon Visual"] = {
267388,
},
["Headhunter Summon Visual"] = {
267394,
},
["Berserker Summon Visual"] = {
267395,
},
["Cosmetic Pistol"] = {
267396,
},
["Pavise (DNT)"] = {
267400,
},
["Highlander (DNT)"] = {
267401,
},
["Glande à venin nocif"] = {
267402,
},
["AOE Knockback + Eject All Passengers"] = {
267403,
},
["Haymaker  (DNT)"] = {
267405,
},
["AOE Knockback"] = {
267411,
279950,
},
["Cosmetic Missile Transform"] = {
267413,
},
["Téléportation de la cible vers soi"] = {
267414,
267415,
319517,
},
["Kill Credit to Tap List"] = {
267416,
},
["Brouette de choux"] = {
267417,
281626,
},
["Kill Credit AOE"] = {
267420,
},
["Invocation de la projection de Jangalar - Ben’jin"] = {
267421,
},
["Boss 1 Assist"] = {
267422,
},
["Cradle Baby"] = {
267424,
},
["Cradle Cat"] = {
267426,
},
["Cradle Basket"] = {
267429,
},
["Canalisation de brutosaure"] = {
267431,
},
["Activation du méca"] = {
267433,
1213893,
},
["Send Witches on their way"] = {
267436,
},
["Boss 2 Assist"] = {
267437,
},
["Invocation de la projection de Jangalar - Maka’fon"] = {
267440,
269497,
},
["Hache dentelée"] = {
267441,
407120,
456653,
},
["Conduire le méca"] = {
267443,
},
["Waycrest Manor - Horde Intro RP"] = {
267446,
},
["JKL - Grow"] = {
267450,
},
["Ride Battle Krolusk - Player (Reverse Cast)"] = {
267451,
},
["Krolusk de bataille"] = {
267456,
272731,
},
["Waycrest Manor - Alliance Intro RP Part 01"] = {
267460,
},
["Lumière du protecteur"] = {
267461,
},
["Éruption putréfiée"] = {
267462,
},
["Mort par électrocution"] = {
267463,
},
["Waycrest Manor - Alliance Intro RP Part 02"] = {
267469,
},
["Étincelles résiduelles"] = {
267473,
267483,
267484,
267493,
268598,
271297,
273233,
273234,
273235,
273240,
274564,
274568,
281428,
1225638,
},
["Summon Debris Pile (PH)"] = {
267475,
},
["Un X marque l’emplacement"] = {
267481,
333403,
},
["Destruction FX"] = {
267485,
},
["Reflet glacial"] = {
267487,
267488,
},
["Archéologie de Zandalar"] = {
267490,
},
["Berserker Assist Teleport"] = {
267491,
},
["Déflagration d’hydromel"] = {
267492,
267507,
},
["Artisanat de Zandalar"] = {
267498,
},
["Cancel Elemental Aura"] = {
267502,
},
["Les mille gueules"] = {
267509,
278827,
278830,
278834,
},
["Waycrest Manor - First Boss Defeated (Alliance)"] = {
267510,
},
["Waycrest Manor - First Boss Defeated (Horde)"] = {
267512,
},
["Waycrest Manor - Second Boss Defeated (Alliance)"] = {
267514,
},
["Waycrest Manor - Second Boss Defeated (Horde)"] = {
267516,
},
["Waycrest Manor - Third Boss Defeated (Alliance)"] = {
267518,
},
["Téléportation d’aide de féticheur"] = {
267519,
273050,
},
["Waycrest Manor - Third Boss Defeated (Both)"] = {
267520,
},
["Vague tranchante"] = {
267522,
267523,
305348,
456302,
1252798,
},
["La cité engloutie"] = {
267524,
267525,
},
["Cosmetic - WABound01 (With Shackles) Breakable"] = {
267527,
462839,
},
["Application de charge"] = {
267529,
},
["Bénédiction de la nature"] = {
267530,
343043,
343047,
343048,
},
["Tourbillonnement de lames"] = {
267531,
267533,
272374,
272377,
272397,
},
["Griffes de miel"] = {
267532,
},
["Stupeur"] = {
267534,
},
["Korthek's Lightning Aura"] = {
267536,
},
["Vérification de la progression"] = {
267538,
},
["Kill Credit to Player"] = {
267539,
267540,
275739,
275750,
278461,
327938,
327939,
340862,
345221,
1242144,
1242145,
},
["Kul Tiran Cannon Visual"] = {
267541,
},
["Raquer"] = {
267546,
},
["Fonds insuffisants"] = {
267547,
},
["Sillage du léviathan"] = {
267548,
},
["Essaim de frelons"] = {
267550,
},
["Présence divine perturbante"] = {
267552,
268275,
},
["Frénésie de pollen"] = {
267553,
},
["_JKL - Item Enchantment Test"] = {
267554,
},
["_JKL - Item Enchantment Test - Enchantment A"] = {
267555,
},
["Déchiqueteur"] = {
267562,
351976,
375420,
},
["Camp de secourisme"] = {
267563,
},
["Mage gnome"] = {
267564,
},
["Boulets de canon"] = {
267565,
},
["Shredder Credit"] = {
267566,
},
["Waycrest Manor - Waycrests Defeated (Horde)"] = {
267595,
267609,
},
["Disc Boss Phase One Token Dummy"] = {
267596,
},
["Waycrest Manor - Waycrests Defeated (Alliance)"] = {
267597,
},
["Disc Boss Default Token Dummy"] = {
267599,
},
["Disc Boss Phase Mythic  Token Dummy"] = {
267600,
},
["Réussite du haut fait"] = {
267613,
270325,
333096,
1276229,
},
["Purifier la branche"] = {
267614,
},
["Gelée décapante"] = {
267616,
},
["Drain des fluides"] = {
267618,
334748,
334749,
338690,
},
["Téléportation : Silithus"] = {
267619,
269799,
453374,
},
["Vengeance divine"] = {
267620,
267621,
267975,
},
["AI Cast - Destroy Suppression Gate"] = {
267623,
},
["Destruction de la porte de suppression"] = {
267624,
},
["Surging Darkness Energy Bar"] = {
267625,
267629,
},
["Marque de cendres"] = {
267627,
},
["Manoir Malvoie - Arrivée de Gorak Tul"] = {
267628,
},
["Expéditions de Magni"] = {
267630,
},
["Kill Credit: Iron"] = {
267632,
275921,
},
["Enlever"] = {
267633,
},
["Carapace-Salée"] = {
267634,
},
["Intro de Nazmir terminée"] = {
267635,
},
["Rituel de tempête"] = {
267636,
267640,
267644,
271037,
},
["Portail ténébreux - Visuel"] = {
267638,
},
["Brûlure de la corruption"] = {
267639,
1311956,
},
["Invocation d’une faille ténébreuse"] = {
267641,
},
["Projectiles d’orgue"] = {
267643,
267646,
},
["Éclat ténébreux"] = {
267645,
},
["Antremont se joint au combat"] = {
267651,
267652,
},
["Grix travaille à la forge"] = {
267653,
},
["Mort du fongimancien"] = {
267654,
},
["Contagion impure"] = {
267657,
267659,
267660,
},
["Grix travaille à l’enclume"] = {
267658,
281608,
},
["Appel de péon"] = {
267661,
474284,
},
["Gisements de fer"] = {
267662,
},
["Portail : Zuldazar"] = {
267663,
268778,
271204,
299895,
},
["Vitesse vitale"] = {
267665,
},
["Charge d’Antremont"] = {
267668,
267670,
},
["Transformation de projectile cosmétique"] = {
267669,
},
["Vents de la guerre"] = {
267671,
269214,
270675,
},
["Correction du modèle de Nazmir"] = {
267673,
},
["Griffes d’épines"] = {
267676,
},
["Brumes aveuglantes"] = {
267682,
},
["Veines d’azérite"] = {
267683,
270673,
270674,
283311,
},
["Conversation de fin de poursuite"] = {
267689,
},
["Désordre géant"] = {
267690,
},
["Priscilla - Tête qui parle 1"] = {
267691,
},
["Priscilla - Tête qui parle 2"] = {
267692,
},
["Priscilla - Tête qui parle 3"] = {
267693,
},
["Waycrest Manor - Lady Waycrest Approach Conversation"] = {
267694,
},
["Porte des boulets de canon"] = {
267695,
273601,
275815,
},
["Waycrest Manor - Gorak Tul Defeated"] = {
267696,
},
["Arena Leash Area Trigger 100 yds / 80 yds"] = {
267699,
},
["Regard de G’huun"] = {
267700,
275160,
},
["Protection de laisse"] = {
267701,
},
["Crédit de Clonk"] = {
267703,
},
["Crédit de Fixi"] = {
267704,
},
["Crédit de Kane"] = {
267705,
},
["Crédit de Klause"] = {
267706,
},
["Ouverture du cercueil"] = {
267758,
271290,
},
["Avertissement de protection à distance"] = {
267760,
},
["Hache effroyable"] = {
267762,
284740,
284781,
290955,
},
["Décharge abjecte"] = {
267763,
},
["Se débattre"] = {
267764,
},
["Apprendre escale : bac - Station du Point de l’Est"] = {
267765,
},
["Base cosmétique de Vide saumâtre"] = {
267766,
},
["Rituel de momification"] = {
267770,
267834,
},
["Réserves de fer"] = {
267773,
282551,
},
["Ajout du décompte - Nova de l’ombre"] = {
267776,
267777,
},
["Arena Leash Area Trigger 70 yds / 50 yds"] = {
267779,
},
["Projectile de Hâte arcanique"] = {
267780,
},
["Xun Xun Question Credit"] = {
267781,
},
["Hérissé d’essence"] = {
267784,
281186,
},
["Tir effroyable"] = {
267786,
},
["Frappe assainissante"] = {
267787,
},
["Corruption d’azérite"] = {
267788,
267921,
268351,
271960,
272044,
272174,
275981,
276067,
},
["Chaloupe kultirassienne"] = {
267794,
270468,
271202,
277551,
},
["Tir embrasé"] = {
267796,
},
["Avertissement d’autodestruction"] = {
267804,
},
["Bot AI Regroup Advert"] = {
267808,
},
["Grille de défense"] = {
267810,
267821,
267831,
267832,
267833,
279687,
279692,
},
["Cosmetic Dark Etching"] = {
267811,
267812,
},
["Hôte de sang"] = {
267813,
268099,
268103,
},
["Occupant de la 1re salle"] = {
267814,
},
["Noir dessein"] = {
267815,
267816,
268074,
269507,
},
["Occupant de la 2e salle"] = {
267817,
},
["Déflagration tranchante"] = {
267818,
},
["Occupant de la 3e salle"] = {
267819,
},
["Chant de Nahjeen"] = {
267822,
},
["Blessure d’azérite"] = {
267823,
285629,
},
["Balafre de l’âme"] = {
267824,
},
["Cosmetic - WAHang01 (With Shackles) Breakable"] = {
267827,
},
["Bouteille de Zauljin"] = {
267828,
},
["Bénédiction de la tempête"] = {
267830,
},
["Lier la clé mythique au donjon Fourré Sombrecœur"] = {
267835,
},
["Vent contraire"] = {
267836,
267838,
267841,
267842,
273706,
},
["Repoussement de grotte"] = {
267837,
},
["Marquer comme mauvais"] = {
267843,
1316988,
},
["Lier la clé mythique au donjon Bastion du Freux"] = {
267846,
},
["Lier la clé mythique au donjon Cathédrale de la Nuit éternelle"] = {
267847,
},
["Lier la clé mythique au donjon La cour des Étoiles"] = {
267848,
},
["Lier la clé mythique au donjon L’Œil d’Azshara"] = {
267849,
},
["Lier la clé mythique au donjon Salles des Valeureux"] = {
267850,
},
["Lier la clé mythique au donjon La Gueule des âmes"] = {
267851,
},
["Lier la clé mythique au donjon Karazhan : bas"] = {
267852,
},
["Lier la clé mythique au donjon Karazhan : sommet"] = {
267853,
},
["Lier la clé mythique au donjon Siège du triumvirat"] = {
267854,
},
["Lier la clé mythique au donjon L’Arcavia"] = {
267855,
},
["Lier la clé mythique au donjon Caveau des Gardiennes"] = {
267856,
},
["Régler le niveau de la clé mythique sur 15"] = {
267857,
},
["Régler le niveau de la clé mythique sur 16"] = {
267858,
},
["Régler le niveau de la clé mythique sur 17"] = {
267860,
},
["Régler le niveau de la clé mythique sur 18"] = {
267861,
},
["Régler le niveau de la clé mythique sur 19"] = {
267862,
},
["Régler le niveau de la clé mythique sur 20"] = {
267863,
},
["Régler le niveau de la clé mythique sur 21"] = {
267864,
},
["Régler le niveau de la clé mythique sur 22"] = {
267865,
},
["Régler le niveau de la clé mythique sur 23"] = {
267866,
},
["Régler le niveau de la clé mythique sur 24"] = {
267867,
},
["Régler le niveau de la clé mythique sur 25"] = {
267868,
},
["Régler le niveau de la clé mythique sur 26"] = {
267869,
},
["Régler le niveau de la clé mythique sur 27"] = {
267870,
},
["Régler le niveau de la clé mythique sur 28"] = {
267871,
},
["Régler le niveau de la clé mythique sur 29"] = {
267872,
},
["Régler le niveau de la clé mythique sur 30"] = {
267873,
},
["Heaume de récupération"] = {
267876,
},
["Portail : Boralus"] = {
267877,
268969,
281400,
288621,
299651,
},
["En route"] = {
267879,
},
["Ferme-blessures"] = {
267880,
269085,
270677,
},
["Guérison concentrée"] = {
267882,
272258,
272260,
},
["Sauveur"] = {
267883,
269108,
270679,
441149,
441150,
441151,
},
["Frisson tonifiant"] = {
267884,
272275,
272276,
272428,
272436,
},
["Récupération éphémère"] = {
267886,
272570,
272572,
289362,
},
["Espace de rapidité"] = {
267888,
267890,
267891,
267902,
},
["Présages bénis"] = {
267889,
271818,
271843,
280052,
},
["Croissance synergiste"] = {
267892,
272089,
272090,
272091,
272092,
272093,
272094,
272095,
},
["Ping Bilgewater"] = {
267893,
},
["Jeter la dynamite"] = {
267895,
273385,
},
["Enchaînement entravant"] = {
267899,
},
["Dynamite Trigger"] = {
267900,
},
["Bénédiction de Côtefer"] = {
267901,
},
["Espace de renforcement"] = {
267903,
267904,
267905,
267952,
268186,
272001,
272002,
},
["Zombie Appear (DNT)"] = {
267906,
267908,
267909,
267910,
},
["Cœur d’Azeroth"] = {
267913,
268338,
271170,
271184,
271378,
275824,
275825,
275828,
277253,
277282,
277286,
277287,
277293,
277336,
277384,
277412,
277413,
277419,
277442,
280027,
283189,
285628,
285630,
285649,
285651,
285657,
292125,
292126,
292136,
295053,
296709,
301991,
302869,
302908,
305260,
305270,
311981,
471443,
1264161,
1264163,
},
["Siphonner un urtijet"] = {
267917,
267918,
},
["Gardien éternel"] = {
267922,
267923,
269351,
269361,
},
["Repos éternel"] = {
267924,
},
["Parchemin en peau de tortue luth"] = {
267925,
},
["Alpha Flagging Area Trigger Script"] = {
267927,
},
["Bâton"] = {
267928,
},
["Protections magiques de défense"] = {
267931,
},
["Départ du bac"] = {
267932,
},
["Cosmetic Lord Waycrest Knockdown"] = {
267937,
},
["Ping Miranda"] = {
267939,
},
["Urok Dreadtick Burst (DNT)"] = {
267940,
},
["Relancer les défenses"] = {
267957,
},
["Prochain tunnel de vent : Est"] = {
267967,
},
["Prochain tunnel de vent : Ouest"] = {
267968,
},
["Essence entrelacée"] = {
267979,
},
["Aura de défense"] = {
267981,
},
["Regard protecteur"] = {
267982,
},
["Invocation du prince Malchezaar"] = {
267986,
},
["Invocation : Satyre illidari"] = {
267987,
},
["Invocation : chien de l’enfer vicieux"] = {
267988,
},
["Invocation : yeux de Gul’dan"] = {
267989,
},
["Invocation : terreur du Vide"] = {
267991,
},
["Invocation : fléau bilieux"] = {
267992,
},
["Invocation : sombredogue"] = {
267996,
},
["Invocation : ur’zul"] = {
268001,
},
["Dissolution de portail de Néant"] = {
268002,
272443,
281311,
},
["Grimper au mur"] = {
268003,
},
["Charmer le serpent"] = {
268008,
},
["Électrocution"] = {
268020,
396553,
396556,
},
["Électrocuté"] = {
268021,
413567,
},
["Réserves de fer récupérables"] = {
268026,
},
["Eaux dévastatrices"] = {
268028,
268029,
287521,
287522,
287524,
440296,
440297,
},
["Rapides guérisseurs"] = {
268030,
},
["Krag’wa le Terrible (abandonner)"] = {
268032,
},
["Bercer le panier"] = {
268034,
268057,
268058,
268060,
268083,
},
["Bogues de spores persistantes"] = {
268035,
268062,
268068,
278708,
},
["Ajouter l’affixe Tyrannique à la clé mythique"] = {
268036,
},
["Ajouter l’affixe Fortifié à la clé mythique"] = {
268037,
},
["Ajouter l’affixe Grouillant à la clé mythique"] = {
268038,
},
["Ajouter l’affixe Volcanique à la clé mythique"] = {
268039,
},
["Ajouter l’affixe Fébrile à la clé mythique"] = {
268040,
},
["Ajouter l’affixe Déchaîné à la clé mythique"] = {
268041,
},
["Ajouter l’affixe Nécrotique à la clé mythique"] = {
268042,
},
["Âmes ardentes"] = {
268045,
268047,
},
["Ajouter l’affixe Galvanisant à la clé mythique"] = {
268049,
},
["Ancre de lien"] = {
268050,
268059,
},
["Ajouter l’affixe Aggravé à la clé mythique"] = {
268051,
},
["Ajouter l’affixe Sanguin à la clé mythique"] = {
268052,
},
["Ajouter l’affixe Sismique à la clé mythique"] = {
268053,
},
["Ajouter l’affixe Explosif à la clé mythique"] = {
268055,
},
["Ajouter l’affixe Détonant à la clé mythique"] = {
268056,
},
["Téléportation vers Nazmir"] = {
268064,
274186,
},
["Cancel Summons (DNT)"] = {
268066,
284562,
284607,
287445,
287452,
},
["Maintien de l’esprit de Torga"] = {
268069,
},
["Tell Cesi to Move into Cove"] = {
268073,
},
["Aura d’apathie"] = {
268077,
268080,
},
["Aura d’effroi"] = {
268085,
268086,
268088,
272619,
340870,
340872,
},
["Communier"] = {
268094,
424689,
424696,
424748,
424749,
424884,
424885,
427386,
427396,
430931,
436699,
},
["Erreur - Trop de fer"] = {
268096,
},
["Erreur - Pas de fer à extraire"] = {
268101,
},
["X-P100Z"] = {
268128,
268282,
},
["Kaja’Cola bien frais"] = {
268129,
268130,
},
["Rétrécissement"] = {
268131,
284168,
289574,
396234,
401074,
465157,
},
["Force déclinante"] = {
268140,
268144,
},
["Cleanup Rope Cannnon"] = {
268153,
},
["Carry Treasure Chest (Zandalari, Iron)"] = {
268158,
},
["Canon à grappin"] = {
268167,
269993,
},
["Invocation de canon"] = {
268169,
268201,
},
["Tourment rituel"] = {
268170,
268672,
},
["Rituel de tourment"] = {
268171,
268673,
},
["Carry Gold Nugget (Large)"] = {
268172,
},
["Vrilles de corruption"] = {
268174,
},
["Saccageur du Vide"] = {
268175,
},
["Carry Statue (Mogu Golden)"] = {
268179,
},
["Espace de rapidité mineure"] = {
268183,
268184,
},
["Vaporisation de glace"] = {
268185,
280604,
1214776,
},
["Bigorneau saumâtre"] = {
268191,
},
["Rituel du vent"] = {
268195,
274440,
297981,
298006,
},
["Cascade saumâtre"] = {
268197,
},
["Corruption tenace"] = {
268198,
},
["Éclosion d’œufs verts"] = {
268199,
},
["Éclosion d’œufs bruns"] = {
268200,
},
["Lire les parchemins"] = {
268205,
},
["Portail sinistre"] = {
268208,
},
["Espace de renforcement mineur"] = {
268211,
268212,
},
["General Trigger 'A\" (Self and Summons - 50 Yds)"] = {
268213,
},
["Le Roc"] = {
268215,
},
["Creuser le sable"] = {
268225,
},
["Carry Treasure Chest (Zandalari, Gold)"] = {
268227,
},
["Balayage cramoisi"] = {
268230,
},
["Recording Location"] = {
268232,
},
["Choc électrisant"] = {
268233,
},
["Gerbe de bile"] = {
268234,
},
["Chauve-souris messagère nazmani"] = {
268235,
268410,
},
["Tempête naufrageuse"] = {
268236,
268239,
268242,
},
["Assourdir"] = {
268240,
1214144,
1214213,
},
["Second Jamboya"] = {
268241,
},
["Rayon défensif d’Uldir"] = {
268245,
268253,
269827,
274921,
275228,
275432,
275441,
275445,
277717,
277742,
277961,
277973,
280436,
281412,
281642,
281644,
284631,
284632,
284633,
},
["Arène extérieure"] = {
268247,
268269,
},
["Summon Stalker that Pings Summoner"] = {
268249,
},
["Phase 2"] = {
268251,
},
["Le Mastodonte"] = {
268258,
268259,
275637,
406527,
406557,
406681,
406687,
406691,
407035,
411605,
411606,
1280946,
1280949,
},
["Invocation d’un rejeton de G’huun"] = {
268262,
268266,
268268,
271813,
},
["Grande blessure d’azérite"] = {
268267,
},
["Accord insupportable"] = {
268271,
268278,
},
["Wracking Bolt Ping"] = {
268272,
},
["Choc benthique"] = {
268273,
268276,
268279,
},
["Lancer de nourriture pourrie"] = {
268274,
},
["Force de la pureté"] = {
268286,
},
["Récupération des plaques d’identification"] = {
268295,
271936,
},
["Mordre l’intendant"] = {
268297,
},
["Start Wave Event"] = {
268302,
},
["Ouste !"] = {
268303,
407808,
445247,
1262849,
1298258,
},
["Abaissement"] = {
268304,
},
["Cadence discordante"] = {
268306,
268307,
268308,
},
["Ténèbres sans fin"] = {
268309,
},
["Faveur de mande-trombe"] = {
268311,
268314,
281651,
},
["Semblance fluctuante"] = {
268312,
274305,
},
["Dévoration de raptor"] = {
268313,
},
["Éruption de miel"] = {
268316,
},
["Déchirer l’esprit"] = {
268317,
},
["Toucher des noyés"] = {
268322,
312537,
},
["Vol des bourdons"] = {
268330,
268331,
268333,
268334,
417848,
},
["Cosmetic - WAHang01 (With Shackles + Chain) Breakable"] = {
268342,
},
["Stase cristalline"] = {
268343,
},
["Suppression d’azérite"] = {
268345,
},
["Mètre ruban"] = {
268349,
},
["Fureur de la mer"] = {
268350,
},
["NLC Game Object Test"] = {
268360,
},
["Charge excavatrice"] = {
268361,
268362,
268363,
268364,
268365,
280454,
418807,
418808,
},
["En vol ?"] = {
268372,
},
["Voler, c’est dur"] = {
268374,
},
["Détection mentale"] = {
268375,
},
["Invocation de Brann"] = {
268376,
268377,
285073,
},
["Dark Young Summon Cosmetics"] = {
268381,
},
["Tentacle  Summon Cosmetics"] = {
268382,
},
["Ping Dread Captain"] = {
268383,
},
["Abandon Quest: Out Like Flynn"] = {
268384,
},
["Restes contagieux"] = {
268385,
268387,
},
["Activer l’extracteur"] = {
268389,
285835,
285853,
},
["Cleanup Water Bucket"] = {
268390,
},
["Assaut mental"] = {
268391,
296537,
},
["Pêche sur sable"] = {
268395,
},
["Reverse Cast Ride Vehicle, Seat 3"] = {
268396,
},
["Template Secondary Stat Proc"] = {
268399,
},
["Template Secondary Stat Buff"] = {
268400,
},
["Template Primary Stat Proc"] = {
268401,
},
["Template Primary Stat Buff"] = {
268402,
},
["Conduire l’embarcation"] = {
268407,
272323,
},
["Canon à main Réduc-tir"] = {
268409,
},
["Réduc-tir"] = {
268411,
},
["Passer en force"] = {
268415,
268417,
473214,
},
["Canon à sable"] = {
268422,
},
["Éjection de l’embarcation"] = {
268425,
},
["Vehicle - Switch to Seat 7"] = {
268426,
},
["Invocation de Victoria"] = {
268430,
},
["Fortification d’azérite"] = {
268435,
270658,
270659,
},
["Arbalète de frappe-tempête"] = {
268436,
},
["Visage impassible"] = {
268437,
270117,
270654,
},
["Vibrations bénéfiques"] = {
268439,
},
["Cœur de résonance élémentaire"] = {
268441,
},
["Range Check Prevention"] = {
268442,
},
["Salve effroyable"] = {
268443,
268927,
268928,
268933,
268940,
268944,
273557,
273558,
273560,
273561,
273660,
273661,
273662,
273663,
279568,
281393,
324417,
339162,
},
["Protocole de réparation d’urgence"] = {
268444,
1214708,
},
["Chancre rémanent"] = {
268450,
},
["Début de la vague 1"] = {
268451,
},
["Shrapnel Ping"] = {
268457,
272604,
},
["Soif d’aventure"] = {
268462,
},
["Soif d’or"] = {
268464,
},
["Trait de possession"] = {
268465,
268470,
268486,
},
["Soif d’un petit rafraîchissement"] = {
268468,
},
["8.0 Dungeon - Atal'Dazar (City of Gold Exterior) - Bonus Roll Loot - Boss 01"] = {
268471,
},
["8.0 Dungeon - Atal'Dazar (City of Gold Exterior) - Bonus Roll Prompt - Boss 01"] = {
268472,
},
["8.0 Dungeon - Atal'Dazar (City of Gold Exterior) - Bonus Roll Loot - Boss 02"] = {
268476,
},
["8.0 Dungeon - Atal'Dazar (City of Gold Exterior) - Bonus Roll Prompt - Boss 02"] = {
268477,
},
["8.0 Dungeon - Atal'Dazar (City of Gold Exterior) - Bonus Roll Loot - Boss 03"] = {
268478,
},
["8.0 Dungeon - Atal'Dazar (City of Gold Exterior) - Bonus Roll Prompt - Boss 03"] = {
268479,
},
["8.0 Dungeon - Atal'Dazar (City of Gold Exterior) - Bonus Roll Loot - Boss 04"] = {
268480,
},
["8.0 Dungeon - Atal'Dazar (City of Gold Exterior) - Bonus Roll Prompt - Boss 04"] = {
268481,
},
["Invocation d’escortés"] = {
268482,
},
["Lancer de bûche"] = {
268483,
},
["Vieux Ronge-Os"] = {
268490,
},
["Potion volatile"] = {
268494,
284059,
},
["Venin de la vipère"] = {
268501,
268552,
},
["Graine-orage d’ancien"] = {
268503,
273936,
},
["L’heure du thé !"] = {
268504,
},
["Carillon du grand vent"] = {
268506,
268518,
},
["Négocier de la puissance"] = {
268507,
268519,
},
["Relique des Faiseurs"] = {
268508,
268520,
},
["Plongeon dans la boue"] = {
268509,
268526,
},
["Mélodie de la sirène"] = {
268512,
268528,
},
["Service public"] = {
268514,
},
["Spore d’effroi"] = {
268516,
268524,
},
["Intimidateur de Trolls"] = {
268521,
},
["Alguelin de primaliste"] = {
268522,
325687,
},
["Mur de son"] = {
268531,
268532,
314323,
314332,
314384,
},
["Besoins comblés"] = {
268533,
268534,
},
["Clou du spectacle"] = {
268535,
268536,
},
["Éclairs en bouteille"] = {
268544,
},
["Exposition"] = {
268546,
268547,
347142,
},
["Fierté du griffon"] = {
268550,
},
["Ampoule d’huile bouillonnante"] = {
268553,
268554,
},
["Pot de miel lumineux"] = {
268557,
268558,
},
["Perles rituelles de Rikal"] = {
268566,
268567,
},
["Interdiction de fuir"] = {
268582,
},
["Info interactive"] = {
268585,
},
["Combo de lames"] = {
268586,
268587,
268589,
268590,
268591,
269503,
1303205,
},
["Long marcheur"] = {
268594,
270621,
270653,
},
["Rempart des multitudes"] = {
268595,
270655,
270656,
270657,
309366,
},
["Peau de gemmes"] = {
268596,
270576,
270579,
},
["Vitesse vampirique"] = {
268599,
269238,
269239,
270652,
434028,
434029,
},
["Guérison autonome"] = {
268600,
270660,
270661,
309352,
},
["Vision du maître"] = {
268602,
268603,
},
["Affolé par le sang"] = {
268604,
268605,
},
["Catalyseur gobelin"] = {
268607,
},
["PH Crit Buff - Nazmir"] = {
268608,
},
["Manipulateur de toute-puissance"] = {
268609,
268610,
},
["Poison croc-de-fiel"] = {
268611,
},
["Malédiction narcoptère"] = {
268612,
},
["Magie paravol"] = {
268613,
},
["Houle du vaudou"] = {
268616,
268617,
},
["Frénésie de dimeurtrodon"] = {
268619,
268620,
},
["PH Verse Buff - Zuldazar"] = {
268621,
268622,
},
["Morsure du requin"] = {
268623,
268624,
},
["Bombe fumigène d’occupant de la 1re salle"] = {
268625,
},
["Invocation de foreur"] = {
268626,
},
["Reine rouge - Salle un"] = {
268631,
},
["2nd Room Occupant Smoke Bomb"] = {
268634,
},
["3rd Room Occupant Smoke Bomb"] = {
268636,
},
["Red Queen - Room Two"] = {
268637,
284587,
},
["Red Queen - Room Three"] = {
268638,
284592,
},
["Échec de vérification de combat"] = {
268639,
},
["Vérification de combat"] = {
268640,
},
["Tueur de meute de ranishu"] = {
268642,
269038,
},
["Réussite de vérification de combat"] = {
268644,
},
["Wave 2 Start"] = {
268646,
},
["Meute de ranishu"] = {
268647,
},
["Lueur de flamme"] = {
268648,
},
["Courroux des tempêtes"] = {
268653,
268654,
268655,
268656,
268657,
268658,
268659,
268660,
268662,
268663,
268671,
270129,
270130,
270131,
276914,
276915,
276917,
},
["Brûler le canoë"] = {
268666,
},
["Portail vers l’au-delà"] = {
268674,
268685,
},
["Wave 3 Start"] = {
268675,
},
["Canne à pêche des sables"] = {
268692,
},
["Révélation de Zul"] = {
268693,
268738,
},
["Invocation de mouton noir"] = {
268694,
},
["Nourrir les hyènes"] = {
268695,
268802,
},
["Donner une friandise"] = {
268696,
354098,
417648,
},
["Cancel Summon: Black Sheep"] = {
268697,
},
["Apparition de poudre à canon"] = {
268698,
},
["Hub Tour Conversation 04"] = {
268699,
},
["Secousse furieuse"] = {
268702,
268704,
},
["Trigger Dive Bomb"] = {
268711,
},
["Chapelet de bombes"] = {
268712,
268713,
271171,
},
["Piloter le bateau de Jamboya"] = {
268716,
268881,
},
["NOT USED"] = {
268719,
272714,
276704,
276706,
306207,
319936,
319939,
323410,
325023,
327890,
327892,
327894,
339972,
340112,
340116,
423037,
438768,
460616,
},
["Bateau de Jamboya"] = {
268720,
},
["Seat 1 Jamboya's Boat"] = {
268726,
268729,
},
["Summon First Mate Jamboya Guardian"] = {
268731,
},
["Send Event - Pirates Swim to Boat"] = {
268733,
},
["Attaque de la Horde"] = {
268750,
275098,
},
["Disparition de Victoria"] = {
268751,
},
["Angle presque mort"] = {
268756,
268758,
268769,
},
["Conversation: Enter Harbormaster's Office"] = {
268759,
},
["_JKL - Spawn Spell Test"] = {
268760,
},
["Torrent tourbillonnant"] = {
268768,
268779,
},
["Sauter par-dessus bord"] = {
268770,
},
["Longue-vue de capitaine de l’effroi"] = {
268771,
},
["Despawn Victoria & Taelia"] = {
268773,
},
["Munition instable"] = {
268774,
268963,
268976,
268986,
268995,
269015,
},
["Armure de bataille amani"] = {
268776,
},
["Portail : salle de la Communion"] = {
268780,
},
["Éjection du capitaine du bateau"] = {
268784,
},
["Transmutation : ennemi en masse visqueuse"] = {
268791,
268797,
},
["Transporter un sac de grain"] = {
268799,
279563,
1232067,
},
["Conversation: First Dirt Pile Removed"] = {
268806,
},
["Mutation instable"] = {
268810,
374365,
374372,
376199,
376212,
376278,
408788,
409876,
},
["Drustvar Dungeon WQ Controller"] = {
268814,
},
["Sang enrichi en azérite"] = {
268815,
},
["Canalisation d’azérite"] = {
268817,
},
["Aura effroyable"] = {
268819,
},
["Leap 01"] = {
268820,
},
["Waycrest Manor - WQ Conversation 01 (Alliance)"] = {
268823,
},
["Waycrest Manor - WQ Conversation 02 (Alliance)"] = {
268824,
},
["Souffle de récupération"] = {
268826,
268848,
269498,
},
["Waycrest Manor - WQ Conversation 03 (Alliance)"] = {
268827,
},
["Sang de mes ennemis"] = {
268828,
268836,
},
["Waycrest Manor - WQ Conversation 01 (Horde)"] = {
268829,
},
["Waycrest Manor - WQ Conversation 02 (Horde)"] = {
268832,
},
["Conversation: Cyrus Scene"] = {
268834,
},
["Waycrest Manor - WQ Conversation 03 (Horde)"] = {
268835,
},
["Affection ténébreuse"] = {
268837,
},
["Sac à dos rempli de dynamite"] = {
268838,
},
["Traite effectuée"] = {
268840,
},
["Temp Phase Aura (DNT)"] = {
268841,
},
["Mauvaise chèvre !"] = {
268845,
},
["Lame échoïque"] = {
268846,
473261,
},
["Disparition de Taelia"] = {
268847,
},
["Navigation polyvalente"] = {
268852,
268854,
268855,
268856,
268878,
268879,
},
["Clone de sang vicié"] = {
268853,
268871,
268875,
},
["Aile rapide"] = {
268857,
268873,
},
["Waycrest Manor - WQ Conversation 03 Outro (Horde)"] = {
268859,
},
["Waycrest Manor - WQ Conversation 03 Outro (Alliance)"] = {
268860,
},
["Visual Test Dummy"] = {
268862,
},
["Waycrest Manor - WQ Conversation 02 Outro (Horde)"] = {
268864,
},
["Canon de souffle"] = {
268865,
268872,
},
["Waycrest Manor - WQ Conversation 02 Outro (Alliance)"] = {
268866,
},
["Déclenchement de bouton"] = {
268867,
362860,
},
["Ping Jamboya Guardian"] = {
268868,
},
["Waycrest Manor - WQ Conversation 01 Outro (Horde)"] = {
268869,
},
["Waycrest Manor - WQ Conversation 01 Outro (Alliance)"] = {
268870,
},
["Bridge FX"] = {
268874,
},
["Pont"] = {
268876,
},
["Esprit stimulé"] = {
268880,
333723,
},
["Jamboya's Treasure (On Boat)"] = {
268882,
},
["Flûte enchantée"] = {
268883,
268885,
333270,
409872,
},
["Rugissement à glacer le sang"] = {
268886,
276691,
},
["Navigation rapide"] = {
268887,
268888,
268893,
268894,
268895,
268897,
},
["Paquet de Marie récupéré"] = {
268889,
},
["Navigation magistrale"] = {
268898,
268899,
268900,
268901,
268902,
268903,
},
["Navigation meurtrière"] = {
268904,
268905,
268906,
268907,
268908,
268909,
},
["Navigation assurée"] = {
268910,
268911,
268912,
268913,
268914,
268915,
},
["Invocation du second Jamboya"] = {
268920,
274170,
},
["Ramasser le trésor"] = {
268929,
},
["Bond sismique"] = {
268932,
268936,
390826,
392087,
392088,
435454,
435455,
435461,
435510,
435511,
435512,
435729,
435731,
435733,
435757,
435758,
435762,
1303323,
1303324,
1303325,
1303326,
1303327,
1303328,
},
["First Mate Jamboya Spawn - Treasure Check"] = {
268937,
},
["Quartermaster Tulmac Spawn - Treasure Check"] = {
268939,
},
["Jukanga the Snitch Spawn - Treasure Check"] = {
268941,
},
["Gunner Bosanya Spawn - Treasure Check"] = {
268943,
},
["Invocation du quartier-maître Tulmac"] = {
268946,
274181,
},
["Défense arrière"] = {
268947,
},
["Planter"] = {
268950,
290794,
293884,
319376,
370892,
406701,
430927,
430930,
430934,
},
["Invocation de l’artilleur Bosanya"] = {
268957,
274185,
},
["Invocation de Jukanga le Fourgue"] = {
268961,
274183,
},
["Plantation de graines"] = {
268962,
398599,
418615,
},
["_BUG - Revert Across Schemas With Clobber"] = {
268964,
},
["Filet en lin battu par les marées"] = {
268965,
268982,
},
["Filet lesté de haute mer"] = {
268966,
268983,
},
["Griffes terrestres"] = {
268967,
268970,
268974,
},
["Carry Gold Nugget (Large) - Anim Kit Upper Body"] = {
268968,
},
["Totem faucheur d’âmes périodique"] = {
268977,
269074,
},
["Totem faucheur d’âmes"] = {
268980,
269060,
269084,
},
["Séquence de canon"] = {
268981,
286326,
286387,
},
["Potion de viandification"] = {
268985,
},
["Entrée du camp du Vencestral"] = {
268992,
},
["Des squelettes rejoignent les Vulpérins"] = {
268997,
},
["Âme avivée"] = {
268998,
},
["Branche de bûcher"] = {
268999,
},
["Défense à gauche"] = {
269000,
},
["Défense à droite"] = {
269004,
},
["Contrôle du canon"] = {
269008,
},
["Électriseur de foule"] = {
269009,
},
["Onde choquée"] = {
269011,
},
["Invocation de viande"] = {
269013,
269018,
269019,
269020,
269024,
269025,
269026,
269027,
},
["Defend Active Aura"] = {
269016,
},
["Miel cristallisé"] = {
269017,
},
["Éveil du Vide"] = {
269021,
269094,
269095,
269097,
},
["Zone d’apparition de raptor"] = {
269023,
},
["Aura de gardien de Cirrus"] = {
269028,
},
["Faire place nette"] = {
269029,
},
["Genn Guardian Aura"] = {
269030,
},
["Munition lourde"] = {
269040,
273322,
273710,
273715,
273716,
273718,
273720,
273721,
277965,
280933,
280934,
441960,
441990,
442362,
442421,
442440,
442452,
442531,
464212,
},
["Clone du personnage-joueur"] = {
269041,
269042,
361669,
},
["Revendiqué"] = {
269043,
269626,
272575,
273024,
},
["Décoction expérimentale"] = {
269045,
376193,
},
["Lancer embrasé"] = {
269047,
269048,
269052,
269053,
269061,
269070,
},
["Find Cyrus Objective Complete"] = {
269054,
},
["Dazar Pre-fight Visual"] = {
269055,
},
["Forme d’Ombre de Zul"] = {
269058,
},
["Jamboya's Treasure (On Land)"] = {
269059,
},
["Passe-partout en monélite"] = {
269062,
269064,
},
["Parchemin de déverrouillage"] = {
269063,
269065,
280493,
},
["Momie ointe d’or"] = {
269066,
},
["Bombe de mojo de Bombe-samdi"] = {
269068,
269069,
},
["Momie spectrale"] = {
269071,
269075,
},
["Courroux de Viq’Goth"] = {
269073,
277527,
277528,
277529,
277534,
277535,
277537,
},
["Zul->Dazar Shadow Channel"] = {
269077,
},
["Enrôlé"] = {
269083,
289954,
},
["Projectile de Fouet du Vide"] = {
269098,
},
["Bâton des marées"] = {
269101,
269102,
269277,
269307,
276701,
278788,
},
["Quest Bang - Zone Choice Map"] = {
269105,
274053,
},
["Scouting Map - Choice Complete"] = {
269106,
},
["Dégager le nid"] = {
269109,
367358,
367407,
367408,
367409,
},
["Orb of Corruption Soak Visual"] = {
269113,
269114,
269117,
},
["Cosmetic Missile Transform (Lady Waycrest)"] = {
269118,
},
["Tirer à l’arbalète sur la cible"] = {
269119,
325571,
346414,
350952,
361912,
458730,
},
["Bouclier plasma miniaturisé"] = {
269120,
},
["Cosmetic Beguiled"] = {
269121,
},
["Enchantement de ceinture (Bouclier plasma miniaturisé)"] = {
269123,
269126,
},
["Cosmetic Beguiling Villager Channel"] = {
269128,
},
["Charge accumulée"] = {
269129,
1215761,
1215770,
1215774,
},
["Ancien torve-esprit"] = {
269131,
269309,
},
["Bonebeak Egg Trigger"] = {
269141,
},
["Adam's Clone Test"] = {
269147,
},
["Appel des sacrifiés de Stromgarde"] = {
269148,
269152,
269161,
269165,
269166,
269167,
269171,
269173,
269280,
269283,
269284,
269285,
269286,
269287,
269288,
269322,
},
["Porter une meule de foin"] = {
269149,
},
["Cosmetic - Lloyd with Leonard"] = {
269150,
},
["Cosmetic Witch Frog Usage"] = {
269151,
},
["Aller en Vol’dun"] = {
269154,
273827,
},
["Corde de mine marine"] = {
269156,
},
["Statut d’animation de Zul"] = {
269157,
},
["Summon Slide Bunny"] = {
269160,
},
["Taille dentelée"] = {
269169,
293089,
},
["Cosmetic - Osprey Take-Off"] = {
269175,
},
["Ping Eggs"] = {
269178,
},
["Portal Effect: Zuldazar"] = {
269181,
271203,
292890,
},
["Transposeur des Titans"] = {
269183,
295439,
318381,
318384,
},
["Projecteur d’horreur holographique"] = {
269186,
},
["Client Scene: A Nation Divided"] = {
269191,
},
["Invocation de grunt"] = {
269197,
},
["Invocation de lanceur de haches"] = {
269198,
},
["Invocation de chaman"] = {
269199,
278964,
},
["Invocation de chevaucheur de loup"] = {
269200,
},
["Création de scarabée"] = {
269202,
},
["Bouche à feu"] = {
269206,
269486,
},
["Cosmetic Cut Up"] = {
269213,
},
["Abandon - 51170"] = {
269215,
},
["Cosmetic Cooking Fire"] = {
269216,
},
["Nourrir Rakataka"] = {
269219,
269223,
},
["Invocation de Gallywix"] = {
269224,
},
["Mousse étoilée fumante"] = {
269229,
271196,
},
["Imprégner de foudre"] = {
269234,
269237,
},
["Rowing (Right)"] = {
269236,
269240,
},
["Soumission au Vide"] = {
269242,
1261423,
1261442,
1285418,
},
["Bastion vertueux"] = {
269245,
},
["Rowing (Left)"] = {
269246,
},
["André Zaren"] = {
269263,
},
["Andre Zaren Cancel"] = {
269264,
},
["Rune de Vantus : Taloc"] = {
269268,
269276,
},
["Rune de Vantus : D.A.M.E."] = {
269269,
269405,
},
["Rune de Vantus : Zek’voz"] = {
269270,
269407,
},
["Rune de Vantus : dévoreur fétide"] = {
269271,
269408,
},
["Rune de Vantus : Vectis"] = {
269272,
269409,
},
["Rune de Vantus : Zul"] = {
269273,
269411,
},
["Rune de Vantus : Mythrax"] = {
269274,
269412,
},
["Rune de Vantus : G’huun"] = {
269275,
269413,
},
["Disciple de Vol’zith"] = {
269289,
},
["Pris dans un piège à ours"] = {
269290,
},
["Figures de sang"] = {
269291,
269292,
},
["Cosmetic - Trap Armed"] = {
269294,
},
["Shared Event"] = {
269296,
},
["Bretteur"] = {
269297,
438036,
},
["Épandage de naphte"] = {
269304,
269306,
331140,
331143,
331158,
331159,
},
["Contaminant"] = {
269308,
270627,
},
["Adieu de Keula"] = {
269311,
},
["Cheval"] = {
269316,
},
["Invocation de loup de monte"] = {
269317,
},
["Recouvert d’huile"] = {
269319,
292860,
346523,
},
["Vol vers l’Autel de putréfaction"] = {
269323,
},
["Quest Credit AOE Backup"] = {
269326,
269327,
},
["Récolte de bois de construction"] = {
269331,
},
["Invocation d’un tréant"] = {
269333,
},
["Doug Test - Client Scene Test"] = {
269337,
},
["Cancel - Keula's Helper"] = {
269339,
},
["Bave dissolvante"] = {
269340,
},
["Prise d’initiative"] = {
269343,
},
["Invocation de triklomoteur"] = {
269348,
},
["Invocation générale"] = {
269350,
},
["Brasero"] = {
269353,
},
["Aura de gardien de triklomoteur"] = {
269354,
},
["Aura de gardien d’Eitrigg"] = {
269356,
},
["Aura de gardien de Gallywix"] = {
269358,
},
["Mort par Souffle d’acide"] = {
269359,
},
["Floor FX"] = {
269362,
269363,
},
["Cosmetic Rotten Feast"] = {
269364,
},
["Dévoration de festin"] = {
269367,
},
["Rugissement mortel"] = {
269369,
334708,
},
["Jonglerie de couteaux"] = {
269370,
},
["Epingles de festin de Raal"] = {
269371,
},
["Witch Boss Dead Phase Exclusion Aura Cancel"] = {
269374,
},
["Witch Boss Dead Phase Exclusion Aura"] = {
269375,
},
["Contrôleur du motif de piques"] = {
269377,
},
["Longue nuit"] = {
269379,
269380,
270611,
389781,
},
["Bridge Creation FX"] = {
269388,
},
["Recruter"] = {
269390,
269391,
269639,
274068,
274069,
},
["Couvert de flammes"] = {
269397,
390914,
},
["Transporte un festin"] = {
269398,
},
["Porte béante"] = {
269399,
269419,
},
["Placement de festin"] = {
269400,
},
["Flaque de naphte"] = {
269401,
},
["Manning a Cannon"] = {
269403,
},
["Feast Ping Revelers"] = {
269404,
},
["Cleanup Event"] = {
269410,
},
["Sifflement de vapeur"] = {
269417,
},
["Purger les corrompus"] = {
269418,
},
["Gantelets du combattant honorable en plaques"] = {
269421,
269422,
269423,
},
["Bottes du combattant honorable en plaques"] = {
269424,
269425,
269426,
},
["Tourbillon de vide"] = {
269427,
},
["Fire Puddle - UNUSED"] = {
269428,
},
["Gryphon Ride Periodic Energize Trigger"] = {
269436,
},
["Gryphon Grip Periodic Controller Aura"] = {
269437,
},
["Gryphon Ride Grip Aura"] = {
269438,
},
["Départ de feu"] = {
269440,
309983,
},
["S’accrocher"] = {
269442,
356151,
357003,
368614,
371801,
400210,
406852,
},
["Œil de Sephraliss"] = {
269443,
1225647,
1225650,
1225651,
},
["Grèves du combattant honorable en plaques"] = {
269444,
269446,
269447,
},
["Ruade de griffon"] = {
269445,
},
["Sangle du combattant honorable en plaques"] = {
269448,
269449,
269450,
},
["Garde-bras du combattant honorable en plaques"] = {
269451,
269452,
269453,
},
["Collecte de la matrice"] = {
269455,
},
["Éradication"] = {
269456,
269484,
278959,
1281727,
},
["Bouclier du combattant honorable"] = {
269458,
269459,
269460,
},
["Sabre d’abordage du combattant honorable"] = {
269464,
269465,
269466,
},
["Fracasseur du combattant honorable"] = {
269470,
269471,
269472,
},
["Perforeuse du combattant honorable"] = {
269476,
269477,
269478,
},
["Arme d’hast du combattant honorable"] = {
269479,
269480,
269481,
},
["Filet à voletins"] = {
269482,
277376,
277396,
277402,
277433,
278562,
},
["Foyer"] = {
269483,
},
["Métamorphose : plante"] = {
269485,
271013,
},
["Exploseur de bronco"] = {
269491,
},
["Tirer sur les rênes"] = {
269492,
368621,
},
["Canon détruit"] = {
269494,
},
["Victime de tissejungle libérée"] = {
269499,
},
["Conversation and Summons"] = {
269500,
},
["Rat volatil"] = {
269501,
},
["Bottines du combattant honorable en cuir"] = {
269516,
269517,
269518,
},
["Gantelets du combattant honorable en cuir"] = {
269519,
269520,
269521,
},
["Jambières du combattant honorable en cuir"] = {
269522,
269523,
269524,
},
["Sangle du combattant honorable en cuir"] = {
269525,
269526,
269527,
},
["Garde-bras du combattant honorable en cuir"] = {
269528,
269529,
269530,
},
["Bottines du combattant honorable en mailles"] = {
269531,
269532,
269533,
},
["Gantelets du combattant honorable en mailles"] = {
269534,
269535,
269536,
},
["Jambières du combattant honorable en mailles"] = {
269537,
269538,
269539,
},
["Sangle du combattant honorable en mailles"] = {
269540,
269541,
269542,
},
["Garde-bras du combattant honorable en mailles"] = {
269543,
269544,
269545,
},
["Arc du combattant honorable"] = {
269552,
269553,
269554,
},
["Tourment des tourments"] = {
269555,
},
["Annonce"] = {
269557,
},
["Fil ensorcelé plumeux"] = {
269558,
279184,
},
["Fil ensorcelé discret"] = {
269559,
279183,
},
["Manchettes du destin"] = {
269561,
270649,
270650,
},
["Téléportation auprès de Gorak Tul"] = {
269562,
},
["Pourcentage de points de vie de Dazar"] = {
269563,
},
["Triklomoteur de guerre"] = {
269564,
269868,
},
["Voie de la guérison"] = {
269567,
},
["Faveur de la tempête"] = {
269570,
},
["Boire la coupe kultirassienne"] = {
269572,
281876,
},
["Téléportation vers la salle des orgues"] = {
269573,
},
["Abandon Q:51229"] = {
269574,
},
["Invocation d’élémentaliste sombrefer"] = {
269575,
},
["Bercer le chat"] = {
269579,
},
["Levez l’ancre !"] = {
269580,
},
["Kill Credit: Report to Anduin"] = {
269581,
},
["Placeholder: Vision of Sailor's Memory"] = {
269582,
},
["Invocation de gobelin"] = {
269584,
},
["Piétinement de larve"] = {
269586,
269589,
274726,
274727,
},
["Pièces de rechange"] = {
269588,
269948,
340751,
},
["Embrasement météorique"] = {
269590,
269594,
270647,
},
["Cape du combattant honorable en satin"] = {
269596,
269597,
269598,
},
["Bottes du combattant honorable en satin"] = {
269599,
269600,
269601,
},
["Mitaines du combattant honorable en satin"] = {
269602,
269603,
269604,
},
["Pantalon du combattant honorable en satin"] = {
269605,
269606,
269607,
},
["Ceinture du combattant honorable en satin"] = {
269608,
269609,
269610,
},
["Brassards du combattant honorable en satin"] = {
269611,
269612,
269613,
},
["Rédemption du vent abandonnée"] = {
269614,
},
["Zul Summon Visual"] = {
269619,
269623,
},
["Ramasser l’oignon"] = {
269620,
},
["Breuvage revigorant"] = {
269621,
269622,
270639,
374203,
375852,
375881,
},
["Déflagration d’azérite"] = {
269630,
269631,
272032,
272033,
272343,
272735,
272736,
274734,
281441,
281442,
281451,
281458,
281459,
282694,
283211,
283362,
283363,
283367,
283384,
283405,
298207,
},
["Ignoble métamorphose"] = {
269643,
269645,
},
["Jeter l’ancre"] = {
269646,
},
["Dire à Aubeclaire et Webb d’entrer dans les bois"] = {
269653,
},
["Gâteaux tout juste cuits"] = {
269654,
270676,
},
["Bombe pathogène"] = {
269676,
},
["Azerite - Poor Loot"] = {
269685,
},
["Player Force Cast - Azerite Poor Loot"] = {
269687,
270333,
},
["Pluie de crapauds"] = {
269688,
269689,
1257155,
1257156,
1257158,
1257160,
},
["Servitude mentale"] = {
269691,
273401,
},
["Lien fatal"] = {
269692,
},
["Azerite - Rare Loot"] = {
269694,
},
["Azerite - Poor Loot, Current Target"] = {
269695,
},
["Azerite - Uncommon Loot"] = {
269697,
},
["Alerte à l’huile"] = {
269699,
},
["Ping Golems"] = {
269705,
281046,
281047,
},
["Tempête de pierres"] = {
269706,
269711,
},
["Azerite - Common Loot, Current Target"] = {
269707,
},
["Poussière « magique »"] = {
269708,
},
["Azerite - Uncommon Loot, Current Target"] = {
269709,
},
["Azerite - Rare Loot, Current Target"] = {
269710,
},
["Tir d’épines"] = {
269712,
},
["Sanctuaire de cave"] = {
269714,
},
["Sceptre ensorceleur du combattant honorable"] = {
269715,
269716,
269719,
},
["PH Crit Buff - Zuldazar 2"] = {
269717,
269718,
},
["Discombobulateur du combattant honorable"] = {
269724,
269725,
269726,
},
["Destructeur tempête-d’acier du combattant honorable"] = {
269727,
269728,
269729,
},
["Téléportation vers Drustvar"] = {
269730,
},
["Bâton intuitif du combattant honorable"] = {
269734,
269735,
269736,
},
["Prédateur alpha"] = {
269737,
},
["Event - Spawn Villagers"] = {
269738,
},
["Calice du combattant honorable ciselé"] = {
269740,
269741,
269742,
},
["Invoquer des abeilles !"] = {
269749,
},
["Aromatic Pollen - Dummy Kill Credit"] = {
269750,
},
["Ramassage mazouté"] = {
269758,
},
["Rafale glaçante"] = {
269763,
269764,
269768,
},
["Invocation de Samuel Williams"] = {
269765,
272447,
},
["Escorte armée"] = {
269772,
},
["Téléportation hors du bateau"] = {
269775,
281460,
},
["Éveil de l’infernal"] = {
269777,
},
["Injection infectieuse"] = {
269780,
},
["Propulseur de kaja’mite"] = {
269783,
},
["Regard pénétrant"] = {
269797,
269798,
278665,
278795,
},
["Stimulation chancreuse"] = {
269800,
},
["Bécasse mazoutée"] = {
269801,
},
["No Wildfire Cooldown"] = {
269802,
},
["No Wildfire Cooldown Proc Trigger"] = {
269804,
},
["Corruption explosive"] = {
269805,
272504,
272505,
272506,
272508,
274262,
275756,
275759,
275781,
277082,
277083,
277088,
},
["Infection fongique"] = {
269806,
269809,
269830,
427172,
442197,
446405,
446406,
454199,
1258406,
},
["Quitter pour la file d’attente de Lordaeron"] = {
269807,
},
["Portail : siège de Lordaeron"] = {
269811,
},
["Wicker Army Client Scene Aura"] = {
269812,
},
["Cancel Grip Checker"] = {
269814,
},
["Bulle de tortue"] = {
269815,
270826,
},
["Choc tonitruant"] = {
269816,
},
["Azerite Empowerment - Finish"] = {
269818,
},
["Vomissement périodique"] = {
269819,
},
["Player Force Cast - Azerite Poor Loot, Demon Creator"] = {
269820,
},
["Azerite - Poor Loot from Empowerment"] = {
269821,
},
["Potion explosive"] = {
269825,
},
["Conversation: Nisha's Bargain"] = {
269826,
},
["Téléportation : Thalyssra"] = {
269829,
276290,
},
["Vase toxique"] = {
269831,
458835,
},
["Squelette explosion d’ombre"] = {
269832,
},
["Annuler la barre de poigne"] = {
269835,
},
["Jet de surin"] = {
269837,
},
["Quête du gâteau lancée"] = {
269839,
},
["Tenir les gâteaux"] = {
269841,
},
["Fer trempé"] = {
269851,
},
["Bénédiction des profondeurs"] = {
269854,
303187,
303189,
},
["Scrap Helper (DO NOT DISPLAY)"] = {
269857,
},
["Harmonisation de recycleur"] = {
269858,
},
["Téléportation auprès de Jaina"] = {
269865,
288627,
},
["Invocation de chien maccarbre"] = {
269867,
},
["Cosmetic - Vulpera Mining"] = {
269870,
},
["Spores de poison"] = {
269871,
269879,
269894,
},
["Modify Keystone: Time Trial 3"] = {
269873,
},
["Modify Keystone: Time Trial 2"] = {
269874,
},
["Modify Keystone: Time Trial 1"] = {
269875,
},
["Lier la clé mythique au donjon Repaire de Neltharion"] = {
269876,
},
["Azerite Empowerment - Finish, Cosmetic Only"] = {
269877,
},
["Spores algides"] = {
269878,
269881,
269892,
},
["Frappe surpassante"] = {
269882,
274511,
},
["Pouvoir de Zem’lan déchaîné"] = {
269883,
269884,
},
["Acharnement résiduel"] = {
269885,
269886,
},
["Temps d’ébullition"] = {
269887,
269888,
},
["Coup de poing frénétique"] = {
269890,
470250,
},
["Sélectionneur d’invocation de spores"] = {
269895,
},
["Vigueur embryonnaire"] = {
269896,
},
["Trait putrescent"] = {
269897,
273514,
339934,
414945,
1221970,
},
["Racines nourrissantes"] = {
269902,
},
["Rayon de métamorphose"] = {
269903,
},
["Harmonie avec la mer"] = {
269904,
271584,
},
["Zul Trash Event State"] = {
269905,
},
["Floraison fongique"] = {
269906,
287543,
287545,
287546,
287549,
317501,
317502,
320156,
320164,
320254,
339935,
415250,
415251,
415297,
415368,
415369,
1221637,
1222473,
1271870,
},
["Champignon pourrissant"] = {
269909,
269913,
269915,
},
["Canon gelé"] = {
269910,
269912,
},
["Boire du lait chaud"] = {
269920,
270466,
},
["Déplacement vertical"] = {
269925,
276722,
},
["Défense vigilante"] = {
269928,
1257546,
},
["Chaos de D.A.M.E."] = {
269929,
280982,
},
["Invocation d’un élémentaire navreflamme"] = {
269930,
},
["Grain tranchant"] = {
269931,
269932,
1296541,
},
["Brennadam Square Phasing"] = {
269933,
},
["Navreflamme"] = {
269939,
269940,
},
["Brochette de poisson"] = {
269944,
},
["Ping Hartman"] = {
269946,
},
["Send General Trigger 90"] = {
269953,
270109,
},
["Simulacre d’horreur"] = {
269957,
273433,
},
["Hut A Credit"] = {
269959,
},
["Hut B Credit"] = {
269961,
},
["Hut C Credit"] = {
269962,
},
["Hut D Credit"] = {
269963,
},
["Hut E Credit"] = {
269964,
},
["Fosse du désespoir"] = {
269965,
273434,
276031,
},
["Assemblage du télescope"] = {
269971,
},
["Salve maléfique"] = {
269972,
},
["Attraper les pièces de rechange"] = {
269974,
},
["Destroy Boat Ping"] = {
269982,
},
["Libérer les pièces de rechange"] = {
269983,
},
["Engrandisseur-laser en disthène"] = {
269985,
269987,
269989,
269991,
269992,
},
["Position debout"] = {
269988,
269990,
},
["Libérer le canon"] = {
269995,
269997,
},
["Heurt de suppression"] = {
270002,
270003,
},
["Fixation sur Kisha"] = {
270004,
},
["Tige de brin-de-mer"] = {
270011,
},
["Barrage de défense"] = {
270012,
282755,
288753,
},
["Impact de canon"] = {
270013,
436216,
},
["Téléportation à Zuldazar"] = {
270014,
275049,
279510,
285575,
1321389,
},
["Tourbillons de poussière"] = {
270015,
270018,
},
["Inhibiteurs libérés"] = {
270016,
},
["Frappe autoritaire"] = {
270017,
},
["Bombe de farine"] = {
270020,
},
["Éruption glacée"] = {
270023,
},
["Impulsion psionique"] = {
270024,
426905,
},
["Witch FX"] = {
270027,
270401,
},
["Jouer du tambour"] = {
270031,
270077,
270082,
270093,
270095,
270096,
270097,
270098,
270102,
270105,
270106,
270134,
},
["Traînée d’étincelles"] = {
270039,
1222936,
},
["Saut écrasant"] = {
270040,
270043,
275374,
275375,
},
["Summon Spark Bunny"] = {
270041,
},
["Abandonner la quête : la cour de dame Katherine"] = {
270046,
},
["Compte du canon"] = {
270048,
},
["Invocation d’abomination"] = {
270050,
308590,
308591,
308764,
308765,
308766,
308767,
308813,
308820,
312083,
314036,
315108,
318917,
319017,
319020,
338380,
339224,
339242,
339253,
339256,
339361,
340320,
340336,
340877,
342617,
342626,
342637,
342958,
342971,
342972,
342973,
342986,
343136,
343228,
343233,
343253,
343351,
343436,
343917,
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
345063,
345937,
346840,
347165,
347166,
347211,
347212,
347260,
347263,
347599,
385988,
},
["AI Cast - Give Shield"] = {
270055,
},
["Rune d’amélioration de bataille"] = {
270058,
317065,
},
["Avec un bouclier"] = {
270060,
},
["Lames secrètes"] = {
270061,
270070,
280718,
},
["Kill Credit: Helmet Found"] = {
270072,
},
["Kill Credit: Banner Found"] = {
270074,
},
["Kill Credit: Shield Found"] = {
270076,
},
["Réveil à Tol Dagor"] = {
270081,
281057,
281332,
},
["Haches dentelées"] = {
270084,
},
["Clic droit"] = {
270101,
},
["Apparition de spore putréfiée"] = {
270104,
},
["Fixation de spore putréfiée"] = {
270107,
},
["Spore putréfiée"] = {
270108,
},
["Cosmetic - SitMed and Drink Breakable (Zandalari Bottle)"] = {
270114,
},
["Temps de recharge de la cloche des morts"] = {
270115,
},
["Mort pourrissante"] = {
270116,
},
["Plus intelligent que la moyenne"] = {
270118,
},
["Fouiller"] = {
270119,
305476,
473996,
473997,
},
["Qu’on leur coupe la tête !"] = {
270124,
},
["Explosion plombée"] = {
270125,
},
["Revers lourd"] = {
270132,
271448,
277295,
},
["Charge accablante"] = {
270137,
},
["Œil perçant"] = {
270143,
297027,
},
["General PVP Damaged Aura"] = {
270144,
},
["Ping Raven"] = {
270147,
},
["Croissance effroyable"] = {
270148,
},
["Door FX"] = {
270154,
},
["Atrophie du cœur"] = {
270157,
272468,
},
["Pilier d’âme"] = {
270158,
270159,
},
["Libération des rats"] = {
270163,
},
["The Siren's Call: Teleport 1"] = {
270164,
},
["Invocation de mérou vorace"] = {
270172,
},
["L’appel des sirènes : jouer la scène"] = {
270175,
280060,
},
["Magni - Téléportation"] = {
270180,
},
["Les cent frappes"] = {
270190,
270191,
},
["Portal Effect: Silithus"] = {
270192,
278490,
},
["Portail : Silithus"] = {
270193,
305296,
},
["Trombe éruptive"] = {
270194,
},
["Totem de bulles"] = {
270195,
270366,
297723,
297742,
297902,
},
["Liens élémentaires"] = {
270196,
297713,
},
["Tir à bout portant"] = {
270197,
289575,
298017,
},
["Micro-réacteur dorsal GG-118"] = {
270198,
},
["Miniaturiseur"] = {
270209,
428792,
},
["Peur des rats"] = {
270211,
},
["No NPC Damage Below 75%"] = {
270214,
},
["No NPC Damage Below 50%"] = {
270216,
},
["No NPC Damage Below 25%"] = {
270217,
1299008,
},
["Dissolution du sang"] = {
270218,
281563,
292316,
324504,
},
["Double coup direct"] = {
270219,
270220,
},
["No NPC Damage Below 5%"] = {
270221,
281961,
},
["Ombres de la mort"] = {
270223,
},
["Ravageur de sang"] = {
270225,
270321,
270326,
270337,
307521,
307523,
307526,
},
["Trigger Conversation Bunny"] = {
270226,
},
["Ping Nisha"] = {
270228,
},
["Conduire un chariot"] = {
270229,
319356,
375603,
1235621,
},
["Magni Communication"] = {
270230,
},
["Protection ignoble"] = {
270235,
270236,
298020,
},
["Renvoi de Samuel Williams"] = {
270240,
},
["Renvoi de Taelia"] = {
270242,
},
["Renvoi de frère Pike"] = {
270243,
},
["Trancher l’ombre"] = {
270244,
},
["Conducteur de foreuse"] = {
270268,
},
["Monter dans le véhicule"] = {
270271,
272961,
},
["Réorganisateur d’atours dépliable cosmétique"] = {
270274,
},
["Conversation: Friends in Strange Places"] = {
270275,
},
["Rayon purificateur"] = {
270284,
270289,
},
["Terre chancreuse"] = {
270286,
270287,
},
["Witch Ground FX"] = {
270291,
},
["Frappe purificatrice"] = {
270293,
279078,
},
["Poignardé, fantômatique"] = {
270294,
},
["Interdimensional Companion Repository Cosmetic"] = {
270307,
},
["Invocation d’hologramme d’ours"] = {
270309,
},
["Boucle de position"] = {
270311,
},
["Projectile d’azérite"] = {
270313,
},
["Pré-incantation d’azérite"] = {
270314,
},
["Pluie de piquants"] = {
270316,
270435,
},
["Invocation de mine marine"] = {
270317,
270319,
},
["Bombe à phéromones"] = {
270323,
270327,
270329,
270332,
271015,
},
["Mangeur de serpent"] = {
270324,
},
["Lingering Azerite Credit"] = {
270328,
},
["Invocation d’hologramme de félin"] = {
270344,
},
["Invocation d’hologramme de loup"] = {
270345,
},
["Invocation d’hologramme de raptor"] = {
270346,
},
["Invocation d’hologramme de méca-poulet"] = {
270347,
},
["Détruire la cloche des morts"] = {
270350,
},
["Choc de mâche d’Akunda"] = {
270357,
},
["Frappe de distanciation"] = {
270358,
270359,
},
["Balancement de foreuse"] = {
270364,
},
["Force brûlante"] = {
270367,
},
["Coup de poing embrasé"] = {
270371,
},
["Pizza à l’ananas"] = {
270372,
},
["Broyeur gobelin"] = {
270375,
270376,
},
["Frappe fracturante"] = {
270378,
307577,
316859,
372158,
376429,
377900,
390548,
390718,
390720,
390721,
390724,
411439,
},
["Pioche tourbillonnante"] = {
270379,
271441,
},
["Zul Pre Boss 2 Convo"] = {
270382,
},
["Invocation d’Ai’twen"] = {
270384,
270389,
},
["Cristal de lumière"] = {
270387,
270390,
297224,
297227,
297259,
},
["Summon Ai'twen, Reset"] = {
270391,
},
["Play RTC: SSC"] = {
270393,
},
["Roncebaie"] = {
270394,
270395,
},
["Prisoner Wagon Visual"] = {
270396,
},
["Eaux spirituelles"] = {
270397,
270398,
297862,
297873,
297903,
},
["Racines déchaînées"] = {
270399,
297595,
},
["Fiole d’ambre"] = {
270402,
270403,
},
["Feuilles tranchantes"] = {
270404,
1304556,
1304557,
1323027,
},
["Miroir sombre"] = {
270413,
},
["Miroir arcanique"] = {
270417,
},
["Grenade incendiaire"] = {
270418,
270423,
},
["Tir de pierre"] = {
270419,
},
["Défense du temple commencée"] = {
270420,
},
["Sur terre"] = {
270426,
},
["Phase de mortalité"] = {
270429,
297169,
},
["Invocation d’un constricteur"] = {
270430,
},
["Invocation d’un vandale"] = {
270432,
270433,
},
["Mixture explosive"] = {
270439,
271844,
},
["Winter's Kiss - Quest Kill Credit"] = {
270441,
},
["Mixture nourrissante"] = {
270442,
277288,
},
["Morsure corruptrice"] = {
270443,
270454,
},
["Kill Credit: Speak to James"] = {
270446,
},
["Frappe de l’inquisiteur"] = {
270448,
},
["Décharge de plasma"] = {
270449,
271222,
271224,
271225,
278887,
278888,
278889,
},
["Enchaînement effroyable"] = {
270451,
278935,
},
["Canalisation omni de mégère"] = {
270452,
},
["Poussée déchirante"] = {
270458,
},
["Éruption de pierre"] = {
270460,
273772,
273773,
273774,
369368,
377394,
387045,
},
["Force sismique"] = {
270461,
375011,
375015,
378053,
378058,
},
["Crocs gelés"] = {
270465,
388669,
},
["Hurlement givré"] = {
270467,
275040,
},
["Toucher décrépit"] = {
270469,
},
["Sort de statue de Zul’jin"] = {
270470,
},
["Invocation d’un fantassin"] = {
270472,
},
["Flèches dentelées"] = {
270473,
418009,
},
["Projectile d’esprit"] = {
270475,
270476,
1214659,
1214661,
1214671,
1214788,
1214824,
1214825,
1214856,
1214858,
1214859,
1214881,
1214888,
1214901,
1214978,
1214979,
1214981,
1214982,
1215035,
1215038,
1219156,
1219159,
1219160,
1219168,
1219169,
1219170,
},
["Frappe vigoureuse"] = {
270478,
1318176,
},
["Charge violente"] = {
270482,
270485,
},
["Acier dentelé"] = {
270486,
},
["Lame sectionnante"] = {
270487,
},
["Poisson mort"] = {
270491,
},
["Bise-d’hiver - Échange"] = {
270512,
},
["Effusion d’azérite"] = {
270513,
302799,
302800,
},
["Soulèvement sismique"] = {
270514,
334338,
334498,
334500,
337595,
342569,
460364,
},
["Barrage d’azérite"] = {
270515,
271707,
271933,
271934,
456896,
456897,
456977,
457044,
},
["Début de la quête"] = {
270517,
416858,
426093,
426129,
426140,
426165,
432022,
433233,
436876,
},
["Apparition de parachutiste"] = {
270518,
},
["Move Ashton to proper phase"] = {
270519,
},
["Mâche d’Akunda - Échange"] = {
270521,
},
["Akunda's Bite - Quest Kill Credit"] = {
270522,
},
["51402 Outro"] = {
270523,
},
["Tranchage de tête"] = {
270524,
},
["Pierre de foyer de Gary"] = {
270525,
},
["Portal Effect: Kul'tiras"] = {
270530,
},
["Intro de Magni"] = {
270534,
270541,
274757,
},
["Azeroth poignardée"] = {
270537,
},
["Tome-nado"] = {
270540,
},
["Morsure maudite"] = {
270546,
},
["Sabot-fourchu de guerre vicieux"] = {
270560,
},
["Invocation d’un bélier sombreforge"] = {
270562,
},
["Emersion de tentacule"] = {
270563,
},
["Invocation d’un bélier forgelaube"] = {
270564,
},
["Voile faiblissant"] = {
270566,
270567,
},
["Combinaison de bombes anti-robot"] = {
270570,
},
["Choix de zone - Tête de pont de Zandalar"] = {
270571,
},
["Lancer de mine marine"] = {
270572,
},
["Maintain Summon Talanji's Ride (DNT)"] = {
270573,
},
["Cycloloup"] = {
270575,
},
["Gel de Bise-d’hiver"] = {
270577,
},
["Bulles sous-marines"] = {
270578,
},
["Ping pour chevaucher un griffon"] = {
270580,
},
["Grande mâchouille"] = {
270582,
},
["Champion d’Azeroth"] = {
270583,
270584,
270586,
270643,
280710,
280712,
280713,
},
["Planter un arbrisseau"] = {
270585,
},
["Temps de défense restant"] = {
270587,
},
["Geignement du Vide"] = {
270589,
},
["Broyeur de coque"] = {
270590,
},
["Décharge chancreuse"] = {
270593,
},
["Feuilles épineuses"] = {
270594,
},
["Crocs assombris"] = {
270597,
305469,
},
["Mâchoire toxique"] = {
270598,
270600,
},
["Giving Back to Nature: Summon Starving Hornet"] = {
270602,
},
["Invocation d’un démolisseur"] = {
270605,
277454,
279586,
300735,
},
["Jouer la scène : procession de Jaina"] = {
270608,
},
["Moisson de la mort"] = {
270609,
},
["Toki Talk Intro"] = {
270612,
},
["Sillage des tempêtes"] = {
270616,
289354,
},
["Déflagration psionique"] = {
270620,
},
["Étreinte écrasante"] = {
270623,
270624,
270626,
280485,
328429,
328431,
328432,
329197,
329201,
329220,
329222,
329223,
329224,
329225,
329226,
329227,
329228,
334290,
335090,
345429,
},
["Terreur des abysses"] = {
270625,
275621,
279897,
279901,
313231,
313241,
313242,
313244,
},
["Summon Ai’twen Spell U.I."] = {
270629,
},
["Global - 2h Ready"] = {
270630,
},
["Cristaux enchâssés"] = {
270631,
},
["Cristal enchâssé"] = {
270632,
270633,
},
["Invocation d’équipement complet d’Ai’twen"] = {
270636,
},
["Eau de mer croupie"] = {
270644,
270645,
270646,
},
["Invocation d’équipement partiel d’Ai’twen"] = {
270664,
},
["Correction arcanique"] = {
270669,
270670,
270671,
425706,
},
["Rituel de mégère"] = {
270672,
},
["Read Scroll + Talk"] = {
270680,
},
["Destination… Atal’Gral"] = {
270681,
},
["Destination… le port"] = {
270683,
},
["Éclat d’azérite"] = {
270684,
},
["Typhus"] = {
270686,
},
["Entrance Teleport"] = {
270687,
},
["Elevator Teleport"] = {
270688,
},
["Mythrax Teleport"] = {
270689,
},
["G'huun Teleport"] = {
270690,
},
["Apparition d’un esprit troll amical"] = {
270691,
},
["Zul Despawn Cosmetic Trash"] = {
270692,
},
["Kriss venimeux"] = {
270698,
271329,
},
["Void Dissolve Out"] = {
270699,
276692,
277050,
},
["Horreur invoquée"] = {
270700,
},
["Tourbillon spirituel"] = {
270704,
270718,
},
["Vague gelée"] = {
270705,
288504,
},
["Armée liée à l’âme"] = {
270707,
270708,
270709,
},
["Curse-bound Soul Cosmetic"] = {
270710,
},
["Busards voraces"] = {
270711,
},
["Invocation d’un busard"] = {
270713,
270714,
},
["Will of the Corruptor Beam"] = {
270717,
},
["Orbe d’ombre"] = {
270720,
429937,
1222895,
1222896,
1238920,
},
["Téléportation à Xibala"] = {
270721,
275287,
280214,
},
["Ping Buzzards"] = {
270724,
},
["Fournitures de camp"] = {
270727,
},
["Orbe négateur"] = {
270756,
},
["Lié à l’âme"] = {
270785,
},
["Gemme d’âme de tissetoile"] = {
270809,
270810,
270812,
270827,
270867,
},
["Éruption hydrique"] = {
270814,
},
["Onde de force"] = {
270815,
},
["Entaille du vent"] = {
270816,
},
["Tenue de pirate"] = {
270820,
},
["Éperonneur"] = {
270824,
},
["Attiré par la mort"] = {
270829,
},
["Explosion de bulle de tortue"] = {
270832,
},
["Frappe zélée"] = {
270833,
},
["Conduire le chariot de mine"] = {
270834,
},
["Soutaillons"] = {
270837,
},
["Dissolve FX"] = {
270841,
},
["Accident de chariot"] = {
270842,
459589,
},
["Pearl FX"] = {
270843,
},
["Écumeur des Lamineurs"] = {
270844,
},
["Lance gouttevenin"] = {
270865,
},
["Pinceur orné de joyaux"] = {
270866,
},
["Poison rémanent"] = {
270868,
270869,
},
["Enchâssé"] = {
270870,
},
["Croûte érodée"] = {
270871,
270877,
270879,
},
["Caster Cosmetic"] = {
270873,
},
["Bombardement de Stromgarde"] = {
270874,
276658,
276715,
276718,
},
["Corne féroce"] = {
270878,
279136,
},
["Mort-aux-Dents"] = {
270881,
},
["Mâche d’Akunda chargée"] = {
270885,
},
["Invocation d’une nuée"] = {
270899,
270960,
270961,
270962,
270963,
270964,
},
["Temps de recharge de texte de la cloche des morts"] = {
270900,
},
["Guérison impie"] = {
270901,
},
["Invocation d’un vol"] = {
270902,
270903,
270904,
270905,
},
["Nautile de Hadal"] = {
270908,
270910,
270921,
},
["Salve d’ombre"] = {
270930,
270931,
270932,
1305982,
1305983,
},
["Coquillage saumâtre"] = {
270933,
},
["Offrande d’algues"] = {
270934,
},
["Près de la grotte"] = {
270936,
},
["R.A.D.A.R."] = {
270938,
270939,
270949,
},
["Porte cachée"] = {
270953,
},
["Nisha"] = {
270955,
},
["Invocation d’un faucon-dragon"] = {
270965,
270967,
270968,
},
["Phasing: Broken Tusk"] = {
270966,
},
["Né des flammes"] = {
270969,
306778,
},
["Ricanement hystérique"] = {
270975,
},
["Décharge corrompue"] = {
270977,
270978,
},
["Flammes de faucon-dragon"] = {
270980,
270981,
},
["Kodo de guerre"] = {
270983,
270984,
},
["Boomerang Test"] = {
270985,
},
["Appel de la bête"] = {
270987,
},
["Écho de l’appel"] = {
270991,
},
["En tenue de pirate"] = {
270994,
},
["Fuite de naphte"] = {
270996,
},
["Chaîne de mine marine de la KapitalRisk"] = {
271000,
},
["Hache empoisonnée"] = {
271001,
},
["Ro’bombe à fragmentation"] = {
271002,
271011,
},
["Scène d’atterrissage de la fusée"] = {
271003,
},
["Téléportation de scène d’atterrissage de la fusée"] = {
271004,
},
["Torrent de récupération"] = {
271006,
271010,
},
["Tourbillon de l’ombre"] = {
271007,
271008,
},
["Mort subite de Nathanos"] = {
271012,
271018,
279403,
},
["Menaçant"] = {
271017,
},
["Invocation de guêpes !"] = {
271019,
},
["Kill Credit: Loot Potion"] = {
271021,
},
["Esprit du Lynx"] = {
271024,
},
["Totem de soins"] = {
271026,
},
["Fureur du lynx"] = {
271036,
271043,
},
["Teleport to Gorak Tul Area Trigger"] = {
271039,
},
["Teleport to Basement Area Trigger"] = {
271040,
},
["Mine marine activée"] = {
271041,
},
["Manger debout"] = {
271042,
},
["Passager"] = {
271044,
},
["Tunnel secret"] = {
271051,
271056,
},
["Crochets d’essence entrelacée"] = {
271054,
271058,
},
["Credit - Cairn Kill"] = {
271062,
},
["Carry Scroll Case"] = {
271063,
},
["Cosmetic Crossbow Shot"] = {
271068,
},
["Près du chariot"] = {
271069,
},
["Conque des sombres murmures"] = {
271071,
271072,
},
["Blessure salée"] = {
271077,
},
["Échappement de flammes"] = {
271078,
271120,
277587,
277594,
277598,
},
["Cosmetic Focusing Iris Look"] = {
271079,
},
["Cosmetic Organ Missile Transform"] = {
271080,
},
["Décret de Chantorage"] = {
271083,
},
["Cosmetic - Human Male Kul Tiran Spyglass"] = {
271087,
},
["Fontaine purifiante"] = {
271094,
},
["Invocation de renforts mythiques"] = {
271099,
},
["Œil luisant de Rezan"] = {
271102,
271103,
},
["Œil du boucher"] = {
271104,
271105,
},
["Lustre doré"] = {
271107,
},
["Transpercement"] = {
271108,
271114,
271186,
272378,
1325763,
},
["Mèche de la mageflamme"] = {
271115,
271117,
},
["Largage de rocher"] = {
271138,
},
["Trait de tâcheron"] = {
271143,
},
["Malédiction des Drust"] = {
271144,
},
["Escorte de Cou-Dur"] = {
271157,
},
["Impulsion fracassante"] = {
271163,
286388,
},
["Projection corruptrice"] = {
271172,
277245,
},
["Vomissure"] = {
271174,
360092,
360093,
360448,
360449,
360450,
360451,
364906,
366086,
366087,
},
["Bond ravageur"] = {
271175,
271178,
313733,
313734,
333739,
333742,
442592,
},
["Déviation de tortue"] = {
271177,
271179,
},
["Capitaine pirate (vert)"] = {
271188,
},
["Capitaine pirate (gris)"] = {
271189,
},
["Canon mobile kultirassien"] = {
271190,
271191,
271194,
271197,
},
["Présence innommable"] = {
271193,
275724,
},
["Carry Book Stack"] = {
271195,
},
["Grande explosion"] = {
271199,
348750,
397440,
411092,
463024,
},
["Quartier-maître/Maître d’équipage pirate"] = {
271200,
},
["Maître artilleur pirate"] = {
271201,
},
["Supplantation du système"] = {
271207,
},
["Portal Effect: Kul Tiras"] = {
271208,
},
["Pirate Crew (Bandana, Red)"] = {
271209,
},
["Portail : Kul Tiras"] = {
271210,
282609,
},
["Pirate Crew (Bandana, Black)"] = {
271212,
},
["Faire le plein complet"] = {
271218,
},
["Ne m’interrompez pas"] = {
271221,
},
["Mise en place du siège"] = {
271223,
},
["Talanji dissipe la barrière"] = {
271226,
},
["Pirate Crew (Bandana, Blue)"] = {
271228,
},
["Chant purificateur"] = {
271229,
},
["Cantine"] = {
271230,
},
["Amplificateur de toucher mortel"] = {
271232,
271233,
},
["Client Scene: Cyrus and Genn"] = {
271234,
},
["Set Phase"] = {
271239,
273047,
273063,
},
["Effigy Credit"] = {
271248,
272430,
},
["Maîtrise du maléfice"] = {
271249,
},
["Kill Credit + Knockback Explosion"] = {
271251,
},
["Rituel bestial"] = {
271255,
},
["Incertitude"] = {
271258,
271260,
271263,
271266,
271267,
},
["Modèle de cumul de puissance d’azérite"] = {
271259,
271261,
271262,
},
["AI Cast - Ringing"] = {
271264,
317241,
},
["Échange de Trolls"] = {
271265,
277350,
277351,
277354,
277355,
},
["Frappe dentelée"] = {
271272,
315711,
370742,
441294,
1247058,
},
["Dire à Zallestrasza de commencer"] = {
271275,
},
["Barrière d’eau"] = {
271276,
277769,
391793,
400077,
},
["QA Visual Debug Enchant"] = {
271277,
},
["Tout le monde dehors !"] = {
271280,
271284,
271311,
271312,
271860,
271861,
271862,
271863,
},
["Relique égarée"] = {
271281,
},
["Coup maudit"] = {
271283,
},
["Frappe dorée"] = {
271285,
},
["Rossée précieuse"] = {
271286,
},
["Invocation d’un crabe vorace"] = {
271289,
},
["Courants fluides"] = {
271293,
271294,
271330,
},
["Broyeur de sang"] = {
271296,
271519,
271636,
271714,
271811,
},
["Téléportation à Chantorage"] = {
271304,
},
["Cosmetic - SitGround and Drink Breakable (Zandalari Bottle)"] = {
271307,
},
["Courant fluide"] = {
271313,
},
["Cosmetic - Teaching from a Book"] = {
271317,
272187,
292924,
},
["Collier de troupier d’assaut"] = {
271318,
},
["Prends tes jambes à ton cou !"] = {
271320,
},
["Jump 01"] = {
271321,
271322,
271323,
271324,
},
["Jump 02"] = {
271325,
271326,
271327,
271328,
},
["Shadowy Ghost Visual - Sound"] = {
271331,
},
["Entaille courbe"] = {
271332,
},
["Cosmetic - Taking Notes"] = {
271334,
397499,
424726,
},
["Pointe de tentacule"] = {
271335,
271336,
271339,
271481,
},
["Cosmetic - Reading over Table"] = {
271364,
},
["Pierre de foyer sûre"] = {
271365,
271366,
},
["Cancel Aura: Blind Eye"] = {
271368,
},
["Bouclier de foyer"] = {
271370,
292182,
},
["Dysfonctionnement !"] = {
271372,
271380,
271382,
271385,
271390,
271786,
271787,
271801,
299436,
321458,
330695,
1213474,
1222639,
},
["Gros bouton rouge de Razzbam"] = {
271374,
271376,
286603,
358833,
},
["Ouverture de la porte"] = {
271375,
331794,
331798,
},
["Bouquet"] = {
271377,
},
["Jeu des carapaces"] = {
271379,
290618,
},
["Kill Credit: Question Sister Adrianna"] = {
271383,
},
["Kill Credit: Question Brother Darrel"] = {
271386,
},
["Kill Credit: Question Sister Celicia"] = {
271387,
},
["Kill Credit: Question Brother Alen"] = {
271388,
},
["Expulsion affreuse"] = {
271389,
271392,
},
["Travel to Monastery Kill Credit"] = {
271391,
},
["Application de poudre"] = {
271399,
},
["PvP Supply Drop Open"] = {
271400,
},
["Travel to Stormsong Kill Credit"] = {
271402,
},
["Wedding Gift Credit"] = {
271403,
},
["PvP Supply Drop Open - Alliance Wins (Drustvar)"] = {
271404,
},
["Dialog"] = {
271405,
271407,
271408,
271413,
271414,
271415,
271417,
271418,
271419,
271420,
271421,
271422,
271423,
271424,
271425,
271426,
271453,
271454,
271458,
271459,
271460,
278327,
278329,
278330,
278331,
278333,
278335,
278336,
278337,
278339,
278340,
278342,
278348,
278352,
278358,
278360,
278361,
278362,
278363,
},
["Précipitations torrentielles"] = {
271409,
271410,
271412,
271416,
},
["PvP Supply Drop Open - Horde Wins (Drustvar)"] = {
271427,
},
["Fouet énergétique"] = {
271428,
},
["Spawn Neutral Crate On Ground"] = {
271429,
},
["Projectile de test"] = {
271430,
271432,
},
["Pierre de foyer refroidie"] = {
271431,
271433,
},
["Tic-tac, tic-tac"] = {
271435,
289033,
392434,
},
["Spawn Air Drop (Crate with Parachute)"] = {
271436,
},
["Coutelas"] = {
271443,
277292,
},
["Laser de minage"] = {
271445,
},
["Écrasement descendant"] = {
271449,
277294,
},
["Sélectionner"] = {
271450,
},
["Credit - All Offerings"] = {
271461,
},
["Poupée vaudou couverte de moisissures"] = {
271462,
271465,
271468,
},
["Placer le marqueur d’offrande"] = {
271463,
},
["Barrière lumineuse"] = {
271466,
},
["Tir au canon à main"] = {
271480,
271766,
},
["Torche de la surveillante"] = {
271488,
},
["Regard gênant"] = {
271489,
},
["Créer une bombe anti-robot"] = {
271490,
},
["Création d’objet : pendentif"] = {
271499,
274735,
},
["Utiliser"] = {
271500,
332130,
366784,
},
["Entaille moissonneuse"] = {
271508,
},
["Adaptation au nombre de joueurs"] = {
271511,
271533,
271620,
},
["Cosmetic - Carry Sail Canvas"] = {
271518,
},
["Shul-Nagruth Tentacle Visuals"] = {
271520,
},
["Vol vers la vallée Chantorage"] = {
271530,
},
["Maîtrise : Grâce"] = {
271534,
},
["Briser les chaînes de la mine marine"] = {
271535,
},
["Carapace cristalline"] = {
271536,
271537,
271538,
271539,
},
["Blindage ablatif"] = {
271540,
271542,
271543,
271544,
},
["Masque à gaz résistant à la peste"] = {
271541,
},
["Kill Credit: Blockade Cleared"] = {
271549,
},
["Havre scintillant"] = {
271557,
271559,
},
["Remontée d’eau"] = {
271558,
271560,
274963,
274964,
},
["Plainte de deuil"] = {
271561,
271562,
},
["Fluide d’embaumement"] = {
271563,
1306083,
},
["Fluide persistant"] = {
271564,
},
["Éclaboussure de fluide"] = {
271565,
271566,
},
["Bombe d’ouvrier pétrolier"] = {
271567,
},
["Mise à jour des interactions - Cible actuelle"] = {
271573,
},
["Carapace sauvage"] = {
271574,
271575,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
