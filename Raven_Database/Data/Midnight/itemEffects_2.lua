local _, database = ...
if database.expansion ~= "Midnight" or database.spellDataLoaded then return end

local spells = {
["Plated Construct's Ribcage"] = {
413745,
},
["Blade of the Fallen Seraph"] = {
413746,
},
["Bindings of the Harvested Soul"] = {
413747,
},
["Encased Frigid Heart"] = {
413748,
},
["The Face of Doom"] = {
413749,
},
["Harbinger of Death"] = {
413750,
},
["Frostwyrm's Icy Gaze"] = {
413751,
},
["Frostwyrm's Frigid Stare"] = {
413752,
},
["Dawn of Demise"] = {
413753,
},
["Necrotic Gown"] = {
413754,
},
["Gauntlets of the Unrelenting"] = {
413755,
},
["Displacement Boots"] = {
413756,
},
["Death's Gamble"] = {
413757,
},
["Belt of the Mentor"] = {
413758,
},
["Replaced Servo Arm"] = {
413759,
},
["Lucien's Lost Soles"] = {
413761,
},
["Shroud of Forbidden Magic"] = {
413788,
},
["Plagued Grain"] = {
413824,
},
["Scarlet Pterrordax"] = {
413825,
},
["Harbor Gryphon"] = {
413827,
},
["Reveal Ancient Scroll"] = {
413869,
413906,
},
["Identify Helmet"] = {
413876,
},
["Identify Shoulders"] = {
413877,
},
["Identify Chestpiece"] = {
413878,
},
["Identify Bracers"] = {
413879,
},
["Identify Gauntlets"] = {
413880,
},
["Identify Belt"] = {
413881,
},
["Identify Leggings"] = {
413882,
},
["Identify Boots"] = {
413883,
},
["Peculiar Glacial Mantle"] = {
413903,
},
["Extract Time-lost Essence"] = {
413920,
},
["Valiance"] = {
413922,
},
["Desecrate with Cursed Cloth"] = {
414097,
},
["Desecrate with Languished Leather"] = {
414098,
},
["Desecrate with Scourged Scales"] = {
414099,
},
["Desecrate with Undeath Metal"] = {
414100,
},
["Tricked-Out Thinking Cap"] = {
414103,
},
["Purify Helmet"] = {
414105,
},
["Purify Shoulders"] = {
414106,
},
["Purify Chestpiece"] = {
414107,
},
["Purify Bracers"] = {
414108,
},
["Purify Gauntlets"] = {
414109,
},
["Purify Belt"] = {
414110,
},
["Purify Leggings"] = {
414111,
},
["Purify Boots"] = {
414112,
},
["Darkroot Grippers"] = {
414250,
},
["White War Wolf"] = {
414316,
},
["Ravenous Black Gryphon"] = {
414323,
},
["Gold-Toed Albatross"] = {
414324,
418938,
},
["Felstorm Dragon"] = {
414326,
418941,
},
["Sulfur Hound"] = {
414327,
},
["Perfected Juggernaut"] = {
414328,
418890,
},
["Scourgebound Vanquisher"] = {
414334,
},
["Idol of Ohn'ahra"] = {
414338,
},
["Rusziona"] = {
414377,
},
["Echoing Storm Flightstone"] = {
414380,
},
["Belastrasza"] = {
414428,
},
["Kabluey"] = {
414533,
},
["Melly's Metronographer"] = {
414551,
},
["Cursed Cloth"] = {
414564,
},
["Languished Leather"] = {
414565,
},
["Scourged Scales"] = {
414566,
},
["Undeath Metal"] = {
414567,
},
["Bucket Kickers"] = {
414590,
},
["Paracausal Fragment of Sulfuras"] = {
414856,
418894,
},
["Paracausal Fragment of Val'anyr"] = {
414872,
418892,
},
["Paracausal Fragment of Doomhammer"] = {
414928,
418898,
},
["Princess Vorquistrasza"] = {
414934,
},
["Warstrikes"] = {
414936,
},
["Illusory Adornment: Dreams"] = {
414946,
},
["Zhusadormu"] = {
414962,
},
["Paracausal Fragment of Azzinoth"] = {
414968,
418899,
},
["Zalethgos"] = {
414973,
},
["Enchanted Whelpling's Dreaming Crest"] = {
414985,
},
["Royal Swarmer"] = {
414986,
},
["Enchanted Wyrm's Dreaming Crest"] = {
414988,
},
["Enchanted Aspect's Dreaming Crest"] = {
414989,
},
["Posidriss"] = {
414991,
},
["Paracausal Fragment of Frostmourne"] = {
415006,
418897,
},
["Accelerated Time"] = {
415089,
},
["Incarnate Death"] = {
415130,
},
["Gilded Sunglasses Periodic"] = {
415163,
},
["Melly's Metronographer++"] = {
415175,
},
["Incanter's Ritual"] = {
415213,
},
["Paracausal Fragment of Thunderfin, Humid Blade of the Tideseeker"] = {
415284,
418893,
},
["Rift-Mender's Vestments"] = {
415497,
},
["Dreamwalker's Healing Potion"] = {
415569,
415628,
},
["Encapsulated Destiny"] = {
421662,
},
["Greater Encapsulated Destiny"] = {
415613,
},
["As it was Foreseen"] = {
415646,
},
["Potion of Withering Dreams"] = {
423414,
},
["Valhalas Ceremonial Armor"] = {
415811,
},
["Hauberk of Discipline"] = {
415814,
},
["Lifegiver's Garms"] = {
415823,
},
["Decorous Garments"] = {
415824,
},
["Gift of the White War Wolf"] = {
415887,
},
["Slumbering Peacebloom Tea"] = {
416001,
},
["Dreaming Devotion"] = {
416047,
},
["Gift of the Ravenous Black Gryphon"] = {
416104,
},
["Portable Party Platter"] = {
416145,
416149,
},
["Lord Banehollow's Soulstone"] = {
416229,
},
["Grimoire of the Hellfire Fel Imp"] = {
416330,
},
["Grimoire of the Void-Touched Fel Imp"] = {
416336,
},
["Grimoire of the Trickster Fel Imp"] = {
416339,
},
["Grimoire of the Fiendish Imp"] = {
416344,
},
["Grimoire of the Darkfire Imp"] = {
416352,
},
["Grimoire of the Felfrost Imp"] = {
416360,
},
["Grimoire of the Dreadfire Imp"] = {
416364,
},
["Grimoire of the Netherbound Imp"] = {
416366,
},
["Grimoire of the Felblaze Imp"] = {
416368,
},
["Smoldering Dreamheart"] = {
416560,
},
["Ashen Dreamheart"] = {
416561,
},
["Blazing Dreamheart"] = {
416562,
},
["Tormented Dreamheart"] = {
416563,
},
["Verdurous Dreamheart"] = {
416565,
},
["Intrepid Shortblade"] = {
416682,
},
["Valiant Shortblade"] = {
416683,
},
["Magebane Nexus"] = {
416684,
},
["Smoked Fireshooter"] = {
416685,
},
["Stormwatcher"] = {
416686,
},
["Sacred Guardian"] = {
416687,
},
["Ichor Slicer"] = {
416688,
},
["Skullstone Bludgeon"] = {
416689,
},
["Wanderer's Guide"] = {
416690,
},
["Refurbished Purifier"] = {
416691,
},
["Sanctified Leather Hat"] = {
416692,
},
["Place Harvest Torch"] = {
416791,
},
["Dream Attunement"] = {
416877,
426871,
426931,
426932,
426933,
},
["Fyr'alath the Dreamrender"] = {
417000,
420248,
},
["Prophetic Stonescale"] = {
417050,
417356,
},
["Rage of Fyr'alath"] = {
417131,
},
["Ancestral Clefthoof"] = {
417245,
},
["Accelerating Sandglass"] = {
417449,
},
["Slyvy"] = {
417464,
},
["Gigantic Dreamseed"] = {
425848,
},
["Ritual of the Voidmaw Felhunter"] = {
417510,
},
["Grimoire of the Xorothian Felhunter"] = {
417529,
},
["Time-Thief's Gambit"] = {
417534,
417545,
},
["Grimoire of the Antoran Felhunter"] = {
417546,
},
["Grimoire of the Voracious Felmaw"] = {
417547,
},
["Smoldering Banner of the Aspects"] = {
417591,
},
["Minute Glass"] = {
417592,
},
["Quantum Headpiece"] = {
417639,
},
["Small Dreamseed"] = {
425872,
},
["Plump Dreamseed"] = {
425871,
},
["Piecing It Together"] = {
417775,
},
["Algarian Stormrider"] = {
417888,
},
["Echoing Tyrstone"] = {
417939,
417959,
},
["Quantum Shoulders"] = {
417963,
},
["Quantum Gloves"] = {
417964,
},
["Quantum Chestpiece"] = {
417965,
},
["Quantum Legs"] = {
417966,
},
["Quantum Sword"] = {
1286293,
},
["Quantum Mace"] = {
1286292,
},
["Quantum Axe"] = {
1286291,
},
["Quantum Greatsword"] = {
1286290,
},
["Quantum Greataxe"] = {
1286289,
},
["Quantum Greathammer"] = {
1286288,
},
["Quantum Staff"] = {
1286287,
},
["Quantum Polearm"] = {
1286277,
},
["Quantum Bow"] = {
1286286,
},
["Quantum Crossbow"] = {
1286285,
},
["Quantum Firearm"] = {
1286284,
},
["Quantum Knife"] = {
1286283,
},
["Quantum Knuckles"] = {
1286282,
},
["Quantum Warglaives"] = {
417988,
1286281,
},
["Quantum Wand"] = {
1286280,
},
["Quantum Focus"] = {
1286279,
},
["Quantum Shield"] = {
1286278,
},
["Briarhorn Hatchling"] = {
418029,
},
["Gill'dan"] = {
418036,
},
["Jeepers"] = {
418038,
},
["Doomrubble"] = {
418039,
},
["Killbot 9000"] = {
418041,
},
["Obsidian Warwhelp"] = {
418045,
},
["N'Ruby"] = {
418050,
},
["Mirror of Fractured Tomorrows"] = {
418527,
},
["Pattie"] = {
418078,
},
["Tobias"] = {
418079,
},
["Kul Tiran Cannonball"] = {
418088,
},
["Plate of the Light Avenger"] = {
418179,
},
["Armaments of the Light Avenger"] = {
418181,
},
["Secrets of the Unnamed Cult"] = {
418182,
},
["Blood Onyx Blades"] = {
418183,
},
["Auspicious Arborwyrm"] = {
418286,
},
["Dreamy Dust"] = {
418336,
},
["Boffins"] = {
418357,
},
["Verdant Conduit"] = {
418410,
418579,
},
["Make Tablet"] = {
418446,
},
["Clockwork Mallet"] = {
418448,
},
["Jagged Treason"] = {
418454,
},
["Teleporting to the Vindicaar"] = {
418549,
},
["WoW's 19th Anniversary"] = {
418563,
},
["Quantum Reins"] = {
418593,
},
["Wearing Pedgi's Sunglasses"] = {
418826,
},
["Warmonger's Skullcap"] = {
418848,
},
["Warmonger's Robe"] = {
418849,
},
["Warmonger's Ripper"] = {
418850,
},
["Warmonger's Legplates"] = {
418859,
},
["Warmonger's Legguards"] = {
418860,
},
["Warmonger's Leggings"] = {
418861,
},
["Warmonger's Headcover"] = {
418866,
},
["Warmonger's Greathelm"] = {
418867,
},
["Warmonger's Chainmail"] = {
418871,
},
["Warmonger's Casque"] = {
418872,
},
["Warmonger's Breastplate"] = {
418874,
},
["Valhalas Peacekeeper"] = {
418876,
},
["Valhalas Heartstriker"] = {
418877,
},
["Utopian Tabard"] = {
418878,
},
["Upraised Headstone"] = {
418879,
},
["Unknown Horror's Arm"] = {
418880,
},
["Titanic Hourglass"] = {
418881,
},
["Titan Watcher's Shortblade"] = {
418882,
},
["Sulfur Hound's Leash"] = {
418883,
},
["Subjugator's Shield"] = {
418884,
},
["Steel-Lined Locking System"] = {
418885,
},
["Serrated Parasite"] = {
418886,
},
["Reins of the Scourgebound Vanquisher"] = {
418887,
},
["Reins of the Ravenous Black Gryphon"] = {
418888,
},
["Pauldrons of the Fire Lord"] = {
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
["Paracausal Fragment of Shalamayne"] = {
418895,
},
["Overclocked Hand Cannon"] = {
418900,
},
["Northern Ballista"] = {
418903,
},
["Jingoist's Slicer"] = {
418906,
},
["Jingoist's Robe"] = {
418907,
},
["Jingoist's Legplates"] = {
418916,
},
["Jingoist's Legguards"] = {
418917,
},
["Jingoist's Leggings"] = {
418918,
},
["Jingoist's Hood"] = {
418922,
},
["Jingoist's Headcover"] = {
418923,
},
["Jingoist's Greathelm"] = {
418924,
},
["Jingoist's Cuirass"] = {
418925,
},
["Jingoist's Casque"] = {
418929,
},
["Jingoist's Breastplate"] = {
418930,
},
["Horn of the White War Wolf"] = {
418934,
},
["Heretical Gavel"] = {
418935,
},
["Heart-Slicer"] = {
418936,
},
["Hand of Order"] = {
418937,
},
["Fel-Ridden Divider"] = {
418942,
},
["Fel-Infused Polearm"] = {
418943,
},
["Ensemble: Valhalas Ceremonial Armor"] = {
418944,
},
["Ensemble: Lifegiver's Garms"] = {
418945,
},
["Ensemble: Hauberk of Discipline"] = {
418946,
},
["Ensemble: Decorous Garments"] = {
418947,
},
["Energy Projection Regulator"] = {
418948,
},
["Energetic Power Knife"] = {
418949,
},
["Demonic Bone-Crusher"] = {
418951,
},
["Defect Retirement Tool"] = {
421659,
},
["Cursed Blade of the Scourge"] = {
418953,
},
["Consuming Claws"] = {
418954,
},
["Branded Greatmaul"] = {
418956,
},
["Bonegale Greataxe"] = {
418957,
},
["Blighted Greatbow"] = {
418958,
},
["Bronze Racer's Pennant"] = {
419002,
},
["Verdant Combatant's Jeweled Amulet"] = {
419004,
},
["Verdant Combatant's Jeweled Signet"] = {
419005,
},
["Verdant Combatant's Resilient Mask"] = {
419006,
},
["Verdant Combatant's Resilient Chestpiece"] = {
419007,
},
["Verdant Combatant's Resilient Trousers"] = {
419008,
},
["Verdant Combatant's Resilient Shoulderpads"] = {
419009,
},
["Verdant Combatant's Resilient Gloves"] = {
419010,
},
["Verdant Combatant's Resilient Boots"] = {
419011,
},
["Verdant Combatant's Resilient Wristwraps"] = {
419012,
},
["Verdant Combatant's Resilient Belt"] = {
419013,
},
["Verdant Combatant's Adamant Cowl"] = {
419014,
},
["Verdant Combatant's Adamant Chainmail"] = {
419015,
},
["Verdant Combatant's Adamant Leggings"] = {
419016,
},
["Verdant Combatant's Adamant Epaulets"] = {
419017,
},
["Verdant Combatant's Adamant Gauntlets"] = {
419018,
},
["Verdant Combatant's Adamant Treads"] = {
419019,
},
["Verdant Combatant's Adamant Cuffs"] = {
419020,
},
["Verdant Combatant's Adamant Girdle"] = {
419021,
},
["Verdant Combatant's Wildercloth Cloak"] = {
419022,
},
["Verdant Combatant's Wildercloth Tunic"] = {
419023,
},
["Verdant Combatant's Wildercloth Treads"] = {
419024,
},
["Verdant Combatant's Wildercloth Gloves"] = {
419025,
},
["Verdant Combatant's Wildercloth Hood"] = {
419026,
},
["Verdant Combatant's Wildercloth Leggings"] = {
419027,
},
["Verdant Combatant's Wildercloth Shoulderpads"] = {
419028,
},
["Verdant Combatant's Wildercloth Sash"] = {
419029,
},
["Verdant Combatant's Wildercloth Bands"] = {
419030,
},
["Verdant Combatant's Draconium Armguards"] = {
419031,
},
["Verdant Combatant's Draconium Breastplate"] = {
419032,
},
["Verdant Combatant's Draconium Gauntlets"] = {
419033,
},
["Verdant Combatant's Draconium Greaves"] = {
419034,
},
["Verdant Combatant's Draconium Helm"] = {
419035,
},
["Verdant Combatant's Draconium Pauldrons"] = {
419036,
},
["Verdant Combatant's Draconium Sabatons"] = {
419037,
},
["Verdant Combatant's Draconium Waistguard"] = {
419038,
},
["Verdant Combatant's Medallion"] = {
419039,
},
["Verdant Combatant's Insignia of Alacrity"] = {
419040,
},
["Verdant Combatant's Emblem"] = {
419041,
},
["Verdant Combatant's Cloth Goggles"] = {
419042,
},
["Verdant Combatant's Leather Goggles"] = {
419043,
},
["Verdant Combatant's Mail Goggles"] = {
419044,
},
["Verdant Combatant's Plate Goggles"] = {
419045,
},
["Create Spark of Dreams"] = {
419168,
},
["Silks of the Unnamed Cult"] = {
419178,
},
["Blood Onyx Uniform"] = {
419220,
},
["High Scholar's Arcana"] = {
419249,
},
["Warchief's Rend"] = {
419261,
},
["Lion's Light"] = {
419267,
},
["Chronostasis"] = {
419271,
},
["Timestrike"] = {
419290,
},
["Gorehowl, Might of the Warchief"] = {
419341,
},
["Eve's Ghastly Rider"] = {
419345,
},
["Dreamtender's Charm"] = {
419368,
420740,
},
["Infinite Domain"] = {
419421,
},
["Fyrn"] = {
419467,
},
["Purifying Tangle"] = {
419528,
},
["Consume Infinitea [DNT]"] = {
419543,
},
["Melly's Metronographer+++"] = {
419549,
},
["Ginormous Grrloc"] = {
419567,
},
["Stalwart Band"] = {
419734,
},
["Theurgist's Seal"] = {
419739,
},
["Lil' Frostwing"] = {
419773,
},
["[DNT] Slime Glob Looted Event"] = {
419776,
},
["[DNT] On Looted Send Event"] = {
419813,
419816,
},
["Ensemble: Infinite Acolyte's Regalia"] = {
419820,
},
["Kindled Bonfire"] = {
419822,
},
["Fragrances of the Spores"] = {
420046,
},
["Medal of Conquest"] = {
471864,
},
["Flicker Blossom"] = {
420085,
},
["Azure Worldchiller"] = {
420097,
},
["[DNT] Secrets - Toast - Found Clue"] = {
420213,
},
["[DNT] Secret Complete"] = {
420215,
},
["Mirror of Humility"] = {
420343,
},
["Ashamane's Vestment of Rebirth"] = {
420359,
},
["Ashamane's Blessings of Rebirth"] = {
420361,
},
["Webbed Saronite Exoskeleton"] = {
420362,
},
["Webbed Saronite Weaponry"] = {
420365,
},
["Nathreza Blasphemer's Flames"] = {
420366,
},
["Nathreza Blasphemer's Glaives"] = {
420367,
},
["Possessed Watcher Guise"] = {
420368,
},
["Possessed Watcher Arsenal"] = {
420369,
},
["Jewels of the Alluring Call"] = {
420370,
},
["Instruments of the Alluring Call"] = {
420371,
},
["Savage Champion's Trophies"] = {
420372,
},
["Savage Champion's Aggression"] = {
420373,
},
["Deepdweller's Earthen Hearthstone"] = {
420418,
},
["Battle Magister's Regalia"] = {
420520,
},
["Battle Magister's Enchantment"] = {
420521,
},
["Druidic Totem"] = {
420578,
},
["Scales of the Silver Hoarder"] = {
420596,
},
["Treasure of the Silver Hoarder"] = {
420597,
},
["Hornstrider Warrior's Camouflage"] = {
420598,
},
["Hornstrider Warrior's Preference"] = {
420599,
},
["Imminence of Krag'wa's Executor"] = {
420600,
},
["Tools of Krag'wa's Executor"] = {
420601,
},
["Set Eadward's Notes"] = {
420649,
},
["[DNT]  Prologue Skip Prompt"] = {
420655,
},
["Squally"] = {
420759,
},
["Filling the Bucket"] = {
421030,
},
["Traditionalist's Kaldorei Blades"] = {
421070,
},
["Summon Titan Disc"] = {
421085,
},
["Medivh's Hearthstone"] = {
421147,
},
["Plotting the Course"] = {
421225,
},
["Tyr's Titan Key"] = {
421255,
},
["[DNT] 10.2.0 Mount Unlock - Q2 - Ash's Book Read"] = {
421426,
},
["Lil' Maggz"] = {
421516,
},
["Brewhahat"] = {
421645,
},
["Ensemble: Kaldorei Protector's Adornment"] = {
421666,
},
["Sandbox Storm Gryphon"] = {
421692,
},
["Arsenal: Cosmic Weapons Cache"] = {
421823,
},
["Enchanted Watering Can"] = {
421843,
},
["Titan Focusing Crystal"] = {
421889,
},
["Titan Block Key"] = {
421891,
},
["Titan Energy Cube"] = {
421892,
},
["Large Titan Capacitor"] = {
421894,
},
["Gift of Ursine Vengeance"] = {
421990,
},
["Sneakily Placing Hat"] = {
422008,
},
["Teleportal Initiator"] = {
422059,
},
["Sugarfree Firewater Sorbet"] = {
422075,
},
["Smoldering Seedling"] = {
422081,
422083,
},
["Belor'relos, the Suncaller"] = {
422141,
},
["Solar Maelstrom"] = {
422146,
},
["Hearthstone of the Flame"] = {
422284,
},
["Bandolier of Twisted Blades"] = {
422297,
},
["Embed Blade"] = {
422303,
},
["Erden's Guidance"] = {
422326,
},
["Lydiara's Guidance"] = {
422327,
},
["Shalasar's Guidance"] = {
422328,
},
["Ensemble: Forsaken Champion's Attire"] = {
422437,
},
["Branch of the Tormented Ancient"] = {
422440,
},
["Roots of the Tormented Ancient"] = {
422441,
},
["Cataclysmic Signet Brand"] = {
422479,
},
["Verdant Armoredon"] = {
422486,
},
["Ensemble: Chromatically Calibrated Holo-Gogs"] = {
422554,
},
["Ensemble: Chromatically Calibrated Bio-Optic Killshades"] = {
422556,
},
["Ensemble: Chromatically Calibrated Retinal Armor"] = {
422557,
},
["Ensemble: Chromatically Calibrated Cranial Cannons"] = {
422579,
},
["Ensemble: Chromatically Calibrated Ectoplasmic Specs"] = {
422580,
},
["Tainted Rageheart"] = {
422652,
},
["Ensemble: Stormrider's Attire"] = {
422666,
},
["Ensemble: Thundering Stormrider's Attire"] = {
422722,
},
["Combine Elemental Remains"] = {
422739,
},
["Druid Feral 10.2 Class Set 2pc"] = {
422747,
},
["Druid Feral 10.2 Class Set 4pc"] = {
422748,
},
["Shadowflame Rage"] = {
422750,
},
["Healthy Mushroom"] = {
422840,
},
["Mastery Mushroom"] = {
422842,
},
["Hasty  Mushroom"] = {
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
["Pip's Emerald Friendship Badge"] = {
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
["Evoker Devastation 10.2 Class Set 2pc"] = {
422870,
},
["Evoker Devastation 10.2 Class Set 4pc"] = {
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
431168,
},
["Hunter Marksmanship 10.2 Class Set 4pc"] = {
431172,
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
["Nymue's Unraveling Spindle"] = {
422953,
422956,
},
["Frozenheart's Wrath - 1 [DNT]"] = {
422973,
},
["Ashes of the Embersoul"] = {
423021,
},
["Ensemble: Raiment of Amirdrassil"] = {
423067,
},
["Shimmering Crystal"] = {
423074,
},
["Augury of the Primal Flame"] = {
423124,
},
["Dispersion Crystal Looted"] = {
423404,
},
["Orb Restored"] = {
423408,
},
["Blossom of Amirdrassil"] = {
423418,
},
["Faint Whispers of Dreaming"] = {
423532,
},
["Tangible Whispers of Dreaming"] = {
423537,
},
["Unstable Water Walking Potion"] = {
423637,
},
["Festive Pepe"] = {
423674,
},
["Half-remembered Dreamsurge"] = {
423721,
},
["Surge Catcher"] = {
423764,
},
["Knowledge of Timeways"] = {
423860,
471543,
1229052,
1258529,
},
["Friendsurge Defenders"] = {
423865,
},
["Blossoming Dreamstag"] = {
423871,
},
["Suntouched Dreamstag"] = {
423873,
},
["Summon Spring's Keeper"] = {
423875,
},
["Summon Winter's Stand"] = {
423876,
},
["Rekindled Dreamstag"] = {
423877,
},
["Mark of Q'onzu"] = {
423878,
},
["Spring's Keeper"] = {
423880,
},
["Lunar Dreamstag"] = {
423891,
},
["Winter's Stand"] = {
423902,
},
["Dancing Dream Blossoms"] = {
423905,
},
["Moragh's Favorite Rock"] = {
423920,
},
["Ori's Verdant Feather"] = {
423921,
},
["Fang of the Frenzied Nightclaw"] = {
423925,
},
["Rune of the Umbramane"] = {
423926,
},
["Pinch of Dream Magic"] = {
423927,
},
["Share Tattered Dreamleaf"] = {
423947,
},
["Shadowbound"] = {
423972,
},
["Runebound Firelord"] = {
424009,
},
["Chilling Celebration Banner"] = {
424022,
},
["Symbiotic Glowspore Grip"] = {
424024,
429135,
},
["Ageless Dreamseed"] = {
424029,
},
["String of Delicacies"] = {
424051,
},
["Somnowl's Shroud"] = {
424056,
},
["Fystia's Fiery Kris"] = {
424073,
},
["Mimiron's Jumpjets"] = {
424082,
},
["Jumpjet Fusion"] = {
424084,
},
["Ensemble: Temporal Burdens"] = {
424097,
},
["Root of Fire"] = {
424105,
},
["Spear of the Wilds"] = {
424213,
},
["Apply Fruit Juice"] = {
424219,
},
["Set Keystone Map: Throne of the Tides"] = {
424249,
},
["Henri's Warm Coat"] = {
424297,
},
["Hungering Shadowflame"] = {
424320,
},
["Fate Weaver"] = {
443568,
1240695,
},
["Unbound Order"] = {
424385,
},
["Thorncaller Claw"] = {
424406,
425177,
},
["Shadow Dusk Dreamsaber"] = {
424474,
},
["Winter Night Dreamsaber"] = {
424476,
},
["Evening Sun Dreamsaber"] = {
424479,
},
["Morning Flourish Dreamsaber"] = {
424482,
},
["Anu'relos, Flame's Guidance"] = {
424484,
},
["Paladin Retribution 10.2 Class Set 2pc"] = {
424513,
},
["Vicious Moonbeast"] = {
424534,
424535,
},
["Draconic Gladiator's Drake"] = {
424539,
},
["Sky-Captain's Formal Attire"] = {
424542,
},
["Sky-Captain's Masquerade Attire"] = {
424544,
},
["Paladin Retribution 10.2 Class Set 4pc"] = {
424572,
},
["Brown-Furred Spiky Bakar"] = {
424601,
},
["Taivan"] = {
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
["Tethercoil Binding"] = {
424845,
},
["Dream Eater"] = {
424846,
},
["Restored Dreamleaf"] = {
425023,
},
["Q'onzu's Faerie Feather"] = {
425126,
},
["Return Resolved Element"] = {
425135,
},
["Awakened Stability"] = {
425248,
},
["Contract: Dream Wardens"] = {
425263,
425305,
425306,
425308,
},
["Flourishing Whimsydrake"] = {
425338,
},
["Bon-Bomb!"] = {
425347,
},
["O.D.I.E.'s Remote Control"] = {
425399,
428367,
430206,
430227,
},
["Verdant Gladiator's Slitherdrake"] = {
425416,
},
["Sergeant Quackers"] = {
425454,
},
["Fast Growing Seed"] = {
425503,
},
["Nurturing Presence"] = {
425579,
},
["Dream Wardens Insignia"] = {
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
["Bon-Bombs Away!"] = {
425641,
},
["Nature's Cradle"] = {
425693,
},
["Light Bottle"] = {
425813,
},
["Incandescent Essence"] = {
425838,
426327,
},
["[DND] Summon Magical Monument"] = {
425839,
},
["Breath of the Dream"] = {
425847,
},
["Vantus Rune: Amirdrassil, the Dream's Hope"] = {
425914,
425915,
425916,
425954,
},
["Winding Slitherdrake: Hairy Chin"] = {
425958,
},
["Grotto Netherwing Drake: Spiked Jaw"] = {
425959,
},
["Grotto Netherwing Drake: Chin Tendrils"] = {
425961,
},
["Verdant Legend's Pennant"] = {
425994,
},
["Echoed Ephemera Empowerment"] = {
425996,
},
["Reverie"] = {
426037,
},
["Blueloo"] = {
426060,
},
["Mark of the Slumbering Somnowl"] = {
426075,
},
["[DNT] Ping Ducks"] = {
426120,
436279,
},
["Set Keystone Map: Dawn of the Infinite: Galakrond's Fall"] = {
426122,
},
["Set Keystone Map: Dawn of the Infinite: Murozond's Rise"] = {
426123,
},
["Dreamborne Scarab"] = {
426137,
},
["Dreamhoof"] = {
426148,
},
["Ivy"] = {
426156,
},
["Memorie"] = {
426168,
},
["Create Somnowl Feather Strand"] = {
426169,
},
["Create Mark of the Slumbering Somnowl"] = {
426172,
},
["Napps"] = {
426187,
},
["Snoozles"] = {
426193,
},
["Chi-Ji, the Red Crane"] = {
437072,
437108,
},
["Smolderon's Delusions of Grandeur"] = {
426288,
},
["Kal'andu"] = {
426319,
},
["Feather of Friends"] = {
426328,
},
["Flourishing Dream Helm"] = {
426332,
426386,
},
["Mark of the Umbramane"] = {
426335,
},
["Seedle"] = {
426343,
},
["Mark of the Keen-Eyed Dreamsaber"] = {
426354,
},
["Dustite"] = {
426355,
},
["Somnolet"] = {
426357,
},
["Attica's Cave Torch"] = {
443037,
},
["Festive Socks"] = {
426377,
},
["Mark of the Evergreen Dreamsaber"] = {
426426,
},
["Verdant Tether"] = {
426434,
426552,
},
["Mark of the Sable Dreamtalon"] = {
426439,
},
["[DNT] Conversation Trigger"] = {
426440,
428754,
428755,
428756,
1227057,
},
["Mark of the Dreamtalon Matriarch"] = {
426455,
},
["Mark of the Thriving Dreamtalon"] = {
426457,
},
["Scale of the Prismatic Whiskerfish"] = {
426459,
},
["Mark of the Verdant Bristlebruin"] = {
426460,
},
["Pollenfused Bristlebruin Fur Sample"] = {
426462,
},
["Mark of the Loamy Umbraclaw"] = {
426465,
},
["Mark of the Snowy Umbraclaw"] = {
426473,
},
["Mark of the Lush Dreamstag"] = {
426475,
},
["Mark of the Auric Dreamstag"] = {
426476,
427956,
},
["Mark of the Smoldering Dreamstag"] = {
426477,
},
["Feather of the Blazing Somnowl"] = {
426478,
},
["Mark of the Hibernating Runebear"] = {
426483,
},
["Moon-Blessed Claw"] = {
426485,
},
["Snoots"] = {
426539,
},
["Elmer"] = {
426540,
},
["Spruce"] = {
426544,
},
["Juniper"] = {
426545,
},
["Spare Hologem"] = {
426620,
},
["[DNT] Flower Kill Credit"] = {
426646,
},
["Owl Post"] = {
426679,
},
["Dream Warden Emblem"] = {
426729,
427475,
428818,
428836,
428839,
428890,
428980,
},
["Borrowed Camera"] = {
426767,
},
["Coiled Serpent Idol"] = {
426827,
},
["Gleaming Satchel of Drake's Dreaming Crests"] = {
426882,
},
["Shimmering Clutch of Wyrm's Dreaming Crests"] = {
426937,
},
["Viridescent Bouquet of Aspect's Dreaming Crests"] = {
426939,
},
["Springtide Dreamtalon"] = {
426955,
},
["Satchel of Drake's Dreaming Crests"] = {
426966,
},
["Ochre Dreamtalon"] = {
427041,
},
["Snowfluff Dreamtalon"] = {
427043,
},
["Roska's Wind Totem"] = {
427046,
},
["Opportunist"] = {
427054,
},
["Ankh of Reincarnation"] = {
427064,
443858,
},
["Fyr'alath's Embrace"] = {
427075,
},
["Snorr"] = {
427104,
},
["Dreambinder, Loom of the Great Cycle"] = {
427110,
},
["Web of Dreams"] = {
427113,
},
["Xena, the Whimsical Whiskerfish"] = {
427125,
},
["Ensemble: Elegant Green Dragon Outerwear"] = {
427129,
},
["Moonfish Essence"] = {
427130,
},
["Sunfish Essence"] = {
427134,
},
["Channel Light"] = {
1252131,
},
["Algari Alchemist Stone"] = {
427185,
432421,
},
["Delugen"] = {
427222,
},
["Talont"] = {
427224,
},
["Stargrazer"] = {
427226,
},
["Roska's Earth Totem"] = {
427228,
},
["Cruel Dreamcarver"] = {
427265,
},
["Ouroboreal Necklet"] = {
427267,
},
["Improvised Leafbed"] = {
427288,
},
["Mitzy"] = {
427289,
},
["Combine the Vials"] = {
427813,
},
["Ensemble: Scarlet Zealot's Trappings"] = {
427383,
},
["Pouch of Whelpling's Dreaming Crests"] = {
427431,
},
["Adaptive Cooling Salve"] = {
427434,
},
["Crimson Glimmerfur"] = {
427435,
},
["Clutch of Wyrm's Dreaming Crests"] = {
427476,
},
["Mammyth"] = {
427546,
},
["Imagiwing"] = {
427549,
},
["Roska's Fire Totem"] = {
427611,
428525,
},
["Alara'shinu"] = {
427676,
},
["Lil' Wrathion"] = {
427682,
},
["Salatrancer"] = {
427724,
},
["Looted Keepsake"] = {
427731,
},
["Heartseeker Mana Ray"] = {
427777,
},
["Eyes For You Only"] = {
427779,
},
["Summon Date Simulation Modulator"] = {
427782,
},
["Coalesced Moonlight"] = {
427844,
},
["Looted Helm"] = {
427849,
},
["Moonberry's Many Mischief Makers"] = {
427939,
},
["Charm of Kevo ya Siti"] = {
427968,
},
["Sentry Flare"] = {
427993,
},
["Jeweled Copper Scarab"] = {
428005,
},
["Incognitro, the Indecipherable Felcycle"] = {
428013,
},
["Thread of Power"] = {
428022,
443201,
443211,
443221,
452596,
452604,
452612,
452620,
},
["Mark of the Boreal Dreamtalon"] = {
428045,
},
["Mark of the Auroral Dreamtalon"] = {
428050,
},
["Golden Regal Scarab"] = {
428060,
},
["Jeweled Sapphire Scarab"] = {
428062,
},
["Jeweled Jade Scarab"] = {
428065,
},
["Hateforged Blazecycle"] = {
428067,
},
["Voidfire Deathcycle"] = {
428068,
},
["Ensemble: Burden of Unrelenting Justice"] = {
428081,
},
["Ensemble: Wastewander Tracker's Kit"] = {
428119,
},
["[DNT] Bomb Credit"] = {
428127,
},
["Omni Storm"] = {
428181,
},
["Ensemble: Drakebreaker's Plate Armor"] = {
428218,
},
["Ensemble: Scalewarden's Plate Armor"] = {
428222,
},
["Ensemble: Drakebreaker's Mail Armor"] = {
428234,
},
["Ensemble: Scalewarden's Mail Armor"] = {
428236,
},
["Ensemble: Drakebreaker's Leather Armor"] = {
428240,
},
["Ensemble: Scalewarden's Leather Armor"] = {
428246,
},
["Ensemble: Drakebreaker's Cloth Armor"] = {
428247,
},
["Ensemble: Scalewarden's Cloth Armor"] = {
428248,
},
["[DNT] Big Relax Kill Credit"] = {
428251,
},
["Arsenal: Drakebreaker's Club"] = {
428260,
},
["Arsenal: Drakebreaker's Spiked Hammer"] = {
428262,
},
["Arsenal: Drakebreaker's Knife"] = {
428264,
},
["Arsenal: Drakebreaker's Warglaive"] = {
428265,
},
["Arsenal: Drakebreaker's Axe"] = {
428270,
},
["Arsenal: Drakebreaker's Shield"] = {
428272,
},
["Arsenal: Drakebreaker's Polearm"] = {
428274,
},
["Arsenal: Drakebreaker's Greatsword"] = {
428275,
},
["Arsenal: Drakebreaker's Stave"] = {
428277,
},
["Arsenal: Drakebreaker's Offhand"] = {
428286,
},
["Arsenal: Drakebreaker's Wand"] = {
428287,
},
["Arsenal: Drakebreaker's Gun"] = {
428289,
},
["Arsenal: Scalewarden's Gun"] = {
428301,
},
["Arsenal: Scalewarden's Wand"] = {
428302,
},
["Arsenal: Scalewarden's Offhand"] = {
428305,
},
["Arsenal: Scalewarden's Stave"] = {
428306,
},
["Arsenal: Scalewarden's Greatsword"] = {
428308,
},
["Arsenal: Scalewarden's Polearm"] = {
428311,
},
["Arsenal: Scalewarden's Shield"] = {
428313,
},
["Arsenal: Scalewarden's Axe"] = {
428315,
},
["Arsenal: Scalewarden's Warglaive"] = {
428318,
},
["Arsenal: Scalewarden's Dagger"] = {
428319,
},
["Arsenal: Scalewarden's Mace"] = {
428321,
},
["Arsenal: Scalewarden's Club"] = {
428322,
},
["Arsenal: Scalewarden's Shortsword"] = {
428323,
},
["Looted Candle"] = {
428379,
453791,
},
["Timerunner's Bandage"] = {
428448,
},
["Arsenal: Stormrider's Stormhammers"] = {
428460,
},
["Rose of Romance"] = {
428495,
},
["Feather of the Smoke Red Moon"] = {
428622,
},
["Revealing the Omens"] = {
428667,
},
["Arsenal: Whispering Temple Blades"] = {
428681,
},
["Lob Slumberfruit"] = {
428702,
},
["Ensemble: Heritage of the Draenei"] = {
428734,
},
["Cinder of Companionship"] = {
428736,
},
["Divine Prayer Beads"] = {
428768,
},
["Scarab's Shell"] = {
428788,
},
["Gigantifier"] = {
428791,
},
["Knick of Time"] = {
428803,
},
["Rose of Friendship"] = {
428817,
},
["Rose of Purity"] = {
428826,
},
["Rose of Joy"] = {
428827,
},
["Grounding"] = {
428854,
443957,
},
["Rose of Independence"] = {
428830,
},
["Rose of Dreams Fulfilled"] = {
428831,
},
["Rose of Tragedy"] = {
428832,
},
["Rune of Shadowbinding"] = {
429136,
},
["Concentrated Sophic Vellum"] = {
429137,
},
["Glyph of the Lunar Chameleon"] = {
429149,
},
["The Lunar Chameleon"] = {
429141,
},
["[DNT] Normal Loot"] = {
429702,
},
["Sunstrider's Flourish"] = {
429214,
436465,
},
["Alacritous Spores"] = {
429225,
},
["Tinkmaster's Shield"] = {
429230,
436466,
},
["Coagulated Genesaur Blood"] = {
429244,
},
["Aqueous Dowsing"] = {
429257,
},
["Xeri'tac's Defense"] = {
429267,
},
["Arcanist's Edge"] = {
429270,
436459,
},
["Ancient Protection"] = {
429271,
},
["Dreaming Banner of the Aspects"] = {
429364,
},
["Victory Fire"] = {
429410,
436467,
},
["Teele"] = {
429423,
},
["Ensemble: Heritage of the Darkspear"] = {
429468,
},
["Squash Hook"] = {
429561,
},
["Looted Shoes"] = {
429656,
},
["Create Spark of Awakening"] = {
429921,
},
["Draconic Combatant's Jeweled Amulet"] = {
430055,
},
["Draconic Combatant's Jeweled Signet"] = {
430056,
},
["Draconic Combatant's Resilient Mask"] = {
430057,
},
["Draconic Combatant's Resilient Chestpiece"] = {
430058,
},
["Draconic Combatant's Resilient Trousers"] = {
430059,
},
["Draconic Combatant's Resilient Shoulderpads"] = {
430060,
},
["Draconic Combatant's Resilient Gloves"] = {
430061,
},
["Draconic Combatant's Resilient Boots"] = {
430062,
},
["Draconic Combatant's Resilient Wristwraps"] = {
430063,
},
["Draconic Combatant's Resilient Belt"] = {
430064,
},
["Draconic Combatant's Adamant Cowl"] = {
430065,
},
["Draconic Combatant's Adamant Chainmail"] = {
430066,
},
["Draconic Combatant's Adamant Leggings"] = {
430067,
},
["Draconic Combatant's Adamant Epaulets"] = {
430068,
},
["Draconic Combatant's Adamant Gauntlets"] = {
430069,
},
["Draconic Combatant's Adamant Treads"] = {
430070,
},
["Draconic Combatant's Adamant Cuffs"] = {
430071,
},
["Draconic Combatant's Adamant Girdle"] = {
430072,
},
["Draconic Combatant's Wildercloth Cloak"] = {
430073,
},
["Draconic Combatant's Wildercloth Tunic"] = {
430074,
},
["Draconic Combatant's Wildercloth Treads"] = {
430075,
},
["Draconic Combatant's Wildercloth Gloves"] = {
430076,
},
["Draconic Combatant's Wildercloth Hood"] = {
430077,
},
["Draconic Combatant's Wildercloth Leggings"] = {
430078,
},
["Draconic Combatant's Wildercloth Shoulderpads"] = {
430079,
},
["Draconic Combatant's Wildercloth Sash"] = {
430080,
},
["Draconic Combatant's Wildercloth Bands"] = {
430081,
},
["Draconic Combatant's Draconium Armguards"] = {
430082,
},
["Draconic Combatant's Draconium Breastplate"] = {
430083,
},
["Draconic Combatant's Draconium Gauntlets"] = {
430084,
},
["Draconic Combatant's Draconium Greaves"] = {
430085,
},
["Draconic Combatant's Draconium Helm"] = {
430086,
},
["Draconic Combatant's Draconium Pauldrons"] = {
430087,
},
["Draconic Combatant's Draconium Sabatons"] = {
430088,
},
["Draconic Combatant's Draconium Waistguard"] = {
430089,
},
["Draconic Combatant's Medallion"] = {
430090,
},
["Draconic Combatant's Insignia of Alacrity"] = {
430091,
},
["Draconic Combatant's Emblem"] = {
430092,
},
["Draconic Combatant's Cloth Goggles"] = {
430093,
},
["Draconic Combatant's Leather Goggles"] = {
430094,
},
["Draconic Combatant's Mail Goggles"] = {
430095,
},
["Draconic Combatant's Plate Goggles"] = {
430096,
},
["Witherbark's Branch"] = {
430142,
},
["Create Elemental Silt"] = {
430164,
},
["Looted Kit"] = {
430190,
},
["Gilnean Prowler"] = {
430225,
},
["Memories of Gilneas"] = {
430265,
},
["Delve choice"] = {
430308,
},
["Repair Instructions"] = {
430351,
},
["Exquisite Love Boat"] = {
430488,
},
["Draconic Legend's Pennant"] = {
430508,
},
["Show the Light"] = {
430551,
},
["Algari Healing Potion"] = {
431416,
},
["Algari Mana Potion"] = {
431418,
},
["Cavedweller's Delight"] = {
431419,
},
["Slumbering Soul Serum"] = {
431422,
},
["Draught of Shocking Revelations"] = {
431432,
},
["Grotesque Vial"] = {
460074,
},
["Potion of Unwavering Focus"] = {
431914,
},
["Frontline Potion"] = {
431925,
},
["Tempered Potion"] = {
431932,
},
["Potion of the Reborn Cheetah"] = {
431941,
},
["Flask of Tempered Aggression"] = {
431971,
},
["Flask of Tempered Swiftness"] = {
431972,
},
["Flask of Tempered Versatility"] = {
431973,
},
["Flask of Tempered Mastery"] = {
431974,
},
["Flask of Alchemical Chaos"] = {
432021,
},
["Vicious Flask of Classical Spirits"] = {
430607,
432403,
},
["Vicious Flask of Honor"] = {
430608,
432430,
},
["Vicious Flask of the Wrecking Ball"] = {
430611,
432452,
},
["Flask of Saving Graces"] = {
432473,
},
["Phial of Concentrated Ingenuity"] = {
432306,
},
["Phial of Truesight"] = {
432265,
},
["Phial of Enhanced Ambidexterity"] = {
432304,
},
["Phial of Bountiful Seasons"] = {
432286,
},
["Abyss Caller Horn"] = {
430760,
},
["Auebry's Farshooter"] = {
460610,
},
["Exgi's Gizmo"] = {
430801,
},
["Summon Game Table"] = {
430884,
},
["Throw Glass Pupil"] = {
430921,
},
["Create Item and Kill Credit [DNT]"] = {
431009,
},
["Ceiling Sweeper"] = {
431013,
},
["Play Wild Card"] = {
431019,
},
["Throw Pink Brightbursts"] = {
431058,
},
["[DNT] Starter Pirate Gear - Health Poition"] = {
431140,
},
["[DNT] Kill Credit - Orders"] = {
431153,
},
["Draconic Commendation"] = {
431284,
},
["Ensemble: Dreadlord's Shadowsbane Regalia"] = {
431325,
},
["Ensemble: Dreadlord's Venombane Regalia"] = {
431326,
},
["Ensemble: Love Witch's Attire"] = {
431329,
},
["Ensemble: Sky Witch's Attire"] = {
431330,
},
["Ensemble: Twilight Witch's Attire"] = {
431331,
},
["Fur-endship Fox"] = {
431357,
},
["Soaring Sky Fox"] = {
431359,
},
["Twilight Sky Prowler"] = {
431360,
},
["Treading Lightly"] = {
431424,
},
["Lynx Leash"] = {
431465,
},
["Mana Sphere"] = {
431501,
432730,
432737,
432744,
},
["Looted Jar"] = {
431553,
},
["Endless Possibility"] = {
431709,
},
["Cloak of Infinite Potential"] = {
431760,
},
["Clutch of Wyrm's Awakened Crests"] = {
431789,
},
["Yawning Basket of Aspect's Awakened Crests"] = {
431857,
},
["Restless Satchel of Drake's Awakened Crests"] = {
431859,
},
["Lively Clutch of Wyrm's Awakened Crests"] = {
431867,
},
["[DNT] Item Purchase Check"] = {
431869,
},
["[DNT] Starter Pirate Gear - Consumable"] = {
431882,
},
["Delicate Silk Parasol"] = {
431949,
},
["Compass Rose"] = {
431992,
},
["Delicate Jade Parasol"] = {
431994,
},
["Delicate Crimson Parasol"] = {
431998,
},
["Delicate Ebony Parasol"] = {
432001,
},
["Arsenal: Quel'Serrar Skyborn Blades"] = {
432347,
},
["Skip to Last Scenario Step"] = {
432350,
},
["Incendiary Terror"] = {
432438,
433360,
},
["Noble Flying Carpet"] = {
432455,
},
["Combining Key Halves"] = {
432471,
},
["Sarge"] = {
432486,
},
["Searing Axe"] = {
432490,
432752,
432754,
432756,
},
["Duck Disguise"] = {
432494,
436280,
},
["Vicious Flask of Manifested Fury"] = {
432497,
},
["Explosive Caltrops"] = {
432541,
432759,
432762,
432764,
},
["Fade to Shadow"] = {
432547,
432765,
432766,
432767,
},
["Majestic Azure Peafowl"] = {
432558,
},
["Brilliant Sunburst Peafowl"] = {
432562,
},
["Starry Twilight Peafowl"] = {
432564,
},
["Faeform"] = {
432594,
432768,
432769,
432770,
},
["Clayscale Hornstrider"] = {
432610,
},
["Frozen Wellspring"] = {
432775,
},
["Nelle"] = {
432844,
},
["Prepare Algari Flask Cauldron"] = {
432877,
432878,
432879,
},
["Buggsy"] = {
432888,
},
["Grimoire of the Ancient Observer"] = {
432954,
},
["Something Amiss"] = {
433648,
},
["Grimoire of the Vile Tyrant"] = {
433076,
},
["Grimoire of the Bloodrage Tyrant"] = {
433077,
},
["Breaking Down"] = {
433080,
},
["Grimoire of the Felbrute Tyrant"] = {
433081,
},
["Grimoire of the Netherwalk Tyrant"] = {
433083,
},
["Lovely Duckling"] = {
433085,
},
["Beetriz"] = {
433098,
},
["Putrid"] = {
433649,
},
["Looted Ore"] = {
433179,
},
["Hearthstone Card: Scarlet Crusader"] = {
433197,
},
["Hearthstone Card: Shadow Word: Ruin"] = {
433202,
},
["Savage Blue Battle Turtle"] = {
433281,
},
["Prepare Algari Potion Cauldron"] = {
433292,
433293,
433294,
},
["Hearthstone Card: Chillwind Yeti"] = {
433298,
},
["Hearthstone Card: Alley Cat"] = {
433299,
},
["Hearthstone Card: Grove Tender"] = {
433300,
},
["Hearthstone Card: Abomination"] = {
433302,
},
["Hearthstone Card: Arcane Golem"] = {
433303,
},
["Hearthstone Card: Ancient of Lore"] = {
433304,
},
["Hearthstone Card: Hogger"] = {
433305,
},
["Hearthstone Card: Baron Geddon"] = {
433306,
},
["Hearthstone Card: Blessing of Kings"] = {
433307,
},
["Hearthstone Card: Arcane Missiles"] = {
433309,
},
["Hearthstone Card: Arcane Explosion"] = {
433310,
},
["Hearthstone Card: Arcane Shot"] = {
433311,
},
["Hearthstone Card: Pyroblast"] = {
433312,
},
["Hearthstone Card: Blizzard"] = {
433313,
},
["Hearthstone Card: Righteousness"] = {
433314,
},
["Hearthstone Card: Preparation"] = {
433315,
},
["Hearthstone Card: Charged Devilsaur"] = {
433316,
},
["Hearthstone Card: Jive, Insect"] = {
433317,
},
["Ensemble: Spring Reveler's Lavender Collection"] = {
433352,
},
["Grimoire of the Blasted Observer"] = {
433451,
},
["Grimoire of the Zealous Observer"] = {
433452,
},
["Grimoire of the Mana-Gorged Observer"] = {
433456,
},
["Grimoire of the Dire Observer"] = {
433467,
},
["Grimoire of the Plagued Observer"] = {
433468,
},
["Grimoire of the Whispering Observer"] = {
433469,
},
["Decor Item Test"] = {
433476,
},
["Looted Torch"] = {
433500,
436338,
440810,
},
["Grimoire of the Xorothian Darkglare"] = {
433532,
},
["Grimoire of the Eredathian Darkglare"] = {
433533,
},
["Grimoire of the Abyssal Darkglare"] = {
433534,
},
["Grimoire of the Riftsmolder Darkglare"] = {
433535,
},
["Hearthstone Card: Cairne Bloodhoof"] = {
433543,
},
["Crystallization"] = {
453250,
},
["Splashed!"] = {
433651,
},
["Thread of Critical Strike"] = {
433609,
443197,
443207,
443216,
452599,
452607,
452615,
463469,
},
["Thread of Haste"] = {
433610,
443195,
443205,
443214,
452593,
452601,
452609,
452617,
},
["Thread of Leech"] = {
433611,
443194,
443204,
443213,
452594,
452602,
452610,
452618,
},
["Thread of Mastery"] = {
433612,
443193,
443202,
443212,
452595,
452603,
452611,
452619,
},
["Thread of Speed"] = {
433613,
443200,
443210,
443220,
452623,
452624,
452625,
452626,
},
["Thread of Stamina"] = {
433614,
443199,
443209,
443218,
452597,
452605,
452613,
452621,
},
["Thread of Versatility"] = {
433615,
443198,
443208,
443217,
452598,
452606,
452614,
452622,
},
["Ensemble: Spring Reveler's Lavender Apparel"] = {
433644,
},
["Roska's Water Totem"] = {
433676,
},
["Gnomish Gravity Launcher"] = {
433793,
},
["Satchel of Drake's Awakened Crests"] = {
433790,
},
["Reese"] = {
433791,
},
["Pouch of Whelpling's Awakened Crests"] = {
433800,
},
["Hap'he"] = {
433802,
},
["TEMP [DNT]"] = {
1217174,
},
["Ensemble: Dark Ranger General's Kit"] = {
433822,
},
["[DNT] Get Thread"] = {
433916,
},
["A Tiny Dragon Goblet"] = {
433944,
},
["Applying Poultice"] = {
433951,
434045,
},
["A Tiny Explorer's Hat"] = {
433972,
},
["A Tiny Ear Warmer"] = {
433975,
},
["Hearthstone Card: Hand of Protection"] = {
434088,
},
["Bottled Time"] = {
434134,
},
["Parrot Snacks"] = {
434146,
},
["Work Orders"] = {
434156,
},
["Ancient Drakonid Candy"] = {
434173,
},
["Strange Snowman"] = {
434228,
},
["Infinite Armoredon"] = {
434462,
},
["Vicious Dreamtalon"] = {
434470,
434477,
},
["Solid Amber"] = {
434536,
},
["Steel Traps"] = {
434598,
434679,
434681,
434684,
},
["Anti-Fungal Fire Bomb"] = {
434736,
},
["TBD Earthen DPS Trinket effect"] = {
434764,
},
["Hoplet"] = {
434792,
},
["Star Bomb"] = {
434880,
435030,
435032,
435034,
},
["Test Item A"] = {
434886,
434891,
},
["Test Item B"] = {
434887,
434893,
},
["Debugger Hat"] = {
434916,
},
["[DNT] Hold"] = {
474099,
},
["Vial of Essential Oil"] = {
435035,
435055,
},
["Golden Discus"] = {
435044,
},
["Mogu Hazeblazer"] = {
435082,
},
["Sky Surfer"] = {
435084,
},
["Dashing Windsteed"] = {
435103,
},
["Forest Windsteed"] = {
435107,
},
["Daystorm Windsteed"] = {
435108,
},
["Feathered Windsurfer"] = {
435109,
},
["Guardian Quilen"] = {
435115,
},
["Marble Quilen"] = {
435118,
},
["Gilded Riding Crane"] = {
435123,
},
["Luxurious Riding Crane"] = {
435124,
},
["Tropical Riding Crane"] = {
435125,
},
["Silver Riding Crane"] = {
435126,
},
["Rose Riding Crane"] = {
435127,
},
["Pale Riding Crane"] = {
435128,
},
["Snowy Riding Goat"] = {
435131,
},
["Little Red Riding Goat"] = {
435133,
},
["Bloody Skyscreamer"] = {
435145,
},
["Night Pterrorwing"] = {
435146,
},
["Jade Pterrordax"] = {
435147,
},
["Cobalt Juggernaut"] = {
435149,
},
["Fel Iron Juggernaut"] = {
435150,
},
["Purple Shado-Pan Riding Tiger"] = {
435153,
},
["Riverwalker Mushan"] = {
435160,
},
["Palehide Mushan Beast"] = {
435161,
},
["Crystallized Light"] = {
435228,
},
["Insightful Blasphemite"] = {
435230,
},
["Unleash Freywind"] = {
435273,
435773,
},
["Rime Arrow"] = {
435276,
435288,
435290,
435295,
},
["Ensemble: Gleaming Burden of Unrelenting Justice"] = {
435299,
},
["Ensemble: Moonlit Burden of Unrelenting Justice"] = {
435300,
},
["Culminating Blasphemite"] = {
435318,
},
["Elusive Blasphemite"] = {
435319,
},
["Enduring Bloodstone"] = {
435320,
},
["Cognitive Bloodstone"] = {
435321,
},
["Determined Bloodstone"] = {
435322,
},
["Sifted Cave Sand"] = {
435329,
},
["Ominous Energy Crystal"] = {
435330,
},
["Elemental Focusing Lens"] = {
435331,
461177,
},
["Prismatic Null Stone"] = {
435332,
435992,
},
["Captured Starlight"] = {
435333,
460521,
},
["Magnificent Jeweler's Setting"] = {
435334,
438737,
},
["Plant Khaz Algar Seed"] = {
435343,
},
["Extravagant Loupes"] = {
435372,
},
["Enchanter's Crystal"] = {
435374,
},
["Forger's Font Inspector"] = {
435376,
},
["Novelist's Specs"] = {
435378,
},
["Binding of Binding"] = {
435382,
},
["Fractured Gemstone Locket"] = {
435383,
},
["Algari Competitor's Signet"] = {
435386,
},
["Algari Competitor's Amulet"] = {
435387,
},
["Remembrance Stone"] = {
435389,
435792,
},
["Beautification Iris"] = {
435391,
435608,
},
["Cubic Blasphemia"] = {
435392,
},
["Everburning Lantern"] = {
435473,
},
["Abyssal Trap"] = {
435475,
440771,
},
["Fungal Friend Flute"] = {
435479,
},
["Silken Chain Weaver"] = {
435482,
},
["Serum of Unconstrained Pleasure"] = {
438592,
},
["Concoction: Kiss of Death"] = {
435493,
},
["Shadow-Binding Ritual Knife"] = {
435502,
},
["Ensemble: 5.0 - CLOTH_DUNGEONCLOTH_C_06 - Original"] = {
435574,
},
["Ensemble: 5.0 - CLOTH_DUNGEONCLOTH_C_06 - Purple"] = {
435575,
},
["Ensemble: 5.0 - CLOTH_DUNGEONCLOTH_C_06 - Red"] = {
435576,
},
["Ensemble: 5.0 - CLOTH_PANDA_B_01 - Blue"] = {
435577,
},
["Ensemble: 5.0 - CLOTH_PANDA_B_01 - Green"] = {
435578,
},
["Ensemble: 5.0 - CLOTH_PANDA_B_01 - Red"] = {
435580,
},
["Ensemble: 5.0 - CLOTH_PANDA_B_02 - Blue"] = {
435581,
},
["Ensemble: 5.0 - CLOTH_PANDA_B_02 - Original"] = {
435582,
},
["Ensemble: 5.0 - CLOTH_PANDA_B_02 - White"] = {
435587,
},
["Ensemble: 5.0 - CLOTH_RAIDMAGE_L_01 - Green"] = {
435589,
},
["Ensemble: 5.0 - CLOTH_RAIDMAGE_L_01 - Purple"] = {
435590,
},
["Ensemble: 5.0 - CLOTH_RAIDMAGE_L_01 - Red"] = {
435591,
},
["Ensemble: 5.0 - CLOTH_RAIDMAGE_M_01 - Blue"] = {
435592,
},
["Ensemble: 5.0 - CLOTH_RAIDMAGE_M_01 - Green"] = {
435593,
},
["Ensemble: 5.0 - CLOTH_RAIDMAGE_M_01 - Red"] = {
435594,
},
["Ensemble: 5.0 - CLOTH_RAIDMAGE_N_01 - Blue"] = {
435595,
},
["Ensemble: 5.0 - CLOTH_RAIDMAGE_N_01 - Original"] = {
435596,
},
["Ensemble: 5.0 - CLOTH_RAIDMAGE_N_01 - Purple"] = {
435597,
},
["Ensemble: 5.0 - CLOTH_RAIDPRIEST_L_01 - Green"] = {
435598,
},
["Ensemble: 5.0 - CLOTH_RAIDPRIEST_L_01 - Red"] = {
435599,
},
["Ensemble: 5.0 - CLOTH_RAIDPRIEST_L_01 - Tan"] = {
435600,
},
["Ensemble: 5.0 - CLOTH_RAIDPRIEST_M_01 - Blue"] = {
435601,
},
["Ensemble: 5.0 - CLOTH_RAIDPRIEST_M_01 - Dark"] = {
435602,
},
["Ensemble: 5.0 - CLOTH_RAIDPRIEST_M_01 - Original"] = {
435603,
},
["Ensemble: 5.0 - CLOTH_RAIDPRIEST_N_01 - Discipline"] = {
435604,
},
["Ensemble: 5.0 - CLOTH_RAIDPRIEST_N_01 - Shadow"] = {
435605,
},
["Ensemble: 5.0 - CLOTH_RAIDPRIEST_N_01 - Holy"] = {
435606,
},
["Ensemble: 5.0 - CLOTH_RAIDWARLOCK_L_01 - Green"] = {
435612,
},
["Ensemble: 5.0 - CLOTH_RAIDWARLOCK_L_01 - Purple"] = {
435613,
},
["Ensemble: 5.0 - CLOTH_RAIDWARLOCK_L_01 - Red"] = {
435614,
},
["Ensemble: 5.0 - CLOTH_RAIDWARLOCK_M_01 - Brown"] = {
435616,
},
["Ensemble: 5.0 - CLOTH_RAIDWARLOCK_M_01 - Purple"] = {
435617,
},
["Ensemble: 5.0 - CLOTH_RAIDWARLOCK_M_01 - Grey"] = {
435618,
},
["Ensemble: 5.0 - CLOTH_RAIDWARLOCK_N_01 - Gold"] = {
435619,
},
["Ensemble: 5.0 - CLOTH_RAIDWARLOCK_N_01 - Red"] = {
435621,
},
["Ensemble: 5.0 - CLOTH_RAIDWARLOCK_N_01 - Blue"] = {
435623,
},
["Ensemble: 5.0 - CLOTH_REPUTATION_C_01 - Black"] = {
435624,
},
["Ensemble: 5.0 - CLOTH_REPUTATION_C_01 - Blue"] = {
435625,
},
["Ensemble: 5.0 - CLOTH_REPUTATION_C_01 - Yellow"] = {
435626,
},
["Ensemble: 5.0 - CLOTH_SHADOWPAN_A_01 - Dark"] = {
435627,
},
["Ensemble: 5.0 - CLOTH_SHADOWPAN_A_01 - Original"] = {
435628,
},
["Ensemble: 5.0 - LEATHER_DUNGEONLEATHER_C_06 - Black"] = {
435629,
},
["Ensemble: 5.0 - LEATHER_DUNGEONLEATHER_C_06 - Original"] = {
435630,
},
["Ensemble: 5.0 - LEATHER_DUNGEONLEATHER_C_06 - Red"] = {
435631,
},
["Ensemble: 5.0 - LEATHER_DUNGEONLEATHER_C_06 - Yellow"] = {
435632,
},
["Ensemble: 5.0 - LEATHER_PANDA_B_01 - Dark"] = {
435634,
},
["Ensemble: 5.0 - LEATHER_PANDA_B_01 - Light"] = {
435635,
},
["Ensemble: 5.0 - LEATHER_PANDA_B_01 - Original"] = {
435636,
},
["Ensemble: 5.0 - LEATHER_PANDA_B_01 - Red"] = {
435637,
},
["Ensemble: 5.0 - LEATHER_PANDA_B_02 - Black"] = {
435641,
},
["Ensemble: 5.0 - LEATHER_PANDA_B_02 - Brown"] = {
435642,
},
["Ensemble: 5.0 - LEATHER_PANDA_B_02 - Crimson"] = {
435643,
},
["Ensemble: 5.0 - LEATHER_PANDA_B_02 - Indigo"] = {
435644,
},
["Ensemble: 5.0 - LEATHER_PANPROG_B_01 - Blue (No Head / Shoulder)"] = {
435645,
},
["Ensemble: 5.0 - LEATHER_PANPROG_B_01 - Red (No Head / Shoulder)"] = {
435646,
},
["Ensemble: 5.0 - LEATHER_PANPROG_B_01 - White (No Head / Shoulder)"] = {
435647,
},
["Ensemble: 5.0 - LEATHER_REPUTATION_C_01 - Blue"] = {
435648,
},
["Ensemble: 5.0 - LEATHER_REPUTATION_C_01 - Brown"] = {
435650,
},
["Ensemble: 5.0 - LEATHER_REPUTATION_C_01 - Red"] = {
435652,
},
["Ensemble: 5.0 - LEATHER_RAIDDRUID_L_01 - Aqua"] = {
435653,
},
["Ensemble: 5.0 - LEATHER_RAIDDRUID_L_01 - Yellow"] = {
435654,
},
["Ensemble: 5.0 - LEATHER_RAIDDRUID_L_01 - Red"] = {
435656,
},
["Ensemble: 5.0 - LEATHER_RAIDDRUID_M_01 - Green"] = {
435658,
},
["Ensemble: 5.0 - LEATHER_RAIDDRUID_M_01 - Red"] = {
435659,
},
["Ensemble: 5.0 - LEATHER_RAIDDRUID_M_01 - Blue"] = {
435660,
},
["Ensemble: 5.0 - LEATHER_RAIDDRUID_N_01 - Dark"] = {
435662,
},
["Ensemble: 5.0 - LEATHER_RAIDDRUID_N_01 - Original"] = {
435663,
},
["Ensemble: 5.0 - LEATHER_RAIDDRUID_N_01 - Light"] = {
435664,
},
["Ensemble: 5.0 - LEATHER_RAIDMONK_L_01 - White"] = {
435665,
},
["Ensemble: 5.0 - LEATHER_RAIDMONK_L_01 - Brown"] = {
435666,
},
["Ensemble: 5.0 - LEATHER_RAIDMONK_L_01 - Black"] = {
435667,
},
["Ensemble: 5.0 - LEATHER_RAIDMONK_M_01 - Yellow"] = {
435668,
},
["Ensemble: 5.0 - LEATHER_RAIDMONK_M_01 - Black"] = {
435669,
},
["Ensemble: 5.0 - LEATHER_RAIDMONK_M_01 - Red"] = {
435670,
},
["Ensemble: 5.0 - LEATHER_RAIDMONK_N_01 - Blue"] = {
435671,
},
["Ensemble: 5.0 - LEATHER_RAIDMONK_N_01 - Original"] = {
435672,
},
["Ensemble: 5.0 - LEATHER_RAIDMONK_N_01 - Red"] = {
435673,
},
["Ensemble: 5.0 - LEATHER_RAIDROGUE_L_01 - Blue"] = {
435674,
},
["Ensemble: 5.0 - LEATHER_RAIDROGUE_L_01 - Black"] = {
435675,
},
["Ensemble: 5.0 - LEATHER_RAIDROGUE_L_01 - White"] = {
435676,
},
["Ensemble: 5.0 - LEATHER_RAIDROGUE_M_01 - Original"] = {
435677,
},
["Ensemble: 5.0 - LEATHER_RAIDROGUE_M_01 - Shadow"] = {
435678,
},
["Ensemble: 5.0 - LEATHER_RAIDROGUE_M_01 - White"] = {
435679,
},
["Ensemble: 5.0 - LEATHER_RAIDROGUE_N_01 - Green"] = {
435680,
},
["Ensemble: 5.0 - LEATHER_RAIDROGUE_N_01 - Blue"] = {
435681,
},
["Ensemble: 5.0 - LEATHER_RAIDROGUE_N_01 - Red"] = {
435682,
},
["Ensemble: 5.0 - MAIL_DUNGEONMAIL_C_06 - Black"] = {
435683,
},
["Ensemble: 5.0 - MAIL_DUNGEONMAIL_C_06 - Gold"] = {
435684,
},
["Ensemble: 5.0 - MAIL_DUNGEONMAIL_C_06 - Jade"] = {
435685,
},
["Ensemble: 5.0 - MAIL_KORKRONSHAMAN_D_01 - Cool"] = {
435686,
},
["Ensemble: 5.0 - MAIL_KORKRONSHAMAN_D_01 - Warm"] = {
435687,
},
["Ensemble: 5.0 - MAIL_KORKRONSHAMAN_D_01 - Yellow"] = {
435688,
},
["Ensemble: 5.0 - MAIL_PANDA_B_01 - Black"] = {
435689,
},
["Ensemble: 5.0 - MAIL_PANDA_B_01 - Gold"] = {
435690,
},
["Ensemble: 5.0 - MAIL_PANDA_B_01 - Green"] = {
435691,
},
["Ensemble: 5.0 - MAIL_PANDA_B_01 - White"] = {
435692,
},
["Ensemble: 5.0 - MAIL_PANDA_B_02 - Blue"] = {
435693,
},
["Ensemble: 5.0 - MAIL_PANDA_B_02 - Purple"] = {
435694,
},
["Ensemble: 5.0 - MAIL_PANDA_B_02 - Red"] = {
435695,
},
["Ensemble: 5.0 - MAIL_PANPROG_B_01 - Green (No Head / Shoulder)"] = {
435696,
},
["Ensemble: 5.0 - MAIL_PANPROG_B_01 - Red (No Head / Shoulder)"] = {
435697,
},
["Ensemble: 5.0 - MAIL_PANPROG_B_01 - Yellow (No Head / Shoulder)"] = {
435698,
},
["Ensemble: 5.0 - MAIL_REPUTATION_C_01 - Blue"] = {
435699,
},
["Ensemble: 5.0 - MAIL_REPUTATION_C_01 - Brown"] = {
435700,
},
["Ensemble: 5.0 - MAIL_REPUTATION_C_01 - Red"] = {
435701,
},
["Ensemble: 5.0 - MAIL_REPUTATION_C_01 - Yellow"] = {
435702,
},
["Ensemble: 5.0 - MAIL_RAIDHUNTER_L_01 - Original"] = {
435703,
},
["Ensemble: 5.0 - MAIL_RAIDHUNTER_L_01 - Black"] = {
435704,
},
["Ensemble: 5.0 - MAIL_RAIDHUNTER_L_01 - Red"] = {
435705,
},
["Ensemble: 5.0 - MAIL_RAIDHUNTER_M_01 - Red"] = {
435706,
},
["Ensemble: 5.0 - MAIL_RAIDHUNTER_M_01 - Green"] = {
435707,
},
["Ensemble: 5.0 - MAIL_RAIDHUNTER_M_01 - Blue"] = {
435708,
},
["Ensemble: 5.0 - MAIL_RAIDHUNTER_N_01 - Grey"] = {
435709,
},
["Ensemble: 5.0 - MAIL_RAIDHUNTER_N_01 - Black"] = {
435710,
},
["Ensemble: 5.0 - MAIL_RAIDHUNTER_N_01 - Red"] = {
435711,
},
["Ensemble: 5.0 - MAIL_RAIDSHAMAN_L_01 - Green"] = {
435712,
},
["Ensemble: 5.0 - MAIL_RAIDSHAMAN_L_01 - Black"] = {
435713,
},
["Ensemble: 5.0 - MAIL_RAIDSHAMAN_L_01 - Red"] = {
435714,
},
["Ensemble: 5.0 - MAIL_RAIDSHAMAN_M_01 - Red"] = {
435715,
},
["Ensemble: 5.0 - MAIL_RAIDSHAMAN_M_01 - Black"] = {
435717,
},
["Ensemble: 5.0 - MAIL_RAIDSHAMAN_M_01 - Bronze"] = {
435719,
},
["Ensemble: 5.0 - MAIL_RAIDSHAMAN_N_01 - Green"] = {
435720,
},
["Ensemble: 5.0 - MAIL_RAIDSHAMAN_N_01 - Blue"] = {
435721,
},
["Ensemble: 5.0 - MAIL_RAIDSHAMAN_N_01 - Orange"] = {
435722,
},
["Ensemble: 5.0 - PLATE_DUNGEONPLATE_C_07 - Dark"] = {
435723,
},
["Ensemble: 5.0 - PLATE_DUNGEONPLATE_C_07 - Light"] = {
435724,
},
["Ensemble: 5.0 - PLATE_DUNGEONPLATE_C_07 - Original"] = {
435725,
},
["Ensemble: 5.0 - PLATE_PANDA_B_01 - Blue"] = {
435726,
},
["Ensemble: 5.0 - PLATE_PANDA_B_01 - Gold"] = {
435727,
},
["Ensemble: 5.0 - PLATE_PANDA_B_01 - Silver"] = {
435728,
},
["Ensemble: 5.0 - PLATE_PANDA_B_02 - Green"] = {
435730,
},
["Ensemble: 5.0 - PLATE_PANDA_B_02 - Purple"] = {
435732,
},
["Ensemble: 5.0 - PLATE_PANDA_B_02 - Red"] = {
435734,
},
["Ensemble: 5.0 - PLATE_PANDA_B_02 - Yellow"] = {
435735,
},
["Ensemble: 5.0 - PLATE_REPUTATION_C_01 - Black"] = {
435736,
},
["Ensemble: 5.0 - PLATE_REPUTATION_C_01 - Blue"] = {
435739,
},
["Ensemble: 5.0 - PLATE_REPUTATION_C_01 - Green"] = {
435740,
},
["Ensemble: 5.0 - PLATE_REPUTATION_C_01 - Red"] = {
435741,
},
["Ensemble: 5.0 - ROBE_PANDA_A_02 - Brown"] = {
435743,
},
["Ensemble: 5.0 - ROBE_PANDA_A_02 - Green"] = {
435744,
},
["Ensemble: 5.0 - ROBE_PANDA_A_02 - Red"] = {
435745,
},
["Ensemble: 5.0 - ROBE_PANDA_A_02 - Yellow"] = {
435746,
},
["Ensemble: 5.0 - ROBE_PANPROG_B_01 - Blue"] = {
435747,
},
["Ensemble: 5.0 - ROBE_PANPROG_B_01 - Green"] = {
435748,
},
["Ensemble: 5.0 - ROBE_PANPROG_B_01 - White"] = {
435749,
},
["Ensemble: 5.0 - PLATE_RAIDDEATHKNIGHT_L_01 - Blue"] = {
435750,
},
["Ensemble: 5.0 - PLATE_RAIDDEATHKNIGHT_L_01 - Original"] = {
435751,
},
["Ensemble: 5.0 - PLATE_RAIDDEATHKNIGHT_L_01 - Red"] = {
435752,
},
["Ensemble: 5.0 - PLATE_RAIDDEATHKNIGHT_M_01 - Green"] = {
435753,
},
["Ensemble: 5.0 - PLATE_RAIDDEATHKNIGHT_M_01 - Red"] = {
435754,
},
["Ensemble: 5.0 - PLATE_RAIDDEATHKNIGHT_M_01 - Blue"] = {
435755,
},
["Ensemble: 5.0 - PLATE_RAIDDEATHKNIGHT_N_01 - Green"] = {
435756,
},
["Ensemble: 5.0 - PLATE_RAIDDEATHKNIGHT_N_01 - Blue"] = {
435759,
},
["Ensemble: 5.0 - PLATE_RAIDDEATHKNIGHT_N_01 - Red"] = {
435760,
},
["Ensemble: 5.0 - PLATE_RAIDPALADIN_L_01 - Red"] = {
435766,
},
["Ensemble: 5.0 - PLATE_RAIDPALADIN_L_01 - Black"] = {
435767,
},
["Ensemble: 5.0 - PLATE_RAIDPALADIN_L_01 - White"] = {
435768,
},
["Ensemble: 5.0 - PLATE_RAIDPALADIN_M_01 - White"] = {
435769,
},
["Ensemble: 5.0 - PLATE_RAIDPALADIN_M_01 - Gold"] = {
435770,
},
["Ensemble: 5.0 - PLATE_RAIDPALADIN_M_01 - Silver"] = {
435771,
},
["Ensemble: 5.0 - PLATE_RAIDPALADIN_N_01 - Blue"] = {
435772,
},
["Ensemble: 5.0 - PLATE_RAIDPALADIN_N_01 - Original"] = {
435774,
},
["Ensemble: 5.0 - PLATE_RAIDPALADIN_N_01 - Dark"] = {
435775,
},
["Ensemble: 5.0 - PLATE_RAIDWARRIOR_L_01 - Gold"] = {
435776,
},
["Ensemble: 5.0 - PLATE_RAIDWARRIOR_L_01 - Black"] = {
435777,
},
["Ensemble: 5.0 - PLATE_RAIDWARRIOR_L_01 - Red"] = {
435778,
},
["Ensemble: 5.0 - PLATE_RAIDWARRIOR_L_01 - Silver"] = {
435779,
},
["Ensemble: 5.0 - PLATE_RAIDWARRIOR_M_01 - Gold"] = {
435780,
},
["Ensemble: 5.0 - PLATE_RAIDWARRIOR_M_01 - Silver"] = {
435781,
},
["Ensemble: 5.0 - PLATE_RAIDWARRIOR_M_01 - Dark"] = {
435782,
},
["Ensemble: 5.0 - PLATE_RAIDWARRIOR_N_01 - Purple"] = {
435783,
},
["Ensemble: 5.0 - PLATE_RAIDWARRIOR_N_01 - Red"] = {
435784,
},
["Ensemble: 5.0 - PLATE_RAIDWARRIOR_N_01 - Brown"] = {
435785,
},
["Coffee-scented Candle"] = {
435882,
},
["[DNT] Purchase Buckle"] = {
436007,
},
["Hunter's Chains"] = {
436031,
436211,
436229,
436240,
},
["Bind Binding of Binding"] = {
436085,
},
["Binding's Boon"] = {
436132,
},
["Dirt-Cracker Pick"] = {
436133,
},
["Vial of Aggression Pheromone"] = {
436176,
},
["Toxic Smackerel"] = {
436254,
436308,
436310,
436312,
},
["Combine Gems"] = {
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
["Memory of Vengeance"] = {
436583,
436585,
},
["Goblin Glue Rockets"] = {
436603,
},
["The Ambush"] = {
436626,
},
["Test Item C"] = {
436651,
},
["Spiderling Lure"] = {
436717,
},
["Fractured Gemstones"] = {
436869,
},
["Play Convo [DNT]"] = {
468254,
},
["Lifestorm"] = {
437014,
437016,
},
["[DNT] Portal to the Windward Isle"] = {
437035,
},
["Shadowblind Grouper"] = {
437097,
},
["Keg Leg's Cannonade"] = {
437110,
},
["Polly Roger"] = {
437162,
},
["Chicken Coup"] = {
437263,
},
["Morphing Elements"] = {
437495,
438489,
},
["Glamrok"] = {
437601,
},
["Hallowfall Signal Flare"] = {
437628,
},
["Duck Disguiser"] = {
437726,
},
["Looted Explosives"] = {
437759,
},
["Battle Chest"] = {
437770,
},
["Unlock Black Duck Disguise"] = {
437903,
},
["Unlock Brown Duck Disguise"] = {
437910,
},
["Unlock Mallard Duck Disguise"] = {
437911,
},
["Unlock Pink Duck Disguise"] = {
437967,
},
["Unlock White Duck Disguise"] = {
437970,
},
["Unlock Yellow Duck Disguise"] = {
437974,
},
["A Tiny Plumed Tricorne"] = {
438055,
},
["Scent Grenade"] = {
438274,
},
["Health Brew"] = {
438407,
},
["Swarthy Warning Sign"] = {
438546,
},
["Timerunner's Grip"] = {
438570,
},
["Draenic Hologem"] = {
438606,
},
["Stormproof Sloop"] = {
438619,
},
["Ensemble: Gladiator's Ragged Armor"] = {
438746,
},
["Ensemble: Gladiator's Battered Armor"] = {
438747,
},
["Horn of Declaration"] = {
438753,
},
["Pokee"] = {
438775,
},
["[DNT] Push Socket Gem Tutorial"] = {
438882,
},
["[DNT] Socket Gem Tutorial Credit"] = {
438884,
},
["Algari Competitor's Cloth Leggings"] = {
438889,
},
["Algari Competitor's Cloth Shoulderpads"] = {
438890,
},
["Algari Competitor's Cloth Treads"] = {
438891,
},
["Algari Competitor's Cloth Bands"] = {
438892,
},
["Algari Competitor's Cloth Hood"] = {
438893,
},
["Algari Competitor's Cloth Gloves"] = {
438894,
},
["Algari Competitor's Cloth Tunic"] = {
438895,
},
["Algari Competitor's Cloth Sash"] = {
438896,
},
["Algari Competitor's Cloth Cloak"] = {
438897,
},
["Algari Competitor's Leather Boots"] = {
438898,
},
["Algari Competitor's Leather Chestpiece"] = {
438899,
},
["Algari Competitor's Leather Mask"] = {
438900,
},
["Algari Competitor's Leather Shoulderpads"] = {
438901,
},
["Algari Competitor's Leather Belt"] = {
438902,
},
["Algari Competitor's Leather Trousers"] = {
438903,
},
["Algari Competitor's Leather Gloves"] = {
438904,
},
["Algari Competitor's Leather Wristwraps"] = {
438905,
},
["Algari Competitor's Chain Treads"] = {
438906,
},
["Algari Competitor's Chain Chainmail"] = {
438907,
},
["Algari Competitor's Chain Cowl"] = {
438908,
},
["Algari Competitor's Chain Epaulets"] = {
438909,
},
["Algari Competitor's Chain Girdle"] = {
438910,
},
["Algari Competitor's Chain Leggings"] = {
438911,
},
["Algari Competitor's Chain Gauntlets"] = {
438912,
},
["Algari Competitor's Chain Cuffs"] = {
438913,
},
["Algari Competitor's Plate Breastplate"] = {
438914,
},
["Algari Competitor's Plate Sabatons"] = {
438915,
},
["Algari Competitor's Plate Gauntlets"] = {
438916,
},
["Algari Competitor's Plate Helm"] = {
438917,
},
["Algari Competitor's Plate Greaves"] = {
438918,
},
["Algari Competitor's Plate Pauldrons"] = {
438919,
},
["Algari Competitor's Plate Waistguard"] = {
438920,
},
["Algari Competitor's Plate Armguards"] = {
438921,
},
["Algari Competitor's Cloth Goggles"] = {
438922,
},
["Algari Competitor's Leather Goggles"] = {
438923,
},
["Algari Competitor's Mail Goggles"] = {
438924,
},
["Algari Competitor's Plate Goggles"] = {
438925,
},
["Algari Competitor's Cloth Bracers"] = {
438926,
},
["Algari Competitor's Leather Bracers"] = {
438927,
},
["Algari Competitor's Mail Bracers"] = {
438928,
},
["Algari Competitor's Plate Bracers"] = {
438929,
},
["[DNT] Push Scrapping Tutorial"] = {
438978,
},
["Kill Credit: Improved Poultice Acquired [DNT]"] = {
439011,
},
["Awakening Stone Wing"] = {
439058,
},
["Awakening Ruby Wing"] = {
439060,
},
["Rally Forces"] = {
439137,
},
["Voyaging Wilderling"] = {
439138,
},
["Fleeting Hourglass"] = {
439228,
},
["Quickened Bronzestone"] = {
439229,
},
["Decelerating Chronograph"] = {
439230,
},
["Ephemeral Hypersphere"] = {
439231,
},
["Synchronous Timestrand"] = {
439232,
},
["Dauntless Courage"] = {
439413,
},
["Devouring Residue"] = {
450905,
},
["Voracious Residue"] = {
450903,
},
["Famished Residue"] = {
450904,
},
["Sentry Flare Launcher"] = {
439572,
},
["Ensemble: Fearless Buccaneer's Slops"] = {
439634,
},
["Black Blood Candle"] = {
439819,
},
["Looted Squash A"] = {
439833,
441446,
},
["Looted Squash B"] = {
439839,
},
["Looted Squash C"] = {
439844,
},
["Looted An Old Boot"] = {
439855,
},
["Summon Two-Headed Cave Borer"] = {
439898,
},
["Summon Fathom"] = {
439994,
},
["Fantastic Engine"] = {
440003,
},
["Dusty Hair Brush"] = {
440009,
},
["Large Satchel of Drake's Dreaming Crests"] = {
440088,
},
["Large Pouch of Whelpling's Awakened Crests"] = {
440103,
},
["An Old Boot"] = {
440230,
},
["Wheelbarrow"] = {
440244,
},
["Broom"] = {
440245,
},
["Timeless Scroll of Intellect"] = {
440354,
},
["Timeless Scroll of Fortitude"] = {
440355,
},
["Timeless Scroll of the Wild"] = {
440361,
},
["Timeless Scroll of Battle Shout"] = {
440364,
},
["Zovaal's Soul Eater"] = {
440444,
},
["Scale of Awakening"] = {
440537,
440572,
},
["Complete Tracking Quest"] = {
440654,
},
["Combine Null Stone"] = {
440698,
},
["Collected Bandages"] = {
440729,
},
["Thread of Experience"] = {
440831,
443196,
443206,
443215,
452592,
452600,
452608,
452616,
},
["Kindness of Chi-Ji"] = {
440839,
},
["Timeless Scroll of Chaos"] = {
440851,
},
["Timeless Scroll of Mystic Power"] = {
440852,
},
["Prayer of Purged Despair"] = {
440853,
},
["Prayer of Purged Doubt"] = {
440854,
},
["Prayer of Purged Fear"] = {
440855,
},
["Put Me in the Water"] = {
440905,
},
["Ensemble: Plate of the Holy Avenger"] = {
440944,
},
["Ensemble: Silks of the Abyssal Cult"] = {
440946,
},
["Ensemble: Igneous Onyx Uniform"] = {
440947,
},
["Ensemble: Ela'lothen's Vestment of Rebirth"] = {
440948,
},
["Ensemble: Aldrachi Blasphemer's Flames"] = {
440949,
},
["Ensemble: Shado-Pan Watcher Guise"] = {
440950,
},
["Ensemble: Jewels of Temptation's Call"] = {
440952,
},
["Ensemble: Fanatical Champion's Trophies"] = {
440953,
},
["Ensemble: Webbed Soulforged Exoskeleton"] = {
440954,
},
["Ensemble: Sin'dorei Magister's Regalia"] = {
440955,
},
["Ensemble: Scales of the Gold Hoarder"] = {
440956,
},
["Ensemble: Dreadsquall Hunter's Camouflage"] = {
440957,
},
["Ensemble: Imminence of Krag'wa's Disciple"] = {
440958,
},
["Arsenal: Armaments of the Holy Avenger"] = {
440959,
},
["Arsenal: Secrets of the Abyssal Cult"] = {
440961,
},
["Arsenal: Igneous Onyx Blades"] = {
440962,
},
["Arsenal: Blessings of Rebirth"] = {
440963,
},
["Arsenal: Aldrachi Blasphemer's Glaives"] = {
440964,
},
["Arsenal: Shado-Pan Watcher Arsenal"] = {
440965,
},
["Arsenal: Instruments of Temptation's Call"] = {
440966,
},
["Arsenal: Fanatical Champion's Aggression"] = {
440967,
},
["Arsenal: Webbed Soulforged Weaponry"] = {
440968,
},
["Arsenal: Sin'dorei Magister's Enchantment"] = {
440969,
},
["Arsenal: Treasure of the Gold Hoarder"] = {
440970,
},
["Arsenal: Dreadsquall Hunter's Preference"] = {
440971,
},
["Arsenal: Tools of Krag'wa's Disciple"] = {
440973,
},
["Offensive: Rime Arrow"] = {
440983,
},
["Nerubian Pheromones"] = {
441023,
},
["Looted Bottle"] = {
441031,
},
["Timeless Drums"] = {
441076,
},
["Timerunner's Vial"] = {
441079,
},
["Timerunner's Draught of Power"] = {
441108,
},
["Timerunner's Draught of Health"] = {
441109,
},
["Drake Treat"] = {
441117,
1225965,
},
["Bees?"] = {
441148,
},
["Nostwin's Voucher"] = {
441154,
1225967,
},
["Scroll of Summoning"] = {
441169,
},
["Righteous Frenzy"] = {
441198,
441199,
},
["Holy Martyr"] = {
441209,
441210,
},
["Repair Kit"] = {
441251,
},
["Inscribe Pickaxe"] = {
441296,
},
["Remembered Golden Gryphon"] = {
441324,
},
["Remembered Wind Rider"] = {
441325,
},
["Delicious Egg"] = {
441330,
},
["Order of Night Propaganda"] = {
441366,
},
["Arachnophobia Mode"] = {
441437,
},
["Tasty Mussel"] = {
441443,
},
["Sack of Spices"] = {
441444,
},
["Blessed Weapon Grip"] = {
443743,
},
["Writhing Armor Banding"] = {
443902,
},
["Web Pull"] = {
450901,
},
["Remy Controller"] = {
441563,
},
["Remembered Riverpaw"] = {
441643,
},
["Pheromone Grenade"] = {
441663,
},
["Stillstone Frog Trap"] = {
441756,
},
["Amber Pterrordax"] = {
441794,
},
["Hard Hat"] = {
441807,
},
["Colorful Beach Chair"] = {
441839,
},
["Moulding"] = {
444278,
},
["Eye of Awakening"] = {
441871,
},
["Sparkbug Jar"] = {
442106,
},
["Offensive: Earthbreaker"] = {
441970,
},
["Offensive: Fire Whirl"] = {
441971,
},
["Offensive: Holy Shield"] = {
441972,
},
["Offensive: Mana Sphere"] = {
441973,
},
["Offensive: Searing Axe"] = {
441974,
},
["Offensive: Slicing Winds"] = {
441975,
},
["Offensive: Star Bomb"] = {
441976,
},
["Offensive: Toxic Smackerel"] = {
441978,
},
["Utility: Explosive Caltrops"] = {
441979,
},
["Utility: Fade to Shadow"] = {
441980,
},
["Utility: Faeform"] = {
441982,
},
["Utility: Hunter's Chains"] = {
441983,
},
["Utility: Quaking Leap"] = {
441984,
},
["Utility: Repel"] = {
441985,
},
["Utility: Snowdrift"] = {
441986,
},
["Utility: Steel Traps"] = {
441995,
},
["Utility: Windstorm"] = {
441996,
},
["Item: Bottled Time"] = {
442057,
},
["Item: Barrel Roll"] = {
442070,
},
["Item: Chicken Coup"] = {
442071,
},
["Item: Gnomish Gravity Launcher"] = {
442072,
},
["Item: Goblin Glue Rockets"] = {
442073,
},
["Item: Keg Leg's Cannonade"] = {
442074,
},
["Item: Mechano-Hog"] = {
442075,
},
["Item: Parrot Snacks"] = {
442076,
},
["Item: Rigged Chest"] = {
442080,
},
["Item: Smoke Bomb"] = {
442081,
},
["Item: Stormproof Sloop"] = {
442082,
},
["Item: Strange Snowman"] = {
442083,
},
["Item: The Ambush"] = {
442085,
},
["Looted Shard"] = {
442093,
},
["Glowing Shard"] = {
442136,
},
["Elemental Extraction"] = {
442171,
},
["Befouler's Syringe"] = {
442205,
},
["Reactive Webbing"] = {
442208,
},
["Draconic Banner of the Aspects"] = {
442240,
},
["Remembered Construct"] = {
442327,
},
["Remembered Spawn"] = {
442337,
},
["Stonevault Mechsuit"] = {
442358,
},
["Lightning Bulwark"] = {
442371,
442404,
442407,
442411,
},
["Draconic Tome of Awakening"] = {
442401,
},
["Utility: Lightning Bulwark"] = {
442413,
},
["Wildfire Wick"] = {
442429,
},
["Storm Archon"] = {
442445,
442816,
442819,
442840,
442862,
},
["Box of Puntables"] = {
442444,
},
["Prying"] = {
442490,
},
["Specular Rainbowfish Lure"] = {
451523,
},
["Quiet River Bass Lure"] = {
451525,
},
["Dornish Pike Lure"] = {
451526,
},
["Arathor Hammerfish Lure"] = {
451527,
},
["Roaring Anglerseeker Lure"] = {
451528,
},
["Elusive Creature Lure"] = {
442680,
},
["Beast Lure Scent"] = {
442807,
},
["Supreme Beast Lure"] = {
460482,
},
["Vengeful Fire Spirit"] = {
442701,
},
["Ensemble: Cardinal Educator's Knowledge"] = {
442753,
},
["Ensemble: Lilac Educator's Knowledge"] = {
442754,
},
["Ensemble: Leafy Educator's Knowledge"] = {
442755,
},
["Ensemble: Cobalt Educator's Knowledge"] = {
442756,
},
["Ensemble: Midnight Educator's Knowledge"] = {
442757,
},
["Ensemble: Sandy Quotidian Wear"] = {
442758,
},
["Ensemble: Maroon Quotidian Wear"] = {
442759,
},
["Ensemble: Earthy Quotidian Wear"] = {
442760,
},
["Ensemble: Umber Quotidian Wear"] = {
442761,
},
["Ensemble: Taupe Quotidian Wear"] = {
442762,
},
["Ensemble: Vermillion Patron's Elegance"] = {
442763,
},
["Ensemble: Royal Patron's Elegance"] = {
442764,
},
["Ensemble: Verdant Patron's Elegance"] = {
442765,
},
["Ensemble: Celestial Patron's Elegance"] = {
442766,
},
["Ensemble: Court Patron's Elegance"] = {
442767,
},
["Ensemble: Versatile Peddler's Trinkets"] = {
442768,
},
["Ensemble: Arcane Peddler's Trinkets"] = {
442769,
},
["Ensemble: Curious Peddler's Trinkets"] = {
442770,
},
["Ensemble: Peculiar Peddler's Trinkets"] = {
442771,
},
["Ensemble: Occult Peddler's Trinkets"] = {
442772,
},
["Ensemble: Toiler's Khaki Uniform"] = {
442773,
},
["Ensemble: Toiler's Ochre Uniform"] = {
442774,
},
["Ensemble: Toiler's Burgundy Uniform"] = {
442775,
},
["Ensemble: Toiler's Beige Uniform"] = {
442776,
},
["Ensemble: Toiler's Navy Uniform"] = {
442777,
},
["Ensemble: Formed Artisan's Talent"] = {
442778,
},
["Ensemble: Woven Artisan's Talent"] = {
442779,
},
["Ensemble: Cast Artisan's Talent"] = {
442780,
},
["Ensemble: Stained Artisan's Talent"] = {
442781,
},
["Ensemble: Sooty Artisan's Talent"] = {
442782,
},
["Ensemble: Saffron Cartographer's Orientation"] = {
442783,
},
["Ensemble: Oceanic Cartographer's Orientation"] = {
442784,
},
["Ensemble: Crimson Cartographer's Orientation"] = {
442785,
},
["Ensemble: Deep Cartographer's Orientation"] = {
442786,
},
["Ensemble: Mossy Cartographer's Orientation"] = {
442787,
},
["Esteemed Earthen Emblem"] = {
442792,
},
["Offensive: Storm Archon"] = {
442809,
},
["Plant Crystalline Khaz Algar Seed"] = {
442854,
},
["Plant Irradiated Khaz Algar Seed"] = {
442888,
},
["Plant Sporefused Khaz Algar Seed"] = {
442889,
},
["Set Keystone Map: Priory of the Sacred Flame"] = {
442933,
},
["Set Keystone Map: The Rookery"] = {
442934,
},
["Set Keystone Map: The Stonevault"] = {
442935,
},
["Set Keystone Map: City of Threads"] = {
442936,
},
["Set Keystone Map: Ara-Kara, City of Echoes"] = {
442938,
},
["Set Keystone Map: Darkflame Cleft"] = {
442939,
},
["Set Keystone Map: The Dawnbreaker"] = {
442940,
},
["Set Keystone Map: Cinderbrew Meadery"] = {
442941,
},
["Patrol Torch"] = {
442962,
},
["Magical Mulch"] = {
443019,
1223396,
},
["Imbued Mulch"] = {
443023,
1223395,
},
["Empowered Mulch"] = {
443024,
1223394,
},
["[DNT] Set Thread Count to Expected"] = {
443104,
},
["Abyssal Gluttony"] = {
443124,
},
["Mad Queen's Mandate"] = {
443128,
},
["Unlock Rotten Helper"] = {
443153,
},
["Unlock Globe Yeti"] = {
443161,
},
["Unlock Tiny Snowman"] = {
443164,
},
["Unlock Baby Greench"] = {
443165,
},
["Gelatinous Unguent"] = {
443241,
},
["Roiling Elixir"] = {
443242,
},
["Malodorous Philter"] = {
443243,
},
["Charged Stormrook Plume"] = {
460469,
},
["Sigil of Algari Concordance"] = {
443378,
},
["Entropic Skardyn Core"] = {
443380,
},
["Cinderbrew Stein"] = {
446648,
},
["Fateweaved Needle"] = {
443384,
},
["Ravenous Honey Buzzer"] = {
448904,
},
["Locus of Power"] = {
443417,
443426,
},
["Synergistic Brewterializer"] = {
443393,
},
["Skarmorak Shard"] = {
443407,
443409,
},
["Gear-A-Rang Launcher"] = {
443411,
},
["Scrapsinger's Symphony"] = {
443414,
},
["High Speaker's Accretion"] = {
443415,
462035,
},
["Prayer of Purged Anger"] = {
443455,
},
["Prayer of Purged Pride"] = {
443456,
},
["Prayer of Purged Hatred"] = {
443457,
},
["Prayer of Purged Violence"] = {
443483,
},
["Set Keystone Map: Grim Batol"] = {
443501,
},
["Flameflow 7000"] = {
443513,
},
["Candle Conductor's Whistle"] = {
443525,
},
["Carved Blazikon Wax"] = {
443527,
},
["Burin of the Candle King"] = {
443529,
462044,
},
["Remnant of Darkness"] = {
443530,
},
["Bolstering Light"] = {
443531,
},
["Tome of Light's Devotion"] = {
443533,
443535,
},
["Bursting Lightshard"] = {
443536,
450916,
},
["Void Pactstone"] = {
443537,
},
["Empowering Crystal of Anub'ikkaj"] = {
443538,
},
["Mereldar's Toll"] = {
450561,
450641,
},
["Ara-Kara Sacbrood"] = {
443541,
},
["Refracting Aggression Module"] = {
443544,
},
["Ceaseless Swarmgland"] = {
443545,
},
["Harvester's Edict"] = {
451055,
},
["Oppressive Oration"] = {
443552,
},
["Twin Fang Instruments"] = {
443556,
450044,
},
["Viscous Coaglam"] = {
443557,
},
["Coagulated Membrane"] = {
443558,
},
["Cirral Concoctory"] = {
443559,
},
["Stonebound Lantern"] = {
443570,
453265,
},
["Charming Courier"] = {
443660,
},
["Holy Candle"] = {
443688,
},
["Toxic Victory"] = {
443689,
},
["Fog Beast Tracker"] = {
443721,
},
["Unifying Ember"] = {
443735,
},
["Spark of Beledar"] = {
443736,
},
["Ritual Flame"] = {
443737,
},
["Deepening Darkness"] = {
443760,
},
["Adrenal Surge"] = {
443762,
},
["Windweaver"] = {
443770,
443787,
},
["Freya's Nourishment"] = {
443814,
},
["Rook Feather Wristwraps"] = {
443949,
},
["Roiling Thunderstrike Talons"] = {
443950,
},
["Busy Bee's Buckle"] = {
443958,
},
["Reinforced Setae Flyers"] = {
443960,
},
["Holy Brigade"] = {
450964,
},
["[DNT] Deviate Fish Buff Randomizer"] = {
444025,
},
["Administering Antiparalytic Serum"] = {
451574,
},
["Void Reaper's Contract"] = {
444067,
},
["Vambraces of Deepening Darkness"] = {
444068,
},
["Adrenal Surge Clasp"] = {
444070,
},
["Waders of the Unifying Flame"] = {
444071,
},
["Sanctified Torchbearer's Grips"] = {
444073,
},
["Stormbound Armor Kit"] = {
444102,
},
["Defender's Armor Kit"] = {
444103,
},
["Nerubian Alchemist's Hat"] = {
444106,
},
["Earthen Forgemaster's Apron"] = {
444108,
},
["Charged Scrapmaster's Gauntlets"] = {
444111,
},
["Stonebound Herbalist's Pack"] = {
444113,
},
["Earthen Jeweler's Cover"] = {
444115,
},
["Arathi Leatherworker's Smock"] = {
444117,
},
["Deep Tracker's Pack"] = {
444119,
},
["Deep Tracker's Cap"] = {
444121,
},
["Thunderous Drums"] = {
444257,
},
["Tireless Spirit"] = {
444136,
444137,
},
["Void Reaper's Warp Blade"] = {
444135,
},
["Vantus Rune: Nerub-ar Palace"] = {
458642,
458674,
458694,
},
["Patient Alchemist's Mixing Rod"] = {
444207,
},
["Inscribed Rolling Pin"] = {
444209,
},
["Contract: Assembly of the Deeps"] = {
444217,
454934,
454935,
454936,
},
["Contract: Hallowfall Arathi"] = {
444218,
454937,
454938,
454939,
},
["Contract: The Severed Threads"] = {
444219,
454940,
454941,
454942,
},
["Contract: Council of Dornogal"] = {
444220,
454931,
454932,
454933,
},
["Algari Missive of Ingenuity"] = {
444229,
},
["Algari Missive of Resourcefulness"] = {
444230,
},
["Algari Missive of Multicraft"] = {
444231,
},
["Algari Missive of Crafting Speed"] = {
444232,
},
["Algari Missive of Finesse"] = {
444233,
},
["Algari Missive of Perception"] = {
444234,
},
["Algari Missive of Deftness"] = {
444235,
},
["Foul Behemoth's Chelicera"] = {
444258,
},
["Digestive Venom"] = {
444264,
},
["Bronzebeard Family Compass"] = {
444265,
444266,
},
["Creeping Coagulum"] = {
444271,
444282,
},
["Lamplighter Firearm"] = {
444274,
},
["Gruesome Syringe"] = {
444276,
452839,
},
["Swarmlord's Authority"] = {
444292,
},
["Algari Competitor's Medallion"] = {
444336,
},
["Algari Competitor's Insignia of Alacrity"] = {
444337,
},
["Algari Competitor's Emblem"] = {
444338,
},
["Drain Essense"] = {
444401,
},
["Skyterror's Corrosive Organ"] = {
444488,
},
["Acid-Marked"] = {
444489,
},
["Honey Drone Vac"] = {
444491,
},
["Ward of Salvation"] = {
444621,
445055,
},
["Combine Offerings"] = {
444691,
},
["Invoke Death"] = {
444700,
},
["Bubbling Wax"] = {
444755,
},
["Whispering Stargazer"] = {
456158,
},
["Arathor Hammerfish"] = {
456584,
},
["Redundant Update Zone Auras, Phase Shift, and Interactions"] = {
444913,
},
["Precipice of Madness"] = {
444977,
444982,
},
["Spymaster's Web"] = {
444958,
444959,
},
["Ovi'nax's Mercurial Egg"] = {
445066,
},
["The Sushi Special"] = {
457302,
},
["Beledar's Bounty"] = {
445108,
},
["Empress' Farewell"] = {
445109,
},
["Jester's Board"] = {
445110,
},
["Outsider's Provisions"] = {
445111,
},
["Feast of the Divine Day"] = {
445112,
457283,
},
["Feast of the Midnight Masquerade"] = {
445113,
457285,
},
["Everything Stew"] = {
445115,
455960,
},
["Chippy Tea"] = {
457301,
},
["Arathi Demolition Charge"] = {
445165,
},
["Sikran's Endless Arsenal"] = {
445203,
447970,
},
["Fel Cone Barrage"] = {
445245,
},
["Stormrider's Fury"] = {
445317,
},
["Oil of Beledar's Grace"] = {
451925,
451926,
451927,
},
["Radiant Haste"] = {
445320,
},
["Oathsworn's Strength"] = {
445321,
},
["Council's Intellect"] = {
445322,
},
["Runed Null Stone Rod"] = {
445323,
462040,
},
["Chant of Armored Leech"] = {
445325,
},
["Illusory Adornment: Crystal"] = {
445327,
},
["Algari Finesse"] = {
445328,
},
["Chant of Armored Speed"] = {
445330,
},
["Authority of Air"] = {
445331,
},
["Crystalline Radiance"] = {
445333,
},
["Chant of Armored Avoidance"] = {
445334,
},
["Cavalry's March"] = {
445335,
},
["Authority of Storms"] = {
445336,
},
["Illusory Adornment: Shadow"] = {
445337,
},
["Algari Mana Oil"] = {
451869,
451873,
451874,
},
["Authority of Radiant Power"] = {
445339,
},
["Glimmering Versatility"] = {
445340,
},
["Authority of the Depths"] = {
445341,
},
["Whisper of Silken Avoidance"] = {
445344,
},
["Oil of Deep Toxins"] = {
445346,
451882,
451901,
451902,
},
["Enchanted Runed Harbinger Crest"] = {
445347,
},
["Whisper of Silken Leech"] = {
445348,
},
["Radiant Versatility"] = {
445349,
},
["Oathsworn's Tenacity"] = {
445351,
},
["Stormrider's Agility"] = {
445353,
},
["Enchanted Gilded Harbinger Crest"] = {
445354,
},
["Glimmering Critical Strike"] = {
445358,
},
["Cursed Mastery"] = {
445359,
},
["Illusory Adornment: Runes"] = {
445360,
},
["Algari Deftness"] = {
445364,
},
["Scout's March"] = {
445368,
},
["Whisper of Silken Speed"] = {
445373,
},
["Whisper of Armored Leech"] = {
445374,
},
["Radiant Mastery"] = {
445375,
},
["Whisper of Armored Speed"] = {
445376,
},
["Algari Ingenuity"] = {
445378,
},
["Council's Guile"] = {
445379,
},
["Algari Perception"] = {
445380,
},
["Glimmering Mastery"] = {
445381,
},
["Gleeful Glamour - Earthen"] = {
445382,
},
["Cursed Versatility"] = {
445383,
},
["Glimmering Haste"] = {
445384,
455488,
},
["Stonebound Artistry"] = {
445385,
},
["Chant of Winged Grace"] = {
445386,
},
["Radiant Critical Strike"] = {
445387,
},
["Cursed Haste"] = {
445388,
},
["Chant of Burrowing Rapidity"] = {
445389,
},
["Whisper of Armored Avoidance"] = {
445392,
},
["Chant of Leeching Fangs"] = {
445393,
},
["Cursed Critical Strike"] = {
445394,
},
["Defender's March"] = {
445396,
},
["Algari Resourcefulness"] = {
445398,
},
["Enchanted Weathered Harbinger Crest"] = {
445399,
},
["Illusory Adornment: Radiance"] = {
445401,
},
["Authority of Fiery Resolve"] = {
445403,
},
["Cinder Nectar"] = {
445479,
456574,
},
["Pep-In-Your-Step"] = {
445480,
456575,
},
["Rockslide Shake"] = {
445482,
456413,
},
["Sticky Sweet Treat"] = {
445483,
456577,
},
["Melted Candlebar"] = {
445484,
456363,
},
["Illskitter"] = {
445488,
},
["Moss Skipper"] = {
445493,
},
["Arathi Demolition Barrel"] = {
445516,
},
["Adjusting Defenses"] = {
445549,
},
["Suspended Incubation"] = {
445560,
},
["Aberrant Spellforge"] = {
445593,
445619,
},
["Tiberius"] = {
445823,
},
["Bean"] = {
445824,
},
["Vanilla"] = {
445826,
},
["Argos"] = {
445828,
},
["X-treme Water Blaster Display"] = {
445938,
},
["Flickering Torch"] = {
445981,
},
["Arsenal: Stormrider's Dark Stormhammers"] = {
445983,
},
["Arsenal: Stormrider's Bronze Stormhammers"] = {
445990,
},
["Bonus Experience"] = {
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
["Arsenal: Stormrider's Silver Stormhammers"] = {
445992,
},
["Hallowed Glowfly"] = {
446004,
},
["Illusion: Sha Corruption"] = {
446009,
1251395,
},
["August Phoenix"] = {
446017,
},
["Astral Emperor's Serpent"] = {
446022,
},
["Triumphant Satchel of Carved Harbinger Crests"] = {
446023,
},
["Oop'lajax"] = {
446027,
},
["Shadowbog Hopper"] = {
446031,
},
["Hold Stormhammer"] = {
446033,
},
["Celebratory Pack of Runed Harbinger Crests"] = {
446038,
},
["Glorious Cluster of Gilded Harbinger Crests"] = {
446045,
},
["Spinner"] = {
446046,
},
["Anub'Rekyute"] = {
446047,
},
["Webbers"] = {
446048,
},
["Itchbite"] = {
446049,
},
["Delver's Dirigible"] = {
446052,
},
["Writhing Transmutagen"] = {
446059,
},
["Frenzied Bloodtick"] = {
446119,
},
["Green Snugglefin Murloc Romper"] = {
446137,
},
["Purple Snugglefin Murloc Romper"] = {
446151,
},
["Treacherous Transmitter"] = {
446209,
},
["Satchel of Carved Harbinger Crests"] = {
446346,
},
["Kickin' Kezan Waveshredder"] = {
446352,
},
["Fuzzy"] = {
446435,
},
["Jump Jump"] = {
446438,
},
["Fringe"] = {
446440,
},
["Redthroat Skipling"] = {
446452,
},
["Skippy"] = {
446463,
},
["Wriggle"] = {
446464,
},
["Waddles"] = {
446465,
},
["Lil' Bonechewer"] = {
446493,
},
["Violet Sporbit"] = {
446498,
},
["Emerald Sporbit"] = {
446501,
},
["Venomwing"] = {
446512,
},
["Sceaduthax"] = {
446513,
},
["Pillarnest Bonedrinker"] = {
446514,
},
["Vibrant Glowfly"] = {
446585,
},
["Pouch of Weathered Harbinger Crests"] = {
446686,
},
["Pack of Runed Harbinger Crests"] = {
446691,
},
["Waxwick"] = {
446734,
},
["Burntram"] = {
446750,
},
["Fathom Incher"] = {
446755,
},
["Troglofrog"] = {
446768,
},
["Oppressive Orator's Larynx"] = {
446787,
},
["Starkstripe Hopper"] = {
446791,
},
["Lil' Moss Rosy"] = {
446798,
},
["Loamy"] = {
446801,
},
["Rak-Ush Threadling"] = {
446820,
},
["Amorphous Relic"] = {
472120,
},
["Warm Sunrise Bracers"] = {
457629,
},
["Cool Sunset Bracers"] = {
455524,
},
["Artisan Gardening Hat"] = {
446970,
},
["Artisan Fishing Cap"] = {
446971,
},
["Artisan Enchanter's Hat"] = {
446972,
},
["Artisan Alchemist's Robe"] = {
446973,
},
["Artisan Chef's Hat"] = {
446974,
},
["Concoctor's Clutch"] = {
446982,
},
["Ignition Satchel"] = {
446983,
},
["Hideshaper's Workbag"] = {
446984,
455979,
},
["Magically \"Infinite\" Messenger"] = {
446985,
456873,
},
["Prodigy's Toolbox"] = {
446986,
},
["Darkmoon Duffle"] = {
446987,
455664,
},
["Gardener's Seed Satchel"] = {
446988,
456164,
},
["Excavator's Haversack"] = {
446989,
},
["Jeweler's Purse"] = {
446990,
},
["Dawnthread Lining"] = {
446991,
457665,
},
["Duskthread Lining"] = {
446992,
457677,
},
["Weavercloth Spellthread"] = {
457624,
457625,
457626,
},
["Sunset Spellthread"] = {
457621,
457622,
457623,
},
["Daybreak Spellthread"] = {
457618,
457619,
457620,
},
["Weavercloth Bandage"] = {
462166,
},
["Nightfarm Growthling"] = {
447009,
},
["Blightbud"] = {
447012,
},
["Chester"] = {
447016,
},
["Ensemble: Black Tropical Beachwear"] = {
447027,
},
["Ensemble: Blue Tropical"] = {
447028,
},
["Ensemble: Pink Tropical"] = {
447029,
},
["Ensemble: Sunny Tropical Beachwear"] = {
447030,
},
["Smoldering Cinderbee"] = {
447057,
},
["NOT USED ANYMORE"] = {
447092,
},
["[PH] Firebee Mount (Grey Skin, Silver Saddle)"] = {
447149,
},
["Soaring Meaderbee"] = {
447151,
},
["[PH] Firebee Mount (White Skin, White Saddle)"] = {
447156,
},
["Raging Cinderbee"] = {
447160,
},
["[PH] Firefly2 Mount (Yellow)"] = {
447161,
},
["Elder Glowmite"] = {
447173,
},
["Cyan Glowmite"] = {
447176,
},
["[PH] Firefly2 Mount (Purple)"] = {
447181,
},
["Aquamarine Swarmite"] = {
447185,
},
["Nesting Swarmite"] = {
447189,
},
["Shadowed Swarmite"] = {
447190,
},
["Swarmite Skyhunter"] = {
447195,
},
["Alunira"] = {
447213,
},
["[PH] Gryphon_Air_Mount (White Skin, Gold Saddle)"] = {
447214,
},
["Potion Bomb of Speed"] = {
453040,
},
["Potion Bomb of Recovery"] = {
453162,
},
["Potion Bomb of Power"] = {
453205,
},
["Blame Redirection Device"] = {
454450,
},
["Complicated Fuse Box"] = {
454455,
},
["Pouch of Pocket Grenades"] = {
453503,
},
["Energy Redistribution Beacon"] = {
455147,
},
["Irresistible Red Button"] = {
453949,
},
["Pausing Pylon"] = {
452993,
},
["Algari Repair Bot 11O"] = {
453942,
},
["Defective Escape Pod"] = {
452311,
},
["Filmless Camera"] = {
455023,
},
["Crowd Pummeler 2-30"] = {
448186,
},
["Vicious Skyflayer"] = {
447405,
449325,
},
["Pearlescent Goblin Wave Shredder"] = {
447413,
},
["[DNT] Kill Credit - Pheromones"] = {
447430,
},
["[DNT] Kill Credit - Broken Flask"] = {
447432,
},
["Cherry Blossom Trail"] = {
447446,
},
["[PH] MoleMount (Pink Skin, Blue Saddle, Teeth Rodent, Nose Large Pointed)"] = {
447466,
},
["Ensemble: Black Tropical Swimwear"] = {
447468,
},
["Attuned to the Deeps"] = {
447479,
447904,
448241,
448242,
},
["Synchronize Cogwheel Gem"] = {
447558,
},
["Synchronize Meta Gem"] = {
447559,
},
["Synchronize Tinker Gem"] = {
447560,
},
["Bulwark of the Black Ox"] = {
447592,
447594,
},
["Fine Egg Powder"] = {
447869,
},
["Everything-on-a-Stick"] = {
447870,
},
["Protein Slurp"] = {
447871,
456576,
},
["Spongey Scramble"] = {
447872,
},
["Little Buddy Biscuits"] = {
447874,
},
["Azj-Kahet Special"] = {
447875,
456578,
},
["Ghoulfish Delight"] = {
447876,
},
["Hideseeker's Tote"] = {
447888,
456864,
},
["Slim"] = {
447900,
},
["Sir Shady Mrrgglton Junior"] = {
447902,
},
["Clay Stonecharger"] = {
447933,
},
["Sandstone Ramolith"] = {
447934,
},
["[PH] CaveBorerWormMount (Blue Skin, Purple Saddle)"] = {
447938,
},
["[PH] CaveBorerWormMount (Forest Skin, Blue Saddle)"] = {
447956,
},
["Ferocious Jawcrawler"] = {
447957,
},
["[PH] CaveBorerWormMount (Nocturne Skin, Red Saddle)"] = {
447958,
},
["Player Experience"] = {
448095,
1261502,
},
["Ensemble: Tropical Sunrise Swimwear"] = {
448120,
},
["Ensemble: Pink Tropical Swimwear"] = {
448121,
},
["Ensemble: Sunny Tropical Swimwear"] = {
448123,
},
["Generate Wormhole"] = {
448126,
1247149,
},
["Machine Defense Unit 1-11"] = {
448188,
},
["[PH] Firebee Mount (Blue Variant)"] = {
448265,
},
["Arsenal: Blazing Felfire Armaments"] = {
448277,
},
["Rearrange Notes"] = {
448280,
448282,
},
["Marrlok"] = {
448355,
},
["Satchel of Stormborn Seeds"] = {
448389,
},
["Companion Experience"] = {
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
["Widow's Undercrawler"] = {
448680,
},
["[PH] SpiderUndergroundMount (Green)"] = {
448682,
},
["Heritage Undercrawler"] = {
448685,
},
["Royal Court Undercrawler"] = {
448689,
},
["Cleanse Grime"] = {
448727,
},
["Ensemble: Blue Diver Suit"] = {
448781,
},
["Ensemble: Deepest Depths Diver Suit"] = {
448782,
},
["Ensemble: Green Diver Suit"] = {
448784,
},
["Ensemble: Copper Diver Suit"] = {
448785,
},
["Blue Old God Fish Mount"] = {
448845,
},
["The Watcher in the Waves"] = {
448849,
},
["Kah, Legend of the Deep"] = {
448850,
},
["Underlight Corrupted Behemoth"] = {
448851,
},
["Atomized Salien Slime"] = {
448856,
},
["Shadow of Doubt"] = {
448934,
},
["Trusty Hat"] = {
448938,
},
["Shackled Shadow"] = {
448939,
},
["Beledar's Spawn"] = {
448941,
},
["Vermillion Imperial Lynx"] = {
448978,
},
["Dauntless Imperial Lynx"] = {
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
["Collect Magic"] = {
448991,
},
["Urgent Repairs"] = {
449036,
},
["Trishi"] = {
449046,
},
["Arsenal: Quel'Serrar Seaborn Blades"] = {
449103,
},
["Arsenal: Quel'Serrar Fireborn Blades"] = {
449104,
},
["Kor'kron Warsaber"] = {
449126,
},
["Blackrock Warsaber"] = {
449132,
},
["Sentinel War Wolf"] = {
449140,
},
["Goldrinn Shrine Defender"] = {
449141,
},
["Kaldorei War Wolf"] = {
449142,
},
["Interpreting"] = {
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
["Grace of the Machine"] = {
449163,
},
["Set Keystone Level: 2"] = {
449168,
1289311,
},
["Set Keystone Level: 6"] = {
449171,
},
["Worgli the Apprehensive"] = {
449173,
},
["Set Keystone Level: 4"] = {
449174,
},
["Set Keystone Level: 5"] = {
449175,
},
["Set Keystone Level: 7"] = {
449176,
},
["Set Keystone Level: 8"] = {
449177,
},
["Inner Forge"] = {
449178,
},
["Set Keystone Level: 9"] = {
449179,
},
["Set Keystone Level: 3"] = {
449180,
},
["Recruit's Trumpet"] = {
449257,
},
["Ol' Mole Rufus"] = {
449258,
},
["[PH] MoleMount (Gray Skin, Purple Saddle, Teeth Tusks, Nose Base)"] = {
449260,
},
["Wick"] = {
449264,
},
["[PH] MoleMountBasic (Yellow Skin, Blue Saddle, Teeth Rodent, Nose Large Pointed)"] = {
449265,
},
["Crimson Mudnose"] = {
449269,
},
["[PH] MoleMountBasic (Blue Skin, Purple Saddle, Teeth Tusks, Nose Base)"] = {
449271,
},
["Whoopy"] = {
449280,
},
["[PH] MoleMountBasic (Green Skin, Black Saddle, Teeth Tusks, Nose Star)"] = {
449283,
},
["Weathered Northrend Sigil"] = {
449284,
},
["Lil' Manny"] = {
449286,
},
["Edict of Haste"] = {
449297,
},
["Edict of Stamina"] = {
449340,
},
["Edict of Alacrity"] = {
449341,
},
["Edict of Regeneration"] = {
449342,
},
["Edict of Rage"] = {
449343,
},
["Placing Breastplate and Tinderbox"] = {
449354,
},
["Pinkskin Burrower"] = {
449369,
},
["Recruit's Warhorn"] = {
449406,
},
["Charm of the Underground Beast"] = {
449410,
},
["Slatestone Ramolith"] = {
449415,
},
["Ebonhide Ramolith"] = {
449416,
},
["Shale Ramolith"] = {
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
["Forged Gladiator's Fel Bat"] = {
449466,
},
["Sneef"] = {
449475,
},
["Guacamole"] = {
449477,
},
["Fungarian Mystic's Cluster"] = {
449504,
},
["Cinderwold Sizzlestinger"] = {
449511,
},
["Cinderhoney Emberstinger"] = {
449513,
},
["Deephunter's Bloody Hook"] = {
449541,
},
["Muskpaw Calf"] = {
449550,
},
["Nerubian Venom-Tipped Dart"] = {
449563,
},
["Ensemble: Unburied Aspirant's Cloak Rack"] = {
449577,
},
["Ensemble: Unburied Gladiator's Cloak Rack"] = {
449588,
},
["Combine Memories"] = {
449621,
449623,
449628,
},
["Astral Emperor's Serpentling"] = {
449626,
},
["Infuse Memories"] = {
449639,
},
["Toolbox Summon"] = {
449718,
},
["Ruby-Eyed Stagshell"] = {
449807,
},
["Rak-Ush Battleshell"] = {
449808,
},
["Carrying Arathi Goods"] = {
449867,
},
["Cryptic Instructions"] = {
449946,
},
["Synchronize Prismatic Gem"] = {
450099,
},
["Charged Hexsword"] = {
450235,
},
["Charged Runeaxe"] = {
450236,
},
["Charged Facesmasher"] = {
450237,
},
["Charged Claymore"] = {
450238,
},
["Charged Halberd"] = {
450239,
},
["Charged Crusher"] = {
450240,
},
["Charged Invoker"] = {
450241,
},
["Charged Slicer"] = {
450242,
},
["Sanctified Steps"] = {
450245,
455211,
},
["Beledar's Bulwark"] = {
450246,
},
["Siphoning Stiletto"] = {
450250,
453573,
},
["Artisan Sickle"] = {
450275,
},
["Artisan Pickaxe"] = {
450276,
},
["Artisan Skinning Knife"] = {
450277,
},
["Artisan Needle Set"] = {
450278,
},
["Artisan Leatherworker's Knife"] = {
450279,
},
["Artisan Leatherworker's Toolset"] = {
450280,
},
["Coreforged Repair Hammer"] = {
455531,
},
["Coreforged Skeleton Key"] = {
450292,
455532,
},
["Whispering Squirmworm"] = {
450402,
},
["Arsenal: Hellbloom Club"] = {
450472,
},
["Arsenal: Hellbloom Hammer"] = {
450474,
},
["Arsenal: Hellbloom Knife"] = {
450475,
},
["Arsenal: Hellbloom Wand"] = {
450476,
},
["Arsenal: Hellbloom Polearm"] = {
450477,
},
["Arsenal: Hellbloom Shield"] = {
450478,
},
["Arsenal: Hellbloom Staff"] = {
450479,
},
["Arsenal: Hellbloom Bow"] = {
450481,
},
["Arsenal: Hellbloom Warglaive"] = {
450482,
},
["Arsenal: Hellbloom Sword"] = {
450484,
},
["Arsenal: Hellbloom Greatsword"] = {
450485,
},
["Arsenal: Hellbloom Axe"] = {
450486,
},
["Arsenal: Hellbloom Branch"] = {
450487,
},
["Survivalist's Biscuit"] = {
450770,
},
["Survivalist's Purified Water"] = {
450774,
},
["Survivalist's Healing Potion"] = {
450794,
},
["Survivalist's Mana Potion"] = {
450802,
},
["Combine Shards"] = {
450842,
},
["Siphon Stormshroud"] = {
450843,
},
["Signet of the Priory"] = {
450877,
},
["Kelp Grasp"] = {
450906,
},
["Sand Tornado"] = {
450907,
},
["Janky's Finest"] = {
450959,
},
["Sparkspitter Candle"] = {
450974,
},
["Brown Leafbug"] = {
451193,
},
["Holy Fire Flashbang - 1 [DNT]"] = {
451269,
},
["Sureki Skyrazor"] = {
451486,
},
["Retrained Skyrazor"] = {
451487,
},
["[PH] NerubianWarbeastMount (Orange)"] = {
451488,
},
["Siesbarg"] = {
451489,
},
["Ascendant Skyrazor"] = {
451491,
},
["Pet Disguise"] = {
451708,
},
["Stormrider Flight Badge"] = {
451742,
451750,
},
["Apply Stormbound Armor Kit"] = {
451821,
451824,
451825,
},
["Apply Defender's Armor Kit"] = {
451826,
451827,
451828,
},
["Apply Dual Layered Armor Kit"] = {
451829,
451830,
451831,
},
["Restored Coffer Key"] = {
451838,
1254739,
1269905,
1269906,
},
["Crab-Guiding"] = {
451876,
},
["Fishing Journal - Learn - Entry"] = {
451969,
},
["Kreeg's Hardy Draught"] = {
451981,
},
["Practice Ravager"] = {
451985,
},
["Ribbon"] = {
452010,
},
["Memory of Myself"] = {
452114,
},
["Nerubian Gravestone"] = {
452143,
},
["Infused Fire-Honey Milk"] = {
452172,
},
["Bag of Angry Fungus"] = {
452191,
},
["Thundo"] = {
452223,
},
["Storm Defender's Axe"] = {
452381,
},
["Combine Fuel Shards"] = {
452385,
},
["Study Notes"] = {
452422,
},
["Ruby Blossom"] = {
452480,
},
["Azure Lily"] = {
452481,
},
["Viridian Bloom"] = {
452482,
},
["Obsidian Iris"] = {
452483,
},
["Time-Touched Daisy"] = {
452484,
},
["Magical Mischief"] = {
452533,
1236603,
},
["Spool of Eternal Thread"] = {
457985,
},
["Frayfeather Hippogryph"] = {
452643,
},
["Amani Hunting Bear"] = {
452645,
},
["Summon Portable Profession Possibility Projector"] = {
452647,
},
["Misty"] = {
452706,
},
["Craggles"] = {
452711,
},
["Ironstrider Support"] = {
452735,
},
["Heartseeking Health Injector"] = {
452767,
452871,
},
["[PH] NerubianBeetleLargeMount (Blue)"] = {
452768,
},
["[PH] NerubianBeetleLargeMount (Green)"] = {
452777,
},
["Ivory Goliathus"] = {
452779,
},
["[PH] NerubianBeetleLargeMount (Purple)"] = {
452780,
},
["Fearbreaker's Echo"] = {
452867,
452872,
},
["Overclocked S.E.L.F.I.E. Camera"] = {
452869,
},
["Earthen Delivery Drill"] = {
452870,
452929,
},
["Demonic Healthstone"] = {
452930,
},
["Cogwalker Support"] = {
452992,
},
["Dalaran Sewer Turtle"] = {
453076,
},
["Beledar's Attunement"] = {
453156,
},
["Cave Spelunker's Torch"] = {
453163,
},
["Silver Linin' Scepter"] = {
453193,
},
["Commendation of the Thorium Brotherhood"] = {
453215,
},
["Commendation of the Zandalar Tribe"] = {
453217,
},
["Commendation of the Defilers"] = {
453218,
},
["Commendation of the League of Arathor"] = {
453219,
},
["Commendation of the Argent Dawn"] = {
453220,
},
["Commendation of the Timbermaw Hold"] = {
453221,
},
["Commendation of the Wintersaber Trainers"] = {
453223,
},
["Commendation of the Ravasaur Trainers"] = {
453225,
},
["Commendation of the Frostwolf Clan"] = {
453226,
},
["Commendation of the Stormpike Guard"] = {
453227,
},
["Commendation of the Hydraxian Waterlords"] = {
453228,
},
["Commendation of the Warsong Outriders"] = {
453229,
},
["Commendation of the Silverwing Sentinels"] = {
453230,
},
["Commendation of the Brood of Nozdormu"] = {
453231,
},
["Savage Ebony Battle Turtle"] = {
453255,
},
["Lil' Flameo"] = {
453266,
},
["Reset Alchemy Cooldowns"] = {
453274,
},
["Massive Sapphire Chunk"] = {
453304,
},
["The Professor's Pentagold Prism"] = {
453313,
},
["Sugar Shrooms"] = {
453324,
},
["Buttercup Hologram"] = {
453419,
},
["Lava Drench"] = {
453435,
},
["Recalibrated Safety Fuses"] = {
453488,
},
["Beledar's Blessing"] = {
466607,
},
["Pet-Sized Candle"] = {
453621,
},
["Monk Brewmaster 11.0 Class Set 2pc"] = {
453623,
},
["Monk Brewmaster 11.0 Class Set 4pc"] = {
453624,
},
["Monk Windwalker 11.0 Class Set 4pc"] = {
453625,
},
["Monk Windwalker 11.0 Class Set 2pc"] = {
453626,
},
["Monk Mistweaver 11.0 Class Set 4pc"] = {
453627,
},
["Monk Mistweaver 11.0 Class Set 2pc"] = {
453628,
},
["Death Knight Blood 11.0 Class Set 2pc"] = {
453629,
},
["Death Knight Blood 11.0 Class Set 4pc"] = {
453630,
},
["Death Knight Frost 11.0 Class Set 4pc"] = {
453631,
},
["Death Knight Unholy 11.0 Class Set 4pc"] = {
453632,
},
["Death Knight Unholy 11.0 Class Set 2pc"] = {
453633,
},
["Death Knight Frost 11.0 Class Set 2pc"] = {
453634,
},
["Warrior Arms 11.0 Class Set 2pc"] = {
453636,
},
["Warrior Arms 11.0 Class Set 4pc"] = {
453637,
},
["Warrior Fury 11.0 Class Set 4pc"] = {
453638,
},
["Warrior Fury 11.0 Class Set 2pc"] = {
453639,
},
["Warrior Protection 11.0 Class Set 2pc"] = {
453640,
},
["Warrior Protection 11.0 Class Set 4pc"] = {
453641,
},
["Warlock Affliction 11.0 Class Set 4pc"] = {
453642,
},
["Warlock Affliction 11.0 Class Set 2pc"] = {
453643,
},
["Warlock Demonology 11.0 Class Set 2pc"] = {
453644,
},
["Warlock Demonology 11.0 Class Set 4pc"] = {
453645,
},
["Warlock Destruction 11.0 Class Set 4pc"] = {
453646,
},
["Warlock Destruction 11.0 Class Set 2pc"] = {
453647,
},
["Hunter Marksmanship 11.0 Class Set 2pc"] = {
453648,
},
["Hunter Marksmanship 11.0 Class Set 4pc"] = {
453650,
},
["Hunter Beast Mastery 11.0 Class Set 4pc"] = {
453651,
},
["Hunter Survival 11.0 Class Set 2pc"] = {
453652,
},
["Hunter Survival 11.0 Class Set 4pc"] = {
453653,
},
["Hunter Beast Mastery 11.0 Class Set 2pc"] = {
453654,
},
["Paladin Retribution 11.0 Class Set 2pc"] = {
453655,
},
["Paladin Retribution 11.0 Class Set 4pc"] = {
453656,
},
["Paladin Protection 11.0 Class Set 2pc"] = {
453657,
},
["Paladin Holy 11.0 Class Set 2pc"] = {
453658,
},
["Paladin Holy 11.0 Class Set 4pc"] = {
453659,
},
["Paladin Protection 11.0 Class Set 4pc"] = {
453662,
},
["Druid Guardian 11.0 Class Set 4pc"] = {
453664,
},
["Druid Guardian 11.0 Class Set 2pc"] = {
453665,
},
["Druid Balance 11.0 Class Set 2pc"] = {
453666,
},
["Druid Balance 11.0 Class Set 4pc"] = {
453667,
},
["Druid Restoration 11.0 Class Set 4pc"] = {
453668,
},
["Druid Restoration 11.0 Class Set 2pc"] = {
453669,
},
["Druid Feral 11.0 Class Set 2pc"] = {
453670,
},
["Evoker Augmentation 11.0 Class Set 4pc"] = {
453671,
},
["Evoker Augmentation 11.0 Class Set 2pc"] = {
453672,
},
["Evoker Preservation 11.0 Class Set 2pc"] = {
453673,
},
["Evoker Preservation 11.0 Class Set 4pc"] = {
453674,
},
["Evoker Devastation 11.0 Class Set 4pc"] = {
453675,
},
["Evoker Devastation 11.0 Class Set 2pc"] = {
453676,
},
["Priest Holy 11.0 Class Set 2pc"] = {
453677,
},
["Priest Holy 11.0 Class Set 4pc"] = {
453678,
},
["Priest Discipline 11.0 Class Set 4pc"] = {
453679,
},
["Priest Discipline 11.0 Class Set 2pc"] = {
453680,
},
["Priest Shadow 11.0 Class Set 2pc"] = {
453681,
},
["Priest Shadow 11.0 Class Set 4pc"] = {
453682,
},
["Shaman Elemental 11.0 Class Set 2pc"] = {
453684,
},
["Shaman Elemental 11.0 Class Set 4pc"] = {
453685,
},
["Shaman Restoration 11.0 Class Set 2pc"] = {
453705,
},
["Shaman Restoration 11.0 Class Set 4pc"] = {
453706,
},
["Demon Hunter Vengeance 11.0 Class Set 2pc"] = {
453707,
},
["Shaman Enhancement 11.0 Class Set 4pc"] = {
453708,
},
["Demon Hunter Vengeance 11.0 Class Set 4pc"] = {
453710,
},
["Demon Hunter Havoc 11.0 Class Set 2pc"] = {
454616,
},
["Demon Hunter Havoc 11.0 Class Set 4pc"] = {
454626,
},
["Rogue Assassination 11.0 Class Set 2pc"] = {
453713,
},
["Rogue Assassination 11.0 Class Set 4pc"] = {
453714,
},
["Rogue Outlaw 11.0 Class Set 2pc"] = {
453715,
},
["Rogue Subtlety 11.0 Class Set 2pc"] = {
453716,
},
["Rogue Subtlety 11.0 Class Set 4pc"] = {
453717,
},
["Rogue Outlaw 11.0 Class Set 4pc"] = {
453718,
},
["Mage Frost 11.0 Class Set 2pc"] = {
453719,
},
["Mage Frost 11.0 Class Set 4pc"] = {
453720,
},
["Mage Fire 11.0 Class Set 4pc"] = {
453721,
},
["Mage Fire 11.0 Class Set 2pc"] = {
453722,
},
["Mage Arcane 11.0 Class Set 2pc"] = {
453723,
},
["Mage Arcane 11.0 Class Set 4pc"] = {
453724,
},
["Everburning Ignition"] = {
453734,
},
["Faithful Dog"] = {
453741,
},
["Quickwick Quick Candle Kit"] = {
453759,
},
["Concealed Chaos Component"] = {
453813,
},
["Wobbles"] = {
453913,
},
["Sovereign Finery Chest"] = {
453922,
},
["Coppers"] = {
453923,
},
["Skeleton King Outfit"] = {
453930,
},
["Golden Lord Outfit"] = {
453961,
},
["Sanguine Aristocrat Outfit"] = {
453966,
},
["Dosing With Potion"] = {
453985,
},
["Hearty Refreshment"] = {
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
["Earthen Plumber's Pipe"] = {
454291,
},
["Big Cat Whistle"] = {
454320,
},
["Charm of the Flame"] = {
454349,
},
["Reset Engineering Cooldowns"] = {
454387,
},
["Cursed Pickaxe"] = {
454396,
461368,
},
["Create Hand"] = {
469459,
},
["Create Head"] = {
469458,
},
["Create Waist"] = {
469455,
},
["Create Wrist"] = {
469454,
},
["The Severed Satchel"] = {
455548,
},
["Startouched Furline"] = {
454682,
},
["Rattling Bag'o'gold"] = {
454738,
1282128,
},
["Mindtap"] = {
454798,
},
["Flickering Flame Holder"] = {
454799,
},
["Engineering Bag"] = {
454801,
},
["Alchemy Bag"] = {
454802,
},
["Jewelcrafting Bag"] = {
454803,
},
["Mining Bag"] = {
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
["Vivacity"] = {
454857,
455391,
463611,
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
["Classic  Timewalking Marker"] = {
454925,
},
["Web-Vandal's Spinning Wheel"] = {
454947,
},
["Algari Competitor's Pickaxe"] = {
454997,
},
["Algari Competitor's Dagger"] = {
454998,
},
["Algari Competitor's Scepter"] = {
454999,
},
["Algari Competitor's Shield"] = {
455000,
},
["Algari Competitor's Axe"] = {
455001,
},
["Algari Competitor's Skewer"] = {
455002,
},
["Algari Competitor's Greatsword"] = {
455003,
},
["Algari Competitor's Sword"] = {
455004,
},
["Algari Competitor's Rifle"] = {
455005,
},
["Algari Competitor's Lamp"] = {
455006,
},
["Algari Competitor's Pillar"] = {
455007,
},
["Algari Competitor's Staff"] = {
455008,
},
["Start Job"] = {
460922,
1224372,
},
["Mind Slurp"] = {
455184,
},
["Agglomerate"] = {
455256,
},
["Gift of Pure Flame"] = {
455272,
},
["Ancient Construct"] = {
455291,
},
["Symbiosis"] = {
455392,
463232,
463610,
},
["Spelunker's Waning Candle"] = {
455419,
},
["Exquisitely Eviscerated Muscle"] = {
455424,
},
["Illusive Kobyss Lure"] = {
455426,
},
["Shining Arathor Insignia"] = {
455432,
},
["Candle Confidant"] = {
455435,
},
["Unstable Power Suit Core"] = {
455436,
},
["Siphoning Lightbrand"] = {
455446,
},
["Quickwick's Quick Trick Wick Walk"] = {
455451,
},
["Kaheti Shadeweaver's Emblem"] = {
455452,
455467,
},
["Stinky Dire Candle"] = {
455472,
},
["Detachable Fang"] = {
455484,
},
["Arathi Book Collection"] = {
455494,
},
["Goldenglow Censer"] = {
455500,
},
["Glowglow Cap"] = {
455632,
},
["Shadowed Essence"] = {
455640,
},
["Igntion Satchel"] = {
455663,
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
["Light's Mantle"] = {
455818,
},
["Harvester's Interdiction"] = {
455819,
},
["Algari Weaverline"] = {
455829,
},
["Voltaic Stormcaller"] = {
455887,
},
["Crusty Darkmoon Card"] = {
456068,
},
["Polymorphic Translation: Nerubian"] = {
456122,
},
["Algari Seekerthread"] = {
456126,
},
["Algari Anglerthread"] = {
456127,
},
["Skillful Chum"] = {
456156,
1303623,
},
["Bloody Chum"] = {
456157,
458864,
},
["Ghoulfish Curse"] = {
456216,
},
["Throw Ghoulfish"] = {
456408,
},
["Vile Vial of Kaheti Bile"] = {
456431,
},
["Acid-Pocked Egg"] = {
456501,
},
["Warped Egg"] = {
456502,
},
["Chittering Egg"] = {
456503,
},
["Vile Egg"] = {
456504,
},
["Pileus Delight"] = {
456572,
},
["Perceptive Chum"] = {
456586,
1303624,
},
["Royal Chum"] = {
456587,
},
["Huskfish Treasure"] = {
456592,
},
["Whispers of the Deep"] = {
458863,
},
["Goldengill Blessing"] = {
456596,
},
["Ethereal Vision"] = {
456739,
},
["Splash!"] = {
1215906,
},
["Forged Legend's Pennant"] = {
456798,
},
["Forged Flag of Victory"] = {
457156,
},
["Hearty Zesty Nibblers"] = {
457401,
},
["Hearty Ginger-Glazed Fillet"] = {
457402,
},
["Hearty Salty Dog"] = {
457403,
},
["Hearty Deepfin Patty"] = {
457404,
},
["Hearty Sweet and Spicy Soup"] = {
457405,
},
["Hearty Fish and Chips"] = {
457406,
},
["Hearty Salt Baked Seafood"] = {
457407,
},
["Hearty Marinated Tenderloins"] = {
457408,
},
["Hearty Sizzling Honey Roast"] = {
457409,
},
["Hearty Stuffed Cave Peppers"] = {
457410,
},
["Hearty Angler's Delight"] = {
457411,
},
["Hearty Rib Stickers"] = {
457412,
},
["Hearty Meat and Potatoes"] = {
457413,
},
["Hearty Sweet and Sour Meatballs"] = {
457414,
},
["Hearty Tender Twilight Jerky"] = {
457415,
},
["Hearty Chippy Tea"] = {
457416,
},
["Hearty Mycobloom Risotto"] = {
457417,
},
["Hearty Tier 1 Meal"] = {
457418,
},
["Hearty Tier 2 Meal"] = {
457419,
},
["Ensemble: Plunderlord's Radiant Finery"] = {
457435,
},
["Hearty Tier 4.2 Meal"] = {
457482,
},
["Grizzly Hills Packmaster"] = {
457485,
},
["Hearty Everything Stew"] = {
457487,
},
["Wings of Shattered Sorrow"] = {
457489,
},
["Jar of Pickles"] = {
457509,
},
["Hearty Fiery Fish Sticks"] = {
457528,
},
["Archaic Revelation"] = {
457577,
},
["[DNT] Check Remove Extra Tunic"] = {
457632,
},
["Plunderlord's Golden Crocolisk"] = {
457650,
},
["Keg Leg's  Radiant Crocolisk"] = {
457654,
},
["Plunderlord's Midnight Crocolisk"] = {
457656,
},
["Plunderlord's Weathered Crocolisk"] = {
457659,
},
["Sureki Zealot's Insignia"] = {
457683,
},
["Claudius"] = {
457689,
},
["[DNT] Debug Profession Stats"] = {
457732,
},
["Homebrewed Blink Vial"] = {
457733,
},
["Squirming Swarm Sac"] = {
457737,
},
["Elemental Fusion Bomb"] = {
457757,
},
["Deployable Battle Supplies"] = {
457800,
},
["Seal of the Poisoned Pact"] = {
457815,
457918,
},
["Deployable Wind-Wrangling Spire"] = {
457916,
},
["Deployable Recovery Station"] = {
457926,
},
["Minor Spool of Eternal Thread"] = {
457983,
},
["Lesser Spool of Eternal Thread"] = {
457984,
},
["Greater Spool of Eternal Thread"] = {
457986,
},
["Semi-Deluxe Noggenfogger Elixir"] = {
458049,
},
["Silken Square Pheromones"] = {
458132,
},
["Phero-Escape"] = {
458140,
},
["Vizier's Influence"] = {
458146,
},
["Polymorph Poultice"] = {
458155,
},
["Weaver's Facade"] = {
458164,
},
["Venom Dahn's Webscrub"] = {
458171,
},
["General's Insight"] = {
458174,
},
["General's Expertise"] = {
458175,
},
["Queen's Pheromone"] = {
458178,
},
["Rumor Map: Espionage"] = {
458179,
},
["Web Pet Leash"] = {
458182,
},
["Treasure Map: Weave-Rat Cache"] = {
458186,
},
["Rumor Map: Bounties"] = {
458187,
},
["Treasure Map: Forgotten Memorial"] = {
458188,
},
["Rumor Map: Disruption"] = {
458189,
},
["Treasure Map: Kaheti Excavation"] = {
458190,
},
["Diamond Mechsuit"] = {
458335,
},
["Slice!"] = {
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
["Rebinding"] = {
458507,
},
["Luminous Nerubian Catalyst Stone"] = {
458517,
},
["Delver's Pouch of Reagents"] = {
458612,
},
["Delver's Pouch of Resonance Crystals"] = {
458613,
},
["Delver's Pouch of Gold"] = {
458614,
},
["Sonic Scrambler"] = {
458645,
},
["Venture Co. Disguise"] = {
458737,
},
["Mix Noggenfogger Deluxe"] = {
458811,
},
["Everlasting Noggenfogger Elixir"] = {
458812,
},
["Derby Mark"] = {
458859,
},
["Jetpack-in-a-Box"] = {
458865,
},
["Ironclaw Enhanced Tool"] = {
458929,
458930,
458931,
},
["Ironclaw Sharpened Weapon"] = {
458932,
458933,
458934,
},
["Ironclaw Weighted Weapon"] = {
458935,
458936,
458937,
},
["Ensemble: Ragged Harvest Golem"] = {
458981,
},
["Ensemble: Patched Harvest Golem"] = {
459021,
},
["Ensemble: Grimy Harvest Golem"] = {
459081,
},
["Ensemble: Battered Harvest Golem"] = {
459082,
},
["Add Keystone Affix: Focused"] = {
459174,
},
["Add Keystone Affix: Thorned"] = {
459175,
},
["Add Keystone Affix: Reckless"] = {
459176,
},
["Add Keystone Affix: Attuned"] = {
459177,
},
["Nerubian Gemweaver"] = {
459187,
},
["Hand of Reshkigaal"] = {
459193,
},
["Reinforced Wax Plating"] = {
459206,
},
["Partially-Charged Hologem"] = {
459211,
},
["Scroll of Momentum"] = {
459222,
},
["Infiltrator's Shroud"] = {
459531,
},
["Bilgewater Auto-Grappler"] = {
459577,
},
["Golden Ashes of Al'ar"] = {
459784,
},
["Add Page"] = {
459857,
},
["G-99 Breakneck"] = {
460013,
},
["Unbound Legend's Pennant"] = {
460082,
},
["Unbound Strategist's Pennant"] = {
460083,
},
["Tusks of Mannoroth"] = {
460105,
},
["[DNT] Debt Marker Collected"] = {
460121,
},
["Light Waxling"] = {
460239,
},
["Teleporting to Silithus"] = {
460271,
},
["Looted Priceless Pumpkin (DNT)"] = {
460309,
},
["Examine Prototype"] = {
460969,
},
["Empowered Time Warp"] = {
461202,
},
["Ensemble: Eternal Nemesis Raiment"] = {
461365,
},
["Ensemble: Eternal Judgment Armor"] = {
461366,
},
["Ensemble: Eternal Bloodfang Armor"] = {
461367,
},
["Ensemble: Eternal Battlegear of Wrath"] = {
461369,
},
["Ensemble: Eternal Battlegear of the August Acolyte"] = {
461370,
},
["Ensemble: Earth-Warder's Eternal Armor"] = {
461371,
},
["Ensemble: Dragonstalker's Eternal Armor"] = {
461372,
},
["Ensemble: Eternal Ten Storms Armor"] = {
461374,
},
["Ensemble: Eternal Vestments of Transcendence"] = {
461375,
},
["Ensemble: Eternal Netherwind Regalia"] = {
461376,
},
["Ensemble: Eternal Stormrage Armor"] = {
461377,
},
["Ensemble: Netherstalker's Eternal Armor"] = {
461378,
},
["Ensemble: Pale Rider's Eternal Armor"] = {
461379,
},
["Anti-Gallywix Pamphlet"] = {
461431,
},
["Object Purchased"] = {
461462,
},
["Nola's Prayer"] = {
461481,
},
["Shrunk!"] = {
461800,
},
["Feed Noggenfogger Deluxe"] = {
461823,
},
["Happy Rock"] = {
462052,
},
["Sunspark Candle"] = {
462056,
},
["Bugburn Candle"] = {
462120,
},
["Dragon Isles Scouting Map"] = {
462136,
},
["Lampyridae Lure"] = {
462145,
},
["Use Healthstone"] = {
462156,
},
["Terrible Visage"] = {
462158,
},
["Mucky Rock"] = {
462169,
},
["Best Friend"] = {
462172,
},
["Hearty Sushi Special"] = {
462211,
},
["Hearty Feast of the Divine Day"] = {
462212,
},
["Hearty Feast of the Midnight Masquerade"] = {
462213,
},
["Cyrce's Circlet"] = {
462342,
1215495,
},
["Living Magma"] = {
469762,
},
["Potion of Comprehend Rats"] = {
462407,
},
["Bilge Rat Supply Chest"] = {
462442,
},
["Roaring War-Queen's Citrine"] = {
462526,
},
["Seabed Leviathan's Citrine"] = {
462527,
},
["Legendary Skipper's Citrine"] = {
462528,
},
["Mariner's Hallowed Citrine"] = {
462530,
},
["Old Salt's Bardic Citrine"] = {
462531,
},
["Storm Sewer's Citrine"] = {
462532,
},
["Windsinger's Runed Citrine"] = {
462534,
},
["Fathomdweller's Runed Citrine"] = {
462535,
},
["Stormbringer's Runed Citrine"] = {
462536,
},
["Undersea Overseer's Citrine"] = {
462538,
},
["Squall Sailor's Citrine"] = {
462539,
},
["Thunderlord's Crackling Citrine"] = {
462540,
},
["Arachnophile Spectacles"] = {
462576,
},
["[DNT] Generic Dummy: Show Quest Item in Quest Frame"] = {
462610,
471084,
},
["Hitting Up Lil Wick"] = {
462683,
},
["Stone and Rock"] = {
462924,
},
["Trial of Burning Light"] = {
462768,
},
["Aracnoshape"] = {
462934,
},
["Gizmo the Pure"] = {
462942,
},
["Gigantic Grrloc"] = {
463025,
},
["Parrlok"] = {
463079,
},
["Coldflame Tempest"] = {
463133,
},
["Gummi"] = {
463148,
},
["Thrillbot 9000"] = {
463242,
},
["Chillbot 9000"] = {
463251,
},
["Dubious Vitality"] = {
463329,
},
["Spymaster's Severed Thread"] = {
463493,
},
["Crypt Lord's Severed Thread"] = {
463497,
},
["Executor's Severed Thread"] = {
463498,
},
["Rock Reviver"] = {
1216891,
},
["Notorious Thread's Hearthstone"] = {
463481,
},
["Weaver's Lair Profession Table"] = {
463510,
},
["Rumor Map"] = {
463513,
},
["Rumor Map Bundle"] = {
463514,
},
["Pact Treasure Map"] = {
463516,
},
["Treasure Map Bundle"] = {
463517,
},
["<DNT> Flag Tracking Quest"] = {
463559,
},
["[DNT] Flag"] = {
1269781,
1282290,
},
["Starry-Eyed Goggles"] = {
463749,
},
["Releasing Steam"] = {
463949,
},
["[DNT][DNT] Rep with Meerah"] = {
464067,
464070,
464071,
},
["Relic of Crystal Connections"] = {
464106,
},
["Arsenal: Crests of the Kingdom"] = {
464296,
},
["Harmonious Salutations Bear"] = {
464443,
},
["Spiritual Incense"] = {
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
["Strengthen Cyrce's Circlet"] = {
464797,
},
["Brrrgl"] = {
464798,
},
["Gill'el"] = {
464808,
},
["Polished Gallybux"] = {
464833,
},
["Rusty Gallybux"] = {
464834,
},
["Gilded Gallybux"] = {
464835,
},
["Greased Gallybux"] = {
464836,
},
["Bloody Gallybux"] = {
464837,
},
["DNT Fishing Lure Dummy"] = {
464862,
},
["Neural Enlarger"] = {
464886,
},
["Documenters Camera"] = {
465005,
468060,
474056,
1221223,
},
["Xal'atath's Bargain: Devour"] = {
465051,
},
["Throw Shrinking Device"] = {
470320,
1221355,
},
["Trader's Gilded Brutosaur"] = {
465235,
},
["Anima Vacuum"] = {
465340,
1221228,
},
["Throw Away"] = {
465406,
},
["Arsenal: Golden Crests of the Kingdom"] = {
465518,
},
["Bronze Celebration Title: Grizzly Hills Hiker"] = {
465629,
},
["Bronze Celebration Title: Plaguelands Survivor"] = {
465630,
},
["Blizzard Bling"] = {
465642,
},
["Anniversary Balloons"] = {
465643,
},
["Light Blue Balloon"] = {
465644,
},
["Dark Blue Balloon"] = {
465645,
},
["Gold Balloon"] = {
465646,
},
["Capture Device"] = {
465697,
},
["Test Ring"] = {
465714,
},
["\"Dogg-Saron\" Costume"] = {
465854,
},
["Arathi Entertainer's Flame"] = {
465887,
},
["Crimson Armored Growler"] = {
465999,
},
["Darkfuse Chompactor"] = {
466000,
},
["Blackwater Bonecrusher"] = {
466001,
},
["Violet Armored Growler"] = {
466002,
},
["Flarendo the Furious"] = {
466011,
},
["Thunderdrum Misfire"] = {
466012,
},
["Ochre Delivery Rocket"] = {
466013,
},
["Steamwheedle Supplier"] = {
466014,
},
["The Topskimmer Special"] = {
466016,
},
["Innovation Investigator"] = {
466017,
},
["Darkfuse Demolisher"] = {
466018,
},
["Blackwater Shredder Deluxe Mk 2"] = {
466019,
},
["Personalized Goblin S.C.R.A.P.per"] = {
466020,
},
["Violet Goblin Shredder"] = {
466021,
},
["Venture Co-ordinator"] = {
466022,
},
["Asset Advocator"] = {
466023,
},
["Bilgewater Bombardier"] = {
466024,
},
["Margin Manipulator"] = {
466025,
},
["Salvaged Goblin Gazillionaire's Flying Machine"] = {
466026,
},
["Darkfuse Spy-Eye"] = {
466027,
},
["Mean Green Flying Machine"] = {
466028,
},
["Delver's Gob-Trotter"] = {
466133,
},
["Prized Gladiator's Fel Bat"] = {
466144,
},
["Vicious Electro Eel"] = {
466145,
466146,
},
["Bluedoo"] = {
466179,
},
["Lil'Doomy"] = {
466575,
},
["Lil'Kaz"] = {
466576,
},
["Vexie's Pit Whistle"] = {
466646,
},
["Pitbot Geardo"] = {
466652,
},
["Scrapfield 9001"] = {
466671,
},
["House of Cards"] = {
466680,
466681,
},
["Chromebustible Bomb Suit"] = {
466693,
466810,
},
["Charge Echo"] = {
466700,
},
["Ensemble: Prowler's Midnight Headgear"] = {
466766,
},
["Ensemble: Prowler's Azure Headgear"] = {
466775,
},
["Ensemble: Prowler's Sepia Headgear"] = {
466776,
},
["Ensemble: Prowler's Grassy Headgear"] = {
466777,
},
["Ensemble: Prowler's Cloudy Headgear"] = {
466778,
},
["Ensemble: Prowler's Deep Headgear"] = {
466779,
},
["Ensemble: Prowler's Camo Headgear"] = {
466781,
},
["Ensemble: Prowler's Brick Headgear"] = {
466782,
},
["Ensemble: Prowler's Lively Headgear"] = {
466783,
},
["Ensemble: Prowler's Faded Headgear"] = {
466784,
},
["Ensemble: Prowler's Icy Headgear"] = {
466785,
},
["Ensemble: Prowler's Pink Headgear"] = {
466786,
},
["Ensemble: Prowler's Carrot Headgear"] = {
466787,
},
["Ensemble: Prowler's Rosy Headgear"] = {
466789,
},
["Ensemble: Prowler's Plum Headgear"] = {
466790,
},
["Ensemble: Prowler's Crimson Headgear"] = {
466791,
},
["Ensemble: Prowler's Violet Headgear"] = {
466792,
},
["Ensemble: Prowler's Aquatic Headgear"] = {
466793,
},
["Ensemble: Prowler's Snowy Headgear"] = {
466796,
},
["Ensemble: Prowler's Sunny Headgear"] = {
466797,
},
["Chaos-Forged Gryphon"] = {
466811,
},
["Chaos-Forged Hippogryph"] = {
466812,
},
["Chaos-Forged Dreadwing"] = {
466838,
},
["Chaos-Forged Wind Rider"] = {
466845,
},
["Add Keystone Affix: Xal'atath's Bargain: Ascendant"] = {
466873,
},
["Add Keystone Affix: Xal'atath's Bargain: Voidbound"] = {
466874,
},
["Add Keystone Affix: Xal'atath's Bargain: Oblivion"] = {
466875,
},
["Add Keystone Affix: Xal'atath's Bargain: Devour"] = {
466876,
},
["Add Keystone Affix: Xal'atath's Guile"] = {
466877,
},
["Add Keystone Affix: Challenger's Peril"] = {
466879,
},
["Emergency Teleporter"] = {
466946,
},
["Launch Quest [DNT] NOT USED"] = {
466996,
},
["L00T RAID-R"] = {
468187,
},
["Biofuel Rocket Gear"] = {
1214882,
},
["Bronze Celebration Title: Classic Enthusiast"] = {
467151,
},
["Bronze Celebration Title: Outland Enthusiast"] = {
467152,
},
["Bronze Celebration Title: Northrend Enthusiast"] = {
467153,
},
["Bronze Celebration Title: Cataclysm Enthusiast"] = {
467154,
},
["Bronze Celebration Title: Pandaria Enthusiast"] = {
467155,
},
["Bronze Celebration Title: Draenor Enthusiast"] = {
467156,
},
["Bronze Celebration Title: Broken Isles Enthusiast"] = {
467157,
},
["Bronze Celebration Title: Zandalar Enthusiast"] = {
467158,
},
["Bronze Celebration Title: Kul Tiras Enthusiast"] = {
467159,
},
["Bronze Celebration Title: Shadowlands Enthusiast"] = {
467160,
},
["Bronze Celebration Title: Dragon Isles Enthusiast"] = {
467161,
},
["Mister Pick-Me-Up"] = {
467250,
},
["Explosive Victory"] = {
467285,
},
["Experimental Go-Pack"] = {
469820,
},
["Use the Invention!"] = {
467300,
},
["Backtrace the Signal"] = {
467406,
},
["Summon Delve-O-Bot 7001"] = {
467470,
},
["Mister Lock-N-Stalk"] = {
467469,
467485,
},
["Doubling Down"] = {
467635,
},
["Ensemble: Crimson Aspirant's Cloth Armor"] = {
467668,
},
["Ensemble: Crimson Aspirant's Leather Armor"] = {
467669,
},
["Ensemble: Crimson Aspirant's Mail Armor"] = {
467670,
},
["Ensemble: Crimson Aspirant's Plate Armor"] = {
467671,
},
["Ensemble: Crimson Gladiator's Death Knight Armor"] = {
467672,
},
["Ensemble: Crimson Gladiator's Demon Hunter Armor"] = {
467673,
},
["Ensemble: Crimson Gladiator's Druid Armor"] = {
467674,
},
["Ensemble: Crimson Gladiator's Evoker Armor"] = {
467675,
},
["Ensemble: Crimson Gladiator's Hunter Armor"] = {
467676,
},
["Ensemble: Crimson Gladiator's Mage Armor"] = {
467677,
},
["Ensemble: Crimson Gladiator's Monk Armor"] = {
467678,
},
["Ensemble: Crimson Gladiator's Paladin Armor"] = {
467679,
},
["Ensemble: Crimson Gladiator's Priest Armor"] = {
467680,
},
["Ensemble: Crimson Gladiator's Rogue Armor"] = {
467681,
},
["Ensemble: Crimson Gladiator's Shaman Armor"] = {
467682,
},
["Ensemble: Crimson Gladiator's Warlock Armor"] = {
467683,
},
["Ensemble: Crimson Gladiator's Warrior Armor"] = {
467684,
},
["Elite Ensemble: Crimson Gladiator's Death Knight Armor"] = {
467685,
},
["Elite Ensemble: Crimson Gladiator's Demon Hunter Armor"] = {
467686,
},
["Elite Ensemble: Crimson Gladiator's Druid Armor"] = {
467687,
},
["Elite Ensemble: Crimson Gladiator's Evoker Armor"] = {
467688,
},
["Elite Ensemble: Crimson Gladiator's Hunter Armor"] = {
467689,
},
["Elite Ensemble: Crimson Gladiator's Mage Armor"] = {
467690,
},
["Elite Ensemble: Crimson Gladiator's Monk Armor"] = {
467691,
},
["Elite Ensemble: Crimson Gladiator's Paladin Armor"] = {
467692,
},
["Elite Ensemble: Crimson Gladiator's Priest Armor"] = {
467693,
},
["Elite Ensemble: Crimson Gladiator's Rogue Armor"] = {
467694,
},
["Elite Ensemble: Crimson Gladiator's Shaman Armor"] = {
467695,
},
["Elite Ensemble: Crimson Gladiator's Warlock Armor"] = {
467696,
},
["Elite Ensemble: Crimson Gladiator's Warrior Armor"] = {
467697,
},
["Arsenal: Crimson Aspirant's Weapons"] = {
467698,
},
["Arsenal: Crimson Gladiator's Weapons"] = {
467699,
},
["Elite Arsenal: Crimson Gladiator's Weapons"] = {
467700,
},
["Wayward Vrykul's Lantern"] = {
467767,
},
["Capo's Molten Knuckles"] = {
467774,
},
["Set Keystone Map: Operation: Floodgate"] = {
467808,
},
["Ensemble: Obsidian Aspirant's Cloth Armor"] = {
467943,
},
["Ensemble: Obsidian Aspirant's Leather Armor"] = {
467944,
},
["Ensemble: Obsidian Aspirant's Mail Armor"] = {
467945,
},
["Ensemble: Obsidian Aspirant's Plate Armor"] = {
467946,
},
["Ensemble: Obsidian Gladiator's Death Knight Armor"] = {
467947,
},
["Ensemble: Obsidian Gladiator's Demon Hunter Armor"] = {
467948,
},
["Ensemble: Obsidian Gladiator's Druid Armor"] = {
467949,
},
["Ensemble: Obsidian Gladiator's Evoker Armor"] = {
467950,
},
["Ensemble: Obsidian Gladiator's Hunter Armor"] = {
467951,
},
["Ensemble: Obsidian Gladiator's Mage Armor"] = {
467952,
},
["Ensemble: Obsidian Gladiator's Monk Armor"] = {
467953,
},
["Ensemble: Obsidian Gladiator's Paladin Armor"] = {
467954,
},
["Ensemble: Obsidian Gladiator's Priest Armor"] = {
467955,
},
["Ensemble: Obsidian Gladiator's Rogue Armor"] = {
467956,
},
["Ensemble: Obsidian Gladiator's Shaman Armor"] = {
467957,
},
["Ensemble: Obsidian Gladiator's Warlock Armor"] = {
467958,
},
["Ensemble: Obsidian Gladiator's Warrior Armor"] = {
467959,
},
["Elite Ensemble: Obsidian Gladiator's Death Knight Armor"] = {
467960,
},
["Elite Ensemble: Obsidian Gladiator's Demon Hunter Armor"] = {
467961,
},
["Elite Ensemble: Obsidian Gladiator's Druid Armor"] = {
467962,
},
["Elite Ensemble: Obsidian Gladiator's Evoker Armor"] = {
467963,
},
["Elite Ensemble: Obsidian Gladiator's Hunter Armor"] = {
467964,
},
["Elite Ensemble: Obsidian Gladiator's Mage Armor"] = {
467965,
},
["Elite Ensemble: Obsidian Gladiator's Monk Armor"] = {
467966,
},
["Elite Ensemble: Obsidian Gladiator's Paladin Armor"] = {
467967,
},
["Elite Ensemble: Obsidian Gladiator's Priest Armor"] = {
467968,
},
["Elite Ensemble: Obsidian Gladiator's Rogue Armor"] = {
467969,
},
["Elite Ensemble: Obsidian Gladiator's Shaman Armor"] = {
467970,
},
["Elite Ensemble: Obsidian Gladiator's Warlock Armor"] = {
467971,
},
["Elite Ensemble: Obsidian Gladiator's Warrior Armor"] = {
467972,
},
["Arsenal: Obsidian Gladiator's Weapons"] = {
467973,
467974,
},
["Undermine Gangster Disguise"] = {
467987,
},
["Elite Arsenal: Obsidian Gladiator's Weapons"] = {
468006,
},
["Back Strapped Missile"] = {
468016,
},
["Runecaster's Stormbound Rune"] = {
468033,
},
["Darktide Wavebender's Orb"] = {
468034,
},
["Cursed Pirate Skull"] = {
468035,
},
["Triumphant Satchel of Carved Undermine Crests"] = {
468040,
},
["Celebratory Pack of Runed Undermine Crests"] = {
468045,
},
["Goblin Grapnel"] = {
468063,
},
["Junkmaestro's Magnetomech"] = {
468068,
},
["Ensemble: Verdant Aspirant's Cloth Armor"] = {
468085,
},
["Ensemble: Verdant Aspirant's Leather Armor"] = {
468086,
},
["Ensemble: Verdant Aspirant's Mail Armor"] = {
468087,
},
["Ensemble: Verdant Aspirant's Plate Armor"] = {
468088,
},
["Ensemble: Verdant Gladiator's Death Knight Armor"] = {
468089,
},
["Ensemble: Verdant Gladiator's Demon Hunter Armor"] = {
468090,
},
["Ensemble: Verdant Gladiator's Druid Armor"] = {
468091,
},
["Ensemble: Verdant Gladiator's Evoker Armor"] = {
468092,
},
["Ensemble: Verdant Gladiator's Hunter Armor"] = {
468093,
},
["Ensemble: Verdant Gladiator's Mage Armor"] = {
468094,
},
["Ensemble: Verdant Gladiator's Monk Armor"] = {
468095,
},
["Ensemble: Verdant Gladiator's Paladin Armor"] = {
468096,
},
["Ensemble: Verdant Gladiator's Priest Armor"] = {
468097,
},
["Ensemble: Verdant Gladiator's Rogue Armor"] = {
468098,
},
["Ensemble: Verdant Gladiator's Shaman Armor"] = {
468099,
},
["Ensemble: Verdant Gladiator's Warlock Armor"] = {
468100,
},
["Ensemble: Verdant Gladiator's Warrior Armor"] = {
468101,
},
["Elite Ensemble: Verdant Gladiator's Death Knight Armor"] = {
468102,
},
["Elite Ensemble: Verdant Gladiator's Demon Hunter Armor"] = {
468103,
},
["Elite Ensemble: Verdant Gladiator's Druid Armor"] = {
468104,
},
["Elite Ensemble: Verdant Gladiator's Evoker Armor"] = {
468105,
},
["Elite Ensemble: Verdant Gladiator's Hunter Armor"] = {
468106,
},
["Elite Ensemble: Verdant Gladiator's Mage Armor"] = {
468107,
},
["Elite Ensemble: Verdant Gladiator's Monk Armor"] = {
468108,
},
["Elite Ensemble: Verdant Gladiator's Paladin Armor"] = {
468109,
},
["Elite Ensemble: Verdant Gladiator's Priest Armor"] = {
468110,
},
["Elite Ensemble: Verdant Gladiator's Rogue Armor"] = {
468111,
},
["Elite Ensemble: Verdant Gladiator's Shaman Armor"] = {
468112,
},
["Elite Ensemble: Verdant Gladiator's Warlock Armor"] = {
468113,
},
["Elite Ensemble: Verdant Gladiator's Warrior Armor"] = {
468114,
},
["Arsenal: Verdant Gladiator's Weapons"] = {
468115,
468116,
},
["Elite Arsenal: Verdant Gladiator's Weapons"] = {
468117,
},
["Pouch of Weathered Undermine Crests"] = {
468148,
},
["Satchel of Carved Undermine Crests"] = {
468151,
},
["Pack of Runed Undermine Crests"] = {
468153,
},
["Glorious Cluster of Gilded Undermine Crests"] = {
468158,
},
["[DNT] Summon Voidfire"] = {
468178,
},
["Reven"] = {
468186,
},
["Timbered Sky Snake"] = {
468205,
},
["Timbered Sky Snakelet"] = {
468228,
},
["Comfy Lawn Chair"] = {
468291,
},
["Karazhan Syphoner"] = {
468338,
},
["Enchanted Spellweave Carpet"] = {
468353,
},
["Astral Ignition"] = {
468717,
},
["Unpacking Lost & Found Chest"] = {
468732,
},
["Hammerfall Horn"] = {
468739,
},
["Turn Shadow"] = {
468827,
},
["Wonder Ball"] = {
473040,
},
["Bronze Celebration Title: Molten Core Prospector"] = {
469046,
},
["Bronze Celebration Title: Karazhan Graduate"] = {
469048,
},
["Luminous Ward"] = {
469098,
},
["Sample Toss"] = {
469242,
},
["Letters"] = {
469256,
},
["Tempered Banner of the Algari"] = {
469612,
},
["Prized Banner of the Algari"] = {
469613,
},
["Unbound Banner of the Algari"] = {
469614,
},
["[Season] Banner of the Algari"] = {
469615,
},
["Forged Champion's Prestigious Banner"] = {
469616,
},
["Prized Champion's Prestigious Banner"] = {
469617,
},
["Astral Champion's Prestigious Banner"] = {
469618,
},
["[Season] Champion's Prestigious Banner"] = {
469619,
},
["Watering Plant"] = {
469643,
},
["Ensemble: Coldarra Spellbinder's Regalia"] = {
469657,
},
["Jotunheim Berserker's Battleplate"] = {
469658,
},
["Ymirjar Deathbringer's Battleplate"] = {
469659,
},
["Ensemble: Brunnhildar Scout's Kit"] = {
469660,
},
["Ensemble: Drakkari Stalker's Trappings"] = {
469661,
},
["Ensemble: Shadowmoon Warlock's Vestments"] = {
469663,
},
["Ensemble: Auchenai Priest's Raiment"] = {
469664,
},
["Ensemble: Telhamant Anchorite's Raiment"] = {
469665,
},
["Ensemble: Boulderfist Mystic's Battlegear"] = {
469666,
},
["Ensemble: Cenarion Mender's Battlegear"] = {
469667,
},
["Heart of Roccor"] = {
469768,
},
["For the Alliance"] = {
1267100,
},
["Eye of Kezan"] = {
469888,
},
["Golem Gearbox"] = {
469915,
},
["Dope'rel's Calling Rune"] = {
469922,
},
["Molten Ironfoe"] = {
469933,
},
["Guiding Stave of Wisdom"] = {
469936,
},
["Fiery Spike"] = {
469951,
},
["<DNT> Tier 2 Set"] = {
469958,
},
["Torq's Big Red Button"] = {
470042,
470286,
},
["S.A.D."] = {
470055,
},
["Leave the Storm"] = {
470530,
},
["Searing Dagger"] = {
470634,
},
["Noggenfogger Utimate Deluxe"] = {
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
["Glyph of Arcane Familiar"] = {
470970,
},
["Biodome Stabilizer"] = {
470993,
},
["Flarendo's Pilot Light"] = {
471057,
471142,
},
["Geargrinder's Remote"] = {
471058,
471059,
},
["Best-in-Slots"] = {
471063,
},
["Traditional Ascendance"] = {
471066,
},
["Grunch"] = {
471121,
},
["Contract: The Cartels of Undermine"] = {
471128,
471130,
471131,
471132,
},
["Junkmaestro's Mega Magnet"] = {
471211,
471212,
},
["Gallagio Bottle Service"] = {
471213,
471214,
},
["Vile Contamination"] = {
471316,
},
["Test Pilot's Go-Pack"] = {
471383,
},
["Sparklesnap"] = {
471479,
},
["Energetic Ascendance"] = {
471528,
},
["Timely Buzzbee"] = {
471538,
},
["Mug's Moxie Jug"] = {
471548,
},
["Thrayir, Eyes of the Siren"] = {
471562,
},
["Reverb Radio"] = {
471567,
},
["Broker Disguise"] = {
471610,
},
["Combo Attack"] = {
471633,
},
["Celestial Barrage"] = {
471717,
472390,
472403,
472406,
},
["Offensive: Celestial Barrage"] = {
471665,
},
["Hooktalon"] = {
471696,
},
["Portentous Present"] = {
471751,
},
["Ensemble: Forged Aspirant's Cloth Armor"] = {
471764,
},
["Ensemble: Forged Aspirant's Leather Armor"] = {
471765,
},
["Ensemble: Forged Aspirant's Mail Armor"] = {
471766,
},
["Ensemble: Forged Aspirant's Plate Armor"] = {
471767,
},
["Ensemble: Forged Gladiator's Death Knight Armor"] = {
471768,
},
["Ensemble: Forged Gladiator's Demon Hunter Armor"] = {
471769,
},
["Ensemble: Forged Gladiator's Druid Armor"] = {
471770,
},
["Ensemble: Forged Gladiator's Evoker Armor"] = {
471771,
},
["Ensemble: Forged Gladiator's Hunter Armor"] = {
471772,
},
["Ensemble: Forged Gladiator's Mage Armor"] = {
471773,
},
["Ensemble: Forged Gladiator's Monk Armor"] = {
471774,
},
["Ensemble: Forged Gladiator's Paladin Armor"] = {
471775,
},
["Ensemble: Forged Gladiator's Priest Armor"] = {
471776,
},
["Ensemble: Forged Gladiator's Rogue Armor"] = {
471777,
},
["Ensemble: Forged Gladiator's Shaman Armor"] = {
471778,
},
["Ensemble: Forged Gladiator's Warlock Armor"] = {
471779,
},
["Ensemble: Forged Gladiator's Warrior Armor"] = {
471780,
},
["Ensemble: Elite Forged Gladiator's Death Knight Armor"] = {
471781,
},
["Ensemble: Elite Forged Gladiator's Demon Hunter Armor"] = {
471782,
},
["Ensemble: Elite Forged Gladiator's Druid Armor"] = {
471783,
},
["Ensemble: Elite Forged Gladiator's Evoker Armor"] = {
471784,
},
["Ensemble: Elite Forged Gladiator's Hunter Armor"] = {
471785,
},
["Ensemble: Elite Forged Gladiator's Mage Armor"] = {
471786,
},
["Ensemble: Elite Forged Gladiator's Monk Armor"] = {
471787,
},
["Ensemble: Elite Forged Gladiator's Paladin Armor"] = {
471788,
},
["Ensemble: Elite Forged Gladiator's Priest Armor"] = {
471789,
},
["Ensemble: Elite Forged Gladiator's Rogue Armor"] = {
471790,
},
["Ensemble: Elite Forged Gladiator's Shaman Armor"] = {
471791,
},
["Ensemble: Elite Forged Gladiator's Warlock Armor"] = {
471792,
},
["Ensemble: Elite Forged Gladiator's Warrior Armor"] = {
471793,
},
["Ensemble: Prized Aspirant's Cloth Armor"] = {
471794,
},
["Ensemble: Prized Aspirant's Leather Armor"] = {
471795,
},
["Ensemble: Prized Aspirant's Mail Armor"] = {
471796,
},
["Ensemble: Prized Aspirant's Plate Armor"] = {
471812,
},
["Ensemble: Prized Gladiator's Death Knight Armor"] = {
471813,
},
["Ensemble: Prized Gladiator's Demon Hunter Armor"] = {
471814,
},
["Ensemble: Prized Gladiator's Druid Armor"] = {
471815,
},
["Ensemble: Prized Gladiator's Evoker Armor"] = {
471816,
},
["Ensemble: Prized Gladiator's Hunter Armor"] = {
471817,
},
["Ensemble: Prized Gladiator's Mage Armor"] = {
471818,
},
["Ensemble: Prized Gladiator's Monk Armor"] = {
471819,
},
["Ensemble: Prized Gladiator's Paladin Armor"] = {
471820,
},
["Ensemble: Prized Gladiator's Priest Armor"] = {
471821,
},
["Ensemble: Prized Gladiator's Rogue Armor"] = {
471822,
},
["Ensemble: Prized Gladiator's Shaman Armor"] = {
471823,
},
["Ensemble: Prized Gladiator's Warlock Armor"] = {
471824,
},
["Ensemble: Prized Gladiator's Warrior Armor"] = {
471825,
},
["Ensemble: Elite Prized Gladiator's Death Knight Armor"] = {
471826,
},
["Ensemble: Elite Prized Gladiator's Demon Hunter Armor"] = {
471827,
},
["Ensemble: Elite Prized Gladiator's Druid Armor"] = {
471828,
},
["Ensemble: Elite Prized Gladiator's Evoker Armor"] = {
471829,
},
["Ensemble: Elite Prized Gladiator's Hunter Armor"] = {
471830,
},
["Ensemble: Elite Prized Gladiator's Mage Armor"] = {
471831,
},
["Ensemble: Elite Prized Gladiator's Monk Armor"] = {
471832,
},
["Ensemble: Elite Prized Gladiator's Paladin Armor"] = {
471833,
},
["Ensemble: Elite Prized Gladiator's Priest Armor"] = {
471834,
},
["Ensemble: Elite Prized Gladiator's Rogue Armor"] = {
471835,
},
["Ensemble: Elite Prized Gladiator's Shaman Armor"] = {
471836,
},
["Ensemble: Elite Prized Gladiator's Warlock Armor"] = {
471837,
},
["Ensemble: Elite Prized Gladiator's Warrior Armor"] = {
471838,
},
["Lab Rat"] = {
471895,
},
["Cruncher"] = {
471899,
},
["Goggles"] = {
471900,
},
["Scruff"] = {
471901,
},
["Foreman"] = {
471902,
},
["Grinner"] = {
471903,
},
["Eepy"] = {
471904,
},
["Mutt"] = {
471907,
},
["Rocketfist"] = {
471918,
},
["Blackwater Kegmover"] = {
471920,
},
["Venture Companyman"] = {
471921,
},
["Mr. DELVER"] = {
471922,
},
["Personal-Use Sapper"] = {
471923,
},
["Steamwheedle Flunkie"] = {
471924,
},
["Bilgewater Junkhauler"] = {
471925,
},
["Fun-Size Flarendo"] = {
471933,
},
["Mega-Mecha Gorilla"] = {
471935,
},
["Crimson Mechasaur"] = {
471939,
},
["Professor Punch"] = {
471940,
},
["Mechagopher"] = {
471941,
},
["Wavebreaker Mechasaur"] = {
471942,
},
["Viridian Mechasaur"] = {
471944,
},
["Tiny Torq"] = {
471945,
},
["Iron Chick"] = {
471946,
},
["Ensemble: Astral Aspirant's Cloth Armor"] = {
471959,
},
["Ensemble: Astral Aspirant's Leather Armor"] = {
471960,
},
["Ensemble: Astral Aspirant's Mail Armor"] = {
471961,
},
["Ensemble: Astral Aspirant's Plate Armor"] = {
471962,
},
["Ensemble: Astral Gladiator's Death Knight Armor"] = {
471963,
},
["Ensemble: Astral Gladiator's Demon Hunter Armor"] = {
471964,
},
["Ensemble: Astral Gladiator's Druid Armor"] = {
471965,
},
["Ensemble: Astral Gladiator's Evoker Armor"] = {
471966,
},
["Ensemble: Astral Gladiator's Hunter Armor"] = {
471967,
},
["Ensemble: Astral Gladiator's Mage Armor"] = {
471968,
},
["Ensemble: Astral Gladiator's Monk Armor"] = {
471969,
},
["Ensemble: Astral Gladiator's Paladin Armor"] = {
471970,
},
["Ensemble: Astral Gladiator's Priest Armor"] = {
471971,
},
["Ensemble: Astral Gladiator's Rogue Armor"] = {
471972,
},
["Ensemble: Astral Gladiator's Shaman Armor"] = {
471973,
},
["Ensemble: Astral Gladiator's Warlock Armor"] = {
471974,
},
["Ensemble: Astral Gladiator's Warrior Armor"] = {
471975,
},
["Ensemble: Elite Astral Gladiator's Death Knight Armor"] = {
471976,
},
["Ensemble: Elite Astral Gladiator's Demon Hunter Armor"] = {
471977,
},
["Ensemble: Elite Astral Gladiator's Druid Armor"] = {
471978,
},
["Ensemble: Elite Astral Gladiator's Evoker Armor"] = {
471979,
},
["Ensemble: Elite Astral Gladiator's Hunter Armor"] = {
471980,
},
["Ensemble: Elite Astral Gladiator's Mage Armor"] = {
471981,
},
["Ensemble: Elite Astral Gladiator's Monk Armor"] = {
471982,
},
["Ensemble: Elite Astral Gladiator's Paladin Armor"] = {
471983,
},
["Ensemble: Elite Astral Gladiator's Priest Armor"] = {
471984,
},
["Ensemble: Elite Astral Gladiator's Rogue Armor"] = {
471985,
},
["Ensemble: Elite Astral Gladiator's Shaman Armor"] = {
471986,
},
["Ensemble: Elite Astral Gladiator's Warlock Armor"] = {
471987,
},
["Ensemble: Elite Astral Gladiator's Warrior Armor"] = {
471988,
},
["Arsenal: Forged Aspirant's Weapons"] = {
472010,
},
["Arsenal: Forged Gladiator's Weapons"] = {
472011,
},
["Arsenal: Elite Forged Gladiator's Weapons"] = {
472012,
},
["Arsenal: Prized Aspirant's Weapons"] = {
472013,
},
["Arsenal: Prized Gladiator's Weapons"] = {
472014,
},
["Arsenal: Elite Prized Gladiator's Weapons"] = {
472015,
},
["Undermine Stockpile"] = {
472017,
},
["Arsenal: Astral Aspirant's Weapons"] = {
472021,
},
["Arsenal: Astral Gladiator's Weapons"] = {
472022,
},
["Arsenal: Elite Astral Gladiator's Weapons"] = {
472023,
},
["Blood-B-Gone"] = {
1219478,
},
["Turbo-Drain 5000"] = {
472125,
},
["Astral Gladiator's Fel Bat"] = {
472157,
},
["Spotty"] = {
472194,
},
["Redeployment Module"] = {
1217281,
},
["Lunar Launcher"] = {
472253,
},
["add decor item test"] = {
472255,
},
["Living Rose"] = {
472439,
},
["Ensemble: Truly Heartfelt Shoulders"] = {
472477,
},
["Love Witch's Sweeper"] = {
472479,
},
["Silvermoon Sweeper"] = {
472487,
},
["Twilight Witch's Sweeper"] = {
472488,
},
["Sky Witch's Sweeper"] = {
472489,
},
["Hiring"] = {
472491,
472612,
472613,
472614,
},
["Ensemble: Sky Witch's Heartfelt Shoulders"] = {
472509,
},
["Ensemble: Twilight Witch's Heartfelt Shoulders"] = {
472514,
},
["Vantus Rune: Undermine"] = {
472516,
1222234,
1222239,
},
["Vantus Rune: Liberation of Undermine"] = {
472951,
},
["Marmaduke"] = {
472536,
},
["Cracker"] = {
472725,
},
["S4F3-T Inspection"] = {
472737,
},
["The Breaker's Song"] = {
472752,
},
["Slice into Bug Bits"] = {
472756,
},
["Container of Highly Profitable Sludge"] = {
472770,
},
["Crate of Somewhat Profitable Sludge"] = {
472772,
},
["Box of Lightly Profitable Sludge"] = {
472773,
},
["Utility: Void Tear"] = {
472869,
},
["G.R.A.V. Glove"] = {
472908,
},
["Burnnnn!"] = {
472989,
},
["Ensemble: Shining Vestments of the Heavens"] = {
473025,
},
["Ensemble: Radiant Vestments of the Heavens"] = {
473026,
},
["Corpse Cleaner"] = {
473069,
},
["[DNT] Blocker"] = {
1247021,
},
["Rock Hound Mica"] = {
473127,
},
["Soweezi's Vintage Waveshredder"] = {
473137,
},
["Rock-in-a-Bottle"] = {
473163,
},
["Bronze Goblin Waveshredder"] = {
473188,
},
["Wanderer Liu"] = {
473300,
},
["Pheromone Disperser"] = {
473353,
474034,
},
["Reconfiguring for Spell Casting"] = {
473400,
},
["Reconfiguring for Melee Combat"] = {
473401,
},
["G.O.L.E.M Jr."] = {
473407,
},
["Go-Go Juice"] = {
473434,
},
["Putrigill Stench"] = {
473468,
},
["Jani's Trashpile"] = {
473472,
},
["Nullbomb"] = {
473548,
},
["Meeksi Rufflefur"] = {
473739,
},
["Meeksi Softpaw"] = {
473741,
},
["Meeksi Rollingpaw"] = {
473743,
},
["Meeksi Teatuft"] = {
473744,
},
["Meeksi Brewthief"] = {
473745,
},
["Cobalt Clockwork Attire"] = {
473777,
},
["Golden Clockwork Attire"] = {
473778,
},
["Green Clockwork Attire"] = {
473779,
},
["Violet Clockwork Attire"] = {
473780,
},
["Aura of Zealotry"] = {
473810,
473813,
473819,
473823,
473828,
},
["Offensive: Aura of Zealotry"] = {
473811,
},
["Savage Alabaster Battle Turtle"] = {
473861,
},
["Green Clockwork Contraptions Collection"] = {
473926,
},
["Wind-Up Wuffi"] = {
473942,
},
["Wind-Up Woofer"] = {
473945,
},
["\"Ducky Friend\""] = {
473953,
},
["Kaja'Cola X-Treme"] = {
473977,
},
["Kaja'Cola X-Treme Mega-Can"] = {
473978,
},
["Multi-Pack of Kaja'Cola"] = {
473980,
},
["Prismatic Snapdragon"] = {
474086,
},
["Hallowfall Supply Cache"] = {
474100,
},
["Teal Snapdragon Treat"] = {
474103,
},
["Muddy Snapdragon Treat"] = {
474106,
},
["Inky Snapdragon Treat"] = {
474108,
},
["Kaja'Cola-braised Snapdragon Treat"] = {
474109,
},
["Storminfused Snapdragon Treat"] = {
474110,
},
["Royal Snapdragon Treat"] = {
474111,
},
["Crimson Snapdragon Treat"] = {
474112,
},
["Sandy Snapdragon Treat"] = {
474113,
},
["Call Galefeather"] = {
474121,
474650,
474651,
474652,
},
["Delver's Disguise"] = {
474420,
},
["Lunar Festival Attire"] = {
474638,
},
["Lunar Festival Attire - Pink"] = {
474639,
},
["Lunar Festival Attire - Purple"] = {
474640,
},
["Lunar Festival Attire - Teal"] = {
474641,
},
["Utility: Call Galefeather"] = {
474653,
},
["Unlock Grumpling"] = {
474688,
},
["Dr. Scrapheal"] = {
1213303,
1213431,
},
["Archivist's Codex"] = {
1213428,
},
["Funhouse Lens"] = {
1213432,
1214603,
},
["Goo-blin Grenade"] = {
1213437,
1214609,
},
["Glyph of the Twilight Pistol Shot"] = {
1213512,
1213581,
},
["Glyph of the Gilded Pistol Shot"] = {
1213514,
1213582,
},
["Glyph of the Admiral's Pistol Shot"] = {
1213515,
1213583,
},
["Glyph of the Ashvane Pistol Shot"] = {
1213517,
1213561,
},
["Automatic Footbomb Dispenser"] = {
1234022,
},
["Glyph of the Bloodsail Pistol Shot"] = {
1213584,
},
["Sacred Interpretation"] = {
1213974,
},
["22H Slicks"] = {
1213620,
},
["Delver's Starter Kit"] = {
1213630,
1246296,
1269869,
1298425,
},
["Delver's Cosmetic Surprise Bag"] = {
1213632,
1246295,
1269871,
1316982,
},
["Decorative Yard Flamingo"] = {
1213663,
},
["Add Decor 404 To Storage"] = {
1213697,
},
["Core Recycling Unit"] = {
1213757,
1213760,
1214704,
},
["Crackleroar"] = {
1213821,
},
["Skitterbite"] = {
1213831,
},
["Ensemble: Unkindled Waxweave Panoply"] = {
1213839,
},
["Ensemble: Myconic Shell"] = {
1213840,
},
["Ensemble: Chains of the Stygian Sea"] = {
1213842,
},
["Ensemble: Aegis of Hidden Stars"] = {
1213843,
},
["Arsenal: Hallowfall Weaponry"] = {
1213858,
},
["Teatuft Tamer"] = {
1213903,
},
["Fullbelly Rollingpaw"] = {
1213933,
},
["Hymn of Flame"] = {
1213975,
},
["Carrying Web Bomb"] = {
1214026,
},
["Storm-Singed Plunder"] = {
1214033,
},
["Combine Mega-Mecha Powers"] = {
1214131,
},
["The Jastor Diamond"] = {
1214161,
1214822,
},
["Stolen Goods"] = {
1214202,
1214231,
},
["Sacredite's Ledger"] = {
1214287,
},
["[DNT] Game Points"] = {
1214354,
},
["Ensemble: Rune Scribe's Vestments"] = {
1214435,
},
["Ensemble: Bloodscout Outfit"] = {
1214436,
},
["Ensemble: Hydraflayer Regalia"] = {
1214437,
},
["Ensemble: Tidecrasher Armor"] = {
1214438,
},
["Ensemble: Adventurous Lamplighter's Attire"] = {
1214439,
},
["Ensemble: Sacred Wayfarer's Attire"] = {
1214441,
},
["Ensemble: Paradise Beach Loungewear"] = {
1214443,
},
["Ensemble: Sun-Soaked Clothing"] = {
1214444,
},
["Ensemble: Rusty Bruiser's Outfit"] = {
1214445,
},
["Ensemble: Southsea Cruise Loungewear"] = {
1214446,
},
["Ensemble: Salvage Rig Garments"] = {
1214447,
},
["Ensemble: Awakened Ambassador's Uniform"] = {
1214450,
},
["Ensemble: Bilgeswabby's Garb"] = {
1214488,
},
["Ensemble: Pilfered Mariner's Garb"] = {
1214489,
},
["Ensemble: Salt-Stained Garb"] = {
1214490,
},
["Desk-in-a-Box"] = {
1214519,
},
["Dulux Bluesberry Blast"] = {
1214551,
1248417,
},
["Omega Oyster Outbreak"] = {
1214555,
1248415,
},
["Ultimate Orange O-pocalypse"] = {
1214556,
1248410,
},
["Supreme Mangoro Madness"] = {
1214574,
1248416,
},
["Kaja Classic Original Taste"] = {
1214575,
1248409,
},
["Turbulent Runekey"] = {
1214587,
},
["Cyclonic Runekey"] = {
1214588,
},
["Torrential Runekey"] = {
1214589,
},
["Whirling Runekey"] = {
1214592,
},
["Thunderous Runekey"] = {
1214593,
},
["Mechano-Core Amplifier"] = {
1214787,
},
["Nightfall Skyreaver"] = {
1214920,
},
["Blastmaster3000"] = {
1214939,
1214941,
},
["Ur'zul Fleshripper"] = {
1214940,
},
["Broodling of Sinestra"] = {
1214946,
},
["Copper-Maned Quilen"] = {
1214974,
},
["Mage Fire 11.1 Class Set 2pc"] = {
1215132,
},
["Mage Frost 11.1 Class Set 2pc"] = {
1215133,
},
["Mage Arcane 11.1 Class Set 2pc"] = {
1215136,
},
["Papa's Prized Putter"] = {
1215238,
},
["Ensemble: Vestments of the Twisted Grove"] = {
1215252,
},
["Ensemble: Twilight Zealot's Battleplate"] = {
1215261,
},
["Ensemble: Twilight Hunter's Guise"] = {
1215262,
},
["Ensemble: Twilight Acolyte's Regalia"] = {
1215263,
},
["Ensemble: Karabor Priest's Vestments"] = {
1215307,
},
["Ensemble: Shattrath Artificer's Regalia"] = {
1215310,
},
["Ensemble: Gorgrond Cragstalker's Hunting Gear"] = {
1215311,
},
["Ensemble: Shadowmoon Anchorite's Guardplate"] = {
1215314,
},
["Mech-Friend Maya"] = {
1215317,
},
["Priest Holy 11.1 Class Set 2pc"] = {
1215319,
},
["Ensemble:  Invasion Stalker's Guise"] = {
1215340,
},
["Ensemble:  Broken Shore Battlemender's Gear"] = {
1215342,
},
["Ensemble:  Drake Hunter's Kit"] = {
1215343,
},
["Ensemble: Drekirjar Warrior's Battlegear"] = {
1215344,
},
["Atomic Regoblinator"] = {
1215362,
},
["Present Cold Ones"] = {
1215364,
},
["Kaja'Cola Enthusiast"] = {
1215373,
},
["Suntouched Special Reserve"] = {
1219518,
},
["Archivist's Chassis"] = {
1215422,
},
["Awakened Supply Crate"] = {
1215461,
},
["Glittering Vault Shard"] = {
1215470,
},
["Priest Discipline 11.1 Class Set 2pc"] = {
1215500,
},
["Druid Restoration 11.1 Class Set 2pc"] = {
1215502,
},
["Paladin Holy 11.1 Class Set 2pc"] = {
1215533,
},
["Shaman Restoration 11.1 Class Set 2pc"] = {
1215538,
},
["Monk Mistweaver 11.1 Class Set 2pc"] = {
1215543,
},
["Evoker Preservation 11.1 Class Set 2pc"] = {
1215549,
},
["Imminently Exploding Fireworks"] = {
1215564,
},
["Cut the Wire!"] = {
1215566,
},
["Monk Mistweaver 11.1 Class Set 4pc"] = {
1215609,
},
["Evoker Preservation 11.1 Class Set 4pc"] = {
1215610,
},
["Shaman Restoration 11.1 Class Set 4pc"] = {
1215611,
},
["Paladin Holy 11.1 Class Set 4pc"] = {
1215613,
},
["Druid Restoration 11.1 Class Set 4pc"] = {
1215619,
},
["Priest Discipline 11.1 Class Set 4pc"] = {
1215621,
},
["Priest Holy 11.1 Class Set 4pc"] = {
1215623,
},
["Mage Arcane 11.1 Class Set 4pc"] = {
1215624,
},
["Mage Frost 11.1 Class Set 4pc"] = {
1215629,
},
["Mage Fire 11.1 Class Set 4pc"] = {
1215632,
},
["Hunter Marksmanship 11.1 Class Set 2pc"] = {
1215633,
},
["Hunter Beast Mastery 11.1 Class Set 2pc"] = {
1215634,
},
["Hunter Beast Mastery 11.1 Class Set 4pc"] = {
1215644,
},
["Hunter Marksmanship 11.1 Class Set 4pc"] = {
1215645,
},
["Shaman Elemental 11.1 Class Set 2pc"] = {
1215675,
},
["Shaman Elemental 11.1 Class Set 4pc"] = {
1215676,
},
["Warlock Affliction 11.1 Class Set 2pc"] = {
1215678,
},
["Warlock Demonology 11.1 Class Set 2pc"] = {
1215679,
},
["Warlock Destruction 11.1 Class Set 2pc"] = {
1215680,
},
["Warlock Destruction 11.1 Class Set 4pc"] = {
1215681,
},
["Warlock Demonology 11.1 Class Set 4pc"] = {
1215682,
},
["Warlock Affliction 11.1 Class Set 4pc"] = {
1215683,
},
["Evoker Devastation 11.1 Class Set 2pc"] = {
1215687,
},
["Evoker Augmentation 11.1 Class Set 2pc"] = {
1215689,
},
["Evoker Augmentation 11.1 Class Set 4pc"] = {
1215691,
},
["Evoker Devastation 11.1 Class Set 4pc"] = {
1215692,
},
["Druid Balance 11.1 Class Set 2pc"] = {
1215695,
},
["Druid Balance 11.1 Class Set 4pc"] = {
1215698,
},
["Priest Shadow 11.1 Class Set 2pc"] = {
1215702,
},
["Priest Shadow 11.1 Class Set 4pc"] = {
1215703,
},
["Paladin Retribution 11.1 Class Set 2pc"] = {
1215707,
},
["Paladin Retribution 11.1 Class Set 4pc"] = {
1215709,
},
["Shaman Enhancement 11.1 Class Set 2pc"] = {
1215710,
},
["Shaman Enhancement 11.1 Class Set 4pc"] = {
1215712,
},
["Warrior Arms 11.1 Class Set 2pc"] = {
1215713,
},
["Warrior Fury 11.1 Class Set 2pc"] = {
1215714,
},
["Warrior Fury 11.1 Class Set 4pc"] = {
1215715,
},
["Warrior Arms 11.1 Class Set 4pc"] = {
1215716,
},
["Monk Windwalker 11.1 Class Set 2pc"] = {
1215717,
},
["Monk Windwalker 11.1 Class Set 4pc"] = {
1215718,
},
["Rogue Assassination 11.1 Class Set 2pc"] = {
1215719,
},
["Rogue Outlaw 11.1 Class Set 2pc"] = {
1215720,
},
["Rogue Subtlety 11.1 Class Set 2pc"] = {
1215721,
},
["Rogue Subtlety 11.1 Class Set 4pc"] = {
1215722,
},
["Rogue Assassination 11.1 Class Set 4pc"] = {
1215724,
},
["Rogue Outlaw 11.1 Class Set 4pc"] = {
1215725,
},
["Death Knight Unholy 11.1 Class Set 2pc"] = {
1215726,
},
["Death Knight Frost 11.1 Class Set 2pc"] = {
1215727,
},
["Death Knight Unholy 11.1 Class Set 4pc"] = {
1215728,
},
["Death Knight Frost 11.1 Class Set 4pc"] = {
1215729,
},
["Hunter Survival 11.1 Class Set 2pc"] = {
1215730,
},
["Demon Hunter Havoc 11.1 Class Set 2pc"] = {
1215731,
},
["Necessary Sacrifice"] = {
1215732,
},
["Druid Feral 11.1 Class Set 2pc"] = {
1215734,
},
["Druid Feral 11.1 Class Set 4pc"] = {
1215735,
},
["Druid Guardian 11.1 Class Set 2pc"] = {
1215986,
},
["Paladin Protection 11.1 Class Set 2pc"] = {
1215987,
},
["Druid Guardian 11.1 Class Set 4pc"] = {
1215988,
},
["Paladin Protection 11.1 Class Set 4pc"] = {
1215989,
},
["Demon Hunter Vengeance 11.1 Class Set 2pc"] = {
1215990,
},
["Demon Hunter Vengeance 11.1 Class Set 4pc"] = {
1215991,
},
["Death Knight Blood 11.1 Class Set 2pc"] = {
1215992,
},
["Death Knight Blood 11.1 Class Set 4pc"] = {
1215993,
},
["Warrior Protection 11.1 Class Set 2pc"] = {
1215994,
},
["Warrior Protection 11.1 Class Set 4pc"] = {
1215995,
},
["Monk Brewmaster 11.1 Class Set 2pc"] = {
1215996,
},
["Monk Brewmaster 11.1 Class Set 4pc"] = {
1215997,
},
["Hunter Survival 11.1 Class Set 4pc"] = {
1216064,
},
["Ornaments of the Pearlescent Butterfly"] = {
1216097,
},
["Fireworks Hat"] = {
1216099,
},
["Particularly Bright Lightbulb"] = {
1216112,
},
["Ornaments of the Spring  Butterfly"] = {
1216148,
},
["Ornaments of the Blood Monarch"] = {
1216150,
},
["Ornaments of the Midnight Butterfly"] = {
1216152,
},
["Impotent Potable"] = {
1216158,
},
["Place Exploded Plunger"] = {
1216162,
},
["Durable Dice"] = {
1216185,
},
["Echo of N'Zoth"] = {
1216207,
1216213,
1216214,
},
["Plundered Artifacts"] = {
1216235,
},
["Distracting Floatmingo"] = {
1216285,
},
["Bashful Book"] = {
1216398,
},
["Sha-Warped Cloud Serpent"] = {
1216422,
},
["Sha-Warped Riding Tiger"] = {
1216430,
},
["Sha-Warped Tea Set"] = {
1216435,
},
["Apply Charged Armor Kit"] = {
1216517,
1216518,
1216519,
},
["Charged Armor Kit"] = {
1216520,
},
["Blazing Royal Fire Hawk"] = {
1216542,
},
["Merriment"] = {
1216564,
},
["Ratfang Toxin"] = {
1216603,
1216605,
},
["Suspicious Energy Drink"] = {
1216625,
},
["Set Up Camp"] = {
1216648,
1217505,
1278769,
},
["Abyssal Volt"] = {
1216712,
1216773,
},
["Landro's Loot Box Surprise"] = {
1216746,
},
["Burner Clock"] = {
1216749,
},
["BIG Burner Clock"] = {
1216761,
},
["A New Paint-Job"] = {
1216778,
1216779,
1216780,
1216782,
},
["Tagging Dart"] = {
1216851,
},
["Ominous Oil Residue"] = {
1216916,
},
["Add Decor 496 To Storage"] = {
1216931,
},
["Ethereal Energy"] = {
1217091,
},
["Prized Legend's Pennant"] = {
1217166,
},
["Add Decor 495 To Storage"] = {
1217177,
},
["Add Decor 497 To Storage"] = {
1217178,
},
["Collect Sturdy Wooden Chair"] = {
1217181,
},
["C.H.E.T.T. List"] = {
1217214,
1219241,
},
["11.1 Renown - Delves - Purchaseable Rare Delve Key - 2"] = {
1217225,
},
["11.1 Renown - Delves - Purchaseable Rare Delve Key - 1"] = {
1217226,
},
["Crimson Shreddertank"] = {
1217235,
},
["Lost Mare of the Maddening Faire"] = {
1217340,
},
["Lively Darkmoon Charger"] = {
1217341,
},
["Violet Darkmoon Charger"] = {
1217342,
},
["Snowy Darkmoon Charger"] = {
1217343,
},
["Zee's Thug Hotline"] = {
1217356,
1217829,
},
["Forest Dweller's Muddied Attire"] = {
1217517,
},
["Forest Dweller's Butterfly Attire"] = {
1217591,
},
["Forest Dweller's Blooming Attire"] = {
1217592,
},
["Forest Dweller's Rooted Attire"] = {
1217593,
},
["Add Decor 378 To Storage"] = {
1217678,
},
["The Big G"] = {
1217760,
},
["Experimental Goblin-FUEL Supplement"] = {
1217891,
},
["Collect Circular Woolen Rug"] = {
1217904,
},
["Add Decor 520 To Storage"] = {
1217909,
},
["Concealed Pistol"] = {
1217961,
},
["Shimmermist Free Runner"] = {
1217965,
},
["Pearlescent Butterfly"] = {
1217994,
},
["Ruby Butterfly"] = {
1218012,
},
["Spring Butterfly"] = {
1218013,
},
["Night Court Courier"] = {
1218014,
},
["Swabbie's Lockbox"] = {
1218030,
},
["Emerald Snail"] = {
1218069,
},
["Ensemble: Topsy Turvy Mask Set"] = {
1218079,
},
["Add Keystone Affix: Xal'atath's Bargain: Pulsar"] = {
1218110,
},
["Steamwheedle Cartel Banner"] = {
1218160,
},
["Blackwater Cartel Banner"] = {
1218161,
},
["Venture Co. Banner"] = {
1218162,
},
["Add Decor 373 To Storage"] = {
1218165,
},
["Add Decor 374 To Storage"] = {
1218166,
},
["Collect Three-Candle Wrought Iron Chandelier"] = {
1218167,
},
["Add Decor 379 To Storage"] = {
1218168,
},
["Collect Wrought Iron Floor Lamp"] = {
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
["Void-Scarred Gryphon"] = {
1218229,
},
["Deploy Mecha-Scrapper"] = {
1218259,
},
["Bugbrain"] = {
1218293,
},
["Noggenfogger Select UP"] = {
1218297,
},
["Noggenfogger Select DOWN"] = {
1218300,
},
["Prototype Auto-Advertiser"] = {
1218301,
},
["Void-Forged Stallion"] = {
1218305,
},
["Void-Scarred Pack Mother"] = {
1218306,
},
["Void-Scarred Windrider"] = {
1218307,
},
["Electropuncture Test Model"] = {
1218310,
},
["Noggenfogger Select FRESH"] = {
1218311,
},
["Ny'alothan Shadow Worm"] = {
1218314,
},
["Corruption of the Aspects"] = {
1218316,
},
["Void-Crystal Panther"] = {
1218317,
1226650,
},
["Ensemble: Cloak of Infinite Potential"] = {
1218357,
},
["Eye of Chaos"] = {
1218378,
},
["Void-Scarred Parrot"] = {
1218379,
},
["Void-Scarred Scorpid"] = {
1218381,
},
["Void-Scarred Tallstrider Chick"] = {
1218383,
},
["Add Decor 521 To Storage"] = {
1218384,
},
["[DNT] Diluted Potion of Celerity [Do Not Use]"] = {
1218387,
},
["Mysterious Celerity"] = {
1218388,
},
["[DNT] Concentrated Potion of Celerity [Do Not Use]"] = {
1218389,
},
["Marked as Prey"] = {
1218405,
},
["Throwin' Sawblade"] = {
1218412,
},
["Authentic Undermine Clam Chowder"] = {
1218414,
},
["Personal Fishing Barge"] = {
1218420,
},
["Storefront-in-a-Box"] = {
1218435,
},
["Machine Gob's Iron Grin"] = {
1218442,
},
["[DNT] Diluted Potion of Swiftstrike [Do Not Use]"] = {
1218453,
},
["Mysterious Swiftstrike"] = {
1218454,
},
["[DNT] Concentrated Potion of Swiftstrike [Do Not Use]"] = {
1218456,
},
["[DNT] Diluted Potion of Tenacity [Do Not Use]"] = {
1218496,
},
["Mysterious Tenacity"] = {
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
["Undermine Clam"] = {
1218567,
},
["Bloodstones"] = {
1218698,
},
["Never Stop Blowing Up"] = {
1218712,
},
["Improvised Seaforium Pacemaker"] = {
1218714,
},
["K.U.-J.O.'s Flame Vents"] = {
1218716,
1219410,
},
["Ensemble: Regalia of the Chosen Dead"] = {
1218718,
1218719,
1218720,
1218721,
},
["Ensemble: Regalia of Everburning Knowledge"] = {
1218739,
1218740,
1218741,
1218742,
},
["Ensemble: Vestments of the Purifier"] = {
1218743,
1218744,
1218745,
1218746,
},
["Ensemble: Legacy of Azj'aqir"] = {
1218747,
1218748,
1218749,
1218750,
},
["Ensemble: Vestment of Second Sight"] = {
1218751,
1218752,
1218753,
1218754,
},
["Ensemble: Garb of the Astral Warden"] = {
1218755,
1218756,
1218757,
1218758,
},
["Ensemble: Vestments of Enveloped Dissonance"] = {
1218759,
1218760,
1218761,
1218762,
},
["Ensemble: Doomblade Battlegear"] = {
1218763,
1218764,
1218765,
1218766,
},
["Ensemble: Eagletalon Battlegear"] = {
1218767,
1218768,
1218769,
1218770,
},
["Ensemble: Regalia of Shackled Elements"] = {
1218771,
1218772,
1218773,
1218774,
1218775,
},
["Ensemble: Dreadwyrm Battleplate"] = {
1218776,
1218777,
1218778,
1218779,
},
["Ensemble: Battleplate of the Highlord"] = {
1218780,
1218781,
1218782,
1218783,
},
["Ensemble: Warplate of the Obsidian Aspect"] = {
1218784,
1218785,
1218786,
1218787,
},
["Ensemble: Regalia of the Arcane Tempest"] = {
1218788,
1218789,
1218790,
1218791,
},
["Ensemble: Vestments of Blind Absolution"] = {
1218792,
1218793,
1218794,
1218795,
},
["Ensemble: Diabolic Raiment"] = {
1218796,
1218797,
1218798,
1218799,
},
["Ensemble: Demonbane Armor"] = {
1218800,
1218801,
1218802,
1218803,
},
["Ensemble: Stormheart Raiment"] = {
1218804,
1218805,
1218806,
1218807,
},
["Ensemble: Xuen's Battlegear"] = {
1218808,
1218809,
1218810,
1218811,
},
["Ensemble: Fanged Slayer's Armor"] = {
1218812,
1218813,
1218814,
1218815,
},
["Ensemble: Wildstalker Armor"] = {
1218816,
1218817,
1218818,
1218819,
},
["Ensemble: Regalia of the Skybreaker"] = {
1218820,
1218821,
1218822,
1218823,
},
["Ensemble: Gravewarden Armaments"] = {
1218824,
1218825,
1218826,
1218827,
},
["Ensemble: Radiant Lightbringer Armor"] = {
1218828,
1218829,
1218830,
1218831,
},
["Ensemble: Titanic Onslaught Armor"] = {
1218832,
1218833,
1218834,
1218835,
},
["Ensemble: Runebound Regalia"] = {
1218836,
1218837,
1218838,
1218839,
},
["Ensemble: Gilded Seraph's Raiment"] = {
1218840,
1218841,
1218842,
1218843,
},
["Ensemble: Grim Inquisitor's Regalia"] = {
1218844,
1218845,
1218846,
1218847,
},
["Ensemble: Felreaper Vestments"] = {
1218848,
1218849,
1218850,
1218851,
},
["Ensemble: Bearmantle Battlegear"] = {
1218852,
1218853,
1218854,
1218855,
},
["Ensemble: Chi-Ji's Battlegear"] = {
1218856,
1218857,
1218858,
1218859,
},
["Ensemble: Regalia of the Dashing Scoundrel"] = {
1218860,
1218861,
1218862,
1218863,
},
["Ensemble: Serpentstalker Guise"] = {
1218864,
1218865,
1218866,
1218867,
},
["Ensemble: Garb of Venerated Spirits"] = {
1218868,
1218869,
1218870,
1218871,
},
["Ensemble: Dreadwake Armor"] = {
1218872,
1218873,
1218874,
1218875,
},
["Ensemble: Light's Vanguard Battleplate"] = {
1218876,
1218877,
1218878,
1218879,
},
["Ensemble: Juggernaut Battlegear"] = {
1218880,
1218881,
1218882,
1218883,
},
["Ensemble: Vileweave Vestments"] = {
1218884,
},
["Ensemble: Netherfiend Battlegear"] = {
1218885,
},
["Ensemble: Ered'ruin Scalemail"] = {
1218886,
},
["Ensemble: Xorothian Plate Armor"] = {
1218887,
},
["Ensemble: Vestments of the Manasinged"] = {
1218888,
},
["Ensemble: Seawitch's Terrorcloth"] = {
1218889,
},
["Ensemble: Moonfall Robes"] = {
1218890,
},
["Ensemble: Battlegear of the Dreadhide Stalker"] = {
1218891,
},
["Ensemble: Nighthide Coat"] = {
1218892,
},
["Ensemble: Ambervale Bonehide"] = {
1218893,
},
["Ensemble: Chains of Nightmare's Embrace"] = {
1218894,
},
["Ensemble: Chains of Helheim"] = {
1218895,
},
["Ensemble: Darkwatcher Bindings"] = {
1218896,
},
["Ensemble: Suramar Silver Plating"] = {
1218897,
},
["Ensemble: Jandvik Diver's Metal"] = {
1218898,
},
["Ensemble: Leyline Defender's Sunplate Armor"] = {
1218899,
},
["Ensemble: Vesture of Borrowed Souls"] = {
1218900,
},
["Ensemble: Sanguine Oath Vestments"] = {
1218901,
},
["Ensemble: Raiment of Night Eternal"] = {
1218902,
},
["Ensemble: Bindings of Hungering Flesh"] = {
1218903,
},
["Ensemble: Thirsting Hides"] = {
1218904,
},
["Ensemble: Guise of the Nightstalker"] = {
1218905,
},
["Ensemble: Armor of the Skyfather's Chosen"] = {
1218906,
},
["Ensemble: Ravensteel Mail"] = {
1218907,
},
["Ensemble: Scalemail of Devouring Night"] = {
1218908,
},
["Ensemble: Honorforged Valorplate"] = {
1218909,
},
["Ensemble: Bloodforged Battleplate"] = {
1218910,
},
["Ensemble: Nightforged Felplate"] = {
1218911,
},
["Ensemble: Verdant Dreamscribed Robes"] = {
1218912,
},
["Ensemble: Blazing Dreamscribed Robes"] = {
1218913,
},
["Ensemble: Dreamwatcher Vestments"] = {
1218914,
},
["Ensemble: Dreamseeker Vestments"] = {
1218915,
},
["Ensemble: Nightrune Robes"] = {
1218916,
},
["Ensemble: Earthrune Robes"] = {
1218917,
},
["Ensemble: Skyrune Robes"] = {
1218918,
},
["Ensemble: Slayer's Golden Scarguards"] = {
1218919,
},
["Ensemble: Slayer's Silver Scarguards"] = {
1218920,
},
["Ensemble: Fel-Bloodied Battlegear"] = {
1218921,
},
["Ensemble: Searaider's Battlegarb"] = {
1218922,
},
["Ensemble: Gladeraider's Battlegarb"] = {
1218923,
},
["Ensemble: Skyborne Brigandine"] = {
1218926,
},
["Ensemble: Seaborne Brigandine"] = {
1218928,
},
["Ensemble: Jarl's Battlescales"] = {
1218929,
},
["Ensemble: Emerald Drake Hunter's Kit"] = {
1218930,
},
["Ensemble: Ruby Drake Hunter's Kit"] = {
1218931,
},
["Ensemble: Fel-Marked Scales"] = {
1218932,
},
["Ensemble: Sunborne Runemail"] = {
1218933,
},
["Ensemble: Highpeak Dragonscale"] = {
1218934,
},
["Ensemble: Dreamweald Dragonscale"] = {
1218935,
},
["Ensemble: Earthbreaker Dragonscale"] = {
1218936,
},
["Ensemble: Firewurm Dragonscale"] = {
1218937,
},
["Ensemble: Jarl's Battlehorns"] = {
1218939,
},
["Ensemble: Storm Champion's Warharness"] = {
1218940,
},
["Ensemble: Val'kyr's Warharness"] = {
1218941,
},
["Ensemble: Dream Defender's Emerald Guardplate"] = {
1218942,
},
["Ensemble: Winged Plate of the Valhalas Champion"] = {
1218943,
},
["Ensemble: Argussian Demonsbane Armor"] = {
1218944,
},
["Ensemble: Stygian Hides"] = {
1218945,
},
["Ensemble: Vestments of Eredathian Sacrifice"] = {
1218946,
},
["Ensemble: Antoran Guard's Golden Battleplate"] = {
1218947,
},
["Ensemble: Heritage of the Lightforged - Holy Gold"] = {
1218949,
},
["Ensemble: Heritage of the Lightforged - Hologemmed"] = {
1218950,
},
["Ensemble: Heritage of the Lightforged - Crimson Vengeance"] = {
1218951,
},
["Ensemble: Heritage of the Shal'dorei - Vineyard Red"] = {
1218952,
},
["Ensemble: Regalia of the Hrydshal Runespeaker"] = {
1218953,
},
["Ensemble: Crescent Vale Raiment"] = {
1218954,
},
["Ensemble: Wine-dark Royal Robes"] = {
1218955,
},
["Ensemble: Leyline Scholar's Regalia"] = {
1218956,
},
["Ensemble: Highmountain Hides"] = {
1218957,
},
["Ensemble: Haustvelt Leathers"] = {
1218958,
},
["Ensemble: Sablehide Vestments"] = {
1218959,
},
["Ensemble: Llothien Prowler's Kit"] = {
1218960,
},
["Ensemble: Dreadthorn Battlegear"] = {
1218961,
},
["Ensemble: Scales of Remembered Eternity"] = {
1218962,
},
["Ensemble: Stormborn Laminar Armor"] = {
1218963,
},
["Ensemble: Highmountain Riverscales"] = {
1218964,
},
["Ensemble: Thunderpeak Boneguards"] = {
1218965,
},
["Ensemble: Nar'thalas Graduate's Trim"] = {
1218966,
},
["Ensemble: Kal'delar Battleplate"] = {
1218967,
},
["Ensemble: Vrykul Funereal Regalia"] = {
1218968,
},
["Ensemble: Doomsinger's Cloth Armor"] = {
1218969,
},
["Ensemble: Arinor Keeper's Leather Armor"] = {
1218970,
},
["Ensemble: Oronaar Disciple's Mail Armor"] = {
1218971,
},
["Ensemble: Praetorium Guard's Plate Armor"] = {
1218972,
},
["Ensemble: Riven Priesthood Regalia"] = {
1218973,
},
["Ensemble: Lunarblight Leathers"] = {
1218974,
},
["Ensemble: Shrinebreaker's Battlegear"] = {
1218975,
},
["Ensemble: Moonshatter Warplate"] = {
1218976,
},
["Ensemble: Stygian Silks"] = {
1218977,
},
["Ensemble: Garothi Battleplate"] = {
1218978,
},
["Mudborne"] = {
1219102,
},
["Gigazap's Zap-Cap"] = {
1219103,
},
["Darkfuse Medichopper"] = {
1220488,
1220605,
},
["Scourge of the Aspects"] = {
1219265,
},
["Garbagemancer's Last Resort"] = {
1219294,
1219296,
},
["Collect Ornate Stonework Fireplace"] = {
1219380,
},
["Add Decor 81 To Storage"] = {
1219381,
},
["Add Decor 386 To Storage"] = {
1219437,
},
["Frumpy Softpaw"] = {
1219626,
},
["\"Fireproof\" Punch"] = {
1219656,
},
["\"Shockproof\" Soda"] = {
1219665,
},
["Spotted Black Riding Goat"] = {
1219705,
},
["Collect Orgrimmar Interior Narrow Wall"] = {
1220524,
},
["Collect Orgrimmar Interior Doorway"] = {
1220525,
},
["Collect Orgrimmar Interior Wall"] = {
1220526,
},
["Collect Orgrimmar Round Interior Pillar"] = {
1220575,
},
["Collect Orgrimmar Square Interior Pillar"] = {
1220576,
},
["Collect Stormwind Interior Pillar"] = {
1220599,
},
["Collect Stormwind Interior Narrow Wall"] = {
1220600,
},
["Collect Stormwind Interior Wall"] = {
1220601,
},
["Collect Stormwind Interior Doorway"] = {
1220603,
},
["Can of Amps"] = {
1220620,
},
["Bottle of Invisibility"] = {
1220621,
},
["Vial of Healing"] = {
1220625,
},
["11.1.5 Repeatable Event - Dastardly Duos - Potion - Goblet"] = {
1220629,
},
["Identity Scan"] = {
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
["Explosive Hearthstone"] = {
1220729,
},
["Mysterious Revivification"] = {
1220736,
},
["Take-Home Torq"] = {
1220759,
},
["Take-Home Flarendo"] = {
1220768,
},
["Finder's Fee"] = {
1220833,
1220837,
1220838,
1220839,
},
["Craboom"] = {
1220834,
},
["Gallagio Pipeline Rerouter"] = {
1220840,
},
["Mysterious Conflagration"] = {
1220872,
},
["Mysterious Systemshock"] = {
1220895,
},
["Add Decor 562 To Storage"] = {
1220986,
},
["Gallagio Highroller's Boomstone"] = {
1220989,
},
["Mysterious Frostbound"] = {
1220992,
},
["Mysterious Tremorshards"] = {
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
["Conqueror's Prized Varnish"] = {
1221088,
},
["Conqueror's Prized Lacquer"] = {
1221091,
},
["Resplendent K'arroc"] = {
1221132,
},
["Ringing Ritual Mud"] = {
1221145,
},
["Prototype A.S.M.R."] = {
1221155,
},
["Surge of Mysterious Wisdom"] = {
1221184,
},
["Zo'kita Safety Gear"] = {
1221202,
},
["Severed Threads Commendation"] = {
1221237,
1238127,
1259728,
},
["Ensemble: Smartest in Town"] = {
1221358,
},
["Undermine Supply Crate"] = {
1221382,
},
["Feeling Lucky"] = {
1221429,
1243749,
},
["Ensemble: Slickest in Town"] = {
1221443,
},
["Ensemble: Craftiest in Town"] = {
1221444,
},
["Ensemble: Toughest in Town"] = {
1221445,
},
["Lightspire Spear"] = {
1221696,
1221748,
},
["Enterprising Shreddertank"] = {
1221694,
},
["Attire of the Woodland Raccoon"] = {
1222040,
},
["Woodland Attire of the Grey Wolf"] = {
1222041,
},
["Attire of the Swift Fox"] = {
1222043,
},
["Attire of the Gilneas Fox"] = {
1222045,
},
["Refurbished Rocket Glider"] = {
1222357,
},
["NEW Goblin Hot Potato"] = {
1222637,
},
["Unarmed Fighting Stance"] = {
1222727,
},
["Armed Fighting Stance"] = {
1222733,
},
["Magical Fighting Stance"] = {
1222740,
},
["Grappling Fighting Stance"] = {
1222744,
},
["Score Counter"] = {
1222751,
},
["Remove Score Point"] = {
1222754,
},
["Add Score Point"] = {
1222757,
},
["Disposable Hotdog"] = {
1222833,
},
["Single-Use Grill"] = {
1222834,
},
["Disposable Hamburger"] = {
1222835,
},
["Undermine Crate"] = {
1222837,
},
["Collectible Pineappletini Mug"] = {
1222839,
},
["Half-Eaten Takeout"] = {
1222840,
},
["Limited Edition Rocket Bobber"] = {
1222880,
},
["Artisan Beverage Goblet Bobber"] = {
1222884,
},
["Organically-Sourced Wellington Bobber"] = {
1222888,
},
["Sea's Bounty"] = {
1227082,
},
["Freya's Dreams"] = {
1222954,
},
["Mimiron's Zoomrockets"] = {
1222955,
},
["Pascal the Wonder Pup"] = {
1222968,
},
["Vermin Attuned Optic-Visualizer"] = {
1222969,
},
["Ensemble: Stormstout's Collection"] = {
1223019,
},
["Gallagio Loyalty Rewards Card"] = {
1223041,
},
["Terror of the Wastes"] = {
1223187,
},
["Terror of the Night"] = {
1223191,
},
["Plant Midnight Seed"] = {
1223244,
},
["Offering Weapon"] = {
1223258,
},
["Treatise of the Council's Wisdom"] = {
1223471,
},
["\"Harmless\" Sniper Dislodger XL"] = {
1223510,
},
["Felstone"] = {
1223534,
},
["Voidglass Contaminant"] = {
1223542,
},
["Binding Agent"] = {
1223543,
},
["Foreboding Beaker"] = {
1223544,
},
["Silken Offering"] = {
1223545,
},
["Yearning Cursemark"] = {
1223546,
},
["Exquisite Painting"] = {
1223555,
},
["Heartstop Dagger"] = {
1223563,
},
["Felwyrm Egg"] = {
1223569,
},
["Skrog Tooth"] = {
1223600,
},
["Light's Summons"] = {
1227749,
},
["Call Out"] = {
1223627,
},
["Hallowed Tome of the Abbot"] = {
1223886,
},
["Hallowed Tome of the Zealot"] = {
1223899,
},
["Hallowed Tome of the Crusader"] = {
1223902,
},
["Hallowed Tome of the Cleric"] = {
1223904,
},
["Devout"] = {
1223952,
},
["Watering Parched Snake"] = {
1223969,
},
["Ensemble: Junkreaver's Plates"] = {
1224030,
},
["Ensemble: Blastborne Armament"] = {
1224035,
},
["Ensemble: Nitroclad Loadout"] = {
1224038,
},
["Ensemble: Noxious Injector Harness"] = {
1224040,
},
["Arsenal: Undermine Weaponry"] = {
1224041,
},
["Delver's Mana-Skimmer"] = {
1224048,
},
["Glyph of the Strix"] = {
1234336,
1234338,
},
["Ensemble: Stormstout's Sha-Warped Collection"] = {
1224080,
},
["Refulgent Whetstone"] = {
1224328,
1224331,
},
["Refulgent Weightstone"] = {
1224332,
1224333,
},
["Refulgent Razorstone"] = {
1224334,
1224335,
},
["Refulgent Repair Hammer"] = {
1224338,
},
["Soothing Agitated Snakes"] = {
1224356,
},
["Cut of the Curseblade"] = {
1224456,
},
["Shadow Quake"] = {
1224457,
},
["Shadowalker's Aegis"] = {
1224459,
},
["One of the Devout"] = {
1234212,
},
["Tock the Clocker Spaniel"] = {
1224569,
},
["Plant Glowing Resilient Seed"] = {
1224738,
},
["Plant Primal Resilient Seed"] = {
1224758,
},
["Plant Wild Resilient Seed"] = {
1224759,
},
["Necklace of the Devout"] = {
1224775,
},
["Faol's Blessing"] = {
1224826,
},
["Void-Touched Fragment"] = {
1224856,
1224917,
},
["Soulbreaker's Sigil"] = {
1224870,
},
["Arathor Minister's Receptacle"] = {
1224902,
},
["Lesser Rune of Twilight Devastation"] = {
1225074,
},
["Malefic Excerpt"] = {
1225126,
},
["Excerpt on Dark Summons"] = {
1225232,
},
["Excerpt on Sacrificial Rituals"] = {
1225233,
},
["Excerpt on Prophetic Death"] = {
1225234,
},
["Coldflame Battlegear"] = {
1225236,
},
["Lavaborn Emerald Attire"] = {
1225238,
},
["Lavaborn Battleplate"] = {
1225239,
},
["Lavaborn Citrine Attire"] = {
1225242,
},
["Warping Wise"] = {
1235207,
},
["Fishing Journal - Looted - Learn - Entry"] = {
1225292,
},
["Open Neighborhood Charter"] = {
1225512,
},
["11.2 Renown - Delves - Purchasable Rare Delve Key - 1"] = {
1225596,
},
["Lightbloom Energy"] = {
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
["Potion of Invulnerability"] = {
1225843,
},
["Greater Rune of the Echoing Void"] = {
1225873,
},
["Majestic Eversong Lure"] = {
1226226,
},
["Majestic Zul'Aman Lure"] = {
1226227,
},
["Majestic Harandar Lure"] = {
1226228,
},
["Majestic Voidstorm Lure"] = {
1226229,
},
["Grand Beast Lure"] = {
1226230,
},
["Arcane Timepiece"] = {
1226081,
},
["Chrono Corsair"] = {
1226144,
},
["Lucky Loa Lure"] = {
1226157,
1237964,
},
["Amani Angler's Ward"] = {
1226159,
1237919,
},
["Blood Hunter Lure"] = {
1235486,
1237974,
},
["Ominous Octopus Lure"] = {
1226161,
1237965,
},
["Quel'dorei Medley"] = {
1259657,
},
["Blooming Feast"] = {
1259656,
},
["Harandar Celebration"] = {
1259658,
},
["Argentleaf Tea"] = {
1226194,
},
["Battle for Azeroth Timewalking Marker"] = {
1226276,
},
["Devouring Runt"] = {
1226298,
},
["Thrrrdgl"] = {
1226305,
},
["Commendation of the Order of Embers"] = {
1226352,
},
["Commendation of Proudmoore Admiralty"] = {
1226353,
},
["Commendation of Storm's Wake"] = {
1226356,
},
["Commendation of the 7th Legion"] = {
1226361,
},
["Commendation of the Waveblade Ankoan"] = {
1226379,
},
["Commendation of Talanji's Expedition"] = {
1226390,
},
["Commendation of the Voldunai"] = {
1226391,
},
["Commendation of the Honorbound"] = {
1226392,
},
["Commendation of the Zandalari Empire"] = {
1226399,
},
["Commendation of the Unshackled"] = {
1226400,
},
["Commendation of the Champions of Azeroth"] = {
1226403,
},
["Commendation of the Tortollan Seekers"] = {
1226405,
},
["Commendation of the Rustbolt Resistance"] = {
1226410,
},
["Ada the Sweetest"] = {
1226412,
},
["Commendation of the Uldum Accord"] = {
1226419,
},
["Radiant Imperial Lynx"] = {
1226421,
},
["Collect Moon-Blessed Storage Crate"] = {
1226470,
},
["Add Decor 674 To Storage"] = {
1226471,
},
["Collect Cenarion Privacy Screen"] = {
1226472,
},
["Collect Deluxe Val'sharah Bed"] = {
1226473,
},
["Collect Cenarion Rectangular Rug"] = {
1226474,
},
["[DNT] [AUTOGEN] Collect Cenarion Round Rug - do not use - new asset"] = {
1226475,
},
["Collect Kaldorei Desk"] = {
1226476,
},
["Spring Harvesthog"] = {
1226511,
},
["Enchanted Woodland Wanderer"] = {
1226531,
},
["Winter Harvesthog"] = {
1226532,
},
["Autumn Harvesthog"] = {
1226533,
},
["Arcane Override"] = {
1226724,
},
["Coldflame Cormaera"] = {
1226740,
},
["Weechi"] = {
1226743,
},
["Hallowed Tome"] = {
1226749,
},
["Prophet's Great Raven"] = {
1226760,
},
["Snap Lightwood Splinter"] = {
1226825,
},
["Felborn Cormaera"] = {
1226851,
},
["Molten Cormaera"] = {
1226855,
},
["Lavaborn Cormaera"] = {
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
["Collect Reliquary Telescope"] = {
1226898,
},
["Mister Mans"] = {
1226942,
},
["Archmage's Great Raven"] = {
1226983,
},
["Dastardly Banner"] = {
1227030,
},
["Winner's Podium"] = {
1227063,
},
["Spicy Mean-Ball"] = {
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
["Void Lure"] = {
1227158,
},
["Collect Wrought Iron Chandelier"] = {
1227187,
},
["Herald of Sa'bak"] = {
1227192,
},
["Greater Rune of Infinite Stars"] = {
1227206,
},
["Sa'bak's Blessed"] = {
1227251,
},
["Greater Rune of Gushing Wound"] = {
1227288,
},
["Greater Rune of the Twisted Appendage"] = {
1227294,
},
["Greater Rune of the Void Ritual"] = {
1227311,
},
["Voidspawn"] = {
1250138,
},
["Flame's Radiance Banner"] = {
1227383,
},
["Summon Khaz Algar Orphan"] = {
1227498,
},
["Questionable Tentacle"] = {
1227612,
},
["Shadow Dispeller"] = {
1227652,
},
["Add Decor 744 To Storage"] = {
1227716,
},
["Reforge Nemesis Mask"] = {
1227781,
},
["Collect Wooden Mug"] = {
1227826,
},
["Collect Dornic Mine and Cheese Platter"] = {
1227834,
},
["Collect Open Tome of Twilight Nihilism"] = {
1227842,
},
["Collect Tome of Twilight Nihilism"] = {
1227844,
},
["Collect Well-Lit Incontinental Loveseat"] = {
1227997,
},
["Collect Well-Lit Incontinental Couch"] = {
1227998,
},
["Runic Warhorn"] = {
1228128,
},
["Ancient Bell of Ceaseless Ringing"] = {
1228183,
},
["Cursed Bell of Endless Ringing"] = {
1228200,
},
["Ensemble: Spiritbringer Attire"] = {
1228299,
},
["Ensemble: Soulbringer Attire"] = {
1228320,
},
["Ensemble: Spiritrune Attire"] = {
1228323,
},
["Ensemble: Soulrune Attire"] = {
1228326,
},
["Arsenal: Spirit-Touched Collection"] = {
1228332,
},
["Arsenal: Soul-Touched Collection"] = {
1228334,
},
["Pure Energizing Fiber"] = {
1228338,
},
["Pure Precise Fiber"] = {
1228342,
},
["Pure Dexterous Fiber"] = {
1228343,
},
["Pure Chronomantic Fiber"] = {
1228344,
},
["Void-Scarred Lynx"] = {
1228865,
},
["Sunfire Silk Lining"] = {
1228960,
1241711,
},
["Arcanoweave Lining"] = {
1228961,
1283697,
},
["Elegant Artisan's Alchemy Coveralls"] = {
1228962,
},
["Elegant Artisan's Cooking Hat"] = {
1228963,
},
["Elegant Artisan's Enchanting Hat"] = {
1228964,
},
["Elegant Artisan's Fishing Hat"] = {
1228965,
},
["Elegant Artisan's Herbalism Hat"] = {
1228966,
},
["Elegant Artisan's Tailoring Robe"] = {
1228967,
},
["Sunfire Silk Spellthread"] = {
1228974,
1229437,
1229442,
},
["Arcanoweave Spellthread"] = {
1228975,
1229453,
1229454,
},
["Bright Linen Spellthread"] = {
1229456,
1229457,
},
["Sunfire Sash"] = {
1228987,
1241503,
},
["Arcanoweave Cord"] = {
1228988,
1241529,
},
["Thalassian Competitor's Cloth Bands"] = {
1228989,
},
["Thalassian Competitor's Cloth Cloak"] = {
1228990,
},
["Thalassian Competitor's Cloth Gloves"] = {
1228991,
},
["Thalassian Competitor's Cloth Hood"] = {
1228992,
},
["Thalassian Competitor's Cloth Leggings"] = {
1228993,
},
["Thalassian Competitor's Cloth Sash"] = {
1228994,
},
["Thalassian Competitor's Cloth Shoulderpads"] = {
1228995,
},
["Thalassian Competitor's Cloth Treads"] = {
1228996,
},
["Thalassian Competitor's Cloth Tunic"] = {
1228997,
},
["Silvermoon Curtains"] = {
1229000,
},
["Lush Telogrus Carpet"] = {
1229001,
},
["Luxurious Silvermoon Lounge Cushion"] = {
1229002,
},
["Plush Silvermoon Bed"] = {
1229003,
},
["Collect Forsaken Round Rug"] = {
1229067,
},
["Bloodguard Fel Bat"] = {
1229264,
},
["Bloodhunter Fel Bat"] = {
1229276,
},
["Risen Fel Bat"] = {
1229278,
},
["Ashplague Fel Bat"] = {
1229283,
},
["Forgotten Fel Bat"] = {
1229286,
},
["Wretched Fel Bat"] = {
1229288,
},
["Courier Lynx"] = {
1229295,
},
["Tidbit"] = {
1229381,
},
["Morsel"] = {
1229382,
},
["Thalassian Competitor's Sword"] = {
1229630,
},
["Thalassian Competitor's Greatsword"] = {
1229631,
},
["Thalassian Competitor's Skewer"] = {
1229632,
},
["Thalassian Competitor's Splitter"] = {
1229633,
},
["Thalassian Competitor's Bulwark"] = {
1229634,
},
["Thalassian Competitor's Maxim"] = {
1229635,
},
["Thalassian Competitor's Knife"] = {
1229636,
},
["Thalassian Competitor's Pickaxe"] = {
1229637,
},
["Thalassian Competitor's Plate Armguards"] = {
1229638,
},
["Thalassian Competitor's Plate Waistguard"] = {
1229639,
},
["Thalassian Competitor's Plate Pauldrons"] = {
1229640,
},
["Thalassian Competitor's Plate Helm"] = {
1229641,
},
["Thalassian Competitor's Plate Gauntlets"] = {
1229642,
},
["Thalassian Competitor's Plate Sabatons"] = {
1229643,
},
["Thalassian Competitor's Plate Greaves"] = {
1229644,
},
["Thalassian Competitor's Plate Breastplate"] = {
1229645,
},
["Magister's Valediction"] = {
1229647,
},
["Blood Knight's Warblade"] = {
1229648,
},
["Bloomforged Claw"] = {
1229649,
},
["Magister's Ritual Knife"] = {
1229650,
},
["Magister's Mana Sword"] = {
1229651,
},
["Blood Knight's Mercy"] = {
1229652,
},
["Blood Knight's Impetus"] = {
1229653,
},
["Magister's Cleaver"] = {
1229654,
},
["Bloomforged Greataxe"] = {
1229655,
},
["Voidflame Wheel"] = {
1229679,
},
["Boarhide Deathcycle Seat"] = {
1229680,
},
["Skull-Scythe Handlebars"] = {
1229682,
},
["Pulsing Void Crystal"] = {
1229690,
},
["Void-Forged Inline Four Engine"] = {
1229691,
},
["Deathcycle Exhaust System"] = {
1229702,
},
["Thalassian Competitor's Cloth Goggles"] = {
1229908,
},
["Thalassian Competitor's Leather Optics"] = {
1229909,
},
["Thalassian Competitor's Mail Visor"] = {
1229910,
},
["Thalassian Competitor's Plate Guard"] = {
1229911,
},
["Thalassian Competitor's Cloth Cuffs"] = {
1229912,
},
["Thalassian Competitor's Leather Bands"] = {
1229913,
},
["Thalassian Competitor's Mail Links"] = {
1229914,
},
["Thalassian Competitor's Plate Bindings"] = {
1229915,
},
["Lucky Keychain"] = {
1246298,
1246299,
},
["Kinetic Ankle Primers"] = {
1246302,
1246308,
},
["HU5H, Nonchalant Pup"] = {
1259648,
},
["B1P, Scorcher of Souls"] = {
1246309,
},
["Emergency Soul Link"] = {
1259644,
1259646,
},
["Thalassian Missive of Deftness"] = {
1230043,
},
["Thalassian Missive of Perception"] = {
1230044,
},
["Thalassian Missive of Finesse"] = {
1230045,
},
["Thalassian Missive of Crafting Speed"] = {
1230046,
},
["Thalassian Missive of Multicraft"] = {
1230047,
},
["Thalassian Missive of Resourcefulness"] = {
1230048,
},
["Thalassian Missive of Ingenuity"] = {
1230049,
},
["Vantus Rune: Radiant"] = {
1276340,
1276471,
},
["Contract: The Silvermoon Court"] = {
1230051,
1241690,
1241691,
},
["Contract: The Amani Tribe"] = {
1230052,
1241981,
1241984,
},
["Contract: The Hara'ti"] = {
1230053,
1241982,
1241985,
},
["Contract: The Singularity"] = {
1230054,
1241983,
1241986,
},
["Thalassian Competitor's Lamp"] = {
1230064,
},
["Thalassian Competitor's Staff"] = {
1230065,
},
["Thalassian Competitor's Pillar"] = {
1230066,
},
["Thalassian Competitor's Emblem"] = {
1230067,
},
["Thalassian Competitor's Insignia of Alacrity"] = {
1230068,
},
["Thalassian Competitor's Medallion"] = {
1230069,
},
["Gain Measure: Scrappiest"] = {
1230131,
},
["Gain Measure: Longest Survival Run"] = {
1230133,
},
["Gain Measure: Longest Time in Spotlights"] = {
1230134,
},
["Gain Measure: Most Yards Traveled"] = {
1230135,
},
["Gain Measure: Scrappy"] = {
1230136,
},
["Gain Measure: Current Survival Run Length"] = {
1230138,
},
["Gain Measure: Time in Spotlights"] = {
1230139,
},
["Gain Measure: Yards Traveled Last Match"] = {
1230140,
},
["Observer's Soul Fetters"] = {
1230281,
1230285,
1231065,
},
["Powerful Eversong Diamond"] = {
1230470,
},
["Telluric Eversong Diamond"] = {
1230471,
},
["Stoic Eversong Diamond"] = {
1230472,
},
["Indecipherable Eversong Diamond"] = {
1230473,
},
["Prismatic Focusing Iris"] = {
1230477,
1251906,
},
["Stabilizing Gemstone Bandolier"] = {
1230478,
1251905,
},
["Loa Worshiper's Band"] = {
1230479,
1251904,
},
["Signet of Azerothian Blessings"] = {
1230487,
1251902,
},
["Thalassian Phoenix Torque"] = {
1230488,
1251815,
},
["Sin'dorei Enchanter's Crystal"] = {
1230495,
},
["Sin'dorei Jeweler's Loupes"] = {
1230496,
},
["Improved Right-Handed Magnifying Glass"] = {
1230497,
},
["Sin'dorei Scribe's Spectacles"] = {
1230498,
},
["Monologuer's Chalice"] = {
1235258,
},
["Determined Heliotrope"] = {
1230500,
},
["Cognitive Heliotrope"] = {
1230501,
},
["Enduring Heliotrope"] = {
1230502,
},
["Thalassian Competitor's Signet"] = {
1230503,
},
["Thalassian Competitor's Amulet"] = {
1230504,
},
["Niblet"] = {
1230550,
},
["Pack of Runed Ethereal Crests"] = {
1230660,
},
["Satchel of Carved Ethereal Crests"] = {
1230662,
},
["Pouch of Weathered Ethereal Crests"] = {
1230663,
},
["Glorious Cluster of Gilded Ethereal Crests"] = {
1230665,
},
["Celebratory Pack of Runed Ethereal Crests"] = {
1230667,
},
["Triumphant Satchel of Carved Ethereal Crests"] = {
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
["Murder Row Fleet Feet"] = {
1230766,
1237362,
},
["Knight-Commander's Palisade"] = {
1230767,
1237608,
},
["Murder Row Fishhook"] = {
1230768,
1250529,
},
["Sunforged Blacksmith's Hammer"] = {
1230769,
},
["Light's Preservation"] = {
1235568,
},
["Potion of Recklessness"] = {
1230859,
1236994,
},
["Draught of Rampant Abandon"] = {
1236998,
},
["Potion of Devoured Dreams"] = {
1239479,
},
["Potion of Zealotry"] = {
1238443,
},
["Amani Extract"] = {
1230864,
1263074,
},
["Lightfused Mana Potion"] = {
1236648,
},
["Silvermoon Health Potion"] = {
1234768,
},
["Light's Potential"] = {
1236616,
},
["Haranir Phial of Finesse"] = {
1236767,
},
["Haranir Phial of Ingenuity"] = {
1239755,
},
["Haranir Phial of Perception"] = {
1230873,
1236763,
},
["Flask of Thalassian Resistance"] = {
1235057,
},
["Flask of the Magisters"] = {
1235108,
},
["Flask of the Blood Knights"] = {
1235110,
},
["Flask of the Shattered Sun"] = {
1235111,
},
["Vicious Thalassian Flask of Honor"] = {
1230883,
1239355,
},
["Magister's Alchemist Stone"] = {
1280591,
},
["Collect Elodor Barrel"] = {
1230952,
},
["Collect Argussian Crate"] = {
1230953,
},
["Collect Lordaeron Rectangular Rug"] = {
1230972,
},
["Collect Forsaken Spiked Brazier"] = {
1230976,
},
["Collect Large Forsaken Spiked Brazier"] = {
1230977,
},
["Offer Handcrafted Toy"] = {
1231045,
},
["Coiled Stargorger Lure"] = {
1231090,
},
["Depleted K'areshi Battery"] = {
1231099,
1231107,
},
["Swiftpaw"] = {
1231110,
},
["Veiling Mana Shroud"] = {
1231217,
},
["Veiling Mana Ward"] = {
1231220,
},
["Appropriated S.E.L.F.I.E. Camera"] = {
1231357,
},
["Collect Elegant Padded Chair"] = {
1231527,
},
["Collect Elegant Padded Footstool"] = {
1231528,
},
["Collect Elegant Wooden Dresser"] = {
1231531,
},
["Collect Small Elegant End Table"] = {
1231532,
},
["Collect Ornate Weapon Rack"] = {
1231533,
},
["Collect Elegant Elven Barrel"] = {
1231534,
},
["Collect Open Elven Wood Crate"] = {
1231536,
},
["[DNT] [AUTOGEN] Collect Open Elegant Elven Barrel - DO NOT USE - duplicate"] = {
1231537,
},
["Behold!"] = {
1269949,
},
["Miniature Reshi Sandgarden"] = {
1231665,
},
["Ensemble: Runespeaker Wraps"] = {
1231729,
},
["Ensemble: Stormborne Wraps"] = {
1231730,
},
["Ensemble: Legion Hunter's Capes"] = {
1231731,
},
["Ensemble: Cloaks of the Lost Combatant"] = {
1231732,
},
["Ensemble: Cloaks of the Lost Gladiator"] = {
1231733,
},
["Ensemble: Shrouds of Azj'Aqir"] = {
1231734,
},
["Ensemble: Druidic Fur Drapes"] = {
1231735,
},
["Ensemble: Shrouds of the Lost Deathwyrms"] = {
1231736,
},
["Ensemble: Cloaks of the Fel Battler"] = {
1231737,
},
["Ensemble: Cloaks of the Ironskin Gladiator"] = {
1231738,
},
["Ensemble: Cloaks of Silken Knowledge"] = {
1231739,
},
["Ensemble: Dalaran's Finest Silken Cloaks"] = {
1231740,
},
["Ensemble: Drapes of Devouring Night"] = {
1231741,
},
["Ensemble: Drapes of Eredar Finery"] = {
1231742,
},
["Ensemble: Argussian Demonsbane Cloaks"] = {
1231743,
},
["Ensemble: Cloaks of the Antoran Guard"] = {
1231744,
},
["Ensemble: Eredar Battle Capes"] = {
1231745,
},
["Ensemble: Cloaks of the Green Mountains"] = {
1231746,
},
["Fragmented Keystone"] = {
1231856,
},
["Collect Stormwind Hall Rug"] = {
1231895,
},
["Arsenal: Children's Stormwind Guard Weapon Set"] = {
1231936,
},
["Arsenal: Children's Orgrimmar Guard Weapon Set"] = {
1231938,
},
["Untethered Xy'bucha"] = {
1231999,
},
["Chowdar's Favorite Ribbon"] = {
1232024,
},
["Squall Braced Attire"] = {
1232072,
},
["Girded Mist Attire"] = {
1232075,
},
["Rainy Day Attire"] = {
1232081,
},
["Waterproof Attire"] = {
1232085,
},
["The First Satyr's Spaulders"] = {
1232194,
},
["Shadowtrade Imports"] = {
1232229,
},
["Temporal Retaliation"] = {
1234418,
1234419,
1234420,
1234421,
},
["Ensemble: Midnight Sweatsuit"] = {
1232362,
},
["Ensemble: Azure Sweatsuit"] = {
1232368,
},
["Ensemble: Sepia Sweatsuit"] = {
1232370,
},
["Ensemble: Grassy Sweatsuit"] = {
1232371,
},
["Ensemble: Cloudy Sweatsuit"] = {
1232372,
},
["Ensemble: Deep Sweatsuit"] = {
1232373,
},
["Ensemble: Camo Sweatsuit"] = {
1232374,
},
["Ensemble: Brick Sweatsuit"] = {
1232375,
},
["Ensemble: Lively Sweatsuit"] = {
1232439,
},
["Ensemble: Faded Sweatsuit"] = {
1232440,
},
["Ensemble: Carrot Sweatsuit"] = {
1232441,
},
["Ensemble: Rosy Sweatsuit"] = {
1232443,
},
["Ensemble: Plum Sweatsuit"] = {
1232444,
},
["Ensemble: Crimson Sweatsuit"] = {
1232445,
},
["Ensemble: Violet Sweatsuit"] = {
1232446,
},
["Ensemble: Aquatic Sweatsuit"] = {
1232447,
},
["Ensemble: Snowy Sweatsuit"] = {
1232448,
},
["Ensemble: Sunny Sweatsuit"] = {
1232449,
},
["Epoch Memento"] = {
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
["Placing Festival Hot Air Balloon"] = {
1232535,
},
["Azure Sea Skiff"] = {
1232666,
},
["Loom'ithar's Living Silk"] = {
1232719,
1232721,
},
["Nexus-King's Command"] = {
1232776,
},
["Araz's Ritual Forge"] = {
1232797,
1232802,
},
["[DNT] Loot Bronze Simulacrum"] = {
1232939,
},
["Warband Purifying"] = {
1232960,
1232961,
},
["Carrying Nuts and Bolts"] = {
1233115,
},
["Entropic Illuminant"] = {
1233132,
},
["Rootbound Vat"] = {
1233133,
},
["Sunsmoke Censer"] = {
1233135,
},
["Riftstone"] = {
1233136,
},
["Haranir Preserving Agents"] = {
1233137,
},
["Silvermoon Spire Fountain"] = {
1233138,
},
["Astral Legend's Pennant"] = {
1233142,
},
["Greater Rune of Twilight Devastation"] = {
1233223,
},
["Durable Information Securing Container"] = {
1233262,
1233515,
1236137,
1236138,
},
["Lesser Rune of the Echoing Void"] = {
1233355,
},
["Lesser Rune of Infinite Stars"] = {
1233375,
},
["Eradicating Arcanocore"] = {
1233384,
},
["Lesser Rune of Gushing Wound"] = {
1233385,
},
["Lesser Rune of the Twisted Appendage"] = {
1233392,
},
["Lesser Rune of the Void Ritual"] = {
1233394,
},
["Umbral K'arroc"] = {
1233511,
},
["K'arroc Swiftwing"] = {
1233516,
},
["Lavender K'arroc"] = {
1233518,
},
["Create Essential Gear"] = {
1233528,
},
["The Bone Freezer"] = {
1233542,
},
["Ruby Void Creeper"] = {
1233546,
},
["Acidic Void Creeper"] = {
1233547,
},
["Unyielding Netherprism"] = {
1233553,
1233556,
},
["Blue Barry"] = {
1233559,
},
["Curious Slateback"] = {
1233561,
},
["Phased Ethereal Bow"] = {
1235082,
},
["[DNT] Equip Artifact"] = {
1233913,
},
["[DNT] Remix Artifact Weapon"] = {
1233922,
},
["Lana'thel's Crimson Cascade"] = {
1233925,
},
["Collect Loch Modan Bearskin Rug"] = {
1234094,
},
["Collect Sturdy Wooden Bench"] = {
1234097,
},
["Uncover Illusion"] = {
1248257,
},
["[DNT] Artifact Weapon"] = {
1263415,
},
["Highmountain Fortitude"] = {
1234286,
1234433,
1234434,
1234435,
},
["Voidwing Dragonhawk"] = {
1234303,
},
["Lightwing Dragonhawk"] = {
1234305,
},
["I Am My Scars!"] = {
1234358,
1234359,
1234360,
1234361,
},
["Touch of Malice"] = {
1234363,
1234364,
1234365,
1234366,
},
["Mrrmgmrl Grmmlmglrg"] = {
1234411,
},
["Volatile Magics"] = {
1234413,
1234414,
1234415,
1234416,
},
["Souls of the Caw"] = {
1234428,
1234429,
1234430,
1234431,
},
["Mana-Bound Ethergate"] = {
1234526,
},
["Unbound Star-Eater"] = {
1234573,
},
["Hopeflutter"] = {
1234588,
},
["Doomfeathers"] = {
1234591,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Furniture_Bench01.m2 - DUPLICATE do not use"] = {
1234604,
},
["Collect Standing Ornate Weapon Rack"] = {
1234621,
},
["Collect Sturdy Haranir Chair"] = {
1234623,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Furniture_Chair01_SitMedium.m2"] = {
1234624,
},
["Collect Red Dazar'alor Rug"] = {
1234634,
},
["[DNT] [AUTOGEN] Add Decor 1171 To Storage"] = {
1234637,
},
["Collect Gemmed Eversong Lantern"] = {
1234639,
},
["Collect Blue Dazar'alor Rug"] = {
1234646,
},
["Collect Zandalari Weapon Rack"] = {
1234663,
},
["Ethereal Defense Pylon"] = {
1238119,
},
["Reshii Crystal Fragments"] = {
1234687,
},
["Ren'dorei Struggle"] = {
1234710,
},
["Astral Antenna"] = {
1234714,
},
["Vicious Void Creeper"] = {
1234820,
1234821,
},
["Ixthal the Observling"] = {
1234822,
},
["Banshee's Chilling Charger"] = {
1234859,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Structure_Fountain01.m2 - DUPLICATE do not use"] = {
1234882,
},
["Ethereal Augmentation"] = {
1234969,
},
["Grandiose Grrloc"] = {
1234971,
},
["Diamantine Voidcore"] = {
1234996,
},
["Shards of the Void"] = {
1235136,
},
["1237974"] = {
1235169,
},
["Collect Circular Elven Floor Rug"] = {
1235196,
},
["Collect Rectangular Elven Floor Rug"] = {
1235197,
},
["Soulbinder's Embrace"] = {
1235218,
1235425,
},
["Anomaly Filament"] = {
1235221,
1235485,
},
["Brand of Ceaseless Ire"] = {
1235225,
},
["Khaz Algar Adventurer Pack Surprise"] = {
1235243,
},
["Ensemble: Grandmaster's Prophetic Attire"] = {
1235265,
},
["Screams of a Forgotten Sky"] = {
1235272,
},
["Ensemble: Grandmaster's Deep Attire"] = {
1235277,
},
["Ensemble: Grandmaster's Royal Attire"] = {
1235280,
},
["Ensemble: Grandmaster's Smoke Attire"] = {
1235282,
},
["Collect Tauren Waterwheel"] = {
1235288,
},
["Aquarius Bloom"] = {
1235333,
},
["Sigil of the Cosmic Hunt"] = {
1235360,
},
["Naazindhri's Mystic Lash"] = {
1235387,
},
["Jubilant Snowman"] = {
1235401,
},
["Reshii Grace"] = {
1235409,
1254904,
1254905,
1254906,
},
["Collect Undermine Rectangular Table"] = {
1235431,
},
["Collect Cartel Head's Schmancy Desk"] = {
1235440,
},
["Collect Zhevra-Stripe Rug"] = {
1235446,
},
["Collect Reinforced Wooden Chest"] = {
1235453,
},
["Collect Tauren Bluff Rug"] = {
1235454,
},
["Collect Elder Rise Rug"] = {
1235455,
},
["Collect Bound-Left Silvermoon Drapes"] = {
1235456,
},
["Collect Bound-Right Silvermoon Drapes"] = {
1235457,
},
["Bloom Bauble"] = {
1235484,
},
["All-Devouring Nucleus"] = {
1235500,
},
["Snowy Highmountain Eagle"] = {
1235513,
},
["Collect Tauren Windmill"] = {
1235521,
},
["Perfidious Projector"] = {
1235557,
1244636,
},
["Ensemble: Feathered Collection of the Archmage"] = {
1235693,
},
["Ensemble: Feathered Collection of the Prophet"] = {
1235696,
},
["Collect Elegant Padded Divan"] = {
1235725,
},
["Grandmaster's Prophetic Board"] = {
1235756,
},
["Grandmaster's Deep Board"] = {
1235763,
},
["Etheric Pylon"] = {
1235780,
},
["Shadowgrafted"] = {
1250729,
},
["Grandmaster's Royal Board"] = {
1235803,
},
["Grandmaster's Smokey Board"] = {
1235806,
},
["Forsaken's Grotesque Charger"] = {
1235817,
},
["Wailing Banshee's Charger"] = {
1235819,
},
["Faith-Cursed Courser"] = {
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
["Contract: The K'aresh Trust"] = {
1235985,
1235987,
1235988,
1236170,
},
["Enchant Chest - Mark of Nalorakk"] = {
1236054,
},
["Enchant Helm - Hex of Leeching"] = {
1236055,
},
["Enchant Helm - Empowered Hex of Leeching"] = {
1236056,
},
["Enchant Boots - Lynx's Dexterity"] = {
1236057,
},
["Enchant Ring - Amani Mastery"] = {
1236058,
},
["Enchant Ring - Eyes of the Eagle"] = {
1236059,
},
["Enchant Ring - Zul'jin's Mastery"] = {
1236060,
},
["Enchant Shoulders - Flight of the Eagle"] = {
1236061,
},
["Enchant Shoulders - Akil'zon's Swiftness"] = {
1236062,
},
["Enchant Tool - Amani Perception"] = {
1236063,
},
["Enchant Tool - Amani Resourcefulness"] = {
1236064,
},
["Enchant Weapon - Strength of Halazzi"] = {
1236065,
},
["Enchant Weapon - Jan'alai's Precision"] = {
1236066,
},
["Enchant Weapon - Berserker's Rage"] = {
1236067,
},
["Enchant Chest - Mark of the Rootwarden"] = {
1236068,
},
["Enchant Chest - Mark of the Worldsoul"] = {
1236069,
},
["Enchant Helm - Blessing of Speed"] = {
1236070,
},
["Enchant Helm - Empowered Blessing of Speed"] = {
1236071,
},
["Enchant Boots - Shaladrassil's Roots"] = {
1236072,
},
["Enchant Ring - Nature's Wrath"] = {
1236073,
},
["Enchant Ring - Nature's Fury"] = {
1236074,
},
["Enchant Shoulders - Nature's Grace"] = {
1236075,
},
["Enchant Shoulders - Amirdrassil's Grace"] = {
1236076,
},
["Enchant Tool - Haranir Finesse"] = {
1236077,
},
["Enchant Tool - Haranir Multicrafting"] = {
1236078,
},
["Enchant Weapon - Worldsoul Cradle"] = {
1236079,
},
["Enchant Weapon - Worldsoul Aegis"] = {
1236080,
},
["Enchant Weapon - Worldsoul Tenacity"] = {
1236081,
},
["Enchant Chest - Mark of the Magister"] = {
1236082,
},
["Enchant Helm - Rune of Avoidance"] = {
1236083,
},
["Enchant Helm - Empowered Rune of Avoidance"] = {
1236084,
},
["Enchant Boots - Farstrider's Hunt"] = {
1236085,
},
["Enchant Ring - Thalassian Haste"] = {
1236086,
},
["Enchant Ring - Thalassian Versatility"] = {
1236087,
},
["Enchant Ring - Silvermoon's Alacrity"] = {
1236088,
},
["Enchant Ring - Silvermoon's Tenacity"] = {
1236089,
},
["Enchant Shoulders - Thalassian Recovery"] = {
1236090,
},
["Enchant Shoulders - Silvermoon's Mending"] = {
1236091,
},
["Enchant Tool - Sin'dorei Deftness"] = {
1236092,
},
["Enchant Tool - Ren'dorei Ingenuity"] = {
1236093,
},
["Enchant Weapon - Flames of the Sin'dorei"] = {
1236094,
},
["Enchant Weapon - Acuity of the Ren'dorei"] = {
1236095,
},
["Enchant Weapon - Arcane Mastery"] = {
1236097,
},
["Illusory Adornment - Blooming Light"] = {
1236098,
1291455,
1291459,
},
["Illusory Adornment - Nature's Embrace"] = {
1236099,
1291464,
1291466,
},
["Illusory Adornment - Voidtouched"] = {
1236100,
1291460,
1291465,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Storage_Rowboat01.m2"] = {
1236248,
},
["Collect Rectangular Elegant Table"] = {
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
["Shaohao's Sage Serpent"] = {
1236262,
},
["Ensemble: Ashvane Smuggler's Attire"] = {
1236309,
},
["View Next Adventure"] = {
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
["Gleeful Glamour - Haranir"] = {
1236464,
},
["Runed Dazzling Thorium Rod"] = {
1236488,
},
["Thalassian Phoenix Oil"] = {
1237006,
1237008,
},
["Oil of Dawn"] = {
1237001,
1237002,
},
["Smuggler's Enchanted Edge"] = {
1236493,
1237003,
1237004,
},
["Collect Elegant Almond Table"] = {
1236505,
},
["Shrouded in Void"] = {
1236551,
},
["Basic Rejuvenation Potion"] = {
1236590,
},
["L00T RAID-R Mini"] = {
1236623,
},
["Relic of Liberation"] = {
1236645,
},
["Ensemble: Bloodsail Smuggler's Attire"] = {
1236651,
},
["Ensemble: Banshee's Chilling Collection"] = {
1236660,
},
["Ensemble: Forsaken's Grotesque Collection"] = {
1236661,
},
["Ensemble: Wailing Banshee's Collection"] = {
1236662,
},
["Ensemble: Faith-Cursed Vestments"] = {
1236663,
},
["Ensemble: Stillwater Fisher Attire"] = {
1236676,
},
["Core Empowered"] = {
1272071,
},
["Ensemble: Golden Fleet Sailing Garb"] = {
1236826,
},
["Durable Information Storage Container Memory Card"] = {
1236836,
},
["Collect Orcish Fence"] = {
1236854,
},
["Collect Frostwall Architect's Table"] = {
1236855,
},
["Collect Orcish Warlord's Planning Table"] = {
1236856,
},
["Collect Warsong Workbench"] = {
1236857,
},
["Collect Orcish Banded Barrel"] = {
1236858,
},
["Collect Wine Barrel"] = {
1236859,
},
["Collect Wooden Shipping Crate"] = {
1236860,
},
["Collect Youngling's Courser Toys"] = {
1236861,
},
["Collect Orcish Lumberjack's Stool"] = {
1236862,
},
["Collect Frostwolf Banded Stool"] = {
1236863,
},
["Collect Orcish Sleeping Cot"] = {
1236864,
},
["Collect Peon's Work Bucket"] = {
1236865,
},
["Collect Zuldazar Cook's Griddle"] = {
1236866,
},
["Collect Zandalari Wall Shelf"] = {
1236867,
},
["Ensemble: Zocalo Merchant's Wear"] = {
1236868,
},
["Vantus Rune: Manaforge Omega"] = {
1236886,
1236887,
1236888,
1236908,
},
["Hawkstrider Hatchling"] = {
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
["Collect Vessel of the Howling Ossuary"] = {
1237022,
},
["Collect Griftah's Mystical Polter-Urn"] = {
1237023,
},
["Collect Forgotten Amani Urn"] = {
1237024,
},
["Collect Broken Amani Ritual Urn"] = {
1237025,
},
["Collect Purified Troll Urn"] = {
1237028,
},
["Collect Cracked Amani Funerary Urn"] = {
1237029,
},
["Collect Ruined Amani Ritual Urn"] = {
1237030,
},
["Collect Shattered Amani Ritual Urn"] = {
1237031,
},
["Set Keystone Map: Eco-Dome Al'dani"] = {
1237145,
},
["Add Keystone Affix: Sands of Time"] = {
1237331,
},
["Baby Karesh Fox - Orange"] = {
1237372,
},
["Veridian Thorntail"] = {
1237377,
},
["Scrappy Thorntail"] = {
1237379,
},
["Row Walker's Deflectors"] = {
1237486,
},
["Row Walker's Insurance"] = {
1237487,
},
["Row Walker's Swiftgrips"] = {
1237488,
},
["Hexwoven Strand"] = {
1237489,
},
["Thalassian Competitor's Leather Boots"] = {
1237490,
},
["Thalassian Competitor's Leather Chestpiece"] = {
1237491,
},
["Thalassian Competitor's Leather Gloves"] = {
1237492,
},
["Thalassian Competitor's Leather Mask"] = {
1237493,
},
["Thalassian Competitor's Leather Trousers"] = {
1237494,
},
["Thalassian Competitor's Leather Shoulderpads"] = {
1237495,
},
["Thalassian Competitor's Leather Belt"] = {
1237496,
},
["Thalassian Competitor's Leather Wristwraps"] = {
1237497,
},
["World Tree Rootwraps"] = {
1237498,
},
["Ranger-General's Grips"] = {
1237515,
},
["Axe-Flingin' Bands"] = {
1237516,
},
["World Tender's Trunkplate"] = {
1237517,
},
["World Tender's Rootslippers"] = {
1237518,
},
["World Tender's Barkclasp"] = {
1237519,
},
["Thalassian Competitor's Chain Tunic"] = {
1237520,
},
["Thalassian Competitor's Chain Stompers"] = {
1237521,
},
["Thalassian Competitor's Chain Grips"] = {
1237522,
},
["Thalassian Competitor's Chain Cowl"] = {
1237523,
},
["Thalassian Competitor's Chain Leggings"] = {
1237524,
},
["Thalassian Competitor's Chain Epaulets"] = {
1237525,
},
["Thalassian Competitor's Chain Girdle"] = {
1237526,
},
["Thalassian Competitor's Chain Cuffs"] = {
1237527,
},
["Scout's Scaled Vest"] = {
1237528,
},
["Forest Hunter's Armor Kit"] = {
1237544,
},
["Sin'dorei Alchemist's Hat"] = {
1237549,
},
["Thalassian Alchemist's Mixcap"] = {
1237550,
},
["Sin'dorei Forgemaster's Cover"] = {
1237552,
},
["Thalassian Ironbender's Regalia"] = {
1237553,
},
["Sin'dorei Engineer's Gloves"] = {
1237555,
},
["Thalassian Scrapmaster's Gauntlets"] = {
1237556,
},
["Sin'dorei Herbalist's Backpack"] = {
1237558,
},
["Thalassian Herbtender's Cradle"] = {
1237559,
},
["Sin'dorei Jeweler's Cover"] = {
1237561,
},
["Thalassian Gemshaper's Grand Cover"] = {
1237562,
},
["Sin'dorei Leathershaper's Smock"] = {
1237564,
},
["Thalassian Hideshaper's Regalia"] = {
1237565,
},
["Sin'dorei Hunter's Pack"] = {
1237567,
},
["Thalassian Wildseeker's Workbag"] = {
1237568,
},
["Eversong Hunter's Headcover"] = {
1237570,
},
["Thalassian Wildseeker's Stridercap"] = {
1237571,
},
["Blessed Pango Charm"] = {
1237577,
1259060,
},
["Primal Spore Binding"] = {
1237578,
1244276,
},
["Devouring Banding"] = {
1244238,
},
["Etheric Victory"] = {
1237584,
},
["Moonlit Nightsaber"] = {
1237631,
},
["Collect Sturdy Wall Rack"] = {
1237678,
},
["Collect Sturdy Fireplace"] = {
1237679,
},
["Collect Rugged Stool"] = {
1237680,
},
["Collect Iron Chain Chandelier"] = {
1237681,
},
["Collect Iron-Reinforced Door"] = {
1237682,
},
["Collect Tusked Gazebo"] = {
1237683,
},
["Collect Nightborne Fireplace"] = {
1237684,
},
["Collect [DNT] Small String of Schmancy Goblin Lights - DO NOT USE - duplicate"] = {
1237692,
},
["Collect Silvermoon Sundial"] = {
1237693,
},
["Ivory Savagemane"] = {
1237703,
},
["Band of the Shattered Soul"] = {
1237777,
},
["Collect Orcish Scribe's Drafting Table"] = {
1237782,
},
["Collect Small Purple Suramar Seat Cushion"] = {
1237783,
},
["Collect Gilnean Circular Rug"] = {
1237784,
},
["Collect Silvermoon Painter's Cushion"] = {
1237785,
},
["Collect Small Silvermoon Seat Cushion"] = {
1237786,
},
["Collect Triangular Silvermoon Seat Cushion"] = {
1237788,
},
["Collect Circular Silvermoon Seat Cushion"] = {
1237789,
},
["Collect Silvermoon Pillow Roll"] = {
1237790,
},
["Collect Tied-Left Leather Curtains"] = {
1237791,
},
["Collect Closed Leather Curtains"] = {
1237792,
},
["Collect Leather Valance"] = {
1237793,
},
["Collect Tied-Open Folk Curtains"] = {
1237794,
},
["Collect Closed Folk Curtains"] = {
1237795,
},
["Collect Durable Folk Valance"] = {
1237796,
},
["Collect Restful Wooden Bench"] = {
1237797,
},
["Collect Light-Infused Fountain"] = {
1237798,
},
["Collect Tiny String of Schmancy Goblin Lights"] = {
1237799,
},
["Collect Small String of Schmancy Goblin Lights"] = {
1237800,
},
["Collect Drooping String of Schmancy Goblin Lights"] = {
1237801,
},
["Collect Very Long String of Schmancy Goblin Lights"] = {
1237802,
},
["Collect Long String of Schmancy Goblin Lights"] = {
1237803,
},
["Collect Teal Suramar Seat Cushion"] = {
1237809,
},
["Collect Purple Suramar Seat Cushion"] = {
1237810,
},
["Collect Small Red Suramar Seat Cushion"] = {
1237811,
},
["Collect Surwich Peddler's Wagon"] = {
1237895,
},
["Collect Sethraliss Priest's Pillow"] = {
1237896,
},
["Collect Sethrak Neckroll Pillow"] = {
1237897,
},
["Collect Circular Elven Table"] = {
1237898,
},
["Collect Elegant Wall Drape"] = {
1237899,
},
["Collect Elven Floral Window"] = {
1237900,
},
["Collect Majestic Lightwood Table"] = {
1237901,
},
["Etheric Brannmorpher"] = {
1237944,
},
["Ensemble: Emberwind Regalia"] = {
1237957,
},
["Ensemble: Timestalker's Armor"] = {
1237958,
},
["Ensemble: Life-Binder's Armor"] = {
1237959,
},
["Ensemble: Staghelm Armor"] = {
1237960,
},
["Ensemble: Armor of Torment"] = {
1237961,
},
["Ensemble: Grimforged Armor"] = {
1237962,
},
["Ensemble: Executioner's Bladed Battlegear"] = {
1237966,
},
["Ensemble: Hellfire Raiment"] = {
1237967,
},
["Ensemble: Flamelash Armor"] = {
1237968,
},
["Ensemble: Shadowslayer Armor"] = {
1237969,
},
["Ensemble: Vestments of Searing Radiance"] = {
1237970,
},
["Ensemble: Blood Vindicator's Armor"] = {
1237972,
},
["Ensemble: Death-Touched Battlegear"] = {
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
["Invigorating Healing Potion"] = {
1238009,
1238010,
},
["Spellblade Sear"] = {
1238016,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Crafting_Workbench02.m2"] = {
1238059,
},
["Collect Head of the Broodmother"] = {
1238162,
},
["Collect/Loot Event"] = {
1238174,
1238179,
1238184,
1238192,
1238195,
1238196,
1238199,
1238248,
},
["Echo of Xal'atath, Blade of the Black Empire"] = {
1238260,
},
["Dread Horrorling"] = {
1238270,
},
["Impartial Watcher"] = {
1238271,
},
["Penumbral Terror"] = {
1238272,
},
["Rhay'Dahr"] = {
1238273,
},
["Observer, Baby (Blue) - no icon"] = {
1238274,
},
["Looker Gaz'kreth Jr."] = {
1238275,
},
["Xanthous Siphonmite"] = {
1238282,
},
["Jimmy"] = {
1238283,
},
["Cyan Siphonmite"] = {
1238284,
},
["Vitriolic Inchshifter"] = {
1238328,
},
["Worm, Cosmic - Critter (Red)"] = {
1238329,
},
["Palek'ti, the Mouth of Nothingness"] = {
1238330,
},
["Shimmering Inchshifter"] = {
1238331,
},
["Graceful Cosmic Ray Pup"] = {
1238332,
},
["Sao'rhon"] = {
1238334,
},
["Inquisitive Cosmic Ray Pup"] = {
1238335,
},
["Duskthief"] = {
1238336,
},
["Mr. Long-Legs"] = {
1238337,
},
["Heka'Tarnos, Bringer of Discord"] = {
1238338,
},
["Collect Val'sharah Bookcase"] = {
1238339,
},
["Collect Small Val'sharah Bookcase"] = {
1238340,
},
["Copper Lapbug"] = {
1238341,
},
["Collect Kaldorei Chef's Table"] = {
1238342,
},
["Collect Kaldorei Washbasin"] = {
1238343,
},
["Collect Zocalo Drinks"] = {
1238345,
},
["Cerulean Lapbug"] = {
1238346,
},
["Collect Round Stitched Cushion"] = {
1238347,
},
["Collect Stitched Pillow Roll"] = {
1238348,
},
["Collect Iron-Studded Wooden Window"] = {
1238349,
},
["Collect Charming Seat Cushion"] = {
1238350,
},
["Collect Checkered Charming Seat Cushion"] = {
1238351,
},
["Collect Thunder Totem Kiln"] = {
1238352,
},
["Collect Old Salt's Fireplace"] = {
1238353,
},
["Collect Rolled Scroll"] = {
1238355,
},
["Collect \"Aspects in the Clouds\" Painting"] = {
1238364,
},
["Collect \"Water Falls Home\" Painting"] = {
1238371,
},
["Collect Small Silvermoon Bookcase"] = {
1238372,
},
["Collect Sin'dorei Display Case"] = {
1238374,
1285933,
},
["Collect Silvermoon Library Bookcase"] = {
1238375,
},
["Collect Blood Elven Candelabra"] = {
1238377,
},
["Collect Silvermoon Wooden Chair"] = {
1238378,
},
["Collect Reliquary Storage Crate"] = {
1238379,
},
["Collect Rectangular Sin'dorei Rug"] = {
1238380,
},
["Collect Long Sin'dorei Rug"] = {
1238381,
},
["Collect Circular Sin'dorei Rug"] = {
1238382,
},
["Collect Circular Silvermoon Table"] = {
1238385,
},
["Collect Long Silvermoon Table"] = {
1238388,
},
["Collect Replica Dark Iron Mole Machine"] = {
1238389,
},
["Collect Winter Veil Tree"] = {
1238390,
},
["Collect Collection of Arathi Scripture"] = {
1238391,
},
["Collect Councilward's Jeweled Goblet"] = {
1238393,
},
["Collect Literature of Dornogal"] = {
1238394,
},
["Collect Literature of Taelloch"] = {
1238395,
},
["Collect Literature of Gundargaz"] = {
1238396,
},
["Collect Wild Violet Bellflowers"] = {
1238397,
},
["Collect Reaching Violet Bellflowers"] = {
1238398,
},
["Collect Arched Violet Bellflowers"] = {
1238399,
},
["Collect Algari Lettuce Plant"] = {
1238400,
},
["Collect Gallagio L.U.C.K. Spinner"] = {
1238401,
},
["Collect Rocket-Unpowered Rocket"] = {
1238402,
},
["[DNT] [AUTOGEN] Collect Relaxing Goblin Beach Chair with Cup Gripper - DO NOT USE - new asset"] = {
1238403,
},
["Collect Undermine Bean Bag Chair"] = {
1238404,
},
["Collect Cozy Four-Pipe Bed"] = {
1238405,
},
["Collect Undermine Bookcase"] = {
1238406,
},
["Collect \"Elegant\" Lawn Flamingo"] = {
1238407,
},
["Collect Rusty Patchwork Tub"] = {
1238408,
},
["Collect Reinforced Goblin Umbrella"] = {
1238409,
},
["Collect Undermine Wall Shelf"] = {
1238410,
},
["Collect Rusting Bolted Bench"] = {
1238411,
},
["Collect Spring-Powered Undermine Chair"] = {
1238412,
},
["Collect Undermine Round Table"] = {
1238413,
},
["Collect Trashfire Barrel"] = {
1238414,
},
["Add Schmancy Goblin String Lights to storage"] = {
1238415,
},
["Collect [DNT] Spring-Powered Pointer - DO NOT USE - new asset coming"] = {
1238416,
},
["Collect Undermine Fence"] = {
1238417,
},
["Collect Undermine Fencepost"] = {
1238418,
},
["Collect Very Reliable Undermine Lamppost"] = {
1238419,
},
["Collect Rust-Plated Storage Barrel"] = {
1238420,
},
["Collect Rust-Plated Storage Crate"] = {
1238422,
},
["Collect Shredderwheel Storage Chest"] = {
1238423,
},
["Collect Rocket-Powered Fountain"] = {
1238424,
},
["Collect Undermine Market Stall"] = {
1238425,
},
["Collect Kaheti Predator's Assortment"] = {
1238426,
},
["Collect Creeping Corner Ivy"] = {
1238427,
},
["Collect Small Boxwood Bush"] = {
1238428,
},
["Collect Small Poppy Cluster"] = {
1238429,
},
["Collect Enchanted Blood Elven Candelabra"] = {
1238430,
},
["Collect \"Edge of Val'sharah\" Painting"] = {
1238431,
},
["Collect Tome of Silvermoon Intrigue"] = {
1238432,
},
["Collect Shadowforge Wooden Box"] = {
1238433,
},
["Collect Wicker Basket"] = {
1238434,
},
["Collect Empty Wicker Basket"] = {
1238435,
},
["Collect Sturdy Wooden Bed"] = {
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
["Collect Sturdy Wooden Coffin"] = {
1238473,
},
["Collect Open Wooden Coffin"] = {
1238475,
},
["Collect Wooden Coffin Lid"] = {
1238476,
},
["Collect Sturdy Wooden Interior Door"] = {
1238477,
},
["Collect Goldshire Window"] = {
1238478,
},
["Collect Gryphon Roost"] = {
1238479,
},
["Collect Small Fruit Platter"] = {
1238480,
},
["Collect Large Stonework Fountain"] = {
1238481,
},
["Collect Small Stonework Fountain"] = {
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
["Collect Empty Stormwind Market Stand"] = {
1238487,
},
["Collect Stormwind Bean Seller's Stand"] = {
1238489,
},
["Collect Stormwind Produce Seller's Stand"] = {
1238490,
},
["Collect Stormwind Spice Merchant's Stand"] = {
1238491,
},
["Collect Gift of Gilneas"] = {
1238492,
},
["Collect Secretive Bookcase Wall"] = {
1238493,
},
["Collect Charming Laurel Tree"] = {
1238494,
},
["Collect Covered Wooden Table"] = {
1238496,
},
["Collect [DNT] Sturdy Wooden Table - DO NOT USE"] = {
1238497,
},
["Collect Sturdy Wooden Table"] = {
1238498,
},
["Collect Sturdy Wooden Bookcase"] = {
1238500,
},
["Collect Tall Sturdy Wooden Bookcase"] = {
1238501,
},
["Collect Open-Air Sturdy Tent"] = {
1238503,
},
["Collect Sturdy Sheltering Tent"] = {
1238504,
},
["Collect Sturdy Roofed Wagon"] = {
1238505,
},
["Collect Sturdy Open Wagon"] = {
1238506,
},
["Collect Sturdy Covered Wagon"] = {
1238507,
},
["Collect \"Sunrise Canyon\" Painting"] = {
1238508,
},
["Collect Sturdy Wooden Shelf"] = {
1238509,
},
["Collect Well-Built Well"] = {
1238510,
},
["Collect Sturdy Wooden Wheelbarrow"] = {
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
["Collect Sturdy Wooden Interior Pillar"] = {
1238516,
},
["Collect Plain Interior Wall"] = {
1238517,
},
["Collect Plain Interior Doorway"] = {
1238519,
},
["Collect Plain Interior Narrow Wall"] = {
1238520,
},
["Collect Suramar Dresser"] = {
1238521,
},
["Collect Studious Sin'dorei Desk"] = {
1238522,
},
["Collect Tusked Fireplace"] = {
1238523,
},
["[DNT] [AUTOGEN] Collect Orgrimmar Interior Wall - DO NOT USE"] = {
1238524,
},
["Collect Ceiling Cobweb"] = {
1238525,
},
["Collect Tented Cobweb"] = {
1238526,
},
["Collect Small Dangling Cobweb"] = {
1238527,
},
["Collect Large Dangling Cobweb"] = {
1238528,
},
["Collect Pillar Cobweb"] = {
1238529,
},
["Collect Large Highmountain Drum"] = {
1238530,
},
["Collect Tauren Leather Fence"] = {
1238531,
},
["Collect Tauren Fencepost"] = {
1238532,
},
["Collect Tauren Soup Pot"] = {
1238533,
},
["Collect Dried Whitewash Corn"] = {
1238534,
},
["Collect Abandoned Bookcase"] = {
1238535,
},
["Collect Dark Ship's Lantern"] = {
1238539,
},
["Collect Zandalari Ritual Drum"] = {
1238542,
},
["Collect Zandalari Sconce"] = {
1238543,
},
["Collect Zandalari Skullfire Lamp"] = {
1238544,
},
["Collect Zuldazar Fence"] = {
1238545,
},
["Collect Zuldazar Fencepost"] = {
1238546,
},
["Collect Akunda the Tapestry"] = {
1238547,
},
["Collect Zanchuli Tapestry"] = {
1238548,
},
["[DNT] [AUTOGEN] Collect Partition Doorway (WMO) - DO NOT USE"] = {
1238549,
},
["[DNT] [AUTOGEN] Collect Partition Pillar (WMO) - DO NOT USE"] = {
1238550,
},
["Collect Karabor Bed"] = {
1238551,
},
["Collect Draenic Bookcase"] = {
1238552,
},
["Collect Spherical Draenic Topiary"] = {
1238553,
},
["Collect Draenic Storage Chest"] = {
1238556,
},
["Collect Hanging Draenethyst Light"] = {
1238557,
},
["Collect Dark Iron Brazier"] = {
1238558,
},
["Collect Dark Iron Expedition Tent"] = {
1238559,
},
["Collect Hungry Human's Platter"] = {
1238560,
},
["Collect Tirisgarde Book Tempest"] = {
1238561,
},
["Collect Orcish Wooden Bench"] = {
1238562,
},
["Collect Draenor Cookpot"] = {
1238563,
},
["Collect Blackrock Bunkbed"] = {
1238564,
},
["Collect Blackrock Strongbox"] = {
1238565,
},
["Collect Orgrimmar Sconce"] = {
1238566,
},
["Collect Horde Battle Emblem"] = {
1238567,
},
["Collect Blackrock Weapon Rack"] = {
1238568,
},
["Collect Orc-Forged Weaponry"] = {
1238569,
},
["Collect Frostwolf Bookcase"] = {
1238570,
},
["Collect Durotar Signal Brazier"] = {
1238571,
},
["Collect Durotar Hanging Brazier"] = {
1238573,
},
["Collect Orcish Fencepost"] = {
1238574,
},
["Collect Warsong Footrest"] = {
1238575,
},
["Collect Frostwolf Round Table"] = {
1238576,
},
["Collect Orcish Communal Stove"] = {
1238577,
},
["Collect Frostwolf Axe-Dart Board"] = {
1238578,
},
["Collect \"The Fallen Archmage\" Painting"] = {
1238579,
},
["Collect \"The Final Study\" Painting"] = {
1238580,
},
["Collect \"Night on the Jeweled Estate\" Painting"] = {
1238582,
},
["Collect Ancient Elven Highback Chair"] = {
1238585,
},
["Collect Highmountain Totem"] = {
1238586,
},
["Collect Thunder Totem Brazier"] = {
1238587,
},
["Collect Stonebull Canoe"] = {
1238589,
},
["Collect Whitewash River Basket"] = {
1238590,
},
["Collect Small Highmountain Drum"] = {
1238591,
},
["Collect [DNT] Tauren Hanging Brazier - DO NOT USE - new asset"] = {
1238592,
},
["Collect Warbrave's Brazier"] = {
1238593,
},
["Collect Riverbend Netting"] = {
1238594,
},
["Collect Riverbend Jar"] = {
1238595,
},
["Collect Tauren Storage Chest"] = {
1238596,
},
["Collect Skyhorn Storage Chest"] = {
1238597,
},
["Collect Tauren Vertical Windmill"] = {
1238598,
},
["Collect Banshee Queen's Banner"] = {
1238599,
},
["Collect Lordaeron Banded Barrel"] = {
1238600,
},
["Collect Inert Blight Canister"] = {
1238601,
},
["Collect Tirisfal Wooden Chair"] = {
1238602,
},
["Collect Forsaken Spiked Chair"] = {
1238603,
},
["Collect Lordaeron Banded Crate"] = {
1238604,
},
["Collect Open Lordaeron Banded Crate"] = {
1238605,
},
["Collect Lordaeron Lantern"] = {
1238606,
},
["Collect Lordaeron Hanging Lantern"] = {
1238608,
},
["Collect Blightfire Lantern"] = {
1238609,
},
["Collect Blightfire Hanging Lantern"] = {
1238610,
},
["Collect Forsaken Studded Table"] = {
1238612,
},
["Collect Forsaken War Planning Table"] = {
1238613,
},
["Collect Forsaken Long Table"] = {
1238614,
},
["Collect Large Forsaken War Tent"] = {
1238615,
},
["Collect Small Forsaken War Tent"] = {
1238616,
},
["Collect Lordaeron Sconce"] = {
1238618,
},
["Collect Blightfire Sconce"] = {
1238619,
},
["Collect Lordaeron Torch"] = {
1238620,
},
["Collect Blightfire Torch"] = {
1238621,
},
["Collect Undercity Spiked Chest"] = {
1238622,
},
["Collect Lordaeron Spiked Weapon Rack"] = {
1238624,
},
["Collect Boralus-Style Lobster Platter"] = {
1238625,
},
["Collect Golden Zandalari Bed"] = {
1238627,
},
["Collect Tired Troll's Bench"] = {
1238628,
},
["Collect Bookcase of Gonk"] = {
1238629,
},
["Collect Zandalari Rickshaw"] = {
1238631,
},
["Collect Zuldazar Stool"] = {
1238632,
},
["Collect Dazar'alor Forge"] = {
1238633,
},
["Collect Bwonsamdi's Golden Gong"] = {
1238634,
},
["Collect [DNT] Zuldazar Cook's Griddle - DO NOT USE"] = {
1238635,
1250577,
},
["Collect Idol of Rezan, Loa of Kings"] = {
1238637,
},
["Collect Idol of Pa'ku, Master of Winds"] = {
1238639,
},
["Collect Dazar'alor Market Tent"] = {
1238641,
},
["Collect Small Mask of Bwonsamdi, Loa of Graves"] = {
1238643,
},
["Collect Golden Loa's Altar"] = {
1238645,
},
["Collect [DNT] Zandalari Wall Shelf - DO NOT USE"] = {
1238646,
},
["Collect Gilded Zandalari Table"] = {
1238647,
},
["Collect Red Dazar'alor Tent"] = {
1238649,
},
["Collect Venthyr Tome of Unforgiven Sins"] = {
1238650,
},
["Collect Brill Coffin"] = {
1238651,
},
["Collect Brill Coffin Lid"] = {
1238652,
},
["Collect Lordaeron Fence"] = {
1238653,
},
["Collect Lordaeron Fencepost"] = {
1238654,
},
["[DNT] [AUTOGEN] Collect Green Book of Runes - DO NOT USE"] = {
1238655,
},
["Collect Studded Wooden Chair"] = {
1238657,
},
["Collect Pandaren Cooking Table"] = {
1238658,
},
["Collect Pandaren Stone Wall"] = {
1238659,
},
["Collect Pandaren Cradle Stool"] = {
1238661,
},
["Collect Square Pandaren Table"] = {
1238662,
},
["Collect Pandaren Wooden Table"] = {
1238663,
},
["Collect Gilnean Wooden Bed"] = {
1238664,
},
["Collect Gilnean Bench"] = {
1238665,
},
["Collect Gilnean Cauldron"] = {
1238666,
},
["Collect Worgen's Chicken Coop"] = {
1238667,
},
["[DNT] [AUTOGEN] Collect Gilnean Problem Solver - Do Not Use - Updated Asset Available"] = {
1238668,
},
["Collect Gilnean Celebration Keg"] = {
1238669,
},
["Collect Stone Zandalari Lamp"] = {
1238670,
},
["Collect Grand Mask of Bwonsamdi, Loa of Graves"] = {
1238671,
},
["Slag Basilisk"] = {
1238729,
},
["Collect Orgrimmar Chair"] = {
1238730,
},
["Collect Rugged Brazier"] = {
1238731,
},
["Collect Frostwall Elevated Brazier"] = {
1238752,
},
["Collect Sturdy Haranir Handcart"] = {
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
["Collect Elegant Enchanted Vanity"] = {
1238757,
},
["Flotsam Harvester"] = {
1238913,
},
["Small Red Button"] = {
1238914,
},
["Tiny Snow Buddy"] = {
1238915,
},
["Collect Orgrimmar Nightstand"] = {
1238933,
},
["Collect Durable Wooden Chest"] = {
1238935,
},
["Collect Wide Charming Couch"] = {
1238936,
},
["Collect Iron-Reinforced Cupboard"] = {
1238937,
},
["Collect Trueshot Lodge Fireplace"] = {
1238938,
},
["Collect Runed Dreamweaver Moonstone"] = {
1238948,
},
["Collect Worker's Wooden Desk"] = {
1238949,
},
["[DNT] [AUTOGEN] Collect Cornerstone 02 - DO NOT USE"] = {
1238950,
},
["Collect Orgrimmar Tusked Bed"] = {
1239012,
},
["Collect Iron-Reinforced Standing Mirror"] = {
1239013,
},
["Collect Shaded Suramar Window"] = {
1239014,
},
["Collect Elaborate Suramar Window"] = {
1239015,
},
["Collect Octagonal Ochre Window"] = {
1239016,
},
["Collect Meadery Ochre Window"] = {
1239017,
},
["Collect Ornate Ochre Window"] = {
1239018,
},
["[DNT] [AUTOGEN] Collect Cornerstone 01 - DO NOT USE"] = {
1239019,
},
["Learn Toy: Echo of the Xal'atath, Blade of the Black Empire"] = {
1239072,
},
["Shadowguard Translocator"] = {
1239107,
},
["Voidlight Surger"] = {
1239138,
},
["Lil' Daz'ti"] = {
1239142,
},
["Collect Bel'ameth Interior Wall"] = {
1239159,
},
["Collect Bel'ameth Round Interior Pillar"] = {
1239160,
},
["Collect Bel'ameth Interior Doorway"] = {
1239161,
},
["Collect Bel'ameth Interior Narrow Wall"] = {
1239162,
},
["Rolling Snowball"] = {
1239176,
},
["Collect Silvermoon Round Interior Pillar"] = {
1239185,
},
["Collect Silvermoon Interior Narrow Wall"] = {
1239192,
},
["Collect Silvermoon Interior Wall"] = {
1239193,
},
["Throw Elixir"] = {
1239306,
},
["Collect Frostwall Forge"] = {
1239337,
},
["Collect Ancestral Signal Brazier"] = {
1239338,
},
["Collect Gilnean Problem Solver"] = {
1239339,
},
["Collect Gilnean Noble's Trellis"] = {
1239340,
},
["Collect Arched Rose Trellis"] = {
1239342,
},
["Collect Gilnean Stone Wall"] = {
1239343,
},
["Collect Bradensbrook Smoke Lantern"] = {
1239402,
},
["Collect Bradensbrook Thorned Well"] = {
1239404,
},
["Collect Gilnean Stocks"] = {
1239430,
},
["Collect Surwich Expedition Tent"] = {
1239431,
},
["Collect [DNT] Smoke Sconce - DO NOT USE - new asset"] = {
1239432,
},
["Collect Little Wolf's Loo"] = {
1239433,
},
["Collect Gilnean Wooden Table"] = {
1239434,
},
["Collect Gilnean Wall Shelf"] = {
1239435,
},
["Collect Gilnean Rocking Chair"] = {
1239436,
},
["Collect Waning Wood Fence"] = {
1239437,
},
["Collect Bel'ameth Bench"] = {
1239438,
},
["[DNT] [AUTOGEN] Collect Ornamental Kaldorei Glaive - DO NOT USE - new asset coming"] = {
1239439,
},
["Collect Elven Temple Brazier"] = {
1239440,
},
["Royal Visage"] = {
1239480,
},
["Collect Silvermoon Interior Doorway"] = {
1239527,
},
["Collect Filigree Moon Lamp"] = {
1239613,
},
["Collect Wooden Gazebo"] = {
1239614,
},
["Collect Stonework Fountain"] = {
1239615,
},
["Collect Elwynn Cobblestone Round"] = {
1239616,
},
["Collect Elwynn Cobblestone"] = {
1239617,
},
["Collect Elwynn Cobblestone Pair"] = {
1239618,
},
["Collect Elwynn Cobblestone Cluster"] = {
1239619,
},
["Collect Carved Wooden Bar Table"] = {
1239623,
},
["Collect Orgrimmar Bureaucrat's Desk"] = {
1239679,
},
["Collect Tidesage's Fireplace"] = {
1239680,
},
["K'areshi Memory Crystal"] = {
1239717,
},
["Collect Shala'nir Feather Bed"] = {
1239813,
},
["Collect Kaldorei Stone Fence"] = {
1239814,
},
["Collect Kaldorei Stone Fencepost"] = {
1239815,
},
["Collect Kaldorei Cushioned Seat"] = {
1239816,
},
["Collect Elven Round Table"] = {
1239817,
},
["Collect Kaldorei Wall Shelf"] = {
1239818,
},
["Collect Kaldorei Treasure Trove"] = {
1239819,
},
["Collect Bel'ameth Barrel"] = {
1239820,
},
["Collect Crescent Moon Lamppost"] = {
1239827,
},
["11.2 Delves - Ethereals01 - V04 - Energy: Destroy Item + Event (Hufton)"] = {
1239876,
},
["Charm of Proficiency"] = {
1239931,
},
["Charm of Savagery"] = {
1239933,
},
["Charm of Adaptability"] = {
1239936,
},
["Bat's Grand Charm"] = {
1239938,
},
["Mongoose's Grand Charm"] = {
1239941,
},
["Unarmored Deathtusk Felboar"] = {
1240003,
},
["Prepare Midnight Flask Cauldron"] = {
1240019,
1240195,
},
["Infinite Potential"] = {
1250078,
1250110,
},
["Collect Overgrown Arathi Trellis"] = {
1240035,
},
["Collect Void-Corrupted Fountain"] = {
1240036,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Special_TeleportPad01.m2"] = {
1240037,
},
["Collect Silvermoon Sanctum Focus"] = {
1240038,
},
["Sea-Blessed Shrine"] = {
1240082,
},
["Brewer's Balloon"] = {
1240088,
},
["Commendation of the Rajani"] = {
1240103,
},
["P.O.S.T. Master's Express Hearthstone"] = {
1240219,
},
["Prepare Midnight Potion Cauldron"] = {
1240225,
1240267,
},
["Collect Sagehold Window"] = {
1240268,
},
["Collect Floating Azure Lantern"] = {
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
["Collect Purified Sin'dorei Candle"] = {
1240276,
},
["Collect Ornate Silvermoon Candelabra"] = {
1240277,
},
["Collect Purified Floating Lantern"] = {
1240278,
},
["Collect Orange Suramar Seat Cushion"] = {
1240354,
},
["Collect Red Suramar Seat Cushion"] = {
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
["Lightning-Blessed Spire"] = {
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
["Collect High-Backed Orgrimmar Chair"] = {
1240463,
},
["Collect Iron-Reinforced Wooden Rack"] = {
1240464,
},
["Collect Stitched Leather Rug"] = {
1240465,
},
["11.2 Delves - Ethereals01 - V04 - Waygate Piece: Destroy Item (Hufton)"] = {
1240570,
},
["Collect Schmancy Goblin String Lights"] = {
1240580,
},
["Pearlescent Krolusk"] = {
1240632,
},
["Mana-Seamster's Arcane-Needle"] = {
1240700,
},
["Collect Bel'ameth Wooden Table"] = {
1240743,
},
["[DNT] [AUTOGEN] Collect Amirdrassil Stool - DO NOT USE - new asset"] = {
1240744,
},
["Collect Bel'ameth Crafter's Tent"] = {
1240746,
},
["Collect Small Bel'ameth Tent"] = {
1240787,
},
["Collect Small Wooden Stool"] = {
1240788,
},
["Collect Large Covered Wooden Table"] = {
1240789,
},
["Collect Small Wooden Nightstand"] = {
1240790,
},
["Collect Carved Wooden Crate"] = {
1240791,
},
["Collect Sturdy Weapon Rack"] = {
1240792,
},
["Collect Wooden Chamberstick"] = {
1240793,
},
["Collect Large Sturdy Wooden Table"] = {
1240794,
},
["Collect Embellished Dwarven Tome"] = {
1240795,
},
["Collect Open Carved Wooden Crate"] = {
1240796,
},
["Collect Filigree Moon Sconce"] = {
1240797,
},
["Collect Shadowforge Sconce"] = {
1240798,
},
["[DNT] [AUTOGEN] Collect Ornate Ironforge Bench - DO NOT USE - new asset coming"] = {
1240888,
},
["[DNT] [AUTOGEN] Collect Pyrewood Glass Bottle - DO NOT USE - duplicate"] = {
1240889,
},
["Translocated Gorger"] = {
1241070,
},
["Sthaarbs's Last Lunch"] = {
1241076,
},
["Collect Sprouting Lamppost"] = {
1241181,
},
["Collect Short Orgrimmar Bench"] = {
1241183,
},
["Collect Iron-Reinforced Crate"] = {
1241184,
},
["Collect Weather-Treated Wooden Table"] = {
1241185,
},
["Collect Leather-Banded Wooden Bench"] = {
1241186,
},
["Collect Boralus String Lights"] = {
1241202,
},
["Collect Cozy Hide-Covered Bench"] = {
1241203,
},
["Collect Large Orgrimmar Bookcase"] = {
1241204,
},
["Collect Small Leather Rug"] = {
1241205,
},
["Collect [DNT] Spiky Banded Barrel - DO NOT USE - duplicate"] = {
1241206,
},
["OC91 Chariot"] = {
1241263,
},
["Power Energy-pod"] = {
1241314,
},
["Collect Spiky Banded Barrel"] = {
1241323,
},
["Collect Stormwind Beam Platform"] = {
1241365,
},
["Collect Stormwind Round Platform"] = {
1241383,
},
["Collect Stormwind Large Platform"] = {
1241384,
},
["Collect Stormwind Small Platform"] = {
1241385,
},
["Collect Stormwind Angled Platform"] = {
1241386,
},
["Collect Silvermoon Beam Platform"] = {
1241387,
},
["Collect Silvermoon Large Platform"] = {
1241388,
},
["Collect Silvermoon Small Platform"] = {
1241389,
},
["Collect Silvermoon Angled Platform"] = {
1241390,
},
["Collect Silvermoon Round Platform"] = {
1241391,
},
["Collect Bel'ameth Beam Platform"] = {
1241392,
},
["Collect Bel'ameth Large Platform"] = {
1241393,
},
["Collect Bel'ameth Small Platform"] = {
1241394,
},
["Collect Bel'ameth Angled Platform"] = {
1241395,
},
["Collect Bel'ameth Round Platform"] = {
1241396,
},
["Collect Orgrimmar Beam Platform"] = {
1241397,
},
["Collect Orgrimmar Round Platform"] = {
1241398,
},
["Collect Orgrimmar Large Platform"] = {
1241399,
},
["Collect Orgrimmar Small Platform"] = {
1241400,
},
["Collect Orgrimmar Angled Platform"] = {
1241401,
},
["Inarius' Charger"] = {
1241429,
},
["Twilight Blade Strategy Training"] = {
1249102,
},
["Scroll of Resistance"] = {
1249543,
},
["Ensemble: Lana'thel's Crimson Couture"] = {
1241657,
},
["Rustyroot Fel Snooter"] = {
1241750,
},
["Duskytooth Fel Snooter"] = {
1241756,
},
["Mustyfur Fel Snooter"] = {
1241760,
},
["Scruffyhorn Fel Snooter"] = {
1241763,
},
["Dali"] = {
1241794,
},
["Cursed Stone Idol"] = {
1241801,
1242326,
},
["12.0 Delves - DevouringHost01 - All - Destroy Items (Hufton)"] = {
1241815,
},
["Carrying a Polearm"] = {
1243148,
},
["Carrying a Ballista Bolt"] = {
1241928,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_Gourd01.m2"] = {
1242052,
},
["Collect Hollowed Harandar Gourds"] = {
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
["Collect Stoppered Spring Water Gourd"] = {
1242058,
},
["Collect Haranir Herb Rack"] = {
1242059,
},
["Collect Shadowforge Grinding Wheel"] = {
1242063,
},
["Collect Dark Iron Table Saw"] = {
1242064,
},
["Collect Ironforge Bookcase"] = {
1242065,
},
["Collect Small Ironforge Bookcase"] = {
1242066,
},
["Collect Blackrock Lamppost"] = {
1242067,
},
["Collect Light-Infused Rotunda"] = {
1242068,
},
["Collect Ruddy Haranir Pigment Bowl"] = {
1242079,
},
["Collect Waterlogged Haranir Pigment Bowl"] = {
1242080,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Crafting_PaintBowl03.m2"] = {
1242081,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Crafting_PaintBowl04.m2"] = {
1242082,
},
["Collect Kharanos Bookcase"] = {
1242104,
},
["Collect Stolen Ironforge Seat"] = {
1242105,
},
["Collect Thelsamar Hanging Lantern"] = {
1242106,
},
["Collect Wooden Ironforge Table"] = {
1242107,
},
["Collect Square Stormpike Table"] = {
1242108,
},
["Collect Round Dwarven Table"] = {
1242109,
},
["Collect Ornate Ironforge Table"] = {
1242110,
},
["Collect Dilapidated Wildhammer Well"] = {
1242111,
},
["Collect Overgrown Wildhammer Fountain"] = {
1242112,
},
["Collect Dark Iron Chandelier"] = {
1242117,
},
["Carrying Aid"] = {
1242168,
},
["Collect Elegant Tied-Right Curtain"] = {
1242176,
},
["Shadefur Brewthief"] = {
1242265,
},
["Royal Voidwing"] = {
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
["Collect Grand Aethercharged Crystal"] = {
1242300,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Ritual_Crystal02_Floating.m2"] = {
1242301,
},
["Collect Ambient Aethercharged Crystal"] = {
1242302,
},
["Collect Gnomish T.O.O.L.B.O.X."] = {
1242327,
},
["Collect Automated Gnomeregan Guardian"] = {
1242328,
},
["Collect Retired Industrial Gnomegrabber"] = {
1242329,
},
["Collect Mechanical Gnomish Lamppost"] = {
1242330,
},
["Collect Redundant Reclamation Rig"] = {
1242331,
},
["Collect Mechagon Hanging Floodlight"] = {
1242332,
},
["Collect Mechagnome Sustenance Distributor"] = {
1242333,
},
["Collect Gnomish Tesla Mega-Coil"] = {
1242334,
},
["Collect Gnomish Tesla Coil"] = {
1242335,
},
["Collect Ironforge Chandelier"] = {
1242336,
},
["Collect Steel Ironforge Emblem"] = {
1242337,
},
["Collect Ironforge Fencepost"] = {
1242338,
},
["Collect Ironforge Fence"] = {
1242339,
},
["Soulgorged Augmentation"] = {
1242347,
},
["Collect Small Emergency Warning Lamp"] = {
1242361,
},
["Collect Emergency Warning Lamp"] = {
1242362,
},
["Collect Mechagon Eyelight Lamp"] = {
1242363,
},
["Collect Mechagon Miniature Artificial Sun"] = {
1242364,
},
["Collect Gnomish Safety Flamethrower"] = {
1242365,
},
["Collect Charming Couch"] = {
1242366,
},
["Collect Large H.O.M.E. Cog"] = {
1242367,
},
["Mage-Eye Precision Loupes"] = {
1242461,
},
["Thalassian Scribe's Crystalline Lens"] = {
1242462,
},
["Flawless Text Scrutinizers"] = {
1242463,
},
["Attuned Thalassian Rune-Prism"] = {
1242464,
},
["Cosmic Hearthstone"] = {
1242509,
},
["Collect Short Orgrimmar Bookcase"] = {
1242811,
},
["Collect Sturdy Wooden Trellis"] = {
1242813,
},
["Ashes of Belo'ren"] = {
1242904,
},
["Light-Forged Mechsuit"] = {
1243003,
},
["Collect Gnomish Fencepost"] = {
1243031,
},
["Collect Gnomish Fence"] = {
1243032,
},
["Collect Perpetual Motion Crate"] = {
1243033,
},
["Collect Screw-Sealed Stembarrel"] = {
1243034,
},
["Collect Self-Sealing Stembarrel"] = {
1243035,
},
["Collect Small Mechanical Crate"] = {
1243036,
},
["Collect Bolt Chair"] = {
1243037,
},
["Collect Small H.O.M.E. Cog"] = {
1243038,
},
["Collect Gnomish Cog Stack"] = {
1243039,
},
["Collect Deactivated Atomic Recalibrator "] = {
1243040,
},
["Collect Mecha-Storage Mecha-Chest"] = {
1243041,
},
["Collect Mechagon Armory Rack"] = {
1243042,
},
["Collect Durable Hex Table"] = {
1243043,
},
["Collect Long Leather-Clad Table"] = {
1243044,
},
["Collect Orgrimmar Open Dresser"] = {
1243045,
},
["Collect Razorwind Standing Mirror"] = {
1243046,
},
["Collect Razorwind Fountain"] = {
1243047,
},
["Collect Logger's Picnic Table"] = {
1243048,
},
["Collect Long Durable Table"] = {
1243049,
},
["Collect Razorwind Bar Table"] = {
1243050,
},
["Collect Open Spiky Banded Barrel"] = {
1243051,
},
["Collect Open Iron-Reinforced Crate"] = {
1243052,
},
["Incorporeal Warpclaw"] = {
1243118,
},
["Zo'ya"] = {
1243337,
},
["Unfazed Diver"] = {
1243343,
},
["Collect Dwarven District Banner"] = {
1243353,
},
["Collect Grummle Sleeping Bag"] = {
1243354,
},
["Collect Tusked Candleholder"] = {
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
["Collect Grand Elven Wall Curtain"] = {
1243360,
},
["Collect Murder Row Wine Decanter"] = {
1243361,
},
["Collect Self-Pouring Thalassian Sunwine"] = {
1243362,
},
["Warplance Strike"] = {
1243411,
},
["Collect Gnomish Steam-Powered Bed"] = {
1243422,
},
["Collect Gnomish Sprocket Table"] = {
1243423,
},
["Collect Double-Sprocket Table"] = {
1243424,
},
["Collect Caramel Mint Noodle Dish"] = {
1243425,
},
["Collect Elegant Dracthyr's Tea Cup"] = {
1243426,
},
["Collect Decorative Cinder Honeypot"] = {
1243427,
},
["Collect Dornic Sliced Mineloaf"] = {
1243428,
},
["Collect Earthen Hospitality Cheese-Like Brick"] = {
1243429,
},
["[DNT] [AUTOGEN] Collect 12BE_BloodElf_Food_CheeseBoard01.m2 - DO NOT USE - duplicate"] = {
1243430,
},
["Collect Elegant Pillow Roll"] = {
1243431,
},
["Dusk Grimlynx"] = {
1243582,
},
["Void-Forged Overseer"] = {
1243589,
},
["Fierce Grimlynx"] = {
1243593,
},
["Rootstalker Grimlynx"] = {
1243597,
},
["Ivory Grimlynx"] = {
1243598,
},
["Collect Grummle Bedroll"] = {
1243650,
},
["Collect Tall Sturdy Wooden Chair"] = {
1243651,
},
["Triumphant Satchel of Champion Dawncrests"] = {
1243680,
},
["Celebratory Pack of Hero Dawncrests"] = {
1243682,
},
["Glorious Cluster of Myth Dawncrests"] = {
1243683,
},
["Pouch of Veteran Dawncrests"] = {
1243685,
},
["Satchel of Champion Dawncrests"] = {
1243686,
},
["Pack of Hero Dawncrests"] = {
1243687,
},
["Arcanist's Potion"] = {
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
["Collect Hanging Mana Brazier"] = {
1243761,
},
["Small Test Memento"] = {
1243778,
},
["Azhiccaran Parapodia"] = {
1243818,
},
["Battle Fervor"] = {
1243871,
},
["Ranger-General's Call"] = {
1243876,
},
["Necrotic Hexweave"] = {
1243883,
},
["Azerothian Power"] = {
1243903,
},
["Large Test Memento"] = {
1243906,
},
["Collect Zangarshroom Patch"] = {
1243930,
},
["Collect Arched Wooden Bench"] = {
1243932,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Decor_Spool01.m2"] = {
1243934,
},
["Dipping the Quill"] = {
1243971,
},
["Void-touched Drums"] = {
1243972,
},
["Apply Forest Hunter's Armor Kit"] = {
1243975,
1243976,
},
["Apply Thalassian Scout Armor Kit"] = {
1243977,
1243978,
},
["Apply Blood Knight's Armor Kit"] = {
1243979,
1243980,
},
["Inspired Writer's Quill"] = {
1243994,
},
["Murder Row Materials"] = {
1259297,
},
["Shadowguard's Twisted Harvester"] = {
1244007,
1246544,
},
["Chaotic Nethergate"] = {
1244008,
1246837,
},
["K'areshi Supply Crate"] = {
1244013,
},
["Woven Fate"] = {
1244029,
},
["Broker Supply Crate"] = {
1244065,
},
["Locus Console"] = {
1244076,
},
["Ethereal Stall"] = {
1244085,
},
["Overtuned K'areshi Goggles"] = {
1244099,
},
["Collect Kafa Press"] = {
1244104,
},
["Unseen Path of the Phase Stalker"] = {
1244113,
},
["Collect Tome of Shadowforge Cunning"] = {
1244117,
},
["Collect Tome of Pandaren Wisdom"] = {
1244118,
},
["Collect Tome of Draenei Faith"] = {
1244119,
},
["Collect Scribe's Working Notes"] = {
1244120,
},
["Collect \"Welcoming Pantry\" Painting"] = {
1244121,
},
["Collect \"Fruit of the Arcan'dor\" Painting"] = {
1244122,
},
["Collect \"Raising Your Eyes\" Painting"] = {
1244123,
},
["Collect \"Healthy Conjuration\" Painting"] = {
1244124,
},
["Collect \"The Water Lilies\" Painting"] = {
1244125,
},
["Collect \"Broken Steps\" Painting"] = {
1244126,
},
["Collect \"Through the Portal\" Painting"] = {
1244127,
},
["Collect \"Smiling Suns\" Painting"] = {
1244128,
},
["Collect \"Shu'halo Perspective\" Painting"] = {
1244129,
},
["Collect \"Tidesage's Omen\" Painting"] = {
1244130,
},
["Collect \"Fate of All Life\" Painting"] = {
1244131,
},
["Collect Tome of Forsaken Resilience"] = {
1244132,
},
["Collect \"Tea and Sin\" Painting"] = {
1244133,
},
["Collect \"Light's Vengeance\" Painting"] = {
1244134,
},
["Collect Open Tome of the Dragon's Dedication"] = {
1244135,
},
["Collect Tome of the Lost Dragon"] = {
1244136,
},
["Collect Tome of Reliquary Insights"] = {
1244137,
},
["Collect Kaheti Scribe's Records"] = {
1244138,
},
["Collect Tome of Earthen Directives"] = {
1244139,
},
["Collect Wide Hide-Covered Bench"] = {
1244140,
},
["Collect Razorwind Wall Mirror"] = {
1244141,
},
["Collect Farmer's Water Trough"] = {
1244142,
},
["Collect Hay-Filled Sturdy Feeding Trough"] = {
1244143,
},
["Collect Carved Stone Bench"] = {
1244144,
},
["[DNT] [AUTOGEN] Collect Plush Cushioned Chair - DO NOT USE - new asset coming"] = {
1244145,
},
["Collect Sturdy Brazier"] = {
1244146,
},
["Collect Founder's Point Street Light"] = {
1244147,
},
["Collect Founder's Point Lamppost"] = {
1244148,
},
["Collect Sturdy Feeding Trough"] = {
1244149,
},
["Collect [DNT] Unlit Tusked Sconce - DO NOT USE"] = {
1244150,
},
["Collect Tusked Hanging Sconce"] = {
1244151,
},
["Collect Horned Banded Barrel"] = {
1244152,
},
["Collect Open Horned Banded Barrel"] = {
1244153,
},
["Collect Long Orgrimmar Bench"] = {
1244154,
},
["Collect Crude Banded Crate"] = {
1244155,
},
["Collect Open Crude Banded Crate"] = {
1244156,
},
["Syncing Infinite Power"] = {
1244172,
},
["Guise of the Phase Diver"] = {
1244178,
},
["Ensemble: Void's Binding Swimwear"] = {
1244197,
},
["Fractured Spark of Starlight"] = {
1244210,
},
["Thunder-Ridged Elekk"] = {
1244247,
},
["Cinder-Seared Elekk"] = {
1244259,
},
["Void-Razed Elekk"] = {
1244260,
},
["Legion-Forged Elekk"] = {
1244261,
},
["Summon Jade Monument"] = {
1244268,
},
["Arsenal: Ethereal Weaponry"] = {
1244280,
},
["Collect Small Covered Wooden Table"] = {
1244372,
},
["Collect Small Sturdy Wooden Table"] = {
1244373,
},
["Resonant Epoch Memento"] = {
1244387,
},
["Perfected Epoch Memento"] = {
1244388,
},
["Essence-Hunter's Eyeglass"] = {
1244402,
},
["Manaforged Aethercell"] = {
1244405,
},
["Symbiotic Ethergauze"] = {
1244406,
},
["Incorporeal Essence-Gorger"] = {
1244410,
1247205,
},
["Twisted Mana Sprite"] = {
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
["Collect Mastercrafted Fungal Row Planter"] = {
1244426,
},
["Collect Sealed Fungal Jar"] = {
1244427,
},
["Collect Open Fungal Jar"] = {
1244428,
},
["Collect Elegant Seat Cushion"] = {
1244429,
},
["Ensemble: Felrider's Azure Attire"] = {
1244438,
},
["Ensemble: Fashion of the Fanatic Felcyclist"] = {
1244440,
},
["Ensemble: Felreaver's Hellfire Attire"] = {
1244442,
},
["Ensemble: Felreaver's Arcane Attire"] = {
1244445,
},
["Collect Mushan Dumpling Stack"] = {
1244573,
},
["Collect Small Orgrimmar Chair"] = {
1244574,
},
["Collect Drake Kebab Platter"] = {
1244575,
},
["Collect Roast Riverbeast Platter"] = {
1244576,
},
["Collect Valdrakken Blossomfruit Platter"] = {
1244577,
},
["Collect Bruffalon Rib Platter"] = {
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
["Collect Rustic Harandar Planter"] = {
1244588,
},
["Collect Luminous Rotshroom"] = {
1244589,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Lighting_Brazier01_Unlit.m2"] = {
1244590,
},
["Promising Spores"] = {
1244614,
},
["Collect Elegant Carved Door"] = {
1244954,
},
["Collect Elven Woodvine Trellis"] = {
1244955,
},
["Collect Pandaren Signal Brazier"] = {
1245016,
},
["Collect Pandaren Scholar's Lectern"] = {
1245017,
},
["Collect Pandaren Scholar's Bookcase"] = {
1245019,
},
["Collect Jade Temple Incense Burner"] = {
1245020,
},
["Collect Gate of the Apexis"] = {
1245021,
},
["Collect Dalaran Pedestal"] = {
1245023,
},
["Collect MOTHER's Titanic Brazier"] = {
1245024,
},
["Collect N'Zoth's Captured Eye"] = {
1245026,
},
["Collect Lorewalker's Bookcase"] = {
1245027,
},
["Collect Pandaren Pantry"] = {
1245028,
},
["Mind-Fracturing Odium"] = {
1245148,
1246378,
},
["The Headless Horseman's Chilling Charger"] = {
1245197,
},
["The Headless Horseman's Ghoulish Charger"] = {
1245198,
},
["The Headless Horseman's Burning Charger"] = {
1245202,
},
["The Headless Horseman's Hallowed Charger"] = {
1245205,
},
["Collect Iron Dragonmaw Gate"] = {
1245211,
},
["Collect Pandaren Stone Post"] = {
1245212,
},
["Collect Pandaren Stone Lamppost"] = {
1245213,
},
["Collect Red Crane Kite"] = {
1245214,
},
["Collect Hanging Paper Lanterns"] = {
1245215,
},
["Collect Lucky Hanging Lantern"] = {
1245216,
},
["Collect Halfhill Cookpot"] = {
1245217,
},
["Collect Paw'don Well"] = {
1245218,
},
["Collect Lucky Traveler's Bench"] = {
1245220,
},
["Collect Jade Temple Dragon Fountain"] = {
1245221,
},
["Collect Stormstout Brew Keg"] = {
1245222,
},
["Collect Pandaren Meander Rug"] = {
1245223,
},
["[DNT] [AUTOGEN] Collect Kun-Lai Lacquered Rickshaw - do not use - new asset"] = {
1245224,
},
["Collect Kotmogu Pedestal"] = {
1245225,
},
["Collect Kotmogu Orb of Power"] = {
1245226,
},
["Collect Timeless Dumpling Cart"] = {
1245227,
},
["[DNT] [AUTOGEN] Collect Hanging Paper Lanterns - do not use - duplicate"] = {
1245228,
},
["Collect Alliance Dueling Flag"] = {
1245229,
},
["Collect Horde Dueling Flag"] = {
1245230,
},
["Collect Silverwing Sentinels Flag"] = {
1245231,
},
["Collect Warsong Outriders Flag"] = {
1245232,
},
["[DNT] [AUTOGEN] Collect Kyrian Spirit Healer - DO NOT USE - NPC tech not ready yet"] = {
1245233,
},
["Collect Earthcrawl Mine Cart"] = {
1245234,
},
["Collect Deephaul Crystal"] = {
1245235,
},
["Collect Deactivated K'areshi Warp Cannon"] = {
1245236,
},
["Collect Pandaren Fireplace"] = {
1245237,
},
["Collect Challenger's Dueling Flag"] = {
1245253,
},
["Collect Alliance Battlefield Banner"] = {
1245254,
},
["Collect Fortified Alliance Banner"] = {
1245255,
},
["Collect Horde Battlefield Banner"] = {
1245256,
},
["Collect Fortified Horde Banner"] = {
1245257,
},
["Collect Uncontested Battlefield Banner"] = {
1245258,
},
["Collect Netherstorm Battlefield Flag"] = {
1245259,
},
["Collect Berserker's Empowerment"] = {
1245260,
},
["Collect Enigmatic Purple Crystal"] = {
1245261,
},
["Collect Healer's Empowerment"] = {
1245262,
},
["Collect Runner's Empowerment"] = {
1245263,
},
["Collect Wise Pandaren's Bed"] = {
1245264,
},
["Collect Guardian's Empowerment"] = {
1245265,
},
["Collect Chaotic Empowerment"] = {
1245266,
},
["Collect Mysterious Empowerment"] = {
1245267,
},
["Collect Zangarmarsh Lamppost"] = {
1245268,
},
["Collect Small Zangarshroom Patch"] = {
1245269,
},
["Collect Sturdy Zangarshelf"] = {
1245270,
},
["Collect Orange Zangarmarsh Tree"] = {
1245272,
},
["Collect Glowing Zangarshroom Bowl"] = {
1245273,
},
["Collect Glowing Zangarshroom Cup"] = {
1245274,
},
["Collect Blue Zangarmarsh Tree"] = {
1245275,
},
["Collect Green Zangarmarsh Tree"] = {
1245276,
},
["Collect Purple Zangarmarsh Tree"] = {
1245277,
},
["Collect Withered Zangarmarsh Tree"] = {
1245278,
},
["Collect Glowing Withered Zangarmarsh Tree"] = {
1245279,
},
["Collect Pulsing Zangarshroom"] = {
1245281,
},
["[DNT] [AUTOGEN] Collect Orange Spore Light - endeavor canceled (inside only)"] = {
1245282,
},
["[DNT] [AUTOGEN] Collect Spore Light - endeavor canceled (inside only)"] = {
1245283,
},
["Collect Galactic Void-Scarred Banner"] = {
1245285,
},
["Adorned Northeron Gryphon"] = {
1245357,
},
["High Shaman's Aerie Gryphon"] = {
1245358,
},
["Cinder-Plumed Highland Gryphon"] = {
1245359,
},
["Emberwing Sky Guide"] = {
1245361,
},
["Ornery Breezestrider"] = {
1245370,
},
["K'areshi Voidstone"] = {
1245440,
},
["Scarlet Void Flyer"] = {
1245517,
},
["Crystallized Memory"] = {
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
["Collect Nightborne Merchant's Stall"] = {
1245601,
},
["Collect Deluxe Suramar Sleeper"] = {
1245603,
},
["Astral Aurochs"] = {
1245604,
},
["Collect Suramar Library"] = {
1245605,
},
["Collect Nightborne Bench"] = {
1245606,
},
["Collect Arcwine Counter"] = {
1245607,
},
["Pigments of the Wind"] = {
1245621,
},
["Collect Pandaren Lacquered Crate"] = {
1245655,
},
["Collect Serenity Peak Tent"] = {
1245656,
},
["Collect Shaohao Ceremonial Bell"] = {
1245657,
},
["Bomb Spores"] = {
1245662,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Decor_Pillow01_Destroyed.m2"] = {
1245802,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Furniture_BeanBag01_Destroyed.m2"] = {
1245803,
},
["Ensemble: The Horseman's Chilling Collection"] = {
1245880,
},
["Collect Nightborne Lantern"] = {
1245894,
},
["Collect Suramar Fencepost"] = {
1245895,
},
["Collect Suramar Sconce"] = {
1245896,
},
["Collect Shal'dorei Seat"] = {
1245897,
},
["Collect Large Traditional Shal'dorei Rug"] = {
1245898,
},
["Collect Ornate Suramar Table"] = {
1245899,
},
["Collect Covered Ornate Suramar Table"] = {
1245900,
},
["Collect Square Suramar Table"] = {
1245901,
},
["Collect Covered Square Suramar Table"] = {
1245902,
},
["Collect Covered Small Suramar Table"] = {
1245903,
},
["Collect Nightborne Jeweler's Table"] = {
1245904,
},
["Collect Traditional Shal'dorei Rug"] = {
1245905,
},
["Collect Circular Shal'dorei Rug"] = {
1245906,
},
["Collect Nightborne Wall Shelf"] = {
1245907,
},
["Collect Suramar Fence"] = {
1245908,
},
["Collect Suramar Containment Cell"] = {
1245909,
},
["Collect Suramar Street Light"] = {
1245910,
},
["Collect Suramar Storage Crate"] = {
1245912,
},
["Dornic Mine and Cheese Platter"] = {
1245993,
},
["Ensemble: The Horseman's Ghoulish Collection"] = {
1246036,
},
["Ensemble: The Horseman's Burning Collection"] = {
1246039,
},
["Ensemble: The Horseman's Hallowed Collection"] = {
1246041,
},
["Collect Suramar Window"] = {
1246069,
},
["Collect Shal'dorei Open-Air Tent"] = {
1246070,
},
["Collect Trueshot Skeletal Dragon Head"] = {
1246075,
},
["Smoldering Valor"] = {
1246166,
},
["Collect Pandaren Target Dummy"] = {
1246181,
},
["Collect Traditional Brewfest Stein"] = {
1246265,
},
["Collect Venthyr's Target Dummy"] = {
1246266,
},
["Collect Draconic Stone Table"] = {
1246267,
},
["Collect Pentagonal Stone Table"] = {
1246268,
},
["Collect Valdrakken Sconce"] = {
1246269,
},
["Collect Valdrakken Banded Barrel"] = {
1246270,
},
["Collect Valdrakken Storage Crate"] = {
1246271,
},
["Collect Long Valdrakken Storage Crate"] = {
1246272,
},
["Collect Valdrakken Fence"] = {
1246273,
},
["Collect Valdrakken Fencepost"] = {
1246274,
},
["Collect Verdant Valdrakken Vase"] = {
1246275,
},
["Collect Valdrakken Garden Fountain"] = {
1246276,
},
["Collect Thaldraszus Telescope"] = {
1246277,
},
["Collect Draconic Nesting Bed"] = {
1246278,
},
["Collect [DNT] Valdrakken Bookcase - DO NOT USE - newer asset in place"] = {
1246279,
},
["Collect Valdrakken Chandelier"] = {
1246280,
},
["Collect Studious Dracthyr's Tomes"] = {
1246281,
},
["Collect Literature of the Blue Dragonflight"] = {
1246282,
},
["Collect Literature of the Green Dragonflight"] = {
1246283,
},
["Collect Literature of the Red Dragonflight"] = {
1246284,
},
["Collect Draconic Circular Rug"] = {
1246285,
},
["Collect Non-Fatal One-Armed Bandit"] = {
1246286,
},
["[DNT] [AUTOGEN] Collect DuelingFlag_HousingProp.m2 - DO NOT USE - tester asset"] = {
1246287,
},
["Collect The Great Hoard"] = {
1246288,
},
["Collect Portal to Damnation"] = {
1246289,
},
["M3ddy, Pocket-Sized"] = {
1246312,
},
["Summon Meddy"] = {
1246335,
},
["Arsenal: Weathered Twilight 's Hammer Armaments"] = {
1246619,
},
["Healing Flask"] = {
1246659,
},
["Focus Potion"] = {
1246673,
},
["Savant's Potion"] = {
1246679,
},
["Energy Potion"] = {
1319562,
},
["Measure Corruption"] = {
1246762,
},
["Collect Razorwind Storage Table"] = {
1246777,
},
["Azure Void Flyer"] = {
1246781,
},
["Lightstrider Raiment"] = {
1246785,
},
["Bejeweled Sin'dorei Lyre"] = {
1246891,
},
["Resplendent Highborne Statue"] = {
1246892,
},
["Replica Haranir Mural"] = {
1246893,
},
["Shining Sin'dorei Hourglass"] = {
1246894,
},
["Animated Sin'dorei Pick"] = {
1246902,
},
["Ren'dorei Postal Repository"] = {
1246903,
},
["Animated Sin'dorei Hammer"] = {
1246906,
},
["Spellbound Tome of Thalassian Magics"] = {
1246907,
},
["Rootflame Campfire"] = {
1246908,
},
["Self-Pouring Thalassian Sunwine"] = {
1246909,
},
["Chic Silvermoon Pillow"] = {
1246919,
},
["Ensemble: Bronzebeard's Ceremonial Collection"] = {
1246924,
},
["Ensemble: The Speaker's Ceremonial Collection"] = {
1246928,
},
["Voidstrider Saddlebag"] = {
1246929,
},
["Haranir Canopy Bed"] = {
1246939,
},
["Simple Haranir Table"] = {
1246940,
},
["Stitched Haranir Rug"] = {
1246941,
},
["Sturdy Haranir Chair"] = {
1246942,
},
["Plush Haranir Leather Pillow"] = {
1246943,
},
["Ensemble: Wildhammer's Ceremonial Collection"] = {
1246946,
},
["Ensemble: Dark Iron's Ceremonial Collection"] = {
1246951,
},
["Umbral Essentia"] = {
1246966,
},
["Collect Stormwind Footlocker"] = {
1246969,
},
["Collect Stormwind Large Wooden Table"] = {
1246970,
},
["Collect Stormwind Wooden Bench"] = {
1246971,
},
["Collect Stormwind Wooden Stool"] = {
1246972,
},
["Collect Stormwind Wooden Table"] = {
1246973,
},
["Collect Round-Top Boulder"] = {
1246974,
},
["Collect Flat Boulder"] = {
1246975,
},
["Collect Hilltop Boulder"] = {
1246976,
},
["Collect Founder's Point Signpost"] = {
1247068,
},
["Collect Ornamental Kaldorei Glaive"] = {
1247069,
},
["Collect Grummle Kafa Refinery"] = {
1247070,
1262463,
},
["Collect Grummle Tent"] = {
1247071,
},
["Collect Stack of Kafa Mugs"] = {
1247072,
},
["Collect Kafa Creamer"] = {
1247073,
1262469,
},
["Collect Legerdemain Lounge Sign Board"] = {
1247074,
1262470,
},
["Collect Dalaran Kafa Table"] = {
1247075,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Structure_Statue02.m2"] = {
1247076,
},
["Stasis Pylon"] = {
1247083,
},
["Shrouded in Shadows"] = {
1247091,
},
["Technomancer's Gift"] = {
1247093,
},
["Drum of Renewed Bonds"] = {
1247311,
},
["Collect Stormwind Keg Stand"] = {
1247323,
},
["Collect Westfall Woven Basket"] = {
1247324,
},
["Collect Stormwind Gazebo"] = {
1247325,
},
["Collect Stormwind Trellis and Basin"] = {
1247326,
},
["Collect Stormwind Arched Trellis"] = {
1247327,
},
["Collect Wooden Outhouse"] = {
1247328,
},
["Collect Kaldorei Scribe's Shelf"] = {
1247329,
},
["Collect Cookout Campfire"] = {
1247331,
},
["Collect Razorwind Succulent Palm"] = {
1247332,
},
["Collect Razorwind Fighting Cactus"] = {
1247333,
},
["Collect Razorwind Tumbleweed"] = {
1247334,
},
["Collect Razorwind Palm Tree"] = {
1247335,
},
["Collect Nagrand Blueberry Bush"] = {
1247336,
},
["Collect Barrens Hosta Bush"] = {
1247337,
},
["Collect Azsharan Firespear Tree"] = {
1247338,
},
["Collect Hardy Razorwind Grass Patch"] = {
1247339,
},
["Collect Flowering Durotar Cactus"] = {
1247340,
},
["Collect Razorwind Acacia Tree"] = {
1247341,
},
["Collect Elwynn Whitebrush"] = {
1247342,
},
["Collect Razorwind Gobtree"] = {
1247343,
},
["Collect Sunset Aster Flowers"] = {
1247344,
},
["Collect Pink Razorwind Paintbrush"] = {
1247345,
},
["Collect Gloomrose"] = {
1247346,
},
["Collect Duskberry Bush"] = {
1247347,
},
["Collect Duskwood Shadebrush"] = {
1247348,
},
["Collect Creeping Lattice Ivy"] = {
1247349,
},
["Collect Duskwood Sycamore Shrub"] = {
1247350,
},
["Collect Spiritbloom Flower"] = {
1247351,
},
["Collect Pink Gilnean Rose"] = {
1247352,
},
["Collect Silvermoon Sunrise Bush"] = {
1247353,
},
["Collect Founder's Point Blooming Grass Patch"] = {
1247354,
},
["Collect Autumn Leaf Pile"] = {
1247355,
},
["Collect Young Chestnut Tree"] = {
1247356,
},
["Collect Razorwind Flamebrush"] = {
1247357,
},
["Collect Draconic Memorial Stone"] = {
1247358,
},
["Collect Dragon's Grand Mirror"] = {
1247359,
},
["Collect Valdrakken Stone Stool"] = {
1247360,
},
["Collect Valdrakken Gilded Throne"] = {
1247361,
},
["Collect Elegant Dracthyr's Tea Set"] = {
1247362,
},
["Collect Dragon's Hoard Chest"] = {
1247363,
},
["Collect Valdrakken Market Tent"] = {
1247364,
},
["Collect Elven Wood Crate"] = {
1247365,
},
["Collect Stormwind Workbench"] = {
1247389,
},
["Collect Northshire Scribe's Desk"] = {
1247390,
},
["Collect Jewelcrafter's Tent"] = {
1247391,
},
["Collect Wooden Doghouse"] = {
1247392,
},
["Collect Alliance Soldier's Bed"] = {
1247393,
},
["Collect Stormwind Peddler's Cart"] = {
1247394,
},
["Scorching Valor"] = {
1247422,
},
["Renewed Critical Strike"] = {
1247568,
},
["Renewed Haste"] = {
1247569,
},
["Renewed Mastery"] = {
1247570,
},
["Renewed Versatility"] = {
1247571,
},
["[DNT] Freedom"] = {
1247603,
},
["Shadra's Gift"] = {
1247624,
},
["Star-in-a-Jar"] = {
1247681,
},
["Collect Relaxing Goblin Beach Chair with Cup Gripper"] = {
1247660,
},
["Collect Amirdrassil Stool"] = {
1247661,
},
["Brewfest Bomber"] = {
1247662,
},
["Collect Lovely Elven Shelf"] = {
1247666,
},
["Artisanal Blink Trap"] = {
1247687,
},
["Ensemble: Void-Scarred Captain's Plate"] = {
1247748,
},
["Ensemble: Void-Scarred Striker's Battlegear"] = {
1247749,
},
["Ensemble: Void-Scarred Blade's Attire"] = {
1247750,
},
["Ensemble: Void-Scarred Seer's Wrappings"] = {
1247751,
},
["Ensemble: Bundle of Ethereal Cloaks"] = {
1247772,
},
["Ensemble: K'areshi Ribbon Stash"] = {
1247776,
},
["Ensemble: Ethereal Sash Cache"] = {
1247779,
},
["Collect Elwynn Fence"] = {
1247780,
},
["Collect Elwynn Fencepost"] = {
1247781,
},
["Collect Goldshire Food Cart"] = {
1247782,
},
["Collect City Wanderer's Candleholder"] = {
1247783,
},
["Collect Northshire Barrel"] = {
1247784,
},
["Collect Wooden Storage Crate"] = {
1247785,
},
["Collect Architect's Drafting Table"] = {
1247786,
},
["Collect Stormwind Weapon Rack"] = {
1247787,
},
["Collect Elwynn Grass Patch"] = {
1247788,
},
["Collect Elwynn Grass Spread"] = {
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
["Collect Nesingwary Mounted Shoveltusk Head"] = {
1247793,
},
["Collect Nesingwary Mounted Elk Head"] = {
1247794,
},
["Collect Void-Corrupted Rotunda"] = {
1247795,
},
["Collect Rough Wooden Chair"] = {
1247796,
},
["Collect Elwynn Small Grass Patch"] = {
1247797,
},
["Collect Golden Cloud Serpent Treasure Chest"] = {
1248037,
},
["Collect Five Dawns Weapon Rack"] = {
1248039,
},
["Collect Five Dawns Shrine of the Smoking Fish"] = {
1248040,
},
["Collect Ironpaw Stew Cart"] = {
1248041,
},
["Collect Hooded Iron Lantern"] = {
1248042,
},
["Collect Stormwind Lamppost"] = {
1248043,
},
["Collect Replica Felblood Altar"] = {
1248044,
},
["[DNT] [AUTOGEN] Collect Dreadscar Battle Planning Map - do not use - new asset"] = {
1248045,
},
["Collect Five Dawns Planning Table"] = {
1248046,
},
["Collect Black Harvest Banner"] = {
1248047,
},
["Saltshroud Privateer's Finery"] = {
1248104,
},
["Nether-warped Seedling"] = {
1248307,
},
["Extract Fiber"] = {
1248106,
},
["Collect Monastery Gong"] = {
1248166,
},
["Collect Dreadscar Bookcase"] = {
1248167,
},
["Collect Dreadscar Dais"] = {
1248168,
},
["Collect Furious Tiki Mask"] = {
1248176,
},
["Collect Mysterious Voodoo Mask"] = {
1248177,
},
["Collect Spirit-Touched Amani Mask"] = {
1248178,
},
["Collect Cosmic Void Table"] = {
1248179,
},
["Collect Resplendent Highborne Statue"] = {
1248180,
},
["Ensemble: Hollow Sentinel's Wingdrapes"] = {
1248215,
},
["Ensemble: Charhound's Vicious Felcovers"] = {
1248220,
},
["Ensemble: Plumes of the Mother Eagle"] = {
1248221,
},
["Ensemble: Spellweaver's Immaculate Runecloaks"] = {
1248223,
},
["Ensemble: Midnight Herald's Shrouds"] = {
1248224,
},
["Ensemble: Augur's Ephemeral Brilliance"] = {
1248225,
},
["Ensemble: Breeze of Fallen Storms"] = {
1248226,
},
["Ensemble: Gilded Cloaks of the Lucent Battalion"] = {
1248228,
},
["Ensemble: Memories of a Dying Star"] = {
1248230,
},
["Ensemble: Capes of the Sudden Eclipse"] = {
1248231,
},
["Ensemble: Shawls of Channeled Fury"] = {
1248232,
},
["Ensemble: Inquisitor's All-Seeing Madness"] = {
1248233,
},
["Ensemble: Living Weapon's Capes"] = {
1248234,
},
["Voidstrider Raiment"] = {
1248235,
},
["Collect Tauren Hanging Brazier"] = {
1248238,
},
["Kalu'ak Crest-Horn"] = {
1248309,
},
["Ensemble: Untethered Seer's Vestiture"] = {
1248310,
},
["Ensemble:  Untethered Blade's Garb"] = {
1248311,
},
["Ensemble:  Untethered Striker's Gear"] = {
1248312,
},
["Ensemble:  Untethered Captain's Full-Plate"] = {
1248313,
},
["Collect Black Harvest Orrery"] = {
1248330,
},
["Collect Smoke Sconce"] = {
1248448,
},
["Temple of Zin-Malor Scroll"] = {
1248495,
},
["Signal Astre"] = {
1248496,
},
["Bottomless Bag of Entropy"] = {
1248507,
},
["Bronze Celebration Title: Khaz Algar Enthusiast"] = {
1248520,
},
["Sturdy Ren'dorei Cask"] = {
1248619,
},
["Restful Bronze Bench"] = {
1248620,
},
["Floating Void-Touched Tome"] = {
1248621,
},
["Homely Sin'dorei Shelf"] = {
1248622,
},
["Lively Songwriter's Quill"] = {
1248623,
},
["Open Sin'dorei Scroll"] = {
1248624,
},
["Gilded Eversong Book"] = {
1248625,
},
["Sin'dorei Phoenix Quill"] = {
1248626,
},
["Homely Wall Shelves"] = {
1248627,
},
["Wild Hanging Scroll"] = {
1248628,
},
["Harandar Signpost"] = {
1248630,
},
["Magnificent Towering Bookcase"] = {
1248631,
},
["Assemble Headdress"] = {
1248651,
},
["Ghost Gear"] = {
1263310,
},
["Stack of Chronoqueries"] = {
1248769,
},
["Void Splinter"] = {
1248973,
},
["Ensemble: Well-Worn Twilight Cultist's Attire"] = {
1248993,
},
["Wand of Diminutive Proportions"] = {
1248999,
},
["Collect Replica Cursed Forge of the Nathrezim"] = {
1249083,
},
["Collect Replica Forge of Odyn"] = {
1249084,
},
["Collect Illidari Glaiverest"] = {
1249085,
},
["Collect Skyhold Brazier"] = {
1249086,
},
["Collect Skyhold War Table"] = {
1249087,
},
["Collect Illidari Banner"] = {
1249088,
},
["Collect Illidari Skull Sentinel"] = {
1249089,
},
["Collect Valarjar Banner"] = {
1249090,
},
["Collect Valarjar Keg of Celebration"] = {
1249091,
},
["Collect Valarjar Shield Wall"] = {
1249092,
},
["[DNT] Turn Snapdragons"] = {
1249137,
},
["Scroll of Might"] = {
1249178,
},
["Collect Fel Hammer Scouting Map"] = {
1249218,
},
["Collect Preserver's Censer"] = {
1249225,
},
["Collect Dracthyr Weapon Rack"] = {
1249226,
},
["Collect Evoker's Elegant Rug"] = {
1249227,
},
["Collect Augmenter's Opal Banner"] = {
1249228,
},
["Collect Draconic Crafter's Table"] = {
1249229,
},
["Collect Wind Rider Roost"] = {
1249231,
},
["Collect Skyhold Spear Rack"] = {
1249232,
},
["Collect Elven Standing Mirror"] = {
1249242,
},
["Collect Reverent Sin'dorei Statue"] = {
1249243,
},
["Dundun"] = {
1249256,
1298951,
},
["Collect Replica Tome of Fel Secrets"] = {
1249367,
},
["Sunburn"] = {
1249369,
},
["Deal: Cartel Zo"] = {
1249462,
1249463,
},
["Deal: Cartel Ba"] = {
1249465,
1249466,
},
["Deal: Cartel Om"] = {
1249467,
1249468,
},
["Gleeful Glamour - Ethereal"] = {
1249469,
},
["Cartel Transmorpher"] = {
1249473,
},
["Scroll of Elements"] = {
1249538,
},
["Scroll of Fluidity"] = {
1249541,
},
["Ensemble: The Noble's Winter Collection"] = {
1249608,
},
["Ensemble: The Seafarer's Winter Collection"] = {
1249611,
},
["Ensemble: The Drustvar Winter Collection"] = {
1249614,
},
["Ensemble: Void-Touched Winter Collection"] = {
1249622,
},
["Collect Amani Supply Sack"] = {
1249653,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Crafting_Tool03.m2"] = {
1249654,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Storage_Barrel01.m2"] = {
1249655,
},
["Collect Fungarian Barrel"] = {
1249656,
},
["Legionfall Insignia"] = {
1249740,
},
["Collect Founder's Point Street Sign"] = {
1249842,
},
["Collect Founder's Point Navigation Sign"] = {
1249843,
},
["Collect Devastator's Brazier"] = {
1249844,
},
["Vackpack [DNT]"] = {
1249861,
},
["Ensemble: Villager's Forest Attire"] = {
1250083,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Lighting_Lantern01.m2"] = {
1250086,
},
["Collect Sin'dorei Golden Welcome"] = {
1250092,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Lighting_Lantern01_Unlit.m2"] = {
1250093,
},
["Ensemble: Villager's Seaside Attire"] = {
1250109,
},
["Ensemble: Villager's Country Attire"] = {
1250112,
},
["Ensemble: Villager's City Attire"] = {
1250113,
},
["Collect Small Wooden Footstool"] = {
1250219,
},
["Collect Tusked Weapon Rack"] = {
1250220,
},
["Collect Empty Orgrimmar Bathtub"] = {
1250221,
},
["Collect Runed Stone Placard"] = {
1250222,
},
["11.2 Delves - Fungarians01 - V04 - Pickup and Carry Object: Send Event (Hufton)"] = {
1250281,
},
["Whaletested Crest-Horn"] = {
1250285,
},
["Floestrider Crest-Horn"] = {
1250287,
},
["Cragstepper Crest-Horn"] = {
1250288,
},
["Collect Trueshot Lodge Weapon Rack"] = {
1250326,
},
["Collect Replica Tome of the Ancients"] = {
1250327,
},
["Collect Ebon Blade Planning Map"] = {
1250328,
},
["Collect Ebon Blade Tome"] = {
1250329,
},
["Collect Acherus Worktable"] = {
1250330,
},
["Collect Ebon Blade Weapon Rack"] = {
1250332,
},
["Collect \"Autumn's Eternal Bliss\" Painting"] = {
1250343,
},
["Collect \"Heart of Quel'Thalas\" Painting"] = {
1250344,
},
["Collect \"Citadel of Unending Void\" Painting"] = {
1250345,
},
["Collect \"Forest's Bulwark\" Painting"] = {
1250346,
},
["Collect \"The Verdant Underwild\" Painting"] = {
1250347,
},
["Collect Replica Acherus Soul Forge"] = {
1250348,
},
["Collect Ebon Blade Banner"] = {
1250349,
},
["Collect Replica Altar of the Eternal Hunt"] = {
1250352,
},
["Collect Unseen Path Archer's Gallery"] = {
1250353,
},
["Collect Replica Tales of the Hunt"] = {
1250354,
},
["Collect Banner of the Unseen Path"] = {
1250355,
},
["Blistercreepling"] = {
1250360,
},
["Silkcrawler"] = {
1250361,
},
["Gloom Toad"] = {
1250362,
},
["Pangolil"] = {
1250363,
},
["Green Baby Dragonhawk"] = {
1250365,
},
["Azure Sporebat"] = {
1250366,
},
["Purple Swamp Leech"] = {
1250367,
1267222,
},
["Green Swamp Leech"] = {
1250368,
},
["Black Baby Snaplizard"] = {
1250369,
},
["Tan Potadpole"] = {
1250371,
},
["Tan Grovecrawler"] = {
1250373,
},
["Akil Fledgling"] = {
1250374,
},
["Collect Tirisgarde Candle"] = {
1250389,
},
["Collect Tirisgarde War Map"] = {
1250390,
},
["Collect Tirisgarde Brazier"] = {
1250391,
},
["Collect Dreamweaver Banner"] = {
1250392,
},
["Collect Seed of Ages Cutting"] = {
1250393,
},
["Bilebound Ur'zul"] = {
1250481,
},
["Ghastly Ur'zul"] = {
1250482,
},
["Emberwing Heatwave"] = {
1250508,
},
["Lightspire Core"] = {
1250527,
},
["Freightrunner's Flask"] = {
1250533,
},
["Echo of the Evercurse"] = {
1250541,
},
["Mindpiercer's Sigil"] = {
1250546,
},
["Void Execution Mandate"] = {
1250557,
},
["Latch's Crooked Hook"] = {
1254193,
1255379,
},
["Kroluk's Warbanner"] = {
1250563,
},
["Xathuux's Last Roar"] = {
1250564,
},
["Nalorakk's Rage"] = {
1250567,
},
["Collect Replica Altar of Ancient Kings"] = {
1250570,
},
["Collect Silver Hand Banner"] = {
1250571,
},
["Collect Sanctum of Light Hallway Rug"] = {
1250572,
},
["Collect Replica Libram of Ancient Kings"] = {
1250573,
},
["Collect Sanctum of Light Candelabra"] = {
1250574,
},
["Collect Silver Hand Tribute to the Fallen"] = {
1250575,
},
["Collect Silver Hand Weapon Rack"] = {
1250576,
},
["Phase-Lost Slateback"] = {
1250578,
},
["Collect Tirisgarde Banner"] = {
1250579,
},
["Seed of the Devouring Wild"] = {
1250580,
1259351,
},
["Jelly Replicator"] = {
1250584,
},
["Binding Flame"] = {
1250587,
1283373,
},
["Permafrost Reservoir"] = {
1250588,
},
["Crawling Plague"] = {
1250589,
},
["Mycolic Medicine"] = {
1250591,
},
["Collect Founder's Point Gravestone"] = {
1250592,
},
["Collect Small Founder's Point Gravestone"] = {
1250593,
},
["Collect Tall Founder's Point Gravestone"] = {
1250594,
},
["Collect Large Founder's Point Gravestone"] = {
1250595,
},
["Whisper of the Duskwraith"] = {
1250596,
},
["Heart of Wind"] = {
1250599,
},
["Eye of the Drowning Void"] = {
1250601,
},
["Vessel of Souls"] = {
1250602,
},
["Sapling of the Dawnroot"] = {
1250604,
},
["Collect Netherlight Conclave Voidwell"] = {
1250677,
},
["Collect Conclave Pedestal"] = {
1250678,
},
["Collect Netherlight Lightwell"] = {
1250679,
},
["Collect Conjured Altar of the Guardian"] = {
1250680,
},
["Collect Tome of the Corrupt"] = {
1250681,
},
["Lady Marilin's Arcwine Reserve"] = {
1257884,
},
["Everlasting Nosh"] = {
1250721,
},
["Lightgrafted"] = {
1250731,
},
["Thorignir Drake"] = {
1250740,
},
["Night's Embrace"] = {
1250761,
},
["Collect Vrykul Lord's Throne"] = {
1250856,
},
["Collect Legion's Holo-Communicator"] = {
1250858,
},
["Collect Hanging Felsteel Chain"] = {
1250859,
},
["Collect Legion's Fel Torch"] = {
1250860,
},
["Collect Corruption Pit"] = {
1250861,
},
["Collect Legion's Fel Brazier"] = {
1250862,
},
["Add Keystone Affix: Dusk of the Infinite"] = {
1250864,
},
["Add Keystone Affix: Timeways Manifested"] = {
1250865,
},
["Add Keystone Affix: Twilight Reflections"] = {
1250866,
},
["Timerunner's Hearthstone"] = {
1250878,
},
["Leystone Basilisk"] = {
1250879,
},
["Felslate Basilisk"] = {
1250880,
},
["Aquamarine Basilisk"] = {
1250881,
},
["Illidari Dreadstalker"] = {
1250882,
},
["Illidari Blightstalker"] = {
1250884,
},
["Highland Elderhorn"] = {
1250886,
},
["Ensemble: Shoulderguards of the Wastelander Seer"] = {
1250890,
},
["Ensemble: Ancient Capes of the Reshii"] = {
1250891,
},
["Flier Toss"] = {
1250893,
},
["Collect Vertical Felsteel Chain"] = {
1251031,
},
["Collect Forbidden Fork"] = {
1251048,
1262486,
},
["Collect Legion Torture Rack"] = {
1251177,
},
["Collect Eredar Lord's Fel Torch"] = {
1251178,
},
["Collect Tusked Leather Tapestry"] = {
1251179,
},
["Collect Razorwind Banner Pelt"] = {
1251180,
},
["Collect Altar of the Corrupted Flames"] = {
1251181,
},
["Collect Draconic Metalshaper's Anvil"] = {
1251182,
},
["Collect Replica Grathardormu's Hammer"] = {
1251184,
},
["Collect Green Thumb's Watering Can"] = {
1251185,
1262485,
},
["Collect Draconic Auctioneer's Lectern"] = {
1251186,
1262487,
},
["Collect Obsidian Warder Pennant"] = {
1251187,
1262488,
},
["Collect Dark Talon Pennant"] = {
1251188,
},
["Collect Roasted Ram Leg"] = {
1251189,
1262489,
},
["Collect Draconic Trader's Cart"] = {
1251190,
1262490,
},
["Collect Artisan's Measuring Scales"] = {
1251191,
},
["Collect War Creche Teaching Crystal"] = {
1251192,
1262491,
},
["Collect Ancient Weyrn Device"] = {
1251193,
},
["Treetop Highmountain Eagle"] = {
1251255,
},
["Leyfrost Manasaber"] = {
1251257,
},
["Add Keystone Affix: Tyrannically Fortified"] = {
1251259,
},
["Nightwell Manasaber"] = {
1251264,
},
["Arcberry Manasaber"] = {
1251265,
},
["Fel-Scarred Mana Ray"] = {
1251279,
},
["Bloodtooth Mana Ray"] = {
1251281,
},
["Albino Mana Ray"] = {
1251283,
},
["Luminous Mana Ray"] = {
1251284,
},
["Twilight Courser"] = {
1251295,
},
["Golden Sunrunner"] = {
1251297,
},
["Turquoise Courser"] = {
1251298,
},
["Gloomdark Nightmare"] = {
1251300,
},
["Bonesteed of Triumph"] = {
1251305,
},
["Bonesteed of Bloodshed"] = {
1251307,
},
["Bonesteed of Plague"] = {
1251309,
},
["Bonesteed of Oblivion"] = {
1251311,
},
["Collect Silvermoon Privacy Screen"] = {
1251353,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Decor_Screen02.m2"] = {
1251354,
},
["Collect Crimson Lightwood Privacy Screen"] = {
1251355,
},
["Longhorned Sable Talbuk"] = {
1251396,
},
["Garnet Ruinstrider"] = {
1251397,
},
["Longhorned Bleakhoof Talbuk"] = {
1251398,
},
["Longhorned Argussian Talbuk"] = {
1251399,
},
["Longhorned Beryl Talbuk"] = {
1251400,
},
["Amani Sunfeather"] = {
1251433,
},
["Collect Uncrowned Apothecary's Cabinet"] = {
1251442,
},
["Collect Uncrowned Apothecary's Supplies"] = {
1251443,
},
["Collect Uncrowned Banner"] = {
1251444,
},
["Collect Uncrowned Planning Table"] = {
1251445,
},
["Collect Replica Crucible of the Uncrowned"] = {
1251446,
},
["Collect Stolen Copy of the Blood Ledger"] = {
1251447,
},
["Collect Netherlight Conclave Banner"] = {
1251449,
},
["Collect Replica Altar of Light and Shadow"] = {
1251450,
},
["Collect Replica Word of the Conclave"] = {
1251451,
},
["Collect Scroll of the Conclave"] = {
1251452,
},
["Collect Lush Garden Trellis"] = {
1251453,
},
["Collect Colorful Shroomic Egg"] = {
1251454,
},
["Collect Colorful Dotted Egg"] = {
1251455,
},
["Collect Colorful Striped Egg"] = {
1251456,
},
["Collect Spring Blossom Ceiling Light"] = {
1251457,
},
["Collect Spring Blossom Shelf"] = {
1251458,
},
["Sun's Energy"] = {
1251504,
},
["Naloki"] = {
1251593,
},
["Collect Crimson Crystal Column"] = {
1251604,
},
["Collect Crimson Crystal Core"] = {
1251605,
},
["Collect Crimson Crystal Fragment"] = {
1251606,
},
["Amani Windcaller"] = {
1251630,
},
["Ensemble: Villager's Forest Collection"] = {
1251631,
},
["Ensemble: Villager's Seaside Collection"] = {
1251633,
},
["Ensemble: Villager's Country Collection"] = {
1251635,
},
["Ensemble: Villager's City Collection"] = {
1251636,
},
["Collect Draconic Crafter's Forge"] = {
1251637,
},
["Collect Small Razorwind Bar Table"] = {
1251638,
},
["Collect Elemental Altar of the Maelstrom"] = {
1251639,
},
["Collect Replica Words of Wind and Earth"] = {
1251640,
},
["Collect Pedestal of the Maelstrom's Wisdom"] = {
1251641,
},
["Collect Farseer's Furs"] = {
1251642,
},
["Collect Maelstrom Banner"] = {
1251643,
},
["Siphon Silk"] = {
1251647,
},
["Collect Horned Hanging Sconce"] = {
1251656,
},
["Highlands Gobbler"] = {
1251680,
},
["Quirky Turkey"] = {
1251685,
},
["Aubergine Warturkey"] = {
1251689,
},
["Prized Turkey"] = {
1251690,
},
["Frostfall Groveglider"] = {
1251697,
},
["Purple Mana Wyrm"] = {
1251746,
},
["Cindertuft Groveglider"] = {
1251762,
},
["Gloombough Groveglider"] = {
1251764,
},
["Blossombranch Groveglider"] = {
1251765,
},
["Blue Mana Wyrm"] = {
1251770,
},
["Wrathful Mana Wyrm"] = {
1251771,
},
["Void Mana Wyrm"] = {
1251782,
},
["Light Company Guidon"] = {
1251817,
},
["Heart of Ancient Hunger"] = {
1251822,
},
["Akil'zon's Updraft"] = {
1251827,
},
["Collect Painted Wood Scraps"] = {
1251879,
},
["Collect Painted Wood Scrap Pile"] = {
1251880,
},
["Collect Cenarion Arch"] = {
1251881,
},
["Collect Earthen Ring Scouting Map"] = {
1251882,
},
["Collect Maelstrom Chimes"] = {
1251884,
},
["Ensemble: Forged Warmonger's Cloth Armor"] = {
1251895,
},
["Ensemble: Forged Warmonger's Leather Armor"] = {
1251896,
},
["Ensemble: Forged Warmonger's Mail Armor"] = {
1251897,
},
["Ensemble: Forged Warmonger's Plate Armor"] = {
1251898,
},
["Arsenal: Forged Warmonger's Weapons"] = {
1251899,
},
["Collect Bel'ameth Traveler's Pack"] = {
1251901,
},
["Voidstone Barrier"] = {
1251903,
},
["Emerrrgl"] = {
1251934,
},
["Raise a Toast"] = {
1251943,
},
["Voidstone Shielding Array"] = {
1251983,
},
["Ensemble: Prized Warmonger's Cloth Armor"] = {
1252052,
},
["Ensemble: Prized Warmonger's Leather Armor"] = {
1252055,
},
["Ensemble: Prized Warmonger's Mail Armor"] = {
1252056,
},
["Ensemble: Prized Warmonger's Plate Armor"] = {
1252057,
},
["Arsenal: Prized Warmonger's Weapons"] = {
1252059,
},
["Ensemble: Astral Warmonger's Cloth Armor"] = {
1252066,
},
["Ensemble: Astral Warmonger's Leather Armor"] = {
1252068,
},
["Ensemble: Astral Warmonger's Mail Armor"] = {
1252069,
},
["Ensemble: Astral Warmonger's Plate Armor"] = {
1252070,
},
["Arsenal: Astral Warmonger's Weapons"] = {
1252071,
},
["Ensemble: Tidesoaked Battlegear"] = {
1252090,
},
["Consumption Brand"] = {
1252114,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Structure_Statue01_Mirrored.m2"] = {
1252150,
},
["Magic Pet Clicker"] = {
1252228,
},
["Collect Shadowmoon Open-Air Shed"] = {
1252380,
},
["Collect Draenic Fencepost"] = {
1252381,
},
["Collect Draenic Ottoman"] = {
1252382,
},
["Collect Pandaren Wooden Cart"] = {
1252384,
1262462,
},
["Collect Commander's Kafa Mug"] = {
1252385,
1262467,
},
["Collect Ceramic Kafa Mug"] = {
1252386,
},
["Collect Dalaran Kafa Grinder"] = {
1252387,
1262471,
},
["Collect Embroidered Embaari Tent"] = {
1252395,
},
["Collect Draenic Wooden Table"] = {
1252396,
},
["Collect Square Draenic Table"] = {
1252397,
},
["Collect Shadowmoon Greenhouse"] = {
1252398,
},
["Collect Draenic Wooden Wall Shelf"] = {
1252399,
},
["Collect Elodor Armory Rack"] = {
1252400,
},
["Collect Draenei Stargazer's Telescope"] = {
1252401,
},
["Collect Draenethyst Lantern"] = {
1252402,
},
["Collect \"Dawning Hope\" Mosaic"] = {
1252403,
},
["Collect Small Karabor Fountain"] = {
1252441,
},
["Collect Moon-Blessed Barrel"] = {
1252442,
},
["Collect Draenic Basin"] = {
1252443,
},
["Azure Drakefire"] = {
1252638,
},
["Collect Telredor Recliner"] = {
1252639,
},
["Collect Razorwind Cooking Grill"] = {
1252640,
},
["Collect Argussian Circular Rug"] = {
1252647,
},
["Collect Draenei Farmer's Trellis"] = {
1252648,
},
["Collect Draenic Fence"] = {
1252649,
},
["Collect Emblem of the Naaru's Blessing"] = {
1252651,
},
["Collect Draenethyst Sconce"] = {
1252652,
},
["Collect Grand Draenethyst Lamp"] = {
1252653,
},
["Tome of Combat Training"] = {
1252671,
1253373,
},
["Illegal Cosmic Emitter"] = {
1252831,
},
["Biological Vacuum"] = {
1252797,
},
["Bursting Bounty Bundle"] = {
1252822,
},
["Collect Netherlight Command Map"] = {
1252835,
},
["Collect Tusked Weapon Stand"] = {
1252836,
},
["Collect Jagged Orgrimmar Trellis"] = {
1252839,
},
["Collect Hide-Covered Bench"] = {
1252840,
},
["Learn Argent Pets"] = {
1252847,
},
["Collect Draenic Forge"] = {
1252870,
},
["Collect Draenethyst Lamppost"] = {
1252915,
},
["Collect Large Karabor Fountain"] = {
1252916,
},
["Collect Draenethyst String Lights"] = {
1252917,
},
["Empty Crate of Relics"] = {
1253042,
},
["Searching Crate"] = {
1253043,
},
["Collect Sentinel's Moonwing Gaze"] = {
1253095,
},
["Collect Fel Fountain"] = {
1253096,
},
["Withered Saptor's Paw"] = {
1253110,
},
["Lost Idol of the Hash'ey"] = {
1253111,
},
["Sylvan Wakrapuku"] = {
1253112,
},
["Void-Reaper's Libram"] = {
1253113,
},
["Ever-collapsing Void Fissure"] = {
1253114,
},
["Sealed Chaos Urn"] = {
1253115,
},
["Gift of Light"] = {
1253116,
},
["Consecrated Chalice"] = {
1253117,
1259988,
},
["Desecrated Chalice"] = {
1253118,
},
["Holy Retributor's Order"] = {
1253119,
},
["Glorious Crusader's Keepsake"] = {
1253120,
},
["Spore Releasing Device"] = {
1253121,
},
["Gris-gris of Confidence"] = {
1253122,
},
["Chestnut Courser"] = {
1253129,
},
["Brimstone Courser"] = {
1253130,
},
["Unstable Explosive Device"] = {
1253133,
},
["Collect Test Decor"] = {
1253273,
},
["Areyn's Elrendar Red"] = {
1257863,
},
["Sheri's Laughing Rose"] = {
1257892,
},
["Limien's Arcane Infusion"] = {
1257887,
},
["Kryenna's Khadgar's Imitation"] = {
1258410,
},
["Landraelanis' Muskmelon Draught"] = {
1257885,
},
["Heron's Vision of Cloudwalking"] = {
1256593,
},
["Nara's Essence of Butterfly"] = {
1257889,
},
["Duskwither's Dancing Merlot"] = {
1257888,
},
["Vehn's Shimmerveil Blanc"] = {
1257893,
},
["Abyss Sabre"] = {
1253357,
},
["Torment's Duality"] = {
1253358,
},
["Radiant Foil"] = {
1253359,
},
["Unstable Mana-Locket"] = {
1253360,
},
["Quarelestra's Sanguine Affair"] = {
1257891,
},
["Holding a Potatoad"] = {
1253466,
},
["Collect Eversong Feast Platter"] = {
1253494,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Food_LargePlatter02.m2"] = {
1253495,
},
["Collect Eversong Dessert Platter"] = {
1253496,
},
["Collect Goldenmist Grapes"] = {
1253498,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Food_Meat01.m2"] = {
1253499,
},
["Collect Sumptuous Berry Pie"] = {
1253500,
},
["[DNT] [AUTOGEN] Collect Elegant Silvermoon Dessert Tray - DO NOT USE - duplicate"] = {
1253501,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Food_Cheese01.m2"] = {
1253502,
},
["Blessed Signet"] = {
1253547,
},
["Lightgrasp Worldroot"] = {
1253549,
},
["Nullified Quarterstaff"] = {
1253550,
1253551,
},
["Collect Fungarian Banner"] = {
1253684,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Decor_Banner02.m2"] = {
1253685,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Storage_Barrel_Fel_01.m2"] = {
1253687,
},
["Collect Hide-Covered Wall Shelf"] = {
1253706,
},
["Collect Tusked Chandelier"] = {
1253713,
},
["Collect Tusked Sconce"] = {
1253714,
},
["Collect Wolf Pelt Rug"] = {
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
["Collect Fungarian Sack"] = {
1253719,
},
["Collect Elegant Elven Chandelier"] = {
1253720,
},
["Collect Gilded Silvermoon Candelabra"] = {
1253721,
},
["Collect Sin'dorei Winged Chaise"] = {
1253829,
},
["Collect Wooden Planter Pot"] = {
1253894,
},
["Collect Wooden Planter Row"] = {
1253895,
},
["Collect Founder's Point Fence"] = {
1253896,
},
["Collect Long Founder's Point Fence"] = {
1253897,
},
["Collect Razorwind Wheelbarrow"] = {
1253898,
},
["Collect Ornate Ironforge Bench"] = {
1253922,
},
["Brilliant Petalwing"] = {
1253924,
},
["Vibrant Petalwing"] = {
1253927,
},
["Cerulean Sporeglider"] = {
1253929,
},
["Ruddy Sporeglider"] = {
1253938,
},
["Collect Boralus Barrel"] = {
1254099,
},
["Collect Tidesage's Bookcase"] = {
1254100,
},
["Collect Covered Wooden Desk"] = {
1254101,
},
["Collect Sturdy Wooden Desk"] = {
1254102,
},
["Collect Open Sack of Roasted Kafa"] = {
1254104,
1262468,
},
["Collect Sealed Sack of Roasted Kafa"] = {
1254105,
},
["Collect Dalaran Espresso Machine"] = {
1254106,
},
["Collect Purified Troll Pitcher"] = {
1254107,
},
["Collect Amani Horn Beaker"] = {
1254108,
},
["Collect Amani Horn Cup"] = {
1254109,
},
["Collect Fungal Pergola"] = {
1254110,
},
["Lil' Chompers"] = {
1254162,
},
["Slippery Saul"] = {
1254201,
},
["Fishmonger May"] = {
1254207,
},
["Fishstick Keith"] = {
1254208,
},
["Festive Eve"] = {
1254212,
},
["Bundled-Up Bob"] = {
1254213,
},
["Unstable Felheart Crystal"] = {
1254339,
1266821,
},
["Hexed Potatoad"] = {
1254376,
},
["Fledgling Warden's Companion"] = {
1254381,
},
["Refueling Orb"] = {
1254752,
},
["Collect Admiralty's Upholstered Chair"] = {
1254602,
},
["Collect Boralus Fence"] = {
1254603,
},
["Collect Boralus Fencepost"] = {
1254604,
},
["Collect Proudmoore Shipping Crate"] = {
1254605,
},
["Collect Small Hull'n'Home Table"] = {
1254606,
},
["Collect Large Hull'n'Home Table"] = {
1254607,
},
["Collect Admiral's Chandelier"] = {
1254608,
},
["Collect Hull'n'Home Dresser"] = {
1254609,
},
["Collect Bowhull Bookcase"] = {
1254610,
},
["Collect Brennadam Coop"] = {
1254611,
},
["Collect Admiralty's Copper Lantern"] = {
1254612,
},
["Collect Brennadam Grinder"] = {
1254613,
},
["Collect Stormsong Water Pump"] = {
1254614,
},
["Collect Stormsong Stove"] = {
1254615,
},
["Collect Tiragarde Emblem"] = {
1254616,
},
["Collect Boralus Bookshelf"] = {
1254617,
},
["Collect Tidesage's Double Bookshelves"] = {
1254618,
},
["Collect Admiral's Bed"] = {
1254619,
},
["Collect Hull'n'Home Chair"] = {
1254620,
},
["Collect Admiral's Low-Hanging Chandelier"] = {
1254621,
},
["Collect Green Boralus Market Tent"] = {
1254623,
},
["Radiant Blessing"] = {
1254624,
},
["Collect Founder's Point Framed Torch"] = {
1254625,
},
["Collect Long Old Founder's Point Fence"] = {
1254626,
},
["Collect Old Founder's Point Fence"] = {
1254627,
},
["Collect Founder's Point Fencepost"] = {
1254628,
},
["Collect Old Founder's Point Fencepost"] = {
1254629,
},
["Collect Founder's Point Waterwheel"] = {
1254630,
},
["Collect Broken Founder's Point Fence"] = {
1254632,
},
["Collect Old Broken Founder's Point Fence"] = {
1254633,
},
["Collect Plush Cushioned Chair"] = {
1254636,
},
["Solar Core Igniter"] = {
1254638,
1257989,
},
["Collect Lush Garden Fungal Basin"] = {
1254639,
},
["Solarflare Prism"] = {
1254640,
},
["Rotting Globule"] = {
1254641,
1257925,
},
["[DNT] Kill Credit - Item Purchased"] = {
1254734,
},
["Coffer Key Shard"] = {
1254774,
},
["Heartglow Listener"] = {
1254822,
},
["Collect Copper Stormsong Well"] = {
1254844,
},
["Collect Tiragarde Treasure Chest"] = {
1254846,
},
["Collect Proudmoore Green Drape"] = {
1254847,
},
["Collect Copper Tidesage's Sconce"] = {
1254848,
},
["K'areshi Scientific Expedition Supply Surprise"] = {
1254850,
},
["Collect Tied-Right Leather Curtains"] = {
1254852,
},
["Set Keystone Map: Windrunner Spire"] = {
1254855,
},
["Collect Founder's Point Front Door"] = {
1254859,
},
["Collect \"The High Exarch\" Painting"] = {
1254913,
},
["Collect \"The Ranger of the Void\" Painting"] = {
1254914,
},
["Collect \"The Harbinger\" Painting"] = {
1254915,
},
["Collect \"The Redeemer\" Painting"] = {
1254916,
},
["Mechanical Prototype Panther MK-0"] = {
1255159,
},
["Steel Prototype Panther MK-0"] = {
1255179,
},
["Collect Demonic Storage Chest"] = {
1255212,
},
["Collect Seaworthy Boralus Bell"] = {
1255213,
},
["Collect Dornogal Framed Rug"] = {
1255214,
},
["Collect Stonelight Countertop"] = {
1255215,
},
["Collect Boulder Springs Recliner"] = {
1255216,
},
["Collect Boulder Springs Hot Tub"] = {
1255217,
},
["Starspark Netherdrake"] = {
1255246,
},
["Set Keystone Map: Maisara Caverns"] = {
1255252,
},
["Felscorned Vilebrood Vanquisher"] = {
1255264,
},
["Aln-Bound Essence"] = {
1255277,
},
["Tangle of Vibrant Vines"] = {
1255278,
},
["Set Keystone Map: Pit of Saron"] = {
1255365,
},
["Set Keystone Map: Nexus-Point Xenas"] = {
1255396,
},
["Brawler's Healing Brute Punch"] = {
1255411,
},
["Set Keystone Map: Magisters' Terrace"] = {
1255430,
},
["Slayer's Felscorned Shrieker"] = {
1255431,
},
["Brawler's Fight Tonic of Strength"] = {
1255432,
},
["Brawler's Fight Tonic of Agility"] = {
1255439,
},
["Brawler's Fight Tonic of Intellect"] = {
1255440,
},
["Collect Founder's Point Standing Torch"] = {
1255442,
},
["Collect Razorwind Banded Planter"] = {
1255443,
},
["Collect Earthen Etched Throne"] = {
1255445,
},
["Collect Freywold Bench"] = {
1255446,
},
["Collect Dornogal Bookcase"] = {
1255447,
},
["Collect Rambleshire Resting Platform"] = {
1255448,
},
["Feldruid's Scornwing Form"] = {
1255451,
},
["Felscorned Wolfhawk"] = {
1255456,
},
["Archmage's Felscorned Disc"] = {
1255463,
},
["Felscorned Grandmaster's Companion"] = {
1255467,
},
["Felscorned Highlord's Charger"] = {
1255471,
},
["High Priest's Felscorned Seeker"] = {
1255475,
},
["Shadowblade's Felscorned Omen"] = {
1255477,
},
["Farseer's Felscorned Tempest"] = {
1255478,
},
["Felscorned Netherlord's Dreadsteed"] = {
1255480,
},
["Felscorned War Wyrm"] = {
1255482,
},
["Collect Fallside Lantern"] = {
1255490,
},
["Collect Freywold Seat"] = {
1255491,
},
["Collect Freywold Table"] = {
1255492,
},
["Collect Dornogal Brazier"] = {
1255493,
},
["Collect Dornogal Hanging Lantern"] = {
1255494,
},
["Collect Dornogal Hanging Sconce"] = {
1255495,
},
["Collect Coreway Sentinel Lamppost"] = {
1255496,
},
["Collect Earthen Chain Wall Shelf"] = {
1255714,
},
["Collect Fallside Storage Tent"] = {
1255715,
},
["Collect Algari Fence"] = {
1255716,
},
["Collect Algari Fencepost"] = {
1255717,
},
["Collect Freywold Fountain"] = {
1255718,
},
["Collect Forgeground Market Bins"] = {
1255719,
},
["Collect Earthen Storage Crate"] = {
1255720,
},
["Collect Meadery Storage Chest"] = {
1255721,
},
["Collect Earthen Contender's Target"] = {
1255722,
},
["Collect Replica Awakening Machine Stasis Pod"] = {
1255723,
},
["Collect Gundargaz Grand Keg"] = {
1255724,
},
["Collect Meadery Storage Barrel"] = {
1255725,
},
["Collect Dried Gilnean Roses"] = {
1255726,
},
["Collect Hyjal Climbing Vine"] = {
1255727,
1262464,
},
["Collect Ancient Zandalari Ritual Scroll"] = {
1255728,
1262465,
},
["Collect Pylon Fragment"] = {
1255729,
1262472,
},
["Collect Inactive Filigree Moon Lamp"] = {
1255730,
},
["Collect Ornamental Proudmoore Anchor"] = {
1255731,
1262476,
},
["Collect Elegant Elven Canopy Bed"] = {
1255732,
},
["Collect Gemmed Elven Chest"] = {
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
["Felscorned Scythe of the Unmaker"] = {
1255777,
},
["Key to the Arcantina"] = {
1255801,
1258081,
},
["Radiant Sunstone"] = {
1255804,
},
["Fallen King's Corrupted Blades"] = {
1255831,
},
["Collect Reliquary Tent"] = {
1255873,
},
["[DNT] [AUTOGEN] Collect Horde Warlord's Throne - DO NOT USE - new asset here"] = {
1255874,
},
["Collect Horde Warlord's Throne"] = {
1255876,
},
["Collect Bel'ameth Front Door"] = {
1255877,
},
["Collect Lunar Celebrant's Aquarium"] = {
1255878,
},
["Collect Tirisfal Hollow Campfire"] = {
1255900,
},
["Collect Blightfire Candle"] = {
1255901,
},
["Collect Replica Rumbling Wastes Drill Pod"] = {
1255902,
},
["Collect Gundargaz Candelabra"] = {
1255903,
},
["Collect Lunar Celebrant's Cradle"] = {
1255904,
},
["Collect Lunar Celebrant's Wide Pillow Roll"] = {
1255905,
},
["Collect Lunar Celebrant's Pillow Roll"] = {
1255906,
},
["Collect Lunar Celebrant's Privacy Screen"] = {
1255907,
},
["Scythe of the Unmaker"] = {
1255968,
1255977,
},
["Collect Lunar Celebrant's Ornate Vanity"] = {
1255991,
},
["Collect Lunar Celebrant's Compact"] = {
1255992,
},
["Collect Lunar Celebrant's Bamboo Canister"] = {
1255993,
},
["Collect Lunar Celebrant's Tea Tray"] = {
1255994,
},
["Collect Lunar Celebrant's Teacup"] = {
1255995,
},
["Collect Lunar Celebrant's Teapot"] = {
1255996,
},
["Collect Lunar Celebrant's Tea Set"] = {
1255997,
},
["Collect Lunar Celebrant's Vase with Maple Branch"] = {
1255998,
},
["Scoped Max Falcon Stealth 90"] = {
1256057,
1269952,
},
["Ensemble: Sargerei Commander's Felscorned Regalia"] = {
1256063,
},
["Ensemble: Sargerei Commander's Lightbound Regalia"] = {
1256064,
},
["Ensemble: Sargerei Commander's Hellforged Regalia"] = {
1256065,
},
["Ensemble: Sargerei Commander's Voidscarred Regalia"] = {
1256066,
},
["Illusion: Felshatter"] = {
1256110,
},
["Ensemble: Tideskorn Hunter's Munitions"] = {
1256149,
},
["Ensemble: Windrunner Quivers"] = {
1256152,
},
["Arsenal: Arms of the Felforged Knight"] = {
1256156,
},
["Ensemble: Mantles of the Nightwell"] = {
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
["Collect Purified Crude Axe"] = {
1256290,
},
["Collect Revered Deepstone Table"] = {
1256291,
},
["[DNT] [AUTOGEN] Collect 12PM_Primitive_Furniture_Bed01.m2"] = {
1256292,
},
["Auspicious Pixiu"] = {
1256380,
},
["The Eternal Egg"] = {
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
["Collect Elegant Covered Bench"] = {
1256430,
},
["Collect Elegant Carved Bench"] = {
1256432,
},
["Collect Grand Elven Bookcase"] = {
1256434,
},
["Collect Replica Sky's Hope"] = {
1256436,
},
["[DNT] [AUTOGEN] Collect 11WE_WildElves_Decor_HangingBanner03.m2"] = {
1256438,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Crafting_Forge01.m2 - DUPLICATE do not use"] = {
1256440,
},
["Collect Bound Silvermoon Drapes"] = {
1256442,
},
["Collect Veilroot Fountain"] = {
1256444,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Navigation_FenceCapper01.m2 - DUPLICATE do not use"] = {
1256447,
},
["Collect Unearthed Amani Sarcophagus Lid"] = {
1256448,
},
["Collect Leather-Bound Haranir Wall Shelf"] = {
1256450,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_Jug01.m2"] = {
1256452,
},
["Collect [DNT] [AUTOGEN] 12RU_Rutaani_Decor_Fountain01_LightBloom.m2"] = {
1256454,
},
["Collect [DNT] [AUTOGEN] 12RU_Rutaani_Storage_SporePod01_LightBloom.m2"] = {
1256456,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone01.m2"] = {
1256459,
},
["Collect Rutaani Sporepod"] = {
1256461,
},
["Collect Ritual-Cursed Sarcophagus"] = {
1256463,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_WallShelf01.m2"] = {
1256465,
},
["Collect Unearthed Amani Sarcophagus Base"] = {
1256467,
},
["Collect [DNT] [AUTOGEN] 12RU_Rutaani_Storage_SporeContainer01_Lightbloom.m2"] = {
1256469,
},
["Collect [DNT] [AUTOGEN] 12RU_Rutaani_Storage_SporeContainer01.m2"] = {
1256471,
},
["Collect Small Elegant Padded Chair"] = {
1256473,
},
["Collect Masterful Sin'dorei Gravestone"] = {
1256475,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone05.m2"] = {
1256477,
},
["Collect Sin'dorei Honor Stone"] = {
1256479,
},
["Collect Diamond Honor Stone"] = {
1256482,
},
["Collect Elegant Elven Desk"] = {
1256484,
},
["Collect Carved Elven Bookcase"] = {
1256487,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Furniture_Table01.m2"] = {
1256488,
},
["Collect Grand Elven Bench"] = {
1256489,
},
["Collect Sunsmoke Censer DEPRECATED DONT USE"] = {
1256490,
},
["Collect Embroidered Sunfury Chair"] = {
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
["Collect Rootbound Vat"] = {
1256500,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Navigation_Signpost01.m2"] = {
1256501,
},
["Collect Harandar Signpost"] = {
1256502,
},
["Depthdiver's Used Tank"] = {
1256521,
},
["Shadowlands Timewalking Marker"] = {
1256534,
},
["Collect Thalassian Chest"] = {
1256587,
},
["Collect Astalor's Hookah"] = {
1256588,
},
["Collect 590 Quel'Lithien Red Display Bottle"] = {
1256589,
},
["Collect Thalassian Academy Dictation Device"] = {
1256590,
},
["Collect Sin'dorei Wine Display"] = {
1256591,
},
["Collect Goldshire Wardrobe"] = {
1256595,
},
["Collect Iskaaran Open-Air Tent"] = {
1256596,
},
["Collect Iskaaran Smith's Anvil"] = {
1256597,
},
["Collect Iskaaran Cookpot"] = {
1256598,
},
["Collect Iskaaran Hanging Lampfish"] = {
1256599,
},
["Collect Iskaaran Hanging Lantern"] = {
1256600,
},
["Collect Iskaaran Standing Lantern"] = {
1256601,
},
["Collect Tuskarr Meditative Incense Burner"] = {
1256602,
},
["Collect Tuskarr Crabber's Basket"] = {
1256603,
},
["Collect Fur-Adorned Iskaaran Worktable"] = {
1256604,
},
["Collect Tuskarr Postbag"] = {
1256605,
},
["Collect Finned Iskaaran Teapot"] = {
1256606,
},
["Collect Iskaaran Charcuterie Board"] = {
1256607,
},
["Collect Big Kinook's Legendary Soup Pot"] = {
1256608,
},
["Collect Arch of Iskaara"] = {
1256609,
},
["Collect Scarred Orcish Spear"] = {
1256610,
},
["Collect Clefthoof Hide Rug"] = {
1256611,
},
["Collect Weathered History of the Warchiefs"] = {
1256612,
},
["Collect Sandy Vulpera Tapestry"] = {
1256613,
},
["Collect Lush Garden Butterfly Sconce"] = {
1256614,
},
["Collect Spring Blossom Wreath"] = {
1256615,
},
["Arsenal: Mo'arg Swords"] = {
1256620,
},
["Arsenal: Bone Scythes"] = {
1256623,
},
["Arsenal: Immortal Maces"] = {
1256624,
},
["Arsenal: Mo'arg Hornmaces"] = {
1256625,
},
["Arsenal: Gems of the Lightforged Draenei"] = {
1256626,
},
["Cobalt Phase-Hunter"] = {
1256677,
},
["Everlasting Rock"] = {
1256686,
},
["Undreamt God's Oozing Vestige"] = {
1256790,
},
["Ensemble: World-Defiler's Battle Armor"] = {
1256805,
},
["Collect Short Wooden Cabinet"] = {
1256806,
},
["Collect Coal-Fired Stovetop"] = {
1256807,
},
["Collect Sturdy Wooden Washbasin"] = {
1256808,
},
["Collect Sturdy Wooden Bathtub"] = {
1256809,
},
["Ensemble: Zealous Felslingers Battle Armor"] = {
1256810,
},
["Collect Banner of the Ebon Blade"] = {
1256817,
},
["Collect Artisanal Display Tent"] = {
1256818,
},
["Collect Eversong Crystal Glass"] = {
1256819,
},
["Collect 590 Quel'Lithien Red"] = {
1256820,
},
["Collect \"Silvermoon in Summer\" Painting"] = {
1256821,
},
["Collect \"The Last Day of the Semester\" Painting"] = {
1256822,
},
["Collect \"A Bridge Over Calm Waters\" Painting"] = {
1256823,
},
["Collect \"Family Portrait\" Painting"] = {
1256824,
},
["Collect \"Brunch and a Book\" Unframed Painting"] = {
1256825,
},
["Collect \"Eversong in Bloom\" Painting"] = {
1256826,
},
["Collect \"Nature's Strength\" Painting"] = {
1256827,
},
["Collect \"River's Protectors\" Unframed Painting"] = {
1256828,
},
["Collect \"Isolation\" Unframed Painting"] = {
1256829,
},
["Collect \"The Fallen Protectors\" Unframed Painting"] = {
1256830,
},
["Collect \"Autumnal Eversong\" Unframed Painting"] = {
1256831,
},
["Collect \"Reclamation\" Unframed Painting"] = {
1256832,
},
["Collect \"Brunch and a Book\" Painting"] = {
1256833,
},
["Collect \"Autumnal Eversong\" Painting"] = {
1256834,
},
["Collect \"Isolation\" Painting"] = {
1256835,
},
["Collect \"Reclamation\" Painting"] = {
1256836,
},
["Collect \"The Light Blooms\" Painting"] = {
1256837,
},
["Collect \"The Fallen Protectors\" Painting"] = {
1256838,
},
["Collect \"River's Protectors\" Painting"] = {
1256839,
},
["Fathom-Tested Tank"] = {
1256868,
},
["Nalorakk's Breath Tank"] = {
1256869,
},
["Reinforced Joints"] = {
1256871,
},
["Depth Grease"] = {
1256872,
},
["Pahk Trench Fins"] = {
1256873,
},
["Gaze of the Alnseer"] = {
1256896,
},
["Calamitous Carrion"] = {
1257058,
},
["Starshard Whelpling"] = {
1257069,
},
["Collect Sandy Vulpera Banner"] = {
1257070,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Crafting_WeaponRack01.m2"] = {
1257071,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Crafting_WeaponRack01_Empty.m2"] = {
1257072,
},
["Collect Purified Crude Hammer"] = {
1257073,
},
["Collect Fresh Canvas"] = {
1257074,
},
["Collect \"The Light Blooms\" Unframed Painting"] = {
1257075,
},
["Collect Open Sturdy Wooden Crate"] = {
1257077,
},
["Convalescent Carrion"] = {
1257081,
},
["Insignia of the Broken Isles"] = {
1257179,
},
["Canvas Vendor Unlock [DNT]"] = {
1257276,
},
["Collect Sin'dorei Artisan's Easel"] = {
1257513,
},
["Memento of Epoch Challenges"] = {
1257555,
1282312,
},
["Conqueror's Astral Varnish"] = {
1257668,
},
["Conqueror's Astral Lacquer"] = {
1257669,
},
["Collect Small Orgrimmar Tusked Bed"] = {
1257688,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Furniture_Table02.m2"] = {
1257689,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Structure_Cage01.m2"] = {
1257690,
},
["Collect Root-Woven Door"] = {
1257691,
},
["KC: Eagle Feather Collected (DNT)"] = {
1257719,
},
["Exodar Replica"] = {
1257742,
},
["Silvermoon Parade"] = {
1259659,
},
["Collect Razorwind Smith's Hammer"] = {
1257929,
},
["Collect Razorwind Miner's Pickaxe"] = {
1257930,
},
["Collect Razorwind Woodworker's Hand Saw"] = {
1257931,
},
["Collect Razorwind Crafter's Chisel"] = {
1257932,
},
["Collect Razorwind Peon's Shovel"] = {
1257933,
},
["Collect Triple-Tested Steam Valve"] = {
1257951,
},
["Collect Mad Science Blueprints"] = {
1257952,
},
["Collect Safety Electrical Cabling"] = {
1257953,
},
["Collect Mechagon Control Console"] = {
1257954,
},
["Collect Sticky Lever"] = {
1257955,
},
["Collect Dual-Action Turbo Pro Lever"] = {
1257956,
},
["Collect Mechanical Gauge"] = {
1257957,
},
["Collect Dual Mechanical Gauge"] = {
1257958,
},
["Collect Lively Pistons"] = {
1257959,
},
["Collect Sturdy Drive Belt"] = {
1257960,
},
["Collect Blue-Glo Lantern"] = {
1257961,
},
["Collect Z-205 Mechanical Device"] = {
1257962,
},
["Collect Well-Oiled Machine Cog"] = {
1257963,
},
["Collect Jury-Rigged Electrical Couple"] = {
1257964,
},
["[DNT] [AUTOGEN] Collect Gnomeregan Recyli-Kiln - DO NOT USE - duplicate"] = {
1257965,
},
["Collect Miniature Charging Station"] = {
1257966,
},
["Collect Galvanic Storage and Maintenance Device"] = {
1257967,
},
["Collect Spring Blossom Hanging Chair"] = {
1257968,
},
["[DNT] [AUTOGEN] Collect Sandy Vulpera Banner - do not use - duplicate"] = {
1258211,
},
["Collect Small Razorwind Square Table"] = {
1258212,
},
["Collect Ogre Champion's Prized Skull"] = {
1258213,
},
["[DNT] Count Loot"] = {
1258271,
},
["Litany of Lightblind Wrath"] = {
1258275,
},
["Beacon of Lightblind Wrath"] = {
1258283,
},
["Collect Razorwind Logger's Axe"] = {
1258421,
},
["Volatile Void Suffuser"] = {
1258535,
},
["Thunderhoof Celestial"] = {
1258573,
},
["Stormgilded Celestial"] = {
1258574,
},
["Brewing Storm"] = {
1258768,
1258769,
1258770,
1258771,
},
["Ensemble: Triumvirate High Guard's Battlegear"] = {
1258612,
},
["Ensemble: Forgotten Conservatory Clothes"] = {
1258614,
},
["Ensemble: Eredath Lightseeker's Regalia"] = {
1258617,
},
["Commendation of the Court of Harvesters"] = {
1258627,
},
["Commendation of the Wild Hunt"] = {
1258629,
},
["Commendation of the Undying Army"] = {
1258631,
},
["Commendation of the Ascended"] = {
1258633,
},
["Commendation of Ve'nari"] = {
1258634,
},
["Commendation of the Avowed"] = {
1258635,
},
["Commendation of the Court of Night"] = {
1258636,
},
["Commendation of the Ember Court"] = {
1258637,
},
["Commendation of the Stitchmasters"] = {
1258642,
},
["Collect Ineffective Mechanical Privacy Screen"] = {
1258643,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_RopeHanging02_NonAnimated.m2"] = {
1258644,
1262492,
},
["Commendation of Marasmius"] = {
1258645,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Cooking_BBQRoaster01.m2"] = {
1258646,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Cooking_Plate01.m2"] = {
1258647,
},
["Commendation of the Death's Advance"] = {
1258648,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Crafting_Canvas09.m2"] = {
1258650,
},
["Collect \"Eversong Lantern\" Painting"] = {
1258651,
},
["Commendation of the Archivist's Codex"] = {
1258652,
},
["Commendation of the Enlightened"] = {
1258653,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_Chandelier01_Void.m2"] = {
1258654,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_LanternHanging04_Void.m2"] = {
1258655,
},
["Light of the Cosmic Crescendo"] = {
1258672,
},
["Ghostflower Tea with Sunfruit"] = {
1258850,
},
["P.O.S.T. Assistant"] = {
1258852,
},
["Collect Root-Woven Window"] = {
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
["Collect Large Razorwind Gazebo"] = {
1258902,
},
["Taeshalach"] = {
1258970,
},
["Scruffbeak"] = {
1258975,
},
["Arsenal: Odyn's Spears"] = {
1258983,
},
["Wraps of Cosmic Madness"] = {
1259103,
1259153,
},
["Collect Undermine Mechanic's Hanging Lamp"] = {
1259136,
},
["Collect Undermine Alleyway Sconce"] = {
1259137,
},
["Collect Silvermoon Barrel"] = {
1259138,
},
["Collect Elwynn Apple Tree"] = {
1259139,
},
["Collect Founder's Point Apple Tree"] = {
1259161,
},
["Collect Spring-Powered Pointer"] = {
1259162,
},
["Collect Zul'Aman Ancestral Fountain"] = {
1259163,
},
["Collect Amani Water Well"] = {
1259164,
},
["Collect Elegant Table Lamp"] = {
1259165,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Cooking_Bowl01.m2"] = {
1259166,
},
["Collect Purified Troll Loop"] = {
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
["Collect Gnomish Tesla Tower"] = {
1259251,
},
["Collect Moonclasp Satchel"] = {
1259252,
},
["Collect Incontinental Table Lamp"] = {
1259253,
},
["Vaelgor's Final Stare"] = {
1259293,
},
["Collect Razorwind Iron Chandelier"] = {
1259312,
},
["Locus-Walker's Ribbon"] = {
1259314,
},
["Collect Low-Hanging Razorwind Iron Chandelier"] = {
1259315,
},
["Collect Small Jagged Orgrimmar Trellis"] = {
1259316,
},
["Collect Razorwind Shores Canoe"] = {
1259320,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Defense_Banner01.m2"] = {
1259321,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Storage_Urn01.m2"] = {
1259322,
},
["Collect Purified Ancient Urn"] = {
1259323,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Defense_Banner02.m2"] = {
1259324,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Furniture_Table02.m2"] = {
1259325,
},
["Ensemble: Fireplume Regalia"] = {
1259428,
},
["Ensemble: Sprite Darter's Wings"] = {
1259430,
},
["Ensemble: Celestial Observer"] = {
1259468,
},
["Rearmed Trap"] = {
1259472,
1259706,
},
["Collection: Wings of Awakening"] = {
1259474,
},
["Collection: Baby Murloc Satch-Shells"] = {
1259484,
},
["Shadow of the Empyrean Requiem"] = {
1259518,
},
["Collect Champion Brawler's Gloves"] = {
1259617,
},
["Flora Frenzy"] = {
1259660,
},
["Sandbox Horse"] = {
1259687,
},
["Collect Silvermoon Gemmed Chair"] = {
1259841,
},
["Collect Silvermoon Bench"] = {
1259843,
},
["Collect Silvermoon Fencepost"] = {
1259844,
},
["Collect Sin'dorei Sleeper"] = {
1259847,
},
["Collect Razorwind Shores Front Door"] = {
1259849,
},
["[DNT] [AUTOGEN] Collect Legion's Fel Brazier - DO NOT USE - new asset in place"] = {
1259919,
},
["Fortune's Waving Cat"] = {
1259999,
},
["The Professor's Pentagold Polyhedron"] = {
1260050,
},
["Collect Draconic Sconce"] = {
1260067,
},
["Collect Valdrakken Oven"] = {
1260068,
},
["Collect Draconic Scribe's Basin"] = {
1260069,
},
["Collect Five Flights' Grimoire"] = {
1260070,
},
["Collect Silvermoon Fence"] = {
1260071,
},
["Collect Silvermoon Front Door"] = {
1260072,
},
["Collect Open Rust-Plated Storage Crate"] = {
1260218,
},
["Collect Leftover Undermine Takeout"] = {
1260219,
},
["Collect Razorwind Standing Tusk"] = {
1260220,
},
["Collect Kharanos Stone Bed"] = {
1260221,
},
["Collect Shadowforge Lamppost"] = {
1260222,
},
["Collect Ornate Dwarven Wardrobe"] = {
1260241,
},
["Fetid Dartfrog Idol"] = {
1260244,
},
["Griftah's Fool-Proof Embellishing Powder"] = {
1260254,
},
["Ranger-Captain's Iridescent Insignia"] = {
1260265,
},
["Silverstrike Trick Shot"] = {
1260266,
},
["Collect Qalashi Goulash"] = {
1260274,
},
["Collect Sunsmoke Censer"] = {
1260275,
},
["Collect Razorwind Porch Chair"] = {
1260276,
},
["Collect Purified Troll Pendant"] = {
1260280,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_RopeKnot01.m2"] = {
1260281,
},
["Untainted Grove Crawler"] = {
1260354,
},
["Echo of Aln'sharan"] = {
1260356,
},
["Collect Shadowforge Stone Chair"] = {
1260360,
},
["[DNT] [AUTOGEN] Collect Kharanos Stone Bed - DO NOT USE - new asset present"] = {
1260361,
},
["Collect Wingrest Signal Brazier"] = {
1260363,
},
["Collect Valdrakken Hanging Lamp"] = {
1260364,
},
["Collect Valdrakken Lamppost"] = {
1260365,
},
["Collect Valdrakken Hanging Cauldron"] = {
1260366,
},
["Nullsight"] = {
1260459,
},
["Verdant Rutaani Seed"] = {
1260483,
},
["Radiant Plume"] = {
1260592,
1265806,
},
["Gloom-Spattered Dreadscale"] = {
1260627,
1260633,
},
["Collect Stormwind Forge"] = {
1260651,
},
["Collect Conjured Archive of the Tirisgarde"] = {
1260652,
},
["Collect Illidari Tent"] = {
1260653,
},
["Collect Replica Hammer of Khaz'goroth"] = {
1260654,
},
["Collect Large Legion Candle"] = {
1260655,
},
["Collect Small Legion Candle"] = {
1260656,
},
["Collect Replica Chronicle of Ages"] = {
1260657,
},
["Collect Arcan'dor Cutting Fountain"] = {
1260659,
},
["Collect Nightspire Fountain"] = {
1260660,
},
["Collect Magistrix's Garden Fountain"] = {
1260661,
},
["Collect Silvermoon Training Dummy"] = {
1260663,
},
["Collect Purified Troll Amulet"] = {
1260664,
},
["Collect Sanctuary's Horadric Cube"] = {
1260747,
},
["Thalassian Competitor's Bow"] = {
1260760,
},
["Steward's Bauble"] = {
1260784,
},
["Wretched Dredger's Brand"] = {
1260864,
},
["Collect Smoke Lamppost"] = {
1260891,
},
["Collect Gilnean Banded Crate"] = {
1260897,
},
["Collect Small Gilnean Table"] = {
1260901,
},
["Collect Replica Tome of Blighted Implements"] = {
1260903,
},
["Collect Tauren Jeweler's Roller"] = {
1260911,
},
["Collect [DNT] Tauren Soup Pot - do not use - new asset"] = {
1260912,
},
["Collect Zandalari War Chandelier"] = {
1260915,
},
["Collect Pentagonal Valdrakken Tapestry"] = {
1260926,
},
["Collect Amani Crafter's Tool Rack"] = {
1260927,
},
["Collect Hash'ey Heartbroth Cauldron"] = {
1260928,
},
["Collect Amani Spearhunter's Spit"] = {
1260929,
},
["Collect Empty Amani Cauldron"] = {
1260930,
},
["Collect Carved Idol of Nalorakk, Loa of War"] = {
1260931,
},
["Collect Banner of the Amani Tribe"] = {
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
["Collect Carved Idol of Jan'alai, Loa of Fire"] = {
1260978,
},
["Collect Boiling Amani Cauldron"] = {
1260979,
},
["Wine Barrel"] = {
1260985,
},
["Frostwall Forge"] = {
1260987,
},
["Blackrock Weapon Rack"] = {
1260988,
},
["Ancestral Signal Brazier"] = {
1260990,
},
["Draenethyst String Lights"] = {
1261008,
},
["Draenei Stargazer's Telescope"] = {
1261025,
},
["Frostwall Architect's Table"] = {
1261027,
},
["Frostwall Elevated Brazier"] = {
1261032,
},
["Wooden Shipping Crate"] = {
1261045,
},
["Orcish Banded Barrel"] = {
1261066,
},
["Draenic Basin"] = {
1261071,
},
["Draenethyst Sconce"] = {
1261075,
},
["Blackrock Bunkbed"] = {
1261081,
},
["Collect Bronze Banner of the Exiled"] = {
1261084,
},
["Collect Draenei Smith's Anvil"] = {
1261085,
},
["Collect Draenei Holo-Dais"] = {
1261086,
},
["Collect Draenei Holo-Path"] = {
1261087,
},
["Collect Draenei Crystal Forge"] = {
1261088,
},
["Collect Dalaran Runic Anvil"] = {
1261089,
},
["Collect Stoppered Black Potion"] = {
1261090,
},
["Collect Gilnean Pitchfork"] = {
1261091,
},
["Collect Pandaren Alchemist's Retort"] = {
1261092,
},
["Collect Orcish Felblood Cauldron"] = {
1261093,
},
["Collect Starry Scrying Pool"] = {
1261094,
},
["Collect Boralus Bottle Lamp"] = {
1261096,
},
["Collect Zandalari Bottle Shipment"] = {
1261097,
},
["Collect Aspirant's Meditation Pool"] = {
1261098,
},
["Collect Bejeweled Venthyr Chalice"] = {
1261099,
},
["Collect Veil-Secured Animacone"] = {
1261100,
},
["Collect Sintallow Candles"] = {
1261101,
},
["Collect Dragon's Elixir Bottle"] = {
1261102,
},
["Collect Tapestry of the Five Flights"] = {
1261103,
},
["Orcish Sleeping Cot"] = {
1261122,
},
["Augmented Stormray"] = {
1261155,
},
["Collect Aldor Stellar Console"] = {
1261194,
},
["Collect Mark of the Mages' Eye"] = {
1261195,
},
["Collect Twilight Fire Canister"] = {
1261196,
},
["Collect Pandaren Table Lamp"] = {
1261197,
},
["Collect Intense Mogu Brazier"] = {
1261198,
},
["Collect Venthyr Anima Bottle"] = {
1261199,
},
["Collect Razorwind Covered Well"] = {
1261200,
},
["Collect Apothecary's Worktable"] = {
1261201,
},
["Collect Stampwhistle's Postal Portal"] = {
1261204,
},
["Collect Nerubian Alchemist's Retort"] = {
1261205,
},
["Argussian Circular Rug"] = {
1261231,
},
["Karabor Bed"] = {
1261232,
},
["Fiery Dragonhawk"] = {
1261291,
},
["Peridot Dragonhawk"] = {
1261293,
},
["Umbral Dragonhawk"] = {
1261296,
},
["Crimson Dragonhawk"] = {
1261298,
},
["Cobalt Dragonhawk"] = {
1261302,
},
["Amani Sharptalon"] = {
1261316,
},
["Crimson Silvermoon Hawkstrider"] = {
1261322,
},
["Cerulean Hawkstrider"] = {
1261323,
},
["Duskbrute Harrower"] = {
1261332,
},
["Contained Stormarion Defender"] = {
1261334,
},
["Preyseeker's Hubris"] = {
1261336,
},
["Preyseeker's Wrath"] = {
1261337,
},
["Preyseeker's Nightmare"] = {
1261338,
},
["Blessed Amani Burrower"] = {
1261348,
},
["Giganto Manis"] = {
1261349,
},
["Witherbark Pango"] = {
1261351,
},
["Amani Blessed Bear"] = {
1261357,
},
["Ancestral War Bear"] = {
1261360,
},
["Witherbark Warbear Mother"] = {
1261362,
},
["Amani Hex Bear"] = {
1261369,
},
["Relinquished Scarlet Charger"] = {
1261391,
},
["[DNT] Fish Pickup"] = {
1261428,
},
["Collect Naaru Crystal Icon"] = {
1261465,
},
["Collect Tale of the Penultimate Lich King"] = {
1261467,
},
["Collect Large Brazier of Elune"] = {
1261468,
},
["Collect Drained Dark Heart of Galakrond"] = {
1261469,
},
["Collect Scroll of K'aresh's Fall"] = {
1261470,
},
["Collect Tome of the Survivor"] = {
1261473,
},
["Collect Slate Cobblestone Pair"] = {
1261477,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Structure_Awning01.m2"] = {
1261486,
},
["Collect Silvermoon Energy Focus"] = {
1261488,
},
["Thalassian Competitor's Cloth Tip-Toes"] = {
1261490,
},
["Thalassian Competitor's Leather Sliders"] = {
1261491,
},
["Thalassian Competitor's Mail Footlinks"] = {
1261492,
},
["Thalassian Competitor's Plate Dunkers"] = {
1261493,
},
["Collect Slate Cobblestone"] = {
1261506,
},
["Collect Iron-Reinforced Wooden Window"] = {
1261507,
},
["Collect Slate Cobblestone Path"] = {
1261508,
},
["Collect Slate Cobblestone Trio"] = {
1261510,
},
["Collect Suramar Stepping Stone"] = {
1261511,
},
["Collect Zandalari War Torch"] = {
1261513,
},
["Collect Trueshot Lodge Food Nook"] = {
1261514,
},
["Collect Replica Saga of the Valarjar"] = {
1261515,
},
["Collect Tauren Storyteller's Frame"] = {
1261516,
},
["Collect \"Portrait of the Artist as a Young Goblin\" Painting"] = {
1261517,
},
["Collect Zandalari War Brazier"] = {
1261518,
},
["Collect Highmountain Tanner's Frame"] = {
1261523,
},
["Collect Skyhorn Banner"] = {
1261524,
},
["Collect \"Unity of Thorns\" Tapestry"] = {
1261527,
},
["Collect Maelstrom Lava Lamp"] = {
1261528,
},
["Collect Pyrewood Glass Bottle"] = {
1261529,
},
["Collect Baradin Bay Fishing Rack"] = {
1261533,
},
["Collect Smoke Lamp"] = {
1261537,
},
["Collect Standing Smoke Lamp"] = {
1261538,
},
["Collect Stoppered Gilnean Barrel"] = {
1261539,
},
["Collect Ornate Sin'dorei Sconce"] = {
1261542,
},
["Collect Sin'dorei Crafter's Forge"] = {
1261544,
},
["Collect Silvermoon Spire Fountain"] = {
1261545,
},
["Collect Bejeweled Silvermoon Chandelier"] = {
1261547,
},
["Collect Gilded Sunfury Chair"] = {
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
["Hexed Vilefeather Eagle"] = {
1261576,
},
["Ravenous Shredclaw"] = {
1261579,
},
["Insatiable Shredclaw"] = {
1261583,
},
["Prowling Shredclaw"] = {
1261584,
},
["Frenzied Shredclaw"] = {
1261585,
},
["Vicious Snaplizard"] = {
1261629,
1261648,
},
["Bronze Wilderling"] = {
1261668,
},
["Bronze Aquilon"] = {
1261671,
},
["Lil' Coalee"] = {
1261676,
},
["Bronze Corpsefly"] = {
1261677,
},
["Bronze Gravewing"] = {
1261681,
},
["[DNT] Infinite Knowledge"] = {
1270148,
},
["Lil' Ashlee"] = {
1261687,
},
["Ensemble: Scorching Conqueror"] = {
1261729,
},
["Collect \"That Thing What You've Always Needed\" Advertisement"] = {
1261767,
},
["Collect Suramar Stepping Stone Set"] = {
1261768,
},
["Unraveled Nullcore"] = {
1261831,
},
["Corrupted Nullcore"] = {
1261832,
},
["Fanatical Nullcore"] = {
1261837,
},
["Hungering Nullcore"] = {
1261838,
},
["Riftbloom"] = {
1261839,
},
["Collect Small Gilnean Windmill"] = {
1261850,
},
["Collect Elegant Padded Chaise"] = {
1261851,
},
["Collect Open Elegant Elven Barrel"] = {
1261852,
},
["Collect Elegant Curved Table"] = {
1261853,
},
["Collect Snowfall Tribe Scare-Totem"] = {
1261857,
},
["Collect Gilnean Green Potion"] = {
1261858,
},
["Collect Gilnean Postbox"] = {
1261859,
},
["Collect Gilnean Map"] = {
1261860,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Cooking_Cauldron01.m2"] = {
1261861,
},
["Farstrider's Hawkeye"] = {
1262341,
1262344,
},
["Smuggler's Lynxeye"] = {
1262297,
1262300,
},
["Laced Zoomshots"] = {
1262057,
1262110,
},
["Weighted Boomshots"] = {
1262121,
1262123,
},
["B0P, Curator of Booms"] = {
1261968,
},
["Collect Skyhorn Arrow Kite"] = {
1261949,
},
["Collect Hanging Arrow Kite"] = {
1261950,
},
["Collect Skyhorn Eagle Kite"] = {
1261951,
},
["Collect Bloodtotem Banner"] = {
1261952,
},
["Collect Camp Narache Rug"] = {
1261953,
},
["M0LL1, Atomic Anomaly"] = {
1261971,
},
["Lightcalled Hearthstone"] = {
1261979,
},
["Orcish Felblood Cauldron"] = {
1262011,
},
["Fill Pouch with Sand"] = {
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
["Collect Scaled Twilight Mosaic"] = {
1262136,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Storage_Urn04.m2"] = {
1262137,
},
["[DNT] Summon Dog"] = {
1262413,
},
["Spark of Radiance"] = {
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
["Collect Dalaran Kafa Table"] = {
1262474,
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
["Collect Gnomeregan Recyli-Kiln"] = {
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
["Ensemble: Sorcerer's Midnight Garb"] = {
1262572,
},
["Ensemble: Sorcerer's Azure Garb"] = {
1262576,
},
["Ensemble: Sorcerer's Sepia Garb"] = {
1262584,
},
["Ensemble: Sorcerer's Grassy Garb"] = {
1262585,
},
["Ensemble: Sorcerer's Cloudy Garb"] = {
1262591,
},
["Ensemble: Sorcerer's Deep Garb"] = {
1262592,
},
["Ensemble: Sorcerer's Camo Garb"] = {
1262613,
},
["Ensemble: Sorcerer's Brick Garb"] = {
1262615,
},
["Ensemble: Sorcerer's Lively Garb"] = {
1262639,
},
["Ensemble: Sorcerer's Faded Garb"] = {
1262640,
},
["Ensemble: Sorcerer's Carrot Garb"] = {
1262641,
},
["Ensemble: Sorcerer's Rosy Garb"] = {
1262642,
},
["Ensemble: Sorcerer's Plum Raiment"] = {
1262644,
},
["Ensemble: Hara'ti Rootdancer's Garb"] = {
1262677,
},
["Ensemble: Hara'ti Rootwarden's Wear"] = {
1262685,
},
["Ensemble: Hara'ti Scout's Outfit"] = {
1262689,
},
["Ensemble: Hara'ti Guardian's Armor"] = {
1262693,
},
["Ensemble: Sorcerer's Crimson Raiment"] = {
1262725,
},
["Ensemble: Sorcerer's Violet Raiment"] = {
1262728,
},
["Ensemble: Sorcerer's Aquatic Raiment"] = {
1262729,
},
["Ensemble: Sorcerer's Snowy Raiment"] = {
1262730,
},
["Ensemble: Sorcerer's Sunny Raiment"] = {
1262732,
},
["Emerald Hatchling"] = {
1262832,
},
["Gilded Coil Spire"] = {
1262837,
},
["Galactic Gladiator's Goredrake"] = {
1262840,
},
["Azure Thunder Coil Pillar"] = {
1262850,
},
["Potent Healing Potion"] = {
1262857,
},
["Collect Nazjatar Framing Post"] = {
1262867,
},
["Collect Spirit Anemones"] = {
1262868,
},
["Collect Elegant Silvermoon Dessert Tray"] = {
1262869,
},
["Collect Eversong Party Platter"] = {
1262870,
},
["Collect Empty Lorewalker's Bookcase"] = {
1262871,
},
["Collect Orgrimmar Bathtub"] = {
1262872,
},
["Carrion Essence"] = {
1262873,
},
["Geargrinder Mk. 11"] = {
1262886,
},
["Sunforged Leatherworker's Knife"] = {
1262899,
},
["Sunforged Skinning Knife"] = {
1262905,
},
["Ensemble: Corrupted Regalia of the Crusader"] = {
1262915,
},
["Sunforged Pickaxe"] = {
1262919,
},
["Do, Child of Fi'lo"] = {
1262925,
},
["Collect Outland Mag'har Banner"] = {
1262944,
},
["Collect Arakkoa Decoy Scarecrow"] = {
1262945,
},
["Collect Talon King's Totem"] = {
1262946,
},
["Collect Draenei Holo-Projector Pedestal"] = {
1262947,
},
["Collect Tempest Keep Cryo-Pod"] = {
1262948,
},
["Collect Draenei Weaver's Loom"] = {
1262949,
},
["Collect Draenei Transmitter"] = {
1262950,
},
["Collect Crystal Signpost"] = {
1262951,
},
["Collect Gilded Draenei Round Table"] = {
1262952,
},
["Collect Aldor Bookcase"] = {
1262953,
},
["Collect Shattrath Sconce"] = {
1262954,
},
["Collect Shattrath Lamppost"] = {
1262955,
},
["Collect Grand Drape of the Exiles"] = {
1262956,
},
["Collect Silver Dalaran Bench"] = {
1262957,
},
["Collect Dalaran Post"] = {
1262958,
},
["Collect Wolvar Postbag"] = {
1262960,
},
["Collect Gilded Dalaran Banner"] = {
1262963,
},
["Collect Dalaran Scholar's Bookcase"] = {
1262964,
},
["Collect Kirin Tor Sun Chandelier"] = {
1262965,
},
["Collect Kirin Tor Crate"] = {
1262966,
},
["Collect Dalaran Street Sign"] = {
1262968,
},
["Collect Kirin Tor Glass Table"] = {
1262969,
},
["Collect San'layn Blood Orb"] = {
1262970,
},
["Collect Icecrown Plague Canister"] = {
1262971,
},
["Collect Pandaren Alchemist's Kit"] = {
1262976,
},
["Collect Halaa Bench"] = {
1262977,
},
["Collect Reconstructed Mogu Lightning Drill"] = {
1262979,
},
["Collect Driftwood Barrel"] = {
1262991,
},
["Collect Murloc Driftwood Hut"] = {
1262992,
},
["Collect Driftwood Junk Pile"] = {
1262993,
},
["Collect Shellscale Standard"] = {
1262994,
},
["Collect Murloc's Wind Chimes"] = {
1262995,
},
["Collect Dalaran Display Shelves"] = {
1263006,
},
["Collect Failed Failure Detection Pylon"] = {
1263007,
},
["Collect Dalaran Auto-Hammer"] = {
1263008,
},
["Collect Suramar Jeweler's Assortment"] = {
1263009,
},
["Collect Naga's Scale Bag"] = {
1263010,
},
["Collect Azshara's Eternal Prize"] = {
1263011,
},
["Collect Azsharan Brazier"] = {
1263012,
},
["Collect Aspiring Soul's Chair"] = {
1263013,
},
["Collect Ardenweald Lamppost"] = {
1263014,
},
["Collect Maldraxxian Crate"] = {
1263015,
},
["Collect Tome of Maldraxxian Rituals"] = {
1263016,
},
["Collect Kyrian Anima Barrel"] = {
1263017,
},
["Collect Hollow Night Fae Shrine"] = {
1263018,
},
["Collect Broker's Hex Table"] = {
1263019,
},
["Collect Ardenweald Hanging Baskets"] = {
1263020,
},
["Collect Large Revendreth Storage Crate"] = {
1263021,
},
["Collect Margrave's Stitched Leather Rug"] = {
1263022,
},
["Collect Cartel Ta Bookcase"] = {
1263025,
},
["Collect Cartel Xy Capture Crate"] = {
1263029,
},
["Ensemble: Twilight Regalia of the Crusader"] = {
1263030,
},
["Collect Titanic Tyrhold Fountain"] = {
1263035,
},
["Collect Kobold Digger's Chair"] = {
1263037,
},
["Collect Kobold Candle Trio"] = {
1263038,
},
["Collect Kobold Wagon"] = {
1263039,
},
["Collect Candle-Festooned Wooden Awning"] = {
1263040,
},
["Collect Waxmaster's Candle Rack"] = {
1263042,
},
["Ensemble: Vengeful Regalia of the Crusader"] = {
1263043,
},
["Collect Thunder Bluff Totem"] = {
1263085,
},
["Collect Carved Idol of Halazzi, Loa of the Hunt"] = {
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
["Collect Lush Garden Gnome-Like Statue"] = {
1263112,
},
["Collect Kirin Tor Skyline Banner"] = {
1263122,
},
["Collect Hanging Felsteel Cage"] = {
1263123,
},
["Collect Sparse Razorwind Fisher's Rack"] = {
1263124,
},
["Collect Gilnean Washing Line"] = {
1263125,
},
["Collect Pandaren Fishing Net"] = {
1263126,
},
["Collect Beloved Elekk Plushie"] = {
1263127,
},
["Collect Flying Skyhorn Eagle Kite"] = {
1263128,
},
["Collect K'areshi Warp Platform"] = {
1263132,
},
["Collect Razorwind Fisher's Rack"] = {
1263133,
},
["Ensemble: Pious Regalia of the Crusader"] = {
1263140,
},
["Collect Naakroan Brazier"] = {
1263150,
},
["Collect Shadowguard Collection Pylon"] = {
1263151,
},
["Collect K'areshi Protectorate Portal"] = {
1263152,
},
["Collect Shadowguard Energy Siphon"] = {
1263153,
},
["Ensemble: Wooly Wendigo"] = {
1263286,
},
["Beloved Elekk Plushie"] = {
1263360,
},
["Skypaw Glimmerfur Prowler"] = {
1263369,
},
["Darkspawn Flayedwing"] = {
1263384,
},
["Crimson Lupine"] = {
1263387,
},
["Collect Simple Bone-Tied Charm"] = {
1263452,
},
["Collect Windmark Tribal Charm"] = {
1263453,
},
["Collect Amani Dreamer's Charm"] = {
1263454,
},
["Collect Barebone Rope Charm"] = {
1263455,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_KnickKnack01.m2"] = {
1263456,
},
["Collect Purified Troll Ring"] = {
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
["Collect Burning Amani Pinecone"] = {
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
["Collect Beloved Raptor Plushie"] = {
1263485,
},
["Collect Sandfury Diplomat's Banner"] = {
1263486,
},
["Collect Tidesage's Totem"] = {
1263487,
},
["Collect Drust Enchanter's Rod"] = {
1263488,
},
["Collect Kyrian Aspirant's Rolled Cushion"] = {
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
["Collect Reinforced Wooden Barrel"] = {
1263497,
},
["Collect Empty Reinforced Wooden Barrel"] = {
1263498,
},
["Collect Lush Garden Fungal Chair"] = {
1263499,
},
["Collect Spring Blossom Window"] = {
1263500,
},
["Collect Spring Blossom Gazebo"] = {
1263501,
},
["Collect Refined Wooden Bed"] = {
1263502,
},
["Spectral Hawkstrider"] = {
1263635,
},
["Seed of Radiant Hope"] = {
1263644,
1285918,
},
["Ensemble: Heritage of the Wandering Isle"] = {
1263665,
1263719,
},
["Collect Elwynn Autumn Apple Tree"] = {
1263736,
},
["Collect Founder's Point Autumn Apple Tree"] = {
1263737,
},
["Silvermoon Broom"] = {
1263739,
},
["Collect Razorwind River Paddle"] = {
1263792,
},
["Collect Tusk-Adorned Stitched Rug"] = {
1263793,
},
["Collect Small Stitched Rug"] = {
1263794,
},
["Collect Ethereal Pipe Segment"] = {
1263795,
},
["Collect Angled Ethereal Pipe Segment"] = {
1263796,
},
["Collect Long Ethereal Pipe Segment"] = {
1263797,
},
["Collect Corner Ethereal Pipe Segment"] = {
1263798,
},
["Collect Empty Wooden Bathtub"] = {
1263799,
},
["Ensemble: Elaborate Charcoal Mageweave"] = {
1263852,
},
["Ensemble: Elaborate Lavender Mageweave"] = {
1263854,
},
["Ensemble: Elaborate Ruby Mageweave"] = {
1263856,
},
["Ensemble: Elaborate Golden Mageweave"] = {
1263857,
},
["Moon Darter"] = {
1263911,
},
["Chillcrawler"] = {
1263916,
},
["Collect Glorious Pendant of Rukhmar"] = {
1263925,
},
["Collect Writings of Reshad the Outcast"] = {
1263926,
},
["Collect Scroll of the Adherent"] = {
1263927,
},
["Collect Arakkoan Alchemy Tools"] = {
1263928,
},
["Collect Skyreach Circular Table"] = {
1263929,
},
["Collect High Arakkoan Library Shelf"] = {
1263930,
},
["Collect High Arakkoan Alchemist's Shelf"] = {
1263931,
},
["Collect High Arakkoan Shelf"] = {
1263932,
},
["Collect \"Rising Glory of Rukhmar\" Statue"] = {
1263933,
},
["Collect Uncorrupted Eye of Terokk"] = {
1263936,
},
["Portable Void Zeal"] = {
1263966,
},
["Collect Hull'n'Home Window"] = {
1263973,
},
["Collect Exposed Corner Ethereal Pipe Segment"] = {
1263974,
},
["Collect Exposed Long Ethereal Pipe Segment"] = {
1263975,
},
["Ensemble: South Guard's Silver Raiment"] = {
1264004,
},
["Ensemble: South Guard's Golden Raiment"] = {
1264009,
},
["Ensemble: South Guard's Copper Raiment"] = {
1264011,
},
["Ensemble: South Guard's Iron Raiment"] = {
1264013,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Storage_Urn03.m2"] = {
1264019,
},
["Collect Padded Wooden Bench"] = {
1264021,
},
["Collect Sturdy Wooden Crate"] = {
1264022,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Incense02.m2"] = {
1264023,
},
["Cauterize Toxins"] = {
1264030,
},
["Collect Exposed Intersecting Ethereal Pipe Segment"] = {
1264045,
},
["Collect Reinforced Corner Ethereal Pipe Segment"] = {
1264046,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Furniture_Shelf01.m2"] = {
1264049,
},
["Gilded Fountain"] = {
1264100,
},
["Commendation of the Dragonscale Expedition"] = {
1264120,
},
["Commendation of the Maruuk Centaur"] = {
1264121,
},
["Commendation of the Iskaara Tuskarr"] = {
1264122,
},
["Commendation of the Valdrakken Accord"] = {
1264123,
},
["Commendation of the Loamm Niffen"] = {
1264125,
},
["Commendation of the Dream Wardens"] = {
1264127,
},
["Spawn of Vyranoth"] = {
1264184,
},
["Collect Exposed Angled Ethereal Pipe Segment"] = {
1264195,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Brazier01.m2"] = {
1264197,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope01_NoAnim.m2"] = {
1264198,
},
["Collect Lush Garden Fungal Fountain"] = {
1264199,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Brazier01_Unlit.m2"] = {
1264200,
},
["Percival"] = {
1264236,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_StoneAltar01.m2"] = {
1264245,
},
["Shroom Jumper's Parachute"] = {
1264273,
},
["Ensemble: Bloodknight's Elegant Regalia"] = {
1264348,
},
["Ensemble: Haven's Elegant Regalia"] = {
1264350,
},
["Collect Paw Pal Water Dish"] = {
1264368,
},
["Collect Paw Pal Bed and Blanket"] = {
1264369,
},
["Collect Paw Pal Bed"] = {
1264370,
},
["Collect Hatred's Wolfpelt Rug"] = {
1264380,
},
["Collect Prime Evil's Chest"] = {
1264381,
},
["Collect Sanctuary's Chess Match"] = {
1264382,
},
["Collect Sanctuary's Chess Board"] = {
1264383,
},
["Collect Sanctuary Chess Dark Bishop"] = {
1264384,
},
["Collect Sanctuary Chess Dark Rook"] = {
1264385,
},
["Collect Sanctuary Chess Dark Queen"] = {
1264386,
},
["Collect Sanctuary Chess Dark Pawn"] = {
1264387,
},
["Collect Sanctuary Chess Dark Knight"] = {
1264388,
},
["Collect Sanctuary Chess Dark King"] = {
1264389,
},
["Collect Sanctuary Chess Light Bishop"] = {
1264390,
},
["Collect Sanctuary Chess Light Rook"] = {
1264391,
},
["Collect Sanctuary Chess Light Queen"] = {
1264392,
},
["Collect Sanctuary Chess Light Pawn"] = {
1264393,
},
["Collect Sanctuary Chess Light Knight"] = {
1264394,
},
["Collect Sanctuary Chess Light King"] = {
1264395,
},
["Collect Brawler's Guild Punching Bag"] = {
1264396,
},
["Arsenal: Arms of the Hara'ti"] = {
1264403,
},
["Ensemble: Magister's  Elegant Regalia"] = {
1264409,
},
["Ensemble: Pilfered Elegant Regalia"] = {
1264412,
},
["Ensemble: Farstrider's Elegant Regalia"] = {
1264414,
},
["Ensemble: Farstrider Dignitary's Trappings"] = {
1264420,
},
["Ensemble: Magister Dignitary's Trappings"] = {
1264421,
},
["Ensemble: Bloodknight Dignitary's Trappings"] = {
1264422,
},
["Ensemble: Haven Dignitary's Trappings"] = {
1264423,
},
["Ensemble: Pilfered Dignitary's Trappings"] = {
1264424,
},
["Ensemble: Pilfered Socialite's Attire"] = {
1264428,
},
["Ensemble: Bloodknight Socialite's Attire"] = {
1264430,
},
["Ensemble: Magister Socialite's Attire"] = {
1264432,
},
["Ensemble: Farstrider Socialite's Attire"] = {
1264433,
},
["Ensemble: Haven Socialite's Attire"] = {
1264435,
},
["Void-Tinged Free Action Potion"] = {
1264446,
},
["Collect Paw Pal Dog House Frame"] = {
1264448,
},
["Collect Paw Pal Dog House Elwynn Roof"] = {
1264449,
},
["Photo Finisher"] = {
1264476,
},
["Head-Mounted Beam Bummer"] = {
1264523,
},
["Rock Bonkin' Hardhat"] = {
1264524,
},
["Heavy-Duty Rock Assister"] = {
1264525,
},
["Self-Sharpening Sin'dorei Snippers"] = {
1264526,
},
["Sin'dorei Reeler's Rod"] = {
1264527,
},
["Giga-Gem Grippers"] = {
1264528,
},
["Turbo-Junker's Multitool v9"] = {
1264529,
},
["Staircase"] = {
1264534,
},
["Gilded Alchemist's Mixing Rod"] = {
1264550,
},
["Gilded Sin'dorei Rolling Pin"] = {
1264551,
},
["Gilded Sin'dorei Quill"] = {
1264552,
},
["Add Ambient Aethercharged Crystal to storage"] = {
1264573,
},
["Dragonhawk Munchkin"] = {
1264611,
},
["Brawlin' Bruno"] = {
1264621,
},
["Ballistic Bronco"] = {
1264643,
},
["Sunforged Blacksmith's Toolbox"] = {
1264644,
},
["Sunforged Leatherworker's Toolset"] = {
1264645,
},
["Sunforged Needle Set"] = {
1264646,
},
["Sunforged Sickle"] = {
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
["Void Phase Potion"] = {
1264689,
},
["Munchy"] = {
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
["Collect Brown Paper Sack"] = {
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
["Snowpaw Glimmerfur Prowler"] = {
1264988,
},
["Collect Rolled Razorwind Leathers"] = {
1265031,
},
["Collect Low-Hanging Razorwind Ropes"] = {
1265032,
},
["Collect Knotted Hanging Razorwind Ropes"] = {
1265033,
},
["Collect Tusked Hanging Razorwind Ropes"] = {
1265034,
},
["Collect Plain Hanging Razorwind Ropes"] = {
1265035,
},
["Collect Adorned Hanging Razorwind Ropes"] = {
1265036,
},
["Collect Lightly Adorned Hanging Razorwind Ropes"] = {
1265037,
},
["Thriving Essence Sprig"] = {
1265127,
},
["Ashen Horn of the Fallen Keeper"] = {
1265309,
},
["Shield of the Guardian Tree"] = {
1265336,
1282103,
},
["Hexxing"] = {
1265382,
},
["Lil' Preyseeker"] = {
1265397,
},
["Throw Oathstone Fragment"] = {
1265476,
},
["Ingenious Advice"] = {
1265528,
},
["Collect Visage of Akil'zon, Loa of Victory"] = {
1265622,
},
["Lucent Hawkstrider"] = {
1265784,
},
["Emerald Hawkstrider"] = {
1265785,
},
["Thalassian Skeleton Key"] = {
1265786,
1265906,
},
["Umbral Plume"] = {
1265805,
1265809,
},
["Distorted Memory"] = {
1265969,
},
["Revitalizing Voodoo Totem"] = {
1265990,
},
["Place Felwyrm Core"] = {
1266040,
},
["Star the Lucky Dragon"] = {
1266115,
},
["Gummi the Glow Wyrm"] = {
1266148,
},
["Collect Valdrakken Bookcase"] = {
1266209,
},
["Venomous Gladiator's Goredrake"] = {
1266211,
},
["Counterfeit Mage's Staff"] = {
1266234,
},
["Savage Crimson Battle Turtle"] = {
1266248,
},
["Heaven's Glaive"] = {
1266257,
},
["Squeaking"] = {
1266305,
},
["Displaying"] = {
1266346,
},
["Collect Large Razorwind Farmer's Hay Pile"] = {
1266426,
},
["Collect Razorwind Farmer's Hay Pile"] = {
1266427,
},
["Collect Small Razorwind Farmer's Hay Pile"] = {
1266428,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy07.m2"] = {
1266439,
},
["Collect Visage of Nalorakk, Loa of War"] = {
1266440,
},
["Collect Visage of Halazzi, Loa of the Hunt"] = {
1266441,
},
["Collect Visage of Jan'alai, Loa of Fire"] = {
1266442,
},
["Collect [DNT] [AUTOGEN] 12PH_Leg_6HU_BLACKSMITH_FORGE03.m2 - DUPLICATE do not use"] = {
1266443,
},
["Eye of Midnight"] = {
1266505,
},
["Gift of Oddsight"] = {
1266536,
},
["Hungry Human's Platter"] = {
1266560,
},
["Cloudborn Razorwing"] = {
1266579,
},
["Collect Brazier of Elune"] = {
1266581,
},
["Collect Cartel Collector's Cage"] = {
1266582,
},
["Collect Arathi Bartender's Shelves"] = {
1266583,
},
["Collect Replica Libram of the Dead"] = {
1266585,
},
["Linda the Lucky"] = {
1266590,
},
["Sanguine Harrower"] = {
1266700,
},
["Voidbound Stormray"] = {
1266702,
},
["Lab-Grown Stormray"] = {
1266703,
},
["Collect Kobold Trassure Pile"] = {
1266725,
},
["Collect Maldraxxian Runic Tablet"] = {
1266726,
},
["Collect Gob-chanical Trash Heap"] = {
1266727,
},
["Collect Red Razorwind Paintbrush"] = {
1266728,
},
["Collect Dry Razorwind Grass Patch"] = {
1266729,
},
["Assistant Botanist Leafy"] = {
1266770,
},
["Collect Alliance Doormat"] = {
1266832,
},
["Collect Horde Doormat"] = {
1266833,
},
["Perturbed Sporebat"] = {
1266834,
},
["Collect Uncrowned Market Stall"] = {
1266882,
},
["Collect Miniature Replica Dark Portal"] = {
1266894,
},
["Boon of Possibilities"] = {
1266962,
1279742,
},
["Boon of Power"] = {
1266972,
1279740,
},
["Boon of Potency"] = {
1266974,
1279746,
},
["Shadowflame Remnant"] = {
1266976,
},
["Boon of Temperance"] = {
1266977,
1279741,
},
["Tenebrous Harrower"] = {
1266980,
},
["Arboreal Pseudoshell"] = {
1266993,
},
["Cabbage Pseudoshell"] = {
1266997,
},
["Lavender Pseudoshell"] = {
1267002,
},
["Accented Pseudoshell"] = {
1267004,
},
["Ensemble: Earthwarden's Battlegear"] = {
1267011,
},
["Boon of Vitality"] = {
1267036,
1279745,
1279748,
},
["Boon of Fortitude"] = {
1267038,
1279744,
},
["Arsenal: Lost Plunder Key"] = {
1267040,
},
["Crimson Blessing"] = {
1272710,
},
["Arsenal: Found Plunder Key"] = {
1267043,
},
["Zealot's Surge"] = {
1267047,
},
["Fidoficus"] = {
1267050,
},
["Sentinel's Blessing"] = {
1272713,
},
["Ensemble: Druid of the Shadowflame"] = {
1267056,
},
["Bubbly Snapling"] = {
1267090,
},
["Breath of Jan'alai"] = {
1308728,
},
["Spormilian"] = {
1267219,
},
["Collect Draenei Crystal Chandelier"] = {
1267636,
},
["Collect Ornate Cosmic Rug"] = {
1268653,
},
["Collect Lush Telogrus Carpet"] = {
1268654,
},
["Collect [DNT] [AUTOGEN] 12VE_VoidElf_Decor_Rugs03.m2"] = {
1268655,
},
["Collect Riftstone"] = {
1268656,
},
["Collect Entropic Illuminant"] = {
1268657,
},
["Collect Haranir Preserving Agents"] = {
1268658,
},
["Veiled Blessing"] = {
1272711,
},
["Sporbie"] = {
1268686,
},
["Ominous Domanus"] = {
1268687,
},
["Nibblesworth"] = {
1268690,
},
["Kreepah'zoyd"] = {
1268693,
},
["Blitzcreek"] = {
1268696,
},
["Ziorg'pharon"] = {
1268698,
},
["Hexed Bunny"] = {
1268704,
},
["Lost Star"] = {
1268718,
},
["Pink Candlelight Kobold Romper"] = {
1268750,
},
["Blue Candlelight Kobold Romper"] = {
1268755,
},
["Brown Candlelight Kobold Romper"] = {
1268756,
},
["Tan Candlelight Kobold Romper"] = {
1268764,
},
["Bouncy Mushroom"] = {
1268773,
},
["Fantastical Goblin Waveshredder"] = {
1268809,
},
["Ensemble: Pristine Draconic Scholar's Finery"] = {
1268831,
},
["Ensemble: Winter's Dreaming Garb"] = {
1268835,
},
["Collect Embossed Sin'dorei Fur Rug"] = {
1268842,
},
["Collect Ensorcelled Broom"] = {
1268843,
},
["Collect Gilded Silvermoon Anvil"] = {
1268844,
},
["Collect Masterwork Crafting Hammer"] = {
1268845,
},
["Collect Hearthlight Armillary"] = {
1280666,
},
["Collect Shining Sin'dorei Hourglass"] = {
1268847,
},
["Collect Font of Gleaming Water"] = {
1268848,
},
["Collect Ornamental Silvermoon Hanger"] = {
1268849,
},
["Collect Gilded Silvermoon Hanger"] = {
1268850,
},
["Collect Animated Sin'dorei Pick"] = {
1268851,
},
["Collect Animated Sin'dorei Hammer"] = {
1268852,
},
["Collect Ren'dorei Anvil"] = {
1268853,
},
["Collect Tenebrous Ren'dorei Armillary"] = {
1268855,
},
["Collect Dark Void Inkwell"] = {
1268856,
},
["Collect Cosmic Void Ashwell"] = {
1268857,
},
["Collect Floating Void-Touched Tome"] = {
1268858,
},
["Collect Ren'dorei Stargazer"] = {
1268859,
},
["Collect Void Elf Table"] = {
1268860,
},
["Collect Void Elf Round Table"] = {
1268861,
},
["Collect Ren'dorei Postal Repository"] = {
1268862,
},
["Collect Brilliant Phoenix Harp"] = {
1268863,
},
["Collect Spellbound Tome of Thalassian Magics"] = {
1268864,
},
["Collect Bejeweled Sin'dorei Lyre"] = {
1268865,
},
["Collect Cosmic Kettle"] = {
1268866,
},
["Collect Cosmic Chalice"] = {
1268867,
},
["Ensemble: Razorscale Pauldrons"] = {
1268883,
},
["Delver's Arcane Golem"] = {
1268919,
},
["Silvermoon's Arcane Defender"] = {
1268924,
},
["Elven Arcane Guardian"] = {
1268926,
},
["Arcanovoid Construct"] = {
1268949,
},
["Ensemble: Dragonstone Shoulderguards"] = {
1268990,
},
["Bottomless Bag of Voidsong Chains"] = {
1269001,
},
["Collect Simple Haranir Table"] = {
1269008,
},
["Collect Rootflame Campfire"] = {
1269009,
},
["Collect Luxurious Silvermoon Lounge Cushion"] = {
1269010,
},
["Collect Plush Silvermoon Bed"] = {
1269011,
},
["Collect Chic Silvermoon Pillow"] = {
1269012,
},
["Collect Homely Sin'dorei Shelf"] = {
1269013,
},
["Collect Homely Wall Shelves"] = {
1269014,
},
["Collect Gilded Eversong Book"] = {
1269015,
},
["Collect Open Sin'dorei Scroll"] = {
1269016,
},
["Collect Silvermoon Curtains"] = {
1269018,
},
["Collect Stitched Haranir Rug"] = {
1269019,
},
["Collect Wild Hanging Scroll"] = {
1269020,
},
["Collect Ren'dorei Warp Orb"] = {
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
["Collect Smoldering Energy Forge"] = {
1269025,
},
["Collect Void Elf Throne"] = {
1269026,
},
["Collect Void Elf Stool"] = {
1269027,
},
["Collect Void Elf Floating Lantern"] = {
1269028,
},
["Collect Swirling Ritual Pedestal"] = {
1269029,
},
["Collect Voidstrider Saddlebag"] = {
1269030,
},
["Collect Sturdy Ren'dorei Cask"] = {
1269031,
},
["Collect Replica Haranir Mural"] = {
1269032,
},
["Collect Harandar Runestone"] = {
1269033,
},
["Collect Sin'dorei Phoenix Quill"] = {
1269034,
},
["Collect Lively Songwriter's Quill"] = {
1269035,
},
["Collect Ren'dorei Crafting Framework"] = {
1269036,
},
["Collect Ren'dorei Void Projector"] = {
1269037,
},
["Collect Replica Forge of the Roaring Mountain"] = {
1269043,
},
["\"Arcane Ranger\" Kit"] = {
1269046,
},
["Collect RoomName Room"] = {
1269117,
},
["Collect HouseTheme Wall Style"] = {
1269124,
},
["Collect RoomComponentTexture Wall Material"] = {
1269149,
},
["Ghastropod"] = {
1269181,
},
["Collect Kyrian Floating Lamp"] = {
1269200,
},
["Collect Complete Guide to K'areshi Wrappings, Vol. 11"] = {
1269201,
},
["Collect K'areshi Holo-Crystal Projector"] = {
1269202,
},
["Collect K'areshi Incense Burner"] = {
1269203,
},
["Collect Oath Scale"] = {
1269204,
},
["Collect ExteriorComponent"] = {
1269237,
},
["Vicious Snapvine"] = {
1269273,
},
["Ferocious Snapvine"] = {
1269277,
},
["Blooded Snapvine"] = {
1269279,
},
["Savage Snapvine"] = {
1269280,
},
["\"Dispelling Leap\" Kit"] = {
1269320,
},
["\"Swift\" Kit"] = {
1269321,
},
["\"Nullification Field\" Kit"] = {
1269324,
},
["\"Riftwalk\" Kit"] = {
1269326,
},
["\"Clockwork Sentinel\" Kit"] = {
1269328,
},
["\"Stealth\" Kit"] = {
1269331,
},
["Grumpy Mandrake"] = {
1269346,
},
["Plump Mandrake"] = {
1269350,
},
["Sleepy Mandrake"] = {
1269356,
},
["Screechy Mandrake"] = {
1269358,
},
["Gortham"] = {
1269361,
},
["Necromantic Interrogation"] = {
1269407,
},
["Collect Small Telogrus Lamp"] = {
1269419,
},
["Collect Restful Bronze Bench"] = {
1269420,
},
["Resourceful Routing"] = {
1269426,
},
["Multicraft Manifold"] = {
1269427,
},
["Ingenious Identity"] = {
1269429,
},
["Artisan's Ledger"] = {
1269450,
},
["Mentor's Helpful Handiwork"] = {
1269451,
},
["Artisan's Consortium Gold Star"] = {
1269452,
},
["Stranded Bloomline"] = {
1269453,
},
["Weak Bloomline"] = {
1269454,
},
["Angler's Bloomline"] = {
1269455,
},
["Stranded Glimmerline"] = {
1269458,
},
["Weak Glimmerline"] = {
1269459,
},
["Angler's Glimmerline"] = {
1269460,
},
["Midnight Angler's Grand Line"] = {
1269472,
1269474,
},
["Blue Water, Blue Sky"] = {
1269487,
},
["Orcish Fence"] = {
1269500,
},
["Orcish Fencepost"] = {
1269501,
},
["Lil' Staropod"] = {
1269535,
},
["\"Greater Metamorph\" Enhancement"] = {
1269541,
},
["\"Make Decoy\" Enhancement"] = {
1269542,
},
["\"Eccentro-Magic Pulse\" Enhancement"] = {
1269543,
},
["Hypo-Speed X6000"] = {
1269556,
},
["Collect Consortium Glowpost"] = {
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
["Collect Harandar Anvil"] = {
1269570,
},
["Collect Tazaveshi Hookah"] = {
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
["Collect Tattered Vanguard Banner"] = {
1269607,
},
["Sculpting"] = {
1269612,
1269618,
1269620,
1269621,
1269622,
1306484,
1306485,
},
["Collect Carved Wooden Chair"] = {
1269615,
},
["Roofus"] = {
1269627,
},
["Collect Haranir Pennant"] = {
1269681,
},
["Collect Ward of the Shul'ka"] = {
1269683,
},
["Collect Brumewood Hollow Grassy Patch"] = {
1269684,
},
["Collect Brumewood Hollow Grassy Spread"] = {
1269685,
},
["Collect Founder's Point Grassy Patch"] = {
1269686,
},
["Collect Founder's Point Grassy Spread"] = {
1269687,
},
["Collect Sturdy Wine Press"] = {
1269689,
},
["Collect Brawler's Barricade"] = {
1269690,
},
["Collect Darkmaster's Mystical Brazier"] = {
1269691,
},
["Collect Twisted Rope Coil"] = {
1269693,
},
["Collect Razorwind Fishing Net"] = {
1269694,
},
["Collect [DNT] [AUTOGEN] 12PH_Leg_12BE_BloodElf_Structure_Statue02.M2 - DUPLICATE do not use"] = {
1269695,
},
["Collect Magnificent Towering Bookcase"] = {
1269696,
},
["Collect [DNT] [AUTOGEN] 12PH_Leg_12BE_BloodElf_Decor_DraperySet01_Small.M2"] = {
1269697,
},
["Collect Hanging Dawnflower"] = {
1269698,
},
["Collect Replica Wey'nan's Ward"] = {
1269699,
},
["Collect Haranir Reclined Bed"] = {
1269700,
},
["Collect Harandar Flowering Lamp"] = {
1269701,
},
["[DNT] [AUTOGEN] Collect 11WE_WildElves_Lighting_Campfire01_off.m2 - DO NOT USE - no off lights"] = {
1269702,
},
["Collect Replica Root of the World"] = {
1269703,
},
["Collect Rootlight Lamppost"] = {
1269704,
},
["Collect Consortium Energy Barrel"] = {
1269705,
},
["Collect Empty Consortium Energy Barrel"] = {
1269706,
},
["Collect Consortium Energy Collector"] = {
1269708,
},
["Collect Consortium Energy Crate"] = {
1269709,
},
["Collect Empty Consortium Energy Crate"] = {
1269710,
},
["Collect Consortium Energy Banner"] = {
1269711,
},
["Collect Ren'dorei Lightpost"] = {
1269712,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Cooking_Cup02.m2"] = {
1269713,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Cooking_Cup03.m2"] = {
1269714,
},
["Collect Beloved Lion Plushie"] = {
1269715,
},
["Collect Beloved Wolf Plushie"] = {
1269716,
},
["Luma"] = {
1269889,
},
["Rotted Plank"] = {
1269898,
},
["Collect Harandar Glowvine Sconce"] = {
1269938,
},
["Collect Harandar Glowvine Lamppost"] = {
1269943,
},
["Collect Harandar Glowvine Lantern"] = {
1269944,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_11WE_WildElves_Special_Mural05.M2"] = {
1269948,
},
["Collect Rack of Silvermoon Arms"] = {
1269951,
},
["Collect Crimson Silvermoon Runner"] = {
1269953,
},
["Collect Plum Eversong Rug"] = {
1269956,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Decor_PlanterFloating01.m2"] = {
1269959,
},
["Collect Gilded Eversong Cup"] = {
1269963,
},
["Collect Farstrider's Comfy Cushion"] = {
1269964,
},
["Myth Maker's Brush"] = {
1269965,
},
["Collect Gilded Lightwood Wardrobe"] = {
1269968,
},
["Collect Gilded Sky-Blue Drapery"] = {
1269974,
},
["Collect Gentle Floating Planter"] = {
1269989,
},
["Collect Sunlit Glass Mirror"] = {
1270008,
},
["Ensemble: Galactic Aspirant's Cloth Armor"] = {
1270075,
},
["Ensemble: Galactic Aspirant's Leather Armor"] = {
1270090,
},
["Ensemble: Galactic Aspirant's Mail Armor"] = {
1270091,
},
["Ensemble: Galactic Aspirant's Plate Armor"] = {
1270092,
},
["Arsenal: Galactic Aspirant's Weapons"] = {
1270100,
},
["Ensemble: Galactic Warmonger's Cloth Armor"] = {
1270109,
},
["Ensemble: Galactic Warmonger's Leather Armor"] = {
1270110,
},
["Ensemble: Galactic Warmonger's Mail Armor"] = {
1270111,
},
["Ensemble: Galactic Warmonger's Plate Armor"] = {
1270112,
},
["Arsenal: Galactic Warmonger's Weapons"] = {
1270113,
},
["Collect Grand Lightwood Table"] = {
1270129,
},
["Collect Ornate Lightwood Table"] = {
1270130,
},
["Collect Magister's Bookshelf"] = {
1270131,
},
["Collect Silvermoon Curio Shelves"] = {
1270132,
},
["Collect Floating Spire Shelf"] = {
1270133,
},
["Collect Sin'dorei Spinning Library"] = {
1270134,
},
["Collect Turning Silvermoon Archives"] = {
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
["Collect Illicit Long Table"] = {
1270139,
},
["Collect Cuddly Tan Grrgle"] = {
1270140,
},
["Collect Sturdy Void Elf Crate"] = {
1270141,
},
["Collect Cuddly Seafoam Grrgle"] = {
1270142,
},
["Collect Cuddly Saffron Grrgle"] = {
1270143,
},
["Collect Cuddly Sage Grrgle"] = {
1270144,
},
["Enigmatic Fountain"] = {
1270149,
},
["Repurposed Volatile Manacell"] = {
1270337,
},
["Collect Spring Blossom Tree"] = {
1270358,
},
["Collect Spring Blossom Tree Pond"] = {
1270359,
},
["Collect Cuddly Lavender Grrgle"] = {
1270360,
},
["Collect Cuddly Pink Grrgle"] = {
1270361,
},
["Collect Cuddly Gold-Colored Grrgle"] = {
1270362,
},
["Collect Cuddly Lime Grrgle"] = {
1270363,
},
["Collect Cuddly Orange Grrgle"] = {
1270364,
},
["Collect Cuddly Cerulean Grrgle"] = {
1270365,
},
["Collect Cuddly Alliance Blue Grrgle"] = {
1270366,
},
["Collect Cuddly Horde Red Grrgle"] = {
1270367,
},
["Collect Cuddly Purple Grrgle"] = {
1270368,
},
["Collect Cuddly Green Grrgle"] = {
1270369,
},
["Collect Cuddly Red Grrgle"] = {
1270370,
},
["Collect Cuddly Blue Grrgle"] = {
1270372,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_KnickKnack11.M2"] = {
1270373,
},
["Collect Bubbling Haranir Cauldron"] = {
1270377,
},
["Collect Amani Storage Crate"] = {
1270378,
},
["Collect Amani Wicker Crate"] = {
1270380,
},
["Collect Simple Amani Basket"] = {
1270381,
},
["Collect [DNT] [AUTOGEN] 12TR_Amani_Storage_Basket02.m2"] = {
1270382,
},
["Collect Rope-Bound Amani Basket"] = {
1270383,
},
["Collect Frayed Amani Offering Basket"] = {
1270384,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Cooking_Ladle01.m2"] = {
1270385,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Structure_Statue03.M2"] = {
1270386,
},
["Collect Corked Bottle of Liquid Mystery"] = {
1270445,
},
["Spare Murloc Suit"] = {
1270517,
},
["Fluffy Comfy Flying Quilt"] = {
1270520,
},
["Gruffy Comfy Flying Quilt"] = {
1270521,
},
["Comfy Bel'ameth Flying Quilt"] = {
1270522,
},
["Comfy Silvermoon Flying Quilt"] = {
1270523,
},
["Willie"] = {
1270553,
},
["Naaru's Enfold"] = {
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
["Collect Sturdy Void Elf Trunk"] = {
1270629,
},
["Overflow Diverter"] = {
1270634,
},
["Ensemble: Sprawling Garb"] = {
1270653,
},
["Ensemble: Osseoclad's Wear"] = {
1270664,
},
["Ensemble: Elder Moss Outfit"] = {
1270669,
},
["Ensemble: Rampant Thorn Armor"] = {
1270670,
},
["Arsenal: Rootlands Weaponry"] = {
1270671,
},
["Vivacious Chloroceros"] = {
1270673,
},
["Vivid Chloroceros"] = {
1270675,
},
["Collect Razorwind Roofer's Shingle"] = {
1270683,
},
["Collect Razorwind Roofer's Shingle Pile"] = {
1270684,
},
["Collect Tiny Clump of Hay"] = {
1270685,
},
["Collect Razorwind Construction Crane"] = {
1270686,
},
["Collect Amani Anvil"] = {
1270720,
},
["Collect Amani Forgemaster's Workbench"] = {
1270721,
1306490,
},
["Opening Rookery Cache"] = {
1270733,
},
["Holy Pet Leash"] = {
1270734,
},
["Collect Amani Forge"] = {
1270747,
},
["Collect Emerald-Encrusted Amani Ritual Skull"] = {
1270748,
},
["Collect Griftah's Resizing Hex-Skull"] = {
1270749,
},
["Collect Purified Folk Mirror"] = {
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
["Collect Cherished Pet's Rug"] = {
1270755,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_Sconce01.M2"] = {
1270756,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_Window_Interior01.M2"] = {
1270757,
},
["Collect Small Sturdy Wooden Trellis"] = {
1270758,
},
["Radiant Jewelbinder"] = {
1270804,
},
["Preyseeker's Hearthstone"] = {
1270814,
},
["Collect Daylight Circle Room"] = {
1290139,
},
["Feeling Fielder Mk. 7"] = {
1270879,
},
["Bundle of Adventurer Dawncrests"] = {
1270905,
},
["Venerable Satchel of Veteran Dawncrests"] = {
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
["Collect Fungal Chest"] = {
1271024,
},
["Collect Delver's Bountiful Coffer"] = {
1271025,
},
["Collect Twilight Tabernacle"] = {
1271026,
},
["Collect Midnight Alchemist's Shop Sign"] = {
1271028,
},
["Collect Midnight Blacksmith's Shop Sign"] = {
1271029,
},
["Collect Midnight Cook's Shop Sign"] = {
1271030,
},
["Collect Midnight Enchanter's Shop Sign"] = {
1271031,
},
["Collect Midnight Engineer's Shop Sign"] = {
1271032,
},
["Collect Midnight Fisher's Shop Sign"] = {
1271033,
},
["Collect Midnight Herbalist's Shop Sign"] = {
1271034,
},
["Collect Midnight Scribe's Shop Sign"] = {
1271035,
},
["Collect Midnight Jewelcrafter's Shop Sign"] = {
1271036,
},
["Collect Midnight Leatherworker's Shop Sign"] = {
1271037,
},
["Collect Corewarden's Spoils"] = {
1271038,
},
["Collect Root-Wrapped Reliquary"] = {
1271039,
},
["Eternal Voidsong Chain"] = {
1271211,
},
["Collect Cenarion Round Rug"] = {
1271214,
},
["Ensemble: Galactic Gladiator's Death Knight Armor"] = {
1271215,
},
["Ensemble: Galactic Gladiator's Demon Hunter Armor"] = {
1271216,
},
["Ensemble: Galactic Gladiator's Druid Armor"] = {
1271217,
},
["Ensemble: Galactic Gladiator's Evoker Armor"] = {
1271218,
},
["Ensemble: Galactic Gladiator's Hunter Armor"] = {
1271220,
},
["Collect Homestone Doormat"] = {
1271224,
},
["Ensemble: Galactic Gladiator's Mage Armor"] = {
1271227,
},
["Ensemble: Galactic Gladiator's Monk Armor"] = {
1271230,
},
["Ensemble: Galactic Gladiator's Paladin Armor"] = {
1271232,
},
["Ensemble: Galactic Gladiator's Priest Armor"] = {
1271235,
},
["Ensemble: Galactic Gladiator's Rogue Armor"] = {
1271239,
},
["Ensemble: Galactic Gladiator's Shaman Armor"] = {
1271241,
},
["Ensemble: Galactic Gladiator's Warlock Armor"] = {
1271243,
},
["Ensemble: Galactic Gladiator's Warrior Armor"] = {
1271244,
},
["Arsenal: Galactic Gladiator's Weapons"] = {
1271245,
},
["Ensemble: Elite Galactic Gladiator's Death Knight Armor"] = {
1271246,
},
["Ensemble: Elite Galactic Gladiator's Demon Hunter Armor"] = {
1271247,
},
["Ensemble: Elite Galactic Gladiator's Druid Armor"] = {
1271248,
},
["Ensemble: Elite Galactic Gladiator's Evoker Armor"] = {
1271249,
},
["Ensemble: Elite Galactic Gladiator's Hunter Armor"] = {
1271250,
},
["Ensemble: Elite Galactic Gladiator's Mage Armor"] = {
1271251,
},
["Ensemble: Elite Galactic Gladiator's Monk Armor"] = {
1271252,
},
["Ensemble: Elite Galactic Gladiator's Paladin Armor"] = {
1271253,
},
["Ensemble: Elite Galactic Gladiator's Priest Armor"] = {
1271254,
},
["Ensemble: Elite Galactic Gladiator's Rogue Armor"] = {
1271255,
},
["Ensemble: Elite Galactic Gladiator's Shaman Armor"] = {
1271256,
},
["Ensemble: Elite Galactic Gladiator's Warlock Armor"] = {
1271257,
},
["Ensemble: Elite Galactic Gladiator's Warrior Armor"] = {
1271258,
},
["Arsenal: Elite Galactic Gladiator's Weapons"] = {
1271259,
},
["Collect Ancient Kaldorei Coffer"] = {
1271268,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Cooking_Food01.m2"] = {
1271269,
},
["Collect Midnight Miner's Shop Sign"] = {
1271270,
},
["Collect Midnight Skinner's Shop Sign"] = {
1271271,
},
["Collect Midnight Tailor's Shop Sign"] = {
1271272,
},
["Collect Amani Strongbox"] = {
1271273,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Cooking_Food02.m2"] = {
1271274,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Cooking_Food03.m2"] = {
1271275,
},
["Collect Harandar Charcuterie Board"] = {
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
["Heirlooms of Atal'Aman"] = {
1271291,
},
["Collect Blessed Phoenix Egg"] = {
1271354,
},
["Abundant Beacon"] = {
1271425,
},
["Collect Dreadscar Battle Planning Map"] = {
1271486,
},
["Collect Firm Haranir Pillow"] = {
1271488,
},
["Collect Plush Haranir Leather Pillow"] = {
1271489,
},
["Collect Warm Haranir Blanket"] = {
1271490,
},
["Collect Eerie Iridescent Riftshroom"] = {
1271491,
},
["Collect [DNT] [AUTOGEN] 12ESW_Main_Topiary_CubeYellow_B02.m2"] = {
1271492,
},
["Collect Sin'dorei Storage Jar"] = {
1271493,
},
["Collect Woodblock Stool"] = {
1271494,
},
["Collect [DNT] [AUTOGEN] 12TR_Amani_Crafting_ToolRack01.m2"] = {
1271495,
},
["Collect Depthdiver's Cooking Spit"] = {
1271496,
},
["Collect Zul'Aman Forest Hammock"] = {
1271497,
},
["Collect Galactic Void-Scarred Barricade"] = {
1271498,
},
["Collect Three-Tier Zul'Aman Shelf"] = {
1271499,
},
["Collect Amani Trophy Frame"] = {
1271500,
},
["Collect Wall-Mounted Amani Animal Trophy"] = {
1271501,
},
["Collect Zul'Aman Armament Rest"] = {
1271502,
},
["Collect Blossoming Forge"] = {
1271503,
},
["Collect On'ohia's Call"] = {
1271504,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Defense_Bow01.m2"] = {
1271505,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Defense_Quiver01.m2"] = {
1271506,
},
["Collect Haranir Whistling Arrow"] = {
1271507,
},
["Collect [DNT] [AUTOGEN] 12ESW_main_tree_cypressRed_a02.m2"] = {
1271508,
},
["Collect Gilded Vigil Post"] = {
1271509,
},
["Collect Sanctified Flame Lantern"] = {
1271510,
},
["Collect Lightbloom Moss Mound"] = {
1271512,
},
["Collect Rutaani Birdfeeder"] = {
1271515,
},
["Collect Rutaani Birdbath"] = {
1271516,
},
["Collect Rutaani Bird Perch"] = {
1271517,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Ritual_Tome_Bloodknight01_Open.m2"] = {
1271518,
},
["Collect Amani Ritual Totem"] = {
1271519,
},
["Fel Spirehawk"] = {
1271549,
},
["Collect Paw Pal Dog House Durotar Roof"] = {
1271555,
},
["Collect Paw Pal Dog House Eversong Roof"] = {
1271556,
},
["Collect Paw Pal Dog House Shadowglen Roof"] = {
1271558,
},
["Collect Sturdy Portable Ice Chest"] = {
1271559,
},
["Collect Tall Corked Bottle of Liquid Mystery"] = {
1271560,
},
["Collect Short Corked Bottle of Liquid Mystery"] = {
1271561,
},
["Collect Preserved Gift of Gilneas"] = {
1271562,
},
["Collect Bluebird's Golden Cage"] = {
1271563,
},
["Collect Backboard and Hoop Playset"] = {
1271564,
},
["Madcap Redcap"] = {
1271680,
},
["Unbound Manawyrm"] = {
1271698,
},
["Collect Amani Dining Table"] = {
1271716,
},
["Collect Amani Hanging Brazier"] = {
1271717,
},
["Collect Amani Wayfarer's Torch"] = {
1271718,
},
["Collect Amani Ritual Altar"] = {
1271719,
},
["Collect Amani Incense Burner"] = {
1271720,
},
["Collect Amani War Drum"] = {
1271721,
},
["Collect Colossal Amani Stone Visage"] = {
1271722,
},
["Collect Voidlight Brazier"] = {
1271723,
},
["Collect Cosmic Void Training Dummy"] = {
1271724,
},
["Collect Domanaar Control Console"] = {
1271726,
},
["Collect Cosmic Void Summoning Crystal"] = {
1271727,
},
["Collect Cosmic Barrel"] = {
1271728,
},
["Collect Cosmic Void Crate"] = {
1271730,
},
["Collect Cosmic Void Cache"] = {
1271731,
},
["Collect Cosmic Void Gravitational Orb"] = {
1271732,
},
["Collect Cosmic Void Orb"] = {
1271733,
},
["Collect Galactic Commander's Orb"] = {
1271734,
},
["Collect Imperator's Torment Crystal"] = {
1272060,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_KnickKnack12.M2"] = {
1271735,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_Plate01.m2"] = {
1271736,
},
["Collect Kun-Lai Lacquered Rickshaw"] = {
1271782,
},
["Collect Carved Idol of Akil'zon, Loa of Victory"] = {
1271784,
},
["Collect Ornate Cosmic Banner"] = {
1271785,
},
["Collect Elegant Elven Bathtub"] = {
1271786,
},
["Collect Empty Elegant Elven Bathtub"] = {
1271787,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_Sofa_Medium01.m2"] = {
1271791,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_TableLight02.M2"] = {
1271792,
},
["Collect Golden Pandaren Privacy Screen"] = {
1271810,
},
["Razeshi C."] = {
1271843,
},
["Mycomancer's Hearthspore"] = {
1299014,
},
["Collect Zapmaster Viewer 3000"] = {
1271900,
},
["Sanctified Touch"] = {
1271918,
},
["Collect Naturally Elegant Doormat"] = {
1271935,
},
["Collect Simply Adorned Vase and Flowers"] = {
1271936,
},
["Dominating Victory"] = {
1271973,
},
["Summon Delve Vendor"] = {
1271978,
},
["Voldy"] = {
1271988,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_Worgen_Bench_02.M2"] = {
1272039,
},
["Collect Thunder Totem Mailbox"] = {
1272040,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_7NE_Nightelf_Chair03.M2"] = {
1272041,
},
["Collect Skyweave Amani Tapestry"] = {
1272042,
},
["Collect Greenvine Amani Tapestry"] = {
1272043,
},
["Collect Earthhide Amani Tapestry"] = {
1272044,
},
["Collect Void Elf Torch"] = {
1272045,
},
["Collect Cosmic Void Campfire"] = {
1272046,
},
["Collect Blue Amani Tapestry"] = {
1272047,
},
["Collect Green Amani Tapestry"] = {
1272048,
},
["Collect Brown Amani Tapestry"] = {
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
["Collect Voidbound Holding Cell"] = {
1272054,
},
["Collect Chaotic Void Maw"] = {
1272055,
},
["Collect Open Domanaar Storage Crate"] = {
1272056,
},
["Collect Banded Domanaar Storage Crate"] = {
1272057,
},
["Collect [DNT] [AUTOGEN] 12XP_Generic_BearTotem_Ice01.m2"] = {
1272058,
},
["Collect [DNT] [AUTOGEN] 12XP_Generic_ElementalFloatingRocks01.m2"] = {
1272059,
},
["Collect Voltaic Trigore Egg"] = {
1272061,
},
["Collect Devouring Host Ritual Engine"] = {
1272063,
},
["Collect Sturdy Void Elf Barricade"] = {
1272087,
},
["Collect Void Elf Barrel"] = {
1272088,
},
["Collect [DNT] [AUTOGEN] 12VE_VoidElf_Special_SingularityAnchor01_Base01.m2"] = {
1272089,
},
["Collect [DNT] [AUTOGEN] 12VE_VoidElf_Special_SingularityAnchor01_Bomb01.m2"] = {
1272090,
},
["Crucible of Erratic Energies"] = {
1272091,
},
["Boon of Speed"] = {
1272148,
1279743,
1279747,
},
["Delver's Pouch of Voidlight Marl"] = {
1272164,
},
["Emberwing Hatchling"] = {
1272165,
},
["Collect Amani Slate Bench"] = {
1272177,
},
["Galactic Flag of Victory"] = {
1272178,
},
["Collect Void Elf Weapon Rack"] = {
1272186,
},
["Collect Open Sturdy Void Elf Trunk"] = {
1272187,
},
["Collect [DNT] [AUTOGEN] 12VE_VoidElf_Storage_Crate04.m2"] = {
1272190,
},
["Collect Cosmic Traveler's Satchel"] = {
1272191,
},
["Collect Ren'dorei Spired Tent"] = {
1272192,
},
["Collect [DNT] [AUTOGEN] 12VE_VoidElf_Structure_Tent02.m2"] = {
1272193,
},
["Holding Scoots"] = {
1280563,
},
["Exangusihate"] = {
1272270,
},
["Blessing of Potency"] = {
1272321,
},
["Cosmic Ritual"] = {
1272307,
},
["Blessing of Zeal"] = {
1272350,
},
["Collect Dalaran Sewer Gate"] = {
1272373,
},
["Collect Rolled Scarab Rug"] = {
1272374,
},
["Collect Aspirant's Ringed Banner"] = {
1272375,
},
["Collect Valdrakken Wall Shelf"] = {
1272377,
},
["Collect Cuddly Seagreen Grrgle"] = {
1272391,
},
["Collect Cuddly Brown Grrgle"] = {
1272392,
},
["Collect Cuddly Flaxen Grrgle"] = {
1272393,
},
["Collect Cuddly Sanguine Grrgle"] = {
1272394,
},
["Collect Cuddly Gumball Grrgle"] = {
1272396,
},
["Collect Cuddly Violet Grrgle"] = {
1272397,
},
["Collect Cuddly Olive Grrgle"] = {
1272398,
},
["Collect Cuddly Plum Grrgle"] = {
1272399,
},
["Collect Cuddly Tangerine Grrgle"] = {
1272400,
},
["Collect Cuddly Sapphire Grrgle"] = {
1272401,
},
["Collect Cuddly Clover Grrgle"] = {
1272402,
},
["Collect Cuddly Peach Grrgle"] = {
1272403,
},
["Collect Lush Garden Window"] = {
1272404,
},
["Ultradon Cuirass"] = {
1272460,
},
["Interdimensional Parcel Signal"] = {
1272463,
},
["Cosmic Bell"] = {
1272482,
},
["Collect Glazed Sin'dorei Vial"] = {
1272499,
},
["Collect Shadow Council Torch"] = {
1272500,
},
["Collect Resizable All-Purpose Gear"] = {
1272501,
},
["Collect Home Defense Gadget"] = {
1272502,
},
["Collect Stranglekelp Sack"] = {
1272504,
},
["Collect Dalaran Sun Sconce"] = {
1272505,
},
["Collect Joybuzz's Joyful Wall of Trains"] = {
1272506,
},
["Collect Gilnean Spare Saddle"] = {
1272507,
},
["Collect Heart of the Forest Banner"] = {
1272509,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_PA_innBench_01.M2"] = {
1272510,
},
["Collect Zul'Aman Flame Cradle"] = {
1272511,
},
["Collect Hexed Tomb Brazier"] = {
1272512,
},
["Collect Amani Warding Hex"] = {
1272513,
},
["Collect Amani Fishing Canoe"] = {
1272514,
},
["Collect Worn Amani Oar"] = {
1272515,
},
["Collect Void Elf Bedroll"] = {
1272516,
},
["Collect Auspicious Curio Display"] = {
1272517,
},
["Collect Auspicious Inkmaster's Desk"] = {
1272518,
},
["Collect Auspicious Tree of Fortune"] = {
1272519,
},
["Collect Auspicious Golden Carp Lantern"] = {
1272520,
},
["Collect Auspicious Imperial Lion"] = {
1272521,
},
["Brann-O-Vision 3000"] = {
1272576,
},
["Astalor's Anguish Agitator"] = {
1272690,
1272693,
},
["Trials of the Florafaun Hunter"] = {
1272785,
},
["Collect Arakkoan Alchemist's Concoction"] = {
1272805,
},
["Collect Arakkoan Alchemist's Bottle"] = {
1272806,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_7NE_Druid_StoneRune01.M2"] = {
1272808,
},
["Medusa"] = {
1272858,
},
["Collect Decorated Underground Table"] = {
1272869,
},
["Collect Loamm Bartering Stall"] = {
1272870,
},
["Collect Ceramic Loamm Bowl"] = {
1272871,
},
["Collect Zaralek Candles"] = {
1272872,
},
["Collect Loamm Archway"] = {
1272873,
},
["Collect Gooey Niffen Jar"] = {
1272874,
},
["Collect Zaralek Snail Cart"] = {
1272875,
},
["Collect Strong Sniffin' Incense"] = {
1272876,
},
["Collect Underdecorated Underground Table"] = {
1272877,
},
["Collect Loamm Wheelpot"] = {
1272878,
},
["Collect Kilnmaster's Bucket"] = {
1272879,
},
["Telluric Leyblossom"] = {
1272939,
},
["Collect \"Hol'da\" Board Game"] = {
1273056,
},
["Lucky Lynx Locket"] = {
1273106,
},
["Ensemble: Courtier's Crimson Vestments"] = {
1273109,
},
["Kai"] = {
1273131,
},
["Collect Deactivated Consortium Translocation Portal"] = {
1273136,
},
["Collect Hearty Niffen Grub"] = {
1273137,
},
["Collect Zul'Aman Brazier Post"] = {
1273138,
},
["Collect [DNT] [AUTOGEN] 12DU_MaisaraHills_Ritual_EncounterAltar01.M2"] = {
1273139,
},
["Gleaming Sunmote"] = {
1273357,
},
["Corewarden's Hearthstone"] = {
1273401,
},
["Collect Farstriders' Pride Statue"] = {
1274824,
},
["Collect Draenei Holo-Junction"] = {
1275561,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_WaterWell01.M2"] = {
1275562,
},
["[DNT] Generic - Update Interaction"] = {
1275652,
},
["Arsenal: Twilight Blade"] = {
1275718,
},
["Collect Fortified Amani Awning"] = {
1275754,
},
["Collect Cuddly Tomato Grrgle"] = {
1275763,
},
["Collect Cuddly Lemon Grrgle"] = {
1275764,
},
["Collect Cuddly Cotton Candy Grrgle"] = {
1275765,
},
["Collect Cuddly Mint Grrgle"] = {
1275766,
},
["Collect Cuddly Magenta Grrgle"] = {
1275767,
},
["Collect Cuddly Sunset Grrgle"] = {
1275768,
},
["Collect Cuddly Mauve Grrgle"] = {
1275769,
},
["Collect Cuddly Pearl Grrgle"] = {
1275771,
},
["Collect Cuddly Charcoal Grrgle"] = {
1275773,
},
["Collect Cuddly Onyx Grrgle"] = {
1275774,
},
["Collect Cuddly Bright Grrgle"] = {
1275775,
},
["Collect Cuddly Juniper Grrgle"] = {
1275776,
},
["Ensemble: Courtier's Viridian Vestments"] = {
1275879,
},
["Ensemble: Courtier's Azure Vestments"] = {
1275881,
},
["Ensemble: Courtier's Umbral Vestments"] = {
1275882,
},
["Ensemble: Courtier's Lucent Vestments"] = {
1275883,
},
["Ensemble: Augur's Crimson Garments"] = {
1275884,
},
["Ensemble: Augur's Viridian Garments"] = {
1275892,
},
["Ensemble: Augur's Azure Garments"] = {
1275893,
},
["Ensemble: Augur's Umbral Garments"] = {
1275894,
},
["Ensemble: Augur's Lucent Garments"] = {
1275896,
},
["Gilded Silvermoon Anvil"] = {
1276108,
},
["Ornamental Silvermoon Hanger"] = {
1276109,
},
["Gilded Silvermoon Hanger"] = {
1276110,
},
["Ren'dorei Anvil"] = {
1276111,
},
["Masterwork Crafting Hammer"] = {
1276112,
},
["Collect Loammy Soil"] = {
1276120,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Decor_DraperySet05.m2"] = {
1276124,
},
["Collect Cuddly Basil Grrgle"] = {
1276128,
},
["Collect Cuddly Void Grrgle"] = {
1276129,
},
["Collect Cuddly Fel Grrgle"] = {
1276130,
},
["Collect Cuddly Spectral Grrgle"] = {
1276131,
},
["Collect Cuddly Emerald Grrgle"] = {
1276132,
},
["Collect Cuddly Metallic Grrgle"] = {
1276133,
},
["Collect Cuddly Verdant Grrgle"] = {
1276134,
},
["Collect Cuddly Cobalt Grrgle"] = {
1276135,
},
["Collect Cuddly Teal Grrgle"] = {
1276136,
},
["Collect Cuddly Ochre Grrgle"] = {
1276137,
},
["Collect Spring Blossom Stepping Stone"] = {
1276140,
},
["Collect Spring Blossom Privacy Screen"] = {
1276141,
},
["Collect Spring Blossom Stepping Stone Duo"] = {
1276142,
},
["Collect Spring Blossom Stepping Stone Trio"] = {
1276143,
},
["Collect Spring Blossom Stepping Stone Collection"] = {
1276144,
},
["Combine the Pieces"] = {
1276160,
},
["Princess Bloodshed"] = {
1276430,
},
["Collect Farstriders' Glory Statue"] = {
1276489,
},
["Collect Elegant Storage Table"] = {
1276634,
},
["Collect Elegant Elven Washbasin"] = {
1276636,
},
["Anu'shalla, Shadow's Guidance"] = {
1276650,
},
["Fiber of Living Agony"] = {
1276678,
},
["Collect Preyseeker's Magister Effigy"] = {
1276749,
},
["Collect Preyseeker's Tinker Effigy"] = {
1276751,
},
["Collect Preyseeker's Ethereal Effigy"] = {
1276753,
},
["Collect Preyseeker's Breaker Effigy"] = {
1276754,
},
["Collect Preyseeker's Amani Effigy"] = {
1276755,
},
["Collect Preyseeker's Rutaani Effigy"] = {
1276756,
},
["Collect Preyseeker's Vindicator Effigy"] = {
1276757,
},
["Collect Preyseeker's Consul Effigy"] = {
1276758,
},
["Collect Preyseeker's Executor Effigy"] = {
1276760,
},
["Collect Preyseeker's Knight-Errant Effigy"] = {
1276761,
},
["Collect Preyseeker's Wretched Effigy"] = {
1276763,
},
["Collect Preyseeker's Thornspeaker Effigy"] = {
1276765,
},
["Collect Preyseeker's Twilight Effigy"] = {
1276766,
},
["Collect Preyseeker's Magister Bust"] = {
1276768,
},
["Collect Preyseeker's Tinker Bust"] = {
1276769,
},
["Collect Preyseeker's Ethereal Bust"] = {
1276772,
},
["Collect Preyseeker's Breaker Bust"] = {
1276773,
},
["Collect Preyseeker's Amani Bust"] = {
1276774,
},
["Collect Preyseeker's Rutaani Bust"] = {
1276775,
},
["Collect Preyseeker's Vindicator Bust"] = {
1276776,
},
["Collect Preyseeker's Consul Bust"] = {
1276777,
},
["Collect Preyseeker's Executor Bust"] = {
1276778,
},
["Collect Preyseeker's Knight-Errant Bust"] = {
1276779,
},
["Collect Preyseeker's Wretched Bust"] = {
1276780,
},
["Collect Preyseeker's Thornspeaker Bust"] = {
1276783,
},
["Collect Preyseeker's Twilight Bust"] = {
1276785,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Crafting_Tongs01.m2"] = {
1276786,
},
["Shallows Net"] = {
1277090,
},
["Triple-Thread Net"] = {
1277091,
},
["Open the Cache"] = {
1277169,
},
["Collect Haranir Canopy Bed"] = {
1277171,
},
["Collect Fungarian Vine Fence"] = {
1277172,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Navigation_Fence02.m2"] = {
1277173,
},
["Collect Preyseeker's Plinth"] = {
1277174,
},
["Collect Preyseeker's Ornate Plinth"] = {
1277175,
},
["Collect Preyseeker's Ren'dorei Effigy"] = {
1277176,
},
["Collect Preyseeker's Farstrider Effigy"] = {
1277177,
},
["Collect Preyseeker's Ren'dorei Bust"] = {
1277178,
},
["Collect Preyseeker's Farstrider Bust"] = {
1277179,
},
["Sanctuary Chess Collection"] = {
1277191,
},
["Unstable Mechagon Re-Localizatron"] = {
1277282,
},
["Combine Pages of Sonnets"] = {
1277307,
},
["Collect High-Mounted Razorwind Bowl Chandelier"] = {
1277392,
},
["Collect Razorwind Bowl Chandelier"] = {
1277393,
},
["Collect Low-Hanging Razorwind Bowl Chandelier"] = {
1277394,
},
["Restoring Pages"] = {
1277423,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Furniture_Table01.m2"] = {
1277437,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Furniture_Table03.m2"] = {
1277439,
},
["Collect March on Quel'Danas Vanquisher's Aureate Trophy"] = {
1277440,
},
["Collect Dreamrift Vanquisher's Aureate Trophy"] = {
1277441,
},
["Collect Voidspire Vanquisher's Aureate Trophy"] = {
1277442,
},
["Collect Elegant Cushioned Chaise"] = {
1277650,
},
["[DNT] Looted Boar - Transform CDI"] = {
1277668,
},
["Collect Spring Blossom Tea Set"] = {
1277669,
},
["Collect Spring Blossom Table"] = {
1277670,
},
["Collect Lush Garden Fungal Table"] = {
1277671,
},
["Collect Auspicious Wooden Chair"] = {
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
["Nether Siphoner"] = {
1277679,
},
["Definitely Not a Rock"] = {
1277697,
},
["Kickin' Can"] = {
1277701,
},
["Ambiguous Rock"] = {
1277702,
},
["Another's Treasure"] = {
1277705,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Lighting_LampPost01.m2"] = {
1277750,
},
["[DNT] [AUTOGEN] Collect - Anim doesn't play - Self-Pouring 590 Quel'Lithien Red"] = {
1277751,
},
["Collect Gilded Silvermoon Gazebo"] = {
1277766,
},
["Collect Lush Garden Hedge"] = {
1277810,
},
["Collect Lush Garden Fungal Planter"] = {
1277811,
},
["Collect Lush Garden Fungal Picnic"] = {
1277812,
},
["Collect Spring Blossom Lantern"] = {
1277813,
},
["Collect Spring Blossom Tranquility Garden"] = {
1277814,
},
["Collect Spring Blossom Pond"] = {
1277815,
},
["Collect Soulcoiler Canopy"] = {
1277817,
},
["Collect Flat Snakeskin Canopy"] = {
1277818,
1306508,
},
["For the Horde"] = {
1277849,
},
["Ensemble: Preyseeker's Refined Armor"] = {
1277891,
},
["Ensemble: Preyseeker's Sleek Armor"] = {
1277892,
},
["Ensemble: Preyseeker's Rugged Armor"] = {
1277893,
},
["Ensemble: Preyseeker's Polished Armor"] = {
1277894,
},
["Collect Short Hanging Tavern Lantern"] = {
1277985,
},
["Collect Saltfang Shoals Large Garden Cluster"] = {
1277986,
},
["Collect Razorwind Cactus Large Garden Cluster"] = {
1277987,
},
["Collect Razorwind Blooms Large Garden Cluster"] = {
1277988,
},
["Collect Runetotem's Bounty Large Garden Cluster"] = {
1277989,
},
["Collect Cragthorn Highlands Large Garden Cluster"] = {
1277990,
},
["Collect Outer Banks Large Garden Cluster"] = {
1277991,
},
["Collect Founder's Point Large Garden Cluster"] = {
1277994,
},
["Collect Brumewood Hollow Large Garden Cluster"] = {
1277995,
},
["Collect Gilded Oaks Large Garden Cluster"] = {
1277996,
},
["Collect Stoneveil Ridge Large Garden Cluster"] = {
1277997,
},
["Collect Granite Cobblestone Path Corner"] = {
1277998,
},
["Collect Granite Cobblestone Path Arc"] = {
1277999,
},
["Collect Hanging Tavern Lantern"] = {
1278013,
},
["Collect Long Hanging Tavern Lantern"] = {
1278014,
},
["Collect Altar of the Shul'ka"] = {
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
["Dundun's Abundant Travel Method"] = {
1278093,
},
["Toss Spectral Snacks"] = {
1278220,
},
["Collect Granite Cobblestone Long Path"] = {
1278237,
},
["Collect Granite Cobblestone Path"] = {
1278238,
},
["Collect March on Quel'Danas Vanquisher's Gleaming Trophy"] = {
1278755,
},
["Collect Dreamrift Vanquisher's Gleaming Trophy"] = {
1278756,
},
["Collect Voidspire Vanquisher's Gleaming Trophy"] = {
1278757,
},
["Ensemble: Depthdiver Vestments"] = {
1278883,
},
["Ensemble: Abundant Raiment"] = {
1278884,
},
["[PH] Hara'ti Set - Yellow"] = {
1278887,
},
["[PH] Hara'ti Set - Blue"] = {
1278888,
},
["Hearty Silvermoon Parade"] = {
1278895,
},
["Hearty Blooming Feast"] = {
1278909,
},
["Hearty Quel'dorei Medley"] = {
1278915,
},
["Hearty Harandar Celebration"] = {
1278929,
},
["[DNT] [AUTOGEN] Collect DR_DRAENEI_HOLORUNES02.M2 - Do not use - duplicate"] = {
1278996,
},
["Collect Eye of Acherus"] = {
1278997,
},
["Collect Crucible Votive Rack"] = {
1278998,
},
["Collect Amani Training Dummy"] = {
1278999,
},
["Thalassian Alchemy Coveralls"] = {
1279123,
},
["Thalassian Chef's Chapeau"] = {
1279124,
},
["Thalassian Enchanter's Bonnet"] = {
1279125,
},
["Thalassian Herbalist's Cowl"] = {
1279128,
},
["Thalassian Tailor's Threads"] = {
1279129,
},
["[DNT] Hookshot"] = {
1279217,
},
["Collect Ornate Elven Stove"] = {
1279319,
},
["Stoneforged Sentinel"] = {
1279352,
},
["Collect Amani Blueflame Chandelier"] = {
1279374,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Ritual_Tome02_Open.m2"] = {
1279375,
},
["Collect Ornate Cosmic Table"] = {
1279376,
},
["Collect Razorwind Campfire Grill"] = {
1279377,
},
["Collect Founder's Point Hay Bale"] = {
1279378,
},
["Collect Iron Candlelight Lantern"] = {
1279396,
},
["Feed the Void"] = {
1279511,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_7NB_Nightborn_Fountain03.M2"] = {
1279660,
},
["Collect Elegant Elven Water Well"] = {
1279661,
},
["Collect Lush Garden Stable"] = {
1279662,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_Candelabra01.m2"] = {
1279663,
},
["Collect Purified Folk Candle"] = {
1279664,
},
["[DNT] [AUTOGEN] Collect 12PH_Opulent_Chair_Dining_Small01.M2"] = {
1279665,
},
["Collect Amani Territorial Totem"] = {
1279670,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Crafting_Anvil01.m2"] = {
1279671,
},
["Collect Open Void Elf Bedroll"] = {
1279672,
},
["Collect [DNT] [AUTOGEN] 12AL_ArmyofLight_Defense_WeaponRack01.m2"] = {
1279673,
},
["Collect Luminant Scout's Golden Fence"] = {
1279674,
},
["Hydrating"] = {
1280336,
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
["Detoxifying Poultice"] = {
1279975,
},
["Coffer Key Glue"] = {
1280020,
},
["Troll Scroll of Rainbow Roll"] = {
1280169,
},
["Collect Purified Elven Mirror"] = {
1280260,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Bed_Small01.M2"] = {
1280261,
},
["Collect Banner of Five Dawns"] = {
1280311,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_7NB_Nightborn_Bookshelf01_filled.M2"] = {
1280312,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_Chandelier02.m2"] = {
1280313,
},
["Collect Ula'tek Ritual Monolith"] = {
1280314,
},
["Collect Venom Scholar's Focus"] = {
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
["Gnomatic Projector"] = {
1280448,
},
["Learn Find Lumber"] = {
1280456,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_7NB_Nightborn_Fountain02.M2"] = {
1280493,
},
["Collect Purified Kaldorei Candle"] = {
1280494,
},
["Tavern Mug"] = {
1280595,
},
["Simple Cup"] = {
1280627,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_7SR_SteppingStone_B01.M2 - duplicate do not use"] = {
1280650,
},
["Conqueror's Galactic Varnish"] = {
1280759,
},
["Conqueror's Galactic Lacquer"] = {
1280764,
},
["Collect Loose Wisps of Hay"] = {
1280848,
},
["Sophisticated Goblet"] = {
1280849,
},
["Heavy Stein"] = {
1280850,
},
["Bamboo Tray"] = {
1280851,
},
["Decorative Cheese"] = {
1280855,
},
["Historian's Tome"] = {
1280865,
},
["Collect Dreamrift Vanquisher's Argent Trophy"] = {
1280916,
},
["Collect March on Quel'Danas Vanquisher's Argent Trophy"] = {
1280917,
},
["Boon of Vigor"] = {
1280923,
1280924,
1280925,
},
["Blood Knight Training Manual"] = {
1280929,
},
["Silver Hand Squire's Libram"] = {
1280930,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12BE_BloodElf_Navigation_SecretDoor03.M2"] = {
1280942,
},
["Imperial Mug"] = {
1280950,
},
["Rugged Cup"] = {
1281013,
},
["Sunwing Hatchling"] = {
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
["Drinking Stein"] = {
1281320,
},
["Collect Scattered Wisps of Hay"] = {
1281321,
},
["Collect Windblown Wisps of Hay"] = {
1281322,
},
["Collect Trampled Wisps of Hay"] = {
1281323,
},
["Collect Mounted Founder's Point Lantern"] = {
1281324,
},
["Collect Mounted Tavern Lantern"] = {
1281325,
},
["Rusty Receptacle"] = {
1281328,
},
["Conjured Illusory Adornment - Blooming Light"] = {
1281332,
},
["Conjured Illusory Adornment - Nature's Embrace"] = {
1281333,
},
["Conjured Illusory Adornment - Voidtouched"] = {
1281334,
},
["Endless Codex of Blooming Light"] = {
1281342,
},
["Endless Codex of Nature's Grace"] = {
1281348,
},
["Endless Codex of the Voidtouched"] = {
1281349,
},
["Collect Endless Codex of Blooming Light"] = {
1281355,
},
["Collect Endless Codex of Nature's Grace"] = {
1281356,
},
["Collect Endless Codex of the Voidtouched"] = {
1281357,
},
["Collect Voidspire Vanquisher's Argent Trophy"] = {
1281392,
},
["Sipping Glass"] = {
1281452,
},
["Voidlight Bindings"] = {
1281581,
},
["Cheese Board"] = {
1281667,
},
["Lit Beacon"] = {
1281673,
1281674,
},
["Jan'alai's Cinder"] = {
1281691,
},
["Jan'alai's Breath"] = {
1281693,
1288219,
},
["Overbaked Donut"] = {
1281702,
},
["Animated Bench"] = {
1282018,
},
["Blinky's Collar"] = {
1282029,
},
["12.1 Delves - Mixed01 - V04 - Ingredients: Large"] = {
1282081,
},
["Gilnean Iron Charger"] = {
1282268,
},
["Ambermill Traveler's Rouncey"] = {
1282274,
},
["Pyrewood Rebel's Rouncey"] = {
1282275,
},
["Gilneas Loyalist's Rouncey"] = {
1282276,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Opulent_Sofa_Medium01.M2"] = {
1282418,
},
["Ensemble: Gilneas Loyalist Streetwear"] = {
1282420,
},
["Ensemble: Emberstone Loyalist Streetware"] = {
1282421,
},
["Ensemble: Pyrewood Rebel Streetwear"] = {
1282424,
},
["Ensemble: Ambermill Traveler Attire"] = {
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
["Collect Sin'dorei Tiffin-Style Lamp"] = {
1282449,
},
["Blossomback Arboon"] = {
1282450,
},
["Amberback Arboon"] = {
1282453,
},
["Evercore Dome Dinger"] = {
1282455,
},
["P.O.W. x3"] = {
1282456,
},
["Thalassian Competitor's Rifle"] = {
1282457,
},
["Breaker Bee"] = {
1282471,
},
["Ballast Stone"] = {
1282581,
},
["12.1 Delves - Mixed01 - V04 - Ingredients: Small"] = {
1282661,
},
["[DNT] Sanctum's Decree"] = {
1282741,
},
["Collect Lush Garden Rug"] = {
1282788,
},
["Scroll of Reflection"] = {
1282789,
},
["Akiki"] = {
1282832,
},
["Fleeting Alndust Ward"] = {
1282888,
},
["Void-Corrupted Hawkstrider"] = {
1282936,
},
["Throw Zapgut Gland"] = {
1282990,
},
["Ensemble: Blue Sunwalker Guard"] = {
1283002,
},
["Hex Bolt"] = {
1283079,
},
["Zan"] = {
1283105,
},
["Fragmented Light Shard"] = {
1283377,
},
["Puzzling Crypt Relic"] = {
1283380,
},
["Ensemble: Duskrunner's Painted Battle Garb"] = {
1283382,
},
["Rainbow Runners"] = {
1283386,
},
["Pango Plating"] = {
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
["Collect Boulder Springs Chaise"] = {
1283501,
},
["Saptor Salve"] = {
1283502,
},
["Collect [DNT] [AUTOGEN] 12PH_Shop_Spring_CherryBlossom_HangingLight01.m2"] = {
1283504,
},
["Ensemble: Sunbringer's Painted Battle Garb"] = {
1283515,
},
["Ensemble: Dawnchaser's Painted Battle Garb"] = {
1283673,
},
["Scroll of Seeking"] = {
1283790,
},
["Zothwing Darkseeker"] = {
1283837,
},
["Zothwing Deepseeker"] = {
1283838,
},
["[PH] Giant Eagle Sunwalker Mount Blue"] = {
1283906,
},
["Dusk-Painted Sun Roc"] = {
1283908,
},
["Flame-Painted Sun Roc"] = {
1283910,
},
["[PH] Giant Eagle Sunwalker Mount White"] = {
1283911,
},
["Ensemble: Blue Sunwalker Totem"] = {
1283969,
},
["Ensemble: Dark Sunwalker Totem"] = {
1283980,
},
["Ensemble: Gold Sunwalker Totem"] = {
1283985,
},
["Ensemble: White Sunwalker Totem"] = {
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
["Collect Purified Elven Glowlamp"] = {
1284117,
},
["Voidtinged"] = {
1284260,
},
["[DNT] Grant Field Accolade - Currency"] = {
1284514,
},
["Arsenal: Drakebreaker's Weapons"] = {
1284566,
},
["Arsenal: Hellbloom Weapons"] = {
1284569,
},
["[DNT] Preyseeker's Prize"] = {
1284573,
},
["Golden Ashened Cataclysm"] = {
1284640,
},
["Sha-Warped Riding Wolf"] = {
1284679,
},
["Sporelord's Mycelium"] = {
1284696,
},
["Sootpaw"] = {
1284800,
},
["Luminous Sporeglider"] = {
1284973,
},
["Combine Delicious Sporesnack"] = {
1284976,
},
["Pointed Spikesnail"] = {
1284999,
},
["Collect Devouring Ritual Spire"] = {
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
["Collect Bartender Bob's \"No Weapons Allowed\" Rack"] = {
1285118,
},
["Sporecaller's Blooming Loop"] = {
1285138,
},
["Rotmire's Sporeheart"] = {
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
["Domanaar's Veil"] = {
1294419,
},
["Collect Zuldazar Palm Sprout"] = {
1285511,
},
["Collect Mature Zuldazar Palm"] = {
1285512,
},
["Collect Growing Zuldazar Palm"] = {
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
["Collect Auspicious Picnic Basket"] = {
1285734,
},
["Collect Auspicious Meal Case"] = {
1285735,
},
["Pin-o-Matic Camera"] = {
1285766,
},
["Collect Sin'dorei Covered Cookpot"] = {
1285829,
},
["Collect Sin'dorei Open Cookpot"] = {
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
["Collect Sin'dorei Cookpot Lid"] = {
1285875,
},
["Collect Serpent-Caller Spike"] = {
1285876,
},
["Sha-Warped Owl"] = {
1285897,
},
["Landro's Golden Loot Box Surprise"] = {
1286271,
},
["Collect Stitched Blisterfang Bag"] = {
1286526,
},
["Collect Fanged Scaleskin Pouch"] = {
1286527,
},
["Ensemble: Azshara's Darkscale Raiment"] = {
1286531,
},
["Ensemble: Azshara's Deepscale Raiment"] = {
1286532,
},
["Bundle of Adventurer Mistcrests"] = {
1286592,
},
["Satchel of Champion Mistcrests"] = {
1286602,
},
["Pack of Hero Mistcrests"] = {
1286604,
},
["Pouch of Veteran Mistcrests"] = {
1286605,
},
["Void-Corrupted Hex Eagle"] = {
1286606,
},
["Void-Scarred Eaglet"] = {
1286610,
},
["Triumphant Satchel of Champion Mistcrests"] = {
1286611,
},
["Celebratory Pack of Hero Mistcrests"] = {
1286612,
},
["Glorious Cluster of Myth Mistcrests"] = {
1286613,
},
["Venerable Satchel of Veteran Mistcrests"] = {
1286614,
},
["Chubs"] = {
1286634,
},
["Overloaded Manaling"] = {
1287339,
},
["Void-Touched Snapdragon"] = {
1287357,
},
["Void-Corrupted Lynx"] = {
1287359,
},
["Void-Bathed Snapdragon"] = {
1287374,
},
["Void-Touched Chick"] = {
1287376,
},
["Void-Touched Lynx Kitten"] = {
1287380,
},
["Lighthook Grapple"] = {
1287466,
},
["Lil'Kruul"] = {
1287493,
},
["Furiostraza"] = {
1287534,
},
["Poisoned Parasite"] = {
1287537,
},
["Ensemble: Sire's Ornate Attire"] = {
1287542,
},
["Knotted Swamp Stick"] = {
1287583,
},
["Caustic Writhling"] = {
1287592,
},
["Jaundiced Slitherer"] = {
1287593,
},
["Nightfur Kapara"] = {
1287594,
},
["Sleek Snakebiter"] = {
1287598,
},
["Steady Croakfrog"] = {
1287599,
},
["Cursed Spawn"] = {
1287600,
},
["Autumn Snapling"] = {
1287603,
},
["Rescued Dragonhawk Chick"] = {
1287849,
},
["Void-Infused Mindbreaker Fry"] = {
1287856,
},
["Banish Twilight"] = {
1287974,
},
["Decrypting Spirit"] = {
1288068,
},
["Snakeskin Lining"] = {
1288335,
1296550,
},
["Wriggling Capybara"] = {
1288378,
},
["Cappy"] = {
1288380,
},
["Curious Lynx Kitten"] = {
1288381,
},
["Ensemble: Sunlit Petalweave"] = {
1288433,
},
["Ensemble: Scarlet Petalweave"] = {
1288438,
},
["Ensemble: Blush Petalweave"] = {
1288441,
},
["Ensemble: Azure Petalweave"] = {
1288444,
},
["Stolen Artifact"] = {
1288723,
},
["Collect Dark Obelisk"] = {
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
["Collect Sin'dorei Garden Swing"] = {
1288729,
},
["Collect Venomjade Necklace"] = {
1288742,
},
["Collect Feathered Ula'tek Talisman"] = {
1288743,
},
["Collect Open Serpentine Reliquary"] = {
1288745,
},
["Finnow Chum"] = {
1288763,
},
["Plecofin Bait"] = {
1288766,
},
["Murkskimmer Meat"] = {
1288768,
},
["Pressurized Eyeglass"] = {
1288771,
},
["Emberlyn"] = {
1288774,
},
["Collect Twilight Obelisk"] = {
1288843,
},
["Combine Galactic Voidsliver"] = {
1288884,
},
["Galactic Void Matrix"] = {
1288889,
},
["Collect Clutch of Ula'tek"] = {
1288966,
},
["Assemble Key"] = {
1289036,
},
["[DNT] Major Attack Completed Aura"] = {
1289083,
},
["Ensemble: Righteous Lawbringer"] = {
1289099,
},
["Ensemble: Bloodwatch Outlaw"] = {
1289100,
},
["Ensemble: Duskwatch Outlaw"] = {
1289101,
},
["Ensemble: Badlands Lawbringer"] = {
1289104,
},
["Ensemble: Midnight Outlaw"] = {
1289108,
},
["Collect Egg of Ula'tek"] = {
1289113,
},
["Collect Destroyed Clutch of Ula'tek"] = {
1289118,
},
["Ula'tek's Gift"] = {
1291581,
},
["Add Keystone Affix: Lindormi's Guidance"] = {
1289155,
},
["Light Guardian's Reward"] = {
1289221,
},
["Remnant of Hakkar"] = {
1289281,
},
["Relic of Dambala"] = {
1289283,
},
["Effigy of Hethiss"] = {
1289284,
},
["Idol of Sseratus"] = {
1289285,
},
["Icon of Mot'amra"] = {
1289287,
},
["The Sire's Ghastly Screecher"] = {
1289296,
},
["Title: Volunteer"] = {
1289351,
},
["Title: Caring Citizen"] = {
1289357,
},
["Collect Housing Fixture: Lush Garden Treehouse Base"] = {
1289358,
},
["Collect Housing Fixture: Lush Garden Treehouse Door"] = {
1291538,
},
["Collect Housing Fixture: Lush Garden Treehouse Roof"] = {
1291539,
},
["Title: The Backbone of the Realm"] = {
1289362,
},
["Title: The Philanthropist"] = {
1289363,
},
["Title: The Everlasting"] = {
1289364,
},
["Title: World Apex"] = {
1289365,
},
["Title: Azeroth's Top Ten Youth"] = {
1289367,
},
["Title: Model of the Era"] = {
1289370,
},
["Title: Big Brother"] = {
1289371,
},
["Ritual Site Renown"] = {
1289514,
1292799,
1292800,
},
["Field Accolades"] = {
1289516,
1298536,
1298537,
},
["Ritual Spoils"] = {
1289518,
1289829,
1289830,
1289831,
1289832,
1289833,
},
["Collect Venomous Tendril"] = {
1289634,
},
["Collect Oozing Vilescar Barricade"] = {
1289635,
},
["Garden"] = {
1289667,
},
["Concentrated Silvermoon Health Potion"] = {
1289744,
1295247,
},
["Liquid Luster"] = {
1289745,
1295132,
},
["Alluring Nostrum"] = {
1289746,
1295015,
},
["Set Keystone Map: Altar of Fangs"] = {
1289791,
},
["Set Keystone Map: Murder Row"] = {
1289792,
},
["Set Keystone Map: Voidscar Arena"] = {
1289793,
},
["Set Keystone Map: Den of Nalorakk"] = {
1289794,
},
["Set Keystone Map: The Blinding Vale"] = {
1289795,
},
["Collect Tome of Kings"] = {
1289826,
},
["Velen's Lament"] = {
1290000,
},
["Jingle"] = {
1290269,
},
["Collect Purified Tauren Pot"] = {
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
["Collect Watchman's Iron Torch"] = {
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
["Collect Purified Earthen Pot"] = {
1290297,
},
["Collect Lush Garden Treehouse"] = {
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
["Vantus Rune: Tides"] = {
1290561,
1303164,
1303166,
},
["Nap Mat"] = {
1290644,
},
["Ensemble: Varian's Azure Dragon Attire"] = {
1290952,
},
["Umbral Champion's Illustrious Banner"] = {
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
["Collect Auspicious Verdant Basin"] = {
1291006,
},
["Collect Auspicious Stone Lion"] = {
1291007,
},
["Collect Orchestrion of Echoing Atonement"] = {
1291008,
},
["Collect Throne of Subjugated Souls"] = {
1291009,
},
["Collect Seaside Firefly Jar"] = {
1291010,
},
["Collect Square Woolen Rug"] = {
1291011,
},
["Collect Ula'tek Ritual Stone"] = {
1291012,
},
["Collect Venomous Pyre"] = {
1291013,
},
["Collect Venombound Ropes"] = {
1291014,
},
["Rope Lynx Harness"] = {
1291046,
},
["Collect Small Lumber Pile"] = {
1291114,
},
["Collect Empty Wooden Toolbox"] = {
1291115,
},
["Collect Suramar Arcfruit Bowl"] = {
1291116,
},
["Collect Small Decorative Dornogal Opal"] = {
1291117,
},
["Collect Decorative Dornogal Opal"] = {
1291118,
},
["Collect Large Decorative Dornogal Opal"] = {
1291119,
},
["Spring Panda"] = {
1291315,
},
["Sunflicker Driftmoth"] = {
1291367,
},
["Collect Spring Blossom Treehouse"] = {
1291534,
},
["Collect Housing Fixture: Spring Blossom Treehouse Base"] = {
1291535,
},
["Collect Housing Fixture: Spring Blossom Treehouse Door"] = {
1291536,
},
["Collect Housing Fixture: Spring Blossom Treehouse Roof"] = {
1291537,
},
["Corrosive Soul"] = {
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
["Ophidian Maw"] = {
1291580,
},
["Corrosive Alteration"] = {
1291585,
},
["Sha-Warped Hippogryph Hatchling"] = {
1291667,
},
["Odious Alloy"] = {
1291682,
},
["Hunter's Ritual Stone"] = {
1291683,
1297382,
},
["Coiled Snake-Eye"] = {
1291687,
1297384,
},
["Polished Ammolite"] = {
1291690,
1296982,
},
["Adorned Fang"] = {
1291691,
1296870,
},
["Enchant Weapon - Rite of the Hash'ey"] = {
1291694,
},
["Corrosive Eye"] = {
1291701,
},
["Corrosive Scale"] = {
1291702,
},
["Corrosive Wing"] = {
1291705,
},
["Viperine Grasp"] = {
1291723,
},
["Mephitic Cloud"] = {
1291724,
},
["Gorgoneion Gaze"] = {
1291725,
},
["Collect Void Elf Floating Desk"] = {
1291783,
},
["Collect Runic Parchment"] = {
1291799,
},
["Collect Void Inkwell"] = {
1291804,
},
["Collect Voidflame Candle"] = {
1291871,
},
["Collect Void Elf Scribe's Desk"] = {
1291875,
},
["Soulcoiler Ritual Vessel"] = {
1291885,
1291894,
},
["Corrosive Heart"] = {
1292056,
},
["Keeper's Seething Core"] = {
1292065,
},
["Vial of Intrepid Lemonade"] = {
1292077,
},
["Collect Kobold Candle Collection"] = {
1292079,
},
["Collect Large Exodar Crystal"] = {
1292080,
},
["Collect Stormstout Brewery Lantern"] = {
1292081,
},
["Blackwater X-TREME Firework Rocket"] = {
1292102,
},
["Corrosive Tail"] = {
1292114,
},
["Lithic Plumage"] = {
1292159,
},
["Corrosive Pustule"] = {
1292230,
},
["Ouroboric Cycle"] = {
1292247,
},
["Collect Condensed Anima Orb"] = {
1292255,
},
["Gebbo's Bottomless Bag"] = {
1292291,
},
["Green Rocket Mount [PH]"] = {
1292342,
},
["Bilgewater X-TREME Firework Rocket"] = {
1292344,
},
["Pink Rocket Mount [PH]"] = {
1292345,
},
["Sunflare Driftmoth"] = {
1292356,
},
["Ensemble: Slinger's Munitions"] = {
1292477,
},
["[DNT] Template - Studying"] = {
1292586,
},
["Spirit of Tok'jara"] = {
1292668,
},
["Anti-Venom Shell"] = {
1292846,
},
["Summon Spiritwing"] = {
1292852,
},
["Ula'tek's Sssacrificial Rain"] = {
1293322,
},
["Warbound Pack of Hero Dawncrests"] = {
1293136,
},
["Warbound Pack of Champion Dawncrests"] = {
1293139,
1309602,
},
["Warbound Pack of Veteran Dawncrests"] = {
1293143,
},
["Murk'atath"] = {
1293301,
},
["Knot of Writhing Serpents"] = {
1293304,
},
["Coiled Fangstone"] = {
1293311,
1295491,
},
["Empowering Venom"] = {
1293316,
},
["Tattered Amani War Banner"] = {
1293326,
1295725,
},
["Rabbit'ath"] = {
1293456,
},
["Ka'bubb"] = {
1293499,
},
["[DNT] Fused Vitality"] = {
1293502,
},
["[DNT] Spawn Event"] = {
1293570,
},
["Shaja's Cleansing Water"] = {
1293937,
},
["Sha Loot Box"] = {
1294060,
},
["Venom Ward"] = {
1294093,
},
["Nexus Whelpling"] = {
1294114,
},
["Chitterspine Skitterling"] = {
1294115,
},
["Emerald Proto-Whelp"] = {
1294125,
},
["Infected Squirrel"] = {
1294126,
},
["Rabbit"] = {
1294130,
},
["Rapana Whelk"] = {
1294131,
},
["Frostfur Rat"] = {
1294132,
},
["Tiny Twister"] = {
1294133,
},
["Arcane Eye"] = {
1294137,
},
["Emperor Crab"] = {
1294141,
},
["Kun-Lai Runt"] = {
1294162,
},
["Sobering Elixir"] = {
1294170,
},
["Spark of Tides"] = {
1294209,
},
["Mote of Omnial Inquiry"] = {
1294322,
},
["Chiral Marrowgraft"] = {
1294323,
},
["Pulse Seeker's Oculus"] = {
1294326,
},
["Ophidian Bone Whistle"] = {
1296883,
1306743,
},
["Spirit-Rending Poison"] = {
1297051,
1297145,
},
["Effigy of Ula'tek's Faithful"] = {
1294329,
},
["Toxiferous Transfusion"] = {
1294333,
},
["Collect Shrine of Akil'zon, Loa of Victory"] = {
1294349,
},
["Collect Amani Decorative Plinth"] = {
1294364,
},
["Collect Amani Road Marker"] = {
1294367,
},
["Collect Woven Forest Troll Rug"] = {
1294369,
},
["Collect Steamy Romance Tablet"] = {
1294371,
},
["Collect Amani Building Peg"] = {
1294373,
},
["Collect Forest Troll Fence"] = {
1294375,
},
["Collect Forest Troll Fencepost"] = {
1294378,
},
["Collect Witch Doctor's Punch Bowl"] = {
1294388,
},
["Collect Shrine of Nalorakk, Loa of War"] = {
1294396,
},
["Collect Shrine of Jan'alai, Loa of Fire"] = {
1294400,
},
["Collect Shrine of Halazzi, Loa of the Hunt"] = {
1294403,
},
["Voidmancer's Starcarver"] = {
1294648,
},
["Netherforged Nullframe"] = {
1294663,
},
["Collect Silvermoon Display Room room"] = {
1294698,
},
["Collect Silvermoon Small Study Room room"] = {
1294699,
},
["Collect Silvermoon Armory room"] = {
1294700,
},
["Collect Silvermoon Lofty Study Room room"] = {
1294701,
},
["Collect Stormwind Grand Hall room"] = {
1294702,
},
["Collect Stormwind Display Room room"] = {
1294704,
},
["Collect Stormwind Armory room"] = {
1294705,
},
["Collect Bel'ameth Meeting Room room"] = {
1294706,
},
["Collect Bel'ameth Theater Room room"] = {
1294707,
},
["Collect Bel'ameth Temple Room room"] = {
1294708,
},
["Collect Bel'ameth Nestled Bedroom room"] = {
1294709,
},
["Collect Orgrimmar Council Room room"] = {
1294712,
},
["Collect Orgrimmar Theater room"] = {
1294713,
},
["Collect Orgrimmar Stone Pit Room room"] = {
1294715,
},
["Collect Orgrimmar Display Room room"] = {
1294717,
},
["The King's Unyielding Wind"] = {
1294744,
1295275,
},
["Curse of the Wound"] = {
1294746,
1294747,
},
["Badlands Buzzard"] = {
1294767,
},
["[DNT] TEST - Quest Reward Treasure"] = {
1294879,
},
["Ruma's Infestation Eradicator"] = {
1294901,
},
["Wavecaller's Seastone"] = {
1295058,
},
["Collect Prized Orb of Azeroth"] = {
1295137,
},
["Collect Framed Horde Pride"] = {
1295142,
},
["Collect Framed Alliance Pride"] = {
1295145,
},
["Vile Vial of Volatile Venom"] = {
1295179,
},
["Collect Seaside Lounge Chair"] = {
1295210,
},
["Fang of Umbral Malignance"] = {
1295219,
},
["Ethereal Bandage"] = {
1295239,
},
["Frost-Injected Vapor"] = {
1295333,
},
["Void Hungerer's Vapor"] = {
1295336,
},
["Fungal Spore Vapor"] = {
1295335,
},
["Tether Sever Vapor"] = {
1295332,
},
["Collect Seaside Tiki Frondtree"] = {
1295280,
},
["Collect Seaside Waterfall Basin"] = {
1295282,
},
["Collect Seaside Depths Porthole"] = {
1295284,
},
["Mana Barrier Projector"] = {
1295337,
},
["Shockwave Amplifier"] = {
1295338,
},
["First Mate's Shellward"] = {
1295323,
1295328,
},
["Torrential Gorgerswarm"] = {
1295423,
},
["Gold Starfish"] = {
1295425,
},
["Mk XII Gear Drive"] = {
1295443,
},
["Resilient Felblood"] = {
1295445,
},
["Frosty Klaxid Stinger"] = {
1295447,
},
["Sludge Coating"] = {
1295513,
},
["Collect Seaside Charcoal Grill"] = {
1295514,
},
["Collect Seaside Tiki Market Stand"] = {
1295516,
},
["Collect Seaside Cushioned Chair"] = {
1295518,
},
["Collect Seaside Hanging Lantern"] = {
1295520,
},
["Collect Seaside Straw Umbrella"] = {
1295522,
},
["Collect Seaside Painted Surfboard"] = {
1295524,
},
["Collect Seaside Murloc Tiki Totem"] = {
1295526,
},
["Amani Cornucopia"] = {
1295534,
1296432,
},
["Vashnik's Sanguine Rancor"] = {
1295553,
},
["Sszorak's Ferocity"] = {
1295617,
1307356,
},
["Pearl of Jubilation"] = {
1295623,
},
["Idol of the Howling Nexus"] = {
1295643,
},
["Aqir Scuttler"] = {
1295644,
},
["Aqir Wingreaver"] = {
1295663,
},
["Preternatural Antivenom"] = {
1295775,
},
["Loa's Gathering"] = {
1295776,
1296433,
},
["Feast of Knowledge"] = {
1295777,
1296434,
},
["Venom-Spiced Cutlets"] = {
1295783,
},
["Vexhul's Everflowing Gland"] = {
1295832,
1295833,
},
["Collect Seaside Tiki Gazebo"] = {
1295867,
},
["Collect Seaside Fire Pit"] = {
1295878,
},
["Hex Lord's Dooming Idol"] = {
1295884,
},
["Hex Lord's Doom"] = {
1295885,
},
["Tokka's Multi-Ward"] = {
1295922,
1305149,
},
["Venom Elemental"] = {
1295938,
},
["Curse of the Aqir"] = {
1296034,
},
["Illusion: Venomcoil"] = {
1296158,
},
["Shadowbound Storybook"] = {
1296315,
},
["12.0.7 Showdowns - Naigtal - Mushroom - Unlock - Kill Credit - Naigtal Spore"] = {
1296397,
},
["Puffer Plate"] = {
1296418,
},
["Sweet-And-Sour Skewers"] = {
1296419,
},
["Ersatz Venom Splatter"] = {
1296429,
},
["Amani Forgemaster's Workbench"] = {
1296495,
},
["Amani Forgemaster's Decorative Spear"] = {
1296496,
},
["Amani Forgemaster's Rack"] = {
1296497,
},
["Keen Hex Mask"] = {
1296498,
},
["Furious Tiki Mask"] = {
1296499,
},
["Enchanted Voidwell Fish"] = {
1296500,
},
["Coiled Amani Hookshot"] = {
1296501,
},
["Proudmoore Ship-in-a-Bottle"] = {
1296502,
},
["Aetherlume Field Lamp"] = {
1296503,
},
["Ferocious Feline Trinket"] = {
1296504,
},
["\"Cursed Gaze of Ula'tek\" Mural"] = {
1296505,
},
["Chiseled Amani Tablet"] = {
1296506,
},
["Flat Snakeskin Canopy"] = {
1296509,
},
["Stretched Snakeskin Rack"] = {
1296510,
},
["Mounted Moby"] = {
1296511,
},
["Twilight's Blade Bedroll"] = {
1296512,
},
["Tortollan Slingsack"] = {
1296514,
},
["Collect Tune-O-Tron 6000"] = {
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
["Unbroken Rhythm"] = {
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
["Hunter Survival 12.1 Class Set 4pc"] = {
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
["Vicious Lightbloom Boar"] = {
1296670,
1296672,
},
["Autumnal Witchwick's Rider"] = {
1296724,
},
["Cerulean Deathwalker"] = {
1296731,
},
["Sharpened Lightwood Slasher"] = {
1296732,
},
["Amethyst Mechsuit"] = {
1296734,
},
["Blue-Chip Shreddertank"] = {
1296756,
},
["Profit-Green Shreddertank"] = {
1296758,
},
["High-Yield Shreddertank"] = {
1296759,
},
["Speculative Shreddertank"] = {
1296760,
},
["Polished Lightwood Channeler"] = {
1296874,
},
["Mossy Witchwick's Rider"] = {
1296985,
},
["Moonlit Witchwick's Rider"] = {
1296986,
},
["Scarlet Witchwick's Rider"] = {
1296987,
},
["Blushing Witchwick's Rider"] = {
1296988,
},
["Carmine Witchwick's Rider"] = {
1296989,
},
["Collect Soulcoiler Sconce"] = {
1297066,
},
["Collect Cauldron of Ula'tek"] = {
1297069,
},
["Corrosive Writhling"] = {
1297094,
},
["Volatile Venomfang"] = {
1297098,
},
["Venom Serpent - Purple"] = {
1297216,
},
["Caustic Venomfang"] = {
1297217,
},
["Crimson Venomfang"] = {
1297220,
},
["Venom Serpent - White"] = {
1297223,
},
["Auriferous Venomfang"] = {
1297224,
},
["Apophic Soul Crusher"] = {
1297404,
},
["Primeval Skyfriend"] = {
1297405,
},
["Hexflame Reaver"] = {
1297407,
},
["Preyhunter's Fury"] = {
1297408,
},
["Frosticus Maximus"] = {
1297417,
},
["Silento"] = {
1297418,
},
["Tortured Gorger"] = {
1297427,
},
["R0CKY"] = {
1297523,
1297585,
},
["DU5TY"] = {
1297638,
},
["G-00"] = {
1297647,
},
["Opalescent Amani Peridot"] = {
1297679,
},
["Piercing Amani Lapis"] = {
1297680,
},
["Roaring Amani Garnet"] = {
1297681,
},
["Preyhunter's Prismguard"] = {
1297702,
},
["Preyhunter's Riftbreaker"] = {
1297704,
},
["Miasmic Jewelbinder"] = {
1309820,
},
["Voracious Heart of Ula'tek"] = {
1297760,
1297761,
},
["Living Heartsbane Cauldron"] = {
1297808,
},
["Font of Venomous Rage"] = {
1297908,
1297911,
},
["Collect Zul'Aman Burning Pinecone"] = {
1298012,
},
["Collect Zul'Aman Swamp Palm Sprout"] = {
1298014,
},
["Collect Zul'Aman Creeping Pangoroot"] = {
1298016,
},
["Zatha'tek, Breath of Corruption"] = {
1298023,
},
["Collect Nourished Clutch of Brood Eggs"] = {
1298034,
},
["Collect Nourished Brood Egg Cluster"] = {
1298036,
},
["Collect Nourished Brood Eggs"] = {
1298038,
},
["Collect Dormant Clutch of Brood Eggs"] = {
1298040,
},
["Collect Dormant Brood Egg"] = {
1298042,
},
["Collect Dormant Brood Egg Cluster"] = {
1298048,
},
["Summon Delve-O-Bot 8002"] = {
1298054,
},
["Jan'thrazet, the Soul Fang"] = {
1298085,
},
["Corrosive Victory"] = {
1298433,
},
["Sun Festival's Painted Roc"] = {
1298439,
},
["Ensemble: Sun Festival's Flame Totems"] = {
1298441,
},
["Collect Sunstrider Omnium Simulacrum"] = {
1298527,
},
["Rare Drops"] = {
1298538,
1298540,
1298542,
},
["Raided Items"] = {
1298543,
},
["Dezi's Emetic"] = {
1298659,
},
["Corroded Soul Crusher"] = {
1298808,
},
["[DNT] Delete Item"] = {
1298918,
},
["Maskuerade"] = {
1298957,
},
["Preyhunter's Trophy Stand"] = {
1299034,
},
["Collect Pepe"] = {
1299046,
},
["Vibrant Venomfang"] = {
1299089,
},
["Collect Autumnal Westfall Barn Room"] = {
1299150,
},
["Collect Springtime Westfall Barn Room"] = {
1299151,
},
["Kill For Me!"] = {
1299193,
},
["Snek'zali"] = {
1299255,
},
["Collect Stormwind Kitchen room"] = {
1299265,
},
["Place Ball"] = {
1299336,
},
["Temporary Alliance Tabard"] = {
1299384,
},
["Temporary Horde Tabard"] = {
1299385,
},
["Collect Griftah's Torch of Rotation"] = {
1299420,
},
["Collect Lightveil's Transport Pad"] = {
1299424,
},
["Collect Luminant Soldier's War Banner"] = {
1299426,
},
["Collect Luminant Defender's Golden Barricade"] = {
1299429,
},
["Arsenal: Lightforged Armaments"] = {
1299505,
},
["Lightveil Hearth Beacon"] = {
1299513,
},
["Lightveil Recall Beacon"] = {
1299515,
1299516,
1299517,
},
["Lightveil Rune Reader"] = {
1299518,
},
["Technomancer's Scrying Matrix"] = {
1299519,
},
["Collect Grand Artificer's Lightforged Console"] = {
1299662,
},
["Collect De-Powered Lightforged Siegebreaker"] = {
1299665,
},
["Collect Amani Worship Candle"] = {
1299718,
},
["Collect Amani Ritual Candles"] = {
1299720,
},
["Illusion: Summer Sun Blossom"] = {
1299923,
},
["Topaz Skyfang"] = {
1299961,
},
["Violet-Backed Skyfang"] = {
1299963,
},
["Emerald Skyfang"] = {
1299965,
},
["Alcohol Free Alcohol"] = {
1300021,
},
["Collect Wide Maruukai Barricade"] = {
1300051,
},
["Scroll of Deep Breath"] = {
1300058,
},
["Scroll of the Sailfish"] = {
1300069,
},
["Collect Maruukai Barricade"] = {
1300266,
},
["Collect Tapered Maruukai Barricade"] = {
1300268,
},
["Collect Bakar's Favorite Ball"] = {
1300270,
},
["Collect Maruukai Wooden Table"] = {
1300272,
},
["Collect Maruukai Feast Table"] = {
1300274,
},
["Collect Maruukai Chef's Stove"] = {
1300277,
},
["Collect Bakar's Napping Rug"] = {
1300279,
},
["Collect Ornate Khanam's Rug"] = {
1300281,
},
["Collect Large Ornate Khanam's Rug"] = {
1300283,
},
["Collect Maruukai Storage Basket"] = {
1300285,
},
["Collect Open Maruukai Storage Basket"] = {
1300287,
},
["Collect Bakar's Snack"] = {
1300289,
},
["Collect Bakar's Dinner"] = {
1300291,
},
["Collect Pet Food and Water Tray"] = {
1300293,
},
["Scroll of the Salty Souvenir"] = {
1300536,
1300538,
1300540,
},
["The Writhing Brood"] = {
1300776,
},
["Venomous Coiler"] = {
1300777,
},
["Indigo Coiled Horror"] = {
1300778,
},
["Ruby Writhe"] = {
1300779,
},
["Ensemble: Garb of the Dawnfire Phoenix"] = {
1300978,
},
["Collect Perch of the Dawnfire Phoenix"] = {
1300983,
},
["Breath of Blight"] = {
1301070,
},
["Breath of Ruin"] = {
1301074,
},
["Ensemble: Vestments of Jan'alai's Chosen"] = {
1301099,
},
["Ensemble: Battlegear of Halazzi's Chosen"] = {
1301100,
},
["Ensemble: Chainmail of Akil'zon's Chosen"] = {
1301101,
},
["Ensemble: Warplate of Nalorakk's Chosen"] = {
1301102,
},
["Arsenal: Armaments of the Loa"] = {
1301243,
},
["Corrupted Swarmer"] = {
1301331,
},
["Aqir Razorwing"] = {
1301393,
},
["Idol of Ula'tek"] = {
1301489,
},
["Collect Cozy Bird Nest"] = {
1301617,
},
["Collect Silvermoon Dragonhawk Incubator"] = {
1301691,
},
["Collect Westfall Pet Cage"] = {
1301698,
},
["Collect Crossroads Pet Cage"] = {
1301700,
},
["Collect Crude Pet Cage"] = {
1301704,
},
["Collect Breanni's Menagerie Aquarium"] = {
1301723,
},
["Collect Cozy Lightbloom Lilypad"] = {
1301725,
},
["Collect Loyal Companion's Plinth"] = {
1301730,
},
["Umbral Ashes"] = {
1301775,
},
["Whoofle Bramblewing"] = {
1301817,
},
["Learn Book"] = {
1301850,
},
["Bewitching Familiar"] = {
1301935,
},
["Collect Wrapped Scaleskin Urn"] = {
1301939,
},
["Collect Cracked Vilescar Urn"] = {
1301942,
},
["Collect Charmed Blisterfang Urn"] = {
1301944,
},
["Collect Vilescar Weapon Rack"] = {
1302004,
},
["Archmage's Familiar"] = {
1302008,
},
["Catsramas"] = {
1302084,
},
["Cat'Thuzad"] = {
1302088,
},
["Mewkahen"] = {
1302094,
},
["Amewbisath"] = {
1302095,
},
["Collect Sealed Serpentine Reliquary"] = {
1302103,
},
["Hex Candle"] = {
1302216,
},
["Balm of Flies"] = {
1302221,
},
["Virulent Mucus"] = {
1302577,
},
["Accursed Poison"] = {
1302580,
},
["Miasma Geyser"] = {
1302600,
},
["Plague of Corrosion"] = {
1302602,
},
["Ula'tek Snakehead Lure"] = {
1302819,
1302820,
},
["Collect Traditional Tortollan Tent"] = {
1302899,
},
["Collect Aged Tortollan Scroll Case"] = {
1302901,
},
["Collect Blue Tortollan Signpost"] = {
1302903,
},
["Collect Yellowed Kelp Pile"] = {
1302905,
},
["Collect Rustic Fishing Rack"] = {
1302907,
},
["Collect Hanging Yellowed Kelp"] = {
1302909,
},
["Jaktu's Cursed Blade"] = {
1303056,
},
["Contract: Zul'jarra's Forces"] = {
1303144,
1303146,
1303151,
},
["Ancient Amani Mask"] = {
1303320,
},
["Collect Arathor Toy Sword"] = {
1303363,
},
["Collect Kobold's Hanging Kandles"] = {
1303370,
},
["Hearty Amani Cornucopia"] = {
1303407,
},
["Hearty Loa's Gathering"] = {
1303408,
},
["Hearty Feast of Knowledge"] = {
1303409,
},
["Shed Skin"] = {
1303586,
},
["Ensemble: Preyhunter's Polished Armor"] = {
1303606,
},
["Ensemble: Preyhunter's Rugged Armor"] = {
1303607,
},
["Ensemble: Preyhunter's Sleek Armor"] = {
1303608,
},
["Ensemble: Preyhunter's Refined Armor"] = {
1303609,
},
["Collect Sturdy Silvermoon Crate Lid"] = {
1303636,
},
["Collect Mysterious Sin'dorei Candlestick"] = {
1303639,
},
["Collect Gilded Silvermoon Compass"] = {
1303642,
},
["Collect Sturdy Silvermoon Crate"] = {
1303645,
},
["Collect Stonecarved Sin'dorei Jar"] = {
1303654,
},
["Collect Adorned Sin'dorei Satchel"] = {
1303657,
},
["Collect Blood Knight's Decorative Shield"] = {
1303660,
},
["Collect Hooked Net Trap"] = {
1303663,
},
["Three-Eyed Fish"] = {
1303722,
},
["Classic Clockwork Quacker"] = {
1304105,
},
["Aquatic Clockwork Quacker"] = {
1304106,
},
["Arsenal: Preyseeker's Lost Armaments"] = {
1304280,
},
["Collect Royal Attendant's Coffin"] = {
1304312,
},
["Arsenal: Preyhunter's Lost Armaments"] = {
1304394,
},
["Luring Blightfang"] = {
1304469,
},
["Soulcoil Remnant"] = {
1304581,
},
["Cerulean Pearl"] = {
1304657,
},
["Sinful Pearl"] = {
1304663,
},
["Amber Pearl"] = {
1304665,
},
["Cursebound Pearl"] = {
1304667,
},
["Blighted Pearl"] = {
1304670,
},
["Corrosive Reticule"] = {
1304693,
},
["Collect Preyhunter's Scaled Effigy"] = {
1304700,
},
["Collect Preyhunter's Fanged Effigy"] = {
1304706,
},
["Collect Preyhunter's Fanged Bust"] = {
1304708,
},
["Collect Preyhunter's Terror Effigy"] = {
1304711,
},
["Collect Preyhunter's Scaled Bust"] = {
1304713,
},
["Collect Preyhunter's Terror Bust"] = {
1304715,
},
["Eerie Bauble"] = {
1304752,
},
["Call Three-Eyed Fish"] = {
1304786,
},
["Pinnable Gold Star"] = {
1305146,
},
["R0CKY-To-Go"] = {
1305148,
},
["Coiled Blessing"] = {
1305166,
},
["Prof Gear Venom Bonus (DNT)"] = {
1305168,
},
["Pale Hexscale"] = {
1305199,
},
["Crested Ember Leafmimic"] = {
1305204,
},
["Crested Aqua Leafmimic"] = {
1305206,
},
["Crested Verdant Leafmimic"] = {
1305207,
},
["Crested Violet Leafmimic"] = {
1305209,
},
["Ensemble: Ravenholdt Assassin's Attire"] = {
1305221,
},
["Ensemble: Thornshadow Assassin's Attire"] = {
1305229,
},
["Ensemble: Bloodfang Assassin's Attire"] = {
1305231,
},
["Ensemble: Moonlit Assassin's Attire"] = {
1305232,
},
["Ensemble: Elite Venomous Gladiator's Death Knight Armor"] = {
1305235,
},
["Ensemble: Elite Venomous Gladiator's Demon Hunter Armor"] = {
1305236,
},
["Ensemble: Elite Venomous Gladiator's Druid Armor"] = {
1305237,
},
["Ensemble: Elite Venomous Gladiator's Evoker Armor"] = {
1305238,
},
["Ensemble: Elite Venomous Gladiator's Hunter Armor"] = {
1305239,
},
["Ensemble: Elite Venomous Gladiator's Mage Armor"] = {
1305240,
},
["Ensemble: Elite Venomous Gladiator's Monk Armor"] = {
1305241,
},
["Ensemble: Elite Venomous Gladiator's Paladin Armor"] = {
1305242,
},
["Ensemble: Elite Venomous Gladiator's Priest Armor"] = {
1305243,
},
["Ensemble: Elite Venomous Gladiator's Rogue Armor"] = {
1305244,
},
["Ensemble: Elite Venomous Gladiator's Shaman Armor"] = {
1305245,
},
["Ensemble: Elite Venomous Gladiator's Warlock Armor"] = {
1305246,
},
["Ensemble: Elite Venomous Gladiator's Warrior Armor"] = {
1305247,
},
["Arsenal: Elite Venomous Gladiator's Weapons"] = {
1305248,
},
["Ensemble: Venomous Skirmisher's Cloth Armor"] = {
1305249,
},
["Ensemble: Venomous Skirmisher's Leather Armor"] = {
1305250,
},
["Ensemble: Venomous Skirmisher's Mail Armor"] = {
1305251,
},
["Ensemble: Venomous Skirmisher's Plate Armor"] = {
1305252,
},
["Arsenal: Venomous Aspirant's Weapons"] = {
1305253,
},
["Ensemble: Venomous Gladiator's Death Knight Armor"] = {
1305254,
},
["Ensemble: Venomous Gladiator's Demon Hunter Armor"] = {
1305255,
},
["Ensemble: Venomous Gladiator's Druid Armor"] = {
1305256,
},
["Ensemble: Venomous Gladiator's Evoker Armor"] = {
1305257,
},
["Ensemble: Venomous Gladiator's Hunter Armor"] = {
1305258,
},
["Ensemble: Venomous Gladiator's Mage Armor"] = {
1305259,
},
["Ensemble: Venomous Gladiator's Monk Armor"] = {
1305260,
},
["Ensemble: Venomous Gladiator's Paladin Armor"] = {
1305261,
},
["Ensemble: Venomous Gladiator's Priest Armor"] = {
1305262,
},
["Ensemble: Venomous Gladiator's Rogue Armor"] = {
1305263,
},
["Ensemble: Venomous Gladiator's Shaman Armor"] = {
1305264,
},
["Ensemble: Venomous Gladiator's Warlock Armor"] = {
1305265,
},
["Ensemble: Venomous Gladiator's Warrior Armor"] = {
1305266,
},
["Arsenal: Venomous Gladiator's Weapons"] = {
1305267,
},
["Arsenal: Venomous Warmonger's Weapons"] = {
1305272,
},
["Skipper"] = {
1305392,
},
["Collect Twilight Brazier"] = {
1305401,
},
["Collect Stormstout Hanging Lantern"] = {
1305414,
},
["Collect Purified Dracthyr Stein"] = {
1305431,
},
["Collect Purified Goblin Cup"] = {
1305436,
},
["Giant Grrloc"] = {
1305612,
},
["Collection: Mogu Mask"] = {
1305708,
},
["Collection: Witch Mask"] = {
1305719,
},
["Collection: Tol'vir Mask"] = {
1305740,
},
["Collection: Abomination Mask"] = {
1305743,
},
["Collection: Sha Mask"] = {
1305746,
},
["Collection: Treant Mask"] = {
1305747,
},
["Ensemble: Pyrewalker's Panoply"] = {
1305755,
},
["Ensemble: Miststalker's Harness"] = {
1305756,
},
["Ensemble: Galerider's Battlegear"] = {
1305757,
},
["Ensemble: Pledgebearer's Warplate"] = {
1305758,
},
["Arsenal: Amani Weaponry"] = {
1305759,
},
["Ward of the Uncoiled"] = {
1305830,
1305837,
1305838,
},
["Collect Hatchery of Hissing Eggs"] = {
1305879,
},
["Forgotten Memento"] = {
1305951,
},
["Ensemble: Wintry Witchwick Ensemble"] = {
1305953,
},
["Ensemble: Mossy Witchwick Ensemble"] = {
1306002,
},
["Collect Symbol of Halazzi, Loa of the Hunt"] = {
1306005,
},
["Ensemble: Moonlit Witchwick Ensemble"] = {
1306009,
},
["Ensemble: Scarlet Witchwick Ensemble"] = {
1306013,
},
["Ensemble: Autumnal Witchwick Ensemble"] = {
1306025,
},
["Collect Clumped Asteroidea"] = {
1306027,
},
["Collect Soulcoiler's Ritual Candle"] = {
1306029,
},
["Collect Lost Explorers' Mailbox"] = {
1306032,
},
["Collect Venom-Fanged Font"] = {
1306036,
},
["Collect The Venomous Abyss Aureate Trophy"] = {
1306039,
},
["Collect The Venomous Abyss Argent Trophy"] = {
1306041,
},
["Collect The Venomous Abyss Gleaming Trophy"] = {
1306043,
},
["Collect Pillar of the Coiled Isle"] = {
1306045,
},
["Ensemble: Blushing Witchwick Ensemble"] = {
1306050,
},
["Slitherfang"] = {
1306197,
},
["Collect Pillar of the Fanged Altar"] = {
1306276,
},
["Ensemble: Venom-Cursed Dragonhawk's Raiment"] = {
1306321,
},
["Ensemble: Venom-Cursed Lynx's Garb"] = {
1306354,
},
["Ensemble: Venom-Cursed Eagle's Scales"] = {
1306355,
},
["Ensemble: Venom-Cursed Bear's Guard"] = {
1306358,
},
["Collect Lost Tortollan Scroll"] = {
1306457,
},
["Collect Zul'Aman Pine Tree"] = {
1306493,
},
["Collect Amani Forgemaster's Rack"] = {
1306559,
},
["Collect Coiled Amani Hookshot"] = {
1306566,
},
["Collect Aetherlume Field Lamp"] = {
1306570,
},
["Collect Piercing Amani Lapis"] = {
1306574,
},
["Collect Inscribed Amani Mural"] = {
1306505,
},
["Collect Chiseled Amani Tablet"] = {
1306506,
1309662,
},
["Collect Roaring Amani Garnet"] = {
1306507,
1309668,
},
["Collect Stretched Snakeskin Rack"] = {
1306587,
},
["Collect Mounted Moby"] = {
1306589,
},
["Collect Rolled Bed Linens"] = {
1306511,
},
["Collect Tortollan Slingsack"] = {
1306595,
},
["Collect Amani Forgemaster's Decorative Spear"] = {
1306554,
},
["Collect Ersatz Venom Splatter"] = {
1306557,
},
["Collect Keen Hex Mask"] = {
1306561,
},
["Collect Enchanted Voidwell Fish"] = {
1306564,
},
["Collect Proudmoore Ship-in-a-Bottle"] = {
1306568,
},
["Collect Twilight's Blade Bedroll"] = {
1306591,
},
["Collect Opalescent Amani Peridot"] = {
1306598,
},
["Arsenal: Venom-Cursed Arms"] = {
1306601,
},
["Ula'took"] = {
1306694,
},
["Tortollan Traveler's Tincture"] = {
1306702,
},
["Tortollan Traveler's Chest"] = {
1306703,
},
["Compact Cookfire"] = {
1306704,
},
["Half-Shell Hot Pot"] = {
1306705,
},
["Ancient Memories of the Sea"] = {
1306706,
},
["Sea Glass Bauble"] = {
1306707,
},
["Sea Glass Lamp Post"] = {
1306708,
},
["Empty Tortollan Display Rack"] = {
1306709,
},
["Apothecary's Tortollan Display Rack"] = {
1306710,
},
["Mason's Tortollan Display Rack"] = {
1306711,
},
["Collector's Tortollan Display Rack"] = {
1306712,
},
["Sealeather Sack"] = {
1306713,
},
["Sealeather Satchel"] = {
1306714,
},
["Tortollan Tarp Tent"] = {
1306715,
},
["Combine Hex Troll Mask Fragments"] = {
1306733,
},
["Collect \"Summoning of Ula'tek\" Mural"] = {
1306738,
},
["Collect K'areshi Tea Cup"] = {
1306767,
},
["Collect Draenei Rock Goblet"] = {
1306771,
},
["Collect \"Rage of the Shackled\" Mural"] = {
1306832,
},
["Collect \"The Hunger Awakens\" Mural"] = {
1306839,
},
["Potion of Venomous Return"] = {
1307435,
},
["Establish Silvermoon Camp"] = {
1306929,
},
["Remember Silvermoon's Past"] = {
1306938,
},
["Venomous Champion's Illustrious Banner"] = {
1306978,
},
["Collect Soulcoiler Skull"] = {
1307311,
},
["Collect Soulcoiler Jaw"] = {
1307313,
},
["Collect Altar of Corrosion"] = {
1307326,
},
["Ki'clak"] = {
1307328,
},
["Insidious Venomstone"] = {
1307442,
},
["Feathered Bell"] = {
1307581,
1307582,
},
["Collect Aqir Hunter's Trophy"] = {
1307620,
},
["Latent Purifier"] = {
1307640,
1307641,
},
["Sharp Axe Holster"] = {
1307781,
},
["Zesty"] = {
1307843,
},
["Collect Small Wooden Floor Tile"] = {
1307851,
},
["Collect Large Wooden Floor Tile"] = {
1307853,
},
["Collect Small Triangular Wooden Tile"] = {
1307855,
},
["Collect Large Triangular Wooden Tile"] = {
1307857,
},
["Collect Tall Round Wooden Column"] = {
1307859,
},
["Collect Short Round Wooden Column"] = {
1307861,
},
["Collect Short Square Wooden Column"] = {
1307863,
},
["Collect Tall Square Wooden Column"] = {
1307865,
},
["Collect Small Wooden Wall Tile"] = {
1307867,
},
["Collect Large Wooden Wall Tile"] = {
1307869,
},
["Collect Wide Wooden Staircase"] = {
1307871,
},
["Collect Spiral Wooden Stairs"] = {
1307873,
},
["Poison Dart Frog"] = {
1307875,
},
["Warrens Candlecooker"] = {
1307900,
},
["Kobold Dig-Thing"] = {
1307901,
},
["Cauldron Concoction"] = {
1307902,
},
["Kobold Sit-Thing"] = {
1307903,
},
["Highlighting High Light"] = {
1307904,
},
["Small Warrens Candle"] = {
1307905,
},
["Venomcursed Critical Strike"] = {
1307906,
},
["Medium Warrens Candle"] = {
1307907,
},
["Large Warrens Candle"] = {
1307908,
},
["Large Threedium Warrens Candle"] = {
1307909,
},
["Candle Cage"] = {
1307911,
},
["Hot Kobold Treasure"] = {
1307912,
},
["Bold Kobold Kabin"] = {
1307913,
},
["Cozy Kobold Crate"] = {
1307914,
},
["Longwick Rope"] = {
1307917,
},
["Droopy Longwick Rope"] = {
1307918,
},
["Hanging Longwick Rope"] = {
1307920,
},
["Venomcursed Mastery"] = {
1307923,
},
["Book of Storytime"] = {
1307925,
},
["Venomcursed Haste"] = {
1307928,
},
["Collect Tortollan Tarp Tent"] = {
1307947,
},
["Collect Tortollan Scholar Satchel"] = {
1307950,
},
["Collect Sealeather Sack"] = {
1307953,
},
["Collect Collector's Tortollan Display Rack"] = {
1307955,
},
["Collect Mason's Tortollan Display Rack"] = {
1307957,
},
["Collect Apothecary's Tortollan Display Rack"] = {
1307960,
},
["Collect Empty Tortollan Display Rack"] = {
1307963,
},
["Collect Sea Glass Lamp Post"] = {
1307965,
},
["Collect Sea Glass Bauble"] = {
1307968,
},
["Collect Ancient Memories of the Sea"] = {
1307970,
},
["Collect Half-Shell Hot Pot"] = {
1307972,
},
["Collect Compact Cookfire"] = {
1307974,
},
["Collect Tortollan Traveler's Chest"] = {
1307976,
},
["Collect Tortollan Traveler's Tincture"] = {
1307978,
},
["Collect Warrens Candlecooker"] = {
1307980,
},
["Collect Kobold Dig-Thing"] = {
1307982,
},
["Collect Kobold Sit-Thing"] = {
1307984,
},
["Collect Highlighting High Light"] = {
1307986,
},
["Collect Small Warrens Candle"] = {
1307988,
},
["Collect Medium Warrens Candle"] = {
1307990,
},
["Collect Large Warrens Candle"] = {
1307992,
},
["Collect Large Threedium Warrens Candle"] = {
1307994,
},
["Collect Candle Cage"] = {
1307996,
},
["Collect Hot Kobold Treasure"] = {
1307998,
},
["Collect Bold Kobold Kabin"] = {
1308000,
},
["Collect Cozy Kobold Crate"] = {
1308002,
},
["Collect Longwick Rope"] = {
1308004,
},
["Collect Droopy Longwick Rope"] = {
1308006,
},
["Collect Hanging Longwick Rope"] = {
1308008,
},
["Collect Brewfest Crate"] = {
1308292,
},
["Collect Traditional Brewfest Banner"] = {
1308294,
},
["Collect Brewfest Fence"] = {
1308296,
},
["Collect Brewfest Fencepost"] = {
1308298,
},
["Collect Hanging Brewfest Wreath"] = {
1308300,
},
["Shadow Shard Sliver"] = {
1308559,
},
["Potion of Liquid Undeath"] = {
1308593,
},
["Cursed Badge of the Soulcoilers"] = {
1308693,
},
["Spirit Sprouts"] = {
1308717,
},
["Afterlife Ale"] = {
1308734,
},
["Unnerving Bait"] = {
1308829,
},
["Delver's Corroded Pouch of Undercoin"] = {
1308957,
},
["Collect Color-Curious Candle"] = {
1309097,
},
["Venomous Jeweler's Setting"] = {
1309139,
},
["Lil' Mon"] = {
1309175,
},
["Skull Giggling"] = {
1309188,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_Book_Troll_03.M2"] = {
1309301,
},
["Wintry Witchwick's Rider"] = {
1309340,
},
["Lightbearer's Shield Fragment"] = {
1309434,
1309441,
},
["Collect Framed Moonbrook Quilt"] = {
1309460,
},
["Collect Jansen Farm Floral Basket"] = {
1309464,
},
["Collect Sentinel Hill Rocking Chair"] = {
1309466,
},
["Collect Demont Orchard Juicer"] = {
1309469,
},
["Collect Westfall Harvest Lamp"] = {
1309473,
},
["Collect Maxwell Stables Saddle"] = {
1309475,
},
["Collect Torquewrench Tractor"] = {
1309477,
},
["Collect Saldean Autumnal Woven Rug"] = {
1309479,
},
["Collect Furlbrow Farm Pumpkin Trio"] = {
1309481,
},
["Collect Molsen Farm Corn Row"] = {
1309484,
},
["Collect Old Moonbrook Creeping Ivy"] = {
1309486,
},
["Collect Westfall Farmer's Shed"] = {
1309489,
},
["Collect Sentinel Hill Picnic Table"] = {
1309492,
},
["Collect Old Moonbrook Daylight Window"] = {
1309494,
},
["Warbound Pack of Hero Mistcrests"] = {
1309600,
},
["Warbound Pack of Veteran Mistcrests"] = {
1309609,
},
["Collect \"Cursed Gaze of Ula'tek\" Mural"] = {
1309657,
},
["Collect Venomous Defender's Barricade"] = {
1309683,
},
["Light's Justice"] = {
1309762,
},
["Blessed Victory"] = {
1309827,
},
["Trail of Halazzi"] = {
1309828,
},
["Nalorakk's Strength Charm"] = {
1309830,
},
["Feathers of Akil'zon"] = {
1309831,
},
["Rite of Jan'alai's Flame"] = {
1309844,
},
["Sigil of the Impending Eclipse"] = {
1309868,
},
["Collect Beguiling Memories of the Sea"] = {
1309929,
},
["Collect Protected Tortollan Scroll Case"] = {
1309942,
},
["Collect Seeker's First Draft"] = {
1309948,
},
["Eerie Lure"] = {
1310061,
},
["Call the Swarm"] = {
1310082,
},
["Ensemble: Witch Hunter's Shadow Attire"] = {
1310182,
},
["Ensemble: Witch Hunter's Forest Attire"] = {
1310187,
},
["Ensemble: Witch Hunter's Bloodied Attire"] = {
1310188,
},
["Ensemble: Witch Hunter's Ivory Attire"] = {
1310192,
},
["Collect BlizzCon Doormat"] = {
1310204,
},
["Hiveborne Hearthstone"] = {
1310234,
},
["Luminescent Phoenixblade"] = {
1310252,
},
["Ensemble: Executive Chef's Uniform"] = {
1310399,
},
["Collect Kith'ix's Seal"] = {
1310400,
},
["Twisted Horror's Tendril"] = {
1310404,
1310446,
},
["Ensemble: Sous Chef's Uniform"] = {
1310405,
},
["Ensemble: Grill Chef's Uniform"] = {
1310406,
},
["Ensemble: Pastry Chef's Uniform"] = {
1310409,
},
["Ensemble: Sauce Chef's Uniform"] = {
1310410,
},
["Ensemble: Head Chef's Uniform"] = {
1310411,
},
["Conqueror's Venomous Varnish"] = {
1310575,
},
["Conqueror's Venomous Lacquer"] = {
1310578,
},
["Arsenal: Scout Team Seven Weapons"] = {
1310620,
},
["Wood-Cursed Hearthstone"] = {
1310840,
},
["Collect Zhevraskin Rug"] = {
1310965,
},
["Collect Ancient Uldaman Tome"] = {
1311069,
},
["Collect Broken Uldaman Statue"] = {
1311071,
},
["Ensemble: Storyteller's Black Headgear"] = {
1311548,
},
["Ensemble: Storyteller's Dark Headgear"] = {
1311549,
},
["Ensemble: Storyteller's Green Headgear"] = {
1311550,
},
["Ensemble: Storyteller's Crimson Headgear"] = {
1311552,
},
["Ensemble: Storyteller's Blue Headgear"] = {
1311553,
},
["Ensemble: Storyteller's Brown Headgear"] = {
1311554,
},
["Ensemble: Storyteller's White Headgear"] = {
1311555,
},
["Collect a Bunch of Rooms"] = {
1311707,
},
["Collect Venomous Thread"] = {
1311824,
},
["Collect Venomous Globule"] = {
1311828,
},
["Collect Pungent Atal'Utek Shroom"] = {
1311831,
},
["Collect Atal'Utek Ivy"] = {
1311833,
},
["Collect Ominous Ritual Wall Scroll"] = {
1311878,
},
["Shadeweaver's Hearthstone"] = {
1311934,
},
["Collect Corrosive Cache"] = {
1311944,
},
["Collect Tale of the First Warchief"] = {
1311970,
},
["Collect Anima-Infused Dreamcatcher"] = {
1312186,
},
["Collect Shielded Lightforged Pylon"] = {
1312254,
},
["Collect Decorative Lightforged Holo-Screen"] = {
1312748,
},
["Collect Simple Hallow's End Candle"] = {
1312906,
},
["Collect Enchanted Hallow's End Candle"] = {
1312941,
},
["Collect Heartsbane Candle"] = {
1312944,
},
["Collect Spooky Scarecrow"] = {
1312952,
},
["Collect Candlelit Smiling Jack-o'-Lantern"] = {
1312960,
},
["Collect Unlit Smiling Jack-o'-Lantern"] = {
1312978,
},
["Collect Buckled Witch Hat"] = {
1312990,
},
["Collect Eternally Powered Glowskull"] = {
1313001,
},
["Collect Heartsbane Ritual Markings"] = {
1313004,
},
["Collect Ominous Heartsbane Banner"] = {
1313006,
},
["Collect Elaborate Heartsbane Doom Catcher"] = {
1313008,
},
["Collect Heartsbane Doom Catcher"] = {
1313011,
},
["Collect Hanging Lightforged Standard"] = {
1313036,
},
["Collect Lightforged Holo-Tower"] = {
1313038,
},
["Collect Lightforged Holo-Barricade"] = {
1313040,
},
["Collect Lightforged Holo-Parapet"] = {
1313042,
},
["Collect Lightforged Holo-Shield"] = {
1313045,
},
["Collect Gilded Stonework Altar"] = {
1313048,
},
["Collect Gleaming Lightforge"] = {
1313050,
},
["Collect Hanging Argunite Lamp"] = {
1313052,
},
["Collect Argunite Sconce"] = {
1313054,
},
["Collect Standing Argunite Lamp"] = {
1313056,
},
["Collect Eredath Artisan's Workbench"] = {
1313058,
},
["Collect Argunite Crystal Storage"] = {
1313060,
},
["Collect Raw Argunite Supply"] = {
1313062,
},
["Collect Carved Argunite Supply"] = {
1313064,
},
["Collect Shimmering Lightforged Canister"] = {
1313066,
},
["Collect Gleaming Lightforged Grindstone"] = {
1313068,
},
["Collect Lightforged Recall Beacon"] = {
1313070,
},
["Collect Lightforged Control Console"] = {
1313073,
},
["Collect Replica Crown of the Triumvirate"] = {
1313075,
},
["Collect Golden Argunite Crystal"] = {
1313077,
},
["Collect Celadon Argunite Crystal"] = {
1313079,
},
["Collect Amethyst Argunite Crystal"] = {
1313081,
},
["Collect Reinforced Empyrium Tile"] = {
1313083,
},
["Collect Decorative Lightweave Bolt"] = {
1313085,
},
["Collect Solar Mana-Ring"] = {
1313087,
},
["Collect Ceremonial Lightforged Standard"] = {
1313089,
},
["Collect Eredath Worktable"] = {
1313091,
},
["Collect Spidery Witch Hat"] = {
1313159,
},
["Collect Apple Bobbing Bucket"] = {
1313172,
},
["Collect Candlelit Shrieking Jack-o'-Lantern"] = {
1313175,
},
["Collect Candlelit Ogre Jack-o'-Lantern"] = {
1313177,
},
["Collect Filled Candy Bucket"] = {
1313179,
},
["Collect Unlit Shrieking Jack-o'-Lantern"] = {
1313181,
},
["Collect Unlit Ogre Jack-o'-Lantern"] = {
1313184,
},
["Collect Elaborate Heartsbane Ritual Markings"] = {
1313186,
},
["Collect Ominous Heartsbane Shrine"] = {
1313188,
},
["Collect Heartsbane Stone Circle"] = {
1313190,
},
["Collect Heartsbane Banner"] = {
1313192,
},
["Collect Looming Heartsbane Effigy"] = {
1313216,
},
["Stone-Carved Crusher"] = {
1313280,
},
["Autumn Dream Jumper"] = {
1313284,
},
["Shadowpaw Wood Watcher"] = {
1313363,
},
["Collect Scarecrow Pepe"] = {
1313383,
},
["Collect Horrific Head of the Horseman"] = {
1313385,
},
["Ensemble: Drustvar Smuggler's Attire"] = {
1313434,
},
["Ensemble: Seabound Smuggler's Attire"] = {
1313435,
},
["Ensemble: Dockside Smuggler's Attire"] = {
1313436,
},
["Ensemble: Village Patrolman's Regalia"] = {
1313437,
},
["Handful of Treats"] = {
1313454,
},
["Collect Fae Animashroom"] = {
1313595,
},
["Ensemble: Outfitter's Autumn Vest"] = {
1313607,
},
["Ensemble: Outfitter's Formal Attire"] = {
1313608,
},
["Ensemble: Outfitter's Navy Vest"] = {
1313609,
},
["Ensemble: Outfitter's Oak Vest"] = {
1313610,
},
["Ensemble: Outfitter's Blush-Grey Vest"] = {
1313611,
},
["Ensemble: Outfitter's Wine-Charred Vest"] = {
1313612,
},
["Collect Autumnal Westfall Barn Facade"] = {
1313651,
},
["Collect Springtime Westfall Barn Facade"] = {
1313655,
},
["Collect Old Moonbrook Nighttime Window"] = {
1313663,
},
["Sporebearer Fungal Strider"] = {
1313788,
},
["J'imothy"] = {
1313813,
},
["Akil'zon's Swiftness"] = {
1313862,
},
["Nalorakk's Ferocity"] = {
1313875,
},
["Slayer's Faithful Tracker"] = {
1314164,
},
["Hot Motocross Bunmover 4000"] = {
1314165,
},
["Hot Motocross Bunmover 4200"] = {
1314166,
},
["Hot Motocross Bunmover 4400"] = {
1314168,
},
["Hot Motocross Bunmover 4600"] = {
1314169,
},
["Inquisitor's Messenger"] = {
1314175,
},
["Ashen Dreadglider"] = {
1314189,
},
["Collect Nathrian Reaching Briar"] = {
1314217,
},
["Collect Nathrian Forked Briar"] = {
1314219,
},
["Collect Large Nathrian Briar Root"] = {
1314221,
},
["Collect Small Nathrian Briar Root"] = {
1314223,
},
["Collect Nathrian Leafy Briar"] = {
1314225,
},
["Collect Nathrian Thicket Hedge"] = {
1314227,
},
["Collect Lonely Banewood Pine"] = {
1314229,
},
["Collect Spherical Nathrian Topiary"] = {
1314231,
},
["Collect Nathrian Sinstain Oak"] = {
1314233,
},
["Collect Nathrian Sinstain Bush"] = {
1314235,
},
["Collect Brightburned Nathrian Clawbush"] = {
1314237,
},
["Collect Brightburned Nathrian Root"] = {
1314239,
},
["Collect Nathrian Sinstain Ivy Cluster"] = {
1314241,
},
["Collect Endmire Sinsticker Bush"] = {
1314243,
},
["Collect Endmire Anima Blossom"] = {
1314245,
},
["Collect Nathrian Fungal Rotcap"] = {
1314247,
},
["Collect Pale Nathrian Rose"] = {
1314249,
},
["Collect Large Nathrian Bladebush"] = {
1314251,
},
["Collect Nathrian Rubyroot Growth"] = {
1314253,
},
["Collect Fae Anima Wall Lantern"] = {
1314361,
},
["Halazzi's Shroud"] = {
1314367,
},
["Falco Strikes"] = {
1314402,
},
["Collect Small Shadowmoon Shadebrush"] = {
1314477,
},
["Collect Overgrown Valuun Shrub"] = {
1314479,
},
["Collect Verdant Mire Scale-Leaf"] = {
1314481,
},
["Collect Mature Star Lily"] = {
1314483,
},
["Collect Embaari Beech Tree"] = {
1314485,
},
["Collect Pale Shadowmoon Willow"] = {
1314487,
},
["Collect Huddled Nightmarsh Blossom"] = {
1314490,
},
["Collect Curved Karabor Hedge"] = {
1314492,
},
["Collect Elaborate Karabor Hedge"] = {
1314494,
},
["Collect Karabor Hedge"] = {
1314496,
},
["Collect Shadow Lily Bloom"] = {
1314498,
},
["Collect Gloomshade Glowpod"] = {
1314500,
},
["Collect Karabor Beech Tree"] = {
1314502,
},
["Collect Verdant Shadowmoon Willow"] = {
1314504,
},
["Collect Lunarfall Beech Tree"] = {
1314506,
},
["Collect Anima-Powered Anvil"] = {
1314605,
},
["Collect Restored Night Fae Sigil"] = {
1314607,
},
["Collect Fae Lantern Blossom"] = {
1314610,
},
["Collect Celestial Grovebush"] = {
1314612,
},
["Collect Vulpera War Banner"] = {
1314614,
},
["Collect Blooming Celestial Dreamleaf"] = {
1314616,
},
["Collect Fae Moonbough Table"] = {
1314618,
},
["Collect Small Shimmering Moonvine"] = {
1314620,
},
["Collect Wooden Vulpera Caravan"] = {
1314622,
},
["Collect Damaged Nomad's Makeshift Barricade"] = {
1314624,
},
["Collect Wildgrove Leaf Pile"] = {
1314626,
},
["Collect Fae Moonbough Cocoon"] = {
1314628,
},
["Collect Lush Wildgrove Fern"] = {
1314630,
},
["Collect Nomad's Warped Water Gourd"] = {
1314632,
},
["Collect Nomad's Steel Lantern"] = {
1314634,
},
["Collect Nomad's Campfire Grill"] = {
1314636,
},
["Collect Nomad's Serving Sundries"] = {
1314638,
},
["Collect Long Red Vulpera Cushion"] = {
1314640,
},
["Collect Vulpera Postbox"] = {
1314642,
},
["Collect Nomad's Round Cushion"] = {
1314644,
},
["Collect Fae Moonbough Scroll"] = {
1314646,
},
["Collect Nomad's Steel Forge"] = {
1314648,
},
["Collect Fortified Nomad's Makeshift Barricade"] = {
1314650,
},
["Collect Nomad's Mortar and Pestle"] = {
1314652,
},
["Collect Nomad's Covered Serving Bowl"] = {
1314654,
},
["Collect Nomad's Serving Bowl"] = {
1314656,
},
["Collect Nomad's Stone Pitcher"] = {
1314658,
},
["Collect Nomad's Bowl Set"] = {
1314660,
},
["Collect Reinforced Nomad's Makeshift Barricade"] = {
1314662,
},
["Collect Vacant Buzzard Roost"] = {
1314664,
},
["Collect Closed Vulpera Scroll"] = {
1314666,
},
["Collect Nomad's Wooden Lamppost"] = {
1314668,
},
["Collect Nomad's Worn Water Gourd"] = {
1314670,
},
["Collect Nomad's Water Gourd"] = {
1314672,
},
["Collect Nomad's Wooden Table"] = {
1314674,
},
["Collect Nomad's Stone Urn"] = {
1314676,
},
["Collect Nomad's Refreshment Set"] = {
1314678,
},
["Collect Blue Vulpera Cushion"] = {
1314680,
},
["Collect Black Vulpera Cushion"] = {
1314682,
},
["Collect Starseed Sapling"] = {
1314684,
},
["Collect Dormant Wildseed"] = {
1314686,
},
["Collect Ornate Vulpera Caravan"] = {
1314688,
},
["Collect Hanging Wildseed"] = {
1314690,
},
["Ensemble: Rexxar's Fabled Attire"] = {
1314712,
},
["Loa-Blessed Wayfarer"] = {
1314715,
},
["Collect Caravan Smith's Anvil"] = {
1314719,
},
["Collect Fae Moonbough Gate"] = {
1314725,
},
["Collect Leaning Wildgrove Tree"] = {
1314730,
},
["Collect Hanging Wildgrove Ivy"] = {
1314732,
},
["Collect Lush Celestial Moonbough"] = {
1314734,
},
["Collect Leaning Celestial Orchid"] = {
1314736,
},
["Collect Fae Animashroom Circle"] = {
1314738,
},
["Loa Armament"] = {
1314756,
},
["Collect Tome of the Sea"] = {
1314786,
},
["Collect Origin of the Silver Hand"] = {
1314796,
},
["Collect A Brief History of the Titans"] = {
1314801,
},
["Ensemble: Wood Haunter's Guise of the Wight"] = {
1314836,
},
["Ensemble: Ice-Walker's Guise of the Wight"] = {
1314839,
},
["Ensemble: Embered Guise of the Wight"] = {
1314840,
},
["Ensemble: Frost Revenant's Guise of the Wight"] = {
1314841,
},
["Hex-Cursed Manifestation"] = {
1315041,
},
["Ursine's Ironhide"] = {
1315082,
},
["Eye of the Lynx"] = {
1315084,
},
["Collect Nagrand Clover Cluster"] = {
1315126,
},
["Collect Nagrand Wild Wheat"] = {
1315128,
},
["Collect Young Sentinel Tree"] = {
1315131,
},
["Collect Highmaul Sentinel Tree"] = {
1315133,
},
["Collect Wandering Sentinel Tree"] = {
1315135,
},
["Collect Mature Spiritwood Oak"] = {
1315137,
},
["Collect Spiritwood Oak Stump"] = {
1315139,
},
["Collect Sentinel Tree Root"] = {
1315141,
},
["Collect Stonecrag Sentinel Tree"] = {
1315143,
},
["Collect Kalandrios Lily"] = {
1315145,
},
["Collect Aborius Pod Plant"] = {
1315147,
},
["Collect Gordawg Mossy Rock"] = {
1315149,
},
["Collect Nagrand Heart Ivy"] = {
1315151,
},
["Collect Skysong Sentinel Tree"] = {
1315153,
},
["Collect Incineratus Grass Patch"] = {
1315155,
},
["Libram of the Matriarch"] = {
1315208,
},
["Matriarch's Wings"] = {
1315209,
},
["Collect Everbloom Forest Floor"] = {
1315337,
},
["Zyg'ee"] = {
1315373,
},
["Apple Bobbing Bucket"] = {
1315433,
},
["Spidery Witch Hat"] = {
1315440,
},
["Collect Mysterious Imported Piranha"] = {
1315492,
},
["Collect \"Pride of Stormwind\" Statue"] = {
1315529,
},
["Collect Beloved Murloc Plushie"] = {
1315668,
},
["Collect Beloved Ottuk Plushie"] = {
1315670,
},
["Collect Beloved Ottuuuuuuk Plushie"] = {
1315672,
},
["Collect Lillistrasza's Lucky Duck Plushie"] = {
1315674,
},
["Collect Beloved Plush Doll"] = {
1315676,
},
["Lillistrasza's Lucky Duck Plushie"] = {
1315691,
},
["Beloved Ottuk Plushie"] = {
1315719,
},
["Beloved Ottuuuuuuk Plushie"] = {
1315728,
},
["Beloved Murloc Plushie"] = {
1315766,
},
["Collect \"Gnoma Lisa\" Painting"] = {
1315776,
},
["Collect Amani Open Fire Grill"] = {
1315975,
},
["Collect Amani Hex Candle"] = {
1315977,
},
["Collect Ancient Amani Mural"] = {
1315979,
},
["Collect Corroded Amani Sconce"] = {
1315982,
},
["Collect Tusked Amani Canoe"] = {
1315984,
},
["Collect Boralus Swill Bottle"] = {
1316040,
},
["Rexxar's Companion Transformation"] = {
1316093,
},
["Valdrakken Resupply Coin"] = {
1316100,
},
["Collect Kyrian Waymarker Plaque"] = {
1316161,
},
["Collect Arching Crimson Ivy"] = {
1316163,
},
["Collect Twisted Crimson Root"] = {
1316165,
},
["Collect Drustvar Glowcap Cluster"] = {
1316167,
},
["Collect Short Crimson Oak Stump"] = {
1316169,
},
["Collect Withered Barrow-weed"] = {
1316171,
},
["Collect Drustvar Shelfcap"] = {
1316173,
},
["Collect Snowbound Highroad Pine"] = {
1316175,
},
["Collect Lush Drustvar Witchfern"] = {
1316177,
},
["Collect Withered Crimson Oak"] = {
1316179,
},
["Collect Tall Crimson Oak"] = {
1316181,
},
["Collect Scarlet Drustvar Oak"] = {
1316183,
},
["Collect Scarlet Drustvar Thornwood"] = {
1316185,
},
["Collect Short Drustvar Oak Stump"] = {
1316187,
},
["Collect Drustvar Leaf Patch"] = {
1316189,
},
["Collect Drustvar Leaf Clump"] = {
1316191,
},
["Collect Open Bonewood Barrel"] = {
1316193,
},
["Collect Ossified Maldraxxi Spike"] = {
1316195,
},
["Collect Highback Bonewood Chair"] = {
1316197,
},
["Collect Maldraxxi Anima Crystal"] = {
1316199,
},
["Collect Maldraxxi Shielding Lattice"] = {
1316201,
},
["Collect Maldraxxi Horned Beast Skull"] = {
1316203,
},
["Collect Levitating Lich Library"] = {
1316205,
},
["Collect Suspended Lich Scroll"] = {
1316207,
},
["Collect Lush Elysian Lotus"] = {
1316209,
},
["Collect Elysian Heart-Lotus"] = {
1316211,
},
["Collect Verdant Elysian Crownblossom"] = {
1316213,
},
["Collect Sparse Elysian Pondweed"] = {
1316215,
},
["Collect Windswept Elysian Skyplume"] = {
1316217,
},
["Collect Windswept Elysian Shrub"] = {
1316219,
},
["Collect Hanging Elysian Skyvy"] = {
1316221,
},
["Collect Lush Elysian Bellflower Bush"] = {
1316223,
},
["Collect Elysian Bulbflower"] = {
1316225,
},
["Collect Lush Elysian Lily"] = {
1316227,
},
["Collect Windswept Elysian Willow"] = {
1316229,
},
["Collect Winged Elysian Spiralbloom"] = {
1316231,
},
["Collect Radiant Elysian Water Lily"] = {
1316233,
},
["Collect Windswept Elysian Grass"] = {
1316235,
},
["Collect Elysian Skyfrond"] = {
1316237,
},
["Collect Anima-Powered Kyrian Oven"] = {
1316239,
},
["Collect Narrow Kyrian Drapes"] = {
1316241,
},
["Collect Kyrian Steward Effigy"] = {
1316243,
},
["Collect Kyrian Waymarker"] = {
1316245,
},
["Collect Runic Kyrian Reliquary"] = {
1316247,
},
["Collect Ceremonial Kyrian Standard"] = {
1316249,
},
["Collect Ornate Kyrian Glass Platform"] = {
1316251,
},
["Collect Venthyr Alchemy Rack"] = {
1316253,
},
["Collect Confessor's Anima Jar"] = {
1316255,
},
["Collect Sinfall Arched Bookcase"] = {
1316257,
},
["Collect Sinner's Gibbet"] = {
1316259,
},
["Collect Revendreth Sinner's Prison"] = {
1316261,
},
["Collect Nathrian Window"] = {
1316263,
},
["Collect Venthyr Fence"] = {
1316265,
},
["Collect Venthyr Fencepost"] = {
1316267,
},
["Collect Sinfall Dining Table"] = {
1316269,
},
["Collect Small Darkhaven Window"] = {
1316271,
},
["Collect Obsidian Lava Pool"] = {
1316298,
},
["Collect Windyfin Screaming Totem"] = {
1316532,
},
["Collect Ayada's Candillusions"] = {
1316562,
},
["Collect Wardens' Pool of Judgment"] = {
1316572,
},
["Collect Onyx Experimenter's Mortar and Pestle"] = {
1316633,
},
["Collect Explorers' League Supply Crates"] = {
1316635,
},
["Collect Explorers' League Globe"] = {
1316637,
},
["Collect Explorers' League Inspection Lens"] = {
1316639,
},
["Collect Explorers' League Coiled Rope"] = {
1316641,
},
["Collect Explorers' League Canteen"] = {
1316643,
},
["Collect Gathering Goblins Game Spread"] = {
1316645,
},
["Collect Gathering Goblins Game Deck"] = {
1316648,
},
["Collect Goblins & Grummles Dice Set"] = {
1316650,
},
["Collect Goblins & Grummles Four-Sided Die"] = {
1316652,
},
["Collect Empty Cartel Supply Bin"] = {
1316654,
},
["Collect Illuminated Undermine Shield Sign"] = {
1316656,
},
["Collect Levitating Suramar Candlelight Lantern"] = {
1316658,
},
["Collect Suramar Arclight Planter"] = {
1316660,
},
["Collect Suramar Banquet Platter"] = {
1316662,
},
["Collect Arcanist's Research Board"] = {
1316664,
},
["Collect Dreamgrove Statue of Tenacity"] = {
1316666,
},
["Collect Dreamgrove Statue of Ferocity"] = {
1316668,
},
["Collect Dreamgrove Statue of Balance"] = {
1316670,
},
["Collect Dreamgrove Statue of Regrowth"] = {
1316672,
},
["Collect Stormsong Kraken Sconce"] = {
1316674,
},
["Collect Dalaran Grand Chandelier"] = {
1317203,
},
["Collect Premium Parcel, Postage Paid"] = {
1317210,
},
["Venerated Loa Armament"] = {
1317337,
},
["Collect Shadowmoon Clan Felfire Rune"] = {
1317453,
},
["Collect Shadowmoon Clan Dark Star Rune"] = {
1317455,
},
["Collect Twilight Citadel Lamppost"] = {
1317495,
},
["Collect Azure Mage Hunter's Rune Circle"] = {
1317510,
},
["Venomcursed Ascendance"] = {
1317582,
},
["Collect Classical Treasure Chest"] = {
1317682,
},
["Collect Zen Fountain of Pandaria"] = {
1317689,
},
["Collect Ayada's Enchanted Worktable"] = {
1317701,
},
["Collect Ritual Embaari Arch"] = {
1317707,
},
["Heroic Soul Fragment"] = {
1318437,
},
["Collect Spirited Grimtide Manse"] = {
1318594,
},
["Ensemble: Traveler's Velvet Commonwear"] = {
1319346,
},
["Ensemble: Traveler's Charcoal Commonwear"] = {
1319347,
},
["Ensemble: Villager's Linen Commonwear"] = {
1319349,
},
["Ensemble: Villager's Woolen Commonwear"] = {
1319350,
},
["Ensemble: Traveler's Colorful Mantle Collection"] = {
1319448,
},
["Ensemble: Cursed Wood-Witch's Mask Gallery"] = {
1319449,
},
["Ensemble: Noble's Literary Caps"] = {
1319450,
},
["Archaic Amani Key"] = {
1319902,
},
["Collect Zuldazar Pitcher Plant"] = {
1320032,
},
["Collect Zuldazar Trapper Plant"] = {
1320034,
},
["Collect Loa-Blessed Fan Palm"] = {
1320036,
},
["Collect Zuldazar Bursting Blossom"] = {
1320038,
},
["Collect Zuldazar Ambush Vine"] = {
1320040,
},
["Collect Zuldazar Banner Ivy"] = {
1320042,
},
["Collect Spiraling Zuldazar Rootvine"] = {
1320044,
},
["Collect Grasping Zuldazar Rootvine"] = {
1320046,
},
["Collect Zanchuli Wall Moss"] = {
1320048,
},
["Collect Flowering Zuldazar Palm"] = {
1320053,
},
["Collect Palm of Pa'ku"] = {
1320055,
},
["Collect Zuldazar Crestbloom"] = {
1320057,
},
["Collect Zuldazar Thorncrown Tree"] = {
1320059,
},
["Collect Zuldazar Groundbloom Assortment"] = {
1320061,
},
["Singularity Voucher"] = {
1320729,
},
["Attuned Ancient Stegodon"] = {
1320798,
},
["Crackling Ancient Stegodon"] = {
1320801,
},
["Rumbling Jungle Stegodon"] = {
1320802,
},
["Thundering Primal Stegodon"] = {
1320803,
},
["Kinduru's Spiriting Quill"] = {
1320854,
},
["Bump"] = {
1320926,
},
["Lump"] = {
1320950,
},
["Grump"] = {
1320954,
},
["Frump"] = {
1320959,
},
["Throw Bow"] = {
1320966,
},
["Petite Snow Buddy"] = {
1320982,
},
["Winterrrgl's Pine-Powered Candy Cane Contraption"] = {
1321944,
},
["Collect The Ornament of Midnight"] = {
1322033,
},
["Collect Cozy Cabin Bed"] = {
1322035,
},
["Collect Cozy Cabin Stein"] = {
1322105,
},
["Collect Cozy Cabin Fireplace"] = {
1322118,
},
["Collect Cozy Cabin Pet Bed"] = {
1322121,
},
["Collect Cozy Cabin Sofa"] = {
1322123,
},
["Collect Cozy Cabin Stocking"] = {
1322125,
},
["Collect Cozy Cabin Yellow String Lights"] = {
1322127,
},
["Collect Cozy Cabin Curtain"] = {
1322129,
},
["Collect Winter's Frost Hot Tub"] = {
1322132,
},
["Collect Winter's Frost Throne"] = {
1322134,
},
["Collect Winter's Frost Small Icicle"] = {
1322136,
},
["Collect Winter's Frost Large Icicle"] = {
1322138,
},
["Collect Winter's Frost Icicle Chunk"] = {
1322141,
},
["Collect Winter's Frost Snowman"] = {
1322144,
},
["Collect Winter's Frost Snowy Tree"] = {
1322146,
},
["Collect Cozy Cabin Day Window"] = {
1322148,
},
["Collect Cozy Cabin Night Window"] = {
1322150,
},
["Collect Cozy Cabin White String Lights"] = {
1322726,
},
["Collect Cozy Cabin Blue String Lights"] = {
1322728,
},
["Markeet of the Infinite"] = {
1323203,
},
["Collect Counterspiral Wooden Stairs"] = {
1323264,
},
["Collect Elegant Tied-Left Curtain"] = {
1323279,
},
["Collect Scarlet Crusade Cannon"] = {
1324010,
},
["Collect Scarlet Crusader's Shield"] = {
1324012,
},
["Collect Argent Crusade Command Tent"] = {
1324018,
},
["Collect Scarlet Crusade Banner"] = {
1324023,
},
["Collect Scarlet Cathedral Altar"] = {
1324025,
},
["Collect Tuskarr Carved Anvil"] = {
1324027,
},
["Collect Argent Crusade Field Tent"] = {
1324029,
},
["Collect Karazhan Library Stacks"] = {
1324032,
},
["Collect Romulo and Julianne Backdrop"] = {
1324037,
},
["Collect Red Riding Hood Backdrop"] = {
1324039,
},
["Collect Dorothee's Journey Backdrop"] = {
1324044,
},
["Collect Replica Stone Elder"] = {
1324053,
},
["Collect Ammun'ari Ram Statue"] = {
1324065,
},
["Collect Rajh'ari Falcon Statue"] = {
1324067,
},
["Collect Anub'ari Jackal Statue"] = {
1324095,
},
["Collect Ramkahen Pyramid Fountain"] = {
1324104,
},
["Collect Pearlfin Fisher's Font"] = {
1324111,
},
["Collect Jinyu Lotus Fountain"] = {
1324113,
},
["Collect Jinyu Mail Post"] = {
1324115,
},
["Collect Pearlfin Bubble Lampvine"] = {
1324119,
},
["Collect Azsh'ari Treasure Chest"] = {
1324133,
},
["Collect Valdrakken Dragon Egg Cradle"] = {
1324141,
},
["Collect Decorative Bronze Dragon Egg"] = {
1324146,
},
["Collect Decorative Black Dragon Egg"] = {
1324151,
},
["Collect Decorative Green Dragon Egg"] = {
1324153,
},
["Collect Decorative Red Dragon Egg"] = {
1324155,
},
["Collect Decorative Blue Dragon Egg"] = {
1324157,
},
["Collect Eternal Palace Serving Platter"] = {
1324159,
},
["Collect Eternal Palace Library Pillar"] = {
1324161,
},
["Collect Coralvine Nazjatari Lamppost"] = {
1324163,
},
["Collect Kyrian Aspirant's Training Dummy"] = {
1324167,
},
["Collect Maldraxxian Necrolord Arch"] = {
1324170,
},
["Collect Runed Night Fae Font"] = {
1324172,
},
["Collect Anima-Infused Venthyr Lamppost"] = {
1324174,
},
["Collect Valdrakken Walkway Arch"] = {
1324178,
},
["Collect Gardens of Unity Glass Arch"] = {
1324182,
},
["Collect Sealight Sconce"] = {
1324377,
},
["Collect Heartsbane Hex Scar"] = {
1324519,
},
["Collect Drust-Carved Rune Marker"] = {
1324521,
},
["Collect Drust-Carved Rune Pillar"] = {
1324523,
},
["Collect Heartsbane Wicker Effigy"] = {
1324525,
},
["Collect Tidesage's Left Copper Mascaron"] = {
1324527,
},
["Collect Tidesage's Right Copper Mascaron"] = {
1324529,
},
["Collect Heartsbane Hex Markings"] = {
1324532,
},
["Collect Heartsbane Hex Etchings"] = {
1324534,
},
["Collect Heartsbane Runestone Ring"] = {
1324536,
},
["Collect Heartsbane Waxlight"] = {
1324706,
},
["Collect Heartsbane Hex Catcher"] = {
1324709,
},
["Collect Gift Bow"] = {
1324804,
},
["Collect Strand of Winter Veil Lights"] = {
1324808,
},
["Collect Long Strand of Winter Veil Lights"] = {
1324813,
},
["Collect Large White Winter Veil Gift"] = {
1324817,
},
["Collect Stitched Winter Veil Stocking"] = {
1324823,
},
["Collect Small Candy Cane"] = {
1324828,
},
["Collect Small Green Winter Veil Gift"] = {
1324831,
},
["Collect Large Red Winter Veil Gift"] = {
1324833,
},
["Collect Gilded Red Wrapped Gift"] = {
1324835,
},
["Collect Small Red Winter Veil Gift"] = {
1324839,
},
["Collect Small Green Wrapped Gift"] = {
1324843,
},
["Collect Admiralty Theater Curtains"] = {
1324845,
},
["Collect Glorious Theater Curtains"] = {
1324847,
},
["Collect Regal Theater Curtains"] = {
1324849,
},
["Collect Improvised Theater Curtains"] = {
1324851,
},
["Collect Light Theater Curtains"] = {
1324853,
},
["Collect Student's Theater Curtains"] = {
1324855,
},
["Collect Traditional Theater Curtains"] = {
1324857,
},
["Collect Striped Theater Curtains"] = {
1324859,
},
["Collect Ruined Theater Curtains"] = {
1324861,
},
["Collect Tattered Theater Curtains"] = {
1324863,
},
["Collect Candy Cane Rope Pole"] = {
1324866,
},
["Collect Candy Cane Rope Line"] = {
1324872,
},
["Collect Striped Winter Veil Stocking"] = {
1324874,
},
["Collect Ornate Winter Sled"] = {
1324880,
},
["Collect Winter Veil Wreath"] = {
1324882,
},
["Collect Gilded Black Wrapped Gift"] = {
1324885,
},
["Collect Gilded Black Gift Box"] = {
1324893,
},
["Collect Purple Gift Bow"] = {
1324901,
},
["Collect Winter Veil Mistletoe"] = {
1324907,
},
["Ensemble: Wastewander Hunter's Kit"] = {
1325206,
},
["Reanimated Skeletal Raptor"] = {
1325226,
},
["Barrier Potion"] = {
1326214,
},
["Collect Festive Red Candle"] = {
1326321,
},
["Ensemble: Red-and-Greench Sweatsuit"] = {
1326630,
},
["Collect Storyteller's Cursed Looking Glass"] = {
1326829,
},
["Collect Storyteller's Looking Glass"] = {
1326834,
},
["Collect Eldritch Looking Glass"] = {
1326838,
},
["Collect Sanguine Looking Glass"] = {
1326842,
},
["Collect Hexed Looking Glass"] = {
1326844,
},
["Collect Fae Looking Glass"] = {
1326846,
},
["Collect Greatfeather Pepe"] = {
1326956,
},
["Hexed Tiny Tome"] = {
1327156,
},
["Surge of Storied Wisdom"] = {
1327239,
},
["Collect Icy Cabin Burrow"] = {
1328437,
},
["Collect Cozy Cabin Burrow"] = {
1328439,
},
["Collect Lightforged Stormwind Outpost"] = {
1329323,
},
["Ensemble: Brutal Silver Armor"] = {
1329374,
},
["Ensemble: Brutal Gold Armor"] = {
1329391,
},
["Ensemble: Brutal Iron Armor"] = {
1329413,
},
["Ensemble: Brutal Steel Armor"] = {
1329423,
},
["Collect Boardcraft Forsaken Figurine"] = {
1309251,
},
["Collect Boardcraft Human Figurine"] = {
1309253,
},
["Collect Full_Layout_HalloweenManor_Prefab_L01 room"] = {
1316945,
},
["Collect Grimtide Grand Table"] = {
1317615,
},
["Collect Grimtide Side Table"] = {
1317618,
},
["Collect Grimtide Dining Chair"] = {
1317620,
},
["Collect Grimtide Couch"] = {
1317626,
},
["Collect Small Grimtide Rug"] = {
1317628,
},
["Collect Grimtide Rug"] = {
1317630,
},
["Collect Grimtide Coffee Table"] = {
1317632,
},
["Collect Grimtide Grand Piano"] = {
1317634,
},
["Collect Grimtide Tentacle"] = {
1317640,
},
["Collect Grimtide Display Anchor"] = {
1317642,
},
["Collect Grimtide Enchanted Candles"] = {
1317644,
},
["Collect Grimtide Chandelier"] = {
1317646,
},
["Collect Grimtide Sconce"] = {
1317650,
},
["Collect Grimtide Candelabra"] = {
1317653,
},
["Collect Grimtide Bookcase"] = {
1317655,
},
["Collect Grimtide Floor Hatch"] = {
1317657,
},
["Collect Grimtide Tall Enchanted Candle"] = {
1317660,
},
["Collect Grimtide Enchanted Candle"] = {
1317665,
},
["Collect Grimtide Small Enchanted Candle"] = {
1317668,
},
["Collect Nighttime Grimtide Window"] = {
1318784,
},
["Collect Daytime Grimtide Window"] = {
1318786,
},
["Collect Windwell"] = {
1282233,
},
["Collect Windshaper's Chimes"] = {
1282234,
},
["Collect Shen'dorei Standard"] = {
1282235,
},
["Collect Zephras Drapery"] = {
1282236,
},
["Collect Handmade Shen'dorei Pillow"] = {
1283496,
},
["Tuskarr Hermit Crab"] = {
1293028,
},
["Tidesworn Augment Rune"] = {
1295329,
},
["The Sire's Palanquin"] = {
1266982,
},
["Ensemble: Veteran Adventurer's Outdoor Wear"] = {
1306128,
},
["Tuskarr Ice Fishing Tent"] = {
1295126,
},
["Pinky"] = {
1297823,
},
["Scarlet Lady"] = {
1267077,
},
["Eyestalker"] = {
1315275,
},
["Delta"] = {
1295658,
},
["Shadow Spirehawk"] = {
1299156,
},
["Ensemble: Shen'dorei Magister's Garb"] = {
1289402,
},
["Ensemble: Shen'dorei Peacekeeper's Garb"] = {
1289407,
},
["Ensemble: Shen'dorei Skyseer's Garb"] = {
1289417,
},
["Ensemble: Al'Aketh Zealot's Garb"] = {
1289419,
},
["Veteran Adventurer's Loyal Companion"] = {
1309376,
},
["Black Malice"] = {
1311627,
},
["Shen'dorei Windwell"] = {
1309196,
},
["Collect Tuskarr Fire Pit"] = {
1309118,
},
["Collect Tuskarr Hanging Grill"] = {
1309123,
},
["Collect Tuskarr Fishing Gear Rack"] = {
1309127,
},
["Cerulean Prideclaw"] = {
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
["Collect Shifty Chest"] = {
1317813,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
