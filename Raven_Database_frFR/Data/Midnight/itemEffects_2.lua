local _, database = ...
if database.expansion ~= "Midnight" or database.spellDataLoaded then return end

local spells = {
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
["Préhenseurs sombracine"] = {
414250,
},
["Loup de guerre blanc"] = {
414316,
},
["Griffon noir vorace"] = {
414323,
},
["Albatros à palmes dorées"] = {
414324,
418938,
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
["Idole d’Ohn’ahra"] = {
414338,
},
["Rusziona"] = {
414377,
},
["Pierre de Vol de tempête résonnante"] = {
414380,
},
["Belastrasza"] = {
414428,
},
["Métronographe de Melly"] = {
414551,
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
["Passeurs d’arme à gauche"] = {
414590,
},
["Fragment paracausal de Sulfuras"] = {
414856,
418894,
},
["Fragment paracausal de Val’anyr"] = {
414872,
418892,
},
["Fragment paracausal de Marteau-du-Destin"] = {
414928,
418898,
},
["Princesse Vorquistrasza"] = {
414934,
},
["Chocs martiaux"] = {
414936,
},
["Parure illusoire : rêves"] = {
414946,
},
["Zhusadormu"] = {
414962,
},
["Fragment paracausal d’Azzinoth"] = {
414968,
418899,
},
["Zalethgos"] = {
414973,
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
["Fragment paracausal de Deuillegivre"] = {
415006,
418897,
},
["Mort incarnée"] = {
415130,
},
["Lunettes de soleil dorées périodiques"] = {
415163,
},
["Métronographe++ de Melly"] = {
415175,
},
["Rituel d’incantateur"] = {
415213,
},
["Fragment paracausal de Nage-tonnerre, épée humide du Cherche-marée"] = {
415284,
418893,
},
["Habits de scelle-faille"] = {
415497,
},
["Potion de soins de Marcherêve"] = {
415569,
415628,
},
["Destinée encapsulée"] = {
421662,
},
["Destinée encapsulée supérieure"] = {
415613,
},
["Comme prévu"] = {
415646,
},
["Potion des rêves flétris"] = {
423414,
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
["Don du lLoup de guerre blanc"] = {
415887,
},
["Thé de paix léthargique"] = {
416001,
},
["Dévotion onirique"] = {
416047,
},
["Don du griffon noir vorace"] = {
416104,
},
["Plateau de fête amovible"] = {
416145,
416149,
},
["Pierre d’âme du seigneur Creuseplaie"] = {
416229,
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
["Grimoire du diablotin diabolique"] = {
416344,
},
["Grimoire du diablotin de sombrefeu"] = {
416352,
},
["Grimoire du diablotin de gangregivre"] = {
416360,
},
["Grimoire du diablotin brûle-effroi"] = {
416364,
},
["Grimoire du diablotin du Néant"] = {
416366,
},
["Grimoire du diablotin du Brasier infernal"] = {
416368,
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
["Placer la torche de moisson"] = {
416791,
},
["Harmonisation avec le Rêve"] = {
416877,
426871,
426931,
426932,
426933,
},
["Fyr’alath le Pourfendeur de rêve"] = {
417000,
420248,
},
["Pierre-écaille prophétique"] = {
417050,
417356,
},
["Rage de Fyr’alath"] = {
417131,
},
["Sabot-fourchu ancestral"] = {
417245,
},
["Sable vitrifié d’accélération"] = {
417449,
},
["Rusardeau"] = {
417464,
},
["Graine onirique gigantesque"] = {
425848,
},
["Rituel du chasseur corrompu gueule-du-Vide"] = {
417510,
},
["Grimoire du chasseur corrompu xorothien"] = {
417529,
},
["Gambit du voleur de temps"] = {
417534,
417545,
},
["Grimoire du chasseur corrompu antoréen"] = {
417546,
},
["Grimoire du gangregueule vorace"] = {
417547,
},
["Bannière fumante des Aspects"] = {
417591,
},
["Sablier minute"] = {
417592,
},
["Chapel quantique"] = {
417639,
},
["Petite graine onirique"] = {
425872,
},
["Tout assembler"] = {
417775,
},
["Chevaucheur de tempête algarien"] = {
417888,
},
["Pierre de Tyr résonnante"] = {
417939,
417959,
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
1286293,
},
["Masse quantique"] = {
1286292,
},
["Hache quantique"] = {
1286291,
},
["Estramaçon quantique"] = {
1286290,
},
["Bardiche quantique"] = {
1286289,
},
["Grand marteau quantique"] = {
1286288,
},
["Bâton quantique"] = {
1286287,
},
["Arme d’hast quantique"] = {
1286277,
},
["Arc quantique"] = {
1286286,
},
["Arbalète quantique"] = {
1286285,
},
["Arme à feu quantique"] = {
1286284,
},
["Couteau quantique"] = {
1286283,
},
["Coup de poing quantique"] = {
1286282,
},
["Glaives de guerre quantiques"] = {
417988,
1286281,
},
["Baguette quantique"] = {
1286280,
},
["Focalisateur quantique"] = {
1286279,
},
["Bouclier quantique"] = {
1286278,
},
["Bébé roncecorne"] = {
418029,
},
["Anguilli’dan"] = {
418036,
},
["Palsambleu"] = {
418038,
},
["Porte-ruine"] = {
418039,
},
["Exterminabot 9000"] = {
418041,
},
["Dragonnet de guerre d’obsidienne"] = {
418045,
},
["N’Rubis"] = {
418050,
},
["Miroir des lendemains fracturés"] = {
418527,
},
["Pattie"] = {
418078,
},
["Tobias"] = {
418079,
},
["Boulet de canon kultirassien"] = {
418088,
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
["Wyrm arborescent de bon augure"] = {
418286,
},
["Poussière onirique"] = {
418336,
},
["Expert"] = {
418357,
},
["Conduit verdoyant"] = {
418410,
418579,
},
["Fabrication de tablette"] = {
418446,
},
["Maillet mécanique"] = {
418448,
},
["Trahison dentelée"] = {
418454,
},
["19e anniversaire de WoW"] = {
418563,
},
["Rênes quantiques"] = {
418593,
},
["Porter les lunettes de soleil de Pedgi"] = {
418826,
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
["Cuissards de belliciste"] = {
418859,
},
["Garde-jambes de belliciste"] = {
418860,
},
["Jambières de belliciste"] = {
418861,
},
["Bassinet de belliciste"] = {
418866,
},
["Grand heaume de belliciste"] = {
418867,
},
["Cotte de mailles de belliciste"] = {
418871,
},
["Cabasset de belliciste"] = {
418872,
},
["Cuirasse de belliciste"] = {
418874,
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
["Baliste nord"] = {
418903,
},
["Tranchoir de chauvin"] = {
418906,
},
["Robe de chauvin"] = {
418907,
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
["Cabasset de chauvin"] = {
418929,
},
["Cuirasse de chauvin"] = {
418930,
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
["Créer une étincelle des rêves"] = {
419168,
},
["Soies de la secte anonyme"] = {
419178,
},
["Uniforme d’onyx de sang"] = {
419220,
},
["Arcanes du haut érudit"] = {
419249,
},
["Lacération du chef de guerre"] = {
419261,
},
["Lumière du lion"] = {
419267,
},
["Chronostase"] = {
419271,
},
["Hurlesang, la puissance du chef de guerre"] = {
419341,
},
["Chevaucheur terrifiant de la veillée"] = {
419345,
},
["Charme de soigneur du Rêve"] = {
419368,
420740,
},
["Domaine infini"] = {
419421,
},
["Fyrn"] = {
419467,
},
["Entrelacs purifiant"] = {
419528,
},
["Consume Infinitea [DNT]"] = {
419543,
},
["Métronographe+++ de Melly"] = {
419549,
},
["Grrloc gigantissime"] = {
419567,
},
["Bague inébranlable"] = {
419734,
},
["Sceau de théurge"] = {
419739,
},
["P’tit Aile-de-Givre"] = {
419773,
},
["[DNT] Slime Glob Looted Event"] = {
419776,
},
["[DNT] On Looted Send Event"] = {
419813,
419816,
},
["Ensemble : tenue de parade d’acolyte infini"] = {
419820,
},
["Feu de joie embrasé"] = {
419822,
},
["Fragrances des spores"] = {
420046,
},
["Remplissage de seau"] = {
421030,
},
["Médaille de conquête"] = {
471864,
},
["Fleur vacillante"] = {
420085,
},
["Glacemonde azur"] = {
420097,
},
["Arrosage de plante"] = {
469643,
},
["[DNT] Secrets - Toast - Found Clue"] = {
420213,
},
["[DNT] Secret Complete"] = {
420215,
},
["Écusson de mérite de la Lame d’ébène"] = {
420223,
},
["Miroir d’humilité"] = {
420343,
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
["Pierre de foyer en terre de rôdeur des profondeurs"] = {
420418,
},
["Tenue de parade de magistère de bataille"] = {
420520,
},
["Enchantement de magistère de bataille"] = {
420521,
},
["Totem druidique"] = {
420578,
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
["Établir les notes d’Eadward"] = {
420649,
},
["[DNT]  Prologue Skip Prompt"] = {
420655,
},
["Fragmenter"] = {
454609,
454683,
454684,
454685,
},
["Lames kaldorei de traditionaliste"] = {
421070,
},
["Invocation de disque de Titan"] = {
421085,
},
["Pierre de foyer de Medivh"] = {
421147,
},
["Préparation du parcours"] = {
421225,
},
["Clé des Titans de Tyr"] = {
421255,
},
["[DNT] 10.2.0 Mount Unlock - Q2 - Ash's Book Read"] = {
421426,
},
["P’tit Maggz"] = {
421516,
},
["Chapeauchope"] = {
421645,
},
["Ensemble : parure de protecteur kaldorei"] = {
421666,
},
["Griffon des tempêtes de bac à sable"] = {
421692,
},
["Création de casque"] = {
421763,
},
["Arsenal : cache d’armes cosmiques"] = {
421823,
},
["Arrosoir enchanté"] = {
421843,
},
["Cristal de focalisation des Titans"] = {
421889,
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
["Don de la vengeance ursine"] = {
421990,
},
["Placement discret de chapeau"] = {
422008,
},
["Initiateur de téléportation"] = {
422059,
},
["Sorbet d’eau-de-feu sans sucre"] = {
422075,
},
["Bouture fumante"] = {
422081,
422083,
},
["Belor’relos, le Mande-soleil"] = {
422141,
},
["Maelström solaire"] = {
422146,
},
["Pierre de foyer de la Flamme"] = {
422284,
},
["Cartouchière des Lames perverties"] = {
422297,
},
["Lame plantée"] = {
422303,
},
["Soutien d’Erden"] = {
422326,
},
["Soutien de Lydiara"] = {
422327,
},
["Soutien de Shalasar"] = {
422328,
},
["Ensemble : costume de champion des Réprouvés"] = {
422437,
},
["Branche de l’ancien tourmenté"] = {
422440,
},
["Racines de l’ancien tourmenté"] = {
422441,
},
["Marque sigillaire cataclysmique"] = {
422479,
},
["Armoredon verdoyant"] = {
422486,
},
["Ensemble : holo-binocles à calibrage chromatique"] = {
422554,
},
["Ensemble : lunettes de soleil tueuses bio-optiques à calibrage chromatique"] = {
422556,
},
["Ensemble : armure rétinienne à calibrage chromatique"] = {
422557,
},
["Ensemble : canons crâniens à calibrage chromatique"] = {
422579,
},
["Ensemble : bésicles ectoplasmiques à calibrage chromatique"] = {
422580,
},
["Ragecœur corrompu"] = {
422652,
},
["Ensemble : costume de chevaucheur de tempête"] = {
422666,
},
["Ensemble : costume de chevaucheur de tempête tonitruante"] = {
422722,
},
["Combiner des restes d’élémentaire"] = {
422739,
},
["Druid Feral 10.2 Class Set 2pc"] = {
422747,
},
["Druid Feral 10.2 Class Set 4pc"] = {
422748,
},
["Rage d’ombreflamme"] = {
422750,
},
["Champignon sain"] = {
422840,
},
["Champignon de Maîtrise"] = {
422842,
},
["Champignon hâtif"] = {
422843,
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
["Fuseau démêleur de Nymue"] = {
422953,
422956,
},
["Frozenheart's Wrath - 1 [DNT]"] = {
422973,
},
["Cendres de la braisâme"] = {
423021,
},
["Ensemble : grande tenue d’Amirdrassil"] = {
423067,
},
["Cristal chatoyant"] = {
423074,
},
["Augure de la flamme primordiale"] = {
423124,
},
["Cristal de dispersion pillé"] = {
423404,
},
["Orbe restauré"] = {
423408,
},
["Floraison d’Amirdrassil"] = {
423418,
},
["Murmures diffus du Rêve"] = {
423532,
},
["Murmures tangibles du Rêve"] = {
423537,
},
["Potion de Marche sur l’eau instable"] = {
423637,
},
["Pépé de fête"] = {
423674,
},
["Poussée onirique à moitié oubliée"] = {
423721,
},
["Capteur d’afflux"] = {
423764,
},
["Connaissance des voies temporelles"] = {
423860,
471543,
1229052,
1258529,
},
["Défenseurs de la poussée amicale"] = {
423865,
},
["Cerf du Rêve bourgeonnant"] = {
423871,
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
},
["Gardien du printemps"] = {
423880,
},
["Cerf du Rêve lunaire"] = {
423891,
},
["Le rempart de l’hiver"] = {
423902,
},
["Floraisons de rêve dansantes"] = {
423905,
},
["Rocher préféré de Moragh"] = {
423920,
},
["Plume verdoyante d’Ori"] = {
423921,
},
["Croc de griffenuit frénétique"] = {
423925,
},
["Rune de Criniombre"] = {
423926,
},
["Pincée de magie de Rêve"] = {
423927,
},
["Partager la songefeuille en lambeaux"] = {
423947,
},
["lié à l’ombre"] = {
423972,
},
["Pyroseigneur runique"] = {
424009,
},
["Bannière des Réjouissances glaciales"] = {
424022,
},
["Poigne de spores lumineuses symbiotiques"] = {
424024,
429135,
},
["Graine onirique éternelle"] = {
424029,
},
["Chapelet de spécialités culinaires"] = {
424051,
},
["Voile de somnichouette"] = {
424056,
},
["Kriss flamboyant de Fystia"] = {
424073,
},
["Réacteurs de saut de Mimiron"] = {
424082,
},
["Fusion de réacteurs de saut"] = {
424084,
},
["Ensemble : fardeaux temporels"] = {
424097,
},
["Racine de feu"] = {
424105,
},
["Appliquer le jus de fruit"] = {
424219,
},
["Lier la clé mythique au donjon Trône des marées"] = {
424249,
},
["Manteau chaud d’Henri"] = {
424297,
},
["Ombreflamme affamée"] = {
424320,
},
["Tisse destin"] = {
443568,
1240695,
},
["Griffe de mande-épines"] = {
424406,
425177,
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
["Paladin Retribution 10.2 Class Set 2pc"] = {
424513,
},
["Bête lunaire vicieuse"] = {
424534,
424535,
},
["Drake du gladiateur draconique"] = {
424539,
},
["Tenue de soirée de capitaine des cieux"] = {
424542,
},
["Tenue de bal masqué de capitaine des cieux"] = {
424544,
},
["Paladin Retribution 10.2 Class Set 4pc"] = {
424572,
},
["Bakar hérissé à fourrure brune"] = {
424601,
},
["Taïvan"] = {
424607,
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
["Attache de bobine de lien"] = {
424845,
},
["Mange-rêve"] = {
424846,
},
["Songefeuille réparée"] = {
425023,
},
["Plume féerique de Q’onzu"] = {
425126,
},
["Retour d’élément résolu"] = {
425135,
},
["Stabilité éveillée"] = {
425248,
},
["Contrat : Gardiens du Rêve"] = {
425263,
425305,
425306,
425308,
},
["Drake fantasque épanoui"] = {
425338,
},
["Bonbombe !"] = {
425347,
},
["Télécommande d’O.D.I.E."] = {
425399,
428367,
430206,
430227,
},
["Glissedrake du gladiateur verdoyant"] = {
425416,
},
["Sergent Garnouille"] = {
425454,
},
["Graine à croissance rapide"] = {
425503,
},
["Présence nourricière"] = {
425579,
},
["Insigne des Gardiens du Rêve"] = {
425586,
425587,
425588,
425590,
429240,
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
["Bonbombes envoyées !"] = {
425641,
},
["Berceau de la nature"] = {
425693,
},
["Bouteille de lumière"] = {
425813,
},
["Essence incandescente"] = {
425838,
426327,
},
["[DND] Summon Magical Monument"] = {
425839,
},
["Souffle du Rêve"] = {
425847,
},
["Graine onirique dodue"] = {
425871,
},
["Rune de Vantus : Amirdrassil, l’Espoir du Rêve"] = {
425914,
425915,
425916,
425954,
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
["Pennon de légende verdoyant"] = {
425994,
},
["Renforcement des éphémères résonnantes"] = {
425996,
},
["Rêverie"] = {
426037,
},
["Bluélou"] = {
426060,
},
["Marque de la somnichouette léthargique"] = {
426075,
},
["[DNT] Ping Ducks"] = {
426120,
436279,
},
["Lier la clé mythique au donjon Aube de l’Infini : Repos de Galakrond"] = {
426122,
},
["Lier la clé mythique au donjon Aube de l’Infini : cime de Murozond"] = {
426123,
},
["Scarabée issu du Rêve"] = {
426137,
},
["Sabot-du-Rêve"] = {
426148,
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
["Créer une marque de la somnichouette léthargique"] = {
426172,
},
["Siaiste"] = {
426187,
},
["Rompillette"] = {
426193,
},
["Chi Ji, la Grue rouge"] = {
437072,
437108,
},
["Folie des grandeurs de Fumeron"] = {
426288,
},
["Kal’andu"] = {
426319,
},
["Plumes amicales"] = {
426328,
},
["Casque de rêve épanouissant"] = {
426332,
426386,
},
["Marque de criniombre"] = {
426335,
},
["Pique-trotte"] = {
426343,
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
443037,
},
["Chaussettes festives"] = {
426377,
},
["Marque de sabre de rêve sempervirent"] = {
426426,
},
["Attache verdoyante"] = {
426434,
426552,
},
["Marque du serre de rêve sable"] = {
426439,
},
["[DNT] Conversation Trigger"] = {
426440,
428754,
428755,
428756,
1227057,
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
["Griffe bénie par la Lune"] = {
426485,
},
["Sabron"] = {
426539,
},
["Elmer"] = {
426540,
},
["Épicéa"] = {
426544,
},
["Genévrier"] = {
426545,
},
["Hologemme de rechange"] = {
426620,
},
["[DNT] Flower Kill Credit"] = {
426646,
},
["Poste à chouette"] = {
426679,
},
["Emblème de gardien du Rêve"] = {
426729,
428818,
428836,
428839,
428890,
428980,
},
["Appareil photo emprunté"] = {
426767,
},
["Idole de serpent torsadé"] = {
426827,
},
["Sacoche scintillante d’écus oniriques de drake"] = {
426882,
},
["Pogne chatoyante d’écus oniriques de wyrm"] = {
426937,
},
["Bouquet smaragdin d’écus oniriques d’Aspect"] = {
426939,
},
["Serre de rêve printanier"] = {
426955,
},
["Sacoche d’écus oniriques de drake"] = {
426966,
},
["Serre de rêve ocre"] = {
427041,
},
["Serre de rêve douceneige"] = {
427043,
},
["Totem de vent de Roska"] = {
427046,
},
["Opportuniste"] = {
427054,
},
["Ankh de réincarnation"] = {
427064,
443858,
},
["Étreinte de Fyr’alath"] = {
427075,
},
["Snorri"] = {
427104,
},
["Lieur de rêve, Métier à tisser du Grand cycle"] = {
427110,
},
["Toile de rêves"] = {
427113,
},
["Xena, le moustanche fantaisiste"] = {
427125,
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
["Canalisation lumineuse"] = {
1252131,
},
["Pierre d’alchimiste algarie"] = {
427185,
432421,
},
["Délugène"] = {
427222,
},
["Serr"] = {
427224,
},
["Broutétoiles"] = {
427226,
},
["Totem de terre de Roska"] = {
427228,
},
["Taille-rêve cruel"] = {
427265,
},
["Collier ouroboréal"] = {
427267,
},
["Lit de feuilles improvisé"] = {
427288,
},
["Mitzy"] = {
427289,
},
["Ensemble : ornements de zélote écarlate"] = {
427383,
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
["Emblème de gardien ou gardienne du Rêve"] = {
427475,
},
["Pogne d’écus oniriques de wyrm"] = {
427476,
},
["Mammythe"] = {
427546,
},
["Imaginaile"] = {
427549,
},
["Totem de feu de Roska"] = {
427611,
428525,
},
["Alara’shinu"] = {
427676,
},
["P’tit Irion"] = {
427682,
},
["Salatrance"] = {
427724,
},
["Souvenir pillé"] = {
427731,
},
["Raie de mana cherche-cœur"] = {
427777,
},
["D’yeux que pour vous"] = {
427779,
},
["Invocation d’un modulateur de simulateur romantique"] = {
427782,
},
["Combiner les fioles"] = {
427813,
},
["Clair de lune coalescent"] = {
427844,
},
["Heaume pillé"] = {
427849,
},
["Fauteurs de troubles en pagaille de Baie-de-Lune"] = {
427939,
},
["Charme de Kevo ya Siti"] = {
427968,
},
["Fusée de factionnaire"] = {
427993,
},
["Scarabée en cuivre orné de joyaux"] = {
428005,
},
["Incognitro, le gangrecycle indéchiffrable"] = {
428013,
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
["Marque du serre de rêve boréal"] = {
428045,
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
["Cyclobraise forgé par la haine"] = {
428067,
},
["Cyclomort Feu-du-Vide"] = {
428068,
},
["Ensemble : fardeau de justice implacable"] = {
428081,
},
["Ensemble : nécessaire de pisteur bat-le-désert"] = {
428119,
},
["[DNT] Bomb Credit"] = {
428127,
},
["Omni-tempête"] = {
428181,
},
["Ensemble : armure de plaques de brise-drake"] = {
428218,
},
["Ensemble : armure de plaques de garde-écaille"] = {
428222,
},
["Ensemble : cotte de mailles de brise-drake"] = {
428234,
},
["Ensemble : cotte de mailles de garde-écaille"] = {
428236,
},
["Ensemble : armure de brise-drake en cuir"] = {
428240,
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
["[DNT] Big Relax Kill Credit"] = {
428251,
},
["Arsenal : marteau à pointes de brise-drake"] = {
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
["Arsenal : hache de brise-drake"] = {
428270,
},
["Arsenal : bouclier de brise-drake"] = {
428272,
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
["Arsenal : main gauche de brise-drake"] = {
428286,
},
["Arsenal : baguette de brise-drake"] = {
428287,
},
["Arsenal : fusil de brise-drake"] = {
428289,
},
["Arsenal : fusil de garde-écaille"] = {
428301,
},
["Arsenal : baguette de garde-écaille"] = {
428302,
},
["Arsenal : main gauche de garde-écaille"] = {
428305,
},
["Arsenal : gourdin de garde-écaille"] = {
428306,
},
["Arsenal : estramaçon de garde-écaille"] = {
428308,
},
["Arsenal : arme d’hast de garde-écaille"] = {
428311,
},
["Arsenal : bouclier de garde-écaille"] = {
428313,
},
["Arsenal : hache de garde-écaille"] = {
428315,
},
["Arsenal : glaive de guerre de garde-écaille"] = {
428318,
},
["Arsenal : dague de garde-écaille"] = {
428319,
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
["Bougie pillée"] = {
428379,
453791,
},
["Bandage du cours du temps"] = {
428448,
},
["Arsenal : marteaux-tempête de chevaucheur de tempête"] = {
428460,
},
["Rose de la romance"] = {
428495,
},
["Plume de la lune de fumée rouge"] = {
428622,
},
["Révélation des présages"] = {
428667,
},
["Arsenal : lames du temple des Murmures"] = {
428681,
},
["Lancer de fruit de léthargie"] = {
428702,
},
["Ensemble : héritage des Draeneï"] = {
428734,
},
["Cendre de la camaraderie"] = {
428736,
},
["Chapelet divin"] = {
428768,
},
["Carapace de scarabée"] = {
428788,
},
["Gigantificateur"] = {
428791,
},
["Rose de l’amitié"] = {
428817,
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
["Rune d’ombrelien"] = {
429136,
},
["Vélin sophique concentré"] = {
429137,
},
["Glyphe du caméléon lunaire"] = {
429149,
},
["Le caméléon lunaire"] = {
429141,
},
["[DNT] Normal Loot"] = {
429702,
},
["Épanouissement de Haut-Soleil"] = {
429214,
436465,
},
["Spores empressées"] = {
429225,
},
["Bouclier de maître-bricoleur"] = {
429230,
436466,
},
["Sang de génésaure coagulé"] = {
429244,
},
["Remplissage aqueux"] = {
429257,
},
["Défense de Xeri’tac"] = {
429267,
},
["Lame d’arcaniste"] = {
429270,
436459,
},
["Protection antique"] = {
429271,
},
["Bannière onirique des Aspects"] = {
429364,
},
["Feu de victoire"] = {
429410,
436467,
},
["Tilet"] = {
429423,
},
["Ensemble : héritage des Sombrelances"] = {
429468,
},
["Crochet écrabouilleur"] = {
429561,
},
["Chaussures pillées"] = {
429656,
},
["Créer une étincelle d’éveil"] = {
429921,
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
["Branche de Fanécorce"] = {
430142,
},
["Créer de la vase élémentaire"] = {
430164,
},
["Trousse pillée"] = {
430190,
},
["Rôdeur gilnéen"] = {
430225,
},
["Souvenirs de Gilnéas"] = {
430265,
},
["Choix du Gouffre"] = {
430308,
},
["Instructions de réparation"] = {
430351,
},
["Canot de l’amour délicieux"] = {
430488,
},
["Pennon de légende draconique"] = {
430508,
},
["Montrer la lumière"] = {
430551,
},
["Potion de soins algarie"] = {
431416,
},
["Potion de mana algarie"] = {
431418,
},
["Délice cavernicole"] = {
431419,
},
["Sérum de l’âme assoupie"] = {
431422,
},
["Breuvage de révélations choquantes"] = {
431432,
},
["Flacon grotesque"] = {
460074,
},
["Potion de concentration inébranlable"] = {
431914,
},
["Potion de ligne de front"] = {
431925,
},
["Potion tempérée"] = {
431932,
},
["Potion du guépard relevé"] = {
431941,
},
["Flacon d’agressivité tempérée"] = {
431971,
},
["Flacon de rapidité tempérée"] = {
431972,
},
["Flacon de polyvalence tempérée"] = {
431973,
},
["Flacon de maîtrise tempérée"] = {
431974,
},
["Flacon de chaos alchimique"] = {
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
["Flacon vicieux de boulet de démolition"] = {
430611,
432452,
},
["Flacon de grâce salvatrice"] = {
432473,
},
["Flasque d’inventivité concentrée"] = {
432306,
},
["Flasque de vision véritable"] = {
432265,
},
["Flasque d’ambidextrie améliorée"] = {
432304,
},
["Flasque des saisons abondantes"] = {
432286,
},
["Cor des abysses"] = {
430760,
},
["Tire-loin d’Auebry"] = {
460610,
},
["Bidule d’Exgi"] = {
430801,
},
["Premiers soins"] = {
430836,
462162,
462167,
1229384,
1293411,
},
["Invocation d’une table de jeu"] = {
430884,
},
["Lancer de pupille de verre"] = {
430921,
},
["Create Item and Kill Credit [DNT]"] = {
431009,
},
["Balai de plafond"] = {
431013,
},
["Jouer un joker"] = {
431019,
},
["Lancer une explosion lumineuse rose"] = {
431058,
},
["Marquer la quête"] = {
431124,
431126,
431127,
},
["[DNT] Starter Pirate Gear - Health Poition"] = {
431140,
},
["[DNT] Kill Credit - Orders"] = {
431153,
},
["Ensemble de classe de chasseur Précision 10.2 (2 pièces)"] = {
431168,
},
["Ensemble de classe de chasseur Précision 10.2 (4 pièces)"] = {
431172,
},
["Recommandation draconique"] = {
431284,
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
["Renard amicalin"] = {
431357,
},
["Renard-du-ciel majestueux"] = {
431359,
},
["Rôdeur du ciel crépusculaire"] = {
431360,
},
["Avance prudente"] = {
431424,
},
["Laisse de lynx"] = {
431465,
},
["Sphère de mana"] = {
431501,
432730,
432737,
432744,
},
["Jarre pillée"] = {
431553,
},
["Possibilités infinies"] = {
431709,
},
["Cape de potentiel infini"] = {
431760,
},
["Pogne d’écus éveillés de wyrm"] = {
431789,
},
["Panier béant d’écus éveillés d’Aspects"] = {
431857,
},
["Sacoche agitée d’écus éveillés de drake"] = {
431859,
},
["Pogne vive d’écus éveillés de wyrm"] = {
431867,
},
["[DNT] Item Purchase Check"] = {
431869,
},
["[DNT] Starter Pirate Gear - Consumable"] = {
431882,
},
["Parasol délicat en soie"] = {
431949,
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
["Arsenal : Quel’Serrar, lames nées-du-ciel"] = {
432347,
},
["Passer à la dernière étape du scénario"] = {
432350,
},
["Terreur incendiaire"] = {
432438,
433360,
},
["Tapis volant noble"] = {
432455,
},
["Combiner les moitiés de clé"] = {
432471,
},
["Hache incandescente"] = {
432490,
432752,
432754,
432756,
},
["Déguisement de canard"] = {
432494,
436280,
},
["Flacon vicieux de fureur manifestée"] = {
432497,
},
["Chausse-trapes explosives"] = {
432541,
432759,
432762,
432764,
},
["Disparition dans l’ombre"] = {
432547,
432765,
432766,
432767,
},
["Paon azur majestueux"] = {
432558,
},
["Paon d’éclat du soleil"] = {
432562,
},
["Paon du crépuscule étoilé"] = {
432564,
},
["Faëmorphe"] = {
432594,
432768,
432769,
432770,
},
["Trotte-bois argileux"] = {
432610,
},
["Nelle"] = {
432844,
},
["Préparation de chaudron de flacon algari"] = {
432877,
432878,
432879,
},
["Rosiptère"] = {
432888,
},
["Grimoire de l’observateur antique"] = {
432954,
},
["Ça poisse !"] = {
433647,
},
["Quelque chose ne va pas"] = {
433648,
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
["Beillatrice"] = {
433098,
},
["Putride"] = {
433649,
},
["Comme un poisson dans l’eau"] = {
433650,
},
["Minerai pillé"] = {
433179,
},
["Carte de Hearthstone : Croisée écarlate"] = {
433197,
},
["Carte de Hearthstone : Mot de l’ombre, Ruine"] = {
433202,
},
["Tortue bleue de bataille sauvage"] = {
433281,
},
["Préparation de chaudron de potion algarie"] = {
433292,
433293,
433294,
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
["Ensemble : collection lavande de joie du printemps"] = {
433352,
},
["Grimoire de l’observateur foudroyé"] = {
433451,
},
["Grimoire de l’observateur zélé"] = {
433452,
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
["Decor Item Test"] = {
433476,
},
["Torche pillée"] = {
433500,
436338,
440810,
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
["Carte de Hearthstone : Cairne Sabot-de-Sang"] = {
433543,
},
["Éclaboussure !"] = {
433651,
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
["Ensemble : tenue lavande de joie du printemps"] = {
433644,
},
["Trésor pillé"] = {
433659,
436108,
436238,
436250,
},
["Totem d’eau de Roska"] = {
433676,
},
["Lance-gravité gnome"] = {
433793,
},
["Sacoche d’écus éveillés de drake"] = {
433790,
},
["Reese"] = {
433791,
},
["Bourse d’écus éveillés de Dragonnet"] = {
433800,
},
["Hap’he"] = {
433802,
},
["TEMP [DNT]"] = {
1217174,
},
["Ensemble : nécessaire de générale forestière-sombre"] = {
433822,
},
["[DNT] Get Thread"] = {
433916,
},
["Petit gobelet draconique"] = {
433944,
},
["Application de cataplasme"] = {
433951,
434045,
},
["Petit chapeau d’exploration"] = {
433972,
},
["Petit cache-oreilles"] = {
433975,
},
["Carte de Hearthstone : Main de protection"] = {
434088,
},
["Temps en bouteille"] = {
434134,
},
["Casse-croûte pour perroquet"] = {
434146,
},
["Ordres de travail"] = {
434156,
},
["Bonbon drakônide ancien"] = {
434173,
},
["Étrange bonhomme de neige"] = {
434228,
},
["Armoredon infini"] = {
434462,
},
["Serre de rêve vicieuse"] = {
434470,
434477,
},
["Ambre massif"] = {
434536,
},
["Pièges d’acier"] = {
434598,
434679,
434681,
434684,
},
["Bombe incendiaire antifongique"] = {
434736,
},
["TBD Earthen DPS Trinket effect"] = {
434764,
},
["Filou"] = {
434792,
},
["Bombe d’étoiles"] = {
434880,
435030,
435032,
435034,
},
["Objet de test A"] = {
434886,
434891,
},
["Objet de test B"] = {
434887,
434893,
},
["Chapeau de désinsectisation"] = {
434916,
},
["[DNT] Hold"] = {
474099,
},
["Fiole d’huile essentielle"] = {
435035,
435055,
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
["Quilen gardien"] = {
435115,
},
["Quilen marbré"] = {
435118,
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
["Chèvre de monte des neiges"] = {
435131,
},
["Petite chèvre de monte rousse"] = {
435133,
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
["Mushan marche-rivière"] = {
435160,
},
["Mushan pâle"] = {
435161,
},
["Lumière cristallisée"] = {
435228,
},
["Blasphémite perspicace"] = {
435230,
},
["Libérer le vent de Freya"] = {
435273,
435773,
},
["Flèche glaçante"] = {
435276,
435288,
435290,
435295,
},
["Ensemble : Fardeau de justice implacable scintillant"] = {
435299,
},
["Ensemble : fardeau de justice implacable au clair de lune"] = {
435300,
},
["Blasphémite culminante"] = {
435318,
},
["Blasphémite insaisissable"] = {
435319,
},
["Pierre de sang endurante"] = {
435320,
},
["Pierre de sang cognitive"] = {
435321,
},
["Pierre de sang déterminée"] = {
435322,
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
},
["Pierre du Néant prismatique"] = {
435332,
435992,
},
["Lumière stellaire capturée"] = {
435333,
460521,
},
["Magnifique monture de joaillier"] = {
435334,
438737,
},
["Plantation de graine de Khaz Algar"] = {
435343,
},
["Lunettes de joaillerie extravagantes"] = {
435372,
},
["Cristal d’enchantement"] = {
435374,
},
["Lunettes grossissantes de maître faussaire"] = {
435376,
},
["Bésicles de romancière"] = {
435378,
},
["Lien bienfaiteur"] = {
435382,
436132,
},
["Médaillon à gemme fracturée"] = {
435383,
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
},
["Piège abyssal"] = {
435475,
440771,
},
["Flûte d’ami fongique"] = {
435479,
},
["Tissage en soie"] = {
435482,
},
["Sérum de plaisirs débridés"] = {
438592,
},
["Concoction : Baiser de la mort"] = {
435493,
},
["Couteau rituel liant les ombres"] = {
435502,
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
["Bougie parfumée au café"] = {
435882,
},
["[DNT] Purchase Buckle"] = {
436007,
},
["Chaînes de chasse"] = {
436031,
436211,
436229,
436240,
},
["Établir le lien bienfaiteur"] = {
436085,
},
["Pioche brise-poussière"] = {
436133,
},
["Fiole de phéromones agressives"] = {
436176,
},
["Claquereau toxique"] = {
436254,
436308,
436310,
436312,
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
436585,
},
["Roquettes de colle gobeline"] = {
436603,
},
["L’embuscade"] = {
436626,
},
["Objet de test C"] = {
436651,
},
["Appât à jeune araignée"] = {
436717,
},
["Gemmes fracturées"] = {
436869,
},
["Play Convo [DNT]"] = {
468254,
},
["Tempête de vie"] = {
437014,
437016,
},
["[DNT] Portal to the Windward Isle"] = {
437035,
},
["Mérou sombrœil"] = {
437097,
},
["Canonnade de Labarrique"] = {
437110,
},
["Polly l’Emplumée"] = {
437162,
},
["Caisse de poulets"] = {
437263,
},
["Transformation élémentaire"] = {
437495,
438489,
},
["Glamrok"] = {
437601,
},
["Fusée de signalisation de Sainte-Chute"] = {
437628,
},
["Déguiseur en canard"] = {
437726,
},
["Explosifs pillés"] = {
437759,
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
["Déverrouiller le déguisement de canard rose"] = {
437967,
},
["Déverrouiller le déguisement de canard blanc"] = {
437970,
},
["Déverrouiller le déguisement de canard jaune"] = {
437974,
},
["Tricorne empanaché minuscule"] = {
438055,
},
["Grenade odoriférante"] = {
438274,
},
["Bière de vie"] = {
438407,
},
["Panneau d’avertissement brun"] = {
438546,
},
["Poigne du cours du temps"] = {
438570,
},
["Hologemme draenique"] = {
438606,
},
["Sloop à l’épreuve des tempêtes"] = {
438619,
},
["Ensemble : armure entaillée de gladiateur"] = {
438746,
},
["Ensemble : armure endommagée de gladiateur"] = {
438747,
},
["Cor de déclaration"] = {
438753,
},
["Titille"] = {
438775,
},
["[DNT] Push Socket Gem Tutorial"] = {
438882,
},
["[DNT] Socket Gem Tutorial Credit"] = {
438884,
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
["[DNT] Push Scrapping Tutorial"] = {
438978,
},
["Kill Credit: Improved Poultice Acquired [DNT]"] = {
439011,
},
["Aile d’éveil en pierre"] = {
439058,
},
["Aile d’éveil rubis"] = {
439060,
},
["Ralliement des troupes"] = {
439137,
},
["Lycodrac en voyage"] = {
439138,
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
["Courage audacieux"] = {
439413,
},
["Résidu dévorant"] = {
450905,
},
["Résidu vorace"] = {
450903,
},
["Résidu affamé"] = {
450904,
},
["Lance-fusées de factionnaire"] = {
439572,
},
["Ensemble : tenue de corsaire sans peur"] = {
439634,
},
["Bougie de Sang noir"] = {
439819,
},
["Courge A pillée"] = {
439833,
441446,
},
["Courge B pillée"] = {
439839,
},
["Courge C pillée"] = {
439844,
},
["Vieille botte récupérée"] = {
439855,
},
["Invocation d’un fouisseur cavernicole à deux têtes"] = {
439898,
},
["Invocation de Profondim"] = {
439994,
},
["Machine fantastique"] = {
440003,
},
["Brosse à cheveux poussiéreuse"] = {
440009,
},
["Grande sacoche d’écus oniriques de drake"] = {
440088,
},
["Grande bourse d’écus éveillés de Dragonnet"] = {
440103,
},
["Une vieille botte"] = {
440230,
},
["Brouette"] = {
440244,
},
["Balai"] = {
440245,
},
["Parchemin intemporel d’intelligence"] = {
440354,
},
["Parchemin intemporel de robustesse"] = {
440355,
},
["Parchemin intemporel du fauve"] = {
440361,
},
["Parchemin intemporel de Cri de guerre"] = {
440364,
},
["Mangeur d’âmes de Zovaal"] = {
440444,
},
["Écaille de l’Éveil"] = {
440537,
440572,
},
["Terminer le suivi de quête"] = {
440654,
},
["Combinaison de pierre du Néant"] = {
440698,
},
["Bandages récupérés"] = {
440729,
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
440839,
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
["Remettez-moi à l’eau"] = {
440905,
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
["Arsenal : outils de disciple de Krag’wa"] = {
440973,
},
["Offensif : Flèche glaçante"] = {
440983,
},
["Phéromones nérubiennes"] = {
441023,
},
["Bouteille pillée"] = {
441031,
},
["Tambours intemporels"] = {
441076,
},
["Fiole du cours du temps"] = {
441079,
},
["Philtre de puissance du cours du temps"] = {
441108,
},
["Breuvage de santé du cours du temps"] = {
441109,
},
["Friandise pour drake"] = {
441117,
1225965,
},
["Des abeilles ?"] = {
441148,
},
["Bon de Nostwin"] = {
441154,
1225967,
},
["Parchemin d’invocation"] = {
441169,
},
["Frénésie vertueuse"] = {
441198,
441199,
},
["Martyr sacré"] = {
441209,
441210,
},
["Trousse de réparation"] = {
441251,
},
["Gravure de pioche"] = {
441296,
},
["Griffon doré remémoré"] = {
441324,
},
["Coursier du vent remémoré"] = {
441325,
},
["Œuf délicieux"] = {
441330,
},
["Propagande de l’Ordre de la nuit"] = {
441366,
},
["Mode arachnophobie"] = {
441437,
},
["Moule savoureuse"] = {
441443,
},
["Sac d’épices"] = {
441444,
},
["Manche d’arme bénie"] = {
443743,
},
["Bande d’armure frémissante"] = {
443902,
},
["Traction de toile"] = {
450901,
},
["Contrôleur de Rémi"] = {
441563,
},
["Rivepatte remémorée"] = {
441643,
},
["Grenade de phéromones"] = {
441663,
},
["Piège à grenouilles de Roche-Tranquille"] = {
441756,
},
["Pterreurdactyle d’ambre"] = {
441794,
},
["Chaise de plage colorée"] = {
441839,
},
["Œil de l’Éveil"] = {
441871,
},
["Jarre de lumiptères"] = {
442106,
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
["Offensif : Claquereau toxique"] = {
441978,
},
["Utilitaire : Chausse-trapes explosives"] = {
441979,
},
["Utilitaire : Disparition dans l’ombre"] = {
441980,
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
["Utilitaire : Pièges d’acier"] = {
441995,
},
["Utilitaire : Tempête de vent"] = {
441996,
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
["Éclat pillé"] = {
442093,
},
["Éclat luminescent"] = {
442136,
},
["Extraction élémentaire"] = {
442171,
},
["Seringue de souilleur"] = {
442205,
},
["Toile réactive"] = {
442208,
},
["Bannière draconique des Aspects"] = {
442240,
},
["Assemblage remémoré"] = {
442327,
},
["Engeance remémorée"] = {
442337,
},
["Mécarmure cavepierre"] = {
442358,
},
["Rempart de foudre"] = {
442371,
442404,
442407,
442411,
},
["Tome d’éveil draconique"] = {
442401,
},
["Utilitaire : Rempart de foudre"] = {
442413,
},
["Mèche de flambée"] = {
442429,
},
["Archonte des tempêtes"] = {
442445,
442816,
442819,
442840,
442862,
},
["Boîte de jouets à botter"] = {
442444,
},
["Forcer"] = {
442490,
},
["Appât à poisson arc-en-ciel spéculaire"] = {
451523,
},
["Appât à bar muet des rivières"] = {
451525,
},
["Appât à brochet de Dorn"] = {
451526,
},
["Appât à poisson-marteau d’Arathor"] = {
451527,
},
["Appât à cherchepêche rugissant"] = {
451528,
},
["Leurre à créature insaisissable"] = {
442680,
},
["Odeur de leurre à bête"] = {
442807,
},
["Leurre à bête suprême"] = {
460482,
},
["Esprit vengeur du feu"] = {
442701,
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
["Emblème terrestre estimé"] = {
442792,
},
["Offensif : Archonte des tempêtes"] = {
442809,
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
["Torche de patrouille"] = {
442962,
},
["Paillis magique"] = {
443019,
1223396,
},
["Paillis imprégné"] = {
443023,
1223395,
},
["Paillis renforcé"] = {
443024,
1223394,
},
["[DNT] Set Thread Count to Expected"] = {
443104,
},
["Gloutonnerie abyssale"] = {
443124,
},
["Mandat de la reine folle"] = {
443128,
},
["Débloquer l’assistant infect"] = {
443153,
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
["Onguent gélatineux"] = {
443241,
},
["Élixir tourbillonnant"] = {
443242,
},
["Philtre malodorant"] = {
443243,
},
["Plumet de freux de la tempête chargé"] = {
460469,
},
["Sceau de concordance algari"] = {
443378,
},
["Noyau de Skardyn entropique"] = {
443380,
},
["Chope de Brassecendre"] = {
446648,
},
["Aiguille tisse-destin"] = {
443384,
},
["Bourdonneur de miel vorace"] = {
448904,
},
["Siège du pouvoir"] = {
443417,
443426,
},
["Biéraliseur synergétique"] = {
443393,
},
["Fragment de Skarmorak"] = {
443407,
443409,
},
["Lanceur d’écroumerang"] = {
443411,
},
["Symphonie du chante-ferraille"] = {
443414,
},
["Accrétion du haut-mandataire"] = {
443415,
462035,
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
["Prière de violence purifiée"] = {
443483,
},
["Lier la clé mythique au donjon Grim Batol"] = {
443501,
},
["Fulguro-flamme 7000"] = {
443513,
},
["Sifflet de conducteur de bougie"] = {
443525,
},
["Cire de Blazikon sculptée"] = {
443527,
},
["Burin du roi-bougie"] = {
443529,
462044,
},
["Vestiges de ténèbres"] = {
443530,
},
["Lumière galvanisante"] = {
443531,
},
["Tome de dévotion à la lumière"] = {
443533,
443535,
},
["Fragment de lumière détonant"] = {
443536,
450916,
},
["Pierre de pacte du Vide"] = {
443537,
},
["Cristal de renforcement d’Anub’ikkaj"] = {
443538,
},
["Glas de Mereldar"] = {
450561,
450641,
},
["Essaim d’œufs d’Ara-Kara"] = {
443541,
},
["Module de réfraction des agressions"] = {
443544,
},
["Glande de l’essaim perpétuel"] = {
443545,
},
["Oraison oppressive"] = {
443552,
},
["Instruments à doubles crocs"] = {
443556,
450044,
},
["Coaglam visqueux"] = {
443557,
},
["Membrane coagulée"] = {
443558,
},
["Concoctoire de Cirral"] = {
443559,
},
["Lanterne liée à la pierre"] = {
443570,
453265,
},
["Messager charmeur"] = {
443660,
},
["Victoire toxique"] = {
443689,
},
["Pisteur de bêtes de brume"] = {
443721,
},
["Braise unificatrice"] = {
443735,
},
["Étincelle de Beledar"] = {
443736,
},
["Flamme rituelle"] = {
443737,
},
["Afflux surrénal"] = {
443762,
},
["Tissevent"] = {
443770,
443787,
},
["Alimentation de Freya"] = {
443814,
},
["Bandelettes en plumes de freux"] = {
443949,
},
["Serres Frappe-tonnerre grondantes"] = {
443950,
},
["Boucle de l’abeille affairée"] = {
443958,
},
["Soies volantes renforcées"] = {
443960,
},
["Brigade sainte"] = {
450964,
},
["[DNT] Deviate Fish Buff Randomizer"] = {
444025,
},
["Administration de sérum antiparalytique"] = {
451574,
},
["Contrat de faucheuse du Vide"] = {
444067,
},
["Protège-bras de ténèbres croissantes"] = {
444068,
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
["Renfort d’armure lié à la tempête"] = {
444102,
},
["Renfort d’armure de défense"] = {
444103,
},
["Chapeau d’alchimiste nérubien"] = {
444106,
},
["Tablier de maître-forge terrestre"] = {
444108,
},
["Gantelets de ferrailleur chargés"] = {
444111,
},
["Sac d’herboristerie lié à la pierre"] = {
444113,
},
["Tablier de joaillerie terrestre"] = {
444115,
},
["Blouse arathie de travail du cuir"] = {
444117,
},
["Sac de cherchepeau"] = {
447888,
456864,
},
["Sac de pistage des profondeurs"] = {
444119,
},
["Chapeau de pistage des profondeurs"] = {
444121,
},
["Tambours tonitruants"] = {
444257,
},
["Esprit infatigable"] = {
444136,
444137,
},
["Lame de distorsion de la faucheuse du Vide"] = {
444135,
},
["Rune de Vantus : palais des Nérub’ar"] = {
458642,
458674,
458694,
},
["Spatule d’alchimiste patient"] = {
444207,
},
["Rouleau à pâtisserie gravé"] = {
444209,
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
["Chélicère du béhémoth fétide"] = {
444258,
},
["Venin digestif"] = {
444264,
},
["Boussole de la famille Barbe-de-Bronze"] = {
444265,
444266,
},
["Coagulation rampante"] = {
444271,
444282,
},
["Arme à feu de falotier"] = {
444274,
},
["Seringue macabre"] = {
444276,
452839,
},
["Autorité du seigneur de l’essaim"] = {
444292,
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
["Organe corrosif de terreur-du-ciel"] = {
444488,
},
["Marque d’acide"] = {
444489,
},
["Aspire bourdon à miel"] = {
444491,
},
["Gardien du salut"] = {
444621,
445055,
},
["Combinaison des offrandes"] = {
444691,
},
["Invocation de la mort"] = {
444700,
},
["Cire bouillonnante"] = {
444755,
},
["Mirétoile murmurant"] = {
456158,
},
["Poisson-marteau d’Arathor"] = {
456584,
},
["Redundant Update Zone Auras, Phase Shift, and Interactions"] = {
444913,
},
["Précipice de la folie"] = {
444977,
444982,
},
["Toile de la maîtresse de l’espionnage"] = {
444958,
444959,
},
["Œuf mercurien d’Ovi’nax"] = {
445066,
},
["Le spécial sushi"] = {
457302,
},
["Poisson-frites"] = {
457301,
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
["Charge explosive arathie"] = {
445165,
},
["Arsenal infini de Sikran"] = {
445203,
447970,
},
["Barrage de gangrenoix"] = {
445245,
},
["Fureur de chevaucheur de tempête"] = {
445317,
},
["Huile de grâce de Beledar"] = {
451925,
451926,
451927,
},
["Hâte radieuse"] = {
445320,
},
["Force d’assermenté"] = {
445321,
},
["Intelligence du conseil"] = {
445322,
},
["Bâtonnet runique en pierre du Néant"] = {
445323,
462040,
},
["Chant de ponction cuirassée"] = {
445325,
},
["Parure illusoire : cristal"] = {
445327,
},
["Finesse algarie"] = {
445328,
},
["Chant de vitesse cuirassée"] = {
445330,
},
["Autorité de l’air"] = {
445331,
},
["Rayonnement cristallin"] = {
445333,
},
["Chant d’évitement cuirassé"] = {
445334,
},
["Marche de cavalerie"] = {
445335,
},
["Autorité des tempêtes"] = {
445336,
},
["Parure illusoire : ombre"] = {
445337,
},
["Huile de mana algarie"] = {
451869,
451873,
451874,
},
["Autorité de puissance radieuse"] = {
445339,
},
["Polyvalence scintillante"] = {
445340,
},
["Autorité des profondeurs"] = {
445341,
},
["Murmure d’évitement soyeux"] = {
445344,
},
["Huile de toxines profondes"] = {
445346,
451882,
451901,
451902,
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
["Ténacité d’assermenté"] = {
445351,
},
["Agilité de chevaucheur de tempête"] = {
445353,
},
["Écu doré enchanté de messagère"] = {
445354,
},
["Coups critiques scintillants"] = {
445358,
},
["Maîtrise maudite"] = {
445359,
},
["Parure illusoire : runes"] = {
445360,
},
["Adresse algarie"] = {
445364,
},
["Marche d’éclaireur"] = {
445368,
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
["Inventivité algarie"] = {
445378,
},
["Fourberie du conseil"] = {
445379,
},
["Perception algarie"] = {
445380,
},
["Maîtrise scintillante"] = {
445381,
},
["Glamour enjoué : Terrestre"] = {
445382,
},
["Polyvalence maudite"] = {
445383,
},
["Hâte scintillante"] = {
445384,
455488,
},
["Art lié à la pierre"] = {
445385,
},
["Chant de grâce ailée"] = {
445386,
},
["Coups critiques radieux"] = {
445387,
},
["Hâte maudite"] = {
445388,
},
["Chant de rapidité d’enfouissement"] = {
445389,
},
["Murmure d’évitement cuirassé"] = {
445392,
},
["Chant des crocs aspirants"] = {
445393,
},
["Coups critiques maudits"] = {
445394,
},
["Marche de la défense"] = {
445396,
},
["Ingéniosité algarie"] = {
445398,
},
["Écu abîmé enchanté de messagère"] = {
445399,
},
["Parure illusoire : radiance"] = {
445401,
},
["Autorité de la résolution ardente"] = {
445403,
},
["Nectar de cendres"] = {
445479,
456574,
},
["Un peu d’allant"] = {
445480,
456575,
},
["Milkshake Éboulement"] = {
445482,
456413,
},
["Petite douceur collante"] = {
445483,
456577,
},
["Bougie en sucre fondue"] = {
445484,
456363,
},
["Trotteuse malade"] = {
445488,
},
["Cavaleur de mousse"] = {
445493,
},
["Tonneau explosif arathi"] = {
445516,
},
["Ajustement des défenses"] = {
445549,
},
["Incubation interrompue"] = {
445560,
},
["Forgesort aberrante"] = {
445593,
445619,
},
["Tiberius"] = {
445823,
},
["Haricot"] = {
445824,
},
["Vanille"] = {
445826,
},
["Argos"] = {
445828,
},
["Affichage de canon à eau extrême"] = {
445938,
},
["Torche vacillante"] = {
445981,
},
["Arsenal : marteaux-tempête sombres de chevaucheur de tempête"] = {
445983,
},
["Arsenal : marteaux-tempête de bronze de chevaucheur de tempête"] = {
445990,
},
["Bonus d’expérience"] = {
445991,
445993,
452720,
452721,
452722,
452723,
452724,
452725,
463056,
1228143,
},
["Arsenal : marteaux-tempête argentés de chevaucheur de tempête"] = {
445992,
},
["Luisant sacré"] = {
446004,
},
["Illusion : corruption sha"] = {
446009,
},
["Phénix vénérable"] = {
446017,
},
["Serpent d’empereur astral"] = {
446022,
},
["Sacoche triomphale d’écus gravés de messagère"] = {
446023,
},
["Poulpette"] = {
446027,
},
["Sautilleur sombremarais"] = {
446031,
},
["Tenir le marteau-tempête"] = {
446033,
},
["Paquet festif d’écus runiques de messagère"] = {
446038,
},
["Glorieux amas d’écus dorés de messagère"] = {
446045,
},
["Tisseuse"] = {
446046,
},
["Anub’Rekyute"] = {
446047,
},
["Toileur"] = {
446048,
},
["Grattemord"] = {
446049,
},
["Dirigeable des archéologues"] = {
446052,
},
["Transmutagène tortillant"] = {
446059,
},
["Tique sanguinaire frénétique"] = {
446119,
},
["Barboteuse de Murloc serre-aileron verte"] = {
446137,
},
["Barboteuse de Murloc serre-aileron violette"] = {
446151,
},
["Transmetteur traître"] = {
446209,
},
["Sacoche d’écus gravés de messagère"] = {
446346,
},
["Déchiqueteur de vagues à ruades de Kezan"] = {
446352,
},
["Sauteuse"] = {
446434,
},
["Toudoux"] = {
446435,
},
["Saut saut"] = {
446438,
},
["Frange"] = {
446440,
},
["Petit cavaleur gorge-rouge"] = {
446452,
},
["Sautillet"] = {
446463,
},
["Tortille"] = {
446464,
},
["Dandin"] = {
446465,
},
["P’tit mâche-les-os"] = {
446493,
},
["Sporobête violette"] = {
446498,
},
["Sporobête émeraude"] = {
446501,
},
["Aile-venin"] = {
446512,
},
["Sceaduthax"] = {
446513,
},
["Buveur d’os du nid du pilier"] = {
446514,
},
["Luisant chatoyant"] = {
446585,
},
["Bourse d’écus abîmés de messagère"] = {
446686,
},
["Paquet d’écus runiques de messagère"] = {
446691,
},
["Ciremèche"] = {
446734,
},
["Brûletram"] = {
446750,
},
["Longard des profondeurs"] = {
446755,
},
["Troglonouille"] = {
446768,
},
["Larynx d’orateur oppresseur"] = {
446787,
},
["Sautilleur rougebande"] = {
446791,
},
["Rosie la ’tite mousse"] = {
446798,
},
["Glaiseux"] = {
446801,
},
["Fileur rak-ush"] = {
446820,
},
["Relique amorphe"] = {
472120,
},
["Brassards chauds de point du jour"] = {
457629,
},
["Brassards frais du coucher de soleil"] = {
455524,
},
["Chapeau de jardinage artisanal"] = {
446970,
},
["Coiffe de pêche artisanale"] = {
446971,
},
["Chapeau d’enchantement artisanal"] = {
446972,
},
["Robe d’alchimie d’artisan"] = {
446973,
},
["Toque artisanale"] = {
446974,
},
["Pochette de préparation"] = {
446982,
},
["Sacoche à ignition"] = {
446983,
455663,
},
["Sac de travail de corroyeur"] = {
446984,
455979,
},
["Sac magiquement « infini »"] = {
446985,
456873,
},
["Boîte à outils de prodige"] = {
446986,
},
["Tissu de Sombrelune"] = {
446987,
455664,
},
["Sacoche de graines de jardinier"] = {
446988,
456164,
},
["Besace d’excavateur"] = {
446989,
},
["Bourse de joaillerie"] = {
446990,
},
["Doublure en fil auroral"] = {
446991,
457665,
},
["Doublure en fil vespéral"] = {
446992,
457677,
},
["Fil ensorcelé en tissétoffe"] = {
457624,
457625,
457626,
},
["Fil ensorcelé du brunant"] = {
457621,
457622,
457623,
},
["Fil ensorcelé de l’aube"] = {
457618,
457619,
457620,
},
["Bandage en tissétoffe"] = {
462166,
},
["Croissancile de nocteferme"] = {
447009,
},
["Chancre-en-bouton"] = {
447012,
},
["Chester"] = {
447016,
},
["Ensemble : tenue de plage des tropiques noire"] = {
447027,
},
["Ensemble : bleu tropical"] = {
447028,
},
["Ensemble : rose tropical"] = {
447029,
},
["Ensemble : tenue de plage des tropiques ensoleillés"] = {
447030,
},
["Cendrabeille fumante"] = {
447057,
},
["NOT USED ANYMORE"] = {
447092,
},
["[PH] Firebee Mount (Grey Skin, Silver Saddle)"] = {
447149,
},
["Hydromelleuse majestueuse"] = {
447151,
},
["[PH] Firebee Mount (White Skin, White Saddle)"] = {
447156,
},
["Cendrabeille déchaînée"] = {
447160,
},
["[PH] Firefly2 Mount (Yellow)"] = {
447161,
},
["Ancienne mite luisante"] = {
447173,
},
["Mite luisante cyan"] = {
447176,
},
["[PH] Firefly2 Mount (Purple)"] = {
447181,
},
["Essaimite aigue-marine"] = {
447185,
},
["Essaimite nicheuse"] = {
447189,
},
["Essaimite ombreuse"] = {
447190,
},
["Chasseur céleste essaimite"] = {
447195,
},
["Alunira"] = {
447213,
},
["[PH] Gryphon_Air_Mount (White Skin, Gold Saddle)"] = {
447214,
},
["Potion explosive de vitesse"] = {
453040,
},
["Potion explosive de récupération"] = {
453162,
},
["Potion explosive de puissance"] = {
453205,
},
["Appareil de détournement de la faute"] = {
454450,
},
["Boîte à fusibles compliquée"] = {
454455,
},
["Bourse de grenades de poche"] = {
453503,
},
["Balise de redistribution d’énergie"] = {
455147,
},
["Bouton rouge irrésistible"] = {
453949,
},
["Pylône de pause"] = {
452993,
},
["Robot réparateur algari 11O"] = {
453942,
},
["Capsule de sauvetage défectueuse"] = {
452311,
},
["Appareil photo sans pellicule"] = {
455023,
},
["Écorcheur-céleste vicieux"] = {
447405,
449325,
},
["Déchiqueteur de vagues gobelin perlescent"] = {
447413,
},
["[DNT] Kill Credit - Pheromones"] = {
447430,
},
["[DNT] Kill Credit - Broken Flask"] = {
447432,
},
["Traînée de fleurs de cerisier"] = {
447446,
},
["[PH] MoleMount (Pink Skin, Blue Saddle, Teeth Rodent, Nose Large Pointed)"] = {
447466,
},
["Ensemble : tenue de bain tropicale noire"] = {
447468,
},
["Harmonisation aux profondeurs"] = {
447479,
447904,
448241,
448242,
},
["Synchronisation de roue dentée précieuse"] = {
447558,
},
["Synchronisation de méta-gemme"] = {
447559,
},
["Synchronisation de gemme de bricolage"] = {
447560,
},
["Rempart du Buffle noir"] = {
447592,
447594,
},
["Œuf en poudre gastronomique"] = {
447869,
},
["Brochette variée"] = {
447870,
},
["Bouchée protéinée"] = {
447871,
456576,
},
["Macédoine moelleuse"] = {
447872,
},
["Biscuits de petites créatures"] = {
447874,
},
["Spécialité d’Azj-Kahet"] = {
447875,
456578,
},
["Délice de poisson-goule"] = {
447876,
},
["Fluette"] = {
447900,
},
["Sieur Lombreux Mrrgglton Junior"] = {
447902,
},
["Chargepierre d’argile"] = {
447933,
},
["Béliérithe de grès"] = {
447934,
},
["[PH] CaveBorerWormMount (Blue Skin, Purple Saddle)"] = {
447938,
},
["[PH] CaveBorerWormMount (Forest Skin, Blue Saddle)"] = {
447956,
},
["Rampegueule féroce"] = {
447957,
},
["[PH] CaveBorerWormMount (Nocturne Skin, Red Saddle)"] = {
447958,
},
["Don de Lumière"] = {
1253116,
},
["Expérience de personnage-joueur"] = {
448095,
1261502,
},
["Sublimation"] = {
455394,
455482,
458573,
463095,
},
["Ensemble : maillot de bain de lever de soleil tropical"] = {
448120,
},
["Ensemble : tenue de bain tropicale rose"] = {
448121,
},
["Ensemble : maillot de bain des tropiques ensoleillés"] = {
448123,
},
["Générer un tunnel spatiotemporel"] = {
448126,
1247149,
},
["Disperseur de foule 2-30"] = {
448186,
},
["Unité de défense mécanique 1-11"] = {
448188,
},
["[PH] Firebee Mount (Blue Variant)"] = {
448265,
},
["Arsenal : armes de gangrefeu flamboyant"] = {
448277,
},
["Réorganisation des notes"] = {
448280,
448282,
},
["Marrlok"] = {
448355,
},
["Sacoche de graines issues des tempêtes"] = {
448389,
},
["Expérience de compagnon"] = {
448393,
461172,
461173,
461174,
464873,
1217109,
1217110,
1217111,
1217548,
1228437,
1239894,
1258623,
1258625,
1258626,
1258805,
1258939,
1258942,
1261503,
1277957,
},
["Rampe-fonds de la veuve"] = {
448680,
},
["[PH] SpiderUndergroundMount (Green)"] = {
448682,
},
["Rampe-fonds hérité"] = {
448685,
},
["Rampe-fonds de la cour royale"] = {
448689,
},
["Nettoyer la crasse"] = {
448727,
},
["Ensemble : tenue de plongée bleue"] = {
448781,
},
["Ensemble : tenue de plongée des profondeurs abyssales"] = {
448782,
},
["Ensemble : tenue de plongée verte"] = {
448784,
},
["Ensemble : tenue de plongée en cuivre"] = {
448785,
},
["Poisson-dieu très ancien de monte bleu"] = {
448845,
},
["Le veilleur des vagues"] = {
448849,
},
["Kah, légende des profondeurs"] = {
448850,
},
["Béhémoth corrompu de Terradiance"] = {
448851,
},
["Bave de salien atomisée"] = {
448856,
},
["Ombre du doute"] = {
448934,
},
["Fidèle chapeau"] = {
448938,
},
["Ombre entravée"] = {
448939,
},
["Engeance de Beledar"] = {
448941,
},
["Lynx impérial vermillon"] = {
448978,
},
["Lynx impérial audacieux"] = {
448979,
},
["[PH] ArathiLynxMount (Gold Fur, Yellow Armor)"] = {
448980,
},
["[PH] ArathiLynxMount (White Fur, Purple Armor)"] = {
448981,
},
["[PH] ArathiLynxMount (Black Fur, Black Armor)"] = {
448984,
},
["Collecte de magie"] = {
448991,
},
["Trishi"] = {
449046,
},
["Arsenal : Quel’Serrar, lames nées-de-la-mer"] = {
449103,
},
["Arsenal : Quel’Serrar, lames nées-du-feu"] = {
449104,
},
["Sabre de guerre kor’kron"] = {
449126,
},
["Sabre de guerre rochenoire"] = {
449132,
},
["Sabre-de-givre de Berceau-de-l’Hiver"] = {
449133,
},
["Loup de guerre sentinelle"] = {
449140,
},
["Défenseur du sanctuaire de Goldrinn"] = {
449141,
},
["Loup de guerre kaldorei"] = {
449142,
},
["Interprétation"] = {
449158,
449333,
453522,
453523,
453524,
453525,
453526,
453528,
453529,
453530,
453531,
453532,
453533,
453535,
453536,
453537,
453538,
453540,
453541,
453542,
453544,
453545,
453546,
453547,
453548,
453549,
455132,
466964,
466966,
466968,
466970,
466972,
473377,
1224273,
1224274,
1224275,
1224276,
1224277,
1224279,
1226426,
1226429,
},
["Grâce de la machine"] = {
449163,
},
["Régler le niveau de la clé mythique sur 2"] = {
449168,
},
["Régler le niveau de la clé mythique sur 6"] = {
449171,
},
["Worgli le craintif"] = {
449173,
},
["Régler le niveau de la clé mythique sur 4"] = {
449174,
},
["Régler le niveau de la clé mythique sur 5"] = {
449175,
},
["Régler le niveau de la clé mythique sur 7"] = {
449176,
},
["Régler le niveau de la clé mythique sur 8"] = {
449177,
},
["Forge intérieure"] = {
449178,
},
["Régler le niveau de la clé mythique sur 9"] = {
449179,
},
["Régler le niveau de la clé mythique sur 3"] = {
449180,
},
["Trompette de recrue"] = {
449257,
},
["Rufus la vieille taupe"] = {
449258,
},
["[PH] MoleMount (Gray Skin, Purple Saddle, Teeth Tusks, Nose Base)"] = {
449260,
},
["[PH] MoleMountBasic (Yellow Skin, Blue Saddle, Teeth Rodent, Nose Large Pointed)"] = {
449265,
},
["Nez-de-boue cramoisie"] = {
449269,
},
["[PH] MoleMountBasic (Blue Skin, Purple Saddle, Teeth Tusks, Nose Base)"] = {
449271,
},
["Hululo"] = {
449280,
},
["[PH] MoleMountBasic (Green Skin, Black Saddle, Teeth Tusks, Nose Star)"] = {
449283,
},
["Sceau du Norfendre usé"] = {
449284,
},
["P’tit Manny"] = {
449286,
},
["Édit de Hâte"] = {
449297,
},
["Édit d’Endurance"] = {
449340,
},
["Édit d’empressement"] = {
449341,
},
["Édit de régénération"] = {
449342,
},
["Édit de rage"] = {
449343,
},
["Placer la cuirasse et la poudrière"] = {
449354,
},
["Fouisseur peau-rose"] = {
449369,
},
["Cor de guerre de recrue"] = {
449406,
},
["Charme de la bête souterraine"] = {
449410,
},
["Béliérithe d’ardoise"] = {
449415,
},
["Béliérithe peau-d’ébène"] = {
449416,
},
["Béliérithe de schiste"] = {
449418,
},
["[PH] Proto Ram Earthen (White Skin, Grand Horns, White Saddle)"] = {
449419,
},
["[PH] Proto Ram Earthen (Sand Skin, Grand Horns, Dark Saddle)"] = {
449421,
},
["[PH] Silver Armored Fel Bat Gladiator Mount"] = {
449465,
},
["Gangroptère du gladiateur forgé"] = {
449466,
},
["Rnif"] = {
449475,
},
["Guacamole"] = {
449477,
},
["Grappe de mystique fongicien"] = {
449504,
},
["Dardeur grésillant de Braiselande"] = {
449511,
},
["Piquebraise cendremiel"] = {
449513,
},
["Crochet ensanglanté de chasseur des profondeurs"] = {
449541,
},
["Veau de Patte Musquée"] = {
449550,
},
["Fléchette venimeuse nérubienne"] = {
449563,
},
["Ensemble : porte-manteau de l’aspirant déterré"] = {
449577,
},
["Ensemble : porte-manteau du gladiateur déterré"] = {
449588,
},
["Souvenirs combinés"] = {
449621,
449623,
449628,
},
["Jeune serpent d’empereur astral"] = {
449626,
},
["Imprégnation de souvenirs"] = {
449639,
},
["Invocation de boîte à outils"] = {
449718,
},
["Lucane aux yeux de rubis"] = {
449807,
},
["Coquille de bataille rak-ush"] = {
449808,
},
["Transport de marchandises arathies"] = {
449867,
},
["Instructions cryptiques"] = {
449946,
},
["Synchronisation de gemme prismatique"] = {
450099,
},
["Maléfilame chargée"] = {
450235,
},
["Hache runique chargée"] = {
450236,
},
["Pilonneur chargé"] = {
450237,
},
["Claymore chargée"] = {
450238,
},
["Hallebarde chargée"] = {
450239,
},
["Écraseur chargé"] = {
450240,
},
["Invocatrice chargée"] = {
450241,
},
["Tranchoir chargé"] = {
450242,
},
["Pas sanctifiés"] = {
450245,
455211,
},
["Rempart de Beledar"] = {
450246,
},
["Stylet de siphonnage"] = {
450250,
453573,
},
["Faucille d’artisan"] = {
450275,
},
["Pioche d’artisan"] = {
450276,
},
["Couteau à dépecer d’artisan"] = {
450277,
},
["Jeu d’aiguilles d’artisan"] = {
450278,
},
["Couteau de travail du cuir d’artisan"] = {
450279,
},
["Outils de travail du cuir d’artisan"] = {
450280,
},
["Marteau de réparation forgé dans le cœur"] = {
455531,
},
["Passe-partout forgé dans le cœur"] = {
450292,
455532,
},
["Vergêne murmurant"] = {
450402,
},
["Arsenal : massue de damniflore"] = {
450472,
},
["Arsenal : marteau de damniflore"] = {
450474,
},
["Arsenal : couteau de damniflore"] = {
450475,
},
["Arsenal : baguette de damniflore"] = {
450476,
},
["Arsenal : arme d’hast de damniflore"] = {
450477,
},
["Arsenal : bouclier de damniflore"] = {
450478,
},
["Arsenal : bâton de damniflore"] = {
450479,
},
["Arsenal : arc de damniflore"] = {
450481,
},
["Arsenal : glaive de guerre de damniflore"] = {
450482,
},
["Arsenal : épée de damniflore"] = {
450484,
},
["Arsenal : estramaçon de damniflore"] = {
450485,
},
["Arsenal : hache de damniflore"] = {
450486,
},
["Arsenal : branche de damniflore"] = {
450487,
},
["Biscuit de survivaliste"] = {
450770,
},
["Eau purifiée de survivaliste"] = {
450774,
},
["Potion de soins de survivaliste"] = {
450794,
},
["Potion de mana de survivaliste"] = {
450802,
},
["Combiner les éclats"] = {
450842,
},
["Siphon de voile des tempêtes"] = {
450843,
},
["Chevalière du prieuré"] = {
450877,
},
["Poignée de varech"] = {
450906,
},
["Tornade de sable"] = {
450907,
},
["Fixer toutes les compétences de métier à 100"] = {
450951,
},
["Le meilleur de Tocard"] = {
450959,
},
["Bougie crache-étincelles"] = {
450974,
},
["Phasme marron"] = {
451193,
},
["Holy Fire Flashbang - 1 [DNT]"] = {
451269,
},
["Rasoir-céleste sureki"] = {
451486,
},
["Rasoir-céleste réapprivoisé"] = {
451487,
},
["[PH] NerubianWarbeastMount (Orange)"] = {
451488,
},
["Siesbarg"] = {
451489,
},
["Rasoir-céleste ascendant"] = {
451491,
},
["Déguisement de mascotte"] = {
451708,
},
["Insigne de vol de chevaucheur de tempête"] = {
451742,
451750,
},
["Application de renfort d’armure lié à la tempête"] = {
451821,
451824,
451825,
},
["Application de renfort d’armure de défense"] = {
451826,
451827,
451828,
},
["Application de renfort d’armure à double couche"] = {
451829,
451830,
451831,
},
["Clé de coffret réparée"] = {
451838,
1254739,
1269905,
1269906,
},
["Guidage de crabe"] = {
451876,
},
["Journal de pêche – En savoir plus – Entrée"] = {
451969,
},
["Bière robuste de Kreeg"] = {
451981,
},
["S’entraîner au ravage"] = {
451985,
},
["Ruban"] = {
452010,
},
["Souvenir de moi-même"] = {
452114,
},
["Pierre tombale nérubienne"] = {
452143,
},
["Lait infusé au miel de feu"] = {
452172,
},
["Sac de champignons en colère"] = {
452191,
},
["Tonno"] = {
452223,
},
["Hache de défenseur de la tempête"] = {
452381,
},
["Combiner les éclats de carburant"] = {
452385,
},
["Étudier les notes"] = {
452422,
},
["Fleur rubis"] = {
452480,
},
["Lys azur"] = {
452481,
},
["Fleur viridienne"] = {
452482,
},
["Iris d’obsidienne"] = {
452483,
},
["Pâquerette touchée par le temps"] = {
452484,
},
["Malice magiques"] = {
452533,
},
["Bobine de fil éternel"] = {
457985,
},
["Hippogriffe aigreplume"] = {
452643,
},
["Ours de chasse amani"] = {
452645,
},
["Invocation de projecteur de possibilité professionnelle portable"] = {
452647,
},
["Misty"] = {
452706,
},
["Ragot"] = {
452711,
},
["Assistance de marchefer"] = {
452735,
},
["Injecteur de santé cardiaque"] = {
452767,
452871,
},
["[PH] NerubianBeetleLargeMount (Blue)"] = {
452768,
},
["[PH] NerubianBeetleLargeMount (Green)"] = {
452777,
},
["Goliath d’ivoire"] = {
452779,
},
["[PH] NerubianBeetleLargeMount (Purple)"] = {
452780,
},
["Écho du Brise-peur"] = {
452867,
452872,
},
["Appareil photo P.R.O.F.I.L. suralimenté"] = {
452869,
},
["Foreuse de livraison terrestre"] = {
452870,
452929,
},
["Pierre de soins démoniaque"] = {
452930,
},
["Soutien de marche-rouage"] = {
452992,
},
["Tortue d’égout de Dalaran"] = {
453076,
},
["Harmonisation avec Beledar"] = {
453156,
},
["Torche de spéléologue"] = {
453163,
},
["Sceptre des lueurs d’espoir"] = {
453193,
},
["Recommandation de la Confrérie du thorium"] = {
453215,
},
["Recommandation de la tribu Zandalar"] = {
453217,
},
["Recommandation des Profanateurs"] = {
453218,
},
["Recommandation de la Ligue d’Arathor"] = {
453219,
},
["Recommandation de l’Aube d’argent"] = {
453220,
},
["Recommandation du repaire des Grumegueules"] = {
453221,
},
["Recommandation des Éleveurs de sabres-d’hiver"] = {
453223,
},
["Recommandation des Éleveurs de ravasaures"] = {
453225,
},
["Recommandation du clan Loup-de-Givre"] = {
453226,
},
["Recommandation de la garde Foudrepique"] = {
453227,
},
["Recommandation des Hydraxiens"] = {
453228,
},
["Recommandation des voltigeurs Chanteguerre"] = {
453229,
},
["Recommandation des sentinelles d’Aile-argent"] = {
453230,
},
["Recommandation de la progéniture de Nozdormu"] = {
453231,
},
["Tortue ébène de bataille sauvage"] = {
453255,
},
["P’tit Flaméo"] = {
453266,
},
["Fin des temps de recharge d’alchimie"] = {
453274,
},
["Éclat de saphir énorme"] = {
453304,
},
["Prisme pentaurique du professeur"] = {
453313,
},
["Champignons en sucre"] = {
453324,
},
["Hologramme de Bouton d’or"] = {
453419,
},
["Bain de lave"] = {
453435,
},
["Fusibles de sûreté recalibrés"] = {
453488,
},
["Bénédiction de Beledar"] = {
466607,
},
["Bougie de taille mascotte"] = {
453621,
},
["Ensemble de classe de moine Maître brasseur ou moniale Maître brasseuse 11.0 (2 pièces)"] = {
453623,
},
["Ensemble de classe de moine Maître brasseur ou moniale Maître brasseuse 11.0 (4 pièces)"] = {
453624,
},
["Ensemble de classe de moine ou moniale Marche-vent 11.0 (4 pièces)"] = {
453625,
},
["Ensemble de classe de moine ou moniale Marche-vent 11.0 (2 pièces)"] = {
453626,
},
["Ensemble de classe de moine ou moniale Tisse-brume 11.0 (4 pièces)"] = {
453627,
},
["Ensemble de classe de moine ou moniale Tisse-brume 11.0 (2 pièces)"] = {
453628,
},
["Ensemble de classe de chevalier ou chevalière de la mort Sang 11.0 (2 pièces)"] = {
453629,
},
["Ensemble de classe de chevalier ou chevalière de la mort Sang 11.0 (4 pièces)"] = {
453630,
},
["Ensemble de classe de chevalier ou chevalière de la mort Givre 11.0 (4 pièces)"] = {
453631,
},
["Ensemble de classe de chevalier ou chevalière de la mort Impie 11.0 (4 pièces)"] = {
453632,
},
["Ensemble de classe de chevalier ou chevalière de la mort Impie 11.0 (2 pièces)"] = {
453633,
},
["Ensemble de classe de chevalier ou chevalière de la mort Givre 11.0 (2 pièces)"] = {
453634,
},
["Ensemble de classe de guerrier ou guerrière Armes 11.0 (2 pièces)"] = {
453636,
},
["Ensemble de classe de guerrier ou guerrière Armes 11.0 (4 pièces)"] = {
453637,
},
["Ensemble de classe de guerrier ou guerrière Fureur 11.0 (4 pièces)"] = {
453638,
},
["Ensemble de classe de guerrier ou guerrière Fureur 11.0 (2 pièces)"] = {
453639,
},
["Ensemble de classe de guerrier ou guerrière Protection 11.0 (2 pièces)"] = {
453640,
},
["Ensemble de classe de guerrier ou guerrière Protection 11.0 (4 pièces)"] = {
453641,
},
["Ensemble de classe de démoniste Affliction 11.0 (4 pièces)"] = {
453642,
},
["Ensemble de classe de démoniste Affliction 11.0 (2 pièces)"] = {
453643,
},
["Ensemble de classe de démoniste Démonologie 11.0 (2 pièces)"] = {
453644,
},
["Ensemble de classe de démoniste Démonologie 11.0 (4 pièces)"] = {
453645,
},
["Ensemble de classe de démoniste Destruction 11.0 (4 pièces)"] = {
453646,
},
["Ensemble de classe de démoniste Destruction 11.0 (2 pièces)"] = {
453647,
},
["Ensemble de classe de chasseur ou chasseuse Précision 11.0 (2 pièces)"] = {
453648,
},
["Ensemble de classe de chasseur ou chasseuse Précision 11.0 (4 pièces)"] = {
453650,
},
["Ensemble de classe de chasseur ou chasseuse Maîtrise des bêtes 11.0 (4 pièces)"] = {
453651,
},
["Ensemble de classe de chasseur ou chasseuse Survie 11.0 (2 pièces)"] = {
453652,
},
["Ensemble de classe de chasseur ou chasseuse Survie 11.0 (4 pièces)"] = {
453653,
},
["Ensemble de classe de chasseur ou chasseuse Maîtrise des bêtes 11.0 (2 pièces)"] = {
453654,
},
["Ensemble de classe de paladin ou paladine Vindicte 11.0 (2 pièces)"] = {
453655,
},
["Ensemble de classe de paladin ou paladine Vindicte 11.0 (4 pièces)"] = {
453656,
},
["Ensemble de classe de paladin ou paladine Protection 11.0 (2 pièces)"] = {
453657,
},
["Ensemble de classe de paladin ou paladine Sacré 11.0 (2 pièces)"] = {
453658,
},
["Ensemble de classe de paladin ou paladine Sacré 11.0 (4 pièces)"] = {
453659,
},
["Ensemble de classe de paladin ou paladine Protection 11.0 (4 pièces)"] = {
453662,
},
["Ensemble de classe de druide ou druidesse Gardien 11.0 (4 pièces)"] = {
453664,
},
["Ensemble de classe de druide ou druidesse Gardien 11.0 (2 pièces)"] = {
453665,
},
["Ensemble de classe de druide ou druidesse Équilibre 11.0 (2 pièces)"] = {
453666,
},
["Ensemble de classe de druide ou druidesse Équilibre 11.0 (4 pièces)"] = {
453667,
},
["Ensemble de classe de druide ou druidesse Restauration 11.0 (4 pièces)"] = {
453668,
},
["Ensemble de classe de druide ou druidesse Restauration 11.0 (2 pièces)"] = {
453669,
},
["Ensemble de classe de druide ou druidesse Farouche 11.0 (2 pièces)"] = {
453670,
},
["Ensemble de classe d’évocateur ou évocatrice Augmentation 11.0 (4 pièces)"] = {
453671,
},
["Ensemble de classe d’évocateur ou évocatrice Augmentation 11.0 (2 pièces)"] = {
453672,
},
["Ensemble de classe d’évocateur ou évocatrice Préservation 11.0 (2 pièces)"] = {
453673,
},
["Ensemble de classe d’évocateur ou évocatrice Préservation 11.0 (4 pièces)"] = {
453674,
},
["Ensemble de classe d’évocateur ou évocatrice Dévastation 11.0 (4 pièces)"] = {
453675,
},
["Ensemble de classe d’évocateur ou évocatrice Dévastation 11.0 (2 pièces)"] = {
453676,
},
["Ensemble de classe de prêtre ou prêtresse Sacré 11.0 (2 pièces)"] = {
453677,
},
["Ensemble de classe de prêtre ou prêtresse Sacré 11.0 (4 pièces)"] = {
453678,
},
["Ensemble de classe de prêtre ou prêtresse Discipline 11.0 (4 pièces)"] = {
453679,
},
["Ensemble de classe de prêtre ou prêtresse Discipline 11.0 (2 pièces)"] = {
453680,
},
["Ensemble de classe de prêtre ou prêtresse Ombre 11.0 (2 pièces)"] = {
453681,
},
["Ensemble de classe de prêtre ou prêtresse Ombre 11.0 (4 pièces)"] = {
453682,
},
["Ensemble de classe de chaman ou chamane Élémentaire 11.0 (2 pièces)"] = {
453684,
},
["Ensemble de classe de chaman ou chamane Élémentaire 11.0 (4 pièces)"] = {
453685,
},
["Ensemble de classe de chaman ou chamane Restauration 11.0 (2 pièces)"] = {
453705,
},
["Ensemble de classe de chaman ou chamane Restauration 11.0 (4 pièces)"] = {
453706,
},
["Ensemble de classe de chasseur ou chasseuse de démons Vengeance 11.0 (2 pièces)"] = {
453707,
},
["Ensemble de classe de chaman ou chamane Amélioration 11.0 (4 pièces)"] = {
453708,
},
["Ensemble de classe de chasseur ou chasseuse de démons Vengeance 11.0 (4 pièces)"] = {
453710,
},
["Ensemble de classe de voleur ou voleuse Assassinat 11.0 (2 pièces)"] = {
453713,
},
["Ensemble de classe de voleur ou voleuse Assassinat 11.0 (4 pièces)"] = {
453714,
},
["Ensemble de classe de voleur ou voleuse Hors-la-loi 11.0 (2 pièces)"] = {
453715,
},
["Ensemble de classe de voleur ou voleuse Finesse 11.0 (2 pièces)"] = {
453716,
},
["Ensemble de classe de voleur ou voleuse Finesse 11.0 (4 pièces)"] = {
453717,
},
["Ensemble de classe de voleur ou voleuse Hors-la-loi 11.0 (4 pièces)"] = {
453718,
},
["Ensemble de classe de mage Givre 11.0 (2 pièces)"] = {
453719,
},
["Ensemble de classe de mage Givre 11.0 (4 pièces)"] = {
453720,
},
["Ensemble de classe de mage Feu 11.0 (4 pièces)"] = {
453721,
},
["Ensemble de classe de mage Feu 11.0 (2 pièces)"] = {
453722,
},
["Ensemble de classe de mage Arcanes 11.0 (2 pièces)"] = {
453723,
},
["Ensemble de classe de mage Arcanes 11.0 (4 pièces)"] = {
453724,
},
["Ignition semperardente"] = {
453734,
},
["Chien fidèle"] = {
453741,
},
["Kit de bougie rapide mèchevive"] = {
453759,
},
["Composant du chaos dissimulé"] = {
453813,
},
["Bascule"] = {
453913,
},
["Coffre de tenues royales"] = {
453922,
},
["Nifflairain"] = {
453923,
},
["Tenue de roi squelette"] = {
453930,
},
["Tenue de seigneur doré"] = {
453961,
},
["Tenue d’aristocratie sanguine"] = {
453966,
},
["Administration de poison"] = {
453985,
},
["Rafraîchissement généreux"] = {
1233738,
1233739,
1233740,
1233741,
1233742,
1233743,
1233744,
1233745,
1233746,
1233747,
1233748,
1233749,
1233750,
1233751,
1233752,
1233753,
1233754,
1233755,
1233756,
1233757,
1233758,
1233759,
1233760,
1233761,
1233762,
1233763,
1233764,
1233765,
1233766,
1233767,
1233768,
},
["Pipe de plombier terrestre"] = {
454291,
},
["Sifflet à gros chat"] = {
454320,
},
["Charme des flammes"] = {
454349,
},
["Réinitialisation des temps de recharge d’ingénierie"] = {
454387,
},
["Pioche maudite"] = {
454396,
461368,
},
["Création d’équipement de mains"] = {
469459,
},
["Création d’équipement de tête"] = {
469458,
},
["Création d’équipement de taille"] = {
469455,
},
["Création d’équipement de poignets"] = {
469454,
},
["La sacoche tranchée"] = {
455548,
},
["Demon Hunter Havoc 11.0 Class Set 2pc"] = {
454616,
},
["Demon Hunter Havoc 11.0 Class Set 4pc"] = {
454626,
},
["Féligre béni des cieux"] = {
454682,
},
["Boire"] = {
1269919,
},
["Sac d’or tintinnabulant"] = {
454738,
1282128,
},
["Ouvresprit"] = {
454798,
},
["Support de flamme vacillante"] = {
454799,
},
["Sac d’alchimie"] = {
454802,
},
["Sac de joaillerie"] = {
454803,
},
["Sac de minage"] = {
454804,
},
["Shaman Enhancement 11.0 Class Set 2pc"] = {
454838,
},
["Druid Feral 11.0 Class Set 4pc"] = {
454839,
},
["Can See Smuggler Treasure [DNT]"] = {
454854,
},
["[DNT] Kill Credit 02"] = {
454892,
},
["[DNT] Kill Credit 01"] = {
454893,
},
["[DNT] Kill Credit 03"] = {
454894,
},
["Marqueur des Marcheurs du temps de Classic"] = {
454925,
},
["Rouet de vandale de la toile"] = {
454947,
},
["Pioche de compétition algarie"] = {
454997,
},
["Dague de compétition algarie"] = {
454998,
},
["Sceptre de compétition algari"] = {
454999,
},
["Bouclier de compétition algari"] = {
455000,
},
["Hache de compétition algarie"] = {
455001,
},
["Brochette de compétition algarie"] = {
455002,
},
["Estramaçon de compétition algari"] = {
455003,
},
["Épée de compétition algarie"] = {
455004,
},
["Carabine de compétition algarie"] = {
455005,
},
["Lampe de compétition algarie"] = {
455006,
},
["Pilier de compétition algari"] = {
455007,
},
["Bâton de compétition algari"] = {
455008,
},
["Absorption mentale"] = {
455184,
},
["Agglomérat"] = {
455256,
},
["Don de flamme pure"] = {
455272,
},
["Assemblage ancien"] = {
455291,
},
["Symbiose"] = {
455392,
463232,
463610,
},
["Bougie mourante de spéléologue"] = {
455419,
},
["Muscle délicieusement éviscéré"] = {
455424,
},
["Appât kobyss illusoire"] = {
455426,
},
["Insigne éclatant d’Arathor"] = {
455432,
},
["Confident bougie"] = {
455435,
},
["Noyau de combinaison de puissance instable"] = {
455436,
},
["Marque de lumière de siphonnage"] = {
455446,
},
["Marche vive et farce vive de mèchevive"] = {
455451,
},
["Emblème de tissombre kaheti"] = {
455452,
455467,
},
["Bougie puante terrible"] = {
455472,
},
["Croc amovible"] = {
455484,
},
["Collection de livres arathis"] = {
455494,
},
["Encensoir lumaurique"] = {
455500,
},
["Chapeau Brillbrille"] = {
455632,
},
["Essence ombreuse"] = {
455640,
},
["Prof Gear Skill Bonus (DNT)"] = {
455688,
455689,
455690,
455691,
455692,
455693,
455694,
455695,
455696,
455697,
455698,
455699,
455700,
455701,
455702,
455703,
455706,
455707,
455708,
455709,
455710,
455711,
455712,
455713,
455714,
455715,
455716,
455718,
455719,
455720,
455721,
455722,
455723,
455724,
455725,
455726,
455727,
455728,
455729,
455730,
455731,
455732,
455733,
455734,
455735,
455736,
455737,
455738,
455739,
455740,
455741,
455742,
455743,
455744,
455745,
455746,
455747,
455748,
455749,
455750,
455751,
455752,
455753,
455754,
455756,
455757,
455759,
455760,
455762,
455763,
455764,
455766,
455767,
455768,
455769,
455770,
455771,
455772,
455773,
455775,
455776,
455778,
455779,
455780,
455781,
455782,
455783,
455784,
455785,
455786,
455787,
455789,
455791,
1234137,
1234138,
1234139,
1234140,
1234141,
1234142,
1234143,
1234144,
1234145,
1234146,
1234147,
1234148,
1234149,
1234150,
1234151,
1234152,
1234153,
1234154,
1234155,
1234156,
1234157,
1234158,
1234159,
1234160,
1234161,
1234162,
1234163,
1234164,
1234165,
1234166,
1234167,
1234168,
1234169,
1234170,
1234171,
1234172,
1234173,
1234174,
1234175,
1234176,
1234177,
1234178,
1234179,
1234180,
1234181,
1234182,
1234183,
1234184,
1234185,
1234186,
1234187,
1234188,
1237933,
1237934,
1237935,
},
["Mantelet de la Lumière"] = {
455818,
},
["Interdiction du moissonneur"] = {
455819,
},
["Tisse-ligne algarie"] = {
455829,
},
["Mande-foudre voltaïque"] = {
455887,
},
["Carte de Sombrelune crasseuse"] = {
456068,
},
["Traduction polymorphique : Nérubien"] = {
456122,
},
["Traque-fil algari"] = {
456126,
},
["Pêche-fil algari"] = {
456127,
},
["Appât compétent"] = {
456156,
1303623,
},
["Appât sanglant"] = {
456157,
458864,
},
["Malédiction de poisson-goule"] = {
456216,
},
["Rejeter le poisson-goule"] = {
456408,
},
["Fiole infâme de bile kaheti"] = {
456431,
},
["Œuf acide"] = {
456501,
},
["Œuf déformé"] = {
456502,
},
["Œuf cliquetant"] = {
456503,
},
["Œuf infâme"] = {
456504,
},
["Régal fongueux"] = {
456572,
},
["Appât perspicace"] = {
456586,
1303624,
},
["Appât royal"] = {
456587,
},
["Trésor de poisson-coque"] = {
456592,
},
["Bénédiction des branchies dorées"] = {
456596,
},
["Vision éthérienne"] = {
456739,
},
["Pennon de légende forgé"] = {
456798,
},
["Drapeau de la victoire forgé"] = {
457156,
},
["Amuse-bouches piquants copieux"] = {
457401,
},
["Filet confit au gingembre copieux"] = {
457402,
},
["Loup de mer copieux"] = {
457403,
},
["Hachis nagegouffre copieux"] = {
457404,
},
["Soupe sucrée épicée copieuse"] = {
457405,
},
["Poisson-frites copieux"] = {
457406,
},
["Fruits de mer au sel copieux"] = {
457407,
},
["Filets marinés copieux"] = {
457408,
},
["Rôti au miel crépitant copieux"] = {
457409,
},
["Poivrons des grottes farcis copieux"] = {
457410,
},
["Délice du pêcheur copieux"] = {
457411,
},
["Travers collants copieux"] = {
457412,
},
["Viande et patates copieuses"] = {
457413,
},
["Boulettes aigres-douces copieuses"] = {
457414,
},
["Tendre viande séchée au crépuscule copieuse"] = {
457415,
},
["Thé vivifiant consistant"] = {
457416,
},
["Risotto au champifleur copieux"] = {
457417,
},
["Repas copieux de palier 1"] = {
457418,
},
["Repas copieux de palier 2"] = {
457419,
},
["Ensemble : parure rayonnante de seigneur du pillage"] = {
457435,
},
["Repas copieux de palier 4.2"] = {
457482,
},
["Maître-fourrier des Grisonnes"] = {
457485,
},
["Ragoût à tout copieux"] = {
457487,
},
["Ailes du chagrin brisé"] = {
457489,
},
["Jarre de cornichons"] = {
457509,
},
["Bâtonnets de poisson épicés copieux"] = {
457528,
},
["Révélation archaïque"] = {
457577,
},
["[DNT] Check Remove Extra Tunic"] = {
457632,
},
["Crocilisque doré de seigneur du pillage"] = {
457650,
},
["Crocilisque radieux de Labarrique"] = {
457654,
},
["Crocilisque nocturne de seigneur du pillage"] = {
457656,
},
["Crocilisque buriné de seigneur du pillage"] = {
457659,
},
["Insigne de zélote sureki"] = {
457683,
},
["Claudius"] = {
457689,
},
["[DNT] Debug Profession Stats"] = {
457732,
},
["Fiole de transfert fait maison"] = {
457733,
},
["Sac d’essaims grouillants"] = {
457737,
},
["Bombe à fusion élémentaire"] = {
457757,
},
["Déploiement de fournitures de bataille"] = {
457800,
},
["Sceau du pacte empoisonné"] = {
457815,
457918,
},
["Flèche aérodynamique déployable"] = {
457916,
},
["Station de récupération déployable"] = {
457926,
},
["Bobine de fil éternel mineure"] = {
457983,
},
["Bobine de fil éternel inférieure"] = {
457984,
},
["Bobine de fil éternel supérieure"] = {
457986,
},
["Élixir Brouillecaboche semi-luxe"] = {
458049,
},
["Phéromones de carré de soie"] = {
458132,
},
["Phéro-évasion"] = {
458140,
},
["Influence du vizir"] = {
458146,
},
["Cataplasme de métamorphose"] = {
458155,
},
["Façade de la Tisserance"] = {
458164,
},
["Lotion lavante de Venin Dahn"] = {
458171,
},
["Clairvoyance du général"] = {
458174,
},
["Expertise du général"] = {
458175,
},
["Phéromones de la reine"] = {
458178,
},
["Carte de rumeur : espionnage"] = {
458179,
},
["Laisse en toile pour mascotte"] = {
458182,
},
["Carte au trésor : cache de tisse-rats"] = {
458186,
},
["Carte de rumeur : primes"] = {
458187,
},
["Carte au trésor : mémorial oublié"] = {
458188,
},
["Carte de rumeur : perturbation"] = {
458189,
},
["Carte au trésor : excavation kaheti"] = {
458190,
},
["Mécarmure diamant"] = {
458335,
},
["Trancher !"] = {
458424,
},
["Looted Treasure (DNT)"] = {
458427,
472947,
472971,
472972,
1231246,
1232211,
1235217,
},
["Reliement"] = {
458507,
},
["Pierre de catalyseur nérubien lumineux"] = {
458517,
},
["Bourse de composants d’archéologue"] = {
458612,
},
["Bourse de cristaux d’archéologue"] = {
458613,
},
["Bourse d’or d’archéologue"] = {
458614,
},
["Brouilleur sonique"] = {
458645,
},
["Déguisement de la KapitalRisk"] = {
458737,
},
["Mixer l’élixir Brouillecaboche de luxe"] = {
458811,
},
["Élixir Brouillecaboche éternel"] = {
458812,
},
["Marque du tournoi"] = {
458859,
},
["Propulseur intégré"] = {
458865,
},
["Outil amélioré en griffefer"] = {
458929,
458930,
458931,
},
["Arme aiguisée en griffefer"] = {
458932,
458933,
458934,
},
["Arme lestée en griffefer"] = {
458935,
458936,
458937,
},
["Ensemble : golem des moissons en lambeaux"] = {
458981,
},
["Ensemble : golem des moissons rapiécé"] = {
459021,
},
["Ensemble : golem des moissons crasseux"] = {
459081,
},
["Ensemble : golem des moissons malmené"] = {
459082,
},
["Ajouter l’affixe Focalisé à la clé mythique"] = {
459174,
},
["Ajouter l’affixe Épineux à la clé mythique"] = {
459175,
},
["Ajouter l’affixe Téméraire à la clé mythique"] = {
459176,
},
["Ajouter l’affixe Harmonisé à la clé mythique"] = {
459177,
},
["Tisse-gemme nérubien"] = {
459187,
},
["Main de Reshkigaal"] = {
459193,
},
["Blindage en cire renforcée"] = {
459206,
},
["Hologemme partiellement chargée"] = {
459211,
},
["Parchemin d’inertie"] = {
459222,
},
["Voile d’infiltration"] = {
459531,
},
["Grappin automatique de Baille-Fonds"] = {
459577,
},
["Cendres dorées d’Al’ar"] = {
459784,
},
["Ajout de page"] = {
459857,
},
["G-99 Ventraterre"] = {
460013,
},
["Pennon de légende déliée"] = {
460082,
},
["Pennon de stratège délié"] = {
460083,
},
["Défenses de Mannoroth"] = {
460105,
},
["[DNT] Debt Marker Collected"] = {
460121,
},
["Cirien lumineux"] = {
460239,
},
["Looted Priceless Pumpkin (DNT)"] = {
460309,
},
["Examiner le prototype"] = {
460969,
},
["Distorsion temporelle renforcée"] = {
461202,
},
["Ensemble : grande tenue de Némésis"] = {
461365,
},
["Ensemble : armure du jugement éternelle"] = {
461366,
},
["Ensemble : armure Croc-de-sang éternelle"] = {
461367,
},
["Ensemble : tenue de combat du courroux éternelle"] = {
461369,
},
["Ensemble : tenue de combat d’acolyte auguste éternelle"] = {
461370,
},
["Ensemble : armure de Gardeterre éternelle"] = {
461371,
},
["Ensemble : armure de traqueur de Dragon éternelle"] = {
461372,
},
["Ensemble : armure des Dix tempêtes éternelles"] = {
461374,
},
["Ensemble : habits de transcendance éternels"] = {
461375,
},
["Ensemble : tenue de parade de vent du Néant éternelle"] = {
461376,
},
["Ensemble : armure d’Hurlorage éternelle"] = {
461377,
},
["Ensemble : armure de marcheur du Néant éternelle"] = {
461378,
},
["Ensemble : armure du cavalier pâle éternelle"] = {
461379,
},
["Pamphlet anti-Gallywix"] = {
461431,
},
["Objet acheté"] = {
461462,
},
["Prière de Nola"] = {
461481,
},
["Rétrécissement !"] = {
461800,
},
["Donner un élixir Brouillecaboche de luxe"] = {
461823,
},
["Caillou heureux"] = {
462052,
},
["Bougie solétincelle"] = {
462056,
},
["Bougie brûlinsecte"] = {
462120,
},
["Carte de reconnaissance des îles aux Dragons"] = {
462136,
},
["Appât à lampyrides"] = {
462145,
},
["Utilisation de pierre de soins"] = {
462156,
},
["Visage effroyable"] = {
462158,
},
["Caillou boueux"] = {
462169,
},
["Meilleur ami"] = {
462172,
},
["Spécial sushi copieux"] = {
462211,
},
["Festin du Jour divin copieux"] = {
462212,
},
["Festin de la Mascarade de minuit copieux"] = {
462213,
},
["Diadème de Cyrcé"] = {
462342,
1215495,
},
["Magma vivant"] = {
469762,
},
["Potion de maîtrise du rat"] = {
462407,
},
["Coffre de fournitures des Soutaillons"] = {
462442,
},
["Citrine de reine guerrière rugissante"] = {
462526,
},
["Citrine de léviathan des fonds marins"] = {
462527,
},
["Citrine de barreuse légendaire"] = {
462528,
},
["Citrine bénie de marinière"] = {
462530,
},
["Citrine bardique de vieux loup"] = {
462531,
},
["Citrine de collecte des eaux"] = {
462532,
},
["Citrine runique de chantelevent"] = {
462534,
},
["Citrine runique des grands fonds"] = {
462535,
},
["Citrine runique de porte-tempête"] = {
462536,
},
["Citrine de surveillance sous-marine"] = {
462538,
},
["Citrine vogue-bourrasque"] = {
462539,
},
["Citrine crépitante de sire-tonnerre"] = {
462540,
},
["Lunettes d’arachnophile"] = {
462576,
},
["[DNT] Generic Dummy: Show Quest Item in Quest Frame"] = {
462610,
471084,
},
["Hé, P’tite mèche !"] = {
462683,
},
["Pierre et rocher"] = {
462924,
},
["Épreuve de la Lumière ardente"] = {
462768,
},
["Gizmo le Pur"] = {
462942,
},
["Grrloc gigantesque"] = {
463025,
},
["Parrlok"] = {
463079,
},
["Tempête de flamme-froide"] = {
463133,
},
["Guimauve"] = {
463148,
},
["Extrêmabot 9000"] = {
463242,
},
["Tranquillabot 9000"] = {
463251,
},
["Vitalité douteuse"] = {
463329,
},
["Fil tranché de maître-espion"] = {
463493,
},
["Fil tranché de seigneur des cryptes"] = {
463497,
},
["Fil tranché d’exécution"] = {
463498,
},
["Réanimateur de rochers"] = {
1216891,
},
["Pierre de foyer de fil notoire"] = {
463481,
},
["Table de profession de repaire de la Tisserande"] = {
463510,
},
["Carte de rumeur"] = {
463513,
},
["Lot de cartes de rumeurs"] = {
463514,
},
["Carte au trésor de pacte"] = {
463516,
},
["Lot de cartes au trésor"] = {
463517,
},
["<DNT> Flag Tracking Quest"] = {
463559,
},
["[DNT] Flag"] = {
1269781,
1282290,
},
["Lunettes étoilées"] = {
463749,
},
["Libérer la vapeur"] = {
463949,
},
["[DNT][DNT] Rep with Meerah"] = {
464067,
464070,
464071,
},
["Relique de connexions cristallines"] = {
464106,
},
["Arsenal : blasons du royaume"] = {
464296,
},
["Ours aux salutations harmonieuses"] = {
464443,
},
["Encens spirituel"] = {
464634,
},
["[DNT][DNT] Destroy Small Bag and Make Beans"] = {
464764,
},
["[DNT][DNT] Destroy Medium Bag and Make Beans"] = {
464766,
},
["[DNT][DNT] Destroy Large Bag and Make Beans"] = {
464767,
},
["Renforcement du diadème de Cyrcé"] = {
464797,
},
["Brrrgl"] = {
464798,
},
["Gill’el"] = {
464808,
},
["Gallybrouzouf poli"] = {
464833,
},
["Gallybrouzouf rouillé"] = {
464834,
},
["Gallybrouzouf doré"] = {
464835,
},
["Gallybrouzouf graissé"] = {
464836,
},
["Gallybrouzouf sanglant"] = {
464837,
},
["DNT Fishing Lure Dummy"] = {
464862,
},
["Agrandisseur de cerveau"] = {
464886,
},
["Appareil photo de documentation"] = {
465005,
468060,
474056,
1221223,
},
["Marché de Xal’atath : dévorer"] = {
465051,
},
["Lancer l’appareil rapetissant"] = {
470320,
1221355,
},
["Brutosaure doré de négoce"] = {
465235,
},
["Aspirateur à anima"] = {
465340,
1221228,
},
["Arsenal : blasons dorés du royaume"] = {
465518,
},
["Titre des célébrations de bronze : randonneur ou randonneuse des Grisonnes"] = {
465629,
},
["Titre des célébrations de bronze : rescapé ou rescapée des Maleterres"] = {
465630,
},
["Bling-bling de Blizzard"] = {
465642,
},
["Ballons d’anniversaire"] = {
465643,
},
["Ballon bleu clair"] = {
465644,
},
["Ballon bleu foncé"] = {
465645,
},
["Ballon en or"] = {
465646,
},
["Engin de capture"] = {
465697,
},
["Anneau de test"] = {
465714,
},
["Costume de « Ouaf-Saron »"] = {
465854,
},
["Flamme de bateleur arathi"] = {
465887,
},
["Grogneur cuirassé cramoisi"] = {
465999,
},
["Gueule broyeuse imprégnée de ténèbres"] = {
466000,
},
["Frappeur des Flots noirs"] = {
466001,
},
["Grogneur cuirassé violet"] = {
466002,
},
["Fusendo le Furieux"] = {
466011,
},
["Tir accidentel de baril du tonnerre"] = {
466012,
},
["Fusée de livraison ocre"] = {
466013,
},
["Grossiste de Gentepression"] = {
466014,
},
["Spécialité de Rasesurface"] = {
466016,
},
["Investigateur d’innovations"] = {
466017,
},
["Imploseur imprégné de ténèbres"] = {
466018,
},
["Déchiqueteur des flots noirs de luxe mod. II"] = {
466019,
},
["D.E.B.R.I.S.eur gobelin personnalisé"] = {
466020,
},
["Déchiqueteur gobelin pourpre"] = {
466021,
},
["Koordinatrice Kapitale"] = {
466022,
},
["Réévaluateur de ressources"] = {
466023,
},
["Bombardier de Baille-Fonds"] = {
466024,
},
["Manipulateur de marge"] = {
466025,
},
["Machine volante recyclée du gobelin milliardaire"] = {
466026,
},
["Œil-espion imprégné de ténèbres"] = {
466027,
},
["Vilaine machine volante verte"] = {
466028,
},
["Gob-trotteur du Gouffre"] = {
466133,
},
["Gangroptère du gladiateur adulé"] = {
466144,
},
["Électro-anguille vicieuse"] = {
466145,
466146,
},
["Bleudou"] = {
466179,
},
["Mini Funeste"] = {
466575,
},
["Mini Kaz"] = {
466576,
},
["Sifflet à mécano de Vexie"] = {
466646,
},
["Robot mécano engrené"] = {
466652,
},
["Champ de ferraille 9001"] = {
466671,
},
["Maison de cartes"] = {
466680,
466681,
},
["Tenue explosive chromebustible"] = {
466693,
466810,
},
["Charge d’écho"] = {
466700,
},
["Ensemble : couvre-chef de minuit de rôdeur"] = {
466766,
},
["Ensemble : couvre-chef azur de rôdeur"] = {
466775,
},
["Ensemble : couvre-chef sépia de rôdeur"] = {
466776,
},
["Ensemble : couvre-chef herbeux de rôdeur"] = {
466777,
},
["Ensemble : couvre-chef nuageux de rôdeur"] = {
466778,
},
["Ensemble : couvre-chef profond de rôdeur"] = {
466779,
},
["Ensemble : couvre-chef de camouflage de rôdeur"] = {
466781,
},
["Ensemble : couvre-chef brique de rôdeur"] = {
466782,
},
["Ensemble : couvre-chef vif de rôdeur"] = {
466783,
},
["Ensemble : couvre-chef délavé de rôdeur"] = {
466784,
},
["Ensemble : couvre-chef glacé de rôdeur"] = {
466785,
},
["Ensemble : couvre-chef rose de rôdeur"] = {
466786,
},
["Ensemble : couvre-chef carotte de rôdeur"] = {
466787,
},
["Ensemble : couvre-chef rosé de rôdeur"] = {
466789,
},
["Ensemble : couvre-chef prune de rôdeur"] = {
466790,
},
["Ensemble : couvre-chef cramoisi de rôdeur"] = {
466791,
},
["Ensemble : couvre-chef pourpre de rôdeur"] = {
466792,
},
["Ensemble : couvre-chef aquatique de rôdeur"] = {
466793,
},
["Ensemble : couvre-chef neigeux de rôdeur"] = {
466796,
},
["Ensemble : couvre-chef ensoleillé de rôdeur"] = {
466797,
},
["Griffon forgé par le chaos"] = {
466811,
},
["Hippogriffe forgé par le chaos"] = {
466812,
},
["Aile de l’effroi forgée par le chaos"] = {
466838,
},
["Coursier du vent forgé par le chaos"] = {
466845,
},
["Ajouter l’affixe Marché de Xal’atath : Sublimation à la clé mythique"] = {
466873,
},
["Ajouter l’affixe Marché de Xal’atath : Lié par le Vide à la clé mythique"] = {
466874,
},
["Ajouter l’affixe Marché de Xal’atath : oubli à la clé mythique"] = {
466875,
},
["Ajouter l’affixe Marché de Xal’atath : dévorer à la clé mythique"] = {
466876,
},
["Ajouter l’affixe Ruse de Xal’atath à la clé mythique"] = {
466877,
},
["Ajouter l’affixe Péril de prétendant à la clé mythique"] = {
466879,
},
["Téléporteur d’urgence"] = {
466946,
},
["Launch Quest [DNT] NOT USED"] = {
466996,
},
["RAID-R @ 8UT1N"] = {
468187,
},
["Dispositif de fusées bioalimenté"] = {
1214882,
},
["Titre des célébrations de bronze : féru ou férue de Classic"] = {
467151,
},
["Titre des célébrations de bronze : féru ou férue de l’Outreterre"] = {
467152,
},
["Titre des célébrations de bronze : féru ou férue du Norfendre"] = {
467153,
},
["Titre des célébrations de bronze : féru ou férue du Cataclysme"] = {
467154,
},
["Titre des célébrations de bronze : féru ou férue de la Pandarie"] = {
467155,
},
["Titre des célébrations de bronze : féru ou férue de Draenor"] = {
467156,
},
["Titre des célébrations de bronze : féru ou férue des îles Brisées"] = {
467157,
},
["Titre des célébrations de bronze : féru ou férue de Zandalar"] = {
467158,
},
["Titre des célébrations de bronze : féru ou férue de Kul Tiras"] = {
467159,
},
["Titre des célébrations de bronze : féru ou férue de l’Ombreterre"] = {
467160,
},
["Titre des célébrations de bronze : féru ou férue des îles aux Dragons"] = {
467161,
},
["Monsieur Requinque"] = {
467250,
},
["Victoire explosive"] = {
467285,
},
["Propulseur personnel expérimental"] = {
469820,
},
["Utilisation de l’invention !"] = {
467300,
},
["Traçage du signal"] = {
467406,
},
["Invocation d’un méca-Gouffre 7001"] = {
467470,
},
["Monsieur Traque-et-Tient"] = {
467469,
467485,
},
["Doubler la mise"] = {
467635,
},
["Ensemble : armure de l’aspirant écarlate en étoffe"] = {
467668,
},
["Ensemble : armure de l’aspirant écarlate en cuir"] = {
467669,
},
["Ensemble : cotte de mailles de l’aspirant écarlate"] = {
467670,
},
["Ensemble : armure de plaques de l’aspirant écarlate"] = {
467671,
},
["Ensemble : armure de chevalier de la mort du gladiateur écarlate"] = {
467672,
},
["Ensemble : armure de chasseur de démons du gladiateur écarlate"] = {
467673,
},
["Ensemble : armure de druide du gladiateur écarlate"] = {
467674,
},
["Ensemble : armure d’évocateur du gladiateur écarlate"] = {
467675,
},
["Ensemble : armure de chasseur du gladiateur écarlate"] = {
467676,
},
["Ensemble : armure de mage du gladiateur écarlate"] = {
467677,
},
["Ensemble : armure de moine du gladiateur écarlate"] = {
467678,
},
["Ensemble : armure de paladin du gladiateur écarlate"] = {
467679,
},
["Ensemble : armure de prêtre du gladiateur écarlate"] = {
467680,
},
["Ensemble : armure de voleur du gladiateur écarlate"] = {
467681,
},
["Ensemble : armure de chaman du gladiateur écarlate"] = {
467682,
},
["Ensemble : armure de démoniste du gladiateur écarlate"] = {
467683,
},
["Ensemble : armure de guerrier du gladiateur écarlate"] = {
467684,
},
["Ensemble d’élite : armure de chevalier de la mort du gladiateur écarlate"] = {
467685,
},
["Ensemble d’élite : armure de chasseur de démons du gladiateur écarlate"] = {
467686,
},
["Ensemble d’élite : armure de druide du gladiateur écarlate"] = {
467687,
},
["Ensemble d’élite : armure d’évocateur du gladiateur écarlate"] = {
467688,
},
["Ensemble d’élite : armure de chasseur du gladiateur écarlate"] = {
467689,
},
["Ensemble d’élite : armure de mage du gladiateur écarlate"] = {
467690,
},
["Ensemble d’élite : armure de moine du gladiateur écarlate"] = {
467691,
},
["Ensemble d’élite : armure de paladin du gladiateur écarlate"] = {
467692,
},
["Ensemble d’élite : armure de prêtre du gladiateur écarlate"] = {
467693,
},
["Ensemble d’élite : armure de voleur du gladiateur écarlate"] = {
467694,
},
["Ensemble d’élite : armure de chaman du gladiateur écarlate"] = {
467695,
},
["Ensemble d’élite : armure de démoniste du gladiateur écarlate"] = {
467696,
},
["Ensemble d’élite : armure de guerrier du gladiateur écarlate"] = {
467697,
},
["Arsenal : armes de l’aspirant écarlate"] = {
467698,
},
["Arsenal : armes du gladiateur écarlate"] = {
467699,
},
["Arsenal d’élite : armes du gladiateur écarlate"] = {
467700,
},
["Lanterne de Vrykul égaré"] = {
467767,
},
["Coup de poing en fusion de Capo"] = {
467774,
},
["Lier la clé mythique au donjon Opération Vannes ouvertes"] = {
467808,
},
["Ensemble : armure de l’aspirant d’obsidienne en étoffe"] = {
467943,
},
["Ensemble : armure de l’aspirant d’obsidienne en cuir"] = {
467944,
},
["Ensemble : cotte de mailles de l’aspirant d’obsidienne"] = {
467945,
},
["Ensemble : armure de plaques de l’aspirant d’obsidienne"] = {
467946,
},
["Ensemble : armure de chevalier de la mort du gladiateur d’obsidienne"] = {
467947,
},
["Ensemble : armure de chasseur de démons du gladiateur d’obsidienne"] = {
467948,
},
["Ensemble : armure de druide du gladiateur d’obsidienne"] = {
467949,
},
["Ensemble : armure d’évocateur du gladiateur d’obsidienne"] = {
467950,
},
["Ensemble : armure de chasseur du gladiateur d’obsidienne"] = {
467951,
},
["Ensemble : armure de mage du gladiateur d’obsidienne"] = {
467952,
},
["Ensemble : armure de moine du gladiateur d’obsidienne"] = {
467953,
},
["Ensemble : armure de paladin du gladiateur d’obsidienne"] = {
467954,
},
["Ensemble : armure de prêtre du gladiateur d’obsidienne"] = {
467955,
},
["Ensemble : armure de voleur du gladiateur d’obsidienne"] = {
467956,
},
["Ensemble : armure de chaman du gladiateur d’obsidienne"] = {
467957,
},
["Ensemble : armure de démoniste du gladiateur d’obsidienne"] = {
467958,
},
["Ensemble : armure de guerrier du gladiateur d’obsidienne"] = {
467959,
},
["Ensemble d’élite : armure de chevalier de la mort du gladiateur d’obsidienne"] = {
467960,
},
["Ensemble d’élite : armure de chasseur de démons du gladiateur d’obsidienne"] = {
467961,
},
["Ensemble d’élite : armure de druide du gladiateur d’obsidienne"] = {
467962,
},
["Ensemble d’élite : armure d’évocateur du gladiateur d’obsidienne"] = {
467963,
},
["Ensemble d’élite : armure de chasseur du gladiateur d’obsidienne"] = {
467964,
},
["Ensemble d’élite : armure de mage du gladiateur d’obsidienne"] = {
467965,
},
["Ensemble d’élite : armure de moine du gladiateur d’obsidienne"] = {
467966,
},
["Ensemble d’élite : armure de paladin du gladiateur d’obsidienne"] = {
467967,
},
["Ensemble d’élite : armure de prêtre du gladiateur d’obsidienne"] = {
467968,
},
["Ensemble d’élite : armure de voleur du gladiateur d’obsidienne"] = {
467969,
},
["Ensemble d’élite : armure de chaman du gladiateur d’obsidienne"] = {
467970,
},
["Ensemble d’élite : armure de démoniste du gladiateur d’obsidienne"] = {
467971,
},
["Ensemble d’élite : armure de guerrier du gladiateur d’obsidienne"] = {
467972,
},
["Arsenal : armes du gladiateur d’obsidienne"] = {
467973,
467974,
},
["Déguisement de gangster de Terremine"] = {
467987,
},
["Arsenal d’élite : armes du gladiateur d’obsidienne"] = {
468006,
},
["Missile dorsal"] = {
468016,
},
["Rune liée à la tempête de lanceur de runes"] = {
468033,
},
["Orbe de courbevague sombreflux"] = {
468034,
},
["Crâne de pirate maudit"] = {
468035,
},
["Sacoche triomphale d’écus gravés de Terremine"] = {
468040,
},
["Paquet festif d’écus runiques de Terremine"] = {
468045,
},
["Grappin gobelin"] = {
468063,
},
["Magnétoméca d’as de la casse"] = {
468068,
},
["Ensemble : armure de l’aspirant verdoyant en étoffe"] = {
468085,
},
["Ensemble : armure de l’aspirant verdoyant en cuir"] = {
468086,
},
["Ensemble : cotte de mailles de l’aspirant verdoyant"] = {
468087,
},
["Ensemble : armure de plaques de l’aspirant verdoyant"] = {
468088,
},
["Ensemble : armure de chevalier de la mort du gladiateur verdoyant"] = {
468089,
},
["Ensemble : armure de chasseur de démons du gladiateur verdoyant"] = {
468090,
},
["Ensemble : armure de druide du gladiateur verdoyant"] = {
468091,
},
["Ensemble : armure d’évocateur du gladiateur verdoyant"] = {
468092,
},
["Ensemble : armure de chasseur du gladiateur verdoyant"] = {
468093,
},
["Ensemble : armure de mage du gladiateur verdoyant"] = {
468094,
},
["Ensemble : armure de moine du gladiateur verdoyant"] = {
468095,
},
["Ensemble : armure de paladin du gladiateur verdoyant"] = {
468096,
},
["Ensemble : armure de prêtre du gladiateur verdoyant"] = {
468097,
},
["Ensemble : armure de voleur du gladiateur verdoyant"] = {
468098,
},
["Ensemble : armure de chaman du gladiateur verdoyant"] = {
468099,
},
["Ensemble : armure de démoniste du gladiateur verdoyant"] = {
468100,
},
["Ensemble : armure de guerrier du gladiateur verdoyant"] = {
468101,
},
["Ensemble d’élite : armure de chevalier de la mort du gladiateur verdoyant"] = {
468102,
},
["Ensemble d’élite : armure de chasseur de démons du gladiateur verdoyant"] = {
468103,
},
["Ensemble d’élite : armure de druide du gladiateur verdoyant"] = {
468104,
},
["Ensemble d’élite : armure d’évocateur du gladiateur verdoyant"] = {
468105,
},
["Ensemble d’élite : armure de chasseur du gladiateur verdoyant"] = {
468106,
},
["Ensemble d’élite : armure de mage du gladiateur verdoyant"] = {
468107,
},
["Ensemble d’élite : armure de moine du gladiateur verdoyant"] = {
468108,
},
["Ensemble d’élite : armure de paladin du gladiateur verdoyant"] = {
468109,
},
["Ensemble d’élite : armure de prêtre du gladiateur verdoyant"] = {
468110,
},
["Ensemble d’élite : armure de voleur du gladiateur verdoyant"] = {
468111,
},
["Ensemble d’élite : armure de chaman du gladiateur verdoyant"] = {
468112,
},
["Ensemble d’élite : armure de démoniste du gladiateur verdoyant"] = {
468113,
},
["Ensemble d’élite : armure de guerrier du gladiateur verdoyant"] = {
468114,
},
["Arsenal : armes du gladiateur verdoyant"] = {
468115,
468116,
},
["Arsenal d’élite : armes du gladiateur verdoyant"] = {
468117,
},
["Bourse d’écus abîmés de Terremine"] = {
468148,
},
["Sacoche d’écus gravés de Terremine"] = {
468151,
},
["Paquet d’écus runiques de Terremine"] = {
468153,
},
["Glorieux amas d’écus dorés de Terremine"] = {
468158,
},
["[DNT] Summon Voidfire"] = {
468178,
},
["Reven"] = {
468186,
},
["Serpent céleste en bois"] = {
468205,
},
["Serpenteau céleste en bois"] = {
468228,
},
["Chaise longue confortable"] = {
468291,
},
["Siphonneur de Karazhan"] = {
468338,
},
["Tapis en fil ensorcelé enchanté"] = {
468353,
},
["Ouvrir le coffre des objets trouvés"] = {
468732,
},
["Cor de Trépas-d’Orgrim"] = {
468739,
},
["Purifier l’ombre"] = {
468827,
},
["Boule magique"] = {
473040,
},
["Titre des célébrations de bronze : prospecteur ou prospectrice du Cœur du Magma."] = {
469046,
},
["Titre des célébrations de bronze : diplômé ou diplômée de Karazhan"] = {
469048,
},
["Sceau lumineux"] = {
469098,
},
["Lettres"] = {
469256,
},
["Bannière trempée algarie"] = {
469612,
},
["Bannière algarie adulée"] = {
469613,
},
["Bannière algarie déliée"] = {
469614,
},
["[Saison] – Bannière algarie"] = {
469615,
},
["Bannière prestigieuse de championnat forgé"] = {
469616,
},
["Bannière prestigieuse de championnat adulée"] = {
469617,
},
["Bannière prestigieuse de championnat astral"] = {
469618,
},
["[Saison] – Bannière prestigieuse de bravoure"] = {
469619,
},
["Ensemble : tenue de parade de lieur de sort de Frimarra"] = {
469657,
},
["Harnois de bataille de berserker de Jotunheim"] = {
469658,
},
["Harnois de bataille de porte-mort ymirjar"] = {
469659,
},
["Ensemble : nécessaire d’éclaireuse de Brunnhildar"] = {
469660,
},
["Ensemble : ornements de traqueur drakkari"] = {
469661,
},
["Ensemble : habits de démoniste ombrelune"] = {
469663,
},
["Ensemble : grande tenue de prêtresse auchenaï"] = {
469664,
},
["Ensemble : grande tenue d’anachorète de Telhamat"] = {
469665,
},
["Ensemble : tenue de combat de mystique rochepoing"] = {
469666,
},
["Ensemble : tenue de combat de soigneur cénarien"] = {
469667,
},
["Cœur de Roccor"] = {
469768,
},
["Pour l’Alliance"] = {
1267100,
},
["Œil de Kezan"] = {
469888,
},
["Boîte à outils de golem"] = {
469915,
},
["Rune d’appel de Demeu’rel"] = {
469922,
},
["Hostefer en fusion"] = {
469933,
},
["Bâton-guide de sagesse"] = {
469936,
},
["Pointe embrasée"] = {
469951,
},
["<DNT> Tier 2 Set"] = {
469958,
},
["Gros bouton rouge de Torq"] = {
470042,
470286,
},
["T.R.I.S.T.E."] = {
470055,
},
["Sortir de la tempête"] = {
470530,
},
["Dague incendiaire"] = {
470634,
},
["Épée du seigneur général"] = {
470639,
},
["Élixir Brouillecaboche de luxe ultime"] = {
470675,
},
["11.0 Renown - Delves - Purchasable Rare Delve Key - Discount 1"] = {
470757,
},
["11.0 Renown - Delves - Purchasable Rare Delve Key - Discount 3"] = {
470758,
},
["11.0 Renown - Delves - Purchasable Rare Delve Key - Discount 2"] = {
470759,
},
["11.0 Renown - Delves - Purchasable Rare Delve Key - 1"] = {
470763,
},
["11.0 Renown - Delves - Purchasable Rare Delve Key - 3"] = {
470764,
},
["11.0 Renown - Delves - Purchasable Rare Delve Key - 2"] = {
470765,
},
["[DNT] Loot Real Eel"] = {
470799,
470802,
},
["Razeshi B."] = {
470914,
},
["Glyphe de familier arcanique"] = {
470970,
},
["Stabilisateur de biodôme"] = {
470993,
},
["Veilleuse de Fusendo"] = {
471057,
471142,
},
["Télécommande de l’Écrouabouille"] = {
471058,
471059,
},
["As-des-Machines"] = {
471063,
},
["Ascendance traditionnelle"] = {
471066,
},
["Grac"] = {
471121,
},
["Contrat : cartels de Terremine"] = {
471128,
471130,
471131,
471132,
},
["Méga-aimant d’as de la casse"] = {
471211,
471212,
},
["Service spécial du Gallagio"] = {
471213,
471214,
},
["Contamination infâme"] = {
471316,
},
["Propulseur personnel de pilote d’essai"] = {
471383,
},
["Brisbrille"] = {
471479,
},
["Ascendance énergétique"] = {
471528,
},
["Bourdon ponctuel"] = {
471538,
},
["Pichet Moxie de Verr"] = {
471548,
},
["Thrayir, les Yeux de la sirène"] = {
471562,
},
["Radio Rebond"] = {
471567,
},
["Déguisement en négociant"] = {
471610,
},
["Attaque combo"] = {
471633,
},
["Barrage céleste"] = {
471717,
472390,
472403,
472406,
},
["Offensif : Barrage céleste"] = {
471665,
},
["Serregriffe"] = {
471696,
},
["Cadeau annonciateur"] = {
471751,
},
["Ensemble : armure de l’aspirant forgé en étoffe"] = {
471764,
},
["Ensemble : armure de l’aspirant forgé en cuir"] = {
471765,
},
["Ensemble : cottes de mailles de l’aspirant forgé"] = {
471766,
},
["Ensemble : armure de plaques de l’aspirant forgé"] = {
471767,
},
["Ensemble : armure de chevalier de la mort du gladiateur forgé"] = {
471768,
},
["Ensemble : armure de chasseur de démons du gladiateur forgé"] = {
471769,
},
["Ensemble : armure de druide du gladiateur forgé"] = {
471770,
},
["Ensemble : armure d’évocateur du gladiateur forgé"] = {
471771,
},
["Ensemble : armure de chasseur du gladiateur forgé"] = {
471772,
},
["Ensemble : armure de mage du gladiateur forgé"] = {
471773,
},
["Ensemble : armure de moine du gladiateur forgé"] = {
471774,
},
["Ensemble : armure de paladin du gladiateur forgé"] = {
471775,
},
["Ensemble : armure de prêtre du gladiateur forgé"] = {
471776,
},
["Ensemble : armure de voleur du gladiateur forgé"] = {
471777,
},
["Ensemble : armure de chaman du gladiateur forgé"] = {
471778,
},
["Ensemble : armure de démoniste du gladiateur forgé"] = {
471779,
},
["Ensemble : armure de guerrier du gladiateur forgé"] = {
471780,
},
["Ensemble : armure de chevalier de la mort du gladiateur forgé d’élite"] = {
471781,
},
["Ensemble : armure de chasseur de démons du gladiateur forgé d’élite"] = {
471782,
},
["Ensemble : armure de druide du gladiateur forgé d’élite"] = {
471783,
},
["Ensemble : armure d’évocateur du gladiateur forgé d’élite"] = {
471784,
},
["Ensemble : armure de chasseur du gladiateur forgé d’élite"] = {
471785,
},
["Ensemble : armure de mage du gladiateur forgé d’élite"] = {
471786,
},
["Ensemble : armure de moine du gladiateur forgé d’élite"] = {
471787,
},
["Ensemble : armure de paladin du gladiateur forgé d’élite"] = {
471788,
},
["Ensemble : armure de prêtre du gladiateur forgé d’élite"] = {
471789,
},
["Ensemble : armure de voleur du gladiateur forgé d’élite"] = {
471790,
},
["Ensemble : armure de chaman du gladiateur forgé d’élite"] = {
471791,
},
["Ensemble : armure de démoniste du gladiateur forgé d’élite"] = {
471792,
},
["Ensemble : armure de guerrier du gladiateur forgé d’élite"] = {
471793,
},
["Ensemble : armure de l’aspirant adulé en étoffe"] = {
471794,
},
["Ensemble : armure de l’aspirant adulé en cuir"] = {
471795,
},
["Ensemble : cottes de mailles de l’aspirant adulé"] = {
471796,
},
["Parley"] = {
471798,
},
["Ensemble : armure de plaques de l’aspirant adulé"] = {
471812,
},
["Ensemble : armure de chevalier de la mort du gladiateur adulé"] = {
471813,
},
["Ensemble : armure de chasseur de démons du gladiateur adulé"] = {
471814,
},
["Ensemble : armure de druide du gladiateur adulé"] = {
471815,
},
["Ensemble : armure d’évocateur du gladiateur adulé"] = {
471816,
},
["Ensemble : armure de chasseur du gladiateur adulé"] = {
471817,
},
["Ensemble : armure de mage du gladiateur adulé"] = {
471818,
},
["Ensemble : armure de moine du gladiateur adulé"] = {
471819,
},
["Ensemble : armure de paladin du gladiateur adulé"] = {
471820,
},
["Ensemble : armure de prêtre du gladiateur adulé"] = {
471821,
},
["Ensemble : armure de voleur du gladiateur adulé"] = {
471822,
},
["Ensemble : armure de chaman du gladiateur adulé"] = {
471823,
},
["Ensemble : armure de démoniste du gladiateur adulé"] = {
471824,
},
["Ensemble : armure de guerrier du gladiateur adulé"] = {
471825,
},
["Ensemble : armure de chevalier de la mort du gladiateur adulé d’élite"] = {
471826,
},
["Ensemble : armure de chasseur de démons du gladiateur adulé d’élite"] = {
471827,
},
["Ensemble : armure de druide du gladiateur adulé d’élite"] = {
471828,
},
["Ensemble : armure d’évocateur du gladiateur adulé d’élite"] = {
471829,
},
["Ensemble : armure de chasseur du gladiateur adulé d’élite"] = {
471830,
},
["Ensemble : armure de mage du gladiateur adulé d’élite"] = {
471831,
},
["Ensemble : armure de moine du gladiateur adulé d’élite"] = {
471832,
},
["Ensemble : armure de paladin du gladiateur adulé d’élite"] = {
471833,
},
["Ensemble : armure de prêtre du gladiateur adulé d’élite"] = {
471834,
},
["Ensemble : armure de voleur du gladiateur adulé d’élite"] = {
471835,
},
["Ensemble : armure de chaman du gladiateur adulé d’élite"] = {
471836,
},
["Ensemble : armure de démoniste du gladiateur adulé d’élite"] = {
471837,
},
["Ensemble : armure de guerrier du gladiateur adulé d’élite"] = {
471838,
},
["Rat de laboratoire"] = {
471895,
},
["Écrabouilleur"] = {
471899,
},
["Lunettes"] = {
471900,
},
["Bouriffe"] = {
471901,
},
["Contremaître"] = {
471902,
},
["Frimouss"] = {
471903,
},
["Somnol"] = {
471904,
},
["Poing-roquette"] = {
471918,
},
["Porte-barrique des Flots noirs"] = {
471920,
},
["Préposé de la KapitalRisk"] = {
471921,
},
["M. ARCHÉO"] = {
471922,
},
["Sapeur à usage personnel"] = {
471923,
},
["Larbin de Gentepression"] = {
471924,
},
["Cameloteur de Baille-Fonds"] = {
471925,
},
["Fusendo miniature"] = {
471933,
},
["Méga-méca-gorille"] = {
471935,
},
["Mécasaure cramoisi"] = {
471939,
},
["Professeur Mandal"] = {
471940,
},
["Mécagophère"] = {
471941,
},
["Mécasaure brise-vague"] = {
471942,
},
["Mécasaure viridien"] = {
471944,
},
["Mini Torq"] = {
471945,
},
["Poule en fer"] = {
471946,
},
["Ensemble : armure de l’aspirant astral en étoffe"] = {
471959,
},
["Ensemble : armure de l’aspirant astral en cuir"] = {
471960,
},
["Ensemble : cotte de mailles de l’aspirant astral"] = {
471961,
},
["Ensemble : armure de plaques de l’aspirant astral"] = {
471962,
},
["Ensemble : armure de chevalier de la mort du gladiateur astral"] = {
471963,
},
["Ensemble : armure de chasseur de démons du gladiateur astral"] = {
471964,
},
["Ensemble : armure de druide du gladiateur astral"] = {
471965,
},
["Ensemble : armure d’évocateur du gladiateur astral"] = {
471966,
},
["Ensemble : armure de chasseur du gladiateur astral"] = {
471967,
},
["Ensemble : armure de mage du gladiateur astral"] = {
471968,
},
["Ensemble : armure de moine du gladiateur astral"] = {
471969,
},
["Ensemble : armure de paladin du gladiateur astral"] = {
471970,
},
["Ensemble : armure de prêtre du gladiateur astral"] = {
471971,
},
["Ensemble : armure de voleur du gladiateur astral"] = {
471972,
},
["Ensemble : armure de chaman du gladiateur astral"] = {
471973,
},
["Ensemble : armure de démoniste du gladiateur astral"] = {
471974,
},
["Ensemble : armure de guerrier du gladiateur astral"] = {
471975,
},
["Ensemble : armure de chevalier de la mort du gladiateur astral d’élite"] = {
471976,
},
["Ensemble : armure de chasseur de démons du gladiateur astral d’élite"] = {
471977,
},
["Ensemble : armure de druide du gladiateur astral d’élite"] = {
471978,
},
["Ensemble : armure d’évocateur du gladiateur astral d’élite"] = {
471979,
},
["Ensemble : armure de chasseur du gladiateur astral d’élite"] = {
471980,
},
["Ensemble : armure de mage du gladiateur astral d’élite"] = {
471981,
},
["Ensemble : armure de moine du gladiateur astral d’élite"] = {
471982,
},
["Ensemble : armure de paladin du gladiateur astral d’élite"] = {
471983,
},
["Ensemble : armure de prêtre du gladiateur astral d’élite"] = {
471984,
},
["Ensemble : armure de voleur du gladiateur astral d’élite"] = {
471985,
},
["Ensemble : armure de chaman du gladiateur astral d’élite"] = {
471986,
},
["Ensemble : armure de démoniste du gladiateur astral d’élite"] = {
471987,
},
["Ensemble : armure de guerrier du gladiateur astral d’élite"] = {
471988,
},
["Arsenal : armes de l’aspirant forgé"] = {
472010,
},
["Arsenal : armes du gladiateur forgé"] = {
472011,
},
["Arsenal : armes du gladiateur forgé d’élite"] = {
472012,
},
["Arsenal : armes de l’aspirant adulé"] = {
472013,
},
["Arsenal : armes du gladiateur adulé"] = {
472014,
},
["Arsenal : armes du gladiateur adulé d’élite"] = {
472015,
},
["Réserve de Terremine"] = {
472017,
},
["Arsenal : armes de l’aspirant astral"] = {
472021,
},
["Arsenal : armes du gladiateur astral"] = {
472022,
},
["Arsenal : armes du gladiateur astral d’élite"] = {
472023,
},
["Ab-Sang"] = {
1219478,
},
["Turbo-Draineur 5000"] = {
472125,
},
["Gangroptère du gladiateur astral"] = {
472157,
},
["Tachounet"] = {
472194,
},
["Module de redéploiement"] = {
1217281,
},
["Lanceur lunaire"] = {
472253,
},
["add decor item test"] = {
472255,
},
["Rose vivante"] = {
472439,
},
["Ensemble : épaulières vraiment sincères"] = {
472477,
},
["Balai de sorcière de l’amour"] = {
472479,
},
["Balayeur de Lune-d’Argent"] = {
472487,
},
["Balai de sorcière du crépuscule"] = {
472488,
},
["Balai de sorcière du ciel"] = {
472489,
},
["Ensemble : épaulières sincères de sorcière du ciel"] = {
472509,
},
["Ensemble : épaulières sincères de sorcière du crépuscule"] = {
472514,
},
["Rune de Vantus : Terremine"] = {
472516,
1222234,
1222239,
},
["Rune de Vantus : Libération de Terremine"] = {
472951,
},
["Marmaduke"] = {
472536,
},
["Papillote"] = {
472725,
},
["Inspection S3CUR1S33"] = {
472737,
},
["Le Chant des Brisants"] = {
472752,
},
["Découper des morceaux d’insecte"] = {
472756,
},
["Conteneur de vase très rentable"] = {
472770,
},
["Caisse de vase plutôt rentable"] = {
472772,
},
["Boîte de vase légèrement rentable"] = {
472773,
},
["Utilitaire : Déchirure du Vide"] = {
472869,
},
["Gant G.R.A.V."] = {
472908,
},
["Craaaame !"] = {
472989,
},
["Ensemble : habits brillants des cieux"] = {
473025,
},
["Ensemble : habits radieux des cieux"] = {
473026,
},
["Nettoyant à cadavres"] = {
473069,
},
["[DNT] Blocker"] = {
1247021,
},
["Flairepierre Mica"] = {
473127,
},
["Déchiqueteur de vagues vintage de Soweezi"] = {
473137,
},
["Rocher-en-bouteille"] = {
473163,
},
["Déchiqueteur de vagues gobelin en bronze"] = {
473188,
},
["Explorateur Liu"] = {
473300,
},
["Diffuseur de phéromones"] = {
473353,
474034,
},
["Reconfiguration pour les sorts"] = {
473400,
},
["Reconfiguration pour le combat en mêlée"] = {
473401,
},
["G.O.L.E.M. junior"] = {
473407,
},
["Nectaro rapido"] = {
473434,
},
["Puanteur de branchie-putride"] = {
473468,
},
["Pile de rebuts de Jani"] = {
473472,
},
["Bombe nulle"] = {
473548,
},
["Ébouriffeur meeksi"] = {
473739,
},
["Doucepatte meeksi"] = {
473741,
},
["Roulepatte meeksi"] = {
473743,
},
["Touffethé meeksi"] = {
473744,
},
["Voleur de bière meeksi"] = {
473745,
},
["Costume mécanique cobalt"] = {
473777,
},
["Costume mécanique doré"] = {
473778,
},
["Costume mécanique vert"] = {
473779,
},
["Costume mécanique pourpre"] = {
473780,
},
["Aura de fanatisme"] = {
473810,
473813,
473819,
473823,
473828,
},
["Offensif : Aura de fanatisme"] = {
473811,
},
["Tortue albâtre de bataille sauvage"] = {
473861,
},
["Collection d’appareils mécaniques verts"] = {
473926,
},
["Wouffi mécanique"] = {
473942,
},
["Aboyeur mécanique"] = {
473945,
},
["« Copain canard »"] = {
473953,
},
["Kaja’Cola X-trême"] = {
473977,
},
["Méga-canette de Kaja’Cola X-trême"] = {
473978,
},
["Multipack de Kaja’Cola"] = {
473980,
},
["Mordragon prismatique"] = {
474086,
},
["Cache de fournitures de Sainte-Chute"] = {
474100,
},
["Friandise de mordragon turquoise"] = {
474103,
},
["Friandise de mordragon boueux"] = {
474106,
},
["Friandise de mordragon encré"] = {
474108,
},
["Friandise de mordragon braisée au Kaja’Cola"] = {
474109,
},
["Friandise de mordragon imprégné par la tempête"] = {
474110,
},
["Friandise de mordragon royal"] = {
474111,
},
["Friandise de mordragon cramoisi"] = {
474112,
},
["Friandise de mordragon sablonneux"] = {
474113,
},
["Appel de Pluméole"] = {
474121,
474650,
474651,
474652,
},
["Déguisement des archéologues"] = {
474420,
},
["Habit de la fête lunaire"] = {
474638,
},
["Habit de la fête lunaire (rose)"] = {
474639,
},
["Habit de la fête lunaire (violet)"] = {
474640,
},
["Habit de la fête lunaire (turquoise)"] = {
474641,
},
["Utilitaire : Appel de Pluméole"] = {
474653,
},
["Déblocage de ronchonus"] = {
474688,
},
["Ferraill-o-doc"] = {
1213303,
1213431,
},
["Lentille foraine"] = {
1213432,
1214603,
},
["Grenade de gelée gobeline"] = {
1213437,
1214609,
},
["Glyphe de Coup de pistolet crépusculaire"] = {
1213512,
1213581,
},
["Glyphe de Coup de pistolet doré"] = {
1213514,
1213582,
},
["Glyphe de Coup de pistolet d’amiral"] = {
1213515,
1213583,
},
["Glyphe de Coup de pistolet des Corsandre"] = {
1213517,
1213561,
},
["Distributeur automatique de bomballes"] = {
1234022,
},
["Glyphe de Coup de pistolet de la Voile sanglante"] = {
1213584,
},
["Interprétation sacrée"] = {
1213974,
},
["Pneus lisses 55 cm"] = {
1213620,
},
["Trousse de démarrage du Gouffre"] = {
1213630,
1246296,
1269869,
1298425,
},
["Sac surprise d’apparences du Gouffre"] = {
1213632,
1246295,
1269871,
1316982,
},
["Flamant de décoration de jardin"] = {
1213663,
},
["Add Decor 404 To Storage"] = {
1213697,
},
["Unité de recyclage de noyau"] = {
1213757,
1213760,
1214704,
},
["Crépissement"] = {
1213821,
},
["Fredognap"] = {
1213831,
},
["Ensemble : panoplie tisse-cire intacte"] = {
1213839,
},
["Ensemble : coque mycosée"] = {
1213840,
},
["Ensemble : chaînes de la mer stygienne"] = {
1213842,
},
["Ensemble : égide des étoiles dissimulées"] = {
1213843,
},
["Arsenal : armes de Sainte-Chute"] = {
1213858,
},
["Dompteur de touffethé"] = {
1213903,
},
["Pleine-Panse Roulepatte"] = {
1213933,
},
["Hymne de la Flamme"] = {
1213975,
},
["Transport de bombe de toile"] = {
1214026,
},
["Pillage roussi par la tempête"] = {
1214033,
},
["Fusionner les pouvoirs de méga-méca"] = {
1214131,
},
["Le diamant Jastor"] = {
1214161,
1214822,
},
["Marchandises volées"] = {
1214202,
1214231,
},
["Registre de sacrédit"] = {
1214287,
},
["[DNT] Game Points"] = {
1214354,
},
["Ensemble : habits de runéographe"] = {
1214435,
},
["Ensemble : tenue d’éclaireur de sang"] = {
1214436,
},
["Ensemble : tenue de parade d’écorcheur de l’hydre"] = {
1214437,
},
["Ensemble : armure du déferlement implacable"] = {
1214438,
},
["Ensemble : costume d’aventure des falots"] = {
1214439,
},
["Ensemble : costume de voyage sacré"] = {
1214441,
},
["Ensemble : tenue décontractée de plage paradisiaque"] = {
1214443,
},
["Ensemble : vêtements imprégnés de soleil"] = {
1214444,
},
["Ensemble : tenue de cogneur rouillée"] = {
1214445,
},
["Ensemble : tenue décontractée de croisière dans les mers du Sud"] = {
1214446,
},
["Ensemble : vêtements en gréement récupéré"] = {
1214447,
},
["Ensemble : uniforme d’émissaire de l’Éveil"] = {
1214450,
},
["Ensemble : atours de mousse de cale"] = {
1214488,
},
["Ensemble : atours de marinier subtilisés"] = {
1214489,
},
["Ensemble : atours tachés de sel"] = {
1214490,
},
["Bureau en boîte"] = {
1214519,
},
["Banana Bam Luxx"] = {
1214551,
1248417,
},
["Urtic’huître Oméga"] = {
1214555,
1248415,
},
["Orange O-pocalypse Ultime"] = {
1214556,
1248410,
},
["Mangoro Mania Suprême"] = {
1214574,
1248416,
},
["Kaja’Classique Goût Original"] = {
1214575,
1248409,
},
["Clé runique turbulente"] = {
1214587,
},
["Clé runique cyclonique"] = {
1214588,
},
["Clé runique torrentielle"] = {
1214589,
},
["Clé runique tourbillonnante"] = {
1214592,
},
["Clé runique tonnante"] = {
1214593,
},
["Amplificateur de mécano-noyau"] = {
1214787,
},
["Saccage-ciel noctechute"] = {
1214920,
},
["Explobidule 3000"] = {
1214939,
1214941,
},
["Ur’zul le Déchireur"] = {
1214940,
},
["Rejeton de Sinestra"] = {
1214946,
},
["Quilen crinière de cuivre"] = {
1214974,
},
["Ensemble de classe de mage Feu 11.1 (2 pièces)"] = {
1215132,
},
["Ensemble de classe de mage Givre 11.1 (2 pièces)"] = {
1215133,
},
["Ensemble de classe de mage Arcanes 11.1 (2 pièces)"] = {
1215136,
},
["Putter préféré de papa"] = {
1215238,
},
["Ensemble : habits du bosquet Tordu"] = {
1215252,
},
["Ensemble : harnois de bataille de zélote du Crépuscule"] = {
1215261,
},
["Ensemble : semblance de chasseuse du Crépuscule"] = {
1215262,
},
["Ensemble : tenue de parade d’acolyte du Crépuscule"] = {
1215263,
},
["Ensemble : habits de prêtresse de Karabor"] = {
1215307,
},
["Ensemble : tenue de parade d’artificier de Shattrath"] = {
1215310,
},
["Ensemble : équipement de chasse de traqueur des combes de Gorgrond"] = {
1215311,
},
["Ensemble : plaque de garde d’anachorète d’Ombrelune"] = {
1215314,
},
["Mécamie Maya"] = {
1215317,
},
["Ensemble de classe de prêtre ou prêtresse Sacré 11.1 (2 pièces)"] = {
1215319,
},
["Ensemble : semblance de traqueuse envahissante"] = {
1215340,
},
["Ensemble : équipement de soigneur de bataille du rivage Brisé"] = {
1215342,
},
["Ensemble : nécessaire de chasse au drake"] = {
1215343,
},
["Ensemble : tenue de combat de guerrier drekirjar"] = {
1215344,
},
["Regobelinateur atomique"] = {
1215362,
},
["En offrir une froide"] = {
1215364,
},
["Adepte du Kaja’Cola"] = {
1215373,
},
["Cuvée spéciale de Solegrâce"] = {
1219518,
},
["Châssis d’archiviste"] = {
1215422,
},
["Caisse de fournitures éveillée"] = {
1215461,
},
["Éclat du caveau scintillant"] = {
1215470,
},
["Ensemble de classe de prêtre ou prêtresse Discipline 11.1 (2 pièces)"] = {
1215500,
},
["Ensemble de classe de druide ou druidesse Restauration 11.1 (2 pièces)"] = {
1215502,
},
["Ensemble de classe de paladin ou paladine Sacré 11.1 (2 pièces)"] = {
1215533,
},
["Ensemble de classe de chaman ou chamane Restauration 11.1 (2 pièces)"] = {
1215538,
},
["Ensemble de classe de moine ou moniale Tisse-brume 11.1 (2 pièces)"] = {
1215543,
},
["Ensemble de classe d’évocateur ou évocatrice Préservation 11.1 (2 pièces)"] = {
1215549,
},
["Feux d’artifice sur le point d’exploser"] = {
1215564,
},
["Couper les fils !"] = {
1215566,
},
["Ensemble de classe de moine ou moniale Tisse-brume 11.1 (4 pièces)"] = {
1215609,
},
["Ensemble de classe d’évocateur ou évocatrice Préservation 11.1 (4 pièces)"] = {
1215610,
},
["Ensemble de classe de chaman ou chamane Restauration 11.1 (4 pièces)"] = {
1215611,
},
["Ensemble de classe de paladin ou paladine Sacré 11.1 (4 pièces)"] = {
1215613,
},
["Ensemble de classe de druide ou druidesse Restauration 11.1 (4 pièces)"] = {
1215619,
},
["Ensemble de classe de prêtre ou prêtresse Discipline 11.1 (4 pièces)"] = {
1215621,
},
["Ensemble de classe de prêtre ou prêtresse Sacré 11.1 (4 pièces)"] = {
1215623,
},
["Ensemble de classe de mage Arcanes 11.1 (4 pièces)"] = {
1215624,
},
["Ensemble de classe de mage Givre 11.1 (4 pièces)"] = {
1215629,
},
["Ensemble de classe de mage Feu 11.1 (4 pièces)"] = {
1215632,
},
["Ensemble de classe de chasseur ou chasseuse Précision 11.1 (2 pièces)"] = {
1215633,
},
["Ensemble de classe de chasseur ou chasseuse Maîtrise des bêtes 11.1 (2 pièces)"] = {
1215634,
},
["Ensemble de classe de chasseur ou chasseuse Maîtrise des bêtes 11.1 (4 pièces)"] = {
1215644,
},
["Ensemble de classe de chasseur ou chasseuse Précision 11.1 (4 pièces)"] = {
1215645,
},
["Ensemble de classe de chaman ou chamane Élémentaire 11.1 (2 pièces)"] = {
1215675,
},
["Ensemble de classe de chaman ou chamane Élémentaire 11.1 (4 pièces)"] = {
1215676,
},
["Ensemble de classe de démoniste Affliction 11.1 (2 pièces)"] = {
1215678,
},
["Ensemble de classe de démoniste Démonologie 11.1 (2 pièces)"] = {
1215679,
},
["Ensemble de classe de démoniste Destruction 11.1 (2 pièces)"] = {
1215680,
},
["Ensemble de classe de démoniste Destruction 11.1 (4 pièces)"] = {
1215681,
},
["Ensemble de classe de démoniste Démonologie 11.1 (4 pièces)"] = {
1215682,
},
["Ensemble de classe de démoniste Affliction 11.1 (4 pièces)"] = {
1215683,
},
["Ensemble de classe d’évocateur ou évocatrice Dévastation 11.1 (2 pièces)"] = {
1215687,
},
["Ensemble de classe d’évocateur ou évocatrice Augmentation 11.1 (2 pièces)"] = {
1215689,
},
["Ensemble de classe d’évocateur ou évocatrice Augmentation 11.1 (4 pièces)"] = {
1215691,
},
["Ensemble de classe d’évocateur ou évocatrice Dévastation 11.1 (4 pièces)"] = {
1215692,
},
["Ensemble de classe de druide ou druidesse Équilibre 11.1 (2 pièces)"] = {
1215695,
},
["Ensemble de classe de druide ou druidesse Équilibre 11.1 (4 pièces)"] = {
1215698,
},
["Ensemble de classe de prêtre ou prêtresse Ombre 11.1 (2 pièces)"] = {
1215702,
},
["Ensemble de classe de prêtre ou prêtresse Ombre 11.1 (4 pièces)"] = {
1215703,
},
["Ensemble de classe de paladin ou paladine Vindicte 11.1 (2 pièces)"] = {
1215707,
},
["Ensemble de classe de paladin ou paladine Vindicte 11.1 (4 pièces)"] = {
1215709,
},
["Ensemble de classe de chaman ou chamane Amélioration 11.1 (2 pièces)"] = {
1215710,
},
["Ensemble de classe de chaman ou chamane Amélioration 11.1 (4 pièces)"] = {
1215712,
},
["Ensemble de classe de guerrier ou guerrière Armes 11.1 (2 pièces)"] = {
1215713,
},
["Ensemble de classe de guerrier ou guerrière Fureur 11.1 (2 pièces)"] = {
1215714,
},
["Ensemble de classe de guerrier ou guerrière Fureur 11.1 (4 pièces)"] = {
1215715,
},
["Ensemble de classe de guerrier ou guerrière Armes 11.1 (4 pièces)"] = {
1215716,
},
["Ensemble de classe de moine ou moniale Marche-vent 11.1 (2 pièces)"] = {
1215717,
},
["Ensemble de classe de moine ou moniale Marche-vent 11.1 (4 pièces)"] = {
1215718,
},
["Ensemble de classe de voleur ou voleuse Assassinat 11.1 (2 pièces)"] = {
1215719,
},
["Ensemble de classe de voleur ou voleuse Hors-la-loi 11.1 (2 pièces)"] = {
1215720,
},
["Ensemble de classe de voleur ou voleuse Finesse 11.1 (2 pièces)"] = {
1215721,
},
["Ensemble de classe de voleur ou voleuse Finesse 11.1 (4 pièces)"] = {
1215722,
},
["Ensemble de classe de voleur ou voleuse Assassinat 11.1 (4 pièces)"] = {
1215724,
},
["Ensemble de classe de voleur ou voleuse Hors-la-loi 11.1 (4 pièces)"] = {
1215725,
},
["Ensemble de classe de chevalier ou chevalière de la mort Impie 11.1 (2 pièces)"] = {
1215726,
},
["Ensemble de classe de chevalier ou chevalière de la mort Givre 11.1 (2 pièces)"] = {
1215727,
},
["Ensemble de classe de chevalier ou chevalière de la mort Impie 11.1 (4 pièces)"] = {
1215728,
},
["Ensemble de classe de chevalier ou chevalière de la mort Givre 11.1 (4 pièces)"] = {
1215729,
},
["Ensemble de classe de chasseur ou chasseuse Survie 11.1 (2 pièces)"] = {
1215730,
},
["Ensemble de classe de chasseur ou chasseuse de démons Dévastation 11.1 (2 pièces)"] = {
1215731,
},
["Sacrifice nécessaire"] = {
1215732,
},
["Ensemble de classe de druide ou druidesse Farouche 11.1 (2 pièces)"] = {
1215734,
},
["Ensemble de classe de druide ou druidesse Farouche 11.1 (4 pièces)"] = {
1215735,
},
["Ensemble de classe de druide ou druidesse Gardien 11.1 (2 pièces)"] = {
1215986,
},
["Ensemble de classe de paladin ou paladine Protection 11.1 (2 pièces)"] = {
1215987,
},
["Ensemble de classe de druide ou druidesse Gardien 11.1 (4 pièces)"] = {
1215988,
},
["Ensemble de classe de paladin ou paladine Protection 11.1 (4 pièces)"] = {
1215989,
},
["Ensemble de classe de chasseur ou chasseuse de démons Vengeance 11.1 (2 pièces)"] = {
1215990,
},
["Ensemble de classe de chasseur ou chasseuse de démons Vengeance 11.1 (4 pièces)"] = {
1215991,
},
["Ensemble de classe de chevalier ou chevalière de la mort Sang 11.1 (2 pièces)"] = {
1215992,
},
["Ensemble de classe de chevalier ou chevalière de la mort Sang 11.1 (4 pièces)"] = {
1215993,
},
["Ensemble de classe de guerrier ou guerrière Protection 11.1 (2 pièces)"] = {
1215994,
},
["Ensemble de classe de guerrier ou guerrière Protection 11.1 (4 pièces)"] = {
1215995,
},
["Ensemble de classe de moine Maître brasseur ou moniale Maître brasseuse 11.1 (2 pièces)"] = {
1215996,
},
["Ensemble de classe de moine Maître brasseur ou moniale Maître brasseuse 11.1 (4 pièces)"] = {
1215997,
},
["Ensemble de classe de chasseur ou chasseuse Survie 11.1 (4 pièces)"] = {
1216064,
},
["Ornements du papillon perlescent"] = {
1216097,
},
["Chapeau à feux d’artifice"] = {
1216099,
},
["Ampoule particulièrement lumineuse"] = {
1216112,
},
["Ornements du papillon printanier"] = {
1216148,
},
["Ornements du monarque de sang"] = {
1216150,
},
["Ornements du papillon de minuit"] = {
1216152,
},
["Boisson légère"] = {
1216158,
},
["Placement d’un détonateur usagé"] = {
1216162,
},
["Dé durable"] = {
1216185,
},
["Écho de N’Zoth"] = {
1216207,
1216213,
1216214,
},
["Artéfacts pillés"] = {
1216235,
},
["Flottemant rose agaçant"] = {
1216285,
},
["Livre pudique"] = {
1216398,
},
["Serpent-nuage déformé par les sha"] = {
1216422,
},
["Tigre de monte déformé par les sha"] = {
1216430,
},
["Service à thé déformé par les sha"] = {
1216435,
},
["Application de renfort d’armure chargé"] = {
1216517,
1216518,
1216519,
},
["Renfort d’armure chargé"] = {
1216520,
},
["Faucon de feu royal flamboyant"] = {
1216542,
},
["Vivejoie"] = {
1216564,
},
["Toxine croque-rat"] = {
1216603,
1216605,
},
["Boisson énergétique suspecte"] = {
1216625,
},
["Installation du camp"] = {
1216648,
1217505,
1278769,
},
["Volt abyssal"] = {
1216712,
1216773,
},
["Surprise de la boîte à butin de Landro"] = {
1216746,
},
["Chronomètre jetable"] = {
1216749,
},
["Chronomètre jetable ÉNORME"] = {
1216761,
},
["Un nouveau coup de pinceau"] = {
1216778,
1216779,
1216780,
1216782,
},
["Fléchette de pistage"] = {
1216851,
},
["Résidus de naphte inquiétants"] = {
1216916,
},
["Add Decor 496 To Storage"] = {
1216931,
},
["Énergie éthérienne"] = {
1217091,
},
["Pennon de légende adulé"] = {
1217166,
},
["Add Decor 495 To Storage"] = {
1217177,
},
["Add Decor 497 To Storage"] = {
1217178,
},
["Récupérer une chaise robuste en bois"] = {
1217181,
},
["Liste C.H.E.T.T."] = {
1217214,
1219241,
},
["11.1 Renown - Delves - Purchaseable Rare Delve Key - 2"] = {
1217225,
},
["11.1 Renown - Delves - Purchaseable Rare Delve Key - 1"] = {
1217226,
},
["Déchiquetank cramoisi"] = {
1217235,
},
["Palefroi perdu de la foire folle"] = {
1217340,
},
["Destrier enjoué de Sombrelune"] = {
1217341,
},
["Destrier violet de Sombrelune"] = {
1217342,
},
["Destrier des neiges de Sombrelune"] = {
1217343,
},
["Numéro d’urgence des brutes de Minh"] = {
1217356,
1217829,
},
["Costume boueux forestier"] = {
1217517,
},
["Costume du papillon forestier"] = {
1217591,
},
["Costume de la floraison forestière"] = {
1217592,
},
["Costume des racines forestières"] = {
1217593,
},
["Add Decor 378 To Storage"] = {
1217678,
},
["Le G-néral"] = {
1217760,
},
["Supplément expérimental CARBURO-Gobelin"] = {
1217891,
},
["Récupérer un tapis circulaire de laine"] = {
1217904,
},
["Add Decor 520 To Storage"] = {
1217909,
},
["Pistolet camouflé"] = {
1217961,
},
["Coureur libre halo-de-brume"] = {
1217965,
},
["Papillon perlescent"] = {
1217994,
},
["Papillon rubis"] = {
1218012,
},
["Papillon printanier"] = {
1218013,
},
["Coursier de la cour de la Nuit"] = {
1218014,
},
["Coffret de mathurin"] = {
1218030,
},
["Escargot d’émeraude"] = {
1218069,
},
["Ensemble : masques du charivari"] = {
1218079,
},
["Ajouter l’affixe Marché de Xal’atath : pulsar à la clé mythique"] = {
1218110,
},
["Bannière du cartel Gentepression"] = {
1218160,
},
["Bannière du cartel des Flots noirs"] = {
1218161,
},
["Bannière de la KapitalRisk"] = {
1218162,
},
["Add Decor 373 To Storage"] = {
1218165,
},
["Add Decor 374 To Storage"] = {
1218166,
},
["Récupérer un chandelier à trois bougies en fer forgé"] = {
1218167,
},
["Add Decor 379 To Storage"] = {
1218168,
},
["Récupérer une lampe de salon en fer forgé"] = {
1218169,
},
["Add Decor 388 To Storage"] = {
1218170,
},
["Add Decor 389 To Storage"] = {
1218171,
},
["Add Decor 390 To Storage"] = {
1218172,
},
["Griffon marqué par le Vide"] = {
1218229,
},
["Déploiement de robot-ferrailleur"] = {
1218259,
},
["Bug cérébral"] = {
1218293,
},
["Sélection grandissante de Brouillecaboche"] = {
1218297,
},
["Sélection rétrécissante de Brouillecaboche"] = {
1218300,
},
["Prototype de publicité automatique"] = {
1218301,
},
["Étalon forgé par le Vide"] = {
1218305,
},
["Mère de meute marquée par le Vide"] = {
1218306,
},
["Coursier du vent marqué par le Vide"] = {
1218307,
},
["Modèle de test d’électroperforation"] = {
1218310,
},
["Sélection stylée de Brouillecaboche"] = {
1218311,
},
["Ver d’ombre de Ny’alotha"] = {
1218314,
},
["Corruption des Aspects"] = {
1218316,
},
["Panthère en cristal du Vide"] = {
1218317,
1226650,
},
["Ensemble : cape de potentiel infini"] = {
1218357,
},
["Œil du chaos"] = {
1218378,
},
["Perroquet marqué par le Vide"] = {
1218379,
},
["Scorpide marqué par le Vide"] = {
1218381,
},
["Jeune haut trotteur marqué par le Vide"] = {
1218383,
},
["Add Decor 521 To Storage"] = {
1218384,
},
["[DNT] Diluted Potion of Celerity [Do Not Use]"] = {
1218387,
},
["Célérité mystérieuse"] = {
1218388,
},
["[DNT] Concentrated Potion of Celerity [Do Not Use]"] = {
1218389,
},
["Lancer de lame de scie"] = {
1218412,
},
["Soupe de palourdes de Terremine authentique"] = {
1218414,
},
["Barge de pêche personnelle"] = {
1218420,
},
["Boutique en boîte"] = {
1218435,
},
["Rictus de fer gobelino-mécanique"] = {
1218442,
},
["[DNT] Diluted Potion of Swiftstrike [Do Not Use]"] = {
1218453,
},
["Frappe rapide mystérieuse"] = {
1218454,
},
["[DNT] Concentrated Potion of Swiftstrike [Do Not Use]"] = {
1218456,
},
["[DNT] Diluted Potion of Tenacity [Do Not Use]"] = {
1218496,
},
["Ténacité mystérieuse"] = {
1218497,
},
["[DNT] Concentrated Potion of Tenacity [Do Not Use]"] = {
1218498,
},
["[DNT] Diluted Potion of Revivification [Do Not Use]"] = {
1218501,
},
["[DNT] Concentrated Potion of Revivification [Do Not Use]"] = {
1218503,
},
["Palourde de Terremine"] = {
1218567,
},
["Pierres de sang"] = {
1218698,
},
["Gonfle sans cesse"] = {
1218712,
},
["Stimulateur cardiaque improvisé à l’hydroglycérine"] = {
1218714,
},
["Échappements de K.U.-J.0."] = {
1218716,
1219410,
},
["Ensemble : tenue de parade des défunts élus"] = {
1218718,
1218719,
1218720,
1218721,
},
["Ensemble : atours des défunts élus"] = {
1218722,
1218723,
1218724,
1218725,
},
["Ensemble : mailles des défunts élus"] = {
1218726,
1218727,
1218728,
1218729,
},
["Ensemble : plaques funéraires des défunts élus"] = {
1218730,
1218731,
1218732,
1218733,
},
["Ensemble : tenue de parade de savoir semperardent"] = {
1218739,
1218740,
1218741,
1218742,
},
["Ensemble : habits du purificateur"] = {
1218743,
1218744,
1218745,
1218746,
},
["Ensemble : héritage d’Azj’Aqir"] = {
1218747,
1218748,
1218749,
1218750,
},
["Ensemble : habits de seconde vue"] = {
1218751,
1218752,
1218753,
1218754,
},
["Ensemble : atours du gardien astral"] = {
1218755,
1218756,
1218757,
1218758,
},
["Ensemble : habits de dissonance enveloppée"] = {
1218759,
1218760,
1218761,
1218762,
},
["Ensemble : tenue de combat lame-du-destin"] = {
1218763,
1218764,
1218765,
1218766,
},
["Ensemble : tenue de combat de Serre-d’Aigle"] = {
1218767,
1218768,
1218769,
1218770,
},
["Ensemble : tenue de parade des éléments enchaînés"] = {
1218771,
1218772,
1218773,
1218774,
1218775,
},
["Ensemble : harnois de bataille de wyrm de l’effroi"] = {
1218776,
1218777,
1218778,
1218779,
},
["Ensemble : harnois de bataille du généralissime"] = {
1218780,
1218781,
1218782,
1218783,
},
["Ensemble : harnois de guerre de l’Aspect d’obsidienne"] = {
1218784,
1218785,
1218786,
1218787,
},
["Ensemble : tenue de parade de la tempête arcanique"] = {
1218788,
1218789,
1218790,
1218791,
},
["Ensemble : habits d’absolution totale"] = {
1218792,
1218793,
1218794,
1218795,
},
["Ensemble : grande tenue diabolique"] = {
1218796,
1218797,
1218798,
1218799,
},
["Ensemble : armure du fléau des démons"] = {
1218800,
1218801,
1218802,
1218803,
},
["Ensemble : grande tenue cœur-de-tempête"] = {
1218804,
1218805,
1218806,
1218807,
},
["Ensemble : tenue de combat de Xuen"] = {
1218808,
1218809,
1218810,
1218811,
},
["Ensemble : armure de tueur carnassier"] = {
1218812,
1218813,
1218814,
1218815,
},
["Ensemble : armure de traqueur sauvage"] = {
1218816,
1218817,
1218818,
1218819,
},
["Ensemble : tenue de parade du Brise-ciel"] = {
1218820,
1218821,
1218822,
1218823,
},
["Ensemble : équipement du gardien de la tombe"] = {
1218824,
1218825,
1218826,
1218827,
},
["Ensemble : armure radieuse du porteur de Lumière"] = {
1218828,
1218829,
1218830,
1218831,
},
["Ensemble : armure d’assaut titanesque"] = {
1218832,
1218833,
1218834,
1218835,
},
["Ensemble : tenue de parade runeliée"] = {
1218836,
1218837,
1218838,
1218839,
},
["Ensemble : grande tenue du séraphin doré"] = {
1218840,
1218841,
1218842,
1218843,
},
["Ensemble : tenue de parade de l’inquisiteur sinistre"] = {
1218844,
1218845,
1218846,
1218847,
},
["Ensemble : habit du faucheur gangrené"] = {
1218848,
1218849,
1218850,
1218851,
},
["Ensemble : tenue de combat de Mantelours"] = {
1218852,
1218853,
1218854,
1218855,
},
["Ensemble : tenue de combat de Chi Ji"] = {
1218856,
1218857,
1218858,
1218859,
},
["Ensemble : tenue de parade du brigand audacieux"] = {
1218860,
1218861,
1218862,
1218863,
},
["Ensemble : semblance du traqueur de serpent"] = {
1218864,
1218865,
1218866,
1218867,
},
["Ensemble : atours des esprits vénérés"] = {
1218868,
1218869,
1218870,
1218871,
},
["Ensemble : armure de Noirsillage"] = {
1218872,
1218873,
1218874,
1218875,
},
["Ensemble : harnois de bataille de l’avant-garde de la Lumière"] = {
1218876,
1218877,
1218878,
1218879,
},
["Ensemble : tenue de combat du mastodonte"] = {
1218880,
1218881,
1218882,
1218883,
},
["Ensemble : habits de tissevil"] = {
1218884,
},
["Ensemble : tenue de combat de démon du Néant"] = {
1218885,
},
["Ensemble : cotte d’écailles des Ered’ruin"] = {
1218886,
},
["Ensemble : armure de plaques xorothienne"] = {
1218887,
},
["Ensemble : habits flambe-mana"] = {
1218888,
},
["Ensemble : étoffe-terreur de sorcière des mers"] = {
1218889,
},
["Ensemble : robes de Tombelune"] = {
1218890,
},
["Ensemble : tenue de combat de traque de peau-d’effroi"] = {
1218891,
},
["Ensemble : manteau en noctepeau"] = {
1218892,
},
["Ensemble : ossepeau du val d’Ambre"] = {
1218893,
},
["Ensemble : chaînes de l’étreinte du Cauchemar"] = {
1218894,
},
["Ensemble : chaînes de Helheim"] = {
1218895,
},
["Ensemble : liens de sombreguet"] = {
1218896,
},
["Ensemble : plaque argentée de Suramar"] = {
1218897,
},
["Ensemble : métal de plongée de Jandvik"] = {
1218898,
},
["Ensemble : armure d’hélioplaques de défense des lignes telluriques"] = {
1218899,
},
["Ensemble : vêture d’âmes empruntées"] = {
1218900,
},
["Ensemble : habits de serment sanguin"] = {
1218901,
},
["Ensemble : grande tenue de l’éternité nocturne"] = {
1218902,
},
["Ensemble : liens de la chair affamée"] = {
1218903,
},
["Ensemble : peaux assoiffées"] = {
1218904,
},
["Ensemble : semblance du traqueur nocturne"] = {
1218905,
},
["Ensemble : armure de l’élue du Ciel-Père"] = {
1218906,
},
["Ensemble : cotte de mailles en corvacier"] = {
1218907,
},
["Ensemble : cotte d’écailles de la nuit dévorante"] = {
1218908,
},
["Ensemble : plaques de vaillance forgées dans l’honneur"] = {
1218909,
},
["Ensemble : harnois de bataille de forge-sang"] = {
1218910,
},
["Ensemble : plaques gangrenées en forge-nuit"] = {
1218911,
},
["Ensemble : robes rêvemarquées verdoyantes"] = {
1218912,
},
["Ensemble : robes rêvemarquées flamboyantes"] = {
1218913,
},
["Ensemble : habits de garde-rêves"] = {
1218914,
},
["Ensemble : habits de cherche-rêve"] = {
1218915,
},
["Ensemble : robes nocterunes"] = {
1218916,
},
["Ensemble : robes de rune terrestre"] = {
1218917,
},
["Ensemble : robes de rune céleste"] = {
1218918,
},
["Ensemble : gardebalafre dorée de tuerie"] = {
1218919,
},
["Ensemble : gardebalafre argentée de tuerie"] = {
1218920,
},
["Ensemble : tenue de combat tachée de gangresang"] = {
1218921,
},
["Ensemble : atours de bataille d’écume des mers"] = {
1218922,
},
["Ensemble : atours de bataille de pille-clairière"] = {
1218923,
},
["Ensemble : brigandine de garde-ciel"] = {
1218926,
},
["Ensemble : brigandine de garde-océan"] = {
1218928,
},
["Ensemble : écailles de bataille du jarl"] = {
1218929,
},
["Ensemble : nécessaire de chasse au drake émeraude"] = {
1218930,
},
["Ensemble : nécessaire de chasse au drake rubis"] = {
1218931,
},
["Ensemble : écailles marquées par la corruption"] = {
1218932,
},
["Ensemble : cotte de mailles runiques solnée"] = {
1218933,
},
["Ensemble : écailles de dragon des Hauts-Pics"] = {
1218934,
},
["Ensemble : écailles de dragon arborêves"] = {
1218935,
},
["Ensemble : écailles de dragon brise-terre"] = {
1218936,
},
["Ensemble : écailles de dragon du ver-de-flamme"] = {
1218937,
},
["Ensemble : cornes de bataille du jarl"] = {
1218939,
},
["Ensemble : harnais de guerre de champion de la tempête"] = {
1218940,
},
["Ensemble : harnais de guerre de Val’kyr"] = {
1218941,
},
["Ensemble : plaques de garde émeraude de défense du Rêve"] = {
1218942,
},
["Ensemble : plaques ailées de champion du Valhalas"] = {
1218943,
},
["Ensemble : armure plaie-des-démons argusséenne"] = {
1218944,
},
["Ensemble : peaux stygiennes"] = {
1218945,
},
["Ensemble : habits du sacrifice d’Érédath"] = {
1218946,
},
["Ensemble : harnois de bataille doré de la garde antoréenne"] = {
1218947,
},
["Ensemble : armure ancestrale des Sancteforge (or sacré)"] = {
1218949,
},
["Ensemble : armure ancestrale des Sancteforge (sertie d’hologemmes)"] = {
1218950,
},
["Ensemble : armure ancestrale des Sancteforge (vengeance cramoisie)"] = {
1218951,
},
["Ensemble : armure ancestrale des Shal’dorei (rouge vignoble)"] = {
1218952,
},
["Ensemble : tenue de parade de parle-runes de Hrydshal"] = {
1218953,
},
["Ensemble : grande tenue du val du Croissant"] = {
1218954,
},
["Ensemble : robe de sombrevin royal"] = {
1218955,
},
["Ensemble : tenue de parade d’étude des lignes telluriques"] = {
1218956,
},
["Ensemble : peaux de Haut-Roc"] = {
1218957,
},
["Ensemble : armure de Haustvelt en cuir"] = {
1218958,
},
["Ensemble : habits en noirepeau"] = {
1218959,
},
["Ensemble : nécessaire de rôdeur de Llothien"] = {
1218960,
},
["Ensemble : tenue de combat de peurépine"] = {
1218961,
},
["Ensemble : écailles du souvenir de l’éternité"] = {
1218962,
},
["Ensemble : armure laminaire issue-des-tempêtes"] = {
1218963,
},
["Ensemble : écailles de rivière de Haut-Roc"] = {
1218964,
},
["Ensemble : garde d’os du Pic-Tonnerre"] = {
1218965,
},
["Ensemble : galons d’universitaire de Nar’thalas"] = {
1218966,
},
["Ensemble : harnois de bataille de Kal’delar"] = {
1218967,
},
["Ensemble : tenue de parade funéraire vrykule"] = {
1218968,
},
["Ensemble : armure de chante-destin en étoffe"] = {
1218969,
},
["Ensemble : armure du gardien d’Arinor en cuir"] = {
1218970,
},
["Ensemble : cotte de mailles du disciple d’Oronaar"] = {
1218971,
},
["Ensemble : armure de plaques du garde du Prétoire"] = {
1218972,
},
["Ensemble : tenue de parade de prêtrise divisée"] = {
1218973,
},
["Ensemble : armure chancrelune en cuir"] = {
1218974,
},
["Ensemble : tenue de combat ruine-sanctuaire"] = {
1218975,
},
["Ensemble : harnois de guerre brise-lune"] = {
1218976,
},
["Ensemble : soies stygiennes"] = {
1218977,
},
["Ensemble : harnois de bataille garothi"] = {
1218978,
},
["Tas de boue"] = {
1219102,
},
["Zap-clap de Gigazap"] = {
1219103,
},
["Médicoptère imprégné de ténèbres"] = {
1220488,
1220605,
},
["Fléau des Aspects"] = {
1219265,
},
["Dernière chance de fangemancien"] = {
1219294,
1219296,
},
["Récupérer un foyer orné en pierre"] = {
1219380,
},
["Add Decor 81 To Storage"] = {
1219381,
},
["Add Decor 386 To Storage"] = {
1219437,
},
["Doucepatte grincheux"] = {
1219626,
},
["Punch « ignifugé »"] = {
1219656,
},
["Soda « antichoc »"] = {
1219665,
},
["Chèvre de monte noire tachetée"] = {
1219705,
},
["Récupérer un mur intérieur étroit d’Orgrimmar"] = {
1220524,
},
["Récupérer une porte intérieure d’Orgrimmar"] = {
1220525,
},
["Récupérer un mur intérieur d’Orgrimmar"] = {
1220526,
},
["Récupérer un pilier intérieur rond d’Orgrimmar"] = {
1220575,
},
["Récupérer un pilier intérieur carré d’Orgrimmar"] = {
1220576,
},
["Récupérer un pilier intérieur de Hurlevent"] = {
1220599,
},
["Récupérer un mur intérieur étroit de Hurlevent"] = {
1220600,
},
["Récupérer un mur intérieur de Hurlevent"] = {
1220601,
},
["Récupérer une porte intérieure de Hurlevent"] = {
1220603,
},
["Canette d’Ampli"] = {
1220620,
},
["Bouteille d’invisibilité"] = {
1220621,
},
["Fiole de soins"] = {
1220625,
},
["11.1.5 Repeatable Event - Dastardly Duos - Potion - Goblet"] = {
1220629,
},
["Analyse d’identité"] = {
1220638,
},
["Add Decor 533 To Storage"] = {
1220719,
},
["Add Decor 534 To Storage"] = {
1220721,
},
["Add Decor 535 To Storage"] = {
1220724,
},
["Add Decor 536 To Storage"] = {
1220725,
},
["Pierre de foyer explosive"] = {
1220729,
},
["Revitalisation mystérieuse"] = {
1220736,
},
["Torq à emporter"] = {
1220759,
},
["Fusendo à emporter"] = {
1220768,
},
["Frais de découverte"] = {
1220833,
1220837,
1220838,
1220839,
},
["Craboum"] = {
1220834,
},
["Rerouteur de pipeline du Gallagio"] = {
1220840,
},
["Déflagration mystérieuse"] = {
1220872,
},
["Électrosystème mystérieux"] = {
1220895,
},
["Add Decor 562 To Storage"] = {
1220986,
},
["Boumroc de flambeur du Gallagio"] = {
1220989,
},
["Givre-lié mystérieux"] = {
1220992,
},
["Trembléclats mystérieux"] = {
1221007,
},
["Add Decor 64 To Storage"] = {
1221019,
},
["Add Decor 61 To Storage"] = {
1221020,
},
["Add Decor 63 To Storage"] = {
1221021,
},
["Add Decor 65 To Storage"] = {
1221022,
},
["Vernis adulé de conquérant"] = {
1221088,
},
["Laque adulée de conquérant"] = {
1221091,
},
["K’arroc resplendissant"] = {
1221132,
},
["Boue rituelle retentissante"] = {
1221145,
},
["Prototype d’A.S.M.R."] = {
1221155,
},
["Déferlement de sagesse mystérieuse"] = {
1221184,
},
["Équipement de sécurité de Zo’kita"] = {
1221202,
},
["Recommandation des Fils tranchés"] = {
1221237,
1238127,
1259728,
},
["Ensemble : Plus Sagace de la ville"] = {
1221358,
},
["Caisse de fournitures de Terremine"] = {
1221382,
},
["En veine"] = {
1221429,
1243749,
},
["Ensemble : Plus Classe de la ville"] = {
1221443,
},
["Ensemble : Plus Ficelle de la ville"] = {
1221444,
},
["Ensemble : Plus Coriace de la ville"] = {
1221445,
},
["Lance flèche-lumineuse"] = {
1221696,
1221748,
},
["Déchiquetank entreprenant"] = {
1221694,
},
["Costume du raton laveur forestier"] = {
1222040,
},
["Costume forestier du loup gris"] = {
1222041,
},
["Costume du renard rapide"] = {
1222043,
},
["Costume du goupil gilnéen"] = {
1222045,
},
["Planeur à réaction remis à neuf"] = {
1222357,
},
["NOUVELLE patate chaude gobeline"] = {
1222637,
},
["Posture de combat à mains nues"] = {
1222727,
},
["Posture de combat armée"] = {
1222733,
},
["Posture de combat magique"] = {
1222740,
},
["Posture de saisie"] = {
1222744,
},
["Compteur de points"] = {
1222751,
},
["Retirer un point au score"] = {
1222754,
},
["Ajouter un point au score"] = {
1222757,
},
["Hotdog jetable"] = {
1222833,
},
["Grill à usage unique"] = {
1222834,
},
["Hamburger jetable"] = {
1222835,
},
["Caisse de Terremine"] = {
1222837,
},
["Mug de jus d’ananas de collection"] = {
1222839,
},
["Plat à emporter à moitié mangé"] = {
1222840,
},
["Flotteur-missile en édition limitée"] = {
1222880,
},
["Flotteur en forme de coupe à boisson artisanale"] = {
1222884,
},
["Flotteur biologique de Wellington"] = {
1222888,
},
["Butin marin"] = {
1227082,
},
["Rêves de Freya"] = {
1222954,
},
["Folles-fusées de Mimiron"] = {
1222955,
},
["Pascal le Chiot prodige"] = {
1222968,
},
["Visualiseur optique vermino-centrique"] = {
1222969,
},
["Ensemble : collection de Brune d’Orage"] = {
1223019,
},
["Carte du programme de fidélité du Gallagio"] = {
1223041,
},
["Terreur du désert"] = {
1223187,
},
["Terreur de la Nuit"] = {
1223191,
},
["Plantation d’une graine de minuit"] = {
1223244,
},
["Offre d’arme"] = {
1223258,
},
["Traité de sagesse du Conseil"] = {
1223471,
},
["Délogeur de sniper « sans danger » XL"] = {
1223510,
},
["Gangrepierre"] = {
1223534,
},
["Contaminant de Verre vide"] = {
1223542,
},
["Accessoire d’entrave"] = {
1223543,
},
["Bécher annonciateur"] = {
1223544,
},
["Offrande soyeuse"] = {
1223545,
},
["Marque de malédiction assoiffée"] = {
1223546,
},
["Peinture exquise"] = {
1223555,
},
["Dague arrête-cœur"] = {
1223563,
},
["Œuf de wyrm gangrené"] = {
1223569,
},
["Dent de Skrog"] = {
1223600,
},
["Invocations de la Lumière"] = {
1227749,
},
["Tome béni du monastère"] = {
1223886,
},
["Tome béni de zèle"] = {
1223899,
},
["Tome béni de croisade"] = {
1223902,
},
["Tome béni du clergé"] = {
1223904,
},
["Arrosage de serpent assoiffé"] = {
1223969,
},
["Ensemble : armure de plaques de fauchaillerie"] = {
1224030,
},
["Ensemble : configuration de plateforme de tir"] = {
1224035,
},
["Ensemble : nitrocombinaison"] = {
1224038,
},
["Ensemble : harnais d’injection nocive"] = {
1224040,
},
["Arsenal : armes de Terremine"] = {
1224041,
},
["Manaoglisseur des archéologues"] = {
1224048,
},
["Glyphe de la strix"] = {
1234336,
1234338,
},
["Ensemble : collection déformée par les sha de Brune d’Orage"] = {
1224080,
},
["Pierre à aiguiser éclatante"] = {
1224328,
1224331,
},
["Pierre de lest éclatante"] = {
1224332,
1224333,
},
["Pierre-rasoir éclatante"] = {
1224334,
1224335,
},
["Marteau de réparation éclatant"] = {
1224338,
},
["Apaisement des serpents agités"] = {
1224356,
},
["Taillade de la lame maudite"] = {
1224456,
},
["Secousse ténébreuse"] = {
1224457,
},
["Égide d’arpente-ombre"] = {
1224459,
},
["Être dévot"] = {
1234212,
},
["Tac, l’épagneul de l’horloge"] = {
1224569,
},
["Plantation de graine résistante luminescente"] = {
1224738,
},
["Plantation de graine résistante primordiale"] = {
1224758,
},
["Plantation de graine résistante sauvage"] = {
1224759,
},
["Collier de dévotion"] = {
1224775,
},
["Grâce de Faol"] = {
1224826,
},
["Fragment touché par le Vide"] = {
1224856,
1224917,
},
["Cachet de broyeur d’âmes"] = {
1224870,
},
["Réceptacle de ministre d’Arathor"] = {
1224902,
},
["Rune inférieure de dévastation du Crépuscule"] = {
1225074,
},
["Extrait maléfique"] = {
1225126,
},
["Extrait sur les sombres invocations"] = {
1225232,
},
["Extrait des rituels sacrificiels"] = {
1225233,
},
["Extrait de la mort prophétique"] = {
1225234,
},
["Tenue de combat de flamme froide"] = {
1225236,
},
["Costume en émeraude magmatique"] = {
1225238,
},
["Harnois de bataille magmatique"] = {
1225239,
},
["Costume en citrine magmatique"] = {
1225242,
},
["Télésage"] = {
1235207,
},
["Fishing Journal - Looted - Learn - Entry"] = {
1225292,
},
["Ouvrir la charte de quartier"] = {
1225512,
},
["11.2 Renown - Delves - Purchasable Rare Delve Key - 1"] = {
1225596,
},
["Énergie de luméclat"] = {
1225830,
},
["Add Decor 669 To Storage"] = {
1225837,
},
["Add Decor 670 To Storage"] = {
1225838,
},
["Add Decor 671 To Storage"] = {
1225839,
},
["Add Decor 672 To Storage"] = {
1225840,
},
["Potion d’invulnérabilité"] = {
1225843,
},
["Rune supérieure du Vide résonnant"] = {
1225873,
},
["Appât majestueux des Chants éternels"] = {
1226226,
},
["Appât majestueux de Zul’Aman"] = {
1226227,
},
["Appât majestueux d’Harandar"] = {
1226228,
},
["Appât majestueux de la tempête du Vide"] = {
1226229,
},
["Appât de bête grandiose"] = {
1226230,
},
["Montre des arcanes"] = {
1226081,
},
["Chronocorsaire"] = {
1226144,
},
["Appât à Loa porte-bonheur"] = {
1226157,
1237964,
},
["Protection de pêche amani"] = {
1226159,
1237919,
},
["Appât à traque-sang"] = {
1235486,
1237974,
},
["Appât à pieuvre sinistre"] = {
1226161,
1237965,
},
["Farandole quel’dorei"] = {
1259657,
},
["Festin fleuri"] = {
1259656,
},
["Célébration d’Harandar"] = {
1259658,
},
["Thé de feuille-d’argent"] = {
1226194,
},
["Battle for Azeroth Timewalking Marker"] = {
1226276,
},
["Avorton dévorant"] = {
1226298,
},
["Thrrrdgl"] = {
1226305,
},
["Recommandation de l’Ordre des Braises"] = {
1226352,
},
["Recommandation de l’Amirauté des Portvaillant"] = {
1226353,
},
["Recommandation du Sillage des tempêtes"] = {
1226356,
},
["Recommandation de la 7e Légion"] = {
1226361,
},
["Recommandation des Ankoïens du Brisant"] = {
1226379,
},
["Recommandation de l’Expédition de Talanji"] = {
1226390,
},
["Recommandation des Volduni"] = {
1226391,
},
["Recommandation de la Brigade de l’Honneur"] = {
1226392,
},
["Recommandation de l’Empire zandalari"] = {
1226399,
},
["Recommandation des Affranchis"] = {
1226400,
},
["Recommandation des Champions d’Azeroth"] = {
1226403,
},
["Recommandation des Chercheurs tortollans"] = {
1226405,
},
["Recommandation de la Résistance de Mécarouille"] = {
1226410,
},
["Ada l’Adorable"] = {
1226412,
},
["Recommandation de l’Accord d’Uldum"] = {
1226419,
},
["Lynx impérial radieux"] = {
1226421,
},
["Récupérer une caisse de stockage bénie par la lune"] = {
1226470,
},
["Add Decor 674 To Storage"] = {
1226471,
},
["Récupérer un brise-vue cénarien"] = {
1226472,
},
["Récupérer un lit luxueux de Val’sharah"] = {
1226473,
},
["Récupérer un tapis rectangulaire cénarien"] = {
1226474,
},
["[DNT] [AUTOGEN] Collect Cenarion Round Rug - do not use - new asset"] = {
1226475,
},
["Récupérer un bureau kaldorei"] = {
1226476,
},
["Porc-épic glaneur de printemps"] = {
1226511,
},
["Vagabond forestier enchanté"] = {
1226531,
},
["Porc-épic glaneur d’hiver"] = {
1226532,
},
["Porc-épic glaneur d’automne"] = {
1226533,
},
["Contournement arcanique"] = {
1226724,
},
["Cormère de flamme froide"] = {
1226740,
},
["Weechi"] = {
1226743,
},
["Tome béni"] = {
1226749,
},
["Grand corbeau du prophète"] = {
1226760,
},
["Cassage d’éclats de bois clair"] = {
1226825,
},
["Cormère gangre-née"] = {
1226851,
},
["Cormère en fusion"] = {
1226855,
},
["Cormère magmatique"] = {
1226856,
},
["Add Decor 714 To Storage"] = {
1226892,
},
["Add Decor 715 To Storage"] = {
1226893,
},
["Add Decor 716 To Storage"] = {
1226894,
},
["Add Decor 717 To Storage"] = {
1226895,
},
["Add Decor 718 To Storage"] = {
1226896,
},
["Add Decor 719 To Storage"] = {
1226897,
},
["Récupérer un télescope du Reliquaire"] = {
1226898,
},
["Monsieur Mans"] = {
1226942,
},
["Grand corbeau de l’archimage"] = {
1226983,
},
["Bannière infâme"] = {
1227030,
},
["Podium de victoire"] = {
1227063,
},
["Méchante boulette épicée"] = {
1227066,
},
["Tyrannotort"] = {
1227076,
},
["Add Decor 721 To Storage"] = {
1227129,
},
["Add Decor 722 To Storage"] = {
1227130,
},
["Add Decor 723 To Storage"] = {
1227131,
},
["Add Decor 724 To Storage"] = {
1227132,
},
["Add Decor 725 To Storage"] = {
1227133,
},
["Leurre du Vide"] = {
1227158,
},
["Récupérer un chandelier en fer forgé"] = {
1227187,
},
["Héraut de Sa’bak"] = {
1227192,
},
["Rune supérieure des étoiles infinies"] = {
1227206,
},
["Béni de Sa’bak"] = {
1227251,
},
["Rune supérieure de blessure hémorragique"] = {
1227288,
},
["Rune supérieure de l’appendice dénaturé"] = {
1227294,
},
["Rune supérieure du rituel du Vide"] = {
1227311,
},
["Bannière de la Radiance de la Flamme"] = {
1227383,
},
["Invocation d’orphelin de Khaz Algar"] = {
1227498,
},
["Tentacule douteux"] = {
1227612,
},
["Add Decor 744 To Storage"] = {
1227716,
},
["Reforger le masque de Némésis"] = {
1227781,
},
["Récupérer une chope en bois"] = {
1227826,
},
["Récupérer un plateau de fromages et mines de Dornic"] = {
1227834,
},
["Récupérer un tome de nihilisme du Crépuscule ouvert"] = {
1227842,
},
["Récupérer un tome de nihilisme du Crépuscule"] = {
1227844,
},
["Récupérer une causeuse éclairée de l’Incontinental"] = {
1227997,
},
["Récupérer un canapé éclairé de l’Incontinental"] = {
1227998,
},
["Cor de guerre runique"] = {
1228128,
},
["Cloche antique de tintement perpétuel"] = {
1228183,
},
["Cloche maudite de tintement incessant"] = {
1228200,
},
["Ensemble : costume de porte-esprit"] = {
1228299,
},
["Ensemble : costume de psychopompe"] = {
1228320,
},
["Ensemble : costume à rune d’esprit"] = {
1228323,
},
["Ensemble : costume à rune d’âme"] = {
1228326,
},
["Arsenal : collection touchée par les esprits"] = {
1228332,
},
["Arsenal : collection touchée par les âmes"] = {
1228334,
},
["Fibre énergisante pure"] = {
1228338,
},
["Fibre précise pure"] = {
1228342,
},
["Fibre adroite pure"] = {
1228343,
},
["Fibre chronomatique pure"] = {
1228344,
},
["Lynx marqué par le Vide"] = {
1228865,
},
["Doublure en soie du feu solaire"] = {
1228960,
1241711,
},
["Doublure en tisse-arcane"] = {
1228961,
1283697,
},
["Cotte d’alchimie d’élégant artisanat"] = {
1228962,
},
["Toque d’élégant artisanat"] = {
1228963,
},
["Chapeau d’enchantement d’élégant artisanat"] = {
1228964,
},
["Chapeau de pêche d’élégant artisanat"] = {
1228965,
},
["Chapeau d’herboristerie d’élégant artisanat"] = {
1228966,
},
["Robe de couture d’élégant artisanat"] = {
1228967,
},
["Fil ensorcelé de soie du feu solaire"] = {
1228974,
1229437,
1229442,
},
["Fil ensorcelé de tisse-arcane"] = {
1228975,
1229453,
1229454,
},
["Fil ensorcelé de lin éclatant"] = {
1229456,
1229457,
},
["Écharpe du feu solaire"] = {
1228987,
1241503,
},
["Corde en tisse-arcane"] = {
1228988,
1241529,
},
["Poignets de compétition thalassienne en tissu"] = {
1228989,
},
["Cape de compétition thalassienne en tissu"] = {
1228990,
},
["Gants de compétition thalassienne en tissu"] = {
1228991,
},
["Chaperon de compétition thalassienne en tissu"] = {
1228992,
},
["Jambières de compétition thalassienne en tissu"] = {
1228993,
},
["Écharpe de compétition thalassienne en tissu"] = {
1228994,
},
["Protège-épaules de compétition thalassienne en tissu"] = {
1228995,
},
["Bottines de compétition thalassienne en tissu"] = {
1228996,
},
["Tunique de compétition thalassienne en tissu"] = {
1228997,
},
["Rideaux de Lune-d’Argent"] = {
1229000,
},
["Tapis moelleux de Telogrus"] = {
1229001,
},
["Coussin de salon luxueux de Lune-d’Argent"] = {
1229002,
},
["Lit moelleux de Lune-d’Argent"] = {
1229003,
},
["Récupérer un tapis rond réprouvé"] = {
1229067,
},
["Gangroptère gardesang"] = {
1229264,
},
["Gangroptère de chasse-sang"] = {
1229276,
},
["Gangroptère ressuscité"] = {
1229278,
},
["Gangroptère de peste-cendre"] = {
1229283,
},
["Gangroptère oublié"] = {
1229286,
},
["Gangroptère abject"] = {
1229288,
},
["Messagère lynx"] = {
1229295,
},
["Krik"] = {
1229381,
},
["Krok"] = {
1229382,
},
["Épée de compétition thalassienne"] = {
1229630,
},
["Estramaçon de compétition thalassienne"] = {
1229631,
},
["Brochette de compétition thalassienne"] = {
1229632,
},
["Hansart de compétition thalassienne"] = {
1229633,
},
["Rempart de compétition thalassienne"] = {
1229634,
},
["Maxime de compétition thalassienne"] = {
1229635,
},
["Couteau de compétition thalassienne"] = {
1229636,
},
["Pioche de compétition thalassienne"] = {
1229637,
},
["Garde-bras de compétition thalassienne en plaques"] = {
1229638,
},
["Sangle de compétition thalassienne en plaques"] = {
1229639,
},
["Espauliers de compétition thalassienne en plaques"] = {
1229640,
},
["Heaume de compétition thalassienne en plaques"] = {
1229641,
},
["Gantelets de compétition thalassienne en plaques"] = {
1229642,
},
["Solerets de compétition thalassienne en plaques"] = {
1229643,
},
["Grèves de compétition thalassienne en plaques"] = {
1229644,
},
["Cuirasse de compétition thalassienne en plaques"] = {
1229645,
},
["Adieux de magistère"] = {
1229647,
},
["Lame de guerre de chevalier de sang"] = {
1229648,
},
["Griffe forgeflore"] = {
1229649,
},
["Couteau rituel de magistère"] = {
1229650,
},
["Épée de mana de magistère"] = {
1229651,
},
["Miséricorde de chevalier de sang"] = {
1229652,
},
["Impulsion de chevalier de sang"] = {
1229653,
},
["Fendoir de magistère"] = {
1229654,
},
["Bardiche forgeflore"] = {
1229655,
},
["Roue en flamme-du-Vide"] = {
1229679,
},
["Selle de cyclomort en cuir de sanglier"] = {
1229680,
},
["Fourche de fauchecrâne"] = {
1229682,
},
["Cristal de Vide vibrant"] = {
1229690,
},
["Moteur quatre cylindres en ligne forgé par le Vide"] = {
1229691,
},
["Système d’échappement du cyclomort"] = {
1229702,
},
["Lunettes de compétition thalassienne en tissu"] = {
1229908,
},
["Binocles de compétition thalassienne en cuir"] = {
1229909,
},
["Visière de compétition thalassienne en mailles"] = {
1229910,
},
["Garde-tête de compétition thalassienne en plaques"] = {
1229911,
},
["Crispins de compétition thalassienne en tissu"] = {
1229912,
},
["Poignets de compétition thalassienne en cuir"] = {
1229913,
},
["Liens de compétition thalassienne en mailles"] = {
1229914,
},
["Manchettes de compétition thalassienne en plaques"] = {
1229915,
},
["Porte-clés porte-bonheur"] = {
1246298,
1246299,
},
["Amorces de cheville cinétiques"] = {
1246302,
1246308,
},
["0U4F, chiot désinvolte"] = {
1259648,
},
["B1P, brûleur d’âmes"] = {
1246309,
},
["Lien spirituel d’urgence"] = {
1259644,
1259646,
},
["Missive thalassienne d’adresse"] = {
1230043,
},
["Missive thalassienne de perception"] = {
1230044,
},
["Missive thalassienne de finesse"] = {
1230045,
},
["Missive thalassienne de vitesse d’artisanat"] = {
1230046,
},
["Missive thalassienne de fabrication multiple"] = {
1230047,
},
["Missive thalassienne d’ingéniosité"] = {
1230048,
},
["Missive thalassienne d’inventivité"] = {
1230049,
},
["Rune de Vantus : radiance"] = {
1276340,
1276471,
},
["Contrat : la cour de Lune-d’Argent"] = {
1230051,
1241690,
1241691,
},
["Contrat : tribu des Amani"] = {
1230052,
1241981,
1241984,
},
["Contrat : les Hara’ti"] = {
1230053,
1241982,
1241985,
},
["Contrat : la Singularité"] = {
1230054,
1241983,
1241986,
},
["Lampe de compétition thalassienne"] = {
1230064,
},
["Bâton de compétition thalassienne"] = {
1230065,
},
["Pilier de compétition thalassienne"] = {
1230066,
},
["Emblème de compétition thalassienne"] = {
1230067,
},
["Insigne d’empressement de compétition thalassienne"] = {
1230068,
},
["Médaillon de compétition thalassienne"] = {
1230069,
},
["Mesure de victoire : ferraillissime"] = {
1230131,
},
["Mesure de victoire : plus longue séquence de survie"] = {
1230133,
},
["Mesure de victoire : plus long temps sous les projecteurs"] = {
1230134,
},
["Mesure de victoire : plus longue distance en mètres parcourue"] = {
1230135,
},
["Mesure de victoire : ferraille"] = {
1230136,
},
["Mesure de victoire : longueur de la séquence de survie actuelle"] = {
1230138,
},
["Mesure de victoire : temps sous les projecteurs"] = {
1230139,
},
["Mesure de victoire : distance en mètres parcourue au dernier match"] = {
1230140,
},
["Fers d’âme d’observation"] = {
1230281,
1230285,
1231065,
},
["Diamant des Chants éternels de puissance"] = {
1230470,
},
["Diamant des Chants éternels tellurique"] = {
1230471,
},
["Diamant des Chants éternels stoïque"] = {
1230472,
},
["Diamant des Chants éternels indéchiffrable"] = {
1230473,
},
["Iris de focalisation prismatique"] = {
1230477,
1251906,
},
["Cartouchière de gemmes de stabilisation"] = {
1230478,
1251905,
},
["Bague d’adoration de Loa"] = {
1230479,
1251904,
},
["Chevalière de bénédictions d’Azeroth"] = {
1230487,
1251902,
},
["Torque de phénix thalassien"] = {
1230488,
1251815,
},
["Cristal d’enchantement sin’dorei"] = {
1230495,
},
["Lunettes de joaillerie sin’dorei"] = {
1230496,
},
["Loupe pour droitier améliorée"] = {
1230497,
},
["Lunettes de scribe sin’dorei"] = {
1230498,
},
["Calice de monologue"] = {
1235258,
},
["Héliotrope déterminé"] = {
1230500,
},
["Héliotrope cognitif"] = {
1230501,
},
["Héliotrope endurant"] = {
1230502,
},
["Chevalière de compétition thalassienne"] = {
1230503,
},
["Amulette de compétition thalassienne"] = {
1230504,
},
["Mordille"] = {
1230550,
},
["Paquet d’écus runiques éthériens"] = {
1230660,
},
["Sacoche d’écus gravés éthériens"] = {
1230662,
},
["Bourse d’écus abîmés éthériens"] = {
1230663,
},
["Glorieux amas d’écus dorés éthériens"] = {
1230665,
},
["Paquet festif d’écus runiques éthériens"] = {
1230667,
},
["Sacoche triomphale d’écus gravés éthériens"] = {
1230668,
},
["Add [DNT] Test Standing Lamp to storage"] = {
1230677,
},
["Add [DNT] Test Folk Plain Door to storage"] = {
1230678,
},
["Add [DNT] Test Rugged Fireplace to storage"] = {
1230679,
},
["Add [DNT] Test Folk Small Chandelier to storage"] = {
1230680,
},
["Add [DNT] Test Folk Large Chandelier to storage"] = {
1230681,
},
["Pied-léger de l’Allée du meurtre"] = {
1230766,
1237362,
},
["Palissade de chevalier-commandant"] = {
1230767,
1237608,
},
["Hameçon de l’Allée du meurtre"] = {
1230768,
1250529,
},
["Marteau de forge de forge-soleil"] = {
1230769,
},
["Préservation de la Lumière"] = {
1235568,
},
["Potion de témérité"] = {
1230859,
1236994,
},
["Breuvage d’abandon effréné"] = {
1236998,
},
["Potion de rêves dévorés"] = {
1239479,
},
["Potion de fanatisme"] = {
1238443,
},
["Extrait amani"] = {
1230864,
1263074,
},
["Potion de mana lumimprégné"] = {
1236648,
},
["Potion de soins de Lune-d’Argent"] = {
1234768,
},
["Potentiel de la Lumière"] = {
1236616,
},
["Flasque de finesse haranir"] = {
1236767,
},
["Flasque d’inventivité haranir"] = {
1239755,
},
["Flasque de perception haranir"] = {
1230873,
1236763,
},
["Flacon de résistance thalassienne"] = {
1235057,
},
["Flacon des Magistères"] = {
1235108,
},
["Flacon des Chevaliers de sang"] = {
1235110,
},
["Flacon du Soleil brisé"] = {
1235111,
},
["Flacon vicieux d’honneur thalassien"] = {
1230883,
1239355,
},
["Pierre d’alchimiste de magistère"] = {
1280591,
},
["Récupérer un tonneau d’Élodor"] = {
1230952,
},
["Récupérer une caisse argusséenne"] = {
1230953,
},
["Récupérer un tapis rectangulaire de Lordaeron"] = {
1230972,
},
["Récupérer un brasero réprouvé à pointes"] = {
1230976,
},
["Récupérer un grand brasero réprouvé à pointes"] = {
1230977,
},
["Donne un jouet sculpté à la main"] = {
1231045,
},
["Appât à dévoreur d’étoile vrillé"] = {
1231090,
},
["Batterie k’areshi épuisée"] = {
1231099,
1231107,
},
["Patte-Vive"] = {
1231110,
},
["Linceul de voile de mana"] = {
1231217,
},
["Protection de voile de mana"] = {
1231220,
},
["Appareil photo P.R.O.F.I.L. acquis"] = {
1231357,
},
["Récupérer un siège rembourré élégant"] = {
1231527,
1261851,
},
["Récupérer un repose-pieds rembourré élégant"] = {
1231528,
},
["Récupérer une penderie en bois élégante"] = {
1231531,
},
["Récupérer une petite table d’appoint élégante"] = {
1231532,
},
["Récupérer un râtelier d’armes ouvragé"] = {
1231533,
},
["Récupérer un tonneau elfe élégant"] = {
1231534,
},
["Récupérer une caisse elfe en bois ouverte"] = {
1231536,
},
["[DNT] [AUTOGEN] Collect Open Elegant Elven Barrel - DO NOT USE - duplicate"] = {
1231537,
},
["Admirez !"] = {
1269949,
},
["Jardin de sable miniature reshi"] = {
1231665,
},
["Ensemble : houppelandes de parle-runes"] = {
1231729,
},
["Ensemble : cafetan né-des-tempêtes"] = {
1231730,
},
["Ensemble : pèlerines de chasse à la Légion"] = {
1231731,
},
["Ensemble : capes du combattant perdu"] = {
1231732,
},
["Ensemble : capes du gladiateur perdu"] = {
1231733,
},
["Ensemble : voiles d’Azj’Aqir"] = {
1231734,
},
["Ensemble : drapés en fourrure druidique"] = {
1231735,
},
["Ensemble : voiles des wyrms funestes perdus"] = {
1231736,
},
["Ensemble : capes de bagarre gangrenée"] = {
1231737,
},
["Ensemble : capes du gladiateur peau-de-fer"] = {
1231738,
},
["Ensemble : capes de savoir soyeux"] = {
1231739,
},
["Ensemble : capes d’élite de Dalaran en soie"] = {
1231740,
},
["Ensemble : drapés de la nuit dévorante"] = {
1231741,
},
["Ensemble : drapés de parure érédars"] = {
1231742,
},
["Ensemble : capes plaie-des-démons argusséennes"] = {
1231743,
},
["Ensemble : capes de la garde antoréenne"] = {
1231744,
},
["Ensemble : pèlerines de bataille érédar"] = {
1231745,
},
["Ensemble : capes des monts verdoyants"] = {
1231746,
},
["Cristal-clé fragmenté"] = {
1231856,
},
["Récupérer un tapis d’entrée de Hurlevent"] = {
1231895,
},
["Arsenal : ensemble d’armes de gardes de Hurlevent pour enfant"] = {
1231936,
},
["Arsenal : ensemble d’armes de gardes d’Orgrimmar pour enfant"] = {
1231938,
},
["Xy’bucha détaché"] = {
1231999,
},
["Ruban préféré de Croqueder"] = {
1232024,
},
["Costume de préparation au grain"] = {
1232072,
},
["Costume de brume ceinte"] = {
1232075,
},
["Costume des jours de pluie"] = {
1232081,
},
["Costume imperméable"] = {
1232085,
},
["Spallières du premier Satyre"] = {
1232194,
},
["Importations ombréchange"] = {
1232229,
},
["Représailles temporelles"] = {
1234418,
1234419,
1234420,
1234421,
},
["Ensemble : tenue de sport de minuit"] = {
1232362,
},
["Ensemble : tenue de sport azur"] = {
1232368,
},
["Ensemble : tenue de sport sépia"] = {
1232370,
},
["Ensemble : tenue de sport herbeuse"] = {
1232371,
},
["Ensemble : tenue de sport nuageuse"] = {
1232372,
},
["Ensemble : tenue de sport profonde"] = {
1232373,
},
["Ensemble : tenue de sport de camouflage"] = {
1232374,
},
["Ensemble : tenue de sport brique"] = {
1232375,
},
["Ensemble : tenue de sport vive"] = {
1232439,
},
["Ensemble : tenue de sport délavée"] = {
1232440,
},
["Ensemble : tenue de sport carotte"] = {
1232441,
},
["Ensemble : tenue de sport rose"] = {
1232443,
},
["Ensemble : tenue de sport prune"] = {
1232444,
},
["Ensemble : tenue de sport cramoisie"] = {
1232445,
},
["Ensemble : tenue de sport pourpre"] = {
1232446,
},
["Ensemble : tenue de sport aquatique"] = {
1232447,
},
["Ensemble : tenue de sport neigeuse"] = {
1232448,
},
["Ensemble : tenue de sport ensoleillée"] = {
1232449,
},
["Souvenir d’époque"] = {
1232494,
1232497,
1232499,
1232502,
1232504,
1233308,
1233309,
1233310,
1233311,
1233312,
1233313,
1233314,
1233315,
1233316,
1233317,
1233318,
1233322,
1233323,
1233324,
1233325,
1233326,
1233327,
1233328,
1233329,
1233330,
1233331,
1233332,
1233333,
1233334,
1233335,
1233336,
1233337,
},
["Placement de montgolfière du festival"] = {
1232535,
},
["Esquif de la mer azur"] = {
1232666,
},
["Soie vivante de Rou’ethar"] = {
1232719,
1232721,
},
["Ordre du roi-nexus"] = {
1232776,
},
["Forge rituelle d’Araz"] = {
1232797,
1232802,
},
["[DNT] Loot Bronze Simulacrum"] = {
1232939,
},
["Purification de bataillon"] = {
1232960,
1232961,
},
["Transport d’écrous et boulons"] = {
1233115,
},
["Source entropique"] = {
1233132,
},
["Cuve racinaire"] = {
1233133,
},
["Encensoir fume-soleil"] = {
1233135,
},
["Pierre de faille"] = {
1233136,
},
["Conservateurs haranir"] = {
1233137,
},
["Fontaine en flèche de Lune-d’Argent"] = {
1233138,
},
["Pennon de légende astral"] = {
1233142,
},
["Rune supérieure de dévastation du Crépuscule"] = {
1233223,
},
["Dispositif d’Informations Sécurisé de Qualité Universelle et Éprouvée"] = {
1233262,
1233515,
1236137,
1236138,
},
["Rune inférieure du Vide résonnant"] = {
1233355,
},
["Rune inférieure des étoiles infinies"] = {
1233375,
},
["Noyau arcanique d’éradication"] = {
1233384,
},
["Rune inférieure de blessure hémorragique"] = {
1233385,
},
["Rune inférieure de l’appendice dénaturé"] = {
1233392,
},
["Rune inférieure du rituel du Vide"] = {
1233394,
},
["K’arroc ombreux"] = {
1233511,
},
["Vol-au-vent k’arroc"] = {
1233516,
},
["K’arroc lavande"] = {
1233518,
},
["Création d’équipement essentiel"] = {
1233528,
},
["Le Geleur d’Ossements"] = {
1233542,
},
["Rampant du Vide rubis"] = {
1233546,
},
["Rampant du Vide acide"] = {
1233547,
},
["Prisme néantin inflexible"] = {
1233553,
1233556,
},
["Barry le Bleu"] = {
1233559,
},
["Ardospine curieuse"] = {
1233561,
},
["Arc éthérien phasé"] = {
1235082,
},
["Porte d’éther liée au mana"] = {
1234526,
},
["[DNT] Equip Artifact"] = {
1233913,
},
["[DNT] Remix Artifact Weapon"] = {
1233922,
},
["Cascade cramoisie de Lana’thel"] = {
1233925,
},
["Récupérer un tapis de Loch Modan en peau d’ours"] = {
1234094,
},
["Récupérer un banc robuste en bois"] = {
1234097,
},
["Levée d’illusion"] = {
1248257,
},
["[DNT] Artifact Weapon"] = {
1263415,
},
["Robustesse de Haut-Roc"] = {
1234286,
1234433,
1234434,
1234435,
},
["Faucon-dragon aile du Vide"] = {
1234303,
},
["Faucon-dragon aile de Lumière"] = {
1234305,
},
["Cicatrices singulières"] = {
1234358,
1234359,
1234360,
1234361,
},
["Toucher de malveillance"] = {
1234363,
1234364,
1234365,
1234366,
},
["Mrrmgmrl Grmmlmglrg"] = {
1234411,
},
["Sortilèges instables"] = {
1234413,
1234414,
1234415,
1234416,
},
["Âmes de la nuée"] = {
1234428,
1234429,
1234430,
1234431,
},
["Dévoreur d’étoiles délié"] = {
1234573,
},
["Soubrespoir"] = {
1234588,
},
["Tristeplumes"] = {
1234591,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Furniture_Bench01.m2 - DUPLICATE do not use"] = {
1234604,
},
["Récupérer un râtelier d’armes ouvragé sur pied"] = {
1234621,
},
["Récupérer une chaise robuste haranir"] = {
1234623,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Furniture_Chair01_SitMedium.m2"] = {
1234624,
},
["Récupérer un tapis de Dazar’alor rouge"] = {
1234634,
},
["[DNT] [AUTOGEN] Add Decor 1171 To Storage"] = {
1234637,
},
["Récupérer une lanterne des Chants éternels ornée de gemmes"] = {
1234639,
},
["Récupérer un tapis de Dazar’alor bleu"] = {
1234646,
},
["Récupérer un râtelier d’armes zandalari"] = {
1234663,
},
["Pylône de défense éthérien"] = {
1238119,
},
["Fragments de cristal de reshii"] = {
1234687,
},
["Lutte des Ren’dorei"] = {
1234710,
},
["Antenne astrale"] = {
1234714,
},
["Rampant du Vide vicieux"] = {
1234820,
1234821,
},
["Ixthal l’Observilleau"] = {
1234822,
},
["Destrier glaçant de la banshee"] = {
1234859,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Structure_Fountain01.m2 - DUPLICATE do not use"] = {
1234882,
},
["Amélioration éthérée"] = {
1234969,
},
["Grrloc grandiose"] = {
1234971,
},
["Noyau du Vide adamantin"] = {
1234996,
},
["Éclats du Vide"] = {
1235136,
},
["1237974"] = {
1235169,
},
["Récupérer un tapis de sol elfe circulaire"] = {
1235196,
},
["Récupérer un tapis de sol elfe rectangulaire"] = {
1235197,
},
["Étreinte de la lieuse d’âmes"] = {
1235218,
1235425,
},
["Filament d’anomalie"] = {
1235221,
1235485,
},
["Marque d’ire incessante"] = {
1235225,
},
["Pack d’aventure surprise de Khaz Algar"] = {
1235243,
},
["Ensemble : costume prophétique de grand maître"] = {
1235265,
},
["Cris d’un ciel oublié"] = {
1235272,
},
["Ensemble : costume de grand maître profond"] = {
1235277,
},
["Ensemble : costume de grand maître royal"] = {
1235280,
},
["Ensemble : costume de grand maître fumé"] = {
1235282,
},
["Récupérer un moulin à eau tauren"] = {
1235288,
},
["Floraison du Verseau"] = {
1235333,
},
["Cachet de la chasse cosmique"] = {
1235360,
},
["Fouet mystique de Naazindhri"] = {
1235387,
},
["Bonhomme de neige en liesse"] = {
1235401,
},
["Grâce de reshii"] = {
1235409,
1254904,
1254905,
1254906,
},
["Récupérer une table rectangulaire de Terremine"] = {
1235431,
},
["Récupérer un bureau chic de tête de cartel"] = {
1235440,
},
["Récupérer un tapis à zhévrures"] = {
1235446,
},
["Récupérer un coffre renforcé en bois"] = {
1235453,
},
["Récupérer un tapis des Pitons-du-Tonnerre"] = {
1235454,
},
["Récupérer un tapis de la cime des Anciens"] = {
1235455,
},
["Récupérer des rideaux de Lune-d’Argent attachés à gauche"] = {
1235456,
},
["Récupérer des rideaux de Lune-d’Argent attachés à droite"] = {
1235457,
},
["Verroterie fleurie"] = {
1235484,
},
["Nucléus omni-dévoreur"] = {
1235500,
},
["Aigle des neiges de Haut-Roc"] = {
1235513,
},
["Récupérer un moulin à vent tauren"] = {
1235521,
},
["Projecteur perfide"] = {
1235557,
1244636,
},
["Ensemble : collection ornée de plumes de l’archimage"] = {
1235693,
},
["Ensemble : collection ornée de plumes du prophète"] = {
1235696,
},
["Récupérer un divan rembourré élégant"] = {
1235725,
},
["Échiquier prophétique de grand maître"] = {
1235756,
},
["Échiquier profond de grand maître"] = {
1235763,
},
["Pylône éthérique"] = {
1235780,
},
["Échiquier royal de grand maître"] = {
1235803,
},
["Échiquier fumé de grand maître"] = {
1235806,
},
["Destrier grotesque de Réprouvé"] = {
1235817,
},
["Destrier de la banshee hurlante"] = {
1235819,
},
["Destrier damné par la foi"] = {
1235820,
},
["[DNT] - Destroy Item & remove auras - Pretzel Bag"] = {
1235863,
1240503,
},
["Mage Spellslinger 11.2 Class Set 2pc"] = {
1235959,
},
["Mage Sunfury 11.2 Class Set 2pc"] = {
1235962,
},
["Mage Frostfire 11.2 Class Set 2pc"] = {
1235963,
},
["Mage Spellslinger 11.2 Class Set 4pc"] = {
1235964,
},
["Mage Sunfury 11.2 Class Set 4pc"] = {
1235965,
},
["Mage Frostfire 11.2 Class Set 4pc"] = {
1235966,
},
["Contrat : l’Entente de K’aresh"] = {
1235985,
1235987,
1235988,
1236170,
},
["Enchantement de plastron – marque de Nalorakk"] = {
1236054,
},
["Enchantement de casque – maléfice de sangsue"] = {
1236055,
},
["Enchantement de casque – maléfice de sangsue renforcé"] = {
1236056,
},
["Enchantement de bottes – dextérité du lynx"] = {
1236057,
},
["Enchantement d’anneau – maîtrise amani"] = {
1236058,
},
["Enchantement d’anneau – yeux de l’aigle"] = {
1236059,
},
["Enchantement d’anneau – maîtrise de Zul’jin"] = {
1236060,
},
["Enchantement d’épaulières – Vol de l’aigle"] = {
1236061,
},
["Enchantement d’épaulières – Rapidité d’Akil’zon"] = {
1236062,
},
["Enchantement d’outil – perception amani"] = {
1236063,
},
["Enchantement d’outil – ingéniosité amani"] = {
1236064,
},
["Enchantement d’arme – force d’Halazzi"] = {
1236065,
},
["Enchantement d’arme – précision de Jan’alai"] = {
1236066,
},
["Enchantement d’arme – rage du berserker"] = {
1236067,
},
["Enchantement de plastron – marque de garde-racines"] = {
1236068,
},
["Enchantement de plastron – marque de l’Âme-monde"] = {
1236069,
},
["Enchantement de casque – bénédiction de vitesse"] = {
1236070,
},
["Enchantement de casque – bénédiction de vitesse renforcée"] = {
1236071,
},
["Enchantement de bottes – racines de Shaladrassil"] = {
1236072,
},
["Enchantement d’anneau – courroux de la nature"] = {
1236073,
},
["Enchantement d’anneau – fureur de la nature"] = {
1236074,
},
["Enchantement d’épaulières – Grâce de la nature"] = {
1236075,
},
["Enchantement d’épaulières – Grâce d’Amirdrassil"] = {
1236076,
},
["Enchantement d’outil – finesse haranir"] = {
1236077,
},
["Enchantement d’outil – fabrication multiple haranir"] = {
1236078,
},
["Enchantement d’arme – berceau d’Âme-monde"] = {
1236079,
},
["Enchantement d’arme – égide d’Âme-monde"] = {
1236080,
},
["Enchantement d’arme – ténacité d’Âme-monde"] = {
1236081,
},
["Enchantement de plastron – marque de magistère"] = {
1236082,
},
["Enchantement de casque – rune d’évitement"] = {
1236083,
},
["Enchantement de casque – rune d’évitement renforcée"] = {
1236084,
},
["Enchantement de bottes – chasse de pérégrin"] = {
1236085,
},
["Enchantement d’anneau – hâte thalassienne"] = {
1236086,
},
["Enchantement d’anneau – polyvalence thalassienne"] = {
1236087,
},
["Enchantement d’anneau – empressement de Lune-d’Argent"] = {
1236088,
},
["Enchantement d’anneau – ténacité de Lune-d’Argent"] = {
1236089,
},
["Enchantement d’épaulières – Récupération thalassienne"] = {
1236090,
},
["Enchantement d’épaulières – Guérison de Lune-d’Argent"] = {
1236091,
},
["Enchantement d’outil – adresse des Sin’dorei"] = {
1236092,
},
["Enchantement d’outil – ingéniosité ren’dorei"] = {
1236093,
},
["Enchantement d’arme – flammes des Sin’dorei"] = {
1236094,
},
["Enchantement d’arme – acuité des Ren’dorei"] = {
1236095,
},
["Enchantement d’arme – maîtrise des arcanes"] = {
1236097,
},
["Parure illusoire – lumière de floraison"] = {
1236098,
1291455,
1291459,
},
["Parure illusoire – étreinte de la nature"] = {
1236099,
1291464,
1291466,
},
["Parure illusoire – touchée par le Vide"] = {
1236100,
1291460,
1291465,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Storage_Rowboat01.m2"] = {
1236248,
},
["Récupérer une table rectangulaire élégante"] = {
1236249,
},
["Death Knight Deathbringer 11.2 Class Set 2pc"] = {
1236253,
},
["Death Knight Deathbringer 11.2 Class Set 4pc"] = {
1236254,
},
["Death Knight San'layn 11.2 Class Set 2pc"] = {
1236259,
},
["Death Knight San'layn 11.2 Class Set 4pc"] = {
1236260,
},
["Serpent sage de Shaohao"] = {
1236262,
},
["Ensemble : costume de contrebande corsandre"] = {
1236309,
},
["Voir la prochaine aventure"] = {
1258142,
},
["Druid Druid of the Claw 11.2 Class Set 4pc"] = {
1236330,
},
["Druid Druid of the Claw 11.2 Class Set 2pc"] = {
1236331,
},
["Druid Elune's Chosen 11.2 Class Set 2pc"] = {
1236332,
},
["Druid Elune's Chosen 11.2 Class Set 4pc"] = {
1236333,
},
["Druid Keeper of the Grove 11.2 Class Set 2pc"] = {
1236334,
},
["Druid Keeper of the Grove 11.2 Class Set 4pc"] = {
1236336,
},
["Druid Wildstalker 11.2 Class Set 2pc"] = {
1236337,
},
["Druid Wildstalker 11.2 Class Set 4pc"] = {
1236338,
},
["Death Knight Rider of the Apocalypse 11.2 Class Set 2pc"] = {
1236355,
},
["Death Knight Rider of the Apocalypse 11.2 Class Set 4pc"] = {
1236356,
},
["Demon Hunter Aldrachi Reaver 11.2 Class Set 2pc"] = {
1236358,
},
["Demon Hunter Aldrachi Reaver 11.2 Class Set 4pc"] = {
1236360,
},
["Demon Hunter Fel-Scarred 11.2 Class Set 2pc"] = {
1236361,
},
["Demon Hunter Fel-Scarred 11.2 Class Set 4pc"] = {
1236362,
},
["Evoker Flameshaper 11.2 Class Set 2pc"] = {
1236364,
},
["Evoker Flameshaper 11.2 Class Set 4pc"] = {
1236365,
},
["Evoker Scalecommander 11.2 Class Set 2pc"] = {
1236366,
},
["Evoker Scalecommander 11.2 Class Set 4pc"] = {
1236367,
},
["Evoker Chronowarden 11.2 Class Set 2pc"] = {
1236368,
},
["Evoker Chronowarden 11.2 Class Set 4pc"] = {
1236369,
},
["Hunter Dark Ranger 11.2 Class Set 2pc"] = {
1236370,
},
["Hunter Dark Ranger 11.2 Class Set 4pc"] = {
1236371,
},
["Hunter Pack Leader 11.2 Class Set 2pc"] = {
1236372,
},
["Hunter Pack Leader 11.2 Class Set 4pc"] = {
1236373,
},
["Hunter Sentinel 11.2 Class Set 2pc"] = {
1236374,
},
["Hunter Sentinel 11.2 Class Set 4pc"] = {
1236375,
},
["Monk Master of Harmony 11.2 Class Set 2pc"] = {
1236377,
},
["Monk Master of Harmony 11.2 Class Set 4pc"] = {
1236378,
},
["Monk Shado-Pan 11.2 Class Set 2pc"] = {
1236379,
},
["Monk Shado-Pan 11.2 Class Set 4pc"] = {
1236380,
},
["Monk Conduit of the Celestials 11.2 Class Set 2pc"] = {
1236381,
},
["Monk Conduit of the Celestials 11.2 Class Set 4pc"] = {
1236382,
},
["Paladin Herald of the Sun 11.2 Class Set 2pc"] = {
1236383,
},
["Paladin Herald of the Sun 11.2 Class Set 4pc"] = {
1236384,
},
["Paladin Lightsmith 11.2 Class Set 2pc"] = {
1236389,
},
["Paladin Lightsmith 11.2 Class Set 4pc"] = {
1236390,
},
["Paladin Templar 11.2 Class Set 2pc"] = {
1236391,
},
["Paladin Templar 11.2 Class Set 4pc"] = {
1236392,
},
["Priest Oracle 11.2 Class Set 2pc"] = {
1236394,
},
["Priest Oracle 11.2 Class Set 4pc"] = {
1236395,
},
["Priest Voidweaver 11.2 Class Set 2pc"] = {
1236396,
},
["Priest Voidweaver 11.2 Class Set 4pc"] = {
1236397,
},
["Priest Archon 11.2 Class Set 2pc"] = {
1236398,
},
["Priest Archon 11.2 Class Set 4pc"] = {
1236399,
},
["Rogue Deathstalker 11.2 Class Set 2pc"] = {
1236400,
},
["Rogue Deathstalker 11.2 Class Set 4pc"] = {
1236401,
},
["Rogue Fatebound 11.2 Class Set 2pc"] = {
1236402,
},
["Rogue Fatebound 11.2 Class Set 4pc"] = {
1236403,
},
["Rogue Trickster 11.2 Class Set 2pc"] = {
1236404,
},
["Rogue Trickster 11.2 Class Set 4pc"] = {
1236405,
},
["Shaman Farseer 11.2 Class Set 2pc"] = {
1236406,
},
["Shaman Farseer 11.2 Class Set 4pc"] = {
1236407,
},
["Shaman Stormbringer 11.2 Class Set 2pc"] = {
1236408,
},
["Shaman Stormbringer 11.2 Class Set 4pc"] = {
1236409,
},
["Shaman Totemic 11.2 Class Set 2pc"] = {
1236410,
},
["Shaman Totemic 11.2 Class Set 4pc"] = {
1236411,
},
["Warlock Hellcaller 11.2 Class Set 2pc"] = {
1236413,
},
["Warlock Hellcaller 11.2 Class Set 4pc"] = {
1236414,
},
["Warlock Soul Harvester 11.2 Class Set 2pc"] = {
1236415,
},
["Warlock Soul Harvester 11.2 Class Set 4pc"] = {
1236416,
},
["Warlock Diabolist 11.2 Class Set 2pc"] = {
1236417,
},
["Warlock Diabolist 11.2 Class Set 4pc"] = {
1236418,
},
["Warrior Colossus 11.2 Class Set 2pc"] = {
1236419,
},
["Warrior Colossus 11.2 Class Set 4pc"] = {
1236420,
},
["Warrior Mountain Thane 11.2 Class Set 2pc"] = {
1236421,
},
["Warrior Mountain Thane 11.2 Class Set 4pc"] = {
1236422,
},
["Warrior Slayer 11.2 Class Set 2pc"] = {
1236423,
},
["Warrior Slayer 11.2 Class Set 4pc"] = {
1236424,
},
["Glamour enjoué : Haranir"] = {
1236464,
},
["Bâtonnet runique en thorium éblouissant"] = {
1236488,
},
["Huile de phénix thalassienne"] = {
1237006,
1237008,
},
["Huile de l’aube"] = {
1237001,
1237002,
},
["Tranchant enchanté de contrebande"] = {
1236493,
1237003,
1237004,
},
["Récupérer une table en amande élégante"] = {
1236505,
},
["Voile de Vide"] = {
1236551,
},
["Potion de régénération de base"] = {
1236590,
},
["Malice magique"] = {
1236603,
},
["RAID-R @ 8UT1N miniature"] = {
1236623,
},
["Relique de libération"] = {
1236645,
},
["Ensemble : costume de contrebande de la Voile sanglante"] = {
1236651,
},
["Ensemble : collection glaçante de la banshee"] = {
1236660,
},
["Ensemble : collection grotesque de Réprouvé"] = {
1236661,
},
["Ensemble : collection de la banshee hurlante"] = {
1236662,
},
["Ensemble : habits damnés par la foi"] = {
1236663,
},
["Ensemble : costume de pêche eau-plate"] = {
1236676,
},
["Noyau renforcé"] = {
1272071,
},
["Ensemble : atours marins de la flotte dorée"] = {
1236826,
},
["Carte mémoire du Dispositif d’Informations Sécurisé de Qualité Universelle et Éprouvée"] = {
1236836,
},
["Récupérer une clôture orque"] = {
1236854,
},
["Récupérer une table d’architecte de Mur-de-Givre"] = {
1236855,
},
["Récupérer une table de planification de seigneur de guerre orc"] = {
1236856,
},
["Récupérer un établi chanteguerre"] = {
1236857,
},
["Récupérer un tonneau ficelé orc"] = {
1236858,
},
["Récupérer un tonneau de vin"] = {
1236859,
},
["Récupérer une caisse de transport en bois"] = {
1236860,
},
["Récupérer des coursiers miniatures de jeune"] = {
1236861,
},
["Récupérer un tabouret d’abattage orc"] = {
1236862,
},
["Récupérer un tabouret ficelé loup-de-givre"] = {
1236863,
},
["Récupérer un lit de camp orc"] = {
1236864,
},
["Récupérer un seau de travail de péon"] = {
1236865,
},
["Récupérer une plaque de cuisine de Zuldazar"] = {
1236866,
},
["Récupérer une étagère murale zandalari"] = {
1236867,
},
["Ensemble : tenue de marchand du Zocalo"] = {
1236868,
},
["Rune de Vantus : manaforge Oméga"] = {
1236886,
1236887,
1236888,
1236908,
},
["Jeune faucon-pérégrin"] = {
1236986,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Crafting_Workbench01.m2"] = {
1237018,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Crafting_GrindingWheel01.m2"] = {
1237019,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Crafting_GrindingWheel02.m2"] = {
1237020,
},
["Récupérer un réceptacle de l’ossuaire hurlant"] = {
1237022,
},
["Récupérer une polter-urne mystique d’Eskrokar"] = {
1237023,
},
["Récupérer une urne amani oubliée"] = {
1237024,
},
["Collecter une urne rituelle amani cassée"] = {
1237025,
},
["Récupérer une urne trolle purifiée"] = {
1237028,
},
["Collecter une urne funéraire amani fissurée"] = {
1237029,
},
["Collecter une urne rituelle amani abîmée"] = {
1237030,
},
["Collecter une urne rituelle amani brisée"] = {
1237031,
},
["Lier la clé mythique au donjon écodôme Al’dani"] = {
1237145,
},
["Ajouter l’affixe Sables du temps à la clé mythique"] = {
1237331,
},
["Renardeau k’areshi – orange"] = {
1237372,
},
["Caudépine viride"] = {
1237377,
},
["Caudépine batailleur"] = {
1237379,
},
["Déflecteurs de vadrouille dans l’allée"] = {
1237486,
},
["Couverture de vadrouille dans l’allée"] = {
1237487,
},
["Poignes véloces de vadrouille dans l’allée"] = {
1237488,
},
["Brin sort-tramé"] = {
1237489,
},
["Bottes de compétition thalassienne en cuir"] = {
1237490,
},
["Plastron de compétition thalassienne en cuir"] = {
1237491,
},
["Gants de compétition thalassienne en cuir"] = {
1237492,
},
["Masque de compétition thalassienne en cuir"] = {
1237493,
},
["Chausses de compétition thalassienne en cuir"] = {
1237494,
},
["Protège-épaules de compétition thalassienne en cuir"] = {
1237495,
},
["Ceinture de compétition thalassienne en cuir"] = {
1237496,
},
["Bandelettes de compétition thalassienne en cuir"] = {
1237497,
},
["Protège-pied de l’Arbre-Monde"] = {
1237498,
},
["Poignes du général des forestiers"] = {
1237515,
},
["Poignets de lance-hache"] = {
1237516,
},
["Plaque de fût de soigne-monde"] = {
1237517,
},
["Chaussons racinaires de soigne-monde"] = {
1237518,
},
["Fermoir d’écorce de soigne-monde"] = {
1237519,
},
["Tunique de compétition thalassienne en anneaux"] = {
1237520,
},
["Croquenots de compétition thalassienne en anneaux"] = {
1237521,
},
["Poignes de compétition thalassienne en anneaux"] = {
1237522,
},
["Capuche de compétition thalassienne en anneaux"] = {
1237523,
},
["Jambières de compétition thalassienne en anneaux"] = {
1237524,
},
["Épaulettes de compétition thalassienne en anneaux"] = {
1237525,
},
["Ceinturon de compétition thalassienne en anneaux"] = {
1237526,
},
["Crispins de compétition thalassienne en anneaux"] = {
1237527,
},
["Gilet de reconnaissance en écailles"] = {
1237528,
},
["Renfort d’armure de chasse en forêt"] = {
1237544,
},
["Tambours touchés par le Vide"] = {
1243972,
},
["Chapeau d’alchimiste sin’dorei"] = {
1237549,
},
["Chapeau de mélange d’alchimie thalassien"] = {
1237550,
},
["Tablier de maître-forge sin’dorei"] = {
1237552,
},
["Tenue de parade de tord-le-fer thalassienne"] = {
1237553,
},
["Gants d’ingénierie sin’dorei"] = {
1237555,
},
["Gantelets de maître-ferrailleur thalassiens"] = {
1237556,
},
["Sac à dos d’herboriste sin’dorei"] = {
1237558,
},
["Berceau de soigne-plantes thalassien"] = {
1237559,
},
["Tablier de joaillerie sin’dorei"] = {
1237561,
},
["Grand tablier de façonne-gemmes thalassien"] = {
1237562,
},
["Blouse de maroquinerie sin’dorei"] = {
1237564,
},
["Tenue de parade de peausserie thalassienne"] = {
1237565,
},
["Sac de chasse sin’dorei"] = {
1237567,
},
["Sac à ouvrage de cherche-nature thalassien"] = {
1237568,
},
["Bassinet de chasse des Chants éternels"] = {
1237570,
},
["Coiffe de marche de cherche-nature thalassienne"] = {
1237571,
},
["Amulette de pango bénie"] = {
1237577,
1259060,
},
["Lien de spore primordial"] = {
1237578,
1244276,
},
["Bande dévorante"] = {
1244238,
},
["Victoire éthérique"] = {
1237584,
},
["Sabre-de-nuit sélénite"] = {
1237631,
},
["Récupérer un râtelier mural robuste"] = {
1237678,
},
["Récupérer un foyer robuste"] = {
1237679,
},
["Récupérer un tabouret robuste"] = {
1237680,
},
["Récupérer un chandelier en chaîne de fer"] = {
1237681,
},
["Récupérer une porte renforcée de fer"] = {
1237682,
},
["Récupérer un belvédère à défenses"] = {
1237683,
},
["Récupérer un foyer sacrenuit"] = {
1237684,
},
["Collect [DNT] Small String of Schmancy Goblin Lights - DO NOT USE - duplicate"] = {
1237692,
},
["Récupérer un cadran solaire de Lune-d’Argent"] = {
1237693,
},
["Crin-féroce d’ivoire"] = {
1237703,
},
["Bague de l’âme brisée"] = {
1237777,
},
["Récupérer une table à dessin de calligraphie orque"] = {
1237782,
},
["Récupérer une petite assise de Suramar violette"] = {
1237783,
},
["Récupérer un tapis circulaire gilnéen"] = {
1237784,
},
["Récupérer un coussin de peintre de Lune-d’Argent"] = {
1237785,
},
["Récupérer une petite assise de Lune-d’Argent"] = {
1237786,
},
["Récupérer une assise de Lune-d’Argent triangulaire"] = {
1237788,
},
["Récupérer une assise de Lune-d’Argent circulaire"] = {
1237789,
},
["Récupérer un traversin de Lune-d’Argent"] = {
1237790,
},
["Récupérer des rideaux maintenus sur la gauche en cuir"] = {
1237791,
},
["Récupérer des rideaux fermés en cuir"] = {
1237792,
},
["Récupérer un cache-sommier en cuir"] = {
1237793,
},
["Récupérer des rideaux folkloriques maintenus ouverts"] = {
1237794,
},
["Récupérer des rideaux folkloriques fermés"] = {
1237795,
},
["Récupérer un cache-sommier folklorique durable"] = {
1237796,
},
["Récupérer un banc de repos en bois"] = {
1237797,
},
["Récupérer une fontaine imprégnée de Lumière"] = {
1237798,
},
["Récupérer une minuscule guirlande lumineuse gobeline chic"] = {
1237799,
},
["Récupérer une petite guirlande lumineuse gobeline chic"] = {
1237800,
},
["Récupérer une guirlande lumineuse gobeline chic affaissée"] = {
1237801,
},
["Récupérer une très longue guirlande lumineuse gobeline chic"] = {
1237802,
},
["Récupérer une longue guirlande lumineuse gobeline chic"] = {
1237803,
},
["Récupérer une assise de Suramar turquoise"] = {
1237809,
},
["Récupérer une assise de Suramar violette"] = {
1237810,
},
["Récupérer une petite assise de Suramar rouge"] = {
1237811,
},
["Récupérer un chariot de colportage de Surwich"] = {
1237895,
},
["Récupérer un oreiller de fidèle de Sephraliss"] = {
1237896,
},
["Récupérer un oreiller de cou sephrak"] = {
1237897,
},
["Récupérer une table elfe circulaire"] = {
1237898,
},
["Récupérer un drapé mural élégant"] = {
1237899,
},
["Récupérer une fenêtre florale elfe"] = {
1237900,
},
["Récupérer une table majestueuse en bois clair"] = {
1237901,
},
["Brannmorphoseur éthérique"] = {
1237944,
},
["Ensemble : tenue de parade de Braisevent"] = {
1237957,
},
["Ensemble : armure de traque temporelle"] = {
1237958,
},
["Ensemble : armure de la Lieuse-de-Vie"] = {
1237959,
},
["Ensemble : armure de Forteramure"] = {
1237960,
},
["Ensemble : armure de tourment"] = {
1237961,
},
["Ensemble : armure forge-sinistre"] = {
1237962,
},
["Ensemble : tenue de combat à lames de bourreau"] = {
1237966,
},
["Ensemble : grande tenue des flammes infernales"] = {
1237967,
},
["Ensemble : armure du fouet de flammes"] = {
1237968,
},
["Ensemble : armure de tuerie d’ombres"] = {
1237969,
},
["Ensemble : habits de radiance incendiaire"] = {
1237970,
},
["Ensemble : armure de la vindicte du sang"] = {
1237972,
},
["Ensemble : tenue de combat au toucher mortel"] = {
1237973,
},
["[DNT] [AUTOGEN] Collect 12PH_NightElf_INE01_Partition_Pillar.wmo - DO NOT USE - duplicate"] = {
1237995,
},
["[DNT] [AUTOGEN] Collect 12PH_NightElf_INE01_Partition_W_S.wmo - DO NOT USE - duplicate"] = {
1237996,
},
["[DNT] [AUTOGEN] Collect 12PH_NightElf_INE01_Partition_W_L.wmo - DO NOT USE - duplicate"] = {
1237997,
},
["[DNT] [AUTOGEN] Collect 12PH_NightElf_INE01_Partition_W_L_Arch.wmo - DO NOT USE - duplicate"] = {
1237998,
},
["Collect [DNT] Silvermoon Round Interior Pillar - DO NOT USE - duplicate"] = {
1238004,
},
["Collect [DNT] Silvermoon Interior Wall - DO NOT USE - duplicate"] = {
1238007,
},
["Collect [DNT] Silvermoon Interior Narrow Wall - DO NOT USE - duplicate"] = {
1238008,
},
["Potion de soins revigorante"] = {
1238009,
1238010,
},
["Incandescence de sorcelame"] = {
1238016,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Crafting_Workbench02.m2"] = {
1238059,
},
["Récupérer la tête de la mère des couvées"] = {
1238162,
},
["Évènement de collecte/butin"] = {
1238174,
1238179,
1238184,
1238192,
1238195,
1238196,
1238199,
1238248,
},
["Écho de Xal’atath, lame de l’Empire noir"] = {
1238260,
},
["Jeune horreur de l’effroi"] = {
1238270,
},
["Guetteur impartial"] = {
1238271,
},
["Terreur pénombrale"] = {
1238272,
},
["Rha’Dahr"] = {
1238273,
},
["Observateur, bébé (bleu) (sans icône)"] = {
1238274,
},
["Zieuteur Gaz’kreth Jr."] = {
1238275,
},
["Acarus siphoneur xantheux"] = {
1238282,
},
["Jimmy"] = {
1238283,
},
["Acarus siphoneur cyan"] = {
1238284,
},
["Décaleur vitriolique"] = {
1238328,
},
["Ver cosmique – Bestiole (rouge)"] = {
1238329,
},
["Palek’ti, la Bouche du néant"] = {
1238330,
},
["Décaleur scintillant"] = {
1238331,
},
["Jeune raie cosmique gracieuse"] = {
1238332,
},
["Lumière cosmique"] = {
1238333,
},
["Sao’rhon"] = {
1238334,
},
["Jeune raie cosmique fouineuse"] = {
1238335,
},
["Vole-Crépuscule"] = {
1238336,
},
["Monsieur Longues-Pattes"] = {
1238337,
},
["Heka’Tarnos, semeur de Discorde"] = {
1238338,
},
["Récupérer une bibliothèque de Val’sharah"] = {
1238339,
},
["Récupérer une petite bibliothèque de Val’sharah"] = {
1238340,
},
["Genouillée cuivrée"] = {
1238341,
},
["Récupérer une table de cuisine kaldorei"] = {
1238342,
},
["Récupérer une bassine kaldorei"] = {
1238343,
},
["Récupérer des boissons du Zocalo"] = {
1238345,
},
["Genouillée céruléenne"] = {
1238346,
},
["Récupérer un coussin raccommodé rond"] = {
1238347,
},
["Récupérer un traversin raccommodé"] = {
1238348,
},
["Récupérer une fenêtre en bois cloutée de fer"] = {
1238349,
},
["Récupérer une assise charmante"] = {
1238350,
},
["Récupérer une assise charmante à carreaux"] = {
1238351,
},
["Récupérer un four de Totem-du-Tonnerre"] = {
1238352,
},
["Récupérer un foyer de vieux loup"] = {
1238353,
},
["Récupérer un parchemin enroulé"] = {
1238355,
},
["Récupérer le tableau « Aspects dans les nuages »"] = {
1238364,
},
["Récupérer le tableau « Cascade natale »"] = {
1238371,
},
["Récupérer une petite bibliothèque de Lune-d’Argent"] = {
1238372,
},
["Récupérer une vitrine sin’dorei"] = {
1238374,
1285933,
},
["Récupérer un rayonnage de bibliothèque de Lune-d’Argent"] = {
1238375,
},
["Récupérer un candélabre elfe de sang"] = {
1238377,
},
["Récupérer une chaise de Lune-d’Argent en bois"] = {
1238378,
},
["Récupérer une caisse de stockage du Reliquaire"] = {
1238379,
},
["Récupérer un tapis sin’dorei rectangulaire"] = {
1238380,
},
["Récupérer un tapis sin’dorei long"] = {
1238381,
},
["Récupérer un tapis sin’dorei circulaire"] = {
1238382,
},
["Récupérer une table de Lune-d’Argent circulaire"] = {
1238385,
},
["Récupérer une longue table de Lune-d’Argent"] = {
1238388,
},
["Récupérer une réplique de taupe mécanique sombrefer"] = {
1238389,
},
["Récupérer un arbre du Voile d’hiver"] = {
1238390,
},
["Récupérer une collection de textes sacrés arathis"] = {
1238391,
},
["Récupérer une coupe ornée de joyaux du conseiller"] = {
1238393,
},
["Récupérer de la littérature de Dornogal"] = {
1238394,
},
["Récupérer de la littérature de Taelloch"] = {
1238395,
},
["Récupérer de la littérature de Gundargaz"] = {
1238396,
},
["Récupérer des campanules pourpres sauvages"] = {
1238397,
},
["Récupérer des campanules pourpres élevées"] = {
1238398,
},
["Récupérer des campanules pourpres courbées"] = {
1238399,
},
["Récupérer un plant de laitue algari"] = {
1238400,
},
["Récupérer une roue de la C.H.A.N.C.E. du Gallagio"] = {
1238401,
},
["Récupérer une fusée sans turbopropulsion"] = {
1238402,
},
["[DNT] [AUTOGEN] Collect Relaxing Goblin Beach Chair with Cup Gripper - DO NOT USE - new asset"] = {
1238403,
},
["Récupérer un pouf de Terremine"] = {
1238404,
},
["Récupérer un lit confortable à quatre tubes"] = {
1238405,
},
["Récupérer une bibliothèque de Terremine"] = {
1238406,
},
["Récupérer un flamant rose décoratif « élégant »"] = {
1238407,
},
["Récupérer une cuve rapiécée rouillée"] = {
1238408,
},
["Récupérer un parapluie gobelin renforcé"] = {
1238409,
},
["Récupérer une étagère murale de Terremine"] = {
1238410,
},
["Récupérer un banc boulonné oxydé"] = {
1238411,
},
["Récupérer une chaise de Terremine à ressorts"] = {
1238412,
},
["Récupérer une table ronde de Terremine"] = {
1238413,
},
["Récupérer un tonneau de feu de poubelle"] = {
1238414,
},
["Placer une guirlande lumineuse gobeline chic dans la réserve"] = {
1238415,
},
["Collect [DNT] Spring-Powered Pointer - DO NOT USE - new asset coming"] = {
1238416,
},
["Récupérer une clôture de Terremine"] = {
1238417,
},
["Récupérer un piquet de Terremine"] = {
1238418,
},
["Récupérer un réverbère parfaitement fiable de Terremine"] = {
1238419,
},
["Récupérer un tonneau de stockage couvert de rouille"] = {
1238420,
},
["Récupérer une caisse de stockage couverte de rouille"] = {
1238422,
},
["Récupérer un coffre de stockage à roue dentée"] = {
1238423,
},
["Récupérer une fontaine avec turbopropulsion"] = {
1238424,
},
["Récupérer un étal de marché de Terremine"] = {
1238425,
},
["Récupérer un assortiment de prédateur kaheti"] = {
1238426,
},
["Récupérer un lierre d’angle rampant"] = {
1238427,
},
["Récupérer un petit buisson de buis"] = {
1238428,
},
["Récupérer un petit amas de pavots"] = {
1238429,
},
["Récupérer un candélabre elfe de sang enchanté"] = {
1238430,
},
["Récupérer le tableau « Lisière de Val’sharah »"] = {
1238431,
},
["Récupérer un tome d’intrigue de Lune-d’Argent"] = {
1238432,
},
["Récupérer une boîte en bois ombreforge"] = {
1238433,
},
["Récupérer un panier en osier"] = {
1238434,
},
["Récupérer un panier en osier vide"] = {
1238435,
},
["Récupérer un lit robuste en bois"] = {
1238437,
},
["[DNT] [AUTOGEN] Collect Schmancy Goblin String Lights - DO NOT USE"] = {
1238470,
},
["[DNT] [AUTOGEN] Collect Chair for Testing Decor Limits - do not use"] = {
1238471,
},
["[DNT] [AUTOGEN] Collect Chair - do not use"] = {
1238472,
},
["Récupérer un cercueil robuste en bois"] = {
1238473,
},
["Récupérer un cercueil ouvert en bois"] = {
1238475,
},
["Récupérer un couvercle de cercueil en bois"] = {
1238476,
},
["Récupérer une porte intérieure robuste en bois"] = {
1238477,
},
["Récupérer une fenêtre de Comté-de-l’Or"] = {
1238478,
},
["Récupérer un perchoir de griffon"] = {
1238479,
},
["Récupérer un petit plateau de fruits"] = {
1238480,
},
["Récupérer une grande fontaine en pierre"] = {
1238481,
},
["Récupérer une petite fontaine en pierre"] = {
1238482,
},
["Collect [DNT] Stormwind Interior Pillar - DO NOT USE"] = {
1238483,
},
["Collect [DNT] Stormwind Interior Wall - DO NOT USE"] = {
1238484,
},
["Collect [DNT] Stormwind Interior Doorway - DO NOT USE"] = {
1238485,
},
["Collect [DNT] Stormwind Interior Narrow Wall - DO NOT USE"] = {
1238486,
},
["Récupérer un présentoir de marché vide de Hurlevent"] = {
1238487,
},
["Récupérer un présentoir de vente de haricots de Hurlevent"] = {
1238489,
},
["Récupérer un présentoir de vente de produits de Hurlevent"] = {
1238490,
},
["Récupérer un présentoir de vente d’épices de Hurlevent"] = {
1238491,
},
["Récupérer un cadeau de Gilnéas"] = {
1238492,
},
["Récupérer un mur de bibliothèque caché"] = {
1238493,
},
["Récupérer un laurier charmant"] = {
1238494,
},
["Récupérer une table couverte en bois"] = {
1238496,
},
["Collect [DNT] Sturdy Wooden Table - DO NOT USE"] = {
1238497,
},
["Récupérer une table robuste en bois"] = {
1238498,
},
["Récupérer une bibliothèque robuste en bois"] = {
1238500,
},
["Récupérer une grande bibliothèque robuste en bois"] = {
1238501,
},
["Récupérer une tente robuste de plein air"] = {
1238503,
},
["Récupérer une tente-abri robuste"] = {
1238504,
},
["Récupérer un chariot bâché robuste"] = {
1238505,
},
["Récupérer un chariot ouvert robuste"] = {
1238506,
},
["Récupérer un chariot couvert robuste"] = {
1238507,
},
["Récupérer le tableau « Lever de soleil sur le canyon »"] = {
1238508,
},
["Récupérer une étagère robuste en bois"] = {
1238509,
},
["Récupérer un puits solide"] = {
1238510,
},
["Récupérer une brouette robuste en bois"] = {
1238511,
},
["Collect [DNT] Sturdy Wooden Interior Pillar - DO NOT USE"] = {
1238512,
},
["[DNT] [AUTOGEN] Collect Plain Interior Wall - DO NOT USE"] = {
1238513,
},
["Collect {DNT] Plain Interior Doorway - DO NOT USE"] = {
1238514,
},
["[DNT] [AUTOGEN] Collect Plain Interior Narrow Wall - DO NOT USE"] = {
1238515,
},
["Récupérer un pilier intérieur robuste en bois"] = {
1238516,
},
["Récupérer un mur intérieur simple"] = {
1238517,
},
["Récupérer une porte intérieure simple"] = {
1238519,
},
["Récupérer un mur intérieur étroit simple"] = {
1238520,
},
["Récupérer une penderie de Suramar"] = {
1238521,
},
["Récupérer un bureau sin’dorei studieux"] = {
1238522,
},
["Récupérer un foyer à défenses"] = {
1238523,
},
["[DNT] [AUTOGEN] Collect Orgrimmar Interior Wall - DO NOT USE"] = {
1238524,
},
["Récupérer une toile d’araignée de plafond"] = {
1238525,
},
["Récupérer une toile d’araignée en forme de tente"] = {
1238526,
},
["Récupérer une petite toile d’araignée pendante"] = {
1238527,
},
["Récupérer une grande toile d’araignée pendante"] = {
1238528,
},
["Récupérer une toile d’araignée de pilier"] = {
1238529,
},
["Récupérer un grand tambour de Haut-Roc"] = {
1238530,
},
["Récupérer une clôture taurène en cuir"] = {
1238531,
},
["Récupérer un piquet tauren"] = {
1238532,
},
["Récupérer une marmite de soupe taurène"] = {
1238533,
},
["Récupérer du maïs séché du lais Eau-Pâle"] = {
1238534,
},
["Récupérer une bibliothèque abandonnée"] = {
1238535,
},
["Récupérer une lanterne de navire sombre"] = {
1238539,
},
["Récupérer un tambour rituel zandalari"] = {
1238542,
},
["Récupérer un bougeoir zandalari"] = {
1238543,
},
["Récupérer une lampe-crâne embrasée zandalari"] = {
1238544,
},
["Récupérer une clôture de Zuldazar"] = {
1238545,
},
["Récupérer un piquet de Zuldazar"] = {
1238546,
},
["Récupérer Akunda la Tapisserie"] = {
1238547,
},
["Récupérer une tapisserie zanchuli"] = {
1238548,
},
["[DNT] [AUTOGEN] Collect Partition Doorway (WMO) - DO NOT USE"] = {
1238549,
},
["[DNT] [AUTOGEN] Collect Partition Pillar (WMO) - DO NOT USE"] = {
1238550,
},
["Récupérer un lit de Karabor"] = {
1238551,
},
["Récupérer une bibliothèque draenique"] = {
1238552,
},
["Récupérer une topiaire draenique sphérique"] = {
1238553,
},
["Récupérer un coffre de stockage draenique"] = {
1238556,
},
["Récupérer un lustre en draenéthyste"] = {
1238557,
},
["Récupérer un brasero sombrefer"] = {
1238558,
},
["Récupérer une tente d’exploration sombrefer"] = {
1238559,
},
["Récupérer un plat de personne affamée"] = {
1238560,
},
["Récupérer une tempête de livres de la Tirisgarde"] = {
1238561,
},
["Récupérer un banc orc en bois"] = {
1238562,
},
["Récupérer une marmite de Draenor"] = {
1238563,
},
["Récupérer des lits superposés rochenoires"] = {
1238564,
},
["Récupérer un coffre renforcé rochenoire"] = {
1238565,
},
["Récupérer un bougeoir d’Orgrimmar"] = {
1238566,
},
["Récupérer un emblème de bataille de la Horde"] = {
1238567,
},
["Récupérer un râtelier d’armes rochenoires"] = {
1238568,
},
["Récupérer une arme de forge orque"] = {
1238569,
},
["Récupérer une bibliothèque loup-de-givre"] = {
1238570,
},
["Récupérer un brasero de signal de Durotar"] = {
1238571,
},
["Récupérer un brasero suspendu de Durotar"] = {
1238573,
},
["Récupérer un piquet orc"] = {
1238574,
},
["Récupérer un repose-pieds chanteguerre"] = {
1238575,
},
["Récupérer une table ronde loup-de-givre"] = {
1238576,
},
["Récupérer un fourneau collectif orc"] = {
1238577,
},
["Récupérer une cible de lancer de haches loup-de-givre"] = {
1238578,
},
["Récupérer le tableau « L’archimage déchu »"] = {
1238579,
},
["Récupérer le tableau « La dernière étude »"] = {
1238580,
},
["Récupérer le tableau « Nuit sur le domaine des Joyaux »"] = {
1238582,
},
["Récupérer une chaise à haut dossier elfique ancienne"] = {
1238585,
},
["Récupérer un totem de Haut-Roc"] = {
1238586,
},
["Récupérer un brasero de Totem-du-Tonnerre"] = {
1238587,
},
["Récupérer un canoë taureau-de-pierre"] = {
1238589,
},
["Récupérer un panier du lais Eau-Pâle"] = {
1238590,
},
["Récupérer un petit tambour de Haut-Roc"] = {
1238591,
},
["Collect [DNT] Tauren Hanging Brazier - DO NOT USE - new asset"] = {
1238592,
},
["Récupérer un brasero de brave-guerrier"] = {
1238593,
},
["Récupérer un filet de Courbe-Rive"] = {
1238594,
},
["Récupérer une jarre de Courbe-Rive"] = {
1238595,
},
["Récupérer un coffre de stockage tauren"] = {
1238596,
},
["Récupérer un coffre de stockage de Corne-Céleste"] = {
1238597,
},
["Récupérer un moulin à vent vertical tauren"] = {
1238598,
},
["Récupérer une bannière de la reine banshee"] = {
1238599,
},
["Récupérer un tonneau ficelé de Lordaeron"] = {
1238600,
},
["Récupérer une bonbonne de peste inerte"] = {
1238601,
},
["Récupérer une chaise de Tirisfal en bois"] = {
1238602,
},
["Récupérer une chaise réprouvée à pointes"] = {
1238603,
},
["Récupérer une caisse ficelée de Lordaeron"] = {
1238604,
},
["Récupérer une caisse ficelée de Lordaeron ouverte"] = {
1238605,
},
["Récupérer une lanterne de Lordaeron"] = {
1238606,
},
["Récupérer une lanterne de Lordaeron suspendue"] = {
1238608,
},
["Récupérer une lanterne de chancrefeu"] = {
1238609,
},
["Récupérer une lanterne de chancrefeu suspendue"] = {
1238610,
},
["Récupérer une table réprouvée cloutée"] = {
1238612,
},
["Récupérer une table de planification de guerre réprouvée"] = {
1238613,
},
["Récupérer une table longue réprouvée"] = {
1238614,
},
["Récupérer une grande tente de guerre réprouvée"] = {
1238615,
},
["Récupérer une petite tente de guerre réprouvée"] = {
1238616,
},
["Récupérer un bougeoir de Lordaeron"] = {
1238618,
},
["Récupérer un bougeoir de chancrefeu"] = {
1238619,
},
["Récupérer une torche de Lordaeron"] = {
1238620,
},
["Récupérer une torche de chancrefeu"] = {
1238621,
},
["Récupérer un coffre à pointes de Fossoyeuse"] = {
1238622,
},
["Récupérer un râtelier d’armes à pointes de Lordaeron"] = {
1238624,
},
["Récupérer un plat de homard à la mode de Boralus"] = {
1238625,
},
["Récupérer un lit zandalari doré"] = {
1238627,
},
["Récupérer un banc troll usé"] = {
1238628,
},
["Récupérer une bibliothèque de Gonk"] = {
1238629,
},
["Récupérer un pousse-pousse zandalari"] = {
1238631,
},
["Récupérer un tabouret de Zuldazar"] = {
1238632,
},
["Récupérer une forge de Dazar’alor"] = {
1238633,
},
["Récupérer le gong doré de Bwonsamdi"] = {
1238634,
},
["Collect [DNT] Zuldazar Cook's Griddle - DO NOT USE"] = {
1238635,
1250577,
},
["Récupérer une idole de Rezan, le Loa des rois"] = {
1238637,
},
["Récupérer une idole de Pa’ku, la divinité des vents"] = {
1238639,
},
["Récupérer une tonnelle pliante de Dazar’alor"] = {
1238641,
},
["Récupérer un petit masque de Bwonsamdi, le Loa des tombes"] = {
1238643,
},
["Récupérer un autel doré de Loa"] = {
1238645,
},
["Collect [DNT] Zandalari Wall Shelf - DO NOT USE"] = {
1238646,
},
["Récupérer une table zandalari dorée"] = {
1238647,
},
["Récupérer une tente de Dazar’alor rouge"] = {
1238649,
},
["Récupérer un tome venthyr des péchés non pardonnés"] = {
1238650,
},
["Récupérer un cercueil de Brill"] = {
1238651,
},
["Récupérer un couvercle de cercueil de Brill"] = {
1238652,
},
["Récupérer une clôture de Lordaeron"] = {
1238653,
},
["Récupérer un piquet de Lordaeron"] = {
1238654,
},
["[DNT] [AUTOGEN] Collect Green Book of Runes - DO NOT USE"] = {
1238655,
},
["Récupérer une chaise cloutée en bois"] = {
1238657,
},
["Récupérer une table de cuisson pandarène"] = {
1238658,
},
["Récupérer un mur pandaren en pierre"] = {
1238659,
},
["Récupérer un siège curule pandaren"] = {
1238661,
},
["Récupérer une table pandarène carrée"] = {
1238662,
},
["Récupérer une table pandarène en bois"] = {
1238663,
},
["Récupérer un lit gilnéen en bois"] = {
1238664,
},
["Récupérer un banc gilnéen"] = {
1238665,
},
["Récupérer un chaudron gilnéen"] = {
1238666,
},
["Récupérer un poulailler worgen"] = {
1238667,
},
["[DNT] [AUTOGEN] Collect Gilnean Problem Solver - Do Not Use - Updated Asset Available"] = {
1238668,
},
["Récupérer un baril de fête gilnéen"] = {
1238669,
},
["Récupérer une lampe zandalari en pierre"] = {
1238670,
},
["Récupérer un grand masque de Bwonsamdi, le Loa des tombes"] = {
1238671,
},
["Basilic de scories"] = {
1238729,
},
["Récupérer une chaise d’Orgrimmar"] = {
1238730,
},
["Récupérer un brasero robuste"] = {
1238731,
1244146,
},
["Récupérer un brasero élevé de Mur-de-Givre"] = {
1238752,
},
["Récupérer une charrette à bras haranir robuste"] = {
1238753,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Storage_Handcart02.m2"] = {
1238754,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Special_GreatVault02.m2"] = {
1238755,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Storage_RowBoat_Oar01.m2"] = {
1238756,
},
["Récupérer une coiffeuse enchantée élégante"] = {
1238757,
},
["Moissonneur flottant"] = {
1238913,
},
["Petit bouton rouge"] = {
1238914,
},
["Camarade des neiges minuscule"] = {
1238915,
},
["Récupérer un chevet d’Orgrimmar"] = {
1238933,
},
["Récupérer un coffre durable en bois"] = {
1238935,
},
["Récupérer un large canapé charmant"] = {
1238936,
},
["Récupérer un placard renforcé de fer"] = {
1238937,
},
["Récupérer un foyer du pavillon du Traqueur"] = {
1238938,
},
["Récupérer une pierre de lune runique de tisse-rêves"] = {
1238948,
},
["Récupérer un bureau de travail en bois"] = {
1238949,
},
["[DNT] [AUTOGEN] Collect Cornerstone 02 - DO NOT USE"] = {
1238950,
},
["Récupérer un lit à défenses d’Orgrimmar"] = {
1239012,
},
["Récupérer un miroir sur pied renforcé de fer"] = {
1239013,
},
["Récupérer une fenêtre de Suramar ombragée"] = {
1239014,
},
["Récupérer une fenêtre de Suramar élaborée"] = {
1239015,
},
["Récupérer une fenêtre ocre octogonale"] = {
1239016,
},
["Récupérer une fenêtre ocre d’hydromellerie"] = {
1239017,
},
["Récupérer une fenêtre ocre ornée"] = {
1239018,
},
["[DNT] [AUTOGEN] Collect Cornerstone 01 - DO NOT USE"] = {
1239019,
},
["Apprendre à fabriquer le jouet : Écho de Xal’atath, lame de l’Empire noir"] = {
1239072,
},
["Transposeur de l’Ombre-Garde"] = {
1239107,
},
["Surgisseur de Lumière du Vide"] = {
1239138,
},
["P’tit Daz’ti"] = {
1239142,
},
["Récupérer un mur intérieur de Bel’ameth"] = {
1239159,
},
["Récupérer un pilier intérieur rond de Bel’ameth"] = {
1239160,
},
["Récupérer une porte intérieure de Bel’ameth"] = {
1239161,
},
["Récupérer un mur intérieur étroit de Bel’ameth"] = {
1239162,
},
["Boule de neige qui roule"] = {
1239176,
},
["Récupérer un pilier intérieur rond de Lune-d’Argent"] = {
1239185,
},
["Récupérer un mur intérieur étroit de Lune-d’Argent"] = {
1239192,
},
["Récupérer un mur intérieur de Lune-d’Argent"] = {
1239193,
},
["Récupérer un pavé rond d’Elwynn"] = {
1239616,
},
["Lancer d’élixir"] = {
1239306,
},
["Récupérer une forge de Mur-de-Givre"] = {
1239337,
},
["Récupérer un brasero de signal ancestral"] = {
1239338,
},
["Récupérer un solutionneur gilnéen"] = {
1239339,
},
["Récupérer une treille de noble gilnéenne"] = {
1239340,
},
["Récupérer une treille de roses en arc"] = {
1239342,
},
["Récupérer un mur gilnéen en pierre"] = {
1239343,
},
["Récupérer un encensoir de Ruissecôte"] = {
1239402,
},
["Récupérer un puits épineux de Ruissecôte"] = {
1239404,
},
["Récupérer un pilori gilnéen"] = {
1239430,
},
["Récupérer une tente d’exploration de Surwich"] = {
1239431,
},
["Collect [DNT] Smoke Sconce - DO NOT USE - new asset"] = {
1239432,
},
["Récupérer des toilettes de petit loup"] = {
1239433,
},
["Récupérer une table gilnéenne en bois"] = {
1239434,
},
["Récupérer une étagère murale gilnéenne"] = {
1239435,
},
["Récupérer un fauteuil à bascule gilnéen"] = {
1239436,
},
["Récupérer une clôture en bois vieillissante"] = {
1239437,
},
["Récupérer un banc de Bel’ameth"] = {
1239438,
},
["[DNT] [AUTOGEN] Collect Ornamental Kaldorei Glaive - DO NOT USE - new asset coming"] = {
1239439,
},
["Récupérer un brasero de temple elfique"] = {
1239440,
},
["Visage royal"] = {
1239480,
},
["Récupérer une porte intérieure de Lune-d’Argent"] = {
1239527,
},
["Récupérer une lampe-lune à entrelacs"] = {
1239613,
},
["Récupérer un belvédère en bois"] = {
1239614,
},
["Récupérer une fontaine en pierre"] = {
1239615,
},
["Récupérer un pavé d’Elwynn"] = {
1239617,
},
["Récupérer une paire de pavés d’Elwynn"] = {
1239618,
},
["Récupérer un amas de pavés d’Elwynn"] = {
1239619,
},
["Récupérer une table de bar sculptée en bois"] = {
1239623,
},
["Récupérer un secrétaire de bureaucrate d’Orgrimmar"] = {
1239679,
},
["Récupérer un foyer d’eaugure"] = {
1239680,
},
["Cristal de mémoire k’areshi"] = {
1239717,
},
["Récupérer un lit de plumes de Shala’nir"] = {
1239813,
},
["Récupérer une clôture kaldorei en pierre"] = {
1239814,
},
["Récupérer un piquet kaldorei en pierre"] = {
1239815,
},
["Récupérer une assise kaldorei"] = {
1239816,
},
["Récupérer une table ronde elfique"] = {
1239817,
},
["Récupérer une étagère murale kaldorei"] = {
1239818,
},
["Récupérer un trésor kaldorei"] = {
1239819,
},
["Récupérer un tonneau de Bel’ameth"] = {
1239820,
},
["Récupérer un réverbère en croissant de lune"] = {
1239827,
},
["11.2 Delves - Ethereals01 - V04 - Energy: Destroy Item + Event (Hufton)"] = {
1239876,
},
["Charme mineur d’inertie"] = {
1239918,
},
["Charme d’expertise"] = {
1239931,
},
["Charme de sauvagerie"] = {
1239933,
},
["Charme d’adaptation"] = {
1239936,
},
["Charme majeur de la chauve-souris"] = {
1239938,
},
["Charme majeur de la mangouste"] = {
1239941,
},
["Sanglier gangrené mort-défense sans armure"] = {
1240003,
},
["Préparation de chaudron de flacon de minuit"] = {
1240019,
1240195,
},
["Potentiel infini"] = {
1250078,
1250110,
},
["Récupérer une treille arathie luxuriante"] = {
1240035,
},
["Récupérer une fontaine corrompue par le Vide"] = {
1240036,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Special_TeleportPad01.m2"] = {
1240037,
},
["Récupérer un canalisateur du sanctum de Lune-d’Argent"] = {
1240038,
},
["Sanctuaire béni par la mer"] = {
1240082,
},
["Ballon de brasserie"] = {
1240088,
},
["Recommandation des Rajani"] = {
1240103,
},
["Pierre de foyer expresse du maître de P.O.S.T.E."] = {
1240219,
},
["Préparation de chaudron de potion de minuit"] = {
1240225,
1240267,
},
["Récupérer une fenêtre du séminaire des Eaugures"] = {
1240268,
},
["Récupérer une lanterne flottante azur"] = {
1240269,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_LanternHanging01.m2"] = {
1240270,
1262128,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_LanternHanging02.m2"] = {
1240271,
1262129,
},
["[DNT] [AUTOGEN] Collect 12BE_BloodElf_Lighting_LanternFloating01_Off.m2 - DO NOT USE - no off lights"] = {
1240272,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Navigation_RootPortal01.m2"] = {
1240274,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_Chandelier02.m2"] = {
1240275,
},
["Récupérer une bougie sin’dorei purifiée"] = {
1240276,
},
["Récupérer un candélabre orné de Lune-d’Argent"] = {
1240277,
},
["Récupérer une lanterne flottante purifiée"] = {
1240278,
},
["Récupérer une assise de Suramar orange"] = {
1240354,
},
["Récupérer une assise de Suramar rouge"] = {
1240355,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_LanternHanging03.m2"] = {
1240384,
1262130,
},
["[DNT] [AUTOGEN] Collect 12BE_BloodElf_Lighting_LanternHanging01_Off.m2 - DO NOT USE - no off lights"] = {
1240385,
},
["[DNT] [AUTOGEN] Collect 12BE_BloodElf_Lighting_LanternHanging02_Off.m2 - DO NOT USE - no off lights"] = {
1240386,
},
["[DNT] [AUTOGEN] Collect 12BE_BloodElf_Lighting_LanternHanging03_Off.m2 - DO NOT USE - no off lights"] = {
1240387,
},
["Flèche bénie par la foudre"] = {
1240408,
},
["Collect [DNT] Silvermoon Small Platform - WMO - DO NOT USE"] = {
1240417,
},
["Collect [DNT] Silvermoon Large Platform - WMO - DO NOT USE"] = {
1240438,
},
["Collect [DNT] Silvermoon Round Platform - WMO - DO NOT USE"] = {
1240439,
},
["Collect [DNT] Silvermoon Beam Platform - WMO - DO NOT USE"] = {
1240442,
},
["Collect [DNT] Silvermoon Angled Platform - WMO - DO NOT USE"] = {
1240443,
},
["[DNT] [AUTOGEN] Collect Bel'ameth Beam Platform - WMO - DO NOT USE"] = {
1240444,
},
["[DNT] [AUTOGEN] Collect Bel'ameth Round Platform - WMO - DO NOT USE"] = {
1240445,
},
["[DNT] [AUTOGEN] Collect Bel'ameth Large Platform - WMO - DO NOT USE"] = {
1240446,
},
["[DNT] [AUTOGEN] Collect Bel'ameth Small Platform - WMO - DO NOT USE"] = {
1240448,
},
["[DNT] [AUTOGEN] Collect Bel'ameth Angled Platform - WMO - DO NOT USE"] = {
1240449,
},
["[DNT] [AUTOGEN] Collect Orgrimmar Beam Platform - WMO - DO NOT USE"] = {
1240450,
},
["[DNT] [AUTOGEN] Collect Orgrimmar Round Platform - WMO - DO NOT USE"] = {
1240451,
},
["[DNT] [AUTOGEN] Collect Orgrimmar Large Platform - WMO - DO NOT USE"] = {
1240452,
},
["[DNT] [AUTOGEN] Collect Orgrimmar Small Platform - WMO - DO NOT USE"] = {
1240453,
},
["[DNT] [AUTOGEN] Collect Orgrimmar Angled Platform - WMO - DO NOT USE"] = {
1240454,
},
["Collect [DNT] Stormwind Beam Platform - WMO - DO NOT USE"] = {
1240455,
},
["Collect [DNT] Stormwind Round Platform - WMO - DO NOT USE"] = {
1240456,
},
["Collect [DNT] Stormwind Large Platform - WMO - DO NOT USE"] = {
1240457,
},
["Collect [DNT] Stormwind Small Platform - WMO - DO NOT USE"] = {
1240458,
},
["Collect [DNT] Stormwind Angled Platform - WMO - DO NOT USE"] = {
1240459,
},
["Récupérer une chaise d’Orgrimmar à dossier haut"] = {
1240463,
},
["Récupérer un râtelier en bois renforcé de fer"] = {
1240464,
},
["Récupérer un tapis raccommodé en cuir"] = {
1240465,
},
["11.2 Delves - Ethereals01 - V04 - Waygate Piece: Destroy Item (Hufton)"] = {
1240570,
},
["Récupérer une guirlande lumineuse gobeline chic"] = {
1240580,
},
["Krolusk perlescent"] = {
1240632,
},
["Aiguille arcanique de taille-mana"] = {
1240700,
},
["Récupérer une table de Bel’ameth en bois"] = {
1240743,
},
["[DNT] [AUTOGEN] Collect Amirdrassil Stool - DO NOT USE - new asset"] = {
1240744,
},
["Récupérer une tente d’artisanat de Bel’ameth"] = {
1240746,
},
["Récupérer une petite tente de Bel’ameth"] = {
1240787,
},
["Récupérer un petit tabouret en bois"] = {
1240788,
},
["Récupérer une grande table couverte en bois"] = {
1240789,
},
["Récupérer un petit chevet en bois"] = {
1240790,
},
["Récupérer une caisse sculptée en bois"] = {
1240791,
},
["Récupérer un râtelier d’armes robuste"] = {
1240792,
},
["Récupérer un bougeoir en bois"] = {
1240793,
},
["Récupérer une grande table robuste en bois"] = {
1240794,
},
["Récupérer un tome nain enjolivé"] = {
1240795,
},
["Récupérer une caisse sculptée ouverte en bois"] = {
1240796,
},
["Récupérer un bougeoir-lune à entrelacs"] = {
1240797,
},
["Récupérer un bougeoir ombreforge"] = {
1240798,
},
["[DNT] [AUTOGEN] Collect Ornate Ironforge Bench - DO NOT USE - new asset coming"] = {
1240888,
},
["[DNT] [AUTOGEN] Collect Pyrewood Glass Bottle - DO NOT USE - duplicate"] = {
1240889,
},
["Goinfre transposé"] = {
1241070,
},
["Dernier déjeuner de Sthaarbs"] = {
1241076,
},
["Récupérer un réverbère naissant"] = {
1241181,
},
["Récupérer un banc d’Orgrimmar étroit"] = {
1241183,
},
["Récupérer une caisse renforcée de fer"] = {
1241184,
},
["Récupérer une table en bois résistant aux intempéries"] = {
1241185,
},
["Récupérer un banc en bois ficelé de cuir"] = {
1241186,
},
["Récupérer une guirlande lumineuse de Boralus"] = {
1241202,
},
["Récupérer un banc confortable couvert de peaux"] = {
1241203,
},
["Récupérer une grande bibliothèque d’Orgrimmar"] = {
1241204,
},
["Récupérer un petit tapis en cuir"] = {
1241205,
},
["Collect [DNT] Spiky Banded Barrel - DO NOT USE - duplicate"] = {
1241206,
},
["Char OC91"] = {
1241263,
},
["Alimenter la cosse énergétique"] = {
1241314,
},
["Récupérer un tonneau ficelé à pointes"] = {
1241323,
},
["Récupérer une plateforme de poutres de Hurlevent"] = {
1241365,
},
["Récupérer une plateforme ronde de Hurlevent"] = {
1241383,
},
["Récupérer une grande plateforme de Hurlevent"] = {
1241384,
},
["Récupérer une petite plateforme de Hurlevent"] = {
1241385,
},
["Récupérer une plateforme inclinée de Hurlevent"] = {
1241386,
},
["Récupérer une plateforme de poutres de Lune-d’Argent"] = {
1241387,
},
["Récupérer une grande plateforme de Lune-d’Argent"] = {
1241388,
},
["Récupérer une petite plateforme de Lune-d’Argent"] = {
1241389,
},
["Récupérer une plateforme inclinée de Lune-d’Argent"] = {
1241390,
},
["Récupérer une plateforme ronde de Lune-d’Argent"] = {
1241391,
},
["Récupérer une plateforme de poutres de Bel’ameth"] = {
1241392,
},
["Récupérer une grande plateforme de Bel’ameth"] = {
1241393,
},
["Récupérer une petite plateforme de Bel’ameth"] = {
1241394,
},
["Récupérer une plateforme inclinée de Bel’ameth"] = {
1241395,
},
["Récupérer une plateforme ronde de Bel’ameth"] = {
1241396,
},
["Récupérer une plateforme de poutres d’Orgrimmar"] = {
1241397,
},
["Récupérer une plateforme ronde d’Orgrimmar"] = {
1241398,
},
["Récupérer une grande plateforme d’Orgrimmar"] = {
1241399,
},
["Récupérer une petite plateforme d’Orgrimmar"] = {
1241400,
},
["Récupérer une plateforme inclinée d’Orgrimmar"] = {
1241401,
},
["Destrier d’Inarius"] = {
1241429,
},
["Entraînement stratégique de la Lame du Crépuscule"] = {
1249102,
},
["Parchemin de résistance"] = {
1249543,
},
["Ensemble : haute couture cramoisie de Lana’thel"] = {
1241657,
},
["Renifleur racine-rousse gangrené"] = {
1241750,
},
["Renifleur dent-sombre gangrené"] = {
1241756,
},
["Renifleur poil-moisi gangrené"] = {
1241760,
},
["Renifleur corne-ébouriffe gangrené"] = {
1241763,
},
["Dali"] = {
1241794,
},
["Idole de pierre maudite"] = {
1241801,
1242326,
},
["12.0 Delves - DevouringHost01 - All - Destroy Items (Hufton)"] = {
1241815,
},
["Transport d’arme d’hast"] = {
1243148,
},
["Transport de carreau de baliste"] = {
1241928,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_Gourd01.m2"] = {
1242052,
},
["Récupérer des courges d’Harandar évidées"] = {
1242053,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_HangingGourds02.m2"] = {
1242054,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_HangingGourds03.m2"] = {
1242055,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_BottleGourd01.m2"] = {
1242056,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_BottleGourd02.m2"] = {
1242057,
},
["Récupérer une gourde d’eau de source à bouchon"] = {
1242058,
},
["Récupérer un porte-plantes haranir"] = {
1242059,
},
["Récupérer une meule ombreforge"] = {
1242063,
},
["Récupérer une scie sur table sombrefer"] = {
1242064,
},
["Récupérer une bibliothèque de Forgefer"] = {
1242065,
},
["Récupérer une petite bibliothèque de Forgefer"] = {
1242066,
},
["Récupérer un réverbère rochenoire"] = {
1242067,
},
["Récupérer une rotonde imprégnée de Lumière"] = {
1242068,
},
["Récupérer un bol de pigments haranir rougeâtre"] = {
1242079,
},
["Récupérer un bol de pigments haranir détrempé"] = {
1242080,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Crafting_PaintBowl03.m2"] = {
1242081,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Crafting_PaintBowl04.m2"] = {
1242082,
},
["Récupérer une bibliothèque de Kharanos"] = {
1242104,
},
["Récupérer une chaise de Forgefer volée"] = {
1242105,
},
["Récupérer une lanterne suspendue de Thelsamar"] = {
1242106,
},
["Récupérer une table de Forgefer en bois"] = {
1242107,
},
["Récupérer une table foudrepique carrée"] = {
1242108,
},
["Récupérer une table naine ronde"] = {
1242109,
},
["Récupérer une table de Forgefer ornée"] = {
1242110,
},
["Récupérer un puits marteau-hardi délabré"] = {
1242111,
},
["Récupérer une fontaine marteau-hardi envahie"] = {
1242112,
},
["Récupérer un chandelier sombrefer"] = {
1242117,
},
["Transport d’aide"] = {
1242168,
},
["Récupérer un rideau élégant noué à droite"] = {
1242176,
},
["Voleur de bière pelombre"] = {
1242265,
},
["Aile du Vide royale"] = {
1242272,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Crafting_Mortar01.m2"] = {
1242296,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Crafting_PigmentGourd01.m2"] = {
1242297,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Crafting_PigmentGourd02.m2"] = {
1242298,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_Bowl01.m2"] = {
1242299,
},
["Récupérer un grand cristal chargé d’éther"] = {
1242300,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Ritual_Crystal02_Floating.m2"] = {
1242301,
},
["Récupérer un cristal chargé d’éther ambiant"] = {
1242302,
},
["Déguisement de sectateur du Crépuscule"] = {
1242307,
},
["Récupérer une B.O.Î.T.E. gnome"] = {
1242327,
},
["Récupérer un automate gardien de Gnomeregan"] = {
1242328,
},
["Récupérer un ancien attrape-Gnomes industriel"] = {
1242329,
},
["Récupérer un réverbère gnome mécanique"] = {
1242330,
},
["Récupérer une machine de récupération obsolète"] = {
1242331,
},
["Récupérer un projecteur suspendu de Mécagone"] = {
1242332,
},
["Récupérer un distributeur de nourriture de Mécagnome"] = {
1242333,
},
["Récupérer une méga-bobine Tesla gnome"] = {
1242334,
},
["Récupérer une bobine Tesla gnome"] = {
1242335,
},
["Récupérer un chandelier de Forgefer"] = {
1242336,
},
["Récupérer un emblème de Forgefer en acier"] = {
1242337,
},
["Récupérer un piquet de Forgefer"] = {
1242338,
},
["Récupérer une clôture de Forgefer"] = {
1242339,
},
["Amélioration gavée d’âmes"] = {
1242347,
},
["Récupérer une petite lampe d’avertissement d’urgence"] = {
1242361,
},
["Récupérer une lampe d’avertissement d’urgence"] = {
1242362,
},
["Récupérer une lampe-œil de Mécagone"] = {
1242363,
},
["Récupérer un soleil artificiel miniature de Mécagone"] = {
1242364,
},
["Récupérer un lance-flammes de sécurité gnome"] = {
1242365,
},
["Récupérer un canapé charmant"] = {
1242366,
},
["Récupérer un grand rouage M.A.I.S.O.N."] = {
1242367,
},
["Lunettes de précision œil-de-mage"] = {
1242461,
},
["Lentille cristalline de scribe thalassien"] = {
1242462,
},
["Scruteuses de texte sans défaut"] = {
1242463,
},
["Prisme runique thalassien harmonisé"] = {
1242464,
},
["Pierre de foyer cosmique"] = {
1242509,
},
["Récupérer une petite bibliothèque d’Orgrimmar"] = {
1242811,
},
["Récupérer une treille robuste en bois"] = {
1242813,
},
["Cendres de Belo’ren"] = {
1242904,
},
["Mécarmure forgée par la Lumière"] = {
1243003,
},
["Récupérer un piquet gnome"] = {
1243031,
},
["Récupérer une clôture gnome"] = {
1243032,
},
["Récupérer une caisse à mouvement perpétuel"] = {
1243033,
},
["Récupérer un tonneau-tige scellé par des vis"] = {
1243034,
},
["Récupérer un tonneau-tige auto-fermant"] = {
1243035,
},
["Récupérer une petite caisse mécanique"] = {
1243036,
},
["Récupérer une chaise à boulons"] = {
1243037,
},
["Récupérer un petit rouage M.A.I.S.O.N."] = {
1243038,
},
["Récupérer une pile de rouages gnomes"] = {
1243039,
},
["Récupérer un recalibrateur atomique désactivé"] = {
1243040,
},
["Récupérer un méca-coffre de méca-stockage"] = {
1243041,
},
["Récupérer un râtelier d’armurerie de Mécagone"] = {
1243042,
},
["Récupérer une table de maléfices durable"] = {
1243043,
},
["Récupérer une longue table recouverte de cuir"] = {
1243044,
},
["Récupérer une penderie ouverte d’Orgrimmar"] = {
1243045,
},
["Récupérer un miroir sur pied de Tranchevent"] = {
1243046,
},
["Récupérer une fontaine de Tranchevent"] = {
1243047,
},
["Récupérer une table de pique-nique de déboisement"] = {
1243048,
},
["Récupérer une longue table durable"] = {
1243049,
},
["Récupérer une table de bar de Tranchevent"] = {
1243050,
},
["Récupérer un tonneau ouvert ficelé à pointes"] = {
1243051,
},
["Récupérer une caisse ouverte renforcée de fer"] = {
1243052,
},
["Griffe dimensionnelle incorporelle"] = {
1243118,
},
["Zo’ya"] = {
1243337,
},
["Plongeur indifférent"] = {
1243343,
},
["Récupérer une bannière du quartier des Nains"] = {
1243353,
},
["Récupérer un sac de couchage grumelot"] = {
1243354,
},
["Récupérer un porte-bougie à défenses"] = {
1243355,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Storage_Basket01.m2"] = {
1243357,
1262125,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Storage_HangingBasket01.m2"] = {
1243358,
1262126,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Furniture_Stool01.m2"] = {
1243359,
},
["Récupérer un rideau mural elfe majestueux"] = {
1243360,
},
["Récupérer une carafe à vin de l’Allée du meurtre"] = {
1243361,
},
["Récupérer un solvin thalassien en libre-service"] = {
1243362,
},
["Frappe de lance dimensionnelle"] = {
1243411,
},
["Récupérer un lit à vapeur gnome"] = {
1243422,
},
["Récupérer une table à pignons gnome"] = {
1243423,
},
["Récupérer une table à doubles pignons"] = {
1243424,
},
["Récupérer un plat de nouilles menthe caramel"] = {
1243425,
},
["Récupérer une tasse à thé élégante dracthyr"] = {
1243426,
},
["Récupérer un pot de cendremiel décoratif"] = {
1243427,
},
["Récupérer un pain de mine tranché de Dornic"] = {
1243428,
},
["Récupérer une brique de bienvenue terrestre en forme de fromage"] = {
1243429,
},
["[DNT] [AUTOGEN] Collect 12BE_BloodElf_Food_CheeseBoard01.m2 - DO NOT USE - duplicate"] = {
1243430,
},
["Récupérer un traversin élégant"] = {
1243431,
},
["Chagrynx du crépuscule"] = {
1243582,
},
["Surveillant forgé par le Vide"] = {
1243589,
},
["Chagrynx féroce"] = {
1243593,
},
["Chagrynx traqueracine"] = {
1243597,
},
["Chagrynx ivoire"] = {
1243598,
},
["Récupérer un couchage de grumelot"] = {
1243650,
},
["Récupérer une haute chaise robuste en bois"] = {
1243651,
},
["Sacoche triomphale d’écus de l’aube de champion"] = {
1243680,
},
["Paquet festif d’écus de l’aube héroïques"] = {
1243682,
},
["Glorieux amas d’écus de l’aube mythiques"] = {
1243683,
},
["Bourse d’écus de l’aube de vétéran"] = {
1243685,
},
["Sacoche d’écus de l’aube de champion"] = {
1243686,
},
["Paquet d’écus de l’aube héroïques"] = {
1243687,
},
["Potion d’arcaniste"] = {
1266554,
1329662,
},
["[DNT] [AUTOGEN] Collect 12BE_BloodElf_Lighting_LanternHanging01_Off_blue.m2 - DO NOT USE - no off li"] = {
1243756,
},
["[DNT] [AUTOGEN] Collect 12BE_BloodElf_Lighting_LanternHanging02_Off_blue.m2 - DO NOT USE - no off li"] = {
1243757,
},
["[DNT] [AUTOGEN] Collect 12BE_BloodElf_Lighting_LanternHanging03_Off_blue.m2 - DO NOT USE - no off li"] = {
1243758,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_LanternHanging03_blue.m2"] = {
1243759,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_LanternHanging02_blue.m2"] = {
1243760,
},
["Récupérer un brasero de mana suspendu"] = {
1243761,
},
["Small Test Memento"] = {
1243778,
},
["Parapodes azhiccariens"] = {
1243818,
},
["Appel du général des forestiers"] = {
1243876,
},
["Trame-sort nécrotique"] = {
1243883,
},
["Puissance d’Azeroth"] = {
1243903,
},
["Large Test Memento"] = {
1243906,
},
["Récupérer un carré de fongizangar"] = {
1243930,
},
["Récupérer un banc arqué en bois"] = {
1243932,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Decor_Spool01.m2"] = {
1243934,
},
["Tremper la plume"] = {
1243971,
},
["Application de renfort d’armure de chasse en forêt"] = {
1243975,
1243976,
},
["Application de renfort d’armure de reconnaissance thalassienne"] = {
1243977,
1243978,
},
["Application de renfort d’armure de chevalier de sang"] = {
1243979,
1243980,
},
["Plume de calligraphie inspirée"] = {
1243994,
},
["Matériaux de l’Allée du meurtre"] = {
1259297,
},
["Moissonneur corrompu de l’Ombre-Garde"] = {
1244007,
1246544,
},
["Portail du Néant chaotique"] = {
1244008,
1246837,
},
["Caisse de fournitures k’areshi"] = {
1244013,
},
["Destin tissé"] = {
1244029,
},
["Caisse de fournitures des négociants"] = {
1244065,
},
["Console locale"] = {
1244076,
},
["Étal éthérien"] = {
1244085,
},
["Lunettes k’areshi suroptimisées"] = {
1244099,
},
["Récupérer une kafatière"] = {
1244104,
},
["Sentier invisible du traqueur phasique"] = {
1244113,
},
["Récupérer un tome de ruse ombreforge"] = {
1244117,
},
["Récupérer un tome de sagesse pandarène"] = {
1244118,
},
["Récupérer un tome de foi draeneï"] = {
1244119,
},
["Récupérer des notes de travail de calligraphe"] = {
1244120,
},
["Récupérer le tableau « Garde-manger alléchant »"] = {
1244121,
},
["Récupérer le tableau « Fruit de l’arcan’dor »"] = {
1244122,
},
["Récupérer le tableau « Levez les yeux »"] = {
1244123,
},
["Récupérer le tableau « Conjuration saine »"] = {
1244124,
},
["Récupérer le tableau « Les nénuphars »"] = {
1244125,
},
["Récupérer le tableau « Steppes brisées »"] = {
1244126,
},
["Récupérer le tableau « À travers le portail »"] = {
1244127,
},
["Récupérer le tableau « Soleils souriants »"] = {
1244128,
},
["Récupérer le tableau « Perspective de Shu’halo »"] = {
1244129,
},
["Récupérer le tableau « Présage des eaugures »"] = {
1244130,
},
["Récupérer le tableau « Le destin de toute vie »"] = {
1244131,
},
["Récupérer un tome de résilience réprouvée"] = {
1244132,
},
["Récupérer le tableau « Thé et péché »"] = {
1244133,
},
["Récupérer le tableau « Vengeance de la Lumière »"] = {
1244134,
},
["Récupérer un tome ouvert de dévouement draconique"] = {
1244135,
},
["Récupérer un tome du dragon perdu"] = {
1244136,
},
["Récupérer un tome de vision du Reliquaire"] = {
1244137,
},
["Récupérer des archives de scribe kaheti"] = {
1244138,
},
["Récupérer un tome de directives terrestres"] = {
1244139,
},
["Récupérer un large banc couvert de peaux"] = {
1244140,
},
["Récupérer un miroir mural de Tranchevent"] = {
1244141,
},
["Récupérer un abreuvoir de ferme"] = {
1244142,
},
["Récupérer une auge robuste remplie de foin"] = {
1244143,
},
["Récupérer un banc sculpté en pierre"] = {
1244144,
},
["[DNT] [AUTOGEN] Collect Plush Cushioned Chair - DO NOT USE - new asset coming"] = {
1244145,
},
["Récupérer un lampadaire du cap Fondateur"] = {
1244147,
},
["Récupérer un réverbère du cap Fondateur"] = {
1244148,
},
["Récupérer une auge robuste"] = {
1244149,
},
["Collect [DNT] Unlit Tusked Sconce - DO NOT USE"] = {
1244150,
},
["Récupérer un bougeoir suspendu à défenses"] = {
1244151,
},
["Récupérer un tonneau ficelé à cornes"] = {
1244152,
},
["Récupérer un tonneau ouvert ficelé à cornes"] = {
1244153,
},
["Récupérer un banc d’Orgrimmar long"] = {
1244154,
},
["Récupérer une caisse ficelée grossière"] = {
1244155,
},
["Récupérer une caisse ficelée grossière ouverte"] = {
1244156,
},
["Synchronisation du pouvoir infini"] = {
1244172,
},
["Tenue de plongée phasique"] = {
1244178,
},
["Ensemble : tenue de bain liante du Vide"] = {
1244197,
},
["Étincelle fracturée de lumière stellaire"] = {
1244210,
},
["Elekk ourlé d’éclairs"] = {
1244247,
},
["Elekk carbonisé"] = {
1244259,
},
["Elekk saccagé par le Vide"] = {
1244260,
},
["Elekk forgé par la Légion"] = {
1244261,
},
["Invocation de monument de jade"] = {
1244268,
},
["Arsenal : armes éthériennes"] = {
1244280,
},
["Récupérer une petite table couverte en bois"] = {
1244372,
},
["Récupérer une petite table robuste en bois"] = {
1244373,
},
["Souvenir d’époque résonnant"] = {
1244387,
},
["Souvenir d’époque perfectionné"] = {
1244388,
},
["Lunettes de chasse-essence"] = {
1244402,
},
["Cellule éthérique de la manaforge"] = {
1244405,
},
["Gazéther symbiotique"] = {
1244406,
},
["Goinfre-essence incorporel"] = {
1244410,
1247205,
},
["Fée de mana corrompue"] = {
1244417,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Crafting_Tool01.m2"] = {
1244422,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Decor_Spoon01.m2"] = {
1244423,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Defense_Barricade01.m2"] = {
1244424,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Defense_Barricade01_Destroyed.m2"] = {
1244425,
},
["Récupérer une jardinière fongique artisanale"] = {
1244426,
},
["Récupérer un bocal fongique scellé"] = {
1244427,
},
["Collecter un bocal fongique ouvert"] = {
1244428,
},
["Récupérer une assise élégante"] = {
1244429,
},
["Ensemble : tenue azur de cavalier gangrené"] = {
1244438,
},
["Ensemble : mode de gangrecycliste fanatique"] = {
1244440,
},
["Ensemble : tenue des Flammes infernales de saccageur gangrené"] = {
1244442,
},
["Ensemble : tenue arcanique de saccageur gangrené"] = {
1244445,
},
["Récupérer une pile de raviolis de mushan"] = {
1244573,
},
["Récupérer une petite chaise d’Orgrimmar"] = {
1244574,
},
["Récupérer un plat de brochettes de drake"] = {
1244575,
},
["Récupérer un rôti de potamodonte"] = {
1244576,
},
["Récupérer un plat de fruits de fleurs de Valdrakken"] = {
1244577,
},
["Récupérer des côtes de bruffalon"] = {
1244579,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Crafting_Tool02.m2"] = {
1244580,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Decor_KnickKnacks01.m2"] = {
1244581,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Decor_KnickKnacks02.m2"] = {
1244582,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Decor_Bowl01.m2"] = {
1244583,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Decor_Bowl02.m2"] = {
1244584,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Defense_Spear01.m2"] = {
1244585,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Defense_Shield01.m2"] = {
1244586,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Defense_BlowGun01.m2"] = {
1244587,
},
["Récupérer un pot d’Harandar rustique"] = {
1244588,
},
["Collecte de pourrignon lumineux"] = {
1244589,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Lighting_Brazier01_Unlit.m2"] = {
1244590,
},
["Spores prometteuses"] = {
1244614,
},
["Récupérer une porte sculptée élégante"] = {
1244954,
},
["Récupérer une treille de vrillebois elfe"] = {
1244955,
},
["Récupérer un brasero de signal pandaren"] = {
1245016,
},
["Récupérer un lutrin d’érudition pandaren"] = {
1245017,
},
["Récupérer une bibliothèque d’érudition pandarène"] = {
1245019,
},
["Récupérer un brûle-encens du temple de Jade"] = {
1245020,
},
["Récupérer la porte des Apogides"] = {
1245021,
},
["Récupérer un piédestal de Dalaran"] = {
1245023,
},
["Récupérer un brasero titanesque de D.A.M.E."] = {
1245024,
},
["Récupérer un œil capturé de N’Zoth"] = {
1245026,
},
["Récupérer une bibliothèque de chroniqueur"] = {
1245027,
},
["Récupérer un garde-manger pandaren"] = {
1245028,
},
["Aversion psychodestructrice"] = {
1245148,
1246378,
},
["Destrier glaçant du Cavalier sans tête"] = {
1245197,
},
["Destrier macabre du Cavalier sans tête"] = {
1245198,
},
["Destrier enflammé du Cavalier sans tête"] = {
1245202,
},
["Destrier sacré du Cavalier sans tête"] = {
1245205,
},
["Récupérer une porte de fer gueule-de-dragon"] = {
1245211,
},
["Récupérer un poteau pandaren en pierre"] = {
1245212,
},
["Récupérer un réverbère pandaren en pierre"] = {
1245213,
},
["Récupérer un cerf-volant de la Grue rouge"] = {
1245214,
},
["Récupérer des lanternes en papier suspendues"] = {
1245215,
},
["Récupérer une lanterne suspendue porte-bonheur"] = {
1245216,
},
["Récupérer une marmite de Micolline"] = {
1245217,
},
["Récupérer un puits de Pao’don"] = {
1245218,
},
["Récupérer un banc de voyage porte-bonheur"] = {
1245220,
},
["Récupérer une fontaine draconique du temple de Jade"] = {
1245221,
},
["Récupérer un tonneau de bière Brune d’Orage"] = {
1245222,
},
["Récupérer un tapis de vagabondage pandaren"] = {
1245223,
},
["[DNT] [AUTOGEN] Collect Kun-Lai Lacquered Rickshaw - do not use - new asset"] = {
1245224,
},
["Récupérer un piédestal de Kotmogu"] = {
1245225,
},
["Récupérer un orbe de puissance de Kotmogu"] = {
1245226,
},
["Récupérer un chariot de raviolis du Temps figé"] = {
1245227,
},
["[DNT] [AUTOGEN] Collect Hanging Paper Lanterns - do not use - duplicate"] = {
1245228,
},
["Récupérer un drapeau de duel de l’Alliance"] = {
1245229,
},
["Récupérer un drapeau de duel de la Horde"] = {
1245230,
},
["Récupérer un drapeau des sentinelles d’Aile-argent"] = {
1245231,
},
["Récupérer un drapeau des voltigeurs Chanteguerre"] = {
1245232,
},
["[DNT] [AUTOGEN] Collect Kyrian Spirit Healer - DO NOT USE - NPC tech not ready yet"] = {
1245233,
},
["Récupérer un chariot de mine de Rampeterre"] = {
1245234,
},
["Récupérer un cristal d’Abondabîme"] = {
1245235,
},
["Récupérer un canon de distorsion k’areshi désactivé"] = {
1245236,
},
["Récupérer un foyer pandaren"] = {
1245237,
},
["Récupérer un drapeau de duel de concurrent"] = {
1245253,
},
["Récupérer une bannière de champ de bataille de l’Alliance"] = {
1245254,
},
["Récupérer une bannière renforcée de l’Alliance"] = {
1245255,
},
["Récupérer une bannière de champ de bataille de la Horde"] = {
1245256,
},
["Récupérer une bannière renforcée de la Horde"] = {
1245257,
},
["Récupérer une bannière de champ de bataille non contestée"] = {
1245258,
},
["Récupérer un drapeau de champ de bataille de Raz-de-Néant"] = {
1245259,
},
["Récupérer un renforcement de berserker"] = {
1245260,
},
["Récupérer un cristal violet énigmatique"] = {
1245261,
},
["Récupérer un renforcement de soigneur"] = {
1245262,
},
["Récupérer un renforcement de coureur"] = {
1245263,
},
["Récupérer un lit de sage pandaren"] = {
1245264,
},
["Récupérer un renforcement de gardien"] = {
1245265,
},
["Récupérer un renforcement chaotique"] = {
1245266,
},
["Récupérer un renforcement mystérieux"] = {
1245267,
},
["Récupérer un réverbère du marécage de Zangar"] = {
1245268,
},
["Récupérer un petit carré de fongizangar"] = {
1245269,
},
["Récupérer une zangarétagère solide"] = {
1245270,
},
["Récupérer un arbre orange du marécage de Zangar"] = {
1245272,
},
["Récupérer un bol de fongizangars luisants"] = {
1245273,
},
["Récupérer une coupe en fongizangar luisant"] = {
1245274,
},
["Récupérer un arbre bleu du marécage de Zangar"] = {
1245275,
},
["Récupérer un arbre vert du marécage de Zangar"] = {
1245276,
},
["Récupérer un arbre violet du marécage de Zangar"] = {
1245277,
},
["Récupérer un arbre flétri du marécage de Zangar"] = {
1245278,
},
["Récupérer un arbre flétri luisant du marécage de Zangar"] = {
1245279,
},
["Récupérer un fongizangar palpitant"] = {
1245281,
},
["[DNT] [AUTOGEN] Collect Orange Spore Light - endeavor canceled (inside only)"] = {
1245282,
},
["[DNT] [AUTOGEN] Collect Spore Light - endeavor canceled (inside only)"] = {
1245283,
},
["Récupérer une bannière galactique marquée par le Vide"] = {
1245285,
},
["Griffon aux parures de Norderon"] = {
1245357,
},
["Griffon de Nid-de-l’Aigle du grand chaman"] = {
1245358,
},
["Griffon des hautes-terres au plumage de braise"] = {
1245359,
},
["Guide céleste braisaile"] = {
1245361,
},
["Trotte-brise hargneux"] = {
1245370,
},
["Pierre du Vide k’areshi"] = {
1245440,
},
["Voltigeur du Vide écarlate"] = {
1245517,
},
["Souvenir cristallisé"] = {
1251835,
1251838,
1251839,
1251841,
1251842,
1251843,
1251844,
1251846,
1251848,
1251850,
},
["Récupérer un étal de marchandises sacrenuit"] = {
1245601,
},
["Récupérer un lit de Suramar de luxe"] = {
1245603,
},
["Aurochs astral"] = {
1245604,
},
["Récupérer une bibliothèque de Suramar"] = {
1245605,
},
["Récupérer un banc sacrenuit"] = {
1245606,
},
["Récupérer un comptoir d’arquevin"] = {
1245607,
},
["Pigments du vent"] = {
1245621,
},
["Récupérer une caisse vernie pandarène"] = {
1245655,
},
["Récupérer une tente du pic de la Sérénité"] = {
1245656,
},
["Récupérer une cloche cérémonielle de Shaohao"] = {
1245657,
},
["Spores détonantes"] = {
1245662,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Decor_Pillow01_Destroyed.m2"] = {
1245802,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Furniture_BeanBag01_Destroyed.m2"] = {
1245803,
},
["Ensemble : collection glaçante du Cavalier"] = {
1245880,
},
["Récupérer une lanterne sacrenuit"] = {
1245894,
},
["Récupérer un piquet de Suramar"] = {
1245895,
},
["Récupérer un bougeoir de Suramar"] = {
1245896,
},
["Récupérer une chaise shal’dorei"] = {
1245897,
},
["Récupérer un grand tapis shal’dorei traditionnel"] = {
1245898,
},
["Récupérer une table de Suramar ornée"] = {
1245899,
},
["Récupérer une table de Suramar couverte ornée"] = {
1245900,
},
["Récupérer une table de Suramar carrée"] = {
1245901,
},
["Récupérer une table de Suramar carrée couverte"] = {
1245902,
},
["Récupérer une petite table de Suramar couverte"] = {
1245903,
},
["Récupérer une table de joaillerie sacrenuit"] = {
1245904,
},
["Récupérer un tapis shal’dorei traditionnel"] = {
1245905,
},
["Récupérer un tapis shal’dorei circulaire"] = {
1245906,
},
["Récupérer une étagère murale sacrenuit"] = {
1245907,
},
["Récupérer une clôture de Suramar"] = {
1245908,
},
["Récupérer une cellule de confinement de Suramar"] = {
1245909,
},
["Récupérer un lampadaire de Suramar"] = {
1245910,
},
["Récupérer une caisse de stockage de Suramar"] = {
1245912,
},
["Plateau de fromages et mines de Dornic"] = {
1245993,
},
["Ensemble : collection macabre du Cavalier"] = {
1246036,
},
["Ensemble : collection enflammée du Cavalier"] = {
1246039,
},
["Ensemble : collection sacrée du Cavalier"] = {
1246041,
},
["Récupérer une fenêtre de Suramar"] = {
1246069,
},
["Récupérer une tente de plein air shal’dorei"] = {
1246070,
},
["Récupérer un crâne de Dragon du pavillon du Traqueur"] = {
1246075,
},
["Vaillance incandescente"] = {
1246166,
},
["Récupérer un leurre pandaren"] = {
1246181,
},
["Récupérer un bock traditionnel de la fête des Brasseurs"] = {
1246265,
},
["Récupérer un leurre des Venthyrs"] = {
1246266,
},
["Récupérer une table draconique en pierre"] = {
1246267,
},
["Récupérer une table pentagonale en pierre"] = {
1246268,
},
["Récupérer un bougeoir de Valdrakken"] = {
1246269,
},
["Récupérer un tonneau ficelé de Valdrakken"] = {
1246270,
},
["Récupérer une caisse de stockage de Valdrakken"] = {
1246271,
},
["Récupérer une longue caisse de stockage de Valdrakken"] = {
1246272,
},
["Récupérer une clôture de Valdrakken"] = {
1246273,
},
["Récupérer un piquet de Valdrakken"] = {
1246274,
},
["Récupérer un vase verdoyant de Valdrakken"] = {
1246275,
},
["Récupérer une fontaine des jardins de Valdrakken"] = {
1246276,
},
["Récupérer un télescope de Thaldraszus"] = {
1246277,
},
["Récupérer un lit gigogne draconique"] = {
1246278,
},
["Collect [DNT] Valdrakken Bookcase - DO NOT USE - newer asset in place"] = {
1246279,
},
["Récupérer un chandelier de Valdrakken"] = {
1246280,
},
["Récupérer des tomes d’étude dracthyr"] = {
1246281,
},
["Récupérer de la littérature du Vol draconique bleu"] = {
1246282,
},
["Récupérer de la littérature du Vol draconique vert"] = {
1246283,
},
["Récupérer de la littérature du Vol draconique rouge"] = {
1246284,
},
["Récupérer un tapis circulaire draconique"] = {
1246285,
},
["Récupérer un bandit manchot inoffensif"] = {
1246286,
},
["[DNT] [AUTOGEN] Collect DuelingFlag_HousingProp.m2 - DO NOT USE - tester asset"] = {
1246287,
},
["Récupérer le grand trésor"] = {
1246288,
},
["Récupérer un portail vers la damnation"] = {
1246289,
},
["M3d1 taille réduite"] = {
1246312,
},
["Invocation de Médi"] = {
1246335,
},
["Arsenal : armes abîmées du Marteau du crépuscule"] = {
1246619,
},
["Flacon de soins"] = {
1246659,
},
["Potion d’érudition"] = {
1246679,
},
["Potion d’énergie"] = {
1319562,
},
["Mesurer la corruption"] = {
1246762,
},
["Récupérer une table de stockage de Tranchevent"] = {
1246777,
},
["Voltigeur du Vide azuré"] = {
1246781,
},
["Grande tenue d’arpenteur de Lumière"] = {
1246785,
},
["Lyre sin’dorei ornée de joyaux"] = {
1246891,
},
["Statue bien-née resplendissante"] = {
1246892,
},
["Réplique de fresque haranir"] = {
1246893,
},
["Sablier sin’dorei brillant"] = {
1246894,
},
["Pioche sin’dorei animée"] = {
1246902,
},
["Dépôt postal ren’dorei"] = {
1246903,
},
["Marteau sin’dorei animé"] = {
1246906,
},
["Tome envoûté de magie thalassienne"] = {
1246907,
},
["Feu de camp de flambe-racine"] = {
1246908,
},
["Solvin thalassien en libre-service"] = {
1246909,
},
["Oreiller élégant de Lune-d’Argent"] = {
1246919,
},
["Ensemble : collection de cérémonie de Barbe-de-Bronze"] = {
1246924,
},
["Ensemble : collection de cérémonie de l’orateur"] = {
1246928,
},
["Sacoche de selle d’arpenteur du Vide"] = {
1246929,
},
["Lit à baldaquin haranir"] = {
1246939,
},
["Table haranir simple"] = {
1246940,
},
["Tapis raccommodé haranir"] = {
1246941,
},
["Chaise robuste haranir"] = {
1246942,
},
["Oreiller luxueux haranir en cuir"] = {
1246943,
},
["Ensemble : collection de cérémonie de Marteau-Hardi"] = {
1246946,
},
["Ensemble : collection de cérémonie de Sombrefer"] = {
1246951,
},
["Essence ombrale"] = {
1246966,
},
["Récupérer une cantine de Hurlevent"] = {
1246969,
},
["Récupérer une grande table de Hurlevent en bois"] = {
1246970,
},
["Récupérer un banc de Hurlevent en bois"] = {
1246971,
},
["Récupérer un tabouret de Hurlevent en bois"] = {
1246972,
},
["Récupérer une table de Hurlevent en bois"] = {
1246973,
},
["Récupérer un rocher au sommet arrondi"] = {
1246974,
},
["Récupérer un rocher plat"] = {
1246975,
},
["Récupérer un rocher des collines"] = {
1246976,
},
["Récupérer un panneau du cap Fondateur"] = {
1247068,
},
["Récupérer un glaive kaldorei ornemental"] = {
1247069,
},
["Récupérer une raffinerie de kafa grumelote"] = {
1247070,
1262463,
},
["Récupérer une tente grumelote"] = {
1247071,
},
["Récupérer une pile de tasses à kafa"] = {
1247072,
},
["Récupérer un pot de crème à kafa"] = {
1247073,
1262469,
},
["Récupérer une enseigne de l’Abracadabar"] = {
1247074,
1262470,
},
["Récupérer une table à kafa de Dalaran"] = {
1247075,
1262474,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Structure_Statue02.m2"] = {
1247076,
},
["Pylône de stase"] = {
1247083,
},
["Enveloppement dans les ombres"] = {
1247091,
},
["Don de technomancie"] = {
1247093,
},
["Tremper"] = {
1247244,
},
["Tambour de liens renouvelés"] = {
1247311,
},
["Récupérer un étal de tonneaux de Hurlevent"] = {
1247323,
},
["Récupérer un panier tressé de la marche de l’Ouest"] = {
1247324,
},
["Récupérer un belvédère de Hurlevent"] = {
1247325,
},
["Récupérer une treille et un bassin de Hurlevent"] = {
1247326,
},
["Récupérer une treille de Hurlevent en arc"] = {
1247327,
},
["Récupérer des toilettes en bois"] = {
1247328,
},
["Récupérer une étagère de calligraphie kaldorei"] = {
1247329,
},
["Récupérer un feu de camp de cuisine"] = {
1247331,
},
["Récupérer une feuille de palmier succulente de Tranchevent"] = {
1247332,
},
["Récupérer un cactus de combat de Tranchevent"] = {
1247333,
},
["Récupérer une tombelette de Tranchevent"] = {
1247334,
},
["Récupérer un palmier de Tranchevent"] = {
1247335,
},
["Récupérer un buisson de myrtilles de Nagrand"] = {
1247336,
},
["Récupérer un buisson d’hosta des Tarides"] = {
1247337,
},
["Récupérer un arbre lance-de-feu d’Azshara"] = {
1247338,
},
["Récupérer un carré d’herbe résistant de Tranchevent"] = {
1247339,
},
["Récupérer un cactus de Durotar en fleur"] = {
1247340,
},
["Récupérer un acacia de Tranchevent"] = {
1247341,
},
["Récupérer de la verveine blanche d’Elwynn"] = {
1247342,
},
["Récupérer un arbre gob de Tranchevent"] = {
1247343,
},
["Récupérer des fleurs d’aster du couchant"] = {
1247344,
},
["Récupérer un pinceau rose de Tranchevent"] = {
1247345,
},
["Récupérer une rose-amère"] = {
1247346,
},
["Récupérer un buisson de brunebaies"] = {
1247347,
},
["Récupérer de la brousse ombreuse du bois de la Pénombre"] = {
1247348,
},
["Récupérer un tapis de lierre rampant"] = {
1247349,
},
["Récupérer un sycomore arbustif du bois de la Pénombre"] = {
1247350,
},
["Récupérer une fleur de floraison spirituelle"] = {
1247351,
},
["Récupérer un rosier rose gilnéen"] = {
1247352,
},
["Récupérer un buisson d’aube de Lune-d’Argent"] = {
1247353,
},
["Récupérer une parcelle de gazon fleuri du cap Fondateur"] = {
1247354,
},
["Récupérer un tas de feuilles d’automne"] = {
1247355,
},
["Récupérer un jeune châtaignier"] = {
1247356,
},
["Récupérer de la brousse ardente de Tranchevent"] = {
1247357,
},
["Récupérer une pierre commémorative draconique"] = {
1247358,
},
["Récupérer un grand miroir draconique"] = {
1247359,
},
["Récupérer un tabouret de Valdrakken en pierre"] = {
1247360,
},
["Récupérer un trône doré de Valdrakken"] = {
1247361,
},
["Récupérer un service à thé élégant dracthyr"] = {
1247362,
},
["Récupérer un coffre au trésor draconique"] = {
1247363,
},
["Récupérer une tonnelle pliante de Valdrakken"] = {
1247364,
},
["Récupérer une caisse elfe en bois"] = {
1247365,
},
["Récupérer un établi de Hurlevent"] = {
1247389,
},
["Récupérer un bureau de calligraphe de Comté-du-Nord"] = {
1247390,
},
["Récupérer une tente de joaillerie"] = {
1247391,
},
["Récupérer une niche en bois"] = {
1247392,
},
["Récupérer un lit de militaire de l’Alliance"] = {
1247393,
},
["Récupérer un chariot de colportage de Hurlevent"] = {
1247394,
},
["Vaillance ardente"] = {
1247422,
},
["Score de Coup critique renouvelé"] = {
1247568,
},
["Hâte renouvelée"] = {
1247569,
},
["Maîtrise renouvelée"] = {
1247570,
},
["Polyvalence renouvelée"] = {
1247571,
},
["[DNT] Freedom"] = {
1247603,
},
["Cadeau de Shadra"] = {
1247624,
},
["Étoile en bouteille"] = {
1247681,
},
["Récupérer une chaise de plage gobeline avec porte-gobelet"] = {
1247660,
},
["Récupérer un tabouret d’Amirdrassil"] = {
1247661,
},
["Bombardier des Brasseurs"] = {
1247662,
},
["Récupérer une étagère elfe ravissante"] = {
1247666,
},
["Piège téléporteur artisanal"] = {
1247687,
},
["Ensemble : plaque de capitaine marqué par le Vide"] = {
1247748,
},
["Ensemble : tenue de combat de frappe marquée par le Vide"] = {
1247749,
},
["Ensemble : costume de lame marquée par le Vide"] = {
1247750,
},
["Ensemble : bandelettes de prophétie marquée par le Vide"] = {
1247751,
},
["Ensemble : paquet de capes éthérées"] = {
1247772,
},
["Ensemble : cache de rubans k’areshi"] = {
1247776,
},
["Ensemble : cache d’écharpes éthériennes"] = {
1247779,
},
["Récupérer une clôture d’Elwynn"] = {
1247780,
},
["Récupérer un piquet d’Elwynn"] = {
1247781,
},
["Récupérer un chariot de nourriture de Comté-de-l’Or"] = {
1247782,
},
["Récupérer un porte-bougie de vagabond urbain"] = {
1247783,
},
["Récupérer un tonneau de Comté-du-Nord"] = {
1247784,
},
["Récupérer une caisse de stockage en bois"] = {
1247785,
},
["Récupérer une table à dessin d’architecte"] = {
1247786,
},
["Récupérer un râtelier d’armes de Hurlevent"] = {
1247787,
},
["Récupérer un carré d’herbe d’Elwynn"] = {
1247788,
},
["Récupérer une étendue de gazon d’Elwynn"] = {
1247789,
},
["[DNT] [AUTOGEN] Collect Rugged Brazier - DO NOT USE - neighborhood use only"] = {
1247790,
},
["Collect [DNT] Standing Rugged Brazier - DO NOT USE - neighborhood use only"] = {
1247791,
},
["[DNT] [AUTOGEN] Collect Rugged Fire Pit - DO NOT USE - neighborhood use only"] = {
1247792,
},
["Récupérer une tête de brochepelle de Nesingwary"] = {
1247793,
},
["Récupérer une tête d’orignal de Nesingwary"] = {
1247794,
},
["Récupérer une rotonde corrompue par le Vide"] = {
1247795,
},
["Récupérer une chaise grossière en bois"] = {
1247796,
},
["Récupérer un petit carré d’herbe d’Elwynn"] = {
1247797,
},
["Récupérer un coffre au trésor du serpent-nuage doré"] = {
1248037,
},
["Récupérer un râtelier d’armes des Cinq matins"] = {
1248039,
},
["Récupérer un sanctuaire du poisson fumé des Cinq matins"] = {
1248040,
},
["Récupérer un chariot de ragoût de Patte de Fer"] = {
1248041,
},
["Récupérer une lanterne sourde en fer"] = {
1248042,
},
["Récupérer un réverbère de Hurlevent"] = {
1248043,
},
["Récupérer une réplique d’autel gangresang"] = {
1248044,
},
["[DNT] [AUTOGEN] Collect Dreadscar Battle Planning Map - do not use - new asset"] = {
1248045,
},
["Récupérer une table de planification des Cinq matins"] = {
1248046,
},
["Récupérer une bannière de la Moisson noire"] = {
1248047,
},
["Parure de corsaire voile-d’écume"] = {
1248104,
},
["Germe déformé par le Vide"] = {
1248307,
},
["Extraction de fibre"] = {
1248106,
},
["Récupérer un gong de monastère"] = {
1248166,
},
["Récupérer une bibliothèque de Scareffroi"] = {
1248167,
},
["Récupérer une estrade de Scareffroi"] = {
1248168,
},
["Récupérer un masque tiki furieux"] = {
1248176,
},
["Récupérer un masque vaudou mystérieux"] = {
1248177,
},
["Récupérer un masque amani touché par les esprits"] = {
1248178,
},
["Récupérer une table du Vide cosmique"] = {
1248179,
},
["Récupérer une statue bien-née resplendissante"] = {
1248180,
},
["Ensemble : voiles de vol de la sentinelle creuse"] = {
1248215,
},
["Ensemble : gangrecouverture cruelle du molosse embrasé"] = {
1248220,
},
["Ensemble : plumes de la mère aigle"] = {
1248221,
},
["Ensemble : capes runiques irréprochables du tisse-sort"] = {
1248223,
},
["Ensemble : linceuls du héraut de minuit"] = {
1248224,
},
["Ensemble : brillance éphémère d’augure"] = {
1248225,
},
["Ensemble : brise des tempêtes abattues"] = {
1248226,
},
["Ensemble : capes dorées du bataillon lumineux"] = {
1248228,
},
["Ensemble : souvenirs d’une étoile mourante"] = {
1248230,
},
["Ensemble : capes de l’éclipse soudaine"] = {
1248231,
},
["Ensemble : châles de la fureur canalisée"] = {
1248232,
},
["Ensemble : folie panoptique de l’inquisitrice"] = {
1248233,
},
["Ensemble : capes de l’arme vivante"] = {
1248234,
},
["Grande tenue d’arpenteur du Vide"] = {
1248235,
},
["Récupérer un brasero tauren suspendu"] = {
1248238,
},
["Corne-cime kalu’ak"] = {
1248309,
},
["Ensemble : vêture de prophétie détachée"] = {
1248310,
},
["Ensemble : atours de lame détachée"] = {
1248311,
},
["Ensemble : équipement de frappe détachée"] = {
1248312,
},
["Ensemble : plaques intégrales de capitaine détaché"] = {
1248313,
},
["Récupérer un planétaire de la Moisson noire"] = {
1248330,
},
["Récupérer un bougeoir à fumée"] = {
1248448,
},
["Parchemin du temple de Zin-Malor"] = {
1248495,
},
["Faire signe à Astre"] = {
1248496,
},
["Sac sans fond d’entropie"] = {
1248507,
},
["Titre des célébrations de bronze : féru ou férue de Khaz Algar"] = {
1248520,
},
["Fût ren’dorei robuste"] = {
1248619,
},
["Banc de repos en bronze"] = {
1248620,
},
["Tome flottant touché par le Vide"] = {
1248621,
},
["Étagère simple sin’dorei"] = {
1248622,
},
["Calame de composition animée"] = {
1248623,
},
["Parchemin sin’dorei ouvert"] = {
1248624,
},
["Livre doré des Chants éternels"] = {
1248625,
},
["Plume de phénix sin’dorei"] = {
1248626,
},
["Étagères murales simples"] = {
1248627,
},
["Parchemin sauvage suspendu"] = {
1248628,
},
["Panneau d’Harandar"] = {
1248630,
},
["Superbe bibliothèque monumentale"] = {
1248631,
},
["Assemblage de coiffe"] = {
1248651,
},
["Équipement de chasse aux fantômes"] = {
1263310,
},
["Tas de chrono-requêtes"] = {
1248769,
},
["Éclat du Vide"] = {
1248973,
},
["Ensemble : costume du culte du Crépuscule très usé"] = {
1248993,
},
["Baguette de format compact"] = {
1248999,
},
["Récupérer une réplique de forge maudite des nathrezims"] = {
1249083,
},
["Récupérer une réplique de la forge d’Odyn"] = {
1249084,
},
["Récupérer un repose-glaive illidari"] = {
1249085,
},
["Récupérer un brasero du Séjour céleste"] = {
1249086,
},
["Récupérer une table de guerre du Séjour céleste"] = {
1249087,
},
["Récupérer une bannière illidari"] = {
1249088,
},
["Récupérer un crâne-sentinelle illidari"] = {
1249089,
},
["Récupérer une bannière valarjar"] = {
1249090,
},
["Récupérer un baril de fête valarjar"] = {
1249091,
},
["Récupérer un mur protecteur valarjar"] = {
1249092,
},
["[DNT] Turn Snapdragons"] = {
1249137,
},
["Parchemin de pouvoir"] = {
1249178,
},
["Récupérer une carte de reconnaissance du Marteau gangrené"] = {
1249218,
},
["Récupérer un encensoir de protecteur"] = {
1249225,
},
["Récupérer un râtelier d’armes dracthyr"] = {
1249226,
},
["Récupérer un tapis élégant d’évocation"] = {
1249227,
},
["Récupérer une bannière de croissance d’opale"] = {
1249228,
},
["Récupérer une table d’artisanat draconique"] = {
1249229,
},
["Récupérer un perchoir des coursiers du vent"] = {
1249231,
},
["Récupérer un râtelier de lances du Séjour céleste"] = {
1249232,
},
["Récupérer un miroir sur pied elfe"] = {
1249242,
},
["Récupérer une statue sin’dorei révérencieuse"] = {
1249243,
},
["Dundun"] = {
1249256,
1298951,
},
["Récupérer une réplique du tome des secrets gangrenés"] = {
1249367,
},
["Brûlure du soleil"] = {
1249369,
},
["Négociation : cartel Zo"] = {
1249462,
1249463,
},
["Négociation : cartel Ba"] = {
1249465,
1249466,
},
["Négociation : cartel Om"] = {
1249467,
1249468,
},
["Glamour enjoué : Éthérien"] = {
1249469,
},
["Transmorphoseur du cartel"] = {
1249473,
},
["Parchemin des éléments"] = {
1249538,
},
["Parchemin de fluidité"] = {
1249541,
},
["Ensemble : collection d’hiver de noble"] = {
1249608,
},
["Ensemble : collection d’hiver de marin"] = {
1249611,
},
["Ensemble : collection d’hiver drustvari"] = {
1249614,
},
["Ensemble : collection d’hiver touchée par le Vide"] = {
1249622,
},
["Récupérer un sac de fournitures amani"] = {
1249653,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Crafting_Tool03.m2"] = {
1249654,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Storage_Barrel01.m2"] = {
1249655,
},
["Récupérer un tonneau fongicien"] = {
1249656,
},
["Insigne de l’armée de la Lumière"] = {
1249734,
},
["Insigne du Déclin de la Légion"] = {
1249740,
},
["Offrir un présent"] = {
1249821,
},
["Récupérer une plaque de rue du cap Fondateur"] = {
1249842,
},
["Récupérer un panneau de signalisation du cap Fondateur"] = {
1249843,
},
["Récupérer un brasero de dévastation"] = {
1249844,
},
["Vackpack [DNT]"] = {
1249861,
},
["Ensemble : costume sylvestre du village"] = {
1250083,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Lighting_Lantern01.m2"] = {
1250086,
},
["Récupérer un accueil doré sin’dorei"] = {
1250092,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Lighting_Lantern01_Unlit.m2"] = {
1250093,
},
["Ensemble : costume balnéaire du village"] = {
1250109,
},
["Ensemble : costume champêtre du village"] = {
1250112,
},
["Ensemble : costume citadin du village"] = {
1250113,
},
["Récupérer un petit repose-pieds en bois"] = {
1250219,
},
["Récupérer un râtelier d’armes à défenses"] = {
1250220,
},
["Récupérer une baignoire d’Orgrimmar vide"] = {
1250221,
},
["Récupérer une affiche en pierre runique"] = {
1250222,
},
["11.2 Delves - Fungarians01 - V04 - Pickup and Carry Object: Send Event (Hufton)"] = {
1250281,
},
["Corne-cime résistant aux baleines"] = {
1250285,
},
["Corne-cime marche-glace"] = {
1250287,
},
["Corne-cime arpente-roche"] = {
1250288,
},
["Récupérer un râtelier d’armes du pavillon du Traqueur"] = {
1250326,
},
["Récupérer une réplique du tome des anciens"] = {
1250327,
},
["Récupérer une carte de préparation de la Lame d’ébène"] = {
1250328,
},
["Récupérer un tome de la Lame d’ébène"] = {
1250329,
},
["Récupérer un plan de travail d’Achérus"] = {
1250330,
},
["Récupérer un râtelier d’armes de la Lame d’ébène"] = {
1250332,
},
["Récupérer le tableau « L’éternelle félicité de l’automne »"] = {
1250343,
},
["Récupérer le tableau « Cœur de Quel’Thalas »"] = {
1250344,
},
["Récupérer le tableau « Citadelle du Vide infini »"] = {
1250345,
},
["Récupérer le tableau « Rempart de la forêt »"] = {
1250346,
},
["Récupérer le tableau « Le sous-bois verdoyant »"] = {
1250347,
},
["Récupérer une réplique de la forge de l’âme d’Achérus"] = {
1250348,
},
["Récupérer une bannière de la Lame d’ébène"] = {
1250349,
1256817,
},
["Récupérer une réplique de l’autel de la Chasse éternelle"] = {
1250352,
},
["Récupérer une galerie d’archerie du Sentier invisible"] = {
1250353,
},
["Récupérer une réplique des contes de la chasse"] = {
1250354,
},
["Récupérer une bannière du Sentier invisible"] = {
1250355,
},
["Ectocloquette"] = {
1250360,
},
["Clampant de soie"] = {
1250361,
},
["Crapaud sinistre"] = {
1250362,
},
["Pangolil"] = {
1250363,
},
["Bébé faucon-dragon vert"] = {
1250365,
},
["Sporoptère azur"] = {
1250366,
},
["Sangsue des marais violette"] = {
1250367,
1267222,
},
["Sangsue des marais verte"] = {
1250368,
},
["Bébé lézard mordeur noir"] = {
1250369,
},
["Tertard beige"] = {
1250371,
},
["Rampant des bosquets beige"] = {
1250373,
},
["Oisillon akil"] = {
1250374,
},
["Récupérer une bougie de la Tirisgarde"] = {
1250389,
},
["Récupérer un plan de guerre de la Tirisgarde"] = {
1250390,
},
["Récupérer un brasero de la Tirisgarde"] = {
1250391,
},
["Récupérer une bannière tisse-rêves"] = {
1250392,
},
["Récupérer une bouture de la graine des âges"] = {
1250393,
},
["Ur’zul bilieux"] = {
1250481,
},
["Ur’zul effroyable"] = {
1250482,
},
["Vague de chaleur de braisaile"] = {
1250508,
},
["Cœur de flèche-lumineuse"] = {
1250527,
},
["Flasque de cargaison"] = {
1250533,
},
["Écho de la malédiction éternelle"] = {
1250541,
},
["Cachet de tranche-esprit"] = {
1250546,
},
["Mandat d’exécution du Vide"] = {
1250557,
},
["Crochet tordu de Clenche"] = {
1254193,
1255379,
},
["Bannière de guerre de Kroluk"] = {
1250563,
},
["Râle d’agonie de Xathuux"] = {
1250564,
},
["Rage de Nalorakk"] = {
1250567,
},
["Récupérer une réplique de l’autel des anciens rois"] = {
1250570,
},
["Récupérer une bannière de la Main d’argent"] = {
1250571,
},
["Récupérer un tapis de couloir du sanctum de la Lumière"] = {
1250572,
},
["Récupérer une réplique du libram des anciens rois"] = {
1250573,
},
["Récupérer un candélabre du sanctum de la Lumière"] = {
1250574,
},
["Récupérer un tribut aux défunts de la Main d’argent"] = {
1250575,
},
["Récupérer un râtelier d’armes de la Main d’argent"] = {
1250576,
},
["Ardospine perdue dans la phase"] = {
1250578,
},
["Récupérer une bannière de la Tirisgarde"] = {
1250579,
},
["Graine de la nature dévorante"] = {
1250580,
1259351,
},
["Réplication de gelée"] = {
1250584,
},
["Flamme de lien"] = {
1250587,
1283373,
},
["Réservoir de pergélisol"] = {
1250588,
},
["Peste rampante"] = {
1250589,
},
["Remède mycolique"] = {
1250591,
},
["Récupérer une pierre tombale du cap Fondateur"] = {
1250592,
},
["Récupérer une petite pierre tombale du cap Fondateur"] = {
1250593,
},
["Récupérer une haute pierre tombale du cap Fondateur"] = {
1250594,
},
["Récupérer une grande pierre tombale du cap Fondateur"] = {
1250595,
},
["Murmures de l’âme crépusculaire"] = {
1250596,
},
["Cœur du vent"] = {
1250599,
},
["Œil du Vide submergeant"] = {
1250601,
},
["Arbrisseau d’Auberacine"] = {
1250604,
},
["Récupérer un puits du Vide du Conclave de Halo-du-Néant"] = {
1250677,
},
["Récupérer un piédestal du Conclave"] = {
1250678,
},
["Récupérer un puits de lumière de Halo-du-Néant"] = {
1250679,
},
["Récupérer un autel conjuré du Gardien"] = {
1250680,
},
["Récupérer un tome de corruption"] = {
1250681,
},
["Arquevin Grande Réserve de dame Marilin"] = {
1257884,
},
["Collation éternelle"] = {
1250721,
},
["Ombregreffe"] = {
1250729,
},
["Sanctegreffe"] = {
1250731,
},
["Drake thorignir"] = {
1250740,
},
["Étreinte de la nuit"] = {
1250761,
},
["Récupérer un trône de seigneur vrykul"] = {
1250856,
},
["Récupérer un holo-communicateur de la Légion"] = {
1250858,
},
["Récupérer une chaîne suspendue en gangracier"] = {
1250859,
},
["Récupérer une torche gangrenée de la Légion"] = {
1250860,
},
["Récupérer une fosse de corruption"] = {
1250861,
},
["Récupérer un brasero gangrené de la Légion"] = {
1250862,
},
["Ajouter l’affixe Crépuscule de l’infini à la clé mythique"] = {
1250864,
},
["Ajouter l’affixe Voies temporelles matérialisées à la clé mythique"] = {
1250865,
},
["Ajouter l’affixe Reflets crépusculaires à la clé mythique"] = {
1250866,
},
["Pierre de foyer du Cours du temps"] = {
1250878,
},
["Basilic de tellurium"] = {
1250879,
},
["Basilic de gangreschiste"] = {
1250880,
},
["Basilic d’aigue-marine"] = {
1250881,
},
["Traqueffroi illidari"] = {
1250882,
},
["Traquechancre illidari"] = {
1250884,
},
["Noble-bois des Terres-de-Sang"] = {
1250886,
},
["Ensemble : garde-épaules de l’oracle paria du désert"] = {
1250890,
},
["Ensemble : anciennes pèlerines de reshii"] = {
1250891,
},
["Lancer de prospectus"] = {
1250893,
},
["Récupérer une chaîne verticale en gangracier"] = {
1251031,
},
["Récupérer une fourchette interdite"] = {
1251048,
1262486,
},
["Récupérer un chevalet de torture de la Légion"] = {
1251177,
},
["Récupérer une torche gangrenée de seigneur érédar"] = {
1251178,
},
["Récupérer une tapisserie à défenses en cuir"] = {
1251179,
},
["Récupérer une bannière en peau de Tranchevent"] = {
1251180,
},
["Récupérer un autel des flammes corrompues"] = {
1251181,
},
["Récupérer une enclume de sculpte-métal draconique"] = {
1251182,
},
["Récupérer une réplique du marteau de Graphardormu"] = {
1251184,
},
["Récupérer un arrosoir de la Main verte"] = {
1251185,
1262485,
},
["Récupérer un lutrin d’enchères draconique"] = {
1251186,
1262487,
},
["Récupérer un pennon de garde d’obsidienne"] = {
1251187,
1262488,
},
["Récupérer un pennon des Serres-Noires"] = {
1251188,
},
["Récupérer une patte de bélier rôtie"] = {
1251189,
1262489,
},
["Récupérer un chariot de commerce draconique"] = {
1251190,
1262490,
},
["Récupérer une balance d’artisanat"] = {
1251191,
},
["Récupérer un cristal d’enseignement du couvoir Martial"] = {
1251192,
1262491,
},
["Récupérer un ancien appareil weyrn"] = {
1251193,
},
["Aigle de la canopée de Haut-Roc"] = {
1251255,
},
["Sabre-de-mana de givre tellurique"] = {
1251257,
},
["Ajouter l’affixe Fortification tyrannique à la clé mythique"] = {
1251259,
},
["Sabre-de-mana du Puits de la nuit"] = {
1251264,
},
["Sabre-de-mana d’arquebaie"] = {
1251265,
},
["Raie de mana marquée par la corruption"] = {
1251279,
},
["Raie de mana dent-rouge"] = {
1251281,
},
["Raie de mana albinos"] = {
1251283,
},
["Raie de mana lumineuse"] = {
1251284,
},
["Coursier du Crépuscule"] = {
1251295,
},
["Coursoleil doré"] = {
1251297,
},
["Coursier de turquoise"] = {
1251298,
},
["Cauchemar de l’ombre noire"] = {
1251300,
},
["Cheval d’os du triomphe"] = {
1251305,
},
["Cheval d’os du carnage"] = {
1251307,
},
["Cheval d’os de la peste"] = {
1251309,
},
["Cheval d’os de l’oubli"] = {
1251311,
},
["Récupérer un brise-vue de Lune-d’Argent"] = {
1251353,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Decor_Screen02.m2"] = {
1251354,
},
["Récupérer un brise-vue cramoisi en bois clair"] = {
1251355,
},
["Illusion : corruption de sha"] = {
1251395,
},
["Talbuk à longues cornes noir"] = {
1251396,
},
["Foule-ruines grenat"] = {
1251397,
},
["Talbuk sabot-morne à longues cornes"] = {
1251398,
},
["Talbuk argusséen à longues cornes"] = {
1251399,
},
["Talbuk à longues cornes béryl"] = {
1251400,
},
["Plumesol amani"] = {
1251433,
},
["Récupérer une armoire d’apothicaire sans-couronne"] = {
1251442,
},
["Récupérer des fournitures d’apothicaire sans-couronne"] = {
1251443,
},
["Récupérer une bannière sans-couronne"] = {
1251444,
},
["Récupérer une table d’organisation des Sans-Couronne"] = {
1251445,
},
["Récupérer une réplique du creuset des Sans-Couronne"] = {
1251446,
},
["Récupérer un exemplaire volé du Grand livre du sang"] = {
1251447,
},
["Récupérer une bannière du Conclave de Halo-du-Néant"] = {
1251449,
},
["Récupérer une réplique de l’autel de l’Ombre et de la Lumière"] = {
1251450,
},
["Récupérer une copie des Paroles du Conclave"] = {
1251451,
},
["Récupérer un parchemin du Conclave"] = {
1251452,
},
["Récupérer une treille de jardin luxuriant"] = {
1251453,
},
["Récupérer un œuf fongique irisé"] = {
1251454,
},
["Récupérer un œuf à pois irisé"] = {
1251455,
},
["Récupérer un œuf rayé irisé"] = {
1251456,
},
["Récupérer un lustre à floraison printanière"] = {
1251457,
},
["Récupérer une étagère à floraison printanière"] = {
1251458,
},
["Énergie du soleil"] = {
1251504,
},
["Naloki"] = {
1251593,
},
["Récupérer une colonne de cristal cramoisi"] = {
1251604,
},
["Récupérer un noyau de cristal cramoisi"] = {
1251605,
},
["Récupérer un fragment de cristal cramoisi"] = {
1251606,
},
["Mandevent amani"] = {
1251630,
},
["Ensemble : collection sylvestre du village"] = {
1251631,
},
["Ensemble : collection balnéaire du village"] = {
1251633,
},
["Ensemble : collection champêtre du village"] = {
1251635,
},
["Ensemble : collection citadine du village"] = {
1251636,
},
["Récupérer une forge d’artisanat draconique"] = {
1251637,
},
["Récupérer une petite table de bar de Tranchevent"] = {
1251638,
},
["Récupérer un autel élémentaire du Maelström"] = {
1251639,
},
["Récupérer une copie des Paroles du vent et de la terre"] = {
1251640,
},
["Récupérer un piédestal de la sagesse du Maelström"] = {
1251641,
},
["Récupérer des fourrures de long-voyant"] = {
1251642,
},
["Récupérer une bannière du Maelström"] = {
1251643,
},
["Prélèvement de la soie"] = {
1251647,
},
["Récupérer un bougeoir suspendu à cornes"] = {
1251656,
},
["Dindon des hautes-terres"] = {
1251680,
},
["Dinde excentrique"] = {
1251685,
},
["Dinde de guerre aubergine"] = {
1251689,
},
["Dinde adulée"] = {
1251690,
},
["Sylverole chutegivre"] = {
1251697,
},
["Wyrm de mana violet"] = {
1251746,
},
["Sylverole roussalin"] = {
1251762,
},
["Sylverole sombrameau"] = {
1251764,
},
["Sylverole brindelilas"] = {
1251765,
},
["Wyrm de mana bleu"] = {
1251770,
},
["Wyrm de mana courroucé"] = {
1251771,
},
["Wyrm de mana du Vide"] = {
1251782,
},
["Guidon de la compagnie de la Lumière"] = {
1251817,
},
["Cœur de faim ancienne"] = {
1251822,
},
["Courant ascendant d’Akil’zon"] = {
1251827,
},
["Récupérer des morceaux de bois peints"] = {
1251879,
},
["Récupérer une pile de morceaux de bois peints"] = {
1251880,
},
["Récupérer une arche cénarienne"] = {
1251881,
},
["Récupérer une carte de reconnaissance du Cercle terrestre"] = {
1251882,
},
["Récupérer un carillon du Maelström"] = {
1251884,
},
["Ensemble : armure de belliciste forgé en étoffe"] = {
1251895,
},
["Ensemble : armure de belliciste forgé en cuir"] = {
1251896,
},
["Ensemble : cotte de mailles de belliciste forgé"] = {
1251897,
},
["Ensemble : armure de plaques de belliciste forgé"] = {
1251898,
},
["Arsenal : armes de belliciste forgé"] = {
1251899,
},
["Récupérer un sac de voyage de Bel’ameth"] = {
1251901,
},
["Barrière en pierre du Vide"] = {
1251903,
},
["Emerrrgl"] = {
1251934,
},
["Trinquer"] = {
1251943,
},
["Matrice de protection en pierre du Vide"] = {
1251983,
},
["Ensemble : armure de belliciste adulé en étoffe"] = {
1252052,
},
["Ensemble : armure de belliciste adulé en cuir"] = {
1252055,
},
["Ensemble : cotte de mailles de belliciste adulé"] = {
1252056,
},
["Ensemble : armure de plaques de belliciste adulé"] = {
1252057,
},
["Arsenal : armes de belliciste adulé"] = {
1252059,
},
["Ensemble : armure de belliciste astral en étoffe"] = {
1252066,
},
["Ensemble : armure de belliciste astral en cuir"] = {
1252068,
},
["Ensemble : cotte de mailles de belliciste astral"] = {
1252069,
},
["Ensemble : armure de plaques de belliciste astral"] = {
1252070,
},
["Arsenal : armes de belliciste astral"] = {
1252071,
},
["Ensemble : tenue de combat trempée d’écume"] = {
1252090,
},
["Marque de consommation"] = {
1252114,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Structure_Statue01_Mirrored.m2"] = {
1252150,
},
["Cliqueur de mascotte magique"] = {
1252228,
},
["Récupérer un abri de plein air d’Ombrelune"] = {
1252380,
},
["Récupérer un piquet draenique"] = {
1252381,
},
["Récupérer une ottomane draenique"] = {
1252382,
},
["Récupérer un chariot en bois pandaren"] = {
1252384,
1262462,
},
["Récupérer une chope de kafa de commandant"] = {
1252385,
1262467,
},
["Récupérer une chope de kafa en céramique"] = {
1252386,
},
["Récupérer un moulin à kafa de Dalaran"] = {
1252387,
1262471,
},
["Récupérer une tente brodée d’Embarii"] = {
1252395,
},
["Récupérer une table draenique en bois"] = {
1252396,
},
["Récupérer une table draenique carrée"] = {
1252397,
},
["Récupérer une serre d’Ombrelune"] = {
1252398,
},
["Récupérer une étagère murale draenique en bois"] = {
1252399,
},
["Récupérer un râtelier d’armurerie d’Élodor"] = {
1252400,
},
["Récupérer un télescope d’astronome draeneï"] = {
1252401,
},
["Récupérer une lanterne en draenéthyste"] = {
1252402,
},
["Récupérer la mosaïque « Espoir naissant »"] = {
1252403,
},
["Récupérer une petite fontaine de Karabor"] = {
1252441,
},
["Récupérer un tonneau béni par la lune"] = {
1252442,
},
["Récupérer un bassin draenique"] = {
1252443,
},
["Drakefeu azur"] = {
1252638,
},
["Récupérer un siège inclinable de Telredor"] = {
1252639,
},
["Récupérer un grill de Tranchevent"] = {
1252640,
},
["Récupérer un tapis circulaire argusséen"] = {
1252647,
},
["Récupérer une treille de ferme draeneï"] = {
1252648,
},
["Récupérer une clôture draenique"] = {
1252649,
},
["Récupérer un emblème de la bénédiction des Naaru"] = {
1252651,
},
["Récupérer un bougeoir en draenéthyste"] = {
1252652,
},
["Récupérer une grande lampe en draenéthyste"] = {
1252653,
},
["Tome d’entraînement au combat"] = {
1252671,
1253373,
},
["Émetteur cosmique illégal"] = {
1252831,
},
["Aspirateur biologique"] = {
1252797,
},
["Paquet de générosité explosive"] = {
1252822,
},
["Récupérer une carte de commandement de Halo-du-Néant"] = {
1252835,
},
["Récupérer un support d’armes à défenses"] = {
1252836,
},
["Récupérer une treille dentelée d’Orgrimmar"] = {
1252839,
},
["Récupérer un banc couvert de peaux"] = {
1252840,
},
["Apprendre les familiers d’Argent"] = {
1252847,
},
["Récupérer une forge draenique"] = {
1252870,
},
["Récupérer un réverbère en draenéthyste"] = {
1252915,
},
["Récupérer une grande fontaine de Karabor"] = {
1252916,
},
["Récupérer une guirlande lumineuse en draenéthyste"] = {
1252917,
},
["Caisse de reliques vide"] = {
1253042,
},
["Fouille de caisse"] = {
1253043,
},
["Récupérer un regard Aile-de-lune de sentinelle"] = {
1253095,
},
["Récupérer une fontaine gangrenée"] = {
1253096,
},
["Patte de cédraptor flétrie"] = {
1253110,
},
["Idole perdue des hash’ey"] = {
1253111,
},
["Wakrapuku sylvestre"] = {
1253112,
},
["Libram de faucheur du Vide"] = {
1253113,
},
["Effondrement perpétuel de fissure du Vide"] = {
1253114,
},
["Urne de chaos scellée"] = {
1253115,
},
["Calice consacré"] = {
1253117,
1259988,
},
["Calice désacralisé"] = {
1253118,
},
["Ordre de saint châtiment"] = {
1253119,
},
["Souvenir de croisade glorieuse"] = {
1253120,
},
["Dispositif de libération de spores"] = {
1253121,
},
["Grigris d’assurance"] = {
1253122,
},
["Coursier alezan"] = {
1253129,
},
["Coursier de soufre"] = {
1253130,
},
["Engin explosif instable"] = {
1253133,
},
["Récupérer un élément de décoration de test"] = {
1253273,
},
["Rouge d’Elrendar d’Areyn"] = {
1257863,
},
["Rose ricanante de Sheri"] = {
1257892,
},
["Infusion arcanique de Limien"] = {
1257887,
},
["Imitation de Khadgar de Kreynna"] = {
1258410,
},
["Breuvage au melon musqué de Landraelanis"] = {
1257885,
},
["Vision de marche des nuages de Heron"] = {
1256593,
},
["Essence de papillon de Nara"] = {
1257889,
},
["Merlot dansant de Ternesoir"] = {
1257888,
},
["Blanc brillevoile de Vehn"] = {
1257893,
},
["Sabre abyssal"] = {
1253357,
},
["Dualité du Tourment"] = {
1253358,
},
["Fleuret rayonnant"] = {
1253359,
},
["Médaillon de mana instable"] = {
1253360,
},
["Affaire sanguine de Quarelestra"] = {
1257891,
},
["Tient un terratracien"] = {
1253466,
},
["Récupérer un plat de festin des Chants éternels"] = {
1253494,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Food_LargePlatter02.m2"] = {
1253495,
},
["Récupérer un plateau de desserts des Chants éternels"] = {
1253496,
},
["Récupérer des raisins de Brume-d’Or"] = {
1253498,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Food_Meat01.m2"] = {
1253499,
},
["Récupérer une tarte aux baies somptueuse"] = {
1253500,
},
["[DNT] [AUTOGEN] Collect Elegant Silvermoon Dessert Tray - DO NOT USE - duplicate"] = {
1253501,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Food_Cheese01.m2"] = {
1253502,
},
["Chevalière bénie"] = {
1253547,
},
["Réfraction de racine du monde"] = {
1253549,
},
["Bâton de combat neutralisé"] = {
1253550,
1253551,
},
["Récupérer une bannière fongicienne"] = {
1253684,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Decor_Banner02.m2"] = {
1253685,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Storage_Barrel_Fel_01.m2"] = {
1253687,
},
["Récupérer une étagère murale couverte de peaux"] = {
1253706,
},
["Récupérer un chandelier à défenses"] = {
1253713,
},
["Récupérer un bougeoir à défenses"] = {
1253714,
},
["Récupérer un tapis en peau de loup"] = {
1253715,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Furniture_Table01.m2"] = {
1253716,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Lighting_HangingLight01.m2"] = {
1253717,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Lighting_HangingLight02.m2"] = {
1253718,
},
["Récupérer un sac fongicien"] = {
1253719,
},
["Récupérer un chandelier elfe élégant"] = {
1253720,
},
["Récupérer un candélabre doré de Lune-d’Argent"] = {
1253721,
},
["Récupérer une chaise ailée sin’dorei"] = {
1253829,
},
["Récupérer un pot de jardinage en bois"] = {
1253894,
},
["Récupérer une jardinière en bois"] = {
1253895,
},
["Récupérer une clôture du cap Fondateur"] = {
1253896,
},
["Récupérer une clôture longue du cap Fondateur"] = {
1253897,
},
["Récupérer une brouette de Tranchevent"] = {
1253898,
},
["Récupérer un banc de Forgefer orné"] = {
1253922,
},
["Folibri brillant"] = {
1253924,
},
["Folibri éclatant"] = {
1253927,
},
["Glissespore céruléen"] = {
1253929,
},
["Glissespore rougeâtre"] = {
1253938,
},
["Récupérer un tonneau de Boralus"] = {
1254099,
},
["Récupérer une bibliothèque d’eaugure"] = {
1254100,
},
["Récupérer un bureau en bois couvert"] = {
1254101,
},
["Récupérer un bureau en bois solide"] = {
1254102,
},
["Récupérer un sac de kafa torréfié ouvert"] = {
1254104,
1262468,
},
["Récupérer un sac de kafa torréfié scellé"] = {
1254105,
},
["Récupérer une machine à café de Dalaran"] = {
1254106,
},
["Récupérer une cruche trolle purifiée"] = {
1254107,
},
["Collecter un vase en corne amani"] = {
1254108,
},
["Collecter un coupe en corne amani"] = {
1254109,
},
["Récupérer une pergola fongique"] = {
1254110,
},
["Quenottes-des-Mers"] = {
1254162,
},
["Sire Glisselot"] = {
1254201,
},
["May la Poissonnière"] = {
1254207,
},
["Vibriss Lissé"] = {
1254208,
},
["Ève Lève-Flot"] = {
1254212,
},
["Bob Lécailleur"] = {
1254213,
},
["Cristal de gangrecœur instable"] = {
1254339,
1266821,
},
["Terratracien maléficié"] = {
1254376,
},
["Compagnon de Gardienne"] = {
1254381,
},
["Orbe de ravitaillement"] = {
1254752,
},
["Récupérer une chaise rembourrée de l’amirauté"] = {
1254602,
},
["Récupérer une clôture de Boralus"] = {
1254603,
},
["Récupérer un piquet de Boralus"] = {
1254604,
},
["Récupérer une caisse de transport des Portvaillant"] = {
1254605,
},
["Récupérer une petite table Écope & Cabine"] = {
1254606,
},
["Récupérer une grande table Écope & Cabine"] = {
1254607,
},
["Récupérer un chandelier de l’amiral"] = {
1254608,
},
["Récupérer une penderie Écope & Cabine"] = {
1254609,
},
["Récupérer une bibliothèque coque de proue"] = {
1254610,
},
["Récupérer un poulailler de Brennadam"] = {
1254611,
},
["Récupérer une lanterne de l’amirauté en cuivre"] = {
1254612,
},
["Récupérer un broyeur de Brennadam"] = {
1254613,
},
["Récupérer une pompe à eau chantorage"] = {
1254614,
},
["Récupérer un fourneau chantorage"] = {
1254615,
},
["Récupérer un emblème de Tiragarde"] = {
1254616,
},
["Récupérer une étagère de livres de Boralus"] = {
1254617,
},
["Récupérer une étagère de livres double d’eaugure"] = {
1254618,
},
["Récupérer un lit de l’amiral"] = {
1254619,
},
["Récupérer une chaise Écope & Cabine"] = {
1254620,
},
["Récupérer un chandelier à suspension basse de l’amiral"] = {
1254621,
},
["Récupérer une tonnelle pliante de Boralus verte"] = {
1254623,
},
["Bénédiction radieuse"] = {
1254624,
},
["Récupérer une torche encadrée du cap Fondateur"] = {
1254625,
},
["Récupérer une vieille clôture longue du cap Fondateur"] = {
1254626,
},
["Récupérer une vieille clôture du cap Fondateur"] = {
1254627,
},
["Récupérer un piquet du cap Fondateur"] = {
1254628,
},
["Récupérer un vieux piquet du cap Fondateur"] = {
1254629,
},
["Récupérer un moulin à eau du cap Fondateur"] = {
1254630,
},
["Récupérer une clôture brisée du cap Fondateur"] = {
1254632,
},
["Récupérer une vieille clôture brisée du cap Fondateur"] = {
1254633,
},
["Récupérer une assise moelleuse"] = {
1254636,
},
["Embrasement de noyau solaire"] = {
1254638,
1257989,
},
["Récupérer un bassin fongique de jardin luxuriant"] = {
1254639,
},
["Prisme d’éruption solaire"] = {
1254640,
},
["Globule en putréfaction"] = {
1254641,
1257925,
},
["[DNT] Kill Credit - Item Purchased"] = {
1254734,
},
["Fragment de clé de coffre"] = {
1254774,
},
["Fureteur lumecœur"] = {
1254822,
},
["Récupérer un puits chantorage en cuivre"] = {
1254844,
},
["Récupérer un coffre au trésor de Tiragarde"] = {
1254846,
},
["Récupérer un rideau vert de Portvaillant"] = {
1254847,
},
["Récupérer un bougeoir d’eaugure en cuivre"] = {
1254848,
},
["Surprise d’équipement de l’expédition scientifique k’areshi"] = {
1254850,
},
["Récupérer des rideaux maintenus sur la droite en cuir"] = {
1254852,
},
["Lier la clé mythique au donjon Flèche de Coursevent"] = {
1254855,
},
["Récupérer une porte d’entrée du cap Fondateur"] = {
1254859,
},
["Récupérer le tableau « Le grand exarque »"] = {
1254913,
},
["Récupérer le tableau « La forestière du Vide »"] = {
1254914,
},
["Récupérer le tableau « La messagère »"] = {
1254915,
},
["Récupérer le tableau « Le Rédempteur »"] = {
1254916,
},
["Panthère MK-0 prototype mécanique"] = {
1255159,
},
["Panthère MK-0 prototype d’acier"] = {
1255179,
},
["Récupérer un coffre de stockage démoniaque"] = {
1255212,
},
["Récupérer une cloche marine de Boralus"] = {
1255213,
},
["Récupérer un tapis encadré de Dornogal"] = {
1255214,
},
["Récupérer un plan de travail de Lumepierre"] = {
1255215,
},
["Récupérer un siège inclinable de Sourceroc"] = {
1255216,
},
["Récupérer un bain de Sourceroc"] = {
1255217,
},
["Drake de l’Aile-du-Néant de l’étincelle stellaire"] = {
1255246,
},
["Lier la clé mythique au donjon Cavernes de Maisara"] = {
1255252,
},
["Vainqueur couvepeste gangrebrisé"] = {
1255264,
},
["Essence liée à Aln"] = {
1255277,
},
["Lianes chatoyantes enchevêtrées"] = {
1255278,
},
["Lier la clé mythique au donjon Fosse de Saron"] = {
1255365,
},
["Lier la clé mythique au donjon Point-nexus Xenas"] = {
1255396,
},
["Gnôle curative brutale de bastonneur"] = {
1255411,
},
["Lier la clé mythique au donjon Terrasse des Magistères"] = {
1255430,
},
["Tonique de Force pour combat de bastonneur"] = {
1255432,
},
["Tonique d’Agilité pour combat de bastonneur"] = {
1255439,
},
["Tonique d’Intelligence pour combat de bastonneur"] = {
1255440,
},
["Récupérer une torche sur pied du cap Fondateur"] = {
1255442,
},
["Récupérer un pot ficelé de Tranchevent"] = {
1255443,
},
["Récupérer un trône gravé terrestre"] = {
1255445,
},
["Récupérer un banc de Landefrey"] = {
1255446,
},
["Récupérer une bibliothèque de Dornogal"] = {
1255447,
},
["Récupérer une plateforme de repos de la Randonneraie"] = {
1255448,
},
["Druide gangrené forme Aile-du-mépris"] = {
1255451,
},
["Loup-faucon gangrebrisé"] = {
1255456,
},
["Disque de l’archimage gangrebrisé"] = {
1255463,
},
["Compagnon du grand maître gangrebrisé"] = {
1255467,
},
["Destrier du généralissime gangrebrisé"] = {
1255471,
},
["Veilleur de grand prêtre gangrebrisé"] = {
1255475,
},
["Présage gangrebrisé de la lame-de-l’ombre"] = {
1255477,
},
["Tempête gangrebrisée du long-voyant"] = {
1255478,
},
["Destrier de l’effroi de l’âme du Néant gangrebrisée"] = {
1255480,
},
["Wyrm de guerre gangrebrisé"] = {
1255482,
},
["Récupérer une lanterne de Bordechute"] = {
1255490,
},
["Récupérer un siège de Landefrey"] = {
1255491,
},
["Récupérer une table de Landefrey"] = {
1255492,
},
["Récupérer un brasero de Dornogal"] = {
1255493,
},
["Récupérer une lanterne suspendue de Dornogal"] = {
1255494,
},
["Récupérer un bougeoir suspendu de Dornogal"] = {
1255495,
},
["Récupérer un réverbère de sentinelle de la galerie Primaire"] = {
1255496,
},
["Récupérer des étagères murales en chaîne terrestre"] = {
1255714,
},
["Récupérer une tente de rangement de Bordechute"] = {
1255715,
},
["Récupérer une clôture algarie"] = {
1255716,
},
["Récupérer un piquet algari"] = {
1255717,
},
["Récupérer une fontaine de Landefrey"] = {
1255718,
},
["Récupérer des bacs du marché de la Placeforge"] = {
1255719,
},
["Récupérer une caisse de stockage terrestre"] = {
1255720,
},
["Récupérer un coffre de stockage de l’hydromellerie"] = {
1255721,
},
["Récupérer une cible du belligérant terrestre"] = {
1255722,
},
["Récupérer une réplique de nacelle de stase de machine d’éveil"] = {
1255723,
},
["Récupérer un grand tonneau de Gundargaz"] = {
1255724,
},
["Récupérer un tonneau de stockage de l’hydromellerie"] = {
1255725,
},
["Récupérer des roses séchées de Gilnéas"] = {
1255726,
},
["Récupérer une plante grimpante d’Hyjal"] = {
1255727,
1262464,
},
["Récupérer un parchemin rituel zandalari antique"] = {
1255728,
1262465,
},
["Récupérer un fragment de pylône"] = {
1255729,
1262472,
},
["Récupérer une lampe-lune à entrelacs inactive"] = {
1255730,
},
["Récupérer une ancre décorative de Portvaillant"] = {
1255731,
1262476,
},
["Récupérer un lit à baldaquin elfe élégant"] = {
1255732,
},
["Récupérer un coffre elfe orné"] = {
1255733,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Lighting_HangingLight01_Unlit.m2"] = {
1255734,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Lighting_HangingLight02_Unlit.m2"] = {
1255735,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Special_TargetDummy01.m2"] = {
1255736,
},
["Faux de l’Annihilateur gangrebrisée"] = {
1255777,
},
["Clé de l’Arcantina"] = {
1255801,
1258081,
},
["Héliolite rayonnante"] = {
1255804,
},
["Lames corrompues du roi déchu"] = {
1255831,
},
["Récupérer une tente du Reliquaire"] = {
1255873,
},
["[DNT] [AUTOGEN] Collect Horde Warlord's Throne - DO NOT USE - new asset here"] = {
1255874,
},
["Récupérer un trône de seigneur de guerre de la Horde"] = {
1255876,
},
["Récupérer une porte d’entrée de Bel’ameth"] = {
1255877,
},
["Récupérer un aquarium de célébration lunaire"] = {
1255878,
},
["Récupérer un feu de camp de Tirisfal"] = {
1255900,
},
["Récupérer une bougie de chancrefeu"] = {
1255901,
},
["Récupérer une réplique de nacelle de foreuse du désert Grondant"] = {
1255902,
},
["Récupérer un candélabre de Gundargaz"] = {
1255903,
},
["Récupérer un berceau de célébration lunaire"] = {
1255904,
},
["Récupérer un grand traversin de célébration lunaire"] = {
1255905,
},
["Récupérer un traversin de célébration lunaire"] = {
1255906,
},
["Récupérer un brise-vue de célébration lunaire"] = {
1255907,
},
["Faux de l’Annihilateur"] = {
1255968,
1255977,
},
["Récupérer une coiffeuse de célébration lunaire"] = {
1255991,
},
["Récupérer un poudrier de célébration lunaire"] = {
1255992,
},
["Récupérer une boîte en bambou de célébration lunaire"] = {
1255993,
},
["Récupérer un plateau de service à thé de célébration lunaire"] = {
1255994,
},
["Récupérer une tasse à thé de célébration lunaire"] = {
1255995,
},
["Récupérer une théière de célébration lunaire"] = {
1255996,
},
["Récupérer un service à thé de célébration lunaire"] = {
1255997,
},
["Récupérer un vase contenant une branche d’érable de célébration lunaire"] = {
1255998,
},
["Faucon camouflage max 90 à lunette"] = {
1256057,
1269952,
},
["Ensemble : tenue de parade gangrebrisée de commandement sargereï"] = {
1256063,
},
["Ensemble : tenue de parade empreinte de Lumière de commandement sargereï"] = {
1256064,
},
["Ensemble : tenue de parade forgée en enfer de commandement sargereï"] = {
1256065,
},
["Ensemble : tenue de parade marquée par le Vide de commandement sargereï"] = {
1256066,
},
["Illusion : fracasse-gangrène"] = {
1256110,
},
["Ensemble : munitions de chasse mörgestran"] = {
1256149,
},
["Ensemble : carquois de Coursevent"] = {
1256152,
},
["Arsenal : armes de chevalerie gangreforgée"] = {
1256156,
},
["Ensemble : mantelet du Puits de la nuit"] = {
1256159,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_RopeHanging03_NonAnimated.m2"] = {
1256285,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_RopeHanging06_NonAnimated.m2"] = {
1256286,
1262493,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_StringlightsHanging03_NonAnimated.m2"] = {
1256287,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Defense_Spear01.m2"] = {
1256289,
},
["Récupérer une hache rudimentaire purifiée"] = {
1256290,
},
["Récupérer une table pierre-profonde vénérée"] = {
1256291,
},
["[DNT] [AUTOGEN] Collect 12PM_Primitive_Furniture_Bed01.m2"] = {
1256292,
},
["Pixiu de bon augure"] = {
1256380,
},
["L’œuf éternel"] = {
1256391,
},
["Add NYI 12PH_Opulent_INE01_Partition_Pillar.wmo to storage"] = {
1256398,
},
["Add NYI 12PH_Opulent_INE01_Partition_W_L.wmo to storage"] = {
1256399,
},
["Add NYI 12PH_Opulent_INE01_Partition_W_S.wmo to storage"] = {
1256400,
},
["Add NYI 12PH_Opulent_INE01_Partition_W_L_Arch.wmo to storage"] = {
1256401,
},
["[DNT] [AUTOGEN] Collect 12PH_Opulent_INE01_Partition_Pillar.wmo - DO NOT USE - unfinished"] = {
1256411,
},
["[DNT] [AUTOGEN] Collect 12PH_Opulent_INE01_Partition_W_L.wmo - DO NOT USE - unfinished"] = {
1256412,
},
["[DNT] [AUTOGEN] Collect 12PH_Opulent_INE01_Partition_W_S.wmo - DO NOT USE - unfinished"] = {
1256414,
},
["[DNT] [AUTOGEN] Collect 12PH_Opulent_INE01_Partition_W_L_Arch.wmo - DO NOT USE - unfinished"] = {
1256416,
},
["[DNT] [AUTOGEN] Collect 12PH_Opulent_IBE01_Partition_W_L.wmo - DO NOT USE - duplicate"] = {
1256418,
},
["[DNT] [AUTOGEN] Collect 12PH_Opulent_IBE01_Partition_W_S.wmo - DO NOT USE - duplicate"] = {
1256420,
},
["Récupérer un banc couvert élégant"] = {
1256430,
},
["Récupérer un banc sculpté élégant"] = {
1256432,
},
["Récupérer une grande bibliothèque elfe"] = {
1256434,
},
["Récupérer une réplique de l’Espoir du ciel"] = {
1256436,
},
["[DNT] [AUTOGEN] Collect 11WE_WildElves_Decor_HangingBanner03.m2"] = {
1256438,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Crafting_Forge01.m2 - DUPLICATE do not use"] = {
1256440,
},
["Récupérer des rideaux de Lune-d’Argent attachés"] = {
1256442,
},
["Récupérer une fontaine de Voileracine"] = {
1256444,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Navigation_FenceCapper01.m2 - DUPLICATE do not use"] = {
1256447,
},
["Récupérer un couvercle de sarcophage amani exhumé"] = {
1256448,
},
["Récupérer une étagère murale haranir en cuir"] = {
1256450,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_Jug01.m2"] = {
1256452,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone01.m2"] = {
1256459,
},
["Récupérer un bogue de spores rutaani"] = {
1256461,
},
["Récupérer un sarcophage maudit par le rituel"] = {
1256463,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_WallShelf01.m2"] = {
1256465,
},
["Récupérer une cuve de sarcophage amani exhumé"] = {
1256467,
},
["Récupérer un petit siège rembourré élégant"] = {
1256473,
},
["Récupérer une pierre tombale sin’dorei magistrale"] = {
1256475,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone05.m2"] = {
1256477,
},
["Récupérer une pierre d’honneur sin’dorei"] = {
1256479,
},
["Récupérer une pierre d’honneur en diamant"] = {
1256482,
},
["Récupérer un bureau elfe élégant"] = {
1256484,
},
["Récupérer une bibliothèque elfe sculptée"] = {
1256487,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Furniture_Table01.m2"] = {
1256488,
},
["Récupérer un banc elfe majestueux"] = {
1256489,
},
["Collect Sunsmoke Censer DEPRECATED DONT USE"] = {
1256490,
},
["Récupérer un siège solfurie brodé"] = {
1256491,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Furniture_FancyChair01.m2 - DUPLICATE do not use"] = {
1256492,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Storage_Barrel01.m2 - DUPLICATE do not use"] = {
1256493,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Storage_Barrel01_Open.m2"] = {
1256494,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Navigation_Fence01.m2 - DUPLICATE do not use"] = {
1256495,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_Chandelier01.m2 - DUPLICATE do not use"] = {
1256496,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Furniture_Bed01.m2 - DUPLICATE do not use"] = {
1256497,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_LanternHanging04.m2 - DUPLICATE do not use"] = {
1256498,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone06.m2"] = {
1256499,
},
["Récupérer une cuve racinaire"] = {
1256500,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Navigation_Signpost01.m2"] = {
1256501,
},
["Récupérer un panneau d’Harandar"] = {
1256502,
},
["Bouteille de plongée usagée"] = {
1256521,
},
["Shadowlands Timewalking Marker"] = {
1256534,
},
["Récupérer un coffre thalassien"] = {
1256587,
},
["Récupérer un narguilé d’Astalor"] = {
1256588,
},
["Récupérer une bouteille de rouge millésime 590 de Quel’Lithien de décoration"] = {
1256589,
},
["Récupérer un porte-voix de l’académie thalassienne"] = {
1256590,
},
["Récupérer un présentoir à vin sin’dorei"] = {
1256591,
},
["Récupérer une garde-robe de Comté-de-l’Or"] = {
1256595,
},
["Récupérer une tente de plein air iskaarienne"] = {
1256596,
},
["Récupérer une enclume de forge iskaarienne"] = {
1256597,
},
["Récupérer une marmite iskaarienne"] = {
1256598,
},
["Récupérer une lampe-poisson suspendue iskaarienne"] = {
1256599,
},
["Récupérer une lanterne suspendue iskaarienne"] = {
1256600,
},
["Récupérer une lanterne sur pied iskaarienne"] = {
1256601,
},
["Récupérer un brûle-encens méditatif rohart"] = {
1256602,
},
["Récupérer un panier de pêche au crabe rohart"] = {
1256603,
},
["Récupérer un établi iskaarien orné de fourrures"] = {
1256604,
},
["Récupérer un sac postal rohart"] = {
1256605,
},
["Récupérer une théière à ailerons iskaarienne"] = {
1256606,
},
["Récupérer un plateau de charcuterie iskaarien"] = {
1256607,
},
["Récupérer une marmite de soupe légendaire de Gros Kinook"] = {
1256608,
},
["Récupérer une arche d’Iskaara"] = {
1256609,
},
["Récupérer une lance orque griffée"] = {
1256610,
},
["Récupérer une peau de sabot-fourchu"] = {
1256611,
},
["Récupérer l’Histoire des chefs de guerre abîmée"] = {
1256612,
},
["Récupérer une tapisserie vulpérine sablonneuse"] = {
1256613,
},
["Récupérer un bougeoir papillon de jardin luxuriant"] = {
1256614,
},
["Récupérer une couronne à floraison printanière"] = {
1256615,
},
["Arsenal : épées mo’arg"] = {
1256620,
},
["Arsenal : faux d’os"] = {
1256623,
},
["Arsenal : masses immortelles"] = {
1256624,
},
["Arsenal : cornes-masses mo’arg"] = {
1256625,
},
["Arsenal : gemmes des Draeneï sancteforge"] = {
1256626,
},
["Chasseur-phasique cobalt"] = {
1256677,
},
["Pierre éternelle"] = {
1256686,
},
["Vestige suintant de la divinité ineffable"] = {
1256790,
},
["Ensemble : armure de bataille du profanateur de mondes"] = {
1256805,
},
["Récupérer un petit placard en bois"] = {
1256806,
},
["Récupérer une cuisinière à charbon"] = {
1256807,
},
["Récupérer une bassine en bois solide"] = {
1256808,
},
["Récupérer une baignoire en bois solide"] = {
1256809,
},
["Ensemble : armure de bataille de lance-gangrène zélés"] = {
1256810,
},
["Récupérer une tente de produits artisanaux"] = {
1256818,
},
["Récupérer un verre en cristal des Chants éternels"] = {
1256819,
},
["Récupérer un rouge millésime 590 de Quel’Lithien"] = {
1256820,
},
["Récupérer le tableau « Lune-d’Argent en été »"] = {
1256821,
},
["Récupérer le tableau « Dernier jour du semestre »"] = {
1256822,
},
["Récupérer le tableau « Pont surplombant des eaux calmes »"] = {
1256823,
},
["Récupérer le tableau « Portrait de famille »"] = {
1256824,
},
["Récupérer le tableau sans cadre « Brunch et un livre »"] = {
1256825,
},
["Récupérer le tableau « Chants éternels en fleurs »"] = {
1256826,
},
["Récupérer le tableau « Force de la nature »"] = {
1256827,
},
["Récupérer le tableau sans cadre « Protection de la rivière »"] = {
1256828,
},
["Récupérer le tableau sans cadre « Isolation »"] = {
1256829,
},
["Récupérer le tableau sans cadre « Protection déchue »"] = {
1256830,
},
["Récupérer le tableau sans cadre « Chants éternels automnaux »"] = {
1256831,
},
["Récupérer le tableau sans cadre « Reconquête »"] = {
1256832,
},
["Récupérer le tableau « Brunch et un livre »"] = {
1256833,
},
["Récupérer le tableau « Chants éternels automnaux »"] = {
1256834,
},
["Récupérer le tableau « Isolation »"] = {
1256835,
},
["Récupérer le tableau « Reconquête »"] = {
1256836,
},
["Récupérer le tableau « La Lumière fleurit »"] = {
1256837,
},
["Récupérer le tableau « Protection déchue »"] = {
1256838,
},
["Récupérer le tableau « Protection de la rivière »"] = {
1256839,
},
["Bouteille de plongée éprouvée"] = {
1256868,
},
["Bouteille de souffle de Nalorakk"] = {
1256869,
},
["Jointures renforcées"] = {
1256871,
},
["Graisse des profondeurs"] = {
1256872,
},
["Ailerons des fosses de Pahk"] = {
1256873,
},
["Regard de prophète d’Aln"] = {
1256896,
},
["Charogne calamiteuse"] = {
1257058,
},
["Dragonnet de l’étincelle stellaire"] = {
1257069,
},
["Récupérer une bannière vulpérine sablonneuse"] = {
1257070,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Crafting_WeaponRack01.m2"] = {
1257071,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Crafting_WeaponRack01_Empty.m2"] = {
1257072,
},
["Récupérer un marteau rudimentaire purifié"] = {
1257073,
},
["Récupérer une toile vierge"] = {
1257074,
},
["Récupérer le tableau sans cadre « La Lumière fleurit »"] = {
1257075,
},
["Récupérer une caisse en bois robuste ouverte"] = {
1257077,
},
["Charogne convalescente"] = {
1257081,
},
["Insigne des îles Brisées"] = {
1257179,
},
["Canvas Vendor Unlock [DNT]"] = {
1257276,
},
["Récupérer un chevalet d’artisanat sin’dorei"] = {
1257513,
},
["Souvenir de défis d’époque"] = {
1257555,
},
["Vernis astral de conquérant"] = {
1257668,
},
["Laque astrale de conquérant"] = {
1257669,
},
["Récupérer un petit lit à défenses d’Orgrimmar"] = {
1257688,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Furniture_Table02.m2"] = {
1257689,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Structure_Cage01.m2"] = {
1257690,
},
["Récupérer une porte tissée de racines"] = {
1257691,
},
["KC: Eagle Feather Collected (DNT)"] = {
1257719,
},
["Réplique d’Exodar"] = {
1257742,
},
["Étalage de Lune-d’Argent"] = {
1259659,
},
["Récupérer un marteau de forge de Tranchevent"] = {
1257929,
},
["Récupérer une pioche de minage de Tranchevent"] = {
1257930,
},
["Récupérer une scie à main de bûcheronnage de Tranchevent"] = {
1257931,
},
["Récupérer un burin d’artisanat de Tranchevent"] = {
1257932,
},
["Récupérer une pelle de péon de Tranchevent"] = {
1257933,
},
["Récupérer une valve à vapeur triple-testée"] = {
1257951,
},
["Récupérer des plans de science folle"] = {
1257952,
},
["Récupérer des câbles électriques de sécurité"] = {
1257953,
},
["Récupérer une console de contrôle de Mécagone"] = {
1257954,
},
["Récupérer un levier grippé"] = {
1257955,
},
["Récupérer un levier pro turbo à double action"] = {
1257956,
},
["Récupérer une jauge mécanique"] = {
1257957,
},
["Récupérer une double jauge mécanique"] = {
1257958,
},
["Récupérer des pistons animés"] = {
1257959,
},
["Récupérer une courroie solide"] = {
1257960,
},
["Récupérer une lanterne à lumière bleue"] = {
1257961,
},
["Récupérer un dispositif mécanique Z-205"] = {
1257962,
},
["Récupérer un écrou de machine bien huilé"] = {
1257963,
},
["Récupérer une paire de câbles électriques improvisés"] = {
1257964,
},
["[DNT] [AUTOGEN] Collect Gnomeregan Recyli-Kiln - DO NOT USE - duplicate"] = {
1257965,
},
["Récupérer une station de recharge miniature"] = {
1257966,
},
["Récupérer un dispositif de maintenance et de stockage galvanique"] = {
1257967,
},
["Récupérer une chaise suspendue à floraison printanière"] = {
1257968,
},
["[DNT] [AUTOGEN] Collect Sandy Vulpera Banner - do not use - duplicate"] = {
1258211,
},
["Récupérer une petite table carrée de Tranchevent"] = {
1258212,
},
["Récupérer un crâne convoité de champion ogre"] = {
1258213,
},
["[DNT] Count Loot"] = {
1258271,
},
["Litanie de courroux lumaveuglé"] = {
1258275,
},
["Flambeau de courroux lumaveuglé"] = {
1258283,
},
["Récupérer une hache de déboisement de Tranchevent"] = {
1258421,
},
["Saturateur du Vide instable"] = {
1258535,
},
["Céleste sabot-tonnerre"] = {
1258573,
},
["Céleste tempête-d’or"] = {
1258574,
},
["Tempête menaçante"] = {
1258768,
1258769,
1258770,
1258771,
},
["Ensemble : tenue de combat de haut garde du triumvirat"] = {
1258612,
},
["Ensemble : vêtements du conservatorium oublié"] = {
1258614,
},
["Ensemble : tenue de parade de cherche-lumière d’Érédath"] = {
1258617,
},
["Recommandation de la cour des Moissonneurs"] = {
1258627,
},
["Recommandation de l’Hallali"] = {
1258629,
},
["Recommandation de l’Armée immortelle"] = {
1258631,
},
["Recommandation des Transcendés"] = {
1258633,
},
["Recommandation de Ve’nari"] = {
1258634,
},
["Recommandation des Confirmés"] = {
1258635,
},
["Recommandation de la cour de la Nuit"] = {
1258636,
},
["Recommandation de la cour des Braises"] = {
1258637,
},
["Recommandation des Maîtres des sutures"] = {
1258642,
},
["Récupérer un brise-vue mécanique inefficace"] = {
1258643,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_RopeHanging02_NonAnimated.m2"] = {
1258644,
1262492,
},
["Recommandation de Marasmius"] = {
1258645,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Cooking_BBQRoaster01.m2"] = {
1258646,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Cooking_Plate01.m2"] = {
1258647,
},
["Recommandation de l’Avancée de la mort"] = {
1258648,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Crafting_Canvas09.m2"] = {
1258650,
},
["Récupérer le tableau « Lanterne des Chants éternels »"] = {
1258651,
},
["Recommandation du Codex des archivistes"] = {
1258652,
},
["Recommandation des Éclairés"] = {
1258653,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_Chandelier01_Void.m2"] = {
1258654,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_LanternHanging04_Void.m2"] = {
1258655,
},
["Lumière du crescendo cosmique"] = {
1258672,
},
["Thé de fleur-fantôme au fruit solaire"] = {
1258850,
},
["Assistant de P.O.S.T.E."] = {
1258852,
},
["Récupérer une fenêtre tissée de racines"] = {
1258864,
},
["Collect [DNT] [AUTOGEN] 12XP_Generic_Furniture_Canvas01.m2"] = {
1258871,
},
["Collect [DNT] [AUTOGEN] 12XP_Generic_Furniture_Canvas04.m2"] = {
1258875,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Special_EnergyFocus01.m2"] = {
1258896,
},
["Récupérer un grand belvédère de Tranchevent"] = {
1258902,
},
["Taeshalach"] = {
1258970,
},
["Becrugueux"] = {
1258975,
},
["Arsenal : lances d’Odyn"] = {
1258983,
},
["Bandelettes de folie cosmique"] = {
1259103,
1259153,
},
["Récupérer une lampe suspendue de mécanicien de Terremine"] = {
1259136,
},
["Récupérer un bougeoir d’allée de Terremine"] = {
1259137,
},
["Récupérer un tonneau de Lune-d’Argent"] = {
1259138,
},
["Récupérer un pommier d’Elwynn"] = {
1259139,
},
["Récupérer un pommier du cap Fondateur"] = {
1259161,
},
["Récupérer un pointeur à ressorts"] = {
1259162,
},
["Récupérer une fontaine ancestrale de Zul’Aman"] = {
1259163,
},
["Récupérer un puits amani"] = {
1259164,
},
["Récupérer une lampe de table élégante"] = {
1259165,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Cooking_Bowl01.m2"] = {
1259166,
},
["Récupérer un jonc troll purifié"] = {
1259167,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_KnickKnack05.m2"] = {
1259168,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Candle02.m2"] = {
1259169,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Candle03.m2"] = {
1259170,
},
["Récupérer une tour de Tesla gnome"] = {
1259251,
},
["Récupérer une sacoche à fermoir lunaire"] = {
1259252,
},
["Récupérer une lampe de table de l’Incontinental"] = {
1259253,
},
["Ultime regard de Vaelgor"] = {
1259293,
},
["Récupérer un chandelier en fer de Tranchevent"] = {
1259312,
},
["Ruban de l’Arpenteur des ombres"] = {
1259314,
},
["Récupérer un chandelier en fer à suspension basse de Tranchevent"] = {
1259315,
},
["Récupérer une petite treille dentelée d’Orgrimmar"] = {
1259316,
},
["Récupérer un canoë des rivages de Tranchevent"] = {
1259320,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Defense_Banner01.m2"] = {
1259321,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Storage_Urn01.m2"] = {
1259322,
},
["Récupérer une urne antique purifiée"] = {
1259323,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Defense_Banner02.m2"] = {
1259324,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Furniture_Table02.m2"] = {
1259325,
},
["Ensemble : tenue de parade plumefeu"] = {
1259428,
},
["Ensemble : ailes de fée fléchetteuse"] = {
1259430,
},
["Ensemble : observateur céleste"] = {
1259468,
},
["Piège réarmé"] = {
1259472,
1259706,
},
["Collection : ailes de l’éveil"] = {
1259474,
},
["Collection : sacoquilles de bébés murlocs"] = {
1259484,
},
["Ombre du requiem empyréen"] = {
1259518,
},
["Récupérer des gants de champion bastonneur"] = {
1259617,
},
["Frénésie florale"] = {
1259660,
},
["Cheval de bac à sable"] = {
1259687,
},
["Récupérer un siège orné de gemmes de Lune-d’Argent"] = {
1259841,
},
["Récupérer un banc de Lune-d’Argent"] = {
1259843,
},
["Récupérer un piquet de Lune-d’Argent"] = {
1259844,
},
["Récupérer une couchette sin’dorei"] = {
1259847,
},
["Récupérer une porte d’entrée des rivages de Tranchevent"] = {
1259849,
},
["[DNT] [AUTOGEN] Collect Legion's Fel Brazier - DO NOT USE - new asset in place"] = {
1259919,
},
["Chat saluant chanceux"] = {
1259999,
},
["Fixer toutes les compétences de métier à 100"] = {
1260024,
},
["Polyèdre pentaurique du professeur"] = {
1260050,
},
["Récupérer un bougeoir draconique"] = {
1260067,
},
["Récupérer un four de Valdrakken"] = {
1260068,
},
["Récupérer un bassin de scribe draconique"] = {
1260069,
},
["Récupérer un grimoire des cinq Vols"] = {
1260070,
},
["Récupérer une clôture de Lune-d’Argent"] = {
1260071,
},
["Récupérer une porte d’entrée de Lune-d’Argent"] = {
1260072,
},
["Récupérer une caisse de stockage couverte de rouille ouverte"] = {
1260218,
},
["Récupérer des restes de repas à emporter de Terremine"] = {
1260219,
},
["Récupérer une défense sur pied de Tranchevent"] = {
1260220,
},
["Récupérer un lit en pierre de Kharanos"] = {
1260221,
},
["Récupérer un réverbère ombreforge"] = {
1260222,
},
["Récupérer une penderie naine ornée"] = {
1260241,
},
["Idole grenouille cracheuse fétide"] = {
1260244,
},
["Poudre d’embellissement infaillible d’Eskrokar"] = {
1260254,
},
["Insigne iridescent de capitaine des forestiers"] = {
1260265,
},
["Coup piégé de frappe-argent"] = {
1260266,
},
["Récupérer un goulash qalashi"] = {
1260274,
},
["Récupérer un encensoir fume-soleil"] = {
1260275,
},
["Récupérer un siège de terrasse de Tranchevent"] = {
1260276,
},
["Récupérer un pendentif troll purifié"] = {
1260280,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_RopeKnot01.m2"] = {
1260281,
},
["Rampant du bosquet non corrompu"] = {
1260354,
},
["Écho d’Aln’sharan"] = {
1260356,
},
["Récupérer un siège en pierre ombreforge"] = {
1260360,
},
["[DNT] [AUTOGEN] Collect Kharanos Stone Bed - DO NOT USE - new asset present"] = {
1260361,
},
["Récupérer un brasero de signal de Trêve-Ailée"] = {
1260363,
},
["Récupérer une lampe suspendue de Valdrakken"] = {
1260364,
},
["Récupérer un réverbère de Valdrakken"] = {
1260365,
},
["Récupérer un chaudron suspendu de Valdrakken"] = {
1260366,
},
["Vision du Néant"] = {
1260459,
},
["Graine rutaani verdoyante"] = {
1260483,
},
["Plume rayonnante"] = {
1260592,
1265806,
},
["Écaille-d’effroi de tristegerbe"] = {
1260627,
1260633,
},
["Récupérer une forge de Hurlevent"] = {
1260651,
},
["Récupérer des archives de la Tirisgarde invoquées"] = {
1260652,
},
["Récupérer une tente illidari"] = {
1260653,
},
["Récupérer une réplique du marteau de Khaz’goroth"] = {
1260654,
},
["Récupérer une grande bougie de la Légion"] = {
1260655,
},
["Récupérer une petite bougie de la Légion"] = {
1260656,
},
["Récupérer une réplique de la chronique des âges"] = {
1260657,
},
["Récupérer une fontaine sculptée de l’arcan’dor"] = {
1260659,
},
["Récupérer une fontaine de la Nocteflèche"] = {
1260660,
},
["Récupérer une fontaine de jardin de magistrice"] = {
1260661,
},
["Récupérer un mannequin d’entraînement de Lune-d’Argent"] = {
1260663,
},
["Récupérer une amulette trolle purifiée"] = {
1260664,
},
["Récupérer un cube horadrique de Sanctuaire"] = {
1260747,
},
["Arc de compétition thalassienne"] = {
1260760,
},
["Babiole de régisseur"] = {
1260784,
},
["Marque de purotin misérable"] = {
1260864,
},
["Récupérer un réverbère fumant"] = {
1260891,
},
["Récupérer une caisse ficelée gilnéenne"] = {
1260897,
},
["Récupérer une petite table gilnéenne"] = {
1260901,
},
["Récupérer une réplique du grimoire des reliques interdites"] = {
1260903,
},
["Récupérer un rouleau de joaillerie taurène"] = {
1260911,
},
["Collect [DNT] Tauren Soup Pot - do not use - new asset"] = {
1260912,
},
["Récupérer un chandelier de guerre zandalari"] = {
1260915,
},
["Récupérer une tapisserie pentagonale de Valdrakken"] = {
1260926,
},
["Récupérer un râtelier à outils d’artisanat amani"] = {
1260927,
},
["Récupérer un chaudron bouillecœur hash’ey"] = {
1260928,
},
["Récupérer un tournebroche de chasseur à la lance amani"] = {
1260929,
},
["Récupérer un chaudron amani vide"] = {
1260930,
},
["Récupérer l’idole taillée de Nalorakk, Loa de la guerre"] = {
1260931,
},
["Récupérer une bannière de la tribu amani"] = {
1260932,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Incense01.m2"] = {
1260933,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Structure_SmallTent01.m2"] = {
1260934,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Structure_Awning02.m2"] = {
1260935,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Structure_SmallTent02.m2"] = {
1260936,
},
["Récupérer l’idole taillée de Jan’alai, Loa du feu"] = {
1260978,
},
["Récupérer un chaudron amani bouillonnant"] = {
1260979,
},
["Tonneau de vin"] = {
1260985,
},
["Forge de Mur-de-Givre"] = {
1260987,
},
["Râtelier d’armes rochenoires"] = {
1260988,
},
["Brasero de signal ancestral"] = {
1260990,
},
["Guirlande lumineuse en draenéthyste"] = {
1261008,
},
["Télescope d’astronome draeneï"] = {
1261025,
},
["Table d’architecte de Mur-de-Givre"] = {
1261027,
},
["Brasero élevé de Mur-de-Givre"] = {
1261032,
},
["Caisse de transport en bois"] = {
1261045,
},
["Tonneau ficelé orc"] = {
1261066,
},
["Bassin draenique"] = {
1261071,
},
["Bougeoir en draenéthyste"] = {
1261075,
},
["Lits superposés rochenoires"] = {
1261081,
},
["Récupérer une bannière des Exilés en bronze"] = {
1261084,
},
["Récupérer une enclume de forge draeneï"] = {
1261085,
},
["Récupérer une holo-estrade draeneï"] = {
1261086,
},
["Récupérer un holo-chemin draeneï"] = {
1261087,
},
["Récupérer une forge en cristal draeneï"] = {
1261088,
},
["Récupérer une enclume runique de Dalaran"] = {
1261089,
},
["Récupérer une potion noire à bouchon"] = {
1261090,
},
["Récupérer une fourche gilnéenne"] = {
1261091,
},
["Récupérer une cornue d’alchimiste pandarène"] = {
1261092,
},
["Récupérer un chaudron orc gangresang"] = {
1261093,
},
["Récupérer un bassin de clairvoyance étoilé"] = {
1261094,
},
["Récupérer une lampe bouteille de Boralus"] = {
1261096,
},
["Récupérer une cargaison de bouteilles zandalari"] = {
1261097,
},
["Récupérer un bassin de méditation d’aspirant"] = {
1261098,
},
["Récupérer un calice venthyr orné de joyaux"] = {
1261099,
},
["Récupérer un gland d’anima protégé par le voile"] = {
1261100,
},
["Récupérer des bougies en malsuif"] = {
1261101,
},
["Récupérer une bouteille d’élixir de dragon"] = {
1261102,
},
["Récupérer une tapisserie des cinq Vols"] = {
1261103,
},
["Lit de camp orc"] = {
1261122,
},
["Raie-tempête renforcée"] = {
1261155,
},
["Récupérer une console stellaire de l’Aldor"] = {
1261194,
},
["Récupérer une marque de l’œil des mages"] = {
1261195,
},
["Récupérer un réservoir de feu du Crépuscule"] = {
1261196,
},
["Récupérer une lampe de table pandarène"] = {
1261197,
},
["Récupérer un brasero mogu intense"] = {
1261198,
},
["Récupérer une bouteille d’anima venthyr"] = {
1261199,
},
["Récupérer un puits couvert de Tranchevent"] = {
1261200,
},
["Récupérer un établi d’apothicaire"] = {
1261201,
},
["Récupérer un portail postal de Siffletimbre"] = {
1261204,
},
["Récupérer une cornue d’alchimiste nérubienne"] = {
1261205,
},
["Tapis circulaire argusséen"] = {
1261231,
},
["Lit de Karabor"] = {
1261232,
},
["Faucon-dragon embrasé"] = {
1261291,
},
["Faucon-dragon olivine"] = {
1261293,
},
["Faucon-dragon ombreux"] = {
1261296,
},
["Faucon-dragon cramoisi"] = {
1261298,
},
["Faucon-dragon cobalt"] = {
1261302,
},
["Serre-tranchante amani"] = {
1261316,
},
["Faucon-pérégrin de Lune-d’Argent cramoisi"] = {
1261322,
},
["Faucon-pérégrin céruléen"] = {
1261323,
},
["Persécuteur brutobscure"] = {
1261332,
},
["Défenseur de Fulgarion maîtrisé"] = {
1261334,
},
["Orgueil de la Traque"] = {
1261336,
},
["Ire de la Traque"] = {
1261337,
},
["Cauchemar de la Traque"] = {
1261338,
},
["Fouisseur amani béni"] = {
1261348,
},
["Gigamanidé"] = {
1261349,
},
["Pango fanécorce"] = {
1261351,
},
["Ours amani béni"] = {
1261357,
},
["Ours de guerre ancestral"] = {
1261360,
},
["Matriarche ourse de guerre fanécorce"] = {
1261362,
},
["Ours maléficieux amani"] = {
1261369,
},
["Destrier écarlate délaissé"] = {
1261391,
},
["[DNT] Fish Pickup"] = {
1261428,
},
["Récupérer une icône en cristal naaru"] = {
1261465,
},
["Récupérer le conte de l’avant-dernier roi-liche"] = {
1261467,
},
["Récupérer un grand brasero d’Élune"] = {
1261468,
},
["Récupérer un cœur obscur de Galakrond drainé"] = {
1261469,
},
["Récupérer un parchemin de la chute de K’aresh"] = {
1261470,
},
["Récupérer un tome de survie"] = {
1261473,
},
["Récupérer une paire de pavés en ardoise"] = {
1261477,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Structure_Awning01.m2"] = {
1261486,
},
["Récupérer un focalisateur d’énergie de Lune-d’Argent"] = {
1261488,
},
["Pantoufles de compétition thalassienne en tissu"] = {
1261490,
},
["Claquettes de compétition thalassienne en cuir"] = {
1261491,
},
["Bottelettes de compétition thalassienne en mailles"] = {
1261492,
},
["Protège-pieds de compétition thalassienne en plaques"] = {
1261493,
},
["Récupérer un pavé en ardoise"] = {
1261506,
},
["Récupérer une fenêtre en bois renforcée de fer"] = {
1261507,
},
["Récupérer un chemin pavé en ardoise"] = {
1261508,
},
["Récupérer un trio de pavés en ardoise"] = {
1261510,
},
["Récupérer une pierre de gué de Suramar"] = {
1261511,
},
["Récupérer une torche de guerre zandalari"] = {
1261513,
},
["Récupérer un coin repas du pavillon du Traqueur"] = {
1261514,
},
["Récupérer une réplique de la saga des Valarjar"] = {
1261515,
},
["Récupérer un cadre de conteur tauren"] = {
1261516,
},
["Récupérer le tableau « Portrait de l’artiste en jeune Gobeline »"] = {
1261517,
},
["Récupérer un brasero de guerre zandalari"] = {
1261518,
},
["Récupérer un cadre de tannerie de Haut-Roc"] = {
1261523,
},
["Récupérer une bannière de Corne-Céleste"] = {
1261524,
},
["Justice de la Lumière"] = {
1309762,
},
["Récupérer la tapisserie « Unité des épines »"] = {
1261527,
},
["Récupérer une lampe à lave du Maelström"] = {
1261528,
},
["Récupérer une bouteille en verre de Bois-du-Bûcher"] = {
1261529,
},
["Récupérer un râtelier de pêche de la baie de Baradin"] = {
1261533,
},
["Récupérer une lampe à fumée"] = {
1261537,
},
["Récupérer une lampe à fumée sur pied"] = {
1261538,
},
["Récupérer un tonneau gilnéen fermé"] = {
1261539,
},
["Récupérer un bougeoir sin’dorei orné"] = {
1261542,
},
["Récupérer une forge d’artisanat sin’dorei"] = {
1261544,
},
["Récupérer une fontaine en flèche de Lune-d’Argent"] = {
1261545,
},
["Récupérer un chandelier orné de joyaux de Lune-d’Argent"] = {
1261547,
},
["Récupérer un siège solfurie doré"] = {
1261548,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Storage_Sack02.m2"] = {
1261550,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Structure_SmallTent03.m2"] = {
1261551,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Storage_Sack01.m2"] = {
1261552,
},
["Collect [DNT] [AUTOGEN] 12XP_Generic_Furniture_Canvas03.m2"] = {
1261557,
},
["Collect [DNT] [AUTOGEN] 12XP_Generic_Furniture_Canvas02.m2"] = {
1261561,
},
["Aigle pluminfâme maléficié"] = {
1261576,
},
["Griffentaille vorace"] = {
1261579,
},
["Griffentaille insatiable"] = {
1261583,
},
["Griffentaille rôdeur"] = {
1261584,
},
["Griffentaille frénétique"] = {
1261585,
},
["Lézard mordeur vicieux"] = {
1261629,
1261648,
},
["Lycodrac de bronze"] = {
1261668,
},
["Aquilon de bronze"] = {
1261671,
},
["Mini houiller"] = {
1261676,
},
["Mouche nécrophage de bronze"] = {
1261677,
},
["Tombaile de bronze"] = {
1261681,
},
["[DNT] Infinite Knowledge"] = {
1270148,
},
["Mini cendreuse"] = {
1261687,
},
["Ensemble : conquête ardente"] = {
1261729,
},
["Récupérer la publicité « Ce machin dont vous avez toujours rêvé »"] = {
1261767,
},
["Récupérer un ensemble de pierres de gué de Suramar"] = {
1261768,
},
["Cœur-de-néant fragilisé"] = {
1261831,
},
["Cœur-de-néant corrompu"] = {
1261832,
},
["Cœur-de-néant fanatique"] = {
1261837,
},
["Cœur-de-néant affamé"] = {
1261838,
},
["Fleur-de-faille"] = {
1261839,
},
["Récupérer un petit moulin à vent gilnéen"] = {
1261850,
},
["Récupérer un tonneau elfe élégant ouvert"] = {
1261852,
},
["Récupérer une table incurvée élégante"] = {
1261853,
},
["Récupérer un épouvantotem de la tribu Tombeneige"] = {
1261857,
},
["Récupérer une potion verte gilnéenne"] = {
1261858,
},
["Récupérer une boîte aux lettres gilnéenne"] = {
1261859,
},
["Récupérer une carte gilnéenne"] = {
1261860,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Cooking_Cauldron01.m2"] = {
1261861,
},
["Œil de faucon des Pérégrins"] = {
1262341,
1262344,
},
["Œil de lynx de contrebande"] = {
1262297,
1262300,
},
["Calibres-vifs empoisonnés"] = {
1262057,
1262110,
},
["Gros-calibres lestés"] = {
1262121,
1262123,
},
["B0P, commissaire des boums"] = {
1261968,
},
["Récupérer un cerf-volant flèche de Corne-Céleste"] = {
1261949,
},
["Récupérer un cerf-volant flèche suspendu"] = {
1261950,
},
["Récupérer un cerf-volant aigle de Corne-Céleste"] = {
1261951,
},
["Récupérer une bannière du clan Totem-de-Sang"] = {
1261952,
},
["Récupérer un tapis du camp Narache"] = {
1261953,
},
["M0LL1, anomalie atomique"] = {
1261971,
},
["Pierre de foyer de lumappel"] = {
1261979,
},
["Chaudron orc gangresang"] = {
1262011,
},
["Remplir la pochette de sable"] = {
1262119,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_LanternHanging01_Off.m2"] = {
1262131,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_LanternHanging02_Off.m2"] = {
1262132,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Furniture_ChaiseLounge01.m2"] = {
1262133,
},
["Récupérer une mosaïque du Crépuscule en écailles"] = {
1262136,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Storage_Urn04.m2"] = {
1262137,
},
["[DNT] Summon Dog"] = {
1262413,
},
["Étincelle de radiance"] = {
1270579,
},
["Collect [DNT] [AUTOGEN] ZANGARLAMPPOST01.M2"] = {
1262445,
},
["Collect [DNT] [AUTOGEN] ZANGARMUSHROOM05.M2"] = {
1262446,
},
["Collect [DNT] [AUTOGEN] ZANGARMUSHROOMSHELF01.M2"] = {
1262447,
},
["Collect [DNT] [AUTOGEN] ZANGARMUSHROOMTREE06.M2"] = {
1262448,
},
["Collect [DNT] [AUTOGEN] ZANGARMUSHROOMWATER02.M2"] = {
1262449,
},
["Collect [DNT] [AUTOGEN] ZANGARMUSHROOMWATER03.M2"] = {
1262450,
},
["Collect [DNT] [AUTOGEN] ZANGARTREEBLUE03.M2"] = {
1262451,
},
["Collect [DNT] [AUTOGEN] ZANGARTREEGREEN03.M2"] = {
1262452,
},
["Collect [DNT] [AUTOGEN] ZANGARTREEPURPLE03.M2"] = {
1262453,
},
["Collect [DNT] [AUTOGEN] ZANGARTREEWITHERED01.M2"] = {
1262454,
},
["Collect [DNT] [AUTOGEN] ZANGARTREEWITHERED02.M2"] = {
1262455,
},
["Collect [DNT] [AUTOGEN] EBONBLADE_BANNER01.M2"] = {
1262457,
},
["Collect [DNT] [AUTOGEN] G_SporeMushroom.m2"] = {
1262458,
},
["Collect [DNT] [AUTOGEN] SPORELIGHT01.M2"] = {
1262459,
},
["Collect [DNT] [AUTOGEN] SPORELIGHTYELLOW01.M2"] = {
1262460,
},
["Collect [DNT] [AUTOGEN] 8DU_Mechagon_ControlConsole01.m2"] = {
1262477,
},
["Collect [DNT] [AUTOGEN] 8DU_Mechagon_MachinePart05.m2"] = {
1262478,
},
["Collect [DNT] [AUTOGEN] 8DU_Mechagon_MachinePart07.m2"] = {
1262479,
},
["Collect [DNT] [AUTOGEN] 8DU_MECHAGON_LANTERN.m2"] = {
1262480,
},
["Collect [DNT] [AUTOGEN] 8DU_Mechagon_LargeMachine01_BLANK.m2"] = {
1262481,
},
["Récupérer un four de recyclage de Gnomeregan"] = {
1262482,
},
["Collect [DNT] [AUTOGEN] 8DU_Mechagon_ChargingStation02.m2"] = {
1262483,
},
["Collect [DNT] [AUTOGEN] 8DU_Mechagon_JunkyardDoor01.m2"] = {
1262484,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_LanternHanging03_Off.m2"] = {
1262495,
},
["Ensemble : atours de minuit de sorcellerie"] = {
1262572,
},
["Ensemble : atours azur de sorcellerie"] = {
1262576,
},
["Ensemble : atours sépia de sorcellerie"] = {
1262584,
},
["Ensemble : atours herbeux de sorcellerie"] = {
1262585,
},
["Ensemble : atours nuageux de sorcellerie"] = {
1262591,
},
["Ensemble : atours profonds de sorcellerie"] = {
1262592,
},
["Ensemble : atours de camouflage de sorcellerie"] = {
1262613,
},
["Ensemble : atours brique de sorcellerie"] = {
1262615,
},
["Ensemble : atours vifs de sorcellerie"] = {
1262639,
},
["Ensemble : atours délavés de sorcellerie"] = {
1262640,
},
["Ensemble : atours carotte de sorcellerie"] = {
1262641,
},
["Ensemble : atours roses de sorcellerie"] = {
1262642,
},
["Ensemble : grande tenue prune de sorcellerie"] = {
1262644,
},
["Ensemble : atours de danse-racines hara’ti"] = {
1262677,
},
["Ensemble : tenue de garde-racines hara’ti"] = {
1262685,
},
["Ensemble : tenue de reconnaissance hara’ti"] = {
1262689,
},
["Ensemble : armure de garde hara’ti"] = {
1262693,
},
["Ensemble : grande tenue cramoisie de sorcellerie"] = {
1262725,
},
["Ensemble : grande tenue violette de sorcellerie"] = {
1262728,
},
["Ensemble : grande tenue aquatique de sorcellerie"] = {
1262729,
},
["Ensemble : grande tenue neigeuse de sorcellerie"] = {
1262730,
},
["Ensemble : grande tenue ensoleillée de sorcellerie"] = {
1262732,
},
["Jeune faucon-pérégrin émeraude"] = {
1262832,
},
["Flèche d’anneaux dorés"] = {
1262837,
},
["Drake-sang du gladiateur galactique"] = {
1262840,
},
["Pilier d’anneaux du tonnerre azur"] = {
1262850,
},
["Potion de soins puissante"] = {
1262857,
},
["Récupérer un poteau de Nazjatar"] = {
1262867,
},
["Récupérer des anémones spirituelles"] = {
1262868,
},
["Récupérer un plateau de desserts élégant de Lune-d’Argent"] = {
1262869,
},
["Récupérer un plateau de fête des Chants éternels"] = {
1262870,
},
["Récupérer une bibliothèque vide de chroniqueur"] = {
1262871,
},
["Récupérer une baignoire d’Orgrimmar"] = {
1262872,
},
["Essence de charogne"] = {
1262873,
},
["Écrouabouille Mod. 11"] = {
1262886,
},
["Couteau de travail du cuir de forge-soleil"] = {
1262899,
},
["Couteau à dépecer de forge-soleil"] = {
1262905,
},
["Ensemble : tenue de parade de croisade corrompue"] = {
1262915,
},
["Pioche de forge-soleil"] = {
1262919,
},
["Do, enfant de Fi’lo"] = {
1262925,
},
["Récupérer une bannière mag’har de l’Outreterre"] = {
1262944,
},
["Récupérer un épouvantail leurre arakkoa"] = {
1262945,
},
["Récupérer un totem du roi-serre"] = {
1262946,
},
["Récupérer un piédestal de projecteur holographique draeneï"] = {
1262947,
},
["Récupérer une nacelle cryogénique du donjon de la Tempête"] = {
1262948,
},
["Récupérer un métier à tisser de tisseuse draeneï"] = {
1262949,
},
["Récupérer un transmetteur draeneï"] = {
1262950,
},
["Récupérer un panneau en cristal"] = {
1262951,
},
["Récupérer une table ronde draeneï dorée"] = {
1262952,
},
["Récupérer une bibliothèque de l’Aldor"] = {
1262953,
},
["Récupérer un bougeoir de Shattrath"] = {
1262954,
},
["Récupérer un réverbère de Shattrath"] = {
1262955,
},
["Récupérer un grand drapé des Exilés"] = {
1262956,
},
["Récupérer un banc en argent de Dalaran"] = {
1262957,
},
["Récupérer un poteau de Dalaran"] = {
1262958,
},
["Récupérer un sac postal varleu"] = {
1262960,
},
["Récupérer une bannière dorée de Dalaran"] = {
1262963,
},
["Récupérer une bibliothèque d’érudition de Dalaran"] = {
1262964,
},
["Récupérer un chandelier solaire du Kirin Tor"] = {
1262965,
},
["Récupérer une caisse du Kirin Tor"] = {
1262966,
},
["Récupérer une plaque de rue de Dalaran"] = {
1262968,
},
["Récupérer une table en verre du Kirin Tor"] = {
1262969,
},
["Récupérer un orbe de sang san’layn"] = {
1262970,
},
["Récupérer de la peste en boîte de la Couronne de glace"] = {
1262971,
},
["Récupérer un kit d’alchimiste pandaren"] = {
1262976,
},
["Récupérer un banc de Halaa"] = {
1262977,
},
["Récupérer une foreuse de foudre mogu reconstituée"] = {
1262979,
},
["Récupérer un tonneau en bois flotté"] = {
1262991,
},
["Récupérer une hutte en bois flotté murloc"] = {
1262992,
},
["Récupérer un tas de débris en bois flotté"] = {
1262993,
},
["Récupérer un étendard en coquillages"] = {
1262994,
},
["Récupérer un carillon à vent murloc"] = {
1262995,
},
["Récupérer un présentoir de Dalaran"] = {
1263006,
},
["Récupérer un pylône de détection des échecs défectueux"] = {
1263007,
},
["Récupérer un auto-marteau de Dalaran"] = {
1263008,
},
["Récupérer un assortiment de joaillerie de Suramar"] = {
1263009,
},
["Récupérer un sac en écailles de Naga"] = {
1263010,
},
["Récupérer un prix éternel d’Azshara"] = {
1263011,
},
["Récupérer un brasero d’Azshara"] = {
1263012,
},
["Récupérer un siège d’âme aspirante"] = {
1263013,
},
["Récupérer un réverbère de Sylvarden"] = {
1263014,
},
["Récupérer une caisse maldraxxi"] = {
1263015,
},
["Récupérer un tome de rituels maldraxxi"] = {
1263016,
},
["Récupérer un tonneau d’anima kyrian"] = {
1263017,
},
["Récupérer un sanctuaire des Faë du creux de la Nuitée"] = {
1263018,
},
["Récupérer une table de maléfices des négociants"] = {
1263019,
},
["Récupérer des paniers suspendus de Sylvarden"] = {
1263020,
},
["Récupérer une grande caisse de stockage de Revendreth"] = {
1263021,
},
["Récupérer un tapis de margrave raccommodé en cuir"] = {
1263022,
},
["Récupérer une bibliothèque du cartel Ta"] = {
1263025,
},
["Récupérer une caisse de capture du cartel Xy"] = {
1263029,
},
["Ensemble : tenue de parade de croisade crépusculaire"] = {
1263030,
},
["Récupérer une fontaine titanesque du bastion de Tyr"] = {
1263035,
},
["Récupérer un siège de terrassement kobold"] = {
1263037,
},
["Récupérer un trio de bougies kobolds"] = {
1263038,
},
["Récupérer un chariot kobold"] = {
1263039,
},
["Récupérer un auvent en bois festonné de bougies"] = {
1263040,
},
["Récupérer une étagère à bougies de la maîtresse des cires"] = {
1263042,
},
["Ensemble : tenue de parade de croisade vengeresse"] = {
1263043,
},
["Récupérer un totem des Pitons-du-Tonnerre"] = {
1263085,
},
["Récupérer l’idole taillée d’Halazzi, Loa de la chasse"] = {
1263088,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy04.m2"] = {
1263103,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy05.m2"] = {
1263105,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Defense_Banner03.m2"] = {
1263106,
},
["Récupérer une statue de nain de jardin luxuriant"] = {
1263112,
},
["Récupérer une bannière de la silhouette du Kirin Tor"] = {
1263122,
},
["Récupérer une cage suspendue en gangracier"] = {
1263123,
},
["Récupérer un râtelier de pêche clairsemé de Tranchevent"] = {
1263124,
},
["Récupérer une corde à linge gilnéenne"] = {
1263125,
},
["Récupérer un filet de pêche pandaren"] = {
1263126,
},
["Récupérer un elekk en peluche adorable"] = {
1263127,
},
["Récupérer un cerf-volant aigle de Corne-Céleste en vol"] = {
1263128,
},
["Récupérer une plateforme de téléportation k’areshi"] = {
1263132,
},
["Récupérer un râtelier de pêche de Tranchevent"] = {
1263133,
},
["Ensemble : tenue de parade de croisade pieuse"] = {
1263140,
},
["Récupérer un brasero naakroïen"] = {
1263150,
},
["Récupérer un pylône de collection ombre-garde"] = {
1263151,
},
["Récupérer un portail du Protectorat k’areshi"] = {
1263152,
},
["Récupérer un siphon d’énergie ombre-garde"] = {
1263153,
},
["Ensemble : wendigo laineux"] = {
1263286,
},
["Elekk en peluche adorable"] = {
1263360,
},
["Rôdeur mantelume patteciel"] = {
1263369,
},
["Aile-écorchée ténébreuse"] = {
1263384,
},
["Lupin cramoisi"] = {
1263387,
},
["Récupérer un charme simple tressé d’os"] = {
1263452,
},
["Récupérer un charme tribal marquevent"] = {
1263453,
},
["Récupérer un charme du rêve amani"] = {
1263454,
},
["Récupérer un charme en corde et os dénudé"] = {
1263455,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_KnickKnack01.m2"] = {
1263456,
},
["Récupérer un anneau troll purifié"] = {
1263457,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope01.m2"] = {
1263458,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope02.m2"] = {
1263459,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope03.m2"] = {
1263460,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope04.m2"] = {
1263461,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope05.m2"] = {
1263462,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope06.m2"] = {
1263463,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope07.m2"] = {
1263464,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope08.m2"] = {
1263465,
},
["Récupérer une pomme de pin amani en feu"] = {
1263466,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope02_NoAnim.m2"] = {
1263467,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope03_NoAnim.m2"] = {
1263468,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope04_NoAnim.m2"] = {
1263469,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope05_NoAnim.m2"] = {
1263470,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope08_NoAnim.m2"] = {
1263471,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope09_NoAnim.m2"] = {
1263472,
},
["Récupérer un raptor en peluche adorable"] = {
1263485,
},
["Récupérer une bannière de diplomate furie-des-sables"] = {
1263486,
},
["Récupérer un totem d’eaugure"] = {
1263487,
},
["Récupérer un bâtonnet d’enchantement drust"] = {
1263488,
},
["Récupérer un coussin roulé d’aspirant kyrian"] = {
1263489,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope09.m2"] = {
1263493,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope07_NoAnim.m2"] = {
1263495,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope10_Long_NoAnim.m2"] = {
1263496,
},
["Récupérer un tonneau en bois renforcé"] = {
1263497,
},
["Récupérer un tonneau en bois renforcé vide"] = {
1263498,
},
["Récupérer une chaise fongique de jardin luxuriant"] = {
1263499,
},
["Récupérer une fenêtre à floraison printanière"] = {
1263500,
},
["Récupérer un belvédère à floraison printanière"] = {
1263501,
},
["Récupérer un lit en bois raffiné"] = {
1263502,
},
["Faucon-pérégrin spectral"] = {
1263635,
},
["Graine d’espoir radieux"] = {
1263644,
1285918,
},
["Ensemble : héritage de l’île Vagabonde"] = {
1263665,
1263719,
},
["Récupérer un pommier automnal d’Elwynn"] = {
1263736,
},
["Récupérer un pommier automnal du cap Fondateur"] = {
1263737,
},
["Balai de Lune-d’Argent"] = {
1263739,
},
["Récupérer une pagaie de rivière de Tranchevent"] = {
1263792,
},
["Récupérer un tapis raccommodé à défenses"] = {
1263793,
},
["Récupérer un petit tapis raccommodé"] = {
1263794,
},
["Récupérer un segment de tuyau éthérien"] = {
1263795,
},
["Récupérer un segment d’angle de tuyau éthérien"] = {
1263796,
},
["Récupérer un long segment de tuyau éthérien"] = {
1263797,
},
["Récupérer un segment de coin de tuyau éthérien"] = {
1263798,
},
["Récupérer une baignoire en bois vide"] = {
1263799,
},
["Ensemble : tisse-mage charbon élaboré"] = {
1263852,
},
["Ensemble : tisse-mage lavande élaboré"] = {
1263854,
},
["Ensemble : tisse-mage rubis élaboré"] = {
1263856,
},
["Ensemble : tisse-mage doré élaboré"] = {
1263857,
},
["Parchemin de retour en ville"] = {
1263901,
},
["Fléchetteuse lunaire"] = {
1263911,
},
["Rampante des glaces"] = {
1263916,
},
["Récupérer un pendentif glorieux de Rukhmar"] = {
1263925,
},
["Récupérer les écrits de Reshad le paria"] = {
1263926,
},
["Récupérer un parchemin des adhérents"] = {
1263927,
},
["Récupérer des outils d’alchimie arakkoa"] = {
1263928,
},
["Récupérer une table circulaire d’Orée-du-Ciel"] = {
1263929,
},
["Récupérer une étagère de bibliothèque grande-arakkoa"] = {
1263930,
},
["Récupérer une étagère d’alchimie grande-arakkoa"] = {
1263931,
},
["Récupérer une étagère grande-arakkoa"] = {
1263932,
},
["Récupérer la statue « La gloire ascendante de Rukhmar »"] = {
1263933,
},
["Récupérer un œil de Terokk non corrompu"] = {
1263936,
},
["Zèle du Vide mobile"] = {
1263966,
},
["Récupérer une fenêtre Écope & Cabine"] = {
1263973,
},
["Récupérer un segment de coin de tuyau éthérien exposé"] = {
1263974,
},
["Récupérer un segment de tuyau éthérien long et exposé"] = {
1263975,
},
["Ensemble : grande tenue d’argent de la garde du sud"] = {
1264004,
},
["Ensemble : grande tenue d’or de la garde du sud"] = {
1264009,
},
["Ensemble : grande tenue de cuivre de la garde du sud"] = {
1264011,
},
["Ensemble : grande tenue de fer de la garde du sud"] = {
1264013,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Storage_Urn03.m2"] = {
1264019,
},
["Récupérer un banc en bois matelassé"] = {
1264021,
},
["Récupérer une caisse en bois robuste"] = {
1264022,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Incense02.m2"] = {
1264023,
},
["Cautérisation des toxines"] = {
1264030,
},
["Récupérer un segment de croisement de tuyau éthérien exposé"] = {
1264045,
},
["Récupérer un segment de coin de tuyau éthérien renforcé"] = {
1264046,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Furniture_Shelf01.m2"] = {
1264049,
},
["Fontaine dorée"] = {
1264100,
},
["Recommandation de l’expédition du Dracaret"] = {
1264120,
},
["Recommandation des Centaures maruuks"] = {
1264121,
},
["Recommandation des Roharts iskaariens"] = {
1264122,
},
["Recommandation du concordat de Valdrakken"] = {
1264123,
},
["Recommandation des Flairans de Terreau"] = {
1264125,
},
["Recommandation des Gardiens du Rêve"] = {
1264127,
},
["Rejeton de Vyranoth"] = {
1264184,
},
["Récupérer un segment d’angle de tuyau éthérien exposé"] = {
1264195,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Brazier01.m2"] = {
1264197,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope01_NoAnim.m2"] = {
1264198,
},
["Récupérer une fontaine fongique de jardin luxuriant"] = {
1264199,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Brazier01_Unlit.m2"] = {
1264200,
},
["Perceval"] = {
1264236,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_StoneAltar01.m2"] = {
1264245,
},
["Parachute de saute-champi"] = {
1264273,
},
["Ensemble : tenue de parade élégante des Chevaliers de sang"] = {
1264348,
},
["Ensemble : tenue de parade élégante du havre"] = {
1264350,
},
["Récupérer un bol Pattounes et Cie"] = {
1264368,
},
["Récupérer un lit et une couverture Pattounes et Cie"] = {
1264369,
},
["Récupérer un lit Pattounes et Cie"] = {
1264370,
},
["Récupérer un tapis en peau de loup de la haine"] = {
1264380,
},
["Récupérer un coffre du démon primordial"] = {
1264381,
},
["Récupérer une partie d’échecs de Sanctuaire"] = {
1264382,
},
["Récupérer un échiquier de Sanctuaire"] = {
1264383,
},
["Récupérer un fou noir des échecs de Sanctuaire"] = {
1264384,
},
["Récupérer une tour noire des échecs de Sanctuaire"] = {
1264385,
},
["Récupérer une reine noire des échecs de Sanctuaire"] = {
1264386,
},
["Récupérer un pion noir des échecs de Sanctuaire"] = {
1264387,
},
["Récupérer un cavalier noir des échecs de Sanctuaire"] = {
1264388,
},
["Récupérer un roi noir des échecs de Sanctuaire"] = {
1264389,
},
["Récupérer un fou blanc des échecs de Sanctuaire"] = {
1264390,
},
["Récupérer une tour blanche des échecs de Sanctuaire"] = {
1264391,
},
["Récupérer une reine blanche des échecs de Sanctuaire"] = {
1264392,
},
["Récupérer un pion blanc des échecs de Sanctuaire"] = {
1264393,
},
["Récupérer un cavalier blanc des échecs de Sanctuaire"] = {
1264394,
},
["Récupérer un roi blanc des échecs de Sanctuaire"] = {
1264395,
},
["Récupérer un sac de frappe des Bastonneurs"] = {
1264396,
},
["Arsenal : armes des Hara’ti"] = {
1264403,
},
["Ensemble : tenue de parade élégante des Magistères"] = {
1264409,
},
["Ensemble : tenue de parade élégante chapardée"] = {
1264412,
},
["Ensemble : tenue de parade élégante des Pérégrins"] = {
1264414,
},
["Ensemble : ornements de dignitaire des Pérégrins"] = {
1264420,
},
["Ensemble : ornements de dignitaire des Magistères"] = {
1264421,
},
["Ensemble : ornements de dignitaire des Chevaliers de sang"] = {
1264422,
},
["Ensemble : ornements de dignitaire du havre"] = {
1264423,
},
["Ensemble : ornements de dignitaire chapardés"] = {
1264424,
},
["Ensemble : tenue mondaine chapardée"] = {
1264428,
},
["Ensemble : tenue mondaine des Chevaliers de sang"] = {
1264430,
},
["Ensemble : tenue mondaine des Magistères"] = {
1264432,
},
["Ensemble : tenue mondaine des Pérégrins"] = {
1264433,
},
["Ensemble : tenue mondaine du havre"] = {
1264435,
},
["Potion de libre action teintée de Vide"] = {
1264446,
},
["Récupérer une charpente de niche Pattounes et Cie"] = {
1264448,
},
["Récupérer un toit de niche Pattounes et Cie d’Elwynn"] = {
1264449,
},
["Photo-Finie"] = {
1264476,
},
["Casque bloque-lumière"] = {
1264523,
},
["Casque de chantier cogne-roche"] = {
1264524,
},
["Aide porte-minerai ultra-résistant"] = {
1264525,
},
["Ciseaux à tissu sin’dorei à affûtage automatique"] = {
1264526,
},
["Canne à moulinet sin’dorei"] = {
1264527,
},
["Préhenseurs giga-gemmes"] = {
1264528,
},
["Outil multifonction de turbo-ferrailleuse v9"] = {
1264529,
},
["Escalier"] = {
1264534,
},
["Spatule d’alchimiste dorée"] = {
1264550,
},
["Rouleau à pâtisserie sin’dorei doré"] = {
1264551,
},
["Plume sin’dorei dorée"] = {
1264552,
},
["Placer un cristal chargé d’éther ambiant dans la réserve"] = {
1264573,
},
["Petit faucon-dragon"] = {
1264611,
},
["Bruno le bastonneur"] = {
1264621,
},
["Bronco balistique"] = {
1264643,
},
["Boîte à outils de forge de forge-soleil"] = {
1264644,
},
["Outils de travail du cuir de forge-soleil"] = {
1264645,
},
["Jeu d’aiguilles de forge-soleil"] = {
1264646,
},
["Faucille de forge-soleil"] = {
1264651,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_KnickKnack02.m2"] = {
1264683,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_Rug02.m2"] = {
1264684,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_KnickKnack09.m2"] = {
1264685,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_KnickKnack10.m2"] = {
1264686,
},
["Potion de phase du Vide"] = {
1264689,
},
["Croquetout"] = {
1264733,
},
["Death Knight Blood 12.0 Class Set 2pc"] = {
1264799,
},
["Death Knight Blood 12.0 Class Set 4pc"] = {
1264800,
},
["Death Knight Frost 12.0 Class Set 2pc"] = {
1264801,
},
["Death Knight Frost 12.0 Class Set 4pc"] = {
1264802,
},
["Death Knight Unholy 12.0 Class Set 2pc"] = {
1264803,
},
["Death Knight Unholy 12.0 Class Set 4pc"] = {
1264804,
},
["Demon Hunter Havoc 12.0 Class Set 4pc"] = {
1264807,
},
["Demon Hunter Vengeance 12.0 Class Set 2pc"] = {
1264808,
},
["Demon Hunter Vengeance 12.0 Class Set 4pc"] = {
1264809,
},
["Druid Balance 12.0 Class Set 2pc"] = {
1264810,
},
["Druid Balance 12.0 Class Set 4pc"] = {
1264811,
},
["Druid Feral 12.0 Class Set 2pc"] = {
1264812,
},
["Druid Feral 12.0 Class Set 4pc"] = {
1264813,
},
["Druid Guardian 12.0 Class Set 2pc"] = {
1264815,
},
["Druid Guardian 12.0 Class Set 4pc"] = {
1264816,
},
["Druid Restoration 12.0 Class Set 2pc"] = {
1264817,
},
["Druid Restoration 12.0 Class Set 4pc"] = {
1264818,
},
["Evoker Augmentation 12.0 Class Set 2pc"] = {
1264819,
},
["Evoker Augmentation 12.0 Class Set 4pc"] = {
1264820,
},
["Evoker Devastation 12.0 Class Set 2pc"] = {
1264821,
},
["Evoker Devastation 12.0 Class Set 4pc"] = {
1264822,
},
["Evoker Preservation 12.0 Class Set 2pc"] = {
1264823,
},
["Evoker Preservation 12.0 Class Set 4pc"] = {
1264824,
},
["Hunter Beast Mastery 12.0 Class Set 2pc"] = {
1264825,
},
["Hunter Beast Mastery 12.0 Class Set 4pc"] = {
1264826,
},
["Hunter Marksmanship 12.0 Class Set 2pc"] = {
1264828,
},
["Hunter Marksmanship 12.0 Class Set 4pc"] = {
1264829,
},
["Hunter Beast Survival 12.0 Class Set 2pc"] = {
1264830,
},
["Hunter Beast Survival 12.0 Class Set 4pc"] = {
1264831,
},
["Mage Arcane 12.0 Class Set 2pc"] = {
1264832,
},
["Mage Arcane 12.0 Class Set 4pc"] = {
1264833,
},
["Mage Fire 12.0 Class Set 2pc"] = {
1264834,
},
["Mage Fire 12.0 Class Set 4pc"] = {
1264835,
},
["Mage Frost 12.0 Class Set 2pc"] = {
1264836,
},
["Mage Frost 12.0 Class Set 4pc"] = {
1264837,
},
["Monk Brewmaster 12.0 Class Set 2pc"] = {
1264838,
},
["Monk Brewmaster 12.0 Class Set 4pc"] = {
1264839,
},
["Monk Mistweaver 12.0 Class Set 2pc"] = {
1264840,
},
["Monk Mistweaver 12.0 Class Set 4pc"] = {
1264841,
},
["Monk Windwalker12.0 Class Set 2pc"] = {
1264842,
},
["Monk Windwalker12.0 Class Set 4pc"] = {
1264843,
},
["Paladin Holy 12.0 Class Set 2pc"] = {
1264844,
},
["Paladin Holy 12.0 Class Set 4pc"] = {
1264845,
},
["Paladin Protection 12.0 Class Set 2pc"] = {
1264846,
},
["Paladin Protection 12.0 Class Set 4pc"] = {
1264847,
},
["Paladin Retribution 12.0 Class Set 2pc"] = {
1264848,
},
["Paladin Retribution 12.0 Class Set 4pc"] = {
1264849,
},
["Priest Discipline 12.0 Class Set 2pc"] = {
1264850,
},
["Priest Discipline 12.0 Class Set 4pc"] = {
1264851,
},
["Priest Holy 12.0 Class Set 2pc"] = {
1264852,
},
["Priest Holy 12.0 Class Set 4pc"] = {
1264853,
},
["Priest Shadow 12.0 Class Set 2pc"] = {
1264854,
},
["Priest Shadow 12.0 Class Set 4pc"] = {
1264855,
},
["Rogue Assassination 12.0 Class Set 2pc"] = {
1264856,
},
["Rogue Assassination 12.0 Class Set 4pc"] = {
1264857,
},
["Rogue Outlaw 12.0 Class Set 2pc"] = {
1264858,
},
["Rogue Outlaw 12.0 Class Set 4pc"] = {
1264859,
},
["Rogue Subtlety 12.0 Class Set 2pc"] = {
1264860,
},
["Rogue Subtlety 12.0 Class Set 4pc"] = {
1264861,
},
["Shaman Elemental 12.0 Class Set 2pc"] = {
1264862,
},
["Shaman Elemental 12.0 Class Set 4pc"] = {
1264863,
},
["Shaman Enhancement 12.0 Class Set 2pc"] = {
1264864,
},
["Shaman Enhancement 12.0 Class Set 4pc"] = {
1264865,
},
["Shaman Restoration 12.0 Class Set 2pc"] = {
1264866,
},
["Shaman Restoration 12.0 Class Set 4pc"] = {
1264867,
},
["Récupérer un sac en papier kraft"] = {
1264868,
},
["Warlock Affliction 12.0 Class Set 2pc"] = {
1264869,
},
["Warlock Affliction 12.0 Class Set 4pc"] = {
1264870,
},
["Warlock Demonology 12.0 Class Set 2pc"] = {
1264871,
},
["Warlock Demonology 12.0 Class Set 4pc"] = {
1264872,
},
["Warlock Destruction 12.0 Class Set 2pc"] = {
1264873,
},
["Warlock Destruction 12.0 Class Set 4pc"] = {
1264874,
},
["Warrior Arms 12.0 Class Set 2pc"] = {
1264875,
},
["Warrior Arms 12.0 Class Set 4pc"] = {
1264876,
},
["Warrior Fury 12.0 Class Set 2pc"] = {
1264877,
},
["Warrior Fury 12.0 Class Set 4pc"] = {
1264878,
},
["Warrior Protection 12.0 Class Set 2pc"] = {
1264879,
},
["Warrior Protection 12.0 Class Set 4pc"] = {
1264880,
},
["Demon Hunter Devourer 12.0 Class Set 2pc"] = {
1264881,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy02.m2"] = {
1264956,
},
["Rôdeur mantelume neigepatte"] = {
1264988,
},
["Récupérer des rouleaux de cuir de Tranchevent"] = {
1265031,
},
["Récupérer des cordes pendantes de Tranchevent"] = {
1265032,
},
["Récupérer des cordes suspendues nouées de Tranchevent"] = {
1265033,
},
["Récupérer des cordes suspendues à défenses de Tranchevent"] = {
1265034,
},
["Récupérer des cordes suspendues de Tranchevent"] = {
1265035,
},
["Récupérer des cordes suspendues décorées de Tranchevent"] = {
1265036,
},
["Récupérer des cordes suspendues légèrement décorées de Tranchevent"] = {
1265037,
},
["Rameau d’essence épanouie"] = {
1265127,
},
["Corne cendrée du gardien défunt"] = {
1265309,
},
["Bouclier de l’arbre gardien"] = {
1265336,
1282103,
},
["P’tit traqueur"] = {
1265397,
},
["Lancer de fragment de pierre de vœu"] = {
1265476,
},
["Conseil ingénieux"] = {
1265528,
},
["Récupérer le visage d’Akil’zon, Loa de la victoire"] = {
1265622,
},
["Faucon-pérégrin lumineux"] = {
1265784,
},
["Faucon-pérégrin émeraude"] = {
1265785,
},
["Passe-partout thalassien"] = {
1265786,
1265906,
},
["Plume ombreuse"] = {
1265805,
1265809,
},
["Souvenir déformé"] = {
1265969,
},
["Totem vaudou revitalisant"] = {
1265990,
},
["Placer le noyau de wyrm gangrené"] = {
1266040,
},
["Étoile le Dragon porte-bonheur"] = {
1266115,
},
["Géli le wyrm luminescent"] = {
1266148,
},
["Récupérer une bibliothèque de Valdrakken"] = {
1266209,
},
["Drake-sang du gladiateur venimeux"] = {
1266211,
},
["Contrefaçon de bâton de mage"] = {
1266234,
},
["Tortue cramoisie de bataille sauvage"] = {
1266248,
},
["Glaive des cieux"] = {
1266257,
},
["Récupérer un gros tas de foin de ferme de Tranchevent"] = {
1266426,
},
["Récupérer un tas de foin de ferme de Tranchevent"] = {
1266427,
},
["Récupérer un petit tas de foin de ferme de Tranchevent"] = {
1266428,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy07.m2"] = {
1266439,
},
["Récupérer le visage de Nalorakk, Loa de la guerre"] = {
1266440,
},
["Récupérer le visage d’Halazzi, Loa de la chasse"] = {
1266441,
},
["Récupérer le visage de Jan’alai, Loa du feu"] = {
1266442,
},
["Collect [DNT] [AUTOGEN] 12PH_Leg_6HU_BLACKSMITH_FORGE03.m2 - DUPLICATE do not use"] = {
1266443,
},
["Œil de minuit"] = {
1266505,
},
["Don de prescience du hasard"] = {
1266536,
},
["Plat de personne affamée"] = {
1266560,
},
["Rasaile des nuées"] = {
1266579,
},
["Récupérer un brasero d’Élune"] = {
1266581,
},
["Récupérer une cage de collecte du cartel"] = {
1266582,
},
["Récupérer des étagères de taverne arathie"] = {
1266583,
},
["Récupérer une réplique du libram des morts"] = {
1266585,
},
["Linda la Chanceuse"] = {
1266590,
},
["Persécuteur sanguin"] = {
1266700,
},
["Raie-tempête liée par le Vide"] = {
1266702,
},
["Raie-tempête élevée en laboratoire"] = {
1266703,
},
["Récupérer une pile de trésors kobold"] = {
1266725,
},
["Récupérer une tablette runique maldraxxi"] = {
1266726,
},
["Récupérer un tas d’ordures gob-canique"] = {
1266727,
},
["Récupérer un pinceau rouge de Tranchevent"] = {
1266728,
},
["Récupérer un carré d’herbe sèche de Tranchevent"] = {
1266729,
},
["Assistant botaniste Lefeuillu"] = {
1266770,
},
["Récupérer un paillasson de l’Alliance"] = {
1266832,
},
["Récupérer un paillasson de la Horde"] = {
1266833,
},
["Sporoptère perturbé"] = {
1266834,
},
["Récupérer un étal de marché sans-couronne"] = {
1266882,
},
["Récupérer la réplique miniature de la Porte des ténèbres"] = {
1266894,
},
["Don de possibilités"] = {
1266962,
1279742,
},
["Don de pouvoir"] = {
1266972,
1279740,
},
["Don de toute-puissance"] = {
1266974,
1279746,
},
["Vestige d’ombreflamme"] = {
1266976,
},
["Don de tempérance"] = {
1266977,
1279741,
},
["Persécuteur ténébreux"] = {
1266980,
},
["Pseudocoquille arboricole"] = {
1266993,
},
["Pseudocoquille chou"] = {
1266997,
},
["Pseudocoquille lavande"] = {
1267002,
},
["Pseudocoquille ornée"] = {
1267004,
},
["Ensemble : tenue de combat du Gardeterre"] = {
1267011,
},
["Don de vitalité"] = {
1267036,
1279745,
1279748,
},
["Don de robustesse"] = {
1267038,
1279744,
},
["Arsenal : clé de pillage perdue"] = {
1267040,
},
["Bénédiction cramoisie"] = {
1272710,
},
["Arsenal : clé de pillage trouvée"] = {
1267043,
},
["Élan de zélote"] = {
1267047,
},
["Fidoficus"] = {
1267050,
},
["Bénédiction de sentinelle"] = {
1272713,
},
["Ensemble : druidisme de l’ombreflamme"] = {
1267056,
},
["Jeune mordeur frétillant"] = {
1267090,
},
["Souffle de Jan’alai"] = {
1281693,
1288219,
1308728,
},
["Spormilian"] = {
1267219,
},
["Récupérer un chandelier en cristal draeneï"] = {
1267636,
},
["Récupérer un tapis cosmique ouvragé"] = {
1268653,
},
["Récupérer un tapis moelleux de Telogrus"] = {
1268654,
},
["Collect [DNT] [AUTOGEN] 12VE_VoidElf_Decor_Rugs03.m2"] = {
1268655,
},
["Récupérer une pierre de faille"] = {
1268656,
},
["Récupérer une source entropique"] = {
1268657,
},
["Récupérer des conservateurs haranir"] = {
1268658,
},
["Bénédiction voilée"] = {
1272711,
},
["Sporbie"] = {
1268686,
},
["Dominus menaçant"] = {
1268687,
},
["Mordiver"] = {
1268690,
},
["Tikah’zoïde"] = {
1268693,
},
["TakTik"] = {
1268696,
},
["Ziorg’pharon"] = {
1268698,
},
["Lapin maléficié"] = {
1268704,
},
["Étoile perdue"] = {
1268718,
},
["Pyjama kobold rose à la bougie"] = {
1268750,
},
["Pyjama kobold bleu à la bougie"] = {
1268755,
},
["Pyjama kobold brun à la bougie"] = {
1268756,
},
["Pyjama kobold beige à la bougie"] = {
1268764,
},
["Déchiqueteur de vagues gobelin fantastique"] = {
1268809,
},
["Ensemble : atours d’érudition draconique en parfait état"] = {
1268831,
},
["Ensemble : atours du songe d’une nuit d’hiver"] = {
1268835,
},
["Récupérer un tapis en fourrure sin’dorei estampé"] = {
1268842,
},
["Récupérer un balai ensorcelé"] = {
1268843,
},
["Récupérer une enclume dorée de Lune-d’Argent"] = {
1268844,
},
["Récupérer un marteau d’artisanat ouvragé"] = {
1268845,
},
["Récupérer une sphère armillaire de foyer"] = {
1280666,
},
["Récupérer un sablier sin’dorei brillant"] = {
1268847,
},
["Récupérer une source d’eau scintillante"] = {
1268848,
},
["Récupérer un portemanteau ornemental de Lune-d’Argent"] = {
1268849,
},
["Récupérer un portemanteau doré de Lune-d’Argent"] = {
1268850,
},
["Récupérer une pioche sin’dorei animée"] = {
1268851,
},
["Récupérer un marteau sin’dorei animé"] = {
1268852,
},
["Récupérer une enclume ren’dorei"] = {
1268853,
},
["Récupérer une sphère armillaire ren’dorei ténébreuse"] = {
1268855,
},
["Récupérer un encrier du Vide sombre"] = {
1268856,
},
["Récupérer un cendrier du Vide cosmique"] = {
1268857,
},
["Récupérer un tome flottant touché par le Vide"] = {
1268858,
},
["Récupérer un mire-étoiles ren’dorei"] = {
1268859,
},
["Récupérer une table elfe du Vide"] = {
1268860,
},
["Récupérer une table ronde elfe du Vide"] = {
1268861,
},
["Récupérer un dépôt postal ren’dorei"] = {
1268862,
},
["Récupérer une harpe de phénix brillante"] = {
1268863,
},
["Récupérer un tome envoûté de magie thalassienne"] = {
1268864,
},
["Récupérer une lyre sin’dorei ornée de joyaux"] = {
1268865,
},
["Récupérer une bouilloire cosmique"] = {
1268866,
},
["Récupérer un calice cosmique"] = {
1268867,
},
["Ensemble : espauliers tranchécaille"] = {
1268883,
},
["Golem arcanique d’archéologue"] = {
1268919,
},
["Défenseur arcanique de Lune-d’Argent"] = {
1268924,
},
["Gardien arcanique elfe"] = {
1268926,
},
["Assemblage arcanovide"] = {
1268949,
},
["Ensemble : garde-épaules en drakolithe"] = {
1268990,
},
["Sac sans fond de chaînes de Chantevide"] = {
1269001,
},
["Récupérer une table haranir simple"] = {
1269008,
},
["Récupérer un feu de camp de flambe-racine"] = {
1269009,
},
["Récupérer un coussin de salon luxueux de Lune-d’Argent"] = {
1269010,
},
["Récupérer un lit moelleux de Lune-d’Argent"] = {
1269011,
},
["Récupérer un oreiller élégant de Lune-d’Argent"] = {
1269012,
},
["Récupérer une étagère simple sin’dorei"] = {
1269013,
},
["Récupérer des étagères murales simples"] = {
1269014,
},
["Récupérer un livre doré des Chants éternels"] = {
1269015,
},
["Collecter un parchemin sin’dorei ouvert"] = {
1269016,
},
["Récupérer des rideaux de Lune-d’Argent"] = {
1269018,
},
["Récupérer un tapis raccommodé haranir"] = {
1269019,
},
["Récupérer un parchemin sauvage suspendu"] = {
1269020,
},
["Récupérer un orbe de distorsion ren’dorei"] = {
1269021,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_Rug01.m2"] = {
1269022,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_CampFire01.m2"] = {
1269023,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_CampFire_Unlit01.m2"] = {
1269024,
},
["Récupérer une forge à énergie fumante"] = {
1269025,
},
["Récupérer un trône elfe du Vide"] = {
1269026,
},
["Récupérer un tabouret elfe du Vide"] = {
1269027,
},
["Récupérer une lanterne flottante elfe du Vide"] = {
1269028,
},
["Récupérer un piédestal de rituel tourbillonnant"] = {
1269029,
},
["Récupérer une sacoche de selle d’arpenteur du Vide"] = {
1269030,
},
["Récupérer un fût ren’dorei robuste"] = {
1269031,
},
["Récupérer une réplique de fresque haranir"] = {
1269032,
},
["Récupérer une pierre runique d’Harandar"] = {
1269033,
},
["Récupérer une plume de phénix sin’dorei"] = {
1269034,
},
["Récupérer un calame de composition animée"] = {
1269035,
},
["Récupérer un prototype de fabrication ren’dorei"] = {
1269036,
},
["Récupérer un projecteur de Vide ren’dorei"] = {
1269037,
},
["Récupérer une réplique de la forge de la Montagne rugissante"] = {
1269043,
},
["Kit des forestiers des arcanes"] = {
1269046,
},
["Collecter une pièce NomPièce"] = {
1269117,
},
["Collecter un style de mur ThèmeMaison"] = {
1269124,
},
["Collecter un matériau de mur TextureComposantPièce"] = {
1269149,
},
["Spectéropode"] = {
1269181,
},
["Récupérer une lampe flottante kyriane"] = {
1269200,
},
["Récupérer le guide complet des bandelettes k’areshi, vol. 11"] = {
1269201,
},
["Récupérer un projecteur à holo-cristaux k’areshi"] = {
1269202,
},
["Récupérer un brûle-encens k’areshi"] = {
1269203,
},
["Récupérer une balance du Serment"] = {
1269204,
},
["Collecter ComposantExtérieur"] = {
1269237,
},
["Claquevigne vicieuse"] = {
1269273,
},
["Claquevigne féroce"] = {
1269277,
},
["Claquevigne sanguine"] = {
1269279,
},
["Claquevigne sauvage"] = {
1269280,
},
["Invocation d’un chien de gangregarde"] = {
1269298,
},
["Kit de Bond de dissipation"] = {
1269320,
},
["Kit de Vélocité"] = {
1269321,
},
["Kit de Champ d’annulation"] = {
1269324,
},
["Kit de Marche-faille"] = {
1269326,
},
["Kit de Sentinelle mécanique"] = {
1269328,
},
["Kit de Camouflage"] = {
1269331,
},
["Mandragore grincheuse"] = {
1269346,
},
["Mandragore dodue"] = {
1269350,
},
["Mandragore endormie"] = {
1269356,
},
["Mandragore stridente"] = {
1269358,
},
["Gortham"] = {
1269361,
},
["Interrogatoire nécromantique"] = {
1269407,
},
["Récupérer une petite lampe de Telogrus"] = {
1269419,
},
["Récupérer un banc de repos en bronze"] = {
1269420,
},
["Acheminement ingénieux"] = {
1269426,
},
["Collecteur de fabrication multiple"] = {
1269427,
},
["Identité inventive"] = {
1269429,
},
["Registre d’artisanat"] = {
1269450,
},
["Bricolage utile de mentor"] = {
1269451,
},
["Étoile dorée du Consortium d’artisanat"] = {
1269452,
},
["Ligne efflorescente échouée"] = {
1269453,
},
["Ligne efflorescente fragile"] = {
1269454,
},
["Ligne efflorescente de pêche"] = {
1269455,
},
["Ligne étincelante échouée"] = {
1269458,
},
["Ligne étincelante fragile"] = {
1269459,
},
["Ligne étincelante de pêche"] = {
1269460,
},
["Grande ligne de pêche de Midnight"] = {
1269472,
1269474,
},
["Eau bleue, ciel azur"] = {
1269487,
},
["Clôture orque"] = {
1269500,
},
["Piquet orc"] = {
1269501,
},
["P’tit stellopode"] = {
1269535,
},
["Amélioration Métamorphose supérieure"] = {
1269541,
},
["Amélioration Création de diversion"] = {
1269542,
},
["Amélioration Pulsation eccentromagique"] = {
1269543,
},
["Hypo-vitesse X6000"] = {
1269556,
},
["Récupérer un lampaluire du Consortium"] = {
1269559,
},
["Collect [DNT] [AUTOGEN] 12TR_Amani_Cooking_Skewer01.m2"] = {
1269564,
},
["Collect [DNT] [AUTOGEN] 12TR_Amani_Cooking_Skewer02.m2"] = {
1269566,
},
["Collect [DNT] [AUTOGEN] 12TR_Amani_Ritual_LoaShrine_Lynx01.m2"] = {
1269567,
},
["Collect [DNT] [AUTOGEN] 12TR_Amani_Ritual_LoaShrine_Eagle01.m2"] = {
1269569,
},
["Récupérer une enclume d’Harandar"] = {
1269570,
},
["Récupérer un narguilé tazaveshi"] = {
1269571,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy01.m2"] = {
1269576,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy03.m2"] = {
1269578,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy06.m2"] = {
1269595,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy08.m2"] = {
1269598,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy10.m2"] = {
1269599,
},
["Récupérer une bannière de l’avant-garde en lambeaux"] = {
1269607,
},
["Sculptage"] = {
1269612,
1269618,
1269620,
1269621,
1269622,
1306484,
1306485,
},
["Récupérer une chaise en bois sculptée"] = {
1269615,
},
["Architoutou"] = {
1269627,
},
["Récupérer un pennon haranir"] = {
1269681,
},
["Récupérer une protection des Shul’ka"] = {
1269683,
},
["Récupérer une parcelle de gazon du creux Bois-des-Brumes"] = {
1269684,
},
["Récupérer une étendue de gazon du creux Bois-des-Brumes"] = {
1269685,
},
["Récupérer une parcelle de gazon du cap Fondateur"] = {
1269686,
},
["Récupérer une étendue de gazon du cap Fondateur"] = {
1269687,
},
["Récupérer un pressoir à vin robuste"] = {
1269689,
},
["Récupérer une barricade de baston"] = {
1269690,
},
["Récupérer un brasero mystique du Sombre Maître"] = {
1269691,
},
["Récupérer un rouleau de corde embobiné"] = {
1269693,
},
["Récupérer un filet de pêche de Tranchevent"] = {
1269694,
},
["Collect [DNT] [AUTOGEN] 12PH_Leg_12BE_BloodElf_Structure_Statue02.M2 - DUPLICATE do not use"] = {
1269695,
},
["Récupérer une superbe bibliothèque monumentale"] = {
1269696,
},
["Collect [DNT] [AUTOGEN] 12PH_Leg_12BE_BloodElf_Decor_DraperySet01_Small.M2"] = {
1269697,
},
["Récupérer une flaurore suspendue"] = {
1269698,
},
["Récupérer une réplique de la protection de Wey’nan"] = {
1269699,
},
["Récupérer un lit incliné haranir"] = {
1269700,
},
["Récupérer une lampe en fleur d’Harandar"] = {
1269701,
},
["[DNT] [AUTOGEN] Collect 11WE_WildElves_Lighting_Campfire01_off.m2 - DO NOT USE - no off lights"] = {
1269702,
},
["Récupérer une réplique de la racine du monde"] = {
1269703,
},
["Récupérer un réverbère lumiracine"] = {
1269704,
},
["Récupérer un tonneau d’énergie du Consortium"] = {
1269705,
},
["Récupérer un tonneau d’énergie vide du Consortium"] = {
1269706,
},
["Récupérer un collecteur d’énergie du Consortium"] = {
1269708,
},
["Récupérer une caisse d’énergie du Consortium"] = {
1269709,
},
["Récupérer une caisse d’énergie vide du Consortium"] = {
1269710,
},
["Récupérer une bannière d’énergie du Consortium"] = {
1269711,
},
["Récupérer un réverbère ren’dorei"] = {
1269712,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Cooking_Cup02.m2"] = {
1269713,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Cooking_Cup03.m2"] = {
1269714,
},
["Récupérer un lion en peluche adorable"] = {
1269715,
},
["Récupérer un loup en peluche adorable"] = {
1269716,
},
["Luma"] = {
1269889,
},
["Planche pourrie"] = {
1269898,
},
["Récupérer un bougeoir vignéclat d’Harandar"] = {
1269938,
},
["Récupérer un réverbère vignéclat d’Harandar"] = {
1269943,
},
["Récupérer une lanterne vignéclat d’Harandar"] = {
1269944,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_11WE_WildElves_Special_Mural05.M2"] = {
1269948,
},
["Récupérer un râtelier d’armes de Lune-d’Argent"] = {
1269951,
},
["Récupérer un tapis de couloir cramoisi de Lune-d’Argent"] = {
1269953,
},
["Récupérer un tapis prune des Chants éternels"] = {
1269956,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Decor_PlanterFloating01.m2"] = {
1269959,
},
["Récupérer une coupe dorée des Chants éternels"] = {
1269963,
},
["Récupérer un coussin confortable pérégrin"] = {
1269964,
},
["Brosse de mythologue"] = {
1269965,
},
["Récupérer une garde-robe dorée en bois clair"] = {
1269968,
},
["Récupérer un rideau bleu ciel doré"] = {
1269974,
},
["Récupérer une jardinière flottante délicate"] = {
1269989,
},
["Récupérer un miroir en verre ensoleillé"] = {
1270008,
},
["Ensemble : armure de l’aspirant galactique en étoffe"] = {
1270075,
},
["Ensemble : armure de l’aspirant galactique en cuir"] = {
1270090,
},
["Ensemble : cotte de mailles de l’aspirant galactique"] = {
1270091,
},
["Ensemble : armure de l’aspirant galactique en plaques"] = {
1270092,
},
["Arsenal : armes de l’aspirant galactique"] = {
1270100,
},
["Ensemble : armure du belliciste galactique en étoffe"] = {
1270109,
},
["Ensemble : armure du belliciste galactique en cuir"] = {
1270110,
},
["Ensemble : cotte de mailles du belliciste galactique"] = {
1270111,
},
["Ensemble : armure du belliciste galactique en plaques"] = {
1270112,
},
["Arsenal : armes du belliciste galactique"] = {
1270113,
},
["Récupérer une grande table en bois clair"] = {
1270129,
},
["Récupérer une table ornée en bois clair"] = {
1270130,
},
["Récupérer une étagère de livres de magistère"] = {
1270131,
},
["Récupérer un présentoir à bibelots de Lune-d’Argent"] = {
1270132,
},
["Récupérer une étagère flottante en spirale"] = {
1270133,
},
["Récupérer une bibliothèque tournoyante sin’dorei"] = {
1270134,
},
["Récupérer des archives tournantes de Lune-d’Argent"] = {
1270135,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Storage_Gourd02.m2"] = {
1270136,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Structure_LargeTent01.m2"] = {
1270137,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Storage_Gourd03.m2"] = {
1270138,
},
["Récupérer une table longue clandestine"] = {
1270139,
},
["Récupérer un grrgl beige tout doux"] = {
1270140,
},
["Récupérer une caisse elfe du Vide robuste"] = {
1270141,
},
["Récupérer un grrgl couleur écume tout doux"] = {
1270142,
},
["Récupérer un grrgl jaune safran tout doux"] = {
1270143,
},
["Récupérer un grrgl vert sauge tout doux"] = {
1270144,
1276128,
},
["Fontaine énigmatique"] = {
1270149,
},
["Cellule de mana volatil reconvertie"] = {
1270337,
},
["Récupérer un arbre à floraison printanière"] = {
1270358,
},
["Récupérer une mare arborée à floraison printanière"] = {
1270359,
},
["Récupérer un grrgl bleu lavande tout doux"] = {
1270360,
},
["Récupérer un grrgl rose tout doux"] = {
1270361,
},
["Récupérer un grrgl doré tout doux"] = {
1270362,
},
["Récupérer un grrgl vert citron tout doux"] = {
1270363,
},
["Récupérer un grrgl orange tout doux"] = {
1270364,
},
["Récupérer un grrgl céruléen tout doux"] = {
1270365,
},
["Récupérer un grrgl bleu Alliance tout doux"] = {
1270366,
},
["Récupérer un grrgl rouge Horde tout doux"] = {
1270367,
},
["Récupérer un grrgl pourpre tout doux"] = {
1270368,
},
["Récupérer un grrgl vert tout doux"] = {
1270369,
},
["Récupérer un grrgl rouge tout doux"] = {
1270370,
},
["Récupérer un grrgl bleu tout doux"] = {
1270372,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_KnickKnack11.M2"] = {
1270373,
},
["Récupérer un chaudron haranir bouillonnant"] = {
1270377,
},
["Récupérer une caisse de stockage amani"] = {
1270378,
},
["Récupérer une caisse amani en osier"] = {
1270380,
},
["Récupérer un panier amani simple"] = {
1270381,
},
["Collect [DNT] [AUTOGEN] 12TR_Amani_Storage_Basket02.m2"] = {
1270382,
},
["Récupérer un panier amani fermé par une corde"] = {
1270383,
},
["Collecter un panier à offrandes amani endommagé"] = {
1270384,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Cooking_Ladle01.m2"] = {
1270385,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Structure_Statue03.M2"] = {
1270386,
},
["Récupérer une bouteille de mystère liquide fermée"] = {
1270445,
},
["Costume de Murloc de rechange"] = {
1270517,
},
["Couette volante confortable duveteuse"] = {
1270520,
},
["Couette volante confortable rugueuse"] = {
1270521,
},
["Couette volante confortable de Bel’ameth"] = {
1270522,
},
["Couette volante confortable de Lune-d’Argent"] = {
1270523,
},
["Willie"] = {
1270553,
},
["Étreinte des Naaru"] = {
1270583,
},
["Collect [DNT] [AUTOGEN] 12TR_Amani_Storage_Basket06.m2"] = {
1270624,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Defense_Weaponrack01.m2"] = {
1270625,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Defense_WeaponrackEmpty01.m2"] = {
1270626,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Structure_Statue04.M2"] = {
1270627,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Structure_LargeTent02.m2"] = {
1270628,
},
["Récupérer une malle elfe du Vide robuste"] = {
1270629,
},
["Dérivateur de trop-plein"] = {
1270634,
},
["Ensemble : atours envahissants"] = {
1270653,
},
["Ensemble : tenue couvre-ostéon"] = {
1270664,
},
["Ensemble : bryotenue ancienne"] = {
1270669,
},
["Ensemble : armure d’épines rampantes"] = {
1270670,
},
["Arsenal : armes des terres des Racines"] = {
1270671,
},
["Chlorocéros exubérant"] = {
1270673,
},
["Chlorocéros vif"] = {
1270675,
},
["Récupérer un bardeau de toit de Tranchevent"] = {
1270683,
},
["Récupérer une pile de bardeaux de toit de Tranchevent"] = {
1270684,
},
["Récupérer une petite botte de foin"] = {
1270685,
},
["Récupérer une grue de construction de Tranchevent"] = {
1270686,
},
["Récupérer une enclume amani"] = {
1270720,
},
["Récupérer un établi de maître-forge amani"] = {
1270721,
1306490,
},
["Ouverture de la cache de la colonie"] = {
1270733,
},
["Laisse sacrée pour mascotte"] = {
1270734,
},
["Récupérer une forge amani"] = {
1270747,
},
["Récupérer un crâne rituel amani incrusté d’émeraudes"] = {
1270748,
},
["Récupérer un crâne-maléfice de redimensionnement d’Eskrokar"] = {
1270749,
},
["Récupérer un miroir folklorique purifié"] = {
1270751,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_WallLamp01.m2"] = {
1270752,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_Table_Bar_Small01.m2"] = {
1270753,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_Gazebo02.M2"] = {
1270754,
},
["Récupérer un tapis de compagnon adorable"] = {
1270755,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_Sconce01.M2"] = {
1270756,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_Window_Interior01.M2"] = {
1270757,
},
["Récupérer une petite treille robuste en bois"] = {
1270758,
},
["Lieur de joyaux radieux"] = {
1270804,
},
["Pierre de foyer de la Traque"] = {
1270814,
},
["Collecter une pièce circulaire lumineuse"] = {
1290139,
},
["Projecteur émotionnel Mod. 7"] = {
1270879,
},
["Paquet d’écus de l’aube d’aventure"] = {
1270905,
},
["Sacoche vénérable d’écus de l’aube de vétéran"] = {
1270910,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_Rug03.m2"] = {
1270925,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_Rug04.m2"] = {
1270926,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Bonfire01.m2"] = {
1270927,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Candle01.m2"] = {
1270928,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Torch01.m2"] = {
1270929,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_Rock01.m2"] = {
1270930,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_Rock02.m2"] = {
1270931,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_Rock03.m2"] = {
1270932,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_Rug05.m2"] = {
1270933,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Bonfire02.m2"] = {
1270934,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Torch02.m2"] = {
1270935,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Torch03.m2"] = {
1270936,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Bonfire01_Unlit.M2"] = {
1270937,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Bonfire02_Unlit.M2"] = {
1270938,
},
["Récupérer un coffre fongique"] = {
1271024,
},
["Récupérer un coffre abondant d’archéologue"] = {
1271025,
},
["Récupérer un tabernacle du Crépuscule"] = {
1271026,
},
["Récupérer une enseigne de magasin d’alchimie de minuit"] = {
1271028,
},
["Récupérer une enseigne de magasin de forge de minuit"] = {
1271029,
},
["Récupérer une enseigne de magasin de cuisine de minuit"] = {
1271030,
},
["Récupérer une enseigne de magasin d’enchantement de minuit"] = {
1271031,
},
["Récupérer une enseigne de magasin d’ingénierie de minuit"] = {
1271032,
},
["Récupérer une enseigne de magasin de pêche de minuit"] = {
1271033,
},
["Récupérer une enseigne de magasin d’herboristerie de minuit"] = {
1271034,
},
["Récupérer une enseigne de magasin de calligraphie de minuit"] = {
1271035,
},
["Récupérer une enseigne de magasin de joaillerie de minuit"] = {
1271036,
},
["Récupérer une enseigne de magasin de travail du cuir de minuit"] = {
1271037,
},
["Récupérer un butin de garde-cœur"] = {
1271038,
},
["Récupérer un reliquaire emballé de racines"] = {
1271039,
},
["Chaîne éternelle de Chantevide"] = {
1271211,
},
["Récupérer un tapis rond cénarien"] = {
1271214,
},
["Ensemble : armure de chevalier de la mort du gladiateur galactique"] = {
1271215,
},
["Ensemble : armure de chasseur de démons du gladiateur galactique"] = {
1271216,
},
["Ensemble : armure de druide du gladiateur galactique"] = {
1271217,
},
["Ensemble : armure d’évocateur du gladiateur galactique"] = {
1271218,
},
["Ensemble : armure de chasseur du gladiateur galactique"] = {
1271220,
},
["Récupérer un paillasson de roc-logis"] = {
1271224,
},
["Ensemble : armure de mage du gladiateur galactique"] = {
1271227,
},
["Ensemble : armure de moine du gladiateur galactique"] = {
1271230,
},
["Ensemble : armure de paladin du gladiateur galactique"] = {
1271232,
},
["Ensemble : armure de prêtre du gladiateur galactique"] = {
1271235,
},
["Ensemble : armure de voleur du gladiateur galactique"] = {
1271239,
},
["Ensemble : armure de chaman du gladiateur galactique"] = {
1271241,
},
["Ensemble : armure de démoniste du gladiateur galactique"] = {
1271243,
},
["Ensemble : armure de guerrier du gladiateur galactique"] = {
1271244,
},
["Arsenal : armes du gladiateur galactique"] = {
1271245,
},
["Ensemble : armure de chevalier de la mort du gladiateur galactique d’élite"] = {
1271246,
},
["Ensemble : armure de chasseur de démons du gladiateur galactique d’élite"] = {
1271247,
},
["Ensemble : armure de druide du gladiateur galactique d’élite"] = {
1271248,
},
["Ensemble : armure d’évocateur du gladiateur galactique d’élite"] = {
1271249,
},
["Ensemble : armure de chasseur du gladiateur galactique d’élite"] = {
1271250,
},
["Ensemble : armure de mage du gladiateur galactique d’élite"] = {
1271251,
},
["Ensemble : armure de moine du gladiateur galactique d’élite"] = {
1271252,
},
["Ensemble : armure de paladin du gladiateur galactique d’élite"] = {
1271253,
},
["Ensemble : armure de prêtre du gladiateur galactique d’élite"] = {
1271254,
},
["Ensemble : armure de voleur du gladiateur galactique d’élite"] = {
1271255,
},
["Ensemble : armure de chaman du gladiateur galactique d’élite"] = {
1271256,
},
["Ensemble : armure de démoniste du gladiateur galactique d’élite"] = {
1271257,
},
["Ensemble : armure de guerrier du gladiateur galactique d’élite"] = {
1271258,
},
["Arsenal : armes du gladiateur galactique d’élite"] = {
1271259,
},
["Récupérer un ancien coffre kaldorei"] = {
1271268,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Cooking_Food01.m2"] = {
1271269,
},
["Récupérer une enseigne de magasin de minage de minuit"] = {
1271270,
},
["Récupérer une enseigne de magasin de dépeçage de minuit"] = {
1271271,
},
["Récupérer une enseigne de magasin de couture de minuit"] = {
1271272,
},
["Récupérer un coffre renforcé amani"] = {
1271273,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Cooking_Food02.m2"] = {
1271274,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Cooking_Food03.m2"] = {
1271275,
},
["Récupérer un plateau de charcuterie d’Harandar"] = {
1271276,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Defense_WoodenSpike01.m2"] = {
1271278,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Defense_WoodenSpike02.m2"] = {
1271279,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Storage_Gourd04.m2"] = {
1271281,
},
["Héritages d’Atal’Aman"] = {
1271291,
},
["Récupérer un œuf de phénix béni"] = {
1271354,
},
["Balise d’abondance"] = {
1271425,
},
["Récupérer une carte de préparation de bataille de Scareffroi"] = {
1271486,
},
["Récupérer un oreiller haranir ferme"] = {
1271488,
},
["Récupérer un oreiller luxueux haranir en cuir"] = {
1271489,
},
["Récupérer une couverture haranir chaude"] = {
1271490,
},
["Récupérer un champifaille iridescent étrange"] = {
1271491,
},
["Collect [DNT] [AUTOGEN] 12ESW_Main_Topiary_CubeYellow_B02.m2"] = {
1271492,
},
["Récupérer une jarre de stockage sin’dorei"] = {
1271493,
},
["Récupérer un tabouret bloc de bois"] = {
1271494,
},
["Collect [DNT] [AUTOGEN] 12TR_Amani_Crafting_ToolRack01.m2"] = {
1271495,
},
["Récupérer une broche de cuisine de plongée"] = {
1271496,
},
["Récupérer un hamac forestier de Zul’Aman"] = {
1271497,
},
["Récupérer une barricade galactique marquée par le Vide"] = {
1271498,
},
["Récupérer une étagère à trois niveaux de Zul’Aman"] = {
1271499,
},
["Récupérer un cadre à trophée amani"] = {
1271500,
},
["Collecter un trophée de chasse amani mural"] = {
1271501,
},
["Récupérer un repose-armes de Zul’Aman"] = {
1271502,
},
["Récupérer une forge bourgeonnante"] = {
1271503,
},
["Récupérer un appel d’On’ohia"] = {
1271504,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Defense_Bow01.m2"] = {
1271505,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Defense_Quiver01.m2"] = {
1271506,
},
["Récupérer une flèche sifflante haranir"] = {
1271507,
},
["Collect [DNT] [AUTOGEN] 12ESW_main_tree_cypressRed_a02.m2"] = {
1271508,
},
["Récupérer un réverbère de veille doré"] = {
1271509,
},
["Récupérer une lanterne à flamme sanctifiée"] = {
1271510,
},
["Récupérer un mur de mousse luméclat"] = {
1271512,
},
["Récupérer une mangeoire rutaani"] = {
1271515,
},
["Récupérer un abreuvoir à oiseaux rutaani"] = {
1271516,
},
["Récupérer un perchoir rutaani"] = {
1271517,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Ritual_Tome_Bloodknight01_Open.m2"] = {
1271518,
},
["Récupérer un totem rituel amani"] = {
1271519,
},
["Faucon des flèches gangrené"] = {
1271549,
},
["Récupérer un toit de niche Pattounes et Cie de Durotar"] = {
1271555,
},
["Récupérer un toit de niche Pattounes et Cie des Chants éternels"] = {
1271556,
},
["Récupérer un toit de niche Pattounes et Cie de Sombrevallon"] = {
1271558,
},
["Récupérer une glacière solide"] = {
1271559,
},
["Récupérer une grande bouteille de mystère liquide fermée"] = {
1271560,
},
["Récupérer une petite bouteille de mystère liquide fermée"] = {
1271561,
},
["Récupérer un cadeau de Gilnéas intact"] = {
1271562,
},
["Récupérer une cage de merlebleu dorée"] = {
1271563,
},
["Récupérer un kit de jeu Panneau et panier"] = {
1271564,
},
["Amanite folletête"] = {
1271680,
},
["Wyrm de mana délié"] = {
1271698,
},
["Récupérer une table de salle à manger amani"] = {
1271716,
},
["Récupérer un brasero amani suspendu"] = {
1271717,
},
["Récupérer une torche de voyage amani"] = {
1271718,
},
["Récupérer un autel de rituel amani"] = {
1271719,
},
["Récupérer un brûle-encens amani"] = {
1271720,
},
["Récupérer un tambour de guerre amani"] = {
1271721,
},
["Récupérer un visage amani colossal en pierre"] = {
1271722,
},
["Récupérer un brasero de Lumière du Vide"] = {
1271723,
},
["Récupérer un mannequin d’entraînement du Vide cosmique"] = {
1271724,
},
["Récupérer une console de contrôle domanaar"] = {
1271726,
},
["Récupérer un cristal d’invocation du Vide cosmique"] = {
1271727,
},
["Récupérer un tonneau cosmique"] = {
1271728,
},
["Récupérer une caisse du Vide cosmique"] = {
1271730,
},
["Récupérer une cache de Vide cosmique"] = {
1271731,
},
["Récupérer un orbe gravitationnel du Vide cosmique"] = {
1271732,
},
["Récupérer un orbe du Vide cosmique"] = {
1271733,
},
["Récupérer un orbe de commandement galactique"] = {
1271734,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_KnickKnack12.M2"] = {
1271735,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_Plate01.m2"] = {
1271736,
},
["Récupérer un pousse-pousse verni de Kun-Lai"] = {
1271782,
},
["Récupérer l’idole taillée d’Akil’zon, Loa de la victoire"] = {
1271784,
},
["Récupérer une bannière cosmique ouvragée"] = {
1271785,
},
["Récupérer une baignoire elfe élégante"] = {
1271786,
},
["Récupérer une baignoire elfe élégante vide"] = {
1271787,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_Sofa_Medium01.m2"] = {
1271791,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_TableLight02.M2"] = {
1271792,
},
["Récupérer un brise-vue pandaren doré"] = {
1271810,
},
["Razeshi C."] = {
1271843,
},
["Spore de foyer de mycomancie"] = {
1299014,
},
["Récupérer un écran de Zapotron 3000"] = {
1271900,
},
["Toucher sanctifié"] = {
1271918,
},
["Récupérer un paillasson naturellement classe"] = {
1271935,
},
["Récupérer un vase simplement décoré et les fleurs"] = {
1271936,
},
["Victoire éclatante"] = {
1271973,
},
["Invocation de spécialiste de la vente du Gouffre"] = {
1271978,
},
["Vidou"] = {
1271988,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_Worgen_Bench_02.M2"] = {
1272039,
},
["Récupérer une boîte aux lettres de Totem-du-Tonnerre"] = {
1272040,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_7NE_Nightelf_Chair03.M2"] = {
1272041,
},
["Récupérer une tapisserie amani en tisse-ciel"] = {
1272042,
},
["Récupérer une tapisserie amani en verteliane"] = {
1272043,
},
["Récupérer une tapisserie amani en terrepeau"] = {
1272044,
},
["Récupérer une torche elfe du Vide"] = {
1272045,
},
["Récupérer un feu de camp du Vide cosmique"] = {
1272046,
},
["Collecter une tapisserie amani bleue"] = {
1272047,
},
["Collecter une tapisserie amani verte"] = {
1272048,
},
["Collecter une tapisserie amani marron"] = {
1272049,
},
["Collect [DNT] [AUTOGEN] 12VDL_Arid_Tendril_Top_B01.m2"] = {
1272050,
},
["Collect [DNT] [AUTOGEN] 12VDL_Main_Plant_JellyPod_B02.m2"] = {
1272051,
},
["Collect [DNT] [AUTOGEN] 12VDL_Arid_Plant_GlowShrub_A03.m2"] = {
1272052,
},
["Collect [DNT] [AUTOGEN] 12VDL_Arid_Plant_VoidFingers_B01.m2"] = {
1272053,
},
["Récupérer une cellule de détention liée par le Vide"] = {
1272054,
},
["Récupérer une gueule du Vide chaotique"] = {
1272055,
},
["Collecter une caisse de stockage domanaar ouverte"] = {
1272056,
},
["Récupérer une caisse de stockage domanaar ficelée"] = {
1272057,
},
["Collect [DNT] [AUTOGEN] 12XP_Generic_BearTotem_Ice01.m2"] = {
1272058,
},
["Collect [DNT] [AUTOGEN] 12XP_Generic_ElementalFloatingRocks01.m2"] = {
1272059,
},
["Récupérer un cristal de tourment de l’imperator"] = {
1272060,
},
["Récupérer un œuf de trigore voltaïque"] = {
1272061,
},
["Récupérer un moteur rituel de l’Ost dévorant"] = {
1272063,
},
["Récupérer une barricade elfe du Vide robuste"] = {
1272087,
},
["Récupérer un tonneau elfe du Vide"] = {
1272088,
},
["Collect [DNT] [AUTOGEN] 12VE_VoidElf_Special_SingularityAnchor01_Base01.m2"] = {
1272089,
},
["Collect [DNT] [AUTOGEN] 12VE_VoidElf_Special_SingularityAnchor01_Bomb01.m2"] = {
1272090,
},
["Creuset des énergies erratiques"] = {
1272091,
},
["Don de vitesse"] = {
1272148,
1279743,
1279747,
},
["Bourse de marnes de Lumière du Vide de Gouffre"] = {
1272164,
},
["Jeune braisaile"] = {
1272165,
},
["Récupérer un banc en ardoise amani"] = {
1272177,
},
["Drapeau de la victoire galactique"] = {
1272178,
},
["Récupérer un râtelier d’armes elfe du Vide"] = {
1272186,
},
["Récupérer une malle elfe du Vide robuste ouverte"] = {
1272187,
},
["Collect [DNT] [AUTOGEN] 12VE_VoidElf_Storage_Crate04.m2"] = {
1272190,
},
["Récupérer une sacoche de voyage cosmique"] = {
1272191,
},
["Récupérer une tente en flèche ren’dorei"] = {
1272192,
},
["Collect [DNT] [AUTOGEN] 12VE_VoidElf_Structure_Tent02.m2"] = {
1272193,
},
["Exsangoissination"] = {
1272270,
},
["Bénédiction de toute-puissance"] = {
1272321,
},
["Rituel cosmique"] = {
1272307,
},
["Bénédiction de zèle"] = {
1272350,
},
["Récupérer une porte des égouts de Dalaran"] = {
1272373,
},
["Récupérer un tapis scarabée roulé"] = {
1272374,
},
["Récupérer une bannière à anneaux de l’aspirant"] = {
1272375,
},
["Récupérer une étagère murale de Valdrakken"] = {
1272377,
},
["Récupérer un grrgl vert marin tout doux"] = {
1272391,
},
["Récupérer un grrgl marron tout doux"] = {
1272392,
},
["Récupérer un grrgl jaune paille tout doux"] = {
1272393,
},
["Récupérer un grrgl rouge sang tout doux"] = {
1272394,
},
["Récupérer un grrgl couleur boule de gomme tout doux"] = {
1272396,
1275765,
},
["Récupérer un grrgl violet tout doux"] = {
1272397,
},
["Récupérer un grrgl vert olive tout doux"] = {
1272398,
},
["Récupérer un grrgl prune tout doux"] = {
1272399,
},
["Récupérer un grrgl couleur tangerine tout doux"] = {
1272400,
},
["Récupérer un grrgl bleu saphir tout doux"] = {
1272401,
},
["Récupérer un grrgl vert trèfle tout doux"] = {
1272402,
},
["Récupérer un grrgl couleur pêche tout doux"] = {
1272403,
},
["Récupérer une fenêtre de jardin luxuriant"] = {
1272404,
},
["Cuirasse d’ultradon"] = {
1272460,
},
["Signal de colis interdimensionnel"] = {
1272463,
},
["Cloche cosmique"] = {
1272482,
},
["Récupérer un flacon sin’dorei verni"] = {
1272499,
},
["Récupérer une torche du Conseil des ombres"] = {
1272500,
},
["Récupérer un engrenage multifonction redimensionnable"] = {
1272501,
},
["Récupérer un gadget de défense de domicile"] = {
1272502,
},
["Récupérer un sac d’étouffante"] = {
1272504,
},
["Récupérer un bougeoir solaire de Dalaran"] = {
1272505,
},
["Récupérer un mur de trains joyeux de Mizanjoie"] = {
1272506,
},
["Récupérer une selle de rechange gilnéenne"] = {
1272507,
},
["Récupérer une bannière du cœur de la Forêt"] = {
1272509,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_PA_innBench_01.M2"] = {
1272510,
},
["Récupérer un berceau de flammes de Zul’Aman"] = {
1272511,
},
["Récupérer un brasero de tombe maléficié"] = {
1272512,
},
["Récupérer un attrape-maléfices amani"] = {
1272513,
},
["Collecter un canoë de pêche amani"] = {
1272514,
},
["Collecter une rame amani usée"] = {
1272515,
},
["Récupérer un couchage elfe du Vide"] = {
1272516,
},
["Récupérer un cabinet de curiosités de bon augure"] = {
1272517,
},
["Récupérer un bureau de maître des encres de bon augure"] = {
1272518,
},
["Récupérer un arbre de la fortune de bon augure"] = {
1272519,
},
["Récupérer une lanterne de carpe dorée de bon augure"] = {
1272520,
},
["Récupérer un lion impérial de bon augure"] = {
1272521,
},
["Brann-O-Vision 3000"] = {
1272576,
},
["Agitateur d’angoisse d’Astalor"] = {
1272690,
1272693,
},
["Épreuves de chasse à la florafaune"] = {
1272785,
},
["Récupérer une préparation d’alchimie arakkoa"] = {
1272805,
},
["Récupérer une bouteille d’alchimie arakkoa"] = {
1272806,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_7NE_Druid_StoneRune01.M2"] = {
1272808,
},
["Scintillombre"] = {
1272852,
},
["Médusa"] = {
1272858,
},
["Récupérer une table souterraine décorée"] = {
1272869,
},
["Récupérer un étal de marchandage de Terreau"] = {
1272870,
},
["Récupérer un bol de Terreau en céramique"] = {
1272871,
},
["Récupérer des bougies de Zaralek"] = {
1272872,
},
["Récupérer une arche de Terreau"] = {
1272873,
},
["Récupérer une jarre flairane poisseuse"] = {
1272874,
},
["Récupérer un escargot de transport de Zaralek"] = {
1272875,
},
["Récupérer de l’encens au parfum capiteux"] = {
1272876,
},
["Récupérer une table souterraine sous-décorée"] = {
1272877,
},
["Récupérer un pot sur roues de Terreau"] = {
1272878,
},
["Récupérer un seau du maître du four"] = {
1272879,
},
["Floraison tellurique"] = {
1272939,
},
["Récupérer un jeu de société « En pogne »"] = {
1273056,
},
["Médaillon de lynx porte-bonheur"] = {
1273106,
},
["Ensemble : habits cramoisis de courtisan"] = {
1273109,
},
["Kai"] = {
1273131,
},
["Récupérer un portail de transposition du Consortium désactivé"] = {
1273136,
},
["Récupérer un plat flairan copieux"] = {
1273137,
},
["Récupérer un pilier brasero de Zul’Aman"] = {
1273138,
},
["Collect [DNT] [AUTOGEN] 12DU_MaisaraHills_Ritual_EncounterAltar01.M2"] = {
1273139,
},
["Granule de soleil étincelant"] = {
1273357,
},
["Pierre de foyer de garde-cœur"] = {
1273401,
},
["Récupérer une statue de fierté pérégrine"] = {
1274824,
},
["Récupérer une holo-jonction draeneï"] = {
1275561,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_WaterWell01.M2"] = {
1275562,
},
["[DNT] Generic - Update Interaction"] = {
1275652,
},
["Arsenal : Lame du Crépuscule"] = {
1275718,
},
["Récupérer un auvent amani fortifié"] = {
1275754,
},
["Récupérer un grrgl rouge tomate tout doux"] = {
1275763,
},
["Récupérer un grrgl jaune citron tout doux"] = {
1275764,
},
["Récupérer un grrgl menthe tout doux"] = {
1275766,
},
["Récupérer un grrgl magenta tout doux"] = {
1275767,
},
["Récupérer un grrgl coucher de soleil tout doux"] = {
1275768,
},
["Récupérer un grrgl mauve tout doux"] = {
1275769,
},
["Récupérer un grrgl nacré tout doux"] = {
1275771,
},
["Récupérer un grrgl noir charbon tout doux"] = {
1275773,
},
["Récupérer un grrgl noir onyx tout doux"] = {
1275774,
},
["Récupérer un grrgl lumineux tout doux"] = {
1275775,
},
["Récupérer un grrgl vert genévrier tout doux"] = {
1275776,
},
["Ensemble : habits viridiens de courtisan"] = {
1275879,
},
["Ensemble : habits azur de courtisan"] = {
1275881,
},
["Ensemble : habits ombreux de courtisan"] = {
1275882,
},
["Ensemble : habits lumineux de courtisan"] = {
1275883,
},
["Ensemble : vêtements cramoisis d’augure"] = {
1275884,
},
["Ensemble : vêtements viridiens d’augure"] = {
1275892,
},
["Ensemble : vêtements azur d’augure"] = {
1275893,
},
["Ensemble : vêtements ombreux d’augure"] = {
1275894,
},
["Ensemble : vêtements lumineux d’augure"] = {
1275896,
},
["Enclume dorée de Lune-d’Argent"] = {
1276108,
},
["Portemanteau ornemental de Lune-d’Argent"] = {
1276109,
},
["Portemanteau doré de Lune-d’Argent"] = {
1276110,
},
["Enclume ren’dorei"] = {
1276111,
},
["Marteau d’artisanat ouvragé"] = {
1276112,
},
["Récupérer de la terre de Terreau"] = {
1276120,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Decor_DraperySet05.m2"] = {
1276124,
},
["Récupérer un grrgl du Vide tout doux"] = {
1276129,
},
["Récupérer un grrgl de gangrène tout doux"] = {
1276130,
},
["Récupérer un grrgl nacré fantomatique doux"] = {
1276131,
},
["Récupérer un grrgl émeraude tout doux"] = {
1276132,
},
["Récupérer un grrgl métallique tout doux"] = {
1276133,
},
["Récupérer un grrgl verdoyant tout doux"] = {
1276134,
},
["Récupérer un grrgl bleu roi tout doux"] = {
1276135,
},
["Récupérer un grrgl turquoise tout doux"] = {
1276136,
},
["Récupérer un grrgl ocre tout doux"] = {
1276137,
},
["Récupérer une pierre de gué à floraison printanière"] = {
1276140,
},
["Récupérer un brise-vue à floraison printanière"] = {
1276141,
},
["Récupérer une paire de pierres de gué à floraison printanière"] = {
1276142,
},
["Récupérer un trio de pierres de gué à floraison printanière"] = {
1276143,
},
["Récupérer un ensemble de pierres de gué à floraison printanière"] = {
1276144,
},
["Combiner les pièces"] = {
1276160,
},
["Princesse Massacre"] = {
1276430,
},
["Récupérer une statue de gloire pérégrine"] = {
1276489,
},
["Récupérer une table de stockage élégante"] = {
1276634,
},
["Récupérer une bassine elfe élégante"] = {
1276636,
},
["Anu’shalla, Guide de l’Ombre"] = {
1276650,
},
["Fibre d’agonie vivante"] = {
1276678,
},
["Récupérer une effigie de magistère de la Traque"] = {
1276749,
},
["Récupérer une effigie de bricoleur de la Traque"] = {
1276751,
},
["Récupérer une effigie éthérienne de la Traque"] = {
1276753,
},
["Récupérer une effigie de briseur de la Traque"] = {
1276754,
},
["Récupérer une effigie amani de la Traque"] = {
1276755,
},
["Récupérer une effigie rutaani de la Traque"] = {
1276756,
},
["Récupérer une effigie de redresseur de torts de la Traque"] = {
1276757,
},
["Récupérer une effigie de consul de la Traque"] = {
1276758,
},
["Récupérer une effigie d’exécuteur de la Traque"] = {
1276760,
},
["Récupérer une effigie de chevalier errant de la Traque"] = {
1276761,
},
["Récupérer une effigie de misérable de la Traque"] = {
1276763,
},
["Récupérer une effigie de parlépine de la Traque"] = {
1276765,
},
["Récupérer une effigie crépusculaire de la Traque"] = {
1276766,
},
["Récupérer un buste de magistère de la Traque"] = {
1276768,
},
["Récupérer un buste de bricoleur de la Traque"] = {
1276769,
},
["Récupérer un buste éthérien de la Traque"] = {
1276772,
},
["Récupérer un buste de briseur de la Traque"] = {
1276773,
},
["Récupérer un buste amani de la Traque"] = {
1276774,
},
["Récupérer un buste rutaani de la Traque"] = {
1276775,
},
["Récupérer un buste de redresseur de torts de la Traque"] = {
1276776,
},
["Récupérer un buste de consul de la Traque"] = {
1276777,
},
["Récupérer un buste d’exécuteur de la Traque"] = {
1276778,
},
["Récupérer un buste de chevalier errant de la Traque"] = {
1276779,
},
["Récupérer un buste de misérable de la Traque"] = {
1276780,
},
["Récupérer un buste de parlépine de la Traque"] = {
1276783,
},
["Récupérer un buste crépusculaire de la Traque"] = {
1276785,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Crafting_Tongs01.m2"] = {
1276786,
},
["Filet pour hauts fonds"] = {
1277090,
},
["Filet à triple filetage"] = {
1277091,
},
["Ouverture de cache"] = {
1277169,
},
["Récupérer un lit à baldaquin haranir"] = {
1277171,
},
["Récupérer une clôture de lianes fongicienne"] = {
1277172,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Navigation_Fence02.m2"] = {
1277173,
},
["Récupérer un socle de la Traque"] = {
1277174,
},
["Récupérer un socle orné de la Traque"] = {
1277175,
},
["Récupérer une effigie ren’dorei de la Traque"] = {
1277176,
},
["Récupérer une effigie pérégrine de la Traque"] = {
1277177,
},
["Récupérer un buste ren’dorei de la Traque"] = {
1277178,
},
["Récupérer un buste pérégrin de la Traque"] = {
1277179,
},
["Collection des échecs de Sanctuaire"] = {
1277191,
},
["Relocalisateur instable de l’île de Mécagone"] = {
1277282,
},
["Combiner les pages de sonnets"] = {
1277307,
},
["Récupérer un chandelier incurvé surélevé de Tranchevent"] = {
1277392,
},
["Récupérer un chandelier incurvé de Tranchevent"] = {
1277393,
},
["Récupérer un chandelier incurvé à suspension basse de Tranchevent"] = {
1277394,
},
["Restauration des pages"] = {
1277423,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Furniture_Table01.m2"] = {
1277437,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Furniture_Table03.m2"] = {
1277439,
},
["Récupérer le trophée doré de triomphe de la marche sur Quel’Danas"] = {
1277440,
},
["Récupérer un trophée doré de triomphe de la faille du Rêve"] = {
1277441,
},
["Récupérer un trophée doré de triomphe de la flèche du Vide"] = {
1277442,
},
["Récupérer un siège coussiné élégant"] = {
1277650,
},
["[DNT] Looted Boar - Transform CDI"] = {
1277668,
},
["Récupérer un service à thé à floraison printanière"] = {
1277669,
},
["Récupérer une table à floraison printanière"] = {
1277670,
},
["Récupérer une table fongique de jardin luxuriant"] = {
1277671,
},
["Récupérer un chaise en bois de bon augure"] = {
1277672,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Barrel02.M2"] = {
1277673,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Barrel02_Open.M2"] = {
1277674,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Bench_Long01.M2"] = {
1277675,
},
["Siphonneuse du Néant"] = {
1277679,
},
["Vraiment pas une pierre"] = {
1277697,
},
["Boîte de frappe"] = {
1277701,
},
["Pierre ambiguë"] = {
1277702,
},
["Trésor de l’autre"] = {
1277705,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Lighting_LampPost01.m2"] = {
1277750,
},
["[DNT] [AUTOGEN] Collect - Anim doesn't play - Self-Pouring 590 Quel'Lithien Red"] = {
1277751,
},
["Récupérer un belvédère doré de Lune-d’Argent"] = {
1277766,
},
["Récupérer une haie de jardin luxuriant"] = {
1277810,
},
["Récupérer un pot fongique de jardin luxuriant"] = {
1277811,
},
["Récupérer un pique-nique fongique de jardin luxuriant"] = {
1277812,
},
["Récupérer une lanterne à floraison printanière"] = {
1277813,
},
["Récupérer un jardin zen à floraison printanière"] = {
1277814,
},
["Récupérer une mare à floraison printanière"] = {
1277815,
},
["Récupérer un vélum entortillâme"] = {
1277817,
},
["Récupérer un vélum en peau de serpent lisse"] = {
1277818,
1306508,
},
["Pour la Horde"] = {
1277849,
},
["Ensemble : armure luxueuse de la Traque"] = {
1277891,
},
["Ensemble : armure élégante de la Traque"] = {
1277892,
},
["Ensemble : armure robuste de la Traque"] = {
1277893,
},
["Ensemble : armure distinguée de la Traque"] = {
1277894,
},
["Récupérer une lanterne de taverne à suspension courte"] = {
1277985,
},
["Récupérer un grand massif des hauts-fonds de Crocs-Salés"] = {
1277986,
},
["Récupérer un grand massif de cactus de Tranchevent"] = {
1277987,
},
["Récupérer un grand massif de fleurs de Tranchevent"] = {
1277988,
},
["Récupérer un grand massif du havre de Totem-Runique"] = {
1277989,
},
["Récupérer un grand massif des hautes-terres de la Combe-Épineuse"] = {
1277990,
},
["Récupérer un grand massif des Rives des confins"] = {
1277991,
},
["Récupérer un grand massif du cap Fondateur"] = {
1277994,
},
["Récupérer un grand massif du creux Bois-des-Brumes"] = {
1277995,
},
["Récupérer un grand massif des Chênes dorés"] = {
1277996,
},
["Récupérer un grand massif de la crête de Rochevoile"] = {
1277997,
},
["Récupérer un coin de chemin pavé en granit"] = {
1277998,
},
["Récupérer une courbe de chemin pavé en granit"] = {
1277999,
},
["Récupérer une lanterne de taverne suspendue"] = {
1278013,
},
["Récupérer une lanterne de taverne à suspension longue"] = {
1278014,
},
["Récupérer un autel des Shul’ka"] = {
1278045,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Crate02_Open.M2"] = {
1278050,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Rug03.M2"] = {
1278051,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_Zandalari_Mask_01.M2"] = {
1278082,
},
["Mode de déplacement abondant de Dundun"] = {
1278093,
},
["Lancer des en-cas spectraux"] = {
1278220,
},
["Récupérer un long chemin pavé en granit"] = {
1278237,
},
["Récupérer un chemin pavé en granit"] = {
1278238,
},
["Récupérer le trophée resplendissant de triomphe de la marche sur Quel’Danas"] = {
1278755,
},
["Récupérer un trophée resplendissant de triomphe de la faille du Rêve"] = {
1278756,
},
["Récupérer un trophée resplendissant de triomphe de la flèche du Vide"] = {
1278757,
},
["Ensemble : habits de plongée"] = {
1278883,
},
["Ensemble : grande tenue d’abondance"] = {
1278884,
},
["[PH] Hara'ti Set - Yellow"] = {
1278887,
},
["[PH] Hara'ti Set - Blue"] = {
1278888,
},
["Étalage de Lune-d’Argent copieux"] = {
1278895,
},
["Festin fleuri copieux"] = {
1278909,
},
["Farandole quel’dorei copieuse"] = {
1278915,
},
["Célébration d’Harandar copieuse"] = {
1278929,
},
["[DNT] [AUTOGEN] Collect DR_DRAENEI_HOLORUNES02.M2 - Do not use - duplicate"] = {
1278996,
},
["Récupérer l’Œil d’Achérus"] = {
1278997,
},
["Récupérer un creuset porte-cierges"] = {
1278998,
},
["Récupérer un mannequin d’entraînement amani"] = {
1278999,
},
["Cotte d’alchimie thalassienne"] = {
1279123,
},
["Toque blanche thalassienne"] = {
1279124,
},
["Couvre-chef d’enchantement thalassien"] = {
1279125,
},
["Capuche d’herboristerie thalassienne"] = {
1279128,
},
["Ornements de couture thalassiens"] = {
1279129,
},
["[DNT] Hookshot"] = {
1279217,
},
["Récupérer une cuisinière elfe ornée"] = {
1279319,
},
["Sentinelle forge-pierre"] = {
1279352,
},
["Récupérer un chandelier à flamme bleue amani"] = {
1279374,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Ritual_Tome02_Open.m2"] = {
1279375,
},
["Récupérer une table cosmique ouvragée"] = {
1279376,
},
["Récupérer un grill de campement de Tranchevent"] = {
1279377,
},
["Récupérer une meule de foin du cap Fondateur"] = {
1279378,
},
["Récupérer une lanterne à bougie en fer"] = {
1279396,
},
["Nourrir le Vide"] = {
1279511,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_7NB_Nightborn_Fountain03.M2"] = {
1279660,
},
["Récupérer un puits elfe élégant"] = {
1279661,
},
["Récupérer une écurie de jardin luxuriant"] = {
1279662,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_Candelabra01.m2"] = {
1279663,
},
["Récupérer une bougie folklorique purifiée"] = {
1279664,
},
["[DNT] [AUTOGEN] Collect 12PH_Opulent_Chair_Dining_Small01.M2"] = {
1279665,
},
["Récupérer un totem territorial amani"] = {
1279670,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Crafting_Anvil01.m2"] = {
1279671,
},
["Récupérer un couchage elfe du Vide ouvert"] = {
1279672,
},
["Collect [DNT] [AUTOGEN] 12AL_ArmyofLight_Defense_WeaponRack01.m2"] = {
1279673,
},
["Récupérer une clôture dorée de reconnaissance effulgente"] = {
1279674,
},
["KC: Scroll Collected (DNT)"] = {
1279808,
},
["Collect [DNT] [AUTOGEN] 12AL_ArmyofLight_Defense_Spear01.m2"] = {
1279815,
},
["Collect [DNT] [AUTOGEN] 12PH_Leg_6HU_Barracks_WoodBenchSmall.M2"] = {
1279816,
},
["Cataplasme détoxifiant"] = {
1279975,
},
["Colle pour fragment de clé de coffre"] = {
1280020,
},
["Parchemin troll de roulade arc-en-ciel"] = {
1280169,
},
["Récupérer un miroir elfe purifié"] = {
1280260,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Bed_Small01.M2"] = {
1280261,
},
["Récupérer une bannière des Cinq matins"] = {
1280311,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_7NB_Nightborn_Bookshelf01_filled.M2"] = {
1280312,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_Chandelier02.m2"] = {
1280313,
},
["Récupérer un monolithe rituel d’Ula’tek"] = {
1280314,
},
["Récupérer un canalisateur de spécialiste des venins"] = {
1280315,
},
["Test Item [DNT] - Apply Poison - DISPEL TYPE"] = {
1280385,
},
["Test Item [DNT] - If X is poisoned"] = {
1280395,
},
["Test Item [DNT] - While X is poisoned"] = {
1280398,
},
["Test Item [DNT] - When X is poisoned - DISPEL TYPE and Label Script"] = {
1280402,
},
["Test Item [DNT] - Apply Poison - Label"] = {
1280403,
},
["Test Item [DNT] - Dispelling a poison from X - DISPEL TYPE"] = {
1280416,
},
["Test Item [DNT] - Dispelling a poison from X - Label"] = {
1280417,
},
["Test Item [DNT] - When X has poison dispelled"] = {
1280421,
},
["Projecteur gnome"] = {
1280448,
},
["Apprendre Recherche de bois"] = {
1280456,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_7NB_Nightborn_Fountain02.M2"] = {
1280493,
},
["Récupérer une bougie kaldorei purifiée"] = {
1280494,
},
["Tient Tifilou"] = {
1280563,
},
["Chope de taverne"] = {
1280595,
},
["Coupe simple"] = {
1280627,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_7SR_SteppingStone_B01.M2 - duplicate do not use"] = {
1280650,
},
["Vernis de conquérant galactique"] = {
1280759,
},
["Laque de conquérant galactique"] = {
1280764,
},
["Récupérer des fétus de paille détachés"] = {
1280848,
},
["Coupe sophistiquée"] = {
1280849,
},
["Bock lourd"] = {
1280850,
},
["Plateau en bambou"] = {
1280851,
},
["Fromage décoratif"] = {
1280855,
},
["Livre d’histoire"] = {
1280865,
},
["Récupérer un trophée argenté de triomphe de la faille du Rêve"] = {
1280916,
},
["Récupérer le trophée argenté de triomphe de la marche sur Quel’Danas"] = {
1280917,
},
["Don de vigueur"] = {
1280923,
1280924,
1280925,
},
["Manuel d’entraînement des Chevaliers de sang"] = {
1280929,
},
["Libram d’écurie de la Main d’argent"] = {
1280930,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12BE_BloodElf_Navigation_SecretDoor03.M2"] = {
1280942,
},
["Chope impériale"] = {
1280950,
},
["Coupe robuste"] = {
1281013,
},
["Jeune vol-solaire"] = {
1281048,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Folk_Path_SteppingStones01.M2"] = {
1281076,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Folk_Path_SteppingStones02.M2"] = {
1281077,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Folk_Path_SteppingStones03.M2"] = {
1281079,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Folk_Path_SteppingStones04.M2"] = {
1281080,
},
["Bock"] = {
1281320,
},
["Récupérer des fétus de paille épars"] = {
1281321,
},
["Récupérer des fétus de paille emportés par le vent"] = {
1281322,
},
["Récupérer des fétus de paille piétinés"] = {
1281323,
},
["Récupérer une applique murale du cap Fondateur"] = {
1281324,
},
["Récupérer une applique murale de taverne"] = {
1281325,
},
["Réceptacle rouillé"] = {
1281328,
},
["Parure illusoire invoquée – lumière de floraison"] = {
1281332,
},
["Parure illusoire invoquée – étreinte de la nature"] = {
1281333,
},
["Parure illusoire invoquée – touchée par le Vide"] = {
1281334,
},
["Codex sans fin de lumière de floraison"] = {
1281342,
},
["Codex sans fin de grâce de la nature"] = {
1281348,
},
["Codex sans fin touché par le Vide"] = {
1281349,
},
["Récupérer un codex sans fin de lumière de floraison"] = {
1281355,
},
["Récupérer un codex sans fin de grâce de la nature"] = {
1281356,
},
["Récupérer un codex sans fin touché par le Vide"] = {
1281357,
},
["Récupérer un trophée argenté de triomphe de la flèche du Vide"] = {
1281392,
},
["Verre de dégustation"] = {
1281452,
},
["Liens de Lumière du Vide"] = {
1281581,
},
["Planche de fromage"] = {
1281667,
},
["Balise allumée"] = {
1281673,
1281674,
},
["Braise de Jan’alai"] = {
1281691,
},
["Beignet trop cuit"] = {
1281702,
},
["Banc animé"] = {
1282018,
},
["Collier de Lumignon"] = {
1282029,
},
["12.1 Delves - Mixed01 - V04 - Ingredients: Large"] = {
1282081,
},
["Destrier de fer gilnéen"] = {
1282268,
},
["Roncin de voyage de Moulin-de-l’Ambre"] = {
1282274,
},
["Roncin de rebelle de Bois-du-Bûcher"] = {
1282275,
},
["Roncin de loyaliste de Gilnéas"] = {
1282276,
},
["Crochet-venin"] = {
1291718,
},
["Souvenir des défis d’époque"] = {
1282312,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Opulent_Sofa_Medium01.M2"] = {
1282418,
},
["Ensemble : tenue de loyaliste de Gilnéas"] = {
1282420,
},
["Ensemble : tenue de loyaliste de Pierrebraise"] = {
1282421,
},
["Ensemble : tenue de rebelle de Bois-du-Bûcher"] = {
1282424,
},
["Ensemble : tenue de voyage de Moulin-de-l’Ambre"] = {
1282426,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Trellis02.M2"] = {
1282432,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Opulent_WallRack02.M2"] = {
1282433,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Hourglass - Summon"] = {
1282444,
},
["Récupérer une lampe vintage sin’dorei"] = {
1282449,
},
["Arbouin fleuréchine"] = {
1282450,
},
["Arbouin ambréchine"] = {
1282453,
},
["Dégomme-dôme en étercœur"] = {
1282455,
},
["P.A.N. x3"] = {
1282456,
},
["Fusil de compétition thalassienne"] = {
1282457,
},
["Abeille à fiel"] = {
1282471,
},
["Pierre de lest"] = {
1282581,
},
["12.1 Delves - Mixed01 - V04 - Ingredients: Small"] = {
1282661,
},
["[DNT] Sanctum's Decree"] = {
1282741,
},
["Récupérer un tapis de feuilles de jardin luxuriant"] = {
1282788,
},
["Parchemin de réflexion"] = {
1282789,
},
["Akiki"] = {
1282832,
},
["Protection de poudre d’Aln fugace"] = {
1282888,
},
["Faucon-pérégrin corrompu par le Vide"] = {
1282936,
},
["Repas récent"] = {
1282987,
},
["Lancer une glande de zap-viscère"] = {
1282990,
},
["Ensemble : garde de marche-soleil bleue"] = {
1283002,
},
["Éclair de maléfice"] = {
1283079,
},
["Zan"] = {
1283105,
},
["Éclat de lumière fragmenté"] = {
1283377,
},
["Relique de la crypte intrigante"] = {
1283380,
},
["Ensemble : atours de bataille peints de coursenuit"] = {
1283382,
},
["Sandalettes arc-en-ciel"] = {
1283386,
},
["Plaque de pango"] = {
1283490,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12SN_Snakeoid_Decor_Tendril07.m2"] = {
1283492,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12SN_Snakeoid_Decor_Tendril08.m2"] = {
1283493,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Opulent_Table_Bar_Small01.M2"] = {
1283494,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Opulent_Sconce01.M2"] = {
1283495,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 8HU_KULTIRAS_ROPELIGHTS02.M2"] = {
1283497,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 8HU_KULTIRAS_ROPELIGHTS03.M2"] = {
1283498,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 8HU_KULTIRAS_ROPELIGHTS04.M2"] = {
1283499,
},
["Collect [DNT] [AUTOGEN] 12PH_LEG_undead_alchemy_table.M2"] = {
1283500,
},
["Récupérer une méridienne de Sourceroc"] = {
1283501,
},
["Baume du cédraptor"] = {
1283502,
},
["Collect [DNT] [AUTOGEN] 12PH_Shop_Spring_CherryBlossom_HangingLight01.m2"] = {
1283504,
},
["Ensemble : atours de bataille peints de porte-soleil"] = {
1283515,
},
["Ensemble : atours de bataille peints de chasselaube"] = {
1283673,
},
["Parchemin de recherche"] = {
1283790,
},
["Cherche-abysse aile-de-Zoth"] = {
1283837,
},
["Cherchefonds aile-de-Zoth"] = {
1283838,
},
["[PH] Giant Eagle Sunwalker Mount Blue"] = {
1283906,
},
["Roc solaire peint au crépuscule"] = {
1283908,
},
["Roc solaire peint par la flamme"] = {
1283910,
},
["[PH] Giant Eagle Sunwalker Mount White"] = {
1283911,
},
["Ensemble : totem de marche-soleil bleu"] = {
1283969,
},
["Ensemble : totem de marche-soleil sombre"] = {
1283980,
},
["Ensemble : totem de marche-soleil doré"] = {
1283985,
},
["Ensemble : totem de marche-soleil blanc"] = {
1283986,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Gazebo02.M2"] = {
1284111,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Path_SteppingStones01.M2"] = {
1284112,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Path_SteppingStones02.M2"] = {
1284113,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Path_SteppingStones03.M2"] = {
1284114,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Path_SteppingStones04.M2"] = {
1284115,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Opulent_WallLamp01.M2"] = {
1284116,
},
["Récupérer une lampe luminescente elfe purifiée"] = {
1284117,
},
["Teinte du Vide"] = {
1284260,
},
["[DNT] Grant Field Accolade - Currency"] = {
1284514,
},
["Arsenal : armes de brise-drake"] = {
1284566,
},
["Arsenal : armes de damniflore"] = {
1284569,
},
["[DNT] Preyseeker's Prize"] = {
1284573,
},
["Cataclysme cendré doré"] = {
1284640,
},
["Loup de monte déformé par les sha"] = {
1284679,
},
["Mycélium du seigneur des spores"] = {
1284696,
},
["Patte-suie"] = {
1284800,
},
["Glissespore lumineux"] = {
1284973,
},
["Combinaison de délicieux sporencas"] = {
1284976,
},
["Escargot-chardon à pointes"] = {
1284999,
},
["Récupérer une flèche rituelle dévorante"] = {
1285071,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_SucculentShrub_A01.m2"] = {
1285072,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_SucculentShrub_B02.m2"] = {
1285073,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_SucculentShrub_B01.m2"] = {
1285074,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_CactusSaguaro_B01.m2"] = {
1285075,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_CactusSaguaro_B02.m2"] = {
1285076,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_CactusSaguaro_B03.m2"] = {
1285077,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_CactusSaguaro_C02.m2"] = {
1285078,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_CactusSaguaro_D01.m2"] = {
1285079,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_CactusSaguaro_D02.m2"] = {
1285080,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_Grass_A01.m2"] = {
1285081,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_Grass_B01.m2"] = {
1285082,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_Grass_B02.m2"] = {
1285083,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_CactusSpiked_C01.m2"] = {
1285084,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_CactusSpiked_D01.m2"] = {
1285085,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_SucculentShrub_B03.m2"] = {
1285086,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_Coconut_A01.m2"] = {
1285087,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_Coconut_A02.m2"] = {
1285088,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_DesertBrush_A01.m2"] = {
1285089,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_DesertBrush_B02.m2"] = {
1285090,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_DesertBrush_C01.m2"] = {
1285091,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FernDesert_A01.m2"] = {
1285092,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FernDesert_A02.m2"] = {
1285093,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FernDesert_A03.m2"] = {
1285094,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FernDesert_B01.m2"] = {
1285095,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FernDesert_B02.m2"] = {
1285096,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_DuneGrass_A01.m2"] = {
1285097,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_DuneGrass_A02.m2"] = {
1285098,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_DuneGrassDry_A01.m2"] = {
1285099,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_DuneGrassDry_A02.m2"] = {
1285100,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_GrassLush_A01.m2"] = {
1285101,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_GrassLush_B01.m2"] = {
1285102,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_GrassLush_B02.m2"] = {
1285103,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FernLush_A01.m2"] = {
1285104,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FernLush_A02.m2"] = {
1285105,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FernLush_A03.m2"] = {
1285106,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FernLush_B01.m2"] = {
1285107,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FernLush_B02.m2"] = {
1285108,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_CactusPricklyPear_B01.m2"] = {
1285109,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_CactusPricklyPear_D02.m2"] = {
1285110,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_ShrubWild_A01.m2"] = {
1285111,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_ShrubWild_A02.m2"] = {
1285112,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FlowerAster_A01.m2"] = {
1285113,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FlowerAster_A03.m2"] = {
1285114,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_DesertBrushLush_A01.m2"] = {
1285115,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_DesertBrushLush_B02.m2"] = {
1285116,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_DesertBrushLush_C01.m2"] = {
1285117,
},
["Récupérer un râtelier d’armes « Armes interdites » de Bob le tavernier"] = {
1285118,
},
["Jonc fleuri de mande-spores"] = {
1285138,
},
["Sporocœur d’Embourbe-pourri"] = {
1285139,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_AloeBush_A01.m2"] = {
1285217,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_AloeBush_A02.m2"] = {
1285218,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_AloeBush_B01.m2"] = {
1285219,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_AloeBushBlue_A01.m2"] = {
1285220,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_AloeBushBlue_A02.m2"] = {
1285221,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_AloeBushBlue_B01.m2"] = {
1285222,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_BallCactus_A01.m2"] = {
1285223,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_BallCactus_A02.m2"] = {
1285224,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_BallCactus_B01.m2"] = {
1285225,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Tree_Pine_B01.m2"] = {
1285226,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_SucculentPalm_B02.m2"] = {
1285227,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_SucculentPalm_B03.m2"] = {
1285228,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_SucculentPalm_B04.m2"] = {
1285229,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_SucculentPalm_B05.m2"] = {
1285230,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_BushWild_A01.m2"] = {
1285231,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_BushWild_A02.m2"] = {
1285232,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_BushWild_B01.m2"] = {
1285233,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_Tumbleweed_A02.m2"] = {
1285234,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_Tumbleweed_B01.m2"] = {
1285235,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_Palm_A01.m2"] = {
1285236,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_Palm_B01.m2"] = {
1285237,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_Palm_B02.m2"] = {
1285238,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_Palm_B03.m2"] = {
1285239,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_PalmStump_A01.m2"] = {
1285240,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_PalmStump_A02.m2"] = {
1285241,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_PalmLog_A01.m2"] = {
1285242,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_PalmLog_A02.m2"] = {
1285243,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_Baobab_B01.m2"] = {
1285244,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_Baobab_C01.m2"] = {
1285245,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_Baobab_C02.m2"] = {
1285246,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_BaobabYellow_B01.m2"] = {
1285247,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_BaobabYellow_C01.m2"] = {
1285248,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_BaobabYellow_C02.m2"] = {
1285249,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Tree_PineRed_A01.m2"] = {
1285250,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_BushSpriggy_A01.m2"] = {
1285251,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_BushSpriggy_C01.m2"] = {
1285252,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_BushSpriggy_C02.m2"] = {
1285253,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_BushSpriggy_D01.m2"] = {
1285254,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Tree_PineStump_A02.m2"] = {
1285255,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_Blueberry_A01.m2"] = {
1285256,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_Blueberry_B01.m2"] = {
1285257,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_BushBirch_A01.m2"] = {
1285258,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_BushBirch_B01.m2"] = {
1285259,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_BushLeafy_B01.m2"] = {
1285260,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_BushWillow_A01.m2"] = {
1285261,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_BushWillow_A02.m2"] = {
1285262,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_BushWillow_B01.m2"] = {
1285263,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_ClubMoss_B01.m2"] = {
1285264,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_ClubMoss_B02.m2"] = {
1285265,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_Shrub_B01.m2"] = {
1285266,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_ShrubIvy_C01.m2"] = {
1285267,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_Shrub_C01.m2"] = {
1285268,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_ShrubIvy_B01.m2"] = {
1285269,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_ShrubIvy_B02.m2"] = {
1285270,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_ShrubIvy_C02.m2"] = {
1285271,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Tree_Ash_B01.m2"] = {
1285272,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Tree_PineLog_B01.m2"] = {
1285273,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Tree_PineStump_A01.m2"] = {
1285274,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Tree_Ash_B02.m2"] = {
1285275,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Rock_ClusterSmall_B01.m2"] = {
1285276,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Rock_ClusterSmall_B02.m2"] = {
1285277,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Rock_Medium_B01.m2"] = {
1285278,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Rock_Medium_B02.m2"] = {
1285279,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Rock_Medium_B03.m2"] = {
1285280,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Rock_B01.m2"] = {
1285281,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Rock_C01.m2"] = {
1285282,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Rock_C02.m2"] = {
1285283,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Rock_D01.m2"] = {
1285284,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_BushWildDry_A01.m2"] = {
1285285,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_BushWildDry_A02.m2"] = {
1285286,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_BushWildDry_B01.m2"] = {
1285287,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_Acacia_B01.m2"] = {
1285288,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_Acacia_B02.m2"] = {
1285289,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_Acacia_B03.m2"] = {
1285290,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_Acacia_B04.m2"] = {
1285291,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_SucculentSmall_C01.m2"] = {
1285292,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_SucculentSmall_C02.m2"] = {
1285293,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_SucculentSmall_C03.m2"] = {
1285294,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Rock_C03.m2"] = {
1285295,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Bloom_Plant_FlowerBush_B02.m2"] = {
1285296,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Bloom_Plant_FlowerBush_B03.m2"] = {
1285297,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Bloom_Plant_BallCactus_B01.m2"] = {
1285298,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Bloom_Plant_BallCactus_B02.m2"] = {
1285299,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Bloom_Plant_BallCactus_C01.m2"] = {
1285300,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Bloom_Plant_Flower_B01.m2"] = {
1285301,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Rock_Medium_B04.m2"] = {
1285302,
},
["Voile domanaar"] = {
1294419,
},
["Récupérer une pousse de palmier de Zuldazar"] = {
1285511,
},
["Récupérer un palmier de Zuldazar à maturité"] = {
1285512,
},
["Récupérer un palmier de Zuldazar en pleine croissance"] = {
1285513,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Tree_PalmLarge_A01.m2"] = {
1285514,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_FlowerBush_B01.m2"] = {
1285515,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_FlowerBush_B02.m2"] = {
1285516,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_FlowerAccent_C01.m2"] = {
1285517,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_FlowerAccent_D01.m2"] = {
1285518,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_FlowerAccent_D02.m2"] = {
1285519,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_FlowerAccent_D03.m2"] = {
1285520,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Grass_B01.m2"] = {
1285521,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Grass_B02.m2"] = {
1285522,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Grass_B03.m2"] = {
1285523,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Grass_C01.m2"] = {
1285524,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Bush_A01.m2"] = {
1285525,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Bush_C01.m2"] = {
1285526,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Bush_D01.m2"] = {
1285527,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Fern_B01.m2"] = {
1285528,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Fern_B02.m2"] = {
1285529,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Fern_B03.m2"] = {
1285530,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Fern_A01.m2"] = {
1285531,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Fern_A02.m2"] = {
1285532,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_MossClump_A01.m2"] = {
1285533,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_MossClump_A02.m2"] = {
1285534,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_MossClump_A03.m2"] = {
1285535,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_MossClump_A04.m2"] = {
1285536,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_MossClump_A05.m2"] = {
1285537,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Vines_A01.m2"] = {
1285538,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Vines_A02.m2"] = {
1285539,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Vines_A03.m2"] = {
1285540,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_WaterGrass_B01.m2"] = {
1285541,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_WaterGrass_B02.m2"] = {
1285542,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_WaterGrass_C01.m2"] = {
1285543,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_WaterClover_B01.m2"] = {
1285544,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_WaterClover_B02.m2"] = {
1285545,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_WaterClover_C01.m2"] = {
1285546,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_BushLeafy_A01.m2"] = {
1285547,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_BushLeafy_B01.m2"] = {
1285548,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_BushLeafy_B02.m2"] = {
1285549,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_BushLeafy_B03.m2"] = {
1285550,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_BushLeafy_B04.m2"] = {
1285551,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_IvyBush_A01.m2"] = {
1285552,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_IvyBush_B01.m2"] = {
1285553,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_IvyBush_B02.m2"] = {
1285554,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_IvyBush_C01.m2"] = {
1285555,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_IvyBush_C02.m2"] = {
1285556,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_IvyBush_D01.m2"] = {
1285557,
},
["Récupérer un panier à pique-nique de bon augure"] = {
1285734,
},
["Récupérer un panier à repas de bon augure"] = {
1285735,
},
["Appareil photo Épingl-o-matic"] = {
1285766,
},
["Récupérer une marmite sin’dorei couverte"] = {
1285829,
},
["Récupérer une marmite sin’dorei découverte"] = {
1285830,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] ULDUM_CROPS_SUGARCANE01.M2"] = {
1285855,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] ULDUM_CROPS_SUGARCANE06.M2"] = {
1285856,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] ULDUM_CROPS_SUGARCANEROW03.M2"] = {
1285857,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] ULDUM_CROPS_SUGARCANEROW04.M2"] = {
1285858,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] PA_CROP_BIGBANANA.M2"] = {
1285859,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 8RIV_FarmCabbage_Single_01.m2"] = {
1285860,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 8RIV_FarmCabbage_Single_02.m2"] = {
1285861,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10DG_Dragon_Fruit02.m2"] = {
1285862,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 11ETI_Main_Plant_Lettuce_B01.m2"] = {
1285863,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 11ETI_Main_Plant_Lettuce_C01.m2"] = {
1285864,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 11ETI_Main_Plant_Lettuce_C02.m2"] = {
1285865,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Banana_Bunch01.m2"] = {
1285866,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Tree_PalmLarge_B01.m2"] = {
1285867,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Tree_PalmLarge_B02.m2"] = {
1285868,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Oasis_Plant_AccentFern_A01.m2"] = {
1285869,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Oasis_Plant_AccentFern_B01.m2"] = {
1285870,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Oasis_Plant_AccentFern_B02.m2"] = {
1285871,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Tree_Banana_A01.m2"] = {
1285872,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Tree_Banana_A02.m2"] = {
1285873,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Tree_Banana_A03.m2"] = {
1285874,
},
["Récupérer un couvercle de marmite sin’dorei"] = {
1285875,
},
["Récupérer une pointe mande-serpent"] = {
1285876,
},
["Chouette déformée par les sha"] = {
1285897,
},
["Surprise de la boîte à butin dorée de Landro"] = {
1286271,
},
["Récupérer un sac crochet-caustique raccommodé"] = {
1286526,
},
["Récupérer une bourse en peau d’écailles à crochets"] = {
1286527,
},
["Ensemble : grande tenue sombrécaille d’Azshara"] = {
1286531,
},
["Ensemble : grande tenue écaille-profonde d’Azshara"] = {
1286532,
},
["Paquet d’écus de brume d’aventure"] = {
1286592,
},
["Sacoche d’écus de brume de champion"] = {
1286602,
},
["Paquet d’écus de brume héroïques"] = {
1286604,
},
["Bourse d’écus de brume de vétéran"] = {
1286605,
},
["Aigle ensorcelé corrompu par le Vide"] = {
1286606,
},
["Aiglon marqué par le Vide"] = {
1286610,
},
["Sacoche triomphale d’écus de brume de champion"] = {
1286611,
},
["Paquet festif d’écus de brume héroïques"] = {
1286612,
},
["Glorieux amas d’écus de brume mythiques"] = {
1286613,
},
["Sacoche vénérable d’écus de brume de vétéran"] = {
1286614,
},
["Dourson"] = {
1286634,
},
["Wyrm juvénile surchargé"] = {
1287339,
},
["Mordragon touché par le Vide"] = {
1287357,
},
["Lynx corrompu par le Vide"] = {
1287359,
},
["Mordragon baigné de Vide"] = {
1287374,
},
["Fauconneau touché par le Vide"] = {
1287376,
},
["Jeune lynx touché par le Vide"] = {
1287380,
},
["Grappin lumineux"] = {
1287466,
},
["Mini Kruul"] = {
1287493,
},
["Furiostrasza"] = {
1287534,
},
["Parasite venimeux"] = {
1287537,
},
["Ensemble : costume de sire orné"] = {
1287542,
},
["Bâton noueux des marais"] = {
1287583,
},
["Jeune tortillant caustique"] = {
1287592,
},
["Ondulant bilieux"] = {
1287593,
},
["Kapara noctepelage"] = {
1287594,
},
["Morserpent luisant"] = {
1287598,
},
["Grenouille croassante imperturbable"] = {
1287599,
},
["Rejeton maudit"] = {
1287600,
},
["Jeune mordeur d’automne"] = {
1287603,
},
["Jeune faucon-dragon secouru"] = {
1287849,
},
["Alevin brise-esprit imprégné du Vide"] = {
1287856,
},
["Bannissement du Crépuscule"] = {
1287974,
},
["Décryptement d’esprit"] = {
1288068,
},
["Doublure en peau de reptile"] = {
1288335,
1296550,
},
["Capybara frétillant"] = {
1288378,
},
["Cabiai"] = {
1288380,
},
["Jeune lynx curieux"] = {
1288381,
},
["Ensemble : tisse-pétales solaire"] = {
1288433,
},
["Ensemble : tisse-pétales écarlate"] = {
1288438,
},
["Ensemble : tisse-pétales rosi"] = {
1288441,
},
["Ensemble : tisse-pétales azur"] = {
1288444,
},
["Artéfact volé"] = {
1288723,
},
["Récupérer un obélisque sombre"] = {
1288725,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Opulent_Window_Interior02.M2"] = {
1288726,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Opulent_Chandelier02.M2"] = {
1288727,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_BloodElf_Decor_Chair_Porchswing01.M2"] = {
1288728,
},
["Récupérer une balancelle de jardin sin’dorei"] = {
1288729,
},
["Récupérer un collier de jade-venin"] = {
1288742,
},
["Récupérer un talisman d’Ula’tek à plumes"] = {
1288743,
},
["Collecter un reliquaire serpentin ouvert"] = {
1288745,
},
["Appât à vaileron"] = {
1288763,
},
["Appât à plectaileron"] = {
1288766,
},
["Chair de frôle-bourbe"] = {
1288768,
},
["Lunettes pressurisées"] = {
1288771,
},
["Étinceline"] = {
1288774,
},
["Récupérer un obélisque du Crépuscule"] = {
1288843,
},
["Combinaison d’esquilles du Vide galactiques"] = {
1288884,
},
["Matrice du Vide galactique"] = {
1288889,
},
["Récupérer une couvée d’Ula’tek"] = {
1288966,
},
["Assemblage de clé"] = {
1289036,
},
["[DNT] Major Attack Completed Aura"] = {
1289083,
},
["Ensemble : justice intègre"] = {
1289099,
},
["Ensemble : hors-la-loi guette-sang"] = {
1289100,
},
["Ensemble : hors-la-loi de la Garde crépusculaire"] = {
1289101,
},
["Ensemble : justice des terres Ingrates"] = {
1289104,
},
["Ensemble : hors-la-loi de minuit"] = {
1289108,
},
["Récupérer un œuf d’Ula’tek"] = {
1289113,
},
["Récupérer une couvée d’Ula’tek détruite"] = {
1289118,
},
["Don d’Ula’tek"] = {
1291581,
},
["Ajouter l’affixe Soutien de Lindormi à la clé mythique"] = {
1289155,
},
["Récompense de gardien de la Lumière"] = {
1289221,
},
["Vestige d’Hakkar"] = {
1289281,
},
["Relique de Dambala"] = {
1289283,
},
["Effigie de Hethiss"] = {
1289284,
},
["Idole de Sseratus"] = {
1289285,
},
["Icône de Mot’amra"] = {
1289287,
},
["Hurleur épouvantable du sire"] = {
1289296,
},
["Régler le niveau de la clé mythique sur 2"] = {
1289311,
},
["Titre : volontaire"] = {
1289351,
},
["Titre : citoyen attentionné ou citoyenne attentionnée"] = {
1289357,
},
["Récupérer l’installation du logis : base de cabane de jardin luxuriant"] = {
1289358,
},
["Récupérer l’installation du logis : porte de cabane de jardin luxuriant"] = {
1291538,
},
["Récupérer l’installation du logis : toit de cabane de jardin luxuriant"] = {
1291539,
},
["Titre : le pilier du royaume"] = {
1289362,
},
["Titre : le ou la philanthrope"] = {
1289363,
},
["Titre : le sempiternel ou la sempiternelle"] = {
1289364,
},
["Titre : au sommet du monde"] = {
1289365,
},
["Titre : jeune du top dix d’Azeroth"] = {
1289367,
},
["Titre : modèle de l’ère"] = {
1289370,
},
["Titre : grand frère ou grande sœur"] = {
1289371,
},
["Renom de site rituel"] = {
1289514,
1292799,
1292800,
},
["Décorations de terrain"] = {
1289516,
1298536,
1298537,
},
["Butin de rituel"] = {
1289518,
1289829,
1289830,
1289831,
1289832,
1289833,
},
["Récupérer une vrille venimeuse"] = {
1289634,
},
["Récupérer une barricade vile-balafre suintante"] = {
1289635,
},
["Jardin"] = {
1289667,
},
["Potion de soins concentrée de Lune-d’Argent"] = {
1289744,
1295247,
},
["Brillance liquide"] = {
1289745,
1295132,
},
["Panacée envoûtante"] = {
1289746,
1295015,
},
["Lier la clé mythique au donjon Autel des crochets"] = {
1289791,
},
["Lier la clé mythique au donjon Allée du meurtre"] = {
1289792,
},
["Lier la clé mythique au donjon Arène de la Cicatrice du Vide"] = {
1289793,
},
["Lier la clé mythique au donjon Antre de Nalorakk"] = {
1289794,
},
["Lier la clé mythique au donjon Val Aveuglant"] = {
1289795,
},
["Récupérer un tome des rois"] = {
1289826,
},
["Lamentation de Velen"] = {
1290000,
},
["Clochette"] = {
1290269,
},
["Récupérer une marmite taurène purifiée"] = {
1290284,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 7TR_Tauren_Pot02.m2"] = {
1290285,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 8HU_KULTIRAS_HONEYPOT01.m2"] = {
1290286,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 8HU_KULTIRAS_HONEYPOT02.m2"] = {
1290287,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 9MW_IronMaiden_Torch01.m2"] = {
1290288,
},
["Récupérer une torche de garde en fer"] = {
1290289,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10MP_MolePeople_Storage_Pottery01.m2"] = {
1290290,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10MP_MolePeople_Storage_Pottery_Desaturated02.m2"] = {
1290291,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10MP_MolePeople_Storage_Pottery_Desaturated03.m2"] = {
1290292,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 11EA_Earthen_Cooking_Country_CookingPot02.m2"] = {
1290293,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 11EA_Earthen_Cooking_Country_CookingPot02_Closed.m2"] = {
1290294,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 11EA_Earthen_Cooking_Country_CookingPot03_Closed.m2"] = {
1290295,
},
["Collect [DNT] [AUTOGEN] 11EA_Earthen_Cooking_Country_HoneyPot01.m2"] = {
1290296,
},
["Récupérer une marmite terrestre purifiée"] = {
1290297,
},
["Récupérer une cabane de jardin luxuriant"] = {
1290352,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 6OR_Garrison_Torch01.m2"] = {
1290426,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 7NE_Blackrook_Torch01.m2"] = {
1290427,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 7NE_Blackrook_Torch02.m2"] = {
1290428,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 7NE_Blackrook_Torch03.m2"] = {
1290429,
},
["Rune de Vantus : marées"] = {
1290561,
1303164,
1303166,
},
["Paillasse de sieste"] = {
1290644,
},
["Ensemble : tenue de dragon azur de Varian"] = {
1290952,
},
["Bannière illustre de championnat ombreux"] = {
1290957,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Decor_HeadMounted_Dragon01.m2"] = {
1290992,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Decor_BoarRug01.m2"] = {
1290993,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Decor_HeadMounted_Doe01.m2"] = {
1290994,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Decor_HeadMounted_Doe02.m2"] = {
1290995,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Decor_HeadMounted_Dragon02.m2"] = {
1290996,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Decor_HeadMounted_Elekk02.m2"] = {
1290997,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Decor_HeadMounted_Lion02.m2"] = {
1290998,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Decor_HeadMounted_ShovelTusk02.m2"] = {
1290999,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Decor_HeadMounted_Tigger02.m2"] = {
1291000,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Decor_HeadMounted_Elk02.m2"] = {
1291001,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Decor_HeadMountFrame01.m2"] = {
1291002,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Decor_HeadMountFrame02.m2"] = {
1291003,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Decor_HeadMounted_Tiger01.m2"] = {
1291004,
},
["Récupérer un bassin verdoyant de bon augure"] = {
1291006,
},
["Récupérer un lion en pierre de bon augure"] = {
1291007,
},
["Récupérer un orchestrion d’expiation résonnante"] = {
1291008,
},
["Récupérer un trône des âmes subjuguées"] = {
1291009,
},
["Récupérer un bocal à lucioles de plage"] = {
1291010,
},
["Récupérer un tapis carré de laine"] = {
1291011,
},
["Récupérer une pierre rituel d’Ula’tek"] = {
1291012,
},
["Récupérer un bûcher venimeux"] = {
1291013,
},
["Récupérer des cordes ligevenin"] = {
1291014,
},
["Harnais de lynx en corde"] = {
1291046,
},
["Récupérer une petite pile de bois"] = {
1291114,
},
["Récupérer une boîte à outils en bois vide"] = {
1291115,
},
["Récupérer une corbeille d’arquefruits de Suramar"] = {
1291116,
},
["Récupérer une petite opale décorative de Dornogal"] = {
1291117,
},
["Récupérer une opale décorative de Dornogal"] = {
1291118,
},
["Récupérer une grande opale décorative de Dornogal"] = {
1291119,
},
["Panda printanier"] = {
1291315,
},
["Dérivalène solscintille"] = {
1291367,
},
["Récupérer une cabane à floraison printanière"] = {
1291534,
},
["Récupérer l’installation du logis : base de cabane à floraison printanière"] = {
1291535,
},
["Récupérer l’installation du logis : porte de cabane à floraison printanière"] = {
1291536,
},
["Récupérer l’installation du logis : toit de cabane à floraison printanière"] = {
1291537,
},
["Âme corrosive"] = {
1302170,
1302172,
1302174,
1302175,
1302176,
1302177,
1302178,
1302180,
1302181,
1302182,
1302183,
1302184,
},
["Gueule ophidienne"] = {
1291580,
},
["Altération corrosive"] = {
1291585,
},
["Jeune hippogriffe déformé par les sha"] = {
1291667,
},
["Alliage odieux"] = {
1291682,
},
["Pierre rituelle de chasse"] = {
1291683,
1297382,
},
["Œil-de-serpent torsadé"] = {
1291687,
1297384,
},
["Ammolite polie"] = {
1291690,
1296982,
},
["Crochet décoré"] = {
1291691,
1296870,
},
["Enchantement d’arme – rite des hash’ey"] = {
1291694,
},
["Œil corrosif"] = {
1291701,
},
["Écaille corrosive"] = {
1291702,
},
["Aile corrosive"] = {
1291705,
},
["Étreinte vipérine"] = {
1291723,
},
["Nuage méphitique"] = {
1291724,
},
["Regard gorgonéion"] = {
1291725,
},
["Récupérer un bureau flottant elfe du Vide"] = {
1291783,
},
["Récupérer un parchemin runique"] = {
1291799,
},
["Récupérer un encrier du Vide"] = {
1291804,
},
["Récupérer une bougie flamme-du-Vide"] = {
1291871,
},
["Récupérer un bureau de calligraphe elfe du Vide"] = {
1291875,
},
["Réceptacle rituel de l’Entortillâme"] = {
1291885,
1291894,
},
["Cœur corrosif"] = {
1292056,
},
["Cœur bouillonnant de la garde"] = {
1292065,
},
["Fiole de citronnade intrépide"] = {
1292077,
},
["Récupérer une collection de bougies kobolds"] = {
1292079,
},
["Récupérer un grand cristal de l’Exodar"] = {
1292080,
},
["Récupérer une lanterne de la brasserie Brune d’Orage"] = {
1292081,
},
["Fusée de feu d’artifice X-TREME des Flots noirs"] = {
1292102,
},
["Queue corrosive"] = {
1292114,
},
["Plumage lithique"] = {
1292159,
},
["Pustule corrosive"] = {
1292230,
},
["Cycle d’Ouroboros"] = {
1292247,
},
["Récupérer un orbe d’anima condensé"] = {
1292255,
},
["Sac sans fond de Gebbo"] = {
1292291,
},
["Green Rocket Mount [PH]"] = {
1292342,
},
["Fusée de feu d’artifice X-TREME de Baille-Fonds"] = {
1292344,
},
["Pink Rocket Mount [PH]"] = {
1292345,
},
["Dérivalène solembrase"] = {
1292356,
},
["Ensemble : munitions de tireuse d’élite"] = {
1292477,
},
["[DNT] Template - Studying"] = {
1292586,
},
["Esprit de Tok’jara"] = {
1292668,
},
["Carapace antivenin"] = {
1292846,
},
["Invocation d’ailesprit"] = {
1292852,
},
["Pluie sssacrificielle d’Ula’tek"] = {
1293322,
},
["Paquet de bataillon d’écus de l’aube héroïques"] = {
1293136,
},
["Paquet de bataillon d’écus de l’aube de champion"] = {
1293139,
1309602,
},
["Paquet de bataillon d’écus de l’aube de vétéran"] = {
1293143,
},
["Bourb’atath"] = {
1293301,
},
["Nœud de serpents tortueux"] = {
1293304,
},
["Crochepierre torsadée"] = {
1293311,
1295491,
},
["Venin de renforcement"] = {
1293316,
},
["Bannière de guerre amani en lambeaux"] = {
1293326,
1295725,
},
["Lapin’atath"] = {
1293456,
},
["Ka’bull"] = {
1293499,
},
["[DNT] Fused Vitality"] = {
1293502,
},
["[DNT] Spawn Event"] = {
1293570,
},
["Eau de purification de Shaja"] = {
1293937,
},
["Boîte à butin de sha"] = {
1294060,
},
["Protection contre le venin"] = {
1294093,
},
["Jeune dragonnet du Nexus"] = {
1294114,
},
["Grouilleur craquépine"] = {
1294115,
},
["Proto-dragonnet émeraude"] = {
1294125,
},
["Écureuil infecté"] = {
1294126,
},
["Lapin"] = {
1294130,
},
["Bigorneau rapana"] = {
1294131,
},
["Rat givrepoil"] = {
1294132,
},
["Minuscule tornade"] = {
1294133,
},
["Œil arcanique"] = {
1294137,
},
["Crabe empereur"] = {
1294141,
},
["Avorton de Kun-Lai"] = {
1294162,
},
["Élixir dégrisant"] = {
1294170,
},
["Étincelle des marées"] = {
1294209,
},
["Particule d’investigation omniale"] = {
1294322,
},
["Greffe de moelle chirale"] = {
1294323,
},
["Oculus de quête d’impulsion"] = {
1294326,
},
["Sifflet en os ophidien"] = {
1296883,
1306743,
},
["Venin déchire-esprit"] = {
1297051,
1297145,
},
["Effigie de fidèle d’Ula’tek"] = {
1294329,
},
["Transfusion toxique"] = {
1294333,
},
["Récupérer un sanctuaire d’Akil’zon, Loa de la victoire"] = {
1294349,
},
["Récupérer un socle décoratif amani"] = {
1294364,
},
["Récupérer une borne amani"] = {
1294367,
},
["Récupérer un tapis troll des forêts tissé"] = {
1294369,
},
["Récupérer une tablette de roman d’amour torride"] = {
1294371,
},
["Récupérer une cheville de construction amani"] = {
1294373,
},
["Récupérer une clôture trolle des forêts"] = {
1294375,
},
["Récupérer un piquet troll des forêts"] = {
1294378,
},
["Récupérer un bol à punch de féticheur"] = {
1294388,
},
["Récupérer un sanctuaire de Nalorakk, Loa de la guerre"] = {
1294396,
},
["Récupérer un sanctuaire de Jan’alai, Loa du feu"] = {
1294400,
},
["Récupérer un sanctuaire d’Halazzi, Loa de la chasse"] = {
1294403,
},
["Surfeur d’étoiles de vidomancie"] = {
1294648,
},
["Exossature néantine forge-néant"] = {
1294663,
},
["Récupérer la salle d’exposition de Lune-d’Argent"] = {
1294698,
},
["Récupérer le petit bureau de Lune-d’Argent"] = {
1294699,
},
["Récupérer l’armurerie de Lune-d’Argent"] = {
1294700,
},
["Récupérer le bureau spacieux de Lune-d’Argent"] = {
1294701,
},
["Récupérer le grand hall de Hurlevent"] = {
1294702,
},
["Récupérer la salle d’exposition de Hurlevent"] = {
1294704,
},
["Récupérer l’armurerie de Hurlevent"] = {
1294705,
},
["Récupérer la salle de réunion de Bel’ameth"] = {
1294706,
},
["Récupérer la salle de théâtre de Bel’ameth"] = {
1294707,
},
["Récupérer la salle du temple de Bel’ameth"] = {
1294708,
},
["Récupérer la chambre en enfilade de Bel’ameth"] = {
1294709,
},
["Récupérer la salle du conseil d’Orgrimmar"] = {
1294712,
},
["Récupérer la salle de théâtre d’Orgrimmar"] = {
1294713,
},
["Récupérer la salle du puits de pierre d’Orgrimmar"] = {
1294715,
},
["Récupérer la salle d’exposition d’Orgrimmar"] = {
1294717,
},
["Vent inflexible du roi"] = {
1294744,
1295275,
},
["Malédiction de la plaie"] = {
1294746,
1294747,
},
["Busard des terres Ingrates"] = {
1294767,
},
["[DNT] TEST - Quest Reward Treasure"] = {
1294879,
},
["Exterminateur d’infestation de Ruma"] = {
1294901,
},
["Pierre marine de Mande-vagues"] = {
1295058,
},
["Récupérer un orbe précieux d’Azeroth"] = {
1295137,
},
["Récupérer une fierté de la Horde encadrée"] = {
1295142,
},
["Récupérer une fierté de l’Alliance encadrée"] = {
1295145,
},
["Fiole ignoble de venin volatil"] = {
1295179,
},
["Récupérer une chaise longue de plage"] = {
1295210,
},
["Crochet de malveillance ombreuse"] = {
1295219,
},
["Bandage éthérien"] = {
1295239,
},
["Vapeur injectée de givre"] = {
1295333,
},
["Vapeur d’appétit du Vide"] = {
1295336,
},
["Vapeur de spores fongiques"] = {
1295335,
},
["Vapeur coupe-attaches"] = {
1295332,
},
["Récupérer un arbre à frondes de plage"] = {
1295280,
},
["Récupérer un bassin de chute d’eau de plage"] = {
1295282,
},
["Récupérer un hublot des fonds de plage"] = {
1295284,
},
["Générateur d’écran de mana"] = {
1295337,
},
["Amplificateur d’onde de choc"] = {
1295338,
},
["Garde-carapace de second"] = {
1295323,
1295328,
},
["Banc de goinfres torrentiel"] = {
1295423,
},
["Étoile de mer dorée"] = {
1295425,
},
["Entraînement par engrenage mod XII"] = {
1295443,
},
["Gangresang résistant"] = {
1295445,
},
["Dard de klaxide givré"] = {
1295447,
},
["Couche boueuse"] = {
1295513,
},
["Récupérer un barbecue au charbon de plage"] = {
1295514,
},
["Récupérer un étal de marché tiki de plage"] = {
1295516,
},
["Récupérer une chaise rembourrée de plage"] = {
1295518,
},
["Récupérer une lanterne suspendue de plage"] = {
1295520,
},
["Récupérer un parasol en paille de plage"] = {
1295522,
},
["Récupérer un surf décoré de plage"] = {
1295524,
},
["Récupérer un totem tiki de Murloc de plage"] = {
1295526,
},
["Corne d’abondance amani"] = {
1295534,
1296432,
},
["Rancune sanguinaire de Vashnik"] = {
1295553,
},
["Férocité de Sszorak"] = {
1295617,
1307356,
},
["Perle de l’allégresse"] = {
1295623,
},
["Idole du nexus hurlant"] = {
1295643,
},
["Carapateur aqir"] = {
1295644,
},
["Saccageaile aqir"] = {
1295663,
},
["Antivenin surnaturel"] = {
1295775,
},
["Cueillette des Loas"] = {
1295776,
1296433,
},
["Festin de connaissance"] = {
1295777,
1296434,
},
["Côtelettes épicées au venin"] = {
1295783,
},
["Glande ruisselante de Vexhul"] = {
1295832,
1295833,
},
["Récupérer un belvédère tiki de plage"] = {
1295867,
},
["Récupérer un puits de feu de plage"] = {
1295878,
},
["Idole funeste du seigneur des maléfices"] = {
1295884,
},
["Destin funeste du seigneur des maléfices"] = {
1295885,
},
["Multiprotection de Tokka"] = {
1295922,
1305149,
},
["Élémentaire de venin"] = {
1295938,
},
["Malédiction aqir"] = {
1296034,
},
["Illusion : enroulement venimeux"] = {
1296158,
},
["Livre d’histoires lié à l’ombre"] = {
1296315,
},
["12.0.7 Showdowns - Naigtal - Mushroom - Unlock - Kill Credit - Naigtal Spore"] = {
1296397,
},
["Plat de poisson-globe"] = {
1296418,
},
["Brochettes aigres-douces"] = {
1296419,
},
["Fausse giclée de venin"] = {
1296429,
},
["Établi de maître-forge amani"] = {
1296495,
},
["Lance décorative de maître-forge amani"] = {
1296496,
},
["Râtelier de maître-forge amani"] = {
1296497,
},
["Masque maléficieux intense"] = {
1296498,
},
["Masque tiki furieux"] = {
1296499,
},
["Poisson de puits du Vide enchanté"] = {
1296500,
},
["Harpon amani torsadé"] = {
1296501,
},
["Bateau en bouteille des Portvaillant"] = {
1296502,
},
["Lampe d’extérieur en étherlume"] = {
1296503,
},
["Bijou de félin féroce"] = {
1296504,
},
["Fresque « Regard maudit d’Ula’tek »"] = {
1296505,
},
["Tablette amani gravée"] = {
1296506,
},
["Vélum en peau de serpent lisse"] = {
1296509,
},
["Râtelier en peau de serpent étirée"] = {
1296510,
},
["Moby monté"] = {
1296511,
},
["Couchage de la Lame du Crépuscule"] = {
1296512,
},
["Sac à bandoulière tortollan"] = {
1296514,
},
["Récupérer un Music-o-tron 6000"] = {
1296531,
},
["Warlock Affliction 12.1 Class Set 2pc"] = {
1296568,
},
["Warlock Affliction 12.1 Class Set 4pc"] = {
1296569,
},
["Warlock Destruction 12.1 Class Set 2pc"] = {
1296571,
},
["Warlock Destruction 12.1 Class Set 4pc"] = {
1296572,
},
["Warlock Demonology 12.1 Class Set 2pc"] = {
1296573,
},
["Warlock Demonology 12.1 Class Set 4pc"] = {
1296574,
},
["Priest Holy 12.1 Class Set 2pc"] = {
1296575,
},
["Priest Holy 12.1 Class Set 4pc"] = {
1296576,
},
["Priest Discipline 12.1 Class Set 2pc"] = {
1296577,
},
["Priest Discipline 12.1 Class Set 4pc"] = {
1296578,
},
["Priest Shadow 12.1 Class Set 2pc"] = {
1296579,
},
["Priest Shadow 12.1 Class Set 4pc"] = {
1296580,
},
["Mage Arcane 12.1 Class Set 2pc"] = {
1296581,
},
["Mage Arcane 12.1 Class Set 4pc"] = {
1296582,
},
["Mage Fire 12.1 Class Set 2pc"] = {
1296583,
},
["Mage Fire 12.1 Class Set 4pc"] = {
1296584,
},
["Mage Frost 12.1 Class Set 2pc"] = {
1296585,
},
["Mage Frost 12.1 Class Set 4pc"] = {
1296586,
},
["Rogue Outlaw 12.1 Class Set 2pc"] = {
1296588,
},
["Rogue Outlaw 12.1 Class Set 4pc"] = {
1296589,
},
["Rogue Assassination 12.1 Class Set 2pc"] = {
1296590,
},
["Rogue Assassination 12.1 Class Set 4pc"] = {
1296591,
},
["Rogue Subtlety 12.1 Class Set 2pc"] = {
1296592,
},
["Rogue Subtlety 12.1 Class Set 4pc"] = {
1296593,
},
["Druid Balance 12.1 Class Set 2pc"] = {
1296603,
},
["Druid Balance 12.1 Class Set 4pc"] = {
1296604,
},
["Druid Feral 12.1 Class Set 2pc"] = {
1296605,
},
["Druid Feral 12.1 Class Set 4pc"] = {
1296606,
},
["Druid Guardian 12.1 Class Set 2pc"] = {
1296607,
},
["Druid Guardian 12.1 Class Set 4pc"] = {
1296608,
},
["Druid Restoration 12.1 Class Set 2pc"] = {
1296609,
},
["Druid Restoration 12.1 Class Set 4pc"] = {
1296610,
},
["Demon Hunter Havoc 12.1 Class Set 2pc"] = {
1296611,
},
["Demon Hunter Havoc 12.1 Class Set 4pc"] = {
1296612,
},
["Demon Hunter Vengeance 12.1 Class Set 2pc"] = {
1296613,
},
["Demon Hunter Vengeance 12.1 Class Set 4pc"] = {
1296614,
},
["Demon Hunter Devourer 12.1 Class Set 2pc"] = {
1296615,
},
["Demon Hunter Devourer 12.1 Class Set 4pc"] = {
1296616,
},
["Monk Brewmaster 12.1 Class Set 2pc"] = {
1296617,
},
["Monk Brewmaster 12.1 Class Set 4pc"] = {
1296618,
},
["Monk Mistweaver 12.1 Class Set 2pc"] = {
1296619,
},
["Monk Mistweaver 12.1 Class Set 4pc"] = {
1296620,
},
["Monk Windwalker 12.1 Class Set 2pc"] = {
1296621,
},
["Rythme continu"] = {
1296624,
},
["Shaman Elemental 12.1 Class Set 2pc"] = {
1296625,
},
["Shaman Elemental 12.1 Class Set 4pc"] = {
1296626,
},
["Shaman Enhancement 12.1 Class Set 2pc"] = {
1296627,
},
["Shaman Enhancement 12.1 Class Set 4pc"] = {
1296628,
},
["Shaman Restoration 12.1 Class Set 2pc"] = {
1296629,
},
["Shaman Restoration 12.1 Class Set 4pc"] = {
1296630,
},
["Hunter Beast Mastery 12.1 Class Set 2pc"] = {
1296631,
},
["Hunter Beast Mastery 12.1 Class Set 4pc"] = {
1296632,
},
["Hunter Marksmanship 12.1 Class Set 2pc"] = {
1296633,
},
["Hunter Marksmanship 12.1 Class Set 4pc"] = {
1296634,
},
["Ensemble de classe de chasseur ou chasseuse Survie 12.1 (4 pièces)"] = {
1296635,
},
["Evoker Augmentation 12.1 Class Set 2pc"] = {
1296637,
},
["Evoker Augmentation 12.1 Class Set 4pc"] = {
1296638,
},
["Evoker Devastation 12.1 Class Set 2pc"] = {
1296639,
},
["Evoker Devastation 12.1 Class Set 4pc"] = {
1296640,
},
["Evoker Preservation 12.1 Class Set 2pc"] = {
1296641,
},
["Evoker Preservation 12.1 Class Set 4pc"] = {
1296642,
},
["Warrior Arms 12.1 Class Set 2pc"] = {
1296643,
},
["Warrior Arms 12.1 Class Set 4pc"] = {
1296644,
},
["Warrior Fury 12.1 Class Set 2pc"] = {
1296645,
},
["Warrior Fury 12.1 Class Set 4pc"] = {
1296646,
},
["Warrior Protection 12.1 Class Set 2pc"] = {
1296647,
},
["Warrior Protection 12.1 Class Set 4pc"] = {
1296648,
},
["Death Knight Blood 12.1 Class Set 2pc"] = {
1296650,
},
["Death Knight Blood 12.1 Class Set 4pc"] = {
1296651,
},
["Death Knight Frost 12.1 Class Set 2pc"] = {
1296652,
},
["Death Knight Frost 12.1 Class Set 4pc"] = {
1296653,
},
["Death Knight Unholy 12.1 Class Set 2pc"] = {
1296654,
},
["Death Knight Unholy 12.1 Class Set 4pc"] = {
1296655,
},
["Paladin Holy 12.1 Class Set 2pc"] = {
1296656,
},
["Paladin Holy 12.1 Class Set 4pc"] = {
1296657,
},
["Paladin Protection 12.1 Class Set 2pc"] = {
1296658,
},
["Paladin Protection 12.1 Class Set 4pc"] = {
1296659,
},
["Paladin Retribution 12.1 Class Set 2pc"] = {
1296660,
},
["Paladin Retribution 12.1 Class Set 4pc"] = {
1296661,
},
["Sanglier luméclat vicieux"] = {
1296670,
1296672,
},
["Chevaucheur ensorceleur automnal"] = {
1296724,
},
["Marche-mort céruléen"] = {
1296731,
},
["Déchiqueteuse affûtée en bois clair"] = {
1296732,
},
["Mécarmure d’améthyste"] = {
1296734,
},
["Déchiquetank au capital stable"] = {
1296756,
},
["Déchiquetank à liquidités"] = {
1296758,
},
["Déchiquetank à haut rendement"] = {
1296759,
},
["Déchiquetank spéculatif"] = {
1296760,
},
["Canalisateur poli en bois clair"] = {
1296874,
},
["Chevaucheur ensorceleur moussu"] = {
1296985,
},
["Chevaucheur ensorceleur sélénite"] = {
1296986,
},
["Chevaucheur ensorceleur écarlate"] = {
1296987,
},
["Chevaucheur ensorceleur empourpré"] = {
1296988,
},
["Chevaucheur ensorceleur carmin"] = {
1296989,
},
["Récupérer un bougeoir entortillâme"] = {
1297066,
},
["Récupérer un chaudron d’Ula’tek"] = {
1297069,
},
["Jeune tortillant corrosif"] = {
1297094,
},
["Crochet-venin instable"] = {
1297098,
},
["Serpent venimeux – violet"] = {
1297216,
},
["Crochet-venin caustique"] = {
1297217,
},
["Crochet-venin cramoisi"] = {
1297220,
},
["Serpent venimeux – blanc"] = {
1297223,
},
["Crochet-venin aurifère"] = {
1297224,
},
["Écraseur d’âmes apophique"] = {
1297404,
},
["Firmami primitif"] = {
1297405,
},
["Saccageur malfeu"] = {
1297407,
},
["Fureur de traque-proie"] = {
1297408,
},
["Frigicus Maximus"] = {
1297417,
},
["Silentin"] = {
1297418,
},
["Goinfre torturé"] = {
1297427,
},
["R0CKY"] = {
1297523,
1297585,
},
["POUSS1F"] = {
1297638,
},
["MUCU5"] = {
1297647,
},
["Olivine amani opalescente"] = {
1297679,
},
["Lapis amani perçant"] = {
1297680,
},
["Grenat amani grondant"] = {
1297681,
},
["Garde-prisme de traque-proie"] = {
1297702,
},
["Brise-faille de traque-proie"] = {
1297704,
},
["Lieur de joyaux miasmatique"] = {
1309820,
},
["Cœur avide d’Ula’tek"] = {
1297760,
1297761,
},
["Chaudron malecarde vivant"] = {
1297808,
},
["Source de rage venimeuse"] = {
1297908,
1297911,
},
["Récupérer une pomme de pin ardente de Zul’Aman"] = {
1298012,
},
["Récupérer une pousse de palmier des marais de Zul’Aman"] = {
1298014,
},
["Récupérer une pagoracine grimpante de Zul’Aman"] = {
1298016,
},
["Zatha’tek, souffle de corruption"] = {
1298023,
},
["Collecter une couvée d’œufs bien nourris"] = {
1298034,
},
["Collecter un amas d’œufs bien nourris"] = {
1298036,
},
["Collecter des œufs bien nourris"] = {
1298038,
},
["Collecter une couvée d’œufs en sommeil"] = {
1298040,
},
["Collecter un œuf en sommeil"] = {
1298042,
},
["Collecter un amas d’œufs en sommeil"] = {
1298048,
},
["Invocation d’un méca-Gouffre 8002"] = {
1298054,
},
["Jan’thrazet, le Crochâme"] = {
1298085,
},
["Victoire corrosive"] = {
1298433,
},
["Roc peint de la fête du Soleil"] = {
1298439,
},
["Ensemble : totems de feu de la fête du Soleil"] = {
1298441,
},
["Récupérer un simulacre de l’Omnium de Haut-Soleil"] = {
1298527,
},
["Butin rare"] = {
1298538,
1298540,
1298542,
},
["Objets pillés"] = {
1298543,
},
["Émétique de Dezi"] = {
1298659,
},
["Écraseur d’âmes corrodé"] = {
1298808,
},
["[DNT] Delete Item"] = {
1298918,
},
["Mascarade magique"] = {
1298957,
},
["Support pour trophée de traque-proie"] = {
1299034,
},
["Récupérer Pépé"] = {
1299046,
},
["Crochet-venin chatoyant"] = {
1299089,
},
["Récupérer la grange d’automne de la marche de l’Ouest"] = {
1299150,
},
["Récupérer la grange de printemps de la marche de l’Ouest"] = {
1299151,
},
["Tue pour moi !"] = {
1299193,
},
["Ssnek’zali"] = {
1299255,
},
["Récupérer la cuisine de Hurlevent"] = {
1299265,
},
["Placer le ballon"] = {
1299336,
},
["Tabard de l’Alliance temporaire"] = {
1299384,
},
["Tabard de la Horde temporaire"] = {
1299385,
},
["Récupérer une torche de rotation d’Eskrokar"] = {
1299420,
},
["Récupérer une plateforme de transport voilumière"] = {
1299424,
},
["Récupérer une bannière de guerre de troupe effulgente"] = {
1299426,
},
["Récupérer une barricade dorée de défense effulgente"] = {
1299429,
},
["Arsenal : armement sancteforge"] = {
1299505,
},
["Balise de foyer voilumière"] = {
1299513,
},
["Balise de rappel voilumière"] = {
1299515,
1299516,
1299517,
},
["Liseuse de runes voilumière"] = {
1299518,
},
["Matrice de divination de technomancie"] = {
1299519,
},
["Récupérer une console sancteforge du grand artificier"] = {
1299662,
},
["Récupérer un briseur de siège sancteforge non alimenté"] = {
1299665,
},
["Récupérer une bougie d’adoration amani"] = {
1299718,
},
["Récupérer des bougies de rituel amani"] = {
1299720,
},
["Illusion : floraison solaire estivale"] = {
1299923,
},
["Croc-du-ciel topaze"] = {
1299961,
},
["Croc-du-ciel dos-pourpre"] = {
1299963,
},
["Croc-du-ciel émeraude"] = {
1299965,
},
["Alcool sans alcool"] = {
1300021,
},
["Récupérer une grande barricade de Maruukaï"] = {
1300051,
},
["Parchemin de souffle profond"] = {
1300058,
},
["Parchemin du voilier"] = {
1300069,
},
["Récupérer une barricade de Maruukaï"] = {
1300266,
},
["Récupérer une barricade oblique de Maruukaï"] = {
1300268,
},
["Récupérer une balle préférée de bakar"] = {
1300270,
},
["Récupérer une table de Maruukaï en bois"] = {
1300272,
},
["Récupérer une table de banquet de Maruukaï"] = {
1300274,
},
["Récupérer un fourneau de cuisine de Maruukaï"] = {
1300277,
},
["Récupérer un tapis de sieste de bakar"] = {
1300279,
},
["Récupérer un grand tapis ouvragé de khanam"] = {
1300281,
1300283,
},
["Récupérer un panier de stockage de Maruukaï"] = {
1300285,
},
["Récupérer un panier de stockage ouvert de Maruukaï"] = {
1300287,
},
["Récupérer un en-cas de bakar"] = {
1300289,
},
["Récupérer un repas de bakar"] = {
1300291,
},
["Récupérer un plateau de nourriture et d’eau pour mascotte"] = {
1300293,
},
["Parchemin du Souvenir salé"] = {
1300536,
1300538,
1300540,
},
["Progéniture grouillante"] = {
1300776,
},
["Reptile venimeux"] = {
1300777,
},
["Horreur enroulée indigo"] = {
1300778,
},
["Tortilleur rubis"] = {
1300779,
},
["Ensemble : atours du phénix auroral"] = {
1300978,
},
["Récupérer un perchoir du phénix auroral"] = {
1300983,
},
["Souffle de chancre"] = {
1301070,
},
["Souffle de ruine"] = {
1301074,
},
["Ensemble : habits des disciples de Jan’alai"] = {
1301099,
},
["Ensemble : tenue de combat des disciples d’Halazzi"] = {
1301100,
},
["Ensemble : cotte de mailles des disciples d’Akil’zon"] = {
1301101,
},
["Ensemble : harnois de guerre des disciples de Nalorakk"] = {
1301102,
},
["Arsenal : armements des Loas"] = {
1301243,
},
["Grouillant corrompu"] = {
1301331,
},
["Rasaile aqir"] = {
1301393,
},
["Idole d’Ula’tek"] = {
1301489,
},
["Récupérer un nid d’oiseau confortable"] = {
1301617,
},
["Récupérer un incubateur de faucons-dragons de Lune-d’Argent"] = {
1301691,
},
["Récupérer une cage de mascotte de la marche de l’Ouest"] = {
1301698,
},
["Récupérer une cage de mascotte de la Croisée"] = {
1301700,
},
["Récupérer une cage de mascotte rudimentaire"] = {
1301704,
},
["Récupérer un aquarium de la ménagerie de Breanni"] = {
1301723,
},
["Récupérer un nénuphar luméclat confortable"] = {
1301725,
},
["Récupérer un socle de fidèle mascotte"] = {
1301730,
},
["Cendres ombreuses"] = {
1301775,
},
["Aileronce chevêche"] = {
1301817,
},
["Apprentissage du livre"] = {
1301850,
},
["Familier ensorcelant"] = {
1301935,
},
["Récupérer une urne en peau d’écailles emballée"] = {
1301939,
},
["Récupérer une urne vile-balafre fissurée"] = {
1301942,
},
["Récupérer une urne crochet-caustique enchantée"] = {
1301944,
},
["Récupérer un râtelier d’armes vile-balafre"] = {
1302004,
},
["Familier d’archimage"] = {
1302008,
},
["Chaxxramas"] = {
1302084,
},
["Chat’Thuzad"] = {
1302088,
},
["Chamkahen"] = {
1302094,
},
["Amiaoubisath"] = {
1302095,
},
["Récupérer un reliquaire serpentin scellé"] = {
1302103,
},
["Bougie de maléfices"] = {
1302216,
},
["Baume de mouches"] = {
1302221,
},
["Mucus virulent"] = {
1302577,
},
["Poison maudit"] = {
1302580,
},
["Geyser de miasmes"] = {
1302600,
},
["Peste corrosive"] = {
1302602,
},
["Appât à tête-de-serpent d’Ula’tek"] = {
1302819,
1302820,
},
["Récupérer une tente tortollane traditionnelle"] = {
1302899,
},
["Récupérer un étui à parchemin tortollan vieilli"] = {
1302901,
},
["Récupérer un panneau tortollan bleu"] = {
1302903,
},
["Récupérer une pile de varech jauni"] = {
1302905,
},
["Récupérer un râtelier de pêche rustique"] = {
1302907,
},
["Récupérer un varech jauni suspendu"] = {
1302909,
},
["Lame maudite de Jaktu"] = {
1303056,
},
["Contrat : forces de Zul’jarra"] = {
1303144,
1303146,
1303151,
},
["Masque amani ancien"] = {
1303320,
},
["Récupérer une épée pour enfant d’Arathor"] = {
1303363,
},
["Récupérer des bougies suspendues kobolds"] = {
1303370,
},
["Corne d’abondance amani copieuse"] = {
1303407,
},
["Cueillette des Loas copieuse"] = {
1303408,
},
["Festin de connaissance copieux"] = {
1303409,
},
["Ensemble : armure distinguée de traque-proie"] = {
1303606,
},
["Ensemble : armure robuste de traque-proie"] = {
1303607,
},
["Ensemble : armure élégante de traque-proie"] = {
1303608,
},
["Ensemble : armure luxueuse de traque-proie"] = {
1303609,
},
["Récupérer un couvercle de caisse de Lune-d’Argent robuste"] = {
1303636,
},
["Récupérer un bougeoir sin’dorei mystérieux"] = {
1303639,
},
["Récupérer une boussole dorée de Lune-d’Argent"] = {
1303642,
},
["Récupérer une caisse de Lune-d’Argent robuste"] = {
1303645,
},
["Récupérer une jarre sin’dorei sculptée dans la pierre"] = {
1303654,
},
["Récupérer une sacoche sin’dorei décorée"] = {
1303657,
},
["Récupérer un bouclier décoratif des Chevaliers de sang"] = {
1303660,
},
["Récupérer un piège de filet lesté"] = {
1303663,
},
["Poisson à trois yeux"] = {
1303722,
},
["Canard mécanique classique"] = {
1304105,
},
["Canard mécanique aquatique"] = {
1304106,
},
["Arsenal : armes perdues de la Traque"] = {
1304280,
},
["Récupérer un cercueil d’auxiliaire royal"] = {
1304312,
},
["Arsenal : armes perdues de traque-proie"] = {
1304394,
},
["Attirer Croc-de-Peste"] = {
1304469,
},
["Vestige entortillâme"] = {
1304581,
},
["Perle céruléenne"] = {
1304657,
},
["Perle immorale"] = {
1304663,
},
["Perle d’ambre"] = {
1304665,
},
["Perle liée par la malédiction"] = {
1304667,
},
["Perle chancreuse"] = {
1304670,
},
["Réticule corrosif"] = {
1304693,
},
["Récupérer une effigie écailleuse de traque-proie"] = {
1304700,
},
["Récupérer une effigie à crochets de traque-proie"] = {
1304706,
},
["Récupérer un buste à crochets de traque-proie"] = {
1304708,
},
["Récupérer une effigie de terreur de traque-proie"] = {
1304711,
},
["Récupérer un buste écailleux de traque-proie"] = {
1304713,
},
["Récupérer un buste de terreur de traque-proie"] = {
1304715,
},
["Verroterie inquiétante"] = {
1304752,
},
["Appel d’un poisson à trois yeux"] = {
1304786,
},
["Étoile dorée attachable"] = {
1305146,
},
["R0CKY-FL0TTY"] = {
1305148,
},
["Bénédiction torsadée"] = {
1305166,
},
["Prof Gear Venom Bonus (DNT)"] = {
1305168,
},
["Sorcécaille pâle"] = {
1305199,
},
["Mime-feuille braise à crête"] = {
1305204,
},
["Mime-feuille aquatique à crête"] = {
1305206,
},
["Mime-feuille verdoyant à crête"] = {
1305207,
},
["Mime-feuille pourpre à crête"] = {
1305209,
},
["Ensemble : costume d’assassin de Ravenholdt"] = {
1305221,
},
["Ensemble : costume d’assassin ombrépine"] = {
1305229,
},
["Ensemble : costume d’assassin croc-de-sang"] = {
1305231,
},
["Ensemble : costume d’assassin du clair de lune"] = {
1305232,
},
["Ensemble : armure de chevalier de la mort du gladiateur venimeux d’élite"] = {
1305235,
},
["Ensemble : armure de chasseur de démons du gladiateur venimeux d’élite"] = {
1305236,
},
["Ensemble : armure de druide du gladiateur venimeux d’élite"] = {
1305237,
},
["Ensemble : armure d’évocateur du gladiateur venimeux d’élite"] = {
1305238,
},
["Ensemble : armure de chasseur du gladiateur venimeux d’élite"] = {
1305239,
},
["Ensemble : armure de mage du gladiateur venimeux d’élite"] = {
1305240,
},
["Ensemble : armure de moine du gladiateur venimeux d’élite"] = {
1305241,
},
["Ensemble : armure de paladin du gladiateur venimeux d’élite"] = {
1305242,
},
["Ensemble : armure de prêtre du gladiateur venimeux d’élite"] = {
1305243,
},
["Ensemble : armure de voleur du gladiateur venimeux d’élite"] = {
1305244,
},
["Ensemble : armure de chaman du gladiateur venimeux d’élite"] = {
1305245,
},
["Ensemble : armure de démoniste du gladiateur venimeux d’élite"] = {
1305246,
},
["Ensemble : armure de guerrier du gladiateur venimeux d’élite"] = {
1305247,
},
["Arsenal : armes du gladiateur venimeux d’élite"] = {
1305248,
},
["Ensemble : armure du tirailleur venimeux en étoffe"] = {
1305249,
},
["Ensemble : armure du tirailleur venimeux en cuir"] = {
1305250,
},
["Ensemble : cotte de mailles du tirailleur venimeux"] = {
1305251,
},
["Ensemble : armure de plaques du tirailleur venimeux"] = {
1305252,
},
["Arsenal : armes de l’aspirant venimeux"] = {
1305253,
},
["Ensemble : armure de chevalier de la mort du gladiateur venimeux"] = {
1305254,
},
["Ensemble : armure de chasseur de démons du gladiateur venimeux"] = {
1305255,
},
["Ensemble : armure de druide du gladiateur venimeux"] = {
1305256,
},
["Ensemble : armure d’évocateur du gladiateur venimeux"] = {
1305257,
},
["Ensemble : armure de chasseur du gladiateur venimeux"] = {
1305258,
},
["Ensemble : armure de mage du gladiateur venimeux"] = {
1305259,
},
["Ensemble : armure de moine du gladiateur venimeux"] = {
1305260,
},
["Ensemble : armure de paladin du gladiateur venimeux"] = {
1305261,
},
["Ensemble : armure de prêtre du gladiateur venimeux"] = {
1305262,
},
["Ensemble : armure de voleur du gladiateur venimeux"] = {
1305263,
},
["Ensemble : armure de chaman du gladiateur venimeux"] = {
1305264,
},
["Ensemble : armure de démoniste du gladiateur venimeux"] = {
1305265,
},
["Ensemble : armure de guerrier du gladiateur venimeux"] = {
1305266,
},
["Arsenal : armes du gladiateur venimeux"] = {
1305267,
},
["Arsenal : armes du belliciste venimeux"] = {
1305272,
},
["Cavaleur"] = {
1305392,
},
["Récupérer un brasero du Crépuscule"] = {
1305401,
},
["Récupérer une lanterne suspendue de la brasserie Brune d’Orage"] = {
1305414,
},
["Récupérer un bock dracthyr purifié"] = {
1305431,
},
["Récupérer une coupe gobeline purifiée"] = {
1305436,
},
["Grrloc géant"] = {
1305612,
},
["Collection : masque mogu"] = {
1305708,
},
["Collection : masque de sorcière"] = {
1305719,
},
["Collection : masque tol’vir"] = {
1305740,
},
["Collection : masque d’abomination"] = {
1305743,
},
["Collection : masque de sha"] = {
1305746,
},
["Collection : masque de tréant"] = {
1305747,
},
["Ensemble : panoplie de marche-brasier"] = {
1305755,
},
["Ensemble : harnais de traqueur des brumes"] = {
1305756,
},
["Ensemble : tenue de combat de chevauche-vent"] = {
1305757,
},
["Ensemble : harnois de guerre de porte-serment"] = {
1305758,
},
["Arsenal : armes amani"] = {
1305759,
},
["Protection du détortillé"] = {
1305830,
1305837,
1305838,
},
["Récupérer un incubateur d’œufs sssifflants"] = {
1305879,
},
["Souvenir oublié"] = {
1305951,
},
["Ensemble : atours ensorceleurs hivernaux"] = {
1305953,
},
["Crâne gloussant"] = {
1309188,
},
["Ensemble : atours ensorceleurs moussus"] = {
1306002,
},
["Collecter un symbole d’Halazzi, Loa de la chasse"] = {
1306005,
},
["Ensemble : atours ensorceleurs sélénites"] = {
1306009,
},
["Ensemble : atours ensorceleurs écarlates"] = {
1306013,
},
["Ensemble : atours ensorceleurs automnaux"] = {
1306025,
},
["Récupérer un astéroïde aggloméré"] = {
1306027,
},
["Récupérer une bougie de rituel de l’Entortillâme"] = {
1306029,
},
["Récupérer une boîte aux lettres d’explorateur égaré"] = {
1306032,
},
["Récupérer une source à crochets venimeux"] = {
1306036,
},
["Récupérer un trophée doré de l’abîme Venimeux"] = {
1306039,
},
["Récupérer un trophée argenté de l’abîme Venimeux"] = {
1306041,
},
["Récupérer un trophée resplendissant de l’abîme Venimeux"] = {
1306043,
},
["Récupérer un pilier de l’île Annelée"] = {
1306045,
},
["Ensemble : atours ensorceleurs empourprés"] = {
1306050,
},
["Crochet-Sinueux"] = {
1306197,
},
["Récupérer un pilier de l’autel crochu"] = {
1306276,
},
["Ensemble : grande tenue de faucon-dragon affolé par le venin"] = {
1306321,
},
["Ensemble : atours de lynx affolé par le venin"] = {
1306354,
},
["Ensemble : écailles d’aigle affolé par le venin"] = {
1306355,
},
["Ensemble : garde d’ours affolé par le venin"] = {
1306358,
},
["Récupérer un parchemin tortollan perdu"] = {
1306457,
},
["Récupérer un pin de Zul’Aman"] = {
1306493,
},
["Récupérer un râtelier de maître-forge amani"] = {
1306559,
},
["Récupérer un harpon amani torsadé"] = {
1306566,
},
["Récupérer une lampe d’extérieur en étherlume"] = {
1306570,
},
["Récupérer un lapis amani perçant"] = {
1306574,
},
["Récupérer une fresque amani commémorative"] = {
1306505,
},
["Récupérer une tablette amani gravée"] = {
1306506,
1309662,
},
["Récupérer un grenat amani grondant"] = {
1306507,
1309668,
},
["Récupérer un râtelier en peau de serpent étirée"] = {
1306587,
},
["Récupérer un Moby monté"] = {
1306589,
},
["Récupérer des draps roulés"] = {
1306511,
},
["Récupérer un sac à bandoulière tortollan"] = {
1306595,
},
["Récupérer une lance décorative de maître-forge amani"] = {
1306554,
},
["Récupérer une fausse giclée de venin"] = {
1306557,
},
["Récupérer un masque maléficieux intense"] = {
1306561,
},
["Récupérer un poisson de puits du Vide enchanté"] = {
1306564,
},
["Récupérer un bateau en bouteille des Portvaillant"] = {
1306568,
},
["Récupérer un couchage de la Lame du Crépuscule"] = {
1306591,
},
["Récupérer une olivine amani opalescente"] = {
1306598,
},
["Arsenal : armes affolées par le venin"] = {
1306601,
},
["Ula’took"] = {
1306694,
},
["Teinture de voyage tortollane"] = {
1306702,
},
["Coffre de voyage tortollan"] = {
1306703,
},
["Foyer de cuisson compact"] = {
1306704,
},
["Fondue demi-carapace"] = {
1306705,
},
["Souvenirs anciens de la mer"] = {
1306706,
},
["Babiole en verre marin"] = {
1306707,
},
["Réverbère en verre marin"] = {
1306708,
},
["Présentoir tortollan vide"] = {
1306709,
},
["Présentoir d’apothicaire tortollan"] = {
1306710,
},
["Présentoir de maçonnerie tortollan"] = {
1306711,
},
["Présentoir de collection tortollan"] = {
1306712,
},
["Sac en cuir marin"] = {
1306713,
},
["Sacoche en cuir marin"] = {
1306714,
},
["Bâche tortollane"] = {
1306715,
},
["Combiner des fragments de masque du maléfice troll"] = {
1306733,
},
["Récupérer une fresque « Invocation d’Ula’tek »"] = {
1306738,
},
["Récupérer une tasse à thé k’areshi"] = {
1306767,
},
["Récupérer une coupe de pierre draeneï"] = {
1306771,
},
["Récupérer la fresque « Rage d’entravement »"] = {
1306832,
},
["Récupérer la fresque « L’Éveil de la faim »"] = {
1306839,
},
["Potion de retour venimeux"] = {
1307435,
},
["Établissement d’un campement de Lune-d’Argent"] = {
1306929,
},
["Souvenir du passé de Lune-d’Argent"] = {
1306938,
},
["Bannière illustre de championnat venimeux"] = {
1306978,
},
["Récupérer un crâne entortillâme"] = {
1307311,
},
["Récupérer une mâchoire entortillâme"] = {
1307313,
},
["Récupérer un autel de la corrosion"] = {
1307326,
},
["Ki’clak"] = {
1307328,
},
["Venithe insidieuse"] = {
1307442,
},
["Cloche emplumée"] = {
1307581,
1307582,
},
["Collecter un trophée de chasse aqir"] = {
1307620,
},
["Purificateur latent"] = {
1307640,
1307641,
},
["Étui de hache aiguisée"] = {
1307781,
},
["Citrus"] = {
1307843,
},
["Récupérer une petite dalle en bois"] = {
1307851,
},
["Récupérer une grande dalle en bois"] = {
1307853,
},
["Récupérer une petite dalle triangulaire en bois"] = {
1307855,
},
["Récupérer une grande dalle triangulaire en bois"] = {
1307857,
},
["Récupérer une colonne ronde haute en bois"] = {
1307859,
},
["Récupérer une colonne ronde courte en bois"] = {
1307861,
},
["Récupérer une colonne carrée courte en bois"] = {
1307863,
},
["Récupérer une colonne carrée haute en bois"] = {
1307865,
},
["Récupérer une petite dalle murale en bois"] = {
1307867,
},
["Récupérer une grande dalle murale en bois"] = {
1307869,
},
["Récupérer un escalier large en bois"] = {
1307871,
},
["Récupérer un escalier en colimaçon en bois"] = {
1307873,
},
["Grenouille venimeuse"] = {
1307875,
},
["Marmite à bougie des Dédales"] = {
1307900,
},
["Creuse-truc kobold"] = {
1307901,
},
["Décoction de chaudron"] = {
1307902,
},
["Siège-truc kobold"] = {
1307903,
},
["Sur-lumière sur-éclairante"] = {
1307904,
},
["Petite bougie des Dédales"] = {
1307905,
},
["Coups critiques maudits par le venin"] = {
1307906,
},
["Bougie moyenne des Dédales"] = {
1307907,
},
["Grande bougie des Dédales"] = {
1307908,
},
["Triple grande bougie des Dédales"] = {
1307909,
},
["Cage à bougies"] = {
1307911,
},
["Trésor kobold brûlant"] = {
1307912,
},
["Cabane kobold coriace"] = {
1307913,
},
["Caisse kobold confortable"] = {
1307914,
},
["Corde longuemèche"] = {
1307917,
},
["Corde longuemèche pendante"] = {
1307918,
},
["Corde longuemèche suspendue"] = {
1307920,
},
["Maîtrise maudite par le venin"] = {
1307923,
},
["Livre d’histoires"] = {
1307925,
},
["Hâte maudite par le venin"] = {
1307928,
},
["Récupérer une bâche tortollane"] = {
1307947,
},
["Récupérer une sacoche d’érudition tortollane"] = {
1307950,
},
["Récupérer un sac en cuir marin"] = {
1307953,
},
["Récupérer un présentoir de collection tortollan"] = {
1307955,
},
["Récupérer un présentoir de maçonnerie tortollan"] = {
1307957,
},
["Récupérer un présentoir d’apothicaire tortollan"] = {
1307960,
},
["Récupérer un présentoir tortollan vide"] = {
1307963,
},
["Récupérer un réverbère en verre marin"] = {
1307965,
},
["Récupérer une babiole en verre marin"] = {
1307968,
},
["Récupérer des souvenirs anciens de la mer"] = {
1307970,
},
["Récupérer une fondue demi-carapace"] = {
1307972,
},
["Récupérer un foyer de cuisson compact"] = {
1307974,
},
["Récupérer un coffre de voyage tortollan"] = {
1307976,
},
["Récupérer une teinture de voyage tortollane"] = {
1307978,
},
["Récupérer une marmite à bougie des Dédales"] = {
1307980,
},
["Récupérer un creuse-truc kobold"] = {
1307982,
},
["Récupérer un siège-truc kobold"] = {
1307984,
},
["Récupérer une sur-lumière sur-éclairante"] = {
1307986,
},
["Récupérer une petite bougie des Dédales"] = {
1307988,
},
["Récupérer une bougie moyenne des Dédales"] = {
1307990,
},
["Récupérer une grande bougie des Dédales"] = {
1307992,
},
["Récupérer une triple grande bougie des Dédales"] = {
1307994,
},
["Récupérer une cage à bougies"] = {
1307996,
},
["Récupérer un trésor kobold brûlant"] = {
1307998,
},
["Récupérer une cabane kobold coriace"] = {
1308000,
},
["Récupérer une caisse kobold confortable"] = {
1308002,
},
["Récupérer une corde longuemèche"] = {
1308004,
},
["Récupérer une corde longuemèche pendante"] = {
1308006,
},
["Récupérer une corde longuemèche suspendue"] = {
1308008,
},
["Récupérer une caisse de la fête des Brasseurs"] = {
1308292,
},
["Récupérer une bannière de la fête des Brasseurs traditionnelle"] = {
1308294,
},
["Récupérer une clôture de la fête des Brasseurs"] = {
1308296,
},
["Récupérer un piquet de la fête des Brasseurs"] = {
1308298,
},
["Récupérer une couronne suspendue de la fête des Brasseurs"] = {
1308300,
},
["Fragment d’éclat d’ombre"] = {
1308559,
},
["Potion de non-mort liquide"] = {
1308593,
},
["Lame des Entortillâmes maudite"] = {
1308693,
},
["Pousses d’esprit"] = {
1308717,
},
["Bière de l’au-delà"] = {
1308734,
},
["Appât déroutant"] = {
1308829,
},
["Bourse corrodée de sous-pièces d’archéologue"] = {
1308957,
},
["Récupérer une bougie multicolore"] = {
1309097,
},
["Monture venimeuse de joaillerie"] = {
1309139,
},
["P’tit balèze"] = {
1309175,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_Book_Troll_03.M2"] = {
1309301,
},
["Chevaucheur ensorceleur hivernal"] = {
1309340,
},
["Fragment de bouclier de la porte-lumière"] = {
1309434,
1309441,
},
["Récupérer une couette lisérée de Ruisselune"] = {
1309460,
},
["Récupérer un panier de fleurs de la ferme des Jansen"] = {
1309464,
},
["Récupérer un fauteuil à bascule de la colline des Sentinelles"] = {
1309466,
},
["Récupérer un extracteur à jus du verger de Demont"] = {
1309469,
},
["Récupérer une lampe des moissons de la marche de l’Ouest"] = {
1309473,
},
["Récupérer une selle des écuries Maxwell"] = {
1309475,
},
["Récupérer un tracteur de Torquelada"] = {
1309477,
},
["Récupérer un tapis d’automne tissé des Saldean"] = {
1309479,
},
["Récupérer un trio de citrouilles de la ferme de Froncebouille"] = {
1309481,
},
["Récupérer un chapelet d’épis de la ferme des Molsen"] = {
1309484,
},
["Récupérer un vieux lierre rampant de Ruisselune"] = {
1309486,
},
["Récupérer un cabanon de ferme de la marche de l’Ouest"] = {
1309489,
},
["Récupérer une table de pique-nique de la colline des Sentinelles"] = {
1309492,
},
["Récupérer une vieille fenêtre diurne de Ruisselune"] = {
1309494,
},
["Paquet de bataillon d’écus de brume héroïques"] = {
1309600,
},
["Paquet de bataillon d’écus de brume de vétéran"] = {
1309609,
},
["Récupérer une fresque « Regard maudit d’Ula’tek »"] = {
1309657,
},
["Récupérer une barricade de défense venimeuse"] = {
1309683,
},
["Victoire bénie"] = {
1309827,
},
["Piste d’Halazzi"] = {
1309828,
},
["Charme de force de Nalorakk"] = {
1309830,
},
["Plumes d’Akil’zon"] = {
1309831,
},
["Rite de la flamme de Jan’alai"] = {
1309844,
},
["Cachet de l’éclipse imminente"] = {
1309868,
},
["Récupérer des souvenirs envoûtants de la mer"] = {
1309929,
},
["Récupérer un étui à parchemin tortollan protégé"] = {
1309942,
},
["Récupérer une ébauche de chercheur"] = {
1309948,
},
["Leurre inquiétant"] = {
1310061,
},
["Ensemble : costume sombre de chasse à la sorcière"] = {
1310182,
},
["Ensemble : costume sylvestre de chasse à la sorcière"] = {
1310187,
},
["Ensemble : costume ensanglanté de chasse à la sorcière"] = {
1310188,
},
["Ensemble : costume d’ivoire de chasse à la sorcière"] = {
1310192,
},
["Récupérer un paillasson de la BlizzCon"] = {
1310204,
},
["Pierre de foyer essaimante"] = {
1310234,
},
["Lame-phénix luminescente"] = {
1310252,
},
["Ensemble : uniforme de chef de cuisine"] = {
1310399,
},
["Collecter un sceau de Kith’ix"] = {
1310400,
},
["Tentacule de l’horreur distordue"] = {
1310404,
1310446,
},
["Ensemble : uniforme de sous-chef"] = {
1310405,
},
["Ensemble : uniforme de grillardin"] = {
1310406,
},
["Ensemble : uniforme de maître pâtissier"] = {
1310409,
},
["Ensemble : uniforme de saucier"] = {
1310410,
},
["Ensemble : uniforme de chef cuistot"] = {
1310411,
},
["Vernis venimeux de conquérant"] = {
1310575,
},
["Laque venimeuse de conquérant"] = {
1310578,
},
["Arsenal : armes de l’équipe de reconnaissance 7"] = {
1310620,
},
["Pierre de foyer maudite des forêts"] = {
1310840,
},
["Collecter un tapis en zhévrin"] = {
1310965,
},
["Récupérer un ancien tome d’Uldaman"] = {
1311069,
},
["Récupérer une statue d’Uldaman brisée"] = {
1311071,
},
["Ensemble : couvre-chef noir de narration"] = {
1311548,
},
["Ensemble : couvre-chef sombre de narration"] = {
1311549,
},
["Ensemble : couvre-chef vert de narration"] = {
1311550,
},
["Ensemble : couvre-chef cramoisi de narration"] = {
1311552,
},
["Ensemble : couvre-chef bleu de narration"] = {
1311553,
},
["Ensemble : couvre-chef marron de narration"] = {
1311554,
},
["Ensemble : couvre-chef blanc de narration"] = {
1311555,
},
["Collect a Bunch of Rooms"] = {
1311707,
},
["Récupérer du fil venimeux"] = {
1311824,
},
["Récupérer un globule venimeux"] = {
1311828,
},
["Récupérer un champignon puant d’Atal’Utek"] = {
1311831,
},
["Récupérer du lierre d’Atal’Utek"] = {
1311833,
},
["Récupérer un parchemin mural de rituel sinistre"] = {
1311878,
},
["Pierre de foyer de tissombre"] = {
1311934,
},
["Récupérer une cache corrosive"] = {
1311944,
},
["Récupérer un conte du premier chef de guerre"] = {
1311970,
},
["Collecter un capturêve imprégné d’anima"] = {
1312186,
},
["Collecter un pylône sancteforge protégé"] = {
1312254,
},
["Collecter un écran holographique décoratif sancteforge"] = {
1312748,
},
["Collecter une bougie simple de la Sanssaint"] = {
1312906,
},
["Collecter une bougie enchantée de la Sanssaint"] = {
1312941,
},
["Collecter une bougie malecarde"] = {
1312944,
},
["Collecter un épouvantail sinistre"] = {
1312952,
},
["Collecter une citrouille souriante de la Sanssaint allumée"] = {
1312960,
},
["Collecter une citrouille souriante de la Sanssaint éteinte"] = {
1312978,
},
["Collecter un chapeau de sorcière sanglé"] = {
1312990,
},
["Collecter un crâne luminescent éternel"] = {
1313001,
},
["Collecter des marques rituelles malecardes"] = {
1313004,
},
["Collecter une bannière malecarde inquiétante"] = {
1313006,
},
["Collecter un attrape-cauchemars malecarde élaboré"] = {
1313008,
},
["Collecter un attrape-cauchemars malecarde"] = {
1313011,
},
["Collecter un étendard sancteforge suspendu"] = {
1313036,
},
["Collecter une tour holographique sancteforge"] = {
1313038,
},
["Collecter une barricade holographique sancteforge"] = {
1313040,
},
["Collecter un parapet holographique sancteforge"] = {
1313042,
},
["Collecter un bouclier holographique sancteforge"] = {
1313045,
},
["Collecter un autel en pierre doré"] = {
1313048,
},
["Collecter une sancteforge resplendissante"] = {
1313050,
},
["Collecter une lampe en argunite suspendue"] = {
1313052,
},
["Collecter un bougeoir en argunite"] = {
1313054,
},
["Collecter une lampe en argunite sur pied"] = {
1313056,
},
["Collecter un établi d’artisanat d’Érédath"] = {
1313058,
},
["Collecter un dépôt de cristaux d’argunite"] = {
1313060,
},
["Collecter une réserve d’argunite brute"] = {
1313062,
},
["Collecter une réserve d’argunite sculptée"] = {
1313064,
},
["Collecter un réservoir sancteforge chatoyant"] = {
1313066,
},
["Collecter une pierre à meuler sancteforge resplendissante"] = {
1313068,
},
["Collecter une balise de rappel sancteforge"] = {
1313070,
},
["Collecter une console de contrôle sancteforge"] = {
1313073,
},
["Collecter une réplique de la couronne du triumvirat"] = {
1313075,
},
["Collecter un cristal d’argunite doré"] = {
1313077,
},
["Collecter un cristal d’argunite céladon"] = {
1313079,
},
["Collecter un cristal d’argunite améthyste"] = {
1313081,
},
["Collecter une dalle en empyrium renforcé"] = {
1313083,
},
["Collecter un rouleau en tisse-lumière décoratif"] = {
1313085,
},
["Collecter un anneau de mana solaire"] = {
1313087,
},
["Collecter un étendard sancteforge de cérémonie"] = {
1313089,
},
["Collecter un plan de travail d’Érédath"] = {
1313091,
},
["Collecter un chapeau de sorcière arachnéen"] = {
1313159,
},
["Collecter un panier de pommes flottantes"] = {
1313172,
},
["Collecter une citrouille hurlante de la Sanssaint allumée"] = {
1313175,
},
["Collecter une citrouille ogre de la Sanssaint allumée"] = {
1313177,
},
["Collecter un seau de bonbons rempli"] = {
1313179,
},
["Collecter une citrouille hurlante de la Sanssaint éteinte"] = {
1313181,
},
["Collecter une citrouille ogre de la Sanssaint éteinte"] = {
1313184,
},
["Collecter des marques rituelles malecardes élaborées"] = {
1313186,
},
["Collecter un sanctuaire malecarde inquiétant"] = {
1313188,
},
["Collecter un cercle de pierres malecarde"] = {
1313190,
},
["Collecter une bannière malecarde"] = {
1313192,
},
["Collecter une effigie malecarde menaçante"] = {
1313216,
},
["Broyeur taillé dans la pierre"] = {
1313280,
},
["Saute-rêves d’automne"] = {
1313284,
},
["Guetteur des bois patte-de-l’ombre"] = {
1313363,
},
["Collecter un Pépé épouvantail"] = {
1313383,
},
["Collecter une effroyable tête du cavalier"] = {
1313385,
},
["Ensemble : costume de contrebande de Drustvar"] = {
1313434,
},
["Ensemble : costume de contrebande ligemer"] = {
1313435,
},
["Ensemble : costume de contrebande des quais"] = {
1313436,
},
["Ensemble : tenue de parade de patrouille du village"] = {
1313437,
},
["Poignée de sucreries"] = {
1313454,
},
["Collecter un champanima faë"] = {
1313595,
},
["Ensemble : veste automnale de couture"] = {
1313607,
},
["Ensemble : tenue protocolaire de couture"] = {
1313608,
},
["Ensemble : veste marine de couture"] = {
1313609,
},
["Ensemble : veste chêne de couture"] = {
1313610,
},
["Ensemble : veste gris-rose de couture"] = {
1313611,
},
["Ensemble : veste bordeaux de couture"] = {
1313612,
},
["Récupérer la façade de grange d’automne de la marche de l’Ouest"] = {
1313651,
},
["Récupérer la façade de grange de printemps de la marche de l’Ouest"] = {
1313655,
},
["Récupérer une vieille fenêtre nocturne de Ruisselune"] = {
1313663,
},
["Trotteur fongique porte-spores"] = {
1313788,
},
["J’imothy"] = {
1313813,
},
["Rapidité d’Akil’zon"] = {
1313862,
},
["Férocité de Nalorakk"] = {
1313875,
},
["Pisteur loyal de massacre"] = {
1314164,
},
["Motocross P’tit-pain Chô 4000"] = {
1314165,
},
["Motocross P’tit-pain Chô 4200"] = {
1314166,
},
["Motocross P’tit-pain Chô 4400"] = {
1314168,
},
["Motocross P’tit-pain Chô 4600"] = {
1314169,
},
["Messager de l’inquisition"] = {
1314175,
},
["Planeffroi cendré"] = {
1314189,
},
["Collecter une ronce nathriane rampante"] = {
1314217,
},
["Collecter une ronce nathriane fourchue"] = {
1314219,
},
["Collecter une grande racine de ronce nathriane"] = {
1314221,
},
["Collecter une petite racine de ronce nathriane"] = {
1314223,
},
["Collecter une ronce nathriane feuillue"] = {
1314225,
},
["Collecter une haie de fourrés nathrians"] = {
1314227,
},
["Collecter un pin solitaire du Malbois"] = {
1314229,
},
["Collecter une topiaire nathriane sphérique"] = {
1314231,
},
["Collecter un chêne nathrian souillé"] = {
1314233,
},
["Collecter un buisson nathrian souillé"] = {
1314235,
},
["Collecter un griffelier nathrian flambelumière"] = {
1314237,
},
["Collecter une racine nathriane flambelumière"] = {
1314239,
},
["Collecter un amas de lierre nathrian souillé"] = {
1314241,
},
["Collecter un buisson souillépine du marais des Affres"] = {
1314243,
},
["Collecter une fleur d’anima du marais des Affres"] = {
1314245,
},
["Collecter un chapourri nathrian fongique"] = {
1314247,
},
["Collecter une rose nathriane blême"] = {
1314249,
},
["Collecter un grand buisson lamépine nathrian"] = {
1314251,
},
["Collecter une pousse de racine-rubis nathriane"] = {
1314253,
},
["Collecter une lanterne de mur d’anima faë"] = {
1314361,
},
["Voile d’Halazzi"] = {
1314367,
},
["Frappes du faucon"] = {
1314402,
},
["Collecter une petite brousse d’ombre d’Ombrelune"] = {
1314477,
},
["Collecter un buisson de Valuun broussailleux"] = {
1314479,
},
["Collecter une feuillécaille de bourbier verdoyant"] = {
1314481,
},
["Collecter un lys étoilé mature"] = {
1314483,
},
["Collecter un hêtre embaari"] = {
1314485,
},
["Collecter un saule d’Ombrelune blême"] = {
1314487,
},
["Collecter une fleur recroquevillée du Cauchemarais"] = {
1314490,
},
["Collecter une haie de Karabor courbe"] = {
1314492,
},
["Collecter une haie de Karabor élaborée"] = {
1314494,
},
["Collecter une haie de Karabor"] = {
1314496,
},
["Collecter une fleur de lys des ténèbres"] = {
1314498,
},
["Collecter un lumipode des Ténombres"] = {
1314500,
},
["Collecter un hêtre de Karabor"] = {
1314502,
},
["Collecter un saule d’Ombrelune verdoyant"] = {
1314504,
},
["Collecter un hêtre de Chutelune"] = {
1314506,
},
["Collecter une enclume à anima"] = {
1314605,
},
["Collecter un cachet des Faë nocturnes restauré"] = {
1314607,
},
["Collecter une fleur de lanterne faë"] = {
1314610,
},
["Collecter un bosquetier céleste"] = {
1314612,
},
["Collecter une bannière de guerre vulpérine"] = {
1314614,
},
["Collecter une songefeuille céleste fleurie"] = {
1314616,
},
["Collecter une table faë en branchelune"] = {
1314618,
},
["Collecter une petite vignelune chatoyante"] = {
1314620,
},
["Collecter une caravane vulpérine en bois"] = {
1314622,
},
["Collecter une barricade de fortune de nomade endommagée"] = {
1314624,
},
["Collecter un tas de feuilles de sylvefronde"] = {
1314626,
},
["Collecter un cocon faë en branchelune"] = {
1314628,
},
["Collecter une fougère de sylvefronde luxuriante"] = {
1314630,
},
["Collecter une gourde à eau déformée de nomade"] = {
1314632,
},
["Collecter une lanterne d’acier de nomade"] = {
1314634,
},
["Collecter une grille pour feu de camp de nomade"] = {
1314636,
},
["Collecter un nécessaire de service de nomade"] = {
1314638,
},
["Collecter un traversin vulpérin rouge"] = {
1314640,
},
["Collecter une boîte aux lettres vulpérine"] = {
1314642,
},
["Collecter un coussin rond de nomade"] = {
1314644,
},
["Collecter un parchemin faë en branchelune"] = {
1314646,
},
["Collecter une forge d’acier de nomade"] = {
1314648,
},
["Collecter une barricade de fortune de nomade fortifiée"] = {
1314650,
},
["Collecter un mortier et pilon de nomade"] = {
1314652,
},
["Collecter un bol de service à couvercle de nomade"] = {
1314654,
},
["Collecter un bol de service de nomade"] = {
1314656,
},
["Collecter un pichet en pierre de nomade"] = {
1314658,
},
["Collecter un service de bols de nomade"] = {
1314660,
},
["Collecter une barricade de fortune de nomade renforcée"] = {
1314662,
},
["Collecter un perchoir de buse déserté"] = {
1314664,
},
["Collecter un parchemin vulpérin scellé"] = {
1314666,
},
["Collecter un réverbère en bois de nomade"] = {
1314668,
},
["Collecter une gourde à eau usée de nomade"] = {
1314670,
},
["Collecter une gourde à eau de nomade"] = {
1314672,
},
["Collecter une table en bois de nomade"] = {
1314674,
},
["Collecter une urne en pierre de nomade"] = {
1314676,
},
["Collecter un service à rafraîchissements de nomade"] = {
1314678,
},
["Collecter un coussin vulpérin bleu"] = {
1314680,
},
["Collecter un coussin vulpérin noir"] = {
1314682,
},
["Collecter un arbrisseau de grainétoile"] = {
1314684,
},
["Collecter une graine sauvage dormante"] = {
1314686,
},
["Collecter une caravane vulpérine ouvragée"] = {
1314688,
},
["Collecter une graine sauvage suspendue"] = {
1314690,
},
["Ensemble : tenue de légende de Rexxar"] = {
1314712,
},
["Voyageur béni par les Loas"] = {
1314715,
},
["Collecter une enclume de forge itinérante"] = {
1314719,
},
["Collecter un portail faë en branchelune"] = {
1314725,
},
["Collecter un arbre de sylvefronde penché"] = {
1314730,
},
["Collecter un lierre de sylvefronde suspendu"] = {
1314732,
},
["Collecter une branchelune céleste luxuriante"] = {
1314734,
},
["Collecter une orchidée céleste penchée"] = {
1314736,
},
["Collecter un cercle de champanima faë"] = {
1314738,
},
["Armement de Loa"] = {
1314756,
},
["Récupérer un tome de la mer"] = {
1314786,
},
["Récupérer une origine de la Main d’argent"] = {
1314796,
},
["Récupérer une brève histoire des Titans"] = {
1314801,
},
["Ensemble : semblance surnaturelle hante-bois"] = {
1314836,
},
["Ensemble : semblance surnaturelle marche-glace"] = {
1314839,
},
["Ensemble : semblance surnaturelle rougeoyante"] = {
1314840,
},
["Ensemble : semblance surnaturelle de résurrection glacée"] = {
1314841,
},
["Manifestation damnée par le sort"] = {
1315041,
},
["Cuiracier ursin"] = {
1315082,
},
["Œil de lynx"] = {
1315084,
},
["Collecter un amas de trèfle de Nagrand"] = {
1315126,
},
["Collecter du blé sauvage de Nagrand"] = {
1315128,
},
["Collecter un jeune arbre sentinelle"] = {
1315131,
},
["Collecter un arbre sentinelle de Cognefort"] = {
1315133,
},
["Collecter un arbre sentinelle errant"] = {
1315135,
},
["Collecter un chêne en bois spirituel mature"] = {
1315137,
},
["Collecter une souche de chêne en bois spirituel"] = {
1315139,
},
["Collecter une racine d’arbre sentinelle"] = {
1315141,
},
["Collecter un arbre sentinelle de Pierrecombe"] = {
1315143,
},
["Collecter un lys de Kalandrios"] = {
1315145,
},
["Collecter une plante à gousses d’Aborius"] = {
1315147,
},
["Collecter un rocher moussu de Gordawg"] = {
1315149,
},
["Collecter un lierre en cœur de Nagrand"] = {
1315151,
},
["Collecter un arbre sentinelle de Chanteciel"] = {
1315153,
},
["Collecter un carré d’herbe d’Incineratus"] = {
1315155,
},
["Libram de la matriarche"] = {
1315208,
},
["Ailes de la matriarche"] = {
1315209,
},
["Collecter une parcelle de sous-bois de la Flore éternelle"] = {
1315337,
},
["Zyg’ee"] = {
1315373,
},
["Panier de pommes flottantes"] = {
1315433,
},
["Chapeau de sorcière arachnéen"] = {
1315440,
},
["Collecter un mystérieux piranha importé"] = {
1315492,
},
["Collecter une statue « Fierté de Hurlevent »"] = {
1315529,
},
["Collecter un murloc en peluche adorable"] = {
1315668,
},
["Collecter une peluche de loutrèke adorable"] = {
1315670,
},
["Collecter une peluche de louuuuuutrèke adorable"] = {
1315672,
},
["Collecter un Couic en peluche de Lillistrasza"] = {
1315674,
},
["Collecter une poupée en peluche adorable"] = {
1315676,
},
["Couic en peluche de Lillistrasza"] = {
1315691,
},
["Peluche de loutrèke adorable"] = {
1315719,
},
["Peluche de louuuuuutrèke adorable"] = {
1315728,
},
["Murloc en peluche adorable"] = {
1315766,
},
["Collecter un tableau « La Gnoma Lisa »"] = {
1315776,
},
["Collecter un grill amani à foyer ouvert"] = {
1315975,
},
["Collecter une bougie de maléfice amani"] = {
1315977,
},
["Collecter une ancienne fresque amani"] = {
1315979,
},
["Collecter un bougeoir amani corrodé"] = {
1315982,
},
["Collecter un canoë amani à défenses"] = {
1315984,
},
["Collecter une bouteille de piquette de Boralus"] = {
1316040,
},
["Transformation du compagnon de Rexxar"] = {
1316093,
},
["Pièce de réapprovisionnement de Valdrakken"] = {
1316100,
},
["Collecter une plaque de balisage kyriane"] = {
1316161,
},
["Collecter un lierre cramoisi en courbé"] = {
1316163,
},
["Collecter une racine cramoisie tortueuse"] = {
1316165,
},
["Collecter un amas de chapeluisants drustvari"] = {
1316167,
},
["Collecter une souche basse de chêne cramoisi"] = {
1316169,
},
["Collecter de l’herbe de tertre flétrie"] = {
1316171,
},
["Collecter un champigère drustvari"] = {
1316173,
},
["Collecter un pin du Haut-Col lié par la neige"] = {
1316175,
},
["Collecter une sorcifougère drustvari luxuriante"] = {
1316177,
},
["Collecter un chêne cramoisi flétri"] = {
1316179,
},
["Collecter un grand chêne cramoisi"] = {
1316181,
},
["Collecter un chêne drustvari écarlate"] = {
1316183,
},
["Collecter un bois d’épineux drustvari écarlate"] = {
1316185,
},
["Collecter une souche basse de chêne drustvari"] = {
1316187,
},
["Collecter un parterre de feuilles drustvari"] = {
1316189,
},
["Collecter un amas de feuilles drustvari"] = {
1316191,
},
["Collecter un tonneau en bois-d’os ouvert"] = {
1316193,
},
["Collecter une pointe ossifiée maldraxxi"] = {
1316195,
},
["Collecter une chaise à haut dossier en bois-d’os"] = {
1316197,
},
["Collecter un cristal d’anima maldraxxi"] = {
1316199,
},
["Collecter un réseau de protection maldraxxi"] = {
1316201,
},
["Collecter un crâne de créature cornue maldraxxi"] = {
1316203,
},
["Collecter une bibliothèque flottante de liche"] = {
1316205,
},
["Collecter un parchemin de liche suspendu"] = {
1316207,
},
["Collecter un lotus élyséen luxuriant"] = {
1316209,
},
["Collecter un lotus en cœur élyséen"] = {
1316211,
},
["Collecter une couronnelle élyséenne verdoyante"] = {
1316213,
},
["Collecter un potamot élyséen clairsemé"] = {
1316215,
},
["Collecter une céliplume élyséenne balayée par le vent"] = {
1316217,
},
["Collecter un arbuste élyséen balayé par le vent"] = {
1316219,
},
["Collecter un célierre élyséen suspendu"] = {
1316221,
},
["Collecter un buisson de campanules élyséennes luxuriantes"] = {
1316223,
},
["Collecter une bulbiflore élyséenne"] = {
1316225,
},
["Collecter un lys élyséen luxuriant"] = {
1316227,
},
["Collecter une saule élyséenne balayée par le vent"] = {
1316229,
},
["Collecter une spirélie élyséenne ailée"] = {
1316231,
},
["Collecter un nénuphar élyséen radieux"] = {
1316233,
},
["Collecter de l’herbe élyséenne balayée par le vent"] = {
1316235,
},
["Collecter une célifronde élyséenne"] = {
1316237,
},
["Collecter un four kyrian à anima"] = {
1316239,
},
["Collecter des drapés kyrians étroits"] = {
1316241,
},
["Collecter une effigie de régisseur kyrian"] = {
1316243,
},
["Collecter une balise kyriane"] = {
1316245,
},
["Collecter un reliquaire runique kyrian"] = {
1316247,
},
["Collecter un étendard kyrian de cérémonie"] = {
1316249,
},
["Collecter une plateforme kyriane en verre ouvragée"] = {
1316251,
},
["Collecter un support d’alchimie venthyr"] = {
1316253,
},
["Collecter un bocal d’anima de confession"] = {
1316255,
},
["Collecter une bibliothèque voûtée de Tombe-Vice"] = {
1316257,
},
["Collecter un gibet du péché"] = {
1316259,
},
["Collecter une geôle du péché de Revendreth"] = {
1316261,
},
["Collecter une fenêtre nathriane"] = {
1316263,
},
["Collecter une clôture venthyr"] = {
1316265,
},
["Collecter un piquet venthyr"] = {
1316267,
},
["Collecter une table de salle à manger de Tombe-Vice"] = {
1316269,
},
["Collecter une petite fenêtre de Sombrehavre"] = {
1316271,
},
["Collecter une flaque de lave d’obsidienne"] = {
1316298,
},
["Récupérer un totem hurlant des Nage-Vents"] = {
1316532,
},
["Récupérer des chandillusions d’Ayada"] = {
1316562,
},
["Récupérer un bassin du Jugement des Gardiennes"] = {
1316572,
},
["Récupérer un mortier et pilon de l’expérimentateur onyx"] = {
1316633,
},
["Récupérer des caisses de fournitures de la Ligue des explorateurs"] = {
1316635,
},
["Récupérer un globe de la Ligue des explorateurs"] = {
1316637,
},
["Récupérer une loupe de la Ligue des explorateurs"] = {
1316639,
},
["Récupérer une corde enroulée de la Ligue des explorateurs"] = {
1316641,
},
["Récupérer une gourde de la Ligue des explorateurs"] = {
1316643,
},
["Récupérer des cartes de gobelote"] = {
1316645,
},
["Récupérer un jeu de gobelote"] = {
1316648,
},
["Récupérer un lot de dés de Gobelins et Grumelots"] = {
1316650,
},
["Récupérer un dé à quatre faces de Gobelins et Grumelots"] = {
1316652,
},
["Récupérer une caisse de ravitaillement de cartel vide"] = {
1316654,
},
["Récupérer un panneau de bouclier lumineux de Terremine"] = {
1316656,
},
["Récupérer une lanterne à bougie flottante de Suramar"] = {
1316658,
},
["Récupérer une jardinière à arc de Suramar"] = {
1316660,
},
["Récupérer un plateau de banquet de Suramar"] = {
1316662,
},
["Récupérer un tableau des recherches d’arcaniste"] = {
1316664,
},
["Récupérer une statue de ténacité de la Sylverêve"] = {
1316666,
},
["Récupérer une statue de férocité de la Sylverêve"] = {
1316668,
},
["Récupérer une statue d’équilibre de la Sylverêve"] = {
1316670,
},
["Récupérer une statue de rétablissement de la Sylverêve"] = {
1316672,
},
["Récupérer un bougeoir kraken de Chantorage"] = {
1316674,
},
["Récupérer un grand chandelier de Dalaran"] = {
1317203,
},
["Récupérer un colis express, frais de port payés"] = {
1317210,
},
["Armement de Loa vénéré"] = {
1317337,
},
["Récupérer une rune de gangrefeu du clan Ombrelune"] = {
1317453,
},
["Récupérer une rune de l’Étoile noire du clan Ombrelune"] = {
1317455,
},
["Récupérer un réverbère de la citadelle du Crépuscule"] = {
1317495,
},
["Récupérer un cercle runique azur de chasseur de mages"] = {
1317510,
},
["Ascendance maudite par le venin"] = {
1317582,
},
["Récupérer un coffre au trésor classique"] = {
1317682,
},
["Récupérer une fontaine zen de Pandarie"] = {
1317689,
},
["Récupérer un établi enchanté d’Ayada"] = {
1317701,
},
["Collecter une arche rituelle embaari"] = {
1317707,
},
["Fragment d’âme héroïque"] = {
1318437,
},
["Collecter un manoir hanté sinistronde"] = {
1318594,
},
["Ensemble: tenue de voyage banale en velours"] = {
1319346,
},
["Ensemble: tenue de voyage banale noir charbon"] = {
1319347,
},
["Ensemble: tenue de voyage banale en lin"] = {
1319349,
},
["Ensemble: tenue de voyage banale en laine"] = {
1319350,
},
["Ensemble : collection de mantelets colorés de voyage"] = {
1319448,
},
["Ensemble : galerie de masques de sorcière du bois maudit"] = {
1319449,
},
["Ensemble : coiffes littéraires de noble"] = {
1319450,
},
["Clé amani archaïque"] = {
1319902,
},
["Récupérer un népenthès de Zuldazar"] = {
1320032,
},
["Récupérer un attrape-proie de Zuldazar"] = {
1320034,
},
["Récupérer un palmier en éventail béni par les Loas"] = {
1320036,
},
["Récupérer un floréclat de Zuldazar"] = {
1320038,
},
["Récupérer une liane guetteuse de Zuldazar"] = {
1320040,
},
["Récupérer une bannière de Zuldazar en lierre"] = {
1320042,
},
["Récupérer une vigneracine torsadée de Zuldazar"] = {
1320044,
},
["Récupérer une vigneracine agrippeuse de Zuldazar"] = {
1320046,
},
["Récupérer une mousse murale zanchuli"] = {
1320048,
},
["Récupérer un palmier de Zuldazar en fleur"] = {
1320053,
},
["Récupérer une serre de Pa’ku"] = {
1320055,
},
["Récupérer une florécime de Zuldazar"] = {
1320057,
},
["Récupérer un épicimier de Zuldazar"] = {
1320059,
},
["Récupérer un assortiment de terreflores de Zuldazar"] = {
1320061,
},
["Bon de la Singularité"] = {
1320729,
},
["Stégodon ancestral en harmonie"] = {
1320798,
},
["Stégodon ancestral crépitant"] = {
1320801,
},
["Stégodon de la jungle grondant"] = {
1320802,
},
["Stégodon primordial tonnant"] = {
1320803,
},
["Plume spirituelle de Kinduru"] = {
1320854,
},
["Bosse"] = {
1320926,
},
["Mastoc"] = {
1320950,
},
["Ronchon"] = {
1320954,
},
["Nippe"] = {
1320959,
},
["Lancer un nœud"] = {
1320966,
},
["Camarade des neiges miniature"] = {
1320982,
},
["Sucre d’orge à écorçomoteur d’Hiverrrnl"] = {
1321944,
},
["Récupérer l’ornement de minuit"] = {
1322033,
},
["Récupérer un lit de chalet douillet"] = {
1322035,
},
["Récupérer une chope de chalet douillet"] = {
1322105,
},
["Récupérer un foyer de chalet douillet"] = {
1322118,
},
["Récupérer un panier pour mascotte de chalet douillet"] = {
1322121,
},
["Récupérer un sofa de chalet douillet"] = {
1322123,
},
["Récupérer une chaussette de chalet douillet"] = {
1322125,
},
["Récupérer la guirlande lumineuse jaune de chalet douillet"] = {
1322127,
},
["Récupérer un rideau de chalet douillet"] = {
1322129,
},
["Récupérer un bain de Givre-d’Hiver"] = {
1322132,
},
["Récupérer un trône de Givre-d’Hiver"] = {
1322134,
},
["Récupérer un petit glaçon de Givre-d’Hiver"] = {
1322136,
},
["Récupérer un grand glaçon de Givre-d’Hiver"] = {
1322138,
},
["Récupérer un morceau de glaçon de Givre-d’Hiver"] = {
1322141,
},
["Récupérer un bonhomme de neige de Givre-d’Hiver"] = {
1322144,
},
["Récupérer un arbre enneigé de Givre-d’Hiver"] = {
1322146,
},
["Récupérer une fenêtre diurne de chalet douillet"] = {
1322148,
},
["Récupérer une fenêtre nocturne de chalet douillet"] = {
1322150,
},
["Récupérer une guirlande lumineuse blanche de chalet douillet"] = {
1322726,
},
["Récupérer une guirlande lumineuse bleue de chalet douillet"] = {
1322728,
},
["Temporaile de l’Infini"] = {
1323203,
},
["Récupérer un escalier en colimaçon inversé en bois"] = {
1323264,
},
["Récupérer un rideau élégant noué à gauche"] = {
1323279,
},
["Récupérer un canon de la Croisade écarlate"] = {
1324010,
},
["Récupérer un bouclier de la Croisade écarlate"] = {
1324012,
},
["Récupérer une tente de commandement de la Croisade d’argent"] = {
1324018,
},
["Récupérer une bannière de la Croisade écarlate"] = {
1324023,
},
["Récupérer un autel de la cathédrale Écarlate"] = {
1324025,
},
["Récupérer une enclume sculptée rohart"] = {
1324027,
},
["Récupérer une tente de la Croisade d’argent"] = {
1324029,
},
["Récupérer des étagères de bibliothèque de Karazhan"] = {
1324032,
},
["Récupérer une toile de fond de Romulo et Julianne"] = {
1324037,
},
["Récupérer une toile de fond du Petit Chaperon Rouge"] = {
1324039,
},
["Récupérer une toile de fond du voyage de Dorothée"] = {
1324044,
},
["Récupérer une réplique d’ancien en pierre"] = {
1324053,
},
["Récupérer une statue de bélier ammun’ari"] = {
1324065,
},
["Récupérer une statue de faucon rajh’ari"] = {
1324067,
},
["Récupérer une statue de chacal anub’ari"] = {
1324095,
},
["Récupérer une fontaine pyramidale de Ramkahen"] = {
1324104,
},
["Récupérer une source de pêche nageperle"] = {
1324111,
},
["Récupérer une fontaine lotus jinyu"] = {
1324113,
},
["Récupérer une boîte aux lettres jinyu"] = {
1324115,
},
["Récupérer une plante à bulle lumineuse nageperle"] = {
1324119,
},
["Récupérer un coffre au trésor azsh’ari"] = {
1324133,
},
["Récupérer un berceau à œufs de Dragon de Valdrakken"] = {
1324141,
},
["Récupérer un œuf de Dragon de bronze décoratif"] = {
1324146,
},
["Récupérer un œuf de Dragon noir décoratif"] = {
1324151,
},
["Récupérer un œuf de Dragon vert décoratif"] = {
1324153,
},
["Récupérer un œuf de Dragon rouge décoratif"] = {
1324155,
},
["Récupérer un œuf de Dragon bleu décoratif"] = {
1324157,
},
["Récupérer un plateau du palais Éternel"] = {
1324159,
},
["Récupérer un pilier de la bibliothèque du palais Éternel"] = {
1324161,
},
["Récupérer un réverbère vignecorail nazjatari"] = {
1324163,
},
["Récupérer un mannequin d’entraînement d’aspirant kyrian"] = {
1324167,
},
["Récupérer une arche de nécro-seigneur maldraxxi"] = {
1324170,
},
["Récupérer une fontaine des Faë nocturnes runique"] = {
1324172,
},
["Récupérer un réverbère venthyr imprégné d’anima"] = {
1324174,
},
["Récupérer une arche de passerelle de Valdrakken"] = {
1324178,
},
["Récupérer une arche de verre des jardins d’Unité"] = {
1324182,
},
["Récupérer un bougeoir marin"] = {
1324377,
},
["Collecter une cicatrice de maléfice malecarde"] = {
1324519,
},
["Récupérer un marqueur runique drust sculpté"] = {
1324521,
},
["Récupérer un pilier runique drust sculpté"] = {
1324523,
},
["Récupérer une effigie de maccarbre malecarde"] = {
1324525,
},
["Récupérer un mascaron d’eaugure en cuivre gauche"] = {
1324527,
},
["Récupérer un mascaron d’eaugure en cuivre droit"] = {
1324529,
},
["Récupérer des marques de maléfices malecardes"] = {
1324532,
},
["Récupérer des gravures de maléfices malecardes"] = {
1324534,
},
["Récupérer un cercle de pierres runiques malecarde"] = {
1324536,
},
["Récupérer une chandelle malecarde"] = {
1324706,
},
["Récupérer un attrape-maléfices malecarde"] = {
1324709,
},
["Collect Gift Bow"] = {
1324804,
},
["Récupérer une guirlande de lumières du Voile d’hiver"] = {
1324808,
},
["Récupérer une longue guirlande de lumières du Voile d’hiver"] = {
1324813,
},
["Récupérer un grand cadeau blanc du Voile d’hiver"] = {
1324817,
},
["Récupérer une chaussette cousue du Voile d’hiver"] = {
1324823,
},
["Récupérer un petit sucre d’orge"] = {
1324828,
},
["Récupérer un petit cadeau vert du Voile d’hiver"] = {
1324831,
},
["Récupérer un grand cadeau rouge du Voile d’hiver"] = {
1324833,
},
["Récupérer un cadeau emballé rouge et or"] = {
1324835,
},
["Récupérer un petit cadeau rouge du Voile d’hiver"] = {
1324839,
},
["Récupérer un petit cadeau emballé vert"] = {
1324843,
},
["Récupérer des rideaux de théâtre d’amirauté"] = {
1324845,
},
["Récupérer des rideaux de théâtre glorieux"] = {
1324847,
},
["Récupérer des rideaux de théâtre royaux"] = {
1324849,
},
["Récupérer des rideaux de théâtre improvisés"] = {
1324851,
},
["Récupérer des rideaux de théâtre légers"] = {
1324853,
},
["Récupérer des rideaux de théâtre estudiantin"] = {
1324855,
},
["Récupérer des rideaux de théâtre traditionnels"] = {
1324857,
},
["Récupérer des rideaux de théâtre à rayures"] = {
1324859,
},
["Récupérer des rideaux de théâtre abîmés"] = {
1324861,
},
["Récupérer des rideaux de théâtre en lambeaux"] = {
1324863,
},
["Récupérer un poteau à cordon sucre d’orge"] = {
1324866,
},
["Récupérer un cordon sucre d’orge"] = {
1324872,
},
["Récupérer une chaussette rayée du Voile d’hiver"] = {
1324874,
},
["Récupérer un traîneau d’hiver orné"] = {
1324880,
},
["Récupérer une couronne du Voile d’hiver"] = {
1324882,
},
["Récupérer un cadeau emballé noir et or"] = {
1324885,
},
["Récupérer une boîte-cadeau noir et or"] = {
1324893,
},
["Récupérer un nœud d’emballage violet"] = {
1324901,
},
["Récupérer du gui du Voile d’hiver"] = {
1324907,
},
["Ensemble : nécessaire de chasse bat-le-désert"] = {
1325206,
},
["Raptor squelette réanimé"] = {
1325226,
},
["Potion de barrière"] = {
1326214,
},
["Récupérer une bougie rouge festive"] = {
1326321,
},
["Ensemble : tenue de sport rouge et vert grinche"] = {
1326630,
},
["Récupérer un miroir maudit du Conteur"] = {
1326829,
},
["Récupérer un miroir du Conteur"] = {
1326834,
},
["Récupérer un miroir sinistre"] = {
1326838,
},
["Récupérer un miroir sanguinolent"] = {
1326842,
},
["Récupérer un miroir maléficié"] = {
1326844,
},
["Récupérer un miroir des Faë"] = {
1326846,
},
["Récupérer un Pépé Plume-Prodigieuse"] = {
1326956,
},
["Petit tome maléficié"] = {
1327156,
},
["Déferlement de sagesse légendaire"] = {
1327239,
},
["Récupérer un terrier de chalet glacial"] = {
1328437,
},
["Récupérer un terrier de chalet douillet"] = {
1328439,
},
["Collecter un avant-poste sancteforge de Hurlevent"] = {
1329323,
},
["Ensemble : armure brutale en argent"] = {
1329374,
},
["Ensemble : armure brutale en or"] = {
1329391,
},
["Ensemble : armure brutale en fer"] = {
1329413,
},
["Ensemble : armure brutale en acier"] = {
1329423,
},
["Récupérer une figurine réprouvée en carton"] = {
1309251,
},
["Récupérer une figurine humaine en carton"] = {
1309253,
},
["Collecter une salle Full_Layout_HalloweenManor_Prefab_L01"] = {
1316945,
},
["Collecter une grande table sinistronde"] = {
1317615,
},
["Collecter une table de nuit sinistronde"] = {
1317618,
},
["Collecter une chaise de salle à manger sinistronde"] = {
1317620,
},
["Collecter un canapé sinistronde"] = {
1317626,
},
["Collecter un petit tapis sinistronde"] = {
1317628,
},
["Collecter un tapis sinistronde"] = {
1317630,
},
["Collecter une table basse sinistronde"] = {
1317632,
},
["Collecter un grand piano sinistronde"] = {
1317634,
},
["Collecter un tentacule sinistronde"] = {
1317640,
},
["Collecter une ancre d’apparat sinistronde"] = {
1317642,
},
["Collecter des bougies enchantées sinistrondes"] = {
1317644,
},
["Collecter un chandelier sinistronde"] = {
1317646,
},
["Collecter un bougeoir sinistronde"] = {
1317650,
},
["Collecter un candélabre sinistronde"] = {
1317653,
},
["Collecter une bibliothèque sinistronde"] = {
1317655,
},
["Collecter une trappe de sol sinistronde"] = {
1317657,
},
["Collecter une grande bougie enchantée sinistronde"] = {
1317660,
},
["Collecter une bougie enchantée sinistronde"] = {
1317665,
},
["Collecter une petite bougie enchantée sinistronde"] = {
1317668,
},
["Collecter une fenêtre nocturne sinistronde"] = {
1318784,
},
["Collecter une fenêtre diurne sinistronde"] = {
1318786,
},
["Récupérer un puits de vent"] = {
1282233,
},
["Récupérer des carillons des Sculpte-vents"] = {
1282234,
},
["Récupérer un étendard shen’dorei"] = {
1282235,
},
["Récupérer un rideau de Zéphras"] = {
1282236,
},
["Récupérer un oreiller shen’dorei fait main"] = {
1283496,
},
["Bernard-l’hermite rohart"] = {
1293028,
},
["Rune d’amélioration ligemarée"] = {
1295329,
},
["Palanquin du sire"] = {
1266982,
},
["Ensemble : tenue d’extérieur d’aventurier vétéran"] = {
1306128,
},
["Tente de pêche sur glace rohart"] = {
1295126,
},
["Roseron"] = {
1297823,
},
["Dame écarlate"] = {
1267077,
},
["Traquœil"] = {
1315275,
},
["Delta"] = {
1295658,
},
["Faucon des flèches ombreux"] = {
1299156,
},
["Ensemble : atours de magistère shen’dorei"] = {
1289402,
},
["Ensemble : atours de garde-paix shen’dorei"] = {
1289407,
},
["Ensemble : atours d’augure céleste shen’dorei"] = {
1289417,
},
["Ensemble : atours de zélote al’aketh"] = {
1289419,
},
["Compagnon fidèle d’aventurier vétéran"] = {
1309376,
},
["Malice noire"] = {
1311627,
},
["Puits de vent shen’dorei"] = {
1309196,
},
["Récupérer un puits de feu rohart"] = {
1309118,
},
["Récupérer un grill suspendu rohart"] = {
1309123,
},
["Récupérer un râtelier de matériel de pêche rohart"] = {
1309127,
},
["Fièregriffe céruléenne"] = {
1309109,
},
["[PH] Purple Cat Mount"] = {
1309110,
},
["[PH] Brown Cat Mount"] = {
1309112,
},
["[PH] White Blue Cat Mount"] = {
1309114,
},
["Collect Coffer Chomper [DEPRECATED]"] = {
1315800,
},
["Récupérer un coffre sournois"] = {
1317813,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
