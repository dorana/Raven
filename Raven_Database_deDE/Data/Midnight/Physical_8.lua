local _, database = ...
if database.expansion ~= "Midnight" or database.spellDataLoaded then return end

local spells = {
["Farbstoff: Verlassenen-Pflaumenblau"] = {
1265089,
},
["Farbstoff: Horderot"] = {
1265091,
},
["Farbstoff: Gilneasrosa"] = {
1265092,
1265121,
},
["Farbstoff: Maguskönigskraut-Dunkelrot"] = {
1265093,
1265122,
},
["Farbstoff: Hinterlandrot"] = {
1265094,
},
["Farbstoff: Regenmohnrot"] = {
1265097,
},
["Farbstoff: Smaragdtraumgrün"] = {
1265098,
},
["Farbstoff: Sturmstahl"] = {
1265099,
1265116,
},
["Farbstoff: Kul Tiranischer Stahl"] = {
1265100,
1265117,
},
["Farbstoff: Gezeitenweisentürkis"] = {
1265101,
},
["Farbstoff: Kiefernholz"] = {
1265102,
1277200,
},
["Farbstoff: Heiliges Eichenbraun"] = {
1265103,
1277201,
},
["Farbstoff: Zandalarigold"] = {
1265104,
1265119,
},
["Farbstoff: Messing"] = {
1265105,
1265120,
},
["Farbstoff: Sandwütergelb"] = {
1265106,
},
["Farbstoff: Sonnengrasgelb"] = {
1265107,
},
["[DNT] Decimus Flight Transform"] = {
1265108,
1265110,
},
["Farbstoff: Savannengold"] = {
1265109,
},
["[DNT] Shadow Smoke Eyes"] = {
1265118,
},
["Dunkle Weisheit entschlüsseln"] = {
1265125,
1265158,
1267051,
1267052,
1267053,
1267061,
1267062,
},
["Bringt Nachschub"] = {
1265129,
1265138,
1265141,
},
["Kampfluchs"] = {
1265130,
1265134,
},
["Vaelschwinge"] = {
1265131,
1265139,
1265146,
},
["Leeres Fass"] = {
1265133,
1265307,
1265351,
},
["12.0 Delves - TwilightsBlade02 - V02 - Lever: Door Interact (Hufton)"] = {
1265136,
},
["Erfrischendes Getränk"] = {
1265140,
},
["Haus besuchen"] = {
1265142,
1271410,
1271411,
1271640,
},
["Ani Mounts Lynx [DNT]"] = {
1265149,
},
["Luchs reiten"] = {
1265226,
},
["Aschenes Horn des gefallenen Wächters"] = {
1265311,
1265312,
1265313,
},
["[DNT] Cosmetic Stun"] = {
1265318,
},
["Kernfunkenstatus"] = {
1265321,
1265322,
1265324,
},
["Morast der Verzweiflung"] = {
1265325,
1265369,
},
["Entweihte Aura"] = {
1265327,
},
["[DNT] Cosmetic - Holding Drumstick"] = {
1265328,
},
["Atem von Halazzi"] = {
1265330,
},
["[DNT] Open Door"] = {
1265340,
1285435,
1285437,
1285441,
1285505,
1289975,
1289991,
},
["[DNT] Orweyna Unsealing"] = {
1265341,
},
["[dnt] Player In Exal Area Maintain Aura"] = {
1265344,
},
["FX - Helpers - VoidSpire - 01 - Topper - Aura - EZ"] = {
1265345,
},
["[DNT] Cosmetic - Eaglette on Head"] = {
1265346,
},
["Russulas Speer"] = {
1265347,
},
["[DNT] Mages Arrive Vignette"] = {
1265348,
1265350,
},
["Unbestritten stark"] = {
1265353,
},
["Zorntrinker"] = {
1265356,
1265403,
},
["Rasendes Verderben"] = {
1265357,
1299944,
},
["Töten oder sterben"] = {
1265361,
1265598,
1265600,
1265641,
1265645,
1265646,
},
["[DNT] Cosmetic - Rummaging Through Objects"] = {
1265366,
1265367,
},
["Geweihte Aura"] = {
1265371,
},
["Holding a Rock [DNT]"] = {
1265372,
},
["Boss Timeline Preview Spell"] = {
1265377,
1265388,
1265390,
1265392,
1265394,
1265396,
},
["Energieaufnahme"] = {
1265383,
1265405,
1265407,
1279966,
1287483,
1300737,
1300738,
},
["Emerge [DNT]"] = {
1265411,
},
["Grace Period [DNT]"] = {
1265414,
},
["Start Conversations [DNT]"] = {
1265415,
},
["Boss Timeline Preview Spell Loop"] = {
1265417,
},
["Note der Verzweiflung"] = {
1265418,
1265469,
1265584,
},
["Klagelied der Verzweiflung"] = {
1265422,
1266638,
},
["Disharmonischer Strahl"] = {
1265464,
1266481,
1266490,
1267142,
},
["Katalogisierungsfahrzeug"] = {
1265428,
},
["Teleport to Start (2.5s Delay) [DNT]"] = {
1265430,
1266094,
1284705,
},
["Teleport to Start (Instant) [DNT]"] = {
1265460,
1266309,
},
["KC: At or Above 50% Bar Fill - Conditional [DNT]"] = {
1265466,
},
["At or Above 50% Bar Fill - Tracker [DNT]"] = {
1265467,
},
["Halazzis Zorn"] = {
1265479,
1301600,
},
["[DNT] Talking Head: ZA Scenario C3 S1"] = {
1265480,
},
["Blutdurst der Natur"] = {
1265481,
},
["[DNT] Cancel Vehicle Aura"] = {
1265483,
},
["[DNT] Add \"Go Home\" Need"] = {
1265486,
},
["Geisterschinden"] = {
1265488,
1265501,
},
["[DNT] Add \"Close Up Shop\" need / advert"] = {
1265489,
},
["Hüpfender Schwurstein"] = {
1265494,
},
["[DNT] Cosmetic - Ball & Chain (Inherit Alpha/Visuals)"] = {
1265498,
},
["[DNT] Force Reaction - Murlocs are Ambient"] = {
1265502,
},
["Grimmiger Chor"] = {
1265504,
1265505,
1265512,
1265519,
},
["[DNT] Attack Aura"] = {
1265507,
},
["Permafrostkugel"] = {
1265517,
},
["Beschwörung unterstützen"] = {
1265524,
},
["PH: Prop Hunt - 2 players"] = {
1265526,
},
["Essenz beanspruchen"] = {
1265533,
1265535,
1267126,
1267135,
},
["Endloses Elend"] = {
1265543,
},
["Rausch des Jägers"] = {
1265544,
},
["Zurück nach Silbermond teleportieren"] = {
1265546,
},
["Verzückendes Blut"] = {
1265547,
},
["KC: Summoning Complete [DNT]"] = {
1265548,
},
["Zum Licht geführt"] = {
1265549,
},
["[DNT] Add Sit Advert"] = {
1265550,
},
["Den Vorrat stehlen"] = {
1265562,
},
["Seelengefesselt"] = {
1265563,
},
["[DNT]Arcane Hands"] = {
1265564,
},
["Mut des Reliktdiebes"] = {
1265565,
},
["Eine ruhelose Seele"] = {
1265566,
},
["[DNT]Fire Orbs"] = {
1265567,
},
["[DNT] Dummy Aura, Bear"] = {
1265571,
},
["[DNT] Dummy Aura, Lynx"] = {
1265572,
},
["[DNT] Dummy Aura, Eagle"] = {
1265573,
},
["[DNT]Pyromancer Staff"] = {
1265576,
},
["[DNT] Brain Channel - Sleep Upper (5 mins/movement breaks)"] = {
1265592,
},
["[DNT] Brain Channel - Drink Coffee (5 mins/movement breaks)"] = {
1265596,
},
["Der Flamme hingeben"] = {
1266173,
1275820,
1275821,
1277224,
1284720,
},
["Irrwische"] = {
1265624,
1265885,
},
["[DNT] Void Portal Beam"] = {
1265638,
1265642,
1265643,
},
["Betäubender Monolog"] = {
1265644,
},
["Altar ermächtigen"] = {
1265648,
1265853,
1266357,
1277676,
},
["Tatkraft des Alchemiefachmanns"] = {
1265667,
},
["Tatkraft des Schmiedefachmanns"] = {
1265668,
},
["Tatkraft des Verzauberungsfachmanns"] = {
1265669,
},
["Tatkraft des Ingenieursfachmanns"] = {
1265670,
},
["Tatkraft des Juwelierfachmanns"] = {
1265671,
},
["Tatkraft des Lederverarbeitungsfachmanns"] = {
1265672,
},
["Tatkraft des Inschriftenfachmanns"] = {
1265673,
},
["Tatkraft des Schneiderfachmanns"] = {
1265674,
},
["[DNT] Ooze Missile"] = {
1265747,
},
["[DNT] Advert: On The Roof"] = {
1265748,
},
["Summon: Nether Ray [DNT]"] = {
1265749,
1265752,
1266280,
1266281,
1266282,
1266283,
},
["[DNT] Sniping"] = {
1265750,
},
["[DNT] Brain Channel - Sweep Floor (short)"] = {
1265754,
},
["[DNT] Add \"To Sweep\" Need"] = {
1265755,
},
["[DNT] Move to Turret"] = {
1265758,
},
["Ritual verlassen"] = {
1265761,
},
["Credit Area Trigger Visual [DNT]"] = {
1265762,
},
["Wurzelschritt"] = {
1265764,
1321053,
},
["Leichte Lichtblüten-Gartenarbeit"] = {
1265773,
},
["Augen von Antenorian"] = {
1265777,
},
["Erlass des Sanktums: Töten"] = {
1265783,
},
["Unerbittliche Hiebe"] = {
1265787,
1265795,
},
["Curse of Exhaustion [NYI]"] = {
1265797,
},
["Seuche der Schwäche"] = {
1265799,
},
["Gehärteter Stahl"] = {
1265800,
},
["Weitgereist"] = {
1265801,
1271712,
},
["Gorefiend's Avarice [NYI]"] = {
1265803,
},
["Umbralfeder"] = {
1265808,
},
["Höllischer Günstling"] = {
1265810,
},
["Tatkraft des Kräuterkundefachmanns"] = {
1265814,
},
["Tatkraft des Bergbaufachmanns"] = {
1265815,
},
["Verbesserte weltliche Ängste"] = {
1265816,
},
["Tatkraft des Kürschnereifachmanns"] = {
1265817,
},
["Rachsüchtige Bestie"] = {
1265818,
},
["Decrease Blessing by 1 [DNT]"] = {
1265821,
},
["[DNT] Void Power Credit - T1"] = {
1265824,
1265837,
},
["[DNT] Void Essence Tracker"] = {
1265827,
},
["Arkane Arterien"] = {
1265829,
},
["[DNT] Void Power Credit - T2"] = {
1265838,
1265846,
},
["[DNT] Flower Bloom Trigger"] = {
1265845,
},
["Aufblühen"] = {
1265852,
},
["[DNT] Summon Beach Chair"] = {
1265858,
},
["Eisige Entschlossenheit"] = {
1265859,
1289932,
},
["Eisiger Hunger"] = {
1265860,
},
["Totengräber"] = {
1265861,
1265862,
1265863,
1265935,
1279356,
},
["[DNT] Kill Credit: Fallow Altar"] = {
1265865,
},
["Seucheninfusion"] = {
1265869,
},
["[DNT] Altar Name Override"] = {
1265870,
},
["[DNT] Hover Anim Replacement"] = {
1265874,
},
["[DNT] Inside Area Emberdawn"] = {
1265898,
},
["Dämon Einhalt gebieten"] = {
1265900,
},
["Zauberfäuste"] = {
1265910,
1265912,
1265914,
},
["[dnt] Channel: Fire Beam to Target"] = {
1265917,
},
["Schurkenstoß"] = {
1265918,
},
["Cosmetic - Attack1H (Target Hit)"] = {
1265923,
},
["Zurückgewonnener Geist"] = {
1265928,
},
["Geschundener Geist"] = {
1265929,
},
["Gehamsterte Geschosse"] = {
1265931,
},
["Grabeshiebe"] = {
1265932,
},
["[DNT] Combine"] = {
1265934,
},
["Attrappe verzaubern"] = {
1265936,
},
["[dnt] Shadow Stuns Nearby Trolls"] = {
1265937,
},
["Gedeihende Schritte"] = {
1265942,
1265943,
},
["Telogrus Rift - Wrap Up [DNT]"] = {
1265944,
},
["Schreckensherrschaft"] = {
1265949,
},
["Banner der Lehren"] = {
1265951,
},
["Kraftvolles Pulver"] = {
1265952,
},
["Todesritt"] = {
1265959,
},
["Nicht die Nerven verlieren!"] = {
1265965,
},
["Erweckt das Urtum der Lehren"] = {
1265966,
1275959,
},
["Verzauberte Attrappe"] = {
1265967,
},
["Unheilige Bewaffnung"] = {
1265971,
},
["Nalorakkschmettern"] = {
1265974,
1266053,
1266054,
},
["Verzauberter Gegenschlag"] = {
1265976,
},
["[DNT] Remove Need after 5 sec- Setup Shop"] = {
1265986,
},
["[DNT] Remove Need- Setup Shop"] = {
1265987,
},
["Tor zu L'ura öffnen, Gespräch V2"] = {
1265988,
},
["Essenzbrunnen"] = {
1265993,
},
["[DNT]L'ura's Shield"] = {
1265995,
},
["[DNT]Alleria Jump Charge"] = {
1265998,
},
["Symphonie der ewigen Nacht"] = {
1266004,
1266005,
1266006,
},
["[DNT] Altars Empowered"] = {
1266010,
},
["[DNT] Baby Grovecrawler Interact"] = {
1266018,
},
["Alnmottenschwarm"] = {
1266020,
1266342,
},
["[dnt] Missiles to targets"] = {
1266039,
1266264,
},
["[DNT] Void Jelly Ping"] = {
1266041,
},
["Mit Teufelsmagie erfüllen"] = {
1266043,
1266052,
},
["12.0 Devourer - LLS - Q04a/Q04b - Start Event Send [DNT]"] = {
1266051,
},
["[DNT] Radooni - Spears"] = {
1266055,
},
["Aufspüren und Zuschlagen"] = {
1266069,
},
["Kriegswurzel zerstört"] = {
1266071,
},
["Heilmodifikatoren"] = {
1266076,
},
["Hainkrabblerbaby"] = {
1266080,
},
["Kriegsknospe erschaffen"] = {
1266087,
},
["[DNT] First Area Complete"] = {
1266093,
1284584,
},
["[DNT] Second Area Complete"] = {
1266095,
},
["[DNT] Trigger Convo for Unowned Plot"] = {
1266097,
},
["Beruhigend..."] = {
1266098,
},
["Versetzen"] = {
1266107,
},
["Versetzungsportal"] = {
1266117,
},
["[dnt] On approach start convo"] = {
1266118,
},
["[DNT] Spectral Slash Immunity"] = {
1266120,
},
["[DNT] Phase Extension"] = {
1266136,
},
["Regenerative Geschwindigkeit"] = {
1266139,
},
["Cosmetic - Pandaren Drink PA Gourd - Sit Ground"] = {
1266140,
},
["Suppe essen KEIN AUDIO"] = {
1266144,
},
["Fluch der Unabwendbarkeit"] = {
1266153,
1266154,
},
["[DNT] 20s to full Energy"] = {
1266157,
},
["Erweckt das Urtum des Krieges"] = {
1266161,
},
["Dem Krieg hingeben"] = {
1266172,
1275807,
1275808,
1277229,
},
["Dem Sieg hingeben"] = {
1266174,
},
["[DNT] Loa Barrier Impact"] = {
1266177,
},
["Schuppentier"] = {
1266184,
},
["[DNT] Lorewalking Teleport to Base - Elves End"] = {
1266187,
},
["Luchs"] = {
1266197,
},
["Schlachtpfleger"] = {
1266206,
1266215,
1266239,
},
["Ruf des Zwielichts"] = {
1266213,
},
["Erzwungene Evolution"] = {
1266217,
1266218,
},
["[DNT] Teleport + Dissolve Cosmetic"] = {
1266225,
1272899,
},
["[DNT] HVT"] = {
1266228,
},
["Lichtblütensprosse"] = {
1266230,
},
["[DNT] Flak Missile 01"] = {
1266233,
},
["[DNT] Flak Missile 02"] = {
1266236,
},
["Frachtexplosion"] = {
1266250,
},
["[DNT] Flak Missile 03"] = {
1266242,
},
["Verirrter Sonnenbart"] = {
1266243,
},
["[DNT] Third Area Complete"] = {
1266244,
},
["Aufgeblüht"] = {
1266247,
},
["Geschwächte Gravitation"] = {
1266252,
},
["[DNT] Phantom Despawn Ping"] = {
1266256,
},
["Gleve des Himmels"] = {
1266591,
},
["[DNT] Stormarion Supplies Cosmetic"] = {
1266258,
},
["[DNT] Bubbles Jr Jump"] = {
1266260,
},
["Erweckt den Urtumbeschützer"] = {
1266261,
},
["[DNT] Bubbles Trigger Stalker Aura"] = {
1266262,
},
["[DNT][No need sound]Shark edge glow"] = {
1266263,
},
["[DNT] Enemy Glow"] = {
1266265,
},
["[DNT] Summon Entity"] = {
1266266,
},
["[dnt] Shadow Channeling / Precast"] = {
1266269,
},
["Skybridge Air Defense (DNT)"] = {
1266279,
},
["[DNT] Summon Picker"] = {
1266278,
},
["[DNT] Entity"] = {
1266284,
},
["Rogue Power Bar (Cosmetic)"] = {
1266297,
},
["[DNT][have water visual]Water"] = {
1266298,
},
["Fanatische Inspiration"] = {
1266299,
},
["Fanatisch inspiriert"] = {
1266300,
},
["[dnt] Spell Barrier"] = {
1266310,
},
["[DNT] Bubbles Jr Teleport"] = {
1266311,
},
["[DNT][No visual] Inside land no Bite"] = {
1266312,
},
["Brennt es aus"] = {
1266316,
1266618,
},
["[DNT]Alleria Blasts Door"] = {
1266317,
},
["Abwehrende Dornen"] = {
1266320,
1266322,
},
["Rung [DNT]"] = {
1266323,
},
["Seelenteiler"] = {
1266330,
},
["Widerhallende Leerenexplosion"] = {
1266338,
},
["[DNT] Prop Hunt: Spellbreaker Outfit"] = {
1266335,
},
["Geister beanspruchen"] = {
1266848,
},
["Knöchelriss"] = {
1266343,
},
["Pilzhammer"] = {
1266347,
},
["Singularitätsspulen"] = {
1266351,
1266354,
1266355,
},
["[DNT] Prop Hunt: Remove  Outfit"] = {
1266356,
},
["[DNT] Prop Hunt: Spellbreaker Aura"] = {
1266360,
},
["The Cradle - Boundary Catcher - Caught 01 - Start of the Set [DNT]"] = {
1266361,
},
["The Cradle - Boundary Catcher - Caught 02 - Fade to White"] = {
1266362,
},
["The Cradle - Boundary Catcher - Caught 03 - Teleport [DNT]"] = {
1266363,
},
["[DNT] Prop Hunt: Mage-Hunter Aura"] = {
1266365,
},
["[DNT] Prop Hunt: Mage-Hunter Outfit"] = {
1266367,
},
["[DNT] Bubbles Splash"] = {
1266368,
},
["Adler"] = {
1266371,
},
["[DNT] Prop Hunt: Arcane Ranger Aura"] = {
1266376,
},
["[DNT] Prop Hunt: Arcane Ranger Outfit"] = {
1266377,
},
["Loawinde"] = {
1266379,
},
["[DNT] Bubbles Jr RP Event"] = {
1266384,
},
["Increase Ingredient Count by 1 + Roll Another Task [DNT]"] = {
1266385,
},
["Schädeljagd"] = {
1266390,
1266391,
1266396,
},
["AI Cast AoE 8 yd in front of caster"] = {
1266392,
},
["Permanentes Totstellen (Entsättigen, Nekrotische Auflösung)"] = {
1266393,
},
["Anasterians Gesetzbuch"] = {
1266400,
1266410,
},
["Geschnappt!"] = {
1266402,
1266409,
1266466,
1266506,
1266519,
1266525,
1277195,
1284127,
},
["Eid aufheben"] = {
1266405,
},
["Wie im Fluge"] = {
1266406,
1266411,
1266414,
1266415,
1266528,
1277281,
1277283,
1277286,
1277291,
},
["[DNT]Cosmic LT Murloc powerful"] = {
1266408,
},
["[DNT] Conduit FX"] = {
1266418,
1266421,
1266432,
1266433,
},
["Reset Ingredient Count [DNT]"] = {
1266419,
},
["Complete Ingredients Task - Cast All [DNT]"] = {
1266420,
},
["Seht Anasterians Gesetzbuch"] = {
1266423,
},
["Increase Blessing by 5 [DNT]"] = {
1266434,
},
["[DNT]Dissolve In"] = {
1266445,
},
["[DNT]Portal Visual"] = {
1266446,
},
["[DNT]Boss 2 Visual Channel"] = {
1266447,
1266448,
},
["[DNT]Void Hunter Death Missiles"] = {
1266452,
1266454,
1266455,
},
["[DNT] Ritual Circle Drawing - 02"] = {
1266458,
},
["[DNT] Ritual Circle Drawing - 03"] = {
1266460,
},
["[DNT] Ritual Circle Drawing 02"] = {
1266461,
},
["[DNT] Ritual Circle Drawing 03"] = {
1266462,
},
["[DNT] Ritual Circle Complete Visual"] = {
1266465,
},
["[DNT] Void Bombardment"] = {
1266469,
},
["Die Krone präsentieren"] = {
1266470,
},
["Flankenspeer"] = {
1266480,
1266485,
1267183,
1267186,
1267200,
},
["[DNT] Cosmetic Summoning"] = {
1266482,
},
["Summoning Complete [DNT]"] = {
1266487,
},
["Die Beschwörung"] = {
1266489,
},
["Schwingen des Zorns"] = {
1266493,
},
["Seelenläuterung"] = {
1266496,
1266617,
},
["Als Erster rein, als Letzter raus"] = {
1266497,
1266619,
},
["Blessing Increase to Taplist [DNT]"] = {
1266504,
},
["Ei"] = {
1266507,
1290738,
},
["Rülps"] = {
1266509,
},
["[dnt] Idago dressing"] = {
1266518,
},
["[DNT] Flag Decor Tracking"] = {
1266522,
},
["Loabrand"] = {
1266523,
},
["[DNT] Sniper Scope Visual"] = {
1266539,
1266540,
},
["Sammelsurium des Kahetiräubers"] = {
1266541,
},
["12.0.5 Prop Hunt - Silvermoon SW - LFG NPC - Battlefield - (Group Finder LFG)"] = {
1266547,
},
["Feuert Ani an... nochmal!"] = {
1266551,
},
["Teller mit Drachenkebab"] = {
1266555,
},
["Cheer Ani On - O2 - EAB - [DNT]"] = {
1266556,
},
["PH: Prop Hunt - ANY players"] = {
1266557,
},
["Mushanklößchenstapel"] = {
1266563,
},
["[DNT] Summon Sparring Partner"] = {
1266564,
},
["Anim Replace - Force Walk Var 1"] = {
1266577,
},
["[DNT] Cancel Sparring Partner Aura"] = {
1266589,
},
["Prop Hunt - Tutorial - Become a Chair 00"] = {
1266594,
},
["Verblassen der Weltenseele"] = {
1266596,
},
["[DNT] Zul'jan Speaks"] = {
1266601,
},
["Jan'alaibrand"] = {
1266602,
},
["Dämmerschlächters Tanz"] = {
1266603,
1266607,
1266609,
},
["Housing - Camera (DNT)"] = {
1266605,
1266606,
},
["Windnatter"] = {
1266610,
},
["Fragmente hinzufügen"] = {
1266611,
},
["Ungesegnet"] = {
1266612,
},
["Hat Dolch"] = {
1266630,
1266635,
},
["[DNT] Zul'jan Clue"] = {
1266631,
},
["[DNT] Egg Clue"] = {
1266632,
},
["[DNT] Village Clue"] = {
1266633,
},
["[DNT] Create Dagger"] = {
1266634,
},
["[DNT] Push Loot and Raise Dagger"] = {
1266637,
},
["Zerschmetternder Schuss"] = {
1266643,
1266649,
},
["[DNT] Brain Channel - Standing, Inspecting, Thinking"] = {
1266645,
},
["[DNT] Brain Channel - Standing, Inspecting, Thinking (Short)"] = {
1266646,
},
["Maellas Sturmarionkern"] = {
1266654,
},
["[DNT] Create Cores"] = {
1266655,
},
["[DNT] Void Mortar"] = {
1266657,
1266658,
1278083,
1278084,
},
["Seele aufnehmen"] = {
1266673,
},
["Ritual vorantreiben"] = {
1266674,
},
["Fischgeschoss"] = {
1266678,
},
["Vergessener Geist"] = {
1266679,
1266688,
},
["Prop Hunt - Quest Choice - Spellbreaker"] = {
1266689,
},
["Sonnenbrunnenei"] = {
1266695,
1266798,
1266807,
},
["[DNT] 11.2.7 Housing - Sound Squisher - Game Object - RTPC Aura"] = {
1266699,
1277476,
1282270,
},
["Alnverschmähte Manifestation"] = {
1266701,
},
["12.0 Delves - TwilightsBlade02 - V02 - Lever: Despawn Invis Wall (Hufton)"] = {
1266705,
},
["Verzauberte Tutorialattrappe gefunden"] = {
1266707,
},
["Verzauberte Tutorialattrappe"] = {
1266708,
},
["Furchterfüllte Ritualmaske"] = {
1266710,
},
["Spion der Zwielichtklinge"] = {
1266712,
},
["Gespiegeltes Verwunden"] = {
1266713,
1271955,
1282791,
},
["Stilles Refugium"] = {
1266719,
1266720,
},
["Klarer Himmel"] = {
1266721,
},
["Stilles Fegen"] = {
1266733,
},
["Zurück in den Warteraum (Bewegungsunfähigkeitseffekt)"] = {
1266737,
},
["Belebende Klarheit"] = {
1266748,
},
["[DNT] Carry Box"] = {
1266750,
},
["Magie bannen"] = {
1266751,
1266757,
},
["Glückwunsch"] = {
1266755,
},
["Lied"] = {
1266760,
},
["Melancholie"] = {
1266761,
},
["Geistig erschöpft"] = {
1266775,
},
["Leerenbilder"] = {
1266776,
},
["Equip Glaive - Leona as Trainer [DNT]"] = {
1266788,
},
["Durch die Teufelsranken"] = {
1266799,
},
["Alzzins Frevel"] = {
1266803,
},
["Teufelsfrucht"] = {
1266805,
},
["RP Chat Bubble on Liadrin [DNT]"] = {
1266813,
},
["Dem Tod zum Trotz"] = {
1266818,
},
["Bestattungserstattung"] = {
1266819,
},
["Sammeln des Lichts"] = {
1266820,
1296952,
},
["Blasenaal mit Eber"] = {
1266826,
},
["Chisel Work [DNT]"] = {
1266829,
},
["Leerenlichtinfusion"] = {
1266839,
},
["Untergang beschleunigen"] = {
1266843,
1266844,
},
["Decrease Blessing by 5 [DNT]"] = {
1266863,
},
["Unruhiges Öffnen..."] = {
1266864,
1266867,
},
["Überwältigende Schatten"] = {
1266883,
},
["Schätze wegbringen"] = {
1266895,
},
["[DNT] Harmony"] = {
1266949,
},
["[DNT] Discord"] = {
1266950,
},
["[DNT] Cheat"] = {
1266951,
},
["[DNT] Begin"] = {
1266952,
},
["[DNT] Next"] = {
1266953,
1266954,
},
["Kritischer Segen"] = {
1266965,
},
["[DNT] Secret"] = {
1266968,
},
["Gabe der Macht"] = {
1279753,
},
["Arkaner Abschuss"] = {
1266981,
},
["Geisterhafter Schrei"] = {
1266989,
},
["Gerettete Salve"] = {
1266994,
1266996,
1266999,
},
["Berstende Tentakel"] = {
1267001,
1267013,
},
["[DNT] Razorgrin Hop"] = {
1267006,
},
["Potion Tray [DNT]"] = {
1267015,
},
["Totem der Sturmflut"] = {
1267016,
1267089,
1267093,
1267120,
},
["Decimus' Segen"] = {
1267017,
},
["[DNT] Bonus Larg Material"] = {
1267022,
},
["[DNT] Necro Buff Visible"] = {
1267023,
},
["[DNT] Abandon Vehicle - Self"] = {
1267025,
},
["Ruf des Hains"] = {
1267029,
},
["Gabe der Vitalität"] = {
1279750,
},
["[DNT] Large traveler trigger controller"] = {
1267037,
},
["Gabe der Seelenstärke"] = {
1279751,
},
["Blutroter Segen"] = {
1267041,
},
["Conditional Emote - Wind Channel [DNT]"] = {
1267054,
},
["Segen der Schildwache"] = {
1267055,
1267063,
1268669,
},
["[DNT] Health Bar Aura A"] = {
1267083,
},
["[DNT] Health Bar Aura A, Stack Decrease"] = {
1267092,
},
["Fackel entzünden"] = {
1267094,
1267095,
},
["[DNT] Health Bar Aura B"] = {
1267101,
},
["[DNT] Health Bar Aura B, Stack Decrease"] = {
1267102,
},
["Braunes Farbstoffpigment"] = {
1267108,
1269235,
},
["Conditional Emote - Loot [DNT]"] = {
1267116,
},
["Atem von Jan'alai"] = {
1267123,
1273040,
1275804,
1288314,
},
["Außergewöhnlich großer Parasit"] = {
1267125,
},
["Uplift Spirit - Ping Whirlwind [DNT]"] = {
1267128,
},
["Geist erheben"] = {
1267129,
},
["Erhebender Geist"] = {
1267131,
},
["Suppression [DNT]"] = {
1267132,
},
["Verdammnisschmettern"] = {
1267136,
1267137,
1267138,
},
["Uplifted Spirit Name Override [DNT]"] = {
1267144,
},
["Uplifting Spirit Jump to Dest [DNT]"] = {
1267147,
},
["[DNT] Teleporting"] = {
1267148,
1267153,
},
["Geparkt"] = {
1267149,
},
["[DNT] Summon Bunny"] = {
1267150,
},
["PLACEHOLDER"] = {
1267157,
},
["Nekrotische Hiebe"] = {
1267161,
},
["Sporenblüte"] = {
1267162,
1267173,
1267185,
1267188,
1267197,
1267223,
1269271,
1270086,
1270089,
1277383,
1286094,
1286097,
1286318,
1286320,
},
["[DNT] Dissolve In/Out"] = {
1267175,
1285199,
},
["Event Push + Visual [DNT]"] = {
1267177,
},
["[dnt] A Voice Inside: Voidcaster Ping Cosmo Corpses"] = {
1267179,
},
["Toxisches Stilett"] = {
1267182,
},
["[DNT] Randomizer: Set 3 DataElements"] = {
1267187,
},
["[DNT]Shock cosmic Anim"] = {
1267190,
},
["Toben der Leerenklaue"] = {
1267191,
1267196,
},
["Ruhm der Vorhut"] = {
1267203,
1267211,
1267215,
1307639,
},
["Angriff von oben"] = {
1267206,
},
["Uplifted Spirit Apply Area Trigger [DNT]"] = {
1267214,
},
["Gefahrensinn"] = {
1267220,
},
["Schattenhiebe"] = {
1267225,
1267227,
},
["[DNT]Shark eat the murloc"] = {
1267310,
},
["Gespiegelte Schläge"] = {
1267744,
},
["Stärkere Versuchung"] = {
1268058,
},
["Clear all Tasks [DNT]"] = {
1268366,
},
["Increase Blessing by 10 [DNT]"] = {
1268404,
},
["Schwarzes Farbstoffpigment"] = {
1268662,
1269228,
},
["Wütende Erneuerung"] = {
1268663,
},
["Pigmentprojektor"] = {
1268664,
1268675,
1268683,
},
["[DNT] Locked"] = {
1268665,
},
["Potentes Pigmentpreschen"] = {
1268668,
},
["Strahlenkranz der Schildwache"] = {
1268672,
},
["[DNT] Collision Sphere"] = {
1268676,
},
["Verhüllter Segen"] = {
1268677,
1268680,
1268681,
1268682,
},
["[DNT] Wagon Seats"] = {
1268685,
},
["[DNT] Decay Ent Cosmetic Belch"] = {
1268692,
1268694,
},
["[DNT] Double Charge Template"] = {
1268697,
1268714,
1268744,
1269080,
},
["Alnmottensturm"] = {
1268699,
1268898,
1268933,
1268986,
1269338,
1279971,
1279972,
1283713,
1283717,
1283993,
},
["Zul'jarras Unterstützung"] = {
1268700,
},
["[DNT][No Visual]Check all adds die or not"] = {
1268701,
},
["Meisterhafter Ruf"] = {
1268705,
},
["[DNT] Enter Public Transit vehicle"] = {
1268706,
},
["Diabolische Augen"] = {
1268709,
},
["Tödliche Blicke"] = {
1268713,
},
["Geistige Augen"] = {
1268716,
},
["[DNT] Cosmetic Rutaani BREATH Beam Channel"] = {
1268727,
},
["Task Complete - TT01 [DNT]"] = {
1268747,
},
["Unsicher"] = {
1268749,
},
["Soul Power Begins to Accumulate [DNT]"] = {
1268752,
},
["Spirit Explosion and Projectile Send [DNT]"] = {
1268760,
},
["Weißes Farbstoffpigment"] = {
1268770,
1269227,
},
["[DNT] The Pale Eye VFX"] = {
1268771,
},
["Schemengebunden"] = {
1268772,
},
["Taschenpilzsprungplattform"] = {
1268782,
},
["[DNT] Void Supplies Cosmetic"] = {
1268783,
},
["Stärkekanalisierung"] = {
1268784,
},
["Elixier des Kaisers"] = {
1268807,
},
["[DNT] Prop Hunt - Barker Transform - Chair"] = {
1268811,
},
["[dnt] Void Precast and Missiles"] = {
1268814,
},
["Neblige Vereinigung"] = {
1268817,
},
["[dnt] 12.0 Z4 - Local 07 - Q03 - Periodic Missiles"] = {
1268820,
},
["(DNT) World Quests and Capstones"] = {
1268823,
},
["Skywall [DNT]"] = {
1268824,
},
["Eredar-Anpassung"] = {
1268825,
},
["Verbündete Völker"] = {
1268829,
},
["(DNT) Arcantina"] = {
1268830,
},
["Ballista Visual (DNT)"] = {
1268833,
},
["(DNT) Housing"] = {
1268834,
},
["[DNT] Destroy Weapon Cosmetic"] = {
1268836,
},
["Heimlicht-Armillarsphäre sammeln"] = {
1268846,
},
["[DNT] Destroy PortalCosmetic"] = {
1268869,
},
["[DNT] Trigger Blocker"] = {
1268872,
},
["[DNT] Precast Initiated Post-Cast Idle"] = {
1268874,
},
["[DNT] Memory 01 Active"] = {
1268878,
},
["[DNT] Kill Credit - Recharging Totem"] = {
1268882,
},
["Manifestierte Habsucht"] = {
1268884,
},
["KCP: Collect Tools [DNT]"] = {
1268888,
},
["Geteiltes Gefäß"] = {
1268889,
},
["Witterung der Leere"] = {
1268891,
},
["KCP: Collect Spare Wood [DNT]"] = {
1268893,
},
["Vorräte wegziehen"] = {
1268895,
1268923,
},
["[DNT] Kill Credit - Conversation"] = {
1268899,
},
["[DNT] Cosmetic Flamethrower Ready"] = {
1268910,
},
["[DNT] Memory 02 Active"] = {
1268912,
},
["[DNT] Memory 03 Active"] = {
1268914,
},
["[DNT] Memory 04 Active"] = {
1268915,
},
["Leerenpylon"] = {
1268928,
},
["Kosmisches Kreischen"] = {
1270341,
},
["Vorratsziehen abgeschlossen"] = {
1268962,
},
["[DNT] Summon Dancer"] = {
1268966,
1268967,
},
["[DNT] Hide Helm"] = {
1268980,
1268981,
},
["Blaues Farbstoffpigment"] = {
1268984,
1269226,
},
["Grünes Farbstoffpigment"] = {
1268985,
1269230,
},
["Gelbes Farbstoffpigment"] = {
1268989,
1269234,
},
["Orangefarbenes Farbstoffpigment"] = {
1268993,
1269233,
},
["Rotes Farbstoffpigment"] = {
1268998,
1269229,
},
["Türkises Farbstoffpigment"] = {
1268999,
1269232,
},
["[DNT] Egg Aura"] = {
1269000,
},
["[DNT] Kill Credit to Pilot"] = {
1269004,
},
["Zur Insel der Fangzähne reiten"] = {
1269005,
1269051,
1269053,
1269065,
},
["[DNT] Put up the tent"] = {
1269006,
},
["Die Flammen betreten"] = {
1269007,
},
["Junge hervorbringen"] = {
1269038,
1269040,
},
["Herzhafter Eintopf der Blutfratzen"] = {
1269056,
1269118,
},
["Lila Farbstoffpigment"] = {
1269057,
1269231,
},
["[DNT] Glow FX"] = {
1269068,
},
["Segen einer zweiten Chance"] = {
1269069,
1269073,
1269074,
1269291,
},
["[DNT] Village Aura"] = {
1269070,
},
["Decrease Blessing by 10 [DNT]"] = {
1269077,
},
["[DNT] Bombing Jelly Ping"] = {
1269082,
},
["[DNT] Bombing Jellyfish Death"] = {
1269084,
},
["[DNT] Double Charge Generic"] = {
1269113,
},
["[DNT] Notes Aura"] = {
1269116,
},
["Blaues Wasser, blauer Himmel"] = {
1275730,
},
["[dnt] Boss holds elves in stun during combat"] = {
1269122,
},
["[DNT] Metal Orbit"] = {
1269130,
},
["[DNT] Teleport to Fall-Return"] = {
1269134,
},
["[DNT] Highlight Aura | Quest 93668 - Obj 467126"] = {
1269153,
},
["[dnt] Void Strangles Boss Elves"] = {
1269154,
},
["[dnt] Missiles from targets"] = {
1269156,
},
["[dnt] Elves self-cast combat stun"] = {
1269165,
},
["[DNT] Prop Hunt - Barker Transform - Chest"] = {
1269176,
},
["[DNT] Prop Hunt - Barker Transform - Brazier"] = {
1269180,
},
["[DNT] Prop Hunt - Barker Transform - Easel"] = {
1269182,
},
["[DNT] Prop Hunt - Barker Transform - Harp"] = {
1269184,
},
["Unverwandelt"] = {
1269186,
},
["[DNT] Prop Hunt - Barker Transform - Stool"] = {
1269189,
},
["[DNT] Loa Blessing - Player Choice - ALPHA"] = {
1269191,
},
["[DNT] Prop Hunt - Barker Transform - Planter [Floating Green]"] = {
1269194,
},
["[DNT] Cancel Egg Aura"] = {
1269195,
},
["Necro Burst [DNT]"] = {
1269197,
},
["[DNT] Prop Hunt - Barker Transform - Bench"] = {
1269198,
},
["[DNT] Shadow Portal"] = {
1269206,
},
["Quest Campaign Turn in Bang"] = {
1269208,
},
["[DNT] Shadow Portal - State"] = {
1269213,
},
["Wurzelbalsam"] = {
1269219,
},
["AI Brain - Twilights Blade - Spell Visual: ChannelCastDirected [both hands] (Hufton)"] = {
1269269,
},
["Teufelsschritte"] = {
1269276,
},
["Eine nagende Leere der Neugier"] = {
1269281,
1269994,
},
["[DNT] In Proximity Trigger"] = {
1269288,
},
["PH: Prop Hunt - Battlefield - 2 players (1v1)"] = {
1269292,
},
["[DNT] Light Orb"] = {
1269303,
},
["Meister der Kriegsführung"] = {
1269306,
1269307,
1269314,
1269391,
1269394,
},
["Opfer wiederbeleben"] = {
1269317,
1269318,
1269319,
},
["[DNT] Glow"] = {
1269329,
},
["Anim Replacement - New Drunk (No Run)"] = {
1269348,
},
["Schläfrige Alraune"] = {
1300722,
},
["Zul'jans Schutz"] = {
1269357,
},
["[DNT] Cancel Flamethrower Aura"] = {
1269363,
},
["Archmage Lan'dalock Random Emote - Laugh [DNT]"] = {
1269370,
},
["Archmage Lan'dalock Random Emote - No [DNT]"] = {
1269371,
},
["Archmage Lan'dalock Random Emote - Point [DNT]"] = {
1269372,
},
["Archmage Lan'dalock Random Emote - Question [DNT]"] = {
1269373,
},
["Archmage Lan'dalock Random Emote - Talk [DNT]"] = {
1269374,
},
["Archmage Lan'dalock Random Emote - Yes [DNT]"] = {
1269375,
},
["Geist des Jägers"] = {
1269377,
},
["Tempelende"] = {
1269390,
},
["[DNT] Tutorial Seeker Statue with Quest Highlight"] = {
1269392,
},
["[DNT]Blood Pool Visual Aura"] = {
1269393,
},
["Set Flag [DNT]"] = {
1269400,
1327854,
},
["[DNT] Zul'jan at Temple"] = {
1269402,
},
["Unset Flag [DNT]"] = {
1269403,
1285758,
},
["Nekromantisches Verhör"] = {
1279241,
1300856,
},
["Hartnäckigkeit der Shul'ka"] = {
1269409,
},
["Macht der Sonnenbrunnenoffensive"] = {
1269410,
},
["[DNT] Paladin healing effort"] = {
1269414,
},
["Leerenelite beschwören"] = {
1269415,
},
["[DNT]Boss 3 Caster LT RP Spell"] = {
1269418,
},
["[DNT] Passenger Count"] = {
1269421,
},
["[DNT] Lower Passenger Count"] = {
1269422,
},
["[DNT] Accepting Passengers at Stop"] = {
1269423,
},
["[DNT] Head Empty"] = {
1269424,
1319195,
},
["[DNT] Reached Stop Ping"] = {
1269425,
},
["Einstich des Reißzahns"] = {
1269430,
1279582,
1279799,
1280045,
1287459,
1287637,
},
["[DNT] I'm Busy (Manual Cancel)"] = {
1269431,
},
["[DNT] Liadrin Departs"] = {
1269432,
},
["Kürzliche Nekromantie"] = {
1269435,
},
["[DNT] Recently Traveled"] = {
1269437,
},
["Ping Dead Hexxer [DNT]"] = {
1269438,
},
["Interrogate Hexxer A [DNT]"] = {
1269439,
},
["[DNT] Akil'zon complete"] = {
1269440,
},
["KC: Hexxer Interrogated [DNT]"] = {
1269441,
},
["Plötzlicher Verrat"] = {
1269442,
},
["Würgende Wurzeln"] = {
1269443,
},
["Interrogate Hexxer B [DNT]"] = {
1269444,
},
["Interrogate Hexxer C [DNT]"] = {
1269445,
},
["[DNT] Jan'alai complete"] = {
1269446,
},
["[DNT] Tent is Up"] = {
1269448,
},
["[DNT] Take down the tent"] = {
1269449,
},
["[DNT] Stop It"] = {
1269461,
},
["[DNT] Cancel Tokka  Aura"] = {
1269463,
},
["Grandiose Schnur des Anglers von Midnight"] = {
1269475,
},
["[DNT] Wagon Bot Aura (Razorwind Shores)"] = {
1269481,
},
["Kanalisierung: 'Nekrostrahl' auf Ziel"] = {
1269482,
},
["Cleanup After Cutscene EKK ZAK [DNT]"] = {
1269483,
},
["Play Scene EKK ZAK [DNT]"] = {
1269484,
},
["Post Teleport Actions [DNT]"] = {
1269490,
},
["KCP: Rootway Taken [DNT]"] = {
1269493,
1284457,
},
["Donnerfelstotem"] = {
1269495,
},
["Kristallkronleuchter der Draenei"] = {
1269496,
},
["Scheuchtotem des Schneewehenstamms"] = {
1269499,
},
["Schwebelampe der Kyrianer"] = {
1269502,
},
["Maldraxxische Runentafel"] = {
1269504,
},
["Gilnearischer grüner Trank"] = {
1269506,
},
["[DNT] Malignant Portal"] = {
1269511,
1269513,
1269514,
1269515,
},
["Ruf der verlorenen Seelen"] = {
1269512,
},
["Riesige Eiskältefalle"] = {
1269520,
},
["Gilnearische Karte"] = {
1269534,
},
["Gilnearischer Briefkasten"] = {
1269540,
},
["Esuritus"] = {
1269547,
},
["Geschupptes Zwielichtmosaik"] = {
1269550,
},
["Mahlen von Midnight"] = {
1269575,
},
["Dragonflight Timewalking Marker"] = {
1269594,
},
["Portal to Nagrand [DNT]"] = {
1269601,
},
["[DNT] Return Fixup"] = {
1269606,
},
["Send Q03 RP Event (DNT)"] = {
1269610,
},
["Wilder Wächter"] = {
1269614,
1269616,
1269617,
1269619,
1269658,
1270277,
},
["[DNT] Talking Head: ZA Scenario C2 S4"] = {
1269626,
},
["[DNT] 12FX Void Beam, Cosmic -> STATE_OMNI - Beam (MDE)"] = {
1269635,
1284416,
},
["Push Event [DNT]"] = {
1269644,
1269665,
1269666,
1269667,
},
["Ritualtrank"] = {
1269646,
},
["Ping Boars [DNT]"] = {
1269672,
},
["Personal Phase - Cleanup [DNT]"] = {
1269688,
},
["[DNT] Charter Signature Credit"] = {
1269717,
},
["Leylinienquelle"] = {
1269766,
},
["Verbindung drehen"] = {
1269769,
},
["AI Brain - Time To Go Home (DNT)"] = {
1269771,
1297428,
},
["Apply Key Trigger [DNT]"] = {
1269822,
},
["Hervorspringender Schrecken"] = {
1269867,
1269870,
},
["[DNT] Material Creation - Health"] = {
1269880,
1269882,
1269883,
1269884,
1292124,
1292131,
},
["Diabolischer Blick"] = {
1269885,
1269886,
1269892,
},
["[DNT] Z1 Quest Complete"] = {
1269887,
},
["[DNT] Z2 Quest Complete"] = {
1269888,
},
["[DNT] Z3 Quest Complete"] = {
1269890,
},
["[DNT] Z4 Quest Complete"] = {
1269891,
},
["[DNT] Push"] = {
1269893,
},
["[DNT] Abyss Angler - Quest Complete"] = {
1269894,
},
["[DNT] Experience"] = {
1269928,
1318067,
},
["Anomalienmarkierung"] = {
1269939,
},
["Wind Channel [DNT]"] = {
1269946,
},
["[DNT] Creature - Self Ping"] = {
1269950,
},
["Beschwörungszauber für Tehd"] = {
1269954,
},
["Anpassung: Dunkler Waldläufer"] = {
1270347,
},
["Farbschlitzer des Mythenmachers"] = {
1269961,
},
["Akil'zon bläst"] = {
1269969,
},
["[DNT] Dance Region 01"] = {
1269970,
},
["[DNT] Achievement: Blood Elf Transmog"] = {
1269971,
},
["Knochenbrücke"] = {
1269980,
1270093,
},
["[DNT] Dance Region 03"] = {
1270010,
},
["Griff des Kosmos"] = {
1270013,
},
["Dispelled Anomaly [DNT]"] = {
1270043,
},
["Die Barriere senkt sich herab"] = {
1270063,
},
["12.0 Petalwing - Perch"] = {
1270074,
},
["Enthüllende Schockwelle"] = {
1270088,
},
["Umbrics langsamer Fall"] = {
1270095,
},
["Liadrins Unterstützung"] = {
1270096,
1270097,
},
["Wunschmünzen"] = {
1270101,
1270103,
},
["Portal in die Gefahr"] = {
1270126,
},
["Instabiler arkaner Funke"] = {
1270166,
1285713,
},
["Schickes Kleid"] = {
1270171,
},
["Clear and Finish Quest (DNT)"] = {
1270172,
},
["Vorliebe für Azeroth"] = {
1270181,
},
["Abschluss für Tehd und Marius"] = {
1270192,
},
["Zier des Kaldoreibeschützers"] = {
1270193,
},
["Quest: Schlächteranhöhe"] = {
1270194,
},
["Mittleren quadratischen Raum hinzufügen"] = {
1270196,
},
["Großen achteckigen Raum hinzufügen"] = {
1270198,
},
["[DNT] Decorating - Disable All the Things - Fixture Editor"] = {
1270200,
},
["(DNT) Saltheril's Soiree"] = {
1270204,
},
["(DNT) Abundance"] = {
1270207,
},
["(DNT) Legends of the Haranir"] = {
1270208,
},
["(DNT) Stormarion Assault"] = {
1270209,
},
["AI Brain - Kobolds - NPCs Interact - Ad on Aura: Talk and Talk (Hufton)"] = {
1270234,
},
["[DNT] Charging Pylon"] = {
1270240,
},
["Wilder Einstich"] = {
1270248,
},
["[DNT] Pylon Missle"] = {
1270256,
},
["AI Brain - Generic - NPCs Interact: Set Partner Variable + EmoteTalk (Hufton)"] = {
1270259,
},
["Verkrüppelnde Lähmung"] = {
1270264,
},
["AI Brain - Generic - NPCs Interact: Initiator Behavior (Hufton)"] = {
1270266,
},
["Cosmetic - Haranir - WABarrelWalk Carry - 11WE_WILDELVES_STORAGE_SACK05 [DNT]"] = {
1270271,
},
["Nachstellung"] = {
1270273,
1286127,
1286323,
1287420,
1287471,
},
["Augenschlitzen"] = {
1270276,
},
["[DNT] Harandir Ghost Effect - Friendly"] = {
1270280,
},
["Tote wiederbeleben"] = {
1270281,
1270282,
1270283,
},
["Cosmic Void Shell [DNT]"] = {
1270288,
},
["Abundance test - aura"] = {
1270289,
},
["Leerenspaltung"] = {
1270290,
},
["Rückgewinnungsgerät"] = {
1270298,
},
["Void Clone Despawn [DNT]"] = {
1270303,
},
["(DNT) Delves"] = {
1270307,
},
["(DNT) Prey"] = {
1270308,
},
["Erbe der Wandernden Insel"] = {
1270310,
},
["Kleine Illusion der Münzen"] = {
1270333,
},
["Gewand des Champions der Verlassenen"] = {
1270348,
},
["Instinktive Verzauberungen"] = {
1270350,
},
["Erbe der Dunkelspeere"] = {
1270355,
},
["Versiegelnde Kugel"] = {
1270357,
1270391,
1270392,
1270393,
},
["[DNT] Send Event Hannan Flies"] = {
1270379,
},
["Unterbrechendes Ozon"] = {
1270398,
},
["Summon Riverscale [DNT]"] = {
1270399,
1270402,
},
["[DNT] Summon Holy Creep Area Trigger"] = {
1270404,
},
["[DNT] Summon Holy Creep Area Triggers"] = {
1270405,
},
["Unvergleichliche Klinge"] = {
1270413,
1270414,
1270416,
},
["Leonas Leeren\"tinte\"sammlung"] = {
1270423,
},
["Leerenvitaesammlung"] = {
1270424,
},
["12.0 Z3 - REUSE [DNT]"] = {
1270425,
},
["[DNT] Transition with Conv"] = {
1270437,
1270527,
1270558,
1271893,
},
["Ungezügelter Zorn"] = {
1270444,
1270448,
1270449,
1270476,
},
["Einfluss der Ahnen"] = {
1270446,
},
["Windsprecher"] = {
1270447,
},
["Mystisches Wissen"] = {
1270450,
1270453,
},
["[DNT]Ball Duration Visual Aura"] = {
1270458,
},
["Mystische Kohlenpfanne des Dunkelmeisters"] = {
1270459,
},
["AI Brain - Nerubians - Spell Visual: ChannelCastDirected (Hufton)"] = {
1270472,
},
["[DNT] Akil'zon Name Change - If Player Hasn't complete Quest"] = {
1270477,
},
["Allerstärkster Trank"] = {
1270480,
},
["[DNT]Schedule Counter"] = {
1270485,
},
["Harvested Already! [DNT]"] = {
1270486,
},
["AI Brain - Nerubians - NPCs Interact - Ad on Aura: Talk and Talk (Hufton)"] = {
1270488,
},
["Cosmetic - Haranir - CrateHold Upper Body Carry - 11WE_WildElves_Cooking_Bucket01 [DNT]"] = {
1270489,
},
["[DNT] Ping Steward - Guardian Version"] = {
1270495,
},
["[DNT] Override Spell 1"] = {
1270499,
1270508,
},
["[DNT] Override Spell 2"] = {
1270500,
},
["[DNT] Override Spell 3"] = {
1270501,
},
["[DNT] Override Spell 4"] = {
1270502,
},
["[DNT] Override Spell 5"] = {
1270503,
},
["[DNT] Override Spell 6"] = {
1270504,
},
["Alchemistische Reaktion"] = {
1270506,
},
["[DNT] Spell Override Test"] = {
1270507,
},
["Geist anflehen"] = {
1270510,
},
["Rachsüchtiger Schatten"] = {
1270541,
1270542,
},
["Tribut platzieren"] = {
1270545,
},
["Ping Cauldron Bunny [DNT]"] = {
1270549,
},
["Eintopfexplosion"] = {
1270555,
},
["Rachsüchtiges Brandmal"] = {
1270588,
},
["[DNT] Prop Hunt - Match Quest - Warboard"] = {
1270570,
},
["Post Quest [DNT]"] = {
1270581,
},
["Zügellosigkeit"] = {
1270586,
},
["Increase Blessing by 3 [DNT]"] = {
1270587,
},
["Conversation: Finished [DNT]"] = {
1270589,
},
["[DNT] Transition Conv Only"] = {
1270591,
},
["Geduldiger Hüter"] = {
1270592,
},
["KCtP: Tribute Placed [DNT]"] = {
1270594,
},
["[DNT] Give Quest"] = {
1270595,
1270597,
1270598,
1270661,
1270666,
1270667,
},
["Ping Cauldron Ghosts [DNT]"] = {
1270599,
},
["Beruhigender Tee"] = {
1270621,
},
["[DNT] House Denied Repeat Suppression"] = {
1270622,
},
["Spiegel tragen"] = {
1270637,
1270639,
1270640,
},
["Teufelsschmuggelware"] = {
1270638,
},
["Nachfrage: Fische abgeben"] = {
1270649,
},
["AI Brain - Nerubians - Spell Visual: ChannelCastDirected, Right Hand (Hufton)"] = {
1270654,
},
["Fische abgeben"] = {
1270655,
},
["12.0.5 Event - Prop Hunt - Tagged Hider - Prev"] = {
1270662,
},
["12.0.5 Event - Prop Hunt - Tagged Hider - Next"] = {
1270663,
},
["Spiegelglanz"] = {
1270665,
},
["Käfigunterdrückung"] = {
1270668,
},
["[DNT] PvP Match Participation"] = {
1270679,
},
["12.0.5 Event - Prop Hunt - Tagged Hider - Exit"] = {
1270682,
},
["Passagier 1 töten"] = {
1270687,
},
["GENERIC - Adding a Curio to your collection"] = {
1270688,
},
["Conversation: Riverscale [DNT]"] = {
1270694,
},
["[DNT] Talent Tree - Create Trait Config"] = {
1270696,
},
["Missgestaltete Barriere"] = {
1270697,
},
["Curse Surge - Immunity Aura Cancelled [DNT]"] = {
1270700,
1270775,
},
["Blutschattens Habsucht"] = {
1270701,
},
["Rasche Vollstreckung"] = {
1270710,
1270843,
1270846,
},
["Brustharnisch erschaffen"] = {
1270715,
},
["Brutale Euphorie"] = {
1270717,
1270731,
},
["Tödlicher Fokus"] = {
1270718,
},
["[DNT] Prop Hunt - Match Quest - Warboard 2"] = {
1270726,
},
["Spiegel fallen lassen"] = {
1270732,
},
["Kosmischer Griff"] = {
1270735,
1271457,
1271470,
1271471,
},
["Gestohlenes Schlüssel"] = {
1270736,
},
["Vorgeschobene Stellungen"] = {
1270737,
},
["{DNT} cancel stolen key"] = {
1270738,
},
["Verteidigungsnetzwerk"] = {
1270741,
},
["Schwingen der Leere"] = {
1270742,
},
["Giftiges Formen"] = {
1270743,
1290345,
},
["Beutejagd: Schwierigkeitsgrad 'Schwer'"] = {
1270744,
},
["Beutejagd: Schwierigkeitsgrad 'Alptraum'"] = {
1270745,
},
["Betäubendes Heulen"] = {
1270764,
},
["Astalors List"] = {
1270768,
},
["Schild des Befehls"] = {
1270776,
},
["[dnt] Void UseStanding"] = {
1270787,
},
["[DNT] Misplaced Unit Despawn Timer (1 min)"] = {
1270792,
},
["[DNT] In Turn-in Area"] = {
1270793,
},
["Schattennexus"] = {
1270801,
1270806,
1270807,
1276086,
1276092,
},
["[DNT] Research Console Quest Currency"] = {
1270815,
1270816,
1283085,
},
["Void Ink Collection [DNT]"] = {
1270817,
1271062,
},
["[DNT] Cosmetic - Void Explosion Self"] = {
1270821,
},
["Verbesserter Zauberraub"] = {
1270827,
},
["Intercession Player Check [DNT]"] = {
1270831,
},
["Zeitplan ausschalten"] = {
1270833,
},
["Gut beleuchtete Couch des Inkontinental"] = {
1270836,
},
["Zeitplan Phase 1"] = {
1270837,
},
["[DNT] Incapacitate Jaz'di"] = {
1270838,
},
["Runden Tageslichtraum hinzufügen"] = {
1270839,
},
["[DNT] Magnetic Re-pull Cooldown"] = {
1270844,
},
["Manazusammenfluss"] = {
1270845,
},
["Verbessertes Fluch aufheben"] = {
1270847,
},
["Gefühle"] = {
1270849,
},
["[DNT] Consecutive Bounce Count"] = {
1270864,
},
["Festgehaltene Gedanken"] = {
1270872,
},
["Silberbund trifft in Silbermond ein"] = {
1270874,
1270880,
},
["Widerwilliger Soldat"] = {
1270876,
},
["12.0.5 Event - Prop Hunt - Achievements - Tag as Class - Spellbreaker"] = {
1270877,
},
["Midnight: Endstation (Saison 1)"] = {
1270883,
},
["Gift ausscheiden"] = {
1270885,
},
["Kollabierende Konvergenz"] = {
1270908,
},
["Giftberauscht"] = {
1311121,
1311122,
},
["Relic 04 - The Echoless Flame located - Cave Entrance POI Marker Controller [DNT]"] = {
1270897,
},
["Ewigwährende Jagd"] = {
1270898,
1270900,
1270901,
1271092,
},
["Ziehüberprüfung"] = {
1270902,
},
["Decrease Blessing by 10 - Self-Resurrect [DNT]"] = {
1270909,
},
["Silberbund Start"] = {
1270911,
},
["Dak'zors Hilfe"] = {
1270917,
1270920,
},
["[DNT]Ignition"] = {
1270919,
},
["Portal zur Arena der Leerennarbe"] = {
1270939,
},
["Boundary Exlcusion [DNT]"] = {
1270945,
},
["AI Brain - Generic - Spell Visual: Scavenge w/ EmoteWork (Hufton)"] = {
1270955,
},
["AI Brain - Generic - Spell Visual: Scavenge w/ Cannibalize (Hufton)"] = {
1270956,
},
["Leerepostenverteidigung"] = {
1270959,
},
["Relic 04 - Containment Ward Beam from Bunny [DNT]"] = {
1270960,
},
["Waffe abliefern"] = {
1270962,
1270963,
1270964,
1270965,
},
["[DNT] Dragon Pillar Spawn"] = {
1270972,
},
["Q04A Collect Complete - Q04B Not Complete"] = {
1270973,
},
["Teleport and Kill Credit [DNT]"] = {
1270974,
1270988,
},
["Sonnenfeuerzierrat"] = {
1270977,
},
["Zwielichtkonvergenz"] = {
1270980,
1270981,
1270982,
},
["Sonnenfeuerkühnheit"] = {
1270985,
1285051,
},
["Selbst anpingen für Q04A Aktionsoptionen"] = {
1270989,
},
["Projektion der Ren'dorei"] = {
1271986,
},
["Q04A Collect Complete - Q04B Complete or Ready to Turn In"] = {
1270991,
},
["Stellung halten!"] = {
1270994,
},
["Selbst anpingen für Q04B Aktionsoptionen"] = {
1270996,
},
["Q04B Collect Complete - Q04A Complete or Ready to Turn In"] = {
1270997,
},
["Q04B Collect Complete - Q04A Not Complete"] = {
1270999,
},
["Leylinienfokussierer erschaffen"] = {
1271005,
1271021,
},
["Relic 04 - Containment Ward Beam from Morta'ka Clone [DNT]"] = {
1271006,
},
["[DNT] Voidwalker Transform VFX"] = {
1271015,
},
["Gesuch nach Errettung"] = {
1271016,
},
["[DNT] Player Immune"] = {
1271018,
},
["[DNT] Player Immune Ends"] = {
1271022,
},
["Plagergestalt verlassen"] = {
1271027,
},
["Hakkar beginnen - Verzögerung"] = {
1271056,
},
["Hakkar beginnen"] = {
1271057,
1271058,
},
["AI Brain - Lightbloom - AIBehavior - Category: Rest (Hufton)"] = {
1271064,
},
["Netherstorm Endeavor [DNT]"] = {
1271068,
},
["Niffen Endeavor [DNT]"] = {
1271069,
},
["Göttliche Überladung"] = {
1271077,
},
["Explosiver Knall"] = {
1271083,
},
["Leereninfusion 1"] = {
1271082,
},
["Leereninfusion 2"] = {
1271085,
},
["Gefangen?"] = {
1271086,
},
["Leereninfusion 3"] = {
1271087,
},
["Leereninfusion 4"] = {
1271088,
},
["[DNT] Catchable Fish - Invis Aura"] = {
1271089,
},
["Mahlklauen"] = {
1271099,
},
["Entkräftendes Brüllen"] = {
1271101,
},
["Meditativer Fokus"] = {
1271105,
},
["[DNT] Quest Boss Kill Credit to Taplist"] = {
1271109,
},
["Ich kann das allein (sagenumwoben): Nullaeus"] = {
1271114,
1284796,
},
["Winziges Brüllen"] = {
1271121,
},
["[DNT] Cancel Auras - Fish Caught"] = {
1271139,
},
["Ermächtigter Augenstrahl"] = {
1271144,
},
["Leerenbetäubung"] = {
1271169,
},
["Verdunkeltes Auftauchen"] = {
1271172,
1271202,
1271208,
},
["Erscheinen des leerenverschmolzenen Wüters"] = {
1271184,
},
["Leerenverschmolzener Wüter"] = {
1271189,
},
["Leerenverschlinger"] = {
1271194,
},
["[DNT] Chasing Kill Thief"] = {
1271203,
1271204,
},
["[DNT] Create Hawkstrider"] = {
1271212,
},
["Defekter Energiegenerator"] = {
1271231,
},
["Fehlerhaftes Schildmodul"] = {
1271237,
},
["Defekte Reparatureinheit"] = {
1271240,
},
["Erfolg beginnen"] = {
1271242,
},
["Mächtiger Rückstoß"] = {
1271260,
},
["Halbschattenschwelle"] = {
1271261,
},
["[DNT] Teleport to Facing"] = {
1271263,
},
["Schnellverwandlung: Schaf"] = {
1271265,
},
["Frage stellen verzögert"] = {
1271267,
},
["Hungrige Suche"] = {
1271283,
1291444,
1291458,
},
["Reaktion: Priester"] = {
1271284,
},
["Generic  Response"] = {
1271285,
},
["Reaktion: Hexenmeister + Dämonenjäger"] = {
1271287,
},
["[DNT] Unlearn"] = {
1271292,
},
["AI Brain - Generic - Spell Visual: Scavenge w/ EmoteEat (Hufton)"] = {
1271293,
},
["Reaktion: Paladin"] = {
1271295,
},
["Reaktion: Rufer"] = {
1271296,
},
["Ritualgemisch"] = {
1271298,
},
["Einberufung"] = {
1271304,
},
["Im Mondlicht baden"] = {
1271305,
},
["Zurücktreten"] = {
1271306,
1271990,
},
["Strahl zum Portal 2"] = {
1271310,
},
["Beam to Portal 3 [DNT]"] = {
1271311,
},
["Beam to Portal 4 [DNT]"] = {
1271313,
},
["Eternus' Gabe: Beschützer"] = {
1271318,
},
["Urzeitliches Blutbad"] = {
1271323,
1271326,
1271329,
1271331,
1271332,
1271340,
1271353,
1271359,
1271361,
1271362,
1271391,
1271397,
},
["Eternus' Gabe: Schlächter"] = {
1271324,
},
["Eternus' Gabe: Retter"] = {
1271325,
},
["[Do Not Translate ] Play Scene"] = {
1271333,
},
["Force Hover and Loc Facing [DNT]"] = {
1271369,
},
["Fürbitte verfügbar"] = {
1271374,
},
["Meisterwerk: Bollwerk"] = {
1271383,
},
["Kampfwiederbelebung-Hervorhebung"] = {
1271390,
1271400,
},
["[DNT] Dissolve Out Slow"] = {
1271392,
},
["Kampfwiederbelebung - Hervorhebung"] = {
1271398,
},
["[DNT] Channel: Arcane Beam to Target"] = {
1271401,
1286900,
},
["Strahl der Hoffnung"] = {
1271402,
},
["[DNT] Arcantina Key"] = {
1271405,
},
["Arators Reise beginnen"] = {
1271406,
},
["Leerenhammer"] = {
1271409,
},
["[DNT] Tutorial Quest Complete"] = {
1271415,
},
["Verstärkter Rausch"] = {
1271431,
},
["Unlock Normal [DNT]"] = {
1271434,
},
["Meisterwerk: Waffe"] = {
1271436,
},
["[DNT] Kneel"] = {
1271437,
},
["Unlock Hard [DNT]"] = {
1271440,
},
["Unlock Nightmare [DNT]"] = {
1271442,
},
["Tutorial Personal Phase [DNT]"] = {
1271444,
},
["Conditioned Fighting Visual"] = {
1271448,
1271452,
1271462,
},
["Wache erdrosseln"] = {
1271449,
1303809,
},
["Unlock [DNT]"] = {
1271453,
},
["12.0.5 Event - Prop Hunt - Achievements - Tag as Class - Nullifier"] = {
1271455,
},
["12.0.5 Event - Prop Hunt - Achievements - Tag as Class - Arcane Ranger"] = {
1271456,
},
["12.0.5 Event - Prop Hunt - Achievements - Seeker - Team Gets All Hiders < 2min"] = {
1271459,
},
["[DNT] Alpha Only - Skip Abundance Tutorial"] = {
1271460,
},
["Hunt Table Controller [DNT]"] = {
1271464,
},
["Reflektion der Strahlen"] = {
1271466,
},
["12.0.5 Event - Prop Hunt - Achievements - Hider - Unfound - 1.5 min"] = {
1271467,
},
["12.0.5 Event - Prop Hunt - Achievements - Hider - Untagged - Last Hider [AWARD]"] = {
1271472,
},
["12.0.5 Event - Prop Hunt - Achievements - Hider - Drop Found Without Tagged"] = {
1271473,
},
["[DNT] 12.0.5 Event - Prop Hunt - Achievements - Hider - One 1 minute without being tagged [AWARD]"] = {
1271475,
},
["12.0.5 Event - Prop Hunt - Achievements - Vendor - Buy Everything"] = {
1271476,
},
["Void Fog [DNT]"] = {
1271480,
},
["Tyrannisch"] = {
1271524,
},
["Xal'ataths List"] = {
1271525,
},
["TEST - Underwater Walking"] = {
1271536,
},
["Räucherwerk verbrennen"] = {
1271538,
1271548,
},
["AI Brain - TwilightsBlade - Spell Visual: ChannelCastOmniUp (Hufton)"] = {
1271539,
},
["Stück für Stück"] = {
1271540,
},
["Atemanzeige – 5%"] = {
1271541,
1271542,
1271544,
},
["Schützendes Räucherwerk"] = {
1271545,
},
["[DNT] 12.0 Dungeon - Voidscar Arena - Sound Squisher"] = {
1271546,
},
["20 Energy on Melee Hit [DNT]"] = {
1271550,
1271551,
},
["Schallender Stoß"] = {
1271553,
},
["[DNT]Void Armor"] = {
1271568,
},
["[DNT] Vendors Visited - 04a"] = {
1271570,
},
["[DNT] Vendors Visited - 04b"] = {
1271571,
},
["[DNT] Vendors Visited - 04c"] = {
1271576,
},
["[DNT] Vendors Visited - Cover"] = {
1271578,
},
["Leerenverseuchte Leiche"] = {
1271583,
},
["[DNT] Ancient Tablet"] = {
1271584,
},
["[DNT] Vendor - Horde - Cover"] = {
1271588,
},
["[DNT] Vendor - Alliance - Cover"] = {
1271592,
},
["[DNT] Abandoned Telecope"] = {
1271596,
},
["[DNT]Just for Make Timeline good"] = {
1271598,
},
["[DNT] Ansurek Defeat Scene"] = {
1271599,
},
["[DNT]Void"] = {
1271616,
1271627,
1271628,
1271629,
1271630,
1271631,
1271634,
},
["AI Brain - Generic - NPCs Interact: Set Partner Variable (Hufton)"] = {
1271621,
},
["[DNT] Tainted Page"] = {
1271622,
},
["[DNT] Shadowgraft Harness"] = {
1271625,
},
["AI Brain - Generic - NPCs Interact: Sparring (Hufton)"] = {
1271626,
},
["Phasenverlorene Anrichte"] = {
1271633,
},
["[DNT] Ribbon, Medium"] = {
1271651,
},
["Abschiedsverlangsamung"] = {
1271661,
1271662,
1271671,
1271692,
},
["Decimus' Pingkampagne"] = {
1271669,
1271752,
},
["Kriegsmodus überprüft"] = {
1271673,
1271675,
},
["Verrückte Rotkappe"] = {
1287298,
},
["Und ab!"] = {
1271682,
},
["Schneeverwittert"] = {
1271683,
},
["Falkenschreiter beruhigen"] = {
1271685,
},
["Cosmetic - Talk Set, Upper [DNT]"] = {
1271700,
1271701,
},
["12.0.5 Event - Prop Hunt - ADMIN"] = {
1271706,
},
["Notausgang"] = {
1271709,
1279785,
},
["Runen entziffern"] = {
1271713,
1271714,
},
["Rune der Verankerung"] = {
1271737,
},
["Reflux"] = {
1271740,
},
["Agonie verschlingen"] = {
1271745,
1271746,
},
["Entropischer Regen"] = {
1271747,
1271751,
1281952,
},
["Kosmischer Schwung"] = {
1271769,
},
["diver test"] = {
1271772,
},
["Schüssel mit Kohlenhydraten tragen"] = {
1271776,
1271780,
},
["Lüfte von Pa'ku"] = {
1271778,
},
["[DNT] Port to Dornogal"] = {
1271779,
},
["Aufgestiegener Zorn"] = {
1271799,
},
["Play RTC: CH 5 Q04 Zul'jarra Is Healed (LQM)"] = {
1271801,
},
["Leerenverrückter Krabbler"] = {
1271804,
},
["[DNT] Break Stun"] = {
1271805,
},
["[DNT] Phase-Lost Furniture Pickup Ping"] = {
1271811,
},
["[DNT] Housing - Tutorial - 05 - Accept"] = {
1271812,
},
["[DNT] Housing - Tutorial - 05 - Complete"] = {
1271813,
},
["AI Brain - Generic - NPCs Interact: Sparring TEST (Hufton)"] = {
1271815,
},
["Licht in der Dunkelheit"] = {
1271817,
1271896,
1271934,
},
["Schlächteranhöhe"] = {
1271821,
1271822,
},
["Set Partner Var TEST (Hufton)"] = {
1271837,
},
["Vertiefte Wunden"] = {
1271839,
},
["Ruhespore des Mykomanten"] = {
1286908,
1286909,
1286989,
1286990,
1286991,
1286993,
},
["AI Brain - Generic - NPCs Interact - Sparring: One-handed (Hufton)"] = {
1271869,
},
["[DNT] Generic Smoke Screen Aura"] = {
1271872,
},
["[DNT] Port to Silvermoon"] = {
1271884,
},
["Necromancy - Transform Invisible, Uninteractable on Periodic Trigger (JBO)"] = {
1271885,
1287867,
},
["[DNT] Skip Last Housing Tutorial"] = {
1271886,
1282156,
},
["[DNT] [UNUSED]"] = {
1271888,
},
["[DNT] Teleport to Sunken Temple"] = {
1271889,
},
["[DNT] Bench Delay 3 seconds"] = {
1271890,
},
["[DNT] Phase-Lost Furniture Drop-off Ping"] = {
1271899,
},
["[DNT] Wrong Object Warning"] = {
1271902,
},
["Himmelszorn - Hervorhebung"] = {
1271904,
},
["[DNT] Housing - Tutorials - Push Back to Adventure"] = {
1271905,
},
["[DNT] Remove Object Aura"] = {
1271906,
},
["Arkane-Intelligenz-Hervorhebung"] = {
1271907,
},
["Schlachtruf-Hervorhebung"] = {
1271909,
},
["Mal der Wildnis-Hervorhebung"] = {
1271910,
},
["Machtwort: Seelenstärke - Hervorhebung"] = {
1271911,
},
["Segen der Bronzenen-Hervorhebung"] = {
1271912,
},
["Cleanup After Cutscene SFO [DNT]"] = {
1271916,
},
["[DNT] Turn-in Trigger: Cradenza"] = {
1271922,
},
["New Warrior Talent [NYI]"] = {
1271924,
},
["Speerwerfer"] = {
1271948,
1277104,
1277108,
},
["Stützpunkt errichten"] = {
1271965,
},
["Vernichtender Sieg"] = {
1271970,
},
["Dominating Victory [DNT]"] = {
1271971,
},
["[DNT] Visibility"] = {
1271977,
1271979,
},
["Tiefenhändler beschwören"] = {
1271983,
1271984,
},
["Sprung des Champions"] = {
1271985,
},
["Schlächteranhöhe Ausgang - Kriegsmodus-Prompt entfernen"] = {
1271989,
1278112,
},
["Phasenverlorenes Kissen"] = {
1271991,
},
["Phaseverlorene Käseplatte"] = {
1271992,
},
["Phasenverlorener Gartenflamingo"] = {
1271993,
},
["Phasenverlorener handgefertigter Stuhl"] = {
1271994,
},
["Phasenverlorener Kochtopf"] = {
1271995,
},
["Phasenverlorener Kronleuchter"] = {
1271996,
},
["Phasenverlorene Tagebücher"] = {
1271997,
},
["Phasenverlorener Gatte"] = {
1271998,
},
["[DNT] Turn-in Trigger: Pillow"] = {
1271999,
},
["Ungebundene Objekte rückbinden"] = {
1272000,
},
["[DNT] Found Object Advert: Credenza"] = {
1272002,
},
["[DNT] Found Object Advert: Pillow"] = {
1272019,
},
["[DNT] Turn-in Trigger: Cheese Platter"] = {
1272022,
},
["[DNT] Turn-in Trigger: Lawn Flamingo"] = {
1272023,
},
["[DNT] Turn-in Trigger: Chair"] = {
1272024,
},
["[DNT] Turn-in Trigger: Cookpot"] = {
1272025,
},
["[DNT] Turn-in Trigger: Candelabra"] = {
1272026,
},
["[DNT] Turn-in Trigger: Books"] = {
1272027,
},
["[DNT] Turn-in Trigger: Husband"] = {
1272028,
},
["[DNT] Found Object Advert: Cheese Platter"] = {
1272029,
},
["[DNT] Found Object Advert: Lawn Flamingo"] = {
1272030,
},
["[DNT] Found Object Advert: Chair"] = {
1272031,
},
["[DNT] Found Object Advert: Cookpot"] = {
1272032,
},
["[DNT] Found Object Advert: Candelabra"] = {
1272033,
},
["[DNT] Found Object Advert: Books"] = {
1272034,
},
["[DNT] Found Object Advert: Husband"] = {
1272035,
},
["Astrale Rohre"] = {
1272036,
},
["Astraltechnologie"] = {
1272037,
},
["Klinge des Verräters"] = {
1272065,
1272080,
},
["12.0 Z3 - Legends - Relic 07 - Course Client Scene - Delayed Boss Whisper to Mount Up [DNT]"] = {
1272070,
},
["Donnernde Geschwindigkeit"] = {
1272101,
},
["[DNT] Twilight Cultist Garb"] = {
1272103,
},
["Clevere Verkleidung"] = {
1272108,
},
["[DNT] Scale for Void Assaults"] = {
1272111,
},
["Curse Surge 05 - Scenario Aura"] = {
1272121,
},
["Lähmender Dolch"] = {
1272125,
},
["Lähmende Mixtur"] = {
1272142,
1272146,
},
["Play RTC: CH 5 Q07 Epilogue (LQM)"] = {
1272134,
},
["[DNT] Remove Item - Complete"] = {
1272144,
},
["[DNT] Cancel Aura - Complete"] = {
1272145,
},
["12.0.5 Event - Prop Hunt - Label Bunny - CHEAT - Copy Prop"] = {
1272147,
},
["Gabe der Geschwindigkeit"] = {
1279752,
},
["Klingenwerk"] = {
1272153,
},
["Urtümliche Woge"] = {
1272154,
},
["Kerze löschen"] = {
1272157,
},
["Universale Energie"] = {
1272175,
},
["Exzentromagischer Impuls - Nicht erworben"] = {
1272179,
},
["Attrappe erschaffen - Nicht erworben"] = {
1272180,
},
["Attrappe verzaubern - Nicht erworben"] = {
1272181,
},
["Partielle Verkleidung eines Zwielichtklingenkultisten"] = {
1272225,
1272226,
},
["Verkleidung fertigstellen"] = {
1272227,
},
["Gugel nehmen"] = {
1272228,
},
["[DNT] Remove From Untethered Space (Targeted)"] = {
1272249,
},
["[DNT] Remove House Hunting Time Out Auras"] = {
1272251,
},
["[DNT] One Time Gift of Gold"] = {
1272256,
},
["[DNT] Clear Auras - Complete"] = {
1272264,
},
["Zerfleischende Klauen"] = {
1272265,
},
["Ausreißer halten"] = {
1272267,
},
["Entpeinigung"] = {
1272269,
1272272,
1272297,
},
["Umbralumhang"] = {
1272271,
1272582,
},
["PH: Prop Hunt - Battlefield - 20 players (4v4)"] = {
1272276,
},
["[DNT] Spawn Stolen Red Present - Tutorial Version"] = {
1272278,
},
["Ausreißer zurückgeben"] = {
1272279,
},
["[DNT] Bonfire Used"] = {
1272281,
},
["[DNT] Present - Player Returning - Tutorial Interact"] = {
1272282,
},
["[DNT] Present - Present Stealer - Visual - Tutorial"] = {
1272286,
},
["[DNT] Present - Shader - Tutorial"] = {
1272288,
},
["Zerkaut"] = {
1272290,
},
["(DNT) Dungeons"] = {
1272292,
},
["(DNT) Raid"] = {
1272293,
},
["(DNT) World Boss"] = {
1272294,
},
["Lichtgesegneter Schild"] = {
1272298,
},
["Segen der Kraft"] = {
1272300,
},
["Har'kuai Flavor - Haranir Youngling Puddle Jump - 01 Jump Charge Dest Extended [DNT]"] = {
1272302,
},
["[DNT] Titanic Failsafe Scene"] = {
1272304,
},
["[DNT] Local Vehicle - Carrying on Back (Cradenza)"] = {
1272309,
},
["Nekrotisches Schweben"] = {
1272314,
},
["Har'kuai Flavor - Haranir Youngling Puddle Jump - 02 Splash Visual [DNT]"] = {
1272316,
},
["Zwielichtnekromantie"] = {
1272319,
},
["AI Brain - Generic - Spell Visual: Sleep, 2 min"] = {
1272323,
},
["Urzeitlicher Schaum"] = {
1272325,
1272344,
},
["Gebrochener Eid"] = {
1272382,
1272430,
},
["test (hufton)"] = {
1272330,
},
["12.0.5 Event - Prop Hunt - Achievements - Seeker - Team Gets All Hiders < 2min | Timer - 02:02"] = {
1272341,
},
["[DNT] Cancel Convo and SAW In Progress Aura"] = {
1272348,
1272360,
},
["Segen des Eifers"] = {
1272388,
},
["Segen von Ori'kassi"] = {
1272351,
},
["Großen quadratischen Raum hinzufügen"] = {
1272357,
},
["[DNT] Run \"Time to Go Home\" after delay"] = {
1272361,
},
["[DNT] Time to Go Home"] = {
1272362,
},
["Blinder Fokus"] = {
1272364,
},
["Stellarkrümmung"] = {
1272384,
1272458,
1279704,
1279705,
},
["Curse Surge 04 - Scenario Aura"] = {
1272385,
},
["Schockdreizack"] = {
1280256,
},
["Der Leere geweiht"] = {
1272410,
},
["[DNT] Local Vehicle - Carrying on Back (Husband)"] = {
1272414,
},
["Sonnenfeuerspirale"] = {
1272415,
},
["Avatar der Vergeltung"] = {
1272426,
},
["Avatar des Zorns"] = {
1272427,
},
["Avatar des Schutzes"] = {
1272428,
},
["Erzbrocken"] = {
1272429,
1272433,
1275965,
1275967,
},
["Salze vorbereiten"] = {
1272438,
1273026,
},
["[DNT] Kill Credit: Helped Retrieve Objects"] = {
1272442,
},
["Selbst festwurzeln & unsichtbar werden (dauerhaft)"] = {
1272445,
},
["Chitransfer"] = {
1272452,
1272454,
},
["Instabiler Instinkt"] = {
1272453,
1272462,
},
["Geist der Heilerin"] = {
1272471,
},
["Heiliger Avatar"] = {
1272478,
1272489,
},
["Spawn Orb [DNT]"] = {
1272537,
},
["Wandregal aus Valdrakken"] = {
1272572,
},
["[DNT] Destroy Summoning Pylon Cosmetic"] = {
1272573,
},
["[DNT] Ping Reinforcements"] = {
1272574,
},
["Banner \"Herz des Waldes"] = {
1272575,
},
["Ringbanner des Aspiranten"] = {
1272578,
},
["Umbralschleier"] = {
1272579,
},
["Gilnearischer Ersatzsattel"] = {
1272580,
},
["Dunkel und Stürmisch"] = {
1272583,
},
["Aufgerollter Skarabäusteppich"] = {
1272588,
},
["[dnt] Q03 - salt ai cast trigger"] = {
1272589,
},
["Seherstürme"] = {
1272592,
1280911,
1280912,
},
["Heilige Inbrunst"] = {
1272609,
},
["[DNT] Gossip Cooldown Aura"] = {
1272610,
},
["[dnt] 12.0 Z1 - Q03 - Extra Action Button Aura (DAS)"] = {
1272612,
},
["Sonnenleuchte von Dalaran"] = {
1272614,
},
["Transmogrifikationsset entfernen"] = {
1272615,
1283375,
},
["Pein kanalisieren"] = {
1272616,
},
["Flieger schieben"] = {
1272650,
1291123,
},
["[DNT] Detect Invis - Quest Zone-Specific 1"] = {
1272661,
},
["Tor der Kanalisation von Dalaran"] = {
1272662,
},
["12.0.5 Event - Prop Hunt - Achievements - Hider - Untagged - Full Round [MARKER]"] = {
1272663,
},
["Spaßbrumms spaßige Zugwand"] = {
1272676,
},
["Waffe des Windes"] = {
1272678,
},
["Wassersog"] = {
1272679,
},
["Dungeon: Windläuferturm"] = {
1272680,
},
["Kämpferische Agilität"] = {
1272685,
},
["Hausverteidigungsgerät"] = {
1272688,
},
["Umbralsicht"] = {
1272691,
},
["[DNT] Umbral Sight - Distract"] = {
1272692,
},
["Zenitstampfen"] = {
1272694,
1291484,
},
["FX Testing - Enchant Visual [DNT]"] = {
1272695,
},
["Geist des Rächers"] = {
1272699,
},
["Geist der Verteidigerin"] = {
1272700,
},
["[DNT] Misplaced Unit Despawn Timer (30 sec)"] = {
1272706,
},
["Größenveränderbares Allzweckzahnrad"] = {
1272707,
},
["Channel: Shadow Necromancy Ball (With Pool) [DNT]"] = {
1272709,
},
["Glasierte Phiole der Sin'dorei"] = {
1272712,
},
["Channel: Void Necro Hands [DNT]"] = {
1272714,
},
["Würgetangbeutel"] = {
1272715,
},
["Versteckte Gegner enthüllen"] = {
1272717,
},
["Dungeon: Mördergasse"] = {
1272718,
},
["Teach Taxi Nodes - Founders Point - (POC)"] = {
1272721,
1272943,
1272944,
},
["Fackel des Schattenrats"] = {
1272723,
},
["Teach Taxi Nodes - Razorwind Shores - (POC)"] = {
1272724,
},
["Dungeon: Terrasse der Magister"] = {
1272725,
},
["Dungeon: Maisarakavernen"] = {
1272727,
},
["Teach Taxi Nodes - Both Neighborhoods - (POC)"] = {
1272728,
},
["Dungeon: Nalorakks Bau"] = {
1272730,
},
["Dungeon: Das blendende Tal"] = {
1272731,
},
["[DNT] Launch Threshold Breadcrumb"] = {
1272732,
},
["[DNT] To Launch or Not to Launch Breadcrumb"] = {
1272733,
},
["Dungeon: Arena der Leerennarbe"] = {
1272734,
},
["Dungeon: Nexuspunkt Xenas"] = {
1272735,
},
["Aura der Behausungsreparatur"] = {
1272741,
},
["<DNT> Quest Credit"] = {
1272751,
1272752,
1272835,
1272839,
},
["Zauberschutz des Lichts"] = {
1272756,
1272769,
},
["(DNT) Battlegrounds"] = {
1272757,
},
["[DNT] On Your Plot"] = {
1272762,
},
["12.0.5 Event - Prop Hunt - Achievements - Hider - Unfound - 1.5 min | Timer - 01:30"] = {
1272764,
},
["Wall 4 Trigger"] = {
1272768,
},
["Wall 1 Trigger"] = {
1272774,
},
["Tigerzahn"] = {
1272781,
},
["Giftiger Aufstieg"] = {
1272782,
1272784,
1291397,
},
["[DNT] AoE Un-Phase"] = {
1272783,
},
["[dnt] Anguish Channeling / Precast"] = {
1272786,
},
["[DNT] Talking Head: ZA Scenario C1 S3"] = {
1272788,
},
["Aura farmen"] = {
1272792,
},
["[dnt] 12.0 Z1 - Prey Linear - Q03 - Periodic Anguish at Paladin"] = {
1272797,
},
["[DNT] Talking Head: ZA Scenario C2 S2"] = {
1272798,
},
["[DNT] Talking Head: ZA Scenario C3 S4"] = {
1272799,
},
["[dnt] Q03 Periodic Anguish Missiles Aura"] = {
1272802,
},
["[DNT] Talking Head: ZA Scenario C4 S2"] = {
1272807,
},
["+1.000 Aura"] = {
1272811,
},
["Abyssaleruption"] = {
1272815,
},
["+10.000 Aura"] = {
1272833,
},
["Maximale Aura"] = {
1272834,
},
["-10.000 Aura"] = {
1272841,
},
["Tradition der Haranir"] = {
1272845,
},
["Alnverrückter Wutanfall"] = {
1272846,
},
["Vorteil des Initiatoren"] = {
1272849,
1272850,
},
["Normal Prey Kill Cleanup [DNT]"] = {
1272851,
},
["Medusa"] = {
1302962,
},
["[dnt] Channel: Anguish Beam to Target"] = {
1272860,
},
["[DNT] Holding Arm Bone"] = {
1272865,
},
["Aura des Lichts"] = {
1272867,
},
["[DNT] Destroy Summoning Pylon - Ping Bunny"] = {
1272898,
},
["[DNT] Niffen Loamm Wheelpot"] = {
1272901,
},
["Leerewunde"] = {
1272936,
},
["[DNT] Niffen Loamm Wheelpot - Giant"] = {
1272940,
},
["[dnt] Summon Coalesced Anguish"] = {
1272945,
},
["Auge von Antenorian"] = {
1272946,
1272948,
1273005,
},
["Entschlossenheit des Fischfreunds"] = {
1272951,
},
["[DNT] Approach Ping"] = {
1272952,
},
["[DNT] Offering Ping"] = {
1272953,
},
["[DNT] Coalesced Anguish summon missile"] = {
1272956,
1305722,
1305726,
1306751,
},
["Dämonenjäger der Leerenelfen"] = {
1272958,
},
["Curse Surge 02 - Scenario Aura"] = {
1272961,
},
["[DNT] Void Power - Update Stacks"] = {
1272969,
},
["[DNT] Title"] = {
1272974,
1273016,
1273018,
1277737,
1277740,
},
["[DNT] Combat Phase Aura"] = {
1272983,
},
["Der Düsterweg - Sprechender Kopf, Thalyssra - Schritt 2"] = {
1272985,
},
["Der Düsterweg - Sprechender Kopf, Thalyssra - Schritt 3"] = {
1272986,
},
["Der Düsterweg - Sprechender Kopf, Thalyssra - Schritt 4"] = {
1272987,
},
["Präziser Killer"] = {
1272989,
},
["Runden Abendraum hinzufügen"] = {
1273003,
1276735,
},
["Toxinsperrfeuereinschlag"] = {
1273014,
},
["Schneller Exitus"] = {
1273017,
},
["12.0.5 Event - Prop Hunt - Achievements - Hider - Full Win None Tagged [MARKER]"] = {
1273022,
},
["[dnt] Q06 - salt ai cast trigger"] = {
1273025,
},
["[DNT] Bones Cosmetic Aura"] = {
1273029,
},
["Massenkarambolage"] = {
1273035,
},
["Anderen Arm werfen"] = {
1273037,
1291601,
},
["Heilige Verstärkung"] = {
1273058,
1273066,
},
["Alchemistenflasche der Arakkoa"] = {
1273064,
},
["Alchemistengemisch der Arakkoa"] = {
1273070,
},
["Massenhinrichtung"] = {
1273075,
},
["Portal zum Nethersturm"] = {
1273076,
},
["Portal nach Loamm"] = {
1273078,
},
["[DNT] Blood Pool"] = {
1273080,
1277897,
},
["Astalor ergeben"] = {
1273088,
},
["[dnt] 12.0 Z1 - Q06 - Extra Action Button Aura (DAS)"] = {
1273090,
},
["Wasserdunstschild"] = {
1273091,
1273150,
},
["Summon T1 - Writhing Young"] = {
1273092,
1290825,
},
["Summon T2 - Writhing Young"] = {
1273095,
},
["Schwung des Kriegers des Lichts"] = {
1273099,
},
["<DNT> Egg Warning"] = {
1273100,
1273111,
},
["Complete Ingredients Task - Blessing Increase Cover Spell (ERW)"] = {
1273101,
},
["[DNT] Event Complete - Push Loot"] = {
1273127,
},
["Blessing Visual - Soul Missile [DNT]"] = {
1273142,
},
["Tödliche Einsicht"] = {
1273147,
1277131,
1277134,
1277136,
},
["(DNT) Arcantina 08 - Nisha and Cyrus"] = {
1273151,
},
["Pfad des fallenden Sterns"] = {
1273154,
},
["Raptorhieb!"] = {
1273155,
1275630,
},
["Nekrotische Präsenz"] = {
1273161,
},
["[DNT] Shoot - Recoil"] = {
1273162,
},
["Überfluss!"] = {
1273164,
},
["Geißelsplitterermächtigung"] = {
1273298,
},
["[dnt] Q06 Periodic Anguish Missiles Aura"] = {
1273299,
},
["[dnt] 12.0 Z1 - Prey Linear - Q06 - Periodic Anguish at Player"] = {
1273300,
},
["Geschwindigkeit des Sieges"] = {
1273301,
},
["[dnt] Player Channels Onto Crystal with Astalor"] = {
1273307,
1273310,
},
["Von einem kalten Feuer gewärmt"] = {
1273308,
},
["[DNT] Name Override - Karybdos"] = {
1273309,
},
["[DNT] Name Override - Gorgarus"] = {
1273311,
},
["[DNT] Name Override - Carnidon"] = {
1273315,
},
["Ätherflamme"] = {
1273322,
},
["[DNT] Make Offering Boss Emote"] = {
1273325,
},
["Entspannender Fluss"] = {
1273337,
1286521,
},
["Moment der Einfachheit"] = {
1273340,
},
["Schlachtzugsstärkungseffekt-Hervorhebung - Soft Lock"] = {
1273352,
},
["AI Brain - Generic - Spell Visual: Flight Touchdown [SitGroundDown] (Hufton)"] = {
1273355,
},
["Siegreiche Taktik"] = {
1273371,
},
["Kriechende Flamme"] = {
1273394,
},
["Vorbereitungen bewiesen"] = {
1273396,
},
["[DNT] Talking Head: Scenario C1 S1"] = {
1273397,
},
["Ruhestein der Kernwächterin"] = {
1273403,
},
["Pein beanspruchen"] = {
1273407,
1283553,
},
["Glorreiches Tempo!"] = {
1273418,
},
["Phase 5"] = {
1273452,
},
["Überflusspermanenz"] = {
1273481,
},
["Periodisches Erschaffen"] = {
1273728,
1276347,
},
["Schlängelnde Brut"] = {
1273804,
1276351,
},
["Einschlag der schlängelnden Brut"] = {
1273816,
1276642,
},
["[dnt] 12.0 - Prey Linear - Q05 - Reclaim Anguish Singleton"] = {
1274158,
},
["Random Frontal Missiles [DNT]"] = {
1274242,
1274276,
},
["Geduldiger Jäger"] = {
1274316,
},
["[DNT] Arcane Dome - On Enter"] = {
1275121,
},
["Translokator zum Sanktum"] = {
1275541,
},
["Kill Credit - Reclaim Anguish (DNT)"] = {
1275547,
},
["[DNT]6.0 Dungeon - Skyrech - Boss 1 - Deathplane"] = {
1275563,
1275564,
},
["[DNT]6.0 Dungeon - Skyrech - Boss 3 - Deathplane"] = {
1275573,
},
["[DNT]6.0 Dungeon - Skyrech - Boss 4 - Deathplane"] = {
1275574,
},
["[DNT]Sleep Visual Only"] = {
1275582,
},
["[DNT] Void Essence Power Bar"] = {
1275594,
},
["[DNT] Overkafanated Spline 01 - Horde"] = {
1275595,
1286446,
},
["[DNT] Overkafanated Spline 02 - Horde"] = {
1275596,
1286447,
},
["Räucherwerk pflanzen"] = {
1275598,
},
["[DNT] Lorewalking Elves: Catch Up Teleport"] = {
1275600,
1275601,
1275602,
1275603,
1275604,
1275605,
},
["[DNT] Jumping Puzzle Trigger Visual"] = {
1275633,
},
["[dnt] 12.0 Z1 - Prey Linear - Q02 - Periodic Anguish at Target"] = {
1275656,
},
["Bildwackeleffektbereich"] = {
1275686,
},
["Luxmeister 5000"] = {
1275698,
},
["[DNT] Generic Invis"] = {
1275702,
},
["Nexusschilde entfernen"] = {
1275708,
},
["Rennschnecke"] = {
1275717,
1275722,
1275726,
1275727,
},
["Hungrigen Delfin beschwören"] = {
1275731,
},
["Delfintransportmittel verschwinden lassen"] = {
1275756,
},
["[DNT] Hovering, Wreath, Medium"] = {
1275770,
},
["[DNT] Lost Object Hint Visual - Distant Beacon"] = {
1275772,
},
["Beschwörung Hinzufügen 05"] = {
1275783,
1275784,
},
["Post ausliefern"] = {
1275790,
1275829,
1276296,
1276316,
1276349,
1276350,
1276362,
1276497,
},
["Gewicht des Krieges"] = {
1275813,
1275814,
},
["Tollkühne Stampede"] = {
1275817,
1275818,
},
["[DNT] Kill Credit Area Trigger"] = {
1275819,
},
["[DNT] Quest Available"] = {
1275840,
1275987,
1275988,
1275989,
1275990,
1275991,
1275992,
1275993,
1275994,
1275995,
1275996,
1275997,
1275998,
1275999,
1276000,
1276001,
1276002,
1276003,
1276004,
1276005,
1276006,
1276007,
1276008,
1276009,
1276010,
1276011,
},
["Kosmetischen Effekt von Nexusschild entfernen"] = {
1275849,
},
["Dem Sieger ergeben"] = {
1275860,
1275861,
1277226,
},
["[DNT] Snail Mail Cleanup Cancel Auras"] = {
1275862,
},
["[DNT] Abandon All Snail Mail Quests"] = {
1275869,
1276382,
},
["[DNT] Snail Mail Cleanup"] = {
1275891,
},
["[DNT] Snail Mail Pick New Quest - Quest Complete"] = {
1275898,
1276398,
1276400,
1276401,
1276402,
1276403,
1276404,
1276405,
1276406,
1276407,
1276408,
1276409,
1276410,
1276411,
1276412,
1276413,
1276415,
1276416,
1276417,
1276418,
1276419,
1276420,
1276421,
1276422,
1276423,
1276424,
1276425,
},
["[DNT] Snail Mail Pick New Quest"] = {
1275899,
1276659,
1276701,
},
["Verfluchter Wirbelwind"] = {
1275961,
},
["[DNT] Endeavor Cover Aura"] = {
1276064,
},
["[DNT] Update Incense"] = {
1276065,
},
["Sprung ins Unbekannte"] = {
1276075,
1311901,
},
["Räucherwerk fallen lassen"] = {
1276077,
},
["Die Gegenwart des Siegers"] = {
1276084,
},
["Fall aus dem Unbekannten"] = {
1276090,
1311902,
},
["[DNT] Channel Visual"] = {
1276098,
},
["[DNT] Create Incense Aura"] = {
1276122,
},
["Junges gefüttert"] = {
1276125,
},
["[DNT] Fake Quest Shader and Sparkles"] = {
1276154,
1281905,
1304228,
},
["Schub der Effizienz"] = {
1276178,
},
["Nasenblind"] = {
1276179,
},
["Armed [DNT]"] = {
1276187,
},
["Wachwechsel"] = {
1276227,
},
["Versammlung der Elfen beginnen"] = {
1276235,
},
["[DNT] Object of Interest Outline"] = {
1276236,
},
["Orcverkleidung der Arkantine"] = {
1276240,
1276253,
},
["Schlacht um die Brücke beginnen"] = {
1276244,
},
["Ein neuer Brunnen beginnen"] = {
1276246,
},
["12.0 Local 13 Q03a Accept Hannan Leaves (JKP)"] = {
1276256,
1282413,
},
["Glücksluchsleine"] = {
1276284,
},
["Curse Surge 03 - Scenario Aura"] = {
1276295,
},
["Sonar"] = {
1276337,
},
["Giftiger Schleim"] = {
1281911,
},
["Vilebranch Totem [DNT]"] = {
1276352,
},
["[DNT] Create Key Part"] = {
1276360,
1276431,
},
["Erfüllte Knochenhaufen"] = {
1276391,
},
["[DNT]Spawn visual"] = {
1276439,
},
["Lieferzeit"] = {
1276473,
1276478,
},
["[DNT] See Dolphin Chest 1"] = {
1276474,
},
["[DNT] See Dolphin Chest 2"] = {
1276475,
},
["[DNT] Detect Dolphin Chest 2"] = {
1276479,
},
["[DNT] Detect Dolphin Chest 1"] = {
1276480,
},
["[DNT] Leyline Visual"] = {
1276513,
},
["[DNT] Has Helped Sniffenseeker 01"] = {
1276546,
},
["[DNT] Has Helped Sniffenseeker 02"] = {
1276548,
},
["[DNT] Has Helped Sniffenseeker 03"] = {
1276549,
},
["[DNT] Has Helped Sniffenseeker 04"] = {
1276550,
},
["[DNT] Has Helped Sniffenseeker 05"] = {
1276551,
},
["[DNT] Has Helped Sniffenseeker 06"] = {
1276552,
},
["[DNT] Sniffenseeker Guardian"] = {
1276553,
},
["[DNT] Sniffenseeker Guardian Aura"] = {
1276554,
},
["[DNT] Unlock - Pangolin"] = {
1276561,
},
["[DNT] Unlock - Capybara"] = {
1276562,
},
["[DNT] Unlock - Threshadon"] = {
1276563,
},
["[DNT] Unlock - Snapdragon"] = {
1276564,
},
["[DNT] Unlock - Mammoth"] = {
1276565,
},
["[DNT] Unlock - Spider"] = {
1276566,
},
["[DNT] Unlock - Rat"] = {
1276567,
},
["[DNT] Unlock - Shark"] = {
1276568,
},
["[DNT] Unlock - Forest"] = {
1276569,
},
["Segen der Medizin"] = {
1276570,
},
["Segen der Kinder"] = {
1276571,
},
["Segen der Pestilenz"] = {
1276573,
},
["Segen der Reisenden"] = {
1276574,
},
["Segen der Hinterlist"] = {
1276575,
},
["Ungebundenen Raum verlassen"] = {
1276577,
},
["Segen der Gefahr"] = {
1276578,
},
["Segen des Wachstums"] = {
1276579,
},
["[DNT] Exit Phase Wading EAB"] = {
1276580,
},
["[DNT] Unit of Interest Gears (<20 yds)"] = {
1276582,
1313469,
},
["[DNT] Despawn Dolphin"] = {
1276589,
},
["[DNT] Scent Trail 1 Area Fill"] = {
1276590,
},
["Gelangweilter Delfin"] = {
1276591,
},
["Giftige Beschwörung"] = {
1276603,
},
["Hintergehen"] = {
1276626,
},
["Midnight - Auf Stufe 90 springen"] = {
1276629,
},
["[DNT] Loa Blessings - Reset"] = {
1276633,
},
["[DNT] Loa Blessings - Unlock"] = {
1276637,
},
["Summon T1 - Soulcaller Spawn"] = {
1276643,
},
["Unschuldig aussehen"] = {
1276649,
},
["[DNT]Spirit Encounter Start"] = {
1276656,
},
["Vantusrune: Belo'ren, Kind von Al'ar"] = {
1276666,
1276669,
},
["[DNT] Test Aura Stacks"] = {
1276668,
},
["Faser der lebenden Agonie"] = {
1276677,
1276680,
},
["Kluger Kämpfer"] = {
1276679,
},
["Vantusrune: Anbruch der Mitternacht"] = {
1276682,
},
["Vantusrune: L'ura"] = {
1276683,
},
["Vantusrune: Chimaerus, der ungeträumte Gott"] = {
1276685,
1276686,
},
["Vantusrune: Imperator Averzian"] = {
1276687,
1276688,
},
["Schnüffelsuchen-Auszeit 01"] = {
1276690,
},
["Vantusrune: Vorasius"] = {
1276691,
1276698,
},
["Astreine Lieferung"] = {
1276694,
1276696,
1276697,
1276703,
},
["Schnüffelsuchen-Auszeit 02"] = {
1276695,
},
["Schnüffelsuchen-Auszeit 03"] = {
1276699,
},
["Vantusrune: Gefallener König Salhadaar"] = {
1276704,
1276705,
},
["Vantusrune: Vaelgor & Ezzorak"] = {
1276708,
1276709,
},
["Vantusrune: Lichtblinde Vorhut"] = {
1276711,
1276712,
},
["Vantusrune: Krone des Kosmos"] = {
1276714,
1276715,
},
["[DNT] Sniffenseeker Timeout 01 - Convo"] = {
1276728,
},
["[DNT] Sniffenseeker Timeout 02 - Convo"] = {
1276729,
},
["[DNT] Sniffenseeker Timeout 03 - Convo"] = {
1276732,
},
["Cosmetic - On Fire (Ghostly) [DNT]"] = {
1276733,
},
["Rückkehr des Herolds"] = {
1276771,
},
["Lore Object [DNT]"] = {
1276784,
1276949,
1276991,
1276992,
1276996,
1276997,
1276998,
},
["Skalierende Welt"] = {
1276787,
},
["Rabenholdtprägung"] = {
1276809,
},
["[DNT]Paladins Mythic Full Energy (153s)"] = {
1276825,
},
["[DNT]Paladins Power Bar Color"] = {
1276827,
},
["[DNT] Bee Speed Boost"] = {
1276877,
},
["[DNT] Despawn Bees"] = {
1276879,
},
["[DNT] Arcane Acrobatics BACKUP"] = {
1276882,
},
["Von Pein erfüllt"] = {
1276883,
},
["Gefährliche Gewässer"] = {
1276885,
},
["[DNT] Cat Vehicle Summon NOT USED"] = {
1276888,
},
["[DNT] Endeavor Callout - Horde - Halfway 01"] = {
1276891,
},
["[DNT] Endeavor Callout - Horde - Halfway 02"] = {
1276892,
},
["[DNT] Endeavor Callout - Horde - Halfway 03"] = {
1276893,
},
["Elementaren Leerenkern transmutieren"] = {
1276894,
},
["[DNT] Endeavor Callout - Alliance - Halfway 01"] = {
1276895,
},
["[DNT] Endeavor Callout - Alliance - Halfway 02"] = {
1276896,
},
["[DNT] Endeavor Callout - Alliance - Halfway 03"] = {
1276897,
},
["[DNT] Endeavor Callout - Horde - Complete 01"] = {
1276898,
},
["[DNT] Endeavor Callout - Horde - Complete 02"] = {
1276899,
},
["[DNT] Endeavor Callout - Horde - Complete 03"] = {
1276900,
},
["[DNT] Endeavor Callout - Alliance - Complete 01"] = {
1276901,
},
["[DNT] Endeavor Callout - Alliance - Complete 02"] = {
1276902,
},
["[DNT] Endeavor Callout - Alliance - Complete 03"] = {
1276903,
},
["[DNT] Endeavor Callout - Horde - Start 05"] = {
1276904,
},
["[DNT] Endeavor Callout - Horde - Start 01"] = {
1276905,
},
["[DNT] Endeavor Callout - Horde - Start 03"] = {
1276906,
},
["[DNT] Endeavor Callout - Horde - Start 02"] = {
1276907,
},
["[DNT] Endeavor Callout - Horde - Start 04"] = {
1276909,
},
["[DNT] Endeavor Callout - Alliance - Start 05"] = {
1276910,
},
["[DNT] Endeavor Callout - Alliance - Start 01"] = {
1276911,
},
["[DNT] Endeavor Callout - Alliance - Start 03"] = {
1276912,
},
["[DNT] Endeavor Callout - Alliance - Start 02"] = {
1276913,
},
["[DNT] Endeavor Callout - Alliance - Start 04"] = {
1276914,
},
["Say Text (DNT)"] = {
1276917,
},
["[DNT] Shadow Chisel Camera Effect"] = {
1276918,
},
["[DNT] Steward Callouts"] = {
1276932,
},
["[DNT] Event Exit - Surface"] = {
1276944,
1278274,
1287369,
},
["Magieerfüllter Schild"] = {
1276945,
},
["Curse Surge 01 - Scenario Aura"] = {
1276953,
},
["[DNT] Arcane Acrobatics - Vehicle Auras NOT USED"] = {
1276957,
},
["Bienen sammeln"] = {
1276965,
1276971,
},
["12.0 Delves - TwilightsBlade02 - V02 - Lil Loa: Summon Text (Hufton)"] = {
1276966,
},
["Mutagenes Sekret"] = {
1276977,
},
["Leerenüberrest"] = {
1276978,
1277015,
1277029,
},
["[DNT] Flower Area Trigger"] = {
1276979,
},
["Einschlag des mutagenen Sekrets"] = {
1277001,
},
["Bunny für Leylinien-Fehlfunktion beschwören"] = {
1277004,
},
["Adjudikation"] = {
1277005,
1277038,
1277046,
},
["Mutagener Eifer"] = {
1277014,
1277028,
},
["Summon T1 - Spawn Young"] = {
1277017,
},
["Gelegentliches Glück"] = {
1277030,
},
["[DNT] Abyss Angler - Reward A"] = {
1277035,
},
["[DNT] Abyss Angler - Reward B"] = {
1277036,
},
["[DNT] Abyss Angler - Reward C"] = {
1277037,
},
["[DNT] Terminas Scry Blast Camera Effect"] = {
1277053,
},
["[dnt] Teleport and Kneel"] = {
1277056,
},
["[dnt] Self Kneel 3 seconds"] = {
1277110,
},
["[dnt] Name Override Blood Knight"] = {
1277149,
},
["Instrument der Götter"] = {
1277162,
},
["[DNT] Portal Closed"] = {
1277163,
},
["[DNT] Portal Open"] = {
1277164,
},
["Spaltschläge"] = {
1277183,
},
["[DNT] Terminas Cosmetic for UseStanding"] = {
1277193,
},
["Hotfix/General Purpose - Zone Aura: Data Cleanup [DNT]"] = {
1277197,
1319683,
},
["[DNT] Target Missed"] = {
1277202,
},
["[DNT] Lysikas Would Be Proud - Credit"] = {
1277211,
},
["Saftfallenlauerer"] = {
1277243,
},
["Anziehungspunkt des Zwielichts"] = {
1277264,
},
["Beutejagd: Schwierigkeitsgrad 'Normal'"] = {
1277272,
},
["[DNT] Set Facing"] = {
1277276,
},
["Lichtbewuchs"] = {
1277293,
},
["Morgenhauch"] = {
1277302,
},
["Technikerbrille"] = {
1277314,
1277316,
1277319,
},
["Leerenrückstrom"] = {
1277320,
},
["KCtP: Visionstone Activated [DNT]"] = {
1277322,
},
["[DNT]Boss 3 Initial Knockback"] = {
1277357,
},
["Tore des Abgrunds"] = {
1277358,
},
["Generic Bunny"] = {
1277366,
1277368,
},
["Flag Campaign (DNT)"] = {
1277369,
1285137,
1285180,
1285181,
},
["PH: Prop Hunt - Battlefield - 4 players (2v2)"] = {
1277373,
},
["Die Leerenschmiede"] = {
1277384,
},
["Lichtblütenschild"] = {
1277404,
},
["Orweynas Blütenblattschwinge"] = {
1277407,
1277409,
1294144,
1294164,
},
["[DNT] Campaign Phasing - Ch 1 - Atal'Aman - ON"] = {
1277408,
},
["[DNT] Campaign Phasing - Ch 1 - Atal'Aman - Off"] = {
1277410,
},
["Portal zur Eiskronenzitadelle"] = {
1277411,
},
["Portal zur Akademie von Algeth'ar"] = {
1277414,
},
["Portal nach Eredath"] = {
1277416,
},
["[DNT]12.0 Dungeon - Generic - Drop PC Combat"] = {
1277432,
},
["Weltenseelensäckchen"] = {
1277436,
},
["<DNT> Direct"] = {
1277438,
},
["Arsenal des Lichts"] = {
1277443,
},
["Chischutz"] = {
1277444,
},
["Increase Blessing by 9 [DNT]"] = {
1277450,
},
["Leitung aktiv"] = {
1277474,
},
["Generic - Scale NPC by 100%"] = {
1277480,
},
["[DNT] Stay Awhile Aura - Cancel"] = {
1277523,
1277525,
},
["[DNT] Q15a - Play Conversation"] = {
1277528,
},
["[DNT] Q15a - Skip Conversation"] = {
1277529,
},
["PH: Prop Hunt - Battlefield - 10 players (7v7)"] = {
1277531,
},
["Horde Prompt (DNT)"] = {
1277536,
},
["Teleport to Silvermoon (DNT)"] = {
1277537,
},
["[DNT] Q15a - Conversation Finished"] = {
1277538,
},
["Generic - Scale NPC by -20%"] = {
1277545,
},
["[DNT] Hold Mug"] = {
1277552,
1285377,
},
["12.0.5 Prop Hunt - Reward Chest - Reward Chest - Already Opened"] = {
1277560,
},
["Mitternachtsausstoß"] = {
1277561,
1277562,
},
["Learned From You Scene (DNT)"] = {
1277563,
},
["12.0.5 Event - Prop Hunt - Scenario - Boot from Instance"] = {
1277568,
},
["12.0.5 Event - Prop Hunt - Scenario - Boot from Instance - Confirm"] = {
1277570,
},
["Kritische Präzision"] = {
1277572,
},
["[dnt] 12.0 Z4 - Local 14 - Q08 - Cleanup Buffs"] = {
1277594,
},
["Lichtholzschuss"] = {
1277649,
},
["Generic - Spawn Alpha (25%)"] = {
1277653,
},
["Orweyna Hates Amarakk Scene (DNT)"] = {
1277656,
},
["Zuckende Infektion"] = {
1277661,
},
["Orweyna Can Apologize Scene (DNT)"] = {
1277667,
},
["[DNT] Quest Tracking"] = {
1277680,
},
["Arkanenergetisiert!"] = {
1277682,
},
["Herold"] = {
1277683,
},
["12.0.5 Prop Hunt - End of Game, after looting reward chest"] = {
1277695,
},
["[DNT] Cosmetic Phase Aura - Eshaye 2"] = {
1277698,
},
["Etwas verletzt"] = {
1277700,
},
["[DNT] Talking Head: ZA Scenario C1 S1"] = {
1277703,
},
["Des anderen Schatz"] = {
1277704,
},
["Fließende Flamme"] = {
1277706,
},
["12.1 Delves - TwilightsBlade02 - V04 - Relics: Rewards Cutoff (Hufton)"] = {
1277712,
},
["Arcane - Transform Invisible, Uninteractable on Periodic Trigger (DNT)"] = {
1277713,
},
["[DNT] Mechagon Jump Pad - Maintain Aura"] = {
1277716,
},
["[DNT] Arator Aura"] = {
1277732,
},
["Hochwertige Wildtiere"] = {
1277733,
},
["[DNT] Dark Orb"] = {
1277735,
},
["Gedankensucher"] = {
1277744,
1278116,
1278123,
1278126,
1278127,
},
["Sporengeladen"] = {
1277747,
},
["Deckungsfeuer"] = {
1277749,
},
["Schürfwunde"] = {
1277767,
},
["[DNT] Energy Portal"] = {
1277768,
},
["[DNT] Ethereal Energy Beam"] = {
1277771,
},
["Brustkorb werfen"] = {
1277772,
1291596,
},
["Sengende Motivation"] = {
1277797,
1279157,
},
["Wind Beam - [DNT]"] = {
1277786,
},
["Skiffunterhaltung"] = {
1277789,
},
["Never Say Sorry Scene (DNT)"] = {
1277793,
},
["Brutales Hacken"] = {
1277799,
},
["Thisalee And Zen'Tabra Scene (DNT)"] = {
1277800,
},
["Astrale Batterie tragen"] = {
1277801,
},
["Präziser Schnitter"] = {
1277804,
},
["Demonic Portal <DNT>"] = {
1277805,
1277806,
},
["Return and Ceremony Scene (DNT)"] = {
1277807,
},
["Wilde Schlitzer"] = {
1277809,
},
["[dnt] 12.0 Z4 - Local 14 - Q08b - Necklace in hand (DAS)"] = {
1277831,
},
["Complete Scene (DNT)"] = {
1277833,
},
["[dnt] 12.0 Z4 - Local 14 - Q08b - Gaze at necklace while standing (DAS)"] = {
1277853,
},
["Active Prey Hunt [DNT]"] = {
1277861,
},
["Energiedeflektoren erschöpfen"] = {
1277869,
},
["[DNT] Summon Ethereal Battery"] = {
1277871,
},
["[DNT] Place Battery on Mech's Back"] = {
1277873,
},
["12.1 Delves - TwilightsBlade02 - V04 - Snake: Spawn Spell (Hufton)"] = {
1277878,
},
["12.1 Delves - TwilightsBlade02 - V04 - Snake: Instakill (Hufton)"] = {
1277884,
},
["[DNT] Phase Change"] = {
1277907,
1277917,
1277929,
1277944,
1277947,
1277992,
1278000,
},
["Dialog (DNT)"] = {
1277910,
},
["Painting [DNT]"] = {
1277925,
},
["Betreten..."] = {
1277927,
1277930,
1279032,
1279033,
1279036,
1279037,
1279038,
1279039,
1279939,
1279940,
1279941,
1280138,
1280139,
1297301,
1297303,
1297734,
},
["[DNT] Holding Ingredients"] = {
1277938,
},
["[DNT] Incense Materials Cover Spell"] = {
1277939,
},
["Zul'jan Dialog (DNT)"] = {
1277948,
},
["Kiemenfisch"] = {
1277952,
},
["12.0.5 Event - Prop Hunt - Prop - Basic Furniture - Exit"] = {
1277973,
},
["Glow [DNT]"] = {
1277974,
},
["Schwungvoller Speerwurf"] = {
1277993,
1278006,
1278008,
},
["Fraktillusaufladung"] = {
1278007,
},
["[DNT] Has Helped Sniffenseeker - Always On"] = {
1278021,
},
["[DNT] Sniffenseeker Always On Cover"] = {
1278025,
},
["Fleischschredder"] = {
1278027,
},
["Are We the Baddies Scene (DNT)"] = {
1278036,
},
["[DNT] Grant Kill Credit To Self - Good Neighbor [5] NO WORLD TEXT"] = {
1278046,
},
["Ermächtigte Deflektoren"] = {
1278057,
},
["[DNT] Channel: Read Floating Book, Troll Lich"] = {
1278058,
},
["Channel: Ethereal Arcane Beam to Target [DNT]"] = {
1278059,
},
["Ewige Salve"] = {
1278065,
1278066,
},
["[DNT] Aln Visibility"] = {
1278069,
},
["[DNT] Dead, Random Pose"] = {
1278070,
},
["[DNT] Random Arcane Charge"] = {
1278072,
},
["Instabiler Leyriss"] = {
1278074,
},
["Verseuchte Schlangen"] = {
1278078,
},
["[DNT] Adjustment"] = {
1278081,
},
["[dnt] 12.0 Z4 - Local 14 - Q10 - Necklace in hand (DAS)"] = {
1278087,
},
["[DNT] Restrain Ultradon"] = {
1278089,
},
["[DNT] Summon Bomber Skiff"] = {
1278117,
},
["[dnt] 12.0 Z4 - Local 14 - Q10 - Veraan gaze at necklace (DAS)"] = {
1278119,
},
["[DNT] Periodic Channel Trigger"] = {
1278124,
},
["Root Self [DNT]"] = {
1278128,
},
["Gebietsschlaf (TEST)"] = {
1278129,
},
["[dnt] Veraan Title Override"] = {
1278130,
},
["Season 17 Warning [DNT]"] = {
1278131,
},
["[dnt] Void-Torn Survivor Override"] = {
1278132,
},
["[DNT] Place Battery in Skiff (Cosmetic)"] = {
1278140,
},
["Tiefensturz"] = {
1278147,
},
["Chaotischer Leerenschlund"] = {
1278151,
1278152,
},
["Ordnet die Karten einander zu"] = {
1278155,
},
["Leylinien bloßlegen"] = {
1278211,
},
["Siphoning Visual"] = {
1278212,
},
["Studentische Projekte"] = {
1278216,
},
["[SUN] Film abspielen"] = {
1278217,
},
["Pilzmanie"] = {
1278218,
},
["Überlebende der Schattenwache"] = {
1278219,
},
["Cosmetic Healing Touch (Caster)"] = {
1278222,
},
["Cosmetic Healing Touch (Target)"] = {
1278224,
},
["Play StayAwhile ZKM 1 [DNT]"] = {
1278240,
},
["Play StayAwhile ZKM 2 [DNT]"] = {
1278241,
},
["StayAwhile Chat Bubble [DNT]"] = {
1278242,
1285651,
1285661,
1285683,
1285684,
},
["Singulärtransit"] = {
1278244,
},
["[DNT] Credit: Three Jump"] = {
1278255,
},
["[dnt] 12.0 Z4 - Local 01 - Q04 - Player pings eggs on contact (DAS)"] = {
1278259,
},
["Ritualzubehör"] = {
1278260,
},
["[DNT] Fire Clean Ping"] = {
1278261,
},
["[DNT] Oil Burn"] = {
1278266,
},
["Hoher Strahl Umschaltposition"] = {
1278268,
1278746,
1278750,
1278770,
1278867,
1278891,
1278897,
1278907,
1278975,
1278979,
1278982,
},
["Channel: Shadow Beam to Target [DNT]"] = {
1278271,
},
["Altar reinigen"] = {
1278275,
1278928,
},
["Cancel Stay a While (DNT)"] = {
1278747,
1291394,
},
["[DNT] Bounce"] = {
1278751,
},
["[DNT] Water Orb"] = {
1278752,
1316792,
},
["[DNT]Affix Cast"] = {
1278763,
1284788,
},
["Benthars scharlachrote Spitze"] = {
1278764,
1287463,
},
["[DNT] Skip Midnight Intro - Flag Campaign"] = {
1278767,
},
["Bösartige Segen"] = {
1278772,
1291098,
},
["Nebensächliche Gefahren"] = {
1278774,
},
["Magischer Alarm"] = {
1278775,
1291112,
},
["Schätze in den Tiefen"] = {
1278776,
},
["[dnt] 12.0 Z4 - Local 05 - Q03 - Boss Cave (DAS)"] = {
1278778,
},
["[DNT] Skip Midnight Intro - Teleport"] = {
1278779,
},
["Manifestationen"] = {
1278786,
1291110,
},
["Natürliche Resilienz"] = {
1278789,
1278800,
},
["[DNT] Door VFX, Z1 Unique"] = {
1278791,
},
["Freundlich"] = {
1278793,
},
["12.1 Delves - TwilightsBlade02 - V04 - Wall Spears: Ping (Hufton)"] = {
1278794,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 01: Interact, Untripped (Hufton)"] = {
1278797,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 01: Interact, Tripped (Hufton)"] = {
1278798,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 02: Interact, Untripped (Hufton)"] = {
1278868,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 02: Interact, Tripped (Hufton)"] = {
1278869,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 03: Interact, Tripped (Hufton)"] = {
1278870,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 04: Interact, Tripped (Hufton)"] = {
1278871,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 05: Interact, Tripped (Hufton)"] = {
1278872,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 03: Interact, Untripped (Hufton)"] = {
1278873,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 04: Interact, Untripped (Hufton)"] = {
1278874,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 05: Interact, Untripped (Hufton)"] = {
1278875,
},
["[DNT] Create Area Trigger"] = {
1278876,
1284178,
},
["[DNT] Chloe Test"] = {
1278885,
},
["Traumführer"] = {
1278886,
1278914,
1292031,
},
["Energierohr: Explosion"] = {
1278890,
},
["Außerhalb der Begrenzung (Teleporteffekt)"] = {
1278911,
},
["Außerhalb der Begrenzung (Auslöser)"] = {
1278912,
},
["[DNT] Skip Eversong Intro - Flag Campaign"] = {
1278916,
},
["Wie Spielercharakter aussehen"] = {
1278961,
},
["[DNT] Reuse"] = {
1278962,
},
["Transportmittel wie Spielercharakter aussehen lassen"] = {
1278966,
},
["Erschütterndes Kreischen"] = {
1278970,
},
["[DNT] Random Arcane Charge - Large"] = {
1278971,
},
["[DNT] Prop Hunt: Spellbreaker Outfit On Vehicle"] = {
1278973,
},
["[DNT] Prop Hunt: Mage-Hunter Outfit On Vehicle"] = {
1278976,
},
["[DNT] Prop Hunt: Arcane Ranger Outfit On Vehicle"] = {
1278977,
},
["[DNT] Loa Blessings - Hook"] = {
1278980,
},
["[DNT] Talking Head: ZA Scenario C2 S3"] = {
1278981,
},
["Ersatzziel festlegen"] = {
1278993,
1297518,
},
["[DNT] Housing - Treasure Spawned - Alliance"] = {
1279027,
},
["[DNT] Housing - Treasure Spawned - Horde"] = {
1279048,
},
["Energiegeladenes Fass"] = {
1279049,
},
["[DNT] Cancel Treasure Aura - Horde"] = {
1279060,
},
["Splitter von Dundun!"] = {
1279071,
},
["Banner der Verschlingenden Schar"] = {
1279076,
},
["[DNT] Force Resurrection"] = {
1279077,
},
["[DNT] Attack Ethereal"] = {
1279101,
1279105,
},
["Ulan beschwören"] = {
1279107,
},
["Aktiver Tunnel"] = {
1279108,
},
["Null Zone Ramp - Sound Only"] = {
1279111,
},
["[DNT] Hookshot Landing"] = {
1279113,
},
["Ulansprung"] = {
1279114,
},
["[DNT] Altar Empowered"] = {
1279115,
1279116,
1279117,
1279119,
},
["Geläuterte Pein"] = {
1279118,
1285770,
1285772,
1285774,
1285775,
1289759,
1289788,
1290103,
1322419,
},
["Leyfestmahl"] = {
1279121,
},
["[DNT] Convert Accolade Fragments to Field Accolades"] = {
1279122,
},
["Channel: Confused Sleep (With Aggro Change) - Breath"] = {
1279139,
},
["Maskenbegleiter"] = {
1279144,
},
["Start Event + Cast Summon [DNT]"] = {
1279160,
},
["[DNT] Cancel Treasure Aura - Alliance"] = {
1279182,
},
["Sandsteinpanzer"] = {
1279185,
1279224,
1280163,
},
["Entzückender Sadismus"] = {
1279216,
},
["Convo if Condition Met [DNT]"] = {
1279192,
},
["[DNT] Hookshot Landing Knockback and Parachute"] = {
1279199,
},
["Rampengebietsauslöser"] = {
1279201,
},
["[DNT] Force Abandon Breadcrumb"] = {
1279210,
},
["Leiche abwerfen"] = {
1279213,
},
["[DNT] 1. Maintain Skiff Summon"] = {
1279220,
1290761,
},
["[DNT] 2. Skiff Summon"] = {
1279222,
1290762,
},
["Leichenabwurf"] = {
1279223,
1279236,
1279240,
1279242,
},
["Allied Race Unlock Widget (DNT)"] = {
1279228,
},
["[DNT] Pick Up Basket"] = {
1279243,
},
["[DNT] Na'jini Back Explosives"] = {
1279245,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - Stat - Tags"] = {
1279277,
},
["[DNT] Zandelvari"] = {
1279278,
1282671,
},
["[DNT] Tekkan's Mine"] = {
1279279,
},
["Gefolgt vom Bösen"] = {
1279344,
},
["[DNT] Arcane Dome - Miniboss"] = {
1279349,
},
["Ritualstätte"] = {
1279351,
},
["Toxische Bindung"] = {
1279357,
1279991,
1286190,
1309344,
},
["Teleport - Parhelion Plaza (DNT)"] = {
1279358,
},
["Teleport - Torment's Rise (DNT)"] = {
1279359,
},
["Teleport - The Darkway (DNT)"] = {
1279360,
1310169,
1310170,
1310171,
},
["Teleport - Shadowguard Point (DNT)"] = {
1279361,
},
["Teleport - Sunkiller Sanctum (DNT)"] = {
1279362,
},
["Teleport - The Gulf of Memory (DNT)"] = {
1279363,
},
["Teleport - The Grudge Pit (DNT)"] = {
1279364,
},
["Teleport - Atal'Aman (DNT)"] = {
1279365,
},
["Teleport - Twilight Crypts (DNT)"] = {
1279366,
},
["Teleport - Collegiate Calamity (DNT)"] = {
1279367,
},
["Teleport - The Shadow Enclave (DNT)"] = {
1279368,
},
["Teleport - Silvermoon City Delves Hub (DNT)"] = {
1279369,
},
["Generische Aura"] = {
1279370,
},
["[DNT] Dead Add Visual Area Trigger"] = {
1279372,
1279373,
},
["12.1 Delves - Fungarians03 - V04 - Intro NPC: Spawn Spell"] = {
1279381,
},
["[DNT] Voidling Progress"] = {
1279385,
},
["Beast Master Warning [DNT]"] = {
1279398,
},
["[DNT] Lootable Offering Visual"] = {
1279403,
},
["[DNT] Start Convo"] = {
1279406,
},
["Verfluchte Präsenz"] = {
1279409,
1282280,
1303790,
},
["Wutanfalltimer"] = {
1279411,
},
["[DNT]Start"] = {
1279415,
1279416,
},
["[DNT] FlyChannelCastOmni"] = {
1279421,
},
["Pilzgebräu tragen"] = {
1279438,
},
["Cosmetic - TRIBUTE - Jeff Liu - Jheff's Fel Soul Shards [DNT]"] = {
1279442,
},
["Verbesserte Geheimtechnik"] = {
1279444,
},
["[DNT] Teleport Conditional"] = {
1279445,
},
["[DNT] Landlord Shield Attach"] = {
1279457,
},
["Dunkelspeersprint"] = {
1279458,
},
["[DNT] Cancel Scrying Auras + Leave Vehicle"] = {
1279465,
},
["[DNT] Marker"] = {
1279466,
},
["[DNT] Flag Optional Objectives"] = {
1279501,
},
["Die Leere füttern"] = {
1299724,
},
["[DNT] Flag Level Up Campaign"] = {
1279520,
1279948,
},
["Nach Arator"] = {
1279525,
},
["[DNT] Arcane Dome - Summoned Collision"] = {
1279583,
},
["8438"] = {
1279585,
},
["[DNT] Arcane Dome - Miniboss - Summoned Collision"] = {
1279595,
},
["Rune der leerenberührten Kugeln"] = {
1286690,
1287255,
1287256,
1287257,
1287258,
1287285,
1287286,
1287287,
1287288,
1287289,
},
["Rune der Selbstheilung"] = {
1279603,
},
["Rune der leerenbesudelten Hülle"] = {
1279604,
},
["Rune der luchsartigen Reflexe"] = {
1279605,
1287978,
},
["Rune der kritischen Macht"] = {
1279609,
1287772,
},
["Rune des brennenden Tempos"] = {
1279610,
1287774,
},
["Rune der meisterhaften Gerissenheit"] = {
1279612,
1287771,
},
["Rune des vielseitigen Kriegers"] = {
1279613,
1287770,
},
["Rune der Überladung"] = {
1279614,
},
["Rune der Restenergie"] = {
1279615,
},
["Rune der Echos"] = {
1279616,
1289063,
},
["[DNT] Bounds"] = {
1279617,
},
["[DNT] Toss Battery - Impact Step Credit Check"] = {
1279618,
},
["Was zu sagen"] = {
1279619,
},
["Cosmetic - Arcane Teleport In"] = {
1279621,
1295591,
},
["Blutige Reflexion"] = {
1279633,
},
["Jin'dan sagt"] = {
1279658,
},
["Überladene Manazelle tragen"] = {
1279687,
1279689,
},
["Hydriert"] = {
1279691,
1280337,
},
["Portalerzeugung"] = {
1279693,
},
["Portal zu den Westlichen Pestländern"] = {
1279696,
},
["[DNT] Skip Midnight Intro - Flag Campaign - No Teleport"] = {
1279707,
},
["[DNT] Soridormi Skip Fx"] = {
1279709,
},
["12.1 Delves - All - Fungal Pharmacon, Spawner: Spawn Spell"] = {
1279712,
},
["12.1 Delves - All - Fungal Pharmacon: Spawn Spell"] = {
1279713,
},
["Von Leerensturmgeschützen anvisiert"] = {
1279714,
1279716,
},
["Grof über Zul'jan"] = {
1279718,
},
["[DNT] Create Rune Object"] = {
1279720,
},
["12.1 Delves - All - Fungal Pharmacon, Spawner: Summon"] = {
1279722,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - Stat - Team Hide Time"] = {
1279723,
},
["[DNT] Flavor - Holding Rubble"] = {
1279724,
1283078,
},
["[DNT] Boss Room"] = {
1279731,
1280876,
},
["12.1 Delves - All - Ula'tek Poison Pool: Spell Visual"] = {
1279734,
},
["12.1 Delves - All - Ula'tek Poison Pool: Spawn Spell"] = {
1279749,
},
["Tokka über die Vermissten"] = {
1279759,
},
["[DNT] Grant Kill Credit To Self - Good Neighbor [1] NO WORLD TEXT"] = {
1279762,
},
["[DNT] Conditional Event"] = {
1279771,
1279773,
1279956,
},
["[DNT] Tum Ook Rejected"] = {
1279772,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - YOU WIN"] = {
1279774,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - YOU LOST"] = {
1279775,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - IT'S A TIE"] = {
1279778,
},
["Maintain Aura: Farstrider Scout [DNT]"] = {
1279780,
},
["Dringende Nachricht der Späherin der Weltenwanderer"] = {
1279788,
},
["Cosmetic - TRIBUTE - Jeff Liu - Fel Channel [DNT]"] = {
1279794,
},
["Wurfhakenfallschirm"] = {
1279801,
},
["Kanalisieren: Strangulieren"] = {
1279803,
},
["Necro Explosion - Destroyed [DNT]"] = {
1279804,
},
["Mara'kor sagt"] = {
1279814,
},
["[DNT]Player Check"] = {
1279817,
},
["[DNT]Player Check Ping"] = {
1279818,
},
["Blockeraura abbrechen"] = {
1279821,
},
["[DNT] emote proc aura"] = {
1279913,
1282574,
},
["[DNT] emote ping"] = {
1279914,
},
["[DNT] Damaged Fence Visuals"] = {
1279915,
},
["[DNT] Interact Sparkles (<20 yds)"] = {
1279916,
},
["[DNT] Skip Midnight Intro - Push Adventuring Quest"] = {
1279932,
},
["Trommel"] = {
1279933,
},
["Inspiration der Ahnen"] = {
1279935,
},
["Portal zum Dunkelspeerrennen"] = {
1279936,
},
["[DNT] Soridormi Lounging"] = {
1279937,
},
["Haranir - WA Carry Vine (Upper Body Anim Kit) [DNT]"] = {
1279943,
},
["[DNT] Intro Skip - Soridormi - Cover"] = {
1279944,
},
["[DNT] Level Up Skip - Soridormi - Cover"] = {
1279946,
},
["Beschafft Leylinienfokussierer zur Aktivierung"] = {
1279951,
},
["Knorpelige Extraktion"] = {
1279953,
1287683,
},
["Wachposten"] = {
1279959,
1279960,
},
["[DNT] Create Cure"] = {
1279962,
},
["[DNT] Z4 Scouting Map Breadcrumb Complete"] = {
1279963,
},
["Schätze der Tiefen"] = {
1279964,
},
["Enter Follower Dungeon [DNT]"] = {
1279984,
},
["Seed of Corruption Is Out [DNT]"] = {
1279998,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - Stat - Your Hide Time"] = {
1279999,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - Stat - TagsTest"] = {
1280000,
},
["[DNT] Orweyna Healing"] = {
1280005,
},
["Sit (Chair) + Floating Wine [DNT]"] = {
1280014,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - Stat - Tags - Your Personal"] = {
1280019,
},
["Player Checker [DNT]"] = {
1280025,
1280026,
},
["[DNT] Venom  Creation - Fire"] = {
1280037,
},
["Mentor verraten"] = {
1280042,
},
["Play StayAwhile LOA - 2 [DNT]"] = {
1280058,
},
["Play StayAwhile LOA - 1 [DNT]"] = {
1280059,
},
["Enter Follower Dungeon - Maisara Caverns [DNT]"] = {
1280060,
},
["Dunkelspeersprinter"] = {
1280078,
1280079,
},
["Magnostatische Aufladung"] = {
1280095,
},
["12.1 Delves - DevouringHost01 - V04 - Impenetrable Poison: Spawn Spell"] = {
1280097,
},
["Gaben"] = {
1280098,
},
["Truppen versammeln"] = {
1280103,
},
["Wuchtiges Fragment"] = {
1280125,
},
["[DNT] Fixate on Pit"] = {
1280108,
1280111,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - Stat - Stuns - Your Personal"] = {
1280110,
},
["Nur der Kopf"] = {
1280114,
},
["[DNT] Talking Head: Scenario C2 S3"] = {
1280123,
},
["Regenbogenspur"] = {
1280126,
},
["12.1 Delves - DevouringHost01 - V04 - Impenetrable Poison: Spawn Spell, Large"] = {
1280129,
},
["[DNT] Magnostatic Charge Increase (vehicle target - 5 stacks)"] = {
1280141,
},
["[DNT] Venom  Creation - Shadow"] = {
1280142,
},
["Ofis Flammenfamiliar"] = {
1280143,
},
["Ofis Flammenfamiliar beschwören"] = {
1280144,
},
["Hover Bob [DNT]"] = {
1280145,
},
["[DNT] Magnostatic Charge Increase (vehicle target - 10  stacks)"] = {
1280148,
},
["[DNT] Magnostatic Charge Increase (vehicle target - 20  stacks)"] = {
1280152,
},
["Knorpelige Extraktion (Maskenversion)"] = {
1280153,
},
["Ofimaske anpingen"] = {
1280154,
},
["Ofi Mask Goes HAM [DNT]"] = {
1280156,
},
["[DNT] Cancel SAW In Progress Aura"] = {
1280157,
},
["Ätzendes Zerschmettern"] = {
1280161,
1280534,
},
["12.0.5 Prop Hunt - Reward Chest - Base"] = {
1280164,
},
["Weissagungen im Überfluss"] = {
1280165,
},
["Regenbogenrollen"] = {
1280170,
},
["12.1 Delves - All - Ula'tek Poison Pool: Spawn Spell, Large"] = {
1280171,
},
["Sandgestrahlt"] = {
1280187,
},
["Heimtückische Explosion"] = {
1280199,
},
["Schnappt sie..."] = {
1280190,
},
["Zul'jan - Post Cinematic"] = {
1280200,
},
["[Test ] Death Visual"] = {
1280204,
},
["Sprunghafte Anmut"] = {
1280206,
1280208,
1280209,
1280210,
1284989,
},
["[DNT] Have Bees"] = {
1280272,
},
["[DNT] Need Bees"] = {
1280277,
},
["[DNT] Bee Hint"] = {
1280279,
},
["Taxi starten"] = {
1280280,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman A: Periodic > Missile > Summon"] = {
1280283,
},
["[DNT] Magnostatic Charge Share (current target - 5 stacks)"] = {
1280284,
},
["Wagnis des Raubtiers"] = {
1280905,
},
["Ruhmstufe beim Amanistamm"] = {
1280327,
},
["Ruhmstufe bei den Hara'ti"] = {
1280328,
},
["Ruhmstufe bei der Singularität"] = {
1280329,
},
["[DNT] Take Incense"] = {
1280334,
},
["Portal zum großen Rennen von Gnomeregan"] = {
1280335,
},
["[DNT] Bloodied Corpse"] = {
1280391,
},
["Strahlendes Zerschmettern"] = {
1280394,
},
["Spell Visual"] = {
1280396,
},
["Test Item [DNT] - While X is poisoned - Buff"] = {
1280397,
},
["Dämmerzertrümmern"] = {
1280401,
},
["Test Item [DNT] - When X is poisoned - Label"] = {
1280404,
},
["Test Item [DNT] - When X has poison dispelled - Dummy Tracker"] = {
1280420,
},
["[DNT] Construction Placement Visual State with Requirement Calls"] = {
1280426,
},
["Neurale Stummschaltung"] = {
1280436,
},
["Bosswarnung – Kritisch"] = {
1280439,
},
["Bosswarnung – Mittel"] = {
1280440,
},
["Bosswarnung – Gering"] = {
1280441,
},
["[DNT] Charter Complete"] = {
1280446,
},
["Gnomatischer Projektor"] = {
1280615,
},
["[DNT] Grant Kill Credit To Self - Turn in Hen"] = {
1280450,
},
["jktest1a"] = {
1280454,
},
["Bereit zu rollen"] = {
1280462,
},
["Trollrolle"] = {
1280465,
},
["[DNT] slip ping - current target"] = {
1280466,
},
["Mood - Inky Blackness [DNT]"] = {
1280480,
},
["[DNT] Construction Area Trigger [Special Action Button]"] = {
1280489,
},
["Baut!"] = {
1280491,
1280869,
1280884,
},
["[DNT] Construction Special Action Aura"] = {
1280492,
},
["[DNT] Mood Decor - NONE"] = {
1280495,
},
["[DNT] Mood Decor - 1 - Inky Black"] = {
1280496,
},
["[DNT] Mood Decor - 2 - Stinky Bright"] = {
1280497,
},
["[DNT] Mood Decor Player Choice"] = {
1280498,
},
["Mood - Stinky Brightness [DNT]"] = {
1280499,
},
["Void-Festered Wounds [DNT]"] = {
1280528,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Waves - Caustic Crush: Area Trigger + Sound"] = {
1280535,
},
["Umhang des Schmugglers"] = {
1280541,
},
["Tuch des Silbermondagenten"] = {
1280542,
},
["Cape des Spähers"] = {
1280543,
},
["Bestickte Bedeckung des Weltenwanderers"] = {
1280544,
},
["Blutgehärtetes Cape"] = {
1280545,
},
["Schleier des Zauberbrechers"] = {
1280546,
},
["Waffe polieren"] = {
1280547,
},
["Vorhut des Lichts"] = {
1280554,
},
["Vorratstruhe"] = {
1280556,
},
["Widerwärtiger Stinkstrunk"] = {
1280560,
},
["Improvisierte Konstruktion"] = {
1280562,
},
["[DNT] BCT Lines"] = {
1280567,
},
["[DNT] Cosmetic - Anim Kit"] = {
1280589,
},
["Area Trigger + Spell Visual"] = {
1280593,
},
["[DNT] Endeavor Available - Alliance"] = {
1280596,
},
["[DNT] Endeavor Available - Horde"] = {
1280597,
},
["Verringerte Gesundheit"] = {
1280600,
},
["Gnomische Projektion"] = {
1280607,
},
["[DNT] 12.0 - Housing - Endeavors - Available - Steward FX (RPS)"] = {
1280608,
},
["Ornat des Silbersonnenabkommens"] = {
1280609,
},
["Mojoteleport"] = {
1280612,
},
["[DNT] Gnome More Please"] = {
1280620,
},
["Alex Test Aura [DNT]"] = {
1280621,
},
["[DNT] Fall"] = {
1280628,
},
["Taucher - ABBRECHEN/ZURÜCKSETZEN Punkte"] = {
1280630,
},
["Bereit zu explodieren!"] = {
1280640,
},
["Gnomenkraft!"] = {
1280642,
1283443,
},
["[DNT] Mood Decor - 3 - Sunset"] = {
1280671,
},
["Cosmetic - TRIBUTE - Doug Jacobs - Hold Mug [DNT]"] = {
1280730,
},
["Cosmetic - TRIBUTE - Doug Jacobs - Drink [DNT]"] = {
1280731,
},
["Mood - Sunset [DNT]"] = {
1280732,
},
["[DNT] Mood Decor - 4 - Midnight"] = {
1280782,
},
["Mood - Midnight [DNT]"] = {
1280783,
},
["[DNT] Random Chat - Targeted - Positive"] = {
1280798,
},
["[DNT] Ook Off"] = {
1280822,
},
["[DNT] Tum Ook Transform"] = {
1280823,
},
["[DNT] Frustrated"] = {
1280824,
},
["[DNT] Recently Rejected Tum"] = {
1280825,
},
["[dnt] Surge Visuals"] = {
1280847,
},
["Zorn der Schlangenmutter"] = {
1280852,
1282454,
},
["[DNT] Drowned"] = {
1280867,
},
["Zaubernden entführen"] = {
1280870,
},
["Toxischer Erguss"] = {
1280871,
1289523,
1289543,
1289553,
1291440,
},
["Leerenregeneration"] = {
1280880,
},
["[DNT] Boss Defeated"] = {
1280890,
},
["[DNT] End the Phase"] = {
1280898,
},
["[DNT] Hanging"] = {
1280899,
1280932,
},
["[DNT] One Health"] = {
1280900,
},
["[DNT] Noot Mounts"] = {
1280901,
},
["Ertränkender Salzschaum"] = {
1281536,
1281537,
1281542,
1281544,
1281663,
1293473,
},
["[DNT]Despicable Putristalk"] = {
1280909,
},
["Update Zone Aura [DNT]"] = {
1280921,
},
["Leichter Regenschauer"] = {
1280926,
},
["[DNT] Build! Special Action Highlight"] = {
1280927,
},
["[DNT] Construction Area Trigger [Empty]"] = {
1280937,
},
["[DNT] Bound"] = {
1280941,
},
["Eagle Glyph Green [DNT]"] = {
1280943,
},
["[DNT] Create Conversation Trigger"] = {
1280947,
},
["Wave Event Convo A [DNT]"] = {
1280948,
},
["[DNT] Strangulate"] = {
1280954,
},
["[DNT]Despawn Visual"] = {
1280955,
},
["[DNT] Talking Head: ZA Scenario C4 S3"] = {
1280956,
},
["[DNT] Kill Self"] = {
1280959,
},
["Haltung bewahren"] = {
1280961,
},
["Robuste Spitze sammeln"] = {
1280962,
},
["Elegante Spitze sammeln"] = {
1280964,
},
["Extravaganten Schornstein sammeln"] = {
1280965,
},
["Glockenschornstein sammeln"] = {
1280966,
},
["Robusten geflügelten Schornstein sammeln"] = {
1280967,
},
["Königlichen Schornstein sammeln"] = {
1280968,
},
["Geflügelten Schornstein sammeln"] = {
1280969,
},
["Gewölbte Gaube sammeln"] = {
1280970,
},
["Königliche Gaube sammeln"] = {
1280971,
},
["Königliches Phönixfenster sammeln"] = {
1280972,
},
["Gewölbtes Phönixfenster sammeln"] = {
1280973,
},
["Schlichten Eingang sammeln"] = {
1280974,
},
["Prachtvollen Eingang sammeln"] = {
1280975,
},
["Eleganten Eingang sammeln"] = {
1280976,
},
["Gewölbtes Dach sammeln"] = {
1280977,
1280984,
1280991,
1281073,
1281074,
1281075,
1281078,
1281081,
1281087,
1281088,
1281089,
1281090,
1281091,
1281107,
1281108,
1281109,
1281110,
1281111,
},
["Graviertes sammeln"] = {
1280978,
1280989,
1280990,
},
["Facettiertes Dach sammeln"] = {
1280979,
1280985,
1280994,
1281066,
1281067,
1281068,
1281071,
1281072,
1281082,
1281083,
1281084,
1281085,
1281086,
1281102,
1281103,
1281104,
1281105,
1281106,
},
["Kunsthandwerk sammeln"] = {
1280980,
1280986,
1280995,
},
["Torbögen sammeln"] = {
1280981,
1280987,
1280993,
},
["Gestuftes Dach sammeln"] = {
1280982,
1280983,
1281003,
1281061,
1281062,
1281063,
1281064,
1281065,
1281092,
1281093,
1281094,
1281095,
1281096,
1281097,
1281098,
1281099,
1281100,
1281101,
},
["Filigranes Fenster sammeln"] = {
1280996,
},
["Pflanzkastenfenster sammeln"] = {
1280997,
},
["Flügelfenster sammeln"] = {
1280998,
},
["Elegante Gaube sammeln"] = {
1280999,
},
["Einfache Spitze sammeln"] = {
1281000,
},
["Facettierte Spitze sammeln"] = {
1281001,
},
["Gewölbte Spitze sammeln"] = {
1281002,
},
["Gewölbtes Phönixfenster - Pflaumenfarben sammeln"] = {
1281004,
},
["Königliches Phönixfenster - Pflaumenfarben sammeln"] = {
1281005,
},
["Gewölbtes Phönixfenster - Dunkelgrau sammeln"] = {
1281006,
},
["Königliches Phönixfenster - Dunkelgrau sammeln"] = {
1281007,
},
["Gewölbtes Phönixfenster - Smaragdgrün sammeln"] = {
1281008,
},
["Königliches Phönixfenster - Smaragdgrün sammeln"] = {
1281009,
},
["Gewölbtes Phönixfenster - Meeresblau sammeln"] = {
1281011,
},
["Königliches Phönixfenster - Meeresblau sammeln"] = {
1281012,
},
["Gewölbtes Phönixfenster - Saphirblau sammeln"] = {
1281014,
},
["Königliches Phönixfenster - Saphirblau sammeln"] = {
1281015,
},
["Königliche Gaube - Pflaumenfarben sammeln"] = {
1281016,
},
["Königliche Gaube - Dunkelgrau sammeln"] = {
1281017,
},
["Königliche Gaube - Smaragdgrün sammeln"] = {
1281018,
},
["Königliche Gaube - Meeresblau sammeln"] = {
1281019,
},
["Königliche Gaube - Saphirblau sammeln"] = {
1281020,
},
["Gewölbte Spitze - Pflaumenfarben sammeln"] = {
1281021,
},
["Gewölbte Spitze - Dunkelgrau sammeln"] = {
1281022,
},
["Gewölbte Spitze - Smaragdgrün sammeln"] = {
1281023,
},
["Gewölbte Spitze - Meeresblau sammeln"] = {
1281024,
},
["Gewölbte Spitze - Saphirblau sammeln"] = {
1281025,
},
["Elegante Gaube - Pflaumenfarben sammeln"] = {
1281027,
},
["Gewölbte Gaube - Pflaumenfarben sammeln"] = {
1281028,
},
["Elegante Gaube - Dunkelgrau sammeln"] = {
1281029,
},
["Gewölbte Gaube - Dunkelgrau sammeln"] = {
1281030,
},
["Elegante Gaube - Smaragdgrün sammeln"] = {
1281031,
},
["Gewölbte Gaube - Smaragdgrün sammeln"] = {
1281032,
},
["Elegante Gaube - Meeresblau sammeln"] = {
1281033,
},
["Gewölbte Gaube - Meeresblau sammeln"] = {
1281034,
},
["Elegante Gaube - Saphirblau sammeln"] = {
1281035,
},
["Gewölbte Gaube - Saphirblau sammeln"] = {
1281036,
},
["Einfache Spitze - Pflaumenfarben sammeln"] = {
1281038,
},
["Facettierte Spitze - Pflaumenfarben sammeln"] = {
1281039,
},
["Robuste Spitze - Pflaumenfarben sammeln"] = {
1281040,
},
["Elegante Spitze - Pflaumenfarben sammeln"] = {
1281041,
},
["Einfache Spitze - Dunkelgrau sammeln"] = {
1281042,
},
["Facettierte Spitze - Dunkelgrau sammeln"] = {
1281043,
},
["Robuste Spitze - Dunkelgrau sammeln"] = {
1281044,
},
["Elegante Spitze - Dunkelgrau sammeln"] = {
1281045,
},
["Einfache Spitze - Smaragdgrün sammeln"] = {
1281046,
},
["Facettierte Spitze - Smaragdgrün sammeln"] = {
1281047,
},
["Robuste Spitze - Smaragdgrün sammeln"] = {
1281049,
},
["Elegante Spitze - Smaragdgrün sammeln"] = {
1281050,
},
["Einfache Spitze - Meeresblau sammeln"] = {
1281051,
},
["Facettierte Spitze - Meeresblau sammeln"] = {
1281052,
},
["Robuste Spitze - Meeresblau sammeln"] = {
1281053,
},
["Elegante Spitze - Meeresblau sammeln"] = {
1281054,
},
["Einfache Spitze - Saphirblau sammeln"] = {
1281056,
},
["Facettierte Spitze - Saphirblau sammeln"] = {
1281057,
},
["Robuste Spitze - Saphirblau sammeln"] = {
1281058,
},
["Elegante Spitze - Saphirblau sammeln"] = {
1281060,
},
["Eleganten Eingang - Pflaumenfarben sammeln"] = {
1281112,
},
["Eleganten Eingang - Dunkelgrau sammeln"] = {
1281113,
},
["Eleganten Eingang - Smaragdgrün sammeln"] = {
1281114,
},
["Eleganten Eingang - Meeresblau sammeln"] = {
1281115,
},
["Eleganten Eingang - Saphirblau sammeln"] = {
1281116,
},
["Prachtvollen Eingang - Pflaumenfarben sammeln"] = {
1281117,
},
["Prachtvollen Eingang - Dunkelgrau sammeln"] = {
1281118,
},
["Prachtvollen Eingang - Smaragdgrün sammeln"] = {
1281119,
},
["Prachtvollen Eingang - Meeresblau sammeln"] = {
1281120,
},
["Prachtvollen Eingang - Saphirblau sammeln"] = {
1281121,
},
["Steinschornstein - Muskat sammeln"] = {
1281125,
},
["Steinschornstein - Rostfarben sammeln"] = {
1281126,
},
["Steinschornstein - Meeresblau sammeln"] = {
1281127,
},
["Steinschornstein - Senffarben sammeln"] = {
1281128,
},
["Steinschornstein - Waldgrün sammeln"] = {
1281129,
},
["Metallschrotteingang - Muskat sammeln"] = {
1281130,
},
["Metallschrotteingang - Rostfarben sammeln"] = {
1281132,
},
["Metallschrotteingang - Meeresblau sammeln"] = {
1281133,
},
["Metallschrotteingang - Senffarben sammeln"] = {
1281134,
},
["Metallschrotteingang - Waldgrün sammeln"] = {
1281135,
},
["Zugbrückeneingang - Rostfarben sammeln"] = {
1281136,
},
["Zugbrückeneingang - Muskat sammeln"] = {
1281137,
},
["Zugbrückeneingang - Meeresblau sammeln"] = {
1281138,
},
["Zugbrückeneingang - Senffarben sammeln"] = {
1281139,
},
["Zugbrückeneingang - Waldgrün sammeln"] = {
1281140,
},
["Überdachten Eingang - Muskat sammeln"] = {
1281141,
},
["Überdachten Eingang - Rostfarben sammeln"] = {
1281142,
},
["Überdachten Eingang - Meeresblau sammeln"] = {
1281143,
},
["Überdachten Eingang - Senffarben sammeln"] = {
1281144,
},
["Überdachten Eingang - Waldgrün sammeln"] = {
1281145,
},
["Waldland sammeln"] = {
1281146,
1281149,
1281152,
},
["Verziertes sammeln"] = {
1281147,
1281150,
1281153,
},
["Stein sammeln"] = {
1281148,
1281151,
1281154,
},
["Waldlandschornstein - Lila sammeln"] = {
1281155,
},
["Waldlandschornstein - Muskat sammeln"] = {
1281156,
},
["Waldlandschornstein - Waldgrün sammeln"] = {
1281157,
},
["Waldlandschornstein - Pflaumenfarben sammeln"] = {
1281158,
},
["Waldlandschornstein - Meeresblau sammeln"] = {
1281159,
},
["Waldlandschornstein - Ockerfarben sammeln"] = {
1281160,
},
["Hohen Reliktschornstein - Lila sammeln"] = {
1281161,
},
["Hohen Reliktschornstein - Muskat sammeln"] = {
1281162,
},
["Hohen Reliktschornstein - Waldgrün sammeln"] = {
1281163,
},
["Hohen Reliktschornstein - Pflaumenfarben sammeln"] = {
1281164,
},
["Hohen Reliktschornstein - Meeresblau sammeln"] = {
1281165,
},
["Hohen Reliktschornstein - Ockerfarben sammeln"] = {
1281166,
},
["Rustikalen Schornstein - Lila sammeln"] = {
1281167,
},
["Rustikalen Schornstein - Muskat sammeln"] = {
1281168,
},
["Rustikalen Schornstein - Waldgrün sammeln"] = {
1281169,
},
["Rustikalen Schornstein - Pflaumenfarben sammeln"] = {
1281170,
},
["Rustikalen Schornstein - Meeresblau sammeln"] = {
1281171,
},
["Rustikalen Schornstein - Ockerfarben sammeln"] = {
1281172,
},
["Verzierten Schornstein - Lila sammeln"] = {
1281173,
},
["Verzierten Schornstein - Muskat sammeln"] = {
1281174,
},
["Verzierten Schornstein - Waldgrün sammeln"] = {
1281175,
},
["Verzierten Schornstein - Pflaumenfarben sammeln"] = {
1281176,
},
["Verzierten Schornstein - Meeresblau sammeln"] = {
1281177,
},
["Verzierten Schornstein - Ockerfarben sammeln"] = {
1281179,
},
["Kurzen Reliktschornstein - Lila sammeln"] = {
1281180,
},
["Kurzen Reliktschornstein - Muskat sammeln"] = {
1281181,
},
["Kurzen Reliktschornstein - Waldgrün sammeln"] = {
1281182,
},
["Kurzen Reliktschornstein - Pflaumenfarben sammeln"] = {
1281183,
},
["Kurzen Reliktschornstein - Meeresblau sammeln"] = {
1281185,
},
["Kurzen Reliktschornstein - Ockerfarben sammeln"] = {
1281186,
},
["Waldlandeingang - Lila sammeln"] = {
1281187,
},
["Waldlandeingang - Muskat sammeln"] = {
1281188,
},
["Waldlandeingang - Waldgrün sammeln"] = {
1281189,
},
["Waldlandeingang - Ockerfarben sammeln"] = {
1281190,
},
["Waldlandeingang - Pflaumenfarben sammeln"] = {
1281191,
},
["Waldlandeingang - Meeresblau sammeln"] = {
1281192,
},
["Verzierten Eingang - Lila sammeln"] = {
1281193,
},
["Verzierten Eingang - Muskat sammeln"] = {
1281195,
},
["Verzierten Eingang - Waldgrün sammeln"] = {
1281196,
},
["Verzierten Eingang - Ockerfarben sammeln"] = {
1281197,
},
["Verzierten Eingang - Pflaumenfarben sammeln"] = {
1281198,
},
["Verzierten Eingang - Meeresblau sammeln"] = {
1281199,
},
["Rustikalen Eingang - Lila sammeln"] = {
1281200,
},
["Rustikalen Eingang - Muskat sammeln"] = {
1281201,
},
["Rustikalen Eingang - Waldgrün sammeln"] = {
1281202,
},
["Rustikalen Eingang - Ockerfarben sammeln"] = {
1281203,
},
["Rustikalen Eingang - Pflaumenfarben sammeln"] = {
1281204,
},
["Rustikalen Eingang - Meeresblau sammeln"] = {
1281205,
},
["Waldlanddach sammeln"] = {
1281206,
1281207,
1281208,
1281209,
1281210,
1281211,
1281224,
1281225,
1281226,
1281227,
1281228,
1281229,
1281242,
1281244,
1281245,
1281246,
1281247,
1281248,
},
["Verziertes Dach sammeln"] = {
1281212,
1281213,
1281214,
1281215,
1281216,
1281217,
1281230,
1281231,
1281232,
1281233,
1281234,
1281235,
1281249,
1281250,
1281251,
1281252,
1281253,
1281254,
},
["Rustikales Dach sammeln"] = {
1281218,
1281219,
1281220,
1281221,
1281222,
1281223,
1281236,
1281237,
1281238,
1281239,
1281240,
1281241,
1281255,
1281256,
1281257,
1281258,
1281259,
1281260,
},
["Waldlandgaube - Lila sammeln"] = {
1281261,
},
["Waldlandgaube - Muskat sammeln"] = {
1281262,
},
["Waldlandgaube - Waldgrün sammeln"] = {
1281263,
},
["Waldlandgaube - Ockerfarben sammeln"] = {
1281264,
},
["Waldlandgaube - Pflaumenfarben sammeln"] = {
1281265,
},
["Waldlandgaube - Meeresblau sammeln"] = {
1281266,
},
["Reliktgaube sammeln"] = {
1281267,
},
["Verzierte Gaube - Lila sammeln"] = {
1281268,
},
["Verzierte Gaube - Muskat sammeln"] = {
1281269,
},
["Verzierte Gaube - Waldgrün sammeln"] = {
1281270,
},
["Verzierte Gaube - Ockerfarben sammeln"] = {
1281271,
},
["Verzierte Gaube - Pflaumenfarben sammeln"] = {
1281272,
},
["Verzierte Gaube - Meeresblau sammeln"] = {
1281273,
},
["Waldlandturm - Lila sammeln"] = {
1281274,
},
["Waldlandturm - Muskat sammeln"] = {
1281275,
},
["Waldlandturm - Waldgrün sammeln"] = {
1281276,
},
["Waldlandturm - Ockerfarben sammeln"] = {
1281277,
},
["Waldlandturm - Pflaumenfarben sammeln"] = {
1281278,
},
["Waldlandturm - Meeresblau sammeln"] = {
1281279,
},
["Verzierten Holzturm - Lila sammeln"] = {
1281280,
},
["Verzierten Holzturm - Muskat sammeln"] = {
1281281,
},
["Verzierten Holzturm - Waldgrün sammeln"] = {
1281282,
},
["Verzierten Holzturm - Ockerfarben sammeln"] = {
1281283,
},
["Verzierten Holzturm - Pflaumenfarben"] = {
1281284,
},
["Verzierten Holzturm - Meeresblau sammeln"] = {
1281285,
},
["Rustikalen Steinturm - Lila sammeln"] = {
1281286,
},
["Rustikalen Steinturm - Muskat sammeln"] = {
1281287,
},
["Rustikalen Steinturm - Waldgrün sammeln"] = {
1281288,
},
["Rustikalen Steinturm - Ockerfarben sammeln"] = {
1281289,
},
["Rustikalen Steinturm - Pflaumenfarben sammeln"] = {
1281290,
},
["Rustikalen Steinturm - Meeresblau sammeln"] = {
1281291,
},
["Rustikalen Holzturm - Lila sammeln"] = {
1281292,
},
["Rustikalen Holzturm - Muskat sammeln"] = {
1281293,
},
["Rustikalen Holzturm - Waldgrün sammeln"] = {
1281294,
},
["Rustikalen Holzturm - Ockerfarben sammeln"] = {
1281295,
},
["Rustikalen Holzturm - Pflaumenfarben sammeln"] = {
1281296,
},
["Rustikalen Holzturm - Meeresblau sammeln"] = {
1281297,
},
["Verzierten Steinturm - Lila sammeln"] = {
1281298,
},
["Verzierten Steinturm - Muskat sammeln"] = {
1281299,
},
["Nalorakks Knurren"] = {
1281300,
},
["Verzierten Steinturm - Waldgrün sammeln"] = {
1281301,
},
["Verzierten Steinturm - Ockerfarben sammeln"] = {
1281302,
},
["Verzierten Steinturm - Pflaumenfarben sammeln"] = {
1281303,
},
["Verzierten Steinturm - Meeresblau sammeln"] = {
1281304,
},
["Waldlandfenster sammeln"] = {
1281305,
},
["Reliktfenster sammeln"] = {
1281306,
},
["Bogenfenster sammeln"] = {
1281307,
},
["Gitterfenster sammeln"] = {
1281308,
},
["Verziertes Fenster sammeln"] = {
1281309,
},
["[no visual][DNT] Target by iceGround within 30s"] = {
1281310,
},
["[no visual][DNT] Target by Calling within 30s"] = {
1281311,
},
["[no visual][DNT] Target by mythic bubble within 30s"] = {
1281312,
},
["[DNT] After Teleport - Maintain Summon"] = {
1281327,
1281497,
},
["Pergament herbeizaubern"] = {
1281335,
1281336,
1281337,
},
["[DNT]Water Higher out of combat"] = {
1281338,
},
["[DNT] Decimus LBR Transition VFX"] = {
1281339,
},
["[DNT] Play Scene + Send Event"] = {
1281344,
},
["[DNT] Despawn Decimus Clone"] = {
1281345,
},
["[DNT] Cancel Convos + Cancel Cutscene Aura"] = {
1281350,
},
["Wave Event Convo B [DNT]"] = {
1281362,
},
["[DNT] Tree B - Present Marker"] = {
1281370,
},
["In Leere getaucht"] = {
1281371,
1281375,
1287837,
},
["Wave Event Convo C [DNT]"] = {
1281384,
},
["Wave Event Convo F [DNT]"] = {
1281385,
},
["Boss Kill RP Event"] = {
1281387,
},
["[DNT] Blue Armor"] = {
1281395,
},
["Uraltes Relikt"] = {
1281397,
1281398,
},
["TESTING VFX [DNT]"] = {
1281400,
},
["Tiefen der Vorsaison von Midnight"] = {
1281407,
1304440,
},
["[DNT] Diver Suit - Speed"] = {
1281414,
},
["[DNT] Red Armor"] = {
1281415,
},
["[DNT] Black Armor"] = {
1281416,
},
["[DNT] White Armor"] = {
1281417,
},
["[DNT] Green Armor"] = {
1281418,
},
["[DNT] Purple Armor"] = {
1281419,
},
["Necro Explosion - Destroyed - Way Smaller [DNT]"] = {
1281422,
},
["Ritual Underway [DNT]"] = {
1281432,
},
["[DNT] Play Soundkit - Invite Guest Kill Credit Sound"] = {
1281433,
},
["Carrying items [DNT]"] = {
1281451,
},
["Leerenausbrüche"] = {
1281453,
},
["Umbralschneide"] = {
1281468,
},
["Fel Channeling [DNT]"] = {
1281476,
},
["[DNT] Conversations"] = {
1281487,
1281492,
1281493,
1281494,
1281495,
1287239,
1288860,
},
["[DNT] Sitting"] = {
1281489,
},
["[DNT] Flower Invis Bunny FX"] = {
1281491,
},
["Kosmetisches Stück"] = {
1281498,
1281505,
1281507,
1281508,
1306322,
1306324,
1306326,
1306331,
},
["[DNT] Achievement - A Most Violent Loa"] = {
1281499,
},
["[DNT] Bee Pings Flowers"] = {
1281500,
},
["[DNT] Ping Star"] = {
1281501,
},
["[DNT] Flowers Pollinated Aura"] = {
1281502,
},
["[DNT] Flowers Pollinated Cover"] = {
1281504,
},
["Notschild"] = {
1281506,
},
["Raserei des Beschützers"] = {
1281509,
1281510,
1292350,
1292379,
1292380,
1292382,
1292386,
1292392,
1292413,
1292414,
1292415,
1292416,
1292418,
1292421,
1292422,
1292425,
1292472,
1292473,
},
["[DNT] Give Ability - Command Lynx - Aura"] = {
1281514,
},
["Luchs befehligen"] = {
1281515,
},
["Leerenerfüllte Waffe"] = {
1281517,
1281760,
},
["Auslöschungsrausch"] = {
1281533,
1281534,
},
["Necro Light Chest [DNT]"] = {
1281571,
},
["Ernteführer"] = {
1281572,
1281573,
},
["Leerenlichtbindungen"] = {
1281574,
1281580,
},
["Gravitationshieb"] = {
1281582,
},
["Schlangenmörder"] = {
1281600,
},
["Blitzsturzflug"] = {
1281602,
},
["[DNT]On Enter Combat Jump Charge"] = {
1281654,
},
["Beinahe erwischt"] = {
1281658,
},
["Noot helfen"] = {
1281659,
},
["[DNT] Zul'jarra Fight Complete"] = {
1281660,
},
["[DNT] Noot Talk"] = {
1281661,
},
["[DNT] Despawn Noot Summon"] = {
1281662,
},
["[DNT] No Monologuing"] = {
1281664,
},
["[DNT] Zul'jarra Guardian"] = {
1281665,
},
["[DNT] Zul'jarra maintain"] = {
1281666,
},
["[DNT] Cancel Flamethrower"] = {
1281668,
},
["Verzauberter Kristall von Silbermond"] = {
1281676,
},
["Vorratskiste von Silbermond"] = {
1281677,
},
["Verzauberte thalassische Laterne"] = {
1281678,
},
["Verzauberter thalassischer Foliant"] = {
1281679,
},
["Verzaubertes Briefpapierset"] = {
1281680,
},
["[DNT] 6"] = {
1281681,
},
["[DNT] Spell 1"] = {
1281683,
},
["[DNT] Spell 2"] = {
1281684,
},
["[DNT] 3"] = {
1281685,
},
["[DNT] 4"] = {
1281686,
1281687,
1281688,
},
["Umsorgen"] = {
1281689,
},
["Jan'alais Atem"] = {
1286857,
},
["[DNT] Palim died"] = {
1281697,
},
["Ping 10yd [DNT]"] = {
1281698,
},
["Ping Vision [DNT]"] = {
1281699,
},
["Ping Anywhere [DNT]"] = {
1281700,
},
["Ab nach oben!"] = {
1281715,
},
["Portal zu den Feen"] = {
1281721,
1281722,
1281723,
1281732,
1281733,
1281741,
1281753,
1281754,
1281755,
1281757,
},
["Eisiger Strahl"] = {
1281724,
1292229,
1293931,
1293932,
1294119,
},
["<DNT> Fog Turned On"] = {
1281726,
},
["[DNT] Periodic Test Spell"] = {
1281746,
},
["Beobachtungsplatz"] = {
1281747,
},
["12.1 Delves - TwilightsBlade02 - V04 - Snake: Feign Death"] = {
1281752,
},
["[DNT] Mass Flower Sparkles"] = {
1281768,
},
["Vorratspaket des eifrigen Schülers"] = {
1281792,
},
["Stürmender Orkan"] = {
1281841,
},
["Tobendes Schmettern – kleines Ziel"] = {
1281850,
},
["Konstellarium"] = {
1281855,
},
["[DNT] Cancel All Convos + Cancel ALO TLS"] = {
1281877,
},
["[DNT] Spell 2A"] = {
1281892,
},
["[DNT] Spell 2B"] = {
1281893,
},
["[DNT] Spell 2C"] = {
1281894,
},
["[DNT] Spell 2D"] = {
1281895,
},
["[DNT]Wind Wall Visual"] = {
1281904,
1319198,
},
["Seuchenschaum"] = {
1281907,
1281910,
1282078,
1295672,
},
["Hartnäckiger Wind"] = {
1281919,
},
["Ula'tek Gegengift A"] = {
1281936,
},
["Ula'tek Gegengift B"] = {
1281938,
},
["Ula'tek Gegengift C"] = {
1281939,
},
["12.1 Delves - Mixed01 - V04 - Envenomed Denizen: Interact"] = {
1281944,
},
["12.1 Delves - Mixed01 - V04 - Envenomed Denizen: Spawn Spell"] = {
1281968,
},
["[DNT] Disable VO"] = {
1281970,
1311011,
},
["[DNT] Credit Timer and Convo cleanup"] = {
1281977,
},
["Range Buff [DNT]"] = {
1281980,
},
["Fade to Black [DNT]"] = {
1281983,
},
["Ride Me [DNT]"] = {
1281984,
1281985,
},
["Teleport to Ground [DNT]"] = {
1281989,
},
["Threat Reduction [DNT]"] = {
1281990,
},
["Update All - Self [DNT]"] = {
1281992,
},
["Dummy - Zul'jan Boss - Visibility Aura [DNT]"] = {
1281993,
},
["[DNT] Teleport to Korthia"] = {
1281996,
},
["Erinnert"] = {
1281998,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Bench - onSpawn"] = {
1282003,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Bench - Exit"] = {
1282015,
},
["Beschworene Bank"] = {
1282100,
},
["Beschwörung Hinzufügen 06"] = {
1282025,
1282026,
},
["[DNT] Mask VFX"] = {
1282030,
},
["Flag Tracker [DNT]"] = {
1282033,
},
["Vorasius"] = {
1282041,
},
["Gefallener König Salhadaar"] = {
1282042,
},
["Belagerungswaffe"] = {
1282045,
},
["[DNT] Switch Seat Dummy"] = {
1282063,
},
["[DNT]Stabilizing Singularity"] = {
1282064,
},
["[DNT] Tomb Time"] = {
1282066,
1282072,
},
["Blick von Ula'tek"] = {
1282084,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Bench - NOT WALKING"] = {
1282079,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Bench - WALKING"] = {
1282088,
},
["[DNT] Soulcoil FX - Base"] = {
1282098,
},
["[DNT] Despawn Tomb Time"] = {
1282101,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Bench - Temp Root"] = {
1282104,
},
["[DNT] Revert Objective Test"] = {
1282107,
},
["Altblütennektar"] = {
1282111,
},
["Adaptive Infektion"] = {
1282159,
1282184,
},
["Flammen von Atal'Utek"] = {
1282118,
1308806,
},
["[dnt] Quest Item Usable"] = {
1282121,
},
["Verzweifelter Sprung"] = {
1282139,
1282140,
1285968,
},
["[DNT] Alndust Split"] = {
1282142,
},
["[DNT] Housing - Tutorials - Feathering the Nest Failsafe - Launch"] = {
1282145,
},
["[DNT] Feathering the Nest Failsafe"] = {
1282146,
},
["[DNT] Cancel Spear Aura"] = {
1282150,
},
["[DNT] This Old Hearth Fixup"] = {
1282153,
},
["[DNT] Summon Nightmare Cache"] = {
1282157,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Hourglass"] = {
1282158,
},
["Blühender Ausbruch"] = {
1282160,
1282161,
1282163,
1282164,
1282165,
1282166,
1282198,
1282199,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Hourglass - Start"] = {
1282169,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Hourglass - Countdown"] = {
1282172,
},
["Leerenapokalypse"] = {
1282190,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Hourglass - Reset"] = {
1282192,
},
["Nalorakk Tears Snake [DNT]"] = {
1282194,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Hourglass - Pause"] = {
1282196,
},
["[DNT] Cancel Clientscene + Abandon Vehicle (No Teleport)"] = {
1282197,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Hourglass - Add Minute"] = {
1282200,
},
["Stärke in den Schatten"] = {
1282201,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Hourglass - Subtract Minute"] = {
1282205,
},
["Sprache: Hara'ni"] = {
1282215,
},
["Collect DO NOT USE - new asset coming - Well-Lit Incontinental Couch"] = {
1282216,
},
["Cosmetic - On Fire [DNT]"] = {
1282219,
1303784,
},
["Cleanup After Cutscene SFO - Cancel Version [DNT]"] = {
1282220,
},
["[DNT] Give Vista Point Rep"] = {
1282224,
1282225,
1282226,
1282227,
},
["Aufgespießt!"] = {
1282228,
},
["[DNT]Light Source"] = {
1282230,
},
["[DNT] Talking Head: Scenario C3 S2"] = {
1282255,
},
["[DNT] Talking Head: Scenario C4 S2"] = {
1282257,
},
["[DNT] Talking Head: ZA Scenario C1 S4"] = {
1282261,
},
["Zweiter Schnitt"] = {
1282271,
1282417,
},
["12.1 Delves - Mixed01 - V04 - Envenomed Denizen: Turn Evil"] = {
1282273,
},
["[DNT] Backup Tomb Time"] = {
1282277,
},
["Beute gepackt"] = {
1282285,
},
["Flüchtiges Gift"] = {
1282419,
1292156,
1292157,
1292287,
1292289,
1292576,
1310005,
},
["Lichtblütenflut"] = {
1282296,
},
["[DNT] No Tokka"] = {
1282297,
},
["Ofis Blitzfamiliar"] = {
1282299,
},
["Ofis Blitzfamiliar beschwören"] = {
1282310,
},
["Atal'Uteks Entladung"] = {
1282313,
1308975,
},
["[DNT] Cosmetic - Light Explosion Self"] = {
1282341,
},
["Cosmetic - TRIBUTE - Chris Burnett - Hold Magnifying Glass [DNT]"] = {
1282342,
},
["[DNT] Charter Quest Relaunch"] = {
1282349,
},
["Unerbittlicher Mahlstrom"] = {
1282364,
},
["Enc 0 Immune (DNT)"] = {
1282370,
},
["Eine überladene Manazelle tragen"] = {
1282371,
1283545,
},
["[DNT] Toss Honeycomb - Aura"] = {
1282376,
},
["[DNT] Toss Honeycomb - Impact Damage"] = {
1282378,
},
["Kosmetisch - Alphastatus 15% mit Verstohlenheit"] = {
1282379,
},
["Honigwabe werfen"] = {
1282388,
},
["Scenario Transition - Apply [DNT]"] = {
1282391,
},
["Scenario Transition - Cancel [DNT]"] = {
1282392,
},
["Sickerndes Blut"] = {
1282427,
1282480,
1282499,
},
["Eine überladene Manazelle erschaffen"] = {
1282438,
1283540,
},
["Sylvar anpingen"] = {
1282439,
},
["[DNT] Event Bonus - Random Event Triggered"] = {
1282443,
1282445,
1282446,
},
["Lichtschwindel"] = {
1282462,
},
["AI Brains - Talk, Question, Yes, No [STANDING] - Pt 01 - Breakable [DNT]"] = {
1282472,
},
["[dnt] Idago Freed Sound"] = {
1282479,
},
["Fänge des Gewundenen Altars"] = {
1282487,
1282500,
1282526,
1283242,
1289895,
1306584,
1306586,
},
["Gabe der Hartnäckigkeit"] = {
1282488,
1282490,
},
["Gabe des Eifers"] = {
1282491,
1282492,
},
["Gabe des Wohlstands"] = {
1282493,
1282494,
1286184,
1286218,
},
["Gabe des Ruhms"] = {
1282496,
1282497,
},
["[DND] Throne - Enter - Summon Clone"] = {
1282514,
},
["Zwillingsfangtoxin"] = {
1282520,
},
["[DNT] Restored Coffer Key"] = {
1282521,
1282530,
},
["Kosmetisch - Verwendet Schraubenschlüssel unterbrechbar"] = {
1282575,
},
["Geisterselbstmord"] = {
1282578,
},
["Kälteblaster basteln"] = {
1282583,
},
["[DNT] Cosmetic - Holy Meditation"] = {
1282584,
},
["Strahler fallenlassen"] = {
1282586,
},
["Quellen des Wahnsinns"] = {
1282613,
1282673,
},
["Säckchen beschwören"] = {
1282592,
},
["[DNT] Loot Summon to Threat List"] = {
1282594,
},
["Katalytische Galle"] = {
1282874,
1282931,
},
["Unterbrochenes Mana"] = {
1282604,
},
["[DNT] Cosmetic - Scroll check"] = {
1282614,
},
["[PH] Attacker Aura - Tree B"] = {
1282630,
},
["[PH] Attacker Aura - Heating Up - Tree B"] = {
1282632,
},
["12.1 Delves - All - Ula'tek Poison Pool: Spawn Spell, Large, Low"] = {
1282637,
},
["12.1 Delves - All - Ula'tek Poison Pool: Spawn Spell, Low"] = {
1282640,
},
["[DNT] Alayshen Read Idle"] = {
1282641,
},
["[DNT] Backup"] = {
1282644,
},
["[DNT] Cosmetic - Holy Scroll v2"] = {
1282645,
},
["[DNT] Cosmetic - Holyfire Hand"] = {
1282652,
1312031,
},
["Aus nächster Nähe"] = {
1282658,
},
["12.0.1_[TAZ] Play Bartender Cameo Timeline Scene (DNT)"] = {
1282669,
},
["Unter Zeitdruck"] = {
1282696,
},
["Patrouillen"] = {
1282714,
1291109,
},
["Besudelte Leichen"] = {
1282739,
},
["[DNT] Encounter - Despawn unit if no active encounter"] = {
1282772,
},
["Aufsteigender Leerenkern"] = {
1282778,
},
["Aufsteigend leerengeschmiedet"] = {
1282784,
1282787,
1282876,
},
["[DNT] Jump to Surface"] = {
1282833,
},
["[DNT] Jump to Surface - Knockback"] = {
1282835,
},
["[DNT] Jump to Surface - LOS Check"] = {
1282838,
1282840,
},
["Grals Watstiefel"] = {
1282846,
},
["Fade Region [DNT]"] = {
1282847,
1282850,
1282858,
},
["[DNT] 12.1 - Housing - Endeavor - Ohn'ahran Plains - Teleport (RPS)"] = {
1282855,
},
["Leylinienexplosion"] = {
1282880,
},
["Situationen des großen Stylechecks"] = {
1282881,
},
["Transmogrifikationsset des großen Stylechecks anlegen"] = {
1282882,
},
["12.1 Delves - TwilightsBlade01 - V04 - Bottomless Pit: Spawn Spell"] = {
1282884,
},
["Widerwärtiger Biss"] = {
1282892,
1300263,
},
["12.1 Delves - TwilightsBlade01 - V04 - Boss: Arrival"] = {
1282896,
},
["DNT [Send Event]"] = {
1282898,
},
["[DNT] Cosmetic - Diver Helm"] = {
1282900,
},
["Sitzen und Angeln"] = {
1282907,
},
["[DNT] Port to Orgrimmar"] = {
1282908,
},
["[DNT] Port to Stormwind"] = {
1282910,
},
["[DNT] Flag Tracking Quest - 95247"] = {
1282912,
},
["[DNT] - BETA - Flag Unlock Content Scaling"] = {
1282922,
},
["[DNT] Talking Head: ZA Scenario C3 S3"] = {
1282923,
},
["Tormarkierer"] = {
1282928,
1291124,
1291125,
1291126,
},
["Stürmischer Seelenquell"] = {
1282932,
1282934,
1282942,
1282963,
},
["[DNT] Ambush Alert"] = {
1282933,
},
["[DNT] Boss Emote - Ambush"] = {
1282939,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - Stat - Excellence"] = {
1282940,
1294416,
1294418,
1294425,
},
["Streuschwäche"] = {
1282944,
},
["Schatz des Helden"] = {
1282946,
},
["Toröffner"] = {
1282952,
1282958,
1291127,
1291128,
1291129,
},
["Torwächter"] = {
1282959,
},
["Torprüfung"] = {
1282960,
1282961,
1282962,
},
["Sturmstreukugeln"] = {
1282967,
1282970,
},
["[DNT] Throw Treat"] = {
1282988,
},
["[DNT] Bakar Snags Treat"] = {
1282989,
},
["[DNT] Feed Credit Ping"] = {
1282992,
},
["[DNT] Shark Explode"] = {
1282998,
},
["[DNT] Shark Explode - Scale"] = {
1282999,
},
["[DNT] Talking Head: Scenario C3 S4"] = {
1283000,
},
["Maximale Gaben erhalten"] = {
1283004,
},
["[DNT] Shark Explode - Missiles"] = {
1283015,
},
["[DNT] Kill Credit - Agility Course - Checkpoint"] = {
1283025,
},
["[DNT] Kill Credit - Agility Course - End"] = {
1283026,
},
["Trigger IGC - TSA [DNT]"] = {
1283035,
},
["Leygespaltener Himmel"] = {
1283036,
},
["[DNT] Feed - Override Aura"] = {
1283056,
},
["[DNT] Kill Credit: Shark"] = {
1283059,
},
["[DNT Spawn Storm LT"] = {
1283063,
},
["Sszorak"] = {
1283077,
},
["Mutagene Monstrosität"] = {
1283090,
},
["[DNT] Consumptor Summon On Matrean - Periodic Aura"] = {
1283091,
},
["Mutantenregeneration"] = {
1283094,
},
["12.1 Delves - TwilightsBlade01 - V04 - Intro NPC: Taxi Cast"] = {
1283099,
},
["12.1 Delves - TwilightsBlade01 - V04 - Intro NPC: Taxi Arrival"] = {
1283102,
},
["[DNT]Energize Whole"] = {
1283125,
},
["[DNT]Energize start"] = {
1283126,
},
["Giftiger Griff"] = {
1283131,
},
["Durchnässende Woge"] = {
1283149,
},
["Aufsteigende Leerensplitter kombinieren"] = {
1283168,
},
["[DNT] Toxic Water"] = {
1283230,
},
["12.1 Delves - TwilightsBlade01 - V04 - Quest Target A: Spawn Spell"] = {
1283232,
},
["12.1 Delves - TwilightsBlade01 - V04 - Quest Target A1: Interact"] = {
1283235,
},
["GENERIC Spell Visual: Poof"] = {
1283240,
},
["[DNT] Wolf Pup Color Shift"] = {
1283245,
1283445,
1283446,
1283449,
1283451,
},
["Netzmagier beschwören"] = {
1283246,
},
["12.1 Delves - TwilightsBlade01 - V04 - Quest Target A2: Interact"] = {
1283256,
},
["[dnt] Arcane Conduit Knockback"] = {
1283259,
},
["[DNT] Convo end"] = {
1283261,
},
["12.1 Delves - TwilightsBlade01 - V04 - Quest Target A3: Interact"] = {
1283262,
},
["12.1 Delves - TwilightsBlade01 - V04 - Quest Target A4: Interact"] = {
1283263,
},
["12.1 Delves - TwilightsBlade01 - V04 - Quest Target A5: Interact"] = {
1283264,
},
["Stop Timeline Scene (DNT)"] = {
1283274,
},
["Ziel angreifen"] = {
1283282,
},
["Geisterzusammenhalt"] = {
1283291,
1283292,
1283294,
1283302,
1283309,
},
["Die erzürnten Gezeiten"] = {
1283296,
1299530,
},
["Geschwächter Alnstaubschutz"] = {
1283314,
},
["Kontrolliert die Schreine"] = {
1283317,
},
["Lichtlethargie"] = {
1283367,
},
["Subduer Cleanup [DNT]"] = {
1283369,
},
["Segenslichtsplitter"] = {
1283378,
},
["Reliktüberladung"] = {
1283381,
},
["[DNT] Gate Visual"] = {
1283383,
1283384,
},
["[DNT] Gather Zapgut Glands"] = {
1283388,
},
["Mana auswürgen"] = {
1283396,
1283397,
},
["Teleportstrahl"] = {
1283411,
},
["12.1 Delves - TwilightsBlade01 - V04 - Placed T1s: Spawn [Periodic Missile]"] = {
1283408,
},
["AI Brain - Generic - Spell Visual: Sleep"] = {
1283415,
},
["Hierhin bewegen"] = {
1283417,
},
["Endspiel von Midnight"] = {
1283431,
},
["12.1 Delves - TwilightsBlade01 - V04 - Intro Taxi: Convo"] = {
1283438,
},
["Endspiel-Pop-up"] = {
1283440,
},
["12.1 Delves - TwilightsBlade01 - V04 - Intro Taxi: Go T3 Patrol"] = {
1283450,
},
["[DNT] Ping Stray for Flee"] = {
1283452,
},
["Läufer der Gnome"] = {
1283453,
1283454,
},
["[DNT] Flying Ethereal Ping"] = {
1283456,
},
["Gute Arbeit!"] = {
1283458,
},
["Alnstaubschauer"] = {
1283468,
},
["Alnstaubschutz"] = {
1283469,
},
["[dnt] Channel: Anguish Beam to Target (reversed)"] = {
1283472,
},
["Erloschener Glaube"] = {
1283473,
},
["[DNT] Clone Stray"] = {
1283516,
},
["[DNT] Stray Befriended"] = {
1283518,
},
["Nexusboot"] = {
1283519,
},
["Streuner streicheln"] = {
1283524,
},
["[dnt] Imbuing"] = {
1283526,
},
["[DNT] Player Cred for Stray Dropoff"] = {
1283528,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - View Chest"] = {
1283532,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Summon"] = {
1283534,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Spawn [Periodic]"] = {
1283537,
},
["Nexusrückkopplung"] = {
1283538,
},
["Nexusbarriere"] = {
1283539,
1283543,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - Stat - Victory"] = {
1283548,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman A: Summon"] = {
1283551,
},
["Energie erschöpft"] = {
1283554,
},
["Infiltriert!"] = {
1283556,
},
["Schräge \"Zutat\" tragen"] = {
1283560,
1284223,
1284224,
1284225,
1307689,
1307693,
},
["12.1 Delves - TwilightsBlade01 - V04 - Oddball Ingredient, Boot: Summon"] = {
1283562,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Throw Ingredient, Boot"] = {
1283569,
},
["Giftpfützenfalle"] = {
1283609,
1283610,
1283617,
},
["Death Knight - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283621,
},
["Death Knight - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283622,
},
["[DNT] Talking Head: ZA Scenario C1 S2"] = {
1283624,
},
["Demon Hunter- Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283625,
},
["Demon Hunter- Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283628,
},
["Hunter- Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283629,
},
["Hunter- Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283630,
},
["Mage - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283634,
},
["Mage - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283635,
},
["Rogue - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283637,
},
["Rogue - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283639,
},
["Warlock - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283640,
},
["Warlock - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283641,
},
["Warrior - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283642,
},
["Warrior - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283643,
},
["Set Health 75%, No Regen - Self [DNT]"] = {
1283645,
},
["Druid - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283647,
},
["Druid - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283648,
},
["Druid - Midnight PrePatch - 11.2 Class Set 2pc - Healing"] = {
1283649,
},
["Druid - Midnight PrePatch - 11.2 Class Set 4pc - Healing"] = {
1283650,
},
["Evoker - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283651,
},
["Evoker - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283652,
},
["Evoker - Midnight PrePatch - 11.2 Class Set 2pc - Healing"] = {
1283653,
},
["Evoker - Midnight PrePatch - 11.2 Class Set 4pc - Healing"] = {
1283654,
},
["Shaman - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283655,
},
["Shaman - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283656,
},
["Shaman - Midnight PrePatch - 11.2 Class Set 2pc - Healing"] = {
1283657,
},
["Shaman - Midnight PrePatch - 11.2 Class Set 4pc - Healing"] = {
1283658,
},
["Paladin - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283659,
},
["Paladin - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283660,
},
["Liebster Spielzeugfavorit"] = {
1283661,
1284438,
},
["Paladin - Midnight PrePatch - 11.2 Class Set 2pc - Healing"] = {
1283662,
},
["Paladin - Midnight PrePatch - 11.2 Class Set 4pc - Healing"] = {
1283663,
},
["Monk - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283664,
},
["Monk - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283665,
},
["Monk - Midnight PrePatch - 11.2 Class Set 2pc - Healing"] = {
1283666,
},
["Monk - Midnight PrePatch - 11.2 Class Set 4pc - Healing"] = {
1283667,
},
["Priest - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283668,
},
["Priest - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283669,
},
["Priest - Midnight PrePatch - 11.2 Class Set 2pc - Healing"] = {
1283670,
},
["Priest - Midnight PrePatch - 11.2 Class Set 4pc - Healing"] = {
1283671,
},
["[DNT] Cage"] = {
1283674,
},
["[DNT] Vehicle 01 - Maintain"] = {
1283676,
1285887,
},
["[DNT] Vehicle 01 - Summon"] = {
1283677,
1285886,
},
["Generic: Turn-in Circle, Cyan"] = {
1283682,
},
["[PH] Fire Bomb"] = {
1283686,
1283688,
1283694,
},
["Aufsteigender Nullhammer"] = {
1283706,
1283779,
},
["[DNT] Poison Missile Cosmetic"] = {
1283714,
},
["Kaparaschmettern"] = {
1283722,
},
["Nach Streuner sehen"] = {
1283724,
},
["Portal [DNT]"] = {
1283728,
},
["Zu Astalors Sanktum teleportieren"] = {
1283730,
},
["Requisitenjagd, Fallenwahl: Sphäre der Leere"] = {
1283748,
},
["[DNT] Ping Stray for Follow"] = {
1283752,
},
["Ertrag des Sieges"] = {
1283753,
},
["Preis des Sieges"] = {
1283754,
},
["Requisitenjagd, Fallenwahl: Sandfalle"] = {
1283759,
},
["Requisitenjagd, Fallenwahl: Rauch und Spiegel"] = {
1283760,
},
["Requisitenjagd, Fallenwahl: Singvogel"] = {
1283762,
},
["[dnt] Health reduction no regen"] = {
1283764,
},
["[DNT] Script-Spawned Creature Monitor"] = {
1283766,
},
["Hungerndes Oblivium transmutieren"] = {
1283781,
},
["12.0.5 Prop Hunt - Reward Chest - No Reward"] = {
1283789,
},
["Blählungenblase"] = {
1283803,
1283804,
},
["[DNT] Walkable Pup Poops"] = {
1283812,
},
["[DNT] Ping Walkable Pup"] = {
1283813,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Complete Spawn Spell"] = {
1283815,
},
["Welpen anleinen"] = {
1283819,
1287395,
},
["[DNT] Ping Leasher"] = {
1283820,
},
["Rücksetzprüfung"] = {
1283824,
1283827,
},
["[DNT] Player Cred for Poop Pickup"] = {
1283826,
},
["Scharfaxt"] = {
1283832,
1283834,
1283836,
1283839,
1283840,
1283841,
1285017,
1301081,
1301111,
1301112,
1301113,
1301114,
1302130,
1311619,
1312846,
},
["Leckerlistationsbreitschaft"] = {
1283833,
},
["[DNT] Companion Roc Mount - Master - Audio"] = {
1283845,
},
["Guard Salute (DNT)"] = {
1283848,
},
["[DNT] Companion Roc Mount - Head - Avian"] = {
1283851,
},
["[DNT] Companion Roc Mount - Head - Feline"] = {
1283852,
},
["[DNT] Companion Roc Mount - Head - Draconic"] = {
1283853,
},
["12.0.5 Event - Prop Hunt - Winner's Podium - Stats - Last Hider Traveled"] = {
1283859,
},
["Summon Attendant (DNT)"] = {
1283863,
1283864,
},
["12.0.5 Event - Prop Hunt - Winner's Podium - Stats - Highest Hider Traveled"] = {
1283865,
},
["Regelmäßig aufgeregter Erdelementar"] = {
1283879,
},
["[DNT] Travel Pack"] = {
1283880,
},
["[DNT] Cooldown Always Secret Test Spell"] = {
1283884,
},
["[DNT] Cooldown Never Secret Test Spell"] = {
1283885,
},
["Raster erschaffen"] = {
1283886,
},
["[DNT] Aura Never Secret Test Spell"] = {
1283888,
},
["Magierraster - Wandteil"] = {
1283890,
},
["Sehr großer Stein"] = {
1283893,
},
["[DNT] Aura Always Secret Test Spell"] = {
1283894,
},
["[DNT] Spell Cast Always Secret Test Spell"] = {
1283895,
},
["[DNT] Spell Cast Never Secret Test Spell"] = {
1283896,
},
["12.0.5 Prop Hunt - Winner's Podium - LABEL - Last Hider Traveled"] = {
1283898,
},
["12.0.5 Prop Hunt - Winner's Podium - LABEL - Highest Hider Traveled"] = {
1283900,
},
["[DNT] Hawkstrider Packs"] = {
1283902,
},
["Invasion der Nemesis"] = {
1283918,
},
["Den Hintereingang des Hotels nutzen (DNT)"] = {
1283927,
},
["[DNT] Accept Treats"] = {
1283931,
},
["Abyssischer Griff"] = {
1283940,
1283945,
1303400,
1303593,
1303595,
},
["Verdichtende Magie"] = {
1283942,
},
["Reinigungsschub"] = {
1283944,
},
["Heilüberfluss"] = {
1283946,
},
["Schnelle Magie"] = {
1283947,
},
["Davonflitzen"] = {
1283948,
},
["Rituelle Resilienz"] = {
1283951,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Cancel Spawn Spell"] = {
1283953,
},
["12.1 Delves - TwilightsBlade01 - V04 - T1 Melee Dupe: Spawn Spell"] = {
1283957,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron 2: Throw Ingredient"] = {
1283967,
},
["Rituelle Macht"] = {
1283983,
},
["Boss der Verschlingenden Schar"] = {
1283997,
},
["<DNT> Future Power"] = {
1284003,
1284004,
1284135,
1284136,
1284142,
1284143,
1284149,
1284150,
1284157,
1284158,
1284161,
1284162,
},
["Zerbrechlichkeit"] = {
1284474,
1288765,
1288767,
},
["Korb tragen"] = {
1284028,
},
["Seelenwinderbrunnen"] = {
1284032,
1285620,
1285623,
1300735,
},
["Seelenwinderritual"] = {
1284033,
1288780,
1290407,
},
["Entschlungene Wut"] = {
1284034,
},
["Teleportiert nach Uldaman"] = {
1284037,
},
["[DNT] Dead Fish Poison Cosmetic"] = {
1284047,
},
["[DNT] Push Loot: Zapgut Gland"] = {
1284051,
},
["[DNT] Ping Zapgut Gland"] = {
1284052,
},
["[DNT] Summon Zapgut Gland"] = {
1284053,
},
["[DNT] Zapgut Gland Cosmetic"] = {
1284057,
},
["[DNT] Create Area Trigger @ Eel Dest"] = {
1284058,
},
["Strahlungswelle"] = {
1284059,
},
["[DNT] Push Loot: Zapgut Gland - Dummy Missile"] = {
1284065,
},
["Dissonante Reflexionen"] = {
1284081,
},
["Dissonante Reflexion"] = {
1284082,
1289906,
},
["[DNT] Alliance Pup Guardian"] = {
1284088,
},
["Welpen ausführen"] = {
1284089,
1284100,
1291661,
1306222,
1306223,
},
["Mount Fix Up (DNT)"] = {
1284090,
},
["Bindender Nebel"] = {
1284101,
1284104,
1284105,
1284106,
},
["[DNT] Horde Pup Guardian"] = {
1284099,
},
["Sperrfeuer der Besessenheit"] = {
1284103,
1292055,
1306988,
},
["Aushöhlende Stöße"] = {
1284110,
},
["Leicht ausgehöhlt"] = {
1284120,
},
["Stark ausgehöhlt"] = {
1284121,
},
["Sehr stark ausgehöhlt"] = {
1284122,
},
["Tentakelgriff"] = {
1284130,
},
["Langsames Wachstum"] = {
1284131,
},
["Ausgetrocknete Leichen"] = {
1284132,
},
["Schriftrolle gegeben"] = {
1284134,
},
["Segensinterferenz"] = {
1284137,
},
["Stärkungstausch"] = {
1284138,
},
["Überwältigender Schutz"] = {
1284139,
},
["Durchschneiden"] = {
1284140,
},
["Rituelle Vielseitigkeit"] = {
1284141,
},
["Unter den Wächtern"] = {
1284144,
},
["Normaler Kampf"] = {
1284145,
},
["Eigene Angelegenheiten"] = {
1284146,
},
["Gefährliche Entfernung"] = {
1284147,
},
["Geistverblassen"] = {
1284151,
},
["Umgekehrte Magie"] = {
1284152,
},
["Bannerbalance"] = {
1284153,
},
["Mit der Armee anlegen"] = {
1284154,
},
["Rituelles Geschick"] = {
1284155,
},
["Besinnlich"] = {
1284159,
},
["Geistiges Bewusstsein"] = {
1284160,
},
["Weniger unterdrückende Magie"] = {
1284163,
},
["[DNT] Interstitial 02 - Complete"] = {
1284170,
},
["Magische Lücken"] = {
1284171,
},
["Zusätzliche Gefahren"] = {
1284172,
},
["Verringerte Gefahren"] = {
1284173,
},
["Tiefenschatzsuche"] = {
1284174,
},
["Überwältigende Schätze"] = {
1284175,
},
["[DNT] Arm Clue"] = {
1284184,
},
["[DNT] Collar Clue"] = {
1284185,
},
["Geist erscheint"] = {
1284186,
},
["Aura: Kann Schuppen anklicken"] = {
1284187,
},
["Aura: Kann Eingeweide anklicken"] = {
1284188,
},
["Aura: Kann Perle anklicken"] = {
1284189,
},
["Beißendes Gemisch"] = {
1284190,
},
["Lebendiges Gift"] = {
1284207,
1284430,
1284431,
1284432,
1284445,
1284446,
1284455,
1291368,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron 3: Throw Ingredient"] = {
1284218,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron 5: Throw Ingredient"] = {
1284219,
},
["Segen der abyssischen Macht"] = {
1284220,
},
["[DNT] Flag Havoc Tracking Event"] = {
1284233,
},
["Giftgerinnung"] = {
1284252,
1284429,
1284454,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Missile, Boot"] = {
1284283,
},
["Push Loot Hastily Written Note J (DNT)"] = {
1284284,
},
["Push Loot Hastily Written Note N (DNT)"] = {
1284285,
},
["Push Appropriate Letter (DNT)"] = {
1284286,
},
["[DNT] Talking Head: Scenario C4 S4"] = {
1284301,
},
["Ins Feuer werfen"] = {
1284304,
},
["Zutaten hinzufügen"] = {
1284342,
},
["[DNT] Cancel Function Auras"] = {
1284351,
},
["[DNT] Ingredient Ping"] = {
1284354,
},
["[DNT] Ofi Summon"] = {
1284360,
},
["[DNT] No more Ofi"] = {
1284364,
},
["Ei fixieren"] = {
1284378,
},
["Junge"] = {
1284380,
},
["[DNT] Cosmetic Poof"] = {
1284387,
},
["[DNT] Ping Friends"] = {
1284388,
},
["Summoning VFX [DNT]"] = {
1284390,
},
["Shrine Missiles VFX [DNT]"] = {
1284391,
},
["Activate Summoning 1 [DNT]"] = {
1284392,
},
["Activate Summoning 2 [DNT]"] = {
1284393,
},
["Summoned Skeleton VFX [DNT]"] = {
1284395,
},
["Summoning Unit VFX [DNT]"] = {
1284396,
},
["Wave Event Convo 0 [DNT]"] = {
1284397,
},
["Play StayAwhile ERP 1 [DNT]"] = {
1284412,
},
["Play StayAwhile ERP 2 [DNT]"] = {
1284413,
},
["Play StayAwhile TRO 2 [DNT]"] = {
1284414,
},
["Play StayAwhile TRO 1 [DNT]"] = {
1284415,
},
["Abandon Quest / Complete Quest [DNT]"] = {
1284417,
},
["Cancel Tracker [DNT]"] = {
1284418,
},
["KC: 50% Bar Fill [DNT]"] = {
1284420,
},
["Toxintropfen"] = {
1284441,
1284443,
1284444,
1284447,
1284449,
1285799,
},
["Ermächtigendes Schmettern"] = {
1284458,
1284459,
},
["[DNT]Bronze Affix Marker Spell"] = {
1284462,
},
["[DNT]Bronze Affix Odd Week Marker Aura"] = {
1284464,
},
["[DNT]Bronze Affix Even Week Marker Aura"] = {
1284465,
},
["Tutorial der nebulösen Leerenkerne angenommen"] = {
1284478,
},
["Blutgiftinjektion"] = {
1284487,
},
["Mal der Säure"] = {
1284494,
1284499,
},
["[DNT] BOSS 02 Aura"] = {
1284496,
},
["[DNT] BOSS 03 Aura"] = {
1284498,
},
["[DNT] BOSS 01 Teleport"] = {
1284507,
},
["[DNT] BOSS 02 Teleport"] = {
1284508,
},
["[DNT] BOSS 03 Teleport"] = {
1284509,
},
["[DNT] Destroy Priestess"] = {
1284518,
},
["[DNT] Encounter Event"] = {
1284520,
1285655,
1288553,
1289688,
1289997,
},
["[DNT] BOSS Stun"] = {
1284537,
},
["Evaluate [DNT]"] = {
1284538,
1291406,
},
["[DNT] Ping Trolls"] = {
1284544,
},
["Trägt giftigen Schlamm"] = {
1284546,
},
["Giftigen Schlamm werfen"] = {
1284553,
},
["[DNT] Cancel Sniffenseeker Guardian"] = {
1284555,
},
["[DNT] Cosmetic Venom Missile"] = {
1284562,
1284565,
1284585,
},
["[DNT] Circle Visual"] = {
1284568,
1284603,
},
["[DNT] Venomancer Cosmetic"] = {
1284570,
},
["[DNT] Reward Controller"] = {
1284571,
},
["Larventod"] = {
1284572,
},
["[DNT] Cancel Vehicle Auras"] = {
1284581,
},
["Reißklauen"] = {
1284583,
},
["Trägt eine Geisterurne"] = {
1284587,
},
["Ätzende Stasis"] = {
1284610,
1284626,
1284719,
1284721,
1284735,
1284736,
},
["Spiraltoxine"] = {
1284799,
1284801,
1284802,
1284810,
1284940,
1288336,
1288341,
1301781,
1301782,
1301853,
1301854,
},
["[DNT] Unlocking"] = {
1284593,
},
["Geisterurne werfen"] = {
1284596,
},
["Nullaeus Spawn [DNT]"] = {
1284598,
},
["[DNT] Wild Witch Controller"] = {
1284600,
},
["Doomsayer Advert (DNT)"] = {
1284605,
},
["Trägt ein versteinertes Ei"] = {
1284624,
},
["Versteinertes Ei werfen"] = {
1284629,
},
["[DNT] Lumber Mailer"] = {
1284630,
},
["[DNT] Send Mailer"] = {
1284637,
1284681,
1284682,
1284683,
1284684,
1284685,
1284686,
1284687,
1284688,
1284690,
1284691,
1284692,
},
["Aschener Goldkataklysmus"] = {
1284656,
},
["Giftiger Schlamm"] = {
1284651,
},
["Bloodsoaked FX"] = {
1284653,
},
["Versteinertes Ei"] = {
1284654,
},
["Geisterurne schleudern"] = {
1284657,
},
["Vertrauter Tod"] = {
1284662,
},
["Push event01 [DNT]"] = {
1284673,
},
["Push event02 [DNT]"] = {
1284674,
},
["Push event03 [DNT]"] = {
1284675,
},
["Push event04 [DNT]"] = {
1284676,
},
["[DNT] Teleport inside Temple"] = {
1284693,
1284694,
1284695,
},
["[DNT] All Objectives Complete"] = {
1284704,
},
["[DNT] Cancel Vehicle Auras + Teleport to Start"] = {
1284706,
},
["[DNT] First Area NOT Complete"] = {
1284707,
},
["Hüpfende Manabombe"] = {
1284714,
1284718,
},
["Manalache"] = {
1284715,
},
["Meisterhafte Finte"] = {
1284726,
1284730,
},
["Giftenergie"] = {
1284728,
},
["Instabiler Leiter"] = {
1285384,
1285402,
},
["[DNT] Look At Testing - Ping Creature"] = {
1284742,
},
["Push Appropriate Convo (DNT)"] = {
1284755,
},
["Shrine Hex VFX [DNT]"] = {
1284757,
},
["Ein Zauber rezitieren"] = {
1284779,
},
["Düsternisausstoß"] = {
1284785,
1284795,
},
["Feuersbrunstausstoß"] = {
1284815,
},
["[DNT]Route Messaging"] = {
1284820,
1284821,
1284990,
},
["Eliminierung"] = {
1284932,
},
["Eliminierungsmatrix"] = {
1284933,
},
["[DNT]Lindormi Path Visual"] = {
1284944,
1284949,
},
["[DNT]Lindormi Path Visual (Missiles Version)"] = {
1284959,
1284960,
},
["[DNT] Conversation Start: Stage 02"] = {
1284974,
},
["[DNT] Conversation Start: Stage 02 -> Stage 03"] = {
1284975,
},
["Die vermisste Katze nach Hause schicken"] = {
1284979,
},
["[DNT] Cancel Conversations"] = {
1284982,
},
["Explosion-Betäubungseffekt"] = {
1284991,
},
["+20 Angeln von Midnight"] = {
1284998,
},
["Endeavor Vendor [DNT]"] = {
1285005,
},
["[DNT] Collect lost animals"] = {
1285006,
},
["Seelensphäre freigelassen"] = {
1285012,
1285597,
1285902,
1285946,
1291526,
1291527,
},
["Seelensphäre"] = {
1285016,
1285029,
1285914,
1291523,
1291524,
1291572,
},
["Jaina beginnen"] = {
1285045,
1285046,
1285048,
1285049,
},
["Paranormalen Flug beschwören"] = {
1285050,
},
["Gravitationskugel"] = {
1285066,
},
["[DNT] Cosmetic Arrow Missile"] = {
1285125,
1285126,
1285127,
},
["[DNT] First Area Complete - Conversation"] = {
1285128,
},
["[DNT] Cancel Missiles"] = {
1285131,
},
["[DNT] Checkpoint Cosmetic Aura"] = {
1285136,
},
["Rottmoors Sporenherz"] = {
1309012,
},
["[DNT] Ghost Effect"] = {
1285140,
},
["[DNT] Squish Eggs"] = {
1285142,
1285144,
},
["[DNT] Ramp Boost"] = {
1285143,
},
["Wasserhindernis"] = {
1285145,
},
["[DNT] Summon Spider - Knockback"] = {
1285152,
},
["[DNT] Smash Cosmetic Aura"] = {
1285154,
},
["[DNT] Smash Cover"] = {
1285156,
1293728,
},
["[DNT] Smash Jump Charge"] = {
1285157,
1293724,
},
["Nullify Guardian Attacks on Creature [DNT]"] = {
1285170,
},
["[DNT] Knife Visual"] = {
1285172,
},
["[DNT] Investigate Dagger"] = {
1285185,
},
["Generator - Aqir Egg - Summon Larva"] = {
1285194,
1285195,
1285200,
},
["[DNT] Talking Head: Scenario C1 S3"] = {
1285208,
},
["Den vermissten Raptor nach Hause schicken"] = {
1285373,
},
["[DNT] Gathering Credit"] = {
1285382,
},
["Dämonenjäger, Basis"] = {
1285383,
},
["[DNT] Movement Test"] = {
1285391,
},
["Schleier der Domanaar"] = {
1285392,
},
["[DNT] Smash Target Warning"] = {
1285399,
},
["Schleier durchbrechen"] = {
1285401,
1285404,
1297522,
},
["Einsicht der Domanaar"] = {
1285403,
},
["[DNT] Smash - Near Hit"] = {
1285406,
1293729,
},
["Leerenverschlungen"] = {
1285418,
},
["Verflüssigt"] = {
1285423,
},
["[DNT] Homeowner is Present"] = {
1285424,
},
["[DNT] Weekly - Attend Gathering Area Aura"] = {
1285428,
},
["[DNT] Postal Race Complete - Cover"] = {
1285429,
1287479,
},
["[DNT] Go Go Go"] = {
1285431,
},
["[DNT] Blood+ Shadow Active Aura"] = {
1285456,
},
["[DNT] Snow Pile Interact"] = {
1285462,
},
["[DNT] Talking Head: Zul'Aman - Major 01 - Intro"] = {
1285466,
},
["[DNT] Elemental Progress Tracker - Player"] = {
1285467,
},
["Zufrieren"] = {
1285475,
},
["[DNT] Shadow + Fire Fountain Active Aura"] = {
1285483,
},
["[DNT] Cosmetic Spawnin Missile"] = {
1285484,
1285501,
},
["[DNT] Magic Snow Pile"] = {
1285485,
},
["Kosmische Kaskade"] = {
1285580,
},
["Leerenhalsband"] = {
1285496,
},
["Rasende Bisse"] = {
1285499,
1286034,
},
["On Public Scenario 01 (DNT)"] = {
1285502,
},
["[DNT Poison Breath"] = {
1286321,
},
["[DNT] Ramp Boost - Air Control"] = {
1285568,
},
["Halsbrecherisches Tempo"] = {
1285571,
},
["[DNT] Ley Lightning Visual"] = {
1285575,
},
["[DNT] Throwing Mail - Aura"] = {
1285577,
},
["[DNT] Active Fountain Aura"] = {
1285578,
1289049,
},
["Auskühlen"] = {
1285583,
},
["[DNT] Speed Boost Charge"] = {
1285601,
},
["Faction Override - Horde to Alliance (DNT)"] = {
1285603,
},
["[DNT] Teleport to Base at End of Lorewalk"] = {
1285608,
},
["Zu Gestalt zurückkehren"] = {
1285609,
1285611,
1315104,
1315106,
},
["Nexusspitze"] = {
1285621,
},
["Zum Boden springen"] = {
1285628,
},
["Ermächtigte Anstrengung"] = {
1285629,
},
["[DNT] Tick - Spawn Idle"] = {
1285632,
},
["[DNT]Show Icons On Map"] = {
1285638,
},
["Schreckensmarsch"] = {
1285640,
1285643,
1285697,
1285711,
1285743,
1289900,
1297435,
1297437,
1312865,
1312866,
},
["Eskortiert Kaparajunges"] = {
1285642,
},
["Play StayAwhile AKW - 2 [DNT]"] = {
1285648,
},
["Play StayAwhile AKW - 1 [DNT]"] = {
1285649,
},
["Verdächtig zuckende Tasche"] = {
1285650,
},
["Play TLS [DNT]"] = {
1285658,
1285675,
1296970,
1297097,
1297315,
1297347,
},
["Tyr beginnen"] = {
1285666,
1285667,
1285668,
1285670,
1302913,
1302915,
1302916,
1302923,
1302924,
1302925,
},
["Ermächtigtes Laufen"] = {
1285669,
},
["In der Tasche verstecken!"] = {
1285671,
},
["'In der Tasche verstecken!' abbrechen!"] = {
1285673,
},
["Seelenwinderzündung"] = {
1285681,
1290569,
1293660,
1293664,
},
["[DNT] Klaxid Idle"] = {
1285682,
},
["Ermächtigte Reise"] = {
1285686,
},
["[DNT] Arcane Aura"] = {
1285689,
},
["[DNT] Nexus Charged"] = {
1285690,
},
["Nekrotische Auflösung"] = {
1285693,
},
["[DNT] Siphoid Idle"] = {
1285694,
},
["Funkelndes Thorium"] = {
1285705,
},
["[DNT] Ethereal Trail Aura"] = {
1285706,
},
["[DNT] Whirlwind Hazard"] = {
1285730,
1285731,
},
["Heulender Mahlstrom"] = {
1301549,
1309058,
},
["Schlängelndes Entkommen"] = {
1285752,
1285759,
},
["Einschlag des schlängelnden Entkommens"] = {
1285753,
1285760,
},
["Schlangen entkommen!"] = {
1285755,
1285762,
},
["[DNT] Cosmetic Cast - Shadow"] = {
1285764,
1285765,
1285769,
1285802,
1286363,
1291456,
},
["[DNT] Highlight Sprint"] = {
1285767,
},
["Pin-o-Matic-Kamera abbrechen"] = {
1285768,
},
["Lasst die Bestien frei"] = {
1285794,
},
["12.1 Ulatek -  Campaign - Ch 1 - Cosmetic - Poison Beam Channel (RRN)"] = {
1285803,
},
["Spielzeug aufräumen"] = {
1285809,
},
["[DNT][Not show]"] = {
1285822,
},
["[DNT] Toss Battery - Pylon Self Damage"] = {
1285837,
},
["Manifestation des Schreckens"] = {
1285840,
1285842,
1285844,
1285846,
1290316,
1308729,
},
["Unangreifbar"] = {
1285847,
},
["[DNT] Race Start"] = {
1285880,
1285881,
1293777,
1293779,
1293795,
},
["[DNT] Speed Zone"] = {
1285884,
},
["[DNT] Race Cancel"] = {
1285888,
},
["[DNT] Player On Race Course"] = {
1285889,
},
["Zurück auf die Strecke!"] = {
1285890,
},
["Event Send Test (DNT)"] = {
1285891,
},
["[DNT] Ping Sprint Charge Bunny"] = {
1285893,
},
["[DNT] Speed Pickup Cosmetic"] = {
1285899,
},
["Gift abwerfen"] = {
1285901,
},
["Porträt-Rahmenmodus"] = {
1285910,
},
["Zermürbende Fixierung"] = {
1285911,
1286178,
1298229,
1309403,
1310745,
1311682,
1311976,
1312635,
1312854,
},
["Quadrat-Rahmenmodus"] = {
1285913,
},
["[DNT] Course Boundary 01"] = {
1285916,
},
["12.0.1 Devourer - Q07 - Override Name (SMART) [DNT]"] = {
1285917,
},
["Titanen beginnen"] = {
1285927,
1285928,
1285929,
1285930,
},
["Void - Transform Invisible, Uninteractable on Periodic Trigger (DNT)"] = {
1285932,
},
["Bootsexplosion"] = {
1285966,
1297371,
},
["Geisterbeschwörung"] = {
1285971,
1286136,
},
["Gespenster beschwören"] = {
1285972,
},
["Ätzende Woge"] = {
1285985,
},
["Giftgeschosse"] = {
1285980,
1289232,
1289241,
1289242,
1289243,
1295016,
1295021,
1295026,
1295027,
1295030,
},
["[DNT] Cosmetic - Shoot Bow and Set on Fire"] = {
1285993,
},
["Perfektionierte Vantusrunen"] = {
1286013,
},
["Perfektionierte Schriftstücke"] = {
1286014,
},
["Perfektioniertes Mahlen"] = {
1286015,
},
["Perfektionierte Tinten"] = {
1286016,
},
["Perfektionierte Verträge"] = {
1286017,
},
["Perfektionierte Chiffren"] = {
1286018,
},
["[DNT] Aura - Collision"] = {
1286019,
},
["[DNT] Summon - Collision"] = {
1286020,
},
["[DNT] Cancel All"] = {
1286035,
},
["[DNT] Dirty Dogs"] = {
1286053,
},
["Kill Credit (DNT) + Hog Aggro"] = {
1286054,
},
["Initial Set Up Complete (DNT)"] = {
1286057,
},
["Teleport: Tol Dagor ODER Lehrensucherbasis"] = {
1286061,
},
["Barrierenziel - nur Ton"] = {
1286064,
},
["[DNT]Visual Improvement Aura"] = {
1286068,
},
["[DNT] Teleport to Uldaman"] = {
1286069,
},
["Widget anzeigen"] = {
1286088,
1286091,
},
["Aqir Spawn Action Cleanup (DNT)"] = {
1286093,
},
["[DNT] 12.1 Ulatek -  Campaign - Ch 1 - Cosmetic - Poison Beam Channel - Ulatek (RRN)"] = {
1286098,
},
["Kill Credit & Teleport (DNT)"] = {
1286103,
},
["Play movie [DNT]"] = {
1286108,
},
["Seitenverhältnis ändern"] = {
1286105,
},
["[DNT] Old dont use"] = {
1286107,
},
["[DNT] Volitile Titan - Unstable Aura"] = {
1286129,
},
["[DNT] Fountain Type Visual Aura"] = {
1286130,
1286131,
1286132,
},
["[DNT] Runner Speed Boost + Cosmetic"] = {
1286147,
},
["[DNT] Runner Speed Boost Periodic"] = {
1286148,
},
["[DNT] Immune to Smash"] = {
1286149,
},
["[DNT] Frostbolt Target"] = {
1286159,
},
["Rasender Verfall"] = {
1286161,
1286168,
},
["Transportmittel beschwören"] = {
1286171,
1286186,
1286421,
1286426,
1290930,
1290932,
},
["Zu Stein!"] = {
1286180,
},
["Generator - Aqir Larva - Mature into Drone"] = {
1286191,
},
["Generator - Aqir Egg - Summon Larva - Larva Aura"] = {
1286193,
1286235,
},
["Zu Stein 2!"] = {
1286198,
},
["Generator - Aqir Larva - Mature into Scarab"] = {
1286202,
},
["Eintrittskontrolle"] = {
1286228,
},
["[DNT] Add to Scenario Big One"] = {
1286249,
},
["[DNT] Shadow Barrier"] = {
1286250,
1312875,
1317725,
1320510,
},
["[DNT] Abandon Q1"] = {
1286265,
},
["[DNT] Root Ghost"] = {
1286267,
},
["[DNT]Died and summon a ghost"] = {
1286268,
},
["Geisteraufdeckungsauslöser"] = {
1286269,
},
["[DNT] Cosmetic battle roar"] = {
1286270,
},
["Rachsüchtige Verfolgung"] = {
1286272,
1286274,
},
["[DNT] Cam Shake"] = {
1286302,
},
["Cosmetic - On Fire - 3 seconds current target [DNT]"] = {
1286307,
},
["Schattenzahn"] = {
1286308,
1286310,
1286324,
1286326,
},
["[DNT] Medium Event Selector"] = {
1286313,
},
["Auflösungsverzögerung und Transport"] = {
1286314,
},
["Stab der Fesseln"] = {
1286315,
},
["Trägt den Stab der Fesseln"] = {
1286317,
1287067,
},
["Einschränkende Fesseln"] = {
1286319,
},
["Scenario 01 Aura (DNT)"] = {
1286322,
},
["DNT - Shadowguard"] = {
1286328,
},
["DNT - Ethereal"] = {
1286329,
},
["Countdown zum Verlassen"] = {
1286331,
},
["Carry Staff of Shackles [DNT]"] = {
1286332,
},
["Bonus Event (DNT)"] = {
1286336,
},
["Play conversation  [DNT]"] = {
1286341,
},
["The Stormwind Extraction Scenario Launch [DNT]"] = {
1286348,
},
["Blutige Reaktion"] = {
1286355,
1291547,
},
["Trägt den Stab des Gifts"] = {
1286359,
1286364,
},
["Stab des Gifts"] = {
1286360,
},
["[DNT]  Fire + Blood Active Aura"] = {
1286365,
},
["Brennende Reaktion"] = {
1286368,
},
["Übles Triefen"] = {
1286369,
1286775,
1294652,
},
["[DNT] Shadow Fountain Pool"] = {
1286384,
},
["Zugang zu Archiven"] = {
1286385,
1286387,
1292074,
},
["Kürzlich medikalisiert"] = {
1286395,
1286401,
},
["Schreckensklage"] = {
1308011,
},
["Cosmic Void Poof [DNT]"] = {
1286405,
},
["Blitzschlag ausweichen"] = {
1286423,
1286428,
},
["[DNT] Profaned Sarcophagus Aura"] = {
1286429,
1286432,
},
["[DNT] Lightning"] = {
1286430,
1286431,
1286433,
},
["Blitztänzer"] = {
1286434,
},
["Geisterhäme"] = {
1286449,
1286498,
1310751,
},
["[DNT] 12.0 - Housing - Endeavors - Kun Lai - Spline Switch - Horde (RPS)"] = {
1286445,
},
["[DNT] Storyteller Conversation"] = {
1286450,
},
["[DNT] 12.0 - Housing - Endeavors - Kun Lai - Spline Switch - Alliance (RPS)"] = {
1286459,
},
["Übler Guss"] = {
1286461,
1286464,
},
["Segen des hartnäckigen Sieges"] = {
1286499,
},
["Boshafter Seelenwinder"] = {
1286503,
},
["[DNT] Cosmetic Area Necrotic"] = {
1286505,
},
["[DNT] Add to Ritual Event"] = {
1286524,
1286528,
},
["Reittier der Haranir zurücksetzen"] = {
1286534,
},
["[DNT] Venom Empowered Cosmetic"] = {
1286538,
1286544,
},
["[DNT] Cosmetic Channel - WAChant"] = {
1286539,
},
["[DNT] 12.0.5 Prop Hunt - End of Game, after looting reward chest (object)"] = {
1286550,
},
["[DNT] Remove Guardian Pup Aura"] = {
1286551,
},
["[DNT] RP Ongoing"] = {
1286555,
1286556,
},
["[DNT] Kill Credit: Barricade"] = {
1286561,
},
["Spielercharakteraussehen klonen"] = {
1286563,
},
["[DNT] Fake You Guardian"] = {
1286564,
},
["[DNT] Fake You Guardian Aura - Alliance"] = {
1286567,
},
["Gähnender Riss"] = {
1286572,
},
["[DNT] Serpent-Caller Cosmetic"] = {
1286579,
},
["Toast Complete (DNT)"] = {
1286581,
1288515,
},
["Tasche mit Nebelwappen des Veteranen"] = {
1296002,
},
["Zorn der Aqir"] = {
1286619,
},
["Spaltendes Gerinnsel"] = {
1286621,
1286622,
1286626,
1286627,
1286630,
1286631,
},
["[DNT]Highlight + Quest DoT"] = {
1286624,
},
["[DNT] Teleport to Dalaran"] = {
1286625,
},
["Klops"] = {
1289605,
1289806,
},
["[DNT] Spawn VFX"] = {
1286649,
},
["[DNT] Is Spawngroup Alive - Periodic"] = {
1286650,
},
["[DNT] Is Spawngroup Alive - Ping"] = {
1286651,
},
["[DNT] Citizens of Dalaran!"] = {
1286652,
},
["[DNT] Ping Brann"] = {
1286656,
1286657,
1290326,
1290328,
},
["Geliehene Macht des Geschichtenerzählers"] = {
1286663,
},
["Ende von Besessen"] = {
1286662,
1307883,
},
["Illusionäre Münzen"] = {
1286664,
},
["Zum Äußeren Westlichen Tor teleportieren"] = {
1286676,
},
["Zum Inneren Westlichen Tor teleportieren"] = {
1286678,
},
["[DNT] Spirit Flame Dunk"] = {
1286679,
1289315,
},
["Geisterbelebung"] = {
1286681,
1289369,
},
["[DNT] Add to Major01"] = {
1286684,
},
["Fischschwarm einsammeln"] = {
1286691,
1286697,
1286698,
},
["Broken Amani Urn - Treasure Tracking"] = {
1286695,
},
["Angeln der Abgrundfischer"] = {
1286703,
1286820,
1293613,
1293615,
1293618,
},
["Abgrundblase beschwören"] = {
1286705,
},
["On Boss Finale Scenario 01 (DNT)"] = {
1286707,
},
["Arkanermächtigt"] = {
1286727,
},
["Toxische Schlinge"] = {
1286728,
1286731,
},
["A Tarnished Amani Glaive - Quest Tracking"] = {
1286732,
},
["Als Opfer markiert"] = {
1286734,
1291027,
1291030,
1291031,
},
["[DNT] Spirit Pyre Cosmetic"] = {
1286738,
},
["[DNT] Spirit Flame - Ping 01"] = {
1286739,
},
["[DNT] Spirit Flame - Ping 02"] = {
1286740,
},
["[DNT] Spirit Flame - Ping 03"] = {
1286741,
},
["[DNT] Spirit Flame - Bonfire Aura"] = {
1286742,
},
["[DNT] Summon Spirit Flame - Multi"] = {
1286750,
},
["[DNT] Summon Spirit Flame - Missile"] = {
1286751,
},
["Algalon"] = {
1286758,
1291177,
},
["[DNT] Summon Spirit Flame - Summon"] = {
1286759,
},
["[DNT] Spirit Flame - Summoned"] = {
1286761,
},
["Arkanerfülltes Ritual"] = {
1286766,
},
["[DNT] Spirit Flame Summon - Ping"] = {
1286768,
},
["Supply Wagon Player Area Trigger [DNT]"] = {
1286771,
},
["[DNT] Summon Undead Buff - Multi"] = {
1286777,
},
["[DNT] Summon Undead Buff - Missile"] = {
1286779,
},
["[DNT] Summon Undead Buff - Summon"] = {
1286780,
},
["[DNT] Summon Vis"] = {
1286781,
},
["Nachschubwageneskorte"] = {
1286783,
},
["Zitterndes Gewebe"] = {
1286794,
1286843,
},
["[DNT] Spirit Flame - Bonfire Complete Aura"] = {
1286798,
},
["[DNT] Necromantic Blight Aura"] = {
1286821,
},
["Abgrundblase einsammeln"] = {
1286822,
},
["Hinterhältiges Rudel"] = {
1286825,
},
["Schwimmer abbrechen"] = {
1286826,
1293619,
},
["Angelblase anpingen - Despawn"] = {
1286830,
},
["Jaktu's Cursed Blade - Quest Tracking"] = {
1286836,
},
["Auf dem Weg ins Grab"] = {
1286837,
1286840,
},
["[DNT] Fire Dunk"] = {
1286844,
1286845,
},
["Eisiger Befall"] = {
1286853,
1286861,
1286888,
1286891,
},
["[DNT] Fire Dissolve + transform invis stalker"] = {
1286848,
},
["Explodierende Leichenschlangen"] = {
1286849,
},
["[DNT] Score - Fish Points V2"] = {
1286862,
},
["Teamumriss"] = {
1286865,
},
["Nachschubwagen in Gefahr"] = {
1286870,
},
["Jaktu lacht - Ereignis"] = {
1286879,
},
["Cast Feign Death (Poison FX)"] = {
1286882,
},
["Düsterbombe"] = {
1286901,
1310881,
},
["Schleier des Zwielichts"] = {
1286912,
},
["Ewiger Nachteinbruch"] = {
1310752,
1313534,
},
["Boss Finale Toast Complete (DNT)"] = {
1286920,
},
["Eisgebundene Flammen"] = {
1286921,
1294562,
},
["Transfer into Scenario (DNT)"] = {
1286939,
1298359,
},
["Transfer back to Overworld (DNT)"] = {
1286941,
},
["Anglergreifhaken"] = {
1286943,
},
["Donnerschnee"] = {
1286948,
},
["Sporenauftrieb"] = {
1286950,
},
["[DNT] Test Screen Effect"] = {
1286952,
},
["[DNT] Test NPC Aura"] = {
1286956,
},
["d 12.0.7 Showdowns - Naigtal - Nagle Pool - WQ Floating Shroom Jump"] = {
1286962,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Visual"] = {
1286965,
},
["[DNT] Angler Grapple"] = {
1286968,
1287277,
1287279,
1289749,
1289752,
1289753,
1294265,
1294266,
},
["Mal des Hexfürsten"] = {
1286971,
},
["Loa Trinket - Quest Tracking"] = {
1286976,
},
["School of Fish - Visual"] = {
1286981,
},
["Reparaturwerkzeug"] = {
1286983,
1287019,
1288212,
},
["Harpunentau - Sprungangriff"] = {
1286995,
},
["[DNT] Remove Item - Loa Trinket"] = {
1287016,
},
["Giftflut"] = {
1287023,
1287024,
1288076,
1288078,
1288082,
1297613,
1297614,
1297616,
1313101,
1313109,
},
["12.1 Ulatek - Faction Feature - Temple - Major Event 02 - Repair Supplies 03 - Heal % [DNT]"] = {
1287030,
},
["[DNT] Fish - Glow Aura"] = {
1287031,
},
["Platziert den Stab des Gifts"] = {
1287040,
},
["Stab des Gifts platzieren"] = {
1287048,
},
["Sturmkämpfer"] = {
1287059,
},
["Latenter Kultist"] = {
1287060,
1287198,
1287264,
1289180,
1289183,
1289985,
1307936,
},
["Platziert den Stab der Fesseln"] = {
1287061,
},
["Stab der Fesseln platzieren"] = {
1287062,
},
["Zul'jarra Signal geben"] = {
1287064,
},
["Stab der Schlangen"] = {
1287066,
},
["Place Staff of Serpents [DNT]"] = {
1287068,
},
["Stab der Schlangen platzieren"] = {
1287069,
},
["Anmut der Loa"] = {
1287070,
1314938,
},
["Zusätzlicher Schutz"] = {
1287079,
},
["Forgotten Mask - Quest Tracking"] = {
1287084,
},
["Astwehr"] = {
1287085,
1287101,
},
["Cracked Skull - Quest Tracking"] = {
1287092,
},
["[DNT] Damaged Loa Trinket - Quest Tracking"] = {
1287097,
},
["Stab der Schlangen tragen"] = {
1287098,
1287163,
},
["Elementarbarriere"] = {
1287117,
},
["Leben auffüllen"] = {
1287119,
},
["[DNT] Shadow Fountain Pool area trigger"] = {
1287144,
},
["Schattige Reaktion"] = {
1287145,
1287146,
},
["Wabernde Flammen"] = {
1287147,
1294018,
1294020,
},
["Wirbelndes Eis"] = {
1287148,
1294073,
1294074,
},
["[DNT] Banners of Might - Reduce Stack"] = {
1287154,
1288084,
},
["Drähte herausreißen"] = {
1287159,
1288140,
},
["[DNT] Snake Shoulders"] = {
1287164,
},
["Herausgerissene Drähte"] = {
1287166,
1288139,
},
["[DNT] Speak to Dying Warrior"] = {
1287167,
},
["Herz der Med'jai"] = {
1287170,
},
["[DNT] Speak to Vengeful Spirit"] = {
1287179,
1289526,
},
["[DNT] Frost Grub Spawn Aura"] = {
1287188,
},
["Erneuerung der Schlange"] = {
1287189,
1312144,
1312145,
},
["Inspiration Banner - Area Trigger Visual [DNT]"] = {
1287192,
},
["[DNT] Signal Self"] = {
1287194,
},
["Giftiger Speichelsturz"] = {
1287195,
1287223,
},
["[DNT] Enrage"] = {
1287197,
1287212,
},
["Verseuchtes Toxin"] = {
1287200,
1287222,
},
["[DNT] Speak to Scout"] = {
1287202,
},
["Glutmarkiert"] = {
1287209,
1289240,
1289252,
},
["[DNT] Riding Yak - Summon 2"] = {
1287214,
},
["Takeln"] = {
1287235,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Visual (Purple)"] = {
1287237,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Jump (Purple)"] = {
1287238,
},
["Spektralschlingen"] = {
1300012,
1300530,
},
["[DNT]Boss 1 Jump Charge"] = {
1287251,
1287253,
},
["[DNT] Gorger Mining"] = {
1287259,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Jump (Horizontal)"] = {
1287261,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Jump Visual (Horizontal)"] = {
1287262,
},
["Fesselschrein"] = {
1287269,
},
["Knirschende Extraktion"] = {
1287551,
1287553,
1287578,
1287878,
1287899,
1288784,
},
["[DNT] Mauler Digging"] = {
1287281,
},
["[DNT] Void Cosmic Precast Base State"] = {
1287283,
},
["Von Zul'jan Besitz ergreifen"] = {
1287284,
1287290,
1287673,
},
["Stärke von Sargeras"] = {
1287291,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Jump - Lasso"] = {
1287292,
},
["Giftspurt"] = {
1287312,
1287314,
1287316,
1287320,
},
["Essenzzerreißen"] = {
1287426,
1287983,
1287987,
},
["Kühlexplosion"] = {
1287815,
},
["Giftwelle"] = {
1287330,
1294637,
1298376,
1298377,
1298378,
1298379,
1300451,
1300452,
1300453,
1300457,
1300458,
1300459,
1309406,
1315241,
},
["[DNT] Player In Area"] = {
1287363,
},
["[DNT] React - Trigger"] = {
1287364,
},
["[DNT] React"] = {
1287365,
},
["[DNT] Flag Cooldown Quest"] = {
1287382,
},
["[DNT] Clear Cooldown Quest"] = {
1287383,
},
["[DNT] Adoption!"] = {
1287386,
},
["[DNT] Delayed Adoption"] = {
1287387,
},
["[DNT] Denied Adoption"] = {
1287388,
},
["[DNT] Diver - Boss Despawn"] = {
1287392,
1287393,
},
["[DNT] Cancel Guardian Pup"] = {
1287399,
},
["Atem holen"] = {
1287404,
1287408,
},
["Atemanzeige - Steigt um 30"] = {
1287405,
},
["[DNT] Breath Refill B"] = {
1287406,
},
["[DNT] Breath Refill C"] = {
1287407,
},
["Vorladetraining"] = {
1287409,
1287410,
1287411,
1287412,
},
["Monster der Barriere B3"] = {
1287415,
1287432,
},
["Monster der Barriere B"] = {
1287416,
1287441,
},
["Monster der Barriere C"] = {
1287423,
1287424,
},
["Leerenberührte Kugeln"] = {
1287425,
},
["Monster der Barriere B2"] = {
1287429,
1287442,
},
["Zerrissene Leere"] = {
1287451,
},
["Supply Wagon Destination - Circle + Arrow [DNT]"] = {
1287473,
},
["[DNT] Summon Soulcoiler Soul - Missile"] = {
1287481,
},
["[DNT] Summon Soulcoiler Soul - Summon"] = {
1287482,
},
["Ping Soulcoiler Soul [DNT]"] = {
1287487,
},
["[DNT] Cancel Client Scene Aura"] = {
1287494,
},
["Flugrausch"] = {
1287500,
},
["[DNT] Destroying"] = {
1287501,
},
["Eierstampfen"] = {
1287505,
},
["Attrappe erschaffen"] = {
1287507,
},
["Zermalmende Fluten"] = {
1287513,
1287522,
1287552,
},
["send event (DNT)"] = {
1287510,
1287712,
},
["Spawn Feather [DNT]"] = {
1287532,
},
["Grabesvorstoß"] = {
1287558,
1288792,
},
["[DNT] Create Orange Swamp Leech"] = {
1287538,
},
["Kosmetisch - Eigenleerenexplosion"] = {
1287554,
},
["Rune des Nachklangs"] = {
1287555,
},
["Destroy Repair Supplies Items [DNT]"] = {
1287556,
},
["Dunkle Beschwörungen"] = {
1287562,
},
["Brutruf"] = {
1287563,
1287567,
1287577,
},
["Arkanes Nachbild"] = {
1287566,
1287658,
1287694,
},
["Donnernde Schläge"] = {
1287568,
1287575,
},
["Schlamm"] = {
1287569,
1287581,
},
["Besessenheit aufheben"] = {
1287572,
1287580,
},
["[DNT] Abandon Q3"] = {
1287589,
},
["[DNT] Abandon Q2"] = {
1287590,
},
["Elastischer Abpraller"] = {
1287591,
},
["Rückhandschlag"] = {
1287596,
1320703,
},
["[DNT] Create Red Snap Lizard"] = {
1287604,
},
["[DNT] Create Green Python"] = {
1287605,
},
["[DNT] Create Blue Swamp Toad"] = {
1287606,
},
["[DNT] Create Dark Ferret"] = {
1287607,
},
["[DNT] Create Dark Capybara"] = {
1287608,
},
["[DNT] Create Yellow Python"] = {
1287609,
},
["[DNT] Create Caustic Writhling"] = {
1287610,
},
["Verlorener Ritualspeer"] = {
1287611,
1287703,
},
["Steintelekinese"] = {
1287615,
1287616,
1287636,
1288330,
1288331,
},
["Giftiger Speer"] = {
1287628,
},
["[DNT] Time of Day - Midnight"] = {
1287630,
},
["Ätzender Fächer"] = {
1287641,
1287642,
1287644,
1287660,
1287661,
},
["[DNT] Collar"] = {
1287646,
},
["Losketten"] = {
1287647,
1292525,
1292543,
},
["Entfesselter Koloss"] = {
1287655,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Jump - Lasso Missle/Beam"] = {
1287657,
},
["Zu wütend zum Sterben"] = {
1287666,
},
["[DNT] Jan'alai"] = {
1287668,
},
["Tod ausatmen"] = {
1287670,
},
["[DNT] Talking Head: Scenario C4 S3"] = {
1287674,
},
["Durst der Loa"] = {
1287676,
},
["Cosmetic - Necro Teleport In"] = {
1287691,
},
["Schnappdrache der Tiefenpirscher"] = {
1287693,
},
["Zufälliger Name"] = {
1287697,
1287707,
1287757,
1287948,
},
["[DNT] Spellvis for Gal'fon's Bow"] = {
1287701,
},
["Zurückgeben"] = {
1287705,
},
["[DNT]Paladins Door"] = {
1287710,
},
["Reinigender Atem"] = {
1287715,
1287716,
1287724,
},
["[DNT]Paladins Door Visual"] = {
1287714,
},
["Abgeworfen"] = {
1287717,
1292702,
},
["Essenz zurückholen"] = {
1287718,
1309979,
},
["Mandat der Leere"] = {
1287725,
},
["Nachbarschaftshändler"] = {
1287726,
1288307,
},
["Fähigkeit 1"] = {
1287736,
},
["Erdgrab"] = {
1287737,
1287743,
1287745,
1287746,
1287769,
},
["12.1 Ula'tek - LS5 - Q03b - Let'aka Fire Visual - Right Hand"] = {
1287749,
},
["[DNT] Summon Skeleton"] = {
1287751,
1287762,
1287776,
1287785,
},
["12.1 Ula'tek - LS5 - Q03b - Let'aka Fire Visual - Left Hand"] = {
1287753,
},
["Spaßvogel"] = {
1287755,
},
["Fließender Riss"] = {
1287761,
1287763,
1287764,
},
["Rustikales Spielzeug"] = {
1287767,
},
["12.1 Ula'tek - LS5 - Q03b - Let'aka Honor Credit"] = {
1287775,
},
["[DNT] Talking Head: Scenario C1 S5"] = {
1287782,
},
["Tindral 'Keimende Aura' immun"] = {
1287784,
},
["Surfbrett der Salzzahnuntiefen"] = {
1287788,
},
["Verirrtes Skelett"] = {
1287789,
},
["Giftklingenstreich"] = {
1287794,
},
["<DNT> Slow Fall"] = {
1287795,
},
["<DNT> Remove Clone"] = {
1287800,
},
["<DNT> Cancel Invis"] = {
1287804,
},
["Entschlingen"] = {
1287805,
1290001,
1290003,
1306133,
1307890,
},
["[DND] Invis Clone"] = {
1287816,
},
["Gekühltes Fleisch"] = {
1287819,
},
["Ritualmarkiert"] = {
1287820,
},
["Das Sternenlicht"] = {
1287843,
},
["Random Circumference Point Spine"] = {
1287844,
},
["Random Circumference Point Dark Bone"] = {
1287846,
},
["Random Circumference Point HD Bone"] = {
1287848,
},
["Random Circumference Point Necro Skull"] = {
1287850,
},
["Random Circumference Point Skeletal Arm"] = {
1287851,
},
["Random Circumference Point HD Skull"] = {
1287852,
},
["Fähigkeit 2"] = {
1287853,
},
["Intergalaktische Anziehung"] = {
1287857,
1287862,
1287871,
},
["Eine Scheibe herzhafte Fleischpastete auf knusprigem Brot"] = {
1287864,
},
["Schlangen rufen"] = {
1287866,
1287868,
1287869,
},
["Turbohonig"] = {
1287870,
},
["Süchtig machendes Gift"] = {
1287874,
},
["12.0.7 Showdowns - Naigtal - Skiff Ride"] = {
1287875,
1302200,
},
["Blühendes Sukkulentenarrangement"] = {
1287877,
},
["Fähigkeit 3"] = {
1287880,
},
["12.0.7 Showdowns - Naigtal - Skiff - Assault"] = {
1287881,
},
["[DNT] Option - Angry"] = {
1287888,
},
["12.0.7 Showdowns - Naigtal - Skiff - Rider OLD"] = {
1287889,
},
["Translokationsnova"] = {
1287892,
},
["12.0.7 Showdowns - Naigtal - Skiff - Rider - Ability 01"] = {
1287895,
},
["Verspeisen"] = {
1287897,
},
["Fähigkeit 4"] = {
1287898,
},
["Mojo'ito"] = {
1287902,
},
["12.0.7 Showdowns - Naigtal - Skiff - Start Route"] = {
1287903,
},
["Fähigkeit 5"] = {
1287904,
},
["[DNT] Option - Overworked"] = {
1287906,
},
["[DNT] Option - Sad"] = {
1287907,
},
["Wolfspelzteppich"] = {
1287909,
},
["Kosmische Feuersalve"] = {
1287913,
},
["Amanibesucher beschwören"] = {
1287914,
},
["Cosmetic - Titan Waygate Teleport [DNT]"] = {
1287916,
},
["Bezwingende Leere"] = {
1287917,
1287919,
},
["Cosmetic - Ofi Staff"] = {
1287928,
},
["Kaskadierendes Beben"] = {
1287929,
1287930,
1287931,
1287932,
1288031,
1288032,
1288033,
1288034,
},
["Panzersturm"] = {
1287936,
1290357,
},
["Blitzsprung"] = {
1287954,
1287970,
},
["Holzenthusiast"] = {
1287958,
},
["Neugierig"] = {
1287959,
},
["Naturliebhaber"] = {
1287960,
},
["Botanikenthusiast"] = {
1287965,
},
["Möbelkenner"] = {
1287971,
},
["Mal von Gral"] = {
1287977,
1288012,
1290337,
},
["Gewölbeportal"] = {
1287979,
1287981,
1287982,
1287984,
},
["[DNT] Survival Progress"] = {
1288009,
},
["Den Nullraum überleben"] = {
1288010,
},
["Wachsskulptur"] = {
1288011,
1289472,
},
["[DNT] Ping Wax Sculptor: Lyssabel Dawnpetal [cost: 1]"] = {
1288018,
},
["[DNT] Sculptor Working Channel"] = {
1288028,
},
["[DNT] Summon Banner"] = {
1288036,
1288051,
},
["Transition 1 Trigger"] = {
1288038,
},
["Transition 2 Trigger"] = {
1288040,
},
["Transition 3 Trigger"] = {
1288041,
},
["Übergang 1"] = {
1288042,
},
["[DNT] Ice Block - Mount"] = {
1288043,
1288109,
1288113,
1288114,
1288137,
},
["Übergang 2"] = {
1288044,
},
["Übergang 3"] = {
1288045,
},
["Zwillinge"] = {
1288401,
1288425,
1292593,
1294225,
1308193,
1308513,
},
["Zentraler Ansturm"] = {
1288048,
},
["Generic Targeting (DNT)"] = {
1288053,
1288067,
},
["Generic - Scale NPC by 20% (0.3 second)"] = {
1288059,
},
["[DNT] Dak'zor gets kidnapped Play Scene"] = {
1288066,
},
["[DNT] Change Name - Wax Sculpture"] = {
1288070,
},
["[DNT] Wax Blank"] = {
1288073,
},
["Energiequelle"] = {
1288077,
},
["[DNT] Banners of Might - Dissipate"] = {
1288085,
},
["Lavaverzauberte Stiefel"] = {
1288095,
},
["The Boots are Lava (DNT)"] = {
1288096,
},
["Schau den Maulwurf"] = {
1288098,
},
["Scarab Missile Launch (DNT)"] = {
1288100,
1288107,
},
["Leerenportal ein"] = {
1288101,
},
["Predigt von Ula'tek"] = {
1288103,
1288124,
1298868,
1298873,
1298877,
1306239,
1309222,
1309229,
1309261,
1309267,
1309366,
1309374,
1309375,
},
["Leerenportal aus"] = {
1288106,
},
["Leerenportal ein/aus"] = {
1288108,
},
["What a Mole Summon (DNT)"] = {
1288110,
1288111,
1288112,
1288116,
},
["In den Knochen lesen"] = {
1288122,
1288187,
},
["Echo von Ula'tek"] = {
1288125,
1298876,
},
["Zorn von Ula'tek"] = {
1313418,
},
["Barricade Scaling Spawning 01 - Periodic Trigger [DNT]"] = {
1288129,
},
["Barricade Scaling Spawning 02 - Check For Players and Enemies [DNT]"] = {
1288130,
},
["Barricade Scaling Spawning 03a - Send Event to Spawn T1 [DNT]"] = {
1288134,
},
["Barricade Scaling Spawning 03b - Send Event to Spawn T3 [DNT]"] = {
1288135,
},
["Da-Nel's Arrival [DNT]"] = {
1288150,
},
["Hornschild"] = {
1288178,
1288180,
},
["Cancel Aqir Special Abilities (DNT)"] = {
1288186,
},
["12.0.7 Showdowns - Naigtal - Skiff - Gun"] = {
1288188,
},
["Austreiben"] = {
1288189,
},
["Wildheitsansturm"] = {
1288190,
},
["Philippas Freundgestalt"] = {
1290351,
},
["Luftbremse"] = {
1288217,
},
["Woldos Warzenkunde"] = {
1288218,
},
["Flugpause"] = {
1288224,
},
["[DNT] Despawn Periodic"] = {
1288238,
},
["[DNT] Cursed Curios - Simulate NHS Choices"] = {
1288239,
},
["Hoggers Hunger"] = {
1288241,
1290342,
},
["[DNT] NHS Controller Start"] = {
1288256,
},
["Asteroidengürtel"] = {
1288257,
},
["Gesundheit auf 25-45 festsetzen"] = {
1288258,
},
["Mogors Zerfleischungskugel"] = {
1288262,
1290344,
},
["[DNT] Test Pit of Saron"] = {
1288267,
},
["[DNT] Transform 7TR_Tauren_Pot01"] = {
1288270,
},
["[DNT] Transform 11EA_Earthen_Cooking_Country_HoneyPot03"] = {
1288271,
},
["[DNT] Transform 11GO_Goblin_Decor_TikiCup01"] = {
1288273,
},
["[DNT] Transform 10DG_Dragon_Cup01"] = {
1288275,
},
["[DNT] Transform 12PH_Folk_Mirror_Wall01"] = {
1288277,
},
["[DNT] Transform 12PH_Opulent_Mirror_Wall01"] = {
1288279,
},
["[DNT] Transform 12BE_BloodElf_Lighting_LanternFloating02"] = {
1288280,
},
["[DNT] Transform 12PM_Primitive_Decor_KnickKnack03"] = {
1288281,
},
["[DNT] Transform 12PM_Primitive_Decor_KnickKnack04"] = {
1288283,
},
["[DNT] Transform 12PM_Primitive_Decor_KnickKnack07"] = {
1288284,
},
["[DNT] Transform 12PM_Primitive_Decor_KnickKnack08"] = {
1288285,
},
["[DNT] Transform 12PH_Opulent_TableLight02"] = {
1288286,
},
["[DNT] Transform 12TR_Amani_Ritual_FuneraryUrn04"] = {
1288287,
},
["[DNT] Transform 12PM_Primitive_Storage_Urn02"] = {
1288288,
},
["[DNT] Transform 12PM_Primitive_Defense_Axe01"] = {
1288289,
},
["[DNT] Snow Pile"] = {
1288299,
},
["[DNT] Snow Slow"] = {
1288303,
},
["Void Old God Shader - Visual - KM"] = {
1288308,
},
["[DNT] Goal"] = {
1288309,
1288311,
},
["Holzspielzeug"] = {
1288310,
},
["Knuspriger Lammsalat"] = {
1288312,
},
["conversation {DNT}"] = {
1288313,
1289742,
1289959,
1290190,
1290495,
},
["Blühendes Arrangement"] = {
1288315,
},
["Latch (DNT)"] = {
1288316,
},
["Koffeinhaltiger Cider"] = {
1288317,
},
["Reizendes Sitzkissen"] = {
1288318,
},
["Falling (DNT)"] = {
1288319,
1290559,
},
["Charge Area Trigger (DNT)"] = {
1288321,
1290441,
},
["Manasturms Murlocalypse"] = {
1288323,
1288324,
1288337,
1290349,
},
["Biting Larvae Stomp [DNT]"] = {
1288329,
},
["Schlangenhautfutter"] = {
1296561,
},
["Cancel Latch (DNT)"] = {
1288338,
},
["Scenario Controller Skyriding (DNT)"] = {
1288351,
},
["Ghostly Object [DNT]"] = {
1288360,
1311569,
},
["[DNT] Ping boss"] = {
1288362,
},
["Hin- und hergerissen"] = {
1288369,
},
["Geisterhafte Interferenz"] = {
1288376,
1288377,
},
["Vine Pull Complete [DNT]"] = {
1288382,
},
["Vine Pulling Sound [DNT]"] = {
1288384,
},
["Twisted Vine [DNT]"] = {
1288385,
},
["[DNT] Contribute Water"] = {
1288398,
},
["[DNT] Achievement Credit"] = {
1288399,
},
["Carry 12TR_AMANI_STORAGE_CRATE01 [DNT]"] = {
1288402,
},
["Final Leg Scaling Spawning 01 - Periodic Trigger [DNT]"] = {
1288436,
},
["Final Leg Scaling Spawning 02 - Check For Players and Enemies [DNT]"] = {
1288437,
},
["Final Leg Scaling Spawning 03a - Send Event to Spawn T1 [DNT]"] = {
1288439,
},
["Final Leg Scaling Spawning 03b - Send Event to Spawn T3 [DNT]"] = {
1288440,
},
["[DNT] Medium Event - PushLoot"] = {
1288442,
},
["Windgeladen"] = {
1288452,
},
["[DNT] Thrall Vehicle"] = {
1288453,
1288642,
1290659,
1290668,
1322093,
},
["[DNT] Small Repeatables Selector"] = {
1288460,
},
["Scared Recruit (DNT)"] = {
1288461,
},
["[DNT] Wax Sculpture Player Choice"] = {
1288463,
},
["Kniefall"] = {
1288473,
},
["Nibys vertraglich zugesicherte Hilfe"] = {
1288477,
},
["[DNT] Medium Event Scheduler - Upper"] = {
1288481,
},
["[DNT] Cosmetic Void Drain"] = {
1288482,
},
["Throw Equipment (DNT)"] = {
1288483,
1290612,
},
["[DNT] Kaldorei Spirit Heal %"] = {
1288489,
},
["[DNT] Ping Wax Sculptor: Tocho Cloudhide [cost: 1]"] = {
1288501,
},
["[DNT] Ping Wax Sculptor: TLA [cost: 1]"] = {
1288502,
},
["[DNT] Ping Wax Sculptor: Dire Kobold [cost: 1]"] = {
1288503,
},
["[DNT] Ping Wax Sculptor: Ancient Kobold [cost: 1]"] = {
1288504,
},
["[DNT] Ping Wax Sculptor: Waxtail Mole [cost: 1]"] = {
1288505,
},
["[DNT] Ping Wax Sculptor: Pet Candle [cost: 1]"] = {
1288506,
},
["[DNT] Ping Wax Sculptor: Fog Beast [cost: 1]"] = {
1288507,
},
["[DNT] Ping Wax Sculptor: Deepflayer [cost: 1]"] = {
1288509,
},
["[DNT] Ping Wax Sculptor: Thrall [cost: 5]"] = {
1288511,
},
["[DNT] Ping Wax Sculptor: Jaina [cost: 5]"] = {
1288512,
},
["[DNT] Ping Wax Sculptor: Sylvanas [cost: 5]"] = {
1288513,
},
["[DNT] Ping Wax Sculptor: Anduin [cost: 5]"] = {
1288514,
},
["Feuersteinbeschwörung"] = {
1288517,
1288520,
},
["Demoralized Aura (DNT)"] = {
1288519,
},
["(DNT) Ritual Sites"] = {
1288523,
},
["[DNT] stun"] = {
1288526,
},
["List des tortollanischen Mönchs"] = {
1288528,
1288580,
},
["[DNT] Delay Cast Stun"] = {
1288531,
},
["12.0.7 Showdowns - Naigtal - Skiff - Gun - Fire"] = {
1288532,
},
["Gal'fon's Interact [DNT]"] = {
1288534,
},
["12.0.7 Showdowns - Naigtal - Skiff - Gun - Fire Impact"] = {
1288535,
},
["12.0.7 Showdowns - Naigtal - Skiff - Gun - Fire - Scatter"] = {
1288540,
},
["Notfalltörtchen"] = {
1288541,
1288544,
1288570,
},
["Fundbüro"] = {
1288543,
1288576,
1288579,
},
["[DNT] Void Assaults - Send Step 00 Credit"] = {
1288552,
},
["12.1.5  TLS/RTC Start [DNT]"] = {
1288557,
},
["[DNT] Medium Event - Upper Area"] = {
1288562,
},
["[DNT] Medium Event - Lower Area"] = {
1288563,
},
["[DNT] Cursed Curios - Scenario Entry - Legion"] = {
1288566,
},
["[DNT] Fishing Icon Bubble"] = {
1288594,
},
["Ping Leaves [DNT]"] = {
1288598,
1288601,
},
["Leichter Ritt"] = {
1288599,
1299969,
1299971,
},
["[DND] Pet Interact Check"] = {
1288600,
},
["[DNT] Rotleaf Pile"] = {
1288602,
},
["[DNT] Score - Update Current Points"] = {
1288621,
},
["Barricade Explosion 01 - Cover [DNT]"] = {
1288622,
},
["Barricade Explosion 02 - Missile [DNT]"] = {
1288623,
},
["Giftigen Schlamm beschwören"] = {
1288638,
},
["[DNT] Came from Razorwind"] = {
1288640,
},
["[DNT] Came from FP"] = {
1288641,
},
["[DNT] Hidden in Well"] = {
1288656,
},
["[DNT] Ping Flametender"] = {
1288678,
},
["Client Scene Linger (DNT)"] = {
1288681,
1292517,
},
["[DNT] Enemy Type Checker"] = {
1288685,
},
["Warteschlange für Das Primalistenbollwerk"] = {
1288699,
},
["Warteschlange für Höhlen der Infusion"] = {
1288706,
},
["Warteschlange für Zorn des Sturms"] = {
1288707,
},
["[DNT] Aura Removals"] = {
1288708,
},
["Warteschlange für Verworfene Arbeiten"] = {
1288710,
},
["Warteschlange für Riesenzorn"] = {
1288714,
},
["Warteschlange für Neltharions Schatten"] = {
1288715,
},
["Warteschlange für Grenze der Leere"] = {
1288716,
},
["Warteschlange für Schneise der Inkarnation"] = {
1288717,
},
["Warteschlange für Das Viridiangewebe"] = {
1288718,
},
["Warteschlange für Schicksal von Amirdrassil"] = {
1288720,
},
["Eingedämmte Verderbnis"] = {
1288722,
1294253,
1294440,
1295156,
1299281,
1299282,
1299283,
1301813,
1301814,
},
["[DNT] Ping Tank for Despawn"] = {
1288724,
},
["Convo (DNT)"] = {
1288749,
1288756,
},
["Warteschlange für Geschmolzene Invasion"] = {
1288750,
},
["[DNT] Reservation"] = {
1288754,
},
["Inspiration Banner 01 - Trigger Spell on Missile Impact [DNT]"] = {
1288770,
},
["Aura des Lich"] = {
1288779,
},
["Essenzfalle"] = {
1288787,
1288788,
1288789,
1288790,
1288791,
1295913,
1295914,
1305614,
1305664,
1305665,
1305666,
1315062,
1315170,
},
["Vipernwindgötze"] = {
1288794,
1288796,
1288797,
1288798,
1313649,
1314550,
1314570,
1314573,
},
["Verstaubtes Loatotem"] = {
1288801,
1288802,
1288803,
1288804,
1288805,
1314952,
1314955,
1314971,
1314972,
1314973,
1314974,
1314978,
},
["Fragment der Macht untersuchen"] = {
1288808,
},
["Zaubern"] = {
1288824,
},
["Gewölbe"] = {
1288825,
},
["Geist zersetzen"] = {
1288829,
1288830,
1292723,
1292724,
1292725,
1292726,
1292727,
1292728,
1292729,
1292730,
1292731,
1292732,
1292733,
1292734,
1292735,
1292736,
1303258,
1303500,
1305036,
1314214,
},
["Hülle erschöpft"] = {
1288859,
1288861,
},
["[DNT] Use Shield"] = {
1288863,
},
["Myzelblüte"] = {
1288875,
},
["[DNT] Scenario: Cursed Keepsake"] = {
1288876,
},
["(DNT) Void Assaults - Hostile Activity"] = {
1288886,
},
["Galaktische Leerenmatrix"] = {
1288902,
1296214,
},
["Herausforderung freischalten: Tentakel"] = {
1288893,
},
["Herausforderung freischalten: Besudelte Leichen"] = {
1288895,
},
["Herausforderung freischalten: Manifestationen"] = {
1288900,
},
["[DNT] Summon Soulcoiler Elite - Summon"] = {
1288909,
},
["[DNT] Summon Soulcoiler Elite - Missile"] = {
1288911,
},
["Herausforderung freischalten: Verstärkt"] = {
1288912,
},
["Hängendes Gespinst"] = {
1288913,
1288946,
},
["Ping Sarcophagus Bunny [DNT]"] = {
1288915,
},
["Herausforderung freischalten: Magischer Alarm"] = {
1288916,
},
["Herausforderung freischalten: Patrouillen"] = {
1288917,
},
["Herausforderungen freischalten: Bösartige Segen"] = {
1288918,
},
["Herausforderung freischalten: Funken"] = {
1288920,
},
["Eckgespinst"] = {
1288922,
1288938,
},
["[DNT] Medium Event Scheduler - Lower"] = {
1288925,
},
["Fisch kochen"] = {
1288927,
},
["Zu den Archiven teleportieren"] = {
1288928,
},
["Pillar Emerge Effect [DNT]"] = {
1288958,
1289048,
1289054,
},
["Schattengittergebietsauslöser"] = {
1288960,
},
["Recently Demon Has Been Summoned [DNT]"] = {
1288970,
},
["[DNT] Venom  Creation - Shadow - Multi Summon- ENHANCED"] = {
1288997,
},
["Müde Spinne"] = {
1289038,
},
["Seelenritual"] = {
1289045,
1289051,
1289056,
1289068,
},
["[DNT] Venom  Creation - Blood - ENHANCED"] = {
1289047,
},
["[DNT] 12.0.7 Showdowns - Naigtal - Event - Floating Shrooms - Treasure - Got Loot"] = {
1289050,
},
["Verpacken"] = {
1289052,
},
["[DNT] Summon Thaze'ala - Annihilation Time"] = {
1289066,
},
["Pillar Despawn Visual"] = {
1289070,
1289071,
},
["ALLGEMEINER erweiterter Brunnen aktiv"] = {
1289072,
},
["12.1 Ula'tek - LS5 - Q03a - Thaze'ala Attack 1"] = {
1289073,
},
["Fire Grate Area Trigger"] = {
1289074,
},
["12.1 Ula'tek - LS5 - Q03a - Kill Credit to Demon Creator: Soul Annihilated"] = {
1289075,
},
["[DNT] Venom Creation - Fire - ENHANCED"] = {
1289076,
},
["Ritual der Hydra"] = {
1289093,
1289251,
},
["Defense (DNT)"] = {
1289094,
1289095,
1289096,
1289097,
},
["Giftschleier"] = {
1289098,
},
["Donnerspucke"] = {
1289587,
},
["[DO NOT USE]Thunder Breathing"] = {
1289110,
},
["[UNUSE]Himmelssturzdonner"] = {
1289111,
},
["Void Old God Dissolve - Visual - KM"] = {
1289120,
},
["Dunkle Partikel studieren"] = {
1289146,
1289150,
},
["Ula'teks Geschenk"] = {
1299890,
1303477,
},
["Anim Replace - Stand -> Ready2HL"] = {
1289151,
},
["[DNT] Add to Vaults"] = {
1289156,
},
["[DNT] Health Aura - Deduct -1"] = {
1289158,
},
["[DNT]Charge"] = {
1289163,
1289167,
1289209,
1290244,
1290245,
},
["Wurzelwachstum"] = {
1289166,
1289170,
},
["Schmuckstück 4 aktiviert"] = {
1289172,
1295028,
},
["Schmuckstück 3 aktiviert"] = {
1289173,
1295023,
},
["Schmuckstück 2 aktiviert"] = {
1289174,
1295020,
},
["Schmuckstück 1 aktiviert"] = {
1289175,
1295014,
},
["[DNT] Deactivate Trinkets"] = {
1289176,
1295017,
},
["Latente Kultistin"] = {
1289182,
1289184,
},
["[DNT]RP Attack Area Trigger"] = {
1289189,
},
["[DNT] Ping Taplist -> Missile -> Summon"] = {
1289193,
},
["[DNT]Summon Poison egg"] = {
1289207,
1289286,
},
["[DNT]Summon Sand egg"] = {
1289208,
1289293,
},
["[DNT]RP Void AoE"] = {
1289211,
},
["Fangzahn von Ula'tek"] = {
1308808,
},
["Nach Silbermond zurückkehren"] = {
1289222,
},
["[DNT]Blood Stain"] = {
1289233,
},
["[DNT]Bug Juice"] = {
1289235,
},
["Spirituelles Bittgebet"] = {
1289239,
1289245,
},
["Adds Despawn Visual"] = {
1289247,
},
["[DNT] I Don't Feel So Well..."] = {
1289257,
},
["Faulende Kaskade"] = {
1289268,
1289270,
},
["Toxinausbruch"] = {
1291594,
},
["Erstarrtes Gift"] = {
1289282,
},
["[DNT]Summon Poison"] = {
1289289,
},
["[DNT]Summon Sand"] = {
1289291,
},
["Verschlungene Schritte"] = {
1289306,
1289828,
1293497,
},
["[DNT] Cosmetic Summon"] = {
1289309,
},
["[DNT]Blister Creep Visual Aura"] = {
1289314,
1290274,
},
["Met Grave Person (DNT)"] = {
1289324,
},
["Met Person A (DNT)"] = {
1289325,
},
["Met Person B (DNT)"] = {
1289326,
},
["Met Person C (DNT)"] = {
1289327,
},
["[DNT] Cosmetic Cast - Void"] = {
1289331,
1289669,
},
["Huschrochenhieb"] = {
1289335,
1289337,
1289338,
},
["[DNT] Spirit Realm"] = {
1289340,
},
["[DNT] Small 09 Target"] = {
1289347,
1289348,
1289349,
},
["Jagd nach Vergeltung"] = {
1289350,
},
["Qual manifestieren"] = {
1289354,
},
["Behausungszubehör sammeln: Baumhaus des üppigen Gartens - Tür"] = {
1289359,
},
["Behausungszubehör sammeln: Baumhaus des üppigen Gartens - Dach"] = {
1289361,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Jump - Lasso Spell Override"] = {
1289368,
},
["[DNT] Rune 01"] = {
1289383,
1289491,
},
["[DNT] Rune 02"] = {
1289389,
1289492,
},
["[DNT] Rune 03"] = {
1289391,
1289493,
},
["Zauber unterbrechen"] = {
1289398,
},
["[DNT] Conditional Visibility"] = {
1289399,
},
["Regung in der Tiefe"] = {
1289400,
},
["Korrosive Verstärkung"] = {
1289423,
1292295,
1293602,
},
["Tyrs Sicherheitsscheibe"] = {
1289424,
1298434,
1299904,
},
["<DNT> - Quest Credit"] = {
1289438,
1289439,
1289440,
1289441,
1289442,
1289443,
1289444,
1289445,
1289446,
},
["[DNT] Wax Statue EAB"] = {
1289454,
},
["[DNT] Ping Wax Sculptor: Alexstrasza [cost: 10]"] = {
1289456,
},
["[DNT] Ping Wax Sculptor: Candle Art [cost: 1]"] = {
1289457,
},
["[DNT] Ping Wax Sculptor: Dragon [cost: 10]"] = {
1289458,
},
["[DNT] Ping Wax Sculptor: Awakened Phalanx [cost: 5]"] = {
1289459,
},
["Im Auftrag von:"] = {
1289460,
},
["[DNT] Ping Wax Sculptor: Mushroom Lasher [cost: 1]"] = {
1289461,
},
["[DNT] Ping Wax Sculptor: Skipper [cost: 1]"] = {
1289462,
},
["[DNT] Ping Wax Sculptor: Strider [cost: 3]"] = {
1289463,
},
["[DNT] Ping Wax Sculptor: Wax Hulk [cost: 3]"] = {
1289464,
},
["[DNT] Ping Wax Sculptor: Torchsnarl [cost: 5]"] = {
1289465,
},
["[DNT] Ping Wax Sculptor: Wax Golem [cost: 10]"] = {
1289466,
},
["[DNT] Ping Wax Sculptor: Rock Snail [cost: 1]"] = {
1289467,
},
["[DNT] Ping Wax Sculptor: Lava Snail [cost: 3]"] = {
1289468,
},
["[DNT] Ping Wax Sculptor: Kobyss [cost: 3]"] = {
1289469,
},
["[DNT] Ping Wax Sculptor: Kobold Friend [cost: 1]"] = {
1289470,
},
["[DNT] Ping Wax Sculptor Special: You [cost: 10]"] = {
1289471,
},
["[DNT] Community Wax Player Choice"] = {
1289474,
},
["Gemeinschaftswachs spenden"] = {
1289475,
},
["Gemeinschaftswachs erhalten"] = {
1289476,
},
["Kürzlich Wachsspende erhalten"] = {
1289477,
},
["Kürzlich Wachs gespendet"] = {
1289478,
},
["[DNT] Wax Cauldron Bunny Donation Trigger"] = {
1289479,
},
["In Wachsschmelzgerät!"] = {
1289480,
1291573,
},
["[DNT] Wax Cauldron Override"] = {
1289481,
},
["Glänzender!"] = {
1289482,
1289511,
},
["[DNT] Rune01 Active"] = {
1289485,
},
["[DNT] Rune02 Active"] = {
1289486,
},
["[DNT] Rune03 Active"] = {
1289487,
},
["[DNT] Periodic Rune Selector"] = {
1289488,
},
["[DNT] Rune01 Credit"] = {
1289494,
},
["[DNT] Rune02 Credit"] = {
1289495,
},
["[DNT] Rune03 Credit"] = {
1289496,
},
["[DNT] Ritual Completed"] = {
1289497,
},
["[DNT] Er'inye Spawn Spell"] = {
1289498,
},
["[DNT] Community Wax visuals"] = {
1289499,
},
["[DNT] Ritual Complete - NPC"] = {
1289502,
},
["[DNT] Ritual Complete - Player"] = {
1289507,
},
["Geisterführer"] = {
1289508,
},
["[DNT] Hot/Cold - Summon"] = {
1289509,
},
["Zügige Sicherheit"] = {
1289513,
},
["Venom Sigil [DNT]"] = {
1289517,
1289542,
},
["[DNT] Speak to Er'inye"] = {
1289524,
1289551,
1289857,
},
["[DNT] Speak to Tortured Spirit"] = {
1289528,
},
["[DNT] Crossbow Visual"] = {
1289529,
},
["[DNT] Teleport to Ashenvale"] = {
1289533,
},
["Met Final Person (DNT)"] = {
1289538,
},
["Met Chef Person (DNT)"] = {
1289539,
},
["Got Potion (DNT)"] = {
1289540,
},
["[DNT] Teleport to Durotar"] = {
1289541,
1322813,
},
["[DNT]Poison Spawn"] = {
1289544,
},
["[DNT]Sand Spawn"] = {
1289547,
},
["Looted the Treasure [DNT]"] = {
1289548,
},
["Gespenstergang"] = {
1289558,
1320553,
},
["[DNT] Jump Attack"] = {
1289559,
},
["Gespensterteleport"] = {
1289560,
1320566,
},
["[DNT] Push Key"] = {
1289564,
},
["[DNT] Push Stew"] = {
1289565,
},
["[DNT] Push Potion"] = {
1289566,
},
["Kill Credit [DNT] Broadcast"] = {
1289569,
1296980,
},
["Thrall pingen"] = {
1289576,
1289703,
},
["12.0.7 Showdowns - Naigtal - Skiff - Gun - Firing Burst"] = {
1289581,
},
["[DNT] Artifact Channel"] = {
1289582,
},
["Grabendes Hervorbrechen"] = {
1289585,
},
["Atem und Blut"] = {
1289592,
1289593,
},
["12.0.7 Showdowns - Naigtal - Skiff - Transport Rider"] = {
1289599,
},
["[DNT] Add to Big Micro"] = {
1289601,
},
["[DNT] 12.0.7 Showdowns - Ethereal Transport Skiff - Transport Loot"] = {
1289604,
},
["[DNT] 12.0.7 Showdowns - Ethereal Transport Skiff - Transport Loot Interact"] = {
1289609,
},
["[DNT] Bear's Burden - Grasping Vines"] = {
1289614,
1290175,
1290176,
},
["[DNT] 12.0.7 Showdowns - Ethereal Transport Skiff - Transport Loot Interact Prompt"] = {
1289619,
},
["Cosmetic - Shadow Spawn"] = {
1289649,
},
["Visage Chosen Identity Tracker [DNT]"] = {
1289650,
},
["[DNT] Serpent Burrow Bunny"] = {
1289652,
},
["[DNT] Energy Missile"] = {
1289656,
1293582,
},
["[DNT] Void Decal 01"] = {
1289657,
},
["[DNT] Void Decal 02"] = {
1289658,
},
["[DNT] Void Decal 03"] = {
1289659,
},
["[DNT] Void Decal 04"] = {
1289660,
},
["[DNT] Void Decal 05"] = {
1289661,
},
["[DNT] Void Decal 06"] = {
1289662,
},
["Wachstopf halten"] = {
1289663,
},
["Perlenverzierung"] = {
1289685,
},
["Nicht erhörte Anrufung"] = {
1289686,
1289687,
1289704,
},
["Bindung des Erwachens"] = {
1289696,
1295196,
1306178,
1312137,
},
["[DNT] Empty Soul Spawn"] = {
1289701,
},
["[DNT] Death Spell"] = {
1289706,
1289708,
1289709,
},
["[DND] Firework - Red - Normal or Triburst"] = {
1289710,
},
["Brut von Ula'tek"] = {
1289715,
1289770,
},
["[DND] Firework - Blue - Straight or Triburst"] = {
1289719,
},
["[DNT] Summon Large Rock Object"] = {
1289721,
},
["Heilige Bewaffnung"] = {
1289728,
1289890,
1289892,
},
["12.0.7 Showdowns - Naigtal - WQ - Simple - 002 - Submerged Skiff"] = {
1289730,
},
["[DNT] Ritual Site OOB"] = {
1289732,
1289733,
},
["[DNT] Quest Start Ping"] = {
1289736,
},
["Kriegsbärenharnisch der Bleichborken"] = {
1289737,
1289799,
},
["Eisensaftgriff"] = {
1289743,
},
["[DNT] Large Rock Interact [4] Player is Carrying"] = {
1289748,
},
["Bonuswurf für großzügigen Kasten"] = {
1289751,
},
["[DNT] Carry-Check Aura"] = {
1289763,
},
["12.0.7 Showdowns - Naigtal - Skiff - End Looping Route"] = {
1289765,
},
["Portal zu Tokkas Landung"] = {
1289768,
},
["Antlitz des Krieges"] = {
1289789,
1293563,
},
["Amani Endeavor [DNT]"] = {
1289790,
},
["[DND] Firework - Green - Normal or Triburst"] = {
1289803,
},
["[DND] Firework - Pink - Triburst"] = {
1289816,
},
["[DND] Firework - Explosion"] = {
1289818,
},
["[DND] Firework - Anniversary"] = {
1289819,
},
["Kill Swarm - Damage Spell [DNT]"] = {
1289821,
},
["[DND] Firework - Alliance"] = {
1289823,
},
["[DND] Firework - Horde"] = {
1289824,
},
["[DNT] Ghost Shift"] = {
1289825,
},
["Foliant der Könige sammeln"] = {
1302059,
},
["[DNT] Challenge Multiplier Tracker"] = {
1289827,
},
["[DNT] Small Repeatable Reset"] = {
1289834,
},
["Überladene Manazelle erschaffen"] = {
1289848,
},
["[DNT] Add to medium06"] = {
1289850,
},
["Hungernder Scheiterhaufen"] = {
1294742,
1305399,
1305421,
},
["Astrale Verderbnis"] = {
1289867,
},
["[DNT] Balloon"] = {
1289876,
1289877,
},
["[DNT] Rope Beam"] = {
1289878,
},
["[DNT] Balloon Scale"] = {
1289880,
1289881,
1299359,
},
["Geheime Eskorte"] = {
1289883,
1289884,
1289885,
},
["[DNT] Balloon Scale - Periodic"] = {
1289887,
},
["Entfernungstracker für geheime Eskorte"] = {
1289893,
},
["[DNT] Toss Hot Wax"] = {
1289905,
1292677,
},
["Ewiger Alptraum"] = {
1289915,
},
["Ruheloser Amani"] = {
1289919,
1290163,
1290173,
1290180,
1290322,
1295397,
},
["[DNT] Toss Wax Impact"] = {
1289920,
},
["Ruf der Hingabe"] = {
1289971,
1291558,
},
["Gestank des Rankenrufers"] = {
1289925,
1290166,
},
["[DNT] Demonic Language Comprehension"] = {
1289930,
},
["[DNT] Spilled Wax trigger visual"] = {
1289933,
},
["Wachs ist klebrig"] = {
1289935,
},
["[DNT] Toss Wax Miss Summon"] = {
1289936,
},
["Hingebungsvolle Verfolgung"] = {
1289949,
1289951,
},
["[DNT] Wax Cauldron Active"] = {
1289952,
},
["[DNT] Speak to Quartermaster"] = {
1289956,
},
["Zusammengeknüllte Schriftrolle"] = {
1289960,
},
["Generic: Turn-in Circle, Dark Blue, 3x"] = {
1289961,
},
["Area Trigger Visual, Dark Red"] = {
1289963,
},
["Area Trigger Visual, Green"] = {
1289965,
},
["12.0.7 Showdowns - Naigtal - Skiff - Exit Skiff (with random delay)"] = {
1289969,
},
["[DNT] Knockback Aura"] = {
1289976,
},
["Fly Through Snakes - Normal [DNT]"] = {
1289977,
},
["Verlorene Seelen"] = {
1289978,
1290272,
1290310,
},
["Wachs im Topf!"] = {
1290027,
},
["Giftkugel"] = {
1290033,
},
["Giftige Flut"] = {
1290179,
},
["[DNT] Recording Start"] = {
1290048,
},
["Weggeworfener Trank"] = {
1290049,
},
["Misshandeltes Relikt"] = {
1290053,
},
["Spähkamera"] = {
1290055,
},
["Warnung: Außer Reichweite"] = {
1290062,
},
["Warnung: Zu nah"] = {
1290087,
},
["Geisterfreiheit"] = {
1290093,
},
["[DNT] Pot Pile Visuals"] = {
1290097,
},
["Wieder auf optimalem Abstand"] = {
1290098,
},
["Schlangenschwallerbrechen"] = {
1290108,
},
["Verdorbener Magen"] = {
1290109,
},
["Abbeißen"] = {
1290111,
},
["12.1 Ula'tek - LS5 - Name Override for Med'jai [DNT]"] = {
1290112,
},
["Jetzt 'Beide läuten' ausführen"] = {
1290141,
1331085,
},
["Beide läuten"] = {
1290142,
},
["Mit Musik erfülltes Herz"] = {
1290148,
1290204,
},
["Auf Thromnil warten"] = {
1290158,
},
["Start Conversation - Laborer 1"] = {
1290182,
},
["Ula'teks Dominanz"] = {
1290189,
1290193,
},
["Ereignisstrahl von Algalon"] = {
1290191,
1290309,
1290401,
},
["Höhepunkt des Ereignisstrahls von Algalon"] = {
1290192,
1290317,
1290402,
},
["Cosmetic - EmoteWave"] = {
1290200,
},
["Ereignis zu 'Leuchtsignal entzünden'"] = {
1290206,
},
["Kraft der Rankenblüte"] = {
1290208,
1290216,
1290217,
},
["Höhepunktereignis"] = {
1290210,
},
["[DNT] Increment Soulcoil Rite"] = {
1290219,
},
["[DNT] Jump-Charge-Pull"] = {
1290220,
},
["[DNT] Candle Pot - Summon"] = {
1290233,
},
["[DNT] Wax Pot Cleanup"] = {
1290234,
},
["Voller Topf!"] = {
1290236,
1290247,
},
["[DNT] Major Event - PushLoot"] = {
1290237,
},
["Docht im Topf!"] = {
1290238,
},
["Wachs zu heiß!"] = {
1290239,
},
["[DNT] Wick Pickup Visual"] = {
1290243,
},
["Nicht voller Topf!"] = {
1290246,
},
["Topf mit heißem Docht!"] = {
1290248,
},
["Topf abgekühlt!"] = {
1290249,
},
["[DNT] Apply Wick in the Pot"] = {
1290251,
},
["[DNT] Add to Major02"] = {
1290252,
},
["[DNT] Major Event Scheduler"] = {
1290255,
},
["12.1 Ulatek -  WQ Complex 28 - Cataloging - Cosmetic - Poison Beam Channel (RRN)"] = {
1290257,
},
["Tang durchsuchen"] = {
1290262,
},
["Etwas Böses im Inneren"] = {
1290266,
},
["Glöckchen"] = {
1290977,
},
["[DNT] Ping Public"] = {
1290277,
1290278,
1290279,
},
["[DNT] Ping Private"] = {
1290280,
1290281,
1290283,
},
["Topf, nicht heiß!"] = {
1290305,
},
["[DNT] Add to WorldBoss01"] = {
1290311,
},
["[DNT] Add to WorldBoss02"] = {
1290313,
},
["[DNT] Add to WorldBoss03"] = {
1290314,
},
["[DNT] Hide Child"] = {
1290315,
},
["[DNT] Hide Self"] = {
1290325,
},
["[DNT] Tick - Swim Idle"] = {
1290340,
},
["[DNT] Energy to 100 (80s)"] = {
1290341,
},
["Seelengewunden"] = {
1292751,
1292760,
1311788,
1313728,
},
["Gebüsch durchsuchen"] = {
1290359,
},
["Start Conversation - Fisher 1"] = {
1290362,
1290374,
},
["Start Conversation - Speed up"] = {
1290371,
},
["[DNT] Talking Head: Scenario C2 S2"] = {
1290372,
},
["Gebt Geschenk 02"] = {
1290377,
},
["[DNT] Dalaran Skybox Change"] = {
1290384,
},
["[DNT] Skybox change cover"] = {
1290388,
},
["Start Conversation - End Route"] = {
1290389,
},
["[DNT] Area Visuals"] = {
1290411,
},
["Vereinigte Schatten auslöschen"] = {
1290397,
},
["Verdichtete Schattenaura"] = {
1290399,
},
["[DNT] Imperator Pertinax - Area Trigger - On Player Enter - Ping"] = {
1290404,
},
["Material der Manaschmiede"] = {
1290406,
},
["Explodierende Eier"] = {
1290408,
},
["Stürmender Aqir"] = {
1290412,
},
["Giftige Luft"] = {
1290415,
},
["Anduin und Faerins Hilfe"] = {
1290416,
},
["Edle Soiree"] = {
1290417,
},
["Astalors Neugier"] = {
1290418,
},
["Egg Proc (DNT)"] = {
1290430,
},
["Collect Loot (DNT)"] = {
1290444,
},
["Portal überladen"] = {
1290452,
},
["Sorgfältig Rekalibrieren"] = {
1290457,
},
["[DNT] Ger'Lok Cosmetic Idle"] = {
1290467,
},
["[DNT] Cosmetic Corpse"] = {
1290470,
},
["Dochtstrang entwirren"] = {
1290474,
},
["[DNT] Exit Combat Phase"] = {
1290477,
},
["[DNT] Portal - Summon - Voidwalker"] = {
1290488,
},
["[DNT] Countdown Timer"] = {
1290496,
},
["Gespräch mithören"] = {
1290501,
},
["12.0.5 Event - Prop Hunt - Label Bunny - Hide Phase (For Seekers)"] = {
1290503,
},
["12.0.7 - Lorewalking - Loa - Rampage - Cosmetic - Loot Sparkles (5.00)"] = {
1290519,
},
["12.0.5 Event - Prop Hunt - Label Bunny - Hide Phase (For Hiders)"] = {
1290522,
},
["[DNT] Untangle Win"] = {
1290524,
},
["Fire Buff Area Trigger Visual [DNT]"] = {
1290527,
},
["[DNT]Player Detection Aura"] = {
1290529,
},
["[DNT]Hatch Single"] = {
1290535,
},
["[DNT]Hatch Multiple"] = {
1290540,
},
["[DNT]Player Detection Aura Multiple"] = {
1290541,
},
["Blood Grate Area Trigger"] = {
1290543,
},
["[DNT]Cobra Summon"] = {
1290545,
},
["Mutagener Regen"] = {
1290548,
1290549,
1290551,
1290562,
},
["Schallendes Gebrüll"] = {
1290552,
1290558,
},
["Schild des Sekundanten"] = {
1290553,
1290640,
},
["12.0.5 Event - Prop Hunt - Label Bunny - Seek Phase (For Hiders)"] = {
1290554,
},
["[DNT] Power Source Cosmetic Missile"] = {
1290555,
1290557,
},
["12.0.5 Event - Prop Hunt - Label Bunny - Seek Phase (For Seekers)"] = {
1290556,
},
["Vantusrune: Gezeiten"] = {
1303170,
1303171,
},
["Client Scene (DNT)"] = {
1290563,
1290731,
},
["Doppelbiss"] = {
1290570,
1298361,
1299067,
1301065,
},
["Bernharzrückstände"] = {
1290572,
},
["Entwirren..."] = {
1290580,
},
["Entwirrt!"] = {
1290581,
},
["[DNT] Kill Credit: Medium Event"] = {
1290584,
},
["[DNT] Kill Credit: Major Event"] = {
1290585,
},
["[DNT] Small Repeatable Abandon All"] = {
1290586,
},
["Instabiler Toter"] = {
1290632,
1290649,
1290658,
},
["[DNT] Ride Vehicle - SpawnGroup Only"] = {
1290607,
},
["Zirpender Wahnsinn"] = {
1290611,
},
["Bereit, Welpen zu waschen"] = {
1290615,
},
["Minchis Knochenflöte"] = {
1290626,
},
["Ping Gal'fon and Let'aka [DNT]"] = {
1290631,
},
["Ping Stage 1 Boss Corpse [DNT]"] = {
1290637,
},
["[DNT] Placing Fire"] = {
1290639,
},
["Blitzgefroren"] = {
1290646,
},
["Tarnfeld messen"] = {
1290653,
},
["Giftblasen"] = {
1290655,
},
["Bezeichnung - Suchphase (mit Verzögerung)"] = {
1290657,
},
["Kleintier beschwören"] = {
1290660,
},
["Abtauchen -> Auftauchen"] = {
1290661,
},
["[DNT] Remove Agility Course Auras"] = {
1290664,
},
["Gelegegift"] = {
1290666,
1290676,
1290723,
1290960,
},
["[DNT] Fake You Guardian Aura - Horde"] = {
1290670,
},
["Verbindung getestet"] = {
1290677,
},
["Rachsüchtiges Zischen"] = {
1290679,
},
["[DNT] sleep visual"] = {
1290681,
},
["Emerge -> Burst [DNT]"] = {
1290697,
},
["[DNT] East Graveyard"] = {
1290700,
},
["[DNT] Middle Graveyard"] = {
1290701,
},
["[DNT] North Graveyard"] = {
1290702,
},
["MountSpecial -> Brokenheart [DNT]"] = {
1290705,
},
["Y'meras Unsichtbarkeit"] = {
1290707,
},
["Blinzelnova"] = {
1290711,
1290740,
1290742,
1290743,
1292793,
1292794,
1296021,
1296025,
},
["Instabiler Energiekern"] = {
1290730,
},
["Raumriss"] = {
1324571,
},
["Quests beginnen"] = {
1290739,
},
["Portal zum Blitzfrostangriff"] = {
1290741,
},
["<DNT> Play Intro"] = {
1290745,
},
["Arator Combat (DNT)"] = {
1290746,
},
["Halduron Combat (DNT)"] = {
1290752,
1290772,
},
["Lernstrahl!"] = {
1290759,
},
["[DNT] Candlepot Despawn Ping"] = {
1290763,
},
["Wo Kerzentopf?"] = {
1290764,
},
["Portal zum Mugamba"] = {
1290765,
},
["Unsichtbarkeitsverbindung getrennt"] = {
1290768,
},
["Portal nach Vol'dun"] = {
1290769,
},
["Wachstopf nehmen"] = {
1290773,
},
["[DNT] Complete Conversation"] = {
1290776,
},
["[DNT] Pot aura cleanup"] = {
1290784,
},
["Junges packen"] = {
1290795,
},
["Kerzen machen!"] = {
1290796,
},
["Verdorrende Hitze"] = {
1290798,
},
["[DNT] candle making zone trigger visual"] = {
1290799,
},
["Arkane Abwehr"] = {
1290808,
},
["Leonas Geistereinstimmung"] = {
1290807,
},
["[DNT] Controller"] = {
1291243,
1292030,
1332652,
1332654,
},
["Erwachen der Brut"] = {
1290815,
},
["[DNT] Void Creature Portal Grow"] = {
1290816,
},
["[DNT] Void Creature Portal Opening"] = {
1290821,
},
["[DNT]End of Dungeon Run Ping for BI"] = {
1290857,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Interact"] = {
1290869,
},
["Vorbereitung auf den Flug"] = {
1290874,
},
["[DNT] Spirit Eagle - Maintain"] = {
1290876,
},
["[DNT] Spirit Eagle - Summon"] = {
1290877,
},
["Umbralgeistereinstimmung"] = {
1290886,
1290971,
},
["Unausweichliches Schicksal"] = {
1290890,
},
["Frostige Kälte"] = {
1290894,
},
["Tanzt, während alle zusehen"] = {
1290939,
1309902,
1309904,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - Hub to Center [DNT]"] = {
1290958,
},
["Tintenausstoß"] = {
1291021,
},
["Cosmetic - Arcane Teleport Out"] = {
1290970,
},
["Angered Ritualist - Name Override [DNT]"] = {
1290974,
},
["Angered Cryptguard - Name Override [DNT]"] = {
1290976,
},
["Decimus' Projektion"] = {
1291025,
},
["Schriftrolle der Ren'dorei manifestieren"] = {
1291032,
},
["[DNT] Player Controlling Vehicle"] = {
1291066,
1311992,
},
["[DNT] Player Controlling Lynx"] = {
1291070,
},
["[DNT] Player Inside WMO"] = {
1291074,
},
["Relikt auf Altar platzieren"] = {
1291079,
},
["Hält Relikt: Flammende Gleve"] = {
1291090,
},
["[DNT] Cosmetic Cosmic Missile - Complete Scenario"] = {
1291091,
},
["12.0.5 Event - Prop Hunt - Tagged Hider onSpawn"] = {
1291092,
},
["Prüfungsrelikt"] = {
1291094,
},
["Relikt fallen lassen"] = {
1291095,
},
["[DNT] Buffer"] = {
1291108,
},
["Phase Transition Stage 01 -> Intermission 01"] = {
1291111,
},
["Fixup [DNT]"] = {
1291122,
},
["Sturmringe"] = {
1319391,
1319392,
1319393,
},
["Forschungsfund"] = {
1291155,
},
["Gottloses Ritual"] = {
1291492,
},
["Schotten dichtmachen!"] = {
1291158,
},
["Suppe werfen!"] = {
1291159,
1291443,
},
["Volle Deckung!"] = {
1291160,
1291161,
1291348,
},
["12.1 Ula'tek - Temple Traversal - Eagle Cosmetic Signal Summon - 1. Maintain [DNT]"] = {
1291162,
},
["12.1 Ula'tek - Temple Traversal - Eagle Cosmetic Signal Summon - 2. Summon [DNT]"] = {
1291164,
},
["Ping Invis Eagles"] = {
1291165,
},
["12.1 Ula'tek - Temple Traversal - Flightmaster Phase for Eagles [DNT]"] = {
1291166,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - Hub to East Entrance [DNT]"] = {
1291171,
},
["Seelenfänger - Ausstoßen"] = {
1291178,
},
["Abgründige Verstärkung"] = {
1291221,
},
["Phase Transition Intermission 01 -> Stage 02"] = {
1291254,
},
["Phase Transition Stage 02 -> Intermission 02"] = {
1291255,
},
["Phase Transition Intermission 02 -> Stage 03"] = {
1291256,
},
["Unterbrechung: Untergetaucht"] = {
1291260,
},
["Anker des dunklen Partikels platzieren"] = {
1291263,
1291428,
},
["Relikt aufheben"] = {
1291265,
1291430,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - Center to East Entrance [DNT]"] = {
1291270,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - Center to Hub [DNT]"] = {
1291271,
},
["Hält Relikt: Dolche"] = {
1291272,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - East Entrance to Hub [DNT]"] = {
1291279,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - East Entrance to Center [DNT]"] = {
1291288,
},
["Hält Relikt: Großaxt"] = {
1291307,
},
["Hält Relikt: Speer"] = {
1291314,
},
["[DNT] Hour of Need"] = {
1291332,
},
["Den Riss öffnen"] = {
1291333,
1291424,
},
["Durch den Riss"] = {
1291336,
1291337,
1291401,
1291402,
1292912,
1297837,
1297841,
1303679,
},
["Lichtschleiermantel"] = {
1291349,
1297319,
1298067,
1300495,
1302114,
1303910,
},
["[DNT] Successful Hit On Pylon"] = {
1291370,
},
["[DNT] Moth Torch Summon"] = {
1291374,
},
["Grant Kill Credit: Candle Workshop [DNT]"] = {
1291376,
},
["[DNT] Summon Venom Pickup Multi"] = {
1291381,
},
["[DNT]Label Group 1"] = {
1291391,
},
["[DNT]Label Group 2"] = {
1291392,
},
["[DNT]Label Group 3"] = {
1291393,
},
["Gezackter Ansturm"] = {
1291399,
1291400,
},
["[DNT] Port to Acropolis"] = {
1291407,
1291408,
},
["[DNT] Port to Val"] = {
1291409,
1291410,
},
["Gleve aufheben"] = {
1291426,
},
["[DNT] Blood Barrier"] = {
1291439,
},
["[DNT] Blood Elf Orphan Time Paradox"] = {
1291447,
1293506,
1293509,
},
["[DNT] Blood Elf Orphan Time Paradox 2"] = {
1291450,
},
["Axt aufheben"] = {
1291451,
},
["Speer aufheben"] = {
1291452,
},
["Dolche aufheben"] = {
1291453,
},
["Ansteckende Dämpfe"] = {
1291461,
},
["Trennschlag"] = {
1291468,
},
["[DNT] Find Walkable Pup"] = {
1291486,
},
["Welpenaussehen klonen"] = {
1291487,
},
["[DNT] Agility Course End - Cover"] = {
1291490,
},
["[DNT]Dead Players Check"] = {
1291493,
},
["Üble Sporen"] = {
1291512,
1291513,
1291607,
1291612,
},
["Chronodynamo"] = {
1291522,
},
["[DNT] Cancel Walkable Pup Only"] = {
1291528,
},
["Slime Encounter 2 Aura for Shadow Adds"] = {
1291529,
},
["Slime Encounter 3 Aura for Fire Adds"] = {
1291531,
},
["Frischer Seelenduft"] = {
1291532,
1291533,
1291541,
1291550,
1297363,
},
["Collect Full_Layout_Human_Prefab_M01 room"] = {
1291546,
},
["Giftige Galle"] = {
1298880,
1298882,
1298884,
1311673,
},
["Instabiles Gefieder"] = {
1291559,
1291603,
1291610,
},
["Ätzende Seele"] = {
1291561,
1301467,
1302212,
1302213,
1302258,
1302259,
1304717,
1304871,
1304882,
1304887,
},
["Swarmer Holding Egg [DNT]"] = {
1291577,
},
["Zur Terrasse der Magister teleportieren"] = {
1291578,
1312047,
},
["Schlangenmaul"] = {
1303472,
},
["[DNT] Summon BBEG"] = {
1291582,
},
["[DNT] TEST May delete later"] = {
1291592,
},
["Corpse Extender [DNT]"] = {
1291606,
1292033,
},
["Schlangenexplosion"] = {
1291608,
},
["Kill Big Egg - Damage Spell [DNT]"] = {
1291609,
},
["Üble Spore"] = {
1291613,
},
["Ihr seid der letzte Versteckte!"] = {
1291616,
},
["Wabernder Geist"] = {
1291619,
1291620,
1291621,
1300468,
1309288,
1309541,
},
["Trägt Reliquiar"] = {
1291623,
1292285,
1292286,
},
["[DNT] Resummon Walkable Pup"] = {
1291639,
},
["Welpenfahrzeugaussehen klonen"] = {
1291643,
},
["[DNT] Clone Pup Vehicle - Cover"] = {
1291645,
},
["Water Dissolve Out"] = {
1291651,
},
["Topf fallen lassen!"] = {
1291653,
},
["Geschwindigkeit auf 2,5 festlegen"] = {
1291655,
},
["Geschwindigkeit auf 10 festlegen"] = {
1291656,
},
["Grüner Kreis"] = {
1291658,
},
["[DNT] Succeeded in Finding Forever Family"] = {
1291659,
},
["[DNT] Remove Succeeded in Finding Forever Family"] = {
1291660,
},
["[DNT] Cancel Fake Walking Aura"] = {
1291664,
},
["Area Trigger: Turn In (Circle) [DNT]"] = {
1291669,
},
["[DNT] Hide Adopted Pup"] = {
1291670,
},
["[DNT] Pot Pile Highlight"] = {
1291671,
},
["[DNT] Down with the Catch!"] = {
1291673,
1291680,
},
["Taumeln und betäuben"] = {
1291674,
},
["[DNT] Soul Channel"] = {
1291679,
1291681,
},
["Ritualstein des Jägers"] = {
1295897,
},
["[DNT] Blood Elf Orphan Time Paradox 3"] = {
1291684,
},
["Gewundenes Schlangenauge"] = {
1297385,
},
["Polierter Ammolit"] = {
1301037,
1301039,
},
["Echsenzusammenruf"] = {
1291693,
},
["Ihr befreien die Kerze!"] = {
1291695,
},
["Ruf des Brutwächters"] = {
1291699,
1291703,
1291707,
1291708,
},
["Ätzender Flügel"] = {
1291863,
},
["[DNT] Arcantina Portal Visuals"] = {
1291713,
},
["Giftbenetzte Lanze"] = {
1291716,
},
["Ikarischer Angriff"] = {
1291722,
1291765,
1291766,
1291774,
},
["Griff des Viperlings"] = {
1291869,
1291878,
1291899,
1303471,
},
["Verpestende Wolke"] = {
1303470,
},
["Blick des Gorgoneion"] = {
1302873,
1303469,
},
["Biss von Zul'jan"] = {
1291726,
},
["Füttert Luchsfisch"] = {
1291731,
},
["[DNT] Reset Key to Arcantina Cooldown"] = {
1291732,
},
["Verderbter Rausch"] = {
1291733,
},
["Fire Powerup - Despawn [DNT]"] = {
1291740,
},
["[DNT] Umbral Shell - Summons"] = {
1291757,
1291760,
},
["[DNT] Step Tracker"] = {
1291761,
},
["[DNT]Sunwing Death Marker"] = {
1291768,
},
["Giftguss"] = {
1292032,
},
["Minchi"] = {
1291781,
},
["Return to Location (DNT)"] = {
1291798,
},
["[DNT] PSU Dummy Phase"] = {
1291812,
},
["[DNT] Wick Winder channel"] = {
1291819,
},
["[DNT] Orweyna Leaves"] = {
1291820,
},
["[DNT] Wick Winder apply stack"] = {
1291821,
},
["Push Trigger (DNT)"] = {
1291823,
},
["Ätzender Reißzahn"] = {
1291832,
},
["Ping Minchi [DNT]"] = {
1291835,
},
["Ätzender Blick"] = {
1291861,
},
["Ätzende Schuppen"] = {
1291862,
},
["[DNT] Create Gear"] = {
1291874,
},
["Ritualgefäß des Seelenwinders"] = {
1307599,
},
["[DNT] Unlock Challenges"] = {
1291897,
},
["Gewaltiger Bums"] = {
1291922,
1291923,
1293460,
1296092,
1296094,
1296095,
1296133,
1296135,
1296138,
1300237,
},
["Beständige Schläge"] = {
1291929,
1291930,
},
["[DNT] Workshop Ready Aura"] = {
1291936,
},
["Steckt im Topf fest!"] = {
1291937,
},
["Kerze fertig!"] = {
1291947,
},
["[DNT] Crafted Candle visual"] = {
1291948,
},
["[DNT] Candle Pull Success ping"] = {
1291956,
},
["Kommunizieren"] = {
1291985,
1292496,
1292759,
},
["Klebriger Strang"] = {
1291986,
1291995,
1292000,
},
["[DNT] Agility Course - End"] = {
1291988,
},
["[DNT] Swing Test"] = {
1291989,
1291992,
1291996,
},
["Cosmetic - Chef Hat - Amani [DNT]"] = {
1291994,
},
["Lockender Tod"] = {
1291998,
},
["Sickergift"] = {
1292007,
},
["[DNT] Cancel the Cancel Aura"] = {
1292014,
},
["Ekelhafte Strahlen"] = {
1292018,
},
["[DNT] Reward Treats - 5"] = {
1292026,
},
["[DNT] Reward Treats - 10"] = {
1292027,
},
["Detektor aufsammeln"] = {
1292037,
},
["Inventar"] = {
1292038,
1292632,
},
["Aufhelfen"] = {
1292043,
},
["Telemetriesignal platzieren"] = {
1292045,
},
["[DNT] Placing Beacon"] = {
1292046,
1298140,
1298141,
1298142,
1298245,
1298246,
1298247,
},
["Verbundene Barriere"] = {
1292051,
1296065,
},
["Ätzender Schwung"] = {
1292053,
},
["Heldenhafte Kraft"] = {
1292058,
},
["Inventarentfernung"] = {
1292061,
},
["Giftköder"] = {
1292067,
},
["12.0.7 Showdowns - Naigtal - WQ - Simple - 001 - bouncy mushrooms 1"] = {
1292075,
},
["12.0.7 Showdowns - Naigtal - WQ - Simple - 001 - bouncy mushrooms 2"] = {
1292078,
},
["[DNT] Patrol Task Beacon"] = {
1292084,
},
["Ruhelose Überreste"] = {
1292085,
},
["[DNT] cancel donation channel"] = {
1292090,
},
["Wasserelementare"] = {
1292093,
1292094,
1292095,
1292096,
},
["Rope [DNT]"] = {
1292097,
},
["[DNT] Shrine Cosmetic"] = {
1292103,
},
["Pilzwurf"] = {
1292104,
1292105,
1300378,
},
["Omniumreminiszenz"] = {
1292108,
},
["[DNT] Medium Event Scheduler - All Events"] = {
1292109,
},
["[DNT] Ice Elemental Channel"] = {
1292110,
},
["[DNT] Fade Effect"] = {
1292111,
},
["Ätzende Präsenz"] = {
1292112,
1292144,
},
["Omniumfunke"] = {
1292113,
},
["Sturm der Qual"] = {
1292127,
1292128,
1292129,
1292140,
1292146,
1292178,
1292659,
1292663,
},
["Ätzende Hekte"] = {
1292153,
},
["Lithischer Federschmuck"] = {
1292166,
1303467,
},
["Poison Cloud Obstacle - Area Trigger Visual [DNT]"] = {
1292161,
},
["Hingebungsvolle Rückkehr"] = {
1292162,
},
["Grant Kill Credit: Commission Sculpture [DNT]"] = {
1292187,
},
["Tortollanische Schriftrollen"] = {
1292189,
},
["12.0 Max Campaign - Ch 1 - Lightblood - Cosmetic Phase Add"] = {
1292192,
},
["Rasende Macht"] = {
1292199,
},
["Schaurige Schläge"] = {
1292202,
1298972,
},
["Launenhaftigkeit"] = {
1292203,
1298974,
},
["Arkane Aufdeckung"] = {
1292204,
1298978,
},
["Schwere Wunden"] = {
1292205,
1298984,
},
["Miasma speien"] = {
1292207,
},
["12.0.7 Showdowns - Naigtal - Transport Skiff - Portal Route"] = {
1292210,
},
["12.0.7 Showdowns - Naigtal - Transport Skiff - Portal Route - Start"] = {
1292216,
},
["Frostberührt"] = {
1292217,
},
["Totem des Erwachens"] = {
1292218,
1295150,
},
["Myzelnetzwerk"] = {
1292221,
},
["Leerenschilde"] = {
1292224,
},
["Gravitationsfesseln"] = {
1293565,
1293843,
},
["Arkanes Opfer"] = {
1292227,
1295987,
},
["Leerenschlund"] = {
1292231,
1293947,
1294004,
},
["Kosmische Verbindungen"] = {
1292232,
1294036,
1294037,
1294039,
1294040,
},
["Pilzmantie"] = {
1292238,
},
["Phasenschreiten"] = {
1292239,
1296892,
1296893,
1296902,
1296905,
},
["Ouroborischer Kreislauf"] = {
1292249,
1303468,
},
["[DNT] Relic Interact Blocker"] = {
1292259,
},
["Hebt die Axt von Shadra'kor auf"] = {
1292269,
},
["Dampfschlote"] = {
1292271,
},
["Kosmischer Schrecken"] = {
1292272,
1294643,
},
["Wirbelnder Quasar"] = {
1292273,
1294681,
},
["Dornenranke"] = {
1292274,
1297708,
1297711,
1297720,
},
["Sprungkappenfeld"] = {
1292275,
1297754,
1297755,
1297756,
},
["Aufstiegsgift"] = {
1292276,
1292544,
},
["Essenzgleichgewicht"] = {
1292277,
1297829,
},
["Fire Aura - Boss Emote [DNT]"] = {
1292283,
},
["Schwebende Kapsel"] = {
1292288,
},
["Verbleibende Blase"] = {
1292290,
},
["[DNT] Reacting"] = {
1292294,
},
["Gefährlich scharfkantige Muschel"] = {
1292299,
1308341,
},
["Brüchiges Torgatotem"] = {
1292300,
},
["Gedankenkontrolllasso aufnehmen"] = {
1292301,
},
["[DNT] Summon Reliquary"] = {
1292302,
1292335,
1292336,
},
["[DNT] Pot knock up"] = {
1292306,
},
["Echo von Jawae"] = {
1292313,
},
["Ungebundene Flamme"] = {
1292323,
},
["Hebt den Stab der Adlerwacht auf"] = {
1292337,
},
["[DNT] Wake Up"] = {
1292341,
},
["Hebt die Kohlenpfanne der unbewachten Flamme auf"] = {
1292347,
},
["Hebt die Krone der sieben Ansprüche auf"] = {
1292351,
},
["Verschlinger-Gedankenkontrolle: Lasso"] = {
1292354,
1292355,
},
["Hebt die Knochen der Wegfindung auf"] = {
1292359,
},
["[DNT] Force Cast Tap List"] = {
1292362,
},
["Hebt die Klinge von Zan'jalis Spiegelbild auf"] = {
1292364,
},
["Gnok, Gnok, wer ist da?"] = {
1292366,
},
["[DNT] Time of Day - Sunset"] = {
1292370,
},
["[DNT] Time of Day - Sunrise"] = {
1292371,
},
["[DNT] Time of Day - Noon"] = {
1292372,
},
["[DNT] Time of Day - Revert"] = {
1292373,
},
["Böse Blicke"] = {
1292388,
1292752,
1292758,
1292761,
},
["[DNT] 12.1 Delves - Season 2 - Renown - 01 - Reward Rank 1 - Decor"] = {
1292393,
},
["Verschlinger kontrollieren"] = {
1292408,
},
["Todesrausch"] = {
1292428,
1292429,
1292430,
1292431,
1292469,
1292529,
1292549,
1292550,
},
["Urzeitliches Stampfen"] = {
1292435,
1292437,
},
["[DNT] Boss Kill"] = {
1292438,
},
["Fisch schleudern"] = {
1292439,
1292440,
1292470,
1292791,
1292792,
1295817,
1295819,
1295821,
},
["Überreste verschlingen"] = {
1292442,
1292479,
1292483,
},
["[DNT] Relic At Altar"] = {
1292444,
},
["[DNT] Ping Bunny"] = {
1292455,
},
["DNT"] = {
1292471,
1294759,
1294779,
},
["12.0.7 Showdowns - Naigtal - WQ - Simple - 002 - Ethereal Gun"] = {
1292478,
},
["Feuerpistole"] = {
1292487,
},
["Feuereinschlag"] = {
1292488,
},
["Widerlicher Fisch"] = {
1292490,
1296535,
1296872,
},
["[DNT] Erupt"] = {
1292492,
},
["Fischdetektor"] = {
1292494,
1295448,
},
["Uralter Speer"] = {
1292500,
1292501,
1292502,
1292504,
1292530,
},
["Leerenspirale"] = {
1292509,
1292511,
},
["Arkaner Streich"] = {
1292515,
},
["Chaotische funkelnde Aura"] = {
1292516,
},
["[DNT] Vehicle Entrance"] = {
1292520,
},
["[DNT] Create Acid Pool"] = {
1292527,
},
["Hexhaufen untersuchen"] = {
1292538,
},
["[DNT] Hex Pile Knock Over"] = {
1292542,
},
["Ghostly Ritual Circle Area Trigger Visual [DNT]"] = {
1292551,
},
["12.0.7 Showdowns - Naigtal - Skiff - Assault Skiff - Crashing Damage"] = {
1292555,
},
["Geistveränderndes Miasma"] = {
1292557,
},
["[DNT] Player Inside WMO - Corpse Catcher"] = {
1292559,
1292561,
},
["Naigtalsporen"] = {
1292563,
},
["12.0.7 Showdowns - Naigtal - Skiff - Assault Skiff - Heavy Damage"] = {
1292565,
},
["Gedankenkontrolle durchbrechen"] = {
1292584,
},
["[DNT] Hex Pile Knocked Over"] = {
1292589,
},
["Kosmetisch, unsichtbar"] = {
1292595,
1293855,
},
["12.0.7 Showdowns - Naigtal - Skiff - Assault Skiff - Damage"] = {
1292599,
},
["Object Vehicle - Despawn on Exit [DNT]"] = {
1292600,
},
["12.0.7 Showdowns - Naigtal - Skiff Routes - Bombing Run Crash"] = {
1292620,
},
["12.0.7 Showdowns - Naigtal - Skiff Routes - Bombing Run Splash"] = {
1292624,
},
["Inventar laden"] = {
1292631,
},
["[DNT] Active Participant Check"] = {
1292640,
},
["[DNT] Is Active Participant"] = {
1292641,
},
["Säure als Blut"] = {
1292642,
},
["Opferbund"] = {
1292643,
},
["Schutz der Med'jai"] = {
1292645,
1292664,
},
["[DNT] Safe Zone"] = {
1292646,
1293535,
1309832,
},
["Vergesst es."] = {
1292658,
},
["[DNT] Ping Shrine"] = {
1292660,
},
["Richtig fest ziehen"] = {
1292661,
},
["Teleportiert!"] = {
1292662,
},
["Nekrotischer Feger"] = {
1292665,
},
["[DNT] Heal Nearest Enemy - 2"] = {
1292667,
},
["[DNT] Is Active Participant - Cancel Aura"] = {
1292671,
},
["[DNT] Heal Ally"] = {
1292672,
},
["[DNT] Heal Nearest Enemy - 1"] = {
1292673,
},
["Bevorstehender Teleport"] = {
1292680,
},
["[DNT] Fear on Death"] = {
1292681,
},
["Entsetzliches Ende"] = {
1292682,
},
["Zornesköder"] = {
1292689,
},
["Shaja Gives Vial [DNT]"] = {
1292693,
},
["Verzaubertes Chaos"] = {
1292697,
},
["Berufsherzschlag"] = {
1292704,
},
["Generic Blue - Transform Invisible, Uninteractable on Periodic Trigger (DNT)"] = {
1292741,
},
["Ruhelose Seele"] = {
1292744,
},
["Froststreich"] = {
1292747,
},
["Verderbender Einfluss"] = {
1292776,
},
["Epuverwandlung"] = {
1292784,
},
["Nemaverwandlung"] = {
1292785,
},
["Gebbo verwandeln"] = {
1292786,
},
["Epu besiegt"] = {
1292787,
},
["Gebbo besiegt"] = {
1292789,
},
["Nema besiegt"] = {
1292790,
},
["Eisgebundene Flamme"] = {
1292795,
},
["Unheimliche Flammen"] = {
1292796,
},
["[DNT] 12.0.7 Event - Prop Hunt - Tutorial - Seeker"] = {
1292801,
},
["[DNT] Destroy Crab Tomalley"] = {
1292802,
},
["Shajas Segen"] = {
1292803,
1302381,
},
["[DNT] Sky is Falling - 2"] = {
1292808,
},
["Grabende Eisexplosion"] = {
1292826,
},
["[DNT] Sky is Falling - 1"] = {
1292819,
},
["[DNT] Sky is Falling - Aura"] = {
1292821,
},
["Antigifthülle"] = {
1292822,
},
["Einhalt geboten"] = {
1292824,
},
["12.0.7 Showdowns - Naigtal - Skiff - Assault Skiff"] = {
1292825,
},
["[DNT] Obliteration Spheres - Damage Aura"] = {
1292827,
},
["[DNT] Rift Vortex - Effect Aura"] = {
1292830,
},
["[DNT] Obliteration Spheres - 2"] = {
1292837,
},
["[DNT] Obliteration Spheres - 1"] = {
1292839,
},
["[DNT] Obliteration Spheres - Aura"] = {
1292840,
},
["Gewichtete Bolas"] = {
1292841,
1293095,
1293417,
1293419,
},
["Frostiges Toxin"] = {
1292844,
},
["Fokussieranker platzieren"] = {
1292845,
},
["Stachelschnappfalle"] = {
1292848,
1292901,
1292903,
1293374,
1293406,
},
["12.0.7 Showdowns - Naigtal - Skiff - Assault Skiff - Enable ExtraAbilities"] = {
1292849,
},
["[DNT] Command Snakeoids"] = {
1292850,
},
["[DNT] Anchor Credit"] = {
1292854,
1292855,
1292856,
1293034,
},
["[DNT] Rift Vortex - 1"] = {
1292859,
},
["Fokussieranker verbinden"] = {
1292860,
},
["[DNT] Rift Vortex - 2"] = {
1292861,
},
["[DNT] Rift Vortex - Aura"] = {
1292862,
},
["Geisterfall"] = {
1292863,
1305692,
},
["Ekto-Verlangsamung"] = {
1292867,
},
["Instabiler Geist"] = {
1292869,
},
["Verankerte Verbindung"] = {
1292872,
1292877,
1292878,
1293037,
},
["12.0.7 Showdowns - Naigtal - Skiff - Assault Skiff - Camera Scene - Waiting to Launch"] = {
1292873,
},
["Freigesprüht"] = {
1292875,
},
["12.0.7 Showdowns - Naigtal - Skiff - Assault Skiff - Countdown - Nearby"] = {
1292876,
},
["12.0.7 Showdowns - Naigtal - Skiff - On Bombing Run"] = {
1292882,
},
["[DNT] Range Increase"] = {
1292884,
},
["12.0.7 Showdowns - Naigtal - Skiff - Show Health DISABLED"] = {
1292886,
},
["Verankerter Durchgang"] = {
1292888,
},
["Sengendes Bohren"] = {
1292889,
1292890,
1293004,
},
["Gift kontrollieren"] = {
1292892,
},
["Seelenfallen"] = {
1292905,
1293042,
1293104,
},
["Spielercharakter verwandeln"] = {
1292909,
},
["Verhandelbarer Vertrag"] = {
1292996,
},
["[DNT] Jump Back 4 yd"] = {
1293009,
},
["[DNT] Summon Decoy"] = {
1293016,
},
["Leerenenthüllung"] = {
1293017,
},
["Ula'teks Opferregen"] = {
1293018,
},
["Verschlinger unter Kontrolle"] = {
1293019,
},
["Corpse Trap - Visual"] = {
1293026,
},
["Hexaportiert"] = {
1293029,
},
["[DNT] Decoy You"] = {
1293032,
},
["Fluten der Qual"] = {
1293043,
1293191,
},
["[DNT] Corpse Trap - 1"] = {
1293047,
1293081,
},
["Schlangensturm"] = {
1296895,
1296897,
1296899,
},
["Geist der Rebellion"] = {
1293052,
1293055,
},
["Beflügelnde Bombe"] = {
1293054,
1293056,
1293060,
1293116,
},
["Erlöste Seele"] = {
1293058,
},
["[DNT] Port to Transit Platform"] = {
1293061,
1293062,
1293089,
1293090,
},
["[DNT Dripping Water"] = {
1293064,
},
["[DNT] Waiting for Pick-Up"] = {
1293065,
},
["[DNT] Channeling Wax Cauldron"] = {
1293086,
},
["Verbleibende Kapsel"] = {
1293097,
},
["Seelenfallen aktivieren"] = {
1293114,
},
["Trägt die Klinge von Zan'jalis Spiegelbild"] = {
1293120,
},
["Saltation"] = {
1293122,
},
["Blutrassel"] = {
1298559,
1304527,
},
["[DNT] Clear Voidspire"] = {
1293124,
1294168,
1295592,
},
["Sturmruf der Schlange"] = {
1293131,
},
["Blutige Phiole"] = {
1293135,
1293138,
},
["12.0.7 Week 4 Timer Widget (DNT)"] = {
1293152,
},
["[DNT] Push Out Visual"] = {
1293192,
},
["Trägt die Axt von Shadra'kor"] = {
1293193,
},
["Trägt den Stab der Adlerwacht"] = {
1293195,
},
["Bindungen des Erwachens"] = {
1293197,
},
["Trägt die Kohlenpfanne der unbewachten Flamme"] = {
1293200,
},
["Trägt die Knochen der Wegfindung"] = {
1293201,
},
["Trägt die Krone der sieben Ansprüche"] = {
1293202,
},
["Weiter Fall"] = {
1293203,
1293205,
},
["Greifende Tiefen"] = {
1293212,
1300470,
1300508,
},
["Den magischen Schutz auflösen"] = {
1293215,
1293364,
1293367,
},
["Ula'teks Kugeln"] = {
1293216,
},
["Entführungsvortex"] = {
1293217,
1293226,
1293328,
},
["Zutaten kombinieren"] = {
1293231,
},
["Fokussierte Pein"] = {
1293236,
},
["[DNT] Kill Credit - Destroy Ethereal Tools"] = {
1293234,
},
["[DNT] Destroy Harvester Machine"] = {
1293237,
},
["Welle der Pein"] = {
1293245,
1293250,
1293252,
1293253,
1293255,
1293269,
1293270,
1293271,
1293273,
1293275,
1293276,
1293281,
1293291,
},
["12.1 Delves - TwilightsBlade01 - V04 - Boss: Ping"] = {
1293246,
},
["[DNT] Ula'tek Wind Serpents"] = {
1293272,
},
["[DNT] Candle Yank Warning"] = {
1293279,
},
["[DNT] Bonus Event Eligible Aura"] = {
1293290,
},
["Zerfleddertes Kriegsbanner der Amani"] = {
1295770,
},
["Schneerasen"] = {
1293335,
},
["Widerwärtiges Experiment"] = {
1293338,
1293339,
},
["Ruhelose Revanche"] = {
1293343,
},
["Leerendurchbohrer"] = {
1293895,
1293915,
1293917,
},
["[DNT] Drop Any Relic"] = {
1293350,
},
["[DNT] Kill Credit: Hatch Egg"] = {
1293360,
},
["Sofortiger Selbstmord – Gift"] = {
1293365,
},
["Elan des Gifts"] = {
1293366,
},
["[DNT] Wave of Anguish - Aura"] = {
1293372,
},
["[DNT] Scale"] = {
1293376,
},
["[DNT] Voided Venom"] = {
1293377,
1293900,
},
["Im Haus"] = {
1293382,
},
["[DNT] Visibility Booster"] = {
1293384,
},
["Override Display (DNT)"] = {
1293413,
},
["(DNT) Override"] = {
1293416,
},
["Steuert das Schiff!"] = {
1293430,
},
["Tokka beschwören"] = {
1293431,
},
["[DNT] Port to Cave"] = {
1293435,
1293436,
},
["[DNT] Port to Transit Hub"] = {
1293438,
1293439,
},
["Schnitt des Scharfrichters"] = {
1293457,
},
["Gewölbe öffnen"] = {
1293463,
},
["Begleitet von Thaze'ala"] = {
1293470,
1300158,
},
["Thaze'ala beschwören"] = {
1293471,
},
["12.1 Ula'tek - Warrior - Guardian - Thaze'ala - OnSpawn [DNT]"] = {
1293474,
},
["[DNT] Despawn Spell"] = {
1293488,
},
["[DNT] Energy to 100 (60s)"] = {
1293490,
},
["Essenzinfusion der Hal'hadar"] = {
1293498,
},
["Ka'bubb"] = {
1293503,
1293504,
},
["Arcane Beam Generic - [DNT]"] = {
1293531,
},
["Prozession"] = {
1293533,
},
["Zauberschutz des Flammensprechers"] = {
1293534,
},
["Kopfballtritt"] = {
1293541,
1295252,
1295257,
1297411,
1297412,
1297415,
1297424,
},
["[DNT] Well Visual"] = {
1293547,
},
["Überquellende Dunkelheit"] = {
1293564,
},
["[DNT] Standing In Fishing Spot"] = {
1293572,
},
["Mark for Death Enabler"] = {
1293579,
},
["[DNT] AreaTrigger Hit"] = {
1293580,
},
["[DNT] Grub Hit"] = {
1293581,
},
["[DNT] Worm Hit"] = {
1293585,
},
["Tintenschweifs verstärktes Kanu nehmen"] = {
1293587,
1293590,
},
["[DNT] Abyss Angler - Reward - Scaling"] = {
1293593,
},
["[DNT] Ride Aura"] = {
1293596,
},
["Abrisswurf-Highlight"] = {
1293603,
},
["Zerschmetternder-Wurf-Highlight"] = {
1293610,
},
["Dunkelheit austreiben"] = {
1293614,
},
["[DNT] Fel Grub Spawn Aura"] = {
1293622,
},
["Harpunentau – Sprungangriff"] = {
1293633,
},
["[DNT] Kill Credit: Find Hatchling"] = {
1293679,
},
["Docht nehmen"] = {
1293680,
},
["[DNT] Freed Candle Channel"] = {
1293683,
},
["[DNT] Floating Candle Visuals"] = {
1293684,
},
["Falsche Fronten"] = {
1293691,
1293707,
},
["12.1 Delves - TwilightsBlade01 - V04 - Bottomless Pit: Change State"] = {
1293702,
},
["[DNT] Void Stone"] = {
1293703,
},
["Wechselnde Immunität"] = {
1293713,
1293715,
1293716,
1293717,
1293721,
1293723,
1293725,
},
["Lebensbund"] = {
1293731,
1293759,
},
["[DNT] Lifeline Connection"] = {
1293732,
},
["Hört eine weitere Geschichte"] = {
1293744,
1293766,
1321550,
1321551,
1321552,
1321553,
1321554,
1327160,
1327176,
1327189,
1327192,
1327195,
1327197,
},
["Abscheuliche Flut"] = {
1293749,
1302964,
1302966,
},
["12.0.7 Showdowns - Naigtal - Skiff - Assault Skiff - Bindsight"] = {
1293753,
},
["[DNT] Lifeline Rez"] = {
1293756,
},
["12.1 Delves - All - Ula'tek Poison Pool: Spawn Spell, Large, Tall"] = {
1293757,
},
["Dezi Throw Scrolls 01 - Periodic Trigger [DNT]"] = {
1293770,
},
["Dezi Throw Scrolls 02 - Missile [DNT]"] = {
1293773,
},
["[DNT] Wake of the Darkwell Completion RP"] = {
1293778,
},
["[DNT] Candle Workshop Start Notification"] = {
1293780,
},
["12.0.7 Showdowns - Naigtal - WQ - Simple - 002 - Ethereal Gun Destroyed"] = {
1293791,
},
["Skiff reparieren"] = {
1293797,
},
["Stoß der Schlange"] = {
1293825,
1294982,
},
["[DNT] Remove Lifeline Connection"] = {
1293832,
},
["[DNT] Death World"] = {
1293837,
},
["Geschütztes Leben"] = {
1293840,
},
["[DNT] Life Shielded Area Trigger"] = {
1293841,
},
["Unerwünschter Mitfahrer"] = {
1293854,
},
["Klappriges Kanu"] = {
1293869,
1294083,
},
["Larvenwerfen"] = {
1293873,
},
["Ermächtigungsteich"] = {
1293879,
},
["[DNT] Empowerment Area Trigger"] = {
1293884,
},
["[DNT] Exited Vehicle"] = {
1293890,
},
["[DNT] Aggro Pulse"] = {
1293892,
},
["12.1 Delves - Fungarians03 - V04 - T3: Target Aura"] = {
1293893,
},
["Schutzlanze des Zauberbrechers"] = {
1293894,
},
["Schwierigkeitsgrad"] = {
1293896,
},
["Spielerwahltstoß"] = {
1293897,
},
["Weltstufe – Heroisch"] = {
1293898,
1295714,
},
["Weltstufe – Mythisch"] = {
1293899,
1295715,
},
["12.1 Delves - Fungarians03 - V04 - Taxi: T3 Patrol A"] = {
1293903,
},
["Giftgeborener Zwilling"] = {
1293910,
1294000,
},
["[DNT] Summon Canoe"] = {
1293912,
1294108,
},
["[DNT] Emerge Aura"] = {
1293913,
},
["[DNT] Ping Players"] = {
1293914,
},
["12.1 Delves - Fungarians03 - V04 - T3 Taxi: Anim Replace"] = {
1293916,
},
["Dezis Brechmittel herstellen"] = {
1293933,
1293936,
},
["Gift reinigen"] = {
1293939,
1308203,
},
["Rätselbelohnung"] = {
1293943,
},
["Balance Points Mini-Game 07 - Kill Credit to Player Only [DNT]"] = {
1293944,
},
["Links Gift hinzufügen"] = {
1293951,
},
["In der Mitte Gift hinzufügen"] = {
1293952,
},
["Rechts Gift hinzufügen"] = {
1293953,
},
["Vernichtende Schockwelle"] = {
1293960,
},
["Leerenkonvokation"] = {
1293961,
1293963,
1293964,
},
["Welkende Kaskade"] = {
1293974,
1293975,
1293976,
1293977,
},
["[DNT] Candle Shutdown Ping"] = {
1293984,
},
["[DNT] Waves of Anguish - Delay"] = {
1293993,
},
["[DNT] Waves of Anguish - Periodic"] = {
1293994,
},
["[DNT] Empowerment Tether - Delay"] = {
1293995,
},
["[DNT] Empowerment Tether - Periodic"] = {
1293996,
},
["[DNT] Creeping Rot - Delay"] = {
1293997,
},
["[DNT] Creeping Rot - Periodic"] = {
1293998,
},
["Tode an der Ritualstätte"] = {
1294015,
},
["Tauren Male Mask - Kid Visual"] = {
1294016,
},
["[DNT] Ping Players - Aura"] = {
1294024,
},
["[DNT] Entry - Player Choice, Abundant Run x1 Cover"] = {
1294027,
},
["[DNT] Remove Powers and Inventory"] = {
1294038,
},
["NPC Juggle Torch (Juggling) - until canceled"] = {
1294044,
},
["Pilzverarbeiterexplosion"] = {
1294049,
},
["Klagende Wellen"] = {
1294050,
1294394,
1294467,
1294469,
},
["[DNT] Empowerment Tether - Summon"] = {
1294052,
},
["[DNT] Sky is Falling - Delay"] = {
1294061,
},
["[DNT] Brazier Aura"] = {
1294069,
1294158,
},
["Ghostly Circle Area Trigger Visual [DNT]"] = {
1294079,
},
["[DNT] Waves of Anguish - Random Locator"] = {
1294085,
},
["12.0.7 Showdowns - Naigtal - Skiff - Rider - Up Top"] = {
1294090,
},
["12.0.7 Showdowns - Naigtal - Skiff - Gun - Fire Top - Bomb"] = {
1294091,
},
["Giftschutz"] = {
1294117,
1294160,
1295264,
},
["[DNT] Sound - Test - RTPC - Player Altitude - Activate Sound Kit"] = {
1294096,
},
["12.0.7 Showdowns - Naigtal - Skiff - Gun - Fire - Bomb"] = {
1294097,
},
["[DNT] Creeping Rot - Random Locator"] = {
1294098,
},
["Guardian: Baraat The Longshot (DNT)"] = {
1294100,
},
["12.0.7 Showdowns - Naigtal - Skiff - Gun - Bomb - Fire Impact"] = {
1294102,
},
["Baraat der Fernschütze"] = {
1294103,
},
["Emetic Administered - Medic La'una Vomits [DNT]"] = {
1294118,
},
["[DNT] Brazier Aura 5 Count"] = {
1294139,
},
["[DNT] Brazier Aura 10 Count"] = {
1294142,
},
["Sobering Elixir 02 - Kill Credit to Player Only [DNT]"] = {
1294166,
},
["Vergessene Alchemie"] = {
1294172,
},
["Gespinst entfernen"] = {
1294176,
},
["[DNT] Brazier Aura Trigger"] = {
1294181,
},
["[DNT] Naigtal Fungal Spores VFX"] = {
1294193,
},
["Funke der Gezeiten"] = {
1305974,
},
["Verderbnis austreiben"] = {
1294216,
},
["[DNT] Ghostly"] = {
1294224,
1310097,
},
["[DNT] Ghostly Slime Puddle"] = {
1294227,
},
["Sszoraks Blut"] = {
1294235,
},
["Sszoraks Zorn"] = {
1294237,
},
["Vashniks Mischung"] = {
1294244,
1294250,
},
["Geisterschwingenstoß"] = {
1294245,
1305697,
},
["[DNT] Nascent Objectives Passed"] = {
1294249,
},
["[DNT] Exit Stairs Attained"] = {
1294257,
},
["Todesbefehl"] = {
1294261,
},
["[DNT] Nascent Event Cleanup"] = {
1294262,
},
["[DNT] Crypt Exit"] = {
1294267,
},
["[DNT] Brazier Aura 50 Count"] = {
1294278,
},
["Dunkles Greifen"] = {
1294279,
},
["Seelenführeramulett"] = {
1294286,
},
["Kosmetische Heilungskanalisierung"] = {
1294294,
},
["Blutige Galle"] = {
1294296,
1294298,
1294306,
1295951,
},
["Relikt platzieren"] = {
1294309,
},
["[DNT] Collect Full_Layout_BloodElf_Prefab_S02 Room"] = {
1294317,
},
["[DNT]Arcane Rift Visual"] = {
1294325,
},
["Oculus des Pulssuchers"] = {
1296971,
},
["Schlangenknochenflöte"] = {
1296890,
},
["Seelenzerreißendes Gift"] = {
1297099,
},
["Geisterschutz"] = {
1306737,
},
["[DNT]Void Infusion"] = {
1294337,
},
["Geschwärzte Galle"] = {
1294346,
1294355,
1294359,
1294553,
1295949,
},
["Wertung ein/aus"] = {
1294424,
},
["Zentrale Plattform zerstören"] = {
1294433,
1294434,
1300532,
1301513,
1307268,
1307521,
1312399,
1312411,
},
["Topf angreifen!"] = {
1294435,
1294436,
},
["[DNT] Sound - Test - RTPC - Test Dungeon Aura - Activate Aura on Player (No Visual)"] = {
1294437,
},
["[DNT] Sound - Test - RTPC - Player Has Test Dungeon Aura - Activate Sound Kit"] = {
1294438,
},
["12.1 Delves - All - Ula'tek Poison Pool - Spawn Spell: Small, Tall"] = {
1294439,
},
["Sporensturm"] = {
1294464,
},
["[DNT] Vehicle Exit Spell"] = {
1294473,
},
["Fledgling Corpseburster 01 - Summon [DNT]"] = {
1294474,
},
["Epidemiebefehl"] = {
1294478,
1294480,
},
["Contained Corruption Tracker"] = {
1294479,
},
["[DNT] Vehicle Spawn Spell"] = {
1294484,
1294485,
},
["[DNT] Showdowns - Val - Start Conversation with Umbrawarden"] = {
1294486,
1299159,
1299160,
},
["[DNT] Lost Teleport"] = {
1294492,
1294505,
1294506,
1294507,
1294512,
1294526,
1294528,
1294554,
1299630,
},
["[DNT] Knockdown Blocker"] = {
1294495,
},
["Medizinische Kräuter"] = {
1294511,
},
["DNT 12.0.5 Event - Prop Hunt - Seeking - Ability - 2 - Dispel Magic - NEW TEST Impact"] = {
1294627,
},
["[DNT] Kill Automaton"] = {
1294522,
},
["[PH] Spirit Vission"] = {
1294532,
},
["Brennender Schub"] = {
1294539,
1294540,
1294542,
1294547,
},
["Geist wiederbeleben"] = {
1294556,
1294558,
1294559,
1294560,
},
["Durchdringendes Zischen"] = {
1294557,
},
["Heilende Schriftrolle erstellen"] = {
1294564,
},
["[DNT] Wick Pickup Highlight"] = {
1294576,
},
["[DNT] Carrying pot pile visual"] = {
1294577,
},
["[DNT] Dragging wick pile"] = {
1294578,
},
["[DNT] wick pile summon"] = {
1294579,
},
["[DNT] wick pile charge"] = {
1294580,
1312425,
},
["[DNT] wick pile rope channel"] = {
1294581,
},
["[DNT] Endeavor - summon wax slime"] = {
1294583,
},
["[DNT] Repel waxball"] = {
1294584,
},
["[DNT] Endeavor - summon wax ball"] = {
1294589,
},
["[DNT] waxphere anim"] = {
1294590,
},
["[DNT] Wax sphere scale stacks"] = {
1294593,
},
["[DNT] Wax sphere moving periodic"] = {
1294594,
},
["[DNT] wax sphere remove stacks"] = {
1294595,
},
["[DNT] Wax ball expire"] = {
1294596,
},
["12.1 Delves - Mixed01 - V04 - Book: Interact, Vertical"] = {
1294597,
},
["[DNT] Ping Wax Sculptor: Arator [cost: 5]"] = {
1294600,
},
["[DNT] Ping Wax Sculptor: Weird Chicken [cost: 1]"] = {
1294603,
},
["[DNT] Ping Wax Sculptor: Cappy [cost: 3]"] = {
1294606,
},
["[DNT] Ping Wax Sculptor Special: Surprise [cost: 3]"] = {
1294608,
},
["Ula'Gedärme"] = {
1294614,
},
["Unaussprechliche Monstrosität"] = {
1294616,
},
["Überwältigende Zerstörung"] = {
1294618,
},
["[DNT] Grant Corruption Reward"] = {
1294619,
1301830,
1301831,
1301832,
},
["12.1 Delves - Mixed01 - V04 - Skitterfly: Spell Visual"] = {
1294632,
},
["Fortschreitende Auslöschung"] = {
1294641,
},
["[DNT]Arcane Rift"] = {
1294647,
},
["[DNT] Capture Point Stacks"] = {
1294657,
1300081,
},
["[DNT] 12.1 Sound - RTPC - Activate Aura on Player (No Visual)"] = {
1294658,
},
["[DNT] Remove Capture Point Stacks"] = {
1294659,
1300080,
},
["[DNT] Capture Point Stacks - Cover"] = {
1294662,
1300071,
},
["12.1 Delves - Mixed01 - V04 - T3 Regurgitate: Summon"] = {
1294664,
},
["12.1 Delves - Mixed01 - V04 - T3 Regurgitate: Targeting"] = {
1294667,
},
["[PH] Horse with Hat"] = {
1294677,
},
["Hal'hadar in der Falle"] = {
1294733,
},
["Kreatur in der Falle"] = {
1294734,
},
["Spielercharakter in der Falle"] = {
1294735,
},
["Der unerbittlicher Wind des Königs"] = {
1294745,
},
["[DNT] Ping Wax Sculptor: Junk Pile [cost: 1]"] = {
1294748,
},
["[DNT] Capture Point Aura"] = {
1294749,
1300053,
},
["Credit Aura (DNT)"] = {
1294753,
},
["[DNT] Capture Point Done"] = {
1294755,
1300084,
},
["Gifterfüllt"] = {
1294756,
},
["Giftige Raserei"] = {
1294762,
1294764,
},
["Generic: Interact"] = {
1294772,
},
["Grollender Schwarm"] = {
1294775,
},
["[DNT]Warlock Visual"] = {
1294781,
},
["12.1 Delves - Mixed01 - V04 - Book: Interact, Horizontal"] = {
1294783,
},
["Kristalline Erhärtung"] = {
1294784,
1294807,
},
["[DNT] Spawn Visual"] = {
1294787,
},
["[DNT] Kill Credit - North"] = {
1294790,
},
["[DNT] Kill Credit - East"] = {
1294791,
},
["[DNT] Kill Credit - South"] = {
1294792,
},
["[DNT] Kill Credit - West"] = {
1294793,
},
["12.0.7 Showdowns - Naigtal - Skiff - Enter Phase DISABLED"] = {
1294814,
},
["Skiff Rider Aura - Gun / Repair"] = {
1294817,
},
["Gift wird gereinigt"] = {
1294829,
1296183,
1296329,
1296336,
},
["Rasseln"] = {
1294849,
1294859,
1294876,
1294920,
},
["Erniedrigender Spott"] = {
1294855,
1295117,
},
["Galaktische Schockwelle"] = {
1294858,
},
["Egg Kill Credit [DNT]"] = {
1294863,
},
["Cosmetic - Small Squish [DNT]"] = {
1294865,
},
["Kriegsschildkröte"] = {
1294871,
1295008,
1295011,
1299027,
1299036,
1299051,
1299058,
1299060,
1299105,
1299106,
},
["Heilende Schriftrolle erstellen, auf ein Neues"] = {
1294885,
},
["Zwielichterweckung"] = {
1294886,
},
["Skiff Rider Aura - Bomb"] = {
1294891,
},
["Rumas Befallauslöscher"] = {
1295253,
},
["Panzerfeuerwerfer"] = {
1294908,
},
["Unvergleichliches Geschick"] = {
1294905,
},
["Herzhafte gesammelte Nahrung"] = {
1294926,
1297381,
},
["Schlängelnde Flamme"] = {
1295395,
},
["Unvergleichliche Riposte"] = {
1294935,
},
["[DNT] First Recording"] = {
1294947,
},
["[DNT] Second Recording"] = {
1294948,
},
["[DNT] Third Recording"] = {
1294949,
},
["Panzerfaust"] = {
1294953,
1294955,
1300349,
},
["Azta'rec Spawn [DNT]"] = {
1294959,
},
["12.1 Delves - TwilightsBlade01 - V04 - T3 Taxi: Anim Replace"] = {
1294960,
},
["Räumpanzer"] = {
1294962,
1294974,
},
["Kill Credit x30 (DNT)"] = {
1294970,
},
["Badezeit"] = {
1294985,
},
["Geborgene Waffen"] = {
1294991,
},
["[DNT]RP Fel Channel"] = {
1294998,
},
["[DNT]  The Coiled Isle to Sanctum"] = {
1294999,
},
["[DNT] Sanctum to The Coiled Isle"] = {
1295001,
},
["Eine Frage stellen"] = {
1295002,
1295242,
1295250,
1295326,
1322965,
},
["[DNT]RP Fel Channel Fel Guard"] = {
1295007,
},
["Stygische Eruption"] = {
1295025,
1295261,
1295563,
},
["Azta'rec"] = {
1295038,
1295148,
},
["Cancel Conversations & Update Phase Shift [DNT]"] = {
1295044,
1308570,
1299300,
},
["Verankertes Ritual"] = {
1295056,
},
["Aufgebrachter Kristall"] = {
1295061,
},
["[DNT] Summon Battery"] = {
1295075,
},
["Explodierende Infektion"] = {
1295082,
1295166,
1299949,
},
["Entziehende Infektion"] = {
1295083,
1295214,
1295231,
1295244,
1295380,
1295382,
1295584,
1299941,
},
["[DNT] Void Channeling / Precast"] = {
1295088,
},
["[DNT] Bunny Aura"] = {
1295089,
},
["[DNT] Void Ground Indicator"] = {
1295098,
},
["[DNT] Halduron Shoots Bow - Missile"] = {
1295108,
},
["Südliche Vorkammer"] = {
1295118,
},
["Anzahl"] = {
1295127,
},
["Ruhmreiches Schimmern"] = {
1295147,
},
["Vergessene Erforschung"] = {
1295151,
},
["[DNT] Break Targeting + Uninteractible"] = {
1295154,
},
["Klauenspalten"] = {
1295158,
},
["[DNT] Library Hallway"] = {
1295160,
},
["Prey Ghostly Cosmetic"] = {
1295172,
},
["[DNT] Boss Clickie"] = {
1295189,
1320757,
1320763,
1322056,
1325863,
},
["<DNT> Rock"] = {
1295199,
},
["Stoffrüstung"] = {
1295205,
},
["Ping Injured Soldiers [DNT]"] = {
1295206,
},
["[DNT] Moth Hunt Tracking Quest Display Counter"] = {
1295212,
},
["Create Alluring Nostrum (DNT)"] = {
1295215,
1295217,
},
["Create Liquid Luster (DNT)"] = {
1295216,
1295218,
},
["Lederrüstung"] = {
1295220,
},
["Kettenrüstung"] = {
1295221,
},
["Plattenrüstung"] = {
1295222,
},
["[DNT] Teleport to Siege"] = {
1295241,
},
["Frostinjizierter Dampf"] = {
1295248,
},
["[DNT] Teleport to Baine Scenario"] = {
1295249,
},
["Stirred Warrior (DNT)"] = {
1295251,
},
["At Advert (DNT)"] = {
1295254,
},
["Dampf des Leerenhungernden"] = {
1295256,
1295575,
},
["Pilzsporendampf"] = {
1295262,
},
["Gefäß des Erwachens"] = {
1295263,
1297631,
1297632,
1313131,
},
["Giftneutralisierung"] = {
1295265,
},
["Bindungsauflösender Dampf"] = {
1295266,
1295536,
},
["Escape Rope [DNT]"] = {
1295291,
1310526,
},
["Fluchtseil"] = {
1295292,
1295294,
1310528,
1310529,
},
["Manabarrierenprojektor"] = {
1295295,
},
["Schockwellenverstärker"] = {
1295296,
},
["Geisterschwingenfeder"] = {
1295297,
},
["Kopfball"] = {
1295299,
1295300,
1295302,
1305887,
1305888,
},
["[DNT] Pause Energy"] = {
1295306,
},
["[DNT] slime prisoner EAB"] = {
1295309,
},
["Leistet Widerstand!"] = {
1295310,
},
["Ball im Aus"] = {
1295317,
1295320,
},
["[DNT]Pull-In Orb Immunity Aura"] = {
1295319,
},
["[DNT] Spore Vehicle - Summon"] = {
1295334,
},
["[DNT] Spore Vehicle Creature Aura"] = {
1295339,
1295378,
1295379,
},
["[DNT] Shrink Aura"] = {
1295340,
},
["[DNT] Spore Knockback"] = {
1295352,
1295355,
},
["Sporenpressen"] = {
1295372,
},
["[DNT] Spore Eject"] = {
1295391,
},
["[DNT] Exit Spore"] = {
1295394,
},
["Territoriale Raserei"] = {
1295399,
},
["Ultimativer Zwicker!"] = {
1295402,
},
["Abnormaler Instinkt"] = {
1295403,
},
["Gefleckter Killifisch"] = {
1295404,
1295412,
},
["Toxischer Tlhapi"] = {
1295405,
1295413,
},
["Ula'tek-Schlangenkopf"] = {
1295406,
1295414,
},
["Schwefliger Schlammfisch"] = {
1295407,
1295415,
},
["Gewundener Sternfresser"] = {
1295408,
1295416,
},
["Schmutziger Flitzer"] = {
1295409,
1295417,
},
["Verseuchter Kugelfisch"] = {
1295410,
1295418,
},
["Seuchenschwärmer"] = {
1295411,
1295419,
},
["Die Gewundene Insel"] = {
1295420,
},
["Giftfischen"] = {
1295421,
1306775,
},
["Tempelfischen"] = {
1295422,
1306779,
},
["Goldseestern"] = {
1295424,
},
["[DNT] Summon Wick"] = {
1295438,
},
["Fisch ausgeben"] = {
1295442,
},
["Klaxidgift"] = {
1295446,
},
["Bösartige Präsenz"] = {
1295449,
},
["Sonnenwendtransport"] = {
1295458,
1296289,
},
["Galaktischer Umbruch"] = {
1295468,
},
["[DNT] Where Do I Go"] = {
1295461,
},
["Zum Brachland teleportieren"] = {
1295466,
1297706,
},
["Leerenbeschleuniger"] = {
1295476,
},
["[DNT] Fungus Spawn Aura - Anim"] = {
1295478,
},
["[DNT] Fungus Bloom Aura"] = {
1295479,
},
["[DNT] Wick Shutdown Ping"] = {
1295480,
},
["[DNT] Fungus Spawn Aura - Fungus"] = {
1295485,
},
["[DNT]Dark Prayer Fixate Cancel"] = {
1295486,
},
["Leerenkäfig"] = {
1295496,
1303942,
},
["[DNT] Void Corruption Aura"] = {
1295547,
},
["Verdorrte Wurzel ausgraben"] = {
1295573,
},
["Konzentration von Ula'tek"] = {
1295582,
},
["Gequältes Echo"] = {
1295585,
1301407,
1301500,
},
["[DNT] No Take Candle! [OLD VERSION]"] = {
1295587,
},
["Düsenantrieb"] = {
1295593,
1295594,
},
["Leerenschnitzer"] = {
1295599,
},
["Nebelbombardement"] = {
1295602,
1295642,
1295646,
1295648,
1295652,
},
["Schnallengürtel"] = {
1295604,
1295605,
},
["Schlängelstoß"] = {
1295619,
},
["Labyrintherkundung aktiv"] = {
1295616,
},
["Dämmerfall"] = {
1295618,
},
["Abgeschlossene Labyrinthkammern"] = {
1295620,
},
["Wärme 2"] = {
1295625,
},
["Stärkender Sturm"] = {
1295649,
},
["Anti-Fungus-Maske"] = {
1295660,
1295686,
},
["Lindernde Verzauberung"] = {
1295662,
},
["Greifender Pfeil"] = {
1295677,
},
["[DNT] Pot Retaliate"] = {
1295680,
},
["Azta'recs Portal"] = {
1295693,
},
["Informationen beschaffen"] = {
1295709,
1301248,
},
["Konsole hacken"] = {
1295712,
},
["5 Minuten Entzug"] = {
1295726,
},
["Kein Feigling"] = {
1295729,
},
["[DNT] Screen Effect - Legion"] = {
1295746,
},
["[DNT] Screen Effect - Scourge"] = {
1295747,
},
["Entropischer Schlag"] = {
1295748,
},
["Weite durchqueren"] = {
1295750,
1295751,
},
["[DNT] Screen Effect - Void"] = {
1295755,
},
["[DNT] Screen Effect - War"] = {
1295757,
},
["[DNT] Screen Effect - Old Gods"] = {
1295759,
},
["[DNT] Screen Effect - Stormy"] = {
1295765,
},
["12.1 Delves - TwilightsBlade02 - V04 - Relics: Spawn"] = {
1295769,
},
["[DNT] Screen Effect - Titans"] = {
1295774,
},
["12.1 Delves - TwilightsBlade02 - V04 - Relic B: Spawn"] = {
1295786,
},
["Seuchenwoge"] = {
1306875,
1312427,
},
["Ouroborisches Geschenk"] = {
1295803,
},
["Speiende Flammen"] = {
1295806,
},
["Technologie transloziert"] = {
1295810,
},
["[DNT] Earthen Hammer Work"] = {
1295813,
},
["Fraktion der Stürme"] = {
1295827,
},
["Elastische Sprungfederranke"] = {
1295830,
},
["[DNT] Vine Knockback"] = {
1295847,
1295849,
},
["[DNT] Vine Knockdown"] = {
1295850,
},
["Sprungfederranke loslassen"] = {
1295853,
},
["Zerfetzende Splitter"] = {
1295854,
},
["Sporenschlummer"] = {
1295855,
},
["Sprungfederranke festhalten"] = {
1295871,
},
["Frostfeuersalve"] = {
1295886,
1295891,
1295895,
1295935,
1295945,
1295948,
},
["Ping Hungry Soldiers [DNT]"] = {
1295890,
},
["[DNT]Despawn time"] = {
1295894,
},
["Zauberschreiben des Magisters"] = {
1295896,
1303933,
1309638,
},
["Vielseitiges Ritual"] = {
1295898,
},
["Kritisches Ritual"] = {
1295899,
},
["Schnelles Ritual"] = {
1295900,
},
["Meisterhaftes Ritual"] = {
1295901,
},
["Projizierte Sternenkarte"] = {
1295915,
1300236,
1303893,
},
["Tokkas mehrfacher Zauberschutz"] = {
1305857,
},
["Prismatischer Blitz"] = {
1295944,
1295946,
},
["Lindormis Leuchten"] = {
1295927,
1295986,
},
["[DNT] Lindormi's Glow - Disable"] = {
1295932,
1295959,
},
["12.1 Delves - DevouringHost01 - V04 - T1: Missile"] = {
1295943,
},
["Elementarexplosion"] = {
1309818,
},
["12.1 Delves - DevouringHost01 - V04 - Slime: Spawn"] = {
1295956,
},
["[DNT] Lindormi's Glow - Enable"] = {
1295957,
},
["Schneller spektraler Adler"] = {
1295958,
},
["[DNT] Pick Up Goober"] = {
1295982,
},
["Arkane Auflösung"] = {
1295988,
},
["Sterbt für mich"] = {
1298270,
},
["Zum Leerensturm teleportieren"] = {
1295992,
1295993,
1297765,
1297766,
},
["Toxischer Befehl"] = {
1295996,
},
["12.0 - Housing - Jukebox - Play Song from Criteria"] = {
1295999,
1296038,
},
["Bestie befehligen"] = {
1296000,
},
["Sporengeschoss"] = {
1296007,
},
["Capy-Barriere"] = {
1296032,
},
["Legenden von Azeroth\" abspielen"] = {
1296033,
1296060,
},
["Fluch der Aqir"] = {
1296548,
1296549,
1296669,
1296903,
1296910,
1297366,
1312692,
},
["Jukebox ausschalten"] = {
1296044,
1296074,
},
["Temporäre Barriere"] = {
1296064,
},
["Fernzünder scharf machen"] = {
1296075,
},
["Die Brennende Legion\" abspielen"] = {
1296080,
1296081,
},
["Telemetrische Translokation"] = {
1296082,
},
["Salvenprotokoll"] = {
1296085,
1296086,
},
["Zorn des Lichkönigs\" abspielen"] = {
1296090,
1296091,
},
["Das Weltenbeben\" abspielen"] = {
1296096,
1296097,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: NE Stair, Periodic"] = {
1296098,
},
["Das Herz Pandarias\" abspielen"] = {
1296100,
1296101,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: NE Stair, Summon"] = {
1296102,
},
["Welten unter Belagerung\" abspielen"] = {
1296103,
1296104,
1296112,
},
["[DNT] Jump Back 4 yd From StringID"] = {
1296106,
},
["[DNT] Jump Back 4 yd To StringID"] = {
1296108,
},
["Engel\" abspielen"] = {
1296122,
1296123,
},
["Geist\" abspielen"] = {
1296125,
1296126,
},
["Fernzünder platzieren"] = {
1296127,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: Intro Room Stair, Summon"] = {
1296131,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: Intro Room Stair, Periodic"] = {
1296132,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: SE Stair, Summon"] = {
1296136,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: SE Stair, Periodic"] = {
1296137,
},
["Ping Underequipped Soldiers [DNT]"] = {
1296139,
},
["Anlegen des Amanispeers erzwingen"] = {
1296142,
},
["Battle-Ready Amani Name Override [DNT]"] = {
1296144,
},
["Gewitterwolke"] = {
1296169,
},
["Zünder auslösen"] = {
1296194,
1297375,
},
["Umkehr"] = {
1296195,
},
["Stolz des Soldaten"] = {
1296209,
},
["Aas verssschlingen"] = {
1296216,
1298220,
1309522,
},
["[DNT]Physical Cone RP Impact"] = {
1296218,
},
["[DNT]Nature Cone RP Impact"] = {
1296224,
},
["Unerbittliche Eskalation"] = {
1296227,
1296228,
},
["[DNT] Throw Umbral Attuning Shard"] = {
1296232,
},
["Datentransfer"] = {
1296233,
},
["[DNT] Kill Credit Unused"] = {
1296234,
},
["Explosive Überraschung"] = {
1296235,
1296245,
1296249,
1297625,
},
["Tastaturbelegung"] = {
1296236,
},
["Ausweichen und Timing"] = {
1296237,
},
["Verbrauchbare Gegenstände identifizieren"] = {
1296239,
},
["Gesundheit, Barriere und Heilung"] = {
1296240,
},
["Energie und Fokus"] = {
1296241,
},
["Gegnerische Verstärkung"] = {
1296242,
},
["Verteidigung und Schaden vermeiden"] = {
1296246,
},
["Schmetterschaufel"] = {
1296251,
1296252,
},
["Eier beschwören"] = {
1296281,
},
["[DNT] Tortollan Collectible Visual"] = {
1296287,
},
["In die Östlichen Königreiche teleportieren"] = {
1296288,
1297353,
},
["(DNT) Showdowns"] = {
1296293,
},
["Feuerwandprotokoll der Hal'hadar"] = {
1296294,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman, Long Ramp: Summon, Right"] = {
1296302,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: Long Ramp, Periodic"] = {
1296303,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman, Long Ramp: Summon, Left"] = {
1296304,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman, Long Ramp, Left: Periodic"] = {
1296305,
},
["Sichelklinge"] = {
1296318,
1296366,
1296388,
},
["Häutungsgift"] = {
1296335,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: North Bridge, Summon, Right"] = {
1296357,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: North Bridge, Periodic"] = {
1296358,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: North Bridge, Summon, Left"] = {
1296360,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: Giant Carpet, Top, Summon"] = {
1296367,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: Giant Carpet, Top, Periodic"] = {
1296368,
},
["Auf die Evakuierung vorbereiten"] = {
1296369,
1296384,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: Giant Carpet, Middle, Summon"] = {
1296370,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: Giant Carpet, Middle, Periodic"] = {
1296371,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: Giant Carpet, Bottom, Summon"] = {
1296382,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: Giant Carpet, Bottom, Periodic"] = {
1296383,
},
["Ausbrechende Hülle"] = {
1296391,
},
["Hervorschießender Speer"] = {
1296395,
1296411,
1296414,
1296417,
},
["UNUSED 12.0.7 Showdowns - Naigtal - Event - Floating Shrooms - unlock - level 1"] = {
1296399,
},
["[DNT]Cancel Cast Down Targeting Aura"] = {
1296406,
},
["Schutz der Leere"] = {
1296408,
},
["Häutungsschleim"] = {
1296415,
1299149,
},
["UNUSED 12.0.7 Showdowns - Naigtal - Event - Floating Shrooms - unlock - Grapple - level 1 (and 2)"] = {
1296421,
},
["Kith'ix' Zerstörung"] = {
1296435,
1296437,
},
["[DNT] Observation"] = {
1296442,
},
["Quasischweinefleisch"] = {
1296449,
},
["Pflanzenprotein"] = {
1296450,
},
["Rätselhafter Pilz"] = {
1296454,
1296457,
1296517,
},
["Ruhelose Fixierung"] = {
1296458,
1296459,
},
["Astalors Pein"] = {
1296460,
1296463,
1308082,
},
["[DNT] Kill Credit: Hatch Single Egg"] = {
1296464,
},
["[DNT] Ritual Pole Destroyed"] = {
1296465,
},
["Klumpen neutralisierten Gifts"] = {
1296472,
},
["Astalors Mal"] = {
1296474,
},
["Mysteriöse Geschwindigkeit"] = {
1296480,
},
["Mysteriöse Präzision"] = {
1296485,
},
["Mysteriöse Starre"] = {
1296487,
},
["Auferstandene Hülle"] = {
1296490,
},
["Seelenraubermächtigung"] = {
1296492,
1296552,
1296587,
},
["Lichtschleiertuch"] = {
1296516,
},
["Behausungsdistrikt"] = {
1296528,
1319119,
1319120,
},
["Nexusportal"] = {
1296530,
},
["Stürmische Gewässer"] = {
1296538,
},
["Egg Clones Despawn"] = {
1296547,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Periodic > Random Missile"] = {
1296595,
},
["[DNT] Scenario Setup"] = {
1296600,
1297089,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Missile, Random"] = {
1296623,
},
["Ungebrochener Rhythmus"] = {
1297033,
},
["Hunter Survival 12.1 Class Set 4pc"] = {
1296636,
},
["Death Knight Unholy 12.1 Class Set 2pc"] = {
1297063,
1297087,
},
["[DNT] Add Gold"] = {
1296668,
1296685,
1296703,
1296707,
1296711,
1296712,
1296725,
},
["[DNT] Stage 01 Summoner"] = {
1296678,
},
["12.1 Delves - Fungarians03 - V04 - Burrow: Periodic + Spell Visual"] = {
1296681,
},
["12.1 Delves - Fungarians03 - V04 - Burrow: Missile"] = {
1296684,
},
["12.1 Delves - Fungarians03 - V04 - Burrow: Summon"] = {
1296686,
},
["[DNT] Stage 01 Summoner - 2a. Summon Melee"] = {
1296690,
},
["[DNT] Stage 01 Summoner - 2b. Summon Ranged"] = {
1296691,
},
["[DNT] Crowd"] = {
1296698,
},
["[DNT] Coin Visual"] = {
1296709,
},
["Glaube an Ula'tek"] = {
1296714,
},
["Blutige Fallen"] = {
1296727,
},
["Zählt runter!"] = {
1296744,
},
["[DNT] Stage 01 Summoner - 3. Override Name & Item Drop"] = {
1296746,
},
["[DNT] Max Player Level"] = {
1296757,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Target Found, Missile"] = {
1296862,
},
["12.1 Delves - Fungarians03 - V04 - Atlar: Targeting, Player"] = {
1296863,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Area Trigger, Periodic > Targeting > Missile"] = {
1296864,
},
["[DNT] Collectible Get Missile"] = {
1296865,
},
["Machtwoge"] = {
1296871,
},
["Unstetes Protogift"] = {
1297011,
},
["Rausch der Fänge"] = {
1296884,
},
["Astrale Schemen"] = {
1296891,
},
["[DNT] Tortollan Trinket Found Text"] = {
1296894,
},
["[DNT] Cosmetic Gear"] = {
1296904,
1296907,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Player Enters Trigger"] = {
1296922,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Player Leaves Trigger"] = {
1296923,
},
["Kumulative Macht"] = {
1296930,
},
["Wettersteuerung von Sturmsang"] = {
1296939,
},
["Bewölkt"] = {
1296941,
},
["Mor'zahis Befehl"] = {
1296975,
1297022,
1297024,
},
["Protogift"] = {
1296977,
1296978,
1299021,
1299030,
},
["[DNT]Cloud cosmetic"] = {
1296983,
},
["[DNT]Cloud lightning"] = {
1296984,
1296993,
1297007,
},
["[DNT] In-Phase Ch1 Q03"] = {
1296999,
},
["Unterversorgt!"] = {
1297020,
},
["Eruption von gereinigtem Gift"] = {
1297021,
1297215,
},
["Translokator anwenden"] = {
1297023,
},
["Zauberimmunität"] = {
1297027,
},
["Hunger!"] = {
1297032,
},
["Light - Transform Invisible, Uninteractable on Periodic Trigger (DNT)"] = {
1297039,
},
["[DNT] End Cutscene - Update Zone Auras and Phase Shift"] = {
1297040,
},
["Lichtschleierhandsignal"] = {
1297041,
},
["Brennende Schattenfackel"] = {
1297043,
},
["Brennende Schemenfackel"] = {
1297044,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Spell Visual, Hovering Orb"] = {
1297057,
},
["Blinzelnova bannen"] = {
1297059,
},
["[DNT]Arena Trigger Visual"] = {
1297072,
},
["Amaniseelen"] = {
1297114,
1297119,
},
["[DNT] Toxic Snare Heartbeat"] = {
1297146,
},
["[DNT] Pack Ambush Heartbeat"] = {
1297148,
},
["[DNT] Corpse Snake Summon"] = {
1297150,
},
["[DNT] Collectible Get RW 001"] = {
1297151,
},
["[DNT] Collectible Get RW 002"] = {
1297152,
},
["[DNT] Collectible Get RW 003"] = {
1297153,
},
["[DNT] Collectible Get RW 004"] = {
1297154,
},
["[DNT] Collectible Get RW 005"] = {
1297155,
},
["[DNT] Collectible Get RW 006"] = {
1297156,
},
["[DNT] Collectible Get RW 007"] = {
1297157,
},
["[DNT] Collectible Get RW 008"] = {
1297158,
},
["[DNT] Collectible Get RW 009"] = {
1297159,
},
["[DNT] Collectible Get RW 010"] = {
1297160,
},
["[DNT] Collectible Get RW 011"] = {
1297161,
},
["[DNT] Collectible Get RW 012"] = {
1297162,
},
["[DNT] Collectible Get RW 013"] = {
1297163,
},
["[DNT] Collectible Get RW 014"] = {
1297164,
},
["[DNT] Collectible Get RW 015"] = {
1297165,
},
["[DNT] Collectible Get RW 016"] = {
1297166,
},
["[DNT] Collectible Get RW 017"] = {
1297167,
},
["[DNT] Collectible Get RW 018"] = {
1297168,
},
["[DNT] Collectible Get RW 019"] = {
1297169,
},
["[DNT] Collectible Get RW 020"] = {
1297170,
},
["[DNT] Collectible Get RW 021"] = {
1297171,
},
["[DNT] Collectible Get RW 022"] = {
1297172,
},
["[DNT] Collectible Get RW 023"] = {
1297173,
},
["[DNT] Collectible Get RW 024"] = {
1297174,
},
["[DNT] Collectible Get RW 025"] = {
1297175,
},
["[DNT] Collectible Get RW 026"] = {
1297176,
},
["[DNT] Collectible Get RW 027"] = {
1297177,
},
["[DNT] Collectible Get RW 028"] = {
1297178,
},
["[DNT] Collectible Get RW 029"] = {
1297179,
},
["[DNT] Collectible Get RW 030"] = {
1297180,
},
["[DNT] Collectible Get RW 031"] = {
1297181,
},
["[DNT] Collectible Get RW 032"] = {
1297182,
},
["[DNT] Collectible Get RW 033"] = {
1297183,
},
["[DNT] Collectible Get RW 034"] = {
1297184,
},
["[DNT] Collectible Get RW 035"] = {
1297185,
},
["[DNT] Collectible Get RW 036"] = {
1297186,
},
["[DNT] Collectible Get RW 037"] = {
1297187,
},
["[DNT] Collectible Get RW 038"] = {
1297188,
},
["[DNT] Collectible Get RW 039"] = {
1297190,
},
["[DNT] Collectible Get RW 040"] = {
1297191,
},
["[DNT] Collectible Get RW 041"] = {
1297192,
},
["[DNT] Collectible Get RW 042"] = {
1297193,
},
["[DNT] Collectible Get RW 043"] = {
1297194,
},
["[DNT] Collectible Get RW 044"] = {
1297195,
},
["[DNT] Collectible Get RW 045"] = {
1297196,
},
["[DNT] Collectible Get RW 046"] = {
1297197,
},
["[DNT] Collectible Get RW 047"] = {
1297198,
},
["[DNT] Collectible Get RW 048"] = {
1297199,
},
["[DNT] Collectible Get RW 049"] = {
1297200,
},
["[DNT] Collectible Get RW 050"] = {
1297201,
},
["[DNT] Collectible Get RW 051"] = {
1297202,
},
["[DNT] Collectible Get RW 052"] = {
1297203,
},
["[DNT] Collectible Get RW 053"] = {
1297204,
},
["[DNT] Collectible Get RW 054"] = {
1297205,
},
["[DNT] Collectible Get RW 055"] = {
1297206,
},
["[DNT] Collectible Get RW 056"] = {
1297207,
},
["[DNT] Collectible Get RW 057"] = {
1297208,
},
["[DNT] Collectible Get RW 058"] = {
1297209,
},
["[DNT] Collectible Get RW 059"] = {
1297210,
},
["[DNT] Collectible Get RW 060"] = {
1297211,
},
["Kriegstrommel"] = {
1297225,
},
["Cate Test Aura"] = {
1297229,
},
["[DNT] Collectible Get FP 001"] = {
1297230,
},
["[DNT] Collectible Get FP 002"] = {
1297231,
},
["[DNT] Collectible Get FP 003"] = {
1297232,
},
["[DNT] Collectible Get FP 004"] = {
1297233,
},
["[DNT] Collectible Get FP 005"] = {
1297234,
},
["[DNT] Collectible Get FP 006"] = {
1297235,
},
["[DNT] Collectible Get FP 007"] = {
1297236,
},
["[DNT] Collectible Get FP 008"] = {
1297237,
},
["[DNT] Collectible Get FP 009"] = {
1297238,
},
["[DNT] Collectible Get FP 010"] = {
1297239,
},
["[DNT] Collectible Get FP 011"] = {
1297240,
},
["[DNT] Collectible Get FP 012"] = {
1297241,
},
["[DNT] Collectible Get FP 013"] = {
1297242,
},
["[DNT] Collectible Get FP 014"] = {
1297243,
},
["[DNT] Collectible Get FP 015"] = {
1297244,
},
["[DNT] Collectible Get FP 016"] = {
1297245,
},
["[DNT] Collectible Get FP 017"] = {
1297246,
},
["[DNT] Collectible Get FP 018"] = {
1297247,
},
["[DNT] Collectible Get FP 019"] = {
1297248,
},
["[DNT] Collectible Get FP 020"] = {
1297249,
},
["[DNT] Collectible Get FP 021"] = {
1297250,
},
["[DNT] Collectible Get FP 022"] = {
1297251,
},
["[DNT] Collectible Get FP 023"] = {
1297252,
},
["[DNT] Collectible Get FP 024"] = {
1297253,
},
["[DNT] Collectible Get FP 025"] = {
1297254,
},
["[DNT] Collectible Get FP 026"] = {
1297255,
},
["[DNT] Collectible Get FP 027"] = {
1297256,
},
["[DNT] Collectible Get FP 028"] = {
1297257,
},
["[DNT] Collectible Get FP 029"] = {
1297258,
},
["[DNT] Collectible Get FP 030"] = {
1297259,
},
["[DNT] Collectible Get FP 031"] = {
1297260,
},
["[DNT] Collectible Get FP 032"] = {
1297261,
},
["[DNT] Collectible Get FP 033"] = {
1297262,
},
["[DNT] Collectible Get FP 034"] = {
1297263,
},
["[DNT] Collectible Get FP 035"] = {
1297264,
},
["[DNT] Collectible Get FP 036"] = {
1297265,
},
["[DNT] Collectible Get FP 037"] = {
1297266,
},
["[DNT] Collectible Get FP 038"] = {
1297267,
},
["[DNT] Collectible Get FP 039"] = {
1297269,
},
["[DNT] Collectible Get FP 040"] = {
1297270,
},
["[DNT] Collectible Get FP 041"] = {
1297271,
},
["[DNT] Collectible Get FP 042"] = {
1297272,
},
["[DNT] Collectible Get FP 043"] = {
1297273,
},
["[DNT] Collectible Get FP 044"] = {
1297274,
},
["[DNT] Collectible Get FP 045"] = {
1297275,
},
["[DNT] Collectible Get FP 046"] = {
1297276,
},
["[DNT] Collectible Get FP 047"] = {
1297277,
},
["[DNT] Collectible Get FP 048"] = {
1297278,
},
["[DNT] Collectible Get FP 049"] = {
1297279,
},
["[DNT] Collectible Get FP 050"] = {
1297280,
},
["[DNT] Collectible Get FP 051"] = {
1297281,
},
["[DNT] Collectible Get FP 052"] = {
1297282,
},
["[DNT] Collectible Get FP 053"] = {
1297283,
},
["[DNT] Collectible Get FP 054"] = {
1297284,
},
["[DNT] Collectible Get FP 055"] = {
1297285,
},
["[DNT] Collectible Get FP 056"] = {
1297286,
},
["[DNT] Collectible Get FP 057"] = {
1297287,
},
["[DNT] Collectible Get FP 058"] = {
1297288,
},
["[DNT] Collectible Get FP 059"] = {
1297289,
},
["[DNT] Collectible Get FP 060"] = {
1297290,
},
["[DNT] Corpse Snake Heartbeat"] = {
1297304,
},
["Ewiger Bund"] = {
1297317,
1297320,
1297326,
1303519,
1303523,
},
["Beutejagd: Qualen"] = {
1297318,
1311952,
},
["Mystischer Ausbruch"] = {
1297344,
},
["[DNT] Kill Credit - Outpost"] = {
1297348,
},
["[DNT] Kill Credit - Fungal Processing"] = {
1297349,
},
["[DNT] Kill Credit - Fungal Forest"] = {
1297350,
},
["[DNT] Kill Credit - Transit Hub"] = {
1297351,
},
["Aushöhlen"] = {
1297360,
},
["[DNT] 12.0.7 Showdowns - Ch1 Q03 - Final - Kill Credit"] = {
1297383,
},
["Vielseitiges Auge"] = {
1297386,
},
["Kritisches Auge"] = {
1297387,
},
["Flüchtiges Auge"] = {
1297388,
},
["Meisterhaftes Auge"] = {
1297389,
},
["Zur Schlachtbank"] = {
1297414,
1298343,
1298344,
1299540,
1299592,
1301227,
},
["Flugroute folgen - Gründerspitze"] = {
1297419,
},
["Flugroute folgen - Klingenschluchtküste"] = {
1297420,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Summon OnSpawn"] = {
1297423,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Summon Worshippers"] = {
1297425,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Periodic > Summon"] = {
1297426,
},
["Sleepy Time (DNT)"] = {
1297438,
},
["Arkane Reflektion"] = {
1297440,
},
["In Founders Point (DNT)"] = {
1297444,
1297452,
},
["Wieder zur Ruhe betten"] = {
1297446,
},
["Cosmetic - Reading Book (DNT)"] = {
1297447,
},
["Take Flight Path (DNT)"] = {
1297450,
},
["In Razorwind (DNT)"] = {
1297453,
},
["[DNT] Tortollan Collectible Visual - RW 001"] = {
1297456,
},
["[DNT] Tortollan Collectible Visual - RW 002"] = {
1297457,
},
["[DNT] Tortollan Collectible Visual - RW 003"] = {
1297458,
},
["[DNT] Tortollan Collectible Visual - RW 004"] = {
1297459,
},
["[DNT] Tortollan Collectible Visual - RW 005"] = {
1297460,
},
["[DNT] Tortollan Collectible Visual - RW 006"] = {
1297461,
},
["[DNT] Tortollan Collectible Visual - RW 007"] = {
1297462,
},
["[DNT] Tortollan Collectible Visual - RW 008"] = {
1297463,
},
["[DNT] Tortollan Collectible Visual - RW 009"] = {
1297464,
},
["[DNT] Tortollan Collectible Visual - RW 010"] = {
1297465,
},
["[DNT] Tortollan Collectible Visual - RW 011"] = {
1297466,
},
["[DNT] Tortollan Collectible Visual - RW 012"] = {
1297467,
},
["[DNT] Tortollan Collectible Visual - RW 013"] = {
1297468,
},
["[DNT] Tortollan Collectible Visual - RW 014"] = {
1297469,
},
["[DNT] Tortollan Collectible Visual - RW 015"] = {
1297470,
},
["[DNT] Tortollan Collectible Visual - RW 016"] = {
1297471,
},
["[DNT] Tortollan Collectible Visual - RW 017"] = {
1297472,
},
["[DNT] Tortollan Collectible Visual - RW 018"] = {
1297473,
},
["[DNT] Tortollan Collectible Visual - RW 019"] = {
1297474,
},
["[DNT] Tortollan Collectible Visual - RW 020"] = {
1297475,
},
["[DNT] Tortollan Collectible Visual - RW 021"] = {
1297476,
},
["[DNT] Tortollan Collectible Visual - RW 022"] = {
1297477,
},
["[DNT] Tortollan Collectible Visual - RW 023"] = {
1297478,
},
["[DNT] Tortollan Collectible Visual - RW 024"] = {
1297479,
},
["[DNT] Tortollan Collectible Visual - RW 025"] = {
1297480,
},
["[DNT] Tortollan Collectible Visual - RW 026"] = {
1297481,
},
["[DNT] Tortollan Collectible Visual - RW 027"] = {
1297482,
},
["[DNT] Tortollan Collectible Visual - RW 028"] = {
1297483,
},
["[DNT] Tortollan Collectible Visual - RW 029"] = {
1297484,
},
["[DNT] Tortollan Collectible Visual - RW 030"] = {
1297485,
},
["[DNT] Tortollan Collectible Visual - RW 031"] = {
1297486,
},
["[DNT] Tortollan Collectible Visual - RW 032"] = {
1297487,
},
["[DNT] Tortollan Collectible Visual - RW 033"] = {
1297488,
},
["[DNT] Tortollan Collectible Visual - RW 034"] = {
1297489,
},
["[DNT] Tortollan Collectible Visual - RW 035"] = {
1297490,
},
["[DNT] Tortollan Collectible Visual - RW 036"] = {
1297491,
},
["[DNT] Tortollan Collectible Visual - RW 037"] = {
1297492,
},
["[DNT] Tortollan Collectible Visual - RW 038"] = {
1297493,
},
["[DNT] Tortollan Collectible Visual - RW 039"] = {
1297494,
},
["[DNT] Tortollan Collectible Visual - RW 040"] = {
1297495,
},
["[DNT] Tortollan Collectible Visual - RW 041"] = {
1297496,
},
["[DNT] Tortollan Collectible Visual - RW 042"] = {
1297497,
},
["[DNT] Tortollan Collectible Visual - RW 043"] = {
1297498,
},
["[DNT] Tortollan Collectible Visual - RW 044"] = {
1297499,
},
["[DNT] Tortollan Collectible Visual - RW 045"] = {
1297500,
},
["[DNT] Tortollan Collectible Visual - RW 046"] = {
1297501,
},
["[DNT] Tortollan Collectible Visual - RW 047"] = {
1297502,
},
["[DNT] Tortollan Collectible Visual - RW 048"] = {
1297503,
},
["[DNT] Tortollan Collectible Visual - RW 049"] = {
1297504,
},
["[DNT] Tortollan Collectible Visual - RW 050"] = {
1297505,
},
["[DNT] Tortollan Collectible Visual - RW 051"] = {
1297506,
},
["[DNT] Tortollan Collectible Visual - RW 052"] = {
1297507,
},
["[DNT] Tortollan Collectible Visual - RW 053"] = {
1297508,
},
["[DNT] Tortollan Collectible Visual - RW 054"] = {
1297509,
},
["[DNT] Tortollan Collectible Visual - RW 055"] = {
1297510,
},
["[DNT] Tortollan Collectible Visual - RW 056"] = {
1297511,
},
["[DNT] Tortollan Collectible Visual - RW 057"] = {
1297512,
},
["[DNT] Tortollan Collectible Visual - RW 058"] = {
1297513,
},
["[DNT] Tortollan Collectible Visual - RW 059"] = {
1297514,
},
["[DNT] Tortollan Collectible Visual - RW 060"] = {
1297515,
},
["[DNT] Necro Beam"] = {
1297516,
},
["[DNT] Tortollan Collectible Visual - FP 001"] = {
1297525,
},
["[DNT] Tortollan Collectible Visual - FP 002"] = {
1297526,
},
["[DNT] Tortollan Collectible Visual - FP 003"] = {
1297527,
},
["[DNT] Tortollan Collectible Visual - FP 004"] = {
1297528,
},
["[DNT] Tortollan Collectible Visual - FP 005"] = {
1297529,
},
["[DNT] Tortollan Collectible Visual - FP 006"] = {
1297530,
},
["[DNT] Tortollan Collectible Visual - FP 007"] = {
1297531,
},
["[DNT] Tortollan Collectible Visual - FP 008"] = {
1297532,
},
["[DNT] Tortollan Collectible Visual - FP 009"] = {
1297533,
},
["[DNT] Tortollan Collectible Visual - FP 010"] = {
1297534,
},
["[DNT] Tortollan Collectible Visual - FP 011"] = {
1297535,
},
["[DNT] Tortollan Collectible Visual - FP 012"] = {
1297536,
},
["[DNT] Tortollan Collectible Visual - FP 013"] = {
1297537,
},
["[DNT] Tortollan Collectible Visual - FP 014"] = {
1297538,
},
["[DNT] Tortollan Collectible Visual - FP 015"] = {
1297539,
},
["[DNT] Tortollan Collectible Visual - FP 016"] = {
1297540,
},
["[DNT] Tortollan Collectible Visual - FP 017"] = {
1297541,
},
["[DNT] Tortollan Collectible Visual - FP 018"] = {
1297542,
},
["[DNT] Tortollan Collectible Visual - FP 019"] = {
1297543,
},
["[DNT] Tortollan Collectible Visual - FP 020"] = {
1297544,
},
["[DNT] Tortollan Collectible Visual - FP 021"] = {
1297545,
},
["[DNT] Tortollan Collectible Visual - FP 022"] = {
1297546,
},
["[DNT] Tortollan Collectible Visual - FP 023"] = {
1297547,
},
["[DNT] Tortollan Collectible Visual - FP 024"] = {
1297548,
},
["[DNT] Tortollan Collectible Visual - FP 025"] = {
1297549,
},
["[DNT] Tortollan Collectible Visual - FP 026"] = {
1297550,
},
["[DNT] Tortollan Collectible Visual - FP 027"] = {
1297551,
},
["[DNT] Tortollan Collectible Visual - FP 028"] = {
1297552,
},
["[DNT] Tortollan Collectible Visual - FP 029"] = {
1297553,
},
["[DNT] Tortollan Collectible Visual - FP 030"] = {
1297554,
},
["[DNT] Tortollan Collectible Visual - FP 031"] = {
1297555,
},
["[DNT] Tortollan Collectible Visual - FP 032"] = {
1297556,
},
["[DNT] Tortollan Collectible Visual - FP 033"] = {
1297557,
},
["[DNT] Tortollan Collectible Visual - FP 034"] = {
1297558,
},
["[DNT] Tortollan Collectible Visual - FP 035"] = {
1297559,
},
["[DNT] Tortollan Collectible Visual - FP 036"] = {
1297560,
},
["[DNT] Tortollan Collectible Visual - FP 037"] = {
1297561,
},
["[DNT] Tortollan Collectible Visual - FP 038"] = {
1297562,
},
["[DNT] Tortollan Collectible Visual - FP 039"] = {
1297563,
},
["[DNT] Tortollan Collectible Visual - FP 040"] = {
1297564,
},
["[DNT] Tortollan Collectible Visual - FP 041"] = {
1297565,
},
["[DNT] Tortollan Collectible Visual - FP 042"] = {
1297566,
},
["[DNT] Tortollan Collectible Visual - FP 043"] = {
1297567,
},
["[DNT] Tortollan Collectible Visual - FP 044"] = {
1297568,
},
["[DNT] Tortollan Collectible Visual - FP 045"] = {
1297569,
},
["[DNT] Tortollan Collectible Visual - FP 046"] = {
1297570,
},
["[DNT] Tortollan Collectible Visual - FP 047"] = {
1297571,
},
["[DNT] Tortollan Collectible Visual - FP 048"] = {
1297572,
},
["[DNT] Tortollan Collectible Visual - FP 049"] = {
1297573,
},
["[DNT] Tortollan Collectible Visual - FP 050"] = {
1297574,
},
["[DNT] Tortollan Collectible Visual - FP 051"] = {
1297575,
},
["[DNT] Tortollan Collectible Visual - FP 052"] = {
1297576,
},
["[DNT] Tortollan Collectible Visual - FP 053"] = {
1297577,
},
["[DNT] Tortollan Collectible Visual - FP 054"] = {
1297578,
},
["[DNT] Tortollan Collectible Visual - FP 055"] = {
1297579,
},
["[DNT] Tortollan Collectible Visual - FP 056"] = {
1297580,
},
["[DNT] Tortollan Collectible Visual - FP 057"] = {
1297581,
},
["[DNT] Tortollan Collectible Visual - FP 058"] = {
1297582,
},
["[DNT] Tortollan Collectible Visual - FP 059"] = {
1297583,
},
["[DNT] Tortollan Collectible Visual - FP 060"] = {
1297584,
},
["[DNT] Cosmetic Poison Aura"] = {
1297590,
1309629,
},
["Mit Leere erfüllen"] = {
1297591,
},
["[DNT] Spell Override - Infuse with Void"] = {
1297592,
},
["[DNT] Dummy Cast"] = {
1297595,
},
["Schrein des Überflusses"] = {
1297609,
1297610,
},
["Verzögerter Untergang"] = {
1297618,
},
["Todesschuss"] = {
1297621,
},
["Geschwärzter Seelenedelstein"] = {
1297635,
},
["[DNT] Climb Ladder override"] = {
1297640,
},
["Leiterbewandert"] = {
1297643,
},
["Vereinte Verteidigung"] = {
1297644,
1297645,
1297646,
1300175,
},
["Flammen ausbreiten"] = {
1314061,
},
["Ritual der Hash'ey"] = {
1297651,
1297652,
1297654,
},
["Dummy Visual Spell"] = {
1297658,
},
["[DNT] Brain Channel - Channel Directed Anim - 2 sec"] = {
1297661,
},
["[DNT] Splashy Splashy"] = {
1297662,
},
["[DNT]Mirror Image Despawn Visual - ML"] = {
1297668,
},
["Strafender Schwinger"] = {
1297675,
1297677,
},
["Strafende Macht"] = {
1297676,
},
["[DNT]Cosmetic Fel Explosion"] = {
1297687,
1297688,
},
["[DNT] Entry - Player Choice, Abundant Run x2 Cover"] = {
1297717,
},
["[DNT] Entry - Player Choice, Abundant Run x4 Cover"] = {
1297718,
},
["[DNT] Entry - Player Choice, Abundant Run x8 Cover"] = {
1297719,
},
["[DNT] Vibes Control"] = {
1297736,
},
["12.1 Delves - Fungarians03 - V04 - Vignette Condition: Surface Aura"] = {
1297747,
},
["12.1 Delves - Fungarians03 - V04 - Vignette Condition: Underground Aura, D"] = {
1297750,
},
["Totem der Welle der Heilung"] = {
1297764,
},
["[DNT] Abundance - Area Trigger"] = {
1297768,
},
["Überfluss – Geschoss"] = {
1297770,
},
["[DNT] Abundance - Area Trigger Visual"] = {
1297771,
},
["Seelenwächter wecken"] = {
1297772,
},
["Plötzlicher Riss"] = {
1297779,
1297780,
1297781,
},
["GLORREICHER ÜBERFLUSS!"] = {
1297788,
1299207,
},
["Resonanz der Seelenwinder"] = {
1297789,
1297949,
1297950,
1298033,
1298061,
1298062,
1298063,
},
["Kraftvolles Zerschmettern"] = {
1297797,
1297861,
1310033,
1318176,
},
["[DNT] Tortollan Umbrella"] = {
1297798,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Missile"] = {
1297799,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Jump - Lasso Spell Override unlock quest"] = {
1297801,
},
["Wissen ergreifen"] = {
1297804,
},
["[DNT]Shield Visual"] = {
1297805,
},
["Dunduns seltsame Form"] = {
1297815,
},
["Begleiterschutzimmunität"] = {
1297826,
1297827,
1297830,
},
["12.1 Delves - Fungarians03 - V04 - Vignette Condition: Underground Aura, C"] = {
1297834,
},
["12.1 Delves - Fungarians03 - V04 - Vignette Condition: Underground Aura, B"] = {
1297835,
},
["12.1 Delves - Fungarians03 - V04 - Vignette Condition: Underground Aura, A"] = {
1297838,
},
["Eizerstörung"] = {
1297850,
},
["Lichtschleierhakenschuss"] = {
1297853,
1302777,
},
["[DNT] Interact Blocker"] = {
1297855,
},
["Sporenauftrieb beenden"] = {
1297857,
},
["Kann Sporenauftrieb beenden"] = {
1297858,
},
["Leerenverseucht"] = {
1297862,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman: Summon at Point"] = {
1297865,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman: Periodic > Summon at Point"] = {
1297866,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman A: Missile"] = {
1297874,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman: Approach Ping"] = {
1297879,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman A: Area Trigger"] = {
1297882,
},
["Großzügiger Überfluss"] = {
1297887,
},
["[DNT] 12.1 Delves - Season 2 - Renown - 04 - Reward Rank 4 - Decor"] = {
1297894,
},
["[DNT] 12.1 Delves - Season 2 - Renown - 06 - Reward Rank 6 - Decor"] = {
1297895,
},
["[DNT] 12.1 Delves - Season 2 - Renown - 08 - Reward Rank 8 - Decor"] = {
1297896,
},
["Tödliche Blutung"] = {
1297918,
},
["[DNT] Beach ball visual"] = {
1297927,
},
["Glänzende Landung"] = {
1297955,
},
["[DNT] Beach ball charge"] = {
1297957,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman B: Summon"] = {
1297961,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman B: Missile"] = {
1297962,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman B: Periodic > Missile > Summon"] = {
1297963,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman B: Area Trigger"] = {
1297964,
},
["[DNT] Step 01 Completed Results"] = {
1297973,
},
["[DNT] Remove Immunity"] = {
1297975,
1297976,
1297979,
1297980,
1297981,
1298071,
1298072,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman C: Summon"] = {
1297982,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman C: Missile"] = {
1297983,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman C: Periodic > Missile > Summon"] = {
1297984,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman C: Area Trigger"] = {
1297985,
},
["Cover Spell [DNT]"] = {
1297991,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman D: Summon"] = {
1297995,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman D: Missile"] = {
1297996,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman D: Periodic > Missile > Summon"] = {
1297997,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman D: Area Trigger"] = {
1297998,
},
["Aufplatzendes Krötengift"] = {
1298001,
1305904,
1305906,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman E: Summon"] = {
1298003,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman E: Missile"] = {
1298004,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman E: Periodic > Missile > Summon"] = {
1298005,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman E: Area Trigger"] = {
1298006,
},
["Frostherzgift"] = {
1298011,
1298137,
1305912,
1305914,
},
["Phantomsporengift"] = {
1298052,
1298149,
1305920,
1305924,
},
["Tiefenbot 8002 rufen"] = {
1298053,
},
["12.1 Delves - DevouringHost01 - V04 - Boss: Area Trigger"] = {
1298058,
},
["[DNT]Drum Left Playing"] = {
1298065,
},
["[DNT]Drum Right Playing"] = {
1298066,
},
["Conversation launch [DNT]"] = {
1298075,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Target Acquired"] = {
1298078,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Missile Targeting Aura"] = {
1298084,
},
["Jan'thrazet, der Seelenfang"] = {
1305366,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Periodic > Missile Targeting Aura"] = {
1298086,
},
["Barrikadenholz der Amani tragen"] = {
1298088,
},
["Test Main Platform Destruction"] = {
1298096,
},
["[DNT] Generic Timer (30 sec)"] = {
1298098,
},
["Von der Besatzung des Ersten Maats Nema angeheuert"] = {
1298099,
},
["[DNT] Generic Timer Expired"] = {
1298100,
},
["Kill Credit x1 (DNT)"] = {
1298129,
},
["[DNT] Generic Timer (3 mins)"] = {
1298136,
},
["Eliteaufseher"] = {
1298148,
},
["Elitepräsenz - Schwarzsternlegion"] = {
1298150,
},
["Elitepräsenz - Warpreiter"] = {
1298151,
},
["[DNT] Quest Complete: WQ"] = {
1298164,
},
["[DNT] Quest Complete: Rare"] = {
1298165,
},
["[DNT] Quest Complete: Event"] = {
1298166,
},
["[DNT] Quest Complete: World Boss"] = {
1298168,
},
["[DNT] Quest Complete: Overseer/Affix"] = {
1298172,
},
["[DNT] Quest Complete: Elite Rival"] = {
1298176,
},
["Flöte des schuppengebundenen Herolds"] = {
1298210,
},
["[DNT] Quest Complete: WQ - Grand Theft Kaiju"] = {
1298213,
},
["[DNT] Quest Complete: WQ - Citadel WQs - Apply Ice Cube Aura"] = {
1298214,
},
["[DNT] Quest Complete: WQ - Complete + Update Auras/Phases/Interactions"] = {
1298216,
},
["Fischige Rückkopplung"] = {
1298228,
},
["Weltquests von Val"] = {
1298232,
},
["Weltquests von Naigtal"] = {
1298233,
},
["[DNT] Quest Complete: World Boss Heroic - Val"] = {
1298234,
},
["[DNT] Quest Complete: World Boss Heroic - Naigtal"] = {
1298235,
},
["Präsenz"] = {
1298244,
},
["Eisiger Befehl"] = {
1298248,
},
["Durchdringender Befehl"] = {
1298249,
},
["Husch"] = {
1298258,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Targeting KEN"] = {
1298272,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Missile KEN"] = {
1298274,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Spell Visual, Target Acquired"] = {
1298292,
},
["Verseuchte Abtrennung"] = {
1298293,
1307279,
1307285,
1307335,
1307403,
1310746,
1310747,
1310748,
1312821,
1312822,
},
["12.1 Delves - Fungarians03 - V04 - Burrow A: Cleanse"] = {
1298298,
},
["[DNT] In Ragewater Springs"] = {
1298328,
},
["Giftbarriere"] = {
1298372,
},
["Entweihung des Gewundenen Altars"] = {
1298381,
1298391,
1298397,
1298399,
1298449,
1298452,
1298686,
1298690,
1298701,
1298767,
1300893,
},
["Schrifttafel der Amani lesen"] = {
1298382,
1303897,
},
["Verderbtes Toxin"] = {
1298395,
},
["Bollwerk des Beschützers"] = {
1298401,
1298402,
1298403,
},
["Pattern Test (DNT)"] = {
1298408,
1313306,
},
["12.1 Delves - Fungarians03 - V04 - Fungal Pharmacon: Summon, Underground A"] = {
1298429,
},
["Corrosive Victory [DNT]"] = {
1298430,
},
["12.1 Delves - Fungarians03 - V04 - Fungal Pharmacon: Spawn Spell, Underground A"] = {
1298431,
},
["Ätzender Sieg"] = {
1298432,
},
["Mojoeruption"] = {
1298444,
1298577,
1298635,
1300479,
1300491,
1301288,
1301294,
1301303,
1301554,
},
["[DNT] Reset Appetizing Stacks"] = {
1298447,
},
["Schwimmhilfe"] = {
1298521,
},
["Abprallen 2"] = {
1298524,
},
["[DNT] Beach ball charge 2"] = {
1298525,
},
["Rammboot"] = {
1298526,
},
["[DNT] Beach Bird Spin"] = {
1298530,
},
["[DNT] Generic Timer (10 sec)"] = {
1298532,
},
["[DNT] Quest Complete: Treasure"] = {
1298545,
},
["Zorn von Nalorakk"] = {
1298549,
},
["Generic Darker Screen (50%, Until Cancelled)"] = {
1298552,
},
["Generic Darker Screen (75%, Until Cancelled)"] = {
1298553,
},
["[DNT] Wave Tracker"] = {
1298560,
},
["AI Brain - Ula'tek - NPCs Interact - Ad on Aura: Hand Thrust and Trance"] = {
1298562,
},
["AI Brain - Ula'tek - Frilled Spitter: Anim Replace"] = {
1298563,
},
["AI Brain - Ula'tek - NPCs Interact - Advertiser: Spell Visual"] = {
1298567,
},
["[DNT] Naga Boss Marker"] = {
1298572,
1298946,
1316767,
},
["AI Brain - Ula'tek - Spell Visual: Poison Puddle Barf"] = {
1298581,
},
["AI Brain - Ula'tek - Spell Visual: Poison Puddle Barf, Small"] = {
1298584,
},
["[DNT] Boss Marker Visual"] = {
1298589,
1298620,
},
["Destroy Shaja's Vial [DNT]"] = {
1298596,
},
["Gegabelter Atem"] = {
1298603,
},
["Immer mit der Ruhe"] = {
1298617,
},
["AI Brain - Ula'tek - Responding Snakes"] = {
1298628,
},
["AI Brain - Ula'tek - Initiator: Hypnotize Snakes"] = {
1298629,
},
["[DNT] Pick Up Item"] = {
1298631,
},
["12.1 Delves - HexTrolls01 - V04 - Venom Vapor: Spell Visual"] = {
1298641,
},
["Befehlsgewalt des Hash'ey"] = {
1298647,
1298656,
},
["Dezi's Emetic Created - Push Loot [DNT]"] = {
1298652,
},
["Teleport nach Naigtal"] = {
1298653,
1298655,
},
["Teleport nach Val"] = {
1298657,
1298658,
},
["Axthagel"] = {
1298668,
1298669,
1298670,
1298762,
1298765,
},
["Hydraschlag"] = {
1298675,
1298677,
1298683,
},
["Verbleibender Tribut"] = {
1298697,
1298698,
1305993,
},
["[DNT] Uninteractible"] = {
1298720,
},
["[DNT] Tortollan Kid Dive"] = {
1298721,
},
["[DNT] Defender Shenanigans - 01"] = {
1298739,
},
["[DNT] Defender Cover - 01"] = {
1298740,
},
["[DNT] Enemy"] = {
1298742,
},
["[DNT] Defender Shenanigans - 02"] = {
1298743,
},
["[DNT] Defender Shenanigans - 03"] = {
1298744,
},
["[DNT] Defender Shenanigans - 04"] = {
1298745,
},
["[DNT] Defender Cover - 02"] = {
1298746,
},
["[DNT] Defender Cover - 03"] = {
1298747,
},
["[DNT] Defender Cover - 04"] = {
1298748,
},
["[DNT] Tortollan Kid anim replacement"] = {
1298752,
},
["[DNT] Dive splash"] = {
1298787,
},
["Wogender Hieb"] = {
1298789,
},
["Rumas Teleportschriftrolle"] = {
1298793,
1299297,
},
["Phalanxansturm"] = {
1298834,
1298842,
1298973,
1300466,
},
["[DNT] Scan For Item"] = {
1298844,
1298857,
1299178,
},
["Verderbte Eruption"] = {
1298859,
},
["Segen von Tok'jara"] = {
1298863,
},
["[DNT] 12.0.5 Event - Prop Hunt - Game Over - End Score"] = {
1298864,
},
["[DNT] Energy Init"] = {
1298890,
1311545,
},
["[DNT] Energy Drain"] = {
1298892,
},
["[DNT] Energy Full Restore"] = {
1298893,
},
["[DNT] Vine Grip Gradual Slow Aura"] = {
1298895,
},
["[DNT]Brawler - Periodic For RP Swing"] = {
1298897,
1298898,
},
["Brutale Schläge"] = {
1298900,
1298901,
},
["Drehbasse"] = {
1298926,
},
["Synchrones Rasseln"] = {
1298931,
1298935,
},
["12.1 Delves - HexTrolls01 - V04 - Intro NPC: Talk to Me + Area Trigger"] = {
1298937,
},
["Gedundunt"] = {
1298943,
1299019,
},
["Schwanzsense"] = {
1298949,
},
["Dundunnen"] = {
1298950,
},
["Shellmans 195"] = {
1298954,
},
["Rommath überzeugen"] = {
1298960,
1298966,
1298977,
1298979,
1298980,
1298981,
},
["[DNT] Corruption Source"] = {
1298961,
},
["[DNT] Corruption Cancellation - 5 yd"] = {
1298964,
},
["[dnt] Block - Scan For Item"] = {
1298969,
},
["Flitzblitzrune"] = {
1298970,
1302209,
},
["12.1 Delves - HexTrolls01 - V04 - Springstep Rune: Delayed Trigger [Feather Fall]"] = {
1298975,
},
["12.1 Delves - HexTrolls01 - V04 - Rune: Spell Visual"] = {
1298982,
},
["12.1 Delves - HexTrolls01 - V04 - Rune: Interact [event]"] = {
1298983,
},
["12.1 Delves - HexTrolls01 - V04 - Chest, Rune: Interact, Missile"] = {
1298986,
},
["12.1 Delves - HexTrolls01 - V04 - Chest, Rune: Summon"] = {
1298987,
},
["Härtungsprotokolle"] = {
1298989,
},
["Umfunktioniertes Schattenjochhalsband"] = {
1298992,
1298993,
},
["12.1 Delves - HexTrolls01 - V04 - Gauntlet: Interact [event]"] = {
1299006,
},
["12.1 Delves - HexTrolls01 - V04 - Gauntlet: Spell Visual"] = {
1299007,
},
["[DNT] Elena Test Spell"] = {
1299012,
},
["12.1 Delves - HexTrolls01 - V04 - Chest, Gauntlet: Summon"] = {
1299028,
},
["12.1 Delves - HexTrolls01 - V04 - Chest, Gauntlet: Interact, Missile"] = {
1299029,
},
["Ich kann das allein (sagenumwoben): Azta'rec"] = {
1299041,
1299681,
},
["Ula'teks Bollwerk"] = {
1299043,
},
["Todesklappern"] = {
1299053,
1299080,
},
["Chaosknall"] = {
1299077,
1299078,
},
["Kosmetisch – Reittierspezial (mit Ziel)"] = {
1299097,
},
["[DNT] Ancient Foe Slain Toast"] = {
1299102,
},
["[DNT] Medium Event Completed Toast"] = {
1299103,
},
["[DNT] Major Event Completed Toast"] = {
1299104,
},
["[DNT] Active Participant Check - Test"] = {
1299109,
},
["12.1 Delves - HexTrolls01 - V04 - Rune Chest: Targeting"] = {
1299152,
},
["Ziel von läuternde Flamme"] = {
1299183,
1299198,
1299229,
1299231,
},
["Tötet für mich!"] = {
1299217,
},
["Pepe-Dekoration"] = {
1299212,
},
["[DNT] Summon Treasure Dundun [N]"] = {
1299215,
},
["[DNT] Summon Treasure Dundun [E]"] = {
1299218,
},
["[DNT] Summon Treasure Dundun [S]"] = {
1299219,
},
["[DNT] Summon Treasure Dundun [W]"] = {
1299221,
},
["[DNT] Abundance - Impact Only"] = {
1299253,
},
["Überfluss - Geschoss umkehren"] = {
1299254,
},
["Grauenvolle Guillotine"] = {
1299266,
1299267,
1299390,
1299392,
1299410,
1307652,
},
["[DNT] Defenders Bark"] = {
1299278,
},
["[DNT] Corruption Cancellation - 7 yd"] = {
1299279,
},
["[DNT] Corruption Cancellation - 10 yd"] = {
1299280,
},
["Q2-Sicht"] = {
1299304,
},
["Quest Completion Clone Event Spell - Ruma's Satchel Teleport VFX [DNT]"] = {
1299305,
},
["Sonnenwendpräsentation"] = {
1299311,
1299912,
1299928,
},
["[DNT] Cleansing Progress in Scenario"] = {
1299312,
},
["Speertore sehen"] = {
1299319,
},
["12.1 Delves - HexTrolls01 - V04 - Intro NPC: End Second Taxi"] = {
1299320,
},
["Ball treten"] = {
1299338,
},
["Überquellende Schätze beschwören"] = {
1299386,
1299387,
1299388,
},
["Kobrazahn"] = {
1299389,
},
["Stock tragen"] = {
1299394,
},
["Kobraspalter"] = {
1299409,
},
["[DNT] Val - Impotus - Post-Questline Title Change"] = {
1299412,
},
["Zauberschutz reparieren"] = {
1299442,
},
["[DNT] Val - Ch2Q03 - Turn in Cosmetic Phase"] = {
1299450,
},
["[DNT]Amani Ghost Stalker Spawner Left"] = {
1299451,
1299452,
1299454,
},
["[DNT] Generic Timer (1 min)"] = {
1299453,
},
["[DNT]Amani Ghost Stalker Spawner Right"] = {
1299455,
1299456,
1299460,
},
["Rastergebundene Verbindung"] = {
1299457,
1299458,
1299543,
},
["Schirmzähler"] = {
1299459,
},
["Phasensteuerung"] = {
1299471,
},
["Bosszwischenphase Gesundheitswiederherstellung"] = {
1299472,
},
["Bossphase null Gesundheit"] = {
1299473,
},
["[DNT] Knock Backwards (movement force) [no visual]"] = {
1299474,
},
["[DNT] Over the Net!"] = {
1299475,
},
["AI Brains - Talk, Question, Yes, No [SITTING GROUND] - Pt 01 - Breakable [DNT]"] = {
1299476,
},
["Kreaturaffixe"] = {
1299478,
},
["(DNT) World Quests and Events"] = {
1299480,
1299482,
1299487,
1299489,
},
["(DNT) Rares and Elites"] = {
1299481,
1299483,
1299488,
1299490,
},
["Trümmerschlag"] = {
1299493,
1299494,
},
["Beherrschung Dunkler Materie"] = {
1299496,
1299497,
},
["Astrale Beschleunigung"] = {
1299499,
1299500,
},
["Simulakrum des Omniums der Sonnenwanderer"] = {
1299503,
1300727,
},
["Uralte Verurteilung"] = {
1299506,
},
["Fungling"] = {
1299508,
},
["Lichtschleierfeuersignal"] = {
1299514,
},
["Lichtschleierrückrufsignal"] = {
1300188,
1300189,
},
["Giftiges Herz"] = {
1299526,
1318312,
},
["[DNT] Queue for Cursed Keepsake"] = {
1299529,
1308061,
1308075,
1308114,
1308261,
1308276,
},
["Lorenmünzen im Überfluss"] = {
1299537,
},
["Gefährtenerfahrung im Überfluss"] = {
1299553,
},
["Deko im Überfluss"] = {
1299554,
},
["Vorräte im Überfluss"] = {
1299555,
},
["Vitale Verwertung"] = {
1299572,
},
["Verfluchtes Land und Gewässer"] = {
1299580,
},
["[DNT] Kite Ping"] = {
1299599,
},
["Nachricht"] = {
1299603,
1299649,
1299652,
1299653,
1299654,
1299655,
},
["Sammelndes Gift"] = {
1299619,
},
["Anrufen"] = {
1299673,
1299722,
},
["Das Wasserloch"] = {
1299690,
},
["Geist der Amani freilassen"] = {
1299704,
1299706,
1299708,
1299709,
1299712,
1299747,
1299748,
},
["Datenentschlüsselungssimulator"] = {
1299723,
},
["Fluch des Seelenwinders"] = {
1303159,
},
["Schiebt!"] = {
1299751,
},
["[DNT]Morzahi Checker"] = {
1299752,
},
["[DNT]Morzahi Intro"] = {
1299753,
},
["[DNT]Spirits Exit"] = {
1299755,
},
["Toxische Inkubation"] = {
1299759,
1299760,
1299761,
1299762,
1299763,
1300011,
},
["Segen der Mutter"] = {
1299764,
},
["[DNT] Boss Delay"] = {
1299770,
1300377,
},
["[DNT] Return to Razorwind"] = {
1299771,
},
["12.1 Delves - All - Ula'tek Poison Pools: Aerial Conditioning"] = {
1299772,
},
["Aus dem verfluchten Andenken teleportieren"] = {
1299774,
},
["Toxische Wolken"] = {
1299777,
},
["Bärenraserei"] = {
1299828,
1299955,
1299959,
1300045,
1300769,
1304641,
1305055,
},
["Funkenvortex"] = {
1299860,
},
["[DNT] Water Splash"] = {
1299864,
},
["[DNT] Player Wave Tracker Hack"] = {
1299868,
},
["Quest Accept - Update Phase Shift if NOT in Tokka's Landing [DNT]"] = {
1299889,
},
["Quest Accept - Update Phase Shift if NOT in The Forum [DNT]"] = {
1299894,
},
["Scheibe werfen"] = {
1299903,
},
["Dämonengeheimnisse: Verschlingerspezialisierung gewählt"] = {
1299931,
},
["Rachsüchtiger Ansturm"] = {
1299940,
},
["Toxische Sintflut"] = {
1299960,
1299967,
1300126,
1300131,
1300142,
1309275,
1309277,
},
["Brennender Kern"] = {
1299975,
},
["Kopf von Ula'tek: Untergetaucht"] = {
1299977,
},
["Ewiger Kreislauf"] = {
1299988,
1300514,
1300521,
1300524,
1300976,
1301030,
1303157,
},
["Cosmetic - UseStanding Breakable (Holy)"] = {
1300007,
},
["Gal'fon beschwören"] = {
1300041,
},
["Beschützt von Gal'fon"] = {
1300042,
1300159,
},
["Let'aka beschwören"] = {
1300056,
},
["Erwärmt von Let'akas Präsenz"] = {
1300057,
1300160,
},
["Ula'tekbasilisken"] = {
1300061,
},
["Schattenhafter Schachzug"] = {
1300064,
1300067,
1300078,
1300079,
1304638,
1304837,
},
["<DNT> Eligible for Storytime"] = {
1300066,
},
["[DNT] Pathway Tile - Area Trigger"] = {
1300072,
},
["[DNT] Tile Activate"] = {
1300074,
},
["[DNT] Create Area Trigger - Cancel Nearby Player Baraat Guardian"] = {
1300077,
},
["List des Raubtiers"] = {
1300088,
1300101,
1300105,
1300120,
1300122,
1300198,
1300218,
1300687,
1300765,
1301753,
1301761,
1301811,
},
["[DNT] Create Capture Point Area Trigger"] = {
1300091,
},
["[DNT] Random Amani Guardian Summon"] = {
1300092,
1307598,
},
["[DNT] Invalidate Baraat Guardian Aura"] = {
1300093,
},
["[DNT] Ping Bone Pile"] = {
1300095,
},
["[DNT] Bone Pile Area Aura"] = {
1300096,
},
["Complete Corpesburster Achievement [DNT]"] = {
1300100,
},
["Beschwörung aufrechterhalten: Test"] = {
1300113,
},
["Maintain Summon Test 2. Summoning"] = {
1300115,
},
["12.1 Delves - Ethereals02 - V04 - Snake: Spawn [Periodic, FX + Area Trigger]"] = {
1300123,
},
["Push Hidden Aura Actionset [DNT]"] = {
1300129,
},
["12.1 Curse Surge - Hidden Aura - Thaze'ala"] = {
1300132,
},
["12.1 Curse Surge - Hidden Aura - Gal'fon"] = {
1300134,
},
["12.1 Curse Surge - Hidden Aura - Let'aka"] = {
1300135,
},
["[DNT] Ping Minchi - Heart"] = {
1300144,
},
["Triefendes Stampfen"] = {
1300166,
},
["Vantusrune: Rottmoor"] = {
1300173,
1300174,
},
["RP-Sprechblase"] = {
1300208,
1302719,
1302722,
},
["[DNT] Talking Head Conversation Root of Survival"] = {
1300213,
},
["Fließende Elemente"] = {
1300219,
},
["Grabungsbeben"] = {
1300227,
1300228,
},
["Dunkle Blüte"] = {
1300260,
1300261,
},
["Ohn'ahran Plains Endeavor [DNT]"] = {
1300295,
},
["Großes Ei fallen lassen"] = {
1300324,
},
["Unersättliche Verderbnisschuppe"] = {
1300325,
1303405,
},
["Akil'zons Siegel"] = {
1300348,
1313723,
1313740,
},
["[DNT] Send Soul"] = {
1300363,
},
["Stärke des erbarmungslosen Reiters"] = {
1300369,
},
["[DNT]Cosmetic missile"] = {
1300371,
1300379,
1306336,
1306339,
1306344,
1310492,
},
["Verfügbarer Wächter"] = {
1300386,
},
["Beweis"] = {
1300397,
},
["Energetisierter Speichel"] = {
1301229,
1301552,
},
["[DNT] Vine Grip Movement Force"] = {
1300421,
},
["Schneidende Klingen"] = {
1300463,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Stake: Spawn, FX"] = {
1300476,
},
["Sporenlandung"] = {
1300482,
},
["Schleimiger Schlick"] = {
1300486,
},
["[DNT] Showdowns - Val - Ch1 Q03 - On Abandon (JTL)"] = {
1300487,
},
["[DNT] Ping Soul Guardian"] = {
1300492,
},
["Boshafte Jagd"] = {
1300503,
1308781,
},
["Teleport zum Startpunkt von Phase 03"] = {
1300533,
1300534,
1300583,
1300584,
1314455,
},
["[DNT] Salty Souvenir - In Position"] = {
1300535,
1300537,
1300539,
},
["Salziges Souvenir"] = {
1300542,
},
["Festbeißen"] = {
1300547,
1300555,
1300558,
1300574,
1300577,
1300651,
},
["Gabe angeboten"] = {
1300559,
},
["Gabengeschoss"] = {
1300572,
},
["[DNT] Grant Feather"] = {
1300600,
},
["[DNT] Q01 Ch03 - Step 01 Credit"] = {
1300607,
},
["[DNT] Despawn Split Snakes"] = {
1300619,
},
["Kondensation"] = {
1300642,
},
["Betroffene Quest abbrechen"] = {
1300645,
},
["Ausholen"] = {
1300670,
},
["[DNT] Mosquito Cosmetic"] = {
1300673,
1303889,
},
["Rachsüchtiger Schild"] = {
1300681,
},
["[DNT] Reform Boss Cosmetic"] = {
1300683,
1305417,
},
["Blutiger Tadel"] = {
1300690,
},
["Sichern und Laden: Explosivschuss"] = {
1300701,
},
["Schattenpeitscher"] = {
1300702,
},
["Test Remove Eggs"] = {
1300741,
},
["[DNT] Place Tomalley"] = {
1300745,
},
["Ausstehenden Gefallen beschwören"] = {
1300756,
},
["Ausstehenden Gefallen anpingen"] = {
1300757,
},
["[DNT] Self-Stacking Slow"] = {
1300788,
},
["[DNT] Self-Stacking Slow (vehicle hierarchy target)"] = {
1300790,
},
["Durch Reifen springen"] = {
1300796,
},
["[DNT] Health Pickup"] = {
1300799,
},
["[DNT] Ping Health Pickup"] = {
1300801,
},
["[DNT] Hide Health Pickup"] = {
1300802,
},
["Besudelter Stoß"] = {
1300803,
},
["[DNT] Open Player Choice"] = {
1300826,
},
["Räucherwerk löschen"] = {
1300836,
},
["Spektralwickelpositionen testen"] = {
1300845,
},
["[DNT] Scenario Paused"] = {
1300852,
},
["[DNT] Offered Escape"] = {
1300854,
},
["Verderbte Lebenskraft"] = {
1300869,
1300879,
1301021,
1301025,
1301026,
1301027,
1301029,
},
["Ritual des Fangzahns"] = {
1300872,
},
["[DNT] Open Portal"] = {
1300874,
},
["[DNT] Remove Escape Aura from Self"] = {
1300878,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Beam: Tower to Snake"] = {
1300880,
},
["Neukonfiguration..."] = {
1300889,
},
["Geläuterte Lebenskraft"] = {
1300906,
1302857,
1302859,
1303134,
1303138,
1303148,
1314094,
1314095,
},
["Lebenskraft aufzehren"] = {
1300908,
1300944,
},
["[DNT] Widget Showing"] = {
1300911,
},
["12.1 Delves - Ethereals02 - V04 - Ping: Current Target"] = {
1300914,
},
["[DNT] Vine Grip Personal Success State"] = {
1300917,
},
["[DNT] Scenario Over"] = {
1300921,
},
["12.1 Delves - Ethereals02 - V04 - Snake: Stun"] = {
1300923,
},
["[DNT] Widget Not Showing"] = {
1300929,
},
["Arenamaske"] = {
1300989,
1300995,
1300998,
},
["[DNT] Ball Pop"] = {
1301004,
},
["Achievement Aura Fire"] = {
1301040,
1301042,
},
["Achievement Aura Shadow"] = {
1301044,
1301048,
},
["[DNT] Reapply Splash!"] = {
1301055,
},
["Todesberührungserfolg"] = {
1301056,
},
["Solides Schlangengift beschwören"] = {
1301072,
},
["[DNT]Death Tracking Aura"] = {
1301082,
},
["[DNT]Visual Periodic"] = {
1301103,
},
["[DNT]Missiles"] = {
1301105,
},
["Achtfache Finsternis"] = {
1301108,
1305870,
1305873,
1310731,
},
["[DNT]Impact Check"] = {
1301109,
},
["Stygisches Heulen"] = {
1301110,
},
["[DNT] Jump Back 4 yd (high)"] = {
1301134,
},
["Simulakrum"] = {
1301143,
1301152,
},
["Unheilige Apotheose"] = {
1301295,
1329236,
},
["Bluthungrige Kongregation"] = {
1301149,
1301151,
1308478,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Beam: Tower to Stake"] = {
1301162,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Beam: Stake to Snake"] = {
1301164,
},
["[DNT] In Scenario"] = {
1301165,
},
["[DNT] Split Health"] = {
1301169,
},
["[DNT] Combine Health"] = {
1301171,
},
["[DNT] Capture Point Summon Stacks"] = {
1301173,
},
["[DNT] Summon Spirit"] = {
1301186,
1301239,
},
["Schattenhäutung"] = {
1301190,
1301196,
1301197,
1301213,
1304819,
1304824,
1304915,
1304923,
1304924,
1320150,
},
["Giftige Emissionen"] = {
1301191,
},
["Giftiges Opfer"] = {
1301192,
1301631,
1301646,
1301652,
},
["Alle einmal herhören!"] = {
1301228,
1302370,
},
["[DNT] Promoter Credit"] = {
1301238,
1319153,
},
["Agonie von Sethraliss"] = {
1301245,
1301254,
1301256,
},
["Erwählte des Lichts"] = {
1301244,
1313959,
1313960,
1313961,
1313962,
},
["[DNT] Miniboss Totem Interact"] = {
1301246,
},
["Ätzende Gaben"] = {
1301266,
1304849,
1306440,
1310675,
1311162,
1311607,
},
["Ätzender Kodex"] = {
1301287,
1301290,
1301291,
1303004,
1303005,
1303006,
1310903,
1310913,
1310915,
1310916,
1310917,
1310918,
1310919,
1310920,
1310921,
1310922,
1310923,
1310924,
1311055,
1311091,
1311092,
1311093,
1311094,
1311095,
1311096,
1311097,
1311098,
1311099,
1311100,
1311101,
1311102,
1311103,
1311104,
1311105,
1311106,
1311107,
1311108,
1311109,
1311110,
1311111,
1311112,
1311113,
},
["Blutbesudelte Klauen"] = {
1301286,
},
["Geist von Jan'alai"] = {
1301289,
1301344,
},
["12.1 Delves - Ethereals02 - V04 - Taxi, Entrance: Cancel Aura"] = {
1301297,
},
["12.1 Delves - Ethereals02 - V04 - Taxi, Midpoint: Cancel Aura"] = {
1301302,
},
["[DNT] Boss Controller"] = {
1301306,
1314903,
1314906,
},
["[DNT] Arena Controller"] = {
1301307,
},
["Monsterbeschwörungen"] = {
1301360,
1301363,
1301364,
1301365,
1322493,
},
["Aegis der Amani"] = {
1301376,
1301380,
1301394,
},
["[DNT] Free Miniboss"] = {
1301377,
},
["[DNT] Bumper Blocker"] = {
1301399,
},
["Knochenschlitzer"] = {
1301413,
1301416,
1301507,
1301508,
1301509,
},
["[DNT] Large Rock Interact [3]"] = {
1301473,
},
["Heiße Kartoffel"] = {
1301477,
},
["Verfluchte Vorkommen"] = {
1301480,
},
["Wabernde Geister"] = {
1301487,
},
["Verfluchtes brillantes Silber"] = {
1301486,
},
["Verfluchtes glänzendes Kupfer"] = {
1301492,
},
["Verfluchtes Umbralzinn"] = {
1301494,
},
["Verfluchte Vorkommen überladen"] = {
1301495,
},
["Toxigenese"] = {
1301498,
},
["[DNT] Spawn Ignedus"] = {
1301502,
},
["Dunkle Metamorphose"] = {
1301520,
1301521,
1301522,
1301523,
1301568,
1301570,
1301589,
1301602,
1301605,
1329562,
1329570,
},
["12.1 Delves - Ethereals02 - V04 - Waygate: Spawn [FX]"] = {
1301543,
},
["Triefender Giftblitz"] = {
1301595,
},
["Loser Zahn"] = {
1301586,
},
["Grausiges Ritual beginnen"] = {
1301596,
1301597,
},
["12.1 Curse Surge - Ritual Pole 3 Active - 2. Aura"] = {
1301610,
},
["Feuriges Schrapnell"] = {
1301619,
},
["Verfluchte Kräuter"] = {
1301643,
},
["Verfluchtes Argentumblatt"] = {
1301647,
},
["Verfluchte Azerwurz"] = {
1301649,
},
["Verfluchte Manalilie"] = {
1301651,
},
["Verfluchter Rotdorn"] = {
1301654,
},
["Verfluchte Harmonieblume"] = {
1301655,
},
["Verfluchtes Kraut überladen"] = {
1301657,
},
["[DNT] Pathway Rock Bumper FX"] = {
1301660,
},
["Torwart"] = {
1301666,
1301671,
1301687,
},
["Blut ernten"] = {
1301686,
1301689,
},
["Entfernung"] = {
1301696,
1310740,
},
["Gesegnetes Wort"] = {
1301732,
1301739,
},
["Luftaugen"] = {
1301740,
},
["[DNT] Spawn Health Pickup - 3"] = {
1301801,
},
["Herzverteidigung"] = {
1301816,
1301820,
1317688,
},
["12.1 Curse Surge - Ritual Pole 2 Active - 2. Aura"] = {
1301825,
},
["12.1 Curse Surge - Ritual Pole 1 Active - 2. Aura"] = {
1301827,
},
["Gebrüll des Champions"] = {
1301848,
},
["Blutrünstige Axt"] = {
1301851,
1301964,
},
["[DNT]Generic Power Bar Color - Green/Poison"] = {
1301884,
},
["[DNT] Push Bonus Objective"] = {
1301885,
1313554,
},
["[DNT]Generic Full Energy (60 sec)"] = {
1301886,
},
["Haustierrettung"] = {
1301889,
1323513,
},
["[DNT] Recently Dreadmarched Aura"] = {
1301895,
},
["Verderbnis zurückerhalten"] = {
1301908,
},
["[DNT] Spawn Uncontained Corruption"] = {
1301924,
},
["[DNT] Grant Corruption Reward - Hack"] = {
1301936,
},
["Exit Object - Return to Ghost Vehicle [DNT]"] = {
1301960,
},
["[DNT] Corruption Creep - 3 yd"] = {
1301972,
},
["[DNT] Corruption Creep - 5 yd"] = {
1301973,
},
["[DNT] Corruption Creep - 7 yd"] = {
1301975,
},
["[DNT] Corruption Creep - 10 yd"] = {
1301976,
},
["[DNT] Skip Totem Objective"] = {
1301979,
},
["[DND] Pet Mount"] = {
1301992,
1302002,
},
["Seelenzermalmen"] = {
1302028,
},
["Kommt, Amani!"] = {
1302036,
},
["Knoten erscheinen lassen"] = {
1302041,
},
["Test Thisalee And Zen'Tabra Scene (DNT)"] = {
1302044,
},
["Tertius"] = {
1302055,
},
["[DNT] Venom Pool"] = {
1302058,
},
["Secundus"] = {
1302060,
},
["Primus"] = {
1302061,
},
["[DNT] Darkness - Room Atmosphere"] = {
1302074,
},
["Wegtreten..."] = {
1302080,
},
["Wandernder Geist"] = {
1302081,
},
["Vehicle Casts: Wandering Spirit [DNT]"] = {
1302090,
1311125,
1311133,
},
["[DNT] Phase Shift - Val - Ch3 Q03"] = {
1302097,
},
["|cnIQ4: Nebulöser Leerenkern|h|R"] = {
1302116,
},
["[DNT] Check Totals"] = {
1302125,
},
["[DNT] Cleanse Corruption"] = {
1302126,
},
["Schüchtern!"] = {
1302141,
1302146,
},
["[DNT] Spawn Health Pickup - 1"] = {
1302142,
},
["[DNT] Spawn Health Pickup - 2"] = {
1302143,
},
["[DNT] Cleansing Tracker Aura"] = {
1302148,
},
["Leckerchen!"] = {
1302149,
1302150,
1302159,
1302163,
},
["Im Namen des Hash'ey"] = {
1302155,
1302156,
},
["[DNT] Player Cleansing Tracker Hack"] = {
1302157,
},
["[DNT] Apply Cleansing Tracker to Players"] = {
1302162,
},
["[DNT] Player Wave Mult"] = {
1302169,
},
["[DNT] Player Cleansing Mult"] = {
1302171,
},
["Packen..."] = {
1302187,
},
["12.1 Delves - Ethereals02 - V04 - Ula'tek Poison Pool, Summoned, Electrified: Spawn [FX]"] = {
1302188,
},
["Hydraköder platzieren"] = {
1302234,
},
["Key to the Arcantina - KM Test [DNT]"] = {
1302235,
},
["Beten"] = {
1302243,
},
["Omniumfoliant"] = {
1302265,
},
["Woge der Qual"] = {
1302287,
1302289,
},
["Set Target 31 [DNT]"] = {
1302313,
},
["Set Target 32 [DNT]"] = {
1302314,
},
["Set Target 33 [DNT]"] = {
1302315,
},
["Set Target 34 [DNT]"] = {
1302316,
},
["Set Zone 5 [DNT]"] = {
1302317,
},
["Leerenweben"] = {
1302335,
},
["[DNT] Club Promoted"] = {
1302373,
},
["[DNT] Remove Auras from Vehicle"] = {
1302377,
},
["Besucht das Gasthaus unter dem Meer!"] = {
1302395,
1302396,
},
["Generic - Kneel (Dismount, breaks on movement/combat/damage, Channeled) [DNT]"] = {
1302483,
},
["Stygischer Schwall"] = {
1302487,
},
["Wir alle schweben"] = {
1302494,
},
["Ula'teks Bund"] = {
1302504,
1302505,
1303189,
1303347,
},
["Valeeras Erzählung"] = {
1302509,
1302678,
1302694,
1303229,
},
["[DNT] Wave Multiplier Hack Aura"] = {
1302512,
},
["[DNT] Cleansing Multiplier Hack Aura"] = {
1302515,
},
["Ätherische Finsternis"] = {
1302519,
},
["Schutz gegen Seuchenschaumwellen"] = {
1302520,
},
["[DNT] Corruption Stacks Hack Aura"] = {
1302523,
},
["12.1 Delves - HexTrolls01 - V04 - Rune, Intro: Interact [no cast]"] = {
1302531,
},
["Verderbnis erhalten"] = {
1302546,
},
["<DNT> 100"] = {
1302575,
},
["Ansteckender Schleim"] = {
1302686,
1303473,
},
["<DNT> 200"] = {
1302579,
},
["Verfluchtes Gift"] = {
1303474,
},
["<DNT> 300"] = {
1302581,
},
["<DNT> 400"] = {
1302582,
},
["<DNT> 500"] = {
1302583,
},
["<DNT> 600"] = {
1302585,
},
["<DNT> 700"] = {
1302586,
},
["<DNT> 800"] = {
1302587,
},
["<DNT> 900"] = {
1302588,
},
["<DNT> 1000"] = {
1302589,
},
["Zwielichtschleier"] = {
1302590,
1302592,
},
["Miasmageysir"] = {
1302831,
1302840,
1303476,
},
["Seuche der Zersetzung"] = {
1303475,
},
["Widerwärtiger Ansturm"] = {
1302619,
},
["Segen von Ula'tek"] = {
1302646,
},
["Geschichte verlassen"] = {
1302647,
1302651,
1303434,
},
["[DNT]I See You"] = {
1302685,
},
["[DNT]Teleport Players To Self"] = {
1302688,
1302690,
},
["[DNT]Place Skull Right"] = {
1302713,
},
["[DNT]Place Skull Left"] = {
1302714,
},
["Destroy Door Cosmetic"] = {
1302755,
1302784,
},
["Tollwütiges Feuer"] = {
1302778,
},
["Ping Ofi [DNT]"] = {
1302786,
},
["12.1 Delves - HexTrolls01 - V04 - Spellstorm Rift: Spawn [FX]"] = {
1302789,
},
["12.1 Delves - HexTrolls01 - V04 - Spellstorm Rift: Interact"] = {
1302790,
},
["12.1 Delves - HexTrolls01 - V04 - Spellstorm Rift: Summon (Hufton)"] = {
1302792,
},
["Eitrige Fallen"] = {
1302794,
1302795,
1302796,
},
["12.1 Delves - HexTrolls01 - V04 - Spellstorm Rift: FX"] = {
1302821,
},
["Loasperre"] = {
1302823,
},
["[DNT] Visible"] = {
1302830,
},
["[DNT]Fire Venom Orbs"] = {
1302839,
},
["Toxische Verbrennung"] = {
1302842,
},
["[DNT] Apply Small Magnet"] = {
1302851,
},
["Loasperre: Halazzi"] = {
1302860,
},
["Loasperre: Akil'zon"] = {
1302861,
},
["Loasperre: Jan'alai"] = {
1302862,
},
["Loasperre: Nalorakk"] = {
1302863,
},
["Durchbohrender Bruch"] = {
1302872,
},
["Los, Maultier!"] = {
1302879,
},
["Giftiges Brüllen"] = {
1302884,
1302917,
},
["[DNT] Impotus Cage Despawn"] = {
1302889,
},
["[DNT] Swap Brazier Model to On"] = {
1302912,
},
["Jan'alais Kohlenpfanne entzünden"] = {
1302928,
1308381,
},
["Glänzendes Bollwerk"] = {
1302952,
},
["Winderwächter"] = {
1302965,
},
["<DNT> - In warning trigger"] = {
1302967,
},
["Gift melken"] = {
1302969,
1302981,
1302984,
},
["josh test"] = {
1302975,
},
["[DNT] Curse of the Isle - Cancel"] = {
1302977,
},
["Beutejagd: Fluch der Insel"] = {
1302988,
},
["[DNT] Cosmetic - Eat Meat"] = {
1303025,
},
["Einnehmen"] = {
1303032,
},
["Push Loot - Treasure Picker [DNT]"] = {
1303035,
},
["[DNT] Dead Civilians"] = {
1303038,
},
["[DNT] Cosmetic - Drink"] = {
1303040,
},
["[DNT] Cosmetic - Right Arm, Head - Eat"] = {
1303041,
},
["12.1 Delves - Ethereals02 - V04 - Boss: Spawn [Area Trigger + FX]"] = {
1303043,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Beam: Tower to Boss"] = {
1303046,
},
["Giftfall"] = {
1303047,
1303128,
1303442,
1305931,
1305934,
1305938,
1305940,
1306004,
},
["[DNT]Submerge"] = {
1303055,
},
["Jaktus Fluch"] = {
1303058,
},
["[DNT]Emerge"] = {
1303064,
},
["[DNT]Writhe Ready"] = {
1303068,
},
["The Imposter: Skip Stealth Gauntlet 02 [DNT]"] = {
1303076,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Beam: Tower Chest to Base"] = {
1303080,
},
["Spit out Rewards [DNT]"] = {
1303081,
},
["The Imposter: Skip Stealth Gauntlet 01 [DNT]"] = {
1303084,
},
["Ghostly Mixture [DNT]"] = {
1303088,
},
["Der Segen der Insel"] = {
1303107,
},
["[DNT]Pedestal Stalker Highlight Left"] = {
1303127,
},
["Klasse aktivieren"] = {
1303137,
},
["[DNT]Pedestal Stalker Highlight Right"] = {
1303139,
},
["Stage 02 Ula'tek Rises"] = {
1303143,
},
["[DNT]Sarcophagus Checker"] = {
1303147,
},
["Verschwinden!"] = {
1303150,
1303152,
1303191,
1303213,
},
["[DNT] Val - Ch1 Q02 - Wave Combat Aura"] = {
1303158,
},
["[DNT] Power Bar Color"] = {
1303167,
1305045,
},
["Göttliche Strahlen"] = {
1303168,
1303169,
1313963,
1314098,
1314099,
},
["Vantusrune: Nek'zali die Seelenwinderin"] = {
1303172,
1303180,
},
["Vantusrune: Eingeschlossene Wächter"] = {
1303173,
1303181,
},
["Vantusrune: Tortollanische Entdecker"] = {
1303174,
1303182,
},
["Vantusrune: Vashnik"] = {
1303175,
1303183,
},
["Vantusrune: Sszorak"] = {
1303176,
1303184,
},
["Vantusrune: Vexhul & Ithraz"] = {
1303177,
1303185,
},
["Vantusrune: Zul'jan"] = {
1303178,
1303186,
},
["Vantusrune: Ula'tek"] = {
1303179,
1303187,
},
["Sucht den Sucher am Ufer!"] = {
1303203,
1303206,
},
["Verbrennt Opfergaben"] = {
1303221,
1303225,
},
["Mysteriöse Opfergabe"] = {
1303259,
},
["Goldene Zerstörung"] = {
1303268,
1303283,
1303288,
},
["[DNT] Time Remaining"] = {
1303277,
},
["Der Pfad der Schlange"] = {
1303279,
},
["[DNT] Timer Removal"] = {
1303281,
},
["Beschleunigender Fluss"] = {
1303284,
},
["Verschleiernder Nebel"] = {
1303285,
},
["KC: Beute"] = {
1303287,
},
["Serpentogenese"] = {
1303330,
1311499,
1311500,
},
["Schädelspalten"] = {
1303337,
1303342,
},
["Venomborne Boss Despawn [DNT]"] = {
1303341,
},
["[DNT] Cosmetic - Fishing"] = {
1303343,
},
["Kosmetisches Seelengefängnis"] = {
1303349,
},
["[DNT] Clear Buffs"] = {
1303352,
},
["Sengendes Gold"] = {
1303372,
},
["Stachelbollwerk"] = {
1307346,
},
["[DNT]Hatchling Trigger Aura"] = {
1303384,
},
["[DNT]Hatchling Trigger Aura Right"] = {
1303387,
},
["[DNT]Hatchling Trigger Aura Left"] = {
1303390,
},
["Persönlicher Rekord"] = {
1303395,
},
["Konstruktionsfenster: Festmahle"] = {
1303404,
},
["Defekt: Geschwächt"] = {
1303410,
},
["Versteinernder Stich"] = {
1305163,
},
["Gemütliches Lagerfeuer"] = {
1303439,
},
["Giftiges Schlitzen"] = {
1303443,
},
["[DNT] Invisible Corruption Source - Spawn"] = {
1303462,
},
["[DNT] Test Transfer 01"] = {
1303463,
},
["[DNT] Invisible Corruption Source - Spread"] = {
1303466,
},
["Blutgroll"] = {
1303479,
},
["Beschämende Zurschaustellung"] = {
1303494,
},
["Brutaler Stich"] = {
1303496,
},
["Tafeln erscheinen lassen"] = {
1303524,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Beam: Tower to Stake, Double Beam"] = {
1303527,
},
["Immun gegen Rückstoß"] = {
1303536,
},
["Sprungpilze"] = {
1303546,
},
["Giftportal"] = {
1303547,
},
["Flirrende Klingen"] = {
1303548,
},
["Luftsporen"] = {
1303550,
},
["Haut abwerfen"] = {
1303601,
1303611,
1306480,
},
["Wurfhaken der Lichtschmiede"] = {
1303597,
},
["Translokatornetzwerk der Manaschmiede"] = {
1303600,
},
["Portalbrücken"] = {
1303602,
},
["Rissgleitkristalle"] = {
1303604,
},
["Waren des Technomanten"] = {
1303605,
},
["[DNT] Maintain Summon: Pamphlet Vehicle"] = {
1303628,
1303629,
},
["Salzige Bestleistung"] = {
1303630,
},
["Eierwachstum und Leuchten"] = {
1303668,
},
["Venomous Birthling Cosmetic"] = {
1303675,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Beam: Stake to Boss, Double Beam"] = {
1303718,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Beam: Stake to Stake, Double Beam"] = {
1303723,
},
["[DNT] Venom Snare Channel"] = {
1303725,
},
["Cosmetic Healing Touch Effect (Self)"] = {
1303792,
},
["Cosmetic Healing Touch (Channel)"] = {
1303795,
},
["[DNT] Fire Beam Channel"] = {
1303825,
},
["Schnitzmesser halten"] = {
1303828,
},
["Dreck aufwirbeln"] = {
1303831,
},
["Boden schrubben (mit Bürste + Blasen) (Elf)"] = {
1303850,
},
["[DNT] Frozen Anim Book Read, top only"] = {
1303855,
},
["[DNT] Lamenting Spirit Phasing"] = {
1303919,
},
["[DNT] Ghostly Shader"] = {
1303949,
},
["Wilde Glocke"] = {
1303951,
},
["Aufgebrachte Bindung"] = {
1303955,
},
["[DNT] Green Shader"] = {
1303970,
},
["Flag Fishing Daily Blocker [DNT"] = {
1303993,
},
["Gifttornado"] = {
1303995,
},
["Flag Fishing Daily Blocker + Clear All Quests [DNT]"] = {
1304011,
},
["Garstige Regeneration"] = {
1304498,
1311082,
},
["Gedankenstich"] = {
1304035,
},
["Unaussprechliche Schrecken"] = {
1304044,
1304045,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Stake: Energized FX"] = {
1304074,
},
["Pool Visual Aura"] = {
1304115,
},
["Herstellung"] = {
1304125,
},
["[DNT] Sit + Eat Fish"] = {
1304128,
},
["Lichtkanalisierung"] = {
1304211,
},
["[DNT] Keep Players In Combat"] = {
1304214,
},
["[dnt] gardener loop - spade dig"] = {
1304218,
},
["[DNT] Grid Test Spell"] = {
1304283,
},
["Visuelle Aura: Bösartiger Tumor"] = {
1304329,
},
["Giftschrei"] = {
1304373,
1304374,
},
["Blutlose Zurückweisung"] = {
1304378,
},
["Testphasenübergang Unterbrechung 01 -> Phase 02"] = {
1304385,
},
["[DNT] Reset Totem Interacts Worldstate"] = {
1304476,
},
["[DNT]Serpent Ward Aura"] = {
1304486,
},
["[DNT]Blood Beam"] = {
1304501,
},
["Blöcke erscheinen lassen"] = {
1304621,
1306001,
1307026,
},
["12.1 Delves - Ethereals02 - V04 - Boss: Step Begin"] = {
1304631,
},
["Gerinnend"] = {
1304656,
},
["[DNT] Ancient Foe Slain"] = {
1304739,
},
["Urn Vehicle Visuals [DNT"] = {
1304742,
},
["Side 01"] = {
1304825,
1317236,
},
["Side 02"] = {
1304827,
},
["Sickerndes Stampfen"] = {
1304839,
},
["Spektrale Arena"] = {
1304852,
1306600,
},
["AI Brains - Attack 1H Breakable (DNT)"] = {
1304855,
},
["Spektrale Gladiatoren"] = {
1304856,
},
["Hash'ey-Abtauchen"] = {
1304891,
},
["Erscheinen des Hash'ey"] = {
1304896,
},
["Von der Urne Besitz ergreifen"] = {
1304919,
},
["Follow Leaf Trail (DNT)"] = {
1304958,
},
["Korrosion nutzen"] = {
1305026,
},
["[DNT] Miniboss Door Locked FX"] = {
1305060,
},
["[DNT] Miniboss Door Unlocked FX"] = {
1305062,
},
["Geworfenes Gift"] = {
1305068,
1307365,
},
["Spiritueller Schutz"] = {
1305071,
},
["Spektrale Winde"] = {
1305075,
},
["Faefeuer"] = {
1329030,
},
["Brutmeister"] = {
1305084,
},
["Gewölbelauf"] = {
1305107,
},
["Schleimruf"] = {
1305120,
},
["Strahlend vor Stolz"] = {
1305147,
},
["Salzig"] = {
1305160,
},
["Gewundener Segen"] = {
1305165,
},
["Erdgeschmiedete Schläge"] = {
1305215,
},
["Inspiration der Amani"] = {
1305218,
},
["Tektonische Hiebe"] = {
1305223,
1305225,
},
["Magendreher"] = {
1305224,
1305354,
1305378,
1305380,
},
["[DNT]PTR Spotlight"] = {
1305298,
},
["[DNT]Dummy Despawn Ping"] = {
1305303,
},
["[DNT]Multiple Dummy Aura"] = {
1305326,
},
["[DNT]Place Skull Intro"] = {
1305345,
},
["Geschenk des Giftes"] = {
1305348,
},
["12.1 Delves - TwilightsBlade02 - V02 - Crypt Door: Spawn [FX]"] = {
1305349,
},
["Arathi Kids Target 02"] = {
1305370,
},
["[DNT]Pedestal Stalker Highlight Intro"] = {
1305373,
},
["Happen verschlingen"] = {
1305374,
},
["Verschlungene Stärke"] = {
1305376,
},
["Ätzender Sturm"] = {
1305382,
1305383,
1305385,
1305386,
1305387,
1305404,
1305407,
},
["[DNT]Poison Tornado"] = {
1305406,
},
["[DNT] Create Grant Vine Grip Trigger"] = {
1305423,
},
["Leuchtende Anmut"] = {
1305428,
},
["Giftige Geschwindigkeit"] = {
1305440,
},
["Geisterschwingenfreiflug"] = {
1305613,
},
["Verborgener Todeseffekt"] = {
1305626,
},
["[DNT] Horizontal Jump Charge Vis"] = {
1305632,
},
["[DNT] Vertical Jump Charge Vis"] = {
1305636,
1305676,
},
["[DNT]Defeated Marker"] = {
1305652,
},
["Unterstützungsruf"] = {
1305655,
1305716,
},
["Instabile Giftbeutel"] = {
1305678,
1305710,
1305714,
1305717,
1305720,
},
["Kosmetische Zerstörung"] = {
1305681,
1305685,
},
["[DNT] Transform 12PM_Primitive_Defense_Hammer01"] = {
1305691,
},
["[DNT] Transform 12PH_Opulent_Candelabra02"] = {
1305693,
},
["[DNT] Transform 12BE_BloodElf_Lighting_Candle02"] = {
1305694,
},
["[DNT] Transform 12PH_Folk_Candelabra02"] = {
1305695,
},
["[DNT] Transform 12TR_Amani_Cooking_Pitcher01"] = {
1305696,
},
["Berserkerunterstützung: Teleport V2"] = {
1305707,
},
["Giftplättchen"] = {
1305741,
1305744,
},
["[DNT] Squirrel Charge"] = {
1305750,
1305751,
1305760,
},
["[DNT] Carry Squirrel Aura"] = {
1305780,
1305807,
},
["[DNT] Squirrel Toss"] = {
1305800,
1305809,
},
["[DNT] Squirrel Charge - Pick Up"] = {
1305813,
1305814,
1305815,
},
["[DNT] Force Visible"] = {
1305816,
},
["Blutiger Abstieg"] = {
1305821,
1305825,
},
["Gerinnender Blitz"] = {
1305826,
1305832,
1307614,
},
["Schlangenstampfen"] = {
1305851,
1305852,
},
["[DNT] Roar"] = {
1305885,
1305886,
},
["AI Brain - Gnarldin - NPCs Interact: Initiator Behavior (Hufton)"] = {
1305892,
},
["AI Brain - Gnarldin - NPCs Interact - Ad on Aura: Talk and Talk (Hufton)"] = {
1305899,
},
["[DNT] Set Energy to 80"] = {
1305905,
},
["Flüstern von der Andren Seite"] = {
1305910,
},
["AI Brain - Gnarldin - NPCs Interact - Initiator: Submerge and AI Advert"] = {
1305925,
},
["[DNT] Large Rock Interact [1]"] = {
1305929,
},
["[DNT] Soulcoil FX - Uncoiling"] = {
1305932,
},
["Bluthungrige Brut"] = {
1305933,
},
["[DNT] Large Rock Interact [2]"] = {
1305935,
},
["Banner der Kinder von Ula'tek"] = {
1305961,
},
["[DNT] Out of Combat AreaTrigger Aura"] = {
1305970,
},
["[DNT] Out of Combat Boulder Toss Periodic Aura"] = {
1305971,
},
["Triefende Grundel"] = {
1305972,
1305984,
},
["Kichernder Schädel"] = {
1305973,
1305985,
},
["Grotesker Stör"] = {
1305975,
1305986,
},
["Vieläugige Flunder"] = {
1305976,
1305987,
},
["Nebulöse Leerenkerne"] = {
1305977,
},
["Zweiköpfiger Schnepfenfisch"] = {
1305978,
1305988,
},
["Abscheulicher Seeteufel"] = {
1305979,
1305989,
},
["Zeichen der Drachenschwärme"] = {
1305981,
},
["[DNT] Uncoiling"] = {
1306010,
},
["[DNT] Soul Transfer"] = {
1306012,
},
["test proc spell"] = {
1306018,
},
["[DNT] Pathway Visual"] = {
1306066,
},
["Felsbrocken fallen lassen"] = {
1306071,
1311720,
1311721,
},
["Wilder Flügelschlag"] = {
1306074,
},
["Isolierte Implosion"] = {
1309532,
},
["Fisch suchen"] = {
1306122,
},
["Titel: Getreue(r) des Lichts"] = {
1306123,
1307647,
},
["Ping - Emporstoßen entfernen"] = {
1306130,
},
["AI Brain - Gnarldin, Boar - SpellVisual: EmoteWork w/ Dust Cloud"] = {
1306163,
},
["[DNT] GI Message Cleansing Complete"] = {
1306176,
},
["Ping Ritual Bunny [DNT]"] = {
1306179,
},
["[DNT] Playing"] = {
1306184,
1306188,
1306189,
1306190,
1306191,
},
["Despawn Ritual Bunny Clone [DNT]"] = {
1306187,
},
["Felszertrümmerung"] = {
1306192,
},
["[DNT] Trigger Orweyna VO Encounter Fail"] = {
1306196,
},
["[DNT] Trigger Orweyna VO Player Killed"] = {
1306198,
},
["[DNT] Sounding"] = {
1306215,
1306238,
},
["Gierschlund"] = {
1306226,
1306227,
1306307,
1306330,
},
["Ausstoßender Verfall"] = {
1306233,
1306244,
1306254,
},
["Not USED"] = {
1306236,
},
["[DNT] Find Walkable Pup - Perm"] = {
1306255,
},
["Echo von Azta'rec beschwören"] = {
1306256,
},
["Kulzis Anmut"] = {
1306259,
1306260,
},
["Schwere Schritte"] = {
1306278,
},
["Neue Gifte"] = {
1306290,
},
["[DNT] Pong"] = {
1306296,
},
["[DNT] Doorway"] = {
1306302,
},
["Gefräßig"] = {
1306308,
},
["[DNT] Bone Pile Boundary Trigger"] = {
1306313,
},
["Eier der zentralen Plattform zerstören"] = {
1306334,
},
["[DNT] Talking - Stage 02"] = {
1306343,
},
["Nicht stehen"] = {
1306348,
},
["Denkt nach"] = {
1306360,
},
["Von der Schale Besitz ergreifen"] = {
1306365,
},
["Bowl Vehicle Visuals [DNT"] = {
1306367,
},
["Ausguss"] = {
1306372,
},
["Spill [UNUSED]"] = {
1306377,
},
["Aufkommender Hunger"] = {
1306382,
1306383,
},
["Quest \"Prismatisches Potenzial\" abgeschlossen"] = {
1306427,
},
["[DNT] Ghostly Visage"] = {
1306435,
},
["Von der Fackel Besitz ergreifen"] = {
1306436,
},
["Torch Vehicle Visuals [DNT"] = {
1306439,
},
["[DNT] Talking - Stage 03"] = {
1306479,
},
["[DNT] Talking - Stage 04"] = {
1306481,
},
["Verhexen: Drachenfalke"] = {
1306489,
1306491,
1307029,
},
["Gleve des Amanischmiedemeisters sammeln"] = {
1306496,
},
["Ständer des Amanischmiedemeisters sammeln"] = {
1306497,
},
["Verzauberte Immersangforelle sammeln"] = {
1306500,
},
["Gewundenen Amaniwurfhaken sammeln"] = {
1306501,
},
["Feine Flasche des Kapitäns sammeln"] = {
1306502,
},
["Ätherlichtfeldlampe sammeln"] = {
1306503,
},
["Durchdringenden Amanilapis sammeln"] = {
1306504,
},
["Gespannten Schlangenhautständer sammeln"] = {
1306509,
},
["Präparierten Moby sammeln"] = {
1306510,
},
["Tortollanischen Schulterbeutel sammeln"] = {
1306512,
},
["[DNT] Increase Drumming"] = {
1306548,
},
["[DNT] Er'inye Quest Complete"] = {
1306552,
1306577,
},
["[DNT] Trigger Liadrin VO Ssscavenging"] = {
1306602,
},
["[DNT] Trigger Liadrin VO Fetid Roar"] = {
1306606,
},
["[DNT] Trigger Liadrin VO Regurgitate"] = {
1306612,
},
["[DNT] Trigger Liadrin VO Triple Shot"] = {
1306614,
},
["[DNT] Trigger Liadrin VO Encounter Failure"] = {
1306615,
},
["[DNT] Trigger Liadrin VO Encounter Success"] = {
1306616,
},
["[DNT] Trigger Liadrin VO Aggro"] = {
1306617,
},
["[DNT] Trigger Liadrin VO Player Killed"] = {
1306621,
},
["Perfektionierte Guillotine"] = {
1306624,
},
["Lila Behausungsfarbstoff"] = {
1306629,
},
["Giftverfluchtes Fragment"] = {
1306630,
},
["12.1 Ulatek - L01 - Ground Pearl - Aura"] = {
1306633,
},
["Schwarzer Behausungsfarbstoff"] = {
1306642,
},
["Schlange besiegt"] = {
1306643,
},
["[DNT]Zul'jan Transform"] = {
1306649,
},
["Naj'kulas Amulett"] = {
1306655,
},
["[DNT] Boss 2 Trash Event Boss Invisible Cosmetic"] = {
1306658,
},
["[DNT] Boss 2 Trash Event Count Defeated Snakes"] = {
1306659,
},
["Spinning Weapon VFX"] = {
1306670,
1306671,
},
["Wellenrufen"] = {
1306673,
1306674,
1309613,
},
["Stampfdetektor"] = {
1306688,
1310034,
1311983,
},
["Tortollanisches Geschäftsbuch"] = {
1306716,
},
["[DNT]Mor'zahi Possession"] = {
1306741,
1306745,
},
["Heimtückisches Totem"] = {
1306746,
1306818,
1306819,
1306820,
},
["[DNT]Iku Transform"] = {
1306747,
},
["[DNT]Cover Despawn"] = {
1306748,
1306752,
},
["[DNT] Increase Max Health"] = {
1306766,
1308849,
},
["Gelegeportal"] = {
1306774,
},
["Sprungansturm zu Punkt"] = {
1306782,
},
["[DNT]Beams To Coffins"] = {
1306791,
},
["Blauer Behausungsfarbstoff"] = {
1306796,
},
["Brauner Behausungsfarbstoff"] = {
1306797,
},
["Grüner Behausungsfarbstoff"] = {
1306799,
},
["Orangener Behausungsfarbstoff"] = {
1306801,
},
["Roter Behausungsfarbstoff"] = {
1306802,
},
["Weißer Behausungsfarbstoff"] = {
1306803,
},
["Gelber Behausungsfarbstoff"] = {
1306804,
},
["Halazzis Siegel"] = {
1306805,
1313741,
},
["Nalorakks Siegel"] = {
1306806,
1313739,
},
["[DNT] Punch Tree"] = {
1306807,
},
["Jan'alais Siegel"] = {
1306808,
1313724,
},
["[DNT]Mummy Spawning"] = {
1306809,
},
["Erholung der Winde"] = {
1306823,
},
["Hervorbrechende Explosion"] = {
1306830,
1306831,
},
["Instabile Leerenenergie"] = {
1306843,
},
["Muschelhetzer"] = {
1306848,
1306849,
1306850,
1306851,
},
["Trank der giftigen Rückkehr"] = {
1306865,
},
["Befall der Leere"] = {
1306869,
1307016,
},
["Zerfledderte tortollanische Schriftrolle"] = {
1306870,
},
["[DNT]Player leave combat trigger"] = {
1306874,
},
["[DNT] Circle Aura"] = {
1306882,
},
["[DNT]Zul'jan Ritual"] = {
1306883,
},
["[DNT]Amani Sacrifice"] = {
1306884,
1306885,
},
["Goldhain"] = {
1306886,
},
["[DNT]Zul'jan Sacrifice Nova"] = {
1306887,
},
["Phase 2 Ende"] = {
1306904,
},
["Unterstadt"] = {
1306910,
1322545,
1322546,
},
["[DNT] Afflicted Soul Push Loot"] = {
1306917,
},
["[DNT] Tormented Soul Push Loot"] = {
1306918,
},
["[DNT] Drum Sound"] = {
1306921,
},
["[DNT] Earth Empower Beam to Shaman"] = {
1306986,
},
["Dunkles Beschwören"] = {
1306990,
},
["[DNT] Summon Secret Souvenir 26"] = {
1306995,
},
["Kleiner Fisch"] = {
1306999,
1307046,
},
["SCHWÄRME!"] = {
1307010,
},
["[DNT] Masked"] = {
1307012,
},
["Elite-Aqir"] = {
1307015,
},
["Netzweber"] = {
1307017,
},
["[DNT]Orweyna Transform"] = {
1307034,
},
["Geistergeburtseffekte"] = {
1307041,
},
["[DNT] Melee Damage Down"] = {
1307064,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman, Long Ramp, Right: Periodic"] = {
1307069,
},
["Waffen plündern"] = {
1307085,
},
["Groß werden"] = {
1307087,
1307092,
},
["Gewicht der Gier"] = {
1307091,
},
["[DNT] Stir Pot"] = {
1307094,
},
["Zerschmetternde Himmel"] = {
1307102,
1307108,
1307142,
1307150,
},
["Granatenwurf"] = {
1307121,
1307126,
1307137,
1309741,
},
["Kobras beschwören"] = {
1307122,
1307147,
},
["Eifer des Raubtiers"] = {
1307141,
},
["Jeytha Dummy 02 (DNT)"] = {
1307149,
},
["Labyrinth Seamless Transfer Screen Effect (DNT)"] = {
1307158,
},
["Gewichtige Texte"] = {
1307164,
},
["Fangzahnfächer"] = {
1307169,
1307280,
},
["[DNT] Candle"] = {
1307219,
1307651,
},
["Cosmetic Holy Healing Touch Effect (Self)"] = {
1307249,
},
["Vergeltender Schlag"] = {
1307281,
},
["Leyserstrahl"] = {
1307422,
},
["Trigger Jeytha 02"] = {
1307355,
},
["MACHT ES WEG!"] = {
1307357,
},
["Schreit einfach"] = {
1307360,
},
["Raubtierinstinkte"] = {
1307361,
},
["Netzweben"] = {
1307368,
},
["Leck"] = {
1307374,
1307378,
1307380,
1307381,
},
["[DNT] Ignited"] = {
1307377,
},
["Fackel anzünden"] = {
1307379,
},
["Warteschlange für Das Herz von Ula'tek"] = {
1307382,
},
["Brüten"] = {
1307407,
1307412,
},
["[DNT] Taplist Participant Ping"] = {
1307413,
},
["[DNT] Nearby Players are Active"] = {
1307414,
1307415,
},
["Vollständig bezahlt"] = {
1307424,
},
["[DNT] Fare Paid - Hub"] = {
1307429,
},
["Hitziger Ansturm"] = {
1307438,
1307539,
1307542,
1307550,
1312370,
1312371,
1312372,
1312374,
},
["Militante Phalanx"] = {
1307440,
1308807,
1320422,
1320468,
1320886,
},
["Hymne der Unverwüstlichen"] = {
1307522,
1307525,
1307528,
},
["[DNT] Fare Paid - East"] = {
1307456,
},
["Erfolg aktivieren"] = {
1307458,
},
["[DNT] Fare Paid - Center"] = {
1307459,
},
["Kristallglas |A:Professions-ChatIcon-Quality-12-Tier2:20:20|a aufbereiten"] = {
1307462,
},
["Dämmerschleierstein |A:Professions-ChatIcon-Quality-12-Tier2:20:20|a aufbereiten"] = {
1307466,
},
["[DNT] Amani Windcaller Crouching"] = {
1307472,
},
["[DNT] Spiritwalk Cosmetic Ping"] = {
1307477,
},
["12.1.5 Labyrinth - Breakable - Ice Wall - ZGS"] = {
1307495,
},
["Herausschneiden"] = {
1307498,
},
["Eiswall brechen"] = {
1307533,
},
["12.1 Delves - TwilightsBlade01 - V04 - Boss: Spawn [FX]"] = {
1307534,
},
["Brennende Maske"] = {
1307545,
},
["Geisterstöße"] = {
1307557,
1307563,
1307588,
1307595,
1307596,
},
["[DNT] Convert Water to Corruption"] = {
1307559,
},
["Seelenwinderbarriere"] = {
1307650,
},
["Sengende Spucke"] = {
1307603,
},
["Zuckende Eier"] = {
1307633,
},
["[DNT]Kings' Rest Teleport To Entrance"] = {
1307634,
},
["Harmlos"] = {
1307636,
},
["Einfluss der Nemesis"] = {
1307638,
},
["Störender Einfluss"] = {
1307643,
1309811,
},
["(DNT) Vaults of Atal'Utek"] = {
1307645,
},
["Klinge der Matriarchin der Blutritter"] = {
1307646,
},
["[DNT]Check encounter"] = {
1307648,
},
["AI Brain - Ula'tek, T3 - Spell Visual: Sleep"] = {
1307681,
},
["Skeleton Pirate Name Override [DNT]"] = {
1307682,
1307683,
1307684,
1307685,
1307686,
1307687,
},
["12.1 Delves - TwilightsBlade01 - V04 - Oddball Ingredient, Fish: Summon"] = {
1307688,
},
["12.1 Delves - TwilightsBlade01 - V04 - Oddball Ingredient, Banana: Summon"] = {
1307691,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Throw Ingredient, Banana"] = {
1307692,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Throw Ingredient, Fish"] = {
1307695,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Missile, Fish"] = {
1307705,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Missile, Banana"] = {
1307706,
},
["[DNT] Play Music"] = {
1307744,
1308015,
1308016,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Missile, Poison"] = {
1307756,
},
["Ausbildungsgelände der Arena"] = {
1307766,
},
["Push Actionset - Send Event [DNT"] = {
1307769,
},
["Holster der scharfen Axt"] = {
1307775,
1307776,
},
["[DNT] Invisible Relocate"] = {
1307777,
1307783,
},
["Dunkle Übertragung"] = {
1307795,
},
["Jeytha Dummy 03 (DNT)"] = {
1307821,
},
["Giftige Jagd"] = {
1307823,
},
["Überfließende Flüchtigkeit"] = {
1307833,
},
["Jeytha Dummy 04 (DNT)"] = {
1307844,
},
["Weltquests der Gewundenen Insel"] = {
1307877,
},
["Ritualfehler"] = {
1307878,
},
["Tortollan Endeavor [DNT]"] = {
1307884,
},
["Kobold Endeavor [DNT]"] = {
1307886,
},
["[DNT] Uncoiling Energy - Rite Controller"] = {
1307898,
},
["Giftverfluchter kritischer Trefferwert"] = {
1317036,
},
["Stoffmurloc"] = {
1307929,
},
["Stoffmurloc weitergeben"] = {
1307930,
1307932,
},
["Erfreut"] = {
1307934,
},
["[DNT] Check Cultists"] = {
1307935,
},
["[DNT] Missed"] = {
1307937,
},
["[DNT] Cosmetic FX"] = {
1307938,
},
["Abdumatis Belobigung"] = {
1308010,
},
["Glatter und glitschiger Gralstein"] = {
1308012,
},
["25-Kilo-Mitternachtslachs"] = {
1308013,
},
["Verrottende Leerenflosse"] = {
1308014,
},
["Massenreife"] = {
1308038,
},
["[DNT] Cursed Curios - Scenario Entry - Scourge"] = {
1308062,
},
["Geballter Stoß"] = {
1308064,
1308078,
1320438,
},
["Jeytha Dummy 05 (DNT)"] = {
1308072,
},
["[DNT] Cursed Curios - Scenario Entry - Void"] = {
1308073,
},
["Jeytha Dummy 06 (DNT)"] = {
1308077,
},
["Gräber der Aqir"] = {
1308083,
},
["Summon Affixes (DNT)"] = {
1308086,
},
["Zorn des Wächtergeists"] = {
1308479,
},
["[DNT] Cursed Curios - Scenario Entry - Nerubian"] = {
1308112,
},
["Repeatable Treasure - Cover Spell [DNT"] = {
1308115,
},
["[DNT] Screen Effect - Nerubians"] = {
1308119,
},
["Affix-Bestimmer"] = {
1308126,
},
["Test Fire Dest Cone"] = {
1308134,
},
["Test Fire Target Cone"] = {
1308135,
},
["Eingesponnene Feinde"] = {
1308139,
},
["Jeytha Dummy 07 (DNT)"] = {
1308150,
},
["Traummedium"] = {
1308176,
},
["[DNT] Cursed Curios - Scenario Entry - Dragonkin"] = {
1308260,
},
["(DNT)"] = {
1308262,
},
["[DNT] Cursed Curios - Scenario Entry - Old Gods"] = {
1308274,
},
["12.1 Delves - Fungarians03 - V04 - Burrows: Criteria Credit Backup, A"] = {
1308305,
},
["12.1 Delves - Fungarians03 - V04 - Burrows: Criteria Credit Backup, B"] = {
1308306,
},
["12.1 Delves - Fungarians03 - V04 - Burrows: Criteria Credit Backup, C"] = {
1308307,
},
["12.1 Delves - Fungarians03 - V04 - Burrows: Criteria Credit Backup, D"] = {
1308308,
},
["Vergeltende Bosheit"] = {
1308311,
1308321,
},
["Ping Reset to Trapped Spirits on Boss Despawn [DNT]"] = {
1308312,
},
["Ping Reset to Trapped Thaze'ala on Boss Despawn [DNT]"] = {
1308313,
},
["Ping Reset to Dead Phase 1 Boss on Phase 2 Boss Despawn [DNT]"] = {
1308314,
},
["12.1 Delves - Fungarians03 - V04 - Burrows: Criteria Credit Backup, Event"] = {
1308315,
},
["12.1 Delves - Fungarians03 - V04 - Burrows: Criteria Credit Backup, Periodic"] = {
1308316,
},
["[DNT] Destroy Water and Corruption"] = {
1308322,
},
["12.1 Delves - Fungarians03 - V04 - Altar, Dupe: Area Trigger, Periodic > Targeting > Missile"] = {
1308331,
},
["[DNT] Holiday - Outfit"] = {
1308347,
},
["Die Brut aufwecken"] = {
1308355,
},
["Blutbischof"] = {
1308368,
1322480,
1329151,
},
["Phasenverlorener Raketenrucksack des Rostbolzens"] = {
1308395,
},
["Jetpack (With Flames - Cast From Vehicle)"] = {
1308407,
},
["Abbrechen: Jetpack"] = {
1308408,
},
["[DNT]Zul'jan Jump Charge"] = {
1308428,
1308431,
1308436,
},
["Ausbildungsgeländequest"] = {
1308434,
1308654,
},
["Empfänger"] = {
1308448,
1308653,
},
["12.1 Delves - All - Fungal Pharmacon, Spawner: Missile"] = {
1308498,
},
["[DNT] Amani Exile's Words"] = {
1308500,
},
["[DNT] Worn Tablet"] = {
1308501,
},
["[DNT] Abandoned Tablet"] = {
1308502,
},
["[DNT] Message in a Bottle"] = {
1308504,
},
["[DNT] Oily Black Stone"] = {
1308505,
},
["[DNT] Forum Rules"] = {
1308506,
},
["[DNT] Survival Journals"] = {
1308507,
},
["[DNT] Zandalari Logbook"] = {
1308508,
},
["[DNT] Profaned Plaque"] = {
1308509,
},
["Wilder Wächtergeist"] = {
1308522,
},
["[DNT] Ral'kala Treasure Table Push"] = {
1308525,
},
["Ausgestoßener Fluch"] = {
1308538,
1308549,
},
["[DNT] Push Action Set Check"] = {
1308541,
1308545,
},
["Die Grube des Gemetzels"] = {
1308544,
},
["[DNT] Normal + Hard Unlock"] = {
1308554,
},
["Schattensplitterbruchstück"] = {
1308745,
},
["Anim Replace - State_Ready1H"] = {
1308575,
},
["[DNT] Boss 2 Trash Creatures Stop Fighting WS"] = {
1308579,
},
["Entschlungener Zorn"] = {
1308583,
1308711,
},
["Trank des flüssigen Untodes"] = {
1308590,
1308594,
},
["Schadensverringerung des Weltbosses"] = {
1308596,
1308726,
},
["Ein uralter Frost"] = {
1308598,
},
["[DNT] Eat Heart"] = {
1308606,
},
["Juwelen erscheinen lassen"] = {
1308613,
},
["Wärme von Jan'alai"] = {
1308662,
},
["Finsternisfragment"] = {
1308671,
1308672,
1308673,
1314849,
},
["Gut ausgeruht"] = {
1308719,
},
["Ansturm des Wurzelzorns"] = {
1308737,
1308747,
},
["Schlachtzugsbossimmunität - Immunitätsreinigungseffekt"] = {
1308723,
},
["Bedroht"] = {
1308724,
},
["Fluch ausstoßen"] = {
1308755,
},
["[DNT] Set Weekly Bit"] = {
1308759,
},
["[DNT]Zul'jan RP Completed Checker"] = {
1308774,
},
["[DNT] Scenario Entry Credit"] = {
1308776,
},
["[DNT] Scenario Entry Credit Aura"] = {
1308780,
},
["[DNT]Nek'zali Spawn Checker"] = {
1308783,
1308787,
},
["[DNT] Corruption Cancellation - Cover"] = {
1308795,
},
["Feuriger Hexmaskenfamiliar"] = {
1308804,
},
["Feurigen Hexmaskenfamiliar beschwören"] = {
1308805,
},
["Überanstrengt"] = {
1308827,
},
["[DNT]Tortollans Spawn Checker"] = {
1308840,
},
["Exit Ghost Vehicle - Aura Check Cover Spell [DNT]"] = {
1308848,
},
["Blutregen lässt nach"] = {
1308871,
},
["Nulltor"] = {
1308872,
1308873,
1308878,
1308879,
},
["Nullsplitter"] = {
1308880,
},
["[DNT] Death Teleport Checker"] = {
1308925,
},
["[DNT] Death Teleport - 1"] = {
1308926,
},
["Open Index of Anguish (DNT)"] = {
1308928,
},
["[DNT] Death Teleport - 2"] = {
1308932,
},
["[DNT] Decor Proxy"] = {
1308941,
},
["[DNT] Heart Beam"] = {
1308948,
1308950,
1308954,
},
["Gefrorener Hexmaskenfamiliar"] = {
1308967,
1309122,
},
["Donnernder Hexmaskenfamiliar"] = {
1308968,
},
["Donnernden Hexmaskenfamiliar beschwören"] = {
1308972,
},
["Gefrorenen Hexmaskenfamiliar beschwören"] = {
1308981,
1309121,
},
["Eisige Winde von Atal'Utek"] = {
1308984,
},
["Unentrinnbarer Griff"] = {
1309006,
1309008,
},
["Lockender Schleim"] = {
1309022,
},
["Reinigungsunterbrechung"] = {
1309065,
},
["[DNT] Cursed Curios - Get Status"] = {
1309084,
},
["[DNT] Cursed Sarcophagus Aura"] = {
1309087,
},
["[DNT] Curse Energy Deposit"] = {
1309095,
1309096,
},
["[DNT] Corruption Cancellation - 5"] = {
1309126,
},
["[DNT] Corruption Cancellation - 15"] = {
1309129,
},
["[DNT]Hidden Amani Spirit"] = {
1309130,
},
["[DNT] Corruption Cancellation - 25"] = {
1309131,
},
["[DNT] Corruption Cancellation - 35"] = {
1309132,
},
["[DNT] Corruption Cancellation - 45"] = {
1309133,
},
["[DNT] Corruption Cancellation - 55"] = {
1309134,
},
["[DNT] Corruption Cancellation - 65"] = {
1309136,
},
["[DNT] Corruption Cancellation - 75"] = {
1309137,
},
["Quest Generic - CoreFX Utility Stand Here - Quest Area Trigger [DNT]"] = {
1309138,
},
["Giftige Juweliersfassung"] = {
1309156,
1309157,
1309160,
},
["[DNT] God Ray"] = {
1309155,
},
["Hinweis"] = {
1309167,
},
["[DNT] Cursed Energy Deposited"] = {
1309173,
},
["Ätzende Ausscheidung"] = {
1309174,
1309211,
1309218,
},
["Virulente Zyste"] = {
1309255,
},
["Schmetterbeben"] = {
1309260,
1309264,
},
["Aufsteigender Giftstein"] = {
1309282,
},
["Schutz des Kommandanten"] = {
1309284,
1309285,
1318214,
1318215,
1318218,
},
["Aufsteigend giftgeschmiedet"] = {
1309290,
1309291,
1309292,
},
["[DNT] Disable Culture Interacts"] = {
1309294,
},
["[DNT]Su'mekaya Comforted"] = {
1309299,
},
["[DNT] 12.1 Raid - Sound Squisher"] = {
1309306,
},
["[DNT]Rah'ven Comforted"] = {
1309307,
},
["[DNT]Babooi'jin Comforted"] = {
1309308,
},
["[DNT]Vola'ni Comforted"] = {
1309311,
},
["Umkehramulett"] = {
1309312,
},
["[DNT]Momo'jin Comforted"] = {
1309313,
},
["[DNT]Haka'li Comforted"] = {
1309314,
},
["[DNT]Jino'ka Comforted"] = {
1309316,
},
["[DNT]Kora'man Comforted"] = {
1309317,
},
["Schwarmsturm"] = {
1309352,
1309361,
1309367,
},
["[DNT]B'faloh Comforted"] = {
1309362,
},
["[DNT] Portal Part 1"] = {
1309363,
},
["[DNT] Portal Part 2"] = {
1309370,
},
["[DNT] Portal Part 3"] = {
1309372,
},
["[DNT] Candle 2. Blue Flame"] = {
1309384,
},
["[DNT] Brewfest Serving Platter"] = {
1309386,
},
["Würgeschlange"] = {
1309387,
},
["Tortollan Glasses [DNT]"] = {
1309392,
},
["Pirate Crew (Bandana, Blue) [DNT]"] = {
1309393,
},
["Tortollan Eyepatch [DNT]"] = {
1309396,
},
["Labyrinthreise - Erfahrung"] = {
1309409,
},
["[DNT] Torch 2. Blue Flame"] = {
1309411,
},
["[DNT] Reverse Frog Missile"] = {
1309417,
},
["[DNT] Frog Storm"] = {
1309419,
1309650,
},
["[DNT] Plinth 2. Blue Flame"] = {
1309424,
},
["[DNT] Use Charm Indicator"] = {
1309427,
},
["[DNT] Miniboss Totem Check For Achievement Aura"] = {
1309433,
},
["Nightmare I [DNT]"] = {
1309444,
},
["Hard I [DNT]"] = {
1309447,
},
["Nightmare II [DNT]"] = {
1309448,
},
["Hard II [DNT]"] = {
1309449,
},
["Nightmare III [DNT]"] = {
1309453,
},
["Hard III [DNT]"] = {
1309456,
},
["[DNT] Naga Boss - Entrance Spell 01 - Jump"] = {
1309458,
},
["Aufsteigende Giftsteine"] = {
1309508,
},
["[DNT] Naga Boss - Entrance Spell 01 - Landing"] = {
1309510,
},
["[DNT] Naga Boss - Entrance Spell 02"] = {
1309516,
},
["Seltsam"] = {
1309519,
},
["[DNT] Devolving"] = {
1309537,
1309538,
1313161,
},
["[DNT] Naga Boss - Entrance Spell 03"] = {
1309542,
1309543,
},
["[DNT] Null Space Entry"] = {
1309560,
1309561,
},
["Nach Spielern suchen - 100 Meter"] = {
1309566,
1309571,
},
["[DNT] Necro Beam Sky Pillar"] = {
1309626,
},
["Fischsäuberung"] = {
1309656,
},
["Beschwört drohenden Mutagenitor - Nur Sound"] = {
1309707,
},
["[DNT] Binding Snare"] = {
1309716,
},
["Virulente Mutation"] = {
1309738,
1309742,
1310544,
1310554,
1310555,
1312487,
1312496,
1312565,
},
["[DNT] Speach Blocker"] = {
1309743,
},
["Niederknien und Fackel halten"] = {
1309750,
},
["Mutagenes Gift"] = {
1309758,
1309953,
1309956,
1309959,
1310498,
},
["Verstörende Überreste"] = {
1309802,
1310094,
1310095,
},
["Ping Commander [DNT]"] = {
1309815,
},
["Push Loot - Corrosive Coin [DNT]"] = {
1309817,
},
["Blessed Victory [DNT]"] = {
1309825,
},
["Geweihter Sieg"] = {
1309826,
},
["Souvenirunterstützung"] = {
1309839,
},
["Tödlicher Bolzen"] = {
1309845,
1315058,
},
["Ping Er'inye [DNT]"] = {
1309859,
},
["Das Ende abwenden"] = {
1309963,
},
["Ritualreagenz"] = {
1309910,
},
["Starvation Effigy FX"] = {
1309911,
},
["[DNT] Tokens"] = {
1309912,
},
["<DNT> Enter Follower Dungeon - Altar of Fangs"] = {
1309915,
},
["[DNT] [NYI] Consecutive Bounce Count"] = {
1309920,
},
["[DNT] Fungal Missile"] = {
1309921,
1309922,
},
["Guillotiniert"] = {
1309940,
1309944,
},
["[DNT] MawPowerTest"] = {
1309954,
},
["Wachsflecken beseitigen"] = {
1309960,
},
["Wachs entfernen"] = {
1309961,
},
["[DNT] Ping Wax Sculptor: Cool Rock [cost: 1]"] = {
1309966,
},
["[DNT] Ping Wax Sculptor: Boot [cost: 1]"] = {
1309968,
},
["[DNT] Ping Wax Sculptor: Cooler Rock [cost: 1]"] = {
1309971,
},
["[DNT] Ping Wax Sculptor: Cheese [cost: 1]"] = {
1309972,
},
["[DNT] Ping Wax Sculptor: Goblet [cost: 1]"] = {
1309974,
},
["[DNT] Spirit Cosmetic"] = {
1309977,
1310223,
},
["Knochen stören"] = {
1309983,
},
["Mutierendes Elixier"] = {
1310271,
},
["[DNT]Sarcophagus Room Door Open"] = {
1310016,
},
["Verdrehter Fluch"] = {
1310017,
},
["Irrsinnige Verfolgung"] = {
1310019,
},
["[DNT]Assign Left Doors With Entry String ID"] = {
1310024,
},
["Reliktbruch"] = {
1310028,
1310031,
},
["Teleportieren (bei Kampf verlassen)"] = {
1310035,
1310036,
1310037,
1310634,
},
["Teleportieren (bei erfolgreicher Begegnung)"] = {
1310038,
1310039,
1310040,
},
["[DNT] Necro Fade"] = {
1310065,
},
["Gelabt"] = {
1310096,
},
["Daakajin Health Trigger"] = {
1310108,
},
["Nördliches Amani-Bollwerk"] = {
1310125,
},
["Verfolgungsleuchtfeuer"] = {
1310127,
1310130,
},
["[DNT] Book Channel"] = {
1310135,
},
["Östlicher Amani-Außenposten"] = {
1310136,
},
["[DNT] Cutscene Viewed"] = {
1310145,
},
["[DNT] Flightmaster Interact"] = {
1310172,
1310174,
1310175,
1310176,
1310177,
1310178,
},
["[DNT] Spirit Walk Cover"] = {
1310217,
},
["Altar der Korrosion"] = {
1310218,
},
["[DNT] Check Cursed Status"] = {
1310220,
},
["[DNT] Warm Hands"] = {
1310231,
},
["[DNT] Zul'jan Mod Scale"] = {
1310235,
},
["[DNT] Zul'jan Remove Mod Scale"] = {
1310237,
},
["Verwandlung: Ruhestein der Schwarmbrut"] = {
1310241,
},
["[DNT] Read Book, Standing"] = {
1310246,
},
["Schnelles Zufrieren"] = {
1310248,
},
["Unvollendete Mixtur"] = {
1310259,
},
["[DNT] Herald Boss - Player Effects"] = {
1310273,
},
["[DNT] Herald Boss - Entrance Spell 01 - Boss Cast"] = {
1310279,
},
["[DNT] Herald Boss - Entrance Spell 02 - Boss Void Visual"] = {
1310298,
},
["Die Kammern von Atal'Utek"] = {
1310359,
},
["Blutschuld"] = {
1310372,
},
["Wiederholbare Quests"] = {
1310375,
},
["[DNT] 12.1 - Housing - Endeavor - The Ringing Deeps - Teleport (REM)"] = {
1310379,
1313457,
1313458,
1313464,
1313465,
},
["Tentakel des verderbten Schreckens"] = {
1310830,
},
["[DNT] Cleaning Supplies Acquired"] = {
1310419,
},
["Auf Freundlich stellen"] = {
1310432,
},
["Vantusrune: Nymrissa Wellenrufer"] = {
1310437,
1310439,
},
["Spirit Burst [DNT]"] = {
1310464,
},
["[DNT] Channel Necromancy"] = {
1310465,
},
["Geringes Licht von Jan'alai"] = {
1310471,
},
["[DNT] Enervating Chill Blocker"] = {
1310472,
},
["[DNT] Fear the Light"] = {
1310475,
},
["Kampf mit Mannoroth zurücksetzen"] = {
1310545,
},
["Ruf des Skardyn"] = {
1310549,
},
["[DNT] Cancel Eligible for Storytime"] = {
1310618,
},
["Send Event - Boon Missile"] = {
1310626,
},
["[DNT] Icy Ghost Aura"] = {
1310635,
},
["Ausbildungsgelände"] = {
1310637,
},
["[DNT] Spawn In Ice Block"] = {
1310664,
},
["Blut vorbereiten"] = {
1310665,
},
["Feuer vorbereiten"] = {
1310670,
},
["Schatten vorbereiten"] = {
1310672,
},
["Eisiger Dienst"] = {
1310674,
1310682,
1310688,
},
["[DNT] Herald Boss - Entrance Spell 03 - Boss Essence Visual"] = {
1310685,
},
["Köcher von Spähertrupp Sieben"] = {
1310689,
},
["Bösartiges Echo"] = {
1310732,
1310733,
1310734,
},
["[DNT]Bronze Affix Block Marker"] = {
1310743,
},
["[DNT] Arrow Renderer"] = {
1310749,
},
["[DNT] Arrow"] = {
1310750,
},
["Heftige Schläge"] = {
1310754,
1310755,
},
["Hebt Jan'alais Träne auf"] = {
1310768,
},
["Trägt eine Träne von Jan'alai"] = {
1310771,
1327707,
},
["Sturmwut"] = {
1310784,
},
["Knusprige Vorspeise"] = {
1310824,
1310825,
},
["[DNT] Corrosive UI Test"] = {
1310896,
},
["Prächtige Suppe"] = {
1310952,
1310955,
},
["Schmackhafter Klumpen"] = {
1310956,
1310957,
},
["Abgeschlossene Quest - Giftstein freischalten"] = {
1310970,
},
["[DNT] AI - Advert - Aura - Start Chase"] = {
1310972,
},
["Wackeldessert"] = {
1310977,
1310978,
},
["Bärenloa-Maske"] = {
1311005,
},
["Luchsloa-Maske"] = {
1311006,
},
["Drachenfalkenloa-Maske"] = {
1311008,
},
["[DNT] Toss Ball"] = {
1311009,
},
["[DNT] Herald Boss - Entrance Spell 06 - Boss Landing Jump"] = {
1311013,
},
["[DNT] Herald Boss - Entrance Spell 06 - Boss Landing Finish"] = {
1311016,
},
["Verfluchtes Angeln"] = {
1311030,
},
["[DNT] Malacrass Mask"] = {
1311036,
},
["Von Hoji Besitz ergreifen"] = {
1311066,
1311078,
},
["[DNT] I dropped you"] = {
1311076,
},
["Scharfer Nagel"] = {
1311136,
},
["[DNT] I dropped you 2.0"] = {
1311188,
},
["[DNT] Energy To Zero"] = {
1311538,
},
["Zul'jan"] = {
1311566,
},
["[DNT] Credit Visual Cover"] = {
1311577,
},
["[DNT] Credit Visual"] = {
1311578,
},
["[DNT] AI Controller"] = {
1311636,
},
["Strömende Woge"] = {
1311644,
},
["Tiefenaltar beschwören"] = {
1311713,
},
["Kugel der Unterbrechung"] = {
1311726,
},
["Hände abstauben"] = {
1311761,
},
["Fluch der Zusammenarbeit"] = {
1311795,
1311798,
1311800,
},
["Maskenverbindungssteuerung"] = {
1311796,
},
["Kampfmanager"] = {
1311811,
1311813,
1311816,
},
["Ring des Blutes"] = {
1311843,
1311861,
1311867,
1330825,
1330826,
1330827,
},
["Schlächter beleben"] = {
1311846,
},
["[DNT] Birth"] = {
1311856,
1313987,
1313988,
1313989,
1313990,
1314006,
1314008,
1322690,
1322691,
1322692,
1322693,
1322694,
},
["[DNT] THIS IS A TEST"] = {
1311905,
},
["Schlachtzug \"Giftiger Abgrund\" im Geschichtenmodus betreten"] = {
1311939,
},
["[DNT]Targeting CD"] = {
1311959,
},
["Geschichte des ersten Kriegshäuptlings sammeln"] = {
1311972,
},
["[DNT] Exit Vehicle Teleport"] = {
1311990,
1311991,
},
["[DNT] Cancel Staff"] = {
1311993,
1311994,
1311995,
1311996,
},
["Phase 2 abgeschlossen"] = {
1312000,
},
["Zufälliges Verderbnisschuppenei Tunk-Emote"] = {
1312001,
},
["[DNT] Dust-Hands [Marker]"] = {
1312003,
},
["[DNT] Highlight Drop Icon"] = {
1312004,
},
["[DNT] Clear Dust-Hands [Marker]"] = {
1312005,
},
["[DNT] Cancel Force Visible"] = {
1312006,
},
["[DNT] Cancel Carry Auras"] = {
1312014,
},
["[DNT] Shielded by Darkness"] = {
1312023,
},
["Seelenbrüllen"] = {
1312028,
},
["[DNT] Look At"] = {
1312029,
},
["Nekrotische Auflösung in"] = {
1312046,
},
["[DNT] Look At - AIAdvert - Social - Conversation Advertise"] = {
1312058,
},
["Feuerkaskade"] = {
1312068,
1312072,
1312073,
1312076,
1312077,
},
["Erster Übergang"] = {
1312088,
1312094,
},
["[DNT] Wave Event bypass"] = {
1312100,
},
["Farbe der Manaleiste überschreiben - Heilig"] = {
1312135,
},
["[DNT] No More Spells"] = {
1312136,
},
["Explosive Säuren"] = {
1312140,
1312141,
1312142,
},
["Erweckender Schlag"] = {
1312148,
},
["[DNT]Summon Half-Finished Mummy"] = {
1312147,
},
["[DNT] Shovel"] = {
1312239,
},
["[DNT] Lantern"] = {
1312247,
},
["Dummy Cast on Area Trigger Creator"] = {
1312263,
},
["[DNT] Lighting"] = {
1312265,
},
["[DNT] Break Stone"] = {
1312322,
1312323,
},
["[DNT]Hoji Whirlwind"] = {
1312349,
},
["[DNT]Hoji Roll"] = {
1312350,
},
["[DNT]Hoji Confused"] = {
1312351,
},
["[DNT] DEBUG"] = {
1312365,
},
["Göttliche Klingen"] = {
1312383,
},
["Angriffshaltung"] = {
1312389,
},
["Die Kammern läutern"] = {
1312393,
},
["Fehlerhafter Schild"] = {
1312409,
1317213,
1317215,
1317216,
},
["[DNT] Proximity Bubble"] = {
1312415,
},
["Motor überladen"] = {
1312418,
},
["Maskenanhänger"] = {
1312419,
1312422,
},
["[DNT] Shadow Tumor Lockout"] = {
1312421,
},
["Seismische Detonation"] = {
1312481,
1313484,
},
["Ultimative Infusion [PH]"] = {
1312426,
},
["Bereitet Teleport vor"] = {
1312471,
1315411,
},
["[DNT] Teleport - 1a"] = {
1312494,
},
["[DNT] Teleport - 2a"] = {
1312497,
},
["[DNT] Teleport - 2b"] = {
1312498,
},
["[DNT] Teleport - 2c"] = {
1312499,
},
["[DNT] Teleport - 3a"] = {
1312500,
},
["[DNT] Teleport - 3b"] = {
1312501,
},
["[DNT] Teleport - 3c"] = {
1312502,
},
["[DNT] Teleport - 3d"] = {
1312503,
},
["[DNT] Teleport - 3e"] = {
1312504,
},
["[DNT] Wave Aimer"] = {
1312568,
},
["[DNT] Targeted"] = {
1312601,
},
["[DNT] Shadow Door"] = {
1312652,
},
["[DNT] Poison Door"] = {
1312654,
},
["[DNT] Absorb Souls"] = {
1312691,
1312703,
1312708,
1312711,
},
["[DNT] F Off Centaurs"] = {
1312742,
},
["[DNT] VFX Ghost Gas"] = {
1312750,
},
["[DNT] Beacon"] = {
1312831,
},
["[DNT] Use Reagent Indicator"] = {
1312837,
},
["[DNT] Reagent Applied"] = {
1312844,
},
["Seelentor"] = {
1312937,
},
["Schaut Euch an"] = {
1312989,
},
["Fels, visuell"] = {
1313032,
1313485,
},
["[DNT] No Spells After Fight"] = {
1313122,
},
["Dunkle Einheit"] = {
1313123,
1313125,
1313126,
},
["Rückruf zur Vindikaar"] = {
1313124,
},
["[DNT] Venom Channel"] = {
1313132,
1313133,
1313134,
},
["Giftversiegelt"] = {
1313135,
},
["Ula'teks Zeichen"] = {
1313213,
},
["[DNT] Vignette - Anise Bromel"] = {
1313214,
},
["[DNT] Vignette - Katarina Ovinya"] = {
1313215,
},
["[DNT] Cycle Scenario Propping"] = {
1313251,
},
["[DNT] Teach Flightpaths"] = {
1313285,
},
["Gründistelwald"] = {
1313323,
},
["Hain des Nachthofes"] = {
1313325,
},
["Dunkelhafen"] = {
1313326,
1318344,
1318345,
},
["Grauwachts Expedition"] = {
1313327,
},
["Eiseskälte"] = {
1313391,
1313395,
},
["Verdünntes Blut"] = {
1313422,
1314178,
1314273,
},
["[DNT] Fresh Meat Blood Decal"] = {
1313441,
},
["[DNT] Soloability Active"] = {
1313466,
},
["[DNT] VFX Ghost Gas Red"] = {
1313468,
},
["Bohrender Ansturm"] = {
1313492,
1313498,
1313501,
1313581,
1313631,
1313634,
1313637,
1320759,
},
["Holokreuzung der Draenei"] = {
1313520,
},
["Schimmernde Lichtschmiede"] = {
1313521,
},
["Werkbank des Eredath-Handwerkers"] = {
1313522,
},
["Dekorativer lichtgewirkter Ballen"] = {
1313524,
},
["Schimmernder lichtgeschmiedeter Kanister"] = {
1313525,
},
["Hängende Argunitlampe"] = {
1313526,
},
["Lichtgeschmiedetes Rückrufsignal"] = {
1313527,
},
["[DNT] Chop Wood"] = {
1313590,
},
["[DNT] Storyteller Idle"] = {
1313599,
1332147,
1332148,
1332149,
1332210,
},
["[DNT] Begin Storyteller Encounter"] = {
1313600,
},
["[DNT] Bar Sweep"] = {
1313635,
},
["Akil'zons Krallen"] = {
1313759,
1313761,
1319080,
1319081,
},
["Schreckliche Seuche"] = {
1316099,
},
["[DNT] Intro Sequence"] = {
1313780,
},
["Magischer Abfall"] = {
1313800,
},
["Stabilität der Barriere"] = {
1313802,
},
["Barriere entleeren"] = {
1313804,
},
["Tasche des uralten Schlüsselhüters erschaffen"] = {
1313829,
1313830,
},
["Schloss und Schlüssel"] = {
1313845,
},
["Akil'zons Schnelligkeit"] = {
1313937,
},
["[DNT] Sack Hold"] = {
1313869,
},
["[DNT] Storyteller Dissolve"] = {
1313870,
1323576,
},
["[DNT] Carry Book Stack"] = {
1313872,
},
["[DNT] Necromancer Spawn"] = {
1313874,
1313942,
},
["Nalorakks Wildheit"] = {
1313938,
},
["[DNT] Barrel Hold"] = {
1313877,
},
["[DNT] Schreckensblitz"] = {
1313909,
},
["[DNT] set seat 1 - 01 AH"] = {
1313930,
},
["Erschöpfungslinderung"] = {
1313931,
1313934,
},
["[DNT] Check and Set Passenger Type"] = {
1313933,
},
["[DNT] Necromancer Idle"] = {
1313976,
1314388,
},
["[DNT] set seat 1 - 02 Mailbox"] = {
1313999,
},
["[DNT] set seat 1 - 03 Vendor/Repair"] = {
1314000,
},
["[DNT] set seat 1 - 04 Transmog"] = {
1314001,
},
["[DNT] Plague Froth"] = {
1314155,
},
["[DNT] set seat 2 - 01 AH"] = {
1314268,
},
["[DNT] set seat 2 - 02 Mailbox"] = {
1314270,
},
["[DNT] set seat 2 - 03 Vendor/Repair"] = {
1314271,
},
["[DNT] set seat 2 - 04 Transmog"] = {
1314272,
},
["[DNT] Naga - Cosmetic Eating"] = {
1314275,
},
["[DNT] Radiance"] = {
1314276,
1314277,
},
["Zu Asche verbrannt"] = {
1314283,
},
["[DNT] Dissolving"] = {
1314284,
},
["Spirituelle Windleitung"] = {
1314332,
},
["Altes Seil"] = {
1314334,
1314360,
},
["Spirituelle Erdleitung"] = {
1314346,
},
["Spirituelle Nebelleitung"] = {
1314353,
},
["Halazzis Schleier"] = {
1314390,
},
["[DNT] Bar Tend"] = {
1314385,
},
["Falkenschläge"] = {
1315100,
},
["[DNT] Fountain Channeling"] = {
1314518,
1314521,
},
["[DNT] Mod Max Health 99%"] = {
1314595,
},
["[DNT] Look At - AI - Advert - Kid - Social - Conversation Advertise"] = {
1314706,
},
["[DNT] Kid - Conversation Aura"] = {
1314710,
},
["[DNT] Wander"] = {
1314711,
},
["[DNT] Ritual Summon"] = {
1314714,
1314746,
},
["[DNT] Big Shield"] = {
1314740,
},
["Entfesselte Aggression"] = {
1314745,
1314751,
},
["[DNT] Den'Zara Death"] = {
1314757,
},
["Gesegnete Loawaffe"] = {
1314773,
1314812,
1314813,
1314814,
1314815,
1314816,
1314817,
1314818,
1314819,
1314820,
1314821,
},
["Härtendes Gift"] = {
1314837,
},
["[DNT] Teach Taxi Node"] = {
1314843,
},
["Loageistleitungen"] = {
1314910,
},
["Labyrinthkammern"] = {
1314915,
},
["Kindo'jan"] = {
1314916,
1318593,
},
["Blutiger Wutanfall"] = {
1314932,
},
["[DNT] Burrowing Charge Overflow Cosmetics"] = {
1314949,
},
["[DNT] Set Passenger Type Cooldown Seat 1"] = {
1314966,
},
["[DNT] Set Passenger Type Cooldown Seat 2"] = {
1314967,
},
["[DNT] Storyteller Transform"] = {
1314980,
1314981,
1323665,
1323784,
1323834,
1323835,
},
["[DNT] Zzyg'ee"] = {
1315081,
},
["Eisenhaut des Bären"] = {
1315094,
1315096,
},
["Luchsauge"] = {
1315099,
},
["[DNT] Gloombomb"] = {
1315157,
},
["Vom Groll verzehrt"] = {
1315202,
},
["Glyphe \"Flügel der Matriarchin\""] = {
1315210,
},
["Doppelsprung!"] = {
1315219,
},
["Unterbrechbare gegnerische Angriffe"] = {
1315220,
},
["Zaubern per Gedrückthalten"] = {
1315221,
},
["[DNT] Mansion Road - Shrine Storm"] = {
1315262,
},
["Verborgen im Nebel"] = {
1315266,
},
["Chaotische Raserei"] = {
1315278,
1315279,
1315293,
},
["Anima-betriebener Amboss"] = {
1315292,
},
["[DNT] Nightmare Visuals"] = {
1315306,
},
["[DNT] Hold Feed"] = {
1315324,
},
["[DNT] set seat 1 - 00 Empty"] = {
1315329,
},
["[DNT] set seat 2 - 00 Empty"] = {
1315331,
},
["Fae-Mondzweigrolle"] = {
1315335,
},
["Schlurfendes Phantom"] = {
1315374,
},
["[DNT] Ardenweald Screen and Weather Controller Spell - Cast"] = {
1315379,
},
["[DNT] Screen Effect 000"] = {
1315390,
},
["[DNT] Mount"] = {
1315404,
},
["[DNT] Sprite - Talk Loop"] = {
1315407,
},
["[DNT] Drained Vessel"] = {
1315415,
},
["Quest Completed (DNT)"] = {
1315418,
},
["Lagerfeuergrill des Nomaden"] = {
1315426,
},
["[DNT] FlySleep"] = {
1315429,
},
["Überrannt!"] = {
1315430,
1315431,
1315432,
},
["[DNT] Broken Vessel"] = {
1315434,
},
["[DNT] Dancing Vessel"] = {
1315438,
1315441,
1315454,
1328399,
},
["[DNT] Clone Summoner, Ghostly"] = {
1315442,
},
["Rundes Kissen des Nomaden"] = {
1315445,
},
["Geschlossene Vulperaschriftrolle"] = {
1315465,
},
["Stahlschmiede des Nomaden"] = {
1315468,
},
["[DNT] Bomb Crate Ping"] = {
1315470,
},
["[DNT] Submerge - Emerge Loop"] = {
1315472,
},
["[DNT] Crucible - Void Shrine"] = {
1315477,
1315478,
1315724,
},
["Gesprengt!"] = {
1315489,
},
["[DNT] Bomb Crate Lit"] = {
1315499,
},
["[DNT] Clear Cosmetic Auras"] = {
1315522,
},
["Spectral Coils"] = {
1315702,
1315705,
1315706,
},
["[DNT] Crucible - Void Shrine Death"] = {
1315658,
},
["Zah'ran beschwören"] = {
1315704,
},
["Seelenprüfungen"] = {
1315721,
},
["Abklingzeit zum Wechseln des rechten Sitzplatzes"] = {
1315743,
},
["Abklingzeit zum Wechseln des linken Sitzplatzes"] = {
1315745,
},
["Geliebte Plüschpuppe"] = {
1315757,
},
["Spinnensprung - Intro"] = {
1315842,
},
["[DNT] Gnoll - Kicking Loop"] = {
1315860,
},
["<DNT> 12.0.7 Skip"] = {
1315888,
},
["[DNT] Hidden - Void Shrine"] = {
1315945,
1315951,
1316302,
1316309,
},
["Dekret von Shadra"] = {
1315949,
1316401,
1316411,
1316419,
},
["[DNT] Spawn Visuals - Murloc"] = {
1316060,
},
["Erscheinung von Misha"] = {
1316155,
},
["Erscheinung von Grummel"] = {
1316156,
},
["[DNT] CustomSpell02 Shadow Channel"] = {
1316283,
},
["[DNT] 12.1.5 Labyrinth - Door - Loa Seal - Bear - Error"] = {
1316287,
},
["[DNT] 12.1.5 Labyrinth - Door - Loa Seal - Eagle - Error"] = {
1316292,
},
["[DNT] Drust Monster CustomSpell01"] = {
1316293,
},
["[DNT] 12.1.5 Labyrinth - Door - Loa Seal - Lynx - Error"] = {
1316294,
},
["[DNT] 12.1.5 Labyrinth - Door - Loa Seal - DragonHawk - Error"] = {
1316295,
},
["[DNT] Abandon Vehicle and Teleport (AOC)"] = {
1316301,
},
["[DNT] Hidden Void Shrine"] = {
1316304,
},
["Schwebende Lich-Bibliothek"] = {
1316306,
},
["[DNT] Void Corpse"] = {
1316312,
},
["[DNT] Teleport to Lor'themar"] = {
1316321,
},
["Alchemieständer der Venthyr"] = {
1316323,
},
["[DNT] Play Drum"] = {
1316326,
},
["[DNT] Gnoll - Work"] = {
1316340,
},
["Aura der Autorität"] = {
1316390,
},
["Lähmender Frost"] = {
1328989,
},
["Shadras Behutsamkeit"] = {
1316461,
},
["Interaction Test"] = {
1316468,
},
["[DNT] Decomposer Flier Channel"] = {
1316502,
},
["Heiliger Sturm"] = {
1316505,
1316506,
1316507,
1316816,
},
["[DNT] Push Candy"] = {
1316525,
},
["[DNT] NAGA SHRINE - ACTIVATED"] = {
1316538,
1316691,
},
["[DNT] OLD GOD SHRINE - ACTIVATED"] = {
1316539,
1325215,
},
["[DNT] Decomposer Flier Self Channel"] = {
1316546,
},
["[DNT] Dream Visuals"] = {
1316593,
},
["[DNT] Summon Mushroom Pad"] = {
1316628,
1316630,
1316684,
},
["[DNT] Storm Channel"] = {
1316629,
1325203,
},
["[DNT] Knock Up"] = {
1316738,
},
["Stränge des Untergangs"] = {
1316742,
1316747,
1316750,
1316784,
},
["[DNT] Seasworn Ritual"] = {
1316789,
},
["[DNT] 12.1.5 Labyrinth - Door - Final Boss Room - Area Trigger - Error"] = {
1316817,
},
["[DNT] 12.1.5 Labyrinth - Door - Final Boss Room - Area Trigger - Party Memebr - Error"] = {
1316819,
1320830,
},
["Göttliches Stampfen"] = {
1316820,
},
["Welle der Überzeugung"] = {
1316859,
},
["Teleport (On Leave Combat)"] = {
1316834,
1316835,
},
["[DNT] Kill Credit: Potion"] = {
1316845,
},
["[DNT] Idle Aura"] = {
1316856,
},
["[DNT] Area Trigger Visual Tester"] = {
1316874,
},
["[DNT] Blood Rain"] = {
1316944,
},
["[DNT] AreaTrigger Spell"] = {
1316948,
},
["[DNT] Hidden - Void Shrine - Complete (Void Missiles)"] = {
1316983,
},
["[DNT] Hidden - Void Shrine - Complete"] = {
1316987,
},
["Drust - Transform Invisible, Uninteractable on Periodic Trigger (DNT)"] = {
1317014,
},
["[DNT] Hidden - Void Shrine - Complete (Ringing Bell)"] = {
1317267,
1317277,
1318157,
1324910,
},
["[DNT] Puck - Dance"] = {
1317312,
1328269,
1329180,
},
["[DNT] Tales of Valor"] = {
1317325,
},
["[DNT] Outfitter Supplies"] = {
1317326,
1327005,
},
["[DNT] Lost Relic"] = {
1317327,
},
["Verehrte Loawaffe"] = {
1317339,
1317340,
1317342,
1317343,
1317344,
1317345,
1317346,
1317347,
1317348,
1317349,
1317350,
},
["Forschungstafel der Arkanistin"] = {
1317428,
},
["Mythisches Seelenfragment"] = {
1317439,
},
["Pirscherspeer"] = {
1317449,
},
["[DNT] Death Checker"] = {
1317585,
},
["Herzstich"] = {
1317753,
},
["Despotischer Vollstrecker"] = {
1317764,
1328137,
},
["[DNT] Shoot Villager"] = {
1317872,
},
["[DNT] Cower"] = {
1317878,
},
["[DNT] Die"] = {
1317886,
},
["[DNT] Guard - Kul Tiran - Male"] = {
1317891,
},
["Alle meine Minen"] = {
1317917,
1317928,
1317935,
1317937,
1317939,
},
["[DNT] Crier with Scroll"] = {
1317953,
},
["Rechtschaffener Pfad"] = {
1318021,
1320649,
1320881,
1320882,
},
["[DNT] Crusader Kneel"] = {
1318042,
},
["[DNT] Purifier Channel"] = {
1318044,
},
["[DNT] 12.1.5 Labyrinth - Sound Squisher"] = {
1318091,
1318375,
},
["[DNT] Fresh Meat Warning Aura"] = {
1318116,
},
["Der große Bumm-Bumm"] = {
1318122,
},
["[DNT] Void Shrine - On Enter"] = {
1318141,
1318170,
},
["[DNT] Beg - Looping"] = {
1318142,
},
["Donnerstock"] = {
1318149,
},
["[DNT] Kill Commoner"] = {
1318152,
},
["[DNT] ArtMainLoop"] = {
1318156,
},
["[DNT] SkinningLoop"] = {
1318158,
},
["Dunkles Krabbeln"] = {
1318195,
1318197,
},
["[DNT] 12.1.5 Labyrinth - GENERIC - Rewards - Quest - Chamber Completion Tracker"] = {
1318241,
},
["[DNT] Backup Despawn"] = {
1318266,
},
["[DNT] Backup Despawn Check Aura"] = {
1318267,
},
["[DNT] Fall Damage Preventer"] = {
1318291,
},
["Liadrins Segen des Schutzes"] = {
1318298,
},
["[DNT] Gargoyle Loop"] = {
1318354,
},
["[DNT] Ash Vampire Wall Cling"] = {
1318358,
},
["falltürschließen"] = {
1318374,
},
["[DNT] March of the Damned"] = {
1318378,
1318387,
},
["[DNT] Jump Charge Backwards - 8y - Ash Vampire 1. Charge"] = {
1318381,
},
["[DND] In Your Neighborhood During Holiday - Hallow's End"] = {
1318383,
},
["[DNT] Jump Charge Backwards - 8y - Ash Vampire 2. Charge Finish"] = {
1318392,
},
["[DNT] Vampire Channel"] = {
1318399,
},
["Geisterausrüstung erhalten"] = {
1318403,
},
["[DNT] Vampire Hover"] = {
1318405,
},
["Professions Sparks - Zone Aura: Data Cleanup [DNT]"] = {
1318413,
},
["Ich kann das allein (sagenumwoben): Kindo'jan"] = {
1318449,
},
["[DNT] Invis Transform + Stun"] = {
1318451,
},
["[DNT] Jump Charge - Forward - Rat Explosion"] = {
1318452,
},
["Die Arkanistin"] = {
1318454,
1331604,
},
["Der Ausstatter"] = {
1318455,
1331586,
},
["Explosive Restabilisierung"] = {
1318473,
},
["[DNT] Giant Bat Eat"] = {
1318510,
},
["[DNT] Broom Deliveries - Customer"] = {
1318515,
},
["[DNT] Ultimate Controller"] = {
1318519,
1318546,
},
["[DNT] Vampire - Hold Skull"] = {
1318536,
},
["[DNT] Combat Controller"] = {
1318551,
},
["Die Antiquarin"] = {
1318564,
1331608,
},
["Der Schreiber"] = {
1318577,
1331606,
},
["Aegis der Blutritter"] = {
1318606,
},
["Spielercharakter gestorben"] = {
1318717,
},
["[DNT] Start Storyteller Conversation"] = {
1318736,
1318739,
},
["Spawns"] = {
1318749,
1318750,
1318751,
1318752,
},
["Wuchtiger Angriff"] = {
1318796,
},
["[DNT] Wave Event - Ping Spawned Creature"] = {
1318809,
},
["Benutzerdefinierter Spawn - Frosch"] = {
1318812,
1318845,
},
["Schatzraum des Labyrinths"] = {
1318816,
1318821,
1318830,
1319772,
1319790,
1319880,
1320089,
1320599,
1320600,
1320601,
},
["Professions Sparks - Zone Aura: Delete Spark [DNT]"] = {
1318842,
},
["Benutzerdefinierter Spawn - Spinne"] = {
1318853,
1318854,
},
["[DNT] Conversation: Undead Defeated"] = {
1318862,
},
["Schreckensnebel"] = {
1318872,
1318873,
1318874,
1318876,
},
["[DNT] Cosmetic Phase Workers"] = {
1318968,
},
["[DNT] Cosmetic Phase Boss"] = {
1318974,
},
["[DNT] Cancel Cosmetic Worker Aura"] = {
1318988,
},
["[DNT] Ping: Run to Door"] = {
1318997,
},
["Blutfedern"] = {
1319011,
1319015,
1319016,
},
["Hide sword [DNT]"] = {
1319018,
},
["Vogelscheuchen-Pepe"] = {
1319019,
},
["[DNT] Spider - Spray Web"] = {
1319059,
},
["[DNT] Leaving Neighborhood - Alliance"] = {
1319121,
},
["[DNT] Leaving Neighborhood - Horde"] = {
1319122,
},
["mc Labyrinth ScenarioCleanUp"] = {
1319139,
1319141,
},
["Play RTC [DNT]"] = {
1319186,
},
["Dröhnender Vortex"] = {
1319192,
},
["[DNT] OJF - Override Geoset Visibility Test"] = {
1319194,
},
["Vantusrune: Kith'ix"] = {
1319284,
1319286,
},
["Klauen des Imperiums"] = {
1319285,
1319287,
},
["[DNT] Ghost Tank Interact"] = {
1319301,
},
["12.1.0 Acquisition Event - Winds of Mysterious Fortune - Daily Login"] = {
1319312,
},
["[DNT] Toad Sleep"] = {
1319372,
},
["[DNT] Negation"] = {
1319546,
},
["[DNT] Botani Nature Channel"] = {
1319556,
},
["[DNT] Fungarian Submerge"] = {
1319559,
},
["[DNT] Fungal Lasher Submerge"] = {
1319564,
},
["Attrappe: Restaurierter Kastenschlüssel"] = {
1319581,
},
["[DNT] 12.1.5 Labyrinth - Door - Final Boss Room - Kindo'jan Unlock"] = {
1319738,
},
["Seelenfragmente des Labyrinths"] = {
1319741,
},
["[DNT] Mass Death Touch"] = {
1319752,
},
["[DNT] Tortollan Souvenirs Cleanup"] = {
1319865,
},
["Archaischer Amanischlüssel"] = {
1319919,
},
["[DNT] Wave Event - Cam Shake"] = {
1319950,
},
["Nach Tintengrab zurückkehren"] = {
1319976,
1327201,
},
["<REUSE>"] = {
1319978,
},
["[DNT] Reverse Blood Beam"] = {
1320118,
},
["[DNT] Channel Storm"] = {
1320165,
},
["[DNT] Story Mode"] = {
1320233,
},
["[DNT] Conversation: Wrong Door"] = {
1320406,
1320435,
},
["[DNT] Credit: Soul Jar Scenario Complete"] = {
1320414,
},
["[DNT] Credit: Soul Jar Boss Scenario Complete"] = {
1320415,
},
["[DNT] Conversation: Disrupt Vilebranch"] = {
1320423,
},
["[DNT] Conversation: Soul Jars"] = {
1320424,
},
["[DNT] Conversation: Soul Jars Complete"] = {
1320427,
},
["[DNT] Ping: Transition to Spawn"] = {
1320442,
},
["Der Händler"] = {
1320449,
1331605,
},
["Handwerker in Tintengrab"] = {
1320450,
},
["[DNT] Seasworn Lantern"] = {
1320456,
},
["Zielerfassung von Gegnern"] = {
1320481,
},
["Tod und Auferstehung"] = {
1320500,
},
["Erfahrung und Stufenaufstieg"] = {
1320502,
},
["[DNT] Ping: Den'zara Warning"] = {
1320506,
},
["[DNT] Conversation: Examine Effigy"] = {
1320507,
},
["[DNT] Move Target"] = {
1320515,
1320516,
1320517,
1320518,
1320519,
1320520,
1320521,
1320522,
1320524,
1320525,
},
["[DNT] Ultimate Cooldown Controller"] = {
1320539,
1320540,
1320542,
},
["Ultimative Fähigkeit"] = {
1320712,
},
["Drilling Charge [DNT]"] = {
1320740,
},
["Bescheinigung des Amanistamms"] = {
1320744,
},
["Bescheinigung der Hara'ti"] = {
1320745,
},
["Bescheinigung des Hofs in Silbermond"] = {
1320747,
},
["Bescheinigung von Zul'jarras Streitkräften"] = {
1320749,
},
["[DNT] Prelit Visual"] = {
1320767,
},
["[DNT] Murloc Channel"] = {
1320838,
},
["Ghostly Spawn In [DNT]"] = {
1320841,
},
["Cancel Convo and Exit Scenario [DNT]"] = {
1320964,
},
["Keine weiteren Schleifen"] = {
1320999,
},
["[DNT] Tentacle Face Channel"] = {
1321011,
},
["[DNT] Intro Step 01"] = {
1321012,
},
["[DNT] Intro - Final Wave"] = {
1321015,
},
["[DNT] Faceless One Channel"] = {
1321018,
},
["[DNT] Umbral Champion"] = {
1321028,
},
["[DNT] Area Clear"] = {
1321129,
},
["Erschaffer"] = {
1321729,
1321793,
1321799,
},
["[DNT] Remove Soulcatcher"] = {
1321736,
},
["[DNT] Shoot"] = {
1321837,
1321839,
1321840,
},
["Mobogs Schmettern!"] = {
1321842,
1321872,
},
["Schroffe Kiefer"] = {
1321852,
1321853,
1321856,
},
["Baum greifen"] = {
1321858,
1321859,
1321925,
},
["[DNT] Thrall Personal Phase"] = {
1321939,
},
["[DNT] Wicker Man Channel"] = {
1321970,
},
["[DNT] Cancel Aura - Agitated Crystal"] = {
1321975,
},
["Blutschleier"] = {
1322042,
},
["[DNT] Bramble Cooldown"] = {
1322048,
},
["[DNT] Swipe Cooldown"] = {
1322098,
},
["[DNT] Exit Labyrinth"] = {
1322117,
},
["In Dunkelheit gehüllt."] = {
1322131,
},
["[DNT] Head Mason's Tablet"] = {
1322323,
},
["[DNT] Knock Up - Vertical"] = {
1322504,
},
["[DNT] Boss's Intimidation"] = {
1322575,
1322576,
},
["[DNT] Player Checker"] = {
1322647,
},
["[DNT] Vampire Bishop FX"] = {
1322671,
1323037,
},
["[DNT] Drust King Shield"] = {
1322701,
},
["[DNT] Vampire Bishop RP Actions"] = {
1322723,
1322827,
1328737,
},
["[DNT] Summon Li Li"] = {
1322737,
},
["[DNT] Floating Corpse"] = {
1322741,
1322811,
},
["[DNT] Vampire Bishop Progress RP"] = {
1322762,
},
["[DNT] Vampire Bishop Increment RP"] = {
1322763,
},
["Heimtückische Eruption"] = {
1322906,
1322910,
},
["[DNT] Nightmare King Shade"] = {
1322920,
},
["Belagerungshieb"] = {
1322976,
},
["[DNT] Kneeling Corpse"] = {
1323040,
},
["[DNT] Sound - Test - RTPC - Alternate Power Bar"] = {
1323215,
},
["[DNT] Vampire Bishop Boss Intro"] = {
1323288,
1323317,
1323348,
1330557,
},
["[DNT] Vampire Bishop Boss Ready Channel"] = {
1323403,
},
["[DNT] Suppress Speed Limit"] = {
1323443,
},
["Böengeborenes Echo"] = {
1323444,
},
["Böengeborene Verbindung"] = {
1323450,
1323453,
1324718,
},
["[DNT] Weather and Screen Effects - Phase 2"] = {
1323531,
},
["[DNT] Clear Fatigue"] = {
1323653,
},
["[DNT] Warlord Idle"] = {
1323681,
},
["[DNT] Antiquarian Spotlight"] = {
1323896,
},
["[DNT] NPC Spotlight"] = {
1323981,
},
["[DNT] Boneguard Idle"] = {
1324052,
},
["[DNT] Reveal Boneguard"] = {
1324057,
1324076,
},
["[DNT] Swamp Beast Dissolve Out"] = {
1324086,
1324089,
},
["[DNT] Reverse Drust Missile"] = {
1324091,
},
["[DNT] Reverse Drust Missiles"] = {
1324132,
},
["[DNT] Boneguard Summons"] = {
1324589,
1324590,
1329122,
},
["12.1.5 Labyrinth - Chamber 2a - Scenario B - Drop Soul Jars - TSH"] = {
1324613,
},
["Exclusion {DNT}"] = {
1324800,
},
["Rune der Ermächtigung"] = {
1324888,
},
["Rune der kritischen Masse"] = {
1324904,
1325478,
},
["[DNT] Nightmare King Idle"] = {
1325098,
},
["Kapitel: Dunkelhafen"] = {
1325157,
},
["[DNT] Cancel Tracker"] = {
1325175,
},
["Erzählungen des Geschichtenerzählers"] = {
1325221,
1325222,
1325223,
1325224,
},
["Kapitel: Gründistelwald"] = {
1325242,
},
["Kapitel: Grauwacht"] = {
1325247,
},
["[DNT] Sound Cast - Sad"] = {
1325303,
},
["[DNT] Ambiance"] = {
1325437,
1325684,
1325702,
1326200,
1326219,
},
["Mit Musik erfüllte Belohnung"] = {
1325472,
},
["[DNT] Wilds Witch Cosmetic - Crossroads Event - State"] = {
1325581,
},
["[DNT] Wilds Witch Cosmetic - Crossroads Event"] = {
1325591,
},
["Kapitel: Hof der Nacht"] = {
1325621,
},
["[DNT] Wilds Witch Cosmetic - Crossroads Event - Appear"] = {
1325640,
},
["[DNT] Woods Witch Cosmetic - Crossroads Event - State"] = {
1325649,
},
["[DNT] Woods Witch Cosmetic - Crossroads Event - Appear"] = {
1325652,
},
["[DNT] Woods Witch Wisp - State"] = {
1325657,
},
["[DNT] Wilds  Witch Wisp - State"] = {
1325660,
},
["[DNT] Evening"] = {
1325694,
},
["Schneefall"] = {
1325695,
},
["[DND] Parachute Delay"] = {
1325698,
},
["[DNT] Unnerving Fixation"] = {
1325706,
},
["Beschenkt von der Brigade"] = {
1325741,
},
["[DNT] Sound Cast - Thinking"] = {
1325778,
},
["[DNT] Sound Cast - Tired"] = {
1325780,
},
["[DNT] Wave Spawner Sounds"] = {
1325796,
},
["[DNT] Convert Bound Silver"] = {
1326133,
},
["Trank der Barriere"] = {
1326211,
1331901,
},
["[DNT] Woods Witch - Arena FX"] = {
1326246,
1326254,
},
["[DNT] Woods Witch - Spotlight - Disable Aura"] = {
1326255,
},
["[DNT] Sound Cast - Annoyed"] = {
1326352,
},
["[DNT] Sound Cast - Giggle"] = {
1326353,
},
["[DNT] Nightmare Despawn"] = {
1326489,
1326491,
},
["[DNT] Dream Spawn"] = {
1326496,
},
["[DNT] Wilds Witch - Fake Boss Disappear"] = {
1326500,
},
["[DNT]A Slightly Damp Gift"] = {
1326518,
},
["[DNT] Wisp Aura"] = {
1326542,
},
["[DNT] Cosmetic Crow Circle"] = {
1326558,
},
["[DNT] Sound Cast - Confused"] = {
1326580,
},
["[DNT] Ducats"] = {
1326592,
1328687,
},
["[DNT] Wilds Witch - Spawn"] = {
1326631,
1326913,
1326920,
},
["[DNT] Recovered Stolen Present - Canceled"] = {
1326759,
},
["[DNT] Wilds Witch - Crow Circle"] = {
1326855,
1327607,
},
["[DNT] Rifle Visual"] = {
1326873,
},
["[DNT] Open Chest"] = {
1326932,
},
["[DNT] Channel Ducats"] = {
1326935,
},
["[DNT] Ducat Missile"] = {
1326936,
},
["[DNT] Channel Silver"] = {
1326937,
},
["[DNT] Silver Missile"] = {
1326938,
},
["[DNT] Supply Missile"] = {
1326940,
1327215,
},
["[DNT] Supply Object"] = {
1326941,
},
["[DNT] Tale Object"] = {
1326943,
},
["[DNT] Tale Missile"] = {
1326944,
1327214,
},
["[DNT] Relic Object"] = {
1326945,
},
["[DNT] Relic Missile"] = {
1326946,
1327218,
},
["[DNT] Player Create"] = {
1326948,
1326949,
1326950,
},
["[DNT] Scribe Currency"] = {
1327150,
},
["[DNT] Murder in a Row"] = {
1327151,
},
["[DNT] Antiquarian Currency"] = {
1327152,
},
["[DNT] Hide Object"] = {
1327293,
},
["Das Schicksal von Tintengrab"] = {
1327486,
},
["[DNT] Teleport Finish"] = {
1327643,
},
["[DNT] Ignored By Targeting"] = {
1328378,
},
["[DNT] Crusader Boss Entrance FX"] = {
1328690,
},
["[DNT] Vampire Missile"] = {
1328743,
1330561,
},
["Brodelndes Gebräu"] = {
1328985,
1332154,
1332166,
1332167,
},
["[DNT] Boneguard Spotlight"] = {
1329138,
},
["Teufelsseelenhort sammeln"] = {
1329320,
},
["[DNT] Level Up - Player Choice - Spell Visual"] = {
1329428,
},
["Angst vor verlorenen Zähnen"] = {
1329773,
},
["(PH) Template Maw Power"] = {
1330014,
},
["Geladene Gebräue"] = {
1330028,
},
["Stärkende Mixturen"] = {
1330031,
},
["[DNT] Start Combat Music"] = {
1330088,
},
["[DNT] End Combat Music"] = {
1330089,
},
["Zähler für getrunkene Tränke"] = {
1330107,
},
["Motivierende Verteidigung"] = {
1330134,
1330136,
},
["[DNT] Guarding Tree Tutorial - Dropped Present"] = {
1330877,
},
["[DNT] Bird Taxi"] = {
1330910,
1330915,
},
["[DNT] Asked How to Help"] = {
1330978,
},
["Vampirischer Fokus"] = {
1331078,
},
["Vampirische Vergeltung"] = {
1331080,
},
["Strömendes Blut"] = {
1331263,
1331266,
1331274,
},
["[DNT] Delayed Aura Cancel"] = {
1331281,
},
["Faenebel"] = {
1331313,
1331342,
1331371,
1331372,
},
["Faetropfen"] = {
1331344,
},
["Portal nach Z5"] = {
1331355,
},
["Faeschutz"] = {
1331361,
},
["Durchdringender Nebel"] = {
1331432,
},
["Verloren im Nebel"] = {
1331468,
1331470,
},
["Unheimliches Schmettern"] = {
1331562,
1331571,
1331579,
},
["Unheimliche Vitalität"] = {
1331589,
},
["Fokuskugel"] = {
1331600,
1331603,
},
["[DNT] Heart Beat Controller Aura"] = {
1331614,
},
["[DNT] Portal Controller - Selected Portals - Save as Points"] = {
1331626,
},
["Unheimlicher Fokus"] = {
1331714,
},
["Befreites Potenzial"] = {
1331772,
1333366,
},
["[DNT] Event Tutorial Black Out"] = {
1331784,
},
["Schreckensbeben"] = {
1331800,
1331802,
},
["[DNT] Sheathe"] = {
1332074,
1332075,
},
["[DNT] Cancel Tutorial Spell Highlights - Attacks"] = {
1332173,
},
["[DNT] Spell Tutorial Highlight Aura"] = {
1332177,
1332178,
1332181,
1332182,
1332183,
1332184,
1332217,
1332220,
1332221,
1332228,
1332230,
1332231,
},
["[DNT] Tutorial Highlight Spells - Basic Attacks"] = {
1332185,
},
["[DNT] Tutorial Highlight Spells - Spell 04"] = {
1332214,
},
["[DNT] Tutorial Highlight Spells - Spell 07"] = {
1332227,
},
["Gather Souls"] = {
1332607,
},
["[DNT] Beckon Periodic"] = {
1333093,
},
["Glass Cannon"] = {
1333209,
},
["Quickening Pulse"] = {
1333213,
1333217,
},
["[DNT] The Heart - Supressed Aura"] = {
1333315,
},
["Zwiesprache mit der Weltenseele"] = {
1302254,
},
["Blitz der Weltenseele"] = {
1302263,
},
["Collect Full_Layout_Rugged_Prn room"] = {
1294676,
},
["Collect Full_Layout_Prefab_S room"] = {
1294710,
},
["Gezeitengebundene Verstärkungsrune beschwören"] = {
1295330,
},
["[DND] Conjure Tidesworn Augment Rune"] = {
1295341,
},
["Eisloch"] = {
1294446,
},
["[DNT] Shen'dorei Windwell"] = {
1313400,
},
["Blutbedeckt"] = {
1315935,
},
["Gut ernährt"] = {
1320490,
1320491,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
