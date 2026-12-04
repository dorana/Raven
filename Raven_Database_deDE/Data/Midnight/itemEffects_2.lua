local _, database = ...
if database.expansion ~= "Midnight" or database.spellDataLoaded then return end

local spells = {
["Wut von Fyr'alath"] = {
417131,
},
["Grollhufvorfahr"] = {
417245,
},
["Beschleunigende Sanduhr"] = {
417449,
},
["Slyvi"] = {
417464,
},
["Gigantische Traumsaat"] = {
425848,
},
["Ritual des Leerenschlundteufelsjägers"] = {
417510,
},
["Grimoire des xorothianischen Teufelsjägers"] = {
417529,
},
["Schachzug des Zeitdiebs"] = {
417534,
417545,
},
["Grimoire des antorischen Teufelsjägers"] = {
417546,
},
["Grimoire des gierigen Teufelsrachens"] = {
417547,
},
["Qualmendes Banner der Aspekte"] = {
417591,
},
["Minutenglas"] = {
417592,
},
["Quantenkopfstück"] = {
417639,
},
["Kleine Traumsaat"] = {
425872,
},
["Pralle Traumsaat"] = {
425871,
},
["Das Ganze zusammenfügen"] = {
417775,
},
["Algarischer Sturmreiter"] = {
417888,
},
["Widerhallender Tyrstein"] = {
417939,
417959,
},
["Quantenschulterstücke"] = {
417963,
},
["Quantenhandschuhe"] = {
417964,
},
["Quantenbrustharnisch"] = {
417965,
},
["Quantenbeine"] = {
417966,
},
["Quantenschwert"] = {
1286293,
},
["Quantenstreitkolben"] = {
1286292,
},
["Quantenaxt"] = {
1286291,
},
["Quantengroßschwert"] = {
1286290,
},
["Quantengroßaxt"] = {
1286289,
},
["Quantengroßhammer"] = {
1286288,
},
["Quantenstab"] = {
1286287,
},
["Quantenstangenwaffe"] = {
1286277,
},
["Quantenbogen"] = {
1286286,
},
["Quantenarmbrust"] = {
1286285,
},
["Quantenschusswaffe"] = {
1286284,
},
["Quantenmesser"] = {
1286283,
},
["Quantenschlagring"] = {
1286282,
},
["Quantenkriegsgleven"] = {
417988,
1286281,
},
["Quantenzauberstab"] = {
1286280,
},
["Quantenfokus"] = {
1286279,
},
["Quantenschild"] = {
1286278,
},
["Dornhornjungtier"] = {
418029,
},
["Grrl'dan"] = {
418036,
},
["Gruselblick"] = {
418038,
},
["Verdammnissteinchen"] = {
418039,
},
["Killbot 9000"] = {
418041,
},
["Obsidiankriegswelpe"] = {
418045,
},
["N'Rubi"] = {
418050,
},
["Spiegel der gebrochenen Morgen"] = {
418527,
},
["Pattie"] = {
418078,
},
["Tobias"] = {
418079,
},
["Paketsprung von Kul Tiras"] = {
418088,
},
["Plattenrüstung des Lichträchers"] = {
418179,
},
["Waffen des Lichträchers"] = {
418181,
},
["Geheimnisse des namenlosen Kults"] = {
418182,
},
["Blutonyxklingen"] = {
418183,
},
["Verheißungsvoller Baumwyrm"] = {
418286,
},
["Gripsi"] = {
418357,
},
["Tiefgrüne Leitung"] = {
418410,
418579,
},
["Tafel herstellen"] = {
418446,
},
["Aufziehhammer"] = {
418448,
},
["Gezackter Verrat"] = {
418454,
},
["Der 19. Geburtstag von WoW"] = {
418563,
},
["Quantenzügel"] = {
418593,
},
["Tragt Pedgis Sonnenbrille"] = {
418826,
},
["Kriegstreiberschädelkappe"] = {
418848,
},
["Kriegstreiberrobe"] = {
418849,
},
["Kriegstreiberreißer"] = {
418850,
},
["Kriegstreiberbeinplatten"] = {
418859,
},
["Kriegstreiberbeinschützer"] = {
418860,
},
["Kriegstreibergamaschen"] = {
418861,
},
["Kriegstreiberkopfbedeckung"] = {
418866,
},
["Kriegstreibergroßhelm"] = {
418867,
},
["Kriegstreiberkettenpanzer"] = {
418871,
},
["Kriegstreiberhelm"] = {
418872,
},
["Kriegstreiberbrustplatte"] = {
418874,
},
["Friedensbewahrer von Valhalas"] = {
418876,
},
["Herzensbrecher von Valhalas"] = {
418877,
},
["Utopischer Wappenrock"] = {
418878,
},
["Erhobener Grabstein"] = {
418879,
},
["Waffe des unbekannten Horrors"] = {
418880,
},
["Titanisches Stundenglas"] = {
418881,
},
["Kurzklinge des Titanenhüters"] = {
418882,
},
["Schwefelhundeleine"] = {
418883,
},
["Schild des Unterjochers"] = {
418884,
},
["Stahlummanteltes Sperrsystem"] = {
418885,
},
["Gezackter Parasit"] = {
418886,
},
["Zügel des geißelgebundenen Bezwingers"] = {
418887,
},
["Zügel des hungrigen schwarzen Greifen"] = {
418888,
},
["Schulterstücke des Feuerlords"] = {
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
["Parakausales Fragment von Shalamayne"] = {
418895,
},
["Übertaktete Handkanone"] = {
418900,
},
["Nördliche Balliste"] = {
418903,
},
["Schnitzler des Gladiators"] = {
418906,
},
["Robe des Chauvinisten"] = {
418907,
},
["Beinplatten des Chauvinisten"] = {
418916,
},
["Beinschützer des Chauvinisten"] = {
418917,
},
["Gamaschen des Chauvinisten"] = {
418918,
},
["Kapuze des Chauvinisten"] = {
418922,
},
["Kopfbedeckung des Chauvinisten"] = {
418923,
},
["Großhelm des Chauvinisten"] = {
418924,
},
["Kürass des Chauvinisten"] = {
418925,
},
["Helm des Chauvinisten"] = {
418929,
},
["Brustplatte des Chauvinisten"] = {
418930,
},
["Horn des weißen Kriegswolfs"] = {
418934,
},
["Häretischer Hammer"] = {
418935,
},
["Herzschlitzer"] = {
418936,
},
["Hand der Ordnung"] = {
418937,
},
["Teufelsbefallener Spalter"] = {
418942,
},
["Teufelserfüllte Stangenwaffe"] = {
418943,
},
["Ensemble: Prunkrüstung von Valhalas"] = {
418944,
},
["Ensemble: Kleidung des Lebensspenders"] = {
418945,
},
["Ensemble: Halsberge der Disziplin"] = {
418946,
},
["Ensemble: Schicke Gewänder"] = {
418947,
},
["Energieprojektionsregulierer"] = {
418948,
},
["Energiegeladenes Messer der Macht"] = {
418949,
},
["Dämonischer Knochenbrecher"] = {
418951,
},
["Defektes Tilgungswerkzeug"] = {
421659,
},
["Verfluchte Klinge der Geißel"] = {
418953,
},
["Verzehrende Klauen"] = {
418954,
},
["Gebrandmarkter Großschlägel"] = {
418956,
},
["Knochenwindgroßaxt"] = {
418957,
},
["Verseuchter Großbogen"] = {
418958,
},
["Wimpel des Bronzerenners"] = {
419002,
},
["Juwelenbesetztes Amulett des tiefgrünen Kämpfers"] = {
419004,
},
["Juwelensignet des tiefgrünen Kämpfers"] = {
419005,
},
["Widerstandsfähige Maske des tiefgrünen Kämpfers"] = {
419006,
},
["Widerstandsfähiger Brustharnisch des tiefgrünen Kämpfers"] = {
419007,
},
["Widerstandsfähige Beinkleider des tiefgrünen Kämpfers"] = {
419008,
},
["Widerstandsfähige Schulterpolster des tiefgrünen Kämpfers"] = {
419009,
},
["Widerstandsfähige Handschuhe des tiefgrünen Kämpfers"] = {
419010,
},
["Widerstandsfähige Stiefel des tiefgrünen Kämpfers"] = {
419011,
},
["Widerstandsfähige Gelenkbänder des tiefgrünen Kämpfers"] = {
419012,
},
["Widerstandsfähiger Gürtel des tiefgrünen Kämpfers"] = {
419013,
},
["Adamantgugel des tiefgrünen Kämpfers"] = {
419014,
},
["Adamantkettenpanzer des tiefgrünen Kämpfers"] = {
419015,
},
["Adamantgamaschen des tiefgrünen Kämpfers"] = {
419016,
},
["Adamantschulterklappen des tiefgrünen Kämpfers"] = {
419017,
},
["Adamantstulpen des tiefgrünen Kämpfers"] = {
419018,
},
["Adamanttreter des tiefgrünen Kämpfers"] = {
419019,
},
["Adamantmanschetten des tiefgrünen Kämpfers"] = {
419020,
},
["Adamantgürtung des tiefgrünen Kämpfers"] = {
419021,
},
["Wildstoffumhang des tiefgrünen Kämpfers"] = {
419022,
},
["Wildstofftunika des tiefgrünen Kämpfers"] = {
419023,
},
["Wildstofftreter des tiefgrünen Kämpfers"] = {
419024,
},
["Wildstoffhandschuhe des tiefgrünen Kämpfers"] = {
419025,
},
["Wildstoffkapuze des tiefgrünen Kämpfers"] = {
419026,
},
["Wildstoffgamaschen des tiefgrünen Kämpfers"] = {
419027,
},
["Wildstoffschulterpolster des tiefgrünen Kämpfers"] = {
419028,
},
["Wildstoffschärpe des tiefgrünen Kämpfers"] = {
419029,
},
["Wildstoffbänder des tiefgrünen Kämpfers"] = {
419030,
},
["Drakoniumarmschützer des tiefgrünen Kämpfers"] = {
419031,
},
["Drakoniumbrustplatte des tiefgrünen Kämpfers"] = {
419032,
},
["Drakoniumstulpen des tiefgrünen Kämpfers"] = {
419033,
},
["Drakoniumbeinschützer des tiefgrünen Kämpfers"] = {
419034,
},
["Drakoniumhelm des tiefgrünen Kämpfers"] = {
419035,
},
["Drakoniumschulterstücke des tiefgrünen Kämpfers"] = {
419036,
},
["Drakoniumsabatons des tiefgrünen Kämpfers"] = {
419037,
},
["Drakoniumtaillenschutz des tiefgrünen Kämpfers"] = {
419038,
},
["Medaillon des tiefgrünen Kämpfers"] = {
419039,
},
["Inbrunstinsigne des tiefgrünen Kämpfers"] = {
419040,
},
["Emblem des tiefgrünen Kämpfers"] = {
419041,
},
["Stoffbrille des tiefgrünen Kämpfers"] = {
419042,
},
["Lederbrille des tiefgrünen Kämpfers"] = {
419043,
},
["Kettenbrille des tiefgrünen Kämpfers"] = {
419044,
},
["Plattenbrille des tiefgrünen Kämpfers"] = {
419045,
},
["Funken der Träume erzeugen"] = {
419168,
},
["Seidengewand des namenlosen Kults"] = {
419178,
},
["Blutonyxuniform"] = {
419220,
},
["Arkana des Hochgelehrten"] = {
419249,
},
["Wunde des Kriegshäuptlings"] = {
419261,
},
["Löwenlicht"] = {
419267,
},
["Chronostasis"] = {
419271,
},
["Zeitschlag"] = {
419290,
},
["Blutschrei, Macht des Kriegshäuptlings"] = {
419341,
},
["Schreckensgefährt der Vornacht"] = {
419345,
},
["Amulett des Traumpflegers"] = {
419368,
420740,
},
["Ewiges Reich"] = {
419421,
},
["Fyrn"] = {
419467,
},
["Reinigendes Gewirr"] = {
419528,
},
["Consume Infinitea [DNT]"] = {
419543,
},
["Mellys Metronograf +++"] = {
419549,
},
["Tapferes Band"] = {
419734,
},
["Theurgensiegel"] = {
419739,
},
["Klein-Frostschwinge"] = {
419773,
},
["[DNT] Slime Glob Looted Event"] = {
419776,
},
["[DNT] On Looted Send Event"] = {
419813,
419816,
},
["Ensemble: Ornat des ewigen Akolythen"] = {
419820,
},
["Entzündetes Lagerfeuer"] = {
419822,
},
["Trinkkrug"] = {
1281320,
},
["Düfte der Sporen"] = {
420046,
},
["Medaille der Eroberung"] = {
471864,
},
["Flackerblüte"] = {
420085,
},
["Azurblauer Weltenkühler"] = {
420097,
},
["[DNT] Secrets - Toast - Found Clue"] = {
420213,
},
["[DNT] Secret Complete"] = {
420215,
},
["Spiegel der Demut"] = {
420343,
},
["Ashamanes Gewänder der Wiedergeburt"] = {
420359,
},
["Ashamanes Segen der Wiedergeburt"] = {
420361,
},
["Eingewebtes Saronitexoskelett"] = {
420362,
},
["Eingewebte Saronitwaffen"] = {
420365,
},
["Flammen des Ungläubigen von Nathreza"] = {
420366,
},
["Gleven des Ungläubigen von Nathreza"] = {
420367,
},
["Gewand des besessenen Hüters"] = {
420368,
},
["Arsenal des besessenen Hüters"] = {
420369,
},
["Juwelen des verlockenden Rufs"] = {
420370,
},
["Instrumente des verlockenden Rufs"] = {
420371,
},
["Trophäen des wilden Champions"] = {
420372,
},
["Aggressivität des wilden Champions"] = {
420373,
},
["Irdener Ruhestein des Tiefenbewohners"] = {
420418,
},
["Ornat des Kampfmagisters"] = {
420520,
},
["Verzauberung des Kampfmagisters"] = {
420521,
},
["Druidentotem"] = {
420578,
},
["Schuppen des Silberhorters"] = {
420596,
},
["Schatz des Silberhorters"] = {
420597,
},
["Tarnung des Hornschreiterkriegers"] = {
420598,
},
["Präferenz des Hornschreiterkriegers"] = {
420599,
},
["Unheil des Vollstreckers von Krag'wa"] = {
420600,
},
["Werkzeuge des Vollstreckers von Krag'wa"] = {
420601,
},
["Eadweards Notizen platzieren"] = {
420649,
},
["[DNT]  Prologue Skip Prompt"] = {
420655,
},
["Pusti"] = {
420759,
},
["Kaldoreiklingen des Traditionalisten"] = {
421070,
},
["Titanenscheibe beschwören"] = {
421085,
},
["Medivhs Ruhestein"] = {
421147,
},
["Kurs planen"] = {
421225,
},
["Tyrs Titanenschlüssel"] = {
421255,
},
["[DNT] 10.2.0 Mount Unlock - Q2 - Ash's Book Read"] = {
421426,
},
["Mini-Maggz"] = {
421516,
},
["Brauhut"] = {
421645,
},
["Ensemble: Zier des Kaldoreibeschützers"] = {
421666,
},
["Sandkastensturmgreif"] = {
421692,
},
["Arsenal: Kosmische Waffentruhe"] = {
421823,
},
["Verzauberte Gießkanne"] = {
421843,
},
["Titanischer Fokussierkristall"] = {
421889,
},
["Titanenblockschlüssel"] = {
421891,
},
["Titanenenergiewürfel"] = {
421892,
},
["Großer Titanenkondensator"] = {
421894,
},
["Geschenk der Bärenrache"] = {
421990,
},
["Heimlich Hut aufsetzen"] = {
422008,
},
["Teleportalinitiator"] = {
422059,
},
["Zuckerfreies Feuerwassersorbet"] = {
422075,
},
["Schwelender Setzling"] = {
422081,
422083,
},
["Belor'relos, der Sonnenrufer"] = {
422141,
},
["Solarmahlstrom"] = {
422146,
},
["Ruhestein der Flamme"] = {
422284,
},
["Bandolier der verdrehten Klingen"] = {
422297,
},
["Klinge versenken"] = {
422303,
},
["Erdens Führung"] = {
422326,
},
["Lydiaras Führung"] = {
422327,
},
["Shalasars Führung"] = {
422328,
},
["Ensemble: Gewand des Champions der Verlassenen"] = {
422437,
},
["Ast des gepeinigten Urtums"] = {
422440,
},
["Wurzeln des gepeinigten Urtums"] = {
422441,
},
["Kataklysmisches Signetbrandmal"] = {
422479,
},
["Tiefgrünes Panzerdon"] = {
422486,
},
["Ensemble: Chromatisch kalibrierte Holobrillen"] = {
422554,
},
["Ensemble: Chromatisch kalibrierte bio-optische Umnietbrillen"] = {
422556,
},
["Ensemble: Chromatisch kalibrierte Retinarüstung"] = {
422557,
},
["Ensemble: Chromatisch kalibrierte Kranialkanonen"] = {
422579,
},
["Ensemble: Chromatisch kalibrierte Ektoplasmabrillen"] = {
422580,
},
["Besudeltes Zornesherz"] = {
422652,
},
["Ensemble: Gewand des Sturmreiters"] = {
422666,
},
["Ensemble: Gewand des donnernden Sturmreiters"] = {
422722,
},
["Kombiniert Elementarüberreste"] = {
422739,
},
["Druid Feral 10.2 Class Set 2pc"] = {
422747,
},
["Druid Feral 10.2 Class Set 4pc"] = {
422748,
},
["Schattenflammenzorn"] = {
422750,
},
["Gesundheitspilz"] = {
422840,
},
["Meisterschaftspilz"] = {
422842,
},
["Tempopilz"] = {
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
["Pips smaragdgrünes Freundschaftsabzeichen"] = {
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
["Ruferklassenset 10.2, Verheerung, 2 Teile"] = {
422870,
},
["Ruferklassenset 10.2, Verheerung, 4 Teile"] = {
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
["Nymues entwirrende Spindel"] = {
422953,
422956,
},
["Frozenheart's Wrath - 1 [DNT]"] = {
422973,
},
["Asche der Glutseele"] = {
423021,
},
["Ensemble: Gewandung von Amirdrassil"] = {
423067,
},
["Schimmernder Kristall"] = {
423074,
},
["Weissagung der Urflamme"] = {
423124,
},
["Zerstreuungskristall erbeutet"] = {
423404,
},
["Kugel wiederhergestellt"] = {
423408,
},
["Erblühen von Amirdrassil"] = {
423418,
},
["Schwaches Geflüster der Träume"] = {
423532,
},
["Greifbares Geflüster der Träume"] = {
423537,
},
["Instabiler Wasserwandelntrank"] = {
423637,
},
["Festtagspepe"] = {
423674,
},
["Halb erinnerter Traumsprung"] = {
423721,
},
["Sprungfänger"] = {
423764,
},
["Wissen der Zeitwege"] = {
423860,
471543,
1229052,
1258529,
},
["Freundsprungverteidiger"] = {
423865,
},
["Blühender Traumhirsch"] = {
423871,
},
["Sonnenberührter Traumhirsch"] = {
423873,
},
["Hüter des Frühlings beschwören"] = {
423875,
},
["Winterstand beschwören"] = {
423876,
},
["Wiederbelebter Traumhirsch"] = {
423877,
},
["Mal von Q'onzu"] = {
423878,
},
["Hüter des Frühlings"] = {
423880,
},
["Mondtraumhirsch"] = {
423891,
},
["Winterstand"] = {
423902,
},
["Tanzende Traumblüten"] = {
423905,
},
["Moraghs Lieblingsstein"] = {
423920,
},
["Oris tiefgrüne Feder"] = {
423921,
},
["Reißzahn der rasenden Nachtkralle"] = {
423925,
},
["Rune der Umbramähne"] = {
423926,
},
["Eine Prise Traummagie"] = {
423927,
},
["Ausgefranstes Traumlaub teilen"] = {
423947,
},
["Schattenbund"] = {
423972,
},
["Runengebundener Feuerlord"] = {
424009,
},
["Frostiges Feierbanner"] = {
424022,
},
["Symbiotischer Leuchtsporengriff"] = {
424024,
429135,
},
["Zeitlose Traumsaat"] = {
424029,
},
["Delikatessenkette"] = {
424051,
},
["Schleier der Schlummereule"] = {
424056,
},
["Fystias feuriger Kris"] = {
424073,
},
["Mimirons Sprungdüsen"] = {
424082,
},
["Sprungdüsenfusion"] = {
424084,
},
["Ensemble: Zeitliche Lasten"] = {
424097,
},
["Wurzel des Feuers"] = {
424105,
},
["Speer der Wildnis"] = {
424213,
},
["Fruchtsaft anwenden"] = {
424219,
},
["Schlüsselsteinkarte festlegen: Thron der Gezeiten"] = {
424249,
},
["Henris warmer Mantel"] = {
424297,
},
["Hungernde Schattenflamme"] = {
424320,
},
["Schicksalsweber"] = {
443568,
1240695,
},
["Unbändige Ordnung"] = {
424385,
},
["Dornenruferklaue"] = {
424406,
425177,
},
["Schattendämmertraumsäbler"] = {
424474,
},
["Winternachttraumsäbler"] = {
424476,
},
["Abendsonnetraumsäbler"] = {
424479,
},
["Morgenblütetraumsäbler"] = {
424482,
},
["Anu'relos, Wegweisung der Flamme"] = {
424484,
},
["Paladin Retribution 10.2 Class Set 2pc"] = {
424513,
},
["Boshafte Mondbestie"] = {
424534,
424535,
},
["Drache des drakonischen Gladiators"] = {
424539,
},
["Förmliche Kleidung des Himmelskapitäns"] = {
424542,
},
["Maskeradengewand des Himmelskapitäns"] = {
424544,
},
["Paladin Retribution 10.2 Class Set 4pc"] = {
424572,
},
["Braunfelliger stachliger Bakar"] = {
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
["Haltespulenbindung"] = {
424845,
},
["Traumfresser"] = {
424846,
},
["Wiederhergestelltes Traumlaub"] = {
425023,
},
["Q'onzus Feenfeder"] = {
425126,
},
["Gelöstes Element zurückgeben"] = {
425135,
},
["Erweckte Stabilität"] = {
425248,
},
["Vertrag: Traumwächter"] = {
425263,
425305,
425306,
425308,
},
["Blühender Launendrache"] = {
425338,
},
["Bon-Bombe!"] = {
425347,
},
["O.D.I.E.s Fernsteuerung"] = {
425399,
428367,
430206,
430227,
},
["Kriecherdrache des tiefgrünen Gladiators"] = {
425416,
},
["Unteroffizier Quaker"] = {
425454,
},
["Schnell wachsender Samen"] = {
425503,
},
["Nährende Präsenz"] = {
425579,
},
["Insigne der Traumwächter"] = {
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
["Bon-Bomben los!"] = {
425641,
},
["Wiege der Natur"] = {
425693,
},
["Lichtflasche"] = {
425813,
},
["Glühende Essenz"] = {
425838,
426327,
},
["[DND] Summon Magical Monument"] = {
425839,
},
["Atem des Traumes"] = {
425847,
},
["Vantusrune: Amirdrassil, Hoffnung des Traums"] = {
425914,
425915,
425916,
425954,
},
["Schlängelnder Kriecherdrache: Behaartes Kinn"] = {
425958,
},
["Grottendrache der Netherschwingen: Stachelbesetzter Kiefer"] = {
425959,
},
["Grottendrache der Netherschwingen: Kinntentakel"] = {
425961,
},
["Standarte der tiefgrünen Legende"] = {
425994,
},
["Verstärkung wiederhallender Ephemera"] = {
425996,
},
["Träumerei"] = {
426037,
},
["Blaulu"] = {
426060,
},
["Mal der schlafenden Schlummereule"] = {
426075,
},
["[DNT] Ping Ducks"] = {
426120,
436279,
},
["Schlüsselsteinkarte festlegen: Dämmerung des Ewigen: Galakronds Sturz"] = {
426122,
},
["Schlüsselsteinkarte festlegen: Dämmerung des Ewigen: Murozonds Erhebung"] = {
426123,
},
["Traumgeborener Skarabäus"] = {
426137,
},
["Traumhuf"] = {
426148,
},
["Ivy"] = {
426156,
},
["Memorie"] = {
426168,
},
["Erstellt eine Strähne einer Schlummereulenfeder"] = {
426169,
},
["Erstellt ein Mal der schlafenden Schlummereule"] = {
426172,
},
["Schläfchen"] = {
426187,
},
["Schlummers"] = {
426193,
},
["Chi-Ji, der Rote Kranich"] = {
437072,
437108,
},
["Glimmerons Größenwahn"] = {
426288,
},
["Kal'andu"] = {
426319,
},
["Feder der Freundschaft"] = {
426328,
},
["Gedeihender Traumhelm"] = {
426332,
426386,
},
["Mal der Umbramähne"] = {
426335,
},
["Samchen"] = {
426343,
},
["Mal des scharfäugigen Traumsäblers"] = {
426354,
},
["Staubit"] = {
426355,
},
["Schlafilet"] = {
426357,
},
["Atticas Höhlenfackel"] = {
443037,
},
["Festliche Socken"] = {
426377,
},
["Mal des immergrünen Traumsäblers"] = {
426426,
},
["Tiefgrüne Leine"] = {
426434,
426552,
},
["Mal der zobelschwarzen Traumkralle"] = {
426439,
},
["[DNT] Conversation Trigger"] = {
426440,
428754,
428755,
428756,
1227057,
},
["Mal der Traumkrallenmatriarchin"] = {
426455,
},
["Mal der erblühenden Traumkralle"] = {
426457,
},
["Schuppe des prismatischen Schnurrwelses"] = {
426459,
},
["Mal des tiefgrünen Borstenpetzes"] = {
426460,
},
["Pollenerfüllte Probe eines Borstenpetzpelzes"] = {
426462,
},
["Mal der lehmigen Umbraklaue"] = {
426465,
},
["Mal der verschneiten Umbraklaue"] = {
426473,
},
["Mal des üppigen Traumhirschs"] = {
426475,
},
["Mal des güldenen Traumhirschs"] = {
426476,
427956,
},
["Mal des qualmenden Traumhirschs"] = {
426477,
},
["Feder der lodernden Schlummereule"] = {
426478,
},
["Mal des überwinternden Runenbären"] = {
426483,
},
["Mondgesegnete Klaue"] = {
426485,
},
["Schnäuzchen"] = {
426539,
},
["Elmer"] = {
426540,
},
["Pinia"] = {
426544,
},
["Juniper"] = {
426545,
},
["Ersatzholostein"] = {
426620,
},
["[DNT] Flower Kill Credit"] = {
426646,
},
["Eulenpfosten"] = {
426679,
},
["Traumwächteremblem"] = {
426729,
427475,
428818,
428836,
428839,
428890,
428980,
},
["Geliehene Kamera"] = {
426767,
},
["Ringelschlangengötze"] = {
426827,
},
["Glimmender Beutel mit Traumwappen des Drachen"] = {
426882,
},
["Schimmernde Tasche mit Traumwappen des Wyrms"] = {
426937,
},
["Grüner Strauß mit Traumwappen des Aspekts"] = {
426939,
},
["Springfluttraumkralle"] = {
426955,
},
["Beutel mit Traumwappen des Drachen"] = {
426966,
},
["Ockerfarbene Traumkralle"] = {
427041,
},
["Schneeweiche Traumkralle"] = {
427043,
},
["Schlafi"] = {
427044,
},
["Roskas Windtotem"] = {
427046,
},
["Opportunist"] = {
427054,
},
["Ankh der Reinkarnation"] = {
427064,
443858,
},
["Fyr'alaths Umarmung"] = {
427075,
},
["Snorr"] = {
427104,
},
["Traumbinder, Webrahmen des großen Kreises"] = {
427110,
},
["Traumgespinst"] = {
427113,
},
["Xena, der wunderliche Schnurrwels"] = {
427125,
},
["Ensemble: Elegante Oberbekleidung der grünen Drachen"] = {
427129,
},
["Mondfischessenz"] = {
427130,
},
["Sonnenfischessenz"] = {
427134,
},
["Licht kanalisieren"] = {
1252131,
},
["Algarischer Alchemistenstein"] = {
427185,
432421,
},
["Truggeber"] = {
427222,
},
["Kraller"] = {
427224,
},
["Sternstreifer"] = {
427226,
},
["Roskas Erdtotem"] = {
427228,
},
["Grausamer Traumschnitzer"] = {
427265,
},
["Ouroborealische Halskette"] = {
427267,
},
["Improvisiertes Laubbett"] = {
427288,
},
["Mitzy"] = {
427289,
},
["Ensemble: Zierrat des scharlachroten Zeloten"] = {
427383,
},
["Tasche mit Traumwappen des Welpen"] = {
427431,
},
["Adaptive Kühlsalbe"] = {
427434,
},
["Karmin Glimmerpelz"] = {
427435,
},
["Tasche mit Traumwappen des Wyrms"] = {
427476,
},
["Mammyth"] = {
427546,
},
["Gedankenschwinge"] = {
427549,
},
["Roskas Feuertotem"] = {
427611,
428525,
},
["Alara'shinu"] = {
427676,
},
["Mini-Furorion"] = {
427682,
},
["Salaträumer"] = {
427724,
},
["Erbeutetes Andenken"] = {
427731,
},
["Herzsuchermanarochen"] = {
427777,
},
["Nur Augen für Euch"] = {
427779,
},
["Datumssimulationsmodulator beschwören"] = {
427782,
},
["Phiolen kombinieren"] = {
427813,
},
["Gebündeltes Mondlicht"] = {
427844,
},
["Erbeuteter Helm"] = {
427849,
},
["Mondbeeres Scherzartikel"] = {
427939,
},
["Amulett von Kevo ya Siti"] = {
427968,
},
["Wachpostenleuchtfeuer"] = {
427993,
},
["Juwelenbesetzter Kupferskarabäus"] = {
428005,
},
["Incognitro, das Unentzifferbare Teufelsrad"] = {
428013,
},
["Faden der Macht"] = {
428022,
443201,
443211,
443221,
452596,
452604,
452612,
452620,
},
["Mal der Borealtraumkralle"] = {
428045,
},
["Mal der Auroratraumkralle"] = {
428050,
},
["Majestätischer Goldskarabäus"] = {
428060,
},
["Juwelenbesetzter Saphirskarabäus"] = {
428062,
},
["Juwelenbesetzter Jadeskarabäus"] = {
428065,
},
["Hassgeschmiedetes Feuerrad"] = {
428067,
},
["Leerenfeuertodesrad"] = {
428068,
},
["Ensemble: Bürde der unerbittlichen Gerechtigkeit"] = {
428081,
},
["Ensemble: Set des Wüstenwandererfährtenlesers"] = {
428119,
},
["[DNT] Bomb Credit"] = {
428127,
},
["Omnisturm"] = {
428181,
},
["Ensemble: Plattenrüstung des Drachenverwüsters"] = {
428218,
},
["Ensemble: Plattenrüstung des Schuppenwächters"] = {
428222,
},
["Ensemble: Kettenrüstung des Drachenverwüsters"] = {
428234,
},
["Ensemble: Kettenrüstung des Schuppenwächters"] = {
428236,
},
["Ensemble: Lederrüstung des Drachenverwüsters"] = {
428240,
},
["Ensemble: Lederrüstung des Schuppenwächters"] = {
428246,
},
["Ensemble: Stoffrüstung des Drachenverwüsters"] = {
428247,
},
["Ensemble: Stoffrüstung des Schuppenwächters"] = {
428248,
},
["[DNT] Big Relax Kill Credit"] = {
428251,
},
["Arsenal: Stachelhammer des Drachenverwüsters"] = {
428262,
},
["Arsenal: Keule des Drachenverwüsters"] = {
428260,
},
["Arsenal: Messer des Drachenverwüsters"] = {
428264,
},
["Arsenal: Kriegsgleve des Drachenverwüsters"] = {
428265,
},
["Arsenal: Axt des Drachenverwüsters"] = {
428270,
},
["Arsenal: Schild des Drachenverwüsters"] = {
428272,
},
["Arsenal: Stangenwaffe des Drachenverwüsters"] = {
428274,
},
["Arsenal: Großschwert des Drachenverwüsters"] = {
428275,
},
["Arsenal: Stab des Drachenverwüsters"] = {
428277,
},
["Arsenal: Schildhandwaffe des Drachenverwüsters"] = {
428286,
},
["Arsenal: Zauberstab des Drachenverwüsters"] = {
428287,
},
["Arsenal: Schusswaffe des Drachenverwüsters"] = {
428289,
},
["Arsenal: Schusswaffe des Schuppenwächters"] = {
428301,
},
["Arsenal: Zauberstab des Schuppenwächters"] = {
428302,
},
["Arsenal: Schildhandwaffe des Schuppenwächters"] = {
428305,
},
["Arsenal: Stab des Schuppenwächters"] = {
428306,
},
["Arsenal: Großschwert des Schuppenwächters"] = {
428308,
},
["Arsenal: Stangenwaffe des Schuppenwächters"] = {
428311,
},
["Arsenal: Schild des Schuppenwächters"] = {
428313,
},
["Arsenal: Axt des Schuppenwächters"] = {
428315,
},
["Arsenal: Kriegsgleve des Schuppenwächters"] = {
428318,
},
["Arsenal: Dolch des Schuppenwächters"] = {
428319,
},
["Arsenal: Streitkolben des Schuppenwächters"] = {
428321,
},
["Arsenal: Keule des Schuppenwächters"] = {
428322,
},
["Arsenal: Kurzschwert des Schuppenwächters"] = {
428323,
},
["Erbeutete Kerze"] = {
428379,
453791,
},
["Bandage des Zeitläufers"] = {
428448,
},
["Arsenal: Sturmhämmer des Sturmreiters"] = {
428460,
},
["Rose der Romantik"] = {
428495,
},
["Feder des roten Rauchmondes"] = {
428622,
},
["Omen enthüllen"] = {
428667,
},
["Arsenal: Flüsternde Tempelklingen"] = {
428681,
},
["Schlummerfrucht werfen"] = {
428702,
},
["Ensemble: Erbe der Draenei"] = {
428734,
},
["Glut der Kameradschaft"] = {
428736,
},
["Göttliche Gebetsperlen"] = {
428768,
},
["Skarabäuspanzer"] = {
428788,
},
["Gigantifizierer"] = {
428791,
},
["Keine Zeit zu verlieren"] = {
428803,
},
["Rose der Freundschaft"] = {
428817,
},
["Rose der Reinheit"] = {
428826,
},
["Rose der Freude"] = {
428827,
},
["Erdung"] = {
428854,
443957,
},
["Rose der Unabhängigkeit"] = {
428830,
},
["Rose der erfüllten Träume"] = {
428831,
},
["Rose der Tragödie"] = {
428832,
},
["Unheilige Lebenskraft"] = {
428921,
},
["Rune der Schattenbindung"] = {
429136,
},
["Konzentriertes weises Pergament"] = {
429137,
},
["Glyphe des Lunarchamäleons"] = {
429149,
},
["Das Lunarchamäleon"] = {
429141,
},
["[DNT] Normal Loot"] = {
429702,
},
["Erblühen des Sonnenwanderers"] = {
429214,
436465,
},
["Lebhafte Sporen"] = {
429225,
},
["Schild des Tüftlermeisters"] = {
429230,
436466,
},
["Geronnenes Genesaurierblut"] = {
429244,
},
["Wasserwünschelrutengehen"] = {
429257,
},
["Xeri'tacs Verteidigung"] = {
429267,
},
["Schneide des Arkanisten"] = {
429270,
436459,
},
["Träumendes Banner der Aspekte"] = {
429364,
},
["Siegesfeuer"] = {
429410,
436467,
},
["Tiele"] = {
429423,
},
["Ensemble: Erbe der Dunkelspeere"] = {
429468,
},
["Kürbishaken"] = {
429561,
},
["Erbeutete Schuhe"] = {
429656,
},
["Funken der Erweckung erzeugen"] = {
429921,
},
["Juwelenbesetztes Amulett des drakonischen Kämpfers"] = {
430055,
},
["Juwelensignet des drakonischen Kämpfers"] = {
430056,
},
["Widerstandsfähige Maske des drakonischen Kämpfers"] = {
430057,
},
["Widerstandsfähiger Brustharnisch des drakonischen Kämpfers"] = {
430058,
},
["Widerstandsfähige Beinkleider des drakonischen Kämpfers"] = {
430059,
},
["Widerstandsfähige Schulterpolster des drakonischen Kämpfers"] = {
430060,
},
["Widerstandsfähige Handschuhe des drakonischen Kämpfers"] = {
430061,
},
["Widerstandsfähige Stiefel des drakonischen Kämpfers"] = {
430062,
},
["Widerstandsfähige Gelenkbänder des drakonischen Kämpfers"] = {
430063,
},
["Widerstandsfähiger Gürtel des drakonischen Kämpfers"] = {
430064,
},
["Adamantgugel des drakonischen Kämpfers"] = {
430065,
},
["Adamantkettenpanzer des drakonischen Kämpfers"] = {
430066,
},
["Adamantgamaschen des drakonischen Kämpfers"] = {
430067,
},
["Adamantschulterklappen des ewigen Kämpfers"] = {
430068,
},
["Adamantstulpen des drakonischen Kämpfers"] = {
430069,
},
["Adamanttreter des drakonischen Kämpfers"] = {
430070,
},
["Adamantmanschetten des drakonischen Kämpfers"] = {
430071,
},
["Adamantgürtung des drakonischen Kämpfers"] = {
430072,
},
["Wildstoffumhang des drakonischen Kämpfers"] = {
430073,
},
["Wildstofftunika des drakonischen Kämpfers"] = {
430074,
},
["Wildstofftreter des drakonischen Kämpfers"] = {
430075,
},
["Wildstoffhandschuhe des drakonischen Kämpfers"] = {
430076,
},
["Wildstoffkapuze des drakonischen Kämpfers"] = {
430077,
},
["Wildstoffgamaschen des drakonischen Kämpfers"] = {
430078,
},
["Wildstoffschulterpolster des drakonischen Kämpfers"] = {
430079,
},
["Wildstoffschärpe des drakonischen Kämpfers"] = {
430080,
},
["Wildstoffbänder des drakonischen Kämpfers"] = {
430081,
},
["Drakoniumarmschützer des drakonischen Kämpfers"] = {
430082,
},
["Drakoniumbrustplatte des drakonischen Kämpfers"] = {
430083,
},
["Drakoniumstulpen des drakonischen Kämpfers"] = {
430084,
},
["Drakoniumbeinschützer des drakonischen Kämpfers"] = {
430085,
},
["Drakoniumhelm des drakonischen Kämpfers"] = {
430086,
},
["Drakoniumschulterstücke des drakonischen Kämpfers"] = {
430087,
},
["Drakoniumsabatons des drakonischen Kämpfers"] = {
430088,
},
["Drakoniumtaillenschutz des drakonischen Kämpfers"] = {
430089,
},
["Medaillon des drakonischen Kämpfers"] = {
430090,
},
["Inbrunstinsigne des drakonischen Kämpfers"] = {
430091,
},
["Emblem des drakonischen Kämpfers"] = {
430092,
},
["Stoffbrille des drakonischen Kämpfers"] = {
430093,
},
["Lederbrille des drakonischen Kämpfers"] = {
430094,
},
["Kettenbrille des drakonischen Kämpfers"] = {
430095,
},
["Plattenbrille des drakonischen Kämpfers"] = {
430096,
},
["Bleichborkes Ast"] = {
430142,
},
["Elementaren Schlick herstellen"] = {
430164,
},
["Erbeutetes Set"] = {
430190,
},
["Gilnearischer Streuner"] = {
430225,
},
["Erinnerungen an Gilneas"] = {
430265,
},
["Tiefenwahl"] = {
430308,
},
["Reparaturanweisungen"] = {
430351,
},
["Exquisites Liebesboot"] = {
430488,
},
["Standarte der drakonischen Legende"] = {
430508,
},
["Das Licht zeigen"] = {
430551,
},
["Algarischer Heiltrank"] = {
431416,
},
["Algarischer Manatrank"] = {
431418,
},
["Höhlenbewohnerschmaus"] = {
431419,
},
["Schlummerseelenserum"] = {
431422,
},
["Fassbier der schockierenden Offenbarungen"] = {
431432,
},
["Groteske Phiole"] = {
460074,
},
["Trank des felsenfesten Fokus"] = {
431914,
},
["Fronttrank"] = {
431925,
},
["Gemäßigter Trank"] = {
431932,
},
["Trank des wiedergeborenen Geparden"] = {
431941,
},
["Fläschchen gemäßigter Aggression"] = {
431971,
},
["Fläschchen gemäßigter Schnelligkeit"] = {
431972,
},
["Fläschchen gemäßigter Vielseitigkeit"] = {
431973,
},
["Fläschchen gemäßigter Meisterschaft"] = {
431974,
},
["Fläschchen des alchemistischen Chaos"] = {
432021,
},
["Boshaftes Fläschchen der klassischen Geister"] = {
430607,
432403,
},
["Boshaftes Fläschchen der Ehre"] = {
430608,
432430,
},
["Boshaftes Fläschchen der Abrisskugel"] = {
430611,
432452,
},
["Fläschchen rettender Barmherzigkeit"] = {
432473,
},
["Phiole der geballten Genialität"] = {
432306,
},
["Phiole des klaren Blicks"] = {
432265,
},
["Phiole der verbesserten Beidhändigkeit"] = {
432304,
},
["Phiole der reichhaltigen Jahreszeiten"] = {
432286,
},
["Abgrundruferhorn"] = {
430760,
},
["Auebrys Fernbüchse"] = {
460610,
},
["Exgis Gizmo"] = {
430801,
},
["Spieltisch beschwören"] = {
430884,
},
["Glaspupille werfen"] = {
430921,
},
["Create Item and Kill Credit [DNT]"] = {
431009,
},
["Deckenfeger"] = {
431013,
},
["Wilde Karte spielen"] = {
431019,
},
["Rosa Glanzexplosionen werfen"] = {
431058,
},
["[DNT] Starter Pirate Gear - Health Poition"] = {
431140,
},
["[DNT] Kill Credit - Orders"] = {
431153,
},
["Jägerklassenset 10.2, Treffsicherheit, 2 Teile"] = {
431168,
},
["Jägerklassenset 10.2, Treffsicherheit, 4 Teile"] = {
431172,
},
["Drakonische Belobigung"] = {
431284,
},
["Ensemble: Schattenbannornat des Schreckenslords"] = {
431325,
},
["Ensemble: Giftbannornat des Schreckenslords"] = {
431326,
},
["Ensemble: Gewand der Liebeshexe"] = {
431329,
},
["Ensemble: Gewand der Himmelshexe"] = {
431330,
},
["Ensemble: Gewand der Zwielichthexe"] = {
431331,
},
["Ausgefuchstes Freundchen"] = {
431357,
},
["Gleitender Himmelsfuchs"] = {
431359,
},
["Zwielichthimmelsstreuner"] = {
431360,
},
["Vorsichtig auftreten"] = {
431424,
},
["Luchsleine"] = {
431465,
},
["Manasphäre"] = {
431501,
432730,
432737,
432744,
},
["Erbeuteter Krug"] = {
431553,
},
["Endlose Möglichkeiten"] = {
431709,
},
["Umhang des ewigen Potenzials"] = {
431760,
},
["Behauen"] = {
1269612,
1269618,
1269620,
1269621,
1269622,
1306484,
1306485,
},
["Tasche mit erweckten Wappen des Wyrms"] = {
431789,
},
["Gähnender Korb mit erweckten Wappen des Aspekts"] = {
431857,
},
["Rastloser Beutel mit erweckten Wappen des Drachen"] = {
431859,
},
["Lebhafte Tasche mit erweckten Wappen des Wyrms"] = {
431867,
},
["[DNT] Item Purchase Check"] = {
431869,
},
["[DNT] Starter Pirate Gear - Consumable"] = {
431882,
},
["Feiner seidiger Sonnenschirm"] = {
431949,
},
["Kompassrose"] = {
431992,
},
["Feiner jadegrüner Sonnenschirm"] = {
431994,
},
["Feiner blutroter Sonnenschirm"] = {
431998,
},
["Feiner ebenholzschwarzer Sonnenschirm"] = {
432001,
},
["Buch lesen"] = {
1301850,
},
["Arsenal: Himmelsgeborene Quel'Serrar-Klingen"] = {
432347,
},
["Zum letzten Szenarioschritt springen"] = {
432350,
},
["Entflammender Schrecken"] = {
432438,
433360,
},
["Edler fliegender Teppich"] = {
432455,
},
["Schlüsselhälften zusammensetzen"] = {
432471,
},
["Sarge"] = {
432486,
},
["Sengende Axt"] = {
432490,
432752,
432754,
432756,
},
["Entenverkleidung"] = {
432494,
436280,
},
["Boshaftes Fläschchen des manifestierten Jähzorns"] = {
432497,
},
["Explosive Krähenfüße"] = {
432541,
432759,
432762,
432764,
},
["In die Schatten verschwinden"] = {
432547,
432765,
432766,
432767,
},
["Majestätischer Azurpfau"] = {
432558,
},
["Strahlender Sonnenpfau"] = {
432562,
},
["Funkelnder Zwielichtpfau"] = {
432564,
},
["Feengestalt"] = {
432594,
432768,
432769,
432770,
},
["Tonschuppenhornschreiter"] = {
432610,
},
["Nelli"] = {
432844,
},
["Algarischen Fläschchenkessel vorbereiten"] = {
432877,
432878,
432879,
},
["Buggsy"] = {
432888,
},
["Grimoire des uralten Beobachters"] = {
432954,
},
["Da stimmt was nicht"] = {
433648,
},
["Grimoire des Schreckenstyrannen"] = {
433076,
},
["Grimoire des Blutrauschtyrannen"] = {
433077,
},
["Grimoire des Teufelsschlägertyrannen"] = {
433081,
},
["Grimoire des Netherwandlertyrannen"] = {
433083,
},
["Herziges Entchen"] = {
433085,
},
["Bienatrix"] = {
433098,
},
["Eitrig"] = {
433649,
},
["Erbeutetes Erz"] = {
433179,
},
["Hearthstone-Karte: Scharlachrote Fanatikerin"] = {
433197,
},
["Hearthstone-Karte: Schattenwort: Ruin"] = {
433202,
},
["Wilde blaue Kampfschildkröte"] = {
433281,
},
["Algarischen Trankkessel vorbereiten"] = {
433292,
433293,
433294,
},
["Hearthstone-Karte: Eiswindyeti"] = {
433298,
},
["Hearthstone-Karte: Hinterhofstreuner"] = {
433299,
},
["Hearthstone-Karte: Hüterin des Hains"] = {
433300,
},
["Hearthstone-Karte: Monstrosität"] = {
433302,
},
["Hearthstone-Karte: Arkangolem"] = {
433303,
},
["Hearthstone-Karte: Urtum der Lehren"] = {
433304,
},
["Hearthstone-Karte: Hogger"] = {
433305,
},
["Hearthstone-Karte: Baron Geddon"] = {
433306,
},
["Hearthstone-Karte: Segen der Könige"] = {
433307,
},
["Hearthstone-Karte: Arkane Geschosse"] = {
433309,
},
["Hearthstone-Karte: Arkane Explosion"] = {
433310,
},
["Hearthstone-Karte: Arkaner Schuss"] = {
433311,
},
["Hearthstone-Karte: Pyroschlag"] = {
433312,
},
["Hearthstone-Karte: Blizzard"] = {
433313,
},
["Hearthstone-Karte: Rechtschaffenheit"] = {
433314,
},
["Hearthstone-Karte: Vorbereitung"] = {
433315,
},
["Hearthstone-Karte: Geladener Teufelssaurier"] = {
433316,
},
["Hearthstone-Karte: Tanzt, Insekt!"] = {
433317,
},
["Ensemble: Lavendelkollektion des Frühlingsfeiernden"] = {
433352,
},
["Grimoire des verdammten Beobachters"] = {
433451,
},
["Grimoire des eifernden Beobachters"] = {
433452,
},
["Grimoire des managesättigten Beobachters"] = {
433456,
},
["Grimoire des düsteren Beobachters"] = {
433467,
},
["Grimoire des geplagten Beobachters"] = {
433468,
},
["Grimoire des flüsternden Beobachters"] = {
433469,
},
["Decor Item Test"] = {
433476,
},
["Erbeutete Fackel"] = {
433500,
436338,
440810,
},
["Grimoire des xorothianischen Dunkelblicks"] = {
433532,
},
["Grimoire des eredathianischen Dunkelblicks"] = {
433533,
},
["Grimoire des abgründigen Dunkelblicks"] = {
433534,
},
["Grimoire des rissglühenden Dunkelblicks"] = {
433535,
},
["Hearthstone-Karte: Cairne Bluthuf"] = {
433543,
},
["Kristallisierung"] = {
453250,
},
["Vollgespritzt!"] = {
433651,
},
["Faden des kritischen Treffers"] = {
433609,
443197,
443207,
443216,
452599,
452607,
452615,
463469,
},
["Faden des Tempos"] = {
433610,
443195,
443205,
443214,
452593,
452601,
452609,
452617,
},
["Faden des Lebensraubs"] = {
433611,
443194,
443204,
443213,
452594,
452602,
452610,
452618,
},
["Faden der Meisterschaft"] = {
433612,
443193,
443202,
443212,
452595,
452603,
452611,
452619,
},
["Faden der Geschwindigkeit"] = {
433613,
443200,
443210,
443220,
452623,
452624,
452625,
452626,
},
["Faden der Ausdauer"] = {
433614,
443199,
443209,
443218,
452597,
452605,
452613,
452621,
},
["Faden der Vielseitigkeit"] = {
433615,
443198,
443208,
443217,
452598,
452606,
452614,
452622,
},
["Ensemble: Lavendelkleidung des Frühlingsfeiernden"] = {
433644,
},
["Erbeuteter Schatz"] = {
433659,
436108,
436238,
436250,
},
["Roskas Wassertotem"] = {
433676,
},
["Gnomisches Gravitationssprungbrett"] = {
433793,
},
["Beutel mit erweckten Wappen des Drachen"] = {
433790,
},
["Reese"] = {
433791,
},
["Tasche mit erweckten Wappen des Welpen"] = {
433800,
},
["Hap'he"] = {
433802,
},
["TEMP [DNT]"] = {
1217174,
},
["Ensemble: Set der Dunklen Waldläufergeneralin"] = {
433822,
},
["[DNT] Get Thread"] = {
433916,
},
["Ein winziger Drachenkelch"] = {
433944,
},
["Heilumschlag anwenden"] = {
433951,
434045,
},
["Ein winziger Forscherhut"] = {
433972,
},
["Ein winziger Ohrenwärmer"] = {
433975,
},
["Hearthstone-Karte: Hand des Schutzes"] = {
434088,
},
["Abgefüllte Zeit"] = {
434134,
},
["Papageienleckerlis"] = {
434146,
},
["Arbeitsaufträge"] = {
434156,
},
["Uralte Drakonidensüßigkeit"] = {
434173,
},
["Seltsamer Schneemann"] = {
434228,
},
["Ewiges Panzerdon"] = {
434462,
},
["Boshafte Traumkralle"] = {
434470,
434477,
},
["Gediegener Bern"] = {
434536,
},
["Stahlfallen"] = {
434598,
434679,
434681,
434684,
},
["Anti-Fungus-Feuerbombe"] = {
434736,
},
["TBD Earthen DPS Trinket effect"] = {
434764,
},
["Hoppelchen"] = {
434792,
},
["Sternenbombe"] = {
434880,
435030,
435032,
435034,
},
["Testgegenstand A"] = {
434886,
434891,
},
["Testgegenstand B"] = {
434887,
434893,
},
["Entwanzerhut"] = {
434916,
},
["[DNT] Hold"] = {
474099,
},
["Phiole mit ätherischem Öl"] = {
435035,
435055,
},
["Goldener Diskus"] = {
435044,
},
["Mogudunstfackel"] = {
435082,
},
["Himmelswellenreiter"] = {
435084,
},
["Flinkes Windross"] = {
435103,
},
["Waldwindross"] = {
435107,
},
["Tagsturmwindross"] = {
435108,
},
["Gefiederter Windwellenreiter"] = {
435109,
},
["Marmorqilen"] = {
435118,
},
["Luxuriöser Reitkranich"] = {
435124,
},
["Tropischer Reitkranich"] = {
435125,
},
["Silberner Reitkranich"] = {
435126,
},
["Rosenreitkranich"] = {
435127,
},
["Bleicher Reitkranich"] = {
435128,
},
["Verschneite Reitziege"] = {
435131,
},
["Kleine rote Reitziege"] = {
435133,
},
["Blutiger Himmelskreischer"] = {
435145,
},
["Nachtpterrorschwinge"] = {
435146,
},
["Jadepterrordax"] = {
435147,
},
["Kobaltkoloss"] = {
435149,
},
["Teufelseisenkoloss"] = {
435150,
},
["Violetter Shado-Pan-Reittiger"] = {
435153,
},
["Flussläufermushan"] = {
435160,
},
["Fahles Mushan"] = {
435161,
},
["Kristallisiertes Licht"] = {
435228,
},
["Bemerkenswerter Blasphemit"] = {
435230,
},
["Freywind entfesseln"] = {
435273,
435773,
},
["Raureifpfeil"] = {
435276,
435288,
435290,
435295,
},
["Ensemble: Gleißende Bürde der unerbittlichen Gerechtigkeit"] = {
435299,
},
["Ensemble: Monderleuchtete Bürde der unerbittlichen Gerechtigkeit"] = {
435300,
},
["Gipfelblasphemit"] = {
435318,
},
["Flüchtiger Blasphemit"] = {
435319,
},
["Robuster Blutstein"] = {
435320,
},
["Kognitiver Blutstein"] = {
435321,
},
["Entschlossener Blutstein"] = {
435322,
},
["Gesiebter Höhlensand"] = {
435329,
},
["Ominöser Energiekristall"] = {
435330,
},
["Elementarfokuslinse"] = {
435331,
461177,
},
["Prismatischer Nullstein"] = {
435332,
435992,
},
["Eingefangenes Sternenlicht"] = {
435333,
460521,
},
["Hervorragende Juweliersfassung"] = {
435334,
438737,
},
["Saat von Khaz Algar pflanzen"] = {
435343,
},
["Extravagante Kopflupe"] = {
435372,
},
["Kristall des Verzauberers"] = {
435374,
},
["Schriftartprüfer des Fälschers"] = {
435376,
},
["Brille des Schriftstellers"] = {
435378,
},
["Bindung der Bindung"] = {
435382,
},
["Gebrochenes Edelsteinmedaillon"] = {
435383,
},
["Siegel des Algariwettkämpfers"] = {
435386,
},
["Amulett des Algariwettkämpfers"] = {
435387,
},
["Gedenkstein"] = {
435389,
435792,
},
["Verschönerungsiris"] = {
435391,
435608,
},
["Kubischer Blasphemit"] = {
435392,
},
["Ewig brennende Laterne"] = {
435473,
},
["Abgrundfalle"] = {
435475,
440771,
},
["Flöte des Fungusfreunds"] = {
435479,
},
["Seidenkettenweber"] = {
435482,
},
["Serum der zügellosen Kampfeslust"] = {
438592,
},
["Mixtur: Kuss des Todes"] = {
435493,
},
["Schattenbindendes Ritualmesser"] = {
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
["Kaffeduftkerze"] = {
435882,
},
["[DNT] Purchase Buckle"] = {
436007,
},
["Ketten des Jägers"] = {
436031,
436211,
436229,
436240,
},
["Bindung der Bindung binden"] = {
436085,
},
["Bindungssegen"] = {
436132,
},
["Dreckbersterhacke"] = {
436133,
},
["Phiole mit Aggressionspheromonen"] = {
436176,
},
["Giftige Schollenschelle"] = {
436254,
436308,
436310,
436312,
},
["Edelsteine kombinieren"] = {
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
["Erinnerung an Rache"] = {
436583,
436585,
},
["Goblinhaftraketen"] = {
436603,
},
["Der Strauchdieb"] = {
436626,
},
["Testgegenstand C"] = {
436651,
},
["Spinnlingköder"] = {
436717,
},
["Gebrochene Edelsteine"] = {
436869,
},
["Play Convo [DNT]"] = {
468254,
},
["Lebenssturm"] = {
437014,
437016,
},
["[DNT] Portal to the Windward Isle"] = {
437035,
},
["Schattenblinder Barsch"] = {
437097,
},
["Kapitän Fasshaxes Kanonade"] = {
437110,
},
["Polly Roger"] = {
437162,
},
["Hühnerparade"] = {
437263,
},
["Elemente verwandeln"] = {
437495,
438489,
},
["Blubbi"] = {
437600,
},
["Glamrok"] = {
437601,
},
["Heilsturzsignalleuchtfeuer"] = {
437628,
},
["Entenverkleidungsspielzeug"] = {
437726,
},
["Erbeuteter Sprengstoff"] = {
437759,
},
["Schlachttruhe"] = {
437770,
},
["Schwarze Entenverkleidung freischalten"] = {
437903,
},
["Braune Entenverkleidung freischalten"] = {
437910,
},
["Stockentenverkleidung freischalten"] = {
437911,
},
["Rosa Entenverkleidung freischalten"] = {
437967,
},
["Weiße Entenverkleidung freischalten"] = {
437970,
},
["Gelbe Entenverkleidung freischalten"] = {
437974,
},
["Ein winziger gefiederter Dreispitz"] = {
438055,
},
["Duftgranate"] = {
438274,
},
["Gesundheitsgebräu"] = {
438407,
},
["Erbeutete Vorräte"] = {
438517,
},
["Glücki"] = {
438543,
},
["Dunkles Warnschild"] = {
438546,
},
["Griff des Zeitläufers"] = {
438570,
},
["Draenischer Holostein"] = {
438606,
},
["Sturmfeste Schaluppe"] = {
438619,
},
["Ensemble: Zerlumpte Rüstung des Gladiators"] = {
438746,
},
["Ensemble: Ramponierte Rüstung des Gladiators"] = {
438747,
},
["Horn der Erklärung"] = {
438753,
},
["Pukki"] = {
438775,
},
["[DNT] Push Socket Gem Tutorial"] = {
438882,
},
["[DNT] Socket Gem Tutorial Credit"] = {
438884,
},
["Stoffgamaschen des Algariwettkämpfers"] = {
438889,
},
["Stoffschulterpolster des Algariwettkämpfers"] = {
438890,
},
["Stofftreter des Algariwettkämpfers"] = {
438891,
},
["Stoffbänder des Algariwettkämpfers"] = {
438892,
},
["Stoffkapuze des Algariwettkämpfers"] = {
438893,
},
["Stoffhandschuhe des Algariwettkämpfers"] = {
438894,
},
["Stofftunika des Algariwettkämpfers"] = {
438895,
},
["Stoffschärpe des Algariwettkämpfers"] = {
438896,
},
["Stoffumhang des Algariwettkämpfers"] = {
438897,
},
["Lederstiefel des Algariwettkämpfers"] = {
438898,
},
["Lederbrustharnisch des Algariwettkämpfers"] = {
438899,
},
["Ledermaske des Algariwettkämpfers"] = {
438900,
},
["Lederschulterpolster des Algariwettkämpfers"] = {
438901,
},
["Ledergürtel des Algariwettkämpfers"] = {
438902,
},
["Lederbeinkleider des Algariwettkämpfers"] = {
438903,
},
["Lederhandschuhe des Algariwettkämpfers"] = {
438904,
},
["Ledergelenkbänder des Algariwettkämpfers"] = {
438905,
},
["Kettentreter des Algariwettkämpfers"] = {
438906,
},
["Kettenpanzer des Algariwettkämpfers"] = {
438907,
},
["Kettengugel des Algariwettkämpfers"] = {
438908,
},
["Kettenschulterklappen des Algariwettkämpfers"] = {
438909,
},
["Kettengurt des Algariwettkämpfers"] = {
438910,
},
["Kettengamaschen des Algariwettkämpfers"] = {
438911,
},
["Kettenstulpen des Algariwettkämpfers"] = {
438912,
},
["Kettenmanschetten des Algariwettkämpfers"] = {
438913,
},
["Plattenbrustpanzer des Algariwettkämpfers"] = {
438914,
},
["Plattensabatons des Algariwettkämpfers"] = {
438915,
},
["Plattenstulpen des Algariwettkämpfers"] = {
438916,
},
["Plattenhelm des Algariwettkämpfers"] = {
438917,
},
["Plattenschienbeinschützer des Algariwettkämpfers"] = {
438918,
},
["Plattenschulterstücke des Algariwettkämpfers"] = {
438919,
},
["Plattentaillenschutz des Algariwettkämpfers"] = {
438920,
},
["Plattenarmschützer des Algariwettkämpfers"] = {
438921,
},
["Stoffbrille des Algariwettkämpfers"] = {
438922,
},
["Lederbrille des Algariwettkämpfers"] = {
438923,
},
["Kettenbrille des Algariwettkämpfers"] = {
438924,
},
["Plattenbrille des Algariwettkämpfers"] = {
438925,
},
["Stoffarmschienen des Algariwettkämpfers"] = {
438926,
},
["Lederarmschienen des Algariwettkämpfers"] = {
438927,
},
["Kettenarmschienen des Algariwettkämpfers"] = {
438928,
},
["Plattenarmschienen des Algariwettkämpfers"] = {
438929,
},
["[DNT] Push Scrapping Tutorial"] = {
438978,
},
["Kill Credit: Improved Poultice Acquired [DNT]"] = {
439011,
},
["Erwachende Steinschwinge"] = {
439058,
},
["Erwachende Rubinschwinge"] = {
439060,
},
["Truppen zusammenrufen"] = {
439137,
},
["Reisender Wildling"] = {
439138,
},
["Vergängliches Stundenglas"] = {
439228,
},
["Beschleunigter Bronzestein"] = {
439229,
},
["Verlangsamender Chronograf"] = {
439230,
},
["Flüchtige Hypersphäre"] = {
439231,
},
["Synchroner Zeitstrang"] = {
439232,
},
["Den Schwarm rufen"] = {
1310082,
},
["Furchtloser Mut"] = {
439413,
},
["Verschlingende Rückstände"] = {
450905,
},
["Gierige Rückstände"] = {
450903,
},
["Ausgehungerte Rückstände"] = {
450904,
},
["Abschussgerät für Wachpostenleuchtfeuer"] = {
439572,
},
["Schwarzblutkerze"] = {
439819,
},
["Erbeuteter Kürbis A"] = {
439833,
441446,
},
["Erbeuteter Kürbis B"] = {
439839,
},
["Erbeuteter Kürbis C"] = {
439844,
},
["Einen alten Stiefel erbeutet"] = {
439855,
},
["Zweiköpfigen Höhlenbohrer beschwören"] = {
439898,
},
["König Gobbi beschwören"] = {
439994,
},
["Fantastische Maschine"] = {
440003,
},
["Staubige Haarbürste"] = {
440009,
},
["Großer Beutel mit Traumwappen des Drachen"] = {
440088,
},
["Große Tasche mit erweckten Wappen des Welpen"] = {
440103,
},
["Ein alter Stiefel"] = {
440230,
},
["Schubkarre"] = {
440244,
},
["Besen"] = {
440245,
},
["Zeitlose Schriftrolle der Intelligenz"] = {
440354,
},
["Zeitlose Schriftrolle der Seelenstärke"] = {
440355,
},
["Zeitlose Schriftrolle der Wildnis"] = {
440361,
},
["Zeitlose Schriftrolle des Schlachtrufs"] = {
440364,
},
["Zovaals Seelenfresser"] = {
440444,
},
["Schuppe der Erweckung"] = {
440537,
440572,
},
["Verfolgungsquest abschließen"] = {
440654,
},
["Nullstein kombinieren"] = {
440698,
},
["Gesammelte Bandagen"] = {
440729,
},
["Faden der Erfahrung"] = {
440831,
443196,
443206,
443215,
452592,
452600,
452608,
452616,
},
["Güte von Chi-Ji"] = {
440839,
},
["Zeitlose Schriftrolle des Chaos"] = {
440851,
},
["Zeitlose Schriftrolle der mystischen Macht"] = {
440852,
},
["Gebet der geläuterten Verzweiflung"] = {
440853,
},
["Gebet der geläuterten Zweifel"] = {
440854,
},
["Gebet der geläuterten Furcht"] = {
440855,
},
["Bringt mich ins Wasser"] = {
440905,
},
["Ensemble: Plattenrüstung des heiligen Rächers"] = {
440944,
},
["Ensemble: Seidengewand des abyssischen Kults"] = {
440946,
},
["Ensemble: Feurige Onyxuniform"] = {
440947,
},
["Ensemble: Ela'lothens Gewänder der Wiedergeburt"] = {
440948,
},
["Ensemble: Flammen des Ungläubigen der Aldrachi"] = {
440949,
},
["Ensemble: Gewand des Shado-Pan-Behüters"] = {
440950,
},
["Ensemble: Juwelen des verführerischen Rufs"] = {
440952,
},
["Ensemble: Trophäen des fanatischen Champions"] = {
440953,
},
["Ensemble: Eingewebtes seelengeschmiedetes Exoskelett"] = {
440954,
},
["Ensemble: Ornat des Sin'dorei-Magisters"] = {
440955,
},
["Ensemble: Schuppen des Goldhorters"] = {
440956,
},
["Ensemble: Tarnung des Schreckenswindjägers"] = {
440957,
},
["Ensemble: Unheil des Anhängers von Krag'wa"] = {
440958,
},
["Arsenal: Waffen des heiligen Rächers"] = {
440959,
},
["Arsenal: Geheimnisse des abyssischen Kults"] = {
440961,
},
["Arsenal: Feurige Onyxklingen"] = {
440962,
},
["Arsenal: Segen der Wiedergeburt"] = {
440963,
},
["Arsenal: Gleven des Ungläubigen der Aldrachi"] = {
440964,
},
["Arsenal: Arsenal des Shado-Pan-Behüters"] = {
440965,
},
["Arsenal: Instrumente des verführerischen Rufs"] = {
440966,
},
["Arsenal: Aggression des fanatischen Champions"] = {
440967,
},
["Arsenal: Eingewebte seelengeschmiedete Waffen"] = {
440968,
},
["Arsenal: Verzauberung des Sin'dorei-Magisters"] = {
440969,
},
["Arsenal: Schatz des Goldhorters"] = {
440970,
},
["Arsenal: Präferenz des Schreckenswindjägers"] = {
440971,
},
["Arsenal: Werkzeuge des Anhängers von Krag'wa"] = {
440973,
},
["Offensiv: Raureifpfeil"] = {
440983,
},
["Neruberpheromone"] = {
441023,
},
["Erbeutete Flasche"] = {
441031,
},
["Zeitlose Trommeln"] = {
441076,
},
["Phiole des Zeitläufers"] = {
441079,
},
["Zeitläufertrunk der Macht"] = {
441108,
},
["Zeitläufertrunk der Gesundheit"] = {
441109,
},
["Drachenleckerli"] = {
441117,
1225965,
},
["Bienen?"] = {
441148,
},
["Nostwins Gutschein"] = {
441154,
1225967,
},
["Schriftrolle der Beschwörung"] = {
441169,
},
["Rechtschaffene Raserei"] = {
441198,
441199,
},
["Heiliger Märtyrer"] = {
441209,
441210,
},
["Reparaturset"] = {
441251,
},
["Spitzhacke gravieren"] = {
441296,
},
["Unvergessener goldener Greif"] = {
441324,
},
["Unvergessener Windreiter"] = {
441325,
},
["Köstliches Ei"] = {
441330,
},
["Propaganda des Ordens der Nacht"] = {
441366,
},
["Arachnophobie-Modus"] = {
441437,
},
["Leckere Muschel"] = {
441443,
},
["Sack voller Gewürze"] = {
441444,
},
["Gesegneter Waffengriff"] = {
443743,
},
["Zuckende Rüstungsbänder"] = {
443902,
},
["Netzziehen"] = {
450901,
},
["Rémy-Steuerung"] = {
441563,
},
["Unvergessene Flusspfote"] = {
441643,
},
["Pheromongranate"] = {
441663,
},
["Stillsteinfroschfalle"] = {
441756,
},
["Bernpterrordax"] = {
441794,
},
["Schutzhelm"] = {
441807,
},
["Farbenfroher Strandstuhl"] = {
441839,
},
["Auge der Erweckung"] = {
441871,
},
["Funkenkäferglas"] = {
442106,
},
["Offensiv: Erdbrecher"] = {
441970,
},
["Offensiv: Feuerwirbel"] = {
441971,
},
["Offensiv: Heiliger Schild"] = {
441972,
},
["Offensiv: Manasphäre"] = {
441973,
},
["Offensiv: Sengende Axt"] = {
441974,
},
["Offensiv: Schneidende Winde"] = {
441975,
},
["Offensiv: Sternenbombe"] = {
441976,
},
["Offensiv: Giftige Schollenschelle"] = {
441978,
},
["Unterstützung: Explosive Krähenfüße"] = {
441979,
},
["Unterstützung: In die Schatten verschwinden"] = {
441980,
},
["Unterstützung: Feengestalt"] = {
441982,
},
["Unterstützung: Ketten des Jägers"] = {
441983,
},
["Unterstützung: Bebensprung"] = {
441984,
},
["Unterstützung: Wegstoßen"] = {
441985,
},
["Unterstützung: Schneewehe"] = {
441986,
},
["Unterstützung: Stahlfallen"] = {
441995,
},
["Unterstützung: Windhose"] = {
441996,
},
["Gegenstand: Abgefüllte Zeit"] = {
442057,
},
["Gegenstand: Rollfass"] = {
442070,
},
["Gegenstand: Hühnerparade"] = {
442071,
},
["Gegenstand: Gnomisches Gravitationssprungbrett"] = {
442072,
},
["Gegenstand: Goblinhaftraketen"] = {
442073,
},
["Gegenstand: Kapitän Fasshaxes Kanonade"] = {
442074,
},
["Gegenstand: Feuerstuhl"] = {
442075,
},
["Gegenstand: Papageienleckerlis"] = {
442076,
},
["Gegenstand: Manipulierte Truhe"] = {
442080,
},
["Gegenstand: Rauchbombe"] = {
442081,
},
["Gegenstand: Sturmfeste Schaluppe"] = {
442082,
},
["Gegenstand: Seltsamer Schneemann"] = {
442083,
},
["Gegenstand: Der Strauchdieb"] = {
442085,
},
["Erbeuteter Splitter"] = {
442093,
},
["Leuchtender Splitter"] = {
442136,
},
["Elementarextraktion"] = {
442171,
},
["Spritze des Besudlers"] = {
442205,
},
["Reaktive Spinnweben"] = {
442208,
},
["Drakonisches Banner der Aspekte"] = {
442240,
},
["Unvergessenes Konstrukt"] = {
442327,
},
["Unvergessene Brut"] = {
442337,
},
["Steingewölbemechanzug"] = {
442358,
},
["Blitzbollwerk"] = {
442371,
442404,
442407,
442411,
},
["Drakonischer Foliant der Erweckung"] = {
442401,
},
["Unterstützung: Blitzbollwerk"] = {
442413,
},
["Lauffeuerdocht"] = {
442429,
},
["Sturmarchon"] = {
442445,
442816,
442819,
442840,
442862,
},
["Kiste des Ver-tretbaren"] = {
442444,
},
["Aufstemmen"] = {
442490,
},
["Köder für Spiegelregenbogenfische"] = {
451523,
},
["Köder für stille Flussbarsche"] = {
451525,
},
["Köder für dornische Hechte"] = {
451526,
},
["Köder für Arathorhammerfische"] = {
451527,
},
["Köder für tosende Anglersucher"] = {
451528,
},
["Wildtierlockduft"] = {
442807,
},
["Überragender Wildtierköder"] = {
460482,
},
["Rachsüchtiger Feuergeist"] = {
442701,
},
["Ensemble: Wissen des scharlachfarbenen Erziehers"] = {
442753,
},
["Ensemble: Wissen des fliederfarbenen Erziehers"] = {
442754,
},
["Ensemble: Wissen des laubfarbenen Erziehers"] = {
442755,
},
["Ensemble: Wissen des kobaltfarbenen Erziehers"] = {
442756,
},
["Ensemble: Wissen des mitternächtlichen Erziehers"] = {
442757,
},
["Ensemble: Sandfarbene Alltagskleidung"] = {
442758,
},
["Ensemble: Weinrote Alltagskleidung"] = {
442759,
},
["Ensemble: Erdige Alltagskleidung"] = {
442760,
},
["Ensemble: Umbrabraune Alltagskleidung"] = {
442761,
},
["Ensemble: Taubengraue Alltagskleidung"] = {
442762,
},
["Ensemble: Eleganz des zinnoberroten Mäzens"] = {
442763,
},
["Ensemble: Eleganz des königlichen Mäzens"] = {
442764,
},
["Ensemble: Eleganz des tiefgrünen Mäzens"] = {
442765,
},
["Ensemble: Eleganz des himmlischen Mäzens"] = {
442766,
},
["Ensemble: Eleganz des höfischen Mäzens"] = {
442767,
},
["Ensemble: Schmuckstücke des vielseitigen Händlers"] = {
442768,
},
["Ensemble: Schmuckstücke des arkanen Händlers"] = {
442769,
},
["Ensemble: Schmuckstücke des kuriosen Händlers"] = {
442770,
},
["Ensemble: Schmuckstücke des sonderbaren Händlers"] = {
442771,
},
["Ensemble: Schmuckstücke des okkulten Händlers"] = {
442772,
},
["Ensemble: Khakifarbene Uniform des Arbeiters"] = {
442773,
},
["Ensemble: Ockerfarbene Uniform des Arbeiters"] = {
442774,
},
["Ensemble: Burgunderfarbene Uniform des Arbeiters"] = {
442775,
},
["Ensemble: Beigefarbene Uniform des Arbeiters"] = {
442776,
},
["Ensemble: Marineblaue Uniform des Arbeiters"] = {
442777,
},
["Ensemble: Gabe des geformten Kunsthandwerkers"] = {
442778,
},
["Ensemble: Gabe des verwobenen Kunsthandwerkers"] = {
442779,
},
["Ensemble: Gabe des begossenen Kunsthandwerkers"] = {
442780,
},
["Ensemble: Gabe des befleckten Kunsthandwerkers"] = {
442781,
},
["Ensemble: Gabe des verrußten Kunsthandwerkers"] = {
442782,
},
["Ensemble: Orientierung des safrangelben Kartografen"] = {
442783,
},
["Ensemble: Orientierung des meeresblauen Kartografen"] = {
442784,
},
["Ensemble: Orientierung des purpurroten Kartografen"] = {
442785,
},
["Ensemble: Orientierung des tiefvioletten Kartografen"] = {
442786,
},
["Ensemble: Orientierung des moosgrünen Kartografen"] = {
442787,
},
["Hochverehrtes Emblem der Irdenen"] = {
442792,
},
["Offensiv: Sturmarchon"] = {
442809,
},
["Kristalline Saat von Khaz-Algar pflanzen"] = {
442854,
},
["Verstrahlte Saat von Khaz-Algar pflanzen"] = {
442888,
},
["Sporenverschmolzene Saat von Khaz-Algar pflanzen"] = {
442889,
},
["Schlüsselsteinkarte festlegen: Priorat der Heiligen Flamme"] = {
442933,
},
["Schlüsselsteinkarte festlegen: Die Brutstätte"] = {
442934,
},
["Schlüsselsteinkarte festlegen: Das Steingewölbe"] = {
442935,
},
["Schlüsselsteinkarte festlegen: Stadt der Fäden"] = {
442936,
},
["Schlüsselsteinkarte festlegen: Ara-Kara, Stadt der Echos"] = {
442938,
},
["Schlüsselsteinkarte festlegen: Dunkelflammenspalt"] = {
442939,
},
["Schlüsselsteinkarte festlegen: Die Morgenbringer"] = {
442940,
},
["Schlüsselsteinkarte festlegen: Metbrauerei Glutbräu"] = {
442941,
},
["Patrouillenfackel"] = {
442962,
},
["Magischer Mulch"] = {
443019,
1223396,
},
["Verzauberter Mulch"] = {
443023,
1223395,
},
["Machterfüllter Mulch"] = {
443024,
1223394,
},
["[DNT] Set Thread Count to Expected"] = {
443104,
},
["Abyssische Maßlosigkeit"] = {
443124,
},
["Mandat der verrückten Königin"] = {
443128,
},
["Miesen Helfer freischalten"] = {
443153,
},
["Schneekugelyeti freischalten"] = {
443161,
},
["Winzigen Schneemann freischalten"] = {
443164,
},
["Babygriesgram freischalten"] = {
443165,
},
["Gallertartige Salbe"] = {
443241,
},
["Brodelndes Elixier"] = {
443242,
},
["Übelriechender Trank"] = {
443243,
},
["Energiegeladene Sturmkrähenfeder"] = {
460469,
},
["Siegel der algarischen Einigkeit"] = {
443378,
},
["Entropischer Skardynkern"] = {
443380,
},
["Glutbräukrug"] = {
446648,
},
["Schicksalsgewobene Nadel"] = {
443384,
},
["Gefräßiger Honigbrummer"] = {
448904,
},
["Locus der Macht"] = {
443417,
443426,
},
["Synergetischer Gebräuterialisator"] = {
443393,
},
["Skarmoraksplitter"] = {
443407,
443409,
},
["Zahnradbumerangwerfer"] = {
443411,
},
["Symphonie des Schrottsängers"] = {
443414,
},
["Zuwachs des Obersten Sprechers"] = {
443415,
462035,
},
["Gebet des geläuterten Zorns"] = {
443455,
},
["Gebet des geläuterten Stolzes"] = {
443456,
},
["Gebet des geläuterten Hasses"] = {
443457,
},
["Gebet der geläuterten Gewalt"] = {
443483,
},
["Schlüsselsteinkarte festlegen: Grim Batol"] = {
443501,
},
["Flammenfluss 7000"] = {
443513,
},
["Pfeife des Kerzenleiters"] = {
443525,
},
["Verziertes Lohenzarwachs"] = {
443527,
},
["Stichel des Kerzenkönigs"] = {
443529,
462044,
},
["Fragment der Dunkelheit"] = {
443530,
},
["Anstachelndes Licht"] = {
443531,
},
["Foliant der Hingabe des Lichts"] = {
443533,
443535,
},
["Explodierender Lichtsplitter"] = {
443536,
450916,
},
["Leerenpaktstein"] = {
443537,
},
["Ermächtigender Kristall von Anub'ikkaj"] = {
443538,
},
["Mereldars Tribut"] = {
450561,
450641,
},
["Kokonbrut von Ara-Kara"] = {
443541,
},
["Aggressionsablenkungsmodul"] = {
443544,
},
["Endlose Schwarmdrüse"] = {
443545,
},
["Edikt des Ernters"] = {
451055,
},
["Erdrückende Ansprache"] = {
443552,
},
["Doppelfangbesteck"] = {
443556,
450044,
},
["Zähflüssiges Koaglam"] = {
443557,
},
["Geronnene Membran"] = {
443558,
},
["Rankendes Mixtorium"] = {
443559,
},
["Steingebundene Laterne"] = {
443570,
453265,
},
["Bezaubernder Kurier"] = {
443660,
},
["Heilige Kerze"] = {
443688,
},
["Toxischer Sieg"] = {
443689,
},
["Nebelbestiensucher"] = {
443721,
},
["Vereinigende Glut"] = {
443735,
},
["Funke von Beledar"] = {
443736,
},
["Ritualflamme"] = {
443737,
},
["Verfinsternde Dunkelheit"] = {
443760,
},
["Windwirker"] = {
443770,
443787,
},
["Freyas Nahrung"] = {
443814,
},
["Krähenfedergelenkbänder"] = {
443949,
},
["Klauen des grollenden Donners"] = {
443950,
},
["Gürtelschnalle der fleißigen Biene"] = {
443958,
},
["Verstärkte Borstenflieger"] = {
443960,
},
["Heilige Brigade"] = {
450964,
},
["[DNT] Deviate Fish Buff Randomizer"] = {
444025,
},
["Lähmungsheilserum verabreichen"] = {
451574,
},
["Vertrag des Leerenschnitters"] = {
444067,
},
["Armschienen der vordringenden Dunkelheit"] = {
444068,
},
["Schnalle des Adrenalinschubs"] = {
444070,
},
["Watstiefel der vereinigenden Flamme"] = {
444071,
},
["Geheiligter Handschutz des Fackelträgers"] = {
444073,
},
["Sturmgebundenes Aufwertungsset"] = {
444102,
},
["Aufwertungsset des Verteidigers"] = {
444103,
},
["Hut des nerubischen Alchemisten"] = {
444106,
},
["Schürze des irdenen Schmiedemeisters"] = {
444108,
},
["Stulpen des aufgeladenen Schrottmeisters"] = {
444111,
},
["Bündel des steingebundenen Kräuterkundlers"] = {
444113,
},
["Deckung des irdenen Juweliers"] = {
444115,
},
["Kittel des Arathilederverarbeiters"] = {
444117,
},
["Bündel des Tiefenfährtenlesers"] = {
444119,
},
["Kappe des Tiefenfährtenlesers"] = {
444121,
},
["Donnernde Trommeln"] = {
444257,
},
["Unermüdliche Willenskraft"] = {
444136,
444137,
},
["Warpklinge der Leerenschnitterin"] = {
444135,
},
["Vantusrune: Palast der Nerub'ar"] = {
458642,
458674,
458694,
},
["Mischrute des geduldigen Alchemisten"] = {
444207,
},
["Beschriftetes Nudelholz"] = {
444209,
},
["Vertrag: Der Konvent der Tiefen"] = {
444217,
454934,
454935,
454936,
},
["Vertrag: Arathi von Heilsturz"] = {
444218,
454937,
454938,
454939,
},
["Vertrag: Die Durchtrennten Fäden"] = {
444219,
454940,
454941,
454942,
},
["Vertrag: Rat von Dornogal"] = {
444220,
454931,
454932,
454933,
},
["Algarisches Schreiben der Genialität"] = {
444229,
},
["Algarisches Schreiben des Einfallsreichtums"] = {
444230,
},
["Algarisches Schreiben der Mehrfachherstellung"] = {
444231,
},
["Algarisches Schreiben der Herstellungsgeschwindigkeit"] = {
444232,
},
["Algarisches Schreiben der Finesse"] = {
444233,
},
["Algarisches Schreiben der Wahrnehmung"] = {
444234,
},
["Algarisches Schreiben der Gewandtheit"] = {
444235,
},
["Beißwerkzeug des besudelten Behemoths"] = {
444258,
},
["Verdauungsgift"] = {
444264,
},
["Kompass der Familie Bronzebart"] = {
444265,
444266,
},
["Kriechendes Koagulum"] = {
444271,
444282,
},
["Lampenanzünderfeuerwaffe"] = {
444274,
},
["Grausame Spritze"] = {
444276,
452839,
},
["Autorität des Schwarmfürsten"] = {
444292,
},
["Medaillon des Algariwettkämpfers"] = {
444336,
},
["Inbrunstinsigne des Algariwettkämpfers"] = {
444337,
},
["Emblem des Algariherausforderers"] = {
444338,
},
["Ätzendes Himmelsschreckenorgan"] = {
444488,
},
["Von Säure verunstaltet"] = {
444489,
},
["Honigdrohnensauger"] = {
444491,
},
["Schutz der Errettung"] = {
444621,
445055,
},
["Opfergaben kombinieren"] = {
444691,
},
["Tod herbeirufen"] = {
444700,
},
["Blubberndes Wachs"] = {
444755,
},
["Flüsternder Sterngucker"] = {
456158,
},
["Arathorhammerfisch"] = {
456584,
},
["Redundant Update Zone Auras, Phase Shift, and Interactions"] = {
444913,
},
["Rand des Wahnsinns"] = {
444977,
444982,
},
["Netz des Meisterspions"] = {
444958,
444959,
},
["Ovi'nax' quecksilbriges Ei"] = {
445066,
},
["Sushiteller"] = {
457302,
},
["Beledars Schatz"] = {
445108,
},
["Kaiserinnenabschied"] = {
445109,
},
["Narrentafel"] = {
445110,
},
["Fremdlingsproviant"] = {
445111,
},
["Festmahl des göttlichen Tags"] = {
445112,
457283,
},
["Festmahl der Mitternachtsmaskerade"] = {
445113,
457285,
},
["Alles-im-Eintopf"] = {
445115,
455960,
},
["Imbissmahl"] = {
457301,
},
["Detonationsladung der Arathi"] = {
445165,
},
["Sik'rans endloses Arsenal"] = {
445203,
447970,
},
["Teufelszapfenbeschuss"] = {
445245,
},
["Sturmreiterfuror"] = {
445317,
},
["Öl der Anmut Beledars"] = {
451925,
451926,
451927,
},
["Strahlendes Tempo"] = {
445320,
},
["Stärke des Eingeschworenen"] = {
445321,
},
["Intelligenz des Rates"] = {
445322,
},
["Runenverzierte Nullsteinrute"] = {
445323,
462040,
},
["Gesang des gepanzerten Lebensraubs"] = {
445325,
},
["Illusorische Verzierung: Kristall"] = {
445327,
},
["Algarische Finesse"] = {
445328,
},
["Gesang der gepanzerten Geschwindigkeit"] = {
445330,
},
["Autorität der Luft"] = {
445331,
},
["Kristallines Strahlen"] = {
445333,
},
["Gesang der gepanzerten Vermeidung"] = {
445334,
},
["Marsch der Kavallerie"] = {
445335,
},
["Autorität der Stürme"] = {
445336,
},
["Illusorische Verzierung: Schatten"] = {
445337,
},
["Manaöl der Algari"] = {
451869,
451873,
451874,
},
["Autorität der strahlenden Macht"] = {
445339,
},
["Schimmernde Vielseitigkeit"] = {
445340,
},
["Autorität der Tiefen"] = {
445341,
},
["Flüstern der seidenen Vermeidung"] = {
445344,
},
["Öl der tiefen Gifte"] = {
445346,
451882,
451901,
451902,
},
["Verzaubertes runenverziertes Heroldswappen"] = {
445347,
},
["Flüstern des seidenen Lebensraubs"] = {
445348,
},
["Strahlende Vielseitigkeit"] = {
445349,
},
["Hartnäckigkeit des Eingeschworenen"] = {
445351,
},
["Beweglichkeit des Sturmreiters"] = {
445353,
},
["Verzaubertes vergoldetes Heroldswappen"] = {
445354,
},
["Schimmernder kritischer Trefferwert"] = {
445358,
},
["Verfluchte Meisterschaft"] = {
445359,
},
["Illusorische Verzierung: Runen"] = {
445360,
},
["Algarische Gewandtheit"] = {
445364,
},
["Marsch des Spähers"] = {
445368,
},
["Flüstern der seidenen Geschwindigkeit"] = {
445373,
},
["Flüstern des gepanzerten Lebensraubs"] = {
445374,
},
["Strahlende Meisterschaft"] = {
445375,
},
["Flüstern der gepanzerten Geschwindigkeit"] = {
445376,
},
["Algarische Genialität"] = {
445378,
},
["List des Rates"] = {
445379,
},
["Algarische Wahrnehmung"] = {
445380,
},
["Schimmernde Meisterschaft"] = {
445381,
},
["Freudenzauber - Irdene"] = {
445382,
},
["Verfluchte Vielseitigkeit"] = {
445383,
},
["Schimmerndes Tempo"] = {
445384,
455488,
},
["Steingebundene Kunstfertigkeit"] = {
445385,
},
["Gesang der geflügelten Anmut"] = {
445386,
},
["Strahlender kritischer Treffer"] = {
445387,
},
["Verfluchtes Tempo"] = {
445388,
},
["Gesang der grabenden Schnelligkeit"] = {
445389,
},
["Flüstern der gepanzerten Vermeidung"] = {
445392,
},
["Gesang der räuberischen Fangzähne"] = {
445393,
},
["Verfluchter kritischer Treffer"] = {
445394,
},
["Marsch des Verteidigers"] = {
445396,
},
["Algarischer Einfallsreichtum"] = {
445398,
},
["Verzaubertes verwittertes Heroldswappen"] = {
445399,
},
["Illusorische Verzierung: Strahlen"] = {
445401,
},
["Autorität der feurigen Entschlossenheit"] = {
445403,
},
["Glutnektar"] = {
445479,
456574,
},
["Energie-im-Knie"] = {
445480,
456575,
},
["Felssturzmischgetränk"] = {
445482,
456413,
},
["Klebrig-süße Leckerei"] = {
445483,
456577,
},
["Geschmolzener Kerzenstab"] = {
445484,
456363,
},
["Übelspinnling"] = {
445488,
},
["Moosspringer"] = {
445493,
},
["Detonationsfass der Arathi"] = {
445516,
},
["Verteidigung anpassen"] = {
445549,
},
["Unterbrochene Inkubation"] = {
445560,
},
["Anomale Zauberschmiede"] = {
445593,
445619,
},
["Tiberius"] = {
445823,
},
["Bohn"] = {
445824,
},
["Vanille"] = {
445826,
},
["Argos"] = {
445828,
},
["X-trem-Wasserstrahlerablage"] = {
445938,
},
["Flackernde Fackel"] = {
445981,
},
["Arsenal: Dunkle Sturmhämmer des Sturmreiters"] = {
445983,
},
["Arsenal: Bronzene Sturmhämmer des Sturmreiters"] = {
445990,
},
["Bonuserfahrung"] = {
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
["Arsenal: Silberne Sturmhämmer des Sturmreiters"] = {
445992,
},
["Geheiligtes Glühwürmchen"] = {
446004,
},
["Illusion: Sha-Verderbnis"] = {
446009,
1251395,
},
["Erhabener Phönix"] = {
446017,
},
["Schlange des Astralkaisers"] = {
446022,
},
["Triumphales Säckchen geschnitzter Vorbotenwappen"] = {
446023,
},
["Oop'lajax"] = {
446027,
},
["Schattensumpfhüpfer"] = {
446031,
},
["Sturmhammer halten"] = {
446033,
},
["Festtagsbündel runenverzierter Vorbotenwappen"] = {
446038,
},
["Glorreiche Sammlung vergoldeter Vorbotenwappen"] = {
446045,
},
["Spinni"] = {
446046,
},
["Anub'Rekyute"] = {
446047,
},
["Webi"] = {
446048,
},
["Juckebiss"] = {
446049,
},
["Luftschiff des Tiefenforschers"] = {
446052,
},
["Zuckendes Transmutagen"] = {
446059,
},
["Rasende Blutzecke"] = {
446119,
},
["Grüner Kuschelflossenmurloc-Anzug"] = {
446137,
},
["Violetter Kuschelflossenmurloc-Anzug"] = {
446151,
},
["Verräterischer Transmitter"] = {
446209,
},
["Säckchen geschnitzter Vorbotenwappen"] = {
446346,
},
["Cooler Kezanischer Wellenschredder"] = {
446352,
},
["Wippi"] = {
446434,
},
["Flauschi"] = {
446435,
},
["Springbeinchen"] = {
446438,
},
["Säumchen"] = {
446440,
},
["Rotkragenspringer"] = {
446452,
},
["Hopsi"] = {
446463,
},
["Zucki"] = {
446464,
},
["Watschli"] = {
446465,
},
["Klein Knochenkauer"] = {
446493,
},
["Violetter Sporenbiss"] = {
446498,
},
["Smaragdgrüner Sporenbiss"] = {
446501,
},
["Giftschwinge"] = {
446512,
},
["Sceaduthax"] = {
446513,
},
["Knochentrinker des Stütznests"] = {
446514,
},
["Leuchtendes Glühwürmchen"] = {
446585,
},
["Beutel verwitterter Vorbotenwappen"] = {
446686,
},
["Bündel runenverzierter Vorbotenwappen"] = {
446691,
},
["Wachsdocht"] = {
446734,
},
["Brenntram"] = {
446750,
},
["Tiefenzöller"] = {
446755,
},
["Troglofrosch"] = {
446768,
},
["Kehlkopf des oppressiven Orators"] = {
446787,
},
["Starkstreifenhüpfer"] = {
446791,
},
["Moosröschen"] = {
446798,
},
["Lehmi"] = {
446801,
},
["Fädling von Rak-Ush"] = {
446820,
},
["Amorphes Relikt"] = {
472120,
},
["Armschienen des warmen Sonnenaufgangs"] = {
457629,
},
["Armschienen des kühlen Sonnenuntergangs"] = {
455524,
},
["Gärtnerhut des Kunsthandwerkers"] = {
446970,
},
["Anglermütze des Kunsthandwerkers"] = {
446971,
},
["Verzaubererhut des Kunsthandwerkers"] = {
446972,
},
["Alchemistenrobe des Kunsthandwerkers"] = {
446973,
},
["Kochmütze des Kunsthandwerkers"] = {
446974,
},
["Handtasche des Mischers"] = {
446982,
},
["Beutel der Zündung"] = {
446983,
455663,
},
["Arbeitstasche des Balgformers"] = {
446984,
455979,
},
["Magischer \"ewiger\" Bote"] = {
446985,
456873,
},
["Werkzeugkasten des Genies"] = {
446986,
},
["Dunkelmondbeutel"] = {
446987,
455664,
},
["Saatbeutel des Gärtners"] = {
446988,
456164,
},
["Brotbeutel des Ausgräbers"] = {
446989,
},
["Börse des Juweliers"] = {
446990,
},
["Morgendämmerungsfadenfutter"] = {
446991,
457665,
},
["Abenddämmerungsfadenfutter"] = {
446992,
457677,
},
["Weberstoffzauberfaden"] = {
457624,
457625,
457626,
},
["Sonnenuntergangszauberfaden"] = {
457621,
457622,
457623,
},
["Tagesanbruchszauberfaden"] = {
457618,
457619,
457620,
},
["Weberstoffverband"] = {
462166,
},
["Nachthofwuchsling"] = {
447009,
},
["Pestknospe"] = {
447012,
},
["Chester"] = {
447016,
},
["Ensemble: Schwarze tropische Strandmode"] = {
447027,
},
["Ensemble: Blauer Tropenbadeanzug"] = {
447028,
},
["Ensemble: Rosa Tropenbadeanzug"] = {
447029,
},
["Ensemble: Sonnige tropische Strandmode"] = {
447030,
},
["Qualmende Glutbiene"] = {
447057,
},
["NOT USED ANYMORE"] = {
447092,
},
["[PH] Firebee Mount (Grey Skin, Silver Saddle)"] = {
447149,
},
["Gleitende Weidenbiene"] = {
447151,
},
["[PH] Firebee Mount (White Skin, White Saddle)"] = {
447156,
},
["Wütende Glutbiene"] = {
447160,
},
["[PH] Firefly2 Mount (Yellow)"] = {
447161,
},
["Alte Glühmilbe"] = {
447173,
},
["Türkisfarbene Glühmilbe"] = {
447176,
},
["[PH] Firefly2 Mount (Purple)"] = {
447181,
},
["Wasserblaue Schwärmilbe"] = {
447185,
},
["Nistende Schwärmilbe"] = {
447189,
},
["Schattenhafte Schwärmilbe"] = {
447190,
},
["Schwärmilbenhimmelsjäger"] = {
447195,
},
["Alunira"] = {
447213,
},
["[PH] Gryphon_Air_Mount (White Skin, Gold Saddle)"] = {
447214,
},
["Trankbombe der Geschwindigkeit"] = {
453040,
},
["Trankbombe der Erholung"] = {
453162,
},
["Trankbombe der Macht"] = {
453205,
},
["Schuldumleitungsgerät"] = {
454450,
},
["Komplizierter Sicherungskasten"] = {
454455,
},
["Beutel Taschengranaten"] = {
453503,
},
["Energieumverteilungsleuchtfeuer"] = {
455147,
},
["Unwiderstehlicher roter Knopf"] = {
453949,
},
["Pausierender Pylon"] = {
452993,
},
["Algarischer Reparaturbot 11-O"] = {
453942,
},
["Defekte Rettungskapsel"] = {
452311,
},
["Filmlose Kamera"] = {
455023,
},
["Meuteverprügler 2-30"] = {
448186,
},
["Brutaler Himmelsschinder"] = {
447405,
449325,
},
["Perlmuttgoblinwellenschredder"] = {
447413,
},
["[DNT] Kill Credit - Pheromones"] = {
447430,
},
["[DNT] Kill Credit - Broken Flask"] = {
447432,
},
["Kirschblütenspur"] = {
447446,
},
["[PH] MoleMount (Pink Skin, Blue Saddle, Teeth Rodent, Nose Large Pointed)"] = {
447466,
},
["Ensemble: Schwarze Tropenbadebekleidung"] = {
447468,
},
["Auf die Tiefen eingestimmt"] = {
447479,
447904,
448241,
448242,
},
["Zahnradedelstein synchronisieren"] = {
447558,
},
["Metaedelstein synchronisieren"] = {
447559,
},
["Tüftleredelstein synchronisieren"] = {
447560,
},
["Bollwerk des Schwarzen Ochsen"] = {
447592,
447594,
},
["Feines Eierpulver"] = {
447869,
},
["Alles-am-Stock"] = {
447870,
},
["Proteinschlabber"] = {
447871,
456576,
},
["Schwammschlemmerei"] = {
447872,
},
["Kleine Kumpelkekse"] = {
447874,
},
["Azj-Kahet-Spezial"] = {
447875,
456578,
},
["Geisterfisch-Schmaus"] = {
447876,
},
["Beutel des Balgsuchers"] = {
447888,
456864,
},
["Hungerhaken"] = {
447900,
},
["Lord Zwielicht Mrrgglton junior"] = {
447902,
},
["Tonsteinstürmer"] = {
447933,
},
["Sandsteinramolith"] = {
447934,
},
["[PH] CaveBorerWormMount (Blue Skin, Purple Saddle)"] = {
447938,
},
["[PH] CaveBorerWormMount (Forest Skin, Blue Saddle)"] = {
447956,
},
["Wilder Kieferkriecher"] = {
447957,
},
["[PH] CaveBorerWormMount (Nocturne Skin, Red Saddle)"] = {
447958,
},
["Spielercharaktererfahrung"] = {
448095,
1261502,
},
["Ensemble: Bademode für Tropensonnenaufgänge"] = {
448120,
},
["Ensemble: Rosa Tropenbadebekleidung"] = {
448121,
},
["Ensemble: Sonnige tropische Bademode"] = {
448123,
},
["Wurmloch erzeugen"] = {
448126,
1247149,
},
["Maschinenverteidigungseinheit 1-11"] = {
448188,
},
["[PH] Firebee Mount (Blue Variant)"] = {
448265,
},
["Arsenal: Lodernde Teufelsfeuerwaffen"] = {
448277,
},
["Notizen neu anordnen"] = {
448280,
448282,
},
["Marrlok"] = {
448355,
},
["Säckchen mit sturmgeborenen Samenkörnern"] = {
448389,
},
["Begleitererfahrung"] = {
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
["Unterkrabbler der Witwe"] = {
448680,
},
["[PH] SpiderUndergroundMount (Green)"] = {
448682,
},
["Erbunterkrabbler"] = {
448685,
},
["Unterkrabbler des königlichen Hofs"] = {
448689,
},
["Schmutz entfernen"] = {
448727,
},
["Ensemble: Blauer Taucheranzug"] = {
448781,
},
["Ensemble: Tieftaucheranzug"] = {
448782,
},
["Ensemble: Grüner Taucheranzug"] = {
448784,
},
["Ensemble: Kupfertaucheranzug"] = {
448785,
},
["Blauer Reitfisch der Alten Götter"] = {
448845,
},
["Der Beobachter in den Wellen"] = {
448849,
},
["Kah, Legende der Tiefe"] = {
448850,
},
["Verderbter Tiefenlichtbehemoth"] = {
448851,
},
["Atomisierter Salinenschleim"] = {
448856,
},
["Treuer Hut"] = {
448938,
},
["Gefesselter Schatten"] = {
448939,
},
["Beledars Brut"] = {
448941,
},
["Zinnoberroter Kaiserluchs"] = {
448978,
},
["Furchtloser Kaiserluchs"] = {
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
["Magie einsammeln"] = {
448991,
},
["Dringende Reparaturen"] = {
449036,
},
["Trishi"] = {
449046,
},
["Arsenal: Meeresgeborene Quel'Serrar-Klingen"] = {
449103,
},
["Arsenal: Feuergeborene Quel'Serrar-Klingen"] = {
449104,
},
["Kriegssäbler der Kor'kron"] = {
449126,
},
["Kriegssäbler des Schwarzfelsklans"] = {
449132,
},
["Schildwachenkriegswolf"] = {
449140,
},
["Schreinverteidiger von Goldrinn"] = {
449141,
},
["Kriegswolf der Kaldorei"] = {
449142,
},
["Interpretation"] = {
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
["Anmut der Maschine"] = {
449163,
},
["Schlüsselsteinstufe festlegen: 2"] = {
449168,
1289311,
},
["Schlüsselsteinstufe festlegen: 6"] = {
449171,
},
["Worgli der Besorgte"] = {
449173,
},
["Schlüsselsteinstufe festlegen: 4"] = {
449174,
},
["Schlüsselsteinstufe festlegen: 5"] = {
449175,
},
["Schlüsselsteinstufe festlegen: 7"] = {
449176,
},
["Schlüsselsteinstufe festlegen: 8"] = {
449177,
},
["Innere Schmiede"] = {
449178,
},
["Schlüsselsteinstufe festlegen: 9"] = {
449179,
},
["Schlüsselsteinstufe festlegen: 3"] = {
449180,
},
["Trompete des Rekruten"] = {
449257,
},
["Alter Maulwurf Rufus"] = {
449258,
},
["[PH] MoleMount (Gray Skin, Purple Saddle, Teeth Tusks, Nose Base)"] = {
449260,
},
["Docht"] = {
449264,
},
["[PH] MoleMountBasic (Yellow Skin, Blue Saddle, Teeth Rodent, Nose Large Pointed)"] = {
449265,
},
["Karmesinrote Matschnase"] = {
449269,
},
["[PH] MoleMountBasic (Blue Skin, Purple Saddle, Teeth Tusks, Nose Base)"] = {
449271,
},
["Hupsi"] = {
449280,
},
["[PH] MoleMountBasic (Green Skin, Black Saddle, Teeth Tusks, Nose Star)"] = {
449283,
},
["Verwittertes Nordendsiegel"] = {
449284,
},
["Klein-Mannie"] = {
449286,
},
["Edikt des Tempos"] = {
449297,
},
["Edikt der Ausdauer"] = {
449340,
},
["Edikt des Eifers"] = {
449341,
},
["Edikt der Regeneration"] = {
449342,
},
["Edikt der Wut"] = {
449343,
},
["Brustplatte und Zunderkasten platzieren"] = {
449354,
},
["Pinkhautgräber"] = {
449369,
},
["Kriegshorn des Rekruten"] = {
449406,
},
["Amulett der Untergrundbestie"] = {
449410,
},
["Schiefersteinramolith"] = {
449415,
},
["Ebenhautramolith"] = {
449416,
},
["Schieferramolith"] = {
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
["Teufelsfledermaus des geschmiedeten Gladiators"] = {
449466,
},
["Schnief"] = {
449475,
},
["Guacamull"] = {
449477,
},
["Bündel des Fungianer-Mystikers"] = {
449504,
},
["Aschenholtzbrutzelstecher"] = {
449511,
},
["Gluthonigfunkenstecher"] = {
449513,
},
["Blutiger Haken des Tiefenjägers"] = {
449541,
},
["Moschusprankenkalb"] = {
449550,
},
["Nerubischer Giftpfeil"] = {
449563,
},
["Ensemble: Umhangständer des unbegrabenen Aspiranten"] = {
449577,
},
["Ensemble: Umhangständer des unbegrabenen Gladiators"] = {
449588,
},
["Erinnerungen kombinieren"] = {
449621,
449623,
449628,
},
["Minischlange des Astralkaisers"] = {
449626,
},
["Erinnerungen durchtränken"] = {
449639,
},
["Werkzeugkasten beschwören"] = {
449718,
},
["Rubinäugiger Hirschpanzer"] = {
449807,
},
["Kampfschale von Rak-Ush"] = {
449808,
},
["Waren der Arathi tragen"] = {
449867,
},
["Kryptische Anweisungen"] = {
449946,
},
["Prismatischen Edelstein synchronisieren"] = {
450099,
},
["Geladenes Hexerschwert"] = {
450235,
},
["Geladene Runenaxt"] = {
450236,
},
["Geladener Kieferbrecher"] = {
450237,
},
["Geladenes Claymore"] = {
450238,
},
["Geladene Hellebarde"] = {
450239,
},
["Geladener Berster"] = {
450240,
},
["Geladener Verkünder"] = {
450241,
},
["Geladener Schlitzer"] = {
450242,
},
["Geweihte Schritte"] = {
450245,
455211,
},
["Beledars Bollwerk"] = {
450246,
},
["Entziehendes Stilett"] = {
450250,
453573,
},
["Sichel des Kunsthandwerkers"] = {
450275,
},
["Spitzhacke des Kunsthandwerkers"] = {
450276,
},
["Kürschnermesser des Kunsthandwerkers"] = {
450277,
},
["Nadelsatz des Kunsthandwerkers"] = {
450278,
},
["Ledermesser des Kunsthandwerkers"] = {
450279,
},
["Lederwerkzeuge des Kunsthandwerkers"] = {
450280,
},
["Kerngeschmiedeter Reparaturhammer"] = {
455531,
},
["Kerngeschmiedeter Dietrich"] = {
450292,
455532,
},
["Flüsternder Windewurm"] = {
450402,
},
["Arsenal: Höllenblütenkeule"] = {
450472,
},
["Arsenal: Höllenblütenhammer"] = {
450474,
},
["Arsenal: Höllenblütenmesser"] = {
450475,
},
["Arsenal: Höllenblütenzauberstab"] = {
450476,
},
["Arsenal: Höllenblütenstangenwaffe"] = {
450477,
},
["Arsenal: Höllenblütenschild"] = {
450478,
},
["Arsenal: Höllenblütenstab"] = {
450479,
},
["Arsenal: Höllenblütenbogen"] = {
450481,
},
["Arsenal: Höllenblütenkriegsgleve"] = {
450482,
},
["Arsenal: Höllenblütenschwert"] = {
450484,
},
["Arsenal: Höllenblütengroßschwert"] = {
450485,
},
["Arsenal: Höllenblütenaxt"] = {
450486,
},
["Arsenal: Höllenblütenzweig"] = {
450487,
},
["Keks eines Überlebenskünstlers"] = {
450770,
},
["Geläutertes Wasser des Überlebenskünstlers"] = {
450774,
},
["Heiltrank des Überlebenskünstlers"] = {
450794,
},
["Manatrank des Überlebenskünstlers"] = {
450802,
},
["Splitter kombinieren"] = {
450842,
},
["Sturmschleier lichten"] = {
450843,
},
["Siegel des Priorats"] = {
450877,
},
["Tanggriff"] = {
450906,
},
["Sandtornado"] = {
450907,
},
["Jankys Feinstes"] = {
450959,
},
["Funkenspuckerkerze"] = {
450974,
},
["Braune Laubwanze"] = {
451193,
},
["Holy Fire Flashbang - 1 [DNT]"] = {
451269,
},
["Himmelsreißer der Sureki"] = {
451486,
},
["Gezähmter Himmelsreißer"] = {
451487,
},
["[PH] NerubianWarbeastMount (Orange)"] = {
451488,
},
["Siesbarg"] = {
451489,
},
["Aufsteigender Himmelsreißer"] = {
451491,
},
["Haustierverkleidung"] = {
451708,
},
["Sturmreiterflugabzeichen"] = {
451742,
451750,
},
["Sturmgebundenes Aufwertungsset anwenden"] = {
451821,
451824,
451825,
},
["Aufwertungsset des Verteidigers anwenden"] = {
451826,
451827,
451828,
},
["Doppellagiges Aufwertungsset anwenden"] = {
451829,
451830,
451831,
},
["Restaurierter Kastenschlüssel"] = {
451838,
1254739,
1269905,
1269906,
},
["Krebsführend"] = {
451876,
},
["Angeltagebuch - Erlernen - Eintrag"] = {
451969,
},
["Kreegs kräftiges Gebräu"] = {
451981,
},
["Übungsverheerer"] = {
451985,
},
["Classic: Zeitwanderungsmarkierung"] = {
454925,
},
["Erinnerung an mich selbst"] = {
452114,
},
["Nerubischer Grabstein"] = {
452143,
},
["Energieerfüllte Feuerhonigmilch"] = {
452172,
},
["Beutel mit wütenden Fungi"] = {
452191,
},
["Thundo"] = {
452223,
},
["Axt des Sturmverteidigers"] = {
452381,
},
["Treibstoffsplitter kombinieren"] = {
452385,
},
["Notizen studieren"] = {
452422,
},
["Rubinblüte"] = {
452480,
},
["Azurlilie"] = {
452481,
},
["Viridianblume"] = {
452482,
},
["Obsidianiris"] = {
452483,
},
["Zeitberührtes Gänseblümchen"] = {
452484,
},
["Ewigfadenspule"] = {
457985,
},
["Fransenfederhippogryph"] = {
452643,
},
["Jagdbär der Amani"] = {
452645,
},
["Tragbaren Berufsmöglichkeitenprojektor beschwören"] = {
452647,
},
["Nebli"] = {
452706,
},
["Schroffi"] = {
452711,
},
["Eisenschreiterunterstützung"] = {
452735,
},
["Herzsuchender Gesundheitsinjektor"] = {
452767,
452871,
},
["[PH] NerubianBeetleLargeMount (Blue)"] = {
452768,
},
["[PH] NerubianBeetleLargeMount (Green)"] = {
452777,
},
["Elfenbeinfarbener Goliathus"] = {
452779,
},
["[PH] NerubianBeetleLargeMount (Purple)"] = {
452780,
},
["Furchtbrechers Echo"] = {
452867,
452872,
},
["Übertaktete S.E.L.F.I.E.-Kamera"] = {
452869,
},
["Irdener Lieferbohrer"] = {
452870,
452929,
},
["Dämonischer Gesundheitsstein"] = {
452930,
},
["Radläuferunterstützung"] = {
452992,
},
["Kanalschildkröte von Dalaran"] = {
453076,
},
["Beledars Einstimmung"] = {
453156,
},
["Fackel des Höhlenforschers"] = {
453163,
},
["Silberstreifenszepter"] = {
453193,
},
["Belobigung der Thoriumbruderschaft"] = {
453215,
},
["Belobigung des Stamms der Zandalari"] = {
453217,
},
["Belobigung der Entweihten"] = {
453218,
},
["Belobigung des Bunds von Arathor"] = {
453219,
},
["Belobigung der Argentumdämmerung"] = {
453220,
},
["Belobigung der Holzschlundfeste"] = {
453221,
},
["Belobigung der Wintersäblerausbilder"] = {
453223,
},
["Belobigung der Ravasaurusausbilder"] = {
453225,
},
["Belobigung des Frostwolfklans"] = {
453226,
},
["Belobigung der Sturmlanzengarde"] = {
453227,
},
["Belobigung der Hydraxianer"] = {
453228,
},
["Belobigung des Kriegshymnenklans"] = {
453229,
},
["Belobigung der Silberschwingen"] = {
453230,
},
["Belobigung der Brut Nozdormus"] = {
453231,
},
["Wilde schwarze Kampfschildkröte"] = {
453255,
},
["Miniflammeo"] = {
453266,
},
["Alchemieabklingzeiten zurücksetzen"] = {
453274,
},
["Riesiger Saphirbrocken"] = {
453304,
},
["Pentagold-Prisma des Professors"] = {
453313,
},
["Zuckerpilze"] = {
453324,
},
["Butterblumenhologramm"] = {
453419,
},
["Lavaguss"] = {
453435,
},
["Rekalibrierte Sicherungen"] = {
453488,
},
["Beledars Segen"] = {
466607,
},
["Kerze in Haustiergröße"] = {
453621,
},
["Mönchsklassenset, Braumeister, 11.0, 2 Teile"] = {
453623,
},
["Mönchsklassenset, Braumeister, 11.0, 4 Teile"] = {
453624,
},
["Mönchsklassenset, Windläufer, 11.0, 4 Teile"] = {
453625,
},
["Mönchsklassenset, Windläufer, 11.0, 2 Teile"] = {
453626,
},
["Mönchsklassenset, Nebelwirker, 11.0, 4 Teile"] = {
453627,
},
["Mönchsklassenset, Nebelwirker, 11.0, 2 Teile"] = {
453628,
},
["Todesritterklassenset, Blut, 11.0, 2 Teile"] = {
453629,
},
["Todesritterklassenset, Blut, 11.0, 4 Teile"] = {
453630,
},
["Todesritterklassenset, Frost, 11.0, 4 Teile"] = {
453631,
},
["Todesritterklassenset, Unheilig, 11.0, 4 Teile"] = {
453632,
},
["Todesritterklassenset, Unheilig, 11.0, 2 Teile"] = {
453633,
},
["Todesritterklassenset, Frost, 11.0, 2 Teile"] = {
453634,
},
["Kriegerklassenset, Waffen, 11.0, 2 Teile"] = {
453636,
},
["Kriegerklassenset, Waffen, 11.0, 4 Teile"] = {
453637,
},
["Kriegerklassenset, Furor, 11.0, 4 Teile"] = {
453638,
},
["Kriegerklassenset, Furor, 11.0, 2 Teile"] = {
453639,
},
["Kriegerklassenset, Schutz, 11.0, 2 Teile"] = {
453640,
},
["Kriegerklassenset, Schutz, 11.0, 4 Teile"] = {
453641,
},
["Hexenmeisterklassenset, Gebrechen, 11.0, 4 Teile"] = {
453642,
},
["Hexenmeisterklassenset, Gebrechen, 11.0, 2 Teile"] = {
453643,
},
["Hexenmeisterklassenset, Dämonologie, 11.0, 2 Teile"] = {
453644,
},
["Hexenmeisterklassenset, Dämonologie, 11.0, 4 Teile"] = {
453645,
},
["Hexenmeisterklassenset, Zerstörung, 11.0, 4 Teile"] = {
453646,
},
["Hexenmeisterklassenset, Zerstörung, 11.0, 2 Teile"] = {
453647,
},
["Jägerklassenset, Treffsicherheit, 11.0, 2 Teile"] = {
453648,
},
["Jägerklassenset, Treffsicherheit, 11.0, 4 Teile"] = {
453650,
},
["Jägerklassenset, Tierherrschaft, 11.0, 4 Teile"] = {
453651,
},
["Jägerklassenset, Überleben, 11.0, 2 Teile"] = {
453652,
},
["Jägerklassenset, Überleben, 11.0, 4 Teile"] = {
453653,
},
["Jägerklassenset, Tierherrschaft, 11.0, 2 Teile"] = {
453654,
},
["Paladinklassenset, Vergeltung, 11.0, 2 Teile"] = {
453655,
},
["Paladinklassenset, Vergeltung, 11.0, 4 Teile"] = {
453656,
},
["Paladinklassenset, Schutz, 11.0, 2 Teile"] = {
453657,
},
["Priesterklassenset, Heilig, 11.0, 2 Teile"] = {
453658,
453677,
},
["Paladinklassenset, Heilig, 11.0, 4 Teile"] = {
453659,
},
["Paladinklassenset, Schutz, 11.0, 4 Teile"] = {
453662,
},
["Druidenklassenset, Wächter, 11.0, 4 Teile"] = {
453664,
},
["Druidenklassenset, Wächter, 11.0, 2 Teile"] = {
453665,
},
["Druidenklassenset, Gleichgewicht, 11.0, 2 Teile"] = {
453666,
},
["Druidenklassenset, Gleichgewicht, 11.0, 4 Teile"] = {
453667,
},
["Druidenklassenset, Wiederherstellung, 11.0, 4 Teile"] = {
453668,
},
["Druidenklassenset, Wiederherstellung, 11.0, 2 Teile"] = {
453669,
},
["Druidenklassenset, Wildheit, 11.0, 2 Teile"] = {
453670,
},
["Ruferklassenset, Verstärkung, 11.0, 4 Teile"] = {
453671,
},
["Ruferklassenset, Verstärkung, 11.0, 2 Teile"] = {
453672,
},
["Ruferklassenset, Bewahrung, 11.0, 2 Teile"] = {
453673,
},
["Ruferklassenset, Bewahrung, 11.0, 4 Teile"] = {
453674,
},
["Ruferklassenset, Verheerung, 11.0, 4 Teile"] = {
453675,
},
["Ruferklassenset, Verheerung, 11.0, 2 Teile"] = {
453676,
},
["Priesterklassenset, Heilig, 11.0, 4 Teile"] = {
453678,
},
["Priesterklassenset, Disziplin, 11.0, 4 Teile"] = {
453679,
},
["Priesterklassenset, Disziplin, 11.0, 2 Teile"] = {
453680,
},
["Priesterklassenset, Schatten, 11.0, 2 Teile"] = {
453681,
},
["Priesterklassenset, Schatten, 11.0, 4 Teile"] = {
453682,
},
["Schamanenklassenset, Elementar, 11.0, 2 Teile"] = {
453684,
},
["Schamanenklassenset, Elementar, 11.0, 4 Teile"] = {
453685,
},
["Schamanenklassenset, Wiederherstellung, 11.0, 2 Teile"] = {
453705,
},
["Schamanenklassenset, Wiederherstellung, 11.0, 4 Teile"] = {
453706,
},
["Dämonenjägerklassenset, Rachsucht, 11.0, 2 Teile"] = {
453707,
},
["Schamanenklassenset, Verstärkung, 11.0, 4 Teile"] = {
453708,
},
["Dämonenjägerklassenset, Rachsucht, 11.0, 4 Teile"] = {
453710,
},
["Schurkenklassenset, Meucheln, 11.0, 2 Teile"] = {
453713,
},
["Schurkenklassenset, Meucheln, 11.0, 4 Teile"] = {
453714,
},
["Schurkenklassenset, Gesetzlos, 11.0, 2 Teile"] = {
453715,
},
["Schurkenklassenset, Täuschung, 11.0, 2 Teile"] = {
453716,
},
["Schurkenklassenset, Täuschung, 11.0, 4 Teile"] = {
453717,
},
["Schurkenklassenset, Gesetzlos, 11.0, 4 Teile"] = {
453718,
},
["Magierklassenset, Frost, 11.0, 2 Teile"] = {
453719,
},
["Magierklassenset, Frost, 11.0, 4 Teile"] = {
453720,
},
["Magierklassenset, Feuer, 11.0, 4 Teile"] = {
453721,
},
["Magierklassenset, Feuer, 11.0, 2 Teile"] = {
453722,
},
["Magierklassenset, Arkan, 11.0, 2 Teile"] = {
453723,
},
["Magierklassenset, Arkan, 11.0, 4 Teile"] = {
453724,
},
["Ewig brennende Zündung"] = {
453734,
},
["Treuer Hund"] = {
453741,
},
["Schnelldocht-Instantkerzenset"] = {
453759,
},
["Versteckte Chaoskomponente"] = {
453813,
},
["Kuller"] = {
453913,
},
["Truhe des adeligen Aufputzes"] = {
453922,
},
["Kupferchen"] = {
453923,
},
["Kleidung des Skelettkönigs"] = {
453930,
},
["Tracht des goldenen Lordregenten"] = {
453961,
},
["Blutrote Aristokratenkleidung"] = {
453966,
},
["Zünftige Erfrischung"] = {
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
["Rohr des irdenen Klempners"] = {
454291,
},
["Großkatzenpfeife"] = {
454320,
},
["Glücksbringer der Flamme"] = {
454349,
},
["Ingenieurskunstabklingzeiten zurücksetzen"] = {
454387,
},
["Verfluchte Hacke"] = {
454396,
461368,
},
["Das abgetrennte Säckchen"] = {
455548,
},
["Demon Hunter Havoc 11.0 Class Set 2pc"] = {
454616,
},
["Demon Hunter Havoc 11.0 Class Set 4pc"] = {
454626,
},
["Sternenberührtes Fellknäuel"] = {
454682,
},
["Klimpernder Beutel Gold"] = {
454738,
1282128,
},
["Gedankenzapfen"] = {
454798,
},
["Flackernder Flammenhalter"] = {
454799,
},
["Ingenieurskunsttasche"] = {
454801,
},
["Alchemietasche"] = {
454802,
},
["Juwelierskunsttasche"] = {
454803,
},
["Bergbautasche"] = {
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
["Lebhaftigkeit"] = {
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
["Spinnrad der Webvandalen"] = {
454947,
},
["Spitzhacke des Algariwettkämpfers"] = {
454997,
},
["Dolch des Algariwettkämpfers"] = {
454998,
},
["Szepter des Algariwettkämpfers"] = {
454999,
},
["Schild des Algariwettkämpfers"] = {
455000,
},
["Axt des Algariwettkämpfers"] = {
455001,
},
["Spieß des Algariwettkämpfers"] = {
455002,
},
["Großschwert des Algariwettkämpfers"] = {
455003,
},
["Schwert des Algariwettkämpfers"] = {
455004,
},
["Gewehr des Algariwettkämpfers"] = {
455005,
},
["Lampe des Algariwettkämpfers"] = {
455006,
},
["Säule des Algariwettkämpfers"] = {
455007,
},
["Stab des Algariwettkämpfers"] = {
455008,
},
["Auftrag starten"] = {
460922,
1224372,
},
["Gedankenschlürfer"] = {
455184,
},
["Zusammenballen"] = {
455256,
},
["Gabe der reinen Flamme"] = {
455272,
},
["Uraltes Konstrukt"] = {
455291,
},
["Symbiose"] = {
455392,
463232,
463610,
},
["Schwindende Kerze des Höhlenforschers"] = {
455419,
},
["Ausgezeichnet ausgeweidete Muskeln"] = {
455424,
},
["Trügerischer Kobyssköder"] = {
455426,
},
["Leuchtende Arathorinsignie"] = {
455432,
},
["Kerzenvertrauter"] = {
455435,
},
["Instabiler Kraftanzugkern"] = {
455436,
},
["Lichtbrand entziehen"] = {
455446,
},
["Schnelldochts schneller Dochtsprint"] = {
455451,
},
["Emblem der Schattenweberin der Kaheti"] = {
455452,
455467,
},
["Stinkende Alphakerze"] = {
455472,
},
["Abnehmbarer Zahn"] = {
455484,
},
["Arathi-Buchsammlung"] = {
455494,
},
["Goldleuchten-Weihrauchschwenker"] = {
455500,
},
["Glühglühkappe"] = {
455632,
},
["Schattige Essenz"] = {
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
["Mantel des Lichts"] = {
455818,
},
["Verbot des Ernters"] = {
455819,
},
["Weberschnur der Algari"] = {
455829,
},
["Aufgeladener Sturmrufer"] = {
455887,
},
["Verkrustete Dunkelmondkarte"] = {
456068,
},
["Polymorphische Übersetzung: Nerubisch"] = {
456122,
},
["Algari-Sucherfaden"] = {
456126,
},
["Algari-Anglerfaden"] = {
456127,
},
["Gekonnter Köder"] = {
456156,
1303623,
},
["Blutiger Köder"] = {
456157,
458864,
},
["Geisterfischfluch"] = {
456216,
},
["Geisterfisch werfen"] = {
456408,
},
["Üble Phiole voll Kahetigalle"] = {
456431,
},
["Säureübersätes Ei"] = {
456501,
},
["Verformtes Ei"] = {
456502,
},
["Zwitscherndes Ei"] = {
456503,
},
["Pileusfreude"] = {
456572,
},
["Aufmerksamer Köder"] = {
456586,
1303624,
},
["Königsköder"] = {
456587,
},
["Hüllenfischschatz"] = {
456592,
},
["Segen der Goldkiemen"] = {
456596,
},
["Astrale Sicht"] = {
456739,
},
["Spritz!"] = {
1215906,
},
["Anhänger der geschmiedeten Legende"] = {
456798,
},
["Geschmiedete Siegesflagge"] = {
457156,
},
["Herzhafte pikante Knabberer"] = {
457401,
},
["Herzhaftes Filet mit Ingwerglasur"] = {
457402,
},
["Herzhafter Salzseewolf"] = {
457403,
},
["Herzhafte Tiefenflossenbulette"] = {
457404,
},
["Herzhafte süßscharfe Suppe"] = {
457405,
},
["Herzhafter Bratfisch und Pommes"] = {
457406,
},
["Herzhafte Meeresfrüchte mit Salzkruste"] = {
457407,
},
["Herzhafte marinierte Lenden"] = {
457408,
},
["Herzhafter brutzelnder Honigbraten"] = {
457409,
},
["Herzhafte gefüllte Höhlenpaprika"] = {
457410,
},
["Herzhafter Anglerschmaus"] = {
457411,
},
["Herzhafte Rippchenspieße"] = {
457412,
},
["Herzhaftes Fleisch und Kartoffeln"] = {
457413,
},
["Herzhafte süßsaure Fleischbällchen"] = {
457414,
},
["Herzhaftes zartes Zwielichtdörrfleisch"] = {
457415,
},
["Herzhaftes Imbissmahl"] = {
457416,
},
["Herzhaftes Mykoprachtrisotto"] = {
457417,
},
["Zünftige T1-Mahlzeit"] = {
457418,
},
["Zünftige T2-Mahlzeit"] = {
457419,
},
["Ensemble: Strahlender Aufputz des Plünderfürsten"] = {
457435,
},
["Zünftige T4.2-Mahlzeit"] = {
457482,
},
["Rudelführer der Grizzlyhügel"] = {
457485,
},
["Herzhafter Alles-im-Eintopf"] = {
457487,
},
["Schwingen der zerschmetterten Trauer"] = {
457489,
},
["Krug mit eingelegten Gurken"] = {
457509,
},
["Herzhafte feurige Fischstäbchen"] = {
457528,
},
["Archaische Offenbarung"] = {
457577,
},
["[DNT] Check Remove Extra Tunic"] = {
457632,
},
["Goldener Krokilisk des Plünderfürsten"] = {
457650,
},
["Strahlender Krokilisk von Bierfässchen"] = {
457654,
},
["Mitternachtskrokilisk des Plünderfürsten"] = {
457656,
},
["Verwitterter Krokilisk des Plünderfürsten"] = {
457659,
},
["Insignie des Zeloten der Sureki"] = {
457683,
},
["Claudius"] = {
457689,
},
["[DNT] Debug Profession Stats"] = {
457732,
},
["Selbstgebraute Phiole des Blinzelns"] = {
457733,
},
["Windender Schwarmsack"] = {
457737,
},
["Elementarfusionsbombe"] = {
457757,
},
["Aufstellbare Kampfvorräte"] = {
457800,
},
["Siegel des vergifteten Pakts"] = {
457815,
457918,
},
["Aufstellbarer Windbändigerturm"] = {
457916,
},
["Aufstellbare Erholungsstation"] = {
457926,
},
["Geringe Ewigfadenspule"] = {
457983,
},
["Kleine Ewigfadenspule"] = {
457984,
},
["Große Ewigfadenspule"] = {
457986,
},
["Noggenfoggers halbluxuriöses Elixier"] = {
458049,
},
["Pheromone für Seideneinstecktuch"] = {
458132,
},
["Pheroflucht"] = {
458140,
},
["Einfluss des Wesirs"] = {
458146,
},
["Verwandlungsmaske"] = {
458155,
},
["Weberfassade"] = {
458164,
},
["Spinnwebentinktur des Giftigen Dahns"] = {
458171,
},
["Einsicht des Generals"] = {
458174,
},
["Expertise des Generals"] = {
458175,
},
["Pheromone der Königin"] = {
458178,
},
["Gerüchtekarte: Spionage"] = {
458179,
},
["Netztierleine"] = {
458182,
},
["Schatzkarte: Weberattenschatz"] = {
458186,
},
["Gerüchtekarte: Kopfgeld"] = {
458187,
},
["Schatzkarte: Vergessenes Denkmal"] = {
458188,
},
["Gerüchtekarte: Störung"] = {
458189,
},
["Schatzkarte: Kahetiausgrabung"] = {
458190,
},
["Flaggen aufspüren"] = {
1298345,
1320592,
},
["Diamantener Mechanzug"] = {
458335,
},
["Schneiden!"] = {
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
["Neu einbinden"] = {
458507,
},
["Leuchtender nerubischer Katalysatorstein"] = {
458517,
},
["Reagenzienbeutel des Tiefenforschers"] = {
458612,
},
["Täschchen mit Resonanzkristallen des Tiefenforschers"] = {
458613,
},
["Goldbeutel des Tiefenforschers"] = {
458614,
},
["Schallstörer"] = {
458645,
},
["Venture-Co.-Verkleidung"] = {
458737,
},
["Noggenfogger Deluxe zusammenmischen"] = {
458811,
},
["Noggenfoggers immerwährendes Elixier"] = {
458812,
},
["Angelfestabzeichen"] = {
458859,
},
["Jetpack-im-Kasten"] = {
458865,
},
["Eisenklauenverstärktes Werkzeug"] = {
458929,
458930,
458931,
},
["Eisenklauengeschärfte Waffe"] = {
458932,
458933,
458934,
},
["Eisenklauenbeschwerte Waffe"] = {
458935,
458936,
458937,
},
["Ensemble: Zerlumpter Erntegolem"] = {
458981,
},
["Ensemble: Geflickter Erntegolem"] = {
459021,
},
["Ensemble: Schmutziger Erntegolem"] = {
459081,
},
["Ensemble: Abgenutzter Erntegolem"] = {
459082,
},
["Schlüsselsteinaffix hinzufügen: Fokussiert"] = {
459174,
},
["Schlüsselsteinaffix hinzufügen: Dornenbedeckt"] = {
459175,
},
["Schlüsselsteinaffix hinzufügen: Tollkühn"] = {
459176,
},
["Schlüsselsteinaffix hinzufügen: Eingestimmt"] = {
459177,
},
["Nerubischer Edelsteinweber"] = {
459187,
},
["Hand von Reshkigaal"] = {
459193,
},
["Verstärkte Wachspanzerung"] = {
459206,
},
["Teilweise aufgeladener Holostein"] = {
459211,
},
["Schriftrolle des Momentums"] = {
459222,
},
["Schleier des Infiltrators"] = {
459531,
},
["Automatischer Greifhaken des Bilgewasserkartells"] = {
459577,
},
["Al'ars goldene Asche"] = {
459784,
},
["Seite hinzufügen"] = {
459857,
},
["99-G-Genickbrecher"] = {
460013,
},
["Wimpel der ungebundenen Legende"] = {
460082,
},
["Wimpel des ungebundenen Strategen"] = {
460083,
},
["Für die Horde"] = {
1277849,
},
["Mannoroths Hauer"] = {
460105,
},
["[DNT] Debt Marker Collected"] = {
460121,
},
["Lichtwachsling"] = {
460239,
},
["Looted Priceless Pumpkin (DNT)"] = {
460309,
},
["Prototyp untersuchen"] = {
460969,
},
["Ermächtigte Zeitkrümmung"] = {
461202,
},
["Ensemble: Ewiges Gewand der Nemesis"] = {
461365,
},
["Ensemble: Ewige Rüstung des Richturteils"] = {
461366,
},
["Ensemble: Ewige Blutfangrüstung"] = {
461367,
},
["Ensemble: Ewige Schlachtrüstung des Zorns"] = {
461369,
},
["Ensemble: Ewige Schlachtrüstung des erhabenen Akolythen"] = {
461370,
},
["Ensemble: Ewige Rüstung des Erdwächters"] = {
461371,
},
["Ensemble: Ewige Rüstung des Drachenjägers"] = {
461372,
},
["Ensemble: Ewige Rüstung der zehn Stürme"] = {
461374,
},
["Ensemble: Ewige Gewänder der Transzendenz"] = {
461375,
},
["Ensemble: Ewiges Ornat des Netherwinds"] = {
461376,
},
["Ensemble: Ewige Rüstung von Sturmgrimm"] = {
461377,
},
["Ensemble: Ewige Rüstung des Netherpirschers"] = {
461378,
},
["Ensemble: Ewige Rüstung des bleichen Reiters"] = {
461379,
},
["Handzettel gegen Gallywix"] = {
461431,
},
["Objekt gekauft"] = {
461462,
},
["Nolas Gebet"] = {
461481,
},
["Geschrumpft!"] = {
461800,
},
["Noggenfogger Deluxe geben"] = {
461823,
},
["Glücklicher Stein"] = {
462052,
},
["Sonnenfunkenkerze"] = {
462056,
},
["Käferkokelkerze"] = {
462120,
},
["Späherkarte der Dracheninseln"] = {
462136,
},
["Leuchtkäferköder"] = {
462145,
},
["Gesundheitsstein verwenden"] = {
462156,
},
["Schmutziger Stein"] = {
462169,
},
["Bester Freund"] = {
462172,
},
["Speis und Trank"] = {
470480,
},
["Herzhafter Sushiteller"] = {
462211,
},
["Herzhaftes Festmahl des göttlichen Tags"] = {
462212,
},
["Herzhaftes Festmahl der Mitternachtsmaskerade"] = {
462213,
},
["Cyrces Reif"] = {
462342,
1215495,
},
["Lebendiges Magma"] = {
469762,
},
["Trank des Rattensprachverständnisses"] = {
462407,
},
["Vorratstruhe der Bilgeratten"] = {
462442,
},
["Citrin der brüllenden Kriegskönigin"] = {
462526,
},
["Citrin des Meeresbodenleviathans"] = {
462527,
},
["Citrin des legendären Kapitäns"] = {
462528,
},
["Geweihter Citrin des Seefahrers"] = {
462530,
},
["Bardischer Citrin des alten Salzes"] = {
462531,
},
["Citrin des Sturmkanals"] = {
462532,
},
["Runenverzierter Citrin des Windsängers"] = {
462534,
},
["Runenverzierter Citrin des Tiefenbewohners"] = {
462535,
},
["Runenverzierter Citrin des Sturmbringers"] = {
462536,
},
["Citrin des Untermeeraufsehers"] = {
462538,
},
["Citrin des Schwallmatrosen"] = {
462539,
},
["Knisternder Citrin des Donnerfürsten"] = {
462540,
},
["Brille des Spinnenfreunds"] = {
462576,
},
["[DNT] Generic Dummy: Show Quest Item in Quest Frame"] = {
462610,
471084,
},
["Klein-Docht herbeiwinken"] = {
462683,
},
["Stein und Fels"] = {
462924,
},
["Prüfung des brennenden Lichts"] = {
462768,
},
["Arachnoform"] = {
462934,
},
["Gizmo der Reine"] = {
462942,
},
["Gewaltiger Grrloc"] = {
463025,
},
["Parrlok"] = {
463079,
},
["Kaltflammensturm"] = {
463133,
},
["Gummi"] = {
463148,
},
["Wagnisbot 9000"] = {
463242,
},
["Lungerbot 9000"] = {
463251,
},
["Zweifelhafte Vitalität"] = {
463329,
},
["Durchtrennter Faden des Spionagemeisters"] = {
463493,
},
["Durchtrennter Faden des Gruftlords"] = {
463497,
},
["Durchtrennter Faden des Exekutors"] = {
463498,
},
["Felsbeleber"] = {
1216891,
},
["Ruhestein des berüchtigten Fadens"] = {
463481,
},
["Handwerkstisch im Nest der Weberin"] = {
463510,
},
["Gerüchtekarte"] = {
463513,
},
["Gerüchtekartenbündel"] = {
463514,
},
["Paktschatzkarte"] = {
463516,
},
["Schatzkartenbündel"] = {
463517,
},
["<DNT> Flag Tracking Quest"] = {
463559,
},
["[DNT] Flag"] = {
1269781,
1282290,
},
["Leuchtaugenbrille"] = {
463749,
},
["Dampfdruck entfesseln"] = {
463949,
},
["[DNT][DNT] Rep with Meerah"] = {
464067,
464070,
464071,
},
["Relikt der Kristallverbindungen"] = {
464106,
},
["Arsenal: Wappen des Königreichs"] = {
464296,
},
["Bär der harmonischen Grüße"] = {
464443,
},
["Spirituelles Räucherwerk"] = {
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
["Cyrces Reif verstärken"] = {
464797,
},
["Brrrgl"] = {
464798,
},
["Kiem'el"] = {
464808,
},
["Polierter Gallykies"] = {
464833,
},
["Rostiger Gallykies"] = {
464834,
},
["Vergoldeter Gallykies"] = {
464835,
},
["Geölter Gallykies"] = {
464836,
},
["Blutiger Gallykies"] = {
464837,
},
["DNT Fishing Lure Dummy"] = {
464862,
},
["Neuralvergrößerer"] = {
464886,
},
["Dokumentarkamera"] = {
465005,
468060,
474056,
1221223,
},
["Xal'ataths Handel: Verschlingen"] = {
465051,
},
["Schrumpfgerät werfen"] = {
470320,
1221355,
},
["Goldgeschmückter Händlerbrutosaurus"] = {
465235,
},
["Animasauger"] = {
465340,
1221228,
},
["Wegwerfen"] = {
465406,
},
["Arsenal: Goldene Wappen des Königreichs"] = {
465518,
},
["Bronzedrachenfeiertitel: Wanderer/-in der Grizzlyhügel"] = {
465629,
},
["Bronzedrachenfeiertitel: Überlebende/r der Pestländer"] = {
465630,
},
["Blizzard-Bling"] = {
465642,
},
["Jubiläumsballons"] = {
465643,
},
["Hellblauer Ballon"] = {
465644,
},
["Dunkelblauer Ballon"] = {
465645,
},
["Goldballon"] = {
465646,
},
["Erfassungsgerät"] = {
465697,
},
["Testring"] = {
465714,
},
["\"Dogg-Saron\"-Kostüm"] = {
465854,
},
["Flamme des Arathiunterhalters"] = {
465887,
},
["Purpurn gepanzerter Knurrer"] = {
465999,
},
["Unrator der Düsternisverschmolzenen"] = {
466000,
},
["Knochenzermalmer der Schwarzmeer AG"] = {
466001,
},
["Violett gepanzerter Knurrer"] = {
466002,
},
["Leuchtendo der Lodernde"] = {
466011,
},
["Donnertrommelfehlzündung"] = {
466012,
},
["Ockerfarbene Zustellungsrakete"] = {
466013,
},
["Liefermodul des Dampfdruckkartells"] = {
466014,
},
["Oberskimmer Spezial"] = {
466016,
},
["Innovationsermittler"] = {
466017,
},
["Verwüster der Düsternisverschmolzenen"] = {
466018,
},
["Schwarzmeerschredder Deluxe Mk. 2"] = {
466019,
},
["Personalisierter Goblinverschrotter"] = {
466020,
},
["Violetter Goblinschredder"] = {
466021,
},
["Ko-ordinator der Venture Company"] = {
466022,
},
["Anlagenbefürworter"] = {
466023,
},
["Bombardierer des Bilgewasserkartells"] = {
466024,
},
["Margenmanipulator"] = {
466025,
},
["Geborgene Flugmaschine des Goblingeldsacks"] = {
466026,
},
["Spionagedrohne der Düsternisverschmolzenen"] = {
466027,
},
["Supergrüne Flugmaschine"] = {
466028,
},
["Gobtrotter des Tiefenforschers"] = {
466133,
},
["Teufelsfledermaus des geachteten Gladiators"] = {
466144,
},
["Boshafter Zitteraal"] = {
466145,
466146,
},
["Blauduh"] = {
466179,
},
["Miniverdammnis"] = {
466575,
},
["Mini-Kaz"] = {
466576,
},
["Strolchs Boxenpfeife"] = {
466646,
},
["Boxenbot Ritzelfix"] = {
466652,
},
["Schrottfeld 9001"] = {
466671,
},
["Kartenhaus"] = {
466680,
466681,
},
["Chrombustionsbombenanzug"] = {
466693,
466810,
},
["Echo laden"] = {
466700,
},
["Ensemble: Mitternächtliche Kopfbedeckung des Streuners"] = {
466766,
},
["Ensemble: Azurblaue Kopfbedeckung des Streuners"] = {
466775,
},
["Ensemble: Sepiafarbene Kopfbedeckung des Streuners"] = {
466776,
},
["Ensemble: Grasgrüne Kopfbedeckung des Streuners"] = {
466777,
},
["Ensemble: Bewölkte Kopfbedeckung des Streuners"] = {
466778,
},
["Ensemble: Dunkle Kopfbedeckung des Streuners"] = {
466779,
},
["Ensemble: Tarnfarbene Kopfbedeckung des Streuners"] = {
466781,
},
["Ensemble: Ziegelrote Kopfbedeckung des Streuners"] = {
466782,
},
["Ensemble: Lebhafte Kopfbedeckung des Streuners"] = {
466783,
},
["Ensemble: Verblasste Kopfbedeckung des Streuners"] = {
466784,
},
["Ensemble: Eisblaue Kopfbedeckung des Streuners"] = {
466785,
},
["Ensemble: Pinke Kopfbedeckung des Streuners"] = {
466786,
},
["Ensemble: Karottenrote Kopfbedeckung des Streuners"] = {
466787,
},
["Ensemble: Rosige Kopfbedeckung des Streuners"] = {
466789,
},
["Ensemble: Pflaumenblaue Kopfbedeckung des Streuners"] = {
466790,
},
["Ensemble: Purpurrote Kopfbedeckung des Streuners"] = {
466791,
},
["Ensemble: Violette Kopfbedeckung des Streuners"] = {
466792,
},
["Ensemble: Aquatische Kopfbedeckung des Streuners"] = {
466793,
},
["Ensemble: Schneeweiße Kopfbedeckung des Streuners"] = {
466796,
},
["Ensemble: Sonnengelbe Kopfbedeckung des Streuners"] = {
466797,
},
["Chaosgeschmiedeter Greif"] = {
466811,
},
["Chaosgeschmiedeter Hippogryph"] = {
466812,
},
["Chaosgeschmiedete Unheilschwinge"] = {
466838,
},
["Chaosgeschmiedeter Windreiter"] = {
466845,
},
["Schlüsselsteinaffix hinzufügen: Xal'ataths Handel: Aszendenz"] = {
466873,
},
["Schlüsselsteinaffix hinzufügen: Xal'ataths Handel: Leerengebunden"] = {
466874,
},
["Schlüsselsteinaffix hinzufügen: Xal'ataths Handel: Vergessen"] = {
466875,
},
["Schlüsselsteinaffix hinzufügen: Xal'ataths Handel: Verschlingen"] = {
466876,
},
["Schlüsselsteinaffix hinzufügen: Xal'ataths List"] = {
466877,
},
["Schlüsselsteinaffix hinzufügen: Tücke des Herausforderers"] = {
466879,
},
["Notfallteleporter"] = {
466946,
},
["Launch Quest [DNT] NOT USED"] = {
466996,
},
["B3U13RÄUB-R"] = {
468187,
},
["Raketenausrüstung mit Biotreibstoff"] = {
1214882,
},
["Bronzedrachenfeiertitel: Enthusiast von Classic"] = {
467151,
},
["Bronzedrachenfeiertitel: Enthusiast der Scherbenwelt"] = {
467152,
},
["Bronzedrachenfeiertitel: Enthusiast von Nordend"] = {
467153,
},
["Bronzedrachenfeiertitel: Enthusiast des Kataklysmus"] = {
467154,
},
["Bronzedrachenfeiertitel: Enthusiast von Pandaria"] = {
467155,
},
["Bronzedrachenfeiertitel: Enthusiast von Draenor"] = {
467156,
},
["Bronzedrachenfeiertitel: Enthusiast der Verheerten Inseln"] = {
467157,
},
["Bronzedrachenfeiertitel: Enthusiast von Zandalar"] = {
467158,
},
["Bronzedrachenfeiertitel: Enthusiast von Kul Tiras"] = {
467159,
},
["Bronzedrachenfeiertitel: Enthusiast der Schattenlande"] = {
467160,
},
["Bronzedrachenfeiertitel: Enthusiast der Dracheninseln"] = {
467161,
},
["Herr Muntermacher"] = {
467250,
},
["Explosiver Sieg"] = {
467285,
},
["Experimenteller Flugsack"] = {
469820,
},
["Verwendet die Erfindung!"] = {
467300,
},
["Signal zurückverfolgen"] = {
467406,
},
["Tiefenbot 7001 rufen"] = {
467470,
},
["Meister Lock-und-Stock"] = {
467469,
467485,
},
["Verdoppeln"] = {
467635,
},
["Ensemble: Stoffrüstung des blutroten Aspiranten"] = {
467668,
},
["Ensemble: Lederrüstung des blutroten Aspiranten"] = {
467669,
},
["Ensemble: Kettenrüstung des blutroten Aspiranten"] = {
467670,
},
["Ensemble: Plattenrüstung des blutroten Aspiranten"] = {
467671,
},
["Ensemble: Todesritterrüstung des blutroten Gladiators"] = {
467672,
},
["Ensemble: Dämonenjägerrüstung des blutroten Gladiators"] = {
467673,
},
["Ensemble: Druidenrüstung des blutroten Gladiators"] = {
467674,
},
["Ensemble: Ruferrüstung des blutroten Gladiators"] = {
467675,
},
["Ensemble: Jägerrüstung des blutroten Gladiators"] = {
467676,
},
["Ensemble: Magierrüstung des blutroten Gladiators"] = {
467677,
},
["Ensemble: Mönchsrüstung des blutroten Gladiators"] = {
467678,
},
["Ensemble: Paladinrüstung des blutroten Gladiators"] = {
467679,
},
["Ensemble: Priesterrüstung des blutroten Gladiators"] = {
467680,
},
["Ensemble: Schurkenrüstung des blutroten Gladiators"] = {
467681,
},
["Ensemble: Schamanenrüstung des blutroten Gladiators"] = {
467682,
},
["Ensemble: Hexenmeisterrüstung des blutroten Gladiators"] = {
467683,
},
["Ensemble: Kriegerrüstung des blutroten Gladiators"] = {
467684,
},
["Elite-Ensemble: Todesritterrüstung des blutroten Gladiators"] = {
467685,
},
["Elite-Ensemble: Dämonenjägerrüstung des blutroten Gladiators"] = {
467686,
},
["Elite-Ensemble: Druidenrüstung des blutroten Gladiators"] = {
467687,
},
["Elite-Ensemble: Ruferrüstung des blutroten Gladiators"] = {
467688,
},
["Elite-Ensemble: Jägerrüstung des blutroten Gladiators"] = {
467689,
},
["Elite-Ensemble: Magierrüstung des blutroten Gladiators"] = {
467690,
},
["Elite-Ensemble: Mönchsrüstung des blutroten Gladiators"] = {
467691,
},
["Elite-Ensemble: Paladinrüstung des blutroten Gladiators"] = {
467692,
},
["Elite-Ensemble: Priesterrüstung des blutroten Gladiators"] = {
467693,
},
["Elite-Ensemble: Schurkenrüstung des blutroten Gladiators"] = {
467694,
},
["Elite-Ensemble: Schamanenrüstung des blutroten Gladiators"] = {
467695,
},
["Elite-Ensemble: Hexenmeisterrüstung des blutroten Gladiators"] = {
467696,
},
["Elite-Ensemble: Kriegerrüstung des blutroten Gladiators"] = {
467697,
},
["Arsenal: Waffen des blutroten Aspiranten"] = {
467698,
},
["Arsenal: Waffen des blutroten Gladiators"] = {
467699,
},
["Elite-Arsenal: Waffen des blutroten Gladiators"] = {
467700,
},
["Laterne des verlorenen Vrykul"] = {
467767,
},
["Capos geschmolzener Schlagring"] = {
467774,
},
["Schlüsselsteinkarte festlegen: Operation: Schleuse"] = {
467808,
},
["Ensemble: Stoffrüstung des Obsidianaspiranten"] = {
467943,
},
["Ensemble: Lederrüstung des Obsidianaspiranten"] = {
467944,
},
["Ensemble: Kettenrüstung des Obsidianaspiranten"] = {
467945,
},
["Ensemble: Plattenrüstung des Obsidianaspiranten"] = {
467946,
},
["Ensemble: Todesritterrüstung des Obsidiangladiators"] = {
467947,
},
["Ensemble: Dämonenjägerrüstung des Obsidiangladiators"] = {
467948,
},
["Ensemble: Druidenrüstung des Obsidiangladiators"] = {
467949,
},
["Ensemble: Ruferrüstung des Obsidiangladiators"] = {
467950,
},
["Ensemble: Jägerrüstung des Obsidiangladiators"] = {
467951,
},
["Ensemble: Magierrüstung des Obsidiangladiators"] = {
467952,
},
["Ensemble: Mönchsrüstung des Obsidiangladiators"] = {
467953,
},
["Ensemble: Paladinrüstung des Obsidiangladiators"] = {
467954,
},
["Ensemble: Priesterrüstung des Obsidiangladiators"] = {
467955,
},
["Ensemble: Schurkenrüstung des Obsidiangladiators"] = {
467956,
},
["Ensemble: Schamanenrüstung des Obsidiangladiators"] = {
467957,
},
["Ensemble: Hexenmeisterrüstung des Obsidiangladiators"] = {
467958,
},
["Ensemble: Kriegerrüstung des Obsidiangladiators"] = {
467959,
},
["Elite-Ensemble: Todesritterrüstung des Obsidiangladiators"] = {
467960,
},
["Elite-Ensemble: Dämonenjägerrüstung des Obsidiangladiators"] = {
467961,
},
["Elite-Ensemble: Druidenrüstung des Obsidiangladiators"] = {
467962,
},
["Elite-Ensemble: Ruferrüstung des Obsidiangladiators"] = {
467963,
},
["Elite-Ensemble: Jägerrüstung des Obsidiangladiators"] = {
467964,
},
["Elite-Ensemble: Magierrüstung des Obsidiangladiators"] = {
467965,
},
["Elite-Ensemble: Mönchsrüstung des Obsidiangladiators"] = {
467966,
},
["Elite-Ensemble: Paladinrüstung des Obsidiangladiators"] = {
467967,
},
["Elite-Ensemble: Priesterrüstung des Obsidiangladiators"] = {
467968,
},
["Elite-Ensemble: Schurkenrüstung des Obsidiangladiators"] = {
467969,
},
["Elite-Ensemble: Schamanenrüstung des Obsidiangladiators"] = {
467970,
},
["Elite-Ensemble: Hexenmeisterrüstung des Obsidiangladiators"] = {
467971,
},
["Elite-Ensemble: Kriegerrüstung des Obsidiangladiators"] = {
467972,
},
["Arsenal: Waffen des Obsidiangladiators"] = {
467973,
467974,
},
["Verkleidung als Lorenhallhalunke"] = {
467987,
},
["Elite-Arsenal: Waffen des Obsidiangladiators"] = {
468006,
},
["Umschnallrakete"] = {
468016,
},
["Sturmgebundene Rune des Runenmagiers"] = {
468033,
},
["Kugel des Nachtflutwellenbeugers"] = {
468034,
},
["Verfluchter Piratenschädel"] = {
468035,
},
["Triumphales Säckchen geschnitzter Lorenhallwappen"] = {
468040,
},
["Festtagsbündel runenverzierter Lorenhallwappen"] = {
468045,
},
["Goblingreifkette"] = {
468063,
},
["Magnetomech des Schrottmaestros"] = {
468068,
},
["Ensemble: Stoffrüstung des tiefgrünen Aspiranten"] = {
468085,
},
["Ensemble: Lederrüstung des tiefgrünen Aspiranten"] = {
468086,
},
["Ensemble: Kettenrüstung des tiefgrünen Aspiranten"] = {
468087,
},
["Ensemble: Plattenrüstung des tiefgrünen Aspiranten"] = {
468088,
},
["Ensemble: Todesritterrüstung des tiefgrünen Gladiators"] = {
468089,
},
["Ensemble: Dämonenjägerrüstung des tiefgrünen Gladiators"] = {
468090,
},
["Ensemble: Druidenrüstung des tiefgrünen Gladiators"] = {
468091,
},
["Ensemble: Ruferrüstung des tiefgrünen Gladiators"] = {
468092,
},
["Ensemble: Jägerrüstung des tiefgrünen Gladiators"] = {
468093,
},
["Ensemble: Magierrüstung des tiefgrünen Gladiators"] = {
468094,
},
["Ensemble: Mönchsrüstung des tiefgrünen Gladiators"] = {
468095,
},
["Ensemble: Paladinrüstung des tiefgrünen Gladiators"] = {
468096,
},
["Ensemble: Priesterrüstung des tiefgrünen Gladiators"] = {
468097,
},
["Ensemble: Schurkenrüstung des tiefgrünen Gladiators"] = {
468098,
},
["Ensemble: Schamanenrüstung des tiefgrünen Gladiators"] = {
468099,
},
["Ensemble: Hexenmeisterrüstung des tiefgrünen Gladiators"] = {
468100,
},
["Ensemble: Kriegerrüstung des tiefgrünen Gladiators"] = {
468101,
},
["Elite-Ensemble: Todesritterrüstung des tiefgrünen Gladiators"] = {
468102,
},
["Elite-Ensemble: Dämonenjägerrüstung des tiefgrünen Gladiators"] = {
468103,
},
["Elite-Ensemble: Druidenrüstung des tiefgrünen Gladiators"] = {
468104,
},
["Elite-Ensemble: Ruferrüstung des tiefgrünen Gladiators"] = {
468105,
},
["Elite-Ensemble: Jägerrüstung des tiefgrünen Gladiators"] = {
468106,
},
["Elite-Ensemble: Magierrüstung des tiefgrünen Gladiators"] = {
468107,
},
["Elite-Ensemble: Mönchsrüstung des tiefgrünen Gladiators"] = {
468108,
},
["Elite-Ensemble: Paladinrüstung des tiefgrünen Gladiators"] = {
468109,
},
["Elite-Ensemble: Priesterrüstung des tiefgrünen Gladiators"] = {
468110,
},
["Elite-Ensemble: Schurkenrüstung des tiefgrünen Gladiators"] = {
468111,
},
["Elite-Ensemble: Schamanenrüstung des tiefgrünen Gladiators"] = {
468112,
},
["Elite-Ensemble: Hexenmeisterrüstung des tiefgrünen Gladiators"] = {
468113,
},
["Elite-Ensemble: Kriegerrüstung des tiefgrünen Gladiators"] = {
468114,
},
["Arsenal: Waffen des tiefgrünen Gladiators"] = {
468115,
468116,
},
["Elite-Arsenal: Waffen des tiefgrünen Gladiators"] = {
468117,
},
["Beutel verwitterter Lorenhallwappen"] = {
468148,
},
["Säckchen geschnitzter Lorenhallwappen"] = {
468151,
},
["Bündel runenverzierter Lorenhallwappen"] = {
468153,
},
["Lathe Faceter"] = {
468158,
},
["[DNT] Summon Voidfire"] = {
468178,
},
["Reven"] = {
468186,
},
["Gezimmerte Himmelsschlange"] = {
468205,
},
["Gezimmertes Himmelsschlängelchen"] = {
468228,
},
["Gemütlicher Gartenstuhl"] = {
468291,
},
["Karazhanschmarotzer"] = {
468338,
},
["Verzauberter Zaubertuchteppich"] = {
468353,
},
["Astralzündung"] = {
468717,
},
["Fundbürotruhe auspacken"] = {
468732,
},
["Horn von Hammerfall"] = {
468739,
},
["Entsperren"] = {
468888,
},
["Wunderkugel"] = {
473040,
},
["Bronzedrachenfeiertitel: Schürfer des Geschmolzenen Kerns"] = {
469046,
},
["Bronzedrachenfeiertitel: Absolvent von Karazhan"] = {
469048,
},
["Leuchtender Schutz"] = {
469098,
},
["Probenwurf"] = {
469242,
},
["Briefe"] = {
469256,
},
["Handgelenksrüstung herstellen"] = {
469454,
},
["Taillenrüstung herstellen"] = {
469455,
},
["Schulterrüstung herstellen"] = {
469456,
},
["Beinrüstung herstellen"] = {
469457,
},
["Kopfrüstung herstellen"] = {
469458,
},
["Handrüstung herstellen"] = {
469459,
},
["Gehärtetes Banner der Algari"] = {
469612,
},
["Geachtetes Banner der Algari"] = {
469613,
},
["Freies Banner der Algari"] = {
469614,
},
["[Saison] Banner der Algari"] = {
469615,
},
["Prestigeträchtiges Banner des geschmiedeten Champions"] = {
469616,
},
["Prestigeträchtiges Banner des geachteten Champions"] = {
469617,
},
["Prestigeträchtiges Banner des astralen Champions"] = {
469618,
},
["[Saison] Prestigeträchtiges Banner des Champions"] = {
469619,
},
["Gießt Pflanze"] = {
469643,
},
["Ensemble: Ornat des Zauberbinders von Kaltarra"] = {
469657,
},
["Ensemble: Kampfplatte des Jotunheimberserkers"] = {
469658,
},
["Ensemble: Kampfplatte der Todesbringerin der Ymirjar"] = {
469659,
},
["Ensemble: Paket des Spähers von Brunnhildar"] = {
469660,
},
["Ensemble: Zierrat des Pirschers der Drakkari"] = {
469661,
},
["Ensemble: Gewänder des Hexenmeisters des Schattenmondklans"] = {
469663,
},
["Ensemble: Gewandung des Priesters der Auchenai"] = {
469664,
},
["Ensemble: Gewandung von Telhamant Anachoret"] = {
469665,
},
["Ensemble: Schlachtausrüstung des Mystikers der Felsfäuste"] = {
469666,
},
["Ensemble: Schlachtausrüstung des cenarischen Heilers"] = {
469667,
},
["Herz von Roccor"] = {
469768,
},
["Für die Allianz"] = {
1267100,
},
["Auge von Kezan"] = {
469888,
},
["Golemgetriebe"] = {
469915,
},
["Trott'rels Rufrune"] = {
469922,
},
["Geschmolzener Eisenfeind"] = {
469933,
},
["Führungsstock der Weisheit"] = {
469936,
},
["Feuriger Stachel"] = {
469951,
},
["<DNT> Tier 2 Set"] = {
469958,
},
["Torqs großer roter Knopf"] = {
470042,
470286,
},
["S.A.D."] = {
470055,
},
["Sturm verlassen"] = {
470530,
},
["Sengender Dolch"] = {
470634,
},
["Ultimativer Noggenfogger Deluxe"] = {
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
["Glyphe 'Arkaner Familiar'"] = {
470970,
},
["Biokuppelstabilisator"] = {
470993,
},
["Leuchtendos Pilotenlicht"] = {
471057,
471142,
},
["Gangzwingers Fernsteuerung"] = {
471058,
471059,
},
["Spieloplatt"] = {
471063,
},
["Traditionelle Aszendenz"] = {
471066,
},
["Knirschi"] = {
471121,
},
["Vertrag: Die Kartelle von Lorenhall"] = {
471128,
471130,
471131,
471132,
},
["Megamagnet des Schrottmaestros"] = {
471211,
471212,
},
["Flaschendienst des Garbagio"] = {
471213,
471214,
},
["Abscheuliche Verseuchung"] = {
471316,
},
["Flugsack des Testpiloten"] = {
471383,
},
["Funkelknack"] = {
471479,
},
["Energetische Aszendenz"] = {
471528,
},
["Zeitige Summbiene"] = {
471538,
},
["Mugs Mummkrug"] = {
471548,
},
["Thrayir, Augen der Sirene"] = {
471562,
},
["Hallradio"] = {
471567,
},
["Mittlerverkleidung"] = {
471610,
},
["Comboangriff"] = {
471633,
},
["Himmelsbeschuss"] = {
471717,
472390,
472403,
472406,
},
["Offensiv: Himmelsbeschuss"] = {
471665,
},
["Hakenkralle"] = {
471696,
},
["Gewagtes Geschenk"] = {
471751,
},
["Ensemble: Stoffrüstung des geschmiedeten Aspiranten"] = {
471764,
},
["Ensemble: Lederrüstung des geschmiedeten Aspiranten"] = {
471765,
},
["Ensemble: Kettenrüstung des geschmiedeten Aspiranten"] = {
471766,
},
["Ensemble: Plattenrüstung des geschmiedeten Aspiranten"] = {
471767,
},
["Ensemble: Todesritterrüstung des geschmiedeten Gladiators"] = {
471768,
},
["Ensemble: Dämonenjägerrüstung des geschmiedeten Gladiators"] = {
471769,
},
["Ensemble: Druidenrüstung des geschmiedeten Gladiators"] = {
471770,
},
["Ensemble: Ruferrüstung des geschmiedeten Gladiators"] = {
471771,
},
["Ensemble: Jägerrüstung des geschmiedeten Gladiators"] = {
471772,
},
["Ensemble: Magierrüstung des geschmiedeten Gladiators"] = {
471773,
},
["Ensemble: Mönchsrüstung des geschmiedeten Gladiators"] = {
471774,
},
["Ensemble: Paladinrüstung des geschmiedeten Gladiators"] = {
471775,
},
["Ensemble: Priesterrüstung des geschmiedeten Gladiators"] = {
471776,
},
["Ensemble: Schurkenrüstung des geschmiedeten Gladiators"] = {
471777,
},
["Ensemble: Schamanenrüstung des geschmiedeten Gladiators"] = {
471778,
},
["Ensemble: Hexenmeisterrüstung des geschmiedeten Gladiators"] = {
471779,
},
["Ensemble: Kriegerrüstung des geschmiedeten Gladiators"] = {
471780,
},
["Ensemble: Todesritterrüstung des geschmiedeten Elitegladiators"] = {
471781,
},
["Ensemble: Dämonenjägerrüstung des geschmiedeten Elitegladiators"] = {
471782,
},
["Ensemble: Druidenrüstung des geschmiedeten Elitegladiators"] = {
471783,
},
["Ensemble: Ruferrüstung des geschmiedeten Elitegladiators"] = {
471784,
},
["Ensemble: Jägerrüstung des geschmiedeten Elitegladiators"] = {
471785,
},
["Ensemble: Magierrüstung des geschmiedeten Elitegladiators"] = {
471786,
},
["Ensemble: Mönchsrüstung des geschmiedeten Elitegladiators"] = {
471787,
},
["Ensemble: Paladinrüstung des geschmiedeten Elitegladiators"] = {
471788,
},
["Ensemble: Priesterrüstung des geschmiedeten Elitegladiators"] = {
471789,
},
["Ensemble: Schurkenrüstung des geschmiedeten Elitegladiators"] = {
471790,
},
["Ensemble: Schamanenrüstung des geschmiedeten Elitegladiators"] = {
471791,
},
["Ensemble: Hexenmeisterrüstung des geschmiedeten Elitegladiators"] = {
471792,
},
["Ensemble: Kriegerrüstung des geschmiedeten Elitegladiators"] = {
471793,
},
["Ensemble: Stoffrüstung des geachteten Aspiranten"] = {
471794,
},
["Ensemble: Lederrüstung des geachteten Aspiranten"] = {
471795,
},
["Ensemble: Kettenrüstung des geachteten Aspiranten"] = {
471796,
},
["Plauderschnabel"] = {
471798,
},
["Ensemble: Plattenrüstung des geachteten Aspiranten"] = {
471812,
},
["Ensemble: Todesritterrüstung des geachteten Gladiators"] = {
471813,
},
["Ensemble: Dämonenjägerrüstung des geachteten Gladiators"] = {
471814,
},
["Ensemble: Druidenrüstung des geachteten Gladiators"] = {
471815,
},
["Ensemble: Ruferrüstung des geachteten Gladiators"] = {
471816,
},
["Ensemble: Jägerrüstung des geachteten Gladiators"] = {
471817,
},
["Ensemble: Magierrüstung des geachteten Gladiators"] = {
471818,
},
["Ensemble: Mönchsrüstung des geachteten Gladiators"] = {
471819,
},
["Ensemble: Paladinrüstung des geachteten Gladiators"] = {
471820,
},
["Ensemble: Priesterrüstung des geachteten Gladiators"] = {
471821,
},
["Ensemble: Schurkenrüstung des geachteten Gladiators"] = {
471822,
},
["Ensemble: Schamanenrüstung des geachteten Gladiators"] = {
471823,
},
["Ensemble: Hexenmeisterrüstung des geachteten Gladiators"] = {
471824,
},
["Ensemble: Kriegerrüstung des geachteten Gladiators"] = {
471825,
},
["Ensemble: Todesritterrüstung des geachteten Elitegladiators"] = {
471826,
},
["Ensemble: Dämonenjägerrüstung des geachteten Elitegladiators"] = {
471827,
},
["Ensemble: Druidenrüstung des geachteten Elitegladiators"] = {
471828,
},
["Ensemble: Ruferrüstung des geachteten Elitegladiators"] = {
471829,
},
["Ensemble: Jägerrüstung des geachteten Elitegladiators"] = {
471830,
},
["Ensemble: Magierrüstung des geachteten Elitegladiators"] = {
471831,
},
["Ensemble: Mönchsrüstung des geachteten Elitegladiators"] = {
471832,
},
["Ensemble: Paladinrüstung des geachteten Elitegladiators"] = {
471833,
},
["Ensemble: Priesterrüstung des geachteten Elitegladiators"] = {
471834,
},
["Ensemble: Schurkenrüstung des geachteten Elitegladiators"] = {
471835,
},
["Ensemble: Schamanenrüstung des geachteten Elitegladiators"] = {
471836,
},
["Ensemble: Hexenmeisterrüstung des geachteten Elitegladiators"] = {
471837,
},
["Ensemble: Kriegerrüstung des geachteten Elitegladiators"] = {
471838,
},
["Laborratte"] = {
471895,
},
["Quetscher"] = {
471899,
},
["Glotzi"] = {
471900,
},
["Strolchi"] = {
471901,
},
["Schieber"] = {
471902,
},
["Grinser"] = {
471903,
},
["Lafen"] = {
471904,
},
["Trottel"] = {
471907,
},
["Raketenfaust"] = {
471918,
},
["Fassschubser der Schwarzmeer AG"] = {
471920,
},
["Vertreter der Venture Co."] = {
471921,
},
["Mister TIEFENFORSCHER"] = {
471922,
},
["Persönlicher Pionier"] = {
471923,
},
["Handlanger des Dampfdruckkartells"] = {
471924,
},
["Schrottschlepper des Bilgewasserkartells"] = {
471925,
},
["Minileuchtendo"] = {
471933,
},
["Megamechagorilla"] = {
471935,
},
["Scharlachroter Mechasaurier"] = {
471939,
},
["Professor Prügel"] = {
471940,
},
["Mechaziesel"] = {
471941,
},
["Wellenbrechermechasaurier"] = {
471942,
},
["Smaragdgrüner Mechasaurier"] = {
471944,
},
["Minitorq"] = {
471945,
},
["Eisenhuhn"] = {
471946,
},
["Ensemble: Stoffrüstung des astralen Aspiranten"] = {
471959,
},
["Ensemble: Lederrüstung des astralen Aspiranten"] = {
471960,
},
["Ensemble: Kettenrüstung des astralen Aspiranten"] = {
471961,
},
["Ensemble: Plattenrüstung des astralen Aspiranten"] = {
471962,
},
["Ensemble: Todesritterrüstung des astralen Gladiators"] = {
471963,
},
["Ensemble: Dämonenjägerrüstung des astralen Gladiators"] = {
471964,
},
["Ensemble: Druidenrüstung des astralen Gladiators"] = {
471965,
},
["Ensemble: Ruferrüstung des astralen Gladiators"] = {
471966,
},
["Ensemble: Jägerrüstung des astralen Gladiators"] = {
471967,
},
["Ensemble: Magierrüstung des astralen Gladiators"] = {
471968,
},
["Ensemble: Mönchsrüstung des astralen Gladiators"] = {
471969,
},
["Ensemble: Paladinrüstung des astralen Gladiators"] = {
471970,
},
["Ensemble: Priesterrüstung des astralen Gladiators"] = {
471971,
},
["Ensemble: Schurkenrüstung des astralen Gladiators"] = {
471972,
},
["Ensemble: Schamanenrüstung des astralen Gladiators"] = {
471973,
},
["Ensemble: Hexenmeisterrüstung des astralen Gladiators"] = {
471974,
},
["Ensemble: Kriegerrüstung des astralen Gladiators"] = {
471975,
},
["Ensemble: Todesritterrüstung des astralen Elitegladiators"] = {
471976,
},
["Ensemble: Dämonenjägerrüstung des astralen Elitegladiators"] = {
471977,
},
["Ensemble: Druidenrüstung des astralen Elitegladiators"] = {
471978,
},
["Ensemble: Ruferrüstung des astralen Elitegladiators"] = {
471979,
},
["Ensemble: Jägerrüstung des astralen Elitegladiators"] = {
471980,
},
["Ensemble: Magierrüstung des astralen Elitegladiators"] = {
471981,
},
["Ensemble: Mönchsrüstung des astralen Elitegladiators"] = {
471982,
},
["Ensemble: Paladinrüstung des astralen Elitegladiators"] = {
471983,
},
["Ensemble: Priesterrüstung des astralen Elitegladiators"] = {
471984,
},
["Ensemble: Schurkenrüstung des astralen Elitegladiators"] = {
471985,
},
["Ensemble: Schamanenrüstung des astralen Elitegladiators"] = {
471986,
},
["Ensemble: Hexenmeisterrüstung des astralen Elitegladiators"] = {
471987,
},
["Ensemble: Kriegerrüstung des astralen Elitegladiators"] = {
471988,
},
["Arsenal: Waffen des geschmiedeten Aspiranten"] = {
472010,
},
["Arsenal: Waffen des geschmiedeten Gladiators"] = {
472011,
},
["Arsenal: Waffen des geschmiedeten Elitegladiators"] = {
472012,
},
["Arsenal: Waffen des geachteten Aspiranten"] = {
472013,
},
["Arsenal: Waffen des geachteten Gladiators"] = {
472014,
},
["Arsenal: Waffen des geachteten Elitegladiators"] = {
472015,
},
["Lorenhallvorräte"] = {
472017,
},
["Arsenal: Waffen des astralen Aspiranten"] = {
472021,
},
["Arsenal: Waffen des astralen Gladiators"] = {
472022,
},
["Arsenal: Waffen des astralen Elitegladiators"] = {
472023,
},
["Blut-Ex"] = {
1219478,
},
["Turbo-Entzug 5000"] = {
472125,
},
["Teufelsfledermaus des astralen Gladiators"] = {
472157,
},
["Tüpfelchen"] = {
472194,
},
["Umverlegungsmodul"] = {
1217281,
},
["Mondwerfer"] = {
472253,
},
["add decor item test"] = {
472255,
},
["Lebende Rose"] = {
472439,
},
["Ensemble: Wahrlich herzliche Schultern"] = {
472477,
},
["Feger der Liebeshexe"] = {
472479,
},
["Feger von Silbermond"] = {
472487,
},
["Feger der Zwielichthexe"] = {
472488,
},
["Feger der Himmelshexe"] = {
472489,
},
["Einstellen"] = {
472491,
472612,
472613,
472614,
},
["Ensemble: Herzliche Schultern der Himmelshexe"] = {
472509,
},
["Ensemble: Herzliche Schultern der Zwielichthexe"] = {
472514,
},
["Vantusrune: Lorenhall"] = {
472516,
1222234,
1222239,
},
["Vantusrune: Befreiung von Lorenhall"] = {
472951,
},
["Marmaduke"] = {
472536,
},
["Knallbonbon"] = {
472725,
},
["4r831755CHU7Z-Inspektion"] = {
472737,
},
["Die Lied des Wellenbrechers"] = {
472752,
},
["In Käferteile zerteilen"] = {
472756,
},
["Behälter mit hochprofitablem Schlick"] = {
472770,
},
["Kiste mit mäßig profitablem Schlick"] = {
472772,
},
["Schachtel mit leicht profitablem Schlick"] = {
472773,
},
["Unterstützung: Leerenriss"] = {
472869,
},
["G.R.A.V.-Handschuh"] = {
472908,
},
["Breeeennt!"] = {
472989,
},
["Ensemble: Glänzende Gewänder der Himmel"] = {
473025,
},
["Ensemble: Strahlende Gewänder der Himmel"] = {
473026,
},
["Leichenreiniger"] = {
473069,
},
["[DNT] Blocker"] = {
1247021,
},
["Felsenhund Mica"] = {
473127,
},
["Sowiezis altmodischer Wellenbrecher"] = {
473137,
},
["Flaschenstein"] = {
473163,
},
["Bronzegoblinwellenschredder"] = {
473188,
},
["Wanderer Liu"] = {
473300,
},
["Pheromonzerstäuber"] = {
473353,
474034,
},
["Für Zauberwirken rekonfigurieren"] = {
473400,
},
["Für Nahkampf rekonfigurieren"] = {
473401,
},
["G.O.L.E.M. Jr."] = {
473407,
},
["Zischsaft"] = {
473434,
},
["Garstkiemengestank"] = {
473468,
},
["Janis Müllhaufen"] = {
473472,
},
["Nullbombe"] = {
473548,
},
["Meeksi Wuschelpelz"] = {
473739,
},
["Meeksi Weichtatz"] = {
473741,
},
["Meeksi Rolltatze"] = {
473743,
},
["Meeksi Teebüschel"] = {
473744,
},
["Meeksi Bräudieb"] = {
473745,
},
["Kobaltblaue Uhrwerkstracht"] = {
473777,
},
["Goldene Uhrwerkstracht"] = {
473778,
},
["Grüne Uhrwerkstracht"] = {
473779,
},
["Violette Uhrwerkstracht"] = {
473780,
},
["Aura des Zeloten"] = {
473810,
473813,
473819,
473823,
473828,
},
["Offensiv: Aura des Zeloten"] = {
473811,
},
["Wilde alabasterfarbene Kampfschildkröte"] = {
473861,
},
["Grüne Uhrwerkvorrichtungenkollektion"] = {
473926,
},
["Aufziehwauwau"] = {
473942,
},
["Aufziehbello"] = {
473945,
},
["\"Knuddelente\""] = {
473953,
},
["Kaja'Cola X-trem"] = {
473977,
},
["Megadose Kaja'Cola X-trem"] = {
473978,
},
["Multipack Kaja'Cola"] = {
473980,
},
["Prismatischer Schnappdrache"] = {
474086,
},
["Vorratskiste von Heilsturz"] = {
474100,
},
["Türkises Schnappdrachenleckerli"] = {
474103,
},
["Matschiges Schnappdrachenleckerli"] = {
474106,
},
["Tintiges Schnappdrachenleckerli"] = {
474108,
},
["In Kaja'Cola geschmortes Schnappdrachenleckerli"] = {
474109,
},
["Sturmerfülltes Schnappdrachenleckerli"] = {
474110,
},
["Majestätisches Schnappdrachenleckerli"] = {
474111,
},
["Blutrotes Schnappdrachenleckerli"] = {
474112,
},
["Sandiges Schnappdrachenleckerli"] = {
474113,
},
["Brisenfeder rufen"] = {
474121,
474650,
474651,
474652,
},
["Tiefenforscherverkleidung"] = {
474420,
},
["Mondfestgewand"] = {
474638,
},
["Mondfestgewand - Pink"] = {
474639,
},
["Mondfestgewand - Violett"] = {
474640,
},
["Mondfestgewand - Türkis"] = {
474641,
},
["Unterstützung: Brisenfeder rufen"] = {
474653,
},
["Grumpling freischalten"] = {
474688,
},
["Dr. Schrottheil"] = {
1213303,
1213431,
},
["Kodex des Archivars"] = {
1213428,
},
["Spiegelkabinettlinse"] = {
1213432,
1214603,
},
["Goblinglibbergranate"] = {
1213437,
1214609,
},
["Glyphe 'Zwielichtpistolenschuss'"] = {
1213512,
1213581,
},
["Glyphe 'Goldpistolenschuss'"] = {
1213514,
1213582,
},
["Glyphe 'Admiralpistolenschuss'"] = {
1213515,
1213583,
},
["Glyphe 'Aschenwindpistolenschuss'"] = {
1213517,
1213561,
},
["Automatischer Fußbombenspender"] = {
1234022,
},
["Glyphe 'Blutsegelpistolenschuss'"] = {
1213584,
},
["Geheiligte Auslegung"] = {
1213974,
},
["22H-Rennreifen"] = {
1213620,
},
["Anfängerset des Tiefenforschers"] = {
1213630,
1246296,
1269869,
1298425,
},
["Tiefenforschertasche der kosmetischen Überraschung"] = {
1213632,
1246295,
1269871,
1316982,
},
["Dekorativer Gartenflamingo"] = {
1213663,
},
["Add Decor 404 To Storage"] = {
1213697,
},
["Kernwiederverwertungseinheit"] = {
1213757,
1213760,
1214704,
},
["Knisterschrei"] = {
1213821,
},
["Krabblerbiss"] = {
1213831,
},
["Ensemble: Unentzündeter wachsgewobener Schmuck"] = {
1213839,
},
["Ensemble: Mykonische Schale"] = {
1213840,
},
["Ensemble: Ketten des stygischen Meers"] = {
1213842,
},
["Ensemble: Aegis der verborgenen Sterne"] = {
1213843,
},
["Arsenal: Waffen von Heilsturz"] = {
1213858,
},
["Teebüschelzähmer"] = {
1213903,
},
["Vollbauchrolltatze"] = {
1213933,
},
["Hymne der Flamme"] = {
1213975,
},
["Netzbombe tragen"] = {
1214026,
},
["Sturmgebrannte Beute"] = {
1214033,
},
["Megamechakräfte kombinieren"] = {
1214131,
},
["Der Jastordiamant"] = {
1214161,
1214822,
},
["Gestohlene Waren"] = {
1214202,
1214231,
},
["Sakraditchronik"] = {
1214287,
},
["[DNT] Game Points"] = {
1214354,
},
["Ensemble: Gewänder des Runenschreibers"] = {
1214435,
},
["Ensemble: Blutspäherrüstung"] = {
1214436,
},
["Ensemble: Ornat des Hydraschlächters"] = {
1214437,
},
["Ensemble: Rüstung des Gezeitenbrechers"] = {
1214438,
},
["Ensemble: Gewand des abenteuerlustigen Lampenanzünders"] = {
1214439,
},
["Ensemble: Gewand des geheiligten Reisenden"] = {
1214441,
},
["Ensemble: Gemütliche Kleidung des Strandparadieses"] = {
1214443,
},
["Ensemble: Sonnengetränkte Kleidung"] = {
1214444,
},
["Ensemble: Kleidung des eingerosteten Rabauken"] = {
1214445,
},
["Ensemble: Gemütliche Kleidung des Südmeerkreuzfahrers"] = {
1214446,
},
["Ensemble: Bergungsausrüstung"] = {
1214447,
},
["Ensemble: Uniform des erweckten Botschafters"] = {
1214450,
},
["Ensemble: Gewand des Bilgeschrubbers"] = {
1214488,
},
["Ensemble: Gestohlene Kleidung des Seefahrers"] = {
1214489,
},
["Ensemble: Salzbefleckte Tracht"] = {
1214490,
},
["Schreibtisch-in-der-Kiste"] = {
1214519,
},
["Blaubeerenexplosion Deluxe"] = {
1214551,
1248417,
},
["Austernausbruch Omega"] = {
1214555,
1248415,
},
["Ultraorange Ultimativ"] = {
1214556,
1248410,
},
["Mangorowahnsinn Extra"] = {
1214574,
1248416,
},
["Kaja Klassik-Originalgeschmack"] = {
1214575,
1248409,
},
["Turbulenter Runenschlüssel"] = {
1214587,
},
["Zyklonischer Runenschlüssel"] = {
1214588,
},
["Strömender Runenschlüssel"] = {
1214589,
},
["Wirbelnder Runenschlüssel"] = {
1214592,
},
["Donnernder Runenschlüssel"] = {
1214593,
},
["Mechanokernverstärker"] = {
1214787,
},
["Himmelsjäger von Nachtsturz"] = {
1214920,
},
["Sprengmeister 3000"] = {
1214939,
1214941,
},
["Ur'zulfleischreißer"] = {
1214940,
},
["Brutling von Sinestra"] = {
1214946,
},
["Kupfermähnenqilen"] = {
1214974,
},
["Magierklassenset, Feuer, 11.1, 2 Teile"] = {
1215132,
},
["Magierklassenset, Frost, 11.1, 2 Teile"] = {
1215133,
},
["Magierklassenset, Arkan, 11.1, 2 Teile"] = {
1215136,
},
["Papas prächtiger Putter"] = {
1215238,
},
["Ensemble: Gewänder des verdrehten Hains"] = {
1215252,
},
["Ensemble: Kampfplatte des Zwielichtzeloten"] = {
1215261,
},
["Ensemble: Gewand des Zwielichtjägers"] = {
1215262,
},
["Ensemble: Ornat des Zwielichtakolythen"] = {
1215263,
},
["Ensemble: Gewänder des Priesters von Karabor"] = {
1215307,
},
["Ensemble: Ornat des Konstrukteurs von Shattrath"] = {
1215310,
},
["Ensemble: Jagdausrüstung des Klippenpirschers von Gorgrond"] = {
1215311,
},
["Ensemble: Plattenschutz des Anachoreten des Schattenmondklans"] = {
1215314,
},
["Mechfreundin Maya"] = {
1215317,
},
["Priesterklassenset, Heilig, 11.1, 2 Teile"] = {
1215319,
1215533,
},
["Ensemble: Gewand des Invasionspirschers"] = {
1215340,
},
["Ensemble: Ausrüstung des Schlachtheilers der Verheerten Küste"] = {
1215342,
},
["Ensemble: Ausrüstung des Drachenjägers"] = {
1215343,
},
["Ensemble: Schlachtausrüstung des Drekirjarkriegers"] = {
1215344,
},
["Atomarer Regoblinierer"] = {
1215362,
},
["Kaltgetränke präsentieren"] = {
1215364,
},
["Kaja'Cola-Enthusiast"] = {
1215373,
},
["Bester Sonnentropfen"] = {
1219518,
},
["Archivarenchassis"] = {
1215422,
},
["Erweckte Vorratskiste"] = {
1215461,
},
["Glitzernder Kammersplitter"] = {
1215470,
},
["Priesterklassenset, Disziplin, 11.1, 2 Teile"] = {
1215500,
},
["Druidenklassenset, Wiederherstellung, 11.1, 2 Teile"] = {
1215502,
},
["Schamanenklassenset, Wiederherstellung, 11.1, 2 Teile"] = {
1215538,
},
["Mönchsklassenset, Nebelwirker, 11.1, 2 Teile"] = {
1215543,
},
["Ruferklassenset, Bewahrung, 11.1, 2 Teile"] = {
1215549,
},
["Gleich explodierendes Feuerwerk"] = {
1215564,
},
["Durchtrennt den Draht!"] = {
1215566,
},
["Mönchsklassenset, Nebelwirker, 11.1, 4 Teile"] = {
1215609,
},
["Ruferklassenset, Bewahrung, 11.1, 4 Teile"] = {
1215610,
},
["Schamanenklassenset, Wiederherstellung, 11.1, 4 Teile"] = {
1215611,
},
["Paladinklassenset, Heilig, 11.1, 4 Teile"] = {
1215613,
},
["Druidenklassenset, Wiederherstellung, 11.1, 4 Teile"] = {
1215619,
},
["Priesterklassenset, Disziplin, 11.1, 4 Teile"] = {
1215621,
},
["Priesterklassenset, Heilig, 11.1, 4 Teile"] = {
1215623,
},
["Magierklassenset, Arkan, 11.1, 4 Teile"] = {
1215624,
},
["Magierklassenset, Frost, 11.1, 4 Teile"] = {
1215629,
},
["Magierklassenset, Feuer, 11.1, 4 Teile"] = {
1215632,
},
["Jägerklassenset, Treffsicherheit, 11.1, 2 Teile"] = {
1215633,
},
["Jägerklassenset, Tierherrschaft, 11.1, 2 Teile"] = {
1215634,
},
["Jägerklassenset, Tierherrschaft, 11.1, 4 Teile"] = {
1215644,
},
["Jägerklassenset, Treffsicherheit, 11.1, 4 Teile"] = {
1215645,
},
["Schamanenklassenset, Elementar, 11.1, 2 Teile"] = {
1215675,
},
["Schamanenklassenset, Elementar, 11.1, 4 Teile"] = {
1215676,
},
["Hexenmeisterklassenset, Gebrechen, 11.1, 2 Teile"] = {
1215678,
},
["Hexenmeisterklassenset, Dämonologie, 11.1, 2 Teile"] = {
1215679,
},
["Hexenmeisterklassenset, Zerstörung, 11.1, 2 Teile"] = {
1215680,
},
["Hexenmeisterklassenset, Zerstörung, 11.1, 4 Teile"] = {
1215681,
},
["Hexenmeisterklassenset, Dämonologie, 11.1, 4 Teile"] = {
1215682,
},
["Hexenmeisterklassenset, Gebrechen, 11.1, 4 Teile"] = {
1215683,
},
["Ruferklassenset, Verheerung, 11.1, 2 Teile"] = {
1215687,
},
["Ruferklassenset, Verstärkung, 11.1, 2 Teile"] = {
1215689,
},
["Ruferklassenset, Verstärkung, 11.1, 4 Teile"] = {
1215691,
},
["Ruferklassenset, Verheerung, 11.1, 4 Teile"] = {
1215692,
},
["Druidenklassenset, Gleichgewicht, 11.1, 2 Teile"] = {
1215695,
},
["Druidenklassenset, Gleichgewicht, 11.1, 4 Teile"] = {
1215698,
},
["Priesterklassenset, Schatten, 11.1, 2 Teile"] = {
1215702,
},
["Priesterklassenset, Schatten, 11.1, 4 Teile"] = {
1215703,
},
["Paladinklassenset, Vergeltung, 11.1, 2 Teile"] = {
1215707,
},
["Paladinklassenset, Vergeltung, 11.1, 4 Teile"] = {
1215709,
},
["Schamanenklassenset, Verstärkung 11.1, 2 Teile"] = {
1215710,
},
["Schamanenklassenset, Verstärkung, 11.1, 4 Teile"] = {
1215712,
},
["Kriegerklassenset, Waffen, 11.1, 2 Teile"] = {
1215713,
},
["Kriegerklassenset, Furor, 11.1, 2 Teile"] = {
1215714,
},
["Kriegerklassenset, Furor, 11.1, 4 Teile"] = {
1215715,
},
["Kriegerklassenset, Waffen, 11.1, 4 Teile"] = {
1215716,
},
["Mönchsklassenset, Windläufer, 11.1, 2 Teile"] = {
1215717,
},
["Mönchsklassenset, Windläufer, 11.1, 4 Teile"] = {
1215718,
},
["Schurkenklassenset, Meucheln, 11.1, 2 Teile"] = {
1215719,
},
["Schurkenklassenset, Gesetzlos, 11.1, 2 Teile"] = {
1215720,
},
["Schurkenklassenset, Täuschung, 11.1, 2 Teile"] = {
1215721,
},
["Schurkenklassenset, Täuschung, 11.1, 4 Teile"] = {
1215722,
},
["Schurkenklassenset, Meucheln, 11.1, 4 Teile"] = {
1215724,
},
["Schurkenklassenset, Gesetzlos, 11.1, 4 Teile"] = {
1215725,
},
["Todesritterklassenset, Unheilig, 11.1, 2 Teile"] = {
1215726,
},
["Todesritterklassenset, Frost, 11.1, 2 Teile"] = {
1215727,
},
["Todesritterklassenset, Unheilig, 11.1, 4 Teile"] = {
1215728,
},
["Todesritterklassenset, Frost, 11.1, 4 Teile"] = {
1215729,
},
["Jägerklassenset, Überleben, 11.1, 2 Teile"] = {
1215730,
},
["Dämonenjägerklassenset, Verwüstung, 11.1, 2 Teile"] = {
1215731,
},
["Unvermeidbares Opfer"] = {
1215732,
},
["Druidenklassenset, Wildheit, 11.1, 2 Teile"] = {
1215734,
},
["Druidenklassenset, Wildheit, 11.1, 4 Teile"] = {
1215735,
},
["Druidenklassenset, Wächter, 11.1, 2 Teile"] = {
1215986,
},
["Paladinklassenset, Schutz, 11.1, 2 Teile"] = {
1215987,
},
["Druidenklassenset, Wächter, 11.1, 4 Teile"] = {
1215988,
},
["Paladinklassenset, Schutz, 11.1, 4 Teile"] = {
1215989,
},
["Dämonenjägerklassenset, Rachsucht, 11.1, 2 Teile"] = {
1215990,
},
["Dämonenjägerklassenset, Rachsucht, 11.1, 4 Teile"] = {
1215991,
},
["Todesritterklassenset, Blut, 11.1, 2 Teile"] = {
1215992,
},
["Todesritterklassenset, Blut, 11.1, 4 Teile"] = {
1215993,
},
["Kriegerklassenset, Schutz, 11.1, 2 Teile"] = {
1215994,
},
["Kriegerklassenset, Schutz, 11.1, 4 Teile"] = {
1215995,
},
["Mönchsklassenset, Braumeister, 11.1, 2 Teile"] = {
1215996,
},
["Mönchsklassenset, Braumeister, 11.1, 4 Teile"] = {
1215997,
},
["Jägerklassenset, Überleben, 11.1, 4 Teile"] = {
1216064,
},
["Ornamente des Perlmuttschmetterlings"] = {
1216097,
},
["Feuerwerkhut"] = {
1216099,
},
["Besonders helle Glühbirne"] = {
1216112,
},
["Ornamente des Frühlingsschmetterlings"] = {
1216148,
},
["Ornamente des blutfarbenen Monarchfalters"] = {
1216150,
},
["Ornamente des Mitternachtsschmetterlings"] = {
1216152,
},
["Wirkungsloser Trank"] = {
1216158,
},
["Explodierten Zünder aufstellen"] = {
1216162,
},
["Solider Würfel"] = {
1216185,
},
["Echo von N'Zoth"] = {
1216207,
1216213,
1216214,
},
["Geplünderte Artefakte"] = {
1216235,
},
["Ablenkender Floßmingo"] = {
1216285,
},
["Verschämtes Buch"] = {
1216398,
},
["Sha-verzerrte Wolkenschlange"] = {
1216422,
},
["Sha-verzerrter Reittiger"] = {
1216430,
},
["Sha-verzerrtes Teeservice"] = {
1216435,
},
["Aufgeladenes Aufwertungsset anwenden"] = {
1216517,
1216518,
1216519,
},
["Aufgeladenes Aufwertungsset"] = {
1216520,
},
["Königlicher flammender Feuerfalke"] = {
1216542,
},
["Heiterkeit"] = {
1216564,
},
["Rattenzahngift"] = {
1216603,
1216605,
},
["Verdächtiger Energietrank"] = {
1216625,
},
["Abgründiges Volt"] = {
1216712,
1216773,
},
["Überraschung aus Landros Beutekiste"] = {
1216746,
},
["Brenneruhr"] = {
1216749,
},
["GROSSE Brenneruhr"] = {
1216761,
},
["Neue Lackierung"] = {
1216778,
1216779,
1216780,
1216782,
},
["Markierender Pfeil"] = {
1216851,
},
["Ominöse Ölrückstände"] = {
1216916,
},
["Add Decor 496 To Storage"] = {
1216931,
},
["Astrale Energie"] = {
1217091,
},
["Anhänger der geachteten Legende"] = {
1217166,
},
["Add Decor 495 To Storage"] = {
1217177,
},
["Add Decor 497 To Storage"] = {
1217178,
},
["Stabilen Holzstuhl sammeln"] = {
1217181,
},
["C.H.E.T.T.-Liste"] = {
1217214,
1219241,
},
["11.1 Renown - Delves - Purchaseable Rare Delve Key - 2"] = {
1217225,
},
["11.1 Renown - Delves - Purchaseable Rare Delve Key - 1"] = {
1217226,
},
["Karmesinroter Schredderpanzer"] = {
1217235,
},
["Verlorene Stute des verrückten Jahrmarkts"] = {
1217340,
},
["Lebhaftes Dunkelmondstreitross"] = {
1217341,
},
["Violettes Dunkelmondstreitross"] = {
1217342,
},
["Schneeweißes Dunkelmondstreitross"] = {
1217343,
},
["Zees Ganovenhotline"] = {
1217356,
1217829,
},
["Schlammgewand des Waldbewohners"] = {
1217517,
},
["Schmetterlingsgewand des Waldbewohners"] = {
1217591,
},
["Blütengewand des Waldbewohners"] = {
1217592,
},
["Wurzelgewand des Waldbewohners"] = {
1217593,
},
["Add Decor 378 To Storage"] = {
1217678,
},
["Chef G"] = {
1217760,
},
["Experimenteller Goblin-Treibstoffzuschlag"] = {
1217891,
},
["Runden Wollteppich sammeln"] = {
1217904,
},
["Add Decor 520 To Storage"] = {
1217909,
},
["Verborgene Pistole"] = {
1217961,
},
["Schimmernebelfreiläufer"] = {
1217965,
},
["Perlmuttschmetterling"] = {
1217994,
},
["Rubinschmetterling"] = {
1218012,
},
["Frühlingsschmetterling"] = {
1218013,
},
["Nachthofkurier"] = {
1218014,
},
["Schließkassette der Deckhand"] = {
1218030,
},
["Smaragdschnecke"] = {
1218069,
},
["Ensemble: Kunterbuntes Maskenset"] = {
1218079,
},
["Schlüsselsteinaffix hinzufügen: Xal'ataths Handel: Pulsare"] = {
1218110,
},
["Banner des Dampfdruckkartells"] = {
1218160,
},
["Banner der Schwarzmeer AG"] = {
1218161,
},
["Banner der Venture Co."] = {
1218162,
},
["Add Decor 373 To Storage"] = {
1218165,
},
["Add Decor 374 To Storage"] = {
1218166,
},
["Schmiedeeisernen Kronleuchter mit drei Kerzen sammeln"] = {
1218167,
},
["Add Decor 379 To Storage"] = {
1218168,
},
["Schmiedeeiserne Stehlampe sammeln"] = {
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
["Leerenvernarbter Greif"] = {
1218229,
},
["Mechaverschrotter einsetzen"] = {
1218259,
},
["Käferhirn"] = {
1218293,
},
["Noggenfoggers Riesenauslese"] = {
1218297,
},
["Noggenfoggers Zwergenauslese"] = {
1218300,
},
["Autobewerberprototyp"] = {
1218301,
},
["Leerengeschmiedeter Hengst"] = {
1218305,
},
["Leerenvernarbte Rudelmutter"] = {
1218306,
},
["Leerenvernarbter Windreiter"] = {
1218307,
},
["Elektropunkturtestmodell"] = {
1218310,
},
["Noggenfoggers Frischeauslese"] = {
1218311,
},
["Ny'alothischer Schattenwurm"] = {
1218314,
},
["Verderbnis der Aspekte"] = {
1218316,
},
["Leerenkristallpanther"] = {
1218317,
1226650,
},
["Ensemble: Umhang des ewigen Potenzials"] = {
1218357,
},
["Auge des Chaos"] = {
1218378,
},
["Leerenvernarbter Papagei"] = {
1218379,
},
["Leerenvernarbter Skorpid"] = {
1218381,
},
["Leerenvernarbtes Weitschreiterküken"] = {
1218383,
},
["Add Decor 521 To Storage"] = {
1218384,
},
["[DNT] Diluted Potion of Celerity [Do Not Use]"] = {
1218387,
},
["Mysteriöse Schnelligkeit"] = {
1218388,
},
["[DNT] Concentrated Potion of Celerity [Do Not Use]"] = {
1218389,
},
["Als Beute markiert"] = {
1218405,
},
["Sägeblatt werfen"] = {
1218412,
},
["Authentische Muschelsuppe à la Lorenhall"] = {
1218414,
},
["Persönlicher Fischkutter"] = {
1218420,
},
["Laden-aus-der-Kiste"] = {
1218435,
},
["Eisenfratze des Maschinengoblins"] = {
1218442,
},
["[DNT] Diluted Potion of Swiftstrike [Do Not Use]"] = {
1218453,
},
["Mysteriöser Flinkschlag"] = {
1218454,
},
["[DNT] Concentrated Potion of Swiftstrike [Do Not Use]"] = {
1218456,
},
["[DNT] Diluted Potion of Tenacity [Do Not Use]"] = {
1218496,
},
["Mysteriöse Zähigkeit"] = {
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
["Lorenhallmuschel"] = {
1218567,
},
["Blutsteine"] = {
1218698,
},
["Explosion nach Explosion"] = {
1218712,
},
["Improvisierter Zephyriumschrittmacher"] = {
1218714,
},
["K.U.-J.O.s Flammendüsen"] = {
1218716,
1219410,
},
["Ensemble: Ornat der auserwählten Toten"] = {
1218718,
1218719,
1218720,
1218721,
},
["Ensemble: Ornat des Immerflammenwissens"] = {
1218739,
1218740,
1218741,
1218742,
},
["Ensemble: Gewänder des Läuterers"] = {
1218743,
1218744,
1218745,
1218746,
},
["Ensemble: Vermächtnis von Azj'Aqir"] = {
1218747,
1218748,
1218749,
1218750,
},
["Ensemble: Gewänder des zweiten Gesichts"] = {
1218751,
1218752,
1218753,
1218754,
},
["Ensemble: Tracht des Astralhüters"] = {
1218755,
1218756,
1218757,
1218758,
},
["Ensemble: Gewänder der umhüllten Dissonanz"] = {
1218759,
1218760,
1218761,
1218762,
},
["Ensemble: Schlachtrüstung der Verdammnisklinge"] = {
1218763,
1218764,
1218765,
1218766,
},
["Ensemble: Adlerkrallenschlachtrüstung"] = {
1218767,
1218768,
1218769,
1218770,
},
["Ensemble: Ornat der gefesselten Elemente"] = {
1218771,
1218772,
1218773,
1218774,
1218775,
},
["Ensemble: Schreckenswyrmkampfplatte"] = {
1218776,
1218777,
1218778,
1218779,
},
["Ensemble: Kampfplatte des Hochlords"] = {
1218780,
1218781,
1218782,
1218783,
},
["Ensemble: Kriegsplatte des Obsidianaspekts"] = {
1218784,
1218785,
1218786,
1218787,
},
["Ensemble: Ornat des arkanen Gewitters"] = {
1218788,
1218789,
1218790,
1218791,
},
["Ensemble: Gewänder der blinden Absolution"] = {
1218792,
1218793,
1218794,
1218795,
},
["Ensemble: Diabolische Gewandung"] = {
1218796,
1218797,
1218798,
1218799,
},
["Ensemble: Rüstung des Dämonenbanns"] = {
1218800,
1218801,
1218802,
1218803,
},
["Ensemble: Sturmherzgewandung"] = {
1218804,
1218805,
1218806,
1218807,
},
["Ensemble: Xuens Schlachtrüstung"] = {
1218808,
1218809,
1218810,
1218811,
},
["Ensemble: Rüstung des beißenden Schlächters"] = {
1218812,
1218813,
1218814,
1218815,
},
["Ensemble: Rüstung des Wildpirschers"] = {
1218816,
1218817,
1218818,
1218819,
},
["Ensemble: Ornat des Himmelsbrechers"] = {
1218820,
1218821,
1218822,
1218823,
},
["Ensemble: Rüstung des Grabwärters"] = {
1218824,
1218825,
1218826,
1218827,
},
["Ensemble: Rüstung des strahlenden Lichtbringers"] = {
1218828,
1218829,
1218830,
1218831,
},
["Ensemble: Rüstung des Titanenansturms"] = {
1218832,
1218833,
1218834,
1218835,
},
["Ensemble: Runengebundenes Ornat"] = {
1218836,
1218837,
1218838,
1218839,
},
["Ensemble: Gewandung des güldenen Seraphs"] = {
1218840,
1218841,
1218842,
1218843,
},
["Ensemble: Ornat des grimmigen Inquisitors"] = {
1218844,
1218845,
1218846,
1218847,
},
["Ensemble: Gewänder des Teufelstöters"] = {
1218848,
1218849,
1218850,
1218851,
},
["Ensemble: Bärenfellschlachtrüstung"] = {
1218852,
1218853,
1218854,
1218855,
},
["Ensemble: Chi-Jis Schlachtrüstung"] = {
1218856,
1218857,
1218858,
1218859,
},
["Ensemble: Tracht des schneidigen Strolchs"] = {
1218860,
1218861,
1218862,
1218863,
},
["Ensemble: Gewand des Schlangenpirschers"] = {
1218864,
1218865,
1218866,
1218867,
},
["Ensemble: Gewand der ehrwürdigen Geister"] = {
1218868,
1218869,
1218870,
1218871,
},
["Ensemble: Rüstung des Schreckensritus"] = {
1218872,
1218873,
1218874,
1218875,
},
["Ensemble: Kampfplatte der Lichtspeerspitze"] = {
1218876,
1218877,
1218878,
1218879,
},
["Ensemble: Schlachtrüstung des Kolosses"] = {
1218880,
1218881,
1218882,
1218883,
},
["Ensemble: Gewänder des Aaswebers"] = {
1218884,
},
["Ensemble: Schlachtrüstung des Netherscheusals"] = {
1218885,
},
["Ensemble: Schuppenrüstung der Ered'ruin"] = {
1218886,
},
["Ensemble: Xorothianische Plattenrüstung"] = {
1218887,
},
["Ensemble: Gewänder der Manaversengten"] = {
1218888,
},
["Ensemble: Terrortuch der Seehexe"] = {
1218889,
},
["Ensemble: Mondfallroben"] = {
1218890,
},
["Ensemble: Schlachtrüstung des Schreckensbalgpirschers"] = {
1218891,
},
["Ensemble: Nachtbalgmantel"] = {
1218892,
},
["Ensemble: Zinnobertalknochenbalg"] = {
1218893,
},
["Ensemble: Ketten des umklammernden Albtraums"] = {
1218894,
},
["Ensemble: Ketten von Helheim"] = {
1218895,
},
["Ensemble: Bindungen der Dunkelwache"] = {
1218896,
},
["Ensemble: Silberplattenrüstung aus Suramar"] = {
1218897,
},
["Ensemble: Metall des Tauchers von Jandvik"] = {
1218898,
},
["Ensemble: Sonnenplattenrüstung des Leylinienbeschützers"] = {
1218899,
},
["Ensemble: Gewand der entliehenen Seelen"] = {
1218900,
},
["Ensemble: Blutschwurgewänder"] = {
1218901,
},
["Ensemble: Gewandung der ewigen Nacht"] = {
1218902,
},
["Ensemble: Bindungen des hungernden Fleisches"] = {
1218903,
},
["Ensemble: Dürstende Bälge"] = {
1218904,
},
["Ensemble: Nachtpirschergewand"] = {
1218905,
},
["Ensemble: Rüstung der Auserwählten des Himmelsvaters"] = {
1218906,
},
["Ensemble: Rabenstahlrüstung"] = {
1218907,
},
["Ensemble: Schuppenrüstung der verschlingenden Nacht"] = {
1218908,
},
["Ensemble: Ehrengeschmiedete Rüstung der Tapferkeit"] = {
1218909,
},
["Ensemble: Blutgeschmiedete Kampfplattenrüstung"] = {
1218910,
},
["Ensemble: Nachtgeschmiedete Teufelsplatte"] = {
1218911,
},
["Ensemble: Tiefgrüne Roben des Traumschreibers"] = {
1218912,
},
["Ensemble: Lodernde Roben des Traumschreibers"] = {
1218913,
},
["Ensemble: Gewänder des Traumbehüters"] = {
1218914,
},
["Ensemble: Gewänder des Traumsuchers"] = {
1218915,
},
["Ensemble: Gewänder der Nachtrune"] = {
1218916,
},
["Ensemble: Gewänder der Erdrune"] = {
1218917,
},
["Ensemble: Gewänder der Himmelsrune"] = {
1218918,
},
["Ensemble: Goldener Töternarbenschutz"] = {
1218919,
},
["Ensemble: Silberner Töternarbenschutz"] = {
1218920,
},
["Ensemble: Teufelsblutgetränkte Schlachtrüstung"] = {
1218921,
},
["Ensemble: Schlachtgewand des Seeräubers"] = {
1218922,
},
["Ensemble: Schlachtgewand des Lichtungsräubers"] = {
1218923,
},
["Ensemble: Brigantine der Himmelswiege"] = {
1218926,
},
["Ensemble: Brigantine der Meereswiege"] = {
1218928,
},
["Ensemble: Schlachtschuppenrüstung des Jarls"] = {
1218929,
},
["Ensemble: Ausrüstung des Smaragddrachenjägers"] = {
1218930,
},
["Ensemble: Ausrüstung des Rubindrachenjägers"] = {
1218931,
},
["Ensemble: Teufelsgezeichnete Schuppen"] = {
1218932,
},
["Ensemble: Runenrüstung der Sonnenwiege"] = {
1218933,
},
["Ensemble: Drachenschuppen vom Höhengipfel"] = {
1218934,
},
["Ensemble: Drachenschuppen des Traumwalds"] = {
1218935,
},
["Ensemble: Drachenschuppen des Erdbrechers"] = {
1218936,
},
["Ensemble: Drachenschuppen des Feuerwurms"] = {
1218937,
},
["Ensemble: Kampfhörner des Jarls"] = {
1218939,
},
["Ensemble: Kriegsharnisch des Sturmchampions"] = {
1218940,
},
["Ensemble: Kriegsharnisch der Val'kyr"] = {
1218941,
},
["Ensemble: Smaragdplattenrüstung des Traumverteidigers"] = {
1218942,
},
["Ensemble: Geflügelte Plattenrüstung des Champions von Valhalas"] = {
1218943,
},
["Ensemble: Argusurüstung des Dämonenfluchs"] = {
1218944,
},
["Ensemble: Stygische Bälge"] = {
1218945,
},
["Ensemble: Opfergewand von Eredath"] = {
1218946,
},
["Ensemble: Kampfplatte der antorischen Wache"] = {
1218947,
},
["Ensemble: Tradition der Lichtgeschmiedeten – Heiliges Gold"] = {
1218949,
},
["Ensemble: Tradition der Lichtgeschmiedeten – Holosteinbesetzt"] = {
1218950,
},
["Ensemble: Tradition der Lichtgeschmiedeten – Blutrote Rache"] = {
1218951,
},
["Ensemble: Tradition der Shal'dorei – Weingartenrot"] = {
1218952,
},
["Ensemble: Runensprecherornat von Hrydshal"] = {
1218953,
},
["Ensemble: Mondsicheltalgewand"] = {
1218954,
},
["Ensemble: Weinrotes königliches Gewand"] = {
1218955,
},
["Ensemble: Ornat der Leyliniengelehrten"] = {
1218956,
},
["Ensemble: Hochbergbälge"] = {
1218957,
},
["Ensemble: Haustvaldlederrüstung"] = {
1218958,
},
["Ensemble: Zobelfellgewänder"] = {
1218959,
},
["Ensemble: Ausrüstung des Llothienstreuners"] = {
1218960,
},
["Ensemble: Schreckensdornrüstung"] = {
1218961,
},
["Ensemble: Schuppen der unvergessenen Ewigkeit"] = {
1218962,
},
["Ensemble: Sturmgeborene Laminarrüstung"] = {
1218963,
},
["Ensemble: Flussschuppen vom Hochberg"] = {
1218964,
},
["Ensemble: Knochenschützer des Donnergipfels"] = {
1218965,
},
["Ensemble: Kleidung des Absolventen von Nar'thalas"] = {
1218966,
},
["Ensemble: Kampfplatte von Kal'delar"] = {
1218967,
},
["Ensemble: Totenornat der Vrykul"] = {
1218968,
},
["Ensemble: Stoffrüstung des Verdammnisklägers"] = {
1218969,
},
["Ensemble: Lederrüstung des Arinorhüters"] = {
1218970,
},
["Ensemble: Kettenrüstung des Oronaarjüngers"] = {
1218971,
},
["Ensemble: Plattenrüstung der Prätoriumwache"] = {
1218972,
},
["Ensemble: Ornat der zerschlagenen Priesterschaft"] = {
1218973,
},
["Ensemble: Lederrüstung der Lunarseuche"] = {
1218974,
},
["Ensemble: Schreinbrecherschlachtrüstung"] = {
1218975,
},
["Ensemble: Kriegsplatte des Mondbrechers"] = {
1218976,
},
["Ensemble: Stygische Seide"] = {
1218977,
},
["Ensemble: Garothikampfplatte"] = {
1218978,
},
["Schlammgetragen"] = {
1219102,
},
["Gigaschocks Schockkappe"] = {
1219103,
},
["Sanikopter der Düsternisverschmolzenen"] = {
1220488,
1220605,
},
["Geißel der Aspekte"] = {
1219265,
},
["Letzter Ausweg des Müllzauberers"] = {
1219294,
1219296,
},
["Verzierten Steinkamin sammeln"] = {
1219380,
},
["Add Decor 81 To Storage"] = {
1219381,
},
["Add Decor 386 To Storage"] = {
1219437,
},
["Altmodische Weichtatze"] = {
1219626,
},
["\"Feuerfester\" Wumms"] = {
1219656,
},
["\"Schockfeste\" Limo"] = {
1219665,
},
["Gefleckte schwarze Reitziege"] = {
1219705,
},
["Schmale Innenwand sammeln"] = {
1220524,
},
["Innentür aus Orgrimmar sammeln"] = {
1220525,
},
["Innenwand aus Orgrimmar sammeln"] = {
1220526,
},
["Runde Innensäule aus Orgrimmar sammeln"] = {
1220575,
},
["Quadratische Innensäule aus Orgrimmar sammeln"] = {
1220576,
},
["Innensäule aus Sturmwind sammeln"] = {
1220599,
},
["Schmale Innenwand aus Sturmwind sammeln"] = {
1220600,
},
["Innenwand aus Sturmwind sammeln"] = {
1220601,
},
["Innentür aus Sturmwind sammeln"] = {
1220603,
},
["Dose mit Stärkungen"] = {
1220620,
},
["Flasche der Unsichtbarkeit"] = {
1220621,
},
["Phiole der Heilung"] = {
1220625,
},
["11.1.5 Repeatable Event - Dastardly Duos - Potion - Goblet"] = {
1220629,
},
["Identitätsprüfung"] = {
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
["Explosiver Ruhestein"] = {
1220729,
},
["Mysteriöse Wiederbelebung"] = {
1220736,
},
["Torq zum Mitnehmen"] = {
1220759,
},
["Leuchtendo zum Mitnehmen"] = {
1220768,
},
["Finderlohn"] = {
1220833,
1220837,
1220838,
1220839,
},
["Krabbumm"] = {
1220834,
},
["Leitungsverleger des Garbagio"] = {
1220840,
},
["Mysteriöser Großbrand"] = {
1220872,
},
["Mysteriöser Systemschock"] = {
1220895,
},
["Add Decor 562 To Storage"] = {
1220986,
},
["Überfliegerkawummstein des Garbagio"] = {
1220989,
},
["Mysteriöse Frostfessel"] = {
1220992,
},
["Mysteriöse Bebensplitter"] = {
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
["Preisgekrönter Lack des Eroberers"] = {
1221088,
},
["Preisgekrönte Lackfarbe des Eroberers"] = {
1221091,
},
["Prächtiger K'arroc"] = {
1221132,
},
["Schallender Ritualmatsch"] = {
1221145,
},
["A.S.M.R.-Prototyp"] = {
1221155,
},
["Woge der mysteriösen Weisheit"] = {
1221184,
},
["Zo'kita-Schutzausrüstung"] = {
1221202,
},
["Belobigung der Durchtrennten Fäden"] = {
1221237,
1238127,
1259728,
},
["Ensemble: Der Klügste in der Stadt"] = {
1221358,
},
["Lorenhallvorratskiste"] = {
1221382,
},
["Ensemble: Der Raffinierteste in der Stadt"] = {
1221443,
},
["Ensemble: Der Listigste in der Stadt"] = {
1221444,
},
["Ensemble: Der Härteste in der Stadt"] = {
1221445,
},
["Speer der Lichtspitze"] = {
1221696,
1221748,
},
["Unternehmerischer Schredderpanzer"] = {
1221694,
},
["Gewand des Waldwaschbären"] = {
1222040,
},
["Waldgewand des Grauwolfs"] = {
1222041,
},
["Gewand des flinken Fuchses"] = {
1222043,
},
["Gewand des Fuchses von Gilneas"] = {
1222045,
},
["Runderneuerter Raketengleiter"] = {
1222357,
},
["NEUES goblinisches heißes Eisen"] = {
1222637,
},
["Unbewaffnete Kampfhaltung"] = {
1222727,
},
["Bewaffnete Kampfhaltung"] = {
1222733,
},
["Magie-Kampfhaltung"] = {
1222740,
},
["Zupack-Kampfhaltung"] = {
1222744,
},
["Punktezähler"] = {
1222751,
},
["Trefferpunkt abziehen"] = {
1222754,
},
["Trefferpunkt addieren"] = {
1222757,
},
["Wegwerfwürstchen"] = {
1222833,
},
["Einweggrill"] = {
1222834,
},
["Wegwerfhamburger"] = {
1222835,
},
["Lorenhallkiste"] = {
1222837,
},
["Ananasmartinibecher zum Sammeln"] = {
1222839,
},
["Halb verzehrtes Mittagessen"] = {
1222840,
},
["Streng limitierter Raketenschwimmer"] = {
1222880,
},
["Kunsthandwerkskelch-Schwimmer"] = {
1222884,
},
["Biologisch produzierter Wallensteinfiletschwimmer"] = {
1222888,
},
["Gabe des Meeres"] = {
1227082,
},
["Freyas Träume"] = {
1222954,
},
["Mimirons Sauseraketen"] = {
1222955,
},
["Pascal der Wunderwelpe"] = {
1222968,
},
["Auf Ungeziefer eingestimmter optischer Visualisierer"] = {
1222969,
},
["Ensemble: Sturmbräus Sammlung"] = {
1223019,
},
["Garbagio-Treuekarte"] = {
1223041,
},
["Schrecken des Ödlands"] = {
1223187,
},
["Schrecken der Nacht"] = {
1223191,
},
["Samen von Midnight pflanzen"] = {
1223244,
},
["Waffe anbieten"] = {
1223258,
},
["Abhandlung über das Wissen des Rates"] = {
1223471,
},
["\"Harmloser\" XL-Scharfschützenentferner"] = {
1223510,
},
["Teufelsstein"] = {
1223534,
},
["Leerenglasverunreinigung"] = {
1223542,
},
["Bindemittel"] = {
1223543,
},
["Unheilvolles Messglas"] = {
1223544,
},
["Seidene Opfergabe"] = {
1223545,
},
["Sehnsuchtsvolles Fluchmal"] = {
1223546,
},
["Exquisites Gemälde"] = {
1223555,
},
["Herzstillstandsdolch"] = {
1223563,
},
["Teufelswyrmei"] = {
1223569,
},
["Skrogzahn"] = {
1223600,
},
["Rausrufen"] = {
1223627,
},
["Geheiligter Foliant des Abtes"] = {
1223886,
},
["Geheiligter Foliant des Zeloten"] = {
1223899,
},
["Geheiligter Foliant des Kreuzfahrers"] = {
1223902,
},
["Geheiligter Foliant des Klerikers"] = {
1223904,
},
["Ergebenen"] = {
1223952,
},
["Ausgetrocknete Schlange wässern"] = {
1223969,
},
["Ensemble: Plattenrüstung des Schrottsammlers"] = {
1224030,
},
["Ensemble: Explosionsgestählte Waffen"] = {
1224035,
},
["Ensemble: Nitrobeschlagene Ausrüstung"] = {
1224038,
},
["Ensemble: Giftinjektionsharnisch"] = {
1224040,
},
["Arsenal: Waffen von Lorenhall"] = {
1224041,
},
["Managleiter des Tiefenforschers"] = {
1224048,
},
["Glyphe 'Käuzchen'"] = {
1234336,
1234338,
},
["Ensemble: Sturmbräus sha-verzerrte Sammlung"] = {
1224080,
},
["Glänzender Schleifstein"] = {
1224328,
1224331,
},
["Glänzender Gewichtsstein"] = {
1224332,
1224333,
},
["Glänzender Klingenstein"] = {
1224334,
1224335,
},
["Glänzender Reparaturhammer"] = {
1224338,
},
["Aufgebrachte Schlangen besänftigen"] = {
1224356,
},
["Schnitt der Schreckensklinge"] = {
1224456,
},
["Schattenbeben"] = {
1224457,
},
["Aegis des Schattenwandlers"] = {
1224459,
},
["Zu den Ergebenen gehörend"] = {
1234212,
},
["Tock die Uhrdogge"] = {
1224569,
},
["Leuchtendes widerstandsfähiges Samenkorn pflanzen"] = {
1224738,
},
["Urtümliches widerstandsfähiges Samenkorn pflanzen"] = {
1224758,
},
["Wildes widerstandsfähiges Samenkorn pflanzen"] = {
1224759,
},
["Halskette der Ergebenen"] = {
1224775,
},
["Faols Segen"] = {
1224826,
},
["Leerenberührtes Fragment"] = {
1224856,
1224917,
},
["Siegel des Seelenbrechers"] = {
1224870,
},
["Behältnis des Ministers der Arathi"] = {
1224902,
},
["Geringe Rune der Zwielichtverwüstung"] = {
1225074,
},
["Bösartiger Auszug"] = {
1225126,
},
["Auszug zu dunklen Beschwörungen"] = {
1225232,
},
["Auszug zu Opferritualen"] = {
1225233,
},
["Auszug zum prophezeiten Tode"] = {
1225234,
},
["Kaltflammenschlachtrüstung"] = {
1225236,
},
["Smaragdgewand der Lavageborenen"] = {
1225238,
},
["Kampfplatte der Lavageborenen"] = {
1225239,
},
["Citringewand der Lavageborenen"] = {
1225242,
},
["Warpweiser"] = {
1235207,
},
["Fishing Journal - Looted - Learn - Entry"] = {
1225292,
},
["Nachbarschaftssatzung veröffentlichen"] = {
1225512,
},
["Nalorakks Zorn"] = {
1250567,
},
["11.2 Renown - Delves - Purchasable Rare Delve Key - 1"] = {
1225596,
},
["Lichtblütenenergie"] = {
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
["Trank der Unverwundbarkeit"] = {
1225843,
},
["Große Rune der widerhallenden Leere"] = {
1225873,
},
["Majestätischer Immersangköder"] = {
1226226,
},
["Majestätischer Zul'Amanköder"] = {
1226227,
},
["Majestätischer Harandarköder"] = {
1226228,
},
["Majestätischer Leerensturmköder"] = {
1226229,
},
["Großer Wildtierköder"] = {
1226230,
},
["Arkane Taschenuhr"] = {
1226081,
},
["Chronokorsar"] = {
1226144,
},
["Köder für glückliche Loa"] = {
1226157,
1237964,
},
["Zauberschutz des Amanianglers"] = {
1226159,
1237919,
},
["Blutjägerköder"] = {
1235486,
1237974,
},
["Köder für ominösen Oktopus"] = {
1226161,
1237965,
},
["Potpourri der Quel'dorei"] = {
1259657,
},
["Blühendes Festmahl"] = {
1259656,
},
["Harandarfeier"] = {
1259658,
},
["Argentumblatttee"] = {
1226194,
},
["Battle for Azeroth Timewalking Marker"] = {
1226276,
},
["Verschlingender Wicht"] = {
1226298,
},
["Drrrdgl"] = {
1226305,
},
["Belobigung des Glutordens"] = {
1226352,
},
["Belobigung der Prachtmeeradmiralität"] = {
1226353,
},
["Belobigung der Sturmwacht"] = {
1226356,
},
["Belobigung der 7. Legion"] = {
1226361,
},
["Belobigung der Ankoaner der Meeresklinge"] = {
1226379,
},
["Belobigung von Talanjis Expedition"] = {
1226390,
},
["Belobigung der Voldunai"] = {
1226391,
},
["Belobigung der Eidgebundenen"] = {
1226392,
},
["Belobigung des Zandalariimperiums"] = {
1226399,
},
["Belobigung der Entfesselten"] = {
1226400,
},
["Belobigung der Champions von Azeroth"] = {
1226403,
},
["Belobigung der tortollanischen Sucher"] = {
1226405,
},
["Belobigung des Rostbolzenwiderstands"] = {
1226410,
},
["Ada die Süßeste"] = {
1226412,
},
["Belobigung des Abkommens von Uldum"] = {
1226419,
},
["Strahlender Kaiserluchs"] = {
1226421,
},
["Mondgesegnete Vorratstruhe sammeln"] = {
1226470,
},
["Add Decor 674 To Storage"] = {
1226471,
},
["Cenarische Sichtblende sammeln"] = {
1226472,
},
["Luxusbett aus Val'sharah sammeln"] = {
1226473,
},
["Rechteckigen cenarischen Teppich sammeln"] = {
1226474,
},
["[DNT] [AUTOGEN] Collect Cenarion Round Rug - do not use - new asset"] = {
1226475,
},
["Schreibtisch der Kaldorei sammeln"] = {
1226476,
},
["Frühlingsigel der Ernte"] = {
1226511,
},
["Verzauberter Waldlandwanderer"] = {
1226531,
},
["Winterigel der Ernte"] = {
1226532,
},
["Herbstigel der Ernte"] = {
1226533,
},
["Arkanes Überschreiben"] = {
1226724,
},
["Kaltflammenkernmäre"] = {
1226740,
},
["Wietschi"] = {
1226743,
},
["Geheiligter Foliant"] = {
1226749,
},
["Großer Rabe des Propheten"] = {
1226760,
},
["Lichtholzsplitter zerbrechen"] = {
1226825,
},
["Kernmäre der Teufelsgeborenen"] = {
1226851,
},
["Geschmolzene Kernmäre"] = {
1226855,
},
["Kernmäre der Lavageborenen"] = {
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
["Teleskop der Archäologischen Akademie sammeln"] = {
1226898,
},
["Mister Mans"] = {
1226942,
},
["Großer Rabe des Erzmagiers"] = {
1226983,
},
["Durchtriebenes Banner"] = {
1227030,
},
["Siegerpodest"] = {
1227063,
},
["Scharfes Dreistbällchen"] = {
1227066,
},
["Terrorschildkröte"] = {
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
["Leerenköder"] = {
1227158,
},
["Schmiedeeisernen Kronleuchter sammeln"] = {
1227187,
},
["Herold von Sa'bak"] = {
1227192,
},
["Große Rune der unendlichen Sterne"] = {
1227206,
},
["Sa'baks Gesegneter"] = {
1227251,
},
["Große Rune der klaffenden Wunde"] = {
1227288,
},
["Große Rune der entstellten Gliedmaße"] = {
1227294,
},
["Große Rune des Leerenrituals"] = {
1227311,
},
["Leerenbrut"] = {
1250138,
},
["Banner der Strahlen der Flamme"] = {
1227383,
},
["Waisenkind aus Khaz Algar rufen"] = {
1227498,
},
["Fragwürdiger Tentakel"] = {
1227612,
},
["Schattenvertreiber"] = {
1227652,
},
["Add Decor 744 To Storage"] = {
1227716,
},
["Maske der Nemesis neu schmieden"] = {
1227781,
},
["Holzkrug sammeln"] = {
1227826,
},
["Dornische Stein- und Käseplatte sammeln"] = {
1227834,
},
["Offenen Folianten des Zwielichtnihilismus sammeln"] = {
1227842,
},
["Folianten des Zwielichtnihilismus sammeln"] = {
1227844,
},
["Gut beleuchtetes Sofa des Inkontinental sammeln"] = {
1227997,
},
["Gut beleuchtete Couch des Inkontinental sammeln"] = {
1227998,
},
["Runenkriegshorn"] = {
1228128,
},
["Uralte Glocke des unablässigen Geläuts"] = {
1228183,
},
["Verfluchte Glocke des unablässigen Geläuts"] = {
1228200,
},
["Ensemble: Gewand des Geistbringers"] = {
1228299,
},
["Ensemble: Gewand des Seelenbringers"] = {
1228320,
},
["Ensemble: Gewand der Geistrune"] = {
1228323,
},
["Ensemble: Gewand der Seelenrune"] = {
1228326,
},
["Arsenal: Geistberührte Sammlung"] = {
1228332,
},
["Arsenal: Seelenberührte Sammlung"] = {
1228334,
},
["Reine Energiefaser"] = {
1228338,
},
["Reine Präzisionsfaser"] = {
1228342,
},
["Reine Geschicklichkeitsfaser"] = {
1228343,
},
["Reine chronomantische Faser"] = {
1228344,
},
["Leerenvernarbter Luchs"] = {
1228865,
},
["Sonnenfeuerseidenfutter"] = {
1228960,
1241711,
},
["Arkanostofffutter"] = {
1228961,
1283697,
},
["Alchemieschutzanzug des eleganten Handwerkers"] = {
1228962,
},
["Kochhut des eleganten Handwerkers"] = {
1228963,
},
["Verzaubererhut des eleganten Handwerkers"] = {
1228964,
},
["Fischerhut des eleganten Handwerkers"] = {
1228965,
},
["Kräuterkundehut des eleganten Handwerkers"] = {
1228966,
},
["Schneiderrobe des eleganten Handwerkers"] = {
1228967,
},
["Zauberfaden aus Sonnenfeuerseide"] = {
1228974,
1229437,
1229442,
},
["Zauberfaden aus Arkanostoff"] = {
1228975,
1229453,
1229454,
},
["Zauberfaden aus hellem Leinen"] = {
1229456,
1229457,
},
["Sonnenfeuerschärpe"] = {
1228987,
1241503,
},
["Arkanostoffkordel"] = {
1228988,
1241529,
},
["Stoffbänder des thalassischen Wettkämpfers"] = {
1228989,
},
["Stoffumhang des thalassischen Wettkämpfers"] = {
1228990,
},
["Stoffhandschuhe des thalassischen Wettkämpfers"] = {
1228991,
},
["Stoffkapuze des thalassischen Wettkämpfers"] = {
1228992,
},
["Stoffgamaschen des thalassischen Wettkämpfers"] = {
1228993,
},
["Stoffschärpe des thalassischen Wettkämpfers"] = {
1228994,
},
["Stoffschulterpolster des thalassischen Wettkämpfers"] = {
1228995,
},
["Stofftreter des thalassischen Wettkämpfers"] = {
1228996,
},
["Stofftunika des thalassischen Wettkämpfers"] = {
1228997,
},
["Gardinen aus Silbermond"] = {
1229000,
},
["Üppiger Telogrusteppich"] = {
1229001,
},
["Luxuriöses Silbermondsitzpolster"] = {
1229002,
},
["Vornehmes Bett aus Silbermond"] = {
1229003,
},
["Runden Teppich der Verlassenen sammeln"] = {
1229067,
},
["Blutwachenteufelsfledermaus"] = {
1229264,
},
["Blutjägerteufelsfledermaus"] = {
1229276,
},
["Auferstandene Teufelsfledermaus"] = {
1229278,
},
["Aschenpestteufelsfledermaus"] = {
1229283,
},
["Vergessene Teufelsfledermaus"] = {
1229286,
},
["Elende Teufelsfledermaus"] = {
1229288,
},
["Botenluchs"] = {
1229295,
},
["Schmankerl"] = {
1229381,
},
["Häppchen"] = {
1229382,
},
["Schwert des thalassischen Wettkämpfers"] = {
1229630,
},
["Großschwert des thalassischen Wettkämpfers"] = {
1229631,
},
["Spieß des thalassischen Wettkämpfers"] = {
1229632,
},
["Spalter des thalassischen Wettkämpfers"] = {
1229633,
},
["Bollwerk des thalassischen Wettkämpfers"] = {
1229634,
},
["Maxime des thalassischen Wettkämpfers"] = {
1229635,
},
["Messer des thalassischen Wettkämpfers"] = {
1229636,
},
["Spitzhacke des thalassischen Wettkämpfers"] = {
1229637,
},
["Plattenarmschützer des thalassischen Wettkämpfers"] = {
1229638,
},
["Plattentaillenschutz des thalassischen Wettkämpfers"] = {
1229639,
},
["Plattenschulterstücke des thalassischen Wettkämpfers"] = {
1229640,
},
["Plattenhelm des thalassischen Wettkämpfers"] = {
1229641,
},
["Plattenstulpen des thalassischen Wettkämpfers"] = {
1229642,
},
["Plattensabatons des thalassischen Wettkämpfers"] = {
1229643,
},
["Plattenschienbeinschützer des thalassischen Wettkämpfers"] = {
1229644,
},
["Plattenbrustpanzer des thalassischen Wettkämpfers"] = {
1229645,
},
["Abschied des Magisters"] = {
1229647,
},
["Blutritterkriegsklinge"] = {
1229648,
},
["Blütengeschmiedete Klaue"] = {
1229649,
},
["Ritualmesser des Magisters"] = {
1229650,
},
["Manaschwert des Magisters"] = {
1229651,
},
["Blutrittergnade"] = {
1229652,
},
["Blutritterantrieb"] = {
1229653,
},
["Spaltbeil des Magisters"] = {
1229654,
},
["Blütengeschmiedete Großaxt"] = {
1229655,
},
["Leerenflammenrad"] = {
1229679,
},
["Todesradsitz aus Eberhaut"] = {
1229680,
},
["Schädelsensenlenker"] = {
1229682,
},
["Pulsierender Leerenkristall"] = {
1229690,
},
["Leerengeschmiedeter Reihenvierzylindermotor"] = {
1229691,
},
["Todesradauspuffsystem"] = {
1229702,
},
["Stoffbrille des thalassischen Wettkämpfers"] = {
1229908,
},
["Lederoptik des thalassischen Wettkämpfers"] = {
1229909,
},
["Kettenvisier des thalassischen Wettkämpfers"] = {
1229910,
},
["Plattenschutz des thalassischen Wettkämpfers"] = {
1229911,
},
["Stoffmanschetten des thalassischen Wettkämpfers"] = {
1229912,
},
["Lederbänder des thalassischen Wettkämpfers"] = {
1229913,
},
["Kettenbindungen des thalassischen Wettkämpfers"] = {
1229914,
},
["Plattenbindungen des thalassischen Wettkämpfers"] = {
1229915,
},
["Glücksanhänger"] = {
1246298,
1246299,
},
["M3DDY im Taschenformat"] = {
1246312,
},
["Kinetischer Fußzünder"] = {
1246302,
1246308,
},
["HU5H der lässige Welpe"] = {
1259648,
},
["B1P der Seelenversenger"] = {
1246309,
},
["Notfallseelenverbindung"] = {
1259644,
1259646,
},
["Thalassisches Schreiben der Gewandtheit"] = {
1230043,
},
["Thalassisches Schreiben der Wahrnehmung"] = {
1230044,
},
["Thalassisches Schreiben der Finesse"] = {
1230045,
},
["Thalassisches Schreiben der Herstellungsgeschwindigkeit"] = {
1230046,
},
["Thalassisches Schreiben der Mehrfachherstellung"] = {
1230047,
},
["Thalassisches Schreiben des Einfallsreichtums"] = {
1230048,
},
["Thalassisches Schreiben der Genialität"] = {
1230049,
},
["Vantusrune: Strahlend"] = {
1276340,
1276471,
},
["Vertrag: Der Hof in Silbermond"] = {
1230051,
1241690,
1241691,
},
["Vertrag: Der Amanistamm"] = {
1230052,
1241981,
1241984,
},
["Vertrag: Die Hara'ti"] = {
1230053,
1241982,
1241985,
},
["Vertrag: Die Singularität"] = {
1230054,
1241983,
1241986,
},
["Lampe des thalassischen Wettkämpfers"] = {
1230064,
},
["Stab des thalassischen Wettkämpfers"] = {
1230065,
},
["Säule des thalassischen Wettkämpfers"] = {
1230066,
},
["Emblem des thalassischen Wettkämpfers"] = {
1230067,
},
["Inbrunstinsigne des thalassischen Wettkämpfers"] = {
1230068,
},
["Medaillon des thalassischen Wettkämpfers"] = {
1230069,
},
["Maß nehmen: Am Schrottigsten"] = {
1230131,
},
["Maß nehmen: Längster Überlebenslauf"] = {
1230133,
},
["Maß nehmen: Längste Zeit im Scheinwerferlicht"] = {
1230134,
},
["Maß nehmen: Meiste Meter zurückgelegt"] = {
1230135,
},
["Maß nehmen: Schrottig"] = {
1230136,
},
["Maß nehmen: Länge des aktuellen Überlebenslaufs"] = {
1230138,
},
["Maß nehmen: Zeit im Scheinwerferlicht"] = {
1230139,
},
["Maß nehmen: Zurückgelegte Meter letzte Runde"] = {
1230140,
},
["Seelenfesseln des Beobachters"] = {
1230281,
1230285,
1231065,
},
["Mächtiger Immersangdiamant"] = {
1230470,
},
["Tellurischer Immersangdiamant"] = {
1230471,
},
["Stoischer Immersangdiamant"] = {
1230472,
},
["Undurchschaubarer Immersangdiamant"] = {
1230473,
},
["Prismatische Fokusiris"] = {
1230477,
1251906,
},
["Stabilisierender Juwelenschultergürtel"] = {
1230478,
1251905,
},
["Ring des Loaanbeters"] = {
1230479,
1251904,
},
["Signet der Segen von Azeroth"] = {
1230487,
1251902,
},
["Thalassischer Phönixhalsreif"] = {
1230488,
1251815,
},
["Sin'doreikristall des Verzauberers"] = {
1230495,
},
["Juwelierskopflupe der Sin'dorei"] = {
1230496,
},
["Verbesserte Rechtshänderlupe"] = {
1230497,
},
["Brille des Sin'doreischreibers"] = {
1230498,
},
["Kelch des Monologs"] = {
1235258,
},
["Entschlossener Heliotrop"] = {
1230500,
},
["Kognitiver Heliotrop"] = {
1230501,
},
["Ausdauernder Heliotrop"] = {
1230502,
},
["Siegelring des thalassischen Wettkämpfers"] = {
1230503,
},
["Amulett des thalassischen Wettkämpfers"] = {
1230504,
},
["Knabberchen"] = {
1230550,
1268690,
},
["Bündel runenverzierter Astralwappen"] = {
1230660,
},
["Säckchen geschnitzter Astralwappen"] = {
1230662,
},
["Beutel verwitterter Astralwappen"] = {
1230663,
},
["Glorreiche Sammlung vergoldeter Astralwappen"] = {
1230665,
},
["Feierliches Bündel runenverzierter Astralwappen"] = {
1230667,
},
["Triumphales Säckchen geschnitzter Astralwappen"] = {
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
["Flinke Füße der Mördergasse"] = {
1230766,
1237362,
},
["Palisade des Rittmeisters"] = {
1230767,
1237608,
},
["Angelhaken der Mördergasse"] = {
1230768,
1250529,
},
["Sonnengeschmiedeter Schmiedehammer"] = {
1230769,
},
["Bewahrung des Lichts"] = {
1235568,
},
["Trank der Tollkühnheit"] = {
1230859,
1236994,
},
["Destillat der hemmungslosen Hingabe"] = {
1236998,
},
["Trank der verschlungenen Träume"] = {
1239479,
},
["Trank des Fanatismus"] = {
1238443,
},
["Amaniextrakt"] = {
1230864,
1263074,
},
["Lichtverschmolzener Manatrank"] = {
1236648,
},
["Silbermondheiltrank"] = {
1234768,
},
["Potenzial des Lichts"] = {
1236616,
},
["Haranirphiole der Finesse"] = {
1236767,
},
["Haranirphiole der Genialität"] = {
1239755,
},
["Haranirphiole der Wahrnehmung"] = {
1230873,
1236763,
},
["Fläschchen des thalassischen Widerstands"] = {
1235057,
},
["Fläschchen der Magister"] = {
1235108,
},
["Fläschchen der Blutritter"] = {
1235110,
},
["Fläschchen der Zerschmetterten Sonne"] = {
1235111,
},
["Boshaftes thalassisches Fläschchen der Ehre"] = {
1230883,
1239355,
},
["Alchemistenstein des Magisters"] = {
1280591,
},
["Fass aus Elodor sammeln"] = {
1230952,
},
["Kiste von Argus sammeln"] = {
1230953,
},
["Rechteckigen Teppich aus Lordaeron sammeln"] = {
1230972,
},
["Stachelkohlenpfanne der Verlassenen sammeln"] = {
1230976,
},
["Große Stachelkohlenpfanne der Verlassenen sammeln"] = {
1230977,
},
["Handgefertigtes Spielzeug anbieten."] = {
1231045,
},
["Gewundener Sternfresserköder"] = {
1231090,
},
["Erschöpfte Batterie der K'areshi"] = {
1231099,
1231107,
},
["Flinkpfote"] = {
1231110,
},
["Verhüllendes Manatuch"] = {
1231217,
},
["Verhüllender Manaschutz"] = {
1231220,
},
["Angeeignete S.E.L.F.I.E.-Kamera"] = {
1231357,
},
["Eleganten gepolsterten Stuhl sammeln"] = {
1231527,
},
["Eleganten gepolsterten Schemel sammeln"] = {
1231528,
},
["Elegante Holzkommode sammeln"] = {
1231531,
},
["Kleinen eleganten Beistelltisch sammeln"] = {
1231532,
},
["Verzierten Waffenständer sammeln"] = {
1231533,
},
["Elegantes Elfenfass sammeln"] = {
1231534,
},
["Offene elfische Holztruhe sammeln"] = {
1231536,
},
["[DNT] [AUTOGEN] Collect Open Elegant Elven Barrel - DO NOT USE - duplicate"] = {
1231537,
},
["Seht!"] = {
1269949,
},
["Miniatursandgarten der Reshi"] = {
1231665,
},
["Ensemble: Runensprecher-Tücher"] = {
1231729,
},
["Ensemble: Sturmgeborene Wickel"] = {
1231730,
},
["Ensemble: Capes der Legionsjäger"] = {
1231731,
},
["Ensemble: Umhänge des verlorenen Kämpfers"] = {
1231732,
},
["Ensemble: Umhänge des verlorenen Gladiators"] = {
1231733,
},
["Ensemble: Schleier von Azj'Aqir"] = {
1231734,
},
["Ensemble: Druidenfelltücher"] = {
1231735,
},
["Ensemble: Schleier der verlorenen Todeswyrms"] = {
1231736,
},
["Ensemble: Umhänge des Teufelskämpfers"] = {
1231737,
},
["Ensemble: Umhänge des Eisenhautgladiators"] = {
1231738,
},
["Ensemble: Umhänge des seidenen Wissens"] = {
1231739,
},
["Ensemble: Feinste Seidenumhänge aus Dalaran"] = {
1231740,
},
["Ensemble: Tücher der verschlingenden Nacht"] = {
1231741,
},
["Ensemble: Prächtige Tücher der Eredar"] = {
1231742,
},
["Ensemble: Argusumhänge des Dämonenfluchs"] = {
1231743,
},
["Ensemble: Umhänge der antorischen Wache"] = {
1231744,
},
["Ensemble: Kampfcapes der Eredar"] = {
1231745,
},
["Ensemble: Umhänge der grünen Berge"] = {
1231746,
},
["Fragmentierter Schlüsselstein"] = {
1231856,
},
["Flurteppich aus Sturmwind sammeln"] = {
1231895,
},
["Arsenal: Kinderwaffenset der Sturmwindwache"] = {
1231936,
},
["Arsenal: Kinderwaffenset der Orgrimmarwache"] = {
1231938,
},
["Ungebundene Xy'bucha"] = {
1231999,
},
["Mampfadars Lieblingsschleife"] = {
1232024,
},
["Böenerprobtes Gewand"] = {
1232072,
},
["Nebelgehülltes Gewand"] = {
1232075,
},
["Regentagegewand"] = {
1232081,
},
["Wasserdichtes Gewand"] = {
1232085,
},
["Schiftung des ersten Satyrs"] = {
1232194,
},
["Schattenhandel-Importwaren"] = {
1232229,
},
["Temporalgegenschlag"] = {
1234418,
1234419,
1234420,
1234421,
},
["Ensemble: Mitternachtsschwarzer Trainingsanzug"] = {
1232362,
},
["Ensemble: Azurblauer Trainingsanzug"] = {
1232368,
},
["Ensemble: Sepiafarbener Trainingsanzug"] = {
1232370,
},
["Ensemble: Grasfarbener Trainingsanzug"] = {
1232371,
},
["Ensemble: Wolkiger Trainingsanzug"] = {
1232372,
},
["Ensemble: Tiefer Trainingsanzug"] = {
1232373,
},
["Ensemble: Tarnfarbener Trainingsanzug"] = {
1232374,
},
["Ensemble: Backsteinfarbener Trainingsanzug"] = {
1232375,
},
["Ensemble: Grasgrüner Trainingsanzug"] = {
1232439,
},
["Ensemble: Verblichener Trainingsanzug"] = {
1232440,
},
["Ensemble: Karottenfarbener Trainingsanzug"] = {
1232441,
},
["Ensemble: Rosiger Trainingsanzug"] = {
1232443,
},
["Ensemble: Pflaumenfarbener Trainingsanzug"] = {
1232444,
},
["Ensemble: Purpurner Trainingsanzug"] = {
1232445,
},
["Ensemble: Violetter Trainingsanzug"] = {
1232446,
},
["Ensemble: Aquatischer Trainingsanzug"] = {
1232447,
},
["Ensemble: Verschneiter Trainingsanzug"] = {
1232448,
},
["Ensemble: Sonniger Trainingsanzug"] = {
1232449,
},
["Ewige Macht"] = {
1250552,
1250717,
1250750,
1250751,
1250753,
1250757,
1250760,
1257586,
},
["Epochenandenken"] = {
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
["Festlichen Heißluftballon platzieren"] = {
1232535,
},
["Skiff des Azurblauen Meeres"] = {
1232666,
},
["Loom'ithars lebende Seide"] = {
1232719,
1232721,
},
["Befehl des Nexuskönigs"] = {
1232776,
},
["Araz' Ritualschmiede"] = {
1232797,
1232802,
},
["[DNT] Loot Bronze Simulacrum"] = {
1232939,
},
["Kriegsmeutenreinigung"] = {
1232960,
1232961,
},
["Muttern und Bolzen tragen"] = {
1233115,
},
["Entropisches Leuchtmittel"] = {
1233132,
},
["Wurzelgebundener Bottich"] = {
1233133,
},
["Sonnenrauchräuchergefäß"] = {
1233135,
},
["Rissstein"] = {
1233136,
},
["Konservierungsmittel der Haranir"] = {
1233137,
},
["Silbermondturmbrunnen"] = {
1233138,
},
["Standarte der astralen Legende"] = {
1233142,
},
["Große Rune der Zwielichtverwüstung"] = {
1233223,
},
["Dateninformationssicherungsbehältnis"] = {
1233262,
1233515,
1236137,
1236138,
},
["Geringe Rune der widerhallenden Leere"] = {
1233355,
},
["Geringe Rune der unendlichen Sterne"] = {
1233375,
},
["Vernichtender Arkanokern"] = {
1233384,
},
["Geringe Rune der klaffenden Wunde"] = {
1233385,
},
["Geringe Rune der entstellten Gliedmaße"] = {
1233392,
},
["Geringe Rune des Leerenrituals"] = {
1233394,
},
["Umbralk'arroc"] = {
1233511,
},
["K'arrocflinkschwinge"] = {
1233516,
},
["Lavendelblauer K'arroc"] = {
1233518,
},
["Wichtige Ausrüstung erschaffen"] = {
1233528,
},
["Der Knochengefrierer"] = {
1233542,
},
["Rubinroter Leerenkrabbler"] = {
1233546,
},
["Ätzender Leerenkrabbler"] = {
1233547,
},
["Unnachgiebiges Netherprisma"] = {
1233553,
1233556,
},
["Blauer Ingmar"] = {
1233559,
},
["Neugieriger Schieferrücken"] = {
1233561,
},
["Phasenverschobener Astralbogen"] = {
1235082,
},
["[DNT] Equip Artifact"] = {
1233913,
},
["[DNT] Remix Artifact Weapon"] = {
1233922,
},
["Lana'thels blutrote Kaskade"] = {
1233925,
},
["Bärenhautteppich aus Loch Modan sammeln"] = {
1234094,
},
["Stabile Holzbank sammeln"] = {
1234097,
},
["Arbeitseimer des Peons sammeln"] = {
1236865,
},
["Illusion aufdecken"] = {
1248257,
},
["[DNT] Artifact Weapon"] = {
1263415,
},
["Seelenstärke des Hochbergs"] = {
1234286,
1234433,
1234434,
1234435,
},
["Leerenschwingendrachenfalke"] = {
1234303,
},
["Lichtschwingendrachenfalke"] = {
1234305,
},
["Ich bin meine Narben!"] = {
1234358,
1234359,
1234360,
1234361,
},
["Berührung der Bosheit"] = {
1234363,
1234364,
1234365,
1234366,
},
["Mrrmgmrl Grmmlmglrg"] = {
1234411,
},
["Seelen des Krächzens"] = {
1234428,
1234429,
1234430,
1234431,
},
["Managebundenes Äthertor"] = {
1234526,
},
["Ungebundener Sternenesser"] = {
1234573,
},
["Flatterhoffnung"] = {
1234588,
},
["Unheilsfedern"] = {
1234591,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Furniture_Bench01.m2 - DUPLICATE do not use"] = {
1234604,
},
["Stehenden verzierten Waffenständer sammeln"] = {
1234621,
},
["Robusten Haranirstuhl sammeln"] = {
1234623,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Furniture_Chair01_SitMedium.m2"] = {
1234624,
},
["Roten Teppich aus Dazar'alor sammeln"] = {
1234634,
},
["[DNT] [AUTOGEN] Add Decor 1171 To Storage"] = {
1234637,
},
["Edelsteinbesetzte Immersanglaterne sammeln"] = {
1234639,
},
["Blauen Teppich aus Dazar'alor sammeln"] = {
1234646,
},
["Zandalariwaffenständer sammeln"] = {
1234663,
},
["Astraler Verteidigungspylon"] = {
1238119,
},
["Reshiikristallfragmente"] = {
1234687,
},
["Kampf der Ren'dorei"] = {
1234710,
},
["Astrale Antenne"] = {
1234714,
},
["Bösartiger Leerenkrabbler"] = {
1234820,
1234821,
},
["Ixthal der Beobachtling"] = {
1234822,
},
["Grausiges Streitross der Banshee"] = {
1234859,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Structure_Fountain01.m2 - DUPLICATE do not use"] = {
1234882,
},
["Ätherische Verstärkung"] = {
1234969,
},
["Grandioser Grrloc"] = {
1234971,
},
["Diamantit-Leerenkern"] = {
1234996,
},
["Scherben der Leere"] = {
1235136,
},
["1237974"] = {
1235169,
},
["Runden Elfenteppich sammeln"] = {
1235196,
},
["Rechteckigen Elfenteppich sammeln"] = {
1235197,
},
["Umarmung der Seelenbinderin"] = {
1235218,
1235425,
},
["Anomaler Faden"] = {
1235221,
1235485,
},
["Mal des unablässigen Zorns"] = {
1235225,
},
["Abenteuerpaketüberraschung von Khaz Algar"] = {
1235243,
},
["Ensemble: Prophetisches Gewand des Großmeisters"] = {
1235265,
},
["Schreie eines vergessenen Himmels"] = {
1235272,
},
["Ensemble: Tiefengewand des Großmeisters"] = {
1235277,
},
["Ensemble: Königliches Gewand des Großmeisters"] = {
1235280,
},
["Ensemble: Rauchgewand des Großmeisters"] = {
1235282,
},
["Wasserrad der Tauren sammeln"] = {
1235288,
},
["Blüte des Wassermanns"] = {
1235333,
},
["Siegel der kosmischen Jagd"] = {
1235360,
},
["Naazindhris Mystische Peitsche"] = {
1235387,
},
["Glücklicher Schneemann"] = {
1235401,
},
["Gunst der Reshii"] = {
1235409,
1254904,
1254905,
1254906,
},
["Rechteckigen Tisch aus Lorenhall sammeln"] = {
1235431,
},
["Schickimicki-Schreibtisch des Kartellführers sammeln"] = {
1235440,
},
["Teppich mit Zhevrastreifen sammeln"] = {
1235446,
},
["Verstärkte Holztruhe sammeln"] = {
1235453,
},
["Teppich aus Donnerfels sammeln"] = {
1235454,
},
["Teppich der Anhöhe der Ältesten sammeln"] = {
1235455,
},
["Nach links gebundene Vorhänge aus Silbermond sammeln"] = {
1235456,
},
["Nach rechts gebundene Vorhänge aus Silbermond sammeln"] = {
1235457,
},
["Blütenkugel"] = {
1235484,
},
["Alles verschlingender Nukleus"] = {
1235500,
},
["Verschneiter Hochbergadler"] = {
1235513,
},
["Taurenwindmühle sammeln"] = {
1235521,
},
["Maul der Leere"] = {
1235531,
},
["Hinterhältiger Projektor"] = {
1235557,
1244636,
},
["Ensemble: Gefiederte Sammlung des Erzmagiers"] = {
1235693,
},
["Ensemble: Gefiederte Sammlung des Propheten"] = {
1235696,
},
["Eleganten gepolsterten Diwan sammeln"] = {
1235725,
},
["Prophetisches Brett des Großmeisters"] = {
1235756,
},
["Tiefblaues Brett des Großmeisters"] = {
1235763,
},
["Ätherischer Pylon"] = {
1235780,
},
["Mit Schattenjoch versehen"] = {
1250729,
},
["Königliches Brett des Großmeisters"] = {
1235803,
},
["Rauchiges Brett des Großmeisters"] = {
1235806,
},
["Groteskes Streitross der Verlassenen"] = {
1235817,
},
["Streitross der heulenden Banshee"] = {
1235819,
},
["Verwunschener Renner"] = {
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
["Vertrag: Der Bund von K'aresh"] = {
1235985,
1235987,
1235988,
1236170,
},
["Brust - Zeichen von Nalorakk"] = {
1236054,
},
["Helm - Lebensraubzauber"] = {
1236055,
},
["Helm - Ermächtigter Lebensraubzauber"] = {
1236056,
},
["Stiefel - Gewandtheit des Luchses"] = {
1236057,
},
["Ring - Amanimeisterschaft"] = {
1236058,
},
["Ring - Augen des Adlers"] = {
1236059,
},
["Ring - Zul'jins Meisterschaft"] = {
1236060,
},
["Schultern - Flug des Adlers"] = {
1236061,
},
["Schultern - Akil'zons Schnelligkeit"] = {
1236062,
},
["Werkzeug - Amaniwahrnehmung"] = {
1236063,
},
["Werkzeug - Amanieinfallsreichtum"] = {
1236064,
},
["Waffe - Halazzis Stärke"] = {
1236065,
},
["Waffe - Jan'alais Präzision"] = {
1236066,
},
["Waffe - Berserkerwut"] = {
1236067,
},
["Brust - Zeichen des Wurzelhüters"] = {
1236068,
},
["Brust - Zeichen der Weltenseele"] = {
1236069,
},
["Helm - Segen der Geschwindigkeit"] = {
1236070,
},
["Helm - Ermächtigter Segen der Geschwindigkeit"] = {
1236071,
},
["Stiefel - Shaladrassils Wurzeln"] = {
1236072,
},
["Ring - Zorn der Natur"] = {
1236073,
},
["Ring - Furor der Natur"] = {
1236074,
},
["Schultern - Anmut der Natur"] = {
1236075,
},
["Schultern - Amirdrassils Anmut"] = {
1236076,
},
["Werkzeug - Haranirfinesse"] = {
1236077,
},
["Werkzeug - Mehrfachherstellung der Haranir"] = {
1236078,
},
["Waffe - Weltenseelenwiege"] = {
1236079,
},
["Waffe - Weltenseelenaegis"] = {
1236080,
},
["Waffe - Weltenseelenhartnäckigkeit"] = {
1236081,
},
["Brust - Mal des Magisters"] = {
1236082,
},
["Helm - Rune der Vermeidung"] = {
1236083,
},
["Helm - Ermächtigte Rune der Vermeidung"] = {
1236084,
},
["Stiefel - Jagd des Weltenwanderers"] = {
1236085,
},
["Ring - Thalassisches Tempo"] = {
1236086,
},
["Ring - Thalassische Vielseitigkeit"] = {
1236087,
},
["Ring - Inbrunst von Silbermond"] = {
1236088,
},
["Ring - Hartnäckigkeit von Silbermond"] = {
1236089,
},
["Schultern - Thalassische Erholung"] = {
1236090,
},
["Schultern - Heilung von Silbermond"] = {
1236091,
},
["Werkzeug - Gewandtheit der Sin'dorei"] = {
1236092,
},
["Werkzeug - Genialität der Ren'dorei"] = {
1236093,
},
["Waffe - Flammen der Sin'dorei"] = {
1236094,
},
["Waffe - Scharfsinn der Ren'dorei"] = {
1236095,
},
["Waffe - Arkane Meisterschaft"] = {
1236097,
},
["Illusorische Verzierung: Blühendes Licht"] = {
1236098,
1291455,
1291459,
},
["Illusorische Verzierung: Umarmung der Natur"] = {
1236099,
1291464,
1291466,
},
["Illusorische Verzierung: Leerenberührt"] = {
1236100,
1291460,
1291465,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Storage_Rowboat01.m2"] = {
1236248,
},
["Rechteckigen eleganten Tisch sammeln"] = {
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
["Shaohaos Weisenschlange"] = {
1236262,
},
["Ensemble: Gewand des Aschenwindschmugglers"] = {
1236309,
},
["Nächstes Abenteuer anzeigen"] = {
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
["Freudenzauber - Haranir"] = {
1236464,
},
["Runenverzierte funkelnde Thoriumrute"] = {
1236488,
},
["Thalassisches Phönixöl"] = {
1237006,
1237008,
},
["Öl der Morgendämmerung"] = {
1237001,
1237002,
},
["Schärfezauber des Schmugglers"] = {
1236493,
1237003,
1237004,
},
["Eleganten Mandelholztisch sammeln"] = {
1236505,
},
["In Leere gehüllt"] = {
1236551,
},
["Einfacher Verjüngungstrank"] = {
1236590,
},
["Mini-B3U13RÄUB-R"] = {
1236623,
},
["Relikt der Befreiung"] = {
1236645,
},
["Ensemble: Gewand des Blutsegelschmugglers"] = {
1236651,
},
["Ensemble: Schaurige Sammlung der Banshee"] = {
1236660,
},
["Ensemble: Groteske Sammlung der Verlassenen"] = {
1236661,
},
["Ensemble: Sammlung der heulenden Banshee"] = {
1236662,
},
["Ensemble: Verwunschene Gewänder"] = {
1236663,
},
["Ensemble: Gewand des Stillwasseranglers"] = {
1236676,
},
["Vom Kern ermächtigt"] = {
1272071,
},
["Ensemble: Seglertracht der goldenen Flotte"] = {
1236826,
},
["Dateninformationssicherungsbehältnisspeicherkarte"] = {
1236836,
},
["Orcischen Zaun sammeln"] = {
1236854,
},
["Architektentisch von Frostwall sammeln"] = {
1236855,
},
["Planungstisch des orcischen Kriegsherren sammeln"] = {
1236856,
},
["Werkbank des Kriegshymnenklans sammeln"] = {
1236857,
},
["Orcisches gebändertes Fass sammeln"] = {
1236858,
},
["Weinfass sammeln"] = {
1236859,
},
["Transportkiste aus Holz sammeln"] = {
1236860,
},
["Rennerspielzeug eines Kindes sammeln"] = {
1236861,
},
["Hocker des orcischen Holzfällers sammeln"] = {
1236862,
},
["Gebänderten Hocker des Frostwolfklans sammeln"] = {
1236863,
},
["Orcische Pritsche sammeln"] = {
1236864,
},
["Grillpfanne des Kochs von Zuldazar sammeln"] = {
1236866,
},
["Wandregal der Zandalari sammeln"] = {
1236867,
},
["Ensemble: Kleidung vom Händler des Zocalos"] = {
1236868,
},
["Vantusrune: Manaschmiede Omega"] = {
1236886,
1236887,
1236888,
1236908,
},
["Falkenschreiterjungtier"] = {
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
["Gefäß des heulenden Ossuariums sammeln"] = {
1237022,
},
["Gaunahs mystische Polterurne sammeln"] = {
1237023,
},
["Vergessene Urne der Amani sammeln"] = {
1237024,
},
["Zerschlagene Ritualurne der Amani sammeln"] = {
1237025,
},
["Geläuterte Trollurne sammeln"] = {
1237028,
},
["Beschädigte Graburne der Amani sammeln"] = {
1237029,
},
["Zerstörte Ritualurne der Amani sammeln"] = {
1237030,
},
["Zertrümmerte Ritualurne der Amani sammeln"] = {
1237031,
},
["Schlüsselsteinkarte festlegen: Biokuppel Al'dani"] = {
1237145,
},
["Schlüsselsteinaffix hinzufügen: Sande der Zeit"] = {
1237331,
},
["Fuchsjunges von K'aresh - Orange"] = {
1237372,
},
["Veridianischer Dornschweif"] = {
1237377,
},
["Rauflustiger Dornschweif"] = {
1237379,
},
["Deflektoren des Gassenläufers"] = {
1237486,
},
["Versicherung des Gassenläufers"] = {
1237487,
},
["Flinker Handschutz des Gassenläufers"] = {
1237488,
},
["Hexgewobener Strang"] = {
1237489,
},
["Lederstiefel des thalassischen Wettkämpfers"] = {
1237490,
},
["Lederbrustharnisch des thalassischen Wettkämpfers"] = {
1237491,
},
["Lederhandschuhe des thalassischen Wettkämpfers"] = {
1237492,
},
["Ledermaske des thalassischen Wettkämpfers"] = {
1237493,
},
["Lederbeinkleider des thalassischen Wettkämpfers"] = {
1237494,
},
["Lederschulterpolster des thalassischen Wettkämpfers"] = {
1237495,
},
["Ledergürtel des thalassischen Wettkämpfers"] = {
1237496,
},
["Ledergelenkbänder des thalassischen Wettkämpfers"] = {
1237497,
},
["Wurzelwickel des Weltenbaums"] = {
1237498,
},
["Handschutz des Waldläufergenerals"] = {
1237515,
},
["Bänder des Axtschleuderers"] = {
1237516,
},
["Stammplatte des Weltenwächters"] = {
1237517,
},
["Wurzelpantoffeln des Weltenwächters"] = {
1237518,
},
["Rindenschnalle des Weltenwächters"] = {
1237519,
},
["Kettentunika des thalassischen Wettkämpfers"] = {
1237520,
},
["Kettenstampfer des thalassischen Wettkämpfers"] = {
1237521,
},
["Kettenhandschutz des thalassischen Wettkämpfers"] = {
1237522,
},
["Kettengugel des thalassischen Wettkämpfers"] = {
1237523,
},
["Kettengamaschen des thalassischen Wettkämpfers"] = {
1237524,
},
["Kettenschulterklappen des thalassischen Wettkämpfers"] = {
1237525,
},
["Kettengurt des thalassischen Wettkämpfers"] = {
1237526,
},
["Kettenmanschetten des thalassischen Wettkämpfers"] = {
1237527,
},
["Schuppenweste des Spähers"] = {
1237528,
},
["Rüstungsset des Waldjägers"] = {
1237544,
},
["Leerenberührte Trommeln"] = {
1243972,
},
["Alchemistenhut der Sin'dorei"] = {
1237549,
},
["Mischkappe des thalassischen Alchemisten"] = {
1237550,
},
["Schmiedemeisterbedeckung der Sin'dorei"] = {
1237552,
},
["Ornat des thalassischen Eisenbändigers"] = {
1237553,
},
["Ingenieurhandschuhe der Sin'dorei"] = {
1237555,
},
["Stulpen des thalassischen Schrottmeisters"] = {
1237556,
},
["Kräuterkundigenrucksack der Sin'dorei"] = {
1237558,
},
["Wiege des thalassischen Kräuterhüters"] = {
1237559,
},
["Juweliersbedeckung der Sin'dorei"] = {
1237561,
},
["Große Bedeckung des thalassischen Edelsteinformers"] = {
1237562,
},
["Lederformerkittel der Sin'dorei"] = {
1237564,
},
["Ornat des thalassischen Balgformers"] = {
1237565,
},
["Jägertasche der Sin'dorei"] = {
1237567,
},
["Arbeitstasche des thalassischen Wildsuchers"] = {
1237568,
},
["Kopfbedeckung des Immersangjägers"] = {
1237570,
},
["Schreitermütze des thalassischen Wildsuchers"] = {
1237571,
},
["Gesegnetes Schuppentieramulett"] = {
1237577,
1259060,
},
["Ursporenbindung"] = {
1237578,
1244276,
},
["Verschlingende Bänder"] = {
1244238,
},
["Ätherischer Sieg"] = {
1237584,
},
["Monderleuchteter Nachtsäbler"] = {
1237631,
},
["Stabilen Wandständer sammeln"] = {
1237678,
},
["Stabilen Kamin sammeln"] = {
1237679,
},
["Rustikalen Hocker sammeln"] = {
1237680,
},
["Eisenkettenkronleuchter sammeln"] = {
1237681,
},
["Eisenverstärkte Tür sammeln"] = {
1237682,
},
["Hauerbewehrten Pavillon sammeln"] = {
1237683,
},
["Nachtgeborenenkamin sammeln"] = {
1237684,
},
["Collect [DNT] Small String of Schmancy Goblin Lights - DO NOT USE - duplicate"] = {
1237692,
},
["Sonnenuhr aus Silbermond sammeln"] = {
1237693,
},
["Ebenweiße Wutmähne"] = {
1237703,
},
["Band der Zerschmetterten Seele"] = {
1237777,
},
["Orcischen Zeichentisch des Schreibers sammeln"] = {
1237782,
},
["Kleines lila Sitzkissen aus Suramar sammeln"] = {
1237783,
},
["Runden Teppich aus Gilneas sammeln"] = {
1237784,
},
["Malerkissen aus Silbermond sammeln"] = {
1237785,
},
["Kleines Sitzkissen aus Silbermond sammeln"] = {
1237786,
},
["Dreieckiges Sitzkissen aus Silbermond sammeln"] = {
1237788,
},
["Rundes Sitzkissen aus Silbermond sammeln"] = {
1237789,
},
["Kissenrolle aus Silbermond sammeln"] = {
1237790,
},
["Nach links gebundene Ledervorhänge sammeln"] = {
1237791,
},
["Geschlossene Ledervorhänge sammeln"] = {
1237792,
},
["Ledernen Querbehang sammeln"] = {
1237793,
},
["Zurückgebundene volkstümliche Vorhänge sammeln"] = {
1237794,
},
["Geschlossene volkstümliche Vorhänge sammeln"] = {
1237795,
},
["Robusten volkstümlichen Querbehang sammeln"] = {
1237796,
},
["Erholsame Holzbank sammeln"] = {
1237797,
},
["Lichterfüllten Brunnen sammeln"] = {
1237798,
},
["Winzige Schickimicki-Goblinlichterkette sammeln"] = {
1237799,
},
["Kleine Schickimicki-Goblinlichterkette sammeln"] = {
1237800,
},
["Herabhängende Schickimicki-Goblinlichterkette sammeln"] = {
1237801,
},
["Sehr lange Schickimicki-Goblinlichterkette sammeln"] = {
1237802,
},
["Lange Schickimicki-Goblinlichterkette sammeln"] = {
1237803,
},
["Türkises Sitzkissen aus Suramar sammeln"] = {
1237809,
},
["Lila Sitzkissen aus Suramar sammeln"] = {
1237810,
},
["Kleines rotes Sitzkissen aus Suramar sammeln"] = {
1237811,
},
["Händlerwagen aus Surwich sammeln"] = {
1237895,
},
["Kissen des Priesters von Sethraliss sammeln"] = {
1237896,
},
["Nackenrolle der Sethrak sammeln"] = {
1237897,
},
["Runden elfischen Tisch sammeln"] = {
1237898,
},
["Eleganten Wandbehang sammeln"] = {
1237899,
},
["Elfisches Blumenfenster sammeln"] = {
1237900,
},
["Majestätischen Lichtholztisch sammeln"] = {
1237901,
},
["Astraler Brannmorpher"] = {
1237944,
},
["Ensemble: Glutwindornat"] = {
1237957,
},
["Ensemble: Rüstung des Zeitpirschers"] = {
1237958,
},
["Ensemble: Rüstung der Lebensbinderin"] = {
1237959,
},
["Ensemble: Hirschhauptrüstung"] = {
1237960,
},
["Ensemble: Folterrüstung"] = {
1237961,
},
["Ensemble: Grimmgeschmiedete Rüstung"] = {
1237962,
},
["Ensemble: Klingenbesetzte Schlachtrüstung des Scharfrichters"] = {
1237966,
},
["Ensemble: Höllenfeuergewandung"] = {
1237967,
},
["Ensemble: Flammenpeitschenrüstung"] = {
1237968,
},
["Ensemble: Rüstung des Schattenschlachters"] = {
1237969,
},
["Ensemble: Gewänder der sengenden Strahlung"] = {
1237970,
},
["Ensemble: Rüstung des Blutverteidigers"] = {
1237972,
},
["Ensemble: Todesberührte Schlachtrüstung"] = {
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
["Stärkender Heiltrank"] = {
1238009,
1238010,
},
["Zauberklingensengen"] = {
1238016,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Crafting_Workbench02.m2"] = {
1238059,
},
["Kopf der Brutmutter sammeln"] = {
1238162,
},
["Sammel-/Beute-Ereignis"] = {
1238174,
1238179,
1238184,
1238192,
1238195,
1238196,
1238199,
1238248,
},
["Echo von Xal'atath, Klinge des Schwarzen Imperiums"] = {
1238260,
},
["Schreckensscheusalling"] = {
1238270,
},
["Neutraler Beobachter"] = {
1238271,
},
["Penumbraschrecken"] = {
1238272,
},
["Rhay'Dahr"] = {
1238273,
},
["Beobachter, Baby (Blau) - kein Symbol"] = {
1238274,
},
["Hüter Gaz'kreth Jr."] = {
1238275,
},
["Xanthous Sogmilbe"] = {
1238282,
},
["Jimmy"] = {
1238283,
},
["Türkisfarbene Sogmilbe"] = {
1238284,
},
["Gehässiger Zollwandler"] = {
1238328,
},
["Wurm, kosmisch - Kleintier (Rot)"] = {
1238329,
},
["Palek'ti, der Schlund des Nichts"] = {
1238330,
},
["Schimmernder Zollwandler"] = {
1238331,
},
["Anmutiges kosmisches Rochenjunges"] = {
1238332,
},
["Sao'rhon"] = {
1238334,
},
["Wissbegieriges kosmisches Rochenjunges"] = {
1238335,
},
["Dämmerungsdieb"] = {
1238336,
},
["Herr Langbein"] = {
1238337,
},
["Heka'Tarnos, Säer von Zwietracht"] = {
1238338,
},
["Bücherregal aus Val'sharah sammeln"] = {
1238339,
},
["Kleines Bücherregal aus Val'sharah sammeln"] = {
1238340,
},
["Kupferfarbener Schoßkäfer"] = {
1238341,
},
["Tisch des Kaldoreikoches sammeln"] = {
1238342,
},
["Waschbecken der Kaldorei sammeln"] = {
1238343,
},
["Zocalogetränke sammeln"] = {
1238345,
},
["Himmelblauer Schoßkäfer"] = {
1238346,
},
["Rundes gestepptes Kissen sammeln"] = {
1238347,
},
["Gesteppte Kissenrolle sammeln"] = {
1238348,
},
["Eisenbeschlagenes Holzfenster sammeln"] = {
1238349,
},
["Reizendes Sitzkissen sammeln"] = {
1238350,
},
["Kariertes reizendes Sitzkissen sammeln"] = {
1238351,
},
["Donnertotembrennofen sammeln"] = {
1238352,
},
["Seebärenkamin sammeln"] = {
1238353,
},
["Aufgerollte Schriftrolle sammeln"] = {
1238355,
},
["Gemälde \"Aspekte in den Wolken\" sammeln"] = {
1238364,
},
["Gemälde \"Wasserfallheim\" sammeln"] = {
1238371,
},
["Kleines Bücherregal aus Silbermond sammeln"] = {
1238372,
},
["Vitrine der Sin'dorei sammeln"] = {
1238374,
1285933,
},
["Bücherregal der Bibliothek von Silbermond sammeln"] = {
1238375,
},
["Kandelaber der Blutelfen sammeln"] = {
1238377,
},
["Holzstuhl aus Silbermond sammeln"] = {
1238378,
},
["Vorratstruhe der Archäologischen Akademie sammeln"] = {
1238379,
},
["Rechteckigen Teppich der Sin'dorei sammeln"] = {
1238380,
},
["Langen Teppich der Sin'dorei sammeln"] = {
1238381,
},
["Runden Teppich der Sin'dorei sammeln"] = {
1238382,
},
["Runden Tisch aus Silbermond sammeln"] = {
1238385,
},
["Langen Tisch aus Silbermond sammeln"] = {
1238388,
},
["Nachbildung einer Maulwurfmaschine der Dunkeleisenzwerge sammeln"] = {
1238389,
},
["Winterhauchbaum sammeln"] = {
1238390,
},
["Gesammelte Schriften der Arathi sammeln"] = {
1238391,
},
["Juwelenbesetzten Kelch des Ratsvorstehers sammeln"] = {
1238393,
},
["Literatur von Dornogal sammeln"] = {
1238394,
},
["Literatur von Taelloch sammeln"] = {
1238395,
},
["Literatur von Gundargaz sammeln"] = {
1238396,
},
["Wilde violette Glockenblumen sammeln"] = {
1238397,
},
["Rankende violette Glockenblumen sammeln"] = {
1238398,
},
["Gebogene violette Glockenblumen sammeln"] = {
1238399,
},
["Algarische Salatpflanze sammeln"] = {
1238400,
},
["G.L.Ü.C.K.-Automat des Garbagio sammeln"] = {
1238401,
},
["Raketenunangetriebene Rakete sammeln"] = {
1238402,
},
["[DNT] [AUTOGEN] Collect Relaxing Goblin Beach Chair with Cup Gripper - DO NOT USE - new asset"] = {
1238403,
},
["Sitzsack aus Lorenhall sammeln"] = {
1238404,
},
["Gemütliches Vierrohrbett sammeln"] = {
1238405,
},
["Bücherregal aus Lorenhall sammeln"] = {
1238406,
},
["\"Eleganten\" Rasenflamingo sammeln"] = {
1238407,
},
["Rostige Flickenwanne sammeln"] = {
1238408,
},
["Verstärkten Goblinschirm sammeln"] = {
1238409,
},
["Wandregal aus Lorenhall sammeln"] = {
1238410,
},
["Rostende Schraubbank sammeln"] = {
1238411,
},
["Federgetriebenen Stuhl aus Lorenhall sammeln"] = {
1238412,
},
["Runden Tisch aus Lorenhall sammeln"] = {
1238413,
},
["Müllfeuerfass sammeln"] = {
1238414,
},
["Schickimicki-Goblinlichterkette zur Haustruhe hinzufügen"] = {
1238415,
},
["Collect [DNT] Spring-Powered Pointer - DO NOT USE - new asset coming"] = {
1238416,
},
["Zaun aus Lorenhall sammeln"] = {
1238417,
},
["Zaunpfahl aus Lorenhall sammeln"] = {
1238418,
},
["Sehr zuverlässigen Laternenmast aus Lorenhall sammeln"] = {
1238419,
},
["Rostiges Vorratsfass sammeln"] = {
1238420,
},
["Rostige Vorratstruhe sammeln"] = {
1238422,
},
["Schredderradtruhe sammeln"] = {
1238423,
},
["Raketengetriebenen Brunnen sammeln"] = {
1238424,
},
["Marktbude aus Lorenhall sammeln"] = {
1238425,
},
["Sammelsurium des Kahetiräubers sammeln"] = {
1238426,
},
["Kriechenden Eckenefeu sammeln"] = {
1238427,
},
["Kleinen Buchsbaumbusch sammeln"] = {
1238428,
},
["Kleine Ansammlung Mohnblumen sammeln"] = {
1238429,
},
["Verzauberten Kandelaber der Blutelfen sammeln"] = {
1238430,
},
["Gemälde \"Rand von Val'sharah\" sammeln"] = {
1238431,
},
["Folianten der Silbermondintrigen sammeln"] = {
1238432,
},
["Holzkasten der Schattenschmiede sammeln"] = {
1238433,
},
["Weidenkorb sammeln"] = {
1238434,
},
["Leeren Weidenkorb sammeln"] = {
1238435,
},
["Stabiles Holzbett sammeln"] = {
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
["Stabilen Holzsarg sammeln"] = {
1238473,
},
["Offenen Holzsarg sammeln"] = {
1238475,
},
["Hölzernen Sargdeckel sammeln"] = {
1238476,
},
["Stabile Holzinnentür sammeln"] = {
1238477,
},
["Goldhainfenster sammeln"] = {
1238478,
},
["Greifenhorst sammeln"] = {
1238479,
},
["Kleinen Obstteller sammeln"] = {
1238480,
},
["Großen Steinbrunnen sammeln"] = {
1238481,
},
["Kleinen Steinbrunnen sammeln"] = {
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
["Leeren Marktstand aus Sturmwind sammeln"] = {
1238487,
},
["Stand eines Bohnenverkäufers von Sturmwind sammeln"] = {
1238489,
},
["Obst- und Gemüsestand aus Sturmwind sammeln"] = {
1238490,
},
["Stand eines Gewürzhändlers von Sturmwind sammeln"] = {
1238491,
},
["Geschenk von Gilneas sammeln"] = {
1238492,
},
["Geheimnisvolle Bücherregalwand sammeln"] = {
1238493,
},
["Reizenden Lorbeerbaum sammeln"] = {
1238494,
},
["Holztisch mit Tischläufer sammeln"] = {
1238496,
},
["Collect [DNT] Sturdy Wooden Table - DO NOT USE"] = {
1238497,
},
["Stabilen Holztisch sammeln"] = {
1238498,
},
["Stabiles Bücherregal aus Holz sammeln"] = {
1238500,
},
["Hohes stabiles Bücherregal aus Holz sammeln"] = {
1238501,
},
["Offenes stabiles Zelt sammeln"] = {
1238503,
},
["Stabiles schützendes Zelt sammeln"] = {
1238504,
},
["Stabilen überdachten Wagen sammeln"] = {
1238505,
},
["Stabilen offenen Wagen sammeln"] = {
1238506,
},
["Stabilen Planwagen sammeln"] = {
1238507,
},
["Gemälde \"Schlucht bei Sonnenaufgang\" sammeln"] = {
1238508,
},
["Stabiles Holzregal sammeln"] = {
1238509,
},
["Gut gebauten Brunnen sammeln"] = {
1238510,
},
["Stabile Holzschubkarre sammeln"] = {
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
["Stabile Holzinnensäule sammeln"] = {
1238516,
},
["Schlichte Innenwand sammeln"] = {
1238517,
},
["Schlichte Innentür sammeln"] = {
1238519,
},
["Schlichte schmale Innenwand sammeln"] = {
1238520,
},
["Kommode aus Suramar sammeln"] = {
1238521,
},
["Studiertisch der Sin'dorei sammeln"] = {
1238522,
},
["Hauerbewehrten Kamin sammeln"] = {
1238523,
},
["[DNT] [AUTOGEN] Collect Orgrimmar Interior Wall - DO NOT USE"] = {
1238524,
},
["Deckenspinnennetz sammeln"] = {
1238525,
},
["Gewölbtes Spinnennetz sammeln"] = {
1238526,
},
["Kleines baumelndes Spinnennetz sammeln"] = {
1238527,
},
["Großes baumelndes Spinnennetz sammeln"] = {
1238528,
},
["Säulenspinnennetz sammeln"] = {
1238529,
},
["Große Hochbergtrommel sammeln"] = {
1238530,
},
["Lederzaun der Tauren sammeln"] = {
1238531,
},
["Zaunpfahl der Tauren sammeln"] = {
1238532,
},
["Suppentopf der Tauren sammeln"] = {
1238533,
},
["Getrockneten Weißwassermais sammeln"] = {
1238534,
},
["Zurückgelassenes Bücherregal sammeln"] = {
1238535,
},
["Dunkelschiffslaterne sammeln"] = {
1238539,
},
["Ritualtrommel der Zandalari sammeln"] = {
1238542,
},
["Zandalariwandleuchte sammeln"] = {
1238543,
},
["Schädelfeuerlampe der Zandalari sammeln"] = {
1238544,
},
["Zaun aus Zuldazar sammeln"] = {
1238545,
},
["Zaunpfahl aus Zuldazar sammeln"] = {
1238546,
},
["Akunda den Wandteppich sammeln"] = {
1238547,
},
["Wandteppich der Zanchuli sammeln"] = {
1238548,
},
["[DNT] [AUTOGEN] Collect Partition Doorway (WMO) - DO NOT USE"] = {
1238549,
},
["[DNT] [AUTOGEN] Collect Partition Pillar (WMO) - DO NOT USE"] = {
1238550,
},
["Bett aus Karabor sammeln"] = {
1238551,
},
["Bücherregal der Draenei sammeln"] = {
1238552,
},
["Kugelförmigen Formschnitt der Draenei sammeln"] = {
1238553,
},
["Draenische Aufbewahrungstruhe sammeln"] = {
1238556,
},
["Hängende Draenethystlampe sammeln"] = {
1238557,
},
["Dunkeleisenkohlepfanne sammeln"] = {
1238558,
},
["Expeditionszelt der Dunkeleisenzwerge sammeln"] = {
1238559,
},
["Teller des hungrigen Menschen sammeln"] = {
1238560,
},
["Büchersturm der Tirisgarde sammeln"] = {
1238561,
},
["Orcische Holzbank sammeln"] = {
1238562,
},
["Kochtopf von Draenor sammeln"] = {
1238563,
},
["Stockbett des Schwarzfelsklans sammeln"] = {
1238564,
},
["Schließkassette des Schwarzfelsklans sammeln"] = {
1238565,
},
["Wandleuchte aus Orgrimmar sammeln"] = {
1238566,
},
["Kampfemblem der Horde sammeln"] = {
1238567,
},
["Waffenständer des Schwarzfelsklans sammeln"] = {
1238568,
},
["Orcgeschmiedete Waffen sammeln"] = {
1238569,
},
["Bücherregal der Frostwölfe sammeln"] = {
1238570,
},
["Signalkohlenpfanne aus Durotar sammeln"] = {
1238571,
},
["Hängende Kohlenpfanne aus Durotar sammeln"] = {
1238573,
},
["Orcischen Zaunpfahl sammeln"] = {
1238574,
},
["Fußbank des Kriegshymnenklans sammeln"] = {
1238575,
},
["Runden Tisch des Frostwolfklans sammeln"] = {
1238576,
},
["Orcischen Gemeinschaftsherd sammeln"] = {
1238577,
},
["Axt-Dartscheibe des Frostwolfklans sammeln"] = {
1238578,
},
["Gemälde \"Der gefallene Erzmagier\" sammeln"] = {
1238579,
},
["Gemälde \"Die letzte Studie\" sammeln"] = {
1238580,
},
["Gemälde \"Nacht über dem Juwelenverzierten Anwesen\" sammeln"] = {
1238582,
},
["Uralten hohen Elfenlehnstuhl sammeln"] = {
1238585,
},
["Hochbergtotem sammeln"] = {
1238586,
},
["Kohlenpfanne aus Donnertotem sammeln"] = {
1238587,
},
["Steinbullenkanu sammeln"] = {
1238589,
},
["Korb der Weißwasserschnellen sammeln"] = {
1238590,
},
["Kleine Hochbergtrommel sammeln"] = {
1238591,
},
["Collect [DNT] Tauren Hanging Brazier - DO NOT USE - new asset"] = {
1238592,
},
["Kohlenpfanne des Kriegerhelden sammeln"] = {
1238593,
},
["Flusswindungsnetz sammeln"] = {
1238594,
},
["Flusswindungskrug sammeln"] = {
1238595,
},
["Aufbewahrungstruhe der Tauren sammeln"] = {
1238596,
},
["Aufbewahrungstruhe der Himmelshörner sammeln"] = {
1238597,
},
["Vertikale Taurenwindmühle sammeln"] = {
1238598,
},
["Banner der Bansheekönigin sammeln"] = {
1238599,
},
["Gebändertes Fass aus Lordaeron sammeln"] = {
1238600,
},
["Inaktiven Seuchenkanister sammeln"] = {
1238601,
},
["Holzstuhl aus Tirisfal sammeln"] = {
1238602,
},
["Stachelstuhl der Verlassenen sammeln"] = {
1238603,
},
["Gebänderte Kiste aus Lordaeron sammeln"] = {
1238604,
},
["Offene gebänderte Kiste aus Lordaeron sammeln"] = {
1238605,
},
["Laterne aus Lordaeron sammeln"] = {
1238606,
},
["Hängelaterne aus Lordaeron sammeln"] = {
1238608,
},
["Seuchenfeuerlaterne sammeln"] = {
1238609,
},
["Hängende Seuchenfeuerlaterne sammeln"] = {
1238610,
},
["Beschlagenen Tisch der Verlassenen sammeln"] = {
1238612,
},
["Kriegsplanungstisch der Verlassenen sammeln"] = {
1238613,
},
["Langen Tisch der Verlassenen sammeln"] = {
1238614,
},
["Großes Kriegszelt der Verlassenen sammeln"] = {
1238615,
},
["Kleines Kriegszelt der Verlassenen sammeln"] = {
1238616,
},
["Wandleuchte aus Lordaeron sammeln"] = {
1238618,
},
["Seuchenfeuerwandleuchte sammeln"] = {
1238619,
},
["Fackel aus Lordaeron sammeln"] = {
1238620,
},
["Seuchenfeuerfackel sammeln"] = {
1238621,
},
["Stacheltruhe aus Unterstadt sammeln"] = {
1238622,
},
["Stachelwaffenständer aus Lordaeron sammeln"] = {
1238624,
},
["Hummerteller nach Boralus-Art sammeln"] = {
1238625,
},
["Goldenes Zandalaribett sammeln"] = {
1238627,
},
["Bank des müden Trolls sammeln"] = {
1238628,
},
["Bücherregal von Gonk sammeln"] = {
1238629,
},
["Rikscha der Zandalari sammeln"] = {
1238631,
},
["Hocker aus Zuldazar sammeln"] = {
1238632,
},
["Schmiede aus Dazar'alor sammeln"] = {
1238633,
},
["Bwonsamdis goldenen Gong sammeln"] = {
1238634,
},
["Collect [DNT] Zuldazar Cook's Griddle - DO NOT USE"] = {
1238635,
1250577,
},
["Götzen von Rezan, Loa der Könige, sammeln"] = {
1238637,
},
["Götzen von Pa'ku, Herrin der Winde, sammeln"] = {
1238639,
},
["Marktzelt aus Dazar'alor sammeln"] = {
1238641,
},
["Kleine Maske von Bwonsamdi, Loa der Gräber, sammeln"] = {
1238643,
},
["Goldenen Altar des Loas sammeln"] = {
1238645,
},
["Collect [DNT] Zandalari Wall Shelf - DO NOT USE"] = {
1238646,
},
["Vergoldeten Zandalaritisch sammeln"] = {
1238647,
},
["Rotes Zelt aus Dazar'alor sammeln"] = {
1238649,
},
["Venthyrfolianten der unverziehenen Sünden sammeln"] = {
1238650,
},
["Sarg aus Brill sammeln"] = {
1238651,
},
["Sargdeckel aus Brill sammeln"] = {
1238652,
},
["Zaun aus Lordaeron sammeln"] = {
1238653,
},
["Zaunpfahl aus Lordaeron sammeln"] = {
1238654,
},
["[DNT] [AUTOGEN] Collect Green Book of Runes - DO NOT USE"] = {
1238655,
},
["Beschlagenen Holzstuhl sammeln"] = {
1238657,
},
["Pandarenkochtisch sammeln"] = {
1238658,
},
["Pandarensteinmauer sammeln"] = {
1238659,
},
["Pandarensitzhocker sammeln"] = {
1238661,
},
["Quadratischen Pandarentisch sammeln"] = {
1238662,
},
["Pandarenholztisch sammeln"] = {
1238663,
},
["Gilnearisches Holzbett sammeln"] = {
1238664,
},
["Gilnearische Bank sammeln"] = {
1238665,
},
["Gilnearischen Kessel sammeln"] = {
1238666,
},
["Hühnerstall der Worgen sammeln"] = {
1238667,
},
["[DNT] [AUTOGEN] Collect Gilnean Problem Solver - Do Not Use - Updated Asset Available"] = {
1238668,
},
["Gilnearisches Partyfass sammeln"] = {
1238669,
},
["Steinlampe der Zandalari sammeln"] = {
1238670,
},
["Große Maske von Bwonsamdi, Loa der Gräber, sammeln"] = {
1238671,
},
["Schlackenbasilisk"] = {
1238729,
},
["Stuhl aus Orgrimmar sammeln"] = {
1238730,
},
["Rustikale Kohlenpfanne sammeln"] = {
1238731,
},
["Erhöhte Kohlenpfanne von Frostwall sammeln"] = {
1238752,
},
["Robusten Haranirhandkarren sammeln"] = {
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
["Eleganten verzauberten Frisiertisch sammeln"] = {
1238757,
},
["Treibgutschnitter"] = {
1238913,
},
["Kleiner roter Knopf"] = {
1238914,
},
["Winziger Schneefreund"] = {
1238915,
},
["Nachttisch aus Orgrimmar sammeln"] = {
1238933,
},
["Robuste Holztruhe sammeln"] = {
1238935,
},
["Breite reizende Couch sammeln"] = {
1238936,
},
["Eisenverstärkten Schrank sammeln"] = {
1238937,
},
["Kamin der Volltrefferhütte sammeln"] = {
1238938,
},
["Runenverzierten Traumwebermondstein sammeln"] = {
1238948,
},
["Holzschreibtisch des Arbeiters sammeln"] = {
1238949,
},
["[DNT] [AUTOGEN] Collect Cornerstone 02 - DO NOT USE"] = {
1238950,
},
["Hauerbewehrtes Bett aus Orgrimmar sammeln"] = {
1239012,
},
["Eisenverstärkten Standspiegel sammeln"] = {
1239013,
},
["Schattiges Fenster aus Suramar sammeln"] = {
1239014,
},
["Kunstvolles Fenster aus Suramar sammeln"] = {
1239015,
},
["Achteckiges Ockerfenster sammeln"] = {
1239016,
},
["Ockerfenster der Metbrauerei sammeln"] = {
1239017,
},
["Verziertes Ockerfenster sammeln"] = {
1239018,
},
["[DNT] [AUTOGEN] Collect Cornerstone 01 - DO NOT USE"] = {
1239019,
},
["Spielzeug erlernen: Echo des Xal'atath, Klinge des Schwarzen Imperiums"] = {
1239072,
},
["Translokator der Schattenwache"] = {
1239107,
},
["Leerenlichtwoge"] = {
1239138,
},
["Klein Daz'ti"] = {
1239142,
},
["Innenwand aus Bel'ameth sammeln"] = {
1239159,
},
["Runde Innensäule aus Bel'ameth sammeln"] = {
1239160,
},
["Innentür aus Bel'ameth sammeln"] = {
1239161,
},
["Schmale Innenwand aus Bel'ameth sammeln"] = {
1239162,
},
["Runde Innensäule aus Silbermond sammeln"] = {
1239185,
},
["Schmale Innenwand aus Silbermond sammeln"] = {
1239192,
},
["Innenwand aus Silbermond sammeln"] = {
1239193,
},
["Elixier werfen"] = {
1239306,
},
["Frostwallschmiede sammeln"] = {
1239337,
},
["Signalkohlenpfanne der Ahnen sammeln"] = {
1239338,
},
["Gilnearischen Problemlöser sammeln"] = {
1239339,
},
["Rankgerüst des gilnearischen Adligen sammeln"] = {
1239340,
},
["Rosenbogen sammeln"] = {
1239342,
},
["Gilnearische Steinmauer sammeln"] = {
1239343,
},
["Rauchlaterne aus Bradenbach sammeln"] = {
1239402,
},
["Dornenbedeckten Brunnen aus Bradenbach sammeln"] = {
1239404,
},
["Gilnearischen Pranger sammeln"] = {
1239430,
},
["Expeditionszelt aus Surwich sammeln"] = {
1239431,
},
["Collect [DNT] Smoke Sconce - DO NOT USE - new asset"] = {
1239432,
},
["Stilles Örtchen des kleinen Wolfs sammeln"] = {
1239433,
},
["Gilnearischen Holztisch sammeln"] = {
1239434,
},
["Gilnearisches Wandregal sammeln"] = {
1239435,
},
["Gilnearischen Schaukelstuhl sammeln"] = {
1239436,
},
["Verfallenden Holzzaun sammeln"] = {
1239437,
},
["Bank aus Bel'ameth sammeln"] = {
1239438,
},
["[DNT] [AUTOGEN] Collect Ornamental Kaldorei Glaive - DO NOT USE - new asset coming"] = {
1239439,
},
["Elfische Tempelkohlenpfanne sammeln"] = {
1239440,
},
["Königliches Antlitz"] = {
1239480,
},
["Innentür aus Silbermond sammeln"] = {
1239527,
},
["Filigrane Mondlampe sammeln"] = {
1239613,
},
["Holzpavillon sammeln"] = {
1239614,
},
["Steinbrunnen sammeln"] = {
1239615,
},
["Runden Kopfstein aus Elwynn sammeln"] = {
1239616,
},
["Kopfstein aus Elwynn sammeln"] = {
1239617,
},
["Kopfsteinpaar aus Elwynn sammeln"] = {
1239618,
},
["Kopfsteingruppe aus Elwynn sammeln"] = {
1239619,
},
["Geschnitzten Holzbartisch sammeln"] = {
1239623,
},
["Bürokratenschreibtisch aus Orgrimmar sammeln"] = {
1239679,
},
["Kamin des Gezeitenweisen sammeln"] = {
1239680,
},
["Erinnerungskristall der K'areshi"] = {
1239717,
},
["Federbett aus Shala'nir sammeln"] = {
1239813,
},
["Steinzaun der Kaldorei sammeln"] = {
1239814,
},
["Steinzaunpfahl der Kaldorei sammeln"] = {
1239815,
},
["Gepolsterten Sitzplatz der Kaldorei sammeln"] = {
1239816,
},
["Runden Elfentisch sammeln"] = {
1239817,
},
["Wandregal der Kaldorei sammeln"] = {
1239818,
},
["Schatz der Kaldorei sammeln"] = {
1239819,
},
["Fass aus Bel'ameth sammeln"] = {
1239820,
},
["Halbmondlaternenmast sammeln"] = {
1239827,
},
["11.2 Delves - Ethereals01 - V04 - Energy: Destroy Item + Event (Hufton)"] = {
1239876,
},
["Zauber des Eifers"] = {
1239929,
},
["Zauber der Kompetenz"] = {
1239931,
},
["Zauber der Unbändigkeit"] = {
1239933,
},
["Zauber der Anpassungsfähigkeit"] = {
1239936,
},
["Riesenzauber der Fledermaus"] = {
1239938,
},
["Riesenzauber des Mungos"] = {
1239941,
},
["Ungerüsteter Todeshauerteufelseber"] = {
1240003,
},
["Kessel des Mitternachtsfläschchens vorbereiten"] = {
1240019,
1240195,
},
["Unendliches Potenzial"] = {
1250078,
1250110,
},
["Überwuchertes Rankgerüst der Arathi sammeln"] = {
1240035,
},
["Leerenverderbten Brunnen sammeln"] = {
1240036,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Special_TeleportPad01.m2"] = {
1240037,
},
["Fokus des Silbermondsanktums sammeln"] = {
1240038,
},
["Meeresgeweihter Schrein"] = {
1240082,
},
["Brauerballon"] = {
1240088,
},
["Belobigung der Rajani"] = {
1240103,
},
["Expressruhestein des P.O.S.T.-Meisters"] = {
1240219,
},
["Kessel des Mitternachtstranks vorbereiten"] = {
1240225,
1240267,
},
["Weisenwallfenster sammeln"] = {
1240268,
},
["Schwebende azurblaue Laterne sammeln"] = {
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
["Geläuterte Sin'doreikerze sammeln"] = {
1240276,
},
["Verzierten Kronleuchter aus Silbermond sammeln"] = {
1240277,
},
["Geläuterte schwebende Laterne sammeln"] = {
1240278,
},
["Orangefarbenes Sitzkissen aus Suramar sammeln"] = {
1240354,
},
["Rotes Sitzkissen aus Suramar sammeln"] = {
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
["Blitzgeweihte Spitze"] = {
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
["Hochlehnigen Stuhl aus Orgrimmar sammeln"] = {
1240463,
},
["Eisenverstärkten Holzständer sammeln"] = {
1240464,
},
["Gesteppten Lederteppich sammeln"] = {
1240465,
},
["11.2 Delves - Ethereals01 - V04 - Waygate Piece: Destroy Item (Hufton)"] = {
1240570,
},
["Schickimicki-Goblinlichterkette sammeln"] = {
1240580,
},
["Perlkrolusk"] = {
1240632,
},
["Arkannadel des Manaschneiders"] = {
1240700,
},
["Holztisch aus Bel'ameth sammeln"] = {
1240743,
},
["[DNT] [AUTOGEN] Collect Amirdrassil Stool - DO NOT USE - new asset"] = {
1240744,
},
["Handwerkerzelt aus Bel'ameth sammeln"] = {
1240746,
},
["Kleines Zelt aus Bel'ameth sammeln"] = {
1240787,
},
["Kleinen Holzhocker sammeln"] = {
1240788,
},
["Großen Holztisch mit Tischläufer sammeln"] = {
1240789,
},
["Kleinen Holznachttisch sammeln"] = {
1240790,
},
["Geschnitzte Holzkiste sammeln"] = {
1240791,
},
["Stabilen Waffenständer sammeln"] = {
1240792,
},
["Hölzernen Kerzenleuchter sammeln"] = {
1240793,
},
["Großen stabilen Holztisch sammeln"] = {
1240794,
},
["Verzierten Zwergenfolianten sammeln"] = {
1240795,
},
["Offene geschnitzte Holzkiste sammeln"] = {
1240796,
},
["Filigrane Mondwandleuchte sammeln"] = {
1240797,
},
["Schattenschmiedewandleuchte sammeln"] = {
1240798,
},
["[DNT] [AUTOGEN] Collect Ornate Ironforge Bench - DO NOT USE - new asset coming"] = {
1240888,
},
["[DNT] [AUTOGEN] Collect Pyrewood Glass Bottle - DO NOT USE - duplicate"] = {
1240889,
},
["Verlagerter Verschlinger"] = {
1241070,
},
["Sthaarbs' letztes Mahl"] = {
1241076,
},
["Sprießenden Laternenmast sammeln"] = {
1241181,
},
["Kurze Bank aus Orgrimmar sammeln"] = {
1241183,
},
["Eisenverstärkte Kiste sammeln"] = {
1241184,
},
["Wetterfesten Holztisch sammeln"] = {
1241185,
},
["Ledergebänderte Holzbank sammeln"] = {
1241186,
},
["Lichterkette aus Boralus sammeln"] = {
1241202,
},
["Gemütliche lederbespannte Bank sammeln"] = {
1241203,
},
["Großes Bücherregal aus Orgrimmar sammeln"] = {
1241204,
},
["Kleinen Lederteppich sammeln"] = {
1241205,
},
["Collect [DNT] Spiky Banded Barrel - DO NOT USE - duplicate"] = {
1241206,
},
["Streitwagen OC91"] = {
1241263,
},
["Kraftenergiekapsel"] = {
1241314,
},
["Gebändertes Stachelfass sammeln"] = {
1241323,
},
["Balkenplattform aus Sturmwind sammeln"] = {
1241365,
},
["Runde Plattform aus Sturmwind sammeln"] = {
1241383,
},
["Große Plattform aus Sturmwind sammeln"] = {
1241384,
},
["Kleine Plattform aus Sturmwind sammeln"] = {
1241385,
},
["Dreiecksplattform aus Sturmwind sammeln"] = {
1241386,
},
["Balkenplattform aus Silbermond sammeln"] = {
1241387,
},
["Große Plattform aus Silbermond sammeln"] = {
1241388,
},
["Kleine Plattform aus Silbermond sammeln"] = {
1241389,
},
["Dreiecksplattform aus Silbermond sammeln"] = {
1241390,
},
["Runde Plattform aus Silbermond sammeln"] = {
1241391,
},
["Balkenplattform aus Bel'ameth sammeln"] = {
1241392,
},
["Große Plattform aus Bel'ameth sammeln"] = {
1241393,
},
["Kleine Plattform aus Bel'ameth sammeln"] = {
1241394,
},
["Dreiecksplattform aus Bel'ameth sammeln"] = {
1241395,
},
["Runde Plattform aus Bel'ameth sammeln"] = {
1241396,
},
["Balkenplattform aus Orgrimmar sammeln"] = {
1241397,
},
["Runde Plattform aus Orgrimmar sammeln"] = {
1241398,
},
["Große Plattform aus Orgrimmar sammeln"] = {
1241399,
},
["Kleine Plattform aus Orgrimmar sammeln"] = {
1241400,
},
["Dreiecksplattform aus Orgrimmar sammeln"] = {
1241401,
},
["Inarius' Streitross"] = {
1241429,
},
["Strategische Ausbildung der Zwielichtklinge"] = {
1249102,
},
["Schriftrolle des Widerstandes"] = {
1249543,
},
["Ensemble: Lana'thels blutrote Bekleidung"] = {
1241657,
},
["Rostwurzelteufelsschnuter"] = {
1241750,
},
["Düsterzahnteufelsschnuter"] = {
1241756,
},
["Moderfellteufelsschnuter"] = {
1241760,
},
["Rauhornteufelsschnuter"] = {
1241763,
},
["Dali"] = {
1241794,
},
["Verfluchter Steingötze"] = {
1241801,
1242326,
},
["12.0 Delves - DevouringHost01 - All - Destroy Items (Hufton)"] = {
1241815,
},
["Trägt eine Stangenwaffe"] = {
1243148,
},
["Trägt einen Ballistenbolzen"] = {
1241928,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_Gourd01.m2"] = {
1242052,
},
["Ausgehöhlten Kürbis aus Harandar sammeln"] = {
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
["Verkorkte Kalebasse mit Quellwasser sammeln"] = {
1242058,
},
["Kräuterregal der Haranir sammeln"] = {
1242059,
},
["Schleifscheibe der Schattenschmiede sammeln"] = {
1242063,
},
["Tischsäge der Dunkeleisenzwerge sammeln"] = {
1242064,
},
["Bücherregal aus Eisenschmiede sammeln"] = {
1242065,
},
["Kleines Bücherregal aus Eisenschmiede sammeln"] = {
1242066,
},
["Laternenmast des Schwarzfelsklans sammeln"] = {
1242067,
},
["Lichterfüllten Rundbau sammeln"] = {
1242068,
},
["Rötliche Pigmentschale der Haranir sammeln"] = {
1242079,
},
["Durchnässte Pigmentschale der Haranir sammeln"] = {
1242080,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Crafting_PaintBowl03.m2"] = {
1242081,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Crafting_PaintBowl04.m2"] = {
1242082,
},
["Bücherregal aus Kharanos sammeln"] = {
1242104,
},
["Gestohlenen Sitzplatz aus Eisenschmiede sammeln"] = {
1242105,
},
["Hängelaterne aus Thelsamar sammeln"] = {
1242106,
},
["Holztisch aus Eisenschmiede sammeln"] = {
1242107,
},
["Quadratischen Sturmlanzentisch sammeln"] = {
1242108,
},
["Runden Zwergentisch sammeln"] = {
1242109,
},
["Verzierten Tisch aus Eisenschmiede sammeln"] = {
1242110,
},
["Baufälligen Wildhammerbrunnen sammeln"] = {
1242111,
},
["Überwucherten Wildhammerbrunnen sammeln"] = {
1242112,
},
["Dunkeleisenkronleuchter sammeln"] = {
1242117,
},
["Trägt Erstversorgung"] = {
1242168,
},
["Eleganten rechts gebundenen Vorhang sammeln"] = {
1242176,
},
["Schattenfellbraudieb"] = {
1242265,
},
["Königliche Leerenschwinge"] = {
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
["Großen Ätherkristall sammeln"] = {
1242300,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Ritual_Crystal02_Floating.m2"] = {
1242301,
},
["Atmosphärischen Ätherkristall sammeln"] = {
1242302,
},
["Verkleidung eines Zwielichtklingenkultisten"] = {
1242307,
},
["Gnomisches W.E.R.K.Z.E.U.G. sammeln"] = {
1242327,
},
["Automatisierten Wächter von Gnomeregan sammeln"] = {
1242328,
},
["Inaktiven industriellen Gnomgreifer sammeln"] = {
1242329,
},
["Mechanischen gnomischen Laternenmast sammeln"] = {
1242330,
},
["Redundanten Rückgewinnungsturm sammeln"] = {
1242331,
},
["Hängendes Flutlicht aus Mechagon sammeln"] = {
1242332,
},
["Nahrungsverteiler der Mechagnome sammeln"] = {
1242333,
},
["Gnomische Mega-Teslaspule sammeln"] = {
1242334,
},
["Gnomische Teslaspule sammeln"] = {
1242335,
},
["Kronleuchter aus Eisenschmiede sammeln"] = {
1242336,
},
["Stahlemblem von Eisenschmiede sammeln"] = {
1242337,
},
["Zaunpfahl aus Eisenschmiede sammeln"] = {
1242338,
},
["Zaun aus Eisenschmiede sammeln"] = {
1242339,
},
["Seelengesättigte Verstärkung"] = {
1242347,
},
["Kleine Notfallwarnleuchte sammeln"] = {
1242361,
},
["Notfallwarnleuchte sammeln"] = {
1242362,
},
["Augenlichtlampe aus Mechagon sammeln"] = {
1242363,
},
["Künstliche Miniatursonne aus Mechagon sammeln"] = {
1242364,
},
["Gnomischen Sicherheitsflammenwerfer sammeln"] = {
1242365,
},
["Reizende Couch sammeln"] = {
1242366,
},
["Großes H.E.I.M.-Zahnrad sammeln"] = {
1242367,
},
["Präzisionskopflupe des Magierauges"] = {
1242461,
},
["Kristalllinse des thalassischen Schreibers"] = {
1242462,
},
["Makellose Textuntersucher"] = {
1242463,
},
["Eingestimmtes thalassisches Runenprisma"] = {
1242464,
},
["Kosmischer Ruhestein"] = {
1242509,
},
["Kleines Bücherregal aus Orgrimmar sammeln"] = {
1242811,
},
["Stabiles Holzrankgerüst sammeln"] = {
1242813,
},
["Asche von Belo'ren"] = {
1242904,
},
["Lichtgeschmiedeter Mechanzug"] = {
1243003,
},
["Gnomischen Zaunpfahl sammeln"] = {
1243031,
},
["Gnomischen Zaun sammeln"] = {
1243032,
},
["Perpetuum-Mobile-Kiste sammeln"] = {
1243033,
},
["Schraubenversiegeltes Dampffass sammeln"] = {
1243034,
},
["Selbstversiegelndes Dampffass sammeln"] = {
1243035,
},
["Kleine mechanische Kiste sammeln"] = {
1243036,
},
["Bolzenstuhl sammeln"] = {
1243037,
},
["Kleines H.E.I.M.-Zahnrad sammeln"] = {
1243038,
},
["Gnomischen Zahnradstapel sammeln"] = {
1243039,
},
["Deaktivierten Atomaren Rekalibrierer sammeln"] = {
1243040,
},
["Mechatruhe zur Mechalagerung sammeln"] = {
1243041,
},
["Arsenalständer aus Mechagon sammeln"] = {
1243042,
},
["Robusten Hextisch sammeln"] = {
1243043,
},
["Langen lederbespannten Tisch sammeln"] = {
1243044,
},
["Offene Kommode aus Orgrimmar sammeln"] = {
1243045,
},
["Standspiegel der Klingenschlucht sammeln"] = {
1243046,
},
["Brunnen der Klingenschlucht sammeln"] = {
1243047,
},
["Picknicktisch des Holzfällers sammeln"] = {
1243048,
},
["Langen robusten Tisch sammeln"] = {
1243049,
},
["Bartisch der Klingenschlucht sammeln"] = {
1243050,
},
["Offenes gebändertes Stachelfass sammeln"] = {
1243051,
},
["Offene eisenverstärkte Kiste sammeln"] = {
1243052,
},
["Körperlose Warpklaue"] = {
1243118,
},
["Zo'ya"] = {
1243337,
},
["Ungerührter Taucher"] = {
1243343,
},
["Banner des Zwergendistrikts sammeln"] = {
1243353,
},
["Grummelschlafsack sammeln"] = {
1243354,
},
["Hauerbewehrten Kerzenhalter sammeln"] = {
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
["Prachtvollen elfischen Wandvorhang sammeln"] = {
1243360,
},
["Dekanter aus der Mördergasse sammeln"] = {
1243361,
},
["Thalassischen Sonnenwein mit Selbstausschank sammeln"] = {
1243362,
},
["Warplanzenstoß"] = {
1243411,
},
["Gnomisches dampfgetriebenes Bett sammeln"] = {
1243422,
},
["Gnomischen Zahnradtisch sammeln"] = {
1243423,
},
["Doppelzahnradtisch sammeln"] = {
1243424,
},
["Karamell-Minze-Nudelgericht sammeln"] = {
1243425,
},
["Teetasse des eleganten Dracthyrs sammeln"] = {
1243426,
},
["Dekorativen Gluthonigtopf sammeln"] = {
1243427,
},
["Dornischen Steinebraten in Scheiben sammeln"] = {
1243428,
},
["Käseähnlichen Gastfreundschaftsziegel der Irdenen sammeln"] = {
1243429,
},
["[DNT] [AUTOGEN] Collect 12BE_BloodElf_Food_CheeseBoard01.m2 - DO NOT USE - duplicate"] = {
1243430,
},
["Elegante Kissenrolle sammeln"] = {
1243431,
},
["Dämmergrimmluchs"] = {
1243582,
},
["Leerengeschmiedeter Aufseher"] = {
1243589,
},
["Wilder Grimmluchs"] = {
1243593,
},
["Wurzelpirschergrimmluchs"] = {
1243597,
},
["Elfenbeingrimmluchs"] = {
1243598,
},
["Grummeldeckenrolle sammeln"] = {
1243650,
},
["Hohen stabilen Holzstuhl sammeln"] = {
1243651,
},
["Triumphales Säckchen mit Morgenlichtwappen des Champions"] = {
1243680,
},
["Feierliches Paket mit Morgenlichtwappen des Helden"] = {
1243682,
},
["Glorreiche Sammlung mit Morgenlichtwappen der Mythen"] = {
1243683,
},
["Tasche mit Morgenlichtwappen des Veteranen"] = {
1243685,
},
["Säckchen mit Morgenlichtwappen des Champions"] = {
1243686,
},
["Paket mit Morgenlichtwappen des Helden"] = {
1243687,
},
["Trank der Arkanistin"] = {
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
["Hängende Manakohlenpfanne sammeln"] = {
1243761,
},
["Small Test Memento"] = {
1243778,
},
["Parapoden von Azhiccar"] = {
1243818,
},
["Ruf des Waldläufergenerals"] = {
1243876,
},
["Nekrotische Hexweben"] = {
1243883,
},
["Kraft von Azeroth"] = {
1243903,
},
["Large Test Memento"] = {
1243906,
},
["Zangarpilzfläche sammeln"] = {
1243930,
},
["Gewölbte Holzbank sammeln"] = {
1243932,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Decor_Spool01.m2"] = {
1243934,
},
["Federkiel eintauchen"] = {
1243971,
},
["Rüstungsset des Waldjägers anwenden"] = {
1243975,
1243976,
},
["Rüstungsset des thalassischen Spähers anwenden"] = {
1243977,
1243978,
},
["Rüstungsset des Blutritters anwenden"] = {
1243979,
1243980,
},
["Federkiel des inspirierten Schreibers"] = {
1243994,
},
["Mördergassematerialien"] = {
1259297,
},
["Verzerrter Ernter der Schattenwache"] = {
1244007,
1246544,
},
["Chaotisches Nethertor"] = {
1244008,
1246837,
},
["Vorratskiste von K'aresh"] = {
1244013,
},
["Gewebtes Schicksal"] = {
1244029,
},
["Vorratskiste der Mittler"] = {
1244065,
},
["Raumkonsole"] = {
1244076,
},
["Astraler Stand"] = {
1244085,
},
["Überjustierte K'areshibrille"] = {
1244099,
},
["Kafapresse sammeln"] = {
1244104,
},
["Unsichtbarer Pfad des Phasenpirschers"] = {
1244113,
},
["Folianten der Schattenschmiedelist sammeln"] = {
1244117,
},
["Folianten der Pandarenweisheit sammeln"] = {
1244118,
},
["Folianten des Draeneiglaubens sammeln"] = {
1244119,
},
["Arbeitsnotizen des Schreibers sammeln"] = {
1244120,
},
["Gemälde \"Einladende Speisekammer\" sammeln"] = {
1244121,
},
["Gemälde \"Frucht des Arcan'dor\" sammeln"] = {
1244122,
},
["Gemälde \"Erhebt Eure Augen\" sammeln"] = {
1244123,
},
["Gemälde \"Gesunde Beschwörung\" sammeln"] = {
1244124,
},
["Gemälde \"Die Seerosen\" sammeln"] = {
1244125,
},
["Gemälde \"Zerbrochene Stufen\" sammeln"] = {
1244126,
},
["Gemälde \"Durch das Portal\" sammeln"] = {
1244127,
},
["Gemälde \"Lächelnde Sonnen\" sammeln"] = {
1244128,
},
["Gemälde \"Perspektive der Shu'halo\" sammeln"] = {
1244129,
},
["Gemälde \"Omen des Gezeitenweisen\" sammeln"] = {
1244130,
},
["Gemälde \"Schicksal allen Lebens\" sammeln"] = {
1244131,
},
["Folianten der Unverwüstlichkeit der Verlassenen sammeln"] = {
1244132,
},
["Gemälde \"Tee und Sünde\" sammeln"] = {
1244133,
},
["Gemälde \"Lichträcher\" sammeln"] = {
1244134,
},
["Offenen Folianten der Drachenhingabe sammeln"] = {
1244135,
},
["Folianten des verlorenen Drachen sammeln"] = {
1244136,
},
["Folianten der Erkenntnisse der Archäologischen Akademie sammeln"] = {
1244137,
},
["Aufzeichnungen des Schreibers der Kaheti sammeln"] = {
1244138,
},
["Folianten der Edikte der Irdenen sammeln"] = {
1244139,
},
["Breite lederbespannte Bank sammeln"] = {
1244140,
},
["Wandspiegel der Klingenschlucht sammeln"] = {
1244141,
},
["Wassertrog des Bauern sammeln"] = {
1244142,
},
["Heugefüllten stabilen Futtertrog sammeln"] = {
1244143,
},
["Gemeißelte Steinbank sammeln"] = {
1244144,
},
["[DNT] [AUTOGEN] Collect Plush Cushioned Chair - DO NOT USE - new asset coming"] = {
1244145,
},
["Stabile Kohlenpfanne sammeln"] = {
1244146,
},
["Straßenlaterne der Gründerspitze sammeln"] = {
1244147,
},
["Laternenmast der Gründerspitze sammeln"] = {
1244148,
},
["Stabilen Futtertrog sammeln"] = {
1244149,
},
["Collect [DNT] Unlit Tusked Sconce - DO NOT USE"] = {
1244150,
},
["Hauerbewehrte Hängeleuchte sammeln"] = {
1244151,
},
["Hornbewehrtes gebändertes Fass sammeln"] = {
1244152,
},
["Offenes hornbewehrtes gebändertes Fass sammeln"] = {
1244153,
},
["Lange Bank aus Orgrimmar sammeln"] = {
1244154,
},
["Grobe gebänderte Kiste sammeln"] = {
1244155,
},
["Offene grobe gebänderte Kiste sammeln"] = {
1244156,
},
["Ewige Macht synchronisieren"] = {
1244172,
},
["Tarnung des Phasentauchers"] = {
1244178,
},
["Ensemble: Bademode der Leerenbindung"] = {
1244197,
},
["Gesplitterter Funke des Sternenlichts"] = {
1244210,
},
["Donnergratelekk"] = {
1244247,
},
["Glutversengter Elekk"] = {
1244259,
},
["Leerengeschliffener Elekk"] = {
1244260,
},
["Legionsgeschmiedeter Elekk"] = {
1244261,
},
["Jademonument"] = {
1244268,
},
["Arsenal: Astrale Waffen"] = {
1244280,
},
["Fäulnis"] = {
1245051,
1245055,
1253222,
},
["Kleinen Holztisch mit Tischläufer sammeln"] = {
1244372,
},
["Kleinen stabilen Holztisch sammeln"] = {
1244373,
},
["Resonantes Epochenandenken"] = {
1244387,
},
["Perfektioniertes Epochenandenken"] = {
1244388,
},
["Augenglas des Essenzjägers"] = {
1244402,
},
["Manageschmiedete Ätherzelle"] = {
1244405,
},
["Symbiotische Äthergaze"] = {
1244406,
},
["Körperloser Essenzverschlinger"] = {
1244410,
1247205,
},
["Verzerrter Managrimmling"] = {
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
["Meisterlich gefertigten Pilzpflanztrog sammeln"] = {
1244426,
},
["Versiegelten Pilzkrug sammeln"] = {
1244427,
},
["Offenen Pilzkrug sammeln"] = {
1244428,
},
["Elegantes Sitzkissen sammeln"] = {
1244429,
},
["Ensemble: Azurblaues Gewand des Teufelsreiters"] = {
1244438,
},
["Ensemble: Mode des fanatischen Teufelsrasers"] = {
1244440,
},
["Ensemble: Höllenfeuergewand des Teufelshäschers"] = {
1244442,
},
["Ensemble: Arkanes Gewand des Teufelshäschers"] = {
1244445,
},
["Mushanklößchenstapel sammeln"] = {
1244573,
},
["Kleinen Stuhl aus Orgrimmar sammeln"] = {
1244574,
},
["Teller mit Drachenkebab sammeln"] = {
1244575,
},
["Teller mit gerösteter Flussbestie sammeln"] = {
1244576,
},
["Teller mit Blütenfrüchten aus Valdrakken sammeln"] = {
1244577,
},
["Teller mit Brüffelchrippchen sammeln"] = {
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
["Rustikalen Harandartopf sammeln"] = {
1244588,
},
["Leuchtenden Fäulnispilz sammeln"] = {
1244589,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Lighting_Brazier01_Unlit.m2"] = {
1244590,
},
["Vielversprechende Sporen"] = {
1244614,
},
["Elegante geschnitzte Tür sammeln"] = {
1244954,
},
["Elfisches Waldrebengerüst sammeln"] = {
1244955,
},
["Signalkohlenpfanne der Pandaren sammeln"] = {
1245016,
},
["Pult des Pandarengelehrten sammeln"] = {
1245017,
},
["Bücherregal des Pandarengelehrten sammeln"] = {
1245019,
},
["Räuchergefäß des Jadetempels sammeln"] = {
1245020,
},
["Apexistor sammeln"] = {
1245021,
},
["Sockel aus Dalaran sammeln"] = {
1245023,
},
["MUTTERs titanische Kohlenpfanne sammeln"] = {
1245024,
},
["Gefangenes Auge von N'Zoth sammeln"] = {
1245026,
},
["Bücherregal des Lehrensuchers sammeln"] = {
1245027,
},
["Pandarenspeisekammer sammeln"] = {
1245028,
},
["Verstandvernichtendes Odium"] = {
1245148,
1246378,
},
["Schauriges Streitross des kopflosen Reiters"] = {
1245197,
},
["Makabres Streitross des kopflosen Reiters"] = {
1245198,
},
["Brennendes Streitross des kopflosen Reiters"] = {
1245202,
},
["Geheiligtes Streitross des kopflosen Reiters"] = {
1245205,
},
["Eisentor des Drachenmals sammeln"] = {
1245211,
},
["Pandarensteinpfosten sammeln"] = {
1245212,
},
["Steinernen Pandarenlaternenmast sammeln"] = {
1245213,
},
["Drachen des Roten Kranichs sammeln"] = {
1245214,
},
["Hängende Papierlaternen sammeln"] = {
1245215,
},
["Glückbringende Hängelaterne sammeln"] = {
1245216,
},
["Kochtopf von Halbhügel sammeln"] = {
1245217,
},
["Brunnen aus Pel'zin sammeln"] = {
1245218,
},
["Bank des Gasthauses Zum Glücklichen Reisenden sammeln"] = {
1245220,
},
["Drachenbrunnen des Jadetempels sammeln"] = {
1245221,
},
["Sturmbräugebräufass sammeln"] = {
1245222,
},
["Pandarenheilerteppich sammeln"] = {
1245223,
},
["[DNT] [AUTOGEN] Collect Kun-Lai Lacquered Rickshaw - do not use - new asset"] = {
1245224,
},
["Sockel aus Katmogu sammeln"] = {
1245225,
},
["Kugel der Macht aus Katmogu sammeln"] = {
1245226,
},
["Zeitlosen Klößchenwagen sammeln"] = {
1245227,
},
["[DNT] [AUTOGEN] Collect Hanging Paper Lanterns - do not use - duplicate"] = {
1245228,
},
["Duellflagge der Allianz sammeln"] = {
1245229,
},
["Duellflagge der Horde sammeln"] = {
1245230,
},
["Schildwachenflagge der Silberschwingen sammeln"] = {
1245231,
},
["Flagge des Kriegshymnenklans sammeln"] = {
1245232,
},
["[DNT] [AUTOGEN] Collect Kyrian Spirit Healer - DO NOT USE - NPC tech not ready yet"] = {
1245233,
},
["Erdwühlerminenlore sammeln"] = {
1245234,
},
["Tiefbeutekristall sammeln"] = {
1245235,
},
["Deaktivierte Sphärenkanone der K'areshi sammeln"] = {
1245236,
},
["Pandarenkamin sammeln"] = {
1245237,
},
["Duellflagge des Herausforderers sammeln"] = {
1245253,
},
["Schlachtfeldbanner der Allianz sammeln"] = {
1245254,
},
["Verstärktes Allianzbanner sammeln"] = {
1245255,
},
["Schlachtfeldbanner der Horde sammeln"] = {
1245256,
},
["Verstärktes Hordebanner sammeln"] = {
1245257,
},
["Unangefochtenes Schlachtfeldbanner sammeln"] = {
1245258,
},
["Schlachtfeldflagge des Nethersturms sammeln"] = {
1245259,
},
["Ermächtigung des Berserkers sammeln"] = {
1245260,
},
["Rätselhaften lila Kristall sammeln"] = {
1245261,
},
["Ermächtigung des Heilers sammeln"] = {
1245262,
},
["Ermächtigung des Läufers sammeln"] = {
1245263,
},
["Bett des weisen Pandaren sammeln"] = {
1245264,
},
["Ermächtigung des Wächters sammeln"] = {
1245265,
},
["Chaotische Ermächtigung sammeln"] = {
1245266,
},
["Geheimnisvolle Ermächtigung sammeln"] = {
1245267,
},
["Zangarmarschenlaternenmast sammeln"] = {
1245268,
},
["Kleines Zangarpilzbeet sammeln"] = {
1245269,
},
["Robustes Zangarregal sammeln"] = {
1245270,
},
["Orangefarbenen Zangarmarschenbaum sammeln"] = {
1245272,
},
["Leuchtende Zangarpilzschale sammeln"] = {
1245273,
},
["Leuchtenden Zangarpilzbecher sammeln"] = {
1245274,
},
["Blauen Zangarmarschenbaum sammeln"] = {
1245275,
},
["Grünen Zangarmarschenbaum sammeln"] = {
1245276,
},
["Violetten Zangarmarschenbaum sammeln"] = {
1245277,
},
["Verdorrten Zangarmarschenbaum sammeln"] = {
1245278,
},
["Leuchtenden verdorrten Zangarmarschenbaum sammeln"] = {
1245279,
},
["Pulsierenden Zangarpilz sammeln"] = {
1245281,
},
["[DNT] [AUTOGEN] Collect Orange Spore Light - endeavor canceled (inside only)"] = {
1245282,
},
["[DNT] [AUTOGEN] Collect Spore Light - endeavor canceled (inside only)"] = {
1245283,
},
["Galaktisches leerenvernarbtes Banner sammeln"] = {
1245285,
},
["Geschmückter Greif von Nordaeron"] = {
1245357,
},
["Fluggreif des Hochschamanen"] = {
1245358,
},
["Glutgefiederter Hochlandgreif"] = {
1245359,
},
["Himmelsführer der Glutschwinge"] = {
1245361,
},
["Störrischer Brisenschreiter"] = {
1245370,
},
["K'areshileerenstein"] = {
1245440,
},
["Karmesinroter Leerenflieger"] = {
1245517,
},
["Kristallisierte Erinnerung"] = {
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
["Stand des Nachtgeborenenhändlers sammeln"] = {
1245601,
},
["Luxusschlafsofa von Suramar sammeln"] = {
1245603,
},
["Astraler Auerochse"] = {
1245604,
},
["Büchersammlung aus Suramar sammeln"] = {
1245605,
},
["Nachtgeborenenbank sammeln"] = {
1245606,
},
["Arkweintheke sammeln"] = {
1245607,
},
["Pigmente des Windes"] = {
1245621,
},
["Lackierte Pandarenkiste sammeln"] = {
1245655,
},
["Zelt vom Gipfel der Ruhe sammeln"] = {
1245656,
},
["Zeremonienglocke von Shaohao sammeln"] = {
1245657,
},
["Bombensporen"] = {
1245662,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Decor_Pillow01_Destroyed.m2"] = {
1245802,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Furniture_BeanBag01_Destroyed.m2"] = {
1245803,
},
["Ensemble: Schaurige Sammlung des Reiters"] = {
1245880,
},
["Laterne der Nachtgeborenen sammeln"] = {
1245894,
},
["Zaunpfahl aus Suramar sammeln"] = {
1245895,
},
["Wandleuchte aus Suramar sammeln"] = {
1245896,
},
["Sitzplatz der Shal'dorei sammeln"] = {
1245897,
},
["Großen traditionellen Teppich der Shal'dorei sammeln"] = {
1245898,
},
["Verzierten Tisch aus Suramar sammeln"] = {
1245899,
},
["Verzierten Tisch aus Suramar mit Tischläufer sammeln"] = {
1245900,
},
["Quadratischen Tisch aus Suramar sammeln"] = {
1245901,
},
["Quadratischen Tisch aus Suramar mit Tischläufer sammeln"] = {
1245902,
},
["Kleinen Tisch aus Suramar mit Tischläufer sammeln"] = {
1245903,
},
["Juwelierstisch der Nachtgeborenen sammeln"] = {
1245904,
},
["Traditionellen Teppich der Shal'dorei sammeln"] = {
1245905,
},
["Runden Teppich der Shal'dorei sammeln"] = {
1245906,
},
["Wandregal der Nachtgeborenen sammeln"] = {
1245907,
},
["Zaun aus Suramar sammeln"] = {
1245908,
},
["Eindämmungszelle aus Suramar sammeln"] = {
1245909,
},
["Straßenlaterne aus Suramar sammeln"] = {
1245910,
},
["Vorratstruhe aus Suramar sammeln"] = {
1245912,
},
["Dornische Stein- und Käseplatte"] = {
1245993,
},
["Ensemble: Makabre Sammlung des Reiters"] = {
1246036,
},
["Ensemble: Brennende Sammlung des Reiters"] = {
1246039,
},
["Ensemble: Geheiligte Sammlung des Reiters"] = {
1246041,
},
["Fenster aus Suramar sammeln"] = {
1246069,
},
["Offenes Zelt der Shal'dorei sammeln"] = {
1246070,
},
["Skelettdrachenkopf der Volltrefferhütte sammeln"] = {
1246075,
},
["Kühnglut"] = {
1246166,
},
["Zielattrappe der Pandaren sammeln"] = {
1246181,
},
["Traditionellen Braufestkrug sammeln"] = {
1246265,
},
["Zielattrappe der Venthyr sammeln"] = {
1246266,
},
["Drakonischen Steintisch sammeln"] = {
1246267,
},
["Fünfeckigen Steintisch sammeln"] = {
1246268,
},
["Wandleuchte aus Valdrakken sammeln"] = {
1246269,
},
["Gebändertes Fass aus Valdrakken sammeln"] = {
1246270,
},
["Vorratstruhe aus Valdrakken sammeln"] = {
1246271,
},
["Lange Vorratstruhe aus Valdrakken sammeln"] = {
1246272,
},
["Zaun aus Valdrakken sammeln"] = {
1246273,
},
["Zaunpfahl aus Valdrakken sammeln"] = {
1246274,
},
["Grüne Vase aus Valdrakken sammeln"] = {
1246275,
},
["Gartenbrunnen aus Valdrakken sammeln"] = {
1246276,
},
["Teleskop aus Thaldraszus sammeln"] = {
1246277,
},
["Drakonisches Nistbett sammeln"] = {
1246278,
},
["Collect [DNT] Valdrakken Bookcase - DO NOT USE - newer asset in place"] = {
1246279,
},
["Kronleuchter aus Valdrakken sammeln"] = {
1246280,
},
["Folianten des fleißigen Dracthyrs sammeln"] = {
1246281,
},
["Literatur des blauen Drachenschwarms sammeln"] = {
1246282,
},
["Literatur des grünen Drachenschwarms sammeln"] = {
1246283,
},
["Literatur des roten Drachenschwarms sammeln"] = {
1246284,
},
["Runden drakonischen Teppich sammeln"] = {
1246285,
},
["Nicht tödlichen Einarmigen Banditen sammeln"] = {
1246286,
},
["[DNT] [AUTOGEN] Collect DuelingFlag_HousingProp.m2 - DO NOT USE - tester asset"] = {
1246287,
},
["Den großen Hort sammeln"] = {
1246288,
},
["Portal zur Verdammnis sammeln"] = {
1246289,
},
["Meddy beschwören"] = {
1246335,
},
["Arsenal: Verwitterte Ausrüstung des Schattenhammers"] = {
1246619,
},
["Heilfläschchen"] = {
1246659,
},
["Fokustrank"] = {
1246673,
},
["Trank des Wissens"] = {
1246679,
},
["Energietrank"] = {
1319562,
},
["Verderbnis messen"] = {
1246762,
},
["Lagertisch der Klingenschlucht sammeln"] = {
1246777,
},
["Azurblauer Leerenflieger"] = {
1246781,
},
["Gewandung des Lichtschreiters"] = {
1246785,
},
["Juwelenbesetzte Lyra der Sin'dorei"] = {
1246891,
},
["Funkelnde Hochgeborenenstatue"] = {
1246892,
},
["Nachbildung: Wandbild der Haranir"] = {
1246893,
},
["Leuchtendes Stundenglas der Sin'dorei"] = {
1246894,
},
["Belebte Hacke der Sin'dorei"] = {
1246902,
},
["Postarchiv der Ren'dorei"] = {
1246903,
},
["Belebter Hammer der Sin'dorei"] = {
1246906,
},
["Verzauberter Foliant thalassischer Magie"] = {
1246907,
},
["Wurzelflammenlagerfeuer"] = {
1246908,
},
["Thalassischer Sonnenwein mit Selbstausschank"] = {
1246909,
},
["Schickes Kissen aus Silbermond"] = {
1246919,
},
["Ensemble: Zeremonielle Sammlung von Bronzebart"] = {
1246924,
},
["Ensemble: Zeremonielle Sammlung des Sprechers"] = {
1246928,
},
["Satteltasche des Leerenschreiters"] = {
1246929,
},
["Himmelbett der Haranir"] = {
1246939,
},
["Einfacher Tisch der Haranir"] = {
1246940,
},
["Bestickter Haranirteppich"] = {
1246941,
},
["Robuster Haranirstuhl"] = {
1246942,
},
["Vornehmes Lederkissen der Haranir"] = {
1246943,
},
["Ensemble: Zeremonielle Sammlung von Wildhammer"] = {
1246946,
},
["Ensemble: Zeremonielle Sammlung des Dunkeleisens"] = {
1246951,
},
["Umbralessentia"] = {
1246966,
},
["Schließkiste aus Sturmwind sammeln"] = {
1246969,
},
["Großen Holztisch aus Sturmwind sammeln"] = {
1246970,
},
["Holzbank aus Sturmwind sammeln"] = {
1246971,
},
["Holzhocker aus Sturmwind sammeln"] = {
1246972,
},
["Holztisch aus Sturmwind sammeln"] = {
1246973,
},
["Felsbrocken mit runder Oberfläche sammeln"] = {
1246974,
},
["Flachen Felsbrocken sammeln"] = {
1246975,
},
["Hügelfelsbrocken sammeln"] = {
1246976,
},
["Wegweiser der Gründerspitze sammeln"] = {
1247068,
},
["Ziergleve der Kaldorei sammeln"] = {
1247069,
},
["Grummel-Kafaraffinerie sammeln"] = {
1247070,
1262463,
},
["Grummelzelt sammeln"] = {
1247071,
},
["Stapel Kafatassen sammeln"] = {
1247072,
},
["Kafasahnekännchen sammeln"] = {
1247073,
1262469,
},
["Aufsteller des Zauberkastens sammeln"] = {
1247074,
1262470,
},
["Dalaran-Kafatisch sammeln"] = {
1247075,
1262474,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Structure_Statue02.m2"] = {
1247076,
},
["Stasispylon"] = {
1247083,
},
["Von Schatten umhüllt"] = {
1247091,
},
["Geschenk des Technomanten"] = {
1247093,
},
["Trommel der erneuerten Bande"] = {
1247311,
},
["Fassständer aus Sturmwind sammeln"] = {
1247323,
},
["Geflochtenen Korb aus Westfall sammeln"] = {
1247324,
},
["Pavillon aus Sturmwind sammeln"] = {
1247325,
},
["Rankgerüst und Becken aus Sturmwind sammeln"] = {
1247326,
},
["Bewachsenen Torbogen aus Sturmwind sammeln"] = {
1247327,
},
["Hölzernes Plumpsklo sammeln"] = {
1247328,
},
["Regal des Kaldoreischreibers sammeln"] = {
1247329,
},
["Grillparty-Lagerfeuer sammeln"] = {
1247331,
},
["Sukkulente Palme der Klingenschlucht sammeln"] = {
1247332,
},
["Kampfkaktus der Klingenschlucht sammeln"] = {
1247333,
},
["Steppenläufer der Klingenschlucht sammeln"] = {
1247334,
},
["Palme der Klingenschlucht sammeln"] = {
1247335,
},
["Blaubeerbusch aus Nagrand sammeln"] = {
1247336,
},
["Funkienbusch des Brachlands sammeln"] = {
1247337,
},
["Feuerspeerbaum aus Azshara sammeln"] = {
1247338,
},
["Zähe Grasfläche der Klingenschlucht sammeln"] = {
1247339,
},
["Blühenden Kaktus aus Durotar sammeln"] = {
1247340,
},
["Akazie der Klingenschlucht sammeln"] = {
1247341,
},
["Ninarupa aus Elwynn sammeln"] = {
1247342,
},
["Gobbaum der Klingenschlucht sammeln"] = {
1247343,
},
["Sommerastern sammeln"] = {
1247344,
},
["Rosafarbenes Klingenschluchtkraut sammeln"] = {
1247345,
},
["Düsterrose sammeln"] = {
1247346,
},
["Dämmerbeerenbusch sammeln"] = {
1247347,
},
["Schattengebüsch des Dämmerwalds sammeln"] = {
1247348,
},
["Kriechenden Gitterefeu sammeln"] = {
1247349,
},
["Maulbeerbusch des Dämmerwalds sammeln"] = {
1247350,
},
["Geisterblüte sammeln"] = {
1247351,
},
["Rosafarbene gilnearische Rose sammeln"] = {
1247352,
},
["Morgenrotbusch aus Silbermond sammeln"] = {
1247353,
},
["Blühende Grünfläche der Gründerspitze sammeln"] = {
1247354,
},
["Herbstlaubhaufen sammeln"] = {
1247355,
},
["Jungen Kastanienbaum sammeln"] = {
1247356,
},
["Flammengebüsch der Klingenschlucht sammeln"] = {
1247357,
},
["Drakonischen Gedenkstein sammeln"] = {
1247358,
},
["Großen Spiegel des Drachen sammeln"] = {
1247359,
},
["Steinhocker aus Valdrakken sammeln"] = {
1247360,
},
["Goldenen Thron aus Valdrakken sammeln"] = {
1247361,
},
["Teeservice des eleganten Dracthyrs sammeln"] = {
1247362,
},
["Drachenhorttruhe sammeln"] = {
1247363,
},
["Marktzelt aus Valdrakken sammeln"] = {
1247364,
},
["Elfische Holztruhe sammeln"] = {
1247365,
},
["Werkbank aus Sturmwind sammeln"] = {
1247389,
},
["Schreiberpult aus Nordhain sammeln"] = {
1247390,
},
["Juwelierszelt sammeln"] = {
1247391,
},
["Hölzerne Hundehütte sammeln"] = {
1247392,
},
["Bett des Allianzsoldaten sammeln"] = {
1247393,
},
["Händlerwagen aus Sturmwind sammeln"] = {
1247394,
},
["Kühnlohe"] = {
1247422,
},
["Erneuerter kritischer Trefferwert"] = {
1247568,
},
["Erneuertes Tempo"] = {
1247569,
},
["Erneuerte Meisterschaft"] = {
1247570,
},
["Erneuerte Vielseitigkeit"] = {
1247571,
},
["[DNT] Freedom"] = {
1247603,
},
["Shadras Geschenk"] = {
1247624,
},
["Stern im Glas"] = {
1247681,
},
["Entspannenden goblinischen Strandstuhl mit Getränkehalter sammeln"] = {
1247660,
},
["Hocker von Amirdrassil sammeln"] = {
1247661,
},
["Bomber des Braufests"] = {
1247662,
},
["Hübsches elfisches Regal sammeln"] = {
1247666,
},
["Kunstfertige Teleportfalle"] = {
1247687,
},
["Ensemble: Plattenrüstung des leerenvernarbten Hauptmanns"] = {
1247748,
},
["Ensemble: Schlachtrüstung des leerenvernarbten Hetzers"] = {
1247749,
},
["Ensemble: Tracht der leerenvernarbten Klinge"] = {
1247750,
},
["Ensemble: Wickel des leerenvernarbten Sehers"] = {
1247751,
},
["Ensemble: Bündel astraler Umhänge"] = {
1247772,
},
["Ensemble: K'areshibänder-Vorrat"] = {
1247776,
},
["Ensemble: Astrale Schärpensammlung"] = {
1247779,
},
["Zaun aus Elwynn sammeln"] = {
1247780,
},
["Zaunpfahl aus Elwynn sammeln"] = {
1247781,
},
["Essenswagen aus Goldhain sammeln"] = {
1247782,
},
["Kerzenhalter des Städtewanderers sammeln"] = {
1247783,
},
["Fass aus Nordhain sammeln"] = {
1247784,
},
["Hölzerne Vorratstruhe sammeln"] = {
1247785,
},
["Zeichentisch des Architekten sammeln"] = {
1247786,
},
["Waffenständer aus Sturmwind sammeln"] = {
1247787,
},
["Grasfläche von Elwynn sammeln"] = {
1247788,
},
["Grasfleck von Elwynn sammeln"] = {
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
["Präparierten Schaufelhauerkopf von Nesingwary sammeln"] = {
1247793,
},
["Präparierten Elchkopf von Nesingwary sammeln"] = {
1247794,
},
["Leerenverderbten Rundbau sammeln"] = {
1247795,
},
["Groben Holzstuhl sammeln"] = {
1247796,
},
["Kleine Grasfläche von Elwynn sammeln"] = {
1247797,
},
["Goldwolkenschlangen-Schatztruhe sammeln"] = {
1248037,
},
["Waffenständer der Fünf Sonnenaufgänge sammeln"] = {
1248039,
},
["Geräucherten Fisch vom Schrein der Fünf Sonnenaufgänge sammeln"] = {
1248040,
},
["Eintopfwagen der Familie Eisentatz sammeln"] = {
1248041,
},
["Eiserne Blendlaterne sammeln"] = {
1248042,
},
["Laternenmast aus Sturmwind sammeln"] = {
1248043,
},
["Nachbildung: Teufelsblutaltar sammeln"] = {
1248044,
},
["[DNT] [AUTOGEN] Collect Dreadscar Battle Planning Map - do not use - new asset"] = {
1248045,
},
["Planungstisch der Fünf Sonnenaufgänge sammeln"] = {
1248046,
},
["Banner der Schwarzen Ernte sammeln"] = {
1248047,
},
["Prachtgewand des Salzmantelfreibeuters"] = {
1248104,
},
["Netherverzerrter Setzling"] = {
1248307,
},
["Faser herausziehen"] = {
1248106,
},
["Klostergong sammeln"] = {
1248166,
},
["Bücherregal der Schreckensnarbe sammeln"] = {
1248167,
},
["Podium der Schreckensnarbe sammeln"] = {
1248168,
},
["Zornige Tikimaske sammeln"] = {
1248176,
},
["Geheimnisvolle Voodoomaske sammeln"] = {
1248177,
},
["Geistberührte Amanimaske sammeln"] = {
1248178,
},
["Tisch aus kosmischer Leere sammeln"] = {
1248179,
},
["Funkelnde Hochgeborenenstatue sammeln"] = {
1248180,
},
["Ensemble: Flügeltücher der Hohlwache"] = {
1248215,
},
["Ensemble: Boshafte Teufelsdecke des Aschenhunds"] = {
1248220,
},
["Ensemble: Federn der Adlermutter"] = {
1248221,
},
["Ensemble: Makellose Runenumhänge des Zauberwebers"] = {
1248223,
},
["Ensemble: Tücher des mitternächtlichen Herolds"] = {
1248224,
},
["Ensemble: Vergängliche Brillanz des Weissagers"] = {
1248225,
},
["Ensemble: Brise des gefallenen Sturms"] = {
1248226,
},
["Ensemble: Vergoldete Umhänge des schillernden Bataillons"] = {
1248228,
},
["Ensemble: Erinnerungen an einen sterbenden Stern"] = {
1248230,
},
["Ensemble: Umhänge der plötzlichen Finsternis"] = {
1248231,
},
["Ensemble: Schals des kanalisierten Zorns"] = {
1248232,
},
["Ensemble: Allsehender Wahnsinn des Inquisitors"] = {
1248233,
},
["Ensemble: Umhänge der lebenden Waffe"] = {
1248234,
},
["Gewandung des Leerenschreiters"] = {
1248235,
},
["Hängende Taurenkohlenpfanne sammeln"] = {
1248238,
},
["Spitzenhorn der Kalu'ak"] = {
1248309,
},
["Ensemble: Gewandung des ungebundenen Sehers"] = {
1248310,
},
["Ensemble: Kluft der ungebundenen Klinge"] = {
1248311,
},
["Ensemble: Ausrüstung des ungebundenen Schlägers"] = {
1248312,
},
["Ensemble: Plattenharnisch des ungebundenen Hauptmanns"] = {
1248313,
},
["Sonnensystemmodell der Schwarzen Ernte sammeln"] = {
1248330,
},
["Rauchwandleuchte sammeln"] = {
1248448,
},
["Schriftrolle des Tempels von Zin-Malor"] = {
1248495,
},
["Astre ein Zeichen geben"] = {
1248496,
},
["Bodenlose Tasche voller Entropie"] = {
1248507,
},
["Bronzedrachenfeiertitel: Enthusiast von Khaz Algar"] = {
1248520,
},
["Stabiles Fass der Ren'dorei"] = {
1248619,
},
["Erholsame Bronzebank"] = {
1248620,
},
["Schwebender leerenberührter Foliant"] = {
1248621,
},
["Heimeliges Regal der Sin'dorei"] = {
1248622,
},
["Federkiel des lebhaften Komponisten"] = {
1248623,
},
["Offene Schriftrolle der Sin'dorei"] = {
1248624,
},
["Vergoldetes Buch von Immersang"] = {
1248625,
},
["Phönixfederkiel der Sin'dorei"] = {
1248626,
},
["Heimelige Wandregale"] = {
1248627,
},
["Wild hängende Schriftrolle"] = {
1248628,
},
["Wegweiser von Harandar"] = {
1248630,
},
["Prächtiges turmhohes Bücherregal"] = {
1248631,
},
["Kopfputz zusammenstellen"] = {
1248651,
},
["Geisterausrüstung"] = {
1263310,
},
["Stoß Chronogesuche"] = {
1248769,
},
["Ensemble: Abgetragene Gewandung des Schattenhammerkultisten"] = {
1248993,
},
["Zauberstab der schrumpfenden Proportionen"] = {
1248999,
},
["Nachbildung: Verfluchte Schmiede der Nathrezim sammeln"] = {
1249083,
},
["Nachbildung: Die Schmiede von Odyn sammeln"] = {
1249084,
},
["Glevenständer der Illidari sammeln"] = {
1249085,
},
["Kohlenpfanne der Himmelsfeste sammeln"] = {
1249086,
},
["Kriegskarte der Himmelsfeste sammeln"] = {
1249087,
},
["Banner der Illidari sammeln"] = {
1249088,
},
["Schädelwache der Illidari sammeln"] = {
1249089,
},
["Banner der Valarjar sammeln"] = {
1249090,
},
["Partyfass der Valarjar sammeln"] = {
1249091,
},
["Schildwall der Valarjar sammeln"] = {
1249092,
},
["[DNT] Turn Snapdragons"] = {
1249137,
},
["Schriftrolle der Macht"] = {
1249178,
},
["Späherkarte der Teufelshammer sammeln"] = {
1249218,
},
["Räuchergefäß des Bewahrers sammeln"] = {
1249225,
},
["Waffenständer der Dracthyr sammeln"] = {
1249226,
},
["Eleganten Teppich des Rufers sammeln"] = {
1249227,
},
["Opalbanner des Verstärkers sammeln"] = {
1249228,
},
["Drakonischen Handwerkertisch sammeln"] = {
1249229,
},
["Windreiterhorst sammeln"] = {
1249231,
},
["Speergestell der Himmelsfeste sammeln"] = {
1249232,
},
["Elfischen Standspiegel sammeln"] = {
1249242,
},
["Statue eines andächtigen Sin'dorei sammeln"] = {
1249243,
},
["Dundun"] = {
1249256,
1298951,
},
["Nachbildung: Foliant der Dämonengeheimnisse sammeln"] = {
1249367,
},
["Abmachung: Kartell Zo"] = {
1249462,
1249463,
},
["Abmachung: Kartell Ba"] = {
1249465,
1249466,
},
["Abmachung: Kartell Om"] = {
1249467,
1249468,
},
["Freudenzauber - Astrale"] = {
1249469,
},
["Kartelltransmorpher"] = {
1249473,
},
["Schriftrolle der Elemente"] = {
1249538,
},
["Schriftrolle der Fluidität"] = {
1249541,
},
["Ensemble: Die Winterkollektion des Adligen"] = {
1249608,
},
["Ensemble: Die Winterkollektion des Seefahrers"] = {
1249611,
},
["Ensemble: Die Winterkollektion von Drustvar"] = {
1249614,
},
["Ensemble: Leerenberührte Winterkollektion"] = {
1249622,
},
["Vorratssack der Amani sammeln"] = {
1249653,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Crafting_Tool03.m2"] = {
1249654,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Storage_Barrel01.m2"] = {
1249655,
},
["Fungianisches Fass sammeln"] = {
1249656,
},
["Straßenschild der Gründerspitze sammeln"] = {
1249842,
},
["Orientierungsschild der Gründerspitze sammeln"] = {
1249843,
},
["Kohlenpfanne des Verwüsters sammeln"] = {
1249844,
},
["Vackpack [DNT]"] = {
1249861,
},
["Ensemble: Waldkleidung des Dorfbewohners"] = {
1250083,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Lighting_Lantern01.m2"] = {
1250086,
},
["Goldenes Willkommen der Sin'dorei sammeln"] = {
1250092,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Lighting_Lantern01_Unlit.m2"] = {
1250093,
},
["Ensemble: Küstenkleidung des Dorfbewohners"] = {
1250109,
},
["Ensemble: Landkleidung des Dorfbewohners"] = {
1250112,
},
["Ensemble: Stadtkleidung des Dorfbewohners"] = {
1250113,
},
["Kleinen Holzschemel sammeln"] = {
1250219,
},
["Hauerbewehrtes Waffenregal sammeln"] = {
1250220,
},
["Leere Badewanne aus Orgrimmar sammeln"] = {
1250221,
},
["Runenverzierten Widmungsstein sammeln"] = {
1250222,
},
["11.2 Delves - Fungarians01 - V04 - Pickup and Carry Object: Send Event (Hufton)"] = {
1250281,
},
["Walgeprüftes Spitzenhorn"] = {
1250285,
},
["Schollenschreiterspitzenhorn"] = {
1250287,
},
["Felsschreiterspitzenhorn"] = {
1250288,
},
["Waffenständer der Volltrefferhütte sammeln"] = {
1250326,
},
["Nachbildung: Foliant der Ahnen sammeln"] = {
1250327,
},
["Planungskarte der Schwarzen Klinge sammeln"] = {
1250328,
},
["Folianten der Schwarzen Klinge sammeln"] = {
1250329,
},
["Arbeitstisch aus Acherus sammeln"] = {
1250330,
},
["Waffenständer der Schwarzen Klinge sammeln"] = {
1250332,
},
["Gemälde \"Ewiges Herbstglück\" sammeln"] = {
1250343,
},
["Gemälde \"Herz von Quel'Thalas\" sammeln"] = {
1250344,
},
["Gemälde \"Zitadelle der unendlichen Leere\" sammeln"] = {
1250345,
},
["Gemälde \"Bollwerk des Waldes\" sammeln"] = {
1250346,
},
["Gemälde \"Das grüne Tiefendickicht\" sammeln"] = {
1250347,
},
["Nachbildung: Seelenschmiede von Acherus sammeln"] = {
1250348,
},
["Banner der Schwarzen Klinge sammeln"] = {
1250349,
1256817,
},
["Nachbildung: Altar der Ewigen Jagd sammeln"] = {
1250352,
},
["Bogenschießstand des Unsichtbaren Pfads sammeln"] = {
1250353,
},
["Nachbildung: Legenden der Jagd sammeln"] = {
1250354,
},
["Banner des Unsichtbaren Pfads sammeln"] = {
1250355,
},
["Blasenkriechling"] = {
1250360,
},
["Seidenkriecher"] = {
1250361,
},
["Düsterkröte"] = {
1250362,
},
["Schuppenschnuggler"] = {
1250363,
},
["Grünes Drachenfalkenjunges"] = {
1250365,
},
["Azurblauer Sporensegler"] = {
1250366,
},
["Lila Sumpfegel"] = {
1250367,
1267222,
},
["Grüner Sumpfegel"] = {
1250368,
},
["Schwarzes Schnappechsenjunges"] = {
1250369,
},
["Hellbraune Krötoffelquappe"] = {
1250371,
},
["Hellbrauner Hainkrabbler"] = {
1250373,
},
["Akiljunges"] = {
1250374,
},
["Kerze der Tirisgarde sammeln"] = {
1250389,
},
["Gefechtskarte der Tirisgarde sammeln"] = {
1250390,
},
["Kohlenpfanne der Tirisgarde sammeln"] = {
1250391,
},
["Banner der Traumweber sammeln"] = {
1250392,
},
["Ableger der Saat der Zeitalter sammeln"] = {
1250393,
},
["Gallgebundener Ur'zul"] = {
1250481,
},
["Geisterhafter Ur'zul"] = {
1250482,
},
["Glutschwingenhitzewelle"] = {
1250508,
},
["Kern der Lichtspitze"] = {
1250527,
},
["Fläschchen des Frachtbeförderers"] = {
1250533,
},
["Echo des Ewigfluchs"] = {
1250541,
},
["Siegel des Gedankendurchbohrers"] = {
1250546,
},
["Vollstreckungsmandat der Leere"] = {
1250557,
},
["Happus' krummer Haken"] = {
1254193,
1255379,
},
["Kroluks Kriegsbanner"] = {
1250563,
},
["Xathuux' letztes Brüllen"] = {
1250564,
},
["Nachbildung: Altar der Uralten Könige sammeln"] = {
1250570,
},
["Banner der Silbernen Hand sammeln"] = {
1250571,
},
["Flurteppich vom Sanktum des Lichts sammeln"] = {
1250572,
},
["Nachbildung: Buchband der Uralten Könige sammeln"] = {
1250573,
},
["Kandelaber vom Sanktum des Lichts sammeln"] = {
1250574,
},
["Denkmal für die Gefallenen der Silbernen Hand sammeln"] = {
1250575,
},
["Waffenständer der Silbernen Hand sammeln"] = {
1250576,
},
["Phasenverlorener Schieferrücken"] = {
1250578,
},
["Banner der Tirisgarde sammeln"] = {
1250579,
},
["Samen der verschlingenden Wildnis"] = {
1250580,
1259351,
},
["Geleereplikator"] = {
1250584,
},
["Bindende Flamme"] = {
1250587,
1283373,
},
["Permafrostbehälter"] = {
1250588,
},
["Kriechende Pest"] = {
1250589,
},
["Mykotische Medizin"] = {
1250591,
},
["Grabstein der Gründerspitze sammeln"] = {
1250592,
},
["Kleinen Grabstein der Gründerspitze sammeln"] = {
1250593,
},
["Großen Grabstein der Gründerspitze sammeln"] = {
1250594,
1250595,
},
["Flüstern des Dämmergespensts"] = {
1250596,
},
["Herz des Windes"] = {
1250599,
},
["Auge der ertränkenden Leere"] = {
1250601,
},
["Gefäß der Seelen"] = {
1250602,
},
["Setzling der Dämmerwurzel"] = {
1250604,
},
["Leerenbrunnen der Netherlichtkonklave sammeln"] = {
1250677,
},
["Sockel der Konklave sammeln"] = {
1250678,
},
["Lichtbrunnen des Netherlichts sammeln"] = {
1250679,
},
["Beschworenen Altar des Wächters sammeln"] = {
1250680,
},
["Folianten der Verderbten sammeln"] = {
1250681,
},
["Lady Marilins Arkweinreserve"] = {
1257884,
},
["Ewiger Nosh"] = {
1250721,
},
["Mit Lichtjoch versehen"] = {
1250731,
},
["Drache der Thorignir"] = {
1250740,
},
["Umarmung der Nacht"] = {
1250761,
},
["Thron des Vrykulfürsten sammeln"] = {
1250856,
},
["Holokommunikator der Legion sammeln"] = {
1250858,
},
["Hängende Teufelsstahlkette sammeln"] = {
1250859,
},
["Teufelsfackel der Legion sammeln"] = {
1250860,
},
["Verderbnisgrube sammeln"] = {
1250861,
},
["Teufelskohlenpfanne der Legion sammeln"] = {
1250862,
},
["Schlüsselsteinaffix hinzufügen: Ewigkeitsdämmerung"] = {
1250864,
},
["Schlüsselsteinaffix hinzufügen: Manifestierte Zeitwege"] = {
1250865,
},
["Schlüsselsteinaffix hinzufügen: Zwielichtreflexionen"] = {
1250866,
},
["Ruhestein des Zeitläufers"] = {
1250878,
},
["Leysteinbasilisk"] = {
1250879,
},
["Teufelsschieferbasilisk"] = {
1250880,
},
["Aquamarinbasilisk"] = {
1250881,
},
["Schreckenspirscher der Illidari"] = {
1250882,
},
["Seuchenpirscher der Illidari"] = {
1250884,
},
["Hochlandurhorn"] = {
1250886,
},
["Ensemble: Schulterschützer des Sehers der Ödnisbewohner"] = {
1250890,
},
["Ensemble: Uralte Umhänge der Reshii"] = {
1250891,
},
["Flugblatt werfen"] = {
1250893,
},
["Vertikale Teufelsstahlkette sammeln"] = {
1251031,
},
["Verbotene Gabel sammeln"] = {
1251048,
1262486,
},
["Folterbank der Legion sammeln"] = {
1251177,
},
["Teufelsfackel des Eredarlords sammeln"] = {
1251178,
},
["Hauerbewehrten Lederwandteppich sammeln"] = {
1251179,
},
["Bannerpelz der Klingenschlucht sammeln"] = {
1251180,
},
["Altar der Verderbten Flammen sammeln"] = {
1251181,
},
["Drakonischen Metallarbeiteramboss sammeln"] = {
1251182,
},
["Nachbildung von Grathardormus Hammer sammeln"] = {
1251184,
},
["Gießkanne des grünen Daumens sammeln"] = {
1251185,
1262485,
},
["Drakonisches Auktionatorpult sammeln"] = {
1251186,
1262487,
},
["Obsidianwächterwimpel sammeln"] = {
1251187,
1262488,
},
["Dunkelkrallenwimpel sammeln"] = {
1251188,
},
["Geröstete Geißbockhaxe sammeln"] = {
1251189,
1262489,
},
["Drakonischen Händlerwagen sammeln"] = {
1251190,
1262490,
},
["Waage des Kunsthandwerkers sammeln"] = {
1251191,
},
["Kriegshortlehrkristall sammeln"] = {
1251192,
1262491,
},
["Uralte Weyrnvorrichtung sammeln"] = {
1251193,
},
["Baumspitzenhochbergadler"] = {
1251255,
},
["Leyfrostmanasäbler"] = {
1251257,
},
["Schlüsselsteinaffix hinzufügen: Tyrannisch verstärkt"] = {
1251259,
},
["Nachtbrunnenmanasäbler"] = {
1251264,
},
["Arkbeerenmanasäbler"] = {
1251265,
},
["Teufelsvernarbter Manarochen"] = {
1251279,
},
["Blutreißermanarochen"] = {
1251281,
},
["Albinomanarochen"] = {
1251283,
},
["Leuchtender Manarochen"] = {
1251284,
},
["Zwielichtrenner"] = {
1251295,
},
["Goldener Sonnenrenner"] = {
1251297,
},
["Türkisrenner"] = {
1251298,
},
["Düsternisalptraum"] = {
1251300,
},
["Knochenross des Triumphs"] = {
1251305,
},
["Knochenross des Blutvergießens"] = {
1251307,
},
["Knochenross der Seuche"] = {
1251309,
},
["Knochenross des Vergessens"] = {
1251311,
},
["Sichtblende aus Silbermond sammeln"] = {
1251353,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Decor_Screen02.m2"] = {
1251354,
},
["Purpurrote Lichtholzsichtblende sammeln"] = {
1251355,
},
["Langhörniger Zobeltalbuk"] = {
1251396,
},
["Granatfarbener Ruinprescher"] = {
1251397,
},
["Langhörniger Karghuftalbuk"] = {
1251398,
},
["Langhörniger Argustalbuk"] = {
1251399,
},
["Langhörniger Berylltalbuk"] = {
1251400,
},
["Sonnenfeder der Amani"] = {
1251433,
},
["Schrank des ungekrönten Apothekers sammeln"] = {
1251442,
},
["Vorräte des ungekrönten Apothekers sammeln"] = {
1251443,
},
["Banner der Ungekrönten sammeln"] = {
1251444,
},
["Planungstisch der Ungekrönten sammeln"] = {
1251445,
},
["Nachbildung: Tiegel der Ungekrönten sammeln"] = {
1251446,
},
["Gestohlene Kopie der Blutchronik sammeln"] = {
1251447,
},
["Banner der Netherlichtkonklave sammeln"] = {
1251449,
},
["Nachbildung: Altar des Lichts und Schattens sammeln"] = {
1251450,
},
["Nachbildung: Wort der Konklave sammeln"] = {
1251451,
},
["Schriftrolle der Konklave sammeln"] = {
1251452,
},
["Gerüst des üppigen Gartens sammeln"] = {
1251453,
},
["Farbenfrohes pilziges Ei sammeln"] = {
1251454,
},
["Farbenfrohes getupftes Ei sammeln"] = {
1251455,
},
["Farbenfrohes gestreiftes Ei sammeln"] = {
1251456,
},
["Frühlingsblütendeckenlicht sammeln"] = {
1251457,
},
["Frühlingsblütenregal sammeln"] = {
1251458,
},
["Energie der Sonne"] = {
1251504,
},
["Naloki"] = {
1251593,
},
["Karminrote Kristallsäule sammeln"] = {
1251604,
},
["Karminroten Kristallkern sammeln"] = {
1251605,
},
["Karminrotes Kristallfragment sammeln"] = {
1251606,
},
["Windrufer der Amani"] = {
1251630,
},
["Ensemble: Waldkollektion des Dorfbewohners"] = {
1251631,
},
["Ensemble: Küstenkollektion des Dorfbewohners"] = {
1251633,
},
["Ensemble: Landkollektion des Dorfbewohners"] = {
1251635,
},
["Ensemble: Stadtkollektion des Dorfbewohners"] = {
1251636,
},
["Drakonische Handwerkerschmiede sammeln"] = {
1251637,
},
["Kleinen Bartisch der Klingenschlucht sammeln"] = {
1251638,
},
["Elementaraltar des Mahlstroms sammeln"] = {
1251639,
},
["Nachbildung: Worte zu Wind und Erde sammeln"] = {
1251640,
},
["Sockel der Weisheit des Mahlstroms sammeln"] = {
1251641,
},
["Felle des Scharfsehers sammeln"] = {
1251642,
},
["Banner des Mahlstroms sammeln"] = {
1251643,
},
["Seide entziehen"] = {
1251647,
},
["Gehörnte Hängeleuchte sammeln"] = {
1251656,
},
["Hochlandputer"] = {
1251680,
},
["Skurriler Truthahn"] = {
1251685,
},
["Auberginefarbener Kriegstruthahn"] = {
1251689,
},
["Preisgekrönter Truthahn"] = {
1251690,
},
["Frostfallhaingleiter"] = {
1251697,
},
["Violetter Manawyrm"] = {
1251746,
},
["Zunderpuschelhaingleiter"] = {
1251762,
},
["Düsterzweighaingleiter"] = {
1251764,
},
["Blütenasthaingleiter"] = {
1251765,
},
["Blauer Manawyrm"] = {
1251770,
},
["Zorniger Manawyrm"] = {
1251771,
},
["Leerenmanawyrm"] = {
1251782,
},
["Standarte der Kompanie des Lichts"] = {
1251817,
},
["Herz des uralten Hungers"] = {
1251822,
},
["Akil'zons Aufwind"] = {
1251827,
},
["Bemalte Holzreste sammeln"] = {
1251879,
},
["Haufen bemalter Holzreste sammeln"] = {
1251880,
},
["Cenarischen Torbogen sammeln"] = {
1251881,
},
["Späherkarte des Irdenen Rings sammeln"] = {
1251882,
},
["Mahlstromglockenspiel sammeln"] = {
1251884,
},
["Ensemble: Stoffrüstung des geschmiedeten Kriegstreibers"] = {
1251895,
},
["Ensemble: Lederrüstung des geschmiedeten Kriegstreibers"] = {
1251896,
},
["Ensemble: Kettenrüstung des geschmiedeten Kriegstreibers"] = {
1251897,
},
["Ensemble: Plattenrüstung des geschmiedeten Kriegstreibers"] = {
1251898,
},
["Arsenal: Waffen des geschmiedeten Kriegstreibers"] = {
1251899,
},
["Reiserucksack aus Bel'ameth sammeln"] = {
1251901,
},
["Leersteinbarriere"] = {
1251903,
},
["Smararrrgl"] = {
1251934,
},
["Einen Toast ausbringen"] = {
1251943,
},
["Leersteinabschirmung"] = {
1251983,
},
["Ensemble: Stoffrüstung des geachteten Kriegstreibers"] = {
1252052,
},
["Ensemble: Lederrüstung des geachteten Kriegstreibers"] = {
1252055,
},
["Ensemble: Kettenrüstung des geachteten Kriegstreibers"] = {
1252056,
},
["Ensemble: Plattenrüstung des geachteten Kriegstreibers"] = {
1252057,
},
["Arsenal: Waffen des geachteten Kriegstreibers"] = {
1252059,
},
["Ensemble: Stoffrüstung des astralen Kriegstreibers"] = {
1252066,
},
["Ensemble: Lederrüstung des astralen Kriegstreibers"] = {
1252068,
},
["Ensemble: Kettenrüstung des astralen Kriegstreibers"] = {
1252069,
},
["Ensemble: Plattenrüstung des astralen Kriegstreibers"] = {
1252070,
},
["Arsenal: Waffen des astralen Kriegstreibers"] = {
1252071,
},
["Ensemble: Gezeitengetränkte Schlachtrüstung"] = {
1252090,
},
["Verzehrungsmal"] = {
1252114,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Structure_Statue01_Mirrored.m2"] = {
1252150,
},
["Magischer Haustierklicker"] = {
1252228,
},
["Offenen Schattenmondschuppen sammeln"] = {
1252380,
},
["Draenischen Zaunpfahl sammeln"] = {
1252381,
},
["Draenisches Sitzkissen sammeln"] = {
1252382,
},
["Pandarischen Holzwagen sammeln"] = {
1252384,
1262462,
},
["Kafabecher des Kommandanten sammeln"] = {
1252385,
1262467,
},
["Kafabecher aus Keramik sammeln"] = {
1252386,
},
["Kafamühle aus Dalaran sammeln"] = {
1252387,
1262471,
},
["Besticktes Zelt aus Embaari sammeln"] = {
1252395,
},
["Draenischen Holztisch sammeln"] = {
1252396,
},
["Quadratischen Draeneitisch sammeln"] = {
1252397,
},
["Schattenmondgewächshaus sammeln"] = {
1252398,
},
["Draenisches Holzwandregal sammeln"] = {
1252399,
},
["Arsenalständer aus Elodor sammeln"] = {
1252400,
},
["Teleskop des Draeneisternguckers sammeln"] = {
1252401,
},
["Draenethystlaterne sammeln"] = {
1252402,
},
["Mosaik \"Aufkeimende Hoffnung\" sammeln"] = {
1252403,
},
["Kleinen Brunnen aus Karabor sammeln"] = {
1252441,
},
["Mondgesegnetes Fass sammeln"] = {
1252442,
},
["Draenisches Becken sammeln"] = {
1252443,
},
["Azurdrachenfeuer"] = {
1252638,
},
["Liege aus Telredor sammeln"] = {
1252639,
},
["Kochgrill der Klingenschlucht sammeln"] = {
1252640,
},
["Runden Teppich von Argus sammeln"] = {
1252647,
},
["Rankgerüst des Draeneibauern sammeln"] = {
1252648,
},
["Draenischen Zaun sammeln"] = {
1252649,
},
["Emblem des Segens der Naaru sammeln"] = {
1252651,
},
["Draenethystwandleuchte sammeln"] = {
1252652,
},
["Große Draenethystlampe sammeln"] = {
1252653,
},
["Foliant des Kampftrainings"] = {
1252671,
1253373,
},
["Illegaler kosmischer Emitter"] = {
1252831,
},
["Biologischer Sauger"] = {
1252797,
},
["Platzendes Beutebündel"] = {
1252822,
},
["Kommandokarte des Netherlichts sammeln"] = {
1252835,
},
["Hauerbewehrten Waffenständer sammeln"] = {
1252836,
},
["Zackiges Rankgerüst aus Orgrimmar sammeln"] = {
1252839,
},
["Lederbespannte Bank sammeln"] = {
1252840,
},
["Argentumhaustiere erlernen"] = {
1252847,
},
["Draenische Schmiede sammeln"] = {
1252870,
},
["Draenethystlaternenmast sammeln"] = {
1252915,
},
["Großen Brunnen aus Karabor sammeln"] = {
1252916,
},
["Draenethystlichterkette sammeln"] = {
1252917,
},
["Leere Reliktkiste"] = {
1253042,
},
["Kiste durchsuchen"] = {
1253043,
},
["Schildwache Mondschwinges Blick sammeln"] = {
1253095,
},
["Teufelsbrunnen sammeln"] = {
1253096,
},
["Verdorrte Harzraptorpfote"] = {
1253110,
},
["Verlorener Götze der Hash'ey"] = {
1253111,
},
["Waldwakrapuku"] = {
1253112,
},
["Buchband des Leerenschnitters"] = {
1253113,
},
["Ewig zerfallender Leerenriss"] = {
1253114,
},
["Versiegelte Chaosurne"] = {
1253115,
},
["Geschenk des Lichts"] = {
1253116,
},
["Geweihter Kelch"] = {
1253117,
1259988,
},
["Entweihter Kelch"] = {
1253118,
},
["Weihe des heiligen Vergelters"] = {
1253119,
},
["Andenken des ruhmreichen Kreuzfahrers"] = {
1253120,
},
["Sporenfreisetzungsapparat"] = {
1253121,
},
["Gris-Gris der Zuversicht"] = {
1253122,
},
["Kastanienbrauner Renner"] = {
1253129,
},
["Schwefelrenner"] = {
1253130,
},
["Instabile Sprengvorrichtung"] = {
1253133,
},
["Testdekoration sammeln"] = {
1253273,
},
["Areyns Elrendar Rouge"] = {
1257863,
},
["Sheris lachender Rosé"] = {
1257892,
},
["Limiens Arkaner Tropfen"] = {
1257887,
},
["Kyrennas Khadgarimitat"] = {
1258410,
},
["Landraelanis' Moschusmelonenwein"] = {
1257885,
},
["Herons Vision vom Wolkenschreiten"] = {
1256593,
},
["Naras Schmetterlingsessenz"] = {
1257889,
},
["Nachtschimmers tanzender Merlot"] = {
1257888,
},
["Vehns Schimmerschleier Blanc"] = {
1257893,
},
["Abgrundsäbel"] = {
1253357,
},
["Dualität der Qual"] = {
1253358,
},
["Strahlendes Florett"] = {
1253359,
},
["Instabiles Manamedaillon"] = {
1253360,
},
["Quarelastras blutige Liaison"] = {
1257891,
},
["Hält eine Krötoffel"] = {
1253466,
},
["Festmahl aus Immersang sammeln"] = {
1253494,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Food_LargePlatter02.m2"] = {
1253495,
},
["Dessertplatte aus Immersang sammeln"] = {
1253496,
},
["Goldnebeltrauben sammeln"] = {
1253498,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Food_Meat01.m2"] = {
1253499,
},
["Üppigen Beerenkuchen sammeln"] = {
1253500,
},
["[DNT] [AUTOGEN] Collect Elegant Silvermoon Dessert Tray - DO NOT USE - duplicate"] = {
1253501,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Food_Cheese01.m2"] = {
1253502,
},
["Gesegnetes Siegel"] = {
1253547,
},
["Weltwurzel des Lichtgriffs"] = {
1253549,
},
["Nullifizierter Stecken"] = {
1253550,
1253551,
},
["Banner der Fungianer sammeln"] = {
1253684,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Decor_Banner02.m2"] = {
1253685,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Storage_Barrel_Fel_01.m2"] = {
1253687,
},
["Lederbespanntes Wandregal sammeln"] = {
1253706,
},
["Hauerbewehrten Kronleuchter sammeln"] = {
1253713,
},
["Hauerbewehrte Wandleuchte sammeln"] = {
1253714,
},
["Wolfspelzteppich sammeln"] = {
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
["Fungianischen Sack sammeln"] = {
1253719,
},
["Eleganten Elfenkronleuchter sammeln"] = {
1253720,
},
["Vergoldeten Kronleuchter aus Silbermond sammeln"] = {
1253721,
},
["Chaiselongue der Sin'dorei sammeln"] = {
1253829,
},
["Hölzernen Pflanzentopf sammeln"] = {
1253894,
},
["Hölzernen Pflanzkasten sammeln"] = {
1253895,
},
["Zaun der Gründerspitze sammeln"] = {
1253896,
},
["Langen Zaun der Gründerspitze sammeln"] = {
1253897,
},
["Schubkarre der Klingenschlucht sammeln"] = {
1253898,
},
["Verzierte Bank aus Eisenschmiede sammeln"] = {
1253922,
},
["Brillante Blütenblattschwinge"] = {
1253924,
},
["Leuchtende Blütenblattschwinge"] = {
1253927,
},
["Himmelblauer Sporengleiter"] = {
1253929,
},
["Rötlicher Sporengleiter"] = {
1253938,
},
["Fass aus Boralus sammeln"] = {
1254099,
},
["Bücherregal des Gezeitenweisen sammeln"] = {
1254100,
},
["Holzschreibtisch mit Tischläufer sammeln"] = {
1254101,
},
["Stabilen Holzschreibtisch sammeln"] = {
1254102,
},
["Geöffneten Sack mit Röstkafa sammeln"] = {
1254104,
1262468,
},
["Versiegelten Sack mit Röstkafa sammeln"] = {
1254105,
},
["Espressomaschine aus Dalaran sammeln"] = {
1254106,
},
["Geläuterten Trollkrug sammeln"] = {
1254107,
},
["Horn-Trinkbecher der Amani sammeln"] = {
1254108,
},
["Horntasse der Amani sammeln"] = {
1254109,
},
["Pilzpergola sammeln"] = {
1254110,
},
["Beißerchen"] = {
1254162,
},
["Schlüpfriger Saul"] = {
1254201,
},
["Fischhändlerin May"] = {
1254207,
},
["Fischstäbchen-Keith"] = {
1254208,
},
["Festliche Eve"] = {
1254212,
},
["Bündelbob"] = {
1254213,
},
["Instabiler Teufelsherzkristall"] = {
1254339,
1266821,
},
["Verhexte Krötoffel"] = {
1254376,
},
["Haustier der Wächtereule"] = {
1254381,
},
["Aufladekugel"] = {
1254752,
},
["Gepolsterten Stuhl der Admiralität sammeln"] = {
1254602,
},
["Zaun aus Boralus sammeln"] = {
1254603,
},
["Zaunpfahl aus Boralus sammeln"] = {
1254604,
},
["Transportkiste der Prachtmeers sammeln"] = {
1254605,
},
["Kleinen Tisch von Möbelmaat sammeln"] = {
1254606,
},
["Großen Tisch von Möbelmaat sammeln"] = {
1254607,
},
["Kronleuchter des Admirals sammeln"] = {
1254608,
},
["Kommode von Möbelmaat sammeln"] = {
1254609,
},
["Schiffsbugbücherregal sammeln"] = {
1254610,
},
["Hühnerstall aus Brennadam sammeln"] = {
1254611,
},
["Kupferlaterne der Admiralität sammeln"] = {
1254612,
},
["Fleischwolf aus Brennadam sammeln"] = {
1254613,
},
["Sturmsangwasserpumpe sammeln"] = {
1254614,
},
["Sturmsangherd sammeln"] = {
1254615,
},
["Tiragardeemblem sammeln"] = {
1254616,
},
["Bücherregal aus Boralus sammeln"] = {
1254617,
},
["Doppelbücherregal des Gezeitenweisen sammeln"] = {
1254618,
},
["Bett des Admirals sammeln"] = {
1254619,
},
["Stuhl von Möbelmaat sammeln"] = {
1254620,
},
["Tiefhängenden Kronleuchter des Admirals sammeln"] = {
1254621,
},
["Grünes Marktzelt aus Boralus sammeln"] = {
1254623,
},
["Strahlender Segen"] = {
1254624,
},
["Gerahmte Fackel der Gründerspitze sammeln"] = {
1254625,
},
["Langen alten Zaun der Gründerspitze sammeln"] = {
1254626,
},
["Alten Zaun der Gründerspitze sammeln"] = {
1254627,
},
["Zaunpfahl der Gründerspitze sammeln"] = {
1254628,
},
["Alten Zaunpfahl der Gründerspitze sammeln"] = {
1254629,
},
["Wasserrad der Gründerspitze sammeln"] = {
1254630,
},
["Kaputten Zaun der Gründerspitze sammeln"] = {
1254632,
},
["Alten kaputten Zaun der Gründerspitze sammeln"] = {
1254633,
},
["Gepolsterten Stuhl sammeln"] = {
1254636,
},
["Sonnenkernzünder"] = {
1254638,
1257989,
},
["Pilzbecken des üppigen Gartens sammeln"] = {
1254639,
},
["Sonnenflammenprisma"] = {
1254640,
},
["Verfaulende Kugel"] = {
1254641,
1257925,
},
["[DNT] Kill Credit - Item Purchased"] = {
1254734,
},
["Kastenschlüsselsplitter"] = {
1254774,
},
["Herzlichtlauscher"] = {
1254822,
},
["Sturmsangkupferbrunnen sammeln"] = {
1254844,
},
["Tiragardeschatztruhe sammeln"] = {
1254846,
},
["Grünen Vorhang der Prachtmeers sammeln"] = {
1254847,
},
["Kupferne Wandleuchte des Gezeitenweisen sammeln"] = {
1254848,
},
["Versorgungsgüterüberraschung der K'areshi-Wissenschaftler-Mission"] = {
1254850,
},
["Nach rechts gebundene Ledervorhänge sammeln"] = {
1254852,
},
["Schlüsselsteinkarte festlegen: Windläuferturm"] = {
1254855,
},
["Vordertür der Gründerspitze sammeln"] = {
1254859,
},
["Gemälde \"Der Hochexarch\" sammeln"] = {
1254913,
},
["Gemälde \"Die Waldläuferin der Leere\" sammeln"] = {
1254914,
},
["Gemälde \"Die Vorbotin\" sammeln"] = {
1254915,
},
["Gemälde \"Der Erlöser\" sammeln"] = {
1254916,
},
["Mechanischer Panther-Prototyp MK-0"] = {
1255159,
},
["Stählerner Panther-Prototyp MK-0"] = {
1255179,
},
["Dämonische Aufbewahrungstruhe sammeln"] = {
1255212,
},
["Seetaugliche Glocke aus Boralus sammeln"] = {
1255213,
},
["Gerahmten Teppich aus Dornogal sammeln"] = {
1255214,
},
["Theke der Steinlichtrast sammeln"] = {
1255215,
},
["Liege der Felsquellen sammeln"] = {
1255216,
},
["Badewanne der Felsquellen sammeln"] = {
1255217,
},
["Sternfunkelnder Netherdrache"] = {
1255246,
},
["Schlüsselsteinkarte festlegen: Maisarakavernen"] = {
1255252,
},
["Teufelsgeweihter Giftbrutbezwinger"] = {
1255264,
},
["Alngebundene Essenz"] = {
1255277,
},
["Dickicht satter Ranken"] = {
1255278,
},
["Schlüsselsteinkarte festlegen: Die Grube von Saron"] = {
1255365,
},
["Schlüsselsteinkarte festlegen: Nexuspunkt Xenas"] = {
1255396,
},
["Kampfgildenpunsch der brutalen Heilung"] = {
1255411,
},
["Schlüsselsteinkarte festlegen: Terrasse der Magister"] = {
1255430,
},
["Teufelsgeweihter Kreischer des Schlächters"] = {
1255431,
},
["Kampfgildentonikum der Stärke"] = {
1255432,
},
["Kampfgildentonikum der Beweglichkeit"] = {
1255439,
},
["Kampfgildentonikum der Intelligenz"] = {
1255440,
},
["Standfackel der Gründerspitze sammeln"] = {
1255442,
},
["Bebänderten Topf der Klingenschlucht sammeln"] = {
1255443,
},
["Gravierten Thron der Irdenen sammeln"] = {
1255445,
},
["Bank aus Freyholtz sammeln"] = {
1255446,
},
["Bücherregal aus Dornogal sammeln"] = {
1255447,
},
["Ruheplattform aus Bummelgau sammeln"] = {
1255448,
},
["Verachtungsschwingengestalt des Teufelsdruiden"] = {
1255451,
},
["Teufelsgeweihter Wolfsfalke"] = {
1255456,
},
["Teufelsgeweihte Scheibe des Erzmagiers"] = {
1255463,
},
["Teufelsgeweihter Begleiter des Großmeisters"] = {
1255467,
},
["Teufelsgeweihtes Streitross des Hochlords"] = {
1255471,
},
["Teufelsgeweihter Sucher des Hohepriesters"] = {
1255475,
},
["Teufelsgeweihtes Omen der Schattenklinge"] = {
1255477,
},
["Teufelsgeweihtes Sturmgewitter des Scharfsehers"] = {
1255478,
},
["Teufelsgeweihtes Schreckensross des Netherlords"] = {
1255480,
},
["Teufelsgeweihter Kriegswyrm"] = {
1255482,
},
["Laterne aus Fallsprung sammeln"] = {
1255490,
},
["Sitz aus Freyholtz sammeln"] = {
1255491,
},
["Tisch aus Freyholtz sammeln"] = {
1255492,
},
["Kohlenpfanne aus Dornogal sammeln"] = {
1255493,
},
["Hängelaterne aus Dornogal sammeln"] = {
1255494,
},
["Hängende Wandleuchte aus Dornogal sammeln"] = {
1255495,
},
["Laternenmast der Kernwegwache sammeln"] = {
1255496,
},
["Kettenwandregal der Irdenen sammeln"] = {
1255714,
},
["Lagerzelt des Fallsprungaußenpostens sammeln"] = {
1255715,
},
["Zaun der Algari sammeln"] = {
1255716,
},
["Zaunpfahl der Algari sammeln"] = {
1255717,
},
["Brunnen aus Freyholtz sammeln"] = {
1255718,
},
["Markteimer der Schmiedegründe sammeln"] = {
1255719,
},
["Vorratstruhe der Irdenen sammeln"] = {
1255720,
},
["Aufbewahrungstruhe der Metbrauerei sammeln"] = {
1255721,
},
["Ziel des Streiters der Irdenen sammeln"] = {
1255722,
},
["Nachbildung: Stasiskapsel der Erweckungsmaschine sammeln"] = {
1255723,
},
["Großes Fass aus Gundargaz sammeln"] = {
1255724,
},
["Vorratsfass der Metbrauerei sammeln"] = {
1255725,
},
["Getrocknete gilnearische Rosen sammeln"] = {
1255726,
},
["Kletterranke vom Hyjal sammeln"] = {
1255727,
1262464,
},
["Uralte Ritualschriftrolle der Zandalari sammeln"] = {
1255728,
1262465,
},
["Pylonfragment sammeln"] = {
1255729,
1262472,
},
["Inaktive filigrane Mondlampe sammeln"] = {
1255730,
},
["Verzierten Prachtmeeranker sammeln"] = {
1255731,
1262476,
},
["Elegantes elfisches Himmelbett sammeln"] = {
1255732,
},
["Juwelenbesetzte Elfentruhe sammeln"] = {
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
["Teufelsgeweihte Sichel des Zerrütters"] = {
1255777,
},
["Schlüssel zur Arkantine"] = {
1255801,
1258081,
},
["Strahlender Sonnenstein"] = {
1255804,
},
["Verderbte Klingen des gefallenen Königs"] = {
1255831,
},
["Zelt der Archäologischen Akademie sammeln"] = {
1255873,
},
["[DNT] [AUTOGEN] Collect Horde Warlord's Throne - DO NOT USE - new asset here"] = {
1255874,
},
["Thron des Kriegsherrn der Horde sammeln"] = {
1255876,
},
["Vordertür aus Bel'ameth sammeln"] = {
1255877,
},
["Aquarium des Mondfeiernden sammeln"] = {
1255878,
},
["Lagerfeuer aus Tirisfal sammeln"] = {
1255900,
},
["Seuchenfeuerkerze sammeln"] = {
1255901,
},
["Nachbildung einer Bohrvorrichtung der Grollenden Einöde sammeln"] = {
1255902,
},
["Kronleuchter aus Gundargaz sammeln"] = {
1255903,
},
["Wiege des Mondfeiernden sammeln"] = {
1255904,
},
["Breite Kissenrolle des Mondfeiernden sammeln"] = {
1255905,
},
["Kissenrolle des Mondfeiernden sammeln"] = {
1255906,
},
["Sichtblende des Mondfeiernden sammeln"] = {
1255907,
},
["Sichel des Zerrütters"] = {
1255968,
1255977,
},
["Verzierten Schminktisch des Mondfeiernden sammeln"] = {
1255991,
},
["Puderdose des Mondfeiernden sammeln"] = {
1255992,
},
["Bambuskanister des Mondfeiernden sammeln"] = {
1255993,
},
["Teetablett des Mondfeiernden sammeln"] = {
1255994,
},
["Teetasse des Mondfeiernden sammeln"] = {
1255995,
},
["Teekanne des Mondfeiernden sammeln"] = {
1255996,
},
["Teeservice des Mondfeiernden sammeln"] = {
1255997,
},
["Vase des Mondfeiernden mit Ahornzweig sammeln"] = {
1255998,
},
["Falkenblick Max Tarnknipser 90"] = {
1256057,
1269952,
},
["Ensemble: Teufelsgeweihtes Ornat des Sargereikommandanten"] = {
1256063,
},
["Ensemble: Lichtgebundenes Ornat des Sargereikommandanten"] = {
1256064,
},
["Ensemble: Höllengeschmiedetes Ornat des Sargereikommandanten"] = {
1256065,
},
["Ensemble: Leerengezeichnetes Ornat des Sargereikommandanten"] = {
1256066,
},
["Illusion: Teufelsbrecher"] = {
1256110,
},
["Ensemble: Munition des Wellenskornjägers"] = {
1256149,
},
["Ensemble: Windläuferköcher"] = {
1256152,
},
["Arsenal: Waffen des teufelsgeschmiedeten Ritters"] = {
1256156,
},
["Ensemble: Mäntel des Nachtbrunnens"] = {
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
["Geläuterte grobe Axt sammeln"] = {
1256290,
},
["Verehrten Tiefensteintisch sammeln"] = {
1256291,
},
["[DNT] [AUTOGEN] Collect 12PM_Primitive_Furniture_Bed01.m2"] = {
1256292,
},
["Verheißungsvoller Pixiu"] = {
1256380,
},
["Das ewige Ei"] = {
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
["Elegante bedeckte Bank sammeln"] = {
1256430,
},
["Elegante geschnitzte Bank sammeln"] = {
1256432,
},
["Prachtvolles elfisches Bücherregal sammeln"] = {
1256434,
},
["Nachbildung der Hoffnung des Himmels sammeln"] = {
1256436,
},
["[DNT] [AUTOGEN] Collect 11WE_WildElves_Decor_HangingBanner03.m2"] = {
1256438,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Crafting_Forge01.m2 - DUPLICATE do not use"] = {
1256440,
},
["Gebundene Vorhänge aus Silbermond sammeln"] = {
1256442,
},
["Schleierwurzelbrunnen sammeln"] = {
1256444,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Navigation_FenceCapper01.m2 - DUPLICATE do not use"] = {
1256447,
},
["Ausgegrabenen Sarkophagdeckel der Amani sammeln"] = {
1256448,
},
["Ledergebundenes Wandregal der Haranir sammeln"] = {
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
["Rutaanisporenkapsel sammeln"] = {
1256461,
},
["Ritualverfluchten Sarkophag sammeln"] = {
1256463,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_WallShelf01.m2"] = {
1256465,
},
["Ausgegrabenen Sarkophagsockel der Amani sammeln"] = {
1256467,
},
["Collect [DNT] [AUTOGEN] 12RU_Rutaani_Storage_SporeContainer01_Lightbloom.m2"] = {
1256469,
},
["Collect [DNT] [AUTOGEN] 12RU_Rutaani_Storage_SporeContainer01.m2"] = {
1256471,
},
["Kleinen eleganten gepolsterten Stuhl sammeln"] = {
1256473,
},
["Meisterhaften Grabstein der Sin'dorei sammeln"] = {
1256475,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone05.m2"] = {
1256477,
},
["Ehrenstein der Sin'dorei sammeln"] = {
1256479,
},
["Diamantehrenstein sammeln"] = {
1256482,
},
["Eleganten Elfenschreibtisch sammeln"] = {
1256484,
},
["Geschnitztes elfisches Bücherregal sammeln"] = {
1256487,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Furniture_Table01.m2"] = {
1256488,
},
["Prachtvolle Elfenbank sammeln"] = {
1256489,
},
["Collect Sunsmoke Censer DEPRECATED DONT USE"] = {
1256490,
},
["Bestickten Stuhl des Sonnenzorns sammeln"] = {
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
["Wurzelgebundenen Bottich sammeln"] = {
1256500,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Navigation_Signpost01.m2"] = {
1256501,
},
["Wegweiser von Harandar sammeln"] = {
1256502,
},
["Benutzter Tiefentauchertank"] = {
1256521,
},
["Shadowlands Timewalking Marker"] = {
1256534,
},
["Thalassiche Truhe sammeln"] = {
1256587,
},
["Astalors Wasserpfeife sammeln"] = {
1256588,
},
["Dekorflasche mit 590er Quel'Lithien-Rotwein sammeln"] = {
1256589,
},
["Diktiergerät der thalassischen Akademie sammeln"] = {
1256590,
},
["Weinregal der Sin'dorei sammeln"] = {
1256591,
},
["Garderobe aus Goldhain sammeln"] = {
1256595,
},
["Offenes Zelt aus Iskaara sammeln"] = {
1256596,
},
["Schmiedeamboss aus Iskaara sammeln"] = {
1256597,
},
["Kochtopf aus Iskaara sammeln"] = {
1256598,
},
["Hängelampenfisch aus Iskaara sammeln"] = {
1256599,
},
["Hängelaterne aus Iskaara sammeln"] = {
1256600,
},
["Stehlaterne aus Iskaara sammeln"] = {
1256601,
},
["Meditatives Räuchergefäß der Tuskarr sammeln"] = {
1256602,
},
["Krabbenfischerkorb der Tuskarr sammeln"] = {
1256603,
},
["Pelzbesetzten Arbeitstisch aus Iskaara sammeln"] = {
1256604,
},
["Postsack der Tuskarr sammeln"] = {
1256605,
1324027,
},
["Flossenteekanne aus Iskaara sammeln"] = {
1256606,
},
["Aufschnittplatte aus Iskaara sammeln"] = {
1256607,
},
["Legendären Suppentopf des großen Kinook sammeln"] = {
1256608,
},
["Bogen von Iskaara sammeln"] = {
1256609,
},
["Verschrammten orcischen Speer sammeln"] = {
1256610,
},
["Grollhufbalgteppich sammeln"] = {
1256611,
},
["Zerlesene Geschichte der Kriegshäuptlinge sammeln"] = {
1256612,
},
["Sandigen Vulperawandteppich sammeln"] = {
1256613,
},
["Schmetterlingslicht des üppigen Gartens sammeln"] = {
1256614,
},
["Frühlingsblütenkranz sammeln"] = {
1256615,
},
["Arsenal: Schwerter der Mo'arg"] = {
1256620,
},
["Arsenal: Knochensensen"] = {
1256623,
},
["Arsenal: Unsterbliche Streitkolben"] = {
1256624,
},
["Arsenal: Hornkolben der Mo'arg"] = {
1256625,
},
["Arsenal: Edelsteine der lichtgeschmiedeten Draenei"] = {
1256626,
},
["Kobaltfarbener Phasenjäger"] = {
1256677,
},
["Ewiger Stein"] = {
1256686,
},
["Triefendes Relikt des ungeträumten Gottes"] = {
1256790,
},
["Ensemble: Kampfrüstung des Weltenentweihers"] = {
1256805,
},
["Kleinen Holzschrank sammeln"] = {
1256806,
},
["Kohleofen sammeln"] = {
1256807,
},
["Stabiles Holzwaschbecken sammeln"] = {
1256808,
},
["Stabile Holzbadewanne sammeln"] = {
1256809,
},
["Ensemble: Kampfrüstung des eifrigen Teufelsschleuderers"] = {
1256810,
},
["Kunstpavillon sammeln"] = {
1256818,
},
["Immersangkristallglas sammeln"] = {
1256819,
},
["590er Quel'Lithien-Rotwein sammeln"] = {
1256820,
},
["Gemälde \"Silbermond im Sommer\" sammeln"] = {
1256821,
},
["Gemälde \"Die letzten Tage des Semesters\" sammeln"] = {
1256822,
},
["Gemälde \"Eine Brücke über ruhigem Wasser\" sammeln"] = {
1256823,
},
["Gemälde \"Familienporträt\" sammeln"] = {
1256824,
},
["Ungerahmtes Gemälde \"Brunch und ein Buch\" sammeln"] = {
1256825,
},
["Gemälde \"Immersang zur Blüte\" sammeln"] = {
1256826,
},
["Gemälde \"Die Kraft der Natur\" sammeln"] = {
1256827,
},
["Ungerahmtes Gemälde \"Beschützer des Flusses\" sammeln"] = {
1256828,
},
["Ungerahmtes Gemälde \"Isolation\" sammeln"] = {
1256829,
},
["Ungerahmtes Gemälde \"Die gefallenen Beschützer\" sammeln"] = {
1256830,
},
["Ungerahmtes Gemälde \"Immersang im Herbst\" sammeln"] = {
1256831,
},
["Ungerahmtes Gemälde \"Rückgewinnung\" sammeln"] = {
1256832,
},
["Gemälde \"Brunch und ein Buch\" sammeln"] = {
1256833,
},
["Gemälde \"Immersang im Herbst\" sammeln"] = {
1256834,
},
["Gemälde \"Isolation\" sammeln"] = {
1256835,
},
["Gemälde \"Rückgewinnung\" sammeln"] = {
1256836,
},
["Gemälde \"Das Licht blüht\" sammeln"] = {
1256837,
},
["Gemälde \"Die gefallenen Beschützer\" sammeln"] = {
1256838,
},
["Gemälde \"Beschützer des Flusses\" sammeln"] = {
1256839,
},
["Grunderprobter Tank"] = {
1256868,
},
["Nalorakks Sauerstofftank"] = {
1256869,
},
["Verstärkte Lötnähte"] = {
1256871,
},
["Tiefenschmiere"] = {
1256872,
},
["Pahks Grabenflossen"] = {
1256873,
},
["Blick des Alnsehers"] = {
1256896,
},
["Abscheuliches Aas"] = {
1257058,
},
["Sternensplitterwelpling"] = {
1257069,
},
["Sandiges Vulperabanner sammeln"] = {
1257070,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Crafting_WeaponRack01.m2"] = {
1257071,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Crafting_WeaponRack01_Empty.m2"] = {
1257072,
},
["Geläuterten groben Hammer sammeln"] = {
1257073,
},
["Leere Leinwand sammeln"] = {
1257074,
},
["Ungerahmtes Gemälde \"Das Licht blüht\" sammeln"] = {
1257075,
},
["Offene stabile Holzkiste sammeln"] = {
1257077,
},
["Auflebendes Aas"] = {
1257081,
},
["Insigne der Verheerten Inseln"] = {
1257179,
},
["Canvas Vendor Unlock [DNT]"] = {
1257276,
},
["Staffelei des Sin'dorei-Künstlers sammeln"] = {
1257513,
},
["Andenken an Epochenherausforderungen"] = {
1257555,
1282312,
},
["Astraler Lack des Eroberers"] = {
1257668,
},
["Astrale Lackfarbe des Eroberers"] = {
1257669,
},
["Kleines hauerbewehrtes Bett aus Orgrimmar sammeln"] = {
1257688,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Furniture_Table02.m2"] = {
1257689,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Structure_Cage01.m2"] = {
1257690,
},
["Wurzelgewebte Tür sammeln"] = {
1257691,
},
["KC: Eagle Feather Collected (DNT)"] = {
1257719,
},
["Replik der Exodar"] = {
1257742,
},
["Silbermondparade"] = {
1259659,
},
["Schmiedehammer der Klingenschlucht sammeln"] = {
1257929,
},
["Bergarbeiterspitzhacke der Klingenschlucht sammeln"] = {
1257930,
},
["Holzarbeiterhandsäge der Klingenschlucht sammeln"] = {
1257931,
},
["Handwerkermeißel der Klingenschlucht sammeln"] = {
1257932,
},
["Peonschaufel der Klingenschlucht sammeln"] = {
1257933,
},
["Dreifach getestetes Dampfventil sammeln"] = {
1257951,
},
["Verrückte wissenschaftliche Entwürfe sammeln"] = {
1257952,
},
["Elektrische Sicherheitsverkabelung sammeln"] = {
1257953,
},
["Steuerkonsole aus Mechagon sammeln"] = {
1257954,
},
["Klemmenden Hebel sammeln"] = {
1257955,
},
["Turboprofi-Doppelhebel sammeln"] = {
1257956,
},
["Mechanische Anzeige sammeln"] = {
1257957,
},
["Duale mechanische Anzeige sammeln"] = {
1257958,
},
["Lebhafte Kolben sammeln"] = {
1257959,
},
["Stabilen Treibriemen sammeln"] = {
1257960,
},
["Blau-Glühlaterne sammeln"] = {
1257961,
},
["Mechanisches Z-205-Gerät sammeln"] = {
1257962,
},
["Gut geöltes Maschinenzahnrad sammeln"] = {
1257963,
},
["Improvisierten elektrischen Verbinder sammeln"] = {
1257964,
},
["[DNT] [AUTOGEN] Collect Gnomeregan Recyli-Kiln - DO NOT USE - duplicate"] = {
1257965,
},
["Miniaturaufladestation sammeln"] = {
1257966,
},
["Galvanisches Lagerungs- und Wartungsgerät sammeln"] = {
1257967,
},
["Frühlingsblütenhängestuhl sammeln"] = {
1257968,
},
["[DNT] [AUTOGEN] Collect Sandy Vulpera Banner - do not use - duplicate"] = {
1258211,
},
["Kleinen quadratischen Tisch der Klingenschlucht sammeln"] = {
1258212,
},
["Wertvollen Schädel des Ogerchampions sammeln"] = {
1258213,
},
["[DNT] Count Loot"] = {
1258271,
},
["Litanei des lichtblinden Zorns"] = {
1258275,
},
["Leuchtfeuer des lichtblinden Zorns"] = {
1258283,
},
["Holzfälleraxt der Klingenschlucht sammeln"] = {
1258421,
},
["Instabiler Leerendurchwirker"] = {
1258535,
},
["Donnerhufhimmelsross"] = {
1258573,
},
["Sturmgoldhimmelsross"] = {
1258574,
},
["Ensemble: Schlachtrüstung der Triumviratshochwache"] = {
1258612,
},
["Ensemble: Vergessene Konservatoriumskleidung"] = {
1258614,
},
["Ensemble: Ornat des Lichtsuchers von Eredath"] = {
1258617,
},
["Belobigung des Hofs der Ernter"] = {
1258627,
},
["Belobigung der Wilden Jagd"] = {
1258629,
},
["Belobigung der Unvergänglichen Armee"] = {
1258631,
},
["Belobigung der Aufgestiegenen"] = {
1258633,
},
["Belobigung von Ve'nari"] = {
1258634,
},
["Belobigung der Eingeschworenen"] = {
1258635,
},
["Belobigung des Hofs der Nacht"] = {
1258636,
},
["Belobigung des Gluthofs"] = {
1258637,
},
["Belobigung der Flickmeister"] = {
1258642,
},
["Nutzlose mechanische Sichtblende sammeln"] = {
1258643,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_RopeHanging02_NonAnimated.m2"] = {
1258644,
1262492,
},
["Belobigung von Marasmius"] = {
1258645,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Cooking_BBQRoaster01.m2"] = {
1258646,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Cooking_Plate01.m2"] = {
1258647,
},
["Belobigung des Vorstoßes des Todes"] = {
1258648,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Crafting_Canvas09.m2"] = {
1258650,
},
["Gemälde \"Immersanglaterne\" sammeln"] = {
1258651,
},
["Belobigung des Archivarskodex"] = {
1258652,
},
["Belobigung der Erleuchteten"] = {
1258653,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_Chandelier01_Void.m2"] = {
1258654,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_LanternHanging04_Void.m2"] = {
1258655,
},
["Licht des kosmischen Crescendo"] = {
1258672,
},
["Geisterblumentee mit Sonnenfrucht"] = {
1258850,
},
["P.O.S.T.-Assistent"] = {
1258852,
},
["Wurzelgewebtes Fenster sammeln"] = {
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
["Großen Klingenschluchtpavillon sammeln"] = {
1258902,
},
["Taeshalach"] = {
1258970,
},
["Struppschnabel"] = {
1258975,
},
["Arsenal: Odyns Speere"] = {
1258983,
},
["Wickel des kosmischen Wahnsinns"] = {
1259103,
1259153,
},
["Hängelampe des Mechanikers aus Lorenhall sammeln"] = {
1259136,
},
["Flurwandleuchte aus Lorenhall sammeln"] = {
1259137,
},
["Fass aus Silbermond sammeln"] = {
1259138,
},
["Apfelbaum aus Elwynn sammeln"] = {
1259139,
},
["Apfelbaum der Gründerspitze sammeln"] = {
1259161,
},
["Federgetriebenen Pfeil sammeln"] = {
1259162,
},
["Ahnenbrunnen aus Zul'Aman sammeln"] = {
1259163,
},
["Brunnen der Amani sammeln"] = {
1259164,
},
["Elegante Tischlampe sammeln"] = {
1259165,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Cooking_Bowl01.m2"] = {
1259166,
},
["Geläuterte Trollschleife sammeln"] = {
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
["Gnomischen Teslaturm sammeln"] = {
1259251,
},
["Mondklammersäckchen sammeln"] = {
1259252,
},
["Tischlampe des Inkontinental sammeln"] = {
1259253,
},
["Vaelgors letztes Starren"] = {
1259293,
},
["Eisenkronleuchter der Klingenschlucht sammeln"] = {
1259312,
},
["Stoffband des Raumgängers"] = {
1259314,
},
["Tiefhängenden Eisenkronleuchter der Klingenschlucht sammeln"] = {
1259315,
},
["Kleines zackiges Rankgerüst aus Orgrimmar sammeln"] = {
1259316,
},
["Kanu der Klingenschluchtküste sammeln"] = {
1259320,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Defense_Banner01.m2"] = {
1259321,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Storage_Urn01.m2"] = {
1259322,
},
["Geläuterte antike Urne sammeln"] = {
1259323,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Defense_Banner02.m2"] = {
1259324,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Furniture_Table02.m2"] = {
1259325,
},
["Ensemble: Feuerkammornat"] = {
1259428,
},
["Ensemble: Grimmlingflitzerflügel"] = {
1259430,
},
["Ensemble: Himmelsbeobachter"] = {
1259468,
},
["Sammlung: Schwingen des Erwachens"] = {
1259474,
},
["Sammlung: Murlocbabytorneister"] = {
1259484,
},
["Schatten des himmlischen Requiems"] = {
1259518,
},
["Handschuhe des Champions der Kampfgilde sammeln"] = {
1259617,
},
["Furiose Flora"] = {
1259660,
},
["Sandkastenpferd"] = {
1259687,
},
["Juwelenbesetzten Stuhl aus Silbermond sammeln"] = {
1259841,
},
["Bank aus Silbermond sammeln"] = {
1259843,
},
["Zaunpfahl aus Silbermond sammeln"] = {
1259844,
},
["Schlafsofa der Sin'dorei sammeln"] = {
1259847,
},
["Vordertür der Klingenschluchtküste sammeln"] = {
1259849,
},
["[DNT] [AUTOGEN] Collect Legion's Fel Brazier - DO NOT USE - new asset in place"] = {
1259919,
},
["Winkende Glückskatze"] = {
1259999,
},
["Pentagold-Polyeder des Professors"] = {
1260050,
},
["Drakonische Wandleuchte sammeln"] = {
1260067,
},
["Ofen aus Valdrakken sammeln"] = {
1260068,
},
["Drakonisches Schreiberbecken sammeln"] = {
1260069,
},
["Grimoire der fünf Schwärme sammeln"] = {
1260070,
},
["Zaun aus Silbermond sammeln"] = {
1260071,
},
["Vordertür aus Silbermond sammeln"] = {
1260072,
},
["Offene rostige Vorratstruhe sammeln"] = {
1260218,
},
["Essensreste aus Lorenhall sammeln"] = {
1260219,
},
["Standhauer der Klingenschlucht sammeln"] = {
1260220,
},
["Steinbett aus Kharanos sammeln"] = {
1260221,
},
["Laternenmast der Schattenschmiede sammeln"] = {
1260222,
},
["Verzierten zwergischen Kleiderschrank sammeln"] = {
1260241,
},
["Stinkender Pfeilfroschgötze"] = {
1260244,
},
["Gaunahs narrensicheres Verzierungspulver"] = {
1260254,
},
["Schimmerndes Insigne des Waldläuferhauptmanns"] = {
1260265,
},
["Gekonnter Silberschlagschuss"] = {
1260266,
},
["Gulasch der Qalashi sammeln"] = {
1260274,
},
["Sonnenrauchräuchergefäß sammeln"] = {
1260275,
},
["Verandastuhl der Klingenschlucht sammeln"] = {
1260276,
},
["Geläuterten Trollanhänger sammeln"] = {
1260280,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_RopeKnot01.m2"] = {
1260281,
},
["Unbefleckter Hainkrabbler"] = {
1260354,
},
["Echo von Aln'sharan"] = {
1260356,
},
["Steinstuhl der Schattenschmiede sammeln"] = {
1260360,
},
["[DNT] [AUTOGEN] Collect Kharanos Stone Bed - DO NOT USE - new asset present"] = {
1260361,
},
["Signalkohlenpfanne aus Schwingenrast sammeln"] = {
1260363,
},
["Hängelampe aus Valdrakken sammeln"] = {
1260364,
},
["Laternenmast aus Valdrakken sammeln"] = {
1260365,
},
["Hängenden Kessel aus Valdrakken sammeln"] = {
1260366,
},
["Nullsicht"] = {
1260459,
},
["Grünende Rutaanisaat"] = {
1260483,
},
["Strahlende Feder"] = {
1260592,
1265806,
},
["Düsternisgesprenkeltes Schreckensmaul"] = {
1260627,
1260633,
},
["Schmiede von Sturmwind sammeln"] = {
1260651,
},
["Beschworenes Archiv der Tirisgarde sammeln"] = {
1260652,
},
["Zelt der Illidari sammeln"] = {
1260653,
},
["Nachbildung: Hammer von Khaz'goroth sammeln"] = {
1260654,
},
["Große Kerze der Legion sammeln"] = {
1260655,
},
["Kleine Kerze der Legion sammeln"] = {
1260656,
},
["Nachbildung: Chronik der Zeitalter sammeln"] = {
1260657,
},
["Brunnen mit Ableger des Arcan'dor sammeln"] = {
1260659,
},
["Brunnen der Nachtspitze sammeln"] = {
1260660,
},
["Gartenbrunnen der Magistrix sammeln"] = {
1260661,
},
["Trainingsattrappe von Silbermond sammeln"] = {
1260663,
},
["Geläutertes Trollamulett sammeln"] = {
1260664,
},
["Sanktuarios Horadrimwürfel sammeln"] = {
1260747,
},
["Bogen des thalassischen Wettkämpfers"] = {
1260760,
},
["Kleinod des Provosten"] = {
1260784,
},
["Mal des elenden Gräbers"] = {
1260864,
},
["Rauchlaternenpfahl sammeln"] = {
1260891,
},
["Bebänderte gilnearische Kiste sammeln"] = {
1260897,
},
["Kleinen gilnearischen Tisch sammeln"] = {
1260901,
},
["Nachbildung: Foliant der verseuchten Instrumente sammeln"] = {
1260903,
},
["Schleifer des Taurenjuweliers sammeln"] = {
1260911,
},
["Collect [DNT] Tauren Soup Pot - do not use - new asset"] = {
1260912,
},
["Kriegskronleuchter der Zandalari sammeln"] = {
1260915,
},
["Fünfeckigen Wandteppich aus Valdrakken sammeln"] = {
1260926,
},
["Werkzeugregal des Amanihandwerkers sammeln"] = {
1260927,
},
["Herzbrühenkessel der Hash'ey sammeln"] = {
1260928,
},
["Spieß des Speerjägers der Amani sammeln"] = {
1260929,
},
["Leeren Kessel der Amani sammeln"] = {
1260930,
},
["Geschnitzten Götzen von Nalorakk, Loa des Krieges sammeln"] = {
1260931,
},
["Banner des Amanistammes sammeln"] = {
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
["Geschnitzten Götzen von Jan'alai, Loa des Feuers sammeln"] = {
1260978,
},
["Kochenden Kessel der Amani sammeln"] = {
1260979,
},
["Weinfass"] = {
1260985,
},
["Frostwallschmiede"] = {
1260987,
},
["Waffenständer des Schwarzfelsklans"] = {
1260988,
},
["Signalkohlenpfanne der Ahnen"] = {
1260990,
},
["Draenethystlichterkette"] = {
1261008,
},
["Teleskop des Draeneisternguckers"] = {
1261025,
},
["Architektentisch von Frostwall"] = {
1261027,
},
["Erhöhte Kohlenpfanne von Frostwall"] = {
1261032,
},
["Transportkiste aus Holz"] = {
1261045,
},
["Orcisches gebändertes Fass"] = {
1261066,
},
["Draenisches Becken"] = {
1261071,
},
["Draenethystwandleuchte"] = {
1261075,
},
["Stockbett des Schwarzfelsklans"] = {
1261081,
},
["Bronzebanner der Verbannten sammeln"] = {
1261084,
},
["Schmiedeamboss der Draenei sammeln"] = {
1261085,
},
["Holorunen der Draenei sammeln"] = {
1261086,
},
["Holopfad der Draenei sammeln"] = {
1261087,
},
["Kristallschmiede der Draenei sammeln"] = {
1261088,
},
["Runenamboss aus Dalaran sammeln"] = {
1261089,
},
["Verkorkten schwarzen Trank sammeln"] = {
1261090,
},
["Gilnearische Heugabel sammeln"] = {
1261091,
},
["Retorte des Pandarenalchemisten sammeln"] = {
1261092,
},
["Orcischen Teufelsblutkessel sammeln"] = {
1261093,
},
["Sternenhelles Wahrsagebecken sammeln"] = {
1261094,
},
["Flaschenlampe aus Boralus sammeln"] = {
1261096,
},
["Flaschenlieferung der Zandalari sammeln"] = {
1261097,
},
["Meditationsbecken des Aspiranten sammeln"] = {
1261098,
},
["Juwelenbesetzten Venthyrkelch sammeln"] = {
1261099,
},
["Schleiergesicherten Animazapfen sammeln"] = {
1261100,
},
["Sündentalgkerzen sammeln"] = {
1261101,
},
["Elixierflasche des Drachen sammeln"] = {
1261102,
},
["Wandteppich der fünf Schwärme sammeln"] = {
1261103,
},
["Orcische Pritsche"] = {
1261122,
},
["Verstärkter Sturmrochen"] = {
1261155,
},
["Sternenkonsole der Aldor sammeln"] = {
1261194,
},
["Mal des Magierauges sammeln"] = {
1261195,
},
["Zwielichtfeuerkanister sammeln"] = {
1261196,
},
["Tischlampe der Pandaren sammeln"] = {
1261197,
},
["Intensives Mogukohlenbecken sammeln"] = {
1261198,
},
["Animaflasche der Venthyr sammeln"] = {
1261199,
},
["Überdachten Brunnen der Klingenschlucht sammeln"] = {
1261200,
},
["Arbeitstisch des Apothekers sammeln"] = {
1261201,
},
["Stanzpfeifes Postportal sammeln"] = {
1261204,
},
["Retorte des nerubischen Alchemisten sammeln"] = {
1261205,
},
["Runder Teppich von Argus"] = {
1261231,
},
["Bett aus Karabor"] = {
1261232,
},
["Feuriger Drachenfalke"] = {
1261291,
},
["Peridotdrachenfalke"] = {
1261293,
},
["Umbraldrachenfalke"] = {
1261296,
},
["Purpurdrachenfalke"] = {
1261298,
},
["Kobaltdrachenfalke"] = {
1261302,
},
["Scharfkralle der Amani"] = {
1261316,
},
["Blutroter Falkenschreiter aus Silbermond"] = {
1261322,
},
["Himmelblauer Falkenschreiter"] = {
1261323,
},
["Dämmerwüstplager"] = {
1261332,
},
["Gebändigter Sturmarionverteidiger"] = {
1261334,
},
["Überheblichkeit des Beutesuchers"] = {
1261336,
},
["Zorn des Beutesuchers"] = {
1261337,
},
["Alptraum des Beutesuchers"] = {
1261338,
},
["Gesegneter Eingräber der Amani"] = {
1261348,
},
["Giganto Manis"] = {
1261349,
},
["Schuppentier der Bleichborken"] = {
1261351,
},
["Gesegneter Bär der Amani"] = {
1261357,
},
["Kriegsbär der Ahnen"] = {
1261360,
},
["Kriegsbärenmutter der Bleichborken"] = {
1261362,
},
["Hexbär der Amani"] = {
1261369,
},
["Aufgegebenes scharlachrotes Streitross"] = {
1261391,
},
["[DNT] Fish Pickup"] = {
1261428,
},
["Kristallsymbol der Naaru sammeln"] = {
1261465,
},
["Geschichte des vorletzten Lichkönigs sammeln"] = {
1261467,
},
["Große Kohlenpfanne von Elune sammeln"] = {
1261468,
},
["Ausgelaugtes Dunkles Herz von Galakrond sammeln"] = {
1261469,
},
["Schriftrolle von K'areshs Fall sammeln"] = {
1261470,
},
["Folianten des Überlebenden sammeln"] = {
1261473,
},
["Schieferkopfsteinpaar sammeln"] = {
1261477,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Structure_Awning01.m2"] = {
1261486,
},
["Energiefokus aus Silbermond sammeln"] = {
1261488,
},
["Zehenspitzen des thalassischen Wettkämpfers"] = {
1261490,
},
["Ledergleiter des thalassischen Wettkämpfers"] = {
1261491,
},
["Fußketten des thalassischen Wettkämpfers"] = {
1261492,
},
["Plattenstapfer des thalassischen Wettkämpfers"] = {
1261493,
},
["Schieferkopfsteinpflaster sammeln"] = {
1261506,
},
["Eisenverstärktes Holzfenster sammeln"] = {
1261507,
},
["Schieferkopfsteinpfad sammeln"] = {
1261508,
},
["Schieferkopfsteintrio sammeln"] = {
1261510,
},
["Trittstein aus Suramar sammeln"] = {
1261511,
},
["Kriegsfackel der Zandalari sammeln"] = {
1261513,
},
["Essecke der Volltrefferhütte sammeln"] = {
1261514,
},
["Nachbildung: Sage der Valarjar sammeln"] = {
1261515,
},
["Rahmen des Geschichtenerzählers der Tauren sammeln"] = {
1261516,
},
["Gemälde \"Porträt des Künstlers als junger Goblin\" sammeln"] = {
1261517,
},
["Kriegskohlenpfanne der Zandalari sammeln"] = {
1261518,
},
["Gerberrahmen des Hochbergs sammeln"] = {
1261523,
},
["Banner der Himmelshörner sammeln"] = {
1261524,
},
["Wandteppich \"Einigkeit der Dornen\" sammeln"] = {
1261527,
},
["Mahlstromlavalampe sammeln"] = {
1261528,
},
["Glasflasche aus Lohenscheit sammeln"] = {
1261529,
},
["Angelgestell der Baradinbucht sammeln"] = {
1261533,
},
["Rauchlampe sammeln"] = {
1261537,
},
["Stehende Rauchlampe sammeln"] = {
1261538,
},
["Verkorktes gilnearisches Fass sammeln"] = {
1261539,
},
["Verzierte Wandleuchte der Sin'dorei sammeln"] = {
1261542,
},
["Handwerkerschmiede der Sin'dorei sammeln"] = {
1261544,
},
["Silbermondturmbrunnen sammeln"] = {
1261545,
},
["Juwelenbesetzten Kronleuchter aus Silbermond sammeln"] = {
1261547,
},
["Vergoldeten Stuhl des Sonnenzorns sammeln"] = {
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
["Verhexter Pestfederadler"] = {
1261576,
},
["Unersättliche Schredderklaue"] = {
1261579,
1261583,
},
["Herumtreibende Schredderklaue"] = {
1261584,
},
["Rasende Schredderklaue"] = {
1261585,
},
["Boshafte Schnappechse"] = {
1261629,
1261648,
},
["Bronzewildling"] = {
1261668,
},
["Bronzeaquilon"] = {
1261671,
},
["Kleiner Grubert"] = {
1261676,
},
["Bronzene Leichenfliege"] = {
1261677,
},
["Bronzene Grabschwinge"] = {
1261681,
},
["[DNT] Infinite Knowledge"] = {
1270148,
},
["Kleine Höllga"] = {
1261687,
},
["Ensemble: Sengender Eroberer"] = {
1261729,
},
["Werbung für \"Das Ding, das Ihr schon immer gebraucht habt\" sammeln"] = {
1261767,
},
["Trittsteinset aus Suramar sammeln"] = {
1261768,
},
["Entwirrter Nullkern"] = {
1261831,
},
["Verderbter Nullkern"] = {
1261832,
},
["Fanatischer Nullkern"] = {
1261837,
},
["Hungernder Nullkern"] = {
1261838,
},
["Rissblüte"] = {
1261839,
},
["Kleine gilnearische Windmühle sammeln"] = {
1261850,
},
["Elegante gepolsterte Chaiselongue sammeln"] = {
1261851,
},
["Offenes elegantes Elfenfass sammeln"] = {
1261852,
},
["Eleganten geschwungenen Tisch sammeln"] = {
1261853,
},
["Scheuchtotem des Schneewehenstamms sammeln"] = {
1261857,
},
["Gilnearischen grünen Trank sammeln"] = {
1261858,
},
["Gilnearischen Briefkasten sammeln"] = {
1261859,
},
["Gilnearische Karte sammeln"] = {
1261860,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Cooking_Cauldron01.m2"] = {
1261861,
},
["Adlerauge des Weltenwanderers"] = {
1262341,
1262344,
},
["Luchsauge des Schmugglers"] = {
1262297,
1262300,
},
["Giftpräzisionsschüsse"] = {
1262057,
1262110,
},
["Gewichtete Sprenggeschosse"] = {
1262121,
1262123,
},
["B0P, Kurator der Bumms"] = {
1261968,
},
["Himmelshornpfeildrachen sammeln"] = {
1261949,
},
["Hängenden Pfeildrachen sammeln"] = {
1261950,
},
["Himmelshornadlerdrachen sammeln"] = {
1261951,
},
["Banner der Bluttotems sammeln"] = {
1261952,
},
["Teppich aus Camp Narache sammeln"] = {
1261953,
},
["M0LL1, atomare Anomalie"] = {
1261971,
},
["Lichtgerufener Ruhestein"] = {
1261979,
},
["Orcischer Teufelsblutkessel"] = {
1262011,
},
["Tasche mit Sand füllen"] = {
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
["Geschupptes Zwielichtmosaik sammeln"] = {
1262136,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Storage_Urn04.m2"] = {
1262137,
},
["[DNT] Summon Dog"] = {
1262413,
},
["Funke der Strahlen"] = {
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
["Recyclingofen aus Gnomeregan sammeln"] = {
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
["Ensemble: Nachtschwarzes Gewand des Zauberers"] = {
1262572,
},
["Ensemble: Azurblaues Gewand des Zauberers"] = {
1262576,
},
["Ensemble: Sepiafarbenes Gewand des Zauberers"] = {
1262584,
},
["Ensemble: Grasgrünes Gewand des Zauberers"] = {
1262585,
},
["Ensemble: Wolkiges Gewand des Zauberers"] = {
1262591,
},
["Ensemble: Tiefblaues Gewand des Zauberers"] = {
1262592,
},
["Ensemble: Tarnfarbenes Gewand des Zauberers"] = {
1262613,
},
["Ensemble: Ziegelrotes Gewand des Zauberers"] = {
1262615,
},
["Ensemble: Lebhaftes Gewand des Zauberers"] = {
1262639,
},
["Ensemble: Verblasstes Gewand des Zauberers"] = {
1262640,
},
["Ensemble: Karottenfarbenes Gewand des Zauberers"] = {
1262641,
},
["Ensemble: Rosiges Gewand des Zauberers"] = {
1262642,
},
["Ensemble: Pflaumenfarbene Gewandung des Zauberers"] = {
1262644,
},
["Ensemble: Gewandung des Hara'tiwurzeltänzers"] = {
1262677,
},
["Ensemble: Tracht des Hara'tiwurzelhüters"] = {
1262685,
},
["Ensemble: Kleidung des Hara'tispähers"] = {
1262689,
},
["Ensemble: Rüstung des Hara'tiwächters"] = {
1262693,
},
["Ensemble: Karmesinrote Gewandung des Zauberers"] = {
1262725,
},
["Ensemble: Violette Gewandung des Zauberers"] = {
1262728,
},
["Ensemble: Aquatische Gewandung des Zauberers"] = {
1262729,
},
["Ensemble: Verschneite Gewandung des Zauberers"] = {
1262730,
},
["Ensemble: Sonnige Gewandung des Zauberers"] = {
1262732,
},
["Smaragdjungtier"] = {
1262832,
},
["Goldschuppenspitze"] = {
1262837,
},
["Blutdrache des galaktischen Gladiators"] = {
1262840,
},
["Azurdonnerschuppensäule"] = {
1262850,
},
["Mächtiger Heiltrank"] = {
1262857,
},
["Rahmenpfosten aus Nazjatar sammeln"] = {
1262867,
},
["Geisteranemonen sammeln"] = {
1262868,
},
["Elegante Tortenplatte aus Silbermond sammeln"] = {
1262869,
},
["Partyplatte aus Immersang sammeln"] = {
1262870,
},
["Leeres Bücherregal des Lehrensuchers sammeln"] = {
1262871,
},
["Badewanne aus Orgrimmar sammeln"] = {
1262872,
},
["Aasessenz"] = {
1262873,
},
["Gangzwinger Mk. 11"] = {
1262886,
},
["Sonnengeschmiedetes Ledermesser"] = {
1262899,
},
["Sonnengeschmiedetes Kürschnermesser"] = {
1262905,
},
["Ensemble: Verderbtes Ornat des Kreuzfahrers"] = {
1262915,
},
["Sonnengeschmiedete Spitzhacke"] = {
1262919,
},
["Do, Kind von Filo"] = {
1262925,
},
["Mag'harbanner der Scherbenwelt sammeln"] = {
1262944,
},
["Arakkoavogelscheuche sammeln"] = {
1262945,
},
["Totem des Klauenkönigs sammeln"] = {
1262946,
},
["Holoprojektorsockel der Draenei sammeln"] = {
1262947,
},
["Kryokapsel der Festung der Stürme sammeln"] = {
1262948,
},
["Webrahmen der Draenei sammeln"] = {
1262949,
},
["Draeneitransmitter sammeln"] = {
1262950,
},
["Kristallwegweiser sammeln"] = {
1262951,
},
["Vergoldeten runden Draeneitisch sammeln"] = {
1262952,
},
["Bücherregal der Aldor sammeln"] = {
1262953,
},
["Wandleuchte aus Shattrath sammeln"] = {
1262954,
},
["Laternenmast aus Shattrath sammeln"] = {
1262955,
},
["Prächtiges Tuch der Verbannten sammeln"] = {
1262956,
},
["Silberne Bank aus Dalaran sammeln"] = {
1262957,
},
["Pfosten aus Dalaran sammeln"] = {
1262958,
},
["Postsack der Wolvar sammeln"] = {
1262960,
},
["Golddurchwirktes Dalaranbanner sammeln"] = {
1262963,
},
["Bücherregal des Dalarangelehrten sammeln"] = {
1262964,
},
["Sonnenkronleuchter der Kirin Tor sammeln"] = {
1262965,
},
["Kiste der Kirin Tor sammeln"] = {
1262966,
},
["Straßenschild aus Dalaran sammeln"] = {
1262968,
},
["Glastisch der Kirin Tor sammeln"] = {
1262969,
},
["Blutkugel der San'layn sammeln"] = {
1262970,
},
["Seuchenkanister aus Eiskrone sammeln"] = {
1262971,
},
["Set des Pandarenalchemisten sammeln"] = {
1262976,
},
["Bank aus Halaa sammeln"] = {
1262977,
},
["Rekonstruierten Mogublitzbohrer sammeln"] = {
1262979,
},
["Treibholzfass sammeln"] = {
1262991,
},
["Treibholzhütte des Murlocs sammeln"] = {
1262992,
},
["Treibholzmüllhaufen sammeln"] = {
1262993,
},
["Muschelschuppenstandarte sammeln"] = {
1262994,
},
["Glockenspiel des Murlocs sammeln"] = {
1262995,
},
["Wandregal aus Dalaran sammeln"] = {
1263006,
},
["Fehlgeschlagenen Fehlschlagdetektorpylon sammeln"] = {
1263007,
},
["Automatikhammer von Dalaran sammeln"] = {
1263008,
},
["Juwelierskollektion aus Suramar sammeln"] = {
1263009,
},
["Nagaschuppenbeutel sammeln"] = {
1263010,
},
["Azsharas ewigen Preis sammeln"] = {
1263011,
},
["Kohlenpfanne aus Azshara sammeln"] = {
1263012,
},
["Stuhl der aufstrebenden Seele sammeln"] = {
1263013,
},
["Laternenmast des Ardenwalds sammeln"] = {
1263014,
},
["Maldraxxische Kiste sammeln"] = {
1263015,
},
["Folianten der maldraxxischen Rituale sammeln"] = {
1263016,
},
["Animafass der Kyrianer sammeln"] = {
1263017,
},
["Schrein der Höhlennachtfae sammeln"] = {
1263018,
},
["Hextisch des Mittlers sammeln"] = {
1263019,
},
["Hängekörbe des Ardenwalds sammeln"] = {
1263020,
},
["Große Vorratstruhe aus Revendreth sammeln"] = {
1263021,
},
["Gesteppten Lederteppich des Markgrafen sammeln"] = {
1263022,
},
["Bücherregal des Kartells Ta sammeln"] = {
1263025,
},
["Fangkiste des Kartells Xy sammeln"] = {
1263029,
},
["Ensemble: Zwielichtornat des Kreuzfahrers"] = {
1263030,
},
["Titanischen Brunnen aus Tyrhold sammeln"] = {
1263035,
},
["Stuhl des Koboldbuddlers sammeln"] = {
1263037,
},
["Koboldkerzentrio sammeln"] = {
1263038,
},
["Koboldwagen sammeln"] = {
1263039,
},
["Kerzengeschmücktes hölzernes Vordach sammeln"] = {
1263040,
},
["Kerzenständer des Wachsmeisters sammeln"] = {
1263042,
},
["Ensemble: Rachsüchtiges Ornat des Kreuzfahrers"] = {
1263043,
},
["Donnerfelstotem sammeln"] = {
1263085,
},
["Geschnitzten Götzen von Halazzi, Loa der Jagd sammeln"] = {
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
["Gnomartige Statue des üppigen Gartens sammeln"] = {
1263112,
},
["Silhouettenbanner der Kirin Tor sammeln"] = {
1263122,
},
["Hängenden Teufelsstahlkäfig sammeln"] = {
1263123,
},
["Kargen Angelständer der Klingenschlucht sammeln"] = {
1263124,
},
["Gilnearische Wäscheleine sammeln"] = {
1263125,
},
["Pandarisches Fischernetz sammeln"] = {
1263126,
},
["Geliebten Plüschelekk sammeln"] = {
1263127,
},
["Fliegenden Himmelshornadlerdrachen sammeln"] = {
1263128,
},
["Raumkrümmungsplattform der K'areshi sammeln"] = {
1263132,
},
["Angelständer der Klingenschlucht sammeln"] = {
1263133,
},
["Ensemble: Frommes Ornat des Kreuzfahrers"] = {
1263140,
},
["Naakroanische Kohlenpfanne sammeln"] = {
1263150,
},
["Sammelpylon der Schattenwache sammeln"] = {
1263151,
},
["Portal des Protektorats der K'areshi sammeln"] = {
1263152,
},
["Energieentziehungsgerät der Schattenwache sammeln"] = {
1263153,
},
["Ensemble: Wolliger Wendigo"] = {
1263286,
},
["Geliebter Plüschelekk"] = {
1263360,
},
["Himmelspfotenglimmerpelz"] = {
1263369,
},
["Dunkelbrutfledderflügel"] = {
1263384,
},
["Purpurlupin"] = {
1263387,
},
["Einfachen Knochenbandglücksbringer sammeln"] = {
1263452,
},
["Windzeichenstammesglücksbringer sammeln"] = {
1263453,
},
["Glücksbringer des Amaniträumers sammeln"] = {
1263454,
},
["Blanken Knochenseilglücksbringer sammeln"] = {
1263455,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_KnickKnack01.m2"] = {
1263456,
},
["Geläuterten Trollring sammeln"] = {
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
["Brennenden Kiefernzapfen der Amani sammeln"] = {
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
["Geliebten Plüschraptor sammeln"] = {
1263485,
},
["Banner des Sandwüterdiplomaten sammeln"] = {
1263486,
},
["Totem des Gezeitenweisen sammeln"] = {
1263487,
},
["Rute des Drustverzauberers sammeln"] = {
1263488,
},
["Kissenrolle des Aspiranten der Kyrianer sammeln"] = {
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
["Verstärktes Holzfass sammeln"] = {
1263497,
},
["Leeres verstärktes Holzfass sammeln"] = {
1263498,
},
["Pilzstuhl des üppigen Gartens sammeln"] = {
1263499,
},
["Frühlingsblütenfenster sammeln"] = {
1263500,
},
["Frühlingsblütenpavillon sammeln"] = {
1263501,
},
["Kultiviertes Holzbett sammeln"] = {
1263502,
},
["Spektralfalkenschreiter"] = {
1263635,
},
["Samen der strahlenden Hoffnung"] = {
1263644,
1285918,
},
["Ensemble: Erbe der Wandernden Insel"] = {
1263665,
1263719,
},
["Herbstapfelbaum aus Elwynn sammeln"] = {
1263736,
},
["Herbstapfelbaum der Gründerspitze sammeln"] = {
1263737,
},
["Silbermondbesen"] = {
1263739,
},
["Flusspaddel der Klingenschlucht sammeln"] = {
1263792,
},
["Hauerverzierten Steppteppich sammeln"] = {
1263793,
},
["Kleinen Steppteppich sammeln"] = {
1263794,
},
["Astrales Rohrsegment sammeln"] = {
1263795,
},
["Astrales Winkelrohrsegment sammeln"] = {
1263796,
},
["Langes astrales Rohrsegment sammeln"] = {
1263797,
},
["Astrales Eckrohrsegment sammeln"] = {
1263798,
},
["Leere Holzbadewanne sammeln"] = {
1263799,
},
["Ensemble: Aufwendige kohlschwarze Magiestoffe"] = {
1263852,
},
["Ensemble: Aufwendige lavendelblaue Magiestoffe"] = {
1263854,
},
["Ensemble: Aufwendige rubinrote Magiestoffe"] = {
1263856,
},
["Ensemble: Aufwendige goldene Magiestoffe"] = {
1263857,
},
["Mondflitzer"] = {
1263911,
},
["Kühlkrabbler"] = {
1263916,
},
["Prächtigen Anhänger von Rukhmar sammeln"] = {
1263925,
},
["Schriften von Reshad dem Ausgestoßenen sammeln"] = {
1263926,
},
["Schriftrolle des Jüngers sammeln"] = {
1263927,
},
["Alchemiewerkzeuge der Arakkoa sammeln"] = {
1263928,
},
["Runden Tisch der Himmelsnadel sammeln"] = {
1263929,
},
["Hohes Bibliotheksregal der Arakkoa sammeln"] = {
1263930,
},
["Hohes Alchemistenregal der Arakkoa sammeln"] = {
1263931,
},
["Hohes Regal der Arakkoa sammeln"] = {
1263932,
},
["Statue \"Aufsteigender Ruhm von Rukhmar\" sammeln"] = {
1263933,
},
["Unverderbtes Auge von Terokk sammeln"] = {
1263936,
},
["Tragbarer Leereneifer"] = {
1263966,
},
["Fenster von Möbelmaat sammeln"] = {
1263973,
},
["Freiliegendes astrales Eckrohrsegment sammeln"] = {
1263974,
},
["Freiliegendes langes astrales Rohrsegment sammeln"] = {
1263975,
},
["Ensemble: Silberne Gewandung des Südwächters"] = {
1264004,
},
["Ensemble: Goldene Gewandung des Südwächters"] = {
1264009,
},
["Ensemble: Kupferne Gewandung des Südwächters"] = {
1264011,
},
["Ensemble: Eiserne Gewandung des Südwächters"] = {
1264013,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Storage_Urn03.m2"] = {
1264019,
},
["Gepolsterte Holzbank sammeln"] = {
1264021,
},
["Stabile Holzkiste sammeln"] = {
1264022,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Incense02.m2"] = {
1264023,
},
["Toxine kauterisieren"] = {
1264030,
},
["Freiliegendes astrales Rohrkreuzungssegment sammeln"] = {
1264045,
},
["Verstärktes astrales Eckrohrsegment sammeln"] = {
1264046,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Furniture_Shelf01.m2"] = {
1264049,
},
["Vergoldeter Brunnen"] = {
1264100,
},
["Belobigung der Drachenschuppenexpedition"] = {
1264120,
},
["Belobigung der Zentauren der Maruuk"] = {
1264121,
},
["Belobigung der Tuskarr von Iskaara"] = {
1264122,
},
["Belobigung des Valdrakkenabkommens"] = {
1264123,
},
["Belobigung der Niffen von Loamm"] = {
1264125,
},
["Belobigung der Traumwächter"] = {
1264127,
},
["Brut von Vyranoth"] = {
1264184,
},
["Freiliegendes astrales Winkelrohrsegment sammeln"] = {
1264195,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Brazier01.m2"] = {
1264197,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope01_NoAnim.m2"] = {
1264198,
},
["Pilzbrunnen des üppigen Gartens sammeln"] = {
1264199,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Brazier01_Unlit.m2"] = {
1264200,
},
["Parzival"] = {
1264236,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_StoneAltar01.m2"] = {
1264245,
},
["Fallschirm des Pilzspringers"] = {
1264273,
},
["Ensemble: Eleganter Ornat des Blutritters"] = {
1264348,
},
["Ensemble: Eleganter Ornat der Zuflucht"] = {
1264350,
},
["Ahnen beschwören"] = {
1264356,
},
["Pfotenfreunde-Wasserschale sammeln"] = {
1264368,
},
["Pfotenfreunde-Bett mit Decke sammeln"] = {
1264369,
},
["Pfotenfreunde-Bett sammeln"] = {
1264370,
},
["Wolfspelzteppich des Hasses sammeln"] = {
1264380,
},
["Truhe des Großen Übels sammeln"] = {
1264381,
},
["Sanktuarios Schachpartie sammeln"] = {
1264382,
},
["Sanktuarios Schachbrett sammeln"] = {
1264383,
},
["Dunklen Läufer des Sanktuario-Schachspiels sammeln"] = {
1264384,
},
["Dunklen Turm des Sanktuario-Schachspiels sammeln"] = {
1264385,
},
["Dunkle Dame des Sanktuario-Schachspiels sammeln"] = {
1264386,
},
["Dunklen Bauer des Sanktuario-Schachspiels sammeln"] = {
1264387,
},
["Dunklen Springer des Sanktuario-Schachspiels sammeln"] = {
1264388,
},
["Dunklen König des Sanktuario-Schachspiels sammeln"] = {
1264389,
},
["Hellen Läufer des Sanktuario-Schachspiels sammeln"] = {
1264390,
},
["Hellen Turm des Sanktuario-Schachspiels sammeln"] = {
1264391,
},
["Helle Dame des Sanktuario-Schachspiels sammeln"] = {
1264392,
},
["Hellen Bauer des Sanktuario-Schachspiels sammeln"] = {
1264393,
},
["Hellen Springer des Sanktuario-Schachspiels sammeln"] = {
1264394,
},
["Hellen König des Sanktuario-Schachspiels sammeln"] = {
1264395,
},
["Sandsack der Kampfgilde sammeln"] = {
1264396,
},
["Arsenal: Waffen der Hara'ti"] = {
1264403,
},
["Ensemble: Eleganter Ornat des Magisters"] = {
1264409,
},
["Ensemble: Gestohlener eleganter Ornat"] = {
1264412,
},
["Ensemble: Eleganter Ornat des Weltenwanderers"] = {
1264414,
},
["Ensemble: Würdenzierrat des Weltenwanderers"] = {
1264420,
},
["Ensemble: Würdenzierrat des Magisters"] = {
1264421,
},
["Ensemble: Würdenzierrat des Blutritters"] = {
1264422,
},
["Ensemble: Würdenzierrat des der Zuflucht"] = {
1264423,
},
["Ensemble: Gestohlenes Würdenzierrat"] = {
1264424,
},
["Ensemble: Gestohlenes Prominentengewand"] = {
1264428,
},
["Ensemble: Prominentengewand des Blutritters"] = {
1264430,
},
["Ensemble: Prominentengewand des Magisters"] = {
1264432,
},
["Ensemble: Prominentengewand des Weltenwanderers"] = {
1264433,
},
["Ensemble: Prominentengewand der Zuflucht"] = {
1264435,
},
["Leerengetrübter Trank der freien Aktion"] = {
1264446,
},
["Rahmen der Pfotenfreunde-Hundehütte sammeln"] = {
1264448,
},
["Elwynndach der Pfotenfreunde-Hundehütte sammeln"] = {
1264449,
},
["Fotoblende"] = {
1264476,
},
["Strahlenbrecherhelm"] = {
1264523,
},
["Steinschlaghelm"] = {
1264524,
},
["Schwerlast-Trageassistent"] = {
1264525,
},
["Selbstschärfende Schere der Sin'dorei"] = {
1264526,
},
["Anglerrute der Sin'dorei"] = {
1264527,
},
["Giga-Edelsteingreifer"] = {
1264528,
},
["Turboschrottmultifunktionswerkzeug v9"] = {
1264529,
},
["Treppenaufgang"] = {
1264534,
},
["Vergoldete Mischrute des Alchemisten"] = {
1264550,
},
["Vergoldetes Nudelholz der Sin'dorei"] = {
1264551,
},
["Vergoldeter Federkiel der Sin'dorei"] = {
1264552,
},
["Atmosphärischen Ätherkristall zur Haustruhe hinzufügen"] = {
1264573,
},
["Drachenfalkenmampferchen"] = {
1264611,
},
["Boxer-Bruno"] = {
1264621,
},
["Renitente Reitrakete"] = {
1264643,
},
["Sonnengeschmiedeter Schmiedewerkzeugkasten"] = {
1264644,
},
["Sonnengeschmiedete Lederwerkzeuge"] = {
1264645,
},
["Sonnengeschmiedeter Nadelsatz"] = {
1264646,
},
["Sonnengeschmiedete Sichel"] = {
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
["Trank der Leerenphase"] = {
1264689,
},
["Schmatzi"] = {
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
["Braunen Papiersack sammeln"] = {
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
["Schneepfotenglimmerpelzstreuner"] = {
1264988,
},
["Aufgerolltes Leder der Klingenschlucht sammeln"] = {
1265031,
},
["Tiefhängende Seile der Klingenschlucht sammeln"] = {
1265032,
},
["Geknotete hängende Seile der Klingenschlucht sammeln"] = {
1265033,
},
["Hauerbewehrte hängende Seile der Klingenschlucht sammeln"] = {
1265034,
},
["Schlichte hängende Seile der Klingenschlucht sammeln"] = {
1265035,
},
["Verzierte hängende Seile der Klingenschlucht sammeln"] = {
1265036,
},
["Leicht verzierte hängende Seile der Klingenschlucht sammeln"] = {
1265037,
},
["Gedeihender Essenzzweig"] = {
1265127,
},
["Aschenes Horn des gefallenen Wächters"] = {
1265309,
},
["Schild des Wächterbaums"] = {
1265336,
1282103,
},
["Kleiner Beutesucher"] = {
1265397,
},
["Schwursteinfragment werfen"] = {
1265476,
},
["Genialer Ratschlag"] = {
1265528,
},
["Antlitz von Akil'zon, Loa des Sieges sammeln"] = {
1265622,
},
["Leuchtender Falkenschreiter"] = {
1265784,
},
["Smaragdfalkenschreiter"] = {
1265785,
},
["Thalassischer Dietrich"] = {
1265786,
1265906,
},
["Umbralfeder"] = {
1265805,
1265809,
},
["Verzerrte Erinnerung"] = {
1265969,
},
["Lebenspendendes Voodoototem"] = {
1265990,
},
["Teufelswyrmkern platzieren"] = {
1266040,
},
["Sternchen der Glücksdrache"] = {
1266115,
},
["Gummi der Glühwyrm"] = {
1266148,
},
["Bücherregal aus Valdrakken sammeln"] = {
1266209,
},
["Blutdrache des toxischen Gladiators"] = {
1266211,
},
["Gefälschter Magierstab"] = {
1266234,
},
["Wilde blutrote Kampfschildkröte"] = {
1266248,
},
["Gleve des Himmels"] = {
1266257,
},
["Quietschen"] = {
1266305,
},
["Präsentieren"] = {
1266346,
},
["Großen Heuhaufen des Klingenschluchtbauern sammeln"] = {
1266426,
},
["Heuhaufen des Klingenschluchtbauern sammeln"] = {
1266427,
},
["Kleinen Heuhaufen des Klingenschluchtbauern sammeln"] = {
1266428,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy07.m2"] = {
1266439,
},
["Antlitz von Nalorakk, Loa des Krieges sammeln"] = {
1266440,
},
["Antlitz von Halazzi, Loa der Jagd sammeln"] = {
1266441,
},
["Antlitz von Jan'alai, Loa des Feuers sammeln"] = {
1266442,
},
["Collect [DNT] [AUTOGEN] 12PH_Leg_6HU_BLACKSMITH_FORGE03.m2 - DUPLICATE do not use"] = {
1266443,
},
["Auge der Mitternacht"] = {
1266505,
},
["Geschenk der Kuriosicht"] = {
1266536,
},
["Teller des hungrigen Menschen"] = {
1266560,
},
["Wolkengeborene Klingenschwinge"] = {
1266579,
},
["Kohlenpfanne von Elune sammeln"] = {
1266581,
},
["Käfig des Kartellsammlers sammeln"] = {
1266582,
},
["Barregale der Arathi sammeln"] = {
1266583,
},
["Nachbildung: Buchband der Toten sammeln"] = {
1266585,
},
["Glinda die Glückliche"] = {
1266590,
},
["Blutiger Plager"] = {
1266700,
},
["Leerengebundener Sturmrochen"] = {
1266702,
},
["Laborgezüchteter Sturmrochen"] = {
1266703,
},
["\"Schatz\"haufen des Kobolds sammeln"] = {
1266725,
},
["Maldraxxische Runentafel sammeln"] = {
1266726,
},
["Gobchanischen Schrotthaufen sammeln"] = {
1266727,
},
["Rotes Klingenschluchtkraut sammeln"] = {
1266728,
},
["Trockene Grasfläche der Klingenschlucht sammeln"] = {
1266729,
},
["Botanikergehilfe Blattila"] = {
1266770,
},
["Allianzfußmatte sammeln"] = {
1266832,
},
["Hordenfußmatte sammeln"] = {
1266833,
},
["Gestörter Sporensegler"] = {
1266834,
},
["Marktbude der Ungekrönten sammeln"] = {
1266882,
},
["Miniaturnachbildung des Dunklen Portals sammeln"] = {
1266894,
},
["Gabe der Möglichkeiten"] = {
1266962,
1279742,
},
["Gabe der Macht"] = {
1266972,
1279740,
},
["Gabe der Kraft"] = {
1266974,
1279746,
},
["Schattenflammenfragment"] = {
1266976,
},
["Gabe der Mäßigung"] = {
1266977,
1279741,
},
["Schattenhafter Plager"] = {
1266980,
},
["Waldpseudomuschel"] = {
1266993,
},
["Kohlpseudomuschel"] = {
1266997,
},
["Lavendelpseudomuschel"] = {
1267002,
},
["Verzierte Pseudomuschel"] = {
1267004,
},
["Ensemble: Schlachtrüstung des Erdwächters"] = {
1267011,
},
["Gabe der Vitalität"] = {
1267036,
1279745,
1279748,
},
["Gabe der Seelenstärke"] = {
1267038,
1279744,
},
["Arsenal: Verlorener Beuteschlüssel"] = {
1267040,
},
["Blutroter Segen"] = {
1272710,
},
["Arsenal: Gefundener Beuteschlüssel"] = {
1267043,
},
["Zelotenschub"] = {
1267047,
},
["Fidoficus"] = {
1267050,
},
["Segen der Schildwache"] = {
1272713,
},
["Ensemble: Druide der Schattenflamme"] = {
1267056,
},
["Blubbernder Schnappling"] = {
1267090,
},
["Atem von Jan'alai"] = {
1308728,
},
["Sporkan"] = {
1267219,
},
["Kristallkronleuchter der Draenei sammeln"] = {
1267636,
},
["Verzierten kosmischen Teppich sammeln"] = {
1268653,
},
["Üppigen Telogrusteppich sammeln"] = {
1268654,
},
["Collect [DNT] [AUTOGEN] 12VE_VoidElf_Decor_Rugs03.m2"] = {
1268655,
},
["Rissstein sammeln"] = {
1268656,
},
["Entropisches Leuchtmittel sammeln"] = {
1268657,
},
["Konservierungsmittel der Haranir sammeln"] = {
1268658,
},
["Verhüllter Segen"] = {
1272711,
},
["Sporbi"] = {
1268686,
},
["Ominöser Domanus"] = {
1268687,
},
["Kreepah'zoyd"] = {
1268693,
},
["Blitzbach"] = {
1268696,
},
["Ziorg'pharon"] = {
1268698,
},
["Verhextes Häschen"] = {
1268704,
},
["Verlorener Stern"] = {
1268718,
},
["Pinker Kerzenschein-Koboldanzug"] = {
1268750,
},
["Blauer Kerzenschein-Koboldanzug"] = {
1268755,
},
["Brauner Kerzenschein-Koboldanzug"] = {
1268756,
},
["Hellbrauner Kerzenschein-Koboldanzug"] = {
1268764,
},
["Fantastischer Goblinwellenschredder"] = {
1268809,
},
["Ensemble: Makellose Gewänder des drakonischen Gelehrten"] = {
1268831,
},
["Ensemble: Traumgewand des Winters"] = {
1268835,
},
["Geprägten Fellteppich der Sin'dorei sammeln"] = {
1268842,
},
["Verzauberten Besen sammeln"] = {
1268843,
},
["Vergoldeten Amboss aus Silbermond sammeln"] = {
1268844,
},
["Meisterhaften Handwerkshammer sammeln"] = {
1268845,
},
["Heimlicht-Armillarsphäre sammeln"] = {
1280666,
},
["Leuchtendes Stundenglas der Sin'dorei sammeln"] = {
1268847,
},
["Quell des schimmernden Wassers sammeln"] = {
1268848,
},
["Dekorative Halterung aus Silbermond sammeln"] = {
1268849,
},
["Vergoldete Halterung aus Silbermond sammeln"] = {
1268850,
},
["Belebte Hacke der Sin'dorei sammeln"] = {
1268851,
},
["Belebten Hammer der Sin'dorei sammeln"] = {
1268852,
},
["Amboss der Ren'dorei sammeln"] = {
1268853,
},
["Schattenhafte Amillarsphäre der Ren'dorei sammeln"] = {
1268855,
},
["Tintenfass aus dunkler Leere sammeln"] = {
1268856,
},
["Aschefass aus kosmischer Leere sammeln"] = {
1268857,
},
["Schwebenden leerenberührten Folianten sammeln"] = {
1268858,
},
["Sterngucker der Ren'dorei sammeln"] = {
1268859,
},
["Leerenelfentisch sammeln"] = {
1268860,
},
["Runden Leerenelfentisch sammeln"] = {
1268861,
},
["Postarchiv der Ren'dorei sammeln"] = {
1268862,
},
["Glänzende Phönixharfe sammeln"] = {
1268863,
},
["Verzauberten Foliant thalassischer Magie sammeln"] = {
1268864,
},
["Juwelenbesetzte Lyra der Sin'dorei sammeln"] = {
1268865,
},
["Kosmischen Kessel sammeln"] = {
1268866,
},
["Kosmischen Kelch sammeln"] = {
1268867,
},
["Ensemble: Klingenschuppenschulterstücke"] = {
1268883,
},
["Arkangolem des Tiefenforschers"] = {
1268919,
},
["Arkaner Verteidiger von Silbermond"] = {
1268924,
},
["Elfischer Arkanwächter"] = {
1268926,
},
["Arkanoleerenkonstrukt"] = {
1268949,
},
["Ensemble: Drachensteinschulterschützer"] = {
1268990,
},
["Bodenlose Tasche voller Leerenliedketten"] = {
1269001,
},
["Einfachen Tisch der Haranir sammeln"] = {
1269008,
},
["Wurzelflammenlagerfeuer sammeln"] = {
1269009,
},
["Luxuriöses Silbermondsitzpolster sammeln"] = {
1269010,
},
["Vornehmes Bett aus Silbermond sammeln"] = {
1269011,
},
["Schickes Kissen aus Silbermond sammeln"] = {
1269012,
},
["Heimeliges Regal der Sin'dorei sammeln"] = {
1269013,
},
["Heimelige Wandregale sammeln"] = {
1269014,
},
["Vergoldetes Buch von Immersang sammeln"] = {
1269015,
},
["Offene Schriftrolle der Sin'dorei sammeln"] = {
1269016,
},
["Gardinen aus Silbermond sammeln"] = {
1269018,
},
["Bestickten Haranirteppich sammeln"] = {
1269019,
},
["Wild hängende Schriftrolle sammeln"] = {
1269020,
},
["Warpkugel der Ren'dorei sammeln"] = {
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
["Schwelende Energieschmiede sammeln"] = {
1269025,
},
["Leerenelfenthron sammeln"] = {
1269026,
},
["Leerenelfenhocker sammeln"] = {
1269027,
},
["Schwebende Leerenelfenlaterne sammeln"] = {
1269028,
},
["Wabernden Ritualsockel sammeln"] = {
1269029,
},
["Satteltasche des Leerenschreiters sammeln"] = {
1269030,
},
["Stabiles Fass der Ren'dorei sammeln"] = {
1269031,
},
["Nachbildung eines Wandbilds der Haranir sammeln"] = {
1269032,
},
["Runenstein von Harandar sammeln"] = {
1269033,
},
["Phönixfederkiel der Sin'dorei sammeln"] = {
1269034,
},
["Federkiel des lebhaften Komponisten sammeln"] = {
1269035,
},
["Fertigungsrahmen der Ren'dorei sammeln"] = {
1269036,
},
["Leerenprojektor der Ren'dorei sammeln"] = {
1269037,
},
["Nachbildung: Schmiede des tosenden Bergs sammeln"] = {
1269043,
},
["Set \"Arkaner Waldläufer\""] = {
1269046,
},
["RoomName (Raum) sammeln"] = {
1269117,
},
["Blaues Wasser, blauer Himmel"] = {
1269487,
},
["HouseTheme (Wandstil) sammeln"] = {
1269124,
},
["RoomComponentTexture (Wandmaterial) sammeln"] = {
1269149,
},
["Spukfüßer"] = {
1269181,
},
["Schwebelampe der Kyrianer sammeln"] = {
1269200,
},
["Band 11 der vollständigen Einführung in K'areshiwickel sammeln"] = {
1269201,
},
["Holokristallprojektor der K'areshi sammeln"] = {
1269202,
},
["Räuchergefäß der K'areshi sammeln"] = {
1269203,
},
["Schwurwaage sammeln"] = {
1269204,
},
["ExteriorComponent sammeln"] = {
1269237,
},
["Boshafte Schnappranke"] = {
1269273,
},
["Wütende Schnappranke"] = {
1269277,
},
["Blutige Schnappranke"] = {
1269279,
},
["Wilde Schnappranke"] = {
1269280,
},
["Set \"Entzaubernder Sprung\""] = {
1269320,
},
["Set \"Flink\""] = {
1269321,
},
["Set \"Nullifikationsfeld\""] = {
1269324,
},
["Set \"Risswanderung\""] = {
1269326,
},
["Set \"Uhrwerkwächter\""] = {
1269328,
},
["Set \"Verstohlenheit\""] = {
1269331,
},
["Grummelige Alraune"] = {
1269346,
},
["Plumpe Alraune"] = {
1269350,
},
["Schläfrige Alraune"] = {
1269356,
},
["Kreischende Alraune"] = {
1269358,
},
["Gortham"] = {
1269361,
},
["Nekromantisches Verhör"] = {
1269407,
},
["Kleine Telogruslampe sammeln"] = {
1269419,
},
["Erholsame Bronzebank sammeln"] = {
1269420,
},
["Einfallsreiche Kopplung"] = {
1269426,
},
["Mehrfachherstellungsverteiler"] = {
1269427,
},
["Geniale Identität"] = {
1269429,
},
["Hauptbuch des Fachmanns"] = {
1269450,
},
["Hilfreiches Werk des Mentors"] = {
1269451,
},
["Goldstern des Handwerkerkonsortiums"] = {
1269452,
},
["Gestrandete Blütenschnur"] = {
1269453,
},
["Schwache Blütenschnur"] = {
1269454,
},
["Blütenschnur des Anglers"] = {
1269455,
},
["Gestrandete Glimmerschnur"] = {
1269458,
},
["Schwache Glimmerschnur"] = {
1269459,
},
["Glimmerschnur des Anglers"] = {
1269460,
},
["Grandiose Schnur des Anglers von Midnight"] = {
1269472,
1269474,
},
["Orcischer Zaun"] = {
1269500,
},
["Orcischer Zaunpfahl"] = {
1269501,
},
["Kleiner Sternfüßler"] = {
1269535,
},
["Verstärkung \"Große Metamorphose\""] = {
1269541,
},
["Verstärkung \"Attrappe erschaffen\""] = {
1269542,
},
["Verstärkung \"Exzentromagischer Impuls\""] = {
1269543,
},
["Hypo-Geschwindigkeit X6000"] = {
1269556,
},
["Glühenden Pfosten des Konsortiums sammeln"] = {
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
["Amboss aus Harandar sammeln"] = {
1269570,
},
["Wasserpfeife aus Tazavesh sammeln"] = {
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
["Zerfleddertes Vorhutbanner sammeln"] = {
1269607,
},
["Geschnitzten Holzstuhl sammeln"] = {
1269615,
},
["Bob"] = {
1269627,
},
["Wimpel der Haranir sammeln"] = {
1269681,
},
["Zauberschutz der Shul'ka sammeln"] = {
1269683,
},
["Grünfläche der Nebelwaldsenke sammeln"] = {
1269684,
},
["Grasfleck der Nebelwaldsenke sammeln"] = {
1269685,
},
["Grünfläche der Gründerspitze sammeln"] = {
1269686,
},
["Grasfleck der Gründerspitze sammeln"] = {
1269687,
},
["Stabile Weinpresse sammeln"] = {
1269689,
},
["Barrikade des Raufbolds sammeln"] = {
1269690,
},
["Mystische Kohlenpfanne des Dunkelmeisters sammeln"] = {
1269691,
},
["Verdrehte Seilrolle sammeln"] = {
1269693,
},
["Fischernetz der Klingenschlucht sammeln"] = {
1269694,
},
["Collect [DNT] [AUTOGEN] 12PH_Leg_12BE_BloodElf_Structure_Statue02.M2 - DUPLICATE do not use"] = {
1269695,
},
["Prächtiges turmhohes Bücherregal sammeln"] = {
1269696,
},
["Collect [DNT] [AUTOGEN] 12PH_Leg_12BE_BloodElf_Decor_DraperySet01_Small.M2"] = {
1269697,
},
["Hängende Morgenblüte sammeln"] = {
1269698,
},
["Nachbildung von Wey'nans Zauberschutz sammeln"] = {
1269699,
},
["Geneigtes Bett der Haranir sammeln"] = {
1269700,
},
["Blühende Lampe aus Harandar sammeln"] = {
1269701,
},
["[DNT] [AUTOGEN] Collect 11WE_WildElves_Lighting_Campfire01_off.m2 - DO NOT USE - no off lights"] = {
1269702,
},
["Nachbildung der Wurzel der Welt sammeln"] = {
1269703,
},
["Wurzellichtlaternenmast sammeln"] = {
1269704,
},
["Energiefass des Konsortiums sammeln"] = {
1269705,
},
["Leeres Energiefass des Konsortiums sammeln"] = {
1269706,
},
["Energiesammler des Konsortiums sammeln"] = {
1269708,
},
["Energiekiste des Konsortiums sammeln"] = {
1269709,
},
["Leere Energiekiste des Konsortiums sammeln"] = {
1269710,
},
["Energiebanner des Konsortiums sammeln"] = {
1269711,
},
["Laterne der Ren'dorei sammeln"] = {
1269712,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Cooking_Cup02.m2"] = {
1269713,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Cooking_Cup03.m2"] = {
1269714,
},
["Geliebten Plüschlöwen sammeln"] = {
1269715,
},
["Geliebten Plüschwolf sammeln"] = {
1269716,
},
["Luma"] = {
1269889,
},
["Verrottete Holzplanke"] = {
1269898,
},
["Leuchtrankenwandleuchte aus Harandar sammeln"] = {
1269938,
},
["Leuchtrankenlaternenmast aus Harandar sammeln"] = {
1269943,
},
["Leuchtrankenlaterne aus Harandar sammeln"] = {
1269944,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_11WE_WildElves_Special_Mural05.M2"] = {
1269948,
},
["Waffenregal aus Silbermond sammeln"] = {
1269951,
},
["Purpurroten Läufer aus Silbermond sammeln"] = {
1269953,
},
["Pflaumenfarbenen Immersangteppich sammeln"] = {
1269956,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Decor_PlanterFloating01.m2"] = {
1269959,
},
["Vergoldeten Becher von Immersang sammeln"] = {
1269963,
},
["Gemütliches Kissen des Weltenwanderers sammeln"] = {
1269964,
},
["Pinsel des Mythenmachers"] = {
1269965,
},
["Vergoldeten Lichtholzkleiderschrank sammeln"] = {
1269968,
},
["Vergoldetes himmelblaues Wandtuch sammeln"] = {
1269974,
},
["Sanft schwebenden Blumentopf sammeln"] = {
1269989,
},
["Sonnenbeschienenen Glasspiegel sammeln"] = {
1270008,
},
["Ensemble: Stoffrüstung des galaktischen Aspiranten"] = {
1270075,
},
["Ensemble: Lederrüstung des galaktischen Aspiranten"] = {
1270090,
},
["Ensemble: Kettenrüstung des galaktischen Aspiranten"] = {
1270091,
},
["Ensemble: Plattenrüstung des galaktischen Aspiranten"] = {
1270092,
},
["Arsenal: Waffen des galaktischen Aspiranten"] = {
1270100,
},
["Ensemble: Stoffrüstung des galaktischen Kriegstreibers"] = {
1270109,
},
["Ensemble: Lederrüstung des galaktischen Kriegstreibers"] = {
1270110,
},
["Ensemble: Kettenrüstung des galaktischen Kriegstreibers"] = {
1270111,
},
["Ensemble: Plattenrüstung des galaktischen Kriegstreibers"] = {
1270112,
},
["Arsenal: Waffen des galaktischen Kriegstreibers"] = {
1270113,
},
["Prächtigen Lichtholztisch sammeln"] = {
1270129,
},
["Verzierten Lichtholztisch sammeln"] = {
1270130,
},
["Bücherregal des Magisters sammeln"] = {
1270131,
},
["Kuriositätenregal aus Silbermond sammeln"] = {
1270132,
},
["Schwebendes Turmregal sammeln"] = {
1270133,
},
["Drehende Bibliothek der Sin'dorei sammeln"] = {
1270134,
},
["Drehendes Archiv aus Silbermond sammeln"] = {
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
["Langen Schwarzschauertisch sammeln"] = {
1270139,
},
["Kuscheligen hellbraunen Grrgle sammeln"] = {
1270140,
},
["Robuste Leerenelfenkiste sammeln"] = {
1270141,
},
["Kuscheligen meerschaumfarbenen Grrgle sammeln"] = {
1270142,
},
["Kuscheligen safrangelben Grrgle sammeln"] = {
1270143,
},
["Kuscheligen salbeifarbenen Grrgle sammeln"] = {
1270144,
},
["Geheimnisvoller Brunnen"] = {
1270149,
},
["Umfunktionierte instabile Manazelle"] = {
1270337,
},
["Frühlingsblütenbaum sammeln"] = {
1270358,
},
["Frühlingsblütenbaumteich sammeln"] = {
1270359,
},
["Kuscheligen lavendelfarbenen Grrgle sammeln"] = {
1270360,
},
["Kuscheligen rosa Grrgle sammeln"] = {
1270361,
},
["Kuscheligen goldgelben Grrgle sammeln"] = {
1270362,
},
["Kuscheligen limettengrünen Grrgle sammeln"] = {
1270363,
},
["Kuscheligen orangen Grrgle sammeln"] = {
1270364,
},
["Kuscheligen himmelblauen Grrgle sammeln"] = {
1270365,
},
["Kuscheligen allianzblauen Grrgle sammeln"] = {
1270366,
},
["Kuscheligen horderoten Grrgle sammeln"] = {
1270367,
},
["Kuscheligen purpurfarbenen Grrgle sammeln"] = {
1270368,
},
["Kuscheligen grünen Grrgle sammeln"] = {
1270369,
1276134,
},
["Kuscheligen roten Grrgle sammeln"] = {
1270370,
},
["Kuscheligen blauen Grrgle sammeln"] = {
1270372,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_KnickKnack11.M2"] = {
1270373,
},
["Blubbernden Kessel der Haranir sammeln"] = {
1270377,
},
["Vorratstruhe der Amani sammeln"] = {
1270378,
},
["Korbkiste der Amani sammeln"] = {
1270380,
},
["Einfachen Korb der Amani sammeln"] = {
1270381,
},
["Collect [DNT] [AUTOGEN] 12TR_Amani_Storage_Basket02.m2"] = {
1270382,
},
["Gebundenen Korb der Amani sammeln"] = {
1270383,
},
["Zerfransten Gabenkorb der Amani sammeln"] = {
1270384,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Cooking_Ladle01.m2"] = {
1270385,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Structure_Statue03.M2"] = {
1270386,
},
["Verkorkte Flasche flüssiger Geheimnisse sammeln"] = {
1270445,
},
["Ersatzmurlocanzug"] = {
1270517,
},
["Flauschig-gemütliche fliegende Decke"] = {
1270520,
},
["Ruppig-gemütliche fliegende Decke"] = {
1270521,
},
["Gemütliche fliegende Bel'amethdecke"] = {
1270522,
},
["Gemütliche fliegende Silbermonddecke"] = {
1270523,
},
["Willie"] = {
1270553,
},
["Umhüllung der Naaru"] = {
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
["Robuste Leerenelfentruhe sammeln"] = {
1270629,
},
["Überflussumleiter"] = {
1270634,
},
["Ensemble: Sprießendes Gewand"] = {
1270653,
},
["Ensemble: Knochengespickte Tracht"] = {
1270664,
},
["Ensemble: Ahnenmooskleidung"] = {
1270669,
},
["Ensemble: Wuchernde Dornenrüstung"] = {
1270670,
},
["Arsenal: Waffen der Wurzellande"] = {
1270671,
},
["Lebhaftes Chlorozeros"] = {
1270673,
},
["Strahlendes Chlorozeros"] = {
1270675,
},
["Dachdeckerschindel der Klingenschlucht sammeln"] = {
1270683,
},
["Stapel von Dachdeckerschindeln der Klingenschlucht sammeln"] = {
1270684,
},
["Winzigen Heuballen sammeln"] = {
1270685,
},
["Baukran der Klingenschlucht sammeln"] = {
1270686,
},
["Amboss der Amani sammeln"] = {
1270720,
},
["Werkbank des Amanischmiedemeisters sammeln"] = {
1270721,
1306490,
},
["Horsttruhe öffnen"] = {
1270733,
},
["Heilige Tierleine"] = {
1270734,
},
["Schmiede der Amani sammeln"] = {
1270747,
},
["Smaragdverkrusteten Ritualschädel der Amani sammeln"] = {
1270748,
},
["Gaunahs skalierenden Hexschädel sammeln"] = {
1270749,
},
["Geläuterten volkstümlichen Spiegel sammeln"] = {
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
["Teppich des geliebten Haustiers sammeln"] = {
1270755,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_Sconce01.M2"] = {
1270756,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_Window_Interior01.M2"] = {
1270757,
},
["Kleines stabiles Holzrankgerüst sammeln"] = {
1270758,
},
["Strahlender Juwelenbinder"] = {
1270804,
},
["Ruhestein des Beutesuchers"] = {
1270814,
},
["Runden Tageslichtraum hinzufügen"] = {
1290139,
},
["Gefühlgenerator Mk. 7"] = {
1270879,
},
["Bündel mit Morgenlichtwappen des Abenteurers"] = {
1270905,
},
["Ehrwürdiges Säckchen mit Morgenlichtwappen des Veteranen"] = {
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
["Pilztruhe sammeln"] = {
1271024,
},
["Großzügigen Kasten des Tiefenforschers sammeln"] = {
1271025,
},
["Tabernakel der Zwielichtklinge sammeln"] = {
1271026,
},
["Ladenschild des Mitternachtsalchemisten sammeln"] = {
1271028,
},
["Ladenschild des Mitternachtsschmieds sammeln"] = {
1271029,
},
["Ladenschild des Mitternachtskochs sammeln"] = {
1271030,
},
["Ladenschild des Mitternachtsverzauberers sammeln"] = {
1271031,
},
["Ladenschild des Mitternachtsingenieurs sammeln"] = {
1271032,
},
["Ladenschild des Mitternachtsanglers sammeln"] = {
1271033,
},
["Ladenschild des Mitternachtskräuterkundigen sammeln"] = {
1271034,
},
["Ladenschild des Mitternachtsschreibers sammeln"] = {
1271035,
},
["Ladenschild des Mitternachtsjuweliers sammeln"] = {
1271036,
},
["Ladenschild des Mitternachtslederverarbeiters sammeln"] = {
1271037,
},
["Beute der Kernwächterin sammeln"] = {
1271038,
},
["Wurzelumwickeltes Reliquiar sammeln"] = {
1271039,
},
["Ewige Leerenliedkette"] = {
1271211,
},
["Runden cenarischen Teppich sammeln"] = {
1271214,
},
["Ensemble: Todesritterrüstung des galaktischen Gladiators"] = {
1271215,
},
["Ensemble: Dämonenjägerrüstung des galaktischen Gladiators"] = {
1271216,
},
["Ensemble: Druidenrüstung des galaktischen Gladiators"] = {
1271217,
},
["Ensemble: Ruferrüstung des galaktischen Gladiators"] = {
1271218,
},
["Ensemble: Jägerrüstung des galaktischen Gladiators"] = {
1271220,
},
["Heimsteinfußmatte sammeln"] = {
1271224,
},
["Ensemble: Magierrüstung des galaktischen Gladiators"] = {
1271227,
},
["Ensemble: Mönchrüstung des galaktischen Gladiators"] = {
1271230,
},
["Ensemble: Paladinrüstung des galaktischen Gladiators"] = {
1271232,
},
["Ensemble: Priesterrüstung des galaktischen Gladiators"] = {
1271235,
},
["Ensemble: Schurkenrüstung des galaktischen Gladiators"] = {
1271239,
},
["Ensemble: Schamanenrüstung des galaktischen Gladiators"] = {
1271241,
},
["Ensemble: Hexenmeisterrüstung des galaktischen Gladiators"] = {
1271243,
},
["Ensemble: Kriegerrüstung des galaktischen Gladiators"] = {
1271244,
},
["Arsenal: Waffen des galaktischen Gladiators"] = {
1271245,
},
["Ensemble: Todesritterrüstung des galaktischen Elitegladiators"] = {
1271246,
},
["Ensemble: Dämonenjägerrüstung des galaktischen Elitegladiators"] = {
1271247,
},
["Ensemble: Druidenrüstung des galaktischen Elitegladiators"] = {
1271248,
},
["Ensemble: Ruferrüstung des galaktischen Elitegladiators"] = {
1271249,
},
["Ensemble: Jägerrüstung des galaktischen Elitegladiators"] = {
1271250,
},
["Ensemble: Magierrüstung des galaktischen Elitegladiators"] = {
1271251,
},
["Ensemble: Mönchsrüstung des galaktischen Elitegladiators"] = {
1271252,
},
["Ensemble: Paladinrüstung des galaktischen Elitegladiators"] = {
1271253,
},
["Ensemble: Priesterrüstung des galaktischen Elitegladiators"] = {
1271254,
},
["Ensemble: Schurkenrüstung des galaktischen Elitegladiators"] = {
1271255,
},
["Ensemble: Schamanenrüstung des galaktischen Elitegladiators"] = {
1271256,
},
["Ensemble: Hexenmeisterrüstung des galaktischen Elitegladiators"] = {
1271257,
},
["Ensemble: Kriegerrüstung des galaktischen Elitegladiators"] = {
1271258,
},
["Arsenal: Waffen des galaktischen Elitegladiators"] = {
1271259,
},
["Uralten Kasten der Kaldorei sammeln"] = {
1271268,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Cooking_Food01.m2"] = {
1271269,
},
["Ladenschild des Mitternachtsbergarbeiters sammeln"] = {
1271270,
},
["Ladenschild des Mitternachtskürschners sammeln"] = {
1271271,
},
["Ladenschild des Mitternachtsschneiders sammeln"] = {
1271272,
},
["Schließkassette der Amani sammeln"] = {
1271273,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Cooking_Food02.m2"] = {
1271274,
},
["Voldy"] = {
1271988,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Cooking_Food03.m2"] = {
1271275,
},
["Aufschnittplatte aus Harandar sammeln"] = {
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
["Erbstücke von Atal'Aman"] = {
1271291,
},
["Gesegnetes Phönixei sammeln"] = {
1271354,
},
["Überquellendes Leuchtfeuer"] = {
1271425,
},
["Schlachtplanungskarte der Schreckensnarbe sammeln"] = {
1271486,
},
["Festes Kissen der Haranir sammeln"] = {
1271488,
},
["Vornehmes Lederkissen der Haranir sammeln"] = {
1271489,
},
["Warme Decke der Haranir sammeln"] = {
1271490,
},
["Unheimlichen leuchtenden Risspilz sammeln"] = {
1271491,
},
["Collect [DNT] [AUTOGEN] 12ESW_Main_Topiary_CubeYellow_B02.m2"] = {
1271492,
},
["Vorratsglas der Sin'dorei sammeln"] = {
1271493,
},
["Holzblockhocker sammeln"] = {
1271494,
},
["Collect [DNT] [AUTOGEN] 12TR_Amani_Crafting_ToolRack01.m2"] = {
1271495,
},
["Bratspieß des Tieftauchers sammeln"] = {
1271496,
},
["Waldhängematte aus Zul'Aman sammeln"] = {
1271497,
},
["Galaktische leerenvernarbte Barrikade sammeln"] = {
1271498,
},
["Dreistufiges Regal aus Zul'Aman sammeln"] = {
1271499,
},
["Trophäenrahmen der Amani sammeln"] = {
1271500,
},
["Wand-Tiertrophäe der Amani sammeln"] = {
1271501,
},
["Waffenständer aus Zul'Aman sammeln"] = {
1271502,
},
["Blühenden Schmelzofen sammeln"] = {
1271503,
},
["On'ohias Ruf sammeln"] = {
1271504,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Defense_Bow01.m2"] = {
1271505,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Defense_Quiver01.m2"] = {
1271506,
},
["Klagenden Pfeil der Haranir sammeln"] = {
1271507,
},
["Collect [DNT] [AUTOGEN] 12ESW_main_tree_cypressRed_a02.m2"] = {
1271508,
},
["Vergoldeten Wachenmast sammeln"] = {
1271509,
},
["Geweihte Flammenlaterne sammeln"] = {
1271510,
},
["Lichtblütenmooshügel sammeln"] = {
1271512,
},
["Vogelfutterspender der Rutaani sammeln"] = {
1271515,
},
["Vogelbad der Rutaani sammeln"] = {
1271516,
},
["Vogelsitzstange der Rutaani sammeln"] = {
1271517,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Ritual_Tome_Bloodknight01_Open.m2"] = {
1271518,
},
["Ritualtotem der Amani sammeln"] = {
1271519,
},
["Teufelsfalke der Spitzen"] = {
1271549,
},
["Durotardach der Pfotenfreunde-Hundehütte sammeln"] = {
1271555,
},
["Immersangdach der Pfotenfreunde-Hundehütte sammeln"] = {
1271556,
},
["Laubschattentaldach der Pfotenfreunde-Hundehütte sammeln"] = {
1271558,
},
["Robuste mobile Eiskiste sammeln"] = {
1271559,
},
["Große verkorkte Flasche flüssiger Geheimnisse sammeln"] = {
1271560,
},
["Kleine verkorkte Flasche flüssiger Geheimnisse sammeln"] = {
1271561,
},
["Konserviertes Geschenk von Gilneas sammeln"] = {
1271562,
},
["Goldenen Käfig des Blauvogels sammeln"] = {
1271563,
},
["Spielset mit Rückwand und Korb sammeln"] = {
1271564,
},
["Verrückte Rotkappe"] = {
1271680,
},
["Ungebundener Manawyrm"] = {
1271698,
},
["Esstisch der Amani sammeln"] = {
1271716,
},
["Hängende Kohlenpfanne der Amani sammeln"] = {
1271717,
},
["Fackel des Amaniwanderers sammeln"] = {
1271718,
},
["Ritualaltar der Amani sammeln"] = {
1271719,
},
["Räuchergefäß der Amani sammeln"] = {
1271720,
},
["Kriegstrommel der Amani sammeln"] = {
1271721,
},
["Kolossales Steinantlitz der Amani sammeln"] = {
1271722,
},
["Leerenlichtkohlenpfanne sammeln"] = {
1271723,
},
["Trainingsattrappe aus kosmischer Leere sammeln"] = {
1271724,
},
["Steuerkonsole der Domanaar sammeln"] = {
1271726,
},
["Beschwörungskristall aus kosmischer Leere sammeln"] = {
1271727,
},
["Kosmisches Fass sammeln"] = {
1271728,
},
["Kiste aus kosmischer Leere sammeln"] = {
1271730,
},
["Kosmische Leerentruhe sammeln"] = {
1271731,
},
["Gravitationskugel aus kosmischer Leere sammeln"] = {
1271732,
},
["Kugel aus kosmischer Leere sammeln"] = {
1271733,
},
["Kugel des galaktischen Kommandanten sammeln"] = {
1271734,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_KnickKnack12.M2"] = {
1271735,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_Plate01.m2"] = {
1271736,
},
["Lackierte Kun-Lai-Rikscha sammeln"] = {
1271782,
},
["Geschnitzten Götzen von Akil'zon, Loa des Sieges sammeln"] = {
1271784,
},
["Verziertes kosmisches Banner sammeln"] = {
1271785,
},
["Elegante Elfenbadewanne sammeln"] = {
1271786,
},
["Leere elegante Elfenbadewanne sammeln"] = {
1271787,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_Sofa_Medium01.m2"] = {
1271791,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_TableLight02.M2"] = {
1271792,
},
["Goldene Pandarensichtblende sammeln"] = {
1271810,
},
["Razeshi C."] = {
1271843,
},
["Ruhespore des Mykomanten"] = {
1299014,
},
["Zapmeister Betrachtungsgerät 3000 sammeln"] = {
1271900,
},
["Geweihte Berührung"] = {
1271918,
},
["Fußmatte von schlichter Eleganz sammeln"] = {
1271935,
},
["Einfach verzierte Vase mit Blumen sammeln"] = {
1271936,
},
["Vernichtender Sieg"] = {
1271973,
},
["Tiefenhändler beschwören"] = {
1271978,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_Worgen_Bench_02.M2"] = {
1272039,
},
["Donnertotembriefkasten sammeln"] = {
1272040,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_7NE_Nightelf_Chair03.M2"] = {
1272041,
},
["Himmelsgewebten Wandteppich der Amani sammeln"] = {
1272042,
},
["Grünberankten Wandteppich der Amani sammeln"] = {
1272043,
},
["Erdfarbenen Wandteppich der Amani sammeln"] = {
1272044,
},
["Leerenelfenfackel sammeln"] = {
1272045,
},
["Lagerfeuer aus kosmischer Leere sammeln"] = {
1272046,
},
["Blauen Wandteppich der Amani sammeln"] = {
1272047,
},
["Grünen Wandteppich der Amani sammeln"] = {
1272048,
},
["Braunen Wandteppich der Amani sammeln"] = {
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
["Leerengebundene Gefängniszelle sammeln"] = {
1272054,
},
["Chaotischen Leerenschlund sammeln"] = {
1272055,
},
["Offene Vorratstruhe der Domanaar sammeln"] = {
1272056,
},
["Bebänderte Vorratstruhe der Domanaar sammeln"] = {
1272057,
},
["Collect [DNT] [AUTOGEN] 12XP_Generic_BearTotem_Ice01.m2"] = {
1272058,
},
["Collect [DNT] [AUTOGEN] 12XP_Generic_ElementalFloatingRocks01.m2"] = {
1272059,
},
["Folterkristall des Imperators sammeln"] = {
1272060,
},
["Ei des voltaischen Trigore sammeln"] = {
1272061,
},
["Ritualmotor der Verschlingenden Schar sammeln"] = {
1272063,
},
["Robuste Leerenelfenbarrikade sammeln"] = {
1272087,
},
["Leerenelfenfass sammeln"] = {
1272088,
},
["Collect [DNT] [AUTOGEN] 12VE_VoidElf_Special_SingularityAnchor01_Base01.m2"] = {
1272089,
},
["Collect [DNT] [AUTOGEN] 12VE_VoidElf_Special_SingularityAnchor01_Bomb01.m2"] = {
1272090,
},
["Tiegel der unsteten Energien"] = {
1272091,
},
["Gabe der Geschwindigkeit"] = {
1272148,
1279743,
1279747,
},
["Täschchen mit Leerenlichtmergel des Tiefenforschers"] = {
1272164,
},
["Glutschwingenjungtier"] = {
1272165,
},
["Schieferbank der Amani sammeln"] = {
1272177,
},
["Galaktische Siegesflagge"] = {
1272178,
},
["Leerenelfenwaffenständer sammeln"] = {
1272186,
},
["Offene robuste Leerenelfentruhe sammeln"] = {
1272187,
},
["Collect [DNT] [AUTOGEN] 12VE_VoidElf_Storage_Crate04.m2"] = {
1272190,
},
["Säckchen des kosmischen Reisenden sammeln"] = {
1272191,
},
["Turmzelt der Ren'dorei sammeln"] = {
1272192,
},
["Collect [DNT] [AUTOGEN] 12VE_VoidElf_Structure_Tent02.m2"] = {
1272193,
},
["Ausreißer halten"] = {
1280563,
},
["Entpeinigung"] = {
1272270,
},
["Segen der Kraft"] = {
1272321,
},
["Kosmisches Ritual"] = {
1272307,
},
["Segen des Eifers"] = {
1272350,
},
["Tor der Kanalisation von Dalaran sammeln"] = {
1272373,
},
["Aufgerollten Skarabäusteppich sammeln"] = {
1272374,
},
["Ringbanner des Aspiranten sammeln"] = {
1272375,
},
["Wandregal aus Valdrakken sammeln"] = {
1272377,
},
["Kuscheligen meergrünen Grrgle sammeln"] = {
1272391,
},
["Kuscheligen braunen Grrgle sammeln"] = {
1272392,
},
["Kuscheligen flachsgelben Grrgle sammeln"] = {
1272393,
},
["Kuscheligen blutroten Grrgle sammeln"] = {
1272394,
},
["Kuscheligen quietschpinken Grrgle sammeln"] = {
1272396,
},
["Kuscheligen violetten Grrgle sammeln"] = {
1272397,
},
["Kuscheligen olivgrünen Grrgle sammeln"] = {
1272398,
},
["Kuscheligen pflaumenfarbenen Grrgle sammeln"] = {
1272399,
},
["Kuscheligen mandarinenorangen Grrgle sammeln"] = {
1272400,
},
["Kuscheligen saphirblauen Grrgle sammeln"] = {
1272401,
},
["Kuscheligen kleegrünen Grrgle sammeln"] = {
1272402,
},
["Kuscheligen pfirsichfarbenen Grrgle sammeln"] = {
1272403,
},
["Fenster des üppigen Gartens sammeln"] = {
1272404,
},
["Ultradonkürass"] = {
1272460,
},
["Interdimensionales Paketsignal"] = {
1272463,
},
["Kosmische Glocke"] = {
1272482,
},
["Glasierte Phiole der Sin'dorei sammeln"] = {
1272499,
},
["Fackel des Schattenrats sammeln"] = {
1272500,
},
["Größenveränderbares Allzweckzahnrad sammeln"] = {
1272501,
},
["Hausverteidigungsgerät sammeln"] = {
1272502,
},
["Würgetangbeutel sammeln"] = {
1272504,
},
["Sonnenleuchte von Dalaran sammeln"] = {
1272505,
},
["Spaßbrumms spaßige Zugwand sammeln"] = {
1272506,
},
["Gilnearischen Ersatzsattel sammeln"] = {
1272507,
},
["Banner \"Herz des Waldes\" sammeln"] = {
1272509,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_PA_innBench_01.M2"] = {
1272510,
},
["Flammenwiege aus Zul'Aman sammeln"] = {
1272511,
},
["Verhexte Grabeskohlenpfanne sammeln"] = {
1272512,
},
["Verhexungsschutz der Amani sammeln"] = {
1272513,
},
["Angelkanu der Amani sammeln"] = {
1272514,
},
["Abgenutztes Amaniruder sammeln"] = {
1272515,
},
["Leerenelfendeckenrolle sammeln"] = {
1272516,
},
["Verheißungsvollen Kuriositätenschaukasten sammeln"] = {
1272517,
},
["Verheißungsvollen Schreibtisch des Tintenmeisters sammeln"] = {
1272518,
},
["Verheißungsvollen Baum des Glücks sammeln"] = {
1272519,
},
["Verheißungsvolle Goldkarpfenlaterne sammeln"] = {
1272520,
},
["Verheißungsvollen Kaiserlöwen sammeln"] = {
1272521,
},
["Brann-O-Vision 3000"] = {
1272576,
},
["Astalors Peinproduzierer"] = {
1272690,
1272693,
},
["Prüfungen des Florafaunjägers"] = {
1272785,
},
["Alchemistengemisch der Arakkoa sammeln"] = {
1272805,
},
["Alchemistenflasche der Arakkoa sammeln"] = {
1272806,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_7NE_Druid_StoneRune01.M2"] = {
1272808,
},
["Flacker"] = {
1272852,
},
["Medusa"] = {
1272858,
},
["Dekorierten Untergrundtisch sammeln"] = {
1272869,
},
["Tauschhandelsstand von Loamm sammeln"] = {
1272870,
},
["Keramikschale von Loamm sammeln"] = {
1272871,
},
["Zaralekkerzen sammeln"] = {
1272872,
},
["Torbogen von Loamm sammeln"] = {
1272873,
},
["Klebrigen Niffenkrug sammeln"] = {
1272874,
},
["Zaralekschneckenwagen sammeln"] = {
1272875,
},
["Starkes Schnüffelräucherwerk sammeln"] = {
1272876,
},
["Undekorierten Untergrundtisch sammeln"] = {
1272877,
},
["Beräderten Topf von Loamm sammeln"] = {
1272878,
},
["Eimer des Flammenmeisters sammeln"] = {
1272879,
},
["Tellurische Leyblüte"] = {
1272939,
},
["\"Hol'da\"-Brettspiel sammeln"] = {
1273056,
},
["Glücksluchsmedaillon"] = {
1273106,
},
["Ensemble: Blutrote Gewänder des Höflings"] = {
1273109,
},
["Kai"] = {
1273131,
},
["Deaktiviertes Translokationsportal des Konsortiums sammeln"] = {
1273136,
},
["Herzhafte Niffennahrung sammeln"] = {
1273137,
},
["Kohlenpfannensockel aus Zul'Aman sammeln"] = {
1273138,
},
["Collect [DNT] [AUTOGEN] 12DU_MaisaraHills_Ritual_EncounterAltar01.M2"] = {
1273139,
},
["Schimmernder Sonnenpartikel"] = {
1273357,
},
["Ruhestein der Kernwächterin"] = {
1273401,
},
["Stolzstatue der Weltenwanderer sammeln"] = {
1274824,
},
["Holokreuzung der Draenei sammeln"] = {
1275561,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_WaterWell01.M2"] = {
1275562,
},
["[DNT] Generic - Update Interaction"] = {
1275652,
},
["Arsenal: Zwielichtklinge"] = {
1275718,
},
["Verstärktes Amanivordach sammeln"] = {
1275754,
},
["Kuscheligen tomatenroten Grrgle sammeln"] = {
1275763,
},
["Kuscheligen zitronengelben Grrgle sammeln"] = {
1275764,
},
["Kuscheligen zuckerwattefarbenen Grrgle sammeln"] = {
1275765,
},
["Kuscheligen minzgrünen Grrgle sammeln"] = {
1275766,
},
["Kuscheligen magentafarbenen Grrgle sammeln"] = {
1275767,
},
["Kuscheligen Abendrot-Grrgle sammeln"] = {
1275768,
},
["Kuscheligen malvenfarbenen Grrgle sammeln"] = {
1275769,
},
["Kuscheligen perlweißen Grrgle sammeln"] = {
1275771,
},
["Kuscheligen kohlenschwarzen Grrgle sammeln"] = {
1275773,
},
["Kuscheligen onyxfarbenen Grrgle sammeln"] = {
1275774,
},
["Kuscheligen hellen Grrgle sammeln"] = {
1275775,
},
["Kuscheligen wacholderfarbenen Grrgle sammeln"] = {
1275776,
},
["Ensemble: Viridiangewänder des Höflings"] = {
1275879,
},
["Ensemble: Azurblaue Gewänder des Höflings"] = {
1275881,
},
["Ensemble: Umbralgewänder des Höflings"] = {
1275882,
},
["Ensemble: Strahlende Gewänder des Höflings"] = {
1275883,
},
["Ensemble: Blutrote Bekleidung des Augurs"] = {
1275884,
},
["Ensemble: Viridianbekleidung des Augurs"] = {
1275892,
},
["Ensemble: Azurblaue Bekleidung des Augurs"] = {
1275893,
},
["Ensemble: Umbralbekleidung des Augurs"] = {
1275894,
},
["Ensemble: Strahlende Bekleidung des Augurs"] = {
1275896,
},
["Vergoldeter Amboss aus Silbermond"] = {
1276108,
},
["Dekorative Halterung aus Silbermond"] = {
1276109,
},
["Vergoldete Halterung aus Silbermond"] = {
1276110,
},
["Amboss der Ren'dorei"] = {
1276111,
},
["Meisterhafter Handwerkshammer"] = {
1276112,
},
["Erde aus Loamm sammeln"] = {
1276120,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Decor_DraperySet05.m2"] = {
1276124,
},
["Kuscheligen basilikumgrünen Grrgle sammeln"] = {
1276128,
},
["Kuscheligen leerenfarbenen Grrgle sammeln"] = {
1276129,
},
["Kuscheligen teuflischen Grrgle sammeln"] = {
1276130,
},
["Kuscheligen gespenstischen Grrgle sammeln"] = {
1276131,
},
["Kuscheligen smaragdgrünen Grrgle sammeln"] = {
1276132,
},
["Kuscheligen metallischen Grrgle sammeln"] = {
1276133,
},
["Kuscheligen kobaltblauen Grrgle sammeln"] = {
1276135,
},
["Kuscheligen blaugrünen Grrgle sammeln"] = {
1276136,
},
["Kuscheligen ockerbraunen Grrgle sammeln"] = {
1276137,
},
["Frühlingsblütentrittstein sammeln"] = {
1276140,
},
["Frühlingsblütensichtblende sammeln"] = {
1276141,
},
["Frühlingsblütentrittsteinduo sammeln"] = {
1276142,
},
["Frühlingsblütentrittsteintrio sammeln"] = {
1276143,
},
["Frühlingsblütentrittsteinset sammeln"] = {
1276144,
},
["Kombiniert die Teile"] = {
1276160,
},
["Prinzessin Blutfang"] = {
1276430,
},
["Ruhmesstatue der Weltenwanderer sammeln"] = {
1276489,
},
["Eleganten Lagertisch sammeln"] = {
1276634,
},
["Elegantes Elfenwaschbecken sammeln"] = {
1276636,
},
["Anu'shalla, Wegweisung der Schatten"] = {
1276650,
},
["Faser der lebenden Agonie"] = {
1276678,
},
["Magisterbildnis des Beutesuchers sammeln"] = {
1276749,
},
["Tüftlerbildnis des Beutesuchers sammeln"] = {
1276751,
},
["Astralenbildnis des Beutesuchers sammeln"] = {
1276753,
},
["Brecherbildnis des Beutesuchers sammeln"] = {
1276754,
},
["Amanibildnis des Beutesuchers sammeln"] = {
1276755,
},
["Rutaanibildnis des Beutesuchers sammeln"] = {
1276756,
},
["Verteidigerbildnis des Beutesuchers sammeln"] = {
1276757,
},
["Konsulbildnis des Beutesuchers sammeln"] = {
1276758,
},
["Exekutorbildnis des Beutesuchers sammeln"] = {
1276760,
},
["Fahrender-Ritter-Bildnis des Beutesuchers sammeln"] = {
1276761,
},
["Getriebenenbildnis des Beutesuchers sammeln"] = {
1276763,
},
["Dornsprecherbildnis des Beutesuchers sammeln"] = {
1276765,
},
["Zwielichtbildnis des Beutesuchers sammeln"] = {
1276766,
},
["Magisterbüste des Beutesuchers sammeln"] = {
1276768,
},
["Tüftlerbüste des Beutesuchers sammeln"] = {
1276769,
},
["Astralbüste des Beutesuchers sammeln"] = {
1276772,
},
["Brecherbüste des Beutesuchers sammeln"] = {
1276773,
},
["Amanibüste des Beutesuchers sammeln"] = {
1276774,
},
["Rutaanibüste des Beutesuchers sammeln"] = {
1276775,
},
["Verteidigerbüste des Beutesuchers sammeln"] = {
1276776,
},
["Konsulbüste des Beutesuchers sammeln"] = {
1276777,
},
["Exekutorbüste des Beutesuchers sammeln"] = {
1276778,
},
["Fahrender-Ritter-Büste des Beutesuchers sammeln"] = {
1276779,
},
["Getriebenenbüste des Beutesuchers sammeln"] = {
1276780,
},
["Dornsprecherbüste des Beutesuchers sammeln"] = {
1276783,
},
["Zwielichtbüste des Beutesuchers sammeln"] = {
1276785,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Crafting_Tongs01.m2"] = {
1276786,
},
["Seichtwassernetz"] = {
1277090,
},
["Dreifadennetz"] = {
1277091,
},
["Vorrat öffnen"] = {
1277169,
},
["Himmelbett der Haranir sammeln"] = {
1277171,
},
["Fungianischen Rankenzaun sammeln"] = {
1277172,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Navigation_Fence02.m2"] = {
1277173,
},
["Plinthe des Beutesuchers sammeln"] = {
1277174,
},
["Verzierte Plinthe des Beutesuchers sammeln"] = {
1277175,
},
["Ren'doreibildnis des Beutesuchers sammeln"] = {
1277176,
},
["Weltenwandererbildnis des Beutesuchers sammeln"] = {
1277177,
},
["Ren'doreibüste des Beutesuchers sammeln"] = {
1277178,
},
["Weltenwandererbüste des Beutesuchers sammeln"] = {
1277179,
},
["Sanktuario-Schachspielkollektion"] = {
1277191,
},
["Instabiler Mechagonstandortwechsel"] = {
1277282,
},
["Sonettseiten zusammenfügen"] = {
1277307,
},
["Hochhängenden Schüsselkronleuchter der Klingenschlucht sammeln"] = {
1277392,
},
["Schüsselkronleuchter der Klingenschlucht sammeln"] = {
1277393,
},
["Tiefhängenden Schüsselkronleuchter der Klingenschlucht sammeln"] = {
1277394,
},
["Seiten wiederherstellen"] = {
1277423,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Furniture_Table01.m2"] = {
1277437,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Furniture_Table03.m2"] = {
1277439,
},
["Goldene Bezwingertrophäe für den Marsch auf Quel'Danas sammeln"] = {
1277440,
},
["Goldene Bezwingertrophäe für den Traumriss sammeln"] = {
1277441,
},
["Goldene Bezwingertrophäe für die Leerenspitze sammeln"] = {
1277442,
},
["Elegant ausstaffierte Chaiselongue sammeln"] = {
1277650,
},
["[DNT] Looted Boar - Transform CDI"] = {
1277668,
},
["Frühlingsblütenteeservice sammeln"] = {
1277669,
},
["Frühlingsblütentisch sammeln"] = {
1277670,
},
["Pilztisch des üppigen Gartens sammeln"] = {
1277671,
},
["Verheißungsvollen Holzstuhl sammeln"] = {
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
["Netherschröpfer"] = {
1277679,
},
["Definitiv kein Stein"] = {
1277697,
},
["Tretdose"] = {
1277701,
},
["Mehrdeutiger Stein"] = {
1277702,
},
["Des anderen Schatz"] = {
1277705,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Lighting_LampPost01.m2"] = {
1277750,
},
["[DNT] [AUTOGEN] Collect - Anim doesn't play - Self-Pouring 590 Quel'Lithien Red"] = {
1277751,
},
["Vergoldeten Pavillon aus Silbermond sammeln"] = {
1277766,
},
["Hecke des üppigen Gartens sammeln"] = {
1277810,
},
["Pilztopf des üppigen Gartens sammeln"] = {
1277811,
},
["Pilzpicknick des üppigen Gartens sammeln"] = {
1277812,
},
["Frühlingsblütenlaterne sammeln"] = {
1277813,
},
["Friedlichen Frühlingsblütengarten sammeln"] = {
1277814,
},
["Frühlingsblütenteich sammeln"] = {
1277815,
},
["Seelenwinderverdeck sammeln"] = {
1277817,
},
["Flaches Schlangenhautverdeck sammeln"] = {
1277818,
1306508,
},
["Ensemble: Raffinierte Rüstung des Beutesuchers"] = {
1277891,
},
["Ensemble: Geschmeidige Rüstung des Beutesuchers"] = {
1277892,
},
["Ensemble: Robuste Rüstung des Beutesuchers"] = {
1277893,
},
["Ensemble: Polierte Rüstung des Beutesuchers"] = {
1277894,
},
["Kurze hängende Gasthauslaterne sammeln"] = {
1277985,
},
["Große Garteneinheit der Salzzahnuntiefen sammeln"] = {
1277986,
},
["Große Garteneinheit mit Klingenschluchtkaktus sammeln"] = {
1277987,
},
["Große Garteneinheit mit Klingenschluchtblumen sammeln"] = {
1277988,
},
["Große Garteneinheit der Runentotemfülle sammeln"] = {
1277989,
},
["Große Garteneinheit des Felsdornhochlands sammeln"] = {
1277990,
},
["Große Garteneinheit des äußeren Ufers sammeln"] = {
1277991,
},
["Große Garteneinheit der Gründerspitze sammeln"] = {
1277994,
},
["Große Garteneinheit der Nebelwaldsenke sammeln"] = {
1277995,
},
["Große Garteneinheit der Goldenen Eichen sammeln"] = {
1277996,
},
["Große Garteneinheit des Felsschleierkamms sammeln"] = {
1277997,
},
["Granitkopfsteinpfad: Ecke sammeln"] = {
1277998,
},
["Granitkopfsteinpfad: Bogen sammeln"] = {
1277999,
},
["Hängende Gasthauslaterne sammeln"] = {
1278013,
},
["Lange hängende Gasthauslaterne sammeln"] = {
1278014,
},
["Altar der Shul'ka sammeln"] = {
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
["Dunduns Überflussreisemethode"] = {
1278093,
},
["Spektrale Snacks werfen"] = {
1278220,
},
["Granitkopfsteinpfad: Lang sammeln"] = {
1278237,
},
["Granitkopfsteinpfad sammeln"] = {
1278238,
},
["Strahlende Bezwingertrophäe für den Marsch auf Quel'Danas sammeln"] = {
1278755,
},
["Strahlende Bezwingertrophäe für den Traumriss sammeln"] = {
1278756,
},
["Strahlende Bezwingertrophäe für die Leerenspitze sammeln"] = {
1278757,
},
["Ensemble: Gewänder des Tieftauchers"] = {
1278883,
},
["Ensemble: Gewandung des Überflusses"] = {
1278884,
},
["[PH] Hara'ti Set - Yellow"] = {
1278887,
},
["[PH] Hara'ti Set - Blue"] = {
1278888,
},
["Herzhafte Silbermondparade"] = {
1278895,
},
["Herzhaftes blühendes Festmahl"] = {
1278909,
},
["Herzhaftes Potpourri der Quel'dorei"] = {
1278915,
},
["Herzhafte Harandarfeier"] = {
1278929,
},
["[DNT] [AUTOGEN] Collect DR_DRAENEI_HOLORUNES02.M2 - Do not use - duplicate"] = {
1278996,
},
["Auge von Acherus sammeln"] = {
1278997,
},
["Feuerprobenvotivständer sammeln"] = {
1278998,
},
["Trainingsattrappe der Amani sammeln"] = {
1278999,
},
["Thalassischer Alchemieschutzanzug"] = {
1279123,
},
["Thalassische Kochmütze"] = {
1279124,
},
["Thalassische Verzaubererhaube"] = {
1279125,
},
["Thalassische Kräuterkundlergugel"] = {
1279128,
},
["Thalassische Schneiderkluft"] = {
1279129,
},
["[DNT] Hookshot"] = {
1279217,
},
["Verzierten elfischen Ofen sammeln"] = {
1279319,
},
["Steingeschmiedeter Wächter"] = {
1279352,
},
["Blauflammenkronleuchter der Amani sammeln"] = {
1279374,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Ritual_Tome02_Open.m2"] = {
1279375,
},
["Verzierten kosmischen Tisch sammeln"] = {
1279376,
},
["Lagerfeuergrill der Klingenschlucht sammeln"] = {
1279377,
},
["Strohballen der Gründerspitze sammeln"] = {
1279378,
},
["Eiserne Kerzenscheinlaterne sammeln"] = {
1279396,
},
["Die Leere füttern"] = {
1279511,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_7NB_Nightborn_Fountain03.M2"] = {
1279660,
},
["Eleganten Elfenbrunnen sammeln"] = {
1279661,
},
["Stall des üppigen Gartens sammeln"] = {
1279662,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_Candelabra01.m2"] = {
1279663,
},
["Geläuterte volkstümliche Kerze sammeln"] = {
1279664,
},
["[DNT] [AUTOGEN] Collect 12PH_Opulent_Chair_Dining_Small01.M2"] = {
1279665,
},
["Gebietstotem der Amani sammeln"] = {
1279670,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Crafting_Anvil01.m2"] = {
1279671,
},
["Offene Leerenelfendeckenrolle sammeln"] = {
1279672,
},
["Collect [DNT] [AUTOGEN] 12AL_ArmyofLight_Defense_WeaponRack01.m2"] = {
1279673,
},
["Goldenen Zaun des strahlenden Spähers sammeln"] = {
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
["Entgiftender Wickel"] = {
1279975,
},
["Kastenschlüsselkleber"] = {
1280020,
},
["Trollschriftrolle des Regenbogenrollens"] = {
1280169,
},
["Geläuterten Elfenspiegel sammeln"] = {
1280260,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Bed_Small01.M2"] = {
1280261,
},
["Banner der Fünf Sonnenaufgänge sammeln"] = {
1280311,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_7NB_Nightborn_Bookshelf01_filled.M2"] = {
1280312,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_Chandelier02.m2"] = {
1280313,
},
["Ritualmonolith von Ula'tek sammeln"] = {
1280314,
},
["Fokus des Giftgelehrten sammeln"] = {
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
["Gnomatischer Projektor"] = {
1280448,
},
["'Holz finden' lernen"] = {
1280456,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_7NB_Nightborn_Fountain02.M2"] = {
1280493,
},
["Geläuterte Kaldoreikerze sammeln"] = {
1280494,
},
["Gasthauskrug"] = {
1280595,
},
["Einfacher Becher"] = {
1280627,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_7SR_SteppingStone_B01.M2 - duplicate do not use"] = {
1280650,
},
["Galaktischer Lack des Eroberers"] = {
1280759,
},
["Galaktische Lackfarbe des Eroberers"] = {
1280764,
},
["Lose Strohhalme sammeln"] = {
1280848,
},
["Raffinierter Kelch"] = {
1280849,
},
["Schwerer Krug"] = {
1280850,
},
["Bambustablett"] = {
1280851,
},
["Dekorativer Käse"] = {
1280855,
},
["Foliant des Historikers"] = {
1280865,
},
["Argentumbezwingertrophäe für den Traumriss sammeln"] = {
1280916,
},
["Argentumbezwingertrophäe für den Marsch auf Quel'Danas sammeln"] = {
1280917,
},
["Gabe des Elans"] = {
1280923,
1280924,
1280925,
},
["Ausbildungshandbuch der Blutritter"] = {
1280929,
},
["Buchband des Knappen der Silbernen Hand"] = {
1280930,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12BE_BloodElf_Navigation_SecretDoor03.M2"] = {
1280942,
},
["Kaiserlicher Krug"] = {
1280950,
},
["Rustikaler Becher"] = {
1281013,
},
["Sonnenschwingenjungtier"] = {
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
["Verstreute Strohhalme sammeln"] = {
1281321,
},
["Verwehte Strohhalme sammeln"] = {
1281322,
},
["Zertrampelte Strohhalme sammeln"] = {
1281323,
},
["Wandlaterne der Gründerspitze sammeln"] = {
1281324,
},
["Befestigte Gasthauslaterne sammeln"] = {
1281325,
},
["Rostiges Behältnis"] = {
1281328,
},
["Beschworene illusorische Verzierung: Blühendes Licht"] = {
1281332,
},
["Beschworene illusorische Verzierung: Umarmung der Natur"] = {
1281333,
},
["Beschworene illusorische Verzierung: Leerenberührt"] = {
1281334,
},
["Endloser Kodex des blühenden Lichts"] = {
1281342,
},
["Endloser Kodex der Anmut der Natur"] = {
1281348,
},
["Endloser Kodex der Leerenberührten"] = {
1281349,
},
["Endlosen Kodex des blühenden Lichts sammeln"] = {
1281355,
},
["Endlosen Kodex der Anmut der Natur sammeln"] = {
1281356,
},
["Endlosen Kodex der Leerenberührten sammeln"] = {
1281357,
},
["Argentumbezwingertrophäe für die Leerenspitze sammeln"] = {
1281392,
},
["Trinkglas"] = {
1281452,
},
["Leerenlichtbindungen"] = {
1281581,
},
["Käseplatte"] = {
1281667,
},
["Entzündetes Signalfeuer"] = {
1281673,
1281674,
},
["Jan'alais Glut"] = {
1281691,
},
["Jan'alais Atem"] = {
1281693,
1288219,
},
["Angebrannter Donut"] = {
1281702,
},
["Beschworene Bank"] = {
1282018,
},
["Zwinkis Halsband"] = {
1282029,
},
["12.1 Delves - Mixed01 - V04 - Ingredients: Large"] = {
1282081,
},
["Eisernes gilnearisches Streitross"] = {
1282268,
},
["Reiseruntzid aus Mühlenbern"] = {
1282274,
},
["Rebellenruntzid aus Lohenscheit"] = {
1282275,
},
["Loyalistenruntzid aus Gilneas"] = {
1282276,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Opulent_Sofa_Medium01.M2"] = {
1282418,
},
["Ensemble: Loyalistenbekleidung aus Gilneas"] = {
1282420,
},
["Ensemble: Loyalistenbekleidung aus Glutstein"] = {
1282421,
},
["Ensemble: Rebellenbekleidung aus Lohenscheit"] = {
1282424,
},
["Ensemble: Reisekleidung aus Mühlenbern"] = {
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
["Lampe der Sin'dorei im Tiffinstil sammeln"] = {
1282449,
},
["Blütenrückenbaumaffe"] = {
1282450,
},
["Bernrückenbaumaffe"] = {
1282453,
},
["Ewigkeitskernbirnenknaller"] = {
1282455,
},
["P.U.F.F. x3"] = {
1282456,
},
["Gewehr des thalassischen Wettkämpfers"] = {
1282457,
},
["Brecherbiene"] = {
1282471,
},
["Ballaststein"] = {
1282581,
},
["12.1 Delves - Mixed01 - V04 - Ingredients: Small"] = {
1282661,
},
["[DNT] Sanctum's Decree"] = {
1282741,
},
["Teppich des üppigen Gartens sammeln"] = {
1282788,
},
["Schriftrolle der Reflexion"] = {
1282789,
},
["Akiki"] = {
1282832,
},
["Flüchtiger Alnstaubschutz"] = {
1282888,
},
["Leerenverderbter Falkenschreiter"] = {
1282936,
},
["Blitzbauchdrüse werfen"] = {
1282990,
},
["Ensemble: Blauer Sonnenläuferschutz"] = {
1283002,
},
["Hexblitz"] = {
1283079,
},
["Zan"] = {
1283105,
},
["Fragmentierter Lichtsplitter"] = {
1283377,
},
["Rätselhaftes Gruftrelikt"] = {
1283380,
},
["Ensemble: Bemaltes Schlachtgewand des Abendläufers"] = {
1283382,
},
["Regenbogenläufer"] = {
1283386,
},
["Schuppentierpanzerung"] = {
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
["Chaiselongue der Felsquellen sammeln"] = {
1283501,
},
["Harzraptorsalbe"] = {
1283502,
},
["Collect [DNT] [AUTOGEN] 12PH_Shop_Spring_CherryBlossom_HangingLight01.m2"] = {
1283504,
},
["Ensemble: Bemaltes Schlachtgewand des Sonnenbringers"] = {
1283515,
},
["Ensemble: Bemaltes Schlachtgewand des Morgenjägers"] = {
1283673,
},
["Schriftrolle des Suchens"] = {
1283790,
},
["Zothschwingendunkelsucher"] = {
1283837,
},
["Zothschwingentiefensucher"] = {
1283838,
},
["[PH] Giant Eagle Sunwalker Mount Blue"] = {
1283906,
},
["Dämmergezeichneter Sonnenroc"] = {
1283908,
},
["Flammengezeichneter Sonnenroc"] = {
1283910,
},
["[PH] Giant Eagle Sunwalker Mount White"] = {
1283911,
},
["Ensemble: Blaues Sonnenläufertotem"] = {
1283969,
},
["Ensemble: Dunkles Sonnenläufertotem"] = {
1283980,
},
["Ensemble: Goldenes Sonnenläufertotem"] = {
1283985,
},
["Ensemble: Weißes Sonnenläufertotem"] = {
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
["Geläuterte elfische Glühlampe sammeln"] = {
1284117,
},
["[DNT] Grant Field Accolade - Currency"] = {
1284514,
},
["Arsenal: Waffen des Drachenverwüsters"] = {
1284566,
},
["Arsenal: Höllenblütenwaffen"] = {
1284569,
},
["[DNT] Preyseeker's Prize"] = {
1284573,
},
["Aschener Goldkataklysmus"] = {
1284640,
},
["Sha-verzerrter Reitwolf"] = {
1284679,
},
["Myzel des Sporenherrschers"] = {
1284696,
},
["Rußpfote"] = {
1284800,
},
["Leuchtender Sporengleiter"] = {
1284973,
},
["Köstliche Sporenhappen kombinieren"] = {
1284976,
},
["Spitze Stachelschnecke"] = {
1284999,
},
["Verschlingende Ritualspitze sammeln"] = {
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
["Schankkellner Bobs \"Waffen verboten\"-Ständer sammeln"] = {
1285118,
},
["Blütenring des Sporenrufers"] = {
1285138,
},
["Rottmoors Sporenherz"] = {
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
["Schleier der Domanaar"] = {
1294419,
},
["Palmenspross aus Zuldazar sammeln"] = {
1285511,
},
["Ausgewachsene Palme aus Zuldazar sammeln"] = {
1285512,
},
["Heranwachsende Palme aus Zuldazar sammeln"] = {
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
["Verheißungsvollen Picknickkorb sammeln"] = {
1285734,
},
["Verheißungsvolle Brotzeitbox sammeln"] = {
1285735,
},
["Pin-o-Matic-Kamera"] = {
1285766,
},
["Geschlossenen Kochtopf der Sin'dorei sammeln"] = {
1285829,
},
["Offenen Kochtopf der Sin'dorei sammeln"] = {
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
["Kochtopfdeckel der Sin'dorei sammeln"] = {
1285875,
},
["Schlangenruferstachel sammeln"] = {
1285876,
},
["Sha-verzerrte Eule"] = {
1285897,
},
["Überraschung aus Landros goldener Beutekiste"] = {
1286271,
},
["Bestickte Pustelfangtasche sammeln"] = {
1286526,
},
["Schuppenhautbeutel mit Fangzahn sammeln"] = {
1286527,
},
["Ensemble: Azsharas Dunkelschuppengewandung"] = {
1286531,
},
["Ensemble: Azsharas Tiefenschuppengewandung"] = {
1286532,
},
["Bündel mit Nebelwappen des Abenteurers"] = {
1286592,
},
["Säckchen mit Nebelwappen des Champions"] = {
1286602,
},
["Paket mit Nebelwappen des Helden"] = {
1286604,
},
["Tasche mit Nebelwappen des Veteranen"] = {
1286605,
},
["Leerenverderbter Hexadler"] = {
1286606,
},
["Leerenvernarbtes Adlerküken"] = {
1286610,
},
["Triumphales Säckchen mit Nebelwappen des Champions"] = {
1286611,
},
["Feierliches Paket mit Nebelwappen des Helden"] = {
1286612,
},
["Glorreiche Sammlung mit Nebelwappen der Mythen"] = {
1286613,
},
["Ehrwürdiges Säckchen mit Nebelwappen des Veteranen"] = {
1286614,
},
["Klops"] = {
1286634,
},
["Überladener Manaling"] = {
1287339,
},
["Leerenberührter Schnappdrache"] = {
1287357,
},
["Leerenverderbter Luchs"] = {
1287359,
},
["Leerengebadeter Schnappdrache"] = {
1287374,
},
["Leerenberührtes Küken"] = {
1287376,
},
["Leerenberührtes Luchsjunges"] = {
1287380,
},
["Lichthakengreifer"] = {
1287466,
},
["Mini-Kruul"] = {
1287493,
},
["Furiostraza"] = {
1287534,
},
["Vergifteter Parasit"] = {
1287537,
},
["Ensemble: Verziertes Grafengewand"] = {
1287542,
},
["Knotiger Sumpfstock"] = {
1287583,
},
["Ätzender Windling"] = {
1287592,
},
["Gelbsüchtiger Kriecher"] = {
1287593,
},
["Nachtfellkapara"] = {
1287594,
},
["Geschmeidiger Schlangenbeißer"] = {
1287598,
},
["Steter Quakfrosch"] = {
1287599,
},
["Verfluchte Brut"] = {
1287600,
},
["Herbstschnappling"] = {
1287603,
},
["Gerettetes Drachenfalkenküken"] = {
1287849,
},
["Leerenerfüllte Geistbrecherbrut"] = {
1287856,
},
["Zwielicht verbannen"] = {
1287974,
},
["Geist bannen"] = {
1288068,
},
["Schlangenhautfutter"] = {
1288335,
1296550,
},
["Zappelndes Capybara"] = {
1288378,
},
["Cappy"] = {
1288380,
},
["Neugieriges Luchsjunges"] = {
1288381,
},
["Ensemble: Sonnenerhelltes Blütentuch"] = {
1288433,
},
["Ensemble: Scharlachrotes Blütentuch"] = {
1288438,
},
["Ensemble: Rosiges Blütentuch"] = {
1288441,
},
["Ensemble: Azurblaues Blütentuch"] = {
1288444,
},
["Gestohlenes Artefakt"] = {
1288723,
},
["Dunklen Obelisken sammeln"] = {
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
["Gartenschaukel der Sin'dorei sammeln"] = {
1288729,
},
["Giftjadekette sammeln"] = {
1288742,
},
["Gefiederter Talisman von Ula'tek sammeln"] = {
1288743,
},
["Offene Schlangenreliquie sammeln"] = {
1288745,
},
["Finnenelritzenköder"] = {
1288763,
},
["Plecoflossenköder"] = {
1288766,
},
["Düsterschwimmerfleisch"] = {
1288768,
},
["Druckaugenglas"] = {
1288771,
},
["Glühlein"] = {
1288774,
},
["Zwielichtobelisken sammeln"] = {
1288843,
},
["Galaktische Leerensplitter kombinieren"] = {
1288884,
},
["Galaktische Leerenmatrix"] = {
1288889,
},
["Gelege von Ula'tek sammeln"] = {
1288966,
},
["Schlüssel zusammensetzen"] = {
1289036,
},
["[DNT] Major Attack Completed Aura"] = {
1289083,
},
["Ensemble: Rechtschaffener Gesetzeshüter"] = {
1289099,
},
["Ensemble: Gesetzloser der Blutwacht"] = {
1289100,
},
["Ensemble: Gesetzloser der Dämmerwache"] = {
1289101,
},
["Ensemble: Gesetzeshüter des Ödlands"] = {
1289104,
},
["Ensemble: Mitternächtlicher Gesetzloser"] = {
1289108,
},
["Ei von Ula'tek sammeln"] = {
1289113,
},
["Zerstörtes Gelege von Ula'tek sammeln"] = {
1289118,
},
["Ula'teks Geschenk"] = {
1291581,
},
["Schlüsselsteinaffix hinzufügen: Lindormis Rat"] = {
1289155,
},
["Belohnung des Lichtwächters"] = {
1289221,
},
["Überrest von Hakkar"] = {
1289281,
},
["Relikt von Dambala"] = {
1289283,
},
["Bildnis von Hethiss"] = {
1289284,
},
["Götze von Sseratus"] = {
1289285,
},
["Symbol von Mot'amra"] = {
1289287,
},
["Geisterhafter Kreischer des Grafen"] = {
1289296,
},
["Titel: Freiwillige(r)"] = {
1289351,
},
["Titel: Bemühte(r) Bürger(in)"] = {
1289357,
},
["Behausungszubehör sammeln: Baumhaus des üppigen Gartens - Basis"] = {
1289358,
},
["Behausungszubehör sammeln: Baumhaus des üppigen Gartens - Tür"] = {
1291538,
},
["Behausungszubehör sammeln: Baumhaus des üppigen Gartens - Dach"] = {
1291539,
},
["Titel: Rückgrat des Reiches"] = {
1289362,
},
["Titel: Der/Die Philanthrop(in)"] = {
1289363,
},
["Titel: Der/Die Ewigwährende"] = {
1289364,
},
["Titel: Weltspitze"] = {
1289365,
},
["Titel: Top Ten von Azeroths Jugend"] = {
1289367,
},
["Titel: Vorbild einer Ära"] = {
1289370,
},
["Titel: Große(r) Bruder/Schwester"] = {
1289371,
},
["Kafa-Stärkung"] = {
1289374,
},
["Ruhm bei der Ritualstätte"] = {
1289514,
1292799,
1292800,
},
["Feldauszeichnungen"] = {
1289516,
1298536,
1298537,
},
["Ritualbeute"] = {
1289518,
1289829,
1289830,
1289831,
1289832,
1289833,
},
["Giftiges Tentakel sammeln"] = {
1289634,
},
["Triefende Übelnarbenbarrikade sammeln"] = {
1289635,
},
["Garten"] = {
1289667,
},
["Konzentrierter Silbermondheiltrank"] = {
1289744,
1295247,
},
["Flüssiger Ruhm"] = {
1289745,
1295132,
},
["Verlockendes Allheilmittel"] = {
1289746,
1295015,
},
["Schlüsselsteinkarte festlegen: Altar der Fänge"] = {
1289791,
},
["Schlüsselsteinkarte festlegen: Mördergasse"] = {
1289792,
},
["Schlüsselsteinkarte festlegen: Arena der Leerennarbe"] = {
1289793,
},
["Schlüsselsteinkarte festlegen: Nalorakks Bau"] = {
1289794,
},
["Schlüsselsteinkarte festlegen: Das blendende Tal"] = {
1289795,
},
["Foliant der Könige sammeln"] = {
1289826,
},
["Velens Kummer"] = {
1290000,
},
["Glöckchen"] = {
1290269,
},
["Geläuterten Taurentopf sammeln"] = {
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
["Eiserne Fackel des Wachmanns sammeln"] = {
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
["Geläuterten Irdenentopf sammeln"] = {
1290297,
},
["Baumhaus des üppigen Gartens sammeln"] = {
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
["Vantusrune: Gezeiten"] = {
1290561,
1303164,
1303166,
},
["Schlafmatte"] = {
1290644,
},
["Ensemble: Varians azurblaues Drachengewand"] = {
1290952,
},
["Prestigeträchtiges Banner des Umbralchampions"] = {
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
["Verheißungsvolles grünes Becken sammeln"] = {
1291006,
},
["Verheißungsvollen Steinlöwen sammeln"] = {
1291007,
},
["Orchestrion der widerhallenden Sühne sammeln"] = {
1291008,
},
["Thron der unterjochten Seelen sammeln"] = {
1291009,
},
["Glühwürmchenglas für den Strand sammeln"] = {
1291010,
},
["Quadratischen Wollteppich sammeln"] = {
1291011,
},
["Ritualstein von Ula'tek sammeln"] = {
1291012,
},
["Giftigen Scheiterhaufen sammeln"] = {
1291013,
},
["Giftgebundene Seile sammeln"] = {
1291014,
},
["Luchsgeschirr"] = {
1291046,
},
["Kleinen Holzstapel sammeln"] = {
1291114,
},
["Leeren hölzernen Werkzeugkasten sammeln"] = {
1291115,
},
["Arkfruchtschale aus Suramar sammeln"] = {
1291116,
},
["Kleinen dekorativen Opal aus Dornogal sammeln"] = {
1291117,
},
["Dekorativen Opal aus Dornogal sammeln"] = {
1291118,
},
["Großen dekorativen Opal aus Dornogal sammeln"] = {
1291119,
},
["Frühlingspanda"] = {
1291315,
},
["Sonnenflimmertreibmotte"] = {
1291367,
},
["Frühlingsblütenbaumhaus sammeln"] = {
1291534,
},
["Behausungszubehör sammeln: Frühlingsblütenbaumhaus - Basis"] = {
1291535,
},
["Behausungszubehör sammeln: Frühlingsblütenbaumhaus - Tür"] = {
1291536,
},
["Behausungszubehör sammeln: Frühlingsblütenbaumhaus - Dach"] = {
1291537,
},
["Ätzende Seele"] = {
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
["Schlangenmaul"] = {
1291580,
},
["Ätzende Abänderung"] = {
1291585,
},
["Sha-verzerrtes Hippogryphenjunges"] = {
1291667,
},
["Abscheuliche Legierung"] = {
1291682,
},
["Ritualstein des Jägers"] = {
1291683,
1297382,
},
["Gewundenes Schlangenauge"] = {
1291687,
1297384,
},
["Polierter Ammolit"] = {
1291690,
1296982,
},
["Verzierter Reißzahn"] = {
1291691,
1296870,
},
["Waffe - Ritual der Hash'ey"] = {
1291694,
},
["Ätzendes Auge"] = {
1291701,
},
["Ätzende Schuppe"] = {
1291702,
},
["Ätzender Flügel"] = {
1291705,
},
["Griff des Viperlings"] = {
1291723,
},
["Verpestende Wolke"] = {
1291724,
},
["Blick des Gorgoneion"] = {
1291725,
},
["Schwebenden Leerenelfentisch sammeln"] = {
1291783,
},
["Runenpergament sammeln"] = {
1291799,
},
["Leerentintenfass sammeln"] = {
1291804,
},
["Leerenflammenkerze sammeln"] = {
1291871,
},
["Leerenelfenschreiberpult sammeln"] = {
1291875,
},
["Ritualgefäß des Seelenwinders"] = {
1291885,
1291894,
},
["Ätzendes Herz"] = {
1292056,
},
["Brodelnder Kern des Hüters"] = {
1292065,
},
["Phiole mit unerschrockener Limonade"] = {
1292077,
},
["Koboldkerzensammlung sammeln"] = {
1292079,
},
["Großen Exodarkristall sammeln"] = {
1292080,
},
["Laterne der Brauerei Sturmbräu sammeln"] = {
1292081,
},
["X-TREM Feuerwerkrakete der Schwarzmeer AG"] = {
1292102,
},
["Ätzender Schwanz"] = {
1292114,
},
["Lithischer Federschmuck"] = {
1292159,
},
["Ätzende Pustel"] = {
1292230,
},
["Ouroborischer Kreislauf"] = {
1292247,
},
["Kondensierte Animakugel sammeln"] = {
1292255,
},
["Gebbos bodenlose Tasche"] = {
1292291,
},
["Green Rocket Mount [PH]"] = {
1292342,
},
["X-TREM Feuerwerkrakete des Bilgewasserkartells"] = {
1292344,
},
["Pink Rocket Mount [PH]"] = {
1292345,
},
["Sonnenfackeltreibmotte"] = {
1292356,
},
["Ensemble: Munition des Schützen"] = {
1292477,
},
["[DNT] Template - Studying"] = {
1292586,
},
["Geist von Tok'jara"] = {
1292668,
},
["Antigifthülle"] = {
1292846,
},
["Ula'teks Opferregen"] = {
1293322,
},
["Kriegsmeutengebundenes Paket mit Morgenlichtwappen des Helden"] = {
1293136,
},
["Kriegsmeutengebundenes Paket mit Morgenlichtwappen des Champions"] = {
1293139,
1309602,
},
["Kriegsmeutengebundenes Paket mit Morgenlichtwappen des Veteranen"] = {
1293143,
},
["Murk'atath"] = {
1293301,
},
["Knoten sich windender Schlangen"] = {
1293304,
},
["Gekrümmter Fangzahnstein"] = {
1293311,
1295491,
},
["Ermächtigendes Gift"] = {
1293316,
},
["Zerfleddertes Kriegsbanner der Amani"] = {
1293326,
1295725,
},
["Klopf'atath"] = {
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
["Shajas reinigendes Wasser"] = {
1293937,
},
["Beutekiste des Sha"] = {
1294060,
},
["Giftschutz"] = {
1294093,
},
["Nexuswelpling"] = {
1294114,
},
["Zitterstachelhuscher"] = {
1294115,
},
["Smaragdgrüner Protowelpe"] = {
1294125,
},
["Infiziertes Eichhörnchen"] = {
1294126,
},
["Hase"] = {
1294130,
},
["Rapanaschnecke"] = {
1294131,
},
["Frostpelzratte"] = {
1294132,
},
["Winziger Wirbelsturm"] = {
1294133,
},
["Arkanes Auge"] = {
1294137,
},
["Kaiserkrabbe"] = {
1294141,
},
["Kun-Lai-Junges"] = {
1294162,
},
["Ernüchterndes Elixier"] = {
1294170,
},
["Funke der Gezeiten"] = {
1294209,
},
["Partikel der Omniumerforschung"] = {
1294322,
},
["Chirale Knochenmarksspende"] = {
1294323,
},
["Oculus des Pulssuchers"] = {
1294326,
},
["Schlangenknochenflöte"] = {
1296883,
1306743,
},
["Seelenzerreißendes Gift"] = {
1297051,
1297145,
},
["Bildnis von Ula'teks Getreuen"] = {
1294329,
},
["Geisterschutz"] = {
1294330,
},
["Giftführende Transfusion"] = {
1294333,
},
["Schrein von Akil'zon, Loa des Sieges sammeln"] = {
1294349,
},
["Dekosockel der Amani sammeln"] = {
1294364,
},
["Wegmarkierung der Amani sammeln"] = {
1294367,
},
["Gewobenen Teppich der Waldtrolle sammeln"] = {
1294369,
},
["Schlüpfrige Romantiktafel sammeln"] = {
1294371,
},
["Befestigungsstift der Amani sammeln"] = {
1294373,
},
["Zaun der Waldtrolle sammeln"] = {
1294375,
},
["Zaunpfahl der Waldtrolle sammeln"] = {
1294378,
},
["Bowle des Hexendoktors sammeln"] = {
1294388,
},
["Schrein von Nalorakk, Loa des Krieges sammeln"] = {
1294396,
},
["Schrein von Jan'alai, Loa des Feuers sammeln"] = {
1294400,
},
["Schrein von Halazzi, Loa der Jagd sammeln"] = {
1294403,
},
["Sternenschnitzer des Leerenwirkers"] = {
1294648,
},
["Nethergeschmiedete Nullpanzerung"] = {
1294663,
},
["Ausstellungsraum von Silbermond sammeln"] = {
1294698,
},
["Kleines Studierzimmer von Silbermond sammeln"] = {
1294699,
},
["Waffenkammer von Silbermond sammeln"] = {
1294700,
},
["Vornehmes Studierzimmer von Silbermond sammeln"] = {
1294701,
},
["Große Halle von Sturmwind sammeln"] = {
1294702,
},
["Ausstellungsraum von Sturmwind sammeln"] = {
1294704,
},
["Waffenkammer von Sturmwind sammeln"] = {
1294705,
},
["Besprechungszimmer von Bel'ameth sammeln"] = {
1294706,
},
["Theater von Bel'ameth sammeln"] = {
1294707,
},
["Tempelzimmer von Bel'ameth sammeln"] = {
1294708,
},
["Gemütliches Schlafzimmer von Bel'ameth sammeln"] = {
1294709,
},
["Ratskammer von Orgrimmar sammeln"] = {
1294712,
},
["Theater von Orgrimmar sammeln"] = {
1294713,
},
["Steinbruchzimmer von Orgrimmar sammeln"] = {
1294715,
},
["Ausstellungsraum von Orgrimmar sammeln"] = {
1294717,
},
["Der unerbittlicher Wind des Königs"] = {
1294744,
1295275,
},
["Fluch der Wunde"] = {
1294746,
1294747,
},
["Ödlandbussard"] = {
1294767,
},
["[DNT] TEST - Quest Reward Treasure"] = {
1294879,
},
["Rumas Befallauslöscher"] = {
1294901,
},
["Seestein des Wellenrufers"] = {
1295058,
},
["Prächtige Kugel von Azeroth sammeln"] = {
1295137,
},
["Gerahmten Stolz der Horde sammeln"] = {
1295142,
},
["Gerahmten Stolz der Allianz sammeln"] = {
1295145,
},
["Üble Phiole voll flüchtigem Gift"] = {
1295179,
},
["Strandliege sammeln"] = {
1295210,
},
["Fangzahn des Schattenübels"] = {
1295219,
},
["Astraler Verband"] = {
1295239,
},
["Frostinjizierter Dampf"] = {
1295333,
},
["Dampf des Leerenhungernden"] = {
1295336,
},
["Pilzsporendampf"] = {
1295335,
},
["Bindungsauflösender Dampf"] = {
1295332,
},
["Tikipalme für den Strand sammeln"] = {
1295280,
},
["Wasserfallbecken für den Strand sammeln"] = {
1295282,
},
["Bullauge der Meerestiefen sammeln"] = {
1295284,
},
["Manabarrierenprojektor"] = {
1295337,
},
["Schockwellenverstärker"] = {
1295338,
},
["Panzerschutz des Ersten Maats"] = {
1295323,
1295328,
},
["Strömender Fresserschwarm"] = {
1295423,
},
["Goldseestern"] = {
1295425,
},
["Mk XII Getriebe"] = {
1295443,
},
["Abgehärtetes Teufelsblut"] = {
1295445,
},
["Frostiger Klaxidstachel"] = {
1295447,
},
["Schlammüberzug"] = {
1295513,
},
["Kohlegrill für den Strand sammeln"] = {
1295514,
},
["Tikimarktbude für den Strand sammeln"] = {
1295516,
},
["Gepolsterten Strandstuhl sammeln"] = {
1295518,
},
["Hängelaterne für den Strand sammeln"] = {
1295520,
},
["Strohschirm für den Strand sammeln"] = {
1295522,
},
["Bemaltes Wellenreiterbrett für den Strand sammeln"] = {
1295524,
},
["Murloctikitotem für den Strand sammeln"] = {
1295526,
},
["Füllhorn der Amani"] = {
1295534,
1296432,
},
["Vashniks blutiger Groll"] = {
1295553,
},
["Sszoraks Wildheit"] = {
1295617,
1307356,
},
["Perle des Jubels"] = {
1295623,
},
["Götze des heulenden Nexus"] = {
1295643,
},
["Krabbler der Aqir"] = {
1295644,
},
["Flügelhäscher der Aqir"] = {
1295663,
},
["Übernatürliches Gegengift"] = {
1295775,
},
["Sammlung des Loas"] = {
1295776,
1296433,
},
["Festmahl des Wissens"] = {
1295777,
1296434,
},
["Giftgewürzte Schnitzel"] = {
1295783,
},
["Vexhuls überfließende Drüse"] = {
1295832,
1295833,
},
["Tikipavillon für den Strand sammeln"] = {
1295867,
},
["Feuergrube für den Strand sammeln"] = {
1295878,
},
["Verdammnisgötze des Hexlords"] = {
1295884,
},
["Verdammnis des Hexlords"] = {
1295885,
},
["Tokkas mehrfacher Zauberschutz"] = {
1295922,
1305149,
},
["Giftelementar"] = {
1295938,
},
["Fluch der Aqir"] = {
1296034,
},
["Illusion: Giftspirale"] = {
1296158,
},
["Schattenbundmärchenbuch"] = {
1296315,
},
["12.0.7 Showdowns - Naigtal - Mushroom - Unlock - Kill Credit - Naigtal Spore"] = {
1296397,
},
["Kugelfischplatte"] = {
1296418,
},
["Süßsaure Spieße"] = {
1296419,
},
["Ersatzgiftspritzer"] = {
1296429,
},
["Werkbank des Amanischmiedemeisters"] = {
1296495,
},
["Dekorativer Speer des Amanischmiedemeisters"] = {
1296496,
},
["Ständer des Amanischmiedemeisters"] = {
1296497,
},
["Raffinierte Hexmaske"] = {
1296498,
},
["Zornige Tikimaske"] = {
1296499,
},
["Verzauberter Leerenbrunnenfisch"] = {
1296500,
},
["Gewundener Amaniwurfhaken"] = {
1296501,
},
["Buddelschiff der Prachtmeers"] = {
1296502,
},
["Ätherlichtfeldlampe"] = {
1296503,
},
["Wildes Katzenschmuckstück"] = {
1296504,
},
["Wandbild \"Verfluchter Blick von Ula'tek\""] = {
1296505,
},
["Gemeißelte Schrifttafel der Amani"] = {
1296506,
},
["Flaches Schlangenhautverdeck"] = {
1296509,
},
["Gespannter Schlangenhautständer"] = {
1296510,
},
["Präparierter Moby"] = {
1296511,
},
["Deckenrolle der Zwielichtklinge"] = {
1296512,
},
["Tortollanischer Schulterbeutel"] = {
1296514,
},
["Garni-Blaster 6000 sammeln"] = {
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
["Ungebrochener Rhythmus"] = {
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
["Jägerklassenset, Überleben, 12.1, 4 Teile"] = {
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
["Bösartiger Lichtblüteneber"] = {
1296670,
1296672,
},
["Reiter der herbstlichen Hexenkerze"] = {
1296724,
},
["Himmelblauer Todeswandler"] = {
1296731,
},
["Geschärfter Lichtholzschlitzer"] = {
1296732,
},
["Amethystfarbener Mechanzug"] = {
1296734,
},
["Blaujetonschredderpanzer"] = {
1296756,
},
["Profitgrüner Schredderpanzer"] = {
1296758,
},
["Hochrentierlicher Schredderpanzer"] = {
1296759,
},
["Spekulativer Schredderpanzer"] = {
1296760,
},
["Polierter Lichtholzkanalisierer"] = {
1296874,
},
["Reiter der moosigen Hexenkerze"] = {
1296985,
},
["Reiter der mondbeschienenen Hexenkerze"] = {
1296986,
},
["Reiter der scharlachroten Hexenkerze"] = {
1296987,
},
["Reiter der errötenden Hexenkerze"] = {
1296988,
},
["Reiter der karminroten Hexenkerze"] = {
1296989,
},
["Seelenwinderwandleuchte sammeln"] = {
1297066,
},
["Kessel von Ula'tek sammeln"] = {
1297069,
},
["Korrosiver Windling"] = {
1297094,
},
["Flüchtiger Giftzahn"] = {
1297098,
},
["Giftschlange - Violett"] = {
1297216,
},
["Ätzender Giftzahn"] = {
1297217,
},
["Blutroter Giftzahn"] = {
1297220,
},
["Giftschlange - Weiß"] = {
1297223,
},
["Goldhaltiger Giftzahn"] = {
1297224,
},
["Apophischer Seelenbrecher"] = {
1297404,
},
["Urzeitlicher Himmelsfreund"] = {
1297405,
},
["Hexflammenhäscher"] = {
1297407,
},
["Zorn des Beutejägers"] = {
1297408,
},
["Frosticus Maximus"] = {
1297417,
},
["Silento"] = {
1297418,
},
["Gequälter Fresser"] = {
1297427,
},
["R0CKY"] = {
1297523,
1297585,
},
["DU5TY"] = {
1297638,
},
["SCHL31M"] = {
1297647,
},
["Schillernder Amaniperidot"] = {
1297679,
},
["Durchdringender Amanilapis"] = {
1297680,
},
["Lodernder Amanigranat"] = {
1297681,
},
["Prismawächter des Beutejägers"] = {
1297702,
},
["Rissbrecher des Beutejägers"] = {
1297704,
},
["Miasmajuwelenbinder"] = {
1309820,
},
["Gieriges Herz von Ula'tek"] = {
1297760,
1297761,
},
["Lebender Herzbann-Kessel"] = {
1297808,
},
["Brunnen der giftigen Wut"] = {
1297908,
1297911,
},
["Brennenden Kiefernzapfen aus Zul'Aman sammeln"] = {
1298012,
},
["Sumpfpalmenspross aus Zul'Aman sammeln"] = {
1298014,
},
["Kriechende Schuppentierwurzel aus Zul'Aman sammeln"] = {
1298016,
},
["Zatha'tek, Odem der Verderbnis"] = {
1298023,
},
["Umsorgtes Gelege von Bruteiern sammeln"] = {
1298034,
},
["Umsorgtes Bruteigelege sammeln"] = {
1298036,
},
["Umsorgte Bruteier sammeln"] = {
1298038,
},
["Ruhendes Gelege von Bruteiern sammeln"] = {
1298040,
},
["Ruhendes Brutei sammeln"] = {
1298042,
},
["Ruhendes Bruteigelege sammeln"] = {
1298048,
},
["Tiefenbot 8002 rufen"] = {
1298054,
},
["Jan'thrazet, der Seelenfang"] = {
1298085,
},
["Ätzender Sieg"] = {
1298433,
},
["Bemalter Roc des Sonnenfests"] = {
1298439,
},
["Ensemble: Flammentotems des Sonnenfests"] = {
1298441,
},
["Simulakrum des Omniums der Sonnenwanderer sammeln"] = {
1298527,
},
["Seltene Beute"] = {
1298538,
1298540,
1298542,
},
["Bei Schlachtzügen erhaltene Gegenstände"] = {
1298543,
},
["Dezis Brechmittel"] = {
1298659,
},
["Korrodierter Seelenbrecher"] = {
1298808,
},
["[DNT] Delete Item"] = {
1298918,
},
["Trophäenständer des Beutejägers"] = {
1299034,
},
["Pepe sammeln"] = {
1299046,
},
["Leuchtender Giftzahn"] = {
1299089,
},
["Herbstliche Scheune von Westfall sammeln"] = {
1299150,
},
["Frühlingshafte Scheune von Westfall sammeln"] = {
1299151,
},
["Tötet für mich!"] = {
1299193,
},
["Snek'zali"] = {
1299255,
},
["Küche von Sturmwind sammeln"] = {
1299265,
},
["Ball platzieren"] = {
1299336,
},
["Temporärer Wappenrock der Allianz"] = {
1299384,
},
["Temporärer Wappenrock der Horde"] = {
1299385,
},
["Gaunahs Fackel der Rotation sammeln"] = {
1299420,
},
["Transportplattform des Lichtschleiers sammeln"] = {
1299424,
},
["Kriegsbanner des strahlenden Soldaten sammeln"] = {
1299426,
},
["Goldene Barrikade des strahlenden Verteidigers sammeln"] = {
1299429,
},
["Arsenal: Lichtgeschmiedete Bewaffnung"] = {
1299505,
},
["Lichtschleierfeuersignal"] = {
1299513,
},
["Lichtschleierrückrufsignal"] = {
1299515,
1299516,
1299517,
},
["Lichtschleierrunenleser"] = {
1299518,
},
["Klarsichtmatrix des Technomanten"] = {
1299519,
},
["Lichtgeschmiedete Konsole des Großkonstrukteurs sammeln"] = {
1299662,
},
["Energielosen Belagerungsbrecher der Lichtgeschmiedeten sammeln"] = {
1299665,
},
["Votivkerze der Amani sammeln"] = {
1299718,
},
["Ritualkerzen der Amani sammeln"] = {
1299720,
},
["Illusion: Sommersonnenblüte"] = {
1299923,
},
["Topasfarbener Himmelszahn"] = {
1299961,
},
["Lilarückenhimmelszahn"] = {
1299963,
},
["Smaragdgrüner Himmelszahn"] = {
1299965,
},
["Alkoholfreier Alkohol"] = {
1300021,
},
["Breite Barrikade aus Maruukai sammeln"] = {
1300051,
},
["Schriftrolle des tiefen Atems"] = {
1300058,
},
["Schriftrolle des Segelfischs"] = {
1300069,
},
["Barrikade aus Maruukai sammeln"] = {
1300266,
},
["Konische Barrikade aus Maruukai sammeln"] = {
1300268,
},
["Bakars Lieblingsball sammeln"] = {
1300270,
},
["Holztisch aus Maruukai sammeln"] = {
1300272,
},
["Festtafel aus Maruukai sammeln"] = {
1300274,
},
["Ofen des Maruukaikoches sammeln"] = {
1300277,
},
["Bakars Schlafteppich sammeln"] = {
1300279,
},
["Verzierten Teppich der Khanam sammeln"] = {
1300281,
},
["Großen verzierten Teppich der Khanam sammeln"] = {
1300283,
},
["Vorratskorb aus Maruukai sammeln"] = {
1300285,
},
["Offener Vorratskorb aus Maruukai sammeln"] = {
1300287,
},
["Bakars Knabberei sammeln"] = {
1300289,
},
["Bakars Abendessen sammeln"] = {
1300291,
},
["Haustierfutter und Wassertrog sammeln"] = {
1300293,
},
["Schriftrolle des salzigen Souvenirs"] = {
1300536,
1300538,
1300540,
},
["Die Windende Brut"] = {
1300776,
},
["Giftiger Winder"] = {
1300777,
},
["Indigofarbener gewundener Schrecken"] = {
1300778,
},
["Rubinwinder"] = {
1300779,
},
["Ensemble: Gewand des Morgenfeuerphönix"] = {
1300978,
},
["Sammelt die Stange des Morgenfeuerphönix."] = {
1300983,
},
["Seuchenhauch"] = {
1301070,
},
["Ruinhauch"] = {
1301074,
},
["Ensemble: Gewänder des Auserwählten von Jan'alai"] = {
1301099,
},
["Ensemble: Schlachtrüstung des Auserwählten von Halazzi"] = {
1301100,
},
["Ensemble: Kettenhemd des Auserwählten von Akil'zon"] = {
1301101,
},
["Ensemble: Kriegsplatte des Auserwählten von Nalorakk"] = {
1301102,
},
["Arsenal: Waffen der Loa"] = {
1301243,
},
["Verderbter Schwärmer"] = {
1301331,
},
["Klingenschwinge der Aqir"] = {
1301393,
},
["Götze von Ula'tek"] = {
1301489,
},
["Gemütliches Vogelnest sammeln"] = {
1301617,
},
["Drachenfalkeninkubator aus Silbermond sammeln"] = {
1301691,
},
["Haustierkäfig aus Westfall sammeln"] = {
1301698,
},
["Haustierkäfig des Wegekreuzes sammeln"] = {
1301700,
},
["Primitiven Haustierkäfig sammeln"] = {
1301704,
},
["Breannis Menagerieaquarium sammeln"] = {
1301723,
},
["Gemütliches Lichtblütenblatt sammeln"] = {
1301725,
},
["Plinthe des treuen Gefährten sammeln"] = {
1301730,
},
["Umbralasche"] = {
1301775,
},
["Wuffel Dornenschwinge"] = {
1301817,
},
["Verzaubernder Familiar"] = {
1301935,
},
["Umwickelte Schuppenhauturne sammeln"] = {
1301939,
},
["Beschädigte Übelnarbenurne sammeln"] = {
1301942,
},
["Verzauberte Pustelfangurne sammeln"] = {
1301944,
},
["Übelnarbenwaffenständer sammeln"] = {
1302004,
},
["Familiar des Erzmagiers"] = {
1302008,
},
["Katzramas"] = {
1302084,
},
["Katz'Thuzad"] = {
1302088,
},
["Miaukahen"] = {
1302094,
},
["Amiaubisath"] = {
1302095,
},
["Versiegelte Schlangenreliquie sammeln"] = {
1302103,
},
["Hexkerze"] = {
1302216,
},
["Fliegensalbe"] = {
1302221,
},
["Ansteckender Schleim"] = {
1302577,
},
["Verfluchtes Gift"] = {
1302580,
},
["Miasmageysir"] = {
1302600,
},
["Seuche der Zersetzung"] = {
1302602,
},
["Ula'tek-Schlangenkopfköder"] = {
1302819,
1302820,
},
["Traditionelles tortollanisches Zelt sammeln"] = {
1302899,
},
["Alten tortollanischen Schriftrollenbehälter sammeln"] = {
1302901,
},
["Blauen Tortollanerwegweiser sammeln"] = {
1302903,
},
["Vergilbter Tanghaufen sammeln"] = {
1302905,
},
["Rustikalen Angelrucksack sammeln"] = {
1302907,
},
["Hängenden vergilbten Tang sammeln"] = {
1302909,
},
["Jaktus verfluchte Klinge"] = {
1303056,
},
["Vertrag: Zul'jarras Streitkräfte"] = {
1303144,
1303146,
1303151,
},
["Uralte Maske der Amani"] = {
1303320,
},
["Spielzeugschwert von Arathor sammeln"] = {
1303363,
},
["Hängende Koboldkerzen sammeln"] = {
1303370,
},
["Herzhaftes Füllhorn der Amani"] = {
1303407,
},
["Herzhafte Sammlung des Loas"] = {
1303408,
},
["Herzhaftes Festmahl des Wissens"] = {
1303409,
},
["Haut abwerfen"] = {
1303586,
},
["Ensemble: Polierte Rüstung des Beutejägers"] = {
1303606,
},
["Ensemble: Robuste Rüstung des Beutejägers"] = {
1303607,
},
["Ensemble: Geschmeidige Rüstung des Beutejägers"] = {
1303608,
},
["Ensemble: Raffinierte Rüstung des Beutejägers"] = {
1303609,
},
["Stabilen Silbermondkistendeckel sammeln"] = {
1303636,
},
["Geheimnisvollen Kerzenhalter der Sin'dorei sammeln"] = {
1303639,
},
["Vergoldeten Kompass aus Silbermond sammeln"] = {
1303642,
},
["Stabile Silbermondkiste sammeln"] = {
1303645,
},
["Steingeschnitzten Krug der Sin'dorei sammeln"] = {
1303654,
},
["Verziertes Säckchen der Sin'dorei sammeln"] = {
1303657,
},
["Dekorativen Schild des Blutritters sammeln"] = {
1303660,
},
["Hakennetzfalle sammeln"] = {
1303663,
},
["Dreiäugiger Fisch"] = {
1303722,
},
["Klassischer Aufziehquaker"] = {
1304105,
},
["Aquatischer Aufziehquaker"] = {
1304106,
},
["Arsenal: Verlorene Ausrüstung des Beutesuchers"] = {
1304280,
},
["Sarg des königlichen Bediensteten sammeln"] = {
1304312,
},
["Arsenal: Verlorene Ausrüstung des Beutejägers"] = {
1304394,
},
["Pestzahn anlocken"] = {
1304469,
},
["Seelenwinderüberrest"] = {
1304581,
},
["Himmelblaue Perle"] = {
1304657,
},
["Sündhafte Perle"] = {
1304663,
},
["Bernperle"] = {
1304665,
},
["Fluchgebundene Perle"] = {
1304667,
},
["Verseuchte Perle"] = {
1304670,
},
["Ätzendes Gitternetz"] = {
1304693,
},
["Schuppenbildnis des Beutejägers sammeln"] = {
1304700,
},
["Fangzahnbildnis des Beutejägers sammeln"] = {
1304706,
},
["Fangzahnbüste des Beutejägers sammeln"] = {
1304708,
},
["Schreckensbildnis des Beutejägers sammeln"] = {
1304711,
},
["Schuppenbüste des Beutejägers sammeln"] = {
1304713,
},
["Schreckensbüste des Beutejägers sammeln"] = {
1304715,
},
["Unheimliche Kugel"] = {
1304752,
},
["Dreiäugigen Fisch rufen"] = {
1304786,
},
["Ansteckbarer Goldstern"] = {
1305146,
},
["R0CKY-To-Go"] = {
1305148,
},
["Gewundener Segen"] = {
1305166,
},
["Prof Gear Venom Bonus (DNT)"] = {
1305168,
},
["Fahle Hexenschuppe"] = {
1305199,
},
["Glutroter verzierter Laubtäuscher"] = {
1305204,
},
["Türkisfarbener verzierter Laubtäuscher"] = {
1305206,
},
["Tiefgrüner verzierter Laubtäuscher"] = {
1305207,
},
["Violetter verzierter Laubtäuscher"] = {
1305209,
},
["Ensemble: Gewand des Rabenholdtassassinen"] = {
1305221,
},
["Ensemble: Gewand des Dornschattenassassinen"] = {
1305229,
},
["Ensemble: Gewand des Blutfangassassinen"] = {
1305231,
},
["Ensemble: Gewand des mondhellen Assassinen"] = {
1305232,
},
["Ensemble: Todesritterrüstung des toxischen Elitegladiators"] = {
1305235,
},
["Ensemble: Dämonenjägerrüstung des toxischen Elitegladiators"] = {
1305236,
},
["Ensemble: Druidenrüstung des toxischen Elitegladiators"] = {
1305237,
},
["Ensemble: Ruferrüstung des toxischen Elitegladiators"] = {
1305238,
},
["Ensemble: Jägerrüstung des toxischen Elitegladiators"] = {
1305239,
},
["Ensemble: Magierrüstung des toxischen Elitegladiators"] = {
1305240,
},
["Ensemble: Mönchsrüstung des toxischen Elitegladiators"] = {
1305241,
},
["Ensemble: Paladinrüstung des toxischen Elitegladiators"] = {
1305242,
},
["Ensemble: Priesterrüstung des toxischen Elitegladiators"] = {
1305243,
},
["Ensemble: Schurkenrüstung des toxischen Elitegladiators"] = {
1305244,
},
["Ensemble: Schamanenrüstung des toxischen Elitegladiators"] = {
1305245,
},
["Ensemble: Hexenmeisterrüstung des toxischen Elitegladiators"] = {
1305246,
},
["Ensemble: Kriegerrüstung des toxischen Elitegladiators"] = {
1305247,
},
["Arsenal: Waffen des toxischen Elitegladiators"] = {
1305248,
},
["Ensemble Stoffrüstung des toxischen Scharmützlers"] = {
1305249,
},
["Ensemble Lederrüstung des toxischen Scharmützlers"] = {
1305250,
},
["Ensemble Kettenrüstung des toxischen Scharmützlers"] = {
1305251,
},
["Ensemble Plattenrüstung des toxischen Scharmützlers"] = {
1305252,
},
["Arsenal: Waffen des toxischen Aspiranten"] = {
1305253,
},
["Ensemble: Todesritterrüstung des toxischen Gladiators"] = {
1305254,
},
["Ensemble: Dämonenjägerrüstung des toxischen Gladiators"] = {
1305255,
},
["Ensemble: Druidenrüstung des toxischen Gladiators"] = {
1305256,
},
["Ensemble: Ruferrüstung des toxischen Gladiators"] = {
1305257,
},
["Ensemble: Jägerrüstung des toxischen Gladiators"] = {
1305258,
},
["Ensemble: Magierrüstung des toxischen Gladiators"] = {
1305259,
},
["Ensemble: Mönchsrüstung des toxischen Gladiators"] = {
1305260,
},
["Ensemble: Paladinrüstung des toxischen Gladiators"] = {
1305261,
},
["Ensemble: Priesterrüstung des toxischen Gladiators"] = {
1305262,
},
["Ensemble: Schurkenrüstung des toxischen Gladiators"] = {
1305263,
},
["Ensemble: Schamanenrüstung des toxischen Gladiators"] = {
1305264,
},
["Ensemble: Hexenmeisterrüstung des toxischen Gladiators"] = {
1305265,
},
["Ensemble: Kriegerrüstung des toxischen Gladiators"] = {
1305266,
},
["Arsenal: Waffen des toxischen Gladiators"] = {
1305267,
},
["Arsenal: Waffen des toxischen Kriegstreibers"] = {
1305272,
},
["Zwielichtkohlenpfanne sammeln"] = {
1305401,
},
["Hängelaterne von Sturmbräu sammeln"] = {
1305414,
},
["Geläuterten Dracthyrbierkrug sammeln"] = {
1305431,
},
["Geläuterte Goblintasse sammeln"] = {
1305436,
},
["Großer Grrloc"] = {
1305612,
},
["Sammlung: Mogumaske"] = {
1305708,
},
["Sammlung: Hexenmaske"] = {
1305719,
},
["Sammlung: Tol'virmaske"] = {
1305740,
},
["Sammlung: Monstrositätenmaske"] = {
1305743,
},
["Sammlung: Sha-Maske"] = {
1305746,
},
["Sammlung: Treant-Maske"] = {
1305747,
},
["Ensemble: Montur des Lohenwandlers"] = {
1305755,
},
["Ensemble: Harnisch des Nebelpirschers"] = {
1305756,
},
["Ensemble: Schlachtrüstung des Böenreiters"] = {
1305757,
},
["Ensemble: Kriegsplatte des Schwurträgers"] = {
1305758,
},
["Arsenal: Waffen der Amani"] = {
1305759,
},
["Schutz der Entschlungenen"] = {
1305830,
1305837,
1305838,
},
["Brutplatz für zischende Eier"] = {
1305879,
},
["Vergessenes Andenken"] = {
1305951,
},
["Ensemble: Winterliches Hexenkerzenensemble"] = {
1305953,
},
["Ensemble: Moosiges Hexenkerzenensemble"] = {
1306002,
},
["Symbol von Halazzi, Loa der Jagd sammeln"] = {
1306005,
},
["Ensemble: Mondbeschienenes Hexenkerzenensemble"] = {
1306009,
},
["Ensemble: Scharlachrotes Hexenkerzenensemble"] = {
1306013,
},
["Ensemble: Herbstliches Hexenkerzenensemble"] = {
1306025,
},
["Verklumpte Asteroidea einsammeln"] = {
1306027,
},
["Ritualkerze des Seelenwinders sammeln"] = {
1306029,
},
["Briefkasten der verirrten Entdecker sammeln"] = {
1306032,
},
["Giftzahnquell sammeln"] = {
1306036,
},
["Goldene Bezwingertrophäe für den Giftigen Abgrund sammeln"] = {
1306039,
},
["Argentumbezwingertrophäe für den Giftigen Abgrund sammeln"] = {
1306041,
},
["Strahlende Bezwingertrophäe für den Giftigen Abgrund sammeln"] = {
1306043,
},
["Säule der Gewundenen Insel sammeln"] = {
1306045,
},
["Ensemble: Errötendes Hexenkerzenensemble"] = {
1306050,
},
["Schlängelbiss"] = {
1306197,
},
["Säule des Reißzahnaltars sammeln"] = {
1306276,
},
["Ensemble: Gewandung des giftverfluchten Drachenfalken"] = {
1306321,
},
["Ensemble: Gewand des giftverfluchten Luchses"] = {
1306354,
},
["Ensemble: Schuppenrüstung des giftverfluchten Adlers"] = {
1306355,
},
["Ensemble: Schutz des giftverfluchten Bären"] = {
1306358,
},
["Verschollene tortollanische Schriftrolle sammeln"] = {
1306457,
},
["Kiefer aus Zul'Aman sammeln"] = {
1306493,
},
["Ständer des Amanischmiedemeisters sammeln"] = {
1306559,
},
["Gewundenen Amaniwurfhaken sammeln"] = {
1306566,
},
["Ätherlichtfeldlampe sammeln"] = {
1306570,
},
["Durchdringenden Amanilapis sammeln"] = {
1306574,
},
["Beschriftetes Wandbild der Amani sammeln"] = {
1306505,
},
["Gemeißelte Schrifttafel der Amani sammeln"] = {
1306506,
1309662,
},
["Lodernden Amanigranat sammeln"] = {
1306507,
1309668,
},
["Gespannten Schlangenhautständer sammeln"] = {
1306587,
},
["Präparierten Moby sammeln"] = {
1306589,
},
["Gerollte Bettwäsche sammeln"] = {
1306511,
},
["Tortollanischen Schulterbeutel sammeln"] = {
1306595,
},
["Dekorativen Speer des Amanischmiedemeisters sammeln"] = {
1306554,
},
["Ersatzgiftspritzer sammeln"] = {
1306557,
},
["Raffinierte Hexmaske sammeln"] = {
1306561,
},
["Verzauberten Leerenbrunnenfisch sammeln"] = {
1306564,
},
["Buddelschiff der Prachtmeers sammeln"] = {
1306568,
},
["Deckenrolle der Zwielichtklinge sammeln"] = {
1306591,
},
["Schillernden Amaniperidot sammeln"] = {
1306598,
},
["Arsenal: Giftverfluchte Waffen"] = {
1306601,
},
["Ula'tuk"] = {
1306694,
},
["Tinktur des Tortollanerreisenden"] = {
1306702,
},
["Truhe des Tortollanerreisenden"] = {
1306703,
},
["Kompaktes Kochfeuer"] = {
1306704,
},
["Halbschalenfeuertopf"] = {
1306705,
},
["Uralte Erinnerungen an das Meer"] = {
1306706,
},
["Seeglasschmuckstück"] = {
1306707,
},
["Seeglaslaternenpfahl"] = {
1306708,
},
["Leeren tortollanischen Präsentationsständer sammeln"] = {
1306709,
1307963,
},
["Tortollanischer Präsentationsständer des Apothekers"] = {
1306710,
},
["Tortollanischer Präsentationsständer des Steinmetzen"] = {
1306711,
},
["Tortollanischer Präsentationsständer des Sammlers"] = {
1306712,
},
["Seeledersack"] = {
1306713,
},
["Seelederbeutel"] = {
1306714,
},
["Tortollanisches Segeltuchzelt"] = {
1306715,
},
["Hextrollmaskenfragmente kombinieren"] = {
1306733,
},
["Wandbild \"Beschwörung von Ula'tek\" sammeln"] = {
1306738,
},
["Teetasse der K'areshi sammeln"] = {
1306767,
},
["Steinkelch der Draenei sammeln"] = {
1306771,
},
["Wandbild \"Zorn der Gefesselten\" sammeln"] = {
1306832,
},
["Wandbild \"Der Hunger erwacht\" sammeln"] = {
1306839,
},
["Trank der giftigen Rückkehr"] = {
1307435,
},
["Lager in Silbermond errichten"] = {
1306929,
},
["Silbermonds Vergangenheit gedenken"] = {
1306938,
},
["Prestigeträchtiges Banner des toxischen Champions"] = {
1306978,
},
["Seelenwinderschädel sammeln"] = {
1307311,
},
["Seelenwinderkiefer sammeln"] = {
1307313,
},
["Altar der Korrosion sammeln"] = {
1307326,
},
["Ki'clak"] = {
1307328,
},
["Heimtückischer Giftstein"] = {
1307442,
},
["Gefiederte Glocke"] = {
1307581,
1307582,
},
["Trophäe des Aqirjägers sammeln"] = {
1307620,
},
["Latenter Läuterer"] = {
1307640,
1307641,
},
["Holster der scharfen Axt"] = {
1307781,
},
["Quirli"] = {
1307843,
},
["Kleine Holzbodenfliese sammeln"] = {
1307851,
},
["Große Holzbodenfliese sammeln"] = {
1307853,
},
["Kleine dreieckige Holzfliese sammeln"] = {
1307855,
},
["Große dreieckige Holzfliese sammeln"] = {
1307857,
},
["Hohe runde Holzsäule sammeln"] = {
1307859,
},
["Kurze runde Holzsäule sammeln"] = {
1307861,
},
["Kurze eckige Holzsäule sammeln"] = {
1307863,
},
["Hohe eckige Holzsäule sammeln"] = {
1307865,
},
["Kleine Holzwandfliese sammeln"] = {
1307867,
},
["Große Holzwandfliese sammeln"] = {
1307869,
},
["Breite Holztreppe sammeln"] = {
1307871,
},
["Holzwendeltreppe sammeln"] = {
1307873,
1323264,
},
["Pfeilgiftfrosch"] = {
1307875,
},
["Kerzenmacher des Hasenbaus"] = {
1307900,
},
["Koboldgrabding"] = {
1307901,
},
["Kesselgemisch"] = {
1307902,
},
["Koboldsitzding"] = {
1307903,
},
["Flackerndes Flackerlicht"] = {
1307904,
},
["Kleine Kerze des Hasenbaus"] = {
1307905,
},
["Giftverfluchter kritischer Trefferwert"] = {
1307906,
},
["Mittelgroße Kerze des Hasenbaus"] = {
1307907,
},
["Große Kerze des Hasenbaus"] = {
1307908,
},
["Große Dreidochtkerze des Hasenbaus"] = {
1307909,
},
["Kerzenkäfig"] = {
1307911,
},
["Heißer Koboldschatz"] = {
1307912,
},
["Klobige Koboldkobude"] = {
1307913,
},
["Wohnliche Koboldkiste"] = {
1307914,
},
["Langdochtseil"] = {
1307917,
},
["Herabhängendes Langdochtseil"] = {
1307918,
},
["Hängendes Langdochtseil"] = {
1307920,
},
["Giftverfluchte Meisterschaft"] = {
1307923,
},
["Buch der Geschichtenzeit"] = {
1307925,
},
["Giftverfluchtes Tempo"] = {
1307928,
},
["Tortollanisches Segeltuchzelt sammeln"] = {
1307947,
},
["Tortollanische Gelehrtentasche sammeln"] = {
1307950,
},
["Seeledersack sammeln"] = {
1307953,
},
["Tortollanischen Präsentationsständer des Sammlers sammeln"] = {
1307955,
},
["Tortollanischen Präsentationsständer des Steinmetzen sammeln"] = {
1307957,
},
["Tortollanischen Präsentationsständer des Apothekers sammeln"] = {
1307960,
},
["Seeglaslaternenpfahl sammeln"] = {
1307965,
},
["Seeglasschmuckstück sammeln"] = {
1307968,
},
["Uralte Erinnerungen an das Meer sammeln"] = {
1307970,
},
["Halbschalenfeuertopf sammeln"] = {
1307972,
},
["Kompaktes Kochfeuer sammeln"] = {
1307974,
},
["Truhe des Tortollanerreisenden sammeln"] = {
1307976,
},
["Tinktur des Tortollanerreisenden sammeln"] = {
1307978,
},
["Kerzenmacher des Hasenbaus sammeln"] = {
1307980,
},
["Koboldgrabding sammeln"] = {
1307982,
},
["Koboldsitzding sammeln"] = {
1307984,
},
["Flackerndes Flackerlicht sammeln"] = {
1307986,
},
["Kleine Kerze des Hasenbaus sammeln"] = {
1307988,
},
["Mittelgroße Kerze des Hasenbaus sammeln"] = {
1307990,
},
["Große Kerze des Hasenbaus sammeln"] = {
1307992,
},
["Große Dreidochtkerze des Hasenbaus sammeln"] = {
1307994,
},
["Kerzenkäfig sammeln"] = {
1307996,
},
["Heißen Koboldschatz sammeln"] = {
1307998,
},
["Klobige Koboldkobude sammeln"] = {
1308000,
},
["Wohnliche Koboldkiste sammeln"] = {
1308002,
},
["Langdochtseil sammeln"] = {
1308004,
},
["Herabhängendes Langdochtseil sammeln"] = {
1308006,
},
["Hängendes Langdochtseil sammeln"] = {
1308008,
},
["Braufestkiste sammeln"] = {
1308292,
},
["Traditionelle Flagge des Braufests sammeln"] = {
1308294,
},
["Braufestzaun sammeln"] = {
1308296,
},
["Braufestzaunpfahl sammeln"] = {
1308298,
},
["Hängenden Braufestkranz sammeln"] = {
1308300,
},
["Schattensplitterbruchstück"] = {
1308559,
},
["Trank des flüssigen Untodes"] = {
1308593,
},
["Verfluchtes Abzeichen der Seelenwinder"] = {
1308693,
},
["Geisterkohl"] = {
1308717,
},
["Bier aus dem Jenseits"] = {
1308734,
},
["Zermürbender Köder"] = {
1308829,
},
["Korrodierter Lorenmünzenbeutel des Tiefenforschers"] = {
1308957,
},
["Farbbegeisterte Kerze sammeln"] = {
1309097,
},
["Giftige Juweliersfassung"] = {
1309139,
},
["Kleina Kloppa"] = {
1309175,
},
["Schädelkichern"] = {
1309188,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_Book_Troll_03.M2"] = {
1309301,
},
["Reiter der winterlichen Hexenkerze"] = {
1309340,
},
["Schildfragment des Lichtbringers"] = {
1309434,
1309441,
},
["Gerahmte Decke aus Mondbruch sammeln"] = {
1309460,
},
["Blumenkorb von Jansens Hof sammeln"] = {
1309464,
},
["Schaukelstuhl der Späherkuppe sammeln"] = {
1309466,
},
["Entsafter aus Demonts Obstgarten sammeln"] = {
1309469,
},
["Erntelampe aus Westfall sammeln"] = {
1309473,
},
["Sattel von Maxwells Ställen sammeln"] = {
1309475,
},
["Traktor der Familie Drillzang sammeln"] = {
1309477,
},
["Saldeans herbstlich gewebten Teppich sammeln"] = {
1309479,
},
["Kürbistrio von Brauenwirbels Hof sammeln"] = {
1309481,
},
["Maisbeet von Molsens Hof sammeln"] = {
1309484,
},
["Kriechender Efeu aus Alt-Mondbruch sammeln"] = {
1309486,
},
["Bauernschuppen aus Westfall sammeln"] = {
1309489,
},
["Picknicktisch der Späherkuppe sammeln"] = {
1309492,
},
["Tageslichtfenster aus Alt-Mondbruch sammeln"] = {
1309494,
},
["Kriegsmeutengebundenes Paket mit Nebelwappen des Helden"] = {
1309600,
},
["Kriegsmeutengebundenes Paket mit Nebelwappen des Veteranen"] = {
1309609,
},
["Wandbild \"Verfluchter Blick von Ula'tek\" sammeln"] = {
1309657,
},
["Barrikade des toxischen Verteidigers sammeln"] = {
1309683,
},
["Gerechtigkeit des Lichts"] = {
1309762,
},
["Geweihter Sieg"] = {
1309827,
},
["Spur von Halazzi"] = {
1309828,
},
["Nalorakks Amulett der Stärke"] = {
1309830,
},
["Akil'zons Federn"] = {
1309831,
},
["Ritual von Jan'alais Flamme"] = {
1309844,
},
["Siegel der hereinbrechenden Finsternis"] = {
1309868,
},
["Betörende Erinnerungen an das Meer sammeln"] = {
1309929,
},
["Geschützten tortollanischen Schriftrollenbehälter sammeln"] = {
1309942,
},
["Erstentwurf des Suchers sammeln"] = {
1309948,
},
["Unheimlicher Köder"] = {
1310061,
},
["Ensemble: Schattengewand des Hexenjägers"] = {
1310182,
},
["Ensemble: Waldgewand des Hexenjägers"] = {
1310187,
},
["Ensemble: Blutiges Gewand des Hexenjägers"] = {
1310188,
},
["Ensemble: Elfenbeingewand des Hexenjägers"] = {
1310192,
},
["BlizzCon-Fußmatte sammeln"] = {
1310204,
},
["Ruhestein der Schwarmbrut"] = {
1310234,
},
["Leuchtende Phönixklinge"] = {
1310252,
},
["Ensemble: Uniform des Küchendirektors"] = {
1310399,
},
["Siegel von Kith'ix sammeln"] = {
1310400,
},
["Tentakel des verderbten Schreckens"] = {
1310404,
1310446,
},
["Ensemble: Uniform des Souschefs"] = {
1310405,
},
["Ensemble: Uniform des Grillkochs"] = {
1310406,
},
["Ensemble: Uniform des Konditors"] = {
1310409,
},
["Ensemble: Uniform des Soßenkochs"] = {
1310410,
},
["Ensemble: Uniform des Chefkochs"] = {
1310411,
},
["Giftiger Lack des Eroberers"] = {
1310575,
},
["Giftige Lackfarbe des Eroberers"] = {
1310578,
},
["Arsenal: Waffen von Spähertrupp Sieben"] = {
1310620,
},
["Holzverfluchter Ruhestein"] = {
1310840,
},
["Zhevrahaut-Teppich sammeln"] = {
1310965,
},
["Uralten Folianten aus Uldaman sammeln"] = {
1311069,
},
["Zerbrochene Statue aus Uldaman sammeln"] = {
1311071,
},
["Ensemble: Schwarze Kopfbedeckung des Geschichtenerzählers"] = {
1311548,
},
["Ensemble: Dunkle Kopfbedeckung des Geschichtenerzählers"] = {
1311549,
},
["Ensemble: Grüne Kopfbedeckung des Geschichtenerzählers"] = {
1311550,
},
["Ensemble: Blutrote Kopfbedeckung des Geschichtenerzählers"] = {
1311552,
},
["Ensemble: Blaue Kopfbedeckung des Geschichtenerzählers"] = {
1311553,
},
["Ensemble: Braune Kopfbedeckung des Geschichtenerzählers"] = {
1311554,
},
["Ensemble: Weiße Kopfbedeckung des Geschichtenerzählers"] = {
1311555,
},
["Collect a Bunch of Rooms"] = {
1311707,
},
["Giftige Schnur sammeln"] = {
1311824,
},
["Giftige Kugel sammeln"] = {
1311828,
},
["Herben Pilz von Atal'Utek sammeln"] = {
1311831,
},
["Efeu von Atal'Utek sammeln"] = {
1311833,
},
["Ominöse Ritualwandschriftrolle sammeln"] = {
1311878,
},
["Ruhestein des Schattenwebers"] = {
1311934,
},
["Korrodierte Kiste sammeln"] = {
1311944,
},
["Geschichte des ersten Kriegshäuptlings sammeln"] = {
1311970,
},
["Animadurchfluteten Traumfänger sammeln"] = {
1312186,
},
["Abgeschirmten lichtgeschmiedeten Pylon sammeln"] = {
1312254,
},
["Dekorativen lichtgeschmiedeten Holoschirm sammeln"] = {
1312748,
},
["Einfache Schlotternächtekerze sammeln"] = {
1312906,
},
["Verzauberte Schlotternächtekerze sammeln"] = {
1312941,
},
["Herzbann-Kerze sammeln"] = {
1312944,
},
["Gruselige Vogelscheuche sammeln"] = {
1312952,
},
["Grinsende Kürbislaterne mit Kerze sammeln"] = {
1312960,
},
["Nicht angezündete grinsende Kürbislaterne sammeln"] = {
1312978,
},
["Hexenhut mit Schnalle sammeln"] = {
1312990,
},
["Ewig geladenen Leuchtschädel sammeln"] = {
1313001,
},
["Herzbann-Ritualzeichen sammeln"] = {
1313004,
},
["Ominöses Herzbann-Banner sammeln"] = {
1313006,
},
["Ausgefeilten Herzbann-Verdammnisfänger sammeln"] = {
1313008,
},
["Herzbann-Verdammnisfänger sammeln"] = {
1313011,
},
["Hängende lichtgeschmiedete Standarte sammeln"] = {
1313036,
},
["Lichtgeschmiedeten Holoturm sammeln"] = {
1313038,
},
["Lichtgeschmiedete Holobarrikade sammeln"] = {
1313040,
},
["Lichtgeschmiedete Holobrüstung sammeln"] = {
1313042,
},
["Lichtgeschmiedeten Holoschild sammeln"] = {
1313045,
},
["Vergoldeten Steinaltar sammeln"] = {
1313048,
},
["Schimmernde Lichtschmiede sammeln"] = {
1313050,
},
["Hängende Argunitlampe sammeln"] = {
1313052,
},
["Argunitwandleuchte sammeln"] = {
1313054,
},
["Stehende Argunitlampe sammeln"] = {
1313056,
},
["Werkbank des Eredath-Handwerkers sammeln"] = {
1313058,
},
["Argunitkristall-Lager sammeln"] = {
1313060,
},
["Rohargunit-Vorrat sammeln"] = {
1313062,
},
["Geschnitzten Argunit-Vorrat sammeln"] = {
1313064,
},
["Schimmernden lichtgeschmiedeten Kanister sammeln"] = {
1313066,
},
["Leuchtenden lichtgeschmiedeten Schleifstein sammeln"] = {
1313068,
},
["Lichtgeschmiedetes Rückrufsignal sammeln"] = {
1313070,
},
["Lichtgeschmiedete Steuerkonsole sammeln"] = {
1313073,
},
["Replik der Krone des Triumvirats sammeln"] = {
1313075,
},
["Goldenen Argunitkristall sammeln"] = {
1313077,
},
["Celadon-Argunitkristall sammeln"] = {
1313079,
},
["Amethyst-Argunitkristall sammeln"] = {
1313081,
},
["Verstärkte Empyriumkachel sammeln"] = {
1313083,
},
["Dekorativen lichtgewirkten Ballen sammeln"] = {
1313085,
},
["Solar-Manaring sammeln"] = {
1313087,
},
["Zeremonielle lichtgeschmiedete Standarte sammeln"] = {
1313089,
},
["Arbeitstisch aus Eredath sammeln"] = {
1313091,
},
["Spinnen-Hexenhut sammeln"] = {
1313159,
},
["Apfeltauchen-Eimer sammeln"] = {
1313172,
},
["Kreischende Kürbislaterne mit Kerze sammeln"] = {
1313175,
},
["Oger-Kürbislaterne mit Kerze sammeln"] = {
1313177,
},
["Vollen Eimer mit Süßigkeiten sammeln"] = {
1313179,
},
["Nicht angezündete kreischende Kürbislaterne sammeln"] = {
1313181,
},
["Nicht angezündete Oger-Kürbislaterne sammeln"] = {
1313184,
},
["Ausgefeilte Herzbann-Ritualzeichen sammeln"] = {
1313186,
},
["Ominösen Herzbann-Schrein sammeln"] = {
1313188,
},
["Herzbann-Steinkreis sammeln"] = {
1313190,
},
["Herzbann-Banner sammeln"] = {
1313192,
},
["Dräuendes Herzbann-Bildnis sammeln"] = {
1313216,
},
["Steingeschnitzter Zermalmer"] = {
1313280,
},
["Herbsttraumspringer"] = {
1313284,
},
["Waldhüter der Schattenpfoten"] = {
1313363,
},
["Vogelscheuchen-Pepe sammeln"] = {
1313383,
},
["Grauenhaften Kopf des Reiters sammeln"] = {
1313385,
},
["Ensemble: Gewand des Drustvarschmugglers"] = {
1313434,
},
["Ensemble: Gewand des meeresverbundenen Schmugglers"] = {
1313435,
},
["Ensemble: Gewand des Hafenschmugglers"] = {
1313436,
},
["Ensemble: Ornat des Streifenpolizisten"] = {
1313437,
},
["Eine Handvoll Süßigkeiten"] = {
1313454,
},
["Fae-Animapilz sammeln"] = {
1313595,
},
["Ensemble: Herbstfarbene Weste des Ausstatters"] = {
1313607,
},
["Ensemble: Förmliche Kleidung des Ausstatters"] = {
1313608,
},
["Ensemble: Marinefarbene Weste des Ausstatters"] = {
1313609,
},
["Ensemble: Eichenfarbene Weste des Ausstatters"] = {
1313610,
},
["Ensemble: Errötend graue Weste des Ausstatters"] = {
1313611,
},
["Ensemble: Weinversengte Weste des Ausstatters"] = {
1313612,
},
["Herbstliche Scheunenfassade von Westfall sammeln"] = {
1313651,
},
["Frühlingshafte Scheunenfassade von Westfall sammeln"] = {
1313655,
},
["Nachtlichtfenster aus Alt-Mondbruch sammeln"] = {
1313663,
},
["Sporenträger-Pilzschreiter"] = {
1313788,
},
["J'imothy"] = {
1313813,
},
["Akil'zons Schnelligkeit"] = {
1313862,
},
["Nalorakks Wildheit"] = {
1313875,
},
["Treuer Fährtenleser des Schlächters"] = {
1314164,
},
["Hot-Moto-Brötchenflitzer 4000"] = {
1314165,
},
["Hot-Moto-Brötchenflitzer 4200"] = {
1314166,
},
["Hot-Moto-Brötchenflitzer 4400"] = {
1314168,
},
["Hot-Moto-Brötchenflitzer 4600"] = {
1314169,
},
["Bote des Inquisitors"] = {
1314175,
},
["Aschener Schreckensgleiter"] = {
1314189,
},
["Kletterdornen aus Nathria sammeln"] = {
1314217,
},
["Geteilte Dornen aus Nathria sammeln"] = {
1314219,
},
["Große Nathria-Klingenwurzel sammeln"] = {
1314221,
},
["Kleine Nathria-Klingenwurzel sammeln"] = {
1314223,
},
["Blättrige Dornen aus Nathria sammeln"] = {
1314225,
},
["Dickichthecke aus Nathria sammeln"] = {
1314227,
},
["Einsame Fluchwaldkiefer sammeln"] = {
1314229,
},
["Kugelförmigen Nathria-Formschnitt sammeln"] = {
1314231,
},
["Sündenfleck-Eiche aus Nathria sammeln"] = {
1314233,
},
["Sündenfleck-Busch aus Nathria sammeln"] = {
1314235,
},
["Hellbrand-Klauenbusch aus Nathria sammeln"] = {
1314237,
},
["Hellbrand-Wurzel aus Nathria sammeln"] = {
1314239,
},
["Sündenfleck-Efeu aus Nathria sammeln"] = {
1314241,
},
["Endmorast-Sündenstecherbusch sammeln"] = {
1314243,
},
["Endmorast-Animablüte sammeln"] = {
1314245,
},
["Fungus-Faulhut aus Nathria sammeln"] = {
1314247,
},
["Blasse Nathria-Rose sammeln"] = {
1314249,
},
["Großen Nathria-Klingenbusch sammeln"] = {
1314251,
},
["Rubinwurzelwuchs aus Nathria sammeln"] = {
1314253,
},
["Fae-Animawand-Laterne sammeln"] = {
1314361,
},
["Halazzis Schleier"] = {
1314367,
},
["Falkenschläge"] = {
1314402,
},
["Kleines Schattenmondschemengebüsch sammeln"] = {
1314477,
},
["Überwucherten Valuunstrauch sammeln"] = {
1314479,
},
["Tiefgrünes Morastschuppenblatt sammeln"] = {
1314481,
},
["Voll entwickelte Sternenlilie sammeln"] = {
1314483,
},
["Embaari-Buchenbaum sammeln"] = {
1314485,
},
["Bleiche Schattenmondweide sammeln"] = {
1314487,
},
["Niedrige Nachtmarschblüte sammeln"] = {
1314490,
},
["Geschwungene Karaborhecke sammeln"] = {
1314492,
},
["Kunstvolle Karaborhecke sammeln"] = {
1314494,
},
["Karaborhecke sammeln"] = {
1314496,
},
["Schattenlilienblüte sammeln"] = {
1314498,
},
["Schummerglühkapsel sammeln"] = {
1314500,
},
["Karabor-Buchenbaum sammeln"] = {
1314502,
},
["Tiefgrüne Schattenmondweide sammeln"] = {
1314504,
},
["Mondsturz-Buchenbaum sammeln"] = {
1314506,
},
["Anima-betriebenen Amboss sammeln"] = {
1314605,
},
["Wiederhergestelltes Siegel der Nachtfae sammeln"] = {
1314607,
},
["Fae-Laternenblüte sammeln"] = {
1314610,
},
["Himmlischen Hainbusch sammeln"] = {
1314612,
},
["Kriegsbanner der Vulpera sammeln"] = {
1314614,
},
["Blühendes himmlisches Traumlaub sammeln"] = {
1314616,
},
["Fae-Mondzweigtisch sammeln"] = {
1314618,
},
["Kleine schimmernde Mondranke sammeln"] = {
1314620,
},
["Hölzernen Vulperawagen sammeln"] = {
1314622,
},
["Beschädigte behelfsmäßige Barrikade des Nomaden sammeln"] = {
1314624,
},
["Wildhain-Laubhaufen sammeln"] = {
1314626,
},
["Fae-Mondzweigkokon sammeln"] = {
1314628,
},
["Saftigen Wildhainfarn sammeln"] = {
1314630,
},
["Verzogene Wasserkalebasse des Nomaden sammeln"] = {
1314632,
},
["Stahllaterne des Nomaden sammeln"] = {
1314634,
},
["Lagerfeuergrill des Nomaden sammeln"] = {
1314636,
},
["Servierkram des Nomaden sammeln"] = {
1314638,
},
["Langes rotes Vulperakissen sammeln"] = {
1314640,
},
["Vulpera-Briefkasten sammeln"] = {
1314642,
},
["Rundes Kissen des Nomaden sammeln"] = {
1314644,
},
["Fae-Mondzweigrolle sammeln"] = {
1314646,
},
["Stahlschmiede des Nomaden sammeln"] = {
1314648,
},
["Verstärkte behelfsmäßige Barrikade des Nomaden sammeln"] = {
1314650,
},
["Mörser und Stößel des Nomaden sammeln"] = {
1314652,
},
["Abgedeckte Servierschüssel des Nomaden sammeln"] = {
1314654,
},
["Servierschüssel des Nomaden sammeln"] = {
1314656,
},
["Steinkrug des Nomaden sammeln"] = {
1314658,
},
["Schalensammlung des Nomaden sammeln"] = {
1314660,
},
["Befestigte behelfsmäßige Barrikade des Nomaden sammeln"] = {
1314662,
},
["Leeren Bussardhorst sammeln"] = {
1314664,
},
["Geschlossene Vulperaschriftrolle sammeln"] = {
1314666,
},
["Hölzernen Laternenmast des Nomaden sammeln"] = {
1314668,
},
["Abgenutzte Wasserkalebasse des Nomaden sammeln"] = {
1314670,
},
["Wasserkalebasse des Nomaden sammeln"] = {
1314672,
},
["Holztisch des Nomaden sammeln"] = {
1314674,
},
["Steinurne des Nomaden sammeln"] = {
1314676,
},
["Erfrischungsset des Nomaden sammeln"] = {
1314678,
},
["Blaues Vulperakissen sammeln"] = {
1314680,
},
["Schwarzes Vulperakissen sammeln"] = {
1314682,
},
["Sternsamen-Setzling sammeln"] = {
1314684,
},
["Schlummernden Wildsamen sammeln"] = {
1314686,
},
["Verzierten Vulperawagen sammeln"] = {
1314688,
},
["Hängenden Wildsamen sammeln"] = {
1314690,
},
["Ensemble: Rexxars sagenumwobenes Gewand"] = {
1314712,
},
["Loageweihter Wanderer"] = {
1314715,
},
["Karawanen-Schmiedeamboss sammeln"] = {
1314719,
},
["Fae-Mondzweigtor sammeln"] = {
1314725,
},
["Lehnenden Wildhainbaum sammeln"] = {
1314730,
},
["Hängenden Wildhainefeu sammeln"] = {
1314732,
},
["Üppigen himmlischen Mondzweig sammeln"] = {
1314734,
},
["Lehnende himmlische Orchidee sammeln"] = {
1314736,
},
["Fae-Animapilzkreis sammeln"] = {
1314738,
},
["Loawaffe"] = {
1314756,
},
["Folianten des Meeres sammeln"] = {
1314786,
},
["Ursprung der Silbernen Hand sammeln"] = {
1314796,
},
["Eine kurze Geschichte der Titanen sammeln"] = {
1314801,
},
["Ensemble: Waldgeistgewand der Schreckgestalt"] = {
1314836,
},
["Ensemble: Eisgängergewand der Schreckgestalt"] = {
1314839,
},
["Ensemble: Glimmendes Gewand der Schreckgestalt"] = {
1314840,
},
["Ensemble: Frostgeistgewand der Schreckgestalt"] = {
1314841,
},
["Hexverfluchte Manifestation"] = {
1315041,
},
["Eisenhaut des Bären"] = {
1315082,
},
["Luchsauge"] = {
1315084,
},
["Nagrand-Klee sammeln"] = {
1315126,
},
["Nagrand-Wildweizen sammeln"] = {
1315128,
},
["Jungen wachenden Baum sammeln"] = {
1315131,
},
["Wachenden Hochfels-Baum sammeln"] = {
1315133,
},
["Wandernden wachenden Baum sammeln"] = {
1315135,
},
["Ausgewachsene Geisterholzeiche sammeln"] = {
1315137,
},
["Geisterholzeichenstumpf sammeln"] = {
1315139,
},
["Wachende Baumwurzel sammeln"] = {
1315141,
},
["Wachenden Steinschlag-Baum sammeln"] = {
1315143,
},
["Kalandrios' Lilie sammeln"] = {
1315145,
},
["Aborius-Kapselpflanze sammeln"] = {
1315147,
},
["Moosbewachsenen Gordawg-Stein sammeln"] = {
1315149,
},
["Nagrand-Herzefeu sammeln"] = {
1315151,
},
["Wachenden Himmelssang-Baum sammeln"] = {
1315153,
},
["Incineratus-Grasfläche sammeln"] = {
1315155,
},
["Buchband der Matriarchin"] = {
1315208,
},
["Flügel der Matriarchin"] = {
1315209,
},
["Immerblüten-Waldboden sammeln"] = {
1315337,
},
["Zyg'ee"] = {
1315373,
},
["Apfeltauchen-Eimer"] = {
1315433,
},
["Spinnen-Hexenhut"] = {
1315440,
},
["Mysteriösen importierten Piranha sammeln"] = {
1315492,
},
["\"Stolz von Sturmwind\"-Statue sammeln"] = {
1315529,
},
["Geliebten Stoffmurloc sammeln"] = {
1315668,
},
["Geliebten Plüschottuk sammeln"] = {
1315670,
},
["Geliebten Plüschottuuuuuuk sammeln"] = {
1315672,
},
["Lillistraszas Glücksenten-Plüschtier sammeln"] = {
1315674,
},
["Geliebte Plüschpuppe sammeln"] = {
1315676,
},
["Lillistraszas Glücksenten-Plüschtier"] = {
1315691,
},
["Geliebter Plüschottuk"] = {
1315719,
},
["Geliebter Plüschottuuuuuuk"] = {
1315728,
},
["Geliebter Stoffmurloc"] = {
1315766,
},
["Gemälde \"Gnoma Lisa\" sammeln"] = {
1315776,
},
["Offenen Amanigrill sammeln"] = {
1315975,
},
["Hexkerze der Amani sammeln"] = {
1315977,
},
["Uraltes Wandbild der Amani sammeln"] = {
1315979,
},
["Verrostete Wandleuchte der Amani sammeln"] = {
1315982,
},
["Hauerbewehrtes Kanu der Amani sammeln"] = {
1315984,
},
["Boralus-Fuselflasche sammeln"] = {
1316040,
},
["Transformation von Rexxars Begleiter"] = {
1316093,
},
["Valdrakkenvorratsmünze"] = {
1316100,
},
["Wegmarkierungsplakette der Kyrianer sammeln"] = {
1316161,
},
["Gebogenen blutroten Efeu sammeln"] = {
1316163,
},
["Verdrehte blutrote Wurzel sammeln"] = {
1316165,
},
["Drustvar-Glühkappen sammeln"] = {
1316167,
},
["Kurzen blutroten Eichenstumpf sammeln"] = {
1316169,
},
["Verdorrtes Grabhügelkraut sammeln"] = {
1316171,
},
["Drustvar-Flachkappe sammeln"] = {
1316173,
},
["Schneebedeckte Hochwegkiefer sammeln"] = {
1316175,
},
["Üppigen Drustvar-Hexenfarn sammeln"] = {
1316177,
},
["Verdorrte blutrote Eiche sammeln"] = {
1316179,
},
["Große blutrote Eiche sammeln"] = {
1316181,
},
["Scharlachrote Drustvar-Eiche sammeln"] = {
1316183,
},
["Scharlachrotes Drustvar-Dornholz sammeln"] = {
1316185,
1324025,
},
["Kurzen Drustvar-Eichenstumpf sammeln"] = {
1316187,
},
["Drustvar-Blätterhaufen sammeln"] = {
1316189,
},
["Drustvar-Blätterklumpen sammeln"] = {
1316191,
},
["Offenes Knochenholzfass sammeln"] = {
1316193,
},
["Versteinerten Maldraxxi-Stachel sammeln"] = {
1316195,
},
["Hohen Knochenholzstuhl sammeln"] = {
1316197,
},
["Maldraxxischen Animakristall sammeln"] = {
1316199,
},
["Maldraxxi-Abschirmgitter sammeln"] = {
1316201,
},
["Gehörnten Maldraxxi-Wildtierschädel sammeln"] = {
1316203,
},
["Schwebende Lich-Bibliothek sammeln"] = {
1316205,
},
["Schwebende Lich-Schriftrolle sammeln"] = {
1316207,
},
["Üppigen elysischer Lotus sammeln"] = {
1316209,
},
["Elysischen Herzlotus sammeln"] = {
1316211,
},
["Tiefgrüne elysische Kronenblüte sammeln"] = {
1316213,
},
["Spärliches elysisches Teichkraut sammeln"] = {
1316215,
},
["Windgepeitschte elysische Himmelsfeder sammeln"] = {
1316217,
},
["Windgepeitschtes elysisches Gebüsch sammeln"] = {
1316219,
},
["Hängenden elysischen Himmelsefeu sammeln"] = {
1316221,
},
["Üppigen elysischen Glockenblumenbusch sammeln"] = {
1316223,
},
["Elysische Knollenblume sammeln"] = {
1316225,
},
["Üppige elysische Lilie sammeln"] = {
1316227,
},
["Windgepeitschte elysische Weide sammeln"] = {
1316229,
},
["Geflügelte elysische Spiralblume sammeln"] = {
1316231,
},
["Strahlende elysische Wasserlilie sammeln"] = {
1316233,
},
["Windgepeitschtes elysisches Gras sammeln"] = {
1316235,
},
["Elysischen Himmelsfarn sammeln"] = {
1316237,
},
["Anima-betriebenen kyrianischen Ofen sammeln"] = {
1316239,
},
["Schmale Tücher der Kyrianer sammeln"] = {
1316241,
},
["Kyrianisches Provost-Bildnis sammeln"] = {
1316243,
},
["Wegmarkierung der Kyrianer sammeln"] = {
1316245,
},
["Runenreliquiar von Nathria sammeln"] = {
1316247,
},
["Zeremonielle kyrianische Standarte sammeln"] = {
1316249,
},
["Verzierte kyrianische Glasplattform sammeln"] = {
1316251,
},
["Alchemieständer der Venthyr sammeln"] = {
1316253,
},
["Animakrug des Bekenners sammeln"] = {
1316255,
},
["Bogenbücherregal aus Sündensturz sammeln"] = {
1316257,
},
["Sünderkäfig sammeln"] = {
1316259,
},
["Revendreth-Sündergefängnis sammeln"] = {
1316261,
},
["Fenster aus Nathria sammeln"] = {
1316263,
},
["Venthyrzaun sammeln"] = {
1316265,
},
["Venthyrzaunpfahl sammeln"] = {
1316267,
},
["Sündensturz-Esstisch sammeln"] = {
1316269,
},
["Kleines Fenster aus Dunkelhafen sammeln"] = {
1316271,
},
["Obsidian-Lavapfütze sammeln"] = {
1316298,
},
["Schreiendes Totem der Windflossen sammeln"] = {
1316532,
},
["Ayadas Wachsillusionen sammeln"] = {
1316562,
},
["Urteilsbecken des Wächters sammeln"] = {
1316572,
},
["Mörser und Stößel des Onyxforschers sammeln"] = {
1316633,
},
["Vorratskisten der Forscherliga sammeln"] = {
1316635,
},
["Globus der Forscherliga sammeln"] = {
1316637,
},
["Inspektionslupe der Forscherliga sammeln"] = {
1316639,
},
["Aufgerolltes Seil der Forscherliga sammeln"] = {
1316641,
},
["Feldflasche der Forscherliga sammeln"] = {
1316643,
},
["Spielaufbau des Glückspielgoblins sammeln"] = {
1316645,
},
["Spieldeck des Glückspielgoblins sammeln"] = {
1316648,
},
["Würfelset für Goblins & Grummel sammeln"] = {
1316650,
},
["Vierseitigen Würfel für Goblins & Grummel sammeln"] = {
1316652,
},
["Leere Vorratstonne des Kartells sammeln"] = {
1316654,
},
["Beleuchtetes Schild aus Lorenhall sammeln"] = {
1316656,
},
["Schwebende Kerzenscheinlaterne aus Suramar sammeln"] = {
1316658,
},
["Bogenlichttopf aus Suramar sammeln"] = {
1316660,
},
["Bankettplatte aus Suramar sammeln"] = {
1316662,
},
["Forschungstafel der Arkanistin sammeln"] = {
1316664,
},
["Statue der Hartnäckigkeit aus dem Hain der Träume sammeln"] = {
1316666,
},
["Statue der Wildheit aus dem Hain der Träume sammeln"] = {
1316668,
},
["Statue der Ausgeglichenheit aus dem Hain der Träume sammeln"] = {
1316670,
},
["Statue des Nachwachsens aus dem Hain der Träume sammeln"] = {
1316672,
},
["Wandleuchte des Sturmsangkraken sammeln"] = {
1316674,
},
["Großen Kronleuchter aus Dalaran sammeln"] = {
1317203,
},
["Premiumpaket, portofrei sammeln"] = {
1317210,
},
["Verehrte Loawaffe"] = {
1317337,
},
["Teufelsfeuerrune des Schattenmondklans sammeln"] = {
1317453,
},
["Dunkelsternrune des Schattenmondklans sammeln"] = {
1317455,
},
["Laternenmast des Zwielichtzitadelle sammeln"] = {
1317495,
},
["Azurfarbenen Runenzirkel des Magierjägers sammeln"] = {
1317510,
},
["Giftverfluchte Aszendenz"] = {
1317582,
},
["Klassische Schatztruhe sammeln"] = {
1317682,
},
["Pandarischen Zenbrunnen sammeln"] = {
1317689,
},
["Ayadas verzauberten Arbeitstisch sammeln"] = {
1317701,
},
["Rituellen Embaaribogen sammeln"] = {
1317707,
},
["Heroisches Seelenfragment"] = {
1318437,
},
["Verwunschenes Grimmflut-Anwesen sammeln"] = {
1318594,
},
["Ensemble: Gewöhnliches Samtgewand des Reisenden"] = {
1319346,
},
["Ensemble: Gewöhnliches Kohlegewand des Reisenden"] = {
1319347,
},
["Ensemble: Gewöhnliches Leinengewand des Dorfbewohners"] = {
1319349,
},
["Ensemble: Gewöhnliches Wollgewand des Dorfbewohners"] = {
1319350,
},
["Ensemble: Bunte Mantelsammlung des Reisenden"] = {
1319448,
},
["Ensemble: Maskengalerie der verfluchten Waldhexe"] = {
1319449,
},
["Ensemble: Literatenkappen des Adligen"] = {
1319450,
},
["Archaischer Amanischlüssel"] = {
1319902,
},
["Kannenpflanze aus Zuldazar sammeln"] = {
1320032,
},
["Fleischfressende Pflanze aus Zuldazar sammeln"] = {
1320034,
},
["Loageweihte Fächerpalme sammeln"] = {
1320036,
},
["Berstende Blüte aus Zuldazar sammeln"] = {
1320038,
},
["Lauerranke aus Zuldazar sammeln"] = {
1320040,
},
["Bannerefeu aus Zuldazar sammeln"] = {
1320042,
},
["Windende Palme aus Zuldazar sammeln"] = {
1320044,
},
["Greifende Wurzelranke aus Zuldazar sammeln"] = {
1320046,
},
["Wandmoos der Zanchuli sammeln"] = {
1320048,
},
["Blühende Palme aus Zuldazar sammeln"] = {
1320053,
},
["Palme von Pa'ku sammeln"] = {
1320055,
},
["Wappenblüte aus Zuldazar sammeln"] = {
1320057,
},
["Dornenkronenbaum aus Zuldazar sammeln"] = {
1320059,
},
["Bodenblütenkollektion aus Zuldazar sammeln"] = {
1320061,
},
["Bescheinigung der Singularität"] = {
1320729,
},
["Eingestimmter uralter Stegodon"] = {
1320798,
},
["Knisternder uralter Stegodon"] = {
1320801,
},
["Grollender Dschungelstegodon"] = {
1320802,
},
["Donnernder urzeitlicher Stegodon"] = {
1320803,
},
["Kindurus Federkiel des Verschwindens"] = {
1320854,
},
["Stumpfi"] = {
1320926,
},
["Sumpfi"] = {
1320950,
},
["Rumpfi"] = {
1320954,
},
["Frumpfi"] = {
1320959,
},
["Schleife werfen"] = {
1320966,
},
["Mickriger Schneefreund"] = {
1320982,
},
["Winterrrgls pinienbetriebene Zuckerstangenkonstruktion"] = {
1321944,
},
["Das Ornament der Mitternacht sammeln"] = {
1322033,
},
["Gemütliches Hüttenbett sammeln"] = {
1322035,
},
["Gemütlichen Hüttenkrug sammeln"] = {
1322105,
},
["Gemütlichen Hüttenkamin sammeln"] = {
1322118,
},
["Gemütliches Hüttenhaustierbett sammeln"] = {
1322121,
},
["Gemütliches Hüttensofa sammeln"] = {
1322123,
},
["Gemütliche Hüttenstrümpfe sammeln"] = {
1322125,
},
["Gemütliche gelbe Hüttenlichterkette sammeln"] = {
1322127,
},
["Gemütliche Hüttenvorhänge sammeln"] = {
1322129,
},
["Badewanne des Winterfrosts sammeln"] = {
1322132,
},
["Thron des Winterfrosts sammeln"] = {
1322134,
},
["Kleinen Eiszapfen des Winterfrosts sammeln"] = {
1322136,
},
["Großen Eiszapfen des Winterfrosts sammeln"] = {
1322138,
},
["Eiszapfenbrocken des Winterfrosts sammeln"] = {
1322141,
},
["Schneemann des Winterfrosts sammeln"] = {
1322144,
},
["Schneebedeckten Baum des Winterfrosts sammeln"] = {
1322146,
},
["Gemütliches Hüttentagesfenster sammeln"] = {
1322148,
},
["Gemütliches Hüttennachtfenster sammeln"] = {
1322150,
},
["Gemütliche weiße Hüttenlichterkette sammeln"] = {
1322726,
},
["Gemütliche blaue Hüttenlichterkette sammeln"] = {
1322728,
},
["Markeet des Ewigen"] = {
1323203,
},
["Eleganten links gebundenen Vorhang sammeln"] = {
1323279,
},
["Kanone des Scharlachroten Kreuzzugs sammeln"] = {
1324010,
},
["Schild des Scharlachroten Kreuzzüglers sammeln"] = {
1324012,
},
["Kommandozelt des Argentumkreuzzugs sammeln"] = {
1324018,
},
["Scharlachroten Kreuzzügler beschwören"] = {
1324023,
},
["Der Argentumkreuzzug"] = {
1324029,
},
["Bücherregal aus der Bibliothek von Karazhan sammeln"] = {
1324032,
},
["Kulisse von Romulo und Julianne sammeln"] = {
1324037,
},
["Rotkäppchen-Kulisse sammeln"] = {
1324039,
},
["Kulisse von Dorothees Reise sammeln"] = {
1324044,
},
["Steinältestenreplik sammeln"] = {
1324053,
},
["Widderstatue der Ammun'ar sammeln"] = {
1324065,
},
["Falkenstatue der Rajh'ar sammeln"] = {
1324067,
},
["Schakalstatue der Anub'ar sammeln"] = {
1324095,
},
["Pyramidenbrunnen aus Ramkahen sammeln"] = {
1324104,
},
["Brunnen des Perlflossenfischers sammeln"] = {
1324111,
},
["Lotusbrunnen der Jinyu sammeln"] = {
1324113,
},
["Briefpfahl der Jinyu sammeln"] = {
1324115,
},
["Blasenlampenranke der Perlflossen sammeln"] = {
1324119,
},
["Schatztruhe der Azsh'ari sammeln"] = {
1324133,
},
["Dracheneikerze aus Valdrakken sammeln"] = {
1324141,
},
["Dekoratives bronzenes Drachenei sammeln"] = {
1324146,
},
["Dekoratives schwarzes Drachenei sammeln"] = {
1324151,
},
["Dekoratives grünes Drachenei sammeln"] = {
1324153,
},
["Dekoratives rotes Drachenei sammeln"] = {
1324155,
},
["Dekoratives blaues Drachenei sammeln"] = {
1324157,
},
["Servierteller des Ewigen Palastes sammeln"] = {
1324159,
},
["Bibliothekssäule des Ewigen Palastes sammeln"] = {
1324161,
},
["Korallenrankenlaternenmast aus Nazjatar sammeln"] = {
1324163,
},
["Trainingsattrappe des Aspiranten der Kyrianer sammeln"] = {
1324167,
},
["Torbogen des maldraxxischen Nekrolords sammeln"] = {
1324170,
},
["Runenverzierten Brunnen der Nachtfae sammeln"] = {
1324172,
},
["Animadurchfluteten Laternenmast der Venthyr sammeln"] = {
1324174,
},
["Torbogen von Valdrakken sammeln"] = {
1324178,
},
["Glasbogen der Gärten der Einigkeit sammeln"] = {
1324182,
},
["Meereslichtwandleuchte sammeln"] = {
1324377,
},
["Herzbann-Hexnarbe sammeln"] = {
1324519,
},
["Drustgehauenen Runenmarker sammeln"] = {
1324521,
},
["Drustgehauene Runensäule sammeln"] = {
1324523,
},
["Herzbann-Weidenbildnis sammeln"] = {
1324525,
},
["Linken Kupfermaskaron des Gezeitenweisen sammeln"] = {
1324527,
},
["Rechten Kupfermaskaron des Gezeitenweisen sammeln"] = {
1324529,
},
["Herzbann-Hexzeichen sammeln"] = {
1324532,
},
["Herzbann-Hexmarkierung sammeln"] = {
1324534,
},
["Herzbann-Runensteinkreis sammeln"] = {
1324536,
},
["Herzbann-Wachskerze sammeln"] = {
1324706,
},
["Herzbann-Hexfänger sammeln"] = {
1324709,
},
["Collect Gift Bow"] = {
1324804,
},
["Kette mit Winterhauchlichtern sammeln"] = {
1324808,
},
["Lange Kette mit Winterhauchlichtern sammeln"] = {
1324813,
},
["Großes weißes Winterhauchgeschenk sammeln"] = {
1324817,
},
["Gestrickte Winterhauchsocke sammeln"] = {
1324823,
},
["Kleine Zuckerstange sammeln"] = {
1324828,
},
["Kleines grünes Winterhauchgeschenk sammeln"] = {
1324831,
},
["Großes rotes Winterhauchgeschenk sammeln"] = {
1324833,
},
["Vergoldetes rotes verpacktes Geschenk sammeln"] = {
1324835,
},
["Kleines rotes Winterhauchgeschenk sammeln"] = {
1324839,
},
["Kleines grünes verpacktes Geschenk sammeln"] = {
1324843,
},
["Admiralstheatervorhänge sammeln"] = {
1324845,
},
["Prächtige Theatervorhänge sammeln"] = {
1324847,
},
["Königliche Theatervorhänge sammeln"] = {
1324849,
},
["Improvisierte Theatervorhänge sammeln"] = {
1324851,
},
["Leichte Theatervorhänge sammeln"] = {
1324853,
},
["Schülertheatervorhänge sammeln"] = {
1324855,
},
["Traditionelle Theatervorhänge sammeln"] = {
1324857,
},
["Gestreifte Theatervorhänge sammeln"] = {
1324859,
},
["Ruinierte Theatervorhänge sammeln"] = {
1324861,
},
["Zerlumpte Theatervorhänge sammeln"] = {
1324863,
},
["Zuckerstangenseilpylon sammeln"] = {
1324866,
},
["Zuckerstangenseil sammeln"] = {
1324872,
},
["Gestreifte Winterhauchsocke sammeln"] = {
1324874,
},
["Verzierten Winterschlitten sammeln"] = {
1324880,
},
["Winterhauchkranz sammeln"] = {
1324882,
},
["Vergoldetes schwarzes verpacktes Geschenk sammeln"] = {
1324885,
},
["Vergoldetes schwarzes Geschenk sammeln"] = {
1324893,
},
["Violette Geschenkschleife sammeln"] = {
1324901,
},
["Winterhauchmistelzweig sammeln"] = {
1324907,
},
["Ensemble: Set des Wüstenwandererjägers"] = {
1325206,
},
["Wiederbelebter Skelettraptor"] = {
1325226,
},
["Trank der Barriere"] = {
1326214,
},
["Festliche rote Kerze sammeln"] = {
1326321,
},
["Ensemble: Rot-griesgrüner Trainingsanzug"] = {
1326630,
},
["Verfluchten Spiegel des Geschichtenerzählers sammeln"] = {
1326829,
},
["Spiegel des Geschichtenerzählers sammeln"] = {
1326834,
},
["Unheimlichen Spiegel sammeln"] = {
1326838,
},
["Blutigen Spiegel sammeln"] = {
1326842,
},
["Verhexten Spiegel sammeln"] = {
1326844,
},
["Spiegel der Fae sammeln"] = {
1326846,
},
["Altfeder Pepe sammeln"] = {
1326956,
},
["Verhexter winziger Foliant"] = {
1327156,
},
["Woge der überlieferten Weisheit"] = {
1327239,
},
["Eisigen Hüttenbau sammeln"] = {
1328437,
},
["Gemütlichen Hüttenbau sammeln"] = {
1328439,
},
["Sturmwindaußenposten der Lichtgeschmiedeten sammeln"] = {
1329323,
},
["Ensemble: Brutale Silberrüstung"] = {
1329374,
},
["Ensemble: Brutale Goldrüstung"] = {
1329391,
},
["Ensemble: Brutale Eisenrüstung"] = {
1329413,
},
["Ensemble: Brutale Stahlrüstung"] = {
1329423,
},
["Bordgefertigte Figur der Verlassenen sammeln"] = {
1309251,
},
["Bordgefertigte Figur der Menschen sammeln"] = {
1309253,
},
["Raum Full_Layout_HalloweenManor_Prefab_L01 sammeln"] = {
1316945,
},
["Große Grimmflut-Tafel sammeln"] = {
1317615,
},
["Grimmflut-Beistelltisch sammeln"] = {
1317618,
},
["Grimmflut-Esszimmerstuhl sammeln"] = {
1317620,
},
["Grimmflut-Couch sammeln"] = {
1317626,
},
["Kleinen Grimmflut-Teppich sammeln"] = {
1317628,
},
["Grimmflut-Teppich sammeln"] = {
1317630,
},
["Grimmflut-Sofatisch sammeln"] = {
1317632,
},
["Grimmflut-Flügel sammeln"] = {
1317634,
},
["Grimmflut-Tentakel sammeln"] = {
1317640,
},
["Grimmflut-Ausstellanker sammeln"] = {
1317642,
},
["Verzauberte Grimmflut-Kerzen sammeln"] = {
1317644,
},
["Grimmflut-Kronleuchter sammeln"] = {
1317646,
},
["Grimmflut-Wandleuchte sammeln"] = {
1317650,
},
["Grimmflut-Kandelaber sammeln"] = {
1317653,
},
["Grimmflut-Bücherregal sammeln"] = {
1317655,
},
["Grimmflut-Bodenluke sammeln"] = {
1317657,
},
["Große verzauberte Grimmflut-Kerze sammeln"] = {
1317660,
},
["Verzauberte Grimmflut-Kerze sammeln"] = {
1317665,
},
["Kleine verzauberte Grimmflut-Kerze sammeln"] = {
1317668,
},
["Grimmflut-Fenster bei Tag sammeln"] = {
1318784,
},
["Grimmflut-Fenster bei Nacht sammeln"] = {
1318786,
},
["Windquell sammeln"] = {
1282233,
},
["Glockenspiel der Windformer sammeln"] = {
1282234,
},
["Standarte der Shen'dorei sammeln"] = {
1282235,
},
["Wandtuch aus Zephras sammeln"] = {
1282236,
},
["Handgemachtes Kissen der Shen'dorei sammeln"] = {
1283496,
},
["Einsiedlerkrebs der Tuskarr"] = {
1293028,
},
["Gezeitengebundene Verstärkungsrune"] = {
1295329,
},
["Die Sänfte des Grafen"] = {
1266982,
},
["Ensemble: Freizeitkleidung des erfahrenen Abenteurers"] = {
1306128,
},
["Eisfischerzelt der Tuskarr"] = {
1295126,
},
["Scharlachrote Lady"] = {
1267077,
},
["Augenpirscher"] = {
1315275,
},
["Delta"] = {
1295658,
},
["Schattenfalke der Spitzen"] = {
1299156,
},
["Ensemble: Tracht des Shen'dorei-Magisters"] = {
1289402,
},
["Ensemble: Tracht des Shen'dorei-Friedensbewahrers"] = {
1289407,
},
["Ensemble: Tracht des Shen'dorei-Himmelsdeuters"] = {
1289417,
},
["Ensemble: Tracht des Eiferers der Al'Aketh"] = {
1289419,
},
["Treuer Gefährte des erfahrenen Abenteurers"] = {
1309376,
},
["Schwarze Bosheit"] = {
1311627,
},
["Windquell der Shen'dorei"] = {
1309196,
},
["Feuergrube der Tuskarr sammeln"] = {
1309118,
},
["Hängegrill der Tuskarr sammeln"] = {
1309123,
},
["Angelausrüstungsständer der Tuskarr sammeln"] = {
1309127,
},
["Himmelblaue Stolzklaue"] = {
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
["Verschlagene Truhe sammeln"] = {
1317813,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
