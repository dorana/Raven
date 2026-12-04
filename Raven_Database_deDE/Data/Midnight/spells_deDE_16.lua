local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "deDE" then return end

local spells = {
["Abrisswurf"] = {
384110,
394354,
},
["Die Messschieber des Kartografen"] = {
384112,
},
["Präzisionsexplosion"] = {
384114,
},
["Mäßiges Murmeln"] = {
384116,
},
["[DNT] Attack"] = {
384123,
384188,
384189,
429624,
1253695,
1253701,
1266152,
1266155,
1266156,
1266164,
1266189,
1287921,
},
["Bis an die Zähne gewappnet"] = {
384124,
},
["Präzisionswiederherstellung"] = {
384126,
},
["[DNT] Detect Scorchling"] = {
384127,
},
["Gespenstische Explosion"] = {
384128,
},
["Geflügelter Eifer"] = {
384130,
},
["Überwältigende Energie"] = {
384132,
384625,
},
["[DNT] Timeline: Primalist RP"] = {
384133,
},
["Interagieren (abgerichtetes Magmammut beschwören)"] = {
384137,
},
["[DNT] Despawn Clones - 1"] = {
384142,
},
["Überquellender Mahlstrom"] = {
384143,
384669,
410681,
},
["Fokussierter Mahlstrom"] = {
384146,
},
["Phase Blocker For Walk Back to Original Position [DNT]"] = {
384147,
},
["Wütender Mahlstrom"] = {
384149,
},
["Klone verschwinden lassen"] = {
384155,
425859,
448260,
458807,
464572,
472757,
1230703,
},
["Mentorschaft der Shikaar: Tempo"] = {
384156,
},
["Partikel des Einäscherns"] = {
384158,
384161,
},
["Mentorschaft der Shikaar: Kritischer Trefferwert"] = {
384159,
},
["Wille des Scharfrichters"] = {
384162,
384173,
406937,
406940,
},
["Atem der Ebenen"] = {
384163,
},
["Create Conversation - Spawn Crabs [DNT]"] = {
384164,
},
["Gunst der Ebenen"] = {
384165,
},
["Scene Transition (DNT)"] = {
384167,
},
["Mentorschaft der Shikaar: Vielseitigkeit"] = {
384168,
},
["Mentorschaft der Shikaar: Meisterschaft"] = {
384169,
},
["[DNT]Refti Run Away"] = {
384170,
},
["Gegenstand erstellen: Dämpfe"] = {
384171,
},
["Erdzorn"] = {
384172,
387864,
388292,
},
["Holding Cooked Meat [DNT]"] = {
384175,
},
["[DNT] Channel Arcane Beam"] = {
384180,
384439,
389643,
},
["Peppers Name Override [DNT]"] = {
384181,
},
["Läuternde Lüfte"] = {
384182,
384281,
384282,
384285,
385440,
},
["Winde der Abwehr"] = {
384183,
387081,
},
["Geschwinde Winde"] = {
384184,
387080,
},
["[DNT] Channel Staff"] = {
384190,
},
["Pfeilspitze der Shikaarjägerin"] = {
384191,
},
["Vantusrune: Eranog"] = {
384192,
384195,
384200,
384201,
384202,
384203,
},
["Fertigkeit der Shikaarjägerin"] = {
384193,
},
["Glutblitz"] = {
384194,
384197,
434360,
434362,
434363,
1305860,
},
["Channel: Read Floating Book (Dragon) (BronzeFX) [DNT]"] = {
384196,
409191,
},
["Ping Dracthyr (DNT)"] = {
384204,
},
["Vantusrune: Terros"] = {
384205,
384206,
384207,
384208,
384209,
384210,
},
["Vantusrune: Der Primalistenrat"] = {
384211,
384212,
384213,
384215,
384216,
},
["Vantusrune: Amirdrassil"] = {
384214,
425358,
},
["Vantusrune: Sennarth, der kalte Atem"] = {
384217,
384218,
384219,
384220,
384221,
384222,
},
["Vantusrune: Dathea, die Aufgestiegene"] = {
384224,
384225,
384226,
384227,
384228,
384229,
},
["Vantusrune: Bruthüterin Diurna"] = {
384230,
384231,
384232,
384233,
384234,
384235,
},
["Vantusrune: Kurog Grimmtotem"] = {
384236,
384237,
384238,
384239,
384240,
384241,
},
["Vantusrune: Raszageth"] = {
384242,
384243,
384244,
384245,
384246,
384247,
},
["10.0 Sound Effect Aura 1 - Strangle - Vehicle Test"] = {
384254,
},
["Talente ändern"] = {
384255,
},
["Magmatopf"] = {
384256,
},
["Kernfragment greifen"] = {
384259,
},
["Schubknopf aktivieren"] = {
384263,
},
["Geerdete Schaltkreise"] = {
384266,
395598,
395599,
395600,
},
["Smaragdgrüner Gram"] = {
384270,
},
["Zurück zur Statue teleportieren"] = {
384274,
400326,
},
["[DNT] Cancel Emerald Grief"] = {
384275,
},
["Kaskadierende Macht"] = {
384276,
},
["Kernfragment"] = {
384278,
},
["Stärkendes Pulver"] = {
384280,
},
["[DNT] Dead - Resurrect Aura"] = {
384283,
434445,
},
["[DNT] Arcane Stack Aura"] = {
384288,
},
["Smorfs Hinterhalt"] = {
384290,
},
["Alphasturmstoß"] = {
384291,
},
["Sikis Hinterhalt"] = {
384294,
},
["Blitzerfüllter Stoß"] = {
384296,
},
["Vorräte abliefern"] = {
384297,
384328,
384402,
},
["Zen-Ansturm"] = {
384299,
384301,
384387,
384429,
384504,
384570,
},
["Barfs Hinterhalt"] = {
384302,
384325,
386168,
},
["Mini Pet Heart [DNT]"] = {
384303,
},
["Schwarzer Feuerflieger"] = {
384310,
384313,
},
["Bronzener Feuerflieger"] = {
384311,
384314,
},
["[DNT] Rejuvenation"] = {
384322,
},
["Schnecke rollen"] = {
384323,
384407,
},
["Projection Activates (Cosmetic)"] = {
384324,
385785,
},
["[DNT]Water Elemental Channel Titan Temple"] = {
384326,
},
["Letzte Woge"] = {
384329,
384332,
384333,
},
["Fische an Land, Instakill"] = {
384330,
},
["Smoky poof - area vfx [DNT]"] = {
384334,
},
["No NPC Damage Below Override Points% - Test (ERR)"] = {
384335,
},
["Tüfteleischmelzsicherungen"] = {
384338,
},
["OnLunkerr Handler (Harpooned Cosmetic!)"] = {
384339,
},
["Witness Rellen [DNT]"] = {
384342,
384563,
384589,
},
["[DNT]Water  Elementals Throwing Things"] = {
384344,
},
["[DNT] Cauldron Vis"] = {
384345,
},
["Elementarwaffen"] = {
384355,
408390,
},
["[DNT] Time-Crazed"] = {
384381,
},
["Ich glaub, mich laust die Ratte!"] = {
384383,
},
["Mini-Missgeschick"] = {
384384,
},
["Eisiger Hieb"] = {
384385,
},
["Aura Required [DNT]"] = {
384386,
392824,
446633,
},
["Beobachtet Rellen"] = {
384389,
384564,
384588,
},
["Bogenlichtstromstoß"] = {
384393,
},
["Batterie entfernen"] = {
384394,
384399,
},
["Cancel - Aura Required [DNT]"] = {
384395,
},
["[DNT] Crafting a card"] = {
384398,
},
["Instabile Zutaten"] = {
384401,
},
["Urzeitlicher Mahlstrom"] = {
384405,
},
["Attack2H>CombatWound [DNT]"] = {
384408,
},
["Sparring-Aura: Angriff2H/1H/Wunde/Ausweichen"] = {
384409,
},
["Eat Cooked Meat [DNT]"] = {
384410,
384432,
1217200,
},
["Statikzuwachs"] = {
384411,
384437,
},
["Kill Credit: Energy Captured"] = {
384413,
},
["[DNT] Dismount"] = {
384417,
400324,
434864,
},
["Gegenstand erstellen: Energiegeladene Flasche"] = {
384420,
},
["[UNUSED] Blaze of Glory"] = {
384431,
384433,
},
["Wirbelwindwein"] = {
384435,
},
["Channel: Read Floating Book (Dragon) (BlueFX) [DNT]"] = {
384436,
},
["[DNT] Cauldron Vis - Cleansed"] = {
384440,
},
["Thorims Anrufung"] = {
384444,
1219461,
},
["Abstammung des Hexendoktors"] = {
384447,
},
["Burning - Periodic Damage [DNT]"] = {
384453,
},
["Stehen und angeln"] = {
384458,
},
["Vertrag: Tuskarr"] = {
384459,
384460,
384461,
},
["Vertrag: Zentauren"] = {
384465,
384466,
384467,
},
["Geschmolzene Borsten"] = {
384471,
392218,
},
["Ermächtigende Blase"] = {
384475,
},
["Barrierenverstärkung"] = {
384478,
},
["Geschichte von Tapionnuq erneut durchleben"] = {
384480,
},
["[DNT] Periodic WS Check"] = {
384482,
386917,
388030,
},
["Majordomus Selistra"] = {
384483,
},
["Cosmetic Spear Stack"] = {
384484,
384488,
},
["Kaugummischuhe"] = {
384485,
},
["Federgelagertes Kondensatorgehäuse"] = {
384489,
384491,
},
["Khanenkampf"] = {
384497,
},
["Just JumpCharged"] = {
384500,
},
["[DNT] Ghost Disappear"] = {
384502,
},
["[DNT] Ping Celormu 4"] = {
384505,
418285,
},
["[DNT] Ballista Checked"] = {
384506,
},
["Goldwolke"] = {
384509,
},
["Urflamme"] = {
384511,
384514,
384523,
397114,
},
["Hold Bucket [DNT]"] = {
384513,
},
["Quest Accept: Cover [DNT]"] = {
384517,
437058,
},
["[DNT] Backup Teleport Item"] = {
384521,
443279,
},
["Segen von Ohn'ahra"] = {
384522,
},
["Titanenfaust"] = {
384524,
},
["Erklärt Euch"] = {
384525,
384526,
384527,
},
["Segen des Behüters"] = {
384532,
384560,
},
["Kuscheln"] = {
384533,
397575,
},
["Kilpi füttern"] = {
384538,
},
["Taivans Trompete"] = {
384539,
},
["Poolpony tragen"] = {
384540,
},
["Kilpi beschwören"] = {
384541,
},
["[DNT] Become Teera"] = {
384542,
},
["Flauschiges Fell"] = {
384543,
},
["Rückstoß durch Ziegenkopfstoß"] = {
384545,
},
["Wirken erzwingen: Ziegenkopfstoß"] = {
384546,
},
["Meeresfrüchte für Kilpi"] = {
384549,
},
["[DNT] Maintain Summon Teera Vehicle"] = {
384551,
},
["[DNT]Cancel Sack Carrying Aura"] = {
384556,
},
["Bonuskonfiguration zum Drachenreiten erstellen"] = {
384557,
},
["[DND] Banner Planted Credit"] = {
384559,
},
["Selbstfütterung"] = {
384561,
},
["[DNT] Forge Inspection"] = {
384562,
},
["Vielseitigkeit des Drachenverwüsters"] = {
384565,
},
["[DNT]Sit Ground and Cheer"] = {
384567,
},
["Territoriales Brüllen"] = {
384571,
},
["[DNT]Cancel Bottle Drinking Aura"] = {
384572,
},
["Channel: Look Through Spyglass (Undead Female) [DNT]"] = {
384573,
},
["Seeungeheuer beschwören"] = {
384574,
},
["Periodic Damage - Generic [DNT]"] = {
384576,
},
["[DNT] Near the Dim Forge"] = {
384578,
},
["Tödliche Windstöße"] = {
384580,
384584,
384650,
384654,
},
["Dummy ping [DNT]"] = {
384582,
384593,
386358,
401259,
},
["Unumstößliche Entschlossenheit"] = {
384583,
384986,
},
["Greet Kilpi [DND]"] = {
384586,
},
["Hammer der Djaradin"] = {
384587,
},
["[DND] Summon Planted Banner"] = {
384592,
},
["Blut der Khanswache"] = {
384594,
384598,
384605,
},
["Antimagische Bombe"] = {
384595,
384596,
384601,
},
["Ready [DNT]"] = {
384600,
},
["[DNT]Earth Elemental Channel Titan Temple"] = {
384602,
},
["Channel: Carry Explorers Supplies (Crate,Barrel,Jug,Scrolls) [DNT]"] = {
384603,
},
["Schnecke tragen"] = {
384606,
},
["Tier 1 Rank Testing (DNT)"] = {
384609,
},
["Conversation: Wrathion Getting Ready [DNT]"] = {
384610,
},
["Wundersamer Gelehrter"] = {
384612,
},
["Verzierte Drachenstatue"] = {
384614,
384618,
},
["Temporaler Rückschlag"] = {
384617,
},
["Channel: Water Spout and Earth Spikes [DNT]"] = {
384619,
},
["Quakende Attacke"] = {
384621,
},
["Schmiedestampfen"] = {
384623,
},
["Welpling streicheln"] = {
384627,
},
["Alphas Befehl"] = {
384629,
},
["Ruf der Herrin"] = {
384633,
384638,
},
["Schoten verbrauchen"] = {
384636,
},
["Geschwindigkeitsbereich durch 'Trampelnde Hufe'"] = {
384639,
},
["Kyrakkas sengende Glut"] = {
384649,
},
["Übernatürlich"] = {
384658,
},
["Nebel des Verfalls"] = {
384659,
},
["Lähmende Kraft"] = {
384660,
384677,
},
["Granyths robuste Schuppe"] = {
384661,
433000,
434064,
434270,
},
["Geschmiedeter Zorn"] = {
384662,
384663,
},
["Berserker: Raserei"] = {
384668,
},
["[DNT] Cosmetic - Sleep Zzz"] = {
384670,
1236801,
1236823,
},
["Berserker: Dschungelpirscher"] = {
384671,
},
["Grassierende Fäulnis"] = {
384672,
384673,
},
["Belongings Acquired [DNT]"] = {
384676,
},
["Totem Acquired [DNT]"] = {
384681,
},
["Drakoniumvorkommen"] = {
384688,
},
["Geschmolzenes Drakoniumvorkommen"] = {
384690,
},
["Serevitvorkommen"] = {
384692,
},
["Reiches Drakoniumvorkommen"] = {
384693,
},
["Schmiedekunstspezialisierung erlernt"] = {
384695,
},
["Kristallines Brüllen"] = {
384696,
384697,
384699,
},
["Alchemiespezialisierung erlernt"] = {
384700,
},
["Verzauberkunstspezialisierung erlernt"] = {
384701,
},
["Ingenieurskunstspezialisierung erlernt"] = {
384702,
},
["Kräuterkundespezialisierung erlernt"] = {
384703,
},
["Juwelierskunstspezialisierung erlernt"] = {
384705,
},
["Kürschnereispezialisierung erlernt"] = {
384708,
},
["Schneidereispezialisierung erlernt"] = {
384709,
},
["Illusorischer Zauberschild"] = {
384710,
},
["Illusionäre Zauberschriftrolle: Magmageschoss"] = {
384711,
},
["[DNT] Check Summon Artisan's Courier"] = {
384712,
},
["[DNT] Summon Lava Snail"] = {
384714,
440027,
},
["Mit Federn bedeckt"] = {
384715,
384920,
386950,
399338,
399340,
399341,
},
["[DNT] Summon Magma Pot"] = {
384718,
},
["[DNT] Summon Hammer"] = {
384719,
},
["[DNT] Alchemy Spec Point Mentor"] = {
384722,
},
["Sturmgegner beschwören"] = {
384727,
384729,
},
["Ungewöhnlich, benennt mich um"] = {
384731,
},
["Gewöhnlich, benennt mich um"] = {
384732,
},
["Episch, benennt mich um"] = {
384733,
},
["Smoky poof - Self [DNT]"] = {
384734,
},
["[DNT] Ping Boss"] = {
384737,
412759,
},
["Kraftvoller Wind"] = {
384744,
},
["Vorwärtsschubdüsen"] = {
384745,
},
["[DNT] Blacksmith Spec Point Mentor"] = {
384746,
},
["[DNT] Enchanting Spec Point Mentor"] = {
384747,
},
["[DNT] Engineering Spec Point Mentor"] = {
384748,
},
["[DNT] Herbalism Spec Point Mentor"] = {
384749,
},
["[DNT] Inscription Spec Point Mentor"] = {
384750,
},
["[DNT] Jewelcrafting Spec Point Mentor"] = {
384751,
},
["[DNT] Leatherworking Spec Point Mentor"] = {
384753,
},
["[DNT] Mining Spec Point Mentor"] = {
384754,
},
["[DNT] Skinning Spec Point Mentor"] = {
384755,
},
["[DNT] Tailoring Spec Point Mentor"] = {
384756,
},
["Donnerufer beschwören"] = {
384757,
},
["Fokussierte Stöße"] = {
384760,
},
["[DNT] Mirror Image"] = {
384762,
427424,
1217313,
},
["Gespiegelt"] = {
384763,
384807,
},
["Quaken"] = {
384766,
384767,
},
["Weggeworfenes Spielzeug tragen"] = {
384769,
},
["Weggeworfenes Spielzeug fallenlassen"] = {
384770,
},
["Wild Arcana Summon (DNT)"] = {
384771,
384772,
},
["Bei Tod: Zufallseffekt von 'Wilde Magie'"] = {
384774,
},
["Kesselforscher"] = {
384785,
384786,
384788,
},
["Dunkelmondkarten sammeln"] = {
384787,
},
["Rasiermesserscharfe Pfeilsplitter"] = {
384790,
385638,
388998,
},
["Gekonnter Beschuss"] = {
384791,
388909,
400456,
},
["Death - instant - self [DNT]"] = {
384793,
},
["Überraschungsseidenraupe"] = {
384794,
},
["[DND] Summon Enchanted Debris"] = {
384795,
},
["Vermeidung des Jägers"] = {
384799,
},
["Trommel reparieren"] = {
384800,
384814,
},
["Resonanzschlüssel"] = {
384802,
},
["[DNT] Ping Soldier to Attack"] = {
384805,
},
["Alchemistenschatz stoßen"] = {
384806,
},
["Wächterwind"] = {
384808,
385753,
},
["Siegel der Wohltätigkeit"] = {
384810,
384815,
},
["[DNT] Humming Crystal 01"] = {
384811,
},
["[DNT] Humming Crystal 02"] = {
384812,
},
["[DNT] Humming Crystal 03"] = {
384813,
},
["Mit dem Essen spielen"] = {
384816,
},
["Lasst mit Euch spielen"] = {
384817,
},
["Zusammenhänge erkennen"] = {
384818,
},
["Slime Chest [DNT]"] = {
384819,
},
["Darkmoon Card Credit"] = {
384822,
},
["Barmherzigkeit des Himmelsreiters"] = {
384824,
388376,
},
["Katzenminze werfen"] = {
384825,
},
["[DND] Summon Faintly Enchanted Remains"] = {
384826,
},
["Hyänen rufen"] = {
384827,
384929,
385435,
394536,
394540,
},
["[DND] Crystal Visual"] = {
384833,
},
["Cosmetic Flavor[DNT]"] = {
384835,
1234759,
},
["[DNT] Aura - Rocket Base"] = {
384836,
},
["Vergrößertes Jungtier beschwören"] = {
384843,
},
["Spawn Chest [DNT]"] = {
384844,
384846,
390291,
397073,
397074,
401404,
},
["[DNT]Slimed Cub Effect"] = {
384845,
},
["Endloses Säckchen der Archäologischen Akademie"] = {
384849,
},
["Fischklatscher!"] = {
384853,
384854,
},
["[DND] Enchanted"] = {
384856,
},
["[DNT] Curious Glyph. Remove Item and Cancel Aura (MJS)"] = {
384857,
},
["Kugelbeschuss"] = {
384858,
384859,
384860,
},
["Illusionspergament: Liebeszauber"] = {
384869,
},
["Weiches violettes Kissen"] = {
384870,
},
["Dünnes Kissen der Archäologischen Akademie"] = {
384871,
},
["Kleines dreieckiges Kissen"] = {
384872,
},
["Graues Marmoni"] = {
384874,
},
["Banner der Forscherliga"] = {
384875,
},
["Banner der Archäologischen Akademie"] = {
384876,
},
["Ensemble: Stoffrüstung des renommierten Forschers"] = {
384877,
},
["Ensemble: Lederrüstung des renommierten Forschers"] = {
384878,
},
["Ensemble: Kettenrüstung des renommierten Forschers"] = {
384879,
},
["Ensemble: Plattenrüstung des renommierten Forschers"] = {
384880,
},
["Totem der Sturmwoge"] = {
384881,
384888,
386427,
},
["Sturmwogenblitz"] = {
384882,
384883,
},
["Overcharged Tesla Coil Active [DND]"] = {
384884,
},
["Stromdraht durchschneiden"] = {
384885,
384886,
384887,
},
["Totem aufstellen"] = {
384889,
400932,
408697,
},
["Schuldschein"] = {
384890,
},
["Täuschend echte Überbrückungskabel"] = {
384893,
384895,
384902,
384903,
447366,
},
["Galoppschuss"] = {
384896,
384898,
384900,
},
["Siegel der Gnade"] = {
384897,
384906,
},
["Knochenbolzensalve"] = {
384899,
},
["Create Book [DNT]"] = {
384912,
404486,
},
["Nesingwary Conversation Trigger [DNT]"] = {
384915,
},
["Ersticken I"] = {
384923,
},
["Ersticken II"] = {
384925,
},
["Fyrakk gefangen"] = {
384928,
},
["[DND] Banner Target"] = {
384932,
},
["Ersticken I aufheben"] = {
384934,
},
["Fallschreiter beschwören, Selbst zurücksetzen"] = {
384937,
},
["Gekontert"] = {
384938,
391956,
},
["Ersticken II aufheben"] = {
384939,
},
["Erblühende Wahrsagung"] = {
384948,
},
["Ruhige Wahrsagung"] = {
384949,
},
["Slime Spawn Aura (Dummy)"] = {
384950,
},
["Slime Spawn Aura Remove Stack (Dummy)"] = {
384951,
},
["Drachentaxi zum Thron"] = {
384954,
392402,
},
["Grünen Drachen beschwören"] = {
384955,
},
["[DNT] Crates Visual"] = {
384956,
},
["Miasmasamen"] = {
384957,
384962,
395247,
395249,
},
["[DNT] Attach Rope to Hornswog"] = {
384959,
},
["Wächtervorquin"] = {
384963,
},
["Federn zerzausen"] = {
384967,
},
["Rückstoß durch 'Federn zerzausen'"] = {
384968,
},
["Donnernde Worte"] = {
384969,
},
["Duftendes Fleisch"] = {
384970,
},
["[DNT] Trigger Ruriq to Despawn"] = {
384983,
},
["Conversation Cleanup [DNT]"] = {
384985,
},
["Bronzenen Drachen beschwören"] = {
384990,
},
["Grauenhafter Blick"] = {
384993,
},
["Gute Suppe"] = {
384998,
},
["Mit Frost erfüllt"] = {
385001,
},
["Entschlossenheit geprüft"] = {
385002,
},
["Mit Erde erfüllt"] = {
385004,
},
["Beschleunigte Heilung"] = {
385015,
},
["Near Garden Water [DNT]"] = {
385018,
},
["Mechanische Geschwindigkeit"] = {
385030,
},
["Windschuss"] = {
385031,
},
["Abklingzeiten abschließen"] = {
385034,
417703,
},
["Azurermächtigung"] = {
385035,
},
["Aura Barrier (DNT)"] = {
385040,
},
["Mit Verfall erfüllt"] = {
385048,
},
["Mit titanischer Energie erfüllt"] = {
385049,
},
["Cosmetic [DNT]"] = {
385050,
418267,
472254,
472256,
1215839,
1239429,
},
["Permanent Feign Death (Cosmetic Only, Sleep Anim) [DNT]"] = {
385057,
},
["Odyns Zorn, Schildhand"] = {
385061,
},
["Brennender Ehrgeiz"] = {
385063,
},
["Blitzverheerung"] = {
385064,
385065,
387623,
388115,
391940,
},
["Frost-zu-Erde-Sprungangriff"] = {
385066,
},
["Erde-zu-Frost-Sprungangriff"] = {
385067,
},
["Welpling behandeln"] = {
385070,
},
["Im Lager geschult"] = {
385071,
},
["Umweltemulator beschwören"] = {
385085,
},
["Friedlichen Tag aufrechterhalten"] = {
385087,
},
["Arkaner Bildmodus"] = {
385089,
},
["Friedlicher Tag"] = {
385091,
452656,
},
["Tuskarrtotem beschwören - nur Ton"] = {
385094,
397396,
},
["Arkanes S.E.L.F.I.E."] = {
385095,
},
["Windstoßkugel"] = {
385096,
},
["Donnernde Nachbeben"] = {
385099,
},
["[DNT] Lava Beam"] = {
385101,
396755,
},
["Gerät treten"] = {
385105,
},
["Schwarzen Drachen beschwören"] = {
385107,
},
["Schröpfende Saat"] = {
385108,
},
["Bebende Spitze"] = {
385109,
385124,
385158,
395242,
},
["Eagle Carrying Duckling [DNT]"] = {
385110,
},
["Teufelssturm aufrechterhalten"] = {
385112,
},
["Toluiqi beschwören"] = {
385113,
385114,
},
["Majestätischer gepanzerter Vorquin"] = {
385115,
},
["Seidene Überraschung"] = {
385116,
},
["[DNT] Ping Image"] = {
385117,
},
["[DNT] Proc Combat Ping Image"] = {
385118,
},
["Gespiegeltes Bild"] = {
385119,
},
["Arkanluft"] = {
385121,
},
["Ruhiger Wirbelsturm"] = {
385123,
},
["Ruhigen Wirbelsturm aufrechterhalten"] = {
385128,
},
["Siegel der Ordnung"] = {
385129,
},
["Gepanzerter Vorquinleyschreiter"] = {
385131,
},
["Arcane Air Area Trigger (DNT)"] = {
385132,
},
["Schneller gepanzerter Vorquin"] = {
385134,
},
["Eiskrone aufrechterhalten"] = {
385136,
},
["Schieferatem"] = {
385137,
},
["Uralter Drachenwebrahmen"] = {
385139,
385150,
},
["Schneeballwurf"] = {
385143,
},
["Bebende Spitzen"] = {
385147,
},
["Brennenden Himmel aufrechterhalten"] = {
385152,
},
["Knisternder Vortex"] = {
385153,
385159,
385267,
},
["Wirbelnden Nether aufrechterhalten"] = {
385162,
},
["Seal of the Crusader [NYI]"] = {
385165,
},
["Ewiger Frost"] = {
385167,
},
["[DNT] Summon Warden"] = {
385175,
},
["Ancient Dragonweave Loom Credit"] = {
385180,
},
["Überwältigendes Quaken"] = {
385181,
385187,
},
["Gewölbe der Inkarnationen"] = {
385182,
},
["Teeservice tragen"] = {
385184,
1232522,
},
["Zum Feuern aufrufen"] = {
385191,
},
["Verwelkende Fäulnisnova"] = {
385194,
},
["Schneeballrückstoß"] = {
385195,
},
["Noch nicht implementiert"] = {
385196,
},
["Materialliste für die Bummthyrrakete"] = {
385201,
},
["Geflüster der Tiefe"] = {
385210,
385220,
385221,
385301,
385673,
456595,
458863,
},
["Flüstern des Schicksals"] = {
385213,
385219,
385222,
385358,
385664,
1224793,
1224799,
1224808,
1224811,
1224813,
1224823,
1225215,
1228379,
1228480,
1236913,
1237187,
1240879,
1249985,
},
["Flüstern des Chaos"] = {
385214,
385218,
385223,
385663,
},
["Flüstern der Wut"] = {
385216,
385217,
385658,
},
["[DNT] Trigger Lava Beam"] = {
385224,
385287,
385288,
},
["Berührung der Wut"] = {
385225,
385370,
},
["Lava Spray [DNT]"] = {
385226,
},
["[DNT] Rising Tempest Spawn"] = {
385227,
},
["[DNT] Kill Credit: Brawl Complete"] = {
385230,
},
["[DNT] Kill Credit (Flowery 2)"] = {
385231,
},
["On Death Effect (Cosmetic)"] = {
385232,
},
["[DNT] Always Sheathed"] = {
385235,
},
["[DNT] Respawn Geode"] = {
385236,
},
["Initialstoß der rauschenden Winde"] = {
385237,
},
["Flugpunkt: Die Obsidianzitadelle"] = {
385238,
},
["placeholder"] = {
385240,
},
["[DNT] Summon Wraith"] = {
385241,
},
["[DNT] Teleport FROM Seat of the Aspects"] = {
385242,
},
["Tafel tragen"] = {
385244,
406947,
},
["Fixieren des knisternden Vortex"] = {
385245,
},
["[DNT] Despawn Geode"] = {
385259,
},
["Überlassener Ohunaaufklärer"] = {
385260,
},
["Dämmerschwingenohuna"] = {
385262,
},
["Geladener Angriff"] = {
385263,
385264,
},
["Zenetküken"] = {
385266,
},
["[DNT] Lava Beam Counter"] = {
385268,
385278,
385279,
},
["Betäubung durch Luft-Crescendo"] = {
385269,
},
["Brechendes Beben"] = {
385270,
385280,
385284,
385355,
386680,
},
["[DNT] Respawn Counter"] = {
385271,
},
["[DNT] Kill Credit (Flowery)"] = {
385272,
},
["Podiumschiffre"] = {
385274,
},
["Explosives Fass tragen"] = {
385289,
},
["Magischer Schneeschlitten"] = {
385297,
385298,
},
["Item Purchase Credit [DNT]"] = {
385299,
},
["Gezahnte Falle"] = {
385302,
385303,
},
["Ausrüstung umfertigen"] = {
385304,
389190,
389191,
389192,
389193,
389194,
389195,
389196,
425136,
425137,
425138,
425139,
425140,
425142,
425143,
434019,
471040,
471041,
471042,
471043,
471044,
471045,
471046,
471047,
},
["Create Fabric Scrap Conversation 2 [DNT]"] = {
385306,
},
["Create Fabric Scrap Conversation 3 [DNT]"] = {
385307,
},
["Heftige Woge"] = {
385329,
},
["Detonating Crystal Near Death Cosmetic"] = {
385332,
},
["Expeditionszelt der Drachenschuppenexpedition aufschlagen"] = {
385333,
},
["Stealth Trigger (DNT)"] = {
385334,
},
["Arkane Verstohlenheit"] = {
385335,
},
["Platz für Nachtisch"] = {
385336,
},
["Nachtisch herbeizaubern"] = {
385337,
},
["Arkane Furcht"] = {
385341,
},
["Arkanes Stampfen"] = {
385344,
},
["[DNT] Hearthstone Bind Reporting"] = {
385345,
},
["Heilendes Pfeilgeschoss"] = {
385350,
385375,
},
["Crystal Titan Ping"] = {
385357,
},
["Verrottende Krankheit"] = {
385361,
},
["Zur Quelle hinabsteigen"] = {
385362,
},
["Make Gem [DNT]"] = {
385364,
385381,
},
["Portal des Warpwirkers"] = {
385365,
385366,
385367,
},
["Segen überschreiben"] = {
385369,
},
["Arkane Erscheinung"] = {
385371,
385372,
405367,
405368,
},
["[DNT] Disappear"] = {
385374,
},
["Sendrax Smash [DNT]"] = {
385376,
},
["Projection Visual (Cosmetic)"] = {
385378,
},
["Arkane Stasis"] = {
385379,
388852,
393315,
393321,
393441,
393442,
393446,
393448,
403586,
460162,
1244365,
1251164,
},
["Knockback Small [DNT]"] = {
385385,
},
["Späherin Tomul beschwören"] = {
385388,
},
["Beinschlag"] = {
385390,
},
["Temporale Aufhänger"] = {
385397,
},
["[DNT] Chance to Hiccup"] = {
385398,
},
["Entfesselte Zerstörung"] = {
385399,
388804,
},
["Khanswache 1 beschwören"] = {
385400,
},
["Bogenlichtvitalkorrektoren"] = {
385403,
385404,
393795,
},
["Erdträgheit"] = {
385407,
},
["Autsch, autsch, autsch!"] = {
385409,
},
["Nachbild"] = {
385414,
391309,
400745,
431875,
},
["Göttliches Streben"] = {
385416,
385417,
},
["[DNT] Alter Time Poof Visual"] = {
385418,
},
["Verteidigungskugel bauen"] = {
385419,
},
["Raserei des Brechers"] = {
385420,
385699,
},
["Siegel des Eifers"] = {
385425,
},
["[DNT] Defense Orb Creation"] = {
385428,
},
["Arkane Gesundheit"] = {
385429,
},
["Arkangolemangriff"] = {
385431,
},
["Arkane Meisterschaft"] = {
385441,
1236712,
1236721,
1241729,
},
["Toxische Ausdünstungen"] = {
385442,
385451,
},
["Arkanes Glück"] = {
385444,
},
["Ihr seid für die Schmiedekunst bestimmt!"] = {
385448,
385454,
},
["Siegel der Macht"] = {
385450,
},
["Ihr seid für die Alchemie bestimmt!"] = {
385452,
385453,
},
["Ihr seid für die Verzauberkunst bestimmt!"] = {
385455,
385458,
},
["Explodierende Karte"] = {
385456,
385651,
385697,
385698,
},
["Sword Rested on Shoulder [DNT]"] = {
385457,
},
["Ihr seid für die Ingenieurskunst bestimmt!"] = {
385459,
385592,
},
["Ihr seid für die Kräuterkunde bestimmt!"] = {
385460,
385599,
},
["Storm Punch [DNT]"] = {
385461,
},
["Gleißendes Strahlen"] = {
385464,
385752,
385816,
456992,
},
["Ihr seid für die Inschriftenkunde bestimmt!"] = {
385465,
385596,
},
["Ping Warpcaster Delandra"] = {
385466,
},
["Manawyrm beschwören"] = {
385467,
},
["Springer betreten"] = {
385468,
},
["[DNT] Maintain Summons - Murloc Hopper"] = {
385470,
},
["Warpwirkerin Delandra beschwören"] = {
385471,
},
["Im Wahnsinn schwelgen"] = {
385473,
},
["Quest Cleanup"] = {
385474,
386068,
396705,
431759,
},
["Wird vernünftig..."] = {
385477,
},
["Schattenzuflucht nach Lunedane - Taxi nach unten [PERSÖNLICH]"] = {
385480,
},
["Auf Waffe ausruhen"] = {
385485,
},
["[DNT] Summon - Murloc Hopper"] = {
385487,
},
["[DNT] Quest Complete: Send Event"] = {
385488,
},
["Der wütende Gewittersturm"] = {
385490,
386916,
},
["Herbeigezauberten Drachenwelpenkuchen werfen"] = {
385491,
},
["Kobaltaufholen"] = {
385494,
},
["Sturmbombardierer beschwören"] = {
385495,
},
["Tyr's Shield (Area Trigger)"] = {
385496,
},
["Drink Potion [DNT]"] = {
385497,
1251318,
1252032,
1304122,
},
["Tyr's Shield (Visual)"] = {
385498,
},
["[DNT] Position Script"] = {
385499,
},
["Karte erstellen: Ebenen von Ohn'ahra"] = {
385500,
},
["Wächterfeuer"] = {
385501,
385517,
385524,
},
["[DNT] Timeline: Balakar Mystic"] = {
385502,
},
["Felsen erwecken"] = {
385506,
385516,
386059,
386794,
},
["Atem von Neltharion"] = {
385519,
385520,
},
["[DNT] Maruuk War Stomp AI Aura"] = {
385521,
},
["Dracthyr Reaction Ping Orgrimmar [DNT]"] = {
385522,
},
["Dracthyr Reaction Aura Orgrimmar [DNT]"] = {
385523,
},
["Einschnürendes Miasma"] = {
385527,
},
["Fishing (Nat Pagle Pole + Murloc  Bobber) [DNT]"] = {
385529,
},
["Detonierende Kristalle"] = {
385530,
},
["Trampelnde Hufe"] = {
385533,
392908,
},
["Celormus Hilfe"] = {
385534,
385535,
},
["Flammender Beschuss"] = {
385536,
385567,
385568,
448947,
448950,
448957,
448963,
1305865,
1310625,
},
["Tapionnuq Cuddles Kilpi [DND]"] = {
385550,
},
["Channel: Lava Ball (With Pool) (VISUAL HIGHER UP) [DNT]"] = {
385552,
},
["[DNT] Centaur Spirits Ultimate AI Aura"] = {
385554,
},
["Übärwältigen"] = {
385556,
385557,
385877,
385878,
},
["Windkraftschläge"] = {
385559,
385560,
},
["Konzentrierter Blitzschlag"] = {
385561,
385563,
385564,
},
["[DNT] Cancel Centaur Ultimate AI Aura"] = {
385562,
},
["In Raszageths Nähe"] = {
385565,
},
["[DNT] Teera Repelling Wind AI Aura"] = {
385566,
},
["Titanengefängnisse"] = {
385570,
},
["Verbessertes Überwältigen"] = {
385571,
},
["Katastrophale Fehlfunktion"] = {
385572,
},
["Verbesserter tödlicher Stoß"] = {
385573,
},
["Orkanschwinge"] = {
385574,
388659,
388665,
388876,
471564,
471565,
},
["Uralte Kugel"] = {
385578,
385579,
385781,
},
["Illusionäre Zauberschriftrolle: Frostiger Wind"] = {
385584,
},
["Illusionäre Zauberschriftrolle: Arkaner Impuls"] = {
385585,
},
["Ihr seid für die Juwelierskunst bestimmt!"] = {
385586,
385593,
},
["Ihr seid für die Lederverarbeitung bestimmt!"] = {
385587,
385594,
},
["Ihr seid für den Bergbau bestimmt!"] = {
385588,
385595,
},
["Ihr seid für die Kürschnerei bestimmt!"] = {
385589,
385597,
},
["Ihr seid für die Schneiderei bestimmt!"] = {
385590,
385598,
},
["Signalleuchtfeuer verschießen"] = {
385602,
},
["Berufslehrling"] = {
385614,
},
["Illusionäre Zauberschriftrolle: Wirbelnde Brise"] = {
385615,
},
["20% Gesundheit"] = {
385617,
419973,
},
["Primalisten beschwören"] = {
385618,
385630,
},
["Primalistenkämpfer beschwören"] = {
385619,
},
["Primalistenzauberwirker beschwören"] = {
385620,
},
["[DNT] A Gift for Miguel - Clean Up"] = {
385622,
385623,
},
["Eat a Marmoset [DNT]"] = {
385624,
},
["Auren der Entschlossenen"] = {
385633,
},
["PvP Flare Gun (DNT)"] = {
385637,
385642,
385647,
385653,
},
["Auren der schnellen Vergeltung"] = {
385639,
},
["Enemy Projection Visual (Cosmetic)"] = {
385640,
},
["[DNT/Unused] Present Jar"] = {
385654,
},
["Drachen schläft"] = {
385656,
},
["Threat Ping"] = {
385661,
},
["Ohn'ahras Anmut"] = {
385665,
},
["Verjüngendes Gebräu"] = {
385693,
},
["[DNT/Unused] Present Dagger"] = {
385694,
},
["Traumrausch"] = {
385696,
390148,
},
["Crumbling Elemental [DNT]"] = {
385702,
412170,
},
["[DNT/Unused] Present Watering Can"] = {
385705,
},
["Karte erstellen: Thaldraszus"] = {
385708,
386308,
386311,
},
["Intensive Konzentration"] = {
385709,
},
["Sturmecho"] = {
385714,
},
["[DNT] Ping - Deathwing Dead"] = {
385715,
},
["Knockback Area Trigger Aura"] = {
385717,
},
["Skrupelloser Marodeur"] = {
385718,
470068,
470070,
},
["Vollgestopfte Taschen"] = {
385720,
},
["Snack beschwören"] = {
385721,
385730,
},
["Stiller Sturm"] = {
385722,
385727,
},
["Barrikade des Glaubens"] = {
385724,
385726,
},
["Force Cast Elemental Boss Kill"] = {
385729,
},
["Elemental Boss Kill Aura"] = {
385731,
},
["Kill Random Target"] = {
385733,
},
["Dampfblitz"] = {
385734,
391948,
},
["Temperamentvolle Himmelskralle"] = {
385738,
},
["Koordinierte Tötung"] = {
385739,
389879,
},
["Schafexplosion"] = {
385740,
},
["[DNT] Flight Over - Murloc Hopper"] = {
385741,
},
["Wütend vor Hunger"] = {
385743,
1253981,
},
["Cosmetic Lightning Beam"] = {
385744,
},
["[DNT] Cancel Summons - Murloc Hopper"] = {
385746,
},
["Always Malfunction (DNT)"] = {
385749,
},
["[DNT] Teleport Check - Murloc Hopper"] = {
385750,
},
["[DNT] Cancel Everything - Murloc Hopper"] = {
385751,
},
["Herbeigezaubertes Eberleckerli werfen"] = {
385760,
},
["Karte erstellen: Küste des Erwachens"] = {
385763,
386262,
386268,
391957,
},
["Gyroskopisches Kaleidoskop anwenden"] = {
385766,
385768,
385770,
},
["Geschossschleudertrieb anwenden"] = {
385772,
385773,
},
["Furious Dragon Ping Djaradin"] = {
385780,
},
["Tisch umwerfen"] = {
385782,
385790,
386206,
386214,
},
["Verfilztes Fell"] = {
385786,
385787,
},
["[DNT] Permanent Feign Death"] = {
385788,
},
["Herbeigezauberte Leckerei"] = {
385789,
},
["Scalecracker Bonus Objective [DNT]"] = {
385791,
},
["Zentralen Niederschlagsauslöser beschwören"] = {
385792,
},
["Channel: FlySitGround [DNT]"] = {
385801,
},
["Jagdbogen"] = {
385804,
391194,
391213,
391214,
391216,
391994,
},
["Heftiger Wirbelwind"] = {
385805,
388046,
},
["Nach Valdrakken teleportieren"] = {
385808,
408574,
408746,
},
["R.E.T.T.E.R. beschwören"] = {
385809,
385968,
385969,
},
["Alpharaserei"] = {
385810,
},
["Luftschlitzen"] = {
385812,
},
["Krankheit und Leid"] = {
385815,
},
["Illusionäre Zauberschriftrolle: Liebeszauber"] = {
385822,
},
["Illusionäre Zauberschriftrolle: Schattenkugel"] = {
385823,
},
["Verfallsexplosion"] = {
385828,
423687,
423692,
423694,
},
["Override Energy Display"] = {
385829,
},
["Send Event: Summon Mana Wyrm"] = {
385837,
},
["Captain Exposition Flavor [DNT]"] = {
385839,
},
["Arkaner Mut"] = {
385841,
},
["Arkaner Ausgleich"] = {
385844,
385845,
385846,
385847,
397091,
},
["Fisch freilassen"] = {
385852,
392828,
},
["Fisch abwerfen"] = {
385853,
},
["Extra Button [DNT]"] = {
385854,
},
["[DNT] Professions Onboarding Skip"] = {
385855,
},
["[DNT] Personality Quiz Drop Aura"] = {
385858,
},
["Fischbolzen"] = {
385859,
385861,
386167,
386339,
386557,
},
["Toxische Kugelsplosion"] = {
385862,
},
["Alarmierter Sturmschmied"] = {
385863,
385866,
385873,
},
["Arkane Kugelsplosion"] = {
385865,
},
["Schlammige Blase"] = {
385867,
},
["Angriff der Azmurlocs"] = {
385869,
385870,
},
["[DNT] Azmurloc Charge Called"] = {
385872,
},
["[DNT] Summon Azmurloc - 3a"] = {
385874,
},
["[DNT] Summon Azmurloc - 3b"] = {
385875,
},
["[DNT] Summon Azmurloc - 3c"] = {
385876,
},
["Gebrochene Säule"] = {
385879,
},
["Weekly Blocker Aura [DNT]"] = {
385880,
},
["Lehren der Schwarzen Ernte"] = {
385881,
},
["Strauch-Dieb"] = {
385882,
},
["Wartung"] = {
385883,
392331,
460116,
465953,
1227334,
1227335,
},
["Zeitdurchdringende Kralle"] = {
385884,
},
["Spitz wie hart"] = {
385888,
385890,
},
["Aufgebrachter Initiand"] = {
385894,
385895,
385896,
},
["Irdene Verheerung"] = {
385898,
385913,
},
["Kill Credit: Injured Whelp Interact"] = {
385900,
},
["[DNT] Summon Companions"] = {
385901,
},
["Umbrelskuls gebrochenes Herz"] = {
385902,
432699,
},
["Kristallkrankheit"] = {
385903,
433522,
433768,
433786,
},
["[DNT] Ready2HL Arms only"] = {
385904,
},
["Kristalle zerschmettern"] = {
385906,
},
["Baumharz"] = {
385908,
385932,
},
["Regenguss aufrechterhalten"] = {
385910,
429197,
},
["Schneesturm aufrechterhalten"] = {
385915,
},
["Tektonisches Stampfen"] = {
385916,
397219,
1228308,
},
["Ich und mein anderes Ich"] = {
385917,
},
["Grow and Image (DNT)"] = {
385918,
},
["Tanzwunder"] = {
385919,
385921,
},
["Alarmierter Goliath"] = {
385920,
385922,
385927,
},
["[DNT] Murloc Pilot Attire"] = {
385924,
},
["Sandsturm aufrechterhalten"] = {
385926,
},
["Ascheregen aufrechterhalten"] = {
385929,
},
["Verheerende Explosion"] = {
385930,
},
["Fishing (Chief Telemancer Oculeth + Portal) [DNT]"] = {
385933,
},
["[DNT] RP Chat Bubble"] = {
385934,
424930,
424932,
424933,
424934,
424935,
435271,
436403,
441339,
443296,
443849,
445182,
446157,
450122,
463787,
469216,
469217,
469218,
469219,
1223636,
1226496,
1226902,
1226992,
1227101,
1227169,
1231780,
1231985,
1232092,
1232455,
1232602,
1232656,
1232658,
1232977,
1233294,
1233648,
1233696,
1233816,
1238955,
1239291,
1243688,
1243730,
1243750,
1247302,
1249978,
1250017,
1250018,
1250030,
1250245,
1260895,
1260920,
1260924,
1260925,
1277478,
1277481,
1278075,
1278077,
1278080,
1278801,
1278988,
1279620,
1289318,
1295012,
},
["[DNT] Injured Kneeling"] = {
385935,
},
["[DNT] Apply Aura"] = {
385936,
388208,
433980,
439485,
440453,
},
["Reisen durch das Portal"] = {
385938,
386435,
392960,
},
["Duselente eskortieren"] = {
385941,
},
["Projectile Propulsion Pinion Windup (DNT)"] = {
385943,
},
["Spawn Chest Missile [DNT]"] = {
385944,
},
["Pfefferhammer"] = {
385945,
},
["Mrltrgglgl Flmrgle"] = {
385947,
385950,
},
["Bannende Barriere"] = {
385955,
},
["Portal zum Eingang des Azurblauen Gewölbes"] = {
385961,
},
["Cosmetic - SitGround and WAGuard03 Breakable"] = {
385962,
},
["Cosmetic - Kneel and Channel - Green"] = {
385964,
},
["[DND] Telemantic Fishing"] = {
385967,
},
["Infusion: Frost"] = {
385972,
},
["Leyinfiziert"] = {
385975,
},
["Donnervortex"] = {
385978,
385980,
385986,
},
["Fluch der Zeitalter"] = {
385979,
386078,
1290985,
},
["Infusion: Erde"] = {
385982,
},
["Infusion: Verfall"] = {
385984,
},
["Infusion: Titanisch"] = {
385985,
},
["Arkana ausstoßen"] = {
385987,
386177,
390321,
390324,
390486,
390489,
390499,
390501,
390505,
390509,
390525,
390527,
390564,
390566,
405266,
405268,
},
["Phasenübergang"] = {
385989,
441425,
1235601,
},
["[DNT]Strunraan's Tempest"] = {
385991,
387742,
},
["Geschwindigkeitsbonus durch trampelnde Hufe"] = {
385992,
},
["Enthüllungsokular"] = {
385993,
},
["Offenbarendes Drachenauge"] = {
385994,
385996,
},
["Unerbittliche Resonanz"] = {
386000,
386001,
386087,
433772,
},
["Konterresonanz"] = {
386002,
},
["Unerbittliche Verteidigung"] = {
386003,
433770,
},
["Khanswache 2 beschwören"] = {
386004,
},
["Khanswache 3 beschwören"] = {
386005,
},
["Trigger Self and Summons + Phase Shift"] = {
386006,
},
["Gorlocwellenreiterbrett"] = {
386010,
386048,
},
["Schildspezialisierung"] = {
386011,
},
["Sturmböe beschwören"] = {
386015,
},
["Gewaltsame Zerstreuung"] = {
386018,
386019,
386021,
},
["Instabile Sturmböe"] = {
386022,
},
["Ausdauernde Verteidigung"] = {
386027,
},
["Vorsicht, Einschlag!"] = {
386029,
386030,
},
["Haiverkleidung"] = {
386032,
},
["Hai!!"] = {
386036,
},
["Cancel Quest Auras [DNT]"] = {
386038,
},
["Angelt"] = {
386043,
},
["Kill Credit: Otter [DNT]"] = {
386044,
},
["Phase Disqualifier"] = {
386047,
},
["Masseninfusion"] = {
386050,
},
["Combat Phase 2 Aura"] = {
386052,
},
["Gabe des Kindes"] = {
386054,
},
["[DNT] Summon Bronze Crystal Chunks - 4b"] = {
386055,
},
["S.A.V.I.O.R. Sass (DNT)"] = {
386062,
},
["Entsetzliches Brüllen"] = {
386063,
450492,
},
["[DNT] Maruuk Frightful Roar AI Aura"] = {
386064,
},
["Aura Kill [DNT]"] = {
386065,
},
["Stachel ausreißen"] = {
386066,
},
["Ping Summons to Despawn"] = {
386069,
},
["Drachenessen herbeizaubern"] = {
386072,
},
["Verbesserter Schildansturm"] = {
386073,
},
["Channel: Storm to Targets [DNT]"] = {
386074,
},
["Storm Stunned [DNT]"] = {
386080,
},
["[DNT] Validate on Boat"] = {
386083,
},
["[DNT] Ballistae Kill Credit"] = {
386086,
},
["Drachenwelpenkuchen"] = {
386089,
},
["Wachsende Energie"] = {
386090,
},
["[DNT] Teera Stop Jumping AI Aura"] = {
386091,
},
["Unerbittlicher Schwinger"] = {
386092,
432995,
433759,
},
["Knallentchen anheben"] = {
386094,
},
["Scheuen wilden Titanenreißer beschwören"] = {
386098,
},
["Scheue Gewitterechse beschwören"] = {
386099,
},
["Summon Expanding Bunny"] = {
386100,
},
["Mal der Harpyie"] = {
386102,
386103,
},
["Tyrs verlorener Foliant"] = {
386104,
},
["Flüche der Entkräftung"] = {
386105,
},
["Mod Scale +25% [DNT]"] = {
386109,
},
["Höllisches Schreiten"] = {
386110,
},
["Teufelspakt"] = {
386113,
},
["Scheuen Tiefseesalamanther beschwören"] = {
386114,
},
["Stab der Prähistorie"] = {
386115,
},
["Restrained - Radza (DNT)"] = {
386117,
},
["Saboteur beschwören"] = {
386119,
386125,
386126,
386320,
386747,
386748,
394943,
},
["Primalist Binding Eagle [DNT]"] = {
386123,
},
["Sparring Aura: DragonSpit (from Victim) [DNT]"] = {
386140,
},
["Proto-whelp Torment Rabbit [DNT]"] = {
386142,
},
["Scheuen Protohimmelsschrecken beschwören"] = {
386143,
},
["Create Letter [DNT]"] = {
386145,
449299,
},
["Massenhaft Essen herbeizaubern"] = {
386146,
},
["Verschlungene Energie"] = {
386148,
},
["Scheuen Felsläufervorquin beschwören"] = {
386151,
},
["Die Runen lesen"] = {
386161,
386169,
386171,
386189,
386190,
},
["Arkana übertragen"] = {
386162,
},
["Scheue gedeihende Stachelblüte beschwören"] = {
386166,
},
["Geist unterwerfen"] = {
386170,
},
["Manabomben"] = {
386173,
},
["Ausbildung der Annihilan"] = {
386174,
386176,
},
["Götze der trampelnden Hufe"] = {
386175,
},
["Override Area"] = {
386183,
},
["[DNT]Dapper"] = {
386184,
387454,
424711,
},
["Dämonisches Wissen"] = {
386185,
},
["[DNT] Tell Summoner to Shoot Bird"] = {
386186,
},
["Eagle Bound By Primalist [DNT]"] = {
386191,
},
["Gefäß öffnen"] = {
386193,
},
["Nesingwarys Schnellfeuer"] = {
386197,
},
["Teuflisch und stählern"] = {
386200,
},
["Verderbtes Mana"] = {
386201,
},
["Eagle Free of Primalist [DNT]"] = {
386205,
},
["Zu Räucherwerk vermahlen"] = {
386212,
},
["Höhlenstein"] = {
386215,
},
["[DNT] Answer Correct"] = {
386218,
},
["Machtüberschreibung"] = {
386220,
387592,
389103,
},
["Tormented [DNT]"] = {
386221,
},
["Blitzknüppel"] = {
386227,
386228,
},
["Urextraktion: Feuer"] = {
386230,
},
["Crossing Fate - Quest Launch [DNT]"] = {
386231,
},
["Donnerndes Gebrüll - TEST"] = {
386235,
},
["2h Combat Ready - Quest Vis (DNT)"] = {
386236,
},
["Carrying Slyvern Kits [DNT]"] = {
386238,
},
["It's Just A Coin, What Could it Cost? - Quest Launch [DNT]"] = {
386241,
},
["Seelenbewahrer beschwören"] = {
386244,
386256,
1264329,
},
["Panzer putzen"] = {
386249,
},
["Befreiter Höhlenstein"] = {
386250,
},
["Ausbildung der Shikaar"] = {
386257,
},
["Köcher mit vollkommen sicheren Raketen"] = {
386260,
386299,
386305,
},
["Gewitterbollwerk"] = {
386263,
386287,
},
["Seelenverbrennung"] = {
386265,
},
["Gesalzene Fischreste"] = {
386267,
386278,
},
["Vollkommen sicheres Raketengeschoss"] = {
386271,
386298,
386302,
},
["Titanischer Zorn"] = {
386272,
397870,
},
["[DNT] Honey Plum Visual (LQM)"] = {
386280,
},
["[DNT] Summon Honey Plum"] = {
386281,
386314,
},
["Kit Auras Removed [DNT]"] = {
386282,
},
["Katalysieren"] = {
386283,
399241,
},
["Macht des Champions"] = {
386284,
386286,
},
["Slyvern Kit Jump [DNT]"] = {
386288,
},
["Brennende Konvokation"] = {
386289,
386291,
},
["[DNT] Releasing"] = {
386290,
},
["Vollkommen sicherer Raketenschlag"] = {
386296,
386297,
386301,
},
["Karte erstellen: Azurblaues Gebirge"] = {
386300,
386303,
386307,
},
["Segen von Merithra"] = {
386304,
386326,
},
["Barrierenexplosion"] = {
386310,
},
["Explosive Barriere"] = {
386312,
400977,
400978,
400979,
400980,
},
["Katzenhafte Neugier"] = {
386318,
395172,
},
["Wirbelnde Windböen"] = {
386319,
},
["[DNT] Cancel Blessing of Merithra"] = {
386321,
},
["\"Gezielter\" Schuss"] = {
386325,
},
["Bollwerk des Champions"] = {
386328,
},
["Sandillusion"] = {
386334,
},
["Hit Self With Fruit [DNT]"] = {
386343,
},
["Revealed [DNT]"] = {
386345,
},
["Onyxvermächtnis"] = {
386348,
},
["[DNT] Collect Honey Plum"] = {
386351,
},
["Irisieren: Rot"] = {
386353,
},
["Bebende Konvokation"] = {
386354,
386370,
},
["Vertex Color Black (100%) [DNT]"] = {
386359,
},
["Polymorphic Encyclopedia Cosmetic"] = {
386362,
393779,
},
["Channel: Read Floating Book (Dragon) Inherits Effects [DNT]"] = {
386369,
},
["Arkane Illusion"] = {
386372,
},
["4. Kraftauswahl für wildes Arkana"] = {
386373,
},
["Entladung!"] = {
386374,
},
["Stürmische Konvokation"] = {
386375,
386376,
},
["Wyrmloch erzeugen"] = {
386379,
},
["Welle reiten"] = {
386382,
},
["Portal irgendwohin!"] = {
386384,
448127,
1247405,
},
["Portal zur Küste des Erwachens"] = {
386385,
393331,
393335,
},
["Portal zu den Ebenen von Ohn'ahra"] = {
386386,
},
["Portal in das Azurblaue Gebirge"] = {
386387,
400477,
474465,
},
["Portal nach Thaldraszus"] = {
386388,
},
["Portal in die aktive Region"] = {
386390,
},
["Tod der Sandillusion"] = {
386391,
},
["Fishing (Mysterious Fisher Pole + Default  Bobber) [DNT]"] = {
386392,
},
["Augen des Inquisitors"] = {
386393,
386396,
},
["Kampferprobter Veteran"] = {
386394,
386397,
456447,
457965,
457966,
},
["Gegenstand zerstören: Energiegeladenes Arkanagefäß"] = {
386395,
},
["Irisieren: Blau"] = {
386399,
399370,
},
["Dragonwhelp Carry Dragonfruit [DNT]"] = {
386406,
},
["Dragonwhelp Wear Hat: Explorer's League [DNT]"] = {
386407,
},
["Pfefferschmelz"] = {
386412,
},
["Scharfer Fisch"] = {
386413,
386420,
},
["Ausgesuchter Tang"] = {
386414,
386421,
},
["Fettklumpen"] = {
386415,
386422,
},
["Nappas berühmter Tee"] = {
386416,
386423,
},
["Kochend heiße Orcamilch"] = {
386417,
386424,
},
["Ancheevies"] = {
386418,
386425,
},
["Winziger Leviathanknochen"] = {
386419,
386426,
},
["[DNT] Teera Energize"] = {
386428,
},
["[DNT] Maruuk Energize"] = {
386429,
},
["Laichsaison"] = {
386430,
},
["[DNT] Centaur Spirits Max Energy Aura"] = {
386431,
},
["Granythfähigkeitsauswahl"] = {
386432,
},
["Windspielaura"] = {
386433,
},
["Ballistenverfolgung"] = {
386434,
},
["Gletscheranrufung"] = {
386440,
386661,
},
["Gemeinschaftliches Festmahl"] = {
386441,
},
["Strömendes Magma"] = {
386443,
},
["Ballista Bolt VFX [DNT]"] = {
386450,
},
["Frostbrutprotowyrm"] = {
386452,
},
["Wyrmlochgeneratorteleport"] = {
386453,
},
["Honigpflaumen tragen"] = {
386458,
},
["[DNT] Spawn Honey Plum Randomly Nearby"] = {
386472,
},
["Urzeitlicher Sog"] = {
386474,
387622,
396484,
408686,
},
["Gewaltiger Wutausbruch"] = {
386477,
386478,
},
["Festkrallen"] = {
386480,
386483,
},
["Stich in den Finger!"] = {
386481,
},
["KC: Destroy Totem Placed [DNT]"] = {
386484,
},
["Uralte Portale"] = {
386485,
},
["Kill Credit: Repair the Statue"] = {
386487,
},
["Medizin verabreichen"] = {
386489,
},
["Arkane Funken"] = {
386492,
},
["Arkaner Glückstreffer"] = {
386494,
},
["Mit der Balliste zielen"] = {
386496,
},
["Schicksalskartenset"] = {
386497,
},
["Großer Kinook"] = {
386505,
},
["10.0 - FX Test -  Breath MaxA"] = {
386506,
},
["Mechanische Maestroente"] = {
386508,
},
["Destroy Wagon [DNT]"] = {
386512,
},
["Kritisches Arkana"] = {
386513,
},
["Arkane Verzehrung"] = {
386515,
386516,
},
["[DNT] Interrupt Immunity"] = {
386517,
},
["Genug!"] = {
386518,
386520,
},
["[DNT] Ch 4 - Combat Phase Aura Negate"] = {
386519,
},
["Orchestrion der Maestroente"] = {
386522,
},
["[DNT] EAB Add"] = {
386524,
},
["Neutralisierendes Stampfen"] = {
386526,
386536,
},
["Schicksalhafter Materiespalter"] = {
386528,
},
["[DNT] Change Companion Color"] = {
386529,
},
["Drachentöterlanze"] = {
386530,
386538,
},
["[DNT] EAB Area Trigger"] = {
386531,
},
["Unheilvoller Wachtraum"] = {
386546,
386549,
},
["[DNT] Frost Shield"] = {
386550,
},
["[DNT] Summon Teera Vehicle"] = {
386552,
},
["Steinaura"] = {
386554,
},
["Blitzportal"] = {
386555,
},
["Sturmaufstieg"] = {
386558,
},
["Taivan reiten"] = {
386560,
},
["Stab des verwitterten Forschers - Tempo"] = {
386570,
},
["Stab des verwitterten Forschers - Zufallseffekt"] = {
386572,
},
["Harpunenknopf anwenden"] = {
386573,
},
["Arkane Essenz auswählen"] = {
386574,
},
["Lubbins"] = {
386575,
},
["[DNT] Reaching Enflightenment"] = {
386576,
392965,
},
["Harpunenknopf entfernen"] = {
386580,
},
["[DNT] Get out of the Pot"] = {
386590,
386591,
386938,
},
["[DNT] Teera Exit Vehicle Spell"] = {
386592,
},
["Aschefederamulett"] = {
386599,
386605,
},
["Eiszapfen herbeirufen"] = {
386602,
},
["10% Gesundheit"] = {
386604,
},
["Bzzzzt"] = {
386607,
},
["Primalist Binding Ohn'ahra [DNT]"] = {
386616,
},
["Verzweifelter Pakt"] = {
386619,
},
["Aschefeder"] = {
386622,
450813,
},
["Erwachender Raureif"] = {
386623,
386624,
},
["Kalter Graupel"] = {
386625,
},
["Cosmetic: Slow Fly (20%) [DNT]"] = {
386626,
},
["Challenge Defender [DNT]"] = {
386629,
},
["Totem der Läuterung beschwören"] = {
386636,
},
["Keep Totem Handy [DND]"] = {
386637,
412503,
},
["Illusionäre Zauberschriftrolle: Wasserstrom"] = {
386638,
},
["Leiche geläutert"] = {
386639,
},
["Turning the Wheel - Quest Launch [DNT]"] = {
386641,
},
["Fate's Finale - Quest Launch [DNT]"] = {
386642,
},
["Discard Totem [DND]"] = {
386643,
},
["Großes Verbannen"] = {
386651,
},
["Bollwerk des rechtschaffenen Zorns"] = {
386652,
386653,
},
["Finsteres Abkommen"] = {
386659,
},
["Ausbrechender Riss"] = {
386660,
394154,
439021,
},
["Fahrzeugaura einsammeln"] = {
386663,
},
["Sekret der Teufel"] = {
386664,
},
["Tüftelei: Polaritätsverstärker"] = {
386667,
},
["[DNT]Centaur Spirits Fight Area Visual"] = {
386668,
},
["Atmosphärische Woge"] = {
386669,
386673,
386706,
},
["Schmiergranate mit Zielhilfe"] = {
386670,
387903,
392614,
392615,
},
["Polarität aufrechterhalten"] = {
386674,
},
["Chronoblitz"] = {
386675,
},
["Fishing (Abu'Gar Pole + Boat Bobber) [DNT]"] = {
386676,
},
["Positiv aufgeladen"] = {
386677,
406900,
440362,
440370,
},
["Negativ aufgeladen"] = {
386679,
406901,
440390,
440391,
},
["Magnet aktivieren"] = {
386681,
},
["[DNT]Lord Basilton Summon Zone Aura Version"] = {
386683,
},
["[DNT]Lord Basilton Guardian Zone Aura Version"] = {
386684,
},
["Häufiger Spender"] = {
386686,
},
["Einigkeit der Shikaar"] = {
386687,
},
["Pakt der Unersättlichkeit"] = {
386689,
},
["[DNT] Trade Duck for Orchestrion"] = {
386695,
},
["Krachendes Eis"] = {
386700,
1291706,
},
["[DNT] 10FX Ice Beam"] = {
386703,
},
["Urzeitliche Anrufung"] = {
386707,
386755,
386766,
386774,
386824,
396480,
396491,
396498,
396505,
},
["Fire Wall [DNT]"] = {
386710,
},
["Fischkopf"] = {
386717,
386764,
},
["Aufgeböfft"] = {
386725,
},
["[DNT] 10FX Ice Beam -> STATE_OMNI"] = {
386727,
},
["Böff füttern"] = {
386728,
},
["Snacks für Böff"] = {
386729,
},
["Wounded Centaur [DNT]"] = {
386736,
},
["Hypereinschlag"] = {
386737,
386808,
},
["Aura des Otterjungen"] = {
386740,
},
["Polarwinde"] = {
386741,
386743,
},
["[DNT] Summon Rift - 5a - Arakkoa"] = {
386742,
},
["Fischfleisch"] = {
386750,
386767,
},
["[DNT] Summon Rift - 1c - Quillboar"] = {
386751,
},
["[DNT] Summon Rift - 5b - Arakkoa + Timeling"] = {
386753,
},
["Gefrierende Kälte"] = {
386763,
386770,
394255,
431772,
},
["Splitterfellgrobianbegleiter"] = {
386772,
},
["[DNT] Spawn Kazoo Orchestrion"] = {
386779,
},
["Dehydrierten Ottuk tragen"] = {
386780,
},
["Detonierender Kristall"] = {
386783,
},
["Dehydriertes Ottukjunges absetzen"] = {
386784,
386788,
},
["Vor Angst erstarrt"] = {
386785,
},
["Hydriertes Ottukjunges absetzen"] = {
386789,
},
["B.S.T."] = {
386793,
},
["Urzeitlicher Transfer"] = {
386795,
},
["Channel: Carry Explorers League Supplies (Crate,Barrel,Jug,Scrolls) [DNT]"] = {
386797,
},
["Ansteckende Ängstlichkeit"] = {
386798,
386799,
386800,
},
["Kraft der Berge"] = {
386801,
},
["Versteckte Kreatur erschaffen - Ereignis 001"] = {
386803,
},
["50% Gesundheit"] = {
386804,
},
["Jungtier befördern"] = {
386805,
},
["Übertakteter Nitrobooster"] = {
386806,
},
["Spitzen des Büßerstahls"] = {
386818,
388293,
388294,
388400,
},
["Im freien Fall"] = {
386819,
},
["Fragmentierter Seelenblick"] = {
386820,
388297,
388299,
388388,
388403,
388414,
},
["Griff der verdammten Königin"] = {
386821,
388285,
388390,
388391,
388408,
388415,
},
["Begleitet Zorig"] = {
386822,
},
["Energiegeladene Barrieren"] = {
386827,
386828,
},
["Event [DNT]"] = {
386829,
386830,
},
["[DNT]Assisting"] = {
386832,
},
["Channel: Hammer Molten Ore in Tongs (DWARF MALE) [DNT]"] = {
386834,
},
["Widderherausforderung"] = {
386846,
},
["Net Placed Controller [DNT]"] = {
386847,
},
["Weltenbrechermitgliedschaft"] = {
386848,
},
["[DNT] Talking Head Conversation 1"] = {
386851,
},
["[DNT] Talking Head Conversation 2"] = {
386852,
},
["[DNT] Talking Head Conversation 3"] = {
386853,
},
["[DNT] Talking Head Conversation 4"] = {
386854,
},
["[DNT] Talking Head Conversation 5"] = {
386856,
},
["[DNT] Talking Head Conversation 6"] = {
386857,
},
["Versteckte Kreatur erschaffen - Ereignis 002"] = {
386862,
},
["Work on Molten Ore (Dwarf Male) [DNT]"] = {
386863,
386926,
386935,
386939,
419565,
1217587,
},
["Zornerfüllter Diener"] = {
386864,
},
["Giftsaft"] = {
386866,
387348,
393859,
393861,
},
["Teufelsabhärtung"] = {
386869,
},
["Brutaler Begleiter"] = {
386870,
},
["[DNT] Necromancy Cosmetic Aura"] = {
386871,
386882,
},
["Passiver Energiegewinn"] = {
386873,
387593,
},
["Eisrückengroppe"] = {
386888,
386893,
},
["Grungel"] = {
386889,
386894,
},
["Keulenfisch"] = {
386890,
386895,
},
["Lakkamukkrötenfisch"] = {
386891,
386896,
},
["Zusätzliches Netz freischalten"] = {
386897,
},
["Net 04 Timer Aura [DNT]"] = {
386904,
},
["Kiste leeren"] = {
386906,
},
["Ja, Küchenchef!"] = {
386907,
386908,
},
["Stein treten"] = {
386909,
},
["Sturmwogenwolke"] = {
386912,
},
["Totems der Sturmwoge"] = {
386915,
},
["Wütender Blitzschlag"] = {
386918,
386919,
386920,
},
["Quälende Verderbnis"] = {
386922,
},
["Channel: Work on Molten Ore (Dwarf Male) [DNT]"] = {
386924,
},
["[DNT] Play Kazoo Song"] = {
386925,
},
["Rührt die Suppe um"] = {
386933,
386934,
},
["Entblocken"] = {
386936,
},
["[DNT] Bakar Pet"] = {
386944,
},
["Durchbohren abbrechen"] = {
386952,
},
["Entensprung"] = {
386955,
387030,
},
["Dank des Windes"] = {
386960,
386961,
},
["Heiliger Kreuzfahrer"] = {
386967,
403665,
},
["Taivan befehligen abbrechen"] = {
386970,
},
["[DNT] Impact"] = {
386983,
1321838,
},
["Windfreund"] = {
386984,
},
["Cosmetic - Holding a Tiny Stick"] = {
386987,
},
["Dampfdruck!"] = {
386989,
387008,
387451,
},
["Wasserdruck!"] = {
386990,
387163,
387507,
},
["Toxischer Dampf"] = {
386994,
1284561,
1284563,
},
["Cancel Aura - upon quest abandon [DNT]"] = {
386996,
},
["Pakt der Wichtelmutter"] = {
387001,
387003,
387005,
387032,
387541,
},
["Fäulnisspucke"] = {
387006,
},
["Cosmetic - Throw Stick [DNT]"] = {
387007,
},
["Spielercharaktersuchimpuls"] = {
387010,
414911,
417451,
430364,
461768,
1216234,
},
["[DNT] Area Trigger - Flavor Conversation Template"] = {
387015,
},
["Dunkle Ernte"] = {
387016,
387018,
1257052,
1257056,
1257065,
1270426,
},
["Zentaur ziehen"] = {
387020,
},
["Zentaurenzugstrahl"] = {
387031,
},
["[DNT] Awakened"] = {
387033,
},
["[DNT] Area Trigger - Flavor Conversation - Gelikyr Post - Flight Master"] = {
387034,
},
["Brennende Drehung"] = {
387037,
},
["Zorn der Nokhud"] = {
387039,
389947,
},
["Pakt der Annihilan"] = {
387042,
1270693,
},
["Flammendes Flackern"] = {
387044,
},
["Bosheit der Annihilan"] = {
387048,
},
["Fohlen tragen"] = {
387053,
},
["Krabben knabbern"] = {
387054,
},
["Mob Channel[DNT]"] = {
387055,
},
["Fohlen fallen lassen"] = {
387057,
},
["Pakt der Eredar"] = {
387061,
387062,
1270695,
},
["Beutel voller zorniger Winde"] = {
387068,
387094,
387117,
388239,
},
["Unterstützende Führung"] = {
387069,
},
["Flammen umarmen"] = {
387072,
},
["Strenge Führung"] = {
387074,
},
["Gequältes Crescendo"] = {
387075,
387077,
387079,
},
["Führung"] = {
387076,
},
["Plan des Großhexenmeisters"] = {
387084,
},
["Verbesserter Feuerbrand"] = {
387093,
},
["Bitterpanzereinsiedler zerstampfen"] = {
387104,
},
["Bitterpanzereinsiedleraura"] = {
387105,
},
["[DNT] Supplies Destroyed"] = {
387107,
1272250,
},
["Pilot beschwören"] = {
387114,
},
["Pechente beschwören"] = {
387115,
},
["Winzing beschwören"] = {
387116,
},
["Gespräch beginnen, 1A und 1B abgeschlossen"] = {
387119,
408249,
},
["Gespräch beginnen, 1A und 1B angenommen"] = {
387120,
},
["Beschworene Barriere"] = {
387122,
},
["[DNT] Instakill Rider"] = {
387126,
},
["[DNT] Teera Weapon Visual"] = {
387128,
},
["[DNT] Maruuk Weapon Visual"] = {
387129,
},
["Lanzentrupp beschwören"] = {
387131,
387132,
387133,
},
["Überspringender Schlag"] = {
387135,
},
["Verdorbener Raureifflossenthunfisch"] = {
387136,
},
["Schweren Balken bewegen"] = {
387137,
},
["Schwere Trümmer bewegen abbrechen"] = {
387138,
},
["Balken bewegen"] = {
387139,
},
["Gewebter Chronostoff"] = {
387140,
393818,
393993,
},
["Moment"] = {
387141,
},
["Entfesselte Zeit"] = {
387142,
},
["Eisiger Verwüster"] = {
387151,
387152,
},
["Zu Asche verbrennen"] = {
387153,
387154,
446663,
},
["Meisterritualist"] = {
387165,
},
["Tobendes Dämonenfeuer"] = {
387166,
},
["Segen der Pakte"] = {
387168,
387169,
387617,
},
["Himmlisches Erbe"] = {
387170,
387178,
387441,
1241358,
},
["Diabolische Glut"] = {
387173,
},
["Steamy [DNT]"] = {
387175,
},
["Erschöpften Flunker absetzen"] = {
387182,
},
["Flunker rollen"] = {
387183,
},
["Schwächender Stoß"] = {
387186,
},
["Blasentreiber"] = {
387188,
},
["[DNT] Bone Piles Visual"] = {
387190,
},
["Schlingenschlag"] = {
387192,
},
["Windschnitzerei"] = {
387193,
387194,
},
["Zorn des Scharfrichters"] = {
387196,
1265570,
1265575,
},
["[DNT] Brazier Visual"] = {
387197,
},
["Grandioser Segen"] = {
387198,
},
["Strunraans Sturm"] = {
387199,
},
["Funke der Unbändigkeit"] = {
387201,
},
["Starkes Erwecken"] = {
387202,
},
["[DNT] Self Heal 100%"] = {
387203,
1224515,
},
["Mondschein beschwören"] = {
387204,
},
["Reißender Schnabel"] = {
387205,
},
["Abstrich machen"] = {
387206,
387562,
389052,
},
["[DNT] Necro Ash Visual"] = {
387213,
},
["[DNT] Area Trigger - Flavor Conversation - Gelikyr Post - Inn - Expedition Trio"] = {
387214,
},
["[DNT] Hidden Damage Reduction"] = {
387215,
},
["Wasser elektrisieren"] = {
387216,
},
["Bronzebeschleunigung"] = {
387222,
},
["Verletzung auflösen"] = {
387224,
391542,
394806,
},
["Urtümliche Stärke"] = {
387225,
},
["Ping-Kommentar"] = {
387226,
},
["Hagelsturmpanzerdon"] = {
387231,
},
["Traumblitz"] = {
387232,
397300,
419520,
419521,
425290,
425291,
1251266,
},
["Wachstum ankurbeln"] = {
387236,
391837,
},
["Anmutiger Gang"] = {
387240,
},
["Apply Visual Until Canceled"] = {
387242,
},
["Mrgl Grgl"] = {
387243,
},
["Unterworfen"] = {
387244,
},
["Erbeutete Lebenskraft"] = {
387250,
387260,
},
["Tsunami rufen"] = {
387253,
},
["Anmutiger Abgang"] = {
387254,
387256,
},
["Eis brechen..."] = {
387258,
},
["Verwelkte Eruption"] = {
387264,
454588,
},
["Natürliche Waffen"] = {
387267,
},
["Vermächtnis von Kaltarra"] = {
387270,
},
["Tauren Female - Holding Duck [DNT]"] = {
387272,
},
["Böswilliger Visionär"] = {
387273,
453233,
},
["Throw Infused Egg [DNT]"] = {
387274,
},
["Personifiziertes Chaos"] = {
387275,
},
["Geschmolzener Hieb"] = {
387277,
},
["Knopf zum Schnur einholen betätigen"] = {
387292,
1263606,
},
["Heimgesuchte Seele"] = {
387301,
387310,
},
["Elementarkern werfen"] = {
387309,
},
["Plünderer drakonischer Stoffe der Dracheninseln"] = {
387313,
},
["Blutrotes Feuer"] = {
387315,
},
["Rubinwärme"] = {
387316,
391896,
},
["Höchste Konzentration"] = {
387336,
},
["Tektonischer Schild"] = {
387337,
389779,
390979,
},
["Umwerfender Schlag"] = {
387341,
387344,
},
["Tektonischer Stachel"] = {
387343,
398012,
},
["Blutgebundene Wichtel"] = {
387349,
},
["Purpurflamme"] = {
387352,
394275,
},
["Turn-In Ping Summons [DNT]"] = {
387358,
},
["Fleisch für die Suppe"] = {
387361,
387367,
387370,
},
["Erfüllter Tropfen"] = {
387362,
387363,
387466,
387469,
387472,
387474,
},
["[DNT] Meat Explosion"] = {
387364,
387365,
404312,
},
["Der Grimmzug"] = {
387368,
387369,
},
["[DNT] Gravelord Safety Area Visual"] = {
387372,
},
["[DNT] Maruuk RP Visual"] = {
387374,
},
["Serevitharpunenspitze"] = {
387375,
},
["[DNT] Teera RP Visual"] = {
387376,
},
["[DNT] Cancel Aura - Time Traveling"] = {
387378,
},
["[DNT] Cancel Aura - Cooling Off"] = {
387380,
},
["Marktzelt aufbauen"] = {
387382,
398327,
398328,
398329,
},
["Geschmolzener Stein"] = {
387388,
389423,
},
["[DNT] Gracus' Children"] = {
387389,
},
["Autolevel up to 68 (DNT)"] = {
387404,
},
["Hungry Whelp Reverse Cast Ride Vehicle"] = {
387405,
},
["Ausbrechende Erde"] = {
387410,
395056,
395057,
428092,
428094,
428100,
},
["[DNT] Sewing Hat"] = {
387415,
},
["Buff Clearer [DNT]"] = {
387421,
},
["Geister erwecken"] = {
387428,
387438,
},
["Entweihendes Brüllen"] = {
387429,
387440,
},
["Teuflischer Bund"] = {
387432,
387437,
},
["Stärke der Inseln"] = {
387433,
},
["Stürzendes Wasser"] = {
387442,
},
["[DNT] Ping Soldiers to Final Locations"] = {
387443,
},
["[DND] Balloon Control"] = {
387444,
},
["Wichtelrudelboss"] = {
387445,
387458,
1250768,
1250772,
},
["[DNT]Falling Water - Targeting"] = {
387446,
},
["S.I.T.Z."] = {
387447,
},
["An Geschichte erinnern"] = {
387448,
387449,
387453,
387498,
},
["[DNT] Summon Falling Water"] = {
387450,
387470,
},
["Vielseitiger Sturmköder"] = {
387459,
387460,
387461,
},
["Große scharfe Zähne"] = {
387473,
},
["Dem Portal entrissen"] = {
387485,
},
["Hunde des Krieges"] = {
387488,
},
["Teleport to Safe Loc (DNT)"] = {
387489,
387499,
387505,
},
["Antorisches Arsenal"] = {
387494,
387496,
1250921,
1251000,
},
["Verteidigungsprotokoll"] = {
387497,
1279669,
1283770,
},
["Gedärme ziehen"] = {
387500,
416159,
},
["Gedärmziehstrahl"] = {
387503,
416160,
},
["Sturmböenstoß"] = {
387504,
454687,
},
["Fisch für die Suppe"] = {
387511,
387514,
387515,
387516,
387517,
387518,
},
["Fleischregen"] = {
387513,
},
["[DNT] Otter on Head"] = {
387519,
},
["Schritt nach Sleath"] = {
387520,
},
["Zum Buch zurückkehren"] = {
387523,
392557,
},
["Ner'zhuls Wille"] = {
387526,
421970,
},
["Spell [DNT]"] = {
387527,
388493,
399723,
399724,
399725,
399726,
401511,
463930,
1223232,
1223245,
1225379,
1225663,
1226510,
1226513,
1226514,
1226522,
1226523,
1226524,
1226526,
1226540,
1226629,
1226631,
},
["Bathoras makes potion [DNT]"] = {
387531,
},
["Bathoras holding potion [DNT]"] = {
387532,
},
["Kolgar holding gem [DNT]"] = {
387533,
391418,
},
["Erde beleben"] = {
387534,
},
["[DNT]Summon Meat"] = {
387536,
416188,
},
["Infernalischer Befehl"] = {
387549,
387552,
},
["Gewaltsames Erwachen"] = {
387550,
387553,
387558,
397213,
},
["Territorial"] = {
387554,
473066,
473096,
473110,
},
["Waterbolt: Target Selector [DNT]"] = {
387555,
},
["Erfüllte Tropfen"] = {
387559,
388610,
388619,
},
["Mystische Dämpfe"] = {
387564,
},
["Fokussierter Guss"] = {
387571,
},
["Schnitzer der Qalashi"] = {
387572,
},
["Mit Goblingyrokopter fliegen"] = {
387575,
387577,
},
["Gul'dans Ehrgeiz"] = {
387578,
387590,
},
["Give Earned Week 1 Credit"] = {
387586,
},
["Dummy ping - pings shrine invis bunny to start precast vfx [DNT]"] = {
387591,
},
["Verstärkter Eisenbaumharpunengriff"] = {
387594,
},
["Nekrotische Eruption"] = {
387608,
387609,
387610,
387611,
387612,
395032,
474084,
474085,
474087,
474152,
1216242,
1225377,
},
["Gesang der Toten"] = {
387614,
396376,
},
["Griff der Toten"] = {
387615,
387616,
1252586,
1252631,
},
["Seelenbrand: Blutsauger"] = {
387630,
394810,
},
["Ehrfurcht erwecken"] = {
387631,
},
["Seelenbrand: Dämonischer Zirkel"] = {
387633,
},
["Seelenbrand: Gesundheitsstein"] = {
387636,
},
["Besiegeltes Urteil"] = {
387640,
387643,
},
["Seelenbrand: Lebenslinie"] = {
387641,
419000,
419050,
},
["[DNT] Tuskarr Rescue Event - 001"] = {
387649,
},
["[DNT] Tuskarr Rescue Event - 002"] = {
387650,
},
["[DNT] Tuskarr Rescue Event - 003"] = {
387651,
},
["Wahnsinnige Magieüberladung"] = {
387653,
},
["Umhang der vielen Gesichter"] = {
387661,
395130,
},
["[DND] Air Elemental Channel Audio"] = {
387662,
},
["[DNT] Tuskarr Rescue Event - 004"] = {
387663,
},
["Permanent Feign Death ( Large Dark Blood Pool, no anim)"] = {
387665,
},
["Kitten Time Bubble [DNT]"] = {
387666,
},
["Flüchtige Erde"] = {
387668,
387684,
},
["Insigne des Sturmjägers"] = {
387671,
},
["[DNT] Cancel Caravan 1"] = {
387676,
393080,
},
["Flrgl Sprgl"] = {
387677,
},
["Drachenreiterjagd"] = {
387678,
388339,
},
["Notizen zur Schmiergranate mit Zielhilfe studieren"] = {
387679,
},
["Misdirection [DNT]"] = {
387682,
},
["Bronzener Rennenthusiast"] = {
387685,
},
["Sterias Obskuritätszauber"] = {
387686,
},
["[DNT] Blubberwall's Fury"] = {
387687,
},
["[DNT] Blubberwall's Charge"] = {
387688,
},
["Notizen zur urzeitlichen Dekonstruktionsladung mit Zielhilfe studieren"] = {
387689,
},
["Instabiler Elementarzusammenfluss"] = {
387690,
387767,
387790,
387863,
387865,
387866,
387874,
387876,
387877,
388037,
388242,
},
["Notizen zum Gravitationsverschieber mit Zielhilfe studieren"] = {
387692,
},
["Elektromagnetblitz 2000"] = {
387694,
388054,
},
["Flagge"] = {
387695,
},
["Kneel [DNT]"] = {
387700,
},
["Say To Player [DNT]"] = {
387701,
387702,
390476,
},
["Centaur Use Sitting [DNT]"] = {
387704,
},
["[DNT] Cancel Caravan 2"] = {
387705,
393081,
},
["[DNT] Cancel Caravan 3"] = {
387706,
393082,
},
["Aus Drachenbecher trinken"] = {
387707,
},
["Tyrs Zorn"] = {
387708,
387711,
387714,
387717,
387858,
387900,
400459,
1248710,
1248718,
1248721,
1272484,
1276831,
},
["[DNT] Treemouth defeated"] = {
387709,
},
["Schnitzer tragen"] = {
387710,
},
["[DNT] Gutshot defeated"] = {
387712,
},
["[DNT] Three bosses defeated"] = {
387713,
},
["Das wird wehtun"] = {
387718,
},
["Blasen"] = {
387724,
387731,
411145,
411168,
411169,
421484,
452485,
463209,
463233,
},
["Schlüpfriges Sekret"] = {
387729,
},
["Ping Duckling Summons Universal (This One Works) [DNT]"] = {
387733,
},
["Tektonischer Beschuss"] = {
387734,
388393,
388396,
},
["Reverse Cast Ride Seat 1 - Rescue Centaur 1"] = {
387735,
},
["Bollwerk der Ordnung"] = {
387740,
453043,
},
["Eagle VFX [DNT]"] = {
387741,
},
["Taivan rufen"] = {
387744,
},
["Ping sheep and summon dog - player uses whistle [DNT]"] = {
387745,
},
["Lava Emerge [DNT]"] = {
387747,
},
["[DNT] Cause a Hearth Cast"] = {
387751,
},
["Kill Credit: Historical Event"] = {
387753,
},
["Tranwalls Wut"] = {
387754,
387756,
},
["[DNT] Player Catch Fire - Area Trigger"] = {
387757,
},
["Allheilmittel"] = {
387761,
387763,
},
["Combat Phase 1 Aura"] = {
387771,
},
["[DNT] I Am Beam"] = {
387772,
},
["Artefaktlokalisierer aktivieren"] = {
387773,
},
["[DND] Jump Credit"] = {
387774,
},
["[DNT] Talk to Freshscale: Random Response"] = {
387776,
},
["Gebietendes Licht"] = {
387781,
},
["Sturmbarrikade"] = {
387783,
},
["Whirlpool Visual Spell [DNT]"] = {
387785,
},
["Regenerative Magie"] = {
387787,
},
["Irrende Seiten"] = {
387789,
387799,
},
["Göttlicher Einblick"] = {
387805,
},
["Platsch!"] = {
387806,
387809,
417718,
1298522,
1298523,
1304370,
},
["Zeitmanipulation"] = {
387807,
},
["Massive Felsbrocken"] = {
387811,
387813,
387822,
387850,
387856,
},
["Timing Aura [DNT]"] = {
387816,
387817,
387818,
387819,
387820,
},
["Seelenerfüllte Waffe"] = {
387824,
},
["Zerreißendes Schlitzen"] = {
387826,
},
["Knochentalisman aus fliegenden Fischen"] = {
387827,
},
["Fischernetz von Iskaara"] = {
387828,
},
["Destroy Item if Item Cast [DND]"] = {
387829,
},
["Energiesteuerung der Maruuk"] = {
387830,
},
["Harpune von Iskaara"] = {
387831,
},
["Eisaxt von Iskaara"] = {
387832,
},
["Poliertes Basaltarmband"] = {
387833,
},
["Barrier Cosmetic"] = {
387834,
},
["Barrier Cosmetic Small"] = {
387835,
},
["Eisenbaumharpunengriff"] = {
387836,
},
["[DNT] Cancel Centaur Spirits Max Energy Aura"] = {
387837,
},
["Targeting Test [DNT]"] = {
387840,
},
["[DNT] Azmerloth Teleport - Out of Bounds"] = {
387841,
},
["Astralbombe"] = {
387843,
},
["Astralnova"] = {
387848,
},
["Sturm verdichten"] = {
387849,
387857,
},
["Channel: Commune with Elements [DNT]"] = {
387853,
},
["Schicksalsbarriere"] = {
387854,
387855,
},
["Jungtier ziehen"] = {
387860,
},
["Störender Impuls"] = {
387862,
},
["Ausrüstung tragen"] = {
387871,
},
["Cosmetic - Beaver Kit Holding a Log [DNT]"] = {
387872,
},
["Ausrüstung fallen lassen"] = {
387873,
},
["Ausrüstung abgeben"] = {
387875,
},
["Teufelshäscher-Rückstoß"] = {
387883,
},
["Heilerin Selbekh beschwören"] = {
387884,
},
["[DNT] Dismount Gerithus"] = {
387887,
},
["Häschertritt"] = {
387888,
},
["Taktiken der Jagdführerin"] = {
387889,
387890,
},
["Gracus' Kinder"] = {
387892,
},
["Ingot Leaves - Condition Check [DNT]"] = {
387901,
},
["Consume Primal Deconstruction Charge Q2 On Fail (DNT)"] = {
387908,
},
["Astraler Wirbelwind"] = {
387910,
387932,
1270331,
1270340,
1270346,
1270349,
1279630,
},
["[DNT]Warding Console Activation"] = {
387925,
},
["[DNT] Nokhud Force Reaction"] = {
387926,
},
["Verweilende Erleuchtung"] = {
387927,
},
["Artifact Fragments (DNT)"] = {
387929,
},
["Schicksalspartikel"] = {
387936,
},
["[DNT] Check for Quest"] = {
387938,
},
["Überschreibungszauber"] = {
387939,
},
["Überschreibungszauber mit verzögertem Einsatz"] = {
387940,
},
["Umgeleitete Essenz"] = {
387943,
387982,
387997,
388029,
388198,
388202,
397431,
},
["Bären werfen"] = {
387944,
},
["[PH] Wind Proto-Drake"] = {
387948,
},
["Himmlischer Schild"] = {
387955,
},
["Bärengeschoss werfen"] = {
387963,
},
["[DNT] Tuskarr Support"] = {
387964,
},
["Waterwhirl [DNT]"] = {
387967,
},
["[DND] Area Trigger Med Display"] = {
387968,
},
["[DND] Area Trigger High Display"] = {
387969,
},
["Himmlische Vorahnung"] = {
387970,
},
["Lehren der Satyrn"] = {
387972,
},
["Fahrzeugleiter aktivieren"] = {
387978,
},
["Junges tragen"] = {
387980,
},
["Jump to Center [DNT]"] = {
387981,
},
["Illumination"] = {
387993,
414378,
},
["Unendliches Licht"] = {
387998,
394709,
1271221,
},
["Nahrung"] = {
388003,
},
["Metzelnde Schläge"] = {
388004,
393931,
},
["Strahlender Retter"] = {
388005,
},
["Avenging Wrath: Might (NYI)"] = {
388006,
},
["Zersetzte Verteidigung"] = {
388016,
},
["Taivanfahrzeug abbrechen"] = {
388021,
},
["Jadefeuerlehren"] = {
388026,
467293,
},
["Einziger Überlebender"] = {
388039,
},
["Natürliches Durchhaltevermögen"] = {
388042,
},
["[DNT] Waiting for High Five"] = {
388050,
},
["Time Punch: Force Normal [DNT]"] = {
388051,
395734,
},
["Azurgewobene Gewänder"] = {
388055,
393768,
393987,
},
["Wächterschutz"] = {
388057,
393777,
},
["Azurgewobenes Gewand"] = {
388061,
388064,
},
["Lauf, Knallentchen, lauf!"] = {
388062,
},
["Gewölberune"] = {
388063,
388065,
388072,
},
["[DNT] Hold Cauldron"] = {
388066,
},
["[DNT] Hold Meat"] = {
388071,
388073,
},
["Ensemble: Blutrote Valdrakkenkleidung"] = {
388075,
},
["Ensemble: Azurblaue Valdrakkenkleidung"] = {
388076,
},
["Ensemble: Schwarze Valdrakkenkleidung"] = {
388077,
},
["Ring Out Bubble"] = {
388078,
388087,
388120,
},
["Ensemble: Grüne Valdrakkenkleidung"] = {
388079,
},
["Ensemble: Bronzene Valdrakkenkleidung"] = {
388080,
},
["Jump to Platform [DNT]"] = {
388082,
},
["Gletscherschild"] = {
388084,
},
["Magieknabberer"] = {
388085,
},
["Blutroter Protowelpe"] = {
388086,
},
["Banner der roten Drachen"] = {
388088,
},
["Banner der schwarzen Drachen"] = {
388089,
},
["Banner der blauen Drachen"] = {
388090,
},
["Banner der bronzenen Drachen"] = {
388091,
},
["Banner der grünen Drachen"] = {
388092,
},
["[DNT] Centaur Spirits RP Visual"] = {
388093,
},
["Zerstörerischer Wind"] = {
388100,
388101,
},
["[DNT] Out of Bounds - Safe"] = {
388102,
},
["Ritual der Entweihung"] = {
388104,
389029,
395680,
},
["[DNT] Gravelord Area Trigger"] = {
388105,
},
["Initiative"] = {
388108,
391215,
1261044,
1261108,
},
["Teufelsfeuerherz"] = {
388109,
},
["Elende Niederlage"] = {
388110,
391369,
},
["Mit allen Mitteln"] = {
388114,
394486,
395020,
395039,
395040,
395041,
395042,
},
["[DNT] Charge to Random Nearby Loc"] = {
388117,
},
["Den Feind kennen"] = {
388118,
},
["Blick des Himmelsschauers"] = {
388119,
388142,
},
["[DNT] Start Conversation Page 1"] = {
388124,
},
["[DNT] Start Conversation Page 2"] = {
388130,
},
["[DNT] Start Conversation Page 3"] = {
388136,
},
["[DNT] Start Conversation Page 4"] = {
388138,
},
["[DNT] Start Conversation Page 5"] = {
388139,
},
["[DNT] Start Conversation Page 6"] = {
388140,
},
["[DNT] Start Conversation Page 7"] = {
388141,
},
["[DNT] OnAccept Line - 1 - Ping Hopper"] = {
388143,
},
["Heard: Story 1 [DNT]"] = {
388144,
},
["Heard: Story 2 [DNT]"] = {
388145,
},
["Heard: Story 3 [DNT]"] = {
388146,
},
["Heard: Story 4 [DNT]"] = {
388147,
},
["Heard: Story 5 [DNT]"] = {
388148,
},
["Heard: Story 6 [DNT]"] = {
388149,
},
["Schlüpfriger Fels"] = {
388153,
389426,
396087,
},
["Slippery Rock: Target Selector [DNT]"] = {
388154,
},
["Unlock Next Story [DNT]"] = {
388155,
},
["Slippery Rock: Lose Grip [DNT]"] = {
388156,
},
["[DNT] Speak Line - 2 - Ping Pilot"] = {
388160,
},
["Tarjins nächste Geschichte"] = {
388161,
},
["Oschi beschwören - Flunk'ranka"] = {
388162,
},
["[DNT] Hold SOUP"] = {
388164,
},
["Relikt der Zentauren der Maruuk"] = {
388165,
388169,
},
["Artefakt der Drachenschuppenexpedition"] = {
388166,
388170,
},
["Artefakt der Tuskarr von Iskaara"] = {
388167,
388171,
},
["Relikt des Valdrakkenabkommens"] = {
388168,
388172,
},
["Drachenreiten freigeschaltet"] = {
388174,
},
["[DNT] OnSummon Line - Ping Pilot"] = {
388176,
413831,
413833,
},
["[DNT] Test Floating Accuracy"] = {
388178,
},
["Kammerexplosion"] = {
388180,
},
["Kristallrücken ziehen"] = {
388181,
},
["Splitterschild"] = {
388185,
388192,
},
["[DNT] Summon Pet Musken - Stablemaster"] = {
388186,
},
["Drachenreittalente lernen"] = {
388187,
},
["Bergskarabäus treten"] = {
388188,
},
["Administer Medicine Gossip Cast [DNT]"] = {
388189,
},
["[DNT] Kid Eat SOUP"] = {
388190,
},
["Jadefeuerstampfen"] = {
388193,
388195,
388196,
388197,
388199,
388201,
388203,
388204,
388205,
388207,
457974,
1248812,
1248815,
1268808,
},
["Shard Shield Periodic [DNT]"] = {
388194,
},
["Shard Shield Death [DNT]"] = {
388200,
},
["Stay Awhile Available [DNT]"] = {
388209,
},
["[DNT] Decay Missile Visual"] = {
388210,
},
["Gabe der Erhabenen"] = {
388212,
},
["Elementarerzvorkommen überladen"] = {
388213,
},
["Gebüsch der Verborgenheit"] = {
388214,
401524,
},
["Äxte tragen"] = {
388217,
},
["Beruhigende Verschmelzung"] = {
388218,
388219,
388220,
},
["Käferverfolgungsaura"] = {
388221,
},
["Riesenschneeball"] = {
388225,
},
["Summon Emberthal [DNT]"] = {
388226,
388227,
403554,
407450,
},
["Trainingsattrappe der Tuskarr"] = {
388229,
},
["Vexamus energetisieren"] = {
388230,
388462,
},
["Verschleiß"] = {
388231,
},
["Tablet 1 Ghosts Killed Ping Summons [DNT]"] = {
388232,
},
["Gyrokopterexplosion"] = {
388233,
},
["Dummy Copy 01"] = {
388234,
},
["Dummy Copy 02"] = {
388236,
},
["Glücklich und gesund"] = {
388237,
},
["Channel: Storm Eagle Drain Life [DNT]"] = {
388238,
},
["Drachenkopfaal"] = {
388240,
},
["Geräucherte Meeresschlange"] = {
388241,
},
["Verdauungsstörungen..."] = {
388244,
},
["Schlepper der Tarasek erschaffen"] = {
388246,
},
["Fragment in der Hand"] = {
388247,
},
["Gezackte Serevitharpunenspitze"] = {
388249,
},
["Seerankenharpunenseil"] = {
388250,
},
["Geflochtenes Seerankenharpunenseil"] = {
388251,
},
["Drakoniumnetzgewichte"] = {
388252,
},
["Dichte Drakoniumnetzgewichte"] = {
388253,
},
["Imbuknoten"] = {
388254,
},
["Doppelter Imbuknoten"] = {
388255,
},
["[DNT] Whelp Sauna"] = {
388256,
},
["Ensemble: Lederrüstung des Tuskarrhändlers"] = {
388257,
},
["Reisesuppentopf der Tuskarr"] = {
388258,
},
["Torheit des Fischers"] = {
388259,
395743,
395746,
395749,
395757,
395762,
395795,
395800,
395897,
395927,
},
["Gummiartiger Fischkopf"] = {
388261,
},
["Sitzsack mit blauem Bezug"] = {
388262,
},
["Lastschlitten von Iskaara"] = {
388263,
},
["Magische Truhen der Dracheninseln"] = {
388264,
},
["Vergrabene Schätze und die Spuren, die sie hinterlassen"] = {
388265,
},
["Send Event - Bellocq"] = {
388266,
},
["Gebrauchte Vermessungsgeräte"] = {
388267,
},
["Schwarzer Flatterkäfer"] = {
388268,
},
["Magisch gebundene Nachricht"] = {
388270,
},
["Nefarians Bollwerk"] = {
388271,
},
["Späherpacks der verschollenen Expedition"] = {
388272,
},
["Nefarians Rache"] = {
388273,
},
["Extraktion: Erwecktes Feuer"] = {
388274,
},
["Kompass des Wegfinders"] = {
388275,
},
["Katalogisierungsexpeditionen"] = {
388276,
},
["Unerschrockener Forscher"] = {
388278,
},
["Robuste Expeditionsschaufel"] = {
388279,
},
["Extraktion: Erweckter Frost"] = {
388280,
},
["Extraktion: Erweckte Erde"] = {
388281,
},
["Extraktion: Erweckte Luft"] = {
388282,
},
["Barren beschwören"] = {
388286,
388287,
},
["Test - Burning Chain"] = {
388289,
},
["[DND] Attempted to Reclaim Supplies"] = {
388298,
},
["Wildes Reißen"] = {
388301,
},
["Wütender Ausbruch"] = {
388302,
388306,
388309,
},
["Relikte der Titanen"] = {
388303,
},
["Eisiges Trampeln"] = {
388305,
},
["OnLunkerr Handler (Harpooned!) (Pacify)"] = {
388307,
},
["Tablet 3 Ghost Killed Ping Summons [DNT]"] = {
388311,
},
["Tablet 3 Ping Summons [DNT]"] = {
388312,
},
["Kalec Glowy [DNT]"] = {
388313,
},
["Taivan ist in Bewegung"] = {
388315,
},
["Zunderkasten"] = {
388319,
},
["Kalecgos' Hilfe"] = {
388320,
394760,
396403,
},
["Gebrochene Säulen"] = {
388321,
388333,
},
["Beschwört Kalecgos' Spiegelbild"] = {
388322,
},
["Keep Leather Ball Handy [DND]"] = {
388325,
},
["Taivan hat angehalten"] = {
388326,
397183,
397201,
},
["Discard Ball [DND]"] = {
388327,
},
["Drachenreiterkultivierung"] = {
388330,
388338,
},
["Geruch der duftenden Pflanze"] = {
388331,
},
["Overload - Hardened (DNT)"] = {
388336,
388394,
388554,
},
["Zwielichtaegis"] = {
388343,
},
["Cosmetic Taxi Path Stalker"] = {
388344,
},
["Oschi beschwören - Seereel"] = {
388351,
389394,
},
["Oschi beschwören - Moth'go"] = {
388352,
389396,
},
["[DND] Temporary Elemental Vessel Turn In at AT"] = {
388372,
388419,
},
["Entsetzliches Kreischen"] = {
388374,
400057,
433728,
},
["Drachenreiterbarmherzigkeit"] = {
388380,
},
["Tuskarrschlag"] = {
388383,
},
["Monotone Vorlesung"] = {
388392,
},
["Unter schwerem Balken eingeklemmt"] = {
388395,
},
["[DNT] Dead Marker"] = {
388397,
388422,
388423,
},
["[DNT] Remove Pinned by Heavy Beam"] = {
388404,
388405,
388406,
},
["In den Topf springen"] = {
388417,
},
["Verstoßen"] = {
388420,
388486,
388507,
388515,
388522,
388526,
388527,
},
["Verschmelzende Wogen"] = {
388421,
},
["Ruinöse Hülle"] = {
388431,
398817,
},
["Iskaarasuppe"] = {
388434,
388441,
388442,
388443,
388444,
388445,
},
["Flammenwerferfackel"] = {
388464,
388465,
433178,
433433,
433707,
473036,
},
["Reapply Carrying Kit Aura and Stealth [DNT]"] = {
388466,
},
["Charred (DNT)"] = {
388470,
},
["Spark Banish - Visual Only"] = {
388476,
},
["Shaman 1 Kill Credit (DNT)"] = {
388482,
},
["Shaman 2 Kill Credit (DNT)"] = {
388483,
},
["Shaman 3 Kill Credit (DNT)"] = {
388484,
},
["Eichelernter"] = {
388487,
},
["Verängstigter Drachenschuppenforscher"] = {
388489,
},
["Drachenschuppenforscher retten"] = {
388490,
},
["Mitreiten"] = {
388501,
388588,
388598,
388599,
388600,
388602,
390106,
390107,
390108,
390109,
390110,
417771,
422785,
422797,
423827,
423828,
423829,
427487,
427490,
427495,
427496,
428018,
428020,
428079,
428080,
440734,
440744,
440751,
440752,
440773,
440774,
456820,
456869,
474226,
474227,
},
["Baummauls eitriger Splitter"] = {
388503,
395175,
395178,
},
["Ausufernde Heilung"] = {
388508,
388509,
388510,
},
["Tee der Fülle"] = {
388517,
388524,
388525,
393988,
},
["Tee des Gleichmuts"] = {
388518,
388519,
388520,
393460,
},
["Brechende Falle"] = {
388521,
},
["Dragons! [DNT]"] = {
388530,
396892,
},
["Send Event, 3A and 3B Accepted"] = {
388531,
},
["Kolgar holding drink [DNT]"] = {
388533,
},
["Player holding drink [DNT]"] = {
388534,
},
["Flunkergesang"] = {
388538,
},
["Riesiges Brüllen"] = {
388542,
394362,
},
["Borkenbrecher"] = {
388544,
},
["Lubbins bandagieren"] = {
388553,
},
["Einfacher Schuss"] = {
388556,
},
["Foliant der instabilen Macht"] = {
388559,
388560,
388583,
389343,
391290,
432777,
433915,
433954,
433956,
433957,
433958,
434233,
},
["[DNT] Player Vehicle Summon"] = {
388561,
},
["Ansammelnder Nebel"] = {
388564,
388566,
},
["Fohlenübungsbogen"] = {
388565,
},
["Verästeln"] = {
388567,
388622,
388623,
388624,
388625,
388626,
388630,
},
["Overload - Molten (DNT)"] = {
388570,
},
["Großer Schneeball"] = {
388573,
},
["Losreißen (Netz)"] = {
388574,
},
["Fleischgeschosse"] = {
388575,
388584,
388605,
388971,
389273,
},
["[DNT] Push Quest - Siege on Dragonbane Keep"] = {
388576,
},
["Arcane Subterfuge [DNT]"] = {
388579,
},
["Klauenklemme"] = {
388585,
},
["Arcane Escape [DNT]"] = {
388586,
},
["Gnoll Back Banner [DNT]"] = {
388589,
},
["Wurfrätsel: Leckerli"] = {
388590,
},
["Mischrätsel: Leckerli"] = {
388591,
},
["Friedliche Heilung"] = {
388593,
},
["Bindungseis"] = {
388595,
388757,
388767,
388769,
389953,
389954,
389960,
},
["[PH] Skill Increase"] = {
388597,
},
["Nachhallendes Echo"] = {
388604,
},
["[DNT] Decay Gnoll Beam"] = {
388607,
},
["MINI Projection Activates (Cosmetic)"] = {
388612,
},
["Gegner anpingen"] = {
388613,
388614,
},
["Unujaak water bubble [DNT]"] = {
388617,
},
["Sturmseele"] = {
388621,
},
["Fahrzeug zuweisen"] = {
388627,
},
["Passagierüberschreibung"] = {
388632,
},
["Instabiler Strom"] = {
388638,
388643,
388645,
388646,
388647,
388692,
389507,
389582,
389698,
389699,
},
["Erbrochener Flunkschatzbeutel"] = {
388639,
},
["Gefrorener Raureifflossenthunfisch"] = {
388640,
},
["Recognize Iskaaran Fishing Net [DND]"] = {
388641,
},
["Delayed Cast Recognize Iskaaran Fishing Net [DND]"] = {
388642,
},
["Instabiler Setzling"] = {
388654,
},
["Cosmetic - SitChairMed (Lower Body Anim Kit) - Breakable [DNT]"] = {
388655,
},
["Bereit zum Schmieden"] = {
388658,
},
["Beruhigende Präsenz"] = {
388664,
424526,
424530,
1234549,
},
["Channel: Sharpen Sword (T3) [DNT]"] = {
388666,
},
["Gefrorene Fangzähne"] = {
388669,
},
["Dicke Luft"] = {
388671,
},
["Initiative des Himmelsreiters"] = {
388672,
},
["Wildheit von Xuen"] = {
388674,
},
["Murloc"] = {
388675,
388678,
1291227,
1291228,
1291229,
1291230,
1292324,
},
["First bee warning [DNT]"] = {
388677,
},
["Flüchtige Nebel"] = {
388681,
},
["Feuerbereit"] = {
388687,
},
["Großes Mrgrglhjorn"] = {
388689,
396963,
396965,
396966,
396968,
},
["Anfeuern"] = {
388690,
},
["Hidden Key [DNT]"] = {
388693,
388995,
388999,
},
["Dragon Chair Object Activation [DNT]"] = {
388697,
},
["Rasendes Wegputzen"] = {
388698,
388708,
388714,
},
["Ping Duckling Summons (This One Works) [DNT]"] = {
388700,
390141,
390143,
390146,
},
["Arkane Übertragung"] = {
388704,
},
["[DNT] Remove Quest Item"] = {
388705,
389528,
},
["Pelzbündel tragen"] = {
388709,
},
["Verzaubernder Blitz"] = {
388715,
},
["Water Vortex [DNT]"] = {
388718,
},
["[PH] Perception Increase"] = {
388723,
},
["Fish jump to net [DNT]"] = {
388725,
},
["[PH] Finesse Increase"] = {
388726,
},
["Feuerspurbereiter"] = {
388729,
388733,
},
["Gorlocs \"Leckerli\""] = {
388730,
},
["[DNT] Cosmetic Phase Aura - Drakonid"] = {
388732,
},
["[DNT] Brazier Necro Flame"] = {
388734,
},
["[DNT] Cosmetic Phase Aura - Djaradin"] = {
388736,
},
["[DNT] Brazier Soul Flame"] = {
388738,
},
["Reiner Verfall"] = {
388739,
393935,
},
["Uralte Konkordanz"] = {
388740,
389391,
},
["[DNT] I Am Pelt Bundle"] = {
388742,
},
["Arkane Trägheit"] = {
388746,
388753,
388864,
},
["Kill Credit: Destroy Half Arch 1 [DNT]"] = {
388748,
},
["Kill Credit: Destroy Bone Pile [DNT]"] = {
388749,
},
["Kill Credit: Destroy Dragon Rubble [DNT]"] = {
388751,
},
["Kill Credit: Destroy Dragon Table 1 [DNT]"] = {
388752,
},
["10.0 Lowlands - Smoldering Perch - Q03 - Boss - Cygenoth Transformation (CCC)"] = {
388754,
},
["Seelensucherpfeil"] = {
388755,
},
["[DNT] Escape Rope"] = {
388756,
},
["Wilde Wellen"] = {
388758,
388760,
388786,
388788,
},
["[DNT] Post Tyrhold Aura"] = {
388761,
},
["Zangengriff"] = {
388764,
1270432,
},
["Kill Credit: Destroy Half Arch 1a [DNT]"] = {
388765,
},
["Ohuna reiten"] = {
388766,
},
["Kill Credit: Destroy Dragon Table 2a [DNT]"] = {
388768,
},
["Erdrückendes Miasma"] = {
388770,
388773,
388777,
},
["Kill Credit: Destroy Dragon Brazier [DNT]"] = {
388771,
},
["Krabbenlos"] = {
388774,
},
["[DNT] Granyth Energy"] = {
388776,
},
["[DNT] Granyth Energize (Fills in 27s)"] = {
388778,
},
["Weg des Kranichs"] = {
388779,
389325,
389328,
},
["Murlocgestalt"] = {
388780,
413808,
},
["Disarm Aura [DNT]"] = {
388783,
},
["Weapon Visual Kolgar [DNT]"] = {
388784,
},
["Weapon Visual Duroz [DNT]"] = {
388785,
},
["Quest Abbrechen: Klettern (Dreck) (JDA)"] = {
388787,
},
["Schlummernder Peitscher"] = {
388789,
},
["Dok Charlys dringende Nachricht"] = {
388790,
},
["Maintain Aura: Doc Nanners [DNT]"] = {
388791,
},
["Despawn Instantly [DNT]"] = {
388792,
391010,
391355,
391364,
410665,
425520,
1279793,
},
["Kill Credit: Healed Whelp Interact"] = {
388793,
},
["Run Away [DNT]"] = {
388794,
391007,
391354,
391362,
410547,
425514,
1279782,
},
["Beladen mit Pelzbündel"] = {
388795,
},
["Drakonisches Rezept in der Flasche"] = {
388800,
},
["Altes Rezept in der Flasche"] = {
388802,
},
["Throw Ball Back [DND]"] = {
388803,
},
["Überglücklich"] = {
388805,
},
["Catch [DND]"] = {
388806,
},
["Anmut des Kranichs"] = {
388811,
},
["Lebhafte Belebung"] = {
388812,
392883,
},
["Geschwinde Stärkung"] = {
388813,
},
["Eisenhüllengebräu"] = {
388814,
},
["Arkane Vergrößerung"] = {
388818,
},
["Arkane Komprimierung"] = {
388819,
},
["Kraftvakuum"] = {
388820,
388821,
388822,
454362,
},
["Cosmetic - Baby Turtle Sitting on a Log [DNT]"] = {
388823,
},
["Channel: Watering Plants [DNT]"] = {
388824,
425256,
},
["Fähigkeitsausruf: Arkane Eruption"] = {
388826,
},
["Erleuchtetes Potenzial"] = {
388828,
},
["Explosive Elemente"] = {
388829,
},
["Furor des Kampfes"] = {
388830,
},
["Osoria spricht"] = {
388831,
},
["Verbrühende Flammen"] = {
388832,
},
["Duck Standing on Turtle [DNT]"] = {
388833,
},
["Fähigkeitsausruf: Kristallines Brüllen"] = {
388834,
388836,
388837,
},
["Trauerndes Klagen"] = {
388835,
},
["[DNT] Summon Flame Sentry"] = {
388838,
},
["Fähigkeitsausruf: Entfesselte Zerstörung"] = {
388839,
},
["Fähigkeitsausruf: Spielercharaktertod"] = {
388840,
388842,
},
["Weitreichender Wirbel"] = {
388846,
},
["Schnelldiffusion"] = {
388847,
},
["Kranichvortex"] = {
388848,
},
["Arkaner Arrest"] = {
388851,
},
["Singender Stein als Miniatur"] = {
388855,
388860,
388878,
388879,
388880,
388881,
396588,
},
["Berührung des Tigers"] = {
388856,
},
["Infusorsprungansturm"] = {
388859,
},
["RP Skip [DNT]"] = {
388861,
390125,
397821,
419704,
422749,
437087,
1287709,
},
["Ketten der Mrgrlung"] = {
388869,
},
["[DNT] Decay Gnoll Creature Death"] = {
388871,
},
["Verbesserte Entgiftung"] = {
388874,
},
["Kill Credit: Coneflower [DNT]"] = {
388890,
},
["Kill Credit: Shallowlily [DNT]"] = {
388891,
},
["Kill Credit: Water Vial [DNT]"] = {
388892,
},
["Arkane Stasis abbrechen"] = {
388893,
},
["Bürsten"] = {
388896,
1249545,
1249546,
1254957,
},
["Feuerprobe von Nokhudon VO Abklingzeitaura"] = {
388904,
},
["Launen des Schicksals"] = {
388905,
},
["Cleanup: Coneflower [DNT]"] = {
388907,
},
["Cleanup: Shallowlily [DNT]"] = {
388908,
},
["Zertrennendes Schlitzen"] = {
388911,
388912,
},
["Sturmie"] = {
388913,
},
["Push Potion [DNT]"] = {
388915,
},
["Spieltest: Nach Valdrakken teleportieren"] = {
388916,
},
["Eishülle"] = {
388918,
388920,
388949,
390306,
},
["Arkanen Arrest abbrechen"] = {
388919,
},
["Duroz Axe Stalker Appearance [DNT]"] = {
388921,
},
["Valdrakkenabkommen"] = {
388922,
},
["Explosionsartiges Erwachen"] = {
388923,
},
["Gestohlene Totems"] = {
388926,
},
["Verzweifelter Atem"] = {
388927,
},
["Negasprung"] = {
388928,
388936,
},
["Schriftstück des kritischen Treffers"] = {
388930,
},
["[DNT] Summon Riding Bakar"] = {
388932,
388938,
388989,
388990,
388992,
388994,
391838,
391839,
391841,
},
["Damage Taken Reduced by 90% [DNT]"] = {
388937,
},
["Heimtückischer Hinterhalt"] = {
388940,
388942,
388982,
388984,
},
["Weyrnruh, erstes Mal"] = {
388943,
},
["Belagerung der Drachenfluchfestung"] = {
388945,
},
["Drachenreitenweltquests"] = {
388947,
},
["Das Eis brechen"] = {
388948,
389317,
389319,
389323,
},
["Push Vessel [DNT]"] = {
388950,
},
["Unkontrollierte Energie"] = {
388951,
391280,
392086,
},
["Bonusvorräte I"] = {
388955,
},
["Questreihe: Valdrakken, Questreihe 1"] = {
388956,
},
["Rissatem"] = {
388957,
388958,
388976,
},
["Gemeinschaftliche Festmahle"] = {
388961,
},
["Fauliges Zubeißen"] = {
388962,
},
["Sagen des Champions der Tuskarr"] = {
388964,
},
["Ewigwährendes Horn des Lavaschwimmens"] = {
388966,
},
["Questreihe: Valdrakken, Questreihe 2"] = {
388967,
},
["Angellöcher"] = {
388968,
},
["Nokhudon Proving Grounds Reaction Trigger - Low Health"] = {
388969,
},
["Nokhudon Proving Grounds Reaction Trigger"] = {
388970,
},
["Bonusvorräte II"] = {
388972,
},
["Ruf nach der Familie"] = {
388974,
420776,
424701,
424787,
},
["Salamanther rufen"] = {
388977,
},
["Verbündeter der Drachen"] = {
388978,
},
["Titanenberührte Teleportation"] = {
388983,
390398,
},
["Fischtruhen"] = {
388985,
},
["Hit By \"Treat\" [DNT]"] = {
388986,
},
["Weapon Visual Duroz- Hand [DNT]"] = {
388987,
},
["Sturmblockade"] = {
388991,
389013,
389015,
},
["Alia Scene (DNT)"] = {
388993,
389004,
},
["Energieeruption"] = {
388996,
},
["[DNT] Throw Ingots"] = {
389000,
},
["[DNT] Throw Ingot"] = {
389003,
},
["Irideus' Energiekern"] = {
389005,
398052,
},
["Credit: Attune the Power Core"] = {
389008,
},
["[DNT] Ping Angry Swog"] = {
389009,
},
["Kill Credit: Shallowlily Spawn [DNT]"] = {
389010,
},
["Kill Credit: Power Core Fully Attuned"] = {
389012,
},
["Odyns Zornmodifikator"] = {
389014,
},
["Wellenlängendissonanz"] = {
389016,
},
["Rückkehr nach Maruukai"] = {
389017,
},
["Day Blocker Aura [DNT]"] = {
389018,
},
["Kugelkanonade"] = {
389019,
389020,
468880,
471419,
471574,
},
["von Iskaara"] = {
389021,
},
["Energiekern vollständig abgestimmt"] = {
389023,
},
["Sagen der Champions der Dracheninseln"] = {
389024,
},
["Dual Weapon Visual Kolgar [DNT]"] = {
389025,
},
["Kill Credit: Stone With Hole [DND]"] = {
389026,
},
["Kill Credit: Strong Sea Kelp [DND]"] = {
389027,
},
["Toxisch"] = {
389032,
425526,
},
["Urwind"] = {
389034,
},
["Boshafte Winde"] = {
389037,
389038,
389039,
},
["Geodenstücke beschwören"] = {
389041,
389042,
389043,
},
["Saat ausbrüten"] = {
389049,
389053,
389311,
389329,
389331,
389334,
389520,
},
["Anfängerglück"] = {
389051,
},
["Boshafter Sprung"] = {
389054,
389055,
},
["Titanenberührtes Portal"] = {
389057,
389127,
390400,
},
["[DNT] Summon Scale"] = {
389060,
},
["Helfende Bänder"] = {
389061,
},
["Kolgar Axe Stalker Appearance [DNT]"] = {
389062,
},
["Kern bei 20% - Unterhaltung beginnen"] = {
389063,
},
["Kern bei 60% - Unterhaltung beginnen"] = {
389064,
},
["Kern bei 100% - Unterhaltung beginnen"] = {
389065,
},
["Zugknopf aktivieren"] = {
389066,
},
["Zieht!"] = {
389067,
453597,
},
["Zieht! (Abschluss)"] = {
389069,
},
["Kolgar Drink Beer [DNT]"] = {
389070,
},
["Trigger Summons and Cancel Hunting Party"] = {
389071,
},
["Eine Sammlung meiner Selbst"] = {
389072,
389087,
389091,
389115,
},
["Feuerhologrammaufzeichnung"] = {
389073,
},
["Großzügige Goblingranate"] = {
389074,
},
["Zombifiziert"] = {
389075,
413830,
},
["Chose Ale [DNT]"] = {
389076,
},
["Chose Wine [DNT]"] = {
389077,
},
["Chose Tea [DNT]"] = {
389078,
},
["Chose Fruity [DNT]"] = {
389079,
},
["Münzexplosion"] = {
389083,
389111,
},
["Ein letzter Trunk"] = {
389084,
389085,
},
["Bakarbiss"] = {
389086,
},
["Drachenreiterset"] = {
389088,
389102,
},
["Eishologrammaufzeichnung"] = {
389089,
},
["Unerträglicher Geruch"] = {
389090,
389107,
},
["Helfender Bänderruck"] = {
389093,
},
["Windhologrammaufzeichnung"] = {
389094,
},
["Erdhologrammaufzeichnung"] = {
389095,
},
["Verfluchter Frostblitz"] = {
389096,
},
["Verfluchter Arkanblitz"] = {
389098,
},
["Kite Fall [DNT]"] = {
389100,
},
["Valthrux' Katastrophe"] = {
389101,
},
["Energiekernknopf aktivieren"] = {
389105,
},
["Kite Rope - Tuskarr [DNT]"] = {
389108,
},
["Zahn"] = {
389112,
},
["Klingenschluchtsegen"] = {
389114,
},
["Klingenschluchttalisman"] = {
389116,
},
["[DNT] End Story Ping"] = {
389121,
},
["Geschoren"] = {
389122,
},
["Scheren"] = {
389123,
},
["Energiekern einlegen"] = {
389124,
},
["Hornschreiterlasso"] = {
389130,
394296,
},
["Souls Freed Scene (DNT)"] = {
389132,
},
["Schriftstück des Tempos"] = {
389135,
},
["Schriftstück der Meisterschaft"] = {
389136,
},
["[DNT] End Story Ping - Scary"] = {
389137,
},
["Primalistengefängnis"] = {
389140,
389142,
389156,
},
["Fishing Net In Bounds [DNT]"] = {
389141,
},
["Echo der Höhle"] = {
389143,
},
["Lodernde Qual"] = {
389144,
389148,
},
["Ottuk Ping [DNT]"] = {
389145,
},
["[DNT]Accelerated Aging"] = {
389147,
389299,
389309,
},
["Schriftstück der Vielseitigkeit"] = {
389151,
},
["Butterfly Visual [DNT]"] = {
389155,
},
["Gletschersturm"] = {
389158,
389159,
389287,
389289,
},
["Schlachtrüstung der Nokhud erschaffen"] = {
389162,
397802,
397803,
},
["Zeitlose Sicht"] = {
389165,
389169,
},
["Crab Visual [DNT]"] = {
389167,
},
["Kämpfer der Nokhud"] = {
389168,
},
["Gugel des Feuerspuckers"] = {
389171,
389173,
},
["Sättigende Moschushirschspeise"] = {
389174,
},
["Igittigitt"] = {
389177,
},
["Unberechenbare Flammen"] = {
389182,
389183,
389184,
389188,
391705,
},
["First Rune Touched (DNT)"] = {
389185,
},
["Rune Drawing (DNT)"] = {
389186,
},
["Kill Credit: Burden Console [DNT]"] = {
389189,
},
["Kill Credit: Vigilance Console [DNT]"] = {
389197,
},
["Kill Credit: Judgment Console [DNT]"] = {
389198,
},
["Gorlockristalle"] = {
389199,
},
["Weißglockenpigment"] = {
389200,
},
["Schnelles Tauen"] = {
389204,
389205,
},
["[DNT] Transform"] = {
389206,
389207,
389208,
444613,
454707,
1300401,
},
["Gefrorener Portalstein"] = {
389209,
},
["Frostkoloss beschwören"] = {
389210,
389211,
389212,
},
["Springende Flamme"] = {
389213,
},
["Conjured Goods [DNT]"] = {
389215,
},
["Conjured Goods Stolen Area Trigger [DNT]"] = {
389216,
},
["[DNT] Bleeding Out"] = {
389217,
},
["Conjured Goods Stolen Proc [DNT]"] = {
389218,
},
["Eindämmungsvorrichtung"] = {
389219,
},
["Windausstoß"] = {
389221,
},
["[DNT]Plant a Flower"] = {
389222,
389224,
389225,
389226,
389227,
389228,
389230,
389231,
},
["Conjured Goods Stolen Proc Event [DNT]"] = {
389223,
},
["Blume pflanzen"] = {
389232,
389238,
},
["[DNT] Flower Planted"] = {
389237,
},
["[DNT] Sabellian Rep Turn-In"] = {
389241,
389256,
},
["Arcane Mana [DNT]"] = {
389248,
389252,
389340,
},
["Gezackte Blüten"] = {
389251,
389253,
},
["[DNT] Wrathion Rep Turn-In"] = {
389254,
389305,
},
["Wand geschmolzen - Gespräch beginnen"] = {
389259,
},
["[DNT]Give Fang Flap Fire Achievement"] = {
389265,
},
["IGC: Raszageth die Sturmfresserin (Wiederholung)"] = {
389281,
},
["[DNT] Incense Bowl"] = {
389282,
},
["Spielzeugente werfen"] = {
389283,
389288,
},
["Feuerstuhlschlüssel"] = {
389290,
},
["Hingabe des kritischen Treffers"] = {
389292,
},
["Hingabe des Tempos"] = {
389293,
},
["Hingabe der Meisterschaft"] = {
389294,
},
["Hingabe der Vielseitigkeit"] = {
389295,
},
["Schriftstück der Vermeidung"] = {
389297,
389397,
},
["Schriftstück des Lebensraubs"] = {
389298,
389398,
},
["Schriftstück der Geschwindigkeit"] = {
389300,
389400,
},
["Hingabe der Vermeidung"] = {
389301,
},
["Erinnerung an Nulltheria"] = {
389302,
},
["Hingabe des Lebensraubs"] = {
389303,
},
["Hingabe der Geschwindigkeit"] = {
389304,
},
["Leerenberührter Schrecken"] = {
389307,
389310,
},
["Nullschlag"] = {
389314,
426796,
426797,
426808,
426835,
1251682,
1254900,
1254910,
1254927,
1264295,
1266971,
},
["[DNT] Yuma Stopped Walking"] = {
389315,
},
["[DNT] Teleport to Random Dragon Isles Location"] = {
389316,
389332,
389333,
389335,
389336,
389337,
389338,
389339,
389341,
389342,
389344,
389345,
389346,
389347,
389349,
389350,
389352,
389354,
389355,
390226,
},
["Ping Emberthal Summon Tablet 1 [DNT]"] = {
389318,
},
["Ping Emberthal Summon Tablet 2 [DNT]"] = {
389320,
},
["Ping Emberthal Summon Tablet 3 [DNT]"] = {
389321,
},
["Flackernde Regression"] = {
389322,
401465,
},
["[DNT] Sound - Activate Test Sound Aura"] = {
389326,
},
["RP Scene Leymor Approach Convo"] = {
389330,
},
["Zauberereignisschub von 'Assassinen beschwören'"] = {
389348,
},
["RP Scene Leymor Defeat Convo"] = {
389351,
},
["[DNT] Teleport Target"] = {
389356,
},
["Echo des Infernos"] = {
389363,
},
["RP Scene Azureblade Defeat Convo"] = {
389365,
},
["Teufelssynergie"] = {
389367,
389372,
},
["RP Scene Books of Translocation Convo"] = {
389369,
},
["RP Scene Telash Defeat Convo"] = {
389370,
},
["RP Scene Umbrelskul Defeat Convo"] = {
389371,
},
["[DNT] I Am Sheep or Taivan"] = {
389373,
},
["RP Scene Wild Magic Convo"] = {
389374,
},
["Experiment des 3. Jahres Raute 302 Komma 5"] = {
389375,
},
["[DNT] Summon Pickup"] = {
389377,
},
["Echo der Tiefen"] = {
389378,
},
["RP Scene Telash Greywing Approach Convo"] = {
389379,
},
["RP Scene Umbreskul Approach Convo"] = {
389380,
},
["Mit Harpune verfehlt"] = {
389381,
},
["RP Scene Azureblade Approach Convo"] = {
389382,
},
["[DNT] Kill Credit - Yak Milk Pudding Purchased"] = {
389383,
},
["Echo der Höhen"] = {
389384,
},
["Im'bunatas Segen"] = {
389385,
},
["Emberthal Fire Channel [DNT]"] = {
389386,
},
["Magisches Energiefeld"] = {
389388,
},
["Im'bunatas Zorn"] = {
389392,
389408,
395060,
},
["Geldschlacht!"] = {
389393,
},
["Auf Geld stehen"] = {
389399,
},
["Anmutiges Ausweichen"] = {
389403,
389624,
389625,
389626,
},
["Regenerativer Lebensraub"] = {
389404,
389984,
389995,
389998,
},
["Schnelle Heimkehr"] = {
389405,
390001,
390002,
390004,
},
["Titanversetztes Drakoniumvorkommen"] = {
389406,
},
["Urdrakoniumvorkommen"] = {
389409,
},
["Erweckte Werte"] = {
389410,
},
["Wachsende Kristalle"] = {
389411,
},
["Gehärtetes Drakoniumvorkommen"] = {
389413,
},
["Spider Ambient Scene (DNT)"] = {
389415,
},
["Bewegungsbeschleunigung"] = {
389416,
390112,
390113,
390114,
},
["Reserve der Intelligenz"] = {
389417,
390116,
390117,
390119,
},
["Anhaltende Stärke"] = {
389419,
390120,
390121,
390122,
},
["Wutentbranntes Drakoniumvorkommen"] = {
389420,
},
["Examine Explosives Clue (DNT)"] = {
389421,
},
["Yu'lons Segen"] = {
389422,
},
["Ohunabegleiter"] = {
389429,
},
["Abschreckende Flamme"] = {
389431,
},
["Funken der Genialität erzeugen"] = {
389432,
391331,
},
["Fluch der Finsterzähne"] = {
389435,
},
["Ice Visual [DNT]"] = {
389436,
},
["Energiekern abstimmen"] = {
389437,
},
["[DNT] Test - Wolf Mask"] = {
389440,
},
["Neuer Kern installiert"] = {
389445,
},
["Nullifikationsimpuls"] = {
389446,
454600,
},
["Warnradius"] = {
389447,
},
["RP Scene Telash Defeat Teleport"] = {
389451,
},
["RP Scene Umbreskul Defeated Teleport"] = {
389452,
},
["Eismacht [DNT]"] = {
389453,
389454,
},
["[DNT] Teleporter to Academy - Area Trigger Visual"] = {
389455,
},
["Turmteleport"] = {
389456,
},
["Von magischer Energie umgeben"] = {
389457,
},
["Drakoniumflöz"] = {
389458,
},
["Geschmolzenes Serevitvorkommen"] = {
389459,
},
["Reiches Serevitvorkommen"] = {
389460,
},
["Titanenberührtes Serevitvorkommen"] = {
389461,
},
["Urserevitvorkommen"] = {
389462,
},
["Gehärtetes Serevitvorkommen"] = {
389463,
},
["Wutentbranntes Serevitvorkommen"] = {
389464,
},
["Serevitflöz"] = {
389465,
},
["Steamy Romance Novel Signing [DNT]"] = {
389470,
},
["Scharfes Flunkgift"] = {
389472,
389473,
389476,
},
["Aquanova"] = {
389474,
389475,
},
["Eisiger Schwall"] = {
389477,
389482,
},
["Ruf ins Jenseits"] = {
389478,
},
["Brise des Ebenenläufers"] = {
389479,
390098,
390099,
390100,
},
["Sicherheit des Reiters"] = {
389480,
390102,
390103,
390104,
},
["Tor des sengenden Feuers"] = {
389481,
},
["Tor der rauschenden Winde"] = {
389483,
},
["Lehm des Hüters"] = {
389484,
},
["[DNT] Spirit Form"] = {
389485,
},
["Kauterisierung"] = {
389487,
},
["RP Scene Telash Defeated Teleport"] = {
389491,
},
["Funke der Ursprünglichen"] = {
389498,
390529,
390546,
390579,
392038,
},
["Mentale Zerrüttung"] = {
389499,
},
["Insigne der Drachenschuppenexpedition"] = {
389500,
389664,
395658,
396830,
},
["Schwurbrosche des roten Drachenschwarms"] = {
389501,
},
["Insigne der Tuskarr von Iskaara"] = {
389502,
389667,
395659,
396832,
},
["Bakarbegleiter"] = {
389503,
396532,
396648,
},
["Insigne der Zentauren der Maruuk"] = {
389504,
389668,
395660,
396835,
},
["Zerfetzendes Schlitzen"] = {
389505,
},
["Insigne des Valdrakkenabkommens"] = {
389506,
389669,
395661,
396834,
},
["Drakonische Gewandtheit"] = {
389508,
},
["Arkanes Flattern"] = {
389509,
},
["Umgeben von Magie"] = {
389510,
},
["Schwurbrosche des bronzenen Drachenschwarms"] = {
389512,
},
["Drakonische Finesse"] = {
389513,
},
["Schwurbrosche des schwarzen Drachenschwarms"] = {
389516,
},
["Schwerer Hüpfer"] = {
389517,
389524,
389529,
},
["Drakonische Genialität"] = {
389519,
},
["Schwurbrosche des blauen Drachenschwarms"] = {
389521,
},
["Drakonische Wahrnehmung"] = {
389525,
},
["Steinerner Schwinger"] = {
389526,
},
["Robuste Schuppen"] = {
389527,
389535,
396590,
},
["Drakonischer Einfallsreichtum"] = {
389530,
},
["Schuppenschlag"] = {
389533,
434069,
},
["Feuerstampfer"] = {
389534,
},
["Schwurbrosche des grünen Drachenschwarms"] = {
389536,
},
["Brennende Schrift"] = {
389537,
390164,
390165,
390167,
390168,
396768,
},
["Kill Credit: Makko Journal Page"] = {
389538,
},
["Irdene Schrift"] = {
389540,
390170,
390172,
390183,
390190,
396784,
},
["Weise Verfügung"] = {
389542,
390215,
390216,
390217,
390219,
396791,
},
["Gefrorene Schrift"] = {
389543,
390242,
390243,
390244,
390246,
396816,
},
["Wehende Schrift"] = {
389546,
390247,
390248,
390249,
390251,
396818,
},
["Brennende Hingabe"] = {
389547,
390339,
390340,
390341,
390342,
390375,
396822,
},
["Irdene Hingabe"] = {
389549,
390345,
390346,
390347,
390348,
396824,
},
["Weise Hingabe"] = {
389550,
390222,
390224,
390227,
390229,
396811,
},
["Gefrorene Hingabe"] = {
389551,
390350,
390351,
390352,
390353,
396826,
},
["RTC: PAA (DNT)"] = {
389554,
},
["Wehende Hingabe"] = {
389558,
390357,
390358,
390359,
390360,
396848,
},
["Bitteres Eis"] = {
389560,
},
["Giftiges Schnappen"] = {
389564,
},
["[DNT] Shell basket"] = {
389565,
421372,
},
["Oschi beschwören - Schnupperwind"] = {
389566,
},
["Harter Hieb"] = {
389567,
},
["Oschi beschwören - Skald"] = {
389568,
},
["[DNT] Bazuals schleudernder Rückstoß"] = {
389569,
},
["Hütet sie doch selbst!"] = {
389571,
389573,
},
["Nah am Herzen"] = {
389574,
389684,
},
["Großzügiger Guss"] = {
389575,
389685,
},
["Profaner Handel"] = {
389576,
394747,
},
["Nicht unterkriegen lassen"] = {
389577,
390239,
1271484,
},
["Nachhallende Fäuste"] = {
389578,
391400,
},
["Rettet sie alle"] = {
389579,
390105,
},
["Hütet Sie doch selbst abbrechen"] = {
389580,
},
["Im Training"] = {
389581,
},
["[DNT]Goblin Wine Visuals"] = {
389585,
},
["Dämonische Abhärtung"] = {
389590,
1266307,
},
["[DNT] Orb Visual 2"] = {
389591,
},
["[DNT] Orb Visual 3"] = {
389593,
},
["[DNT] Yuma Turns Settogosa in to a Welp"] = {
389595,
},
["Kill Credit: Stone Fragment"] = {
389596,
},
["[DNT] Stubborn Ram Zone"] = {
389598,
},
["Kill Credit: Stone Fragment from HORNSWOG"] = {
389607,
},
["Abgrundläufer"] = {
389609,
389614,
},
["Hilfe von oben"] = {
389610,
},
["Kleine Freunde"] = {
389611,
},
["Skyboxmeister"] = {
389622,
},
["Blutschattens Entschlossenheit"] = {
389623,
},
["Mentorschaft der Shikaar"] = {
389628,
},
["Gier des Seelenfressers"] = {
389630,
},
["Jämmerlicher Welpe"] = {
389632,
},
["Heiße Suppe"] = {
389635,
389642,
390128,
390150,
},
["[DNT] Drakonid Wearing Fancy Sunglasses"] = {
389639,
},
["Summon Bubbled Duckling 2 [DNT]"] = {
389646,
389647,
},
["Mit Blut bedeckt"] = {
389649,
395774,
},
["Meistertreiber"] = {
389654,
424558,
},
["Summon Bubbled Duckling 3 [DNT]"] = {
389656,
389657,
},
["Summon Bubbled Duckling 4 [DNT]"] = {
389658,
389661,
},
["Schlangenbiss"] = {
389660,
1288879,
1293046,
1293146,
1295838,
1295840,
1295844,
1295876,
1295905,
1305872,
1306847,
1312876,
},
["Summon Bubbled Duckling 5 [DNT]"] = {
389662,
389663,
},
["Verderbte Geschosse"] = {
389665,
389666,
},
["[DNT]Tina's Little Top Hat"] = {
389670,
},
["Verderbnismantel"] = {
389671,
},
["Verblichene Freunde"] = {
389672,
},
["Umklammernder Griff"] = {
389679,
389681,
},
["Teleport Taken Ping Summons [DNT]"] = {
389680,
},
["Loc 2 Net 1 Controller Aura [DNT]"] = {
389689,
},
["Fischernetz auslegen [DNT]"] = {
389690,
},
["Collect Fishing Net [DNT]"] = {
389691,
},
["Verlängerte Zeichen"] = {
389697,
},
["Geschmolzenes Vorkommen überladen"] = {
389700,
},
["Gehärtetes Vorkommen überladen"] = {
389701,
},
["Ursprüngliches Vorkommen überladen"] = {
389702,
},
["Titanenvorkommen überladen"] = {
389703,
},
["Wutentbranntes Vorkommen überladen"] = {
389704,
},
["Ausbrennende Welle"] = {
389710,
},
["[DNT] Allow Shikaar Enabler"] = {
389712,
},
["Ketten des Zorns"] = {
389715,
},
["Gewaltiges Schmettern"] = {
389716,
},
["Crystallized Horror Spell [DNT]"] = {
389719,
},
["Verkalkte Stacheln"] = {
389720,
391171,
},
["Verlängerte Stacheln"] = {
389721,
},
["Teufelsfeuerfaust"] = {
389724,
1265751,
1265759,
},
["Cosmetic - SitHigh and Drink Breakable (10.0 Explorers Tankard)"] = {
389730,
},
["Kristallentferner"] = {
389731,
389735,
389739,
389740,
389742,
408430,
408432,
408433,
408436,
408437,
461178,
},
["Flammender Niedergang"] = {
389732,
},
["Lied des Lebens"] = {
389733,
393290,
393291,
393292,
393293,
},
["RTC: RTE (DNT)"] = {
389736,
},
["Böses vernichten"] = {
389737,
},
["Kill Credit: Watcher Log Create Item Only"] = {
389738,
},
["[DNT] Primalist Tomorrow Wave 01 Start"] = {
389744,
},
["[DNT] Flag Quest"] = {
389746,
389747,
389749,
389750,
389751,
389752,
389753,
389754,
389755,
436533,
441562,
449004,
453050,
464288,
464289,
464675,
1252743,
1319262,
1319263,
1319264,
1319265,
1319266,
1319267,
1319268,
1326537,
},
["Starker Waffenarm"] = {
389757,
400198,
400803,
},
["[DNT] Primalist Tomorrow Wave 02 Start"] = {
389758,
},
["[DNT] Primalist Tomorrow Wave 03 Start"] = {
389759,
},
["[DNT] Primalist Tomorrow Wave 04 Start"] = {
389760,
},
["Unheilvolles Gebrechen"] = {
389761,
389845,
},
["Illusion: Urtümliche Meisterschaft"] = {
389768,
390839,
},
["Spielercharakter entzaubern"] = {
389769,
},
["Portal zu Boss 02 des Azurblauen Gewölbes"] = {
389770,
},
["Cosmetic Aura: Lasso [DNT]"] = {
389771,
1270783,
},
["[DNT] Dissolve"] = {
389772,
419119,
1314282,
},
["Portal zu Boss 03 des Azurblauen Gewölbes"] = {
389773,
},
["Schreckensberührung"] = {
389775,
389868,
},
["Cosmetic Aura: Rake [DNT]"] = {
389776,
},
["Illusionszweig: Geschmolzen"] = {
389777,
},
["Gedünsteter Hai"] = {
389780,
},
["Illusorische Verzierung: Feuer"] = {
389782,
390951,
393457,
},
["Stockfinster"] = {
389783,
},
["[DNT] Flying Aura"] = {
389784,
},
["Irideusfragment"] = {
389785,
},
["Abkürzungsportal"] = {
389786,
},
["Die Schwachen ausbeuten"] = {
389788,
389806,
},
["Privatveranstaltung"] = {
389793,
389795,
392679,
392680,
},
["Präzise Zeichen"] = {
389799,
389828,
},
["Start Timer [DNT]"] = {
389800,
401483,
},
["Weises Amalgam"] = {
389801,
390831,
},
["Cosmetic Aura: Jar [DNT]"] = {
389802,
},
["Schwerer Foliant"] = {
389804,
},
["Räuberische Instinkte"] = {
389808,
},
["Pyroklastischer Ausstoß"] = {
389814,
389825,
389826,
389829,
389830,
389851,
389854,
},
["Zeichen der Bosheit"] = {
389815,
389858,
389860,
390163,
},
["Kurierender Hauch"] = {
389817,
390896,
},
["Heilender Atem"] = {
389818,
390941,
},
["Unter roten Schwingen"] = {
389820,
},
["Runenstein tragen"] = {
389821,
403563,
},
["Uldaman: Push Dungeon Quest [DNT]"] = {
389822,
},
["[DNT] Hands on Hips!"] = {
389832,
},
["Cosmetic Aura: Watering Can [DNT]"] = {
389833,
394839,
},
["10.0 Dragonriding - Lithragosa Enable Passengers"] = {
389834,
},
["10.0 Dragonriding - Lithragosa Disable Passengers"] = {
389836,
},
["Kill Credit: Tuskarr Incense [DNT]"] = {
389837,
},
["Kill Credit: Fish Offering [DNT]"] = {
389838,
},
["[DNT] Dragonspawn Holding Paper - Breakable"] = {
389852,
},
["Facility Escape Door Close [DNT]"] = {
389857,
},
["Raining [DNT]"] = {
389862,
},
["Baby's Gore Burst [DNT]"] = {
389863,
},
["Ipko Spirit [DNT]"] = {
389864,
},
["Sperrfeuer des Windläufers"] = {
389866,
},
["Bombardier"] = {
389880,
459859,
1311963,
},
["Gezackte Schüsse"] = {
389882,
},
["Schwebende Rune"] = {
389883,
389884,
389885,
},
["Fire Burst (DNT)"] = {
389888,
389891,
389892,
389893,
389894,
},
["Lava Orb Summon (DNT)"] = {
389889,
},
["Blockierter Flunker"] = {
389895,
},
["Broken Fishing Pole Stalker Appearance [DNT]"] = {
389897,
},
["Arkane Konvergenz"] = {
389898,
1226260,
1232413,
1232414,
1232415,
1232590,
1232596,
1232598,
1232645,
},
["[DNT] Risen Heroes Weapon Kill Credit"] = {
389901,
},
["Titanengefängnis entladen"] = {
389925,
},
["Orb Visual Updater [DNT]"] = {
389939,
},
["[DNT] Clap Ping"] = {
389940,
},
["Oschi beschwören (zukünftiges Festmahl, gedünstet)"] = {
389941,
},
["[DNT] Shock Water"] = {
389944,
},
["Recovering Lost Luggage [DNT]"] = {
389945,
},
["Bogenausstoß"] = {
389951,
390295,
},
["Illusion Despawn Visual [DNT]"] = {
389955,
},
["Oschi beschwören (Krabbe)"] = {
389961,
},
["[DNT] Fetter"] = {
389974,
},
["Massenentfachung"] = {
389979,
389980,
389981,
},
["Shocking Blow [NYI]"] = {
389982,
},
["[DNT] Ambush Event Conclusion"] = {
389983,
},
["Urgewalt"] = {
389987,
},
["[DNT] Grounding Spear"] = {
389989,
389993,
390494,
},
["[DNT] Summon Magic Broom"] = {
389990,
},
["Wissen und Macht"] = {
389991,
},
["Grimmige Reichweite"] = {
389992,
389996,
390097,
},
["[DNT] Create Thursday Item - Summon Fish - 1"] = {
389994,
},
["Jähzorn abscheren"] = {
389997,
},
["Versengender Vortex"] = {
389999,
},
["Motorrad"] = {
390000,
},
["Frostzyklon"] = {
390006,
390111,
390118,
},
["+4 Schmiedekunst"] = {
390067,
},
["Qual des Berserkers"] = {
390123,
},
["Szepter des Spektakels: Feuer"] = {
390124,
390149,
391196,
},
["Uraltes Portal: Rusza'thar-Vorstoß"] = {
390126,
},
["Qual des Titanen"] = {
390135,
},
["Qual des Klingenmeisters"] = {
390138,
},
["Qual des Kriegsfürsten"] = {
390140,
},
["Rastloser Jäger"] = {
390142,
390212,
},
["Vulkanischer Schmetterschlag"] = {
390151,
},
["Konvergenzexplosion"] = {
390153,
390208,
390214,
},
["Ergötzende Stöße"] = {
390162,
},
["Seuchenmeisterschaft"] = {
390166,
},
["Feuriger Feger"] = {
390169,
},
["Lager Antonidas: Khadgar trifft Glutthal und Grauschwinge"] = {
390174,
},
["[DNT] Ping Mushroom"] = {
390199,
},
["Spielercharaktere schützen [DNT]"] = {
390201,
},
["[DNT] Shrinking"] = {
390206,
},
["Wilder Sprint"] = {
390207,
390355,
390496,
390502,
390531,
390537,
390593,
391739,
},
["Gewölberune aktivieren [DNT]"] = {
390209,
},
["Blutüberladung"] = {
390211,
},
["Eiskalte Klauen"] = {
390223,
},
["Arkane Beschwörungen"] = {
390233,
},
["Szepter des Spektakels: Frost"] = {
390235,
390273,
391197,
},
["Eingeweideexplosion"] = {
390236,
1247379,
1280645,
},
["Pilz setzen"] = {
390237,
},
["Inaktive Gewölberune [DNT]"] = {
390238,
},
["Adlertraining"] = {
390240,
390250,
},
["Pilzmaterie"] = {
390252,
},
["[DNT] Zorig goes home"] = {
390254,
},
["Trigger Explosives (DNT)"] = {
390257,
392616,
},
["Kommandant der Toten"] = {
390259,
390260,
390264,
},
["Rennzeiten im Drachenreiten"] = {
390261,
390429,
},
["Shocking Cosmetic"] = {
390265,
390266,
},
["Üble Ansteckung"] = {
390279,
},
["Verbessertes Segeln"] = {
390280,
390356,
390877,
390878,
392564,
},
["Rastet mit Eurem Adler"] = {
390281,
390282,
},
["Bubbled Duckling Weekly Blocker [DNT]"] = {
390284,
},
["Rastet mit Eurem Falken"] = {
390285,
},
["Wassererscheinung"] = {
390293,
441746,
},
["Schrumpfende Gestalt"] = {
390300,
},
["Verhärtende Schuppen"] = {
390301,
397516,
},
["Missliche Mischung"] = {
390302,
},
["In Fishing Hole: Grimtusk [DNT]"] = {
390304,
},
["Schedule Mail [DNT]"] = {
390307,
},
["Eisige Geysire"] = {
390323,
390327,
390328,
390331,
390332,
390333,
390334,
},
["Bird Intro Conversation"] = {
390325,
},
["Frostiger Guss"] = {
390326,
},
["Kurbelknallblaster"] = {
390349,
},
["Windiger Begleiter"] = {
390363,
390391,
390395,
},
["[DNT] Apply Override"] = {
390369,
390477,
390729,
390733,
390737,
390741,
},
["Stabilisierendes Arkana"] = {
390372,
390728,
390732,
390736,
390740,
},
["Glas schütteln"] = {
390374,
390478,
390503,
390726,
390727,
390730,
390734,
390738,
390742,
441961,
},
["Placeholder Talent"] = {
390376,
},
["Segelverstärker autorisiert"] = {
390379,
},
["[DNT] Titan Holographic Memory"] = {
390383,
397542,
},
["Uraltes Kugelfragment"] = {
390384,
390461,
390462,
},
["Zorn der Aspekte"] = {
390386,
397744,
431286,
},
["Cancel Drink Auras [DNT]"] = {
390387,
},
["Elementarverbindung"] = {
390388,
390393,
1262845,
},
["Elementarkraut überladen"] = {
390392,
},
["Water Funnel [DNT]"] = {
390394,
},
["Portalenergie"] = {
390396,
},
["Blitzende Barriere"] = {
390397,
},
["Channel: Elemental Beam [DNT]"] = {
390402,
},
["10.0 Explorers - Ch1Q6 - NPCs Move for Ch2"] = {
390405,
},
["Verbindung bannen"] = {
390409,
},
["Kontrollierter Verfall"] = {
390418,
},
["Restauriertes Titanenartefakt"] = {
390420,
},
["Dezimierender Hagel"] = {
390422,
390424,
390425,
390431,
390432,
390433,
394466,
394468,
394469,
394471,
394472,
394474,
},
["Eisige Blütenblätter"] = {
390423,
},
["10.0. Blues flying to Thladrazsuz (YGR) [DNT]"] = {
390426,
},
["Sehr bequemer Pelz"] = {
390444,
},
["Quests des Nebligen Tals der Phase 2 beginnen"] = {
390445,
},
["Neuer Freund"] = {
390446,
397178,
},
["Halle der Aspekte, Quest annehmen, Ping"] = {
390447,
},
["Aktivierung abgeschlossen"] = {
390448,
},
["Spray Water [DNT]"] = {
390452,
1219703,
},
["Bequemer Pelzstapel"] = {
390453,
},
["Titanischer Schild"] = {
390454,
},
["Conversation: Zeppelin Master [DNT]"] = {
390455,
},
["Holding Crab [DNT]"] = {
390456,
},
["Titanische Geschwindigkeit"] = {
390457,
},
["Stromschwinger"] = {
390458,
390459,
390517,
},
["Gezeitenstrom"] = {
390460,
},
["Panthisnektar"] = {
390466,
},
["Öliger Tropfkappenhut"] = {
390467,
},
["Infernosamen"] = {
390468,
},
["Gletscherklauen"] = {
390469,
390470,
394479,
},
["Mal der Arktis"] = {
390471,
390472,
},
["Frostige Flut"] = {
390473,
},
["Add Vigor [DNT]"] = {
390475,
},
["Schneller Spurt"] = {
390481,
390485,
391738,
392592,
392629,
},
["Uraltes Portal: Himmelhochobservatorium"] = {
390491,
},
["Kobaltschub"] = {
390493,
},
["Venderthvan Name Override [DNT]"] = {
390495,
},
["Hülle des Schwallrufers"] = {
390497,
},
["Uraltes Portal: Vakthros"] = {
390498,
},
["Uraltes Portal: Algeth'era"] = {
390504,
},
["Welken und verfallen"] = {
390508,
},
["[DNT] Entrance RP Convo"] = {
390510,
},
["Aufbrechende Erde"] = {
390511,
390512,
390513,
390514,
390541,
390542,
390543,
412366,
412370,
412372,
412394,
420476,
420477,
420481,
},
["Azurblaues Erheben"] = {
390516,
390618,
390621,
},
["Kill Credit: Watcher Log Collected + Create Item ALT"] = {
390519,
},
["[DNT] Hold Nezzie"] = {
390520,
},
["Uraltes Portal: Grenze des Äons"] = {
390522,
},
["Hitzewallung"] = {
390533,
},
["Flammenflügelschlag"] = {
390534,
390552,
},
["Schwallrufer"] = {
390540,
},
["'Vorwärtsschub'-Highlight"] = {
390550,
},
["'Aufstieg gen Himmel'-Highlight"] = {
390555,
},
["[DNT] Tremors - Targeting"] = {
390556,
},
["Flussfontäne"] = {
390560,
391737,
},
["Diurnas böser Blick"] = {
390561,
390569,
},
["Pet Saver Area Trigger"] = {
390562,
},
["Der Gelegebau"] = {
390573,
394212,
},
["Speer tragen"] = {
390574,
},
["Paladin Hotfix Test A"] = {
390575,
390629,
},
["Paladin Hotfix Test B"] = {
390576,
390630,
},
["Goblintretmine"] = {
390580,
398142,
401274,
401275,
},
["Furorion-Test verlassen"] = {
390582,
},
["Holzschneider"] = {
390583,
391736,
},
["Speer ausrüsten"] = {
390585,
},
["Ritualstein des Monarchen"] = {
390592,
390638,
390643,
390646,
390652,
390764,
390827,
390828,
390829,
390830,
390862,
390863,
390866,
390867,
390884,
390886,
390887,
390890,
},
["[DNT] Humanoid Holding Paper"] = {
390594,
},
["Netzkokon"] = {
390609,
390791,
},
["Overload - Decay (DNT)"] = {
390611,
},
["Knochenraserei"] = {
390613,
390624,
390805,
390819,
390836,
},
["Licht aus der Dunkelheit"] = {
390615,
390617,
},
["Rhapsodie"] = {
390622,
390636,
425500,
},
["Handlungsaufruf"] = {
390623,
},
["Ottukzähmung"] = {
390631,
},
["Verbessertes Läutern"] = {
390632,
},
["Seismischer Aufschrei"] = {
390633,
396646,
},
["Gewährt +1 Währung: Ruhmstufe 8"] = {
390634,
},
["Regen der Zerstörung"] = {
390635,
390639,
390647,
390683,
390688,
1297093,
1297102,
1297104,
1297105,
1297107,
1297118,
},
["Glutthal und Telash von den Azurarchiven treffen Sindragosa"] = {
390637,
},
["Azurblaue Fraktion"] = {
390640,
},
["Azurblaues Feuerwerk"] = {
390641,
},
["Monolithfaust"] = {
390644,
394443,
396317,
428047,
},
["Gewährt +1 Währung: Ruhmstufe 10"] = {
390645,
},
["Remove Pepper Override Spell [DNT]"] = {
390648,
},
["Aufbäumende Erde"] = {
390650,
390653,
},
["Instabiler Kristall"] = {
390654,
},
["Segen der Steinschildkröte"] = {
390655,
},
["Gewährt +1 Währung: Ruhmstufe 13"] = {
390656,
},
["Unstable Crystal (DNT)"] = {
390657,
},
["Gewährt +1 Währung: Ruhmstufe 15"] = {
390658,
},
["Gewährt +1 Währung: Ruhmstufe 17"] = {
390659,
},
["Explodierendes Arkana"] = {
390660,
},
["In Fishing Hole: Roaring Dragonsprings [DNT]"] = {
390662,
},
["In Fishing Hole: Tyrhold [DNT]"] = {
390663,
},
["In Fishing Hole: Burning Ascent [DNT]"] = {
390664,
},
["Gewährt +1 Währung: Ruhmstufe 20"] = {
390665,
},
["Grant +1 Currency: Renown 23"] = {
390666,
},
["Verbessertes Verblassen"] = {
390670,
},
["Blase außerhalb des Rings"] = {
390671,
},
["Monolithtrümmer"] = {
390672,
390673,
394446,
394448,
396318,
396320,
428061,
428063,
},
["Tektonische Jagd"] = {
390678,
390679,
390680,
390681,
390801,
394430,
394431,
394432,
394433,
394434,
},
["Glänzender Schüler"] = {
390684,
},
["Ausdauernder Glanz"] = {
390685,
},
["Schmerzhafte Strafe"] = {
390686,
},
["Instabiler Funke"] = {
390690,
},
["Loc 2 Net 2 Controller Aura [DNT]"] = {
390694,
},
["Loc 3 Net 1 Controller Aura [DNT]"] = {
390695,
},
["Loc 3 Net 2 Controller Aura [DNT]"] = {
390698,
},
["Loc 4 Net 1 Controller Aura [DNT]"] = {
390699,
},
["Loc 4 Net 2 Controller Aura [DNT]"] = {
390700,
},
["Loc 5 Net 1 Controller Aura [DNT]"] = {
390701,
},
["Loc 5 Net 2 Controller Aura [DNT]"] = {
390702,
},
["Fleischiger Stängel"] = {
390703,
},
["Hydrolebenssamen"] = {
390704,
},
["Zwielichtgleichgewicht"] = {
390705,
390706,
390707,
},
["Flammenschuppentarasek"] = {
390716,
},
["Zusätzliches Netz - Tosende Drachenquellen"] = {
390723,
},
["Overload - Frozen (DNT)"] = {
390748,
},
["Overload - Frigid (DNT)"] = {
390751,
390754,
390768,
390769,
},
["Überladener Frost"] = {
390758,
},
["Erde überprüfen für Ritualstein der Schildkröte"] = {
390762,
},
["Donnernde Energie"] = {
390763,
390817,
},
["Mammutstampfen"] = {
390766,
},
["Gesegnete Erholung"] = {
390767,
390771,
},
["Leerenbeschwörung"] = {
390770,
391218,
1234124,
1237761,
},
["Blue Dragonflight over Archives Trigger Aura [DNT]"] = {
390773,
},
["[DNT] Teleport to Camp Aylaag A"] = {
390774,
},
["[DNT] Teleport to Camp Aylaag B"] = {
390775,
},
["[DNT] Teleport to Camp Aylaag C"] = {
390776,
},
["Sindragosa und Telash von den Azurarchiven streiten sich"] = {
390779,
},
["Urschildkrötenpanzer"] = {
390785,
},
["Elektrische Spucke"] = {
390788,
},
["Oschi beschwören - Ureisbär"] = {
390789,
},
["10.0 Unique - Azure Span - Tuskarr - Triggered - Elite - Ice Bear (PN)"] = {
390793,
},
["Cancel Aura - Blue Dragonflight over Archives Trigger Aura [DNT]"] = {
390795,
},
["Uravatar, kosmetisch"] = {
390796,
},
["[DNT] Summon Spiderlings"] = {
390797,
390803,
456121,
463812,
},
["Questgegenstand zerstören: Ruhmstufe 8"] = {
390799,
},
["Gerammt"] = {
390804,
},
["Questgegenstand zerstören: Ruhmstufe 10"] = {
390807,
},
["Flüchtiges Flammenblut"] = {
390808,
392997,
},
["Questgegenstand zerstören: Ruhmstufe 13"] = {
390810,
},
["Questgegenstand zerstören: Ruhmstufe 15"] = {
390812,
},
["Questgegenstand zerstören: Ruhmstufe 17"] = {
390813,
},
["Questgegenstand zerstören: Ruhmstufe 20"] = {
390814,
},
["Destroy Quest Item: Renown 23"] = {
390815,
},
["Anim Replace [DNT]"] = {
390816,
1239425,
},
["Create Imitation Crab [DNT]"] = {
390820,
},
["Mächtiges Anspringen"] = {
390821,
390822,
391733,
},
["Runenverzierte Drakoniumrute"] = {
390823,
},
["Overload - Windswept (DNT)"] = {
390824,
390841,
390843,
},
["Runenverzierte Khaz'goritrute"] = {
390825,
},
["Sühneopfer"] = {
390832,
390844,
},
["Feuer überprüfen für Ritualstein der Schildkröte"] = {
390833,
},
["Urtümliches Verwunden"] = {
390834,
391734,
},
["Segen der Flammenschildkröte"] = {
390835,
},
["Zorn der Urschildkröte"] = {
390838,
},
["Zwickergift"] = {
390840,
},
["Drakonisches Schreiben der Genialität"] = {
390847,
},
["Drakonisches Schreiben des Einfallsreichtums"] = {
390848,
},
["Drakonisches Schreiben der Mehrfachherstellung"] = {
390849,
},
["Drakonisches Schreiben der Herstellungsgeschwindigkeit"] = {
390850,
},
["Drakonisches Schreiben der Finesse"] = {
390851,
},
["Drakonisches Schreiben der Wahrnehmung"] = {
390852,
},
["Drakonisches Schreiben der Gewandtheit"] = {
390853,
},
["Khadgars Entzauberungsrute"] = {
390855,
},
["Kräftigende Sporen"] = {
390856,
415252,
415375,
415377,
415383,
},
["[DNT] Drake Grotto WQ - 1 - Kill Credit"] = {
390857,
},
["Oschi beschwören - Urwasserelementar"] = {
390858,
},
["Event Ping [DNT]"] = {
390859,
},
["Erhoben"] = {
390860,
},
["Flügelwirbel"] = {
390861,
466820,
466840,
},
["Wasser überprüfen für Ritualstein der Schildkröte"] = {
390868,
},
["Segen der Meeresschildkröte"] = {
390869,
},
["Dance! [DNT]"] = {
390870,
390871,
390901,
},
["Verdorbene Greifer"] = {
390873,
390940,
},
["Beutel öffnen"] = {
390875,
},
["Wassergleiter von Iskaara"] = {
390876,
},
["Heilender Chor"] = {
390881,
390885,
},
["[DNT] Throw Net - Override Button"] = {
390882,
},
["Elementarkräftigung"] = {
390891,
},
["Schmiedefeger"] = {
390892,
390897,
},
["Wind überprüfen für Ritualstein der Schildkröte"] = {
390898,
},
["Segen der Windschildkröte"] = {
390899,
},
["Blumenstrauß werfen"] = {
390907,
427700,
},
["Verbleibende Ladung"] = {
390911,
},
["Detonationssamen"] = {
390912,
390915,
},
["Üble Salve"] = {
390916,
390922,
390923,
390924,
392135,
395654,
},
["Berührung der Urschildkröte"] = {
390917,
},
["Samendetonation"] = {
390918,
454312,
},
["Zunderhund 2 beschwören"] = {
390928,
390931,
},
["Zunderhund 3 beschwören"] = {
390929,
},
["Orkanklauen"] = {
390930,
},
["Rutschiger Speichel"] = {
390934,
391740,
},
["[DNT] Spell Active Aura - Eclipse Lake WQ 02"] = {
390935,
},
["Wunsch der Urschildkröte"] = {
390936,
},
["[DNT] Watergliders - Override Button"] = {
390937,
},
["Unruhe"] = {
390938,
},
["Oschi beschwören (Zukünftiges Festmahl)"] = {
390939,
},
["Pfeilschneller Stich"] = {
390942,
390944,
},
["Elektrischer Kataklysmus"] = {
390943,
390957,
390958,
390959,
390960,
390963,
390965,
391036,
},
["[DNT] Carefree Drakerider Rider"] = {
390945,
},
["Frozen Channel: Read Floating Book (Dragon) (BlueFX) [DNT]"] = {
390946,
},
["Strahlstrom"] = {
390949,
390956,
390995,
391000,
391001,
405103,
405113,
405125,
462817,
462820,
},
["Dragonriding: Reset [DNT]"] = {
390950,
},
["Spritzendes Magma"] = {
390952,
390953,
390955,
390969,
390970,
},
["Krisenmanagement"] = {
390954,
},
["[DNT] Cancel Spells - Eclipse Lake WQ 02"] = {
390966,
},
["Prismatische Echos"] = {
390967,
},
["Hungrige Raserei"] = {
390968,
},
["Break Chains (DNT)"] = {
390973,
},
["Urzeitliche Beschwörung"] = {
390975,
390986,
391075,
391076,
391122,
},
["Reticle [DNT]"] = {
390976,
},
["Gebete der Tugendhaften"] = {
390977,
},
["Pontifex"] = {
390980,
390989,
},
["[DNT] Cancel Net - Eclipse Lake WQ 02"] = {
390985,
},
["Erschütterte Erde"] = {
390990,
390997,
474551,
474554,
},
["Lichtweber"] = {
390992,
390993,
},
["Stimme der Harmonie"] = {
390994,
},
["RTC [DAO] Dracthyr Arrive at Orgrimmar [DNT]"] = {
390998,
},
["RTC [DAS] - Dracthyr Arrive at Stormwind [DNT]"] = {
390999,
},
["Verrottelchen beschwören"] = {
391002,
391003,
},
["Dämonenerschaffer fixieren"] = {
391004,
444706,
},
["Sterbensunwillig"] = {
391006,
},
["Dringende Nachricht des Herolds"] = {
391008,
},
["Maintain Aura: Herald Flaps [DNT]"] = {
391009,
},
["Korsar"] = {
391012,
},
["Eisiger Strom"] = {
391019,
391020,
391021,
391022,
395873,
},
["Einigermaßen stabilisiertes Arkana"] = {
391023,
391025,
},
["Arkanakugel"] = {
391024,
},
["Sturmwolkenbarriere"] = {
391031,
},
["Urtümliche Klauen"] = {
391037,
393617,
},
["Örtlicher Blizzard"] = {
391038,
},
["Konvergierende Atmosphäre"] = {
391039,
391040,
},
["Channel: Earth Orb [DNT]"] = {
391041,
},
["Ruhestein des Windweisen der Ohn'ir"] = {
391042,
},
["Schneidender Wirbelwind"] = {
391043,
391044,
},
["Schreckliche Blutung"] = {
391045,
},
["Pistole"] = {
391046,
391819,
},
["Fetzige Tuskarrparty"] = {
391048,
391067,
391069,
391070,
391071,
391072,
391073,
391074,
},
["Gewittersturmschild"] = {
391050,
391130,
1306373,
1306375,
1310355,
1310361,
1310363,
1311769,
},
["Der Irdene Ring"] = {
391051,
},
["Fetzige Tuskarrfischparty"] = {
391052,
391053,
391059,
391060,
391061,
391062,
391063,
391064,
391065,
},
["Furioser Furor"] = {
391078,
},
["Tierzähmer"] = {
391080,
391349,
401913,
401924,
},
["Bewahrender Sprössling"] = {
391081,
},
["Fragmented Memory Missile [DNT]"] = {
391087,
},
["Kräuter aufbereiten - |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
391088,
438811,
},
["Kräuter aufbereiten - |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
391089,
438812,
},
["Großer Spritzer"] = {
391091,
391629,
414626,
},
["Schadensauswahl"] = {
391096,
418124,
},
["Durchbohrendes Aufspießen"] = {
391098,
391788,
},
["Dunkle Predigt"] = {
391099,
439857,
439858,
439861,
1301145,
1301146,
1301155,
},
["Auswahl vermeiden"] = {
391100,
},
["Schneeball stoßen"] = {
391103,
},
["Axt nehmen"] = {
391105,
},
["Grässliche Präsenz"] = {
391107,
445268,
445275,
1258804,
1288624,
1288635,
},
["Cancel Axe [DNT]"] = {
391108,
},
["Duroz Axe Stalker Appearance 2 [DNT]"] = {
391111,
},
["Erschütterte Wahrnehmungen"] = {
391112,
},
["Durchdringende Winde"] = {
391113,
391114,
391116,
391741,
},
["Schutz der gefallen Drachen"] = {
391117,
392255,
},
["Zauberfrostatem"] = {
391118,
391120,
},
["[DNT] Snowball Size"] = {
391119,
},
["Cutting Winds [DNT]"] = {
391121,
},
["Stechende Schatten"] = {
391125,
391128,
1316791,
1316802,
1316803,
1316804,
1316805,
},
["Conversation Aura: Talk/Cheer/Laugh [DNT]"] = {
391126,
},
["Conversation Aura: Talk/Laugh [DNT]"] = {
391127,
},
["[DNT] Area Aura - Drake Grotto"] = {
391131,
},
["Oberste Anrufung"] = {
391132,
},
["Fish Bolts Away (cosmetic)"] = {
391135,
},
["Schulterschmettern"] = {
391136,
391143,
436652,
},
["[DNT] Centaur Chef's Hat"] = {
391139,
},
["Fish Bolts Away (cosmetic, lava)"] = {
391141,
},
["Paragon der Zeloten"] = {
391142,
},
["[DNT] Dryad Waiter"] = {
391145,
},
["[DNT] Destroy Snowball"] = {
391146,
391342,
},
["Obsidianeigelege"] = {
391148,
391155,
395437,
},
["[DNT] Tremor"] = {
391149,
391150,
},
["[DNT] Free Guard - Ping"] = {
391153,
},
["Rollender Ball"] = {
391157,
391360,
},
["Obsidianwelpe"] = {
391162,
391163,
391164,
391167,
391168,
391169,
391317,
391332,
391334,
395439,
},
["Bisquius Visual [DNT]"] = {
391170,
},
["[DNT] Kill Credit - Rebellious Cliffs WQ"] = {
391173,
},
["Berserker: Herz des Löwen"] = {
391174,
},
["Cosmetic - Hold Meat"] = {
391175,
},
["Verzauberter Krümmrindenzauberstab"] = {
391176,
},
["Salve uralter Flammen"] = {
391177,
391180,
391182,
},
["Fackel des urtümlichen Erwachens"] = {
391179,
},
["Landing RTC Blocker Aura [DNT]"] = {
391181,
},
["[DNT] Area Painting Aura - Rebellious Cliffs"] = {
391183,
},
["Landing RTC Blocker Aura Cancel [DNT]"] = {
391184,
},
["Extrakt der urzeitlichen Beschwörung"] = {
391185,
},
["Umrühren"] = {
391187,
391188,
391190,
},
["Welpenflamme"] = {
391193,
395315,
411735,
},
["Obsidianeiverwandlung"] = {
391199,
391201,
},
["Seismische Risse"] = {
391204,
391206,
391217,
391220,
467066,
},
["[DNT] Icy Boulder"] = {
391207,
},
["Belebende Gebete"] = {
391208,
},
["Obsidianwelpen anpingen"] = {
391210,
391211,
391212,
},
["[DNT] Storms - Not Valid For Storms"] = {
391219,
},
["Abstimmen mit Wasserfall"] = {
391222,
},
["Seated (Med Chair) Talk>Talk [DNT]"] = {
391224,
},
["Conversation Aura: Seated Talk/Exclamation [DNT]"] = {
391225,
},
["Begin Ritual Position [DNT]"] = {
391227,
},
["Wahnsinnserweckende Berührung"] = {
391228,
391232,
},
["Exclamation>Yes (Seated Med Chair) [DNT]"] = {
391229,
},
["Tarjins Wut"] = {
391231,
},
["Göttlicher Dienst"] = {
391233,
},
["Dampf"] = {
391237,
391238,
},
["Gerät für begrenzte Unsterblichkeit"] = {
391239,
},
["Begrenzte Unsterblichkeit"] = {
391241,
397013,
},
["Vorratsbeladen"] = {
391245,
},
["Find Supply Laden Humanoids (DNT)"] = {
391248,
},
["Roll For Supply Laden (DNT)"] = {
391249,
391250,
391258,
391259,
},
["Maschine von Tyr elektrifiziert"] = {
391252,
},
["Find Supply Laden Beasts  (DNT)"] = {
391256,
},
["Throw Orb [DNT]"] = {
391262,
},
["Ice Hole Freezing [DND]"] = {
391263,
},
["Verletzt, 30%"] = {
391266,
},
["Erdpein"] = {
391268,
391269,
},
["Trainierte Reflexe"] = {
391271,
1271964,
},
["Eisiges Sturmgewitter"] = {
391272,
391376,
391425,
},
["Beschleunigte Klinge"] = {
391275,
},
["Generic - Scale NPC by 70%"] = {
391276,
},
["[DNT] Snowman!"] = {
391277,
},
["Dracthyr Starting Experience - Stormwind Gate Scene Cancel [DNT]"] = {
391278,
},
["Dracthyr Starting Experience - Orgrimmar Gate Scene Cancel [DNT]"] = {
391279,
},
["Vom Donner gerührte Rüstung"] = {
391285,
},
["Rutschgefahr"] = {
391287,
},
["Schmerz des Todes"] = {
391288,
391371,
},
["Merithras Opfergabe"] = {
391289,
},
["Von Welpen angesengt"] = {
391292,
391533,
411734,
},
["Zeitenbrechende Klaue"] = {
391293,
},
["Schattenernte"] = {
391296,
},
["Katharsis"] = {
391297,
391314,
391321,
405029,
},
["Erfüllter Niederschlag"] = {
391306,
391592,
396351,
396412,
396538,
},
["Cathan in der Nähe erschaffen"] = {
391307,
},
["Brise aufbauen"] = {
391311,
},
["Gewebt und zugenäht"] = {
391312,
},
["Sturztaucher"] = {
391313,
391707,
391725,
},
["Psalm des Schmerzbrechers"] = {
391316,
391318,
391320,
},
["Explosive Reaktion"] = {
391322,
396365,
},
["Nokhudon Proving Grounds VO Cooldown Aura Player Death"] = {
391325,
},
["Seismische Salve"] = {
391326,
391328,
391329,
391333,
391856,
391858,
391859,
},
["Teleport zum Primalistenangriff auf das Lager Antonidas"] = {
391335,
},
["Machterfüllte Erneuerung"] = {
391339,
430538,
},
["Obsidianwelpen rufen"] = {
391340,
},
["Gewaltiger Windstoß"] = {
391341,
},
["The Boulder[DNT]"] = {
391343,
},
["[DNT] Snowball Periodic Scale"] = {
391344,
},
["Der Felsbrocken"] = {
391346,
391350,
391666,
391670,
391678,
391684,
391742,
},
["Zerreißen und zerfetzen"] = {
391347,
468633,
1214614,
1231388,
1240436,
1287650,
},
["Rückstoßziel der seitlichen Plattform"] = {
391351,
},
["Wasserfallsegen empfangen abbrechen"] = {
391352,
},
["Umgehauen"] = {
391353,
431283,
},
["Botschaft von den Maruuk"] = {
391357,
},
["Maintain Aura: Hunting Bird [DNT]"] = {
391358,
},
["[test] Fire Breath RTPC"] = {
391361,
},
["Botschaft von Iskaara"] = {
391365,
},
["Maintain Aura: Rowie [DNT]"] = {
391366,
},
["Rasche Erholung"] = {
391368,
},
["Camouflage Visual"] = {
391372,
},
["Knopf zum Erstellen des Funkens aktivieren"] = {
391373,
},
["[DNT] Conditioned Shiny Visual"] = {
391375,
391377,
391379,
},
["Verzweifelte Zeiten"] = {
391381,
},
["Gehärtete Sohlen"] = {
391383,
},
["Magmascheiterhaufen"] = {
391384,
},
["Geschmolzene Träne"] = {
391385,
},
["Schlüsselsteinstufe festlegen: 36"] = {
391388,
},
["Schlüsselsteinstufe festlegen: 37"] = {
391390,
},
["Schlüsselsteinstufe festlegen: 38"] = {
391391,
},
["Schlüsselsteinstufe festlegen: 39"] = {
391392,
},
["Schlüsselsteinstufe festlegen: 40"] = {
391393,
},
["Weapon Visual Kolgar 2 [DNT]"] = {
391394,
},
["Unberechenbares Teufelsherz"] = {
391397,
},
["Blutunterlaufen"] = {
391398,
},
["Woge des Wahnsinns"] = {
391399,
409129,
},
["Gedankenschinden: Wahnsinn"] = {
391401,
391403,
},
["Mit Verfall bedeckt"] = {
391404,
391463,
},
["Kolgar Conditional Transform [DNT]"] = {
391405,
},
["Hochblume"] = {
391406,
},
["[Test] Ermächtigte Zauber RTPC v2"] = {
391408,
},
["Jadefeuerharmonie"] = {
391412,
},
["Gnoll Back Banner x3 [DNT]"] = {
391413,
},
["Griff der See"] = {
391414,
461781,
},
["Üppige Hochblume"] = {
391415,
},
["[DNT] Salute!"] = {
391416,
1316701,
},
["Ozeanwelle"] = {
391417,
391426,
391744,
461784,
},
["Loreweaver's Shield TBD"] = {
391420,
},
["Ocean's Motion[DNT]"] = {
391422,
},
["Windgepeitschte Hochblume"] = {
391431,
},
["Steinbrich"] = {
391441,
},
["[DNT] Gelikyr Overlook Ice Beam"] = {
391442,
},
["Wrath of the Sea[DNT]"] = {
391443,
391573,
461801,
},
["Krümmrinde"] = {
391447,
},
["Pick Renown Quest Giver Maintain Aura [DNT]"] = {
391448,
},
["Beschworene Karte"] = {
391451,
},
["Gaumenreiniger"] = {
391453,
},
["Wrath of the Sea [DNT]"] = {
391455,
391456,
391462,
391464,
391465,
391466,
391467,
391468,
391469,
391478,
391483,
391484,
391486,
391487,
391490,
391494,
391569,
},
["Lavaermächtigung"] = {
391457,
},
["Blutroter Boden"] = {
391458,
391459,
},
["Eisige Hochblume"] = {
391460,
},
["Leicht eisiger Kristall"] = {
391461,
},
["Zertrümmernder Schlag"] = {
391470,
},
["Reinigende Sporen"] = {
391471,
391577,
414883,
414884,
},
["Tavios Herstellung von Angelausrüstung"] = {
391473,
},
["Area Trigger Death Count TEST"] = {
391474,
},
["Obsidian einatmen"] = {
391482,
},
["Cancel Maintain Auras [DNT]"] = {
391485,
1279784,
},
["Reaktiver Staub"] = {
391488,
391570,
},
["Obsidian Inhale Trigger"] = {
391489,
},
["Unverwüstliches Schmettern"] = {
391491,
},
["Verrottete Hochblume"] = {
391492,
},
["Glühendes Erz"] = {
391493,
},
["Titanenberührte Hochblume"] = {
391496,
},
["Welpenexplosion"] = {
391497,
411736,
},
["Wutentbrannte Hochblume"] = {
391498,
},
["Wutentbranntes Steinbrich"] = {
391499,
},
["Verrottetes Steinbrich"] = {
391500,
},
["Eisiges Steinbrich"] = {
391501,
},
["Üppiges Steinbrich"] = {
391502,
},
["Titanenberührtes Steinbrich"] = {
391503,
},
["Windgepeitschtes Steinbrich"] = {
391504,
},
["Wutentbrannter Blasenmohn"] = {
391505,
},
["Wutentbrannte Krümmrinde"] = {
391506,
},
["Verrotteter Blasenmohn"] = {
391507,
},
["Verrottete Krümmrinde"] = {
391508,
},
["Eisiger Blasenmohn"] = {
391509,
},
["Eisige Krümmrinde"] = {
391510,
},
["Üppiger Blasenmohn"] = {
391511,
},
["Üppige Krümmrinde"] = {
391512,
},
["Titanenberührter Blasenmohn"] = {
391513,
},
["Titanenberührte Krümmrinde"] = {
391514,
},
["Windgepeitschter Blasenmohn"] = {
391515,
},
["Windgepeitschte Krümmrinde"] = {
391516,
},
["Jagender Gepard"] = {
391522,
391575,
},
["Fliehender Gepard"] = {
391523,
391579,
391580,
},
["Annoying Protowhelp: Target Selector [DNT]"] = {
391524,
},
["Algetis klaffendes Maul"] = {
391525,
},
["Nerviger Protowelpe"] = {
391526,
},
["Überragende Camouflage"] = {
391529,
},
["Fire Breath: Target Selector [DNT]"] = {
391530,
417199,
},
["In Hand schneiden"] = {
391531,
},
["Hinterhaltdeckung"] = {
391532,
},
["Falle zurücksetzen"] = {
391536,
},
["Ashamanes Führung"] = {
391538,
391548,
421440,
421442,
1244546,
},
["Gifteruption"] = {
391539,
391611,
391617,
},
["[DNT] [IGC] Return to the Seat of the Aspects"] = {
391543,
},
["Marsch der Dunkelheit"] = {
391546,
391547,
},
["Titanenberührtes Kraut überladen"] = {
391557,
},
["Wutentbranntes Kraut überladen"] = {
391558,
},
["Windgepeitschtes Kraut überladen"] = {
391560,
},
["Eisiges Kraut überladen"] = {
391562,
},
["Fishing (Tuskarr Pole + Giant Bobber) [DNT]"] = {
391563,
},
["Verfallenes Kraut überladen"] = {
391564,
},
["Heimtückische Unterkühlung"] = {
391566,
391568,
},
["Ahnungslos"] = {
391567,
},
["Düsterer Schutz"] = {
391571,
},
["Drakonische Tinktur"] = {
391574,
391662,
},
["Verringerte Aggro-Aura"] = {
391576,
},
["[DNT] RP Combat aura - periodic"] = {
391583,
},
["Eis verschwinden lassen"] = {
391587,
},
["Lit [DNT]"] = {
391588,
},
["Kohlebefeuerte Rippchen"] = {
391589,
},
["Rauchiger Portwein"] = {
391590,
},
["Zitroniger Silberblatttee"] = {
391594,
411178,
},
["Zimtiger Aschenblütentee"] = {
391596,
},
["Schlüpfendes Rubinei"] = {
391597,
391604,
391606,
391607,
394417,
394418,
394419,
394421,
394422,
},
["[DNT] Start PT Chest Scenario"] = {
391598,
},
["[DNT] Spawn PT Lootable Chest"] = {
391601,
},
["Aruunembeerentörtchen"] = {
391603,
},
["Billiges Zentaurenkostüm"] = {
391605,
391608,
},
["Konzentrierte urzeitliche Infusion erschaffen"] = {
391609,
},
["Fesselnde Winde"] = {
391610,
},
["Statische Ansammlung"] = {
391612,
1308442,
1308447,
1308486,
},
["Steinkrallenblütenspieß"] = {
391615,
},
["Druidischer Traumsalat"] = {
391618,
412533,
},
["Drachenfruchtpunsch"] = {
391619,
},
["Poschierter azsunianscher Hummer"] = {
391620,
},
["Uralte Giftwolke"] = {
391621,
},
["Transports - Crew Runs On (DNT)"] = {
391623,
391691,
},
["Seltener Jahrgangsarkwein"] = {
391624,
},
["Atem des Schemens"] = {
391625,
},
["Karamellisierter Wels des Kapitäns"] = {
391626,
},
["Mantisgarnelencocktail"] = {
391628,
},
["KC: Campfire [DNT]"] = {
391630,
},
["Venriks Ziegenmilch"] = {
391635,
412535,
},
["[DNT] Dust Kick-up Passenger"] = {
391636,
},
["Essenz des Schattens von Solethus"] = {
391637,
},
["[DNT] Cancel Dust Kick-up Passenger"] = {
391638,
},
["Bedrohung für alle Spieler"] = {
391639,
},
["[DNT] Start PT Timer"] = {
391640,
},
["Gebratene Meeresnebelnudeln"] = {
391641,
},
["Frittierte Kaisertaschen"] = {
391643,
},
["Frostbite's KC: Campfire Catch Up Aura [DNT]"] = {
391644,
},
["Mit Roquefortkäse gefüllte Paprika"] = {
391645,
412536,
},
["Channel: Red Magic [DNT]"] = {
391646,
},
["Channel: Red Magic Enchant [DNT]"] = {
391647,
},
["Kugelwerfer"] = {
391648,
},
["Haftbomben"] = {
391650,
404439,
404442,
1262384,
1321570,
},
["Direktschuss"] = {
391651,
},
["Uraltes Portal: Schattenzuflucht"] = {
391652,
},
["Pikanter Pomfruchtkuchen"] = {
391653,
412537,
},
["Channel: Red Magic - Moving [DNT]"] = {
391654,
},
["[DNT] Elemental Spawn"] = {
391655,
394534,
},
["Rabenbeerenpanacotta"] = {
391657,
},
["Drakonische Tinktur nehmen"] = {
391658,
},
["Eisgang"] = {
391659,
},
["Stalagmit"] = {
391660,
},
["Channel: Carry Bookstack [DNT]"] = {
391661,
391663,
},
["Moiras Lieblingsespresso"] = {
391664,
},
["[DNT] Squish Bug"] = {
391665,
},
["Drakonische Tinktur werfen"] = {
391667,
},
["Verdorbene Vorräte"] = {
391672,
391674,
1234233,
1234730,
1234734,
1234738,
1234843,
1297698,
1297699,
},
["Won't Light Until RP Is Done [DNT]"] = {
391675,
},
["Destroy Foci (DNT)"] = {
391676,
},
["Drakonische Mutation"] = {
391677,
},
["Verzauberter Kompass"] = {
391679,
},
["Channel: Read Dragon Book (SitChair) [DNT]"] = {
391680,
},
["Obsidianmacht"] = {
391681,
},
["Urzeitliche Infusion erschaffen"] = {
391682,
},
["Eating Fish [DNT]"] = {
391687,
},
["1 Portalenergie entfernen"] = {
391692,
},
["Feine Taladorkäseplatte"] = {
391693,
412534,
},
["Zulaufreiniger"] = {
391694,
391699,
},
["Tödlicher Strom"] = {
391696,
391711,
411001,
413562,
},
["[DNT] Self Healing Aura"] = {
391698,
},
["Doppelklauenkrallenhieb"] = {
391700,
},
["Fire Wall Protection (DNT)"] = {
391701,
},
["Gryphon Goggles & Engineering Gear [DNT]"] = {
391708,
},
["Hearthstone-Karte halten"] = {
391712,
},
["Channel: Look Through Spyglass (Gnome Female) [DNT]"] = {
391721,
},
["Geringfügig eisiger Kristall"] = {
391728,
},
["Einigermaßen eisiger Kristall"] = {
391729,
},
["Sehr eisiger Kristall"] = {
391730,
},
["Taifunschlag"] = {
391732,
400355,
},
["Kill Credit: Watcher Log Collected + Create Item - OG"] = {
391745,
},
["Kill Credit: Watcher Log Collected Credit Only"] = {
391746,
},
["Ritheremblütenblätter"] = {
391747,
},
["Klauendisteldornen"] = {
391748,
},
["Geschenk des Hains"] = {
391749,
},
["Teratablätter"] = {
391750,
},
["Flussglöckchenknollen"] = {
391751,
},
["Fangzähnchenblütenblätter"] = {
391752,
},
["Winterbeeren"] = {
391753,
},
["Pestling"] = {
391754,
},
["Leykugel"] = {
391756,
},
["Seidenpflanzenfasern"] = {
391758,
},
["Zypressenbeeren"] = {
391759,
},
["Fluch des Drachenhorts"] = {
391762,
},
["Tizianextrakt"] = {
391763,
},
["Purpurtizianextrakt"] = {
391764,
},
["Magmapanzer"] = {
391765,
},
["Rankenblumenfasern"] = {
391766,
},
["Gratonasamen"] = {
391767,
},
["Thaldraszuswurzel"] = {
391768,
},
["Die Dracheneruption"] = {
391769,
391770,
391771,
391772,
391773,
392540,
},
["Das Auge kocht mit"] = {
391775,
},
["Schrank der endlosen Umhänge"] = {
391776,
391777,
391789,
392003,
},
["[DNT] Flag Tracking Quest: Garden Party - 0X - Start"] = {
391778,
},
["[DNT] Flag Tracking Quest: Garden Party - XX - End"] = {
391779,
},
["Furorions Kleiderschrank"] = {
391780,
},
["Wunden aufreißen"] = {
391785,
391786,
},
["[DNT] Fish Food"] = {
391787,
},
["Fabelhafter Kranichumhang"] = {
391796,
},
["Dragonwhelp Wear Hat: Witch [DNT]"] = {
391797,
},
["Szepter des Spektakels: Luft"] = {
391806,
393353,
393356,
},
["Szepter des Spektakels: Erde"] = {
391807,
393369,
393370,
},
["Szepter des Spektakels: Ordnung"] = {
391808,
393373,
393375,
},
["Illusorische Verzierung: Frost"] = {
391809,
393410,
},
["Illusorische Verzierung: Luft"] = {
391810,
393415,
},
["Illusorische Verzierung: Erde"] = {
391811,
393422,
},
["Illusorische Verzierung: Ordnung"] = {
391812,
393440,
},
["Illusion: Urluft"] = {
391813,
392448,
},
["Illusion: Urerde"] = {
391814,
392469,
},
["Illusion: Urfeuer"] = {
391815,
392473,
},
["Illusion: Urfrost"] = {
391816,
392475,
},
["Nachbildung des Tuchs der Entschlossenheit"] = {
391822,
},
["Gorloc Shore Field Experiment Cancel [DNT]"] = {
391824,
},
["Nachbildung von Xing-Ho, Atem von Yu'lon"] = {
391831,
},
["Windgeborener Velocidrache: Silberne und blaue Rüstung"] = {
391832,
},
["Hochlanddrache: Silberne und blaue Rüstung"] = {
391834,
},
["Xing-Ho, Atem von Yu'lon"] = {
391835,
391843,
},
["Klippenwilddrache: Silberne und blaue Rüstung"] = {
391836,
},
["Hochlanddrache: Stählerne und gelbe Rüstung"] = {
391845,
},
["Klippenwilddrache: Stählerne und gelbe Rüstung"] = {
391846,
},
["Nachbildung von Jina-Kang, Güte von Chi-Ji"] = {
391847,
},
["Windgeborener Velocidrache: Stählerne und orange Rüstung"] = {
391848,
},
["Jing-Kang, Güte von Chi-Ji"] = {
391857,
},
["Nachbildung von Qian-Le, Mut von Niuzao"] = {
391862,
},
["Qian-Le, Mut von Niuzao"] = {
391863,
},
["Umhang der schlechten Entscheidungen"] = {
391868,
},
["Sehnenreißen"] = {
391871,
},
["Zähigkeit des Tigers"] = {
391872,
391873,
391874,
},
["Hastiger Schwung"] = {
391875,
391876,
},
["Cancel (DNT)"] = {
391884,
391887,
391902,
397390,
397404,
468722,
1214900,
1266304,
},
["Energiegeladener Umhang"] = {
391886,
392079,
},
["Stalag-macht"] = {
391893,
391895,
391899,
391905,
391907,
391912,
391917,
391920,
391921,
391922,
391923,
391924,
391925,
391927,
391928,
391929,
391930,
391931,
391932,
391933,
391935,
391936,
391937,
391938,
391941,
391942,
391943,
391945,
},
["Vollkommener violetter Umhang"] = {
391897,
},
["Fist Weapon Visual - Drakonid Breaker [DNT]"] = {
391901,
},
["[DNT] Shrink"] = {
391904,
},
["Schwarzer Umhang mit passender Kapuze"] = {
391906,
},
["Kichernder Ansturm"] = {
391913,
391919,
},
["Elementarer Hinterhalt"] = {
391914,
},
["Auf magische Weise magische Feenblume"] = {
391949,
},
["Leicht verderbter Umhang"] = {
391950,
},
["Auf magische Weise magischer Feenschild"] = {
391952,
},
["Auf magische Weise magische Feengeschwindigkeit"] = {
391954,
},
["Wasserfalle werfen"] = {
391963,
392244,
392247,
},
["Hold Stone Figure [DNT]"] = {
391966,
},
["Pipfunkes pfiffiges Pendant der Protektion"] = {
391968,
},
["Stärke des Löwen"] = {
391972,
},
["Pipfunkes Windschild der Protektion"] = {
391973,
},
["Pipspark's Wind Shield of Protection Dummy"] = {
391976,
},
["Aggressives Absorbieren"] = {
391977,
},
["Carry Rock [DNT]"] = {
391981,
},
["Portal der Primalisten beschwören"] = {
391984,
},
["Dragon Isles All Creatures Spawn Spell (DNT)"] = {
391986,
391987,
},
["Sturmgeladen"] = {
391989,
394572,
394581,
439476,
},
["Konzentrierte Aufladung"] = {
391992,
394582,
},
["Zerstreute Aufladung"] = {
391993,
392196,
394583,
395781,
},
["Umschlingende Bolas"] = {
391999,
},
["Raszageth Phase Transition Info Dummy"] = {
392000,
},
["Wohlgenährtes Entchen"] = {
392001,
392004,
392005,
392157,
},
["Belohnung für Questreihe: Abgefüllte Essenz"] = {
392002,
},
["Schroffis verbeultes Horn"] = {
392008,
},
["Schroffis Ansturm"] = {
392009,
392011,
},
["Überraschungsziege"] = {
392010,
392064,
},
["Golemschmettern"] = {
392013,
442924,
442928,
452009,
1239731,
},
["Seismische Verfolgung"] = {
392014,
392015,
392016,
392017,
},
["Feuerwetter"] = {
392018,
392028,
},
["Siedepunkt"] = {
392021,
392022,
1265790,
1265968,
1265982,
},
["Sitzender Djaradin"] = {
392024,
},
["[DNT] Aggro VO Check"] = {
392026,
},
["Energieanzeige überschreiben"] = {
392029,
},
["Kochender Schwall"] = {
392033,
392035,
392037,
392043,
},
["Kondensierter Windstoß"] = {
392034,
392048,
392049,
},
["Angehaucht"] = {
392036,
},
["Zerschmetterte Kugel schleppen"] = {
392039,
392040,
},
["Geist befreien"] = {
392042,
},
["Eiswetter"] = {
392044,
392045,
},
["Sturmwetter"] = {
392046,
392050,
},
["[Raszageth Debug] Titanengefängnisse um 10% entladen"] = {
392047,
},
["Erdwetter"] = {
392052,
392056,
},
["Drachenkampf"] = {
392057,
},
["Nachbildung von Gong-Lu, Stärke von Xuen"] = {
392067,
},
["Wind - centaur flavor [DNT]"] = {
392068,
392102,
392107,
392112,
},
["Gong-Lu, Stärke von Xuen"] = {
392069,
},
["Gefallenen Geist anpingen"] = {
392070,
},
["Willkommensblumen"] = {
392071,
},
["Fabelhafter Federumhang"] = {
392074,
},
["[DNT] Ping Softpaw"] = {
392076,
},
["[DNT] Generic Sound Squisher - Object Obliterator"] = {
392077,
1294001,
},
["Eisig"] = {
392078,
},
["[DNT]Energy Display Override Aura"] = {
392081,
},
["Instabile arkane Zelle"] = {
392090,
392100,
392104,
392148,
},
["Questreihe: Klettern"] = {
392092,
},
["Questline: Katalogisieren"] = {
392095,
},
["Erodierende Sande"] = {
392097,
},
["Eisengeschmiedeter Zertrümmerer"] = {
392098,
397432,
397442,
397443,
397444,
},
["Fürsorgliche Ruhe"] = {
392099,
392101,
392103,
},
["Tosende Sande"] = {
392106,
392113,
},
["Wearing Hot Springs Lei [DNT]"] = {
392109,
},
["[DNT] Summon Snowman Base"] = {
392114,
},
["Regeneratives Herzholz"] = {
392116,
392117,
},
["Verkleidung ablegen"] = {
392120,
},
["[DNT] Achievement Credit - Earth"] = {
392121,
},
["[DNT] Match Size"] = {
392122,
},
["Stark gewürzte Keule"] = {
392123,
412531,
},
["Umarmung des Traums"] = {
392124,
392146,
392147,
},
["Teleportationsbuch"] = {
392130,
392139,
},
["Garstiger Biss"] = {
392131,
392132,
},
["Wearing a Mud mask [DNT]"] = {
392134,
},
["Instabile Arkankugel"] = {
392136,
392137,
392138,
},
["[DNT] Achievement Credit - Air"] = {
392140,
},
["Lavaauslässe"] = {
392141,
392145,
},
["[DNT] Achievement Credit - Fire"] = {
392142,
},
["[DNT] Achievement Credit - Water"] = {
392143,
},
["[DNT]Gazebo Junk Kill Credit Spell"] = {
392144,
},
["[DNT] Despawn Aura"] = {
392154,
433387,
1295344,
},
["[DNT] Pushed Snowball"] = {
392155,
},
["Abenteurerentchen"] = {
392158,
392246,
},
["Azurstein der Macht"] = {
392164,
392165,
392166,
},
["Immerblüte"] = {
392167,
1244286,
1244315,
1244331,
1244341,
1244470,
},
["Sonntagskleidung von Tirisgarde"] = {
392169,
},
["Rose des Tals"] = {
392170,
392171,
},
["DNT - Dragonscale Expedition - Rank 02 Unlock Quest"] = {
392172,
},
["DNT - Dragonscale Expedition - Rank 03 Unlock Quest"] = {
392173,
},
["DNT - Dragonscale Expedition - Rank 04 Unlock Quest"] = {
392174,
},
["DNT - Dragonscale Expedition - Rank 05 Unlock Quest"] = {
392175,
},
["DNT - Dragonscale Expedition - Rank 07 Unlock Quest"] = {
392176,
},
["DNT - Dragonscale Expedition - Rank 09 Unlock Quest"] = {
392177,
392178,
},
["DNT - Dragonscale Expedition - Rank 11 Unlock Quest"] = {
392179,
},
["DNT - Dragonscale Expedition - Rank 13 Unlock Quest"] = {
392180,
396930,
},
["DNT - Dragonscale Expedition - Rank 14 Unlock Quest"] = {
392181,
},
["DNT - Dragonscale Expedition - Rank 15 Unlock Quest"] = {
392182,
},
["DNT - Dragonscale Expedition - Rank 16 Unlock Quest"] = {
392183,
},
["DNT - Dragonscale Expedition - Rank 17 Unlock Quest"] = {
392184,
},
["DNT - Dragonscale Expedition - Rank 19 Unlock Quest"] = {
392185,
},
["DNT - Dragonscale Expedition - Rank 20 Unlock Quest"] = {
392186,
},
["DNT - Dragonscale Expedition - Rank 21 Unlock Quest"] = {
392187,
},
["DNT - Dragonscale Expedition - Rank 22 Unlock Quest"] = {
392188,
},
["DNT - Dragonscale Expedition - Rank 24 Unlock Quest"] = {
392189,
396932,
},
["DNT - Dragonscale Expedition - Rank 25 Unlock Quest"] = {
392190,
},
["Bindung der Ahnen"] = {
392197,
392198,
},
["Sarghas Talisman"] = {
392200,
392209,
392210,
},
["Windfeger"] = {
392207,
},
["Feder der Vergessenen"] = {
392208,
},
["[DNT] Get Bone"] = {
392211,
392212,
},
["[DNT] Teleport Visuals"] = {
392213,
},
["Trainingsparcours von Nokhudon"] = {
392215,
},
["Gabe des Greifen"] = {
392216,
},
["[DNT] Duckling"] = {
392219,
},
["Urtümliches Stampfen"] = {
392222,
},
["Lavasalve"] = {
392227,
392229,
392230,
},
["[DNT] Fishing Rod Kill Credit"] = {
392231,
},
["[DNT] Carry Sack"] = {
392234,
},
["Trophäe des erfahrenen Jägers"] = {
392237,
},
["[DNT] Dracthyr Painting"] = {
392238,
},
["[DNT] Blue Dragon Missile Low"] = {
392240,
},
["[DNT] Wave Plush"] = {
392242,
},
["Ruhiger Badgleiter"] = {
392245,
393800,
},
["[DNT] Get Plush"] = {
392249,
392251,
392252,
},
["Entzogen"] = {
392253,
1244511,
},
["Harmonisches Blühen"] = {
392256,
},
["Seismische Stiefel"] = {
392258,
392260,
},
["Caught in Water Trap [DNT]"] = {
392259,
392266,
},
["TESTZAUBER"] = {
392261,
},
["Oschisuche"] = {
392270,
},
["Jäger gegen Wildheit"] = {
392271,
},
["Mächtiger Dreh"] = {
392273,
392278,
},
["Bester Freund des Jägers"] = {
392275,
},
["Oschisuche abbrechen"] = {
392276,
},
["Brut hüten"] = {
392277,
392292,
},
["Steinbeschuss"] = {
392280,
392289,
392307,
392308,
392309,
392314,
392662,
392668,
},
["Schlängeln"] = {
392282,
392291,
},
["Oschi gefunden!"] = {
392286,
},
["Wasserwerfer"] = {
392293,
392294,
392295,
},
["Funkensprühende Spucke"] = {
392298,
},
["Unterschwelliges Wachstum"] = {
392301,
},
["Schlitten ziehen"] = {
392311,
},
["Üppige Erde"] = {
392315,
},
["Water Trap Visual [DNT]"] = {
392316,
},
["Flussbad"] = {
392317,
392320,
392321,
392596,
394028,
},
["Zerschmetternder Flügelhieb"] = {
392323,
},
["Kataklysmischer Entzug"] = {
392324,
},
["Üppiges Grün"] = {
392325,
392329,
},
["Hornkeil"] = {
392330,
392332,
},
["Water Beam [DNT]"] = {
392333,
},
["Sturmdurchdringung"] = {
392335,
392339,
},
["Gewaltiger Prankenhieb"] = {
392338,
392341,
},
["Kataklysmischer Schlag"] = {
392340,
392359,
392376,
},
["Ohn Lite trinken"] = {
392343,
},
["[DNT] Read Book"] = {
392344,
},
["[DNT] Get Book"] = {
392345,
},
["Questline Sinfall Completer [DNT]"] = {
392346,
},
["Lavaschleuder"] = {
392347,
392472,
},
["[DNT] Have Book"] = {
392348,
},
["Dracthyr Wearing Sunglasses [DNT]"] = {
392350,
},
["Lebende Schlammmaske"] = {
392351,
},
["Grimmiger Sturm"] = {
392352,
},
["[DNT] Paige Test appearance"] = {
392353,
},
["Kill Credit: Dragonriding [DNT]"] = {
392354,
},
["Wiederaufforstung"] = {
392356,
392360,
},
["Mechanzug"] = {
392357,
392361,
},
["Kill Credit: Spear [DNT]"] = {
392358,
},
["[DNT] Subscribed to Hyena Facts"] = {
392363,
},
["Storyteller Available [DNT]"] = {
392367,
},
["Heard: Sendrax Story [DNT]"] = {
392368,
},
["[DNT] Drakonid Magic Painting"] = {
392371,
},
["[DNT] Create Item - The Black Locus"] = {
392374,
},
["Irdene Waffe"] = {
392375,
},
["[DNT] Dracthyr Initial Login (Template Only)"] = {
392377,
},
["Lady Federschein"] = {
392380,
},
["Anziehender Einschlag"] = {
392383,
392385,
392386,
392387,
},
["Fatales Gemisch"] = {
392384,
},
["Feuerschlund"] = {
392394,
395292,
},
["Plündern von Stoffen der Dracheninseln"] = {
392396,
},
["Schriftrollenständer"] = {
392397,
},
["Sturmwolkendetonation"] = {
392398,
392399,
1313127,
},
["Windversiegelte Manakapsel"] = {
392409,
392421,
},
["Käferstoß"] = {
392411,
392412,
},
["Käferansturm"] = {
392413,
392414,
392416,
},
["Eisige Stapel"] = {
392417,
},
["Siegel lösen"] = {
392418,
},
["Beschmutzter Bogen von Sartaq"] = {
392419,
},
["Haab helfen"] = {
392422,
392429,
},
["Steuerung für bereiftes Schwebeschiffchen"] = {
392427,
},
["Erde erwecken"] = {
392436,
403209,
},
["[DNT] Shield Equipped"] = {
392437,
},
["Entchen"] = {
392439,
392441,
},
["Lederkürschnerei"] = {
392440,
},
["Widderwut"] = {
392442,
},
["Combo"] = {
392443,
392444,
392446,
392447,
395026,
},
["Schuppenkürschnerei"] = {
392445,
},
["Gebietsschmettern"] = {
392449,
},
["Ensemble: Kettenrüstung des glorreichen Drachenreiters"] = {
392450,
},
["Brennende Adern"] = {
392454,
},
["Wütender Kopfstoß"] = {
392455,
392458,
},
["Zirp"] = {
392456,
},
["Wütender Sprint"] = {
392459,
392460,
392461,
392462,
392464,
},
["[DNT] Fear Self"] = {
392463,
},
["Scharren"] = {
392466,
},
["[DNT] Growlbossify Success"] = {
392468,
},
["Köder vorbereiten"] = {
392470,
},
["Erdinfusion"] = {
392474,
392519,
407679,
407693,
},
["Setting Bait Catch-Up [DNT]"] = {
392477,
392478,
392479,
},
["Lavadreher"] = {
392480,
},
["Kombo"] = {
392483,
},
["[DNT] Bow of Sartaq visual"] = {
392485,
},
["Geisteransturm"] = {
392492,
392497,
392512,
395231,
395234,
395237,
395238,
1288300,
},
["[DNT] Summon Bread"] = {
392494,
},
["[DNT] Throw Bread"] = {
392495,
},
["Ensemble: Ornat des verderbten Runenlords"] = {
392499,
},
["Ensemble: Plattenpanzer des Beschützers von Val'sharah"] = {
392500,
},
["[DNT] Achievement Credit - Nesingwary 001"] = {
392501,
},
["Ensemble: Lederrüstung des Sylvanpirschers"] = {
392502,
},
["Gefüttertes Entchen"] = {
392504,
},
["Boot auf dem Wasser - Prüfung"] = {
392506,
},
["Todessprecher"] = {
392507,
},
["[DNT] Entrance Convo"] = {
392515,
},
["[DNT] Full Absorb Storm Damage"] = {
392516,
},
["Vollgefressenes Entchen"] = {
392517,
},
["[DNT]Grimrail Assault Skip Protection"] = {
392518,
},
["Tee schlürfen"] = {
392520,
392702,
1270881,
},
["Dracheneruption beschwören"] = {
392521,
},
["Ensemble: Kettenrüstung des Gezeitenrufers"] = {
392522,
},
["Decharge Essence [DNT]"] = {
392523,
},
["Essenzblitz"] = {
392524,
1261997,
1262001,
},
["Flunkerchens Sprungangriff"] = {
392525,
},
["Ensemble: Gewänder der Leere"] = {
392526,
},
["[DNT] Climbing Gear"] = {
392527,
392544,
392546,
392547,
392548,
392549,
392550,
392552,
392553,
392554,
392555,
392556,
405310,
405311,
405312,
405314,
420308,
420309,
420310,
420311,
446316,
448181,
453610,
457661,
1255543,
1255544,
1289612,
},
["Erfolgezähler"] = {
392528,
},
["Beschmutzter Speer von Tolui"] = {
392531,
},
["[DNT] Spear of Tolui visual"] = {
392532,
},
["Helping A Haab Cancel [DNT]"] = {
392534,
},
["[DNT] Shikzar Talked To"] = {
392535,
},
["Traurig und wütend"] = {
392538,
},
["Irdener Ausbruch"] = {
392539,
392545,
397466,
412249,
412260,
412263,
412580,
412581,
},
["Beschmutzte Kriegsaxt von Berke"] = {
392541,
},
["Ensemble: Schlachtrüstung der Leere"] = {
392551,
},
["[DNT] Find Bread (Quest)"] = {
392558,
},
["Streckenstart"] = {
392559,
},
["Count Harpooners (DNT)"] = {
392560,
},
["Wirbelnde Zerstörung"] = {
392561,
392563,
392565,
},
["[DNT] War Axe of Berke visual"] = {
392567,
},
["Geschmolzenes Blut"] = {
392569,
392570,
407706,
410643,
410651,
1306111,
},
["Eisengeschmiedeter Zertrümmerer, kosmetisch"] = {
392571,
},
["Urdonnerwolken beschwören"] = {
392573,
392574,
392575,
1307502,
1307511,
},
["Steinbrechersprung"] = {
392579,
392582,
392583,
402899,
},
["[DNT] Lean with Tuskarr LAdle"] = {
392580,
},
["[DNT] Achievement Credit - Hunt Steps"] = {
392581,
},
["Essenzdetektor"] = {
392584,
},
["[DNT] Kill Credit: Chest Event"] = {
392585,
},
["[DNT] Cobalt Assembly Achievement Tracker"] = {
392587,
},
["[DND] Great Shot"] = {
392591,
},
["[DNT] Achievement Credit - Complete Grand Hunt"] = {
392593,
400426,
},
["Entflammtes Arsenal"] = {
392594,
},
["Nach Iskaara segeln"] = {
392595,
},
["Umgehungscode einfügen"] = {
392598,
},
["[DND] Legendary Shot"] = {
392600,
392602,
392605,
392606,
392607,
392608,
392609,
},
["Ensemble: Tracht der feierlichen Wache"] = {
392601,
},
["Kompendium der Liebe"] = {
392603,
},
["[DNT] Controller 2 hour timer"] = {
392604,
},
["Cosmetic Fire Nova with Battle Roar (DNT)"] = {
392610,
},
["[DNT] Stop Looping Anim Kit"] = {
392611,
},
["Dragonspawn Channel Omni 50%, Blue [DNT]"] = {
392617,
407862,
},
["Hors d'oeuvres genießen"] = {
392618,
423222,
},
["Obstteller genießen"] = {
392619,
423218,
},
["Wein schlürfen"] = {
392620,
},
["Transport Duration [DNT]"] = {
392623,
392771,
393980,
395100,
397102,
},
["[DNT]Cancel Achievement Auras"] = {
392628,
},
["Greeter Flowers Off [DNT]"] = {
392630,
},
["Pulverisierender Atem"] = {
392631,
392633,
392635,
},
["Greeter Flowers On [DNT]"] = {
392632,
},
["Auf die Abgewetzte Drachenschuppe warten"] = {
392634,
},
["[DNT] Dragonspawn Cooking"] = {
392637,
},
["Wearing Hot Springs Sunglasses [DNT]"] = {
392639,
},
["Echt schick!"] = {
392643,
},
["Cosmetic Aura: Wind Swirl [DNT]"] = {
392644,
},
["Cosmetic Aura: Earth Swirl [DNT]"] = {
392645,
},
["Targeting Dummy [DNT]"] = {
392646,
},
["Immerscheinnektar"] = {
392647,
},
["Inschriftenkundespezialisierung erlernt"] = {
392652,
},
["Lederverarbeitungsspezialisierung erlernt"] = {
392654,
},
["Bergbauspezialisierung erlernt"] = {
392655,
},
["[DNT] Flying from Archives to Assembly"] = {
392658,
392664,
392667,
},
["Verheerender Hüpfer"] = {
392660,
},
["Trophäenmaske der Djaradin"] = {
392661,
392690,
},
["Hoffnungsdrachen steigen lassen"] = {
392674,
392696,
392711,
392713,
392715,
392716,
392717,
392719,
392720,
392722,
},
["Massiver Platscher"] = {
392675,
},
["Perform Actionset [DNT]"] = {
392676,
},
["Eisvortex"] = {
392681,
392682,
392684,
},
["Kite Rope [DNT]"] = {
392683,
},
["Ohrenbetäubende Explosion"] = {
392686,
392688,
392704,
},
["[DNT]Breath of Life AI Aura"] = {
392689,
},
["Cracktooth's Trophies [DNT]"] = {
392691,
},
["Stacheleberstolz"] = {
392692,
},
["Mohnblume werfen"] = {
392693,
},
["Unique Creature Ping - 1 (DNT)"] = {
392694,
},
["Frostketten"] = {
392695,
},
["Leerer Seelenkäfig"] = {
392697,
},
["Saat der erneuerten Seelen"] = {
392700,
},
["[DNT] Frost Tomb Warning Aura"] = {
392705,
392723,
},
["Unique Creature Ping - 2 (DNT)"] = {
392706,
},
["Ensemble: Obsidiandracthyrkettenrüstung"] = {
392707,
},
["[DNT] Dragonspawn Taking Notes"] = {
392710,
},
["Eisiges Spucken"] = {
392724,
},
["Blaseneffekt"] = {
392725,
},
["Schlafrebentee"] = {
392726,
},
["Blasenmohntee"] = {
392727,
},
["Reißendes Schlitzen"] = {
392734,
404945,
1272689,
1272726,
},
["AICast: Heilung"] = {
392745,
},
["Heilungseffekt"] = {
392746,
},
["Ensemble: Sabellians Stoffrüstungsgewänder"] = {
392747,
},
["Love Heart - Generic, Low [DNT]"] = {
392748,
},
["[DNT] Training Course Tracking"] = {
392751,
392753,
392756,
392853,
},
["Startschub"] = {
392752,
392886,
401659,
},
["Totem des Verfalls beschwören"] = {
392754,
392755,
},
["Sturmgewitteratem"] = {
392757,
1293154,
1293155,
1293167,
1293175,
1293176,
1293178,
},
["Elementarschmettern: Luft"] = {
392761,
},
["Widdersprung"] = {
392762,
392764,
392765,
392766,
},
["FX - Test - ScreenEffect - SK"] = {
392767,
},
["Cancel Aura and Update Phase Shift"] = {
392769,
},
["Auf die Draufgängerische Drachenschuppe warten"] = {
392770,
},
["Gletscherwirbelwind"] = {
392772,
392773,
392774,
392804,
},
["Cover: Gossip Option [DNT]"] = {
392775,
392805,
392809,
392813,
},
["Grausame Schläge"] = {
392777,
},
["Wutschäumender Berserker"] = {
392792,
392793,
},
["Unique Creature Ping - 3 (DNT)"] = {
392798,
},
["Hornswalds helfender Helm"] = {
392799,
},
["Unique Creature Ping - 4 (DNT)"] = {
392801,
},
["Ortsgebundene Sturmfresserin"] = {
392802,
},
["Störende Ziege"] = {
392806,
392874,
},
["Disruptive Goat: Target Selector [DNT]"] = {
392807,
},
["Unique Creature Area Trigger (DNT)"] = {
392811,
},
["Elementarschmettern: Erde"] = {
392812,
},
["[DNT] Create Timed Item"] = {
392814,
},
["[DNT] Destroy Timed Item"] = {
392815,
},
["Unique Creature - Aura (DNT)"] = {
392818,
},
["Elementarschmettern: Feuer"] = {
392819,
},
["Elementarschmettern: Frost"] = {
392820,
},
["Elementarschmettern: Ordnung"] = {
392821,
},
["Harpunenziehen, Lava"] = {
392822,
},
["Release Fish [DNT]"] = {
392823,
},
["Super-Panzerkhanbande"] = {
392825,
392827,
},
["Interact  (Summon Trained Magamammoth )"] = {
392830,
392831,
392834,
},
["Schlammbad"] = {
392832,
392833,
392835,
392836,
395941,
},
["[DNT] Toy Spell Visual"] = {
392837,
},
["[DNT] Block Test Phys/Ranged"] = {
392839,
},
["[DNT] Block Test Phys/Magic"] = {
392840,
},
["Hungriges Zubeißen"] = {
392841,
392855,
},
["[DNT] Block Test Phys+Fire/Magic"] = {
392842,
},
["[DNT] Block Test Phys+Fire/Ranged"] = {
392843,
},
["[DNT] Block Test Phys+Fire/Melee"] = {
392844,
},
["[DNT] Block Test Fire/Melee"] = {
392845,
},
["[DNT] Block Test Fire/Ranged"] = {
392846,
},
["[DNT] Block Test Fire/Magic"] = {
392847,
},
["[DNT] Block Test Fire/Magic - Unblockable"] = {
392848,
},
["[DNT] Block Test Phsyical/Magic - No Defense"] = {
392849,
},
["Ensemble: Kettenrüstung der Leere"] = {
392850,
},
["[DNT] QA Test +5% Block Chance"] = {
392851,
},
["Tödlicher Ausfall"] = {
392854,
},
["Oschi beschwören (Eiskrabbe)"] = {
392861,
},
["[DNT] Cancel Conversation 1"] = {
392865,
},
["Höllisches Blöken"] = {
392867,
392870,
},
["Ensemble: Kriegsplatte der Leere"] = {
392868,
},
["[DNT]Pull Centaur Interrupted"] = {
392872,
},
["Disruptive Goat Trigger [DNT]"] = {
392873,
},
["Pyrotechnics, Fire [DNT]"] = {
392875,
},
["[DNT] Block Test Fire/Magic - Ignores Armor"] = {
392877,
},
["[DND] Elemental Air Storm"] = {
392878,
},
["[DND] Elemental Earth Storm"] = {
392879,
},
["[DND] Elemental Fire Storm"] = {
392880,
},
["[DND] Elemental Water Storm"] = {
392881,
},
["Pyrotechnics, Storm [DNT]"] = {
392882,
},
["Wilde Suche"] = {
392884,
},
["Bar Gossip Suppression [DNT]"] = {
392887,
},
["Picknickpanik"] = {
392889,
392892,
392893,
},
["Channel: Blue Beam to Target [DNT]"] = {
392890,
},
["Genießt ein erfrischendes Getränk"] = {
392894,
},
["[DNT] Kul Tiras Tankard Cosmetic"] = {
392895,
},
["Verhärteter Berg"] = {
392896,
393756,
393758,
397185,
},
["Cosmetic Water Chain Restraint - Right (DNT)"] = {
392897,
},
["Cosmetic Water Chain Restraint - Left (DNT)"] = {
392898,
},
["Unbändige Umleitung"] = {
392900,
},
["Channel: Spell Practice - Blue [DNT]"] = {
392901,
},
["[DNT]Stun Boss"] = {
392905,
408906,
},
["Ausgeburt des Berges"] = {
392909,
},
["Umfassende Zurückweisung"] = {
392910,
},
["Unbeirrbarer Geist"] = {
392911,
},
["Lightning Shield Bunny [DNT]"] = {
392912,
},
["Goblin Trap Appearance [DNT]"] = {
392913,
},
["Himmlische Einsicht"] = {
392914,
},
["Flammende Entstehung"] = {
392926,
},
["Doppeltes Temperament"] = {
392927,
},
["Tirions Hingabe"] = {
392928,
414720,
415299,
},
["Fire Storm Trigger (DNT)"] = {
392929,
},
["[DNT] OOB Visual"] = {
392930,
397750,
},
["Wilder Ritt"] = {
392932,
392933,
392934,
},
["Verehrung"] = {
392938,
392939,
414407,
414408,
414411,
},
["Conversation Aura: Talk Only - upper body [DNT]"] = {
392942,
396209,
},
["Drakonische Kürschnereiabhandlung"] = {
392944,
},
["Loderndes Chaos"] = {
392945,
392971,
392977,
392981,
392984,
},
["Salz werfen"] = {
392946,
392947,
},
["[DNT] Ping Slurpo to Spawn"] = {
392948,
},
["[DNT] Toss Salt"] = {
392949,
},
["Grenzenlose Erlösung"] = {
392951,
},
["Ergreifende Flamme"] = {
392953,
392955,
},
["Unbeugsamer Tritt"] = {
392957,
},
["Inspirierende Infusionen"] = {
392961,
},
["Zauberblock"] = {
392966,
},
["[DNT] Timed Aura"] = {
392968,
},
["Hold Bowl of Meat [DNT]"] = {
392969,
},
["[DNT] Spawn Enkine"] = {
392974,
},
["[DNT] Timed Aura - Check"] = {
392976,
},
["Würziger Köder"] = {
392978,
},
["[DNT] Standing in Fishing Spot"] = {
392980,
},
["Himmelweit"] = {
392991,
393048,
},
["Stille Lava"] = {
392992,
},
["Jadeweg"] = {
392994,
},
["Arkanstabilisierte Vorräte"] = {
392998,
},
["Gezeitenrausch"] = {
393006,
393011,
393012,
393013,
393023,
393025,
393026,
393033,
393046,
},
["Empfindliche Haut"] = {
393008,
},
["Meisterschaft: Astralanrufung"] = {
393014,
},
["[DNT] Council Aggro 1"] = {
393016,
},
["[DNT] Council Aggro 2"] = {
393017,
},
["[DNT] Council Aggro 3"] = {
393018,
},
["Völlig fabelhaft"] = {
393021,
},
["Verbesserte Handauflegung"] = {
393027,
},
["Ensemble: Lederrüstung des Kvaldirspähers"] = {
393028,
},
["Wuterfüllte Würfe"] = {
393029,
},
["Verbesserter heiliger Schild"] = {
393030,
},
["Ensemble: Kriegsplatte des Helarjarberserkers"] = {
393032,
},
["Tee der unbeschwerten Flamme"] = {
393034,
},
["Kraft aus der Widrigkeit"] = {
393038,
393071,
},
["Himmelsberührung"] = {
393047,
405044,
},
["Himmelsberührungserschöpfung"] = {
393050,
},
["Tausendbisspiranha"] = {
393059,
},
["Himmelblauer Stachelfisch"] = {
393060,
},
["Querflossen-Flügelrossfisch"] = {
393061,
},
["Temporaler Drachenkopf"] = {
393062,
},
["Schuppenbauchmakrele"] = {
393063,
},
["Inselfinnenschwertfisch"] = {
393064,
},
["Schimmernder Schatz"] = {
393065,
},
["Raureifflossenthunfisch"] = {
393066,
},
["Magmadrescher"] = {
393067,
},
["Prismatischer Springer"] = {
393068,
},
["[DNT] Ride Minecart Ready"] = {
393069,
},
["New Class Order"] = {
393070,
},
["PvP-Ausrüstung aufwerten"] = {
393073,
},
["Misaligned [DNT]"] = {
393077,
393078,
},
["[DNT] Caravan 1 Kill Credit"] = {
393084,
},
["[DNT] Caravan 2 Kill Credit"] = {
393085,
},
["[DNT] Caravan 3 Kill Credit"] = {
393086,
},
["Ohn'ahras Segen"] = {
393088,
},
["Complete Ley Line Crystal Cave Puzzle [DNT]"] = {
393090,
},
["[DNT] Drake Grotto WQ - 2 - Visual"] = {
393091,
},
["Twister Visual DNT"] = {
393092,
},
["Flex>Applaud[DNT]"] = {
393093,
},
["Leylinienneuausrichtung"] = {
393094,
},
["Kiss>Kiss[DNT]"] = {
393095,
},
["Conversation Aura: Talk/Question/Flex/Laugh/Kiss [DNT]"] = {
393096,
},
["[DNT] Opening Aggro - Kadros - PAH"] = {
393097,
},
["Verbotene Technik"] = {
393098,
393099,
},
["[DNT] Opening Aggro - Embar - PAH"] = {
393100,
},
["[DNT] Opening Aggro - Opalfang - PAH"] = {
393101,
},
["[DNT] Opening Aggro - Dathea - PAH"] = {
393102,
},
["Aligned [DNT]"] = {
393103,
},
["[DNT] Failure - Kadros - PAH"] = {
393104,
},
["[DNT] Failure - Embar - PAH"] = {
393106,
},
["[DNT] Failure - Opalfang - PAH"] = {
393109,
},
["[DNT] Failure - Dathea - PAH"] = {
393110,
},
["[DNT] Gender Swap"] = {
393111,
},
["Draenei Male Jewel Aura [DNT]"] = {
393113,
},
["Verbesserter unermüdlicher Verteidiger"] = {
393114,
},
["OnLunkerr Handler (Harpooned!) (threat reduction)"] = {
393119,
407575,
},
["Umherstreifender Zyklon"] = {
393122,
393204,
393211,
},
["[DNT] Expedition Backpack"] = {
393146,
},
["Centaur Sign Language: Continue On>No [DNT]"] = {
393147,
},
["Centaur Sign Language: Quest Accept>Quest Turn In [DNT]"] = {
393150,
},
["Sturmkranz"] = {
393151,
},
["Centaur Sign Language: Give Order>Salute [DNT]"] = {
393164,
},
["Centaur Sign Language: Present>AttackBow/Shout [DNT]"] = {
393165,
},
["Conversation Aura: Centaur Sign Language [DNT]"] = {
393166,
},
["DNT - Knowledge Purchase - Valdrakken Accord"] = {
393200,
},
["DNT - Knowledge Purchase - Dragonscale Expedition"] = {
393201,
},
["DNT - Knowledge Purchase - Iskaara Tuskarr"] = {
393202,
},
["DNT - Knowledge Purchase - Maruuk Centaur"] = {
393203,
},
["Harpunenstrahltest"] = {
393205,
},
["Elementarerschöpfung"] = {
393208,
},
["Ohunaei tragen"] = {
393210,
},
["Lodernder Sturm"] = {
393213,
393215,
393217,
},
["[DNT] Stalker: Achievement Visual"] = {
393214,
},
["Quests des Nebligen Tals der Phase 7AB beginnen"] = {
393216,
},
["Hellish Bleat [DNT]"] = {
393219,
},
["Ei abliefern"] = {
393220,
},
["Pfad des Hütervermächtnisses"] = {
393222,
},
["Jubelt alle!"] = {
393223,
},
["[DNT] Drakonid Lifting"] = {
393247,
393257,
393260,
396871,
396878,
},
["Üblen Gefährten erwecken"] = {
393250,
},
["Hektische Beschleunigung"] = {
393251,
},
["Lehrling von Iskaara"] = {
393254,
393255,
},
["Pfad des Nestverteidigers"] = {
393256,
},
["Lehrling anweisen"] = {
393261,
},
["Pfad der Windesweiten"] = {
393262,
},
["[DNT] Dracthyr Visage F Painting"] = {
393264,
},
["Grauensblitz"] = {
393265,
},
["Felsatem"] = {
393266,
408622,
413993,
413996,
414001,
414007,
414009,
},
["Pfad der verfaulenden Wälder"] = {
393267,
},
["Happy Hornswog [DNT]"] = {
393269,
},
["[DNT] Eclipse Lake - WQ 01 - Ping - 3"] = {
393272,
},
["Pfad des drakonischen Diploms"] = {
393273,
},
["[DNT] Worldstate Event periodic"] = {
393275,
},
["Pfad des Obsidianschatzes"] = {
393276,
},
["Pfad der arkanen Geheimnisse"] = {
393279,
},
["[DNT] Instruct Apprentice - Override Button"] = {
393281,
},
["Pfad der titanischen Speicher"] = {
393283,
},
["[DNT] Eclipse Lake - WQ 01 - Accept"] = {
393284,
},
["[DNT] Eclipse Lake - WQ 01 - Abandon/Complete"] = {
393286,
},
["[DNT] Achievement: Vista 10"] = {
393287,
},
["[DNT] Achievement: Vista 01"] = {
393288,
},
["Khadins Weisheit"] = {
393294,
},
["Eisgeschmiedeter Beherrscher"] = {
393295,
},
["Frostpein"] = {
393296,
393297,
},
["Wimmern"] = {
393301,
},
["Flammenfaust"] = {
393302,
426869,
},
["Erdbarriere"] = {
393305,
},
["Flammenpein"] = {
393309,
393310,
393311,
393312,
393313,
},
["Flammengeschmiedeter Vernichter"] = {
393314,
},
["[DNT]Arctic Slam AI Aura"] = {
393316,
},
["Eier gesammelt"] = {
393317,
},
["Spineshell [DNT]"] = {
393318,
},
["Skullshell [DNT]"] = {
393319,
},
["Crustosteo's Skull Helmet [DNT]"] = {
393320,
},
["Ohunainkubation"] = {
393322,
},
["[DNT] Tuskarr Apprentice Collecting"] = {
393323,
},
["Ansturm der Nokhud"] = {
393324,
393325,
},
["Verfluchter Frost"] = {
393326,
},
["Gefrorener Atem"] = {
393327,
},
["Despawn Missiles (DNT)"] = {
393329,
},
["Obsidianprotowelpe"] = {
393330,
},
["Unnachgiebige Aggressivität"] = {
393334,
393348,
393358,
393407,
},
["[DNT] Eclipse Lake - WQ 01 - Ping - 4"] = {
393338,
},
["[DNT] Eclipse Lake - WQ 01 - Ping - 5"] = {
393342,
},
["Streckendebug"] = {
393343,
},
["Marsch der Entchen"] = {
393345,
393346,
393347,
393352,
},
["Im Szenariobereich"] = {
393349,
},
["[DNT] Jump to Pedestal"] = {
393354,
},
["Ruhiger Geist"] = {
393357,
},
["[DNT] Aura: In Area Trigger"] = {
393360,
397328,
397344,
},
["Essenz eines konzentrierten Sturms"] = {
393365,
},
["Dehydrieren"] = {
393366,
},
["Erdzersetzender Atem"] = {
393367,
393385,
},
["Destabilisierungsprotokoll"] = {
393368,
},
["Cenarius' Führung"] = {
393371,
393374,
393381,
393418,
},
["Nahrhaft satt"] = {
393372,
},
["Kill Credit: Rostrum [DNT]"] = {
393376,
},
["Checking If Player is on Rostrum: Periodic [DNT]"] = {
393377,
},
["Checking If Player is on Rostrum [DNT]"] = {
393378,
},
["[DNT] Get on the Pedestal or so help me"] = {
393383,
},
["Tracking Quest for Naming Whelp 01"] = {
393388,
},
["Tracking Quest for Naming Whelp 02"] = {
393389,
},
["Tracking Quest for Naming Whelp 03"] = {
393391,
},
["Tracking Quest for Naming Whelp 04"] = {
393392,
},
["Tracking Quest for Naming Whelp 05"] = {
393393,
},
["Sengende Klinge"] = {
393396,
},
["Chiwoge"] = {
393400,
393786,
},
["Cancel Convo [DNT]"] = {
393401,
408236,
408352,
408353,
408354,
408360,
408361,
408455,
409078,
409082,
409084,
409097,
409098,
409100,
409101,
409103,
409104,
409105,
409106,
409107,
409108,
409113,
409114,
409115,
420032,
424380,
425504,
429383,
429388,
432191,
432193,
432195,
432197,
432207,
432208,
432209,
432210,
432211,
432212,
432213,
432214,
432215,
444289,
445534,
449399,
1217822,
1217824,
1217830,
1220585,
1221664,
1222998,
1255840,
1255911,
1320961,
1320962,
1326848,
},
["Aura Periodic Talk>Talk (STRINGID target) [DNT]"] = {
393402,
422473,
},
["Drakoniumverteidiger"] = {
393404,
},
["Gestohlene Flamme"] = {
393405,
},
["Bebendes Schmettern"] = {
393406,
393419,
393420,
393436,
393437,
393472,
456942,
},
["Windsprung"] = {
393408,
393412,
},
["Windtanz"] = {
393413,
},
["Ursocs Führung"] = {
393414,
},
["Drakoniumgroßaxt"] = {
393416,
},
["[DND] Cancel Not Valid for Storms"] = {
393423,
},
["[DNT] Ping Crystalspine Winner"] = {
393424,
},
["Blitzende Klauen"] = {
393427,
},
["[DNT] Ping Crystalspine Winner's pet"] = {
393428,
},
["Sturmpein"] = {
393429,
393431,
393452,
},
["Drakonische Verstärkung"] = {
393438,
},
["Starker Windstoß"] = {
393439,
},
["Crow's Nest [DNT]"] = {
393445,
393473,
},
["On Rugged Dragonscale [DNT]"] = {
393447,
},
["Als Ausguck melden"] = {
393450,
393474,
},
["Geschmolzener Rülpser"] = {
393454,
},
["Smaragdgrüne Traumzeit"] = {
393455,
},
["Sturmgeschmiedeter Räuber"] = {
393459,
},
["Disarm (visual)"] = {
393461,
},
["Rennzeitbekanntgabe"] = {
393462,
393529,
},
["Barbarische Vergeltung"] = {
393465,
},
["Don't Fight Me [DNT]"] = {
393466,
},
["Ausguck der Abgewetzten Drachenschuppe"] = {
393468,
},
["Zum Deck zurückkehren"] = {
393469,
393477,
},
["Ausguck der Draufgängerischen Drachenschuppe"] = {
393475,
},
["Plattwalzen"] = {
393476,
393478,
1266275,
1266286,
},
["On Defiant Dragonscale [DNT]"] = {
393479,
},
["Tötungsbereich"] = {
393480,
459919,
459921,
1232952,
},
["Schlüsselsteinkarte festlegen: Obere Schwarzfelsspitze"] = {
393481,
},
["Schlüsselsteinkarte festlegen: Immergrüner Flor"] = {
393482,
411613,
},
["Schlüsselsteinkarte festlegen: Schattenmondgrabstätte"] = {
393483,
},
["Schlüsselsteinkarte festlegen: Auchindoun"] = {
393484,
},
["Schlüsselsteinkarte festlegen: Blutschlägermine"] = {
393485,
},
["Schlüsselsteinkarte festlegen: Himmelsnadel"] = {
393486,
},
["Schlüsselsteinkarte festlegen: Tempel der Jadeschlange"] = {
393487,
},
["Schlüsselsteinkarte festlegen: Brauerei Sturmbräu"] = {
393488,
},
["Schlüsselsteinkarte festlegen: Tor der Untergehenden Sonne"] = {
393489,
},
["Schlüsselsteinkarte festlegen: Shado-Pan-Kloster"] = {
393490,
},
["Schlüsselsteinkarte festlegen: Belagerung des Niuzaotempels"] = {
393491,
},
["Schlüsselsteinkarte festlegen: Mogu'shanpalast"] = {
393492,
},
["Schlüsselsteinkarte festlegen: Scholomance"] = {
393493,
},
["Schlüsselsteinkarte festlegen: Scharlachrote Hallen"] = {
393494,
},
["Schlüsselsteinkarte festlegen: Scharlachrotes Kloster"] = {
393495,
},
["Schlüsselsteinkarte festlegen: Akademie von Algeth'ar"] = {
393496,
},
["Schlüsselsteinkarte festlegen: Hallen der Infusion"] = {
393497,
},
["Schlüsselsteinkarte festlegen: Brackenfellhöhle"] = {
393498,
},
["Schlüsselsteinkarte festlegen: Das Azurblaue Gewölbe"] = {
393499,
},
["Schlüsselsteinkarte festlegen: Angriff der Nokhud"] = {
393500,
},
["Schlüsselsteinkarte festlegen: Neltharus"] = {
393501,
},
["Schlüsselsteinkarte festlegen: Rubinlebensbecken"] = {
393502,
},
["Schlüsselsteinkarte festlegen: Uldaman: Vermächtnis von Tyr"] = {
393503,
},
["Falle umkehren"] = {
393507,
393508,
},
["[DNT] Whelpling Conditional Name Override"] = {
393509,
393664,
393732,
393736,
393737,
},
["Geschmolzener Guss"] = {
393510,
393511,
393512,
393526,
408635,
409091,
413075,
},
["Vorgetäuschte Instabilität"] = {
393515,
393516,
},
["Event if Q03a/b Both Done [DNT]"] = {
393517,
394039,
},
["Sengendes Stampfen"] = {
393521,
393522,
393524,
393525,
393552,
},
["Fäulnisfalle"] = {
393527,
393535,
393545,
},
["Channel: Carry Bookstack Upper [DNT]"] = {
393530,
},
["Eiskalte Atmosphäre"] = {
393531,
393544,
},
["[DNT] Scalewatch Caverns - WQ 01 - Kill Credit"] = {
393534,
},
["Pfad aus Feuer"] = {
393537,
393539,
393546,
393548,
393567,
393577,
393578,
393581,
},
["Lavawurf"] = {
393538,
393540,
393542,
393543,
393553,
393554,
410609,
410641,
},
["10.0 Sound"] = {
393541,
},
["Windstoßhieb"] = {
393547,
},
["Urzeitliche Inspiration"] = {
393549,
},
["Gegenwinde"] = {
393550,
393551,
},
["Spielercharaktere suchen"] = {
393555,
393558,
},
["Kettenblitzatem"] = {
393556,
393557,
393559,
393560,
393564,
},
["Aschenscherbenentzünder"] = {
393573,
393576,
},
["Flammenentfacher"] = {
393582,
},
["Meisterhammer"] = {
393583,
393853,
396958,
455533,
1224093,
},
["Hornhieb"] = {
393584,
},
["Händlergegenstände verschwinden lassen"] = {
393591,
},
["Verkäufer"] = {
393594,
1218097,
1262247,
},
["Fragmentierten Energiekern beschwören"] = {
393600,
},
["Speer des Berges"] = {
393601,
393610,
393615,
393616,
393619,
},
["Explosive Verbrennung"] = {
393604,
393612,
393749,
398204,
398985,
422484,
1247522,
1247524,
},
["Leben verschlucken"] = {
393607,
},
["Todesritterklassenset, Blut, 2 Teile"] = {
393621,
},
["Todesritterklassenset, Blut, 4 Teile"] = {
393622,
},
["Todesritterklassenset, Frost, 2 Teile"] = {
393623,
},
["Todesritterklassenset, Frost, 4 Teile"] = {
393624,
},
["[DNT] Scalewatch Caverns - WQ 01 - Take Key"] = {
393625,
},
["Todesritterklassenset, Unheilig, 2 Teile"] = {
393626,
},
["Todesritterklassenset, Unheilig, 4 Teile"] = {
393627,
394896,
},
["Dämonenjägerklassenset, Verwüstung, 2 Teile"] = {
393628,
},
["Dämonenjägerklassenset, Verwüstung, 4 Teile"] = {
393629,
},
["Dämonenjägerklassenset, Rachsucht, 2 Teile"] = {
393630,
},
["Dämonenjägerklassenset, Rachsucht, 4 Teile"] = {
393631,
},
["Druidenklassenset, Gleichgewicht, 2 Teile"] = {
393632,
},
["Druidenklassenset, Gleichgewicht, 4 Teile"] = {
393633,
},
["Druidenklassenset, Wildheit, 2 Teile"] = {
393635,
},
["Druidenklassenset, Wildheit, 4 Teile"] = {
393636,
},
["Druidenklassenset, Wächter, 2 Teile"] = {
393637,
},
["Druidenklassenset, Wächter, 4 Teile"] = {
393638,
},
["Druidenklassenset, Wiederherstellung, 2 Teile"] = {
393639,
},
["Druidenklassenset, Wiederherstellung, 4 Teile"] = {
393641,
},
["Ruferklassenset, Verheerung, 2 Teile"] = {
393642,
},
["Ruferklassenset, Verheerung, 4 Teile"] = {
393643,
},
["Ruferklassenset, Bewahrung, 2 Teile"] = {
393644,
},
["Ruferklassenset, Bewahrung, 4 Teile"] = {
393645,
},
["Jägerklassenset, Tierherrschaft, 2 Teile"] = {
393646,
},
["Jägerklassenset, Tierherrschaft, 4 Teile"] = {
393647,
},
["Jägerklassenset, Treffsicherheit, 2 Teile"] = {
393648,
},
["Jägerklassenset, Treffsicherheit, 4 Teile"] = {
393649,
},
["Jägerklassenset, Überleben, 2 Teile"] = {
393650,
},
["Jägerklassenset, Überleben, 4 Teile"] = {
393652,
},
["Magierklassenset, Arkan, 2 Teile"] = {
393653,
},
["Magierklassenset, Arkan, 4 Teile"] = {
393654,
},
["Magierklassenset, Feuer, 2 Teile"] = {
393655,
},
["Magierklassenset, Feuer, 4 Teile"] = {
393656,
},
["Magierklassenset, Frost, 2 Teile"] = {
393657,
},
["Magierklassenset, Frost, 4 Teile"] = {
393658,
},
["Mönchsklassenset, Braumeister, 2 Teile"] = {
393659,
},
["Mönchsklassenset, Braumeister, 4 Teile"] = {
393660,
},
["Mönchsklassenset, Nebelwirker, 2 Teile"] = {
393661,
},
["Mönchsklassenset, Nebelwirker, 4 Teile"] = {
393663,
},
["Mönchsklassenset, Windläufer, 2 Teile"] = {
393666,
},
["Hervorstechende Eruption"] = {
393667,
393669,
393671,
393676,
393680,
393687,
393694,
},
["Mönchsklassenset, Windläufer, 4 Teile"] = {
393668,
},
["Paladinklassenset, Heilig, 2 Teile"] = {
393670,
},
["Paladinklassenset, Heilig, 4 Teile"] = {
393672,
},
["Paladinklassenset, Schutz, 2 Teile"] = {
393673,
},
["Paladinklassenset, Schutz, 4 Teile"] = {
393674,
},
["Paladinklassenset, Vergeltung, 2 Teile"] = {
393675,
},
["Paladinklassenset, Vergeltung, 4 Teile"] = {
393677,
},
["Priesterklassenset, Disziplin, 2 Teile"] = {
393679,
},
["Priesterklassenset, Disziplin, 4 Teile"] = {
393681,
},
["Priesterklassenset, Heilig, 2 Teile"] = {
393682,
},
["Priesterklassenset, Heilig, 4 Teile"] = {
393683,
},
["Priesterklassenset, Schatten, 2 Teile"] = {
393684,
},
["Priesterklassenset, Schatten, 4 Teile"] = {
393685,
},
["Zerbrochenes Fragment"] = {
393686,
1236704,
1236713,
},
["Schamanenklassenset, Elementar, 2 Teile"] = {
393688,
},
["Schamanenklassenset, Elementar, 4 Teile"] = {
393690,
},
["Schamanenklassenset, Verstärkung, 2 Teile"] = {
393691,
},
["Schamanenklassenset, Verstärkung, 4 Teile"] = {
393693,
},
["Schamanenklassenset, Wiederherstellung, 2 Teile"] = {
393695,
},
["Schamanenklassenset, Wiederherstellung, 4 Teile"] = {
393697,
},
["Hexenmeisterklassenset, Gebrechen, 2 Teile"] = {
393698,
},
["Hexenmeisterklassenset, Gebrechen, 4 Teile"] = {
393699,
},
["Hexenmeisterklassenset, Dämonologie, 2 Teile"] = {
393701,
},
["Hexenmeisterklassenset, Dämonologie, 4 Teile"] = {
393702,
},
["Hexenmeisterklassenset, Zerstörung, 2 Teile"] = {
393703,
},
["Hexenmeisterklassenset, Zerstörung, 4 Teile"] = {
393704,
},
["Kriegerklassenset, Waffen, 2 Teile"] = {
393705,
},
["Kriegerklassenset, Waffen, 4 Teile"] = {
393706,
},
["Kriegerklassenset, Furor, 2 Teile"] = {
393708,
},
["Kriegerklassenset, Furor, 4 Teile"] = {
393709,
},
["Kriegerklassenset, Schutz, 2 Teile"] = {
393710,
},
["Kriegerklassenset, Schutz, 4 Teile"] = {
393711,
},
["Herzdurchbohrer"] = {
393718,
},
["Verkohlte Erde"] = {
393720,
393723,
},
["Sturmsturzflug"] = {
393722,
393772,
393773,
},
["Schurkenklassenset, Meucheln, 2 Teile"] = {
393724,
},
["Schurkenklassenset, Meucheln, 4 Teile"] = {
393725,
},
["Water Missile [DNT]"] = {
393726,
},
["Schurkenklassenset, Gesetzlos, 2 Teile"] = {
393727,
},
["Schurkenklassenset, Gesetzlos, 4 Teile"] = {
393728,
},
["Schurkenklassenset, Täuschung, 2 Teile"] = {
393729,
},
["Schurkenklassenset, Täuschung, 4 Teile"] = {
393730,
},
["Kampfgeheul"] = {
393731,
},
["Dracthyr: Azure Strike [DNT]"] = {
393733,
},
["Sengender Hammer"] = {
393735,
393739,
393743,
393747,
},
["Ping Fish [DNT]"] = {
393738,
},
["Dracthyr: Pyre (Impact) [DNT]"] = {
393740,
},
["Dracthyr: Pyre [DNT]"] = {
393741,
},
["Lohende Auswürfe"] = {
393742,
393754,
},
["Blüte der Trägheit"] = {
393744,
393750,
393753,
},
["Dracthyr: (TimeSpiral>ObsidianScales) [DNT]"] = {
393745,
},
["Sparring Aura: AzureStrike/Pyre/TimeSpiral/ObsidianScales [DNT]"] = {
393746,
},
["Ausgeburten des Berges"] = {
393748,
},
["Dampfquelle"] = {
393751,
393752,
393997,
},
["Fully Repair (DNT)"] = {
393757,
396604,
},
["Pfad des bewiesenen Werts"] = {
393764,
},
["Pfad der Großmagistrix"] = {
393766,
},
["Event if Expansion Live [DNT]"] = {
393770,
},
["Magmaatem"] = {
393783,
393784,
},
["Abenteuermodus"] = {
393788,
},
["Tüftelei: Bogenlichtvitalkorrektoren"] = {
393796,
},
["Verteidigungssysteme aktiviert"] = {
393798,
},
["[DNT] Coulisa Flavor - Entrance"] = {
393805,
},
["Erdkaskade"] = {
393806,
393808,
},
["Eisiges Netz"] = {
393813,
},
["Water Spout (DNT)"] = {
393814,
},
["Kurzschlussschaltkreise"] = {
393815,
},
["Gehärtete Splitter"] = {
393817,
},
["Hornschwung"] = {
393820,
},
["Putting on Hot Springs Sunglasses [DNT]"] = {
393821,
},
["Innerer Konflikt"] = {
393822,
},
["Bogenlichtvitalkorrektoren aufladen"] = {
393829,
},
["Geschmolzener Schlitzer"] = {
393830,
393842,
},
["Gefrierendes Toxin"] = {
393835,
393843,
},
["Erstickende Seemuschel"] = {
393836,
395652,
395655,
},
["[DNT] Force Mount into Ready Anim"] = {
393837,
},
["Schwingenreißer der Qalashi"] = {
393839,
394390,
},
["Zorn von Ashkaz"] = {
393840,
393841,
},
["[DNT] Area Trigger - Flavor Conversation A"] = {
393844,
393845,
},
["[DNT] Area Trigger - Flavor Conversation B"] = {
393846,
393847,
},
["[DNT] Area Trigger - Flavor Conversation C"] = {
393848,
393849,
},
["[DNT] Area Trigger - Flavor Conversation D"] = {
393850,
393851,
},
["[DNT] Blind Visual"] = {
393852,
},
["Titanensprungplattform deaktiviert"] = {
393854,
},
["Schildwachen rufen"] = {
393855,
393946,
393947,
393948,
},
["Water Elemental Stomp (DNT)"] = {
393857,
},
["Water Elemental Stomp - Jump Land (DNT)"] = {
393858,
},
["[DNT]Liang Test"] = {
393860,
},
["Titanensprungplattform - Erde zu Feuer"] = {
393863,
},
["Zahnfalle"] = {
393864,
393865,
393867,
},
["Kugel der Obsidianschuppe"] = {
393866,
393893,
393896,
},
["Verbesserte Blitzheilung"] = {
393870,
},
["[DNT] Ruby Gardener - Cosmetic"] = {
393871,
394107,
394397,
},
["Pick Renown Breadcrumb Quest Giver [DNT]"] = {
393872,
},
["Through the Nether (DNT)"] = {
393873,
},
["Zentaurenprozession der Smaragdgrünen Insel"] = {
393874,
},
["Summon Reverse Polymorphic Rune [DNT]"] = {
393875,
},
["Schmetterndes Stampfen"] = {
393876,
},
["[DNT] Ruby Gardener - Digging Action"] = {
393877,
393878,
},
["Flammenfeger"] = {
393880,
393881,
393882,
},
["Titanensprungplattform - Feuer zu Erde"] = {
393883,
},
["Zeldis Flung [DNT]"] = {
393885,
},
["Entflammte Verzweiflung"] = {
393886,
393892,
},
["Titanensprungplattform - Erde zu Frost"] = {
393887,
},
["Titanensprungplattform - Frost zu Erde"] = {
393889,
},
["Kartenschaden umkehren"] = {
393891,
},
["Gruselhelm"] = {
393900,
},
["Portal zu Boss 01 des Azurblauen Gewölbes"] = {
393902,
},
["[DNT] All Whelpling Conditional Name Override"] = {
393904,
},
["Titanische Fragmentierung"] = {
393907,
393908,
393909,
393910,
393911,
393912,
},
["Create Item [DNT]"] = {
393913,
459395,
461907,
464517,
464948,
468983,
469254,
471461,
471462,
471464,
471466,
1214510,
1219069,
1219109,
1235536,
1236297,
1236567,
1240487,
1240489,
1262031,
},
["[DNT]Molten Slash AI Aura"] = {
393916,
},
["Kriegsbefehle"] = {
393933,
},
["Fehlerhafte Barriere"] = {
393937,
},
["Sternweber"] = {
393940,
},
["Schuss des Sternwebers"] = {
393942,
},
["Kette des Sternwebers"] = {
393944,
},
["Sterne ins Wanken bringen"] = {
393954,
},
["Schwindendes Zwielicht"] = {
393956,
393957,
},
["[DNT] Drakonid Sitting/Reading - Left Hand"] = {
393975,
},
["Slyvern Mount Bought [DNT]"] = {
393976,
},
["Flüchtige Sande"] = {
393977,
},
["Sandlos"] = {
393978,
},
["Quecksilbersande"] = {
393979,
},
["Schwingende Sande"] = {
393985,
},
["[DNT]Stealth"] = {
393986,
393990,
393996,
394099,
394105,
},
["Zeitgefangene Sande"] = {
393989,
},
["[DNT] Hold Bomb"] = {
393992,
},
["Müde Sande"] = {
393994,
},
["Schaltkreiszusammenbruch"] = {
393998,
},
["Umleitung"] = {
393999,
},
["Standestracht für Lederpracht"] = {
394001,
},
["Ein Funken Wahnsinn"] = {
394003,
},
["[DNT] Delayed Conditional Name"] = {
394004,
394020,
},
["Kultivierte Kleidung"] = {
394005,
},
["Grubengewänder"] = {
394006,
},
["Ein professionelles Modell"] = {
394007,
},
["Bezaubernde Bekleidung"] = {
394008,
},
["Kleider machen Beute"] = {
394009,
1303610,
},
["Todschick"] = {
394011,
},
["Gleiterfahrzeug"] = {
394012,
},
["Schmucke Schutzkleidung"] = {
394015,
},
["Künstlerklamotten"] = {
394016,
},
["Verbesserte Schattentechniken"] = {
394023,
},
["[DNT] Throw Bomb"] = {
394024,
},
["[DNT] Drop Bomb"] = {
394025,
},
["Nach hinten ziehen"] = {
394034,
},
["Spaß entdeckt"] = {
394040,
394042,
},
["Fleischfallschirm"] = {
394041,
},
["[DNT] Scalewatch Caverns - WQ 01 - Give Key"] = {
394051,
},
["DNT - Iskaara Tuskarr - Rank 02 Unlock Quest"] = {
394052,
},
["Fährtenlesen auf den Dracheninseln"] = {
394053,
394077,
},
["Segen des Wasserfalls"] = {
394054,
},
["Entschlossenheit des Frontkämpfers"] = {
394056,
},
["DNT - Iskaara Tuskarr - Rank 15 Unlock Quest"] = {
394057,
},
["Anatomiekenntnisse"] = {
394059,
},
["Bienenstich"] = {
394060,
},
["[DNT] Kill Credit - Cirrus Flower"] = {
394064,
},
["Bewohner des Traums"] = {
394065,
394076,
},
["DNT - Valdrakken Accord - Rank 02 Unlock Quest"] = {
394071,
},
["[DNT] Garden Flavor - B"] = {
394075,
},
["Trefferstopp"] = {
394078,
394857,
395063,
397824,
},
["Freund der Fae"] = {
394081,
394083,
},
["[DNT] Flappucino Aura"] = {
394091,
},
["Auf die Alte Beyfir warten"] = {
394092,
},
["Staub im Wind"] = {
394093,
},
["Gespaltenes Firmament"] = {
394094,
394103,
394106,
394108,
},
["[DNT] Garden Flavor"] = {
394096,
},
["[DNT] Garden Flavor - A"] = {
394097,
},
["[DNT] Garden Flavor - C"] = {
394098,
},
["[DNT] Garden Flavor - D"] = {
394100,
},
["Fliegender Ansturm"] = {
394102,
394129,
394368,
394687,
},
["[DNT] Flappuccino Spell Aura"] = {
394117,
},
["Event (DNT)"] = {
394118,
396057,
},
["Carrying Flowers [DNT]"] = {
394134,
},
["Holding Jar [DNT]"] = {
394135,
},
["Schmiedeausbruch"] = {
394141,
},
["Heard [DNT]"] = {
394143,
394145,
394146,
394147,
394148,
394149,
},
["[DNT] Blazebound"] = {
394151,
},
["Felsfäuste"] = {
394157,
394158,
394159,
},
["Zone akzeptiert"] = {
394163,
},
["[DNT] Cygenoth's True Form"] = {
394166,
},
["[DNT] Gelikyr Kids Flavor Convos"] = {
394169,
},
["Dracheninselsamen pflanzen"] = {
394170,
},
["Schwachpunkte treffen"] = {
394173,
},
["Bivigosas Blutwurst"] = {
394174,
},
["Azurweben"] = {
394176,
394177,
394178,
},
["[DNT] Pick Hooves"] = {
394179,
},
["Zeitweben"] = {
394180,
394181,
394182,
},
["Heimathort Hell"] = {
394184,
394185,
394196,
394197,
},
["Verrottete Dracheninselsamen pflanzen"] = {
394188,
},
["Runenverzierte Serevitrute"] = {
394189,
},
["Pescas Patrouille"] = {
394202,
},
["Segenswiederherstellung des Wasserfalls"] = {
394204,
},
["Tsegs Zähigkeit"] = {
394205,
},
["[DNT] Pickaxe Attack 1h Snow Poof"] = {
394206,
},
["Transmutation"] = {
394207,
},
["Selbstverbreitende Dracheninselsamen pflanzen"] = {
394208,
},
["[DNT] Yeti Wear Hard Construction Hat"] = {
394210,
},
["[DNT] Yeti Hold hobo Sack"] = {
394211,
},
["Zauber für selbstverbreitenden Setzling"] = {
394213,
394231,
394236,
394247,
394248,
394249,
394250,
394251,
394252,
},
["Grausame Inspiration"] = {
394215,
},
["Purpurvorquin"] = {
394216,
},
["Saphirvorquin"] = {
394218,
},
["Bronzevorquin"] = {
394219,
},
["Obsidianvorquin"] = {
394220,
},
["[DNT] Gelikyr Flavor - Self Ping"] = {
394241,
},
["Anbieten"] = {
394242,
},
["[DNT] Dracthyr Evoker Login RTC (Post-Movie) Room 01"] = {
394245,
},
["Grausame Offenbarung"] = {
394253,
},
["Kobaltkehlenschlitzer"] = {
394258,
394259,
},
["Krabbenfalle werfen"] = {
394261,
394266,
394270,
},
["Zorn des Weltenbrechers"] = {
394262,
394267,
394268,
394269,
},
["Boshaftes Spalten"] = {
394263,
394264,
394265,
},
["[DNT] Ensnaring Trap"] = {
394271,
},
["Aufgebrachte Dracheninselsamen pflanzen"] = {
394273,
},
["Golemstand"] = {
394274,
},
["Tobende Erde herstellen"] = {
394276,
},
["Tobendes Feuer herstellen"] = {
394277,
},
["Tobende Luft herstellen"] = {
394278,
},
["[DNT] Dracthyr Evoker Login RTC (Post-Movie) Room 02"] = {
394279,
},
["Tobende Ordnung herstellen"] = {
394280,
},
["[DNT] Dracthyr Evoker Login RTC (Post-Movie) Room 03"] = {
394281,
},
["[DNT] Dracthyr Evoker Login RTC (Post-Movie) Room 04"] = {
394282,
},
["[DNT] Dracthyr Evoker Login RTC (Post-Movie) Room 05"] = {
394283,
},
["Tobenden Frost herstellen"] = {
394284,
},
["Tobenden Verfall herstellen"] = {
394285,
},
["Tobende Zorneskraft herstellen"] = {
394286,
},
["Wasserspieß"] = {
394288,
},
["Für Dgrlrggrth markiert"] = {
394291,
},
["Flammendestabilisierung"] = {
394293,
394295,
},
["Bubbled [DNT]"] = {
394297,
406721,
},
["Tödliche Befehlsgewalt"] = {
394298,
},
["Instabile Flamme"] = {
394299,
394300,
394301,
394302,
},
["Erinnerung an einen gequälten Marschall"] = {
394304,
394305,
},
["Unbewegliches Objekt"] = {
394307,
},
["Schneller Tod"] = {
394309,
},
["Anstiften"] = {
394311,
},
["Teeservice aus Walknochen"] = {
394317,
},
["Drachenteeservice"] = {
394318,
},
["Geheimes Strategem"] = {
394320,
},
["Verschlagenes Strategem"] = {
394321,
},
["Expeditionssprengladungen"] = {
394322,
},
["Abräumladung"] = {
394323,
},
["Schwaches Leuchten"] = {
394335,
},
["Salzstachel"] = {
394336,
},
["Reaktiver Felsboden"] = {
394340,
394347,
},
["Review Box Positive response [DNT]"] = {
394353,
},
["Raureifklaue"] = {
394355,
},
["[DNT] Alvin the Anvil is, in fact, an Anvil"] = {
394363,
394364,
},
["Das Ziel finden"] = {
394366,
},
["[DNT] 10FX Earth Beam"] = {
394370,
},
["Das Ziel treffen"] = {
394371,
},
["[DNT] Eating Dragonfruit"] = {
394372,
},
["Modisch wie eh und je!"] = {
394379,
},
["Fokussiertes Zielen"] = {
394384,
},
["Zeldis Sunglasses stolen [DNT]"] = {
394387,
},
["Animalischer Angriffswirbel"] = {
394388,
},
["[DNT] Taivan has Stopped Self Version"] = {
394389,
},
["Vergessene Melodien"] = {
394392,
},
["[DNT] Hold Watering Can"] = {
394396,
},
["Gefräßiges Gebrüll"] = {
394399,
},
["Grenzenloses Potenzial"] = {
394402,
},
["Sekundäre Passagierüberschreibung"] = {
394407,
},
["Loslassen"] = {
394408,
},
["Sternenzeug sammeln"] = {
394412,
},
["Hungernde Wut"] = {
394413,
1221133,
},
["Den Kosmos berühren"] = {
394414,
394451,
450356,
450360,
},
["Frisch gehärtet"] = {
394420,
},
["Gewässert!"] = {
394424,
},
["Umgekehrte Aufladung"] = {
394425,
394549,
},
["Flamme stabilisieren"] = {
394427,
394482,
},
["Wilde Wut der Nokhud"] = {
394429,
},
["[DNT] Ping Gerithus"] = {
394445,
},
["Paralysierende Toxine"] = {
394450,
},
["Brand der Bruthüterin"] = {
394452,
394453,
},
["Barriere der Bruthüterin"] = {
394455,
394456,
},
["Drachenglyphenresonanz"] = {
394458,
394515,
394517,
394518,
394521,
394522,
394523,
394526,
394529,
394537,
394538,
394539,
394541,
394542,
394543,
394545,
394546,
394547,
394548,
394551,
394553,
394554,
394555,
394556,
394557,
394592,
394594,
394600,
394601,
394605,
394611,
394612,
394626,
394627,
394629,
394630,
394631,
394632,
394633,
394634,
394635,
394636,
394637,
394638,
394650,
394655,
394656,
394657,
403266,
403310,
403312,
403314,
403316,
403322,
403324,
403328,
404998,
405023,
405026,
405027,
405031,
405033,
405034,
405037,
425984,
425985,
425987,
425988,
425989,
425990,
425991,
425993,
},
["Von Frost und Feuer inspiriert"] = {
394460,
},
["Von Feuer und Erde inspiriert"] = {
394461,
},
["Von Frost und Erde inspiriert"] = {
394462,
},
["Brennendes Brüllen"] = {
394464,
395427,
398981,
},
["Erdausbruch"] = {
394470,
394473,
394476,
},
["Life Pools Landing Timeline Scene Cancel [DNT]"] = {
394481,
},
["Review Box Used [DNT]"] = {
394484,
},
["Bellender Windstoß"] = {
394485,
394838,
454945,
454948,
},
["Sengende Verheerung"] = {
394487,
394488,
394489,
},
["Nicht das Boot, nach dem Ihr sucht"] = {
394490,
394491,
},
["Eruptionsstampfen"] = {
394492,
394494,
394508,
394665,
1214190,
1221383,
},
["Vulkanische Verwerfung"] = {
394496,
394499,
394501,
394502,
394503,
462317,
462318,
462469,
},
["Blutige Heilung"] = {
394504,
},
["Elementarkodex der ultimativen Macht"] = {
394505,
},
["Wirbelndes Magma"] = {
394506,
394535,
},
["Sengende Platte"] = {
394509,
},
["Leereneruptionen"] = {
394512,
394513,
394516,
394519,
394524,
417890,
417891,
417893,
},
["Rauschender Strom"] = {
394525,
394530,
},
["Überwallende Flamme"] = {
394528,
394560,
394561,
394562,
},
["Zeitkrümmer"] = {
394544,
},
["Leuchtende Kraft"] = {
394550,
},
["Energisches Lebensblut"] = {
394559,
394570,
},
["Heftiges Brüllen"] = {
394563,
},
["Kritisches Wachstum"] = {
394565,
},
["Quellendes Lebensblut"] = {
394571,
},
["Frostiger Furor"] = {
394573,
394708,
},
["[DNT] Sit + Eat Cooked Meat"] = {
394586,
394587,
},
["Cool bleiben"] = {
394588,
394590,
394596,
420170,
},
["Hund auferstehen lassen"] = {
394591,
},
["Schreckliches Brüllen"] = {
394598,
},
["Berserkerbeschuss"] = {
394604,
394606,
395612,
},
["Lichtweben"] = {
394609,
},
["Sunglasses stolen slime pulse [DNT]"] = {
394613,
},
["Zeldis Ooze found [DNT]"] = {
394617,
},
["Wendelring der vergangenen Zeit"] = {
394621,
},
["Schild der Absolution"] = {
394624,
},
["Schneller Ansturm"] = {
394639,
},
["Gefrorenes Zerschmettern"] = {
394641,
},
["Toxischer Flunk"] = {
394642,
},
["Gnadenloses Aufspießen"] = {
394647,
},
["Verwesungsfontäne"] = {
394649,
394654,
394659,
},
["Seismische Steigerung"] = {
394651,
},
["Bauchrumoritis"] = {
394658,
},
["Giftige Ernte"] = {
394660,
},
["Force: Return to Deck [DNT]"] = {
394661,
394739,
},
["Bauchsputum"] = {
394662,
},
["Schleime ausstoßen"] = {
394663,
394666,
394668,
394690,
394691,
},
["Lichtfunke"] = {
394667,
},
["Force: Teleport to Docks [DNT]"] = {
394671,
394742,
398440,
},
["Mahlstrom der Elemente"] = {
394677,
},
["[DNT] Inside The Tower"] = {
394678,
},
["Chaosmahlstrom"] = {
394679,
},
["Kugelblitz, weglaufen"] = {
394682,
394684,
},
["Geschmolzene Welle"] = {
394685,
394688,
394694,
449689,
451965,
},
["Überwallender Frost"] = {
394686,
394710,
394711,
394712,
},
["Seele erwecken"] = {
394692,
},
["Storm Announcement [DNT]"] = {
394695,
},
["Merithras Segen"] = {
394704,
1256577,
1256579,
1256581,
1256682,
1256688,
1256689,
},
["Frostdetonation"] = {
394705,
394706,
},
["Erinnerung an Tyr"] = {
394713,
},
["Verbündeter des Lichts"] = {
394714,
394715,
},
["Furor des Flusses"] = {
394717,
},
["Tutaqans Belobigung"] = {
394718,
},
["Dammbrecher"] = {
394721,
},
["Transportmittel verlassen"] = {
394722,
1283279,
1304679,
},
["Abwehrendes Licht"] = {
394727,
},
["Überwallende Erde"] = {
394728,
394732,
394734,
394735,
},
["Gebetsfokus"] = {
394729,
},
["Totemische Inspiration"] = {
394733,
},
["Erf"] = {
394736,
},
["Boshafter Säbelzahn"] = {
394737,
394738,
},
["Raszageth Convo (DNT)"] = {
394740,
},
["Showdown (DNT)"] = {
394741,
},
["Messy Eating [DNT]"] = {
394744,
},
["Überwallender Sturm"] = {
394748,
394751,
394752,
394753,
},
["Sturmdetonation"] = {
394749,
394750,
},
["Kurzer Ausflug"] = {
394754,
},
["Keine Aufsitzaura"] = {
394761,
400539,
},
["Flüssiger Stoß"] = {
394762,
394764,
},
["Rückhandstreich"] = {
394763,
},
["Elektrisierter Sturm"] = {
394768,
394769,
394773,
},
["[DNT] Move Boss to Cosmetic Phase"] = {
394772,
},
["Kultivieren"] = {
394774,
394798,
395015,
},
["Lodernder Meteor"] = {
394776,
},
["Ty'foons Taifun"] = {
394779,
394782,
},
["Drachkinzähmen leicht gemacht"] = {
394788,
},
["Rhythmus des Braumeisters"] = {
394797,
},
["Tobender Wirbelsturm"] = {
394807,
394814,
394817,
},
["Frostdestabilisierung"] = {
394818,
394825,
396898,
},
["Sengendes Brüllen"] = {
394824,
396610,
408620,
408624,
},
["[DNT] Cancel Primalist RP"] = {
394830,
},
["Zwo, eins, Risiko!"] = {
394831,
},
["Glyphenbenachrichtigung"] = {
394835,
},
["Kill Credit: Hunt Complete"] = {
394836,
},
["Erddestabilisierung"] = {
394837,
394841,
396903,
},
["Instabile Erde"] = {
394842,
394844,
394846,
394847,
426920,
},
["Felsrutsch"] = {
394843,
394853,
394865,
},
["Septische Wunden"] = {
394845,
},
["Maddened By Storm [DNT]"] = {
394850,
},
["Kill Credit: Dragonbane Keep Complete"] = {
394851,
},
["Begegnungssiegbonus"] = {
394852,
395044,
395046,
395047,
395048,
},
["Sturmdestabilisierung"] = {
394856,
394859,
396905,
},
["Instabiler Sturm"] = {
394860,
394862,
394866,
394867,
396821,
},
["Bronzener Sturzflug"] = {
394861,
},
["Widerwärtige Infusion"] = {
394863,
},
["Frost stabilisieren"] = {
394870,
394874,
},
["Mining Tool Equipped (DNT)"] = {
394872,
},
["Kill Credit: Feast Complete"] = {
394877,
},
["Erde stabilisieren"] = {
394878,
394880,
},
["Boshafte Konsequenz"] = {
394879,
},
["Sturm stabilisieren"] = {
394881,
394883,
},
["Kalendormu anpingen"] = {
394882,
394945,
},
["Brechender Ansturm"] = {
394887,
394891,
394897,
394901,
394905,
394907,
394911,
},
["Brutaler Opportunist"] = {
394888,
},
["Obsidianzitadelle überspringen"] = {
394889,
},
["Phase: NEVER [DNT]"] = {
394892,
},
["Flammenknüppel"] = {
394893,
394898,
},
["Geschliffene Klingen"] = {
394894,
},
["Donnernde Dampfwalze"] = {
394895,
394900,
434920,
436200,
436203,
436217,
436220,
436255,
436256,
443293,
443299,
443382,
443412,
443493,
443495,
443497,
443768,
443776,
},
["Ghulinfusion"] = {
394899,
},
["Brennender Schmetterschlag"] = {
394903,
415408,
415409,
},
["Unterkühlende Eruption"] = {
394912,
},
["Old Gods! [DNT]"] = {
394913,
},
["Mining Gear Equipped (DNT)"] = {
394914,
},
["Reserve Shard: Transport (Horde) [DNT]"] = {
394915,
},
["[DNT] Searing Meat"] = {
394916,
},
["Reserve Shard: Transport (Alliance) [DNT]"] = {
394919,
},
["Bebende Zerstörung"] = {
394921,
394922,
},
["Licht der Schöpfung"] = {
394927,
395998,
},
["Nemesis des Himmels"] = {
394928,
397118,
397119,
397478,
},
["Doppeltanz"] = {
394930,
},
["Siedendes Chaos"] = {
394934,
},
["Eye of the Storm VFX"] = {
394939,
},
["Elendes Quaken"] = {
394940,
394941,
394942,
},
["Tritte des fließenden Schwungs"] = {
394944,
},
["Fäuste des fließenden Schwungs"] = {
394949,
394951,
},
["[DNT] Homeward Hound Vehicle Safety"] = {
394955,
},
["Dracthyr Stylish Hat [DNT]"] = {
394957,
},
["Gebrechliche Seelen"] = {
394958,
},
["[DNT] Earth Dissolve In"] = {
394960,
413400,
},
["[DNT] Frost Dissolve In"] = {
394962,
},
["Dunkle Träumereien"] = {
394963,
},
["Eiszapfenexplosion"] = {
394977,
},
["Wuchtige Stalaktiten"] = {
394982,
394987,
394989,
},
["Leichtgewichtige Klinge"] = {
394983,
},
["Piercing Whispers [DNT]"] = {
394990,
},
["Observing Whispers [DNT]"] = {
394991,
},
["Maddening Whispers [DNT]"] = {
394992,
},
["Berührung des Eises"] = {
394994,
},
["QA Combat Test Trinket 2 (On Use Effect)"] = {
394995,
},
["[DNT] Update Player Phase/Auras After 14 Sec"] = {
395000,
},
["[DNT] Transport: Create Area Trigger"] = {
395002,
},
["Meisterhafter Abschluss"] = {
395003,
},
["Explodierende Energie"] = {
395006,
},
["[DNT] Bud Check"] = {
395011,
},
["Schwert des Vorpostens"] = {
395014,
},
["Lavaverteilung"] = {
395016,
395017,
},
["Pieken"] = {
395021,
417930,
},
["Sturminfusion"] = {
395029,
1258889,
},
["[DNT] Flying Aggro Trigger"] = {
395030,
},
["[DNT] Flyer Enters Combat - Land Near Target"] = {
395031,
452248,
},
["[DNT] Scene 02 - Conversation"] = {
395033,
},
["[DNT] Ready Dragon"] = {
395034,
},
["[DNT] Not Ready"] = {
395036,
},
["[DNT] Force to Summon Dragon"] = {
395038,
},
["Verschlungene Seele"] = {
395045,
},
["Eiszapfengebräu versprühen"] = {
395050,
},
["Keep Icicle Brew Handy [DND]"] = {
395051,
},
["Channel: Earth to Target (Stunned) (Between Hands) [DNT]"] = {
395053,
},
["Geschmolzenes Feuer"] = {
395054,
395243,
},
["[DNT] Conversation Aura"] = {
395055,
1303305,
},
["Obsidianblind"] = {
395058,
},
["Erdverbindung"] = {
395061,
},
["[DNT] Granyth Energy Drain"] = {
395070,
},
["conversation test [DNT]"] = {
395071,
},
["Ewig"] = {
395074,
401218,
404159,
404163,
404377,
404390,
404398,
404399,
404401,
404412,
404414,
404416,
404567,
405653,
407257,
408021,
410510,
410815,
412028,
412335,
412336,
413624,
413659,
415478,
416276,
416277,
416960,
421685,
427924,
},
["[DNT] Tuskarr Holding Lantern"] = {
395075,
},
["Schildstacheln"] = {
395076,
395077,
},
["Geschmolzenes Gewölle"] = {
395079,
395080,
395082,
395084,
395086,
395094,
},
["[DNT]Corrupt Soul"] = {
395083,
},
["[DNT] Khadgar Ready State"] = {
395089,
},
["Welpling"] = {
395095,
},
["Lodernde Krallen"] = {
395097,
},
["Auf Verlorenen Arvillo warten"] = {
395098,
},
["Sohlensturm"] = {
395103,
395104,
395105,
395106,
395107,
},
["Sola Mors"] = {
395108,
},
["Grimmiges Knirschen"] = {
395109,
},
["Aufbrechender Himmel"] = {
395110,
},
["Bewachen"] = {
395111,
},
["Lavaschnabel"] = {
395112,
395113,
},
["Can Have Fallingwater Blessing Outside Misty Vale [DNT]"] = {
395120,
},
["Grollendes Beben"] = {
395121,
395125,
420149,
428140,
428143,
},
["Dampfexplosion"] = {
395122,
395123,
395159,
419823,
},
["DNT - Iskaara Tuskarr - Rank 03 Unlock Quest"] = {
395138,
},
["DNT - Iskaara Tuskarr - Rank 04 Unlock Quest"] = {
395139,
397062,
},
["DNT - Iskaara Tuskarr - Rank 06 Unlock Quest"] = {
395140,
},
["DNT - Iskaara Tuskarr - Rank 07 Unlock Quest"] = {
395141,
},
["DNT - Iskaara Tuskarr - Rank 09 Unlock Quest"] = {
395142,
},
["DNT - Iskaara Tuskarr - Rank 10 Unlock Quest"] = {
395143,
},
["DNT - Iskaara Tuskarr - Rank 11 Unlock Quest"] = {
395144,
397064,
},
["DNT - Iskaara Tuskarr - Rank 12 Unlock Quest"] = {
395145,
},
["DNT - Iskaara Tuskarr - Rank 13 Unlock Quest"] = {
395146,
},
["DNT - Iskaara Tuskarr - Rank 16 Unlock Quest"] = {
395147,
},
["Ruf des Windes"] = {
395148,
},
["Schwarzmacht"] = {
395152,
395296,
404269,
411349,
412707,
413654,
423803,
426404,
},
["Makelloser Flunkschatzbeutel"] = {
395155,
},
["Schwerer Flunkschatzbeutel"] = {
395156,
},
["Unerwarteter Hieb!"] = {
395161,
},
["Protobeben"] = {
395163,
395164,
395165,
395166,
},
["Cancel Pulling Weeds [DNT]"] = {
395170,
},
["Wearing Several Hot Springs Lei [DNT]"] = {
395171,
},
["Brennendes Zwicken"] = {
395173,
395177,
},
["Display Campaign (DNT)"] = {
395176,
},
["Quietscht!"] = {
395179,
},
["Ruhmstufe bei der Drachenschuppenexpedition"] = {
395181,
},
["Waghalsigkeit"] = {
395183,
396749,
},
["Herbalism Tool Equipped (DNT)"] = {
395185,
},
["Gewitterausbruch"] = {
395203,
395204,
395206,
},
["Ruhmstufe beim Valdrakkenabkommen"] = {
395209,
},
["Tollkühne Blutung"] = {
395212,
},
["[DNT] Trapped Warden Cosmetic"] = {
395218,
},
["In Upper Seat of the Aspects [DNT]"] = {
395219,
},
["Verkäufer erschaffen"] = {
395223,
},
["[DNT] Kill Credit: Watched SotA IGC"] = {
395229,
},
["Tuskarr Weapon Ready [DNT]"] = {
395230,
},
["[DNT] Colossal Causality - Death Cosmetic"] = {
395232,
},
["[DNT] Bloodelf hurt"] = {
395233,
1257109,
},
["Alle Handwerksfertigkeiten auf 100 setzen"] = {
395235,
450951,
1260024,
},
["Enkines Fieber"] = {
395240,
},
["Tiefgrüner Blitz"] = {
395244,
395245,
},
["Check Threat List for Wranglers [DNT]"] = {
395251,
},
["Brodelndes Sturmgewitter"] = {
395254,
395259,
395262,
},
["Donnernde Kugeln"] = {
395256,
},
["Donnernde Kugel"] = {
395260,
426748,
426757,
436742,
436789,
436794,
},
["Macht der Luft"] = {
395264,
},
["Schillerndes Erz"] = {
395269,
},
["Sturmintensität"] = {
395272,
395341,
},
["Stromwelle"] = {
395273,
395278,
},
["Traumblüte"] = {
395275,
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
434141,
},
["Turn in Convo [DNT]"] = {
395276,
},
["Teleport: Valdrakken"] = {
395277,
},
["[DNT] Player Storm Buff"] = {
395280,
},
["Kurioser Balg"] = {
395282,
},
["Elektrisierte Explosion"] = {
395285,
},
["Portal: Valdrakken"] = {
395286,
395289,
},
["Portaleffekt: Valdrakken"] = {
395287,
},
["Umhang des inneren Feuers"] = {
395290,
},
["Unförmiger Umhang des Lebens"] = {
395293,
},
["Explorers Wagon Light Load [DNT]"] = {
395294,
},
["Azurkatastrophe"] = {
395300,
395302,
395304,
395309,
395310,
395312,
395314,
395334,
395337,
395338,
395339,
},
["Fishing [DNT]"] = {
395305,
397439,
},
["[DNT] Water Channel"] = {
395307,
},
["Area Trigger: Turn In (Circle + Arrow) [DNT]"] = {
395308,
451468,
466549,
1256034,
1259642,
},
["Arkane Emanation"] = {
395319,
395343,
395348,
395597,
395740,
395741,
},
["[DNT] RP Bed Jump"] = {
395320,
},
["Skinning Tool Equipped (DNT)"] = {
395335,
},
["Remove Visible Aura [DNT]"] = {
395344,
},
["Sprengfallen"] = {
395346,
395347,
395359,
395361,
},
["Fragmentiertes Wesen"] = {
395351,
395352,
395353,
},
["[DNT] Cancel Player Stormbuff"] = {
395356,
},
["Channel: Show-Off (Multiple Elements) [DNT]"] = {
395357,
},
["Ruhmstufe bei den Zentauren der Maruuk"] = {
395358,
},
["Tuskarr befreit"] = {
395360,
},
["Gesalzene Wunden"] = {
395362,
395364,
},
["[DNT] Drop Toy"] = {
395365,
},
["Elektrisches Feld"] = {
395366,
395367,
},
["Wiederholungsverteidiger"] = {
395368,
395370,
},
["Fishing Tool Equipped (DNT)"] = {
395369,
},
["Boss Emote to Wranglers [DNT]"] = {
395371,
},
["Beschützt Finn"] = {
395373,
},
["Wirbelnder Windstoß"] = {
395377,
395379,
395380,
395381,
395382,
395383,
},
["Urstampede"] = {
395378,
397085,
397086,
397087,
},
["Wirbelnde Verdammnis"] = {
395385,
395386,
395387,
},
["Schlüsselsteinaffix hinzufügen: Donnernd"] = {
395388,
},
["Blacksmithing Tool Equipped (DNT)"] = {
395392,
},
["Leatherworking Tool Equipped (DNT)"] = {
395393,
},
["Alchemy Tool Equipped (DNT)"] = {
395394,
},
["Cooking Tool Equipped (DNT)"] = {
395395,
},
["Tailoring Tool Equipped (DNT)"] = {
395396,
},
["Engineering Tool Equipped (DNT)"] = {
395397,
},
["Enchanting Tool Equipped (DNT)"] = {
395398,
},
["Jewelcrafting Tool Equipped (DNT)"] = {
395399,
},
["Inscription Tool Equipped (DNT)"] = {
395400,
},
["Vorzauber für Atem"] = {
395403,
},
["[DNT] Destroyer Death Ping"] = {
395405,
},
["Iridikron gefangen"] = {
395409,
},
["[DNT] Destroyer Spawn Ping"] = {
395410,
},
["Vyranoth gefangen"] = {
395411,
},
["Jadefeuerbrand"] = {
395413,
395414,
},
["Kontaktmedizin"] = {
395416,
395428,
},
["Verbesserter Adrenalinrausch"] = {
395422,
395424,
},
["Schwerer Mammutdiebstahl"] = {
395425,
405751,
405752,
405759,
},
["[DNT] Cancel Trouble with Taivan Auras"] = {
395430,
},
["Sturmgewitter formen"] = {
395433,
395435,
},
["Kanonenfischstiefel"] = {
395436,
},
["Kanonenfischstiefelexplosion"] = {
395438,
},
["Schmierige Frösche"] = {
395440,
395444,
395445,
},
["[DNT] Gunfish Boots - Override Button"] = {
395441,
},
["[DNT] Obtain Primal Bear Cub"] = {
395443,
},
["Seelenzeichen"] = {
395446,
},
["Vortextosen"] = {
395448,
395450,
395453,
395454,
},
["Abfänger"] = {
395452,
1300582,
},
["DNT - Dragonscale Expedition - Rank 06 Unlock Quest"] = {
395455,
},
["DNT - Dragonscale Expedition - Rank 08 Unlock Quest"] = {
395456,
},
["Quest Highlight Control [DNT]"] = {
395462,
},
["Aufwindstoß"] = {
395464,
395480,
395486,
},
["Inscription Gear Equipped (DNT)"] = {
395467,
},
["Jewelcrafting Gear Equipped (DNT)"] = {
395468,
},
["Enchanting Gear Equipped (DNT)"] = {
395469,
},
["Engineering Gear Equipped (DNT)"] = {
395470,
},
["Tailoring Gear Equipped (DNT)"] = {
395471,
},
["Cooking Gear Equipped (DNT)"] = {
395472,
},
["Alchemy Gear Equipped (DNT)"] = {
395473,
},
["Leatherworking Gear Equipped (DNT)"] = {
395474,
},
["Blacksmithing Gear Equipped (DNT)"] = {
395475,
},
["Fishing Gear Equipped (DNT)"] = {
395476,
},
["Skinning Gear Equipped (DNT)"] = {
395477,
},
["Herbalism Gear Equipped (DNT)"] = {
395478,
},
["Unerbittliche Winde"] = {
395489,
395491,
395759,
},
["Verächtliches Tempo"] = {
395492,
395495,
395498,
},
["Wilde Blitze"] = {
395493,
395497,
395503,
395508,
474015,
474016,
474017,
474018,
474019,
1214327,
},
["Zerstückler"] = {
395499,
},
["[DNT] Back to the Seat of the Aspects"] = {
395502,
},
["Donnerndes Chaos"] = {
395504,
395509,
395511,
395513,
395514,
},
["Träge Entzückung"] = {
395505,
395516,
395517,
395518,
395532,
395535,
},
["Zeitblitz"] = {
395506,
395507,
410819,
},
["Ensemble: Plattenrüstung des kosmischen Aspiranten"] = {
395515,
},
["Ensemble: Kettenrüstung des kosmischen Aspiranten"] = {
395520,
},
["Ensemble: Lederrüstung des kosmischen Aspiranten"] = {
395522,
},
["Ensemble: Stoffrüstung des kosmischen Aspiranten"] = {
395523,
},
["Ensemble: Kriegerrüstung des kosmischen Gladiators"] = {
395524,
},
["Ensemble: Hexenmeisterrüstung des kosmischen Gladiators"] = {
395525,
},
["Ensemble: Schamanenrüstung des kosmischen Gladiators"] = {
395526,
},
["Ensemble: Schurkenrüstung des kosmischen Gladiators"] = {
395527,
},
["Ensemble: Priesterrüstung des kosmischen Gladiators"] = {
395528,
},
["Ensemble: Paladinrüstung des kosmischen Gladiators"] = {
395529,
},
["Ensemble: Mönchsrüstung des kosmischen Gladiators"] = {
395530,
},
["Ensemble: Magierrüstung des kosmischen Gladiators"] = {
395533,
},
["Ensemble: Jägerrüstung des kosmischen Gladiators"] = {
395534,
},
["Ensemble: Druidenrüstung des kosmischen Gladiators"] = {
395536,
},
["Ensemble: Dämonenjägerrüstung des kosmischen Gladiators"] = {
395537,
},
["Ensemble: Todesritterrüstung des kosmischen Gladiators"] = {
395538,
},
["Ensemble: Plattenrüstung des entfesselten Aspiranten"] = {
395539,
},
["Sturmfresserin"] = {
395548,
395818,
395884,
395885,
395887,
395889,
},
["Lebendiges Inferno"] = {
395551,
395553,
395554,
395556,
},
["[DNT] Cosmetic Spawn State"] = {
395566,
},
["Ensemble: Kettenrüstung des entfesselten Aspiranten"] = {
395575,
},
["Ensemble: Lederrüstung des entfesselten Aspiranten"] = {
395576,
},
["Ensemble: Stoffrüstung des entfesselten Aspiranten"] = {
395577,
},
["Ensemble: Plattenrüstung des entfesselten Gladiators"] = {
395579,
},
["Ensemble: Kettenrüstung des entfesselten Gladiators"] = {
395580,
},
["Ensemble: Lederrüstung des entfesselten Gladiators"] = {
395581,
},
["[DNT] Generic - 10s Fear"] = {
395582,
},
["Ensemble: Stoffrüstung des entfesselten Gladiators"] = {
395583,
},
["Ruhmstufe bei den Tuskarr von Iskaara"] = {
395584,
},
["Ensemble: Plattenrüstung des sündigen Aspiranten"] = {
395585,
},
["Ensemble: Kettenrüstung des sündigen Aspiranten"] = {
395587,
},
["Ensemble: Lederrüstung des sündigen Aspiranten"] = {
395588,
},
["Ensemble: Stoffrüstung des sündigen Aspiranten"] = {
395589,
},
["Ensemble: Plattenrüstung des sündigen Gladiators"] = {
395590,
},
["Ensemble: Kettenrüstung des sündigen Gladiators"] = {
395591,
},
["Ensemble: Lederrüstung des sündigen Gladiators"] = {
395592,
},
["Ensemble: Stoffrüstung des sündigen Gladiators"] = {
395593,
},
["Arsenal: Waffen des kosmischen Gladiators"] = {
395595,
},
["[DNT]Hunting Party - Zone 1 - Aura - Timer"] = {
395596,
},
["Vorbereitete Zeit"] = {
395601,
395602,
395603,
},
["[DNT] Rocdrop Ping"] = {
395604,
},
["Mopperkreischen"] = {
395606,
},
["Arcane Energy [DNT]"] = {
395607,
},
["Flammengeschützt"] = {
395610,
},
["Arsenal: Waffen des kosmischen Aspiranten"] = {
395614,
},
["Arsenal: Waffen des entfesselten Gladiators"] = {
395615,
},
["Arsenal: Waffen des entfesselten Aspiranten"] = {
395616,
},
["Arsenal: Waffen des sündigen Aspiranten"] = {
395617,
},
["Arsenal: Revendrethwaffen des sündigen Gladiators"] = {
395618,
},
["Arsenal: Maldraxxuswaffen des sündigen Gladiators"] = {
395619,
},
["Arsenal: Bastionswaffen des sündigen Gladiators"] = {
395620,
},
["Arsenal: Ardenwaldwaffen des sündigen Gladiators"] = {
395621,
},
["Blaufederverbündeter"] = {
395622,
395623,
},
["Schnecke vergrößern"] = {
395626,
395632,
},
["[DNT] Send Event: Personal Clones"] = {
395631,
},
["[DNT] Card - Self (YGR)"] = {
395633,
},
["Horrific Conjuration [DNT]"] = {
395634,
},
["Scene [dnt]"] = {
395635,
},
["[DNT]Hunting Party - Zone 2 - Aura - Timer"] = {
395636,
},
["[DNT]Hunting Party - Zone 3 - Aura - Timer"] = {
395637,
},
["[DNT]Hunting Party - Zone 4 - Aura - Timer"] = {
395638,
},
["Schreckliche Beschwörung"] = {
395639,
395640,
395641,
395642,
395643,
395645,
395649,
},
["Frostgestählt"] = {
395646,
},
["Feurige Woge"] = {
395647,
},
["Durchnässter Ausbruch"] = {
395648,
},
["Ball fallen lassen"] = {
395657,
},
["Shatter Illustrious Insight (DNT)"] = {
395662,
},
["Combine Lesser Illustrious Insight (DNT)"] = {
395663,
},
["[DNT] Spawn State"] = {
395664,
},
["[DNT] Active State"] = {
395672,
430425,
},
["Dummy Aura Spawn [DNT]"] = {
395673,
398822,
399936,
},
["Bereit für die Schlacht"] = {
395675,
},
["Testing [DNT]"] = {
395682,
400609,
},
["Irdenen Kern beleben"] = {
395683,
395684,
},
["Derbes Gebrüll"] = {
395685,
},
["Brute Energize Aura [DNT]"] = {
395689,
},
["Erfüllter Blitz"] = {
395691,
408387,
},
["Wilde Brutalität"] = {
395692,
395697,
395699,
395704,
395708,
395709,
395710,
395711,
395712,
395713,
395714,
395747,
396017,
396244,
396245,
},
["Brute Energize Aura Viz [DNT]"] = {
395693,
},
["Erschrockenes Zubeißen"] = {
395695,
},
["Zermahlen der Dracheninseln"] = {
395696,
},
["Schimmernder Schuppenbalg"] = {
395700,
},
["Verschiedene Arkanokristalle"] = {
395705,
},
["Dichter Balg"] = {
395706,
},
["Uraszendenz"] = {
395707,
395783,
},
["Münze einwerfen"] = {
395716,
},
["Schattenlande ausgewählt"] = {
395719,
397733,
},
["Spielzeug platzieren 01 T1"] = {
395720,
},
["Spielzeug - bei Erscheinung"] = {
395723,
},
["Bogenlichtkanone"] = {
395724,
395729,
397885,
},
["Preis erhalten - Spielzeug 01"] = {
395726,
},
["Teleport: Alteractal"] = {
395727,
},
["Anim Replacement Set"] = {
395731,
395732,
395733,
395748,
},
["Explorer Cat Hat [DNT]"] = {
395738,
},
["Abwendung der Endgültigkeit"] = {
395739,
},
["Black Dragon's Challenge Dummy"] = {
395752,
},
["Magmablitzsalve"] = {
395756,
},
["Schattenbeschuss"] = {
395761,
},
["Geschmolzenes Umschmieden"] = {
395763,
395764,
395765,
},
["Bogenlichtausrüstung"] = {
395770,
},
["Runenkern sondieren"] = {
395772,
},
["Fisch in Eisloch fallen lassen"] = {
395782,
},
["In Fishing Hole: Over Water [DNT]"] = {
395785,
},
["Rubinlebensbecken"] = {
395786,
},
["[DNT]RP Player Range Check Area Trigger"] = {
395788,
},
["Schlauchartiges Wellenreiterbrett"] = {
395789,
},
["Teleport: Burg Frostwolf"] = {
395790,
},
["Knorriges Wellenreiterbrett"] = {
395791,
},
["Thralls Ruhestein"] = {
395792,
398099,
},
["Beraubt!"] = {
395794,
395858,
},
["Channel: Hold Surfboard Overhead (Kid) [DNT]"] = {
395801,
},
["Spielerwahl beginnen"] = {
395806,
419532,
},
["Bewährte Kapuze des Inspektors"] = {
395807,
},
["Channel: Hold Surfboard On Side [DNT]"] = {
395808,
},
["Bewährte Kordel des Inspektors"] = {
395809,
},
["Bewährte Handschuhe des Inspektors"] = {
395813,
},
["Bewährte Hosen des Inspektors"] = {
395814,
},
["Bewährte Schulterstücke des Inspektors"] = {
395815,
},
["Magmatischer Kern"] = {
395816,
},
["Frostbarriere"] = {
395817,
395820,
396005,
},
["Unsterbliche Wut"] = {
395819,
},
["Segen des Frostes"] = {
395821,
395898,
},
["[DNT] Show Menu"] = {
395822,
},
["[DNT] Contribution Made (10)"] = {
395823,
},
["Gezackte Schnitte"] = {
395824,
395832,
},
["Bei Interaktion mit Spielzeug (Limit)"] = {
395825,
},
["Freischalten"] = {
395826,
1251085,
1251086,
1251087,
1251088,
},
["Trennendes Aufspießen"] = {
395827,
},
["Ohn'ahras Kuss"] = {
395830,
},
["Reißender Blitzschlag"] = {
395833,
},
["Gekräftigte Kappe des Wegbereiters"] = {
395839,
},
["Channel: Surfboard On Back [DNT]"] = {
395840,
},
["Wilde Waffenschwünge"] = {
395841,
395842,
1315567,
1315568,
},
["Gekräftigter Kettengürtel des Wegbereiters"] = {
395844,
},
["Gekräftigter Handschutz des Wegbereiters"] = {
395845,
},
["Gekräftigte Beinschützer des Wegbereiters"] = {
395847,
},
["Gekräftigte Stacheln des Wegbereiters"] = {
395851,
},
["Steinsturz"] = {
395854,
395856,
395857,
423912,
423915,
423916,
},
["Schleimiges Peitschen"] = {
395855,
},
["Unheimlicher Schrei"] = {
395859,
},
["Erprobter Gürtel des Pioniers"] = {
395863,
},
["Erprobte Gugel des Pioniers"] = {
395864,
},
["Erprobte Handschuhe des Pioniers"] = {
395865,
},
["Erprobte Gamaschen des Pioniers"] = {
395867,
},
["Erprobte Schulterpolster des Pioniers"] = {
395868,
},
["Schlummermonolog"] = {
395872,
},
["Wakeboarding Rope [DNT]"] = {
395876,
},
["[DNT] Spirit of Thunder Ridge Wisp Visual"] = {
395877,
},
["Expertenstulpen des Forschers"] = {
395879,
},
["Expertenschiftung des Forschers"] = {
395880,
},
["Expertenbeinschützer des Forschers"] = {
395881,
},
["Expertenhelm des Forschers"] = {
395883,
},
["Plattenbrustschutz des Forschers"] = {
395886,
},
["Surf Exit [DNT]"] = {
395890,
},
["[DNT] Hornswog Chorus Event Timer - Sound Only"] = {
395891,
},
["Ausbrechender Felsboden"] = {
395893,
395894,
395895,
395896,
398067,
},
["Eisiges Stampfen"] = {
395899,
},
["Fester Stand"] = {
395900,
},
["[DNT] Restrict Player Targeting"] = {
395901,
},
["Eiskalter Schritt"] = {
395902,
395903,
},
["Frostschlitzer"] = {
395924,
},
["Bosheit des Sturms"] = {
395929,
395930,
},
["Erwachende Luft"] = {
395932,
},
["Auto-Grant Talent [DNT]"] = {
395933,
395945,
},
["Nekrotisches Totem beschwören"] = {
395934,
395935,
},
["Erwachender Frost"] = {
395940,
},
["Fegendes Zerfleischen"] = {
395942,
},
["Versengendes Sekret"] = {
395943,
},
["Überwältigende Aura"] = {
395944,
},
["Schwärende Explosion"] = {
395947,
395949,
395950,
},
["Sengender Schleim"] = {
395948,
},
["Nacktschneckenschlacke"] = {
395951,
},
["Manaweben"] = {
395954,
395955,
395956,
395957,
},
["[DNT] Tuskarr Kid Wear Sunglasses"] = {
395958,
},
["Erwachende Erde"] = {
395960,
},
["[DNT] Cancel All Private Conversations"] = {
395966,
},
["Stahlschredder"] = {
395967,
},
["Brüchiges Eis"] = {
395969,
395970,
},
["Segen des Chronomanten"] = {
395971,
},
["Zeitrausch"] = {
395972,
},
["Edge Highlight (Yellow) + Transparency [DNT]"] = {
395973,
},
["Schneeblendbrille tragen"] = {
395978,
},
["[DNT] Kill Credit - Harleen Cued"] = {
395979,
},
["Überhitzte Waffen"] = {
395982,
},
["Läuternde Waffen der Schuppe"] = {
395983,
},
["Kulinarisches Karacho"] = {
395985,
},
["James's Area Trigger Test"] = {
395986,
},
["Waffen der sengenden Flamme"] = {
395989,
},
["Sintflutartiger Schlag"] = {
395991,
},
["[DNT] Restricted Player Targeting"] = {
395995,
},
["Toxisches Blut"] = {
395997,
},
["Gebietender Gesang"] = {
396001,
396003,
},
["Heimtückisches Picken"] = {
396007,
456147,
},
["Tränen des Schmerzes"] = {
396008,
396009,
396010,
},
["Abfallender Wind"] = {
396012,
396014,
396015,
},
["Aufsteigender Wind"] = {
396016,
},
["Goldene Barriere"] = {
396020,
396021,
396029,
},
["Geschmolzene Stacheln"] = {
396022,
},
["Einäscherndes Brüllen"] = {
396023,
},
["Geschmolzener Stachel"] = {
396024,
396025,
396026,
396028,
},
["Geschmolzene Risse"] = {
396030,
},
["Geschmolzener Riss"] = {
396031,
},
["Großer Flammenriss"] = {
396033,
396094,
396099,
},
["Beruhigende Aura"] = {
396034,
},
["Sturmwirbel"] = {
396036,
},
["Wogende Explosion"] = {
396037,
396038,
},
["Flammenschuppenhauptmann"] = {
396039,
},
["Unerschütterliche Verteidigung"] = {
396041,
1227345,
1240833,
},
["Unzertrennliche Geschwister"] = {
396043,
},
["Hagelschlag"] = {
396044,
1307297,
},
["Verzerrtes Herz"] = {
396046,
},
["[DNT] Untargetable VFX"] = {
396048,
},
["[DNT] Play Movie - Dragonflight IKE"] = {
396049,
1240582,
},
["Schildkrötenköder"] = {
396053,
396095,
},
["Erwachendes Feuer"] = {
396055,
},
["Siegesflagge des Verwüsters"] = {
396058,
},
["Totem der Wasserfokussierung"] = {
396059,
},
["Totem der Wasserfokussierung - Deaktivieren"] = {
396060,
},
["Totem der allgemeinen Fokussierung - Deaktiviert"] = {
396064,
},
["Machterfülltes Totem"] = {
396066,
},
["Irdene Stacheln"] = {
396069,
},
["Katzenschläfchen"] = {
396073,
},
["Explosiver Einschlag"] = {
396078,
},
["[DNT] Abandon Quest - Cancel Conversation"] = {
396080,
},
["Elementarödem"] = {
396084,
},
["Kaja'Cola-Trägereinheit"] = {
396086,
396427,
466391,
471916,
471919,
471954,
},
["Wilder Satz"] = {
396089,
396091,
396093,
1267650,
1267754,
1267894,
1269914,
1269915,
},
["[DNT] Conversation - Avethyra"] = {
396090,
},
["Kaja'Colaverteiler"] = {
396096,
},
["Kaja'Cola-Verteiler"] = {
396097,
},
["Kaja'Cola: Sprinten"] = {
396100,
},
["Kaja'Cola: Schaden"] = {
396103,
},
["Kaja'Cola: Verteidigung"] = {
396104,
},
["Hungernde Flammen"] = {
396107,
},
["Update Phase Shift and Zone Auras (Demon Creator)"] = {
396110,
},
["Stinkender Regen"] = {
396115,
396116,
396117,
},
["Scheuen Vorquin gesichtet"] = {
396118,
},
["S.I.C.H.E.R.U.N.G.S.-Duplikator 76C"] = {
396119,
401312,
},
["[DNT] Generic Sound Squisher - RTC Audio Annihilator"] = {
396120,
},
["Teleport: Grim Batol"] = {
396121,
},
["[DNT] Cancel RTC Sound Squisher Aura"] = {
396122,
},
["Teleport: Angriff der Nokhud"] = {
396123,
},
["Teleport: Azurblaues Gewölbe"] = {
396125,
},
["Teleport: Akademie von Algeth'ar"] = {
396126,
},
["Teleport: Uldaman: Vermächtnis von Tyr"] = {
396127,
},
["Teleport: Neltharus"] = {
396128,
},
["Teleport: Brackenfellhöhle"] = {
396129,
},
["Teleport: Hallen der Infusion"] = {
396130,
},
["Teleport: Tempel der Jadeschlange"] = {
396132,
},
["Selbstwärmende Rationen"] = {
396133,
396404,
},
["Summon Predator (DND)"] = {
396134,
},
["Bananenabwehrgerät"] = {
396135,
},
["Gefährliche Gedanken"] = {
396136,
396137,
396138,
396139,
},
["Künstlerische Inspiration"] = {
396140,
},
["Meisterwerk abschließen"] = {
396141,
},
["Gefühl der Überlegenheit"] = {
396149,
396150,
396151,
396153,
396154,
},
["Gefühl der Unterlegenheit"] = {
396152,
},
["Urgeschärfte Waffe"] = {
396155,
396156,
396157,
},
["[DNT] Clear Beaver Dam"] = {
396160,
},
["Khaz'gorit"] = {
396162,
},
["Dragon Isles Blacksmithing Knowledge (DNT)"] = {
396163,
},
["Spirit Totem Cosmetic Effect [DNT]"] = {
396165,
},
["Elementargeladener Stein"] = {
396169,
},
["Sonne tanken"] = {
396170,
},
["Aufgeladene Pollen"] = {
396171,
},
["Gut gefälscht ist halb gewonnen"] = {
396172,
396210,
},
["Gesättigter Knochen"] = {
396173,
},
["Sande der temporalen Perfektion"] = {
396176,
},
["Totmannschalter"] = {
396181,
466313,
466520,
},
["Rubinfestlich vollgestopft"] = {
396184,
},
["Verstärkungsrufer"] = {
396186,
462074,
1256942,
},
["Temporaltasche"] = {
396190,
},
["Temporalverschiebung"] = {
396194,
},
["Ingenieurskunstaufwertung"] = {
396199,
},
["[DNT] Ruby Food Check"] = {
396202,
},
["Toxisches Aufputschmittel"] = {
396208,
396218,
},
["Interessanter Goldhaufen"] = {
396213,
396214,
396215,
},
["Jagdsturm"] = {
396219,
},
["[DNT] Beaver Stuck Tracker"] = {
396221,
},
["Entgleiten"] = {
396224,
},
["Anwesenheitskontrolle"] = {
396225,
},
["[DNT] Beaver Stuck Tracker - Set Five Stacks"] = {
396227,
},
["[DNT] Beaver Stuck Tracker - Remove One Stack"] = {
396229,
},
["Yennus Drachen"] = {
396236,
},
["Slip Away Land (DNT)"] = {
396237,
},
["Urzeitliche Abstimmung"] = {
396241,
396242,
396243,
},
["Erde"] = {
396246,
396247,
396248,
405656,
405657,
},
["Forscherbanner"] = {
396255,
396256,
396257,
408319,
409870,
},
["Detonierendes Steinschmettern"] = {
396264,
},
["Steinschmetterdetonation"] = {
396265,
},
["Tödliches Leid"] = {
396266,
},
["Tödliches Steinschmettern"] = {
396267,
396268,
396269,
396271,
},
["DNT - Iskaara Tuskarr - Rank 17 Unlock Quest"] = {
396270,
},
["DNT - Iskaara Tuskarr - Rank 18 Unlock Quest"] = {
396272,
},
["DNT - Iskaara Tuskarr - Rank 19 Unlock Quest"] = {
396273,
},
["DNT - Iskaara Tuskarr - Rank 21 Unlock Quest"] = {
396274,
},
["DNT - Iskaara Tuskarr - Rank 23 Unlock Quest"] = {
396276,
},
["[DNT] Cancel Ruby Aura"] = {
396277,
},
["DNT - Iskaara Tuskarr - Rank 24 Unlock Quest"] = {
396279,
},
["Fish Out of Water (DNT)"] = {
396280,
},
["DNT - Iskaara Tuskarr - Rank 25 Unlock Quest"] = {
396281,
},
["DNT - Iskaara Tuskarr - Rank 27 Unlock Quest"] = {
396283,
},
["DNT - Iskaara Tuskarr - Rank 28 Unlock Quest"] = {
396285,
},
["DNT - Iskaara Tuskarr - Rank 29 Unlock Quest"] = {
396293,
},
["DNT - Iskaara Tuskarr - Rank 30 Unlock Quest"] = {
396294,
},
["Maintain Aura: Squire Torrick [DNT]"] = {
396295,
},
["Geheime Nachricht"] = {
396296,
},
["Dragons Reunited Fade (DNT)"] = {
396297,
},
["Need Sparks of Life [DNT]"] = {
396298,
},
["Schießpulverbombe"] = {
396307,
396308,
},
["Ensemble der Löwenwache"] = {
396309,
},
["[DNT] Trigger Conversation + Ping Summon"] = {
396312,
1256082,
},
["Verfall verbreiten"] = {
396314,
},
["Stürmende Barriere"] = {
396315,
},
["Bolasalve"] = {
396316,
},
["[DNT] Under Lion's Pride"] = {
396321,
},
["[DNT] Teleport to Outside Titan Facility"] = {
396324,
},
["Frostbestattung"] = {
396326,
396327,
396329,
396331,
396335,
396374,
},
["Bebender Impuls"] = {
396328,
},
["Periodic Test [DNT]"] = {
396334,
},
["Taschenfabrik"] = {
396336,
396337,
1214986,
1214993,
1216210,
1216258,
1216259,
1216351,
1216352,
1216547,
1216548,
1216549,
1216550,
},
["Wachschuss"] = {
396341,
},
["Tödliches Zubeißen"] = {
396353,
},
["[DNT] Has Turtle Bait"] = {
396354,
},
["Azurbann"] = {
396356,
396373,
},
["Lässiger als Ihr"] = {
396358,
},
["Blendendes Schlitzen"] = {
396360,
},
["Samenbombe"] = {
396362,
},
["Mal des Windes"] = {
396364,
},
["Eisige Qual"] = {
396366,
},
["Toxischer Strahl"] = {
396367,
1306854,
1306855,
1306856,
},
["Kalecgos's Aid (DNT)"] = {
396368,
},
["Mal des Blitzes"] = {
396369,
},
["Eiszeitliche Zerstörung"] = {
396370,
399653,
},
["Gesammelte Samen"] = {
396371,
},
["Herbeigerufene Macht"] = {
396375,
},
["[DNT]Root Creature for Seed Bomb"] = {
396378,
},
["Schlüpfriger Lachs"] = {
396381,
},
["Bakarköder"] = {
396383,
396387,
},
["Gehärtete Kristalle"] = {
396384,
},
["Magmafontäne"] = {
396386,
401342,
401345,
405673,
},
["Eiszeitliches Schmettern"] = {
396388,
},
["Eiszeitlicher Hagel"] = {
396393,
396394,
},
["Rustling Bush (DNT)"] = {
396397,
396433,
396636,
396655,
},
["Eisiger Blizzard"] = {
396399,
396400,
396401,
},
["[DNT] Scene 07 - Conversation"] = {
396405,
396408,
},
["Schlüpfrige Geschwindigkeit"] = {
396407,
},
["Urzeitliche Überladung"] = {
396411,
},
["Dolphins [DNT]"] = {
396413,
},
["Hurrikanstoß"] = {
396415,
397109,
},
["Portal zum Jadewald"] = {
396416,
},
["Highlight (DNT)"] = {
396419,
396420,
396422,
406537,
412016,
445543,
445592,
445595,
},
["Slippery Salmon Despawn Timer (DNT)"] = {
396421,
},
["Urflammen"] = {
396432,
},
["Diener rekrutieren"] = {
396436,
},
["Rutschtechnologie"] = {
396437,
},
["[DNT] Test: Area Trigger Print"] = {
396440,
},
["Riesiger Forscherhut"] = {
396443,
396444,
},
["Ellbogenfreiheitseinschränker"] = {
396446,
},
["Voraxian visits a boat [DNT]"] = {
396448,
},
["Flashy Rocks Aura"] = {
396449,
},
["Schmetterlingslaterne"] = {
396450,
},
["[DNT] Butterfly Lantern"] = {
396453,
396456,
396458,
},
["Kristallisierendes Sprühen"] = {
396454,
},
["Lächerlicher Geschwindigkeitstrank"] = {
396457,
},
["[DNT] Major Storms Cooldown Timer"] = {
396459,
},
["Whelp Sitting on Head [DNT]"] = {
396461,
},
["DNT - Valdrakken Accord - Rank 03 Unlock Quest"] = {
396465,
},
["Aufgetaute verjüngende Quelle"] = {
396466,
396472,
},
["Barrierenbruch"] = {
396469,
},
["DNT - Valdrakken Accord - Rank 05 Unlock Quest"] = {
396470,
},
["Stop Kal Highlight (DNT)"] = {
396471,
},
["Stop Dispel Highlight (DNT)"] = {
396473,
},
["Urzeitlicher Verbandsfetzen"] = {
396481,
},
["Getränk auswählen"] = {
396482,
},
["Blasenkrachen"] = {
396486,
396492,
},
["Herbeigerufenes Feuer"] = {
396487,
},
["DNT - Valdrakken Accord - Rank 06 Unlock Quest"] = {
396490,
},
["Herbeigerufener Frost"] = {
396494,
},
["DNT - Valdrakken Accord - Rank 07 Unlock Quest"] = {
396497,
},
["Highlight Check (DNT)"] = {
396499,
},
["Hutwurf"] = {
396500,
421669,
},
["Steingeborene Rune"] = {
396501,
},
["Herbeigerufene Erde"] = {
396502,
},
["Herbeigerufener Blitz"] = {
396508,
},
["Sauerstoffarme Erfahrung"] = {
396509,
},
["Clear Highlights (DNT)"] = {
396510,
},
["Dragonriding Debug Glyph Test [DNT]"] = {
396516,
},
["Speer werfen!"] = {
396528,
396531,
396838,
396841,
396842,
},
["Elektrische Stolperdrähte"] = {
396529,
396530,
396535,
396541,
396548,
},
["[DNT] Throw Spear!"] = {
396533,
396534,
396843,
},
["Tanzt, tanzt bis zum Tod"] = {
396539,
},
["Kalte Schultern"] = {
396540,
},
["[DNT] Near Raven Hill Mansion"] = {
396542,
},
["Verlorener Münzbeutel"] = {
396543,
},
["Verkohlter Boden"] = {
396544,
},
["Ipko Ghost Transform [DNT]"] = {
396547,
},
["[DNT] Send Event: Play ARTC"] = {
396554,
},
["Kriegsbanner des Zorns"] = {
396555,
396594,
397186,
},
["Donnernder Himmel"] = {
396559,
},
["[DND] Quest Flag"] = {
396561,
},
["[DNT] Molten Boulder"] = {
396564,
},
["Dragons Reunited Cancel Fade (DNT)"] = {
396567,
},
["Seilruck!"] = {
396569,
396570,
396572,
396574,
},
["DNT - Valdrakken Accord - Rank 09 Unlock Quest"] = {
396573,
},
["Arcane Ice [DNT]"] = {
396576,
},
["Horn des Eifers"] = {
396577,
396579,
396584,
396585,
396586,
396587,
},
["[DNT] Crystallized Steelshard Cosmetic Desaturate"] = {
396583,
},
["Kafa schlürfen"] = {
396589,
},
["Teleport: Juwelenscheinküste"] = {
396591,
},
["Träumen mit Wistera"] = {
396593,
},
["Betäubender Frost"] = {
396595,
},
["Echos des Sturms"] = {
396597,
},
["DNT - Valdrakken Accord - Rank 10 Unlock Quest"] = {
396598,
},
["[DNT]Leave Area, play RTC2"] = {
396602,
},
["Kreischendes Geblöke"] = {
396605,
},
["Funkenzapfen"] = {
396606,
396622,
},
["Accountfreischaltung: Garnisonstalente"] = {
396612,
},
["Zersplitternder Biss"] = {
396613,
},
["Steingift"] = {
396614,
1298417,
1298418,
},
["Gewitterreißen"] = {
396617,
},
["Hold Fish (DNT)"] = {
396619,
397009,
},
["Zappelnder Buntbarsch"] = {
396621,
},
["Verwandlung: Schicker Stuhl"] = {
396623,
},
["Sturmriss"] = {
396624,
396649,
396779,
396801,
},
["Toxinspritzer"] = {
396625,
1276988,
},
["[DNT] Apply Override Bag of Helpful Goods"] = {
396626,
},
["Tasche nützlicher Waren durchsuchen"] = {
396627,
456660,
456663,
},
["DNT - Valdrakken Accord - Rank 12 Unlock Quest"] = {
396628,
},
["Fauliges Schnappen"] = {
396629,
1244931,
},
["DNT - Valdrakken Accord - Rank 13 Unlock Quest"] = {
396630,
},
["DNT - Valdrakken Accord - Rank 17 Unlock Quest"] = {
396632,
},
["Oschi beschwören (Eiskrabbe) - Eisfischen"] = {
396633,
},
["Rustling Bush [DNT]"] = {
396634,
396662,
},
["DNT - Valdrakken Accord - Rank 18 Unlock Quest"] = {
396635,
},
["Blutrünstiges Anspringen"] = {
396637,
396639,
411809,
427173,
427175,
427182,
},
["DNT - Valdrakken Accord - Rank 19 Unlock Quest"] = {
396638,
},
["Flunkerchen herbeirufen"] = {
396642,
},
["[DNT] Timeless Sight"] = {
396644,
},
["Wilder Instinkt"] = {
396645,
},
["Smaragdgrüne Schläfrigkeit"] = {
396647,
},
["[DNT]Ice Bomb Area Trigger Spell Visual"] = {
396652,
},
["Scharf gemacht"] = {
396653,
441767,
453441,
1294731,
1294843,
},
["DNT - Valdrakken Accord - Rank 20 Unlock Quest"] = {
396656,
},
["DNT - Valdrakken Accord - Rank 15 Unlock Quest"] = {
396657,
},
["Donnernde Blitze"] = {
396659,
396660,
396661,
},
["DNT - Valdrakken Accord - Rank 21 Unlock Quest"] = {
396663,
},
["DNT - Valdrakken Accord - Rank 23 Unlock Quest"] = {
396664,
},
["Lodernde Explosion"] = {
396665,
401340,
},
["Bei Nässe glitschig"] = {
396666,
396668,
},
["Viele Hearthstone-Karten halten"] = {
396669,
},
["[DNT] Tuskarr Wear Bling Glasses"] = {
396670,
},
["DNT - Valdrakken Accord - Rank 25 Unlock Quest"] = {
396673,
},
["Aufreißendes Schlitzen"] = {
396674,
404907,
},
["Blutende Verwundung"] = {
396675,
},
["[DNT] ] Chargath Teleport"] = {
396677,
},
["Finaler Windstoß"] = {
396681,
396691,
396929,
},
["Verlorener Arvillo"] = {
396683,
},
["Flinker Käfersturm"] = {
396684,
396685,
},
["Magmanova"] = {
396689,
},
["Unklarer Flug"] = {
396690,
},
["DNT - Valdrakken Accord - Rank 27 Unlock Quest"] = {
396692,
},
["Verwandlung: Laternenmast"] = {
396693,
},
["Fire Infusion [DNT]"] = {
396694,
},
["Erdbrechende Hiebe"] = {
396695,
396696,
396697,
},
["Offensive Eiferkapsel"] = {
396700,
},
["DNT - Valdrakken Accord - Rank 28 Unlock Quest"] = {
396701,
},
["DNT - Valdrakken Accord - Rank 29 Unlock Quest"] = {
396702,
},
["Fass anbieten"] = {
396703,
396994,
397736,
397739,
},
["DNT - Valdrakken Accord - Rank 30 Unlock Quest"] = {
396704,
},
["[DNT]Volcano Spawn"] = {
396707,
},
["Gletscherklaue"] = {
396708,
},
["[DNT]Random Arcane Effect Trigger Spell"] = {
396711,
},
["Splitterborke"] = {
396716,
},
["Flag Quest [DNT]"] = {
396726,
466227,
466228,
466229,
466230,
},
["Gewölbelauerer"] = {
396728,
396730,
396732,
},
["Wasserläufer von Iskaara"] = {
396729,
},
["Schatzraum"] = {
396731,
398173,
408073,
1318775,
},
["[DNT] Waterwalkers - Override Button"] = {
396733,
},
["Sturmschleier"] = {
396734,
},
["Aufgeblähte Leiche"] = {
396735,
396745,
396750,
},
["[DNT]Volcanic Eruption"] = {
396736,
},
["Kolossaler Sprung"] = {
396739,
396740,
},
["Doppelkneifer"] = {
396742,
456211,
},
["Taivan Test [DNT]"] = {
396744,
},
["[DNT] Reward Baby Turtle"] = {
396747,
},
["Gletscherreißzähne"] = {
396751,
396759,
},
["Einblicke in einen Traum"] = {
396753,
400736,
},
["Replay Conversation [DNT]"] = {
396754,
},
["Zeitverschoben"] = {
396757,
415303,
},
["Dream Manifest [DNT]"] = {
396763,
},
["Wasserläufer tragen"] = {
396764,
},
["Ikarischer Flug"] = {
396765,
396772,
},
["Wassergleiter tragen"] = {
396766,
},
["Tüftelei entfernen"] = {
396767,
},
["Clear Tracking"] = {
396773,
397589,
397591,
397614,
},
["Seismischer Schild"] = {
396774,
},
["Irdene Brutalität"] = {
396775,
},
["Machtvolles Fläschchen der Erneuerung"] = {
396776,
},
["Entfernungsset des Tüftlers"] = {
396777,
},
["Unterbrechbar, stehendes Schrubben (läuft tatsächlich in einer Schlaufe)"] = {
396778,
},
["Gefrorener Schild"] = {
396780,
},
["Plenartranspositionsantrieb"] = {
396781,
},
["[DNT] Human Taking Notes"] = {
396785,
},
["Eiskalte Verfolgung"] = {
396786,
396797,
396810,
397088,
397089,
397090,
},
["Abschirmender Flammenschutz"] = {
396787,
396803,
},
["Windstoßraureif"] = {
396788,
396789,
396792,
396794,
396795,
},
["Ätzender Stich"] = {
396796,
},
["Arkaner Scheinwerfer"] = {
396799,
},
["[DNT] Chasing the Wind Convo Started"] = {
396800,
},
["Gefrorene Quelle"] = {
396804,
432775,
},
["Ohrenzerreißendes Gebrüll"] = {
396805,
1271755,
},
["Shape Earth"] = {
396806,
},
["Brutales Aufspießen"] = {
396807,
},
["Arkanes Schwebebrett"] = {
396808,
},
["Persönliche Unsichtbarkeit"] = {
396809,
},
["Mystischer Schlag"] = {
396812,
1239773,
},
["Rasante Geschwindigkeit"] = {
396813,
},
["Gefrorene Offensive"] = {
396814,
396820,
1227501,
1227503,
1227518,
},
["Verwandlung: Protowelpe"] = {
396815,
},
["Gefrierender Schleim"] = {
396823,
396828,
396829,
},
["Winterblitz"] = {
396825,
},
["[DNT] Quest Accept: Start Conversation"] = {
396831,
1227203,
},
["[DNT]Open Arcane Tome"] = {
396833,
},
["[DNT] Summon Cecilia"] = {
396839,
396840,
},
["[DNT] Despawn Tomul Clone"] = {
396845,
},
["[DNT] Chasing the Wind backup Convo Started"] = {
396847,
},
["Wissen extrahieren"] = {
396849,
},
["[DNT] Inside Raven Hill Mansion"] = {
396851,
},
["[DNT] Fire Cloud Area Trigger Spell Visual"] = {
396852,
},
["Azureblade Leash Trigger"] = {
396855,
},
["Heiße Gase"] = {
396858,
},
["Seismischer Stachel"] = {
396859,
},
["Sha-verstärkte Klauen"] = {
396860,
396862,
},
["10.0.5 - Stormwind/Orgrimmar - A/H - Trading Post - Monthly - JZB [DND]"] = {
396864,
},
["Himmelblauer Erbsenblütentee"] = {
396867,
},
["Wasserblasenexplosion"] = {
396874,
},
["Clessington Raven Hill Force Reaction (DNT)"] = {
396875,
},
["Dampfspeier"] = {
396879,
},
["[DNT]Water Bubble Reduction"] = {
396880,
},
["Dampfbollwerk"] = {
396881,
396882,
},
["Seismische Zerstörung"] = {
396884,
396888,
},
["Small Fire (Cosmetic) (Medium)"] = {
396885,
},
["Suppress Transforms [DNT]"] = {
396886,
},
["Leichname teleportieren"] = {
396893,
},
["Flame Destabilization"] = {
396894,
},
["Zerschmetternde Waffen der Schuppe"] = {
396896,
},
["Zerbrechliche Waffen"] = {
396897,
},
["Cancel Blocker Aura [DNT]"] = {
396900,
1308845,
},
["Accountfreischaltung: Garnisonstalentverwalter"] = {
396901,
},
["Soup Scene [DNT]"] = {
396902,
},
["Odyns Gunst"] = {
396908,
396909,
},
["Frost Infusion [DNT]"] = {
396913,
},
["Earth Infusion [DNT]"] = {
396914,
},
["Air Infusion [DNT]"] = {
396915,
},
["Water Infusion [DNT]"] = {
396916,
},
["Fracturing Charge"] = {
396922,
},
["Zurückgelassene Jagdausrüstung"] = {
396923,
},
["Verheißungsvolle Winde"] = {
396927,
},
["Bakar rufen!"] = {
396928,
},
["[DNT] Ping Cecilia - Raven Hill"] = {
396933,
},
["[DNT] Bakar Companion"] = {
396935,
},
["War Mode: Get Bloody Token [DNT]"] = {
396945,
},
["Bloody Token [DNT]"] = {
396948,
},
["Enormous Explorer's Hat [DNT]"] = {
396961,
},
["Phiole"] = {
396962,
431969,
},
["[DNT] In Bounds"] = {
396967,
400398,
},
["Abschreckungsschuss"] = {
396969,
396971,
396974,
},
["[DNT] In Bounds Heartbeat"] = {
396970,
396973,
},
["Geteilte Mahlzeit"] = {
396972,
},
["Battle Ready"] = {
396976,
},
["Summon invis bunny [DNT]"] = {
396978,
},
["Skyboxmeister des Ereignisses"] = {
396980,
},
["[DNT] Storm Cloud"] = {
396982,
},
["[DNT]10.0 Dungeon - Centaur - Story - Drop PC Combat"] = {
396985,
},
["Cave Whelp Conversation  Suppression [DNT]"] = {
396988,
},
["Wave Boss Spawn Ping for Event Start Backup [DNT]"] = {
396992,
397000,
},
["DNT - Valdrakken Accord - Rank 26 Unlock Quest"] = {
396996,
},
["Kill Credit: Lithragosa [DNT]"] = {
396998,
},
["Kill Credit: Celormu [DNT]"] = {
396999,
},
["Steinlingbegleiter"] = {
397001,
397002,
},
["Netz werfen!"] = {
397003,
397024,
},
["Despawn Summon [DNT]"] = {
397006,
},
["Lebhafter Barsch"] = {
397012,
},
["[DNT] Disable InGameNav Test"] = {
397015,
},
["White Out [DNT]"] = {
397016,
},
["[DNT] Cutting Winds Trigger Visual"] = {
397018,
},
["Instabiler Eissturm"] = {
397019,
397021,
},
["Empowering Updraft Visual [DNT]"] = {
397020,
},
["Ping Generic (DNT)"] = {
397025,
},
["[DNT] Throw Net!"] = {
397026,
},
["Winddruck"] = {
397027,
},
["Hyäne beschwören"] = {
397030,
397031,
465385,
},
["Hyänenfutter werfen"] = {
397032,
397033,
397042,
},
["DNT - Iskaara Tuskarr - Rank 26 Unlock Quest"] = {
397034,
},
["Ausrichtende Materie"] = {
397035,
397036,
},
["Körperlicher Riss"] = {
397040,
397041,
},
["[DNT] Summon Vanessa"] = {
397044,
397046,
},
["[DND] Alliance Firework"] = {
397047,
},
["[DND] The Storms Fury"] = {
397049,
},
["Crafting Order Vendor Controller"] = {
397053,
},
["[DNT] Freed the Tuskarr"] = {
397054,
},
["Rubinrooibostee"] = {
397055,
},
["Berngerstentee"] = {
397056,
},
["Spawn Ping Backup [DNT]"] = {
397057,
},
["Spell Ping Backup [DNT]"] = {
397058,
},
["Blattgrüntee"] = {
397060,
},
["Schwarzer Kaffee"] = {
397061,
},
["DNT - Iskaara Tuskarr - Rank 05 Unlock Quest"] = {
397063,
},
["Walknochenspeer"] = {
397065,
397066,
},
["Tee der Ahnen"] = {
397069,
},
["Jagdpfeife"] = {
397071,
},
["Complete (DNT)"] = {
397079,
397080,
397081,
397082,
397083,
397084,
397397,
446127,
},
["Durchbohrendes Horn"] = {
397092,
397094,
},
["Tangfang"] = {
397093,
397095,
},
["Zum Kobaltkonvent teleportieren"] = {
397097,
},
["Zur Kobaltbibliothek teleportieren"] = {
397098,
},
["Auf den Jungen Belvo warten"] = {
397101,
},
["Aegis des Verteidigers"] = {
397103,
},
["RP Scene Sundered Flame Intro"] = {
397106,
},
["RP Scene Ransacking the Vault"] = {
397107,
},
["Urzeitliche Verwüstung"] = {
397112,
},
["[DNT] Flugpunkte lehren"] = {
397116,
},
["Trunk der Tarasek"] = {
397120,
},
["Kreischerschwarmgebräu"] = {
397121,
},
["Schmackhafte Frucht"] = {
397122,
},
["Urzeitlicher Blizzard [DNT]"] = {
397124,
397127,
},
["[DNT] Boulder Vehicle Area Trigger Visual"] = {
397126,
},
["[DNT] Boulder Roll"] = {
397136,
},
["Felsbrockendetonation"] = {
397142,
},
["Azureblade Player Check [DNT]"] = {
397148,
397152,
},
["[DNT] Despawn Boulder"] = {
397149,
},
["[DNT] T2 Power Two"] = {
397150,
},
["[DNT] Boulder Distance Check"] = {
397153,
},
["Cosmetic Ice Chunks [DNT]"] = {
397154,
},
["[DNT]Boulder Spawn"] = {
397158,
},
["[DNT] Boulder Vehicle Aura Area Trigger (OJF)"] = {
397159,
},
["[DNT] Boulder Explosion Aura Area Trigger"] = {
397160,
},
["Schmutz im Auge"] = {
397161,
},
["[DNT] Dirt Cloud Spell Visual"] = {
397162,
},
["[DNT] T3 Power Two"] = {
397164,
},
["Teach Taxi Node"] = {
397165,
397166,
397167,
397168,
397169,
397170,
397171,
397172,
},
["Spawn Viz [DNT]"] = {
397173,
397211,
398470,
406241,
406242,
411416,
411603,
411609,
},
["[DND] Horde Firework"] = {
397176,
},
["Stalagmiteneruption"] = {
397177,
},
["Flag Weekly Tracking Quest [DNT]"] = {
397184,
},
["Water 2.0 Test 000"] = {
397196,
},
["[DNT] Static Discharge"] = {
397197,
},
["Schallverwundbarkeit"] = {
397210,
},
["Clear Sonic Vulnerability (DNT)"] = {
397212,
},
["[DNT] Storm Bolt"] = {
397218,
},
["Macht des Feuers"] = {
397220,
},
["Macht des Wassers"] = {
397222,
},
["Spawn Area Trigger [DNT]"] = {
397263,
},
["[DNT] Major Storm Weather"] = {
397282,
},
["[DNT] T3 Power One"] = {
397283,
},
["[DNT] T3 Power Three"] = {
397284,
},
["[DNT] T2 Power One"] = {
397285,
},
["[DNT] T2 Power Three"] = {
397286,
},
["[DNT] T1 Power One"] = {
397287,
},
["[DNT] T1 Power Two"] = {
397288,
},
["[DNT] T1 Power Three"] = {
397289,
},
["Grollen"] = {
397330,
397332,
397333,
397339,
397340,
397467,
},
["[DNT] Life Infusion"] = {
397355,
},
["[DNT] Nature Infusion"] = {
397357,
},
["Start Race: Short Duration [DNT]"] = {
397360,
},
["Upward Draft"] = {
397362,
397365,
},
["Ensemble: Rosenroter Zierrat des Wanderers"] = {
397368,
},
["Ensemble: Rosenrote Kluft des Vagabunden"] = {
397371,
},
["Draft"] = {
397372,
397373,
},
["[DNT] Clear Empower Cooldown"] = {
397374,
},
["Blickt das Ziel in meine Richtung"] = {
397375,
},
["PvP-Versorgungsabwurf geöffnet - Allianz hat gewonnen"] = {
397377,
440545,
},
["PvP-Versorgungsabwurf geöffnet - Horde hat gewonnen"] = {
397378,
440547,
},
["Zerspringende Hülle"] = {
397382,
},
["Zersprungene Hülle"] = {
397384,
},
["Die Seglerschenke"] = {
397388,
},
["[DNT] Penalty Countdown"] = {
397389,
},
["Tödlicher Donner"] = {
397394,
},
["Schattenedelstein des Leerenheilers"] = {
397399,
},
["Knochenschlunds großer Zeh"] = {
397400,
},
["Wunderbarer Wellenschnauzer"] = {
397406,
},
["Spawn FX [DNT]"] = {
397408,
},
["Dead FX [DNT]"] = {
397409,
},
["Ensemble: Orangener Zierrat des Wanderers"] = {
397413,
},
["Ensemble: Orangene Kluft des Vagabunden"] = {
397414,
},
["[DND] Mount Spawn Check"] = {
397415,
},
["Exit Vehicle [DNT]"] = {
397416,
},
["Khadgar Arrival [DNT]"] = {
397417,
},
["Fall Down [DNT]"] = {
397418,
},
["Windessenz"] = {
397421,
},
["[DNT] Storm Buff Air Visual"] = {
397422,
},
["[DNT] Storm Buff Earth Visual"] = {
397423,
},
["[DNT] Storm Buff Fire Visual"] = {
397424,
},
["[DNT] Storm Buff Water Visual"] = {
397425,
},
["[DND] Mount Despawn Check"] = {
397426,
},
["Flammenessenz"] = {
397428,
},
["Erdessenz"] = {
397429,
},
["Wasseressenz"] = {
397430,
},
["[DNT] Despawn Gust"] = {
397436,
},
["Post Climbing [DNT]"] = {
397437,
},
["[DNT] Kill Credit: In Primalist Future"] = {
397438,
},
["Eisberührt"] = {
397441,
},
["Luftmanifestation"] = {
397445,
},
["Wassermanifestation"] = {
397446,
},
["Erdmanifestation"] = {
397447,
},
["Feuermanifestation"] = {
397448,
1231013,
},
["[DNT] Eagle Healing Spell"] = {
397449,
397460,
397461,
397469,
},
["[DNT] Clessington Cast Nova"] = {
397452,
},
["Defias Westfall Force Reaction (DNT)"] = {
397453,
},
["Drachenfeuereinfluss"] = {
397454,
398311,
},
["Säure sprühen"] = {
397455,
},
["DEPRECATED"] = {
397456,
},
["(DNT) - Generic - Water Walk - No Visual"] = {
397459,
},
["Loderndes Gebrüll"] = {
397468,
458675,
},
["[DNT] Summon Fire Lt"] = {
397472,
},
["[DNT] Summon Frost Lt"] = {
397473,
},
["[DNT] Storm Clickable Small"] = {
397484,
},
["[DNT] Wind Buff Aura"] = {
397485,
},
["Burg Frostwolf betreten"] = {
397489,
},
["Dunkelheit der Drachenschädelinsel abbrechen"] = {
397490,
},
["Geschmolzene Berechnung"] = {
397507,
},
["Geschmolzene Verwüstung"] = {
397509,
406868,
408588,
},
["[DNT] Kagni Energy Controller"] = {
397512,
412097,
},
["[DNT] Ride Ignara"] = {
397513,
412201,
412734,
412736,
},
["Verzweifelter Feuerbrand"] = {
397514,
405473,
409359,
},
["Verheerendes Spalten"] = {
397515,
397534,
408109,
408967,
},
["Hasserfüllter Kühler"] = {
397518,
397519,
397520,
397531,
},
["Gehässiger Gleichmut"] = {
397525,
400314,
},
["Channel: Fire Missiles 2. [DNT]"] = {
397529,
},
["Channel: Fire Missiles [DNT]"] = {
397530,
},
["Ureinklang"] = {
397532,
},
["Grundausrüstung"] = {
397536,
},
["Höhlengeröll"] = {
397537,
400450,
406452,
406522,
407927,
408107,
},
["Aegis der Elemente"] = {
397538,
397539,
397540,
397541,
},
["Channel: Frost Missiles 2. [DNT]"] = {
397543,
},
["Channel: Frost Missiles [DNT]"] = {
397544,
},
["Uralter Schlamm"] = {
397547,
397548,
397552,
},
["Disabled [T1] [DNT]"] = {
397549,
},
["Disabled [T2] [DNT]"] = {
397550,
},
["Disabled [T3] [DNT]"] = {
397551,
},
["[DNT]Liang Test Spell 2"] = {
397555,
},
["[DNT]Cancel Aura Spell for Basilton"] = {
397561,
},
["[DNT]Kill Order"] = {
397572,
},
["Soldaten beschwören"] = {
397584,
397585,
},
["Channel: Frost Orb [DNT]"] = {
397588,
},
["Channel: Flame Thrower [DNT]"] = {
397590,
},
["Channel: Multiple Elements - Fire + Frost Orbs [DNT]"] = {
397594,
},
["Combat Phase [DNT]"] = {
397595,
414527,
463854,
466851,
},
["[DNT] Vexamus Voiceline Aura"] = {
397597,
},
["[DNT] Vancleef's Elixir of Speed"] = {
397606,
},
["Van Cleefs eiliges Elixier"] = {
397607,
},
["[DNT] Good Students' Reward Chest"] = {
397615,
},
["Gestörte Knochen"] = {
397616,
397617,
},
["Legendäre Intensität"] = {
397618,
},
["[DNT] Player Pet Battle Storm Aura"] = {
397699,
},
["[DNT] Scene 08B - Conversation"] = {
397703,
},
["[DNT] Storm Fodder Beaten"] = {
397706,
},
["[DNT] Treant Freeze"] = {
397707,
},
["Himmlisches Transokular"] = {
397719,
398838,
398854,
},
["[DNT]Summon Servant"] = {
397724,
},
["Emberthal Guardian Cancel"] = {
397731,
398706,
},
["Wort eines würdigen Verbündeten"] = {
397734,
},
["[PH] Leave Tirisfal"] = {
397737,
412542,
},
["[PH] Finish Tirisfal"] = {
397738,
},
["[DNT] Give Kill Credit - TEMP"] = {
397742,
},
["Epische Intensität"] = {
397748,
},
["Seltene Intensität"] = {
397749,
},
["Incense [DNT]"] = {
397751,
},
["[DNT] Hide Pet Boss"] = {
397756,
},
["[DNT] Storm Recharging Aura"] = {
397757,
},
["[DNT] Wratheye RP Missiles"] = {
397758,
397759,
397763,
},
["[DNT] Kill Credit to Party"] = {
397760,
},
["Sturmgeladener Manipulator"] = {
397767,
},
["Hallender Felsbrocken"] = {
397772,
397773,
397774,
},
["Fixate On Laser (DNT)"] = {
397776,
},
["[DNT]Quick Shot"] = {
397778,
397847,
},
["Wellenlache"] = {
397784,
397787,
},
["Verderbter Geysir"] = {
397788,
397789,
397790,
397791,
397792,
397793,
397800,
},
["[DNT] Tainted Waters"] = {
397794,
},
["Besudelter Nebel"] = {
397795,
},
["Verderbter Vortex"] = {
397796,
397797,
397798,
397799,
},
["Cancel [DNT]"] = {
397805,
},
["Lawinenschmettern"] = {
397806,
397809,
397811,
397813,
397814,
397869,
398256,
398257,
398258,
398260,
398261,
398265,
398682,
398683,
398684,
398685,
398686,
398687,
398688,
398689,
},
["Befehl: Aggression"] = {
397807,
401347,
401349,
401352,
},
["[DNT] Dragonwhelp Wear Glasses 2"] = {
397808,
},
["Event Pre Start [DNT]"] = {
397816,
},
["[DNT] Hit Flash"] = {
397817,
},
["Contribute: Thumper Part (1) [DNT]"] = {
397818,
},
["Contribute: Dragon Isles Supplies (20) [DNT]"] = {
397819,
},
["Open Window: Explorer- Seismic Survey Site [DNT]"] = {
397820,
},
["Schatzkammer betreten"] = {
397822,
},
["Schatzkammer verlassen"] = {
397823,
400692,
},
["Übergroße Schwimmer"] = {
397827,
},
["[DNT] Cosmetic Building Effects"] = {
397831,
},
["Ursoc ersuchen"] = {
397832,
},
["[DNT] Coalescing Storm"] = {
397833,
},
["Rustpine Cone Visibility Aura [DNT]"] = {
397834,
},
["[DNT] Raging Burst"] = {
397838,
},
["[DNT] Crosswinds"] = {
397842,
397852,
},
["[DNT] Jin'yu 2.0 Player Tester"] = {
397849,
397850,
},
["Azurblaues Gebirge Kap. 1 abgeschlossen"] = {
397851,
1291047,
},
["Beeindruckende stahlgeschmiedete Essenz"] = {
397853,
},
["[DNT] Aerial Buffet"] = {
397854,
},
["Außergewöhnliche stahlgeschmiedete Essenz"] = {
397855,
},
["Beeindruckende Echtstahlessenz"] = {
397856,
},
["Außergewöhnliche Echtstahlessenz"] = {
397857,
},
["Kuppelschmiers beeindruckendes Sperrzahnrad"] = {
397858,
},
["Kuppelschmiers außergewöhnliches Sperrzahnrad"] = {
397859,
},
["Beeindruckender Echteisenabzug"] = {
397860,
},
["Außergewöhnlicher Echteisenabzug"] = {
397861,
},
["Beeindruckende Lederpolitur"] = {
397862,
},
["Außergewöhnliche Lederpolitur"] = {
397863,
},
["Beeindruckende Hexenzwirnessenz"] = {
397864,
},
["Außergewöhnliche Hexenzwirnessenz"] = {
397865,
},
["Beeindruckender Waffenkristall"] = {
397866,
},
["Außergewöhnlicher Waffenkristall"] = {
397867,
},
["[DNT] Zephyr Slam"] = {
397868,
},
["Event Start Conversation [DNT]"] = {
397873,
},
["Eisige Kaskade"] = {
397874,
397893,
397896,
397900,
397901,
398211,
398212,
398216,
},
["Mote Conversation [DNT]"] = {
397877,
},
["Verderbte Welle"] = {
397878,
},
["[DNT] Storm Boss Cosmetic Channel - Pet - Earth"] = {
397879,
},
["Wogender Regenguss"] = {
397880,
397881,
},
["Key Visual"] = {
397884,
},
["Tritt der untergehenden Sonne"] = {
397904,
},
["Clear Disabled (DNT)"] = {
397906,
},
["3 portals convo blocker [DNT]"] = {
397909,
},
["Berührung des Ruins"] = {
397911,
397936,
},
["Entweihender Nebel"] = {
397914,
},
["Portal Reactivated convo blocker [DNT]"] = {
397915,
},
["Boss convo blocker [DNT]"] = {
397920,
},
["Technoseher"] = {
398013,
414539,
417726,
},
["Kuriose Kuriositätenbrille"] = {
398014,
417727,
},
["Analyse"] = {
398015,
438802,
},
["VFX - questgiver npc summons portal [DNT]"] = {
398028,
},
["Rustpine Cone Area Trigger Aura [DNT]"] = {
398029,
},
["Rustpine Cone Kill Credit Giver [DNT]"] = {
398030,
},
["Just In Time [DNT]"] = {
398035,
},
["Furbolg wearing Flowers [DNT]"] = {
398043,
},
["Furbolg wearing Glasses [DNT]"] = {
398046,
},
["[PH] Maintain Summons Vehicle Tyr"] = {
398047,
},
["[DNT] - Summon Vehicle Tyr"] = {
398050,
},
["Furbolg wearing Hat [DNT]"] = {
398051,
398053,
},
["Sprengstrahl"] = {
398055,
},
["Talk to player [DNT]"] = {
398056,
},
["Talk to Player [DNT]"] = {
398057,
},
["[PH] Enter Vehicle Tyr - Empty"] = {
398058,
},
["[DNT] Frostwolf Fight Engaged"] = {
398059,
},
["[PH] Exit Vehicle Tyr - Empty"] = {
398060,
},
["[PH] Forced Exit Vehicle Tyr - Empty"] = {
398062,
},
["Verstärkung: Sturm und Flamme"] = {
398065,
},
["Verstärkung: Erde und Eis"] = {
398076,
},
["Macht der Elemente"] = {
398078,
},
["[DNT] Remove Frostwolf Buffs"] = {
398080,
},
["Kalte Hitzequelle"] = {
398083,
},
["Rausrollen"] = {
398085,
405950,
},
["Rolling Out Speed Tier 1 (DNT)"] = {
398087,
},
["Rolling Out Speed Tier 2 (DNT)"] = {
398088,
},
["Rolling Out Speed Tier 3 (DNT)"] = {
398089,
398122,
},
["Hitzequelle - Aktiviert"] = {
398090,
},
["Aktivierungsaufforderung"] = {
398091,
},
["Information"] = {
398108,
},
["[DNT] Test Object"] = {
398114,
},
["Zauber beenden"] = {
398119,
},
["Call Aethas [DNT]"] = {
398124,
},
["Trading Post Customer 2 [DNT]"] = {
398125,
},
["Trading Post Customer 3 [DNT]"] = {
398126,
},
["Trading Post Customer 4 [DNT]"] = {
398127,
},
["Trading Post Customer 5 [DNT]"] = {
398128,
},
["Trading Post Customer 1 [DNT]"] = {
398129,
},
["Call Gob Squad [DNT]"] = {
398136,
},
["Call Mankrik [DNT]"] = {
398137,
},
["Call Skeletal Trolls [DNT]"] = {
398138,
},
["Call Gamon [DNT]"] = {
398139,
},
["Gestufte Medaillonfassung - Aufwertung"] = {
398143,
398144,
411615,
411616,
411617,
412206,
412208,
412280,
412281,
427273,
427274,
427275,
427277,
427278,
427279,
427280,
453986,
453987,
453993,
453994,
453995,
},
["Beherrschung"] = {
398150,
},
["Finsterer Fokus"] = {
398151,
1260008,
1260013,
},
["Gepeinigter Schrei"] = {
398152,
398153,
398154,
422026,
},
["Winterpelzfurbolggestalt"] = {
398155,
398157,
398158,
398168,
},
["[DNT] Drakefire Torrent"] = {
398156,
},
["Arkanspur"] = {
398161,
398171,
398172,
398174,
398177,
1303858,
},
["Leitet Dionaessa an"] = {
398167,
},
["Driftling"] = {
398170,
},
["[DNT]The Raging Tempest Player Check"] = {
398175,
398176,
},
["Ursol ersuchen"] = {
398178,
},
["Call Pascal [DNT]"] = {
398179,
},
["Call Max [DNT]"] = {
398180,
},
["Call Sully [DNT]"] = {
398181,
},
["Call Cleardawn [DNT]"] = {
398182,
},
["Call Flynn [DNT]"] = {
398183,
},
["Tacha"] = {
398184,
398185,
},
["Barrierenbersten"] = {
398186,
},
["Zerschmetterndes urzeitliches Partikel"] = {
398188,
},
["[DNT]Cleansing Flames Mead Hall"] = {
398190,
398191,
398192,
},
["Stimme des Meisters"] = {
398193,
},
["Jeb"] = {
398194,
398195,
},
["[DNT] Move sand"] = {
398201,
},
["Teleport arrive visual [DNT]"] = {
398202,
},
["Invisibility aura - cosmetic [DNT]"] = {
398203,
407029,
410893,
448307,
450165,
1256760,
},
["[DNT] Void Hover"] = {
398207,
},
["[DNT] Whelp - Black"] = {
398210,
},
["[DNT] Whelp Energy Power Bar"] = {
398214,
},
["Summon Convo NPC [DNT]"] = {
398215,
398272,
398405,
448295,
470832,
470837,
1282603,
},
["Windreiter rufen"] = {
398217,
},
["[DNT] Whelp Energy Cache"] = {
398218,
},
["[DNT] Whelp Energy Charging"] = {
398219,
},
["[DNT] Fire One Ability One"] = {
398220,
},
["[DNT] Whelp Energy Ground Recharge"] = {
398221,
},
["[DNT] Whelp Daycare - Whelp Racing - Black - Launch (OJF)"] = {
398222,
},
["[DNT] Hellfire Barrage"] = {
398223,
},
["[DNT] Hide Crafting Equipment"] = {
398224,
398242,
},
["Teleport out visual [DNT]"] = {
398226,
},
["[DNT] Discovered"] = {
398227,
398229,
398550,
},
["Windreiter reiten"] = {
398230,
},
["Spielzeug platzieren 01 T2"] = {
398231,
},
["Spielzeug platzieren 01 T3"] = {
398232,
},
["[DNT] Hide Gathering Equipment"] = {
398237,
398243,
},
["[DNT] Hide Fishing Equipment"] = {
398239,
398244,
},
["[DNT] Summon Kids' Wind Rider"] = {
398240,
},
["Spielzeug platzieren 03 T1"] = {
398245,
},
["Spielzeug platzieren 02 T1"] = {
398246,
},
["[DNT] Fae Sign R Discovered"] = {
398247,
},
["Spielzeug platzieren 02 T2"] = {
398248,
},
["Spielzeug platzieren 02 T3"] = {
398249,
},
["Verteidiger der Winterpelze"] = {
398250,
398252,
},
["Rasendes Schmettern des Winterpelzverteidigers"] = {
398254,
},
["Handwerk"] = {
398268,
},
["[DNT] Remove Inert"] = {
398269,
},
["In Richtung des nächsten Spielzeugs blicken"] = {
398270,
},
["Hieb des Winterpelzverteidigers"] = {
398271,
},
["Vorherrschaft des Winters"] = {
398276,
398317,
398319,
398321,
398546,
398547,
398691,
398692,
398693,
398694,
398695,
399225,
399793,
400744,
},
["[DNT] Travard Channel Silver Scale"] = {
398277,
},
["[DNT] Koranos Channel Silver Scale"] = {
398278,
},
["[DNT] Cancel Wind Rider Aura"] = {
398279,
},
["Windwärtsschritte"] = {
398280,
398283,
},
["Furbolg Option 1 [DNT]"] = {
398286,
398904,
},
["Furbolg Option 2 [DNT]"] = {
398287,
398907,
},
["Furbolg Option 3 [DNT]"] = {
398288,
398908,
},
["Furbolg Option 4 [DNT]"] = {
398289,
398910,
},
["[DNT] Ping Yzinia"] = {
398291,
},
["Winterpelztotem"] = {
398292,
398322,
},
["Segen der Winterpelze"] = {
398293,
410507,
},
["[DNT] Summon Sha"] = {
398297,
},
["[DNT] Sha of Doubt Teleport"] = {
398304,
},
["Furbolg Max Rep RP Event [DNT]"] = {
398305,
},
["[DNT] Drakefire Influence"] = {
398307,
},
["Tobender Windlord"] = {
398310,
398312,
398313,
},
["Furbolg Language 1st Pass Info Dump [DNT]"] = {
398314,
398315,
398316,
},
["[DNT] Kill Credit + Create Item"] = {
398318,
},
["Furor der Winterpelze"] = {
398320,
},
["Pflicht des Wächters"] = {
398324,
398666,
398668,
398672,
398673,
399785,
400741,
},
["Windhosengeschosse"] = {
398325,
},
["[DNT] To Tomb of Tyr"] = {
398330,
},
["Expeditionszelt der Drachenschuppenexpedition aufbauen"] = {
398332,
398333,
398334,
},
["Windhosenexplosion"] = {
398336,
},
["[DNT] Clessington Kill Credit"] = {
398340,
},
["Goldmünzen werfen"] = {
398341,
},
["Bestochen!"] = {
398343,
},
["Focusing Aura [DNT]"] = {
398348,
},
["Brennender Tornado"] = {
398366,
},
["Versteinernder Biss"] = {
398370,
398373,
},
["Gigaeinschlag"] = {
398380,
},
["[DNT] Drakefire Control"] = {
398381,
},
["Heilender Totemschlag"] = {
398393,
},
["Gehörnter Sturmangriff"] = {
398394,
398553,
},
["Flammende Klaue"] = {
398397,
},
["Schwefelklaue"] = {
398398,
398399,
},
["Wütende Beschwörung"] = {
398400,
398401,
398412,
},
["Ride Wind of the Isles Kill Credit Giver [DNT]"] = {
398402,
},
["Wütende Verfolgung"] = {
398403,
},
["Überkorrigiert"] = {
398404,
},
["Wütende Stärke"] = {
398406,
398410,
},
["+10 klassische Kürschnerei"] = {
398413,
},
["+10 Kürschnerei des Kataklysmus"] = {
398414,
},
["+10 Kürschnerei von Draenor"] = {
398416,
},
["+5 klassischer Bergbau"] = {
398424,
},
["+4 Bergbau von Pandaria"] = {
398426,
},
["+10 Sammeln von Nordend"] = {
398432,
},
["[DNT]Shatter Soul"] = {
398433,
398439,
398442,
},
["+10 Sammeln von Draenor"] = {
398434,
},
["+5 klassische Kräuterkunde"] = {
398436,
},
["Feuerwassersorbet"] = {
398438,
},
["Arkane Schritte"] = {
398446,
431517,
},
["[DNT] Amulet RP Kill Credit"] = {
398454,
},
["Alex and Kal Arrive (DNT)"] = {
398455,
},
["Geröllausstoß"] = {
398464,
398465,
398467,
},
["[DNT] Clear Raszageth Auras on Players"] = {
398466,
},
["Gebrochene Bindung"] = {
398468,
398469,
},
["Departing (DNT)"] = {
398472,
},
["Galvanischer Ansturm"] = {
398473,
398474,
398477,
398483,
},
["Laterne tragen"] = {
398476,
408660,
},
["Schwefelausstoß"] = {
398479,
398487,
},
["Conditional Emote - Ready [DNT]"] = {
398481,
1216615,
},
["Spielzeug werfen 01 T1"] = {
398485,
},
["Überwältigende Präsenz"] = {
398486,
398511,
398518,
},
["Spielzeug werfen 01 T2"] = {
398489,
},
["Spielzeug werfen 01 T3"] = {
398490,
},
["Spielzeug werfen 02 T1"] = {
398491,
},
["Spielzeug werfen 02 T2"] = {
398492,
},
["Spielzeug werfen 02 T3"] = {
398493,
},
["Magmanadel"] = {
398494,
},
["Schwefelnadel"] = {
398496,
},
["Felsnadel"] = {
398497,
456851,
1246773,
},
["Lavazahn"] = {
398500,
},
["Spitzer Zahn"] = {
398501,
449941,
},
["Rusziona ist in der Nähe"] = {
398502,
},
["Schwefelzahn"] = {
398504,
398505,
},
["[DNT] Aura 1/2"] = {
398506,
},
["[DNT] Summon Rusziona"] = {
398510,
},
["[DNT] Summon Lasztak"] = {
398513,
398514,
},
["Teleport zu den Azurarchiven"] = {
398517,
399738,
399773,
407248,
407311,
410950,
},
["[DNT] Aura 2/3"] = {
398519,
},
["Animierter Staub"] = {
398523,
},
["[DNT] Kill Credit: Bluebill Waddler"] = {
398524,
398525,
},
["[DNT] Aura 3/FIN"] = {
398529,
},
["Blubbernde Magma"] = {
398541,
398542,
398543,
401202,
401203,
401204,
},
["Zerquetschungsaura"] = {
398548,
},
["[DNT] Ping Birds G02"] = {
398549,
400547,
},
["Sent Event [DNT]"] = {
398551,
398663,
398664,
},
["[DNT] Ghost Visual"] = {
398552,
},
["Gabe des Donnergrats"] = {
398555,
},
["[DNT] Conversation 1"] = {
398556,
},
["Cosmetic - Alpha State 1% (SMART)"] = {
398557,
},
["Leitfähige Bösartigkeit"] = {
398559,
},
["Dummy Aura [DNT]"] = {
398561,
406942,
422267,
433392,
1217889,
1232520,
1232663,
1236304,
1236305,
1307678,
},
["Remove Dummy Aura [DNT]"] = {
398562,
},
["Angreifender Elementar"] = {
398563,
398566,
398571,
398587,
},
["Defekte Weltuntergangsmaschine"] = {
398572,
},
["Weltuntergangsmaschine werfen"] = {
398573,
398577,
},
["[DNT] Convo Increment"] = {
398574,
},
["Weltuntergangsmaschine tragen"] = {
398576,
},
["Trigger Ambush (DNT)"] = {
398580,
},
["Bitterkalter Beschuss"] = {
398581,
398582,
398583,
398584,
398586,
},
["Tag des Untergangs"] = {
398585,
},
["Portal zum Kristallsangwald"] = {
398588,
},
["Echoortungsgerät"] = {
398593,
},
["Schildkröte tragen"] = {
398597,
},
["Abort Conversation [DNT]"] = {
398600,
399051,
400582,
403725,
406146,
422483,
422497,
423894,
424494,
438289,
452573,
454464,
467500,
468222,
469024,
469158,
474459,
1213651,
1213956,
1216900,
1219107,
1269178,
1269345,
1270107,
1300465,
1300472,
},
["[DNT] Sprout Trees"] = {
398601,
},
["[DNT] Trees Planted"] = {
398602,
},
["Complete Zone 01 Choice (DNT)"] = {
398605,
},
["Kill Credit for Zone Chosen (DNT)"] = {
398606,
398610,
399077,
400338,
403046,
},
["Schattenflammenschlacke"] = {
398611,
398612,
398613,
398614,
398797,
},
["[DNT] Spirit of Thunder Ridge Eye Visual"] = {
398615,
},
["[DNT] Raszageth Berserk Timer"] = {
398616,
},
["Stasis aufheben"] = {
398617,
398619,
398621,
398622,
399716,
399717,
},
["FX Testing - Enchant Visual - Sarah King [DNT]"] = {
398623,
},
["[DNT] Generic Wildlife Trigger"] = {
398624,
},
["[DNT] Generic Wildlife Area Trigger"] = {
398626,
},
["Erschrocken!"] = {
398627,
},
["Luftkanalisierung"] = {
398628,
398748,
},
["Mod Phase Shift [DNT]"] = {
398633,
443801,
1302318,
},
["Gekonnter Explosivschuss"] = {
398634,
1217869,
1217873,
1217929,
},
["[DnT] destroy amulet"] = {
398638,
},
["[DNT] Spawn Onyxia Visual"] = {
398641,
},
["Neues Spielzeug holen"] = {
398642,
},
["Buch erschaffen"] = {
398645,
},
["Signet einsammeln"] = {
398661,
},
["[DND] Frozen Imbued Vision"] = {
398675,
},
["Rescue Research [DNT]"] = {
398680,
},
["Klauen des Winters"] = {
398681,
},
["Eisige Pyrolyse"] = {
398690,
},
["ImmunePC"] = {
398697,
},
["[DNT] Ball Lightning"] = {
398701,
},
["[DNT] Encounter - Despawn unit if the summoner leaves combat (alive)"] = {
398702,
},
["\"Angeln\""] = {
398703,
},
["Kampfeshungrige Waffen"] = {
398704,
},
["Kampfeshungrige Waffe"] = {
398705,
},
["Bogengerät"] = {
398714,
398774,
},
["Uralte Balliste"] = {
398717,
398718,
},
["Heilsames Gebräu"] = {
398719,
398720,
},
["[DNT] Client Scene: Ambush SAM"] = {
398723,
},
["[DNT] Placeholder Broadcast: Finale"] = {
398724,
},
["[DNT] Give Kill Credit - Air"] = {
398725,
},
["[DNT] Give Kill Credit - Earth"] = {
398726,
},
["[DNT] Give Kill Credit - Fire"] = {
398727,
},
["[DNT] Give Kill Credit - Water"] = {
398728,
},
["[DNT] Summon Near Spike L"] = {
398731,
},
["[DNT] Summon Near Spike R"] = {
398732,
},
["[DNT] Summon Far Spike L"] = {
398743,
},
["[DNT] Summon Far Spike R"] = {
398744,
},
["Bei Interaktion Spielzeug 01 T1"] = {
398745,
},
["Ehre der Löwenwache"] = {
398746,
398747,
},
["[DNT] Spotlight"] = {
398752,
1297888,
1297889,
1297890,
1318364,
1318365,
1318366,
1318445,
1318446,
1318447,
1318566,
1318567,
1318568,
1318579,
1318580,
1318581,
1323051,
1326881,
1326882,
1326883,
},
["Stachelkette L"] = {
398758,
},
["onInteract Toy 01 T2"] = {
398761,
},
["onInteract Toy 01 T3"] = {
398762,
},
["+15 Angeln auf den Dracheninseln"] = {
398763,
},
["onInteract Toy 02 T1"] = {
398764,
},
["onInteract Toy 02 T2"] = {
398765,
},
["Stachelkette R"] = {
398766,
},
["onInteract Toy 02 T3"] = {
398767,
},
["Lagerfeuer bauen"] = {
398770,
},
["Untersuchungsziel anpingen"] = {
398775,
},
["Push Actionset [DNT]"] = {
398778,
},
["Dragonspawn Glasses [DNT]"] = {
398781,
},
["Cancel All Drakefire Influence (DNT)"] = {
398783,
},
["Champion der Orcs"] = {
398785,
},
["[DNT] Inside Northshire Abbey"] = {
398802,
},
["Erbarmungslose Barriere"] = {
398815,
398816,
},
["Malerisches Antlitz"] = {
398819,
},
["Boss Is Active [DNT]"] = {
398820,
},
["Boss Is Inactive [DNT]"] = {
398821,
},
["Untersuchungsziel anpingen, Test"] = {
398823,
},
["[DNT] Karranisha Kill Credit"] = {
398824,
},
["[DNT] Raszageth Safe Fall"] = {
398825,
},
["Ente werfen"] = {
398827,
},
["[DNT] Beast Tracks Visual"] = {
398828,
},
["[DNT] Storm Boss Cosmetic Channel - Pet - Water"] = {
398831,
},
["[DNT] Storm Boss Cosmetic Channel - Pet - Air"] = {
398832,
},
["[DNT] Duck Toss"] = {
398833,
},
["Toys All Over [DNT]"] = {
398835,
},
["[DNT] Storm Boss Cosmetic Channel - Pet - Fire"] = {
398836,
},
["[DNT] Terrified Peon Kill Credit"] = {
398837,
},
["[DNT] Forbidden Reach Level Up Finished - Wrapper"] = {
398839,
},
["Bratentenschmaus herstellen"] = {
398840,
398841,
},
["Glakis Spawn Viz [DNT]"] = {
398843,
},
["[DNT] Injured Youth Kill Credit"] = {
398844,
},
["[DNT] Ping Rusziona"] = {
398846,
398847,
},
["Traurige Überraschung"] = {
398848,
},
["[DNT] Bag of Cactus Apples Visual"] = {
398850,
},
["Elementarerfüllt"] = {
398852,
},
["[DNT] Beast Tracks Kill Credit"] = {
398853,
},
["[DNT] Send Event <Points> On Removed"] = {
398855,
},
["Axe Acquired [DNT]"] = {
398859,
},
["Seismodor Spawn Viz [DNT]"] = {
398861,
},
["[Raszageth Debug] Titanengefängnisse um 1% entladen"] = {
398863,
},
["Beschwören: Protodrache"] = {
398864,
398865,
399002,
399003,
399011,
399012,
399026,
399027,
},
["Zalethgos ist in der Nähe"] = {
398866,
},
["[DNT] Summon Zalethgos"] = {
398867,
},
["Nimbulatus Spawn Viz [DNT]"] = {
398869,
},
["Fluss"] = {
398871,
},
["[DNT] Push Loot - Water Storm Essence"] = {
398877,
},
["[DNT] Push Loot - Fire Storm Essence"] = {
398878,
},
["[DNT] Push Loot - Air Storm Essence"] = {
398879,
},
["[DNT] Push Loot - Earth Storm Essence"] = {
398880,
},
["Necklace Acquired [DNT]"] = {
398881,
438568,
},
["Finden"] = {
398884,
398914,
398922,
399036,
399037,
399039,
400111,
400112,
400113,
400200,
400201,
400203,
400207,
400208,
400209,
},
["Beschwörung abbrechen: Protodrache"] = {
398885,
},
["Dignified Masquerade [DNT]"] = {
398886,
398905,
398913,
},
["[DNT] Start Conditioned Event - Wave 1"] = {
398888,
},
["Headdress Acquired [DNT]"] = {
398889,
},
["[DNT] Start Conditioned Event - Wave 2"] = {
398890,
},
["[DNT] Start Conditioned Event - Wave 3"] = {
398893,
},
["Portal zur Verbotenen Insel"] = {
398894,
1258181,
},
["[DNT] Dragonwhelp Wear Sunglasses"] = {
398896,
},
["[DNT] Dragonwhelp Wear Glasses 3"] = {
398898,
},
["[DNT] Dragonwhelp Wear Glasses 4"] = {
398899,
},
["Zusätzlicher Stoß"] = {
398900,
398959,
},
["[DNT] Kill Credit: Try on Glasses"] = {
398903,
},
["Erste Münze erhalten"] = {
398906,
},
["Strassbesetzte Sonnenbrille tragen"] = {
398909,
},
["Magmasprenger"] = {
398912,
398915,
410555,
},
["Blutbemalung"] = {
398917,
},
["[DNT] Blood Pool Visual"] = {
398918,
},
["Der Zerstörung von Theramore zusehen"] = {
398925,
},
["Dunkelblaue Sonnenbrille tragen"] = {
398927,
},
["Bezaubernde Brille tragen"] = {
398928,
},
["[DNT] Timing Aura"] = {
398929,
398935,
},
["Astralkäfig"] = {
398930,
},
["Arkane Schöpfung"] = {
398931,
},
["Dunkelmond-Würfel"] = {
398932,
},
["Hover Disk (DNT)"] = {
398937,
},
["Channel: Arcane to Target [DNT]"] = {
398942,
399016,
399718,
},
["Fyrakks Zorn"] = {
398943,
},
["Anomale verderbende Flüssigkeit"] = {
398948,
},
["Anomale kühlende Flüssigkeit"] = {
398949,
},
["Anomale schmelzende Flüssigkeit"] = {
398950,
},
["Anomale mischende Flüssigkeit"] = {
398951,
},
["Anomale belüftende Flüssigkeit"] = {
398952,
},
["[DNT] Condition Check"] = {
398960,
417299,
},
["[DNT] Wallclimb"] = {
398964,
406218,
406261,
},
["[DNT] Summon Zhusadormu"] = {
398966,
},
["Zhusadormu ist in der Nähe"] = {
398967,
},
["[DNT] Vault"] = {
398968,
409234,
},
["Arkane Bindungen"] = {
398970,
1255224,
},
["[DNT] Summon Lt. 1"] = {
398971,
},
["[DNT] Summon Lt. 2"] = {
398973,
},
["[DNT] Summon Lt. 3"] = {
398974,
},
["Arcane Erupt Delay (DNT)"] = {
398979,
},
["Barrier (DNT)"] = {
398982,
},
["Initiate Spec Traits On Spec Swap [DNT]"] = {
398986,
},
["[DNT] Summon Posidriss"] = {
398992,
},
["Posidriss ist in der Nähe"] = {
398993,
},
["[DNT] Summon Belastrasza"] = {
398994,
},
["Belastrasza ist in der Nähe"] = {
398995,
},
["[DNT] Cancel Chomp"] = {
398996,
},
["Cosmetic Aura: Book Creature [DNT]"] = {
398999,
},
["[DNT] Ducky"] = {
399005,
},
["[DNT] Cushion"] = {
399006,
407325,
},
["Teleport zum Verhüllten Ossuarium"] = {
399008,
},
["Phasen und Zonenauras aktualisieren"] = {
399009,
},
["Phase aktualisieren - 10s Verzögerung"] = {
399010,
},
["Nagaritual"] = {
399018,
},
["Zusätzliches Netz - Flussmündung"] = {
399019,
},
["Zusätzliches Netz - Grimmhauers Angelloch"] = {
399020,
},
["Zusätzliches Netz - Tyrhold"] = {
399021,
},
["Zusätzliches Netz - Sengender Stieg"] = {
399022,
},
["[DNT] Gathered Propoganda Kill Credit"] = {
399023,
},
["[DNT] Alex Maldra Conversation Kill Credit"] = {
399030,
},
["Schattenzunder"] = {
399031,
},
["Durchdringungslager: Glutwind"] = {
399032,
},
["Kokoskrabbencurry"] = {
399034,
},
["Scharfes gebratenes Talbuksteak"] = {
399035,
},
["Gegrillter Südstromlachs"] = {
399038,
},
["Festmahl für die Ahnen"] = {
399040,
},
["Verlorener Kompass"] = {
399041,
},
["Remove Aura-Learn Special Recipes - Cooking Orc Heritage"] = {
399043,
},
["Begleiterspielzeug - Gummifisch - Ball werfen"] = {
399046,
},
["Begleiterspielzeug - Apportierball - Hat Gummifisch"] = {
399048,
},
["Begleiterspielzeug - Apportierball - Aktionsauslöser ändern"] = {
399049,
},
["[DNT] Seeking Stormling"] = {
399055,
399056,
},
["Unbezähmbarer Fokus"] = {
399057,
},
["In Fishing Hole: Dragonskull Island [DNT]"] = {
399058,
},
["Loc 6 Net 1 Controller Aura [DNT]"] = {
399060,
},
["Krabbe schnappen"] = {
399066,
436972,
436982,
},
["[DNT] Totem Visual"] = {
399070,
},
["Darting Sting Protection (DNT)"] = {
399072,
},
["[DNT] Warm Dragonfruit Pie"] = {
399074,
399075,
},
["[DNT] Lava Orb Visual"] = {
399078,
408449,
},
["Panzerbruch"] = {
399079,
399080,
},
["Entgiftende Aufladung"] = {
399084,
},
["Schattenlavablitz"] = {
399086,
},
["[DNT] Catch Fish"] = {
399227,
},
["[DNT] Summon Blue  Dracthyr"] = {
399757,
},
["[DNT] Cosmetic Elemental Binding Water Chain Restraint - Rebel Dragonkin"] = {
399231,
},
["Throw Toy 03 T1"] = {
399232,
},
["Place Toy 03 T2"] = {
399233,
},
["Place Toy 03 T3"] = {
399234,
},
["Throw Toy 03 T2"] = {
399235,
},
["Throw Toy 03 T3"] = {
399236,
},
["onInteract Toy 03 T1"] = {
399237,
},
["onInteract Toy 03 T2"] = {
399238,
},
["onInteract Toy 03 T3"] = {
399239,
},
["Cosmetic Aura: Subdued Book Creature [DNT]"] = {
399243,
},
["[DNT] Get Token"] = {
399244,
399302,
399307,
399313,
},
["[DNT] Summon Lt. 4"] = {
399245,
},
["Place Toy 04 T1"] = {
399246,
},
["Throw Toy 04 T1"] = {
399247,
},
["Place Toy 04 T2"] = {
399248,
},
["Place Toy 04 T3"] = {
399249,
},
["Place Toy 05 T1"] = {
399250,
},
["Place Toy 05 T2"] = {
399251,
},
["Place Toy 05 T3"] = {
399252,
},
["Place Toy 06 T1"] = {
399253,
},
["Place Toy 06 T2"] = {
399254,
},
["Place Toy 06 T3"] = {
399255,
},
["[DNT] Potion Heal Impact"] = {
399256,
},
["Place Toy 07 T1"] = {
399257,
},
["Place Toy 07 T2"] = {
399258,
},
["Place Toy 07 T3"] = {
399259,
},
["Throw Toy 04 T2"] = {
399260,
},
["Throw Toy 04 T3"] = {
399261,
},
["Throw Toy 05 T1"] = {
399262,
},
["Throw Toy 05 T2"] = {
399263,
},
["Throw Toy 05 T3"] = {
399264,
},
["Throw Toy 06 T1"] = {
399265,
},
["Throw Toy 06 T2"] = {
399266,
},
["Throw Toy 06 T3"] = {
399267,
},
["Throw Toy 07 T1"] = {
399268,
},
["Throw Toy 07 T2"] = {
399269,
},
["Throw Toy 07 T3"] = {
399270,
},
["[DNT] Summon Lt. 5"] = {
399271,
},
["[DNT] Transition to Feast"] = {
399272,
},
["[DNT] Transition to Feast 2"] = {
399274,
},
["onInteract Toy 04 T1"] = {
399275,
},
["onInteract Toy 04 T2"] = {
399276,
},
["onInteract Toy 04 T3"] = {
399277,
},
["onInteract Toy 05 T1"] = {
399278,
},
["onInteract Toy 05 T2"] = {
399279,
},
["onInteract Toy 05 T3"] = {
399281,
},
["onInteract Toy 06 T1"] = {
399282,
},
["onInteract Toy 06 T2"] = {
399283,
},
["onInteract Toy 06 T3"] = {
399284,
},
["onInteract Toy 07 T1"] = {
399285,
},
["onInteract Toy 07 T2"] = {
399286,
},
["onInteract Toy 07 T3"] = {
399287,
},
["Geruchsspur 1"] = {
399288,
},
["[DNT] Cleansed Refti"] = {
399290,
},
["[DNT] - Unused Tyr Ability 4"] = {
399293,
},
["Licht von Tyr"] = {
399294,
},
["Wahrheitshüter"] = {
399295,
406385,
406395,
1268904,
},
["[DNT] - Unused Tyr Ability 5"] = {
399296,
},
["Scent Trail 1 area trigger"] = {
399297,
},
["[DNT] Conversation - Saurfang Message - Durak"] = {
399298,
},
["Heilersignal"] = {
399300,
399320,
399784,
404990,
},
["Hotspot Visual 1"] = {
399301,
},
["[DNT] Conversation - Saurfang Message - Thrall"] = {
399303,
},
["[DNT] Conversation - Saurfang Message - Eitrigg"] = {
399305,
},
["[DNT] Get Treasure"] = {
399309,
},
["[DNT] Pick Fight Ping"] = {
399315,
},
["[DNT] Remove Guest of Honor & Booterang"] = {
399317,
},
["[DNT] Bronze Dragon Magic Burst"] = {
399318,
},
["Dracthyrheiler"] = {
399321,
399789,
},
["Create Mushroom Sample [DNT]"] = {
399323,
},
["Capture Aura [DNT]"] = {
399326,
},
["Pollenpotenzial!"] = {
399327,
},
["Pollen Aura [DNT]"] = {
399328,
},
["Cancel Phase [DNT]"] = {
399329,
},
["Complete Zone 02 Choice (DNT)"] = {
399330,
},
["Complete Zone 03 Choice (DNT)"] = {
399331,
},
["Complete Zone 04 Choice (DNT)"] = {
399332,
},
["Complete Zone 05 Choice (DNT)"] = {
399333,
},
["Pollen Ping [DNT]"] = {
399334,
},
["Schmetterkombination"] = {
399335,
399336,
399343,
},
["Etwas Stinkendes"] = {
399337,
},
["Grabt!"] = {
399339,
},
["Heimtückische Einsicht"] = {
399342,
},
["Schnecke einfangen"] = {
399344,
},
["Maintain Summon - Kalecgos [DNT]"] = {
399345,
399350,
399490,
},
["Schneckenlasso"] = {
399347,
},
["[DNT]Summon Slime Object"] = {
399348,
},
["[DNT] To Tyrhold"] = {
399351,
},
["Explosive Fischsuppe"] = {
399489,
399499,
},
["Saza Option 1 [DNT]"] = {
399492,
},
["[DNT] Get Keg"] = {
399493,
},
["[DNT] Delete Items"] = {
399495,
},
["[DNT] Complete Clan Tracking Quest"] = {
399498,
},
["Intensives Schnüffeln"] = {
399500,
},
["Atomar rekalibriert"] = {
399502,
},
["Eisige Salve"] = {
399504,
},
["Wasserwurf"] = {
399513,
399682,
399683,
399686,
399698,
399703,
},
["Quest Backup"] = {
399651,
},
["[DNT] Mid-quest Clan Removal"] = {
399652,
},
["Alles voller Farbe!"] = {
399654,
},
["Körperliche Schockwelle"] = {
399655,
},
["Schattenlavasalve"] = {
399656,
},
["Deftige Grollhufrippchen"] = {
399657,
},
["Consume Pollen [DNT]"] = {
399659,
},
["[DNT] Cancel Deep Sniff"] = {
399660,
},
["Gegrilltes Talbuksteak"] = {
399661,
},
["Schattenlavageysir"] = {
399662,
399663,
399664,
},
["Bee Pollen Accept Aura [DNT]"] = {
399665,
},
["Schützende Verzauberung"] = {
399666,
},
["Oasenflusskrebsschwänze"] = {
399667,
},
["Chimaerokkoteletts mit Käse"] = {
399669,
},
["Ebenenschreiterkeulen"] = {
399670,
},
["Gerösteter Eber"] = {
399671,
},
["Morqutgleiter"] = {
399675,
},
["Schattenlavanova"] = {
399678,
},
["Seelentausch: Einhauchen"] = {
399685,
},
["Abgefülltes Magma"] = {
399687,
399688,
399689,
},
["[DNT]Slime Trail"] = {
399694,
},
["Fischfutter werfen"] = {
399695,
399700,
},
["Olie werden"] = {
399696,
399697,
},
["Piekfeines malerisches Antlitz"] = {
399705,
},
["[DNT] Conversation - Q0 Accept"] = {
399706,
},
["Abstimmung der Zauberverschworenen"] = {
399707,
},
["Sturmverschmolzener Salamanther"] = {
399708,
},
["Arkaner Mahlstrom"] = {
399719,
},
["Fehlgeschlagene Elementarbindung"] = {
399720,
},
["Azurbombardement"] = {
399721,
399722,
399739,
},
["[DNT] Summon Healing Wing"] = {
399727,
399728,
},
["Tradition des Löwen"] = {
399729,
399730,
399731,
399752,
},
["Tradition Draenors"] = {
399732,
399734,
399735,
399753,
},
["Timeline Scene  (DNT)"] = {
399733,
399751,
399775,
400046,
403847,
},
["Event if LQ07 Q01/02 Both Accepted [DNT]"] = {
399736,
},
["Teleport in die Archive"] = {
399740,
},
["[DNT] Summon Tank Wing"] = {
399741,
399742,
},
["Raumkrümmungskristall beschwören"] = {
399744,
},
["Verstärkung heranwarpen"] = {
399746,
399750,
},
["(DNT) Rolie Molie Olie: Override Spells"] = {
399747,
},
["Enter Scenario (DNT)"] = {
399749,
404055,
1239275,
1241231,
1248013,
},
["[DNT] Summon Red Dracthyr"] = {
399754,
399755,
},
["[DNT] Summon Blue Dracthyr"] = {
399756,
},
["Begleitet von Alexstrasza."] = {
399760,
},
["Schneckensprung!"] = {
399761,
},
["Zurückgehalten"] = {
399763,
1297785,
},
["Vulkanblüte"] = {
399765,
},
["Get Brew Ingredients Herbs [DNT]"] = {
399766,
},
["Get Brew Ingredients Lichen [DNT]"] = {
399767,
},
["Get Brew Ingredients Meat [DNT]"] = {
399768,
},
["[DNT] Fire Enchant Visual"] = {
399769,
},
["Schneckenpfütze beschwören"] = {
399771,
},
["Schleimpfütze beschwören"] = {
399772,
399776,
},
["Irritiert"] = {
399777,
441848,
442034,
},
["Event if LQ07 Q01/02 Both Completed [DNT]"] = {
399778,
},
["[DNT] Boss Channel Knockback"] = {
399788,
},
["Portal Capture [DNT]"] = {
399934,
401332,
401333,
401334,
401682,
401686,
401694,
},
["Ride Vehicle - Break on Combat"] = {
399939,
},
["[DNT] Ping All Summons"] = {
399945,
},
["Interact Alpha [DNT]"] = {
399946,
},
["Totemflammen"] = {
399947,
411632,
},
["Captured Event [DNT]"] = {
399952,
},
["Dummy Despawn Aura [DNT]"] = {
399957,
},
["Dummy Despawn Aura Remove - Seis [DNT]"] = {
399958,
},
["Dummy Despawn Aura Remove - Modor [DNT]"] = {
399959,
},
["flag credits [dnt]"] = {
399964,
},
["Fischkorb"] = {
399970,
400013,
410942,
},
["[DNT] First Rebel Conversation"] = {
399971,
},
["[DNT] Second Rebel Conversation"] = {
399972,
},
["[DNT] Third Rebel Conversation"] = {
399973,
},
["[DNT] Fourth Rebel Conversation"] = {
399974,
},
["[DNT] Fifth Rebel Conversation"] = {
399975,
},
["[DNT] Vehicle tells Climber to Abandon"] = {
399982,
},
["Flammenruferritual"] = {
399987,
},
["Summon Slime Game Object (DNT)"] = {
399988,
},
["[DNT] Complete Clean-up"] = {
399993,
},
["Energetisierende Flamme"] = {
400006,
},
["Von Fisch betäubt"] = {
400007,
},
["Ursol's Wisdom [DNT]"] = {
400008,
},
["Schneller graben"] = {
400020,
},
["Tiefer graben"] = {
400025,
411041,
},
["Medaillon des blutroten Kämpfers"] = {
400026,
},
["Inbrunstinsigne des blutroten Kämpfers"] = {
400027,
},
["Emblem des blutroten Kämpfers"] = {
400028,
},
["Senegos Goodbye (DNT)"] = {
400047,
},
["Winterbräukostprobe"] = {
400049,
},
["Bee Aggro Ping [DNT]"] = {
400051,
439529,
},
["Dissonanter Stoß"] = {
400052,
},
["Schleier des Stolzes"] = {
400053,
},
["Kosmische Schnelligkeit"] = {
400059,
},
["Federkiele sammeln"] = {
400061,
},
["Kristallines Pulver"] = {
400063,
},
["Channel: Arcane to Target AoE [DNT]"] = {
400064,
},
["Schlafstaub"] = {
400066,
},
["[DNT] Skull Cosmetic Aura"] = {
400072,
},
["Wütende Klingen"] = {
400073,
400206,
},
["[DNT] Ping Whelp"] = {
400074,
},
["[DNT] Kill Credit: Habitat pieces"] = {
400075,
400309,
},
["[DNT] Hozen Pirate Cosmetic Aura"] = {
400076,
},
["Diplomatisches Ergebnis"] = {
400087,
},
["(DNT) Rolie Molie Olie: Cancel Everything"] = {
400088,
},
["Shaohaos Lektionen"] = {
400089,
},
["Lektion des Zweifels"] = {
400097,
},
["Bereich von Geruchsspur 1 füllen"] = {
400098,
},
["Lektion der Verzweiflung"] = {
400100,
400116,
400117,
},
["Lektion der Angst"] = {
400103,
},
["Lektion des Zorns"] = {
400106,
400145,
400146,
},
["Diplomatie erfolgreich: Möglicher Frieden"] = {
400107,
},
["Diplomatie scheitert: Kampf bis zum bitteren Ende"] = {
400108,
},
["[DNT] Emote - Meditate Mists"] = {
400109,
},
["Für die Schwarmlosen"] = {
400110,
},
["Teleport to Theramore and kill credit [DNT]"] = {
400114,
},
["Diplomatische Diskussion"] = {
400115,
},
["Elementarer Wutanfall"] = {
400120,
},
["Wut der Schnecken!"] = {
400121,
},
["10.0.5 - Generic - Storm - Weapon Enchant - High"] = {
400122,
},
["[DNT] Silverpine"] = {
400123,
},
["Waldwanderung"] = {
400126,
400129,
},
["Myrrit absetzen"] = {
400130,
},
["Schnüffeln"] = {
400131,
411068,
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
["Myrrit tragen"] = {
400133,
},
["Flügelschredder"] = {
400135,
400138,
400144,
400159,
400161,
},
["[DNT] Storm Clickable Medium - Water"] = {
400136,
},
["Niffenfreund"] = {
400137,
},
["Unaufhörlicher Sturm"] = {
400140,
},
["[DNT] Cleanup Action: Despawn Clones"] = {
400147,
},
["[DNT] Storm Clickable Medium - Fire"] = {
400148,
},
["[DNT] Storm Clickable Medium - Earth"] = {
400149,
},
["[DNT] Storm Clickable Medium - Air"] = {
400150,
},
["Teleport - return to quest start [DNT]"] = {
400152,
},
["[DNT] Dig - Activate Objects"] = {
400156,
},
["Wildes Plündern"] = {
400157,
400162,
400164,
400172,
400173,
400230,
400234,
400436,
400940,
400942,
400945,
},
["Epochenblitz"] = {
400165,
1254720,
1254721,
},
["Give Rep [DNT]"] = {
400166,
},
["[DNT] Summon Treasure Chest (LQM)"] = {
400168,
},
["[DNT] Collect Debris Kill Credit"] = {
400175,
},
["[DNT] Place Niffen"] = {
400176,
},
["Unbeständige Magmakugel"] = {
400177,
400179,
400186,
400245,
400246,
400247,
},
["Ätzende Salve"] = {
400180,
413606,
413607,
},
["[DNT] Follow - Summon"] = {
400182,
},
["Mit Rupert umherstreifen"] = {
400189,
400302,
},
["[DNT] Push Keys"] = {
400195,
},
["Halluzination der Furcht"] = {
400196,
},
["[DNT] Drop Totem"] = {
400199,
},
["Überwältigender Abschluss"] = {
400205,
},
["Ursoc's Strength [DNT]"] = {
400217,
},
["Eiserne Dornen"] = {
400222,
400223,
},
["Any Artifact Collected [DNT]"] = {
400229,
},
["[DNT] Elemental Full of Snakes"] = {
400231,
},
["Create Orb Artifact [DNT]"] = {
400235,
},
["[DNT] Ebyssian Guardian"] = {
400236,
400238,
400503,
400504,
400780,
400782,
400907,
400910,
400988,
400989,
401036,
401037,
401062,
401063,
},
["Create Titan Artifact [DNT]"] = {
400237,
},
["Mit Rupert wieder umherstreifen"] = {
400242,
401251,
409023,
409079,
409080,
409081,
},
["Plätten"] = {
400254,
},
["ClearAllDebuffs"] = {
400259,
},
["Drakonisches Unterdrückungspulver"] = {
400270,
400336,
},
["Mondlose Nacht"] = {
400278,
400360,
},
["Schlackerüstung"] = {
400279,
414815,
414816,
},
["[DNT] Release Snake Missile"] = {
400281,
},
["[DNT] Summon Relocated Watersnakes"] = {
400282,
},
["Schmerz wegbrennen"] = {
400283,
400284,
400286,
},
["Frost Channel with small blue fireballs [DNT]"] = {
400285,
},
["Dozentaurs unendliche Weisheit"] = {
400287,
},
["Zeit für Prügel"] = {
400289,
},
["Wasserschlange einsammeln"] = {
400293,
},
["[DNT] Collect Watersnake"] = {
400294,
},
["Mod Speed Flight Bonus - Increase [DNT]"] = {
400297,
},
["A Room without a View [DNT]"] = {
400298,
},
["[DNT] Alexstrasza and Belaphon Conversation Credit"] = {
400299,
},
["Knochenbumerang"] = {
400300,
400348,
400349,
400350,
400354,
403173,
403174,
403175,
403176,
403177,
403178,
},
["Mit Rupert umherstreifen: Ankunft"] = {
400304,
},
["Sprache: Furbolg"] = {
400307,
},
["Sicht des Drachentöters"] = {
400308,
408167,
408173,
},
["RP Party Timeline Scene [DNT]"] = {
400311,
417311,
},
["Kristallstimmgabel"] = {
400312,
400812,
},
["Beutel funkelnder Gewürze"] = {
400319,
400807,
},
["Verstärkter Schwingungsstein"] = {
400323,
},
["Scheue quakende Krabbe"] = {
400325,
},
["Leuchtendes Kristalllesezeichen"] = {
400327,
400809,
},
["Verstärktes makelloses Leder"] = {
400328,
400814,
},
["Orcisches Gebräu"] = {
400329,
},
["Erweckte Lawine"] = {
400330,
400333,
400342,
},
["Stachelfallen"] = {
400334,
400335,
400344,
},
["[DNT] Djaradin Elder Energy Controller"] = {
400341,
},
["10.1 Ch.2 - Kill Credit Conversation - opening conversation"] = {
400343,
},
["Eigenschaftenbaum öffnen"] = {
400345,
400346,
400365,
400366,
},
["Eigenschaftenkonfiguration erstellen"] = {
400347,
413203,
413218,
467301,
1213236,
1224708,
1248638,
1248719,
1248722,
1298481,
},
["Inaktiver Lebensblütensamen"] = {
400351,
},
["Teleport to Winterspring and kill credit [DNT]"] = {
400352,
},
["Arkane Bannrune"] = {
400353,
400811,
},
["Schwelenden Hund beschwören"] = {
400356,
432691,
},
["Uralter zeremonieller Dreizack"] = {
400357,
400808,
},
["Knochenschmettern"] = {
400358,
400362,
400371,
},
["Gnomischer Sprachkasten"] = {
400359,
400810,
},
["Despawn Stormlings"] = {
400361,
},
["Amalgamiertes Kraftband"] = {
400364,
},
["Schneeballtest"] = {
400369,
},
["Schutz des Steins"] = {
400372,
400373,
400374,
400375,
400376,
400378,
400443,
},
["Chronologisch neu verteilte Verpflegung"] = {
400379,
},
["Schutz des Sturms"] = {
400380,
},
["Positionsversetzer"] = {
400383,
400384,
400419,
400425,
400434,
},
["Bekämpft mich!"] = {
400385,
426561,
},
["Rasiermesserscharfer Tierknochen"] = {
400388,
},
["[DNT] Raszageth - Corpse Transfer to Earth Platform"] = {
400389,
},
["[DNT] Elemental Release Snakes"] = {
400390,
},
["Traditioneller Morqutdrachen"] = {
400391,
400815,
},
["Voraxians Bollwerk"] = {
400396,
},
["Schriftrollensiegel brechen"] = {
400399,
400401,
400402,
400403,
},
["[DNT] Shaw Vanessa Stay awhile"] = {
400404,
},
["[DNT] Chat Bubble"] = {
400406,
435993,
435995,
443188,
470449,
1225777,
},
["Verwüstungseruption"] = {
400407,
400411,
401198,
},
["[DNT] Ping Vanessa"] = {
400408,
},
["[DNT] Shaw Vanessa Stay awhile START PING"] = {
400410,
400412,
400415,
},
["[DNT] Surigosa - Visage Transform"] = {
400414,
},
["Voraxians wachsames Auge"] = {
400416,
400423,
405024,
},
["[DNT] Wallclimb VFX"] = {
400418,
},
["[DNT] Growth Area"] = {
400421,
},
["Geistwachstum"] = {
400422,
},
["Positionsversetzung"] = {
400424,
408285,
},
["Höllenstrahl"] = {
400430,
400431,
400432,
402547,
404813,
},
["Drachenreiterrennen"] = {
400433,
},
["Wild Scavenging Aura [DNT]"] = {
400437,
},
["Wasserwaffe"] = {
400438,
},
["Durchnässtes Plündern"] = {
400440,
400444,
400446,
406187,
406189,
406191,
406193,
406195,
406197,
406199,
},
["Erhitztes Plündern"] = {
400442,
400445,
400447,
406188,
406190,
406192,
406194,
406196,
406198,
406200,
},
["Experimentelles Portal"] = {
400448,
400451,
},
["[DNT] Call Climbers Center"] = {
400452,
409325,
},
["Schneeballtransportmitteltest"] = {
400457,
400458,
},
["Jähzorn der Winde"] = {
400460,
},
["Titanischer Jähzorn"] = {
400462,
},
["Zuschauen beenden"] = {
400464,
},
["Gegenstandsgürtelverzauberung: Ellbogenfreiheit"] = {
400465,
},
["Scharfe Suppenbombe"] = {
400466,
400467,
},
["Durak beschwören"] = {
400469,
400470,
},
["[DNT] Out of Bounds"] = {
400471,
1279405,
1280120,
1282447,
1286574,
},
["Taktisches Nachladen"] = {
400472,
473522,
1301406,
},
["Lava Visual"] = {
400476,
},
["Elemental Empowerment [DNT]"] = {
400479,
},
["Steinzerschmetterndes Spalten"] = {
400481,
400482,
},
["[NYI] Start With Gold"] = {
400485,
},
["Geschmolzener Ofen"] = {
400486,
400487,
400488,
400490,
462950,
462969,
462971,
463143,
469813,
},
["Ruf des Drachentöters"] = {
400492,
},
["Gleiter reiten"] = {
400494,
400496,
},
["[DNT] Ride Taxi Drake"] = {
400495,
},
["[DNT] Sabellian Guardian"] = {
400505,
400506,
400779,
400781,
400909,
400912,
401038,
401040,
},
["[DNT] Windburst Missiles"] = {
400507,
400508,
400509,
400510,
},
["Wither Will"] = {
400511,
},
["Unglaubliche Hitze"] = {
400512,
400514,
404372,
},
["Maintain Summon - Sindragosa [DNT]"] = {
400520,
400521,
400522,
},
["Schreiten der Winde"] = {
400523,
},
["Kartenüberschreibung"] = {
400526,
400527,
},
["Spitzenreiter bei Siegen"] = {
400530,
},
["Fluss des Waldes"] = {
400531,
470581,
},
["[DNT] Ping Birds G03"] = {
400532,
400548,
},
["Wilde Synthese"] = {
400533,
400534,
422381,
},
["[DNT] Cutscene"] = {
400535,
467533,
467535,
},
["[DNT] Play Movie"] = {
400536,
427377,
1243091,
},
["Reinigender Trank"] = {
400537,
400538,
},
["[DNT] Ping Birds G01"] = {
400546,
427902,
},
["Drachenrüstung"] = {
400549,
},
["Expeditionsnotizen der Splitterflammen"] = {
400550,
},
["Summon Vile Spirits Visual Periodic [DNT]"] = {
400556,
},
["Permanent Feign Death ( Small Dark Blood Pool, no anim)"] = {
400557,
442423,
442425,
442426,
},
["Höhlentauchen!"] = {
400561,
401153,
401154,
401155,
401409,
401410,
401411,
401412,
401414,
},
["Eon Dummy [DNT]"] = {
400564,
},
["Höhlentauchen: Rückkehr!"] = {
400565,
},
["Selbstwurzelung mit Verzögerung"] = {
400566,
410982,
},
["Wärmequelle"] = {
400568,
},
["Event Trigger [DNT]"] = {
400570,
},
["Incense Burner Interacted [DNT]"] = {
400581,
},
["Ungezügelte Beschwörung"] = {
400583,
400584,
400607,
400611,
400612,
},
["Ritual VFX [DNT]"] = {
400590,
},
["[DNT] Elemental Summons in Area Trigger"] = {
400591,
},
["[DNT] Sawing"] = {
400595,
},
["[DNT] Map Marker"] = {
400596,
},
["Ewige Vernichtung"] = {
400597,
401463,
401482,
},
["[DNT] Teleport Race 001"] = {
400599,
},
["[DNT] Teleport Race 002"] = {
400600,
},
["[DNT] Teleport Race 003"] = {
400601,
},
["[DNT] Teleport Race 004"] = {
400602,
},
["[DNT] Teleport Race 005"] = {
400604,
},
["Dragonwhelp Carry Cheese [DNT]"] = {
400617,
},
["[DNT]Room Center Area Trigger"] = {
400627,
},
["[DNT]Room Conduit 1 Area Trigger"] = {
400628,
},
["Geist des Ochsen"] = {
400629,
},
["Meeresvorherrschaft"] = {
400631,
400633,
400664,
400793,
},
["Neuland beginnen"] = {
400637,
},
["Neuland verlassen"] = {
400638,
},
["Neuland abschließen"] = {
400639,
},
["Separationsschlag"] = {
400641,
408239,
408242,
},
["Schwurstein anzapfen"] = {
400642,
402070,
408768,
408782,
410245,
},
["[DNT] Get Ingredients"] = {
400648,
},
["Funke von Tyr"] = {
400649,
400679,
400680,
400681,
400683,
},
["Spawn In Visual [DNT]"] = {
400652,
},
["Grant 375 Artisan's Consortium Rep (DNT)"] = {
400654,
},
["Grant 125 Artisan's Consortium Rep (DNT)"] = {
400658,
},
["Grant 250 Artisan's Consortium Rep (DNT)"] = {
400660,
},
["Grant 500 Artisan's Consortium Rep (DNT)"] = {
400661,
},
["Peinigerwurf"] = {
400662,
400663,
},
["Schiftung erschaffen"] = {
400673,
421765,
1270705,
},
["Gewölbe betreten"] = {
400675,
400689,
},
["[DNT] Tied"] = {
400677,
},
["Regen der Verheerung"] = {
400685,
400687,
400688,
458780,
458781,
458782,
458784,
458785,
},
["[DNT]Missing Incense Ghost Aura"] = {
400694,
},
["Gepfefferter Kugelfisch"] = {
400695,
400701,
400703,
},
["Schattenentflammt"] = {
400697,
400753,
407867,
},
["Gaunahs Allzweck-Verzierungspulver"] = {
400698,
463429,
},
["[DNT] VanCleef's Elixir of Speed"] = {
400699,
},
["In Shaws Nähe in Westfall"] = {
400702,
},
["[DNT] Storm's Fury Event Completion"] = {
400704,
},
["[DNT] Grab Heat Source"] = {
400705,
},
["[DNT] Mark of Wind"] = {
400706,
},
["[DNT] Mark of Lightning"] = {
400707,
},
["Magmastrom"] = {
400712,
400713,
400714,
},
["Schneewolke"] = {
400716,
},
["KI-Bedarf: Freunde angreifen"] = {
400717,
},
["(DNT) Teleport to Zaralek Cavern"] = {
400718,
},
["(DNT) Falling"] = {
400720,
},
["Waffen der Schuppe"] = {
400722,
},
["Raketenschredder 9001"] = {
400733,
},
["[DNT] Fire Orb + Rocks Spinning"] = {
400738,
},
["Schnecken einfangen"] = {
400739,
},
["[DNT]Cancel Snail Lasso Override Aura"] = {
400740,
},
["[DNT] WQ Suppression"] = {
400742,
},
["Tüfteleisicherung"] = {
400743,
},
["[DNT] Begin Blubberwall's Charge!"] = {
400749,
400754,
},
["[DNT] In Imbu"] = {
400750,
},
["[DNT] Refresh Antidote"] = {
400755,
},
["Schuhsturm"] = {
400757,
404851,
404890,
404891,
404892,
404894,
},
["Schuhmerang aufheben"] = {
400759,
},
["[DNT] Send Blue Crystal"] = {
400760,
},
["KCtP: Skip Funeral [DNT]"] = {
400765,
},
["KCtP: Lighting Pyre 1 [DNT]"] = {
400766,
},
["KCtP: Speak to Baine [DNT]"] = {
400767,
},
["Belebte Reichtümer"] = {
400770,
400771,
400772,
},
["Unvergänglicher Schwur"] = {
400773,
},
["[DNT]Room Conduit 2 Area Trigger"] = {
400774,
},
["[DNT]Room Conduit 3 Area Trigger"] = {
400775,
},
["[DNT]Room Conduit 4 Area Trigger"] = {
400776,
},
["Präziser Arterienschnitt"] = {
400783,
},
["Keep Funeral Active [DNT]"] = {
400784,
1281585,
},
["Aberrus Eingang RP Gespräch Szene 1"] = {
400785,
},
["[DNT] Spawn Spirits Event"] = {
400786,
400787,
},
["Obsidianverderbnis"] = {
400790,
},
["[DNT] Conversation - Ancestor Spirits"] = {
400791,
},
["Erschienene Geister"] = {
400792,
},
["KI-Zauber: Kalecgos öffnet ein Portal"] = {
400794,
},
["Unvollendeter Steingolem"] = {
400797,
400798,
400799,
},
["Portal zur Zaralekhöhle"] = {
400802,
411122,
},
["Forsche Schritte"] = {
400804,
},
["Zeitreibung"] = {
400813,
},
["Funeral Pyre Fire VFX [DNT]"] = {
400817,
},
["Entropische Störung"] = {
400818,
400819,
400824,
},
["[DNT] Summon Toxic Watersnakes"] = {
400821,
},
["Totemwurf"] = {
400823,
},
["Drachengestalt von Voraxian"] = {
400825,
},
["Kerne werfen"] = {
400826,
400827,
},
["KCtP: Lighting Pyre 2 [DNT]"] = {
400830,
},
["[DNT] Totem Activated"] = {
400831,
},
["Kosmetischer Wurf"] = {
400832,
},
["KCtP: Lighting Pyre 3 [DNT]"] = {
400833,
},
["KCtP: Lighting Pyre 4 [DNT]"] = {
400834,
},
["[DNT] Emberthal Scouts Kill Credit"] = {
400837,
},
["Seuchenerfüllt"] = {
400838,
404734,
},
["Wildfeuerwaffe"] = {
400842,
400843,
400844,
400845,
400846,
},
["Wallende Lava"] = {
400848,
400858,
400859,
400860,
428388,
},
["Flammenruferstrahl"] = {
400850,
},
["Full [DNT]"] = {
400851,
},
["Ebyssian helfen"] = {
400855,
400856,
400861,
},
["Bunny Cosmetic [DNT]"] = {
400862,
},
["Ebyssian Visual [DNT]"] = {
400863,
},
["Nebenquests"] = {
400865,
},
["Heftiges Niesen"] = {
400866,
400939,
400944,
400952,
},
["[NYI] Rerroller"] = {
400867,
},
["Gerätschaftenmeister"] = {
400868,
},
["[NYI] Resurrection Health Increase"] = {
400870,
},
["[DNT] Near Pringly"] = {
400871,
},
["Wasserschlangen freilassen"] = {
400872,
400873,
},
["[NYI] Potion Cooldown Reduction"] = {
400874,
},
["Azurschutz"] = {
400875,
},
["Brechender Biss"] = {
400877,
},
["[NYI] Offensive Spell Slot"] = {
400880,
},
["[NYI] Utility Spell Slot"] = {
400881,
},
["Blubbernde Schattenlava"] = {
400882,
400884,
400886,
},
["Aggressivität entflammen"] = {
400883,
400936,
},
["[DNT] Living Bomb"] = {
400888,
},
["Totems des Scharfsehers"] = {
400890,
},
["Kraftstrotzend"] = {
400893,
},
["Blase anheben"] = {
400895,
},
["Gezeitenaufruhr"] = {
400896,
400906,
},
["Schwebende Blasen"] = {
400898,
},
["Verweilende Blase"] = {
400900,
447024,
},
["[DNT] Whelp Race Clean Up"] = {
400904,
},
["Erstickende Gischt"] = {
400908,
400946,
400947,
},
["Ich kriege dich schon noch!"] = {
400911,
400914,
},
["Silberne Taschenuhr"] = {
400913,
},
["Geliehener Trank der Unsichtbarkeit"] = {
400915,
},
["[DNT] Return To Daycare"] = {
400917,
},
["Glückliche Einsicht"] = {
400919,
},
["Signet des Schatzjägers"] = {
400923,
},
["Blutrünstiger Gladiator"] = {
400924,
},
["Mechanischer Verstand"] = {
400925,
},
["Arsenalaufwertung"] = {
400927,
},
["Abklingender Schatten"] = {
400930,
},
["Strahlung entziehen"] = {
400937,
},
["Zackenschlitzen"] = {
400941,
},
["Death Message [DNT]"] = {
400949,
},
["Lavasperrfeuer"] = {
400953,
400954,
},
["Chaosgreifkette der Zaqali"] = {
400955,
},
["Aufspießende Greifkette"] = {
400956,
406558,
},
["Gewaltsamer Einschlag"] = {
400959,
},
["Instabiles Verbrennen"] = {
400960,
400964,
},
["Robuste Schreckensplatte"] = {
400962,
},
["[DNT] Titan Radiation"] = {
400967,
},
["Schild der Erde"] = {
400969,
},
["Schwefelschläge"] = {
400971,
},
["Attack [DNT]"] = {
400973,
400983,
406769,
409172,
409189,
},
["Geschmolzene Agonie"] = {
400974,
},
["Schimmernde Mondbestie"] = {
400976,
},
["Knockdown [DNT]"] = {
400981,
},
["Stab zerstören"] = {
400984,
},
["Entzogene Energie"] = {
400985,
},
["Höllenstahlpanzerung"] = {
400986,
411919,
411920,
411922,
},
["Elementarprojektion beschwören"] = {
400987,
},
["Ausbrechende Spur"] = {
400991,
400992,
400993,
},
["Rennen beenden"] = {
400997,
1285882,
},
["Spear [DNT]"] = {
400998,
},
["[DNT] Whelp Race Complete"] = {
401000,
},
["Verzerrtes Geheimnis"] = {
401003,
},
["[DNT] Whelp Race Fireworks"] = {
401008,
},
["[DNT] World - Generic Camera Pan - With UI"] = {
401009,
},
["[DNT] Elemental Projection Visual Effects"] = {
401011,
},
["Welle 3"] = {
401016,
},
["Verhängnisvoller Stoß"] = {
401022,
401998,
406222,
410848,
412277,
},
["Changing Anims [DNT]"] = {
401023,
},
["Geheilte Bande"] = {
401026,
},
["Heilende Bande"] = {
401027,
},
["Baines Gerechtigkeit"] = {
401029,
413972,
},
["Help [DNT]"] = {
401031,
},
["Hastige Schüsse"] = {
401033,
1277571,
},
["Ensemble: Staubteufelrüstung"] = {
401039,
},
["Ensemble: Zyklonschlachtrüstung"] = {
401041,
},
["Ensemble: Wolkenbruchornat"] = {
401042,
},
["Wundersame Erholung"] = {
401043,
440674,
459151,
},
["Ensemble: Feuersturmrüstung"] = {
401044,
},
["Feier!"] = {
401050,
},
["Fire Stalker Visual - Small [DNT]"] = {
401052,
414769,
},
["Teleport to Questgiver [DNT]"] = {
401053,
},
["Fire Stalker Visual - Medium [DNT]"] = {
401054,
414772,
},
["Fire Stalker Visual - Large [DNT]"] = {
401055,
},
["[DNT] Minor Energy Visual"] = {
401056,
},
["[DNT] Major Energy Visual"] = {
401057,
},
["Geringe Energie"] = {
401058,
},
["Erhebliche Energie"] = {
401059,
},
["Auge des Spähers"] = {
401060,
},
["Faustkämpfer"] = {
401061,
},
["Ping Guardian [DNT]"] = {
401070,
},
["Ebyssian Mana [DNT]"] = {
401073,
},
["Annäherungsalarm-o-Bot 3000"] = {
401075,
},
["Cancel Guardian [DNT]"] = {
401076,
1214071,
},
["Erkennung"] = {
401077,
1261946,
},
["Bedrohung erkannt"] = {
401078,
},
["Wasserwächter"] = {
401081,
401082,
401083,
},
["Reflektierender Arkanschutz"] = {
401090,
401091,
},
["Steinzersetzer"] = {
401093,
401094,
401196,
},
["Schattenflammenvortex"] = {
401096,
401098,
},
["Finsteres Geflüster"] = {
401097,
402747,
402750,
402762,
402763,
402765,
403585,
403588,
410827,
},
["Sturmüberladung"] = {
401100,
443772,
443796,
443834,
1249380,
1289078,
1316422,
1316423,
},
["Schattenlava speien"] = {
401105,
401106,
401107,
401109,
},
["Phönixansturm"] = {
401108,
405876,
407681,
},
["[DNT] Kat Test Spell"] = {
401111,
444444,
},
["Quälender Biss"] = {
401113,
},
["[DNT] Progress Selector"] = {
401114,
401221,
},
["[DNT] Summon Murlocs"] = {
401115,
},
["Kill Credit: Major Pylon"] = {
401117,
},
["Schleimer beschwören"] = {
401118,
1275699,
},
["Lodernder Speer"] = {
401119,
401400,
401401,
401407,
401452,
405686,
405835,
405849,
409749,
427290,
427294,
427318,
427321,
},
["[DNT] Snail Mount Speed 1"] = {
401120,
1279235,
},
["[DNT] Summon Enemies Objective 2"] = {
401121,
},
["Wilder Klingensturm"] = {
401123,
401336,
401337,
},
["Eifernde Hinrichtung"] = {
401124,
404271,
404277,
404301,
408659,
},
["Verderbte Tiere"] = {
401125,
409161,
},
["Wilder Verrat"] = {
401126,
},
["Verzweifelter Schrei"] = {
401127,
404520,
404565,
1290984,
},
["Wilder Griff"] = {
401128,
},
["Totem des Schattenelementars"] = {
401129,
402814,
409149,
},
["Geister, Wasser und Verfall"] = {
401132,
404788,
404801,
404808,
404809,
404814,
404827,
409121,
},
["Chaostanz"] = {
401134,
405284,
405285,
},
["Wilder Atem"] = {
401135,
404402,
404428,
404429,
404430,
},
["Uraltes Eis"] = {
401136,
},
["[DNT] Snail Mount Speed 2"] = {
401137,
1279237,
},
["[DNT] Snail Mount Speed 3"] = {
401138,
1279238,
},
["[DNT] Snail Mount Speed 4"] = {
401139,
1279239,
},
["[DNT] Summon Snakes"] = {
401141,
},
["Aktives Portal"] = {
401144,
},
["Ein Weilchen bleiben und Gespräch beginnen"] = {
401146,
},
["Erstickende Erde"] = {
401147,
401156,
401160,
401175,
403289,
406861,
},
["[DNT] - Summon Big Fish"] = {
401151,
},
["Schildhand des bronzenen LT-Drakoniden"] = {
401157,
},
["Titanenmatrix beschwören"] = {
401158,
},
["[DNT] Snail Yeah"] = {
401159,
},
["Toxinsperrfeuer"] = {
401161,
401162,
401163,
1273011,
1316807,
1316808,
},
["Schuppenkommandant Sarkareth"] = {
401164,
},
["Bekannte Gesichter"] = {
401172,
405279,
407504,
419340,
419364,
},
["[DNT] Elemental Snakes Check"] = {
401174,
},
["Blaues Licht"] = {
401177,
1282436,
},
["Leerenmarkiert"] = {
401179,
401180,
1280015,
1280016,
1280023,
1280024,
1282399,
},
["Rashoks geschmolzenes Herz"] = {
401183,
402314,
426908,
},
["Geschmolzenes Strahlen"] = {
401186,
409898,
},
["Geschmolzener Überlauf"] = {
401187,
},
["Cancel Quaking on Self"] = {
401188,
},
["Fyrakkereignis: Ebenen von Ohn'ahra"] = {
401189,
401225,
},
["Leerenwächter"] = {
401190,
},
["Zornwindvortex"] = {
401191,
401194,
},
["[DNT] Whelp Daycare - Whelp Racing - Launch Boost - Black"] = {
401195,
},
["Drachenfeuerbombenspender"] = {
401201,
401208,
408667,
408671,
408675,
408682,
408694,
},
["Stachelpanzerschale"] = {
401209,
},
["Despawn Summoned Vehicle and Cancel Auras [DNT]"] = {
401210,
},
["Kristallene Reflexion"] = {
401211,
401212,
},
["Leere zwischen den Sternen"] = {
401215,
405833,
410667,
},
["Kräftigendes Räucherwerk"] = {
401216,
},
["Anomaler Schrott"] = {
401220,
},
["Überkomplizierte Donnerbüchse"] = {
401222,
},
["[DNT] Objective 1"] = {
401224,
},
["Anomale Flammen"] = {
401228,
},
["Zorneskraft von Fyrakk"] = {
401229,
401234,
403034,
405227,
405231,
},
["Anomale Beweglichkeit"] = {
401230,
},
["[DNT] Cameo Event Credit"] = {
401231,
},
["Kauf-o-Mat"] = {
401235,
},
["Windender Schutz"] = {
401238,
},
["Schutz des gesichtslosen Zornes"] = {
401239,
},
["Goldener Schlamm"] = {
401240,
},
["Geschmolzener Schwung"] = {
401241,
},
["Pulsierende Verderbnis"] = {
401245,
401250,
},
["Triefendes Gold"] = {
401246,
},
["Keine Ahnung"] = {
401247,
},
["Titanischer Schlag"] = {
401248,
410240,
417339,
},
["Conversation: Ch05 Q02 Start [DNT]"] = {
401252,
},
["Donnerndes Banner der Aspekte"] = {
401253,
401262,
},
["Windender Zorn"] = {
401257,
},
["Schwerer Knüppel"] = {
401258,
408873,
},
["Felsbremse"] = {
401260,
},
["Irdener Wille"] = {
401261,
},
["Experimentelle Formel"] = {
401265,
},
["Blitz erscheint"] = {
401266,
},
["Verderbte Beschwörung"] = {
401268,
409160,
},
["Ebyssian Transform: Visage to Dragon [DNT]"] = {
401269,
401276,
},
["Eintopf mit Würmern und Knollen"] = {
401270,
},
["Schnelligkeit der Winterpelze"] = {
401271,
},
["Stärke der Brut"] = {
401272,
},
["Quest Accepted [DNT]"] = {
401273,
404037,
444314,
},
["Seltsame Mischung"] = {
401277,
1294242,
},
["Zum Absitzen gezwungen"] = {
401278,
},
["Widerliche Mischung"] = {
401281,
},
["Erodierte Zeitlinie"] = {
401282,
},
["[DNT] Barrier Visual"] = {
401283,
},
["[DNT] Start Conditioned Event - Wave 4"] = {
401284,
},
["Welle 4"] = {
401285,
},
["Ermächtigte Flamme"] = {
401287,
401288,
401290,
418216,
425606,
425610,
},
["Zeitlose Essenz"] = {
401291,
401298,
401302,
},
["Ebyssian Transform: Dragon -> Visage [DNT]"] = {
401294,
401295,
},
["Elementiumtaschenamboss"] = {
401303,
408513,
408534,
408535,
408536,
408537,
408538,
408539,
408540,
408584,
},
["Combobrecher!"] = {
401307,
},
["Konterheilung"] = {
401310,
401311,
},
["Höllenstahlgemetzel"] = {
401316,
401318,
401319,
401328,
401331,
401335,
},
["Zurückbringen"] = {
401317,
},
["Balliste übernehmen"] = {
401320,
},
["Blitzfeuerrevolver"] = {
401321,
},
["Cosmetic - Fish hits water Splash"] = {
401323,
},
["Leuchtfeuerecho"] = {
401324,
},
["Viperlinge ausbrüten"] = {
401341,
},
["Innere Dunkelheit"] = {
401344,
},
["Einäschernder Schlund"] = {
401348,
401501,
401507,
401509,
401522,
404755,
404776,
404846,
408955,
408966,
},
["Ballista Destroy Self [DNT]"] = {
401351,
},
["Verfluchtes Speien"] = {
401355,
},
["Brennbare Explosion"] = {
401362,
},
["Epochenbergung"] = {
401365,
411821,
416141,
416241,
416252,
},
["Experimentelles Drachenpack"] = {
401367,
401375,
},
["Dem Drachenschuppenteam anschließen"] = {
401369,
401371,
401372,
},
["Tiefe Klauen"] = {
401370,
},
["Geröstete Nüsse"] = {
401376,
},
["Balliste abfeuern"] = {
401379,
1227901,
},
["Lodernder Fokus"] = {
401381,
410789,
410791,
},
["Tyrannisierendes Heulen"] = {
401383,
401384,
401386,
},
["[DNT] Forbidden Memoire"] = {
401387,
},
["Fyrakk Approaching [DNT]"] = {
401388,
},
["Water [DNT]"] = {
401389,
401429,
401433,
401436,
},
["Gefäß des sengenden Schattens"] = {
401395,
},
["Earth [DNT]"] = {
401396,
401424,
401434,
401437,
},
["Roboterleuchten"] = {
401402,
401406,
},
["Kill Credit: Djaradin Barricade [DNT]"] = {
401408,
},
["Start Dig: Puzzle 23 [DNT]"] = {
401413,
410209,
},
["Portal KC Ping [DNT]"] = {
401415,
},
["Air [DNT]"] = {
401416,
401430,
401435,
401438,
},
["Ältestenleitung"] = {
401419,
411709,
},
["Sandstampfen"] = {
401420,
401421,
405813,
405817,
412907,
},
["Siechende Sandlache"] = {
401425,
401794,
412944,
418420,
},
["Spieler verbergen"] = {
401426,
},
["Gefräßige Schattenflamme"] = {
401428,
},
["[DNT]Conduit Energy WS Check"] = {
401439,
},
["Kill Credit: Djaradin Supplies [DNT]"] = {
401442,
},
["Pylongesundheit: Gering"] = {
401446,
},
["Obsidian Sentry Timing Aura"] = {
401453,
},
["Obsidianwachengeschütz"] = {
401454,
},
["Entstellte Erde"] = {
401456,
401480,
401796,
402830,
402902,
407731,
409241,
409488,
},
["Kill Credit: Extinguish Fire [DNT]"] = {
401457,
406797,
},
["Fire [DNT]"] = {
401458,
405593,
409330,
442441,
},
["Feuerwehr"] = {
401461,
406809,
},
["Schnellkonter"] = {
401464,
},
["Kreischender Flug"] = {
401468,
401469,
},
["Phiole der Flammen"] = {
401470,
401471,
},
["Pylongesundheit: Hoch"] = {
401478,
},
["Fire Fighting Cancel [DNT]"] = {
401479,
},
["Schneckenfängernetz"] = {
401485,
401486,
},
["Isolation"] = {
401493,
1259438,
1259440,
},
["[DNT] Cannot use Sacrifice"] = {
401494,
},
["Ratte"] = {
401497,
},
["Hartnäckiger Verteidiger"] = {
401498,
},
["Versengende Bombe"] = {
401500,
401527,
401528,
401531,
401598,
401603,
401621,
402165,
402171,
402172,
},
["Schwaches Licht"] = {
401503,
},
["Abgesucht"] = {
401505,
},
["Schattenflammenrisse"] = {
401510,
404431,
408743,
409223,
},
["Glitzernde chromatische Kugel"] = {
401513,
405620,
},
["Kill Credit: Primalist Portal [DNT]"] = {
401514,
},
["Chromatische Resonanz"] = {
401515,
},
["Rubinresonanz"] = {
401516,
},
["Bronzeresonanz"] = {
401518,
},
["Azurresonanz"] = {
401519,
},
["Smaragdresonanz"] = {
401521,
},
["Kill Credit if LQ07 Q05 Artifacts have been checked [DNT]"] = {
401529,
},
["Fire Shield [DNT]"] = {
401530,
},
["Gegrillt"] = {
401533,
},
["Tauscht Stehen gegen Schlafen"] = {
401535,
},
["Vollkommen sichere Rakete"] = {
401537,
401538,
401564,
407854,
408778,
},
["Todesschwingeverwandlung"] = {
401539,
},
["Im Schnee eingegraben"] = {
401540,
},
["Schneehaufen"] = {
401541,
},
["[DNT] Abandon Quest - Let the Healing Begin"] = {
401542,
},
["Schmuckstück der Hakkari wiederherstellen"] = {
401544,
},
["Relikte eines vergangenen Reichs"] = {
401546,
},
["[DNT] Return to Book"] = {
401548,
},
["Überlebenspaket"] = {
401557,
},
["Zähler für getötete Kreaturen"] = {
401569,
},
["Zähler für getötete Controller"] = {
401571,
},
["Matschstinkerduft"] = {
401577,
},
["Wachsamer Geist"] = {
401584,
},
["Drakonische Vitalität"] = {
401614,
403267,
404576,
404577,
404637,
404638,
},
["Ersetzt mich"] = {
401626,
},
["Forschungsband"] = {
401637,
401782,
401783,
401784,
401786,
},
["Schlüssel für den Gyroschrauber"] = {
401654,
},
["Zeitfallen"] = {
401665,
401666,
405920,
405923,
406180,
406479,
406481,
407666,
},
["Zeitstasis"] = {
401667,
402618,
417544,
},
["Aufstiegsflattern"] = {
401671,
},
["Kohlenpfanne des Wahnsinns"] = {
401672,
401692,
},
["Fassrolle"] = {
401677,
},
["Windgeformter Stein"] = {
401678,
403071,
},
["Desintegriert"] = {
401718,
401801,
},
["Dem Wahnsinn erlegen"] = {
401721,
},
["Glyphe 'Ausgewählte Gleve'"] = {
401756,
408277,
},
["Auserwählte Gleve"] = {
401758,
},
["Gewuchtete Waffe"] = {
401772,
},
["Glyphe 'Gewuchtete Waffe'"] = {
401773,
408273,
},
["Dämonenschöpferbrut"] = {
401781,
},
["Nach oben schweben"] = {
401795,
1293119,
},
["Verderbender Schatten"] = {
401809,
401854,
406441,
406729,
407112,
},
["Glimmerwoge"] = {
401810,
401811,
401819,
401822,
403047,
},
["Vulkanischer Schild"] = {
401858,
401866,
401867,
402066,
},
["Gesplitterter Fels"] = {
401873,
401883,
},
["Montierbarer Stahlbeschlag"] = {
401887,
},
["Terrorklauen"] = {
401898,
404743,
404744,
406597,
406601,
},
["Wie ein Uhrwerk"] = {
401909,
},
["Begleiter"] = {
401935,
453809,
},
["Verlorener Freund"] = {
401938,
},
["Elastischer Schleim"] = {
401979,
401983,
401985,
402295,
407165,
},
["Ekelhafte Lotion"] = {
401989,
},
["Zauberaufwertung"] = {
402060,
},
["Rachsüchtige Forschung"] = {
402061,
},
["Befehl: Schutz"] = {
402086,
402088,
402089,
402095,
},
["Gebiet entdeckt"] = {
402110,
},
["Hallender Spalt"] = {
402115,
402116,
402117,
402127,
403272,
403288,
411369,
},
["Kopfplatte der Gurubashi"] = {
402118,
},
["Eingestürzte Erde"] = {
402120,
},
["Schnitzer der Gurubashi"] = {
402123,
},
["Piekser der Gurubashi"] = {
402125,
},
["Schleifer der Gurubashi"] = {
402126,
},
["Verhexer der Gurubashi"] = {
402128,
},
["Szepter der Verhexung"] = {
402129,
},
["Zermalmer der Gurubashi"] = {
402130,
},
["Heugabel des Mojowahnsinns"] = {
402131,
},
["Giftschnitter"] = {
402133,
},
["Blutbote"] = {
402134,
},
["Häscher des Blutfürsten"] = {
402135,
},
["Feurige Rache"] = {
402136,
},
["Kriegsklingen der Hakkari, wiedergeboren"] = {
402137,
},
["Schlitzer der Gurubashi"] = {
402138,
},
["Einfluss des Gedankensklaven"] = {
402139,
},
["Hoodoostab der Gurubashi"] = {
402140,
},
["Urteil der Gurubashi"] = {
402141,
},
["Zeremonienstab der Gurubashi"] = {
402142,
},
["Animistenfußlappen"] = {
402143,
},
["Animistenbeinschützer"] = {
402144,
},
["Handschuhe des Peinigers"] = {
402146,
},
["Dschungelfurorstulpen"] = {
402147,
},
["Dschungelfurorgamaschen"] = {
402148,
},
["Griff der Gurubashi"] = {
402150,
},
["Umarmung des Blutfürsten"] = {
402151,
},
["Tigerfellumhang der Gurubashi"] = {
402152,
},
["Öliges Experiment"] = {
402153,
},
["Kopfschmuck der Gurubashi"] = {
402155,
},
["Rituelle Beinwärmer"] = {
402156,
},
["Obsidianstrom"] = {
402170,
402188,
402225,
},
["Strahl der Pein"] = {
402187,
402191,
402207,
402219,
402253,
402260,
402299,
406303,
406550,
407150,
407218,
409256,
411925,
},
["[DNT] Cancel Cooking UI Aura"] = {
402199,
},
["Golderznugget"] = {
402202,
402218,
},
["Wogender Schleim"] = {
402209,
402212,
402214,
},
["Obsidianresonanz"] = {
402221,
},
["Urne des Wissens"] = {
402238,
402240,
402244,
},
["Geschmolzene Narbe"] = {
402420,
402421,
407517,
},
["Höllenstahlfragment"] = {
402461,
404419,
404420,
404555,
404587,
404588,
404589,
404591,
407491,
407493,
},
["Verteidigen!"] = {
402482,
},
["Neue Welle"] = {
402504,
402530,
},
["Sieg beanspruchen"] = {
402509,
},
["Welle"] = {
402534,
},
["[DNT] The Remains of Tyr - Ping Aggro"] = {
402535,
},
["Schneckenpost tragen"] = {
402557,
},
["[DNT] - Exit Scenario on Delay"] = {
402559,
},
["An'shuul, der kosmische Wanderer"] = {
402574,
402583,
},
["Aufgeladener Reif"] = {
402584,
402595,
},
["Blaue Schmuckstücke der Hakkari darbieten"] = {
402586,
},
["[DNT] Cancel Snail Mail"] = {
402587,
},
["Gelbe Schmuckstücke der Hakkari darbieten"] = {
402588,
},
["Grüne Schmuckstücke der Hakkari darbieten"] = {
402590,
},
["Rote Schmuckstücke der Hakkari darbieten"] = {
402591,
},
["(DNT) Play Scene"] = {
402593,
},
["Kordel mit Schrumpelköpfen"] = {
402615,
},
["Phiole der sporengebundenen Essenz"] = {
402636,
},
["Ensemble: Haruspex der Zandalari"] = {
402640,
},
["Sporengebundene Essenz"] = {
402642,
},
["Ensemble: Zandalariraubtier"] = {
402650,
},
["Ensemble: Zandalari-Illusionist"] = {
402651,
},
["Ensemble: Zandalarifreidenker"] = {
402652,
},
["Ensemble: Zandalariglaubenshüter"] = {
402653,
},
["Ensemble: Zandalariwildfang"] = {
402654,
},
["Ensemble: Zandalariweissager"] = {
402655,
},
["Ensemble: Zandalaribesessener"] = {
402656,
},
["Ensemble: Zandalarivollstrecker"] = {
402657,
},
["Ensemble: Blutverschmierte Stoffrüstung"] = {
402658,
},
["Ensemble: Blutdurchnässte Lederrüstung"] = {
402659,
},
["Ensemble: Blutbefleckte Kettenrüstung"] = {
402660,
},
["Ensemble: Blutgetränkte Plattenrüstung"] = {
402661,
},
["Schwelender Lavaschnaufer"] = {
402666,
},
["Magmaspeichel"] = {
402674,
},
["Vulkanisches Sodbrennen"] = {
402685,
},
["Sengende Flammen des Hasses"] = {
402727,
402734,
},
["Schwebende Funken"] = {
402736,
402738,
402742,
402745,
402746,
},
["Verbrennende Schläge"] = {
402748,
},
["Dahinschmelzen"] = {
402759,
},
["Brutaler Gegenschlag"] = {
402766,
402767,
},
["Äonenerschütterung"] = {
402768,
402784,
402817,
403024,
403032,
403041,
403059,
403088,
413105,
413107,
413142,
413148,
418199,
438878,
},
["Paralysierendes Gewebe"] = {
402769,
},
["Entsetzliches Geschrei"] = {
402772,
},
["Rasende Stöße"] = {
402775,
402776,
},
["Explosive Schläge"] = {
402787,
402797,
},
["[DND] Increment Quests Completed Tracker"] = {
402788,
},
["Zertrümmernder Stachel"] = {
402800,
402805,
402807,
},
["Zersetzende Energie"] = {
402812,
402815,
},
["Feuriger Gezeitenstein"] = {
402813,
},
["Vulkanischer Ausbruch"] = {
402831,
465097,
465225,
465229,
465234,
},
["Gesandtenaufgaben der Drachenschuppenexpedition freischalten"] = {
402873,
},
["Gesandtenaufgaben der Tuskarr von Iskaara freischalten"] = {
402874,
},
["Gesandtenaufgaben der Zentauren der Maruuk freischalten"] = {
402875,
},
["Gesandtenaufgaben des Valdrakkenabkommens freischalten"] = {
402876,
},
["Rune 02 aktiviert"] = {
402878,
},
["Rune 01 aktiviert"] = {
402879,
},
["Rune 04 aktiviert"] = {
402880,
},
["Rune 03 aktiviert"] = {
402882,
},
["Die Leere suchen"] = {
402883,
},
["Runenrückschlag"] = {
402884,
},
["Glühende Aufruhr"] = {
402888,
402890,
402893,
402901,
402904,
402907,
402910,
402986,
406279,
},
["Steinwächter"] = {
402889,
},
["Spielobjekt, Despawn-Effekt"] = {
402892,
469129,
470621,
},
["Feurige Flut"] = {
402894,
},
["Aus Gewölbe teleportieren"] = {
402895,
},
["Feuriges Niedrigwasser"] = {
402896,
},
["Feuriger Furor"] = {
402897,
},
["Feurige Ebbe"] = {
402898,
},
["Feuriges Hochwasser"] = {
402903,
},
["Rechtschaffene Sache"] = {
402912,
402916,
},
["[DNT] 10.1 UG - Ch01 - D1 - Spot 1 (JSS)"] = {
402923,
},
["[DNT] 10.1 UG - Ch01 - D1 - Spot 2 (JSS)"] = {
402924,
},
["[DNT] 10.1 UG - Ch01 - D1 - Spot 3 (JSS)"] = {
402925,
},
["Sturmerfüllter Stein"] = {
402928,
403087,
},
["Widerhallender Donnerstein"] = {
402929,
403094,
},
["Feuergeküsster Stein"] = {
402930,
403225,
},
["Tobender Magmastein"] = {
402931,
403232,
403253,
404741,
},
["Sengender Rauchstein"] = {
402932,
403257,
},
["[DNT] 10.1 UG - Ch01 - D1 - Sabellian Found (JSS)"] = {
402933,
},
["Entropischer Teufelsstein"] = {
402934,
},
["Unbeugsamer Erdstein"] = {
402935,
403336,
},
["Glänzender Obsidianstein"] = {
402936,
404941,
},
["Schimmernder Eisenstein"] = {
402938,
403376,
405001,
},
["Überschwemmender Wasserstein"] = {
402939,
403381,
},
["Gefrierender Eisstein"] = {
402940,
403391,
},
["Kalter Froststein"] = {
402941,
403392,
403393,
405273,
},
["Kondensierender Dampfstein"] = {
402942,
403408,
405118,
},
["Funkelnder Manastein"] = {
402943,
403503,
},
["Wirbelnder Mojostein"] = {
402944,
403519,
403523,
},
["Summender Arkanstein"] = {
402947,
405206,
405209,
},
["Harmonischer Musikstein"] = {
402948,
405236,
},
["Wilder Geisterstein"] = {
402949,
405235,
},
["Nekromantischer Todesstein"] = {
402951,
405255,
405256,
},
["Pestilenter Seuchenstein"] = {
402952,
405220,
405221,
405271,
},
["Unergründlicher Pastellstein"] = {
402955,
405257,
},
["Begehrlicher Blutstein"] = {
402957,
404911,
405272,
},
["Prophetischer Zwielichtstein"] = {
402959,
},
["Q06b - Quest Push"] = {
402960,
},
["[DNT] Play Onyxia RTC"] = {
402962,
},
["Sturmkatalysator"] = {
402963,
402965,
402967,
402970,
1291622,
1291654,
1291677,
},
["Geweihte Platten"] = {
402964,
},
["Nachlassen"] = {
402972,
},
["[DNT] Emberthal Guardian Despawn"] = {
402978,
},
["[DNT] 10.1 UG - Ch01 - D1 - Reach Wrathion (JSS)"] = {
402980,
},
["Self-Delete [DNT]"] = {
402982,
},
["Geschmolzener Speichel"] = {
402989,
402992,
402994,
404721,
407023,
411119,
411417,
411692,
411693,
411695,
411697,
},
["[DNT] End Quest"] = {
402990,
402991,
},
["[DNT] Dismount Windrider"] = {
403001,
},
["Zaqalieintopf"] = {
403006,
403007,
},
["Gesegneter Champion"] = {
403010,
},
["Kristallfokus"] = {
403011,
406518,
},
["Vergessene Forschung"] = {
403013,
403014,
403015,
},
["Teuflisch gefüllte Eier"] = {
403018,
},
["Honigpelz beschwören"] = {
403019,
403022,
403058,
407457,
},
["Test Rock Wall Phase"] = {
403023,
},
["Brennender Kreuzzug"] = {
403026,
405289,
},
["Ausbrechender Schild"] = {
403027,
403028,
},
["Bukaniersseil"] = {
403031,
403035,
403037,
468799,
},
["Begnadigung des Kreuzfahrers"] = {
403042,
403044,
},
["Energieerfüllter Speer"] = {
403048,
403051,
403056,
},
["Brynnsahce hilft aus!"] = {
403050,
403053,
403060,
403062,
407263,
},
["[DNT] Listening to Conversation"] = {
403052,
},
["Sich der Verderbnis hingeben"] = {
403057,
405484,
406562,
407048,
409453,
},
["Endgültige Detonation"] = {
403061,
},
["Package Dropped - Kill Credit"] = {
403065,
},
["Drachengestalt von Ebyssian"] = {
403068,
},
["Vergoldeter Mechafrosch"] = {
403072,
},
["Erfüllender Hammer"] = {
403079,
403080,
},
["[DNT] Summon Sprouting Trees"] = {
403083,
403085,
403086,
},
["[DNT] Clessington Encounter RP Kill Credit"] = {
403084,
},
["[DNT] 10.1 Ch 1 - Temp IGC"] = {
403089,
},
["[DNT] 10.1 - Ch 01 - IGC Ended"] = {
403091,
},
["Flugstopp"] = {
403092,
403216,
403596,
},
["Flugerholung"] = {
403093,
},
["Despawn Clones [DNT]"] = {
403104,
423101,
},
["Äonenrückstände"] = {
403106,
403255,
403486,
},
["Geschmolzene Zerstörung"] = {
403113,
},
["[DND] Summon Vehicle"] = {
403114,
},
["[DND] Teleport to Caldera Instantly"] = {
403116,
},
["[DNT] 10.1 UG - Ch01 - A2 - Speak with the Aspects"] = {
403119,
},
["Scheues Goldriesenwildschaf beschwören"] = {
403121,
},
["Scheuen rasender Bernpelz beschwören"] = {
403122,
},
["Scheues Riesenwildschaf beschwören"] = {
403123,
},
["[DNT] Test Sound Infinite Dragon Bolt"] = {
403124,
405018,
405019,
},
["Scheues altes Riesenwildschaf beschwören"] = {
403125,
},
["(DNT) Kill Credit - Djaradin Forces Defeated"] = {
403126,
},
["Klanbanner"] = {
403127,
},
["(DNT) Kill Credit - Dragon Nests Zone Inspected"] = {
403128,
},
["(DNT) Teleport to Dragon Nests"] = {
403129,
412077,
},
["[DND] Notify Player of Envoy Cooldown"] = {
403130,
},
["Juwelenbesetztes Amulett des Obsidiankämpfers"] = {
403131,
},
["Juwelenbesetztes Signet des Obsidiankämpfers"] = {
403132,
},
["Widerstandsfähige Maske des Obsidiankämpfers"] = {
403133,
},
["Widerstandsfähiger Brustharnisch des Obsidiankämpfers"] = {
403134,
},
["Widerstandsfähige Beinkleider des Obsidiankämpfers"] = {
403135,
},
["Widerstandsfähige Schulterpolster des Obsidiankämpfers"] = {
403136,
},
["Widerstandsfähige Handschuhe des Obsidiankämpfers"] = {
403137,
},
["Widerstandsfähige Stiefel des Obsidiankämpfers"] = {
403138,
},
["Widerstandsfähige Gelenkbänder des Obsidiankämpfers"] = {
403139,
},
["Widerstandsfähiger Gürtel des Obsidiankämpfers"] = {
403140,
},
["Adamantgugel des Obsidiankämpfers"] = {
403141,
},
["Adamantkettenpanzer des Obsidiankämpfers"] = {
403142,
},
["Adamantgamaschen des Obsidiankämpfers"] = {
403143,
},
["Adamantschulterklappen des Obsidiankämpfers"] = {
403144,
},
["Adamantstulpen des Obsidiankämpfers"] = {
403145,
},
["Adamanttreter des Obsidiankämpfers"] = {
403146,
},
["Adamantmanschetten des Obsidiankämpfers"] = {
403147,
},
["Adamantgürtung des Obsidiankämpfers"] = {
403148,
},
["Wildstoffumhang des Obsidiankämpfers"] = {
403149,
},
["Wildstofftunika des Obsidiankämpfers"] = {
403150,
},
["Wildstofftreter des Obsidiankämpfers"] = {
403151,
},
["Wildstoffhandschuhe des Obsidiankämpfers"] = {
403152,
},
["Wildstoffkapuze des Obsidiankämpfers"] = {
403153,
},
["Wildstoffgamaschen des Obsidiankämpfers"] = {
403154,
},
["Wildstoffschulterpolster des Obsidiankämpfers"] = {
403155,
},
["Wildstoffschärpe des Obsidiankämpfers"] = {
403156,
},
["Wildstoffbänder des Obsidiankämpfers"] = {
403157,
},
["Drakoniumarmschützer des Obsidiankämpfers"] = {
403158,
},
["Drakoniumbrustplatte des Obsidiankämpfers"] = {
403159,
},
["Drakoniumstulpen des Obsidiankämpfers"] = {
403160,
},
["Drakoniumbeinschützer des Obsidiankämpfers"] = {
403161,
},
["Drakoniumhelm des Obsidiankämpfers"] = {
403162,
},
["Drakoniumschulterstücke des Obsidiankämpfers"] = {
403163,
},
["Drakoniumsabatons des Obsidiankämpfers"] = {
403164,
},
["Drakoniumtaillenschutz des Obsidiankämpfers"] = {
403165,
},
["Medaillon des Obsidiankämpfers"] = {
403166,
},
["Inbrunstinsigne des Obsidiankämpfers"] = {
403167,
},
["Emblem des Obsidiankämpfers"] = {
403168,
},
["Welle des Urteils"] = {
403169,
},
["Unkontrollierbare Aufladung"] = {
403170,
403171,
},
["Heftiges Schmettern"] = {
403179,
},
["Water Phase Failure [DNT]"] = {
403180,
},
["Schneckeneimer"] = {
403181,
},
["(DNT) Cancel Aura, End Client Scene"] = {
403182,
},
["[DNT] Cosmetic Aura: Shadowflame Ground Swirl 01"] = {
403183,
},
["[DNT] Cosmetic Aura: Shadowflame Ground Swirl 01 (2.00)"] = {
403184,
},
["[DNT] Create Clan Banner"] = {
403185,
},
["[DNT] Clear Clan and Set Frostwolf"] = {
403186,
},
["[DNT] Clear Clan and Set Warsong"] = {
403187,
},
["[DNT] Clear Clan and Set Blackrock"] = {
403188,
},
["[DNT] Clear Clan and Set Dragonmaw"] = {
403189,
},
["[DNT] Clear Clan and Set Bleeding Hollow"] = {
403190,
},
["[DNT] Clear Clan and Set Shattered Hand"] = {
403191,
},
["[DNT] Tar Pit"] = {
403198,
},
["Ausstoßdrohnen"] = {
403201,
},
["Flammenschlitzen"] = {
403203,
},
["Transform - Invisible [DNT] TO DEPRECATE"] = {
403204,
},
["Übergreifende Lava"] = {
403206,
403229,
},
["Drakonische Einstimmungen"] = {
403208,
},
["Kern erodieren"] = {
403210,
},
["[DNT] Currency - DISABLED"] = {
403211,
},
["Bonuswährung"] = {
403220,
},
["[DNT] Remove Guest of Honor & Booterang & Fade Back"] = {
403226,
},
["[DNT] Transition to Feast Self"] = {
403227,
},
["Unbekannte Energie kanalisieren"] = {
403234,
403236,
403237,
403238,
},
["Lavaermächtigt"] = {
403235,
},
["Abandon [DNT]"] = {
403242,
1232271,
1257083,
1284467,
1301773,
},
["Unberechenbarer selbstfahrender Werkzeugkasten"] = {
403243,
},
["Rückstandsexplosion"] = {
403259,
417480,
},
["Flacher Kristall"] = {
403260,
403261,
403262,
403263,
},
["Schwarze Einstimmung"] = {
403264,
403295,
},
["Bronzene Einstimmung"] = {
403265,
403296,
},
["Beschwört Elementar"] = {
403268,
},
["[DNT] Summoning Elementals"] = {
403269,
},
["[DNT] Cover Spell"] = {
403271,
404828,
452184,
465430,
468729,
1225856,
},
["Brynnsahce Hold [DNT]"] = {
403274,
},
["Entfesselte Woge"] = {
403275,
},
["[DNT] Remove Aura Stack"] = {
403276,
},
["[DNT] 10.1 - Ch 01 - C1 - A - Start Boss RP"] = {
403278,
},
["Scenario Transition - 1 - Teleport"] = {
403280,
},
["[DNT] Summon Stone"] = {
403281,
},
["Felsbrocken tragen"] = {
403282,
406609,
407983,
408279,
409394,
433678,
433702,
433703,
433704,
433705,
433706,
},
["[DNT] Check Pet"] = {
403286,
403935,
411669,
411670,
411671,
411672,
411673,
411674,
411675,
411676,
411677,
411678,
411680,
411681,
411682,
},
["[DNT] Summon Fissure"] = {
403290,
},
["[DNT] Cancel Aura Nest Time"] = {
403291,
421870,
},
["[DNT] 10.1 UG - Ch01 - S1 - Battle RP Start"] = {
403293,
407137,
},
["Summon Monster [DNT]"] = {
403294,
424697,
424703,
1240255,
},
["Welplingswappen wiederherstellen"] = {
403297,
},
["Losannahme"] = {
403298,
},
["Entropisches Magma"] = {
403311,
},
["Schattenflammenwappen des Drachen wiederherstellen"] = {
403313,
},
["Schattenflammenwappen des Wyrms wiederherstellen"] = {
403315,
},
["[DNT] 10.1 UG - Ch01 - C3 - A - Earth Key"] = {
403317,
},
["Schattenflammenwappen des Aspekts wiederherstellen"] = {
403318,
},
["[DNT] 10.1 UG - Ch01 - C3 - A - Fire Key"] = {
403320,
},
["Chaotischer Rauch"] = {
403321,
},
["Schwingen der Ausrottung"] = {
403326,
403655,
},
["[DNT] 10.1 UG - Ch01 - C3 - C - Grand Fire Portal Destroyed"] = {
403330,
},
["S1 - Step Completed - Kill Credit"] = {
403331,
},
["[DNT] 10.1 UG - Ch01 - C4 - A - Earth Pylon Destroyed"] = {
403334,
},
["[DNT] 10.1 UG - Ch01 - C4 - B - Fire Pylon Destroyed"] = {
403335,
},
["[DNT] 10.1 - Ch 01 - C5 - A - Start Boss Fight RP"] = {
403337,
},
["Aberrus Eingang RP Gespräch Szene 2"] = {
403340,
},
["[DNT] Inside Northshire Abbey (for barrier vis)"] = {
403341,
},
["Play RTC: Sarkareth [DNT]"] = {
403342,
},
["[DNT] Snail Speed!"] = {
403346,
},
["Leerenklauen"] = {
403358,
403360,
403364,
403369,
408448,
411236,
411240,
411241,
411242,
456453,
},
["Neltharions Chaosruf"] = {
403366,
},
["Neltharions Vorherrschaftsruf"] = {
403368,
},
["Dragon transform swirly, blue [DNT]"] = {
403370,
},
["[DNT] Update Phases and Despawn Clones"] = {
403375,
},
["Vorherrschaftsruf"] = {
403380,
408485,
},
["Neltharions Leidensruf"] = {
403385,
},
["Leidensruf"] = {
403386,
408469,
},
["Bandagen, Bandagen, Bandagen"] = {
403390,
},
["[DNT] Get Flower"] = {
403394,
},
["Arioks Prügeln"] = {
403395,
},
["Schriftrollensammlung"] = {
403400,
403407,
},
["Basisch!"] = {
403402,
403410,
411805,
},
["Zerstreuter Teleport"] = {
403406,
},
["Aberrus Eingang RP Gespräch Szene 3"] = {
403409,
},
["Supertolle Kraft"] = {
403414,
},
["[DNT] All Terrain Snail Area Trigger"] = {
403420,
},
["Lebendige Leitung"] = {
403432,
405447,
},
["Pirate Time [DNT]"] = {
403438,
},
["[DNT]Elimination Protocol"] = {
403440,
},
["Fokusbarriere"] = {
403441,
},
["[DNT] Ping Snail"] = {
403444,
},
["[DNT] Quest Push - D1"] = {
403447,
},
["Experimenteller Schlick"] = {
403449,
403682,
},
["Tratsch"] = {
403451,
},
["Katastrophale Eruption"] = {
403453,
408358,
408359,
411841,
},
["[DNT] Heritage Ceremony"] = {
403454,
403648,
},
["Kristallen entkommen"] = {
403455,
403457,
403458,
404194,
411793,
412522,
},
["Verdichtende Leere"] = {
403459,
403499,
403559,
409403,
},
["Lichtgeschmiedeter Segen"] = {
403460,
403479,
406468,
407467,
},
["[DNT] Snail Up"] = {
403461,
},
["[DNT] Ping Emberthal 1"] = {
403463,
},
["Urzeitliche Pulverisierung"] = {
403464,
},
["[DNT] Ping Emberthal 2"] = {
403465,
},
["[DNT] Ping Emberthal 3"] = {
403466,
},
["[DNT] Ping Emberthal 4"] = {
403468,
},
["Erkenntnis von Nasz'uro"] = {
403477,
403500,
403508,
405061,
405065,
411298,
},
["Honigpelz' Meisterschnüffeln"] = {
403482,
403485,
},
["Instabiles Elementium"] = {
403483,
},
["Astrale Formation"] = {
403484,
403490,
403493,
403496,
403497,
403510,
403527,
403623,
406974,
},
["Hraxians unbeugsamer Wille"] = {
403491,
},
["Aura: Use Grinding Wheel [DNT]"] = {
403494,
},
["Urteil der Gerechtigkeit"] = {
403495,
408383,
},
["Kosmischer Aufstieg"] = {
403505,
403507,
403741,
403766,
403769,
403771,
403800,
403807,
403820,
403822,
403825,
461904,
461910,
},
["Eifer des Zeloten"] = {
403509,
403512,
},
["Vernichtende Ewigkeit"] = {
403513,
403618,
403625,
403626,
404205,
405591,
406538,
},
["Seilrutschen-Unsichtbarkeit"] = {
403514,
},
["Astrale Eruption"] = {
403515,
},
["Umarmung des Nichts"] = {
403517,
403520,
403522,
403524,
403525,
403526,
405340,
},
["Terminierung"] = {
403535,
403810,
},
["Sengendes Schmettern"] = {
403536,
405819,
405821,
405822,
405854,
405902,
406162,
406164,
406186,
406273,
407642,
408684,
408691,
411377,
467223,
1213692,
1213696,
},
["Prismalochkarte"] = {
403541,
},
["Siphon [DNT]"] = {
403544,
406458,
},
["Flamme der Ältesten"] = {
403545,
408821,
},
["Drachenzorn, Tarecgosas letzte Ruhe"] = {
403552,
},
["Azurrast"] = {
403553,
},
["Ritual beginnen"] = {
403555,
405072,
405146,
405198,
405199,
406429,
408144,
408157,
408379,
408962,
412311,
},
["Maintain Summon: Emberthal [DNT]"] = {
403557,
407448,
},
["Aura: Emberthal in Trigger [DNT]"] = {
403558,
},
["Flammenelementare"] = {
403565,
},
["Pyrische Freisetzung"] = {
403566,
},
["Stasisfallen"] = {
403567,
403568,
403569,
},
["Höllenfeuerwände"] = {
403571,
403574,
403989,
},
["Vollständige Abriegelung"] = {
403576,
403577,
403580,
},
["[DNT] Return to Aberrus"] = {
403582,
},
["Spawn Tracking Test - Despawn Summons (ICR)"] = {
403590,
},
["Feuriger Speichel"] = {
403593,
},
["Kostüm"] = {
403597,
},
["Edler Anzug"] = {
403599,
},
["Abenteurerkostüm"] = {
403609,
},
["Glyphen nehmen"] = {
403610,
},
["Drakonischen Phiolenkessel bereitstellen"] = {
403613,
406000,
406001,
},
["Tüftlerkostüm"] = {
403614,
},
["Aufziehazshara beschwören"] = {
403615,
403635,
},
["Konstruktionsfenster: Drakonischer Phiolenkessel"] = {
403616,
},
["Schattenmagie des Seelenschluckers"] = {
403620,
403624,
},
["Frontkämpferkostüm"] = {
403621,
},
["Überlebenskünstlerkostüm"] = {
403622,
},
["Schnitterkostüm"] = {
403627,
},
["Atem der Äonen"] = {
403631,
403755,
403758,
409632,
409990,
442204,
},
["Seuchenbringerkostüm"] = {
403633,
},
["Geistermagie des Seelenschluckers"] = {
403637,
},
["Wildheitsmagie des Seelenschluckers"] = {
403638,
},
["[DNT] Kalecgos Casting"] = {
403639,
},
["Create Phial of Tepid Versatility Q1 (DNT)"] = {
403640,
},
["Create Phial of the Eye in the Storm Q1 (DNT)"] = {
403641,
},
["Create Phial of Still Air Q1 (DNT)"] = {
403642,
},
["Create Phial of Icy Preservation Q1 (DNT)"] = {
403643,
},
["Create Iced Phial of Corrupting Rage Q1 (DNT)"] = {
403645,
},
["Wounded Tauren [DNT]"] = {
403646,
},
["[DNT] Scenario Transition - Temp RTC"] = {
403647,
},
["Scenario Transition - 3 - Credit"] = {
403649,
},
["Create Phial of Charged Isolation Q1 (DNT)"] = {
403651,
},
["[DNT] Ceremony Flag Tracking Quest"] = {
403652,
},
["Sprache: Winterpelze"] = {
403660,
404600,
},
["Wissen: Winterpelze"] = {
403661,
},
["[DNT] Cancel Heritage Ceremony"] = {
403663,
},
["Überwältigendes Stampfen"] = {
403671,
405105,
410199,
},
["Create Phial of Static Empowerment Q1 (DNT)"] = {
403672,
},
["Create Phial of Glacial Fury Q1 (DNT)"] = {
403673,
},
["Materiewirbler"] = {
403676,
403691,
404076,
},
["Kaskadierender Schatten"] = {
403684,
403690,
403723,
403737,
},
["Schnelligkeit des Lichts"] = {
403698,
},
["Player Choice: Envoy Quests [DNT]"] = {
403700,
},
["Choose Dragonscale Expedition [DND]"] = {
403701,
},
["Choose Iskaara Tuskarr [DND]"] = {
403702,
},
["Choose Maruuk Centaur [DND]"] = {
403703,
},
["Choose Valdrakken Accord [DND]"] = {
403704,
},
["Sarkareth"] = {
403707,
408480,
410521,
410522,
410527,
412548,
412558,
},
["[DNT] Start Public or Private Conversation 1"] = {
403708,
},
["Rasendes Bombardement"] = {
403709,
403710,
403722,
405022,
405422,
405425,
405482,
405483,
405485,
405486,
405497,
411997,
},
["Die Scharlachrote Königin"] = {
403711,
403712,
},
["[DNT] My Conversation 1 was public!"] = {
403715,
},
["[DNT] CANCEL:  My Conversation 1 was public!"] = {
403716,
},
["Sabellians Unterstützung"] = {
403717,
403719,
403720,
},
["[DNT] Start Public or Private Conversation 2"] = {
403721,
},
["Schutz des schwarzen Schwarms"] = {
403726,
},
["Ernte links"] = {
403731,
405228,
},
["Die Herrin der Träume"] = {
403732,
403733,
},
["Furorions Stärke"] = {
403735,
403736,
403738,
},
["Entzündendes Brüllen"] = {
403740,
403747,
404975,
409853,
409854,
413546,
},
["[DNT] 10.1 UG - Ch01 - C1 - C - Grand Earth Portal Destroyed"] = {
403742,
},
["KCtP: Brave 1 Saved [DNT]"] = {
403744,
},
["Verbesserte Klinge der Gerechtigkeit"] = {
403745,
},
["Feuriger Meteor"] = {
403748,
404732,
407253,
},
["Erdpylon zerstören"] = {
403750,
403764,
},
["Spielzeug zerstören"] = {
403751,
},
["Erdherz tragen"] = {
403754,
},
["Spielzeuggeschoss zerstören"] = {
403757,
},
["Feuerpylon zerstören"] = {
403759,
403763,
},
["KCtP: Brave 2 Saved [DNT]"] = {
403761,
},
["Feuerherz tragen"] = {
403762,
},
["Void Blossom - Test FX Max A"] = {
403768,
},
["Der Zeitlose"] = {
403770,
403773,
},
["Säuredämpfe"] = {
403776,
},
["Darkmoon Deck Dance - Passive Aura (DNT)"] = {
403777,
},
["Basendämpfe"] = {
403780,
},
["Entflammte Feder"] = {
403786,
},
["Heimtückischer Hieb"] = {
403790,
},
["Ernte rechts"] = {
403794,
405230,
},
["Step 1D - Ending Conversation"] = {
403797,
},
["Step 2C - Ending Conversation - Boss"] = {
403798,
},
["KCtP: Brave 3 Saved [DNT]"] = {
403799,
},
["Step 3A - Fire Key Conversation"] = {
403802,
},
["Step 3C - Fire Portalkeeper Slain Conversation"] = {
403803,
},
["[DNT] Mining Boss Spawn Spell"] = {
403804,
},
["[PH] Conflagration"] = {
403806,
405952,
405954,
},
["Step 3B - Earth Key Acquired Conversation"] = {
403809,
},
["Geht forschen!"] = {
403811,
},
["Step 4 - First Pylon Destroyed Conversation"] = {
403812,
},
["Packt zusammen!"] = {
403813,
},
["Step 4C - Barrier Down Conversation"] = {
403817,
},
["Klinge der Bestrafung"] = {
403826,
},
["Wahnsinnerweckendes Schattenstampfen"] = {
403827,
},
["Step 5A - Boss Arena Entered Conversation"] = {
403829,
},
["Entzogene Macht"] = {
403838,
1259230,
},
["[DNT] 10.1 UG - Ch01 - C4 - C1 - Pylons Destroyed"] = {
403849,
},
["[DNT] Fishing Boss Spawn Spell"] = {
403854,
},
["Loderndes Pech"] = {
403855,
403856,
403857,
},
["Kill Credit: Ch05 Q05 End [DNT]"] = {
403865,
},
["Neu auswürfeln"] = {
403867,
1288210,
1300040,
},
["Alternative Energieanzeige"] = {
403875,
},
["Leicht zu erschrecken"] = {
403878,
403880,
403881,
411983,
},
["[DNT] Call Climbers at all Locations"] = {
403882,
},
["Taivan zur Rettung"] = {
403886,
403887,
403888,
},
["[DNT] Lap Marker Kill Credit"] = {
403889,
},
["Toxische Diffusion"] = {
403890,
403893,
},
["Mehr Probleme!"] = {
403891,
403897,
403902,
404153,
},
["[DNT] Track Markers"] = {
403896,
},
["Realität zerreißen"] = {
403903,
403908,
403964,
407936,
472704,
472854,
472860,
472864,
},
["Schwarzkrallennapalm"] = {
403906,
403907,
},
["(DNT) Play RTC"] = {
403909,
442339,
},
["Zeit zersetzen"] = {
403910,
405672,
},
["[DNT] Enchanting Boss Spawn Spell"] = {
403911,
},
["Temporale Erinnerungen absorbieren"] = {
403913,
},
["Goldader abbauen"] = {
403914,
404003,
},
["[DNT] Arcane Missile Spawn"] = {
403915,
},
["Skip Scene (DNT)"] = {
403917,
},
["Erinnerung vermitteln"] = {
403923,
},
["Titan Vault Personal Phase 1"] = {
403928,
},
["Sengender Wirbelsturm"] = {
403940,
403947,
403948,
404317,
},
["Galvanischer Fokus"] = {
403941,
403943,
403950,
403959,
403974,
404004,
},
["Tiefer Fokus"] = {
403949,
},
["[DNT] Leatherworking Boss Spawn Spell"] = {
403953,
},
["Hammer und Amboss"] = {
403955,
433717,
433718,
433722,
1271674,
},
["Powering Shield [DNT]"] = {
403957,
},
["Goldgräber"] = {
403958,
},
["Erdrune halten"] = {
403961,
403969,
403972,
403980,
},
["Alchemistische Phiole"] = {
403965,
403990,
404020,
},
["Erwachen der Eisenfluträuber"] = {
403966,
403967,
},
["Zorn des Inquisitors"] = {
403975,
403976,
},
["Verstandessplitter"] = {
403979,
403983,
403984,
403987,
403997,
},
["Galvanic Focus [DNT]"] = {
403981,
403985,
404024,
},
["[DNT] Summon Wrathion (Inside Aberrus)"] = {
403982,
},
["[DNT] Summon Sabellian (Inside Aberrus)"] = {
403986,
},
["[DNT] Wrathion"] = {
403991,
},
["[DNT] Sabellian"] = {
403994,
},
["Shield [DNT]"] = {
403995,
},
["Lagerfeueressen"] = {
403996,
},
["Step 1C - Portal Destroy Clue Conversation"] = {
403998,
},
["Bottichbrecher"] = {
403999,
404006,
404025,
404031,
404032,
409184,
413030,
413088,
413255,
413256,
},
["[DNT] Tailoring Boss Spawn Spell"] = {
404001,
},
["Step 1C - Portal Destroy Clue Conversation Cancel"] = {
404005,
},
["Verloren im All"] = {
404008,
},
["[DNT] Summon Scared Whelp"] = {
404009,
},
["(DNT) Start Conversation (Ignax)"] = {
404011,
1223257,
},
["Rubinwelpenleckerli"] = {
404012,
},
["Check Artifacts [DNT]"] = {
404013,
},
["Entartungen beschwören"] = {
404016,
},
["Schwarzfelliger Bakar"] = {
404018,
},
["Rettende Flut"] = {
404019,
404072,
},
["Feuerrune halten"] = {
404026,
404028,
404029,
404030,
},
["Yellow Beam [DNT]"] = {
404034,
},
["Schattenhafte Auslöschung"] = {
404038,
404045,
404068,
405433,
405434,
405436,
},
["Green Beam [DNT]"] = {
404041,
},
["Start Niffen Cave Dive Tutorial [DNT]"] = {
404044,
},
["Gesegnete Hämmer"] = {
404047,
404139,
404140,
410640,
},
["Portalhüter Cindra töten"] = {
404049,
},
["[DNT] Spear Throw Random Location"] = {
404050,
},
["Feuerschlüssel halten"] = {
404052,
404053,
404054,
},
["(DNT) Bomb Countdown"] = {
404058,
},
["Splitter des Feuerportalhüters halten"] = {
404061,
404339,
},
["Erdschlüssel halten"] = {
404064,
404065,
404066,
},
["Portalhüterin Bouldani töten"] = {
404067,
},
["(DNT) Kill Credit - Djaradin Ballista Destroyed"] = {
404069,
},
["[DNT] Skinning Boss Spawn Spell"] = {
404071,
},
["[DNT] Drakonid Vat Spawn Slimes Ping"] = {
404073,
},
["Gabe des Sturms und der Flamme"] = {
404074,
},
["Aufgebrochener Bottich"] = {
404075,
404082,
},
["[DNT] Blacksmithing Boss Spawn Spell"] = {
404077,
},
["Gabe des Frosts und der Erde"] = {
404078,
},
["Fehlgeschlagenes Experiment erschaffen"] = {
404084,
404085,
},
["[DNT] End Scenario Transition - Kill Credit"] = {
404086,
},
["[DNT] Scenario Transition - Teleport"] = {
404087,
411845,
412587,
418541,
418542,
},
["Q05 - End Scenario RTC"] = {
404088,
407538,
411844,
412426,
412616,
},
["Tausendbisspiranhakragen"] = {
404089,
404113,
},
["Oschihäppchen"] = {
404090,
404114,
},
["Skroglebertran"] = {
404091,
404115,
},
["Norukks \"Allzweck\"-Fischpulver"] = {
404092,
404116,
},
["Fermentierte Makrelenpaste"] = {
404093,
404117,
},
["Tiefenkalmarentinte"] = {
404094,
404118,
},
["Inselkrabbendörrfleisch"] = {
404095,
404119,
},
["Barschauge"] = {
404096,
404120,
},
["7-Gewürze-Brüffelch"] = {
404097,
404121,
},
["Drachenflammenriesenwildschaf"] = {
404098,
404122,
},
["Dreifach gegrillte Mammutrippchen"] = {
404099,
404123,
},
["\"Vulkan\"-Ente"] = {
404100,
404124,
},
["Grünbeere"] = {
404101,
404125,
},
["Frische Drachenfrucht"] = {
404102,
404126,
},
["Saftige Strauchfrucht"] = {
404103,
404127,
},
["Getrocknetes Kaltbisspfeilblatt"] = {
404104,
404128,
},
["Exquisite Ohn'ahra-Kartoffel"] = {
404105,
404129,
},
["Blätterteig"] = {
404106,
404130,
},
["Dunkles Thaldraszuskakaopulver"] = {
404107,
404131,
},
["Vierkäsemischung"] = {
404108,
404132,
},
["Verpflegung: Skorpid Surprise"] = {
404109,
404133,
},
["Verpflegung: Muschelsuppe à la Lorenhall"] = {
404110,
404134,
},
["Verpflegung: Westfalleintopf"] = {
404111,
404135,
},
["Verpflegung: Drachenodemchili"] = {
404112,
404136,
},
["Kühle Schatten"] = {
404137,
},
["Chronoverblasst"] = {
404141,
405478,
405696,
},
["Chronoverblassen"] = {
404142,
404193,
405448,
},
["Speer entfernt"] = {
404145,
},
["[DNT] Rescue Aura Stack - Remove Single"] = {
404146,
},
["[DNT] Rescue Aura Stack"] = {
404147,
404150,
404151,
404174,
404175,
},
["[DNT] Rescue Obstacle Removed - Triple"] = {
404148,
},
["[DNT] Rescue Aura Stack - Rescued"] = {
404149,
},
["[DNT] Rescue Aura Stack - Remove Double"] = {
404155,
},
["[DNT] Rescue Aura Stack - Remove Triple"] = {
404156,
},
["Artefakt ermächtigen"] = {
404158,
404254,
},
["Void Missile (DNT)"] = {
404160,
},
["Step 2 complete (DNT)"] = {
404162,
},
["[DNT] Remove Object"] = {
404165,
},
["Wagen entfernt"] = {
404166,
405094,
},
["[DNT] Rescue Obstacle Removed - Double"] = {
404168,
},
["Leerenverschwinden"] = {
404169,
},
["[DNT] Rescue Obstacle Removed - Single"] = {
404170,
},
["Leerenauflösung in"] = {
404172,
1236915,
1237943,
},
["Wagon Removed - No Stack Removal"] = {
404177,
},
["Statische Beschwörung"] = {
404178,
404186,
},
["10.1 - Ch01 - B1 - Abandon Spell"] = {
404179,
},
["10.1 - Ch01 - B1 - Abandon Spell, Resets"] = {
404180,
},
["Black Dragon Missile (DNT)"] = {
404181,
},
["[DNT] 10.1 UG - Ch01 - B1 - Rescued Centaur"] = {
404182,
},
["Bodenkratzer"] = {
404183,
404184,
405280,
},
["Earth Beam [DNT]"] = {
404185,
409699,
},
["Lava Beam [DNT]"] = {
404187,
409701,
},
["Steinhautheulen"] = {
404189,
},
["Trotz dem Schicksal"] = {
404195,
404196,
404197,
404240,
404381,
},
["[DNT] Inscription Boss Spawn Spell"] = {
404198,
},
["B-B-Bomben?! In meinem Rucksack?!"] = {
404201,
},
["[DNT] Herbalism Boss Spawn Spell"] = {
404202,
},
["Arkaner Greifhaken"] = {
404204,
},
["Ionenstoß"] = {
404209,
},
["[DNT] D2 - Neltharian Relic 03 Conversation"] = {
404212,
},
["Magisches Sturmgewitter"] = {
404216,
404266,
404619,
1241108,
1241113,
},
["Leerenfraktur"] = {
404218,
404246,
410642,
410648,
410650,
410698,
410700,
410701,
410703,
410704,
1296447,
1296455,
1296456,
},
["Arkaner Windstoß"] = {
404220,
1241107,
},
["Befehlendes Richturteil"] = {
404222,
},
["Neltharions Aufzeichnung"] = {
404225,
404228,
404230,
},
["Pose (DNT)"] = {
404227,
},
["Cancel Pose (DNT)"] = {
404229,
},
["Überschattete Klingen"] = {
404233,
},
["Elemental Start-up [DNT]"] = {
404234,
},
["[DNT] Crash Site"] = {
404236,
},
["Step 4 complete (DNT)"] = {
404242,
},
["Segen des Landes"] = {
404243,
},
["[DNT] 10.1 Ch01 - D5 - ITN - Teleport"] = {
404244,
},
["[DNT] 10.1 Ch01 - D5 - ITN - Temp RTC"] = {
404245,
},
["Powering Shield 2 [DNT]"] = {
404247,
},
["[DNT] Engineering Boss Cosmetic Aura"] = {
404250,
},
["Herunterziehen"] = {
404256,
404257,
404258,
},
["Versengendes Klammern"] = {
404259,
404267,
404279,
404282,
404284,
404298,
},
["Paket abgeworfen"] = {
404261,
404262,
404263,
404264,
407259,
407260,
407261,
407262,
409024,
},
["[DNT] Engineering Boss Spawn Spell"] = {
404268,
},
["Junges auf Rücken"] = {
404278,
},
["Cosmetic - Stun (no Head Swirl) Self"] = {
404281,
},
["Squishable [DNT]"] = {
404285,
404287,
},
["[DNT] Kill Credit - Tell Ebyssian What Happened"] = {
404286,
},
["Unendlicher Zwang"] = {
404288,
407496,
},
["Wearing Goggles [DNT]"] = {
404289,
},
["E1 - Tell Ebyssian What Really Happened - Kill Credit"] = {
404290,
},
["[DNT] Alchemy Boss Spawn Spell"] = {
404291,
},
["Ertränktes Geflüster"] = {
404293,
404294,
404297,
404305,
404393,
404394,
404395,
},
["Hineingreifen"] = {
404295,
404466,
404649,
404662,
1253198,
},
["Technik der Ewigen Hand"] = {
404296,
410239,
},
["Auflösender Schleim"] = {
404299,
404664,
},
["Sabotageanfällig"] = {
404302,
404304,
},
["Göttlicher Richter"] = {
404306,
406975,
406983,
1306161,
1306162,
1306923,
1310461,
},
["[DNT] Cooking Boss Spawn Spell"] = {
404309,
},
["Fleisch entfernen"] = {
404314,
},
["Temporalessenz"] = {
404315,
406523,
406528,
},
["[DNT] Jewelcrafting Boss Spawn Spell"] = {
404321,
},
["[DNT] Wall Crash"] = {
404323,
},
["Despawn Summons [DNT]"] = {
404324,
},
["S1 - Battle RP Starts, Companions Conversation"] = {
404325,
},
["Erdrune werfen"] = {
404326,
},
["Feuerrune werfen"] = {
404327,
},
["Erdsplitter halten"] = {
404328,
404329,
404330,
},
["Step 1D - Ending Conversation - Boss"] = {
404331,
},
["Step 2A - Pylon Clue Conversation"] = {
404332,
},
["Feuersplitter halten"] = {
404333,
404334,
404335,
},
["(DNT) Explosion and Knockback"] = {
404336,
},
["(DNT) Explosion Trigger 01"] = {
404340,
},
["Splitter des Erdportalhüters halten"] = {
404341,
404342,
},
["Abandon RP Conversation [DNT]"] = {
404343,
405758,
},
["(DNT) Explosion 02, Kill Credit"] = {
404355,
},
["(DNT) Explosion Trigger 02"] = {
404356,
},
["Geleitetes Gebet"] = {
404357,
},
["Edelstein ergreifen"] = {
404359,
404362,
404397,
404699,
404700,
406938,
406939,
},
["Heranwackeln"] = {
404360,
},
["Zu weit weg"] = {
404361,
},
["Leeres Stundenglas"] = {
404369,
},
["Benutzeroberfläche für Schleimzauber"] = {
404370,
404698,
},
["(DNT) Explosion 03, Kill Credit"] = {
404374,
},
["(DNT) Explosion 04, Kill Credit"] = {
404375,
},
["(DNT) Explosion 05, Kill Credit"] = {
404376,
},
["(DNT) Explosion Trigger 03"] = {
404378,
},
["(DNT) Explosion Trigger 04"] = {
404379,
},
["(DNT) Explosion Trigger 05"] = {
404380,
},
["Helfer der Zaqali"] = {
404382,
408567,
410207,
411767,
412818,
412820,
},
["Trostlose Blüte"] = {
404384,
404403,
404405,
404417,
404422,
404425,
411030,
},
["(DNT) Cancel Aura - B-b-bombs! In My Backpack?!"] = {
404386,
},
["Costumer"] = {
404387,
},
["Platzendes Schlüpfen"] = {
404388,
},
["Harpune der Jäger"] = {
404389,
},
["Free Kidnapped Niffen [DNT]"] = {
404391,
},
["Brennende Zähne"] = {
404400,
},
["Wiedergängerblut"] = {
404407,
404424,
404783,
404784,
404789,
404793,
407488,
408132,
408133,
},
["S1 - Start/Player Load In Conversation"] = {
404410,
},
["Investigate Rubble [DNT]"] = {
404413,
},
["Zufällige Zauber"] = {
404421,
},
["[DNT] 10FX Earth Energy Sphere"] = {
404432,
},
["[DNT] 10.1 UG - Ch01 - C1 - C - Grand Earth Portal Down - Bouldani Ping"] = {
404434,
},
["Licht der Gerechtigkeit"] = {
404436,
},
["[DNT] Teleport to Lower Platform"] = {
404438,
},
["Schleim verlassen"] = {
404441,
404447,
},
["[DNT] 10.1 UG - Ch01 - C2 - B - Grand Fire Portal Down - Cimbra Ping"] = {
404444,
},
["Sengende Hitzewelle"] = {
404445,
404448,
},
["Säulenwiederherstellung"] = {
404446,
407747,
},
["Geruchsverkleidung"] = {
404450,
404495,
},
["[DNT] Starter Pirate Gear"] = {
404455,
},
["Abyssischer Atem"] = {
404456,
404458,
404474,
404499,
410243,
},
["Shrink into Vial [DNT]"] = {
404457,
404484,
},
["Basiswaffe"] = {
404459,
},
["Kissen der Fragen"] = {
404460,
404462,
},
["S1 - Discuss The Plan Conversation"] = {
404463,
},
["Flugstil: Himmelsreiten"] = {
404464,
},
["Provozierendes Brüllen"] = {
404467,
423120,
},
["Flugstil: Statisch"] = {
404468,
},
["Wirbelnde Sturmböe"] = {
404470,
404473,
404477,
404479,
404481,
404483,
404487,
404488,
404490,
404491,
404492,
404493,
404494,
},
["Flugstil wechseln"] = {
404471,
436854,
459987,
459988,
460002,
460003,
},
["Gegnerische Feldforscher"] = {
404475,
},
["Spawn Ghosts [DNT]"] = {
404476,
404625,
},
["Step 1C - Grand Earth Portal Destroy Clue Conversation Cancel"] = {
404478,
},
["[DNT] Cancel Summon Water Elemental Aura"] = {
404485,
},
["[DNT] Move Wrathion to Endpoint"] = {
404489,
},
["Drop Crystal [DNT]"] = {
404497,
},
["Saphirrunenschloss"] = {
404498,
},
["Drop Crystal Aura [DNT]"] = {
404500,
},
["Leere Erinnerung"] = {
404505,
404689,
},
["Nullflimmern"] = {
404507,
404691,
},
["Kristallschauer"] = {
404509,
},
["Abbild entfernen"] = {
404510,
411047,
},
["Niffengeruch entfernen"] = {
404511,
},
["Zorn des Hochlords"] = {
404512,
},
["Urzeitliche Steine"] = {
404518,
404861,
404864,
404865,
404866,
404867,
404868,
404869,
404870,
404871,
404872,
404873,
404874,
404875,
404876,
404877,
404878,
404879,
404880,
404881,
404882,
404883,
404884,
404885,
},
["Drop Rock  - Knockback  [DNT]"] = {
404524,
},
["Drop Rock [DNT]"] = {
404525,
},
["[DNT] Ground Shake"] = {
404527,
},
["Schattenflackern"] = {
404528,
},
["[DNT] Carry basket"] = {
404531,
},
["[DNT] Tyr Silver Hand"] = {
404532,
},
["Fallen streuen"] = {
404533,
},
["Ausbrechende Falle"] = {
404534,
404536,
404537,
404765,
404771,
},
["[DNT] Throw Crystal"] = {
404535,
},
["[DNT] Ping Rebel"] = {
404538,
},
["Hallende Wasser"] = {
404539,
},
["Kreuzfahrerschläge"] = {
404542,
406833,
406834,
408385,
1226662,
1307499,
},
["Fragmente der Zeit"] = {
404544,
404650,
405431,
},
["Elementarüberladung"] = {
404546,
},
["[DNT] Overcharged Squirrel Explosion"] = {
404549,
},
["Höllenstahlfragmente"] = {
404553,
404593,
404595,
},
["Schneeball rollen"] = {
404554,
1239176,
1240712,
1255501,
},
["Tracking Quest to Send Mailer [DNT]"] = {
404556,
},
["Musikalisches Runenschloss"] = {
404559,
407945,
},
["Schiffeversenker"] = {
404562,
},
["Recipe Rat Escape Attempt (DNT)"] = {
404569,
404571,
404599,
407367,
407368,
407370,
},
["Fragwürdiges Dörrfleisch"] = {
404578,
},
["Create Jerky [DNT]"] = {
404580,
},
["Verhandeln"] = {
404583,
},
["Barrierenrückschlag"] = {
404585,
404687,
410876,
},
["Sturmstampfen"] = {
404586,
404601,
404624,
},
["[DNT] Snowball Animation Controller Aura"] = {
404590,
},
["Rezeptfetzen kombinieren"] = {
404592,
407373,
},
["[DNT] Snowball Animation - Freeze"] = {
404596,
},
["[DNT] Snowball Animation - Rotate"] = {
404597,
},
["Play RTC: 10.1 - Campaign - C2 - RTC A (YGR) [DNT]"] = {
404598,
},
["Play RTC: 10.1 - Campaign - C2 - RTC B (YGR) [DNT]"] = {
404602,
},
["Play RTC: 10.1 - Campaign - C2 - RTC C (YGR) [DNT]"] = {
404608,
},
["[DNT] Specimen Tank Breakout Spawns"] = {
404609,
},
["Rezeptrattenausrüstung"] = {
404614,
},
["Undurchdringlicher Stein"] = {
404615,
404631,
},
["Geschwächte Lebenskraft"] = {
404616,
},
["[DNT] Snowball - Critter Ride Vehicle"] = {
404618,
},
["Spawn Guard [DNT]"] = {
404623,
},
["Schneidender Wirbelsturm"] = {
404626,
404627,
404629,
404630,
},
["Windelementar"] = {
404628,
},
["Schattenflamme aufladen"] = {
404632,
406719,
},
["[DNT] Move Sabellian to Endpoint"] = {
404633,
},
["[DNT] Wrathion Jump"] = {
404635,
},
["Berstender Windstoß"] = {
404639,
},
["Folie erbeuten, draußen"] = {
404641,
},
["Elementarenergie entziehen"] = {
404642,
404696,
},
["Gholnas Macht"] = {
404645,
},
["Überschallschlag"] = {
404648,
404659,
404665,
404678,
},
["Hart Backbord"] = {
404653,
404654,
404675,
},
["[DNT] Cancel Pull Aura"] = {
404656,
},
["[DNT] Sabellian Jump"] = {
404668,
},
["Silberfolie entrollen"] = {
404670,
},
["Effervestas Rauchbombe"] = {
404671,
},
["Schwalbe packen"] = {
404674,
},
["Vakans Macht"] = {
404676,
},
["Durchgang"] = {
404677,
404679,
404685,
},
["Schleim kombinieren"] = {
404680,
},
["[DNT] Ride Serpent Drake"] = {
404682,
},
["Quest Hand in [DNT]"] = {
404684,
},
["[DNT] Cheat to Phase 2"] = {
404686,
},
["[DNT] Kid hold sled"] = {
404693,
},
["(DNT) Start Conversation (To Dragon Nests)"] = {
404701,
},
["Rücklauf"] = {
404705,
404711,
},
["Leerenberührten Begleiter rufen"] = {
404706,
},
["[DNT] Void Cosmetics"] = {
404714,
},
["Ebyssian Cleanup - Wrathion [DNT]"] = {
404716,
},
["Zornberührten Begleiter rufen"] = {
404717,
},
["[DNT] Rage Cosmetics"] = {
404718,
},
["[DNT] Squirrel Missile"] = {
404719,
},
["Ebyssian Cleanup - Sabellian [DNT]"] = {
404720,
},
["Beschworene Flamme"] = {
404723,
},
["Knockback + 1 sec stun Self  [DNT]"] = {
404725,
},
["Azurstöße"] = {
404726,
},
["Dracthyr Bully Name Override [DNT]"] = {
404729,
},
["[DND] Forbidden Racing: Reach North Complete Credit"] = {
404730,
},
["[DND] Forbidden Racing: Reach 01 Complete Credit"] = {
404731,
},
["Plötzlicher Aufwind"] = {
404737,
405215,
406025,
407255,
407256,
},
["Brackiger Beschuss"] = {
404738,
404739,
},
["Kataklysmus zermahlen"] = {
404740,
},
["AUTSCH!"] = {
404742,
},
["Aura von Fyrakk"] = {
404749,
},
["Instrument der Vergeltung"] = {
404752,
},
["Vernichtender Schrei"] = {
404754,
},
["Lebendige Flammensalve"] = {
404756,
},
["Shimmermaw Trigger [DNT]"] = {
404761,
},
["Destroy [DNT]"] = {
404763,
413132,
1213650,
1235837,
1235838,
1235839,
},
["Giergetriebene Motivation"] = {
404764,
404802,
404804,
412656,
412657,
412658,
412660,
1242381,
1242382,
1242383,
1242384,
1242386,
},
["Feuer von Furorion"] = {
404766,
404767,
},
["10.1 - Ch01 - D3 - Abandon Spell"] = {
404768,
},
["Leerer Schlag"] = {
404769,
},
["Schnellkurs"] = {
404770,
404772,
404773,
404774,
404777,
404781,
404795,
},
["[DNT] Summon Flying Squirrel"] = {
404775,
},
["Vollstreckersturm"] = {
404778,
404782,
404785,
405428,
},
["Rekonstruktionsprotokoll"] = {
404779,
404799,
},
["Fyrakk nähert sich"] = {
404790,
421621,
},
["[DNT] Cancel Release Snakes Button Aura"] = {
404791,
},
["Energiesalve"] = {
404807,
},
["[DNT] Invis Tyr"] = {
404810,
},
["[DNT] Ping Wrathion - Antechamber - First Hallway Conversation"] = {
404811,
},
["Seemannslied des Schreckens"] = {
404815,
},
["[DNT]Grant Effervesta Found Kill Credit"] = {
404816,
},
["[DNT] Ping Wrathion - Antechamber - Second Hallway Conversation"] = {
404817,
},
["Flüssig wie Wasser"] = {
404818,
404824,
404826,
404914,
404915,
},
["[DNT] Ping Sabellian - Drained Djaradin Found Conversation"] = {
404822,
},
["[DNT]Trigger Queen to Walk"] = {
404823,
},
["Stagnierendes Einfrieren"] = {
404831,
},
["[DNT] Root Self Cancel (Sabellian)"] = {
404832,
},
["Stinkender heller Trank"] = {
404840,
405832,
},
["Speer hineinrammen"] = {
404841,
},
["Gather Evidence [DNT]"] = {
404842,
},
["[DNT] Ping Wrathion -  Upper Platform Entrance Staircase Conversation"] = {
404850,
},
["Windwiderstand"] = {
404853,
},
["Stoßende Winde"] = {
404855,
},
["Schaden verstärkt Geschwindigkeitsaura"] = {
404856,
},
["[DNT] Ping Wrathion - Lower Platform Staircase Conversation"] = {
404857,
},
["[DNT] Wind Resistance"] = {
404858,
},
["Sporenhirte"] = {
404859,
405727,
405728,
405729,
405734,
},
["Belligerent Dracthyr Ping [DNT]"] = {
404860,
},
["Schuhsturmschuhmerang"] = {
404862,
404888,
404893,
404895,
},
["[DNT] Updraft Trigger"] = {
404887,
},
["Wabernde Flamme"] = {
404896,
404897,
404910,
},
["Schicksalsspiegel"] = {
404908,
412774,
413786,
},
["[DNT] Paint Pool"] = {
404918,
},
["Geysirsalve"] = {
404919,
404924,
404928,
404934,
},
["Kapitänspflichten"] = {
404922,
},
["Captain's Duty [DNT]"] = {
404926,
},
["Captain's Lament [DNT]"] = {
404927,
},
["Kapitänsrage"] = {
404932,
},
["Aufwärts streben"] = {
404933,
},
["Amethystrunenschloss"] = {
404937,
},
["[DNT]Conduit Stalker Visual Aura"] = {
404944,
},
["Zusätzliche Talentauswahl"] = {
404946,
},
["Verheerendes Verwunden"] = {
404947,
404951,
404978,
404979,
404980,
404981,
404982,
},
["Lavaebene"] = {
404950,
},
["Leitenden Forscher Sytorian beschwören"] = {
404952,
},
["[DNT] Ping Wrathion - Talonstalker Kavia Conversation"] = {
404953,
},
["[DNT] Root Self Cancel (Wrathion)"] = {
404956,
},
["[DNT] Ping Kavia - Talonstalker Kavia Conversation"] = {
404963,
},
["Beben bei allen Spielercharakteren beenden"] = {
404964,
},
["[DNT] Salute Cancel (Talonstalker Kavia)"] = {
404965,
},
["[DNT] Throw Rock Vehicle"] = {
404968,
},
["Infusorsplitter werfen"] = {
404970,
},
["[DNT] Infuser Shard Impact"] = {
404971,
},
["Burst [DNT]"] = {
404974,
},
["[DNT] Cancel Rock Vehicle Aura"] = {
404976,
},
["Abklingzeit von 'Schockdrosselnder Seeleninhalierer'"] = {
404984,
},
["Totem aktivieren"] = {
404989,
404991,
404992,
404993,
},
["Captain's Demise [DNT]"] = {
404994,
404997,
404999,
},
["Step 2A1 - Destroy Fire Portal Clue Conversation"] = {
405000,
},
["Step 2B - Grand Fire Portal Destroy Clue Conversation"] = {
405002,
},
["Schleimsauger 2000"] = {
405006,
405032,
405038,
405054,
405104,
405190,
405200,
405217,
},
["Voraxian beschwören"] = {
405007,
},
["Drachen herausziehen"] = {
405015,
},
["[DNT] Pull Kite Beam"] = {
405017,
},
["Zorn der Ordnung"] = {
405020,
},
["[DNT] Shaman Elemental Totem Vis"] = {
405021,
},
["Channel: Shadowlava [DNT]"] = {
405028,
},
["[DNT] Kite Explode"] = {
405035,
},
["[DNT] Kite Missile - 001"] = {
405039,
},
["Lodernder Aufstieg"] = {
405040,
405041,
},
["Instabile Essenz"] = {
405042,
405063,
405074,
405077,
407327,
407452,
407499,
408462,
408486,
408559,
412045,
413550,
1232577,
1232578,
1292506,
},
["Ballistische Schattenflamme"] = {
405043,
405048,
},
["[DNT] Kite Missile - 002"] = {
405045,
},
["[DNT] Kite Missile - 003"] = {
405046,
},
["[DNT] Kite Missile - 004"] = {
405047,
},
["[DNT] Summon Wood Piece"] = {
405051,
},
["Aberrus Eingang RP Gespräch Szene 5"] = {
405052,
},
["Test Spell - DJT"] = {
405053,
},
["Aberrus Eingang RP Gespräch Szene 6"] = {
405060,
},
["Verdunkelter Elementarkern"] = {
405064,
},
["Summender Kugelkern"] = {
405066,
405211,
},
["Area Trigger: Player Placement [DNT]"] = {
405071,
},
["Umhüllung der Schattenflamme"] = {
405076,
405764,
405765,
405766,
406753,
406764,
406770,
},
["Verfaulender Hut"] = {
405081,
},
["Verweilende Umbra"] = {
405083,
405084,
},
["Schwelende Wut"] = {
405091,
406144,
406165,
411738,
411739,
},
["[DNT] Play Scene - Raid Finale"] = {
405106,
412925,
},
["Glück des Beschwörers"] = {
405107,
405149,
405150,
405151,
405152,
405153,
405154,
405155,
405156,
405157,
405158,
405159,
405160,
405161,
405170,
405172,
405173,
405174,
405175,
405176,
405178,
405179,
405180,
405181,
405182,
405183,
},
["Kauterisierender Schild"] = {
405109,
},
["Krustenverhexung"] = {
405115,
405122,
405137,
405143,
405283,
406675,
},
["Frostblinzeln"] = {
405117,
},
["[DNT] Raid Finale Rewatch Complete"] = {
405119,
},
["Metamorphes Serevitvorkommen"] = {
405120,
},
["Metamorphes Drakoniumvorkommen"] = {
405121,
},
["Flackernde Hochblume"] = {
405123,
},
["Flackernder Blasenmohn"] = {
405124,
},
["Flackerndes Steinbrich"] = {
405126,
},
["Flackernde Krümmrinde"] = {
405127,
},
["Metamorphes Vorkommen überladen"] = {
405131,
405140,
},
["Flackerndes Kraut überladen"] = {
405134,
},
["Kriegshundsinne"] = {
405136,
},
["Generic Aura"] = {
405139,
423908,
423909,
424991,
426791,
426792,
426794,
1226686,
1226687,
1226688,
1227008,
1227015,
},
["[DNT] Critter Ping"] = {
405144,
},
["[DNT] Summon Chilled Squirrel"] = {
405145,
},
["Test Spell 1 [DNT]"] = {
405162,
415420,
1223653,
1231365,
},
["[DNT] Ping Sabellian - Djaradin Killed"] = {
405164,
},
["Taschenelementarkern"] = {
405165,
},
["Explosion des verdunkelten Elementarkerns"] = {
405167,
},
["[DNT] Ping Wrathion - Before Final Room Conversation"] = {
405177,
},
["[DNT] Cosmetic State Dead"] = {
405186,
449719,
},
["[DNT] Play Scene - The Choosing"] = {
405188,
},
["[DNT] Portal Effect: Seat of the Aspects"] = {
405192,
},
["Portal: Sitz der Aspekte"] = {
405193,
},
["[DNT] Unstable Eruption"] = {
405195,
},
["[DNT] Credit: Portal taken to the Seat of the Aspects"] = {
405196,
},
["Zunehmendes Summen"] = {
405197,
},
["Kugel aktiviert"] = {
405201,
405202,
},
["Plüschbär"] = {
405203,
405204,
},
["Quadrathalter"] = {
405205,
},
["Splitterschock"] = {
405207,
405213,
405214,
},
["[DNT] Mouse on Head"] = {
405208,
},
["[DNT] Intruders Become Aggressive (BRS)"] = {
405224,
},
["Sporadische Anpassungsfähigkeit"] = {
405226,
405232,
406793,
406795,
},
["[DNT]Banish Nevroll"] = {
405234,
},
["Sytorian Death [DNT]"] = {
405239,
},
["Teleport to Reorient Player [DNT]"] = {
405254,
},
["Orb Visibility [DNT]"] = {
405258,
},
["Voraxian and Veritistrasz [DNT]"] = {
405259,
},
["Uraltes Portal: Die Verbotene Insel"] = {
405260,
},
["Gunst der Drachenschuppen"] = {
405261,
},
["Cancel Envoy Rep Buffs [DND]"] = {
405262,
},
["Gunst von Iskaara"] = {
405263,
},
["Gunst von Maruukai"] = {
405264,
},
["Gunst von Valdrakken"] = {
405265,
},
["Kill Credit: Shadowflame Spark [DNT]"] = {
405270,
},
["Angeln am widerwärtigen Bottich"] = {
405274,
},
["Bottichangeln"] = {
405275,
},
["Arkaner Spalter"] = {
405281,
405306,
405315,
405341,
},
["Flüstern entlassen"] = {
405282,
},
["Schnipp, schnipp!"] = {
405288,
},
["Dummy Channel Aura [DNT]"] = {
405294,
},
["Crabby Totem Spawn [DNT]"] = {
405297,
405298,
405299,
},
["Widerwärtigen Bottich beschwören"] = {
405301,
},
["Patroclosa Dutiful Ping [DNT]"] = {
405302,
},
["s"] = {
405304,
},
["Erima schließt sich dem Gespräch an"] = {
405308,
},
["Phase: Not in Combat [DNT]"] = {
405309,
1218437,
},
["Totemermächtigung"] = {
405313,
},
["Uralter Zorn"] = {
405316,
406172,
},
["Squishable Aura [DNT]"] = {
405318,
},
["Passagiere 1 und 2 anpingen"] = {
405323,
},
["Dunkle Kunstfertigkeit"] = {
405327,
},
["Münzen gießen"] = {
405328,
},
["Unheilvolle Saat"] = {
405330,
},
["Schutz der See"] = {
405331,
},
["Bebendes Gebrüll"] = {
405332,
405336,
405349,
},
["Urzeitlichen Stein verstärken"] = {
405335,
},
["Hold Shield [DNT]"] = {
405338,
},
["Tauren Name Change [DNT]"] = {
405339,
},
["Aggressive Felsviper"] = {
405342,
405344,
},
["Centaur Name Change [DNT]"] = {
405343,
},
["Azuregos' Stab"] = {
405346,
},
["Smaragdgrüne Infusion"] = {
405351,
405352,
},
["Drop Shield [DNT]"] = {
405354,
},
["Gewänder des schwarzen Drachenschwarms"] = {
405356,
},
["Scout Ping [DNT]"] = {
405357,
},
["Fliegt hoch!"] = {
405358,
},
["Lanceable [DNT]"] = {
405369,
405370,
1218595,
1218596,
1264504,
1264507,
},
["Arcane Appearance (DNT)"] = {
405373,
},
["Quests markieren und Kampagne überspringen"] = {
405374,
},
["[DNT] Ground Shadow Aura"] = {
405376,
},
["Kette senkt sich"] = {
405377,
405379,
405380,
405384,
405386,
405387,
405399,
405400,
405401,
405402,
405403,
405404,
},
["Teleport zur Verbotenen Insel"] = {
405381,
},
["Patroclosa Guilty Ping [DNT]"] = {
405382,
},
["Schattenflammenkontamination"] = {
405394,
406779,
406780,
},
["Unstillbare Wut"] = {
405407,
438041,
},
["Grünes Leuchten"] = {
405408,
},
["[DNT] Mushroom Visual"] = {
405411,
414597,
},
["Totem der Wasserfontäne"] = {
405417,
405647,
406756,
406759,
},
["Wasserdüse"] = {
405419,
},
["Blutrote Infusion"] = {
405420,
405421,
},
["Elemente entziehen"] = {
405424,
},
["Chapter Skip Prompt (DNT)"] = {
405429,
405585,
},
["Düstere Feuersbrunst"] = {
405437,
405458,
405630,
407293,
},
["Taktische Zerstörung"] = {
405438,
405439,
406202,
406205,
406206,
406207,
406354,
406356,
406361,
406457,
406512,
406678,
413378,
},
["Portalteleport"] = {
405442,
405443,
405445,
406803,
406808,
406810,
407306,
407307,
407308,
},
["Temporalinfusion"] = {
405444,
405446,
},
["Prismatische Infusion"] = {
405449,
405451,
},
["Steininfusion"] = {
405454,
405455,
},
["Drachenfeuerfallen"] = {
405459,
405462,
405466,
405731,
405736,
406539,
406704,
406709,
409480,
411188,
417223,
417225,
417229,
},
["Sprung 2"] = {
405463,
},
["Sprung 3"] = {
405464,
},
["Sprung 4"] = {
405465,
},
["Luft schnappen"] = {
405467,
},
["Im Kampf gefangen"] = {
405468,
},
["Steinwurmschlüpfling"] = {
405469,
},
["Rockworm Hatchling: Target Selector [DNT]"] = {
405472,
},
["Gauntlet Checker [DNT]"] = {
405475,
},
["Acid Spit: Target Selector [DNT]"] = {
405476,
},
["Rubinlicht"] = {
405477,
},
["[DNT] Ambergrease Visual"] = {
405479,
},
["Hilfe des grünen Drachenschwarms"] = {
405480,
405481,
405489,
405495,
},
["Rubinroter Drachenschwarm"] = {
405487,
},
["[DNT]Deactivate All Dragonfire Traps"] = {
405488,
},
["Flüchtige Galle"] = {
405492,
405586,
405599,
405600,
405601,
410019,
413068,
},
["[DNT] Disintegrate"] = {
405494,
},
["Obsidianlicht"] = {
405496,
},
["Schwarzer Drachenschwarm"] = {
405498,
},
["Death Knight Blood 10.1 Class Set 2pc"] = {
405499,
},
["Death Knight Blood 10.1 Class Set 4pc"] = {
405500,
},
["Death Knight Frost 10.1 Class Set 2pc"] = {
405501,
},
["Death Knight Frost 10.1 Class Set 4pc"] = {
405502,
},
["Death Knight Unholy 10.1 Class Set 2pc"] = {
405503,
},
["Death Knight Unholy 10.1 Class Set 4pc"] = {
405504,
},
["Demon Hunter Havoc 10.1 Class Set 2pc"] = {
405505,
},
["Rosie wählen"] = {
405506,
},
["Demon Hunter Havoc 10.1 Class Set 4pc"] = {
405507,
},
["Demon Hunter Vengeance 10.1 Class Set 2pc"] = {
405508,
},
["Demon Hunter Vengeance 10.1 Class Set 4pc"] = {
405509,
},
["Druid Balance 10.1 Class Set 2pc"] = {
405510,
},
["Druid Balance 10.1 Class Set 4pc"] = {
405511,
},
["Druid Feral 10.1 Class Set 2pc"] = {
405512,
},
["Druid Feral 10.1 Class Set 4pc"] = {
405513,
},
["Druid Guardian 10.1 Class Set 2pc"] = {
405514,
},
["Druid Guardian 10.1 Class Set 4pc"] = {
405515,
},
["Druid Restoration 10.1 Class Set 2pc"] = {
405516,
},
["Druid Restoration 10.1 Class Set 4pc"] = {
405517,
},
["Evoker Devastation 10.1 Class Set 2pc"] = {
405518,
},
["Evoker Devastation 10.1 Class Set 4pc"] = {
405519,
},
["Evoker Preservation 10.1 Class Set 2pc"] = {
405520,
},
["Herdtotem von Morqut"] = {
405521,
},
["Evoker Preservation 10.1 Class Set 4pc"] = {
405522,
},
["Glibbi wählen"] = {
405523,
},
["Hunter Beast Mastery 10.1 Class Set 2pc"] = {
405524,
},
["Hunter Beast Mastery 10.1 Class Set 4pc"] = {
405525,
},
["Hunter Marksmanship 10.1 Class Set 2pc"] = {
405526,
},
["Hunter Marksmanship 10.1 Class Set 4pc"] = {
405527,
},
["Hunter Survival 10.1 Class Set 2pc"] = {
405528,
},
["Gregg wählen"] = {
405529,
},
["Hunter Survival 10.1 Class Set 4pc"] = {
405530,
},
["Mage Arcane 10.1 Class Set 2pc"] = {
405532,
},
["Mage Arcane 10.1 Class Set 4pc"] = {
405533,
},
["Mage Fire 10.1 Class Set 2pc"] = {
405534,
},
["Mage Fire 10.1 Class Set 4pc"] = {
405535,
},
["Mage Frost 10.1 Class Set 2pc"] = {
405536,
},
["Mage Frost 10.1 Class Set 4pc"] = {
405538,
},
["Monk Brewmaster 10.1 Class Set 2pc"] = {
405539,
},
["Monk Brewmaster 10.1 Class Set 4pc"] = {
405540,
},
["Monk Mistweaver 10.1 Class Set 2pc"] = {
405541,
},
["Monk Mistweaver 10.1 Class Set 4pc"] = {
405542,
},
["Monk Windwalker 10.1 Class Set 2pc"] = {
405543,
},
["Monk Windwalker 10.1 Class Set 4pc"] = {
405544,
},
["Paladin Holy 10.1 Class Set 2pc"] = {
405545,
},
["Paladin Holy 10.1 Class Set 4pc"] = {
405546,
},
["Paladin Protection 10.1 Class Set 2pc"] = {
405547,
},
["Paladin Protection 10.1 Class Set 4pc"] = {
405548,
},
["Paladinklassenset 10.1, Vergeltung, 2 Teile"] = {
405549,
},
["Paladinklassenset 10.1, Vergeltung, 4 Teile"] = {
405550,
},
["Priest Discipline 10.1 Class Set 2pc"] = {
405551,
},
["Priest Discipline 10.1 Class Set 4pc"] = {
405553,
},
["Priest Holy 10.1 Class Set 2pc"] = {
405554,
},
["Priest Holy 10.1 Class Set 4pc"] = {
405556,
},
["Priest Shadow 10.1 Class Set 2pc"] = {
405557,
},
["Priest Shadow 10.1 Class Set 4pc"] = {
405558,
},
["Rogue Assassination 10.1 Class Set 2pc"] = {
405559,
},
["Rogue Assassination 10.1 Class Set 4pc"] = {
405560,
},
["Rogue Outlaw 10.1 Class Set 2pc"] = {
405561,
},
["Rogue Outlaw 10.1 Class Set 4pc"] = {
405562,
},
["Rogue Subtlety 10.1 Class Set 2pc"] = {
405563,
},
["Rogue Subtlety 10.1 Class Set 4pc"] = {
405564,
},
["Shaman Elemental 10.1 Class Set 2pc"] = {
405565,
},
["Shaman Elemental 10.1 Class Set 4pc"] = {
405566,
},
["Shaman Enhancement 10.1 Class Set 2pc"] = {
405567,
},
["Shaman Enhancement 10.1 Class Set 4pc"] = {
405568,
},
["Shaman Restoration 10.1 Class Set 2pc"] = {
405569,
},
["Shaman Restoration 10.1 Class Set 4pc"] = {
405570,
},
["Warlock Affliction 10.1 Class Set 2pc"] = {
405571,
},
["Warlock Affliction 10.1 Class Set 4pc"] = {
405572,
},
["Warlock Demonology 10.1 Class Set 2pc"] = {
405573,
},
["Warlock Demonology 10.1 Class Set 4pc"] = {
405574,
},
["Warlock Destruction 10.1 Class Set 2pc"] = {
405575,
},
["Warlock Destruction 10.1 Class Set 4pc"] = {
405576,
},
["Kriegerklassenset 10.1, Waffen, 2 Teile"] = {
405577,
},
["Kriegerklassenset 10.1, Waffen, 4 Teile"] = {
405578,
410191,
},
["Kriegerklassenset 10.1, Furor, 2 Teile"] = {
405579,
},
["Kriegerklassenset 10.1, Furor, 4 Teile"] = {
405580,
},
["Kriegerklassenset 10.1, Schutz, 2 Teile"] = {
405581,
},
["Kriegerklassenset 10.1, Schutz, 4 Teile"] = {
405582,
},
["Rosie beschwören"] = {
405583,
405584,
},
["Gregg beschwören"] = {
405587,
405588,
},
["Glibbi beschwören"] = {
405589,
405590,
},
["Teile bergen"] = {
405592,
408136,
},
["Tiefgrünes Licht"] = {
405594,
},
["Magmaüberschuss"] = {
405595,
405596,
405675,
405676,
405678,
405679,
405689,
405690,
405691,
},
["Grüner Drachenschwarm"] = {
405598,
},
["Azurblaues Licht"] = {
405604,
},
["[DNT] Start Taxi Path"] = {
405605,
},
["Azurblauer Drachenschwarm"] = {
405606,
},
["Richter, Geschworener und Henker"] = {
405607,
406157,
453433,
1253174,
1253175,
},
["Geringe Smaragdresonanz"] = {
405608,
},
["Bronzelicht"] = {
405609,
},
["Bronzener Drachenschwarm"] = {
405610,
},
["Geringe Azurresonanz"] = {
405611,
},
["Geringe Bronzeresonanz"] = {
405612,
},
["Geringe Rubinresonanz"] = {
405613,
},
["Münzziel"] = {
405614,
},
["Geringe Obsidianresonanz"] = {
405615,
},
["Ignaras Zorn"] = {
405618,
406585,
},
["Black Dragonflight Cover [DNT]"] = {
405624,
},
["Himmelskreischer"] = {
405625,
},
["Eierkorb"] = {
405628,
},
["Himmelskreischer einsetzen"] = {
405629,
},
["Stürmische Wut"] = {
405632,
},
["Rückkopplungsschleife"] = {
405633,
1270061,
1270062,
1270064,
},
["Ei-nmaliges Drachenreiten"] = {
405634,
},
["Reliquiar-Schriftrolle der Wahrnehmung"] = {
405637,
},
["Essenz der Wahrsagung"] = {
405638,
},
["Azur-Aufzeichnungskristall"] = {
405639,
},
["Düstere Verbrennung"] = {
405640,
},
["Sengendes Zwielicht"] = {
405641,
405642,
405643,
},
["Einhüllende Hitze"] = {
405644,
405645,
},
["Illusorische Verzierung: Sporen"] = {
405650,
405658,
},
["Entfesselte Dunkelheit"] = {
405661,
},
["Quests markieren und Kampagne überspringen – Ein gespaltener Hort"] = {
405662,
},
["Teleport zur Verbotenen Insel (Morqutdorf)"] = {
405664,
},
["ICR - Feuerkanalisierung"] = {
405666,
},
["Create Test Ring Test"] = {
405667,
},
["Unnachgiebiger Hass"] = {
405670,
405681,
405685,
},
["Befehl: Eruption"] = {
405693,
405694,
},
["Nach Spielern suchen - 100 Meter - Überprüft Kanal"] = {
405700,
},
["Wirbelnde Schattenflamme"] = {
405702,
405704,
405709,
},
["Objekt in der Nähe"] = {
405703,
405725,
},
["[DNT] Kill Credit: Nest Pieces"] = {
405706,
405710,
405711,
405712,
405713,
},
["Geschenk von To'no"] = {
405714,
},
["Löschpulver halten"] = {
405715,
},
["Löschpulver werfen"] = {
405716,
},
["Gefäß mit Steinchen"] = {
405718,
},
["Stinkbombe der Niffen"] = {
405719,
405724,
405749,
405762,
},
["Hat Feuer gefangen!"] = {
405720,
},
["Urzeitlichen Stein brechen"] = {
405721,
405774,
405777,
405906,
408818,
},
["Grundlagen des Gürteltierrollers"] = {
405722,
},
["Vorwärtsbeschleunigung"] = {
405723,
408096,
408661,
},
["Triebwerksheulen"] = {
405726,
},
["Silberne Schmuckstücke der Hakkari anbieten"] = {
405730,
},
["Goldene Schmuckstücke der Hakkari anbieten"] = {
405732,
},
["Bronzefarbene Schmuckstücke der Hakkari anbieten"] = {
405733,
},
["Cannon Spawns [DNT]"] = {
405735,
405740,
405741,
405742,
405743,
405744,
405745,
},
["Versteinerungsumkehrung"] = {
405737,
},
["Lila Schmuckstücke der Hakkari anbieten"] = {
405738,
},
["Orangefarbene Schmuckstücke der Hakkari anbieten"] = {
405739,
},
["Zauberhaftes Ei"] = {
405747,
},
["Schlüpfendes Ei"] = {
405750,
},
["[DNT] Alexstrasza Advice Script"] = {
405753,
},
["Rollender Schub"] = {
405754,
},
["Impulsiver Satz"] = {
405755,
407755,
},
["Innerstes Licht"] = {
405757,
},
["Bananenbreitseite"] = {
405760,
405769,
405770,
406480,
406564,
406565,
406569,
406571,
406572,
406576,
406577,
406578,
406579,
406580,
406582,
406611,
406612,
406613,
406614,
406615,
406616,
406617,
406618,
406620,
406621,
406622,
406623,
406624,
406625,
406626,
406627,
406628,
406629,
406630,
406631,
406632,
406633,
},
["Rechtschaffenheit des Titanenhüters"] = {
405761,
},
["[DNT] Enable Dark Whispers"] = {
405771,
},
["[DNT] Enable Twisted Earth"] = {
405772,
},
["[DNT] Enable Calamitous Strike"] = {
405773,
},
["[DNT] Enable Sweeping Shadows"] = {
405775,
},
["[DNT] Enable Touch of Corruption"] = {
405776,
},
["[DNT] Enable Sunder Reality"] = {
405779,
},
["[DNT] Enable Quaking Fissure"] = {
405781,
},
["Carrying Body [DNT]"] = {
405782,
},
["Altert schnell"] = {
405783,
},
["Abwerfen!"] = {
405784,
},
["[DNT] Enable Umbral Annihilation"] = {
405785,
},
["4 Feuer"] = {
405786,
},
["3 Feuer"] = {
405787,
},
["2 Feuer"] = {
405788,
},
["Stinkig!"] = {
405789,
},
["Blue Dragonflight Cover [DNT]"] = {
405792,
},
["1 Feuer"] = {
405793,
},
["Bronze Dragonflight Cover [DNT]"] = {
405794,
},
["Erwachendes Mammut"] = {
405795,
},
["Green Dragonflight Cover [DNT]"] = {
405796,
},
["Summon Boarders [DNT]"] = {
405797,
},
["Chest Cover [DNT]"] = {
405800,
},
["Baton des Sporenhüters"] = {
405803,
},
["Urzeitlichen Stein herausziehen"] = {
405805,
406002,
},
["Kaboom! (DNT)"] = {
405806,
},
["Shaohaos Lektion - Zorn"] = {
405807,
},
["Shaohaos Lektion - Zweifel"] = {
405808,
},
["Shaohaos Lektion - Angst"] = {
405809,
},
["Shaohaos Lektion - Verzweiflung"] = {
405810,
},
["[DNT] Disperse Shadowflame"] = {
405811,
405895,
},
["Golems beleben"] = {
405812,
405816,
405877,
405878,
408194,
},
["Sayges dunkles Schicksal"] = {
405815,
},
["[DNT] Ring Visual"] = {
405818,
},
["Aufgeladenes Schlitzen"] = {
405824,
1236348,
},
["Leitungsleuchtfeuer"] = {
405828,
},
["[DNT] Whelp - Bronze"] = {
405836,
},
["[DNT] Whelp - Blue"] = {
405837,
},
["[DNT] Whelp - Green"] = {
405838,
},
["[DNT] Whelp - Red"] = {
405839,
},
["[DNT] Totem Despawn"] = {
405841,
413722,
},
["Gefäß mit Steinchen beschwören"] = {
405842,
411946,
411968,
411970,
411971,
},
["Krug beschwören"] = {
405843,
},
["[DNT] Whelp Daycare - Whelp Racing - Bronze - Launch (OJF)"] = {
405844,
},
["[DNT] Whelp Daycare - Whelp Racing - Blue - Launch (OJF)"] = {
405845,
},
["[DNT] Whelp Daycare - Whelp Racing - Green - Launch (OJF)"] = {
405846,
},
["Transmutieren: Dracothyst"] = {
405847,
},
["[DNT] Whelp Daycare - Whelp Racing - Red - Launch (OJF)"] = {
405848,
},
["Erste Folie erhalten"] = {
405852,
},
["Geschenkmarke"] = {
405853,
},
["[DNT] Has Thrown Jar of Gravel Recently"] = {
405855,
},
["Komplimente machen"] = {
405857,
},
["Taming the Elderwing [DNT]"] = {
405858,
},
["Give Need to Self + Emote [DNT]"] = {
405859,
406107,
},
["Egg Basket WD"] = {
405864,
},
["Egg Basket VD"] = {
405865,
},
["Egg Basket PD"] = {
405866,
},
["Wasser abwerfen"] = {
405872,
},
["[DNT] Periodic Summon"] = {
405875,
},
["Kessel der entzogenen Fäulnis"] = {
405879,
405892,
},
["Jump Aura [DNT]"] = {
405880,
405881,
},
["Partie verlassen"] = {
405882,
},
["Drachenfeuerfalle aktivieren"] = {
405883,
405884,
405886,
405891,
405912,
405919,
406130,
411125,
},
["[DNT] Fire Spot"] = {
405885,
},
["Zuckende Flammen"] = {
405894,
},
["Rolling Out End Callout (DNT)"] = {
405897,
},
["Agrul beschwören"] = {
405898,
405899,
407152,
407153,
408819,
408820,
},
["Persii"] = {
405901,
},
["[DNT] Summon Area Denial"] = {
405903,
},
["[DNT] Periodic Summon Area Denial"] = {
405904,
},
["Windblick"] = {
405907,
},
["Rooted (DNT)"] = {
405910,
},
["Siechende Verwundbarkeit"] = {
405914,
413597,
},
["Create Phial of Elemental Chaos Q1 (DNT)"] = {
405916,
},
["Entsetzliches Sperrfeuer"] = {
405917,
405921,
405922,
},
["Feurige Implosion"] = {
405918,
},
["Chronotasche"] = {
405924,
405927,
},
["[DNT]Golem Dissolve In"] = {
405928,
},
["[DNT] Smelly Location Visual"] = {
405932,
},
["Create Sheridon Hastle Effects  [DNT]"] = {
405935,
},
["Socrethars List"] = {
405936,
},
["Trainingsmatrix der Titanen V"] = {
405937,
},
["Kollabierte Schatten"] = {
405939,
},
["Brodelnder Sturzflug"] = {
405940,
405961,
406059,
},
["Temporales Abscheren"] = {
405944,
406408,
},
["Chronorückstoß"] = {
405946,
},
["Kreischender Niedergang"] = {
405948,
},
["Schutze unterbrechen"] = {
405949,
},
["Technik der Sargerei"] = {
405955,
},
["Drachenfeuerfalle entschärfen"] = {
405956,
},
["Flame Trail [DNT]"] = {
405958,
},
["[DNT] Bronk ride cart"] = {
405959,
},
["Voraussicht der Ahnen"] = {
405960,
},
["Schmutzatem"] = {
405962,
},
["[DNT] Rare Announce"] = {
405964,
405973,
405975,
405978,
405979,
405980,
405981,
405982,
405983,
405984,
405985,
405986,
405987,
405988,
405989,
405990,
},
["Äonenfragmente"] = {
405965,
405968,
405970,
406179,
},
["Abandon (DNT)"] = {
405966,
406117,
406181,
408456,
409336,
409407,
457960,
1290778,
},
["Geflügelter Sprung"] = {
405967,
},
["Schuppenblocken"] = {
405969,
},
["Mit Amythora trainieren"] = {
405972,
},
["Pfotengemachte Winterpelzreagenzientasche"] = {
405974,
},
["Trümmerwurf"] = {
405976,
},
["[DNT] Unearthed Smelly Visual"] = {
405977,
406037,
406039,
406040,
406048,
407626,
},
["[DNT] Carrying Sack"] = {
405991,
465013,
},
["Create Charged Phial of Alacrity Q1 (DNT)"] = {
406003,
},
["Create Phial of Tepid Versatility Q2 (DNT)"] = {
406004,
},
["Create Phial of the Eye in the Storm Q2 (DNT)"] = {
406005,
},
["Create Phial of Still Air Q2 (DNT)"] = {
406006,
},
["Create Phial of Icy Preservation Q2 (DNT)"] = {
406007,
},
["Create Iced Phial of Corrupting Rage Q2 (DNT)"] = {
406008,
},
["Create Phial of Charged Isolation Q2 (DNT)"] = {
406009,
},
["Create Phial of Static Empowerment Q2 (DNT)"] = {
406010,
},
["Create Phial of Glacial Fury Q2 (DNT)"] = {
406011,
},
["Create Phial of Elemental Chaos Q2 (DNT)"] = {
406012,
},
["Create Charged Phial of Alacrity Q2 (DNT)"] = {
406013,
},
["Create Phial of Tepid Versatility Q3 (DNT)"] = {
406014,
},
["Create Phial of the Eye in the Storm Q3 (DNT)"] = {
406015,
},
["Create Phial of Still Air Q3 (DNT)"] = {
406016,
},
["Create Phial of Icy Preservation Q3 (DNT)"] = {
406017,
},
["Create Iced Phial of Corrupting Rage Q3 (DNT)"] = {
406018,
},
["Create Phial of Charged Isolation Q3 (DNT)"] = {
406019,
},
["Create Phial of Static Empowerment Q3 (DNT)"] = {
406020,
},
["Create Phial of Glacial Fury Q3 (DNT)"] = {
406021,
},
["Create Phial of Elemental Chaos Q3 (DNT)"] = {
406022,
},
["Create Charged Phial of Alacrity Q3 (DNT)"] = {
406023,
},
["Air Rune [DNT]"] = {
406028,
},
["Rune Lock Aura Ping [DNT]"] = {
406029,
},
["Rune Lock Aura Clear All [DNT]"] = {
406030,
406063,
},
["Urzeitliches Juweliersset"] = {
406032,
},
["[DNT] Shell"] = {
406033,
},
["Urzeitlicher Amboss"] = {
406034,
},
["Felsbrocken zerschmettern"] = {
406036,
406038,
},
["Nährende Sande"] = {
406041,
406043,
406054,
},
["[DNT] Activate"] = {
406042,
},
["[DNT] Trigger VFX"] = {
406044,
406060,
},
["Earth Rune [DNT]"] = {
406045,
},
["Fire Rune [DNT]"] = {
406046,
},
["Water Rune [DNT]"] = {
406047,
},
["Angreifender Felswurm"] = {
406049,
},
["[DNT] Fire Storm Boss Cosmetic Idle"] = {
406050,
},
["[DNT] Wind Gust"] = {
406051,
},
["[DNT] Smelly Location Agrul Ping"] = {
406052,
},
["Stinkendes Ding beschwören"] = {
406053,
},
["Wounded [DNT]"] = {
406056,
410173,
},
["[DNT] Totem Summon"] = {
406070,
},
["[DNT] Summon Weekly (ZCS)"] = {
406071,
},
["[DNT] Summon Bogg (ZCS)"] = {
406072,
},
["Dig Complete - ALL [DNT]"] = {
406075,
},
["Gefunden im All"] = {
406076,
1288240,
},
["Obsidiankampfhorn"] = {
406077,
},
["Grundlagen des Himmelskreischers"] = {
406079,
},
["Schneller Aufstieg"] = {
406080,
},
["Position halten"] = {
406081,
},
["Gleiterflügel aufspannen"] = {
406082,
},
["[DNT] Launch Quest: Heritage Armors"] = {
406085,
},
["Wolf zügeln"] = {
406087,
406088,
406090,
406096,
413257,
},
["Air Marker [DNT]"] = {
406089,
},
["Earth Marker [DNT]"] = {
406091,
},
["Fire Marker [DNT]"] = {
406092,
},
["Water Marker [DNT]"] = {
406093,
},
["Federkiel ermächtigen"] = {
406094,
},
["Rune Lock Aura Set Up [DNT]"] = {
406097,
},
["[DNT] Consume Buff"] = {
406099,
},
["Temporale Rückkopplung"] = {
406100,
429363,
},
["Ping für Agrul zum Zielort bewegen"] = {
406103,
},
["Hier graben!"] = {
406104,
},
["Hilfreicher Drogbar"] = {
406105,
},
["Drakonischer Phiolenkessel"] = {
406106,
},
["Schattenflammenwappen des verzauberten Welpen"] = {
406108,
},
["Azuregos Arrives (DNT)"] = {
406115,
},
["[DNT] Tracking Quest: Human Heritage"] = {
406118,
},
["[DNT] Tracking Quest: Orc Heritage"] = {
406119,
},
["[DNT] Tracking Quest: Goblin Heritage"] = {
406121,
},
["[DNT] Tracking Quest: Worgen Heritage"] = {
406122,
},
["[DNT] Tracking Quest: Tauren Heritage"] = {
406123,
},
["Dampfend"] = {
406124,
},
["[DNT] Tracking Quest: Gnome Heritage"] = {
406126,
},
["[DNT] Tracking Quest: Blood Elf Heritage"] = {
406127,
},
["[DNT] Tracking Quest: Dwarf Heritage"] = {
406128,
},
["Schreckliche Illusion"] = {
406133,
},
["[DNT] Loot Specialist Spawn Visual"] = {
406134,
},
["Feuer kanalisieren"] = {
406138,
},
["Chikokon"] = {
406139,
406220,
432772,
451299,
1260681,
},
["Gestohlene Beute!"] = {
406142,
473536,
},
["Untersucht Beute"] = {
406143,
},
["Schattenlavaschlag"] = {
406145,
406332,
406333,
456711,
},
["KC: Papers 1 [DNT]"] = {
406148,
},
["KC: Papers 2 [DNT]"] = {
406149,
},
["KC: Papers 3 [DNT]"] = {
406150,
},
["Verdammnisflammen"] = {
406151,
406152,
406153,
406322,
406851,
408857,
},
["Herz des Kreuzfahrers"] = {
406154,
},
["Lehren des Lichts"] = {
406156,
},
["Göttliche Hilfstruppe"] = {
406158,
408386,
},
["Lavavortex"] = {
406160,
406321,
},
["[DND] Forbidden Racing: Reach 02 Complete Credit"] = {
406166,
},
["[DND] Forbidden Racing: Reach 03 Complete Credit"] = {
406167,
},
["[DND] Forbidden Racing: Reach 04 Complete Credit"] = {
406168,
},
["[DND] Forbidden Racing: Reach 05 Complete Credit"] = {
406169,
},
["[DND] Forbidden Racing: Reach 06 Complete Credit"] = {
406170,
},
["[DND] Kill Credit: Above Easy"] = {
406171,
},
["Drachenschuppenkatalogisierungskamera"] = {
406174,
406175,
406176,
},
["Urzeitliche Ermächtigung"] = {
406177,
406208,
406240,
406336,
},
["Zeithieb"] = {
406183,
},
["[DNT] Talking Head Conversation Step 1"] = {
406184,
},
["Schattenflammenschutz"] = {
406201,
},
["[DNT] Air Storm Boss Cosmetic Idle"] = {
406203,
},
["[DNT] Talking Head Conversation Step 2"] = {
406204,
406216,
},
["Windspeer"] = {
406209,
},
["Heilblüte"] = {
406210,
},
["[DNT] Talking Head Conversation Step 20"] = {
406211,
},
["Flackerndes Aufwertungsset"] = {
406214,
},
["Heilender Ausbruch"] = {
406217,
},
["Adaptive Steinschuppen"] = {
406219,
406921,
406927,
406928,
},
["Scene Over [DNT]"] = {
406223,
406239,
406245,
},
["Arfus"] = {
406225,
},
["[DNT] Water Storm Boss Cosmetic Idle"] = {
406230,
},
["Bone Attachment Aura [DNT]"] = {
406232,
},
["[DNT] Scenario Abandon"] = {
406235,
},
["[DNT] Abandon HAO Q01 Clean-up"] = {
406236,
},
["Ewig verfallende Sporen"] = {
406244,
407087,
407090,
},
["S1 - Battle RP Starts, Boss Conversation"] = {
406249,
},
["Aufgewühlte Schattenflamme"] = {
406251,
406254,
406889,
412547,
},
["Evidence Marker [DNT]"] = {
406256,
},
["Schulterschützer der Sporenkolonie"] = {
406266,
},
["Adaptive Dracothystarmschützer"] = {
406267,
},
["[DNT] Whelp Tag Aura"] = {
406270,
},
["[DNT] Tag Perimeter"] = {
406271,
},
["Welplingsflucht"] = {
406274,
406602,
},
["Schattenflammengehärteter Rüstungsflicken"] = {
406275,
},
["[DNT] Summon Obsidian Hatchling"] = {
406277,
},
["Auf Weltbeuteobjekt klicken"] = {
406278,
},
["[DNT] Feeding"] = {
406281,
407333,
407334,
407335,
407336,
},
["Traumeruption"] = {
406282,
406288,
418095,
418113,
418114,
433832,
433850,
1246652,
},
["Ruinöser Scheiterhaufen"] = {
406283,
406360,
},
["Charged Whirl [DNT]"] = {
406285,
406339,
},
["[DNT] Endless Recompense"] = {
406290,
},
["[DNT] Lose/Gain Clothes Sound"] = {
406292,
},
["Turnierwertung erhalten"] = {
406293,
},
["Flackerndes Aufwertungsset anwenden"] = {
406295,
406298,
406299,
},
["Create Circle [DNT]"] = {
406296,
},
["Drachenfeuerenergie"] = {
406309,
},
["Fruchtige Dracthyrdelikatesse"] = {
406312,
410188,
},
["[DNT] Djaradin Elder Energy Color Override"] = {
406316,
},
["Kross gebraten"] = {
406319,
406821,
},
["[DNT]Djaradin Elder Energy Power Up Visual"] = {
406320,
},
["Portal Detonation [DNT]"] = {
406323,
406340,
},
["[DNT] Cancel Terrified!"] = {
406325,
},
["Portal 01 Scene [DNT]"] = {
406327,
406462,
},
["Portal 02 Scene [DNT]"] = {
406328,
406463,
},
["Portal 03 Scene [DNT]"] = {
406329,
406464,
},
["Ancestor Ghost Visual"] = {
406331,
},
["Q04 - Asche auf Feuer"] = {
406335,
412518,
},
["[DNT] Earth Storm Boss Cosmetic Idle"] = {
406337,
},
["[DNT] Summon Azure Hatchling"] = {
406341,
},
["Bitteres Ende"] = {
406346,
406347,
406352,
},
["Ketten der Vergessenen"] = {
406348,
406376,
},
["Herz des Wyrms"] = {
406349,
406359,
},
["[DNT] DEBUG - Break Chain"] = {
406353,
},
["Totem Missiles [DNT]"] = {
406355,
406379,
},
["Schattenflammensalve"] = {
406366,
},
["[DNT] DEBUG - Ignara Flight Paths"] = {
406371,
},
["An ihren Willen gebunden"] = {
406378,
},
["Meisterschaft: Zeitwanderer"] = {
406380,
},
["Funken der Schattenflamme herstellen"] = {
406381,
},
["Core Beams [DNT]"] = {
406386,
},
["[DNT] Summon Emerald Hatchling"] = {
406387,
},
["[DNT] Summon Bronze Hatchling"] = {
406388,
},
["[DNT] Summon Ruby Hatchling"] = {
406389,
},
["Driftbeweglichkeit"] = {
406392,
},
["[DNT] Elemental Projection Despawn Visual"] = {
406394,
},
["Öffentlicher Belohnungszähler"] = {
406397,
406443,
406444,
406445,
406446,
406447,
},
["Zone der Azurmacht"] = {
406399,
},
["[DNT] Ping Sabellian - First Djaradin Freed"] = {
406402,
},
["[DNT] Helped Moth"] = {
406403,
},
["Olfaktorische Verteidigung"] = {
406404,
406405,
406406,
406407,
},
["[DNT] Choose Fire"] = {
406409,
},
["[DNT] Choose Air"] = {
406410,
},
["[DNT] Choose Earth"] = {
406411,
},
["[DNT] Choose Water"] = {
406412,
},
["Schattenflammenwappen des verzauberten Wyrms"] = {
406413,
},
["Azurmacht"] = {
406414,
},
["Partikel der Auslöschung"] = {
406416,
406427,
406428,
},
["Remove Fruit Aura [DNT]"] = {
406417,
},
["Schattenflammenwappen des verzauberten Aspekts"] = {
406418,
},
["Grab der Tränen"] = {
406423,
406426,
},
["Erbe von Haus Windläufer"] = {
406425,
406449,
},
["Zermalmender Einschlag"] = {
406431,
406806,
},
["[DNT] Balloon Ride End"] = {
406437,
},
["Säckchen mit Heilsporen"] = {
406442,
406448,
406823,
},
["Räuchersteakrationen"] = {
406450,
},
["Remove Meat Aura [DNT]"] = {
406451,
},
["Rommens außergewöhnliches Festmahl"] = {
406453,
},
["Remove Feast Aura [DNT]"] = {
406456,
},
["Freundschaftsbeweihräucherung"] = {
406459,
},
["Eindringlinge entfernen"] = {
406467,
406848,
},
["10.1 Campaign - Ch2 - Q1 - Kill Credit - Talk to Sabellian and Wrathion (YGR)"] = {
406469,
},
["Sonne des schwarzen Lochs"] = {
406472,
406473,
406474,
406475,
406482,
406486,
406503,
406654,
406658,
406665,
406668,
406672,
406673,
411679,
},
["Scharlachrote Rüstung"] = {
406476,
},
["Räuchergefäß der Freundschaft"] = {
406477,
},
["Verheerende Sprünge"] = {
406478,
406493,
406499,
406500,
},
["Set Health 50%, No Regen - Self [DNT]"] = {
406483,
},
["Ermutigender Freund"] = {
406485,
406542,
},
["Liebevoller Freund"] = {
406487,
406496,
406553,
},
["Wütender Freund"] = {
406488,
406584,
},
["Feinschmeckerfreund"] = {
406489,
406548,
},
["Bananenbomber"] = {
406495,
},
["[DNT] Summoned Hozen Pirate Cosmetic Aura"] = {
406501,
},
["Handy Stalactite [DND]"] = {
406502,
407481,
},
["10.1 Campaign -  Ch2 - Q1 - Kill Credit - Kickoff conversation"] = {
406505,
},
["[DNT] Enable P3 Tank Combo"] = {
406509,
},
["Arkane Vereinigung"] = {
406510,
},
["Schmeckt Blei!"] = {
406513,
},
["[DNT] Have Stolen"] = {
406515,
},
["Schreckensrisse"] = {
406516,
407196,
407198,
407199,
407200,
},
["Schreckensriss"] = {
406517,
406525,
406526,
407046,
411926,
},
["[DNT] Wave Event Area Trigger Aura"] = {
406520,
447069,
464151,
1288039,
1288148,
1288352,
1288426,
1295801,
1295802,
},
["[DND] Riding Sled"] = {
406521,
},
["Khadgars Arkanbollwerk"] = {
406524,
},
["Azurangriff"] = {
406529,
},
["Rissbrand"] = {
406530,
},
["Essenz der Zeit"] = {
406533,
},
["Azurermächtigt"] = {
406534,
},
["Höhlengeröllwurf"] = {
406535,
},
["S4 - Abgeschlossen"] = {
406536,
},
["[DNT] I'm on a Boat"] = {
406540,
425827,
426006,
},
["[DNT] Ping Boat"] = {
406546,
425828,
1216440,
},
["[DNT]Pipe Beams"] = {
406551,
},
["[DNT] Disembark"] = {
406552,
425831,
426002,
},
["Kristallstalagmit"] = {
406555,
406556,
406560,
406606,
},
["Timeline Scene [DNT]"] = {
406563,
419135,
},
["[DNT] Enable P3 Corruption"] = {
406570,
},
["[DNT] Enable Shatter Reality"] = {
406573,
},
["Dragon Breath [DNT]"] = {
406574,
406575,
},
["Brennendes Miasma"] = {
406587,
},
["Düstere Vernichtung"] = {
406589,
},
["Ignara rufen (Norden)"] = {
406590,
},
["Ignara rufen"] = {
406591,
},
["Ruinöses Schmelzen"] = {
406592,
407608,
408070,
},
["Türschaden"] = {
406595,
},
["FX Testing - Aura State - Max A"] = {
406596,
},
["Azurregeneration"] = {
406598,
},
["Schutz des Erdwächters"] = {
406600,
410728,
410729,
410730,
},
["[DNT] Bronze Tag Perimeter"] = {
406603,
},
["Uralte Erinnerungen der Schmiedekunst"] = {
406604,
407191,
},
["Feindselige Flugzone"] = {
406608,
},
["Prahltafeln der Djaradin"] = {
406610,
406635,
406711,
406726,
},
["[DNT] Power Drain Visual"] = {
406619,
},
["[DNT] P2 Exit"] = {
406636,
},
["Infernopanzerdon"] = {
406637,
},
["[DNT] Have Disguise"] = {
406638,
},
["Leidensquell"] = {
406640,
},
["Läuternde Kugel"] = {
406641,
406642,
406643,
406644,
},
["[DNT] Remove Disguise"] = {
406645,
442321,
},
["Templerstöße"] = {
406646,
406648,
406656,
406693,
408275,
1266331,
},
["Templerschlitzer"] = {
406647,
447142,
},
["[DNT] Give Disguise"] = {
406649,
},
["Uukwut"] = {
406652,
406666,
},
["[DNT] Ping Footsoldier"] = {
406655,
},
["Abprallender Pyroklast"] = {
406659,
},
["Templerfeger"] = {
406661,
},
["Gegner ausradieren"] = {
406671,
457046,
457048,
},
["Die Dicke"] = {
406681,
406687,
406691,
407035,
411605,
411606,
1280946,
1280949,
},
["Feuergeschmiedet"] = {
406682,
406686,
406694,
},
["10.1 - Professions - Blacksmithing - Legendary - Unlearn Crafter Legendary Recipe"] = {
406684,
},
["Zum Ausradieren markiert"] = {
406690,
},
["Reset Phase [DNT]"] = {
406700,
408527,
408701,
408874,
408877,
408879,
408880,
408882,
408884,
408890,
408892,
408895,
408896,
408898,
424837,
425854,
441499,
1217098,
},
["Check for Players - 100 Yards"] = {
406702,
406703,
},
["Construct (DNT)"] = {
406707,
},
["Bediensteten beschwören"] = {
406708,
},
["Spawn Boss [DNT]"] = {
406710,
},
["Die Siegerin"] = {
406713,
},
["Schriftrolle der Teleportation: Gewölbe von Zskera"] = {
406714,
},
["Dampfspalt"] = {
406724,
406727,
412979,
},
["Tiegelinstabilität"] = {
406730,
},
["Räumliches Paradoxon"] = {
406732,
406789,
407497,
415305,
},
["Abenteurer beschwören"] = {
406733,
},
["Aus dem All"] = {
406734,
407521,
411215,
1234552,
1234553,
1241540,
1248181,
1255271,
1304198,
1304199,
},
["Drachenseele enthüllen"] = {
406737,
},
["[DNT] Sequenced Conversation"] = {
406738,
1292423,
1294950,
},
["[DNT] Arcane Teleport"] = {
406739,
},
["[DNT] First Taunt"] = {
406740,
},
["[DNT] Second Taunt"] = {
406741,
},
["[DNT] Third Taunt"] = {
406742,
},
["Schwebender Schwefeltropfen"] = {
406743,
406747,
},
["Schwefelbrand"] = {
406744,
},
["[DNT] Despawn Djaradin Elder World Bosses"] = {
406751,
},
["Kegel der Zerstörung"] = {
406752,
},
["Magmakugel"] = {
406757,
406761,
406762,
406815,
407157,
408516,
408517,
412160,
412161,
},
["Bestie beschwören"] = {
406758,
406760,
},
["[DNT] Arcane Barrier"] = {
406763,
408695,
},
["Willen unterwerfen"] = {
406771,
},
["Open Window: Cave Dive Root [DNT]"] = {
406773,
},
["Fliegender Geistertritt"] = {
406774,
406775,
406776,
},
["Wachsende Aggressivität"] = {
406778,
},
["[DNT] Arcane Spheres"] = {
406781,
1217230,
},
["Kräftigende Sporenwolke"] = {
406785,
},
["Erdprimalist kanalisiert"] = {
406786,
412167,
412590,
412605,
},
["Eierkorb SD"] = {
406787,
},
["Epilogue Scene (DNT)"] = {
406790,
},
["Uralte Erinnerungen"] = {
406791,
},
["Vulkanentladung"] = {
406792,
},
["Etwas trainiert"] = {
406796,
},
["Fokus des Raubtiers"] = {
406798,
406802,
448691,
448698,
},
["Larry-Test"] = {
406805,
},
["Magmakugel-TEST"] = {
406807,
},
["Ziemlich trainiert"] = {
406812,
},
["Extrem trainiert"] = {
406816,
411222,
},
["Geschmolzene Gezeiten"] = {
406817,
406818,
406819,
406820,
406822,
406929,
},
["EOB Blocker"] = {
406825,
},
["Rückkehr"] = {
406826,
406827,
406828,
411584,
},
["S2 - Wrathion/Sabellian Banter A"] = {
406829,
},
["S3 - Wrathion/Sabellian Banter B"] = {
406830,
},
["S3 - Wrathion/Sabellian Banter C"] = {
406831,
},
["S4 - Wrathion/Sabellian Banter D"] = {
406832,
},
["Rächender Zorn"] = {
406835,
1241958,
},
["Handy Hook [DND]"] = {
406836,
407114,
408010,
},
["Zeichen eines Champions"] = {
406837,
},
["Feuerprimalist kanalisiert"] = {
406838,
412175,
412185,
412191,
412193,
412194,
412198,
412211,
412584,
},
["Wrathion Swoop - Kill Credit"] = {
406839,
},
["Handhold Mark [DND]"] = {
406841,
},
["[DND] Check Nearby Handhold Marks"] = {
406842,
},
["[DND] Remember Handhold Mark"] = {
406843,
406845,
406846,
},
["[DND] Forget Handhold Marks"] = {
406844,
},
["Negative Rückkopplung"] = {
406847,
410917,
410918,
410920,
410934,
},
["Schlachtfeld"] = {
406850,
406959,
406960,
415217,
415218,
415219,
415220,
417859,
420733,
},
["Durchdringungslager WQ Gespräch 02"] = {
406853,
},
["Durchdringungslager WQ Gespräch 03"] = {
406855,
},
["[DNT] Smell Choices Active"] = {
406856,
},
["[DNT] Cancel Phase Aura"] = {
406857,
},
["[DND] Grab Nearest Handhold"] = {
406866,
},
["Passagier 4 anpingen"] = {
406867,
},
["Stockentenmörser"] = {
406870,
408230,
},
["[DNT] Sniff - No Targets"] = {
406877,
},
["Zersetzende Infusion"] = {
406878,
406886,
407680,
408840,
},
["Entflammende Präsenz"] = {
406879,
406885,
},
["[DNT] Summon Kelp Elemental"] = {
406880,
},
["[DNT] Summon Lasher"] = {
406881,
417629,
},
["[DNT] Summon Mechanical"] = {
406882,
},
["[DNT] Summon Badger"] = {
406883,
},
["[DNT] Summon Sulfur Worm"] = {
406884,
},
["Erweckte Schattenflamme"] = {
406887,
},
["Jadefeuerakkord"] = {
406888,
},
["Wilde Wogen"] = {
406890,
},
["[DNT] Close to Smell"] = {
406892,
},
["[DNT] Close to Smell 2"] = {
406893,
},
["Self-Kill [DNT]"] = {
406894,
472284,
},
["Faeabkommen"] = {
406896,
},
["Geschmolzener Regen"] = {
406897,
406898,
406899,
406918,
427047,
},
["Vulkanismus"] = {
406904,
},
["Polaritätsbombe"] = {
406905,
406906,
407005,
},
["Regeneratives Chitin"] = {
406907,
},
["Geschmolzenes Ende"] = {
406908,
406909,
406910,
406926,
},
["Brutales Kauterisieren"] = {
406911,
},
["[DNT] Rune Effect"] = {
406912,
},
["Event if LQ07 Q03b/04 Both Accepted [DNT]"] = {
406913,
},
["Entzünden!"] = {
406914,
},
["[DNT] Kill Credit: Clue"] = {
406932,
},
["[DNT] Paint Pool Green"] = {
406948,
},
["Rot angemalt"] = {
406950,
},
["[DNT] Paint Pool Red"] = {
406952,
},
["[DND] Envoy Task Timer"] = {
406955,
},
["[DND] Envoy Task Timer Visible"] = {
406956,
},
["Zeitwege"] = {
406958,
406961,
409965,
410085,
412730,
413071,
413163,
413164,
413186,
413197,
413201,
413325,
413392,
413415,
413417,
413642,
413983,
413986,
414383,
415128,
415268,
415269,
415787,
415803,
415804,
415806,
415808,
416281,
416283,
417407,
417470,
417471,
417483,
417485,
417502,
417865,
418164,
419647,
419900,
419902,
419943,
420020,
420738,
420773,
421079,
424299,
454826,
},
["Flüchtigen Elementartrank der ultimativen Macht herstellen"] = {
406966,
406967,
406968,
},
["Armbrustfeuer"] = {
406969,
406976,
411711,
411712,
411871,
},
["[DNT] Coalescing Soul"] = {
406987,
},
["Korrosiver Ausstoß"] = {
406994,
406995,
406998,
407026,
407027,
},
["10.1 - Professions - Jewelcrafting - Legendary - Unlearn Crafter Legendary Recipe"] = {
406996,
},
["Sternschnuppengeschoss"] = {
407003,
1246948,
},
["Automatisierte Verteidigungskugel beschwören"] = {
407004,
},
["Polaritätsbombe mit Zielhilfe"] = {
407006,
407019,
407020,
},
["Energischer Windstoß"] = {
407009,
407017,
},
["Nicht essbar"] = {
407013,
468482,
},
["Verbotene Flunder"] = {
407018,
},
["Kill Credit to Tap List [DNT]"] = {
407021,
},
["[DNT] Play Scene - UEP"] = {
407022,
413090,
},
["Lodernder Feuersturm"] = {
407024,
407219,
407223,
407226,
},
["Klebrige Teerbombe"] = {
407028,
407031,
407032,
407033,
},
["Wut der Zaqali"] = {
407030,
},
["Ambra beschwören"] = {
407034,
},
["In der Leere verborgen"] = {
407036,
410200,
},
["Von der Realität berührt"] = {
407037,
411518,
},
["(DNT) Scouting Scope"] = {
407038,
},
["Schatten ermächtigen"] = {
407039,
},
["Kauterisierendes Gebet"] = {
407040,
407041,
407043,
},
["Knatzel abschießen"] = {
407045,
},
["[DNT] Summon Smelly Bag"] = {
407052,
414398,
},
["Seuchensickern"] = {
407057,
407073,
407099,
407147,
445988,
},
["Despawn All Clones, Cancel Aura, Cancel Conversation [DNT]"] = {
407059,
},
["Ehrfürchtige Flammen"] = {
407060,
407061,
407062,
},
["Stein im Stein"] = {
407063,
407066,
},
["Zutat halten"] = {
407064,
1276069,
},
["Lichtrausch"] = {
407065,
407067,
1263800,
1263801,
1263802,
1263803,
1263804,
1263805,
},
["Strahlen der Pein"] = {
407068,
407069,
},
["Q04 - Inspect Broken Spear - Kill Credit"] = {
407070,
},
["Q04 - Inspect Pile of Ashes - Kill Credit"] = {
407071,
},
["Q04 - Help Bury Centaur - Kill Credit"] = {
407072,
},
["Tracking Quest [DNT]"] = {
407075,
407076,
407078,
407079,
407083,
407084,
441842,
441843,
465734,
},
["Tapferen Shikaar begraben"] = {
407081,
},
["Erinnerungen eines Schmieds"] = {
407082,
},
["Karitativer Cheddar"] = {
407089,
407100,
407515,
},
["Hinterhaltstart 001"] = {
407091,
},
["Sofort verfallende Sporen"] = {
407092,
},
["Hinterhaltende 001"] = {
407094,
},
["(DNT) Carrying Crate"] = {
407103,
},
["[DNT] Summon Rock Worm"] = {
407104,
},
["[DNT] Runestone"] = {
407113,
},
["Shadowflame RP bolt [DNT]"] = {
407115,
},
["[DND] Sheathe Grappling Hook"] = {
407117,
},
["[DND] Grappling Hook Visual"] = {
407118,
},
["[DND] Launch Grappling Hook"] = {
407119,
},
["Drachengeschmiedete Rüstung"] = {
407127,
},
["Drop Sword [DNT]"] = {
407128,
},
["Drop Helmet [DNT]"] = {
407133,
},
["[DNT] Bolster"] = {
407134,
},
["S1 - Battle RP Set Up - Credit"] = {
407135,
},
["Drop Breastplate [DNT]"] = {
407136,
},
["[DNT] RTC - TSC"] = {
407138,
},
["Drop Shoulder [DNT]"] = {
407139,
},
["Drop Gloves [DNT]"] = {
407141,
},
["Drachengeschmiedete Waffen"] = {
407143,
},
["Vorwitziges Bernpelzjunges"] = {
407145,
},
["[DNT] Tracking Quest Check"] = {
407151,
},
["[DNT] Test Sound VO with Stereo Sweetener"] = {
407155,
},
["[DND] Special Handhold"] = {
407158,
},
["Seuchenrückgewinnung"] = {
407159,
},
["Rauschende Finsternis"] = {
407160,
407182,
407207,
407210,
407220,
407221,
410984,
},
["Makellos verdichteter Dracothyst"] = {
407161,
},
["Hinterhaltstart 002"] = {
407162,
},
["Stinkblase werfen"] = {
407163,
407190,
407349,
407352,
407423,
407425,
407435,
407438,
},
["Hinterhaltende 002"] = {
407164,
},
["Inspirierter Ordnungsrekalibrator"] = {
407170,
},
["10.1 - Professions - Engineering - Legendary - Unlearn Crafter Legendary Recipe"] = {
407171,
},
["[DNT] Ping Wave Controller (Start)"] = {
407172,
},
["Teleport zum Kristallsangwald"] = {
407175,
},
["Erinnerung eines Juwelenschleifers"] = {
407178,
},
["Erinnerung eines Ingenieurs"] = {
407179,
},
["Stinkblase fangen"] = {
407183,
407350,
407424,
407436,
},
["Taukappe werfen"] = {
407184,
},
["Kill Credit Backup [DNT]"] = {
407185,
},
["Teleport to Safety [DNT]"] = {
407186,
},
["Kill Credit: Wave Start [DNT]"] = {
407188,
},
["Uralte Erinnerungen der Juwelierskunst"] = {
407194,
},
["Uralte Erinnerungen der Ingenieurskunst"] = {
407195,
},
["Instabiler Mörser"] = {
407204,
407205,
407312,
419637,
},
["Kerzenhalter"] = {
407206,
},
["[DNT] Mushrooms in Box Visual"] = {
407209,
},
["Griff der Kralle"] = {
407211,
407212,
407230,
},
["Essenzverlust"] = {
407217,
},
["[DNT] Total Progress"] = {
407224,
},
["[DNT] 1 Current Bounces"] = {
407225,
},
["[DNT] Carrying Black Egg"] = {
407227,
},
["[DNT] Cancel Carrying Black Egg"] = {
407228,
},
["[DNT] Award Credit"] = {
407229,
},
["[DNT] Carrying Obsidian Hatchling"] = {
407231,
},
["[DNT] Cancel Carrying Black Egg + Summon"] = {
407232,
},
["Teleport nach Theramore"] = {
407233,
},
["Verdächtige Sporen"] = {
407237,
407240,
407241,
},
["[DNT] Bunny Periodic Backup Check"] = {
407238,
},
["[DNT] Client Scene: EEE"] = {
407239,
},
["Gunst der Aspekte"] = {
407243,
},
["Gunst des bronzenen Aspekts"] = {
407244,
},
["Bananenwirbel"] = {
407250,
1240350,
},
["Kill Credit: Wave Complete [DNT]"] = {
407252,
},
["Gunst des schwarzen Aspekts"] = {
407254,
},
["[DNT] Enable Rushing Darkness"] = {
407265,
},
["[DNT] Carrying Red Egg"] = {
407266,
},
["[DNT] Cancel Carrying Red Egg"] = {
407267,
},
["[DNT] Carrying Ruby Hatchling"] = {
407268,
},
["Event if LQ07 Q06 Ready to Turn in [DNT]"] = {
407269,
},
["[DNT] Cancel Carrying Red Egg + Summon"] = {
407270,
},
["[DNT] Carrying Bronze Egg"] = {
407271,
},
["[DNT] Carrying Green Egg"] = {
407272,
},
["[DNT] Carrying Blue Egg"] = {
407273,
},
["[DNT] Cancel Carrying Bronze Egg"] = {
407274,
},
["Befreundet mit Beutebucht"] = {
407275,
},
["[DNT] Cancel Carrying Green Egg"] = {
407276,
},
["[DNT] Cancel Carrying Blue Egg"] = {
407277,
},
["[DNT] Carrying Bronze Hatchling"] = {
407278,
},
["[DNT] Carrying Emerald Hatchling"] = {
407279,
},
["[DNT] Carrying Azure Hatchling"] = {
407280,
},
["[DNT] Cancel Carrying Bronze Egg + Summon"] = {
407281,
},
["[DNT] Cancel Carrying Green Egg + Summon"] = {
407282,
},
["[DNT] Cancel Carrying Blue Egg + Summon"] = {
407283,
},
["[DNT] Garrison: Fix-Up Script"] = {
407286,
},
["Wilder Dolchfächer"] = {
407289,
},
["Wrathion Walkaway - Kill Credit"] = {
407291,
},
["Schattenhafter Ausbruch"] = {
407292,
},
["Leave Vehicle Ping Summons [DNT]"] = {
407301,
},
["Energieerfüllte Explosion"] = {
407302,
},
["Cosmetic - Void Elemental Spawn [DNT]"] = {
407305,
},
["Schrapnellgranate"] = {
407316,
407317,
},
["Zaralekleuchtklette"] = {
407319,
},
["[DNT] Pressure Plate Activated"] = {
407322,
},
["Zaralekleuchtstaub"] = {
407326,
},
["Lähmendes Pulver"] = {
407331,
407332,
},
["[DNT] Push Loot Key"] = {
407342,
409017,
},
["[DNT] Fenris Isle"] = {
407344,
},
["[DNT] 2 Current Bounces"] = {
407353,
},
["Babymagmaklaue zertreten"] = {
407355,
},
["Babymagmaklauenaura"] = {
407356,
},
["Stasis [DNT]"] = {
407358,
},
["Magmadetonation"] = {
407359,
407369,
407372,
},
["[DNT] Update"] = {
407360,
407727,
418111,
421584,
},
["S2 - Erdportal 1 - Öffnen"] = {
407361,
},
["S3 - Feuerportal 1 - Öffnen"] = {
407362,
},
["S3 - Feuerportal 2 - Öffnen"] = {
407363,
},
["Unberechenbarer Überrest"] = {
407364,
},
["S3 - Feuerportal 3 - Öffnen"] = {
407365,
},
["[DNT] Debug Nelth Phase"] = {
407374,
},
["Kill Credit: Shield 1 [DNT]"] = {
407375,
},
["Unterhaltung mit Voraxian"] = {
407376,
407384,
407386,
407387,
},
["Kill Credit: Shield 2 [DNT]"] = {
407377,
},
["Sturmritt"] = {
407378,
},
["Waldläufer beschwören"] = {
407380,
407383,
},
["Flammenritt"] = {
407381,
},
["Ende des Kosh'harg"] = {
407382,
},
["Erdritt"] = {
407385,
},
["Destroy Quest Item: Renown 11 (Forbidden Reach)"] = {
407388,
},
["Cataloger's Camera [DNT]"] = {
407392,
},
["[DNT] Kite Piece Invis"] = {
407394,
},
["[DNT]Trigger Cinnam to Walk"] = {
407397,
},
["Ensemble: Ornat des wellengeborenen Diplomaten"] = {
407401,
},
["Reinigungsritual"] = {
407402,
408146,
408171,
410895,
},
["[DNT] Slow 60%"] = {
407403,
},
["[DNT] Ping Kite Piece 001"] = {
407407,
},
["[DNT] Ping Kite Piece 002"] = {
407408,
},
["[DNT] Ping Kite Piece 003"] = {
407409,
},
["Bergbauwerkzeug der Titanen"] = {
407410,
},
["[DNT] Ping Kite Piece 004"] = {
407411,
},
["Titanenkontrollkarte"] = {
407418,
},
["Rollendes Erdbeben"] = {
407420,
},
["Felsbruch"] = {
407422,
1313573,
},
["[DNT] 3 Current Bounces"] = {
407427,
},
["Instabiler Glutsplitter"] = {
407431,
},
["Feuerdämpfung"] = {
407434,
},
["[DNT] 4 Current Bounces"] = {
407439,
},
["Bindende Ringe"] = {
407440,
},
["Left [DNT]"] = {
407443,
},
["Center [DNT]"] = {
407444,
},
["Right [DNT]"] = {
407445,
},
["Gehärteter Glutsplitter"] = {
407446,
},
["Honeypelt Hold Out Bait - Cosmetic"] = {
407447,
},
["Remove Visual [DNT]"] = {
407449,
},
["Herben Köder nehmen"] = {
407451,
},
["[DNT] Award Credit 2"] = {
407454,
},
["[DNT] Ping Emberthal 5"] = {
407456,
},
["Q07a - Relic Name Override"] = {
407458,
},
["Q07a - Relic 1 - Kill Credit"] = {
407459,
},
["Q07a - Relic 2 - Kill Credit"] = {
407460,
},
["Q07a - Relic 3 - Kill Credit"] = {
407461,
},
["Water Wieldin' Inhibit [DNT]"] = {
407462,
},
["(DNT) Breadcrumb Blocker"] = {
407463,
},
["Spektrale Schrecken"] = {
407469,
},
["Geistiges Auge"] = {
407470,
},
["Titan Vault Personal Phase 2"] = {
407473,
},
["Despawn Personal Phase 2"] = {
407474,
},
["[DND] Fade To Black and Teleport to Caldera"] = {
407482,
},
["Vernichtender Rucksack"] = {
407483,
407695,
},
["Perky Amberfur Pup: Target Selector [DNT]"] = {
407484,
},
["Obnoxious Assault [DNT]"] = {
407485,
},
["[DNT] Unlock"] = {
407489,
410846,
463756,
},
["Welpenangriff"] = {
407490,
},
["Roland"] = {
407492,
},
["[DNT] Lock Chest"] = {
407494,
},
["[DNT] Complete Tutorial"] = {
407495,
},
["[DNT] Periodic Say Random"] = {
407498,
},
["Gefallenen Shikaar begraben"] = {
407500,
},
["Disruption [DNT]"] = {
407506,
},
["Merkwürdige Erzprobe tragen"] = {
407510,
411213,
411214,
},
["Hitzegebundene Entfesselung"] = {
407512,
},
["Complete and Reset [DNT]"] = {
407513,
},
["Teil ablegen"] = {
407518,
407520,
407525,
407526,
},
["Titanenteil tragen"] = {
407519,
411176,
},
["Fokus des Feuerrufers"] = {
407523,
407524,
407536,
},
["Gleiter aufspannen"] = {
407527,
},
["Q05 - Finish Scenario - Kill Credit"] = {
407532,
},
["Party's Over [ DNT]"] = {
407533,
},
["Scenario Transition - 2 - RTC"] = {
407534,
},
["Goblinpioniere absetzen"] = {
407535,
407592,
},
["Explosion des Feuerrufers"] = {
407537,
},
["[DNT] Mushrooms in Box Visual 1"] = {
407541,
},
["[DNT] Mushrooms in Box Visual 2"] = {
407557,
},
["[DNT] Mushrooms in Box Visual 3"] = {
407558,
},
["[DNT] Mushrooms in Box Visual 4"] = {
407559,
},
["[DNT] Mushrooms in Box Visual 5"] = {
407560,
},
["[DNT] Mushrooms in Box Visual 6"] = {
407561,
},
["Astralflimmern"] = {
407562,
407564,
407576,
},
["Ermächtigte Rivalität"] = {
407563,
407567,
},
["[DNT] Mushrooms in Box Visual 7"] = {
407565,
},
["Flammendes Aufwogen"] = {
407573,
407577,
407579,
407586,
},
["[DNT] Fenris Keep"] = {
407574,
},
["Local to 0 [DNT]"] = {
407578,
},
["Lilians Schattensprung"] = {
407583,
},
["Lilians Todesgriff"] = {
407584,
},
["Belagerungsarmbrust"] = {
407585,
412340,
412341,
412342,
412343,
},
["Kauernde Flammen"] = {
407589,
},
["[DNT]Scent Trail 1 Area Fill"] = {
407598,
},
["Magmageschmiedetes Gerüst"] = {
407600,
},
["Finish Niffen Cave Dive Tutorial [DNT]"] = {
407603,
},
["Pressure Plate Niffen Cave Dive Tutorial Kill Credit [DNT]"] = {
407604,
},
["Schattenkonvergenz"] = {
407605,
407611,
407640,
},
["Schäumende Lava"] = {
407606,
407607,
407609,
407622,
407629,
407633,
411825,
},
["Heimtückische Übertragung"] = {
407612,
407616,
407623,
407630,
407637,
407825,
407826,
407830,
407860,
407923,
408355,
413416,
413422,
413454,
413457,
413463,
413466,
413468,
413469,
413471,
413472,
413535,
413537,
413543,
413614,
413615,
415085,
415097,
415099,
415106,
415108,
415109,
415114,
415116,
415118,
415120,
415121,
415122,
415123,
415124,
415125,
415126,
415127,
415139,
415576,
420247,
420249,
420258,
},
["Cave C Avoidance [DNT]"] = {
407625,
},
["Freiflug"] = {
407638,
},
["[DNT] Drummer Cosmetic Aura"] = {
407639,
},
["Zorn von Djaruun"] = {
407641,
},
["[DNT] Despawn Boss Time"] = {
407645,
1279736,
1280887,
},
["[DNT] Boss Time"] = {
407646,
1279732,
},
["Privileg des Pioniers"] = {
407651,
419639,
},
["Spore vermehren"] = {
407659,
},
["[DNT] Myrrit Vehicle Test"] = {
407660,
},
["Phase 1 Detector"] = {
407661,
},
["Wassertreten verboten"] = {
407663,
407710,
407712,
407721,
},
["Phase 2 Detector"] = {
407664,
},
["Overload - Metamorphic (DNT)"] = {
407670,
},
["Earth Circle [DNT]"] = {
407671,
},
["Fire Circle [DNT]"] = {
407672,
},
["[DNT] Maintain Placed Myrrit"] = {
407674,
},
["Permanentes Totstellen (Blutlache und Fliegen)"] = {
407677,
},
["Lavainfusion"] = {
407678,
407692,
428472,
428473,
428589,
},
["[DNT] Sniff Highlight"] = {
407683,
},
["[DNT] Cancel Sniff Highlight"] = {
407685,
},
["Wave 1 Complete [DNT]"] = {
407686,
},
["(DNT) Player's a Friendly"] = {
407687,
},
["(DNT) Cosmetic Ready2H"] = {
407688,
},
["Wave 2 Complete [DNT]"] = {
407689,
},
["Wave 3 Complete [DNT]"] = {
407690,
},
["Wave 4 Complete [DNT]"] = {
407691,
},
["Channeling Fire [DNT]"] = {
407694,
419625,
421071,
421472,
422247,
428426,
},
["Channeling Earth [DNT]"] = {
407696,
},
["Teilweise beschworen"] = {
407702,
},
["Erstarrte Hülle"] = {
407704,
407768,
407770,
},
["Durch Aberrus abgeschirmt"] = {
407707,
},
["[DNT]Aurantia Guardian Summon"] = {
407709,
},
["[DNT]Aurantia Guardian Maintain Aura"] = {
407711,
},
["Säulensplitter tragen"] = {
407723,
408200,
408289,
},
["Earth Incomplete [DNT]"] = {
407724,
},
["Fire Incomplete [DNT]"] = {
407725,
},
["[DNT]Aurantia Pre Guardian Conversation"] = {
407726,
},
["Gespaltener Schatten"] = {
407728,
407842,
},
["Säulensplittersturz"] = {
407729,
408292,
},
["Altarsteinsturz"] = {
407730,
408189,
},
["Djaradinboss auswählen"] = {
407732,
},
["Geruchssicht"] = {
407740,
415024,
},
["[DNT] Flag Niffen Cave Account Tracking"] = {
407744,
},
["talk to olaf credit [ DNT]"] = {
407746,
},
["Wave End Generate Event [DNT]"] = {
407748,
},
["Kristalle ablecken"] = {
407749,
},
["Vakan zum Aufladen auswählen"] = {
407752,
},
["[DNT] Start rando convo"] = {
407753,
},
["Gholna zum Aufladen auswählen"] = {
407759,
},
["Baleog Found credit [ DNT]"] = {
407761,
},
["Baleog Poked credit [DNT]"] = {
407762,
},
["Furor der Kaldera"] = {
407763,
},
["Feeding [DNT]"] = {
407764,
},
["Shadowflame RP bolt dummy aura [DNT]"] = {
407766,
413600,
},
["Finish [DNT]"] = {
407769,
},
["[DNT] Aggro Sporemoths"] = {
407773,
},
["(DNT) Fire Ballista A"] = {
407781,
},
["Fyrakks lachender Kopf"] = {
407785,
},
["Zauberwall"] = {
407789,
},
["Schatten spalten"] = {
407790,
407793,
},
["Lodernder Wutanfall"] = {
407795,
407879,
407911,
411843,
},
["(DNT) Fire Ballista B"] = {
407807,
},
["(DNT) Fire Ballista C"] = {
407809,
},
["(DNT) Fire Ballista D"] = {
407810,
},
["Schüler von Alexstrasza"] = {
407814,
},
["Geschmolzenes Bollwerk"] = {
407815,
407818,
},
["[DNT]Center Conduit Activate Visual"] = {
407824,
},
["Gebt freie Bahn!"] = {
407827,
},
["Q06a - Spot 1 All Clear"] = {
407828,
},
["Q06a - Spot 2 All Clear"] = {
407829,
},
["Q06a - Spot 1 - Mob Ping"] = {
407833,
},
["Q06a - Spot 2 - Mob Ping"] = {
407834,
},
["(DNT) Start Conversation (Ebyssian Start)"] = {
407843,
},
["Wake up! [ DNT]"] = {
407844,
},
["Neu widmen"] = {
407846,
},
["[DNT] Instant Cooldowns"] = {
407849,
},
["Inspiriert!"] = {
407850,
427578,
1264976,
},
["Channel: Carry Beastling [DNT]"] = {
407859,
},
["Zukunftsplanung"] = {
407866,
420358,
},
["Anachronismus"] = {
407869,
},
["Anziehungskraft der Kobolde"] = {
407871,
407873,
},
["Picture Taken [ DNT]"] = {
407872,
},
["talk to Eric credit [ DNT]"] = {
407875,
},
["Eric Found credit [ DNT]"] = {
407877,
},
["Tracker Aura [DNT]"] = {
407882,
},
["Success Ping + KC [DNT]"] = {
407883,
},
["Sound [DNT]"] = {
407885,
407889,
407934,
},
["Erics Kamera"] = {
407886,
407887,
407901,
},
["Drogbarfelsen"] = {
407895,
407896,
},
["[DNT]Effie Clues Kill Credit"] = {
407898,
},
["Drogbarsteine"] = {
407903,
407904,
407907,
},
["[DEP]"] = {
407905,
},
["Zustellung!"] = {
407908,
407910,
474768,
},
["[DNT]Cancel Aurantia Guardian"] = {
407909,
},
["Macht der Drogbar"] = {
407913,
407914,
407939,
},
["Koboldchaos"] = {
407916,
},
["Schwarze Zerstörung"] = {
407917,
408270,
408420,
},
["Blaise"] = {
407918,
},
["Zerrissene Realität"] = {
407919,
411575,
},
["Ambre"] = {
407921,
},
["Whelpling Shadowflame Crest Fragment Acquisition Kill Credit [DNT]"] = {
407922,
},
["Ebbe"] = {
407924,
429045,
1242662,
},
["Azurflunkerchen"] = {
407926,
},
["[DNT] Kiln Tempering"] = {
407928,
},
["Smaragdflunkerchen"] = {
407930,
},
["Annuna"] = {
407932,
414181,
},
["Purpurflunkerchen"] = {
407933,
},
["Bronzeflunkerchen"] = {
407935,
},
["(DNT) Kill Credit - Dragon Nests Cage Opened"] = {
407941,
},
["Enter Prototype (DNT)"] = {
407943,
},
["Salat"] = {
407946,
},
["Schattenflammenraketen"] = {
407949,
408011,
454750,
},
["Byrn"] = {
407955,
},
["Trankleiste"] = {
407970,
407971,
},
["Durchströmte Materialien"] = {
407974,
},
["[DNT] Key in Mouth Visual"] = {
407976,
},
["Nekrotische Winde"] = {
407978,
407996,
408003,
408006,
408007,
408008,
415254,
415259,
},
["[DNT] Enable Ebon Destruction"] = {
407981,
},
["Heiße Lava"] = {
407982,
},
["[DNT] Enable Sunder Shadow"] = {
407985,
},
["Aufgeschreckter Krolusk"] = {
407987,
},
["Aufgeschreckte Staubmotte"] = {
407997,
},
["Verstörte Schieferschwinge"] = {
407998,
},
["Statue Check [DNT]"] = {
407999,
},
["Kontaminierte Splitter"] = {
408000,
},
["Kontaminierte Kiesel"] = {
408001,
},
["Tektonischer Lokus"] = {
408002,
},
["Dynamische Verschiebung"] = {
408004,
408005,
},
["Burning Eyes [DNT]"] = {
408012,
},
["Schattenflammenraketenschlag"] = {
408015,
},
["Burning Breath [DNT]"] = {
408016,
},
["Jadeflatterkäfer"] = {
408023,
},
["Nekrofrost"] = {
408026,
408029,
408038,
408044,
408051,
408084,
413605,
415448,
},
["Lord Stantley"] = {
408027,
},
["Wilder Hummerstrok"] = {
408032,
},
["[DNT]Final Aurantia Move Spell"] = {
408033,
},
["Cheddar"] = {
408036,
},
["[DNT] Talking Head Conversation Step 2b"] = {
408037,
},
["Verschlingerhummerstrok"] = {
408039,
},
["[DNT] Talking Head Conversation Step 11"] = {
408040,
},
["[DNT] Talking Head Conversation Step 13"] = {
408041,
},
["Kürzlich gemolken"] = {
408045,
},
["Abyssischer Lauerer"] = {
408048,
},
["Tüftelei: Schattenflammenraketen"] = {
408052,
},
["Q07b - Köder platziert"] = {
408053,
},
["Herben Köder platzieren"] = {
408056,
},
["Q07b - Boss' Credit Catch Up"] = {
408057,
},
["Fixate [DNT]"] = {
408058,
},
["[DNT] Complete Treasure Mouse 1"] = {
408059,
},
["Arbeitender Djaradin"] = {
408060,
408159,
408178,
408179,
},
["[DNT] Update Interactions"] = {
408061,
421238,
421270,
421500,
421730,
421742,
421743,
421786,
421802,
421822,
421824,
421874,
421895,
422317,
423589,
424244,
424245,
424246,
429044,
458742,
1320809,
},
["Schnappkieferlauerer"] = {
408062,
},
["[DNT] Complete Treasure Mouse 2"] = {
408065,
},
["Bester-Brul-Faust"] = {
408067,
408231,
},
["[DNT] Complete Treasure Mouse 3"] = {
408068,
},
["[DNT] Complete Treasure Mouse 4"] = {
408069,
},
["Eifer des Gestaltwandlers"] = {
408071,
},
["[DNT] Burrow Highlight"] = {
408074,
},
["[DNT] Cancel Burrow Highlight"] = {
408075,
},
["[DNT] Place Highlight"] = {
408077,
},
["[DNT] Cancel Place Highlight"] = {
408078,
},
["Paulie"] = {
408081,
},
["Burner Interact Blocked [DNT]"] = {
408082,
},
["Verschmelzung der Schattenflamme"] = {
408085,
},
["Kistenschlüssel nehmen"] = {
408086,
},
["Entkräftende Worte"] = {
408087,
},
["Rango"] = {
408088,
},
["Entkräftende Krankheit"] = {
408089,
},
["Entkräftender Schwarm"] = {
408090,
},
["[DNT] Apply Area Trigger"] = {
408098,
408174,
408369,
408841,
409068,
409102,
409117,
409120,
409123,
409133,
409135,
409138,
409140,
409142,
409143,
409144,
409145,
409150,
409151,
409153,
409154,
418434,
418546,
420590,
424977,
432668,
436804,
437225,
},
["Testritual beginnen"] = {
408099,
},
["Miloh"] = {
408100,
},
["Rollen-Aura"] = {
408101,
},
["Rusty"] = {
408106,
},
["Amador"] = {
408108,
},
["Brul"] = {
408110,
},
["Aberrus Eingang RP Gespräch Szene 7"] = {
408111,
},
["Aberrus Eingang RP Gespräch Szene 8"] = {
408112,
},
["Aberrus Eingang RP Gespräch Szene 9"] = {
408113,
},
["[DNT] Inside Bubble Limiter"] = {
408114,
},
["Play Incense Music [DNT]"] = {
408115,
},
["Aberrus Eingang RP Gespräch Szene 10"] = {
408116,
},
["Chaotische Gerechtigkeit"] = {
408123,
},
["Cancel Fixate [DNT]"] = {
408125,
},
["Chaotisches Arkana"] = {
408126,
},
["Chaotische Drachenwut"] = {
408127,
},
["Chaotischer Jähzorn"] = {
408128,
},
["Jerrie"] = {
408130,
},
["Gerissener Schleier"] = {
408131,
410822,
},
["[DNT]Aura for POI Blob Condition A Bitter Pill to Swallow"] = {
408137,
},
["[DNT]Cancel Dead Swallow Aura"] = {
408138,
},
["Einäschernder Faulatem"] = {
408139,
408140,
408141,
408177,
413596,
413616,
},
["Muckis anzeigen"] = {
408143,
},
["[DNT] Crystal Visual"] = {
408145,
466156,
},
["Höllische Fusion"] = {
408147,
},
["[DNT] Revert Tutorial status"] = {
408148,
},
["Diamantpanzer"] = {
408150,
},
["Aberrus Eingang RP Gespräch Szene 11"] = {
408152,
},
["Schüchti"] = {
408153,
},
["Aberrus Eingang RP Gespräch Szene 13"] = {
408154,
},
["07b - final credit"] = {
408155,
408156,
},
["Hütchenspiel"] = {
408158,
},
["Tricksi"] = {
408161,
},
["Aberrus Eingang RP Gespräch Szene 14"] = {
408162,
},
["Rosenpanzer"] = {
408163,
},
["Aberrus Eingang RP Gespräch Szene 15"] = {
408164,
},
["Brulee"] = {
408165,
},
["Aberrus Eingang RP Gespräch Szene 16"] = {
408166,
},
["[DNT] Snail Mount Speed 100"] = {
408168,
},
["Aberrus Eingang RP Gespräch Szene 17"] = {
408170,
},
["Existenzielle Krise"] = {
408172,
},
["[DNT] Fight Credit"] = {
408175,
},
["[DNT] Cataloging Run Starting Point"] = {
408176,
},
["Schwefelblase"] = {
408180,
},
["Q06a - Stop Spot 3 Conversation"] = {
408181,
},
["Konvergente Eruption"] = {
408182,
408190,
408193,
408215,
408219,
408225,
},
["Helpful Elemental - Summon [DNT]"] = {
408185,
417372,
417996,
422453,
},
["Helpful Elemental - Maintain[DNT]"] = {
408186,
417373,
417997,
422454,
},
["Aufgewühlte Kiesel"] = {
408187,
},
["Widerstandsfähigen Stein tragen"] = {
408188,
408192,
408300,
408301,
},
["Verärgerter Elementar"] = {
408195,
408196,
408197,
},
["Altarwiederherstellung"] = {
408198,
},
["Ping Clones [DNT]"] = {
408199,
},
["Verbranntes Fleisch"] = {
408204,
1242011,
},
["Aberrus Eingang RP Gespräch Szene 18"] = {
408205,
},
["Aberrus Eingang RP Gespräch Szene 19"] = {
408206,
},
["Aberrus Eingang RP Gespräch Szene 20"] = {
408207,
},
["Aberrus Eingang RP Gespräch Szene 21"] = {
408208,
},
["Aberrus Eingang RP Gespräch Szene 22"] = {
408209,
},
["Aberrus Eingang RP Gespräch Szene 23"] = {
408210,
},
["Aberrus Eingang RP Gespräch Szene 25"] = {
408211,
},
["Aberrus Eingang RP Gespräch Szene 26"] = {
408212,
},
["Aberrus Eingang RP Gespräch Szene 27"] = {
408213,
},
["Aberrus Eingang RP Gespräch Szene 28"] = {
408214,
},
["Konvergente Zerstörung"] = {
408216,
},
["Regelmäßigen Schaden entfernen"] = {
408217,
416134,
416136,
416675,
416706,
},
["Schlängelnder Kriecherdrache: Blaue und silberne Rüstung"] = {
408218,
},
["Schlängelnder Kriecherdrache: Gelbe und silberne Rüstung"] = {
408220,
},
["Schlängelnder Kriecherdrache: Weißes Haar"] = {
408221,
},
["Schlängelnder Kriecherdrache: Gekrümmtes Kinnhorn"] = {
408222,
},
["Schlängelnder Kriecherdrache: Kleiner gerippter Hals"] = {
408223,
},
["Konvergente Kugel"] = {
408224,
},
["10GFX_VoidCosmic_Shader"] = {
408232,
},
["Weyrnstein verschenken"] = {
408233,
410318,
410334,
410502,
410504,
410508,
410513,
},
["Weyrnstein aktivieren"] = {
408234,
},
["[DNT] Test Sound Infinite Dragon Channel Beam"] = {
408235,
},
["[DNT] Test Sound Infinite Dragon Nova Heavy"] = {
408237,
},
["[DNT] Totem Visual 2"] = {
408238,
},
["[DNT] Test Sound Infinite Dragon Channel Omni"] = {
408243,
},
["Portal Cosmetic (5 sec duration)"] = {
408244,
},
["Rillenschieferschwinge"] = {
408251,
},
["Rußgeschwärzte Schieferschwinge"] = {
408252,
},
["Gefräßige Schieferschwinge"] = {
408253,
},
["Schieferschwingenverschlinger"] = {
408254,
},
["Tyrannische Dämonen"] = {
408256,
},
["Salverun"] = {
408257,
411721,
411722,
},
["Tyrannische Elemente"] = {
408259,
},
["Tyrannische Technik"] = {
408260,
},
["Tyrannische Wildtiere"] = {
408262,
},
["Skaarn"] = {
408264,
},
["Jadefelsviper"] = {
408265,
},
["Essenzzerstörung"] = {
408268,
},
["Zischende Rune"] = {
408271,
409654,
409659,
409660,
},
["Vantusrune: Aberrus, Schmelztiegel der Schatten"] = {
408272,
409611,
410290,
410291,
},
["[DNT] Blue Crystal Visual"] = {
408274,
},
["Vertrag: Niffen von Loamm"] = {
408278,
409664,
409665,
409666,
},
["Guardian Transition [DNT]"] = {
408280,
408286,
408295,
408348,
408349,
408350,
408351,
408362,
408363,
408364,
408365,
413213,
413215,
413217,
413234,
413235,
419313,
419314,
419316,
424239,
424240,
424242,
},
["Überschattete Legierung"] = {
408282,
},
["Überschatteter flammender Vernichter"] = {
408283,
408711,
408753,
411024,
411594,
},
["[DNT] Water Bubble Channel Omni"] = {
408287,
},
["Überschattete Gürtelschnalle"] = {
408288,
409669,
409671,
409672,
},
["[DNT] Spawn Cosmetic Aura"] = {
408293,
439188,
},
["Rühren..."] = {
408294,
},
["Hitzebeständiger Rettungsring"] = {
408299,
},
["Reservefallschirm"] = {
408304,
409838,
},
["Aquapo"] = {
408308,
},
["Herzsuchermotte"] = {
408311,
},
["Größter Schleimer der Stadt"] = {
408313,
},
["Tiefenmotte"] = {
408314,
},
["Burning Ice Water Visual"] = {
408315,
},
["Sporenerfüllte Kampfbandagen"] = {
408316,
},
["Tränenmotte"] = {
408317,
},
["Wallender Sporenmantel"] = {
408318,
408391,
410230,
410231,
410232,
410233,
415571,
426944,
428427,
},
["[DNT] Yellow Crystal Visual"] = {
408320,
},
["Geheiligte Zeitlinie"] = {
408321,
},
["[DNT] Send Yellow Crystal"] = {
408322,
},
["Rithro"] = {
408323,
},
["Nelthara"] = {
408325,
},
["Überschatteter Einschlagsrundschild"] = {
408326,
408392,
410227,
410228,
},
["Schlafenszeit"] = {
408327,
1271308,
},
["Senega"] = {
408328,
},
["Axel"] = {
408330,
},
["Ping Passenger 2 [DNT]"] = {
408331,
},
["Kromos"] = {
408332,
},
["[DNT] Yellow Beam"] = {
408333,
},
["[DNT] Blue Beam"] = {
408334,
},
["[DNT] Encasing Crystal Shatter"] = {
408338,
},
["Schatten des Raubtiers"] = {
408340,
},
["Kann-rollen-Aura"] = {
408346,
},
["Vampirstärke"] = {
408356,
},
["[DNT] Marron sent home"] = {
408357,
},
["[DNT] Web Attachment"] = {
408366,
},
["Höllisches Herz"] = {
408367,
408370,
408372,
408373,
},
["Teleport: Der Vortexgipfel"] = {
408371,
},
["Geruchsverkleidung verzögert"] = {
408374,
},
["Unheilsbringer"] = {
408377,
},
["Fire Cone Previs"] = {
408378,
},
["Bereit für Ritual"] = {
408380,
},
["Kristallbedeckt"] = {
408381,
},
["Ritualgeschoss"] = {
408382,
},
["[DNT] Hellsteel Bunker Buster"] = {
408389,
408764,
408772,
408774,
},
["Statuette der Vorhergesehenen Kraft"] = {
408397,
},
["Figur der aufziehenden Stürme"] = {
408398,
},
["Chronoport"] = {
408401,
408402,
408405,
408406,
413860,
},
["[DNT] Summon Grummle Packer"] = {
408404,
},
["[DNT] Delay"] = {
408407,
421642,
1296187,
},
["Blinzelschub"] = {
408408,
},
["Glutstein platzieren"] = {
408410,
},
["Arkane Beschleunigung"] = {
408415,
},
["Schreininstandsetzung"] = {
408417,
},
["Alert Security [DNT]"] = {
408418,
},
["Wind der Natur"] = {
408421,
},
["Glitzerwolke"] = {
408445,
408463,
},
["Heiltotem von Iskaara"] = {
408450,
408451,
},
["Glitzer!"] = {
408460,
},
["[DNT] Glimmerfish Trigger Area"] = {
408465,
412007,
412008,
},
["Niffengreifer"] = {
408467,
},
["Enttarnter Räuber"] = {
408468,
411344,
},
["Traumzustand"] = {
408471,
424248,
450346,
},
["Unstete Entladung"] = {
408476,
},
["[DNT] Summon Yak Hide Stitcher"] = {
408489,
},
["Jump Forward [DNT]"] = {
408497,
},
["Mrrrglisches Sprltrrrn"] = {
408499,
408502,
},
["[DNT] Summon Grummle Tanner"] = {
408500,
},
["Hebelwirkung"] = {
408503,
},
["Supererhitzen"] = {
408509,
},
["Goldmines Totem"] = {
408512,
465080,
465101,
465182,
},
["[DNT] Water Float"] = {
408520,
},
["Unbezähmbarer Wächter"] = {
408522,
},
["Anrufung des Wassers"] = {
408526,
},
["Patroclosa Ending Ping [DNT]"] = {
408529,
},
["[DNT]General Trigger Periodic"] = {
408545,
},
["Hartnäckiges Gedeihen"] = {
408546,
},
["Steinling polieren"] = {
408547,
408564,
408565,
},
["Take Item (DNT)"] = {
408548,
408549,
420900,
420902,
420903,
},
["[DNT] Unstable Essence"] = {
408560,
},
["[DNT] Teleport for Vault failsafe"] = {
408561,
},
["Fleisch tragen"] = {
408563,
},
["[DNT]Stun"] = {
408566,
},
["[DNT] Add Vehicle"] = {
408569,
},
["Blühende Infusion"] = {
408571,
429433,
429438,
429474,
},
["Sonnenwendfreudenfeuer"] = {
408573,
},
["Rettungsring"] = {
408580,
408814,
409286,
413395,
},
["Herausforderungspunkte"] = {
408590,
},
["Step 4 Combat Critical  (DNT)"] = {
408594,
},
["Dracothystsplitter kombinieren"] = {
408595,
},
["Zur lebendigen Schattenflamme teleportieren"] = {
408596,
},
["Time of Day (DNT)"] = {
408597,
},
["Zur Evolution der Dracthyr teleportieren"] = {
408598,
},
["Zur Invasion der Zaqali teleportieren"] = {
408599,
},
["Zu Rashok teleportieren"] = {
408600,
},
["Zu Zskarn teleportieren"] = {
408601,
},
["Zu Magmorax teleportieren"] = {
408602,
},
["Zu Neltharion teleportieren"] = {
408603,
},
["Zu Schuppenkommandant Sarkareth teleportieren"] = {
408604,
},
["Lebender Flammenstoß"] = {
408605,
},
["10.1 Underground - Campaign - Ch 6 - Wrathion Seated COSMETIC (SMART)"] = {
408606,
},
["Tiefenlichtglobus"] = {
408607,
408984,
},
["Unbeständiger Kristallsplitter"] = {
408609,
409002,
409003,
},
["[DNT] Spawn Booterang"] = {
408610,
},
["Robuste Tiefenschinderhornschuppe"] = {
408612,
},
["Herausforderungsteilnehmer"] = {
408615,
},
["10.1 Underground - Campaign - Ch 6 - Sabellian Seated COSMETIC (SMART)"] = {
408617,
},
["[DNT] Spawn Credit Trigger"] = {
408618,
411999,
},
["Frakturierter Kristallrückenfederkiel"] = {
408625,
408903,
},
["Winde des Lebens"] = {
408626,
},
["Feurige Schieferschwinge"] = {
408627,
},
["Water Nova [DNT]"] = {
408628,
},
["[DNT] Whelp Dash"] = {
408629,
408759,
},
["[DNT] Test Sound Shadowflame Bolt"] = {
408630,
408720,
408721,
},
["Drachengeschmiedeter Magmaglücksbringer"] = {
408631,
409096,
},
["Smaragdzurückhaltung"] = {
408632,
},
["Zeitrisse"] = {
408633,
},
["Zum Reservoir zurückkehren"] = {
408634,
},
["-"] = {
408638,
},
["Keimende Zwielichtglut"] = {
408641,
408644,
409067,
},
["Kann-Schub-geben-Aura"] = {
408642,
},
["Der Schlichter"] = {
408645,
},
["(DNT) Stun, No Casting, No Fall Dmg"] = {
408646,
1312169,
},
["Kobaltschieferschwinge"] = {
408647,
},
["Erwärmende Schieferschwinge"] = {
408648,
},
["Schattenflammenschieferschwinge"] = {
408649,
},
["Katalogisierte Schieferschwinge"] = {
408651,
},
["Schwelendes Heulen"] = {
408652,
},
["Felsbrockenschlepper"] = {
408653,
},
["Sandige Schieferschwinge"] = {
408654,
},
["Happenschnüffler"] = {
408655,
},
["Steingewicht heben"] = {
408656,
},
["Q06a - Spot 3 - Despawn Clones"] = {
408657,
},
["Kann-driften-Aura"] = {
408658,
},
["Ride Aura Seat 1 - For Wrathion"] = {
408662,
},
["[DNT] Ping Wrathion - Mount Up"] = {
408663,
},
["[DNT] Ping Sabellian - Mount Up"] = {
408664,
},
["Verkohlende Glut"] = {
408665,
453122,
453338,
},
["Ride Aura Seat 1 - For Sabellian"] = {
408666,
},
["[DNT] Flag Remaining NPE Tutorial Complete"] = {
408669,
},
["Q07b - Start, Spawn Bait"] = {
408672,
},
["Eiserne Wache"] = {
408676,
408677,
},
["Drop Chest [DNT]"] = {
408679,
},
["Minor Find - Bunny Visual [DNT]"] = {
408704,
},
["[DNT] Barrier"] = {
408705,
1314278,
1314279,
},
["[DNT] Channel to Artifact Bunny"] = {
408706,
},
["Fire Missiles to Shadowflame Vial [DNT]"] = {
408707,
408708,
},
["[DNT] Points Full Ping"] = {
408709,
411989,
},
["Brulstampfer"] = {
408710,
},
["Zersplitterte Flammen"] = {
408712,
408713,
408714,
},
["Zersplitterter Schatten"] = {
408715,
408716,
408717,
},
["[DNT] Open Treasure Chest"] = {
408722,
408733,
},
["Q07b - Placed Bait Invis Aura"] = {
408723,
},
["[DNT] Test Sound Shadowflame Channel Omni"] = {
408724,
},
["[DNT] Test Sound Shadowflame Nova Heavy"] = {
408725,
},
["[DNT] Test Sound Shadowflame Channel Beam"] = {
408726,
},
["[DNT] Test Sound Shadowlava Channel Beam"] = {
408727,
},
["[DNT] Test Sound Shadowlava Nova Heavy"] = {
408728,
},
["[DNT] Test Sound Shadowlava Channel Omni"] = {
408729,
},
["[DNT] Test Sound Shadowlava Bolt"] = {
408731,
408732,
408734,
},
["Papier sammeln"] = {
408735,
},
["Brodelnder Jähzorn"] = {
408737,
408757,
},
["Warum springt Ihr hier runter?"] = {
408739,
408741,
},
["Paradoxon"] = {
408742,
413564,
414916,
417543,
417792,
},
["Archäologieassistent"] = {
408745,
415914,
417676,
422161,
422694,
},
["Update Phases / Zone Auras - Nearby Units"] = {
408748,
},
["Mrrglruf des Mrrrrgls"] = {
408749,
},
["Brodelndes Potenzial"] = {
408754,
},
["[DNT] Ignara Teleport to Kagni"] = {
408756,
},
["Blutroter Flug"] = {
408760,
},
["Rubinerschöpfung"] = {
408761,
},
["Vulkantotem"] = {
408767,
408786,
1228141,
1228162,
1230340,
1242036,
1262041,
},
["Inspirierender Blitz"] = {
408770,
408773,
},
["Höhlenskorpione"] = {
408771,
408803,
408810,
},
["Zündungsrausch"] = {
408775,
},
["Beobachtung beenden"] = {
408780,
},
["Q09/Q10 - Exit Clones - Event"] = {
408781,
},
["Ashkandur, Untergang der Bruderschaft"] = {
408790,
408791,
},
["Scareloc Viz Aura [DNT]"] = {
408792,
},
["Schneckensnacks"] = {
408794,
},
["[DNT] Sarkareth's Oathbinder"] = {
408796,
},
["Schneckenstopfen!"] = {
408797,
415048,
},
["Lavaimpuls"] = {
408798,
408799,
},
["[DNT] Channel to Totem"] = {
408812,
},
["Djaruun, Säule der Flamme der Ältesten"] = {
408815,
408832,
408836,
},
["Scareloc Trigger [DNT]"] = {
408816,
},
["Tunneling Rockborer [DNT]"] = {
408823,
408826,
},
["Rikscha fahren"] = {
408827,
},
["[DNT] Near Spores"] = {
408829,
},
["Wühlendes Schmettern"] = {
408830,
},
["[DNT] Summon Glowspore"] = {
408837,
},
["Neblies Mananebel"] = {
408842,
},
["Kosmetisch, RP"] = {
408843,
},
["[DNT] Summon Drums"] = {
408844,
},
["[DNT] Spore Loc Kill Credit"] = {
408845,
},
["Q11 - Zauber abbrechen"] = {
408846,
},
["Pilzpollen"] = {
408847,
408848,
},
["Ping Controller DONT USE ME"] = {
408849,
},
["Create Artifact Loot [DNT]"] = {
408852,
433090,
433091,
},
["Absoluter Glaube"] = {
408853,
410183,
},
["Create Red Herring loot [DNT]"] = {
408854,
},
["Shadow Missiles to Shadowflame Vial [DNT]"] = {
408859,
408860,
},
["Fire to Shadowflame Vial Missiles [DNT]"] = {
408861,
408862,
408863,
},
["Shadow to Shadowflame Vial Missiles [DNT]"] = {
408864,
408865,
408866,
},
["Kollationsstation"] = {
408867,
408868,
408943,
},
["Scannen..."] = {
408869,
},
["Voraxian Ping (DNT)"] = {
408870,
},
["[DNT] Aberrus - Sound Reducer - Sconce/Tank Volume Reduction"] = {
408871,
},
["Aufputschender Schub"] = {
408872,
},
["Weltquests der Zaralekhöhle"] = {
408876,
},
["Gewebeprobe"] = {
408886,
},
["Felswurf"] = {
408888,
424328,
465337,
465338,
},
["Sterilisierung"] = {
408900,
},
["Erschütternde Flamme"] = {
408901,
408904,
},
["[DNT] Drums Visual"] = {
408902,
},
["[DNT] Cast Summon Drums"] = {
408905,
},
["Mister Schattens Kutsche fahren"] = {
408907,
409565,
},
["[DNT] Hold Potion"] = {
408908,
},
["[DNT] Excavation All Cooldown"] = {
408909,
},
["[DNT] Ping Wrathion's Mount - Start Flight Path"] = {
408910,
},
["Alter Magmaköder"] = {
408912,
408913,
408919,
},
["[DNT] Spore Loc Found"] = {
408914,
},
["Magmaköder"] = {
408915,
},
["Wildbalgtrommeln schlagen"] = {
408918,
},
["[DNT] Power Stack Test + Credit Tracker"] = {
408922,
},
["Zwillingsflammen"] = {
408923,
408927,
409647,
409648,
},
["[DNT] Reverse Cast Ride Seat 1 - Wrathion"] = {
408925,
},
["Verderbte Flammen"] = {
408929,
408931,
408933,
470226,
1257542,
},
["Einäschernde Flammen"] = {
408930,
408932,
408934,
},
["[DNT] Random Event Cooldown"] = {
408935,
},
["Erholung des Erdwächters"] = {
408937,
},
["Garrams gemessene Schnelligkeit"] = {
408938,
},
["[DNT] Reverse Cast Ride Seat 1 - Sabellian"] = {
408941,
},
["Scan abgeschlossen"] = {
408942,
},
["Enter Prototype 02 (DNT)"] = {
408945,
},
["Läuternder Atem"] = {
408946,
408947,
408957,
},
["Roggy"] = {
408949,
},
["Scan Me [DNT]"] = {
408951,
},
["[DNT] Push Loot: Hearthstone"] = {
408952,
},
["[DNT] Hold Raw Gems"] = {
408954,
},
["Calm Gumm"] = {
408958,
},
["Kerze nehmen"] = {
408963,
408965,
425110,
428568,
},
["Fanillys wunderschöne Inspiration"] = {
408964,
},
["Sabellian Ch2 bridge to Ch3 Event"] = {
408968,
},
["Drachenblitz"] = {
408970,
},
["Q09 - Market Event"] = {
408974,
},
["Kriecherdrache des Obsidiangladiators"] = {
408977,
},
["Q09 - Market Crystal Drop"] = {
408978,
408979,
408982,
},
["Q09 - Market - Kill Credit"] = {
408981,
},
["Tiefenlichtharmonie"] = {
408983,
},
["10.1 - Aura Stacks - FOR TESTING ONLY - pt 1 [DNT]"] = {
408986,
},
["10.1 - Aura Stacks - FOR TESTING ONLY - pt 2 [DNT]"] = {
408990,
},
["Q09 - Myrrit - Kill Credit"] = {
408997,
409424,
409430,
409431,
},
["[DNT] Summon Rock Viper"] = {
408998,
},
["Kill Credit - Blue Racer Won"] = {
408999,
},
["Dummy Spell Event"] = {
409006,
},
["Q09 - Boxers - Fight Offer Ping"] = {
409008,
},
["[DNT] Holding Shovel"] = {
409015,
},
["Infiziertes Geschlabber"] = {
409018,
409042,
},
["Erdbebenausgrabung"] = {
409019,
},
["Rambling with Rupert - WQ [DNT]"] = {
409020,
409021,
},
["Kill Credit - Teal Racer Won"] = {
409025,
},
["Kill Credit - Roggy Racer Won"] = {
409027,
},
["Kill Credit - Orange Racer Won"] = {
409028,
},
["Niffenauftauchen"] = {
409029,
},
["Niffenabtauchen"] = {
409031,
},
["Boshafte Kriegsschnecke"] = {
409032,
409034,
},
["[DNT]Worldstate checker"] = {
409033,
},
["Gefahr erschnüffeln"] = {
409035,
},
["Versetzungsblitz"] = {
409036,
409037,
410737,
410776,
},
["Geronnene Masse"] = {
409041,
410357,
410360,
410361,
},
["Threat Ping [DNT]"] = {
409043,
1283315,
},
["Entstellte Realität"] = {
409044,
},
["Q06a - Abandon Cancels"] = {
409046,
},
["[DNT] Reset Myrrit to Entrance"] = {
409047,
},
["[DNT] RP"] = {
409048,
},
["Furorion retten"] = {
409049,
},
["Q06a - Rescue Wrathion"] = {
409050,
},
["Transportmittelaura"] = {
409052,
},
["[DNT] Pick Up Object"] = {
409053,
409055,
409061,
409118,
409695,
411998,
},
["Sickernde Lava"] = {
409058,
},
["Trank der Heilung"] = {
409065,
},
["[DNT] Invisibility Channel"] = {
409072,
},
["Kostbarkeit der Niffen von Loamm"] = {
409074,
},
["Schnelligkeit des Zwielichts"] = {
409077,
},
["[DNT] Whelp - Race - Black - Start - 001"] = {
409083,
},
["[DNT] Hold Up Shovel"] = {
409085,
},
["Warme Dankbarkeit des Flammenmeisters"] = {
409087,
},
["Q06a - Skip Ending RP"] = {
409088,
},
["Meisterschaft: Hand des Lichts"] = {
409089,
},
["Andenken an neugeknüpfte Bande"] = {
409092,
},
["Magmasalve"] = {
409095,
},
["Kristalline Beschwörungen"] = {
409110,
},
["Q07a - Conditional POI Aura - Relic 3"] = {
409111,
},
["Q07a - Conditional POI Aura - Relic 1"] = {
409112,
},
["Kill Credit: Objective Complete - AoE [DNT]"] = {
409116,
},
["[DNT] Summon Muster"] = {
409122,
},
["[DNT] Cast Summon Muster"] = {
409124,
},
["Kompass des Forschers ehrenhalber"] = {
409125,
},
["Play Scene PH [DNT]"] = {
409130,
409131,
409162,
409178,
409180,
409182,
409208,
},
["[DNT] Holding Cloth"] = {
409132,
},
["Play RTC: 10.1 - Campaign - C2 - RTC C (YGR) [DNT] - PH"] = {
409134,
},
["Rossmars würdevoller Großmut"] = {
409136,
},
["Q06a - Player Opening Invis"] = {
409137,
},
["Wilde Pestilenz"] = {
409139,
409183,
},
["[DNT] Cancel Stun"] = {
409141,
},
["Play RTC: 10.1 - Campaign - C2 - RTC A (YGR) [DNT] - PH"] = {
409146,
},
["Niffenbuddelfäustlinge"] = {
409147,
},
["Play RTC: 10.1 - Campaign - C2 - RTC B (YGR) [DNT] - PH"] = {
409148,
},
["Alex' Test"] = {
409155,
},
["[DNT]Golem Clickable"] = {
409156,
},
["Q05 - Abandon Spell"] = {
409159,
413700,
},
["Schüchtis Leckerlis"] = {
409167,
409176,
409181,
},
["Tricksis Leckerlis"] = {
409168,
409203,
409204,
},
["Niffen Diggin' Mits [DNT]"] = {
409169,
},
["Brulees Leckerlis"] = {
409171,
409200,
409201,
},
["Roggys Leckerlis"] = {
409173,
409206,
409207,
},
["[DNT] Kill Credit Ping"] = {
409179,
464738,
465359,
},
["Anim [DNT]"] = {
409186,
409202,
445170,
1216065,
1216103,
1216106,
1247561,
1279945,
1279947,
},
["Q02 - Abandon/Complete"] = {
409187,
},
["Elementarturbogang"] = {
409190,
},
["Totem - Periodic Energize Demon Creator [DNT]"] = {
409192,
},
["Q06a - Cancel Invis Phase"] = {
409194,
},
["Riverbed - Major Find - Clear All + Despawn [DNT]"] = {
409195,
},
["Q06a - Player Opening Invis Aura"] = {
409197,
},
["Cosmetic - Stealth [DNT]"] = {
409199,
},
["Cosmetic - Conversation [DNT]"] = {
409205,
},
["Schnecke anpingen"] = {
409209,
409344,
409376,
409380,
},
["Q06 - Accept Spell"] = {
409210,
409211,
409212,
},
["Azurblauer Blitz"] = {
409216,
},
["Azurblaues Geschick"] = {
409217,
},
["Uralte Erinnerungen gewähren"] = {
409218,
412255,
},
["[DNT] Room Screen Effect"] = {
409219,
409220,
409221,
},
["[DNT]Conduit Stalker Top Visual Aura"] = {
409222,
},
["Zurückerobertes Handschuhchassis"] = {
409224,
},
["Ch04 - Everyone Go [DNT]"] = {
409225,
},
["Cosmetic - Defender Spawn [DNT]"] = {
409227,
},
["Shalasars Führung - Kugeln"] = {
409229,
},
["Quest festlegen"] = {
409236,
1234872,
},
["[DNT] Near Deephollow Lake"] = {
409237,
},
["Kopf bergen"] = {
409244,
414972,
414980,
414981,
},
["Kopf fallen lassen"] = {
409245,
},
["[DNT] Lifting"] = {
409246,
},
["Generic Blocker Aura [DNT]"] = {
409247,
460442,
464327,
},
["[DNT] Cave C Safety"] = {
409248,
409252,
},
["Head Respawn Trigger[DNT]"] = {
409253,
},
["Scareloc Quest Aura [DNT]"] = {
409254,
},
["[DNT] First Trip to Races"] = {
409255,
},
["Magmaklauenköder"] = {
409257,
409265,
409269,
409296,
},
["Ausrottungsschlag"] = {
409260,
409261,
409266,
409268,
410901,
414300,
416259,
419278,
419279,
419282,
},
["Personal Detection Area Trigger [DNT]"] = {
409262,
},
["Sphäre bergen"] = {
409264,
},
["Partikel der Möglichkeiten"] = {
409267,
409274,
419934,
419954,
},
["Reißende Erdstacheln"] = {
409283,
409287,
409288,
409297,
409590,
410903,
},
["Forscher unter Feuer"] = {
409284,
},
["Spray Tutorial [DNT]"] = {
409289,
},
["[DNT] Cursed"] = {
409290,
},
["[DNT] Magma Puddle"] = {
409294,
},
["Elan wiederherstellen"] = {
409295,
409302,
},
["Gewichtheben"] = {
409298,
409389,
431718,
},
["Verweilende Schatten"] = {
409299,
},
["Aberrus Eingang RP Gespräch Szene 12"] = {
409300,
},
["Sphäre fallen lassen"] = {
409301,
},
["Sphere Respawn Trigger[DNT]"] = {
409303,
},
["[DNT] Zaralek Cavern - Ambience Controller for Loamm"] = {
409305,
},
["Lodernder Schnabel"] = {
409307,
},
["Tiefenschinderköder"] = {
409308,
409309,
},
["Q09 - Start Drogboxer Sparring"] = {
409310,
},
["Start Excavation Ping (DNT)"] = {
409312,
435221,
435226,
},
["Erde niedermähen"] = {
409313,
},
["[DNT] Channel to Major Find"] = {
409314,
},
["Stop Excavation Ping (DNT)"] = {
409316,
},
["Test Kill Credit Spell [DNT]"] = {
409318,
},
["Beobachtungsmodus"] = {
409319,
},
["Arm fallen lassen"] = {
409321,
},
["Arm bergen"] = {
409322,
},
["Arm Respawn Trigger[DNT]"] = {
409323,
},
["[DNT] Smelly Location Agrul Dig"] = {
409327,
},
["Instabile Schattenflamme"] = {
409328,
},
["Reaktive Haut"] = {
409329,
410256,
},
["Naturerfüllt"] = {
409332,
409334,
409384,
},
["Arkanerfüllt"] = {
409338,
409339,
410678,
472965,
1226638,
1244355,
1245322,
},
["Schattenerfüllt"] = {
409340,
409341,
410653,
},
["Heiligerfüllt"] = {
409342,
409343,
410680,
},
["Scareloc Spawn Viz [DNT]"] = {
409345,
},
["Hartnäckigkeit des Tiefenschinders"] = {
409347,
},
["Stoffbrille des Obsidiankämpfers"] = {
409351,
},
["Flammende Schwingen"] = {
409352,
409358,
409363,
},
["Lederbrille des Obsidiankämpfers"] = {
409353,
},
["Kettenbrille des Obsidiankämpfers"] = {
409355,
},
["Plattenbrille des Obsidiankämpfers"] = {
409356,
},
["[DNT] Buzzing Orbs charge"] = {
409357,
},
["In the Attunement Location [DNT]"] = {
409360,
},
["10.1.5 Warlock Expansion - Darkmoon Faire Teleport [DNT]"] = {
409366,
},
["Wiederhergestellt"] = {
409369,
423447,
},
["Bereit für Schweiß"] = {
409370,
},
["Grenzüberprüfung"] = {
409371,
409586,
409588,
},
["Erde zerrütten"] = {
409373,
409415,
},
["Kollabierende Erde"] = {
409377,
},
["Schatten und Flamme"] = {
409385,
410808,
1221620,
1221634,
1221647,
1221695,
1221698,
1221746,
1221747,
1221831,
1222390,
},
["Zunehmender Regen"] = {
409391,
},
["Push Conversation [DNT]"] = {
409392,
},
["Seismischer Klatscher"] = {
409398,
},
["Shadow Power [DNT]"] = {
409399,
},
["Flame Power [DNT]"] = {
409400,
},
["Fiery Meteor Timer [DNT]"] = {
409401,
},
["Coalescing Void Timer [DNT]"] = {
409402,
},
["Package Dropped"] = {
409409,
409481,
},
["Zuckerkieselinduzierte Raserei!"] = {
409410,
},
["Searching Through Myrrit Treasure (DNT)"] = {
409419,
409421,
409426,
},
["Schatz untersuchen"] = {
409420,
409422,
409427,
},
["Searching Through Bag - Crystal Drop (DNT)"] = {
409425,
},
["Der stille Stern"] = {
409434,
409600,
410762,
},
["Sengendes Sekret"] = {
409437,
},
["Die Stimme ruft"] = {
409442,
},
["Stimme des stillen Sterns"] = {
409443,
411780,
},
["Pyroklastisches Zerschmettern"] = {
409445,
},
["Inside Tank [DNT]"] = {
409446,
},
["Macht jenseits aller Vorstellungskraft"] = {
409447,
},
["Übernahme aus dem Jenseits"] = {
409449,
},
["[DNT] Spellvis for Staff"] = {
409452,
},
["Leave Area Reset [DNT]"] = {
409454,
},
["Q09 - Boxers - Cancel Conversation"] = {
409458,
},
["Q09 - Classroom - Cancel Conversation"] = {
409460,
},
["Q09 - Market - Cancel Conversation"] = {
409461,
},
["Verstärkte Verteidigung"] = {
409462,
},
["DNT - Loamm Niffen - Rank 19 Unlock Quest"] = {
409466,
},
["Vergifteter Geist"] = {
409470,
},
["Drachenhelme"] = {
409471,
},
["Verseuchter Geist"] = {
409472,
},
["Lavaläuterung"] = {
409473,
409474,
409476,
},
["Befallene Seele"] = {
409475,
409489,
1306913,
},
["Zorn von Fyrakk"] = {
409477,
409486,
409498,
409501,
410090,
410091,
410092,
},
["Inspirierte Worte"] = {
409479,
},
["Vergiftete Schneiden"] = {
409483,
409587,
},
["Convo [DNT]"] = {
409484,
409485,
447147,
447163,
},
["Einsammeln..."] = {
409487,
409516,
409517,
414438,
414510,
414519,
415332,
415333,
415334,
417278,
419129,
427545,
428174,
428228,
428235,
428237,
},
["Insigne der Niffen von Loamm"] = {
409490,
409643,
411580,
425591,
},
["Cosmetic - Sleep Zzz - Very Small Zs - Snail"] = {
409491,
},
["Befallener Schrei"] = {
409492,
},
["[DNT] Spellvis for Ruby Observer"] = {
409497,
},
["[DNT] Spellvis for Hood"] = {
409500,
},
["Schwarzfeuerglut"] = {
409502,
},
["[DNT] Spellvis for Shoulders"] = {
409506,
},
["[DNT] Aura: Combat Phase"] = {
409508,
409556,
},
["Kerze platzieren"] = {
409509,
409548,
1289934,
},
["Chopper benutzen"] = {
409511,
409795,
},
["Zugang zum Reliquiar"] = {
409513,
},
["[DNT]Incense Herbs Aura"] = {
409514,
},
["Schrecklocteile tragen"] = {
409518,
},
["Zugang"] = {
409522,
},
["[DNT]Incense Herbs"] = {
409523,
},
["[DNT]Incense Slime Kill Credit and Aura Cancel"] = {
409529,
},
["FX Test Shader [DNT]"] = {
409531,
422531,
1249816,
},
["[DNT] Enable Repair"] = {
409533,
},
["Assemble Scareloc [DNT]"] = {
409536,
},
["Place Me (DNT)"] = {
409546,
},
["Schimmernde Schuppentrommeln"] = {
409555,
},
["Balgummantelte Trommeln"] = {
409557,
},
["Schmetternder Ansturm"] = {
409558,
414075,
1234888,
1234889,
1234890,
1234917,
1234924,
},
["Temporale Wunde"] = {
409560,
409722,
409992,
409993,
409994,
},
["Boulder Visual"] = {
409577,
},
["Vorabladung von Schlossabbruch"] = {
409591,
},
["Feuerelementarstrahl"] = {
409594,
410331,
410339,
410343,
},
["Bröckelnde Fassade"] = {
409595,
409596,
409597,
409598,
},
["Ensemble: Verzierte Laborkleidung der Schwarzdrachen"] = {
409603,
},
["Teleport: Azmerloth"] = {
409609,
},
["Teleport: Tyrholdreservoir"] = {
409610,
},
["Vantusrune: Echo von Neltharion"] = {
409617,
409618,
411490,
411491,
411536,
411537,
},
["Vantusrune: Kazzara, die Höllengeschmiedete"] = {
409619,
409620,
411469,
411470,
411471,
411507,
411513,
},
["Vantusrune: Schattenflammenelementar"] = {
409621,
409622,
411476,
411477,
411514,
411515,
},
["Vantusrune: Die vergessenen Experimente"] = {
409623,
409624,
411478,
411479,
411516,
411517,
},
["Vantusrune: Invasion der Zaqali"] = {
409625,
409626,
411480,
411481,
411523,
411526,
},
["Vantusrune: Rashok"] = {
409627,
409628,
411483,
411485,
411527,
411528,
},
["[DNT] World Generic Dismount Pulse"] = {
409631,
},
["Pulverisierendes Ausatmen"] = {
409633,
409634,
409635,
409642,
409667,
409875,
417484,
},
["Vantusrune: Der aufmerksame Verwalter Zskarn"] = {
409637,
409638,
411486,
411487,
411530,
411532,
},
["Vantusrune: Magmorax"] = {
409639,
409640,
411488,
411489,
411534,
411535,
},
["Vantusrune: Schuppenkommandant Sarkareth"] = {
409641,
409644,
411492,
411493,
411538,
411539,
},
["Teuflische Flammen"] = {
409645,
},
["Expeditionsvergütung"] = {
409646,
},
["Braut..."] = {
409650,
438979,
},
["Umbralfeuerfunken"] = {
409652,
},
["Verfolger für Abstimmungsgegenstände"] = {
409653,
},
["Piekser für Abstimmungsgegenstände"] = {
409655,
409656,
},
["Smelly Disturbed Dirt [DNT]"] = {
409657,
},
["Attune Item Ping (DNT)"] = {
409661,
409662,
409663,
},
["Sehermodus"] = {
409668,
431142,
},
["Brüllen des schwarzen Drachen"] = {
409670,
409673,
409674,
},
["Chronoschutz"] = {
409676,
409678,
},
["Feuer verzaubern"] = {
409683,
},
["Essenz des Frostes"] = {
409684,
},
["Schattenfrost"] = {
409685,
},
["Frost verzaubern"] = {
409686,
},
["Essenz der Schatten"] = {
409688,
},
["Schatten verzaubern"] = {
409690,
},
["Geduldiger Taktiker"] = {
409692,
409729,
},
["Geschmolzene Ermächtigung"] = {
409696,
},
["[DNT]Incense Crystals"] = {
409700,
},
["[DNT]Incense Crystals Aura"] = {
409702,
},
["Schreckensfeueratem"] = {
409703,
409704,
},
["Aggro-Ping"] = {
409705,
433867,
433893,
1287216,
},
["Wurf!"] = {
409707,
},
["Zorn von Ruvaraad"] = {
409708,
},
["Fire Cast [DNT]"] = {
409709,
},
["Researchers Under Fire Tier 4 Weekly Reward Tracker"] = {
409710,
},
["Earth Cast [DNT]"] = {
409712,
},
["Researchers Under Fire Tier 3 Weekly Reward Tracker"] = {
409714,
},
["Researchers Under Fire Tier 2 Weekly Reward Tracker"] = {
409715,
},
["Researchers Under Fire Tier 1 Weekly Reward Tracker"] = {
409716,
},
["Q09 - End Drogboxer Sparring"] = {
409717,
},
["[DNT] Spell Fizzle"] = {
409718,
},
["Aggro-Aura"] = {
409719,
},
["[DNT] Enchant Hat"] = {
409720,
},
["Zauberformel der Freiheit"] = {
409721,
},
["Zaubersicherheit des Staubhändlers"] = {
409723,
},
["Ritus von Ruvaraad"] = {
409725,
},
["Scheuen Tiefenschinder beschwören"] = {
409726,
},
["Scheue Steinklaue beschwören"] = {
409727,
},
["Scheuen Kristallschuppensteinspalter beschwören"] = {
409728,
},
["Scheue Viper beschwören"] = {
409730,
409740,
},
["[DNT] Defender Aura"] = {
409732,
},
["Scheuen Lavazahn beschwören"] = {
409733,
},
["Scheue Magmakobra beschwören"] = {
409734,
},
["Glutthalverteidiger"] = {
409735,
412541,
},
["Scheuen Tiefschreiter beschwören"] = {
409736,
},
["Scheuen kolossalen Tiefschreiter beschwören"] = {
409739,
},
["Scheuen Schieferfang beschwören"] = {
409741,
},
["Scheuen Schwefelschreiter beschwören"] = {
409742,
},
["Scheuen kolossalen Schwefelschreiter beschwören"] = {
409743,
},
["Schleifender Gewittersturm"] = {
409745,
409747,
},
["Schattenwort: Niedertracht"] = {
409746,
},
["Rasende Attacke"] = {
409756,
},
["Zerschmetternder Angriff"] = {
409757,
},
["Frachtkopter benutzen"] = {
409764,
409770,
},
["[DNT] Agrul Dig"] = {
409767,
},
["[DNT] Wearing Glasses"] = {
409771,
},
["Gletscherhärten"] = {
409772,
411551,
},
["[DNT] Throw Seeds"] = {
409773,
},
["Obsidiansplitter"] = {
409776,
},
["[DNT] Book Visual"] = {
409777,
},
["[DNT] Hold Magnifying Glass"] = {
409790,
},
["Vulkanische Stärke"] = {
409833,
},
["Verwichtelte Instinkte"] = {
409835,
},
["Medizinisches Verbandsset"] = {
409839,
409923,
},
["Draconic Phial Cauldron Tracker (DNT)"] = {
409840,
409871,
},
["Drop Potion (DNT)"] = {
409841,
},
["Drop Fire Candle (DNT)"] = {
409844,
},
["Drop Rock (DNT)"] = {
409845,
},
["Lodernde Splitter"] = {
409848,
},
["Frostfeld"] = {
409850,
413440,
440747,
440759,
455090,
1297648,
},
["Zu heiß zum Anfassen"] = {
409873,
},
["Gegenklage"] = {
409877,
},
["Schöpfungen pulverisieren"] = {
409879,
409882,
409883,
409884,
},
["Steindispersion"] = {
409881,
409969,
},
["Reißendes Stampfen"] = {
409885,
},
["[DNT] Smell-o-vision"] = {
409886,
},
["[DNT] Teleport for Vault failsafe 2"] = {
409887,
},
["Scridorsas müffelnder Einfallsreichtum"] = {
409888,
},
["Lodernde Schattenflammenglut"] = {
409891,
},
["Essenzsammeln"] = {
409896,
},
["Spielercharakter"] = {
409897,
417800,
},
["Buff 1 [DNT]"] = {
409901,
},
["Buff 2 [DNT]"] = {
409902,
},
["Buff 3 [DNT]"] = {
409903,
},
["Dingerfänger"] = {
409912,
409926,
434664,
},
["Medizinisches Verbandsset - Erste Hilfe"] = {
409915,
},
["Betäubender Angriff"] = {
409921,
},
["Dimensionale Durchbohrung"] = {
409927,
409937,
409939,
411224,
},
["[DNT] Burrow and Teleport"] = {
409948,
},
["Push Loot [DNT]"] = {
409950,
421100,
421108,
421113,
421114,
421116,
421117,
425764,
1217832,
1231802,
1249048,
1256594,
1257862,
1257971,
1257972,
1257973,
1257974,
1257975,
1257976,
1257977,
1257978,
1257979,
1258413,
1265413,
1269188,
},
["[DNT] Neltharion Stats"] = {
409970,
},
["Infernowut"] = {
409973,
409975,
409980,
},
["Reise nach Tal'gurub"] = {
409982,
409985,
409986,
413838,
},
["Symbolischer Sieg"] = {
409987,
457062,
457167,
},
["Player Abandon"] = {
409989,
440972,
1269063,
},
["Flag Hat Negotiation Step 1 Complete [DNT]"] = {
409991,
},
["[DNT] Holding Fishing Rod"] = {
409995,
},
["[DNT] Practice Cast"] = {
409997,
},
["[DNT] Successful Cast"] = {
409998,
},
["[DNT] Burrow and Teleport 2"] = {
410000,
},
["Seelenfanginfusion"] = {
410007,
},
["Scrybbils wunderbare Wanderlust"] = {
410017,
},
["Urtümliche Fraktur"] = {
410018,
},
["Natürliche Schnelligkeit"] = {
410022,
},
["Umbrazauberformel"] = {
410024,
},
["Aufhebung"] = {
410031,
},
["Energy [DNT]"] = {
410066,
},
["Aiding the Accord - Cave - Quest Complete [DNT]"] = {
410067,
},
["Aiding the Accord - Suffusion - Quest Complete [DNT]"] = {
410068,
},
["Aiding the Accord - Researchers - Quest Complete [DNT]"] = {
410069,
},
["Schattenflamme entfesseln"] = {
410070,
},
["Pfad des Freibeuters"] = {
410071,
},
["Schattenflammenenergie"] = {
410073,
410075,
410077,
410084,
},
["Pfad der schwärenden Fäulnis"] = {
410074,
},
["Pfad des Erdwächters"] = {
410078,
},
["Domäne des Pfads des Winds"] = {
410080,
},
["Seelenfangvitalität"] = {
410082,
},
["Vakuumdissonanz"] = {
410087,
410088,
},
["Dinns Trommel"] = {
410127,
},
["Getränkedrogbar"] = {
410128,
},
["Mitternacht auf dem Jahrmarkt"] = {
410129,
},
["Tom"] = {
410130,
},
["Forscherschubkarre"] = {
410132,
},
["Geworfener Becher"] = {
410133,
},
["Zeitlinienschutz"] = {
410134,
410136,
410314,
410316,
414330,
414332,
414333,
414363,
414365,
414654,
414655,
},
["Phiarys feuriger Eintopf"] = {
410135,
},
["Verlorene Drachenschuppe"] = {
410137,
410148,
},
["Zerschmetternder Vorstoß"] = {
410138,
411639,
411703,
},
["[DNT] Eat Stew"] = {
410141,
},
["[DNT] Horseman Cackle"] = {
410143,
410146,
},
["Rescue credit [DNT]"] = {
410149,
},
["[DNT] Control Aura"] = {
410150,
},
["[DNT] Cancel Control Aura"] = {
410151,
},
["Flag Player can see Hat in Vendor [DNT]"] = {
410152,
},
["Schattenflammengeist"] = {
410153,
410159,
},
["10.1 Zaralek - Glimmerogg - Drogbar - Carry Torch (MDE)"] = {
410154,
},
["[DNT] Capture Mode"] = {
410155,
},
["Flag Hat Negotiation Step 2 Complete [DNT]"] = {
410157,
},
["Flag Hat Negotiation Step 3 Complete [DNT]"] = {
410158,
},
["[DNT] Hold Grub"] = {
410160,
},
["[DNT] Throw Cage - Default"] = {
410161,
},
["[DNT] Myrrit Ride Vehicle"] = {
410162,
410171,
},
["[DNT] Hold Snail"] = {
410164,
},
["[DNT] Myrrit Guardian"] = {
410165,
},
["[DNT] Quit Throw Mode"] = {
410166,
},
["[DNT] Hold Root"] = {
410168,
},
["[DNT] Hot Head"] = {
410170,
},
["Geschmolzenes Ritual"] = {
410172,
410177,
410178,
411205,
412264,
412287,
},
["Drohender Einsturz"] = {
410179,
410375,
410376,
410377,
410379,
410380,
410382,
410383,
410385,
410386,
410388,
410389,
410390,
410391,
410392,
410393,
410395,
410396,
410397,
410398,
410399,
410400,
410401,
410402,
410403,
410404,
410405,
},
["[DNT] Myrrit Interact"] = {
410180,
},
["Allowed in Caves [DNT]"] = {
410181,
},
["Höhlenflucht"] = {
410184,
},
["Eject Player [DNT]"] = {
410185,
},
["Seltsamer Zylinder"] = {
410186,
410192,
},
["Flugquest starten"] = {
410194,
},
["Flugquest der Horde starten"] = {
410195,
},
["Flugquest der Allianz starten"] = {
410196,
},
["[DNT] Oathbinder"] = {
410197,
},
["Eiselementarstrahl"] = {
410198,
410337,
410340,
410341,
},
["Erdelementarstrahl"] = {
410203,
410329,
410330,
410336,
},
["Luftelementarstrahl"] = {
410204,
410335,
410338,
410342,
},
["Teilnutzungsgutscheine für Glimmerogg"] = {
410206,
},
["[DNT] Cudgel Screenshake"] = {
410208,
},
["Death Plane [DNT]"] = {
410210,
410212,
411009,
411010,
424149,
424151,
},
["Start Dig [DNT]"] = {
410211,
},
["[DNT] Wallclimb Indicator Visual"] = {
410213,
410237,
},
["Myrrits Buddelkumpel"] = {
410214,
},
["Burrow with Player [DNT]"] = {
410215,
},
["Irdene Hartnäckigkeit"] = {
410218,
},
["Shadowflame Power [DNT]"] = {
410221,
},
["Gloom Conflagration Timer [DNT]"] = {
410222,
},
["[DNT] Test Spell for Area Fill"] = {
410224,
},
["Überschatteter Feuerbrand"] = {
410226,
},
["Einschlagsrundschild aus Höllenstahl"] = {
410229,
455213,
},
["Ponzos Creme"] = {
410242,
410281,
},
["Zerschmetterter Geist"] = {
410246,
410833,
},
["Meisterschäfer"] = {
410248,
410259,
},
["Strahlende Barriere"] = {
410249,
414493,
415828,
1248847,
1248865,
1249595,
1261023,
},
["Gefährliches Schicksal"] = {
410253,
439606,
},
["Schwer heben"] = {
410257,
},
["Oberanführer"] = {
410260,
1281364,
1281365,
},
["Qualvolle Erfrischung"] = {
410267,
468484,
},
["[DNT] Spellvis for Spectral State"] = {
410268,
},
["Pferdegroße Entenattrappe"] = {
410269,
},
["Klammernde Leere"] = {
410270,
410271,
1257597,
1257599,
1257602,
1257604,
1257610,
},
["Drogbarhelfer beschwören"] = {
410273,
410274,
410282,
410283,
},
["Qualvolle Schmerzen"] = {
410276,
468483,
},
["Fleischbrocken"] = {
410277,
410279,
410286,
1257612,
1257616,
1257720,
},
["Schnüffelmaus"] = {
410280,
},
["Bei den Hörnern"] = {
410284,
},
["Abreißen"] = {
410285,
410287,
1213707,
1213785,
1257617,
1257724,
1257913,
1289689,
},
["Klickende Schere"] = {
410288,
465735,
},
["Trägt Ketten"] = {
410299,
},
["Alphakanalisierung"] = {
410300,
410826,
},
["Blutgeschmiedete Rüstung"] = {
410301,
410305,
},
["Kristallfracht"] = {
410306,
},
["[DNT] Personal Aura Test"] = {
410312,
},
["[DNT] Submerge"] = {
410313,
},
["[DNT] Personal Aura A"] = {
410317,
},
["Rage"] = {
410319,
},
["Zauberschützer"] = {
410320,
},
["Klebriger Glitzerschuppenklumpen"] = {
410322,
410323,
},
["Klebrige Glitzerschuppe"] = {
410324,
},
["Murlocbaby tragen"] = {
410325,
410378,
410384,
410744,
410796,
},
["[DNT] Personal Aura B"] = {
410326,
},
["Zeitlinienbeschleunigung"] = {
410327,
410332,
410394,
414496,
414600,
},
["Murlocbaby werfen"] = {
410328,
410381,
410387,
410746,
410794,
410797,
410799,
},
["Tiefensabber"] = {
410333,
},
["Muckis"] = {
410345,
},
["Zeitlinienzurückweisung"] = {
410349,
410356,
410359,
413976,
},
["Brennender Knüppel"] = {
410351,
410353,
410365,
410369,
410371,
},
["Zeit dehnen"] = {
410352,
410355,
413924,
414356,
},
["Wilde Einstimmung"] = {
410354,
410406,
},
["[DNT] Personal Trainer Visual"] = {
410363,
},
["[DNT] Unearth Tablet"] = {
410366,
410367,
410368,
},
["Summon Shards [DNT]"] = {
410372,
},
["Zeitliniensegen"] = {
410407,
410411,
410413,
410415,
410416,
},
["Start Dig: Puzzle 24 [DNT]"] = {
410408,
410410,
},
["Scale Block Self Ping [DNT]"] = {
410419,
},
["Remove 1 Stack: Progress + Reaction (Ping Clones+Summon) [DNT]"] = {
410420,
},
["Start Dig: Puzzle 25 [DNT]"] = {
410421,
410423,
},
["Start Dig: Puzzle 26 [DNT]"] = {
410424,
410426,
},
["Start Dig: Puzzle 27 [DNT]"] = {
410427,
410429,
},
["Start Dig: Puzzle 28 [DNT]"] = {
410430,
410432,
},
["Start Dig: Puzzle 01 [DNT]"] = {
410433,
410435,
},
["Start Dig: Puzzle 02 [DNT]"] = {
410436,
410438,
},
["Start Dig: Puzzle 03 [DNT]"] = {
410439,
410444,
},
["Start Dig: Puzzle 04 [DNT]"] = {
410440,
410442,
},
["Start Dig: Puzzle 05 [DNT]"] = {
410445,
410447,
},
["Start Dig: Puzzle 06 [DNT]"] = {
410448,
410450,
},
["Start Dig: Puzzle 08 [DNT]"] = {
410451,
410453,
},
["Start Dig: Puzzle 09 [DNT]"] = {
410454,
410456,
},
["Start Dig: Puzzle 10 [DNT]"] = {
410457,
410459,
},
["Start Dig: Puzzle 11 [DNT]"] = {
410460,
410462,
},
["Start Dig: Puzzle 12 [DNT]"] = {
410463,
410465,
},
["Start Dig: Puzzle 13 [DNT]"] = {
410466,
410468,
},
["Start Dig: Puzzle 14 [DNT]"] = {
410469,
410471,
},
["Start Dig: Puzzle 15 [DNT]"] = {
410472,
410474,
},
["Start Dig: Puzzle 16 [DNT]"] = {
410475,
410477,
},
["Start Dig: Puzzle 17 [DNT]"] = {
410478,
410480,
},
["Start Dig: Puzzle 18 [DNT]"] = {
410481,
410483,
},
["Start Dig: Puzzle 19 [DNT]"] = {
410484,
410486,
},
["Start Dig: Puzzle 20 [DNT]"] = {
410487,
410489,
},
["Start Dig: Puzzle 21 [DNT]"] = {
410490,
410492,
},
["Start Dig: Puzzle 22 [DNT]"] = {
410493,
410495,
},
["Ruhebereich"] = {
410499,
},
["Despawn All Personal Phases [DNT]"] = {
410505,
},
["Katastrophales Schmettern"] = {
410506,
410516,
410535,
410540,
},
["Explosive Hitze"] = {
410509,
451812,
},
["In Personal Phase (Waiting for Clean Up) [DNT]"] = {
410512,
},
["[DNT] Time Traps Stalker - Manage Despawn Aura"] = {
410514,
},
["Feuerzauberstab"] = {
410519,
},
["Start Dig: Puzzle 07 [DNT]"] = {
410523,
410525,
410974,
410976,
},
["Mumm"] = {
410530,
410531,
410532,
410964,
466377,
466385,
},
["Fauliger Fungusdunst"] = {
410533,
},
["Fallende Glut"] = {
410537,
410538,
410539,
421328,
421329,
421332,
421333,
421334,
427252,
},
["Kazzara-Intro"] = {
410541,
},
["[DNT] P2 Energize"] = {
410545,
410619,
410628,
410656,
},
["[DNT] Follow - Summon - Puzzle 1"] = {
410548,
},
["[DNT] Myrrit Guardian - Puzzle 1"] = {
410549,
},
["[DNT] Follow - Summon - Puzzle 2"] = {
410550,
},
["[DNT] Follow - Summon - Puzzle 3"] = {
410551,
},
["[DNT] Myrrit Guardian - Puzzle 4"] = {
410552,
},
["[DNT] Follow - Summon - Puzzle 4"] = {
410553,
},
["[DNT] Myrrit Guardian - Puzzle 27"] = {
410554,
},
["[DNT] Myrrit Guardian - Puzzle 3"] = {
410556,
},
["[DNT] Follow - Summon - Puzzle 5"] = {
410557,
},
["[DNT] Myrrit Guardian - Puzzle 5"] = {
410558,
},
["[DNT] Follow - Summon - Puzzle 6"] = {
410560,
},
["[DNT] Myrrit Guardian - Puzzle 6"] = {
410561,
},
["[DNT] Follow - Summon - Puzzle 7"] = {
410562,
},
["[DNT] Myrrit Guardian - Puzzle 7"] = {
410563,
},
["[DNT] Follow - Summon - Puzzle 8"] = {
410564,
},
["[DNT] Follow - Summon - Puzzle 9"] = {
410565,
},
["[DNT] Follow - Summon - Puzzle 10"] = {
410566,
},
["[DNT] Follow - Summon - Puzzle 11"] = {
410567,
},
["[DNT] Follow - Summon - Puzzle 12"] = {
410568,
},
["[DNT] Follow - Summon - Puzzle 13"] = {
410569,
},
["[DNT] Follow - Summon - Puzzle 14"] = {
410570,
},
["[DNT] Follow - Summon - Puzzle 15"] = {
410571,
},
["[DNT] Follow - Summon - Puzzle 16"] = {
410572,
},
["[DNT] Follow - Summon - Puzzle 17"] = {
410573,
},
["[DNT] Follow - Summon - Puzzle 18"] = {
410574,
},
["[DNT] Follow - Summon - Puzzle 19"] = {
410575,
},
["[DNT] Follow - Summon - Puzzle 20"] = {
410576,
},
["[DNT] Follow - Summon - Puzzle 21"] = {
410577,
},
["[DNT] Follow - Summon - Puzzle 22"] = {
410578,
},
["[DNT] Follow - Summon - Puzzle 23"] = {
410579,
},
["[DNT] Follow - Summon - Puzzle 24"] = {
410580,
},
["[DNT] Follow - Summon - Puzzle 25"] = {
410581,
},
["[DNT] Follow - Summon - Puzzle 26"] = {
410582,
},
["[DNT] Follow - Summon - Puzzle 27"] = {
410583,
},
["[DNT] Follow - Summon - Puzzle 28"] = {
410584,
},
["[DNT] Myrrit Guardian - Puzzle 8"] = {
410585,
},
["[DNT] Myrrit Guardian - Puzzle 9"] = {
410586,
},
["[DNT] Myrrit Guardian - Puzzle 10"] = {
410587,
},
["[DNT] Myrrit Guardian - Puzzle 11"] = {
410588,
},
["[DNT] Myrrit Guardian - Puzzle 12"] = {
410589,
},
["[DNT] Myrrit Guardian - Puzzle 13"] = {
410590,
},
["[DNT] Myrrit Guardian - Puzzle 14"] = {
410591,
},
["[DNT] Myrrit Guardian - Puzzle 15"] = {
410592,
},
["[DNT] Myrrit Guardian - Puzzle 16"] = {
410593,
},
["[DNT] Myrrit Guardian - Puzzle 17"] = {
410594,
},
["[DNT] Myrrit Guardian - Puzzle 18"] = {
410595,
},
["[DNT] Myrrit Guardian - Puzzle 19"] = {
410596,
},
["[DNT] Myrrit Guardian - Puzzle 20"] = {
410597,
},
["[DNT] Myrrit Guardian - Puzzle 21"] = {
410599,
},
["[DNT] Myrrit Guardian - Puzzle 23"] = {
410600,
},
["[DNT] Myrrit Guardian - Puzzle 22"] = {
410601,
},
["[DNT] Myrrit Guardian - Puzzle 24"] = {
410602,
},
["[DNT] Myrrit Guardian - Puzzle 25"] = {
410603,
},
["[DNT] Myrrit Guardian - Puzzle 26"] = {
410604,
},
["[DNT] Myrrit Guardian - Puzzle 2"] = {
410605,
},
["[DNT] Myrrit Guardian - Puzzle 28"] = {
410606,
},
["Essenzgefäß"] = {
410607,
410649,
410660,
410661,
413973,
414513,
414514,
414515,
414895,
414896,
415421,
415422,
},
["Geschmolzenes Lavabündel"] = {
410610,
},
["Existenz beenden"] = {
410611,
410625,
},
["Markierung für Basendämpfe"] = {
410612,
},
["Markierung für Säuredämpfe"] = {
410613,
},
["[DNT]Soul Rip"] = {
410614,
410617,
410618,
410621,
},
["Send Myrrit prompt [DNT]"] = {
410620,
},
["Essenz von Galakrond"] = {
410622,
410624,
},
["[DNT] P2 Energy Color"] = {
410623,
},
["'Vorwärtsschub' auf Aktionsleiste legen"] = {
410627,
},
["'Aufstieg gen Himmel' auf Aktionsleiste legen"] = {
410630,
},
["'Wirbelnder Ansturm' auf Aktionsleiste legen"] = {
410632,
},
["'Bronzenes Zeitschloss' auf Aktionsleiste legen"] = {
410633,
},
["'Flugstopp' auf Aktionsleiste legen"] = {
410634,
},
["Zeitfraktur"] = {
410635,
},
["Drachenreitzauber auf Aktionsleiste legen"] = {
410637,
},
["Strahlende Vorsehung"] = {
410638,
},
["Send prompt success [DNT]"] = {
410645,
},
["Send wrong prompt [DNT]"] = {
410646,
},
["So viel Glitzer!"] = {
410652,
},
["Azurblaue Klauen"] = {
410655,
},
["[DNT] P1 Energy Controller"] = {
410663,
},
["[DNT] P3 Energy Controller"] = {
410666,
},
["Ihr habt Post!"] = {
410669,
},
["Maintain Aura: Newsy [DNT]"] = {
410670,
},
["[DNT] P1 Energy Color"] = {
410672,
},
["Sturmweber"] = {
410673,
},
["Gefäßstörung"] = {
410682,
},
["Symbiotische Blüte"] = {
410685,
410686,
439530,
},
["Leben verlängern"] = {
410687,
},
["Zerschmetterte Leitung"] = {
410690,
410883,
410889,
},
["Brennende Erwartung"] = {
410692,
410693,
},
["Warrior Arms 10.1 Class Set 4pc"] = {
410694,
},
["Umbral Detonation Lockout [DNT]"] = {
410695,
},
["Blistering Twilight Lockout [DNT]"] = {
410696,
},
["Zeitstromanomalie beschwören"] = {
410702,
},
["Generic - Cancel Private Conversations"] = {
410707,
},
["Geschmolzene Fusion"] = {
410713,
410734,
},
["Light Powered Right [DNT]"] = {
410716,
},
["Black Dragon Ready Spell Cosmetic"] = {
410723,
},
["Markierung des zu Eskortierenden"] = {
410727,
},
["Betakanalisierung"] = {
410733,
410824,
},
["Murloc angreifen"] = {
410735,
},
["Light Powered Left [DNT]"] = {
410736,
},
["Markierungen zurücksetzen"] = {
410739,
},
["Erneuertes Küken"] = {
410742,
},
["Summon Dark 01 [DNT]"] = {
410745,
},
["[DNT] Parachute"] = {
410763,
},
["Summon Dark 02 [DNT]"] = {
410765,
},
["Summon Dark elementals [DNT]"] = {
410766,
},
["Summon Light [DNT]"] = {
410768,
},
["Alle zurücksetzen"] = {
410772,
},
["Zensphären"] = {
410777,
1243554,
},
["Powered [DNT]"] = {
410778,
410779,
},
["[DNT] Wagon Area Trigger"] = {
410780,
},
["Zeit einfrieren"] = {
410783,
},
["Murlocbaby tragen erzwingen"] = {
410785,
410798,
},
["[DNT] Ignore Terrain Phase"] = {
410786,
},
["Geomantie"] = {
410787,
},
["Süßlicher Geruch"] = {
410788,
},
["Beben der Erde"] = {
410792,
411152,
},
["Murloczielmarkierung"] = {
410795,
},
["Chaotischer Gestank"] = {
410800,
},
["Tore der Garnison"] = {
410801,
},
["[DNT] Garrison Defender Aura"] = {
410802,
},
["Egg Visual"] = {
410810,
},
["Riesenei schleifen"] = {
410811,
410818,
},
["Omegakanalisierung"] = {
410825,
},
["Progress Tracker [DNT]"] = {
410828,
},
["Beta Progress [DNT]"] = {
410830,
},
["Cancel Beta Progress [DNT]"] = {
410831,
},
["[DNT] Root and convo"] = {
410832,
},
["Omega Progress [DNT]"] = {
410834,
},
["Cancel Omega Progress [DNT]"] = {
410835,
},
["Pylon Progress [DNT]"] = {
410839,
},
["[DNT] Barrier Disabled"] = {
410844,
},
["[DNT] Credit: Onyx Laboratory Upper Platform Reached"] = {
410845,
},
["[DNT] Lock"] = {
410847,
410850,
},
["[DNT] Spell Visual"] = {
410849,
427322,
427338,
427491,
427577,
427647,
447426,
1216458,
},
["Guardian Protection [DNT]"] = {
410851,
},
["Eibewegung"] = {
410852,
},
["[DNT] Ollie cast visual"] = {
410866,
},
["Dunkelflammenschleier"] = {
410871,
},
["Cosmetic - Sleep Zzz - Canceled Upon Combat [DNT]"] = {
410874,
420385,
},
["Versetzender Stoß"] = {
410875,
410890,
},
["Ebyssian Transform: Dragon -> Visage - NO ROAR VERSION [DNT]"] = {
410877,
},
["Fragmentierter Verstand"] = {
410878,
},
["Verbleibende Kälte"] = {
410879,
},
["[DNT] ping ollie"] = {
410880,
},
["[DNT] Left Aura"] = {
410882,
},
["[DNT] Cancel Left"] = {
410884,
},
["[DNT] Right Aura"] = {
410885,
},
["[DNT] Cancel Right"] = {
410886,
},
["Event End [DNT]"] = {
410887,
},
["[DNT] Push Slime loot"] = {
410888,
446277,
},
["[DNT] Garrison Entrance"] = {
410892,
},
["Frost Breath [DNT]"] = {
410896,
},
["[DNT] Snail Slime Visual"] = {
410897,
},
["[DNT] Speed Increase"] = {
410898,
410899,
},
["Send Correct prompt D [DNT]"] = {
410902,
},
["Ewigenkugel"] = {
410904,
410905,
410906,
410907,
417403,
},
["Ewigennova"] = {
410908,
},
["Zeitversetzter Soldat"] = {
410911,
},
["[DNT] Geyser"] = {
410916,
410938,
},
["Fischhaufen"] = {
410919,
430335,
},
["Igitt, dieser Gestank"] = {
410930,
410932,
},
["Leuchtende klickende Schere"] = {
410931,
},
["Ätherisches Blinzeln"] = {
410939,
410941,
},
["Madame Schattens Seelenstein"] = {
410940,
411286,
412234,
413964,
413965,
},
["Weisheit von Senegos anrufen"] = {
410944,
},
["[DNT]Golem Dragonfire Power"] = {
410945,
},
["[DNT]Golem Power Bar Color"] = {
410946,
},
["Madame Schattens Grimoire"] = {
410952,
},
["Vulkanisches Herz"] = {
410953,
410968,
413294,
},
["[DNT] Dirt Mound"] = {
410954,
},
["Newsy Balloon [DNT]"] = {
410956,
},
["Madam Shadow's Grimoire Cancel [DNT]"] = {
410957,
},
["[DNT] Grimoire Kill Credit"] = {
410959,
},
["Eulkintotem testen"] = {
410961,
},
["10.1.5 Warlock Expansion - Madam Shadow Teleport [DNT]"] = {
410963,
},
["Vulkanischer Herzschlag"] = {
410966,
},
["Irritated Visual"] = {
410967,
},
["[DNT] Enable Living Bomb"] = {
410969,
},
["[DNT] Return Smelly"] = {
410983,
},
["[DNT] Wrathion Bones Flying - Cosmetic"] = {
410985,
},
["[DNT] Q08 - Despawn Clone"] = {
410987,
},
["Aberrus Eingang RP Gespräch Szene 4"] = {
410990,
},
["Wolkenprinz VFX"] = {
410991,
},
["Windauflösung VFX"] = {
410992,
},
["Turbulente Böe VFX"] = {
410993,
},
["Windwirbel"] = {
410998,
},
["Druckvoller Schlag"] = {
410999,
},
["Wolkenwall"] = {
411000,
},
["Turbulenz"] = {
411002,
411003,
1216044,
},
["Bombenzyklon"] = {
411004,
411005,
},
["Schlüsselsteinaffix hinzufügen: Umschlingend"] = {
411013,
},
["Schlüsselsteinaffix hinzufügen: Unkörperlich"] = {
411015,
},
["Himmelssturzstern"] = {
411016,
},
["Kazzara-Intro - Magma"] = {
411020,
},
["Zeitversetzung"] = {
411023,
416205,
418085,
418086,
418091,
419648,
},
["[DNT] Tür"] = {
411026,
411027,
411033,
411042,
411086,
411147,
},
["[DNT] - VFX"] = {
411029,
},
["[DNT] Lösung überprüfen"] = {
411031,
},
["[DNT] Check GUIDS"] = {
411035,
},
["Sphäre der Hoffnung"] = {
411036,
},
["[DNT] Eject Self"] = {
411037,
},
["Sphäre der Verzweiflung"] = {
411038,
},
["Durchdringungslager: Gefrierbrand"] = {
411039,
},
["[DNT] Sprachimmunität"] = {
411040,
},
["Gewichtiges Gold"] = {
411045,
},
["Portal nach Uldum"] = {
411046,
},
["Portal zum Ödland"] = {
411048,
},
["Portal zum Tiragardesund"] = {
411052,
462565,
},
["Luftschleusentest - Abbrechen/Entladen"] = {
411053,
},
["Luftschleusentest - Nachladen"] = {
411054,
},
["Luftschleusentest - Transferieren"] = {
411056,
},
["[DNT] Süßlicher Geruch"] = {
411058,
},
["Portal nach Nazmir"] = {
411059,
},
["Neues Tonikum Niffen-Schnüffel-Ex"] = {
411060,
},
["Viz Aura [DNT]"] = {
411061,
411175,
411202,
411206,
411208,
},
["[DNT] Chaotischer Gestank"] = {
411062,
},
["[DNT] Beschwören"] = {
411063,
},
["[DNT] Vergrabene Reichtümer beschwören"] = {
411064,
},
["[DNT] Überwältigender Gestank"] = {
411066,
},
["[DNT] Bell Toll - Ping"] = {
411072,
},
["Auren abbrechen [DNT]"] = {
411074,
411358,
411699,
},
["Teleport: Azeleid"] = {
411080,
},
["Malygos' Präsenz"] = {
411081,
411089,
},
["Einführungsaura von Phase 2"] = {
411082,
},
["[DNT] Bell Toll - Aura"] = {
411084,
412565,
},
["[DNT] Bell Toll - Audio"] = {
411085,
412567,
},
["Richtig schweres Artefakt"] = {
411087,
411088,
},
["DNT - Valdrakken Accord - Rank 26 - Winding Slitherdrake Armor Fixup"] = {
411090,
},
["Murlocbaby, Hüterheilung"] = {
411095,
},
["Artefakt fallenlassen"] = {
411096,
},
["Priesterklassenset 10.1, Heilig, 2 Teile"] = {
411097,
},
["Sturmgeiststöße"] = {
411098,
1250725,
},
["[DNT] Warnings"] = {
411099,
416228,
417363,
418428,
},
["Artefaktsplitter"] = {
411101,
},
["Complete Ch 5 and Delay for Ch 6 (DNT)"] = {
411104,
},
["[DNT]Aurantia Ping 1"] = {
411105,
},
["[DNT]Aurantia Ping 2"] = {
411106,
},
["[DNT]Aurantia Ping 3"] = {
411107,
},
["Muttersprache"] = {
411108,
},
["[DNT] Schwebender Prototyp"] = {
411109,
},
["Posti"] = {
411110,
},
["Stinkende Ausdünstung"] = {
411111,
},
["Duftbombe"] = {
411112,
411114,
},
["Trainieren"] = {
411113,
},
["Phase: Schutz bei Feuer [DNT]"] = {
411121,
},
["Phase: KEIN Schutz bei Feuer [DNT]"] = {
411123,
},
["Durchdringungslager abgeschlossen"] = {
411135,
},
["Gerät untersuchen"] = {
411137,
},
["Ensemble: Azurblauer Erneuerungsaufputz"] = {
411139,
},
["[DNT] Summon Sovenir Bag (MDE)"] = {
411142,
},
["Explosives Magma"] = {
411149,
411182,
411848,
},
["Privates Gespräch [DNT]"] = {
411154,
},
["Neltharions Präsenz"] = {
411155,
411156,
},
["Sandspucken"] = {
411158,
},
["Naturspucken"] = {
411160,
},
["Golderuption"] = {
411161,
},
["Erdspucken"] = {
411162,
},
["[DNT] Truhe beschwören"] = {
411166,
411704,
411728,
},
["Blitzgeätzter Schlüssel"] = {
411170,
411171,
411181,
411200,
411204,
411228,
411229,
411232,
411233,
411234,
411235,
411259,
411261,
411262,
411264,
411265,
411277,
411278,
411382,
411384,
411390,
411391,
411392,
},
["[DNT] Elementarbindung"] = {
411172,
411494,
},
["[DNT] Skelethyr beschwören"] = {
411180,
},
["Schlamm beschwören"] = {
411183,
},
["Teilablage"] = {
411185,
411190,
411192,
411193,
},
["Cancel Viz Aura [DNT]"] = {
411197,
411207,
411209,
},
["Raidon streicheln"] = {
411198,
},
["[DNT] Ethereal"] = {
411201,
462758,
},
["Schnüffelsalze"] = {
411211,
},
["Geschmolzene Glut"] = {
411219,
411221,
411223,
411303,
411305,
459725,
},
["Ignaras Flamme"] = {
411230,
},
["Unterkühlt!"] = {
411243,
},
["[DNT]Snail Go Home Aura"] = {
411244,
},
["Summon Elementals[DNT]"] = {
411245,
},
["Maintain  Elementals[DNT]"] = {
411246,
},
["Q06 - Zauber annehmen"] = {
411247,
411248,
},
["Heimteam"] = {
411250,
},
["Auswärtsteam"] = {
411252,
},
["[DNT] Q06a - Despawn Clone"] = {
411255,
},
["Winde des Refugiums"] = {
411256,
},
["[DNT]Geruchssichtaura abbrechen"] = {
411257,
},
["[DNT] Greift mich an"] = {
411258,
},
["Djaradingeist beschwören"] = {
411260,
},
["[DNT] Flaggenaura entfernen"] = {
411268,
},
["[DNT] Neltharion Holo Recording"] = {
411271,
},
["[DNT] Warning"] = {
411273,
1247808,
},
["Ebyssians Verwandlung: Antlitz zu Drache [DNT]"] = {
411274,
},
["Ebyssians Verwandlung"] = {
411275,
},
["[DNT]Cancel Aurantia Guardian Delay"] = {
411276,
},
["Kleintierlasso"] = {
411283,
411285,
411296,
411301,
411960,
},
["[DNT] Angreifbares Ziel"] = {
411287,
},
["Launisches Lüftchen"] = {
411292,
},
["Titanische Wissensmatrix beschwören"] = {
411293,
},
["[DNT] Launisches Lüftchen"] = {
411294,
},
["Fischblitzsalve"] = {
411300,
},
["Kosmische Salve"] = {
411302,
},
["Laute und wütende Fledermaus"] = {
411304,
},
["Steinernes Auswürgen"] = {
411306,
411310,
411313,
411321,
411324,
411328,
},
["[DNT] Random Events"] = {
411350,
416234,
417367,
418500,
421183,
},
["Freigelegter Bolzen"] = {
411351,
},
["Tyrs Kraft"] = {
411353,
411371,
},
["Niffentunnelbau"] = {
411356,
412369,
},
["Klammerpilz"] = {
411357,
411403,
},
["Neustart"] = {
411360,
},
["[DNT] Klammerpilz"] = {
411361,
411362,
411363,
},
["[DNT] Summon Bolt 001"] = {
411365,
},
["Alle privaten Gespräche abbrechen [DNT]"] = {
411366,
},
["Scharfe Lavaschnecke"] = {
411367,
413311,
},
["Magmorax füttern"] = {
411368,
},
["Djaradingeisterduo beschwören - A"] = {
411373,
},
["Mönchsklassenset 10.1, Windläufer, 4 Teile"] = {
411375,
},
["Schattenflammenverwundbarkeit"] = {
411376,
},
["[DNT] Vision der Vergangenheit"] = {
411387,
},
["Abbild von Neltharion"] = {
411388,
411389,
},
["Umschlingender Tang"] = {
411394,
411396,
},
["Blubberndes Magma"] = {
411395,
417924,
417925,
417929,
},
["Teufelskristallermächtigt"] = {
411398,
411456,
},
["Brackiger Stoß"] = {
411399,
},
["Spektraler Schlag"] = {
411404,
},
["Geisterwut"] = {
411405,
},
["Blubbernder Beschuss"] = {
411407,
411596,
411597,
411604,
411610,
},
["Fokussierter Alptraum"] = {
411408,
},
["Teufelskristall fallen lassen"] = {
411410,
411420,
},
["[DNT] Shady Individual Kill Credit"] = {
411411,
},
["Herrn Sonnenblumes Tee"] = {
411412,
456854,
},
["Unauffälliger Kristall"] = {
411413,
411414,
412593,
412597,
},
["[DNT] Shadow Cosmetic"] = {
411415,
},
["Mr. Sunflower Reaction conversation [DNT]"] = {
411418,
},
["[DNT] Bolt Ride Peeved Vehicle"] = {
411419,
},
["Behältnis"] = {
411422,
},
["Enter Delves (DNT)"] = {
411423,
},
["Djaradingeisterduo beschwören - B"] = {
411425,
},
["Geisterurne der Djaradin"] = {
411427,
},
["Scan befehligen"] = {
411428,
},
["Zeitgewebe"] = {
411429,
411433,
411434,
},
["Schneckenglibber"] = {
411431,
},
["Ziel scannen [DNT]"] = {
411435,
},
["Brutale Fleischwunden"] = {
411437,
},
["[DNT] Slam Screenshake"] = {
411440,
},
["[DNT] Summon Bolt 002"] = {
411441,
},
["[DNT] Summon Bolt 003"] = {
411442,
},
["[DNT] Summon Bolt 004"] = {
411443,
},
["[DNT] Summon Bolt 005"] = {
411444,
},
["[DNT] Summon Bolt 006"] = {
411446,
},
["Ritual of Summoning - Summon Portal [DNT]"] = {
411447,
415241,
},
["Ysergel"] = {
411448,
},
["Hitzestoß"] = {
411449,
},
["[DNT] Peeved Despawn Bolts Ping"] = {
411450,
},
["Kosmetisch - Notizen machen, Drogbar"] = {
411451,
},
["Schneckengeschwindigkeit"] = {
411454,
411564,
},
["[DNT] Exposed Bolt Despawn"] = {
411455,
},
["Schleimige Schritte"] = {
411459,
},
["Schleim aus Azmerloth"] = {
411460,
},
["[DNT] Test Spell: Missile"] = {
411462,
},
["Angriffe von Fyrakk: Rauch vorladen"] = {
411463,
},
["Schneckenkrankheit"] = {
411466,
},
["[DNT] Peeved Reboot Heal"] = {
411468,
},
["Elemente entschärfen"] = {
411472,
},
["Kiesel wegwerfen"] = {
411474,
},
["Scannen des Ziels abbrechen [DNT]"] = {
411475,
},
["Kieselstaub"] = {
411484,
},
["Freigelegten Bolzen ziehen"] = {
411495,
},
["Kopter vorbereiten"] = {
411497,
467448,
1298055,
1320593,
},
["[DNT] Pull Exposed Bolt Beam"] = {
411498,
},
["Feuerflieger"] = {
411502,
},
["[DNT]Goldzaubereffekt"] = {
411506,
},
["[DNT] Auslöser zum Beschwören des stinkenden Dings"] = {
411522,
},
["[DNT] Q07a - RP Finished Aura"] = {
411524,
},
["[DNT] Exit"] = {
411525,
448798,
},
["Tonaura"] = {
411529,
1246509,
},
["Verjüngender Kreis"] = {
411541,
411544,
414599,
},
["[DNT] Q07xa - On Accept"] = {
411543,
},
["Zeitteleport nach Lordaeron"] = {
411545,
},
["[DNT] Druckplatte ein"] = {
411546,
},
["[DNT] Druckplatte aus"] = {
411548,
},
["Channel Interrupt Proxy [DNT]"] = {
411549,
},
["Bolzen"] = {
411550,
},
["Erfolgreiche Expedition"] = {
411552,
},
["Myrrit die Karte geben"] = {
411553,
414403,
},
["[DNT] Drogbarhanteln"] = {
411554,
},
["Zeitteleport zur Grenze des Äons"] = {
411555,
},
["[DNT] Exposed Bolt 001 Removed Ping"] = {
411557,
},
["[DNT] Exposed Bolt 002 Removed Ping"] = {
411558,
},
["[DNT] Exposed Bolt 003 Removed Ping"] = {
411559,
},
["[DNT] Exposed Bolt 004 Removed Ping"] = {
411560,
},
["[DNT] Exposed Bolt 005 Removed Ping"] = {
411561,
},
["[DNT] Exposed Bolt 006 Removed Ping"] = {
411562,
},
["[DNT] Schatztruhe öffnen"] = {
411563,
},
["Teufelskristallskorpion"] = {
411565,
},
["Eye of Kilrogg Cancel [DNT]"] = {
411567,
},
["Teufelskristallwurf"] = {
411570,
411571,
},
["Flaggenhöhlengutschein erworben"] = {
411572,
},
["Magmosnax"] = {
411573,
},
["Altar of Storms Teleport [DNT]"] = {
411574,
},
["Schattengefrieren"] = {
411579,
},
["Verschneckt"] = {
411581,
},
["Dynamitsturm"] = {
411585,
411586,
411587,
},
["Maulwurfdekka 3000"] = {
411588,
411589,
},
["Kürzlich gescannt"] = {
411592,
},
["Licht beschwören [DNT]"] = {
411595,
},
["[DNT] Stinkende Wolke"] = {
411598,
},
["[DNT] Kagni Visuals"] = {
411599,
},
["Schrecklicher Gestank"] = {
411600,
},
["Symbol der Freundschaft"] = {
411602,
},
["Beta Despawn [DNT]"] = {
411611,
},
["[DNT] Anvil Visual"] = {
411612,
},
["Elementareinschlag"] = {
411618,
},
["[DNT] Credit: Eingang zum Endbossraum erreicht"] = {
411620,
},
["[DNT] Q08 - Wagon Entrance Scene"] = {
411621,
},
["[DNT] Q08 - Wagon Entrance Scene - Abandon"] = {
411627,
},
["Brennende Ketten"] = {
411633,
},
["Vulkanischer Bildhauer"] = {
411634,
},
["Eierbalgerei"] = {
411638,
},
["Feuchter Hinterkopfschlag"] = {
411644,
},
["Frostkugel [DNT]"] = {
411645,
},
["Feuerkugel [DNT]"] = {
411646,
},
["Feuerabstimmung"] = {
411650,
},
["[DNT] Candle Visual"] = {
411651,
},
["Alptraumbanner"] = {
411653,
},
["Seated (Ground) Talk>Talk [DNT]"] = {
411654,
},
["Conversation Aura: Seated Talk - Niffen [DNT]"] = {
411655,
},
["Entwürfe bergen"] = {
411656,
411662,
411663,
411665,
},
["Gewichtige Argumente"] = {
411658,
411667,
},
["Baa'lial"] = {
411660,
411791,
},
["Tyrannisierende Arroganz"] = {
411661,
},
["Flame intro bolt [DNT]"] = {
411664,
},
["[DNT] Scrolls Visual"] = {
411668,
},
["[DNT] Experiment Visual"] = {
411683,
},
["Federkiel beschwören"] = {
411685,
},
["Frost abbrechen [DNT]"] = {
411686,
},
["Feuer abbrechen [DNT]"] = {
411687,
},
["[DNT] Shortcut Switch FX"] = {
411689,
},
["[DNT] Djrumming"] = {
411690,
},
["Aufgabenfortschritt"] = {
411691,
},
["[DNT] Kristallwurm beschwören"] = {
411694,
},
["Löschender Frost"] = {
411696,
411702,
411768,
},
["Auftauende Flamme"] = {
411698,
411705,
},
["Sabbernder Biss"] = {
411700,
},
["Salverun formen"] = {
411706,
412013,
},
["Umbralbeschwörungsformel"] = {
411708,
},
["Urzeitliche Sinne"] = {
411710,
},
["[DNT] RP Conduit Visual Aura"] = {
411723,
},
["Obsidianbeschichtung"] = {
411725,
},
["[DNT] Summon Hearthstone Card"] = {
411726,
},
["Ensemble: Kapuze und Umhang der Feindschaft"] = {
411727,
},
["Fragmente kombinieren"] = {
411729,
411838,
},
["[DNT] Falle beschwören"] = {
411731,
},
["Djaruun beschwören"] = {
411740,
},
["[DNT] Entwaffnen"] = {
411741,
},
["Specimen Vial Stalker RP Transform [DNT]"] = {
411746,
},
["Elementiumsplitter"] = {
411747,
411748,
411749,
411750,
},
["[DNT] Trash Worldstate Check"] = {
411751,
},
["Flame Intro Explosion [DNT]"] = {
411752,
},
["Priester der Lüfte VFX"] = {
411753,
},
["Aufgeputscht"] = {
411754,
},
["[DNT]Kill Trash"] = {
411757,
411758,
},
["Flame Intro Bolt Aura [DNT]"] = {
411759,
414810,
},
["Shadow intro bolt [DNT]"] = {
411760,
},
["Shadow Intro Bolt Aura [DNT]"] = {
411761,
414811,
},
["Shadow Intro Explosion [DNT]"] = {
411762,
},
["Ewige Explosion"] = {
411763,
},
["Muuurrrrrrrrrrrrrrrrgle"] = {
411765,
},
["Visual: Wrathion Reading [DNT]"] = {
411766,
},
["[DNT] Wrathion Tome - Gives To Player"] = {
411771,
},
["[DNT] Wrathion Tome - Player Has"] = {
411772,
},
["Lavaball verlassen"] = {
411776,
},
["[DNT] Q02 - Despawn Clone"] = {
411779,
},
["Cancel Fire Charge [DNT]"] = {
411781,
},
["Cancel Frost Charge [DNT]"] = {
411782,
},
["Seelenstein im Kopf"] = {
411783,
},
["Geentert!"] = {
411786,
411790,
},
["Testbeschwörung"] = {
411788,
},
["[DNT] Cancel Invis"] = {
411789,
},
["Pylonenbestrafung"] = {
411792,
},
["Flammender Ring der Protzigkeit"] = {
411794,
411826,
411827,
411831,
411833,
411846,
},
["[DNT] Pylon Knockback"] = {
411796,
},
["[DNT] Honeypelt Throws Bait"] = {
411797,
},
["Kriechender Schlamm"] = {
411798,
411799,
},
["Partikel von Nasz'uro"] = {
411800,
412624,
412637,
},
["Voraxians umhüllende Schuppen"] = {
411801,
},
["Spielercharakterprüfung"] = {
411806,
1310091,
1310093,
},
["Fyrakks Raserei"] = {
411807,
411810,
411812,
},
["[DNT] Neltharion Hologram Replay"] = {
411815,
},
["[DNT] Q07a - Sabellian Ping"] = {
411816,
},
["10.1 Fyrakk Assaults - Fyrakk is Approaching - Player Visual (ZTO)"] = {
411818,
},
["Transition to Mutated Drakonid Zskarn VO"] = {
411819,
},
["Transition to Dracthyr Zskarn VO"] = {
411820,
},
["[DNT] Q07xa - Clear Aura"] = {
411822,
},
["[DNT] Interact: Instigator Aura"] = {
411823,
},
["Ladungen neutralisieren"] = {
411828,
411829,
},
["Höhlenkiesel"] = {
411834,
411835,
411836,
411840,
411870,
},
["Feuriger Ruin"] = {
411837,
411839,
411842,
},
["Magmawurm rufen"] = {
411847,
},
["[DNT] Swimming in Lava"] = {
411857,
},
["Zu Sarkareth teleportieren"] = {
411861,
},
["Saure Galle"] = {
411862,
},
["HI"] = {
411863,
},
["See 1 [DNT]"] = {
411864,
},
["See 2 [DNT]"] = {
411865,
412319,
},
["See 3 [DNT]"] = {
411866,
},
["See 0 [DNT]"] = {
411867,
},
["Map Hint [DNT]"] = {
411868,
},
["[DNT] Aberrus - Rashok - Sound Boost - Test"] = {
411869,
},
["Schreckliche Landung"] = {
411872,
411873,
411874,
411877,
},
["Zähe Galle"] = {
411892,
411893,
},
["Überschattete Gürtelschnalle anbringen"] = {
411897,
411898,
411899,
},
["Düstere Flüssigkeit"] = {
411900,
},
["Schattenkanister"] = {
411901,
411902,
411903,
411904,
},
["Siedelohe"] = {
411905,
},
["Flammenkanister"] = {
411906,
411907,
411908,
411909,
},
["Schattenflamme verschlingen"] = {
411912,
},
["Schattenflammenausstoß"] = {
411913,
},
["Grand Vizier Ertan VFX"] = {
411915,
},
["Schreckensfeuerschwung"] = {
411916,
},
["Schreckensfeueremission"] = {
411917,
411918,
},
["Zerschmetterter Höllenstahl"] = {
411921,
413141,
},
["Bohrkiefer"] = {
411923,
411924,
},
["Kosmisches Anheben"] = {
411927,
411928,
412599,
412600,
},
["Wurzelbeeren-Wundertrank"] = {
411931,
},
["Feldverzweiflungsmagnet"] = {
411933,
},
["Magnetische Motilität"] = {
411934,
},
["Belebende Sande"] = {
411935,
411937,
},
["[DNT] Pylon Ping"] = {
411936,
},
["[DNT] Pylon Explosion"] = {
411939,
413792,
},
["[DNT] Robot Explosion"] = {
411941,
},
["<DNT> Main Console"] = {
411943,
},
["<DNT> Ore Processors"] = {
411945,
},
["Jahrtausendhilfe"] = {
411949,
411952,
412029,
},
["Portalgewebe"] = {
411954,
},
["[DNT]Shadowflame Aura Visual"] = {
411962,
},
["[DNT] Stink Cloud"] = {
411963,
424554,
},
["[DNT]Stun Self 5s"] = {
411967,
},
["Jahrtausendverteidigung"] = {
411969,
},
["Schuppen gesammelt"] = {
411984,
},
["[DNT] Field Despair Bot Knockback"] = {
411986,
},
["Zeitschmelze"] = {
411994,
412393,
},
["[DNT]Self Damage"] = {
412006,
},
["Cosmetic Visual [DNT]"] = {
412010,
412648,
421433,
},
["Tempobeschleunigter Nahkampf"] = {
412011,
412017,
},
["Temposchlitzen"] = {
412012,
412044,
},
["[DNT] Mass Disintegration"] = {
412014,
412069,
},
["Obsidianstandarte"] = {
412015,
},
["[DNT] Test Sound VO Mono with Stereo Sweetener"] = {
412026,
},
["Chronobrennen"] = {
412027,
},
["Light Trigger - Player"] = {
412037,
},
["Der Schatzgoblin erscheint!"] = {
412038,
},
["Lavaansturm"] = {
412046,
412047,
423406,
423410,
423411,
},
["Light Maintain Aura - Player"] = {
412048,
},
["Zeitreißen"] = {
412052,
412055,
412060,
412063,
412065,
412099,
412110,
412111,
412125,
412126,
},
["Ewige Verbindung"] = {
412061,
},
["Thermische Analyse"] = {
412062,
},
["[DNT]Deactivate Dragonfire Traps Aura"] = {
412070,
},
["Kontaminiert"] = {
412074,
412075,
},
["DNT Treasure Goblin Portal"] = {
412076,
},
["[DNT] Deep Breath"] = {
412082,
412085,
},
["[DNT] Evil Chromie Trash Gun Robot Spawn - Add Gun"] = {
412086,
},
["Grottendrache der Netherschwingen"] = {
412088,
},
["Läuterungssphäre"] = {
412089,
412090,
412093,
412095,
},
["Kreatur zerstampfen"] = {
412094,
},
["Soulstone Cancel [DNT]"] = {
412098,
413956,
},
["[DNT] Player Cast Robot Magnet Aura - Enter"] = {
412102,
},
["Seismografische Untersuchung"] = {
412104,
412105,
412119,
412124,
},
["Magnetischer Widerstand"] = {
412106,
},
["[DNT] Player Cast Robot Magnet Aura - Exit"] = {
412108,
},
["Herumbummeln"] = {
412112,
412654,
},
["Kugel des Nachsinnens"] = {
412128,
412129,
412130,
412131,
418418,
418435,
},
["Abschirmend"] = {
412132,
412133,
412134,
412146,
412147,
412148,
412149,
434394,
},
["Temporalstoß"] = {
412135,
412136,
412137,
412138,
},
["Cosmetic RP"] = {
412141,
412142,
412143,
412144,
412145,
412203,
412204,
412243,
412481,
412696,
412728,
412883,
},
["Schlüsselsteinaffix hinzufügen: Abschirmend"] = {
412150,
},
["Tiefgreifende Wurzeln"] = {
412151,
412155,
412157,
412162,
412163,
412173,
},
["Schattige Dunkelheit"] = {
412152,
412154,
},
["Unmarred Lasher Visual"] = {
412153,
},
["Dunkelheit aufheben"] = {
412158,
},
["Erleuchtete Abhärtung"] = {
412168,
},
["Unablässiges Knabbern"] = {
412172,
},
["Geschmolzene Abwehr"] = {
412176,
},
["Kieselwürgen"] = {
412177,
412186,
412187,
412213,
},
["Elektrogeladener Gigaschlag"] = {
412200,
412225,
},
["Verhüllender Sandsturm"] = {
412212,
412215,
412238,
412242,
412244,
412246,
412708,
412709,
414922,
},
["Felsen platzieren"] = {
412216,
},
["Emberthal Ch2 Singed  on accept Event"] = {
412217,
},
["Dunkler Vorteil"] = {
412222,
},
["Schleimiger Schleim"] = {
412226,
412227,
},
["Heilung des verletzten Hüters"] = {
412229,
},
["Raketenblitzsalve"] = {
412233,
412239,
},
["Kistenlauf"] = {
412241,
},
["Arkane Deplatzierung"] = {
412252,
412275,
412276,
},
["Elektrisierendes Zuschlagen"] = {
412262,
},
["Verweilendes Licht"] = {
412265,
},
["[DNT] No Laughing Matter Guardian - Thomas"] = {
412266,
412267,
},
["Arkaner Aufruhr"] = {
412284,
412289,
},
["Dunkelflammensturm"] = {
412288,
412310,
412620,
},
["[DNT] Alt Faction You"] = {
412291,
412292,
412295,
},
["[DNT] Alt Faction Tabard"] = {
412297,
},
["Kreaturenköder kürzlich hier platziert"] = {
412299,
},
["Unreinheitenläuterungsstrahl"] = {
412301,
},
["Dunkelflammenfederkiele"] = {
412312,
412313,
412332,
},
["Unreinheitenläuterer"] = {
412315,
},
["Tollpatsch"] = {
412323,
},
["[DNT]Zskarn Achievement Tracker"] = {
412327,
},
["Himmelskäpt'n Kragg"] = {
412329,
},
["Grünes Gift"] = {
412334,
},
["Persönlicher Lichtgegenstand (5 Aufladungen)"] = {
412347,
},
["Ermächtigtes Temporalgespinst"] = {
412350,
412359,
421447,
},
["[DNT] Death Transformation"] = {
412357,
},
["[DNT] Madam Shadow's Soulstone NPC Cast"] = {
412358,
},
["Verkalkender Ausbruch"] = {
412360,
412361,
},
["Attikas Licht"] = {
412363,
426361,
},
["Blendendes Tiefenlicht"] = {
412368,
},
["Staubumhüllung"] = {
412371,
},
["Erdfragment"] = {
412373,
412377,
412379,
},
["Schwindelerregende Sande"] = {
412378,
},
["[DNT]Curse Kill Credit"] = {
412380,
},
["Lichtwurf"] = {
412381,
412382,
},
["[DNT] Cancel Convo"] = {
412384,
412392,
412439,
},
["Flüchtiges Amalgam"] = {
412403,
413342,
},
["[DNT] Molten Vortex"] = {
412407,
},
["Draufhauen und weghauen"] = {
412408,
},
["Gastronomische Alchemie"] = {
412414,
412415,
},
["Kristalline Radula"] = {
412420,
412459,
},
["Zerplatzen"] = {
412430,
},
["Widerlicher Schmutz"] = {
412431,
},
["Gastronomische Entleerung"] = {
412436,
},
["Breitensprung"] = {
412441,
412444,
412446,
412460,
412463,
},
["DNT Countdown Timer"] = {
412445,
430559,
1238959,
1240032,
1320111,
},
["Schindende Klauen"] = {
412448,
412449,
},
["[DNT] Thomas Finds Stone Conversation"] = {
412451,
},
["Tarnen"] = {
412454,
},
["Subjugate Cancel [DNT]"] = {
412458,
},
["Auferstanden"] = {
412468,
},
["[DNT] Cover Death Transformation"] = {
412472,
},
["Vulkanische Überladung"] = {
412474,
412476,
412482,
412490,
},
["Kryomantenhut"] = {
412484,
},
["Flammenzungen"] = {
412486,
},
["Pyromantenhut"] = {
412487,
},
["Bauchfisch"] = {
412489,
},
["Erzmagierhut"] = {
412491,
},
["Arm-ageddon"] = {
412492,
412493,
412494,
},
["Stählerne Beine"] = {
412495,
412496,
},
["Abgestandene Lache"] = {
412497,
412498,
},
["Drachenheulen"] = {
412500,
},
["Aura: Zimtduft"] = {
412512,
},
["[DNT] Summon Legion You"] = {
412515,
},
["Aura: Unmerklicher Duft"] = {
412517,
},
["[DNT] Cancel Legion You Aura"] = {
412520,
},
["Gewinner - Impuls"] = {
412523,
},
["Standarte der Obsidianlegende"] = {
412530,
},
["Pfad der Naaru"] = {
412555,
},
["Gewinner - Pose"] = {
412561,
421062,
},
["Gewinner - Pose b"] = {
412568,
},
["[DNT]Conduit Stalker Inactive Visual Aura"] = {
412575,
},
["[DNT] Kill Credit: Suzannah Soulstone"] = {
412576,
},
["[DNT] Thomas Reunites With Suzannah"] = {
412577,
},
["[DNT]Conduit Stalker Active Visual Aura"] = {
412578,
},
["(DNT) Travel Instantly to Valdrakken"] = {
412579,
},
["[DNT] Cultist Stuns Thomas"] = {
412588,
414012,
},
["[DNT] Kill Credit: Gina Soulstone"] = {
412594,
},
["[DNT] Kill Credit: Joel Soulstone"] = {
412596,
},
["Druidenhut"] = {
412606,
},
["[DNT] Headless Horseman Spawn Cosmetic"] = {
412608,
},
["[DNT] Complete Quest Cancels"] = {
412615,
},
["[DNT] Shadowflame Tank Broken"] = {
412617,
},
["Schwarzschritt"] = {
412618,
},
["Dummy - Interact Spell on Creature Record [DNT]"] = {
412619,
},
["Schattenflammenfontäne"] = {
412622,
412627,
412628,
},
["Schattenflammenlache"] = {
412625,
},
["Splitterflammenbanner"] = {
412626,
412631,
412633,
},
["[DNT] Laura's Test Spell"] = {
412630,
},
["Light Maintain Aura - Small"] = {
412634,
442506,
},
["Strahlendes Überbleibsel beisteuern"] = {
412635,
412638,
415778,
415780,
416073,
416074,
416100,
416859,
426045,
426083,
426092,
426119,
426128,
426135,
426139,
426163,
426164,
431254,
431257,
431260,
431261,
431262,
431945,
431947,
432019,
432020,
433208,
433209,
433210,
433321,
436872,
436873,
436877,
436912,
436914,
436915,
436916,
442523,
442524,
},
["Größenanpassung"] = {
412639,
442504,
},
["Light Trigger - Small"] = {
412640,
442563,
},
["[DNT] Legion You Active Aura"] = {
412641,
},
["Astraler Transmogrifizierer"] = {
412643,
},
["Light Maintain Aura - Large"] = {
412646,
442514,
},
["Light Maintain Aura - Biggest"] = {
412647,
442515,
},
["Light Trigger - Large"] = {
412649,
442582,
},
["Light Trigger - Biggest"] = {
412650,
442586,
},
["[DNT] Legion You Gear"] = {
412659,
},
["Zerstörerische Welle"] = {
412661,
},
["[DNT] Flame Additive"] = {
412663,
},
["[DNT] Shadow Additive"] = {
412664,
},
["Gold nehmen"] = {
412665,
},
["Light Maintain Aura - Medium"] = {
412666,
442509,
},
["Light Trigger - Medium"] = {
412667,
442574,
},
["Kleines Zwicken"] = {
412669,
},
["[DNT] Base Sword visual"] = {
412670,
},
["Schnelles Zwicken"] = {
412672,
412674,
},
["[DNT] Sword Transform Trigger"] = {
412676,
},
["Aurastapel"] = {
412677,
442519,
},
["Großes Zwicken"] = {
412678,
},
["Shandris Guardian [DNT]"] = {
412679,
412682,
412752,
412753,
},
["Stapeltimer"] = {
412680,
442548,
},
["Stapelentferner"] = {
412681,
442549,
},
["Salma Saldean Breadbasket Guild Name Override [DNT]"] = {
412683,
},
["Farmer Saldean Breadbasket Guild Name Override [DNT]"] = {
412684,
},
["Schwert beschwören"] = {
412690,
},
["Fire Visual [DNT]"] = {
412691,
413261,
414776,
433755,
473693,
1218518,
},
["Unerbittlicher Hunger"] = {
412695,
412697,
412699,
412762,
},
["Nahe genug"] = {
412701,
},
["Nahe genug abbrechen"] = {
412702,
},
["Zeitlosigkeit"] = {
412710,
412712,
1289631,
},
["Verflochtene Fäden"] = {
412713,
451099,
451100,
},
["Zeigt mir Eure Stärke"] = {
412716,
417080,
},
["[DND] Quest Credit Check"] = {
412717,
},
["Morgen, heute"] = {
412723,
},
["Schleier der Schildwache"] = {
412731,
412766,
412804,
},
["Unbeugsames Reich"] = {
412733,
},
["Area Visual [DNT]"] = {
412739,
412743,
414060,
414061,
},
["Clone Testing [DNT]"] = {
412741,
},
["Visible Test Aura [DNT]"] = {
412742,
},
["X.X Hunter - Pet Model Test - Test Spell - SJC"] = {
412744,
},
["Point Visual [DNT]"] = {
412745,
},
["Lichtaufladungsentferner"] = {
412746,
},
["Bindendes Licht"] = {
412747,
415223,
},
["Lichtaufladungen"] = {
412748,
},
["Zeitverlorenes Junges tragen"] = {
412760,
},
["[DNT] Spider Tank Death Explosion"] = {
412764,
},
["[DNT] AICast: Pings"] = {
412765,
},
["Fünf Schattenflammenwappen des Welpen"] = {
412767,
},
["Anachronistischer Verfall"] = {
412768,
412769,
},
["[DNT] Cancel Bear Cub Aura"] = {
412771,
},
["Verderbte Herrschaft"] = {
412772,
412777,
412794,
},
["Zehn Schattenflammenwappen des Welpen"] = {
412773,
},
["Trommelsolo"] = {
412775,
412778,
412781,
},
["Fünfzehn Schattenflammenwappen des Welpen"] = {
412776,
},
["Zehn Schattenflammenwappen des Drachen"] = {
412779,
},
["Fünf Schattenflammenwappen des Drachen"] = {
412780,
},
["Fünfzehn Schattenflammenwappen des Drachen"] = {
412786,
},
["Schärfere Klauen"] = {
412795,
},
["Schnellere Reflexe"] = {
412796,
},
["Größeres Gehirn"] = {
412799,
},
["Gelenkigere Gliedmaßen"] = {
412801,
},
["Dickere Haut"] = {
412802,
},
["Seuchenspeier"] = {
412803,
412806,
412810,
},
["[DNT] Set Daily Flag for WDC"] = {
412807,
},
["[DNT] Summon Guardian: Maiev Shadowsong"] = {
412808,
412809,
},
["Zustellen"] = {
412811,
},
["[DNT] Pre-RP Transform"] = {
412812,
},
["[DNT] RP Transform"] = {
412813,
},
["Die Menge bezaubern"] = {
412819,
},
["[DNT] On Platform"] = {
412821,
},
["Größere Muskeln"] = {
412828,
},
["Flauschigeres Fell"] = {
412829,
},
["Stärkere Glutei maximi"] = {
412832,
412847,
412848,
417637,
417638,
},
["Schärferer Blick"] = {
412833,
},
["Kräftigeres Herz"] = {
412834,
},
["Versengende Offenbarung"] = {
412837,
412838,
412927,
},
["Fans zuwinken"] = {
412844,
417109,
},
["Ulderothmutagenkugel"] = {
412846,
},
["Peter der Leisetreter!"] = {
412853,
412854,
},
["Warteschlange für die Hungrigen Gewölbe"] = {
412855,
},
["Warteschlange für das Reliquiarium der Opulenz"] = {
412856,
},
["Warteschlange für Blut aus Stein"] = {
412857,
},
["Warteschlange für eine Audienz mit der Arroganz"] = {
412858,
},
["Warteschlange für die Frontkämpfer des Kerkermeisters"] = {
412859,
},
["Warteschlange für die Dunkle Bastille"] = {
412860,
},
["Warteschlange für die Fesseln des Schicksals"] = {
412861,
},
["Warteschlange für die Abrechnung"] = {
412862,
},
["Warteschlange für den Grundstein der Schöpfung"] = {
412863,
},
["Warteschlange für die Ephemeren Ebenen"] = {
412864,
},
["Warteschlange für den Griff der Herrschaft"] = {
412865,
},
["Warteschlange für den Großen Entwurf"] = {
412866,
},
["Ritual [DNT]"] = {
412870,
},
["Umbral Detonation Achievement Aura [DNT]"] = {
412871,
},
["Fallender Fels"] = {
412873,
412874,
},
["Fiery Meteor Achievement Aura [DNT]"] = {
412878,
},
["Schattenflammenrestesack"] = {
412880,
},
["Großer Schattenflammenrestesack"] = {
412881,
},
["Schützende Flamme"] = {
412887,
},
["[DNT]Unstable Embers"] = {
412890,
413110,
},
["Brandheiße Eruption"] = {
412895,
412901,
412902,
412903,
412905,
1241114,
1241116,
1241117,
1241118,
1241121,
},
["[DNT] Excavator Drill Emote"] = {
412896,
},
["Blistering Twilight Achievement Aura [DNT]"] = {
412899,
},
["Lichtaufladung hinzugefügt (1 Aufladung hinzufügen) T.2 (MDE)"] = {
412904,
},
["[DNT] Kill Credit: Cultist Appears"] = {
412908,
},
["Zauber der Intelligenz"] = {
412909,
1239887,
1239890,
},
["Kelch analysieren"] = {
412910,
},
["Light Charging Missile (Visual) Pt1.  (MDE)"] = {
412911,
},
["Standarte der blutroten Legende"] = {
412912,
},
["[DNT] Q01 - Relic Visual"] = {
412913,
},
["[DNT] Evil Chromie - Track Player Clones Spawned"] = {
412915,
},
["Knochen und Fleisch"] = {
412916,
},
["Blacktalon Battleshout [DNT]"] = {
412917,
},
["Spawn Shadowflame Remnant [DNT]"] = {
412918,
},
["[DNT] Arcane Familiar - Visual"] = {
412919,
},
["Fesselnder Griff"] = {
412920,
412922,
412924,
},
["[DNT] Research Familiar - Split Up"] = {
412921,
412926,
412931,
},
["[DNT] Timeport to Feralas"] = {
412923,
},
["[DNT] Timeport to Everywhere Inn"] = {
412929,
419247,
419449,
},
["Summon Shadowflame Remnant [DNT]"] = {
412932,
},
["Randvoll mit Wissen"] = {
412934,
420397,
420398,
},
["[DNT] Spider Tank Electric Emote"] = {
412940,
},
["Loa wearing Mask [DNT]"] = {
412942,
421522,
},
["Geschmolzene Erde"] = {
412943,
},
["Umgebung untersuchen"] = {
412945,
412946,
414779,
414780,
415502,
415503,
415782,
415783,
415885,
415886,
415978,
415980,
416292,
416293,
416306,
416307,
416442,
416443,
416444,
416445,
416657,
416658,
416659,
416660,
418377,
418378,
418379,
418380,
418702,
418703,
418704,
418705,
421568,
421569,
421572,
421577,
},
["Hinweis erhalten"] = {
412948,
412959,
412962,
413034,
413238,
413953,
413954,
415551,
415553,
415585,
415589,
415594,
415891,
415892,
415895,
415907,
415909,
416294,
416296,
416298,
416299,
416300,
416354,
416355,
416356,
416357,
416358,
416627,
416628,
416629,
416630,
416631,
418369,
418370,
418371,
418372,
418373,
418695,
418696,
418697,
418698,
418700,
421550,
421551,
421565,
421566,
421567,
},
["Ensemble: Sonnige Kluft des Vagabunden"] = {
412949,
},
["Ensemble: Aquatische Kluft des Vagabunden"] = {
412950,
},
["Ensemble: Pflaumenfarbene Kluft des Vagabunden"] = {
412951,
},
["Ensemble: Verblasste Kluft des Vagabunden"] = {
412952,
},
["Ensemble: Ziegelfarbene Kluft des Vagabunden"] = {
412953,
},
["Ensemble: Tarnkluft des Vagabunden"] = {
412954,
},
["Ensemble: Tiefe Kluft des Vagabunden"] = {
412955,
},
["Ensemble: Wolkenkluft des Vagabunden"] = {
412956,
},
["Ensemble: Grasgrüne Kluft des Vagabunden"] = {
412957,
},
["Ensemble: Lebhafte Kluft des Vagabunden"] = {
412958,
},
["Ensemble: Sepiakluft des Vagabunden"] = {
412960,
},
["Ensemble: Sonniger Zierrat des Wanderers"] = {
412966,
},
["Ensemble: Aquatischer Zierrat des Wanderers"] = {
412967,
},
["Ensemble: Pflaumenfarbener Zierrat des Wanderers"] = {
412968,
},
["Ensemble: Verblasster Zierrat des Wanderers"] = {
412969,
},
["Ensemble: Ziegelfarbener Zierrat des Wanderers"] = {
412970,
},
["Ensemble: Tarnzierrat des Wanderers"] = {
412971,
},
["Ensemble: Tiefer Zierrat des Wanderers"] = {
412973,
},
["Ensemble: Wolkenzierrat des Wanderers"] = {
412974,
},
["Ensemble: Grasgrüner Zierrat des Wanderers"] = {
412975,
},
["Ensemble: Lebhafter Zierrat des Wanderers"] = {
412976,
},
["Ensemble: Sepiazierrat des Wanderers"] = {
412977,
},
["Shadowflame Remnant Spawn Achievement Aura [DNT]"] = {
412978,
},
["Zeitteleport zum Tempel der Ordnung"] = {
412980,
},
["Fire Specimen Vial Transform [DNT]"] = {
412981,
},
["Shadow Specimen Vial Transform [DNT]"] = {
412982,
},
["Shadowflame Specimen Vial Transform [DNT]"] = {
412983,
},
["Rogue Waves Precast VFX"] = {
412984,
412985,
},
["Zeitteleport nach Tyrhold"] = {
412986,
413908,
418278,
},
["[DNT]Jump"] = {
412987,
413782,
413784,
},
["Leichenseuche"] = {
412989,
1294729,
1296439,
1296453,
1307939,
},
["[DNT] Zombie Explosion"] = {
412992,
},
["Light Trigger - Small +"] = {
412993,
442565,
},
["Light Maintain Aura - Small+"] = {
412994,
442508,
},
["[DNT] Zombie Aura"] = {
412996,
},
["Kugel des Schutzes"] = {
412997,
412999,
},
["Heilung absorbieren"] = {
412998,
},
["Light Maintain Aura - Biggest +"] = {
413006,
442518,
},
["Light Trigger - Biggest +"] = {
413007,
442593,
},
["Chronoabscheren"] = {
413013,
},
["[DNT] Kill Credit: First Soulstone"] = {
413016,
},
["Light Trigger - Medium +"] = {
413017,
442579,
},
["Light Maintain Aura - Medium +"] = {
413018,
442512,
},
["[DNT] Nerubian Caster Channel Emote"] = {
413022,
},
["Uraltes Strahlen"] = {
413023,
},
["Kleiderpuppenzauber"] = {
413025,
413036,
413038,
},
["Flamme vereinen"] = {
413033,
413037,
413040,
},
["[DNT] Ghoul Random Leap"] = {
413035,
},
["[DNT] Ghoul Leap"] = {
413039,
},
["Abgeschorene Lebensspanne"] = {
413041,
416716,
},
["[DNT] Ghoul Kill and Eat"] = {
413042,
},
["Dunkle Echos"] = {
413044,
413047,
},
["Schreckensgriff"] = {
413046,
},
["[DNT] ARTC - CAN"] = {
413048,
},
["[DNT] Timeport to Tiragarde Sound"] = {
413053,
},
["[DNT] Achievement Tracker"] = {
413056,
413077,
},
["Boralushutverkleidung"] = {
413057,
},
["[DNT] Cancel Hat Disguise Aura"] = {
413058,
},
["Pfeife der Schildwache"] = {
413061,
413062,
413063,
413092,
},
["[DNT] Djaruun Area Trigger"] = {
413067,
},
["[DNT]Golem Drain Spell"] = {
413069,
},
["Cancel Looping AI Action"] = {
413081,
},
["Spektrale Essenz ermächtigen"] = {
413086,
},
["[DNT] Jump to End Location"] = {
413087,
},
["[DNT] Dragon Isles - Sound Squisher - Wind Silencer"] = {
413101,
},
["Leerenmacht"] = {
413106,
},
["[DNT] Trigger Despawn"] = {
413108,
},
["Zeitfalle!"] = {
413111,
413112,
},
["Die Zeit läuft ab!"] = {
413115,
},
["Magmanacktschnecke"] = {
413119,
},
["Belagerungsmammut"] = {
413121,
},
["Bolzenwerfer der Zaqali"] = {
413122,
},
["Verdammnisstampfen"] = {
413123,
},
["Felsschnecke"] = {
413125,
},
["Höhlenkäfer"] = {
413126,
},
["Wirbelnder Dolch"] = {
413127,
413131,
413136,
},
["Glutmaus"] = {
413128,
},
["Verdammnisauswurf"] = {
413129,
413130,
413137,
413138,
},
["Brandheißes Brüllen"] = {
413133,
467176,
467177,
},
["Schattenlavaschwung"] = {
413134,
413135,
},
["Wirbelsturmschildfragment"] = {
413157,
413158,
413159,
},
["[DNT] Kill Scarlet Cultist"] = {
413160,
},
["[DNT] Create Family Soulstones"] = {
413161,
},
["In den Wolken verirrt"] = {
413165,
413166,
413167,
},
["[DNT] Summon Aggro Helper"] = {
413173,
472749,
1213722,
},
["Temporalsalve"] = {
413177,
413193,
413194,
413195,
413196,
413202,
413220,
413222,
},
["[DNT] RTC - TGA"] = {
413180,
},
["[DNT] FREEDOM"] = {
413181,
},
["[DNT] Cancel Stuff"] = {
413183,
},
["Mount Hippogryph [DNT]"] = {
413185,
},
["[DNT] Hunter Killer Ping - Player Collision"] = {
413198,
},
["[DNT] Temporal Conflux"] = {
413200,
},
["[DNT] Black Whelp Dailes Just Unlocked, Set Daily Flag for WDC"] = {
413204,
},
["Antiphase"] = {
413205,
},
["[DNT]Neldris Vat Break Periodic"] = {
413206,
},
["Beschwören: Schattenblinder Spinnling"] = {
413207,
413216,
},
["Vom Sand gebeutelt"] = {
413208,
},
["Phasenausrichtung"] = {
413209,
},
["[DNT] Cancel Temporal Conflux"] = {
413210,
},
["Zeitlich berührt"] = {
413211,
},
["Temporalgespinst aufladen"] = {
413212,
413225,
413233,
},
["[DNT]Thadrion Vat Break Periodic"] = {
413214,
},
["Chronoexplosion"] = {
413219,
413315,
415554,
415769,
},
["Normale Chromie"] = {
413221,
},
["[DNT] Red Whelp Dailes Just Unlocked, Set Daily Flag for WDC"] = {
413226,
},
["[DNT] Bronze Whelp Dailes Just Unlocked, Set Daily Flag for WDC"] = {
413227,
},
["[DNT] Blue Whelp Dailes Just Unlocked, Set Daily Flag for WDC"] = {
413228,
},
["[DNT] Green Whelp Dailes Just Unlocked, Set Daily Flag for WDC"] = {
413229,
},
["Stürmende Dunkelheit"] = {
413230,
},
["Max. Stapel"] = {
413239,
},
["Herold beschwören"] = {
413240,
},
["Position eingenommen"] = {
413241,
413398,
413437,
415442,
415473,
415486,
415511,
415540,
},
["Auren uralter Erinnerungen entfernen"] = {
413244,
},
["[DNT] Rotpaw event"] = {
413245,
},
["Zeitteleport zur Halle der Schatten"] = {
413250,
},
["Anstecknadel der Argentumdämmerung reparieren"] = {
413253,
},
["Himmelssturzsturm"] = {
413262,
},
["Himmelssturznova"] = {
413263,
413264,
},
["Elektrisch"] = {
413269,
413270,
413327,
},
["Fallböeneinschlag"] = {
413271,
},
["Geißelsteine"] = {
413285,
},
["Fallböe"] = {
413295,
413296,
413460,
413462,
},
["[DNT] Vat Break Explosion"] = {
413298,
413299,
413309,
413314,
},
["Winde ändern"] = {
413313,
},
["[DNT] Jump Into Rift"] = {
413318,
},
["[DND] On Quest"] = {
413320,
},
["[DND] On Quest Cancel"] = {
413321,
},
["Harter Neustart"] = {
413322,
},
["Schutz von Naxxramas zerstören"] = {
413328,
},
["[DNT] Stun Aura"] = {
413333,
},
["Flamme des Wundenversorgers"] = {
413334,
},
["Schattenflammenmeteor"] = {
413339,
413340,
413341,
413343,
413345,
413346,
},
["[DNT] Land In Rift"] = {
413344,
},
["Heil-Ping"] = {
413347,
},
["Heilende Wärme"] = {
413348,
},
["Lavaauswurf"] = {
413351,
413360,
413364,
413365,
413367,
413379,
},
["[DNT] Summon Prototype"] = {
413354,
},
["[DNT] Whirlwind Aura"] = {
413355,
},
["Cancel Order Hall Bypass [DNT]"] = {
413356,
},
["[DNT] Summon Poodad"] = {
413358,
},
["[DNT] Say to Player"] = {
413359,
},
["Vernichtende Pein"] = {
413363,
},
["Raszageth, Spielercharakterverfolger"] = {
413368,
413369,
},
["Send Event  [DNT]"] = {
413370,
461293,
},
["Salutiert!"] = {
413371,
417120,
},
["Auf Kommando weinen"] = {
413372,
417122,
},
["Mit Gebrüll!"] = {
413373,
417126,
},
["Lacht doch mal!"] = {
413374,
417127,
},
["Tanzt!"] = {
413375,
417128,
},
["[DNT]Tactical Destruction"] = {
413377,
},
["Face Player Area Trigger  [DNT]"] = {
413383,
},
["Erdungsfeld überladen"] = {
413385,
413386,
413465,
},
["Intermission Missiles to Shadowflame Vial [DNT]"] = {
413391,
},
["Klarblick"] = {
413394,
},
["Zeitteleport nach Dalaran"] = {
413401,
},
["[DNT] Power Stack Test + Credit Tracker (Minor Finds)"] = {
413408,
},
["Drachenreiter von Azeroth"] = {
413409,
},
["[DNT] Ride Urantwo"] = {
413412,
},
["Glyphe 'Shath'Yar'"] = {
413413,
416125,
416137,
},
["[DNT] Conversation: Q02 Pre-Quest"] = {
413414,
},
["Herz des Sturms"] = {
413419,
},
["Donnernder Puls"] = {
413423,
},
["Anstecknadel ermächtigen"] = {
413424,
},
["Kräuselnde Schlachthymne"] = {
413426,
},
["Zeitstrahl"] = {
413427,
413428,
},
["[DNT] Exit Urantwo"] = {
413435,
},
["Endlosschleife"] = {
413436,
},
["3. Ruferspezialisierung beginnen"] = {
413441,
413484,
},
["Schlaftrunkener Ausstoß"] = {
413442,
426851,
},
["Zeitverschobene Sande"] = {
413444,
},
["Todeskrabbler beschwören"] = {
413450,
413531,
},
["Drachenmalaufdeckung"] = {
413452,
},
["Verzögerung für 'Ausläufer des Sturms'"] = {
413455,
},
["Fluchwelle"] = {
413458,
413464,
},
["Zeitteleport nach Dun Algaz"] = {
413459,
},
["Valunei beschützt"] = {
413461,
},
["Stapel"] = {
413478,
442521,
},
["[DNT] Make it Bearable"] = {
413480,
},
["Lebensspleißung"] = {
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
["Korrosiver Atem"] = {
413483,
},
["Flamme angreifen"] = {
413485,
},
["Gletscherhut"] = {
413490,
},
["Gletscherschulterklappen"] = {
413491,
},
["Gletscherleine"] = {
413492,
},
["Gletschergamaschen"] = {
413494,
},
["Gletscherschuhwerk"] = {
413495,
},
["Polarhelm"] = {
413496,
},
["Polarschiftung"] = {
413497,
},
["Polargürtel"] = {
413498,
},
["Polargamaschen"] = {
413499,
},
["Polarfußwärmer"] = {
413500,
},
["Eisschuppenkrone"] = {
413501,
},
["Eisschuppenschulterpolster"] = {
413502,
},
["Eisschuppenhüfttuch"] = {
413503,
},
["Eisschuppengamaschen"] = {
413504,
},
["Eisschuppenstampfer"] = {
413505,
},
["Eisfluchkappe"] = {
413506,
},
["Eisfluchmantel"] = {
413507,
},
["Eisfluchtaillenschutz"] = {
413508,
},
["Eisfluchgamaschen"] = {
413509,
},
["Eisfluchstampfer"] = {
413510,
},
["Kriegsschwert von Darrowehr"] = {
413511,
},
["Darrolangdolch"] = {
413512,
},
["Schutz von Darroheim"] = {
413513,
},
["Mirahs Schlaflied"] = {
413514,
},
["Veränderlicher Splitter"] = {
413515,
},
["Helm der verbleibenden Macht"] = {
413516,
},
["Kopfschmuck des Himmelszorns"] = {
413517,
},
["Kraft von Menethil"] = {
413518,
},
["Seelenseher"] = {
413519,
},
["Mitternachtsritzer"] = {
413520,
},
["Weberzahn"] = {
413521,
},
["Witwenweh"] = {
413522,
},
["Klinge des Schemens"] = {
413523,
},
["Edikt des erlösten Kreuzzüglers"] = {
413524,
},
["[DNT] Hot Potato Vehicle Aura"] = {
413526,
},
["Bereinigen"] = {
413529,
413532,
413536,
},
["Überladene Schrottgranate"] = {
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
["Stürmischer Wutanfall"] = {
413552,
413592,
},
["Überladene Schrottgranate werfen"] = {
413553,
},
["[DNT] Demonic Eyes"] = {
413554,
413598,
413793,
},
["Ziel in Kampf verwickeln"] = {
413556,
},
["Hängende Mutter Esthra"] = {
413558,
},
["[DNT] Summon Grenade"] = {
413559,
421109,
},
["Bot-KI-Folgenanzeige"] = {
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
["Hängende große Spinne"] = {
413581,
},
["Chromatischer Ausbruch"] = {
413585,
413767,
413768,
413769,
413776,
413777,
413781,
},
["Grüne Matrix"] = {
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
["Über den Schwurstein nachdenken"] = {
413595,
},
["[DNT] Heat Wave"] = {
413599,
},
["Mehr Wasser"] = {
413601,
413707,
},
["Wasser stoppen"] = {
413602,
},
["[DNT] Disarm"] = {
413609,
420662,
420675,
},
["Zeitloser Fluch"] = {
413618,
413619,
413620,
413621,
},
["Seiten zurückbringen"] = {
413625,
},
["Glutthal"] = {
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
["Time Rift Screen Effect"] = {
413656,
},
["Chromiestasis"] = {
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
["Greifhaken herstellen"] = {
413666,
},
["Tick tack!"] = {
413667,
},
["Greifhaken aufbewahren"] = {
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
["Auf Kondensator einprügeln"] = {
413682,
},
["Create Smelly Cheese  [DNT]"] = {
413691,
},
["[DNT] Control Panel Stacks Down"] = {
413696,
},
["In der Zeit gefangen!"] = {
413699,
413705,
413706,
417136,
},
["Hepp!"] = {
413702,
},
["Spielzeuge werfen"] = {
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
["Parakausales Fragment des Seschenal"] = {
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
["Bindender Verfall"] = {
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
["Ausrüstung verteilen"] = {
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
["Induktion bezeugt"] = {
413731,
},
["[DNT]Lava Wave"] = {
413732,
},
["Schraubenschlüssel fallen lassen"] = {
413734,
},
["Zeitlinienkonflux"] = {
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
["Nerubischer Willensbrecher"] = {
413738,
},
["Klinge der unheiligen Kraft"] = {
413739,
},
["Knochenspalteraxt"] = {
413740,
},
["Der Seuchenspucker"] = {
413741,
},
["Armschienen der Rache"] = {
413742,
},
["Edelstein der Neruber"] = {
413743,
},
["Der letzte Traum"] = {
413744,
},
["Gepanzerter Konstruktbrustkorb"] = {
413745,
},
["Klinge des gefallenen Engels"] = {
413746,
},
["Bindungen der gejagten Seele"] = {
413747,
},
["Ummanteltes kaltes Herz"] = {
413748,
},
["Das Gesicht der Verdammnis"] = {
413749,
},
["Eisiger Blick des Frostwyrms"] = {
413751,
},
["Kaltes Starren des Frostwyrms"] = {
413752,
},
["Vorbote des Niedergangs"] = {
413753,
},
["Nekrotische Robe"] = {
413754,
},
["Stulpen des Unerbittlichen"] = {
413755,
},
["Verrückungsstiefel"] = {
413756,
},
["Todesspiel"] = {
413757,
},
["Gürtel des Mentors"] = {
413758,
},
["Servoersatzarm"] = {
413759,
},
["Luciens verlorene Sohlen"] = {
413761,
},
["[DNT] Controller Aura"] = {
413762,
},
["Tankbedrohungsmodifikator"] = {
413765,
},
["Allgemein defensiv, passiv - Platte"] = {
413766,
463152,
1223210,
1226381,
},
["Chromie treffen"] = {
413770,
},
["Portal erschaffen: Tempel der Ordnung"] = {
413773,
},
["Portal erschaffen: Galakronds Ruhestätte"] = {
413774,
},
["Portal erschaffen: Schwarzes Imperium"] = {
413775,
},
["Tuch der verbotenen Magie"] = {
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
["Heilende Blase"] = {
413804,
},
["Terrorhaigestalt"] = {
413805,
},
["Terrorbiss"] = {
413806,
413807,
},
["[DNT] Whisper to Player"] = {
413812,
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
["Verseuchtes Korn"] = {
413824,
},
["Scharlachroter Pterrordax"] = {
413825,
},
["(DNT) Channel: Void Ray"] = {
413826,
},
["Hafengreif"] = {
413827,
},
["Korn sammeln"] = {
413828,
},
["Kriecherschmettern"] = {
413829,
417532,
},
["Flammen-Umwandlung"] = {
413840,
417840,
420056,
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
["Position bedroht"] = {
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
["Morchiestatus"] = {
413859,
},
["Öllache aufwischen"] = {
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
["Uralte Schriftrolle enthüllen"] = {
413869,
413906,
},
["(DNT) Eyes of N'zoth"] = {
413870,
},
["KI-Regeneration/Krit"] = {
413873,
420130,
420181,
430779,
458019,
472912,
1232713,
},
["Toxischer Regen"] = {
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
["Helm identifizieren"] = {
413876,
},
["Schulterstücke identifizieren"] = {
413877,
},
["Brustrüstung identifizieren"] = {
413878,
},
["Armschienen identifizieren"] = {
413879,
},
["Stulpen identifizieren"] = {
413880,
},
["Gürtel identifizieren"] = {
413881,
},
["Gamaschen identifizieren"] = {
413882,
},
["Stiefel identifizieren"] = {
413883,
},
["Gruppenanführer"] = {
413899,
},
["Leuchtfeueraktivierung"] = {
413901,
},
["Eigenartiger Gletschermantel"] = {
413903,
},
["Belebter Erntebot"] = {
413907,
},
["Tapferer Kopfstoß"] = {
413909,
},
["Party Imp Burning Rush [DNT]"] = {
413911,
},
["Partywichtel"] = {
413912,
413913,
},
["Madame Schattens brennender Ansturm"] = {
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
["Tapferkeit gewähren"] = {
413918,
},
["Zeitverlorene Essenz extrahieren"] = {
413920,
},
["Killed Fel Illidan [DNT]"] = {
413921,
414246,
},
["Tapferkeit"] = {
413922,
432919,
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
["Steinzerschmetterbeschuss"] = {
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
["Mechanisch aktiv"] = {
413951,
},
["Zu Tode gelangweilt"] = {
413958,
},
["Sanft pieken"] = {
413960,
},
["Burning Shader [DNT]"] = {
413963,
},
["[DNT] Subjugator Subjugate Demon Push"] = {
413971,
},
["Cancel Bunny Visual [DNT]"] = {
413974,
},
["Verändernde Sande"] = {
413984,
},
["[DNT] Kill Credit: First Black Empire Conversation"] = {
413985,
},
["Eye of Kilrogg Aura Cancel [DNT]"] = {
413988,
},
["Transaktionen zu beiderseitigem Vorteil"] = {
413989,
},
["Peitscherziehen abgeschlossen"] = {
413990,
},
["[DNT] Dummy Aura - Combat Phase"] = {
413998,
},
["Time Rift Opens [DNT]"] = {
414002,
},
["Gezogene Pflanze"] = {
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
["Saftigen Hinweis erhalten"] = {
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
["Sorgenkaffee"] = {
414024,
},
["Altar of Storms Teleport Return [DNT]"] = {
414025,
},
["Irrende Zeit"] = {
414031,
414032,
414033,
421012,
},
["Welle der Erde"] = {
414035,
},
["Furorion werfen"] = {
414043,
414054,
},
["Furorion als Welpen halten"] = {
414045,
},
["(DNT) Darkmoon Faire - Madam Shadow's Stagecoach (MA)"] = {
414048,
},
["Hinweis untersuchen"] = {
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
["Glorreiche Dämmerung"] = {
414065,
461246,
},
["Temporalabsenz"] = {
414069,
419450,
},
["[DNT] Valunei vs Iriska"] = {
414072,
},
["Überzeugung des Lichts"] = {
414073,
},
["Versengendes Auflodern"] = {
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
["Mit verfluchtem Stoff entweihen"] = {
414097,
},
["Mit ermattetem Leder entweihen"] = {
414098,
},
["Mit verseuchten Schuppen entweihen"] = {
414099,
},
["Mit Untodesmetall entweihen"] = {
414100,
},
["Fungushaufen"] = {
414101,
},
["Pilzmasse"] = {
414102,
},
["Aufgerüstete Denkkappe"] = {
414103,
},
["[DNT] Dowsing - Concord Observatory"] = {
414104,
},
["Helm läutern"] = {
414105,
},
["Schulterstücke läutern"] = {
414106,
},
["Brustharnisch läutern"] = {
414107,
},
["Armschienen läutern"] = {
414108,
},
["Stulpen läutern"] = {
414109,
},
["Gürtel läutern"] = {
414110,
},
["Gamaschen läutern"] = {
414111,
},
["Stiefel läutern"] = {
414112,
},
["Rechtschaffenes Richturteil"] = {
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
["Überfließendes Licht"] = {
414127,
414133,
461244,
461499,
},
["Hinweishappen erhalten"] = {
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
["Tanz des Windes"] = {
414132,
432180,
432181,
},
["Adamanthia, Freisetzung"] = {
414134,
414137,
},
["Grabendes Erdgeschoss"] = {
414135,
},
["Funkelndes Strahlen"] = {
414139,
461245,
1241805,
1241866,
},
["[DNT] TRAIN IF NEEDED"] = {
414142,
},
["Erdrückende Schatten"] = {
414144,
420472,
422806,
422811,
424728,
425581,
431293,
431294,
},
["Sturmschnappen"] = {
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
["Parasidiuswurzel"] = {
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
["Furorion als Welpen werfen"] = {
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
["Zorn der Inkarnation"] = {
414167,
414171,
414172,
414174,
},
["Time Rift Despawn FX"] = {
414168,
},
["Tagesanbruch"] = {
414170,
414176,
},
["Kataklysmische Auslöschung"] = {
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
["Zeitlinientranszendenz"] = {
414178,
414293,
417384,
417385,
},
["Aufsteigender Traumsprung"] = {
414194,
418560,
421783,
422114,
},
["Geladene Batterie fallen lassen"] = {
414201,
},
["Spawn Titan Disc [DNT]"] = {
414202,
414209,
},
["Licht der aufgehenden Sonne"] = {
414204,
461250,
1277651,
},
["Sammlerschützer"] = {
414210,
},
["Herz des Berges"] = {
414212,
414223,
},
["[DNT] Destroy Creature"] = {
414215,
},
["Zeitwegekonflux"] = {
414216,
},
["[DNT] Explode - Missile"] = {
414218,
},
["Schattenwurzelgreifer"] = {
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
["Teleport zum Auge von Ysera"] = {
414231,
414233,
414236,
},
["(DNT) Darkmoon Faire Teleport - Periodic Trigger - Org"] = {
414232,
},
["Aschenträume"] = {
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
["Finsterwurzelgreifer"] = {
414250,
},
["Grappling Hook [DNT]"] = {
414251,
},
["Spawn Murloc alexstrasza [DNT]"] = {
414252,
},
["Downbeat Data - Spawn Time-Sick Creature"] = {
414258,
},
["Zeitteleport nach Tanaris"] = {
414260,
},
["Zeitteleport von Tanaris"] = {
414261,
},
["Chromiestasis entfernen"] = {
414263,
},
["Aschenträumer"] = {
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
["Hand der Göttlichkeit"] = {
414273,
1242008,
},
["[DNT] Tint Aura - Blue"] = {
414274,
},
["[DNT] Thomas Ghostly Cosmetic"] = {
414275,
},
["Treibende Flammen"] = {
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
["Entkoppeln"] = {
414303,
414304,
414305,
},
["Strahlend"] = {
414307,
414308,
414309,
1226805,
1226806,
},
["Beschworener Rémy-Ernter - Fahrzeug verlassen"] = {
414313,
},
["Notfallbombenüberschreibungsstock"] = {
414314,
},
["Weißer Kriegswolf"] = {
414316,
},
["Insektengriller"] = {
414317,
414318,
},
["Götze auf Kopf"] = {
414320,
},
["Götzenausrichtung"] = {
414322,
},
["Hungriger schwarzer Greif"] = {
414323,
},
["Goldzehenalbatros"] = {
414324,
418938,
},
["[DNT] Create Quest Item"] = {
414325,
},
["Teufelssturmdrache"] = {
414326,
418941,
},
["Schwefelhund"] = {
414327,
},
["Perfektionierter Koloss"] = {
414328,
418890,
},
["Geißelgebundener Bezwinger"] = {
414334,
},
["Rémy-Sprung"] = {
414335,
414344,
},
["Getränkte Klingen"] = {
414336,
414339,
414340,
414342,
},
["Götze von Ohn'ahra"] = {
414338,
459700,
},
["Notfallbombenüberschreibungsstock fallen lassen"] = {
414341,
},
["Interagieren (mit Jetpack zum Deck der Himmelsfeuer fliegen)"] = {
414345,
},
["Interagieren (mit Jetpack zum Deck des Hordenschiffs fliegen)"] = {
414348,
},
["[DNT] Quest Credit"] = {
414352,
},
["Rémy-Sprunglandung"] = {
414354,
},
["[DNT] Doomsday Device - Control Aura"] = {
414355,
},
["Schwert-Messerhaltung"] = {
414357,
},
["[DNT] Doomsday Device Expoision Aura"] = {
414358,
},
["Elementar anheben"] = {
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
["Qualen sammeln"] = {
414367,
414371,
},
["[DNT] Despawn Family Clones"] = {
414373,
414471,
},
["Durchbohrter Boden"] = {
414375,
414376,
},
["Rusziona"] = {
414377,
},
["Nachhallender Sturm-Flugstein"] = {
414380,
},
["Oman Letter Quest Push [DNT]"] = {
414384,
},
["Verderbter Greif"] = {
414386,
},
["Fernsteuerung"] = {
414394,
459652,
468355,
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
["Erfrischende Welle"] = {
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
["Greifhakenkürbis"] = {
414415,
414417,
},
["Blubberblasen-Blasrohr"] = {
414419,
414636,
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
["Sengender Speer"] = {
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
["Feurige Rechtschaffenheit"] = {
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
["Gezackte Kiemen"] = {
414466,
},
["Grüne Tintenbombe"] = {
414468,
},
["Abreibungsausgabefläche"] = {
414473,
},
["Splitterflammenschmuggelware"] = {
414474,
},
["Feuerschmerz-Anzeigemodus"] = {
414475,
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
["Feuerschmerzfeuerwerk"] = {
414491,
},
["Feuerschmerzexplosion"] = {
414492,
},
["Verstörende Präsenz"] = {
414501,
414505,
},
["[DNT] Kill Shade on Removal"] = {
414518,
},
["Mal von Fyr'alath"] = {
414532,
422805,
},
["Knallblau"] = {
414533,
},
["Steinbrecherbeschuss"] = {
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
["Schmerzvolles Brüllen"] = {
414544,
414545,
},
["[DNT] Tracking Quest: Forsaken Heritage"] = {
414546,
},
["[DNT] Tracking Quest: Night Elf Heritage"] = {
414550,
},
["Mellys Metronograf"] = {
414551,
},
["Lodernde Beschwörungen"] = {
414558,
414561,
},
["Adamanthia - Nachspiel"] = {
414563,
416033,
},
["Verfluchter Stoff"] = {
414564,
},
["Ermattetes Leder"] = {
414565,
},
["Verseuchte Schuppen"] = {
414566,
},
["Untodesmetall"] = {
414567,
},
["Adamanthia, Aufräumen"] = {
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
["Giftefeu"] = {
414579,
},
["Lavaball"] = {
414586,
},
["Blitzgeladene Schläge"] = {
414589,
414591,
},
["Todestreter"] = {
414590,
},
["Riverbed - Clear All + Despawn [DNT]"] = {
414594,
},
["Giftboviste"] = {
414595,
},
["[DNT] Thorny Vine Visual"] = {
414596,
},
["Schwingenschmelzende Flammen"] = {
414603,
414606,
414608,
},
["Abklingzeitrate"] = {
414611,
},
["Schlachtflagge"] = {
414612,
},
["Iggy kennenlernen"] = {
414631,
},
["Völlig mit Dreck bedeckt"] = {
414633,
415022,
},
["Ziemlich mit Dreck bedeckt"] = {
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
["Kaum mit Dreck bedeckt"] = {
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
["Massenbarriere"] = {
414660,
},
["Fischiges Schmettern"] = {
414665,
},
["Gefundene Vorräte"] = {
414667,
414682,
},
["Arathormanatrank"] = {
414668,
},
["Echtsilberchampion ausrüsten"] = {
414669,
414670,
},
["[DNT] Tint Aura - Frozen - Blue"] = {
414672,
},
["Riesenkürbis beschwören"] = {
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
["Riesenkürbisseil"] = {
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
["Zahn-und-Bolzen-Meter"] = {
414701,
},
["Gesegneter Fokus"] = {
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
["Traumsprungzephire"] = {
414731,
},
["Pilzsprungplattform"] = {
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
["Schlackenschmettern"] = {
414758,
414761,
414765,
},
["[DNT] Player Clone - Dracthyr"] = {
414759,
},
["Stark mit Dreck bedeckt"] = {
414767,
415088,
},
["Höllenbestien rufen"] = {
414768,
},
["Brandheiße Qual"] = {
414770,
},
["Durchdringende Qual"] = {
414777,
414834,
},
["[DNT] Research Familiar - Transfer Info"] = {
414788,
414790,
},
["Nacht"] = {
414789,
417680,
},
["Geschmolzener Schlacknamit"] = {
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
["Kürbisatem"] = {
414817,
414820,
414839,
414841,
414842,
414843,
414844,
414851,
},
["Geschenk des Schösslings des Lebens"] = {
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
["Fackelaura"] = {
414848,
424115,
},
["Finalwährung"] = {
414849,
416275,
},
["Namen verbergen"] = {
414853,
},
["Parakausales Fragment von Sulfuras"] = {
414856,
414857,
414858,
418894,
},
["Effekt"] = {
414859,
},
["Gripsi beschwören"] = {
414861,
},
["Pilzsprung"] = {
414862,
422351,
},
["Boffins Following Player [DNT]"] = {
414863,
},
["Sulfuraskracher"] = {
414865,
},
["Sulfurasstoß"] = {
414866,
},
["Torch Aura (beam)"] = {
414868,
},
["Versteckter Peitscher"] = {
414871,
},
["Parakausales Fragment von Val'anyr"] = {
414872,
418892,
},
["Segen der Ewigen Könige"] = {
414873,
},
["Berührung des Fragments von Val'anyr"] = {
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
["Wählender"] = {
414880,
},
["Fyrakks sengender Blick"] = {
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
["[DNT] Q07b - Despawn Clone"] = {
414927,
},
["Parakausales Fragment des Schicksalshammers"] = {
414928,
418898,
},
["Q03 - Abandon"] = {
414930,
},
["Conversation - Ironus Quest 01"] = {
414931,
},
["Dreckstoß"] = {
414933,
1263871,
},
["Prinzessin Vorquistrasza"] = {
414934,
416679,
},
["Kriegsschläge"] = {
414936,
414951,
},
["Aus Flammen geboren"] = {
414937,
1219307,
},
["Killed Mite Event [DNT]"] = {
414941,
},
["Illusorische Verzierung: Träume"] = {
414946,
414947,
},
["[PH] Torch Area Trigger (locked object)"] = {
414948,
},
["Torch Aura (beam) Locked Object"] = {
414954,
},
["Königsschlag"] = {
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
["Dornen der Flamme"] = {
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
["Pilzzart"] = {
414965,
414987,
415298,
415366,
},
["Parakausales Fragment von Azzinoth"] = {
414968,
418899,
},
["Frühlingstraum"] = {
414969,
},
["Zeitverschobene Welle"] = {
414970,
},
["[DNT] Test Glide Events Relative to Max Velocity Mod"] = {
414971,
},
["Zalethgos"] = {
414973,
},
["Versengende Wurzeln"] = {
414974,
417660,
417662,
417663,
418654,
422614,
},
["Zorn von Azzinoth"] = {
414976,
},
["Feuer von Azzinoth"] = {
414977,
417468,
},
["Zeitverschobene unsichtbare Welle"] = {
414978,
},
["Killed Titan Boss [DNT]"] = {
414984,
},
["Traumwappen des verzauberten Welpen"] = {
414985,
},
["Königlicher Schwärmer"] = {
414986,
},
["Traumwappen des verzauberten Wyrms"] = {
414988,
},
["Traumwappen des verzauberten Aspekts"] = {
414989,
},
["Posidriss"] = {
414991,
},
["Brennender Grimm"] = {
414992,
422696,
423259,
424771,
},
["Durchtränkende Kugel"] = {
414998,
414999,
415000,
415017,
415145,
417269,
},
["Parakausales Fragment von Frostgram"] = {
415006,
418897,
},
["Rankenmarsch"] = {
415009,
415011,
415047,
},
["Schwerthaltung"] = {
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
["Vollgestopft!"] = {
415032,
},
["Lichgestalt"] = {
415033,
415133,
415170,
},
["Kalte Erholung"] = {
415035,
},
["Furcht um Euer Leben"] = {
415036,
415038,
},
["Eternus Explained [DNT]"] = {
415039,
},
["Lichberührung"] = {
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
["Ausgrabung begonnen!"] = {
415075,
},
["Axthaltung"] = {
415090,
},
["Messerhaltung"] = {
415094,
},
["Zeit weiterlaufen lassen"] = {
415095,
417816,
418758,
},
["Leicht mit Dreck bedeckt"] = {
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
["Heimtückischer Auswurf"] = {
415117,
415189,
},
["Inkarnation des Todes"] = {
415130,
415245,
},
["Lichfrost"] = {
415132,
},
["Frost sammeln"] = {
415136,
},
["[DNT] Torch Unlock"] = {
415137,
},
["Junges Vorquin beruhigen"] = {
415141,
},
["Time Signature - Q4/Q5 Complete Ping [DNT]"] = {
415146,
},
["Mondkin-Chaos"] = {
415147,
415151,
},
["[DNT] Moonkin Summon 1"] = {
415148,
},
["Flatterlibelle einfangen"] = {
415149,
},
["Flunkerbaby fangen"] = {
415152,
},
["Gilded Sunglasses Periodic"] = {
415163,
},
["Portal zur Exoramas"] = {
415164,
},
["Schutze stabilisieren"] = {
415166,
},
["Buch \"borgen\""] = {
415167,
},
["Step 04 Weeds [DNT]"] = {
415171,
},
["Geißelgeneral"] = {
415172,
415195,
},
["Aufwachen!"] = {
415174,
415177,
},
["Mellys Metronograf ++"] = {
415175,
},
["Create Melly's Metronographer++ item [DNT]"] = {
415178,
},
["Untod befehligen"] = {
415180,
},
["Spawn Mantid Item [DNT]"] = {
415181,
415183,
},
["Mondkinsprung"] = {
415185,
415186,
},
["Urtümlicher Tsunami"] = {
415187,
},
["Mondsturz"] = {
415188,
415190,
},
["Welle beschwören"] = {
415191,
},
["Mondmüde"] = {
415192,
},
["Schwärende Klingen"] = {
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
["Direkter Befehl - 'Bringt es zu Ende'"] = {
415200,
},
["Unkrautziehen abgeschlossen"] = {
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
["Endlos verwobene Fäden"] = {
415207,
418220,
418491,
420889,
},
["Lebensfäden"] = {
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
["Teufelsberührte Leiche geläutert"] = {
415212,
},
["Ritual des Beschwörens"] = {
415213,
},
["Traumsprungherzblume"] = {
415216,
415224,
415225,
415239,
},
["Ruferklassenset 10.0, Verstärkung, 4 Teile"] = {
415221,
},
["Ruferklassenset 10.0, Verstärkung, 2 Teile"] = {
415222,
},
["Windvortex"] = {
415226,
415227,
415228,
415229,
},
["Abfallkanonenkugel"] = {
415234,
415235,
},
["Wellenzähler"] = {
415238,
},
["Portal anpingen"] = {
415248,
},
["Bomb Lobber Visual"] = {
415255,
},
["Ewigflammenschild"] = {
415256,
},
["Shrapnel Spreader Visual"] = {
415258,
},
["[DNT] Test Inebriation (Movement Only)"] = {
415261,
},
["Tückisches Gelächter"] = {
415262,
415272,
418131,
418132,
418135,
422280,
},
["Versammelnde Flammen"] = {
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
["Traumsprungwinterschlaf"] = {
415275,
415277,
},
["Chaingun Visual"] = {
415276,
},
["[DNT] Despawn Phase"] = {
415283,
},
["Parakausales Fragment von Donnerflosse, Feuchtklinge des Gezeitensuchers"] = {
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
["Feuersaat verteilen"] = {
415294,
415296,
415302,
},
["Hitzkopf"] = {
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
["Umschlingender Sprössling"] = {
415307,
},
["Urteil"] = {
415309,
1313375,
1313480,
},
["Brennende Verschmelzung"] = {
415310,
},
["[DNT] Dowsing - Igira's Watch"] = {
415317,
},
["Summon Murloc You [DNT]"] = {
415321,
415323,
},
["Murloc-Ich beschwören"] = {
415322,
415324,
},
["Kill Credit: Larodar [DNT]"] = {
415328,
},
["Kataklysmus des Gezeitensuchers"] = {
415339,
415395,
},
["Intervall"] = {
415347,
415348,
415350,
415351,
415353,
},
["Ausgelaugte Träume"] = {
415349,
},
["Terrorklingen"] = {
415355,
415360,
415365,
415367,
},
["Chaotische Zeit"] = {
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
["Mehr Beben"] = {
415393,
415394,
},
["Beben beenden"] = {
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
["Fungussturm"] = {
415404,
415406,
425293,
},
["Donner des Gezeitensuchers"] = {
415412,
},
["Güte"] = {
415416,
},
["History Viewed [DNT]"] = {
415417,
417249,
},
["Traumpfad der Flamme"] = {
415419,
},
["Milbe beschwören (SHY)"] = {
415432,
},
["Fischiger Fleck"] = {
415433,
415434,
},
["Ewiger Blitz"] = {
415435,
},
["Besudelte Sande"] = {
415436,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
