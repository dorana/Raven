local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "deDE" then return end

local spells = {
["Arkane Kanalisierung mit Portal"] = {
415440,
},
["[DNT] Kill Credit: Bear Cleansed"] = {
415443,
},
["[DNT] Escort: Talked with Maiev"] = {
415447,
},
["Astralklingen"] = {
415455,
415458,
415463,
415464,
},
["Schwere Kanonenkugeln tragen"] = {
415461,
},
["Zurückspulen!"] = {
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
["Essenzverschlinger"] = {
415479,
415673,
415676,
},
["Despawn De-Energize Objects [DNT]"] = {
415485,
},
["Verblassen des Zeitrissportals"] = {
415490,
},
["Pilzansturm"] = {
415491,
415492,
415493,
415494,
415496,
},
["Schleimpilz"] = {
415495,
},
["Gewänder des Rissheilers"] = {
415497,
},
["Bombe zerstören"] = {
415500,
415501,
415529,
},
["Medaillen"] = {
415504,
415655,
419953,
466687,
},
["[DNT] Kill Credit: Nolaki Freed"] = {
415505,
},
["Fungussprung"] = {
415508,
415509,
415510,
},
["Verteidigung des Baums"] = {
415512,
},
["[DNT] Tree Defender Aura"] = {
415514,
415542,
},
["Umarmung des Traumwandlers"] = {
415516,
415649,
415651,
},
["Traumsprunganleitung"] = {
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
["Splittermine"] = {
415521,
415522,
415523,
415524,
},
["Wellenlimit"] = {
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
["Weidenmann der Schatten"] = {
415536,
415547,
},
["Rennzeiten: Rubinlebensschrein-Schleife"] = {
415541,
},
["Superblüte – Fahrzeug fahren"] = {
415546,
},
["Portal Visual [DNT]"] = {
415548,
},
["Aschebombe"] = {
415555,
415556,
415557,
415559,
},
["Wolfsherz"] = {
415558,
},
["[DNT] Wickerman of Shadows Cosmetic"] = {
415563,
},
["Arrow Visual [DNT]"] = {
415565,
415572,
},
["Silber"] = {
415566,
},
["Heiltrank des Traumwandlers"] = {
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
["Weidenmann der Wahnvorstellungen"] = {
415575,
415577,
},
["[DNT] Wickerman of Delusions Cosmetic"] = {
415578,
},
["[DNT] Skull of Guldan Aura"] = {
415579,
},
["Mit Stein Zwiesprache halten"] = {
415582,
},
["Binding Visual [DNT]"] = {
415584,
415586,
},
["Umsicht der Wächterin"] = {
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
["Eingeschlossenes Schicksal"] = {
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
["Weidenmann der Dornen"] = {
415611,
415612,
},
["Großes eingeschlossenes Schicksal"] = {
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
["Herzstopper"] = {
415623,
415624,
415636,
426420,
426447,
},
["Weidenmann der Funken"] = {
415629,
415630,
},
["[DNT] Wicker man of Embers Cosmetic"] = {
415631,
},
["[DNT] Felemental Boss Aura"] = {
415634,
},
["Rennzeiten: Wildreservat-Slalom"] = {
415638,
},
["Rennzeiten: Glutstrom-Flug"] = {
415639,
},
["Rennzeiten: Flusslauf des Hohen Blätterdachs"] = {
415640,
},
["Rennzeiten: Uktuluter Küstenachter"] = {
415641,
},
["Rennzeiten: Schwingenrastkreisel"] = {
415642,
},
["Rennzeiten: Blitzfrost-Überflug"] = {
415643,
},
["Rennzeiten: Wildreservat-Parcours"] = {
415644,
},
["Wie es vorhergesehen war"] = {
415646,
416874,
},
["Rennzeiten: Sonnentüpfelhainstrecke"] = {
415650,
},
["Rennzeiten: Moor-Durchflug"] = {
415652,
},
["Rennzeiten: Schluchtflusslauf"] = {
415653,
},
["Rennzeiten: Smaragdgartenaufstieg"] = {
415654,
},
["Rennzeiten: Maruukaispurt"] = {
415656,
},
["Rennzeiten: Spurt zum Spiegel des Himmels"] = {
415657,
},
["Rennzeiten: Stromschnellenstrecke"] = {
415658,
},
["Rennzeiten: Sprint des Azurblauen Gebirges"] = {
415659,
},
["Rennzeiten: Slalom des Azurblauen Gebirges"] = {
415660,
},
["Rennzeiten: Vakthrosaufstieg"] = {
415661,
},
["Rennzeiten: Iskaara-Tour"] = {
415662,
},
["Rennzeiten: Frostland-Überflug"] = {
415663,
},
["Rennzeiten: Archivring"] = {
415664,
},
["Rennzeiten: Flug des Wallenden Walds"] = {
415665,
},
["Rennzeiten: Tyrhold-Tournee"] = {
415666,
},
["Erbebende Erde"] = {
415667,
},
["Rennzeiten: Klippenrundstrecke"] = {
415668,
},
["Rennzeiten: Akademieaufstieg"] = {
415669,
},
["Rennzeiten: Gartenpromenade"] = {
415670,
},
["Rennzeiten: Kreuz und quer durch die Höhlen"] = {
415671,
},
["Waffenständer der Bluthorde"] = {
415686,
415687,
415688,
},
["Waffenständer der großen, glorreichen Allianz"] = {
415689,
415690,
415691,
},
["Rauchsau"] = {
415692,
},
["Riesenbombe ziehen"] = {
415694,
415695,
},
["Bombenbewegung"] = {
415696,
},
["Blutmine"] = {
415698,
415700,
415701,
415702,
},
["Undurchdringlicher Schild des Lichts"] = {
415721,
415722,
},
["Reinklatschen"] = {
415753,
},
["Ewige Blitzsalve"] = {
415770,
},
["[DNT] Listener"] = {
415772,
},
["Temporaldetonation"] = {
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
["Kriegsgefangenenketten"] = {
415784,
415785,
},
["Rennzeiten: Sturmrisskrater-Rundflug"] = {
415789,
},
["Rennzeiten: Morqutaufstieg"] = {
415790,
},
["Rennzeiten: Nistklufttour"] = {
415791,
},
["Rennzeiten: Südinselroute"] = {
415792,
},
["Rennzeiten: Kalderakurven"] = {
415793,
},
["Rennzeiten: Verbotene-Insel-Eile"] = {
415794,
},
["Rennzeiten: Kristallkreisel"] = {
415795,
},
["Rennzeiten: Kalderarundflug"] = {
415796,
},
["Rennzeiten: Schwefelhast"] = {
415797,
},
["Rennzeiten: Schimmerslalom"] = {
415798,
},
["Rennzeiten: Loamm-Jagd"] = {
415799,
},
["Rennzeiten: Schwefelsprint"] = {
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
["Trank der schwindenden Träume"] = {
415810,
423414,
423416,
},
["Prunkrüstung von Valhalas"] = {
415811,
},
["Halsberge der Disziplin"] = {
415814,
},
["Kleidung des Lebensspenders"] = {
415823,
},
["Schicke Gewänder"] = {
415824,
},
["Erschaffungszauber für Wachoffizier"] = {
415825,
444462,
},
["Triangulation"] = {
415826,
},
["Traumschritt"] = {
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
["Heiliges Armageddon"] = {
415847,
},
["Bitte sehr!"] = {
415849,
416105,
},
["Flammengift"] = {
415850,
},
["Schlummern"] = {
415854,
},
["Glutfluch"] = {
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
["Asynchronität"] = {
415863,
418619,
},
["Schatten des Weidenmanns"] = {
415864,
},
["Rennzeiten: Teufelstour"] = {
415866,
},
["Rennzeiten: Winterwanderung"] = {
415867,
},
["Rennzeiten: Nordrassilspirale"] = {
415868,
},
["Rennzeiten: Hyjalheißfuß"] = {
415869,
},
["Rennzeiten: Raketenbahnritt"] = {
415870,
},
["Rennzeiten: Eschentalecke"] = {
415871,
},
["Rennzeiten: Durotardurchquerung"] = {
415872,
},
["Rennzeiten: Webergewebe"] = {
415873,
},
["Rennzeiten: Desolacedrift"] = {
415874,
},
["Rennzeiten: Großer Schluchtsturzflug"] = {
415875,
},
["Rennzeiten: Rasierklingenrondell"] = {
415876,
},
["Rennzeiten: Faden der Tausend Nadeln"] = {
415877,
},
["Rennzeiten: Feralasschuttstreifzug"] = {
415878,
},
["Rennzeiten: Ausmaß von Ahn'Qiraj"] = {
415879,
},
["Rennzeiten: Uldumumkreis"] = {
415880,
},
["Rennzeiten: Kraterkreisel von Un'Goro"] = {
415881,
},
["[DNT] Banshee Queen Aura"] = {
415882,
},
["Geschenk des weißen Kriegswolfs"] = {
415887,
},
["Remove 1 Out of Sync Stack [DNT]"] = {
415888,
},
["[DNT] Dragon Isles - Sound Enabler- WAR Machine"] = {
415889,
},
["Bombenwerfer"] = {
415893,
415894,
415951,
416725,
417214,
417215,
},
["Schrapnellverteiler"] = {
415896,
416476,
416726,
417227,
},
["(DNT) Shadow Channelling"] = {
415897,
},
["Schienengewehr"] = {
415900,
},
["Kurbelknall"] = {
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
["Verbesserte Massenunsichtbarkeit"] = {
415945,
},
["[DNT] Credit Event"] = {
415950,
},
["Time Slime Prime Combat Start Conversation [DNT]"] = {
415952,
},
["Fallender Stein"] = {
415963,
416023,
416060,
416174,
},
["Zahn-und-Bolzen-Meter: Fertigkeitsleiste anwenden"] = {
415964,
},
["[PH] Cogs  Area Trigger"] = {
415965,
},
["Schaumige Gebräue"] = {
415967,
415968,
1220448,
1220492,
1220502,
1220503,
},
["Valdrakkenblasen abbrechen"] = {
415969,
},
["Ruferwarnungen"] = {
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
["Minidungeon betreten"] = {
415983,
},
["Schlummernder Friedensblumentee"] = {
416001,
},
["[DNT] Kill Credit: Fel Portal Closed"] = {
416018,
},
["Lysander signalisieren"] = {
416036,
},
["Träumende Hingabe"] = {
416047,
416120,
416122,
416123,
416127,
416132,
},
["Zermürbender Spieß"] = {
416052,
426765,
},
["Lysanders Sorgen"] = {
416061,
416070,
},
["Verrottende Lache"] = {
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
["Öl ins Feuer"] = {
416094,
1262017,
1262035,
1262040,
1262159,
},
["Äonenüberladung"] = {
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
["Traumsprungtraumfall"] = {
416101,
416103,
},
["Geschenk des hungrigen schwarzen Greifen"] = {
416104,
},
["Pilzerholung"] = {
416108,
},
["(DNT) Channel: Amber"] = {
416109,
},
["[DNT] Centaur Site Marker Aura"] = {
416119,
},
["Zeitwege herbeirufen"] = {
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
["Teufelswurzrankenziehen"] = {
416138,
},
["Temporalatem"] = {
416139,
},
["Ernter - Sprechen"] = {
416140,
},
["Seuchenbelastung"] = {
416142,
},
["Portable Partyplatte"] = {
416145,
416149,
},
["Red Eyes [DNT]"] = {
416146,
},
["[DNT] Bloodfeast Aura"] = {
416147,
},
["Ewigen Hüter beschwören"] = {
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
["Zeitlinienstrahlen"] = {
416182,
416184,
416185,
},
["Dämonisches Können"] = {
416183,
},
["[DNT] Meat Missiles"] = {
416187,
},
["Beute deaktivieren"] = {
416190,
},
["Monstrositätenklumpen tragen"] = {
416191,
},
["Unbarmherzigkeit"] = {
416192,
1266328,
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
["In den Riss werfen"] = {
416208,
},
["[DNT] Meat Rift Impact"] = {
416211,
},
["Mit unhöflichen Kritzeleien bedeckt"] = {
416214,
},
["Eine Weile bleiben"] = {
416217,
449068,
},
["[DNT] Send Event: Conversation in Shadow Hold's Lower Floor"] = {
416218,
},
["Lord Schattenfluchs Seelenstein"] = {
416219,
416229,
416694,
},
["[DNT] Bloody Time Rift Aura"] = {
416222,
},
["Zwergenmedizin"] = {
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
["Temporalprojektion"] = {
416231,
},
["Robuster Stein"] = {
416233,
},
["Tower - Major Find - Clear All + Despawn [DNT]"] = {
416235,
},
["Würgende Dunkelheit"] = {
416236,
416238,
416857,
},
["Den Lauf der Geschichte beobachten"] = {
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
["Kollabierender Zeitriss"] = {
416261,
},
["Ewige Verderbnis"] = {
416263,
416264,
416265,
416266,
416290,
},
["Korrodierte Rüstung"] = {
416268,
418345,
},
["RAF2"] = {
416269,
},
["Ehre der Verlassenen"] = {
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
["Verfluchter Hitzkopf"] = {
416327,
416331,
416332,
416334,
416335,
},
["Grimoire des Höllenfeuerteufelswichtels"] = {
416330,
},
["Grimoire des leerenberührten Teufelswichtels"] = {
416336,
},
["Grimoire des Trickserteufelswichtels"] = {
416339,
},
["Unheilvoller Einschlag"] = {
416341,
},
["Grimoire des dämonischen Wichtels"] = {
416344,
},
["Grimoire des Dunkelfeuerwichtels"] = {
416352,
},
["[DNT] Book Storm"] = {
416353,
},
["Grimoire des Teufelsfrostwichtels"] = {
416360,
},
["Akolyth der Schattenflamme"] = {
416361,
},
["[DNT] Book Aura"] = {
416362,
},
["[DNT]Cancel Blue Whelp Intro Conversation"] = {
416363,
},
["Grimoire des Schreckensfeuerwichtels"] = {
416364,
},
["[DNT]Cancel Green Whelp Intro Conversation"] = {
416365,
},
["Grimoire des nethergebundenen Wichtels"] = {
416366,
},
["[DNT] Book Storm Area Trigger FX"] = {
416367,
},
["Grimoire des Teufelslohenwichtels"] = {
416368,
},
["Blendender Frost"] = {
416369,
},
["Vorschlaghammerschaufel"] = {
416370,
},
["De-Energize Self [DNT]"] = {
416371,
},
["[DNT] Delusion Curse Visual"] = {
416479,
},
["Entfesseltes Inferno"] = {
416506,
},
["[DNT] Delusion Clone Mirror"] = {
416555,
},
["Railgun"] = {
416556,
416728,
417243,
466574,
},
["[DNT] Area Trigger Ping"] = {
416559,
},
["Qualmendes Traumherz"] = {
416560,
},
["Äschernes Traumherz"] = {
416561,
},
["Loderndes Traumherz"] = {
416562,
},
["Gequältes Traumherz"] = {
416563,
},
["Tiefgrünes Traumherz"] = {
416565,
},
["[DNT] Ride Book Vehicle"] = {
416566,
},
["Seiten ausreißen"] = {
416592,
420230,
},
["Xavius' Schachzug"] = {
416615,
},
["Schreckenswind beschwören"] = {
416616,
},
["[DNT] Nest Interact"] = {
416617,
},
["Verdammnisblüte"] = {
416621,
416699,
},
["Pausiert"] = {
416633,
420108,
424193,
424437,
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
["Prinzessin Vorquistrasza erlernen"] = {
416678,
},
["Beherzte Kurzklinge"] = {
416682,
},
["Tapfere Kurzklinge"] = {
416683,
},
["Magierbann-Nexus"] = {
416684,
},
["Smokeys Feuerschleuder"] = {
416685,
},
["Sturmbetrachter"] = {
416686,
},
["Hochheiliger Wächter"] = {
416687,
},
["Giftschlitzer"] = {
416688,
432142,
1258417,
},
["Schädelsteinknüttel"] = {
416689,
},
["Wandererwegweiser"] = {
416690,
},
["Runderneuerter Läuterer"] = {
416691,
},
["Geweihter Lederhut"] = {
416692,
},
["Annuna erlernen"] = {
416693,
},
["Pallibrius erlernen"] = {
416695,
},
["Somnius erlernen"] = {
416696,
},
["Identifizierter Gegenstand"] = {
416697,
},
["Deaktivierte Legionskonsole"] = {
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
["Nekrotische Essenz"] = {
416713,
},
["Flamme intensivieren"] = {
416714,
419800,
},
["Explosionszone"] = {
416719,
451755,
},
["[DNT] Slain"] = {
416723,
},
["Waffe der Bluthorde"] = {
416731,
},
["Waffe der großen, glorreichen Allianz"] = {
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
["Teleport: Ulderoth"] = {
416736,
},
["Teleport: Azewut"] = {
416737,
},
["Teleport: Azq'roth"] = {
416738,
},
["Teleport: Die Kriegslande"] = {
416739,
},
["Teleport: A.Z.E.R.O.T.H."] = {
416740,
},
["Giftige Mandibeln"] = {
416744,
},
["Gift der Anub'ar"] = {
416745,
},
["Schlingenwurf"] = {
416750,
},
["Seuchenmiasma"] = {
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
["Menethilmutwillen"] = {
416766,
},
["Gefrorener Aufruhr"] = {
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
["Gefrorenes Herz treten"] = {
416784,
},
["[DNT] Trigger Spot"] = {
416786,
},
["Aufgewärmt"] = {
416787,
},
["Erntefackel aufstellen"] = {
416791,
416794,
},
["Speer zurückgebracht"] = {
416795,
416823,
416824,
},
["Überschüssige Erntefackel"] = {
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
["Pterrordaxschlag"] = {
416810,
},
["Kreatur der Träume"] = {
416811,
420351,
424811,
429610,
434250,
},
["Gegenstände entfernen: Teufelskiefernzapfen"] = {
416815,
},
["Höllische Dezimierung"] = {
416817,
},
["Verwüsterexplosion"] = {
416819,
},
["[DNT] Ice Block Eject All Passengers"] = {
416821,
},
["[DNT] Exit Ice Block"] = {
416822,
},
["Mondfinsternis"] = {
416827,
416833,
416845,
416855,
1233272,
},
["Chaosbrandmal - Kopie"] = {
416829,
416830,
},
["Formbare Monstrosität"] = {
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
["Rennzeiten: Gilneasgambit"] = {
416839,
},
["Rennzeiten: Luftspaß von Loch Modan"] = {
416840,
},
["Rennzeiten: Sengslalom"] = {
416841,
},
["Rennzeiten: Schattenschrecken"] = {
416842,
},
["Rennzeiten: Totenwindtour"] = {
416843,
},
["Rennzeiten: Elwynnetappe"] = {
416844,
},
["Rennzeiten: Gurubashigala"] = {
416846,
},
["Rennzeiten: Eisenschmiedeerkundung"] = {
416847,
},
["Rennzeiten: Funke der Verwüsteten Lande"] = {
416848,
},
["Rennzeiten: Pestländerprüfung"] = {
416849,
},
["Rennzeiten: Beutebuchtgeballer"] = {
416850,
},
["Rennzeiten: Luntenbrand-Rundenstunt"] = {
416851,
},
["Rennzeiten: Krazzwerke-Kaos"] = {
416852,
},
["Rennzeiten: Rotkammrally"] = {
416853,
},
["[DNT] Frost Giant Dissolve"] = {
416854,
},
["Schattenfluch"] = {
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
["Queststart"] = {
416858,
426093,
426129,
426140,
426165,
432022,
433233,
436876,
},
["[DNT] Shadow Fire Cosmetic"] = {
416860,
},
["Schreckenslord verwandeln"] = {
416862,
},
["Götzensitz - Ziele erfassen"] = {
416866,
},
["Segen der Lichtschmiede"] = {
416871,
},
["Inspiration der Lichtschmiede"] = {
416872,
416873,
},
["Lichtschmiede"] = {
416876,
},
["Traumeinstimmung"] = {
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
["Erdhauch"] = {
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
["Zeitwege reparieren"] = {
416959,
},
["Gebändigte Val'kyr"] = {
416961,
},
["Ungeborene Val'kyr fallen lassen"] = {
416985,
},
["Val'kyrwurf"] = {
416986,
},
["[DNT] Summon Unborn"] = {
416989,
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
["Fyr'alath, der Traumreißer"] = {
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
["Informationen transmutieren"] = {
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
["Zutatenspiel – Aktiv"] = {
417034,
},
["KI-Flächenzauber"] = {
417035,
448180,
453175,
472214,
1226424,
1308539,
1308565,
1308573,
1308744,
1308760,
1308761,
1312043,
1315320,
1315321,
1315397,
1315398,
1315400,
1315403,
1315416,
1315452,
1315461,
1315476,
1315597,
1315603,
1315606,
1315608,
1315610,
1315613,
1315616,
1315617,
1315621,
1315624,
1315625,
1315679,
1315729,
1315734,
1316519,
1316787,
1317572,
1320647,
},
["Zutatenspiel aktiv – Abbrechen"] = {
417036,
},
["Zutaten-Questgeber beschwören"] = {
417037,
417070,
},
["[DNT] Bolvar Exit Vehicle"] = {
417038,
},
["Freyas Segen"] = {
417041,
},
["[DNT] Sentinel React"] = {
417047,
},
["Prophetische Steinschuppe"] = {
417049,
417050,
417069,
417139,
417290,
417356,
},
["Ein Mann und sein Pferd reiten dahin"] = {
417055,
},
["Energieerfülltes Stundenglas"] = {
417124,
417140,
417144,
417153,
417154,
417156,
},
["Mondbestrahlte Gewänder"] = {
417130,
},
["Wut von Fyr'alath"] = {
417131,
417132,
417134,
417138,
420564,
424094,
},
["Stundenglas ergreifen"] = {
417133,
},
["Stundenglas platzieren"] = {
417137,
},
["Zutat D hinzufügen"] = {
417143,
},
["Trockenblasen"] = {
417150,
417151,
},
["Energieerfüllter Stundenglassand"] = {
417160,
},
["Zutat C hinzufügen"] = {
417163,
},
["Zutat B hinzufügen"] = {
417167,
},
["Zutat A hinzufügen"] = {
417168,
},
["Fortschrittsverfolger"] = {
417172,
456003,
1257904,
},
["Tiered Medallion Setting - Upgrade (DNT)"] = {
417175,
417176,
417177,
417178,
417179,
},
["Mehr Wind"] = {
417180,
417181,
},
["Vorbei"] = {
417182,
},
["Einen Stapel entfernen"] = {
417183,
1257919,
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
["Priester, Basis"] = {
417191,
},
["Wind beenden"] = {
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
["Kasten der manipulierten Realität"] = {
417205,
},
["Kasten der instabilen Realität"] = {
417207,
},
["Kasten der kollabierten Realität"] = {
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
["Base Spawn Enemy Death"] = {
417221,
},
["Despawn and Scene Cleanup [DNT]"] = {
417222,
},
["[DNT] Shadows Curse Visual"] = {
417232,
},
["Den Lauf der Ereignisse beobachten"] = {
417235,
},
["Fisch von Grrl'dan"] = {
417237,
417241,
417242,
},
["Spawn Scourge Item [DNT]"] = {
417238,
417239,
},
["Glyphe 'Lord Schattenfluchs Seelenstein' erschaffen"] = {
417240,
},
["Killed Death Knight You [DNT]"] = {
417244,
},
["Grollhufvorfahr"] = {
417245,
},
["Grillen und Chillen"] = {
417246,
},
["Ein fischiger Handel"] = {
417250,
},
["Frucht beschwören"] = {
417253,
417287,
417289,
417291,
422215,
422216,
},
["Verirrter Schleim"] = {
417254,
417255,
417256,
417257,
417258,
417259,
},
["Wiedervereinigt!"] = {
417260,
},
["[DNT] Clearing the Skies Credit"] = {
417261,
},
["Eternus treffen"] = {
417268,
},
["[DNT] Dowsing - Academy Tutorial"] = {
417270,
},
["[DNT] Spellvis for Nirobin's Specs"] = {
417271,
},
["Rolle der flüssigen Gestalt"] = {
417273,
417277,
},
["Phylakterium des Zeloten"] = {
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
["[DNT] Kill Credit: Travard Eternus Chromie"] = {
417295,
},
["Die Geschichte beobachten... erneut"] = {
417296,
},
["[DNT] Flower Wave"] = {
417298,
417588,
},
["Val'kyr rufen"] = {
417303,
417329,
417333,
},
["[DNT] Dowsing - Tutorial - Zenata Specs Scene"] = {
417306,
},
["Zeit pausieren"] = {
417309,
419298,
},
["Nasser Wirbel"] = {
417313,
417314,
},
["[DNT] Revive Ping"] = {
417317,
},
["Academy Tutorial Scene Complete [DNT]"] = {
417318,
},
["Ruhm der Allianz"] = {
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
["Wassereimer-Bereinigung"] = {
417331,
},
["[DNT] Damage Phylactery"] = {
417334,
},
["[DNT] Phylactery Destroyed"] = {
417340,
},
["Erbebende Erde 2"] = {
417344,
},
["Waking Dream Visual"] = {
417351,
},
["Temporalschleife"] = {
417352,
},
["Abgetrennter Geist"] = {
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
["Gerangel"] = {
417358,
},
["Unvergleichlich"] = {
417360,
},
["Abgetrennter Geist flieht"] = {
417364,
417366,
},
["Cliffside - Major Find - Clear All + Despawn [DNT]"] = {
417369,
},
["Schamane, Basis"] = {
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
["Textaufforderung"] = {
417380,
},
["Druide, Basis"] = {
417382,
},
["Paladin, Basis"] = {
417383,
},
["Schattenhafter Wurf"] = {
417386,
417496,
},
["Ermächtigte Anstecknadel der Argentumdämmerung"] = {
417391,
},
["Luftbreitseite"] = {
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
["Aura 'Stürmischer Wutanfall' aktivieren"] = {
417405,
},
["Giving Farewell [DNT]"] = {
417408,
},
["Temporale Narbe"] = {
417412,
417413,
417414,
},
["Schreckloc"] = {
417417,
417418,
},
["Schleimpfütze aus Azmerloth"] = {
417420,
417421,
},
["[DNT] Dream Teleport"] = {
417422,
421619,
},
["Evolutionärer Brunnen"] = {
417423,
},
["[DNT] Peace Phase"] = {
417424,
421497,
},
["Läuterungsschmiede"] = {
417426,
417427,
},
["Fyr'alaths Biss"] = {
417431,
417445,
417446,
421506,
},
["Große Teufelswurzranke ziehen"] = {
417435,
},
["Dornige Überraschung"] = {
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
["Fyr'alaths Mal"] = {
417443,
417457,
417630,
},
["Beschleunigende Sanduhr"] = {
417449,
417452,
417456,
417458,
},
["Traumreißen"] = {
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
["Slyvi"] = {
417464,
},
["Indicator [DNT]"] = {
417465,
},
["Indicator Visible [DNT]"] = {
417466,
},
["Loszkeleths Unterstützung"] = {
417469,
},
["Versetzungsbarriere"] = {
417474,
417475,
},
["Chronosequenz versetzen"] = {
417481,
},
["Eisige Ermächtigung"] = {
417487,
417488,
},
["Wintersegen"] = {
417489,
},
["Benebelnder Aufprall"] = {
417490,
},
["Kryopathie"] = {
417491,
417492,
},
["Eiskälteeinbruch"] = {
417493,
},
["[DNT]Searing Slam Lockout Aura"] = {
417494,
},
["Schlammbesudelung"] = {
417497,
},
["Entzündeter Schlamm"] = {
417498,
},
["Erde untersuchen"] = {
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
["Zu Staub"] = {
417507,
1271098,
},
["Gigantische Traumsaat"] = {
417508,
417526,
417550,
417867,
425848,
},
["Skardyn"] = {
417509,
},
["Ritual des Leerenschlundteufelsjägers"] = {
417510,
},
["To Dust (DNT)"] = {
417515,
},
["Checkpoint 5 Signpost [DNT]"] = {
417519,
},
["Visionen von N'Zoth"] = {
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
["Grimoire des xorothianischen Teufelsjägers"] = {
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
["Schachzug des Zeitdiebs"] = {
417534,
417545,
},
["Spinne zerquetscht!"] = {
417535,
417536,
},
["Spinne zerquetscht - Abbrechen"] = {
417538,
},
["[DNT] Ground Check"] = {
417541,
},
["(DNT) Aqir Egg Breaking"] = {
417542,
},
["Grimoire des antorischen Teufelsjägers"] = {
417546,
},
["Grimoire des gierigen Teufelsrachens"] = {
417547,
},
["Protodrache der Reiter von Azeroth"] = {
417548,
},
["[DNT] Flame Beam"] = {
417551,
421127,
},
["Velocidrache der Reiter von Azeroth"] = {
417552,
},
["Wilddrache der Reiter von Azeroth"] = {
417554,
},
["Kriecherdrache der Reiter von Azeroth"] = {
417556,
},
["Kill Credit: Solve the Mystery"] = {
417558,
418438,
},
["Fire on Eye of Ysera [DNT]"] = {
417559,
},
["Reittier auswählen"] = {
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
["Frostige Füße"] = {
417568,
},
["Teufelsgrrbllubbblrrr"] = {
417570,
417573,
417574,
},
["Gründrachenbrut-Kanalisierung bei Feuerangriff"] = {
417572,
},
["Credit Aura [DNT]"] = {
417576,
},
["Kill Credit: Larodar (Aura) [DNT]"] = {
417580,
},
["Verbrennende Präsenz"] = {
417583,
417585,
1283546,
1283547,
},
["10.1.5 Secrets - Day 1 - Tutorial - Create Mystery Box"] = {
417584,
},
["Rutsch, platsch und zack"] = {
417586,
},
["Qualmendes Banner der Aspekte"] = {
417591,
},
["Minutenglas"] = {
417592,
},
["Schleier der Zeitversetzung"] = {
417593,
419566,
},
["Drakonidengreifhaken"] = {
417594,
417597,
},
["Unerträgliche Explosion"] = {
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
["Überzeugt Primalisten..."] = {
417607,
},
["Kelch zurückgebracht"] = {
417608,
},
["Bs-s-s-sei du selbst!"] = {
417609,
},
["[DNT] FX Test Spell"] = {
417613,
},
["Ein-Minuten-Glas"] = {
417618,
},
["Blurrgggllbblubb-Sauger"] = {
417619,
},
["Eindringender Bewuchs"] = {
417622,
},
["Jagd auf die Allianz"] = {
417635,
},
["Jagd auf die Horde"] = {
417636,
},
["Quantenkopfstück"] = {
417639,
},
["Kleine Traumsaat"] = {
417642,
417643,
417644,
417886,
425872,
},
["Pralle Traumsaat"] = {
417645,
417646,
417647,
417885,
425871,
},
["Feurige Naturgewalt"] = {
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
["Flammender Treant"] = {
417666,
},
["Verkohlter Treant"] = {
417667,
1288354,
},
["Wiederhergestellter Treant"] = {
417668,
},
["Massives Tentakel"] = {
417671,
417673,
417674,
},
["Menü Episch A"] = {
417672,
},
["Brachialer Bling"] = {
417675,
},
["Party-\"M.O.D.U.S.\""] = {
417677,
},
["Organischer Diskombobulator"] = {
417678,
},
["[DNT] Send Start Event"] = {
417679,
1263630,
},
["[DNT] Transform Cards"] = {
417681,
},
["Aberrus betreten"] = {
417682,
},
["Elektrobeschleunigter Schmerzverteiler"] = {
417689,
},
["[DNT] Hearthstone Card Pile"] = {
417690,
},
["Aberrus verlassen"] = {
417693,
},
["Omans Beschwörungsteleport"] = {
417695,
417696,
},
["Garten der Verderbnis"] = {
417697,
417698,
417704,
417717,
418251,
418252,
418253,
418254,
},
["Ihr wisst nicht, wer Euch wartet"] = {
417701,
417721,
},
["Donnerrückgratnest"] = {
417705,
},
["[DNT]DOES NOT WORK Closing Portal"] = {
417707,
},
["Grant Kill Credit"] = {
417708,
},
["Ein bedachter und herzlicher Handel"] = {
417709,
},
["Macht kanalisieren"] = {
417711,
429116,
},
["Anwachsendes Licht und hereinbrechende Nacht"] = {
417712,
},
["Anwachsendes Licht und hereinbrechende Nacht - Tag"] = {
417714,
},
["Anwachsendes Licht und hereinbrechende Nacht - Nacht"] = {
417715,
},
["Mount, Flying - Proto-Dragon, fire [DNT]"] = {
417720,
},
["Kristallokularlinsen"] = {
417722,
},
["Technoseherbalken"] = {
417728,
},
["Automatische Anpassung läuft..."] = {
417729,
},
["Bernpistole 2000, zum Patent angemeldet"] = {
417732,
},
["Gigantische Traumsaat beisteuern"] = {
417734,
},
["Myzelraster"] = {
417735,
},
["Kümmert Euch um Eure Knie"] = {
417738,
},
["Rechnung beglichen"] = {
417739,
},
["Smaragdgrüne Tautropfen beisteuern"] = {
417746,
422824,
},
["Vergeltung der Lichtschmiede"] = {
417747,
},
["Fegender Wind"] = {
417748,
},
["Hyper-Giga-Zappinator"] = {
417752,
417754,
417757,
},
["Verstecken A"] = {
417756,
},
["Entfleischifizierer 3000"] = {
417763,
417765,
417767,
417770,
},
["Ermächtigter Schreckensbiss"] = {
417764,
},
["[DNT]Vapor Lord Power Bar Color"] = {
417766,
},
["Brille entfernen"] = {
417768,
417844,
},
["[DNT]Dreadstalker Power Bar"] = {
417769,
},
["Ermächtigte Teufelswache beschwören"] = {
417774,
},
["Das Ganze zusammenfügen"] = {
417775,
},
["Zeitretter"] = {
417776,
417842,
418093,
418176,
419928,
420114,
},
["Strandbasis"] = {
417779,
},
["Strahlenexplosion"] = {
417780,
},
["Sehr großer Magnet"] = {
417781,
417813,
},
["Hämmernde Furchtdefinition"] = {
417782,
},
["[DNT]Druid Portal Kill Credit"] = {
417783,
},
["GOTO Schmerz"] = {
417784,
},
["Erde pingen – Klein"] = {
417787,
},
["Erde pingen – Groß"] = {
417788,
},
["Agonie ernten"] = {
417791,
417794,
417797,
417798,
},
["Dunkelheit..."] = {
417796,
},
["Unter 20% Gesundheit"] = {
417801,
},
["NAK Test Spell 6 [DNT]"] = {
417804,
},
["Geist der Zusammenarbeit"] = {
417805,
},
["Gegabelte Entladung"] = {
417808,
},
["Traumverschiebung"] = {
417809,
},
["Verstecken B"] = {
417810,
},
["Verstecken C"] = {
417811,
},
["Temporaltrickserin"] = {
417814,
},
["Eine vorhersehbare Freundschaft"] = {
417815,
},
["Item Push - Sundered Shackles Key [DNT]"] = {
417817,
},
["Verstecken A abbrechen"] = {
417818,
},
["Verstecken B abbrechen"] = {
417819,
},
["Verstecken C abbrechen"] = {
417820,
},
["Verstecken D"] = {
417821,
},
["Verstecken E"] = {
417822,
},
["Verstecken F"] = {
417823,
},
["Verstecken G"] = {
417824,
},
["Verstecken H"] = {
417825,
},
["Verstecken I"] = {
417826,
},
["Verstecken J"] = {
417827,
},
["Verstecken D abbrechen"] = {
417828,
},
["Verstecken E abbrechen"] = {
417829,
},
["Verstecken F abbrechen"] = {
417830,
},
["Verstecken G abbrechen"] = {
417831,
},
["Verstecken H abbrechen"] = {
417832,
},
["Verstecken I abbrechen"] = {
417833,
},
["Zurückspulen gestört"] = {
417834,
},
["Verstecken J abbrechen"] = {
417835,
},
["Furorions Gefolge"] = {
417837,
417841,
},
["Strandanker"] = {
417839,
},
["Pollenbedeckt"] = {
417846,
},
["Pollen übertragen"] = {
417847,
},
["Ehrfurcht"] = {
417855,
},
["Tiefer Traum"] = {
417861,
},
["Aiding the Accord - Time Rifts - Quest Complete [DNT]"] = {
417862,
},
["Kiste aktiv"] = {
417863,
},
["(DNT) Darkness"] = {
417864,
},
["Spontane Überwucherung"] = {
417872,
417873,
417881,
},
["Aufräumen A"] = {
417874,
},
["Rinne"] = {
417876,
417895,
459316,
},
["Time Bubble Visual [DNT]"] = {
417878,
},
["Dämonische Wichtel"] = {
417884,
},
["Algarischer Sturmreiter"] = {
417888,
},
["Eitrige Klaue"] = {
417899,
},
["Zwei-Minuten-Glas"] = {
417902,
},
["Fünf-Minuten-Glas"] = {
417903,
},
["Gunst von Tyrs Wache"] = {
417904,
},
["Zehn-Minuten-Glas"] = {
417906,
},
["Dreißig-Minuten-Glas"] = {
417909,
},
["Sechzig-Minuten-Glas"] = {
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
["Traumsaat aktiv"] = {
417921,
},
["(DNT) Light"] = {
417923,
},
["Ordnungserfüllter Schlag"] = {
417926,
417932,
417933,
417936,
},
["Aufräumen B"] = {
417935,
},
["Blutroter Tod"] = {
417937,
},
["Zorn der Tapferkeit"] = {
417938,
418568,
418569,
418570,
418571,
418572,
},
["Widerhallender Tyrstein"] = {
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
["Gladiatorenansturm"] = {
417940,
417941,
},
["Gerithus channel on fire attack [DNT]"] = {
417942,
},
["[DNT] Change Bear Name"] = {
417943,
},
["In der Nähe einer Blume"] = {
417946,
},
["Aufräumen C"] = {
417947,
},
["10.0.7 - promo - WAR Machine - TOY - Dissolve In"] = {
417951,
},
["Brodelnde Flammen"] = {
417953,
},
["Fremdlinge ausmerzen"] = {
417955,
418010,
},
["Green dragon channel, flight fly [DNT]"] = {
417956,
},
["Lavaerfüllt"] = {
417958,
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
417968,
1286293,
},
["Quantenstreitkolben"] = {
417969,
1286292,
},
["Quantenaxt"] = {
417973,
1286291,
},
["Quantengroßschwert"] = {
417974,
1286290,
},
["Quantengroßaxt"] = {
417975,
1286289,
},
["Quantengroßhammer"] = {
417976,
1286288,
},
["Quantenstab"] = {
417978,
1286287,
},
["Quantenstangenwaffe"] = {
417979,
1286277,
},
["Hitze stoppen"] = {
417980,
417981,
422656,
422659,
},
["Quantenbogen"] = {
417982,
1286286,
},
["Quantenarmbrust"] = {
417983,
1286285,
},
["Quantenschusswaffe"] = {
417984,
1286284,
},
["Quantenmesser"] = {
417985,
1286283,
},
["Minor Find - Only Extra Action Area Triggers [DNT]"] = {
417986,
},
["Quantenschlagring"] = {
417987,
1286282,
},
["Quantenkriegsgleven"] = {
417988,
1286281,
},
["Quantenzauberstab"] = {
417989,
1286280,
},
["Quantenfokus"] = {
417990,
1286279,
},
["Quantenschild"] = {
417991,
1286278,
},
["Sanfte Hitze"] = {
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
["Leben verstärken"] = {
418011,
418012,
},
["Begutachtungsbeschaffungen"] = {
418013,
},
["Eine Rückgabe"] = {
418014,
},
["Asche des Zwielichts"] = {
418016,
},
["Picknickleckerei"] = {
418023,
},
["Verderbnis des Aschenbringers"] = {
418024,
},
["Siegel des Verderbten"] = {
418025,
},
["Dornhornjungtier"] = {
418029,
418955,
},
["Schildwachenruf"] = {
418031,
},
["Kill Credit: Grapple Used [DNT]"] = {
418035,
},
["Grrl'dan"] = {
418036,
418939,
},
["Gruselblick"] = {
418038,
418931,
},
["Verdammnissteinchen"] = {
418039,
418950,
},
["Baum beschwören"] = {
418040,
418044,
418048,
424045,
},
["Killbot 9000"] = {
418041,
418905,
},
["Menü Selten A"] = {
418042,
},
["Menü Gewöhnlich A"] = {
418043,
},
["Obsidiankriegswelpe"] = {
418045,
418902,
},
["FÜR DIE HORDE!"] = {
418046,
},
["FÜR DIE ALLIANZ!"] = {
418047,
},
["N'Rubi"] = {
418050,
418904,
},
["Gewöhnlicher Anzieher"] = {
418052,
},
["Epischer Anzieher"] = {
418053,
},
["Seltener Anzieher"] = {
418055,
},
["Menü Selten B"] = {
418064,
},
["Menü Episch B"] = {
418066,
},
["Menü Gewöhnlich B"] = {
418067,
},
["Menü Selten C"] = {
418068,
},
["Abpausbild"] = {
418069,
},
["Menü Episch C"] = {
418070,
},
["Kampfsinne"] = {
418071,
419609,
419611,
419616,
},
["Menü Gewöhnlich C"] = {
418072,
},
["Spiegel der gebrochenen Morgen"] = {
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
["Verzerrte Zeitwege"] = {
418083,
418092,
},
["Paketsprung von Kul Tiras"] = {
418088,
},
["10.1.7 Prologue / 10.2.0 Intro Quest Launch"] = {
418090,
},
["Träume werfen"] = {
418096,
},
["Traumfängerkraft"] = {
418097,
},
["Leichter Tagtraum"] = {
418098,
},
["Zerkleinert"] = {
418099,
},
["Traumsammler"] = {
418100,
},
["Mächtiges Mana"] = {
418101,
},
["Temporales Schlupfloch"] = {
418102,
418103,
418148,
},
["Beitrag"] = {
418104,
418175,
418214,
418215,
418300,
},
["Nathanos Portal [DNT]"] = {
418106,
},
["Tank-Schadensauswahl"] = {
418116,
},
["Schubwährung"] = {
418117,
418118,
},
["Current Target - Reward World Text [DNT]"] = {
418130,
},
["Ruhm der Allianz!"] = {
418137,
418152,
},
["Große Auswahl"] = {
418141,
},
["Die Macht gebührt mir"] = {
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
["Kauterisierendes Anspringen"] = {
418153,
418155,
},
["Sägeblattsturm"] = {
418159,
418160,
418162,
418171,
},
["Eifriger Blizzard"] = {
418161,
418163,
},
["Minor Find Tutorial Energize Area Trigger [DNT]"] = {
418165,
},
["Lebenswoger"] = {
418166,
},
["Lebenswoge"] = {
418167,
418247,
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
["Fanatikerfurcht"] = {
418178,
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
["Eisige Teufelsmagie"] = {
418188,
},
["Teufelsläuterung"] = {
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
["Ewiges Verbrennen"] = {
418200,
},
["Regenblase"] = {
418201,
},
["Versinkt in einen Traum"] = {
418203,
},
["Chronoverschiebung"] = {
418204,
},
["Summon Dream Creature 1 [DNT]"] = {
418205,
},
["Force Cast Summon [DNT]"] = {
418206,
},
["Summon Dream Creature 2 [DNT]"] = {
418207,
},
["Catcher 2 [DNT]"] = {
418219,
418221,
447434,
},
["Seelen zerschmettern"] = {
418222,
418231,
},
["[DNT] Green Channel"] = {
418223,
},
["Combat Ready [DNT]"] = {
418224,
},
["Geißelschlitzen"] = {
418225,
},
["Infektiöses Schlitzen"] = {
418226,
},
["Schutz des Weidenmanns"] = {
418228,
418230,
},
["Bitterer Schwarm"] = {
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
["Teuflisches Spaltbeil"] = {
418257,
},
["We're Walking! [DNT]"] = {
418260,
418349,
},
["Leerenpacken"] = {
418262,
},
["Wartet auf Fichtenkrone"] = {
418270,
},
["Erntestachel"] = {
418271,
418330,
418414,
418415,
419769,
419809,
419811,
419812,
},
["Superblüte"] = {
418272,
430459,
},
["Override Aura DNT"] = {
418273,
466756,
467107,
467116,
},
["Für Qualen markiert"] = {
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
["Zeitschloss zerschmettern"] = {
418276,
},
["Kill Credit: Time Lock DNT"] = {
418279,
},
["Oberanführerschlag"] = {
418280,
},
["[DNT] Create Skip"] = {
418281,
},
["[DNT] Campaign Skip Check"] = {
418282,
},
["Verheißungsvoller Baumwyrm"] = {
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
["Erinnerung an Garrosh Höllschrei"] = {
418306,
},
["Bestellung fertig!"] = {
418317,
442077,
442078,
1219198,
},
["Von der Dunkelheit und wie man sie bringt"] = {
418319,
},
["Chronosalve"] = {
418328,
418331,
418338,
},
["Triumph von Gjalerbron"] = {
418329,
},
["Macht des Königs"] = {
418333,
},
["Ymirons Ruin"] = {
418335,
},
["Chronogeschmiedeter Hammer"] = {
418340,
},
["Menü Episch D"] = {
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
["Traumsprung"] = {
418351,
},
["Menü Episch E"] = {
418352,
},
["Menü Selten D"] = {
418353,
},
["Menü Selten E"] = {
418354,
},
["Menü Gewöhnlich D"] = {
418355,
},
["Menü Gewöhnlich E"] = {
418356,
},
["Gripsi"] = {
418357,
418416,
},
["Kampfvorteil ausnutzen"] = {
418359,
418360,
418361,
},
["Magische Blume"] = {
418397,
422945,
},
["Rain Bubble Spawn [DNT]"] = {
418398,
},
["Beschwört den Regen"] = {
418399,
},
["Summon Rain [DNT]"] = {
418400,
},
["Aufräumen D"] = {
418401,
},
["Segen der Feuerlande"] = {
418402,
418403,
423050,
423052,
},
["Cancel: Rain [DNT]"] = {
418404,
},
["Blasenspritzer"] = {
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
["Tiefgrüne Leitung"] = {
418410,
418523,
418562,
418579,
},
["When Revenge Burns Green - Blocker Aura [DNT]"] = {
418413,
},
["Licht anvisieren"] = {
418419,
},
["[DNT]Calamitous Strike"] = {
418421,
},
["Gibt Notiz"] = {
418422,
419099,
},
["Ermächtigten Wichtel beschwören"] = {
418425,
},
["Ermächtigten Teufelsjäger beschwören"] = {
418426,
},
["Tutorial - Major Find JUST Excavation Area Trigger [DNT]"] = {
418429,
},
["Aufräumen E"] = {
418432,
},
["Tafel herstellen"] = {
418446,
},
["Aufziehhammer"] = {
418448,
},
["Ermächtigter Teufelssturm"] = {
418453,
418455,
1279575,
},
["Gezackter Verrat"] = {
418454,
},
["Begutachten"] = {
418456,
},
["Ermächtigter Schattenbiss"] = {
418467,
},
["Störendes Heulen"] = {
418474,
},
["[DNT] Flame Dryad Aura"] = {
418475,
},
["Traumernährung"] = {
418478,
418482,
418484,
},
["Klumpen fallen lassen"] = {
418479,
},
["Leichter Niesel"] = {
418499,
},
["Bibliotheksfeuer"] = {
418502,
},
["Tutorial - Major Find - Clear All + Despawn [DNT]"] = {
418504,
},
["Assign Kill Credit to Player Target ONLY - Points 0 [DNT]"] = {
418512,
},
["Götzengesichtsziel"] = {
418517,
465853,
},
["[DNT] Start Scene"] = {
418519,
1223954,
1233371,
1281513,
},
["Brandheiße Splitter"] = {
418520,
418522,
},
["Chaossprung"] = {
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
["Eingeweide zerschmettern"] = {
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
["Explosive Rinde"] = {
418534,
418535,
418536,
418537,
418538,
431579,
},
["Schreckenspirscher beschwören"] = {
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
["Der 19. Geburtstag von WoW"] = {
418563,
},
["Saaten der Verderbnis"] = {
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
["Zeit halbieren"] = {
418573,
418577,
},
["Chaosfeuerbrand"] = {
418578,
418582,
},
["Zeit vierteln"] = {
418580,
418581,
},
["Metamorphose - Alex S Text"] = {
418583,
},
["Sandspalten"] = {
418588,
},
["Quantenzügel"] = {
418593,
},
["[DNT] Gnolls Defeated"] = {
418594,
},
["Assign Kill Credit to Player and Group - Points 0 [DNT]"] = {
418596,
},
["Zeitschleim"] = {
418602,
418603,
},
["Hilfreiche Irrwische"] = {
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
["Ruinöses Ende"] = {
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
["Ermächtigte Teufelsrüstung"] = {
418616,
},
["Backup Vindicaar Teleport [DNT]"] = {
418618,
},
["[DNT] Rotpaw Engaged Credit"] = {
418620,
},
["Fanatische Hingabe"] = {
418621,
},
["Mandibelschlaghagel"] = {
418622,
418623,
},
["Aufräumen F"] = {
418626,
},
["Menü Episch F"] = {
418627,
},
["Menü Gewöhnlich F"] = {
418628,
},
["Menü Selten F"] = {
418629,
},
["Traumsprungdonnersprung"] = {
418630,
418631,
418633,
418638,
},
["A beisteuern"] = {
418634,
418646,
418648,
},
["Zauberwirken abbrechen"] = {
418643,
},
["Risskrankheit"] = {
418644,
1250953,
1252698,
1252699,
1252740,
1252908,
},
["Traumsprungzornblüte"] = {
418652,
},
["Wiederhergestellte Dornenbarriere"] = {
418653,
},
["Verkohlte Dornenranken"] = {
418655,
},
["Traumsprungelstern"] = {
418656,
},
["Versengende Dornenranken"] = {
418657,
},
["B beisteuern"] = {
418660,
418661,
418662,
},
["C beisteuern"] = {
418663,
418664,
418665,
},
["D beisteuern"] = {
418666,
418669,
418672,
},
["E beisteuern"] = {
418667,
418670,
418673,
},
["F beisteuern"] = {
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
["Grenzwert"] = {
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
["Zwergenbomber einsetzen"] = {
418684,
419634,
419643,
},
["Traumsprunghelfer"] = {
418694,
418699,
},
["R'owch reiten"] = {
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
["Aufräumen G"] = {
418724,
},
["Combat Phase - Cancel [DNT]"] = {
418725,
432507,
1227661,
},
["Pause Timer [DNT]"] = {
418726,
},
["Menü Gewöhnlich G"] = {
418727,
},
["G beisteuern"] = {
418728,
418734,
418737,
},
["Menü Selten G"] = {
418729,
},
["Menü Episch G"] = {
418730,
},
["Arzaal Guardian [DNT]"] = {
418731,
418732,
426049,
},
["Fragmentierender Strahl"] = {
418733,
418735,
1281789,
},
["Sperre A"] = {
418741,
},
["Sperre B"] = {
418742,
},
["Sperre C"] = {
418743,
},
["Traumsprunglehren"] = {
418744,
},
["Sperre D"] = {
418745,
},
["Sperre E"] = {
418746,
},
["Sperre F"] = {
418747,
},
["Sperre G"] = {
418748,
},
["Sperre H"] = {
418749,
},
["Sperre I"] = {
418750,
},
["Sperre J"] = {
418752,
},
["Mächtiges Schlaflied"] = {
418754,
418756,
418759,
424613,
424682,
424683,
},
["Verwandlungsblocker"] = {
418760,
},
["Traumsprunggrünwandler"] = {
418769,
418770,
418777,
418786,
419077,
},
["[DNT] Summon T0 - Aura"] = {
418771,
},
["Aufräumen H"] = {
418780,
},
["Aufräumen I"] = {
418781,
},
["Aufräumen J"] = {
418782,
},
["Menü Selten H"] = {
418785,
},
["H beisteuern"] = {
418788,
418800,
418801,
},
["Menü Gewöhnlich H"] = {
418789,
},
["Klingenwurf"] = {
418790,
418791,
418792,
},
["Menü Episch H"] = {
418799,
},
["Verteidiger der wahren Zeitlinie"] = {
418806,
},
["Private Conversation and Send Event [DNT]"] = {
418809,
},
["Traumsprungeinzelgänger"] = {
418810,
},
["[DNT] Play Whelp Racing Client Scene"] = {
418811,
},
["Unabhängig"] = {
418813,
418814,
418834,
418838,
},
["Zeitverlorenes Artefakt"] = {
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
["Tragt Pedgis Sonnenbrille"] = {
418826,
},
["Menü Selten I"] = {
418839,
},
["Traumsprungrudeljäger"] = {
418842,
},
["Grant Pedgi's Sunglasses [DNT]"] = {
418845,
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
["Plattenausstattungstasche des Kriegstreibers"] = {
418851,
},
["Plattenausrüstungstasche des Kriegstreibers"] = {
418852,
},
["Plattenrüstungstasche des Kriegstreibers"] = {
418853,
},
["Kriegstreiberpantalons"] = {
418854,
},
["Kettenausstattungstasche des Kriegstreibers"] = {
418855,
},
["Kettenausrüstungstasche des Kriegstreibers"] = {
418856,
},
["Kettenrüstungstasche des Kriegstreibers"] = {
418858,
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
["Lederanzugstasche des Kriegstreibers"] = {
418862,
},
["Lederausstattungstasche des Kriegstreibers"] = {
418863,
},
["Lederausrüstungstasche des Kriegstreibers"] = {
418864,
},
["Lederrüstungstasche des Kriegstreibers"] = {
418865,
},
["Kriegstreiberkopfbedeckung"] = {
418866,
},
["Kriegstreibergroßhelm"] = {
418867,
},
["Stoffausstattungstasche des Kriegstreibers"] = {
418868,
},
["Stoffausrüstungstasche des Kriegstreibers"] = {
418869,
},
["Stoffrüstungstasche des Kriegstreibers"] = {
418870,
},
["Kriegstreiberkettenpanzer"] = {
418871,
},
["Kriegstreiberhelm"] = {
418872,
},
["Menü Episch I"] = {
418873,
},
["Kriegstreiberbrustplatte"] = {
418874,
},
["Wappenrock der siegreichen Geißel"] = {
418875,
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
["Seuchenberührter Stab"] = {
418889,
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
["Ordnungsgeladene Mechklinge"] = {
418901,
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
["Plattenausstattungstasche des Chauvinisten"] = {
418908,
},
["Plattenausrüstungstasche des Chauvinisten"] = {
418909,
},
["Plattenrüstungstasche des Chauvinisten"] = {
418910,
},
["Pantalons des Chauvinisten"] = {
418911,
},
["Kettenanzugstasche des Chauvinisten"] = {
418912,
},
["Kettenausstattungstasche des Chauvinisten"] = {
418913,
},
["Kettenausrüstungstasche des Chauvinisten"] = {
418914,
},
["Kettenrüstungstasche des Chauvinisten"] = {
418915,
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
["Lederausstattungstasche des Chauvinisten"] = {
418919,
},
["Lederausrüstungstasche des Chauvinisten"] = {
418920,
},
["Lederrüstungstasche des Chauvinisten"] = {
418921,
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
["Stoffausstattungstasche des Chauvinisten"] = {
418926,
},
["Stoffausrüstungstasche des Chauvinisten"] = {
418927,
},
["Stoffrüstungstasche des Chauvinisten"] = {
418928,
},
["Helm des Chauvinisten"] = {
418929,
},
["Brustplatte des Chauvinisten"] = {
418930,
},
["Sein fokussierter Blick"] = {
418932,
},
["Höllische Rute"] = {
418933,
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
418952,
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
["Beschwört Giftsprosse"] = {
418960,
},
["Menü Gewöhnlich I"] = {
418963,
},
["Time-Soaked Aura [DNT]"] = {
418964,
},
["Zeitverlorenes Artefakt fallen lassen"] = {
418965,
},
["Gruppenmentalität"] = {
418966,
418970,
},
["[DNT]Cancel All Whelp Daycare Fetch Finale Convos"] = {
418968,
},
["[DNT] Kill Credit - Delay"] = {
418971,
},
["Menü Selten J"] = {
418979,
},
["Menü Episch J"] = {
418982,
},
["Quest - Downbeat Data - Abandon or Complete [DNT]"] = {
418983,
},
["Menü Gewöhnlich J"] = {
418984,
},
["Schnelle Verfolgung"] = {
418986,
},
["Ping Owlbear Cub [DNT]"] = {
418987,
},
["Transform into Adult Owlbear [DNT]"] = {
418989,
},
["Fluch der Weidenmänner"] = {
418990,
},
["[DNT] Q03 - Dummy Aura"] = {
418998,
},
["Sandschild"] = {
418999,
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
["Fel Magic [DNT]"] = {
419049,
},
["Erholsame Sande"] = {
419052,
420532,
},
["Geschmolzenes Toxin"] = {
419054,
419056,
427052,
},
["Lord Schattenfluch Oman Ping"] = {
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
["Dekret der Haupteinheit"] = {
419075,
},
["Traumsprungverteidiger"] = {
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
["Pose abbrechen"] = {
419085,
},
["Temporales Verschlingen"] = {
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
["Gewinner - Pose c"] = {
419098,
},
["Winner - Pose 1h"] = {
419101,
},
["[DNT] Kill Credit: Lord Hel'nurath Slain"] = {
419108,
},
["Engelhaftes Crescendo"] = {
419110,
},
["[DNT] RTC: Cinematic Canceled or Completed"] = {
419111,
},
["[DNT] Kill Credit: Lysander Protected"] = {
419112,
},
["Unterdrückende Falle"] = {
419116,
},
["Play Scene TBB [DNT]"] = {
419120,
},
["Flammenfall"] = {
419123,
440473,
},
["Brew Barrel Cosmetic [DNT]"] = {
419131,
},
["Rolling Barrel Cosmetic [DNT]"] = {
419133,
},
["Kontrahierender Zeitweg"] = {
419136,
},
["[DNT] Kill Credit: Portal Closed"] = {
419137,
},
["[DNT] Exit Boss Instance Aura"] = {
419138,
},
["Glorious Vanguard - Sound Only"] = {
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
["Machtwort: Mrglmrrge"] = {
419150,
},
["Area Trigger Circle Visual [DNT]"] = {
419152,
},
["Höllischer Fanatismus"] = {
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
["Mahnender Schrei"] = {
419157,
},
["Planetarer Absturz"] = {
419158,
419507,
419508,
},
["[DNT] Teleport: To Moonwell"] = {
419159,
},
["Funken der Träume erzeugen"] = {
419168,
429179,
},
["Peinigendes Gift"] = {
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
["Chaotisches Schlitzen"] = {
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
["Seidengewand des namenlosen Kults"] = {
419178,
},
["Tapfere Inspiration"] = {
419179,
},
["[DNT] Quantum Teleport: Location 004"] = {
419180,
},
["Schmelze"] = {
419184,
419185,
419326,
423480,
423482,
431131,
1217954,
1217964,
},
["[DNT] Summon T2 - Aura"] = {
419192,
},
["Play Scene TTT [DNT]"] = {
419193,
},
["Traumsprungirrwische"] = {
419195,
},
["Zeigt es mir"] = {
419197,
},
["Irrwischläufer"] = {
419198,
419222,
},
["Play Scene TPT [DNT]"] = {
419200,
},
["(DNT) Cancel Red Dragon Egg Carrying Aura (MA)"] = {
419208,
},
["Entweihender Atem"] = {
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
["Öffnet die Welpenkrippe"] = {
419215,
},
["[DNT] Fel Corrupted You"] = {
419218,
},
["Seelenstein zerstören"] = {
419219,
419642,
419653,
419656,
419905,
420287,
420322,
420323,
},
["Blutonyxuniform"] = {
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
["Pause beenden!"] = {
419228,
419319,
},
["[DNT] EAB Spot Unpause"] = {
419233,
419318,
},
["Analysemodus"] = {
419234,
423560,
},
["Traumsprungwildwuchs"] = {
419236,
},
["Throw Forge Ember [DNT]"] = {
419238,
},
["Träumende Winde"] = {
419239,
},
["Teufelsdresche"] = {
419241,
},
["Archive von Azeroth"] = {
419242,
},
["Ironus Reforges [DNT]"] = {
419243,
},
["Fish Guardian [DNT]"] = {
419245,
},
["Mutiger Karpfen"] = {
419246,
},
["Arkana des Hochgelehrten"] = {
419249,
},
["Sword Visual [DNT]"] = {
419250,
},
["Holding Tongs [DNT]"] = {
419251,
},
["Mutige Blase"] = {
419253,
419272,
419947,
419948,
419950,
419951,
420589,
},
["Yseras Schutz"] = {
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
["Wunde des Kriegshäuptlings"] = {
419261,
419262,
},
["Entsetzliche Nova"] = {
419263,
},
["Löwenlicht"] = {
419267,
419268,
},
["Rewinding Time [DNT]"] = {
419269,
},
["[DNT] Screen Effect: Blackout"] = {
419270,
},
["Chronostasis"] = {
419271,
},
["Solarfeuerbrand"] = {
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
["Chaotischer Ausbruch"] = {
419289,
419292,
419370,
},
["Zeitschlag"] = {
419290,
419737,
420144,
},
["[DNT] Suzannah Confronts Cultist"] = {
419291,
},
["Plant Seeds [DNT]"] = {
419293,
},
["Feuerbohrer aktiv"] = {
419295,
419296,
},
["Ultimative Bußfertigkeit"] = {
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
["[DNT] Soulstone One Cooldown"] = {
419641,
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
["Liste erhalten"] = {
419325,
},
["Ewiges Schisma"] = {
419327,
419328,
},
["Brennendes Ausatmen"] = {
419329,
},
["Bollwerk der Unordnung"] = {
419337,
419338,
},
["Leuchtendes Schisma"] = {
419339,
},
["Blutschrei, Macht des Kriegshäuptlings"] = {
419341,
},
["Schreckensgefährt der Vornacht"] = {
419345,
},
["Bronzeausatmung"] = {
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
["Brüchiger Teufelsstein"] = {
419355,
},
["Höllisches Zerschmettern"] = {
419356,
419509,
1295452,
1295453,
1295454,
1295455,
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
["Amulett des Traumpflegers"] = {
419368,
420740,
420750,
420751,
420754,
},
["[DNT]Make Portal Give Credit"] = {
419369,
},
["Drachenreitenziel"] = {
419371,
1235384,
},
["Ping Treant [DNT]"] = {
419372,
},
["[DNT] Ping!: Gotcha Back"] = {
419375,
},
["Ersatzbrille"] = {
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
["Luftüberlegenheit"] = {
419385,
470937,
},
["[DNT] Aerial Supremacy Credit"] = {
419387,
},
["[DNT] Sky Battle Time"] = {
419389,
432310,
},
["Höllischer Versenger"] = {
419390,
},
["Green Dragon Breath at Treant [DNT]"] = {
419392,
},
["Cast Grow at Treant [DNT]"] = {
419395,
},
["Verstecken K"] = {
419397,
},
["Verstecken L"] = {
419398,
},
["Verstecken M"] = {
419399,
},
["Verstecken N"] = {
419400,
},
["Verstecken O"] = {
419401,
},
["Verstecken P"] = {
419402,
},
["Verstecken Q"] = {
419403,
},
["Verstecken R"] = {
419404,
},
["Verstecken S"] = {
419406,
},
["Verstecken T"] = {
419407,
},
["Verstecken K abbrechen"] = {
419408,
},
["Die Hitze der Schlacht"] = {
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
["Ewiges Reich"] = {
419421,
419423,
},
["Plant Seeds - Firehawk Intercept [DNT]"] = {
419426,
},
["Feuriger Gegenschlag"] = {
419429,
419437,
420337,
420420,
},
["[DNT]Lethka Leaves"] = {
419431,
},
["Magmaquell"] = {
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
["Bronzestrahlen"] = {
419447,
},
["Ewiges Strahlen"] = {
419448,
421057,
},
["Fackelröstung"] = {
419452,
},
["Odyn konfrontieren"] = {
419454,
419887,
},
["Trigger Spell and Cancel Auras, conditioned [DNT]"] = {
419456,
424358,
},
["Fleischnekrose"] = {
419457,
419462,
419465,
419468,
419469,
419470,
419472,
428596,
},
["Traumsprungvereinigung"] = {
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
["Dämonischer Gegenschlag"] = {
419473,
},
["Ping Fyrakk [DNT]"] = {
419474,
},
["Quantenplattenkopfstück"] = {
419476,
},
["Quantenpanzerkopfstück"] = {
419477,
},
["Quantenlederkopfstück"] = {
419478,
},
["Quantenstoffkopfstück"] = {
419479,
},
["Quantenplattenschulterstücke"] = {
419480,
},
["Quantenpanzerschulterstücke"] = {
419481,
},
["Quantenlederschulterstücke"] = {
419482,
},
["Quantenstoffschulterstücke"] = {
419483,
},
["Dragon Breath at Gardener [DNT]"] = {
419484,
},
["Bollwerk der Natur"] = {
419485,
420906,
420926,
420953,
432326,
},
["Quantenplattenhandschuhe"] = {
419486,
},
["Quantenpanzerhandschuhe"] = {
419487,
},
["Quantenlederhandschuhe"] = {
419488,
},
["Quantenstoffhandschuhe"] = {
419489,
},
["Quantenplattenbrustharnisch"] = {
419490,
},
["Quantenpanzerbrustharnisch"] = {
419491,
},
["Quantenlederbrustharnisch"] = {
419492,
},
["Quantenstoffbrustharnisch"] = {
419493,
},
["Quantenplattenbeinkleid"] = {
419494,
},
["[DNT] Play Scene 02"] = {
419495,
},
["Quantenpanzerbeinkleid"] = {
419496,
},
["[DNT] Play Scene 03"] = {
419497,
},
["Quantenlederbeinkleid"] = {
419498,
},
["Quantenstoffbeinkleid"] = {
419499,
},
["Ping Gardener - Firehawk Version [DNT]"] = {
419501,
},
["Höllisches Versengen"] = {
419510,
},
["Temporalverbindung"] = {
419511,
419512,
},
["Chronoeruption"] = {
419516,
419517,
},
["SL-Einführung"] = {
419518,
},
["DF-Einführung"] = {
419519,
},
["[DNT] Done"] = {
419522,
444463,
444992,
457884,
},
["Freilaufende Zeit"] = {
419523,
419524,
419526,
419527,
},
["Reinigendes Gewirr"] = {
419528,
419537,
419538,
419559,
419561,
},
["Traumsprungdornenmantel"] = {
419530,
419535,
419563,
},
["[DNT]Vyranoth Breadcrumb Exit"] = {
419531,
},
["Geschmack der Teewigkeit"] = {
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
["Geschmolzener Panzer"] = {
419546,
},
["Mellys Metronograf +++"] = {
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
["Kätzchen!"] = {
419560,
419562,
},
["Smithing Aura [DNT]"] = {
419564,
1214770,
},
["Anzeige hinzufügen"] = {
419568,
419592,
427149,
},
["Bartender Blob visual aura [DNT]"] = {
419570,
},
["Feldflasche"] = {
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
["Magmasoldat"] = {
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
["Untätige Belebung"] = {
419599,
},
["Öffnet Portal"] = {
419600,
},
["Vulkan beschwören"] = {
419601,
},
["Stulpen des Berserkers"] = {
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
["Schattenflammenschild"] = {
419626,
},
["[DNT] Show Energy UI"] = {
419628,
},
["Sprengmeisterfokus"] = {
419633,
419640,
},
["[DNT] Fire + Smoke Ground Pattern - Cosmetic Channel"] = {
419635,
},
["[DNT]Ping Suzska Return to Buri"] = {
419644,
},
["[DNT]Remove Peace Phase Aura"] = {
419645,
},
["Leerenstrahlkanalisierung"] = {
419646,
},
["Kill Credit - Small [DNT]"] = {
419650,
433414,
},
["Kill Credit - Big [DNT]"] = {
419651,
},
["Das alte Scharlachrote Kloster"] = {
419654,
},
["[DNT] Soulstone Three  Cooldown"] = {
419655,
},
["Der Scharlachrote Schlüssel"] = {
419657,
},
["Funkenunwetter"] = {
419663,
419665,
419668,
419669,
419709,
},
["90er-Deckung"] = {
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
["Fantastische Mannequins"] = {
419682,
419683,
},
["Flammennährung"] = {
419684,
419688,
419693,
},
["Schockwellenbombe"] = {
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
["Ausrüstung"] = {
419696,
419717,
},
["Vyanothtransformation"] = {
419703,
419705,
},
["Vyranothverwandlung"] = {
419712,
419713,
},
["Blongobombe beschwören"] = {
419714,
419721,
},
["Überlegene Position"] = {
419715,
465420,
1256574,
},
["Ensemble: Ergänzendes Gewand des Champions der Verlassenen"] = {
419716,
},
["Scene Cleanup [DNT]"] = {
419718,
},
["Unpause and Cleanup [DNT]"] = {
419719,
},
["Zeitteleport zur Nachtfestung"] = {
419720,
},
["Rauchringe"] = {
419723,
},
["Verlasst das Nachtfestung-Szenario"] = {
419725,
},
["BlongoBUMM!"] = {
419726,
},
["Default Stance"] = {
419729,
},
["Gefiederliches Spiel"] = {
419730,
1257208,
1257777,
},
["Schließt das Nachtfestung-Szenario ab"] = {
419733,
},
["Tapferes Band"] = {
419734,
},
["Sonnling"] = {
419736,
1256746,
},
["Amulett der San'layn"] = {
419738,
},
["Theurgensiegel"] = {
419739,
},
["Dampfelementare beschwören"] = {
419740,
},
["Mythische Banane"] = {
419741,
419831,
},
["Dampfwolke"] = {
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
["Beeilt Euch"] = {
419748,
},
["Dimensionale Anomalie"] = {
419751,
419993,
419994,
419998,
419999,
420192,
},
["Eingestimmte Munition"] = {
419755,
},
["Pingt Nuo"] = {
419757,
},
["Schulterstücke"] = {
419762,
419764,
419766,
419767,
420063,
420064,
420065,
420066,
},
["Schalenbarriere"] = {
419763,
},
["[DNT] Soulstone Focus Cosmetic"] = {
419765,
},
["Tentakelspektakel"] = {
419768,
419772,
419777,
1257187,
1257188,
1257189,
1257215,
1257232,
},
["Klein-Frostschwinge"] = {
419773,
},
["[DNT] Slime Glob Looted Event"] = {
419776,
},
["Brust"] = {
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
["Rote Kugeln"] = {
419787,
419788,
},
["Sturmböenwirbelwind"] = {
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
["Passformprüfung!"] = {
419806,
420177,
},
["Modekatastrophe"] = {
419807,
},
["[DNT]Big Banana Missile Target Stalker"] = {
419808,
},
["[DNT] On Looted Send Event"] = {
419813,
419816,
},
["Ensemble: Ornat des ewigen Akolythen"] = {
419820,
421485,
421486,
421487,
},
["Entzündetes Lagerfeuer"] = {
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
["Verderbende Flamme"] = {
419836,
426733,
427429,
},
["[DNT] Give 1 Stack"] = {
419837,
},
["[DNT] Give 15 Stacks"] = {
419838,
},
["Bronzekugeln"] = {
419848,
419850,
},
["Energieerfüllter Schuss: Basis"] = {
419853,
},
["[DNT] Moon Pool"] = {
419854,
},
["Getränk schlürfen"] = {
419855,
},
["Teleportbombe"] = {
419856,
419857,
419862,
419864,
},
["Energieerfüllter Schuss: Rot"] = {
419858,
},
["Energieerfüllter Schuss: Schwarz"] = {
419859,
},
["Schaufel reparieren"] = {
419860,
419869,
},
["Seismisches Beben"] = {
419868,
419873,
419888,
419897,
},
["Blitzspurt"] = {
419870,
419871,
461590,
},
["Urteil des Kreuzfahrers"] = {
419876,
},
["Bronzeechoaura"] = {
419878,
},
["Energieerfüllter Schuss"] = {
419883,
},
["[DNT] Smoldering Bulb Visual"] = {
419884,
},
["Ausrüstungsschmelzbombe"] = {
419885,
419901,
419912,
419913,
419917,
},
["[DNT] Extingiushed Bulb Visual"] = {
419886,
},
["Bananenschalen"] = {
419893,
419896,
419898,
},
["Bananenschale"] = {
419899,
},
["[DNT] Update Interactions - Bulb"] = {
419904,
},
["Zurückkehrender Spielercharakter"] = {
419907,
},
["Drehen!"] = {
419908,
419927,
},
["[DNT] Summon Rocks"] = {
419909,
419910,
419915,
},
["Brockenfragment tragen"] = {
419914,
},
["Zurückkehrender Spielercharakter (Kurzzeitig)"] = {
419916,
},
["Brockenfragment werfen"] = {
419918,
},
["Traumsprungermächtigung"] = {
419919,
419921,
},
["Der Sturm"] = {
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
["Aktion unterbrechen"] = {
419925,
},
["[DNT] Time Rift Body Catcher Perimeter Area Trigger Visual"] = {
419932,
},
["[DNT] Chronoforged Hammer Ironus"] = {
419933,
},
["Auf nach Tyrhold"] = {
419937,
},
["[DNT] Despawn Boulders"] = {
419939,
},
["Quak!"] = {
419940,
420409,
424323,
1257209,
1302099,
},
["Schwingenschlitzen"] = {
419952,
},
["Folianten überfliegen"] = {
419955,
},
["Buch sortieren"] = {
419958,
419961,
419963,
419968,
},
["Hydrokanone"] = {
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
["Energieerfüllter Schuss: Bronze"] = {
419966,
},
["Folianten platzieren"] = {
419967,
},
["Pumpe in Aktion"] = {
419977,
},
["Versorgungsabwurf"] = {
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
["Diskobombe"] = {
419992,
419995,
419996,
1256658,
1256660,
1256661,
},
["Glibberigkeit"] = {
420001,
},
["Abtrünniger Plünderer"] = {
420008,
},
["Verderbende Funken"] = {
420009,
420136,
},
["Kill Credit for Optional Item Use [DNT] - UNUSED"] = {
420014,
},
["Trinkkrug"] = {
420017,
420018,
1256656,
1256657,
1281320,
},
["[DNT] Time Rifts Complete Cooldown Aura"] = {
420021,
},
["Vierfachrakete"] = {
420022,
420023,
420024,
420025,
1256651,
1256652,
1256653,
1256654,
},
["Ich habe einen Eimer"] = {
420026,
},
["[DNT] Begin Scenario"] = {
420031,
},
["Bananenschlag"] = {
420033,
},
["Junges verschlingen"] = {
420035,
420060,
},
["Fyr'alath ausrüsten"] = {
420036,
},
["Sylvanschredder"] = {
420038,
},
["Zorn des Quaken"] = {
420039,
420093,
420109,
420112,
1257207,
1257212,
1257334,
1257335,
},
["Düfte der Sporen"] = {
420046,
},
["Füllt den Eimer"] = {
420048,
},
["Salbe des Cenarius"] = {
420050,
},
["Echoschuss"] = {
420055,
},
["Schwindender Verstand"] = {
420059,
},
["Verlorene geistige Gesundheit"] = {
420067,
},
["Checkpoint 1 Aura [DNT]"] = {
420076,
},
["Medaille der Eroberung"] = {
420078,
432160,
455075,
471864,
471865,
1263647,
1317434,
},
["Blutgesättigt"] = {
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
["Flackerblüte"] = {
420085,
},
["Animation ersetzen"] = {
420089,
},
["Azurblauer Weltenkühler"] = {
420097,
},
["Zeitverlorenes Ich finden"] = {
420098,
},
["Halbgeformter Traum"] = {
420105,
},
["Flüsternde Beherrschung"] = {
420110,
},
["Kleidung werfen!"] = {
420116,
420172,
420173,
420174,
},
["Wissen verbreiten"] = {
420118,
420325,
420327,
},
["Neu-Glupps"] = {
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
["Mittagessen packen"] = {
420132,
},
["Gießt die Pflanze"] = {
420134,
420151,
420153,
},
["Mittagessen liefern"] = {
420135,
420140,
435801,
},
["Nur ein Stein"] = {
420137,
},
["Liefert das Mittagessen!"] = {
420139,
420272,
},
["Archäologisch signifikanter Stein"] = {
420143,
},
["Dorneneruption"] = {
420147,
420148,
420154,
1256772,
1256773,
1256775,
},
["Brillante Mode"] = {
420150,
},
["Fragmente gesammelt"] = {
420155,
},
["DNT]Remove Override Spel Aura Barrier"] = {
420156,
},
["Pirscher verwandeln"] = {
420160,
},
["[DNT]Vapor Lord Power Bar"] = {
420161,
},
["Flutklinge"] = {
420162,
},
["Wogende Welle"] = {
420163,
420165,
420270,
},
["Gulp aufladen"] = {
420166,
},
["Throw Rock [DNT]"] = {
420168,
},
["Wütender Schneesturm"] = {
420169,
},
["Gluppsala"] = {
420176,
1256193,
},
["[DNT] Finns Pistole"] = {
420178,
},
["Instabile Erfindung"] = {
420185,
420186,
420191,
},
["Parasitoid"] = {
420188,
420190,
},
["Ausbrechende Anomalie"] = {
420189,
},
["Feindselig"] = {
420193,
},
["[DNT] Hallowed Darkness Cosmetic"] = {
420194,
},
["[DNT] Interaktionen aktualisieren"] = {
420198,
420208,
420209,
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
["Parasitoidentstehung"] = {
420201,
},
["Anomale Berührung"] = {
420202,
},
["Countdown beschwören"] = {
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
["[DNT] Ungeborene beschwören"] = {
420227,
},
["[DNT] Fleisch beschwören"] = {
420228,
},
["Zurückweichendes Dunkel"] = {
420229,
},
["Sternfragmente"] = {
420241,
422503,
424945,
1240204,
},
["Schattenflammeneruption"] = {
420242,
420244,
420245,
429866,
},
["Kerze"] = {
420243,
420246,
420408,
426082,
426824,
428620,
428626,
431086,
431090,
431094,
431096,
431097,
431098,
431108,
431110,
431219,
431221,
431223,
431225,
431227,
431229,
431231,
431233,
},
["Kerzenschein"] = {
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
["Ernte der Schreie"] = {
420251,
},
["Mittagessen"] = {
420255,
},
["Mittagessen abgeschlossen"] = {
420261,
},
["Leere Schüsseln"] = {
420264,
},
["Throw Food [DNT]"] = {
420265,
420278,
},
["Unnatürliches Schlüpfen"] = {
420267,
420279,
420336,
420569,
},
["Leere Schüsseln abgeben"] = {
420268,
424547,
},
["Wiederhergestellter Tyr"] = {
420269,
},
["[TAC]"] = {
420271,
},
["[DNT] Cancel Auras/Summons"] = {
420273,
},
["Schamanenpassiv"] = {
420276,
},
["[DNT] Bee Haw"] = {
420280,
420909,
},
["Birkenranken reiten"] = {
420288,
420294,
},
["Statisches Schlitzen"] = {
420289,
},
["Schneidende Böen"] = {
420292,
420293,
},
["[DNT] Otter Familiar - Split Up"] = {
420302,
420303,
420304,
},
["Glutstoß"] = {
420306,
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
["Dünger verteilen"] = {
420324,
420328,
},
["Tropfende Glut"] = {
420326,
420331,
420332,
420339,
},
["[DNT] Plant Jokes - Set 1 - Random"] = {
420333,
},
["Regelmäßiger Gegner-Respawn"] = {
420338,
},
["[DNT] Tossing pineshrew"] = {
420341,
},
["Spiegel der Demut"] = {
420343,
},
["[DNT] Summon Pineshrew"] = {
420344,
},
["[DNT] Kill Credit Impact"] = {
420345,
},
["Der Geist des Bronzebart"] = {
420349,
},
["[DNT] Kill Cultist"] = {
420354,
},
["Brennende Schieferschwinge"] = {
420356,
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
["[DNT] Summon Daughter"] = {
420364,
420523,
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
["Korrosive Rückgewinnung"] = {
420374,
420376,
421361,
},
["Blackened Bulb Visual"] = {
420375,
},
["Eichelsalve"] = {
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
["Eisball"] = {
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
["[EZF]"] = {
420402,
},
["Konzentriertes Verrotten"] = {
420403,
},
["Max A Fx Test Raging Inferno Area Trigger No Decal"] = {
420404,
},
["Sengschweifsturz"] = {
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
["Irdener Ruhestein des Tiefenbewohners"] = {
420418,
},
["Wolkenschlitzen"] = {
420419,
},
["Max A Shader Test Spell - Shader"] = {
420427,
},
["Schemen manifestieren"] = {
420428,
420430,
420478,
420480,
420485,
420487,
},
["Birkenborsten"] = {
420441,
426403,
},
["Gletscherhagel"] = {
420442,
420444,
},
["[DNT] 10.2.0 Mount Unlock - Stage 1 -> Stage 2 Tracking Quest Timer (SMART)"] = {
420447,
},
["Verderbender Boden"] = {
420457,
},
["Fallender Eiszapfen"] = {
420468,
},
["Dornenschmettern"] = {
420475,
420827,
422347,
422367,
422369,
},
["Unaussprechlicher Fluch"] = {
420488,
},
["Wühlender Riss"] = {
420490,
},
["10.2.0 Mount Unlock - Dewy Sapling Cosmetic - Stage 3+"] = {
420491,
},
["Wirbelndes Siegel"] = {
420492,
},
["Gnadenlosen erschaffen"] = {
420494,
},
["Verteidigung der Druiden"] = {
420496,
},
["Urtumstampfen"] = {
420500,
},
["Verflochtene Flammen"] = {
420501,
},
["In einer Blase"] = {
420503,
424675,
430912,
1306837,
1307022,
},
["Area Trigger Visual [DNT]"] = {
420505,
453107,
},
["Lodernde Lohe"] = {
420509,
420528,
420533,
459937,
459938,
},
["Grün ist die Hoffnung"] = {
420511,
},
["Entziehende Rune"] = {
420512,
420514,
},
["Verteidigendes Urtum"] = {
420513,
},
["[DNT]Cancel Going Green"] = {
420515,
},
["Attacker Ping [DNT]"] = {
420516,
},
["Kampfringzuflucht"] = {
420518,
},
["Kampfringangreifer-Ping"] = {
420519,
442634,
467623,
1227591,
},
["Ornat des Kampfmagisters"] = {
420520,
},
["Verzauberung des Kampfmagisters"] = {
420521,
},
["[DNT] Maintain Summon Daughter"] = {
420522,
423542,
},
["Treue Peitsche"] = {
420530,
421285,
433627,
450443,
},
["Knorrenwurzel angreifen"] = {
420534,
},
["Inkarnation: Mondkin"] = {
420540,
422080,
},
["Sengende Verfolgung"] = {
420544,
420545,
420546,
420548,
420549,
424353,
},
["Wachsende Macht des Traums"] = {
420553,
},
["Infloreszenz"] = {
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
["Wolkenlied angreifen"] = {
420559,
},
["Ahnenstamm angreifen"] = {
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
["Ja'serah aufladen"] = {
420573,
},
["Ja'serahs Startenergie"] = {
420574,
461582,
},
["Druidentotem"] = {
420578,
},
["Perfekter Schild"] = {
420579,
459279,
},
["Verdammniskultivierung"] = {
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
["Gift absaugen"] = {
420581,
},
["[DNT] 10.2.0 Mount Unlock - Druidic Totem - Create Area Trigger"] = {
420582,
},
["Blitzflasche"] = {
420585,
459274,
},
["Blitzaura"] = {
420586,
},
["Ziel des Druidentotems"] = {
420587,
},
["Entzugsgeschoss des Druidentotems"] = {
420591,
424761,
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
["[DNT] Druid Totem Energy Release - COSMETIC"] = {
420607,
},
["Teufelserfüllter Biss"] = {
420613,
},
["[DNT] Druid Totem Energy Release 1. Periodic Trigger"] = {
420614,
},
["Entropische Blindheit"] = {
420615,
},
["Läuternde Salbe"] = {
420616,
421380,
433620,
434854,
434855,
452552,
452566,
457730,
},
["Smaragdziehen"] = {
420617,
425413,
},
["[DNT] 10.2.0 Mount Unlock - Q3 Complete - Play Scene"] = {
420621,
},
["[DNT] 10.2.0 Mount Unlock - Q3 Complete - Scene Complete (SMART)"] = {
420622,
},
["Schuppenstreitross"] = {
420624,
},
["Menü Selten K"] = {
420627,
},
["Menü Episch K"] = {
420628,
},
["Menü Gewöhnlich K"] = {
420629,
},
["K aufräumen"] = {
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
["'L verstecken' abbrechen"] = {
420641,
},
["L sperren"] = {
420642,
},
["K sperren"] = {
420643,
},
["Firehawk Breath [DNT]"] = {
420647,
},
["Eadweards Notizen platzieren"] = {
420649,
},
["Schurkentrank"] = {
420653,
},
["[DNT]  Prologue Skip Prompt"] = {
420654,
420655,
},
["Trigger Treasure check"] = {
420658,
},
["Unheimliche Formen"] = {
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
["Giftige Blüte"] = {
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
["Kontinuum"] = {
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
["Tornadowinde"] = {
420679,
420680,
},
["Giftige Blüten"] = {
420690,
},
["Geschmolzenes Wachs"] = {
420691,
420959,
420963,
421067,
},
["Kerzenbrand"] = {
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
["Spitzhacke wuchten"] = {
420695,
421037,
421042,
421043,
421046,
},
["Dunkelflamme werfen"] = {
420696,
421145,
421146,
421250,
453278,
},
["Entromorph"] = {
420698,
},
["10.2.0 Mount Unlock - Dewy Sapling Cosmetic - Stage 2"] = {
420699,
},
["Entropische Resonanz"] = {
420700,
},
["Tiefen verlassen"] = {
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
["Sonnenflammen"] = {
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
["Feuer dem Schatten zu Hilfe, Schatten dem Feuer zu Hilfe"] = {
420724,
},
["Unendliche Folter"] = {
420726,
},
["Schotlingspeer"] = {
420727,
422631,
},
["Zehrende Flammen"] = {
420731,
463503,
463504,
},
["Unauslöschlicher Scheiterhaufen"] = {
420734,
},
["[DNT] Teleport Near Suzannah"] = {
420735,
420736,
},
["Feuerfeen"] = {
420737,
},
["Instabile Ladung"] = {
420739,
464978,
},
["[DNT] Thomas Spawn-In Visual"] = {
420741,
},
["Zutatenquestgeber beschwören"] = {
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
["L aufräumen"] = {
420757,
432381,
},
["Pusti"] = {
420759,
},
["Pollen des Traumpflegers"] = {
420762,
},
["Menü Gewöhnlich L"] = {
420763,
},
["Menü Episch L"] = {
420764,
},
["Menü Selten L"] = {
420765,
},
["Sporensegler rufen"] = {
420777,
420778,
},
["Tiefeneingang"] = {
420779,
},
["Tiefenankunft"] = {
420780,
420786,
},
["Magmasturm"] = {
420782,
420788,
420789,
421754,
421757,
421759,
},
["Machtvolle Stöße"] = {
420792,
420793,
},
["Schleudernder Schlag"] = {
420797,
},
["Scenario Ready Prompt (DNT)"] = {
420800,
420801,
},
["Delves Arrival Debug"] = {
420809,
},
["Macht zurückgewinnen"] = {
420812,
},
["Zorn der Kaldorei"] = {
420817,
},
["Todesschwinges Einfluss"] = {
420821,
},
["Konstruktionsfenster: Eadweards Notizen platzieren"] = {
420824,
},
["Schwärmende Verbündete"] = {
420826,
420837,
420838,
420842,
420852,
},
["Baumfaustschlag"] = {
420828,
424937,
},
["Schlängelnde Flammen"] = {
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
["Traumtrance"] = {
420834,
},
["[DNT] Push Ash's Recipe Book to Player"] = {
420835,
},
["Change Creature Display [DNT]"] = {
420839,
466139,
},
["Feendrachen erschaffen"] = {
420841,
},
["[DNT] Despawn Events"] = {
420844,
},
["Ungehörige Verschiebung"] = {
420847,
433486,
447478,
447485,
447545,
456836,
},
["Schlummereule rufen"] = {
420851,
},
["Giftiger Wurfspeer"] = {
420856,
420857,
420858,
420859,
},
["Alexstrasza rufen"] = {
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
["Treantdeckung"] = {
420874,
},
["Summon Lilian"] = {
420880,
420887,
421845,
421846,
},
["Vulkanisches Stampfen"] = {
420881,
420888,
},
["Benebelter Hieb"] = {
420895,
},
["[DNT] Hide Suzannah and Thomas"] = {
420897,
},
["[DNT] Whelp Racing Tracking Aura"] = {
420905,
},
["Viridianregen"] = {
420907,
420908,
420911,
422597,
},
["[DNT] Hold Your Horses"] = {
420916,
},
["Pulverisierender Ausbruch"] = {
420921,
420925,
420942,
420945,
422570,
422581,
422752,
},
["Kriechende Wurzeln"] = {
420923,
420924,
},
["[DNT] Prevent Soulstone Interaction"] = {
420927,
420928,
},
["Flut der Feuerlande"] = {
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
["Wachsbrocken"] = {
420932,
},
["[DNT] Nymue Effects"] = {
420936,
},
["Unerbittliches Sperrfeuer"] = {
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
["Schwellendes Gewächs"] = {
420971,
420977,
423858,
424481,
424598,
425357,
429829,
429891,
429981,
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
["Konstruktionsfenster: Eadweards Notizen, Fortsetzung"] = {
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
["Launischer Wutanfall"] = {
421006,
421015,
421017,
421052,
421055,
421059,
421061,
421902,
},
["Entmächtigt"] = {
421009,
1228290,
},
["Peinigende Klauen"] = {
421020,
421021,
421022,
},
["[DNT] Smoldering Bulb Cosmetic Visual"] = {
421025,
},
["Eimerstoß"] = {
421028,
},
["Lied des Drachen"] = {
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
["Hinreißendes Finale"] = {
421032,
423488,
},
["Eimer gefüllt"] = {
421033,
},
["Naturstrahl kanalisieren"] = {
421035,
},
["[DNT] Fill the Bucket - Aura"] = {
421036,
},
["Glutverkohlt"] = {
421038,
425002,
},
["Splitternde Kohle"] = {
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
["BCT Fire [DNT]"] = {
421066,
},
["Kaldoreiklingen des Traditionalisten"] = {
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
["Höllenbrodeln"] = {
421082,
},
["[DNT] Picked"] = {
421083,
421086,
421087,
},
["Titanenscheibe beschwören"] = {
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
["Artefaktbergung der Eredar"] = {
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
["I beisteuern"] = {
421124,
421125,
421126,
},
["Figurine Color (DNT)"] = {
421128,
},
["J beisteuern"] = {
421129,
421130,
421132,
},
["[DNT] Channeling"] = {
421131,
421143,
421171,
},
["Zufallseffekt (Angriff)"] = {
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
["K beisteuern"] = {
421139,
421144,
421157,
},
["Medivhs Ruhestein"] = {
421147,
},
["L beisteuern"] = {
421150,
421151,
421154,
},
["Transmurkifiziert"] = {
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
["Menü Selten M"] = {
421168,
},
["Menü Episch M"] = {
421169,
},
["Menü Gewöhnlich M"] = {
421170,
},
["[DND] Eye 02"] = {
421172,
},
["[DND] Head 01"] = {
421174,
},
["Verwucherter Blasenmohn"] = {
421176,
},
["[DND] Accessory Selector"] = {
421178,
},
["Trockenzauber"] = {
421182,
},
["M aufräumen"] = {
421186,
432382,
},
["M sperren"] = {
421187,
},
["'M verstecken' abbrechen"] = {
421193,
},
["M beisteuern"] = {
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
["Verwucherte Hochblume"] = {
421224,
},
["Kurs planen"] = {
421225,
},
["Verwuchertes Steinbrich"] = {
421226,
},
["Verwucherte Krümmrinde"] = {
421227,
},
["Rennring"] = {
421230,
},
["Valunei Letter Quest Push [DNT]"] = {
421231,
},
["[DNT] Carpe Diem Complete Cancel Aura"] = {
421232,
},
["Hilfspaket platzieren"] = {
421234,
},
["Streckenreiter"] = {
421235,
},
["[DNT] Sylvan Slalom Abandon Cancel Aura"] = {
421237,
},
["Streckensignalgeber"] = {
421240,
},
["[DND] Head 14"] = {
421243,
},
["Lebendes Serevitvorkommen"] = {
421244,
},
["Einschläferndes Brüllen"] = {
421245,
421260,
},
["[DND] Head 15"] = {
421246,
},
["Lebendes Drakoniumvorkommen"] = {
421247,
},
["[DND] Back 01"] = {
421253,
},
["Tyrs Titanenschlüssel"] = {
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
["Dunkelflammenspitzhacke"] = {
421274,
421277,
421282,
421283,
422648,
},
["[DND] Eye 12"] = {
421275,
},
["Suche nach brennendem Boden einstellen"] = {
421278,
},
["Verletzlicher Schlummer"] = {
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
["Fesselndes Dickicht"] = {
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
["Ansturm von Tyrs Wache"] = {
421314,
},
["Qualmende Pyrolyse"] = {
421318,
421591,
429973,
},
["Aschene Erde"] = {
421319,
421320,
421834,
423690,
423691,
},
["Schmetterling"] = {
421321,
},
["Sengende Asche"] = {
421323,
421324,
421407,
421409,
},
["Ascheruf"] = {
421325,
421950,
421951,
422461,
},
["Linke Seite"] = {
421330,
425611,
},
["Rechte Seite"] = {
421331,
425612,
},
["Waffenerweckung"] = {
421340,
421341,
},
["Brandmal der Verdammnis"] = {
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
["Zeitgefangene Dekoration"] = {
421364,
},
["Channeling Fire Missiles - Pylon 2 [ DNT]"] = {
421365,
},
["Channeling Fire Missiles - Master [ DNT]"] = {
421366,
},
["Relikt von Uldum"] = {
421376,
449326,
461281,
462761,
464467,
464802,
},
["Dreißig Meter Seil"] = {
421378,
423419,
433621,
},
["Channeling Fire Missiles - Pylon 3 [ DNT]"] = {
421379,
},
["Branns episches Ei"] = {
421382,
432647,
432648,
433907,
},
["Wasserstoß"] = {
421383,
},
["Affenleine"] = {
421387,
433402,
463413,
},
["Notvorräte"] = {
421395,
432514,
432515,
433622,
433991,
464136,
},
["Gryphadins Kampfharnisch"] = {
421397,
433428,
433603,
},
["Wasserblasen"] = {
421411,
},
["Primalist Attack [DNT]"] = {
421413,
},
["Obst sammeln"] = {
421414,
},
["Primalist Pyremancer Attack [DNT]"] = {
421417,
421418,
},
["[DNT] 10.2.0 Mount Unlock - Q2 - Ash's Book Read"] = {
421426,
},
["Säbelkiefer"] = {
421432,
},
["Fel Beam [DNT]"] = {
421435,
},
["Bereit2h"] = {
421444,
},
["Fel Smoke [DNT]"] = {
421445,
},
["Mylunes Segen"] = {
421446,
},
["Lohengebrandmarkt"] = {
421454,
},
["Erinnerung an Yseras Ende"] = {
421457,
},
["Erinnerung an die Zurückweisung des Geschenks"] = {
421458,
},
["Erinnerung an das Reich der Qual"] = {
421459,
},
["Erinnerung an Bwonsamdis Abmachung"] = {
421460,
},
["In Asche eingeschlossen"] = {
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
["Erinnerung an Revendreth"] = {
421464,
},
["Erinnerung an den Ardenwald"] = {
421465,
},
["Erinnerung an Raszageth und Alexstrasza"] = {
421466,
},
["Erinnerung an die Geheimnisse der Insel"] = {
421468,
},
["Channeling Fire Missiles - Generic Pylon [ DNT]"] = {
421471,
},
["Barrierenblüte"] = {
421474,
423369,
429762,
},
["Chance zur Beschwörung"] = {
421481,
421578,
},
["Aufgewühltes Phantom"] = {
421482,
433033,
},
["[DNT] Quest Complete: Send Letter"] = {
421483,
},
["[DNT]RTC Kill Credit"] = {
421503,
465548,
},
["[DNT] Edge Area Trigger Visual"] = {
421504,
},
["Am Seil ziehen"] = {
421505,
421507,
421514,
421517,
421518,
421537,
421538,
},
["Seil anbringen"] = {
421509,
421523,
421524,
421529,
421530,
421531,
421533,
},
["Seil A ziehen abbrechen"] = {
421511,
},
["An Seil A ziehen"] = {
421512,
},
["Mini-Maggz"] = {
421516,
},
["[DNT] Triflesnatcher's Bounty"] = {
421519,
421559,
421574,
421620,
},
["An Seil B ziehen"] = {
421520,
},
["Seilziehen abbrechen"] = {
421521,
},
["Schwelender Boden"] = {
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
["An Seil C ziehen"] = {
421542,
},
["An Seil D ziehen"] = {
421546,
},
["An Seil E ziehen"] = {
421547,
},
["An Seil F ziehen"] = {
421548,
},
["[DNT] Area Trigger: Stand Here"] = {
421552,
},
["Zeremonie ansehen"] = {
421556,
421573,
},
["Wundersame Barriere"] = {
421557,
421676,
},
["Geronnene Träume"] = {
421562,
},
["Portal der Primalisten"] = {
421571,
},
["[DNT] Finale: Ceremony Witnessed"] = {
421576,
},
["Qualmendes Ersticken"] = {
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
["Phiole mit Mondbrunnenwasser"] = {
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
["Inkarnation: Eule der Flamme"] = {
421603,
425582,
427654,
},
["Hitze der Schlacht - Teilnahme"] = {
421604,
},
["Hitze der Schlacht - Sieg"] = {
421605,
},
["10FX - Raid3 - KeeperOfFlame - Ash Shader"] = {
421607,
},
["Vulkanisches Gewölle"] = {
421613,
421614,
421615,
421616,
421847,
421848,
421849,
},
["Dunkelflammenglut"] = {
421622,
},
["Dochtzündlerbeschuss"] = {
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
["Kräutersammeln...?"] = {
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
["Kalimdorpokal"] = {
421640,
},
["Glutnarbes Mal"] = {
421643,
},
["Brauhut"] = {
421645,
},
["Verfluchtes Wachs"] = {
421648,
421653,
422079,
422087,
422088,
},
["Hut - WD"] = {
421649,
},
["Hut - VD"] = {
421650,
},
["Hut - PD"] = {
421651,
},
["Hut - KD"] = {
421652,
},
["Starkwind"] = {
421654,
},
["Gewaltige Turbulenz"] = {
421655,
},
["[DNT]Yeet Area Trigger Visual"] = {
421657,
},
["Tribut des Gesandten"] = {
421658,
421660,
},
["Not in Use [DNT]"] = {
421663,
},
["Köderkerze"] = {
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
["Felsenbrecher"] = {
421665,
422245,
422246,
},
["Ensemble: Zier des Kaldoreibeschützers"] = {
421666,
},
["Archäologensonnenhut"] = {
421670,
421673,
},
["Schlangenfuror"] = {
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
["Brennendes Rückgrat"] = {
421674,
421675,
},
["Scheibe platzieren"] = {
421677,
},
["Zweiten Plan besprechen"] = {
421678,
},
["Traumsprungformen"] = {
421679,
422680,
},
["Elisandes Zeitwegflucht"] = {
421680,
},
["Konstruktionsfenster: Portable Partyplatte"] = {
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
["Koordinationsgeist"] = {
421691,
},
["Sandkastensturmgreif"] = {
421692,
},
["[DNT]AdvFlyFlapForward"] = {
421700,
},
["Schlangenzorn"] = {
421702,
421703,
421705,
},
["[ph] Root Fire Explosion"] = {
421704,
},
["Smaragdrat"] = {
421713,
421748,
},
["Amirdrassil brennt"] = {
421741,
425231,
425232,
429870,
429871,
429872,
},
["Unbeständiges Magmaspucken"] = {
421746,
421747,
421749,
},
["Scheibe analysieren"] = {
421750,
},
["[DNT] Adamanthia Defeated"] = {
421751,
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
["Kürzlich Pflege erhalten"] = {
421771,
},
["[DNT] Ceremony: Create Trigger Aura"] = {
421774,
},
["Glitzerspeien"] = {
421777,
421778,
},
["Mit dem Loa"] = {
421781,
},
["Sprache: Irden"] = {
421782,
},
["Hastige Fauna"] = {
421784,
},
["Schattenflammenunterwerfung"] = {
421785,
424916,
425257,
},
["Sicherer Boden"] = {
421791,
},
["[DNT] Combat: In Combat"] = {
421804,
},
["Reisen mit Lukou"] = {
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
["Wasserwelle"] = {
421814,
},
["Überhitzt!"] = {
421819,
},
["Arsenal: Kosmische Waffentruhe"] = {
421823,
},
["Gesträuch"] = {
421837,
421877,
},
["Anschwellende Blüte"] = {
421838,
},
["Entwurzelte Agonie"] = {
421840,
424734,
425083,
430324,
},
["Verzauberte Gießkanne"] = {
421843,
},
["Galoppierender Sturmangriff"] = {
421851,
421852,
},
["[DNT] Flame Teleport"] = {
421853,
},
["Hitze der Schlacht - Team Violett"] = {
421854,
},
["Hitze der Schlacht - Team Gold"] = {
421855,
},
["[Test] Beschworenen Wächter freigeben"] = {
421856,
},
["Entfachte Essenz"] = {
421858,
421859,
},
["Nach Bambala reisen"] = {
421861,
},
["[DNT]Buri and Vyranoth End of Convo Trigger"] = {
421866,
},
["Overgrown Bubble Poppy Visual"] = {
421868,
},
["Hitze der Schlacht - Startmechanik"] = {
421872,
},
["Kobolde zu den Waffen"] = {
421875,
425348,
425349,
425350,
425352,
425354,
425355,
425356,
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
["Smaragdgrüner Windstoß"] = {
421884,
426511,
},
["Lilian guardian trigger"] = {
421885,
},
["Blubbernde Federn"] = {
421888,
421893,
421897,
},
["Titanischer Fokussierkristall"] = {
421889,
},
["Hand Fel [DNT]"] = {
421890,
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
["Flammende Pestilenz"] = {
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
["Nach Zul'Gurub reisen"] = {
421900,
},
["[DNT]Wake Furbolg"] = {
421905,
},
["Auslöschender Windstoß"] = {
421910,
422407,
422480,
422700,
423080,
423573,
429113,
1218321,
},
["Verweilende Blasen"] = {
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
["Sehr authentisches Merithrakostüm"] = {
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
["Zu den Echoinseln reisen"] = {
421927,
},
["Sengende Feder"] = {
421928,
421929,
424053,
424054,
424138,
},
["Sengende Daune"] = {
421930,
421939,
424052,
},
["Flammender Baum"] = {
421933,
422324,
422325,
424089,
},
["Schattenflammenkugeln"] = {
421937,
430417,
},
["Kondensierte Schattenflamme"] = {
421940,
425485,
429931,
429933,
431975,
},
["Schattenflammenkugel"] = {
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
["Drachen anpingen"] = {
421949,
},
["Dunkelflamme!"] = {
421953,
425956,
425960,
426008,
},
["[DNT] Druid Energy Controller"] = {
421955,
},
["Yvelyn beschwören"] = {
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
["Ätzender Spritzer"] = {
421975,
421976,
421979,
},
["Tödliche Flamme"] = {
421978,
},
["Capture Point Timer [DNT]"] = {
421980,
},
["Besudelte Blüte"] = {
421981,
421986,
},
["Schlag der Natur"] = {
421982,
421985,
422078,
},
["Gebündelte Schattenflamme"] = {
421984,
},
["[DNT] Olivia Test Scenario Aura"] = {
421988,
},
["Geschenk der Bärenrache"] = {
421990,
434257,
},
["Kill Credit: Plushy Lasher"] = {
421991,
},
["Vergeltung des Bären"] = {
421996,
},
["[DNT] Conversation Start Spell (RRN)"] = {
421997,
1270431,
1284753,
1284754,
},
["Avatar der Asche"] = {
421998,
},
["Gebräumeter"] = {
421999,
},
["Erinnerung an die Schlacht um Shattrath"] = {
422001,
},
["UNUSED Dummy Ping to Bunny [DNT]"] = {
422002,
},
["[DNT] Olivia Test Scenario - Join Scenario"] = {
422003,
},
["Erinnerung an Thralls Konfrontation mit Garrosh"] = {
422004,
},
["Erinnerung an das Finale der Verheerten Küste (Allianz)"] = {
422005,
},
["Erinnerung an das Finale der Verheerten Küste (Horde)"] = {
422006,
},
["Erinnerung an das Antorusfinale"] = {
422007,
},
["Heimlich Hut aufsetzen"] = {
422008,
},
["[DNT] Olivia Test Scenario - Exit Scenario"] = {
422009,
},
["Erinnerung an den Schrecken der Dunkelküste"] = {
422010,
},
["Erinnerung an die Abrechnung"] = {
422011,
},
["Erinnerung an Visionen von N'Zoth"] = {
422014,
},
["Zorn des Urctos"] = {
422016,
434251,
},
["Waxbeard/Mole Copy Damage Aura [DNT]"] = {
422019,
426098,
},
["Schattenverbrannte Erde"] = {
422023,
},
["Geister der Kaldorei"] = {
422024,
422029,
422032,
428366,
431392,
431394,
431886,
},
["Innerer Zorn"] = {
422033,
},
["Aura anwenden: Kiste tragen"] = {
422035,
},
["Gepeinigter Traumgeist"] = {
422036,
},
["Schattenflammenspalten"] = {
422039,
424791,
429753,
},
["[DNT]Finish Lethka Vyranoth RP"] = {
422041,
},
["Aura anwenden: Kiste tragen (nicht angezeigt)"] = {
422047,
},
["[DNT]Night elf transform"] = {
422049,
},
["[DNT] Conversation Start Spell and Give Kill Credit(RRN)"] = {
422050,
},
["Schattenstacheln"] = {
422053,
422464,
422466,
},
["Schatteninvokation"] = {
422054,
},
["Volcoross"] = {
422056,
},
["Chaosbringer"] = {
422057,
},
["[DNT] Summon Dream"] = {
422058,
},
["Teleportalinitiator"] = {
422059,
},
["Last der Weberin"] = {
422066,
426519,
427721,
427722,
},
["Yvelynverwandlung"] = {
422068,
422069,
},
["[DNT] Aura: Block Interaction"] = {
422073,
},
["Zuckerfreies Feuerwassersorbet"] = {
422075,
},
["Schwelender Setzling"] = {
422081,
422083,
426566,
},
["[DNT] Aura: Cancel Block Interaction"] = {
422082,
},
["Kochende See"] = {
422085,
422086,
},
["[DNT] Council of Dreams"] = {
422089,
422099,
422100,
},
["Gewalttätige Flora"] = {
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
["Schlangentiegel"] = {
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
["Vom Alptraum verfolgt"] = {
422108,
422109,
},
["Infernopokalypse"] = {
422110,
},
["[DNT] Missile: Portal Ping"] = {
422113,
},
["Inkarnation: Baum der Flamme"] = {
422115,
422120,
},
["Flammenschub"] = {
422117,
470177,
},
["[DNT] Missile: Player Ping"] = {
422118,
},
["[DNT] enbiggen"] = {
422121,
},
["Von Mueh'zala verflucht"] = {
422124,
},
["Pfadhelfer"] = {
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
["Bergbau...?"] = {
422133,
422134,
422153,
422154,
423210,
},
["Belor'relos, der Sonnenrufer"] = {
422141,
},
["Elementar rekrutieren"] = {
422145,
422236,
},
["Solarmahlstrom"] = {
422146,
425417,
},
["Blasebalg reparieren"] = {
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
["Zutat ablegen"] = {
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
["Verschwindet"] = {
422168,
},
["Rgl! Rgl!"] = {
422170,
},
["Samenkorn des Lebens"] = {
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
["Saat greifen"] = {
422181,
422456,
426543,
},
["Überwältigt von Verantwortung!"] = {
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
["Teleportal"] = {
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
["Talthonei Aschengeflüster"] = {
422213,
422217,
},
["Celebrant Reaction [DNT]"] = {
422223,
},
["Requisiten - Brille"] = {
422224,
},
["[DNT] Movement"] = {
422225,
423832,
},
["Waffenform"] = {
422226,
},
["Welle der Schattenflamme"] = {
422227,
422228,
422229,
},
["Kristallines Schmettern"] = {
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
["Meißelschnitt"] = {
422241,
},
["Staubige rote Kügelchen hinzufügen"] = {
422248,
422252,
},
["Experimentelles Teleportal"] = {
422251,
422253,
},
["Feurigen Flux hinzufügen"] = {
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
["Schattenflammeneinschlag"] = {
422264,
},
["Brennende Wurzeln"] = {
422276,
422320,
422321,
422322,
},
["[DNT] Repairing The Bellows Cover"] = {
422281,
},
["Ruhestein der Flamme"] = {
422284,
},
["[DNT] Area Trigger: Eligible for Conversation"] = {
422286,
},
["[DNT] Cancel Shadows Curse Visual"] = {
422292,
},
["Verwuchertes Kraut überladen"] = {
422293,
},
["Klumpenfahrzeug - Reiten"] = {
422296,
},
["Bandolier der verdrehten Klingen"] = {
422297,
},
["DNT TRAINING Apply Invisible Aura"] = {
422300,
},
["Verärgerter Traumgeist"] = {
422301,
},
["Klinge versenken"] = {
422303,
},
["Orangenwurzel halten"] = {
422304,
422391,
},
["Klumpenfahrzeug - Reiten erzwingen"] = {
422307,
},
["[DNT] Phase: In Combat Area"] = {
422313,
},
["Lodernder Pilz"] = {
422323,
423260,
423264,
424576,
424577,
424578,
424662,
},
["Erdens Führung"] = {
422326,
423317,
},
["Lydiaras Führung"] = {
422327,
424303,
},
["Shalasars Führung"] = {
422328,
424317,
},
["Auren des Meisterkunsthandwerkers beseitigen"] = {
422329,
},
["Erdens Leuchtsporengriff"] = {
422330,
},
["Entzündender Funke"] = {
422331,
422332,
},
["Erdens Führung - Entfernen"] = {
422335,
},
["Shalasars Führung - Entfernen"] = {
422336,
},
["Lydiaras Bindungsrune"] = {
422337,
},
["Shalasars weises Pergament"] = {
422338,
},
["Lydiaras Führung - Entfernen"] = {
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
["Furorsturm"] = {
422352,
443725,
},
["Scorched [DNT]"] = {
422363,
422364,
},
["Drachenpeitsche"] = {
422365,
},
["Erholung des Monds"] = {
422371,
424424,
},
["Giftlehm"] = {
422373,
424970,
},
["Feendrache"] = {
422374,
},
["Feenschlag"] = {
422375,
},
["Mal von Vyranoth"] = {
422377,
},
["Sporenspurt"] = {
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
["Aschewurzeln"] = {
422389,
422451,
422452,
422459,
},
["Erstickende Dunkelheit"] = {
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
["Flamme verderben"] = {
422420,
},
["[DNT]Cancel Mark of Vyranoth"] = {
422422,
},
["Wildes Grünzeug halten"] = {
422423,
422425,
},
["Rubinschuppenmelone halten"] = {
422424,
422439,
},
["[DNT]Make Elementals Aggro"] = {
422436,
},
["Ensemble: Gewand des Champions der Verlassenen"] = {
422437,
},
["[DNT] Channel: Read Floating Book, Subtle (Dracthyr)"] = {
422438,
},
["Ast des gepeinigten Urtums"] = {
422440,
},
["Wurzeln des gepeinigten Urtums"] = {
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
["Botanische Raserei"] = {
422443,
422444,
422445,
422448,
},
["Aschetreant"] = {
422450,
},
["[DNT]Instant Kill adds"] = {
422455,
},
["Herz von Amirdrassil"] = {
422457,
425227,
425228,
425229,
425230,
426254,
426292,
429375,
},
["Brennendes Herz"] = {
422458,
1264650,
1283067,
},
["Traumsprungbeitrag"] = {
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
["Arznei brauen"] = {
422476,
},
["Kataklysmisches Signetbrandmal"] = {
422479,
},
["Tiefgrünes Panzerdon"] = {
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
["Feuriger Urahne"] = {
422491,
422494,
424313,
},
["10.1.5 Secrets - Influencer - Toast - Hinweis gefunden"] = {
422506,
},
["10.1.5 Secrets - Influencer - Feuerwerk"] = {
422507,
},
["[DNT]Dummy Nuke"] = {
422508,
},
["Machterfüllte Feder"] = {
422509,
422510,
424372,
425095,
425646,
427651,
428629,
},
["10.1.5 Secrets - Influencer - Feuerwerkbereich"] = {
422511,
},
["10.1.5 Secrets - Influencer - Kamera"] = {
422512,
},
["10.1.5 Secrets - Influencer - Kameraschwenk"] = {
422513,
},
["10.1.5 Secrets - Influencer - Camera Pan Force Cast"] = {
422514,
},
["10.1.5 Secrets - Influencer - Camera Pan2"] = {
422515,
},
["Schattenflammenverwüstung"] = {
422516,
422524,
422525,
422526,
429956,
432388,
432389,
},
["Pulsierender Kern"] = {
422517,
422523,
},
["Großer Feuersturm"] = {
422518,
422519,
422520,
422522,
},
["Die Großdrachen"] = {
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
["Anschwellende Flammen"] = {
422528,
422529,
},
["Lichtsauger"] = {
422541,
422692,
427176,
439010,
},
["Prozentuale Erhöhung des durch 'Vermeidung' erlittenen Schadens"] = {
422544,
},
["[DNT] Boom"] = {
422545,
},
["Zeichnung"] = {
422546,
},
["Fäulnisfeld"] = {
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
["Ensemble: Chromatisch kalibrierte Holobrillen"] = {
422554,
},
["Sky Change [DNT]"] = {
422555,
},
["Ensemble: Chromatisch kalibrierte bio-optische Umnietbrillen"] = {
422556,
},
["Ensemble: Chromatisch kalibrierte Retinarüstung"] = {
422557,
},
["Quest: Reagenz beschleunigen"] = {
422561,
422674,
},
["Fresser der Toten"] = {
422564,
422628,
457535,
457536,
457537,
},
["Quest starten - Eine weitergereichte Fackel"] = {
422569,
},
["Phase: Guards NOT During Fire [DNT]"] = {
422571,
422575,
},
["[DNT] Scorching Slash"] = {
422576,
},
["Sengendes Nachspiel"] = {
422577,
422578,
},
["Ensemble: Chromatisch kalibrierte Kranialkanonen"] = {
422579,
},
["Ensemble: Chromatisch kalibrierte Ektoplasmabrillen"] = {
422580,
},
["Saat der Formgebung"] = {
422582,
422590,
422637,
422638,
426695,
426699,
427653,
},
["Lebenskraftschub"] = {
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
["Barriere der Lebenskraft"] = {
422605,
},
["Geschmolzener Sturm"] = {
422606,
422608,
},
["Regen beschwören"] = {
422616,
},
["[DNT] Shadow Hold: Conversation 001"] = {
422618,
},
["Zurückgebracht"] = {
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
["Wolken tragen"] = {
422642,
},
["[DNT] Abandon: Interrupt Conversation"] = {
422646,
},
["Versengendes Schlitzen"] = {
422649,
},
["Besudeltes Zornesherz"] = {
422652,
},
["Mehr Hitze"] = {
422653,
422654,
},
["Ensemble: Gewand des Sturmreiters"] = {
422666,
},
["Quest: Reagenz verzaubern beschleunigen"] = {
422675,
},
["Dummy Close Spell"] = {
422676,
},
["Versengten Symbionten aufladen"] = {
422677,
422678,
},
["[DNT] Override Weapon"] = {
422679,
},
["Grobe Waffen"] = {
422682,
425555,
425565,
443694,
},
["Rasende Flamme"] = {
422685,
},
["Schläfriger Nebel"] = {
422686,
422687,
423773,
423775,
},
["[DNT] Prevention Aura"] = {
422688,
},
["Lavageysire"] = {
422691,
422742,
422823,
},
["Kugel der Macht übertragen"] = {
422695,
},
["[DNT] Beam: Nethus -> Sentinel"] = {
422697,
},
["Magma werfen"] = {
422699,
},
["Release [DNT]"] = {
422705,
},
["Geläuterter Traumgeist"] = {
422706,
425521,
},
["[DNT]Liang Test Spell 3"] = {
422712,
},
["Traumgeist freilassen"] = {
422713,
},
["Magmastampfen"] = {
422717,
422720,
},
["Hexenring"] = {
422721,
425370,
426848,
430309,
430311,
430312,
},
["Ensemble: Gewand des donnernden Sturmreiters"] = {
422722,
},
["Kombinationsangriff"] = {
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
["Zum Ort teleportieren"] = {
422736,
423053,
},
["Flucht aller Kobolde erzwingen"] = {
422738,
},
["Kombiniert Elementarüberreste"] = {
422739,
},
["Power Collector - Area Trigger"] = {
422740,
},
["Instakill Rider [DNT]"] = {
422741,
},
["Sammlerzähler für Kugeln der Macht"] = {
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
["Schattenflammenzorn"] = {
422750,
425703,
},
["Schwelende Raserei"] = {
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
["Hackende Qual"] = {
422798,
430172,
},
["Schlitzende Qual"] = {
422799,
},
["Schindende Qual"] = {
422800,
426527,
426534,
},
["Lebendes Vorkommen überladen"] = {
422809,
},
["Zusammengestellte Notizen"] = {
422818,
},
["Push Shard [DNT]"] = {
422822,
},
["[DNT]Dismount"] = {
422827,
},
["Um sich greifendes Lauffeuer"] = {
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
["Brennende Schuppen"] = {
422836,
423704,
423705,
},
["Apokalyptisches Brüllen"] = {
422837,
422839,
},
["Legendäres Muster erlernen - Lederverarbeitung"] = {
422838,
},
["Gesundheitspilz"] = {
422840,
},
["Barrier - Channel: Fire to Target [DNT]"] = {
422841,
},
["Meisterschaftspilz"] = {
422842,
},
["Tempopilz"] = {
422843,
},
["Gegenstandsstufe"] = {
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
["Lodernde Haine"] = {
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
["Warme Deckenpartikel"] = {
422934,
},
["Ewiger Feuersturm"] = {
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
["Nach Tyrhold teleportieren"] = {
422937,
},
["Schmiede zurücksetzen"] = {
422942,
},
["Saat von Amirdrassil"] = {
422944,
423601,
423700,
423702,
423709,
429858,
429861,
429862,
430293,
430427,
},
["Surge Countdown Timer [DNT]"] = {
422947,
},
["Barrier Channel: Flame Thrower [DNT]"] = {
422951,
},
["Nymues entwirrende Spindel"] = {
422953,
422956,
427072,
},
["DNT TRAINING Apply Aura"] = {
422958,
},
["Baron Braunspyß' Aufladen"] = {
422963,
},
["Rune der Frequenz"] = {
422968,
},
["Rachsüchtige Wut"] = {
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
["Lernkumpel"] = {
422975,
},
["[DNT] Smolderon Power Bar Color"] = {
422977,
},
["Frozenheart's Wrath - 2 [DNT]"] = {
422984,
},
["Kugel von Rathmus"] = {
422986,
},
["Zorn von Frostherz"] = {
422988,
},
["[DNT] Minor Find: Instigator Aura"] = {
422989,
},
["[DNT] Quest: Nethus Defeated"] = {
422990,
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
["Schild des Züchtigers"] = {
423015,
444731,
444732,
446645,
446649,
},
["Detonation des Züchtigers"] = {
423018,
423019,
},
["Erfolgreiche Superblüte"] = {
423020,
},
["Asche der Glutseele"] = {
423021,
426906,
426911,
427958,
},
["Menü Episch N"] = {
423022,
},
["Menü Selten N"] = {
423023,
},
["Menü Gewöhnlich N"] = {
423024,
},
["Menü Episch O"] = {
423025,
},
["Menü Selten O"] = {
423026,
},
["Menü Gewöhnlich O"] = {
423027,
},
["Traumsaat"] = {
423029,
425856,
429182,
429183,
},
["Menü Episch P"] = {
423030,
},
["Menü Selten P"] = {
423031,
},
["Menü Gewöhnlich P"] = {
423032,
},
["Zauberfeuerzusammenfluss"] = {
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
["Blick des Hüters"] = {
423034,
},
["[DNT] Minibloom"] = {
423043,
431270,
},
["Teufelsflamme beschwören"] = {
423048,
},
["Teufelsflammeninfusion"] = {
423049,
},
["Pfad des Blutes"] = {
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
["Heilungsbarriere"] = {
423058,
},
["[DNT] Shaking Pineshrew"] = {
423060,
},
["Pinienmaus schütteln"] = {
423061,
},
["Hammer der Reinheit"] = {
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
["Ensemble: Gewandung von Amirdrassil"] = {
423067,
},
["Verderbende Teufelsflamme"] = {
423073,
},
["Schimmernder Kristall"] = {
423074,
446749,
},
["Macht stehlen"] = {
423077,
},
["Dummy Aura for imbuement [DNT]"] = {
423083,
},
["[DNT] - Area Trigger Spell - Obstacle Effect - Stand"] = {
423090,
},
["Maulwurfziel anvisieren"] = {
423095,
423096,
},
["10.1.5 Secrets - Influencer - Lightning Thief Spawn in"] = {
423098,
},
["Entzündendes Inferno"] = {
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
["Lauffeuerexplosion"] = {
423102,
423104,
423105,
423125,
},
["Boshafter Schwung"] = {
423108,
423110,
},
["Kataklysmuskiefer"] = {
423117,
423118,
423119,
424156,
424159,
},
["Weissagung der Urflamme"] = {
423124,
},
["Merithra"] = {
423126,
431679,
},
["[DNT] RP: Cancel Summon"] = {
423137,
423138,
423139,
},
["Regelmäßige Prüfung auf Spielgefährten"] = {
423141,
},
["Nullemporstoßen"] = {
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
["'N verstecken' abbrechen"] = {
423153,
},
["N sperren"] = {
423154,
},
["Sperren"] = {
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
["Macht umgeleitet"] = {
423156,
423162,
423163,
423165,
},
["Celebrant Reaction - Warning [DNT]"] = {
423167,
},
["Cancel: Sprucecrown Walking Auras [DNT]"] = {
423169,
},
["Wandernde Auren"] = {
423170,
},
["Dieb anlocken"] = {
423171,
},
["Lightning Thief - Area Trigger and Aura"] = {
423172,
},
["Gesammelte Kräuter"] = {
423173,
423182,
423183,
423184,
},
["Ungeschick mit Kugel der Macht"] = {
423180,
},
["Spielgefährtenaura"] = {
423181,
},
["Bittsteller suchen"] = {
423185,
},
["N aufräumen"] = {
423188,
432383,
432384,
},
["O aufräumen"] = {
423189,
432387,
},
["P aufräumen"] = {
423190,
432385,
},
["Leere zerstreut"] = {
423196,
},
["Zerstreuende Leere"] = {
423197,
423221,
423230,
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
["Gesammeltes Erz"] = {
423209,
},
["O sperren"] = {
423215,
},
["'O verstecken' abbrechen"] = {
423216,
},
["(DNT) Power Orb (generic)"] = {
423219,
},
["P sperren"] = {
423223,
},
["'P verstecken' abbrechen"] = {
423224,
},
["N beisteuern"] = {
423229,
423232,
423233,
},
["[DEBUG] Duck Polymorph"] = {
423231,
},
["Tiefgrüner Traumbrecher"] = {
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
["Zerschmetterter Panzer"] = {
423246,
438773,
},
["[DNT] Cancel All Harmful Auras"] = {
423247,
},
["Massive Kugel der Macht übertragen"] = {
423248,
},
["Massive Kugel der Macht"] = {
423249,
},
["Flammende Verschmelzung"] = {
423265,
423266,
423270,
427928,
},
["Brodelnde Lohe"] = {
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
["Feurige Blüte"] = {
423294,
},
["10.1.5 Secrets - Influencer - Fireworks Bunny Area"] = {
423297,
},
["Bärengeistwächter"] = {
423306,
423315,
},
["P beisteuern"] = {
423307,
423308,
423309,
424004,
},
["O beisteuern"] = {
423310,
423311,
423312,
430030,
430032,
},
["Legendäre Technik erlernen - Inschriftenkunde"] = {
423313,
},
["Legendäre Formel erlernen - Verzauberkunst"] = {
423314,
},
["Beständige Aura"] = {
423320,
},
["Alchemie von Khaz Algar"] = {
423321,
423322,
},
["10.1.5 Secrets - Influencer -Firework Area Trigger  Bunny - pn"] = {
423325,
},
["The War Within - Skalierungsaura"] = {
423329,
1221149,
},
["Instant Shield [DNT]"] = {
423331,
},
["Schmiedekunst von Khaz Algar"] = {
423332,
423344,
},
["Kochkunst von Khaz Algar"] = {
423333,
423345,
},
["Verzauberkunst von Khaz Algar"] = {
423334,
423346,
},
["Ingenieurskunst von Khaz Algar"] = {
423335,
423347,
},
["Angeln von Khaz Algar"] = {
423336,
423348,
},
["Inschriftenkunde von Khaz Algar"] = {
423338,
423350,
},
["Juwelierskunst von Khaz Algar"] = {
423339,
423351,
},
["Lederverarbeitung von Khaz Algar"] = {
423340,
423352,
},
["Bergbau von Khaz Algar"] = {
423341,
423353,
},
["Kürschnerei von Khaz Algar"] = {
423342,
423354,
},
["Schneiderei von Khaz Algar"] = {
423343,
423355,
},
["Kräuterkunde von Khaz Algar"] = {
423349,
},
["Time-Stuck Cosmetic Effect"] = {
423358,
},
["Klone verschwinden lassen und Unterhaltungen abbrechen"] = {
423372,
428395,
440741,
458805,
467129,
1314579,
},
["Dynamit werfen!"] = {
423374,
423384,
},
["Heiliger Nachhall"] = {
423377,
423379,
},
["Zerstreuungskristall"] = {
423385,
423680,
},
["[DNT]Cancel Heal Barrier Aura"] = {
423388,
},
["Ermächtigtes Erzvorkommen überladen"] = {
423394,
},
["Ermächtigtes Kraut überladen"] = {
423395,
},
["[DNT] Area Trigger Warning"] = {
423398,
},
["Zerstreuungskristall erbeutet"] = {
423404,
},
["[DNT] Inflorescence (Melee Denial)"] = {
423405,
},
["Gezeitenlohe"] = {
423407,
423476,
423494,
423897,
423898,
423899,
423900,
},
["Kugel wiederhergestellt"] = {
423408,
},
["Umschlag"] = {
423412,
},
["Brennender Wirbelwind"] = {
423417,
423423,
},
["Erblühen von Amirdrassil"] = {
423418,
426678,
426718,
426726,
429204,
},
["Enigmamentar"] = {
423425,
},
["[DNT] Despawn Player Clones"] = {
423426,
},
["[DNT] Despawn Area Triggers"] = {
423430,
435579,
},
["Chiharmonie"] = {
423439,
423458,
448392,
448554,
448555,
457013,
457110,
},
["Beruhigender Schlummer"] = {
423469,
},
["Brennende Transformation"] = {
423473,
423559,
424256,
429335,
},
["Dochtzündlerblitz"] = {
423479,
425674,
428043,
441035,
},
["Gerösteter Geißbock"] = {
423483,
},
["Concord Observatory - Attune Scene [DNT]"] = {
423486,
},
["Concord Observatory - Attune Scene COMPLETE [DNT]"] = {
423487,
},
["Brandwelle"] = {
423491,
},
["[DNT] Horseman Skybox"] = {
423493,
},
["Wachsprügel"] = {
423498,
},
["Eadweards Notizen"] = {
423499,
},
["Wildprügel"] = {
423501,
427955,
},
["[DNT] Relic Liftoff"] = {
423502,
},
["Finale Flammen"] = {
423503,
},
["Gepanzerter algarischer Sturmreiter (Schwarz und Rot)"] = {
423504,
},
["[DNT]Vyranoth Ping Cinder Summit"] = {
423505,
},
["Gepanzerter algarischer Sturmreiter (Gold und Blau)"] = {
423506,
},
["Gepanzerter algarischer Sturmreiter (Silber und Gelb)"] = {
423507,
},
["Gepanzerter algarischer Sturmreiter (Bronze und Violett)"] = {
423508,
},
["Heilige Ehrerbietung"] = {
423510,
427810,
},
["Brennender Niederschlag"] = {
423511,
423512,
423514,
430416,
},
["Ernennung zum Ehrenhistoriker"] = {
423513,
},
["[DNT] Iskaara Tuskar Spirit - Chef Aura"] = {
423515,
},
["Brennende Lunte"] = {
423517,
},
["Große Stummelklaue heben"] = {
423518,
},
["Schmerzhafter Hieb"] = {
423523,
},
["Vom Regen emporgehoben"] = {
423525,
},
["[DNT] Award Kill Credit Periodic"] = {
423526,
},
["Gepeinigte Entbesserung"] = {
423529,
},
["Gequältes Klagen"] = {
423531,
},
["Schwaches Geflüster der Träume"] = {
423532,
},
["Elementarermächtigt!"] = {
423533,
},
["[DNT] Spawn Sentinel Ghost"] = {
423535,
},
["Greifbares Geflüster der Träume"] = {
423537,
},
["Instabiler Sturz"] = {
423538,
429907,
443838,
},
["DNT Blob Vehicle - Riding"] = {
423540,
},
["Launische Böe"] = {
423548,
423551,
},
["Verlangsamter Sprung im PvP"] = {
423554,
424642,
},
["[DNT]Ping Vyranoth and Protos to Fly Away - Final"] = {
423555,
},
["[DNT] 10.2.5 AA - Traitor's Rest - Cancel RUNE Analysis"] = {
423563,
},
["[DNT] Heal Flower Visual"] = {
423565,
},
["Schattenhafter Umhang"] = {
423566,
},
["Blocker Trigger"] = {
423567,
},
["Dämonische Raserei"] = {
423576,
1294770,
1294774,
},
["Spuren hinterlassen"] = {
423578,
423581,
},
["Verdammnisbrand"] = {
423583,
423584,
427216,
},
["Schreckensdämon"] = {
423585,
},
["Echos des Zorns"] = {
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
["Lodernde Saat"] = {
423598,
423720,
},
["[DNT] Seed of Amirdrassil - Pickup Trigger"] = {
423599,
},
["[DNT] Teleport: Back to Safety"] = {
423603,
423604,
},
["Ende des Durchlaufs"] = {
423609,
},
["Suppe tragen"] = {
423616,
},
["Teufelsblitzexplosion"] = {
423619,
},
["Teufelsblitz beschwören"] = {
423620,
},
["Suppe verteilen"] = {
423622,
424586,
424591,
},
["Leisten-Widget für Drachenreiterenergie"] = {
423624,
},
["[DNT/UNUSED] Kill Credit"] = {
423625,
},
["Summon Firehawk Strafe [DNT]"] = {
423630,
},
["Instabiler Wasserwandelntrank"] = {
423637,
472467,
472470,
},
["Festtagspepe"] = {
423638,
423641,
423674,
423698,
},
["Cosmetic Aura: Denizens 1 [DNT]"] = {
423644,
},
["Anmutige Arglist"] = {
423647,
},
["Explosiver Ausstieg"] = {
423648,
423650,
423651,
},
["Strahlendes Überbleibsel"] = {
423652,
430843,
431966,
433279,
},
["Smaragdraserei"] = {
423657,
},
["Ping Flamethrower Target [DNT]"] = {
423658,
},
["Große Smaragdraserei"] = {
423659,
},
["Enorme Smaragdraserei"] = {
423660,
},
["Stiller Schleier"] = {
423662,
},
["Zertrümmernder Einschlag"] = {
423663,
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
["Leichtfuß"] = {
423683,
474441,
},
["[DNT] Local Event"] = {
423684,
},
["[DNT] AHHHH"] = {
423696,
},
["Traumlast"] = {
423697,
425323,
},
["Blühende Qual"] = {
423699,
428628,
},
["Verbesserte Mixtur"] = {
423701,
},
["Kunstschuss"] = {
423703,
424254,
},
["Halb erinnerter Traumsprung"] = {
423721,
},
["Light Maintain Aura - Kyron Warstone"] = {
423723,
},
["Light Trigger - Lamplighter"] = {
423724,
},
["Todesqual"] = {
423726,
423760,
1240364,
},
["Verdammnisblitzsalve"] = {
423734,
1251989,
},
["Segen von Athianne"] = {
423735,
423742,
423744,
},
["Axt schmieden"] = {
423736,
451996,
452017,
},
["[DNT]Barrier Primalist Random Fire Missiles"] = {
423740,
},
["Spawn Spell - Artifact Bunny 1[DNT]"] = {
423743,
427027,
427194,
},
["Dornsprecherdolch erschaffen"] = {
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
["Zerstreuungsschlag"] = {
423753,
423768,
},
["[DNT] Discovered 33%"] = {
423756,
},
["Sprungfänger"] = {
423764,
},
["Umbralfeuerzunder"] = {
423765,
},
["Brechende Hiebe"] = {
423766,
},
["Namen überschreiben"] = {
423767,
423769,
423776,
},
["Phase Shift Normal"] = {
423770,
},
["Sterbt endlich"] = {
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
["Tyrs Gunst"] = {
423792,
},
["Ausgang"] = {
423793,
424700,
428108,
459439,
460683,
461052,
469212,
470340,
470341,
1252447,
},
["[DNT]Periodic Trigger - Suzska Water Missiles"] = {
423794,
},
["Feierausstattung"] = {
423797,
},
["[DNT]Buri Wind Missile to Random Target"] = {
423799,
},
["[DNT]Periodic Trigger - Buri Wind Missiles"] = {
423800,
},
["Hirsch beschwören"] = {
423806,
},
["[DNT]Center Visual"] = {
423810,
},
["Netzbruch"] = {
423816,
440399,
440426,
460426,
},
["Cosmetic - WAGuard03 Breakable"] = {
423818,
},
["Kriechende Glutwurzeln"] = {
423820,
423822,
},
["Khadgars prismatische Massenbarriere"] = {
423821,
},
["[DNT] Nightmare"] = {
423823,
},
["Khadgars juckende Verwandlung"] = {
423831,
},
["Bindende Wurzeln des Erzdruiden"] = {
423840,
},
["Tiefgrünes Verwunden"] = {
423842,
429798,
},
["[DNT] Nymue RP Approach"] = {
423855,
},
["Jump Dash Keybound Override"] = {
423859,
},
["Wissen der Zeitwege"] = {
423860,
471543,
1229052,
1258529,
1269517,
},
["Meister der Zeitwege"] = {
423861,
471544,
1229050,
1258528,
1269518,
},
["Freundsprungverteidiger"] = {
423865,
},
["Set Health 80%, No Regen - Self [DNT]"] = {
423866,
},
["Blühender Traumhirsch"] = {
423871,
},
["Cleanup After Cutscene TTT [DNT]"] = {
423872,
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
423895,
},
["Ansteckender Wirbel"] = {
423879,
},
["Hüter des Frühlings"] = {
423880,
423881,
},
["Overload Test Deposit"] = {
423882,
},
["Ihr werdet müde..."] = {
423887,
423889,
431391,
},
["Mondtraumhirsch"] = {
423891,
},
["[DNT] Gotcha!"] = {
423892,
423922,
},
["Kleines Licht"] = {
423901,
},
["Winterstand"] = {
423902,
423903,
},
["Tanzende Traumblüten"] = {
423905,
423906,
},
["Großer Sprung (Front, groß)"] = {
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
["Moraghs Lieblingsstein"] = {
423920,
423932,
},
["Oris tiefgrüne Feder"] = {
423921,
424141,
},
["Reißzahn der rasenden Nachtkralle"] = {
423923,
423925,
},
["Rune der Umbramähne"] = {
423926,
424173,
424175,
424177,
},
["Eine Prise Traummagie"] = {
423927,
},
["Both _QID76389/76398 Complete [DNT]"] = {
423928,
},
["_QID76398 Complete Spell [DNT]"] = {
423929,
},
["Wachspfütze"] = {
423931,
423934,
},
["10.2.0 [VCO] Frozen Area Decal - IGC"] = {
423938,
},
["Weberkleber"] = {
423940,
},
["Giftpeitsche"] = {
423941,
1299188,
},
["Großer Sprung (Front, groß, Sonstiges)"] = {
423943,
},
["Großer Sprung (Front, groß, Bereich)"] = {
423944,
},
["[DNT] Remove Auras"] = {
423946,
},
["Ausgefranstes Traumlaub teilen"] = {
423947,
},
["[DNT] Deputize Player - Leatherworking"] = {
423948,
423962,
},
["Feuerwerk reiten"] = {
423949,
423955,
424049,
},
["Großer Sprung (Front, gerade)"] = {
423950,
},
["Großer Sprung (Front, Fehlzündung)"] = {
423952,
},
["[DNT] Deputize Player - Enchanting"] = {
423961,
423977,
},
["Zwielichteinsiedler"] = {
423963,
},
["Kill Credit for Gnarlroot [DNT]"] = {
423964,
},
["Ausgefranstes Traumlaub"] = {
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
["Schattenbund"] = {
423972,
424931,
424946,
424947,
429906,
},
["Straffe Schattenbindung"] = {
423973,
423974,
424812,
424830,
424832,
424843,
424844,
},
["Lodernde Schattenflamme"] = {
423975,
462216,
462219,
462220,
},
["Shalasars Notizen teilen"] = {
423976,
},
["Lernkumpel: Leuchtende Ascheflocke"] = {
423978,
},
["Q aufräumen"] = {
423984,
432386,
},
["Q sperren"] = {
423987,
},
["'Q verstecken' abbrechen"] = {
423988,
},
["Menü Episch Q"] = {
423989,
},
["Menü Selten Q"] = {
423990,
},
["Menü Gewöhnlich Q"] = {
423991,
},
["Stoßansturm"] = {
423992,
},
["Traumausstoß"] = {
423993,
423994,
428480,
428481,
},
["[DNT] Infectious Whirl, Other"] = {
423996,
},
["Q beisteuern"] = {
423998,
424001,
},
["[DNT] Hide"] = {
423999,
},
["Sporogenese"] = {
424002,
424003,
424773,
},
["Sporenerschaffung"] = {
424005,
424008,
},
["Runengebundener Feuerlord"] = {
424009,
},
["Channel: Herbalism Loop Cosmetic [DNT]"] = {
424014,
},
["In der Nähe eines Rennrings"] = {
424018,
},
["Flammen-Natur-Kanalisierung"] = {
424020,
},
["Frostiges Feierbanner"] = {
424022,
424023,
},
["Symbiotischer Leuchtsporengriff"] = {
424024,
425065,
425077,
427446,
429135,
},
["[DNT] Sparkle Ring Visual"] = {
424025,
},
["Reittierverwalter"] = {
424026,
},
["Reitflug-Verfolgungsstatus"] = {
424027,
},
["Zeitlose Traumsaat"] = {
424029,
424031,
424042,
},
["Kugel der Macht werfen"] = {
424032,
},
["Massive Kugel der Macht werfen"] = {
424033,
},
["<DNT> Health"] = {
424038,
424040,
},
["Hinterlistige Oberhand"] = {
424044,
},
["Feuerstrahlkanalisierung"] = {
424046,
427970,
427988,
},
["[DNT] Poly Lockout"] = {
424048,
},
["Delikatessenkette"] = {
424051,
},
["Schleier der Schlummereule"] = {
424056,
424408,
},
["Endloses Mondlicht"] = {
424058,
425206,
425217,
425219,
428682,
},
["[DNT]Area Trigger Visuals - Green Column of Light"] = {
424059,
},
["Hinterlistige Oberhand (Zerhäckseln)"] = {
424066,
},
["Menütutorial"] = {
424068,
424098,
424099,
},
["Fystias feuriger Kris"] = {
424073,
424075,
},
["Flammengezeichnet"] = {
424074,
},
["Hinterlistige Oberhand (Klingenwirbel)"] = {
424080,
},
["Hinterlistige Oberhand (Adrenalinrausch)"] = {
424081,
},
["Mimirons Sprungdüsen"] = {
424082,
},
["Sprungdüsenfusion"] = {
424084,
},
["DNT Mimiron's Booster Part"] = {
424085,
},
["Punkte% Gesundheit"] = {
424088,
},
["DNT Lightning Thief Despawn Visual"] = {
424093,
},
["Gegner finden"] = {
424096,
},
["Ensemble: Zeitliche Lasten"] = {
424097,
},
["Befreiung aus der Finsternis"] = {
424100,
},
["10.1.5 Secrets - Toast - Found Clue"] = {
424103,
424232,
},
["Beschleunigte Elanregeneration"] = {
424104,
},
["Wurzel des Feuers"] = {
424105,
424107,
},
["Location Marker Visibility Aura [DNT]"] = {
424109,
},
["Der ewige Mond"] = {
424113,
},
["Cancel Location Marker Visibility Aura [DNT]"] = {
424114,
},
["[DNT] Rooted"] = {
424116,
424121,
},
["Keine verbleibenden Gegner"] = {
424117,
},
["Nexus Point - BLUE ARROW and HEXAGON Marker [DNT]"] = {
424119,
},
["Lichtzombie beschwören"] = {
424122,
425021,
},
["Erinnerung an Ursoc"] = {
424123,
424125,
424273,
424475,
},
["Pfad des Gezeitenjägers"] = {
424142,
},
["WoW Remix: Mists of Pandaria"] = {
424143,
},
["Fyrakkproklamationen"] = {
424150,
},
["Pfad der uralten Schrecken"] = {
424153,
},
["Smaragdtrance"] = {
424155,
424402,
},
["Erinnerung an L'ghorek"] = {
424157,
424158,
424231,
},
["Rasante Schläge"] = {
424161,
},
["Pfad des Alptraumfürsten"] = {
424163,
},
["Eiskalte Wut"] = {
424165,
},
["Minenlore der Irdenen fahren"] = {
424166,
424383,
},
["Pfad des Herzensfluchs"] = {
424167,
},
["NOODLING NOT FINAL - Summon Artifact Bunny 1 [DNT]"] = {
424171,
},
["NOODLING NOT FINAL - Maintain Artifact Bunny 1 [DNT]"] = {
424172,
},
["Sturmeruption"] = {
424174,
},
["Uralter Einschlag"] = {
424176,
},
["Pfad des goldenen Grabs"] = {
424187,
},
["Restraining Ancient - Right Hand [DNT]"] = {
424188,
1286051,
},
["Pfad der verzerrten Zeit"] = {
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
["Speer der Wildnis"] = {
424213,
424214,
},
["Segen von L'ghorek"] = {
424215,
424216,
},
["Verbrennender Zorn"] = {
424218,
424221,
424222,
},
["Fruchtsaft anwenden"] = {
424219,
},
["Schattenflammenbarriere"] = {
424224,
424226,
},
["Eine Prise Traummagie: Traumhirsch"] = {
424228,
},
["Falsches Abbild"] = {
424229,
},
["Richtiges Abbild"] = {
424230,
},
["Kauterisierte Explosion"] = {
424233,
424255,
},
["Ensemble: Zeitliche Lasten (B)"] = {
424247,
},
["Schlüsselsteinkarte festlegen: Thron der Gezeiten"] = {
424249,
},
["[DNT] Trigger Despawn - Cultist and Self"] = {
424257,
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
["Eine Prise Traummagie: Runenbär"] = {
424272,
},
["Eine Prise Traummagie: Farnkralle"] = {
424274,
},
["Eine Prise Traummagie: Traumsäbler"] = {
424275,
},
["Eine Prise Traummagie: Traumkralle"] = {
424276,
},
["Freier Fall"] = {
424277,
},
["PvP Rune Feather Visual (New)"] = {
424279,
},
["Traumkrallenrettung"] = {
424281,
},
["[DNT] Summon Sabertooth"] = {
424282,
},
["Passive"] = {
424283,
},
["Sengender Zorn"] = {
424285,
},
["[DNT] Ballista Handles"] = {
424286,
},
["Vorsehung"] = {
424293,
},
["Balliste schieben"] = {
424294,
},
["[DNT] Push the Ballista - +1 Stack"] = {
424295,
},
["[DNT] Push the Ballista - -1 Stack"] = {
424296,
},
["Henris warmer Mantel"] = {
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
["Hungernde Schattenflamme"] = {
424320,
424324,
},
["Explosive Flamme"] = {
424322,
426770,
426773,
426779,
469604,
},
["Schicksalsweber"] = {
424325,
443374,
443568,
1219422,
1240695,
},
["Throw Wax [DNT]"] = {
424330,
},
["Arkane Artillerie"] = {
424331,
424624,
},
["Consecrating Light [DNT]"] = {
424332,
},
["Rostige Minenlore"] = {
424333,
424335,
},
["Arkane Batterie"] = {
424334,
1218253,
1218256,
},
["Kill Credit for Elderbranch [DNT]"] = {
424337,
},
["Sack mit Krallenleckerlis"] = {
424341,
},
["Kill Credit for Cloudsong [DNT]"] = {
424349,
},
["[DNT] Freeze Thomas Guardian"] = {
424351,
},
["Schreckensfeuerbeschuss"] = {
424352,
424355,
424366,
426106,
426108,
},
["[DNT] Clear Warden Aura"] = {
424356,
},
["[DNT] Spawn Area Trigger"] = {
424360,
441639,
456069,
},
["Kill Credit for Shadebough [DNT]"] = {
424365,
},
["BattleRoar>Cower [DNT]"] = {
424374,
},
["Sparring Aura: BattleRoar [DNT]"] = {
424375,
},
["Einfrierender Fluss"] = {
424379,
424384,
},
["Unbändige Ordnung"] = {
424385,
424388,
},
["Wachsausbruchseruption"] = {
424387,
424389,
424393,
424422,
},
["Shadebough Knockback [DNT]"] = {
424390,
},
["Wandernde Flammen"] = {
424391,
424396,
424398,
424415,
424416,
424418,
430285,
430286,
430287,
471953,
471957,
471992,
474731,
1223999,
},
["[DNT] Conifera's Fishing Pole"] = {
424404,
},
["Dornenruferklaue"] = {
424406,
425177,
},
["Unbändige Ordnung(Anderes, Langsam)"] = {
424409,
},
["Unbändige Ordnung(Anderes, Mittel)"] = {
424412,
},
["Unbändige Ordnung(Anderes, Schnell)"] = {
424413,
},
["Unbändige Ordnung(Fangen)"] = {
424417,
},
["Glutdetonation"] = {
424420,
},
["Hervorschnellender Schlag"] = {
424423,
424425,
424426,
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
["Explosives Artefakt"] = {
424444,
433283,
433681,
435478,
},
["[DNT]Suzska Fly to Buri Event Spell"] = {
424452,
},
["Blackout-Verstärkung"] = {
424454,
},
["Glutsturm"] = {
424460,
424462,
424463,
424466,
424467,
454744,
},
["Gezeitenreservoir"] = {
424461,
424464,
},
["Flunkerhorn"] = {
424465,
426751,
426752,
426753,
},
["Bewundererhinterhalt"] = {
424471,
424478,
424483,
},
["[DNT] Q03 Disconnect Protection - Horseman Returns"] = {
424473,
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
["<DNT> Power Essence"] = {
424488,
424831,
},
["Schattenausweiden"] = {
424491,
431297,
},
["Schattenpulver"] = {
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
["Schisma"] = {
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
["Laichbecken"] = {
424522,
424523,
1258343,
1258384,
1258393,
1258396,
},
["Erwachen des Gesandten"] = {
424524,
},
["Rasender Flunker"] = {
424528,
424585,
},
["Hochblumenlieferungen"] = {
424529,
},
["Verhindert statische Aufladung"] = {
424531,
},
["Boshafte Mondbestie"] = {
424534,
424535,
},
["Ungewöhnliche Kräuterlieferungen"] = {
424538,
},
["Drache des drakonischen Gladiators"] = {
424539,
},
["Förmliche Kleidung des Himmelskapitäns"] = {
424542,
},
["[DNT] Disconnect Test - Clones"] = {
424543,
},
["Maskeradengewand des Himmelskapitäns"] = {
424544,
},
["Dream Bolt - Impact [DNT]"] = {
424549,
},
["Ausdünstender Antrieb"] = {
424551,
424560,
},
["Gestankgewalt"] = {
424552,
424555,
},
["Feuerkanalisierungsmeditation"] = {
424559,
},
["Explosive Eichel"] = {
424565,
425245,
},
["Eichel werfen"] = {
424566,
425246,
},
["Korb mit explosiven Eicheln"] = {
424568,
425247,
},
["Paladin Retribution 10.2 Class Set 4pc"] = {
424572,
},
["Unterdrückende Glut"] = {
424579,
},
["Feuriges Wachstum"] = {
424581,
424712,
426207,
427339,
},
["Haftende Asche"] = {
424582,
},
["[DNT] Toy Racing Cleanup"] = {
424583,
},
["Rasende Peitsche"] = {
424584,
1258391,
},
["Kleiner Mond"] = {
424588,
},
["Zornerfüllte Sanktion"] = {
424590,
},
["[DNT] Root 2 Seconds"] = {
424593,
},
["Gunst des Waldes"] = {
424599,
},
["Giftiger Hieb"] = {
424600,
1221948,
1287629,
},
["Braunfelliger stachliger Bakar"] = {
424601,
},
["[DNT] Wall"] = {
424604,
},
["Taivan"] = {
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
["Blubberblasenblasrohr"] = {
424612,
424636,
},
["Matrix verbinden"] = {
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
["Held von Lord Andestrasz"] = {
424668,
},
["Champion von Lord Andestrasz"] = {
424669,
},
["[DNT] Tracing Flourish"] = {
424670,
},
["Geplatzte Blase"] = {
424673,
},
["Wilder Überschuss"] = {
424687,
424822,
424835,
},
["Pilze versorgen"] = {
424688,
424692,
},
["Frucht untersuchen"] = {
424691,
424693,
},
["Serevitlieferungen"] = {
424694,
},
["Drakoniumlieferungen"] = {
424695,
},
["Geist besänftigen"] = {
424702,
},
["Boshafte Stiche"] = {
424704,
424710,
},
["Traumkralle beschwören"] = {
424705,
424707,
},
["Mal von D'ore"] = {
424717,
},
["[DNT] 10.2.0 Mount Unlock - Druidic Totem - Remove Corrupting Flames"] = {
424722,
},
["Skardynbrut"] = {
424723,
424725,
424758,
424866,
448154,
},
["Gebräu von Fyrakk"] = {
424727,
},
["Betäubter Wurzelpfleger"] = {
424729,
},
["Fruchtsaft extrahieren"] = {
424730,
},
["Kohlenpfanne der Auchenai"] = {
424731,
424733,
},
["Balglieferungen"] = {
424736,
},
["Chaotische Verderbnis"] = {
424737,
424739,
424766,
461976,
462418,
},
["Infektiöse Sporen"] = {
424738,
424741,
424750,
440185,
440187,
},
["[DNT] Summon Daughter BACKUP"] = {
424740,
},
["Schlachtfeldkommandant"] = {
424742,
424840,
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
["Kerzenerhelltes Refugium"] = {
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
["An Ziel befestigen"] = {
424786,
1252094,
},
["Schnapper rufen"] = {
424789,
424790,
},
["Stachelpflaume"] = {
424792,
424802,
424813,
},
["Mondglut"] = {
424793,
424808,
424819,
425796,
},
["Lichtbrechender Strahl"] = {
424795,
424805,
448207,
452738,
464888,
},
["Angesengte Hirschkuh"] = {
424796,
},
["Chaotische Verwundbarkeit"] = {
424797,
},
["Aufgeblähte Eruption"] = {
424798,
},
["Instabile Aufblähung"] = {
424801,
},
["Fiery Metamorphosis - PUBLIC - do not display auras [DNT]"] = {
424806,
},
["Stofflieferungen"] = {
424810,
},
["Wachs tragen"] = {
424814,
},
["Kollision bei hoher Geschwindigkeit"] = {
424815,
424817,
424818,
424821,
},
["Wachs werfen"] = {
424816,
450330,
},
["Nahrungslieferungen"] = {
424823,
},
["Brandfedern"] = {
424825,
},
["Brandfeder"] = {
424826,
424827,
424828,
424829,
},
["Peinigende Erinnerungen"] = {
424833,
},
["Spawn Bosses [DNT]"] = {
424834,
},
["Cosmetic Aura: Dragons 1 [DNT]"] = {
424839,
},
["Haltespulenbindung"] = {
424845,
424917,
},
["Traumfresser"] = {
424846,
},
["Visionen des Jenseits"] = {
424847,
426515,
427403,
},
["Wildeste Träume"] = {
424848,
425243,
},
["Dämonischer Schrecken"] = {
424849,
},
["Verheerende Träume"] = {
424850,
427407,
},
["Elementare Weissagung"] = {
424851,
},
["Kolossale Erhabenheit"] = {
424852,
},
["Kalimdors Hartnäckigkeit"] = {
424853,
},
["Traumbergung"] = {
424854,
425127,
},
["Unterweltträume"] = {
424855,
},
["Hastig gestapelte Vorräte"] = {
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
["Luftiges Traumgrün"] = {
424871,
},
["Khaz'goritlieferungen"] = {
424876,
},
["Dreifach gewürzte Schnecke"] = {
424877,
},
["Erdzerschmetterer"] = {
424879,
448218,
448220,
},
["Tierhautlieferungen"] = {
424881,
},
["Cart Ride Dummy Aura [DNT]"] = {
424882,
428805,
428806,
428807,
428815,
},
["Rankenspeer"] = {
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
["Inselfinnenschwertfischlieferung"] = {
424899,
},
["Spawn Spell - Monster Bunny 2 [DNT]"] = {
424900,
427034,
427207,
},
["Strikte Haltespule"] = {
424902,
},
["Instabiler Stachel"] = {
424903,
424908,
424909,
448195,
452161,
},
["Geliebt"] = {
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
["Schattenflammenbombe"] = {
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
["Herzhafte Suppe"] = {
424927,
},
["Riddle H Correct [DNT]"] = {
424929,
},
["Cosmetic Aura: FISH [DNT]"] = {
424938,
},
["Obst fallen lassen"] = {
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
["Ein-Drache-Armee"] = {
424955,
},
["Verzauberte Kerze"] = {
424956,
438363,
},
["Realität zermalmen"] = {
424958,
425113,
451843,
451868,
},
["Dorngeist"] = {
424965,
},
["Wind der Unweisheit"] = {
424974,
},
["Traumtaktiken"] = {
424975,
},
["Merithras Schutz"] = {
424985,
},
["Umgeben von Flammen"] = {
424986,
},
["Keine"] = {
424987,
},
["[DNT]Mellek Energy"] = {
424995,
},
["[DNT]Mellek Power Bar Color"] = {
424996,
},
["Suche nach Traumsaat einstellen"] = {
425000,
},
["[DNT]Summon Light Zombie Ping"] = {
425019,
},
["Wiederhergestelltes Traumlaub"] = {
425023,
425024,
},
["Rasender Ausbruch"] = {
425025,
},
["Feurige Raserei"] = {
425033,
425034,
},
["Suche nach Verbündeten"] = {
425036,
},
["Verschlungener Schlag"] = {
425038,
425039,
426147,
426154,
},
["Fäulniswellensalve"] = {
425040,
448276,
},
["faerie knock up [DNT]"] = {
425041,
},
["Sporenwelle"] = {
425042,
},
["Velens Zuflucht"] = {
425046,
425049,
1240363,
},
["Dunkle Gravitation"] = {
425048,
425052,
426160,
},
["Schlafliedenthusiast"] = {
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
["Schattengeladener Schmetterer"] = {
425062,
},
["[DNT] 10.2.0 Mount Unlock - All Stages - 120 Hours"] = {
425064,
},
["Wachs herstellen"] = {
425076,
425331,
428231,
443864,
443869,
},
["Wachs"] = {
425084,
},
["Cosmetic Aura: TREE  [DNT]"] = {
425086,
},
["Von Q'onzu getragen"] = {
425087,
},
["Schattenflammenrückstände"] = {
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
["Obstwurf"] = {
425115,
},
["Meine Kerze!"] = {
425116,
438654,
},
["Saatsperrfeuer"] = {
425117,
425118,
},
["Wachsbrut"] = {
425123,
443872,
},
["Transform into sprite [DNT]"] = {
425125,
},
["Q'onzus Feenfeder"] = {
425126,
},
["Kürzlich wiederverwertet"] = {
425128,
},
["Abbild des Eindringlings"] = {
425129,
},
["Cosmetic - Q'onzu Disappear [DNT]"] = {
425130,
},
["Sippenflamme"] = {
425132,
425134,
425144,
},
["Gelöstes Element zurückgeben"] = {
425135,
},
["Test WS Replacement"] = {
425150,
},
["Elektrisierendes Brüllen"] = {
425152,
},
["Boshafter Brand"] = {
425154,
425180,
},
["Strahlender Brand"] = {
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
["Eigenteleportation"] = {
425175,
},
["[DNT ]Moonkin Jump Cancel All"] = {
425192,
},
["Der beste Webrahmen"] = {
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
["Erweckte Stabilität"] = {
425240,
425244,
425248,
426924,
426927,
426928,
},
["Instabiles Feuer"] = {
425241,
},
["Portal zum Smaragdgrünen Traum"] = {
425242,
},
["Schlummereule"] = {
425250,
},
["Vertrag: Traumwächter"] = {
425263,
425305,
425306,
425308,
},
["Fel Effects [DNT]"] = {
425278,
},
["Axt-Messerhaltung"] = {
425282,
},
["Axt-Schwerthaltung"] = {
425283,
},
["Kerze herstellen"] = {
425288,
425289,
},
["Verbrannte Träume"] = {
425298,
425299,
},
["Pilzplosion"] = {
425315,
425318,
425319,
1241213,
},
["Kerzensaft"] = {
425324,
425328,
428230,
443870,
},
["Blühender Launendrache"] = {
425338,
},
["[DNT] Dream Surge Diminishing Returns Reset"] = {
425342,
},
["Fyr'alaths Flamme"] = {
425345,
428960,
428961,
429014,
430442,
431300,
431301,
431302,
},
["Wurzeln von Amirdrassil"] = {
425346,
432427,
432428,
},
["Bon-Bombe!"] = {
425347,
},
["Traumteam"] = {
425360,
425361,
425362,
425389,
},
["Kauterisierendes Feuer"] = {
425363,
},
["Treant erschaffen"] = {
425369,
},
["[DNT] Sleepy Sheep Kill Credit"] = {
425371,
},
["Pyroklasmisches Anspringen"] = {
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
["Lodernder Puls"] = {
425381,
425384,
},
["[DNT] Give players stuff for Seed Planting"] = {
425383,
},
["[DNT] Rambleshire Training Aura"] = {
425387,
},
["Infernoherz"] = {
425388,
425390,
},
["Flammeneruptionen"] = {
425392,
425395,
425396,
430040,
},
["Auslöschender Atemzug"] = {
425394,
425459,
},
["O.D.I.E.s Fernsteuerung"] = {
425399,
428367,
430206,
430227,
},
["Traumdornen"] = {
425402,
425407,
},
["Guardian Despawn Ping [DNT]"] = {
425404,
425405,
},
["Wolfsgeistwächter"] = {
425406,
425408,
},
["[DNT] Channel to De-Energize Object"] = {
425409,
},
["[DNT] Teleport to superbloom"] = {
425411,
},
["Kriecherdrache des tiefgrünen Gladiators"] = {
425416,
},
["Harzbeschichtung"] = {
425420,
},
["Panthergeistwächter"] = {
425426,
425427,
},
["Geflügelter Geistwächter"] = {
425432,
425434,
},
["Sengende Ranken"] = {
425437,
},
["[DNT] Abominable Crush Target Visual"] = {
425439,
},
["Lodernde Dornen"] = {
425441,
425448,
426203,
426206,
426209,
},
["Unteroffizier Quaker"] = {
425454,
},
["Blütensturm"] = {
425455,
425456,
425457,
1259716,
},
["Besudeltes Herz"] = {
425461,
},
["Bedürftig"] = {
425471,
},
["Traumsegen"] = {
425478,
425479,
426309,
429709,
},
["Dunkelglut"] = {
425484,
426375,
},
["Stark parfümiert"] = {
425488,
},
["[DNT] Reveal Yourself!"] = {
425490,
},
["[DNT] Go away!"] = {
425491,
},
["Höllenbestienschlund"] = {
425492,
425494,
429672,
},
["Entengestalt"] = {
425493,
},
["In die Ecke gedrängte Aggression"] = {
425495,
425496,
},
["Schnell wachsender Samen"] = {
425503,
},
["[DNT] Rambleshire Training Aura 2"] = {
425505,
},
["Durchtrennte Glut"] = {
425509,
},
["Idle Ping [DNT]"] = {
425511,
},
["Traumschlag"] = {
425516,
},
["Leidenschaft"] = {
425517,
},
["Errettung des Lichts"] = {
425518,
431562,
433674,
433732,
},
["[DNT] Spawn a Smelly"] = {
425523,
},
["Wirbelnder Feuersturm"] = {
425527,
425530,
429707,
},
["Traumerschöpfung"] = {
425531,
},
["Melsysras dringende Nachricht"] = {
425532,
},
["Feuriger Biss"] = {
425534,
},
["[DNT] Clean-up"] = {
425535,
},
["Maulwurfraserei"] = {
425536,
},
["Erholung des Winds"] = {
425537,
425663,
},
["Schnelles Kratzen"] = {
425539,
},
["Schwerer Traumschlag"] = {
425540,
},
["Maintain Aura: Melsysra [DNT]"] = {
425542,
},
["[DNT] Recently Smelled"] = {
425543,
},
["Die Heilige Flamme"] = {
425544,
},
["Protective Ward [DNT]"] = {
425545,
},
["Angegriffen"] = {
425546,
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
["Katastrophales Knabbern"] = {
425561,
427929,
},
["[DNT] Ultimate Solve Warning"] = {
425566,
},
["Hassmauer"] = {
425571,
},
["Verweilender Brand"] = {
425574,
425575,
},
["Leuchtbombe"] = {
425576,
425592,
425602,
425607,
425652,
433135,
},
["Wachs sammeln"] = {
425577,
},
["Nährende Präsenz"] = {
425579,
425707,
425849,
425850,
425851,
},
["[DNT] Summon Ice Patch"] = {
425583,
},
["Insigne der Traumwächter"] = {
425586,
425587,
425588,
425590,
429240,
},
["Nachtschlag"] = {
425594,
},
["[DNT] Cosmetic - Runebear Wear Glasses"] = {
425599,
},
["Left Beam [DNT]"] = {
425605,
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
["Bon-Bomben los!"] = {
425641,
},
["[DNT] Get Bombs"] = {
425642,
},
["Verdammniswurzeln"] = {
425648,
425659,
425660,
},
["Schotling-Toxin"] = {
425650,
425658,
},
["Gefallene Feder"] = {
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
["Schattenflammen-Peitschenrakete"] = {
425664,
},
["Totem bereit!"] = {
425665,
},
["Remove Corpse"] = {
425666,
},
["Roskas Totem beschwören"] = {
425667,
},
["Right Beam [DNT]"] = {
425670,
},
["Runes [DNT]"] = {
425675,
},
["Scheue Umbraklaue beschwören"] = {
425678,
},
["Scheue Eisenschnabelumbraklaue beschwören"] = {
425679,
},
["Scheue Traumkralle beschwören"] = {
425680,
},
["Scheuen Borstenpetz beschwören"] = {
425682,
},
["Scheuen Dornenhautborstenpetz beschwören"] = {
425683,
},
["Scheuen Traumsäbler beschwören"] = {
425684,
},
["Scheuen Hainhirsch beschwören"] = {
425687,
},
["Scheuen Mondfangtraumsäbler beschwören"] = {
425688,
},
["Scheuen Schnellhufhainhirsch beschwören"] = {
425689,
},
["Wiege der Natur"] = {
425693,
},
["[DNT] Look Normal"] = {
425696,
},
["Dream Dissolve Out and In"] = {
425699,
},
["Ereignisverfolger"] = {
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
["Schattenflammenpeitsche"] = {
425701,
},
["Arkanschlaghagel"] = {
425706,
},
["Aufsteigende Manie"] = {
425709,
},
["Aschenverfall"] = {
425719,
425721,
},
["Spawn Crystals [DNT]"] = {
425731,
},
["Sehr müde"] = {
425739,
},
["Verloren in der Dunkelheit"] = {
425751,
},
["Schillernde eingelegte Drachenfrucht"] = {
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
["Geschenk der Schattenmimik"] = {
425769,
425775,
},
["Gealterte Weisheit"] = {
425770,
},
["'Kräfte sammeln' auf Aktionsleiste legen"] = {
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
["Speichershader"] = {
425788,
},
["Scheues blühendes Stachelfell beschwören"] = {
425792,
},
["Verhüllung des Beschützers"] = {
425795,
},
["Scheuen tiefgrünen Hainwächter beschwören"] = {
425799,
},
["Umhüllendes Inferno"] = {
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
["Lichtflasche"] = {
425813,
},
["Summon Dark Entity [DNT]"] = {
425814,
},
["Lodernde Pollen"] = {
425816,
},
["Flammendes Harz"] = {
425819,
425820,
},
["Pollenbrand"] = {
425821,
},
["Dunkelheit naht"] = {
425825,
449667,
451026,
451032,
453859,
},
["Zornige Schläge"] = {
425830,
},
["Transmurkifikationsbasis"] = {
425837,
},
["Glühende Essenz"] = {
425838,
426327,
430170,
},
["[DND] Summon Magical Monument"] = {
425839,
},
["Bootsfahrt - Ausblenden"] = {
425840,
425981,
},
["[DND] Magical Murloc Monument"] = {
425843,
},
["Murkmorphiert"] = {
425846,
},
["Atem des Traumes"] = {
425847,
},
["Wave Phase [DNT]"] = {
425852,
},
["Spawn Wave 1 [DNT]"] = {
425855,
},
["Zehren im Dunkel"] = {
425875,
},
["Flag Account Tracking Quest"] = {
425878,
},
["Suchendes Inferno"] = {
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
["Entfachendes Gewächs"] = {
425888,
425889,
425890,
428636,
430020,
},
["Vantusrune: Knorrenwurzel"] = {
425896,
425905,
425917,
425925,
425934,
425943,
},
["Vantusrune: Igira die Grausame"] = {
425897,
425906,
425918,
425926,
425935,
425944,
},
["Vantusrune: Volcoross"] = {
425898,
425907,
425919,
425927,
425936,
425945,
},
["Vantusrune: Rat der Träume"] = {
425899,
425908,
425920,
425928,
425937,
425946,
},
["Vantusrune: Larodar"] = {
425900,
425909,
425921,
425929,
},
["Vantusrune: Tindral Raschweise"] = {
425901,
425912,
425923,
425932,
425941,
425948,
},
["Vantusrune: Glimmeron"] = {
425902,
425911,
425931,
425940,
425950,
425951,
},
["Vantusrune: Fyrakk der Lodernde"] = {
425903,
425913,
425924,
425933,
425942,
425949,
},
["Vantusrune: Nymue"] = {
425904,
425910,
425922,
425930,
},
["Vantusrune: Amirdrassil, Hoffnung des Traums"] = {
425914,
425915,
425916,
425954,
},
["Vantusrune: Larodar, Bewahrer der Flamme"] = {
425938,
425947,
},
["Vantusrune: Nymue, Weberin des Kreises"] = {
425939,
},
["[DNT] Reverse cast ring visual"] = {
425952,
},
["Gerettetes Jungtier"] = {
425953,
428261,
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
["Buch der Stärkung"] = {
425968,
},
["Naturblitz"] = {
425970,
},
["[DNT] I'm on a Bird"] = {
425976,
429421,
},
["[DNT] Ping Bird"] = {
425979,
},
["Standarte der tiefgrünen Legende"] = {
425994,
},
["Verstärkung wiederhallender Ephemera"] = {
425996,
},
["Friedensblumenschlummer"] = {
426001,
},
["Cleansed Dream Spirit"] = {
426009,
},
["Lebensriss"] = {
426017,
426032,
426056,
429174,
},
["Rennzeiten: Ysera-Einladungsturnier"] = {
426026,
},
["Rennzeiten: Qualmende Querele"] = {
426027,
},
["Rennzeiten: Grünliche Gaudi"] = {
426028,
},
["Rennzeiten: Uferumkehr"] = {
426029,
},
["Rennzeiten: Baumkronenbagatelle"] = {
426030,
},
["Rennzeiten: Smaragdspaziergang"] = {
426031,
},
["Träumerei"] = {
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
["Nicht sie selbst"] = {
426057,
},
["Velen Beam [DNT]"] = {
426058,
},
["Hatuun Beam [DNT]"] = {
426059,
},
["Blaulu"] = {
426060,
},
["Toxisches Aroma"] = {
426071,
},
["Sir Waxbeard/Mole Copy Damage Aura [DNT]"] = {
426073,
},
["Mal der schlafenden Schlummereule"] = {
426075,
},
["Aiding the Accord - Superbloom - Quest Complete [DNT]"] = {
426077,
},
["Aiding the Accord - Emerald Bounty - Quest Complete [DNT]"] = {
426078,
},
["Toxinsalve"] = {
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
["Klinge zurückrufen"] = {
426113,
},
["Verdrehte Klinge"] = {
426114,
426253,
427430,
},
["Dämonisch Manisch"] = {
426115,
},
["[DNT] Sleepy Sheep Charged"] = {
426118,
},
["[DNT] Ping Ducks"] = {
426120,
436279,
},
["Teleport: Dämmerung des Ewigen"] = {
426121,
},
["Schlüsselsteinkarte festlegen: Dämmerung des Ewigen: Galakronds Sturz"] = {
426122,
},
["Schlüsselsteinkarte festlegen: Dämmerung des Ewigen: Murozonds Erhebung"] = {
426123,
},
["[DNT] Weapon Visual Cosmetic Aura"] = {
426124,
},
["Dunkellicht"] = {
426127,
426152,
},
["Teleport: Thron der Gezeiten"] = {
426132,
426464,
},
["Druid of the Flame - Flamethrower"] = {
426134,
},
["Traumgeborener Skarabäus"] = {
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
["Paranoider Verstand"] = {
426145,
},
["Traumhuf"] = {
426148,
},
["[DNT] Face Dest Top Down"] = {
426151,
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
["Test: Zieldeckungszauber"] = {
426170,
},
["Chaotische Explosion"] = {
426171,
1223238,
},
["Erstellt ein Mal der schlafenden Schlummereule"] = {
426172,
},
["[DNT ]Play Conversation"] = {
426177,
},
["Vorsichtiges Pflücken von Federn"] = {
426183,
},
["Schläfchen"] = {
426187,
466728,
},
["Schlummers"] = {
426193,
},
["Statue Shrine Visual"] = {
426204,
},
["Kürzlich wiederbelebt"] = {
426208,
465627,
},
["Lebensfluss"] = {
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
["Lodernde Vereinigung"] = {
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
["Pyroverprügeln"] = {
426259,
426260,
},
["Unablässige Flamme"] = {
426261,
426265,
440625,
},
["Larodars feurige Träumereien"] = {
426262,
},
["Chi-Ji, der Rote Kranich"] = {
426268,
437072,
437108,
},
["Kürzlich gepflückt"] = {
426272,
},
["Gezeiten von Kul Tiras"] = {
426274,
},
["Einhändiger Schwitzkasten"] = {
426275,
426277,
426278,
426619,
440490,
443781,
448026,
},
["Wildsegen von Zandalar"] = {
426276,
},
["Geflüster aus Nordend"] = {
426279,
},
["Licht der Östlichen Königreiche"] = {
426280,
},
["Spuren des Nachtbrunnens"] = {
426281,
},
["Gewürzmeister der Pandaren"] = {
426282,
},
["Finale Wunde"] = {
426284,
},
["Glimmerons Größenwahn"] = {
426288,
},
["Feuerleine"] = {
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
["Leerenansteckung"] = {
426308,
426314,
},
["Träumende Quintessenz"] = {
426312,
},
["Kal'andu"] = {
426319,
},
["Erholsame Dornenranken"] = {
426321,
},
["Kräftigende Dornenranken"] = {
426322,
},
["Aktive Rune"] = {
426323,
426330,
},
["Feder der Freundschaft"] = {
426328,
},
["Gedeihender Traumhelm"] = {
426332,
426386,
},
["Party Visible [DNT]"] = {
426333,
},
["Mal der Umbramähne"] = {
426335,
},
["Löschen!"] = {
426337,
426342,
},
["Igiras grausamer Nachtmahr"] = {
426339,
},
["[DNT] Gossip Ping"] = {
426340,
},
["Tindrons Vogelvorstellung"] = {
426341,
},
["Samchen"] = {
426343,
},
["Kontrollierte Explosion"] = {
426344,
},
["Finsterer Fluch"] = {
426352,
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
426360,
443037,
},
["TEST - Totem mit schneller KI-Abklingzeitrate"] = {
426363,
},
["Kalte Dunkelheit"] = {
426365,
},
["[dnt] spawn visuals"] = {
426367,
},
["Schwarzfeuerspalt"] = {
426368,
426369,
426370,
426371,
426373,
426374,
426392,
},
["Festliche Socken"] = {
426377,
426379,
},
["Weggeworfener Parfümflakon"] = {
426380,
},
["Verdächtige Kiste untersuchen"] = {
426381,
},
["[DNT] Toxic Visual"] = {
426383,
},
["Schützende Wurzeln"] = {
426385,
},
["Versengender Stacheldorn"] = {
426387,
427160,
},
["Schlummernder Traum"] = {
426388,
426603,
},
["Gedeihender Traum"] = {
426391,
426409,
426411,
426412,
},
["Torchsnarl Target [DNT]"] = {
426395,
426396,
},
["Feurige Metamorphose"] = {
426398,
429143,
},
["Dornenexplosion"] = {
426405,
},
["Steinsalve"] = {
426407,
426408,
426417,
},
["Teleport: Der Immergrüne Flor"] = {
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
["Angeben"] = {
426423,
426479,
449231,
},
["In den Traum projizieren"] = {
426425,
426430,
427282,
427284,
429712,
429722,
},
["Mal des immergrünen Traumsäblers"] = {
426426,
},
["Traumportal"] = {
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
["Bewohner der Flamme"] = {
426431,
426486,
},
["Auf brennenden Schwingen"] = {
426432,
426480,
426481,
},
["Tiefgrüne Leine"] = {
426434,
426468,
426474,
426552,
426554,
},
["[DNT] Rambleshire Durzan Interaction"] = {
426435,
},
["Koboldleutnant, Schadensverringerung durch Leutnant"] = {
426436,
},
["Cosmetic - Fire (with Sound) - Small"] = {
426437,
},
["Verbesserte Massenbannung"] = {
426438,
},
["Mal der zobelschwarzen Traumkralle"] = {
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
["Dornenexplosionserholung"] = {
426450,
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
["Q'onzu Cave Name Override [DNT]"] = {
426471,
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
["Überladene Rune"] = {
426484,
},
["Mondgesegnete Klaue"] = {
426485,
},
["[DNT] Tracking Quest: Draenei Heritage"] = {
426497,
},
["[DNT] Send Local Event"] = {
426499,
430757,
},
["Knorrige Wurzeln"] = {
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
["Feuergeisttest"] = {
426528,
},
["Feuergespräch"] = {
426531,
426533,
426538,
429067,
429083,
429496,
},
["Peitscher erschaffen"] = {
426532,
},
["Sengende Qual"] = {
426535,
},
["Schnäuzchen"] = {
426539,
},
["Elmer"] = {
426540,
},
["[DNT] Show Gossip Ping"] = {
426542,
},
["Pinia"] = {
426544,
},
["Juniper"] = {
426545,
},
["Teleport to Q'onzu [DNT]"] = {
426546,
},
["Glühende Dornenranke"] = {
426548,
426616,
426617,
},
["[DNT] Music Aura"] = {
426550,
},
["Vernichtende Flamme"] = {
426553,
426564,
},
["Warnsignale"] = {
426555,
},
["Gratisprobe!"] = {
426556,
},
["Glutbräumet"] = {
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
["Vergängliche Bande"] = {
426563,
},
["IN FLAMMEN!"] = {
426565,
},
["Natürliche Kraft"] = {
426568,
},
["Schmerz von Lukou"] = {
426572,
},
["Leine finden"] = {
426573,
},
["Setzlingheilmittel"] = {
426575,
},
["Geschmolzene Aufladung"] = {
426578,
},
["Vergiftende Explosion"] = {
426581,
},
["Betäubendes Geheimnis"] = {
426588,
},
["Gefräßige Galle"] = {
426590,
},
["Schattenkunst"] = {
426594,
},
["[DNT] Heart Fireworks"] = {
426610,
},
["[DNT]Fire Beam Area Trigger Check"] = {
426615,
},
["Kriechersturmangriff"] = {
426618,
428291,
},
["Ersatzholostein"] = {
426620,
426621,
426622,
},
["Dankbarkeit des Setzlings"] = {
426624,
426631,
},
["Starkarm"] = {
426628,
426632,
},
["[DNT] Face Dest Client Cast Spell Aura"] = {
426634,
},
["Romantischer Ausflug"] = {
426636,
},
["Spannender Ausflug"] = {
426637,
},
["Entspannender Ausflug"] = {
426638,
},
["Qualmender Treantsetzling"] = {
426642,
427177,
},
["Säuresperrfeuer"] = {
426645,
426727,
432393,
432394,
},
["[DNT] Flower Kill Credit"] = {
426646,
},
["Bester Freund von Pip"] = {
426647,
},
["Gesangsstab des Kranichs"] = {
426648,
},
["Ausflug in die Grizzlyhügel"] = {
426654,
},
["Hilfreicher Irrwisch"] = {
426658,
},
["Klingenkiefer"] = {
426659,
426660,
},
["[DNT] Flower Cleanup"] = {
426661,
},
["[DNT] Flower Random Encounters"] = {
426665,
},
["Kältesträhne"] = {
426666,
427272,
},
["Wildpilze"] = {
426669,
429680,
},
["[DNT] Summon Norana Morninglight"] = {
426671,
},
["Bester Freund von Urctos"] = {
426672,
},
["Elektrische Kiefer"] = {
426673,
426675,
426681,
448002,
},
["Bester Freund von Aerwynn"] = {
426676,
},
["Kerzenflammenblitz"] = {
426677,
},
["Eulenpfosten"] = {
426679,
},
["Rinde von Amirdrassil"] = {
426680,
},
["Kobold Lt Ping [DNT]"] = {
426682,
},
["Flüchtiger Blitz"] = {
426684,
426685,
},
["Flüchtiger Spritzer"] = {
426689,
},
["Lebendigkeit"] = {
426702,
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
["Neugieriges Kleintier"] = {
426709,
427314,
},
["Das war keine Blume!"] = {
426711,
},
["Kollabierende Finsternis"] = {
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
["Naz'jar Spiritmender Cosmetics"] = {
426728,
},
["Traumwächteremblem"] = {
426729,
427475,
427623,
428818,
428836,
428839,
428890,
428980,
428982,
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
["Dungeonunterstützung"] = {
426756,
},
["Geliehene Kamera"] = {
426767,
426769,
},
["Foto schießen"] = {
426772,
1283401,
},
["Naz'jar Tempest Witch Cosmetics"] = {
426774,
},
["Schattenhafter Verfall"] = {
426787,
426793,
451101,
451102,
},
["Topf zerstört"] = {
426799,
426856,
426857,
},
["10.2 Raid - Dream - Critter - Firelands Moth - JZM"] = {
426807,
},
["Replizierende Sporen"] = {
426809,
},
["Gabe des Urctos"] = {
426810,
432329,
},
["Schattenflammenverderbnis"] = {
426815,
},
["Harmlose Blume"] = {
426817,
},
["PH.Melee spell"] = {
426818,
},
["Ringelschlangengötze"] = {
426827,
426840,
427056,
427057,
427058,
},
["Reichweite"] = {
426828,
426829,
426830,
},
["Heilsturzsense"] = {
426838,
426839,
429417,
429419,
432470,
},
["Kalte Fusion"] = {
426845,
426846,
426849,
},
["Luftschleuse"] = {
426853,
460685,
462053,
1246744,
},
["Natursalve"] = {
426854,
428995,
},
["Qualmendes Fleisch"] = {
426858,
},
["Ausflug nach Nagrand"] = {
426859,
},
["Void earth elemental Cosmetic"] = {
426862,
},
["Flammenstreuerzersetzung"] = {
426864,
426867,
426868,
426870,
},
["Superrausch"] = {
426875,
426876,
},
["Greenstone Stalactite (DNT)"] = {
426877,
},
["Wachsträger"] = {
426879,
426885,
},
["Umbralumwandlung"] = {
426880,
},
["[DNT] Gift Delivery"] = {
426881,
},
["Glimmender Beutel mit Traumwappen des Drachen"] = {
426882,
},
["Bonk!"] = {
426883,
432135,
456823,
1233209,
},
["Ausflug nach Feralas"] = {
426886,
},
["Lichtfresser"] = {
426887,
1301317,
1301333,
1301334,
1301336,
},
["Zerreißender Stoß"] = {
426890,
},
["Hält eine Kerze"] = {
426892,
426896,
},
["Begrenzende Leere"] = {
426893,
426938,
426968,
},
["Mord"] = {
426895,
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
["Kürzlich eingestimmt auf"] = {
426910,
},
["Brief halten"] = {
426915,
},
["Instabile Luft"] = {
426921,
},
["Buch der Gefallen halten"] = {
426922,
},
["Fischflocken"] = {
426934,
428109,
},
["[DNT] Summon Nae'dra"] = {
426935,
},
["Schimmernde Tasche mit Traumwappen des Wyrms"] = {
426937,
},
["Grüner Strauß mit Traumwappen des Aspekts"] = {
426939,
},
["Wachsstück"] = {
426941,
},
["Zunehmende Düsternis"] = {
426943,
},
["Auffischen"] = {
426948,
},
["Keep Battlefield Active [DNT]"] = {
426949,
},
["Im geheimen Tunnel"] = {
426954,
},
["Springfluttraumkralle"] = {
426955,
},
["Transform: Invisible Stalker + ImmunePC/NPC"] = {
426957,
},
["Gedächtnissteine auflösen"] = {
426959,
426960,
431426,
},
["Traumpartikel beschwören"] = {
426961,
},
["Von Feuer verschlungen"] = {
426962,
426963,
429777,
429778,
429779,
429780,
429783,
429784,
},
["Ring"] = {
426965,
},
["Beutel mit Traumwappen des Drachen"] = {
426966,
},
["Whisper"] = {
426970,
426971,
},
["Raumstörung"] = {
426974,
426982,
},
["Glutfall"] = {
426986,
426989,
1281525,
1281526,
},
["Weinfass tragen"] = {
427003,
},
["[DNT] Sword Trigger"] = {
427004,
},
["Welpen führen"] = {
427006,
1283549,
1283550,
1310790,
1310791,
},
["[DNT] Cosmetic - Intermission FX"] = {
427008,
427019,
},
["[DNT] Puppy Trigger"] = {
427009,
},
["[DNT] Rum Trigger"] = {
427013,
},
["Pips Befehl"] = {
427016,
},
["[DNT] Polymorph Bomb Blocker"] = {
427018,
},
["Traumbarriere"] = {
427021,
},
["Spawn Spell - Artifact Bunny 2[DNT]"] = {
427029,
},
["Schwarmraserei"] = {
427035,
},
["[DNT] Despawn Puppy"] = {
427039,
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
427048,
},
["Yvelyn"] = {
427050,
427051,
427827,
427839,
427845,
},
["Opportunist"] = {
427054,
427055,
436462,
444774,
456120,
},
["[DNT] Ping Current Target"] = {
427060,
},
["Ankh der Reinkarnation"] = {
427064,
427071,
443858,
443988,
},
["Fyr'alaths Umarmung"] = {
427075,
},
["[DNT]Dream Ephemera Infusion Kill Credit"] = {
427077,
},
["Knisternder Quarz"] = {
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
["Snorr"] = {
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
["Seltene Edelsteinlieferungen"] = {
427109,
},
["Traumbinder, Webrahmen des großen Kreises"] = {
427110,
},
["Diamantlieferungen"] = {
427111,
},
["Traumgespinst"] = {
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
["Xena, der wunderliche Schnurrwels"] = {
427125,
427126,
},
["Ensemble: Elegante Oberbekleidung der grünen Drachen"] = {
427129,
},
["Mondfischessenz"] = {
427130,
},
["Verbindung wird hergestellt..."] = {
427132,
427133,
430366,
},
["Sonnenfischessenz"] = {
427134,
},
["Flammenumwandlung"] = {
427135,
},
["Eingestimmter Angler"] = {
427145,
},
["[DNT] Sitting and Fishing"] = {
427146,
},
["Strahlende Ermächtigung"] = {
427147,
427148,
},
["Furchterregende Ermächtigung"] = {
427153,
427154,
},
["Die Finsternis"] = {
427155,
427156,
473435,
},
["Dunkelbrut rufen"] = {
427157,
427158,
},
["Gestaltwandel: Säbelzahn"] = {
427159,
},
["Essenzspleißung"] = {
427161,
427206,
},
["Gestaltwandel: Ohuna"] = {
427162,
},
["Licht kanalisieren"] = {
427167,
1243706,
1243714,
1243718,
1243724,
1243735,
1252131,
1252160,
},
["Gestaltwandel: Schnapper"] = {
427169,
},
["L1 Credit [DNT]"] = {
427171,
},
["Fungusinfiziert"] = {
427172,
442197,
454199,
},
["Wilde Experimente"] = {
427174,
},
["Crystal Beams [DNT]"] = {
427178,
},
["Furcht vor der Düsternis"] = {
427180,
},
["Rush'kah mit Mojo anreichern"] = {
427181,
},
["Thunder Clap Visual Mod"] = {
427183,
},
["Algarischer Alchemistenstein"] = {
427185,
432421,
},
["Gestärkte Macht"] = {
427187,
427192,
},
["Windende Eruption"] = {
427197,
427201,
427204,
429184,
},
["[DNT] Charging Up That Hill Ending"] = {
427198,
},
["Kräftige Winde"] = {
427200,
427202,
427203,
},
["Energie auf 50% setzen"] = {
427210,
},
["Ausweidende Flammen"] = {
427211,
},
["Gebräue neutralisieren"] = {
427214,
},
["Traumfesseln"] = {
427215,
},
["Truggeber"] = {
427222,
},
["Glutblitzsalve"] = {
427223,
427225,
},
["Kraller"] = {
427224,
},
["Sternstreifer"] = {
427226,
},
["Roskas Erdtotem"] = {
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
["Tod durch Ertrinken (dann Erfrieren) ersetzen"] = {
427239,
},
["[DNT] Intermission Teleport"] = {
427243,
427244,
},
["Fungusfaust"] = {
427245,
},
["[DNT] Platform Portal Visual"] = {
427246,
},
["Inhalt des Essenswagens"] = {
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
["Arena"] = {
427256,
},
["[DNT] Intermission Precast Periodic"] = {
427261,
},
["[DNT] Lightning Aura"] = {
427264,
},
["Grausamer Traumschnitzer"] = {
427265,
},
["Smaragdschlangenzauberschutz"] = {
427266,
},
["Ouroborealische Halskette"] = {
427267,
},
["Rubinschlangenzauberschutz"] = {
427268,
},
["Raszageths Zorn"] = {
427270,
},
["Zwillingsflamme"] = {
427271,
427276,
1265979,
1265980,
1265991,
},
["[DNT] Durzan Guardian"] = {
427281,
},
["Dimensionale Glut"] = {
427285,
460805,
},
["Improvisiertes Laubbett"] = {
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
["Heilelixier"] = {
427296,
428439,
467281,
},
["Flammenwoge"] = {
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
["Sprigganvision"] = {
427303,
},
["[DNT] Conversation Visible"] = {
427320,
},
["Aufgeladenes Bombardement"] = {
427323,
427325,
427331,
427332,
432595,
432605,
},
["Natürlicher Halt"] = {
427324,
},
["Jäger der Gilgoblins"] = {
427326,
},
["Ein Pilz will's"] = {
427328,
},
["Blitz zähmen"] = {
427337,
1257319,
},
["Spirit Return [DNT]"] = {
427340,
430941,
},
["Projizierter Traum"] = {
427349,
427358,
},
["Ignorieren"] = {
427355,
436736,
442611,
465239,
},
["Lavasphärendurchquerung"] = {
427371,
},
["Für ein Bild posieren"] = {
427375,
},
["Dunkle Narben"] = {
427378,
460135,
},
["Ermächtigte dunkle Kugel"] = {
427379,
450857,
},
["[DNT] Spellvis for Drakonid Brush 01"] = {
427380,
},
["Vielplatzpilz"] = {
427381,
},
["Ensemble: Zierrat des scharlachroten Zeloten"] = {
427383,
},
["Nicht lächeln"] = {
427385,
},
["Seiten"] = {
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
["Knisterndes Zerschmettern"] = {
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
["Schattenfusion"] = {
427411,
427442,
},
["[DNT] Flower Gift Kill Credit"] = {
427412,
},
["Leidenschaftliche Konkurrenz"] = {
427413,
},
["Auslöschende Winde"] = {
427415,
427416,
428997,
429000,
},
["[DNT] Dump Gifts"] = {
427418,
},
["Futterjagd"] = {
427428,
427454,
427457,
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
["Führung des Lichts"] = {
427445,
},
["Geronnener Schlamm"] = {
427451,
427452,
427674,
},
["Schlamm erwecken"] = {
427456,
429344,
},
["Toxischer Flor"] = {
427459,
427460,
},
["Tasche mit Traumwappen des Wyrms"] = {
427476,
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
["Strömende Wut"] = {
427498,
427500,
},
["Spawn Spell - Repeatable -  Monster Bunny 1 [DNT]"] = {
427503,
},
["Terrestrische Wut"] = {
427508,
427509,
},
["Giftiger Ansturm"] = {
427510,
427511,
427512,
428477,
428478,
449545,
449546,
},
["[DNT] Conversation Debug"] = {
427520,
},
["Selbstliebe"] = {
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
["Mammyth"] = {
427546,
},
["Loaschatten"] = {
427548,
},
["Gedankenschwinge"] = {
427549,
},
["[DNT] Check Self Care Credit"] = {
427550,
},
["[DNT]Area Aura"] = {
427551,
},
["Schwere Landung"] = {
427554,
1313317,
1313319,
},
["[DNT] Sparkles"] = {
427561,
430983,
},
["Blubbernder Felsspalt"] = {
427563,
427565,
427672,
},
["Ausflug an den See"] = {
427568,
},
["Aura Periodic Talk>Laugh (STRINGID target) [DNT]"] = {
427570,
448288,
},
["Ritual starten"] = {
427572,
},
["Prüfungsritual der Loa"] = {
427573,
},
["Ritual Done [DNT]"] = {
427575,
},
["Wuchtiger Hieb"] = {
427580,
427581,
},
["[DNT] Training Dummy Credit Aura"] = {
427582,
},
["Unerschütterlicher Zorn"] = {
427585,
427590,
427591,
},
["Hervorbrechender Schutt"] = {
427588,
427589,
427593,
427594,
427595,
},
["Siegel der Wut des Lichts"] = {
427596,
427597,
},
["WAShovelLoop Channel"] = {
427598,
},
["Mount Mana Ray [DNT]"] = {
427600,
},
["Traumteam versammeln"] = {
427604,
427605,
427606,
427607,
},
["Faction Override [DNT]"] = {
427608,
},
["Phiole gefüllt"] = {
427610,
427615,
427617,
427618,
427619,
427620,
},
["Roskas Feuertotem"] = {
427611,
427613,
428523,
428525,
428541,
},
["Energiegeladenes Sperrfeuer"] = {
427616,
429987,
},
["[DNT] Flower Crown"] = {
427624,
},
["Schreckliches Zerfetzen"] = {
427635,
446779,
},
["Taxi Follower [DNT]"] = {
427636,
},
["Gorillamuckis"] = {
427638,
427666,
},
["Trägheit"] = {
427640,
427641,
1215159,
},
["Urzeitlicher Schlag"] = {
427656,
427657,
427658,
427659,
427660,
},
["Wegtreten"] = {
427667,
427669,
427671,
466665,
1214096,
1214120,
1214122,
1218370,
1293466,
1293469,
},
["Eiternde Schockwelle"] = {
427668,
},
["[DNT] Durzan Stun Aura"] = {
427673,
},
["[DNT] Relaxation Zone"] = {
427675,
},
["Alara'shinu"] = {
427676,
},
["[DNT] Cancel Relax"] = {
427677,
},
["[DNT] Relax Kill Credit"] = {
427680,
428423,
},
["Feurige Druckwelle"] = {
427681,
},
["Mini-Furorion"] = {
427682,
},
["Herrschaft der Tyrannei"] = {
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
["Kieseltrommelfeuer"] = {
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
["Ich habe Blumen gefangen!"] = {
427701,
},
["Speiender Geysir"] = {
427702,
466823,
},
["Spawn Spell - Tutorial - Monster Bunny [DNT]"] = {
427704,
},
["Health Drain (DNT)"] = {
427705,
1217575,
},
["Tödliche Strömungen"] = {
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
["Salaträumer"] = {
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
["Erbeutetes Andenken"] = {
427731,
},
["Fallenlassen-Ziel"] = {
427732,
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
["Woge des Winters"] = {
427759,
427760,
427761,
427762,
427763,
},
["Geysire"] = {
427771,
},
["Ein Feuer im Inneren"] = {
427775,
427918,
1224451,
},
["Paradetanz"] = {
427776,
427901,
},
["Herzsuchermanarochen"] = {
427777,
},
["[DNT] Heart Visuals"] = {
427778,
428645,
},
["Nur Augen für Euch"] = {
427779,
},
["Datumssimulationsmodulator beschwören"] = {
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
["Chaossprint"] = {
427793,
428160,
428393,
},
["Der Tod kann warten"] = {
427794,
},
["Zorn des Traums"] = {
427795,
},
["Unvorstellbar seltene Eberleber von makelloser Perfektion"] = {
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
["Phiolen kombinieren"] = {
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
["Flammende Verkleidung"] = {
427821,
},
["[DNT] Spellvis for Painter's Palette 01"] = {
427822,
},
["Entropische Abrechnung"] = {
427823,
427828,
427852,
427854,
},
["Sargeritsplitter"] = {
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
["Immunitätsermächtigung"] = {
427836,
},
["Zahnradbumerang"] = {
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
["Reaktive Sporen"] = {
427842,
},
["[DNT] Boar Liver Scenario Marker"] = {
427843,
},
["Gebündeltes Mondlicht"] = {
427844,
},
["[DNT] Reveal Clues"] = {
427847,
},
["Erbeuteter Helm"] = {
427849,
},
["[DNT] Technoscrying - WQ"] = {
427850,
},
["Crystal Visible [DNT]"] = {
427855,
},
["Ungezügelte Leere"] = {
427865,
427869,
},
["Entblößte Leere"] = {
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
["Schmiede anfachen"] = {
427894,
},
["Glutblitzsturm"] = {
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
["Kopien von Pip"] = {
427925,
427926,
427927,
},
["Crystal Location [DNT]"] = {
427935,
},
["Item 1 - Apply/Maintain Aura"] = {
427936,
},
["10.2.5 AA Dowsing - Item 1 - 2. Summon"] = {
427937,
},
["Mondbeeres Scherzartikel"] = {
427939,
},
["Item 2 - Apply/Maintain Aura"] = {
427941,
},
["10.2.5 AA Dowsing - Item 2 - 2. Summon"] = {
427942,
},
["Item 3 - Apply/Maintain Aura"] = {
427943,
},
["10.2.5 AA Dowsing - Item 3 - 2. Summon"] = {
427944,
},
["Erstes Licht"] = {
427946,
},
["Luzides Miasma"] = {
427949,
428012,
428474,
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
["Lodernde Bindung"] = {
427964,
},
["Reveal Felspreaders [DNT]"] = {
427965,
},
["Detektivarbeit mit Schnappbolz"] = {
427966,
427967,
430204,
430205,
},
["Amulett von Kevo ya Siti"] = {
427968,
},
["Flunkerer beschwören"] = {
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
["Wachpostenleuchtfeuer"] = {
427993,
433949,
},
["Zischende Flunkerer"] = {
427995,
},
["Kiefer"] = {
427996,
},
["[DNT] Hakkar Scenario Marker"] = {
427997,
},
["[DNT] Prototype - Attack 02"] = {
427998,
},
["Brunnen"] = {
428001,
},
["Halle des Erwachens betreten"] = {
428002,
459284,
},
["Juwelenbesetzter Kupferskarabäus"] = {
428005,
},
["Romuul rufen"] = {
428007,
428008,
431236,
},
["Lichtbrand"] = {
428011,
448158,
1264696,
},
["Incognitro, das Unentzifferbare Teufelsrad"] = {
428013,
},
["Flunkermarsch"] = {
428015,
428016,
},
["Halle des Erwachens verlassen"] = {
428017,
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
["Wut des Traums"] = {
428023,
428055,
},
["Please Clap [DNT]"] = {
428040,
},
["Generator Teleports [DNT]"] = {
428044,
},
["Mal der Borealtraumkralle"] = {
428045,
},
["Schocksphäre"] = {
428046,
428048,
},
["Flunkerchampion"] = {
428049,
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
["Überwältigendes Brüllen"] = {
428066,
},
["Hassgeschmiedetes Feuerrad"] = {
428067,
},
["Leerenfeuertodesrad"] = {
428068,
1231057,
},
["Erscheinen/Verschwinden"] = {
428070,
},
["Gewitterschläge"] = {
428071,
428078,
},
["[DNT] Dream Ephemera Reset"] = {
428073,
},
["Ensemble: Bürde der unerbittlichen Gerechtigkeit"] = {
428081,
},
["Gletscherfusion"] = {
428082,
428083,
428084,
},
["[DNT] Southshore vs Tarren Mill Scenario Marker"] = {
428085,
},
["Murlocsprungangriff"] = {
428087,
428107,
},
["Heritage Troll 1st Pass Info Dump [DNT]"] = {
428091,
428093,
},
["Traumwappen des Welpen"] = {
428095,
},
["[DNT] Fish 1 Ridden"] = {
428098,
},
["[DNT] Guardian: Scenario Summon"] = {
428099,
},
["Ziehen..."] = {
428101,
428123,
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
["Nae'draleckerli"] = {
428110,
},
["Wasserpfütze"] = {
428114,
},
["Self - Reward World Text [DNT] + Cooldown"] = {
428115,
},
["Unbegrenzter Wachs"] = {
428117,
},
["[DNT] Prototype - Minus Attack"] = {
428118,
},
["Ensemble: Set des Wüstenwandererfährtenlesers"] = {
428119,
},
["Lavakanone"] = {
428120,
429114,
449129,
449130,
449167,
449169,
},
["Glorreiche Ehrenmedaille"] = {
428121,
432165,
},
["Feenlinse"] = {
428124,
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
["Raumkompression"] = {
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
["Kollision bei niedriger Geschwindigkeit"] = {
428147,
428152,
428156,
428157,
428159,
428163,
},
["Aufrührende Rune der Schattenbindung"] = {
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
["[DNT] Scalding Mornbrew Scenario Marker"] = {
428176,
},
["Wachsender Befall"] = {
428177,
},
["Instabile Affinität"] = {
428179,
},
["Kochend heißes Morgengebräu"] = {
428180,
429916,
455019,
},
["Omnisturm"] = {
428181,
428197,
428198,
428199,
},
["[DNT] Summon Spiders"] = {
428185,
},
["Spinnenausbruch"] = {
428186,
428187,
},
["Auflösungssand"] = {
428188,
428191,
436523,
436524,
1232807,
1232808,
},
["Mueh'zalas Symbol"] = {
428189,
},
["Lilian rufen"] = {
428190,
},
["Mueh'zala's Icon [Remove] [DNT]"] = {
428192,
},
["[DNT] Q'onzu Revert Transformation"] = {
428193,
},
["Zügel von Anu'relos, Wegweisung der Flamme"] = {
428195,
},
["Kochend heißes Wurfgebräu"] = {
428196,
},
["Verschrottungslied"] = {
428202,
428204,
428212,
428213,
428242,
428670,
430016,
430017,
},
["Arachnide Auslöschung"] = {
428203,
},
["Sporenabbild"] = {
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
["Lilian folgt"] = {
428216,
},
["Ensemble: Plattenrüstung des Drachenverwüsters"] = {
428218,
},
["Seelenbrandaura"] = {
428219,
428245,
},
["[DNT] Summon Daughter Validate"] = {
428220,
},
["Ensemble: Plattenrüstung des Schuppenwächters"] = {
428222,
},
["Kerzenrefugium"] = {
428225,
},
["Narben des Leids"] = {
428232,
},
["Ensemble: Kettenrüstung des Drachenverwüsters"] = {
428234,
},
["Ensemble: Kettenrüstung des Schuppenwächters"] = {
428236,
},
["Abluftschächte"] = {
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
["Ensemble: Lederrüstung des Drachenverwüsters"] = {
428240,
},
["Dämonenbalg"] = {
428241,
432671,
},
["[DNT] Summon Scalding Mornbrew Keg"] = {
428244,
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
["Überbrückungskabel der Expedition"] = {
428256,
},
["Arsenal: Stachelhammer des Drachenverwüsters"] = {
428259,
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
["Hinterlistige Taktricks"] = {
428268,
429093,
429138,
442334,
},
["Arsenal: Axt des Drachenverwüsters"] = {
428270,
},
["Arsenal: Schild des Drachenverwüsters"] = {
428272,
},
["Gewobene Resonanz"] = {
428273,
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
["Samenpflanzen mit abnehmender Wirkung zurücksetzen"] = {
428280,
},
["Skardyn beschwören"] = {
428281,
453049,
453054,
453259,
},
["Selbst - Samenpflanzen mit abnehmender Wirkung zurücksetzen"] = {
428282,
},
["Tutorial - Started Q02 [DNT]"] = {
428284,
},
["Arsenal: Schildhandwaffe des Drachenverwüsters"] = {
428286,
},
["Arsenal: Zauberstab des Drachenverwüsters"] = {
428287,
},
["Accompanied by Vyranoth [dnt]"] = {
428288,
428290,
},
["Arsenal: Schusswaffe des Drachenverwüsters"] = {
428289,
},
["Aufbau optimieren"] = {
428292,
},
["Dreizackwirbel"] = {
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
["Arsenal: Schusswaffe des Schuppenwächters"] = {
428301,
},
["Arsenal: Zauberstab des Schuppenwächters"] = {
428302,
},
["[DNT] Spellvis for Djaradin - Brittle Leather 01"] = {
428303,
},
["Arsenal: Schildhandwaffe des Schuppenwächters"] = {
428305,
},
["Arsenal: Stab des Schuppenwächters"] = {
428306,
},
["[DNT] Spellvis for Djaradin - Dessicated Scroll 01"] = {
428307,
},
["Arsenal: Großschwert des Schuppenwächters"] = {
428308,
},
["Blume gießen"] = {
428309,
},
["[DNT] Spellvis for Djaradin - Necklace 01"] = {
428310,
},
["Arsenal: Stangenwaffe des Schuppenwächters"] = {
428311,
},
["[DNT] Spellvis for Djaradin - Amulet 01"] = {
428312,
},
["Arsenal: Schild des Schuppenwächters"] = {
428313,
},
["Accompanied by Vyranoth Cancel  [dnt]"] = {
428314,
},
["Arsenal: Axt des Schuppenwächters"] = {
428315,
},
["[DNT] Spellvis for Djaradin - Trinket 01"] = {
428317,
},
["Arsenal: Kriegsgleve des Schuppenwächters"] = {
428318,
},
["Arsenal: Dolch des Schuppenwächters"] = {
428319,
},
["[DNT] Leper Gnomes Scenario Marker"] = {
428320,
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
["[DNT] Cancel Order Up"] = {
428325,
},
["[DND] Altar Spawn In Effect"] = {
428330,
},
["Lepragnome beschwören"] = {
428333,
428335,
},
["Geschmolzener Stich"] = {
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
["Geschmolzene Klauen"] = {
428345,
},
["Tintenboss beschwören"] = {
428346,
428347,
428348,
428349,
428356,
428357,
428590,
},
["Teuflische Herbeirufung"] = {
428351,
},
["Schmelzender Stampfer"] = {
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
["Fokussierter Sturm"] = {
428374,
428375,
428376,
},
["Wegtreten!"] = {
428378,
428386,
428418,
430631,
430632,
443826,
454564,
460648,
1243709,
1249062,
1249063,
1250046,
1250047,
1252951,
1252977,
1253089,
1292522,
1330890,
},
["Erbeutete Kerze"] = {
428379,
453791,
},
["Kill Credit to Tap List - Prophet [DNT]"] = {
428385,
},
["Prepare to Trigger FBB [DNT]"] = {
428390,
},
["Generic - Cannot Follow Player"] = {
428391,
},
["Boshafte Rekonstitution"] = {
428394,
},
["Tintensalve"] = {
428399,
428401,
428405,
428406,
428407,
},
["Explodierender Kern"] = {
428400,
},
["Dunkeltinte"] = {
428404,
},
["Channel: Ancient Channel Green Magic [DNT]"] = {
428408,
},
["Schatz beschwören"] = {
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
["Zeit zum Zuschlagen!"] = {
428412,
},
["Zischkick"] = {
428413,
428414,
},
["Vision der Auchenai"] = {
428417,
430922,
},
["[DNT] Research - Site 02 - Aura"] = {
428419,
},
["Fisch verliebt"] = {
428420,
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
["Bandage des Zeitläufers"] = {
428448,
},
["[DNT] Get Plagued"] = {
428449,
},
["Höllische Präsenz"] = {
428453,
428455,
},
["Arsenal: Sturmhämmer des Sturmreiters"] = {
428460,
},
["Cancel All Candles [DNT]"] = {
428467,
430876,
},
["Erweckende Dezimierung"] = {
428471,
},
["Wind Tunnel Visual [DNT]"] = {
428475,
},
["Wind Cower Visual [DNT]"] = {
428476,
},
["Luzide Verwundbarkeit"] = {
428479,
},
["Euphorisierende Hinrichtung"] = {
428486,
428487,
428488,
},
["Chaotischer Gemütszustand"] = {
428492,
428493,
},
["[DNT] Rose Buff"] = {
428494,
},
["Rose der Romantik"] = {
428495,
},
["[DNT] Teleport to Scenario"] = {
428496,
433190,
465496,
},
["Loderndes Crescendo"] = {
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
["Diabolisches Ritual"] = {
428514,
470479,
},
["Gespaltene Seelen"] = {
428517,
},
["Geheimnisse des Zirkels"] = {
428518,
},
["Dämonische Kunst: Oberanführer"] = {
428524,
},
["Tintenschlag"] = {
428526,
},
["Shadow Aura (DNT)"] = {
428529,
},
["Düsterspucke"] = {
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
["Kampfprüfer"] = {
428539,
437423,
1249144,
},
["Harmonisieren"] = {
428540,
447482,
456491,
},
["[DNT] Mythic Add Energy Controller"] = {
428543,
},
["Treants des Mondes"] = {
428544,
},
["Bebensinn"] = {
428546,
428551,
429264,
429276,
431696,
},
["Schrottwürfel"] = {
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
["Erleuchtete Zeichen"] = {
428557,
428595,
},
["Tiki Mask Visual"] = {
428559,
},
["Festmahl starten"] = {
428562,
},
["Flammendurchdringung"] = {
428564,
428566,
},
["Mutter des Chaos beschwören"] = {
428565,
},
["Oberanführer beschwören"] = {
428571,
},
["Jagd starten"] = {
428573,
},
["Belagerung starten"] = {
428574,
},
["Wöchentliche Quest starten"] = {
428575,
},
["Gewölbe starten"] = {
428576,
},
["Forscher starten"] = {
428578,
},
["Schnüffelsuchen starten"] = {
428579,
},
["Durchdringung starten"] = {
428580,
},
["Zeitriss starten"] = {
428581,
},
["Traumsprung starten"] = {
428582,
},
["Superblüte starten"] = {
428583,
},
["Smaragdfülle starten"] = {
428584,
},
["[DNT] Green Hills Scenario Marker"] = {
428585,
},
["Fel Spreader Decal [DNT]"] = {
428586,
},
["Echo von Nihilam"] = {
428587,
},
["Provozierendes Geräusch"] = {
428588,
},
["Sparring Aura: Attack2H [DNT] - interruptable"] = {
428592,
},
["Attack2H>CombatWound - interruptable"] = {
428593,
},
["Flut des Unrats"] = {
428594,
428616,
428617,
428618,
428619,
428632,
},
["Startbehelf"] = {
428599,
},
["Flammenschmiede"] = {
428605,
},
["Der Weg der Gleve"] = {
428607,
428608,
},
["[DNT] Hold Camera"] = {
428614,
471546,
},
["Hervorquellende Tinte"] = {
428621,
428627,
428809,
},
["Feder des roten Rauchmondes"] = {
428622,
},
["Eindringender Bewuchsstrahl"] = {
428624,
},
["Stormrider Ping <DNT>"] = {
428630,
},
["[DNT] Giant Robo Rust"] = {
428635,
},
["Rush'kah tragen"] = {
428638,
448177,
},
["Getröstet"] = {
428643,
},
["Hallen des Erwachens verlassen"] = {
428649,
},
["Brennender Gegenschlag"] = {
428650,
},
["Schokorausch"] = {
428653,
},
["Das Licht von Elune"] = {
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
["Omen enthüllen"] = {
428667,
},
["Läuternder Flux"] = {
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
["Arsenal: Flüsternde Tempelklingen"] = {
428681,
},
["Event if Gilneas Reclaim Q3a/b Both Accepted [DNT]"] = {
428684,
},
["Flammenbeute"] = {
428689,
},
["Luftblase"] = {
428690,
430239,
465541,
1306514,
1306516,
},
["Schlummerfrucht werfen"] = {
428702,
},
["Ruf der Maschine"] = {
428704,
},
["[DNT]Create Mini-Boss Location"] = {
428705,
1226845,
1226846,
},
["Vulkanhammer"] = {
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
["Unkrautring"] = {
428725,
},
["Objective 2- Step 3 Event [DNT]"] = {
428727,
},
["Unkrautringangreifer-Ping"] = {
428729,
},
["Harmonie des Hains"] = {
428731,
428735,
428737,
},
["Ensemble: Erbe der Draenei"] = {
428734,
1270287,
},
["Glut der Kameradschaft"] = {
428736,
},
["Ensemble: Zusätzliche Marken von Telhamat"] = {
428742,
},
["Ensemble: Zusätzliche Marken des verlorenen Embaari"] = {
428744,
},
["Ensemble: Beständigkeit des Tempels von Telhamat"] = {
428745,
},
["Flammenabkömmling"] = {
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
["Reittierblockade"] = {
428760,
},
["Federbombe"] = {
428765,
428766,
428767,
428770,
},
["Göttliche Gebetsperlen"] = {
428768,
},
["\"Unterstützt das Abkommen\" akzeptiert"] = {
428772,
},
["Uninteractible Dummy Spell"] = {
428777,
428778,
},
["Geretteter Welpe"] = {
428781,
},
["Skarabäuspanzer"] = {
428788,
},
["Archäologiebedarf"] = {
428790,
},
["Gigantifizierer"] = {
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
["Keine Zeit zu verlieren"] = {
428802,
428803,
440681,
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
["Tanzende Traumkrallen"] = {
428814,
428883,
},
["Rose der Freundschaft"] = {
428817,
},
["Generic Hint"] = {
428821,
},
["Tiefgrüne Eruption"] = {
428822,
428823,
428825,
428834,
},
["Dancing Dreamtalon Kits Summon 1 N[DNT]"] = {
428824,
},
["Rose der Reinheit"] = {
428826,
},
["Rose der Freude"] = {
428827,
},
["Erdung"] = {
428829,
428854,
428860,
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
["[DNT]Make the Kits Dance"] = {
428833,
},
["[DNT] Licking Salt"] = {
428835,
},
["Kraft der Natur"] = {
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
["Eitriges Brüllen"] = {
428868,
},
["Lüftung aktivieren"] = {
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
["Stein zerschmettern"] = {
428879,
},
["Erdungsunterdrückung"] = {
428880,
},
["[DNT] Summon Tiger"] = {
428882,
},
["Splittersturm"] = {
428884,
443783,
1247908,
},
["Artefaktzustellung für Zenata!"] = {
428891,
},
["Steinbrecherschlag"] = {
428894,
},
["Aschene Verwüstung"] = {
428896,
428901,
428902,
428904,
},
["Forsaken Attack [DNT]"] = {
428897,
},
["Sprießender Traumfund"] = {
428903,
},
["Knospender Traumfund"] = {
428905,
},
["Blühender Traumfund"] = {
428906,
},
["Eingetauschte Seite"] = {
428910,
},
["Seelengeätzte Kreise"] = {
428911,
},
["Unheilige Lebenskraft"] = {
428921,
},
["[DNT] Apply Costume"] = {
428923,
471666,
},
["Umklammernde Tentakel"] = {
428926,
428939,
428942,
},
["Sammelauktion"] = {
428928,
428978,
428981,
},
["Verlassen der Superblüte"] = {
428931,
},
["Vorahnung der Einsicht"] = {
428933,
438734,
},
["Vorahnung des Trostes"] = {
428934,
438854,
443526,
459971,
},
["Cosmetic - Holy Precast and Holy Flash Cast [DNT]"] = {
428945,
},
["Aschene Erstickung"] = {
428946,
},
["Defektes Sicherheitsseil"] = {
428947,
},
["Prächtiges Erblühen"] = {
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
["Dunkelflammenschemen"] = {
428954,
430441,
},
["[DNT] Sprucecrown Beam"] = {
428955,
},
["Geschmolzener Handschuh"] = {
428962,
428963,
428964,
},
["Schattenhandschuh"] = {
428965,
428966,
428967,
},
["Channel: Sleep Zzz (With Aggro Change) - Breath (Scale 0.75, Up 0.2) - Pets"] = {
428975,
},
["[DNT] Force Walk"] = {
428976,
},
["Boshaftes Dickicht"] = {
428987,
428992,
},
["Elemental Death [DNT]"] = {
428990,
},
["Seite erbeuten"] = {
429004,
},
["Prüfung der Loa"] = {
429013,
448476,
},
["Präsenz der Veränderung"] = {
429015,
},
["Verderbende Klingen"] = {
429016,
429017,
},
["Kerzendispersion"] = {
429019,
},
["[DNT] Summon Mount Set [Dragonriding]"] = {
429022,
},
["Verderbnisüberladung"] = {
429029,
},
["Ewiger Brand"] = {
429032,
1244344,
},
["Teleport von Valdrakken zum Zentrallager"] = {
429033,
},
["Portal zum Zentrallager"] = {
429034,
},
["Sturmhageltotem"] = {
429036,
429037,
},
["Stun Visuals - Cloudsong [DNT]"] = {
429042,
},
["Tapferes Entchen"] = {
429053,
},
["Wildes Entchen"] = {
429055,
},
["Endmilbe"] = {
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
["Konzentriertes Blattwerk"] = {
429062,
},
["Leyhirsch"] = {
429064,
},
["Frustration abbauen"] = {
429066,
},
["Fol'yajunges"] = {
429068,
},
["Nektarknabberer"] = {
429070,
},
["Geschmolzene Steinbarriere"] = {
429071,
},
["Annihilans Gebrüll"] = {
429072,
},
["Scharlachschnecke"] = {
429073,
},
["Flickpanzer"] = {
429074,
},
["[DNT] Threat Assignment"] = {
429076,
},
["Stun Visuals - Gnarlroot [DNT]"] = {
429080,
},
["Aura von Mueh'zala"] = {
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
["Lukou Aura (DNT)"] = {
429100,
},
["Hauptzonen-Szenariosteuerung"] = {
429102,
445299,
450755,
},
["Hauptzonen-Szenario, Vorstoßen"] = {
429104,
445296,
450753,
},
["Erneuernde Metalle"] = {
429109,
},
["Legierungsbolzen"] = {
429110,
},
["[DNT] Void Zone - Creature Control - Spawn Spell"] = {
429111,
},
["Hauptzonen-Szenario, Abschaltung"] = {
429112,
445298,
450751,
},
["Höllische Lebenskraft"] = {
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
["Höllisches Bollwerk"] = {
429130,
434561,
},
["[DNT] Elemental Barrage - Fire"] = {
429132,
},
["Rune der Schattenbindung"] = {
429136,
},
["Konzentriertes weises Pergament"] = {
429137,
429239,
},
["Glyphe des Lunarchamäleons"] = {
429140,
429149,
},
["Das Lunarchamäleon"] = {
429141,
},
["[DNT] Update Phases on Aura Removed"] = {
429148,
},
["Wirbelndes Sengen"] = {
429153,
},
["Set ImmuneNPC OFF"] = {
429161,
},
["Astralhitze"] = {
429166,
},
["Beängstigende Vision"] = {
429172,
},
["Aquageschoss"] = {
429176,
},
["Wyrmzungenhändler beschwören"] = {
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
["Romantischer Sonnenuntergang"] = {
429190,
},
["Romantischen Sonnenuntergang aufrechterhalten"] = {
429191,
},
["Glühwürmchen um Mitternacht"] = {
429192,
},
["[DNT] Ram Brother Butting"] = {
429193,
},
["Glühwürmchen um Mitternacht aufrechterhalten"] = {
429194,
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
["Champion der Gleve"] = {
429211,
},
["Erblühen des Sonnenwanderers"] = {
429214,
429216,
436465,
},
["Segen des Smaragdgrünen Traums"] = {
429219,
429223,
429226,
429929,
429943,
},
["[DNT] Sound Smoketest Beam"] = {
429220,
},
["Lebhafte Sporen"] = {
429225,
},
["Haltbarkeit der Natur"] = {
429227,
},
["Schild des Tüftlermeisters"] = {
429230,
429231,
429232,
436466,
},
["Unbändige Ordnung(Anderes, Selbst)"] = {
429235,
},
["[DNT] Replay Conversation"] = {
429236,
463898,
},
["Geronnenes Genesaurierblut"] = {
429244,
},
["Urgenese"] = {
429246,
},
["Found Special Rock [DNT]"] = {
429253,
},
["Wasserwünschelrutengehen"] = {
429257,
429648,
429649,
429650,
},
["[DNT] Local Stories Quest Unlock"] = {
429258,
},
["Wasseranreicherung"] = {
429262,
},
["Hilfeeeee!!!"] = {
429266,
},
["Xeri'tacs Verteidigung"] = {
429267,
429268,
429594,
429595,
},
["[DNT] Portal Active"] = {
429269,
},
["Schneide des Arkanisten"] = {
429270,
429273,
436459,
},
["Uralter Rückstrom"] = {
429272,
},
["Portal nach Vashj'ir"] = {
429274,
},
["Gemetzelt"] = {
429277,
},
["Dichter Boden"] = {
429279,
},
["Gnarlroot Name Change [DNT]"] = {
429285,
},
["Elderbranch Name Change [DNT]"] = {
429287,
},
["Cloudsong Name Change [DNT]"] = {
429289,
},
["Artefaktzustellung für Roska!"] = {
429291,
},
["Artefaktzustellung für Nirobin!"] = {
429293,
},
["Nirobin Delivery Conversation [DNT]"] = {
429294,
},
["Mut des einsamen Wolfs"] = {
429296,
},
["Abrechnung der Natur"] = {
429297,
429300,
429324,
429326,
},
["Roska Delivery Conversation [DNT]"] = {
429299,
},
["Verkohlter Kern"] = {
429301,
429700,
},
["Portal nach Drustvar"] = {
429302,
},
["Traumresonanz"] = {
429316,
429317,
429323,
429325,
},
["Portal zu den Zeitwegen"] = {
429322,
},
["Lederverarbeitungsauren entfernen"] = {
429331,
},
["Zauberauren entfernen"] = {
429333,
},
["Inschriftenauren entfernen"] = {
429334,
},
["Ausweichen und Parieren entfernen"] = {
429342,
},
["Gilgoblin Cosmetics"] = {
429345,
},
["Return to Default Cosmetic"] = {
429362,
},
["Träumendes Banner der Aspekte"] = {
429364,
},
["Schlecht ausgerüstete Erinnerungen"] = {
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
["Ausdehnung"] = {
429399,
1296976,
},
["Inspiration des Hains"] = {
429402,
},
["[DNT] Defias Bandanas++"] = {
429403,
},
["Siegesfeuer"] = {
429410,
429412,
436467,
},
["Axtbumerang"] = {
429411,
429413,
},
["Segen der Dryade"] = {
429415,
},
["Anhaltende Verzauberungen"] = {
429420,
},
["Tiele"] = {
429423,
},
["Einsicht des einsamen Wolfs"] = {
429424,
},
["Totem der Erderuption"] = {
429427,
},
["Not Used"] = {
429430,
455992,
},
["Large Site - Excavation - Talking Head"] = {
429439,
429441,
429448,
429452,
429453,
429458,
},
["Large Site - Technoscrying - Talking Head"] = {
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
["Large Site - Researching - Talking Head"] = {
429443,
429445,
429446,
429450,
429451,
},
["Suche nach Wissen!"] = {
429461,
},
["[DNT] Defias Bandanas Quest Activate"] = {
429463,
},
["Large Site - Prep for Boss - Talking Head"] = {
429465,
},
["[DNT] Any Quest Completed"] = {
429466,
},
["Ensemble: Erbe der Dunkelspeere"] = {
429468,
},
["Alptraumstich"] = {
429476,
},
["Nicht nehmen Kerze"] = {
429479,
429480,
},
["Kürbishaken"] = {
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
["Steine wegstoßen"] = {
429488,
},
["Kürbis gezogen"] = {
429489,
},
["Schutthaufen"] = {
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
["Schattensaure Milbe beschwören"] = {
429517,
429518,
},
["Schläfriges Haustier (ohne Zzz)"] = {
429519,
},
["Mondwächter"] = {
429520,
430581,
},
["Mondanrufung"] = {
429523,
1253852,
},
["Unleash Corruption - (Reuse)"] = {
429525,
},
["Korgran walks back home"] = {
429527,
},
["Mondeinsicht"] = {
429530,
},
["Atmosphärische Einwirkung"] = {
429532,
430589,
},
["Glitzerndes Fell"] = {
429533,
},
["[DNT] Gold Dust++"] = {
429534,
},
["[DNT] Love Letters++"] = {
429535,
},
["Astrale Einsicht"] = {
429536,
},
["Lunation"] = {
429539,
},
["Zensurausrüstung"] = {
429545,
452897,
},
["Verderbter Boden"] = {
429546,
},
["[DNT] Love Letter"] = {
429554,
},
["Leitstein energetisieren"] = {
429555,
},
["Stampfestiefel"] = {
429558,
},
["Gear Area Trigger"] = {
429562,
429564,
429574,
},
["Oranger Gegner!"] = {
429569,
429885,
},
["[DNT] Gold Dust Quest Activate"] = {
429571,
},
["[DNT] Love Letters Quest Activate"] = {
429572,
},
["Heftiger Schwung"] = {
429576,
},
["10.7 - promo - WAR Machine - Foil Heal up"] = {
429577,
},
["Abgründige Herrschaft"] = {
429581,
456323,
},
["[DNT] Sleepy Sheep Zzzs"] = {
429584,
},
["[DNT] Spellvis for Drakonid Spoon 01"] = {
429585,
},
["[DNT] Spellvis for Drakonid Brush 02"] = {
429587,
},
["Giftige Blutlache"] = {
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
["Bedrohlicher Webrahmen"] = {
429615,
429681,
429682,
429684,
429714,
429785,
429986,
},
["Verhexungstotem"] = {
429622,
429623,
},
["Kolossale Macht"] = {
429634,
440989,
},
["Dominanz des Kolosses"] = {
429636,
},
["Kampfkunstexperte"] = {
429638,
},
["Knochenerschütterer"] = {
429639,
458480,
},
["Kriegsglück"] = {
429641,
},
["Narbiger Muskelberg"] = {
429642,
},
["Volldampf"] = {
429643,
1285572,
},
["Mit dem Schmerz vertraut"] = {
429644,
},
["Gewalt führt zu Gewalt"] = {
429645,
},
["Kräftige Lungen"] = {
429646,
},
["Geübte Stöße"] = {
429647,
},
["[DNT] Cancel Summon Faerin and Anduin"] = {
429653,
},
["Erbeutete Schuhe"] = {
429656,
},
["Erzürnender Krach"] = {
429664,
},
["[DNT]Award Currency 500 Beetle"] = {
429665,
},
["Stellares Kommando"] = {
429668,
},
["[DNT] Loom Node"] = {
429669,
},
["Kerzenflamme"] = {
429670,
429675,
429706,
431203,
448919,
},
["[DNT] Near a City Guard"] = {
429689,
},
["Kalter Kaffee"] = {
429691,
},
["[DNT] Marker Aura - Searing Gorge"] = {
429693,
},
["Theaterereignis"] = {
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
["Formende Flammen"] = {
429710,
},
["Hauptzonen-Szenario-Prä-Event-Boss + Werbung"] = {
429715,
445297,
450750,
},
["Koboldsprung"] = {
429717,
429718,
429727,
},
["Träumen"] = {
429721,
},
["Leerenprügel"] = {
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
["Rémy"] = {
429739,
451914,
},
["Aufgeladener Kristall"] = {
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
["Luftbeschuss"] = {
429769,
429771,
},
["[DNT] Elemental Barrage - Air"] = {
429770,
},
["Erdbeschuss"] = {
429774,
429776,
},
["[DNT] Elemental Barrage - Earth"] = {
429775,
},
["[DNT] Summon ODIE"] = {
429786,
},
["[DNT] Trade District Aura"] = {
429789,
},
["Messingkeile"] = {
429799,
},
["Brax' Messingschlagring"] = {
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
["Käfer reiten"] = {
429816,
},
["Conversation / Kill Credit"] = {
429817,
},
["[DNT]Egg Sac Spell Visual"] = {
429833,
},
["Wirken erzwingen: Beschwören"] = {
429850,
429851,
},
["Erinnerungen an Teldrassil"] = {
429873,
},
["Geist von Teldrassil"] = {
429874,
431585,
},
["Schattenkugeln"] = {
429876,
},
["Windige Böe"] = {
429877,
429879,
},
["Runter damit"] = {
429878,
},
["Luftrefugium"] = {
429880,
430280,
443868,
443871,
452743,
452746,
},
["Atembare Luft"] = {
429881,
},
["Manatrank werfen"] = {
429882,
429883,
},
["Forschung beginnen"] = {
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
["Berührung von Rancora"] = {
429893,
},
["[DNT] Mythic Feather Dest Visual"] = {
429897,
},
["Düsternis von Nathreza"] = {
429899,
},
["[DNT] Ramulost Rumors Kill Credit Kiespuch"] = {
429901,
},
["Grausamkeit von Kerxan"] = {
429902,
},
["Flammengebunden"] = {
429903,
452413,
},
["Dagran Credit [DNT]"] = {
429904,
},
["[DNT] Angry Chicken - Auto Attack"] = {
429909,
},
["Soulstone Visual [DNT]"] = {
429912,
},
["[DNT]Player Cast View Egg Sacs"] = {
429914,
},
["Höllenmaschine"] = {
429917,
},
["[DNT] Witherbark Raptor - Auto Attack"] = {
429918,
},
["Kohlkopfhaufen"] = {
429920,
},
["Funken der Erweckung erzeugen"] = {
429921,
},
["[DNT] Target Point"] = {
429922,
},
["Zu viel Koffein"] = {
429924,
},
["Trogglok!"] = {
429925,
},
["Trüffel ernten"] = {
429927,
},
["Kohlkopf"] = {
429928,
429957,
},
["Gegengift werfen"] = {
429935,
429938,
},
["Erwecktes Wappen des verzauberten Wyrms"] = {
429945,
},
["Erwecktes Wappen des verzauberten Aspekts"] = {
429947,
},
["Erwecktes Wappen des verzauberten Welpen"] = {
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
["Karottenhaufen"] = {
429971,
},
["[DNT]Make Beetle Animkit"] = {
429978,
},
["Grab, Käfer, grab!"] = {
429979,
},
["Wilde Geschosse"] = {
429992,
429993,
},
["Rätselhafte Entität"] = {
429994,
},
["Schlummernder Druide"] = {
429995,
},
["Flammender Schrott"] = {
429996,
429999,
430000,
462373,
462376,
},
["Wasserverhexung"] = {
430001,
430634,
452528,
1242668,
},
["Relic Cosmetic [DNT]"] = {
430015,
},
["Tintenfischziehen abgeschlossen"] = {
430022,
},
["Schaufeln für Eadweard!"] = {
430028,
},
["Bücher für Eadweard!"] = {
430033,
},
["Speerfisch"] = {
430036,
430037,
430039,
},
["Sengende Schreie"] = {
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
["[DNT] Tod"] = {
430106,
430158,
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
["Durchnässtes Reparaturset"] = {
430115,
},
["Ferngesteuerte Fahrt"] = {
430118,
433180,
436009,
446117,
1286576,
},
["Anti-Kobyss-Kanone"] = {
430119,
430137,
430162,
430176,
},
["[DNT] Challenge to Duel 2"] = {
430122,
},
["Alternativer Sitz"] = {
430123,
},
["[DNT] Teleport to Golem Factory"] = {
430124,
},
["Entropieschild"] = {
430125,
450628,
},
["Zielschock"] = {
430129,
430147,
},
["[DNT] Make Durzan Exhausted"] = {
430130,
},
["[DNT] Make Durzan Unexhausted"] = {
430132,
},
["8.0 Holz tragen"] = {
430135,
},
["Reservekanone"] = {
430138,
},
["Bleichborkes Ast"] = {
430142,
},
["Blizzcon 2023 Footage Phase (DTM)"] = {
430143,
},
["[DNT]Verirrter Welpe 1 RP Linienaura"] = {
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
["[DNT]Verirrter Welpe 2 RP Linienaura"] = {
430152,
},
["[DNT]Verirrter Welpe 3 RP Linienaura"] = {
430153,
},
["[DNT]Verirrter Welpe 4 RP Linienaura"] = {
430154,
},
["[DNT]Verirrter Welpe 5 RP Linienaura"] = {
430155,
},
["[DNT]Verirrter Welpe 6 RP Linienaura"] = {
430156,
},
["Conversation Aura: Talk/Point/Cheer [DNT]"] = {
430159,
},
["Elementaren Schlick herstellen"] = {
430164,
},
["Löschschlag"] = {
430171,
},
["[DNT] Phasenstart-Teleport"] = {
430187,
},
["Erbeutetes Set"] = {
430190,
},
["Betreuter Stufenaufstieg der Kriegsmeute"] = {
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
["Lore kapern"] = {
430207,
},
["Eroberungspunkt zur Lorensteuerung - Einheit Ost"] = {
430211,
},
["Transportaura"] = {
430214,
},
["Eroberungspunkt zur Lorensteuerung - Einheit West"] = {
430216,
},
["[DNT] Zustandsüberprüfung"] = {
430223,
},
["Gilnearischer Streuner"] = {
430225,
},
["[DNT] Bone Pile Spawn Trigger"] = {
430233,
},
["Bubbles (DNT)"] = {
430235,
},
["[DNT] Kasten erschaffen"] = {
430237,
},
["Von Wax und Flammen"] = {
430241,
},
["Eifrige Läuterung"] = {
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
["Großzügig"] = {
430253,
462453,
462939,
462940,
470387,
1239024,
1246779,
1279394,
},
["Leere befehlen"] = {
430256,
432638,
432914,
469962,
},
["Healed a Soldier [DNT]"] = {
430258,
},
["Erinnerungen an Gilneas"] = {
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
["Gefrorenes Auftauchen"] = {
430274,
},
["Heiler der Arathi"] = {
430281,
},
["Ensemble: Gilnearische Adligentracht"] = {
430283,
},
["[DNT] Death"] = {
430290,
1219173,
1330019,
},
["Brennende Läuterung"] = {
430291,
430292,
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
["Tiefenwahl"] = {
430308,
},
["Thaumaturgie"] = {
430315,
},
["Tiefen"] = {
430317,
1221194,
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
["Rémy beschwören"] = {
430330,
},
["Muschel werfen"] = {
430333,
},
["Muschelhaufen"] = {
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
["Runen für Eadweard!"] = {
430344,
},
["Sorgfältige Experimente"] = {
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
["Reparaturanweisungen"] = {
430351,
430765,
},
["Honey Collected [DNT]"] = {
430359,
},
["Klammern"] = {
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
},
["Knochen abbürsten"] = {
430361,
},
["Charged Crystal [DNT]"] = {
430365,
},
["[DNT] Bedrohlicher Webrahmen"] = {
430367,
},
["[DNT] Impending Loom"] = {
430368,
430369,
430370,
430371,
430372,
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
["Teleportieren..."] = {
430447,
430448,
},
["[DNT] Pirate Jump - Air Override Aura"] = {
430460,
},
["Runes Appear [DNT]"] = {
430461,
},
["Strahlende Trümmer"] = {
430462,
},
["[DNT] Player Appearance Aura - Default"] = {
430467,
},
["[DNT] Pirate Double Jump - Jump Charge Dest"] = {
430468,
},
["Phase Shift Aura [DNT]"] = {
430469,
},
["Item Level"] = {
430470,
},
["Flammengetriebene Bosheit"] = {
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
["Exquisites Liebesboot"] = {
430487,
430488,
430489,
},
["Lodestone Interact [DNT]"] = {
430490,
},
["Windläufers Schutz"] = {
430498,
430500,
431428,
431429,
},
["Schattenflammenerbrechen"] = {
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
["Standarte der drakonischen Legende"] = {
430508,
},
["Das Licht zeigen"] = {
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
["Kurzlebige Flora"] = {
430533,
430563,
},
["[DNT] To Telogrus"] = {
430536,
},
["KC: Minenausrüstung"] = {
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
["Weggefegt"] = {
430555,
},
["10.2.5 HSAnn - Whizbang Portal"] = {
430556,
},
["Wurbelflitz der Wundersame erscheint!"] = {
430557,
},
["Lampe zeigen"] = {
430558,
},
["KK: Tor geöffnet"] = {
430561,
},
["Ping - Rekrutierung"] = {
430564,
},
["Valeir Stahlschuss beschwören"] = {
430567,
430568,
},
["[DNT] In Normal Phase"] = {
430569,
},
["Draenit tragen"] = {
430572,
430578,
},
["[DNT] Surging Growth"] = {
430575,
},
["Draenite Credit [DNT]"] = {
430577,
},
["Cancel Auras [DNT]"] = {
430579,
437001,
441024,
443350,
461973,
464935,
472798,
1225017,
1234704,
1235099,
1240477,
1240478,
1243001,
},
["Keimende Aura"] = {
430583,
430588,
},
["Algarischer Heiltrank"] = {
430590,
431416,
},
["Algarischer Manatrank"] = {
430591,
431418,
},
["Höhlenbewohnerschmaus"] = {
430592,
431419,
},
["Schlummerseelenserum"] = {
430593,
431422,
},
["Fassbier der stillen Schritte"] = {
430594,
},
["Fassbier der schockierenden Offenbarungen"] = {
430595,
431432,
431438,
},
["Groteske Phiole"] = {
430596,
460074,
460076,
},
["Trank des felsenfesten Fokus"] = {
430597,
431914,
},
["Fronttrank"] = {
430598,
431925,
},
["Gemäßigter Trank"] = {
430599,
431932,
},
["Trank des wiedergeborenen Geparden"] = {
430600,
431941,
},
["Fläschchen gemäßigter Aggression"] = {
430601,
431971,
},
["Fläschchen gemäßigter Schnelligkeit"] = {
430602,
431972,
},
["Fläschchen gemäßigter Vielseitigkeit"] = {
430603,
431973,
},
["Fläschchen gemäßigter Meisterschaft"] = {
430604,
431974,
},
["Fläschchen des alchemistischen Chaos"] = {
430605,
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
["Truhe entschärfen"] = {
430609,
},
["Boshaftes Fläschchen der Abrisskugel"] = {
430611,
432452,
},
["Fläschchen rettender Barmherzigkeit"] = {
430612,
432473,
},
["Phiole der geballten Genialität"] = {
430614,
432306,
},
["Phiole des klaren Blicks"] = {
430615,
432265,
},
["Phiole der verbesserten Beidhändigkeit"] = {
430616,
432304,
},
["Phiole der reichhaltigen Jahreszeiten"] = {
430617,
432286,
},
["Quecksilbersegen"] = {
430618,
},
["Quecksilberstürme"] = {
430619,
},
["Flüchtiges Gespinst"] = {
430620,
},
["Wechselhafter Stein"] = {
430621,
},
["Ominöser Ruf"] = {
430622,
},
["Ominöse Düsternis"] = {
430623,
},
["Schimmerpracht"] = {
430624,
},
["Scene Placeholder"] = {
430625,
},
["Kerzenhände"] = {
430629,
},
["Lebenskrafterzeugung"] = {
430633,
},
["Bewahrt"] = {
430635,
},
["Gaeret Velhan beschwören"] = {
430637,
430639,
},
["Lallie Feuerharnisch beschwören"] = {
430640,
430641,
},
["[DNT] Take Gift"] = {
430642,
},
["Anub'azals Pheromone"] = {
430649,
440812,
},
["Eiswindyeti erscheint!"] = {
430653,
432249,
},
["Dr. Bumm erscheint!"] = {
430654,
432251,
},
["Luftschiffkanone der Arathi"] = {
430655,
},
["Käpt'n Glubschauge erscheint!"] = {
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
["Zeichen der erweckten Stürme"] = {
430666,
},
["Zeichen der erweckten Glut"] = {
430668,
},
["Zeichen der erweckten Träume"] = {
430669,
},
["[DNT] Clone clear"] = {
430670,
},
["Kawummbot erscheint!"] = {
430675,
430691,
430693,
},
["Add Boom Area Trigger"] = {
430676,
},
["Leerenrisssturm"] = {
430679,
430683,
1252565,
1252577,
},
["Soul Ritual [DNT]"] = {
430680,
},
["Herumstreifender Donner"] = {
430681,
430684,
},
["Instabiler Leerenriss"] = {
430685,
1252578,
},
["Bummsprung"] = {
430687,
},
["Soul Ritual Beam [DNT]"] = {
430688,
},
["Major Finds - Clear All Auras [DNT]"] = {
430689,
},
["Allumfassende Entropie"] = {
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
["Schattenhingabe"] = {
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
["Finstere Jagdhunde"] = {
430707,
},
["Riverbed Repeatable - Major Find - Clear All + Despawn + Trading Post [DNT]"] = {
430708,
},
["Rauchschleier"] = {
430709,
},
["Taxi Visual [DNT]"] = {
430710,
},
["Finstere Ketten"] = {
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
["Portal: Gala der Geschenke...?"] = {
430728,
430729,
1216696,
1216697,
},
["[DNT] Attention Trigger"] = {
430730,
},
["Rizzi redet noch"] = {
430731,
},
["Sie redet immer noch"] = {
430732,
},
["Wie lange kann das noch so weitergehen?"] = {
430733,
},
["Endlich!"] = {
430734,
},
["Verkleidung: Kobold"] = {
430737,
430738,
431011,
431012,
431023,
},
["Rücklauf von Boss 2"] = {
430739,
},
["Rücklauf von Boss 2, Teleport"] = {
430740,
},
["[DNT] Pirate Double Jump - Knockback Dest"] = {
430743,
},
["Rücklauf von Boss 3"] = {
430744,
},
["Rücklauf von Boss 3, Teleport"] = {
430745,
},
["Einen Moment..."] = {
430746,
448350,
},
["Kawummbotprüfung"] = {
430749,
},
["Abgrundblase"] = {
430750,
430761,
1286704,
1289603,
},
["Kawummbotgenerator"] = {
430751,
},
["WQ - COMPLETE - Cancel Scrying AND Track for Trading Post [DNT]"] = {
430752,
},
["[DNT] Pirate Double Jump - Landing Recovery Aura"] = {
430753,
},
["Tief tauchen"] = {
430755,
},
["Grant Kill Credit: Taelloch Investigation [DNT]"] = {
430756,
},
["Smite [DNT]"] = {
430759,
},
["Abgrundruferhorn"] = {
430760,
},
["[DNT] Throw Pillow"] = {
430763,
},
["Ping: Knock Door A [DNT]"] = {
430766,
},
["Auebrys Fernbüchse"] = {
430770,
430772,
430775,
430778,
460610,
},
["Chapel Phase"] = {
430774,
},
["Essenz"] = {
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
["Exgis Gizmo"] = {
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
["Entropische Trägheit"] = {
430799,
},
["Ping: Interact 6 - Slate [DNT]"] = {
430800,
},
["Egzis Gizmo"] = {
430802,
},
["Kerzen-Ping"] = {
430804,
},
["[DNT] Pirate Jump - Jump Fall Override Aura"] = {
430807,
},
["Spieltische zerstören"] = {
430808,
},
["Anziehende Schatten"] = {
430812,
430814,
430834,
452932,
},
["Loa Ritual Bwonsamdi [DNT]"] = {
430813,
},
["Es wird finster hier drin"] = {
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
["Tisch zerstört (Rückstoß)"] = {
430824,
},
["Wasserrohr"] = {
430826,
430838,
},
["Wasserfass"] = {
430827,
},
["[DNT] Arcane Pop & Dissolve Effect"] = {
430829,
},
["Weberlist"] = {
430831,
430832,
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
["Ermächtigtes Segeln"] = {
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
["Wolkenkrähe füttern"] = {
430862,
},
["[DNT] Gurnot Guardian Aura"] = {
430863,
},
["[DNT] Pirate Double Jump - Face Vehicle Air Tracker Aura"] = {
430869,
},
["Spieltisch beschwören"] = {
430884,
},
["Tiefentest"] = {
430885,
1223297,
1224507,
1250727,
1265893,
},
["Anderer Tisch in der Nähe"] = {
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
["Wachsabsorption"] = {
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
["Permanentes Totstellen (betäubt, nicht aufspürbar, immun, WADead04 Wiederholung bei 0%)"] = {
430916,
},
["Glaspupille werfen"] = {
430921,
430924,
},
["Gemeinschaftskarte spielen"] = {
430923,
},
["Beschleunigter Start"] = {
430935,
},
["Velhan beschwören"] = {
430956,
},
["Verstärkung durch Velhan"] = {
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
1224497,
},
["[DNT] Lush Bee Flower"] = {
430964,
},
["[DNT] Lush Lasher Flower"] = {
430965,
},
["Nervenkitzel der Wildnis"] = {
430966,
},
["Seltene Karte spielen"] = {
430968,
},
["Epische Karte spielen"] = {
430969,
},
["Legendäre Karte spielen"] = {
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
["Bett machen"] = {
430976,
},
["Krabblerhilfe"] = {
430977,
430978,
},
["Erinnerungspampe"] = {
430980,
},
["[DNT] Evil Smashed"] = {
430986,
},
["[DNT] Despawn bugs"] = {
430987,
},
["Aufschütteln"] = {
430988,
},
["Assassinenaura"] = {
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
["Deckenfeger"] = {
431013,
},
["Ping - Rückzug!"] = {
431016,
},
["Wilde Karte spielen"] = {
431019,
},
["10.2.5 HSAnn - HS Minion  - Transform - Grover Tender"] = {
431020,
},
["Cosmetic Aura: Crown"] = {
431021,
},
["Brinthe beschwören"] = {
431024,
431025,
432314,
432315,
},
["Moira beschwören"] = {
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
["Frostfeuermeisterschaft"] = {
431038,
},
["Frostmeisterschaft"] = {
431039,
},
["Feuermeisterschaft"] = {
431040,
},
["Netherschwingendrache der Reiter von Azeroth"] = {
431049,
},
["Launendrache der Reiter von Azeroth"] = {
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
["Rosa Glanzexplosionen werfen"] = {
431058,
},
["Frostfeueraffinität"] = {
431064,
},
["Durchdrungener Schutz"] = {
431066,
},
["Elementaraffinität"] = {
431067,
},
["Wechselhafte Grade"] = {
431068,
},
["Wirrnetzüberreste"] = {
431070,
455520,
},
["Spielfigur 1 beschwören"] = {
431080,
},
["Leerenrissteleport"] = {
431081,
431082,
431083,
431084,
431085,
431104,
431107,
456364,
},
["Isothermischer Kern"] = {
431095,
},
["Flamme und Frost"] = {
431105,
431112,
},
["Maintain Summon - Moira [DNT]"] = {
431113,
431114,
431115,
},
["Thermale Konditionierung"] = {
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
["[DNT] Pirate - Scale Aura"] = {
431128,
},
["[DNT] Starter Pirate Gear - Health Poition"] = {
431140,
},
["Poltergeistkiefer"] = {
431141,
},
["Cancel Summon - Moira and Dagran [DNT]"] = {
431143,
},
["Schlitzerwechsel"] = {
431149,
},
["[DNT] Kill Credit - Orders"] = {
431153,
},
["Wächserne Kopie"] = {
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
["Trittwechsel"] = {
431161,
},
["Frostfeuerinfusion"] = {
431166,
431171,
},
["Jägerklassenset 10.2, Treffsicherheit, 2 Teile"] = {
431168,
},
["Spielfigur 2 beschwören"] = {
431170,
},
["Jägerklassenset 10.2, Treffsicherheit, 4 Teile"] = {
431172,
},
["Frostfeuerermächtigung"] = {
431176,
431177,
431186,
},
["Blitzeisbrand"] = {
431178,
1278079,
},
["Wachsstatue"] = {
431179,
454203,
},
["Summon Elemental [DNT]"] = {
431185,
},
["Steam - Cosmetic - All Versions"] = {
431188,
},
["Extremtemperaturen"] = {
431189,
431190,
},
["Aktuelles Fahrzeug verlassen und Zielfahrzeug verwenden"] = {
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
["Licht der Kerze"] = {
431200,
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
["Teufelsenergie verbreiten"] = {
431218,
},
["[DNT] 11.0 Z1 - Max Level - Storm Rook Sidewinder (RPS)"] = {
431234,
},
["[DNT] Void Zone - Cancel Racial Passives - BRUTE FORCE - Offset Racial Stats"] = {
431235,
},
["Leerenleuchtrakete"] = {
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
["Verkleidungshinweis"] = {
431243,
},
["Convo-Ping - Wachsraum betreten"] = {
431244,
},
["Convo-Ping - Wachsimus gestorben"] = {
431245,
},
["Convo-Ping - Thronsaal betreten"] = {
431246,
},
["Convo-Ping - Tropfbert gestorben"] = {
431247,
},
["Convo-Ping - Krone im Besitz"] = {
431248,
},
["Kanonenfeuer!"] = {
431255,
},
["Brennende Aura"] = {
431256,
},
["Questabschließer"] = {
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
["Bodenwelle - Abbremsen"] = {
431276,
},
["Zurückgestoßen"] = {
431278,
465855,
465857,
},
["[DNT]Periodic Aura - Barn Dust Missiles"] = {
431279,
},
["Kriegsmeutenkarte für überall gleichzeitig"] = {
431280,
},
["Drakonische Belobigung"] = {
431284,
},
["Brennendes Leuchtfeuer"] = {
431285,
431288,
431295,
431353,
431643,
431700,
},
["Kerzenkampf"] = {
431291,
},
["KCtP: Weapon Crate [DNT]"] = {
431292,
},
["Dunkelschollen"] = {
431304,
431305,
},
["Ping Farmers to Equip via Event [DNT]"] = {
431306,
},
["Interact with Weapon Crate - Placing [DNT]"] = {
431307,
},
["Verlangsamende Schatten"] = {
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
["Wissensbombe"] = {
431318,
431321,
431343,
431344,
431361,
},
["Schattenkohlenpfanne"] = {
431319,
},
["Wachsgeschoss"] = {
431322,
461879,
},
["[DNT] Cosmic Void Channeling"] = {
431324,
443653,
1220963,
1252378,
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
["Hacke inspizieren"] = {
431334,
},
["Gefrorene Betäubung"] = {
431336,
},
["Teufelskohlenpfanne"] = {
431338,
},
["Flammenkohlenpfanne"] = {
431339,
},
["[DNT] To Eredath"] = {
431342,
1310415,
},
["Feuerereignis"] = {
431345,
},
["Kluft des Tishataan"] = {
431346,
},
["Dump Area Trigger"] = {
431347,
1220532,
},
["[DNT] Pirate Double Jump - Landing Recovery Jump Override"] = {
431351,
},
["[DNT] Pirate Double Jump - Knockback Gravity"] = {
431356,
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
["[DNT] Alleria Shoots Bow - Missile"] = {
431363,
443861,
443863,
443873,
1233608,
1233872,
},
["Quälender Strahl"] = {
431364,
431365,
},
["[DNT] Pirate Double Jump - Lock Player Jump Action"] = {
431367,
},
["Chance tragen"] = {
431370,
},
["Aufgerolltes Seil"] = {
431371,
},
["Lampe untersuchen"] = {
431374,
},
["Wachständer"] = {
431378,
},
["Tasche untersuchen"] = {
431379,
},
["Gebietsprüfung"] = {
431385,
431387,
448641,
},
["Himmelshammer"] = {
431398,
431625,
},
["Taxisprung"] = {
431400,
431403,
},
["Hoch!"] = {
431401,
455336,
},
["Leuchtkraft"] = {
431402,
},
["Solaranmut"] = {
431404,
},
["Wille der Morgendämmerung"] = {
431406,
431462,
431467,
431752,
456779,
},
["Anhaltendes Strahlen"] = {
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
["10.2.5 HSAnn - Boss Fight - Trash Mob Dies"] = {
431417,
},
["Überreste wiederbeleben"] = {
431420,
431421,
},
["Vorsichtig auftreten"] = {
431424,
},
["Avatar der Sonne"] = {
431425,
431907,
431910,
431911,
431939,
463073,
463074,
463075,
},
["Luchsleine"] = {
431430,
431465,
},
["Runic Circle [DNT]"] = {
431431,
},
["Zeremonielles Draeneigewand"] = {
431434,
},
["Schnurrmeister beschwören"] = {
431437,
431440,
},
["Grimoire"] = {
431439,
},
["Chronoflamme"] = {
431442,
431483,
431582,
431583,
431584,
},
["Chronoflammen"] = {
431443,
1237591,
},
["Schockierend aufgedeckt"] = {
431444,
},
["Stone Trigger Visual [DNT]"] = {
431445,
},
["Ewige Sonne"] = {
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
["Eifrige Rechtschaffenheit"] = {
431463,
},
["Wache des Templers"] = {
431464,
431469,
},
["Schattenhüpfer beschwören"] = {
431471,
431472,
},
["Spinnweben werfen"] = {
431473,
},
["Hidden Aura [DNT]"] = {
431475,
},
["Gleißende Strahlen"] = {
431480,
431481,
},
["Morgenstern"] = {
431482,
431539,
431568,
},
["Instabilitätsmatrix"] = {
431484,
},
["Zunderkasten werfen"] = {
431485,
},
["Dämmerturmlicht"] = {
431486,
441966,
},
["Geisterhaft, kosmetisch"] = {
431487,
1263251,
},
["[DNT] 11.0 Z1 - Theater - Award Participation (RPS)"] = {
431490,
469235,
},
["Besudeltes Schlitzen"] = {
431491,
},
["Dunkelklinge"] = {
431493,
},
["Schwarzer Grat"] = {
431494,
453860,
},
["Illusorischer Köder"] = {
431495,
431521,
431528,
445131,
445135,
445136,
463312,
463313,
},
["Fahrzeug anpingen, um Illusion zu wirken"] = {
431499,
445128,
},
["Manasphäre"] = {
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
["Entstehende Erinnerung"] = {
431503,
431506,
431509,
},
["Seltsame Dämpfe"] = {
431504,
431516,
},
["Erinnerung erleben"] = {
431505,
431507,
431508,
},
["Kobyssköder für Alphakreatur"] = {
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
["Seltsamer Behälter"] = {
431530,
431545,
},
["Himmelsbeben"] = {
431533,
431536,
},
["[DNT] Holding Flowers"] = {
431535,
},
["Präzise Macht"] = {
431548,
},
["Schreie der Erlösung"] = {
431550,
},
["Zornige Herabkunft"] = {
431551,
},
["Erbeuteter Krug"] = {
431553,
},
["Drangsalieren"] = {
431554,
431555,
431558,
431561,
440022,
440023,
440026,
},
["Zerschmetterte Hüfte"] = {
431569,
},
["An Fleisch laben"] = {
431571,
442794,
},
["Cordycepsverkalkung"] = {
431578,
},
["Visual: Impaled Human"] = {
431580,
},
["Unterhaltungsstart"] = {
431590,
},
["Archive von Azeroth: Grabungen am Flussbett, Observatorium der Eintracht und Verlorenen Athenäum"] = {
431591,
},
["Archive von Azeroth: Grabung am Sitz des Schwingenfürsten, Verbotene Insel"] = {
431592,
},
["Archive von Azeroth: Grabung auf der Drachenschädelinsel, Verbotene Insel"] = {
431593,
},
["Archive von Azeroth: Grabung an Igiras Wacht, Zaralekhöhle"] = {
431594,
},
["Archive von Azeroth: Grabung am Blick von Neltharion, Zaralekhöhle"] = {
431595,
},
["Wagen schieben"] = {
431596,
459047,
459048,
},
["Strahlendes Überbleibsel zertrümmern"] = {
431597,
431598,
},
["Gefährten beschwören"] = {
431599,
},
["Dynamit!"] = {
431603,
431609,
447288,
},
["[DNT] Unpainted Scenery"] = {
431607,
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
["Umbralansturm"] = {
431637,
431638,
431660,
},
["Grant Kill Credit: Interact 5 - Slate [DNT]"] = {
431642,
},
["Herdstein"] = {
431644,
},
["Grant Kill Credit: Interact 6 - Slate [DNT]"] = {
431646,
},
["Vorrang"] = {
431654,
431657,
},
["Grant Kill Credit: Knock on Door E [DNT]"] = {
431661,
},
["Kanalisierung: Dunkle Wassermagie auf Ziel"] = {
431665,
452280,
},
["Wandklettern"] = {
431667,
435425,
1226763,
},
["Void Zone - Loot Chest - Kill Credit and Object Tracker"] = {
431671,
},
["Zischgesang"] = {
431674,
},
["Hirschpanzerpheromone"] = {
431682,
},
["Gleiterpheromon"] = {
431686,
},
["Höhere Berufung"] = {
431687,
},
["Grimmwebenfesseln"] = {
431697,
},
["[DNT] Challenge Arathi Recruit"] = {
431701,
},
["Verstand ausgraben"] = {
431702,
456748,
},
["ReverseCast: Rekrut der Arathi herausfordern"] = {
431703,
},
["Endlose Möglichkeiten"] = {
431709,
},
["Überbrücken"] = {
431710,
431712,
431797,
},
["Seidener Klingendraht"] = {
431713,
431714,
},
["Adept von Nozdormu"] = {
431715,
},
["Schicksalsfaden"] = {
431716,
432895,
432896,
443515,
443519,
443590,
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
["Beschworene Kriechermine"] = {
431719,
},
["Stibitzter Sprengstoff"] = {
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
["Hochheiliger Kreuzzug"] = {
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
["Rekrutieren..."] = {
431739,
},
["Umhang des ewigen Potenzials"] = {
431760,
},
["Behauen"] = {
431762,
1269612,
1269618,
1269620,
1269621,
1269622,
1279711,
1306484,
1306485,
1309606,
},
["Grant Kill Credit: Investigate Cry for Help [DNT]"] = {
431763,
},
["RTC abspielen: Magni beschützt Dagran"] = {
431764,
1267075,
},
["Netzkanalisierung"] = {
431770,
},
["Taube Gliedmaßen"] = {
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
["Waffe - Nathans Test"] = {
431782,
},
["11.0 Z1 - Q02 - Accept - Korgran (YGR)"] = {
431786,
},
["Tasche mit erweckten Wappen des Wyrms"] = {
431789,
},
["Rennzeiten: Höllenfeuerhatz"] = {
431798,
},
["Rennzeiten: Echsenkesseleskapade"] = {
431799,
},
["Rennzeiten: Schergratschererei"] = {
431800,
},
["Rennzeiten: Telaartrauma"] = {
431801,
},
["Rennzeiten: Messerdornhöhenhast"] = {
431802,
},
["Rennzeiten: Auchindoundreh"] = {
431803,
},
["Rennzeiten: Feger der Festung der Stürme"] = {
431804,
},
["Rennzeiten: Shattrathsegelei"] = {
431805,
},
["Rennzeiten: Schattenmondsprint"] = {
431806,
},
["Rennzeiten: Biokuppelbahn"] = {
431807,
},
["Rennzeiten: Totschlägertransit"] = {
431808,
},
["Rennzeiten: Skettissause"] = {
431809,
},
["Rennzeiten: Teufelsgrubentumult"] = {
431810,
},
["Ausbrechendes Herz"] = {
431811,
},
["Update Player Phase/Auras and Tracking Quest [DNT]"] = {
431814,
},
["Lehnen"] = {
431815,
1286439,
},
["Oger der Felsfäuste erscheint!"] = {
431817,
432250,
},
["Schläger erscheint"] = {
431818,
},
["Ausführen"] = {
431819,
},
["Lampenanzünderboot beschwören"] = {
431822,
431823,
444969,
444971,
447507,
447509,
447511,
},
["Wasserpfadanweisungen"] = {
431824,
},
["Lebhafte Tasche mit Traumwappen des Wyrms"] = {
431825,
},
["Ernterteil"] = {
431828,
431830,
431837,
},
["Lampenanzünderboot beschwören, zurücksetzen"] = {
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
["Meister des Schicksals"] = {
431840,
431846,
436156,
},
["Weg finden"] = {
431844,
},
["Würze geben"] = {
431847,
},
["[DNT] EAB Spot Transport"] = {
431850,
432641,
432826,
432833,
447263,
},
["Hauptsteuerungsrad"] = {
431855,
},
["Gähnender Korb mit erweckten Wappen des Aspekts"] = {
431857,
},
["Rastloser Beutel mit erweckten Wappen des Drachen"] = {
431859,
},
["Unvorhersehbare Maulwurfmaschine"] = {
431860,
},
["Unveränderlich"] = {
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
["Lebhafte Tasche mit erweckten Wappen des Wyrms"] = {
431867,
},
["[DNT] Item Purchase Check"] = {
431869,
},
["Unerschütterlich"] = {
431870,
1239581,
1307145,
},
["Faerin beschwören"] = {
431871,
439068,
},
["Temporalität"] = {
431872,
431873,
},
["Zeitdopplung"] = {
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
["Wacker und herzlich"] = {
431881,
},
["[DNT] Starter Pirate Gear - Consumable"] = {
431882,
},
["Standhaft"] = {
431885,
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
["Kleine Schlüsselflamme"] = {
431892,
436047,
436048,
},
["Glutbräu tragen"] = {
431895,
437165,
},
["Rüpelschrei"] = {
431896,
431897,
452418,
},
["Glutbräu werfen"] = {
431902,
431906,
432179,
432182,
432183,
434573,
450393,
},
["Aufgestiegenenaufdeckung"] = {
431920,
},
["[DNT] Barrel Explosion - On Hit"] = {
431923,
},
["Entwachsen"] = {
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
["Einwebender Rückzug"] = {
431934,
431935,
},
["Segen des Lampenanzünders"] = {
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
["Diabolisches Ritual: Oberanführer"] = {
431944,
},
["Rüpelhafte Gäste"] = {
431948,
1256706,
},
["Feiner seidiger Sonnenschirm"] = {
431949,
},
["Heilung des Lampenanzünders"] = {
431953,
},
["Außer Atem"] = {
431958,
},
["Drohnen rufen"] = {
431960,
449072,
458271,
},
["Fliegendes Wachs"] = {
431968,
431997,
432000,
},
["Fläschchen"] = {
431970,
},
["[DNT] Win BULL-E"] = {
431976,
},
["[DNT] Win Barrels o' Fun"] = {
431977,
},
["Minenlorenaufspürer"] = {
431978,
},
["Phase Out"] = {
431979,
},
["Umgebungsbereich-Ping"] = {
431983,
},
["Zeitkonvergenz"] = {
431984,
431991,
},
["Schwarzblut"] = {
431985,
432003,
432009,
432011,
432032,
433656,
433658,
433660,
433665,
434275,
438601,
439482,
443311,
443312,
445420,
445435,
445518,
445961,
448137,
448139,
448140,
448141,
448148,
451003,
451023,
451042,
451836,
455406,
455408,
459768,
459769,
459771,
461824,
461825,
462439,
474143,
474194,
1215912,
1240924,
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
["Goldene Gelegenheit"] = {
432004,
},
["Partikel der Beschleunigung"] = {
432008,
432060,
432061,
432101,
},
["Umgebungsbereich-Ping (2)"] = {
432010,
},
["Panzersplitter"] = {
432026,
},
["Brutaler Reißzahn"] = {
432028,
},
["Greifendes Blut"] = {
432031,
433662,
},
["Schlitzende Bedrohung"] = {
432035,
432036,
},
["Kerzenerhellte Besserung"] = {
432037,
432038,
},
["Buch lesen"] = {
432040,
1301850,
},
["Rennzeiten: Halunkeneck-Heuler"] = {
432043,
},
["Rennzeiten: Dolchbucht-Durchrasen"] = {
432044,
},
["Rennzeiten: Schwarzwassersprudeln"] = {
432045,
},
["Rennzeiten: Zul'Drak-Zephir"] = {
432046,
},
["Rennzeiten: Schaulauf der Schöpfer"] = {
432047,
},
["Rennzeiten: Kristallsangkrise"] = {
432048,
},
["Rennzeiten: Drachenödendrachenflug"] = {
432049,
},
["Rennzeiten: Zitadellenzugabe"] = {
432050,
},
["Rennzeiten: Sholazarraserei"] = {
432051,
},
["Rennzeiten: Geothermischer Galopp"] = {
432052,
},
["Faerin - Erschaffungsaura"] = {
432053,
},
["Rennzeiten: Gundrak-Überholspur"] = {
432054,
},
["Rennzeiten: Kaltarraaufstieg"] = {
432055,
},
["[DNT] Void Zone - Creature Control - Aura - Rare Tracker"] = {
432057,
},
["Kerzenscheinsengen"] = {
432059,
456263,
},
["Lodernde Hitze"] = {
432065,
},
["Glibberkontanimierung"] = {
432073,
},
["Kontaminationsglibber"] = {
432074,
},
["[DNT] Whizbang Kill Credit"] = {
432081,
},
["[DNT] 10.2 - Weekly Seed Wrapper Quest Flagger"] = {
432102,
},
["Gut gewässert"] = {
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
["Kosmische Singularität"] = {
432117,
439680,
439683,
447504,
},
["Fesselzahn"] = {
432118,
444260,
},
["Tückisches Spalten"] = {
432120,
432220,
},
["Grundgestein werfen"] = {
432121,
432122,
},
["10.2.5 HSAnn - HS Minion  - Transform - Ancient of Lore"] = {
432123,
},
["10.2.5 HSAnn - HS Minion  - Transform - Baron Geddon"] = {
432126,
},
["Vergifteter Panzer"] = {
432127,
449896,
},
["10.2.5 HSAnn - HS Spell  - Buff - Blessing of Kings"] = {
432128,
},
["Hervorbrechende Gespinste"] = {
432130,
432132,
432161,
433843,
433844,
433845,
},
["Kerzenerhelltes Bollwerk"] = {
432131,
432133,
},
["Eingesponnener Hieb"] = {
432136,
},
["Eisiger Schlitzer"] = {
432141,
},
["Dragonriding: AdvFlyFlapUp - Mounted (One-Shot) [DNT]"] = {
432157,
},
["Dragonriding: AdvFlyDown (+AdvFlyDownEnd) - Mounted [DNT]"] = {
432158,
},
["Event if Ch3 Q05a/b Both Accepted [DNT]"] = {
432169,
},
["Truppen befehligen"] = {
432173,
},
["Mark Target (DNT)"] = {
432174,
432175,
},
["Carrying A Box [DNT]"] = {
432176,
},
["Dragonriding: AdvFlyRollEnd >AdvFlyDown (+AdvFlyDownEnd) - Mounted [DNT]"] = {
432184,
},
["Heißer Honig"] = {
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
["Lodernder Rülpser"] = {
432198,
432203,
},
["Geordneter Gartenbau"] = {
432204,
},
["[DNT] Pick Up Loot Animation"] = {
432221,
},
["[DNT] Standing Still With Cane"] = {
432224,
},
["[DNT] Killed a Lynchpin"] = {
432230,
},
["Gedenkstättenpfleger befreien"] = {
432244,
},
["Brann rufen"] = {
432245,
433122,
440350,
440351,
},
["Auf einem Wagen"] = {
432247,
432253,
},
["Pfad des uralten Gefängnisses"] = {
432254,
},
["Pfad des bitteren Vermächtnisses"] = {
432257,
},
["Pfad des sengenden Traums"] = {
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
["Besonders aufmerksam"] = {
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
["Eisensang verletzt"] = {
432335,
432358,
},
["Arbeitervesper"] = {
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
["Arsenal: Himmelsgeborene Quel'Serrar-Klingen"] = {
432347,
},
["Teleport Cosmetic [DNT]"] = {
432349,
},
["Zum letzten Szenarioschritt springen"] = {
432350,
},
["Kohlenbeckenping"] = {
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
["Riesiges Überbleibsel"] = {
432359,
432361,
432621,
432622,
443119,
443120,
443178,
},
["A aufräumen"] = {
432370,
},
["B aufräumen"] = {
432371,
},
["C aufräumen"] = {
432372,
},
["D aufräumen"] = {
432373,
},
["E aufräumen"] = {
432374,
},
["F aufräumen"] = {
432375,
},
["G aufräumen"] = {
432376,
},
["H aufräumen"] = {
432377,
},
["I aufräumen"] = {
432378,
},
["J aufräumen"] = {
432380,
},
["Brennende Kohlenpfanne"] = {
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
["Klassische Geister"] = {
432404,
},
["Spirituelle Konzentration"] = {
432405,
},
["Sperrender Biss"] = {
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
["Netzpeitsche"] = {
432414,
},
["Verräterischer Hieb"] = {
432416,
},
["[DNT] Life Beam"] = {
432418,
},
["Fatales Fläschchen"] = {
432429,
},
["Schmerzliches Spalten"] = {
432432,
},
["[DNT] Void Zone - Grant Experience - Kill Creature - T2 - Rare Elite"] = {
432436,
},
["Entflammender Schrecken"] = {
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
["Stygische Saat"] = {
432448,
432454,
},
["Nerubereier"] = {
432451,
459303,
},
["[DNT] Remove a Poster"] = {
432453,
},
["Edler fliegender Teppich"] = {
432455,
},
["Abrisskugel"] = {
432457,
1213845,
1213848,
},
["Juckendes Wasser"] = {
432458,
},
["Brutaler Rächer"] = {
432460,
},
["Hammerfall"] = {
432463,
1224051,
},
["10.2.5 HSAnn - HS Spell  - Buff - Preparation"] = {
432464,
},
["10.2.5 HSAnn - HS Spell  - Buff - Jive Insect"] = {
432469,
},
["Schlüsselhälften zusammensetzen"] = {
432471,
},
["Rettende Barmherzigkeit"] = {
432475,
},
["[DNT] Read Message"] = {
432476,
},
["[DNT] Create Message"] = {
432477,
},
["'Heilige Bewaffnung' überschreiben"] = {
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
["Sarge"] = {
432486,
},
["[DNT] Ping Guardian Alleria"] = {
432489,
443000,
},
["Sengende Axt"] = {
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
["Entenverkleidung"] = {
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
["Boshaftes Fläschchen des manifestierten Jähzorns"] = {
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
["In die Ferne reiten"] = {
432503,
},
["Pflanze richten"] = {
432504,
432505,
},
["Umbralbarriere"] = {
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
["Explosive Krähenfüße"] = {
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
["In die Schatten verschwinden"] = {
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
["Majestätischer Azurpfau"] = {
432558,
},
["Feuerstein und Zunder"] = {
432561,
1272120,
},
["Strahlender Sonnenpfau"] = {
432562,
},
["Manifestierter Jähzorn"] = {
432563,
},
["Funkelnder Zwielichtpfau"] = {
432564,
},
["Schwarzer Hagel"] = {
432565,
432603,
432606,
},
["Unterwasserbarriere"] = {
432566,
432570,
},
["Keine Aufgaben"] = {
432567,
432683,
},
["[DNT] Return"] = {
432572,
},
["Abgeklungene Wut"] = {
432574,
},
["Warteraum"] = {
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
["Niffen reiten"] = {
432590,
432591,
},
["Kanonenfutter"] = {
432593,
},
["Feengestalt"] = {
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
["Tonschuppenhornschreiter"] = {
432610,
},
["Endloser Zorn"] = {
432615,
452244,
},
["Riesiges Überbleibsel beisteuern"] = {
432623,
432632,
},
["Unangefochtene Dominanz"] = {
432626,
432629,
},
["Urteilsfähige Himmel"] = {
432630,
},
["Außerhalb des Kampfes"] = {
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
["[DNT] Weaver Rep Turn-In"] = {
432669,
434577,
434583,
434804,
434805,
434806,
434807,
},
["Scharfmaul beschwören"] = {
432670,
},
["Cosmetic Transform [DNT]"] = {
432672,
437483,
438307,
438314,
},
["Beute stehlen"] = {
432673,
},
["Rückzug graben"] = {
432678,
},
["Überreste plündern"] = {
432684,
432780,
},
["Dämonische Kunst: Mutter des Chaos"] = {
432794,
},
["Dämonische Kunst: Grubenlord"] = {
432795,
},
["Solidarität"] = {
432802,
},
["Sarge, regelmäßig"] = {
432803,
},
["Vorwarnung"] = {
432804,
},
["Training Spell - Kill Credit"] = {
432808,
},
["Übungszauber - Unterhaltung beginnen"] = {
432809,
},
["Taktischer Schlag"] = {
432813,
439147,
439148,
439149,
},
["Diabolisches Ritual: Mutter des Chaos"] = {
432815,
},
["Diabolisches Ritual: Grubenlord"] = {
432816,
},
["Testalchemiekategorie"] = {
432817,
},
["Visual: Faerin Channeled shield"] = {
432819,
},
["Hinweis auf Haihinterhalt"] = {
432820,
432823,
432853,
},
["Geteilte Entschlossenheit"] = {
432821,
},
["Fürchtet nicht das Böse"] = {
432834,
1265541,
},
["Götze des finalen Willens"] = {
432842,
458053,
459028,
459029,
459033,
459034,
459038,
459039,
},
["Nelli"] = {
432844,
},
["Ping: Foreman's office found [DNT]"] = {
432849,
},
["Übungszauber - Sichtbare Aura"] = {
432850,
},
["Übungszauber - Unsichtbare Aura"] = {
432851,
},
["Übungszauber - Doppeleffekte"] = {
432852,
},
["Schwarze Splitter"] = {
432854,
432855,
432856,
},
["Blumen werfen"] = {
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
["Waffen niederlegen"] = {
432866,
},
["Bollwerk der Schwachen"] = {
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
["Tiefenlied"] = {
432871,
},
["Schwarzblutkugel"] = {
432876,
443029,
443030,
443041,
},
["Algarischen Fläschchenkessel vorbereiten"] = {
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
["Konstruktionsfenster: Algarischer Fläschchenkessel"] = {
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
["Buggsy"] = {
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
["Zähe Dunkelheit"] = {
432909,
441216,
441222,
441289,
443150,
447146,
459961,
},
["Aura der Alten Götter"] = {
432918,
},
["Tiefenliedresonanz"] = {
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
["Grimoire des uralten Beobachters"] = {
432954,
},
["Verletzten Irdenen retten"] = {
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
["Algarischer Fläschchenkessel"] = {
432962,
},
["Algarischer Trankkessel"] = {
432963,
},
["Alarmierender Schrei"] = {
432967,
},
["Phasenvorstoß"] = {
432969,
435403,
435410,
446819,
},
["Prayer Visual [DNT]"] = {
432970,
},
["Abstoßendes Spucken"] = {
432982,
439177,
},
["Gunked! [DNT]"] = {
432986,
},
["Unerbittliches Streitross"] = {
432990,
442221,
442264,
},
["Band der Gemeinschaft"] = {
432992,
433710,
},
["Optimiertes Relikt"] = {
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
["Extraktionsschlag"] = {
433002,
},
["Folgeangriff"] = {
433003,
},
["[DNT]End Fight"] = {
433004,
433005,
467189,
467190,
},
["Segen der Schmiede"] = {
433011,
434132,
434255,
},
["Teleport von Amirdrassil nach Sturmwind"] = {
433012,
},
["Gesegnete Sicherheit"] = {
433015,
433019,
},
["Atemtransfer"] = {
433016,
433027,
},
["Teleport von Amirdrassil zum Hyjal"] = {
433017,
},
["Portal zum Hyjal"] = {
433018,
},
["Teleport zur Dunkelküste"] = {
433020,
},
["Teleport von Amirdrassil zur Dunkelküste"] = {
433021,
433022,
},
["Portal zur Dunkelküste"] = {
433023,
},
["Teleport von Amirdrassil nach Val'sharah"] = {
433024,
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
["Teleport von der Dunkelküste nach Bel'ameth"] = {
433037,
444643,
},
["Portal nach Bel'ameth"] = {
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
["Trügerischer Schritt"] = {
433040,
444915,
444920,
},
["Fahle Illusion"] = {
433041,
444928,
},
["Teleport vom Hyjal nach Bel'ameth"] = {
433050,
444646,
},
["Nekrotisches Ende"] = {
433054,
433057,
445252,
445255,
},
["Teleport von Val'sharah nach Bel'ameth"] = {
433055,
444654,
},
["Rucksack voller Steinbrocken"] = {
433061,
},
["Cancel Rock Backpack [DNT]"] = {
433062,
},
["Mischungs-Missgeschick"] = {
433063,
},
["Carry Ribbon [DNT]"] = {
433069,
},
["Fishing (Blue Fishing Pole + Azsuna Bobber) [DNT]"] = {
433070,
},
["Hearthstone-Sieg"] = {
433071,
},
["Da stimmt was nicht"] = {
433072,
433648,
},
["Fishing (Blue Fishing Pole + Suramar Bobber) [DNT]"] = {
433073,
},
["Hearthstone-Niederlage"] = {
433074,
},
["Fishing (Bamboo Fishing Pole + Valsharah Bobber) [DNT]"] = {
433075,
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
["Formulierter Mut"] = {
433087,
},
["10.2.5 HSAnn - HS Minion  - Transform - Ragnaros"] = {
433092,
},
["[DNT] Highlight Aura"] = {
433093,
1268725,
},
["Bienatrix"] = {
433098,
},
["Eitrig"] = {
433099,
433649,
},
["10.2.5 HSAnn - HS Minion  - Transform - Abomination"] = {
433101,
},
["10.2.5 HSAnn - HS Minion  - Deathrattle - Abomination"] = {
433103,
},
["Göttliche Führung"] = {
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
["Janis Segen"] = {
433109,
},
["Wiederbelebungspunkt"] = {
433110,
1248809,
},
["Auf Auge kanalisieren"] = {
433111,
433487,
433489,
433491,
433494,
433497,
},
["Auge klicken"] = {
433112,
433488,
433490,
433492,
433495,
433498,
},
["Träger der Flamme"] = {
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
["Waffen kopieren"] = {
433128,
1264619,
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
["Ausreden lassen"] = {
433132,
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
["Nicht sammelbare Karte spielen"] = {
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
["Teleport von Amirdrassil nach Mondfeder"] = {
433171,
},
["Portal zur Mondfederfeste"] = {
433173,
},
["Teleport der Mondfederfeste nach Bel'ameth"] = {
433174,
},
["Heiliger Flammenwerfer"] = {
433176,
},
["Erbeutetes Erz"] = {
433179,
},
["Späher untersuchen"] = {
433181,
},
["Tranküberschuss"] = {
433187,
},
["Fläschchenüberschuss"] = {
433188,
},
["10.2.5 HSAnn - HS Minion  - Transform - Cairne Bloodhoof"] = {
433192,
},
["10.2.5 HSAnn - HS Minion  - Transform - Baine Bloodhoof"] = {
433193,
},
["Hearthstone-Karte: Scharlachrote Fanatikerin"] = {
433197,
},
["Nachtflut"] = {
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
["Gefährlicher Strahl"] = {
433200,
442528,
462892,
462898,
462922,
},
["[DNT] Quest - Kill Credit - Picked Up - Item"] = {
433201,
},
["Hearthstone-Karte: Schattenwort: Ruin"] = {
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
["Sichtbare Aura"] = {
433223,
},
["Unsichtbare Aura"] = {
433229,
},
["Phiolenüberschuss"] = {
433230,
},
["Conversation/Kill Credit"] = {
433231,
},
["Stalaktitenschmetterer"] = {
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
["Nachtklaue beschwören"] = {
433243,
433247,
},
["Minenlorenexplosion"] = {
433245,
},
["[DNT] Scenario Aura"] = {
433250,
},
["Explosion Timer [DNT]"] = {
433258,
433259,
},
["Wille der Maschine"] = {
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
["Wilde blaue Kampfschildkröte"] = {
433281,
},
["Erzwurf"] = {
433285,
453857,
},
["Spider Kill Credit [DNT]"] = {
433289,
},
["Nebb and Snubjaw Conversation [DNT]"] = {
433291,
},
["Algarischen Trankkessel vorbereiten"] = {
433292,
433293,
433294,
},
["Konstruktionsfenster: Algarischer Trankkessel"] = {
433295,
},
["Algari Potion Cauldron Tracker (DNT)"] = {
433296,
433297,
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
["Parasitischer Befall"] = {
433301,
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
["Holding an Egg [DNT]"] = {
433308,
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
["Ensemble: Lavendelkollektion des Frühlingsfeiernden"] = {
433352,
},
["[DNT] Item - Rocket - Land"] = {
433353,
},
["Rückkehr zum Dungeoneingang"] = {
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
["Wand aus Schwarmstacheln"] = {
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
["Edelstein extrahieren"] = {
433397,
436521,
1223467,
},
["[DNT] Tutorial Complete"] = {
433399,
},
["Krabblersturmangriff"] = {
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
["Netzmine"] = {
433409,
433419,
},
["Ängstlicher Schrei"] = {
433410,
},
["Evakuiert"] = {
433413,
},
["Kill Credit - Large [DNT]"] = {
433415,
},
["Override Bar [DNT]"] = {
433416,
460465,
472569,
},
["Von der Sturmkrähe absitzen"] = {
433420,
434516,
},
["Nerubische Seidenballonmine - Lang"] = {
433423,
},
["Gryphadin beschwören"] = {
433424,
},
["Gespinst verblassen lassen - 2,5"] = {
433429,
433437,
},
["Gespinst - 2,5"] = {
433430,
},
["Leichenerschaffungsmarker"] = {
433431,
},
["Gespinst - 5"] = {
433435,
453926,
},
["[DNT] Alleria holding blade"] = {
433439,
},
["Gespinst - 10"] = {
433440,
453944,
},
["Gespinst verblassen lassen - 10"] = {
433441,
},
["Netzabschuss"] = {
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
["Grimoire des verdammten Beobachters"] = {
433451,
},
["Grimoire des eifernden Beobachters"] = {
433452,
},
["Neruber"] = {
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
["[DNT] Revive Teammate - Override"] = {
433470,
},
["[DNT] Revive"] = {
433471,
},
["Phasenklingen"] = {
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
["[DNT] Web Wall - Aura"] = {
433493,
},
["Fluchtflieger besteigen"] = {
433496,
442291,
},
["Erbeutete Fackel"] = {
433500,
436338,
440810,
},
["Biss des Reißzahns"] = {
433509,
},
["Besatzungsmitglied wiederbeleben"] = {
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
["Kneel Working with Nail [DNT]"] = {
433538,
},
["Brushing [DNT]"] = {
433540,
471611,
1301524,
},
["Hearthstone-Karte: Cairne Bluthuf"] = {
433543,
},
["Elanvorrat"] = {
433547,
},
["Kristallisierung"] = {
433549,
433666,
433667,
433668,
433670,
433673,
453210,
453250,
},
["Ritus der Heiligung"] = {
433550,
433568,
},
["10.2.5 HSAnn - HS Minion  - Transform - Arcane Golem"] = {
433553,
},
["Goldenes Ei ziehen"] = {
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
["Bewegung des goldenen Eis"] = {
433563,
443467,
},
["10.2.5 HSAnn - HS Minion  - Battlecry - Grover Tender"] = {
433564,
},
["Nebb Follower Maintain Aura [DNT]"] = {
433566,
},
["Maulwurfmaschineneingang"] = {
433567,
},
["10.2.5 HSAnn - HS Minion  - Battlecry - Arcane Golem"] = {
433570,
},
["Ritus der Vereidigung"] = {
433583,
433584,
433682,
},
["Vollgespritzt!"] = {
433600,
433651,
},
["10.2.5 HSAnn - HS Table - Table Turn Aura"] = {
433601,
},
["Flame Visual"] = {
433602,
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
["Wem die Stunde schlägt"] = {
433618,
},
["Maulwurfmaschine rufen"] = {
433642,
433643,
435558,
1217905,
1217906,
},
["Ensemble: Lavendelkleidung des Frühlingsfeiernden"] = {
433644,
},
["Alternate End [DNT]"] = {
433645,
},
["10.2.5 HSAnn - HS Minion  - Transform - Gnoll - Hogger End of Your Turn"] = {
433652,
},
["Erbeuteter Schatz"] = {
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
["Roskas Wassertotem"] = {
433676,
},
["[DNT] Clues Kill Credit"] = {
433680,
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
["Minenlore verlassen"] = {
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
["Erdberster"] = {
433712,
433714,
433715,
},
["Eins mit der Dunkelheit"] = {
433716,
},
["Aegis von Eisenschmiede"] = {
433720,
434904,
463154,
},
["Ursprüngliches Quellwasser"] = {
433726,
},
["Spinnweben durchschneiden"] = {
433727,
433756,
433836,
},
["Geläutertes Quellwasser"] = {
433734,
434218,
},
["[DNT] Eadweard Area"] = {
433735,
},
["Gnomisches Gravitationssprungbrett"] = {
433743,
433744,
433783,
433784,
433787,
433789,
433793,
433851,
},
["Endloser Schwarm"] = {
433746,
433747,
433781,
450969,
450981,
1242046,
},
["Schützendes Wachstum"] = {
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
["Auferstandener Ehrgeiz des Verräters"] = {
433763,
},
["Gryphon Ride [DNT]"] = {
433764,
433767,
439842,
1312039,
1312041,
},
["Auge des Schwarms"] = {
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
["Packendes Schlitzen"] = {
433785,
},
["Immune to Prey [DNT]"] = {
433788,
},
["Beutel mit erweckten Wappen des Drachen"] = {
433790,
},
["Reese"] = {
433791,
},
["Unberechenbare Energie"] = {
433795,
433796,
433798,
1246224,
},
["Tasche mit erweckten Wappen des Welpen"] = {
433800,
},
["Hap'he"] = {
433802,
},
["[DNT] Play Anduin Struggle RTC"] = {
433812,
},
["Niederlage!"] = {
433816,
},
["TEMP [DNT]"] = {
433818,
1217174,
},
["Ensemble: Set der Dunklen Waldläufergeneralin"] = {
433822,
},
["Quellfrost"] = {
433826,
433829,
},
["Traumwoge"] = {
433831,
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
["Augen der Schildwachen"] = {
433839,
},
["Körper untersuchen"] = {
433842,
},
["Riten der Flamme"] = {
433846,
},
["Riten des Blitzes"] = {
433847,
},
["Riten des Metalls"] = {
433848,
},
["Winkeltest"] = {
433849,
},
["Sleep Zzz [DNT]"] = {
433852,
},
["10.2.5 HSAnn - HS Spell  - Attack - Forbidden Words"] = {
433854,
},
["Lightning Strike - Impact [DNT]"] = {
433860,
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
["Begleiterfähigkeit"] = {
433878,
},
["Schub!"] = {
433881,
},
["10.2.5 HSAnn - HS Spell  - Attack - Shadow Word: Ruin"] = {
433886,
},
["Höllenblitz"] = {
433891,
434506,
},
["Vampirstoß"] = {
433895,
433899,
433901,
434422,
434674,
445669,
},
["Missbilligung"] = {
433896,
439632,
},
["10.2.5 HSAnn - HS Spell  - Attack - Pyroblast"] = {
433902,
},
["Katze heben"] = {
433904,
440657,
440659,
440660,
472374,
},
["Wille des Propheten"] = {
433905,
},
["[DNT] Summon Cat"] = {
433906,
},
["Teleport von Sturmwind nach Bel'ameth"] = {
433910,
444656,
},
["Teleport: Amirdrassil"] = {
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
["Breakable WAHammer - Kneeling - 01"] = {
433927,
},
["Moonwell Prayer [DNT]"] = {
433929,
},
["Instabiler Beschuss"] = {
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
["Neu gewandelt"] = {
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
["Ein winziger Drachenkelch"] = {
433944,
},
["Bolzenschub"] = {
433946,
},
["[DNT] Awakening The Machine Start/Teleport"] = {
433947,
},
["Holzscheit"] = {
433948,
},
["[DNT] Helm Credit - Elemental"] = {
433950,
},
["Heilumschlag anwenden"] = {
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
["Ausbuddeln!"] = {
433964,
},
["Arathibombe"] = {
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
["Kriechergift"] = {
433968,
434080,
438941,
},
["[DNT] Broadcast Text"] = {
433971,
},
["Ein winziger Forscherhut"] = {
433972,
},
["Ein winziger Ohrenwärmer"] = {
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
["10.2.5 HSAnn - HS Spell  - Buff - Righteousness"] = {
434016,
},
["Worgenfluggestalt"] = {
434017,
},
["Algarisches Sondieren"] = {
434018,
},
["Algarisches Zermahlen"] = {
434020,
},
["RAF No AI Re-evaluate"] = {
434023,
},
["[DNT] Mechano-Hog Timer"] = {
434026,
},
["Weltquests & Abenteuermodus"] = {
434027,
1234841,
},
["[DNT] Player Tracker - Has Not Killed"] = {
434032,
},
["Blutgetränkter Boden"] = {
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
["Tiefenfähigkeit"] = {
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
["Flammenfalle"] = {
434048,
},
["Dunkelfeuerbeschuss"] = {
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
["Kanonenfahrzeug beschwören"] = {
434068,
},
["Large Site - Pull Weeds 1 - Talking Head"] = {
434074,
},
["Large Site - Pull Weeds 2 - Talking Head"] = {
434076,
},
["Düstere Rückwirkung"] = {
434077,
434078,
},
["[DNT] Awakening The Machine End/Teleport"] = {
434082,
},
["10.2.5 HSAnn - HS Minion - Buff - Hand of Protection"] = {
434086,
},
["Hearthstone-Karte: Hand des Schutzes"] = {
434088,
},
["Spinndrüsenstränge"] = {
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
["Abgefüllte Zeit"] = {
434097,
434099,
434104,
434117,
434134,
},
["Conversation Aura - Sitting: Talk/Point/Question/Yes/No/Cry/Cheer [DNT]"] = {
434103,
},
["Sonnenschirm halten"] = {
434106,
},
["Käfer bändigen"] = {
434115,
},
["Gebändigter Käfer"] = {
434118,
},
["Spinndrüsengespinstriss"] = {
434119,
439778,
},
["[DNT]Cancel Beetle Lasso"] = {
434121,
},
["[DNT]Wrangle Beetle Kill Credit"] = {
434124,
},
["Earthen Healing Pool VFX [DNT]"] = {
434142,
},
["Kummer bereiten"] = {
434143,
434144,
460049,
},
["Papageienleckerlis"] = {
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
["Gabe der San'layn"] = {
434152,
434153,
},
["Arbeitsaufträge"] = {
434156,
434158,
434161,
},
["Tiefsitzende Stärke"] = {
434157,
434159,
461130,
1234532,
1237848,
},
["[DNT] Research Site 02 - Complete Cover"] = {
434169,
},
["[DNT] Research Site 02 - Tracking"] = {
434170,
434171,
434172,
},
["Uralte Drakonidensüßigkeit"] = {
434173,
},
["Gesplitterter Zahn"] = {
434174,
},
["[DNT] Research Site 01 - Tracking"] = {
434175,
434176,
434177,
},
["[DNT] Research Site 01 - Complete Cover"] = {
434178,
},
["[DNT] Research Site 03 - Tracking"] = {
434179,
434180,
434181,
},
["[DNT] Research Site 03 - Complete Cover"] = {
434182,
},
["[DNT] Research Site 04 - Tracking"] = {
434183,
434184,
434185,
},
["[DNT] Research Site 04 - Complete Cover"] = {
434186,
},
["[DNT] Research Site 05 - Tracking"] = {
434187,
434188,
434189,
},
["[DNT] Research Site 05 - Complete Cover"] = {
434190,
},
["[DNT] Research Site 06 - Tracking"] = {
434191,
434192,
434193,
},
["[DNT] Research Site 06 - Complete Cover"] = {
434194,
},
["Channel: Read Floating Book [DNT]"] = {
434195,
},
["[DNT] Weekly Wrapper - Complete Cover"] = {
434197,
434198,
434199,
434200,
434201,
434202,
434203,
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
["[DNT] Dummy Aura - VFX"] = {
434204,
434205,
434206,
434207,
},
["Umgebungsleere"] = {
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
["Macht des Traumes"] = {
434220,
},
["Pheromone anwenden"] = {
434225,
434232,
441431,
441850,
441852,
441853,
441857,
441955,
444978,
444980,
445014,
445199,
},
["Seltsamer Schneemann"] = {
434228,
434243,
434247,
},
["Blutbestie"] = {
434237,
439226,
460605,
},
["[DNT] Build the Set - Rock01"] = {
434241,
},
["Blutklumpen"] = {
434242,
439209,
439210,
},
["Das Blut ist Leben"] = {
434246,
434260,
434273,
},
["Kontrolle des Traumes"] = {
434249,
},
["Allerias dunkler Ansturm"] = {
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
["Pakt der San'layn"] = {
434261,
},
["[DNT]Complete Beetle Ranch Tracking Quests"] = {
434262,
},
["Blutaroma"] = {
434263,
},
["Glutbräueruption"] = {
434264,
},
["Rope Beam [DNT]"] = {
434265,
},
["Fokus wechseln"] = {
434266,
},
["Quakplatsch"] = {
434268,
434269,
},
["Faerins Speerstoß"] = {
434277,
},
["10.2.5 HSAnn - HS Table - Stool - Sit at Stool"] = {
434278,
},
["Lunte halten"] = {
434279,
450651,
450652,
450653,
},
["Echo von Renilash"] = {
434281,
434299,
},
["Schatten werden"] = {
434283,
},
["[DNT]Ping Beetle Aura"] = {
434286,
},
["Katalog lesen"] = {
434292,
},
["Ballistenbeschuss"] = {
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
["Gastfreundschaft des Ostens"] = {
434303,
},
["[DNT]Scarab Lord Power Bar Color"] = {
434304,
},
["Territorialer Spinnling"] = {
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
["Tiefbeutekristall"] = {
434339,
},
["[DNT] Currency Reward"] = {
434340,
434341,
},
["Apply Poultice Poison Splash [DNT]"] = {
434349,
},
["Enten beschwören"] = {
434351,
434352,
},
["Surekische Fesseln"] = {
434353,
441584,
441667,
442384,
442449,
442632,
442814,
442863,
},
["[DNT] CTF Turn In Circle Visual"] = {
434368,
},
["[DNT] Horde Capture"] = {
434375,
},
["Fässchen Glutbräumet"] = {
434378,
437172,
},
["Helft mir!"] = {
434379,
434386,
},
["Schattenwerfer manipulieren"] = {
434380,
},
["[DNT] Holographic Emitter Projection"] = {
434389,
},
["Walzende Säure"] = {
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
["Erweckter Schlachtzug"] = {
434417,
},
["[DNT] Grave Res Monitor"] = {
434419,
},
["Übertaktete Ernte"] = {
434421,
},
["Hakenschlag"] = {
434437,
468587,
},
["Waterworks Final Lever Activation Credit [DNT]"] = {
434440,
},
["Versteckte Gestalt"] = {
434448,
},
["Rescue Arathi Villager  [DNT]"] = {
434450,
434472,
},
["Weltboss - Strunraan"] = {
434451,
},
["Weltboss - Basrikron"] = {
434452,
},
["Klebrigen Gluthonig platzieren"] = {
434453,
},
["Weltboss - Bazual"] = {
434455,
},
["Weltboss - Liskanoth"] = {
434456,
},
["Weltboss - Älteste der Zaqali"] = {
434457,
},
["Weltboss - Aurostor"] = {
434458,
},
["Ewiges Panzerdon"] = {
434462,
},
["Rescue Arathi Villager [DNT]"] = {
434463,
},
["Kochendes Glutbräu abstellen"] = {
434464,
},
["Explosiven Pollen platzieren"] = {
434467,
},
["Boshafte Traumkralle"] = {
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
["Relative Szenen"] = {
434490,
437144,
},
["[DNT] Scene Complete"] = {
434491,
1261257,
},
["Summon Spiders on Infested Worm Death [DNT]"] = {
434494,
},
["Mondzeichen"] = {
434496,
434497,
434499,
434501,
},
["[DNT] Serving Cinderbrew"] = {
434502,
},
["Glutbräu kippen"] = {
434505,
},
["Voll mit Glutbräu"] = {
434507,
},
["[DNT] Ladder Interact Kill Credit"] = {
434509,
},
["11.0 Z2 - Max Level - CH3 - Waterworks - Water Tornado"] = {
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
["Vorbereitungen pausieren"] = {
434517,
},
["Verteidigungsmaßnahmen entfernen"] = {
434525,
},
["WAShovelLoop Channel w/ Shovel"] = {
434529,
1251327,
},
["Gediegener Bern"] = {
434536,
},
["Tödlicher Bern"] = {
434537,
},
["Schneller Bern"] = {
434538,
},
["Meisterhafter Bern"] = {
434539,
},
["Vielseitiger Bern"] = {
434540,
},
["Tödlicher Smaragd"] = {
434541,
},
["Schneller Smaragd"] = {
434542,
},
["Meisterhafter Smaragd"] = {
434543,
},
["Vielseitiger Smaragd"] = {
434544,
},
["Tödlicher Onyx"] = {
434545,
},
["Schneller Onyx"] = {
434546,
},
["Meisterhafter Onyx"] = {
434547,
},
["Vielseitiger Onyx"] = {
434548,
},
["Tödlicher Rubin"] = {
434549,
},
["Schneller Rubin"] = {
434550,
},
["Meisterhafter Rubin"] = {
434551,
},
["Vielseitiger Rubin"] = {
434552,
},
["Tödlicher Saphir"] = {
434553,
},
["Schneller Saphir"] = {
434554,
},
["Meisterhafter Saphir"] = {
434555,
},
["[DNT] 11.0 Z1 - Theater - Award Participation - 3 (RPS)"] = {
434556,
},
["[DNT] RP Chat Bubble on Kalecgos"] = {
434557,
},
["Vielseitiger Saphir"] = {
434563,
},
["[DNT] Spider Vehicle"] = {
434564,
},
["Gespinst verschießen"] = {
434571,
1232646,
},
["Adjust Credit [DNT]"] = {
434572,
},
["Leeren Wagen schieben"] = {
434575,
},
["Ätzende Benommenheit"] = {
434576,
439787,
},
["Reset Credit [DNT]"] = {
434580,
},
["Minerallachen"] = {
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
["Stahlfallen"] = {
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
["[DNT] Summon Vehicle"] = {
434605,
436212,
},
["Teleport Down [DNT]"] = {
434616,
},
["Sturmkrähenfeder"] = {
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
["Eklipse"] = {
434645,
},
["Mineralbad"] = {
434646,
434647,
434648,
},
["Arathibomben"] = {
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
["Funkensprühende Arathibombe"] = {
434668,
},
["Arathibombe fallen lassen"] = {
434669,
},
["Nekrotischer Pfeil"] = {
434673,
},
["[DNT] Drink Tray"] = {
434685,
},
["Furcht des Spähers"] = {
434686,
},
["Mut des Spähers"] = {
434687,
},
["Getränke fallen lassen"] = {
434692,
434694,
470006,
470007,
},
["Gunst der Sturmkrähen"] = {
434696,
434708,
434843,
461849,
461868,
465354,
},
["Brutaler Zermalmer"] = {
434697,
434702,
},
["Irdenen tragen"] = {
434699,
434719,
434720,
},
["Finger am Abzug"] = {
434701,
459534,
},
["Glutbräuwurf"] = {
434704,
434706,
434707,
},
["Weichgeklopft"] = {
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
["Pheromone aus Azj-Kahet"] = {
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
["Anti-Fungus-Feuerbombe"] = {
434736,
},
["Kompliment an den Koch"] = {
434743,
434745,
},
["Stuhl werfen"] = {
434756,
434758,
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
["Mal des Schnitters"] = {
434765,
436304,
439594,
439843,
448473,
},
["TBD Earthen DPS Trinket Spell"] = {
434768,
},
["Apokalyptische Rede"] = {
434769,
434770,
},
["Mieser Krug"] = {
434773,
},
["Transzendenz: Verbundene Geister"] = {
434774,
},
["Karnivorenkraftprobe"] = {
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
["Netz niederreißen"] = {
434781,
434783,
434785,
442227,
442243,
},
["Explosiver Pollen"] = {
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
["Hoppelchen"] = {
434792,
},
["Resonierendes Sperrfeuer"] = {
434793,
434796,
439347,
},
["Seil der Forscherliga"] = {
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
["Rückstoß des Schwarmstachels"] = {
434798,
446036,
},
["Entsetzliches Gellen"] = {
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
["Lautstarke Indoktrination"] = {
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
["Bruchlandung!"] = {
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
["Arbeitskanalisierung mit Spitzhacke"] = {
434875,
},
["[DNT] Player Vehicle Aura - Barrel"] = {
434878,
},
["[DNT] Ride Party Leader"] = {
434879,
},
["Sternenbombe"] = {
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
["Testgegenstand A"] = {
434886,
434891,
},
["Testgegenstand B"] = {
434887,
434893,
434895,
434897,
434899,
},
["[DNT] Barrel Glider"] = {
434902,
},
["Gevatter Tod"] = {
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
["Entwanzerhut"] = {
434916,
},
["Zirix Credit [DNT]"] = {
434917,
},
["Erledigt Zirix!"] = {
434918,
},
["Schnell und qualvoll"] = {
434919,
443560,
469169,
},
["Nicht kalibrierter Schock"] = {
434921,
435516,
},
["Bleibender Einfluss"] = {
434923,
434926,
},
["Kürzlich geschockt"] = {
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
["Beständig wie die Gipfel"] = {
434970,
437152,
456303,
},
["P3 Health Trigger"] = {
434984,
434985,
},
["Trüffelschnüffeln"] = {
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
["Fleischflugkörper"] = {
434998,
434999,
435000,
435003,
435004,
},
["Glimmende Offensive"] = {
435005,
},
["Eisiger Todesstrom"] = {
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
["Zerfasern"] = {
435028,
446926,
458494,
1248123,
1269773,
1292242,
1314014,
1314070,
},
["Phiole mit ätherischem Öl"] = {
435035,
435055,
455009,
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
["Segen der Heiligen Flamme"] = {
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
["Tonziegel zermahlen"] = {
435096,
},
["[DNT] Kill Credit Clay"] = {
435098,
435529,
436300,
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
["Kein Besitzer"] = {
435114,
},
["Marmorqilen"] = {
435118,
},
["[DNT]Feral Beetle Dig Visual"] = {
435121,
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
["Gut gewürzt"] = {
435129,
435130,
435311,
},
["Verschneite Reitziege"] = {
435131,
},
["Kleine rote Reitziege"] = {
435133,
},
["Köstlich"] = {
435135,
},
["Giftpeitscher"] = {
435136,
},
["[DNT] Player In Ulgrax Arena"] = {
435137,
},
["Verdauungssäure"] = {
435138,
435152,
435283,
},
["In die Maschine - Verlassen"] = {
435140,
},
["Pakt des Todesbringers"] = {
435141,
440476,
443920,
},
["In die Maschine - Verlassen - Teleportieren"] = {
435142,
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
["Feuerhonig halten"] = {
435155,
},
["Lichtausstoß"] = {
435156,
},
["Flussläufermushan"] = {
435160,
},
["Fahles Mushan"] = {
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
["Kristallisiertes Licht"] = {
435228,
435269,
},
["[DNT] Helm Credit - Dragonkin"] = {
435229,
},
["Bemerkenswerter Blasphemit"] = {
435230,
435488,
},
["ZZ-01-47 beschwören"] = {
435231,
435236,
441581,
441582,
441753,
441754,
},
["Furchtbrecher"] = {
435238,
435240,
435242,
},
["Fäulnisraserei"] = {
435239,
},
["Temporales Echo"] = {
435263,
},
["Dagran-Holo aktivieren"] = {
435264,
},
["11.0 Z2 - CH3 - Q8 - Dagran Holo Creation"] = {
435266,
},
["Cosmetic Swirl"] = {
435267,
},
["Freywind entfesseln"] = {
435273,
435773,
},
["Schloss forcieren"] = {
435274,
1254729,
},
["Raureifpfeil"] = {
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
["Dominanz der Skardyn"] = {
435282,
},
["Shadowvein Power Substation Activation Credit [DNT]"] = {
435284,
},
["Tankmodifikatoren"] = {
435285,
1266066,
1266073,
},
["Ensemble: Gleißende Bürde der unerbittlichen Gerechtigkeit"] = {
435299,
},
["Ensemble: Monderleuchtete Bürde der unerbittlichen Gerechtigkeit"] = {
435300,
},
["Giftige Emission"] = {
435301,
},
["Giftige Emission (Schaden)"] = {
435302,
},
["Kill Credit and Summon"] = {
435303,
},
["Ausbreitende Schatten"] = {
435304,
435305,
435307,
435309,
},
["Eternal Flame Corrupted [DNT]"] = {
435306,
},
["Leichter Spurt"] = {
435308,
441804,
453563,
},
["Rankenschlinge"] = {
435310,
},
["Speech Client Scene"] = {
435315,
},
["[DNT] Speech Client Scene - Unit Kill Credit"] = {
435316,
},
["Gipfelblasphemit"] = {
435318,
435500,
},
["Flüchtiger Blasphemit"] = {
435319,
435501,
},
["Robuster Blutstein"] = {
435320,
435550,
435551,
},
["Kognitiver Blutstein"] = {
435321,
},
["Entschlossener Blutstein"] = {
435322,
},
["Goldbesetzte Phiole"] = {
435323,
},
["Gravierter Juwelenschleifer"] = {
435324,
},
["Dekorative Linse"] = {
435325,
},
["Marmorstein"] = {
435326,
},
["Invertiertes Prisma"] = {
435327,
},
["Bulliger Zusammenstoß"] = {
435328,
435341,
435342,
437824,
437841,
445123,
445290,
445291,
445292,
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
461180,
461185,
461190,
461191,
461192,
461193,
},
["Prismatischer Nullstein"] = {
435332,
435992,
436023,
},
["Eingefangenes Sternenlicht"] = {
435333,
460521,
460527,
460529,
},
["Hervorragende Juweliersfassung"] = {
435334,
438737,
},
["Algarisches Bernprisma"] = {
435337,
},
["Algarisches Smaragdprisma"] = {
435338,
},
["Algarisches Rubinprisma"] = {
435339,
},
["[DNT] Play Faerin Rallying Speech RTC"] = {
435340,
},
["Saat von Khaz Algar pflanzen"] = {
435343,
},
["[DNT] Kill Credit Combine Honey + Clay"] = {
435345,
},
["Honig und Ton mischen"] = {
435347,
},
["[DNT] 11.0 Z1 - Max Level - 03A - Totem Backpack (RPS)"] = {
435364,
},
["[DNT] 11.0 Z1 - Max Level - 03A - Remove Totem (RPS)"] = {
435365,
},
["Zeitsturm"] = {
435366,
435367,
438549,
},
["Mit Mörser interagieren"] = {
435368,
},
["Algarisches Onyxprisma"] = {
435369,
},
["Algarisches Saphirprisma"] = {
435370,
},
["Strahlende Kopflupe"] = {
435371,
},
["Extravagante Kopflupe"] = {
435372,
},
["Splitter des Beschwörers"] = {
435373,
},
["Kristall des Verzauberers"] = {
435374,
},
["Rechtshänderlupe"] = {
435375,
},
["Schriftartprüfer des Fälschers"] = {
435376,
},
["Brille des Geschichtenerzählers"] = {
435377,
},
["Brille des Schriftstellers"] = {
435378,
},
["Formbares Band"] = {
435379,
},
["Formbarer Anhänger"] = {
435380,
},
["Bindung der Bindung"] = {
435382,
},
["Gebrochenes Edelsteinmedaillon"] = {
435383,
},
["Ring der irdenen Handwerkskunst"] = {
435384,
},
["Amulett der irdenen Handwerkskunst"] = {
435385,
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
438874,
},
["Sternlose Nacht"] = {
435405,
435411,
435413,
435414,
435415,
436705,
438113,
440709,
},
["Minenpilzdetonation"] = {
435409,
},
["Feind packen"] = {
435412,
},
["Der Druck steigt..."] = {
435416,
},
["Und steigt..."] = {
435421,
},
["Blaue Auswahl"] = {
435422,
},
["Fuse Warning [DNT]"] = {
435424,
},
["[DNT] Override Honey In Hands"] = {
435429,
},
["[KV]"] = {
435433,
},
["Kristallveränderung"] = {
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
["Totstellen erschaffen (Mit Insekten bedeckt)"] = {
435438,
},
["Battery Visible [DNT]"] = {
435441,
},
["Mykopsychose"] = {
435453,
},
["Feuerhonig absetzen"] = {
435456,
},
["Glutbräufass"] = {
435458,
},
["Bester Erster Maat"] = {
435460,
1257559,
},
["(DNT) Cancel Aura - Cinderbrew Keg"] = {
435464,
},
["Ewig brennende Laterne"] = {
435473,
},
["Abgrundfalle"] = {
435475,
440771,
441228,
441229,
},
["Flöte des Fungusfreunds"] = {
435479,
},
["(DNT) Nerubian Burrow Explosion"] = {
435480,
},
["Seidenkettenweber"] = {
435482,
439897,
},
["[DNT] Area Target Aura"] = {
435483,
},
["Eisenluntenbombe"] = {
435485,
435499,
},
["Serum der zügellosen Kampfeslust"] = {
435487,
438592,
},
["Hubertas Pfeife"] = {
435490,
},
["Mixtur: Kuss des Todes"] = {
435493,
440235,
},
["Hals- und Beinbruch!"] = {
435494,
436686,
},
["Phiolengurt"] = {
435496,
},
["Schattenbindendes Ritualmesser"] = {
435502,
440389,
},
["Buchbinderei"] = {
435503,
},
["Flasche mit Glutbräu"] = {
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
["Kanalisierung: Kochen (Arathipfanne)"] = {
435519,
},
["Random Picker [DNT]"] = {
435521,
465280,
},
["Honigsalbe auftragen"] = {
435528,
},
["[DNT] 11.0 Z1 - Max Level - 03 Phasing"] = {
435553,
},
["[DNT] 11.0 Z1 - Max Level - 03A - Undo All (RPS)"] = {
435555,
},
["Siehe Landezone @ Bruchsee"] = {
435559,
},
["[DNT] Kill Credit Throw Honey"] = {
435561,
},
["Mandibelschredderbiss"] = {
435568,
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
["[DNT] Cinderbrew Bomb"] = {
435588,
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
["Lasst es hageln!"] = {
435622,
436958,
442482,
442483,
442484,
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
["Funguseinschnürung"] = {
435633,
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
["[DNT] Blow Up!"] = {
435639,
},
["[DNT] Shoot Bomb"] = {
435640,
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
["Glut-BUMM!"] = {
435661,
435788,
435797,
435804,
436900,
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
["[DNT] 11.0 Z1 - Max Level - 04 - Phasing Undo"] = {
435738,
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
["Flammenhonigkanalisierung"] = {
435765,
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
["Flammenhonigtropfen"] = {
435786,
},
["Convo - Waffe Teil 1"] = {
435787,
},
["Glühende Wunden"] = {
435789,
},
["Convo - Waffe Teil 2"] = {
435790,
},
["Klebrige Eruption"] = {
435793,
439792,
439793,
},
["Laufende Konversation"] = {
435795,
},
["Laufende Konversationsaura beenden"] = {
435796,
},
["Alle Konversationen und Auren beenden"] = {
435798,
},
["Heiligfeuerbombardement"] = {
435799,
},
["Convo - Waffe Teil 3"] = {
435805,
},
["Improvisiert"] = {
435807,
},
["Deckung - Waffe Teil 3"] = {
435808,
},
["Deckung - Waffe Teil 2"] = {
435809,
},
["Deckung - Waffe Teil 1"] = {
435810,
},
["Mykopracht"] = {
435811,
},
["Üppige Mykopracht"] = {
435812,
},
["Deckung - Faerin Familie"] = {
435814,
},
["Convo - Faerin Familie"] = {
435815,
},
["Ereignis zerstören"] = {
435817,
},
["Reiztropfen"] = {
435821,
},
["Orbinid"] = {
435822,
},
["Segensblume"] = {
435823,
},
["Convo - Faerin Imperium"] = {
435824,
},
["Deckung - Faerin Imperium"] = {
435825,
},
["Arathors Speer"] = {
435826,
},
["Üppiger Reiztropfen"] = {
435829,
},
["Üppiges Orbinid"] = {
435830,
},
["Üppige Segensblume"] = {
435834,
},
["Üppiger Arathors Speer"] = {
435836,
},
["Kristallisierte Mykopracht"] = {
435838,
},
["Modifizierte Mykopracht"] = {
435840,
},
["Verstrahlte Mykopracht"] = {
435843,
},
["Convo - Anduin Brettspiele"] = {
435845,
},
["Deckung - Anduin Brettspiele"] = {
435846,
},
["Sporenverschmolzene Mykopracht"] = {
435850,
},
["Getarnte Mykopracht"] = {
435851,
},
["Convo - Anduin Brettspiele Teil 2"] = {
435852,
},
["Deckung - Anduin Brettspiele Teil 2"] = {
435853,
},
["Convo - Anduin Brettspiele Teil 3"] = {
435855,
},
["Deckung - Anduin Brettspiele Teil 3"] = {
435856,
},
["Kristallisierter Reiztropfen"] = {
435857,
},
["Modifizierter Reiztropfen"] = {
435858,
},
["Verstrahlter Reiztropfen"] = {
435859,
},
["Getarnter Reiztropfen"] = {
435860,
},
["Sporenverschmolzener Reiztropfen"] = {
435861,
},
["Kristallisiertes Orbinid"] = {
435862,
},
["Fallschirm verwenden"] = {
435863,
},
["Modifiziertes Orbinid"] = {
435864,
},
["Verstrahltes Orbinid"] = {
435865,
},
["Getarntes Orbinid"] = {
435866,
},
["Sporenverschmolzenes Orbinid"] = {
435867,
},
["Kristallisierte Segensblume"] = {
435870,
},
["Verstrahlte Segensblume"] = {
435871,
},
["Getarnte Segensblume"] = {
435872,
},
["Sporenverschmolzene Segensblume"] = {
435873,
},
["Convo - Anduin Sturmwind"] = {
435875,
},
["Deckung - Anduin Sturmwind"] = {
435876,
},
["Kristallisierter Arathors Speer"] = {
435877,
},
["Verstrahlter Arathors Speer"] = {
435878,
},
["Getarnter Arathors Speer"] = {
435879,
},
["Sporenverschmolzener Arathors Speer"] = {
435880,
},
["Kaffeduftkerze"] = {
435882,
435885,
435889,
},
["Convo - Anduin Furorion"] = {
435887,
},
["Deckung - Anduin Furorion"] = {
435888,
},
["Zeit nehmen"] = {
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
["Derbe Deckhand"] = {
436005,
},
["[DNT] Purchase Buckle"] = {
436007,
},
["[DNT] Conversation Begin"] = {
436010,
},
["Verflixt!"] = {
436012,
},
["[DNT] Conversation Finish"] = {
436015,
},
["[DNT] PvP Pit Recovery Stun Aura"] = {
436016,
},
["Schachzug des Lichts"] = {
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
["Ketten des Jägers"] = {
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
["Spielfigur 0 beschwören"] = {
436034,
},
["Späher Wayshelm - Aura erschaffen"] = {
436038,
},
["Gegnerische Spielfigur 1 beschwören"] = {
436040,
457035,
457335,
},
["\"Entwanzerhut\" anpreisen"] = {
436045,
},
["Göttliche Explosion"] = {
436051,
448427,
},
["Heiliger Angriff"] = {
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
["Vorstoß des Jägers"] = {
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
["Ballistenpfeil erschaffen"] = {
436077,
440713,
},
["[DNT] Pincushion Pose"] = {
436079,
},
["Bindung der Bindung binden"] = {
436085,
436088,
},
["Bogenlohes Wächter"] = {
436086,
436092,
},
["[DNT] Jib Pirate Pose"] = {
436087,
},
["Bindung der Bindung gebunden"] = {
436089,
},
["Bindung der Bindung lösen"] = {
436090,
},
["[DNT] Gretchen Pose"] = {
436093,
},
["Spielfigur verlassen"] = {
436095,
448594,
448767,
},
["Heiliges Feuer platziert"] = {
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
["Sandsockel"] = {
436107,
},
["Generic Beam [DNT]"] = {
436109,
1282569,
},
["Blubbernder Wasserstrahl"] = {
436110,
},
["Sandstorm Beam [DNT]"] = {
436111,
461619,
},
["[DNT] Cosmetic Lightning Beam"] = {
436113,
},
["Kausalitätsriss"] = {
436117,
},
["Unerklärliche Fragmentierung"] = {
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
["Rauchsignal"] = {
436127,
},
["Bindungssegen"] = {
436132,
},
["Dreckbersterhacke"] = {
436133,
436134,
436151,
},
["Arcane Missile [DNT]"] = {
436140,
},
["Leitender Boden"] = {
436148,
},
["Thorims Macht"] = {
436152,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Weapon Swaps (RPS)"] = {
436154,
},
["Gegnerische Aktionen"] = {
436155,
457070,
457391,
},
["Segen der Bindung"] = {
436159,
},
["Scharaden..."] = {
436160,
},
["Sturmblitze"] = {
436162,
},
["Jaina Teleport [DNT]"] = {
436163,
449029,
},
["Screen Shake [DNT]"] = {
436169,
},
["In Aggressionspheromone getränkt"] = {
436175,
441623,
},
["Phiole mit Aggressionspheromonen"] = {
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
["Riesenbodenangriff"] = {
436188,
},
["[DNT] Trigger RTC"] = {
436196,
},
["[DNT] RP Spawn Trigger"] = {
436199,
},
["Heraufziehende Wolken"] = {
436201,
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
["Zauberwarteschlange: Aegis von Eisenschmiede"] = {
436219,
},
["Figur wechseln"] = {
436222,
},
["[DNT[ Vomit"] = {
436253,
},
["Giftige Schollenschelle"] = {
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
["Blick auf Renilash"] = {
436260,
436262,
436264,
},
["Pirscherspinnweben"] = {
436261,
439502,
441451,
441452,
},
["Dunkelfeuer"] = {
436265,
436267,
436269,
},
["Ihr habt gewonnen!"] = {
436266,
457584,
457585,
},
["Habt Ihr verloren?"] = {
436268,
448539,
458005,
},
["Ihr habt verloren!"] = {
436270,
457582,
457583,
},
["Bergriesenspritzer"] = {
436273,
},
["Rumpelndes Erwachen"] = {
436275,
},
["Transform: Visage -> Dragon (Eternus, Infinite) [DNT]"] = {
436290,
},
["[DNT] Infinite Breath"] = {
436291,
},
["Ewiges Echo"] = {
436292,
},
["Wasserspannung"] = {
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
["Elementarsalbe auftragen"] = {
436302,
436845,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Remove Summoning Conversation Triggers (RPS)"] = {
436303,
},
["Lichtverstärkung"] = {
436305,
455669,
},
["Lichtstiefel"] = {
436313,
436317,
436318,
},
["Lichtansturm"] = {
436314,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Rook Ritual Approach Convo (RPS)"] = {
436315,
},
["Lichtschmettern"] = {
436316,
},
["Lichtverstärkung erneuern"] = {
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
["Hyperproduktiv"] = {
436339,
},
["Geschöpf der Titanen"] = {
436340,
},
["Mineralien verspeisen"] = {
436341,
460840,
},
["Azeritwoge"] = {
436344,
451897,
451903,
451940,
452128,
},
["Kill Credit - XSmall [DNT]"] = {
436350,
},
["Lang vergessener Erinnerungsedelstein"] = {
436352,
},
["Letzte Momente erleben"] = {
436354,
},
["Memory Gem Visual"] = {
436357,
},
["Sprengkappe anpingen"] = {
436361,
},
["[DNT]Summon Bloodfeasters"] = {
436362,
},
["[DNT] Void Zone Tutorial Proc Aura"] = {
436363,
},
["Gegenwart verborgen"] = {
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
["Maskierungspheromone"] = {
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
["Edelstein extrahieren überschreiben"] = {
436522,
},
["Auflösungssand überschreiben"] = {
436525,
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
436584,
436585,
},
["Glühwürmchen vertreiben"] = {
436591,
},
["Geldkanone"] = {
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
["Goblinhaftraketen"] = {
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
["Der Strauchdieb"] = {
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
["Tutorial Convo"] = {
436636,
436638,
},
["Brennender Abpraller"] = {
436637,
436640,
436642,
436644,
436646,
436647,
436662,
437857,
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
["Testgegenstand C"] = {
436651,
},
["Auf Münze schießen"] = {
436654,
},
["Dauer der alternativen Aufgabe"] = {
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
["Glutüberzogen"] = {
436661,
},
["Feuerhonig werfen"] = {
436681,
},
["Gegner zum Handeln auffordern"] = {
436682,
},
["Nav Aura [DNT]"] = {
436683,
},
["[DNT] Invis Transform"] = {
436684,
},
["Dunkelkrallen"] = {
436687,
443586,
443595,
},
["Wiederherstellende Seide"] = {
436688,
},
["Verheerende Stacheln"] = {
436697,
436698,
436745,
436746,
436769,
},
["Boshafte Juweliersfassung"] = {
436700,
1261765,
},
["Boshafte Juweliersfassung - Aufwertung"] = {
436701,
436702,
436725,
436726,
436727,
1280773,
1280775,
1280776,
},
["Boshafte Juweliersfassung - Keine Aufwertungen mehr"] = {
436703,
},
["Zet-Zet untersucht Energiekammer"] = {
436716,
},
["Spinnlingköder"] = {
436717,
},
["Gewaltiger Flächenschaden"] = {
436719,
},
["Zet-Zet-ZZ-Scan"] = {
436721,
},
["Dagran-Holo - Schattenaderenergiekammer"] = {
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
["Essenz des Manas"] = {
436740,
},
["[DNT] 11.0 Z1 - Max Level - Equip the Earthen - Give Shield (RPS)"] = {
436752,
},
["Kein Wort mehr"] = {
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
["Spinnenbeine"] = {
436775,
},
["Buschraub"] = {
436776,
},
["Void Crystal [DNT]"] = {
436780,
1218397,
},
["Schwarmbefall"] = {
436781,
436782,
436783,
436784,
},
["Strauchschlag"] = {
436786,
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
["Säure"] = {
436805,
437077,
437078,
441087,
449816,
449823,
452376,
},
["Tosender Jubel"] = {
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
["Überbleibsel beisteuern"] = {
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
["Anzeige für Verfallskanalisierung"] = {
436857,
},
["Raining Gold Visual (DNT)"] = {
436860,
},
["Gebrochene Edelsteine"] = {
436869,
},
["[DNT] 11.0 Z1 - Max Level - 06B - Give Player Rifle (RPS)"] = {
436871,
},
["Inaktive Edelsteine"] = {
436875,
},
["Machterfüllter Smaragd"] = {
436878,
},
["Machterfüllter Onyx"] = {
436879,
},
["Machterfüllter Rubin"] = {
436880,
},
["Machterfüllter Saphir"] = {
436881,
},
["Seltsames Rumoren"] = {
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
["Schraubender Faden"] = {
436905,
436910,
436911,
436921,
},
["Tunnelzugang"] = {
436913,
436983,
451993,
},
["Strange Rumbling Visual [DNT]"] = {
436918,
},
["Weben"] = {
436922,
},
["[DNT] 11.0 Z1 - Max Level - Equip the Earthen - Give Axe (RPS)"] = {
436924,
},
["Gewoben"] = {
436925,
},
["Vignettenboss-lebt-Prüfung [HCR]"] = {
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
["Grünen Fungusfreund rufen"] = {
436967,
},
["Strange Rumble Periodic Aura [DNT]"] = {
436974,
},
["Warband Bank Summon CD Reduction 2 (DNT)"] = {
436976,
},
["Gefieder der Hoffnung"] = {
436984,
437007,
437065,
437092,
},
["Arathiwerkzeug"] = {
436988,
},
["Kriegsbanner der Sureki"] = {
436991,
436994,
436995,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry Crate 01"] = {
436992,
},
["Formation"] = {
436997,
},
["[DEPRECATED][DNT] Random Summon Cover"] = {
437000,
},
["Platz zuweisen"] = {
437004,
},
["[DNT] Ushering"] = {
437006,
},
["Lebenssturm"] = {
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
["Krabbenkäfig"] = {
437012,
437015,
},
["Du bist!"] = {
437013,
},
["Kriegsbanner der Kaheti"] = {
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
["Inaktiver Blasphemit"] = {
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
["Teleportationsfinale"] = {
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
["Leben ertränken"] = {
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
["Kerzenlicht!"] = {
437052,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - Ranged - Load (RPS)"] = {
437056,
},
["Kinder der Arathi"] = {
437060,
437080,
1303863,
},
["[DNT] Dragonriding Tutorial 1"] = {
437061,
},
["Schleimiger Nachwachsen"] = {
437062,
},
["[DNT] Containment - Cover - Gliding"] = {
437066,
},
["Grüner Fungusfreund"] = {
437069,
437196,
},
["Corroded Veins"] = {
437070,
437071,
},
["Pläne lesen"] = {
437076,
437085,
},
["Flackernde Himmel"] = {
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
["Leim werfen"] = {
437096,
},
["Schattenblinder Barsch"] = {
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
["RP-Sprechblase über Umbric"] = {
437109,
},
["Kapitän Fasshaxes Kanonade"] = {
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
["Training der Valarjar"] = {
437111,
},
["RP-Sprechblase über Raumgänger"] = {
437115,
},
["Machtschub"] = {
437118,
437121,
},
["[DNT] Dragonriding Alt Skip"] = {
437119,
},
["RP-Sprechblase über Khadgar"] = {
437120,
},
["Gierend"] = {
437124,
437153,
},
["Verzierung"] = {
437127,
},
["Hates nerubians [DNT]"] = {
437130,
},
["Hates kobyss [DNT]"] = {
437131,
},
["Spielercharakter zuwinken"] = {
437137,
1239781,
},
["Blauen Fungusfreund rufen"] = {
437139,
},
["Roten Fungusfreund rufen"] = {
437140,
},
["Blauer Fungusfreund"] = {
437141,
438702,
},
["Roter Fungusfreund"] = {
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
["Konsole ausrichten!"] = {
437155,
437973,
},
["Rohr festziehen!"] = {
437156,
437947,
},
["[DNT] Korgran Horn"] = {
437157,
},
["Anzeigen überprüfen!"] = {
437158,
437975,
},
["Druck ablassen!"] = {
437159,
437977,
},
["Reparaturen abgeschlossen"] = {
437160,
},
["Polly Roger"] = {
437162,
},
["Zauber erlernen: Polly Roger"] = {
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
["Hühnerparade"] = {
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
["Giftdrüsen entnehmen"] = {
437318,
},
["Königinnenmord"] = {
437342,
437343,
437469,
448862,
463273,
463276,
470503,
},
["Netherphantom"] = {
437371,
438748,
471174,
1235278,
1235279,
},
["Schnellschussmunitionsbeutel"] = {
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
["Beschworener Minenarbeiter"] = {
437437,
441233,
},
["Netzschwung"] = {
437447,
437448,
},
["Imbisstasche"] = {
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
["Dagran-Holo - Quest annehmen - Schattenaderenergiekammer"] = {
437494,
},
["Elemente verwandeln"] = {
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
["Devisensack erbeutet"] = {
437507,
},
["Devisenkiste erbeutet"] = {
437510,
},
["Zauber erlernen: Silberner Gezeitenhengst"] = {
437516,
},
["Zauber erlernen: Königliche Meerfeder"] = {
437517,
},
["Reaktives Toxin"] = {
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
["Kreatur mit einer String-ID in Eurer Nähe anpingen"] = {
437548,
},
["Fangbar"] = {
437578,
},
["11.0 Z2 - Max Level - Q8 - PING - Dagran Inside Station Conversation 1"] = {
437588,
},
["[DNT] Duck Boss Summon"] = {
437599,
},
["Blubbi"] = {
437600,
439954,
},
["Glamrok"] = {
437601,
439955,
},
["Paragon des Plünderns"] = {
437606,
},
["[DNT] 11.0 Z1 - Max Level - 07 - Stray Kill Credit (RPS)"] = {
437608,
},
["Trümmer aufräumen"] = {
437612,
},
["Reactive Froth"] = {
437614,
},
["Pulling Overgrowth KC [DNT]"] = {
437623,
},
["An Überwucherung ziehen"] = {
437624,
437626,
},
["Toxische Reaktion"] = {
437625,
460133,
},
["Heilsturzsignalleuchtfeuer"] = {
437628,
437643,
},
["Schäumendes Toxin"] = {
437632,
451703,
464638,
},
["Signalleuchtfeuer der Furchtloser Funke"] = {
437636,
},
["Zet-Zet ZZ untersucht Rohrraum"] = {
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
["Flüsternder Sprengstoff"] = {
437681,
},
["[PH] Explosive"] = {
437687,
},
["Bebenschlag"] = {
437700,
438512,
438515,
447271,
447273,
447275,
},
["Giftige Wellen"] = {
437704,
438475,
438481,
441740,
457981,
464669,
464673,
},
["Wächterabbrüche"] = {
437706,
},
["Siedende Flammen"] = {
437721,
437733,
453909,
453989,
454318,
454319,
},
["Entenverkleidungsspielzeug"] = {
437726,
},
["Erbeuteter Sprengstoff"] = {
437759,
},
["Schlachttruhe"] = {
437770,
437771,
437772,
},
["Luftklage"] = {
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
["Atomisiert"] = {
437786,
437790,
1225444,
1225445,
1225448,
1231092,
1245758,
1245760,
1310026,
},
["Lichtbombardement"] = {
437815,
},
["[DNT] Client - Airship Bombardment"] = {
437816,
437946,
},
["Bei 0,6 Sek. auf 0% stehen"] = {
437826,
},
["[DNT] Containment Knockback - Cover"] = {
437827,
},
["[DNT] Containment Knockback - Knockback"] = {
437828,
},
["11.0 Z2 - Max Level - CH3 - Q3 - ZeeZee's De-Gunkifier"] = {
437836,
},
["Entdreckungsstrahl"] = {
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
["Schwarze Entenverkleidung freischalten"] = {
437903,
},
["Braune Entenverkleidung freischalten"] = {
437910,
},
["Stockentenverkleidung freischalten"] = {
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
["Ausbrechendes Inferno"] = {
437956,
},
["Bogenemitter"] = {
437962,
},
["[DNT] Player Spawn Mount - Cancel Aura"] = {
437966,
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
["Deckhand"] = {
438007,
},
["Hungerndes Gebrüll"] = {
438012,
458073,
458074,
},
["Lichtvernarbt"] = {
438015,
},
["Lieblingsgericht"] = {
438025,
438593,
438651,
1227444,
1227695,
},
["Erster Maat"] = {
438029,
},
["Bukanier"] = {
438034,
},
["Matrose"] = {
438037,
},
["Ein winziger gefiederter Dreispitz"] = {
438055,
},
["Void Aura [DNT]"] = {
438060,
},
["Rannan and the party are heading to the island [DNT]"] = {
438067,
},
["Zwielichtmassaker"] = {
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
["Kerzenknabberer rufen"] = {
438174,
},
["[DNT] Timerunning Safe Zone"] = {
438209,
},
["Shadowvein - Rubble Cleared Credit [DNT]"] = {
438213,
},
["Leerenkette"] = {
438232,
},
["Minenlorenping"] = {
438242,
},
["Herr des Schwarms"] = {
438247,
},
["[DNT]Peaceful Beetle"] = {
438251,
},
["Verstärkter Träger"] = {
438253,
440978,
},
["Der Drops ist gelutscht!"] = {
438264,
},
["[DNT] On Fire!"] = {
438265,
446266,
},
["Duftgranate"] = {
438274,
},
["[DNT] Fire Trail"] = {
438278,
},
["Fellknäuel beschwören"] = {
438281,
438284,
},
["Ping Orb [DNT] (reuse)"] = {
438311,
},
["[DNT]Niffen Kill Credit Spell"] = {
438315,
},
["Giftiger Regen"] = {
438343,
438353,
438656,
454350,
},
["Kataklystische Entropie"] = {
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
["Verderbende Sporenwolke"] = {
438392,
},
["Gesundheitsgebräu"] = {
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
["Timing-Aura des Infernosprühers"] = {
438444,
438500,
},
["Infernosprühergeschützturm"] = {
438445,
},
["[DNT] Fire Explosion"] = {
438448,
},
["Zauber umkehren: Sitz 1 nutzen"] = {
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
["Gespinstschleuder"] = {
438473,
438954,
438958,
438959,
438960,
438966,
},
["Alarmschrei"] = {
438476,
438494,
438495,
439040,
439046,
439059,
},
["Infernosprüher"] = {
438483,
},
["Ruhm durch Plündern bei Fasshaxes Besatzung"] = {
438485,
},
["Bebengespür"] = {
438486,
},
["Im Kampf"] = {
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
["Dame des Sees"] = {
438496,
},
["Klobige Eingeweide"] = {
438502,
438503,
438504,
438632,
438657,
456764,
},
["Rannan und Tuberros sind gespannt wegen der Titanenkugel"] = {
438509,
},
["Gescheiterte Interaktion mit der Kugel"] = {
438510,
},
["Erfolgreiche Interaktion mit der Kugel"] = {
438511,
},
["Erbeutete Vorräte"] = {
438517,
},
["[PH] Pheromones"] = {
438518,
438616,
},
["Gewalttätige Pheromone"] = {
438519,
},
["Glücki"] = {
438543,
439953,
},
["Dunkles Warnschild"] = {
438546,
},
["Rainstorm [DNT]"] = {
438559,
468770,
},
["Griff des Zeitläufers"] = {
438566,
438570,
},
["Flugtraining"] = {
438573,
},
["Geschossziel"] = {
438577,
},
["Die Schaufel im Stein"] = {
438578,
},
["Kelestra ein Zeichen geben"] = {
438580,
},
["Trillern"] = {
438582,
},
["[DNT] Honey Barrel Spawn Cosmetics/Trigger"] = {
438585,
},
["Säurehagel"] = {
438586,
439673,
441184,
441195,
441200,
441202,
},
["Masseneruption"] = {
438587,
438588,
},
["Mit beiden Füßen auf dem Boden"] = {
438590,
438591,
},
["Feuerüberschuss"] = {
438595,
438624,
},
["Frostüberschuss"] = {
438600,
438611,
},
["Draenischer Holostein"] = {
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
["Sturmfeste Schaluppe"] = {
438619,
438791,
438836,
},
["[DNT]Niffen Exit Spell"] = {
438621,
},
["Verstärkung!"] = {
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
["Toxischer Platzer"] = {
438623,
438675,
},
["[DNT] Void Zone - Rare Elite Boss - Gold Elemental - Spawn Aura"] = {
438627,
},
["Freundschaftliche Berührung"] = {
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
["Königliche Verurteilung"] = {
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
["Schwarze Sepsis"] = {
438679,
438682,
438696,
445582,
},
["Schmerz ist ein Schatz"] = {
438681,
438705,
438712,
},
["Fürsorgliche Berührung"] = {
438684,
},
["Hartkern"] = {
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
["Vorahnung der Frömmigkeit"] = {
438733,
},
["[DNT] Lufsela Supercharges Rooks"] = {
438736,
},
["Hervorragende Juweliersfassung - Aufwertung"] = {
438738,
438739,
438741,
438742,
438743,
},
["Hervorragende Juweliersfassung - Keine Aufwertungen mehr"] = {
438740,
},
["Bienomobil benutzen"] = {
438745,
},
["Ensemble: Zerlumpte Rüstung des Gladiators"] = {
438746,
},
["Ensemble: Ramponierte Rüstung des Gladiators"] = {
438747,
},
["Skarabäusfixierung"] = {
438749,
465172,
},
["Web Channel [DNT]"] = {
438750,
},
["[DNT] Void Zone - Rare Elite Boss - Gold Elemental - Self Damage"] = {
438752,
},
["Horn der Erklärung"] = {
438753,
},
["[DNT]George Beetle Summon"] = {
438754,
},
["Trüffelsuche mit Helioceros"] = {
438755,
},
["[DNT]Paul Beetle Summon"] = {
438756,
},
["Trüffelsuche mit Rafflesian"] = {
438757,
},
["[DNT]John Beetle Summon"] = {
438758,
},
["Trüffelsuche mit Titannirum"] = {
438759,
},
["[DNT]Ringo Beetle Summon"] = {
438760,
},
["Trüffelsuche mit Bulbophyll"] = {
438761,
},
["[DNT]Stuart Beetle Summon"] = {
438762,
},
["Bien-bien-hurra!"] = {
438763,
438797,
438813,
439418,
},
["Trüffelsuche mit Durania"] = {
438764,
},
["[DNT]Yoko Beetle Summon"] = {
438765,
},
["Trüffelsuche mit Stapellia"] = {
438766,
},
["[DNT] Client - Gate C"] = {
438774,
},
["Pukki"] = {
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
["Doppelwumms"] = {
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
["Pheromonmal"] = {
438792,
},
["[DNT] Emote Salute"] = {
438793,
},
["Panzerzerschmetterer"] = {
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
["Besudelter Pfad"] = {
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
["Leuchten muss sein"] = {
438808,
438809,
438810,
},
["[DNT]Cancel Bug Auras"] = {
438820,
},
["Geldhieb"] = {
438821,
},
["Diabolischer Wichtel"] = {
438822,
},
["Diabolischer Blitz"] = {
438823,
},
["Triefende Dunkelheit"] = {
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
["Reaktiver Schaum"] = {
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
["Grünen Freund wegschicken"] = {
438851,
},
["Vorahnung der Hellseherei"] = {
438855,
440725,
},
["Umbralgespinst"] = {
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
["Arathibombe werfen"] = {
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
["Schulterratte"] = {
438887,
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
["Klebrige Komplikationen"] = {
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
["Kristallisiertes Kraut überladen"] = {
438952,
},
["Modifiziertes Kraut überladen"] = {
438953,
},
["Verstrahltes Kraut überladen"] = {
438955,
},
["Säurepfützen"] = {
438957,
439776,
439777,
457444,
457467,
},
["Sporenverschmolzene Kräuter überladen"] = {
438961,
},
["Spontanverteilung (Selbst)"] = {
438964,
},
["Missbrauchskanalisierung"] = {
438967,
},
["Schredderstich"] = {
438971,
438975,
441410,
441413,
},
["Client C"] = {
438972,
},
["Kobold Insta-Gib Name Change [DNT]"] = {
438977,
},
["[DNT] Push Scrapping Tutorial"] = {
438978,
},
["Client B"] = {
438981,
},
["Client D"] = {
438982,
},
["Bogen des Waldläuferhauptmanns"] = {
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
["Toxischer Schlag"] = {
438999,
439012,
439024,
},
["Acid"] = {
439000,
439943,
440130,
},
["Zusammenkauern Kap. 01->Kap. 02"] = {
439004,
},
["Gezähmt"] = {
439006,
},
["[DNT] Flight Course Complete"] = {
439007,
},
["Alyza Ping (DNT)"] = {
439008,
},
["Zerstörerische Läuterung"] = {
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
["Abwesenden Sprecher akzeptieren"] = {
439018,
},
["Skardyn-Leerenkanalisierung"] = {
439019,
},
["Aggressive Fähre"] = {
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
["Bräutaler Aufwärtshaken"] = {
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
["Azerothische Einstimmung"] = {
439038,
441369,
},
["Kristallines Portal"] = {
439043,
439055,
441371,
441373,
},
["Die Irdenen - Schnitzerei"] = {
439049,
},
["Metaedelstein"] = {
439052,
},
["Zahnradedelstein"] = {
439053,
},
["[DNT] Bomb Target Strike"] = {
439057,
},
["Erwachende Steinschwinge"] = {
439058,
},
["Erwachende Rubinschwinge"] = {
439060,
},
["Polishing [DNT]"] = {
439062,
},
["Golem aktivieren"] = {
439064,
},
["Jump to box [DNT]"] = {
439071,
457037,
457074,
461864,
},
["Kaum verdächtige Kiste"] = {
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
["Truppen zusammenrufen"] = {
439137,
},
["Reisender Wildling"] = {
439138,
},
["Arkaner Einfluss"] = {
439139,
439169,
439185,
439186,
},
["Die Irdenen - Schmieden"] = {
439142,
449183,
},
["Die Irdenen - Schaufel"] = {
439144,
},
["Die Irdenen - Bergbau"] = {
439146,
},
["[DNT] Stormrook Overloaded Override - Wider Cone"] = {
439150,
},
["Blubbi!"] = {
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
["Flauschi beschwören"] = {
439162,
439163,
},
["Haltet das!"] = {
439167,
439173,
},
["[DNT] Summon arcane visual"] = {
439168,
},
["Mutagenüberladung"] = {
439172,
441538,
},
["Von Dreck bedeckt"] = {
439174,
439213,
},
["Covered in Dirt"] = {
439175,
439212,
},
["Seide ziehen"] = {
439178,
439180,
439184,
439206,
},
["[DNT] Cooking Pot"] = {
439179,
},
["Maulwurfansturm-Rückstoß"] = {
439181,
},
["Maulwurfansturm"] = {
439182,
},
["Gear Palanquin Cosmetic"] = {
439187,
},
["Arkane Verdopplung"] = {
439189,
439190,
},
["Arkane Verdopplung - Mykopracht"] = {
439192,
},
["Klasse - Todesritter - Beschwören - Blutbestie"] = {
439193,
},
["Arkane Verdopplung - Orbinid"] = {
439194,
},
["Arkane Verdopplung - Reiztropfen"] = {
439195,
},
["Arkane Verdopplung - Segensblume"] = {
439196,
},
["Arkane Verdopplung - Arathors Speer"] = {
439197,
},
["Haftendes Toxin"] = {
439198,
},
["Seidenfaden"] = {
439201,
443159,
},
["Brennende Gärung"] = {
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
["Frisch aufgestiegen"] = {
439211,
},
["[DNT] Fog Beast Red Visual"] = {
439225,
440039,
},
["[DNT] Fog Beast Black Visual"] = {
439227,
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
["Götze der Erdenmutter"] = {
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
["Pheromone einsetzen"] = {
439610,
},
["[DNT] Player Appearance Aura - Tier 3"] = {
439264,
},
["Kerzenkrone"] = {
439279,
439322,
439346,
439351,
},
["Netzklingen"] = {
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
["Lichtberührter Götze"] = {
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
["Wackelig"] = {
439328,
441711,
},
["Combat Ping [DNT]"] = {
439340,
},
["Spleißung"] = {
439341,
},
["[DNT] Combat Protection"] = {
439344,
439345,
},
["Jagdzielfernrohr"] = {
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
["Transmogrifikation erlernen: Plünderfürsthelm"] = {
439355,
},
["Periodic Bow Shoot [DNT]"] = {
439356,
439357,
},
["10.2.5 HSAnn - HS Table - Stool - Mirror Name"] = {
439358,
},
["Sporenverschmolzener Rausch"] = {
439360,
439466,
},
["Ich bin jetzt Zet-Zet!"] = {
439361,
},
["Periodic Smite [DNT]"] = {
439362,
439363,
},
["Ready Bow [DNT]"] = {
439364,
},
["Sprudelndes Starkbier"] = {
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
["Truppen, sammelt Euch!"] = {
439366,
439367,
},
["Transmogrifikation erlernen: Plünderfürstrobe"] = {
439370,
},
["Transmogrifikation erlernen: Plünderfürstfüße"] = {
439372,
},
["Transmogrifikation erlernen: Plünderfürsthüfte"] = {
439373,
},
["Transmogrifikation erlernen: Plünderfürsthandgelenk"] = {
439375,
},
["Transmogrifikation erlernen: Plünderfürsthand"] = {
439377,
},
["Transmogrifikation erlernen: Plünderfürstbeine"] = {
439378,
},
["Transmogrifikation erlernen: Plünderfürstumhang"] = {
439379,
},
["Transmogrifikation erlernen: Plünderfürstschulterkleidung"] = {
439380,
},
["Den Schwarm rufen"] = {
439381,
1310082,
1310083,
},
["Transmogrifikation erlernen: Plünderfürststab"] = {
439382,
},
["Transmogrifikation erlernen: Plünderfürstschwert 1"] = {
439383,
},
["Transmogrifikation erlernen: Plünderfürstschwert 2"] = {
439384,
},
["Transmogrifikation erlernen: Plünderfürstaxt"] = {
439386,
},
["Transmogrifikation erlernen: Plünderfürstschusswaffe"] = {
439388,
},
["Transmogrifikation erlernen: Dolch"] = {
439389,
},
["Transmogrifikation erlernen: Schwert 1"] = {
439390,
},
["Transmogrifikation erlernen: Schwert 2"] = {
439391,
},
["Transmogrifikation erlernen: Axt"] = {
439392,
},
["Transmogrifikation erlernen: Schusswaffe 1"] = {
439393,
},
["Transmogrifikation erlernen: Schusswaffe 2"] = {
439394,
},
["Zet-Zet beschwören, um Fahrzeug zu werden"] = {
439400,
},
["Wechselhafte Anomalien"] = {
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
["Dunkle Eingeweide"] = {
439408,
439409,
1232116,
1232118,
},
["Gehärtetes Netz"] = {
439412,
455831,
},
["Furchtloser Mut"] = {
439413,
},
["Sturmreiter rufen"] = {
439416,
439425,
439433,
},
["Pirschernetz"] = {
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
["Kristallinfusion"] = {
439426,
},
["Turbo Boost Cosmetic"] = {
439442,
},
["Transmogrifikation erlernen: Helm 1"] = {
439445,
},
["Transmogrifikation erlernen: Helm 2"] = {
439446,
},
["Transmogrifikation erlernen: Füße 1"] = {
439448,
},
["Transmogrifikation erlernen: Füße 2"] = {
439450,
},
["Transmogrifikation erlernen: Beine 1"] = {
439451,
},
["Transmogrifikation erlernen: Beine 2"] = {
439452,
},
["Transmogrifikation erlernen: Brust"] = {
439453,
},
["Transmogrifikation erlernen: Hemd"] = {
439454,
},
["Transmogrifikation erlernen: Umhang 1"] = {
439455,
},
["Transmogrifikation erlernen: Umhang 2"] = {
439456,
},
["Transmogrifikation erlernen: Handschuhe 1"] = {
439457,
},
["Transmogrifikation erlernen: Handschuhe 2"] = {
439458,
},
["Abwärtstrend"] = {
439467,
439468,
439474,
},
["Relikt der Sucher aus alten Zeiten"] = {
439470,
439690,
459086,
459087,
459088,
459089,
459090,
459091,
},
["Zauber erlernen: Glücki"] = {
439475,
},
["Zauber erlernen: Blubbi"] = {
439477,
},
["Zauber erlernen: Glamrok"] = {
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
["Spielzeug erlernen: Warnschild"] = {
439490,
},
["Heiligfeuerbeschuss"] = {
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
["Schwung des Hauptmanns"] = {
439511,
},
["[DNT] Cancel Pandaria Event Shard"] = {
439514,
},
["Schattenpfad beschwören"] = {
439515,
439516,
443460,
1240990,
},
["[DN] Zu Boden springen"] = {
439519,
439533,
441308,
441310,
},
["Synergistischer Schritt"] = {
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
["Abenddämmerungsableben"] = {
439523,
},
["Flatternde Flügel"] = {
439524,
439586,
},
["Gedeihendes Wachstum"] = {
439528,
},
["Blutsucherranken"] = {
439531,
},
["Update Interactions [DNT]"] = {
439532,
440454,
},
["[DNT] Fog Beast Green Visual"] = {
439537,
},
["Aktives Absuchen"] = {
439538,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Player Detected - 1. Ping Area Trigger Creator"] = {
439541,
},
["Meuterei!"] = {
439544,
},
["Web Blades"] = {
439547,
},
["Fahrzeug fahren und Reaktion wechseln"] = {
439550,
},
["Zauber umkehren: Sitz 1 nutzen (DÄMONENERSCHAFFER) - Einzigartig"] = {
439551,
},
["Plünderfürst"] = {
439552,
},
["Pflichtbewusstsein"] = {
439556,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Goblin Detect Kick"] = {
439557,
},
["Infektiöse Sporenwolke"] = {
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
["Zischend heiß!"] = {
439565,
},
["Runenschmiede"] = {
439568,
},
["Verschlingende Rückstände"] = {
439569,
450905,
1252064,
1252065,
},
["Gierige Rückstände"] = {
439570,
450903,
},
["Ausgehungerte Rückstände"] = {
439571,
450904,
},
["Abschussgerät für Wachpostenleuchtfeuer"] = {
439572,
439573,
},
["Nexusdolche"] = {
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
["Zum Schweigen gebrachter Sprecher"] = {
439577,
457144,
},
["Purpurroter Nebel"] = {
439579,
440063,
},
["Wild Magic [DNT]"] = {
439580,
},
["Regelmäßiger Energieentzug"] = {
439582,
},
["[DNT] Can Start Q01/02 Conversation"] = {
439583,
},
["Golem herbeirufen"] = {
439584,
},
["[DNT] Start Q01/02 Conversation"] = {
439585,
},
["Bestäubung und Verbrennung"] = {
439592,
},
["[DNT] Flamethrower Trigger"] = {
439593,
},
["Flammenwerfer aufheben"] = {
439596,
},
["Bienenfreund"] = {
439597,
},
["Zuweisen"] = {
439602,
},
["[DNT] Flamethrower Visual"] = {
439603,
},
["Grüner Nebel"] = {
439604,
},
["Dunkler Nebel"] = {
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
["Truppen rufen"] = {
439611,
439612,
439613,
439614,
},
["[DNT]Valdrakken Citizen Kill Credit Spell"] = {
439615,
},
["Raketenbeschuss (Linie)"] = {
439617,
439618,
439622,
},
["Erbeuteter Erinnerungsedelstein"] = {
439619,
},
["[DNT] Hit Reaction - VFX - Damage"] = {
439620,
},
["Schattenstreich"] = {
439621,
439686,
439687,
},
["Netzschleuder"] = {
439628,
440695,
},
["[DNT] Hit Confirmation - VFX - Damage"] = {
439631,
},
["[DNT] Hit Reaction - VFX - Poison"] = {
439633,
},
["[DNT] Hit Reaction - VFX - Knockback"] = {
439636,
},
["Widerhallender Schatten"] = {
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
["Ausschlussprinzip"] = {
439644,
439646,
439763,
439764,
},
["Thrall Leap [DNT]"] = {
439653,
439656,
},
["Schattenflammenverzerrung"] = {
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
["Unverwüstlicher Eisengötze"] = {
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
["Miral Mordmantel beschwören"] = {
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
["Dämmerbringer"] = {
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
["Leerengeschosse"] = {
439702,
439706,
439730,
1282109,
1282112,
},
["Bismut"] = {
439705,
},
["Aqirit"] = {
439707,
},
["Eisenklaue"] = {
439708,
},
["Reichhaltiges Bismut"] = {
439709,
},
["Reichhaltiges Aqirit"] = {
439710,
},
["Reichhaltige Eisenklaue"] = {
439711,
},
["Bismutflöz"] = {
439712,
},
["Aqiritflöz"] = {
439713,
},
["Eisenklauenflöz"] = {
439714,
},
["Kristallisiertes Bismut"] = {
439715,
},
["Kristallisiertes Aqirit"] = {
439716,
},
["Kristallisierte Eisenklaue"] = {
439717,
},
["Heulendes Bismut"] = {
439718,
},
["Heulendes Aqirit"] = {
439719,
},
["Heulende Eisenklaue"] = {
439720,
},
["Schnellabbau-Bismut"] = {
439721,
},
["Schnellabbau-Aqirit"] = {
439722,
},
["Schnellabbau-Eisenklaue"] = {
439723,
},
["Getarntes Bismut"] = {
439724,
},
["Getarntes Aqirit"] = {
439725,
},
["Getarnte Eisenklaue"] = {
439726,
},
["Eingewebtes Bismut"] = {
439727,
},
["Eingewebtes Aqirit"] = {
439728,
},
["Eingewebte Eisenklaue"] = {
439729,
},
["Reiches Thema"] = {
439735,
},
["Flözthema"] = {
439736,
},
["Kristallisiertes Thema"] = {
439737,
},
["Heulendes Thema"] = {
439738,
},
["Schnellabbauthema"] = {
439739,
},
["Tarnthema"] = {
439740,
},
["Eingewebtes Thema"] = {
439741,
},
["Kristallisierte Vorkommen überladen"] = {
439742,
},
["Heulende Vorkommen überladen"] = {
439743,
},
["Sprengsätze überladen"] = {
439744,
},
["Eingewebte Ablagerungen überladen"] = {
439747,
},
["Aurora"] = {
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
["Netzbrecher"] = {
439794,
439795,
445494,
},
["Verlangsamter Fall"] = {
439802,
},
["[DNT] Celormu Up"] = {
439803,
},
["[DNT] Celormu Down"] = {
439804,
},
["Mit Vanathia sprechen"] = {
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
["Ätzspucke"] = {
439811,
440191,
448887,
448888,
451471,
451479,
451499,
},
["Infizierte Ausgeburt"] = {
439812,
439815,
439817,
455284,
455373,
459658,
},
["Seidengrab"] = {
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
["Fackel schwenken"] = {
439816,
},
["Schwarzblutkerze"] = {
439819,
},
["[DNT] Push Essence Tutorial"] = {
439828,
},
["Blutiges Miasma"] = {
439832,
1305735,
1305745,
1305769,
1305778,
},
["Erbeuteter Kürbis A"] = {
439833,
441446,
},
["Kalte Retoure"] = {
439834,
439836,
439840,
},
["Erbeuteter Kürbis B"] = {
439839,
},
["Erbeuteter Kürbis C"] = {
439844,
},
["Erbeutete Erinnerungsedelsteine"] = {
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
["Einen alten Stiefel erbeutet"] = {
439855,
},
["Gewaltiger Blitzschlag"] = {
439856,
1257565,
1257566,
1257569,
1257576,
},
["[DNT] Push Thread Tutorial"] = {
439863,
},
["[DNT] Scare Spiderlings"] = {
439864,
},
["Wütender Elementar"] = {
439866,
},
["Jagd unter freiem Himmel"] = {
439868,
},
["Hartnäckigkeit des Wildpirschers"] = {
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
["Unverwüstliches Blühen"] = {
439880,
},
["[DNT] Reverse Cast Mirror Image"] = {
439881,
},
["Wurzelnetz"] = {
439882,
439887,
439888,
},
["Strategische Infusion"] = {
439890,
439891,
},
["Bombing Credits [DNT]"] = {
439892,
},
["Umschlingender Vortex"] = {
439895,
},
["[DNT] Client Scene: Brinthe Becomes High Speaker"] = {
439896,
465025,
},
["Zweiköpfigen Höhlenbohrer beschwören"] = {
439898,
},
["Wurmtor"] = {
439899,
439900,
},
["Blumenwanderung"] = {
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
["Den Wurm reiten"] = {
439914,
439916,
439923,
439925,
},
["[DNT] Storm Sudden Death Aura - Intensity Four"] = {
439915,
},
["Tödlicher Dolch"] = {
439919,
},
["Standardwaffe"] = {
439921,
},
["Blutiger eiserner Spalter"] = {
439922,
},
["Verkalktes Claymore"] = {
439924,
},
["Macht des Wildpirschers"] = {
439926,
},
["Schwarzstahlsäbel"] = {
439927,
},
["Vergoldetes Siegel des Plünderfürsten"] = {
439928,
},
["Bund mit der Natur"] = {
439929,
},
["Edles Rapier des Plünderfürsten"] = {
439930,
},
["Silberner Entersäbel des Plünderfürsten"] = {
439931,
},
["Kopfabtrenner des Plünderfürsten"] = {
439933,
},
["Abstoßender Schild"] = {
439948,
440739,
},
["Handkanone des Plünderfürsten"] = {
439949,
},
["Kupferkanone"] = {
439950,
},
["Meisterlicher Mehrfachschuss"] = {
439951,
},
["Standardschusswaffe"] = {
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
["Tägliche Quests: Löwenlandung"] = {
439963,
439965,
},
["Tägliche Quests: Herrschaftsfeste"] = {
439964,
439966,
},
["Tägliche Quests: Klaxxi"] = {
439967,
439969,
},
["[DNT] Reverse Cast Copy Brann"] = {
439968,
},
["[DNT] Undead Clone Shimmer"] = {
439970,
},
["Tägliche Quests: Orden der Wolkenschlange"] = {
439972,
439973,
},
["Tägliche Quests: Zeitlose Insel"] = {
439974,
439975,
},
["Tägliche Quests: Insel des Donners"] = {
439976,
439977,
439978,
439979,
},
["Zombieklon beschwören"] = {
439980,
},
["Flammende Barriere"] = {
439984,
},
["Flammender Regen"] = {
439986,
440000,
},
["[DNT] Free Priest"] = {
439993,
},
["König Gobbi beschwören"] = {
439994,
439999,
},
["Bindende Netze"] = {
440001,
464748,
},
["Fantastische Maschine"] = {
440003,
},
["Blutfieber"] = {
440005,
440769,
},
["Regen der Irdenen"] = {
440007,
440101,
440102,
},
["Blick auf den Frieden"] = {
440008,
440016,
},
["Staubige Haarbürste"] = {
440009,
},
["Blood Burst [DNT]"] = {
440011,
},
["[DNT] Priest Follow"] = {
440017,
},
["Netzentferner"] = {
440018,
},
["Beguiling Lure Aura [DNT]"] = {
440024,
},
["Betörender Köder"] = {
440025,
},
["[DNT] Barrel Explosion - Cancel"] = {
440029,
},
["In Dunkelheit gebunden"] = {
440031,
443532,
},
["Hartnäckiger Griff"] = {
440033,
440035,
},
["Reduced Wild Wallop Damage [DNT]"] = {
440038,
},
["Xalans Grausamkeit"] = {
440040,
},
["Geschwärzte Seele"] = {
440043,
441638,
445731,
445736,
},
["Xalans Wildheit"] = {
440044,
},
["Mal von Peroth'arn"] = {
440045,
},
["Mal von Xavius"] = {
440046,
},
["Wöchentlich erweckte Aktivitäten"] = {
440047,
},
["Zornsäerrituale"] = {
440048,
},
["Herzschindertaktiken"] = {
440051,
},
["Die Saat ihres Untergangs"] = {
440055,
},
["Fluch der Satyrn"] = {
440057,
442804,
},
["Aura der Entkräftung"] = {
440059,
449587,
},
["Zevrims Abhärtung"] = {
440065,
},
["Siechhufs Plan"] = {
440070,
},
["Remove Validation [DNT]"] = {
440075,
},
["[DNT] Pet Test"] = {
440076,
},
["Triefender Honig"] = {
440082,
440087,
441171,
441179,
449702,
},
["Großer Beutel mit Traumwappen des Drachen"] = {
440088,
},
["Schieferschritt"] = {
440099,
440100,
},
["Große Tasche mit erweckten Wappen des Welpen"] = {
440103,
},
["Einmal vollmachen"] = {
440104,
440147,
442108,
},
["Flight Aura [DNT]"] = {
440115,
460471,
1215271,
1256804,
},
["Harmonische Verfassung"] = {
440116,
},
["Zwillingssprossen"] = {
440117,
},
["Kraftvolle Kriecher"] = {
440119,
},
["Berstender Wuchs"] = {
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
["Eissicheln"] = {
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
["Honigmarinade"] = {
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
["Eisenluntenexplosion"] = {
440152,
449750,
},
["[DNT] Parrot Glider"] = {
440155,
},
["[DNT] Fall - Land- Explosion - Parrot"] = {
440157,
},
["Nerubische Blutlache"] = {
440165,
},
["Glyphe 'Faelinienstampfen'"] = {
440170,
},
["Sporensammler"] = {
440173,
440174,
},
["Bereit zum Fressen"] = {
440177,
},
["Tollkühner Einschlag"] = {
440178,
},
["Kristalline Ermächtigung"] = {
440183,
},
["Gebt mir fünf!"] = {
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
["[DNT] Ping Portal"] = {
440201,
},
["Bomberlinie"] = {
440203,
},
["Tod verursachen"] = {
440205,
470593,
},
["Notes Event Started Ping [DNT]"] = {
440209,
},
["[DNT] Summon Lava Slug"] = {
440211,
},
["Spinnweben zersetzen"] = {
440214,
},
["Grausames Gift"] = {
440215,
},
["Totstellen (Keine Animation, Selbst)"] = {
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
["Ein alter Stiefel"] = {
440230,
},
["[DNT] Air Root Then Boost"] = {
440237,
},
["Von Spinnen bedeckt"] = {
440239,
},
["Aus Netz befreien"] = {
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
["Schubkarre"] = {
440244,
},
["Besen"] = {
440245,
},
["Koboldnetz"] = {
440248,
445925,
},
["Glyphe 'Speer der Bastion'"] = {
440250,
},
["Glyphe 'Die Jagd'"] = {
440251,
},
["Glyphe 'Futter für die Flamme'"] = {
440255,
},
["Glyphe 'Elysischer Erlass'"] = {
440256,
},
["Glyphe 'Gedankenspiele'"] = {
440257,
},
["Glyphe 'Monströse Gliedmaße'"] = {
440258,
},
["Glyphe 'Todeschakram'"] = {
440261,
},
["Glyphe 'Machtverschiebung'"] = {
440262,
},
["Glyphe 'Strahlender Funke'"] = {
440264,
},
["Glyphe 'Waffen der Ordnung'"] = {
440265,
},
["Glyphe 'Göttlicher Glockenschlag'"] = {
440267,
},
["Glyphe 'Segen der Jahreszeiten'"] = {
440268,
},
["Glyphe 'Widerhallender Tadel'"] = {
440270,
},
["Glyphe 'Sepsis'"] = {
440272,
},
["Glyphe 'Geißelung'"] = {
440275,
},
["Glyphe 'Urzeitliche Welle'"] = {
440276,
},
["Machtvoller Wutanfall"] = {
440277,
},
["Glyphe 'Seelenfäule'"] = {
440278,
},
["Gitter öffnen"] = {
440280,
},
["Runenverzierte Platten"] = {
440282,
440289,
440290,
},
["Glyphe 'Konvokation der Geister'"] = {
440286,
},
["Glyphe 'Adaptiver Schwarm'"] = {
440287,
},
["Machterfüllendes Heulen"] = {
440288,
},
["Peculiar Fungi"] = {
440294,
},
["Seltsame Pilze untersucht"] = {
440298,
},
["Alchemy Event Started Ping [DNT]"] = {
440303,
},
["Schatteneruptionen"] = {
440308,
},
["Exfiltrieren"] = {
440320,
},
["Giftgerät 01 beschwören"] = {
440322,
440323,
440325,
},
["Xal'ataths Geschenk"] = {
440328,
1216944,
1221061,
1221063,
},
["Zeitlose Schriftrolle der Intelligenz"] = {
440354,
},
["Zeitlose Schriftrolle der Seelenstärke"] = {
440355,
},
["[DNT] Tank"] = {
440356,
},
["Arkaner Ausbruch"] = {
440357,
441312,
},
["[DNT] Assist"] = {
440358,
},
["Zeitlose Schriftrolle der Wildnis"] = {
440361,
},
["Zeitlose Schriftrolle des Schlachtrufs"] = {
440364,
},
["Verbesserte Sicht"] = {
440365,
441000,
},
["Djuuk Uukems Bananenkanone"] = {
440369,
440374,
},
["Sporenverschmolzene Visionen"] = {
440371,
440379,
},
["Leerenschredder"] = {
440377,
440403,
440407,
440413,
440521,
440566,
453683,
},
["Sporenverschmolzene Explosion"] = {
440378,
},
["Rosa Elekk: Transportmittel"] = {
440382,
},
["Mit Peitschenpilzstaub besprenkelt"] = {
440383,
},
["Mit Peitschenpilzstaub bedeckt"] = {
440385,
},
["[DNT] Storm Sudden Death Aura - V2"] = {
440392,
},
["Vorteil des Zeitläufers"] = {
440393,
},
["Ansturm des rosa Elekk"] = {
440394,
},
["Tainted"] = {
440404,
440405,
},
["[DNT] Negatively Charged"] = {
440410,
},
["Rosa Elekk reiten"] = {
440415,
440423,
},
["Schattenshunpo"] = {
440419,
440425,
440434,
440437,
},
["Dunkelparanoia"] = {
440420,
441285,
441286,
441391,
},
["Experimentelle Dosierung"] = {
440421,
440435,
442526,
442659,
442660,
},
["[DNT]Red Flower Kill Credit Spell"] = {
440428,
},
["Korrekt kostümiert"] = {
440429,
443348,
461967,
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
["Versteckspiel"] = {
440436,
440542,
448524,
448753,
448796,
1303800,
1303814,
1305377,
},
["Force Cast Ceaseless Flame [DNT]"] = {
440441,
},
["Wirken von 'Pyroprügler' erzwingen"] = {
440443,
},
["Zovaals Seelenfresser"] = {
440444,
},
["Irdenenfreischaltung"] = {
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
["Raureifdolch"] = {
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
["Nerubischen Käfer beschwören"] = {
440485,
},
["[DNT] Investigate Fail Ping"] = {
440500,
456315,
},
["Durchbohrende Eruption"] = {
440503,
440504,
},
["Pfählender Stachel"] = {
440507,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Pipe Ingress 1 Taxi"] = {
440512,
},
["<DNT> Start Conversation>"] = {
440515,
},
["Lufteinschluss"] = {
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
["Mine auslösen"] = {
440519,
},
["Hab ich Euch gefunden!"] = {
440525,
448799,
1303808,
},
["<DNT> Phase Shift"] = {
440530,
1226958,
},
["Schuppe der Erweckung"] = {
440532,
440537,
440572,
440573,
},
["Fire Blink Visual [DNT]"] = {
440534,
440540,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Pipe Ingress - FPath Version"] = {
440535,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Pipe 1 Ingress - Teleport Version [DNT]"] = {
440539,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Pipe 2 Ingress - Teleport Version [DNT]"] = {
440541,
},
["Feuerbiene"] = {
440544,
440546,
440548,
440565,
440568,
},
["Stöbern"] = {
440549,
},
["Vorräte halten"] = {
440550,
},
["Kobold Lt Death Ping [DNT]"] = {
440554,
},
["Kobyssköder beschwören"] = {
440555,
},
["<DNT> Anduin Follow"] = {
440556,
440559,
},
["<DNT> Send Anduin to Turn in Spot"] = {
440570,
},
["Nerubischer Gleiter"] = {
440571,
},
["WOTLK-Haustier freischalten"] = {
440575,
},
["Kluftschnittwunde"] = {
440576,
440577,
},
["WOTLK-Reittier freischalten"] = {
440578,
},
["Towing Egg Movement Check [DNT]"] = {
440582,
443462,
},
["[DNT] Drop Loot In Place"] = {
440587,
},
["Anzeigenfarbe überschreiben"] = {
440590,
1217175,
1224574,
1225230,
1235414,
1236166,
1247531,
1251590,
1289861,
1289862,
},
["Beißende Präsenz"] = {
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
["Netzgeschoss"] = {
440619,
},
["Lichtturm"] = {
440621,
},
["Pyroprügler"] = {
440627,
},
["Lampenlicht"] = {
440635,
442048,
},
["Schwarzblut beschwören"] = {
440644,
},
["Feuerfliegen"] = {
440645,
440646,
442055,
},
["Probieren geht über Studieren"] = {
440647,
},
["Aufträge erhalten"] = {
440649,
},
["Wogende Flamme"] = {
440652,
440653,
},
["Verfolgungsquest abschließen"] = {
440654,
},
["Ermächtigt!"] = {
440655,
},
["Perfekte Vision"] = {
440661,
},
["Vorbeugende Maßnahmen"] = {
440662,
},
["Rettet den Tag"] = {
440669,
},
["Göttliche Federn"] = {
440670,
},
["Vorsorge"] = {
440671,
},
["[DNT] Holding Mug"] = {
440682,
},
["Pink Elekk Aura Cancel"] = {
440686,
},
["Honigsalve"] = {
440687,
},
["[DNT]Emberthal Turn-in Conversation Aura"] = {
440688,
},
["Ewige Nacht"] = {
440689,
442275,
442276,
442277,
442278,
442584,
464923,
},
["Alchemistisches Bombardement"] = {
440691,
440694,
},
["Nullstein kombinieren"] = {
440698,
},
["Arcane Spell Visual"] = {
440706,
},
["Arcane Spell Visual 2"] = {
440708,
},
["Balliste"] = {
440714,
1244182,
1244213,
1244615,
1254395,
1254396,
},
["Stimmzauberstab"] = {
440716,
445550,
},
["Schutz in der Nähe"] = {
440717,
},
["[DNT] Node Kill Credit"] = {
440718,
1232053,
},
["Brinthe Takeoff [DNT]"] = {
440719,
},
["Ausrichtungsknoten"] = {
440723,
440736,
440737,
},
["Gesammelte Bandagen"] = {
440729,
},
["Regale sichern"] = {
440732,
},
["Lose Regale"] = {
440733,
},
["Vorlagenmodifikator erhöhen"] = {
440735,
},
["Vorhersehbare Umstände"] = {
440738,
},
["[DNT] Cancel Beckon Conversation"] = {
440740,
},
["Zweisicht"] = {
440742,
},
["Schicksalsbeuger"] = {
440743,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Decoy Detected - 1. Ping Area Trigger Creator"] = {
440750,
},
["[DNT] Void Zone - Grant Experience - Pirate Loot"] = {
440758,
},
["Teleport nach Irgendwo"] = {
440765,
446148,
},
["Geprüfte Sicherheit"] = {
440766,
},
["In Sicherheit ziehen"] = {
440767,
440770,
},
["Alekks Gefährt nach Hause"] = {
440787,
},
["Arsenal: Leerenberührte Waffen"] = {
440797,
},
["[DNT] Wenren Helped Kill Credit"] = {
440799,
},
["Dunkle Dämpfung"] = {
440800,
440801,
454762,
457818,
458117,
458183,
},
["Dunkelrissschmettern"] = {
440805,
440806,
440807,
458849,
458850,
},
["Schriftrollenträger"] = {
440814,
},
["No NPC Damage Below 100%"] = {
440816,
},
["Bootsschuss"] = {
440819,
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
440834,
440839,
},
["Verächtliche Wut"] = {
440849,
},
["[DNT] Unlearn Timerunning Utility Spells"] = {
440850,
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
["Ein Seelenschmaus"] = {
440861,
},
["Pipe Cap [DNT]"] = {
440863,
},
["Runenschloss erschaffen"] = {
440866,
},
["Vorderes Tor der Nerub'ar"] = {
440867,
},
["Beschussaura"] = {
440871,
440894,
},
["Put Me in the Water Aura [DNT]"] = {
440872,
440979,
},
["Sanktum der Nerub'ar"] = {
440875,
},
["Honigregen"] = {
440876,
440880,
440881,
440887,
},
["Kill Trigger"] = {
440877,
},
["Kaserne der Nerub'ar"] = {
440878,
},
["Brücke der Nerub'ar"] = {
440879,
},
["Zum Bau reiten"] = {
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
["Bringt mich ins Wasser"] = {
440905,
440980,
},
["[DNT] Fearbreaker Aura"] = {
440907,
443627,
},
["Evolutionskammern der Nerub'ar"] = {
440908,
},
["Phase: Murmuring Guards [DNT]"] = {
440909,
},
["Opulente Halle der Nerub'ar"] = {
440910,
},
["Blutlachen der Nerub-ar"] = {
440911,
},
["Zeitloses Chaos"] = {
440916,
},
["Fist Weapons [DNT]"] = {
440918,
},
["Zeitlose Berührung"] = {
440920,
},
["Bälge aufbereiten - |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
440929,
},
["Bälge aufbereiten - |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
440934,
},
["Geläuterte Gewalt"] = {
440940,
},
["Chitin aufbereiten - |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
440942,
},
["Chitin aufbereiten - |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
440943,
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
["Schmelzende Kerze"] = {
440974,
},
["Hebt mich auf"] = {
440976,
},
["Messer schärfen"] = {
440977,
1223388,
},
["Destroy Fish On Abandon [DNT]"] = {
440982,
},
["Offensiv: Raureifpfeil"] = {
440983,
},
["Rückstoß des Ordens der Nacht"] = {
440984,
440985,
440986,
},
["Cosmetic - EmoteWave Sitting"] = {
440988,
},
["Tür freiräumen"] = {
440990,
440994,
},
["Greifhaken einsetzen"] = {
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
["Lebenskraft des Veteranen"] = {
440993,
},
["Arterielle Blutung"] = {
440995,
},
["Vergifteter Impuls"] = {
440999,
441145,
},
["Seht mich!"] = {
441002,
1260813,
},
["Umhang tragen"] = {
441006,
},
["Handschuhe tragen"] = {
441007,
},
["Titanengerät tragen"] = {
441009,
},
["Holding Weapons [DNT]"] = {
441013,
},
["Stärkende Pheromone"] = {
441015,
},
["Berserkerpheromon"] = {
441016,
},
["Ranzige Pheromone"] = {
441019,
441021,
},
["Lampenanzünderketten"] = {
441020,
},
["Lampenanzünder"] = {
441022,
464575,
},
["Neruberpheromone"] = {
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
["Umhang geben"] = {
441026,
},
["Handschuhe geben"] = {
441027,
},
["Waffen geben"] = {
441028,
},
["Titanengerät geben"] = {
441029,
441854,
},
["Erbeutete Flasche"] = {
441031,
},
["Deliver Cinderbrew KC [DNT]"] = {
441034,
},
["[DNT] Create Cinderbrew Sampler"] = {
441036,
},
["Flüchtige Pheromone"] = {
441037,
441038,
441039,
441040,
},
["Geläuterter Hass"] = {
441046,
},
["Geläuterter Stolz"] = {
441048,
},
["Geläuterter Zorn"] = {
441050,
},
["Runengezeichnete Tunika"] = {
441051,
},
["Runengezeichnete Treter"] = {
441052,
},
["Runengezeichneter Handschutz"] = {
441053,
},
["Runengezeichnete Kapuze"] = {
441054,
},
["Runengezeichnete Beinwickel"] = {
441055,
},
["Runengezeichneter Mantel"] = {
441056,
},
["Runengezeichneter Gürtelbund"] = {
441057,
},
["Runengezeichnete Armbinden"] = {
441058,
},
["Glyphengravierte Brustplatte"] = {
441059,
},
["Glyphengravierte Stampfer"] = {
441060,
},
["Glyphengravierte Stulpen"] = {
441061,
},
["Glyphengravierte Haube"] = {
441062,
},
["Glyphengravierte Beinschienen"] = {
441063,
},
["Glyphengravierte Schulterklappen"] = {
441064,
},
["Glyphengravierte Bindungen"] = {
441065,
},
["Glyphengravierte Unterarmschienen"] = {
441066,
},
["[DNT] Cancel Stealth"] = {
441071,
},
["Erinnerungsmagnet"] = {
441075,
441078,
441095,
},
["Zeitlose Trommeln"] = {
441076,
},
["Phiole des Zeitläufers"] = {
441079,
},
["Edelsteinbeschaffung"] = {
441085,
441086,
453472,
453473,
},
["Magnetisches Stoßfeuer"] = {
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
["Zeitläufertrunk der Macht"] = {
441108,
},
["Zeitläufertrunk der Gesundheit"] = {
441109,
},
["Uralte Strategien"] = {
441111,
},
["Drachenleckerli"] = {
441117,
1225965,
},
["Bienenrakete"] = {
441119,
441123,
441344,
},
["Spinnen auf Gesicht beschwören"] = {
441121,
},
["[DNT] Combat Section 1!"] = {
441122,
447530,
},
["Trillern der gesättigten Brut"] = {
441131,
460613,
},
["Kleines Ei"] = {
441138,
444332,
452661,
453962,
457547,
},
["Weapon Visual [DNT]"] = {
441139,
},
["Beulen"] = {
441141,
},
["Mittelgroßes Ei"] = {
441142,
442723,
446400,
452664,
453968,
458956,
},
["Ungesehene Klinge"] = {
441144,
441146,
459485,
},
["Bienen?"] = {
441148,
},
["Nostwins Gutschein"] = {
441154,
1225967,
},
["Zet-Zet ZZ-01-47 Reaktion Normal"] = {
441156,
},
["Zet-Zet ZZ-01-47 Reaktion Schroff"] = {
441158,
},
["Zee-Zee ZZ-01-47 - Response BeepBoop"] = {
441159,
},
["Schriftrolle der Beschwörung"] = {
441169,
},
["Großes Ei"] = {
441174,
442691,
452665,
453969,
},
["Skardynköder"] = {
441178,
441218,
441220,
},
["Rechtschaffene Raserei"] = {
441197,
441198,
441199,
},
["Flügelführer"] = {
441206,
},
["Heiliger Märtyrer"] = {
441207,
441208,
441209,
441210,
},
["Erweiterter Kampf"] = {
441212,
},
["Getränk verschütten"] = {
441214,
},
["Pulsierende Aura"] = {
441217,
},
["Umgeleitete Macht"] = {
441219,
},
["Study the Altar [DNT]"] = {
441223,
441349,
441350,
},
["Weberfreund"] = {
441227,
465376,
465720,
465721,
},
["Cosmetic - EmoteTalk Upper"] = {
441232,
441234,
},
["Chiffre: Kritischer Trefferwert"] = {
441236,
},
["Chiffre: Tempo"] = {
441237,
},
["Chiffre: Meisterschaft"] = {
441238,
},
["Chiffre: Vielseitigkeit"] = {
441239,
},
["Gratisproben?"] = {
441242,
},
["Unerbittliche Belagerung"] = {
441246,
441248,
},
["Reset Combat [DNT]"] = {
441249,
},
["Spiegelungen"] = {
441250,
},
["Reparaturset"] = {
441251,
446113,
},
["Flinker Flieger"] = {
441253,
},
["Verjüngender Honig"] = {
441254,
441311,
441627,
441646,
},
["Kill Ping [DNT]"] = {
441258,
},
["Netzharpune"] = {
441261,
},
["Boss Ping [DNT]"] = {
441262,
},
["Hinterhältige Ablenkungen"] = {
441263,
},
["Riesenrandale"] = {
441264,
},
["Höhlenkreatur"] = {
441267,
},
["Statische Hülle"] = {
441269,
},
["Zap [DNT]"] = {
441271,
463861,
},
["Überraschungsschläge"] = {
441273,
},
["Desorientierende Schläge"] = {
441274,
},
["Versteckter Kobold"] = {
441278,
},
["Beschworener Kobold"] = {
441279,
},
["Beschworener Skardyn"] = {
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
["Spitzhacke gravieren"] = {
441296,
},
["11.0 Z2 - Max Level - Ch 3 - Q02 - Detection Grace Period"] = {
441309,
},
["Zerfetzte Wunde"] = {
441314,
},
["Rasiermesserscharfe Klauen"] = {
441315,
},
["Rasende Sprünge"] = {
441316,
441319,
441341,
441343,
},
["Extraction [DNT]"] = {
441317,
},
["Makellose Gestalt"] = {
441321,
441326,
},
["[DNT] Investigation Success"] = {
441322,
},
["[DNT] Vehicle Test Spell"] = {
441323,
},
["Unvergessener goldener Greif"] = {
441324,
},
["Unvergessener Windreiter"] = {
441325,
},
["Gasthausstuhl-Transportmittel"] = {
441328,
},
["Köstliches Ei"] = {
441330,
},
["Spawn Sound [DNT]"] = {
441331,
},
["[DNT] Attack2HL>CombatWound"] = {
441332,
},
["Verderbende Sporen"] = {
441333,
442694,
},
["Explosives Erwachen"] = {
441334,
},
["[DNT] Zarein Zaps Victims"] = {
441338,
},
["Tausend Schnitte"] = {
441346,
},
["Bienenfuror"] = {
441351,
441353,
},
["[DNT] Time Bubble"] = {
441356,
1241140,
},
["Höret ihren Gesang"] = {
441358,
},
["Flimmerstoß"] = {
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
["Propaganda des Ordens der Nacht"] = {
441366,
},
["Flinke Prügel"] = {
441367,
459497,
},
["Sporenbetäubt"] = {
441374,
},
["[DNT] 11.0 Z1 - Max Level - 10 - Post RTC (RPS)"] = {
441386,
441411,
},
["Bienentoxin"] = {
441394,
441397,
},
["Skrupellos"] = {
441398,
},
["So gerissen"] = {
441403,
},
["Schattenwahnsinnig"] = {
441405,
},
["[DNT] Countdown Aura"] = {
441407,
},
["Nicht so misstrauisch"] = {
441415,
},
["Tödlicher Sprössling"] = {
441422,
},
["Phase Transition P2 -> P1"] = {
441427,
},
["Wolkendecke"] = {
441429,
441587,
},
["Missglückte Ladung"] = {
441434,
441496,
441501,
441505,
},
["Lanze des Lichts"] = {
441435,
442124,
448053,
448054,
},
["Arachnophobie-Modus"] = {
441437,
},
["Spelunke der Maschinenflüsterer"] = {
441438,
},
["Spawn Machine Speaker [DNT]"] = {
441440,
},
["Gaben des Lichts"] = {
441442,
},
["Leckere Muschel"] = {
441443,
},
["Sack voller Gewürze"] = {
441444,
},
["Phase Transition P1 -> P2"] = {
441445,
1230231,
1253952,
},
["Gesegneter Waffengriff"] = {
441460,
443743,
447005,
},
["Zuckende Rüstungsbänder"] = {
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
["Wildgenese"] = {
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
["Die Geschichte ist aus!"] = {
441494,
446746,
},
["Eingesaugt"] = {
441495,
441500,
441516,
441603,
},
["Sporentherapie"] = {
441503,
},
["<DNT> Start Private Conversation"] = {
441509,
},
["Besteck"] = {
441521,
},
["Besteck beschwören"] = {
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
["Xalans Wille"] = {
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
["Ensemble: Loyalität der Dunkelspeere"] = {
441539,
},
["Vision des Erzmagiers"] = {
441541,
},
["Abfluss freimachen"] = {
441542,
441550,
},
["Ketten entfernen"] = {
441544,
},
["Netzziehen"] = {
441546,
441547,
441548,
450900,
450901,
},
["Abflussziehen abgeschlossen"] = {
441549,
},
["Drain Area Trigger [DNT]"] = {
441552,
},
["Reaktionstrauma"] = {
441554,
441692,
461638,
464628,
},
["Tangboss beschwören"] = {
441555,
},
["Reaktionsdampf"] = {
441556,
441703,
451275,
451315,
},
["Rémy-Steuerung"] = {
441563,
},
["Chiffren überladen"] = {
441573,
},
["Surekischer Schlag"] = {
441579,
441611,
441621,
},
["Luftbetriebener Sauger"] = {
441580,
},
["11.0 Z2 - Max Level - CH3 - Q3 - ZetZets Schleimlöser"] = {
441586,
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
["Skorpidenschwanz"] = {
441604,
441607,
},
["Blitzkuppel"] = {
441608,
},
["Aura der Alten Götter entfernen"] = {
441610,
},
["Widerwärtige Entladung"] = {
441612,
450394,
450395,
450522,
465175,
},
["Netzvortex"] = {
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
["Dagran-Holo - Die Hauptader: Quest angenommen"] = {
441632,
},
["[DNT]Ping Wife to Eat Husband"] = {
441637,
},
["Rauchwand"] = {
441640,
445872,
},
["Unvergessene Flusspfote"] = {
441643,
449777,
},
["Unnatürlicher Blutdurst"] = {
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
["Start der Geschichte"] = {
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
["Üble Dämpfe"] = {
441653,
},
["Shadowvein Mine Final Lever Activation Credit [DNT]"] = {
441655,
},
["Verzögerte eigene Bildwackeleffekte"] = {
441658,
},
["Magni?"] = {
441660,
},
["Pheromongranate"] = {
441663,
},
["Eingewebte Kerze"] = {
441664,
},
["Faeny das Fass"] = {
441665,
},
["Quelle der Stärke"] = {
441675,
},
["Elekksprungplattform"] = {
441677,
},
["Wildtiergestaltmeisterschaft"] = {
441678,
441685,
441686,
441688,
},
["PH.Die Alten Götter hassen Euch"] = {
441687,
},
["Ermächtigter Gestaltwandel"] = {
441689,
},
["Wildkraftwoge"] = {
441691,
441704,
442562,
},
["Unterdrückende Leere"] = {
441693,
441699,
441706,
442192,
1226952,
},
["Motherlode Complete - Ping ZZ"] = {
441694,
},
["Bärenpotenzial"] = {
441695,
441698,
},
["Dagran-Holo - Die Hauptader: Quest abgeschlossen"] = {
441697,
},
["Katzenpotenzial"] = {
441701,
441702,
},
["Macht des Schwarzen Drachenschwarms"] = {
441705,
},
["Seltsame Bilder"] = {
441707,
441710,
},
["Magni abbrechen"] = {
441708,
},
["Kontrollieren beenden"] = {
441709,
},
["Beschworenes Expeditionsmitglied"] = {
441713,
},
["Schnelligkeit des Siegers"] = {
441714,
},
["Eingesponnenes Fallen"] = {
441715,
},
["[DNT] Q6 Client Scene"] = {
441718,
},
["Angriff auf die Angelockten"] = {
441720,
},
["[DNT] Shraubendre Supercharge"] = {
441723,
},
["Netzleine"] = {
441724,
},
["[DNT] Robot Attack Complete"] = {
441729,
},
["Verdunkelter Bolzen"] = {
441730,
},
["[DNT] 11.0 Z1 - Max Level - 15 - Teleport to Start"] = {
441734,
},
["Schnellabbaudynamit"] = {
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
["Stillsteinfroschfalle"] = {
441756,
441761,
},
["[DNT] Pass Damage"] = {
441758,
470510,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - Defunct Golem Interact"] = {
441768,
},
["Wartungsstrahl"] = {
441770,
441864,
442748,
},
["Fallenschnappen"] = {
441771,
},
["Entropischer Beschuss"] = {
441775,
460599,
460600,
},
["[DNT] \"Go Loud\" Explosion Timeline Scene"] = {
441778,
},
["Stränge der Realität"] = {
441780,
441782,
445510,
},
["Eskalierende Klinge"] = {
441786,
},
["Eingegrabener Ansturm"] = {
441790,
442084,
451328,
},
["Grabungseruption"] = {
441791,
460360,
},
["Bernpterrordax"] = {
441794,
},
["Pheromonschleier"] = {
441795,
442178,
442185,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - G1 - Final Wave Ready"] = {
441797,
},
["Schattensprengstoff"] = {
441803,
},
["Schattenrelikt"] = {
441805,
},
["Schutzhelm"] = {
441807,
},
["Grausame Wunde"] = {
441809,
441812,
451177,
},
["Unfälle mit Spitzhacken"] = {
441813,
},
["Gnadenlose Aggressivität"] = {
441814,
441817,
},
["Lichtlanze"] = {
441815,
441816,
441818,
},
["Schattenumfriedung"] = {
441820,
},
["Play Conversation [DNT]"] = {
441826,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - G2 - Final Wave Ready"] = {
441828,
},
["Wunden verschlimmern"] = {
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
["Klauenrandale"] = {
441835,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - G3 - Final Wave Ready"] = {
441836,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - G4 - Final Wave Ready"] = {
441837,
},
["Farbenfroher Strandstuhl"] = {
441839,
},
["Bestienstärke"] = {
441841,
},
["Durchhaltevermögen des Rudels"] = {
441844,
},
["Auf das Herz zielen"] = {
441845,
458724,
},
["Die Mächtigen stürzen"] = {
441846,
},
["[DNT] Finich combat section 1"] = {
441858,
},
["Königliche Fesseln"] = {
441859,
441860,
441865,
441867,
441870,
441877,
441881,
441882,
},
["ZZ für Batterie anpingen"] = {
441863,
},
["[DNT] Finish combat either section"] = {
441866,
442121,
442148,
447525,
},
["Auge der Erweckung"] = {
441871,
},
["Königlicher Kokon"] = {
441872,
},
["Marionette"] = {
441879,
},
["Carrying Y'tekhi[DNT]"] = {
441886,
},
["Fire - cosmetic [DNT]"] = {
441888,
},
["Batterie zur Detonation anpingen"] = {
441889,
},
["Batterieexplosion"] = {
441890,
},
["Tief hängende nerubische Netzmine"] = {
441892,
},
["Dahinsiechen"] = {
441894,
},
["[DNT] Whiskerlash Skull Hat"] = {
441898,
},
["Glutbräubombe"] = {
441906,
441925,
442053,
},
["Von Stein zerquetscht"] = {
441926,
},
["Kostenloses Essen"] = {
441950,
},
["Unsichtbare Verkleidung"] = {
441952,
},
["Schmetterlinge fangen"] = {
441953,
},
["Tanzende Schmetterlinge"] = {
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
["Packende Seide"] = {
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
["Funkenkäferglas"] = {
441962,
442094,
442099,
442101,
442106,
},
["Uralte Techniken"] = {
441965,
},
["Uralte Wildheit"] = {
441967,
},
["Uralte Schnelligkeit"] = {
441968,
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
["Uralter Hunger"] = {
441977,
1233463,
1233464,
1233466,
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
["Uralte Manöver"] = {
441981,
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
["Ensemble: Maske von Lukou"] = {
441987,
},
["Ensemble: Maske von Kevo ya Siti"] = {
441988,
},
["[DNT] Drain Cosmetic Phase"] = {
441989,
},
["Ein Licht in der Dunkelheit"] = {
441991,
},
["Laborzugang"] = {
441992,
},
["Maintain Pheromone Aura [DNT]"] = {
441993,
},
["Unterstützung: Stahlfallen"] = {
441995,
},
["Unterstützung: Windhose"] = {
441996,
},
["[DNT] Combat Section 2!"] = {
442000,
},
["[DNT] Finish combat section 2"] = {
442035,
},
["Illusion erkennen"] = {
442036,
},
["Gewebter Kokon"] = {
442039,
442040,
442303,
442305,
442323,
},
["Instabile Substanz: Schlummer"] = {
442044,
},
["Illusionen zermalmen"] = {
442046,
444095,
},
["[DNT] Splash Visual"] = {
442051,
},
["Spaltendes Eisenschlitzen"] = {
442052,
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
["Bestellung fertig"] = {
442079,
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
["Erzbrocken erschaffen"] = {
442086,
442087,
442088,
442089,
442090,
442091,
},
["Erbeuteter Splitter"] = {
442093,
},
["Lebensessenz entfesseln"] = {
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
["Schattentötung"] = {
442114,
442115,
},
["Zu hoch graben"] = {
442118,
442165,
},
["[DNT] Awakening The Machine End/Teleport/Failstate"] = {
442120,
},
["Bericht erstatten"] = {
442123,
},
["First Ascended Name Override [DNT]"] = {
442127,
},
["Instabile Substanz: Welken"] = {
442128,
},
["Instabile Substanz: Hinrichten"] = {
442129,
},
["Instabile Substanz: Verjüngen"] = {
442130,
},
["Instabile Substanz: Leiden"] = {
442131,
},
["Instabile Substanz: Unbezähmbar"] = {
442132,
},
["Instabile Substanz: Unersättlich"] = {
442133,
442202,
},
["Leuchtender Splitter"] = {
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
["Blitzsalve"] = {
442142,
442922,
442943,
450925,
451129,
458958,
458959,
},
["[RP]Leerenball"] = {
442143,
442151,
},
["Mykotische Infektion"] = {
442146,
},
["<DNT> Send Event"] = {
442152,
},
["<DNT> Placeholder text"] = {
442160,
},
["Sanftes Licht"] = {
442167,
},
["Dunkle Verschleierung"] = {
442169,
},
["Inaktiven Irdenen ehren"] = {
442170,
},
["Elementarextraktion"] = {
442171,
},
["Lichtblindheit"] = {
442172,
442173,
},
["Sandextraktion"] = {
442174,
442181,
},
["Tangextraktion"] = {
442175,
},
["Wasserextraktion"] = {
442176,
},
["Exorzieren"] = {
442179,
},
["Meeresextraktion"] = {
442182,
},
["Aquatische Extraktion"] = {
442183,
},
["Bedrohung der Himmel"] = {
442187,
},
["[DNT]Cancel Husband Nerubian Summon"] = {
442195,
},
["Die Luft ist rein!"] = {
442196,
},
["Helfender Klaskin"] = {
442198,
},
["Channel: Dark Water Magic to Target and cosmetic stun"] = {
442199,
},
["Summon Webslinger [DNT]"] = {
442200,
461340,
},
["Spritze des Besudlers"] = {
442205,
},
["Reaktive Spinnweben"] = {
442208,
442228,
442229,
442230,
442231,
442232,
442234,
},
["Heben!"] = {
442209,
},
["Seidenfesseln"] = {
442210,
},
["[DNT] Player Mounts Shraubendre - 12"] = {
442220,
},
["Verzweifelte Zurechtweisung"] = {
442237,
},
["Drakonisches Banner der Aspekte"] = {
442240,
},
["Small Distraction - Credit"] = {
442245,
},
["Netzmagier rufen"] = {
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
["Parasiten erschaffen"] = {
442261,
},
["Energie auf 100"] = {
442262,
1311506,
},
["Mutation: Beschleunigung"] = {
442263,
458207,
},
["Despawn Me (DNT)"] = {
442265,
},
["Minenpilzausbruch"] = {
442266,
442273,
442279,
},
["Kampfrausch des Besudlers"] = {
442267,
},
["Besudelnder Schlag"] = {
442280,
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
["Verderbter Überzug"] = {
442285,
},
["[DNT]Coast is Clear Kill Credit"] = {
442286,
},
["Aufgestiegener Hagel"] = {
442287,
},
["Waffe wegstecken testen"] = {
442288,
},
["Blutiges Ende"] = {
442289,
},
["Kunst der Gleve"] = {
442290,
444661,
444810,
},
["Gleve des Reißers"] = {
442294,
444686,
444764,
1283344,
},
["[DNT]Returned Husband Kill Credit Spell"] = {
442298,
},
["Verzweifelt"] = {
442300,
449125,
449204,
},
["[DNT] Cosmetic Spell"] = {
442302,
},
["Einspinnen"] = {
442304,
442309,
},
["Ort auskundschaften"] = {
442307,
442311,
442313,
},
["Umbralbasar auskundschaften"] = {
442308,
442310,
},
["Zuckende Schlucht auskundschaften"] = {
442312,
},
["[DNT] Haimaz Flower Hat"] = {
442314,
},
["Beschworene Flüsse"] = {
442315,
455493,
1282440,
},
["[DNT] 11.0 Z1 - Max Level - Stormriders Assessed"] = {
442317,
},
["Nur eine Geschichte"] = {
442318,
442322,
},
["[DNT] Healer Threat Reduction"] = {
442320,
},
["[DNT] Trigger Shraubendre"] = {
442325,
},
["Unvergessenes Konstrukt"] = {
442327,
},
["Bismut aufbereiten |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
442328,
},
["Bismut aufbereiten |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
442329,
},
["Aqirit aufbereiten |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
442330,
},
["Aqirit aufbereiten |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
442331,
},
["Eisenklauenerz aufbereiten |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
442332,
},
["Eisenklauenerz aufbereiten |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
442333,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Pipe 1 Egress - Teleport Version [DNT]"] = {
442335,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Pipe 2 Egress - Teleport Version [DNT]"] = {
442336,
},
["Unvergessene Brut"] = {
442337,
},
["Start: Dracheninseln"] = {
442340,
},
["[DNT]Ping Guardian Klaskin to Despawn"] = {
442341,
},
["Start: Zaralekhöhle und Zeitrisse"] = {
442342,
},
["Start: Smaragdgrüner Traum"] = {
442343,
},
["[DNT]Ping Snack Klaskin to Teleport"] = {
442344,
},
["[DNT] Hearing Whispers"] = {
442346,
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
["Steingewölbemechanzug"] = {
442358,
},
["[DNT]Aura for Player to see Snack Husband"] = {
442359,
},
["[DNT]Cancel Snack Husband Aura"] = {
442360,
},
["Zufälliger Ausgang in der Nähe"] = {
442361,
},
["[DNT] Despawn Personal Clones"] = {
442365,
471708,
1265503,
1265946,
1278015,
},
["Wasser!"] = {
442366,
},
["Elmo Saatherz beschwören"] = {
442368,
442370,
},
["Blitzbollwerk"] = {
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
["Sternglimmerwurf"] = {
442388,
},
["Sternglimmer"] = {
442389,
},
["<DNT> Delay Test"] = {
442394,
},
["Burrow Effect [DNT]"] = {
442398,
},
["Drakonischer Foliant der Erweckung"] = {
442401,
},
["Geschenk des Herolds"] = {
442408,
},
["Unterstützung: Blitzbollwerk"] = {
442413,
},
["Strolcher!"] = {
442414,
442415,
},
["Eisengewebte Lanze"] = {
442418,
},
["Düsterhund"] = {
442419,
},
["[DNT] Player Tracker - Teammate In Storm"] = {
442420,
},
["Beruhigt Euch!"] = {
442427,
},
["Lauffeuerdocht"] = {
442429,
442801,
},
["Schwarzblut einnehmen"] = {
442430,
442432,
442437,
446848,
449128,
450545,
453953,
466895,
},
["Kauernd"] = {
442431,
453858,
},
["Winterhauchknallbonbon"] = {
442433,
},
["Sturmarchon"] = {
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
["Glevenhagel"] = {
442435,
},
["Kiste des Ver-tretbaren"] = {
442444,
},
["Tiefengefährte"] = {
442446,
},
["KC: Helped Small [DNT]"] = {
442447,
},
["Grimmwebenkäfig"] = {
442453,
442455,
442457,
442493,
},
["Steinhorn der Silbernen Hand"] = {
442454,
},
["[DNT] Lightning Absorb"] = {
442458,
},
["Schwarzblutmacht"] = {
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
["KC: Helped Large [DNT]"] = {
442481,
},
["Schutzfäden"] = {
442489,
},
["Aufstemmen"] = {
442490,
},
["Einschneidende Klinge"] = {
442492,
},
["[DNT]Trash RP Fear"] = {
442496,
},
["Erbitterter Angriff"] = {
442497,
},
["Finsteres Verderben"] = {
442498,
},
["Cruel [DNT]"] = {
442499,
442500,
},
["Gewobener Eisenschlag"] = {
442501,
442510,
},
["Hunger der Kriegsgleve"] = {
442502,
442503,
442507,
463765,
},
["Moosigen Irdenen säubern"] = {
442513,
},
["Schroffheit"] = {
442517,
453038,
},
["[DNT]Control Hulk"] = {
442520,
},
["Feierstunde"] = {
442525,
442542,
442545,
},
["Glimmernde Beleuchtung"] = {
442529,
},
["Grimmwebenschlag"] = {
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
["Verderbte Schatten"] = {
442553,
},
["Glimmerflimmern"] = {
442564,
},
["Düsternischitin"] = {
442566,
},
["Sturmgeladenes Leder"] = {
442567,
},
["Convo Launcher - Midpoint [DNT]"] = {
442568,
},
["Sonnenloser Panzer"] = {
442569,
},
["Maintain Summon - Batzvara [DNT]"] = {
442570,
442571,
},
["Donnernde Haut"] = {
442572,
},
["[DNT] Time Boss Non Interactable"] = {
442576,
},
["Totstellen (Sitzen + Waffe gezogen)"] = {
442588,
},
["Bienenwachs"] = {
442589,
},
["Storm Energy [DNT]"] = {
442590,
442591,
},
["Grimmwebenzerstörung"] = {
442596,
},
["Herrschendes Siegel"] = {
442602,
},
["Teleport and sound Only [DNT]"] = {
442610,
},
["Sinne wecken"] = {
442614,
},
["Pheromone aufdecken"] = {
442618,
},
["Mal des Reißers"] = {
442624,
442679,
},
["Erfahrener Schärfer"] = {
442626,
1226060,
},
["Meisterschärfer"] = {
442630,
1226061,
},
["Sprühender Blutsturz"] = {
442631,
442635,
442656,
442987,
445936,
454848,
464223,
},
["Erfahrener Schnitzer"] = {
442637,
},
["Schnitzexperte"] = {
442639,
},
["Meisterschnitzer"] = {
442640,
},
["Schwarmüberraschung"] = {
442641,
442995,
},
["Was ist das denn?"] = {
442642,
442653,
},
["Köder für Spiegelregenbogenfische"] = {
442644,
451523,
},
["Köder für stille Flussbarsche"] = {
442645,
451525,
},
["Köder für dornische Hechte"] = {
442646,
451526,
},
["Köder für Arathorhammerfische"] = {
442647,
451527,
},
["Köder für tosende Anglersucher"] = {
442648,
451528,
},
["Infusion: Kristall"] = {
442649,
},
["Infusion: Sporen"] = {
442650,
},
["Infusion: Zuckend"] = {
442651,
},
["Wildtierlockduft"] = {
442654,
442807,
},
["Überragender Wildtierköder"] = {
442655,
460482,
},
["Delve Key Pickup Credit"] = {
442658,
},
["Heilendes Netz"] = {
442661,
442662,
},
["Warteschlange für Die Mauer muss weg!"] = {
442667,
442668,
},
["Warteschlange für Sturmgepeitschter Hafen"] = {
442669,
},
["Warteschlange für Angriff auf Shaol'mara"] = {
442670,
},
["Warteschlange für Angriff auf Zeb'tula"] = {
442671,
},
["Warteschlange für In die Lüfte!"] = {
442672,
442673,
},
["Warteschlange für Der Sturz von Shan'Bu"] = {
442674,
442675,
},
["Warteschlange für Schatzkammer des Donnerkönigs"] = {
442676,
},
["Mole Target [DNT]"] = {
442677,
},
["Marker Guide [DNT]"] = {
442681,
},
["Kristalline Infusion"] = {
442682,
},
["Aldrachitaktiken"] = {
442683,
},
["Zuckende Infusion"] = {
442684,
},
["Sporenverschmolzen"] = {
442685,
},
["Nervenkitzel des Kampfes"] = {
442686,
442688,
442695,
1227062,
},
["Xuens Führung"] = {
442687,
},
["Alleria Timeline [DNT]"] = {
442692,
},
["Kolossale Spinne schlüpft"] = {
442696,
442697,
},
["AlleriaRemovedVoidBubble [ DNT]"] = {
442698,
443187,
},
["Saftige Larve"] = {
442700,
},
["Rachsüchtiger Feuergeist"] = {
442701,
443099,
443100,
443102,
},
["AlleriaLeere"] = {
442707,
},
["Keine Besucher!"] = {
442709,
},
["11.0 Z2 - Max Level - Ch 3 - Q11 - No Visitors Kick Back"] = {
442712,
},
["Q06 Cancel [DNT]"] = {
442713,
},
["Armee für sich"] = {
442714,
},
["Warteschlange für Die Geheimzutat"] = {
442716,
},
["Warteschlange für Nudelzeit"] = {
442717,
},
["Wut der Aldrachi"] = {
442718,
444806,
},
["Gleichgewicht wiederherstellen"] = {
442719,
},
["Gieriger Wurm schlüpft"] = {
442721,
442722,
},
["Schmelzofenexplosion"] = {
442725,
469815,
},
["Blutparasiten schlüpfen"] = {
442727,
442732,
442733,
442734,
442737,
463634,
},
["Blutparasiten"] = {
442728,
},
["[DNT] Cosmetic Dust Visual Attack No Target"] = {
442729,
},
["Unverderblicher Geist"] = {
442736,
442788,
},
["Wildling-Eierkorb"] = {
442741,
},
["Tempelausbildung"] = {
442743,
},
["Mächtiger Happen!"] = {
442746,
442751,
},
["Niuzaos Schutz"] = {
442747,
442749,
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
["11.0 Z2 - Ch 3 - Q11 - Boss - 2. Hold"] = {
442791,
},
["Hochverehrtes Emblem der Irdenen"] = {
442792,
443238,
},
["Blutiger Überschuss"] = {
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
["11.0 Z2 - Ch 3 - Q11 - Boss - 1. Hold"] = {
442805,
},
["Verwundete Beute"] = {
442806,
442808,
474339,
},
["Offensiv: Sturmarchon"] = {
442809,
},
["[DNT] War Golems Awaken [WGA]"] = {
442815,
},
["Himmlische Dynastie"] = {
442818,
442850,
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
["[DNT] Ping Beast Captive"] = {
442899,
},
["Keep Ending Scene Active [DNT]"] = {
442907,
},
["Schnelle Offensive"] = {
442914,
442917,
},
["[DNT] The Water Flows"] = {
442920,
},
["Teleport: Priorat der Heiligen Flamme"] = {
442923,
},
["Teleport: Das Steingewölbe"] = {
442926,
},
["Teleport: Stadt der Fäden"] = {
442927,
},
["Teleport: Ara-Kara, Stadt der Echos"] = {
442929,
},
["Teleport: Dunkelflammenspalt"] = {
442930,
},
["Teleport: Die Morgenbringer"] = {
442931,
},
["Teleport: Metbrauerei Glutbräu"] = {
442932,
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
["11.0 Z2 - Max Level - Climax - PERSONAL - War Golem Awaken"] = {
442937,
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
["Patrouillenfackel"] = {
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
["[DNT] Bronze Channeling"] = {
442979,
},
["Unterweisung der Weberin"] = {
442981,
},
["Phalanx des Generals"] = {
442982,
442999,
443026,
},
["Grips des Wesirs"] = {
442983,
},
["[DNT] Test Sound Honey Bolt"] = {
442985,
442991,
442993,
},
["Magischer Mulch"] = {
442988,
443019,
1221179,
1223396,
},
["Verzauberter Mulch"] = {
442989,
443023,
1221180,
1223395,
},
["Machterfüllter Mulch"] = {
442990,
443024,
1221181,
1223394,
},
["Entfesselter Schwarm"] = {
442994,
443063,
443064,
},
["Erinnerung wachrufen"] = {
442997,
},
["Grimmwebenausbruch"] = {
442998,
450675,
},
["Toxischer Netzblitz"] = {
443001,
456868,
},
["Faerin Combat Name Override [DNT]"] = {
443008,
},
["Faerin Override Force Reaction (DNT)"] = {
443009,
},
["Chronostabilisieren"] = {
443010,
443096,
1241269,
},
["Faden"] = {
443011,
},
["Zusammen bis in alle Zeitlosigkeit"] = {
443013,
443025,
},
["Brennende Funguskapsel"] = {
443018,
},
["Eisengewebter Tornado"] = {
443027,
443036,
},
["Erhabene Leitung"] = {
443028,
443038,
443039,
448380,
1248989,
1248992,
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
["Überladungsexperte"] = {
443047,
449025,
1223016,
1225600,
},
["Strolcher"] = {
443051,
},
["Warpschmettern"] = {
443052,
},
["Räuberschmettern"] = {
443054,
443057,
},
["[DNT] Invisible"] = {
443055,
1266671,
1290623,
1314304,
},
["Jade-Refugium"] = {
443059,
448508,
},
["Stab einsammeln"] = {
443062,
},
["Helfer wegtreten"] = {
443067,
},
["Quell der Flamme"] = {
443069,
443075,
443080,
},
["Mut des Weißen Tigers"] = {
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
["Muschel"] = {
443097,
},
["[DNT] Ausgazur - Wax Gossip - START PING"] = {
443098,
},
["Goldenes Ei schleppen"] = {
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
["Strahlenverzerrtes Myzel"] = {
443109,
},
["Widderansturm"] = {
443114,
443185,
},
["Ram Charge"] = {
443115,
},
["Elchansturm"] = {
443116,
443146,
},
["Moose Charge"] = {
443117,
},
["[DNT] Winter Veil Cracker - Push Loot"] = {
443121,
},
["Abyssische Maßlosigkeit"] = {
443124,
446067,
455162,
},
["Mandat der verrückten Königin"] = {
443128,
},
["\"Besiegt\" das Requisit."] = {
443129,
},
["Keine Schlüsselflamme"] = {
443131,
},
["[DNT] See Bonus Objective"] = {
443132,
},
["Automatikschusswaffe"] = {
443133,
},
["Autorakete"] = {
443134,
443135,
},
["[RP]Bosserschaffung"] = {
443136,
443257,
443261,
443262,
443266,
},
["Einhüllender Impuls"] = {
443138,
443151,
443156,
443172,
},
["Miese Helfer beschwören"] = {
443139,
443140,
443141,
},
["Yeti beschwören"] = {
443142,
},
["Winzigen Schneemann beschwören"] = {
443144,
443145,
},
["Babygriesgram beschwören"] = {
443148,
443149,
},
["[DNT] Remove Threat"] = {
443152,
},
["Miesen Helfer freischalten"] = {
443153,
},
["[DNT] Player Appearance Aura - Force Worgen Form"] = {
443155,
},
["[DNT] World State Script - Public Event - Skardyn Swarm Kill Increment"] = {
443160,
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
["Gestalt bannen"] = {
443166,
},
["Faden loslassen"] = {
443167,
},
["Dunkles Verschlingen"] = {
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
["Entweihende Klingen"] = {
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
["Pheromone aufgedeckt"] = {
443190,
444905,
},
["Anub'zekt Insect RP [DNT]"] = {
443191,
},
["Blutroter Regen"] = {
443203,
443305,
459953,
459955,
459956,
459969,
},
["Ausrüstung anpassen"] = {
443219,
},
["Ein Hoch auf die Flamme!"] = {
443231,
},
["Gallertartige Salbe"] = {
443241,
443269,
443310,
},
["Brodelndes Elixier"] = {
443242,
443268,
443271,
},
["Übelriechender Trank"] = {
443243,
443270,
},
["Verwundbare Membran"] = {
443245,
443258,
443298,
443304,
446003,
446016,
},
["Entehrte Stöße"] = {
443246,
443247,
},
["Prepare and Port"] = {
443249,
443251,
},
["Vorbereiten und teleportieren"] = {
443250,
443252,
445903,
454035,
454036,
454038,
454039,
454520,
},
["Flug des Roten Kranichs"] = {
443255,
443263,
443272,
443611,
443614,
457459,
},
["Geschenk des Titanen"] = {
443264,
},
["[DND] Neutral Firework"] = {
443267,
},
["Abgerutscht"] = {
443277,
443306,
452994,
},
["Strolcher beschwören"] = {
443280,
443281,
},
["[DNT] Ping POI blob bunny"] = {
443283,
1224483,
},
["Schattenpfeile"] = {
443284,
443285,
443286,
443288,
},
["Umbralschmettern"] = {
443292,
},
["Herz der Jadeschlange"] = {
443294,
443421,
443424,
443506,
443616,
456368,
1238904,
},
["Skardyn Jump [DNT]"] = {
443313,
454664,
},
["Gefahr für Kletterer"] = {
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
["Luftschiffmunition"] = {
443326,
},
["Munition werfen"] = {
443327,
},
["[DNT] Cancel Sleep"] = {
443332,
},
["Teleport Outside (DNT)"] = {
443335,
},
["Energiegeladene Sturmkrähenfeder"] = {
443337,
448892,
460469,
},
["[DNT]Trash RP Sleep"] = {
443339,
},
["Skardynschwarm - Landung des Sprungangriffs"] = {
443341,
},
["Windelementarkostüm"] = {
443343,
},
["Map Icon Debug"] = {
443349,
},
["Nebelsammler platzieren"] = {
443370,
},
["[RP]Müll-RP-Betäuben"] = {
443372,
},
["Faerin Vertex Alpha 0 [DNT]"] = {
443373,
},
["Transmogrifikation erlernen: Wappenrock des Plünderfürsten"] = {
443375,
},
["Transmogrifikation erlernen: Augenklappe des Plünderfürsten"] = {
443376,
},
["[DNT]Trash RP Cocoon"] = {
443377,
},
["Siegel der algarischen Einigkeit"] = {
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
["Entropischer Skardynkern"] = {
443380,
449259,
449267,
},
["Glutbräukrug"] = {
443381,
446648,
446866,
450493,
450502,
450610,
},
["Schicksalsgewobene Nadel"] = {
443384,
},
["Düsternisspritzer"] = {
443386,
443390,
443391,
443396,
},
["Gefräßiger Honigbrummer"] = {
443387,
448903,
448904,
448909,
450038,
456830,
469579,
},
["Locus der Macht"] = {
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
["Synergetischer Gebräuterialisator"] = {
443393,
449376,
449381,
449490,
},
["Septische Galle"] = {
443398,
443402,
443777,
},
["RTC für dunklen Turm"] = {
443400,
443406,
471096,
},
["Skarmoraksplitter"] = {
443407,
443409,
449799,
},
["Zahnradbumerangwerfer"] = {
443411,
449842,
},
["Symphonie des Schrottsängers"] = {
443414,
450002,
},
["Zuwachs des Obersten Sprechers"] = {
443415,
450921,
450922,
451247,
462035,
},
["Elementarnachhall"] = {
443418,
},
["Webspule tragen"] = {
443419,
},
["Uralte Gemeinschaft"] = {
443423,
},
["Schwung des Geistwandlers"] = {
443425,
},
["Seidenbindung"] = {
443430,
443431,
443432,
},
["Gedankenverdreher"] = {
443433,
443434,
443435,
},
["Energetisierende Schläge"] = {
443439,
443440,
},
["Irdene Kommunion"] = {
443441,
},
["Routinekommunikation"] = {
443445,
},
["Letzter Ruf"] = {
443446,
},
["Mahlstrom-Überlegenheit"] = {
443447,
},
["Urzeitliche Kapazität"] = {
443448,
},
["Geballte Weisheit"] = {
443449,
},
["Opfergabe aus dem Jenseits"] = {
443451,
},
["Schnelligkeit der Ahnen"] = {
443454,
448861,
448866,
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
["Kopterhervorhebung"] = {
443466,
},
["[DNT] Oil well go dark"] = {
443470,
},
["flag quest test"] = {
443474,
},
["[DNT] Korgran CDI change"] = {
443476,
},
["Permanentes Totstellen (Blutlache + Pfeile)"] = {
443479,
},
["Langsamer Selbstmord"] = {
443480,
443481,
},
["Gebet der geläuterten Gewalt"] = {
443483,
},
["[DNT] Summon - South"] = {
443484,
},
["[DNT] Maintain Summons - South"] = {
443485,
},
["Kreislauf des Todes"] = {
443488,
1290864,
},
["[DNT] Safety Teleport"] = {
443489,
},
["[DNT] Q01 - Accept Cover Spell"] = {
443490,
},
["Kristalline Eruption"] = {
443494,
},
["[DNT] Giant Robot Calls Sundraskeld"] = {
443496,
},
["Schlüsselsteinkarte festlegen: Grim Batol"] = {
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
["Tosendes Wasser"] = {
443508,
},
["Flammenfluss 7000"] = {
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
["Pfeife des Kerzenleiters"] = {
443525,
450416,
450458,
450459,
450460,
},
["Verziertes Lohenzarwachs"] = {
443527,
},
["Stichel des Kerzenkönigs"] = {
443529,
451808,
451856,
462044,
},
["Fragment der Dunkelheit"] = {
443530,
451602,
},
["Anstachelndes Licht"] = {
443531,
},
["Foliant der Hingabe des Lichts"] = {
443533,
443535,
450674,
},
["Explodierender Lichtsplitter"] = {
443536,
450916,
450930,
},
["Leerenpaktstein"] = {
443537,
450962,
},
["Ermächtigender Kristall von Anub'ikkaj"] = {
443538,
},
["Mereldars Tribut"] = {
443539,
450551,
450561,
450641,
},
["Kokonbrut von Ara-Kara"] = {
443541,
},
["[DNT] Summon - East"] = {
443542,
},
["[DNT] Maintain Summons - East"] = {
443543,
},
["Aggressionsablenkungsmodul"] = {
443544,
},
["Endlose Schwarmdrüse"] = {
443545,
},
["[DNT] Summon - North"] = {
443547,
},
["[DNT] Maintain Summons - North"] = {
443548,
},
["Edikt des Ernters"] = {
443549,
451055,
451991,
},
["Erdrückende Ansprache"] = {
443552,
451015,
},
["Elchansturmrückstoß"] = {
443553,
},
["Doppelfangbesteck"] = {
443556,
450044,
450157,
450204,
},
["Zähflüssiges Koaglam"] = {
443557,
},
["Geronnene Membran"] = {
443558,
},
["Rankendes Mixtorium"] = {
443559,
452368,
452371,
},
["Verdächtige Spritze tragen"] = {
443561,
},
["Nähschere tragen"] = {
443562,
},
["Rostmilben freisetzen"] = {
443563,
},
["Qualvoller Tod"] = {
443564,
},
["Chi-Jis Schnelligkeit"] = {
443566,
443569,
},
["Steingebundene Laterne"] = {
443570,
453265,
},
["Innerer Kompass"] = {
443571,
},
["Ochsenstil"] = {
443574,
455068,
455071,
},
["Schlangenstil"] = {
443576,
},
["Schicksalsweben"] = {
443578,
443579,
443580,
443581,
443582,
454360,
454363,
454398,
454399,
454400,
454401,
},
["Gift vergießen"] = {
443583,
},
["Schicksalhafter Schmerz"] = {
443585,
},
["Einigkeit im Inneren"] = {
443589,
443591,
443592,
},
["Wasserelementarkostüm"] = {
443597,
},
["Lähmtrunk werfen"] = {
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
["Grausiges Auswürgen"] = {
443612,
444363,
459801,
463968,
},
["Dornogal Portal Cosmetic [DNT]"] = {
443618,
},
["Kostüm: Militärlandser"] = {
443619,
461974,
},
["Kostüm: Zivilist aus Dornogal"] = {
443624,
461975,
},
["Yu'lons Wissen"] = {
443625,
},
["Heilender Einschlag"] = {
443628,
},
["Abgeschirmter Einschlag"] = {
443629,
},
["[DNT] Fog Collector Override Aura"] = {
443633,
},
["Vor Kurzem gegrüßt"] = {
443642,
},
["Titanenbeschuss"] = {
443644,
444899,
},
["Titanenbeschuss - Start"] = {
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
["Bezaubernder Kurier"] = {
443660,
},
["Nerubischer Eifer"] = {
443661,
},
["Befallener Düsterausbruch"] = {
443667,
443718,
},
["Prächtiger Sieg"] = {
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
["Drachenöde - Sseratus' Szenarioaura"] = {
443687,
},
["Heilige Kerze"] = {
443688,
},
["Toxischer Sieg"] = {
443689,
443711,
},
["Lederwams des Höhlenforschers"] = {
443695,
},
["Lederfußpolster des Höhlenforschers"] = {
443696,
},
["Erprobte Fäustlinge des Höhlenforschers"] = {
443697,
},
["Erprobter Hut des Höhlenforschers"] = {
443698,
},
["Erprobte Kniehosen des Höhlenforschers"] = {
443699,
},
["Erprobte Schulterstücke des Höhlenforschers"] = {
443700,
},
["Erprobte Schärpe des Höhlenforschers"] = {
443701,
},
["Lederbänder des Höhlenforschers"] = {
443702,
},
["Chitinhalsberge des Fährtenlesers"] = {
443703,
},
["Chitingaloschen des Fährtenlesers"] = {
443704,
},
["Gekräftigte Handschützer des Fährtenlesers"] = {
443705,
},
["Gekräftigte Kopfbedeckung des Fährtenlesers"] = {
443706,
},
["Gekräftigter Verbund des Fährtenlesers"] = {
443707,
},
["Gekräftigte Schulterschützer des Fährtenlesers"] = {
443708,
},
["Gekräftigter Gurt des Fährtenlesers"] = {
443709,
},
["Chitinmanschetten des Fährtenlesers"] = {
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
["Düsterjungtier"] = {
443720,
443723,
443726,
443728,
443733,
464936,
},
["Nebelbestiensucher"] = {
443721,
},
["Geheimer Schatz"] = {
443732,
},
["Vereinigende Glut"] = {
443735,
447303,
},
["Funke von Beledar"] = {
443736,
446224,
446234,
},
["Ritualflamme"] = {
443737,
1218411,
1218431,
},
["11.0 Trägt Kiste - Arathi"] = {
443738,
},
["Splitterzauberkunst"] = {
443739,
},
["Schutz von Sseratus"] = {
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
["Verfinsternde Dunkelheit"] = {
443760,
446743,
446753,
446836,
},
["Arkaner Splitter"] = {
443763,
},
["Umarmung der Glutbiene"] = {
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
["Kostüm: Zivilist aus Gundargaz"] = {
443769,
461972,
},
["Windwirker"] = {
443770,
443771,
443787,
},
["Zorn der Sturmkrähe"] = {
443773,
449440,
449441,
},
["Segen einsammeln"] = {
443791,
},
["Unvollendet"] = {
443792,
},
["Konsolenfehlfunktion"] = {
443799,
443800,
443802,
},
["[DNT] Summon Niffen"] = {
443805,
},
["Erinnerungsschock"] = {
443810,
443811,
445955,
445957,
},
["Freyas Nahrung"] = {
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
["Tanken"] = {
443823,
456429,
456430,
},
["Aphotische Zwiesprache"] = {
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
["Lodernde Stürme"] = {
443835,
},
["Verwüstungswoge"] = {
443839,
443840,
443841,
},
["Reuse [DNT] - DJT"] = {
443843,
},
["Luftreinigerverteiler"] = {
443844,
},
["Gleaming [DNT]"] = {
443845,
},
["Kürzlich genährt"] = {
443857,
},
["Dragonblight - Purge Corpses - Scenario Aura [DNT]"] = {
443859,
},
["Gereinigte Luft"] = {
443860,
443862,
1217812,
},
["Feuerpartikel tragen"] = {
443865,
},
["Treibstoff werfen"] = {
443867,
},
["Totem erschaffen"] = {
443874,
443875,
1217842,
1217860,
},
["Was hat mich getroffen?!"] = {
443876,
},
["[DNT] Remove Giant Auras"] = {
443883,
443884,
443885,
},
["Abyssalinfusion"] = {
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
["Metallsplitter"] = {
443913,
},
["Abyssalleitung"] = {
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
["Eisengewebte Garotte"] = {
443924,
443926,
},
["[DNT] Disable Player Auto Attack"] = {
443927,
},
["[DNT] Player Idle Anim Replacement"] = {
443928,
},
["Suchskarabäen"] = {
443929,
443943,
450364,
450365,
},
["[DNT] Deviate Fish Scenario Marker"] = {
443932,
},
["Ungebunden"] = {
443938,
1227956,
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
["Krähenfedergelenkbänder"] = {
443949,
},
["Klauen des grollenden Donners"] = {
443950,
},
["Verwitterte Sturmfrontweste"] = {
443951,
},
["Soul Burst [DNT]"] = {
443955,
},
["Gürtelschnalle der fleißigen Biene"] = {
443958,
},
["Verstärkte Borstenflieger"] = {
443960,
},
["Schwelende Pollenhalsberge"] = {
443961,
},
["Heilige Brigade"] = {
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
["Nebeldetektor"] = {
443970,
},
["Blutgefrierendes Toxin"] = {
443978,
443981,
445974,
},
["Mit Honig vollgefressen"] = {
443983,
},
["Arkane Umhüllung"] = {
443985,
},
["Summon: Disc [DNT]"] = {
443987,
},
["Hauchzartes Gespinst"] = {
443998,
444000,
444029,
444030,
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
["Champion des Reiters"] = {
444005,
},
["Teleport to Hillside [DNT]"] = {
444006,
},
["Teleport to HIllside (2s Delay) [DNT]"] = {
444007,
},
["Der Tod reit' schneller"] = {
444008,
444932,
444936,
445163,
448936,
455044,
},
["Todessprint"] = {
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
["Gelähmt"] = {
444018,
},
["Lähmungsheilserum verabreichen"] = {
444021,
451574,
},
["[DNT] 11.0 Z1 - WQ - Giant Robot Fight - Teleport to Start - South"] = {
444026,
},
["Wolkenernten"] = {
444027,
},
["[DNT] Cloud Farming Credit"] = {
444028,
},
["Tückische Flamme"] = {
444031,
},
["[DNT] Aggro Puppets"] = {
444032,
},
["Hunger von Weißsträhne"] = {
444033,
},
["Hungernder Durst"] = {
444037,
},
["Sofortige Apokalypse"] = {
444040,
444244,
},
["Mograines Macht"] = {
444047,
444505,
},
["Schutz der Windläuferin"] = {
444048,
444049,
452425,
452429,
},
["Nazgrims Feldzug"] = {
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
["Zum Abschied winken"] = {
444061,
444062,
},
["Despawn Shadeling [DNT]"] = {
444064,
},
["[DNT]Fireworks Celebration"] = {
444065,
},
["Vertrag des Leerenschnitters"] = {
444067,
448621,
448643,
},
["Armschienen der vordringenden Dunkelheit"] = {
444068,
},
["Zorn der Reiter"] = {
444069,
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
["Unterstützung der Reiter"] = {
444074,
},
["Panzerverstärkter Balg"] = {
444075,
},
["Kristallverschmolzener Balg"] = {
444076,
},
["Zuckender Balg"] = {
444077,
},
["Sporenbedeckter Balg"] = {
444078,
},
["Leyverschmolzener Balg"] = {
444079,
},
["[DNT] King Mosh Scenario Marker"] = {
444080,
},
["Pakt der Apokalypse"] = {
444083,
444726,
453773,
},
["[DNT] 11.0 Z1 - WQ - Giant Robot Fight - Teleport to Start - East"] = {
444084,
},
["Chitinrüstungsbänder"] = {
444086,
},
["Sturmberührter Waffenwickel"] = {
444087,
},
["Dragonblight - Rescue Tadpoles - Scenario Aura [DNT]"] = {
444092,
},
["[DNT] 11.0 Z1 - WQ - Giant Robot Fight - Teleport to Start - North"] = {
444093,
},
["Ätzender Hagel"] = {
444094,
456762,
456841,
456853,
},
["Trollbanns eisiger Zorn"] = {
444097,
444834,
},
["Schlundgebundene Bedrohung"] = {
444099,
},
["Funguseroberung"] = {
444100,
},
["Sturmgebundenes Aufwertungsset"] = {
444102,
},
["Aufwertungsset des Verteidigers"] = {
444103,
},
["Doppellagiges Aufwertungsset"] = {
444104,
},
["Kappe des Apothekers"] = {
444105,
},
["Hut des nerubischen Alchemisten"] = {
444106,
},
["Schürze des Stahlschmieds"] = {
444107,
},
["Schürze des irdenen Schmiedemeisters"] = {
444108,
},
["Handschuhe des Schrottschmieds"] = {
444110,
},
["Stulpen des aufgeladenen Schrottmeisters"] = {
444111,
},
["Gärtnerkorb"] = {
444112,
},
["Bündel des steingebundenen Kräuterkundlers"] = {
444113,
},
["Schürze des Juwelenschleifers"] = {
444114,
},
["Deckung des irdenen Juweliers"] = {
444115,
},
["Bedeckung des Balgformers"] = {
444116,
},
["Kittel des Arathilederverarbeiters"] = {
444117,
},
["Bündel des Balgsuchers"] = {
444118,
},
["Bündel des Tiefenfährtenlesers"] = {
444119,
},
["Hut des Balgsuchers"] = {
444120,
},
["Kappe des Tiefenfährtenlesers"] = {
444121,
},
["Donnernde Trommeln"] = {
444122,
444257,
},
["[DNT] Summon Guardian: Noli Marlen"] = {
444125,
444126,
},
["Unermüdliche Willenskraft"] = {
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
["Warpklinge der Leerenschnitterin"] = {
444135,
},
["[DNT] King Gordok Scenario Marker"] = {
444138,
},
["Rennzeiten: Dornogaldrift"] = {
444141,
},
["Rennzeiten: Sturmpostenstudie"] = {
444142,
},
["Rennzeiten: Beckenbypass"] = {
444143,
},
["Rennzeiten: Die Holtzwege"] = {
444144,
},
["Unkontrollierte Detonation"] = {
444145,
444173,
444175,
},
["Rennzeiten: Donnerkopfdreh"] = {
444146,
},
["Rennzeiten: Erzgrubenecken"] = {
444147,
},
["Rennzeiten: Erdwerkeweberei"] = {
444148,
},
["Rennzeiten: Schallende-Tiefen-Spektakel"] = {
444149,
},
["Rennzeiten: Zirpendes Zusammentreffen"] = {
444150,
},
["Rennzeiten: Kataraktflussfahrt"] = {
444151,
},
["Rennzeiten: Taellochtrick"] = {
444152,
},
["Rennzeiten: Chancenspitzenchance"] = {
444154,
},
["Rennzeiten: Dunelles gute Güte"] = {
444155,
},
["Rennzeiten: Tenirs Traversale"] = {
444156,
},
["Rennzeiten: Lichtschanzensturz"] = {
444157,
},
["Rennzeiten: Stillsteinslalom"] = {
444158,
},
["Rennzeiten: Mereldarmäander"] = {
444159,
},
["Rennzeiten: Velhans Vorstoß"] = {
444161,
},
["Rennzeiten: Stadt-der-Fäden-Sause"] = {
444162,
},
["Rennzeiten: Tiefenrausch des Wahnsinns"] = {
444163,
},
["Rennzeiten: Der Wind der Weberin"] = {
444164,
},
["Ky'vezas grausame Werkzeuge"] = {
444166,
},
["Rennzeiten: Rak-Ahat-Rausch"] = {
444167,
},
["Rennzeiten: Grubengerangel"] = {
444168,
},
["Rennzeiten: Belagerungsfestenbestrebung"] = {
444169,
},
["Gierige Hirschpanzerbrut"] = {
444170,
444179,
},
["Wandernde Flamme"] = {
444176,
},
["Mahlen von Khaz Algar"] = {
444181,
},
["Algarische Kräuterkundeabhandlung"] = {
444182,
},
["Algarische Bergbauabhandlung"] = {
444183,
},
["Algarische Schmiedekunstabhandlung"] = {
444184,
},
["Algarische Lederverarbeitungsabhandlung"] = {
444185,
},
["Algarische Schneidereiabhandlung"] = {
444186,
},
["Algarische Alchemieabhandlung"] = {
444187,
},
["Algarische Verzauberkunstabhandlung"] = {
444188,
},
["Algarische Juwelierskunstabhandlung"] = {
444189,
},
["Kodifiziertes Grünholz"] = {
444190,
},
["Unbändige Chiffre"] = {
444191,
},
["Dunkelmondsiegel: Aszendenz"] = {
444192,
},
["Dunkelmondsiegel: Glanz"] = {
444193,
},
["Dunkelmondsiegel: Symbiose"] = {
444194,
},
["Dunkelmondsiegel: Lebhaftigkeit"] = {
444195,
},
["Fackel des Inquisitors"] = {
444196,
},
["Fackel des Vagabunden"] = {
444197,
},
["Kompakte Krücke des Vagabunden"] = {
444198,
},
["Belebter Baton des Vagabunden"] = {
444199,
},
["Krücke des Inquisitors"] = {
444200,
},
["Baton des Inquisitors"] = {
444201,
},
["Vantusrune: Palast der Nerub'ar"] = {
444203,
457609,
458642,
458667,
458668,
458674,
458694,
},
["Leichter Federkiel des Schreibers"] = {
444204,
},
["Federkiel der Silberzunge"] = {
444205,
},
["Mischrute des hastigen Alchemisten"] = {
444206,
},
["Mischrute des geduldigen Alchemisten"] = {
444207,
},
["Verbranntes Nudelholz"] = {
444208,
},
["Beschriftetes Nudelholz"] = {
444209,
},
["Algarisches Schreiben der Aurora"] = {
444210,
},
["Algarisches Schreiben des Hitzeschocks"] = {
444211,
},
["Algarisches Schreiben des Feuersturms"] = {
444212,
},
["Algarisches Schreiben der Harmonischen"] = {
444213,
},
["Algarisches Schreiben der Unvergleichlichkeit"] = {
444214,
},
["Algarisches Schreiben der Schnellklinge"] = {
444215,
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
["Schattentinte"] = {
444221,
},
["Sonnige Tinte"] = {
444222,
},
["Algarische Ingenieurskunstabhandlung"] = {
444223,
},
["Umschreiben: Aszendenz"] = {
444224,
},
["Umschreiben: Lebhaftigkeit"] = {
444225,
},
["Umschreiben: Symbiose"] = {
444226,
},
["Umschreiben: Glanz"] = {
444227,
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
["Algarische Kürschnereiabhandlung"] = {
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
["Splitternde Kugeln"] = {
444256,
},
["Beißwerkzeug des besudelten Behemoths"] = {
444258,
},
["[DNT] Spider Eyes Scenario Marker"] = {
444262,
},
["Verdauungsgift"] = {
444264,
},
["Kompass der Familie Bronzebart"] = {
444265,
444266,
444312,
},
["[DNT] Desk Jump"] = {
444267,
444268,
},
["Azeroths Stimme"] = {
444270,
},
["Kriechendes Koagulum"] = {
444271,
444282,
},
["Ping: First fog trace hit [DNT]"] = {
444272,
},
["Lampenanzünderfeuerwaffe"] = {
444274,
444277,
},
["Grausame Spritze"] = {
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
["Botteleport"] = {
444283,
463322,
},
["Erinnerungen archivieren"] = {
444287,
},
["Netzpfeil"] = {
444288,
},
["Autorität des Schwarmfürsten"] = {
444292,
},
["PushActionset Spawn Kobold Scrounger [DNT]"] = {
444295,
},
["Offers Sargerite [DNT]"] = {
444299,
},
["Strangabstieg"] = {
444305,
},
["Gefrorene Phiole"] = {
444308,
},
["Pheromonphiole"] = {
444311,
},
["[DNT] Cancel Beckon Conversation + Despawn Clones + Send Event"] = {
444315,
},
["Demotiviert"] = {
444317,
},
["[DNT] Rummaging"] = {
444320,
},
["[DNT] Become Active"] = {
444321,
},
["Lebensglut"] = {
444322,
444323,
},
["Nerubisches Toxin"] = {
444330,
444331,
},
["[DNT] Cloud Farming Time"] = {
444334,
},
["[DNT] Check for Mount"] = {
444335,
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
["Treibstoffkristalle detonieren"] = {
444348,
},
["Zufallseffekt bei Tod"] = {
444350,
},
["Need Sparks of War [DNT]"] = {
444352,
1305834,
},
["Funke des Krieges"] = {
444353,
1305835,
},
["(DNT) Zen Pilgrimage"] = {
444357,
},
["Licht des Propheten"] = {
444358,
444361,
},
["[DNT] Unkillable"] = {
444359,
},
["Stärke der Krokul"] = {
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
["Dunkle Wacht"] = {
444374,
},
["[DNT] Cosmetic - Black Cloud, Desaturate, Vertex (HCR)"] = {
444375,
449814,
},
["Bluterbrechen"] = {
444376,
},
["[DNT] Alleria Defend Dive"] = {
444384,
},
["Zorn des Sprechers"] = {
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
["Pestilente Entladung"] = {
444414,
},
["Open Lock, Trigger Rummaging [DNT]"] = {
444417,
},
["Essenz entzogen"] = {
444426,
},
["Geehrter Bürger"] = {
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
["Hysterisches Kreischen"] = {
444473,
},
["[DNT] Fog teleport"] = {
444475,
},
["Dunkelfeuersalve"] = {
444479,
},
["Kontrollierte Instinkte"] = {
444483,
444487,
444720,
454214,
463192,
},
["[DNT] Quilboar Scenario Marker"] = {
444485,
},
["Böensturm"] = {
444486,
},
["Ätzendes Himmelsschreckenorgan"] = {
444488,
},
["Von Säure verunstaltet"] = {
444489,
},
["Hydroblase"] = {
444490,
},
["Honigdrohnensauger"] = {
444491,
444657,
444729,
444730,
444745,
444753,
},
["Überschäumende Maßlosigkeit"] = {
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
["Spielergruppe beitreten (NSC)"] = {
444493,
},
["Schrecken hervorrufen"] = {
444497,
444712,
},
["Arathiluchs"] = {
444498,
444499,
},
["Einladung des Wesirs lesen"] = {
444500,
444501,
},
["Leitungskollaps"] = {
444502,
},
["Schmiedefeuerturboladung"] = {
444503,
},
["Leitungsausstoß"] = {
444504,
444506,
444507,
444510,
},
["Pheromone freisetzen"] = {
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
["Arathi trägt Fackel"] = {
444572,
444630,
},
["Flamme schüren"] = {
444609,
444610,
444611,
444612,
460838,
460871,
460872,
},
["Wärme der Ewigen Flamme"] = {
444614,
},
["[DNT] Science Magic"] = {
444615,
},
["Ermächtigtes läuterndes Licht"] = {
444617,
444618,
444619,
},
["Titanenbeschuss - Rakete"] = {
444620,
},
["Schutz der Errettung"] = {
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
["Titanischer Plasmablitz"] = {
444638,
},
["Trigger aggro {DNT}"] = {
444639,
},
["Unendliche Pfeile"] = {
444640,
444641,
444645,
444648,
444684,
},
["[DNT] Flame Emergence"] = {
444642,
},
["Luchsminze"] = {
444650,
},
["Discard Junk [DNT]"] = {
444660,
},
["Teleport von der Mondfederfeste nach Bel'ameth"] = {
444662,
},
["Splitter verschieben"] = {
444675,
},
["Steinbalg"] = {
444683,
1214697,
},
["Berauschende Geschwindigkeit"] = {
444685,
1217500,
},
["Bruchsprung"] = {
444688,
444692,
444701,
},
["[DNT] Cave Escaped Credit"] = {
444689,
},
["Opfergaben kombinieren"] = {
444691,
},
["[DNT] Summon Rare"] = {
444699,
},
["Tod herbeirufen"] = {
444700,
},
["Titanenkugel beschwören"] = {
444708,
444811,
},
["Kugelschocker"] = {
444709,
444710,
444714,
},
["Feuerhonig tragen"] = {
444711,
},
["Dornbewegung"] = {
444718,
},
["Dorn schleppen"] = {
444721,
444725,
},
["[DNT] Cave Escort ongoing"] = {
444723,
444724,
},
["Zorn des Templers"] = {
444728,
},
["Objective Completed [DNT]"] = {
444742,
444744,
444748,
444750,
},
["Liebesverlust"] = {
444746,
},
["[PH] Summoning Eligibility"] = {
444749,
},
["Schlüpfriges Schleudern"] = {
444752,
444754,
},
["Blubberndes Wachs"] = {
444755,
448000,
448001,
},
["Schaut nochmal"] = {
444756,
},
["Apokalyptische Eroberung"] = {
444763,
},
["Dominanz des Schlächters"] = {
444767,
},
["Bevorstehendes Ableben"] = {
444769,
445606,
},
["Todestrieb"] = {
444770,
445630,
},
["Kein Erbarmen zeigen"] = {
444771,
},
["Überwältigende Klingen"] = {
444772,
},
["Grausame Konsequenz"] = {
444773,
458689,
},
["Sturm ernten"] = {
444775,
446005,
},
["Boshafte Beweglichkeit"] = {
444777,
},
["Ausmerzender Zyklon"] = {
444778,
},
["Bösartigkeit des Schlächters"] = {
444779,
},
["Idle .5 sec - Explode [DNT]"] = {
444782,
1257686,
},
["Geisterhaftes Bild"] = {
444784,
},
["Blutbarsch"] = {
444785,
},
["Kristalliner Stör"] = {
444786,
},
["Bismutbitterling"] = {
444787,
},
["Knabberelritze"] = {
444788,
},
["Flüsternder Sterngucker"] = {
444789,
456158,
},
["Goldkiemenforelle"] = {
444790,
},
["Spiegelregenbogenfisch"] = {
444791,
},
["Trödelnder Häsling"] = {
444792,
},
["Dornischer Hecht"] = {
444793,
},
["Tosender Anglersucher"] = {
444794,
},
["Arathorhammerfisch"] = {
444795,
456584,
456585,
},
["Majestätischer Zwergbarsch"] = {
444796,
},
["Slumhai der Kaheti"] = {
444797,
},
["Blasser Hüllenfisch"] = {
444798,
},
["Blutroter Dornhai"] = {
444799,
},
["Stacheliger Seerabe"] = {
444800,
},
["Königinnenköderfisch"] = {
444801,
},
["Verfluchter Geisterfisch"] = {
444802,
},
["Erwachter Quastenflosser"] = {
444803,
},
["[DNT] Cancel All Convos + Update Phase + Zone Auras"] = {
444818,
},
["Arathi Carry Crate (DEPRECATED)"] = {
444819,
},
["Falle der Dunklen Waldläuferin"] = {
444820,
444824,
1228135,
},
["[DNT] Power Crystals Scenario Marker"] = {
444821,
},
["Irdene können jubeln"] = {
444822,
},
["Erinnerung aufnehmen"] = {
444823,
445897,
445898,
449632,
},
["Reaktive Barriere"] = {
444827,
},
["Beschwörungen der Königin"] = {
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
["Verlorenen Wächter beschwören"] = {
444830,
},
["Vergessenen Herold beschwören"] = {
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
["Verbindung der Flamme"] = {
444843,
},
["Erweiterte Lungen"] = {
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
["Sporenausstoß"] = {
444909,
444916,
1271871,
1271892,
1286216,
},
["Segen der Flamme"] = {
444912,
444914,
1290566,
},
["Redundant Update Zone Auras, Phase Shift, and Interactions"] = {
444913,
},
["Pylonmacht"] = {
444924,
},
["Ausweichendes Vorgehen"] = {
444926,
444929,
},
["Dragonblight - Jaraxxus - Scenario Aura [DNT]"] = {
444930,
},
["Ungehinderter Sturmangriff"] = {
444931,
},
["Makellose Käferverkleidung"] = {
444933,
},
["[DNT] Isle of Dorn - Sound Squisher - Zone Tone -12db"] = {
444934,
},
["Spezialisierte Phiolen"] = {
444939,
},
["[DNT] Bug Disguise - Flappy"] = {
444942,
},
["Krallenschreddern"] = {
444944,
470383,
1216056,
1295274,
},
["[DNT] Bug Disguise - Sturdy"] = {
444948,
},
["Rand des Wahnsinns"] = {
444954,
444977,
444982,
444983,
1287686,
1290736,
},
["Netz des Meisterspions"] = {
444958,
444959,
},
["Zorn des Erzmagiers"] = {
444968,
},
["Unfehlbare Kenntnisse"] = {
444974,
444976,
444981,
},
["Präventivschlag"] = {
444979,
444997,
},
["[DNT] Pheromone Cloud"] = {
444984,
444989,
444990,
},
["Giftiges Knirschen"] = {
444985,
1278987,
1295940,
},
["Zauberfrostlehren"] = {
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
["Wogendes Totem"] = {
444995,
455593,
455630,
456356,
456359,
458600,
1221347,
1221348,
},
["Toxisches Exoskelett"] = {
444998,
445015,
},
["<DNT> In Aegwynn's Chamber"] = {
444999,
},
["Fauliges Wesen"] = {
445001,
445005,
},
["Tiefdunkler Sieg"] = {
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
["Spektralschmetterschlag"] = {
445016,
},
["Unvergessener Totschläger"] = {
445018,
445057,
445058,
},
["Unersättlicher Verzehr"] = {
445019,
445132,
},
["Pilzartiger Sieg"] = {
445020,
445139,
445156,
},
["Nulldetonation"] = {
445021,
445915,
461478,
},
["[DND]Kill Credit"] = {
445022,
},
["Wirbelnde Elemente"] = {
445024,
453399,
453400,
453403,
453404,
},
["Totemischer Abpraller"] = {
445025,
458269,
458270,
},
["Übergroße Totems"] = {
445026,
458016,
},
["Rascher Rückruf"] = {
445027,
457676,
457678,
457679,
457680,
},
["Verzauberungsmeisterschaft"] = {
445028,
},
["Verstärkungskern"] = {
445029,
456369,
},
["Überwoge"] = {
445030,
},
["Windbarriere"] = {
445031,
457387,
457390,
},
["Impulskondensator"] = {
445032,
},
["Unterstützende Verzauberungen"] = {
445033,
},
["Lebhafte Totems"] = {
445034,
458101,
458221,
461242,
467306,
},
["Flussgabelung"] = {
445035,
},
["Totemische Koordination"] = {
445036,
},
["Lean Anim [DNT]"] = {
445044,
},
["Akolythenessenz"] = {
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
["Mysteriöses Kind beschwören"] = {
445059,
445061,
},
["Schrott entfernen"] = {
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
["Drachenöde - Thorimszenarioaura"] = {
445064,
},
["Ovi'nax' quecksilbriges Ei"] = {
445066,
},
["Spinnweben kanalisieren"] = {
445067,
},
["Wax-coated [DNT]"] = {
445072,
},
["Form der Flamme"] = {
445074,
445075,
445134,
},
["Filet am Spieß"] = {
445082,
},
["Einfacher Eintopf"] = {
445083,
},
["Ungewürztes Feldsteak"] = {
445084,
},
["Gegrillte Mykopracht"] = {
445085,
},
["Pfannenmykopracht"] = {
445086,
},
["Heilsturzchili"] = {
445087,
},
["Kernwegkebap"] = {
445088,
},
["Fackelfeuerfilet"] = {
445089,
},
["Fleisch und Kartoffeln"] = {
445090,
},
["Rippchenspieße"] = {
445091,
},
["Süßsaure Fleischbällchen"] = {
445092,
},
["Zartes Zwielichtdörrfleisch"] = {
445093,
},
["Pikante Knabberer"] = {
445094,
},
["Feurige Fischstäbchen"] = {
445095,
},
["Filet mit Ingwerglasur"] = {
445096,
},
["Salzseewolf"] = {
445097,
},
["Tiefenflossenbulette"] = {
445098,
},
["Süßscharfe Suppe"] = {
445099,
},
["Sushiteller"] = {
445100,
457302,
},
["Bratfisch und Pommes"] = {
445101,
},
["Meeresfrüchte mit Salzkruste"] = {
445102,
},
["Marinierte Lenden"] = {
445103,
},
["Brutzelnder Honigbraten"] = {
445104,
},
["Mykoprachtrisotto"] = {
445105,
},
["Gefüllte Höhlenpaprika"] = {
445106,
},
["Anglerschmaus"] = {
445107,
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
445116,
457301,
},
["Gehackte Mykopracht"] = {
445117,
},
["Portioniertes Steak"] = {
445118,
},
["Gewürzter Fleischfond"] = {
445119,
},
["Herzhaftes Essen"] = {
445120,
1226167,
},
["Geschmolzene Lanze"] = {
445122,
},
["Flammendes Knirschen"] = {
445125,
},
["Frisches Filet"] = {
445127,
},
["Feuriges Exoskelett"] = {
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
["Detonationsladung der Arathi"] = {
445145,
445165,
446015,
},
["Pheromonspray"] = {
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
["Kerzenerhellter Sieg"] = {
445169,
445179,
},
["[DNT] Kill Credit: Speak to Nebb"] = {
445172,
},
["Schrecken manifestieren"] = {
445174,
445197,
},
["[DNT] Bug Disguise Area Aura"] = {
445175,
},
["Astralausflug"] = {
445176,
},
["Kriechende Rauferei"] = {
445180,
454488,
454489,
},
["Feuerbrut"] = {
445186,
},
["Dochtzündlersalve"] = {
445191,
445195,
},
["[DNT] Maintain Scrit Summon"] = {
445196,
},
["Sik'rans endloses Arsenal"] = {
445203,
447970,
},
["Geschmolzener Stecher"] = {
445205,
445213,
},
["Versengender Stich"] = {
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
["Schallender Ansturm"] = {
445237,
445238,
445239,
445242,
445244,
445250,
},
["Kohle schaufeln"] = {
445240,
},
["Teufelszapfenbeschuss"] = {
445245,
445254,
445258,
},
["Widderreittier"] = {
445246,
},
["Wasserschlag!"] = {
445248,
},
["X-trem-Wasserstrahler B.L."] = {
445249,
},
["Zerreißender Biss"] = {
445251,
1270873,
1281713,
},
["Weltenseelenerinnerung"] = {
445256,
461913,
461941,
},
["Pfeilspitzengötze aus Porzellan"] = {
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
["Pfad der verderbten Gießerei"] = {
445269,
},
["Faerins Lichtlanze"] = {
445271,
},
["[DNT]Flag Pixy Defeated"] = {
445274,
},
["[DNT] Open Web Barrier"] = {
445277,
},
["Kerzenflammenwerfer"] = {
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
["Zunderkasten-Aura"] = {
445301,
},
["[DNT] Candle Credit"] = {
445302,
},
["Grausame Schockwelle"] = {
445304,
445305,
},
["X-trem wasserbestrahlt!"] = {
445306,
},
["Scherenschlitzer"] = {
445311,
},
["(DNT) Autopilot Return"] = {
445316,
},
["Sturmreiterfuror"] = {
445317,
449095,
449096,
449097,
449099,
},
["Öl der Anmut Beledars"] = {
445318,
451925,
451926,
451927,
451928,
451932,
451933,
},
["Freudenzauber - Orcs"] = {
445319,
1236477,
},
["Strahlendes Tempo"] = {
445320,
},
["Stärke des Eingeschworenen"] = {
445321,
},
["Intelligenz des Rates"] = {
445322,
449436,
449437,
449438,
},
["Runenverzierte Nullsteinrute"] = {
445323,
462040,
},
["Verzauberter Speerholzzauberstab"] = {
445324,
},
["Gesang des gepanzerten Lebensraubs"] = {
445325,
},
["Freudenzauber - Trolle"] = {
445326,
1236480,
},
["Illusorische Verzierung: Kristall"] = {
445327,
463679,
},
["Algarische Finesse"] = {
445328,
},
["Freudenzauber - Vulpera"] = {
445329,
1236483,
},
["Gesang der gepanzerten Geschwindigkeit"] = {
445330,
},
["Autorität der Luft"] = {
445331,
448830,
448831,
448832,
448833,
448834,
},
["Freudenzauber - Goblins"] = {
445332,
1236468,
},
["Kristallines Strahlen"] = {
445333,
},
["Gesang der gepanzerten Vermeidung"] = {
445334,
},
["Marsch der Kavallerie"] = {
445335,
449433,
449434,
449435,
},
["Autorität der Stürme"] = {
445336,
449018,
449019,
449020,
449022,
449023,
449024,
},
["Illusorische Verzierung: Schatten"] = {
445337,
463678,
},
["Manaöl der Algari"] = {
445338,
451869,
451873,
451874,
},
["Autorität der strahlenden Macht"] = {
445339,
448623,
448710,
448714,
448716,
448730,
448744,
},
["Schimmernde Vielseitigkeit"] = {
445340,
},
["Autorität der Tiefen"] = {
445341,
449218,
449221,
449222,
449223,
},
["Freudenzauber - Kul Tiraner"] = {
445342,
1236471,
},
["Freudenzauber - Lichtgeschmiedete Draenei"] = {
445343,
1236472,
},
["Flüstern der seidenen Vermeidung"] = {
445344,
},
["Freudenzauber - Zandalaritrolle"] = {
445345,
1236485,
},
["Öl der tiefen Gifte"] = {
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
["Verzaubertes runenverziertes Heroldswappen"] = {
445347,
},
["Flüstern des seidenen Lebensraubs"] = {
445348,
},
["Strahlende Vielseitigkeit"] = {
445349,
},
["Freudenzauber - Untote"] = {
445350,
1236481,
},
["Hartnäckigkeit des Eingeschworenen"] = {
445351,
449116,
449117,
449118,
449120,
},
["Freudenzauber - Menschen"] = {
445352,
1236470,
},
["Beweglichkeit des Sturmreiters"] = {
445353,
},
["Verzaubertes vergoldetes Heroldswappen"] = {
445354,
},
["Szepter der strahlenden Magie"] = {
445355,
},
["Freudenzauber - Leerenelfen"] = {
445356,
1236482,
},
["Freudenzauber - Mechagnome"] = {
445357,
1236474,
},
["Schimmernder kritischer Trefferwert"] = {
445358,
},
["Verfluchte Meisterschaft"] = {
445359,
448331,
448332,
448333,
},
["Illusorische Verzierung: Runen"] = {
445360,
463677,
},
["Runenverzierte Bismutrute"] = {
445361,
},
["Freudenzauber - Gnome"] = {
445362,
1236467,
},
["Freudenzauber - Nachtelfen"] = {
445363,
1236475,
},
["Algarische Gewandtheit"] = {
445364,
},
["Freudenzauber - Pandaren"] = {
445365,
1236478,
},
["Freudenzauber - Tauren"] = {
445366,
1236479,
},
["Freudenzauber - Blutelfen"] = {
445367,
1236461,
},
["Marsch des Spähers"] = {
445368,
},
["Angriff auf Ctar'nis"] = {
445369,
},
["Freudenzauber - Mag'har"] = {
445370,
1236473,
},
["Spiegelpulver"] = {
445371,
},
["Runenverzierte Eisenklauenrute"] = {
445372,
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
["Freudenzauber - Hochbergtauren"] = {
445377,
1236469,
},
["Algarische Genialität"] = {
445378,
},
["List des Rates"] = {
445379,
449055,
449056,
449059,
449088,
},
["Algarische Wahrnehmung"] = {
445380,
},
["Schimmernde Meisterschaft"] = {
445381,
},
["Freudenzauber - Irdene"] = {
445382,
1236594,
},
["Verfluchte Vielseitigkeit"] = {
445383,
448326,
448327,
448328,
},
["Schimmerndes Tempo"] = {
445384,
455488,
},
["Steingebundene Kunstfertigkeit"] = {
445385,
449111,
449112,
449113,
449114,
},
["Gesang der geflügelten Anmut"] = {
445386,
449735,
449736,
449737,
},
["Strahlender kritischer Treffer"] = {
445387,
},
["Verfluchtes Tempo"] = {
445388,
448334,
448335,
448336,
},
["Gesang der grabenden Schnelligkeit"] = {
445389,
449743,
449744,
449752,
},
["Freudenzauber - Nachtgeborene"] = {
445390,
1236476,
},
["Freudenzauber - Draenei"] = {
445391,
1236465,
},
["Flüstern der gepanzerten Vermeidung"] = {
445392,
},
["Gesang der räuberischen Fangzähne"] = {
445393,
449739,
449740,
449741,
},
["Verfluchter kritischer Treffer"] = {
445394,
448337,
448338,
448339,
},
["Konzentrationskonzentrat"] = {
445395,
},
["Marsch des Verteidigers"] = {
445396,
},
["Freudenzauber - Worgen"] = {
445397,
1236484,
},
["Algarischer Einfallsreichtum"] = {
445398,
},
["Verzaubertes verwittertes Heroldswappen"] = {
445399,
},
["Freudenzauber - Dunkeleisenzwerge"] = {
445400,
1236463,
},
["Illusorische Verzierung: Strahlen"] = {
445401,
463680,
},
["Freudenzauber - Zwerge"] = {
445402,
1236466,
},
["Autorität der feurigen Entschlossenheit"] = {
445403,
449209,
449210,
449211,
449212,
449213,
},
["X-trem-Wasserstrahlermeister!"] = {
445408,
},
["Schrille Schreie"] = {
445410,
445413,
},
["Pfad des Arathiflaggschiffs"] = {
445414,
},
["Pfad des nerubischen Aufstiegs"] = {
445416,
},
["Pfad der zerstörten Stadt"] = {
445417,
},
["Pfad des belagerten Hafens"] = {
445418,
464256,
},
["Schrillschwingen rufen"] = {
445421,
445425,
445524,
445583,
},
["Allerias hungernde Leere"] = {
445423,
},
["Pfad der Zwielichtfestung"] = {
445424,
},
["[DNT] Dread in the Den - Escape Aura"] = {
445427,
},
["Surekisches Gedeihen"] = {
445434,
},
["Pfad der flammenden Brauerei"] = {
445440,
},
["Pfad der Schutzkerzen"] = {
445441,
},
["Pfad der gefallenen Sturmreiter"] = {
445443,
},
["Pfad der Andacht des Lichts"] = {
445444,
},
["Testverzauberung - MM"] = {
445445,
},
["Chitingräber"] = {
445450,
},
["[DNT] Berrund Summon Maintain"] = {
445469,
},
["Netz der Stilllegung"] = {
445470,
445865,
459512,
464917,
},
["[DNT] Summon: Berrund"] = {
445471,
},
["Throw Rubble [DNT]"] = {
445473,
},
["Surekisches Sperrfeuer"] = {
445475,
},
["[DNT] Stop Berrund"] = {
445476,
},
["Glutnektar"] = {
445479,
456574,
},
["Energie-im-Knie"] = {
445480,
456575,
462148,
},
["Felssturzmischgetränk"] = {
445482,
456413,
462176,
},
["Klebrig-süße Leckerei"] = {
445483,
456577,
},
["Geschmolzener Kerzenstab"] = {
445484,
456363,
},
["[DNT] Start Berrund"] = {
445485,
},
["Arachnoidenjunges"] = {
445486,
},
["Nerubischer Fädling"] = {
445487,
},
["Übelspinnling"] = {
445488,
},
["Moosspringer"] = {
445493,
},
["[DNT] Blood Shader"] = {
445499,
},
["[DNT] Crawling Brawl Protection"] = {
445500,
},
["[DNT] Maintain Summon - Lisky"] = {
445502,
},
["Maintain Summon - Lisky [DNT]"] = {
445503,
},
["Drachenöde - Froschszenarioaura"] = {
445512,
},
["[DNT] Despawn Summons"] = {
445515,
1263413,
},
["Detonationsfass der Arathi"] = {
445516,
},
["Generic Cart Explode Despawn [DNT]"] = {
445521,
445562,
445568,
},
["[DNT] Finale Client Scene - Alleria Ability Kill Credit"] = {
445526,
},
["[DNT] Quest Accept Bundle"] = {
445529,
},
["Ping Zirix [DNT]"] = {
445533,
},
["Swarm Visuals [DNT]"] = {
445536,
},
["Herausfordern"] = {
445538,
1245827,
},
["Alle Höhepunkte aufheben"] = {
445546,
},
["Shake [DNT]"] = {
445547,
},
["Verteidigung anpassen"] = {
445549,
},
["Unterbrochene Inkubation"] = {
445560,
},
["Delayed Shake [DNT]"] = {
445564,
},
["Ungehörige Seuche"] = {
445570,
},
["Omegahammer"] = {
445572,
445576,
},
["Rasender Schwarm"] = {
445577,
},
["Schlächterschlag"] = {
445579,
},
["[DNT] Void Arrow Patch"] = {
445580,
},
["Müllentsorgung"] = {
445586,
445590,
445596,
445604,
445612,
446290,
446302,
446323,
465612,
},
["[DNT] Carrying Keg"] = {
445587,
},
["[DNT] Play Scene ZKR"] = {
445588,
},
["Anomale Zauberschmiede"] = {
445593,
445619,
452030,
452037,
452057,
452059,
452060,
452061,
452062,
452063,
452064,
452065,
452066,
452067,
452068,
452069,
452070,
452071,
452072,
452073,
},
["[DNT] Webbed"] = {
445599,
},
["Light Maintain Aura - Nisa Cindersteel"] = {
445600,
1223719,
},
["Ausbrechen!"] = {
445601,
445602,
453357,
453358,
462633,
},
["Umhangvorlage aktualisieren"] = {
445605,
445607,
445608,
445609,
445610,
445611,
445613,
445614,
445615,
445617,
445618,
445620,
445634,
445635,
445636,
445637,
445638,
445639,
445640,
445641,
445642,
445643,
445644,
445645,
445646,
445647,
445648,
445649,
445650,
445651,
445652,
445653,
445654,
445655,
445656,
445657,
445658,
445659,
445660,
445661,
445662,
445663,
445664,
445665,
445666,
445667,
445668,
445670,
445671,
445672,
445673,
445674,
445675,
445676,
445677,
445678,
},
["[DNT] Clear Auras"] = {
445616,
1251808,
1284517,
1330881,
},
["Vielfraßfäden"] = {
445621,
445623,
},
["Titanische Präzision"] = {
445625,
},
["[DNT] Despawn Nebb Guardian"] = {
445626,
},
["[DNT] Cleanup Auras"] = {
445627,
},
["Kobolde an die Waffen"] = {
445629,
},
["Heilermodifikatoren"] = {
445633,
1266070,
},
["[DNT] Alpha Complete"] = {
445679,
},
["Oblivion Wave - (Reuse)"] = {
445680,
445681,
445682,
},
["Sparring Aura: AttackUnarmed/CombatWound [DNT]"] = {
445692,
},
["[DNT] Throwing Junk Aura"] = {
445694,
},
["Summon Effect [DNT]"] = {
445697,
},
["<DNT> Area Trigger"] = {
445709,
445712,
445713,
463669,
},
["Lockern"] = {
445711,
},
["Magmahammer"] = {
445718,
},
["Strahlender Akkord - 5 Schlüssel"] = {
445726,
},
["Herausforderung des strahlenden Akkords"] = {
445727,
},
["[DNT] Spider Guardian Summon"] = {
445733,
},
["[DNT] Spider Guardian Summon Maintain"] = {
445734,
},
["Gasiges Speien"] = {
445764,
},
["Pirscheraura"] = {
445767,
},
["Blasenwoge"] = {
445771,
445772,
445776,
470590,
},
["Dreschender Wutanfall"] = {
445774,
445805,
},
["Riskanter Kuss"] = {
445784,
},
["[DNT] Hallowfall - Hidden Sound Aura"] = {
445786,
},
["[DNT] Caught by Candlefly"] = {
445787,
},
["[DNT] Scenario Reset Auras"] = {
445789,
},
["Despawn Trapper [DNT]"] = {
445792,
},
["Zerschmetterte Essenz"] = {
445798,
462700,
462704,
464756,
1235733,
},
["Zerschmetterte Essenz - Einfallsreichtum"] = {
445802,
1239983,
},
["Arathihühnchen"] = {
445803,
},
["Schleimige Schläge"] = {
445806,
},
["Weltenschnitzerstarkfaust beschwören"] = {
445814,
},
["Gründlandhühnchen"] = {
445815,
},
["Tiberius"] = {
445823,
},
["Bohn"] = {
445824,
},
["Einschlagsstaubwolke (Riese)"] = {
445825,
},
["Vanille"] = {
445826,
},
["Drachenöde - Emotewirkung zeigen"] = {
445827,
},
["Argos"] = {
445828,
},
["[DNT] Send Event + Despawn"] = {
445831,
469287,
},
["Alchemistische Akkumulation"] = {
445833,
445844,
},
["Ertrunkene Illusion"] = {
445834,
445840,
445854,
},
["Alchemistische Folgen"] = {
445835,
},
["Weltenschnitzerstarkrücken beschwören"] = {
445842,
},
["Weltenschnitzerweisen beschwören"] = {
445843,
},
["[DNT] Start Convo 1"] = {
445845,
},
["[DNT] Start Convo 2 Faerin"] = {
445847,
},
["[DNT] Start Convo 3 Alleria"] = {
445848,
},
["[DNT] Start Convo 4 End"] = {
445849,
},
["Ertrunkene Illusionen"] = {
445851,
445860,
},
["Zerschmetterte Essenz - Genialität"] = {
445852,
1239986,
},
["Die Abrechnung verlassen"] = {
445855,
},
["Summon Spider [DNT]"] = {
445856,
},
["Zerschmetterte Essenz - Mehrfachherstellung"] = {
445857,
1239984,
},
["Symphonie der Schwarmkennerin"] = {
445858,
},
["[DNT] Shine On"] = {
445859,
},
["[DNT]Stomp Barrage"] = {
445862,
445863,
},
["Harmonie der Finsternis"] = {
445866,
},
["[DNT]Beam"] = {
445869,
},
["X-trem-Wasserstrahler R.S."] = {
445874,
},
["Schaumdampf"] = {
445877,
445880,
460354,
463215,
},
["Preis der Finsternis"] = {
445878,
},
["Verwandlung: Maid des Eschenholzsees"] = {
445881,
},
["Matschige Trotter"] = {
445882,
445885,
},
["Jankys Rauchpumpe"] = {
445884,
445893,
450865,
},
["Weltenschnitzerhauptmann beschwören"] = {
445887,
},
["Wirbelsalve"] = {
445890,
445901,
445904,
445917,
445918,
},
["Kommandantin Artrude beschwören"] = {
445899,
},
["<DNT> Fog Test"] = {
445900,
},
["Messerfall"] = {
445906,
},
["X-trem-Wasserstrahler V.L."] = {
445919,
},
["Abgrundfäule"] = {
445920,
445921,
453345,
},
["X-trem-Wasserstrahler G.B."] = {
445924,
},
["X-trem-Wasserstrahlerauswähler"] = {
445930,
},
["Hinterhalt der Leere"] = {
445932,
445933,
446041,
446043,
1234018,
},
["Herzbanngift"] = {
445935,
},
["X-trem-Wasserstrahlerablage"] = {
445938,
},
["Siegesserie"] = {
445943,
462139,
},
["Drakonische Instinkte"] = {
445958,
445959,
},
["Brutzeit verkürzen"] = {
445962,
445963,
446641,
},
["Ensemble: Gewand des Tiefensturmreiters"] = {
445965,
},
["Ensemble: Gewand des rasenden Sturmreiters"] = {
445966,
},
["Ensemble: Gewand des Sturmreiterchampions"] = {
445967,
},
["Ensemble: Gewand des funkensprühenden Sturmreiters"] = {
445968,
},
["Ensemble: Gewand des strahlenden Sturmreiters"] = {
445969,
},
["Ensemble: Gewand des erschütternden Sturmreiters"] = {
445970,
},
["[DNT] Collect Stormrider Color Variants - Normal"] = {
445971,
},
["[DNT] Collect Stormrider Color Variants - Mythic"] = {
445972,
},
["Milbenbefall"] = {
445973,
446111,
},
["Rauchpumpe"] = {
445977,
445978,
445979,
450624,
450673,
454602,
},
["Flackernde Fackel"] = {
445981,
},
["Verlöschende Fackel"] = {
445982,
},
["Arsenal: Dunkle Sturmhämmer des Sturmreiters"] = {
445983,
},
["Conversation Aura - Sitting: Talk Only [DNT]"] = {
445986,
},
["Forgotten Shadecaster"] = {
445989,
445997,
446014,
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
["[DNT] Scrit Returns to Camp"] = {
446007,
},
["Illusion: Sha-Verderbnis"] = {
446009,
1251395,
},
["[DNT] Phase Transition Effect"] = {
446010,
1224844,
},
["[DNT] Isle of Dorn - Sound Squisher - Zone Tone - Inverse Crusher"] = {
446011,
},
["Essenzvernarbt"] = {
446012,
},
["Erhabener Phönix"] = {
446017,
},
["Gluthonigstörung"] = {
446020,
446028,
},
["Schlange des Astralkaisers"] = {
446022,
},
["Triumphales Säckchen geschnitzter Vorbotenwappen"] = {
446023,
},
["[DNT] Q06 Accept Conversation"] = {
446025,
},
["Oop'lajax"] = {
446027,
},
["Auberginefarbener Flitzfisch"] = {
446030,
},
["Schattensumpfhüpfer"] = {
446031,
},
["Sturmhammer halten"] = {
446033,
446063,
},
["Festtagsbündel runenverzierter Vorbotenwappen"] = {
446038,
},
["Kleiner Goblinkühlschrank"] = {
446042,
450189,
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
["Grünender Flitzfisch"] = {
446050,
},
["Lavaausstoß"] = {
446051,
447257,
},
["Luftschiff des Tiefenforschers"] = {
446052,
455563,
},
["Ätzender Schlammling"] = {
446055,
},
["Schattenhafter Schlammling"] = {
446057,
},
["Leerenekelschlamm"] = {
446058,
},
["Zuckendes Transmutagen"] = {
446059,
},
["[DNT] Attack Me Aura"] = {
446061,
446062,
446116,
446118,
},
["Tunneln"] = {
446077,
},
["[DNT] Skitterling Sitting & Eating Leech"] = {
446082,
},
["[DNT] Play Scene and timer"] = {
446083,
472978,
},
["Brutales Finale"] = {
446085,
446918,
},
["[DNT] Awaken Golem"] = {
446110,
},
["[DNT] 11.0 Z1 - Max Level - 01 - Trigger Stay a While (RPS)"] = {
446112,
},
["<DNT> Citizen of Dalaran"] = {
446114,
},
["Abscheuliche Blutzecke"] = {
446115,
},
["Rasende Blutzecke"] = {
446119,
},
["Schieben!"] = {
446126,
446759,
},
["Grüner Kuschelflossenmurloc-Anzug"] = {
446137,
},
["[DNT]Cancel Husband Nerubian Summon - DEMON CREATOR"] = {
446149,
},
["Violetter Kuschelflossenmurloc-Anzug"] = {
446151,
},
["[DNT] Wenren Helped 2 Kill Credit"] = {
446152,
},
["Klingenzahnschredder"] = {
446154,
},
["(DNT) Nerubian Taxi to Dornogal"] = {
446161,
},
["[DNT]Cast Klaskin Summons Aura and Helping Klaskin"] = {
446175,
},
["Stufe 7"] = {
446178,
448929,
1260960,
1260961,
},
["Stufe 8"] = {
446180,
448930,
1260963,
1260965,
},
["Stufe 9"] = {
446181,
448931,
1260967,
1260968,
},
["Stufe 10"] = {
446182,
448932,
1260970,
1260971,
},
["Die Gerissenen Stränge"] = {
446184,
},
["[DNT] Threat Ping"] = {
446206,
1260601,
},
["Anomalieerkennung"] = {
446208,
},
["Verräterischer Transmitter"] = {
446209,
},
["Course Debug"] = {
446211,
},
["[DNT] Kill Credit: Readying Interact"] = {
446216,
},
["[DNT] Bubbles"] = {
446218,
},
["Langer Weg, müde Augen"] = {
446223,
},
["(DNT) Teleport to Dornogal"] = {
446225,
},
["(DNT) Nerubian Taxi to Dornogal (MA)"] = {
446227,
},
["Abwehrender Schlag"] = {
446230,
446232,
446254,
},
["Aasablenkung"] = {
446235,
},
["[DNT] Test Deadmines"] = {
446241,
},
["Machterhalt"] = {
446245,
},
["Moosschnecke"] = {
446247,
446248,
},
["Verschlingende Masse"] = {
446249,
446251,
446329,
464621,
464624,
},
["Moosmeeresschnecke"] = {
446250,
},
["Beledars Einfluss"] = {
446257,
446549,
452526,
452529,
},
["First Aid, Healing [DNT]"] = {
446259,
1315661,
},
["Arachnophobia Face Hider [DNT]"] = {
446262,
},
["[DNT] Berrund Stopped"] = {
446276,
},
["[DNT] Throw Glow Dust"] = {
446279,
},
["Stufe 11"] = {
446280,
448933,
472931,
1226371,
1260973,
1260975,
1313197,
},
["Galan's Edict"] = {
446283,
},
["10FX - Weapon Enchant - Sha - All Weapons"] = {
446284,
},
["Irdener Dienstbot"] = {
446291,
},
["Tiefseepolypen"] = {
446300,
446306,
446307,
446309,
446321,
},
["Tentakelschock"] = {
446304,
},
["[DNT] Player Control - Aura - Disable Auto Attack"] = {
446318,
},
["[DNT] Player Control - Aura - Set Stats"] = {
446320,
},
["Titan Console"] = {
446324,
},
["Turn In Convo [DNT]"] = {
446330,
},
["[DNT] Flyer Carrying Box"] = {
446331,
},
["Scrit Follower Summon 2 [DNT]"] = {
446333,
},
["Stone of The Unbound"] = {
446337,
},
["North Watcher"] = {
446340,
},
["[DNT] Light Nova Cosmetic"] = {
446341,
},
["South Watcher"] = {
446343,
},
["Tiefe Klarheit"] = {
446345,
},
["Säckchen geschnitzter Vorbotenwappen"] = {
446346,
446407,
},
["Ein Schädel auf einem Schild"] = {
446350,
},
["Gespinsteruption"] = {
446351,
},
["Cooler Kezanischer Wellenschredder"] = {
446352,
},
["Collapsed Tunnel"] = {
446353,
},
["Opferscheiterhaufen"] = {
446359,
446368,
446379,
1218149,
1225788,
1225816,
},
["[DNT] Camp Area Aura"] = {
446370,
},
["Submerged Sign"] = {
446371,
},
["Wax-Drenched Sign"] = {
446377,
},
["Worn-Down Sign"] = {
446380,
},
["[DNT] Toxic Fumes Proximity Warning"] = {
446381,
},
["[DNT] Kill cred for profession talk"] = {
446399,
},
["Feuerwandprotokoll"] = {
446401,
},
["Lodernder Funke von Beledar"] = {
446402,
},
["Opferflamme"] = {
446403,
},
["<DNT> Dust"] = {
446411,
1295181,
},
["Dummy Area Aura"] = {
446412,
},
["Kerzenfliegenlumineszenz"] = {
446413,
},
["<DNT> Impact"] = {
446414,
1295183,
},
["Zuckerhaltige Absonderung"] = {
446416,
446418,
446424,
446445,
446453,
},
["Destructible Explode (DNT)"] = {
446417,
},
["[DNT] Attack Ping"] = {
446421,
446443,
460784,
},
["Geiferndes Greifen"] = {
446422,
446425,
446760,
446765,
},
["Last Flight of The Soundness"] = {
446423,
},
["Verseuchende Beißerbrut"] = {
446426,
446432,
446433,
},
["[DNT] Lisky Whistle 01 - Button"] = {
446428,
446600,
},
["Worn-Down Journal"] = {
446429,
},
["Lisky zurückrufen"] = {
446431,
},
["Wippi"] = {
446434,
},
["Flauschi"] = {
446435,
},
["<DNT> Abandon"] = {
446437,
446441,
446442,
},
["Springbeinchen"] = {
446438,
},
["A Weathered Tome"] = {
446439,
},
["Säumchen"] = {
446440,
},
["Provozierender Spott"] = {
446447,
},
["Rausgeworfen"] = {
446449,
1216693,
},
["Rotkragenspringer"] = {
446452,
},
["[DNT] Cancel Button"] = {
446455,
446602,
},
["A Tattered Letter"] = {
446457,
},
["Hopsi"] = {
446463,
},
["Zucki"] = {
446464,
},
["Watschli"] = {
446465,
1251806,
},
["Berstender Schlamm"] = {
446469,
446476,
446479,
446480,
},
["A Scout's Journal"] = {
446471,
},
["Großer Bruch"] = {
446473,
},
["Schlammverstärkungen"] = {
446474,
446484,
446485,
446488,
},
["Wirbel des Experten"] = {
446478,
},
["Königlicher Schutz"] = {
446481,
446482,
448565,
},
["Geringerer Riss"] = {
446486,
},
["Schwarzer Pflugwurm"] = {
446490,
},
["Bullenwurm der Kaheti"] = {
446491,
},
["Gewöhnlicher Pflugwurm"] = {
446492,
},
["Klein Knochenkauer"] = {
446493,
},
["Sporenbiss"] = {
446496,
446497,
446499,
446502,
},
["Violetter Sporenbiss"] = {
446498,
},
["Blutspore"] = {
446500,
},
["Smaragdgrüner Sporenbiss"] = {
446501,
},
["Flawless Bug Disguise Instant [DNT]"] = {
446505,
},
["Mad Nerubian"] = {
446507,
},
["Geflügelter Arachnoid"] = {
446510,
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
["Stampedengebrüll"] = {
446519,
},
["[DNT] Conduit Clues Kill Credit 01"] = {
446520,
},
["[DNT] Conduit Clues Kill Credit 02"] = {
446521,
},
["[DNT] Conduit Clues Kill Credit 03"] = {
446522,
},
["[DNT] Conduit Clues Kill Credit 04"] = {
446523,
},
["[DNT] Conduit Clues Kill Credit 05"] = {
446524,
},
["Entfesselter Flammenherd"] = {
446525,
},
["[DNT] Conduit Clues Kill Credit 06"] = {
446526,
},
["[DNT] Conduit Clues Kill Credit 07"] = {
446527,
},
["[DNT] Conduit Clues Kill Credit 08"] = {
446529,
},
["[DNT] Conduit Clues Kill Credit 09"] = {
446530,
},
["Schimmelpolster"] = {
446532,
},
["Portal: Dornogal"] = {
446534,
446538,
},
["Azjol-Nerub Survivor"] = {
446539,
},
["Teleport: Dornogal"] = {
446540,
},
["Portaleffekt: Dornogal"] = {
446542,
1286852,
},
["[DNT] Player Control - Cast - Cancel All Helpful and Passive Auras"] = {
446544,
},
["Haimaz' Fass"] = {
446547,
},
["[DNT] Player Control - Aura - Disable and Clear Rest XP"] = {
446551,
},
["Teleport nach Dornogal"] = {
446554,
446557,
1213558,
1218710,
1295614,
},
["[DNT] Player Control - Aura - Mod Speed"] = {
446561,
},
["[DNT] Player Control - Aura - Mod Health Regen"] = {
446568,
},
["[DNT] Player Control - Cast - Cancel All Non Control Auras"] = {
446569,
},
["[DNT] Vomit"] = {
446574,
},
["Fahlfunken-Glühwürmchen"] = {
446583,
},
["Azurflackerwürmchen"] = {
446584,
},
["Leuchtendes Glühwürmchen"] = {
446585,
},
["First Sabotage [DNT]"] = {
446588,
},
["Second Sabotage [DNT]"] = {
446589,
},
["[DNT] Ride Bunny"] = {
446599,
},
["Lisky rufen"] = {
446608,
},
["Shadecaster: Nefferess"] = {
446614,
446647,
},
["Verstärkung heranführen"] = {
446615,
452444,
452578,
460223,
},
["[DNT] Character Control - Aura - Post Spell Recovery Stun"] = {
446616,
},
["[DNT] Character Control - Cast - Post Spell Recovery Stun - Cover"] = {
446617,
},
["[DNT] Aura Cleanup"] = {
446619,
},
["Schattenball verlassen"] = {
446626,
},
["Worldbreaker Rampage [DNT]"] = {
446634,
},
["Prismatischer Kodex"] = {
446635,
446651,
449800,
454537,
462478,
1215222,
},
["Massenteleportation"] = {
446636,
},
["Shadecaster: Anub'arak"] = {
446638,
},
["[DNT] Player Control - Aura - Jump Override"] = {
446642,
},
["[DNT] Player Control - Cast - Jump Override - Lock Jump"] = {
446643,
},
["[DNT] Player Control - Cast - Cancel All Control Auras"] = {
446644,
},
["Doppeleinschlag"] = {
446646,
446664,
},
["Fackelwurf (Landung) 2.0"] = {
446652,
},
["Kohlenbecken getroffen! 2.0"] = {
446654,
},
["<DNT> Invisible"] = {
446656,
467060,
},
["DUMMY - You're in Void! [DNT]"] = {
446659,
},
["<DNT> Summon Bomb"] = {
446680,
446781,
446808,
1232753,
},
["Dunkelheitausbruch"] = {
446682,
446683,
446684,
446688,
446692,
446843,
455902,
},
["Beutel verwitterter Vorbotenwappen"] = {
446686,
},
["Mutation: Unersättlich"] = {
446690,
},
["Bündel runenverzierter Vorbotenwappen"] = {
446691,
},
["Rasende Pheromone"] = {
446693,
459256,
},
["Mutation: Nekrotisch"] = {
446694,
},
["Wachsdocht"] = {
446734,
},
["[DNT] Clear Clues"] = {
446735,
},
["[DNT] Pilgrim Clue 01"] = {
446736,
},
["[DNT] Pilgrim Clue 02"] = {
446737,
},
["[DNT] Pilgrim Clue 03"] = {
446738,
},
["[DNT] Pilgrim Clue 03 Credit"] = {
446739,
},
["[DNT] Pilgrim Clue 02 Credit"] = {
446740,
},
["[DNT] Pilgrim Clue 01 Credit"] = {
446741,
},
["Magmakrabbenkriecher"] = {
446744,
},
["Flinkpilz"] = {
446747,
},
["[DNT] Chest Opening"] = {
446748,
},
["Brenntram"] = {
446750,
},
["Shimmering Crystal Summon (DNT)"] = {
446751,
1214429,
},
["On Death Proc (DNT)"] = {
446752,
465884,
465885,
465909,
},
["Tiefenzöller"] = {
446755,
},
["Knockdown and Quake [DNT]"] = {
446756,
},
["[DNT] Chest Closing"] = {
446757,
},
["Puntable Toy Summon CD [DNT]"] = {
446766,
},
["Unterirdischer Flitzfrosch"] = {
446767,
},
["Troglofrosch"] = {
446768,
},
["Carrying Bench [DNT]"] = {
446770,
},
["[DNT] Player Action - Cast - Smart AreaTrigger Attack - Example - Cover"] = {
446774,
},
["Zet-Zet, Namen überschreiben"] = {
446775,
},
["[DNT] Player Action - Cast - Smart AreaTrigger Attack - Example - OnHit"] = {
446777,
},
["[DNT] Player Action - Cast - Smart AreaTrigger Attack - Spawn AreaTrigger"] = {
446778,
},
["Kehlkopf des oppressiven Orators"] = {
446787,
446822,
},
["Starkstreifenhüpfer"] = {
446791,
},
["[DNT] Cracker Open Visual"] = {
446795,
},
["Duftendes Steinlamm"] = {
446796,
},
["Sandsteinmooswolle"] = {
446797,
},
["Moosröschen"] = {
446798,
},
["Kobaltmooswolle"] = {
446799,
},
["Schiefermooswolle"] = {
446800,
},
["Lehmi"] = {
446801,
},
["Schmackhafte Säfte"] = {
446805,
},
["Zahnradbumerang-Verzahnung"] = {
446811,
},
["[DNT] 11.0 Z1 - Max Level - 03 - Random Pilgrim Chats - 01 (RPS)"] = {
446812,
},
["[DNT] 11.0 Z1 - Max Level - 03 - Random Pilgrim Chats - 02 (RPS)"] = {
446813,
},
["[DNT] 11.0 Z1 - Max Level - 03 - Random Pilgrim Chats - 03 (RPS)"] = {
446814,
},
["[DNT] 11.0 Z1 - Max Level - 03 - Random Pilgrim Chats - 04 (RPS)"] = {
446815,
},
["[DNT] 11.0 Z1 - Max Level - 03 - Random Pilgrim Chats - 05 (RPS)"] = {
446816,
},
["[DNT] Hold Lantern"] = {
446818,
},
["Fädling von Rak-Ush"] = {
446820,
},
["[DNT] Brennok Summon"] = {
446825,
},
["[DNT] Maintain Brennok Summon"] = {
446826,
},
["Inky Blackness [DNT]"] = {
446827,
},
["Coreway Speed-Up FX"] = {
446828,
},
["[DNT] Cancel Inky Black"] = {
446829,
},
["(DNT) Jaina and Thrall arrive in Dornogal"] = {
446830,
},
["Infektiöse Galle"] = {
446831,
446844,
446845,
446846,
},
["Giftinfusion"] = {
446832,
1288781,
1288782,
1288783,
1288785,
1288786,
1289295,
1289303,
1290035,
1290037,
1296184,
1296210,
1302935,
1304499,
1305686,
1305687,
1305688,
1305689,
1307817,
1315065,
1315187,
},
["Amorphes Relikt"] = {
446835,
456620,
459051,
459052,
459055,
459056,
459060,
459061,
472120,
472195,
},
["[DNT] Stranded Pilgrim Aura"] = {
446840,
},
["[DNT] 11.0 Z1 - Max Level - 04B - Pilgrim Buddy (RPS)"] = {
446854,
},
["[DNT] Ping Rescuer"] = {
446856,
},
["Sturmkrähe beschwören"] = {
446857,
460615,
462790,
},
["Wirbelnder Streich"] = {
446862,
446863,
446872,
},
["Mottenstange"] = {
446864,
},
["Offene ungebundene Beute"] = {
446869,
},
["Detection (DNT)"] = {
446871,
},
["GENERIC - Cosmetic Use Standing Loop"] = {
446873,
},
["<DNT> Tracking"] = {
446874,
1299479,
},
["Alyza Ping - Go Home (DNT)"] = {
446876,
},
["Ki'katal die Ernterin"] = {
446878,
},
["Aura von 'Mal des Jägers'"] = {
446883,
},
["Imitieren"] = {
446885,
},
["Tapferkeit der Neruber"] = {
446886,
446887,
},
["Elemental Pearl"] = {
446892,
},
["Carrying [DNT]"] = {
446895,
},
["Fungarian Chest (DNT)"] = {
446900,
},
["[DNT] Stranded Pilgrim Fade"] = {
446903,
},
["[DNT] Stranded Pilgrim Trigger Fade"] = {
446904,
},
["Alyza Can go on adventures (DNT)"] = {
446905,
},
["Alyza Ping - Quest Complete (DNT)"] = {
446907,
},
["[DNT] Council of Dornogal Renown Unlock"] = {
446910,
},
["Schulter-Marsuul"] = {
446911,
},
["Elementarperle übergeben"] = {
446914,
},
["Start Conversation: Noblegarden - Spring Collector - Talking Heads [DNT]"] = {
446922,
447217,
},
["Dämmergespinstballen"] = {
446927,
},
["Morgengespinstballen"] = {
446928,
},
["Weberstoffballen"] = {
446929,
},
["Handschutz der gewebten Morgendämmerung"] = {
446930,
},
["Treter der gewebten Morgendämmerung"] = {
446931,
},
["Handschuhe der gewebten Abenddämmerung"] = {
446932,
},
["Pantoffeln der gewebten Abenddämmerung"] = {
446933,
},
["Armschienen des warmen Sonnenaufgangs"] = {
446934,
457629,
},
["Armschienen des kühlen Sonnenuntergangs"] = {
446935,
455524,
},
["Geweihte Pantoffeln"] = {
446937,
},
["Geweihte Manschetten"] = {
446938,
},
["Geweihte Kordel"] = {
446939,
},
["Geweihter Umhang"] = {
446940,
},
["Geweihte Kapuze"] = {
446941,
},
["Geweihte Robe"] = {
446942,
},
["Geweihte Gamaschen"] = {
446943,
},
["Geweihter Mantel"] = {
446944,
},
["Geweihte Handschuhe"] = {
446945,
},
["Stoffpantoffeln des Pioniers"] = {
446955,
},
["Stoffmanschetten des Pioniers"] = {
446956,
},
["Perfektionierte Kordel des Pioniers"] = {
446957,
},
["Perfektionierter Umhang des Pioniers"] = {
446958,
},
["Perfektionierte Kapuze des Pioniers"] = {
446959,
},
["Stoffrobe des Pioniers"] = {
446960,
},
["Perfektionierte Gamaschen des Pioniers"] = {
446961,
},
["Perfektionierter Mantel des Pioniers"] = {
446962,
},
["Perfektionierte Handschuhe des Pioniers"] = {
446963,
},
["Weberstoffgärtnerhut"] = {
446964,
},
["Weberstoffanglermütze"] = {
446965,
},
["Weberstoffverzaubererhut"] = {
446966,
},
["Weberstoffschneiderumhang"] = {
446967,
},
["Weberstoffalchemistenrobe"] = {
446968,
},
["Weberstoffkochmütze"] = {
446969,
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
["Mantel des Schneiderfachmann"] = {
446975,
},
["Weberstofftasche"] = {
446976,
},
["Morgengespinstreagenzientasche"] = {
446977,
},
["Weberstoffreagenzientasche"] = {
446978,
},
["Dämmergespinsttasche"] = {
446979,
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
464590,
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
457666,
457667,
457669,
},
["Abenddämmerungsfadenfutter"] = {
446992,
457674,
457675,
457677,
457681,
},
["Konservierender Stickereifaden"] = {
446995,
},
["Helles Poliertuch"] = {
446996,
},
["Weberstoffstickereifaden"] = {
446997,
},
["Grobes Poliertuch"] = {
446998,
},
["Weberstoffzauberfaden"] = {
446999,
457624,
457625,
457626,
},
["Sonnenuntergangszauberfaden"] = {
447000,
457621,
457622,
457623,
},
["Tagesanbruchszauberfaden"] = {
447001,
457615,
457616,
457617,
457618,
457619,
457620,
},
["Weberstoffverband"] = {
447002,
462166,
},
["[DNT] Ausgazur Holding Gems"] = {
447004,
},
["Reins [DNT]"] = {
447006,
},
["Sanfter Blutpeitscher"] = {
447008,
},
["Nachthofwuchsling"] = {
447009,
},
["Geisterkappenbedrohung"] = {
447010,
},
["Pestknospe"] = {
447012,
},
["Junk [DNT]"] = {
447013,
},
["Chester"] = {
447016,
},
["[DNT] Advance Waiting Miner"] = {
447017,
},
["Gebrochene Mandibel"] = {
447018,
},
["Abgebrochener Anglerfisch"] = {
447020,
},
["[DNT] Miner Wait"] = {
447021,
},
["[DNT] Stop Waiting Miner"] = {
447022,
},
["Kobyss Chest (DNT)"] = {
447026,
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
["Beschwörer zum Reiten auf Sturmkrähe zwingen"] = {
447038,
453075,
462800,
},
["[DNT] Thunder Elemental Alpha"] = {
447039,
},
["[DNT]Lit up Candle"] = {
447045,
447048,
},
["Geheimzutat"] = {
447046,
447056,
447060,
447135,
447136,
447167,
447182,
447183,
},
["<DNT> Test"] = {
447052,
453293,
453295,
453297,
454580,
1245111,
},
["Gewaltige Kerze"] = {
447055,
},
["Qualmende Glutbiene"] = {
447057,
},
["Blutverheerendes Toxin"] = {
447062,
447070,
447071,
},
["Duell beginnen"] = {
447063,
447065,
464146,
464147,
},
["(DNT) Horde Embassy Movers"] = {
447064,
},
["Metwahnsinnig!"] = {
447072,
458830,
},
["Irdenenrüstung anlegen"] = {
447073,
447080,
447084,
447089,
447090,
447116,
447117,
447121,
447122,
447123,
447124,
447125,
447126,
},
["Zerschmetterte Felsen"] = {
447074,
447078,
},
["Start Conversation if Both Quests Accepted [DNT]"] = {
447079,
},
["Kehrt zu den Echoinseln zurück."] = {
447083,
},
["Holzwurzelkappe"] = {
447086,
},
["KCtP: Burial Stones Placed [DNT]"] = {
447087,
},
["NOT USED ANYMORE"] = {
447092,
},
["Gefräßiger Skarabäus"] = {
447093,
447097,
447134,
},
["Spionagekamera"] = {
447094,
449642,
449643,
},
["Abandon Vehicle [DNT]"] = {
447096,
447209,
448074,
1255173,
},
["KCtP: Barrowstone 1 Collected [DNT]"] = {
447098,
},
["KCtP: Barrowstone 2 Collected [DNT]"] = {
447100,
},
["KCtP: Barrowstone 3 Collected [DNT]"] = {
447101,
},
["KCtP: Barrowstone 4 Collected [DNT]"] = {
447102,
},
["Synergistischer Schritt (Stapelbar)"] = {
447114,
},
["Synergistischer Schritt (Auraskalierung)"] = {
447115,
},
["Synergistischer Schritt (Skalierung)"] = {
447118,
},
["Giftklumpen"] = {
447127,
447129,
447133,
1227458,
1300150,
},
["Sprießende Vegetation"] = {
447131,
447132,
},
["Kriegspheromone"] = {
447137,
},
["Pulverisierendes Anspringen"] = {
447139,
447141,
447145,
},
["[PH] Firebee Mount (Grey Skin, Silver Saddle)"] = {
447149,
},
["Gleitende Weidenbiene"] = {
447151,
},
["Räuberfäden"] = {
447153,
447165,
447170,
447175,
447178,
450192,
450195,
450213,
456526,
456529,
456531,
456537,
460687,
460693,
460694,
461821,
461822,
461983,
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
["Tagschattentrank der vielgliedrigen Stärke"] = {
447168,
},
["Todesmaske"] = {
447169,
448792,
449838,
464257,
},
["Alte Glühmilbe"] = {
447173,
},
["Todesumhang"] = {
447174,
463597,
1245824,
1250402,
1250403,
},
["Türkisfarbene Glühmilbe"] = {
447176,
},
["[DNT] Recitation Active"] = {
447179,
},
["Erstickende Stränge"] = {
447180,
},
["[PH] Firefly2 Mount (Purple)"] = {
447181,
},
["Wasserblaue Schwärmilbe"] = {
447185,
},
["<DNT> Citizen"] = {
447186,
447191,
447196,
447197,
447199,
},
["Leerenzerreißer"] = {
447187,
447202,
447205,
1281549,
1281550,
1281551,
},
["Nistende Schwärmilbe"] = {
447189,
},
["Schattenhafte Schwärmilbe"] = {
447190,
},
["[DNT] Cancel Recitation Auras - Demon"] = {
447192,
},
["[DNT] Cancel Recitation Auras"] = {
447193,
},
["Schwärmilbenhimmelsjäger"] = {
447195,
},
["[DNT] Test Stratholme Live-Side (Main Gate)"] = {
447198,
},
["Cosmetic Aura: Crab on Head [DNT]"] = {
447200,
},
["<DNT> Ping"] = {
447201,
1229366,
1237580,
1270922,
},
["Pheromone Aura - Visuals [DNT]"] = {
447212,
},
["Alunira"] = {
447213,
},
["[PH] Gryphon_Air_Mount (White Skin, Gold Saddle)"] = {
447214,
},
["Verstand zerfasern"] = {
447216,
451807,
},
["Bossbeschwörungszeremonie"] = {
447218,
447220,
},
["In the Clear [DNT]"] = {
447219,
},
["Weiter zuhören"] = {
447221,
},
["Start Conversation: Noblegarden - Spring Gatherer - Talking Heads [DNT]"] = {
447222,
},
["[DNT] Recitation Override"] = {
447225,
},
["See Treasures (DNT)"] = {
447229,
},
["Skardynbrut RP"] = {
447230,
451728,
},
["[DNT] Pause Recitation"] = {
447234,
},
["Lost Mosswool"] = {
447235,
447410,
447428,
448292,
},
["Heiliges Wort"] = {
447246,
},
["Hold Torch [DNT]"] = {
447248,
1304436,
},
["Auflösen in"] = {
447249,
1301414,
},
["[DNT] Summon Orweyna Q07b"] = {
447251,
447253,
},
["Abrechnung der Schmiede"] = {
447258,
},
["RP Chat Bubble [DNT]"] = {
447276,
470112,
470120,
470123,
},
["[DNT] Barrel Hat"] = {
447277,
},
["Creature Chest (DNT)"] = {
447305,
},
["Kobold Chest (DNT)"] = {
447306,
},
["Nerubian Chest (DNT)"] = {
447307,
},
["Arathor Chest (DNT)"] = {
447308,
},
["Schrott durchforsten"] = {
447310,
},
["Teile durchkramen"] = {
447311,
},
["Erfinden"] = {
447312,
},
["Erfindung zerlegen"] = {
447313,
},
["Gelehriger Brillanzbeschleuniger"] = {
447314,
},
["Übertakteter Ideengenerator"] = {
447315,
},
["Überladener Gedankenverstärker"] = {
447316,
},
["Gefährlicher Ablenkungsunterdrücker"] = {
447317,
},
["Explosive Armschienen"] = {
447318,
},
["Entlüftende Unterarmschienen"] = {
447319,
},
["Schwirrende Gelenkbänder"] = {
447320,
},
["Klirrende Manschetten"] = {
447321,
},
["Federgetriebene Bismutstoffschere"] = {
447322,
},
["Federgetriebene Aqiritstoffschere"] = {
447323,
},
["Bismuthirnwellenprojektor"] = {
447324,
},
["Aqirithirnwellenprojektor"] = {
447325,
},
["Bismutanglerfreund"] = {
447326,
},
["Aqiritanglerfreund"] = {
447327,
},
["Bismutklemme des Edelsteinschleifers"] = {
447328,
},
["Aqiritklemme des Edelsteinschleifers"] = {
447329,
},
["Kopfbedeckung des Bismutminenarbeiters"] = {
447330,
},
["Kopfbedeckung des Aqiritminenarbeiters"] = {
447331,
},
["Bismutbetriebenes Samophlang"] = {
447332,
},
["Aqiritbetriebenes Samophlang"] = {
447333,
},
["Bismutvorrat des Minenarbeiters"] = {
447334,
},
["Aqiritvorrat des Minenarbeiters"] = {
447335,
},
["Handvoll Bismutbolzen"] = {
447336,
},
["Launische Verdrahtung"] = {
447337,
},
["Gewundenes Getriebe"] = {
447338,
},
["Sicherheitsschalter"] = {
447339,
},
["Chaos-Chip"] = {
447340,
},
["Entropieverstärker"] = {
447341,
},
["Trankbombe der Geschwindigkeit"] = {
447342,
453040,
453051,
},
["Trankbombe der Erholung"] = {
447343,
453162,
453166,
},
["Trankbombe der Macht"] = {
447344,
453205,
453245,
},
["Tüftelei: Irdener Lieferbohrer"] = {
447350,
},
["Tüftelei: Herzsuchender Gesundheitsinjektor"] = {
447351,
},
["W.U.M.M.S. x2"] = {
447352,
},
["Gezacktes Zahnrad"] = {
447353,
},
["Übertaktetes Zahnrad"] = {
447354,
},
["Einwandfreies Zahnrad"] = {
447355,
},
["Einstellbares Zahnrad"] = {
447356,
},
["Rekalibrierter Sicherheitsschalter"] = {
447357,
},
["Schuldumleitungsgerät"] = {
447358,
454450,
454454,
},
["Komplizierter Sicherungskasten"] = {
447360,
454455,
},
["Beutel Taschengranaten"] = {
447361,
453503,
453508,
},
["Verstecktes Chaosmodul"] = {
447362,
},
["Energieumverteilungsleuchtfeuer"] = {
447363,
455147,
455157,
455227,
455228,
},
["Unwiderstehlicher roter Knopf"] = {
447364,
453949,
453959,
453964,
},
["Pausierender Pylon"] = {
447365,
452993,
453003,
},
["Algarischer Reparaturbot 11-O"] = {
447367,
453942,
},
["Tragbarer Berufsmöglichkeitenprojektor"] = {
447368,
},
["Defekte Rettungskapsel"] = {
447370,
452311,
},
["Filmlose Kamera"] = {
447371,
455023,
},
["Wurmlochgenerator: Khaz Algar"] = {
447372,
},
["Meuteverprügler 2-30"] = {
447373,
448186,
},
["Akolythenbrille"] = {
447375,
},
["Höhlenforscherbrille"] = {
447376,
},
["Fährtenleserbrille"] = {
447377,
},
["Gräberbrille"] = {
447378,
},
["4UT0-Z13L3R"] = {
447379,
},
["Fataler Alptraum"] = {
447380,
447381,
447382,
447383,
462434,
462435,
},
["[DNT] Resting Miner Kill Credit"] = {
447384,
},
["Summon Goblin (DNT)"] = {
447387,
},
["Goblin Vignette Chest (DNT)"] = {
447388,
},
["7 Glückswürfel"] = {
447389,
},
["Renos zufällige Reaktionen"] = {
447393,
},
["[DNT] Cosmetic - Excavate Mind"] = {
447394,
},
["(DNT) Kill Credit: Alliance  Banner Placed"] = {
447398,
},
["Wachschwarm"] = {
447399,
},
["Seuchenschlund"] = {
447400,
447404,
},
["[DNT]Slime Propagation"] = {
447402,
448037,
},
["Brutaler Himmelsschinder"] = {
447405,
449325,
},
["[DNT] Test Dire Maul East"] = {
447407,
},
["Perlmuttgoblinwellenschredder"] = {
447413,
},
["[DNT] Cosmetic - Grimweave Cage"] = {
447414,
},
["[DNT]Slime Adherence"] = {
447416,
},
["Schleimkleber"] = {
447417,
448034,
448038,
448080,
},
["Diagnosescan"] = {
447418,
},
["Scan Visual Test"] = {
447420,
},
["Wasserbecken - persönlichen Boss beschwören"] = {
447421,
},
["Wasserbecken - Nahkämpfer beschwören"] = {
447422,
},
["Wasserbecken - Fernkämpfer beschwören"] = {
447423,
},
["Wasserbecken - Zauberwirker beschwören"] = {
447424,
},
["[DNT] Kill Credit - Pheromones"] = {
447430,
},
["[DNT] Kill Credit - Broken Flask"] = {
447432,
},
["[DNT] Remove Item - Broken Venom Flask"] = {
447437,
},
["[DNT] Remove Item - Pheromones"] = {
447438,
},
["(DNT) Kill Credit: Alliance  Decorations Placed"] = {
447442,
},
["Entropischer Riss"] = {
447444,
447445,
447448,
450193,
459314,
},
["Kirschblütenspur"] = {
447446,
},
["[DNT] Kill Credit Scanner 1"] = {
447449,
},
["[DNT] Kill Credit Scanner 2"] = {
447450,
},
["[DNT] Kill Credit Scanner 3 Containment Break"] = {
447451,
},
["[DNT] Cosmetic - Nerubian - Channel Webbing Effect - ChannelDirected from Flyer"] = {
447453,
},
["Schrei der Brutmutter"] = {
447458,
},
["Lähmende Wellen"] = {
447462,
447492,
447529,
451607,
452086,
},
["[PH] MoleMount (Pink Skin, Blue Saddle, Teeth Rodent, Nose Large Pointed)"] = {
447466,
},
["Ensemble: Schwarze Tropenbadebekleidung"] = {
447468,
},
["[DNT]Strength Potion Override"] = {
447470,
},
["Kognitionsscan"] = {
447473,
},
["Eindämmungsprogramm"] = {
447474,
},
["(DNT) Alliance Embassy Movers"] = {
447476,
},
["Auf die Tiefen eingestimmt"] = {
447479,
447489,
447904,
448241,
448242,
},
["[DNT] Containment Knockback - Cancel Vehicles"] = {
447481,
},
["[DNT] Play Scene 01"] = {
447484,
},
["[DNT] Cancel Play Scene 01"] = {
447488,
448523,
472979,
1217018,
},
["<DNT> Fade to Black"] = {
447494,
1300210,
1300331,
},
["Flüchtiger Säurespritzer"] = {
447495,
},
["Erweckungsscan"] = {
447497,
},
["Gefährliche Lüfte"] = {
447498,
456486,
1234707,
1320787,
},
["Kobaltramolith"] = {
447499,
},
["Nekrotischer Brand"] = {
447500,
1277777,
},
["Granitramolith"] = {
447501,
},
["Alabastersteinstürmer"] = {
447502,
},
["Felsensteinstürmer"] = {
447503,
},
["Geschweift"] = {
447506,
},
["Sextanten tragen"] = {
447512,
},
["Dummy Area Aura 2"] = {
447514,
},
["[DNT] Summon: Haimaz"] = {
447515,
},
["[DNT] Maintain Summon: Haimaz"] = {
447516,
},
["Küste - Nahkämpfer beschwören"] = {
447517,
},
["[DNT] Activate Scanner"] = {
447518,
},
["[DNT] Grimlurk Slain Ping"] = {
447520,
},
["Küste - Fernkämpfer beschwören"] = {
447522,
},
["Küste - Zauberwirker beschwören"] = {
447523,
},
["Küste - persönlichen Boss beschwören"] = {
447526,
},
["[DNT] Deactivate Scanner"] = {
447536,
},
["[DNT] Unseeming Shift - 5 Stacks"] = {
447541,
447543,
457268,
},
["[DNT] Destroy Extractor"] = {
447542,
},
["[DNT] Name Override: Haimaz"] = {
447552,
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
["Healing"] = {
447574,
},
["Spotlight for Memory RP [DNT]"] = {
447575,
469015,
},
["Cancel RP and everything [DNT]"] = {
447576,
},
["Bollwerk des Schwarzen Ochsen"] = {
447592,
447593,
447594,
447595,
447596,
447597,
447598,
447599,
},
["Kah, König der Tiefen"] = {
447867,
},
["Algarische Inschriftenkundeabhandlung"] = {
447868,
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
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
