local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "deDE" then return end

local spells = {
["Wilder Ansturm"] = {
64489,
64496,
64674,
74566,
76492,
306398,
309655,
309659,
314371,
314516,
317665,
356457,
356458,
381416,
381419,
381444,
381461,
1288132,
},
["Black Knight Transform"] = {
64490,
},
["Kürzlich gespawnt"] = {
64497,
72954,
},
["Black Knight Transform 2"] = {
64498,
},
["Argentumstreitross Signal geben"] = {
64500,
},
["Force Cast Signal to Argent Charger"] = {
64501,
},
["Wasser"] = {
64502,
64503,
230770,
272831,
401084,
},
["Dunkler Schild"] = {
64505,
301117,
352823,
407779,
},
["Schildbrecher kontern"] = {
64507,
},
["Summon and Mount MAG"] = {
64508,
},
["Antwortcode Alpha"] = {
64510,
64581,
1290194,
1290195,
},
["Immun: Flüche"] = {
64515,
},
["Mount Scale 135%"] = {
64523,
},
["Platinscheiben des Kampfes"] = {
64524,
},
["Platinscheiben der Zauberei"] = {
64525,
},
["Mount Scale 115%"] = {
64526,
},
["Platinscheiben der Schnelligkeit"] = {
64527,
},
["Eis schmelzen"] = {
64528,
64540,
64543,
},
["Check for Players"] = {
64547,
70331,
70332,
109022,
109035,
168926,
169071,
},
["Aegis des Splitterspeere"] = {
64549,
},
["Schildspalterpfeil"] = {
64550,
},
["[DND] Defend Aura (05 seconds)"] = {
64553,
},
["Regelmäßiger Wahnsinn"] = {
64554,
64555,
},
["Letztes Gefecht der Splitterspeer"] = {
64557,
},
["Wassereimer werfen"] = {
64558,
64732,
113949,
130754,
160170,
163060,
217784,
258656,
},
["Summon Flames Spread Trigger"] = {
64562,
},
["Summon Flames Initial"] = {
64563,
64567,
},
["Summon Flames Spread"] = {
64564,
},
["Astranaar's Burning!: Smoke"] = {
64565,
},
["Blutreserve"] = {
64568,
64569,
},
["Löschschaum"] = {
64570,
65192,
},
["Astranaar's Burning!: See Invisibility 01"] = {
64572,
},
["Astranaar's Burning!: Invisibility"] = {
64573,
},
["Astranaar's Burning!: See Invisibility 02"] = {
64574,
},
["Taxi - Splintertree to Zoramgar"] = {
64575,
},
["Court of Bones Phase Shift"] = {
64576,
},
["Splintertree to Zoramgar"] = {
64577,
},
["Return Fire: Quest Complete"] = {
64578,
},
["Algalon Event Beam Climax"] = {
64580,
},
["Notfallmodus"] = {
64582,
65101,
},
["Court of Bones Prep"] = {
64583,
},
["Naturbombe"] = {
64587,
64600,
64604,
64606,
64648,
64650,
},
["Kohlenbeckenqualm"] = {
64601,
},
["Summon Possessed Vengeful Protector"] = {
64602,
},
["Forcecast Summon Vengeful Protector"] = {
64603,
},
["Summon Ashenvale Oak Focus"] = {
64608,
},
["Summon Ashenvale Oak"] = {
64609,
},
["Passagier 4 auswerfen"] = {
64614,
64632,
},
["Schneehaufenpartikel"] = {
64615,
},
["Ohrenbetäubende Sirene"] = {
64616,
84151,
},
["Feuersuche"] = {
64617,
64618,
},
["Wassersprühen"] = {
64619,
251696,
},
["Summon Fire Bot Trigger"] = {
64620,
},
["Feuerbot beschwören"] = {
64621,
64622,
},
["Passagier 2 absetzen"] = {
64630,
90124,
256485,
},
["Passagier 5 absetzen"] = {
64633,
71767,
},
["Passagier 6 auswerfen"] = {
64634,
},
["Passagier 7 auswerfen"] = {
64635,
},
["Passagier 8 auswerfen"] = {
64636,
},
["Schild des Winterklagegeists"] = {
64644,
},
["Korrumpierte Weisheit"] = {
64646,
},
["Schneeblindheit"] = {
64647,
64654,
},
["Reduce Parry Chance 100%"] = {
64651,
},
["Blaues Skelettschlachtross"] = {
64656,
},
["Weißer Kodo"] = {
64657,
},
["Gifthautravasaurus"] = {
64659,
},
["Erste-Hilfe-Kasten"] = {
64660,
400397,
},
["Geliehener Windreiter"] = {
64665,
64761,
64762,
},
["Magnetfeld"] = {
64668,
120099,
120100,
120101,
120102,
120118,
120119,
314455,
314458,
314464,
},
["Feuerbombe werfen"] = {
64671,
},
["Throw Fire Bomb Periodic Aura"] = {
64672,
},
["Fokuslaser"] = {
64683,
64684,
64685,
64687,
},
["Focused Laser Visual"] = {
64690,
},
["Fokussierter Laser"] = {
64691,
86956,
87115,
},
["Leblos gequetscht"] = {
64702,
64708,
},
["Uhrwerksmechaniker beschwören"] = {
64703,
},
["Waagschale der Schicksale"] = {
64707,
},
["Überkopfkracherbeben"] = {
64710,
64715,
},
["Lebendige Flamme"] = {
64712,
},
["Flamme der Himmel"] = {
64713,
64714,
91179,
91180,
91181,
91185,
91189,
91195,
91196,
95248,
95249,
},
["[DND] ReadyJoust Pose Aura"] = {
64718,
},
["Flammenemission"] = {
64720,
64721,
},
["Focused Eyebeam Immune Mechanic"] = {
64722,
},
["[DND] ReadyJoust Pose Effect"] = {
64723,
},
["Supererhitzte Winde"] = {
64724,
64737,
64746,
66277,
66278,
76157,
},
["Smaragdhalsreif"] = {
64725,
},
["Himmelssaphiramulett"] = {
64726,
},
["Runenverziertes Manaband"] = {
64727,
},
["Scharlachrotes Siegel"] = {
64728,
},
["Frostwachentuch"] = {
64729,
},
["Umhang des roten Schnees"] = {
64730,
},
["Meeresschildkröte"] = {
64731,
},
["Item - Death Knight T8 Melee 2P Bonus"] = {
64735,
},
["Item - Death Knight T8 Melee 4P Bonus"] = {
64736,
},
["Demonstration des Glaubens"] = {
64738,
64739,
},
["Energieraub"] = {
64740,
64747,
64863,
64876,
413813,
},
["Pandoras Bitte"] = {
64741,
64742,
},
["Item - Death Knight T8 Tank 2P Bonus"] = {
64744,
},
["Item - Death Knight T8 Tank 4P Bonus"] = {
64745,
64748,
},
["Nach Astranaar zurückkehren!"] = {
64750,
},
["Geliehenes Reittier entfernen"] = {
64751,
},
["Item - Druid T8 Feral 2P Bonus"] = {
64752,
},
["Kologarn Arm Respawn Visual"] = {
64753,
},
["Item - Druid T8 Feral 4P Bonus"] = {
64754,
},
["Item - Druid T8 Restoration 2P Bonus"] = {
64756,
},
["Item - Druid T8 Restoration 4P Bonus"] = {
64760,
},
["Eisernes Herz"] = {
64763,
},
["Das Herz des Generals"] = {
64764,
64765,
},
["Lasersalve"] = {
64766,
64769,
},
["Beschädigt"] = {
64770,
67323,
123818,
141340,
278402,
284433,
292841,
295519,
295520,
295524,
295525,
295526,
295528,
296738,
296739,
296740,
304473,
405319,
1282767,
1295794,
},
["Rüstung fusionieren"] = {
64771,
64821,
78127,
78128,
},
["Kometenschweif"] = {
64772,
64786,
},
["Fusionierte Rüstung"] = {
64774,
},
["Sifs Verwandlung"] = {
64778,
},
["Kräftiger Sprung"] = {
64779,
64781,
64788,
64822,
},
["[DND] Joust Music"] = {
64780,
},
["Taxi - Azshara Entrance to Mor'shan Ramparts"] = {
64782,
},
["Deplatzierungsvorrichtung"] = {
64783,
},
["[DND] Herald Music"] = {
64787,
},
["Azshara Entrance to Mor'Shan Ramparts Taxi Spell"] = {
64789,
},
["Blut des Alten Gottes"] = {
64790,
64792,
},
["[DND] No Music"] = {
64794,
64857,
75766,
75783,
},
["[DND] Dalaran -> Argent Tournament"] = {
64795,
},
["[DND] NPC Whisper"] = {
64798,
},
["Zornstein"] = {
64800,
},
["Murloc Bomb Bot Control End"] = {
64802,
},
["Darnassus bezwungen"] = {
64805,
},
["[DND] NPC Whisper - Balance"] = {
64806,
},
["[DND] NPC Whisper - Lance"] = {
64807,
},
["Exodar bezwungen"] = {
64808,
},
["Gnomeregan bezwungen"] = {
64809,
},
["Eisenschmiede bezwungen"] = {
64810,
},
["Orgrimmar bezwungen"] = {
64811,
},
["Sen'jin bezwungen"] = {
64812,
},
["Silbermond bezwungen"] = {
64813,
},
["Sturmwind bezwungen"] = {
64814,
},
["Donnerfels bezwungen"] = {
64815,
},
["Unterstadt bezwungen"] = {
64816,
},
["Item - Druid T8 Balance 2P Bonus"] = {
64818,
},
["Verheerender Sprung"] = {
64819,
64820,
64942,
64943,
126902,
126903,
211835,
211852,
211863,
271175,
271178,
313733,
313734,
333739,
333742,
398676,
398678,
398829,
398938,
406287,
406289,
406291,
406363,
406382,
408117,
408959,
410417,
410418,
413114,
418125,
418126,
420960,
420961,
442592,
},
["Elunes Zorn"] = {
64823,
103919,
105073,
105075,
238519,
357439,
422534,
},
["Item - Druid T8 Balance 4P Bonus"] = {
64824,
},
["[DND] No Music - Trigger"] = {
64826,
},
["Murloc Kill Credit (Force spell to player)"] = {
64827,
},
["Threat Wipe Test"] = {
64828,
},
["[DND] Bested Trigger Gnomeregan"] = {
64830,
},
["[DND] Bested Trigger Darnassus"] = {
64831,
},
["[DND] Bested Trigger Ironforge"] = {
64832,
},
["[DND] Bested Trigger Orgrimmar"] = {
64833,
},
["[DND] Bested Trigger Sen'jin"] = {
64834,
},
["[DND] Bested Trigger Silvermoon"] = {
64835,
},
["[DND] Bested Trigger Stormwind"] = {
64836,
},
["[DND] Bested Trigger Thunder Bluff"] = {
64837,
},
["[DND] Bested Trigger Exodar"] = {
64838,
},
["[DND] Bested Trigger Undercity"] = {
64839,
},
["Flammende Fäuste"] = {
64842,
169804,
175341,
175345,
246907,
},
["Gotteshymne"] = {
64843,
64844,
70619,
125562,
282667,
282668,
},
["Runenflammenstrahlen"] = {
64847,
64988,
},
["Brennende Rune"] = {
64851,
64852,
64989,
64990,
},
["Summon Assassin Aura"] = {
64853,
},
["Item - Hunter T8 2P Bonus"] = {
64854,
},
["Item - Hunter T8 4P Bonus"] = {
64860,
},
["Präzise Schüsse"] = {
64861,
260240,
260242,
270436,
270437,
1257703,
},
["Summon Assassin"] = {
64862,
},
["Runenexplosion"] = {
64864,
64945,
},
["Runengeätzte Flamme"] = {
64865,
64946,
},
["Flaming Rune Stalker Periodic Trigger"] = {
64866,
64947,
},
["Item - Mage T8 2P Bonus"] = {
64867,
},
["Praxis"] = {
64868,
},
["Item - Mage T8 4P Bonus"] = {
64869,
},
["Räuberexplosion"] = {
64873,
64875,
},
["Fäuste härten"] = {
64877,
},
["Item - Paladin T8 Retribution 2P Bonus"] = {
64878,
},
["Item - Paladin T8 Retribution 4P Bonus"] = {
64879,
},
["[DND] Squire Shut Off"] = {
64880,
},
["Item - Paladin T8 Protection 2P Bonus"] = {
64881,
},
["Item - Paladin T8 Protection 4P Bonus"] = {
64882,
},
["Aegis"] = {
64883,
67631,
},
["[DND] Bested Any Fireworks"] = {
64885,
},
["[DND] Squire Cry"] = {
64886,
},
["[DND] Squire Laugh"] = {
64887,
},
["Item - Paladin T8 Holy 2P Bonus"] = {
64890,
},
["Heilige Besserung"] = {
64891,
196779,
196781,
391154,
391156,
},
["[DND] Bested Argent Crusade"] = {
64892,
},
["[DND] Bested Trigger Argent Crusade"] = {
64893,
},
["Weinendes Orckind"] = {
64894,
},
["Item - Paladin T8 Holy 4P Bonus"] = {
64895,
},
["[DND] Player Lost  - Trigger"] = {
64896,
},
["Metall fusionieren"] = {
64897,
64968,
223068,
},
["Instakill Arachnopod"] = {
64898,
64900,
},
["Symbol der Hoffnung"] = {
64901,
265144,
},
["Fusion"] = {
64902,
64969,
145132,
145765,
},
["Blitzverschmelzung"] = {
64903,
64970,
},
["Item - Priest T8 Shadow 2P Bonus"] = {
64906,
},
["Verschlagener Geist"] = {
64907,
},
["Item - Priest T8 Shadow 4P Bonus"] = {
64908,
},
["Item - Priest T8 Healer 2P Bonus"] = {
64910,
},
["Disziplinierte Kraft"] = {
64911,
},
["Item - Priest T8 Healer 4P Bonus"] = {
64912,
},
["Energetisiert"] = {
64913,
67696,
67750,
68613,
91733,
},
["Item - Rogue T8 2P Bonus"] = {
64914,
},
["Item - Rogue T8 4P Bonus"] = {
64915,
},
["Item - Shaman T8 Enhancement 2P Bonus"] = {
64916,
},
["Item - Shaman T8 Enhancement 4P Bonus"] = {
64917,
},
["Item - Shaman T8 Restoration 2P Bonus"] = {
64921,
},
["Item - Shaman T8 Restoration 4P Bonus"] = {
64922,
},
["Summon Possessed Murloc Bomb"] = {
64923,
},
["Forcecast Summon Murloc Bomb"] = {
64924,
},
["Item - Shaman T8 Elemental 2P Bonus"] = {
64925,
},
["Frostwyrm des tödlichen Gladiators"] = {
64927,
},
["Item - Shaman T8 Elemental 4P Bonus"] = {
64928,
},
["Item - Warlock T8 2P Bonus"] = {
64931,
},
["Item - Warlock T8 4P Bonus"] = {
64932,
},
["Item - Warrior T8 Protection 2P Bonus"] = {
64933,
},
["Item - Warrior T8 Protection 4P Bonus"] = {
64934,
64936,
},
["Item - Warrior T8 Melee 2P Bonus"] = {
64938,
},
["Item - Warrior T8 Melee 4P Bonus"] = {
64939,
},
["Cosmetic - Lightning Cloud Low"] = {
64965,
},
["Eisgeschütz"] = {
64966,
},
["Blitzfeld"] = {
64972,
132724,
132731,
136717,
136718,
137376,
137990,
138003,
309747,
378459,
378460,
},
["Schwarzes Skelettpferd"] = {
64977,
},
["Zufälliges bezwungenes Tentakel beschwören"] = {
64981,
282131,
},
["Bezwungenes Schmettertentakel beschwören"] = {
64982,
},
["Bezwungenes Würgetentakel beschwören"] = {
64983,
},
["Bezwungenes Verderbertentakel beschwören"] = {
64984,
},
["Lasst sie abblitzen!"] = {
64986,
},
["Azeroth beschwören"] = {
64994,
97460,
},
["Berserk VO Trigger"] = {
64995,
},
["Neuerschaffung"] = {
64996,
139117,
139120,
139121,
369060,
369178,
369180,
},
["Ankunft"] = {
64997,
330312,
333681,
346543,
372112,
387208,
404051,
405212,
405320,
406813,
},
["Meteorische Inspiration"] = {
64999,
65000,
},
["Zopf aus Orc-Haar"] = {
65001,
},
["Sifs Erinnerung"] = {
65002,
},
["Liebeserinnerungen"] = {
65003,
},
["Eifer der Elemente"] = {
65004,
65005,
},
["Auge der Brutmutter"] = {
65006,
65007,
},
["Ride Thessera"] = {
65009,
65423,
},
["Spell Cost Reduction"] = {
65010,
91171,
},
["Stein des Eisenwerks"] = {
65011,
},
["König Llanes hoheitliches Siegel"] = {
65012,
},
["Pyritinfusion"] = {
65013,
65014,
},
["Deforestation Credit"] = {
65015,
},
["Flammenatemerfolg"] = {
65016,
},
["Generic Quest Invisibility \"4,\" Quest"] = {
65017,
},
["Generic Quest Invisibility Detection 0 (DND)"] = {
65018,
},
["Runenstein von Mjolnir"] = {
65019,
65020,
},
["New Auberdine: See Quest Invis 4"] = {
65021,
},
["[DND] Master Ends Duel"] = {
65022,
},
["Wächterschwarmfokus"] = {
65029,
},
["321-Boombot Aura"] = {
65032,
},
["Fesselndes Verwunden"] = {
65033,
},
["[DND] Create Tournament Brew"] = {
65036,
},
["[DND] Toss Tournament Brew"] = {
65039,
},
["Kein Freund von Beschuss"] = {
65040,
},
["[DND] Tournament Brew Aura"] = {
65041,
},
["Teleport zum Gefängnis von Yogg-Saron"] = {
65042,
},
["Welkchen"] = {
65046,
},
["Lighthouse Credit"] = {
65054,
},
["Magni Statue Credit"] = {
65055,
},
["Malfurion Visit Credit"] = {
65056,
},
["Ratchet Docks Credit"] = {
65057,
},
["Cairne Pyre Credit"] = {
65058,
},
["Sylvanas Visit Credit"] = {
65059,
},
["Zwielichtblitz"] = {
65060,
78129,
84883,
103776,
103777,
186975,
343118,
343120,
343121,
},
["Tramteleport von Ulduar"] = {
65061,
},
["Smaragdbombardement"] = {
65063,
},
["Verteidigungsmatrix"] = {
65070,
154916,
245259,
252242,
263868,
346579,
348080,
348081,
350419,
350827,
354682,
354686,
368021,
412737,
412738,
448230,
},
["An Stall gebunden"] = {
65072,
},
["Müllpresse"] = {
65073,
65106,
466336,
466337,
467109,
467132,
467135,
},
["Turm der Flammen"] = {
65075,
},
["Turm der Stürme"] = {
65076,
},
["Turm des Frosts"] = {
65077,
65079,
},
["Komprimiert."] = {
65078,
65105,
},
["Metallschrott schneiden"] = {
65080,
65104,
},
["Die Ketten durchbrechen"] = {
65086,
},
["Salvage Saws Visual"] = {
65087,
},
["Schrottbotersägeklinge"] = {
65088,
},
["Sägeklingen"] = {
65089,
65090,
65102,
65103,
},
["Sawblades Sound Periodic Effect"] = {
65093,
},
["Sawblades Sound Periodic"] = {
65094,
},
["Aufzugsrückstoß"] = {
65096,
65100,
},
["Thunder Peak: Invisibility - Alliance"] = {
65097,
},
["Thunder Peak: See Invisibility - Alliance"] = {
65098,
},
["Recyclebotsäge aufstellen"] = {
65099,
},
["Alle Konsturkte töten"] = {
65109,
},
["Konstrukt haut dich"] = {
65110,
65111,
},
["Kegelzauber"] = {
65112,
},
["Geschenk der Erde"] = {
65115,
65132,
},
["Schließwarnung von Archavons Kammer"] = {
65124,
},
["Funkeln eines Dunkelküstenirrwischs"] = {
65127,
},
["Dead Target Missile Bug"] = {
65131,
},
["Summon Shatterspear Raider"] = {
65136,
},
["Malygos Periodic Aura"] = {
65137,
},
["Keristrasza beschwören"] = {
65138,
},
["Keristrasza reiten"] = {
65140,
},
["Generic Phase Shift 1"] = {
65141,
},
["Shatterspear Pass: See Quest Invis 1"] = {
65144,
},
["Shatterspear Pass: See Quest Invis 2"] = {
65145,
},
["Create Seed of Earth"] = {
65154,
},
["Phase 2 Transform"] = {
65157,
},
["Strengthened Iron Roots Summon Effect"] = {
65158,
},
["Strengthened Iron Roots Summon Trigger"] = {
65159,
},
["Iron Roots Summon Effect"] = {
65160,
},
["Iron Roots Summon Trigger"] = {
65161,
},
["Player Ride Keristrasza"] = {
65162,
},
["Beschleunigung"] = {
65163,
82560,
138703,
143411,
209617,
209618,
214120,
214128,
220188,
226067,
260943,
278253,
281258,
294701,
314489,
372702,
372703,
1246836,
},
["Zwielichtportal"] = {
65164,
95012,
95013,
95014,
95209,
95210,
98094,
98109,
},
["[DND] Combatant Stun Aura"] = {
65165,
},
["Put Out The Fire: Summon Freezing Surger"] = {
65171,
},
["Thunder Peak: Invisibility - Horde"] = {
65175,
},
["Thunder Peak: See Invisibility - Horde"] = {
65176,
},
["[DND] Trigger End Combat"] = {
65177,
},
["Gefrierender Woger"] = {
65178,
},
["Shatterspear Pass: Quest Invisibility 1"] = {
65180,
},
["Phase Shift 1: Shatterspear Pass"] = {
65181,
},
["Gifthautjunges beschwören"] = {
65183,
},
["Red Dragon Fireball Periodic"] = {
65185,
},
["Vortex: Summon Whirling Vortex"] = {
65186,
},
["Wirbelnder Vortex"] = {
65187,
},
["Schutz der Dunkelküste"] = {
65188,
},
["[DND] Defend Aura (09 seconds)"] = {
65190,
},
["Aufgezehrt"] = {
65191,
392362,
},
["Protected from the Consumption"] = {
65193,
},
["Defend the Tree!: Character Script Cast From Gossip"] = {
65194,
},
["Öl einer Nebelpeitscherhydra erschaffen"] = {
65196,
},
["Gifthautjunges füttern"] = {
65200,
65258,
65265,
},
["Ghostly Cosmetic"] = {
65202,
188272,
282117,
287328,
288296,
290508,
290565,
291175,
291176,
291177,
317493,
326088,
332899,
336751,
414412,
425486,
429079,
474318,
1295163,
},
["Öl werfen"] = {
65203,
125413,
125415,
},
["Die entfesselte Bestie"] = {
65204,
},
["Destabilisierungsmatrix"] = {
65206,
65210,
},
["Das Artefakt stören"] = {
65207,
},
["Wither Periodic"] = {
65212,
},
["Throw Oil Aura"] = {
65213,
},
["Fürstlicher Feuerbrand"] = {
65214,
},
["Höllischer Großbrand"] = {
65215,
},
["Vortexrache"] = {
65216,
},
["Summon Lighthouse Beam"] = {
65217,
},
["Himmelsblitz"] = {
65231,
},
["Flammen löschen"] = {
65232,
74359,
103160,
130795,
130796,
131202,
135567,
169833,
258814,
272332,
278366,
417330,
419872,
420360,
1243486,
},
["Zum Vortex zurückkehren"] = {
65233,
},
["Vortex: Whirling Vortex Ride Up & Down Aura"] = {
65234,
},
["In Sicherheit teleportieren"] = {
65235,
220882,
303045,
303046,
303049,
303050,
339535,
450411,
1287043,
1287044,
},
["Charges Remaining: Summon Satchel Charge A"] = {
65236,
},
["Vortex: Lord Magmathar Kill Credit"] = {
65237,
},
["Pappsatt"] = {
65247,
154295,
},
["Aufgewühlte See"] = {
65249,
257073,
257079,
257084,
257265,
},
["Wurmloch"] = {
65250,
67833,
163830,
},
["Worm Hole Trigger"] = {
65251,
},
["Mixtur der endlosen Wut"] = {
65252,
},
["Mixtur des Frostwyrms"] = {
65253,
},
["Mixtur des reinen Mojo"] = {
65254,
},
["Mixtur des Steinbluts"] = {
65255,
},
["Aufgeweckt"] = {
65257,
},
["Yoth'al erscheint"] = {
65259,
},
["Threaten Yoth'al"] = {
65261,
},
["Ausrüstungsskalierung"] = {
65266,
65635,
65636,
66666,
66667,
66668,
87852,
91401,
},
["Erbauen"] = {
65273,
65275,
},
["Konstruktionswolke"] = {
65274,
},
["Angesengt"] = {
65280,
69129,
173032,
193219,
194365,
196232,
244091,
245097,
411118,
424595,
1214695,
1220867,
},
["Ping for Artifact"] = {
65300,
},
["Venomhide Raptor Daily Counter"] = {
65302,
},
["Flammenwerfer anlegen"] = {
65303,
},
["Artifact Pings Back"] = {
65305,
},
["Summon Buried Treasure Pile"] = {
65306,
},
["Titan's Terminal Quest Complete"] = {
65310,
},
["Supermassives Versagen"] = {
65311,
},
["Black Hole Credit"] = {
65312,
},
["Cosmetic - Polymorph Impact Visual"] = {
65313,
},
["In the Hands of the Perverse: See Invisibility Quest 2"] = {
65314,
},
["In the Hands of the Perverse: See Invisibility Quest 1"] = {
65315,
},
["In the Hands of the Perverse: Quest Invisibility 1"] = {
65316,
},
["In the Hands of the Perverse: Quest Invisibility 2"] = {
65317,
},
["In the Hands of the Perverse: See Invisibility Switch 1"] = {
65318,
},
["In the Hands of the Perverse: See Invisibility Switch 2"] = {
65319,
},
["Taxi - Zoramgar to Hellscream's Watch"] = {
65320,
},
["Zoramgar to Hellscream's Watch"] = {
65321,
},
["Ride Vehicle Kologarn Arms"] = {
65343,
},
["Vom Artefekt verschlungen"] = {
65344,
},
["Annäherungsmine"] = {
65345,
65346,
156379,
167311,
},
["Unbound Fire Elemental Visual"] = {
65348,
},
["Nach Orakelwaisenkind rufen"] = {
65352,
},
["Nach Wolvarwaisenkind rufen"] = {
65353,
},
["Verschlingender Nebel"] = {
65356,
},
["Dreifarbige Katze"] = {
65358,
},
["Pfeife des Orakelwaisenkindes"] = {
65359,
},
["Pfeife des Wolvarwaisenkindes"] = {
65360,
},
["Summon Energized Soothing Totem"] = {
65361,
},
["Besetzte Muschel"] = {
65364,
},
["Feuriger Elementarklagegeist"] = {
65366,
65367,
},
["Feuerelementarfragment"] = {
65368,
},
["Feuerelementarwüter"] = {
65369,
},
["Face Nearest Player"] = {
65371,
},
["Summon Possessed Ancient Grove Hippogryph"] = {
65372,
},
["Wildtiere schützen"] = {
65373,
},
["Matron Aria Credit"] = {
65374,
},
["Grizzlemaw Credit"] = {
65378,
65379,
},
["Neugieriges Gorlocjunges"] = {
65381,
},
["Neugieriger Wolvarwelpe"] = {
65382,
},
["Mount Hippogryph Cue"] = {
65383,
},
["Hainhippogryph reiten"] = {
65384,
},
["Grove Hippogryph Takes Off"] = {
65385,
},
["Ehrt die Toten"] = {
65386,
65495,
},
["Bronze Dragonsrhine Credit"] = {
65391,
},
["Bronze Dragonshrine Credit"] = {
65392,
},
["Totenblüten"] = {
65393,
},
["Ping Passenger One"] = {
65394,
187543,
},
["Schatten von Schattumbra"] = {
65396,
},
["Eye of the Vortex - Detect Quest Invisibility 1"] = {
65397,
},
["Eye of the Vortex - Detect Quest Invisibility 2"] = {
65398,
},
["Eye of the Vortex - Detect Quest Invisibility 3"] = {
65399,
},
["Essenskoma"] = {
65400,
},
["Force Player to Summon Mount"] = {
65401,
},
["Zum Rajenbaum zurückkehren!"] = {
65404,
},
["Defend the Tree!: Shade of Shadumbra's Involuntary Exit Teleport"] = {
65405,
},
["Gabe der Göttin"] = {
65408,
},
["In den Alptraum"] = {
65409,
},
["Defend the Tree!: Shade of Shadumbra's Low Health Boss Emote"] = {
65413,
},
["Warsong Demolisher Explodes"] = {
65417,
},
["Force Cast Ride Thessera (Cave)"] = {
65424,
},
["Eye of the Vortex - Detect Quest Invisibility 4"] = {
65425,
},
["Auf der Pirsch"] = {
65426,
},
["Hochorakel Soo-roo beschwören"] = {
65428,
},
["Artefakt explodiert"] = {
65429,
},
["Ältesten Kekek beschwören"] = {
65430,
},
["Dan's Change Vehicle"] = {
65431,
},
["Tendril from Below: Base Effect"] = {
65432,
},
["Twidels Sprengstoff werfen"] = {
65433,
65550,
},
["Submerge & Despawn"] = {
65434,
},
["Artefakt zusammensetzen"] = {
65435,
},
["Rosa Elekkbaby"] = {
65436,
65437,
},
["Broken Wagon Explosion"] = {
65438,
},
["Frostwyrm des wütenden Gladiators"] = {
65439,
},
["Explode Wagon:Beam"] = {
65440,
},
["Remove See Invis"] = {
65445,
99671,
},
["Tendril from Below: Constrict Cover"] = {
65447,
},
["Tendril from Below: Constrict Ride Vehicle"] = {
65448,
},
["Master's Glaive Intelligence Credit"] = {
65449,
65463,
},
["Würgen"] = {
65450,
68265,
71816,
78340,
91791,
92608,
135442,
151800,
155614,
155615,
155618,
187749,
271174,
297806,
298037,
360092,
360093,
360448,
360449,
360450,
360451,
364906,
366086,
366087,
370021,
},
["MiniZep-Steuerung benutzen"] = {
65451,
},
["Umarmung des Windes"] = {
65453,
},
["Totenspeise"] = {
65454,
},
["Explode Demon Trigger"] = {
65456,
},
["Explode Demon Shrink"] = {
65457,
},
["Defend the Tree!: Shade of Shadumbra's Boss Emote Controller"] = {
65458,
},
["Seelenkerze"] = {
65459,
65460,
},
["Blastranaar Ride"] = {
65461,
},
["Explode Demon Shrink Countdown"] = {
65462,
},
["Defend the Tree!: Shade of Shadumbra's Involuntary Exit Teleport Controller"] = {
65464,
},
["Defend the Tree!: Quest Completion - Exit Shade of Shadumbra"] = {
65465,
},
["Karawanenkodo reiten"] = {
65466,
},
["Explode Demon Trigger Countdown"] = {
65467,
},
["Ride Wind Rider"] = {
65469,
},
["Force Master Ride Wind Rider"] = {
65470,
},
["Summon Wind Rider"] = {
65478,
},
["Zur Basis zurückkehren!"] = {
65481,
},
["Drop From Phase"] = {
65484,
},
["Mount Caravan Kodo Cue (Part 01)"] = {
65485,
},
["Summon Kodo Part 1"] = {
65486,
},
["Bewaffnet und gefährlich"] = {
65491,
},
["Hü"] = {
65493,
96609,
96745,
},
["Lastkodo rufen"] = {
65494,
},
["Summon Angry Razormane Raider"] = {
65496,
},
["Quest Invisibility Detection 3"] = {
65497,
},
["See Invis Quest Aura"] = {
65498,
},
["Quest Invisibility 3"] = {
65499,
},
["Spielgefährten von den Winterflossen beschwören"] = {
65500,
},
["Spielgefährten von der Schneewehenlichtung beschwören"] = {
65501,
},
["Playmates Credit"] = {
65502,
65503,
},
["Constellation Phase Trigger"] = {
65508,
},
["Constellation Phase Effect"] = {
65509,
},
["Gossip NPC Appearance - Brewfest"] = {
65511,
},
["Ping Oracle Orphan"] = {
65512,
},
["Ping Wolvar Orphan"] = {
65513,
},
["Elunes Träne läutern"] = {
65514,
},
["Krolg's Hut: Area Applied Force Reaction"] = {
65515,
},
["Summon Sentinel Huntress"] = {
65517,
},
["Cosmetic - Moonfire Visual (Impact Only - Large)"] = {
65518,
},
["A Trip to the Moonwell: Cleanse Elune's Tear 02"] = {
65519,
},
["Gossip NPC Appearance - Winter Veil"] = {
65522,
},
["Gossip NPC Appearance - Default"] = {
65523,
},
["Gossip NPC Appearance - Lunar Festival"] = {
65524,
},
["Gossip NPC Appearance - Hallow's End"] = {
65525,
},
["Gossip NPC Appearance - Midsummer"] = {
65526,
},
["Gossip NPC Appearance - Spirit of Competition"] = {
65527,
},
["Gossip NPC Appearance - Pirates' Day"] = {
65528,
},
["Gossip NPC Appearance - Day of the Dead (DotD)"] = {
65529,
},
["Sentinel Kill Credit"] = {
65530,
},
["Alexstrasza Credit"] = {
65531,
65532,
},
["Thrower Kill Credit"] = {
65537,
},
["Summon Thrower"] = {
65538,
},
["Ping Thrower"] = {
65539,
},
["Ban'ethil Barrow Den: See Quest Invis 1"] = {
65548,
},
["Ban'ethil Barrow Den: See Quest Invis 2"] = {
65549,
},
["Blastranaar Impact"] = {
65551,
},
["CSA Dummy Effect Self 2"] = {
65552,
},
["CSA Dummy Effect Self 3"] = {
65553,
},
["CSA Dummy Effect Self 4"] = {
65554,
},
["CSA Dummy Effect Self 5"] = {
65555,
},
["Dismount Caravan Kodo Cue (Part 01)"] = {
65557,
},
["Guiding Mist Visual"] = {
65558,
},
["Summon Guiding Mist"] = {
65560,
},
["Quest Complete"] = {
65561,
65670,
67149,
67597,
96795,
96846,
115952,
164260,
197896,
204099,
204101,
206864,
255197,
},
["AICast Summon Guiding Mist"] = {
65562,
},
["CSA Dummy Effect Self 6"] = {
65563,
},
["Great One Credit"] = {
65564,
},
["Hemet Credit"] = {
65565,
},
["Summon Blastraaar Bunny"] = {
65568,
},
["Tendril from Below: Constrict Cover vs. NPC"] = {
65569,
},
["Kristallene Opfergabe"] = {
65571,
},
["Gossip NPC - Sanctuary Check"] = {
65572,
},
["Erschrocken"] = {
65575,
240028,
294404,
336649,
361179,
410289,
1256201,
},
["Geerbst!"] = {
65576,
67531,
},
["Direkt ins Auge!"] = {
65578,
},
["Thessera landen"] = {
65579,
},
["Grol'doms Netz"] = {
65580,
},
["Gefangen im Netz"] = {
65581,
},
["Hält Luftgewehr"] = {
65582,
},
["Remove Phase"] = {
65583,
},
["Wachstum der Natur"] = {
65584,
},
["Voll ins Grüne!"] = {
65591,
},
["[DND] Pellet Point Visual"] = {
65592,
},
["[DND] Pellet Points Visual Max"] = {
65593,
},
["Steinernen Griff abbrechen"] = {
65594,
},
["Summon Hogtied Razormane"] = {
65595,
},
["Seil einer gefesselten Klingenmähne"] = {
65596,
},
["Lichtbombe"] = {
65598,
},
["Gefesselte Klingenmähne erhalten"] = {
65599,
},
["Hit Me"] = {
65600,
},
["Klingenmähne schleifen"] = {
65601,
},
["Elunes Rache"] = {
65602,
},
["Deliver Hogtied Razormane"] = {
65603,
},
["Verbündeten der Natur beschwören"] = {
65604,
},
["Keimende Saat"] = {
65605,
65624,
},
["Mondlichtheilung"] = {
65606,
},
["Synthebräubrille"] = {
65607,
},
["Razormane Dragging Aura"] = {
65608,
},
["w"] = {
65609,
},
["Razormane Dragging Trigger"] = {
65610,
},
["Stoffpuppe werfen"] = {
65611,
65613,
65614,
},
["Verderbtes Herz"] = {
65615,
300435,
},
["Hält Stoffpuppe"] = {
65616,
},
["Hold Ragdoll State"] = {
65617,
},
["Question Me"] = {
65618,
},
["Tritt mich"] = {
65619,
},
["Schlag mich"] = {
65620,
},
["Kitzle mich"] = {
65621,
},
["Dartols Rute"] = {
65622,
65752,
},
["Verneige dich vor mir"] = {
65623,
},
["Gütig"] = {
65628,
},
["Unnett"] = {
65629,
},
["Starfall State Visual"] = {
65630,
74265,
},
["Sonnig"] = {
65631,
},
["Eclipse Visual"] = {
65632,
},
["Arcane Cast Visual"] = {
65633,
},
["Charm Break Hardcoded"] = {
65634,
},
["Großer roter Elekk"] = {
65637,
},
["Schneller Mondsäbler"] = {
65638,
},
["Schneller roter Falkenschreiter"] = {
65639,
},
["Schnelles graues Ross"] = {
65640,
},
["Großer goldener Kodo"] = {
65641,
},
["Turboschreiter"] = {
65642,
},
["Schneller violetter Widder"] = {
65643,
},
["Schneller purpurfarbener Raptor"] = {
65644,
},
["Weißes Skelettschlachtross"] = {
65645,
},
["Schneller burgundfarbener Wolf"] = {
65646,
},
["Stinkbombe des Witzbolds"] = {
65649,
},
["Astranaar Sentinel Bowshot"] = {
65650,
},
["Stink Bomb Trigger"] = {
65652,
},
["Stink Bomb Missile"] = {
65653,
},
["Summon Doomchucker"] = {
65655,
},
["Summon Shade of the Kaldorei"] = {
65656,
65668,
65672,
65674,
65676,
},
["Forcecast Summon Shade of the Kaldorei"] = {
65657,
65678,
65679,
65680,
65681,
},
["Kein Banner"] = {
65659,
},
["Summon Kodo Part 2"] = {
65662,
},
["Call a Pack Kodo 2"] = {
65663,
},
["Gifthautraptor"] = {
65664,
65665,
65666,
},
["Mount Caravan Kodo Cue (Part 02)"] = {
65669,
},
["Blauer Kriegstreibstoff"] = {
65673,
},
["Aufgefüllt"] = {
65675,
65677,
71566,
},
["Kriegsbot"] = {
65682,
},
["Roter Kriegstreibstoff"] = {
65683,
},
["Essenz der Nacht"] = {
65684,
65827,
206462,
206466,
465251,
465278,
},
["[DND] Warbot Lightning"] = {
65685,
65718,
},
["Essenz des Lichts"] = {
65686,
65712,
65811,
220356,
},
["[DND] Warbot - Periodic Aura -  Lightning - Red"] = {
65687,
},
["Flooz Interrupt"] = {
65688,
},
["[DND] Warbot - Periodic Aura - Lightning Blue"] = {
65689,
},
["[DND] Warbot - Periodic Trigger - Blue"] = {
65690,
},
["[DND] Warbot - Periodic Aura - Blue"] = {
65691,
},
["Summon Burning Blade"] = {
65692,
},
["[DND] Warbot - Trigger - Move To Battle-Bot"] = {
65693,
},
["[DND] Warbot Melee"] = {
65694,
},
["Dismount Caravan Kodo Cue (Part 02)"] = {
65695,
},
["Summon Chase Target"] = {
65696,
65701,
96783,
96784,
96938,
96939,
},
["The Skunkworks/Silverwind Refuge: See Invisibility - Alliance"] = {
65697,
},
["[DND] Warbot - Periodic Aura - Red"] = {
65698,
},
["[DND] Warbot - Periodic Trigger - Red"] = {
65699,
},
["Flooz Test"] = {
65700,
},
["Summon Chase Targets Cue"] = {
65702,
96782,
},
["[DND] Warbot Suicide"] = {
65703,
},
["Gesichtsschmettern"] = {
65704,
96792,
131090,
},
["Flooz Impact"] = {
65706,
},
["[DND] Warbot Damage Self"] = {
65707,
},
["Attack Cue"] = {
65708,
70865,
96785,
115559,
},
["Bolyun's Camp: Invisibility 01"] = {
65709,
},
["Bolyun's Camp: Invisibility 02"] = {
65710,
},
["Hit Raider in the Face"] = {
65713,
96806,
},
["Bolyun's Camp: See Invisibility 01"] = {
65714,
},
["Bolyun's Camp: See Invisibility 02"] = {
65715,
},
["In a Bind: See Invisibility Switch 1"] = {
65716,
},
["In a Bind: See Invisibility Switch 2"] = {
65717,
},
["Tiefste Nacht"] = {
65724,
},
["[DND] Explosion"] = {
65725,
},
["Ashenvale Assassin Invis"] = {
65726,
},
["The Shrine of Aessina: Quest Phase Shift I"] = {
65727,
},
["Portaleffekt: Höllenfeuerhalbinsel, Allianz"] = {
65728,
},
["Portaleffekt: Höllenfeuerhalbinsel, Horde"] = {
65729,
},
["The Last Stand: Quest Complete"] = {
65731,
},
["The Shrine of Aessina: See Invisibility 01"] = {
65732,
},
["The Last Stand: Invisibility 01"] = {
65733,
},
["Cosmetic - Blacksmith Smoke (Chest)"] = {
65734,
},
["Schleichen des Assassinen"] = {
65736,
},
["Jinx's Goggles Dummy Aura"] = {
65738,
},
["Jinx' Elfendetektorstrahl"] = {
65739,
},
["Blutreißerbanner platzieren"] = {
65740,
},
["Wellspring Hovel: See Quest Invis 1"] = {
65742,
},
["Upper Deck - Chicken Mount"] = {
65744,
},
["Pfad des Cenarius"] = {
65745,
174063,
211370,
},
["Grelles Licht"] = {
65748,
137103,
137104,
137152,
},
["Tongas Führer beschwören"] = {
65751,
},
["Tongas Augen"] = {
65753,
},
["[DND] Warbot Attack Aura"] = {
65755,
},
["True Power of the Rod: See Invisibility 3 - Alliance"] = {
65756,
},
["True Power of the Rod: Character Force Cast From Gossip"] = {
65757,
},
["True Power of the Rod: Quest Invisibility 3"] = {
65758,
},
["Begin You're the Bomb!"] = {
65759,
},
["Summon Repurposed Shredder"] = {
65760,
},
["Extrascharfe Klauen"] = {
65762,
},
["Tongas Geist beschwören"] = {
65763,
},
["Force Master Ride Shredder"] = {
65764,
},
["Woge des Lichts"] = {
65766,
109186,
114255,
128654,
176640,
176666,
179112,
179113,
283587,
283590,
283598,
283617,
283619,
284530,
1247200,
},
["Lichtwoge"] = {
65767,
452339,
452340,
1251616,
1251621,
},
["Nachtwoge"] = {
65769,
254194,
254200,
254202,
254204,
270340,
270341,
361633,
},
["Summon Ashenvale Guardian 00"] = {
65770,
},
["Thunderhead Summit Quest Start"] = {
65771,
},
["Thunderhead Summit Quest Credit"] = {
65773,
},
["Schwarmskarabäus"] = {
65774,
},
["Säuregetränkte Mandibeln"] = {
65775,
},
["Rosa Kaugummikugel"] = {
65780,
65781,
},
["Rosa Kaugummikugel erschaffen"] = {
65782,
},
["Ogerpiñata"] = {
65783,
},
["On Route"] = {
65784,
},
["Generic Eject All Passengers"] = {
65785,
},
["Ein Haufen Süßigkeiten"] = {
65788,
1262890,
},
["Lichtkugel"] = {
65794,
},
["Entfesseltes Licht"] = {
65795,
68997,
68999,
177264,
264652,
264654,
334447,
},
["Nachtkugel"] = {
65796,
208862,
},
["Schredder betäuben"] = {
65803,
},
["Hordenbanner platzieren"] = {
65804,
248105,
},
["Summon Ashenvale Archers 00"] = {
65805,
},
["Ashenvale Archer Bowshot"] = {
65806,
},
["Entfesselte Nacht"] = {
65808,
},
["Starfall Effect"] = {
65822,
},
["Summon Ashenvale Archers 01"] = {
65823,
},
["Summon Ashenvale Archers 02"] = {
65824,
},
["Flughafenbanner"] = {
65825,
},
["Dockbanner"] = {
65826,
},
["Summon Ashenvale Guardian 01"] = {
65829,
},
["Summon Ashenvale Archers 03"] = {
65830,
},
["Bombenstatus: Exzellent"] = {
65831,
65898,
},
["Bombenstatus: 80%"] = {
65832,
},
["Bombenstatus: 60%"] = {
65833,
},
["Bombenstatus: 40%"] = {
65834,
},
["Bombenstatus: Kritisch"] = {
65835,
},
["Repurposed Shredder Exit Spell"] = {
65836,
},
["Rankenpeitsche"] = {
65837,
231454,
362934,
377559,
458493,
458497,
},
["Master Dummy 80%"] = {
65838,
},
["Master Dummy 60%"] = {
65839,
},
["Master Dummy 40%"] = {
65840,
},
["Master Dummy 20%"] = {
65841,
},
["Ekelhafte Sporen"] = {
65842,
},
["Summon Ashenvale Archers 04"] = {
65844,
},
["Summon Ashenvale Archers 05"] = {
65845,
},
["Summon Ashenvale Guardian 02"] = {
65846,
},
["Summon Ashenvale Guardian 03"] = {
65847,
},
["Summon Ashenvale Guardian 04"] = {
65848,
},
["Pilzkultur platzieren"] = {
65849,
},
["Summon Ashenvale Archers 06"] = {
65850,
},
["Summon Ashenvale Archers 07"] = {
65851,
},
["Summon Ashenvale Guardian 05"] = {
65852,
},
["Summon Ashenvale Guardian 06"] = {
65853,
},
["Insektenschwarm"] = {
65855,
83017,
114506,
114512,
114515,
118073,
125010,
165154,
182907,
210507,
215169,
247076,
353652,
415462,
},
["Schild des Lichts"] = {
65858,
252509,
252832,
252973,
},
["Permafrost"] = {
65872,
65882,
66185,
66193,
68786,
70326,
86081,
86082,
207200,
341932,
341933,
372736,
372739,
421173,
461089,
},
["Knockback Self"] = {
65873,
105528,
117525,
287141,
348481,
},
["Schild der Nacht"] = {
65874,
},
["Zwillingspakt"] = {
65875,
65876,
},
["Macht der Zwillinge"] = {
65879,
65916,
},
["Heilungsbombe"] = {
65886,
69361,
69554,
88394,
88395,
},
["Bombe reparieren"] = {
65887,
},
["Summon Ashenvale Archers 08"] = {
65888,
},
["Summon Ashenvale Archers 09"] = {
65889,
},
["Summon Ashenvale Archers 10"] = {
65890,
},
["Summon Ashenvale Archers 11"] = {
65891,
},
["Summon Ashenvale Archers 12"] = {
65892,
},
["Summon Ashenvale Archers 13"] = {
65893,
},
["Summon Ashenvale Guardian 07"] = {
65894,
},
["Summon Ashenvale Guardian 08"] = {
65895,
},
["Summon Ashenvale Guardian 09"] = {
65896,
},
["Summon Ashenvale Guardian 10"] = {
65897,
},
["Master Dummy Healed"] = {
65899,
},
["Summon Ashenvale Guardian 11"] = {
65900,
},
["Summon Ashenvale Guardian 12"] = {
65901,
},
["Summon Ashenvale Guardian 13"] = {
65902,
},
["Summon Ashenvale Guardian 14"] = {
65903,
},
["Summon Ashenvale Archers 14"] = {
65904,
},
["Summon Ashenvale Archers 15"] = {
65905,
},
["Summon Ashenvale Archers 16"] = {
65906,
},
["Summon Ashenvale Guardian 15"] = {
65907,
},
["Summon Ashenvale Guardian 16"] = {
65908,
},
["Summon Ashenvale Guardian 17"] = {
65909,
},
["Summon Ashenvale Guardian 18"] = {
65910,
},
["Heilfähigkeiten aktivieren"] = {
65911,
},
["Mondlicht"] = {
65912,
66164,
102479,
260478,
299283,
343028,
425004,
425006,
},
["Disable Shredder"] = {
65914,
},
["Remove Player Aura"] = {
65915,
},
["Magischer Hahn"] = {
65917,
66122,
66123,
66124,
},
["Verfolgende Stacheln"] = {
65920,
65921,
65922,
65923,
66169,
66170,
66181,
67470,
},
["Unerbittliche Gewalt"] = {
65925,
278662,
278670,
},
["Sturmangriffsbetäubung"] = {
65929,
},
["Face Nearest Player 2"] = {
65933,
},
["Creature - Emote - Belch"] = {
65937,
},
["Zoom 15"] = {
65942,
},
["Zoom 30"] = {
65944,
},
["Zoom 5"] = {
65945,
},
["Schnelligkeit der Val'kyr"] = {
65949,
},
["Berührung des Lichts"] = {
65950,
125561,
385349,
385352,
385354,
},
["Summon Gilnean Bloodhound"] = {
65953,
},
["Erfahrung"] = {
65964,
180419,
225517,
255249,
347495,
347496,
347497,
347498,
347499,
357445,
357447,
357448,
362986,
372463,
372464,
372466,
372924,
373417,
373418,
373419,
373420,
386816,
1270182,
},
["Cower + Fear"] = {
65965,
},
["Bamm Megabomb: Shooting - Cosmetic"] = {
65977,
},
["Waffe der Flammenzunge"] = {
65979,
78150,
78273,
160098,
160099,
318038,
319778,
334294,
420257,
420281,
1265363,
},
["Anub'arak taucht ab"] = {
65981,
},
["Gezeitensog"] = {
65984,
286991,
},
["Permanent Feign Death (Root Silence Pacify)"] = {
65985,
},
["Waffe des Mahlstroms"] = {
65986,
65988,
78152,
78153,
159513,
187880,
187881,
187890,
295547,
295548,
344179,
412692,
420263,
420266,
467442,
1219440,
},
["Samophlange Destruction"] = {
65996,
},
["VOLUNTARY Exit Spell"] = {
65999,
},
["People-Ported"] = {
66002,
},
["Hand des Schutzes"] = {
66009,
87772,
150630,
151703,
},
["Gefrierender Streich"] = {
66012,
},
["Durchdringende Kälte"] = {
66013,
70107,
70109,
370898,
372648,
378919,
381773,
431145,
},
["Verderbnis absorbieren"] = {
66015,
},
["Explode Shredder Mine"] = {
66016,
},
["Exploding Death"] = {
66022,
},
["Netzschredder"] = {
66024,
},
["Exploding Death Aura"] = {
66025,
},
["Netz verbrennen"] = {
66026,
},
["Forcecast Vengeance of Elune"] = {
66027,
},
["Gurgli"] = {
66030,
67370,
},
["Knockback Self 5"] = {
66033,
399938,
},
["Tür des Grabhügels von Ban'ethil öffnen"] = {
66039,
},
["Forcecast Summon Gilnean Bloodhound"] = {
66040,
},
["Lichtvortex"] = {
66046,
66048,
},
["Cosmetic - Fire Breath"] = {
66049,
},
["Frischer Hopfen aus Zwergenanbau"] = {
66050,
},
["Frischer Hopfen aus Goblinanbau"] = {
66051,
},
["Frischer Braufesthopfen"] = {
66052,
},
["Nachtvortex"] = {
66058,
66059,
341363,
341461,
341523,
341524,
},
["Creature Special 2 Dummy Cooldown"] = {
66061,
},
["Zwillingsstachel"] = {
66069,
66075,
},
["Griff der Natur"] = {
66071,
170856,
247563,
},
["Val'kyr Twins Hittin' Ya"] = {
66072,
66073,
},
["Portal Effect: Hellfire Peninsula - Fail - Too Low Level"] = {
66074,
},
["Bullet Summon Trigger"] = {
66077,
},
["Light Bullet Summon Effect"] = {
66078,
},
["Huntress Guardian Aura"] = {
66080,
},
["Huntress Guardian Effect"] = {
66082,
},
["Blitzschlagpfeile"] = {
66083,
66084,
66085,
66095,
},
["Hippogryph des Silberbunds"] = {
66087,
},
["Drachenfalke der Sonnenhäscher"] = {
66088,
},
["Streitross der Quel'dorei"] = {
66090,
},
["Falkenschreiter der Sonnenhäscher"] = {
66091,
},
["Schimmernder Wyrmling"] = {
66096,
66101,
66102,
},
["Rocket Scouting: Summon Short Range Goblin Probe"] = {
66106,
},
["Dark Bullet Summon Effect"] = {
66107,
},
["Riding Short Range Goblin Probe"] = {
66108,
},
["Rocket Scouting: Rocket Blast"] = {
66110,
},
["Hand der Freiheit"] = {
66115,
},
["Schlüssel halten"] = {
66119,
279898,
},
["Create Warsong Mark of Honor (Tie)"] = {
66126,
},
["Up, Up & Away!: Kill Credit + Explosion"] = {
66127,
},
["Spinnenraserei"] = {
66128,
66129,
},
["Forcecast Summon Sentinel Huntress"] = {
66130,
},
["Zwillingsempathie"] = {
66132,
66133,
},
["Goblin Escape Pods: Summons Controller"] = {
66136,
},
["Goblin Escape Pods: Summon Live Goblin Survivor"] = {
66137,
},
["Goblin Escape Pods: Summon Dead Goblin Survivor"] = {
66138,
},
["Creature - Ogre - Wear Pirate Hat (DGK)"] = {
66139,
},
["Light Bullet Summon Trigger"] = {
66140,
},
["Dark Bullet Summon Trigger"] = {
66141,
},
["Bomb-Throwing Monkey: Cosmetic Throw Bomb"] = {
66142,
},
["Do it Yourself: Cat's Mark - Sudsy"] = {
66146,
},
["Bullet Controller Periodic"] = {
66149,
},
["Bullet Controller Summon Periodicc Effect Light"] = {
66150,
},
["Bullet Controller Summon Effect Dark"] = {
66151,
},
["Bullet Controller Summon Periodic Trigger Light"] = {
66152,
},
["Bullet Controller Summon Periodic Trigger Dark"] = {
66153,
},
["Create Ship Schematics"] = {
66155,
},
["Ehrbarer Verteidiger"] = {
66157,
68652,
},
["Vengeance of Elune Water Visual"] = {
66163,
},
["Haftmine platzieren"] = {
66165,
},
["Cancel Vengeance of Elune"] = {
66166,
},
["Makabre Marionette"] = {
66175,
},
["Handschellen zerbrechen"] = {
66176,
},
["Konstante Rune"] = {
66187,
},
["Todesstoß (Schildhand)"] = {
66188,
283547,
},
["Pre Strike"] = {
66189,
},
["Activation Trigger"] = {
66194,
},
["Froststoß (Schildhand)"] = {
66196,
283530,
},
["Legionsflamme"] = {
66197,
66199,
66200,
66201,
66877,
184289,
184290,
457430,
457431,
},
["Auslöschen (Schildhand)"] = {
66198,
283522,
1264083,
},
["Signalhorn der Piraten erklingen lassen"] = {
66204,
},
["Immunity Trigger"] = {
66205,
},
["Level"] = {
66208,
},
["Jaraxxus' Berührung"] = {
66209,
},
["Fluch des Nethers"] = {
66210,
66211,
},
["Abzeichen der Frostwölfe"] = {
66213,
66214,
},
["Summon Tree Fire"] = {
66219,
66225,
},
["Jinx Timer"] = {
66220,
},
["Jinx zurücksetzen"] = {
66221,
},
["Zischel"] = {
66222,
},
["Meuterei abgeschlossen"] = {
66226,
},
["See Fire Pillar Portal"] = {
66234,
},
["Fleisch einäschern"] = {
66237,
66243,
},
["Teleport: Argentumturnier"] = {
66238,
},
["Banner des Argentumkreuzfahrers"] = {
66241,
},
["Brennendes Inferno"] = {
66242,
},
["Brockenfragmente"] = {
66247,
},
["Brockenschlag"] = {
66249,
145519,
},
["Truthahn herüberreichen"] = {
66250,
},
["Höllische Eruption"] = {
66252,
66253,
66255,
66258,
100749,
207881,
207883,
207887,
211457,
248253,
410020,
411647,
},
["Feuerzyklon beschwören"] = {
66254,
},
["Augenkanalisierung"] = {
66256,
},
["Gewürzbrotfüllung herüberreichen"] = {
66259,
},
["Kuchen herüberreichen"] = {
66260,
},
["Moosbeeren herüberreichen"] = {
66261,
},
["Süßkartoffeln herüberreichen"] = {
66262,
},
["Netherportal"] = {
66263,
66264,
66269,
104625,
104648,
150795,
150796,
150797,
155062,
186951,
224363,
233246,
233247,
267217,
267218,
303980,
303981,
303982,
303986,
303987,
418544,
1245168,
1251809,
1251814,
1256205,
},
["Zephyriumbomben"] = {
66265,
},
["Auto Speed Boost"] = {
66267,
},
["Zephyriumbombe platzieren"] = {
66268,
},
["Waptorfalle platzieren"] = {
66280,
},
["Windender Schmerzstachel"] = {
66281,
66283,
66285,
66316,
68727,
},
["Waptorfallenquietschen"] = {
66282,
},
["Fill the Waptor Twap"] = {
66286,
},
["Mistress of Pain Ride Vehicle"] = {
66287,
},
["Bauch voll mit Truthahn"] = {
66291,
},
["Bauch voll mit Süßkartoffeln"] = {
66292,
},
["Bauch voll mit Gewürzbrotfüllung"] = {
66293,
},
["Bauch voll mit Kuchen"] = {
66294,
},
["Bauch voll mit Moosbeeren"] = {
66295,
},
["Hupen"] = {
66298,
1219600,
1219601,
1219602,
1219603,
1219604,
},
["Radio"] = {
66299,
},
["Auf die Tube drücken"] = {
66300,
},
["Rolling with my Homies: Hot Rod - Knockback"] = {
66301,
},
["Pilgerkostüm"] = {
66303,
},
["Pilgerhut"] = {
66304,
},
["Goblinischer Alles-in-1-zigartiger Gürtelschocker"] = {
66306,
},
["Kürzlich erweckt"] = {
66311,
},
["Light Ball Passive"] = {
66312,
},
["Dark Ball Passive"] = {
66314,
},
["[DND] Spawn Grow"] = {
66321,
102754,
},
["Fourth and Goal: Summon Deathwing"] = {
66322,
},
["Nerubisches Graben"] = {
66324,
},
["Lord Jaraxxus Hittin' Ya Effect"] = {
66326,
},
["Lord Jaraxxus Hittin' Ya"] = {
66327,
},
["Send Local Event 21959 to Stonetalon Spider"] = {
66329,
},
["Erschütterndes Stampfen"] = {
66330,
97282,
102306,
223206,
},
["Pfählen"] = {
66331,
69062,
72669,
72670,
77235,
79444,
83783,
85816,
114974,
114980,
114987,
121247,
},
["Nerubischer Gräber"] = {
66332,
66333,
},
["Kuss der Herrin"] = {
66334,
66335,
66336,
66359,
66425,
},
["Majestätisches Auge von Zul"] = {
66338,
},
["Skarabäus beschwören"] = {
66339,
66340,
310660,
},
["Zur Hand springen"] = {
66342,
},
["Spectator - Force Chant"] = {
66345,
66348,
66349,
66350,
66352,
66353,
66354,
66355,
66356,
66357,
},
["Banner von Silbermond"] = {
66360,
},
["Banner der Argentumkreuzzugs"] = {
66361,
},
["Banner der Exodar"] = {
66362,
},
["Banner von Eisenschmiede"] = {
66363,
},
["Banner von Unterstadt"] = {
66365,
},
["Banner von Gnomeregan"] = {
66366,
},
["Banner von Sturmwind"] = {
66367,
},
["Banner von Darnassus"] = {
66368,
},
["Banner von Orgrimmar"] = {
66369,
},
["Banner von Donnerfels"] = {
66370,
},
["Banner von Sen'jin"] = {
66371,
},
["[DND] Pass The Cranberries Achievement"] = {
66372,
},
["[DND] Pass The Turkey Achievement"] = {
66373,
},
["[DND] Pass The Pie Achievement"] = {
66374,
},
["[DND] Pass The Stuffing Achievement"] = {
66375,
},
["[DND] Pass The Sweet Potatoes Achievement"] = {
66376,
},
["Shivanschlitzen"] = {
66378,
},
["[DND] Argent Raid - Spectator - Force Response - Salute"] = {
66382,
66383,
},
["[DND] Argent Raid - Spectator - Force Response - Cheer"] = {
66384,
66385,
},
["[DND] Argent Raid - Spectator - Force Response - Rude"] = {
66386,
66387,
},
["Die letzten Riten lesen"] = {
66390,
},
["Spectator - FX - Trigger - Fireworks - Orc"] = {
66391,
},
["Hot Rod"] = {
66392,
},
["Rolling with my Homies: Summon Hot Rod"] = {
66393,
},
["Argent Raid - Fireworks - Red"] = {
66400,
},
["Spectator - FX - Trigger - Fireworks - Human"] = {
66401,
},
["Argent Raid - Fireworks - Blue"] = {
66402,
},
["Rolling with my Homies: Invisibility 01 - \"Ace\""] = {
66403,
},
["Rolling with my Homies: Invisibility 02 - \"Gobber\""] = {
66404,
},
["Rolling with my Homies: Invisibility 03 - \"Izzy\""] = {
66405,
},
["Vom Schneebold getroffen!"] = {
66406,
},
["Einprügeln"] = {
66408,
},
["Argent Raid - Spectator - Master - FX - Fireworks"] = {
66409,
},
["Argent Raid - Spectator - Master - FX - Cheer"] = {
66410,
},
["Summon Tualiq Proxy"] = {
66411,
},
["Geist von Tualiq beschwören"] = {
66412,
},
["Argentumturniergreif beschwören"] = {
66413,
},
["Attack Me Periodic Aura"] = {
66416,
96781,
115599,
154970,
156403,
},
["Argent Raid - Spectator - Master - FX - Salute"] = {
66417,
},
["Argent Raid - Spectator - Master - FX - Rude"] = {
66420,
},
["Attack Me Cue"] = {
66421,
96780,
115598,
154969,
156402,
},
["Argent Raid - Spectator - Master - FX - Chant"] = {
66423,
66457,
66677,
},
["Just Got Mounted"] = {
66424,
96809,
115633,
},
["Attacker Just Left"] = {
66426,
96779,
115634,
},
["Beständiges Auge von Zul"] = {
66428,
},
["Geschicktes Auge von Zul"] = {
66429,
},
["Gezacktes Auge von Zul"] = {
66431,
},
["Zeitloser Schreckensstein"] = {
66432,
},
["Kraftvolles Auge von Zul"] = {
66434,
},
["Nebliges Auge von Zul"] = {
66435,
},
["Blitzendes Auge von Zul"] = {
66439,
},
["Strahlendes Auge von Zul"] = {
66441,
},
["Geladenes Auge von Zul"] = {
66442,
},
["Zerschmettertes Auge von Zul"] = {
66443,
},
["Trübes Auge von Zul"] = {
66445,
},
["Glänzender Kardinalsrubin"] = {
66446,
},
["Klobiger Kardinalsrubin"] = {
66447,
},
["Feingeschliffener Kardinalsrubin"] = {
66448,
},
["Präziser Kardinalsrubin"] = {
66450,
},
["Fragiler Königsbernstein"] = {
66452,
},
["Scheinender Kardinalsrubin"] = {
66453,
},
["Argent Raid - Spectator - Master - FX - Confetti"] = {
66460,
},
["Argent Raid - Spectator - Master - FX - Random All"] = {
66461,
},
["Player On Tournament Flying Mount"] = {
66475,
},
["Reichhaltiges Festmahl"] = {
66476,
66486,
},
["Festmahl"] = {
66477,
160744,
201599,
201600,
207073,
259451,
259459,
289535,
290464,
297058,
308457,
308460,
377897,
437093,
450523,
451937,
455403,
455404,
1217241,
1217247,
1217252,
},
["Sturmgeschmiedeten Marodeur beschwören"] = {
66491,
},
["Sturmgeschmiedete Maulwurfmaschine"] = {
66492,
},
["Teufelshitze"] = {
66493,
66494,
66519,
84390,
84391,
84392,
181188,
181190,
181193,
186554,
190080,
190081,
190083,
190086,
},
["Teufelsinferno"] = {
66495,
66496,
189813,
189814,
189815,
213860,
213861,
213862,
371761,
371762,
1223720,
1223725,
1225567,
1228238,
1228242,
1228243,
1228278,
1233007,
1233008,
1233009,
1233010,
1239260,
1239269,
1245384,
},
["Gediegener Fürstenzirkon"] = {
66497,
},
["Funkelnder Fürstenzirkon"] = {
66498,
},
["Stürmischer Fürstenzirkon"] = {
66499,
},
["Massiver Fürstenzirkon"] = {
66501,
},
["Glatter Königsbernstein"] = {
66502,
},
["Mystischer Königsbernstein"] = {
66505,
},
["Spiegelnder Königsbernstein"] = {
66506,
},
["Kraken Spawn Count"] = {
66507,
},
["Reset Cleanup"] = {
66508,
},
["Tiefenjomrungar beschwören"] = {
66510,
},
["Trommel schlagen"] = {
66512,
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
["Fel Inferno Trigger"] = {
66517,
},
["Luftschiffkanone"] = {
66518,
66529,
66655,
},
["Jadetiger"] = {
66520,
},
["Allianzschneehügel sehen"] = {
66522,
},
["Hordenschneehügel sehen"] = {
66523,
},
["Schwarzen Käfig öffnen"] = {
66531,
},
["Teufelsschock"] = {
66533,
187459,
220187,
222265,
238645,
240742,
240744,
242730,
},
["Brandstoffrakete"] = {
66541,
66542,
246445,
246446,
273727,
273728,
},
["Erinnerung beschwören"] = {
66543,
66545,
66691,
66692,
66694,
66695,
66696,
66697,
66698,
66699,
66700,
66701,
66702,
66703,
66704,
66705,
66706,
66707,
66708,
66709,
66710,
66711,
66712,
66713,
66714,
66715,
},
["Yellow Aura"] = {
66544,
},
["Beichten"] = {
66547,
66680,
},
["Wandelnder Alptraum"] = {
66552,
96757,
183404,
200243,
210068,
221057,
313274,
1253461,
1253462,
1253488,
1253491,
1254168,
},
["Stattlicher Schreckensstein"] = {
66554,
},
["Geläuterter Schreckensstein"] = {
66556,
},
["Veränderlicher Schreckensstein"] = {
66557,
},
["Schreckensstein des Verteidigers"] = {
66560,
},
["Schreckensstein des Wächters"] = {
66561,
},
["Geheimnisvoller Schreckensstein"] = {
66562,
},
["Gravierter Ametrin"] = {
66567,
},
["Tödlicher Ametrin"] = {
66568,
},
["Machtvoller Ametrin"] = {
66569,
},
["Verschleierter Schreckensstein"] = {
66570,
},
["Eigenwilliger Ametrin"] = {
66571,
},
["Geätzter Schreckensstein"] = {
66572,
},
["Glitzernder Schreckensstein"] = {
66573,
},
["Tollkühner Ametrin"] = {
66574,
},
["Akkurater Schreckensstein"] = {
66576,
},
["Ametrin des Champions"] = {
66579,
},
["Bruchfester Ametrin"] = {
66581,
},
["Prunkvoller Ametrin"] = {
66582,
},
["Wilder Ametrin"] = {
66583,
},
["Gewandter Ametrin"] = {
66584,
},
["Transparenter Ametrin"] = {
66585,
},
["Resoluter Ametrin"] = {
66586,
},
["Flammender Speer"] = {
66588,
75314,
99695,
116942,
225912,
277939,
},
["Create Item - Synthebrew Goggles"] = {
66592,
},
["Rolling with my Homies: Summon Ace"] = {
66597,
},
["Kraken Death Tooth Explosion"] = {
66598,
},
["Rolling with my Homies: Summon Gobber"] = {
66599,
},
["Rolling with my Homies: Summon Izzy"] = {
66600,
},
["Blue Aura"] = {
66601,
103053,
},
["Red Aura"] = {
66602,
},
["Gossip NPC Appearance - All, Argent Raid Spectator, Crusader"] = {
66603,
},
["Bilgewasserbukanier"] = {
66606,
70016,
70065,
},
["Argent Raid - Spectator - NPC Pennant"] = {
66608,
},
["Rolling with my Homies: Hot Rod - Exit Spell"] = {
66611,
},
["Schatten der Vergangenheit"] = {
66619,
},
["Alte Wunden"] = {
66620,
},
["Den Nebelrufer beschwören"] = {
66621,
},
["Wolkenaura"] = {
66625,
},
["Alliance Gunship Portal Click"] = {
66629,
},
["Allianzluftschiffportal"] = {
66630,
66634,
},
["Aufkochende Wut"] = {
66636,
},
["Hordeluftschiffportal"] = {
66637,
66640,
},
["Horde Gunship Portal Click"] = {
66638,
},
["Anklopfen"] = {
66639,
},
["Kriegshorn der Kvaldir"] = {
66642,
},
["Rolling with my Homies: Resummon Ace"] = {
66644,
},
["Rolling with my Homies: Resummon Gobber"] = {
66645,
},
["Rolling with my Homies: Resummon Izzy"] = {
66646,
},
["Argent Dungeon - Summon Champion - 01"] = {
66654,
},
["Transmutieren: Ametrin"] = {
66658,
66891,
},
["Transmutieren: Kardinalsrubin"] = {
66659,
66887,
},
["Transmutieren: Königsbernstein"] = {
66660,
66892,
},
["Erbeutetes Banner anzeigen"] = {
66661,
},
["Transmutieren: Schreckensstein"] = {
66662,
66890,
},
["Transmutieren: Fürstenzirkon"] = {
66663,
66888,
},
["Transmutieren: Auge von Zul"] = {
66664,
66784,
},
["Brennender Atem"] = {
66665,
66670,
166040,
166041,
233163,
294914,
294915,
316781,
382566,
392091,
392390,
},
["Riesige Zephyriumbombe"] = {
66669,
},
["Argent Dungeon - Summon Champion - 02"] = {
66671,
},
["Riesige Zephyriumexplosion"] = {
66672,
},
["Argent Dungeon - Summon Champion - 03"] = {
66673,
},
["Riesige Zephyriumbombe platzieren"] = {
66674,
},
["Memory Spawn Effect"] = {
66675,
},
["Flammender Zunder"] = {
66681,
66682,
66684,
66690,
426991,
},
["Massives Schmettern"] = {
66683,
88253,
88287,
129457,
151012,
151014,
151015,
168083,
182359,
235581,
267412,
271832,
355806,
365870,
365907,
404472,
407011,
407733,
412117,
434252,
1214754,
1230087,
1230089,
1230091,
1230144,
1231195,
1242095,
1242096,
1242097,
1242822,
1249206,
1331716,
},
["Quarry Banner Neutral Click"] = {
66686,
},
["Oil Rig Banner Neutral Click"] = {
66687,
},
["Arktischer Atem"] = {
66688,
66689,
72847,
72848,
},
["Argent Raid - HERALD - Announce Player"] = {
66716,
},
["Kraken Spear Quest Credit"] = {
66717,
},
["Argent Raid - HERALD - Pulse"] = {
66718,
},
["Segen des Friedens"] = {
66719,
},
["Brennende Wut"] = {
66721,
66895,
99233,
99371,
100926,
147703,
195813,
390404,
417561,
417633,
},
["Trading Up: Summon Spiny Raptor Egg - Master"] = {
66723,
},
["Sassy fährt"] = {
66724,
},
["Meteorfäuste"] = {
66725,
66765,
66808,
66809,
},
["Trading Up: Summon Spiny Raptor Egg"] = {
66726,
},
["Cluster Cluck: Wild Clucker Loot FX"] = {
66727,
},
["Circle the Wagons, Er... Boats: Fire Cannon - Effect"] = {
66728,
},
["Rotate 360"] = {
66730,
},
["Gefrierbrand"] = {
66731,
431103,
},
["Zurückspringen"] = {
66733,
},
["Verärgerten Kvaldir beschwören"] = {
66737,
},
["Nordmeermako beschwören"] = {
66738,
},
["Nordmeerdrescher beschwören"] = {
66739,
},
["Nordmeerblauhai beschwören"] = {
66740,
},
["Wasser beködern"] = {
66741,
456116,
},
["Köder nehmen"] = {
66742,
},
["Frosteruption"] = {
66743,
69168,
69169,
161816,
179156,
377608,
1313450,
},
["Den spieler die Totems zerstören lassen"] = {
66744,
},
["Summon Frost Burst Bunny"] = {
66746,
},
["Totem des Irdenen Rings"] = {
66747,
},
["Frostburn Aura"] = {
66748,
},
["Eisiger Boden"] = {
66757,
349050,
349053,
349139,
349150,
1236214,
},
["Betäubte Benommenheit"] = {
66758,
},
["Schild des Schwarzen Ritters"] = {
66763,
},
["Eye of Frost Beam Dummy 01"] = {
66764,
},
["Entfesselte Magie"] = {
66769,
69762,
93556,
204204,
},
["Heftiger Kopfstoß"] = {
66770,
},
["Earthquake Camera Shake"] = {
66772,
73238,
211965,
245935,
246247,
},
["Make Player Summon Shredder"] = {
66775,
},
["Neuprogrammierung"] = {
66778,
},
["The New You: Create Macaroons"] = {
66779,
},
["The New You: Create Shiny Bling"] = {
66780,
},
["The New You: Create Hip New Outfit"] = {
66781,
},
["The New You: Create Cool Shades"] = {
66782,
},
["Black Knight's Grave Credit"] = {
66785,
},
["Einen Schredder steuern"] = {
66787,
},
["Feuer speien"] = {
66796,
70356,
90076,
90077,
407389,
407390,
407391,
413692,
413693,
1216848,
1249236,
1249237,
1249238,
1256811,
1264136,
1266739,
1266745,
1294633,
},
["Todesdrang"] = {
66797,
},
["Todesfrist"] = {
66798,
67731,
67745,
},
["[DND] Argent Dungeon - Attack Herald - 03 - Feign Death"] = {
66804,
},
["Argent Raid - Spectator - Master - FX - Bunny - Random Target, Spell"] = {
66810,
},
["Motorsäge"] = {
66811,
83825,
},
["Argent Raid - Spectator - Master - FX - Bunny Aura - Random Target, Spell"] = {
66812,
},
["Ätzender Auswurf"] = {
66818,
66819,
166381,
166382,
1246621,
1246653,
},
["Geschmolzener Auswurf"] = {
66820,
66821,
98032,
98043,
387960,
1213688,
1213690,
1214035,
},
["Summon Sniper"] = {
66822,
},
["Paralysierendes Toxin"] = {
66823,
},
["Paralysierender Biss"] = {
66824,
162986,
},
["Arkanes Portal"] = {
66827,
215317,
215654,
215684,
215696,
215700,
215888,
215889,
215890,
215893,
215895,
305030,
387427,
387452,
387463,
387465,
387487,
387501,
400934,
},
["Uber Spell Controller"] = {
66829,
},
["Gefräßigen Worgen beschwören"] = {
66836,
},
["Ruf der Elemente"] = {
66842,
89631,
147815,
172830,
267060,
383011,
},
["Ruf der Urahnen"] = {
66843,
443450,
445624,
447206,
447244,
449468,
450511,
451031,
451137,
467646,
1238269,
},
["Ruf der Geister"] = {
66844,
256086,
},
["Ockerfarbenes Skelettschlachtross"] = {
66846,
},
["Gestreifter Dämmersäbler"] = {
66847,
},
["Summon Ravenous Worgen (Alternate Side)"] = {
66849,
},
["Enable Blades Cue"] = {
66852,
},
["Gilneas Prison - Periodic Dummy"] = {
66853,
},
["Close Escort: Summon Stone Trogg Rockmagus"] = {
66854,
},
["See Alliance Snow Mounds 2"] = {
66855,
},
["Kraken beschwören"] = {
66857,
},
["Fourth and Goal: Deathwing's Attack"] = {
66858,
},
["Quest Start Cue"] = {
66859,
66898,
66939,
},
["Energiesprung"] = {
66860,
},
["Forcecast Energy Jump"] = {
66861,
},
["Strahlen"] = {
66862,
66935,
126640,
129981,
129982,
207544,
284664,
337710,
443534,
454785,
455393,
460972,
1282458,
1296323,
1296324,
1296325,
1296326,
1296327,
1296328,
1296331,
1296332,
1296333,
1296334,
1296361,
1296362,
1296363,
1296398,
1333182,
},
["Klinge schleudern"] = {
66868,
},
["Brennende Galle"] = {
66869,
66870,
1294163,
1294177,
1294178,
1294182,
1294185,
1294187,
1294191,
1294192,
1295950,
},
["Brennender Biss"] = {
66879,
239523,
270280,
289484,
329424,
1290218,
},
["Schleimpfütze"] = {
66881,
66882,
66883,
70341,
70342,
70343,
70346,
160343,
160348,
221115,
221116,
221119,
221121,
223571,
223574,
223601,
226205,
254218,
331083,
404837,
404838,
404839,
406561,
406657,
406670,
406685,
406692,
406723,
411457,
413660,
432875,
432910,
432913,
436856,
436868,
},
["Quest Phase - Defend the Gates"] = {
66886,
},
["Granatenwerfer"] = {
66893,
280359,
280361,
280362,
},
["Gilneas Prison Periodic"] = {
66894,
},
["Granatenschaden"] = {
66896,
},
["Enable Grenades Cue"] = {
66897,
},
["Gunship Portal Click"] = {
66899,
131469,
131603,
},
["Paralysierendes Sprühen"] = {
66901,
},
["Brennendes Sprühen"] = {
66902,
},
["Argentumstreitross"] = {
66906,
},
["Argentumschlachtross"] = {
66907,
67466,
},
["Großartige Partyausstattung"] = {
66908,
},
["Blubberndes Getränk"] = {
66909,
75042,
},
["Eimer"] = {
66910,
75044,
93236,
},
["Tanzen"] = {
66911,
75046,
102295,
146573,
147696,
195831,
241843,
243089,
305757,
307537,
357452,
433086,
454570,
1266758,
},
["Hors D'oeuvres"] = {
66913,
},
["Gilneas - Quest - Gilneas Prison Periodic Forcecast"] = {
66914,
},
["Skin of His Teeth Complete"] = {
66915,
},
["Glücklicher Partygast"] = {
66916,
},
["Life Of The Party: Fireworks - Blue"] = {
66917,
},
["Life of the Party: Fireworks - Green"] = {
66918,
},
["Life of the Party: Fireworks - Red"] = {
66919,
},
["Venomhide Hatchling On Spawn"] = {
66924,
},
["Summon Ravenous Worgen (Alternate Side 2)"] = {
66925,
},
["Venomhide Raptor Spawn Check"] = {
66926,
},
["Life Of The Party: Outfit - Female"] = {
66927,
},
["Life of the Party: Outfit - Male"] = {
66928,
},
["Life of the Party: Paparazzi"] = {
66929,
},
["Life of the Party: Summon Disco Ball"] = {
66930,
},
["Life of the Party: Summon Bucket"] = {
66931,
},
["Remove Aura"] = {
66932,
151821,
154357,
156202,
},
["Enable Heal Cue"] = {
66938,
},
["Check Questgiver State"] = {
66942,
96109,
},
["Check Questgiver Periodic"] = {
66943,
96021,
},
["Ätzstoß"] = {
66954,
},
["Alliance Keep Banner Neutral Click"] = {
66955,
},
["Horde Keep Banner Neutral Click"] = {
66957,
},
["Churning Ground Visual"] = {
66969,
68302,
},
["Life of the Party: Outfit - Secondary"] = {
66985,
},
["Argent Dungeon - Get Player Count"] = {
66986,
},
["Pygmäenhelm"] = {
66987,
},
["Quest Phase - Victory Aura"] = {
66993,
},
["Kraken Death Tooth Explosion - Create Tooth"] = {
66994,
},
["Waltz Right In: Beam to Right Hand"] = {
66999,
},
["Crowleys Pferd beschwören"] = {
67001,
82992,
},
["Crowley Summon Initialize"] = {
67002,
},
["Summon Crowley (Mounted)"] = {
67003,
},
["Crowley Force Summon"] = {
67004,
},
["Zauberraubbug"] = {
67007,
},
["Fläschchen des Nordens"] = {
67019,
105618,
},
["Suprasplodierbrandsatz werfen"] = {
67020,
},
["Goblin schleppen"] = {
67032,
69619,
91695,
},
["Complete Isle of Conquest Daily quest"] = {
67033,
},
["Trigger 1"] = {
67036,
},
["Argent Squire/Gruntling - Mounting Check - Aura"] = {
67039,
},
["Kanalisierung des dunklen Ritualisten"] = {
67040,
},
["Robbing Hoods: Create Stolen Loot"] = {
67041,
},
["Aufheben oder Wegwerfen"] = {
67053,
},
["Ride Furien's Mount Aura"] = {
67054,
},
["Summon Furien's Mount"] = {
67055,
},
["Argentumpony einsetzen"] = {
67056,
},
["Force Master Ride Furien's Mount"] = {
67058,
},
["Ride Furien's Mount"] = {
67062,
},
["Königliche Mondgespinstrobe"] = {
67064,
67144,
},
["Königliche Mondgespinstarmschienen"] = {
67065,
67147,
},
["Merlins Robe"] = {
67066,
67146,
},
["Juwelenbesetzte Armschienen des Zauberers"] = {
67079,
67145,
},
["Verwunschene nerubische Brustplatte"] = {
67080,
67136,
},
["Schwarze Chitinarmschienen"] = {
67081,
67137,
},
["Drachenschuppenbrustplatte des Kreuzfahrers"] = {
67082,
67138,
},
["Drachenschuppenarmschienen des Kreuzfahrers"] = {
67083,
67143,
},
["Roben der Mondfinsternis"] = {
67084,
67140,
},
["Armschützer des Mondschattens"] = {
67085,
67141,
},
["Knochener Rittersbannpanzer"] = {
67086,
67142,
},
["Armschienen des schnellen Todes"] = {
67087,
67139,
},
["Brustplatte des Weißen Ritters"] = {
67091,
67130,
},
["Saronitschwertbrecher"] = {
67092,
67131,
},
["Titanklingenplatte"] = {
67093,
67132,
},
["Titanstachelschützer"] = {
67094,
67133,
},
["Sonnengeschmiedete Brustplatte"] = {
67095,
67134,
},
["Sonnengeschmiedete Armschienen"] = {
67096,
67135,
},
["Cosmetic - Immolation (Area)"] = {
67112,
},
["Item - Death Knight T9 Melee 2P Bonus"] = {
67115,
},
["Unheilige Macht"] = {
67117,
91107,
316977,
316978,
},
["Item - Death Knight T9 Melee 4P Bonus"] = {
67118,
},
["Item - Death Knight T9 Tank 2P Bonus"] = {
67119,
},
["Item - Death Knight T9 Tank 4P Bonus"] = {
67120,
},
["Item - Druid T9 Feral 2P Bonus"] = {
67121,
},
["Firework Effect 1"] = {
67122,
},
["Item - Druid T9 Feral 4P Bonus"] = {
67123,
},
["Explosives Firework 2"] = {
67124,
},
["Item - Druid T9 Balance 2P Bonus (Moonfire)"] = {
67125,
},
["Item - Druid T9 Balance 4P Bonus (Starfire)"] = {
67126,
},
["Item - Druid T9 Restoration 2P Bonus (Healing Touch)"] = {
67127,
},
["Item - Druid T9 Restoration 4P Bonus (Rejuvenation)"] = {
67128,
},
["Item - Hunter T9 2P Bonus"] = {
67150,
},
["Item - Hunter T9 4P Bonus (Steady Shot)"] = {
67151,
},
["Item - Mage T9 2P Bonus"] = {
67164,
},
["Item - Mage T9 4P Bonus (Fireball, Frostbolt, Frostfire Bolt, and Arcane Blast)"] = {
67185,
},
["Item - Paladin T9 Tank 2P Bonus"] = {
67186,
},
["Item - Paladin T9 Tank 4P Bonus"] = {
67187,
},
["Item - Paladin T9 Retribution 2P Bonus (Righteous Vengeance)"] = {
67188,
},
["Item - Paladin T9 Retribution 4P Bonus (Judgment)"] = {
67189,
},
["Item - Paladin T9 Holy 2P Bonus (Avenging Wrath)"] = {
67190,
},
["Item - Paladin T9 Holy 4P Bonus (Flash of Light)"] = {
67191,
},
["Item - Priest T9 Shadow 2P Bonus (Vampiric Touch)"] = {
67193,
},
["Springbrunnen des Lichts"] = {
67194,
71864,
71866,
102405,
},
["Klingensalve"] = {
67195,
67199,
67200,
77744,
77745,
77751,
148962,
148963,
214164,
214165,
214166,
325056,
325057,
325058,
325074,
325082,
329103,
},
["Lichtregen"] = {
67196,
67197,
102406,
102407,
1240098,
1240100,
1240152,
1260602,
1260603,
1260612,
},
["Item - Priest T9 Shadow 4P Bonus (Mind Flay)"] = {
67198,
},
["Item - Priest T9 Healing 2P Bonus (Prayer of Mending)"] = {
67201,
},
["Item - Priest T9 Healing 4P Bonus (Divine Aegis and Empowered Renew)"] = {
67202,
},
["Item - Rogue T9 2P Bonus (Rupture)"] = {
67209,
},
["Item - Rogue T9 4P Bonus (Hemorrhage, Sinister Strike, Backstab, and Mutilate)"] = {
67211,
},
["Explosiver Schlag"] = {
67219,
},
["Item - Shaman T9 Enhancement 2P Bonus (Stormstrike)"] = {
67220,
},
["Item - Shaman T9 Enhancment 4P Bonus (Stormstrike)"] = {
67221,
},
["Item - Shaman T9 Restoration 2P Bonus (Riptide)"] = {
67225,
},
["Item - Shaman T9 Restoration 4P Bonus (Chain Heal)"] = {
67226,
},
["Item - Shaman T9 Elemental 2P Bonus (Flame Shock)"] = {
67227,
},
["Item - Shaman T9 Elemental 4P Bonus (Lava Burst)"] = {
67228,
},
["Item - Warlock T9 2P Bonus"] = {
67230,
},
["Item - Warlock T9 4P Bonus (Immolate, Corruption, and Unstable Affliction)"] = {
67231,
},
["Spielen"] = {
67232,
90347,
342222,
342568,
419974,
423134,
465639,
},
["Item - Warrior T9 Melee 2P Bonus (Berserker Stance and Battle Stance)"] = {
67234,
},
["Entwurzeln"] = {
67252,
212786,
212788,
264038,
275720,
276028,
278849,
418030,
1244277,
1244278,
1244316,
1244318,
1244325,
1255205,
1287091,
},
["Schlüssel zur Violetten Zitadelle erschaffen"] = {
67253,
},
["Finale Meditation"] = {
67255,
},
["Item - Warrior T9 Melee 4P Bonus (Bonus Crit)"] = {
67268,
},
["Item - Warrior T9 Tank 2P Bonus (Taunt)"] = {
67269,
},
["Item - Warrior T9 Tank 4P Bonus (Shield Block)"] = {
67273,
},
["Summon Furien's Mount II"] = {
67277,
},
["Rebel Cannon Effect"] = {
67278,
},
["Rebellenkanone"] = {
67279,
},
["Dolchwurf"] = {
67280,
177093,
272379,
369781,
},
["Inside the Strip Mine"] = {
67286,
},
["Notify Explosives"] = {
67287,
},
["Summon Dragonhawk II Aura"] = {
67293,
},
["Shoot Me Cue"] = {
67294,
},
["Argent Dungeon - Summon Champion Retainer Wave"] = {
67295,
},
["Bootsfeuer"] = {
67302,
},
["Force Master Ride Furien's Mount II"] = {
67321,
},
["Goblinisches Lichtbogenschweißgerät"] = {
67324,
67325,
67326,
},
["Müde"] = {
67334,
67401,
68852,
283321,
1287968,
},
["Kanonenbootfallteleport"] = {
67335,
},
["Frostwyrm des unerbittlichen Gladiators"] = {
67336,
},
["Elune Cathedral Kill Credit"] = {
67342,
},
["Elune Temple Kill Credit"] = {
67343,
},
["Elune Sanctuary Kill Credit"] = {
67344,
},
["Argent Dungeon - Champion - NPC Pennant Selector"] = {
67347,
},
["Hiergeblieben"] = {
67348,
},
["Geschossen werden"] = {
67349,
},
["Summon Josiah"] = {
67350,
},
["Focused Eyebeam Dummy Buff"] = {
67351,
},
["Force Cast Summon Josiah"] = {
67352,
},
["Pull-to"] = {
67357,
99020,
},
["Türfeuer"] = {
67359,
},
["Neuverfleischlichung"] = {
67362,
},
["C-14 Gaussgewehr"] = {
67366,
},
["Neuverfleischlicht"] = {
67367,
},
["Zur Bank laufen"] = {
67368,
68849,
},
["Gurglifokus"] = {
67369,
},
["Pyrit greifen"] = {
67372,
},
["Knappe ist müde"] = {
67374,
},
["Knappe holt Post"] = {
67376,
},
["Knappe kauft ein"] = {
67377,
},
["Passagier auswerfen"] = {
67393,
78643,
},
["Argent Dungeon - Summon Boss 4"] = {
67396,
},
["Zergling Rush"] = {
67397,
},
["Zergling Periodic"] = {
67398,
},
["Zergling Passive"] = {
67399,
},
["Zergling Attack"] = {
67400,
},
["Melonen ausquetschen"] = {
67402,
},
["Elunes Spiegelbild"] = {
67404,
68708,
},
["Elune Palace Kill Credit"] = {
67405,
},
["Disciple of Elune Invisibility Q1"] = {
67406,
},
["Bloodfang Lurker - Jump"] = {
67408,
},
["Hauchdünner Vortex"] = {
67409,
},
["Irrwischvortex beschwören"] = {
67410,
},
["Geistersiphon"] = {
67411,
1239739,
1239740,
1299316,
1299317,
},
["Windiger Vortex"] = {
67412,
463170,
},
["Pfeilschnelles Jungtier"] = {
67413,
},
["Deviatjungtier"] = {
67414,
},
["Jungtier aus Gundrak"] = {
67415,
},
["Springendes Jungtier"] = {
67416,
},
["Obsidianjungtier"] = {
67417,
},
["Ravasaurusjungtier"] = {
67418,
},
["Scharfzähniges Jungtier"] = {
67419,
},
["Razzashijungtier"] = {
67420,
},
["Stürmischer Vortex"] = {
67421,
},
["Heulender Vortex"] = {
67422,
},
["Wogender Vortex"] = {
67423,
},
["Brodelnder Vortex"] = {
67425,
},
["Leaping Hatchling Jump"] = {
67427,
},
["Leaping Hatchling Periodic"] = {
67428,
},
["Leaping Hatchling Wander"] = {
67429,
},
["Leaping Hatchling Jump to Master"] = {
67430,
},
["Quest Kill Credit"] = {
67431,
},
["Vortexstein erschaffen"] = {
67432,
},
["Goblin Escape Pods: Trade Prince Controller Aura"] = {
67433,
},
["Leine"] = {
67434,
75237,
234094,
265901,
265994,
267300,
267302,
268629,
268643,
268645,
},
["Hobarts Geniale Kappe der Schergentäuschung"] = {
67435,
},
["Sprengstoffsabotage"] = {
67438,
},
["Iron Ingot Cleanup"] = {
67464,
},
["Iron Ingot Cleanup Master"] = {
67465,
},
["Force Player to Get Rid of Ingots"] = {
67467,
},
["Betrunkenes Übergeben"] = {
67468,
},
["Black Knight Invis"] = {
67469,
},
["See Black Knight Invis"] = {
67471,
},
["Werkzeugset zum Tresorknacken"] = {
67476,
},
["[DND] Herald Face Black Knight"] = {
67482,
},
["The Great Bank Heist: Summon Bunny Vehicle"] = {
67488,
},
["Tresor geknackt!"] = {
67492,
},
["The Great Bank Heist: Power Correct"] = {
67493,
},
["The Great Bank Heist: Power Incorrect"] = {
67494,
},
["The Great Bank Heist: Bunny - Drill Aura"] = {
67495,
},
["The Great Bank Heist: Bunny - Explosives Aura"] = {
67496,
},
["The Great Bank Heist: Bunny - Listen Aura"] = {
67497,
},
["The Great Bank Heist: Bunny - Lockpick Aura"] = {
67498,
},
["The Great Bank Heist: Bunny - G-Ray Aura"] = {
67499,
},
["Create Raging Vortex Gem"] = {
67500,
},
["Summon Raging Vortex"] = {
67501,
},
["Timer"] = {
67502,
104949,
104981,
105130,
105279,
105596,
114428,
116423,
125753,
141557,
141577,
141578,
141579,
141580,
141581,
141582,
141583,
141584,
141585,
141586,
141588,
141589,
141590,
142039,
142087,
142088,
153405,
154131,
167159,
224614,
317440,
319124,
319862,
332919,
333212,
355879,
356896,
356900,
358558,
376975,
376981,
412302,
412303,
412304,
412305,
412306,
412307,
412308,
412309,
412412,
412673,
468673,
1250658,
},
["Rebellenmut"] = {
67503,
},
["Summon Raging Vortex Vehicle"] = {
67504,
},
["Tobender Vortex"] = {
67505,
},
["Zeit abgelaufen!"] = {
67506,
},
["Sprengpellets"] = {
67508,
},
["Force Master Ride Raging Vortex"] = {
67509,
},
["Ride Raging Vortex"] = {
67510,
},
["Kaja'mitbohrer"] = {
67522,
},
["Ohr-O-Skop"] = {
67524,
},
["Infinifaltdietrich"] = {
67525,
},
["Unglaublicher G-Strahl"] = {
67526,
},
["Onyxpanther"] = {
67527,
},
["Verhexung der Besserung"] = {
67534,
67535,
},
["Kalythas Ring finden"] = {
67536,
},
["Munition auffüllen"] = {
67538,
77313,
},
["Frostsphäre"] = {
67539,
},
["Überrollwurf"] = {
67546,
67550,
67560,
67730,
67821,
},
["Essenz der Val'kyr entfernen"] = {
67547,
},
["Black Hole State (Black Knight grave)"] = {
67549,
},
["Argent Raid - Spectator - Master - FX - Salute (Random Player)"] = {
67551,
},
["Blütenkaskade"] = {
67554,
},
["The Great Bank Heist: Vault Interact"] = {
67555,
},
["Kochmütze"] = {
67556,
91154,
266304,
266454,
275060,
321173,
344100,
409057,
},
["Deaktivierter Argentumteleport"] = {
67565,
67566,
},
["Summon Goblin Surveyor"] = {
67569,
},
["Feldmesser eskortieren"] = {
67570,
},
["Survey the Land Quest Start"] = {
67571,
},
["Vortex End"] = {
67572,
},
["Von Anub'arak verfolgt"] = {
67574,
},
["Willenskraftentzug"] = {
67576,
},
["Blitzgranate"] = {
67578,
},
["The Great Bank Heist: Vehicle Exit Spell"] = {
67579,
},
["Summon Shade of Hate"] = {
67581,
},
["Nördliche Untersuchung"] = {
67582,
},
["Westliche Untersuchung"] = {
67583,
},
["Östliche Untersuchung"] = {
67584,
},
["Nördliche Untersuchung abgeschlossen"] = {
67585,
},
["Westliche Untersuchung abgeschlossen"] = {
67586,
},
["Östliche Untersuchung abgeschlossen"] = {
67587,
},
["Untersuche"] = {
67588,
},
["Survey Pulse"] = {
67589,
},
["Segen der Peitschennarbe"] = {
67591,
},
["Giftflasche"] = {
67594,
67701,
78704,
78705,
146307,
},
["Knockback Periodic"] = {
67601,
99908,
},
["Raging Vortex Knockback"] = {
67605,
},
["Coliseum 5 Tank Trinket"] = {
67653,
},
["Mana Mana"] = {
67666,
},
["Coliseum 5 Healer Trinket"] = {
67667,
},
["Flüchtige Macht"] = {
67669,
67736,
67744,
71579,
},
["Coliseum 5 CasterTrinket"] = {
67670,
},
["Coliseum 5 Melee Trinket"] = {
67672,
},
["Gate Phase"] = {
67673,
},
["Kabummbomben"] = {
67682,
},
["Gastlichkeit"] = {
67684,
311316,
317040,
},
["Mechanische Schwierigkeiten"] = {
67685,
},
["He slimed me"] = {
67687,
},
["Tüftelei"] = {
67688,
},
["Geisterhafte Fehlzündung"] = {
67689,
},
["Smoke (scale x2.00)"] = {
67690,
},
["Den Sturm besänftigen"] = {
67692,
139830,
},
["Black Knight Res"] = {
67693,
},
["Verteidigungstaktiken"] = {
67694,
},
["Replace Phase Mod"] = {
67697,
},
["Item - Coliseum 25 Normal Healer Trinket"] = {
67698,
},
["Item - Coliseum 25 Normal Melee Trinket"] = {
67702,
},
["Vorbild"] = {
67703,
67708,
67772,
67773,
},
["Erinnerung der Toten"] = {
67704,
},
["Toten Arelas Hellstern wiedererwecken"] = {
67705,
},
["Regenerate Vortex"] = {
67707,
},
["Item - Coliseum 25 Normal Caster Trinket"] = {
67712,
},
["Flammenpartikel"] = {
67713,
343230,
},
["Flammensäule"] = {
67714,
67760,
77970,
77971,
77973,
77995,
77998,
78006,
78010,
78017,
151623,
151626,
164546,
171110,
171111,
},
["Toten Jaeren Sonnenschwur wiedererwecken"] = {
67715,
},
["Auf Kalytha abgestimmt"] = {
67717,
},
["Eskalation"] = {
67723,
67739,
},
["Eskalierende Macht"] = {
67726,
67740,
},
["Verhärtende Rüstung"] = {
67728,
67742,
},
["Alle Frostfelder zerstören"] = {
67732,
},
["Opfer darbieten"] = {
67733,
},
["Cosmetic - Blue Beam Channel"] = {
67734,
},
["Aufsteigender Zorn"] = {
67737,
67738,
67746,
67747,
120935,
167148,
195944,
195945,
421994,
1271687,
1271783,
1271788,
1271796,
},
["Vehikel zerstören"] = {
67748,
},
["Ghulexplosion"] = {
67751,
67754,
70787,
},
["Item - Coliseum 25 Heroic Healer Trinket"] = {
67752,
},
["Item - Coliseum 25 Heroic Caster Trinket"] = {
67758,
},
["Flammensplitter"] = {
67759,
430346,
},
["Force Cast - Summon Crowley's Horse"] = {
67766,
},
["Göttliche Stärkung"] = {
67768,
},
["Rauch von Elunes Kohlenbecken"] = {
67770,
},
["Item - Coliseum 25 Heroic Melee Trinket"] = {
67771,
},
["Dimensionsfalter: K3"] = {
67775,
67790,
},
["Crowley's Detect Invisibility"] = {
67784,
},
["Elunes Kriegsritual"] = {
67785,
},
["Satyr Saber Offering"] = {
67786,
},
["Elunes Blitz"] = {
67787,
},
["Elune's Missile Impact"] = {
67788,
},
["Phase - Quest Zone-Specific 04"] = {
67789,
},
["Insektenverwandlung"] = {
67794,
},
["Gravitationsgürtel"] = {
67795,
},
["Käfer zerstampfen"] = {
67800,
},
["Entweihungsarm"] = {
67802,
67803,
196179,
},
["Lauerer angreifen"] = {
67805,
},
["Mentale Auseinandersetzung"] = {
67806,
},
["Summon Gilnean Mastiff"] = {
67807,
},
["Biss des Todes"] = {
67808,
67820,
},
["Dummkopf"] = {
67809,
},
["Mentaler Kampf"] = {
67810,
79674,
79675,
},
["Dino Meat Credit"] = {
67817,
},
["Silithid Meat Credit"] = {
67818,
},
["Silithid Egg Credit"] = {
67819,
},
["Kakerlake beschwören"] = {
67822,
},
["Zum Tode verurteilt"] = {
67823,
127275,
217389,
1263355,
},
["Gnomische Denkkappe"] = {
67824,
},
["Jeeves"] = {
67826,
68067,
},
["Dummy Riding Aura"] = {
67828,
},
["Beschwörungsritual"] = {
67829,
74793,
202604,
306801,
327032,
1250707,
1250762,
1250805,
1250842,
},
["Gebleichtes Schädelgeschoss"] = {
67831,
},
["Summon Swoop Nest"] = {
67832,
},
["Boreanische Tundra"] = {
67834,
258517,
258585,
},
["Sholazarbecken"] = {
67835,
258522,
258590,
},
["Eiskrone"] = {
67836,
258524,
258592,
385135,
455239,
},
["Sturmgipfel"] = {
67837,
258523,
258591,
455241,
},
["Heulender Fjord"] = {
67838,
258518,
258586,
},
["Gedankenkontrollhelm"] = {
67840,
183481,
},
["Spirit Beam"] = {
67841,
},
["Persönlichen arkanen Assistenten beschwören"] = {
67842,
},
["Forcecast Summon Personal Arcane Assistant"] = {
67843,
},
["Goblin Escape Pods: Summon Trade Prince Gallywix"] = {
67845,
},
["[DND] Salute Trag"] = {
67846,
},
["Quest Phase 01"] = {
67851,
},
["Quest Phase 02"] = {
67852,
},
["Quest Phase 03"] = {
67853,
},
["Quest Phase 04"] = {
67854,
},
["Niedergetrampelt"] = {
67867,
67868,
123847,
173349,
289212,
369074,
374122,
1246151,
1249135,
1254942,
},
["Klopfen"] = {
67869,
277615,
430982,
431653,
431656,
431658,
1254510,
},
["Lebendiger Zorn"] = {
67887,
},
["Sturzflieger-Ei platzieren"] = {
67893,
},
["Summon Swoop Egg"] = {
67894,
},
["Despawn Early Adoption Bunny"] = {
67895,
},
["Despawn Player KC Bunny"] = {
67897,
},
["Summon Swoop"] = {
67904,
},
["Complete Early Adoption"] = {
67911,
},
["Early Adoption Kill Credit"] = {
67912,
},
["Summon Snapjaw Basilisk"] = {
67913,
},
["Summon Mortar bunny"] = {
67914,
},
["Mörsergeschoss"] = {
67916,
},
["Nitrokaliumbananen"] = {
67917,
},
["[DND] NPC - Check Target Aura"] = {
67918,
},
["Explodierende Bananen"] = {
67919,
},
["Wurmlochgenerator: Nordend"] = {
67920,
},
["Arkane Aufladung beschwören"] = {
67922,
},
["Target Mortar Barrage"] = {
67923,
},
["Cosmetic - Enslave Chains Self New (Lord Jaraxxus)"] = {
67924,
},
["Arcane Detection Pulse"] = {
67926,
},
["Schwelender Stein"] = {
67927,
},
["Mörserschaden"] = {
67928,
},
["Summon Animate Besalt Chunk"] = {
67950,
},
["Summon Besalt Bunny"] = {
67960,
67961,
67962,
},
["Verzweifelte Härte"] = {
67963,
},
["Besalt Bunny Spell Spawner"] = {
67964,
},
["Priester abwerfen"] = {
68007,
},
["Summon Spotlight"] = {
68041,
},
["Begin Korrah's Tour"] = {
68045,
},
["Korrahs Hippogryphen beschwören"] = {
68046,
},
["Evol Fingers: Shadow Bolt - Cosmetic"] = {
68047,
},
["Persistent Dirt"] = {
68048,
},
["Force Master Ride Korrah's Mount"] = {
68049,
},
["Ride Korrah's Mount"] = {
68050,
},
["Jeeves Abschied"] = {
68052,
},
["Fizz Lighter: Fireball - Cosmetic"] = {
68053,
},
["Dringende Angelegenheiten"] = {
68054,
},
["Schneller Wolf der Horde"] = {
68056,
},
["Schnelles Ross der Allianz"] = {
68057,
},
["Summon Famished Bonepaw"] = {
68058,
},
["Miner Troubles: Summon Frightened Miner"] = {
68059,
},
["Miner Troubles: Despawn Frightened Miner"] = {
68060,
},
["Miner Troubles: Quest Accept"] = {
68061,
},
["Miner Troubles: Frightened Miner Controller Aura"] = {
68062,
},
["Miner Troubles: Quest Complete"] = {
68063,
},
["Miner Troubles: Summon Ore Cart"] = {
68064,
},
["Miner Troubles: Ore Cart Transform"] = {
68065,
},
["Miner Troubles: New Miner from Gossip"] = {
68069,
},
["Summon Citizen and Worgen"] = {
68070,
80281,
},
["Miner Troubles: Whisper to Controller on Combat Return"] = {
68071,
},
["Miner Troubles: Summon Chunk of Kaja'mite"] = {
68072,
},
["Miner Troubles: Chunk of Kaja'mite Ride Ore Cart on Spawn"] = {
68074,
},
["Kanone reparieren"] = {
68077,
68078,
124801,
124810,
},
["Create Naga Costume"] = {
68079,
},
["Anomalie"] = {
68080,
68976,
378966,
1263441,
},
["Unterirdisch"] = {
68081,
},
["Mörser feuern!"] = {
68083,
},
["Clear Val'kyr Touch of Light/Dark"] = {
68084,
},
["Nagaverkleidung"] = {
68086,
68165,
68167,
},
["Gerechter Bürger"] = {
68087,
},
["Nagaodem"] = {
68121,
},
["Miner Troubles: Ore Cart Chain"] = {
68122,
},
["Schiffeversenker beschwören"] = {
68129,
},
["Donnerschlag"] = {
68163,
198599,
198605,
215429,
215430,
215553,
374185,
374214,
374215,
374216,
374217,
374218,
374219,
374220,
374761,
374767,
374772,
376668,
376669,
376829,
377078,
377080,
387125,
397740,
397923,
399507,
399605,
430013,
430038,
437717,
437719,
437730,
437743,
455094,
462763,
},
["Glyphe 'Donnerschlag'"] = {
68164,
68166,
115942,
},
["Slitherblade Trident Aura"] = {
68171,
},
["Dreizack werfen"] = {
68173,
179335,
202206,
210248,
267800,
270972,
284702,
297951,
299791,
302912,
398784,
399979,
455021,
},
["Neptulons Segen"] = {
68174,
},
["Servant Kill Credit"] = {
68175,
},
["Servant Kill Credit - Female"] = {
68176,
},
["Berührung der Naga"] = {
68177,
},
["Class Training Credit Effect"] = {
68179,
},
["Class Training Credit Periodic"] = {
68180,
},
["Slitherblade Staff Aura"] = {
68181,
},
["Geröll entfernen"] = {
68182,
},
["Passagier 1 absetzen"] = {
68183,
77946,
259104,
452050,
1218980,
},
["Sturmschutz"] = {
68185,
392241,
},
["Anub'arak Scarab Achievement 10"] = {
68186,
},
["Weißes Schlachtross des Kreuzfahrers"] = {
68187,
},
["Schwarzes Schlachtross des Kreuzfahrers"] = {
68188,
},
["Essenz des Eises"] = {
68189,
},
["Rubble Explosion"] = {
68191,
},
["Rubble Frag 00"] = {
68192,
},
["Boden zerstören"] = {
68193,
},
["Eadric Achievement"] = {
68197,
},
["Rubble Frag 01"] = {
68199,
},
["Rubble Frag 02"] = {
68200,
},
["Neptulons Tafel erschaffen"] = {
68201,
},
["Summon Tablet Fragment 01"] = {
68202,
},
["Summon Tablet Fragment 02"] = {
68203,
},
["Summon Tablet Fragment 03"] = {
68204,
},
["Summon Tablet Fragment 04"] = {
68205,
},
["Confessor Achievement"] = {
68206,
},
["Nagaverkleidung ausziehen"] = {
68210,
},
["Unkrautvernichter"] = {
68211,
68212,
68213,
68824,
114427,
},
["Weed Whacker: Channel Beam"] = {
68214,
},
["Weed Whacker: Despawn Weed Whacker Channel Bunny"] = {
68215,
},
["Weed Whacker: Summon Weed Whacker Channel Bunny"] = {
68216,
},
["Weed Whacker: Weed Whacker Channel Bunny Ride Character on Spawn"] = {
68217,
},
["Mit knapper Not"] = {
68218,
},
["Krennan retten"] = {
68219,
68228,
},
["Mount Hydronis"] = {
68220,
},
["Graumähnes Pferd rufen"] = {
68221,
},
["Summon Hydronis"] = {
68222,
},
["Vehicle Enter Dummy - LAB"] = {
68223,
},
["Force Master Ride Lord Hydronis"] = {
68224,
},
["Ride Lord Hydronis"] = {
68225,
},
["Weed Whacker: Plant Burst"] = {
68226,
},
["Weed Whacker: Plant Burst Controller"] = {
68227,
},
["Quest Invisibility Detection 1"] = {
68229,
89366,
},
["Capturing The Unknown: Bunny 1 Invis & State Visual"] = {
68231,
},
["Forcecast Summon Greymane's Horse"] = {
68232,
},
["Summon Weeping Soul"] = {
68233,
},
["Forcecast Mastiff"] = {
68234,
},
["Commandeered Cannon Effect"] = {
68236,
},
["Cosmetic - Caster Dummy Attack 1H"] = {
68241,
},
["Phase - Quest Zone-Specific 1"] = {
68243,
70889,
},
["Idle .5 sec"] = {
68245,
},
["De-leet Naga"] = {
68247,
},
["Wassergeschoss"] = {
68250,
396783,
},
["+10 alle Werte"] = {
68251,
},
["Alptraumträne"] = {
68253,
},
["Goblin Escape Pods: Thermohydratic Flippers Visual"] = {
68256,
},
["Don't Go Into The Light!: Dummy back to the Doc"] = {
68257,
},
["Thermohydraulische Flossen"] = {
68258,
},
["Attack 1H plus Aggro"] = {
68259,
68262,
},
["Script Invis Detect"] = {
68261,
},
["Strangle Vine: Strangle Cover"] = {
68264,
},
["Strangle Vine: Strangle Ride Vehicle"] = {
68267,
},
["Cosmetic - Arcane Force Shield (Green)"] = {
68268,
},
["Burnination"] = {
68277,
73671,
134907,
},
["Fire Bad"] = {
68278,
},
["Capturing The Unknown: AICast to Player"] = {
68279,
},
["HGK Schnappblitz"] = {
68280,
68281,
},
["Weed Whacker: Summon Orc Hunter 01"] = {
68286,
},
["Weed Whacker: Summon Orc Hunter 02"] = {
68287,
},
["Weed Whacker: Quest Complete"] = {
68289,
},
["Egelverseuchung"] = {
68290,
},
["Blutgefüllten Egel erschaffen"] = {
68291,
},
["Summon Blood-filled Leech"] = {
68292,
},
["Bloody Leech Cover"] = {
68293,
},
["Strangle Vine: Entangling Roots Visual"] = {
68295,
},
["Capturing The Unknown: KTC Snapflash Effect"] = {
68296,
},
["Summon Kodo Concoction"] = {
68304,
},
["Infrared = Infradead: SI:7 Assassin Aura"] = {
68322,
},
["Wütendes Kodo anlocken"] = {
68324,
},
["Transform Recovering Kodo"] = {
68325,
},
["Infrared = Infradead: Heat Signature Aura - Humanoid (80%)"] = {
68327,
},
["Portal nach Dalaran"] = {
68328,
71512,
181008,
200186,
209812,
215151,
230156,
396418,
},
["DanTeleport"] = {
68329,
},
["Gnomeningenieurskunst verlernen"] = {
68333,
},
["Gobliningenieurskunst verlernen"] = {
68334,
},
["Infrared = Infradead: Summon Orc Scout"] = {
68336,
},
["Infrared = Infradead: Despawn Orc Scout"] = {
68337,
},
["Orcischer Späher"] = {
68338,
},
["Infrared = Infradead: Quest Accept"] = {
68344,
},
["Infrared = Infradead: Quest Complete"] = {
68345,
},
["Infrared = Infradead: New Orc Scout from Gossip"] = {
68346,
},
["Summon Automated Lab Transport"] = {
68348,
},
["Capturing The Unknown: Remove See Invis 1"] = {
68349,
},
["Cast Venomhide Counter"] = {
68350,
},
["Tiefenzwielichtschlange"] = {
68351,
},
["Summon Fertile Mound"] = {
68353,
},
["Summon Fertile Mound Focus"] = {
68354,
},
["Samenkörner einpflanzen"] = {
68355,
336256,
},
["Core Flush"] = {
68356,
},
["Destroyed Vehicle Achievement"] = {
68357,
},
["Feed Meat Visual"] = {
68358,
95967,
},
["Feed Silithid Egg Visual"] = {
68359,
},
["Feed Silithid Meat Visual"] = {
68360,
},
["Driving Credit"] = {
68362,
68363,
68364,
68365,
},
["Bomb Credit"] = {
68366,
68367,
},
["Turn On Lights"] = {
68368,
},
["Summon Azsharite Core"] = {
68370,
},
["Infrared = Infradead: Orc Scout on Despawn or Death"] = {
68371,
},
["Summon Hobgoblin Pusher"] = {
68374,
},
["Push Me"] = {
68375,
},
["Infrarot-Hitzebrille"] = {
68376,
69303,
77396,
77397,
78049,
78050,
396079,
},
["Trägt riesige Zephyriumladungen"] = {
68377,
},
["Core Delivery Quest Credit"] = {
68379,
},
["Überhitzend"] = {
68380,
466753,
},
["Summon Kolkar Centaur Mount"] = {
68381,
},
["Summon Kolkar Centaur"] = {
68382,
},
["Force Master Ride Kolkar Centaur"] = {
68383,
},
["Ride Kolkar Centaur"] = {
68384,
},
["Speer platzieren"] = {
68385,
386825,
},
["Precious Cargo: Quest Accept"] = {
68386,
},
["Gyrochoppa!"] = {
68387,
},
["Schleuder von Astranaar"] = {
68388,
},
["Periodic Overheat"] = {
68389,
},
["I sploded"] = {
68393,
},
["Gräber taucht ab"] = {
68394,
},
["Instakill Dark Val'kyr"] = {
68400,
},
["Instakill Light Val'kyr"] = {
68401,
},
["Aura State Vulnerable"] = {
68402,
},
["Aura State Raid Encounter"] = {
68403,
},
["Meet Me Up Top: Quest Accept"] = {
68407,
},
["Warchief's Revenge: Quest Accept"] = {
68408,
},
["Warchief's Revenge: To the Wild Overlook Aura"] = {
68409,
},
["Wasserelementar absorbieren"] = {
68411,
},
["Absorb Water Elemental Credit"] = {
68412,
},
["Wie ein Schwamm!"] = {
68413,
},
["Spear Kill Credit"] = {
68414,
},
["Verderbte Wut"] = {
68415,
1309670,
},
["Wrapping Paper - Dummy Spell"] = {
68417,
},
["Empty Wrapper - Dummy Spell"] = {
68418,
},
["Absorb Water Elemental Channel"] = {
68419,
},
["Force Reaction Magram"] = {
68420,
},
["Meet Me Up Top: Quest Phase Controller Aura"] = {
68421,
},
["Brühenden Wasserlord beschwören"] = {
68422,
},
["Wilfreds Portal"] = {
68424,
},
["Meet Me Up Top: Quest Complete"] = {
68425,
},
["Zyklon der Elemente"] = {
68436,
},
["Warchief's Revenge: On Quest Abandon"] = {
68438,
},
["Warchief's Revenge: On NPC Goal Complete"] = {
68439,
},
["Knien"] = {
68442,
101394,
104978,
105591,
114045,
114247,
115368,
120415,
125920,
142479,
152029,
153964,
185585,
194836,
197227,
216481,
234219,
234220,
234221,
259299,
311758,
312008,
313220,
316094,
317228,
317229,
325061,
343497,
343499,
350625,
350627,
429175,
1235420,
1264544,
1279134,
},
["Trunkenes Ausweichen"] = {
68443,
101293,
127967,
},
["Geist des Sturms"] = {
68451,
},
["Geist des Meers"] = {
68452,
},
["Erschütterungen des Kataklysmus"] = {
68454,
},
["Force Reaction Gelkis"] = {
68455,
},
["Festungskanone"] = {
68458,
},
["Lurking Spider Forcecast"] = {
68468,
},
["Summon Lurking Spider"] = {
68469,
},
["[ph] Looking for Love"] = {
68470,
68471,
},
["[ph] Perfume In Love"] = {
68472,
},
["Lanze entfernen"] = {
68474,
},
["Force Reaction Gelkis 4"] = {
68475,
},
["Maraudon Quest Invisibility Detection 1"] = {
68477,
},
["Perfume Periodic Aura"] = {
68478,
},
["Cologne Periodic Aura"] = {
68479,
},
["Phase - Quest Zone-Specific 05"] = {
68480,
},
["Phase - Quest Zone-Specific 06"] = {
68481,
},
["Phase - Quest Zone-Specific 07"] = {
68482,
},
["Phase - Quest Zone-Specific 08"] = {
68483,
},
["Warchief's Revenge: Rope Ladder A"] = {
68488,
},
["Warchief's Revenge: Rope Ladder B"] = {
68489,
},
["Entweihte Relikte zerstören"] = {
68490,
},
["Summon Forsaken Assassin"] = {
68491,
},
["Forcecast Summon Forsaken Assassin"] = {
68492,
},
["[ph] Exotic Perfume"] = {
68494,
},
["Bullet Aggro"] = {
68497,
},
["OOX Lift Off"] = {
68499,
},
["Back Door Job"] = {
68502,
},
["[ph] Exotic Cologne"] = {
68513,
},
["Anub'arak Scarab Achievement 25"] = {
68515,
},
["[DND] Summon Bunny"] = {
68516,
},
["Dämon Beherrschen"] = {
68524,
},
["Lord Azrethoc bezaubern"] = {
68525,
},
["Immun gegen Parfüm"] = {
68529,
},
["Immun gegen Duftwasser"] = {
68530,
},
["Schäbiger Zaubererhut"] = {
68531,
},
["Dressed to Impress Credit Force Cast"] = {
68536,
},
["Dressed to Impress Credit"] = {
68537,
},
["Dressed to Impress Force Cast Aura"] = {
68543,
},
["Lord Azrethocs Tiefe"] = {
68545,
},
["Schattenfackel"] = {
68548,
232504,
},
["Shadow Torch Effect"] = {
68549,
},
["Dan's Clear Vehicle"] = {
68550,
},
["Dans Schild des Rächers"] = {
68551,
},
["Ride Karnum's Mount Aura"] = {
68553,
},
["Summon Karnum's Mount"] = {
68554,
},
["Fass aufgestellt"] = {
68555,
},
["Force Master Ride Karnum's Mount"] = {
68556,
},
["Ride Karnum's Mount"] = {
68557,
},
["Gilneas - Quest - Abomination Kill Me"] = {
68558,
},
["Gilneas - Horrid Abomination Explosion"] = {
68560,
},
["Generic Dummy  - (Infinite) - LAB"] = {
68561,
},
["Mischung werfen"] = {
68564,
338147,
338148,
},
["Concoction Impact"] = {
68568,
},
["Siren Kill Credit"] = {
68570,
},
["Cosmetic - Green Radiation (Whole Body)"] = {
68571,
},
["Nach Hause fliegen"] = {
68577,
199465,
199466,
},
["Stärke des Roggens"] = {
68578,
},
["Karnum's Mount Bombing Aura"] = {
68579,
},
["Energy Jump 2"] = {
68583,
},
["Forcecast Energy Jump 2"] = {
68584,
},
["Meeresgigantenexplosion"] = {
68585,
},
["Verführerisches Parfüm"] = {
68589,
68641,
},
["Aegis des Champions"] = {
68595,
},
["Gilneas - Quest - Save James"] = {
68596,
},
["Gilneas - Quest - Save Cynthia"] = {
68597,
},
["Gilneas - Quest - Save Ashley"] = {
68598,
},
["Vehicle Exit Dummy (Seat 2) - LAB"] = {
68599,
},
["Maschinisten bewußtlos schlagen"] = {
68600,
},
["Summon Arcane Detonation"] = {
68601,
},
["Arcane Detonation Aura"] = {
68603,
},
["Arcane Detonation Trigger"] = {
68606,
},
["Verführerisches Parfümspray"] = {
68607,
},
["[DND] Summon Love is in the Air Add"] = {
68610,
},
["Arcane Detonation Targetting"] = {
68612,
},
["Konzentriertes unwiderstehliches Duftwasser verschütten"] = {
68614,
68934,
},
["Argent Raid - Spectator - Alliance Cheer"] = {
68616,
},
["Argent Raid - Spectator - Horde Cheer"] = {
68617,
},
["Nagaverkleidung ablegen"] = {
68619,
},
["Fluch der Worgen"] = {
68630,
68631,
69123,
69587,
},
["Summon Personal Godfrey"] = {
68632,
},
["Summon Personal Krennan"] = {
68633,
},
["Summon Personal Greymane"] = {
68634,
},
["Forcecast Summon Personal Godfrey"] = {
68635,
},
["Forcecast Summon Personal Greymane"] = {
68636,
},
["Forcecast Summon Personal Krennan"] = {
68637,
},
["Worgen Intro Completion"] = {
68638,
68643,
},
["Forcecast Worgen Intro Completion"] = {
68639,
},
["Immune Shackle/Stun"] = {
68642,
},
["[DND] Love is in the Air Boss Validate Area"] = {
68644,
},
["Raketenpack"] = {
68645,
68721,
69188,
69193,
72359,
73077,
77814,
77816,
110054,
},
["Fire Puzzle Credit"] = {
68648,
},
["Frost Puzzle Credit"] = {
68649,
},
["Arcane Puzzle Credit"] = {
68650,
},
["Shadow Puzzle Credit"] = {
68651,
},
["See Quest Invis 1"] = {
68653,
69723,
69949,
73147,
75577,
77639,
77650,
77667,
78038,
78526,
78944,
78946,
79771,
80438,
80759,
80831,
80915,
81802,
82210,
82225,
83303,
83723,
83850,
84021,
84347,
84435,
84595,
84637,
84892,
84893,
85001,
85002,
85087,
86637,
88176,
88507,
88583,
89974,
92359,
92430,
92896,
97741,
98536,
98605,
98675,
99150,
100709,
102868,
102869,
103398,
103974,
104018,
104334,
105001,
105025,
105525,
106035,
106101,
107496,
109268,
113193,
119404,
},
["Haufen Fleisch gegessen"] = {
68654,
},
["Force Player to Get Rid of Meat"] = {
68655,
},
["Secret of Azsharite Kill Credit"] = {
68656,
},
["Netzkanonenschuss"] = {
68658,
},
["Zap Me"] = {
68661,
},
["Schockpistole"] = {
68664,
},
["Destabilisierung"] = {
68665,
394644,
394648,
},
["Forcecast Energized"] = {
68666,
},
["Verstärkung rufen"] = {
68668,
111755,
111756,
158701,
167979,
167980,
192072,
192073,
196563,
239954,
242717,
287133,
332076,
},
["Angriffsbefehl"] = {
68672,
264302,
},
["Raufer beschwören"] = {
68673,
68674,
68679,
196880,
},
["Windjägerin beschwören"] = {
68675,
},
["Rückzugsbefehl"] = {
68676,
},
["Zentaurischen Kommandanten beschwören"] = {
68677,
},
["Heilung ordern"] = {
68680,
},
["Arcane Puzzle Credit Forcecast"] = {
68681,
},
["Angriffsmastiffs rufen"] = {
68682,
},
["Frost Stone Aura"] = {
68688,
},
["Ride Jankie's Mount Aura"] = {
68689,
},
["Fire Stone Aura"] = {
68690,
},
["Shadow Stone Aura"] = {
68691,
},
["Summon Jankie's Mount"] = {
68693,
},
["See Shadow Portal"] = {
68694,
},
["See Fire Portal"] = {
68695,
},
["See Frost Portal"] = {
68696,
},
["Frostportal"] = {
68697,
},
["Feuerportal"] = {
68698,
1301470,
},
["Force Master Ride Jankie's Mount"] = {
68700,
},
["Ride Jankie's Mount"] = {
68701,
},
["Parfümschwaden"] = {
68704,
},
["Azsharite Experiment 01 Kill Credit"] = {
68705,
},
["Melkins' Dummy"] = {
68706,
},
["Forcecast Cataclysm I"] = {
68709,
69027,
},
["Schrumpfifiziert"] = {
68710,
},
["Force Reaction Magram 4"] = {
68713,
},
["Force Reaction Magram Zone"] = {
68714,
},
["Force Reaction Magram 4 Zone"] = {
68715,
},
["Raffinerie"] = {
68719,
68722,
},
["Steinbruch"] = {
68720,
68723,
197081,
197082,
},
["Force Reaction Gelkis Zone"] = {
68724,
},
["Force Reaction Gelkis 4 Zone"] = {
68725,
},
["Eine Ratte reiten"] = {
68726,
},
["Huschen"] = {
68728,
265780,
},
["Summon Centaur Aura"] = {
68729,
},
["Ertrinkt"] = {
68730,
89662,
},
["Rescue Drowning Victim Dummy"] = {
68731,
},
["Agogridon Kill Credit"] = {
68734,
},
["Ertrinkenden Wachmann retten"] = {
68735,
},
["Ertrinkende Miliz retten"] = {
68736,
},
["Save Drowning Militia Effect"] = {
68737,
68738,
},
["Drowning Militia Dummy"] = {
68739,
},
["Drowning Vehicle Exit Dummy"] = {
68740,
68741,
},
["Interact Dummy"] = {
68742,
68743,
142439,
443158,
1259454,
1291131,
},
["Fall to Death Portal"] = {
68744,
},
["De-Shrunk"] = {
68745,
},
["Giant Stomp"] = {
68746,
},
["Giant Forcecast"] = {
68747,
},
["Forcecast Unleashed Magic"] = {
68748,
},
["Quest Phase 05"] = {
68750,
},
["[PH] Love is in the Air Boss Perfume Periodic"] = {
68751,
},
["Läuten"] = {
68752,
135456,
135822,
260289,
268833,
279725,
305058,
305059,
305062,
305063,
305064,
305065,
307434,
308244,
308582,
309575,
316947,
317238,
320514,
327357,
327358,
327361,
345528,
351673,
351724,
351726,
351727,
351729,
351730,
351731,
351732,
353440,
356500,
356502,
356504,
1266314,
},
["Buzzer Forcecast"] = {
68765,
},
["Tuskarrdrachen"] = {
68767,
},
["Kleiner Schimmel"] = {
68768,
},
["Kleiner elfenbeinfarbener Raptor"] = {
68769,
},
["Death to Agogridon Complete"] = {
68770,
},
["Gefrorene Klinge schmieden"] = {
68774,
},
["Unterkühlende Welle"] = {
68778,
159322,
337049,
337053,
371976,
405412,
405415,
405416,
},
["Raptor Vocalization Helmet"] = {
68779,
},
["Gefrorenes Gesicht"] = {
68780,
68781,
},
["Streitkolben der Frosterben schmieden"] = {
68785,
},
["Zurückeroberten Donnerschlag beschwören"] = {
68787,
},
["Saronit werfen"] = {
68788,
68789,
1261281,
1261282,
1261286,
1261292,
1261294,
1261295,
1261299,
1261335,
1262049,
1272183,
1272761,
1272776,
1278303,
},
["Saronitfels"] = {
68792,
68794,
68795,
},
["Magiebann"] = {
68793,
},
["Player Opens Raptor Cage"] = {
68796,
},
["Kanalisierung der Seelenwache"] = {
68797,
},
["Konzentriertes verführerisches Parfüm verschütten"] = {
68798,
68927,
},
["Parfüm werfen"] = {
68799,
},
["Timer für Flammenatem"] = {
68800,
},
["Raptor Cage: Cue from Player"] = {
68801,
},
["Up, Up & Away!: Summon Sling Rocket - Character"] = {
68804,
},
["Raketenschleuder"] = {
68805,
},
["Up, Up & Away!: Force Cast from Rocket Sling"] = {
68806,
},
["Spektraltigerjunges"] = {
68810,
},
["Up, Up & Away!: Force Cast from Sling Rocket"] = {
68813,
},
["Up, Up & Away!: Quest Accept"] = {
68815,
},
["Periodically Spew Blood from Mouth"] = {
68816,
},
["Up, Up & Away!: Summon Sling Rocket - Trade Prince Gallywix"] = {
68817,
},
["Up, Up & Away!: Force Cast from Trade Prince Gallywix"] = {
68819,
},
["Brunnen der Seelen"] = {
68820,
68853,
68854,
68863,
158798,
182149,
195092,
206507,
206939,
208536,
208803,
227719,
296956,
296961,
1250543,
1250544,
1250545,
1250969,
1250980,
1251600,
},
["Kettenreaktion"] = {
68821,
195418,
195419,
278309,
278310,
},
["Cue from Rocket to Player"] = {
68822,
},
["Cue from Player to Raptors"] = {
68823,
},
["Orc Scout: Threat"] = {
68830,
},
["Soulguard Channel Beam02"] = {
68834,
},
["Instabiles Totem der Verbrennung"] = {
68835,
},
["Cancel Player Vehicle Aura"] = {
68836,
},
["Warchief's Revenge: Rope Ladder A - Cover"] = {
68838,
},
["Korrumpierte Seele"] = {
68839,
200674,
296295,
387121,
387130,
392269,
392305,
},
["Warchief's Revenge: Rope Ladder B - Cover"] = {
68840,
},
["Duftwässerchen werfen"] = {
68841,
},
["Instabiler Elementar entfesselt!"] = {
68842,
68880,
68901,
68919,
},
["Instabile Feuervergeltung"] = {
68843,
},
["Periodically Play Attack Anim"] = {
68845,
},
["Korrumpierte Seele entziehen"] = {
68846,
},
["Instabile Feuernova"] = {
68847,
},
["Knockdown Stun"] = {
68848,
},
["Grunzling holt Post"] = {
68850,
},
["Grunzling kauft ein"] = {
68851,
},
["Well of Souls Soul Visual"] = {
68855,
126262,
200521,
},
["Summon Mini Elemental - Fire"] = {
68856,
},
["Well of Souls Periodic Visual Effect"] = {
68857,
68859,
68860,
200522,
200523,
200524,
},
["Purple Banish Visual"] = {
68862,
},
["Neu Vernähen"] = {
68864,
},
["Zündet diese Kerze an"] = {
68865,
},
["Seelensturm"] = {
68870,
68872,
68886,
68896,
68897,
68898,
68904,
68905,
68906,
68907,
68921,
68925,
69008,
154967,
154971,
154973,
154976,
155105,
155106,
155109,
330716,
330720,
341913,
341914,
357986,
357987,
1288806,
1288872,
1288880,
1288896,
1288897,
1288907,
1288939,
1288948,
1303552,
1303554,
1303555,
},
["Klagende Seelen"] = {
68871,
68873,
68875,
68876,
68899,
68912,
236072,
236075,
242609,
},
["Instabiles Totem des heilenden Flusses"] = {
68874,
},
["Summon Mini Elemental - Air"] = {
68877,
},
["Summon Mini Elemental - Water"] = {
68878,
},
["Instabile Wasservergeltung"] = {
68879,
},
["Instabile Wassernova"] = {
68881,
},
["Den Trottel zum Schweigen bringen"] = {
68884,
},
["Den Trottel bemitleiden"] = {
68885,
},
["Nachtelfirokesen beschwören"] = {
68887,
},
["Instabiles Totem der Steinhaut"] = {
68891,
},
["Irokesenmaximum"] = {
68892,
},
["Summon Mini Elemental - Earth"] = {
68894,
},
["Instabile Erdvergeltung"] = {
68900,
},
["Instabile Erdnova"] = {
68902,
},
["Pferd gefügig machen"] = {
68903,
},
["Rope in Horse"] = {
68908,
},
["Instabiles Totem des stürmischen Zorns"] = {
68910,
},
["Summon Gurgll"] = {
68911,
},
["Instabile Luftvergeltung"] = {
68915,
},
["Mountain Horse Dummy"] = {
68916,
},
["Mountain Horse Credit"] = {
68917,
},
["Forcecast Player to Taunt Bulldozer"] = {
68918,
},
["Capturing The Unknown: See Invis Area Master"] = {
68920,
},
["Instabile Luftnova"] = {
68922,
},
["Den Dozer verärgern"] = {
68923,
},
["Druidenmutation"] = {
68929,
},
["Brut von Onyxia"] = {
68930,
},
["Druid Morph Periodic Trigger"] = {
68931,
68977,
},
["Totem des stürmischen Zorns"] = {
68933,
},
["It's A Town-In-A-Box: Town-In-A-Box Plunger - Effect 1"] = {
68935,
},
["Capturing The Unknown: Remove See Invis 2"] = {
68936,
},
["Capturing The Unknown: Remove See Invis 4"] = {
68937,
},
["It's A Town-In-A-Box: Town-In-A-Box Plunger - Cover"] = {
68938,
},
["Entfesselte Seelen"] = {
68939,
68967,
68979,
},
["Rope Channel"] = {
68940,
108102,
},
["Capturing The Unknown: Remove See Invis 3"] = {
68943,
},
["Bulldozer Exorcism Kill Credit"] = {
68944,
},
["Zum Lager zurückkehren"] = {
68945,
},
["Unwiderstehliches Duftwasser"] = {
68946,
68947,
},
["Unwiderstehliches Duftwasserspray"] = {
68948,
},
["Cataclysm Forcecast"] = {
68954,
},
["Instabile Reaktion"] = {
68957,
461763,
461766,
},
["Waffe entzünden"] = {
68959,
68960,
124086,
124090,
},
["[DND] Lingering Fumes Targetting (starter)"] = {
68965,
},
["[DND] Love is in the Air Boss Trigger Vial Bunny"] = {
68966,
},
["Wache des Horts beschwören"] = {
68968,
},
["Argent Tournament Alliance Event Counter"] = {
68971,
},
["To The Cliffs: Quest Accept"] = {
68973,
},
["Bastia reiten"] = {
68974,
73531,
},
["Garstigkeit"] = {
68975,
},
["Schinder"] = {
68978,
},
["Unbarmherziger Winter"] = {
68981,
68983,
69780,
69781,
72259,
163326,
163327,
184637,
184639,
196770,
196771,
211793,
283559,
283560,
283561,
284349,
284352,
316794,
362542,
362543,
362545,
391934,
391946,
417338,
417350,
417411,
417416,
417419,
459189,
459190,
459191,
1233152,
1240264,
1240265,
1240266,
1243159,
},
["Phantomschlag"] = {
68982,
},
["Summon Arcane Construct"] = {
68990,
},
["Finstere Pfade"] = {
68992,
279042,
},
["Instabiler Lichtbrunnen"] = {
68993,
},
["Flayed Alive"] = {
68995,
84560,
},
["Zwei Gestalten"] = {
68996,
},
["Arkanes Chaos"] = {
68998,
371688,
384249,
398939,
398940,
398977,
406854,
406858,
406859,
406860,
406862,
406864,
406865,
},
["Argent Tournament Horde Event Counter"] = {
69000,
},
["Welpling von Onyxia"] = {
69002,
69004,
69005,
69006,
},
["[DND] Argent Tournament - Event Controller - Alliance"] = {
69003,
},
["[DND] Argent Tournament - Event Controller - Horde"] = {
69007,
},
["Explosiver Beschuss"] = {
69009,
},
["Dem Tode nah!"] = {
69010,
},
["Explosives Sperrfeuer"] = {
69011,
69012,
69015,
69019,
69263,
79567,
79655,
432332,
432333,
432334,
432419,
433361,
1252410,
},
["Don't Go Into The Light!: Quest Complete"] = {
69013,
},
["Leichenteleporter"] = {
69016,
},
["Explodierende Kugel"] = {
69017,
},
["Don't Go Into The Light!: Summon Doc Zapnozzle"] = {
69018,
},
["Auto Grow + Speed Boost"] = {
69020,
},
["Mächtiger Tritt"] = {
69021,
},
["Überbrückungskabel"] = {
69022,
},
["Gespiegelte Seele"] = {
69023,
69034,
69048,
69051,
},
["Giftmüll"] = {
69024,
70274,
73999,
83019,
315900,
315904,
316247,
316249,
316252,
316253,
},
["Eye of Frost Beam Dummy 02"] = {
69025,
},
["Eye of Frost Beam Dummy 03"] = {
69026,
},
["Verfolgungsverwirrung"] = {
69029,
},
["Val'kyr Target Search"] = {
69030,
},
["Eye of Frost Beam Aura 01"] = {
69032,
},
["Eye of Frost Beam Aura 02"] = {
69033,
},
["Eye of Frost Beam Aura 03"] = {
69036,
},
["Val'kyr beschwören"] = {
69037,
71843,
71844,
84162,
198179,
198526,
198527,
198528,
198530,
274599,
355051,
459155,
459156,
459157,
459179,
},
["[DND] Love is in the Air Boss Trigger Vial Bunny B"] = {
69038,
},
["[DND] Holiday - Love is in the Air Boss - Bunny Lockdown"] = {
69039,
},
["Don't Go Into The Light!: Initial Placement Teleport"] = {
69040,
},
["Raketenbeschuss"] = {
69041,
72587,
81529,
84763,
87226,
121961,
176624,
188719,
197016,
197017,
212772,
223431,
223432,
271731,
271732,
271734,
271737,
271763,
280154,
294103,
294111,
294112,
294128,
301517,
301526,
301532,
301549,
301550,
466421,
466434,
466437,
466438,
470977,
470978,
472867,
473277,
473279,
473550,
473553,
473556,
473557,
473558,
474052,
474064,
1216113,
1216416,
1216417,
1216455,
1216460,
1216525,
1216526,
1216531,
1216661,
1220490,
1286917,
},
["Zeit ist Geld"] = {
69042,
1225537,
1225540,
1225542,
},
["Don't Go Into The Light!: Despawn Doc Zapnozzle"] = {
69043,
},
["Schnäppchenjäger"] = {
69044,
395099,
},
["Fortschritt durch Chemie"] = {
69045,
},
["Packhobgoblin"] = {
69046,
77534,
},
["Verkleidung als Botschafter"] = {
69054,
},
["Knochenschlitzen"] = {
69055,
85736,
125431,
125436,
},
["Runenhülle"] = {
69056,
},
["Knochenstachelfriedhof"] = {
69057,
73142,
273088,
273089,
273090,
},
["Schattenfrostblitz"] = {
69058,
1294811,
1294815,
},
["Freund der Schwarzschlund"] = {
69059,
},
["Cancel Friend Aura"] = {
69064,
},
["Aufgespießt"] = {
69065,
154413,
156743,
166765,
175020,
252321,
252323,
255004,
255113,
262285,
282772,
283073,
294571,
297454,
350940,
353868,
355526,
356808,
359112,
359114,
384260,
404847,
436348,
445864,
449857,
450172,
451572,
1253879,
1265842,
1266621,
},
["Knochensturm"] = {
69075,
69076,
170775,
194844,
196528,
196545,
264700,
273384,
285267,
285268,
285269,
300667,
306141,
306513,
315178,
315180,
315543,
320196,
320197,
329865,
331223,
331224,
332567,
357480,
400413,
1256874,
1256876,
1305698,
1305699,
1305764,
1305765,
},
["Phase - Quest Zone-Specific 09"] = {
69077,
},
["Phase - Quest Zone-Specific 10"] = {
69078,
},
["Meet Me Up Top: Summon The Warchief"] = {
69079,
},
["Knochensalve"] = {
69080,
96871,
96874,
96875,
},
["Precious Cargo: Force Cast from Gyrochoppa"] = {
69081,
},
["Essence of Ice Removal"] = {
69084,
},
["Don't Go Into The Light!: Force Cast from Doc to Character"] = {
69085,
},
["Don't Go Into The Light!: Dummy from Character to Geargrinder Fajardo"] = {
69086,
},
["Eissphäre"] = {
69090,
},
["Eispuls"] = {
69091,
69092,
69099,
},
["Fass werfen"] = {
69094,
76505,
108793,
108810,
109488,
109489,
109490,
109567,
118273,
121966,
121967,
122541,
130269,
155437,
156282,
329083,
334334,
434376,
448442,
1235366,
1235367,
1240344,
1240351,
},
["[DND] Argent Tournament - Event Controller Tirion - Alliance"] = {
69095,
},
["[DND] Argent Tournament - Event Controller Tirion - Horde"] = {
69096,
},
["[DND] Love is in the Air Boss Register Aggro"] = {
69097,
},
["[DND] Love is in the Air Boss Remove Aggro"] = {
69098,
},
["[DND] Love is in the Air Boss Trigger Add Spawn"] = {
69101,
},
["Eissphäre beschwören"] = {
69103,
69104,
},
["Soul Horror Visual"] = {
69105,
69663,
},
["Killing Spree Aura"] = {
69106,
77546,
},
["Killing Spree Invis Aura"] = {
69107,
},
["Ice Burst Target Search"] = {
69109,
69110,
},
["Greymane's Rescued Watchman Drown"] = {
69112,
},
["Flame Burst Trigger"] = {
69114,
},
["Idle .25 sec - Explode"] = {
69118,
},
["Idle .75 sec - Explode"] = {
69119,
69302,
},
["Idle 1 sec - Explode"] = {
69120,
71428,
},
["Idle .5 sec - Explode"] = {
69122,
69301,
},
["Sickernde Dunkelheit"] = {
69124,
},
["Gasförmige Seuche"] = {
69125,
69126,
69152,
69154,
69157,
69159,
69161,
69162,
69163,
69164,
},
["Kälte des Thrones"] = {
69127,
},
["Seelenkrankheit"] = {
69131,
},
["Lethargie"] = {
69133,
81075,
138949,
181494,
181495,
243398,
248320,
265427,
287825,
326868,
},
["Zwielichtbarriere"] = {
69135,
1237105,
1252788,
1266578,
1287957,
},
["Spiteful Apparition Visual"] = {
69136,
69658,
},
["See Quest Invis 2"] = {
69141,
69948,
73148,
75344,
77640,
77652,
77668,
78039,
79772,
81803,
82272,
83306,
83823,
83882,
84909,
85015,
87403,
88474,
88585,
89011,
92431,
92897,
94554,
97742,
98537,
98728,
99151,
100710,
102870,
103796,
103980,
104028,
104564,
105026,
106109,
106114,
106244,
106394,
106858,
107497,
108822,
108931,
110026,
113392,
127447,
165879,
196902,
},
["Summon Malicion"] = {
69143,
},
["Frost Breath Aura"] = {
69150,
},
["Tägliche Quest im Arathibecken beendet"] = {
69153,
69499,
69500,
},
["Kraftvolles Schmettern"] = {
69155,
334239,
},
["Seuche einatmen"] = {
69165,
},
["Eingeatmete Seuche"] = {
69166,
},
["Unheilige Kraft"] = {
69167,
93686,
93730,
1250742,
},
["Frost Burst Aura"] = {
69170,
},
["Low Plague Blight Visual Cancel"] = {
69171,
},
["Brandmal des Oberanführers"] = {
69172,
69189,
69190,
},
["Reflection Window Beam Visual"] = {
69174,
},
["Tighten Cord 01"] = {
69177,
},
["Kalecgos beschwören"] = {
69178,
98069,
98435,
98573,
99884,
},
["Grappling Gun"] = {
69185,
},
["Curling Black Cord"] = {
69186,
},
["Frostbewehrte Rüstung"] = {
69187,
},
["I am a Spear"] = {
69191,
},
["Raketenschub"] = {
69192,
},
["Force Player to Tighten Grapple Cable"] = {
69194,
},
["Stechende Seuche"] = {
69195,
},
["In Stocks"] = {
69196,
143975,
163149,
},
["Raging Spirit Visual"] = {
69197,
69198,
},
["Ice Spikes Trigger"] = {
69199,
},
["Tobender Geist"] = {
69200,
69201,
},
["Kryomat 16 Frostlinse"] = {
69202,
69230,
},
["Schläfriges Haustier"] = {
69204,
69205,
79328,
184620,
},
["Rappel Up Building"] = {
69213,
69214,
69215,
},
["[DND] Holdiay - Love is in the Air - Boss - Table Appear"] = {
69216,
},
["Zwielichtkäfig öffnen"] = {
69217,
},
["[DND] Holiday - Love is in the Air - Summon Table"] = {
69218,
},
["Twilight Prisoner: Dummy from Player"] = {
69219,
},
["Twilight Prisoner: Force Cast from Cage"] = {
69220,
},
["Reflexionen beschwören"] = {
69223,
},
["Force Player to Tower 01"] = {
69224,
},
["Force Player to Tower 02"] = {
69225,
},
["Force Player to Tower 03"] = {
69226,
},
["Eisige Luft"] = {
69232,
69233,
69238,
71376,
71377,
71380,
},
["Thrall Vision Aura 00"] = {
69236,
},
["Ekelhaftes Gas"] = {
69240,
69244,
69248,
71307,
72270,
72272,
72274,
72276,
212338,
282161,
318913,
318919,
323750,
},
["Seelenkreischen"] = {
69242,
},
["Irokesengranate erstellen"] = {
69243,
},
["Thrall Vision Teleport"] = {
69247,
},
["Tighten Cord 02"] = {
69249,
},
["Force Player to Launch Grapple Sequence"] = {
69250,
},
["Curse of the Worgen Master"] = {
69251,
},
["Frostexplosion"] = {
69252,
153618,
},
["Summon Sparkles"] = {
69253,
},
["Carriage Ride"] = {
69254,
},
["Summon Swift Mountain Horse"] = {
69255,
},
["Forcecast Summon Swift Mountain Horse"] = {
69256,
},
["Gilneas Test Telescope"] = {
69257,
},
["Forcecast Gilneas Telescope"] = {
69258,
},
["Thrall Vision Aura 02"] = {
69259,
},
["Thrall Vision Aura 01"] = {
69260,
},
["Forceitem Military Supplies"] = {
69261,
},
["Military Supplies Cover"] = {
69262,
},
["Sprengstoff scharfmachen"] = {
69265,
},
["Summon Vision Vehicle"] = {
69266,
77379,
},
["Force Master Ride Bunny"] = {
69267,
77418,
},
["Strip Vision Auras"] = {
69268,
77405,
},
["Sprache: Goblin"] = {
69269,
},
["Sprache: Gilnearisch"] = {
69270,
},
["Thrall Vision Teleport Return"] = {
69271,
},
["Ready Parachute"] = {
69272,
},
["Mal von Raufang"] = {
69275,
},
["Gasspore"] = {
69278,
69279,
},
["Mörsersalve"] = {
69280,
144553,
144554,
144555,
},
["Mörsereinschlag"] = {
69281,
},
["Geronimo!"] = {
69282,
},
["Don't Go Into The Light!: Master"] = {
69283,
},
["Invisible Beam"] = {
69289,
86341,
86424,
86822,
91553,
93476,
},
["Verseuchte Sporen"] = {
69290,
},
["Geimpft"] = {
69291,
81227,
403021,
},
["Player AI Cast Beam"] = {
69292,
},
["Von Turm Springen"] = {
69295,
},
["Invasion Camera"] = {
69296,
69297,
},
["Cancel Resistant to Blight"] = {
69298,
},
["Frozen Prison Shatter"] = {
69299,
},
["Make Lucius Vulnerable"] = {
69300,
},
["Master Send Event 01"] = {
69306,
},
["Send Event 01"] = {
69307,
},
["Summon Grit"] = {
69309,
69598,
88384,
},
["Leuchtpistole des Goblintrupps"] = {
69310,
},
["Summon Patch"] = {
69311,
69596,
88382,
},
["Summon Newt"] = {
69312,
69597,
88383,
},
["Summon Volt"] = {
69313,
69595,
88380,
},
["Summon Ticker"] = {
69314,
69594,
88381,
},
["Im Feuer umkommen"] = {
69315,
},
["Grit: Rifle Ready"] = {
69317,
88397,
},
["Grit: Rifle Unready"] = {
69318,
88396,
},
["Gesundheit halbieren"] = {
69319,
},
["Patch: Rifle Ready"] = {
69320,
88390,
},
["Patch: Rifle Unready"] = {
69321,
88389,
},
["Gob Squad: Rifle Hold"] = {
69322,
88403,
},
["Gob Squad: Rifle Unready"] = {
69323,
88402,
},
["Geisterform"] = {
69324,
1239978,
},
["Mounting"] = {
69328,
75935,
75943,
},
["Windreiter fliegen"] = {
69329,
},
["Master Send Event 02"] = {
69331,
},
["Send Event 02"] = {
69332,
},
["Send Event 03"] = {
69333,
},
["Send Event 04"] = {
69334,
},
["Send Event 05"] = {
69335,
},
["Gob Squad Spell Override"] = {
69336,
},
["Master Send Event 03"] = {
69337,
},
["Master Send Event 04"] = {
69338,
},
["Master Send Event 05"] = {
69339,
},
["Summon Eagle Spirit"] = {
69340,
},
["Liebesboot"] = {
69341,
227150,
227155,
394194,
},
["Send Event 06"] = {
69343,
},
["Master Send Event 06"] = {
69344,
},
["Thrall Channel"] = {
69345,
},
["Random Idle Trigger"] = {
69346,
88387,
},
["Nekromantische Macht"] = {
69347,
69753,
},
["\"Go For Cover\" Trigger"] = {
69348,
88400,
},
["\"Fall In\" Trigger"] = {
69349,
88404,
},
["Romantisch"] = {
69352,
},
["In Deckung!"] = {
69353,
88379,
1270561,
},
["Feuer konzentrieren!"] = {
69354,
88843,
},
["Hält eine Bombe"] = {
69356,
},
["Azsharitgranate"] = {
69368,
88408,
},
["Liebesboot beschwören"] = {
69371,
70846,
70863,
},
["Pfadwähler"] = {
69372,
},
["Feuerwurf"] = {
69375,
88392,
284055,
284335,
},
["Rauchkügelchen"] = {
69376,
88385,
},
["Segen der Vergessenen Könige"] = {
69378,
72586,
},
["Random Agro Trigger"] = {
69379,
88388,
},
["Ticker Bomb Event Trigger"] = {
69380,
},
["Gunst des Lichts"] = {
69382,
166781,
},
["Dunkler Hunger"] = {
69383,
69384,
217138,
},
["Runenschriftrolle der Seelenstärke"] = {
69385,
},
["Trommeln der Vergessenen Könige"] = {
69386,
},
["Trommeln der Wildnis"] = {
69388,
78164,
},
["Wolfsgeist beschwören"] = {
69390,
},
["Dunkler Segen"] = {
69391,
76061,
150244,
150265,
},
["Tentacle vs. Grembul"] = {
69394,
},
["Drache von Onyxia"] = {
69395,
},
["Ride Tentacle A"] = {
69396,
},
["Seelenreißen"] = {
69397,
69398,
190670,
220893,
410598,
410615,
410616,
},
["Einäschernder Schlag"] = {
69401,
69402,
70174,
70175,
202290,
233220,
254256,
270370,
423467,
},
["Ride Tentacle B"] = {
69407,
},
["Tentacle vs. Belindah"] = {
69408,
},
["Seelenernter"] = {
69409,
69410,
154514,
343294,
343295,
362771,
362772,
362773,
362774,
362775,
362777,
448229,
459495,
459496,
469180,
1241521,
},
["Summon Naga Attacker"] = {
69411,
},
["Tiefenzerschmettern"] = {
69412,
1246803,
},
["Stranguliert"] = {
69413,
70569,
},
["Tentacle Knockback"] = {
69414,
84566,
},
["Tentacle Slam"] = {
69415,
},
["Explodierender Runenstein"] = {
69417,
392393,
},
["Runestone Remains Aura"] = {
69418,
},
["Verstärkten Donnerschlag beschwören"] = {
69419,
},
["Spitelash Runestone Credit"] = {
69432,
},
["Ride Forsaekn Catapult"] = {
69434,
},
["Herz von Arkkoroc"] = {
69437,
},
["Zufriedenheitsprobe"] = {
69438,
},
["Carry Heart of Arkkoroc Cancel"] = {
69440,
},
["Parfüm verspritzen"] = {
69445,
},
["Kernhundwelpe"] = {
69452,
},
["Erdgeist beruhigen"] = {
69453,
},
["Player Cast Tentacle Summon"] = {
69457,
},
["Summon Tentacle"] = {
69459,
},
["Player Ride Tentacle"] = {
69460,
},
["Create Impaling Spine"] = {
69465,
105151,
},
["Wärme entziehen"] = {
69470,
69471,
},
["Impaling Spine Impact"] = {
69481,
},
["Dunkle Abrechnung"] = {
69482,
69483,
},
["Phase - Quest Zone-Specific 11"] = {
69484,
},
["Phase - Quest Zone-Specific 12"] = {
69485,
},
["Phase - Quest Zone-Specific 13"] = {
69486,
},
["Überhitzen"] = {
69487,
69488,
86633,
218228,
218229,
412636,
},
["Schokoladenprobe"] = {
69489,
},
["Aura der Dunkelheit"] = {
69490,
69491,
71110,
93717,
93718,
93719,
},
["Cosmetic - Billowing Smoke Cloud"] = {
69494,
},
["Glücksbringersammler"] = {
69510,
},
["Glücksbringer"] = {
69511,
130160,
130165,
130166,
130169,
130180,
130182,
140971,
},
["Loaned Flying Mound Linked Aura (DND)"] = {
69512,
},
["Final Confrontation: Out of Bounds Exit Controller"] = {
69513,
},
["Untote beschwören"] = {
69516,
},
["Tentacle Entry Spell"] = {
69518,
},
["Saronit"] = {
69521,
},
["Summon Submerge Bunny"] = {
69522,
},
["Ride Submerge Bunny"] = {
69523,
},
["Submerge Bunny Phase - Alliance"] = {
69524,
},
["Machterfüllter Schattenblitz"] = {
69528,
},
["Tribut der Blutelfen an Grom"] = {
69530,
},
["Hübschen Glücksbringerarmreif erschaffen"] = {
69531,
},
["Tribut der Draenei an Uther"] = {
69533,
},
["Reittier beschwören"] = {
69534,
},
["Greifenküken"] = {
69535,
},
["Windreiterjunges"] = {
69536,
},
["Kleine Schlammverschmelzung"] = {
69537,
69538,
},
["Zipaotiger"] = {
69539,
},
["Großen Schlamm beschwören"] = {
69540,
},
["Pandarenmönch"] = {
69541,
69800,
},
["Trigger Throw Pants"] = {
69542,
},
["Trigger Throw Shirt"] = {
69543,
},
["Trigger Throw Unmentionables"] = {
69544,
},
["Man Down Trigger"] = {
69546,
},
["Trigger Throw Water"] = {
69548,
},
["Teleport to Master"] = {
69550,
88378,
},
["Teleport to Master (Min Range)"] = {
69551,
},
["Große Schlammverschmelzung"] = {
69552,
69553,
},
["Gob Squad Master Heartbeat"] = {
69555,
88401,
},
["Despawn Trigger"] = {
69556,
88406,
128058,
},
["Despawn Trigger from Master"] = {
69557,
88405,
},
["Instabiler Schlamm"] = {
69558,
},
["Duftwasser verspritzen"] = {
69563,
},
["Geschaufelt!"] = {
69572,
},
["Bogenschlitzer"] = {
69579,
73693,
270205,
271332,
280570,
},
["Eitriges Fleisch"] = {
69581,
198547,
},
["Nach Valormok teleportieren"] = {
69588,
},
["Summon Andorel's Image"] = {
69589,
},
["Force Player to Summon Andorel"] = {
69590,
},
["Speer schleudern"] = {
69592,
71466,
99978,
100002,
100031,
116685,
215194,
215195,
255309,
255310,
255311,
447266,
447270,
447272,
1214509,
},
["Increase Spell Dam 222"] = {
69599,
},
["Hose werfen"] = {
69600,
},
["Unterwäsche werfen"] = {
69601,
},
["Gefrorene Position"] = {
69609,
},
["Large Ooze Buff Combine"] = {
69610,
69611,
69617,
},
["Surface to Surface Detonation"] = {
69612,
},
["Wasser werfen"] = {
69614,
183769,
192336,
192337,
322891,
331255,
401112,
451050,
},
["Bombing Explosion"] = {
69618,
},
["Brockenschmettern"] = {
69620,
93752,
93754,
96834,
107596,
107597,
107629,
148780,
149411,
149420,
176228,
357697,
},
["Goblin Shatter Cue"] = {
69621,
},
["Player Voluntarily Ejects From Craft"] = {
69623,
},
["Fliegenden Priester beschwören"] = {
69624,
},
["Verlangen nach Blut"] = {
69634,
73858,
124318,
124326,
159714,
206333,
213738,
340682,
372011,
372012,
384665,
1285598,
},
["Fire Extinguisher Aura"] = {
69635,
},
["Raging Ghoul Spawn"] = {
69636,
},
["Risen Witch Doctor Spawn"] = {
69639,
},
["Gryphon/Wyvern Pet - Mounting Check Aura"] = {
69641,
368791,
1310138,
1310261,
1310294,
},
["Unstable Ooze Trigger"] = {
69644,
},
["Verzweifelte Entschlossenheit"] = {
69647,
},
["Strandgrundstück in Besitz nehmen"] = {
69648,
},
["Water Splash (Self)"] = {
69657,
188229,
},
["Evocation (Visual Only)"] = {
69659,
377714,
},
["Brennendes Pech"] = {
69660,
70374,
70383,
70397,
70403,
71030,
71335,
71339,
122259,
148181,
148184,
148208,
155426,
191678,
191684,
191687,
205420,
206280,
206281,
206307,
206350,
206376,
215944,
215985,
244012,
255247,
255258,
255294,
255783,
255784,
255788,
266279,
266280,
266281,
377824,
377825,
396975,
1259257,
},
["Force Player to Summon Labgoblin"] = {
69661,
},
["Aquanos Wäsche"] = {
69664,
377715,
},
["Verkleidung als Mitglied der Sonnenhäscher"] = {
69672,
70973,
70974,
},
["Verkleidung als Mitglied des Silberbunds"] = {
69673,
70971,
70972,
},
["Mutierte Infektion"] = {
69674,
69706,
70003,
70004,
70005,
70006,
70090,
},
["Cosmetic - Alpha State 50%"] = {
69676,
},
["K.T. der Kleine"] = {
69677,
},
["Raketenartillerie"] = {
69678,
69679,
70609,
71371,
},
["Kleiner Frostschlag"] = {
69681,
},
["Lil' K.T. Focus"] = {
69682,
},
["Lil' K.T. Passive"] = {
69683,
},
["Phase Shift 1: Forlorn Ridge"] = {
69684,
},
["Forcecast Phase Shift 1: Forlorn Ridge"] = {
69685,
},
["Rope"] = {
69701,
69702,
},
["Raptor-Babysitter"] = {
69704,
},
["Unter Null"] = {
69705,
380154,
},
["Unleash the Raptor"] = {
69707,
},
["Increase Spell Dam 250"] = {
69709,
},
["Mulgore Quilboar Cage Invisibility Cancel"] = {
69721,
},
["Create Ancient Dragonforged Blades"] = {
69722,
},
["Lich Pet Aura OnKill"] = {
69731,
},
["Lich Pet Aura"] = {
69732,
},
["Kauterisierende Heilung"] = {
69733,
69734,
284973,
285026,
405116,
},
["Lich Pet OnSummon"] = {
69735,
},
["Lich Pet Aura Remove"] = {
69736,
},
["Shiny Shard of the Scale - Equip Effect"] = {
69739,
},
["BGG"] = {
69743,
},
["Tarnfeldgenerator"] = {
69744,
135158,
},
["General Trigger 2 to Vehicle"] = {
69745,
},
["General Trigger 1 From Passenger 2"] = {
69748,
},
["Shiny Shard of the Scale Heal Targeter"] = {
69749,
},
["Schwach strahlender Schlamm"] = {
69750,
69751,
},
["See Quest Invis 3"] = {
69752,
69915,
73205,
75334,
77669,
77698,
77933,
78040,
82335,
83906,
85077,
88514,
88653,
88703,
90907,
92479,
92901,
97743,
100467,
100711,
102871,
103797,
104161,
104565,
105095,
105110,
106110,
106278,
106622,
107833,
108823,
110052,
113700,
127450,
173258,
},
["Purified Shard of the Scale Heal Targeter"] = {
69754,
},
["Purified Shard of the Scale - Equip Effect"] = {
69755,
},
["War Harness"] = {
69756,
146989,
},
["Belobigungsabzeichen der Söhne Hodirs"] = {
69757,
},
["Strahlender Schlamm"] = {
69760,
69761,
},
["Betäubung unterbrechen"] = {
69763,
69764,
69765,
70200,
},
["Eiswall beschwören"] = {
69767,
69768,
},
["Unerschöpfliches lila Feuerwerk erschaffen"] = {
69773,
},
["Geschnitzen Ogergötzen erschaffen"] = {
69777,
},
["Schlammflut"] = {
69782,
69783,
69785,
69788,
69789,
69796,
69797,
69798,
69799,
69801,
69802,
},
["Mauer zerstören"] = {
69784,
70224,
70225,
137517,
},
["Southern Rocketway Exchange to Goblin City Taxi Spell"] = {
69791,
},
["Force Player Ride Submerge Bunny"] = {
69792,
},
["Force Cast Ride Gyrocopter"] = {
69793,
},
["Summon Gyrocopter"] = {
69794,
92676,
93054,
},
["Ooze Flood Trigger"] = {
69795,
},
["Twilight Dragon Trigger"] = {
69803,
},
["Forcecast Twilight Dragon Trigger"] = {
69804,
},
["Schlachtstandarte der Himmelsbrecher"] = {
69808,
},
["Schlachtstandarte der Kor'kron"] = {
69809,
141394,
},
["Schlachtstandarte der Himmelsbrecher beschwören"] = {
69810,
},
["Schlachtstandarte der Kor'kron beschwören"] = {
69811,
},
["Tod?"] = {
69812,
},
["Gas Fighter: Gas Stream"] = {
69813,
},
["Forcecast Fall to Death Port"] = {
69814,
},
["Kodo der Sonnenläufer beschwören"] = {
69820,
},
["Gas Fighter: Gas Hose"] = {
69821,
},
["Cancel Fake Death"] = {
69825,
},
["Großen Kodo der Sonnenläufer beschwören"] = {
69826,
},
["Hinterhalt der Grimmtotems!"] = {
69827,
69834,
},
["Klon der Hallen der Reflexion"] = {
69828,
69837,
},
["Instabile Schlammexplosion"] = {
69832,
69833,
69839,
},
["Schwerfällige Monstrosität beschwören"] = {
69835,
},
["Auferstandenen Hexendoktor beschwören"] = {
69836,
},
["Quel'Delar neu schmieden"] = {
69838,
},
["Instabile Schlammexplosion beschwören"] = {
69840,
},
["Frostfeueratem"] = {
69841,
150101,
150102,
284911,
},
["Halls of Reflection Targeting"] = {
69843,
},
["Vertex Color Bright Red"] = {
69844,
},
["Keule"] = {
69851,
},
["Kalecgos to Kalec Transform"] = {
69852,
234026,
},
["Malicion Kill Credit"] = {
69853,
},
["Summon Swamp Crocolisk"] = {
69854,
},
["Verwundeten Gebirgsjäger heilen"] = {
69855,
},
["Arthas verspotten"] = {
69857,
},
["Koroth's Banner Swiped"] = {
69858,
},
["Crucible of Souls Visual"] = {
69859,
},
["Halls of Reflection Ghost Visual"] = {
69861,
},
["Schattenköder"] = {
69862,
185385,
201885,
201892,
},
["Im dräuenden Schatten"] = {
69863,
},
["Erblühen des Brachlands"] = {
69867,
},
["Ride Vehicle [TEST]"] = {
69870,
},
["Seuchenstrom"] = {
69871,
},
["Forcecast Shadow Summoning"] = {
69872,
},
["Cosmetic - Combat Attack 1H (Impact)"] = {
69873,
},
["Reclaimed"] = {
69874,
},
["Warbringer NPC Appearance - Orgrimmar"] = {
69875,
},
["Greater Invis"] = {
69876,
69918,
},
["Alliance Brigadier General Transform (Stormwind)"] = {
69877,
},
["Summon Vine"] = {
69878,
},
["Summon Weeping Soul Missile"] = {
69881,
},
["Consume Shadow Aura"] = {
69884,
},
["Entnervt"] = {
69885,
},
["Zu Einheit springen"] = {
69886,
82435,
},
["Cancel Frost Credit Application"] = {
69888,
},
["Copy Weapon (No Threat)"] = {
69891,
69893,
153698,
},
["Copy Off-hand Weapon (No Threat)"] = {
69892,
},
["Copy Offhand Weapon (No Threat)"] = {
69896,
},
["Unbezahlbares Artefakt werfen"] = {
69897,
104959,
201175,
201176,
434659,
434661,
434662,
},
["Arkane Kettenkanalisierung"] = {
69907,
},
["Suicide (No Log) - Halls of Reflection"] = {
69908,
},
["Quel'Delar aushärten"] = {
69922,
},
["Nonsense Trigger"] = {
69928,
88391,
},
["Geisterfluss"] = {
69929,
258712,
},
["Elendiger Stoß"] = {
69933,
},
["Forcecast Nonsense Trigger"] = {
69935,
},
["Mirror Image Visual"] = {
69940,
},
["Phase Normal + Dungeon Encounter 1"] = {
69942,
108333,
},
["Forcecast Summon Gurgll"] = {
69943,
},
["Create Gob Squad Flare"] = {
69944,
},
["Forcecast Gob Squad Flare"] = {
69945,
},
["Summon Military Gyrocopter"] = {
69946,
},
["Basaltsteinling beschwören"] = {
69947,
},
["Forcecast Ruins of Nordressa Invs Update"] = {
69950,
},
["Arcane Assistant Heartbeat"] = {
69951,
},
["See Tower Portal"] = {
69952,
93380,
},
["Turmportal"] = {
69953,
},
["Magierportal öffnen"] = {
69954,
168623,
196603,
},
["Despawn Weeking Souls"] = {
69955,
},
["Abgekühltes Quel'Delar zurückbringen"] = {
69956,
},
["Glyphe 'Geißelstoß'"] = {
69961,
},
["Böses Quel'Delar beschwören"] = {
69966,
},
["Necessary Roughness: Summon Steamwheedle Shark 000"] = {
69971,
},
["Necessary Roughness: Summon Steamwheedle Shark 001"] = {
69976,
},
["Necessary Roughness: Summon Steamwheedle Shark 002"] = {
69977,
},
["Necessary Roughness: Summon Steamwheedle Shark 003"] = {
69978,
},
["Necessary Roughness: Summon Steamwheedle Shark 004"] = {
69979,
},
["Necessary Roughness: Summon Steamwheedle Shark 005"] = {
69980,
},
["Necessary Roughness: Summon Steamwheedle Shark 006"] = {
69981,
},
["Necessary Roughness: Summon Steamwheedle Shark 007"] = {
69982,
},
["Necessary Roughness: Despawn Summoned Steamwheedle Sharks"] = {
69987,
},
["Fourth and Goal: Deathwing Sound 4"] = {
69988,
},
["Necessary Roughness: On Quest Aura"] = {
69990,
},
["Trolling for Information: Troll Trigger Aura"] = {
69991,
},
["Fußbombe werfen"] = {
69992,
69993,
},
["Brillanz"] = {
69994,
429007,
444109,
453445,
},
["Trolling for Information: Frostmane Soothsayer Speech Trigger"] = {
69995,
},
["Runenschriftrolle der Brillanz"] = {
69996,
},
["Green Abomination Hittin' Ya Proc"] = {
70001,
},
["Green Abomination Hittin' Ya Effect"] = {
70002,
},
["Soothsayer Kill Credit SE"] = {
70007,
},
["Soothsayer Kill Credit SW"] = {
70008,
},
["Soothsayer Kill Credit W"] = {
70009,
},
["Give Confiscated Arms"] = {
70011,
},
["Rehabilitiert"] = {
70012,
},
["Quel'Delars Zwang"] = {
70013,
},
["Necessary Roughness: Summon Bilgewater Buccaneer"] = {
70015,
},
["Kanone des Kanonenboots abfeuern"] = {
70017,
70021,
70246,
110254,
110255,
},
["Scale the Hill"] = {
70018,
70019,
70020,
70024,
70025,
70026,
},
["Frost Bomb Targeting Visual"] = {
70022,
},
["Haiklinge"] = {
70027,
},
["Pack Your Bags - Quest Complete"] = {
70032,
},
["Pack Your Bags: Summon Milo's Gyrocopter"] = {
70035,
},
["Milos Gyro reiten"] = {
70036,
},
["Grand War Harness"] = {
70038,
},
["See Coldridge Tunnel Rocks - See Quest Invis 1"] = {
70042,
},
["See Milo Geartwinge - See Quest Invis 2"] = {
70044,
},
["Milo Geartwinge Invisibility - Quest Invis 2"] = {
70045,
},
["A Trip to Ironforge - Quest Complete"] = {
70046,
},
["Follow That Gyro-Copter - Quest Start"] = {
70047,
},
["[DND] Lich Pet"] = {
70049,
70050,
},
["Fußbombe treten"] = {
70051,
70052,
},
["Champion wiederbeleben"] = {
70053,
},
["Faction ID: Horde"] = {
70056,
70059,
70060,
},
["Faction ID: Alliance"] = {
70057,
70058,
70061,
},
["Fourth And Goal: Signal Back to Shredder"] = {
70062,
},
["Frostgrams Furor"] = {
70063,
72350,
72351,
},
["Bramble Kill"] = {
70064,
},
["Bramblescar Growth Summon"] = {
70066,
},
["Ooze Flood Periodic Trigger"] = {
70069,
},
["Trolling for Information: Quest Complete"] = {
70071,
},
["Trolling for Information: Quest Start"] = {
70072,
},
["Chemikalie versprühen"] = {
70074,
227376,
},
["Fourth and Goal: Summon Bilgewater Buccaneer"] = {
70075,
},
["Liebkosung des Todes"] = {
70078,
285213,
288415,
},
["Ooze Flood Periodic Trigger Cancel"] = {
70079,
},
["Feuerzyklon"] = {
70085,
74851,
87508,
237591,
428986,
},
["Fourth and Goal: Cat's Mark Aura & Invis"] = {
70086,
},
["SetHealth (100%)"] = {
70088,
},
["Untot"] = {
70089,
284377,
444633,
444634,
},
["Fire Cyclone Effect"] = {
70091,
},
["Slave Trigger"] = {
70098,
},
["Slave Trigger Aura"] = {
70099,
},
["Slave Formation Trigger"] = {
70100,
},
["Fire Cyclone Summon"] = {
70101,
},
["Fire Cyclone Fear"] = {
70102,
},
["Teleport zum feindlichen Schiff"] = {
70104,
},
["Phase - Quest Zone-Specific 05 - BS"] = {
70105,
},
["Durchgefroren"] = {
70106,
137085,
144216,
195446,
195448,
200202,
210268,
288980,
338325,
342736,
342744,
386855,
},
["Acid Ground Cloud Visual (Purple)"] = {
70108,
},
["Mistress Kiss Script Effect"] = {
70110,
},
["Dusty Aura"] = {
70111,
},
["Permanent Feign Death (On Fire)"] = {
70112,
},
["Sprint - No Visual"] = {
70113,
314103,
},
["Threat (5k) - player only"] = {
70114,
79246,
},
["1% Threat Aura"] = {
70115,
74500,
79233,
},
["AFK-Check"] = {
70119,
},
["An Deck der Himmelsbrecher"] = {
70120,
},
["An Deck der Orgrims Hammer"] = {
70121,
},
["Mörderische Kälte"] = {
70123,
},
["Giraffenjagd"] = {
70124,
},
["Frostleuchtfeuer"] = {
70126,
92307,
},
["Mystischer Puffer"] = {
70127,
70128,
},
["Beutejagd"] = {
70129,
},
["Machterfüllter Blizzard"] = {
70130,
70131,
70132,
},
["Vergiftete Klinge"] = {
70133,
164460,
170689,
177940,
177943,
245388,
245389,
257281,
257282,
412236,
412245,
},
["Vehicle Test"] = {
70143,
},
["Class Credit Effect"] = {
70146,
},
["Dun Morogh - Coldridge Valley - Class Credit Periodic"] = {
70147,
},
["Dun Morogh - Coldridge Valley - Class Credit Forcecast"] = {
70148,
},
["Player Opens Bristleback Cage"] = {
70149,
},
["Throw Torch (Attack 1H)"] = {
70152,
124200,
},
["Kriegseber reiten"] = {
70154,
},
["Horn der Herausforderung blasen"] = {
70155,
},
["Summon Bristleback Arsonist"] = {
70156,
},
["Grüne Flasche"] = {
70158,
71630,
71702,
71826,
},
["Orangefarbene Flasche"] = {
70160,
71627,
71703,
71827,
},
["Axt schleudern"] = {
70161,
159318,
237870,
237879,
237880,
237881,
237882,
237886,
244206,
252324,
262152,
262153,
},
["GERINGE VERTEIDIGUNG"] = {
70163,
},
["Summon Bristleback Assault Boar"] = {
70165,
},
["Undurchdringlicher Schildwall"] = {
70166,
},
["Force Player to Summon Boar"] = {
70167,
},
["Speien"] = {
70169,
70176,
154569,
154570,
154576,
},
["[DND] Dustfall"] = {
70179,
},
["Friendly NPC Defensive Spell"] = {
70187,
},
["Mantel der Dunkelheit"] = {
70188,
223896,
1250769,
1250770,
1250825,
},
["Analyse duftender Luft"] = {
70192,
},
["Quel'Delar Phase Shift"] = {
70193,
},
["Dunkle Bindung"] = {
70194,
183194,
274646,
289165,
289168,
329326,
329431,
1223253,
},
["[PH] Portable Hole"] = {
70195,
},
["Durchbohrender Speer"] = {
70196,
71443,
122220,
122224,
126415,
191927,
191946,
191975,
191977,
192094,
193183,
268796,
300600,
300601,
300602,
300604,
300607,
302709,
454352,
454357,
1302943,
1302944,
1302945,
1302946,
1302948,
},
["447: Force Cast Overloaded Generator Master"] = {
70197,
},
["447: Summon Overloaded Generator"] = {
70198,
},
["Blendender Rückzug"] = {
70199,
},
["Ist Val'kyr"] = {
70203,
},
["Tame Boar"] = {
70214,
},
["Gasförmige Blähung"] = {
70215,
70672,
},
["Tame Boar Trigger"] = {
70216,
},
["Tame Boar Stun"] = {
70217,
},
["Ebernetz"] = {
70218,
},
["Zielerfassung im Nahkampf"] = {
70219,
70222,
70294,
70295,
},
["447: Despawn Overloaded Generator"] = {
70220,
},
["Summon Razormane Boar"] = {
70221,
},
["447: Overloaded Generator Master"] = {
70223,
},
["447: Overloaded Generator Visual"] = {
70226,
},
["Machterfülltes Blut"] = {
70227,
70232,
70304,
70320,
70711,
141484,
141504,
},
["Parfüm \"TRIUMPH\""] = {
70233,
},
["Parfüm \"Magica\""] = {
70234,
},
["Parfüm \"Nirwana\""] = {
70235,
},
["447: Stove Leak Visual"] = {
70236,
},
["447: Force Cast Stove Leak Master"] = {
70238,
},
["447: Stove Leak Master"] = {
70239,
},
["447: Despawn Stove Leak"] = {
70240,
},
["447: Summon Stove Leak"] = {
70241,
},
["Duftwasser \"Courage\""] = {
70242,
},
["Duftwasser \"MASKULIN\""] = {
70243,
},
["Duftwasser \"Djinn\""] = {
70244,
},
["447: Force Cast Smoldering Precast Bed Master"] = {
70245,
},
["447: Smoldering Bed Master"] = {
70247,
},
["447: Despawn Smoldering Bed"] = {
70248,
},
["447: Summon Smoldering Bed"] = {
70249,
},
["447: Smoldering Bed Visual"] = {
70250,
},
["447: Smoldering Bed Precast Master"] = {
70251,
},
["447: Summon Gasbot"] = {
70252,
},
["447: AICast Gasbot Master"] = {
70253,
},
["447: Gasbot Master"] = {
70254,
},
["447: Despawn Gasbot"] = {
70255,
},
["447: Gasbot Gas Stream"] = {
70256,
},
["447: Gasbot Explosion"] = {
70259,
},
["447: Gasbot Scriptcast to Character"] = {
70260,
},
["Validation"] = {
70261,
70364,
70505,
73301,
73328,
73329,
},
["447: Explosion + Fire"] = {
70262,
},
["Flagge erringen"] = {
70263,
70365,
70506,
401576,
},
["Thalorien Dawnseeker Credit"] = {
70265,
},
["Ghuleindringlinge verspotten"] = {
70266,
},
["Grufträuber verspotten"] = {
70267,
},
["447: Claims Adjuster Quest Invis 1"] = {
70268,
},
["Schnappbolzens Umhang"] = {
70287,
},
["Level Up Effect - Red"] = {
70288,
},
["Crown Thug Repel Trap"] = {
70289,
},
["Crown Thug Repel Call"] = {
70290,
},
["Frostklinge"] = {
70291,
70305,
70306,
71323,
71325,
},
["Gletscherstoß"] = {
70292,
71316,
},
["Orb Controller - Activate"] = {
70293,
},
["Erwischt!"] = {
70296,
70344,
70355,
352160,
353109,
353229,
353480,
370823,
423918,
424061,
454821,
454830,
},
["Den Gipfel verteidigen"] = {
70297,
73321,
},
["Whirlwind Visual (Quel'Delar)"] = {
70300,
},
["Summon Alliance"] = {
70301,
},
["Blendender Schmutz"] = {
70302,
},
["Greif mich an"] = {
70303,
73317,
},
["Summon 4 Alliance"] = {
70307,
},
["Mutierte Transformation"] = {
70308,
70311,
70402,
70405,
71503,
},
["Verwundender Wurf"] = {
70309,
174500,
204201,
204207,
204209,
214433,
},
["Horde Defense Credit"] = {
70310,
},
["Recapturing"] = {
70312,
70315,
},
["Gehirnkäfig"] = {
70313,
},
["Geht weg"] = {
70314,
73316,
},
["Life Savings: Hand Over the Keys"] = {
70318,
},
["Life Savings: Force Cast Summon the Hot Rod"] = {
70319,
},
["Life Savings: Summon the Hot Rod"] = {
70321,
},
["Life Savings: Hot Rod Skid"] = {
70325,
},
["Life Savings: Hot Rod - Knockback Trigger"] = {
70329,
},
["Life Savings: Hot Rod - Knockback"] = {
70330,
},
["Nekrotische Seuche"] = {
70337,
70338,
},
["Friendly Boss Damage Mod"] = {
70339,
},
["Furor des Löwen"] = {
70340,
},
["Stapelndes Wachsen"] = {
70345,
91861,
},
["Raketenpack nutzbar"] = {
70348,
},
["Summon Barrel"] = {
70349,
},
["Fass tragen"] = {
70350,
109137,
214133,
217059,
249732,
260516,
289024,
302318,
306708,
312430,
317266,
317397,
329088,
1235262,
1241997,
},
["Instabiles Experiment"] = {
70351,
},
["Schlammvariable"] = {
70352,
},
["Gasvariable"] = {
70353,
},
["Rescue Enslaved Villager"] = {
70354,
},
["Fire Spit Effect"] = {
70357,
},
["Ghulsklave beschwören"] = {
70358,
},
["Summon Drudge Ghouls Effect"] = {
70359,
},
["Schlamm essen"] = {
70360,
},
["Mograine Forge"] = {
70366,
},
["Forge Flame Blue"] = {
70367,
},
["Underwater Walking Effect"] = {
70368,
},
["Torkelnden Schrecken beschwören"] = {
70372,
191759,
},
["Abomination Vehicle Power Drain"] = {
70385,
},
["Life Savings: Rope Ladder - Cover"] = {
70389,
},
["Life Savings: Rope Ladder"] = {
70390,
},
["Schwarzes Mal"] = {
70392,
142037,
257004,
257005,
},
["Ghoulschlitzen"] = {
70396,
},
["Verderbnis des Höllenrufers"] = {
70401,
70424,
},
["Schatz' Schleife"] = {
70404,
72968,
},
["Gates of Mulgore Kill Credit"] = {
70406,
},
["Verwandlung: Spinne"] = {
70410,
72106,
},
["Adleraugensicht"] = {
70411,
},
["Himmelsrakete"] = {
70413,
},
["Transform Invisible"] = {
70414,
},
["Cosmetic - Flame Patch 0.5 (WhileDead)"] = {
70415,
},
["The New You: Create Shiny Bling Cover"] = {
70417,
},
["Distanzzielerfassung"] = {
70418,
70419,
},
["Create Spirit of the Tauren"] = {
70420,
},
["Vampirfluch"] = {
70423,
},
["Alptraumkriecher"] = {
70427,
},
["Unheiliger Stoß"] = {
70437,
},
["Mutated Transformation Raid Whisper"] = {
70438,
},
["Adder Subtraction: Create Enervated Adder Cover"] = {
70441,
},
["Create Enervated Adder"] = {
70442,
},
["Teleport Players on Reset"] = {
70446,
71284,
},
["Flüchtiger Schlammkleber"] = {
70447,
},
["Vampiransturm"] = {
70449,
},
["Frostwirken"] = {
70452,
},
["Ooze Eruption Linked Aura"] = {
70453,
},
["The New You: Create Cool Shades Cover"] = {
70454,
},
["The New You: Create Hip New Outfit Cover"] = {
70455,
},
["Ooze Eruption Search Periodic"] = {
70457,
},
["Beruhigende Samenkörner"] = {
70458,
},
["Ooze Eruption Search Effect"] = {
70459,
},
["Eisflammenstrahl"] = {
70460,
},
["Coldflame Trap"] = {
70461,
},
["Cosmetic - Owlkin Frenzy"] = {
70462,
},
["Eislanzensalve"] = {
70464,
},
["Lichtstrahl des Sonnenbrunnens"] = {
70466,
},
["Mograine Forge Beam"] = {
70471,
},
["A Bazillion Macaroons?!: Fiery Boulder"] = {
70472,
},
["A Bazillion Macaroons?!: Summon Fiery Boulder Caster"] = {
70473,
},
["Sunwell Light Ray Aura"] = {
70474,
},
["Riesiger Insektenschwarm"] = {
70475,
},
["Begräbnisriten"] = {
70476,
},
["Quel'Delar läutern"] = {
70477,
70548,
},
["Kaja'Cola"] = {
70478,
70483,
165312,
165334,
201134,
462426,
466393,
466394,
466396,
},
["Geist freilassen"] = {
70479,
70480,
70481,
70482,
118580,
134229,
191316,
192615,
221859,
221860,
232027,
232073,
232074,
232075,
232076,
232077,
234833,
234834,
234836,
234837,
234838,
234839,
234841,
234842,
234843,
234844,
234845,
234846,
234847,
234849,
234850,
234851,
234852,
234854,
234855,
234856,
234857,
234858,
245096,
254041,
257922,
257923,
257924,
262189,
1292788,
},
["Verseuchte Insekten beschwören"] = {
70484,
},
["Zufälligen Ort anspringen"] = {
70485,
},
["Kaja'Cola: Toss Empty"] = {
70486,
},
["Sacred Shield Visual"] = {
70491,
},
["Schlammeruption"] = {
70492,
393143,
393148,
393149,
393207,
393209,
},
["Quel'Delars Zorn"] = {
70493,
},
["Cosmetic - Explosion, Shadow"] = {
70494,
74348,
},
["Summon Vile Spirits Effect"] = {
70497,
70499,
},
["Widerwärtige Geister"] = {
70498,
},
["Summon Vile Spirits Visual Periodic"] = {
70500,
},
["Vile Spirit Move Target Search"] = {
70501,
},
["Vile Spirit Damage Target Search"] = {
70502,
70534,
},
["Shadow's Edge Aura"] = {
70504,
},
["Summon Shadow's Edge Bunny"] = {
70508,
},
["Blaue Explosion"] = {
70509,
296209,
},
["Gefrorenes Nachspiel"] = {
70518,
},
["Frozen Aftermath 2"] = {
70520,
},
["Schwindelgefühl"] = {
70523,
},
["Jainas Ruf"] = {
70525,
70527,
70623,
},
["Summon Axe Bunny"] = {
70526,
},
["Master Summon Axe"] = {
70528,
},
["Axt Schattenschneide beschwören"] = {
70529,
},
["Volatile Ooze Beam Protection"] = {
70530,
},
["Summon Bloodhilt's Mount"] = {
70531,
},
["Summon Bloodhilt's Vanguard (Front)"] = {
70532,
},
["Summon Bloodhilt's Vanguard (Rear)"] = {
70533,
},
["Hordebanner"] = {
70535,
79064,
81679,
82259,
86591,
87093,
133801,
134106,
135871,
178685,
178687,
178688,
178689,
193926,
270445,
1246072,
},
["Geistalarm"] = {
70536,
70545,
70546,
70547,
70739,
70740,
},
["Verjüngte Vermeidung"] = {
70538,
},
["Erbrochener Schlamm"] = {
70539,
},
["Eisiges Gefängnis"] = {
70540,
383075,
383149,
},
["Befallen"] = {
70541,
120283,
170139,
170155,
170156,
170193,
170194,
170195,
170423,
170427,
174761,
204504,
204506,
260477,
310620,
328418,
408800,
409406,
410498,
434500,
452250,
1245672,
1245742,
1271961,
1292236,
1296338,
1296341,
1296345,
1296346,
},
["Mutiertes Schlitzen"] = {
70542,
},
["Blumenspur"] = {
70544,
414584,
414587,
414588,
424618,
},
["Gamaschen des gewobenen Todes"] = {
70550,
},
["Todesfroststiefel"] = {
70551,
},
["Lichtgewirkte Gamaschen"] = {
70552,
},
["Sandalen der Weihung"] = {
70553,
},
["Beinwickel der entfesselten Natur"] = {
70554,
},
["Gesegnete Cenariusstiefel"] = {
70555,
},
["Klingenstarrende Gamaschen"] = {
70556,
},
["Fußpolster des bevorstehenden Todes"] = {
70557,
},
["Blitzerfüllte Gamaschen"] = {
70558,
},
["Stiefel der Erdseele"] = {
70559,
},
["Drakonische Knochensplitterbeinschützer"] = {
70560,
},
["Felsenfeste Treter"] = {
70561,
},
["Reinstahlbeinplatten"] = {
70562,
},
["Beschützer des Lebens"] = {
70563,
},
["Beinplatten des schmerzhaften Todes"] = {
70565,
},
["Höllengefrostete Knochenmalmer"] = {
70566,
},
["Säulen der Macht"] = {
70567,
},
["Stiefel des königlichen Aufruhrs"] = {
70568,
},
["Force Player to Summon Wolf"] = {
70570,
},
["Holy Zone Visual"] = {
70571,
},
["Griff der Pein"] = {
70572,
133325,
191030,
},
["Zuckerherz"] = {
70574,
70575,
70576,
70577,
70578,
70579,
70580,
70581,
},
["Lich King Stun"] = {
70583,
},
["Throw Event"] = {
70585,
70587,
},
["Quel'Delar werfen"] = {
70586,
70700,
},
["Lich King Repel Hammer"] = {
70590,
},
["Alptraumnarbe"] = {
70593,
},
["Todeskälteblitz"] = {
70594,
70599,
},
["Lichträcher werfen"] = {
70595,
},
["Fehlgeschlagener Feuerball"] = {
70597,
},
["Sindragosas Furor"] = {
70598,
70608,
171686,
190778,
224399,
},
["Lichträcher beschwören"] = {
70603,
},
["Lichträcher"] = {
70606,
251079,
251080,
288631,
1251666,
1251667,
1251669,
1251670,
1251671,
1253867,
1253868,
1253869,
1253870,
1253871,
},
["Fehlgeschlagener Teleport"] = {
70607,
},
["Periodic Event Fail Check"] = {
70610,
},
["Event Fail Check"] = {
70611,
},
["Mopsiger Streuner"] = {
70613,
},
["AoD Special"] = {
70614,
},
["Failed Invis"] = {
70621,
},
["Gar'dul is in Command"] = {
70622,
},
["Blutheft hat das Kommando"] = {
70624,
},
["Frozen Aftermath - Feign Death"] = {
70630,
},
["Fackel schwingen"] = {
70631,
424546,
},
["Ruf von Sylvanas"] = {
70636,
70638,
70639,
70642,
},
["Make Uninteractible"] = {
70637,
},
["Capturing The Unknown: Player's Bind Sight"] = {
70641,
},
["Zap Vegard Bunny"] = {
70643,
},
["Vergard beschwören"] = {
70644,
},
["Ketten des Schattens"] = {
70645,
},
["Love - Create Snivel's Ledger"] = {
70646,
},
["Sammelset für hübsche Glücksbringer erschaffen"] = {
70648,
},
["Capturing The Unknown: Player's Screen Effect"] = {
70649,
},
["Item - Death Knight T10 Tank 2P Bonus"] = {
70650,
},
["Fire Portal Beam"] = {
70651,
},
["Item - Death Knight T10 Tank 4P Bonus"] = {
70652,
},
["Lich King Zap Player"] = {
70653,
},
["Item - Death Knight T10 Melee 2P Bonus"] = {
70655,
},
["Item - Death Knight T10 Melee 4P Bonus"] = {
70656,
},
["Vorteil"] = {
70657,
353566,
385380,
385382,
386611,
},
["Item - Druid T10 Restoration 2P Bonus"] = {
70658,
},
["Gnomischer Freudenspender"] = {
70660,
},
["Capturing The Unknown: See Invis Target Bunny 1"] = {
70661,
},
["Cosmetic - Portal, Shadow"] = {
70662,
},
["Item - Druid T10 Restoration 4P Bonus (Rejuvenation)"] = {
70664,
},
["Soul Spawn"] = {
70665,
},
["Gefangene Seele"] = {
70666,
72611,
1251112,
1251140,
1251291,
1251335,
},
["Frostmourne Spawn Sound"] = {
70667,
},
["Rot Worm Spawn"] = {
70668,
},
["Blutsaugendes Verrotten"] = {
70671,
70710,
},
["Lich King Despawn"] = {
70673,
},
["Vampirmacht"] = {
70674,
70677,
},
["Rot Worm Spawner"] = {
70675,
70676,
},
["Capturing The Unknown: See Invis Target Bunny 2"] = {
70678,
},
["Soul Despawn"] = {
70679,
},
["Capturing The Unknown: See Invis Target Bunny 3"] = {
70680,
},
["Capturing The Unknown: See Invis Target Bunny 4"] = {
70681,
},
["Crucible of Souls Missile"] = {
70682,
},
["Frost Portal Beam"] = {
70684,
},
["Shadow Portal Beam"] = {
70685,
},
["Capturing The Unknown: Bunny 2 Invis & State Visual"] = {
70686,
},
["Capturing The Unknown: Bunny 3 Invis & State Visual"] = {
70687,
},
["Capturing The Unknown: Bunny 4 Invis & State Visual"] = {
70688,
},
["Soul Despawn Aura"] = {
70689,
},
["Schild des Lichkönigs"] = {
70692,
},
["Uther Despawn"] = {
70693,
},
["Kriegsnarbendominanz"] = {
70694,
70697,
},
["Phase - Quest Zone-Specific 14"] = {
70695,
},
["Phase - Quest Zone-Specific 15"] = {
70696,
},
["Quel'Delars Wille"] = {
70698,
},
["Cosmetic Drowned State (Drowned Anim)"] = {
70699,
},
["Entwichenes Gas"] = {
70701,
},
["Set Quel'Delar World State"] = {
70703,
},
["Banner der Brennenden Klinge"] = {
70705,
162270,
295037,
},
["Level Up Effect - Red - Giant"] = {
70706,
},
["Windfury Visual"] = {
70707,
},
["Level Up Effect - Blue - Giant"] = {
70708,
},
["Raketenpacks entfernen"] = {
70713,
},
["Eisige Rüstung"] = {
70714,
},
["Flammender Brocken"] = {
70717,
},
["Item - Druid T10 Balance 2P Bonus"] = {
70718,
},
["Essenz der Gefangenen"] = {
70719,
70720,
73035,
73036,
},
["Item - Druid T10 Balance 4P Bonus"] = {
70723,
},
["Item - Druid T10 Feral 2P Bonus"] = {
70724,
},
["Item - Druid T10 Feral 4P Bonus"] = {
70726,
},
["Item - Hunter T10 2P Bonus"] = {
70727,
},
["Item - Hunter T10 4P Bonus"] = {
70730,
},
["Vegard Shield 2"] = {
70731,
},
["Glevensperrfeuer"] = {
70732,
},
["Gleve schleudern"] = {
70735,
70736,
70741,
70742,
84875,
84876,
135491,
326637,
326638,
327386,
},
["Vegard Summon Ghouls"] = {
70737,
},
["AoD Special - Vegard"] = {
70743,
},
["Ätzschlag"] = {
70744,
158807,
158834,
160255,
160256,
},
["Ping Ghoul Summoner"] = {
70745,
},
["Teleport in den Sonnenbrunnen"] = {
70746,
},
["Vervierfältigung"] = {
70747,
},
["Item - Mage T10 4P Bonus"] = {
70748,
},
["Item - Mage T10 2P Bonus"] = {
70752,
},
["Item - Paladin T10 Holy 2P Bonus"] = {
70755,
},
["Item - Paladin T10 Holy 4P Bonus"] = {
70756,
},
["Heiligkeit"] = {
70757,
},
["Item - Paladin T10 Protection 2P Bonus"] = {
70758,
},
["Errettung"] = {
70760,
196633,
441163,
441164,
441165,
441166,
1316490,
1316491,
1316492,
1316493,
},
["Item - Paladin T10 Protection 4P Bonus"] = {
70761,
},
["Item - Paladin T10 Retribution 4P Bonus"] = {
70762,
},
["Dream Portal Visual"] = {
70763,
71304,
},
["Bürgerkostüm"] = {
70764,
71084,
71315,
71368,
73104,
73809,
73810,
73811,
73812,
73813,
73814,
73815,
73922,
73923,
73924,
73925,
73927,
73928,
73929,
73930,
73931,
73932,
73933,
73934,
73935,
73936,
73937,
73938,
73939,
73940,
73941,
73942,
},
["Item - Paladin T10 Retribution 2P Bonus"] = {
70765,
},
["Traumstatus"] = {
70766,
},
["Umhüllung des Okkulten"] = {
70768,
},
["Göttlicher Sturm!"] = {
70769,
},
["Item - Priest T10 Healer 2P Bonus"] = {
70770,
},
["Schöne Grußkarte"] = {
70771,
70774,
70777,
70779,
},
["Gesegnete Heilung"] = {
70772,
},
["Hammer des Lichts Teleport"] = {
70781,
},
["Ghulberührung"] = {
70782,
},
["Ping Light's Vengeance"] = {
70784,
},
["Holy Bomb Visual"] = {
70785,
},
["Holy Bomb Explosion"] = {
70786,
},
["Heilige Aura"] = {
70788,
},
["Zap Ghouls Aura"] = {
70789,
},
["Ghule schocken"] = {
70790,
},
["Holy Aura Timer"] = {
70791,
},
["Vegard töten"] = {
70792,
},
["Force Reaction 0 to Friendly, Force Reaction"] = {
70793,
},
["Freezing Trap Effect"] = {
70794,
},
["Summon Dark Scout"] = {
70795,
},
["Belysras Talisman"] = {
70797,
},
["Item - Priest T10 Healer 4P Bonus"] = {
70798,
},
["Item - Priest T10 Shadow 2P Bonus"] = {
70800,
},
["Item - Priest T10 Shadow 4P Bonus"] = {
70801,
},
["Item - Rogue T10 4P Bonus"] = {
70803,
},
["Item - Rogue T10 2P Bonus"] = {
70805,
},
["Reißende Ströme"] = {
70806,
},
["Item - Shaman T10 Restoration 2P Bonus"] = {
70807,
},
["Item - Shaman T10 Restoration 4P Bonus"] = {
70808,
},
["Gekettete Heilung"] = {
70809,
},
["Item - Shaman T10 Elemental 2P Bonus"] = {
70811,
},
["Schutz vor gasförmiger Blähung"] = {
70812,
},
["Item - Shaman T10 Elemental 4P Bonus"] = {
70817,
},
["Vegard Death"] = {
70822,
},
["Summon Remains"] = {
70828,
307761,
},
["Elementare Wut"] = {
70829,
400473,
},
["Item - Shaman T10 Enhancement 2P Bonus"] = {
70830,
},
["Macht des Mahlstroms"] = {
70831,
191861,
191877,
221664,
221665,
},
["Item - Shaman T10 Enhancement 4P Bonus"] = {
70832,
},
["Dark Scout Safeguard"] = {
70833,
},
["Item - Warlock T10 2P Bonus"] = {
70839,
},
["Teuflische Absichten"] = {
70840,
},
["Item - Warlock T10 4P Bonus"] = {
70841,
},
["Manabarriere"] = {
70842,
87299,
104221,
190472,
},
["Item - Warrior T10 Protection 2P Bonus"] = {
70843,
},
["Item - Warrior T10 Protection 4P Bonus"] = {
70844,
},
["Item - Warrior T10 Melee 4P Bonus"] = {
70847,
},
["Quel'Delar Missile"] = {
70848,
},
["Zusätzliche Aufladung!"] = {
70849,
},
["Formbarer Glibber"] = {
70852,
70853,
72295,
72296,
72297,
341879,
341880,
341881,
},
["Item - Warrior T10 Melee 2P Bonus"] = {
70854,
},
["Teleport zum Oratorium der Verdammten"] = {
70856,
},
["Teleport zum Schädelbollwerk"] = {
70857,
},
["Teleport zum Dom des Todesbringers"] = {
70858,
},
["Teleport zur Oberen Spitze"] = {
70859,
},
["Teleport zum Frostthron"] = {
70860,
236244,
},
["Teleport zu Sindragosas Hort"] = {
70861,
},
["Skelett von Vergard beschwören"] = {
70862,
},
["Vegards Rache"] = {
70864,
},
["Essenz der Blutkönigin"] = {
70867,
70871,
70872,
70879,
70949,
70950,
433925,
},
["Smaragdgrüne Erquickung"] = {
70873,
},
["Blutkrallenpfeife"] = {
70874,
},
["Bloodtalon Hatchling Aura"] = {
70875,
},
["Traumwolke"] = {
70876,
},
["Rasender Blutdurst"] = {
70877,
72151,
72649,
202792,
205175,
423211,
434075,
},
["Face Ooze Spray Stalker"] = {
70881,
},
["Slime Spray Summon Trigger"] = {
70882,
},
["Schleimsprühen beschwören"] = {
70883,
},
["Begleiterschule"] = {
70884,
},
["Hakenschuss"] = {
70885,
87937,
195155,
256597,
},
["Vegards Durst"] = {
70886,
},
["Force Player to Cast Chain"] = {
70887,
},
["Hook Shot Chains"] = {
70888,
},
["Summon Troll Companion"] = {
70892,
},
["Lichträcher beschwören II"] = {
70894,
},
["Dunkle Machterfüllung"] = {
70896,
70901,
209323,
209329,
211947,
},
["Dunkles Martyrium"] = {
70897,
70903,
71236,
},
["Summon Named Raptor"] = {
70898,
},
["Named Raptor Guardian Aura"] = {
70899,
},
["Summon Named Raptor Aura"] = {
70902,
},
["Todeskälteschlag"] = {
70905,
70906,
357652,
357653,
},
["Harte Landung"] = {
70910,
122457,
156537,
198150,
199242,
231977,
275777,
371315,
},
["Entfesselte Seuche"] = {
70911,
},
["Beschwörungstimer: Unterdrücker"] = {
70912,
},
["Beschwörungstimer: Loderndes Skelett"] = {
70913,
},
["Beschwörungstimer: Mörderischer Zombie"] = {
70914,
},
["Beschwörungstimer: Gefräßige Monstrosität"] = {
70915,
},
["Beschwörungstimer: Auferstandener Erzmagier"] = {
70916,
},
["Unbound Plague Search Periodic"] = {
70917,
},
["Raptorseil werfen"] = {
70918,
},
["Raptorseil festzurren"] = {
70919,
},
["Unbound Plague Search Effect"] = {
70920,
},
["Gefräßige Monstrosität beschwören"] = {
70921,
70922,
},
["Unkontrollierbare Raserei"] = {
70923,
70924,
202804,
},
["Ride Named Raptor"] = {
70925,
},
["Forcecast Ride Named Raptor"] = {
70926,
},
["Raptorenseil"] = {
70927,
},
["Blood Queen Lana'thel - Mind Control Me"] = {
70931,
},
["Loderndes Skelett beschwören"] = {
70932,
70933,
},
["Herbeirufung des Blutes"] = {
70934,
70952,
70981,
70982,
70983,
71582,
71596,
},
["Unterdrücker beschwören"] = {
70935,
70936,
},
["Clear All Status Ailments"] = {
70939,
88067,
92594,
105560,
118444,
130421,
132215,
132245,
},
["Raptor Turn-in Credit"] = {
70941,
},
["Lavaeruptionsmann"] = {
70942,
},
["Raptor Lasso Credit"] = {
70943,
},
["Forcecast Raptor Summon Aura"] = {
70944,
},
["Vampirbiss"] = {
70946,
71726,
71837,
202805,
258825,
367375,
474237,
},
["Cosmetic - Flies (Chest)"] = {
70951,
},
["Seuchenkrankheit"] = {
70953,
},
["Cosmetic - Flies (Head)"] = {
70954,
},
["Unbound Plague Bounce Protection"] = {
70955,
},
["Cosmetic - Flies (Chest & Head)"] = {
70956,
},
["Mahka"] = {
70957,
},
["Wiederbelebten Fanatiker beschwören"] = {
70958,
},
["Blutspritzer kauen"] = {
70959,
},
["Knochenwirbel"] = {
70960,
91419,
91420,
114079,
},
["Zerschmetterte Knochen"] = {
70961,
70963,
},
["Wiederbelebten Anhänger beschwören"] = {
70962,
},
["Knockback 50 No Log"] = {
70966,
},
["Lichträcher beschwören III"] = {
70967,
},
["Love Scene Trigger 01"] = {
70968,
},
["Hammerschild"] = {
70970,
},
["Force Player to Summon Mahka"] = {
70976,
},
["Summon Mankrik"] = {
70977,
},
["Force Player to Summon Mankrik"] = {
70978,
},
["Umhüllung der Trauer"] = {
70985,
70986,
203033,
203035,
203057,
},
["Kalecgos Transformation"] = {
70993,
382168,
382169,
382172,
382175,
1238361,
},
["Präsenz der Sinistren"] = {
70994,
70995,
71952,
},
["Sample Quest Credit"] = {
71002,
},
["Vegards Berührung"] = {
71003,
71040,
},
["Parfümzerstäuber erstellen"] = {
71004,
},
["Duftwasserzerstäuber erstellen"] = {
71005,
},
["Schokoladenprobe erstellen"] = {
71006,
},
["Stachel"] = {
71007,
313608,
319452,
319455,
319469,
319837,
},
["Verfolger von Tal'doren beschwören"] = {
71008,
},
["Forcecast Summon Tal'doren Tracker"] = {
71011,
},
["Love Scene Start Trigger"] = {
71016,
},
["Force Player to Start Love Scene"] = {
71017,
},
["Retreat Trackers"] = {
71018,
},
["Ermatten"] = {
71023,
142989,
143919,
259921,
259928,
},
["Talent Tree Rank 1"] = {
71026,
},
["Talent Tree Rank 2"] = {
71027,
},
["Talent Tree Rank 3"] = {
71028,
},
["Gletscherexplosion"] = {
71029,
368640,
369017,
369018,
424120,
},
["Mörderischen Zombie beschwören"] = {
71031,
71032,
},
["Ruf des Novizen"] = {
71033,
},
["Troll Introduction Tracking Quest"] = {
71035,
},
["Summon Tobias"] = {
71036,
72470,
},
["Zuni Lvl 1 Trigger"] = {
71037,
},
["Tank Marker"] = {
71038,
71039,
},
["Dungeondeserteur"] = {
71041,
144075,
},
["Forcecast Summon Tobias"] = {
71042,
72471,
},
["Summon Silithid Swarmer"] = {
71059,
},
["Horn von Tal'doren"] = {
71061,
},
["Force Player to Summon Silithid Swarmer"] = {
71062,
},
["Force Player to Summon Silithid Grub"] = {
71063,
},
["Tiki Target Visual 1"] = {
71064,
},
["Tiki Target Visual 2"] = {
71065,
},
["Tiki Target Visual 3"] = {
71066,
},
["Neugeschmiedetes Saronit"] = {
71067,
},
["Execute GCD Reduced"] = {
71069,
},
["Invocation of Blood (V) Missile"] = {
71070,
},
["Slam GCD Reduced"] = {
71072,
},
["Invocation of Blood (V) Move"] = {
71075,
},
["Auferstandenen Erzmagier beschwören"] = {
71076,
71078,
},
["Schwanzschmetterer"] = {
71077,
},
["Invocation of Blood (K) Move"] = {
71079,
},
["Invocation of Blood (K) Missile"] = {
71080,
},
["Invocation of Blood (T) Missile"] = {
71081,
},
["Invocation of Blood (T) Move"] = {
71082,
},
["Manaleere"] = {
71085,
71086,
71179,
105034,
105505,
105530,
105534,
105536,
108222,
108223,
108224,
388863,
388866,
388868,
},
["Wunderschöne Rose"] = {
71087,
275539,
},
["Sprudelnder Eiter"] = {
71089,
},
["It's A Town-In-A-Box: Town-In-A-Box Plunger - Effect 2"] = {
71091,
},
["Ezra Grimms geradeso größeres Bier"] = {
71092,
},
["It's A Town-In-A-Box: Summon Smoke Bunny 01"] = {
71093,
},
["It's A Town-In-A-Box: Dalaran ForgeArms SmokeFX"] = {
71094,
},
["It's A Town-In-A-Box: Summon Smoke Bunny 02"] = {
71095,
},
["It's A Town-In-A-Box: Summon Smoke Bunny 03"] = {
71096,
},
["It's A Town-In-A-Box: Summon Smoke Bunny 04"] = {
71097,
},
["Mutationsauslösendes Spray"] = {
71103,
},
["Verseuchte Zombies erwecken"] = {
71159,
},
["Seuchengestank"] = {
71160,
71805,
},
["Göttliche Eingebung"] = {
71166,
269243,
},
["Unerfülltes Verlangen"] = {
71168,
},
["Schicksal des Schattens"] = {
71169,
},
["Ferngesteuertes Feuerwerk"] = {
71170,
},
["Modell des Sonnenbrunnens"] = {
71171,
},
["Make me a Tankard"] = {
71185,
},
["Erfahren"] = {
71188,
163079,
},
["Traumwandlers Zorn"] = {
71189,
},
["Veteran"] = {
71193,
84655,
163080,
},
["Elite"] = {
71195,
396395,
},
["Traumriss"] = {
71196,
},
["Tal'doren Well"] = {
71200,
},
["Berührung der Unbedeutsamkeit"] = {
71204,
},
["Spawn Chest"] = {
71207,
},
["Sabotage"] = {
71225,
107093,
107094,
107119,
107268,
107291,
110097,
113645,
142565,
152744,
153064,
158148,
184565,
194808,
194809,
246520,
282358,
283320,
283376,
284061,
286402,
288860,
288864,
431845,
439981,
440060,
440061,
440062,
440064,
440066,
440067,
440068,
},
["Käsekopf"] = {
71230,
},
["Mograine Forge Gossip"] = {
71231,
},
["Entschlossenheit des Anhängers"] = {
71234,
},
["Entschlossenheit des Fanatikers"] = {
71235,
},
["Fluch der Starre"] = {
71237,
},
["Ride Glaive Thrower"] = {
71238,
},
["Erinnerungen an die Ahnen"] = {
71239,
},
["Tiki Target Death"] = {
71240,
},
["Summon Zuni (Lvl 1)"] = {
71241,
91404,
},
["Präsenz des Kriegsfürsten"] = {
71244,
},
["Flüstern unterdrücken"] = {
71248,
},
["Erstickende Gasbombe"] = {
71255,
},
["Barbarischer Stoß"] = {
71257,
},
["Choking Gas Bomb Periodic Trigger"] = {
71259,
},
["Schwärmende Schatten"] = {
71264,
71265,
71266,
71267,
71268,
71277,
71861,
72985,
182801,
238501,
},
["Arktische Kühle"] = {
71270,
71271,
},
["Choking Gas Bomb Summon (Dest)"] = {
71273,
},
["Gefrorene Kugel"] = {
71274,
71285,
71286,
72067,
72068,
72081,
72082,
72091,
72092,
72093,
72094,
82736,
84714,
84721,
92267,
92269,
92270,
92302,
92303,
95883,
99250,
136564,
165443,
165501,
195643,
198149,
289308,
327137,
361372,
362625,
397645,
397646,
397709,
397710,
397711,
397712,
1322163,
1322164,
},
["Choking Gas Bomb Summon (East)"] = {
71275,
},
["Choking Gas Bomb Summon (West)"] = {
71276,
},
["Erstickendes Gas"] = {
71278,
139469,
139470,
139477,
279195,
279196,
279197,
302139,
325526,
368858,
368859,
369762,
369763,
},
["Erstickende Gasexplosion"] = {
71279,
},
["Choking Gas Bomb Periodic Explosion Trigger"] = {
71280,
},
["Slave Trigger Closest"] = {
71281,
},
["Forcecaster Slave Trigger"] = {
71291,
},
["Traumportal beschwören"] = {
71301,
71305,
72220,
72223,
72224,
72225,
},
["Gefallenen der Ymirjar erwecken"] = {
71302,
},
["Ymirjar beschwören"] = {
71303,
},
["Verdrehte Winde"] = {
71306,
},
["Krick Kill Credit"] = {
71308,
},
["Schattenschneide ziehen"] = {
71310,
},
["Caladis Brightspear Invisibility"] = {
71311,
},
["Myralion Sunblaze Invisibility"] = {
71312,
},
["See Caladis Brightspear Invis"] = {
71313,
},
["See Myralion Sunblaze Invis"] = {
71314,
},
["Abklingzeit von Dungeons"] = {
71328,
},
["Cosmetic - Blacksmith Smoke (World)"] = {
71333,
},
["Spawn Lasher Seed"] = {
71334,
},
["Pakt der Sinistren"] = {
71336,
71340,
71341,
71390,
},
["Erschütternder Schock"] = {
71337,
1243018,
1243063,
},
["Herzbrecher X-45"] = {
71342,
},
["Blutblütensamen fangen"] = {
71349,
},
["Feuer konzentrieren"] = {
71350,
83468,
472658,
472661,
474356,
1217450,
1217451,
1277546,
1277549,
},
["Start Halls of Reflection Quest"] = {
71351,
71542,
},
["Escaping Arthas Kill Credit"] = {
71352,
},
["Capture Lasher Seed Effect"] = {
71353,
},
["Erbschafts-Erfahrungsbonus +5%"] = {
71354,
},
["Trading Up: Wild Clucker Egg Visual"] = {
71355,
},
["Welpen befehligen"] = {
71357,
},
["Summon Juvenile Bloodpetals"] = {
71358,
},
["Invisible Channel Beam"] = {
71359,
74345,
76883,
156095,
269162,
},
["Un'Goro Lasher Death Effect"] = {
71360,
},
["Lasher Pack Death Effect"] = {
71364,
},
["Wachen einfrieren"] = {
71365,
},
["Schwimmen in Teer"] = {
71366,
},
["Lakkari Tar Pit Slow Swim Trigger Aura"] = {
71374,
},
["Gaseous Blight Spigot Visual"] = {
71379,
},
["Mograine Axe Timer Aura"] = {
71385,
},
["Rapier der Gilnearischen Patrioten"] = {
71388,
},
["Mograine entwaffnen"] = {
71389,
},
["Lich King Whisper Event"] = {
71391,
},
["LK Whisper Suppression Aura"] = {
71392,
},
["Zorn der Gefallenen"] = {
71396,
216272,
},
["Item - Icecrown 25 Emblem Melee Trinket"] = {
71397,
},
["Escortee Speed 6->10"] = {
71398,
},
["Escortee Speed 6->13"] = {
71399,
},
["Eisige Wut"] = {
71401,
71541,
},
["Item - Icecrown 10 Normal Melee Trinket"] = {
71402,
},
["Tödliche Fehler"] = {
71403,
},
["Item - Icecrown Dungeon Melee Trinket"] = {
71404,
},
["Schattenlanze"] = {
71405,
89555,
89556,
139465,
341890,
1279666,
1279667,
},
["Zornverstärker"] = {
71406,
71545,
348249,
},
["A-Me Select and Run To Nearest Gorilla"] = {
71407,
},
["Cosmetic - Conjure Item Visual State"] = {
71408,
},
["Cosmetic - Deterrence Visual State"] = {
71409,
},
["Cosmetic - Steam Tank Idle Sound"] = {
71411,
},
["Grünen Schlamm beschwören"] = {
71412,
71413,
},
["Orangefarbenen Schlamm beschwören"] = {
71414,
71415,
},
["The Biggest Egg Ever: Mechachicken's Rocket Barrage Aura Trigger"] = {
71416,
},
["The Biggest Egg Ever: Mechachicken's Rocket Barrage Aura Effect"] = {
71417,
},
["Escortee Speed 6->6"] = {
71418,
},
["Cosmetic - Fel Reaver Idle Sound"] = {
71419,
},
["Kokosnuss zerbrechen"] = {
71421,
},
["The Biggest Egg Ever: Summon The Biggest Egg Ever Visual Bunny"] = {
71422,
},
["The Biggest Egg Ever: Mechachicken Overload"] = {
71423,
},
["Slime Puddle Trigger"] = {
71424,
},
["Slime Puddle Summon Trigger 1"] = {
71425,
},
["Energetisierter Strahl"] = {
71431,
},
["Partikel des Zorns"] = {
71432,
348251,
},
["Zorn manifestieren"] = {
71433,
71434,
331129,
331130,
331131,
348252,
},
["+10 Angelfertigkeit"] = {
71435,
95243,
128586,
174472,
},
["Teleport: Beutebucht"] = {
71436,
},
["Level Up Effect - Red - Big"] = {
71437,
},
["Unstable Ooze Explosion Suicide Trigger"] = {
71441,
},
["Summon Squawky"] = {
71442,
},
["Dunkler Blutschuss"] = {
71445,
71446,
71471,
71818,
341878,
},
["Blutschusseinschlag"] = {
71447,
341877,
},
["Force Player to Summon Druid Trainer"] = {
71448,
},
["Druidenlehrer beschwören"] = {
71449,
},
["Uniform des Krone Paket-Services"] = {
71450,
},
["Damsel Finder Pulse Spell"] = {
71452,
},
["Saving Damsels: Quest Accept"] = {
71453,
},
["Forcecast Class Credit Aura"] = {
71454,
79137,
},
["Rennt weg!"] = {
71455,
},
["Damsel Vision - See Invis 1"] = {
71456,
},
["Damsel Invisibility - Quest Invis 1"] = {
71457,
},
["Summon Maximillian 1"] = {
71458,
},
["Schmuggelware der Chemiemanufaktur Krone"] = {
71459,
},
["Killing Dragons: Quest Accept"] = {
71460,
},
["Praying to the Spirits: Quest Accept"] = {
71461,
},
["Speer entfernen"] = {
71462,
117924,
295734,
295735,
330307,
401004,
401006,
401007,
401012,
401034,
404144,
406814,
},
["Ätherschild"] = {
71463,
316869,
},
["Heilige Woge"] = {
71464,
71465,
393811,
456100,
456940,
},
["Nature Channeling"] = {
71467,
73093,
},
["Ätherschlag"] = {
71468,
},
["Damsel Finder Aura"] = {
71470,
},
["Summon View Vehicle"] = {
71472,
},
["Stärke der Taunka"] = {
71484,
71561,
},
["Beweglichkeit der Vrykul"] = {
71485,
71556,
},
["Macht der Taunka"] = {
71486,
71558,
449281,
},
["Zielsicherheit der Eisenzwerge"] = {
71491,
71559,
449282,
},
["Geschwindigkeit der Vrykul"] = {
71492,
71560,
449278,
},
["Summon Tara and Doreen"] = {
71493,
},
["Rachsüchtiger Schlag"] = {
71494,
71544,
131034,
258441,
258442,
},
["Force Player to Summon Explosion View"] = {
71496,
},
["Teleport and Remove Aura"] = {
71497,
},
["See Maximillian - See Quest Invis 2"] = {
71498,
},
["Maximillian Invisiblity - Quest Invis 2"] = {
71499,
},
["Un'Goro Maximillian Guardian Aura"] = {
71502,
},
["Mirror Image Aura"] = {
71505,
76757,
79483,
84259,
84286,
85912,
86270,
86784,
87671,
88630,
90746,
91428,
91712,
93996,
97283,
97579,
97651,
98067,
98581,
100856,
111232,
147365,
179401,
179402,
179403,
207669,
287843,
},
["Summon Doppleganger"] = {
71506,
},
["Schwer parfümiert"] = {
71507,
71520,
},
["Kürzlich analysiert"] = {
71508,
},
["Soldat der Schlacht um Gilneas"] = {
71511,
72069,
309714,
},
["Force Player to Cast Mirror Image"] = {
71513,
74317,
88631,
100857,
},
["Unholy Infusion Credit"] = {
71518,
},
["Item - Icecrown 25 Normal Melee Trinket"] = {
71519,
},
["Materialien der Chemiemanufaktur Krone"] = {
71522,
71539,
},
["Seuchenfassabschuss"] = {
71526,
71804,
71867,
219983,
220849,
},
["Finding Sylvanas Credit"] = {
71536,
},
["Finding Jaina Credit"] = {
71538,
},
["Item - Icecrown 10 Heroic Melee Trinket"] = {
71540,
},
["Ringo ohrfeigen"] = {
71543,
},
["Item - Icecrown 25 Heroic Melee Trinket"] = {
71562,
},
["Tödliche Präzision"] = {
71563,
71564,
381542,
},
["Item - Icecrown Dungeon Healer Trinket"] = {
71567,
},
["Dringlichkeit"] = {
71568,
431045,
},
["Erhöhte Seelenstärke"] = {
71569,
},
["Kultivierte Macht"] = {
71570,
71572,
},
["Item - Icecrown 10 Normal Caster Trinket"] = {
71571,
},
["Item - Icecrown 10 Heroic Caster Trinket"] = {
71573,
},
["Item - Icecrown 10 Normal Tank Trinket"] = {
71576,
},
["Item - Icecrown 10 Heroic Tank Trinket"] = {
71578,
},
["Icecrown - Reputation Ring - Caster Path"] = {
71581,
},
["Icecrown - Reputation Ring - Caster Path - Clear Others"] = {
71583,
},
["Revitalisiert"] = {
71584,
},
["Item - Icecrown 25 Emblem Healer Trinket"] = {
71585,
},
["Seuchenwerferrucksack"] = {
71589,
71856,
71869,
89285,
89286,
250088,
},
["Cosmetic - Explosion (Chemical Wagon)"] = {
71599,
},
["Kraftsog"] = {
71600,
71643,
215414,
250245,
353234,
353237,
353279,
353280,
356972,
382628,
385026,
394875,
400474,
400475,
},
["Item - Icecrown 25 Normal Caster Trinket 1 Base"] = {
71602,
},
["Mutierte Stärke"] = {
71603,
71604,
},
["Item - Icecrown 25 Normal Caster Trinket 2"] = {
71606,
},
["Licht freisetzen"] = {
71607,
71646,
},
["The Biggest Egg Ever: Egg Fountain"] = {
71608,
},
["Echos des Lichts"] = {
71610,
71641,
},
["Item - Icecrown 25 Normal Healer Trinket 2"] = {
71611,
},
["Summon Vision of Charlga"] = {
71612,
},
["Tränengas"] = {
71615,
71617,
71618,
257363,
257371,
257398,
268022,
271269,
271270,
463554,
463939,
472041,
1213476,
1217282,
1217283,
},
["Nightmare Scar Criteria Done"] = {
71619,
},
["Tear Gas Cancel"] = {
71620,
},
["Gebräu herstellen"] = {
71621,
71704,
},
["Heißblütiges Schlitzen"] = {
71623,
72261,
72264,
},
["Damsel by the Shore Kill Credit"] = {
71629,
},
["Destroy Blood Elf's Belongings"] = {
71632,
},
["Item - Icecrown 25 Normal Tank Trinket 1"] = {
71634,
},
["Aegis von Dalaran"] = {
71635,
71638,
},
["Item - Icecrown 25 Heroic Caster Trinket 2"] = {
71637,
},
["Item - Icecrown 25 Heroic Tank Trinket 1"] = {
71640,
},
["Item - Icecrown 25 Heroic Healer Trinket 2"] = {
71642,
},
["Item - Icecrown 25 Heroic Caster Trinket 1 Base"] = {
71645,
},
["Dampfbetriebener Mechahai-X"] = {
71648,
71661,
},
["Damsel in the Cliffs Kill Credit"] = {
71649,
},
["Icecrown - Reputation Ring - Melee Path"] = {
71650,
},
["Icecrown - Reputation Ring - Melee Path - Clear Others"] = {
71651,
},
["Icecrown - Reputation Ring - Tank Path - Clear Others"] = {
71652,
},
["Icecrown - Reputation Ring - Tank Path"] = {
71653,
},
["Icecrown - Reputation Ring - Healer Path - Clear Others"] = {
71654,
},
["Icecrown - Reputation Ring - Healer Path"] = {
71655,
},
["Talked to Mankrik"] = {
71656,
},
["Tödlicher Eibeschuss"] = {
71657,
},
["Ei-senhartes Bombardement"] = {
71658,
},
["Verfluchter Laserstrahl"] = {
71659,
},
["A Goblin In Shark's Clothing: Mechashark X-Steam Controller"] = {
71662,
},
["A Goblin In Shark's Clothing: Mechashark X-Steam's Visual Aura"] = {
71663,
},
["A Goblin In Shark's Clothing: Mechashark X-Steam's Above Water Controller"] = {
71664,
},
["Erstickung"] = {
71665,
},
["Krächzerchen töten"] = {
71682,
},
["Damsel of the North Kill Credit"] = {
71683,
},
["Fossilienfinder 3000"] = {
71684,
},
["A Goblin In Shark's Clothing: Involuntary Exit - Effect"] = {
71685,
},
["Generic Quest Invisibility 1 Cancel (SELF)"] = {
71689,
},
["A Goblin In Shark's Clothing: Involuntary Exit - Master"] = {
71690,
},
["Angler"] = {
71692,
},
["Mutation heilen"] = {
71693,
},
["Cleanse Mutation Raid Whisper"] = {
71694,
},
["Nightmare Mass Kill Tracker"] = {
71695,
},
["Nightmare Mass Killed Aura"] = {
71696,
},
["Enormen Dinosaurierknochen ausgraben"] = {
71697,
},
["Nightmare Mass Aura Cancel"] = {
71701,
},
["Kriegsfalken beschwören"] = {
71705,
},
["Ball of Flames Visual"] = {
71706,
},
["Mächtiges Leuchtfeuer"] = {
71708,
245364,
245392,
245415,
245416,
245417,
246037,
246051,
246052,
246053,
246054,
246055,
246056,
},
["Ball of Flames Periodic"] = {
71709,
},
["Summon Maximillian 2"] = {
71710,
},
["Summon Gray's Abomination"] = {
71711,
},
["Flenni beschwören"] = {
71712,
71744,
71751,
71762,
71763,
71765,
},
["Durchsucht die Bank"] = {
71713,
71759,
},
["Flennis Rakete"] = {
71715,
},
["Steam Fury Finder Pulse Spell"] = {
71716,
},
["Steam Fury Finder Aura"] = {
71717,
},
["Flamme herbeizaubern"] = {
71718,
},
["Ball of Flames Summon"] = {
71719,
72041,
},
["Steam Fury Prayer Kill Credit"] = {
71720,
},
["Meister der Wurzeln"] = {
71722,
},
["Tauren Prisoner Trigger"] = {
71724,
},
["Seuchenwolke der Verlassenen"] = {
71732,
},
["Bank durchsucht"] = {
71734,
},
["A Goblin In Shark's Clothing: Don't Jump"] = {
71735,
},
["Auktionshaus durchsucht"] = {
71739,
},
["Barbier durchsucht"] = {
71742,
},
["Durchsucht das Auktionshaus"] = {
71745,
71760,
},
["A Goblin In Shark's Clothing: Leaving Dire Strait Warning"] = {
71749,
},
["Blind!"] = {
71750,
},
["Durchsucht den Barbier"] = {
71752,
71758,
},
["Zerschmetterter Wille"] = {
71753,
71754,
},
["Gerissene Bombe"] = {
71755,
},
["Ball of Flames Proc"] = {
71756,
},
["Erkankt"] = {
71764,
},
["Phase Shift 1: Echo Isles"] = {
71768,
},
["Ooze Spell Tank Protection"] = {
71770,
},
["Un'Goro Pit Bunny - Instakill Dinosaur"] = {
71771,
},
["Blutschusswirbel"] = {
71772,
71899,
},
["Lichtsegen"] = {
71773,
71797,
182235,
182236,
241712,
286551,
334943,
1263768,
1278136,
1303796,
},
["Fleisch werfen"] = {
71775,
110356,
143825,
145860,
213137,
245489,
320589,
325469,
326745,
334747,
336158,
338653,
338939,
1273082,
1273083,
1291387,
},
["Snivel Rustrocket Invisibility"] = {
71776,
},
["See Snivel Rustrocket Invis"] = {
71777,
},
["Hammer des Verrats"] = {
71784,
},
["Fledgling Colossus Teleport"] = {
71790,
},
["Gorishi Fledgling Colossus Transform"] = {
71794,
},
["Gorishi Fledgling Colossus Kill Credit"] = {
71795,
},
["Maximillian's Dragon Search"] = {
71798,
},
["Maximillians Ansturm"] = {
71799,
},
["Maximillian's Dragon Finder Aura"] = {
71800,
},
["Vashj'elan Siren: Water Cosmetic"] = {
71802,
},
["Gleißende Funken"] = {
71806,
71807,
341957,
341958,
},
["Slime Spigot"] = {
71808,
},
["Frostwyrm des zornerfüllten Gladiators"] = {
71810,
},
["Strange Tentacle: Constrict Ride Vehicle"] = {
71813,
},
["Strange Tentacle: Constrict Cover"] = {
71814,
},
["Machterfüllte Schattenlanze"] = {
71815,
},
["Phase Transition Cosmetic Beam Orange"] = {
71823,
},
["Phase Transition Cosmetic Beam Green"] = {
71825,
},
["Plague Barrel Transform"] = {
71830,
},
["Image of Nozdormu Transform (DO NOT TRANSLATE)"] = {
71832,
},
["Illusory Diemetradon Aura 2"] = {
71833,
},
["Item - Icecrown 25 Normal Ranged Weapon Proc"] = {
71835,
},
["Item - Icecrown 25 Heroic Ranged Weapon Proc"] = {
71836,
},
["Giftmüllschleimling"] = {
71840,
},
["Item - Icecrown 25 Normal Caster Weapon Proc"] = {
71845,
},
["Item - Icecrown 25 Heroic Caster Weapon Proc"] = {
71846,
},
["Kleintiertöterangriff"] = {
71847,
},
["Kleintiertöter"] = {
71849,
},
["Zaubermacht erhöhen"] = {
71851,
71852,
71853,
71860,
},
["Toxic Wasteling Grow"] = {
71854,
},
["Bilgewater Cartel Represent: Force Cast"] = {
71855,
},
["Banner des Bilgewasserkartells"] = {
71857,
1218159,
},
["Angriffskraft 150"] = {
71858,
},
["Ausgeschalteter Eiskronenteleport"] = {
71862,
71863,
},
["Item - Icecrown 25 Normal Healer Weapon Proc"] = {
71865,
},
["Item - Icecrown 25 Heroic Healer Weapon Proc"] = {
71868,
},
["Item - Icecrown 25 Normal Tank Weapon Proc"] = {
71871,
},
["Item - Icecrown 25 Heroic Tank Weapon Proc"] = {
71873,
},
["Toxic Wasteling Devour"] = {
71874,
},
["Nekrotische Berührung"] = {
71875,
71877,
71879,
309566,
309567,
315088,
322879,
360261,
},
["Item - Icecrown 25 Normal Slow Melee Weapon Proc"] = {
71876,
},
["Item - Icecrown 25 Heroic Slow Melee Weapon Proc"] = {
71878,
},
["Item - Icecrown 25 Normal Dagger Proc"] = {
71880,
},
["Item - Icecrown 25 Heroic Dagger Proc"] = {
71892,
},
["Tränke schlucken"] = {
71893,
},
["Plague Barrel Transform Visual"] = {
71895,
},
["Bestattungsgabe"] = {
71898,
},
["Item - Shadowmourne Legendary"] = {
71903,
},
["Chaosbann"] = {
71904,
73422,
355829,
356043,
356046,
357349,
359396,
359435,
359436,
359437,
},
["Seelenfragment"] = {
71905,
82224,
96962,
97131,
137641,
137643,
137645,
137670,
184178,
190257,
203795,
204062,
204255,
204256,
216195,
219712,
219724,
219739,
219741,
264944,
265024,
296967,
296981,
297017,
328957,
345802,
345803,
356042,
421879,
421977,
422427,
1222385,
1223412,
1225208,
1231086,
1286765,
1286772,
1286774,
1286839,
1297886,
1309400,
},
["Herzbrecher"] = {
71909,
75924,
210738,
221536,
228528,
290537,
290555,
},
["Strange Tentacle: Base Effect"] = {
71910,
},
["Unwiderstehliches Poolpony"] = {
71914,
},
["Summon Honor's Stand Lumberjack"] = {
71915,
},
["Irresistible Pool Pony: Naga Hatchling Proximity Control - Master"] = {
71917,
},
["Irresistible Pool Pony: Summon Naga Hatchling 02"] = {
71918,
},
["Irresistible Pool Pony: Summon Naga Hatchling 01"] = {
71919,
},
["Wilder Sprung"] = {
71921,
82828,
87844,
87846,
91077,
100872,
140080,
140081,
140082,
200618,
236448,
263142,
263143,
278976,
278988,
357828,
1299125,
1299133,
},
["Talked to Mankrik Cancel"] = {
71922,
},
["Alptraumwolke"] = {
71939,
71970,
373370,
373371,
373380,
373388,
},
["Schreckliche Alpträume"] = {
71940,
71941,
},
["Schockvortex"] = {
71944,
71945,
72037,
72633,
},
["Alpträume"] = {
71946,
122770,
122775,
122777,
191641,
191642,
193069,
200177,
205661,
205662,
209709,
209905,
214712,
221791,
224502,
311124,
311772,
331902,
331903,
},
["Gas Mask Visual (Purple)"] = {
71947,
},
["Schaden kopieren"] = {
71948,
125458,
130211,
179505,
180563,
},
["Frenzied Bloodthirst Visual"] = {
71949,
},
["Leuchtende Aura"] = {
71953,
},
["Heiliger Champion"] = {
71954,
},
["Fokussierte Angriffe"] = {
71955,
},
["Erfrischender Regen"] = {
71956,
},
["Klebrigen Teer abkratzen"] = {
71969,
71978,
},
["Hittin' Ya Proc"] = {
71971,
},
["Hittin' Ya Effect"] = {
71972,
},
["Schlangenspucken"] = {
71973,
142772,
},
["Schlangenzauberschutz"] = {
71974,
142770,
210856,
247568,
247570,
258215,
344727,
344729,
1292499,
1297029,
1297030,
1317601,
},
["Alptraumportal beschwören"] = {
71977,
71987,
72480,
72481,
72482,
72483,
},
["Nightmare Portal Visual (Pre-effect)"] = {
71986,
},
["Ekelhafte Dämpfe"] = {
71988,
},
["Un'Goro Pit Bunny Aura"] = {
71989,
},
["Schattenaffinität"] = {
71990,
},
["Un'Goro Pit Bunny - Quest Credit"] = {
71991,
},
["Force Player to Summon Lumberjack"] = {
71992,
},
["Gefrorener Schlaghammer"] = {
71993,
72122,
},
["Nightmare Portal Visual"] = {
71994,
76714,
},
["Summon Manifestation"] = {
71996,
},
["Force Player Add Summons"] = {
71997,
},
["Ruins of Vashj'elan: See Ace Quest Invis 1"] = {
71999,
},
["Player Fortress"] = {
72000,
},
["Surrender Or Else!: Quest Accept"] = {
72001,
},
["Emberstone Cannon Effect"] = {
72009,
},
["Glutsteinkanone"] = {
72013,
},
["Schneesturm"] = {
72034,
148540,
148544,
162309,
198483,
211712,
341821,
373198,
381522,
381706,
385914,
417018,
417026,
},
["Surrender Or Else!: Kill Credit"] = {
72035,
},
["Whiteout Visual"] = {
72036,
},
["Machterfüllter Schockvortex"] = {
72038,
72039,
},
["Machtvolle Flamme herbeizaubern"] = {
72040,
},
["Summon Suspicious Mound of Dirt"] = {
72042,
},
["Schattensturz"] = {
72044,
},
["Gefrorener Strom"] = {
72045,
},
["Summon Channel Bunny"] = {
72046,
},
["Kinetische Bombe"] = {
72052,
72053,
72080,
72087,
},
["Kinetic Bomb Visual"] = {
72054,
},
["Absorptionsschild"] = {
72055,
},
["Summon Manifestation AICast"] = {
72056,
},
["Surrender Or Else!: Summon Ace"] = {
72058,
},
["Instabil"] = {
72059,
130977,
133096,
145951,
171937,
172383,
203027,
217705,
220156,
229971,
236496,
237720,
244638,
246892,
264869,
288014,
375509,
378125,
388631,
474006,
1256785,
1256786,
1273104,
1273124,
1273302,
1273303,
1290225,
1296702,
1303019,
1303027,
1303031,
},
["Umhüllung des Schutzes"] = {
72065,
},
["Umhüllung des Zauberschutzes"] = {
72066,
},
["Territorialfetisch platzieren"] = {
72070,
},
["Territorialfetisch"] = {
72072,
},
["Surrender Or Else!: Summon Naga Hatchlings"] = {
72073,
},
["Surrender Or Else!: Faceless of the Deep - Beam Effect"] = {
72076,
},
["Surrender Or Else!: Goblin Banner Aura"] = {
72077,
},
["BFGC Cleanup"] = {
72078,
},
["Frozen Orb Health Periodic"] = {
72079,
},
["Random Aggro"] = {
72084,
83878,
},
["Surrender Or Else!: Despawn Summons"] = {
72085,
},
["Surrender Or Else!: Summons Master"] = {
72086,
},
["Gefrierender Boden"] = {
72090,
335960,
336389,
345631,
},
["Blood Orb Cast Visual"] = {
72099,
},
["Blood Orb State Visual"] = {
72100,
},
["Genn Vs Sylvanas"] = {
72107,
},
["Schild der Banshee"] = {
72112,
},
["Heulen der Bansheekönigin"] = {
72113,
},
["Liam Sylvanas Dummy"] = {
72115,
},
["Shoot Liam"] = {
72116,
},
["Un'Goro Pylon Beam Effect - West"] = {
72117,
},
["Surrender Or Else!: Faceless of the Deep - Freeze Anim"] = {
72126,
},
["Un'Goro: Titan Vision (See Invis 03)"] = {
72127,
},
["Un'Goro: Titan Vision (See Invis 03) (5 sec duration)"] = {
72128,
},
["Un'Goro: Titan Invisibility (Invis 03)"] = {
72129,
},
["Spirit Activate Visual"] = {
72130,
},
["Machterfülltes Blut entfernen"] = {
72131,
},
["Schmerz und Leid"] = {
72133,
74115,
74116,
74117,
93581,
93605,
93608,
93609,
390689,
1215094,
},
["Gorerot Threat"] = {
72135,
},
["Gorerot Periodic"] = {
72136,
},
["Un'Goro Pylon Cosmetic - West"] = {
72138,
},
["Un'Goro Pylon Cosmetic - North"] = {
72139,
},
["Un'Goro Pylon Beam Effect - North"] = {
72140,
},
["Un'Goro Pylon Beam Effect - East"] = {
72141,
},
["Un'Goro Pylon Cosmetic - East"] = {
72142,
},
["Orangene Verseuchungsrückstände"] = {
72144,
},
["Grüne Verseuchungsrückstände"] = {
72145,
},
["Quest - J.D. Collie - Any Pylon Quest Completed"] = {
72150,
},
["Quest - J.D. Collie - Any Pylon Quest Completed Forcecast"] = {
72152,
},
["Gestillter Durst"] = {
72154,
183848,
},
["Pesthauchprobe sammeln"] = {
72155,
},
["Illusorische Blutblüte"] = {
72156,
},
["Quest Phase 06"] = {
72157,
},
["The Shaper's Terrace - Portal to Terrace Effect"] = {
72158,
},
["The Shaper's Terrace - Portal to Terrace"] = {
72159,
},
["The Shaper's Terrace - Portal to Marshal's Stand Effect"] = {
72160,
},
["The Shaper's Terrace - Portal to Marshal's Stand"] = {
72161,
},
["Rückkehr zu Nablya"] = {
72165,
},
["Ever Watching From Above - Bloodpetal Aura"] = {
72168,
},
["Blutbestie rufen"] = {
72172,
72173,
72356,
72357,
72358,
},
["Illusorischer Pterrordax"] = {
72174,
},
["Ever Watching From Above - Pterrordax Teleport Effect"] = {
72175,
},
["Blutverbindung"] = {
72176,
72178,
72195,
72202,
276091,
355761,
355767,
355768,
355769,
355804,
357347,
359395,
359420,
359421,
359422,
},
["Pterrorspurt"] = {
72177,
},
["Ever Watching From Above - Pterrordax Aura"] = {
72179,
},
["Aggro Nearest Slave"] = {
72180,
},
["Illusorischer Gorilla"] = {
72181,
},
["Ever Watching From Above - Gorilla Teleport Effect"] = {
72182,
},
["Gorillawissen"] = {
72183,
},
["Wissen des Stampfers"] = {
72184,
},
["Wissen des Donnerers"] = {
72185,
},
["Ever Watching From Above - Gorilla Kill Credit"] = {
72186,
},
["Ever Watching From Above - Gorilla Aura"] = {
72187,
},
["Illusorisches Dimetrodon"] = {
72189,
},
["Humanoide gebissen"] = {
72190,
},
["Ever Watching From Above - Diemetradon Teleport Effect"] = {
72191,
},
["Ever Watching From Above - Diemetradon Kill Credit"] = {
72192,
},
["Ever Watching From Above - Pterrordax Kill Credit"] = {
72193,
},
["Ever Watching From Above - Diemetradon Aura"] = {
72197,
},
["Gequälter Wutanfall"] = {
72203,
},
["Jump Charge Unit"] = {
72204,
82101,
86212,
124388,
124497,
},
["Mograine Forge Beam II"] = {
72209,
},
["Knochige Rüstung"] = {
72210,
},
["Summon Shadowmourne Bunny"] = {
72212,
},
["Schattengramaxt beschwören"] = {
72213,
},
["Magenblähung"] = {
72214,
72219,
72231,
212383,
},
["Frostfallenaura"] = {
72217,
80019,
},
["Lotterieglück"] = {
72221,
1217990,
1218114,
1218115,
1218163,
1218553,
1218601,
1219012,
1226058,
},
["Verfluchter Pfeil"] = {
72222,
},
["Magenexplosion"] = {
72227,
},
["Summon General Warhowl"] = {
72236,
},
["Ever Watching From Above - Bloodpetal Objective Complete Effect"] = {
72237,
},
["Summon Sylvanas"] = {
72238,
85150,
},
["Meister beschwören"] = {
72239,
167419,
},
["B.C. Eliminator"] = {
72240,
},
["Ever Watching From Above - Bloodpetal Teleport Effect"] = {
72241,
},
["Zero Energy + Zero Regen"] = {
72242,
},
["Free The Captives: Summon Oomlot Shaman"] = {
72243,
},
["Ithis' Wirbelsturm"] = {
72244,
},
["Summon Crenshaw"] = {
72245,
},
["Eisenbombe"] = {
72246,
72247,
159386,
168404,
168406,
},
["Discarded Supplies Call For Help Forcecast"] = {
72248,
},
["Feuer der Meere"] = {
72250,
},
["Mal des gefallenen Champions"] = {
72254,
72255,
72256,
72260,
72293,
},
["Male des gefallenen Champions entfernen"] = {
72257,
},
["Eisschuss"] = {
72268,
},
["Vile Gas Trigger"] = {
72285,
},
["Unbesiegbar"] = {
72286,
1229455,
},
["Vile Gas Trigger Summon"] = {
72287,
},
["Frost Infusion Quest Credit"] = {
72289,
},
["Frosterfüllte Klinge"] = {
72290,
},
["Frostinfusion"] = {
72292,
371887,
372496,
372565,
372568,
373727,
386046,
1308625,
},
["Flüchtlinge fressen"] = {
72294,
},
["Malleable Goo Summon"] = {
72298,
},
["Malleable Goo Summon Trigger"] = {
72299,
},
["Blood Beam Visual RLeg"] = {
72301,
},
["Blood Beam Visual LLeg"] = {
72302,
},
["Blood Beam Visual LHand"] = {
72303,
},
["Blood Beam Visual RHand"] = {
72304,
},
["Seelenbeschuss"] = {
72305,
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
["Twilight Bloodbolt Visual"] = {
72313,
},
["Kreis der Zerstörung"] = {
72320,
},
["BFGC - Attempt to Start"] = {
72328,
},
["Giftbenutzten Dolch werfen"] = {
72333,
},
["Rocket Delivery Impact"] = {
72337,
},
["Lebensrakete abfeuern"] = {
72339,
},
["Teleport Players on Victory"] = {
72340,
},
["Halluzinatorische Kreatur"] = {
72341,
},
["Halluzination"] = {
72342,
72343,
72344,
150693,
150694,
150695,
150696,
154137,
154219,
154260,
154280,
188821,
188828,
188879,
188880,
188882,
201765,
203140,
220140,
400160,
},
["Lock Players and Tap Chest"] = {
72346,
72347,
},
["Summon Rocket Rescue Boat"] = {
72348,
},
["BFGC Complete"] = {
72349,
},
["Liam Slain Dummy"] = {
72361,
},
["Brunnen der Verderbnis"] = {
72362,
},
["Verderbtes Fleisch"] = {
72363,
},
["Rocket Rescue Pack Blastoff"] = {
72364,
75710,
},
["Blutmacht"] = {
72370,
72371,
263284,
},
["Terenas Menethil"] = {
72372,
},
["Raketenpack gezündet"] = {
72374,
},
["Call Out Target"] = {
72375,
},
["Blutnova"] = {
72378,
72379,
72380,
257252,
323544,
332335,
454008,
1277694,
},
["Kowabunga"] = {
72381,
125343,
125349,
},
["Turtle Power Channel"] = {
72382,
},
["Verderbte Berührung"] = {
72383,
149207,
149209,
185494,
206019,
206020,
318785,
318788,
318875,
318880,
},
["Despawn Forsaken"] = {
72384,
},
["Banshee Threat"] = {
72386,
},
["Banshee Periodic"] = {
72387,
},
["On Viewing Platform"] = {
72388,
},
["Hoffnungslosigkeit"] = {
72390,
72391,
72393,
72395,
72396,
72397,
237725,
237728,
297574,
297582,
297593,
297598,
361993,
365958,
365962,
365966,
365971,
368660,
},
["Reverse Cast Turtle Ride"] = {
72394,
},
["Zerbrochenes Frostgram"] = {
72398,
72399,
72405,
},
["Mutated Transformation Mirror Name"] = {
72401,
72402,
},
["Zerbrochenes Frostgram beschwören"] = {
72406,
72407,
73017,
73021,
74081,
},
["Rune des Blutes"] = {
72408,
72409,
72410,
},
["Shadowmourne Quest Accept"] = {
72411,
},
["Frostgeschmiedeter Champion"] = {
72412,
},
["Item - Icecrown Reputation Ring Melee"] = {
72413,
},
["Frostgeschmiedeter Verteidiger"] = {
72414,
},
["Item - Icecrown Reputation Ring Tank Trigger"] = {
72415,
},
["Frostgeschmiedeter Weiser"] = {
72416,
},
["Item - Icecrown Reputation Ring Caster Trigger"] = {
72417,
},
["Kühlendes Wissen"] = {
72418,
},
["Item - Icecrown Reputation Ring Healer Trigger"] = {
72419,
},
["Terenas beschwören"] = {
72420,
},
["Zuckender Stoß"] = {
72422,
},
["Massenwiederbelebung"] = {
72423,
72429,
113134,
151170,
212036,
360447,
398418,
398427,
461532,
1215250,
},
["Leben einflößen"] = {
72424,
72465,
315687,
},
["Drohende Verzweiflung"] = {
72426,
119583,
},
["Von Verzweiflung übermannt"] = {
72428,
119584,
},
["Entweihender Schrecken"] = {
72435,
341945,
},
["Gaseous Bloat Dummy Targeted"] = {
72437,
},
["Mutierte Seuche"] = {
72451,
72454,
72745,
},
["Seelenbewahrung"] = {
72466,
},
["Alexandros beschwören"] = {
72468,
},
["Alexandros Spawn"] = {
72469,
},
["Gefangene Reitfledermaus"] = {
72472,
},
["Zurückfliegen"] = {
72473,
72849,
},
["HFS General Dummy"] = {
72474,
},
["HFS General Dummy Forcecast"] = {
72475,
},
["AI Cast HFS Master"] = {
72476,
},
["Geister beschwören"] = {
72478,
115148,
311511,
311515,
},
["Summon A-Me 01 Slow"] = {
72514,
},
["A-Me 01 Escort Quest Credit"] = {
72515,
},
["Summon A-Me 01 Med"] = {
72516,
},
["Summon A-Me 01 Fast"] = {
72517,
},
["Weggeworfene Vorräte Hilferuf"] = {
72519,
},
["Brennenden Rum werfen"] = {
72520,
},
["Shadowmourne Visual Low"] = {
72521,
},
["Shadowmourne Visual High"] = {
72523,
},
["Summon Pimento Vehicle"] = {
72524,
},
["Tödliches Eis"] = {
72531,
},
["Flaggen des Signalmastoffiziers"] = {
72534,
},
["Megs rufen"] = {
72547,
},
["Terenas Loses Inside"] = {
72572,
},
["Free The Captives: Dummy to Goblin On Death"] = {
72580,
},
["Body And Soul: Summon Yngwie's Corpse"] = {
72592,
},
["Seele wiederherstellen"] = {
72595,
73650,
256949,
256950,
257246,
},
["Summon Northwatch Gryphon"] = {
72596,
72609,
},
["Yngwies Körper zerren"] = {
72599,
},
["Force Cast Summon Gryphon"] = {
72600,
72610,
},
["Summon Devilsaur Queen"] = {
72601,
},
["Rocket Barrage Periodic Trigger"] = {
72602,
},
["Body And Soul: Send Spawn Event"] = {
72604,
},
["Body And Soul: AICast Throw Yngwie's Body"] = {
72605,
},
["Rüstung geben"] = {
72612,
},
["Naxxramas Teleport - Sapphiron Exit"] = {
72613,
},
["Body And Soul: Blue Flame"] = {
72614,
},
["Maximillians Rüstung werfen"] = {
72616,
},
["Naxxramas Teleport - Sapphiron Entry"] = {
72617,
},
["Mutated Plague Clear"] = {
72618,
},
["Update Pimento's Spells"] = {
72626,
},
["Anti-Magic Zone (Small)"] = {
72628,
},
["Well of Souls (Small)"] = {
72630,
},
["Body And Soul: Yngwie's Body Dragging Aura"] = {
72631,
},
["Body And Soul: Yngwie's Body Dragging Trigger"] = {
72632,
},
["Body And Soul: Yngwie's Body Dragging Aura Offtime"] = {
72634,
},
["Body And Soul: Throw Yngwie's Body"] = {
72642,
},
["Body And Soul: AICast Send Spawn Event"] = {
72643,
},
["Body And Soul: Yngwie's Body Transform"] = {
72646,
},
["Body And Soul: Yngwie's Body - Master"] = {
72652,
},
["Saw Barrage Periodic Trigger"] = {
72653,
},
["Sägensperrfeuer"] = {
72654,
},
["Body And Soul: Despawn Summons"] = {
72655,
},
["Body And Soul: Character Force Cast From Gossip"] = {
72656,
},
["Body And Soul: Create Yngwie's Body"] = {
72658,
},
["Hyänenbrocken werfen"] = {
72659,
},
["Brennende Piraten"] = {
72660,
},
["Silithid Bait Spawns"] = {
72661,
},
["Quest Phase 07"] = {
72676,
},
["Überwältigten Silithiden beschwören"] = {
72677,
},
["Force Player to Summon Captured Silithid"] = {
72678,
},
["Geerntete Seele"] = {
72679,
73028,
209087,
},
["Silithidenbändigung"] = {
72681,
75595,
},
["Update Cathedral Auras"] = {
72683,
},
["Cannon Fodder Kill"] = {
72685,
},
["Rope Ladder - Port Side - Forcecast"] = {
72686,
80692,
},
["Rope Ladder - Port Side"] = {
72689,
80693,
},
["Rope Ladder - Starboard Side - Forcecast"] = {
72690,
},
["Rope Ladder - Starboard Side"] = {
72691,
},
["I Am a Rowboat (Breath)"] = {
72692,
},
["Town-In-A-Box: Under Attack: Fire Cannon - NPC"] = {
72695,
},
["I Am a Rowboat (Head)"] = {
72697,
},
["Charge Target Dest (No Log)"] = {
72700,
107981,
183537,
},
["Summon Tidecrusher"] = {
72707,
},
["Strömungsbrecher Anstürmsprung"] = {
72709,
},
["Ruderboot sinkt"] = {
72710,
},
["Seelen beschwören"] = {
72711,
273081,
273082,
273083,
273084,
273085,
1289040,
},
["Falric/Marwyn Spawn Aura"] = {
72712,
},
["Widerstandsfähige Haut"] = {
72723,
},
["Valithria Immunities"] = {
72724,
},
["Frostmourne Despawn"] = {
72726,
},
["Cosmetic - Plague Strike State - Green"] = {
72727,
},
["Frostmourne ausrüsten"] = {
72729,
},
["Schwärmer kontrollieren"] = {
72736,
},
["Batterie abfeuern"] = {
72741,
},
["Will of the Forsaken Cooldown Trigger"] = {
72752,
},
["Northwatch Battery Impact"] = {
72755,
},
["PvP - Racial + PvP Trinket Shared Trigger (DPS + Tanks)"] = {
72757,
},
["Force Player to Ride Rocket Rescue Vehicle"] = {
72759,
},
["General Trigger 1 (Target Summoner)"] = {
72760,
},
["Gilneas - Carriage Ride"] = {
72761,
},
["Rocket Rescue Boat Entry Trigger"] = {
72765,
},
["Pheromonspur"] = {
72766,
123106,
123120,
},
["Summon Carriage"] = {
72767,
},
["Blutgeruch"] = {
72769,
72771,
81690,
123857,
124389,
124390,
124434,
125478,
126063,
158712,
158713,
169752,
188504,
193532,
196801,
196828,
196838,
198800,
210663,
210664,
213887,
213888,
270588,
277679,
277731,
285564,
285646,
322871,
342794,
374030,
381799,
394080,
1265355,
1265399,
1310378,
1310428,
1310433,
1310434,
},
["Abrakadaver!"] = {
72770,
},
["Summon Stout Mountain Horse"] = {
72772,
},
["Forcecast Summon Stout Mountain Horse"] = {
72773,
},
["Gilneas - Tal'doren - Summon Lorna"] = {
72774,
},
["Gilneas - Tal'doren - Summon Godfrey"] = {
72775,
},
["Gilneas - Tal'doren - Summon Greymane"] = {
72776,
},
["Tal'doren Master"] = {
72777,
},
["Cosmetic - Plague Strike State - Red"] = {
72778,
},
["Last Stand Complete"] = {
72788,
72799,
},
["Learn Worgen Racials 1"] = {
72792,
},
["Transformieren"] = {
72794,
418584,
},
["Eisbeschlagener Frostbrutbezwinger"] = {
72807,
},
["Blutgebadeter Frostbrutbezwinger"] = {
72808,
},
["Tal'doren Event Cleanup"] = {
72818,
},
["Lorna Pings Crowley"] = {
72819,
},
["Forcecast Lorna Pings Crowley"] = {
72820,
},
["Godfrey Pings Crowley"] = {
72821,
},
["Forcecast Godfrey Pings Crowley"] = {
72822,
},
["Greymane Pings Crowley"] = {
72823,
},
["Forcecast Greymane Pings Crowley"] = {
72824,
},
["Forcecast Tal'doren Cleanup"] = {
72825,
},
["Forcecast Tal'doren Master"] = {
72829,
},
["Unbeständiges Experiment"] = {
72840,
},
["B.C. Eliminator: Fire Cannon - Cover"] = {
72844,
},
["Seuchenvermeidung"] = {
72846,
},
["Gesegnete Opfergaben platzieren"] = {
72853,
},
["Learn Two Forms"] = {
72857,
},
["Cosmetic - Stun (no Head Swirl)"] = {
72866,
388097,
},
["Worgenbiss"] = {
72870,
},
["Flaggen"] = {
72880,
},
["Vor Kurzem infiziert"] = {
72884,
},
["Zombies vs. Super Booster Rocket Boots: Damage - Trigger"] = {
72885,
},
["Zombies vs. Super Booster Rocket Boots: Damage - Effect"] = {
72886,
},
["Superträgerraketenstiefel"] = {
72887,
72891,
},
["Zombies vs. Super Booster Rocket Boots: Summon Spell"] = {
72889,
},
["Paxtons Feldkanone"] = {
72894,
},
["Feldkanone abfeuern"] = {
72896,
},
["Zombies vs. Super Booster Rocket Boots: AICast on Enter Seat"] = {
72897,
},
["Start Halls of Reflection Quest AE"] = {
72900,
},
["Forcecast Fire Cannon"] = {
72909,
},
["Arthas Teleporter Zeremonie"] = {
72915,
},
["Maximillian Shield Toss"] = {
72916,
},
["Maximillian's Healing Aura"] = {
72917,
},
["Erfolg"] = {
72928,
72959,
186489,
186493,
216968,
229676,
253750,
254759,
261290,
265181,
265182,
271696,
298316,
328808,
383655,
392838,
440730,
},
["Zombieverwandlung"] = {
72935,
},
["Three Little Pygmies: Summon Goblin Zombie - Oystein Nord"] = {
72936,
},
["Three Little Pygmies: Summon Goblin Zombie - Oystein Sor"] = {
72937,
},
["Three Little Pygmies: Summon Goblin Zombie - Oystein Ost"] = {
72938,
},
["Three Little Pygmies: Turtle Power"] = {
72939,
},
["Three Little Pygmies: Soul Missile"] = {
72941,
},
["Cosmetic - Explode, then Burn"] = {
72942,
317961,
},
["Zombies vs. Super Booster Rocket Boots: New Boots from Gossip"] = {
72948,
},
["Summon Burning Orc"] = {
72950,
},
["Force Player to Summon Rocket Rescue Boat"] = {
72956,
},
["Ruf des Schaufelhauers"] = {
72957,
},
["Faulwurm"] = {
72962,
},
["Fleischfressender Biss"] = {
72967,
},
["Rocket Boot Boost: Destroy Quest Accept"] = {
72970,
},
["Abrockpulververstärkte Raketenstiefel"] = {
72971,
74028,
},
["Gedankenkontrollierter Schwärmer"] = {
72976,
},
["Force Player to Summon Mind-Controlled Swarmer"] = {
72977,
},
["Unleash Rageroar"] = {
72978,
},
["Force Player to Cast Event"] = {
72979,
},
["Überarbeitetes Ogerkostüm"] = {
72984,
},
["Generic Gossip Trigger"] = {
72990,
},
["Volcanoth!: Earthquake"] = {
72993,
},
["Schattenschneide"] = {
72995,
},
["Force Player to cast Generic Gossip Trigger"] = {
72997,
},
["Volcanoth!: Bootzooka - Extra FX"] = {
73000,
},
["BFGC - Teleport Location 1"] = {
73002,
},
["BFGC - Teleport Location 2"] = {
73006,
},
["BFGC - Teleport Location 3"] = {
73007,
},
["BFGC - Teleport Location 4"] = {
73008,
},
["BFGC - Teleport Location 5"] = {
73009,
},
["BFGC - Teleport Location 6"] = {
73010,
},
["BFGC - Teleport Location 7"] = {
73011,
},
["Teleport to Action"] = {
73012,
},
["Frostwoge"] = {
73014,
},
["Volcanoth!: Cosmetic Flame Breath"] = {
73016,
},
["Rogue Class Crit/Dodge Debuff"] = {
73059,
},
["Volcanoth!: Kill Credit"] = {
73060,
},
["Quest Phase 08"] = {
73065,
},
["Schuhzooka"] = {
73066,
},
["Häppchen werfen"] = {
73068,
},
["Schrecken entfachen"] = {
73070,
434151,
458478,
},
["Morbidus verspotten"] = {
73075,
},
["Frostmourne Room Teleport Visual"] = {
73078,
},
["Volcanoth!: Fire Jet"] = {
73080,
},
["Radiageigatron abstellen"] = {
73082,
},
["Lilian Voss beschwören"] = {
73084,
91874,
202758,
202837,
},
["Summon Deathknell Scourge"] = {
73085,
},
["Summon Random Undead"] = {
73086,
},
["Bevorstehender Tod!"] = {
73090,
},
["Vulkanischer Atem"] = {
73097,
},
["Scarlet Cannibalize Tracking Aura"] = {
73099,
},
["Scarlet Cannibalize Spacer Aura"] = {
73101,
},
["Old Friends: Summon Flying Bomber"] = {
73105,
},
["Deathknell - Class Credit Periodic"] = {
73106,
},
["Deathknell - Class Credit Forcecast"] = {
73107,
},
["Murlocleine"] = {
73108,
95847,
},
["Summon Captured Vile Fin Puddlejumper"] = {
73109,
},
["Summon Puddlejumper: Force Cast"] = {
73110,
},
["Old Friends: Giant Fireball Bunny State - Trigger"] = {
73111,
},
["Old Friends: Sassy Yell 02"] = {
73112,
},
["Volcanoth!: Flying Bomber's Rope Ladder"] = {
73116,
},
["Seegurkensammeln"] = {
73123,
},
["Volcanoth!: Imminent Death Area Controller"] = {
73125,
},
["Old Friends: Summon Giant Fireball Bunny"] = {
73127,
},
["Summon Zuni (Lvl 4) Aura"] = {
73130,
},
["Summon Zuni (Lvl 4)"] = {
73131,
},
["Zuni Guardian Aura"] = {
73132,
},
["Verschreckte Kaulquappe"] = {
73133,
},
["Tadpole Frightening Aura"] = {
73134,
},
["Old Friends: Quest Accept & Bind"] = {
73135,
},
["Summon Vine with Ground Burst"] = {
73136,
},
["Sassys Flugmaschine"] = {
73137,
},
["Dornstab"] = {
73141,
},
["Old Friends: Flying Bomber's Rope Ladder"] = {
73149,
},
["Summon Worgen Infiltrator"] = {
73150,
},
["Grüne Runen"] = {
73151,
},
["Old Friends: Despawn Summons"] = {
73153,
},
["Volcanoth!: Dummy to Sassy Hardwrench"] = {
73156,
},
["Vol'jin's Vision Smoke"] = {
73158,
},
["Play Movie"] = {
73159,
93477,
107000,
110112,
226860,
226866,
226867,
228642,
228643,
228644,
231376,
231377,
231378,
231379,
231380,
278255,
279138,
279140,
280063,
285576,
285578,
292716,
293695,
298912,
298913,
298914,
298917,
298918,
298919,
298920,
298924,
325721,
328580,
340763,
342162,
350393,
359204,
382634,
382711,
382714,
382715,
},
["Wachsamkeit"] = {
73162,
114030,
122710,
454679,
454680,
},
["Cosmetic - Corpse Explosion"] = {
73163,
251295,
},
["Valanar tappen"] = {
73164,
73165,
},
["Worgen Infiltrator - Summon Stealth Trail"] = {
73167,
},
["Riten der Vision"] = {
73169,
},
["Tear Gas Periodic Trigger"] = {
73170,
},
["Old Friends: Area Trigger 1 Bunny to Character"] = {
73171,
},
["Old Friends: Giant Fireball Bunny Fiery End"] = {
73172,
},
["Call of the Shoveltusk <DND>"] = {
73175,
73176,
},
["Summon Worgen Dust Bunny"] = {
73179,
},
["Summon Shadow of Agamand"] = {
73180,
},
["Old Friends: Giant Fireball Bunny State - Visual 01"] = {
73181,
},
["Old Friends: Giant Fireball Bunny State - Visual 02"] = {
73182,
},
["Summon Shadow of Agamand - Force Cast"] = {
73183,
},
["Summon Shadow of Agamand (NPC Version)"] = {
73184,
},
["Old Friends: Sassy Yell 03"] = {
73185,
},
["Old Friends: Area Trigger 2 Bunny to Character"] = {
73186,
},
["Old Friends: Area Trigger 3 Bunny to Character"] = {
73187,
},
["Old Friends: Sassy Yell 04"] = {
73188,
},
["Old Friends: Flying Bomber's On Fire"] = {
73191,
},
["Old Friends: Flying Bomber's Smoking"] = {
73192,
},
["Volcanoth!: Volcanoth Dead Explosion"] = {
73193,
},
["Volcanoth!: Summon Volcanoth Dead Explosion Bunny"] = {
73194,
},
["Old Friends: Area Trigger 4 Bunny to Character"] = {
73195,
},
["Old Friends: Sassy Yell 05"] = {
73196,
},
["Old Friends: Area Trigger 5 Bunny to Character"] = {
73197,
},
["Old Friends: Sassy Yell 06"] = {
73198,
},
["Toys - Silithid Explosives"] = {
73199,
},
["Old Friends: Sassy Yell 07"] = {
73200,
},
["Old Friends: Area Trigger 6 Bunny to Character"] = {
73201,
},
["Old Friends: Bomber Speed Up"] = {
73203,
},
["Force Reaction Silithid"] = {
73204,
},
["See Quest Invis 4"] = {
73206,
82336,
84190,
85311,
88516,
88654,
92549,
97744,
102194,
102872,
104566,
104618,
105096,
105397,
106111,
108835,
110053,
113702,
127456,
},
["Pheromone wahrnehmen"] = {
73207,
},
["Summon Possessed Bloodtalon Thrasher"] = {
73208,
},
["Forcecast Summon Bloodtalon Thrasher"] = {
73209,
},
["Spiegel anzeigen"] = {
73210,
},
["Silithiden detonieren"] = {
73211,
},
["Emote - Shout (No Sheath)"] = {
73213,
},
["Teleport to Narain Soothfancy"] = {
73214,
},
["Hazzali Hive Credit Spell"] = {
73215,
},
["Old Friends: Area Trigger 7 Bunny to Character"] = {
73216,
},
["Old Friends: Sassy Yell 08"] = {
73217,
},
["Emote - Sit (No Sheath)"] = {
73220,
},
["Klobiger Karneol"] = {
73222,
},
["Feingeschliffener Karneol"] = {
73223,
},
["Scheinender Karneol"] = {
73224,
},
["Glänzender Karneol"] = {
73225,
},
["Präziser Karneol"] = {
73226,
},
["Gediegener Zephyrit"] = {
73227,
},
["Funkelnder Zephyrit"] = {
73228,
},
["Stürmischer Zephyrit"] = {
73229,
},
["Massiver Zephyrit"] = {
73230,
},
["Fragiler Alazit"] = {
73231,
},
["Glatter Alazit"] = {
73232,
},
["Mystischer Alazit"] = {
73233,
},
["Spiegelnder Alazit"] = {
73234,
},
["Earthquake Trigger"] = {
73235,
},
["Frakturierter Alazit"] = {
73239,
},
["Stattlicher Nachtstein"] = {
73240,
},
["Veränderlicher Nachtstein"] = {
73241,
},
["Nachtstein des Verteidigers"] = {
73242,
},
["Zeitloser Nachtstein"] = {
73243,
},
["Nachtstein des Wächters"] = {
73244,
},
["Geläuterter Nachtstein"] = {
73245,
},
["Geätzter Nachtstein"] = {
73246,
},
["Glitzernder Nachtstein"] = {
73247,
},
["Fixierender Nachtstein"] = {
73248,
},
["Verschleierter Nachtstein"] = {
73249,
},
["Akkurater Nachtstein"] = {
73250,
},
["Pirate-Destroying Bomb Impact"] = {
73256,
},
["Piratenzerstörende Bombe"] = {
73257,
},
["Polierter Hessonit"] = {
73258,
},
["Resoluter Hessonit"] = {
73259,
},
["Gravierter Hessonit"] = {
73260,
},
["Tödlicher Hessonit"] = {
73262,
},
["Machtvoller Hessonit"] = {
73263,
},
["Wilder Hessonit"] = {
73264,
},
["Gewandter Hessonit"] = {
73265,
},
["Tollkühner Hessonit"] = {
73266,
},
["Fachkundiger Hessonit"] = {
73267,
},
["Versierter Hessonit"] = {
73268,
},
["Ausgezeichneter Hessonit"] = {
73269,
},
["Kunstvoller Hessonit"] = {
73270,
},
["Schneidender Hessonit"] = {
73271,
},
["Majestätischer Jaspis"] = {
73272,
},
["Geschickter Jaspis"] = {
73273,
},
["Gezackter Jaspis"] = {
73274,
},
["Stechender Jaspis"] = {
73275,
},
["Beständiger Jaspis"] = {
73276,
},
["Kraftvoller Jaspis"] = {
73277,
},
["Blitzender Jaspis"] = {
73278,
},
["Imposanter Jaspis"] = {
73279,
},
["Meditativer Jaspis"] = {
73280,
},
["Jaspis des Mentors"] = {
73281,
},
["Rifle Stand"] = {
73282,
},
["Creature Sparkle Vision Aura"] = {
73283,
},
["Creature Sparkles"] = {
73284,
},
["Rifle Shouldered"] = {
73285,
},
["Rifle Ready"] = {
73286,
73911,
},
["Kerze des Heranlockens platzieren"] = {
73287,
},
["Idle .1 sec"] = {
73289,
},
["Figur reparieren - Dämonenpanther"] = {
73290,
},
["Stormsnout Burger Blast"] = {
73293,
},
["Fire of the Seas Energy Beam"] = {
73294,
},
["Summon Manifestation Aura"] = {
73295,
},
["Stamp Out Fire of the Seas"] = {
73296,
},
["Eisige Explosion"] = {
73297,
145264,
160085,
160089,
160090,
297208,
321893,
329158,
453432,
1271074,
},
["Wahnsinnige Manaregeneration"] = {
73299,
},
["Summon Zuni (Lvl 2)"] = {
73302,
},
["Summon Zuni (Lvl 2) Forcecast"] = {
73303,
},
["Schattenhafte Aura"] = {
73304,
247836,
},
["Shadowy Aura - Uber"] = {
73305,
},
["Summon Lilian Voss (Guardian)"] = {
73306,
},
["Lilian's Brain Burst"] = {
73307,
},
["Lilian's Shadow Hop"] = {
73308,
},
["Lilian's Death Grip"] = {
73309,
},
["Alliance Defense Credit"] = {
73310,
},
["Summon Horde"] = {
73311,
},
["Summon 4 Horde"] = {
73312,
},
["Scharlachrotes Todesstreitross"] = {
73313,
},
["Summon Rocket Rescue Boat Alliance"] = {
73314,
},
["Force Player to Summon Rocket Rescue Boat A"] = {
73315,
},
["Erhabener Juwelierskunstgroßmeister"] = {
73319,
},
["Illusion der Frosterben"] = {
73320,
},
["Level Up Effect - Blue"] = {
73322,
},
["Portal: Dalaran"] = {
73324,
135253,
},
["Glaubenssprung"] = {
73325,
92832,
92833,
95751,
97640,
97817,
173133,
335355,
335373,
335389,
336471,
346428,
346429,
384975,
440206,
441464,
441467,
441471,
441472,
449003,
},
["Wappenrock des Lichtbringers"] = {
73326,
},
["Repel The Paratroopers: Summon Alliance Paratrooper"] = {
73327,
},
["Emote - Question (No Sheath)"] = {
73330,
},
["Wehklagen der Hochgeborenen"] = {
73331,
73332,
73333,
304933,
},
["Vaniras Rückruf"] = {
73334,
},
["Klobiger Infernorubin"] = {
73335,
},
["Feingeschliffener Infernorubin"] = {
73336,
},
["Scheinender Infernorubin"] = {
73337,
},
["Glänzender Infernorubin"] = {
73338,
},
["Präziser Infernorubin"] = {
73339,
},
["Gediegener Ozeansaphir"] = {
73340,
},
["Funkelnder Ozeansaphir"] = {
73341,
},
["Stürmischer Ozeansaphir"] = {
73343,
},
["Massiver Ozeansaphir"] = {
73344,
},
["Fragiler Heliodor"] = {
73345,
},
["Glatter Heliodor"] = {
73346,
},
["Mystischer Heliodor"] = {
73347,
},
["Spiegelnder Heliodor"] = {
73348,
},
["Frakturierter Heliodor"] = {
73349,
},
["Stattliches Dämonenauge"] = {
73350,
},
["Veränderliches Dämonenauge"] = {
73351,
},
["Dämonenauge des Verteidigers"] = {
73352,
},
["Zeitloses Dämonenauge"] = {
73353,
},
["Dämonenauge des Wächters"] = {
73354,
},
["Geläutertes Dämonenauge"] = {
73355,
},
["Geätztes Dämonenauge"] = {
73356,
},
["Glitzerndes Dämonenauge"] = {
73357,
},
["Fixierendes Dämonenauge"] = {
73358,
},
["Verschleiertes Dämonenauge"] = {
73359,
},
["Akkurates Dämonenauge"] = {
73360,
},
["Polierter Gluttopas"] = {
73361,
},
["Resoluter Gluttopas"] = {
73362,
},
["Cosmetic - Parachute (Visual Only - Underwater Cancel)"] = {
73363,
},
["Gravierter Gluttopas"] = {
73364,
},
["Tödlicher Gluttopas"] = {
73365,
},
["Machtvoller Gluttopas"] = {
73366,
},
["Wilder Gluttopas"] = {
73367,
},
["Gewandter Gluttopas"] = {
73368,
},
["Tollkühner Gluttopas"] = {
73369,
},
["Fachkundiger Gluttopas"] = {
73370,
},
["Versierter Gluttopas"] = {
73371,
},
["Ausgezeichneter Gluttopas"] = {
73372,
},
["Kunstvoller Gluttopas"] = {
73373,
},
["Schneidender Gluttopas"] = {
73374,
},
["Majestätischer Traumsmaragd"] = {
73375,
},
["Geschickter Traumsmaragd"] = {
73376,
},
["Gezackter Traumsmaragd"] = {
73377,
},
["Stechender Traumsmaragd"] = {
73378,
},
["Beständiger Traumsmaragd"] = {
73379,
},
["Kraftvoller Traumsmaragd"] = {
73380,
},
["Blitzender Traumsmaragd"] = {
73381,
},
["Imposanter Traumsmaragd"] = {
73382,
},
["Meditativer Traumsmaragd"] = {
73383,
},
["Traumsmaragd des Mentors"] = {
73384,
},
["I Am the Law"] = {
73385,
},
["Freak Out"] = {
73386,
},
["Handschellen anlegen"] = {
73387,
258313,
},
["Repel The Paratroopers: Shoot - Cover"] = {
73388,
},
["Repel The Paratroopers: Counter"] = {
73390,
},
["Cosmetic - Alpha State 100%"] = {
73391,
},
["Totem des Manastroms"] = {
73393,
},
["Manastrom"] = {
73394,
},
["Klobiges Schimärenauge"] = {
73396,
},
["Feingeschliffenes Schimärenauge"] = {
73397,
},
["Scheinendes Schimärenauge"] = {
73398,
},
["Glänzendes Schimärenauge"] = {
73399,
},
["Präzises Schimärenauge"] = {
73400,
},
["Gediegenes Schimärenauge"] = {
73401,
},
["Funkelndes Schimärenauge"] = {
73402,
},
["Stürmisches Schimärenauge"] = {
73403,
},
["Massives Schimärenauge"] = {
73404,
},
["Fragiles Schimärenauge"] = {
73405,
},
["Glattes Schimärenauge"] = {
73406,
},
["Mystisches Schimärenauge"] = {
73407,
},
["Spiegelndes Schimärenauge"] = {
73408,
},
["Frakturiertes Schimärenauge"] = {
73409,
},
["Nicht verfehlen!"] = {
73411,
},
["Mine Disposal, The Goblin Way: See Invisibility 01"] = {
73415,
},
["Granatensäckchen"] = {
73417,
},
["Ambassador Gaines is Hostage"] = {
73418,
},
["Ambassador Gaines is Freed"] = {
73419,
},
["Mine Disposal, The Goblin Way: Satchel of Grenades - Effect"] = {
73425,
},
["See Invis 1"] = {
73426,
},
["Stolz von Kezan"] = {
73427,
},
["The Pride Of Kezan: Leaving Area Warning"] = {
73428,
},
["The Pride Of Kezan: Summon the Pride of Kezan"] = {
73430,
},
["The Pride Of Kezan: Force Cast Summon Bomber From Gossip"] = {
73431,
},
["Seelennarbe"] = {
73432,
388106,
390181,
},
["Summon Captured Vile Fin Minor Oracle"] = {
73433,
},
["Summon Minor Oracle: Force Cast"] = {
73434,
},
["See Quest Invis 01 (Speckle)"] = {
73437,
},
["See Quest Invis 02 (Sparky)"] = {
73438,
},
["Speckle Invisibility"] = {
73439,
},
["Sparky Invisibility"] = {
73440,
},
["Summon Captured Bughunter"] = {
73441,
},
["Bulwark to Brill"] = {
73442,
},
["Sanders Hanging"] = {
73443,
},
["Sanders Foot Noose"] = {
73444,
},
["The Pride Of Kezan: Flight Speed Aura"] = {
73446,
},
["Repose"] = {
73450,
},
["Lilian's Shadow Hop - Event"] = {
73453,
},
["The Pride Of Kezan: Parachute - Master"] = {
73455,
},
["Vampirnachtsauer zähmen"] = {
73458,
73461,
},
["Tame Plagued Bruin"] = {
73459,
73462,
},
["Heimtückischen Nachtweber zähmen"] = {
73460,
73463,
},
["Graziler Irrlichtdiamant"] = {
73464,
},
["Wechselhafter Irrlichtdiamant"] = {
73465,
},
["Stärkender Irrlichtdiamant"] = {
73466,
},
["Ewiger Irrlichtdiamant"] = {
73467,
},
["Strenger Irrlichtdiamant"] = {
73468,
},
["Glühender Irrlichtdiamant"] = {
73469,
},
["Glimmender Irrlichtdiamant"] = {
73470,
},
["Belebender Irrlichtdiamant"] = {
73471,
},
["Zerstörerischer Irrlichtdiamant"] = {
73472,
},
["Mächtiger Irrlichtdiamant"] = {
73473,
},
["Rätselhafter Irrlichtdiamant"] = {
73474,
},
["Apathischer Irrlichtdiamant"] = {
73475,
},
["Einsamer Irrlichtdiamant"] = {
73476,
},
["Wilde Wieselraketen"] = {
73477,
},
["Feuerprisma"] = {
73478,
},
["Lilians Würgegriff"] = {
73479,
},
["The Pride Of Kezan: Gnomeregan Stealth Fighter On Fire"] = {
73481,
},
["Fassverkleidung"] = {
73482,
},
["The Pride Of Kezan: Pride of Kezan - Smoking"] = {
73490,
},
["Flammenstrahl"] = {
73491,
74369,
87238,
159202,
159311,
175942,
175946,
261708,
283947,
285479,
291163,
291166,
295025,
299046,
299048,
325512,
325513,
325514,
327800,
328060,
328061,
328139,
328140,
328142,
328143,
328148,
328149,
328150,
328152,
328154,
328155,
328251,
328300,
328303,
328304,
328307,
396769,
396770,
396771,
414154,
450399,
473054,
1217030,
},
["The Pride Of Kezan: Pride of Kezan - On Fire"] = {
73493,
},
["Jaspisring"] = {
73494,
},
["Hessonitband"] = {
73495,
},
["Alazitanhänger"] = {
73496,
},
["Nachtsteinhalsreif"] = {
73497,
},
["Band der Klingen"] = {
73498,
},
["Abyssmuschel"] = {
73500,
},
["Val'kyrtransformation"] = {
73501,
},
["Ring der streitenden Elemente"] = {
73502,
},
["Elementiummöbiusband"] = {
73503,
},
["Gewundener Elementiumhalsreif"] = {
73504,
},
["Auge der vielen Tode"] = {
73505,
},
["Elementiumwächter"] = {
73506,
},
["Nachtsteinstrahl"] = {
73507,
},
["Schattenausbruch"] = {
73510,
1231479,
},
["Steam Exhaust"] = {
73511,
},
["Wolf Tank Skin"] = {
73512,
},
["Blitzschlagkegel"] = {
73515,
74088,
76518,
76521,
76635,
77614,
},
["Siege Tank Scraping Effect"] = {
73516,
},
["Zu Noggenfogger teleportieren"] = {
73517,
},
["Hyjal Intro Flight"] = {
73518,
},
["Hyjal Intro Port"] = {
73519,
},
["Ring des Elementiumzerstörers"] = {
73520,
},
["Mutiges Elementiummedaillon"] = {
73521,
},
["König der Eber"] = {
73522,
},
["Rigor Mortis"] = {
73523,
357165,
1258619,
1258638,
1258640,
1315562,
},
["Val'kyr Resurrection"] = {
73524,
},
["Schattenfalle"] = {
73525,
73529,
73530,
74282,
215724,
215727,
215732,
282584,
},
["Hawthorne Has Been Killed"] = {
73526,
},
["Schocknova"] = {
73527,
},
["Hawthorne is Alive"] = {
73528,
},
["Let's Ride: Quest Accept"] = {
73532,
},
["Sea Witch Kill Credit"] = {
73534,
},
["Schattenfalle beschwören"] = {
73539,
73540,
},
["Dämonenpanther"] = {
73549,
},
["Irdener Wächter"] = {
73550,
},
["Juwelenbesetzte Schlange"] = {
73551,
},
["Traumeule"] = {
73552,
},
["Lost Isles Mail Bird: Mail Bag - Throw"] = {
73554,
},
["Mailbox Bunny: Find Lost Isles Mail Bird"] = {
73557,
},
["Lost Isles Mail Bird: Mail Bag - Hold"] = {
73558,
},
["Lost Isles Mail Bird: Aura Timer"] = {
73561,
},
["Fluch des Fleisches"] = {
73562,
},
["Airplane Skin"] = {
73563,
},
["Cosmetic - Stun (Permanent - Head Swirl Only)"] = {
73566,
},
["Kaja'Cola Gives You IDEAS! (TM): See Quest Dungeon Set 2.0 Invisibility"] = {
73568,
},
["Gallywix Labor Mine: Earthquake Trigger"] = {
73569,
},
["Gallywix Labor Mine: Earthquake Camera Shake"] = {
73570,
},
["Summon Zuni (Lvl 4) Forcecast"] = {
73571,
},
["Geistbombe"] = {
73572,
134592,
134600,
134609,
134610,
1222459,
1222499,
1222507,
1242259,
},
["Ride Twinbraid's Flying Machine"] = {
73573,
},
["Force Player to Mount Flying Machine"] = {
73575,
},
["Doppelzopfs Flugmaschine beschwören"] = {
73577,
},
["Force Player to Summon Twinbraid's Flying Machine"] = {
73578,
},
["Geistbombe beschwören"] = {
73579,
73581,
74299,
74300,
74302,
},
["Anklammern!"] = {
73580,
},
["Trigger Vile Spirit (Inside, Heroic)"] = {
73582,
},
["Kaja'Cola minus eins"] = {
73583,
73599,
73605,
171388,
},
["Fjorn's Anvil - See Quest Invisibility 3 (On Summoner)"] = {
73586,
},
["Left Wing Explosion"] = {
73587,
},
["Right Wing Explosion"] = {
73588,
},
["Vol'jin Speak Credit"] = {
73589,
},
["Cancel Flight Aura"] = {
73590,
},
["Flying Mission Kill Credit"] = {
73591,
},
["Quest Phase - Bael'dun is Burning"] = {
73592,
},
["Free Their Minds: See Quest Invisibility 01 - Ace"] = {
73593,
},
["Free Their Minds: See Quest Invisibility 02 - Izzy"] = {
73595,
},
["Free Their Minds: See Quest Invisibility 03 - Gobber"] = {
73597,
},
["Flugmaschinenabsturzopfer"] = {
73600,
},
["Free Their Minds: Summon Ace"] = {
73601,
},
["Free Their Minds: Ace Freed"] = {
73602,
},
["Kaja'Cola Gives You IDEAS! (TM): Summon Assistant Greely"] = {
73603,
},
["Kaja'Cola Gives You IDEAS! (TM): Quest Complete"] = {
73604,
},
["Gallywix Labor Mine: See Invis & Summon Controller"] = {
73606,
},
["Kaja'Cola Gives You IDEAS! (TM): On First Summons Of Assistant Greely"] = {
73607,
},
["Free Their Minds: Resummon Ace"] = {
73608,
},
["Free Their Minds: Summon Izzy"] = {
73609,
},
["Free Their Minds: Resummon Izzy"] = {
73610,
},
["Free Their Minds: Summon Gobber"] = {
73611,
},
["Free Their Minds: Resummon Gobber"] = {
73612,
},
["Free Their Minds: Izzy Freed"] = {
73613,
},
["Free Their Minds: Gobber Freed"] = {
73614,
},
["Kaja'Cola Gives You IDEAS! (TM): Despawn Assistant Greely"] = {
73615,
},
["Kaja'Cola Gives You IDEAS! (TM): Summon Assistant Greely Controller"] = {
73616,
},
["Eingeschüchtert"] = {
73617,
164504,
262341,
328434,
},
["Sternenstaub"] = {
73619,
73622,
102173,
145236,
229110,
},
["Karneolspitzen"] = {
73620,
},
["Der Perforator"] = {
73621,
},
["Strassbesetzte Sonnenbrille"] = {
73623,
},
["Saphirmonokel des Juweliers"] = {
73624,
73626,
},
["Rubinmonokel des Juweliers"] = {
73625,
},
["Bernsteinmonokel des Juweliers"] = {
73627,
},
["Cosmetic - Billowing Smoke Cloud (Large)"] = {
73628,
},
["Elekk des Exarchen beschwören"] = {
73629,
120123,
},
["Großen Elekk des Exarchen beschwören"] = {
73630,
250373,
},
["Kaja'Cola Gives You IDEAS! (TM): Dummy To Assistant Greely"] = {
73631,
},
["Gallywix Labor Mine: Despawn Summoned Friends"] = {
73632,
},
["Free Their Minds: Summon Ace Controller"] = {
73633,
},
["Free Their Minds: Despawn Ace"] = {
73634,
},
["Free Their Minds: Summon Izzy Controller"] = {
73635,
},
["Free Their Minds: Despawn Izzy"] = {
73636,
},
["Free Their Minds: Summon Gobber Controller"] = {
73637,
},
["Free Their Minds: Despawn Gobber"] = {
73638,
},
["Figur - König der Eber"] = {
73639,
},
["Figur - Dämonenpanther"] = {
73640,
},
["Figur - Irdener Wächter"] = {
73641,
},
["Figur - Juwelenbesetzte Schlange"] = {
73642,
},
["Figur - Traumeule"] = {
73643,
},
["Kaja'Cola Gives You IDEAS! (TM): Resummon Assistant Greely"] = {
73648,
},
["Seelen ernten"] = {
73654,
73823,
216698,
388317,
1262563,
1262567,
},
["Sonnenkugel"] = {
73658,
168324,
},
["Valley of Trials - Class Credit Periodic"] = {
73661,
},
["Valley of Trials - Class Credit Forcecast"] = {
73662,
},
["Emergency Fire Cue"] = {
73664,
},
["Sternenstaub No. 2"] = {
73667,
},
["Feuerzauberschutz für den Notfall"] = {
73668,
},
["Cosmetic - Eat Meat (no sparkles)"] = {
73669,
},
["Bael'dun Inferno"] = {
73670,
},
["Totem der Giftextraktion"] = {
73673,
73674,
},
["Burning Debris Aura"] = {
73677,
},
["Summon Durotar Riding Wolf"] = {
73678,
},
["Durch den Schutt graben"] = {
73679,
},
["Leben entfesseln"] = {
73685,
},
["From Passenger - Eject All Passengers"] = {
73690,
},
["Summon Northwatch Caravan A"] = {
73691,
},
["Geschmolzene Fäuste"] = {
73692,
101865,
101866,
101867,
126908,
126909,
126910,
224521,
224522,
407508,
407509,
},
["Rune der Heilung"] = {
73695,
89548,
198934,
198936,
372591,
},
["Leerenriss"] = {
73698,
73699,
151004,
151005,
151013,
185043,
241675,
241677,
242833,
242960,
243062,
244621,
244667,
245086,
245592,
251478,
253035,
254620,
305142,
305244,
305339,
310832,
317588,
427315,
430696,
430828,
450594,
451407,
472696,
472726,
472759,
472852,
472856,
472859,
472861,
472863,
472866,
1244621,
1245638,
1245646,
1248133,
1248171,
1248424,
1248430,
1265823,
1270906,
1296966,
1296967,
},
["Leereninfusion"] = {
73700,
77461,
77470,
161578,
207048,
207058,
242848,
243416,
244300,
244303,
251623,
251692,
254580,
288525,
307334,
307377,
417327,
448157,
450088,
450089,
450090,
450093,
450612,
472531,
472533,
1214612,
1223874,
1232782,
1245960,
1248229,
1252641,
1252642,
1262508,
1264223,
1264229,
1266838,
1271081,
1287333,
1287336,
1287358,
},
["Seetauglich"] = {
73701,
74516,
75966,
76377,
86672,
99828,
194615,
432519,
},
["Knallschattens Seelenstein"] = {
73702,
},
["Throw It On The Ground!: Summon Blastshadow's Soulstone Chest"] = {
73703,
},
["Cosmetic - Soulstone Resurrection"] = {
73704,
},
["Injured Razor Hill Grunt - Cancel Feign Death"] = {
73705,
},
["Throw It On The Ground!: Dummy To Assistant Greely"] = {
73711,
},
["Arthas Court of Bones Exit Dummy"] = {
73712,
},
["Refresh Zone Auras Court of Bones"] = {
73714,
},
["Leave Submerge Bunny"] = {
73716,
},
["Leitfähigkeit"] = {
73718,
139508,
},
["See Frazzlecraz Cave-In"] = {
73720,
},
["Aufziehende Stürme"] = {
73721,
73722,
77518,
77544,
77545,
77557,
198299,
218552,
218553,
218557,
218563,
},
["Throw It On The Ground!: Blastshadow On Death"] = {
73723,
},
["[DND] Test Cheer"] = {
73725,
},
["Teleport Alliance Player"] = {
73727,
},
["Teleport Horde Player"] = {
73728,
},
["Drowned Screen Effect"] = {
73734,
78846,
79042,
},
["Strip Intro Invis"] = {
73735,
},
["Summon Northwatch Caravan B"] = {
73736,
},
["Summon Northwatch Caravan C"] = {
73737,
},
["Ping Questgiver"] = {
73738,
272675,
},
["Force Player Into Phase"] = {
73739,
},
["Summon Telescope 01 (Raggaran)"] = {
73741,
},
["Summon Survey Craft"] = {
73742,
},
["Wild Mine Cart Ride: Get Into The Mine Cart Trigger"] = {
73744,
},
["Wild Mine Cart Ride: Get Into The Mine Cart Effect"] = {
73745,
},
["Wild Mine Cart Ride: Summon Mine Cart"] = {
73746,
},
["Minenwagen fahren"] = {
73747,
},
["Force Cast Summon Survey Craft"] = {
73748,
},
["Send Naga Spawn Event"] = {
73749,
},
["Wild Mine Cart Ride: Exit - Master"] = {
73755,
},
["Quest Phase 09"] = {
73756,
},
["Water Walk Splash Visual"] = {
73758,
},
["Wild Mine Cart Ride: Quest Accept"] = {
73759,
},
["Nagaschlag"] = {
73760,
},
["Icecrown Player Power Increase Primer"] = {
73761,
},
["Summon Telescope 02 (Tekla)"] = {
73763,
},
["Summon Telescope 03 (Misha)"] = {
73764,
},
["Summon Telescope 04 (Zen'Taji)"] = {
73765,
},
["Wild Mine Cart Ride: Abandon Quest Check"] = {
73766,
},
["Wild Mine Cart Ride: Mine Cart Sound 01"] = {
73767,
},
["Wild Mine Cart Ride: Mine Cart Sound 02"] = {
73768,
},
["[DND] Salute Quest Valid"] = {
73770,
},
["[DND] Salute Quest Credit"] = {
73771,
},
["Thonks Handfernrohr"] = {
73817,
},
["[DND] Dance Quest Valid"] = {
73829,
},
["[DND] Dance Quest Credit"] = {
73830,
},
["[DND] Roar Quest Valid"] = {
73831,
},
["[DND] Roar Quest Credit"] = {
73832,
},
["[DND] Cheer Quest Credit"] = {
73833,
},
["[DND] Cheer Quest Valid"] = {
73834,
},
["[DND] Test Salute"] = {
73835,
},
["[DND] Test Roar"] = {
73836,
},
["[DND] Test Dance"] = {
73837,
},
["Release The Valves: Dummy to Bunny"] = {
73838,
},
["Cosmetic - Water Steam Impact (Forward Pitch 90 degrees)"] = {
73839,
},
["Den Wolf beschwören"] = {
73840,
},
["Jagen"] = {
73841,
106476,
106865,
115959,
118961,
159148,
470468,
},
["Ruf verleihen - Boss Kill"] = {
73843,
},
["Summon Sun-touched Sprite"] = {
73847,
},
["Summon Sun-touched Spriteling"] = {
73848,
},
["Shredder Shutdown: Steamwheedle Shark On Death"] = {
73852,
},
["Flame Ring Visual 2"] = {
73853,
},
["Summon the Dogs of War"] = {
73854,
},
["Schädelstüber"] = {
73855,
},
["Verderbende Krankheit"] = {
73865,
},
["The Kodo - Stun Wolf"] = {
73866,
},
["Donnernde Hufe"] = {
73868,
459693,
},
["KTC Oil Bot: Cutting Laser Cosmetic Periodic"] = {
73871,
},
["Sonnenstoß"] = {
73872,
73874,
119538,
309295,
},
["Von Flammen umhüllt"] = {
73876,
},
["Boss schlägt Euch"] = {
73878,
73879,
91333,
91334,
183870,
},
["[DND] Test Stop Dance"] = {
73886,
},
["Good-bye, Sweet Oil: Summon Explosion Controller Bunny"] = {
73888,
},
["Gabe des Luftgeists"] = {
73889,
},
["Good-bye, Sweet Oil: Explosions 02"] = {
73890,
},
["Good-bye, Sweet Oil: Explosions 03"] = {
73891,
},
["Großer Roter Knopf"] = {
73892,
},
["Good-bye, Sweet Oil: See Quest Invisibility"] = {
73893,
},
["Good-bye, Sweet Oil: See Invis Controller"] = {
73894,
},
["Lo'shalls Haar"] = {
73897,
},
["Durotar Gothic - Lok'lub"] = {
73898,
},
["Urtümlicher Schlag"] = {
73899,
79926,
},
["Good-bye, Sweet Oil: Explosion Check"] = {
73900,
},
["Durotar Gothic - Krella"] = {
73901,
},
["Good-bye, Sweet Oil: Explosions 01"] = {
73904,
},
["Good-bye, Sweet Oil: Character Camera Shake"] = {
73905,
},
["Schneckenhaus"] = {
73907,
134434,
},
["Gail's Flirt Effect"] = {
73908,
},
["Gail's Flirt Aura"] = {
73909,
},
["Gear Scaling Trigger"] = {
73917,
},
["Zwielichtbürde"] = {
73918,
},
["Durotar Quest Invis 1 - Wolf and Kodos"] = {
73919,
},
["Heilender Regen"] = {
73920,
73921,
83504,
83505,
127363,
132763,
142923,
142924,
166387,
166388,
215729,
215730,
456366,
456770,
1297697,
1298679,
1307888,
},
["Escape Velocity: Cage"] = {
73926,
},
["Motivieren"] = {
73943,
73952,
73953,
74035,
74046,
74062,
74071,
74080,
75078,
75086,
75088,
81754,
90095,
91036,
},
["Teleport to West Colossal"] = {
73944,
},
["Verbindung befestigen"] = {
73945,
},
["Sklavenbefreiung"] = {
73946,
},
["Escape Velocity: On Interact"] = {
73947,
},
["Escape Velocity: Rockets"] = {
73948,
},
["Zurück ins Lager teleportieren"] = {
73949,
},
["Lift Drowned Thunder Lizard - Target"] = {
73950,
},
["Lift Drowned Thunder Lizard - Effect"] = {
73951,
},
["[DND] Persuaded"] = {
73954,
73955,
73960,
75075,
75106,
75107,
},
["Award Ysondre Kill Credit"] = {
73956,
},
["Summon Twilight Supplies"] = {
73959,
},
["Icecrown - Reputation Ring - Strength Path"] = {
73961,
},
["Blendendes Gift"] = {
73963,
},
["Escape Velocity: Create Single-Stage Booster Rockets"] = {
73966,
},
["Escape Velocity: Character Force Cast From Gossip"] = {
73967,
},
["Summon Hookshot Vehicle (Ground)"] = {
73969,
},
["Board Hookshot Vehicle"] = {
73970,
},
["Summon Twilight Proveditor"] = {
73971,
},
["Check for a Proveditor"] = {
73972,
},
["Poster Location Marker"] = {
73973,
74144,
},
["Kriegsmaid der Naz'jar"] = {
73974,
77565,
78264,
},
["Krankheitsodem"] = {
73976,
93589,
},
["Dadangas Segen"] = {
73978,
},
["Suche nach Artefakten"] = {
73979,
74642,
74643,
74644,
74645,
74646,
74647,
},
["[DND] Random Talk"] = {
73980,
73985,
},
["Ja"] = {
73982,
283978,
283985,
283996,
284008,
284043,
284045,
422093,
464027,
464028,
464029,
},
["Nein"] = {
73983,
283980,
283986,
283997,
284009,
284044,
284046,
422095,
464035,
464037,
464038,
},
["Mentales Training"] = {
73984,
73996,
},
["Tiefer Schock"] = {
73987,
},
["Klinge der Kor'kron beschwören"] = {
73988,
},
["Das ultimative Fußbombentrikot"] = {
73989,
},
["Hieb der Kor'kron"] = {
73990,
},
["Final Confrontation: On Interact - Summon"] = {
73991,
},
["Teleport to Road 01"] = {
73992,
},
["The Slave Pits: See Quest Invisibility 01"] = {
73993,
},
["Feldtor"] = {
73994,
},
["Ausweichende Antwort"] = {
73995,
},
["Illegaler Kontakt"] = {
73998,
},
["Giftmüll abladen"] = {
74000,
},
["Kampfbereitschaft"] = {
74001,
},
["Wegrationalisieren"] = {
74003,
},
["Ihr seid gefeuert"] = {
74004,
},
["Einzahlungsstrom"] = {
74005,
},
["Final Confrontation: Trade Prince Gallywix - Revenue Stream - Visual"] = {
74006,
},
["Warnung, Ihr befindet Euch außerhalb des Gebiets!"] = {
74007,
},
["Beantwortet die Frage!"] = {
74008,
74009,
},
["Answer Yes Correct"] = {
74010,
},
["Answer Yes Incorrect"] = {
74011,
},
["Answer No Correct"] = {
74012,
},
["Answer No Incorrect"] = {
74013,
},
["Final Confrontation: Ultimate Footbomb Uniform - Voluntary Exit - Effect"] = {
74014,
},
["Final Confrontation: Ultimate Footbomb Uniform - Voluntary Exit - Master"] = {
74015,
},
["Final Confrontation: Ultimate Footbomb Uniform - Involuntary Exit - Master"] = {
74016,
},
["Final Confrontation: Ultimate Footbomb Uniform - Involuntary Exit - Effect"] = {
74017,
},
["Zischels Hand entfernen"] = {
74024,
},
["Quest Phase 10"] = {
74025,
},
["Warchief's Emissary: Teleport & Bind to Orgrimmar"] = {
74029,
},
["Raptor reiten"] = {
74030,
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
["Message For Saurfang: Summon Raptor"] = {
74031,
},
["Message For Saurfang: Quest Accept"] = {
74032,
},
["Plakat platzieren"] = {
74033,
74098,
},
["Motiviert"] = {
74034,
197495,
257956,
334470,
},
["Summon Energy Flux"] = {
74042,
},
["Energy Flux Visual"] = {
74043,
},
["Energy Flux Periodic"] = {
74044,
},
["Energy Flux Spawn Trigger"] = {
74047,
82377,
90741,
},
["Water Window Jump Through Visual"] = {
74048,
},
["Warchief's Emissary: Quest Accept"] = {
74049,
},
["Warchief's Emissary: Summon Captured Goblin 000"] = {
74050,
},
["Warchief's Emissary: Summon Captured Goblin 001"] = {
74051,
},
["Warchief's Emissary: Summon Captured Goblin 002"] = {
74052,
},
["Warchief's Emissary: Summon Captured Goblin 003"] = {
74053,
},
["Warchief's Emissary: Summon Captured Goblin 004"] = {
74054,
},
["Warchief's Emissary: Summon Captured Goblin 005"] = {
74055,
},
["Warchief's Emissary: Summon Captured Goblin 006"] = {
74056,
},
["Warchief's Emissary: Summon Captured Goblin 007"] = {
74057,
},
["Warchief's Emissary: Summon Captured Goblin 008"] = {
74058,
},
["Warchief's Emissary: Summon Captured Goblin 009"] = {
74059,
},
["Die Augen von Lycanthoth"] = {
74060,
},
["Miasma des Schreckens"] = {
74061,
},
["Warchief's Emissary: Abandon Quest Check"] = {
74064,
},
["Warchief's Emissary: Despawn Captured Goblins"] = {
74065,
},
["Eingefroren!"] = {
74066,
},
["Tentacle vs Samir"] = {
74067,
},
["Ride Tentacle D"] = {
74068,
},
["Spawn Invisibility Aura"] = {
74069,
},
["Volcano: Fiery Boulder - South"] = {
74070,
},
["Volcano: Fiery Boulder - West"] = {
74072,
},
["Das wachsame Auge des Rekrutierer"] = {
74073,
},
["Entziehende Seuche"] = {
74074,
},
["Brennendes Rauchwerk"] = {
74075,
435883,
},
["Volcano: Fiery Boulder - North"] = {
74076,
},
["Geist von Lo'Gosh beschwören"] = {
74077,
74475,
},
["Geist von Goldrinn beschwören"] = {
74078,
74474,
},
["Elementarer Segen"] = {
74079,
75341,
},
["Wolf God Validation"] = {
74083,
},
["Force Player to Summon Wolf God"] = {
74084,
},
["Volcano: Fiery Boulder - East"] = {
74085,
},
["Seele vernichten"] = {
74086,
},
["Rekruten bewusstlos schlagen"] = {
74087,
},
["Rekruten rufen"] = {
74089,
},
["Alle Spieler töten"] = {
74090,
},
["Goldrinn Shrine is Overrun"] = {
74091,
},
["EI Phase"] = {
74092,
},
["Phase - Quest Zone-Specific 16"] = {
74093,
},
["Phase - Quest Zone-Specific 17"] = {
74094,
},
["Phase - Quest Zone-Specific 18"] = {
74095,
},
["Phase - Quest Zone-Specific 19"] = {
74096,
},
["Phase - Quest Zone-Specific 20"] = {
74097,
},
["Bürger von Orgrimmar beschwören"] = {
74099,
},
["Life Savings: Teleport & Bind to the Lost Isles"] = {
74100,
},
["Volcanoth!: Quest Complete"] = {
74103,
},
["Solarwinde"] = {
74104,
74105,
74106,
74107,
74108,
74109,
309705,
309706,
425548,
425564,
425568,
},
["[DND] Create Motivateatron"] = {
74111,
},
["Volcanoth!: Quest Abandoned Bind"] = {
74113,
},
["Folgen"] = {
74114,
160757,
160760,
255386,
293039,
299719,
1233996,
},
["Summon Poster Visual"] = {
74120,
74819,
},
["Korrosives Sprühen"] = {
74122,
81635,
81636,
87393,
},
["Creator Spell Test - Trigger 1"] = {
74124,
},
["Cosmetic - Purple Portal Glow"] = {
74127,
185040,
},
["Ride Tentacle E"] = {
74130,
},
["Tentacle vs Adarra"] = {
74131,
},
["Meisterschaft"] = {
74132,
74226,
74238,
104338,
114585,
165485,
165535,
165824,
},
["Schleier des Himmels"] = {
74133,
74372,
74373,
79370,
},
["Astraler Regen"] = {
74134,
74135,
74365,
74366,
74370,
74371,
},
["Supernova"] = {
74136,
74137,
76670,
99112,
146815,
154135,
157980,
226739,
244598,
244601,
372373,
395196,
395199,
395201,
424139,
424140,
424146,
424180,
424376,
424377,
426015,
426016,
429162,
429164,
429169,
429170,
429171,
432957,
1232948,
1232973,
1232978,
1232986,
1253066,
1253069,
1253071,
},
["Brut von Loderos beschwören"] = {
74138,
},
["Ride Tentacle F"] = {
74139,
},
["Tentacle vs Mack"] = {
74140,
},
["Quest Invisibility Detection 123 KELP FOREST"] = {
74141,
},
["Feed Spawn of Smolderos"] = {
74142,
},
["Kleiner großer Flammenatem"] = {
74143,
76665,
},
["Kelp Forest Quest Invisibility Detection 1"] = {
74145,
},
["Kelp Forest Quest Invisibility Detection 2"] = {
74146,
},
["Kelp Forest Quest Invisibility Detection 3"] = {
74147,
},
["Ansprache halten"] = {
74148,
74219,
74222,
},
["Starry Sky Visual"] = {
74149,
},
["Luftblase blasen"] = {
74151,
75746,
77825,
},
["Ansprache gehalten"] = {
74154,
74155,
74156,
},
["Linkes Bein"] = {
74157,
},
["Dead Gorloc"] = {
74158,
},
["Rechtes Bein"] = {
74159,
},
["Spawn of Smold Fed"] = {
74161,
},
["Schlachtbotschlachten"] = {
74168,
},
["Cluster Cluck: Create Remote Control Fireworks"] = {
74171,
},
["Cluster Cluck: Character Force Cast From Gossip"] = {
74172,
},
["Schlächterbot absetzen"] = {
74175,
},
["Summon Butcherbot to Corpse"] = {
74176,
},
["Cluster Cluck: Remote Control Fireworks Visual"] = {
74177,
},
["Twilight Firelance Equipped"] = {
74180,
},
["Flattern"] = {
74183,
134368,
141066,
164862,
213327,
213357,
266934,
332710,
382688,
389119,
423064,
457306,
1214430,
1214472,
1248368,
1252575,
1259692,
},
["Shoot Credit"] = {
74184,
},
["Shoot Response"] = {
74185,
},
["Große himmlische Essenz"] = {
74186,
},
["Geringe himmlische Essenz"] = {
74187,
},
["Himmlischen Splitter erschaffen"] = {
74188,
},
["Vitalität der Irdenen"] = {
74189,
},
["+7 alle Werte"] = {
74190,
},
["Mächtige Werte"] = {
74191,
},
["Geringe Macht"] = {
74192,
},
["Kritischer Trefferwert"] = {
74201,
74230,
165533,
165542,
165830,
165832,
},
["Kampfspinne beschwören"] = {
74203,
74204,
74205,
},
["[DND] Create Teleporter"] = {
74206,
},
["Elementare Störung"] = {
74208,
},
["Ansprache abspielen"] = {
74209,
},
["Außergewöhnliche Stärke"] = {
74212,
104390,
},
["Mächtige Rüstung"] = {
74214,
},
["Gesang des Herzens"] = {
74224,
74225,
},
["Create Butcherbot Item"] = {
74227,
},
["Force Player to Create Butcherbot"] = {
74228,
},
["Hirnwolke"] = {
74233,
},
["Machtstrom"] = {
74241,
74242,
},
["Windlauf"] = {
74243,
74244,
76534,
76557,
123173,
123175,
123180,
123459,
123460,
123462,
166812,
166841,
166842,
175362,
175367,
175368,
183480,
},
["Erdrutsch"] = {
74245,
74246,
197601,
197602,
197606,
197992,
200700,
200721,
200722,
200724,
202004,
208279,
208280,
208281,
214396,
214397,
241887,
241888,
241889,
314474,
314476,
314481,
355689,
358385,
363800,
386329,
386333,
386335,
393336,
393350,
393351,
393362,
393386,
398339,
398344,
398345,
398346,
398349,
398350,
398351,
398352,
398353,
398354,
398355,
398356,
398357,
398358,
398359,
398360,
398361,
398362,
398363,
400839,
401193,
414253,
414255,
414257,
},
["Großer kritischer Trefferwert"] = {
74247,
74248,
},
["+8 alle Werte"] = {
74249,
},
["Unvergleichliche Werte"] = {
74250,
},
["Schleichschritt des Meuchelmörders"] = {
74252,
},
["Lavawandler"] = {
74253,
},
["Große Meisterschaft"] = {
74255,
},
["Artefakt bergen"] = {
74257,
},
["Erhabener Großmeister der Verzauberkunst"] = {
74259,
},
["Servitor Freed"] = {
74260,
},
["Spiegelbild W"] = {
74261,
},
["Spiegelbild O"] = {
74262,
},
["Spiegelbild N"] = {
74263,
},
["Mana Shield State Visual"] = {
74266,
},
["Kultistenverkleidung"] = {
74267,
92240,
},
["Archäologietruhen aufspüren"] = {
74268,
},
["Tiegel des Feuers"] = {
74269,
},
["Im Raum von Frostgram"] = {
74276,
},
["Ground Rockets Aura"] = {
74283,
},
["Apply Ground Rockets Aura"] = {
74285,
74286,
},
["Aura des Feuers"] = {
74287,
},
["Aura der Erde"] = {
74288,
},
["Adds State Visual"] = {
74289,
},
["Aura der Luft"] = {
74290,
},
["GT-Bomber beschwören"] = {
74291,
},
["Zwielichtermächtigung"] = {
74292,
86724,
373179,
},
["Fire Validation"] = {
74293,
},
["Spiralung Shell"] = {
74298,
},
["Bildexplosion"] = {
74301,
},
["Reset all Elemental Auras"] = {
74303,
},
["Earth Validation"] = {
74304,
},
["Air Validation"] = {
74305,
},
["Panzerbrecher"] = {
74307,
74749,
459627,
465865,
474061,
},
["Water Validation"] = {
74308,
},
["Fackel von Shandris"] = {
74309,
},
["GT Phase"] = {
74310,
},
["Feuerrakete"] = {
74311,
74430,
},
["Astralverschiebung"] = {
74312,
108271,
263786,
292158,
},
["Ground Rocket Impact"] = {
74313,
},
["Summon Eye of Twilight Illusion"] = {
74315,
},
["Astral Shift Explosion Visual"] = {
74331,
74333,
90443,
},
["Force Player to Summon Eye of Twilight"] = {
74334,
},
["I am a Hook"] = {
74344,
182727,
},
["Von Kristoff überschattet"] = {
74351,
},
["Flügel der Verdammten"] = {
74352,
},
["Astral Familiar NE"] = {
74353,
},
["Astral Familiar NW"] = {
74354,
},
["Himmlischer Ruf"] = {
74355,
74362,
74364,
115948,
116094,
},
["Adds State Visual (orb)"] = {
74356,
},
["Detect Poster Location Marker"] = {
74357,
74358,
},
["Kristoff is Hanging from Chain"] = {
74360,
},
["Regelmäßig Val'kyr beschwören"] = {
74361,
},
["Astral Familiar N"] = {
74363,
},
["Force Player to Summon Kristoff"] = {
74368,
},
["Trigger Spell: Kristoff Escapes"] = {
74376,
},
["Force Player to Trigger Kristoff Escape"] = {
74377,
},
["Cancel Kristoff Aura"] = {
74378,
94522,
},
["Lightning Beam"] = {
74380,
80409,
145743,
145971,
},
["Astral Rain Controller Spell"] = {
74381,
},
["Mana Shield Controller Spell"] = {
74382,
},
["Astral Familiar Controller Spell"] = {
74383,
},
["Geistervision"] = {
74385,
74391,
207507,
248865,
},
["Geistertrance"] = {
74386,
},
["Trigger Spell: Attacked by Ogre"] = {
74387,
},
["Trigger Spell: Discover Apocrypha"] = {
74388,
},
["Force Player to Trigger Ogre Comment"] = {
74389,
},
["Force Player to Trigger Apocrypha Comment"] = {
74390,
},
["Lavatropfen"] = {
74394,
82641,
372209,
372210,
372211,
394966,
394967,
394968,
},
["Flammenrufer beschwören"] = {
74398,
},
["Cosmetic - Balance of Nature Impact"] = {
74408,
},
["Traumportal versiegeln"] = {
74409,
},
["Arena - Periodic Aura"] = {
74410,
},
["Schlachtfeld - Dämpfung"] = {
74411,
},
["Notfallrückruf"] = {
74412,
75510,
75553,
},
["Gordokseele fangen"] = {
74415,
},
["Bubble Self"] = {
74416,
},
["Wütender Feuerelementar"] = {
74418,
},
["Cosmetic - Storm Cloud Base"] = {
74419,
},
["Feuergeschoss"] = {
74420,
74421,
74422,
107828,
137703,
176760,
281925,
298902,
298903,
299281,
338439,
377365,
377366,
377934,
381789,
428521,
},
["Wütenden Sturmelementar beschwören"] = {
74423,
74773,
},
["Force Cast Summon Raging Fire Elemental"] = {
74424,
},
["Cosmetic - Lightning Strike"] = {
74425,
221102,
},
["Hover - Force Animation"] = {
74426,
},
["Post-Sea Monster Phase Binding"] = {
74427,
},
["Cosmetic - Ready Spell Directed State (Nature)"] = {
74428,
},
["Mack Bubble"] = {
74432,
},
["In Verzauberungspergament umwandeln"] = {
74433,
},
["Summon Bubble Mack"] = {
74435,
},
["Ragnaros"] = {
74436,
},
["Forcecast Summon Ragnaros"] = {
74437,
},
["Samir Bubble"] = {
74442,
},
["Summon Samir"] = {
74443,
},
["Cancel Empowered Aura"] = {
74444,
},
["Val'kyr getragen"] = {
74445,
},
["Ysondre Invisibility Detection 1"] = {
74447,
},
["Adarrahblase"] = {
74448,
},
["Summon Adarrah"] = {
74449,
86751,
},
["Rekrutenrobe herbeizaubern"] = {
74451,
88001,
},
["Flammensignal"] = {
74453,
},
["Kraftschild XL-1"] = {
74458,
},
["Briny Ripper Quest Invisibility Detection 4567"] = {
74459,
},
["Uninteragierbare Aura"] = {
74460,
},
["[DND] Boom"] = {
74461,
74463,
},
["Invis Soldiers"] = {
74462,
},
["Camera Shake"] = {
74464,
94955,
101106,
151230,
151232,
151239,
151240,
220434,
252041,
253224,
},
["Summon Falling Rocks"] = {
74465,
74545,
},
["Raging Fire Elemental Invisibility"] = {
74466,
},
["Detect Raging Fire Elemental Invisibility"] = {
74467,
},
["Lightning Rod Aura 01"] = {
74468,
},
["Lightning Rod Aura 02"] = {
74469,
},
["Fallschirmrucksack"] = {
74471,
91835,
94210,
130888,
251403,
},
["Wache in Furcht versetzen"] = {
74472,
},
["Invis Adarrah"] = {
74476,
},
["Invis Samir"] = {
74477,
},
["Invis Mack"] = {
74478,
},
["Quest Invisibility Detection 4567"] = {
74480,
},
["See Adarrah"] = {
74481,
},
["See Mack"] = {
74482,
},
["See Samir CAVE"] = {
74483,
},
["See Soldiers"] = {
74484,
},
["Kritalltransformation"] = {
74485,
},
["Kristallnachricht ausstrahlen"] = {
74486,
},
["Force Coilshell Sifter"] = {
74489,
},
["Weltuntergangsbote"] = {
74491,
86619,
},
["Green Braid Channel"] = {
74492,
},
["Primitives Leder"] = {
74493,
84950,
},
["Trance"] = {
74494,
1240179,
1332072,
1332073,
},
["MultiAttack Test"] = {
74499,
},
["Brillante Taktik"] = {
74501,
74719,
},
["Ermüdendes Brandmal"] = {
74502,
74505,
},
["Schutz des Generalarztes"] = {
74503,
},
["Val'kyr Carry (CAN CAST CHECK)"] = {
74506,
},
["Facing Channel"] = {
74508,
116351,
},
["Abtoßende Welle"] = {
74509,
},
["Klon beschwören"] = {
74511,
91538,
93976,
98068,
98572,
99810,
102494,
146727,
171732,
207668,
429713,
452115,
1220968,
1224778,
},
["Beeren füttern"] = {
74513,
},
["Spot Infiltrator"] = {
74514,
},
["Forcecast Spot Infiltrator"] = {
74515,
},
["Erhabener Bergbaugroßmeister"] = {
74518,
},
["Erhabener Großmeister der Kräuterkunde"] = {
74520,
},
["Erhabener Kürschnereigroßmeister"] = {
74523,
},
["Pyrit verhütten"] = {
74529,
},
["Elementium verhütten"] = {
74530,
},
["Zwielichtdruckwelle"] = {
74533,
76194,
78121,
82723,
86369,
86371,
87947,
89280,
104504,
107583,
},
["Summon Abyssal Lure"] = {
74534,
},
["Der Hyjal brennt"] = {
74535,
},
["Abyssal Lure Rope"] = {
74536,
},
["Giftbenetzte Fangzähne"] = {
74538,
126634,
126636,
129462,
472525,
472539,
},
["Abyssal Ray Trigger"] = {
74539,
},
["Abyssal Ray Trigger Aura"] = {
74540,
},
["Sägezahnschlitzen"] = {
74542,
},
["Flamestrike Ground Aura"] = {
74543,
},
["Mörderisches Gift"] = {
74544,
74547,
},
["Hydrodynamische Flossen"] = {
74546,
},
["Riesige Explosion"] = {
74550,
},
["Brennenden Glutspan beschwören"] = {
74551,
},
["Felselementar beschwören"] = {
74552,
},
["Glutseidenverband"] = {
74556,
},
["Schwerer Glutseidenverband"] = {
74557,
},
["Feldversorgung: Dichter Glutseidenverband"] = {
74558,
},
["Erhabener Großmeister der Ersten Hilfe"] = {
74560,
},
["Wassergeist beschwören"] = {
74561,
},
["Feurige Einäscherung"] = {
74562,
74607,
74610,
},
["Murloc Leash Visual"] = {
74563,
74568,
},
["'Summon' Tree"] = {
74565,
},
["Mal der Einäscherung"] = {
74567,
},
["Abyssal Ride Rope, Hanging Behind"] = {
74570,
},
["Ysondres Segen"] = {
74572,
},
["Ride Seat, Behind Starting"] = {
74573,
},
["Forcecast Abyssal Ride"] = {
74574,
},
["Alptraumblitz"] = {
74578,
189984,
200185,
204808,
206920,
212834,
222110,
225899,
247009,
425873,
},
["Forcecast Ride Rope"] = {
74580,
},
["Identitätskrise"] = {
74589,
},
["Explosion, Nature (3.0)"] = {
74605,
},
["Abyssisches Seepferdchen beschwören"] = {
74609,
},
["Twilight Sermon Horde Start Event"] = {
74611,
},
["Twilight Sermon Alliance Start Event"] = {
74614,
},
["Zwielichtflammen"] = {
74616,
75466,
75473,
75931,
75932,
75938,
75939,
86199,
86228,
86585,
95822,
105572,
105579,
105580,
105605,
105607,
105610,
105611,
105612,
105613,
105614,
105615,
105652,
105653,
105654,
105655,
105656,
105657,
105659,
105661,
105662,
105663,
105700,
105703,
105705,
105817,
108049,
108050,
108051,
108053,
108076,
109681,
109682,
109703,
109704,
302387,
302388,
302390,
},
["Blaue Flamme"] = {
74617,
190596,
267209,
},
["Retten"] = {
74618,
74654,
75140,
155123,
186268,
189686,
193939,
194116,
208125,
208126,
210119,
210328,
220835,
220844,
220845,
230375,
230475,
233663,
235185,
239447,
239487,
242632,
243720,
244682,
245423,
245673,
252077,
254276,
255799,
258695,
259492,
263220,
264816,
265300,
265906,
266943,
267051,
268296,
270377,
272373,
272477,
272734,
272883,
273129,
273138,
273186,
273619,
273712,
278796,
278828,
278829,
278832,
278839,
278843,
278845,
278846,
278852,
278854,
278855,
278856,
283839,
283939,
284021,
284672,
286382,
286773,
288657,
297706,
308075,
308076,
310141,
310591,
311331,
321938,
327057,
328166,
330987,
334646,
337763,
350281,
354450,
354852,
355169,
355997,
358089,
358094,
359909,
363254,
367294,
367877,
370237,
370409,
370412,
370665,
370666,
370667,
371595,
374286,
374756,
374777,
383420,
383502,
383739,
386239,
387512,
389563,
397277,
400634,
411226,
415156,
415161,
418157,
420217,
421148,
425654,
429234,
431277,
431281,
431282,
431538,
435208,
439831,
443523,
448793,
452189,
455967,
459352,
464657,
468627,
471537,
473584,
474449,
1214622,
1216691,
1226248,
1227849,
1237051,
1257535,
1257553,
1257944,
1285812,
1286608,
1288510,
1288924,
1291579,
1309764,
},
["Summon Abyssal Everything"] = {
74619,
},
["Durak's Shield Visual"] = {
74621,
},
["Forcecast Abyssal Ride Rope"] = {
74628,
},
["Verbrennung"] = {
74629,
99303,
100271,
},
["Flame Ring Visual"] = {
74632,
},
["Bodenbelagerung"] = {
74634,
74636,
},
["Ground Siege Summon"] = {
74639,
},
["Ground Siege Summon Trigger"] = {
74640,
},
["Stürmen"] = {
74651,
},
["Vorwärtssprung"] = {
74652,
},
["Teleport to East Colossal"] = {
74655,
},
["Teleport Back To Dreamer's Rest"] = {
74656,
},
["Durak's Shield Channel"] = {
74662,
},
["Führt ein Kitz"] = {
74663,
},
["Injured Fawn Rescued or Killed"] = {
74664,
},
["Abyssal Ride Rope, Hanging Close"] = {
74665,
},
["Abyssal Ride Rope, Hanging On Top"] = {
74666,
},
["Durak's Shield Transform Stage2"] = {
74667,
},
["Blitz Summon Trigger"] = {
74668,
},
["Blitz beschwören"] = {
74669,
},
["Geschwindigkeit überprüfen"] = {
74671,
},
["Event Success"] = {
74672,
},
["Event Fail"] = {
74673,
},
["Wilden Hippogryphen einsammeln"] = {
74674,
},
["I am a Lantern"] = {
74676,
},
["Tyrus's Bindings"] = {
74677,
74678,
},
["Hold Tight Warning (Speed)"] = {
74679,
},
["Kanalfluktuation"] = {
74697,
},
["Modguds Bösartigkeit"] = {
74699,
90170,
},
["Port Back to Abyssal Ledge"] = {
74700,
},
["Summon Erunak Rescue"] = {
74701,
},
["Forcecast Erunak Rescue"] = {
74702,
},
["Forcecast Abyssal Lure"] = {
74704,
},
["Invis Special Soldier"] = {
74705,
},
["See Special Soldier"] = {
74706,
},
["Quest Invisibility Detection 45678"] = {
74708,
},
["Force Cast Huge Explosion"] = {
74710,
},
["Abyssal Ride Rope, Connecting Hands"] = {
74711,
},
["Blackhorn Convinced"] = {
74722,
},
["Summon Unbound Flamesparks"] = {
74723,
},
["Wilderer der Horde beschwören"] = {
74727,
},
["Force Player to Summon Horde Poacher"] = {
74728,
},
["Leafy Wail"] = {
74729,
74737,
},
["Summon Emerald Drake"] = {
74730,
75638,
},
["Ride Seat, Behind Holding"] = {
74731,
},
["Forcecast - Summon Unbound Flamesparks"] = {
74732,
},
["Ride Seat, Left Swimming"] = {
74733,
},
["Ride Seat, Right Swimming"] = {
74734,
},
["Wagnomut"] = {
74735,
},
["Atem des vom Wind getragenen Drachen"] = {
74736,
},
["Wilde Irrwische zusammenrufen"] = {
74738,
},
["Festhalten!"] = {
74739,
86332,
368614,
},
["Nach links schwingen"] = {
74740,
},
["Nach rechts schwingen"] = {
74741,
},
["Ride Seat, Behind Swimming"] = {
74743,
},
["Forcecast Ride Seat, Behind Swimming"] = {
74748,
},
["Wilden Treant einsammeln"] = {
74756,
},
["Pollard AOE Kill Credit"] = {
74757,
},
["Rotation verfolgen"] = {
74758,
138525,
},
["Grogflasche"] = {
74759,
75541,
75542,
},
["Summon Subjugated Inferno Lord"] = {
74760,
},
["Cancel Pollard See Invis"] = {
74761,
},
["Unterwerfen"] = {
74763,
126261,
262976,
262977,
341867,
1250040,
1270556,
},
["Strahlungsbombe"] = {
74764,
},
["Speed Event"] = {
74765,
},
["Großer blauer Pfeil"] = {
74767,
80185,
87864,
},
["Zwielichtschnitter"] = {
74768,
74769,
},
["Left Check"] = {
74770,
},
["Right Check"] = {
74771,
},
["Sturmstoß"] = {
74772,
85979,
85980,
220378,
220379,
220384,
278080,
375459,
378792,
378793,
388433,
392381,
394802,
395531,
395831,
396844,
396846,
400382,
436249,
436251,
436252,
451453,
470466,
},
["Force Cast Summon Raging Storm Elemental"] = {
74774,
},
["Star Shard State"] = {
74780,
},
["Verlangsamender Ruf"] = {
74781,
},
["Shallow's End Invisibility Detection 1"] = {
74783,
},
["Zangenwurf"] = {
74785,
315101,
},
["Bodenbruch und Lava"] = {
74787,
},
["Ring der Flammen"] = {
74788,
74825,
},
["GT Over Phase"] = {
74789,
},
["Sternenschock"] = {
74791,
},
["Grip Loss"] = {
74794,
},
["Mal der Verzehrung"] = {
74795,
},
["Flammenkreis"] = {
74796,
},
["Farbbombe"] = {
74797,
},
["[DND] Quest Credit"] = {
74801,
75389,
96830,
96944,
97371,
97507,
97508,
97738,
97813,
120324,
120875,
412719,
},
["Consumption Periodic"] = {
74803,
},
["Summon Verinias"] = {
74804,
},
["Verinias Visual Transform"] = {
74805,
},
["Dunkler Atem"] = {
74806,
248301,
248302,
252769,
252770,
254074,
254075,
1294280,
},
["Zwielichtreich"] = {
74807,
},
["Zwielichtphase"] = {
74808,
},
["Zwielichtportal beschwören"] = {
74809,
86287,
86289,
},
["Zwielichtreich verlassen"] = {
74812,
},
["Bürger von Sturmwind beschwören"] = {
74820,
},
["Physische Manifestation"] = {
74826,
74827,
74828,
74829,
74830,
74831,
74832,
74833,
74834,
74835,
74836,
},
["Modguds Krankheit"] = {
74837,
},
["Bring on the Hate"] = {
74840,
},
["Forcecast Hate"] = {
74841,
},
["Übermantel von Gnomeregan"] = {
74842,
},
["Summon Vashj'ir Fathom-Stalker"] = {
74843,
},
["Summon Naga AICast"] = {
74844,
},
["Summon Naga Aura"] = {
74845,
74995,
},
["Blutende Wunde"] = {
74846,
113855,
135528,
252750,
296777,
326298,
},
["Übermantel aus Orgrimmar"] = {
74847,
},
["Phase Shift 2: Intro Cave"] = {
74848,
},
["Phase Shift 3: Intro Cave"] = {
74849,
},
["Phase Shift 1: Intro Cave"] = {
74850,
},
["Flammender Hippogryph"] = {
74854,
74855,
74856,
},
["Forcecast Phase Shift 3: Intro Cave"] = {
74857,
},
["Forcecast Phase Shift 2: Intro Cave"] = {
74858,
},
["Summon Skardyn"] = {
74859,
},
["Summon Vashj'ir Fathom-Stalker (for NPC)"] = {
74861,
},
["Tyrus Blackhorn is Captive"] = {
74862,
},
["Segen der Loa"] = {
74865,
75169,
285974,
},
["Fandrals Ketten"] = {
74866,
76236,
},
["Enslave Gronn Cosmetic"] = {
74867,
74884,
456859,
},
["Summon Pollard"] = {
74874,
},
["Bubble Pollard"] = {
74877,
},
["Pollard Bind Sight Aura"] = {
74879,
},
["Free Tyrus Blackhorn From Bonds"] = {
74882,
},
["Blackhorn Breaks Free"] = {
74883,
},
["Bind Sight to Pollard"] = {
74886,
},
["Trigger Murloc"] = {
74889,
76890,
},
["Instantstatue"] = {
74890,
75055,
75058,
75731,
},
["Player Summon Pollard Aura"] = {
74891,
},
["Forcecast Summon Blackhorn"] = {
74892,
},
["Summon Pollard Naga"] = {
74893,
},
["Summon Fandral"] = {
74894,
},
["Forcecast Summon Fandral"] = {
74895,
},
["Ride Naga"] = {
74896,
75035,
},
["Cancel Zone Aura"] = {
74897,
},
["A Goblin In Shark's Clothing: On 50 Pct Health Boss Emote to Controller"] = {
74899,
},
["Emote - Attack Unarmed"] = {
74900,
100853,
},
["Tote Naga zerren"] = {
74901,
},
["Punting Season: Elemental Knockback"] = {
74902,
},
["Abstimmen"] = {
74903,
241866,
},
["Frosch aus Sen'jin aufheben"] = {
74904,
74905,
},
["Persönliche Phalanx"] = {
74908,
223584,
},
["Abgewehrte Schläge"] = {
74909,
},
["Personal Phalanx"] = {
74914,
},
["I am a Ladder"] = {
74915,
},
["Final Confrontation: Quest Complete"] = {
74916,
},
["Spy Frog State"] = {
74917,
},
["Weißes Wollrhinozeros"] = {
74918,
},
["Baum erklettern"] = {
74920,
97427,
368500,
368501,
368503,
},
["Hinaufklettern"] = {
74922,
93483,
240575,
263717,
},
["Warchief's Emissary: Character Force Cast From Gossip"] = {
74924,
},
["[DND] Bat Transform"] = {
74929,
},
["Lichtschild"] = {
74930,
74938,
76573,
80747,
83697,
83698,
150762,
192018,
192022,
192035,
228162,
228270,
228272,
249711,
441127,
441132,
},
["[DND] Tiger Transform"] = {
74931,
},
["Eiskalter Frostling"] = {
74932,
},
["Inspirieren!"] = {
74934,
},
["Anstacheln!"] = {
74935,
},
["Mitspielen!"] = {
74937,
},
["Frigid Frostling Frigid Aura"] = {
74939,
},
["Climb Tree Seat 01"] = {
74940,
},
["Flammenpfeilbeschuss"] = {
74945,
},
["Flame Arrow Barrage Periodic Trigger"] = {
74946,
},
["Abtreten"] = {
74947,
},
["Zwielichtansprache"] = {
74948,
},
["Remove Climbing Tree Aura"] = {
74949,
97364,
},
["Frigid Frostling Infrigidate Aura"] = {
74957,
},
["Abgekühlt"] = {
74960,
},
["Inspiration"] = {
74961,
150697,
178690,
178694,
190495,
215962,
227098,
227099,
313388,
320105,
343591,
358837,
361950,
390676,
390677,
},
["Entzweiung"] = {
74963,
},
["Glutseidenballen"] = {
74964,
},
["[DND] Summon Crab"] = {
74965,
},
["Ping"] = {
74966,
98073,
110166,
114391,
120510,
120602,
120603,
133482,
144353,
155683,
159713,
166339,
171579,
187018,
190305,
190320,
191491,
191922,
192080,
192137,
193182,
193438,
194156,
194254,
194276,
194309,
194460,
194502,
194893,
194928,
195438,
195554,
195790,
195840,
197004,
197085,
197086,
197236,
197351,
197768,
198264,
198302,
198328,
198366,
198556,
198561,
198568,
198579,
198584,
199029,
199106,
199487,
199893,
199908,
199964,
200231,
201306,
201388,
203290,
206791,
209369,
210090,
210190,
210740,
210741,
212607,
212715,
214043,
214823,
218222,
218248,
218528,
218586,
219105,
219431,
220545,
220853,
221271,
225647,
225672,
233800,
234087,
237745,
239506,
239509,
239510,
239983,
240182,
241448,
241685,
241686,
242744,
243927,
243938,
244008,
244110,
244344,
244744,
244870,
244905,
245511,
245901,
246572,
246732,
246847,
247449,
248027,
250045,
250046,
250935,
250936,
251209,
251268,
251489,
251507,
252292,
253958,
254056,
254057,
254085,
254141,
254368,
254553,
254555,
254698,
255699,
256029,
256045,
256131,
256463,
256648,
257064,
257203,
258005,
258164,
258716,
258991,
259030,
259062,
259063,
259166,
259262,
259460,
259465,
259657,
259775,
260453,
261532,
261980,
262186,
262345,
263091,
263195,
263283,
263565,
263580,
263965,
263966,
264413,
265260,
265617,
265620,
265622,
265718,
266917,
267826,
268228,
268238,
268354,
268386,
268560,
268785,
268786,
268787,
269852,
272607,
272608,
275238,
275307,
275308,
276668,
278166,
278228,
279528,
281968,
281969,
281970,
281971,
282148,
283212,
283286,
283287,
283293,
283294,
283300,
283301,
283302,
283303,
283304,
283305,
283712,
283713,
283714,
283715,
283716,
283717,
283721,
283723,
283724,
283726,
283727,
283728,
283729,
283730,
283731,
283732,
283733,
283734,
283735,
283737,
283738,
283739,
283742,
283743,
283746,
283747,
283748,
283749,
283750,
283751,
283753,
283754,
283755,
284096,
284166,
285963,
286528,
287205,
287625,
290077,
290078,
290079,
290080,
291321,
291785,
292193,
292647,
292960,
294207,
294447,
294531,
295994,
296109,
298003,
299097,
299270,
299786,
299787,
300520,
300521,
300837,
300930,
305354,
305355,
305511,
305520,
306491,
306496,
306497,
306522,
306570,
306612,
307900,
308563,
308918,
309691,
310009,
310342,
311602,
311645,
311652,
311656,
311661,
311664,
311666,
311667,
311668,
311954,
315064,
318411,
318412,
318414,
318415,
318416,
318417,
318422,
319604,
319677,
320745,
321971,
329718,
331684,
331740,
332622,
332623,
332624,
332625,
333013,
333036,
334088,
335281,
335380,
335385,
335386,
336466,
343586,
343587,
343639,
360234,
360238,
364508,
364559,
364712,
364877,
365447,
385338,
388543,
392267,
398924,
405913,
430917,
430940,
432261,
433512,
445793,
449914,
463116,
463117,
463118,
463119,
463120,
463121,
463122,
463123,
463124,
463126,
463127,
463128,
466589,
470688,
1225396,
1225439,
1230307,
1233774,
1238784,
1246133,
1256927,
1321643,
},
["Generic Mod Aura Vision - Quest Zone-Specific 01"] = {
74967,
},
["Generic Mod Aura Vision - Quest Zone-Specific 02"] = {
74968,
},
["Abgestimmten Frosch beschwören"] = {
74970,
},
["Red Flare State"] = {
74971,
},
["Grauflossenwurf"] = {
74972,
},
["Hinunterklettern"] = {
74974,
75070,
240576,
},
["Beutelschneider"] = {
74975,
},
["Desorientierendes Gebrüll"] = {
74976,
377707,
},
["Frösche fort!"] = {
74977,
},
["Echo Isles: Unlearned Spy Frog Taxi"] = {
74978,
},
["Spy Frog Invisibility"] = {
74980,
},
["Dualklingen"] = {
74981,
},
["See Spy Frog Invisibility"] = {
74982,
},
["Versteinernder Blick"] = {
74983,
86581,
86676,
133769,
133770,
133772,
140248,
200429,
200431,
257626,
257628,
258390,
263841,
270410,
373521,
374719,
392425,
392432,
461886,
461891,
},
["Mächtiges Stampfen"] = {
74984,
136855,
147638,
147641,
206355,
216000,
227363,
227586,
228669,
228670,
296691,
322740,
382832,
434761,
449922,
454523,
1236559,
1236560,
1242270,
},
["Subdue Naga - TRIGGERED"] = {
74988,
},
["Summon Feathermoon Ancient"] = {
74989,
},
["Force Player to Summon Ancient"] = {
74991,
},
["Terrortroll beschwören"] = {
74992,
75006,
},
["Modifiziertes Totem der Erdbindung platzieren"] = {
74994,
},
["Summon White Sand Crab"] = {
74997,
},
["Waffe aussuchen"] = {
75000,
},
["Springendes Zustürmen"] = {
75002,
80585,
121190,
131942,
},
["Summon Spiketooth Eel"] = {
75003,
},
["Kneifen"] = {
75004,
120468,
},
["Naga bezwingen"] = {
75005,
},
["Beeinträchtigt"] = {
75007,
75198,
79482,
130636,
206057,
395466,
395482,
453267,
453285,
453289,
453302,
453303,
},
["Summon Boss Sand Crab"] = {
75009,
},
["Saminbo's Totem Kill Credit"] = {
75010,
},
["Sambino's Totem Burrow"] = {
75013,
},
["Heulen des Wahnsinns"] = {
75014,
},
["Fluch der Schatten"] = {
75015,
284256,
},
["Geschändeter Boden"] = {
75016,
117986,
117988,
117989,
118091,
143959,
143960,
143961,
144357,
237710,
237715,
306726,
306750,
306752,
306828,
314565,
1298457,
1298460,
1298462,
1298466,
1298591,
1298684,
1307210,
1307211,
1307212,
1307213,
1314196,
},
["Zalazanes Narr"] = {
75018,
75496,
},
["Zorn des Schattenhammers"] = {
75019,
75020,
},
["Prismatischer Blick"] = {
75021,
},
["I am a Trampoline"] = {
75022,
},
["Flammenrausch"] = {
75024,
75025,
248368,
248369,
},
["Bwonsamdi's Entrance Effect"] = {
75028,
},
["Force Player Ride Naga"] = {
75030,
},
["Nahes modifiziertes Totem"] = {
75036,
},
["Forceitem Random Earth Totem"] = {
75037,
},
["Tiki Warrior Glow Visual"] = {
75041,
},
["Hors d'oeuvres"] = {
75050,
},
["Tiki Warrior Activate Effect"] = {
75053,
},
["Schattenhafte Verderbnis"] = {
75054,
},
["Pfählendes Schmettern"] = {
75056,
75057,
199026,
358623,
358627,
358630,
358631,
},
["Kritischer Fokus"] = {
75060,
191328,
215107,
372013,
},
["Geschmack der Verderbnis"] = {
75061,
},
["Zwielichttrennung"] = {
75063,
},
["An Zügeln ziehen"] = {
75067,
},
["Fixate Effect"] = {
75071,
},
["Inferno Ping"] = {
75072,
},
["Freiwillig melden"] = {
75076,
},
["Brennende Hitze"] = {
75077,
75083,
76683,
77768,
78136,
82301,
92934,
99125,
99126,
99128,
99129,
99144,
99145,
100459,
100460,
105444,
369006,
401862,
402357,
402370,
402499,
402617,
406307,
406728,
407111,
421639,
1244188,
1244189,
},
["Segen von Bwonsamdi"] = {
75080,
},
["Vol'jins Kriegstrommeln"] = {
75082,
75102,
},
["Boon of Bwonsamdi - Force Cast"] = {
75085,
},
["Forceitem Sambino's Earthbind Totem"] = {
75087,
},
["Modifiziertes Totem der Steinklaue platzieren"] = {
75089,
},
["Modifiziertes Totem der Erdstärke platzieren"] = {
75090,
},
["Modifiziertes Totem der Steinhaut platzieren"] = {
75091,
},
["Climbing Tree Effects"] = {
75092,
},
["Forceitem Sambino's Stoneclaw Totem"] = {
75093,
},
["Forceitem Sambino's Stoneskin Totem"] = {
75094,
},
["Forceitem Sambino's Strength of Earth Totem"] = {
75095,
},
["Donenrgeist beschwören"] = {
75096,
},
["Waltz Right In: Mook Disguise"] = {
75098,
},
["Zalazanes Schild"] = {
75099,
75223,
75497,
},
["Toshe's Vortex"] = {
75104,
},
["Zalazanes Überreste"] = {
75105,
},
["Bwonsamdi beschwören"] = {
75108,
244684,
254160,
254165,
272644,
},
["Toshe's Vortex Trigger"] = {
75109,
},
["RC Car (Blue) Look and Pacify"] = {
75110,
},
["Steuerung für einen blauen Krachbummflitzer"] = {
75111,
},
["Toshes Vortex beschwören"] = {
75112,
},
["Hüpfender Bär"] = {
75119,
},
["Life of the Party: PC - Bubbly"] = {
75122,
},
["Life of the Party: PC - Dance"] = {
75123,
},
["Life of the Party: PC - Hors D'Oeuvres"] = {
75124,
},
["Klingenorkan"] = {
75126,
93372,
93373,
125301,
125310,
125312,
125325,
125327,
166748,
166849,
358496,
358501,
},
["Kill Frostmourne Players"] = {
75127,
},
["Kezan Citizen on Bleachers: Throw Kaja'Cola Can"] = {
75133,
},
["Blauer Aufziehraketenbot"] = {
75134,
},
["Winzige blaue Stoffpuppe"] = {
75135,
},
["Durchscheinendes Portal"] = {
75136,
},
["Wirf-Den-Bären"] = {
75139,
97395,
},
["Traum vom Himmelswall"] = {
75141,
},
["Traum von Tiefenheim"] = {
75142,
},
["Traum vom Hyjal"] = {
75144,
},
["Traum von Ragnaros"] = {
75145,
},
["Traum von Azshara"] = {
75146,
},
["Geist des Tigers"] = {
75147,
},
["Glutseidennetz"] = {
75148,
75247,
},
["Geisterhafter Zauberfaden"] = {
75149,
75255,
},
["Mächtiger geisterhafter Zauberfaden"] = {
75150,
75310,
},
["Magischer Zauberfaden"] = {
75151,
75250,
},
["Mächtiger magischer Zauberfaden"] = {
75152,
75309,
},
["Sporenschuss"] = {
75153,
160064,
160180,
160254,
172728,
173241,
173244,
178696,
178697,
178698,
},
["Erhabener Schneidergroßmeister"] = {
75157,
},
["Blutiges Zerfetzen"] = {
75160,
},
["Eingesprungener Krallenhieb"] = {
75161,
},
["Spirit of the Tiger Aura"] = {
75165,
},
["Spirit of the Tiger Aura (Rider)"] = {
75166,
},
["Geist des Tigers abbrechen"] = {
75167,
},
["Schleier der Matriarchin"] = {
75179,
},
["QZS 3 aufspüren"] = {
75180,
},
["Zen'tabra beschwören"] = {
75181,
142430,
212691,
},
["Force Cast Summon Zen'tabra"] = {
75182,
},
["Glutseidenstoff auftrennen"] = {
75183,
},
["Zen'tabra Cue"] = {
75185,
},
["Force Cast Spirit of the Tiger"] = {
75186,
},
["Tigermatriarchin beschwören"] = {
75187,
},
["Force Cast Summon Tiger Matriarch"] = {
75188,
},
["Wilde Meeresschildkröte einfangen"] = {
75189,
},
["Ping Zen'tabra"] = {
75195,
},
["Force Cast Ping Zen'tabra"] = {
75196,
},
["Zen'tabra Credit"] = {
75197,
},
["Despawn Turtle"] = {
75200,
},
["Flammenbrecher"] = {
75206,
99830,
1253176,
},
["Vashj'ir-Seepferdchen"] = {
75207,
},
["Wappenrockbehälter erschaffen"] = {
75209,
},
["Erunak's Meatstick Visual"] = {
75210,
},
["Controller Summon Zen'tabra Trigger"] = {
75212,
},
["Boss Emote & No Summon Aura"] = {
75213,
},
["Tiki Mask Visual 01"] = {
75214,
75228,
},
["[DND] Travel Transform"] = {
75216,
},
["Erunak's Meatstick Ping"] = {
75217,
},
["Herbeirufung der Flamme"] = {
75218,
75222,
75232,
75233,
93777,
93778,
93779,
},
["Tiki Mask Visual 02"] = {
75219,
75229,
},
["Tiki Mask Visual 03"] = {
75220,
75230,
},
["Increased Mod Detected Range"] = {
75224,
76651,
},
["Herbeirufung des Schattenflamme"] = {
75225,
},
["Love Heart - Generic"] = {
75226,
176795,
281108,
},
["Summon Fireboar"] = {
75227,
},
["Herbeigerufene Schattenflamme"] = {
75235,
},
["Meatstick Transform"] = {
75236,
},
["Schattenflammennova"] = {
75238,
169035,
169036,
203346,
222575,
222576,
410139,
},
["Snuffle Cue"] = {
75239,
},
["Schallendes Stampfen"] = {
75241,
360213,
},
["Felsfaust"] = {
75242,
246035,
263622,
423718,
},
["Phase - Quest Zone-Specific 9 - Emerald Dream"] = {
75243,
},
["Schlitzen"] = {
75244,
126747,
130524,
131978,
132966,
158083,
168383,
168598,
170371,
185497,
186474,
189067,
189263,
260058,
261044,
277575,
290434,
290755,
294183,
298580,
317890,
319686,
337625,
341889,
341931,
352676,
355558,
357082,
357217,
365707,
387238,
392465,
395028,
406765,
428679,
431147,
455148,
1215092,
1217079,
1223617,
1236626,
1239450,
1253926,
1253941,
1253959,
1253964,
1254039,
1255461,
1260819,
1279104,
1323252,
1328940,
1332548,
},
["Brennender Schattenblitz"] = {
75245,
75246,
},
["Todesseidengürtel"] = {
75248,
},
["Todesseidenarmschienen"] = {
75249,
},
["Todesseidenschultern"] = {
75251,
},
["Todesseidenstiefel"] = {
75252,
},
["Todesseidenhandschuhe"] = {
75253,
},
["Todesseidengamaschen"] = {
75254,
},
["Todesseidengugel"] = {
75256,
},
["Todesseidenrobe"] = {
75257,
},
["Geistheilergürtel"] = {
75258,
},
["Geistheilerarmschienen"] = {
75259,
},
["Geistheilerschultern"] = {
75260,
},
["Geistheilerstiefel"] = {
75261,
},
["Geistheilerhandschuhe"] = {
75262,
},
["Geistheilergamaschen"] = {
75263,
},
["Glutseidentasche"] = {
75264,
},
["Andersweltliche Tasche"] = {
75265,
},
["Geistheilergugel"] = {
75266,
},
["Geistheilerrobe"] = {
75267,
},
["Hyjalexpeditionstasche"] = {
75268,
},
["Boshafter Feuerzwirngürtel"] = {
75269,
},
["Boshafte Glutseidenarmschienen"] = {
75270,
},
["Schreddernder Prankenhieb"] = {
75271,
1312026,
},
["Sickerndes Zwielicht"] = {
75274,
75317,
75318,
104534,
104537,
},
["Turtle Timer Aura"] = {
75276,
},
["Turtle Timer Expired"] = {
75277,
},
["Summon Shark"] = {
75278,
},
["Schildkröte angreifen"] = {
75279,
},
["Red Radiation Large"] = {
75280,
},
["Summon Turtle Death Bunny"] = {
75281,
},
["Ride Shark"] = {
75282,
},
["Turtle Blood"] = {
75283,
},
["Summon Vashj'ir Fathom-Stalker (for QGs)"] = {
75284,
},
["Area Remove Phase 3 and Invis 3"] = {
75286,
},
["Schwarze Glutseidenrobe"] = {
75288,
},
["Eleganter Zylinderhut"] = {
75289,
},
["Boshafte Feuerzwirnarmschienen"] = {
75290,
},
["Boshafte Glutseidenschultern"] = {
75291,
},
["Boshafte Feuerzwirnschultern"] = {
75292,
},
["Boshafter Glutseidengürtel"] = {
75293,
},
["Boshafte Feuerzwirnstiefel"] = {
75294,
},
["Boshafte Glutseidenhandschuhe"] = {
75295,
},
["Boshafte Feuerzwirnhandschuhe"] = {
75296,
},
["Boshafte Glutseidenstiefel"] = {
75297,
},
["Gürtel der Tiefen"] = {
75298,
},
["Traumloser Gürtel"] = {
75299,
},
["Bundhose der besänftigten Alpträume"] = {
75300,
},
["Flammenentstiegene Pantalons"] = {
75301,
},
["Boshafte Feuerzwirnhose"] = {
75302,
},
["Boshafte Feuerzwirnrobe"] = {
75303,
},
["Boshafte Feuerzwirngugel"] = {
75304,
},
["Boshafte Glutseidenrobe"] = {
75305,
},
["Boshafte Glutseidengugel"] = {
75306,
},
["Boshafte Glutseidenhose"] = {
75307,
},
["Illusionäre Tasche"] = {
75308,
},
["Tsunami"] = {
75311,
76045,
76560,
76567,
89183,
},
["Tsunami Knockback"] = {
75312,
},
["Ritualgong schlagen"] = {
75313,
},
["Omen Event Credit"] = {
75319,
},
["Valionas Flamme"] = {
75321,
},
["Gellende Hymne"] = {
75322,
75323,
},
["Targeted Remove from Phase 3"] = {
75324,
},
["Two If By Boat: Force Cast from Gossip - Horde"] = {
75325,
},
["Two If By Boat: Force Cast from Gossip - Alliance"] = {
75326,
},
["Stimme der Geister"] = {
75333,
},
["Two If By Boat: Summon Water Explorer"] = {
75335,
},
["Wassersucher"] = {
75337,
},
["Erdstachel"] = {
75339,
76603,
77975,
80117,
89398,
90302,
90625,
94974,
95729,
160165,
160166,
167055,
167056,
169317,
248360,
248361,
270431,
275184,
275188,
275194,
275242,
364023,
375411,
381358,
381360,
381361,
381362,
393458,
394978,
394980,
394981,
394986,
457336,
1261264,
1284020,
},
["Alptraumhafte Düsternis"] = {
75340,
303818,
303819,
303956,
303958,
},
["Toshes Jagdspeer"] = {
75342,
},
["Sambinos Heißluftballon beschwören"] = {
75345,
},
["Heißluftballon aufhitzen"] = {
75346,
},
["Starre Schatten"] = {
75348,
75350,
75351,
},
["Gnaws Tooth"] = {
75352,
},
["Turtle Frag"] = {
75353,
},
["Entsetzliches Heulen"] = {
75355,
84813,
452440,
452441,
452442,
},
["Faustschläge"] = {
75356,
394019,
},
["Two If By Boat: Summon Water Traveler"] = {
75357,
},
["Wasserreiter"] = {
75358,
},
["Gelagerter Brandy"] = {
75359,
},
["Verwegener Schlitzer"] = {
75361,
255614,
},
["Rostiger Degen"] = {
75363,
82595,
},
["Großes Baddaboom"] = {
75364,
},
["Bwonsamdi Bones Dot"] = {
75373,
},
["Bwonsamdi Bones Periodic Fear"] = {
75374,
},
["Turtle Parts 01"] = {
75375,
},
["Turtle Parts 02"] = {
75376,
},
["Bwonsamdis Ansturm"] = {
75377,
},
["Burrow Visual"] = {
75379,
95319,
202496,
},
["Parrrley!"] = {
75380,
},
["Saminbo's Air Balloon Kill Credit"] = {
75386,
},
["Winziger Mondgespinstteppich"] = {
75387,
},
["Rostiger Schnitt"] = {
75388,
},
["Haihappen erschaffen"] = {
75390,
},
["Köder aussetzen"] = {
75393,
76694,
},
["Nagers Köder"] = {
75394,
},
["Verplankt!"] = {
75395,
82599,
},
["Clear Debuffs"] = {
75396,
131998,
},
["Beweglichkeitstraining"] = {
75397,
},
["Blazing Trainer Credit"] = {
75398,
},
["Summon Bloodthirsty Shark"] = {
75399,
},
["Haihappen"] = {
75400,
},
["Force Creator Ping Bunny"] = {
75401,
},
["Master Ping Sack"] = {
75402,
},
["Sack Ping Shark"] = {
75403,
},
["Fall to Death Aura"] = {
75404,
},
["Shark to Sack Aura"] = {
75405,
},
["Sack Ride Shark"] = {
75406,
},
["Shark to Creator Aura"] = {
75407,
},
["Creator Ride Shark"] = {
75408,
},
["Nach links wenden"] = {
75409,
106509,
193392,
259933,
271602,
},
["Nach rechts wenden"] = {
75411,
106512,
193393,
259944,
271601,
1233906,
1239713,
},
["Sammelruf"] = {
75414,
75415,
272774,
272972,
272973,
272974,
273004,
407124,
1216948,
1217093,
},
["Zusammenruf"] = {
75416,
87761,
93954,
165551,
165570,
226071,
240005,
336166,
350831,
433115,
463931,
1224481,
},
["Mounting Check"] = {
75420,
},
["Echo Isles: Unlearned Troll Recruit Taxi"] = {
75421,
},
["Echo Isles: Unlearned Troll Battle Taxi"] = {
75422,
},
["Bwonsamdis Knochen"] = {
75425,
},
["Bones of Bwonsamdi Aura"] = {
75426,
},
["Der Schädelknacker"] = {
75428,
75543,
},
["Spawn Invisibility Aura (QZS 2)"] = {
75433,
},
["See Sen'jin Frog Invis"] = {
75434,
},
["Gebeutelt"] = {
75436,
321859,
},
["Ketten der Trauer"] = {
75437,
75441,
75464,
75539,
82189,
82192,
82196,
95301,
95302,
95311,
95313,
95314,
95315,
},
["Schwarzer Schuss"] = {
75439,
140339,
192398,
1213305,
1213313,
},
["Absteigen"] = {
75443,
98851,
99097,
99442,
1289889,
1289891,
1289937,
1289938,
1289945,
1289946,
},
["Bwonsamdis Stiefel"] = {
75448,
},
["Kersplash"] = {
75449,
},
["Ehrenpunkte +16"] = {
75450,
},
["Force Rope Beam"] = {
75451,
},
["Rope Beam 2"] = {
75452,
},
["Cosmetic - Arcane Force Shield (Blue - large)"] = {
75454,
},
["Item - Chamber of Aspects 25 Melee Trinket"] = {
75455,
},
["Durchbohrendes Zwielicht"] = {
75456,
75458,
},
["Item - Chamber of Aspects 25 Heroic Melee Trinket"] = {
75457,
},
["Eject Visual Only!"] = {
75459,
},
["Summon Jeweled Scarab"] = {
75462,
},
["Käfer gräft sich ein"] = {
75463,
},
["Item - Chamber of Aspects 25 Nuker Trinket"] = {
75465,
},
["Shark Timer Aura"] = {
75467,
},
["Verderbt"] = {
75468,
79773,
79774,
145052,
199198,
232350,
232357,
232358,
232364,
287042,
307274,
307283,
309624,
312640,
315681,
315897,
316232,
318555,
463598,
472941,
473313,
1300808,
},
["Flammenzauberschutz aktiviert"] = {
75470,
},
["Flammenzauberschutz verteidigt"] = {
75471,
},
["Reverse Cast Creator Ride Shark"] = {
75472,
},
["Item - Chamber of Aspects 25 Heroic Nuker Trinket"] = {
75474,
},
["Item - Chamber of Aspects 25 Tank Trinket"] = {
75475,
},
["Dämmerungsschleier"] = {
75476,
75483,
251334,
},
["Schuppige Gewandtheit"] = {
75477,
75480,
},
["Summon Charbringer"] = {
75478,
},
["Spirit Vision Kill Credit"] = {
75479,
},
["Item - Chamber of Aspects 25 Heroic Tank Trinket"] = {
75481,
},
["Summon Spirit of Farseer Gadra"] = {
75482,
},
["Reines Genie"] = {
75487,
},
["Ogerwut"] = {
75488,
},
["Kobra"] = {
75489,
},
["Augen des Zwielichts"] = {
75490,
75495,
},
["Spirit Vision 2"] = {
75492,
},
["Zwielichterneuerung"] = {
75493,
75494,
},
["Ice Spear Visual"] = {
75498,
},
["Shark Bait Timer"] = {
75499,
},
["Shark Timer Expired"] = {
75500,
},
["Summon Shark Bait Turtle"] = {
75501,
},
["Shark Bait Master Notice"] = {
75502,
},
["Wounded Turtle Ping"] = {
75503,
},
["Force Cast Ride Shark"] = {
75504,
},
["Cancel Screen Effect"] = {
75505,
},
["Camera Bind Sight"] = {
75508,
75512,
},
["Zwielichtbesserung"] = {
75509,
},
["Permanent Feign Death (Drowned State)"] = {
75511,
},
["Spawn Invisibility Aura (QZM)"] = {
75513,
},
["See Celebration Invisibility"] = {
75514,
},
["Kamera beschwören"] = {
75516,
},
["Ptah Explosion"] = {
75519,
},
["Zwielichtverderbnis"] = {
75520,
75566,
75569,
76188,
107852,
107864,
373065,
},
["Summon Dustbone Horror"] = {
75521,
},
["Dead Naga Kill Credit"] = {
75522,
},
["Dead Naga Destination Reached"] = {
75523,
},
["Boss Emote"] = {
75524,
82943,
82947,
121254,
122133,
122182,
209873,
216346,
227515,
228996,
250485,
},
["Create Greyscale Hatchling Cover"] = {
75525,
},
["Create Greyscale Hatchling"] = {
75526,
},
["Heimsuchende Berührung"] = {
75527,
},
["Gequälte Seele"] = {
75528,
200502,
200510,
204455,
204456,
208102,
250709,
253628,
},
["Agiler Fokus"] = {
75529,
},
["Klebrige Spinnerei"] = {
75530,
},
["Stolz von Gnomeregan"] = {
75531,
},
["Stolz der Dunkelspeere"] = {
75532,
},
["Listiger Verstand"] = {
75533,
},
["Köder abwerfen"] = {
75535,
},
["I am a Heap of Meat"] = {
75537,
},
["Abyssal Ride Kill Credit"] = {
75538,
},
["Flammenblitz"] = {
75540,
77370,
124028,
124030,
124139,
124140,
124793,
144568,
144570,
150997,
150999,
151000,
162351,
162369,
219202,
246923,
262166,
289357,
376063,
377447,
383224,
383225,
428563,
456772,
},
["Treibsand"] = {
75546,
75547,
75548,
89396,
89648,
136521,
136851,
136860,
136861,
137572,
137698,
137699,
137700,
137756,
137757,
137759,
137760,
137761,
137762,
137763,
137764,
137765,
137800,
137801,
137802,
137803,
137804,
137805,
137806,
192040,
192041,
192042,
192043,
192046,
192047,
192053,
261906,
261909,
261914,
261915,
},
["Bar Fight!: Throw Bottle of Grog - Alliance"] = {
75551,
},
["Bar Fight!: Throw Bottle of Grog - Horde"] = {
75552,
},
["Flammenaufstieg"] = {
75554,
75567,
},
["Lavaschlag"] = {
75556,
155909,
155963,
173514,
173516,
173517,
173518,
173529,
173530,
176332,
176333,
176334,
176335,
176336,
176338,
176345,
176767,
176768,
178176,
178177,
178179,
178180,
280041,
394344,
394346,
394361,
445781,
452252,
454767,
454807,
454808,
454809,
},
["Aszendentenstoß"] = {
75557,
335197,
335215,
335261,
335267,
342957,
},
["Bar Fight!: Throw Turkey Leg - Alliance"] = {
75558,
},
["Bar Fight!: Throw Turkey Leg - Horde"] = {
75559,
},
["Lebensrakete überbringen"] = {
75560,
75635,
},
["Antipiratenbombe"] = {
75561,
},
["Wässrige Kugel werfen"] = {
75564,
},
["Panzer holen"] = {
75570,
},
["Swarming Serpent Trap Credit"] = {
75574,
},
["Swarming Serpent Trap Credit (Final)"] = {
75575,
},
["Force Player to Take Shell Fragment"] = {
75576,
},
["Targeted Remove See Invis 1"] = {
75578,
},
["River Boat: Leaving Area Warning"] = {
75579,
},
["Taunt Visual"] = {
75580,
356328,
},
["Despawn Air Balloon"] = {
75581,
},
["Schmerz hervorrufen"] = {
75590,
76497,
},
["Göttliche Abrechnung"] = {
75591,
75592,
},
["Leitstein zerbrechen"] = {
75594,
},
["Fliegender Frostteppich"] = {
75596,
75597,
},
["Cannons: Water Cannonball"] = {
75598,
},
["Blutrote Mauer"] = {
75599,
},
["Rocket Rescue Faction Check"] = {
75600,
},
["Zwielichtbeschuss"] = {
75601,
107286,
107287,
107439,
107501,
302299,
302300,
302301,
302303,
302305,
343147,
343152,
343153,
1281579,
},
["I am a Big Giant Chain"] = {
75602,
},
["Nemesisstoß"] = {
75603,
75604,
},
["See Tortolla Chain 01"] = {
75605,
},
["See Tortolla Chain 02"] = {
75606,
},
["Forcecast Grip Loss"] = {
75607,
},
["Unterwürfiges Knien"] = {
75608,
},
["Langsamer Zerfall"] = {
75609,
},
["Evolution"] = {
75610,
75697,
136209,
139144,
174069,
174454,
174455,
174456,
174457,
315827,
315829,
454986,
454987,
1306385,
1306386,
1311508,
},
["Zwielichtexplosion"] = {
75611,
77623,
77624,
78950,
84207,
},
["Himmelsdrache"] = {
75613,
},
["Himmelsross"] = {
75614,
},
["Cancel Chain 01 Invisibility"] = {
75615,
},
["Cancel Chain 02 Invisibility"] = {
75616,
},
["Omegahaltung"] = {
75622,
75623,
77106,
},
["Energetisierendes Wachstum"] = {
75624,
89124,
},
["Summon a Twilight Dominator"] = {
75625,
},
["Force Player to Summon Dominator"] = {
75626,
},
["Turbodampfer-Taucherhelm"] = {
75627,
75651,
},
["Summon a Wee Turtle"] = {
75630,
},
["Bar Fight!: Throw Bottle of Grog - Rizzle Brassbolts & Zamek"] = {
75631,
},
["Big Water Bubbles Aura"] = {
75632,
144352,
245506,
},
["Phase 1 Intro Aura"] = {
75633,
},
["Periodic Trigger Phase Aura"] = {
75634,
1214215,
},
["Flug des Smaragdddrachen"] = {
75639,
},
["Summon Corruptor"] = {
75640,
},
["Extreme Cooking"] = {
75643,
},
["Ride Submerge Bunny Seat 2"] = {
75647,
},
["Sandkastentiger reiten"] = {
75648,
},
["Netherdrachenessenz"] = {
75649,
75650,
75653,
75654,
},
["In The Outhouse: Summon Drag Master Miglen - Alliance"] = {
75652,
},
["Summon Shadow Gale Stalker"] = {
75655,
},
["Shadow Gale Trigger"] = {
75656,
},
["Schattenorkan"] = {
75664,
75692,
75694,
449939,
449983,
449985,
450001,
450006,
450021,
450022,
450645,
461513,
462996,
},
["Lebensenergie verzehren"] = {
75665,
75718,
75725,
75818,
79766,
79767,
79768,
80968,
},
["Second Flamegate Entry"] = {
75667,
},
["Luftschlag"] = {
75668,
1303101,
1303105,
1303108,
1303111,
1303115,
1303120,
},
["Aerial Swipe (effect)"] = {
75669,
},
["Find My Tentacle"] = {
75670,
},
["Reverse Cast Creator Ride Tentacle"] = {
75671,
},
["Find My Submerge Bunny"] = {
75672,
},
["Find My Submerge Bunny 2"] = {
75673,
},
["Force Player Ride Submerge Bunny 2"] = {
75674,
},
["Shadow Gale Trigger Run Speed Trigger"] = {
75675,
},
["Wave 0: Intro"] = {
75679,
},
["Summon Naga Assailant"] = {
75680,
},
["Ping Guard"] = {
75682,
216784,
370202,
370210,
370214,
},
["Hochwasser"] = {
75683,
157154,
288675,
409259,
428155,
},
["Pfählender Zug"] = {
75684,
75685,
75686,
79583,
82742,
82745,
92072,
121747,
121754,
},
["Seedling Pod Visual"] = {
75687,
},
["Piratenbrecheisen"] = {
75689,
},
["Create Firelance"] = {
75691,
},
["Bedeckung der Dunkelspeere"] = {
75693,
},
["Wirbelnder Dreizack"] = {
75698,
76619,
},
["Giftsporen"] = {
75702,
269871,
269879,
269894,
320179,
320180,
320182,
324118,
333136,
341993,
342022,
1215628,
1215630,
1215636,
},
["Welle 1"] = {
75703,
401014,
},
["Summon Faceless Corruptor"] = {
75704,
},
["Naga Punch"] = {
75705,
75891,
},
["Nether Beam Periodic"] = {
75706,
},
["In The Outhouse: Summon Rugfizzle - Horde"] = {
75707,
},
["Ride Submerge Bunny Seat 3"] = {
75711,
},
["Zwielichtei beschwören"] = {
75723,
},
["Saat der Zwietracht"] = {
75724,
155219,
155220,
},
["Summon Erunak"] = {
75726,
77963,
},
["Timer - 005.0 Seconds"] = {
75727,
},
["Jousting Forward Attack"] = {
75728,
},
["Flying a Guardian"] = {
75729,
88612,
},
["Notfallraketenpack"] = {
75730,
75991,
},
["Zwielichtevolution"] = {
75732,
},
["Lavageschoss"] = {
75733,
76110,
76128,
76171,
81531,
81561,
87710,
},
["Naga finden"] = {
75734,
},
["Reverse Cast Lava Burst"] = {
75735,
},
["Notausstieg"] = {
75736,
289616,
1221540,
1222883,
1222887,
},
["Summon Rocket Rescue Balloon"] = {
75737,
76107,
},
["Force Player to Summon Rocket Rescue Balloon"] = {
75738,
},
["Megs or Kelsey Bailout"] = {
75742,
},
["Summon Naga Death Bunny"] = {
75743,
},
["Nagaexplosion"] = {
75744,
},
["Underwater Explosion Visual"] = {
75745,
},
["Parachute (Fixed)"] = {
75747,
},
["Force Player Bubble Vehicle"] = {
75750,
},
["Bubble Self - Intro"] = {
75751,
},
["Cancel Rocket Pack Aura"] = {
75752,
},
["Notfallraketenpack Xtrem"] = {
75753,
},
["Notausstieg Extrem"] = {
75754,
},
["Blackout Timer"] = {
75757,
},
["Tote aufwecken"] = {
75759,
84356,
98387,
122344,
},
["[DND] Music"] = {
75760,
75765,
75767,
75782,
1328409,
1328410,
1328415,
1328416,
1328425,
},
["Blasenschlag"] = {
75761,
79765,
114965,
114966,
126923,
220422,
227420,
227434,
256458,
267793,
267806,
304907,
304908,
389257,
389279,
},
["Umbralheilung"] = {
75763,
79467,
},
["Blutblütenblüte"] = {
75768,
},
["Bloodpetal Bloom State"] = {
75770,
},
["Brennende Waffe"] = {
75772,
75773,
},
["Summon Bloodpetal Blossom"] = {
75774,
},
["Bauteile werfen"] = {
75775,
279260,
},
["Dummy Spell for Targeting"] = {
75776,
75794,
},
["Intro Invis"] = {
75777,
},
["[DND] Marker"] = {
75779,
},
["[DND] See Quest Invisibility 1"] = {
75780,
},
["Remove Mount Aura"] = {
75781,
},
["Schwächender Schlag"] = {
75789,
226679,
311019,
},
["Ungezügeltes Wachsen"] = {
75790,
173116,
173132,
182762,
182763,
182764,
210827,
210835,
219248,
266103,
266105,
278515,
338434,
338455,
344783,
390127,
394032,
394033,
404521,
441483,
441487,
},
["Schwacher Körper"] = {
75792,
},
["Summon Bloodpetal Sprout"] = {
75795,
},
["Flying a Guardian [Combat]"] = {
75803,
},
["Jousting Forward Attack [Combat]"] = {
75804,
},
["Kampf beenden"] = {
75805,
355207,
},
["Water Window Break Visual"] = {
75808,
},
["Alptraumschild"] = {
75809,
204511,
},
["Brian's 4.0 Taxi Start Spell"] = {
75812,
},
["Aura der Beschleunigung"] = {
75817,
},
["Cannons: Speedbarge Cannonball"] = {
75819,
},
["Manifested Nightmares"] = {
75820,
},
["Fleischgewordener Alptraum"] = {
75821,
},
["Manifested Nightmare Visual"] = {
75822,
},
["Enforcers Ready"] = {
75824,
},
["Create Naga Scales Cover"] = {
75828,
},
["Create Pristine Naga Scale"] = {
75832,
},
["Frostkanone"] = {
75833,
},
["Initiates Ready"] = {
75834,
},
["Welle 2"] = {
75836,
401015,
},
["Quecksilberrüstung"] = {
75842,
75854,
},
["Malleable Goo Visual"] = {
75845,
},
["Supererhitzte Quecksilberrüstung"] = {
75846,
76015,
},
["Anemonenduftwolke"] = {
75850,
},
["Pirate Ambush Master"] = {
75856,
},
["Alliance Pay It Forward See Inv"] = {
75857,
},
["Piratenüberfall"] = {
75858,
},
["Pirate Accuracy Increasing: Summon River Boat"] = {
75859,
},
["Flusskahn"] = {
75860,
75912,
76003,
76025,
76203,
76204,
},
["Fesselnde Schatten"] = {
75861,
79466,
101116,
},
["Clear Dreams/Nightmares"] = {
75863,
},
["Vine Nature Zone"] = {
75864,
},
["Fireball Trigger"] = {
75865,
},
["Summon Spore"] = {
75866,
},
["Rankengriff"] = {
75867,
89332,
89333,
89334,
282507,
1221105,
1221154,
1221156,
1287797,
1287798,
1300328,
1306206,
1306214,
1311007,
1311017,
1311031,
1311035,
1311075,
1311080,
},
["Extraktion von Anemonenchemikalien"] = {
75868,
},
["Vashj'ir Intro Dazed"] = {
75869,
},
["Kelp Forest Invis Swap 2-3"] = {
75870,
},
["Lodernde Aura"] = {
75885,
75886,
},
["Flammen erwecken"] = {
75888,
375428,
375429,
376922,
384118,
},
["Summon Zin'jatari Scout"] = {
75890,
},
["Summon Taylor [P-5]"] = {
75892,
},
["Summon Erunak [P-5]"] = {
75893,
},
["Summon Soldier 1 [P-5]"] = {
75894,
},
["Summon Soldier 2 [P-5]"] = {
75895,
},
["Summon Soldier 3 [P-5]"] = {
75896,
},
["Summon Soldier 4 [P-5]"] = {
75897,
},
["Summon Soldier 5 [P-5]"] = {
75898,
},
["Summon Soldier 6 [P-5]"] = {
75899,
},
["Enter Fight Phase Aura"] = {
75900,
},
["Phase 5 Aura - Briny Cutter and Honor's Tomb"] = {
75901,
},
["Summon Naga 00"] = {
75904,
},
["Force Creator Summon Naga"] = {
75905,
77878,
},
["XT der Kleine"] = {
75906,
},
["Bogenschlag"] = {
75907,
170565,
222065,
233018,
235916,
},
["Circle the Wagons, Er... Boats: I Am a Rowboat (Head)"] = {
75908,
},
["Circle the Wagons, Er... Boats: I Am a Rowboat (Breath)"] = {
75909,
},
["Circle the Wagons, Er... Boats: Rowboat Sinks"] = {
75910,
},
["Auslöschung"] = {
75911,
132275,
187893,
207256,
212497,
231255,
231257,
254353,
281238,
281327,
318296,
360180,
362319,
364528,
364531,
368962,
368963,
368964,
370133,
370134,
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
["I am a Flaming Boulder"] = {
75916,
},
["Taylor Tag Naga"] = {
75917,
},
["Summon Anemone Fish Guardian"] = {
75918,
},
["Anemonenfischwächter"] = {
75919,
105305,
105329,
},
["Göttliches Eingreifen entfernen"] = {
75920,
},
["Taylor Ping Companions"] = {
75921,
},
["Sengender Stein"] = {
75922,
},
["Ausrichtungsspeicherung"] = {
75925,
},
["Taylor Ping Companions 01"] = {
75927,
},
["Twilight Flames Trigger"] = {
75928,
86194,
},
["Unterwasserrausch"] = {
75929,
},
["Twilight Flames Primer"] = {
75933,
},
["Summon guardian"] = {
75937,
},
["Blut schlucken"] = {
75941,
},
["Voodooillusion"] = {
75942,
},
["Feuer und Flammen"] = {
75946,
196222,
},
["X-53 Reiserakete"] = {
75953,
75973,
},
["Verstrickender Schuss"] = {
75961,
},
["Briny Cutter Invis Self"] = {
75963,
},
["Das volle Programm"] = {
75968,
75969,
},
["Kelp Forest Quest Invisibility Detection Erunak"] = {
75974,
},
["Invis Erunak"] = {
75975,
},
["Circle the Wagons, Er... Boats: Summon River Boat"] = {
75976,
},
["Luftrettung"] = {
75978,
},
["Erwartet Rettung"] = {
75981,
},
["Remove Mount Aura with Rescue"] = {
75982,
},
["Edenwachstum"] = {
75988,
},
["Bubbled"] = {
75989,
133658,
},
["Rocket Rescue Balloon Armed!"] = {
75990,
},
["Erblühen"] = {
75994,
81262,
81269,
90159,
145205,
176160,
220184,
228952,
236129,
236133,
290209,
290210,
290211,
413544,
413545,
413547,
413617,
428398,
429570,
429573,
429575,
1232285,
1246343,
},
["[DND]Talk"] = {
75996,
},
["Pilzsporen"] = {
76001,
80564,
140620,
140621,
173137,
173139,
174539,
174704,
174706,
277536,
277547,
443808,
1271141,
1271145,
1271146,
1271147,
1271149,
},
["Brennendes Metall"] = {
76002,
},
["Erde absorbieren"] = {
76004,
76005,
},
["Cosmetic - Fire Pillar"] = {
76006,
},
["Lavaschwall"] = {
76007,
88536,
93692,
94343,
179192,
179193,
179197,
387950,
},
["Luftlinie"] = {
76011,
},
["Egg Wave"] = {
76012,
},
["Gezackter Steinschild"] = {
76014,
},
["Erunak's Lightning"] = {
76016,
},
["Ulthok Intro Visual State"] = {
76017,
},
["Ulthok Intro Visual Impact"] = {
76018,
},
["Lufttankblasen"] = {
76020,
},
["Ulthok Intro Visual Ceiling Impact"] = {
76021,
},
["Gezackte Steine"] = {
76022,
},
["Transfer Phase 5-6"] = {
76024,
},
["Erschreckendes Brüllen"] = {
76028,
},
["Wasser absorbieren"] = {
76029,
},
["Anemonenchemikalien anwenden"] = {
76033,
},
["Wassererfüllte Klingen"] = {
76036,
},
["Phase 6 Aura - Briny Cutter and Honor's Tomb"] = {
76039,
},
["Re-Breather"] = {
76040,
},
["Summon Oceanic Broadhead"] = {
76042,
},
["Dornenschlitzer"] = {
76044,
},
["Dunkler Spalt"] = {
76047,
76066,
76085,
91371,
91375,
243999,
244003,
244005,
},
["[DND] Lil' XT"] = {
76069,
76071,
76079,
76092,
76096,
76098,
76099,
76114,
76116,
},
["Entfesselter Zyklon"] = {
76080,
76081,
217239,
217276,
217279,
},
["Thunderdrome Event Fail"] = {
76082,
},
["Stop Poking Me"] = {
76091,
},
["Brennende Wunde"] = {
76093,
99399,
99401,
201080,
224602,
346278,
346279,
391189,
391191,
394904,
394906,
397113,
1222970,
},
["Donner absorbieren"] = {
76095,
},
["Forcecast Shark Summon"] = {
76106,
},
["Pirate Ambush Force Cast"] = {
76115,
},
["Cosmetic - Ice Deep Freeze (visual + root and freeze animation)"] = {
76117,
},
["Gieriges Stürmen"] = {
76118,
},
["Trägt einen Bären"] = {
76119,
},
["Bären loswerden"] = {
76120,
},
["Summon Abductor Aura"] = {
76121,
77902,
},
["Summon Abductor"] = {
76122,
77990,
81526,
},
["Force Creator Ride Abductor"] = {
76123,
},
["Find Abductor"] = {
76124,
},
["Reverse Cast Ride"] = {
76125,
79269,
84682,
90326,
90428,
91550,
93647,
232720,
},
["Creator Summon Erunak Rescue 02"] = {
76126,
},
["Summon Erunak Rescue 02"] = {
76127,
},
["Quest Invisibility Detection 1 - Shallow's End"] = {
76129,
},
["See Invis Prevention"] = {
76130,
},
["Treetop Spell Bar Update"] = {
76132,
97400,
},
["Ätzender Schweiß"] = {
76136,
76137,
},
["Gronn Knockback Cosmetic"] = {
76138,
},
["Feuerkraft"] = {
76139,
93245,
},
["Umhüllt"] = {
76140,
84599,
},
["Bär kehrt zurück"] = {
76141,
},
["Erdkraft"] = {
76142,
},
["Niedrige Gesundheit"] = {
76143,
89084,
},
["Irdene Wiederherstellung"] = {
76144,
},
["Windkraft"] = {
76145,
270203,
1239099,
1241004,
1241007,
1241008,
1241009,
},
["Wasserkraft"] = {
76148,
},
["Erfrischender Spritzer"] = {
76149,
},
["Betören"] = {
76151,
168948,
242651,
242653,
},
["Transform Taylor"] = {
76152,
},
["Flammendispersion"] = {
76160,
},
["Pirate Accuracy Increasing: Eject - Jump Charge Dest"] = {
76161,
},
["First Flamegate Entry"] = {
76162,
},
["Schatten von Obsidius"] = {
76164,
},
["Glutschlag"] = {
76165,
76166,
},
["Gereizt"] = {
76167,
},
["Gürtelschnalle aus Schwarzstahl"] = {
76168,
76439,
},
["Hordenkäfig öffnen"] = {
76172,
76734,
},
["Gefaltetes Obsidium"] = {
76178,
},
["Gehärtete Obsidiumarmschienen"] = {
76179,
},
["Gehärtete Obsidiumstulpen"] = {
76180,
},
["Gehärteter Obsidiumgürtel"] = {
76181,
},
["Gehärtete Obsidiumstiefel"] = {
76182,
},
["Vol'jins Totems"] = {
76183,
},
["Alphastrahlen"] = {
76184,
76904,
76907,
76912,
76956,
91205,
},
["99% Schadensverringerung"] = {
76187,
101386,
},
["Dämmeriger Schleier"] = {
76189,
76190,
},
["Twilight Blast Periodic Trigger"] = {
76192,
},
["Summon Personal Dead Naga"] = {
76193,
},
["Loderndes Inferno"] = {
76195,
76217,
92153,
92154,
357179,
357181,
357182,
357183,
405665,
408097,
408201,
},
["Taxi - Vashj'ir - Deepmist -> Silver Tide"] = {
76197,
},
["Taxi - Vashj'ir - Silver Tide -> Smuggler's Hole"] = {
76198,
},
["Furor des Wolfs"] = {
76201,
97498,
97605,
},
["Seismisches Schmettern"] = {
76202,
82264,
424888,
},
["Drachenodem des smaragdgrünen Flammenwirkers"] = {
76205,
},
["Geistbeuger Spielercharakter Fahrzeugaura"] = {
76206,
},
["Summon Ancient Vengeance Right"] = {
76208,
},
["Summon Ancient Vengeance left"] = {
76209,
},
["Summon Emerald Flameweaver"] = {
76212,
},
["Self Stun - 6 seconds"] = {
76216,
},
["Geisterhafte Klaue"] = {
76218,
},
["Short Invis Detection 1"] = {
76219,
},
["Barrierenkanalisierung"] = {
76221,
},
["Mind Control Visual"] = {
76222,
},
["See Invis (Normal)"] = {
76226,
},
["Invis (Normal)"] = {
76227,
},
["Invis (Special)"] = {
76228,
},
["See Invis (Special)"] = {
76229,
},
["Gedankennebel"] = {
76230,
76231,
76234,
181396,
181397,
245094,
245099,
246318,
315677,
},
["Irdener Zorn"] = {
76233,
452514,
452518,
452890,
},
["Fandral Creator Aura"] = {
76237,
},
["Ping Ysera 1"] = {
76238,
},
["Ping Ysera 2"] = {
76239,
},
["Ping Ysera 0"] = {
76240,
},
["Kern zerstören"] = {
76241,
},
["Reanimated Abomination Script"] = {
76244,
},
["Area Restrict Abom"] = {
76245,
},
["Blamplosion"] = {
76248,
},
["Waffenfertigkeiten"] = {
76249,
76290,
76292,
76294,
76296,
76297,
76298,
76299,
76300,
76301,
106902,
202783,
352372,
},
["Rüstungsfertigkeiten"] = {
76250,
76268,
76271,
76272,
76273,
76275,
76276,
76277,
76279,
76282,
106904,
202782,
366522,
},
["Kälte von Eiskrone"] = {
76251,
76253,
76395,
77812,
77813,
194206,
},
["Sprachen"] = {
76252,
79738,
79739,
79740,
79741,
79742,
79743,
79744,
79746,
79747,
79748,
79749,
131701,
143368,
143369,
262438,
262486,
273105,
274743,
292489,
292495,
312766,
312769,
362633,
362634,
443602,
443603,
1238201,
1238202,
},
["Naga Perimeter Alarm Visual (Floor)"] = {
76256,
},
["Gehärtete Obsidiumschultern"] = {
76258,
},
["Gehärtete Obsidiumbeinschützer"] = {
76259,
},
["Gehärteter Obsidiumhelm"] = {
76260,
},
["Gehärtete Obsidiumbrustplatte"] = {
76261,
},
["Rotstahlarmschienen"] = {
76262,
},
["Rotstahlstulpen"] = {
76263,
},
["Rotstahlgürtel"] = {
76264,
},
["Rotstahlstiefel"] = {
76265,
},
["Rotstahlschultern"] = {
76266,
},
["Rotstahlbeinschützer"] = {
76267,
},
["Rotstahlhelm"] = {
76269,
},
["Rotstahlbrustplatte"] = {
76270,
},
["Supply Crate Threat"] = {
76278,
},
["Sturmgeschmiedete Armschienen"] = {
76280,
},
["Sturmgeschmiedete Stulpen"] = {
76281,
},
["Sturmgeschmiedeter Gürtel"] = {
76283,
},
["Dummy Channel"] = {
76284,
145757,
},
["Sturmgeschmiedete Stiefel"] = {
76285,
},
["Sturmgeschmiedete Schultern"] = {
76286,
},
["Sturmgeschmiedete Beinschützer"] = {
76287,
},
["Sturmgeschmiedeter Helm"] = {
76288,
},
["Sturmgeschmiedete Brustplatte"] = {
76289,
},
["Gehärteter Obsidiumschild"] = {
76291,
},
["Sturmgeschmiedeter Schild"] = {
76293,
},
["Mauer aus Stein"] = {
76295,
},
["Summon Azsh'ir Sentry"] = {
76302,
},
["Zwielichtschutz"] = {
76303,
},
["Forcecast Naga Sentry Summon"] = {
76304,
},
["Adarrahs Atem"] = {
76305,
76306,
},
["Magie absorbieren"] = {
76307,
76308,
},
["Totally Generic Dummy"] = {
76309,
},
["Player See Adarrah"] = {
76310,
},
["Summon Firelands Denizen"] = {
76311,
},
["Erdschmettern"] = {
76312,
},
["Player Summon Adarrah"] = {
76313,
},
["Lodernder Zwielichtschild"] = {
76314,
},
["Summon Skywall Denizen"] = {
76315,
},
["Summon Deepholm Denizen"] = {
76316,
},
["Player See Adarrah CAVE"] = {
76317,
},
["See Adarrah CAVE"] = {
76318,
},
["Special Helmet"] = {
76321,
94186,
},
["Summon Cindermaul's Chest"] = {
76322,
},
["Feuerstoß"] = {
76324,
76328,
76336,
107176,
133059,
164783,
164785,
164786,
164787,
267000,
267001,
1268661,
},
["See Samir"] = {
76326,
},
["Verderbte Flamme"] = {
76332,
},
["Samir Saved"] = {
76333,
},
["Cooking - Cosmetic"] = {
76334,
},
["Brennende Verderbnis"] = {
76335,
},
["Force Spiralung"] = {
76337,
},
["Sonnenkugel beschwören"] = {
76338,
80352,
313023,
313028,
},
["Unnachgiebiger Schmerz"] = {
76339,
76341,
},
["Verdrehtes Arkanes"] = {
76340,
79446,
},
["Summon Mack"] = {
76342,
},
["Samir Ping Mack"] = {
76343,
},
["Wasserleck"] = {
76345,
76347,
},
["Mack Ride Samir"] = {
76346,
},
["Samir Drag Mack Rope"] = {
76348,
},
["I am a White Portal"] = {
76349,
},
["Spiralung"] = {
76350,
},
["Segen der Sonne"] = {
76352,
76355,
272785,
},
["Portal zum Meeresschlund"] = {
76353,
},
["Infrared = Infradead: Heat Signature Aura - Beast"] = {
76354,
},
["Infrared = Infradead: Heat Signature Aura - Humanoid (120%)"] = {
76356,
},
["Ram Horn Skull Visual"] = {
76357,
},
["Heliosbrennen"] = {
76359,
},
["Unstable Corruption Growth"] = {
76362,
},
["Welle der Verderbnis"] = {
76363,
270373,
270385,
270386,
270428,
273477,
273480,
275703,
395843,
395846,
395848,
395849,
443222,
},
["Summon Bloodmane's Ram"] = {
76364,
},
["QID 13913 Complete"] = {
76365,
},
["Infrared = Infradead: Heat Signature Aura - Beast (50%)"] = {
76367,
},
["Würgegriff des Obersten Aufsehers Blutmähne"] = {
76368,
},
["Schattenflammenblitz"] = {
76369,
182172,
311622,
420575,
447966,
},
["Verzerrtes Zwielicht"] = {
76370,
76373,
},
["Infrared = Infradead: Heat Signature Aura - Humanoid (175%)"] = {
76371,
},
["Meteor beschwören"] = {
76375,
87694,
87698,
87709,
87807,
},
["Champion helfen"] = {
76376,
},
["Entrails Transform"] = {
76381,
},
["Orca ködern"] = {
76382,
},
["Broiling Lava Aura"] = {
76386,
},
["Quiet the Cannons: Holdfast Cannon Cosmetic Fire"] = {
76387,
},
["Summon Orca"] = {
76390,
},
["Arkanes Schlitzen"] = {
76392,
206641,
211204,
211205,
211209,
211217,
211221,
211424,
211428,
1231222,
1231224,
1235368,
1235408,
1277975,
1277978,
1277979,
1277980,
1277981,
1277982,
},
["Matschgebunden"] = {
76393,
},
["Fluch der Azurgeborenen"] = {
76394,
},
["Orca Ping Bait"] = {
76396,
},
["Player See UNLIT Bonfire"] = {
76398,
},
["Blutroter Ansturm"] = {
76404,
},
["First Flamegate Exit"] = {
76405,
},
["Blutrote Schockwelle"] = {
76409,
},
["Fleischwolf"] = {
76411,
76413,
175665,
175666,
176157,
176158,
198518,
198519,
220966,
220967,
269846,
269848,
453740,
453746,
},
["Meat Grinder Dizzy Trigger"] = {
76414,
},
["Horn des Cenarius"] = {
76421,
},
["Generic Threat"] = {
76422,
},
["Taunkawut"] = {
76423,
},
["Statischer Schlag"] = {
76429,
137162,
172672,
241216,
241229,
},
["Schneide des Enthaupters"] = {
76433,
},
["Kaltgeschmiedeter Dolch"] = {
76434,
},
["Feuergeätzter Dolch"] = {
76435,
},
["Lebenskrafthammer"] = {
76436,
},
["Obsidiumhenker"] = {
76437,
},
["Obsidiumdietrich"] = {
76438,
94574,
},
["Pyriumschildstachel"] = {
76440,
92436,
92437,
},
["Elementiumschildstachel"] = {
76441,
92432,
92433,
},
["Pyriumwaffenkette"] = {
76442,
93448,
},
["Gehärtete Elementiumhalsberge"] = {
76443,
},
["Gehärteter Elementiumgurt"] = {
76444,
},
["Elementiumtodesplatte"] = {
76445,
},
["Elementiumgurt des Schmerzes"] = {
76446,
},
["Leichter Elementiumbrustschutz"] = {
76447,
},
["Leichter Elementiumgürtel"] = {
76448,
},
["Elementiumzauberklinge"] = {
76449,
},
["Elementiumhammer"] = {
76450,
},
["Elementiumstangenaxt"] = {
76451,
},
["Elementiumknochenspalter"] = {
76452,
},
["Elementiumklinge"] = {
76453,
},
["Elementiumerdwächter"] = {
76454,
},
["Elementiumsturmschild"] = {
76455,
},
["Boshafte Pyriumarmschienen"] = {
76456,
},
["Boshafte Pyriumstulpen"] = {
76457,
},
["Boshafter Pyriumgürtel"] = {
76458,
},
["Boshafte Pyriumstiefel"] = {
76459,
},
["Boshafte Pyriumschultern"] = {
76461,
},
["Boshafte Pyriumbeinschützer"] = {
76462,
},
["Boshafter Pyriumhelm"] = {
76463,
},
["Boshafte Pyriumbrustplatte"] = {
76464,
},
["Boshafte Pyriumzierarmschienen"] = {
76465,
},
["Boshafte Pyriumzierstulpen"] = {
76466,
},
["Boshafter Pyriumziergürtel"] = {
76467,
},
["Boshafte Pyriumzierstiefel"] = {
76468,
},
["Boshafte Pyriumzierschultern"] = {
76469,
},
["Boshafte Pyriumzierbeinschützer"] = {
76470,
},
["Boshafter Pyriumzierhelm"] = {
76471,
},
["Boshafte Pyriumzierbrustplatte"] = {
76472,
},
["Obsidiumklingenspeer"] = {
76474,
},
["Create Fang"] = {
76477,
76482,
},
["Rotglühendes Schüreisen"] = {
76478,
},
["Gnomcorder"] = {
76479,
80689,
},
["Player See Adarrah's Chest"] = {
76483,
},
["Wildes Geprügel"] = {
76487,
},
["Unechter Schatz"] = {
76488,
},
["Incinerator Ambush"] = {
76493,
},
["Summon Raider Kerr"] = {
76496,
},
["Kill Master"] = {
76498,
76499,
},
["See Harrison"] = {
76501,
},
["Herzsucherklinge"] = {
76502,
},
["Player See Lit Bonfire"] = {
76503,
},
["Durchstechende Klauen"] = {
76507,
},
["Quest Complete Aura"] = {
76513,
},
["Verwirrende Flammen"] = {
76514,
},
["Ping Samir"] = {
76515,
},
["Hervorbrechendes Feuer"] = {
76517,
},
["Kegelblitz"] = {
76519,
},
["Alphastoß"] = {
76523,
81212,
},
["Schreckliches Wirbeln"] = {
76524,
126907,
126912,
},
["Gahz'rillas Stachel"] = {
76525,
},
["Summon Gahz'rilla Spike Bunny"] = {
76527,
},
["Gahz'rilla Spike Knockback"] = {
76528,
},
["Summon Gahz'rilla Spike Knockback Delayer"] = {
76529,
},
["Gahz'rilla Spike Target Picker"] = {
76530,
},
["Avianas Winde"] = {
76531,
},
["Eiszapfenatem"] = {
76533,
},
["Verzauberten Meeresleckerbissen erschaffen"] = {
76536,
},
["Player See Mack"] = {
76538,
},
["Bombenketten"] = {
76541,
76542,
76543,
76544,
76545,
},
["Invis Conscious Mack"] = {
76548,
},
["Meeresleckerbissen werfen"] = {
76550,
},
["Summon Gahz'rilla Spike Bunny Trigger"] = {
76553,
},
["Drachenschädel platzieren"] = {
76559,
},
["Gravitationsstoß"] = {
76561,
},
["Windwalk Stalker Transform"] = {
76562,
},
["Summon Azsh'ir Raider"] = {
76563,
},
["Eisenerz werfen"] = {
76565,
76566,
96420,
},
["Gahz'rillas Gletscher"] = {
76568,
},
["Summon Naga Reinforcement Ping"] = {
76569,
},
["Summon Naga Reinforcement Aura"] = {
76570,
},
["Kurzer Wurf"] = {
76572,
},
["Blut der Weiterentwickelten"] = {
76574,
76575,
},
["Clear Summoned Ore"] = {
76576,
},
["Segen von Azshara"] = {
76580,
},
["Krebsinnereien"] = {
76581,
},
["In Da Minez"] = {
76585,
76586,
},
["Summon Ravenous Thresher"] = {
76587,
},
["Bodenhämmern"] = {
76593,
93767,
93768,
106807,
106808,
140245,
142640,
144776,
166977,
170905,
176615,
177605,
178623,
180461,
180464,
220395,
220396,
244986,
244987,
265966,
270527,
298531,
298534,
314326,
320028,
320408,
320409,
320530,
320531,
320544,
373637,
377583,
377584,
377586,
394777,
425974,
1215102,
1215103,
1234586,
},
["Portal: Hyjal"] = {
76597,
},
["Portal Effect: Hyjal"] = {
76598,
},
["Leuchtfeuer aktivieren"] = {
76599,
200547,
200556,
229400,
307953,
326598,
326600,
326612,
},
["Disable Beacons"] = {
76600,
246886,
},
["Summon Spinning Trident Bunny"] = {
76602,
},
["Leerenreißen"] = {
76604,
76609,
199598,
426913,
},
["Bunny Ride Vehicle"] = {
76605,
},
["Disable Beacon Beams L"] = {
76606,
},
["Trommeln des Schildkrötengottes"] = {
76607,
},
["Disable Beacon Beams R"] = {
76608,
},
["Meisterschaft: Eiszapfen"] = {
76613,
321684,
},
["Hitzeausstoß"] = {
76617,
357321,
1281873,
1281874,
},
["Azurschlag"] = {
76620,
403601,
403602,
},
["Summon Unstable Corruption"] = {
76623,
},
["Meatstick Rope Beam"] = {
76624,
},
["Summon Unstable Corruptions"] = {
76625,
},
["Verzerrtes Gesicht beschwören"] = {
76626,
76673,
},
["Conjure Twisted Visage Trigger Missile"] = {
76627,
},
["Lavasabber"] = {
76628,
},
["Detect: Quest Invis Default"] = {
76629,
},
["Detect: Quest Invis Zone 1"] = {
76630,
80695,
81299,
83232,
89275,
91067,
92285,
},
["Apply Quest Invis Default"] = {
76631,
78285,
},
["Freeze Solid Missile Visual"] = {
76632,
},
["Apply Quest Invis Zone 1"] = {
76633,
78284,
80694,
80698,
83231,
89274,
90826,
92284,
},
["Seegang"] = {
76634,
76636,
},
["[PH] Teleport: Hyjal"] = {
76637,
},
["[PH] Teleport: Vashj'ir - Alliance"] = {
76638,
},
["[PH] Teleport: Vashj'ir - Horde"] = {
76639,
},
["[PH] Teleport: Vashj'ir - Alliance Port"] = {
76640,
},
["Player See Facedown Mack"] = {
76641,
},
["Grässliche Bisswunde"] = {
76642,
},
["Kugel des Aufstiegs freigeben"] = {
76643,
},
["La-Las Medaillon erschaffen"] = {
76644,
},
["Summon Personal Hot Air Balloon"] = {
76645,
78347,
78352,
},
["Ride Hot Air Balloon"] = {
76646,
95187,
95247,
},
["Goblin Balloon Ride"] = {
76647,
},
["Balloon Kill Credit"] = {
76648,
},
["Aronus Custom Ride"] = {
76649,
},
["Doom's Vigil - Update Zone Auras"] = {
76652,
},
["Ping Jarod"] = {
76653,
},
["Summon Jarod Shadowsong"] = {
76654,
},
["Summon Elementalist Ortell"] = {
76655,
},
["Meisterschaft: Herr der Tiere"] = {
76657,
},
["Heimtückisches Anstürmen"] = {
76664,
},
["Erhabener Schmiedekunstgroßmeister"] = {
76667,
},
["Meisterschaft: Göttliches Bollwerk"] = {
76671,
317907,
},
["Tobias Jump"] = {
76678,
},
["Entwaffnende Flamme"] = {
76679,
},
["Chaosbrand"] = {
76684,
77128,
214907,
},
["Machterfüllendes Zwielicht"] = {
76685,
76692,
76693,
},
["Ping Mountain Horses"] = {
76689,
},
["Forcecast Ping Mountain Horses"] = {
76690,
},
["Reverse Cast Ride Bait"] = {
76695,
76744,
},
["Bind Sight Bait"] = {
76696,
},
["Gnaws Summon Timer"] = {
76697,
},
["Sitting"] = {
76701,
80612,
89279,
},
["Summon Gnaws"] = {
76707,
},
["Haunted: Summon Spirit of Tony Two-Tusk"] = {
76708,
},
["Ping Gnaws' Bait"] = {
76709,
},
["Angekettete Gedanken"] = {
76711,
451761,
},
["Ping Gnaws"] = {
76712,
},
["Ping Gnaws' Bait 01"] = {
76713,
},
["Trügerischer Schlag"] = {
76715,
},
["Finale Salve"] = {
76718,
269313,
269314,
269315,
},
["Wasserdurchtränkt"] = {
76721,
82762,
},
["Opfergabe"] = {
76724,
191151,
259140,
259141,
389152,
1241512,
1241828,
1241829,
},
["Bait Bunny Explosion"] = {
76731,
},
["Kettenfunken"] = {
76732,
},
["Gnaws' Tooth 00"] = {
76736,
},
["Gnaws' Tooth 01"] = {
76738,
},
["Gnaws' Tooth 02"] = {
76739,
},
["Combat Wound Critical"] = {
76740,
},
["Summon Captured Huntress"] = {
76742,
},
["Avianas Licht"] = {
76743,
},
["Observe Gnaws"] = {
76745,
},
["Summon the Dreadshredder"] = {
76746,
},
["Gnaws Kill Credit Teleport See Invis"] = {
76747,
},
["Geflügelte Füße"] = {
76748,
},
["Summon the Steelspark"] = {
76749,
},
["Gnaws' Bloody Mouth"] = {
76750,
},
["With a Little Help...: Rope Ladder A - Cover"] = {
76751,
},
["With a Little Help...: Rope Ladder A"] = {
76752,
},
["Clone Self Aura"] = {
76753,
},
["Script Effect Player Cast Mirror Image"] = {
76754,
79484,
84261,
},
["With a Little Help...: Rope Ladder B - Cover"] = {
76755,
},
["With a Little Help...: Rope Ladder B"] = {
76756,
},
["Haunted: Ribbon of Souls"] = {
76758,
},
["Blaithe rufen"] = {
76759,
},
["See Gnaws' Teeth"] = {
76761,
},
["Käfig von Jägerin Illiona öffnen"] = {
76762,
},
["Flammenleiter"] = {
76766,
76768,
},
["Schreckenssäge"] = {
76771,
76772,
},
["Azjentus Ping 000"] = {
76773,
},
["Azjentus BM Say 000"] = {
76774,
},
["Azjentus Ping 000 (Master)"] = {
76775,
},
["Giftiger Morast"] = {
76776,
77217,
77218,
},
["Azjentus Ping 001"] = {
76777,
},
["Azjentus Ping 001 (Master)"] = {
76778,
},
["Felskracher"] = {
76779,
76782,
},
["Channel Chaos Portal"] = {
76784,
},
["Riss"] = {
76786,
163208,
163209,
163214,
269677,
327770,
364380,
381405,
381440,
381446,
381454,
381597,
381679,
391356,
406484,
},
["Compelling Vision"] = {
76787,
},
["Intensität der Kriegsmaid"] = {
76788,
76789,
},
["Blasenschild"] = {
76790,
76793,
84507,
106563,
106720,
128708,
147333,
147340,
147450,
181372,
196031,
200884,
224717,
242533,
275865,
304217,
382125,
456721,
},
["Light of Aviana's Egg"] = {
76791,
},
["Versteinerte Haut"] = {
76792,
},
["Kette befestigen"] = {
76795,
},
["Compelling Vision Part 02"] = {
76796,
},
["Konzentrierter Geysir"] = {
76797,
76798,
},
["Force Player Ride Player-Bait"] = {
76799,
},
["Ride Player-Bait"] = {
76800,
},
["Zwielichtdrachen rufen"] = {
76802,
},
["Meisterschaft: Fähiger Assassine"] = {
76803,
319473,
},
["Meisterschaft: Main Gauche"] = {
76806,
},
["Dreschen"] = {
76807,
275168,
363388,
376999,
377002,
422683,
},
["Meisterschaft: Scharfrichter"] = {
76808,
},
["Madeninnereien"] = {
76814,
},
["Zwielichtatem"] = {
76817,
78143,
82876,
86819,
90083,
92627,
93544,
104230,
104373,
104374,
104375,
104376,
105858,
110212,
275995,
295681,
296480,
296481,
302363,
307020,
307297,
316588,
1237905,
},
["Force Player Summon Gnaws II"] = {
76818,
},
["Summon Gnaws II"] = {
76819,
},
["Carcass Collection: Wildlife Loot Sparkles"] = {
76821,
},
["Feuerverzauberung"] = {
76822,
},
["Eisverzauberung"] = {
76823,
},
["Von Thisalee hintergangen"] = {
76835,
},
["Ping Player-Bait"] = {
76839,
},
["Ping Gnaws II"] = {
76840,
},
["Gnaws Chomp Periodic"] = {
76842,
},
["Gnaws Chomp"] = {
76844,
},
["Magnetische Anziehung Betäubung"] = {
76848,
},
["Spark Effect"] = {
76850,
},
["Stahlfunken"] = {
76851,
76852,
},
["Ride Bait Bunny"] = {
76853,
},
["Force Player Ride Gnaws II"] = {
76854,
},
["Meisterschaft: Ungezügelte Wut"] = {
76856,
},
["Meisterschaft: Kritisches Blocken"] = {
76857,
},
["Harpunenkanone abfeuern"] = {
76859,
},
["Magnetische Abstoßung"] = {
76860,
76872,
78181,
},
["Fleisch schwächen"] = {
76861,
},
["Thisalee Transform Aura"] = {
76863,
},
["Summon Harpoon Aura Bunny"] = {
76864,
},
["Saat des Chaos"] = {
76865,
76870,
76874,
76888,
},
["Harpoon Aura Bunny Periodic"] = {
76866,
},
["Harpoon Aura"] = {
76867,
},
["Holding Hostage"] = {
76868,
},
["Seelenstab"] = {
76873,
},
["Shadow Dancing Channel"] = {
76877,
},
["Gnaws Chomp Warmup Timer"] = {
76878,
},
["Harpoon to Gnaws"] = {
76882,
},
["Invis Passenger"] = {
76884,
},
["The Mad Magus: Fireball - Cosmetic"] = {
76885,
},
["The Mad Magus: Frostbolt - Cosmetic"] = {
76886,
},
["Gefrierender Strahl"] = {
76889,
77055,
78178,
78179,
},
["Schlangensprung"] = {
76892,
},
["Kolossales Schmettern"] = {
76895,
108126,
164491,
167105,
169587,
175788,
175789,
175791,
175793,
191100,
208086,
225132,
232044,
268348,
316411,
331288,
450406,
450407,
468832,
},
["Blutsteinteleport"] = {
76896,
76897,
78923,
78924,
95274,
},
["Force Backhand"] = {
76898,
},
["Bedrohlicher Stoß"] = {
76901,
144527,
},
["Antimagisches Gefängnis"] = {
76903,
},
["Gnaws II Eject - Clear Auras"] = {
76911,
},
["Summon Mr. P"] = {
76919,
},
["Summon Alice"] = {
76920,
},
["Erz auflösen"] = {
76958,
},
["Wilder Tornado"] = {
76963,
76992,
76993,
},
["Baunzer rufen"] = {
76966,
},
["Baunzer kontrollieren"] = {
76967,
},
["Scavenger Gears"] = {
76973,
},
["Cosmetic - Water Steam Impact"] = {
76974,
},
["The Mad Magus: \"Plucky\" Johnson's Transform"] = {
76988,
},
["The Mad Magus: On Soul Stick"] = {
76990,
},
["Spear Bunny Transform"] = {
76991,
},
["Death Cue"] = {
76994,
},
["Sonic Tear Periodic"] = {
76995,
},
["Gnaws Cancel Periodic"] = {
76996,
},
["Despawn Alice"] = {
76997,
},
["Force Death Cue"] = {
76998,
},
["Schallriss"] = {
76999,
77850,
},
["Gnaws Wrap-Up Aura"] = {
77000,
},
["Seele verschlingen"] = {
77001,
78312,
178963,
202644,
203794,
204257,
208014,
208015,
210042,
210047,
210049,
210050,
219715,
219729,
219740,
219742,
223474,
228532,
228540,
228542,
228556,
231735,
234822,
235985,
240013,
240014,
240019,
247463,
247464,
247465,
247466,
304254,
320342,
320343,
328952,
328953,
328959,
328960,
334884,
336772,
336779,
337754,
348337,
1223423,
1223628,
1238742,
1238743,
1266301,
},
["Release Cue"] = {
77002,
},
["Force Release Cue"] = {
77003,
},
["Gnaws II Kill Credit"] = {
77004,
},
["Gnaws Corpse See Invis"] = {
77005,
},
["Whisper to Big Papa"] = {
77006,
77008,
},
["Elven Device Activation Ping"] = {
77007,
},
["Battlemaiden Controller Bunny Ping"] = {
77009,
},
["Visionen der Kriegsmaid der Naz'jar"] = {
77010,
},
["The Mad Magus: Resurrection"] = {
77011,
},
["Elemental Sprite Aura, Fire"] = {
77012,
},
["See Quest Invis 6, Magic"] = {
77013,
},
["Die Seele von Tirth, dem verrückten Magus"] = {
77014,
96000,
},
["Pyrophorschaber"] = {
77020,
},
["Herrschaft des Chaos"] = {
77023,
77024,
77026,
77030,
77053,
77059,
77060,
77061,
77213,
1237721,
1240126,
},
["Battlemaiden Ability Set 1"] = {
77035,
},
["Battlemaiden Ability Set 2"] = {
77036,
},
["Battlemaiden Ability Set 3"] = {
77037,
},
["Battlemaiden Ability Set 1.5"] = {
77038,
78099,
},
["Battlemaiden Ability Set Master"] = {
77039,
},
["See Harrison Skeleton"] = {
77040,
},
["Marion Wurmschwinge beschwören"] = {
77041,
},
["Sturmkrähengestalt"] = {
77042,
},
["Force Summon Marion"] = {
77043,
},
["Box Vehicle Trigger Aura"] = {
77044,
},
["Box Vehicle Trigger Spell"] = {
77049,
},
["Despawn Passengers"] = {
77050,
143553,
},
["Summon Box"] = {
77052,
},
["See Thisalee in Shrine"] = {
77063,
},
["Tower Beam"] = {
77064,
},
["Unterwassertür"] = {
77070,
},
["Thal'darah Grove Phase Shift"] = {
77078,
},
["Call Blue Steel"] = {
77079,
77301,
},
["Crack the Whip!"] = {
77080,
},
["Underwater Doorway (Small)"] = {
77081,
},
["Schmerzhafte Stasis"] = {
77085,
},
["Mortar Fire"] = {
77091,
},
["Summon Shadowsworn Obstructor N"] = {
77092,
},
["Mortar Fire 2"] = {
77101,
},
["Summon Shadowsworn Obstructor NW"] = {
77115,
},
["Summon Shadowsworn Obstructor SW"] = {
77116,
},
["Omega Stance Grow Stacker"] = {
77117,
},
["Summon Shadowsworn Obstructor SE"] = {
77118,
},
["Omega Stance Grow Effect"] = {
77119,
},
["Summon Shadowsworn Obstructor NE"] = {
77120,
},
["Omega Stance Spider Trigger"] = {
77121,
},
["Omega Stance Spider Area Visual"] = {
77126,
},
["Omega Stance Spider Effect"] = {
77127,
},
["Ritual unterbrechen"] = {
77129,
87026,
87142,
181690,
},
["Geistreinigung"] = {
77130,
173153,
210263,
210266,
262350,
267598,
},
["See Porcelain Prophet"] = {
77132,
},
["Omega Stance Stalker Visual"] = {
77137,
},
["Loramus' Körper beschwören"] = {
77159,
},
["Nimbusblitz"] = {
77160,
292643,
295811,
},
["Undying Pirate Transform Aura"] = {
77192,
},
["Undead Officer Transform Aura"] = {
77193,
},
["Harrison Transform Aura"] = {
77195,
},
["See Pewter Prophet"] = {
77207,
},
["Loramus Ritual Aura"] = {
77211,
},
["Loramus Ritual Eye Beam"] = {
77214,
},
["Meisterschaft: Potente Gebrechen"] = {
77215,
},
["Meisterschaft: Meister der Dämonologie"] = {
77219,
},
["Meisterschaft: Chaotische Energien"] = {
77220,
},
["Meisterschaft: Verstärkte Elemente"] = {
77223,
},
["Rüstungsverhärtung"] = {
77224,
},
["Meisterschaft: Tiefe Heilung"] = {
77226,
},
["Cosmetic - Lightning Storm Cloud 2"] = {
77227,
},
["Camera"] = {
77229,
},
["Rüstung aufstemmen"] = {
77231,
},
["Felswelle"] = {
77234,
167054,
},
["Galak Stormer: Lightning Channeling & Lightning Storm Cloud 2"] = {
77236,
},
["Fliegende Rüstung"] = {
77237,
},
["Geladene Fäuste"] = {
77238,
156759,
156764,
326562,
338638,
338966,
454191,
},
["Flammendes Inferno"] = {
77241,
77262,
391479,
391520,
391544,
391550,
391551,
391552,
391555,
392119,
394415,
394416,
397713,
397718,
405659,
417634,
419330,
419343,
419352,
420866,
420867,
422548,
426994,
426995,
426996,
429557,
429560,
429568,
},
["Quest Complete - The Altar of Storms"] = {
77250,
},
["Zerbrochener Zinn"] = {
77275,
},
["Brennende Sohlen"] = {
77276,
77277,
143570,
143572,
143575,
143576,
306524,
393004,
},
["Hot Spot"] = {
77278,
77279,
77280,
},
["Pewter Pounder Quest Completion"] = {
77281,
},
["See Harrison Final"] = {
77282,
},
["Battlemaiden Vision 1 Kill Credit"] = {
77283,
},
["Battlemaiden Vision 2 Kill Credit"] = {
77284,
},
["Battlemaiden Vision 3 Kill Credit"] = {
77285,
},
["Shadow Cloak Field Aura"] = {
77286,
},
["Return Player to First Vision Point"] = {
77287,
},
["Shadow Cloak Deactivated"] = {
77288,
},
["Transform Bunny Ping - On First Vision"] = {
77289,
},
["Transform Bunny Ping - On Second Vision"] = {
77290,
},
["Transform Bunny Ping - On Third Vision"] = {
77291,
},
["Klinge der Kriegsmaid der Naz'jar"] = {
77292,
},
["Forcecast Summon Battlemaiden, Vision 1"] = {
77293,
},
["Sethrias Junges beschwören"] = {
77294,
},
["Simples Abpausset"] = {
77295,
},
["Create Messy Rubbing"] = {
77296,
},
["Create Torn Rubbing"] = {
77297,
},
["Create Smeared Rubbing"] = {
77298,
},
["Create Smudged Rubbing"] = {
77299,
},
["Scharfschütze, erschieß mich"] = {
77300,
},
["Gefängnis der Hochgeborenen"] = {
77303,
77304,
77305,
77306,
77307,
},
["Summon Aviana's Egg"] = {
77308,
},
["Summon Thisalee to Egg"] = {
77309,
},
["Turtle Parts 00"] = {
77310,
},
["Constriction Totem Aura"] = {
77311,
},
["Summon Dragonkin"] = {
77312,
},
["Totem der Konstriktion verbrennen"] = {
77314,
},
["Summon Druids to Rescue Egg"] = {
77319,
},
["Summon Tamed Bombing Ray Alliance"] = {
77322,
},
["Summon Thunk Rescue"] = {
77324,
},
["Forcecast Ruins Assault Alliance"] = {
77325,
},
["Summon Rendel Rescue"] = {
77326,
},
["Spalthufbrandeisen"] = {
77327,
},
["Kiste verlassen"] = {
77329,
},
["Improvisierte Sprengstoffe"] = {
77330,
},
["Hexasepts Schock-o-Matik"] = {
77332,
},
["Kugelgefängnis"] = {
77335,
77336,
77339,
},
["Bubble Bound Summon Effect"] = {
77337,
},
["Bubble Bound Summon Trigger"] = {
77338,
},
["Bombing Run Finished, Near Side"] = {
77340,
},
["Bubble Bound Instakill"] = {
77341,
},
["Bombing Run Finished, Far Side"] = {
77342,
},
["Forcecast Bombing Run Complete, Near Side"] = {
77343,
},
["Forcecast Bombing Run Complete, Far Side"] = {
77344,
},
["Signalrakete"] = {
77346,
},
["Aquabombe"] = {
77347,
77349,
77350,
77351,
145206,
145208,
189865,
257880,
374332,
374342,
378943,
378949,
},
["Darkness State"] = {
77348,
77458,
},
["Summon Brisket"] = {
77352,
},
["Dragon Transformation"] = {
77355,
77358,
109232,
},
["Phase Shift 4: Ruins of Vashj'ir"] = {
77359,
},
["Ertappt!"] = {
77360,
},
["Portal-Sentry Trigger Aura"] = {
77361,
},
["Luftversorgung"] = {
77362,
},
["Portal-Sentry Validation Aura"] = {
77363,
},
["Untersuchen"] = {
77364,
80451,
138055,
138074,
149096,
154390,
167424,
167430,
167446,
167455,
167456,
167457,
181532,
183626,
187307,
188183,
203396,
210122,
211629,
214263,
215521,
215523,
215525,
215527,
215528,
220521,
220937,
228020,
228933,
228936,
242005,
242370,
242852,
243391,
243657,
244078,
250855,
250856,
250857,
253366,
254961,
254964,
254965,
254969,
256564,
261760,
261856,
272150,
283285,
286512,
287354,
293042,
293057,
301174,
301187,
301196,
305145,
310825,
314470,
314471,
314472,
315056,
315062,
315063,
315877,
316350,
318049,
323998,
324122,
324123,
324515,
324604,
324762,
326164,
326915,
326923,
327321,
330057,
330059,
330099,
330472,
330774,
331103,
331913,
339962,
339985,
342106,
342107,
342113,
342116,
344039,
344050,
347872,
350689,
350708,
350710,
350711,
352672,
355104,
355105,
356277,
357027,
357689,
359092,
359453,
359463,
359623,
360275,
360397,
360398,
360399,
360400,
362434,
363545,
364503,
364546,
366136,
367384,
368022,
370560,
371888,
372291,
372319,
372637,
372812,
373505,
373506,
373507,
373508,
374011,
374894,
381332,
382035,
383989,
384743,
384798,
386618,
386644,
386796,
389418,
395870,
396032,
403462,
403469,
406433,
407514,
408850,
410145,
410189,
410344,
411050,
412632,
412937,
414269,
414276,
425209,
432246,
433617,
434291,
435847,
440479,
443244,
451809,
456209,
456829,
456848,
456852,
459727,
464597,
465561,
469021,
471327,
472790,
473022,
473269,
1213851,
1214928,
1214936,
1224502,
1226498,
1226691,
1226973,
1229291,
1229748,
1229750,
1229753,
1231283,
1231285,
1231286,
1233145,
1233358,
1233359,
1233486,
1233653,
1233864,
1235083,
1235089,
1235090,
1235092,
1235093,
1235094,
1235095,
1240410,
1241194,
1241196,
1241199,
1241200,
1241813,
1244868,
1245378,
1245439,
1245467,
1246358,
1260750,
1264570,
1264617,
1268821,
1269199,
1271450,
1271526,
1271808,
1276908,
1276931,
1280536,
1285657,
1286593,
1286594,
1286595,
1286597,
1286598,
1286600,
1286960,
1286973,
1287656,
1287765,
1287863,
1288527,
1288807,
1289381,
1291907,
1293906,
1294529,
1297364,
1298252,
1303236,
1309816,
1309849,
},
["Gimme Shelter! Kill Credit"] = {
77365,
},
["Segen des Wellensprechers"] = {
77367,
77368,
381946,
},
["Battok Transform"] = {
77369,
},
["Entschlossenheit des Dämonenjägers"] = {
77371,
},
["Loramus' Dämonengriff"] = {
77372,
},
["Wahrsagen"] = {
77375,
86382,
},
["Erunak Vision Teleport"] = {
77376,
},
["Erunak Vision Teleport Return"] = {
77377,
},
["Erunak Vision Aura 01"] = {
77378,
},
["Steinmesser"] = {
77380,
},
["Seele transferieren"] = {
77382,
},
["Defend the Drill: Oil Drilling Rig Visual/Sound Aura Master"] = {
77383,
},
["Ölbohrturm in der Nähe"] = {
77384,
},
["Defend the Drill: Summon Galak Mauler"] = {
77385,
},
["Defend the Drill: Summon Galak Stormer"] = {
77386,
},
["Defend the Drill: Summon Galak Wrangler"] = {
77387,
},
["Demon Loramus Stun"] = {
77388,
},
["Steinwurf"] = {
77389,
163077,
163085,
185980,
191509,
191530,
202772,
202773,
270419,
},
["Ölbohrturm aufstellen"] = {
77390,
},
["Time Left to Pump"] = {
77391,
},
["Glühendes Ei"] = {
77392,
},
["Ultrasicheres Personalabschussgerät"] = {
77393,
},
["Ein Gebet für Aviana"] = {
77394,
},
["Wärmesignatur"] = {
77395,
},
["Rescue Injured Soldier Credit"] = {
77398,
},
["Defend the Drill: Big Gusher"] = {
77401,
},
["See Aviana's Egg in Shrine"] = {
77402,
},
["See Aviana In Shrine"] = {
77403,
},
["Gnomischer SPE-Fallschirm"] = {
77404,
77436,
},
["Loramus' Tod"] = {
77406,
},
["Quest Credit: Leave No Man Behind"] = {
77408,
},
["Niemand wird zurückgelassen"] = {
77412,
199037,
199038,
},
["Scoop Sand"] = {
77414,
},
["Dreck werfen"] = {
77415,
125365,
316072,
319208,
335139,
348018,
1243267,
},
["Dynamitbündel platzieren"] = {
77416,
},
["Verkohlten Granit sammeln"] = {
77420,
},
["See Pollard P2"] = {
77421,
},
["See Pollard Q2"] = {
77423,
},
["Bereit zum Start!"] = {
77424,
},
["Hellfire Effect"] = {
77427,
},
["Summon Erunak at Deepmist"] = {
77429,
},
["Summon Moanah at Deepmist"] = {
77430,
},
["Force Cast Deploy-a-tron"] = {
77431,
},
["Summon Rendel at Deepmist"] = {
77432,
},
["Spelunking Completion"] = {
77433,
},
["Go Blow that Horn: Whrrrl's Lightning"] = {
77435,
},
["Zerstörungsprotokoll"] = {
77437,
},
["Rendel Force Player Summon Totem"] = {
77439,
},
["Summon Totem"] = {
77440,
},
["Strip See Invis"] = {
77444,
103108,
129615,
147215,
},
["See Deepmist Grotto Q3"] = {
77445,
},
["Player Cast See Invis Q3 - ALLIANCE"] = {
77446,
},
["Summon Pollard at Deepmist"] = {
77447,
},
["Player Cast Pollard Summon"] = {
77448,
},
["Lavaeruptionsüberladung"] = {
77451,
285466,
290424,
290427,
},
["Verderbnis des Sargeras"] = {
77452,
77469,
},
["Illusionärer Schwindler beschwören"] = {
77453,
},
["Rockpool Rope Beam Tigger"] = {
77454,
},
["Rockpool Rope Beam R"] = {
77455,
},
["Rockpool Ropes"] = {
77456,
},
["Blendende Lichter"] = {
77457,
196810,
},
["Missile State"] = {
77463,
},
["Besudelt"] = {
77468,
150397,
157448,
179711,
189030,
189031,
189032,
201988,
267944,
274148,
291579,
296544,
311260,
312497,
312499,
312500,
},
["Summon Bloodwash Crate"] = {
77476,
},
["Summon Rockpool Tadpole"] = {
77480,
},
["Summon Rockpool Murloc"] = {
77481,
},
["Meisterschaft: Echo des Lichts"] = {
77485,
},
["Meisterschaft: Wahnsinn"] = {
77486,
},
["Echo des Lichts"] = {
77489,
1252844,
1252850,
1252851,
1252854,
1252855,
1252899,
1252907,
1256319,
1256320,
},
["Nordu Burning Aura"] = {
77490,
},
["Meisterschaft: Rasiermesserscharfe Krallen"] = {
77493,
},
["Meisterschaft: Harmonie"] = {
77495,
},
["Atem von Al'Akir"] = {
77496,
77497,
77498,
},
["Gnaws Death Anim Aura"] = {
77499,
},
["Versteinerndes Starren"] = {
77503,
220963,
},
["Grundig Threat Aura"] = {
77506,
77507,
},
["Eier hinzufügen"] = {
77509,
},
["Widderschenkel hinzufügen"] = {
77510,
},
["Käse hinzufügen"] = {
77511,
},
["Der BRUTZLER"] = {
77512,
},
["Meisterschaft: Blutschild"] = {
77513,
},
["Meisterschaft: Gefrorenes Herz"] = {
77514,
},
["Meisterschaft: Schreckensklinge"] = {
77515,
1250728,
},
["Tollkühner Giftstoff"] = {
77517,
},
["See Hamuul at Shrine of Malorne"] = {
77519,
},
["See Hamuul at Grove of Aessina"] = {
77520,
},
["Force Reaction: Grimtotem Friendly"] = {
77521,
},
["Bloodwash Crate Visual"] = {
77523,
},
["Transform: Lion (Warrior)"] = {
77524,
},
["Transform: Master"] = {
77525,
},
["Waffenkiste der Allianz werfen"] = {
77526,
},
["Erneuerte Leidenschaft!"] = {
77527,
77528,
},
["Burning Grimtotem"] = {
77529,
},
["Truhe des Hordengenerals fallenlassen"] = {
77530,
},
["Camp Aparaje Skybox"] = {
77532,
},
["Blutschild"] = {
77535,
179364,
259620,
262190,
262211,
263217,
265139,
266230,
276540,
277999,
292345,
},
["False Idols: Idol to Bunny"] = {
77542,
},
["The Future of the Rockpool: Quest Launch"] = {
77549,
},
["Forbidding Sea Aura"] = {
77551,
},
["Gebundenen Donner beschwören"] = {
77553,
},
["Nespirah Channel Beam"] = {
77554,
},
["Gebunden"] = {
77555,
151820,
162671,
193585,
274603,
285689,
288790,
312113,
317763,
327797,
469263,
1226440,
1231169,
1238239,
1248669,
1251028,
1312429,
1312464,
1312486,
1312488,
},
["Blutiger Stoß"] = {
77558,
87359,
186729,
262750,
},
["Flaming"] = {
77559,
},
["Abandoned Bloodwash Crate Kill Credit"] = {
77563,
},
["Forcecast Summon Battlemaiden, Vision 2"] = {
77566,
},
["Mal der Magram"] = {
77567,
},
["Entartungen freilassen"] = {
77569,
92703,
92704,
},
["Blutritual"] = {
77573,
80761,
136374,
136376,
158078,
158079,
159722,
159724,
165663,
180486,
187299,
187395,
187410,
202013,
215070,
215073,
215075,
215079,
215083,
215119,
248300,
253221,
254014,
254956,
261922,
265031,
268264,
268265,
274466,
277813,
277814,
279011,
279012,
279886,
},
["Summon Float Vehicle"] = {
77574,
},
["Steinatem"] = {
77576,
93559,
96127,
96134,
156844,
156845,
156852,
163816,
173180,
173181,
174615,
174617,
254843,
270408,
330453,
346866,
374192,
},
["Summon Aessina"] = {
77577,
},
["Save the Sentinel: Captured Feralas Sentinel's Anim & Invis"] = {
77578,
},
["The Brave and the Bold: Captured Freewind Brave's Anim & Invis"] = {
77579,
},
["Amulettritual"] = {
77581,
},
["Save the Sentinel: Captured Feralas Sentinel On Interact"] = {
77583,
},
["The Brave and the Bold: Captured Freewind Brave On Interact"] = {
77584,
},
["Pumpe überlasten"] = {
77585,
},
["Ölexplosion"] = {
77586,
77587,
77588,
},
["Return Player to Second Vision Point"] = {
77590,
},
["Void Infusion Visual"] = {
77591,
77592,
},
["Revitalisiert!"] = {
77593,
},
["Force Player to Summon Aessina"] = {
77594,
},
["Force Player to Summon Float Bunny"] = {
77595,
},
["Tränen des Cenarius"] = {
77597,
},
["Remove Hyjal Burning Phase"] = {
77598,
},
["Taxi to Thal'darah Overlook Validate"] = {
77599,
},
["Taxi to Thal'darah Overlook"] = {
77600,
},
["Entkräftender Schleim"] = {
77602,
77615,
77948,
92910,
},
["Peitschlinge entwurzeln"] = {
77603,
77604,
},
["Dunkles Simulakrum"] = {
77606,
77608,
77616,
94984,
},
["Chaosportal"] = {
77607,
},
["Hallender Klang"] = {
77611,
78168,
},
["Modulation"] = {
77612,
},
["Brennendes Verlangen"] = {
77617,
77625,
},
["Summon Deepseeker Crab"] = {
77621,
},
["Unterdrückungsblitz"] = {
77626,
},
["Feurigen Diener beschwören"] = {
77627,
},
["Jungen Druiden retten"] = {
77628,
},
["Jungen Druiden absetzen"] = {
77629,
},
["Befehl über Thal'darahs Hippogryphen"] = {
77630,
},
["Thal'darahs Hippogryphenpfeife"] = {
77631,
},
["Duarn beschwören"] = {
77632,
},
["Fathom-Lord Zin'jatar Credit"] = {
77633,
},
["Overseer Idra'kess Credit"] = {
77634,
},
["Lady Sira'kess Credit"] = {
77635,
},
["Nuke"] = {
77636,
78187,
84321,
103119,
133259,
325468,
},
["Nuclear Smoke"] = {
77637,
},
["Thal'darahs Hippogryphen beschwören"] = {
77638,
},
["Kvaldir Exectuion Ping"] = {
77641,
},
["Twilight's Hammer Banner"] = {
77642,
},
["Zwielichtfeuer"] = {
77643,
},
["Ping Bunny"] = {
77644,
122816,
407668,
429526,
},
["Teufelsblut"] = {
77645,
80174,
180248,
215284,
431146,
},
["Teuflischer Einfluss"] = {
77647,
84325,
168772,
186204,
190145,
206980,
217905,
217908,
217912,
230294,
233482,
233994,
233995,
234402,
237733,
240368,
240909,
241181,
242973,
1214966,
1290882,
},
["Thal'darahs Hippogryphen reiten"] = {
77648,
},
["Green Braid Channel (Duarn)"] = {
77651,
},
["Hinrichtung"] = {
77654,
83519,
85584,
85685,
85944,
150826,
150833,
150834,
202361,
202364,
205233,
371072,
1283606,
},
["Bombe abwerfen"] = {
77660,
128438,
271439,
282730,
282731,
286616,
286617,
1223207,
},
["Third Flamegate Entry"] = {
77662,
},
["Seil werfen"] = {
77664,
373068,
383055,
398591,
},
["Phase Shift 5: Ruins of Vashj'ir"] = {
77665,
},
["Feuerwirbel"] = {
77666,
77670,
162078,
175371,
361451,
362178,
397207,
397208,
397714,
397715,
397716,
397717,
421469,
421470,
427343,
427344,
427348,
428999,
431777,
432746,
432748,
432750,
443931,
443935,
443936,
443937,
},
["Atemstein"] = {
77671,
},
["Sonarpuls"] = {
77672,
77675,
92526,
92530,
147976,
147979,
},
["Sonar Pulse Summon"] = {
77673,
},
["Sonar Pulse Periodic Trigger"] = {
77674,
},
["Ready Thrown w/ Javelin"] = {
77677,
},
["Imprison Self"] = {
77678,
},
["Sengende Explosion"] = {
77679,
294292,
294548,
294550,
355736,
355737,
355738,
371786,
381292,
383347,
388371,
412560,
419248,
},
["Summon Imprisoned Soldier 000"] = {
77680,
},
["Force Player Summon Imprisoned Soldier 000"] = {
77681,
},
["Tiefensucherkrebs erbeuten"] = {
77684,
},
["Force Player Summon Imprisoned Soldier 001"] = {
77685,
},
["Summon Imprisoned Soldier 001"] = {
77686,
},
["Force Player Summon Imprisoned Soldier 002"] = {
77687,
},
["Summon Imprisoned Soldier 002"] = {
77688,
},
["Lavafontäne"] = {
77689,
77690,
77839,
99335,
99336,
99868,
153494,
153498,
153513,
175259,
213778,
375247,
375251,
388296,
458636,
458638,
1288929,
1288930,
},
["Dummy Spacer Aura - 0.5 Second"] = {
77691,
},
["Force Player Summon Imprisoned Soldier 003"] = {
77696,
},
["Summon Imprisoned Soldier 003"] = {
77697,
},
["Magmaexplosion"] = {
77703,
152598,
382563,
382564,
390974,
392125,
392126,
403578,
403579,
403583,
1228152,
1254719,
},
["Summon Imprisoned Soldier 004"] = {
77704,
},
["Force Player Summon Imprisoned Soldier 004"] = {
77705,
},
["Rescue Balloon Aura"] = {
77706,
},
["Red Bloody Aura"] = {
77707,
},
["Force Player Summon Imprisoned Soldier 005"] = {
77708,
},
["Resonating Clash"] = {
77709,
},
["Summon Imprisoned Soldier 005"] = {
77710,
},
["Summon Imprisoned Soldier 006"] = {
77713,
},
["Force Player Summon Imprisoned Soldier 006"] = {
77714,
},
["Vertigo"] = {
77717,
173586,
},
["Summon Idra'kess Ambusher"] = {
77719,
},
["Schattengespinst"] = {
77721,
90673,
90674,
90678,
186686,
},
["Leerenpeitsche"] = {
77722,
146676,
147110,
201680,
265231,
265264,
265268,
267963,
309698,
309702,
309713,
312690,
1252436,
1252437,
1252438,
1282665,
1287943,
1287944,
1287945,
1287946,
},
["Summon Imprisoned Soldier 007"] = {
77723,
},
["Force Player Summon Imprisoned Soldier 007"] = {
77724,
},
["Summon Child of Tortolla"] = {
77725,
},
["Summon Imprisoned Soldier 008"] = {
77726,
},
["Force Player Summon Imprisoned Soldier 008"] = {
77727,
},
["Summon Imprisoned Soldier 009"] = {
77728,
},
["Force Player to Summon Child of Tortolla"] = {
77729,
},
["Force Player Summon Imprisoned Soldier 009"] = {
77730,
},
["Wasserschwall"] = {
77731,
150025,
150027,
195212,
195217,
196027,
254172,
254173,
254175,
},
["Summon Imprisoned Soldier 010"] = {
77732,
},
["Force Player Summon Imprisoned Soldier 010"] = {
77733,
},
["Summon Imprisoned Soldier 011"] = {
77734,
},
["Force Player Summon Imprisoned Soldier 011"] = {
77735,
},
["Kowabunga!"] = {
77736,
},
["Summon Imprisoned Soldier 012"] = {
77737,
},
["Force Player Summon Imprisoned Soldier 012"] = {
77738,
},
["Summon Imprisoned Soldier 013"] = {
77739,
},
["Force Player Summon Imprisoned Soldier 013"] = {
77740,
},
["Rettungsleuchtfeuer"] = {
77741,
},
["Nemesis Crystal Red Glow Effect"] = {
77742,
},
["Summon Idra'kess Ambusher - 50% Hit"] = {
77750,
},
["Nemesis Crystal Examination"] = {
77753,
},
["Force Player to Examine Nemesis Crystal"] = {
77754,
},
["Lavasog"] = {
77756,
77762,
174928,
},
["Silversand Burrow"] = {
77759,
},
["Anstachelndes Gebrüll"] = {
77761,
77764,
106898,
259168,
441493,
441497,
441498,
},
["Tortollas Panzer"] = {
77770,
77775,
},
["Summon Darnassian Glaive Thrower"] = {
77771,
77772,
},
["Verstohlenheit des Frostmähnenreiters"] = {
77780,
},
["Schallflammen"] = {
77782,
78864,
78945,
},
["Beinah wild"] = {
77783,
},
["Immortal Coil Quest Invisibility Detection 1"] = {
77784,
},
["Remove Turtle Aura"] = {
77785,
},
["Verzehrende Flammen"] = {
77786,
100505,
100506,
126031,
126033,
134394,
134395,
134396,
134981,
134982,
358013,
358017,
358018,
358042,
358070,
},
["Sandstrahlatem"] = {
77788,
77791,
346612,
},
["Marschenfeuer"] = {
77789,
},
["Immmortal Coil See Invisibility Erunak"] = {
77790,
},
["Amberstill Defense Credit"] = {
77792,
},
["Third Flamegate Exit"] = {
77802,
},
["Forcecast: Summon Deepseeker Crab"] = {
77804,
},
["Mastiffhalsband"] = {
77807,
},
["Mastiff Chains"] = {
77809,
},
["Egg Kersplat"] = {
77810,
},
["Second Flamegate Exit"] = {
77815,
},
["Rune der Rückkehr geben"] = {
77819,
},
["Rune der Rückkehr"] = {
77820,
},
["Nach Artefakten graben"] = {
77821,
},
["See Drowning Warriors"] = {
77822,
},
["See Drowning Soldiers"] = {
77823,
},
["Generic Quest Invisibility D 2.0"] = {
77824,
},
["Schattenflammenatem"] = {
77826,
213607,
213608,
216006,
405829,
405830,
406368,
406369,
410223,
410225,
418468,
418469,
420994,
421925,
448564,
448566,
449443,
449494,
1291519,
},
["Cue Fandral to Despawn"] = {
77828,
},
["Trogg Sleep"] = {
77831,
},
["Forcecast Summon Idra'kess Ambusher - Master"] = {
77834,
},
["Horde Pay It Forward See Inv"] = {
77835,
},
["Horde Quest Invisibility Detection 2"] = {
77837,
},
["Undurchdringliche Sphäre"] = {
77841,
},
["Broken Resolve"] = {
77843,
},
["Wagen von Krom'gar beschwören"] = {
77847,
},
["Hoch auf dem Krom'gar-Wagen"] = {
77848,
},
["General Trigger 1 to Vehicle"] = {
77849,
128871,
},
["Grunzer von Krom'gar"] = {
77851,
},
["See Quest Invis 4, Quest"] = {
77852,
77860,
},
["Quest Complete: 25945"] = {
77853,
},
["Cosmetic - Dark Channeling (State Effect, Non-Channeled)"] = {
77854,
},
["Cosmetic - Arcane Channeling (State Effect, Non-Channeled)"] = {
77855,
},
["Those Aren't Masks: Create Merciless Head"] = {
77856,
},
["Nazgrim Transform"] = {
77857,
},
["Immortal Coil Invis Swap 2-3"] = {
77858,
},
["Immortal Coil Quest Invisibility Detection 3"] = {
77859,
},
["See Quest Invis 5"] = {
77861,
85339,
88234,
90342,
90528,
90747,
91952,
92358,
92550,
94445,
95477,
97745,
98540,
102393,
102873,
104083,
104567,
106196,
108914,
109303,
110477,
114897,
127435,
332512,
},
["Cancel See Invis Jorlan"] = {
77862,
},
["Generic Quest Invisibility \"5,\" Dungeon Set 2.0"] = {
77863,
},
["Enter Fight Phase Aura HORDE"] = {
77864,
},
["Summon Nazgrim [P-7]"] = {
77865,
},
["Summon Erunak [P-7]"] = {
77866,
},
["Summon Warrior1 [P-7]"] = {
77867,
},
["Summon Warrior 2 [P-7]"] = {
77868,
},
["Summon Warrior 3 [P-7]"] = {
77869,
},
["Summon Warrior 4 [P-7]"] = {
77870,
},
["Summon Warrior 5 [P-7]"] = {
77871,
},
["Phase 8 Aura - Immortal Coil and Legion's Fate"] = {
77872,
},
["Phase 7 Aura - Immortal Coil and Legion's Fate"] = {
77873,
},
["Immortal Coil Invis Self"] = {
77874,
},
["Nazgrim Ping Companions"] = {
77875,
},
["Nazgrim Tag Naga"] = {
77877,
},
["Summon Naga 01"] = {
77879,
},
["Summon Nespirah Abscess (East)"] = {
77880,
},
["Summon Azsh'ir Scout"] = {
77882,
},
["Nazgrim Ping Companions 01"] = {
77883,
},
["Wasserstrom"] = {
77885,
131948,
131950,
225859,
442095,
442098,
442100,
1272335,
1272336,
1280112,
1282742,
1291261,
},
["Summon Nespirah Abscess (North)"] = {
77886,
},
["Summon Nespirah Abscess (Northeast)"] = {
77887,
},
["Summon Nespirah Abscess (Northwest)"] = {
77888,
},
["Summon Nespirah Abscess (South)"] = {
77890,
},
["Summon Nespirah Abscess (Southeast)"] = {
77891,
},
["Summon Nespirah Abscess (Southwest)"] = {
77892,
},
["Summon Nespirah Abscess (West)"] = {
77893,
},
["Atem von Azshara"] = {
77894,
},
["Bubble and Abscess Summon - Master"] = {
77895,
},
["Remove Impenetrable Sphere Stack"] = {
77897,
},
["Remove Impenetrable Sphere Stack - Forcecast"] = {
77899,
},
["Transfer Phase 7-8"] = {
77903,
},
["Spike Visual"] = {
77904,
83480,
},
["Summon Frozen Tomb"] = {
77906,
},
["Sich selbst durchbohren"] = {
77907,
},
["Freeze Anim (Ready 1H)"] = {
77910,
},
["Red Radiation (Small)"] = {
77911,
},
["Arznei"] = {
77912,
},
["Haken schwingen"] = {
77913,
},
["See Quest Invis 6"] = {
77914,
85817,
90436,
90726,
92275,
94703,
97746,
98541,
102395,
102874,
104134,
105005,
114455,
127436,
132667,
},
["Summon Escape Seahorse (Horde)"] = {
77915,
},
["Kesselwähler"] = {
77916,
},
["Haken abfeuern"] = {
77917,
77941,
},
["Gewittersturm"] = {
77918,
79047,
81562,
83170,
83406,
83414,
83446,
84512,
84616,
105465,
105467,
114927,
118003,
118004,
118005,
118007,
118008,
118040,
118053,
118054,
118055,
118064,
118077,
120562,
136192,
137260,
137261,
137283,
137313,
137966,
138187,
138234,
138299,
139982,
140549,
140551,
140553,
140554,
140555,
140560,
140774,
140775,
140808,
140811,
140819,
163724,
188212,
205467,
205475,
205476,
205520,
213079,
213087,
213088,
213093,
238620,
240171,
240173,
240176,
245137,
276258,
276260,
276262,
302722,
302733,
302734,
302736,
307308,
307311,
308176,
372136,
372138,
372144,
376182,
377760,
377762,
382173,
382174,
392486,
392488,
392572,
396986,
404707,
404708,
404709,
404710,
404712,
404715,
447926,
447927,
447929,
447930,
1296942,
},
["Summon Escape Seahorse (Alliance)"] = {
77920,
},
["Schlitterstoß"] = {
77921,
},
["See Quest Invis 5, D Set 2.0"] = {
77923,
78042,
},
["Rote Flasche werfen"] = {
77925,
77928,
},
["Summon Escape Seahorse (Master)"] = {
77927,
},
["Chain Visual"] = {
77929,
77940,
79025,
79026,
79573,
85851,
178080,
},
["Phase Shift 6: Ruins of Vashj'ir"] = {
77930,
},
["Phase Shift 7: Ruins of Vashj'ir"] = {
77931,
},
["Blaue Flasche werfen"] = {
77932,
77934,
},
["Standarte der Allianz"] = {
77935,
},
["Summon Erunak (Nespirah)"] = {
77936,
},
["Grüne Flasche werfen"] = {
77937,
77938,
},
["Forcecast Summon Erunak (Nespirah)"] = {
77945,
},
["Generic Quest Invisibility \"6,\" Shaman Spirit"] = {
77947,
},
["Standarte der Horde"] = {
77951,
},
["Forcecast Summon Duarn/Erunak"] = {
77958,
},
["Summon Deepseeker Crab II"] = {
77959,
},
["Tranbiss"] = {
77962,
},
["Searing Flame Missile Effect"] = {
77967,
},
["Lavaparasit"] = {
77969,
78019,
78020,
78936,
},
["Landmine scharf machen"] = {
77976,
},
["\"Elfentöter\""] = {
77979,
},
["Temporary Player Invisibility"] = {
77980,
},
["Cancel Temp Invis"] = {
77981,
},
["[DND]Play"] = {
77984,
},
["Put It On: Teleport - Alliance"] = {
77986,
},
["Wachstumskatalysator"] = {
77987,
},
["Put It On: Summon Merciless One in Control of You"] = {
77988,
},
["Artifact Aura"] = {
77989,
},
["Alle Diener freilassen"] = {
77991,
},
["Put It On: Merciless One Controlled You's Mirror Image Aura"] = {
77996,
},
["Creator Summon Erunak Rescue P8"] = {
77997,
},
["[DND] Play"] = {
77999,
78000,
78001,
78002,
78003,
},
["Gnadenloser"] = {
78004,
265006,
},
["Summon Erunak Rescue P8"] = {
78005,
},
["Summon Thunk Rescue P8"] = {
78007,
},
["Put It On: Summon Merciless One Controlled You"] = {
78008,
},
["Summon Rendel Rescue P8"] = {
78009,
},
["Fiasco's Pack"] = {
78012,
},
["Prasselnde Flamme"] = {
78018,
78023,
78272,
78540,
78545,
78554,
78555,
78970,
78971,
78995,
78998,
294865,
294867,
294869,
},
["Put It On: Summon Engineer Hexascrub"] = {
78021,
},
["Put It On: Summon Fiasco Sizzlegrin"] = {
78022,
},
["Roaring Flame Visual"] = {
78024,
},
["Dun Morogh - Unlearned Flight to Ironforge Airfield"] = {
78025,
},
["Sonic Fireball Trigger"] = {
78030,
},
["Force Cast Begin Flight to Airfield"] = {
78035,
},
["See Gurrok P1"] = {
78036,
},
["Cosmetic - Strangulate State"] = {
78037,
},
["See Quest Invis 4 (Quest)"] = {
78041,
},
["See Quest Invis 6, Shaman Spirit"] = {
78044,
},
["See Gurrok Q1"] = {
78045,
},
["Köder"] = {
78047,
81945,
295794,
296017,
300479,
309001,
321826,
377850,
1249626,
},
["Summon Tamed Bombing Ray Horde"] = {
78051,
},
["Clear Infrared Heat Focals"] = {
78052,
},
["Forcecast Ruins Assault Horde"] = {
78053,
},
["Unteroffizier von Krom'gar"] = {
78054,
},
["See Quest Invis 7, Brew of the Month"] = {
78055,
},
["Generic Quest Invisibility \"7,\"  Brew of the Month"] = {
78056,
},
["Spelunking Completion - HORDE"] = {
78063,
},
["Summon Moanah at Deepmist - HORDE"] = {
78065,
},
["Player Cast Gurrok Summon"] = {
78067,
},
["Summon Gurrok at Deepmist"] = {
78070,
},
["Schallatem"] = {
78075,
78098,
78100,
},
["Strip See Invis Gurrok"] = {
78076,
},
["Summon Rendel at Deepmist HORDE"] = {
78077,
},
["See Pollard Q4"] = {
78078,
},
["See Gurrok D2"] = {
78079,
},
["Player Cast See Invis Q3 - HORDE"] = {
78080,
},
["Complete Battle for Gilneas Daily quest"] = {
78081,
78082,
},
["Put It On: Summon Jorlan Trueblade"] = {
78083,
},
["Put It On: Summon Bloodguard Toldrek"] = {
78084,
},
["Put It On: Summon Lieutenant \"Foxy\" Topper"] = {
78085,
},
["Put It On: Summon Sergeant Gertrude"] = {
78086,
},
["Cosmetic - Cower (Upper Body) Anim Kit"] = {
78087,
160138,
217783,
},
["Sonic Breath Summon"] = {
78091,
},
["Absuchen"] = {
78092,
134656,
210986,
292458,
292472,
304887,
319053,
319090,
},
["Magmastrahlen"] = {
78094,
78095,
78124,
78194,
93018,
93022,
125394,
133608,
},
["Parasitäre Infektion"] = {
78097,
78941,
},
["Red Streaks Firework (Do Not Log)"] = {
78102,
},
["Yellow Rose Firework (Do Not Log)"] = {
78103,
},
["Blue Firework (Do Not Log)"] = {
78104,
},
["Green Firework (Do Not Log)"] = {
78105,
},
["Purple Firework (Do Not Log)"] = {
78106,
},
["Teleport to Rut'theran"] = {
78107,
},
["Summon Dark Iron Invader"] = {
78109,
},
["Untargettable"] = {
78111,
},
["Put It On: Teleport - Horde"] = {
78112,
},
["Zwielichtschockwelle"] = {
78113,
79565,
100016,
},
["Zwielichtansturm"] = {
78114,
106401,
107586,
107588,
107589,
107927,
235815,
235846,
},
["Schallfeuerball"] = {
78115,
},
["See Imprisoned Soldiers"] = {
78118,
},
["See Imprisoned Warriors"] = {
78119,
},
["Full Power No Regen"] = {
78120,
},
["Lodernder Schild"] = {
78125,
101484,
},
["Machterfüllende Glut"] = {
78133,
78134,
78135,
},
["Lodernde Rüstung"] = {
78137,
247083,
},
["Zwielichtriss"] = {
78160,
93010,
93017,
93546,
1251033,
1251034,
1251082,
1253649,
1253652,
1253726,
1254427,
1254428,
1272387,
1272395,
1272406,
1272413,
1272421,
1272424,
},
["Schweres primitives Rüstungsset"] = {
78166,
78437,
},
["Cosmetic - Deepholm Lightning Beam Channel Test 00"] = {
78167,
},
["Versengte Beinrüstung"] = {
78169,
78419,
},
["Zwielichtbeinrüstung"] = {
78170,
78420,
},
["Drachenschuppenbeinrüstung"] = {
78171,
78477,
},
["Schmorschuppenbeinrüstung"] = {
78172,
78478,
},
["Drachenkugel"] = {
78173,
78219,
78220,
},
["Emote State Hold Rifle"] = {
78174,
},
["Cosmetic - Deepholm Lightning Beam Channel Test 02"] = {
78182,
},
["Wunde kauterisieren"] = {
78183,
111601,
111632,
166661,
421656,
1290199,
},
["Carve Flesh"] = {
78184,
},
["Force Player Summon Imprisoned Warrior 000"] = {
78185,
},
["Lure Nibbler"] = {
78186,
},
["Summon Imprisoned Warrior 000"] = {
78188,
},
["Cosmetic - Deepholm Lightning Beam Channel Test 04"] = {
78190,
},
["Captured Nibbler"] = {
78191,
},
["Cosmetic - Deepholm Rock"] = {
78193,
},
["Meteor rufen"] = {
78196,
288920,
288921,
288922,
288925,
},
["Brandheiße Rüstung"] = {
78199,
},
["Absoluter Nullpunkt"] = {
78201,
78206,
78208,
78223,
206585,
258660,
334692,
334693,
372456,
372458,
372990,
373004,
375450,
377047,
377048,
377233,
377237,
387838,
387880,
387928,
388008,
396722,
},
["Intro 1 Transform Visual"] = {
78205,
},
["Prasselnder Flammenatem"] = {
78207,
78221,
78353,
78354,
78503,
},
["Meteoreinschlag"] = {
78209,
87701,
99287,
99558,
212380,
},
["Force Player Summon Imprisoned Warrior 001"] = {
78210,
},
["'Rüstung fusionieren' kanalisieren"] = {
78211,
79536,
},
["Summon Imprisoned Warrior 001"] = {
78212,
},
["Roaring Flame Breath Summon"] = {
78213,
},
["Force Player Summon Imprisoned Warrior 002"] = {
78214,
},
["Summon Imprisoned Warrior 002"] = {
78215,
},
["Bubble Effect"] = {
78216,
278614,
},
["Building Speed Trigger"] = {
78217,
},
["Building Speed Effect"] = {
78218,
},
["Krabbenglühen"] = {
78224,
},
["Säurenova"] = {
78225,
460092,
},
["Twilight Birthflame Channeling"] = {
78226,
},
["Roaring Flame Breath Reverse Cast"] = {
78230,
},
["Force Player Summon Imprisoned Warrior 003"] = {
78231,
},
["Summon Imprisoned Warrior 003"] = {
78232,
},
["Summon Imprisoned Warrior 004"] = {
78233,
},
["Summon Imprisoned Warrior 005"] = {
78234,
},
["Summon Imprisoned Warrior 006"] = {
78235,
},
["Summon Imprisoned Warrior 007"] = {
78236,
},
["Summon Imprisoned Warrior 008"] = {
78237,
},
["Summon Imprisoned Warrior 009"] = {
78238,
},
["Summon Imprisoned Warrior 010"] = {
78239,
},
["Summon Imprisoned Warrior 011"] = {
78240,
},
["Summon Imprisoned Warrior 012"] = {
78241,
},
["Summon Imprisoned Warrior 013"] = {
78242,
},
["Zwielichtpräzision"] = {
78243,
},
["Force Player Summon Imprisoned Warrior 004"] = {
78246,
},
["Force Player Summon Imprisoned Warrior 005"] = {
78247,
},
["Force Player Summon Imprisoned Warrior 006"] = {
78248,
},
["Force Player Summon Imprisoned Warrior 007"] = {
78249,
},
["Force Player Summon Imprisoned Warrior 008"] = {
78250,
},
["Force Player Summon Imprisoned Warrior 009"] = {
78251,
},
["Force Player Summon Imprisoned Warrior 010"] = {
78252,
},
["Force Player Summon Imprisoned Warrior 011"] = {
78253,
},
["Force Player Summon Imprisoned Warrior 012"] = {
78254,
},
["Force Player Summon Imprisoned Warrior 013"] = {
78255,
},
["Rosie rufen"] = {
78256,
},
["Rosie kontrollieren"] = {
78257,
},
["Whisper to Large Daddy"] = {
78258,
78259,
},
["Summon Mr. D"] = {
78260,
},
["Return Player to Final Vision Point"] = {
78262,
},
["Phase Shift 3: Que'Dormir Terrace"] = {
78263,
},
["Forcecast Summon Battlemaiden, Vision 3"] = {
78265,
},
["Sira'kess Tide Priestess Orders Credit"] = {
78266,
},
["Fathom-Caller Azrajar Orders Credit"] = {
78267,
},
["Naz'jar Honor Guard Orders Credit"] = {
78268,
},
["Quest Credit: That's Why They Call Them Peons"] = {
78269,
},
["Summon Kvaldir Reckoner"] = {
78270,
},
["Phase Shift 1 Kelp Forest and Holding Pens"] = {
78271,
},
["Creature - Flametongue Weapon Proc"] = {
78275,
},
["Hundetaucherhelm"] = {
78276,
},
["Aal-splosives Gerät beschwören"] = {
78277,
78514,
},
["Aal anlocken"] = {
78278,
78511,
},
["Aalsplosion"] = {
78279,
78516,
},
["Summon Oskar Digsong"] = {
78283,
},
["Schwere Goblinkanone kontrollieren"] = {
78286,
},
["Kreatur beherrschen"] = {
78287,
294156,
},
["Dominate Great Shark - TRIGGERED"] = {
78288,
},
["Force Player Ride Shark"] = {
78289,
},
["Ride Famished Shark"] = {
78290,
},
["Ironforge Bomber Aura"] = {
78291,
},
["Bomben los!"] = {
78292,
132935,
132938,
132939,
132940,
141440,
141441,
176297,
271438,
275545,
275546,
1262561,
},
["Naga fressen"] = {
78296,
},
["In Sicherheit bringen"] = {
78297,
},
["Shark Bait Aura"] = {
78300,
},
["Shark Attack Enabler"] = {
78301,
},
["Iss mich!"] = {
78302,
},
["Eat Naga Spell"] = {
78303,
},
["Kill Credit to Target's Master"] = {
78305,
},
["Legionär von Krom'gar"] = {
78306,
78310,
},
["Quest Check Aura"] = {
78307,
},
["Enable Return Aura"] = {
78308,
},
["Rangordnung von Krom'gars Armee"] = {
78309,
},
["Clear Auras"] = {
78311,
105105,
105288,
105670,
114267,
270706,
271954,
283941,
},
["More Blood for the Depths: Wavespeaker Valoren's Shark Pushback"] = {
78313,
},
["Rider Cheer"] = {
78314,
},
["Durchpeitschen"] = {
78315,
},
["Ausgepeitscht!"] = {
78317,
},
["Transfer Phase 2-1"] = {
78319,
},
["Phase Shift 8: Quel'Dormir Terrace"] = {
78322,
},
["Phase Shift 9: Quel'Dormir Terrace"] = {
78323,
},
["Phase Shift 10: Quel'Dormir Terrace"] = {
78324,
},
["Free Wil'hai: Wil'hai Break Free Check"] = {
78326,
},
["Whipped!"] = {
78327,
},
["Forcecast Phase Shift 9: Quel'Dormir Terrace"] = {
78329,
},
["Forcecast Phase Shift 10: Quel'Dormir Terrace"] = {
78330,
},
["Battlemaiden Final Phase Master"] = {
78332,
},
["Free Wil'hai: Tentacle Horror - Constrict Cover"] = {
78333,
},
["Subdued Kobold Debuff"] = {
78334,
},
["Dispel Subdued Kobold Counter"] = {
78335,
},
["Voodookraft"] = {
78336,
78337,
78338,
258950,
},
["Tentacle Horror: Constrict Ride Vehicle"] = {
78339,
},
["Kriegshorn der Kobolde erklingen lassen"] = {
78341,
},
["Clearing the Defiled: Defile Me Aura"] = {
78342,
},
["Clearing the Defiled: Corruption from Below Beam"] = {
78343,
},
["Clearing the Defiled: Defiled Visual"] = {
78344,
},
["Champion von Krom'gar"] = {
78345,
78346,
},
["Naturgasbombe"] = {
78348,
78349,
},
["See Alliance Spies"] = {
78350,
},
["Alliance Spy Visual"] = {
78351,
},
["Burning Bomber State"] = {
78357,
},
["Clearing the Defiled: Corruption from Below Bolt Visual"] = {
78361,
},
["Zu Tode zerfleischt"] = {
78362,
},
["Feuerbekämpfungsausrüstung"] = {
78363,
},
["Erunaks Totem der Einsperrung"] = {
78365,
},
["Into the Totem: Dummy to Totem on Death"] = {
78366,
},
["Into the Totem: Erunak's Confinement Totem Area Aura - Trigger"] = {
78368,
},
["Verwüster von Krom'gar beschwören"] = {
78374,
},
["Primitives Rüstungsset"] = {
78379,
},
["Primitiver Umhang"] = {
78380,
},
["Mini-Thor"] = {
78381,
},
["Cosmetic - Searing Flame"] = {
78382,
},
["Cosmetic - Searing Flame Missile Effect"] = {
78383,
},
["Searing Flame Visual"] = {
78387,
},
["Tsunamiarmschienen"] = {
78388,
},
["Flugplatzverteidiger zusammentrommeln"] = {
78389,
},
["Versteckter Nibbler."] = {
78392,
},
["Eisenschmiedebanner aufstellen"] = {
78395,
},
["Tsunamigürtel"] = {
78396,
},
["Feuerfestes Netz"] = {
78397,
},
["Düstermalarmschienen"] = {
78398,
},
["Düstermalhandschuhe"] = {
78399,
},
["Windgebundene Armschienen"] = {
78400,
},
["Windgebundene Handschuhe"] = {
78401,
},
["Rasiermessermuschelarmschienen"] = {
78402,
},
["Geschmolzener Wutanfall"] = {
78403,
423396,
423397,
},
["Rasiermessermuschelschultern"] = {
78404,
},
["Umhang aus gehärteten Schuppen"] = {
78405,
},
["Tsunamihandschuhe"] = {
78406,
},
["Düstermalstiefel"] = {
78407,
},
["Windgebundene Stiefel"] = {
78408,
},
["Rasiermessermuschelstiefel"] = {
78409,
},
["Tsunamistiefel"] = {
78410,
},
["Düstermalschultern"] = {
78411,
},
["Windgebundener Gürtel"] = {
78413,
},
["Rasiermessermuschelhandschuhe"] = {
78414,
},
["Tsunamischultern"] = {
78415,
},
["Düstermalgürtel"] = {
78416,
},
["Windgebundene Schultern"] = {
78417,
},
["Rasiermessermuschelgürtel"] = {
78418,
},
["Tsunamibrustschutz"] = {
78423,
},
["Düstermalhelm"] = {
78424,
},
["Windgebundene Gamaschen"] = {
78425,
},
["Rasiermessermuschelhelm"] = {
78426,
},
["Tsunamigamaschen"] = {
78427,
},
["Düstermalbrustschutz"] = {
78428,
},
["Windgebundene Brustrüstung"] = {
78429,
},
["Rasiermessermuschelgamaschen"] = {
78430,
},
["Roaring Flame Breath Fire Periodic"] = {
78431,
},
["Tsunamihelm"] = {
78432,
},
["Düstermalgamaschen"] = {
78433,
},
["Windgebundener Helm"] = {
78434,
},
["Rasiermessermuschelbrustrüstung"] = {
78435,
},
["Schweres primitives Leder"] = {
78436,
},
["Umhang der Bestien"] = {
78438,
},
["Umhang des Krieges"] = {
78439,
},
["Boshafte Wyrmbalgarmschienen"] = {
78444,
},
["Boshafter Wyrmbalggürtel"] = {
78445,
},
["Boshafte Lederarmschienen"] = {
78446,
},
["Boshafte Lederhandschuhe"] = {
78447,
},
["Boshafte Schmorschuppenarmschienen"] = {
78448,
},
["Boshafte Schmorschuppenhandschuhe"] = {
78449,
},
["Boshafte Drachenschuppenarmschienen"] = {
78450,
},
["Boshafte Drachenschuppenschultern"] = {
78451,
},
["Boshafte Wyrmbalghandschuhe"] = {
78452,
},
["Boshafte Wyrmbalgstiefel"] = {
78453,
},
["Boshafte Lederstiefel"] = {
78454,
},
["Boshafte Lederschultern"] = {
78455,
},
["Boshafte Schmorschuppenstiefel"] = {
78456,
},
["Boshafter Schmorschuppengürtel"] = {
78457,
},
["Boshafte Drachenschuppenstiefel"] = {
78458,
},
["Boshafte Drachenschuppenhandschuhe"] = {
78459,
},
["Gürtel des schändlichen Geflüsters"] = {
78461,
},
["Sturmlederschärpe"] = {
78462,
},
["Gerippter Viperngürtel"] = {
78463,
},
["Boshafte Wyrmbalgschultern"] = {
78464,
},
["Lure Stalk Visual"] = {
78466,
},
["Boshafte Wyrmbalgbrustplatte"] = {
78467,
},
["Boshafter Ledergürtel"] = {
78468,
},
["Boshafter Lederhelm"] = {
78469,
},
["Boshafte Schmorschuppenschultern"] = {
78470,
},
["Boshafte Schmorschuppenbeine"] = {
78471,
},
["Boshafter Drachenschuppengürtel"] = {
78473,
},
["Boshafter Drachenschuppenhelm"] = {
78474,
},
["Rasierklingenumhang"] = {
78475,
},
["Zwielichtdrachenschuppenumhang"] = {
78476,
},
["Boshafte Wyrmbalgbeine"] = {
78479,
},
["Boshafter Wyrmbalghelm"] = {
78480,
},
["Boshafte Lederbrustplatte"] = {
78481,
},
["Boshafte Lederbeine"] = {
78482,
},
["Boshafte Schmorschuppenbrustplatte"] = {
78483,
},
["Boshafter Schmorschuppenhelm"] = {
78484,
},
["Boshafte Drachenschuppenbeine"] = {
78485,
},
["Boshafte Drachenschuppenbrustplatte"] = {
78486,
},
["Brustschutz des Naturzorns"] = {
78487,
},
["Brustplatte des Assassinen"] = {
78488,
},
["Zwielichtschuppenbrustschutz"] = {
78489,
},
["Drachentötertunika"] = {
78490,
},
["Welpenruf"] = {
78491,
},
["Eisenhammerbombe"] = {
78499,
},
["Dun Morogh: Unlearned Airfield Taxi"] = {
78510,
},
["Sandvortex"] = {
78515,
79109,
79399,
79441,
79447,
83096,
83097,
93570,
173390,
306516,
306517,
},
["Cliffwalker Post Phase Quest 05"] = {
78517,
},
["Cliffwalker Post Phase Quest 06"] = {
78518,
},
["Wolf beschwören"] = {
78519,
153723,
164384,
164398,
},
["Summon Kvaldir Bonesnapper"] = {
78520,
},
["Forcecast Summon Kvaldir Bonesnapper"] = {
78522,
},
["Into the Totem: Erunak's Confinement Totem Area Aura - Effect"] = {
78523,
},
["Transfer Phase 1-2"] = {
78525,
},
["Schlacht um Gilneas"] = {
78528,
},
["General von Krom'gar"] = {
78529,
},
["Teleport to Sand Vortex"] = {
78531,
},
["... It Will Come: Energy Fountain Visual"] = {
78532,
},
["... It Will Come: Ground Rumble Visual"] = {
78541,
},
["Öl extrahieren"] = {
78547,
},
["... It Will Come: Ground Rift"] = {
78552,
},
["Dunkle Geschosse"] = {
78556,
},
["Futtersuche"] = {
78557,
78558,
149463,
176797,
},
["Extract Oil Effect"] = {
78559,
},
["... It Will Come: Quest Accept Visual"] = {
78571,
},
["Make Transparent"] = {
78572,
93403,
},
["Cliffwalker Fire"] = {
78573,
},
["Feuerspuckerpfeil"] = {
78587,
},
["The Perfect Fuel: Mix Logic"] = {
78598,
},
["Modulation Blind Flame Trigger"] = {
78603,
},
["... It Will Come: Ick'thys Beam Controller"] = {
78604,
},
["... It Will Come: Ick'thys Beam Visual"] = {
78605,
},
["... It Will Come: Ground Rumble Earthquake"] = {
78607,
},
["Cosmetic - Billowing Smoke Cloud (5 sec)"] = {
78608,
},
["Cosmetic - Billowing Smoke Cloud (1 sec)"] = {
78609,
},
["Cosmetic - Burn (1 sec)"] = {
78610,
},
["Seepferdchenlasso"] = {
78612,
},
["Our Aquatic Neigh-bors: Seahorse Transform"] = {
78615,
},
["Our Aquatic Neigh-bors: Thresher Transform"] = {
78616,
},
["Kinder von Todesschwinge"] = {
78619,
78620,
80785,
80787,
},
["Schattenflammenbeschuss"] = {
78621,
},
["Temporary Aura Phase Quest 01"] = {
78626,
},
["Tiefsteinöl"] = {
78627,
78639,
78640,
80486,
},
["Verhaften"] = {
78628,
},
["Sturmzürner"] = {
78630,
267003,
},
["Überholspur"] = {
78631,
78632,
},
["Allseits beliebt"] = {
78634,
78635,
},
["Perp Walk Pulse"] = {
78641,
},
["Credit for Arresting Slaghammer"] = {
78642,
},
["Grimmtotem"] = {
78648,
},
["Garrosh Choke"] = {
78666,
84749,
},
["Ride Garrosh"] = {
78668,
},
["Archäologie"] = {
78670,
88961,
89718,
89719,
89720,
89721,
89722,
110393,
158762,
195127,
278910,
},
["Quest Complete Cliffwalker Finale"] = {
78671,
},
["Ironforge: Unlearned Loch Modan Taxi"] = {
78672,
},
["Hook Snap"] = {
78673,
},
["Sternensog"] = {
78674,
98994,
98995,
99118,
123330,
162627,
164087,
197626,
213797,
292659,
1236640,
1236917,
1264677,
1271222,
},
["Cliffwalker Post Phase Quest 07"] = {
78676,
},
["Knochenhagel"] = {
78679,
78682,
78684,
},
["Dun Morogh - Unlearned Flight to Gol'Bolar Quarry"] = {
78680,
},
["Blue Mini Jouster Effects"] = {
78681,
},
["Blauer Minitjostbussard"] = {
78683,
},
["Goldener Minitjostbussard"] = {
78685,
},
["Gold Mini Jouster Effects"] = {
78686,
},
["Unplug L'ghorek: Water Beam to Ogres"] = {
78688,
},
["Unplug L'ghorek: Water Beam to Tentacle"] = {
78689,
},
["Update Cathedral Auras and Sanctuary"] = {
78690,
},
["Toxic Sludge Visual 1"] = {
78691,
},
["Intro 4 Lift Off Anim Kit"] = {
78692,
},
["The Undershell: Earthquake"] = {
78694,
},
["Rigor Mortis Flag"] = {
78695,
},
["Steuerung aufladen"] = {
78696,
},
["Goblin Zeppelin Engines"] = {
78701,
},
["Geistergestalt"] = {
78703,
78837,
96568,
96642,
180665,
180822,
190917,
199738,
199745,
207886,
267978,
349869,
352446,
352749,
353232,
355708,
355789,
360799,
360907,
},
["Bedrohlicher Schrei"] = {
78710,
81753,
91034,
350922,
},
["L'ghorek: Ascendant Light Beam"] = {
78715,
},
["Communing with the Ancient: L'ghorek's Brain Activity"] = {
78716,
},
["See Quest Invis 8"] = {
78717,
83069,
83071,
85315,
97748,
98989,
102397,
105308,
108701,
108834,
114441,
},
["Generic Quest Invisibility 8"] = {
78718,
},
["Forcecast Spirit Trance"] = {
78720,
},
["Budd Knockback"] = {
78721,
},
["Council Energy Drain"] = {
78725,
},
["Verkleidung des Gnadenlosen"] = {
78729,
},
["Intro 5A Start Fight Proc"] = {
78730,
},
["Spawn Picker"] = {
78731,
},
["Wirbelwasser"] = {
78732,
1291223,
1291224,
1291495,
1291496,
1291507,
1293110,
1293111,
1293112,
1293113,
},
["Aktiviert"] = {
78740,
78741,
165430,
216047,
266232,
266233,
266234,
266235,
1247313,
1250415,
1250843,
1263098,
1265393,
1294732,
},
["Blasenstrahl"] = {
78742,
78743,
78744,
93500,
93501,
96996,
96997,
101683,
101684,
106717,
106718,
446222,
1261775,
},
["Controller Recharge Periodic Trigger"] = {
78745,
},
["Herunterfahren"] = {
78746,
208370,
208371,
},
["Hand von Azshara"] = {
78747,
78748,
},
["Intro 2 Stalker Transform"] = {
78750,
},
["Intro 3 Shrink Aura"] = {
78753,
},
["Tentacle Slam 01"] = {
78758,
},
["Runestones of Binding: Candidate Beam"] = {
78766,
},
["Runestones of Binding: Compelled Elemental Beam"] = {
78767,
},
["Runestones of Binding: Elemental Summoning In"] = {
78768,
},
["Ascend No More!: Ancient Conduit Bunny Explosion"] = {
78771,
},
["Runestones of Binding: Compelled Elemental Transform 1"] = {
78774,
},
["Cosmetic - Fire Force Shield (Blue)"] = {
78775,
},
["Mysteriöser Trank"] = {
78778,
80487,
},
["Toxic Sludge Visual 2"] = {
78779,
},
["Ping Soldiers (Jump Off Ship)"] = {
78782,
},
["Toxic Sludge Visual 3"] = {
78783,
},
["Summon King Varian Wrynn"] = {
78786,
78794,
},
["Summon Zep 1"] = {
78787,
},
["King Wrynn Response Trigger"] = {
78803,
78804,
78805,
},
["Zeppelin Formation Seat 7"] = {
78806,
},
["Schwelen"] = {
78810,
101089,
101092,
101093,
148430,
148468,
186505,
186510,
210238,
234110,
234111,
251445,
254384,
},
["Butterblumes Handgranate"] = {
78811,
79059,
},
["Summon Zep 2"] = {
78818,
},
["Summon Zep 3"] = {
78819,
},
["Summon Zep 4"] = {
78820,
},
["Torpedo"] = {
78825,
94827,
95659,
287202,
},
["Summon Naga"] = {
78829,
},
["Schwallerbrechen"] = {
78830,
},
["Cancel Wrynn Aura"] = {
78833,
},
["Elementiumstachelschild"] = {
78835,
78859,
94660,
},
["Enohars explosiver Pfeil"] = {
78838,
},
["Dunkles Schlachten"] = {
78839,
},
["Dark Slaughter Timer"] = {
78840,
},
["Large Air Fleet FX"] = {
78843,
},
["Small Air Fleet FX - Left"] = {
78844,
},
["Summon Drowned Gilnean Spirit (Male)"] = {
78847,
},
["Summon Drowned Gilnean Spirit (Female)"] = {
78848,
},
["Summon Drowned Gilnean Spirit (Master)"] = {
78849,
},
["Ascend No More!: Channel to Twilight Candidate Flavor"] = {
78850,
},
["Erstickende Sande"] = {
78851,
},
["Streitross aus Sturmwind rufen"] = {
78852,
},
["Drowned Gilnean Spirit Flight"] = {
78853,
},
["Force Stormwind Charger"] = {
78854,
},
["Flaggenträger von Sturmwind"] = {
78855,
240406,
},
["Strickleiter"] = {
78856,
137626,
150850,
182883,
182889,
182890,
182891,
182892,
183711,
265903,
269225,
273849,
277196,
278048,
281151,
284680,
286327,
287427,
288444,
289784,
317555,
},
["Rope Ladder Forcecast"] = {
78857,
137627,
},
["Irradiated Technician State"] = {
78858,
},
["Small Air Fleet FX - Right"] = {
78860,
},
["Twilight Pulse Periodic"] = {
78861,
92957,
},
["Zwielichtpuls"] = {
78862,
92958,
},
["Abyssal Breach Event Phase 10 - Alliance"] = {
78863,
},
["Garrosh Airship FX"] = {
78865,
},
["Transmutieren: Lebende Elemente"] = {
78866,
},
["Goggles on Forehead State"] = {
78874,
},
["Eingesprungenes Spalten"] = {
78894,
83622,
90905,
96437,
132247,
208192,
},
["Frosterfüllt"] = {
78895,
409196,
409198,
410674,
},
["Feuergetränkt"] = {
78896,
},
["Zu Laut!"] = {
78897,
},
["Devastation Trigger"] = {
78898,
},
["Gus' Erste-Hilfe-Koffer"] = {
78899,
},
["Cosmetic - Worshipping Anim Kit"] = {
78900,
},
["Heilung des Goblinsanitäters"] = {
78901,
78929,
},
["Scorched Earth Effect"] = {
78902,
},
["Spinning Out of Control State"] = {
78905,
},
["Goblinsanitäter"] = {
78906,
},
["Break Spell Focus"] = {
78909,
},
["Air Fleet Veers Off"] = {
78911,
},
["Sanfte Berührung des Goblinsanitäters"] = {
78920,
},
["Goblinsanitäter beschwören"] = {
78922,
},
["Suckerpunch"] = {
78925,
},
["Horatio's Sunglasses"] = {
78935,
},
["Infektiöses Erbrochenes"] = {
78937,
},
["Elementiumbollwerk"] = {
78939,
196153,
1228492,
1230226,
1230277,
1230278,
1230293,
1230311,
1230615,
},
["Ascend No More!: Twilight Candidate Transform into Ascendant"] = {
78942,
},
["Teleport (Alliance Sub)"] = {
78947,
},
["Teleport (Horde Sub)"] = {
78948,
},
["Twilight Extermination: Attuned Runestone of Binding - Summon Possessed Torrent"] = {
78952,
},
["Cosmetic - Twilight Breath"] = {
78954,
},
["Strom"] = {
78955,
124935,
195525,
197805,
198495,
200072,
201991,
201992,
220390,
220391,
220394,
228514,
267096,
267101,
267105,
267110,
267111,
267112,
275848,
275849,
275970,
275976,
275978,
368452,
368453,
1264307,
},
["Zu L'ghorek zurückkehren!"] = {
78956,
},
["Resonating Clash Air Clear"] = {
78958,
},
["Cosmetic - Combat Attack 1H (Thrust)"] = {
78959,
},
["Wound Impact"] = {
78960,
},
["Wound Impact Critical"] = {
78961,
},
["Goblin Nurse Healing Spell"] = {
78962,
},
["Goblin Nurse Healing Aura"] = {
78963,
},
["Zarte Berührung"] = {
78965,
},
["Roaring Flame Reverse Cast"] = {
78967,
},
["Wässrige Verdammnis"] = {
78968,
79019,
1241853,
},
["Building Speed"] = {
78969,
},
["Feeling Crabby?: Create Canal Crab Cover"] = {
78974,
},
["Feeling Crabby?: Create Canal Crab"] = {
78975,
},
["Twilight Extermination: Twilight Devotee to Ascendant Missile"] = {
78977,
},
["Besudelte Balgtasche"] = {
78978,
},
["Zerstoßenes Nachtpirscherbein"] = {
78979,
},
["Kreischerhirnpaste"] = {
78980,
},
["Dämonische Vermengung"] = {
78981,
78983,
},
["Dämonisches Gefäß"] = {
78982,
78984,
},
["Marls Trance unterbechen"] = {
78985,
},
["Marls Schild"] = {
78986,
},
["Konzentration"] = {
78993,
98229,
98256,
106641,
106642,
106643,
106644,
110071,
110072,
110076,
110077,
235777,
343160,
343170,
343173,
384374,
384379,
1264997,
1265675,
1265676,
1265677,
1265678,
1265679,
1265680,
1265681,
1265682,
},
["Cosmetic - Neptulon Summon"] = {
78997,
},
["Seismischer Splitter"] = {
79002,
79009,
79015,
79021,
86856,
86858,
86860,
86862,
86863,
},
["Abyssal Breach Event Phase 20 - Alliance"] = {
79003,
},
["Empfindliche Stelle"] = {
79010,
79011,
},
["Beschleunigte Erholung"] = {
79012,
},
["Seismic Shard Targeting"] = {
79013,
80511,
},
["Seismic Shard Charge"] = {
79014,
},
["Austrocknen"] = {
79020,
388300,
},
["Sicherheitsvorkehrung: Einäscherung"] = {
79023,
79035,
},
["Trampolinspringen"] = {
79024,
79040,
79043,
79044,
79046,
},
["Phase - Quest Zone-Specific 21"] = {
79041,
},
["Abgestimmter Runenstein der Bindung"] = {
79045,
},
["Wavespeaker Post Vision 1 Trigger"] = {
79048,
},
["The Amulet of Grol: Summon Grol"] = {
79049,
},
["Energieschild"] = {
79050,
82858,
133154,
260371,
260506,
262412,
296571,
300011,
466299,
1236134,
1236278,
1236993,
1241241,
},
["Player Summon Naga Aura"] = {
79051,
81375,
},
["Player Summon Naga"] = {
79053,
},
["Sense Demons Visual"] = {
79083,
},
["Entfesselte Energie"] = {
79084,
180908,
180909,
181825,
189276,
285420,
307818,
},
["Erdsplitter"] = {
79088,
81563,
84931,
84934,
84935,
84945,
151124,
151125,
151135,
151139,
159079,
159080,
377619,
390982,
397334,
},
["Zorn von Neptulon"] = {
79091,
},
["Ruhlose Klingen"] = {
79096,
},
["Dunkles Wispern"] = {
79103,
93621,
},
["Harsche See"] = {
79111,
},
["Uralte Dunkelheit"] = {
79113,
79115,
},
["Landstreicherstecken"] = {
79116,
145536,
},
["Valorens Totem des Schrumpfens"] = {
79127,
},
["Schrumpferei"] = {
79129,
},
["Vergiftende Wunden"] = {
79134,
},
["Free Wil'hai: Shrinkage Beam"] = {
79139,
},
["Vendetta"] = {
79140,
256495,
},
["Cosmetic - Abyssal Summoning (Caster)"] = {
79142,
},
["Hobokarren"] = {
79143,
},
["Cosmetic - Abyssal Summoning (Target)"] = {
79144,
},
["Cosmetic - Abyssal Summoning (Summon)"] = {
79145,
},
["Ewiger Abgrund"] = {
79149,
},
["Permanent Feign Death"] = {
79153,
80661,
84386,
103750,
115163,
243564,
},
["Verderbter Körper"] = {
79155,
},
["Royal Guard - Attention Stance"] = {
79157,
},
["Cosmetic - Carry Rifle at attention"] = {
79158,
},
["Remove Frost Nova"] = {
79159,
},
["Bummstiefel"] = {
79160,
79161,
79162,
79167,
},
["Boom Boots Bunny Aura"] = {
79163,
},
["Ping Taylor"] = {
79164,
},
["Boom Boots Bunny Scale"] = {
79166,
},
["Aggro Hobo"] = {
79168,
},
["Summon Ragamuffin Looter"] = {
79169,
79170,
79171,
79172,
79173,
},
["Sand sprühen"] = {
79174,
},
["Schlagen & Hacken"] = {
79175,
79176,
133056,
133057,
},
["Hobo Information"] = {
79177,
79178,
79179,
79181,
79182,
79183,
79184,
},
["Death Cue Start"] = {
79180,
},
["Cue Thisalee String ID Change"] = {
79185,
},
["Release Cue Start"] = {
79186,
},
["Mehrfachschattenschuss"] = {
79187,
},
["Quest Complete: The Spirits of Golakka Hot Springs"] = {
79188,
},
["Shroud of Shadows"] = {
79192,
},
["Summon Follower"] = {
79193,
79196,
79199,
79200,
79201,
},
["Ruf der Bruderschaft"] = {
79202,
},
["Ausgeräuchert"] = {
79203,
},
["Auf die Plattform hinunterspringen"] = {
79205,
},
["Gunst des Geistwandlers"] = {
79206,
412180,
441615,
441617,
441619,
441620,
},
["Radiation Bomb State"] = {
79212,
},
["Erschütternder Spritzer"] = {
79223,
},
["Segen von Sira'kess"] = {
79226,
},
["Op: Gnomeregan Recap Credit"] = {
79227,
},
["Neptulon's Roar"] = {
79228,
},
["Detect Quest Invis 1"] = {
79229,
},
["Submarine Ship Phase Group"] = {
79230,
},
["Phase Shift 16: The Verne"] = {
79231,
},
["Hymne von Sira'kess"] = {
79232,
},
["Large Flame"] = {
79235,
},
["Kleine Flamme"] = {
79236,
},
["Boarding Sub Kill Credit"] = {
79237,
83107,
},
["Sub Cavern Kill Credit"] = {
79238,
83106,
},
["Move Alliance Occupants to Land"] = {
79239,
},
["Forcecast Move Alliance Occupants to Land"] = {
79240,
},
["Move Horde Occupants to Land"] = {
79241,
},
["Forcecast Move Horde Occupants to Land"] = {
79242,
},
["Flakbeschuss"] = {
79247,
87985,
94069,
133711,
184420,
184427,
186304,
},
["Player Search"] = {
79248,
},
["Sandbag Visual [DND]"] = {
79252,
},
["Stolen Explosives State"] = {
79253,
},
["Lous Haus beschwören"] = {
79262,
},
["Summon Glubtok"] = {
79263,
79762,
},
["Summon Shadowy Figure"] = {
79265,
79551,
79552,
167449,
},
["Flak Barrage Impact"] = {
79266,
},
["Summon Frozen Naga Vehicle"] = {
79267,
},
["Ping Naga"] = {
79271,
},
["Naga Ice Shatter"] = {
79272,
81037,
},
["Despawn Jangolode Actors"] = {
79273,
},
["Force Despawn Jangolode Actors"] = {
79274,
},
["Quest Credit: Jangolode Event"] = {
79275,
},
["Crawfish Creole: Create Muddy Crawfish Cover"] = {
79276,
},
["Crawfish Creole: Create Muddy Crawfish"] = {
79277,
},
["General Trigger 1: Figure"] = {
79278,
79279,
},
["General Trigger 2: Figure"] = {
79281,
79283,
},
["General Trigger 3: Figure"] = {
79284,
79285,
},
["General Trigger 4: Figure"] = {
79287,
79288,
},
["General Trigger 1: Glubtok"] = {
79290,
79291,
},
["General Trigger 2: Glubtok"] = {
79292,
79293,
},
["General Trigger 3: Glubtok"] = {
79294,
79295,
},
["General Trigger 4: Glubtok"] = {
79297,
79298,
},
["General Trigger 5: Glubtok"] = {
79299,
79300,
},
["Herrschaft"] = {
79318,
94211,
95900,
319231,
359072,
359076,
359515,
359526,
359593,
359690,
362075,
367431,
},
["Dragonslap"] = {
79320,
79321,
},
["Befreit Euren Geist"] = {
79323,
98932,
145111,
145112,
},
["Gepikst!"] = {
79324,
},
["Naga Freeze Visual"] = {
79325,
},
["Machterfüllte Stöße"] = {
79329,
},
["Garrosh's Zeppelin On Fire"] = {
79331,
},
["Tritonshorn werfen"] = {
79337,
},
["Explodierende Asche"] = {
79339,
79347,
},
["Summon Gravity Well"] = {
79340,
},
["Detect Quest Invis 2"] = {
79341,
},
["Apply Quest Invis Zone 2"] = {
79343,
80671,
80697,
80699,
83738,
89276,
90827,
92286,
},
["Cosmetic - Mage Shattershield"] = {
79344,
},
["Strip See Quest Invis 01/Apply Quest Invis 02"] = {
79346,
},
["Naga Freeze Visual 01"] = {
79348,
},
["Naga Freeze Visual 02"] = {
79349,
},
["Naga Freeze Visual 03"] = {
79350,
},
["Machtgriff"] = {
79351,
79354,
79357,
79358,
79359,
180727,
180729,
},
["Schatten der Feigheit"] = {
79353,
79355,
80963,
},
["Schlitternder Schleim"] = {
79356,
},
["Summon Camera Bunny"] = {
79360,
82257,
83027,
84294,
84672,
85330,
86268,
86792,
87684,
91539,
93464,
93941,
93982,
94052,
94134,
94189,
94238,
94270,
94536,
94572,
97261,
},
["Zwielichtphönix"] = {
79361,
},
["Glitschhautschleim"] = {
79362,
},
["AOE Summon Player Camera"] = {
79363,
},
["Reverse Cast Ride Camera Bunny"] = {
79364,
},
["Ride Camera"] = {
79365,
},
["Water Portal State"] = {
79366,
},
["Trägt eine Kanonenkugel."] = {
79367,
},
["Vashj'ir Event Teleport"] = {
79369,
},
["Flat Spin State"] = {
79371,
},
["Shoe Head"] = {
79372,
},
["Goblin Zeppelin Engines - Flatspin Enabled"] = {
79373,
},
["Net Summon Effect"] = {
79375,
},
["Net Instakill"] = {
79378,
},
["Kanonenkugelschlag"] = {
79379,
},
["Rockpool Rope Beam L"] = {
79380,
},
["Rethiel's Bloom"] = {
79382,
},
["Meeresschmettern"] = {
79384,
},
["Toxic Eruption"] = {
79391,
},
["Brushfire Flashpoint Control"] = {
79392,
},
["Brushfire Growth"] = {
79393,
},
["Biss des Barschs"] = {
79395,
},
["Brushfire Burn Aura"] = {
79396,
},
["Schlickwolke"] = {
79398,
},
["Laugenschuppengift"] = {
79400,
},
["Brushfire Check Valid Location"] = {
79401,
},
["Bruchhauertrommeln"] = {
79402,
},
["Brushfire Summon"] = {
79405,
},
["Perlernbindung"] = {
79409,
},
["Perlenbund"] = {
79410,
},
["Faulwasser"] = {
79411,
},
["Summon Multi-bot"] = {
79412,
},
["Geheimes Scheinen"] = {
79413,
},
["Brüchige Berührung"] = {
79414,
},
["Multi-bot Aura"] = {
79415,
},
["Multi-bot Aura Periodic"] = {
79416,
},
["Toxischer Biss"] = {
79417,
171658,
172377,
172378,
260307,
1216320,
1217336,
},
["Parachute Fling"] = {
79418,
94154,
},
["Force Cast Summon Multi-Bot"] = {
79419,
},
["Despawn Toxic Pool"] = {
79421,
},
["Toxic Pool Credit to Master"] = {
79422,
},
["Sensenschläge"] = {
79423,
79425,
},
["Toxische Pfütze reinigen"] = {
79424,
},
["Verzweifelter Ansturm"] = {
79426,
},
["Aus dem Abgrund"] = {
79427,
},
["Parachute Holder"] = {
79428,
},
["Totem des Elementarwiderstands"] = {
79429,
},
["Totem der Flammenzunge"] = {
79431,
},
["Raketenabschuss"] = {
79434,
},
["Despawn GS-9x Multibot"] = {
79435,
},
["Erntegolem wecken"] = {
79436,
},
["Schnappkiefer"] = {
79442,
87471,
124835,
},
["Sandschritt"] = {
79443,
1243007,
},
["Bodycheck"] = {
79448,
79449,
80180,
80184,
97198,
97199,
97252,
118650,
118651,
127342,
140199,
140202,
153395,
153686,
154175,
154785,
155747,
155962,
155984,
156892,
159646,
176738,
303687,
303689,
},
["Westfalleintopf anbieten"] = {
79450,
},
["Gefüllter Bauch"] = {
79451,
215365,
377087,
437114,
},
["Shadow Channeling w/Bubble"] = {
79452,
},
["Zwergischer Trinkbecher"] = {
79453,
},
["Emote - Magmaw Lava Splash"] = {
79461,
},
["Geisterelixier"] = {
79468,
80477,
},
["Fläschchen der Stahlhaut"] = {
79469,
80719,
92729,
},
["Fläschchen der drakonischen Gedanken"] = {
79470,
80720,
92730,
},
["Fläschchen der Winde"] = {
79471,
80721,
92725,
},
["Fläschchen der Titanenstärke"] = {
79472,
80723,
92731,
},
["Explosive Bonding Compound: Rock Flayer Visual"] = {
79473,
},
["Elixier der Naga"] = {
79474,
80480,
},
["Irdene Rüstung"] = {
79475,
358231,
},
["Vulkanische Macht"] = {
79476,
},
["Elixier der Kobra"] = {
79477,
80484,
},
["Forceitem Blade of the Naz'jar Battlemaiden"] = {
79478,
},
["Schnitzerstoß"] = {
79479,
},
["Elixier der tiefen Erde"] = {
79480,
80488,
},
["Unmögliche Präzision"] = {
79481,
},
["Camera Vehicle Ping Clone"] = {
79485,
},
["Schwingen von Akil'darah"] = {
79486,
79496,
83482,
},
["Sausendes Rad"] = {
79487,
},
["Apply Quest Invis Zone 0"] = {
79488,
},
["Detect Quest Invis 0"] = {
79489,
},
["Krankheitsübertragender Biss"] = {
79490,
369818,
440996,
1270791,
},
["Clone Bunny Transform"] = {
79491,
},
["Brushfire Summon Flashpoint"] = {
79492,
},
["Teleport to Clone Bunny"] = {
79493,
},
["Force Rescue Flare"] = {
79494,
},
["Reverse Cast Teleport to Bunny"] = {
79495,
},
["Apply Quest Invis Zone 3"] = {
79497,
80815,
83988,
89956,
90828,
92288,
},
["Detect Quest Invis 3"] = {
79498,
},
["Zielerfassung"] = {
79499,
79501,
88492,
162489,
162491,
162507,
229241,
473379,
},
["Akil'darah kontrollieren"] = {
79500,
},
["Summon Clone Bunny"] = {
79502,
},
["Emote Talk"] = {
79506,
375002,
},
["Macht der Kvaldir"] = {
79507,
},
["Neptulon Beam 00"] = {
79511,
},
["Läutender Gong"] = {
79512,
},
["Tikifackel"] = {
79513,
96810,
96822,
},
["Phase Shift 19: Abyssal Breach"] = {
79514,
},
["Gebrochenes Bein"] = {
79517,
123500,
},
["Überwältigender Schrecken"] = {
79518,
83229,
200329,
241021,
241030,
243349,
308100,
308101,
308192,
},
["Naz'jar's Beam 00"] = {
79519,
},
["Kearnen Scope"] = {
79520,
},
["Shadow Crash Neptulon Attack"] = {
79521,
},
["Sniper Fire Proc"] = {
79522,
},
["Heckenschützenfeuer"] = {
79523,
},
["Corrupted Body (Self)"] = {
79527,
79898,
},
["Trank der Verschleierung"] = {
79528,
},
["Apply Quest Invis Zone Magic"] = {
79531,
},
["Dispersion Visual"] = {
79532,
},
["Dispersion Bomb Visual"] = {
79533,
},
["Quest Credit: 26290"] = {
79534,
},
["Neptulon v Naz'jar Spell Effect"] = {
79535,
},
["Würgendes Seil"] = {
79537,
},
["Reverse Cast Ride Naga"] = {
79538,
},
["Psionische Überladung"] = {
79544,
},
["Inspektion"] = {
79545,
248712,
333717,
},
["Ankerangriff!"] = {
79546,
},
["Ankerseil"] = {
79547,
},
["Summon Anchor"] = {
79548,
},
["Apply Quest Invis Dungeon Set 2.0"] = {
79549,
},
["Detect Quest Invis Dungeon Set 2.0"] = {
79550,
},
["Banner der Bruderschaft"] = {
79553,
},
["Fischklatscher"] = {
79554,
115040,
131702,
455866,
},
["Shadowy Figure Despawn"] = {
79555,
},
["Fischwurf"] = {
79556,
216486,
225322,
368413,
},
["Cancel Shadow Figure Summon Aura"] = {
79557,
},
["Biolumineszenz"] = {
79558,
128094,
276896,
276913,
277449,
278905,
291111,
291113,
291115,
291118,
291120,
292133,
292200,
292426,
295260,
301968,
441340,
},
["Luxschuppenlicht"] = {
79559,
},
["Zerschmetternder Biss"] = {
79560,
80362,
80604,
123918,
131226,
147430,
},
["Blutwahnsinn"] = {
79561,
200859,
273420,
273423,
273428,
393950,
393951,
1247193,
},
["Zwielichtfeuerball"] = {
79564,
100015,
105555,
105556,
294222,
},
["Disziplin"] = {
79568,
148462,
199704,
222874,
226635,
419835,
419839,
419852,
420561,
},
["Demolisher Found Lacking"] = {
79569,
},
["Signal to Captured Demolitionist"] = {
79570,
},
["Speer"] = {
79572,
191903,
192021,
369351,
},
["Verärgertes Schnauben"] = {
79581,
},
["Barriere"] = {
79582,
170146,
170150,
170663,
170665,
231705,
254866,
257318,
286103,
286104,
286163,
300531,
300532,
313319,
372821,
373018,
376458,
417319,
424108,
1226439,
1229008,
1229016,
1249573,
1319315,
1319322,
},
["Schlangenruf"] = {
79585,
},
["Vision der Vergangenheit"] = {
79586,
79620,
},
["Vision of the Past (Ride Aura)"] = {
79587,
},
["Create Skittering Spiderling Cover"] = {
79588,
},
["Teleport to Deadmines Entrance"] = {
79590,
},
["Create Skittering Spiderling"] = {
79591,
},
["Begleiter beschwören"] = {
79593,
79594,
79595,
79596,
79597,
79598,
79599,
79600,
79601,
79602,
79603,
107924,
117782,
143601,
153724,
156647,
159584,
178622,
189444,
196616,
216120,
259084,
259085,
259086,
259087,
272652,
274905,
274907,
275255,
294659,
294662,
298535,
298536,
312338,
312339,
314013,
339559,
450464,
464086,
1227416,
1230110,
},
["Submarine Summon - Alliance"] = {
79605,
},
["Giftspritzer"] = {
79607,
126227,
1289620,
1289622,
1289623,
1300576,
1303316,
1303318,
1303319,
1307222,
},
["Submarine Intro"] = {
79612,
},
["Pyrolyse"] = {
79617,
98839,
98972,
117828,
137188,
151501,
152208,
169129,
169131,
169132,
196406,
295419,
322908,
344801,
377014,
465910,
467249,
},
["Energiegenerator"] = {
79624,
79626,
79628,
79629,
233855,
470071,
470072,
470073,
470074,
470075,
},
["Todesblutgift"] = {
79625,
80479,
},
["Drakonidenansturm"] = {
79630,
},
["Elixier der mächtigen Geschwindigkeit"] = {
79632,
80493,
},
["Beweglichkeit der Tol'vir"] = {
79633,
},
["Stärke des Golems"] = {
79634,
},
["Elixier der Meisterschaft"] = {
79635,
80497,
},
["Kein Federfall"] = {
79636,
},
["Verbesserte Stärke"] = {
79638,
},
["Verbesserte Beweglichkeit"] = {
79639,
},
["Submarine Summon - Horde"] = {
79641,
},
["Teleport Alliance Camera Vehicle"] = {
79642,
82258,
},
["Mount Camera Bunny"] = {
79644,
},
["Summon Submarine Camera Bunny"] = {
79647,
},
["A Lashtail Hatchling: Summon Questgiver Hatchling"] = {
79648,
},
["Teleport to Sub"] = {
79649,
},
["A Lashtail Hatchling: Hatchling Guardian Aura"] = {
79651,
},
["Force Player Summon Camera"] = {
79652,
},
["Create Map"] = {
79653,
},
["A Lashtail Hatchling: Periodic Aura"] = {
79656,
},
["Speak to Fallen Spirit"] = {
79657,
79658,
79699,
79700,
},
["A Lashtail Hatchling: Approach Murloc Meat"] = {
79659,
},
["A Lashtail Hatchling: Charge Murloc"] = {
79660,
},
["A Lashtail Hatchling: Eat Murloc Kill Credit"] = {
79661,
},
["A Lashtail Hatchling: Eat Murloc Visual Aura"] = {
79662,
},
["Summon Gryan Stoutmantle"] = {
79663,
},
["Summon Horatio Laine"] = {
79664,
},
["Summon Hope Saldean"] = {
79665,
},
["Summon Stormwind Investigator 01"] = {
79666,
},
["Summon Stormwind Investigator 02"] = {
79667,
},
["Summon Captain Danuvin"] = {
79668,
},
["Summon Scout Galiaan"] = {
79669,
},
["Summon Ripsnarl"] = {
79670,
},
["Despawn ROB Actors"] = {
79672,
},
["Submarine Bubbles"] = {
79676,
},
["Update Phase Shift (Player)"] = {
79677,
255157,
},
["A Lashtail Hatchling: Troll Skull in Mouth Visual"] = {
79678,
},
["Summon All Actors"] = {
79679,
},
["Run Action Set"] = {
79680,
},
["A Lashtail Hatchling: Skull Bunny Calls Players"] = {
79681,
},
["Begleiter kontrollieren"] = {
79682,
93321,
93322,
},
["A Lashtail Hatchling: Approach Skull Pile"] = {
79685,
},
["A Lashtail Hatchling: Troll Skull in Mouth Visual (Spawn)"] = {
79686,
},
["Elementiumwurfleine"] = {
79688,
},
["Tunnel Passive"] = {
79690,
82786,
84862,
},
["Trigger Powder Keg Explosions"] = {
79695,
},
["A Lashtail Hatchling: Approach Buried Fetish (H)"] = {
79696,
},
["See Frostmane Hold Invis"] = {
79701,
},
["A Lashtail Hatchling: Fetish in Mouth Visual (H)"] = {
79702,
},
["Spawn Smoke (Defias Blackguard)"] = {
79705,
},
["A Lashtail Hatchling: Dig Visual"] = {
79706,
},
["Summon Defias Blackguard"] = {
79708,
79712,
},
["Vanessa Transform"] = {
79709,
},
["Arkanvernichter"] = {
79710,
},
["Pre-Submarine Intro"] = {
79713,
},
["A Lashtail Hatchling: Create Fetish (H)"] = {
79714,
},
["Proklamation des Irdenen Rings"] = {
79715,
},
["Vom Käfig springen"] = {
79720,
},
["Tie Up Good Guys"] = {
79723,
79795,
},
["Tied Up"] = {
79724,
},
["Hochsicherheitsschattengefängnis"] = {
79725,
},
["A Lashtail Hatchling: Approach Gan'zulah's Face"] = {
79734,
},
["Konvertierte Energie"] = {
79735,
},
["Earthguard Relieved Credit"] = {
79736,
},
["Generic Eject All Passengers - Always Allow"] = {
79737,
},
["Ripsnarl Transform Human"] = {
79745,
},
["Mechanopanzer zerstören"] = {
79751,
},
["Goblin Hanging From Something"] = {
79752,
},
["Vanessa VanCleef TriggerSelf"] = {
79755,
},
["Goblin, der eine Metallkiste trägt"] = {
79756,
80126,
},
["Giant Tripped Trigger"] = {
79757,
},
["Quest Credit: Defias Finale Event"] = {
79758,
},
["Summon Helix"] = {
79763,
},
["Tripped Giant"] = {
79764,
},
["Bloodlord Mandokir: Mandokir's Pose"] = {
79769,
},
["Bloodlord Mandokir: Nimboya's Pose"] = {
79770,
},
["Summon Earthguard Sentinel"] = {
79775,
},
["Schwere Kanone"] = {
79776,
79777,
458048,
458050,
458854,
},
["Torch Toss Trigger"] = {
79779,
},
["Cosmetic - Cauldron Explosion"] = {
79780,
},
["Späher blenden"] = {
79781,
},
["Kugel der Verderbnis"] = {
79782,
227903,
227906,
227920,
227921,
227926,
227930,
227938,
227939,
228382,
228592,
228593,
229119,
231180,
232497,
234637,
265677,
265783,
267234,
267239,
267334,
},
["Bloodlord Mandokir: Summon Mandokir Running (H)"] = {
79783,
},
["A Lashtail Hatchling: Summon Hatchling (Mandokir)"] = {
79784,
},
["General Trigger: 1 Gryan"] = {
79785,
},
["General Trigger: 1 Hope"] = {
79786,
},
["General Trigger: 1 Ripsnarl"] = {
79787,
},
["General Trigger: 1 Horatio"] = {
79788,
},
["General Trigger: 10 Blackguards"] = {
79789,
},
["General Trigger: 2 Gryan"] = {
79790,
},
["General Trigger: 10 Helix"] = {
79791,
},
["General Trigger: 10 Ripsnarl"] = {
79792,
},
["General Trigger: 10 Glubtok"] = {
79793,
},
["General Trigger: 10 Hope"] = {
79794,
},
["Monorokks Ersticken"] = {
79796,
},
["Elementium Grapple Line Beam"] = {
79798,
},
["Monorokk's Leap"] = {
79799,
},
["Tripped Giant Stun Swirl"] = {
79800,
},
["Ongolongo - Chain Visual"] = {
79806,
79807,
},
["Buschfeuer entfachen"] = {
79813,
},
["Gedankensicht von Zul'Gurub"] = {
79821,
},
["Faulenden Schwamm beschwören"] = {
79825,
},
["[DND] War Harness Visual 03"] = {
79827,
},
["Wilde Attacke (Katze)"] = {
79830,
},
["[DND] War Harness Visual 02"] = {
79832,
},
["See Raptor: Summon Raptor"] = {
79834,
},
["Giftgetränkter Panzer"] = {
79835,
},
["Bastardkette"] = {
79836,
85866,
},
["Schuhpolitur"] = {
79837,
192930,
},
["See Raptor: Summon Mandokir"] = {
79838,
},
["See Raptor: Forcecast Summon Mandokir"] = {
79839,
},
["Verhärten"] = {
79840,
270444,
310405,
378420,
381721,
1218053,
1227478,
1248317,
1270890,
},
["Goblin Holding a Rivet Gun"] = {
79841,
},
["Imposing Confrontation Credit"] = {
79843,
},
["Goblin Using a Rivet Gun"] = {
79844,
},
["See Raptor: Teleport In"] = {
79845,
},
["See Raptor: Forcecast Teleport Out"] = {
79861,
},
["Phase 20 to Normal"] = {
79867,
},
["Arkaner Impuls"] = {
79868,
250171,
252608,
301166,
301167,
303295,
303629,
303657,
303672,
371670,
371671,
384269,
384271,
384272,
401092,
412488,
1249138,
},
["Ongolongoschmettern!"] = {
79875,
},
["Blitzableiter"] = {
79888,
79889,
83099,
89666,
89667,
89668,
89690,
96698,
105343,
109180,
116569,
123489,
156498,
156501,
156505,
156507,
156509,
156733,
168391,
168466,
197209,
197568,
210689,
211466,
211499,
212943,
260073,
260074,
260075,
263821,
278205,
278206,
278207,
289874,
301502,
301503,
311249,
311250,
356703,
359032,
372142,
372839,
374873,
374875,
385313,
385314,
385316,
386178,
386179,
386180,
396282,
396284,
396289,
396290,
443471,
443472,
443473,
443498,
443503,
1249381,
1316412,
1316413,
1316415,
},
["Instabiler Schild"] = {
79900,
79910,
},
["Statischer Schock"] = {
79908,
79911,
79912,
84546,
84547,
84553,
84554,
84555,
84556,
87873,
93267,
107099,
136813,
151681,
151683,
151684,
161204,
161205,
204655,
204656,
204657,
255830,
255831,
263257,
284118,
300492,
366538,
375653,
375715,
381614,
445236,
467297,
471089,
1219041,
1280960,
},
["Trägt ein Samophlang"] = {
79919,
},
["Shared Health"] = {
79920,
114711,
115667,
115729,
117189,
117190,
144224,
144225,
161041,
161042,
},
["Blutfratzen suchen"] = {
79929,
},
["Defeat Crushcog Credit"] = {
79931,
},
["Cosmetic - Deepholm Lightning Beam Channel Test 06"] = {
79935,
},
["Slam Smoot"] = {
79936,
},
["Summon Samophlange"] = {
79948,
},
["Be Raptor: Summon Raptor 1"] = {
79952,
},
["Be Raptor: Forcecast Teleport In (Master)"] = {
79953,
},
["Seelenverbindung"] = {
79957,
108415,
108446,
108447,
150297,
186144,
190418,
190423,
190424,
190614,
203409,
203436,
215941,
215942,
244051,
249929,
281541,
281542,
362298,
362428,
362436,
362437,
},
["Siegel der Rechtschaffenheit"] = {
79962,
81454,
130433,
130434,
283682,
343110,
343111,
},
["Aura der Konzentration"] = {
79963,
81455,
317920,
344220,
},
["Siegel der Wahrheit"] = {
79972,
165745,
},
["Gedankenkontrolle von Zul'Gurub"] = {
79975,
},
["Summon Earthguard Elemental"] = {
79983,
},
["Sentinel Hill Skybox"] = {
80005,
},
["Summon Earthguard Elementalist (Reporting)"] = {
80008,
},
["Giftgetränkt"] = {
80011,
467918,
},
["Schimärenschuss - Schlange"] = {
80013,
},
["Gift auslöschen"] = {
80014,
},
["Disziplinieren"] = {
80017,
},
["Netz durchbeißen"] = {
80022,
},
["Blutende Schneide"] = {
80028,
1229338,
},
["Flammende Scherbe"] = {
80031,
},
["Rächende Wut"] = {
80035,
327155,
},
["Magmaeruption"] = {
80038,
80039,
80052,
97234,
150764,
150776,
150777,
150783,
150784,
162296,
162297,
162340,
375890,
383061,
389357,
389366,
389368,
389390,
389725,
392019,
395349,
426778,
426782,
445048,
},
["Wimmelnder Boden"] = {
80040,
192297,
264867,
276684,
318836,
322788,
1220973,
1221160,
1247035,
},
["Tikifeuer anzünden"] = {
80046,
},
["Schädel fallenlassen"] = {
80049,
},
["Giftprotokoll"] = {
80053,
80085,
},
["Zwielichtausbruch"] = {
80058,
106415,
},
["Deepholm - Mornorokk Event - Chain"] = {
80069,
},
["Red Streaks Firework (No Cast)"] = {
80072,
},
["Bone Cyclone Impact"] = {
80073,
},
["Eisengewebtes Netz"] = {
80074,
},
["Raptorfutter stehlen"] = {
80080,
},
["Be Raptor: Create Burning Twig"] = {
80083,
},
["Giftbombe"] = {
80086,
80089,
80092,
124201,
124205,
124777,
124778,
124787,
169048,
169058,
169059,
175647,
175650,
175657,
192660,
255544,
255545,
255546,
266129,
266142,
266144,
303382,
303384,
340564,
340565,
340566,
419666,
1257178,
1257271,
1257272,
1257273,
},
["Throw Dice 01"] = {
80087,
},
["In die Schwarzfelshöhlen teleportieren"] = {
80088,
80090,
},
["Throw Dice 02"] = {
80091,
},
["Giftpfütze"] = {
80095,
80097,
96796,
107114,
295360,
1316768,
},
["Mekkadrillkanone"] = {
80098,
},
["[DND] Yell"] = {
80099,
80100,
80104,
80105,
80106,
},
["Ziel"] = {
80101,
80147,
80197,
105285,
271674,
276663,
276664,
292001,
1292917,
1292918,
},
["[DND] Ping Mekkatorque"] = {
80107,
},
["Brennender Zweig"] = {
80108,
},
["Hat es übertrieben"] = {
80109,
91951,
},
["Mekkadrillraketen"] = {
80110,
},
["Be Raptor: Create Gurubashi Skull"] = {
80111,
},
["Rockling Chain, Left Hand"] = {
80112,
},
["Rockling Chain, Right Hand"] = {
80113,
},
["Gurubashischädel"] = {
80114,
},
["Mekkatorque-Beam"] = {
80115,
80165,
80172,
},
["Rockling Chain, Main"] = {
80116,
},
["Be Raptor: Teleport In 1"] = {
80119,
},
["Be Raptor: Teleport In 2"] = {
80120,
},
["Be Raptor: Teleport In 3"] = {
80121,
},
["Be Raptor: Teleport In 4"] = {
80122,
},
["Be Raptor: Summon Raptor 2"] = {
80123,
},
["Be Raptor: Summon Raptor 3"] = {
80124,
},
["Be Raptor: Summon Raptor 4"] = {
80125,
},
["Be Raptor: Teleport In (Master)"] = {
80131,
},
["Entfesselte Finsternis"] = {
80132,
},
["Durchdringender Griff"] = {
80145,
80155,
},
["Mekkadrillstrahl"] = {
80148,
},
["Chemische Bombe"] = {
80157,
80159,
463829,
463830,
},
["Losing Balance"] = {
80160,
},
["Chemische Wolke"] = {
80161,
80162,
80163,
80164,
},
["Cosmetic - Zap!"] = {
80170,
},
["Cosmetic - Zap! Right Hand"] = {
80171,
},
["Brennendes Weingut"] = {
80175,
80187,
},
["Emote State Stun (half speed)"] = {
80181,
},
["Aggro Nearby Targets"] = {
80189,
80196,
82390,
82391,
},
["Be Raptor: Jindo Blast 2"] = {
80191,
},
["Be Raptor: Jindo Blast 3"] = {
80192,
},
["Be Raptor: Ride Vehicle Seat 2"] = {
80193,
},
["Be Raptor: Ride Vehicle Seat 3"] = {
80194,
},
["Wasserhose"] = {
80198,
},
["Wassersprenger"] = {
80199,
80208,
189827,
189828,
},
["Targetting Beam"] = {
80201,
},
["Wütender Prankenhieb"] = {
80206,
80340,
100875,
122735,
164634,
},
["Beutel mit Raptorfutter"] = {
80210,
},
["Placeholder's Teleport"] = {
80211,
128798,
301012,
},
["Staubwind"] = {
80215,
},
["Silence Self"] = {
80217,
},
["Mekkadrillschaden!"] = {
80220,
},
["Steam"] = {
80223,
172087,
290554,
},
["Phase 2 Intro Aura"] = {
80224,
},
["Periodic Trigger Phase Aura (2)"] = {
80225,
},
["Sambino's Air Balloon Guardian Aura"] = {
80226,
},
["Dragging Dead Naga Rope"] = {
80227,
},
["Dämonische Schnelligkeit"] = {
80228,
80229,
},
["Horn der Urtume"] = {
80230,
},
["Taxi - Thunder Bluff to Orgrimmar"] = {
80231,
},
["Transmutieren: Irrlichtdiamant"] = {
80237,
},
["Tentacle Knockback (H)"] = {
80241,
},
["Summon Feathermoon Hippogryph"] = {
80242,
},
["Transmutieren: Echtgold"] = {
80243,
},
["Transmutieren: Pyriumbarren"] = {
80244,
},
["Transmutieren: Infernorubin"] = {
80245,
},
["Transmutieren: Ozeansaphir"] = {
80246,
},
["Transmutieren: Heliodor"] = {
80247,
},
["Transmutieren: Dämonenauge"] = {
80248,
},
["Player Cast Tentacle Summon HORDE"] = {
80249,
},
["Transmutieren: Gluttopas"] = {
80250,
},
["Transmutieren: Traumsmaragd"] = {
80251,
},
["Summon Tentacle HORDE"] = {
80253,
},
["Find My Tentacle HORDE"] = {
80254,
},
["Teleport: Tiefenheim"] = {
80256,
80262,
},
["Tentacle vs. Turgore"] = {
80257,
},
["Ride Tentacle A HORDE"] = {
80258,
},
["Tentacle vs. Kurzel"] = {
80259,
},
["Ride Tentacle B HORDE"] = {
80260,
},
["Tentacle Slam HORDE"] = {
80261,
},
["Trank des Schätzefindens"] = {
80263,
80726,
},
["Trank der Illusion"] = {
80265,
80269,
},
["Talrendistarnung"] = {
80266,
},
["Tentacle Knockback HORDE"] = {
80267,
},
["Von der Brücke springen"] = {
80273,
},
["Cosmetic - Troll Talking"] = {
80274,
},
["The Universal Key: Create Opened Mosh'Ogg Bounty"] = {
80277,
},
["Von der Klippe springen"] = {
80300,
},
["Über Karsh springen"] = {
80303,
},
["Über Bohrerpacks springen"] = {
80305,
},
["Obsidius anspringen"] = {
80320,
},
["Ride Drake Vehicle"] = {
80343,
103989,
},
["Teufelsfeuerblitz"] = {
80344,
104318,
138747,
150688,
175479,
180327,
191434,
228930,
234497,
237865,
242355,
247423,
251044,
334591,
340760,
342534,
423464,
464893,
1296875,
},
["Kette zerschlagen"] = {
80351,
},
["Temporale Verzerrung"] = {
80354,
99952,
99959,
158372,
158382,
167541,
167582,
178802,
178803,
220070,
220071,
250240,
252456,
288293,
383031,
395980,
435472,
435476,
},
["Bombing Run Protection Trigger"] = {
80364,
},
["Bombing Run Protection Effect"] = {
80366,
},
["Clear Brood Power"] = {
80373,
},
["Ultrasafe Personnel Launcher State"] = {
80381,
},
["Schmutz werfen"] = {
80382,
261193,
275377,
},
["Landstreicherbrühe"] = {
80384,
},
["Jadekristallformation zerschmettern"] = {
80389,
},
["Inspect Slain Cannoneer"] = {
80393,
},
["Illusion"] = {
80396,
94632,
131784,
133119,
150036,
150054,
150077,
},
["Summoned Tunneler Transform"] = {
80407,
},
["Explosive Verbundmasse erschaffen"] = {
80410,
},
["Summon Twilight Duskwarden"] = {
80412,
},
["Explosive Verbundmasse"] = {
80413,
},
["Tock Sprysprocket Goggle Transform"] = {
80414,
},
["Apply and Flash Dry: Explosive Bonding Compound Visual"] = {
80417,
},
["Immunität"] = {
80418,
255716,
330780,
1224583,
1311574,
1311637,
},
["Force Cast Ghoul Threat"] = {
80434,
},
["Inspect Fragmented Shell"] = {
80436,
},
["Take Him to the Earthcaller: Quest Accept"] = {
80439,
},
["Take Him to the Earthcaller: Resummon Flint Oremantle"] = {
80441,
},
["Flint Erzmantel"] = {
80442,
},
["Inspect Captain Skullshatter"] = {
80446,
},
["Schotterwelle"] = {
80453,
},
["Jadekristallverbindung"] = {
80462,
},
["On /Wave Emote to Stolen Ram"] = {
80464,
},
["Instakill"] = {
80468,
99316,
101333,
102133,
118443,
},
["Ritual von Shadra"] = {
80469,
},
["White Braid Channel"] = {
80470,
83481,
},
["Trank der Stärke"] = {
80471,
},
["Tonikum der Gesundheit"] = {
80473,
},
["Shadra Chopped - Goo Visual Green"] = {
80474,
},
["Brandmal der Flusspfoten"] = {
80475,
},
["Irdener Trank"] = {
80478,
},
["Vulkanischer Trank"] = {
80481,
},
["Trank der Konzentration"] = {
80482,
},
["White Mist Retrieve Channel"] = {
80485,
},
["White Mist Expel Channel"] = {
80489,
},
["Mächtiger Verjüngungstrank"] = {
80490,
},
["Elixier der unmöglichen Präzision"] = {
80491,
},
["Prismatisches Elixier"] = {
80492,
134873,
},
["Mythischer Manatrank"] = {
80494,
},
["Trank der Tol'vir"] = {
80495,
},
["Trank aus Golemblut"] = {
80496,
},
["Mythischer Heiltrank"] = {
80498,
},
["Wildfrosch!"] = {
80499,
},
["Lebensgebundener Alchemistenstein"] = {
80508,
},
["Dreck schleudern"] = {
80512,
83012,
104717,
331906,
335244,
335259,
372486,
},
["Zerquetschen"] = {
80513,
139642,
139643,
139886,
152584,
208116,
208118,
208119,
208123,
258890,
258891,
258892,
258893,
259242,
259243,
289132,
292897,
295063,
296613,
296614,
297272,
299041,
299308,
313033,
317175,
1239360,
1292452,
},
["Unsterbliche Raserei"] = {
80514,
80515,
88616,
},
["Tentacle vs Samir (H)"] = {
80516,
},
["Tentacle vs Adarra (H)"] = {
80517,
},
["Tentacle vs Mack (H)"] = {
80518,
},
["Ride Tentacle D (H)"] = {
80519,
},
["Ride Tentacle E (H)"] = {
80520,
},
["Ride Tentacle F (H)"] = {
80521,
},
["Drunk Driving"] = {
80523,
},
["Summon Jade Crystal Composte"] = {
80524,
},
["Oceanic Broadhead Exlusion Aura"] = {
80526,
},
["Be Raptor: Alert Troll"] = {
80528,
},
["Be Raptor: Aggro Troll"] = {
80529,
},
["Be Raptor: Threat Aura"] = {
80530,
},
["Gnome Explosion Countdown"] = {
80531,
},
["Be Raptor: Player Invisibility"] = {
80533,
},
["Wurmköder"] = {
80534,
1250067,
1250232,
},
["Cosmetic - FlyWalkbackwards"] = {
80545,
},
["Gallschlag"] = {
80546,
},
["Designer Notes"] = {
80554,
80556,
80558,
},
["Flammenschneide"] = {
80561,
},
["Summon Living Contamination"] = {
80562,
},
["Taxi - Hammerfall to Revantusk"] = {
80568,
},
["Mimikry"] = {
80569,
80570,
420814,
},
["Mind Fog Mirror Visual"] = {
80581,
80582,
80583,
},
["Kor's Base Dust"] = {
80584,
},
["Felsklingenwirbel"] = {
80586,
80590,
},
["Prügeln und Hauen"] = {
80597,
},
["Summon Gurubashi Challenger"] = {
80598,
82594,
},
["Rollin' And Trollin' - Oh I'm A Barrel"] = {
80599,
},
["Flammenstampfen"] = {
80600,
81064,
99530,
404203,
404208,
404223,
425045,
},
["Gurubashi Challenge: Set Spell Template"] = {
80603,
},
["Böses Spalten"] = {
80606,
},
["Flammenschritt"] = {
80607,
},
["Kieselchen beschwören"] = {
80608,
80665,
92939,
},
["Wassergleiten"] = {
80610,
},
["Blue Ghost Visual"] = {
80611,
},
["Herausforderungsflagge der Gurubashi"] = {
80614,
},
["Königlichen Seeteufel filetieren"] = {
80615,
},
["Salzsäure"] = {
80616,
},
["Kolossales Fegen"] = {
80618,
},
["White Mist Expel"] = {
80619,
},
["White Mist Retrieve"] = {
80620,
},
["Gestohlene Kraft"] = {
80627,
211529,
211530,
211583,
211592,
214936,
241010,
273680,
363609,
363611,
387602,
387603,
387604,
387605,
448305,
},
["Brazies beschleunigender Greif"] = {
80628,
},
["Flugreittierbeschleunigung"] = {
80629,
},
["Tentacle Slam 01 HORDE"] = {
80630,
},
["Kaltes Herz"] = {
80631,
235599,
248397,
248406,
281208,
281209,
281210,
358109,
},
["Vanguard Ride Vehicle"] = {
80632,
},
["Mor'norokk Credit"] = {
80633,
},
["Getäuscht"] = {
80636,
1272110,
},
["Inside Forgeworks"] = {
80640,
},
["Keeshan's Quiver"] = {
80642,
},
["Stalaktit"] = {
80643,
80647,
80650,
80654,
80656,
81027,
81028,
81035,
133360,
133385,
133387,
133388,
133572,
133638,
238027,
238302,
451892,
1233017,
1233018,
1233019,
1233020,
1233021,
1233022,
},
["Steinblut"] = {
80655,
280475,
1240171,
1240227,
1332071,
},
["Sharpbeak Taxi - Camp to Jintha'Alor"] = {
80657,
},
["Banner des Steinvaters"] = {
80658,
},
["Jaspisspitzensäure"] = {
80659,
80660,
},
["Stonefather's Boon: Stonefather's Banner Visual"] = {
80664,
},
["Pebble Guardian Aura"] = {
80666,
92613,
},
["Pebble Summon Aura"] = {
80667,
},
["Segen des Steinvaters"] = {
80668,
},
["Stonefather's Boon: Banner Hits Ground"] = {
80669,
},
["Stonefather's Boon: Stonefather's Banner - Cover"] = {
80670,
},
["Detect: Quest Invis Zone 2"] = {
80672,
80696,
83739,
89277,
91068,
92287,
},
["Battlemaiden Backup Quest Credit"] = {
80674,
},
["Felssturzreagenz"] = {
80675,
},
["Submerge Bunny Phase - Horde"] = {
80677,
},
["Summon Jaspertip Crystal-gorger"] = {
80678,
},
["Submerge Bunny Entrance - Master"] = {
80679,
},
["Pebble Crystal Event Credit"] = {
80680,
},
["Forcecast Summon Jaspertip Crystal-gorger"] = {
80686,
},
["Send Naga Spawn Event HORDE"] = {
80687,
},
["Naga Event Script"] = {
80688,
},
["Sturmschnabel"] = {
80690,
84071,
218230,
274150,
},
["Ping Passengers"] = {
80691,
},
["Summon Shore Transport"] = {
80700,
},
["Überall Blut"] = {
80701,
},
["Ettin kontrollieren"] = {
80702,
80704,
},
["Deepholm - Interrogation Event - Chain"] = {
80706,
},
["Despawn Ettin"] = {
80707,
},
["Winddiener beschwören"] = {
80708,
80709,
80710,
80711,
80712,
},
["Forcecast Wind Servants"] = {
80713,
80714,
},
["Shore Transport - Forcecast"] = {
80717,
},
["Bürde der Krone"] = {
80718,
80722,
},
["Trank von Tiefenheim"] = {
80725,
},
["Todesurteil"] = {
80727,
80728,
80729,
80736,
80738,
85176,
127324,
137619,
140149,
143218,
144442,
156096,
168261,
168275,
168347,
173099,
188876,
190529,
190533,
198500,
280483,
280484,
280486,
280492,
343527,
356759,
356766,
360150,
360151,
360174,
360175,
360380,
361019,
363746,
363748,
363772,
363774,
368439,
368591,
368592,
368593,
368612,
368707,
386579,
386581,
386593,
386594,
386595,
386596,
386597,
386598,
387113,
387200,
387212,
404745,
406919,
1234189,
1248983,
1248985,
1248994,
1249008,
1249024,
1249066,
1249067,
1249122,
1249123,
1249127,
1250839,
1260251,
1276368,
1276386,
1280159,
1283763,
},
["Erhabener Alchemiegroßmeister"] = {
80732,
},
["Holding an Oar"] = {
80733,
81534,
},
["Summon Ship Transport"] = {
80737,
},
["Riesigen Felsen anheben"] = {
80739,
},
["Ship Transport - Forcecast"] = {
80742,
},
["Eject Passenger 1"] = {
80743,
},
["Orgus' Belly Bomb"] = {
80746,
},
["Rocketway Takeoff"] = {
80749,
},
["Summon Rocketway Transport"] = {
80751,
80793,
80822,
80840,
80865,
80866,
80867,
80896,
80897,
80898,
80899,
80900,
80901,
80902,
80903,
80904,
80905,
80906,
80907,
80908,
},
["Departure Aura, Org Exchange"] = {
80752,
},
["Burn Shadra"] = {
80753,
},
["Bartholomew's Demise"] = {
80754,
},
["Chop Shadra"] = {
80755,
},
["Hardwrench Instakill Shot"] = {
80756,
},
["Dismount Target"] = {
80757,
85894,
},
["Westfallmatschkuchen"] = {
80760,
},
["Geist von Zornesschmied"] = {
80762,
},
["Geist von Kernhammer"] = {
80763,
},
["Geist von Glutfaust"] = {
80764,
},
["Geist von Thaurissan"] = {
80766,
},
["Geist von Eisenstern"] = {
80767,
},
["Geist der Zorneshämmer"] = {
80768,
},
["Geist von Schattenschmiede"] = {
80769,
},
["Geist von Brandauge"] = {
80770,
},
["Departure Aura, South End"] = {
80774,
},
["Departure Aura, Gallywix Exchange"] = {
80775,
},
["Departure Aura, North Exchange"] = {
80777,
},
["Departure Aura, North End"] = {
80779,
},
["Ausgebildeten Klingenschnabel füttern"] = {
80782,
},
["[DND] Summon Technician"] = {
80783,
80823,
},
["Shatter Them!: Summon Deadly Crystalgazer"] = {
80784,
},
["Summon the Negotiator"] = {
80786,
},
["Unterhändler eskortieren"] = {
80788,
},
["Schwingen von Hir'eek"] = {
80789,
},
["Force Player to Summon Negotiator"] = {
80790,
},
["Backdoor Dealings: Ride Bat"] = {
80791,
},
["Backdoor Dealings: Reverse Cast Ride Bat"] = {
80792,
},
["Slow Speed"] = {
80795,
},
["Forcecast Speed Boost"] = {
80796,
},
["Generic Quest Invisibility 5"] = {
80797,
},
["Lavafelsspalt"] = {
80798,
80803,
},
["Forcecast Slow Speed"] = {
80799,
},
["Lavateich"] = {
80801,
90391,
90406,
93519,
93547,
93682,
93721,
94340,
98378,
98712,
123967,
153523,
},
["Backdoor Dealings: Wings of Hir'eek Cosmetic 1"] = {
80802,
},
["Ride Vehicle Rocketway"] = {
80804,
},
["Backdoor Dealings: Wings of Hir'eek Cosmetic 2"] = {
80805,
},
["Cosmetic - Alpha State 0%"] = {
80808,
168396,
228258,
272648,
305449,
},
["Force Cue: Medicine Man"] = {
80809,
},
["Cue Comment: Medicine Man"] = {
80810,
},
["Backdoor Dealings: Summon Zanzil"] = {
80811,
},
["Backdoor Dealings: Summon Jin'do"] = {
80812,
},
["Backdoor Dealings: Forcecast Summon Trolls"] = {
80813,
},
["Backdoor Dealings: Force Summon Wings of Hir'eek and Credit"] = {
80814,
},
["Apply Quest Invis Zone 4"] = {
80816,
84183,
90117,
90829,
92290,
},
["Detect: Quest Invis Zone 3"] = {
80817,
83989,
89957,
91069,
92289,
},
["Detect: Quest Invis Zone 4"] = {
80818,
84184,
90115,
91070,
92291,
},
["Waldschritt"] = {
80820,
},
["Setzling"] = {
80821,
224050,
},
["Cue Comment: Long Life"] = {
80825,
},
["Cue Comment: Warchief"] = {
80826,
},
["Force Cue: Long Life"] = {
80827,
},
["Force Cue: Warchief"] = {
80828,
},
["[DND] Summon"] = {
80829,
213432,
},
["Through the Troll Hole: Portal to ZG"] = {
80830,
},
["Cue: Spawn Warchief"] = {
80832,
},
["Force Cue: Spawn Warchief"] = {
80833,
},
["Archäologielehrling"] = {
80836,
},
["High Priestess Jeklik: Jeklik Dead Visual"] = {
80837,
},
["High Priestess Jeklik: Jeklik Healing Visual"] = {
80838,
},
["Zanzil's Secret Aura"] = {
80839,
},
["High Priestess Jeklik: AOE Credit"] = {
80841,
},
["Summon Mor'ghor"] = {
80842,
},
["Mondstrahl"] = {
80843,
82109,
145312,
204066,
204069,
414613,
1270292,
},
["High Priestess Jeklik: Troll Explosion"] = {
80844,
},
["High Priestess Jeklik: Bone"] = {
80845,
},
["High Priestess Jeklik: Meat"] = {
80846,
},
["High Priestess Jeklik: Bloody Meat"] = {
80847,
},
["Hyperbeschleunigte Suspension"] = {
80848,
},
["Rocket Explode Aura"] = {
80851,
},
["Generic Quest Invisibility 10"] = {
80852,
},
["High Priestess Jeklik: Zanzil Teleport 05"] = {
80853,
},
["High Priestess Jeklik: Teleport Jeklik"] = {
80854,
},
["Ammo Cart Rockets"] = {
80855,
},
["Zanzils Elixier"] = {
80856,
80924,
81073,
83864,
83867,
},
["Cosmetic Orange Glow"] = {
80857,
},
["Summon Mor'ghor Goon 1"] = {
80858,
},
["Summon Mor'ghor Goon 2"] = {
80859,
},
["Force Player to Summon Warchief"] = {
80862,
},
["Cooldown: Creature Special 2 (25s)"] = {
80864,
136938,
},
["Hirschaugenköder"] = {
80868,
},
["Hyper-Accelerated Suspension Beam"] = {
80869,
},
["Schenkung der Thaurissan"] = {
80871,
},
["Schenkung von Brandauge"] = {
80872,
},
["Schenkung von Schattenschmiede"] = {
80873,
},
["Schenkung von Zorneshammer"] = {
80874,
},
["Schenkung von Eisenstern"] = {
80875,
},
["Schenkung von Glutfaust"] = {
80876,
},
["Schenkung von Kernhammer"] = {
80877,
},
["Schenkung von Zornesschmied"] = {
80878,
},
["High Priestess Jeklik: Zanzil Threat"] = {
80880,
},
["Schockstrahlpistole"] = {
80881,
},
["High Priestess Jeklik: Zanzil Teleport 04"] = {
80882,
},
["High Priestess Jeklik: Zanzil Teleport 03"] = {
80883,
},
["High Priestess Jeklik: Zanzil Teleport 02"] = {
80884,
},
["High Priestess Jeklik: Zanzil Teleport 01"] = {
80885,
},
["Danforth befreien"] = {
80887,
},
["High Priestess Jeklik: Force Face Jeklik"] = {
80888,
},
["Summon Messner"] = {
80893,
},
["Kristallsplitter"] = {
80895,
80912,
80913,
80919,
81015,
92116,
92117,
92122,
92150,
92165,
92176,
159030,
159031,
160284,
160285,
178515,
178516,
194209,
203191,
203212,
216981,
216987,
216990,
220603,
220604,
220605,
220607,
220609,
220611,
357657,
422250,
422261,
422272,
422273,
422294,
460974,
},
["Cue Mor'Ghor Negotiations"] = {
80909,
},
["Force Cue: Mor'ghor Start"] = {
80910,
},
["Plunging Into Zul'Gurub: Portal to Venoxis"] = {
80914,
},
["Schneckenschleim"] = {
80917,
1216493,
},
["High Priest Venoxis: Force Face Venoxis"] = {
80923,
},
["Redridge Team Aura"] = {
80925,
},
["Trogg Shield State"] = {
80928,
},
["Mark Master as Desummoned"] = {
80929,
290238,
},
["High Priest Venoxis: Venoxis Dead Visual"] = {
80931,
},
["High Priest Venoxis: Venoxis Healing Visual"] = {
80932,
},
["High Priest Venoxis: Zanzil Teleport 01"] = {
80934,
},
["High Priest Venoxis: Zanzil Teleport 02"] = {
80935,
},
["High Priest Venoxis: Zanzil Teleport 03"] = {
80936,
},
["High Priest Venoxis: Zanzil Teleport 04"] = {
80937,
},
["High Priest Venoxis: Zanzil Teleport 05"] = {
80938,
},
["High Priest Venoxis: Teleport Venoxis"] = {
80939,
},
["Summon Jorgensen"] = {
80940,
81447,
81552,
},
["Summon Krakauer"] = {
80941,
},
["Summon Danforth"] = {
80943,
},
["Pilz schleudern"] = {
80944,
},
["Versteinerte Fledermaus"] = {
80945,
},
["Summon Feathermoon Hippogryph - Return"] = {
80946,
},
["Razgars Filetiermesser"] = {
80948,
},
["Erkundungsballon von Hartzang"] = {
80949,
},
["Remove Negotiator Aura"] = {
80950,
},
["Force Petrified Bat"] = {
80952,
},
["Donnerrausch"] = {
80953,
80954,
80957,
},
["High Priest Venoxis: Teleport Out H"] = {
80955,
},
["High Priest Venoxis: Summon Rescue Vehicle"] = {
80956,
},
["Versteinerter Riese"] = {
80958,
},
["K. o. geschlagen"] = {
80959,
200565,
213899,
235596,
457094,
1224526,
1253314,
},
["High Priest Venoxis: Forcecast Summon Rescue Vehicle"] = {
80960,
},
["High Priest Venoxis: Summon Hexxer"] = {
80961,
},
["Goldenen Steinfisch töten"] = {
80962,
},
["Fluch der Legashi"] = {
80966,
},
["Chabals Fetisch"] = {
80985,
},
["Flammenbeschuss"] = {
80986,
80993,
80996,
137704,
137705,
455933,
455935,
455936,
},
["Tiefvenes Verbandsset"] = {
80987,
},
["Wilden Feendrachen einsammeln"] = {
80989,
},
["Summon Saboteur"] = {
80994,
},
["Wilden Bergriesen einsammeln"] = {
80995,
},
["Meeting einberufen"] = {
81000,
},
["Jin'dos Wut"] = {
81002,
},
["Apply Quest Invis Zone 5"] = {
81003,
84240,
90119,
92292,
},
["Detect: Quest Invis Zone 5"] = {
81004,
84241,
86749,
90116,
92293,
},
["Hadouken"] = {
81005,
},
["Schattensengen"] = {
81007,
},
["Apply Quest Invis Zone 6"] = {
81009,
84449,
},
["Detect: Quest Invis Zone 6"] = {
81010,
84450,
},
["Jin'dos Griff"] = {
81011,
},
["High Priest Venoxis: Jin'do's Teleport"] = {
81012,
},
["Flammender Drachentritt"] = {
81014,
},
["Apply Quest Invis Zone 7"] = {
81018,
84684,
},
["Detect: Quest Invis Zone 7"] = {
81019,
84685,
},
["Petrified Giant 2"] = {
81025,
},
["Meeresplatschen"] = {
81026,
},
["Schattensengenfunke"] = {
81031,
},
["See Quest Invis 10"] = {
81032,
83936,
84891,
85088,
85355,
85484,
85805,
85808,
86835,
87006,
87176,
87424,
87468,
87690,
87820,
88144,
88475,
88582,
89536,
89699,
90836,
96876,
98538,
102399,
106471,
108844,
114735,
124237,
129212,
131436,
149130,
151349,
348618,
},
["Toxische Nova"] = {
81039,
},
["Sack Carry State"] = {
81041,
},
["Klingenschlitzer"] = {
81043,
135892,
},
["Schneller Schnapper"] = {
81045,
81046,
},
["Kochendes Brennen"] = {
81049,
},
["Versengender Stoß"] = {
81050,
164364,
470635,
},
["Laserschlag"] = {
81063,
81065,
81066,
81067,
144456,
},
["Taraks Ritual"] = {
81071,
},
["Echoschlag"] = {
81072,
},
["Zanzils Elixier fallenlassen"] = {
81078,
},
["Apply Quest Invis Zone 8"] = {
81079,
84705,
},
["Detect: Quest Invis Zone 8"] = {
81080,
84706,
},
["Ketten der Grausamkeit"] = {
81081,
81085,
},
["Trogg Mushroom Shield, Red (Arm)"] = {
81083,
},
["Trogg Mushroom Shield, White (Arm)"] = {
81084,
},
["Trogg Mushroom Shield, White (Back)"] = {
81086,
},
["Roter Nebel"] = {
81095,
81096,
84510,
214638,
302455,
1265789,
},
["Titanengriff: Zielstrebiger Furor"] = {
81099,
},
["Eisenfell"] = {
81122,
192081,
201629,
231070,
292601,
389157,
426512,
},
["Camera Transform - Vashj'ir Submarine"] = {
81124,
},
["Teleport Camera Vehicle"] = {
81129,
},
["Erdentladung"] = {
81133,
},
["Scharlachrote Geißel"] = {
81136,
81141,
},
["Groggy"] = {
81153,
},
["Battlefront Triage: Loot FX"] = {
81154,
},
["Baker Team Broadcast"] = {
81155,
},
["Chains A Lightning"] = {
81158,
},
["Chains A Steel"] = {
81159,
},
["Summon HORDE Submarine Camera Bunny"] = {
81160,
},
["Baker Team Broadcast Master"] = {
81161,
},
["Flammenbefehl"] = {
81171,
81186,
81188,
87578,
87579,
87582,
176753,
},
["Flame's Orders Stalker Visual"] = {
81172,
},
["Chains B Steel"] = {
81174,
},
["Chains B Lightning"] = {
81175,
},
["Chains C Steel"] = {
81176,
},
["Chains C Lightning"] = {
81177,
},
["Nebel der Erinnerung"] = {
81178,
},
["Federleicht"] = {
81179,
},
["Summon Zaela"] = {
81180,
},
["Summon Gorthul"] = {
81182,
},
["Nefariusthron"] = {
81183,
},
["Zwergenkohlenpfanne"] = {
81184,
},
["Zum Thron der Gezeiten teleportieren"] = {
81185,
81187,
},
["Cue Zaela to Approach"] = {
81189,
},
["Force Cue: Zaela Approach"] = {
81190,
},
["Unnachgiebige Qual"] = {
81193,
122832,
},
["Flammende Zerstörung"] = {
81194,
81527,
81528,
82131,
82132,
82133,
82722,
218642,
218650,
218654,
248763,
248765,
248766,
},
["Cue Zaela Quest Completion Comment"] = {
81197,
},
["Stromschlag"] = {
81198,
81272,
88427,
126350,
137604,
140301,
155201,
161769,
189509,
206642,
206647,
267013,
267278,
267521,
267526,
268020,
291132,
372980,
442324,
444247,
1231544,
1238947,
},
["Erhabener Großmeister der Lederverarbeitung"] = {
81200,
},
["Apply Quest Invis Zone 9"] = {
81201,
84710,
},
["Detect: Quest Invis Zone 9"] = {
81202,
84711,
},
["I am a Fake Flight Master"] = {
81204,
281877,
291836,
},
["Waldpfotenmal"] = {
81211,
},
["Millhouse Safe Check"] = {
81213,
},
["Welpen blenden"] = {
81214,
},
["Elementares Wachstum"] = {
81215,
},
["Verschwimmen"] = {
81216,
104409,
177566,
195450,
198589,
202818,
202819,
212800,
292222,
},
["Potion Hand"] = {
81217,
},
["Tigules Spezialmischung"] = {
81220,
},
["Mixtur anwenden"] = {
81221,
},
["Lorvarius' Whirly-wind, Clean"] = {
81222,
},
["Lorvarius' Whirly-wind, Red"] = {
81223,
},
["Silithidentoxin"] = {
81224,
},
["Lorvarius' Whirly-wind, Summoned Clean"] = {
81225,
},
["Whirly-wind Guardian Aura"] = {
81226,
},
["Runenauffrischung"] = {
81229,
193486,
197892,
},
["Door Break"] = {
81232,
},
["Absorb Fire Reverse Cast"] = {
81233,
},
["Keeshans Stirnband"] = {
81234,
},
["Ring Wyrm Knockback"] = {
81235,
},
["Ring Wyrm Charge"] = {
81237,
},
["Cosmetic - State Dead"] = {
81238,
},
["Apply Quest Invis Zone 10"] = {
81240,
81242,
84938,
96314,
},
["Detect: Quest Invis Zone 10"] = {
81241,
81255,
84937,
},
["Summon Keeshan's Riverboat"] = {
81243,
},
["Orc Carrying Logs"] = {
81245,
},
["Cosmetic - Desecration"] = {
81247,
},
["Cosmetic - Desecration (scale x0.5)"] = {
81250,
},
["Voller Fleisch"] = {
81252,
},
["Riverboat Trigger 01"] = {
81257,
},
["Riverboat Trigger 02"] = {
81258,
},
["Messner Boat Engine"] = {
81260,
},
["Riverboat Trigger 03"] = {
81263,
},
["Riverboat Trigger 04"] = {
81264,
},
["Riverboat Quest Credit"] = {
81265,
},
["Apply Quest Invis Zone 11"] = {
81266,
85038,
},
["Detect: Quest Invis Zone 11"] = {
81267,
85039,
},
["Update Player Aura"] = {
81270,
},
["Potion on Hip"] = {
81271,
},
["Staubteufel"] = {
81276,
270015,
270018,
},
["Blutschwall"] = {
81280,
269795,
269907,
269908,
269911,
269916,
269924,
272941,
272942,
278637,
278641,
},
["Pilzbewuchs"] = {
81281,
164717,
287402,
414091,
452699,
452702,
1242750,
1242753,
1242758,
1280213,
1295745,
1299484,
1299485,
1299486,
},
["Wildbret"] = {
81284,
},
["Mondschatten rufen"] = {
81293,
},
["Zeit für den Hammer"] = {
81295,
81296,
123974,
170615,
170618,
209229,
},
["Spinnenschwarm"] = {
81302,
440387,
},
["Fungusevolution"] = {
81304,
159666,
159692,
159702,
159715,
},
["Felsbeschuss"] = {
81305,
81306,
},
["Summon Fungal Horror"] = {
81307,
},
["Forcecast Summon Fungal Horror"] = {
81308,
},
["Höhleneinsturz"] = {
81309,
97380,
},
["Getting In With the Bloodsail: Set Bloodsail Faction Friendly"] = {
81310,
},
["Looks Like a Tauren Pirate to Me: Bossy's Sacrifice"] = {
81311,
},
["Looks Like a Tauren Pirate to Me: Bossy Death"] = {
81313,
},
["Looks Like a Tauren Pirate to Me: Create Hat"] = {
81315,
},
["Gruftpilzexplosion"] = {
81318,
},
["Knallpilzexplosion"] = {
81319,
},
["Knallpilz werfen"] = {
81320,
},
["Looks Like a Tauren Pirate to Me: Ride Vehicle Seat 1"] = {
81321,
},
["Looks Like a Tauren Pirate to Me: Ride Vehicle Seat 2"] = {
81322,
},
["Looks Like a Tauren Pirate to Me: Force Switch To 1"] = {
81323,
},
["Looks Like a Tauren Pirate to Me: Force Switch To 2"] = {
81324,
},
["Quest - Kick Seahorn's Head"] = {
81329,
},
["Macht der gefrorenen Ödnis"] = {
81333,
343252,
},
["CustomSpell03"] = {
81341,
212632,
},
["Zephyrium platzieren"] = {
81342,
81365,
82585,
},
["Close Escort: Earthen Catapult - FX Master"] = {
81344,
},
["Fernmeldeausrüstung der Bravo-Kompanie"] = {
81345,
},
["Swabbing Duty: Summon Stain"] = {
81346,
},
["Swabbing Duty: Summon Controller"] = {
81347,
},
["Deck schrubben"] = {
81349,
},
["Pillar Shake"] = {
81350,
},
["Gefallener Trogg"] = {
81352,
},
["Swabbing Duty: Mop Stain"] = {
81353,
},
["Hunter's Mark Aura"] = {
81355,
},
["Swabbing Duty: Credit"] = {
81357,
},
["Lovarius Return Ping"] = {
81359,
},
["Rockcandy Escort Credit"] = {
81360,
},
["Submarine Explosion 00"] = {
81364,
},
["Ablenkung"] = {
81366,
81369,
82578,
227513,
1220376,
1220377,
},
["Ablenkung erschaffen"] = {
81367,
211036,
},
["Ping Carriage"] = {
81368,
},
["Distraction Visual"] = {
81370,
},
["Chloroform"] = {
81371,
81372,
82579,
},
["Marschgepäck der Kompanie Bravo"] = {
81373,
81462,
82580,
82587,
},
["Prachtschwingengift"] = {
81376,
},
["Phase 21 - HORDE Neptulon Event"] = {
81377,
},
["Sprungstoß"] = {
81378,
},
["Der Schmerzhammer"] = {
81419,
},
["Jump 1"] = {
81421,
},
["Jump 2"] = {
81422,
},
["Jump 3"] = {
81423,
},
["Forcecast Gunship Jump 01"] = {
81424,
},
["Forcecast Gunship Jump 02"] = {
81425,
},
["Verstohlenheit entdecken"] = {
81426,
},
["Rhetorik"] = {
81427,
},
["Lied der Überzeugung"] = {
81428,
},
["Kaltherzig"] = {
81430,
288424,
288425,
288426,
356364,
},
["Summon Surface to Other Surface Transport"] = {
81432,
},
["The Bane of Many a Pirate: Summon Lime Thief"] = {
81443,
},
["Ping Mountaineer"] = {
81446,
},
["Despawn Jorgensen"] = {
81458,
},
["Macht der Erde"] = {
81459,
196302,
397221,
},
["Heftiger Stoß"] = {
81460,
},
["Staubsturm"] = {
81463,
81508,
107675,
107677,
107682,
340831,
340832,
412387,
412388,
412390,
412391,
},
["Generic Quest Invisibility 1 (Break on Combat)"] = {
81464,
},
["Ninja Teleport"] = {
81465,
},
["Ninja Teleport Effect"] = {
81466,
},
["Totauges Intuition"] = {
81471,
},
["Our Mortal Enemies: Summon Dead-Eye"] = {
81490,
},
["Speed Boost, Improved"] = {
81492,
},
["Slow Speed, Improved"] = {
81494,
},
["Apply Quest Invis Zone 12"] = {
81496,
85089,
},
["Detect: Quest Invis Zone 12"] = {
81497,
85090,
95468,
},
["Our Mortal Enemies: Dead-Eye Area Aura"] = {
81498,
},
["Our Mortal Enemies: Cancel Dead-Eye Area Aura"] = {
81501,
},
["Schlickumschichtungsgerät"] = {
81503,
},
["Schlick sprühen"] = {
81504,
298904,
301760,
},
["Raketengetriebender Unterstützungsschredder"] = {
81505,
},
["Feuer!"] = {
81506,
81541,
91737,
124521,
125611,
132971,
133364,
141844,
141845,
141846,
143219,
143220,
143222,
277963,
279654,
313286,
325266,
401286,
401378,
411227,
434051,
434114,
442363,
442364,
443908,
443909,
1214601,
1216521,
},
["Fire! Effect"] = {
81507,
81540,
},
["Cosmetic - Loot Sparkles (Mod Aura Vision 2)"] = {
81509,
},
["Bereit"] = {
81513,
255719,
271571,
272909,
285203,
290227,
290229,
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
["Zielen..."] = {
81514,
},
["Sammelpferch des Schwarzfels öffnen"] = {
81515,
},
["Onyxia Start Fight 1 Periodic"] = {
81516,
},
["Onyxia Start Fight 2 Effect"] = {
81517,
},
["Jump Jets"] = {
81518,
},
["Nazgrim Ice Shatter"] = {
81520,
},
["Ice Shard Shatter 00"] = {
81522,
},
["Ice Shard Shatter 01"] = {
81523,
},
["Ol' Blasty: Credit"] = {
81524,
},
["Erunak's Naga Retrival"] = {
81525,
},
["Bodenerschütterung"] = {
81530,
172774,
258199,
314524,
314530,
314540,
314546,
336127,
343125,
343131,
343132,
343134,
343137,
374427,
374428,
374429,
397338,
399065,
465828,
1270860,
},
["Periodically Refresh Naga Aura"] = {
81533,
},
["Päckchen süße Kieselsteine beschwören"] = {
81535,
},
["Blaze Periodic Trigger"] = {
81536,
82136,
82182,
},
["Angriffsboot der Blutsegelbukaniere"] = {
81537,
},
["Rockcandy Guardian Aura"] = {
81539,
},
["Chloroform genutzt"] = {
81544,
},
["Used Distraction"] = {
81545,
},
["Rockcandy Completion Ping"] = {
81546,
},
["Used Camo"] = {
81547,
},
["Mod Aura Vision, Quest Zone-Specific 01"] = {
81548,
91870,
92551,
94623,
},
["Respect for the Fallen: Loot FX - Feero Ironhand"] = {
81550,
},
["Camouflage abbrechen"] = {
81554,
},
["Cosmetic - Tree Fire 2 (With Sound)"] = {
81555,
},
["Befehle des Schattens"] = {
81556,
81557,
81558,
87574,
87575,
87583,
},
["Shadow's Orders Stalker Visual"] = {
81559,
},
["Phase 21 to Normal"] = {
81564,
},
["Absorb Shadow Reverse Cast"] = {
81565,
},
["Schatten absorbieren"] = {
81566,
},
["Zur Küste zurückkehren"] = {
81570,
274196,
274494,
},
["Entfesselte Schatten"] = {
81571,
325594,
},
["Prasselnder Atem"] = {
81573,
},
["Apply Quest Invis Zone 13"] = {
81580,
85319,
},
["Detect: Quest Invis Zone 13"] = {
81581,
85320,
},
["Nefarian Phase 2 Health Aura"] = {
81582,
},
["Apply Quest Invis Zone 14"] = {
81583,
85368,
},
["Detect: Quest Invis Zone 14"] = {
81584,
85369,
},
["Knochen schleudern"] = {
81586,
},
["Render's Valley Camera"] = {
81607,
},
["Steintroggnetz"] = {
81608,
},
["Naz'jar Camera Bunny Beam"] = {
81610,
},
["Summon Corrupting Adherent"] = {
81611,
81618,
82712,
82713,
},
["Krieger des Drachenmals beschwören"] = {
81612,
81647,
},
["Reverse Cast Ride Camera Bunny (Seat 2)"] = {
81616,
84311,
},
["Ride Camera - Seat 2"] = {
81617,
84687,
98709,
},
["Render's Valley Camera (Ride Aura)"] = {
81619,
},
["Detonation Quest Credit"] = {
81620,
},
["Teleport to Shalewind Canyon"] = {
81621,
},
["Close Escort: Summon Earthen Catapult"] = {
81622,
},
["Making Mutiny: Trigger 1"] = {
81623,
},
["Krieger des Drachenmals"] = {
81624,
},
["Verderbenden Kultisten beschwören"] = {
81628,
},
["Zähflüssiges Gift"] = {
81630,
},
["Render's Valley Explosion (BIG)"] = {
81631,
},
["Kristallbeschuss"] = {
81634,
81637,
81638,
86881,
92012,
162346,
162347,
162370,
162371,
216300,
216306,
216308,
452205,
452210,
452934,
454011,
1298266,
1298267,
1298268,
},
["Render's Valley Explosion (NUKE)"] = {
81639,
},
["Making Mutiny: Trigger 2"] = {
81640,
},
["Neptulon Beam 01"] = {
81641,
},
["Staubflegel"] = {
81642,
81643,
81644,
81646,
81652,
81673,
83856,
83857,
134556,
359829,
},
["Schamane des Drachenmals"] = {
81645,
},
["Force Cue: Summon Warrior Male"] = {
81649,
},
["Borstennacken"] = {
81653,
},
["Ungeschickter Schuss"] = {
81654,
},
["Smokey Skybox"] = {
81663,
},
["Dominion Determine Farthest Portal Stalker"] = {
81664,
},
["Summon Dominion Stalker (North)"] = {
81665,
},
["Force Cue: Summon Warrior Female"] = {
81676,
},
["Schamanen des Drachenmals beschwören"] = {
81684,
81686,
},
["Verderbendes Schmettern"] = {
81685,
81689,
},
["Force Cue: Summon Shaman Male"] = {
81687,
},
["Force Cue: Summon Shaman Female"] = {
81688,
},
["Schwunghorn"] = {
81691,
},
["Dragonmaw Warrior Released or Killed"] = {
81692,
},
["Dragonmaw Shaman Released or Killed"] = {
81693,
},
["Brashtide Crew: Transform John"] = {
81696,
},
["Brashtide Crew: Transform Shawn"] = {
81697,
},
["Brashtide Crew: Transform Mary"] = {
81698,
},
["Brashtide Crew: Transform Back to Human"] = {
81699,
},
["Erzengel"] = {
81700,
84594,
197862,
},
["Gerblösung"] = {
81702,
81704,
},
["Tanning Solution Periodic Trigger"] = {
81703,
},
["Skalpschneider"] = {
81705,
},
["Giftige Wut"] = {
81706,
},
["Dominion Portal Beam"] = {
81709,
},
["Fraktur"] = {
81710,
81711,
146744,
146899,
146901,
146906,
147200,
147201,
147202,
147203,
148513,
148514,
170892,
170893,
170894,
225919,
225921,
263642,
370763,
385331,
427361,
1222337,
1222365,
1241833,
1241837,
1241856,
1241908,
1241940,
1241999,
1242224,
1242257,
},
["Doomsday Messenger Visual"] = {
81712,
81718,
81719,
81721,
81723,
81726,
81727,
81728,
81729,
81731,
81732,
81733,
81734,
81735,
81736,
81737,
81738,
81739,
81740,
81741,
1273363,
1273364,
},
["Verderbtheit"] = {
81713,
},
["Verstärkte bio-optische Umnietbrille"] = {
81714,
},
["Spezialisierte bio-optische Umnietbrille"] = {
81715,
},
["Tödliche bio-optische Umnietbrille"] = {
81716,
},
["Generic Quest Invisibility 14"] = {
81717,
86877,
},
["Energiegeladene bio-optische Umnietbrille"] = {
81720,
},
["Agile bio-optische Umnietbrille"] = {
81722,
},
["Tarnende bio-optische Umnietbrille"] = {
81724,
},
["Leichte bio-optische Umnietbrille"] = {
81725,
},
["Generic Quest Invisibility Detection 14"] = {
81742,
},
["Doublerum: Apply Phase Aura with Boom"] = {
81743,
},
["Horde"] = {
81744,
193864,
195838,
244530,
245597,
285861,
},
["Summon Dominion Stalker (East)"] = {
81745,
},
["Summon Dominion Stalker (South)"] = {
81746,
},
["Summon Dominion Stalker (West)"] = {
81747,
},
["Allianz"] = {
81748,
193863,
195843,
227577,
244529,
273398,
285860,
},
["Abbitte"] = {
81749,
81751,
94472,
194384,
195178,
292010,
292011,
451513,
451577,
451769,
},
["Dominion Portal Trigger"] = {
81752,
},
["Vergossenes Bltu des Alten Gottes"] = {
81757,
},
["Cosmetic Rope"] = {
81759,
87926,
},
["Vergossenes Blut des Alten Gottes"] = {
81761,
81771,
},
["Laternenschein"] = {
81767,
},
["Worgen Combat Transform FX"] = {
81768,
108142,
},
["Static Sound"] = {
81769,
},
["Donnerstein"] = {
81770,
},
["Überstunden"] = {
81772,
},
["Finale Explosion"] = {
81774,
},
["Verderbter Biss"] = {
81775,
81777,
102224,
102226,
260147,
},
["Barriere von Ilgalar öffnen"] = {
81776,
},
["Trial of the Crypt: Set Argent Dawn Faction To Min Revered"] = {
81778,
},
["Summon Wyvern"] = {
81779,
},
["Force Cast Summon Wyvern"] = {
81780,
},
["Damsel's Bad Luck: Summon Boarding Bunny"] = {
81783,
},
["Damsel's Bad Luck: Summon Disembarking Bunny"] = {
81784,
},
["Damsel's Bad Luck: Force Board"] = {
81785,
},
["Damsel's Bad Luck: Force Disembark"] = {
81786,
},
["Damsel's Bad Luck: Rope Visual"] = {
81787,
},
["Damsel's Bad Luck: Force Rope"] = {
81788,
},
["Damsel's Bad Luck: Cancel Rope"] = {
81789,
},
["Für Gilneas!"] = {
81790,
},
["Doane Credit"] = {
81791,
},
["Detect: Quest Invis Zone 15"] = {
81794,
85513,
},
["Apply Quest Invis Zone 15"] = {
81795,
85514,
},
["Teleport (LF)"] = {
81796,
},
["Teleport (RF)"] = {
81798,
},
["Teleport (RB)"] = {
81799,
},
["Teleport (LB)"] = {
81800,
},
["Schlagansturm"] = {
81801,
81816,
81828,
},
["Detect: Quest Invis Zone 16"] = {
81804,
85598,
},
["Apply Quest Invis Zone 16"] = {
81805,
81806,
85599,
},
["Belagerungspanzer der Kompanie Bravo beschwören"] = {
81808,
},
["Earth Beam"] = {
81810,
},
["Summon Spirit of Farseer Gadra Timer Aura"] = {
81811,
},
["Spirit Vision 3"] = {
81812,
},
["Make Interactible Cone"] = {
81813,
},
["AoBB: Cannon Fire NE 01"] = {
81815,
},
["AoBB: Cannon Fire NE 02"] = {
81818,
},
["AoBB: Cannon Fire NE 03"] = {
81819,
},
["Reverse Cast Ride Camera Bunny (Seat 3)"] = {
81820,
84301,
},
["AoBB: Cannon Fire NW 01"] = {
81821,
},
["AoBB: Cannon Fire NW 02"] = {
81822,
},
["AoBB: Cannon Fire NW 03"] = {
81823,
},
["Ride Camera - Seat 3"] = {
81824,
84780,
98707,
},
["AoBB: Cannon Fire SW 01"] = {
81825,
},
["AoBB: Cannon Fire SW 02"] = {
81826,
},
["AoBB: Cannon Fire SW 03"] = {
81827,
},
["Verderbnis: Krankheit"] = {
81829,
81831,
82235,
},
["Cosmetic - Deepholm Lightning Beam Channel Test 08"] = {
81832,
},
["AoBB: Cannon Fire from Cape"] = {
81833,
},
["Face Random Direction"] = {
81834,
},
["Cosmetic - Deepholm Lightning Beam Channel Test 10"] = {
81835,
},
["Verderbnis: Beschleunigung"] = {
81836,
81943,
},
["Cosmetic - Deepholm Lightning Beam Channel Test 12"] = {
81837,
},
["Thrashing Charge Teleport"] = {
81838,
81839,
81864,
},
["Ride Submarine Chase Vehicle"] = {
81849,
},
["Seehorns Spalten"] = {
81850,
},
["Cosmetic - Deepholm Lightning Beam Channel Test 15"] = {
81859,
},
["Alliance Submarine Camera Tracking Beam"] = {
81860,
},
["Cosmetic - Deepholm Lightning Beam Channel Test 17"] = {
81862,
},
["Anim Kit Replacement"] = {
81865,
},
["Horde Submarine Camera Tracking Beam"] = {
81867,
},
["Summon Hippogryph"] = {
81877,
},
["Kill Credit Blackrock Invader"] = {
81878,
},
["Update Interactions"] = {
81882,
94482,
95926,
107829,
111845,
125433,
134730,
161006,
186527,
},
["The Final Voyage of the Brashtide: Summon Wind Rider"] = {
81883,
},
["Final Voyage of the Brashtide: Explosives Impact"] = {
81885,
},
["Handbomben werfen"] = {
81886,
},
["Nach Beutebucht zurückkehren"] = {
81887,
311705,
},
["Summon Camera Channel Test Case"] = {
81889,
},
["Final Voyage of the Brashtide: Force AoBB Phase"] = {
81890,
},
["Final Voyage of the Brashtide: Strip AoBB Phase Aura"] = {
81891,
},
["Cosmetic - Deepholm Lightning Beam Channel Test 19"] = {
81892,
},
["Cosmetic - Deepholm Lightning Beam Channel Test 21"] = {
81893,
},
["Final Voyage of the Brashtide: Explosives Effect"] = {
81895,
},
["Wyvern Exit Spell"] = {
81896,
},
["Apply Quest Invis Zone 17"] = {
81897,
},
["Detect: Quest Invis Zone 17"] = {
81898,
},
["Bloodsail's End: Summon Explosion 01"] = {
81909,
},
["Bloodsail's End: Huge Explosion"] = {
81912,
},
["Bloodsail's End: Summon Explosion 02"] = {
81916,
},
["Bloodsail's End: Summon Explosion 03"] = {
81918,
},
["Bloodsail's End: Summon Explosion 04"] = {
81920,
},
["Bloodsail's End: Summon Explosion 05"] = {
81921,
},
["Bloodsail's End: Summon Explosion 06"] = {
81922,
},
["Bloodsail's End: Summon Explosion 07"] = {
81923,
},
["Bloodsail's End: Summon Explosion 08"] = {
81924,
},
["Bloodsail's End: Summon Explosion 09"] = {
81925,
},
["Bloodsail's End: Summon Explosion 10"] = {
81926,
},
["Seat 2"] = {
81927,
236859,
},
["Force Cast Seat 2"] = {
81928,
},
["Gnomisches Röntgenzielfernrohr"] = {
81932,
84428,
},
["R19-Bedrohungsfinder"] = {
81933,
84408,
},
["Sicherungshebelentfernungssatz"] = {
81934,
84410,
},
["Persönlicher Weltenzerstörer"] = {
81937,
84412,
},
["Himmelszorn"] = {
81939,
81940,
81941,
81942,
214514,
462854,
465660,
465661,
},
["Voodoobewegung"] = {
81944,
},
["Betäubendes Anspringen"] = {
81949,
81957,
},
["Summon Personal Guardian (Friendly)"] = {
81950,
},
["Reverse Cast Ride - Seat 2"] = {
81951,
},
["Ride Submarine Chase Vehicle - Seat 2"] = {
81952,
},
["Dunkelflamme beschwören"] = {
81953,
82097,
},
["Verderbter Erdschild"] = {
81954,
},
["Showdown Phase Shift"] = {
81955,
},
["Cosmetic - Panic Arms"] = {
81959,
},
["Bloodsail's End: Summon Explosion Self"] = {
81963,
},
["Free Wil'hai: Shrunken Tentacle Horror - Constrict Cover"] = {
81965,
},
["Rope 1"] = {
81974,
},
["Bloodsail's End: Stun Self"] = {
81981,
},
["Bloodsail's End: Spacer Aura"] = {
81986,
},
["Bloodsail's End: Teleport"] = {
81991,
},
["Rope 2"] = {
81992,
},
["Summon Personal Guardian (Keeshan)"] = {
82002,
82091,
},
["Summon Personal Guardian (Messner)"] = {
82004,
82090,
},
["Summon Personal Guardian (Jorgensen)"] = {
82005,
82089,
},
["Summon Personal Guardian (Danforth)"] = {
82007,
82088,
},
["Summon Personal Guardian (Krakauer)"] = {
82008,
82087,
},
["Showdown"] = {
82010,
82086,
},
["Oberklasse"] = {
82020,
},
["Player Summon Naga HORDE"] = {
82021,
},
["Final Confrontation: Ultimate Footbomb Uniform Aura 01"] = {
82022,
},
["Final Confrontation: Ultimate Footbomb Uniform Aura 02"] = {
82023,
},
["Taking Care of Business: Sassy's Incentive"] = {
82025,
},
["Bloodsail's End: Summon Yell"] = {
82026,
},
["Close Escort: Summon Needlerock Pummeller"] = {
82027,
},
["Voodoojuju"] = {
82028,
},
["Stalvan rufen"] = {
82029,
},
["Teufelszornomanie"] = {
82033,
},
["Rückgratbrecher"] = {
82036,
82040,
},
["Something that Burns: Summon Magmatooth"] = {
82043,
},
["Goldmines Feuertotem"] = {
82044,
},
["Katapult der Irdenen"] = {
82046,
82261,
},
["Vertex Color Black (100%)"] = {
82047,
},
["Mor'ghors Schmettern"] = {
82048,
82049,
82050,
},
["Bloodsail's End: Summon Wind Rider"] = {
82051,
},
["Target Warning"] = {
82052,
},
["Bloodsail's End: Sleeping"] = {
82054,
},
["Summon Oliver Harris"] = {
82055,
},
["Summon Jitters"] = {
82056,
},
["Summon Guillotine"] = {
82057,
},
["Harris' Ampulle"] = {
82058,
294343,
},
["Apply Quest Invis Zone 18"] = {
82059,
},
["Detect: Quest Invis Zone 18"] = {
82060,
},
["Bravo Company Broadcast"] = {
82065,
},
["Dunkelflamme rufen"] = {
82066,
},
["Darkblaze Transform"] = {
82067,
},
["Dunkelflamme"] = {
82068,
},
["Schwarzflamme"] = {
82069,
},
["Stitches Attacks - Fire Skybox"] = {
82071,
},
["Darkblaze Defeated"] = {
82077,
},
["Clear Darkblaze Aura"] = {
82092,
},
["Summon Periscope Vehicle"] = {
82093,
},
["Trigger to Keeshan"] = {
82095,
},
["Darkblaze Kill Credit"] = {
82096,
},
["Mount Darkblaze"] = {
82098,
},
["Apply Quest Invis Zone 19"] = {
82099,
},
["Detect: Quest Invis Zone 19"] = {
82100,
},
["Earth Shake"] = {
82102,
},
["Sub Camera Beam"] = {
82103,
},
["Shandris' Mark"] = {
82108,
},
["Flammende Säule der Zerstörung"] = {
82119,
},
["Shadra Taunt Aura"] = {
82121,
},
["Taunt Pulse"] = {
82122,
},
["Verderbnis: Missbildung"] = {
82125,
82167,
},
["Hilferuf"] = {
82137,
149218,
158590,
173233,
186668,
218535,
235310,
249306,
292217,
299784,
299903,
325716,
330039,
338471,
342378,
364986,
444808,
444836,
444918,
445126,
445312,
448251,
449830,
449837,
463103,
463110,
1227400,
1318983,
},
["Erdenrufer Torunskar beschwören"] = {
82138,
},
["Therazane Ping 000"] = {
82141,
},
["Therazane Ping 000, Master"] = {
82142,
},
["Therazane Ping 001"] = {
82143,
},
["Therazane Ping 001, Master"] = {
82144,
},
["Therazane Ping 002"] = {
82145,
},
["Therazane Ping 002, Master"] = {
82146,
},
["Therazane Ping 003"] = {
82147,
},
["Therazane Ping 003, Master"] = {
82148,
},
["Therazane Ping 004"] = {
82149,
},
["Therazane Ping 004, Master"] = {
82150,
},
["Therazane Ping 005"] = {
82152,
},
["Therazane Ping 005, Master"] = {
82153,
},
["Therazane Ping 006"] = {
82154,
},
["Therazane Ping 006, Master"] = {
82155,
},
["Therazane Ping 007"] = {
82156,
},
["Therazane Ping 007, Master"] = {
82157,
},
["Therazane Ping 008"] = {
82159,
},
["Therazane Ping 008, Master"] = {
82160,
},
["Therazane Ping 009"] = {
82161,
},
["Therazane Ping 009, Master"] = {
82162,
},
["Therazane Ping 010"] = {
82164,
},
["Therazane Ping 010, Master"] = {
82165,
},
["Verankert"] = {
82166,
262924,
262925,
262930,
269509,
269649,
274885,
279091,
336153,
336154,
},
["Gebet der Mondgöttin"] = {
82169,
88813,
1270773,
},
["Verderbnis: Vollendet"] = {
82170,
},
["Elunes Reaktion"] = {
82171,
1270774,
},
["Elune's Response Effect"] = {
82172,
},
["Entwaffneter mechanischer Begleiter"] = {
82173,
84413,
},
["Flaming Flask"] = {
82178,
},
["Rückenmarkseinspritzung"] = {
82184,
82200,
},
["Manaschlucker Z50"] = {
82186,
},
["Summon Beetle"] = {
82188,
82190,
},
["Verderbnis: Absolut"] = {
82193,
},
["Soothing Incense Cloud"] = {
82194,
82198,
82199,
},
["Heulen der Dunkelheit"] = {
82195,
82197,
82203,
82425,
82533,
},
["Verwundender Sturzflug"] = {
82202,
391308,
},
["Junioringenieur"] = {
82204,
},
["Explosive Bolzen"] = {
82207,
},
["Stone Dragon Attack Me Ping"] = {
82208,
},
["Soothing Incense Threat Transfer Reaction"] = {
82211,
},
["Spared From Madness: Summon Berrin"] = {
82212,
},
["Spared From Madness: Summon Junis"] = {
82213,
},
["Spared From Madness: Summon Osborn"] = {
82214,
},
["Stone Drake Ping Master"] = {
82222,
},
["Zum Rebellenlager teleportieren"] = {
82223,
},
["Ogerklingenstampfen"] = {
82228,
82248,
82249,
82250,
},
["Naz'jar vs. Sub 00"] = {
82229,
},
["Force Player to Summon Guillotine"] = {
82231,
},
["Generic Quest Invisibility 1 Cancel (CURRENT TARGET)"] = {
82232,
},
["A Lashtail Hatchling: Approach Basilisk Meat"] = {
82233,
},
["Force Player to Summon Oliver Harris"] = {
82234,
},
["Force Player to Summon Jitters"] = {
82236,
},
["Update Phase Shift"] = {
82238,
134715,
384178,
1216840,
1285945,
1299477,
},
["Chapter III Phase Shift Aura"] = {
82239,
},
["Ogreblade Smash"] = {
82247,
},
["Camera Transform - Vashj'ir - Naz'jar vs Submarine"] = {
82251,
},
["Resonanzkristall schlagen"] = {
82260,
},
["Jitters ersticken"] = {
82262,
},
["Verschmolzene Seelen"] = {
82263,
230251,
230254,
},
["Duskwood - Choked By Sven"] = {
82266,
},
["Emerine beschwören"] = {
82269,
},
["Strip See Quest Invis 1"] = {
82270,
},
["Summon Zaela Finale and Update Invis"] = {
82273,
},
["Summon Krogg Finale"] = {
82274,
},
["Generic - Dummy to Demon Creator"] = {
82279,
},
["Update Phase Shift and Summon NPCs"] = {
82283,
},
["Elementare Stasis"] = {
82285,
},
["Cry For The Moon - Regain Quest Invis Detection"] = {
82286,
},
["Gekühlt"] = {
82287,
141371,
},
["Raven Hill Questgiver Vision (Quest 01)"] = {
82288,
},
["Raven Hill Questgiver Vision (Quest 02)"] = {
82289,
},
["Player Cues Garrosh 01"] = {
82290,
},
["Player Cues Garrosh 02"] = {
82291,
},
["Force Garrosh Cue 01"] = {
82292,
},
["Cry For The Moon Quest Invis - Accept Cancel"] = {
82293,
},
["Katapult abfeuern"] = {
82294,
124017,
243874,
},
["Flying Drake Death"] = {
82295,
},
["Force Garrosh Cue 02"] = {
82296,
},
["Explodierender Donnerstein"] = {
82297,
},
["Keep Them off the Front: Fire Catapult - NPC A"] = {
82298,
},
["Eiterblut"] = {
82299,
82337,
263225,
263227,
263334,
269301,
269303,
300965,
},
["Alliance Sub Camera Bunny Beam"] = {
82302,
},
["Reverse Cast Ride - Seat 2 - Generic"] = {
82315,
},
["Ride Vehicle - Seat 2 - From Generic Reverse Cast"] = {
82316,
},
["A Lashtail Hatchling: Approach Buried Fetish (A)"] = {
82323,
},
["A Lashtail Hatchling: Create Fetish (A)"] = {
82324,
},
["Cue Dragonmaw Minions to Despawn"] = {
82325,
},
["A Lashtail Hatchling: Fetish in Mouth Visual (A)"] = {
82328,
},
["Teleport (Earth)"] = {
82329,
},
["Teleport (Air)"] = {
82330,
},
["Teleport (Fire)"] = {
82331,
},
["Teleport (Water)"] = {
82332,
},
["Geeitertes Blut"] = {
82333,
},
["Orc Carrying Stone Block"] = {
82334,
},
["Bloodlord Mandokir: Summon Mandokir Running (A)"] = {
82340,
},
["Generic Quest Invisibility 4"] = {
82343,
},
["Merge Health"] = {
82344,
},
["Keep Them off the Front: Fire Catapult - NPC B"] = {
82351,
},
["Shadow Siphon"] = {
82354,
82355,
},
["Corruption of the Old God Visual"] = {
82356,
},
["Zufriedenheit"] = {
82357,
},
["Generic Quest Invisibility 6"] = {
82358,
},
["Deactivated"] = {
82360,
},
["Unterwasseratmung"] = {
82367,
},
["Muddy"] = {
82383,
},
["Energieflux beschwören"] = {
82385,
90739,
},
["Herzstillstand"] = {
82393,
},
["Post-Sub Drown Effect"] = {
82398,
},
["See Raptor: Teleport Out A"] = {
82399,
},
["Transfer to Neptulon Event - Alliance"] = {
82400,
},
["See Raptor: Teleport Out H"] = {
82401,
},
["Magnetisiert!"] = {
82403,
},
["See Raptor: Teleport Out Master"] = {
82404,
},
["Cosmetic - Chain Lightning (single)(long pre-cast)"] = {
82405,
},
["Umgekehrter Schild"] = {
82406,
},
["Schmerzhafter Schock"] = {
82407,
},
["Entkräftender Strahl"] = {
82411,
155504,
155505,
324744,
346257,
364030,
369983,
},
["Verfinsterte Geschöpfe"] = {
82414,
82433,
},
["Dämpfende Welle"] = {
82415,
},
["Flying Drake Death, Ground"] = {
82418,
},
["Post-Sub Drown Effect (Alliance)"] = {
82440,
},
["Teleport Alliance Camera Vehicle 01"] = {
82449,
},
["Dragonmaw Portal to Orgrimmar"] = {
82450,
},
["Transform Eye Tentacle"] = {
82451,
},
["Therazane Audience Credit"] = {
82453,
},
["Portal to Orgrimmar Visual"] = {
82454,
},
["Summon Riverboat"] = {
82457,
},
["Sprout No More: Ground Eruption then Despawn Aura"] = {
82458,
},
["Dragonmaw Port Celebration"] = {
82472,
},
["Dragonmaw Portal Visibility"] = {
82477,
},
["Above My Pay Grade: Taxi Flight"] = {
82501,
},
["Grabungsstätte der Forscherliga: Flug"] = {
82504,
},
["Fünfzig Peitschenhiebe"] = {
82506,
},
["Chos Angriff"] = {
82518,
86028,
},
["Fünf Peitschenhiebe"] = {
82522,
},
["Galls Angriff"] = {
82523,
86029,
},
["Furor des Cho'gall"] = {
82524,
86027,
},
["Cosmetic - Earth Channel (Omni w/World effects)"] = {
82526,
},
["Submarine Bubbles Sideways"] = {
82527,
},
["Versteinernder Schlag"] = {
82528,
82534,
118514,
},
["Einhüllende Dunkelheit"] = {
82531,
125760,
220308,
287876,
404171,
404173,
404176,
1226844,
1244997,
1264505,
1264522,
},
["Sprout No More: Summon War Guardian"] = {
82535,
},
["Kriegswächter"] = {
82537,
},
["OLD_Kill Command"] = {
82538,
},
["Maywikis Fetisch"] = {
82540,
},
["Unversehrbarkeit des Zwielichts"] = {
82548,
},
["Summon Zoltrik + Drake"] = {
82553,
},
["Boulder Aura"] = {
82555,
82556,
},
["Camera Channel Beam"] = {
82557,
106506,
},
["Canyon Ettin Spawn Spell"] = {
82558,
},
["Canyon Ettin Despawns"] = {
82561,
},
["Fleisch schneiden"] = {
82563,
106020,
167133,
442615,
1226037,
},
["Lift Boulder Ride"] = {
82566,
},
["Generic Guardian Aura, Trigger 98"] = {
82568,
},
["Make Pet Wait"] = {
82569,
},
["Make Pet Follow"] = {
82570,
},
["Cosmetic - Shaman Rocks"] = {
82571,
},
["Twilight Snare North"] = {
82572,
},
["Twilight Snare West"] = {
82573,
},
["Twilight Snare South"] = {
82574,
},
["Twilight Snare East"] = {
82575,
},
["Twilight Snare Beam"] = {
82576,
},
["Reverse Cast Ride Camera Bunny (Seat 4)"] = {
82581,
84318,
},
["Ride Camera - Seat 4"] = {
82582,
94066,
},
["Kraken Camera Bunny Beam"] = {
82583,
},
["Ride Vehicle (Kraken vs Neptulon)"] = {
82584,
},
["Steindrachen beschwören"] = {
82586,
90287,
},
["Rauchqualmbomben"] = {
82589,
},
["Forcecast Summon Drakes"] = {
82590,
},
["Cancel Bravo Company Field Kit"] = {
82591,
82592,
},
["Miese Laune"] = {
82604,
},
["High Priest Venoxis: Summon Balloon (H)"] = {
82605,
},
["High Priest Venoxis: Summon Plane (A)"] = {
82606,
},
["High Priest Venoxis: Teleport Out A"] = {
82607,
},
["Doppeldecker der Forscherliga"] = {
82609,
},
["Stachelebersturm"] = {
82610,
},
["Rächender Stoß"] = {
82611,
},
["Orc Carrying Hay Bail"] = {
82612,
},
["Bailing Hay"] = {
82614,
},
["Fokussierter Schlag"] = {
82615,
245331,
265371,
472047,
},
["Fokussierte Schläge"] = {
82616,
124982,
124983,
255628,
255632,
},
["Portal to Dragonmaw Visual"] = {
82620,
},
["Orgrimmar Portal to Dragonmaw"] = {
82621,
},
["Seuche der Zeitalter"] = {
82622,
82637,
82640,
},
["Rescue the Stonefather... and Flint: Left Hand Chains"] = {
82623,
},
["Rescue the Stonefather... and Flint: Right Hand Chains"] = {
82624,
},
["Geerdeter Plasmaschild"] = {
82626,
84427,
},
["Forcecast Despawn Trigger"] = {
82628,
},
["Angriffsbonus des Turms"] = {
82629,
},
["Blut der Alten Gottes verzehren"] = {
82630,
82634,
82659,
},
["Aegis der Flamme"] = {
82631,
},
["Flammender Sprung"] = {
82635,
},
["Aufsteigende Flammen"] = {
82636,
82639,
82643,
163284,
282037,
},
["Sauranok is Visible"] = {
82638,
},
["Flammender Schleim"] = {
82644,
94730,
},
["Elementiumdrachling"] = {
82645,
84418,
},
["Be Raptor: Freeze Hatchling"] = {
82646,
},
["Weather - Heavy Rain"] = {
82651,
},
["Ride Vehicle (Force Owner to Ride, No Restrictions)"] = {
82653,
88197,
},
["Brennendes Blut"] = {
82660,
82662,
96326,
96330,
98957,
105401,
105408,
131040,
143781,
143782,
143783,
143784,
213686,
238988,
353236,
390213,
},
["Flammengetränkt"] = {
82663,
413977,
},
["Herz aus Eis"] = {
82665,
82667,
299818,
1247799,
},
["Frostbeseelt"] = {
82666,
},
["Klingenschildstachel"] = {
82671,
},
["Defekten Teleporter nutzen"] = {
82674,
1220498,
},
["Teleport (DND)"] = {
82677,
82678,
82679,
82680,
82681,
94962,
95063,
95064,
95065,
95066,
95067,
95068,
95069,
95070,
95071,
95072,
95073,
95074,
95075,
95076,
95077,
95078,
95079,
95080,
95081,
95082,
95083,
95084,
95085,
95086,
95087,
95088,
95089,
95090,
95091,
95092,
95093,
95094,
95095,
95096,
95097,
95098,
95099,
95100,
95101,
95102,
95103,
95104,
95105,
95106,
95107,
95108,
95109,
95110,
95111,
95112,
95113,
95114,
95115,
95116,
95117,
95118,
95119,
95120,
95121,
95122,
95123,
95124,
95125,
95126,
95127,
95128,
95129,
95130,
95131,
95132,
95133,
95134,
95135,
95136,
95137,
95138,
95139,
95140,
95141,
95142,
95143,
95144,
95145,
95146,
95147,
95148,
95149,
95150,
95151,
95152,
95153,
95154,
95155,
95156,
95157,
95158,
95159,
95160,
95161,
95162,
147465,
147467,
147468,
147469,
147470,
147471,
147472,
147473,
147475,
210765,
210767,
210771,
210775,
210776,
210778,
210782,
210785,
210793,
},
["Ring des Frosts"] = {
82691,
91264,
96197,
96369,
113724,
136511,
140376,
140384,
221701,
258406,
321329,
},
["Dynamit schleudern"] = {
82698,
},
["Wasserbombe"] = {
82699,
82700,
147529,
147594,
147599,
182706,
182707,
182708,
182709,
207002,
207003,
207040,
289036,
309021,
405555,
405619,
},
["Landmine detonieren"] = {
82702,
},
["Sog der Gezeiten"] = {
82703,
},
["Schnappen und stoßen"] = {
82704,
},
["Pips Mixtur"] = {
82705,
91106,
},
["Tiefschlaf"] = {
82706,
98655,
169668,
},
["Placeholder's Teleport Start"] = {
82709,
128799,
301011,
},
["Schleimkappe"] = {
82710,
},
["In die Schatten flüchten"] = {
82715,
},
["Wasserlinge beschwören"] = {
82718,
},
["Spawn Waterling"] = {
82719,
},
["Reverse Cast Ride Vehicle (HC) on Demon Creator"] = {
82721,
203470,
},
["Auge des Sturms"] = {
82724,
89107,
136824,
192304,
192305,
200682,
200715,
200901,
200902,
200906,
200911,
203955,
203963,
211127,
295919,
296393,
300498,
300499,
376129,
381708,
394938,
404584,
420610,
1323050,
},
["Zwielichtbombardement"] = {
82725,
82743,
1218604,
1218605,
1218609,
},
["Twilight Strafe Master"] = {
82727,
},
["Zwielichtflammenatem"] = {
82730,
85349,
},
["Twilight Flame Breath Aura"] = {
82740,
85350,
},
["Twilight Flame Breath Timer"] = {
82741,
},
["Versiegelte Lippen"] = {
82744,
},
["Vergletscherung"] = {
82746,
92548,
388316,
388379,
388381,
388459,
391804,
1247798,
},
["Die Axt der irdischen Trennung"] = {
82747,
},
["Serum der Folter"] = {
82750,
93585,
277111,
},
["Hydrolanze"] = {
82752,
106097,
106098,
106241,
106250,
125988,
396904,
396906,
397801,
397888,
},
["Aderlassritual"] = {
82753,
93587,
},
["Vicious Leeches"] = {
82754,
},
["Bösartige Egel beschwören"] = {
82757,
},
["Twilight Flame Breath Timer, Short"] = {
82758,
},
["Mixtur der genutzten Wut"] = {
82759,
},
["Leviathansprung"] = {
82761,
},
["Infektiöse Seuche"] = {
82768,
82769,
},
["Flight Start Trigger"] = {
82770,
},
["Deepholm - Stormstone Visual"] = {
82771,
82780,
},
["Gefroren"] = {
82772,
125234,
149939,
150464,
150465,
150466,
151107,
154817,
165266,
174050,
174955,
},
["Flight Start Yell Trigger"] = {
82773,
},
["Erhabener Ingenieursgroßmeister"] = {
82775,
},
["Drachenwechsel!"] = {
82776,
82779,
93807,
93808,
},
["Flammensog"] = {
82777,
88558,
100794,
100795,
424510,
},
["Reverse Cast Ride Vehicle, Seat 2"] = {
82778,
106617,
},
["Recover the Fallen: Loot FX"] = {
82781,
},
["Komisches Gefühl"] = {
82783,
},
["Einen für Unterwegs"] = {
82784,
},
["Gummiartig"] = {
82785,
},
["Naz'jar's Beam 01"] = {
82787,
},
["Clevere Pflanzenverkleidung"] = {
82788,
},
["Mouth Tunnel"] = {
82790,
},
["Krokilisken rufen"] = {
82791,
},
["Falken rufen"] = {
82792,
},
["Gabelfeuerschuss"] = {
82794,
277113,
},
["Sehr schwer verbrannt"] = {
82795,
},
["Sensenklaue"] = {
82796,
},
["Sprungbiss"] = {
82797,
248471,
},
["Die Bilder in meinem Kopf!"] = {
82798,
},
["Potente Murlocpheromone"] = {
82799,
},
["Spitzhacke des Großknechts"] = {
82801,
},
["Peitschenhagel"] = {
82802,
82803,
207658,
207659,
415568,
415570,
},
["Anduin Wrynn Quest Invis"] = {
82804,
},
["Murloc Pheromone Mass Trigger"] = {
82805,
},
["Den Prinz eskortiert"] = {
82806,
},
["Pracht"] = {
82807,
82808,
},
["Anduin in Throne Room"] = {
82809,
},
["Wilde Spore"] = {
82810,
},
["Verderbte Träume"] = {
82811,
},
["Wind-devil Escort Credit"] = {
82814,
},
["Eisige Vergeltung"] = {
82817,
},
["Face Away From Current Target"] = {
82818,
},
["Face Away From Me"] = {
82819,
},
["Unsichtbarkeitsfeld"] = {
82820,
84348,
84424,
},
["Summon Anduin [Throne Room]"] = {
82823,
},
["Recover the Fallen: Summon Laughing Sister's Corpse"] = {
82824,
},
["Force Player to Update Auras"] = {
82826,
103068,
},
["Call Lightning Impact"] = {
82827,
},
["Erstickender Staub"] = {
82829,
192799,
192800,
},
["Zerschmetternder Schlag"] = {
82830,
158664,
319380,
335308,
355063,
},
["Dust Explosion State"] = {
82831,
},
["Giftkunde"] = {
82832,
82833,
},
["Sand Vortex (Double w/ Offset)"] = {
82835,
},
["Verwundbar"] = {
82840,
118676,
124802,
179512,
229495,
238247,
286004,
286186,
307197,
373702,
373705,
1253045,
1289510,
1292190,
},
["Felsschlag"] = {
82841,
231086,
231124,
406031,
406035,
406667,
406683,
},
["Ride Rocket Rescue Balloon"] = {
82842,
},
["Uldum Lightning Storm Cloud (Large)"] = {
82843,
},
["Toxischer Schuss"] = {
82844,
},
["The Axe of Earthly Sundering: Axe Return"] = {
82845,
},
["Visionen von Agamaggan"] = {
82846,
},
["Massakrieren"] = {
82848,
},
["Cosmetic - Target Impact Emote - Point (Animation Only)"] = {
82849,
},
["Flammendes Fixieren"] = {
82850,
},
["One With the Ground: Summon Ground Vehicle"] = {
82852,
},
["Eins mit dem Boden"] = {
82853,
},
["Feldstörung"] = {
82854,
},
["Einfach blendend"] = {
82855,
},
["Infernosprung"] = {
82856,
82857,
87645,
87647,
87650,
87653,
},
["Infernoansturm"] = {
82859,
82860,
88579,
119299,
119405,
},
["Summon Stickbone Berserker"] = {
82861,
},
["One With the Ground: Ground Vehicle Burrow Aura"] = {
82863,
},
["Impaling Slam Protection"] = {
82864,
},
["Luftelementarverwandlung"] = {
82865,
},
["Revenant Birth"] = {
82866,
85981,
},
["Zwielichtschlinge"] = {
82869,
},
["Summon Anduin's Gryphon"] = {
82870,
},
["Caustic Slime Targeting"] = {
82871,
},
["Summon Stickbone Berserker: Missile"] = {
82875,
},
["Risssalve"] = {
82878,
},
["Chimaeron Melee Attacks"] = {
82879,
},
["Shadowflame State"] = {
82880,
},
["Brechen"] = {
82881,
109331,
109393,
154679,
179359,
},
["Godfrey's Glasses"] = {
82888,
},
["Sterblichkeit"] = {
82890,
82934,
},
["Summon Vashj'ir Whirlpool Vehicle"] = {
82891,
},
["Update Bind to Greymane Manor"] = {
82892,
},
["Update Zone Auras - AoE"] = {
82896,
},
["Teleport Under Whirlpool"] = {
82903,
},
["Chimaeron Abilities"] = {
82904,
},
["Summon Vashj'ir Whirlpool Vehicle Trigger"] = {
82905,
},
["Caustic Slime Missile"] = {
82913,
},
["Eitriges Blut"] = {
82914,
},
["Teleport 2"] = {
82916,
},
["Respect for the Fallen: Loot FX - Delgren the Purifier"] = {
82917,
},
["Versprühte Verderbnis"] = {
82919,
},
["Bombardement"] = {
82921,
86140,
86143,
86144,
106729,
106866,
106885,
119512,
119798,
129612,
147088,
147122,
147131,
147132,
147133,
147135,
147138,
147139,
147140,
156640,
156641,
156657,
156659,
156660,
156821,
171876,
171879,
180282,
180285,
180358,
180359,
184281,
197786,
197787,
197788,
229283,
229285,
229286,
229287,
229288,
229290,
229291,
235077,
235078,
240230,
249666,
249667,
249668,
249671,
251624,
254996,
262521,
262548,
269144,
284724,
284726,
327757,
327760,
327763,
327764,
327789,
355167,
355173,
356200,
366223,
366224,
366279,
375319,
375689,
375690,
375691,
375768,
376609,
378880,
386875,
395421,
395423,
398944,
398945,
399044,
399045,
404443,
405804,
406110,
406705,
406706,
406784,
411732,
411733,
412251,
419181,
419182,
423574,
423575,
423669,
423738,
423739,
423741,
424095,
424124,
430222,
430228,
1288342,
1288347,
1288348,
1296949,
1296951,
},
["Ever So Lonely: Rope Channel"] = {
82922,
},
["Living Bomb Explosion"] = {
82923,
},
["Twin Peaks Instakill"] = {
82927,
135352,
135354,
},
["A Little Oomph: Cauldron Explosion"] = {
82933,
},
["Ätzender Schleim"] = {
82935,
244838,
244849,
301352,
301393,
301406,
301869,
378426,
},
["A Little Oomph: Cauldron Projectile"] = {
82936,
},
["Piraterie"] = {
82942,
},
["Cosmetic Ice Block"] = {
82950,
},
["AoBB: Drunken Singing Worgen Pirate"] = {
82951,
},
["Springfedern"] = {
82952,
},
["Ozumattinte"] = {
82953,
},
["Summon Fathom-Stalker Azjentus"] = {
82956,
},
["Sira'kess Ping 000"] = {
82957,
},
["Sira'kess Ping 000 (Master)"] = {
82958,
},
["The Wolf - Player Switches Seats"] = {
82959,
},
["Ulthok Intro Jump"] = {
82960,
},
["Has Candy"] = {
82961,
82962,
82966,
},
["Durak Trigger"] = {
82963,
},
["Lady Naz'jar Ping 000"] = {
82964,
},
["Lady Naz'jar Ping 000 (Master)"] = {
82965,
},
["Lady Naz'jar Ping 001"] = {
82967,
},
["Lady Naz'jar Ping 001 (Master)"] = {
82968,
},
["Durak's Transform"] = {
82969,
},
["Has Candy - Can I Has Some?"] = {
82970,
},
["Spirit of Agamaggan"] = {
82971,
},
["Elektrischer Schlag"] = {
82973,
140316,
289153,
460847,
460863,
460873,
},
["Fenster zerbricht"] = {
82974,
},
["Summon Zin'jatar Fathom-Stalker"] = {
82975,
},
["Summon Idra'kess Slaver"] = {
82976,
},
["Summon Sira'kess Tide Priestess"] = {
82977,
},
["Cosmetic - Alpha State 25%"] = {
82978,
110277,
110533,
},
["Generic Quest Invisibility, Magic"] = {
82979,
},
["Submarine Ambient"] = {
82983,
},
["Northern Tunnel Exlusion Aura"] = {
82990,
},
["Northwest Terrace Exlusion Aura"] = {
82991,
},
["Liam Camera"] = {
82993,
},
["Forcecast Liam Camera"] = {
82994,
},
["Summon Rescue Balloon, Horde"] = {
82995,
},
["Ride Tentacle"] = {
82996,
83040,
},
["Forcecast Summon Rescue Balloon, Horde"] = {
82997,
},
["Sambino's Air Supply Rope"] = {
82998,
},
["See Quest Invis 14"] = {
82999,
83365,
84035,
84501,
86876,
89153,
91947,
98352,
98549,
105157,
106475,
119306,
124264,
},
["Defending the Rift Kill Credit"] = {
83000,
},
["Krankheitsübertragende Waffe"] = {
83011,
},
["Kriegserwartung"] = {
83020,
},
["In Erwartung des Krieges"] = {
83022,
},
["Shapeshift Check"] = {
83023,
},
["Naz'jar vs. Sub 01"] = {
83024,
},
["Surveyor Dies"] = {
83025,
},
["Camera Transform - Vashj'ir - Naz'jar vs HORDE Sub"] = {
83026,
},
["Teleport HORDE Camera Vehicle"] = {
83028,
},
["Horde Sub Camera Bunny Beam"] = {
83029,
},
["Horde Sub Camera Bunny Beam 01"] = {
83030,
},
["Post-Sub Drown Effect (HORDE)"] = {
83031,
},
["Transfer to Neptulon Event - HORDE"] = {
83032,
},
["Phase 20 - Neptulon Event - Alliance"] = {
83033,
},
["AOE Summon Player Camera HORDE"] = {
83034,
},
["Summon Camera Bunny - HORDE"] = {
83035,
},
["Naz'jar Camera Bunny Beam H"] = {
83036,
},
["Kraken Camera Bunny Beam HORDE"] = {
83037,
},
["Naz'jar's Beam HORDE 00"] = {
83038,
},
["Ride Vehicle (Kraken vs Neptulon) HORDE"] = {
83039,
},
["Naz'jar's Beam 01 HORDE"] = {
83041,
},
["Quest Invisibility Detection 6"] = {
83042,
102612,
},
["Invisibility Detection 8"] = {
83043,
},
["AOE See Quest Invis 8"] = {
83044,
},
["AOE See Quest Invis 6"] = {
83045,
},
["Wolkenbruch"] = {
83048,
83051,
83790,
88170,
100714,
100751,
100756,
100758,
100759,
124065,
138856,
385558,
420115,
420119,
420120,
420129,
420131,
420133,
},
["Dun Morogh - Coldridge Valley - Judgment Credit Force Cast"] = {
83052,
},
["Dun Morogh - Coldridge Valley - Judgment Credit Periodic"] = {
83053,
},
["Cosmetic Frost Effect"] = {
83056,
},
["Cosmetic Frost Cloud Effect"] = {
83065,
},
["Baby Back"] = {
83072,
109810,
},
["Player Bails Cue"] = {
83075,
96614,
96746,
115558,
},
["I Ain't Sayin'...: Corn Aura"] = {
83076,
},
["I Ain't Sayin'...: Apple Aura"] = {
83079,
},
["Generic Quest Invisibility 15"] = {
83080,
},
["See Quest Invis 15"] = {
83081,
83671,
84712,
86879,
89184,
91948,
98361,
98550,
105158,
106493,
119307,
124265,
},
["Summon Zombies"] = {
83086,
},
["Schleimhaut"] = {
83088,
410933,
410936,
},
["Moonfire Spam"] = {
83091,
},
["Earth Burrow"] = {
83095,
118646,
},
["Cancel Mod Aura Vision"] = {
83102,
85559,
131366,
},
["Latent Disease: Summon Plague Tangle"] = {
83105,
},
["Handgranate"] = {
83108,
},
["The Endless Flow: Kill Credit"] = {
83109,
},
["Tol'vir Land Mine Visual"] = {
83110,
},
["Land Mine Player Search Trigger"] = {
83111,
},
["Land Mine Player Search Effect"] = {
83112,
},
["Schlechte Absichten"] = {
83113,
},
["Irresistible Pool Pony: Summon Naga Hatchling 03"] = {
83115,
},
["Irresistible Pool Pony: Summon Naga Hatchling 04"] = {
83116,
},
["I am a Twilight Portal"] = {
83117,
},
["Ozumat Ride Aura"] = {
83119,
},
["Ozumat Globe Impact"] = {
83120,
},
["Summon Andorhal Deathguard"] = {
83121,
},
["Landminen werfen"] = {
83122,
},
["Ozumat Globe Impact Periodic"] = {
83126,
},
["Shockwave Stalker Visual"] = {
83127,
},
["Shockwave Visual Periodic Summon Effect"] = {
83128,
},
["Shockwave Visual Periodic Summon Trigger"] = {
83129,
},
["Summon Shockwave Target N"] = {
83131,
},
["Summon Shockwave Target S"] = {
83132,
},
["Summon Shockwave Target E"] = {
83133,
},
["Summon Shockwave Target W"] = {
83134,
},
["Summon Andorhal Defender"] = {
83135,
},
["Bauchschlitzerspalten"] = {
83136,
83939,
},
["Mod Speed 100%"] = {
83141,
1310383,
},
["Irresistible Pool Pony: Loot FX"] = {
83142,
},
["Forsaken Trooper Master Script"] = {
83149,
83997,
84139,
84140,
},
["Forsaken Trooper (Male, Human 01)"] = {
83150,
},
["Stürme absorbieren"] = {
83151,
},
["Forsaken Trooper (Female, Human 01)"] = {
83152,
},
["Schwimmtempe 65"] = {
83159,
},
["Forsaken Trooper (Male, Human 02)"] = {
83163,
},
["Forsaken Trooper (Male, Human 03)"] = {
83164,
},
["Forsaken Trooper (Male, Human 04)"] = {
83165,
},
["Forsaken Trooper (Female, Human 02)"] = {
83166,
},
["Forsaken Trooper (Female, Human 03)"] = {
83167,
},
["Forsaken Trooper (Female, Human 04)"] = {
83168,
},
["Mystische Falle"] = {
83171,
83644,
},
["Weißschwanzfuchs suchen"] = {
83172,
},
["Verlassenen erwecken"] = {
83173,
83993,
84143,
84197,
85197,
85411,
85950,
274625,
},
["Find Whitetail Fox Aura"] = {
83174,
},
["Erstarren"] = {
83175,
229308,
248724,
250247,
260619,
265543,
431003,
460523,
1223432,
},
["Zitters' Fass platzieren"] = {
83176,
},
["Who Needs Cauldrons: Drum Placed"] = {
83230,
},
["Felstone Field - Green Radiation (Very Large)"] = {
83234,
},
["Hurl"] = {
83235,
83236,
},
["Cosmetic - Purple Vertex State"] = {
83237,
},
["White Black Hole"] = {
83238,
},
["Fenster anstürmen"] = {
83240,
83653,
},
["Zu Boden springen"] = {
83241,
83652,
162742,
},
["Begleiter 2 rufen"] = {
83242,
321186,
},
["Begleiter 3 rufen"] = {
83243,
},
["Begleiter 4 rufen"] = {
83244,
},
["Begleiter 5 rufen"] = {
83245,
},
["See Quest Invis 11"] = {
83304,
83937,
84890,
84907,
85356,
85753,
85806,
85967,
86836,
87007,
87425,
87692,
89700,
90845,
91868,
97466,
98510,
102400,
106472,
109100,
117501,
124261,
127678,
129211,
131438,
151381,
},
["Generic Quest Invisibility 11"] = {
83305,
},
["See Quest Invis 12"] = {
83322,
83938,
85797,
86837,
87428,
97523,
98512,
102521,
106473,
124262,
127679,
},
["Generic Quest Invisibility 12"] = {
83323,
},
["Harter Einschlag"] = {
83339,
},
["Summon Murloc Add Periodic"] = {
83357,
83416,
},
["Summon Murloc Add Effect"] = {
83358,
},
["Summon Murloc Add Trigger"] = {
83360,
},
["Feuertotem"] = {
83361,
120217,
},
["Deepholm - Intro Camera"] = {
83362,
},
["Generic Dummy Channel"] = {
83363,
},
["See Quest Invis 13"] = {
83364,
84019,
85818,
86875,
91898,
98344,
98513,
105156,
106474,
119305,
124263,
127680,
},
["Dimetrodonheulen"] = {
83367,
224933,
},
["Throw Visual"] = {
83371,
},
["Erdtotem"] = {
83373,
120218,
},
["Wassertotem"] = {
83374,
97499,
120214,
},
["Lufttotem"] = {
83375,
120219,
443880,
},
["Seat 3"] = {
83376,
236860,
},
["Force Cast Seat 3"] = {
83377,
},
["Seat 4"] = {
83379,
236861,
},
["Force Cast Seat 4"] = {
83380,
},
["Dampf ablassen"] = {
83382,
83383,
117900,
147865,
147866,
182777,
182779,
233962,
234633,
234698,
270400,
},
["Welcome to Silverpine Credit"] = {
83384,
},
["Forcecast Intro Camera"] = {
83390,
},
["Maruut Conversation Credit"] = {
83407,
},
["I Ain't Sayin': Summon Thrashing Pumpkin"] = {
83409,
},
["I Ain't Sayin': Summon Pome Wraith"] = {
83410,
},
["I Ain't Sayin': Summon Corn Stalker"] = {
83411,
},
["Force Flying"] = {
83412,
},
["Dark Ranger Velonara Shadow Channel Cathedral gjc"] = {
83413,
},
["Willen binden"] = {
83432,
84246,
},
["Summon Lt Add Effect"] = {
83435,
},
["Summon Lt Add Periodic"] = {
83436,
},
["Summon Lt Add Trigger"] = {
83437,
},
["Summon Caster Add Periodic"] = {
83440,
},
["Summon Caster Add Trigger"] = {
83441,
},
["Summon Caster Add Effect"] = {
83442,
},
["Drachen befreien"] = {
83447,
83589,
83590,
83591,
235735,
},
["Aquatic Form (Visual)"] = {
83448,
},
["Force Player to Summon Anduin"] = {
83451,
},
["Zen'Kiki eskortieren"] = {
83456,
83819,
},
["No Mana Cost, Mana Regen"] = {
83458,
},
["Umschlingender Griff"] = {
83463,
159068,
169632,
169635,
},
["Magische Ketten"] = {
83464,
83467,
84238,
86802,
86803,
86805,
},
["Shockwave Summon Search"] = {
83466,
},
["Elemental Spawn Effecct"] = {
83469,
},
["Lehrer für 'Arkane Geschosse'"] = {
83470,
},
["Peitschende Winde"] = {
83472,
83498,
88081,
197932,
197933,
251884,
251889,
375569,
},
["Cyclone Aggro"] = {
83475,
},
["Eject Passengers 3-8"] = {
83477,
},
["Water Explosion (Down)"] = {
83479,
},
["Stormcaller Ping"] = {
83483,
},
["The Worst Druid: Wildlife Kill"] = {
83484,
},
["Zen'Kiki Guardian Aura"] = {
83485,
},
["Sharpbeak Taxi - Camp to Jintha'Alor - Force Cast"] = {
83486,
},
["Kette"] = {
83487,
90106,
122071,
144171,
152686,
154200,
154201,
155751,
155753,
159528,
159531,
169946,
175770,
175774,
178670,
179847,
182257,
182383,
191992,
192104,
202024,
202025,
211409,
237616,
255821,
255822,
321096,
337588,
347160,
347637,
1311852,
1311853,
1311854,
},
["Terminieren"] = {
83489,
83490,
306740,
},
["Winde rufen"] = {
83491,
},
["Segen von Al'Akir"] = {
83493,
},
["Taxi: Aerie Peak to Stormfeather Outpost"] = {
83496,
},
["Glashaut"] = {
83497,
},
["Ewige Flamme"] = {
83503,
156322,
187053,
187054,
351371,
351381,
461432,
},
["Seuche von Ozumat"] = {
83506,
83518,
83525,
83561,
83585,
83607,
83608,
83672,
},
["Unnatürliche Kraft."] = {
83507,
},
["Schmelzflamme"] = {
83508,
94644,
},
["No Mana Cost"] = {
83511,
},
["Heilt mich!"] = {
83514,
83517,
84281,
129534,
},
["Freeing Slave"] = {
83522,
},
["Verdammniskrautnebel"] = {
83523,
},
["Summon Blight of Ozumat"] = {
83524,
83606,
},
["Glitzernder Sand"] = {
83567,
},
["[DND] Falling"] = {
83569,
},
["Seuchengebräu"] = {
83573,
83575,
},
["Ätzender Klebstoff"] = {
83574,
},
["Verhören"] = {
83577,
211955,
217807,
220447,
247396,
440301,
1216647,
1216737,
1282106,
},
["Geerdet"] = {
83581,
116610,
139252,
428852,
1233239,
},
["Summon Forsaken Bat"] = {
83584,
},
["Wahnsinniges Gebrabbel"] = {
83586,
},
["Question Slave"] = {
83588,
},
["Irdener Aufstieg"] = {
83593,
},
["Nach Hause"] = {
83594,
307532,
309539,
329953,
330315,
355875,
},
["Schattenschreiten"] = {
83599,
},
["Forsaken Bat Aura"] = {
83600,
},
["Throw Land Mines Summon"] = {
83602,
},
["Steinberührung"] = {
83603,
},
["Summon Hearthglen Mustang"] = {
83604,
},
["Wiehern"] = {
83605,
},
["Atrophisches Gift"] = {
83609,
381637,
392388,
},
["Human Carrying a Barrel"] = {
83610,
},
["Netherblindheit"] = {
83611,
},
["Wirbelsturmwinde"] = {
83612,
84092,
},
["Human Carrying a Plank"] = {
83615,
},
["Spider Slay"] = {
83621,
},
["Elektroschlag"] = {
83624,
83625,
},
["Blutbad"] = {
83639,
83640,
90394,
90395,
90923,
90925,
113344,
123422,
186727,
186728,
335096,
461288,
473995,
474335,
1213797,
1213832,
},
["Spider Slay Kill Credit"] = {
83642,
},
["Glitschige Seifenlauge"] = {
83643,
83645,
274507,
274516,
},
["Throw Land Mines Target Trigger"] = {
83646,
},
["Summon Kite Add Effect"] = {
83647,
},
["Summon Kite Add Trigger"] = {
83648,
},
["Summon Kite Add Periodic"] = {
83649,
},
["Wütender Kracher"] = {
83650,
},
["Kite Add Spawn Speed"] = {
83651,
},
["Hammerfaust"] = {
83654,
83655,
117219,
141104,
},
["Brennende Geister beschwören"] = {
83656,
},
["Höllenblick"] = {
83657,
},
["Summon Temple Finale Camera"] = {
83659,
},
["Drakonische Hervorrufung"] = {
83660,
},
["Test Missile"] = {
83663,
},
["Koristraszas Atem"] = {
83664,
},
["Kte Add Visual"] = {
83665,
},
["Coldbringer Check"] = {
83674,
},
["Cue Anduin Interrogation"] = {
83679,
},
["Set Health (Random 75-100%)"] = {
83680,
},
["Rasender Angriff"] = {
83693,
107120,
107121,
125900,
125902,
134983,
146527,
146531,
146535,
146536,
236720,
236725,
279051,
279052,
279056,
279061,
340056,
391140,
},
["Auftakt zum Flammenschlag"] = {
83694,
},
["Temple Finale Camera Timer"] = {
83696,
},
["Troggkiste"] = {
83699,
},
["Phase Shift: Temple Completion"] = {
83700,
},
["Cosmetic - Uldum Statue Anim Kit"] = {
83702,
87617,
87640,
},
["Über Wasser"] = {
83704,
},
["Versengender Odem"] = {
83707,
83855,
372201,
372202,
372203,
395184,
405708,
},
["Anduins Verhör"] = {
83708,
},
["Wütendes Brüllen"] = {
83710,
185350,
200929,
219121,
223007,
394423,
},
["Aufgebrochene Erde"] = {
83714,
83736,
84175,
153600,
153632,
153636,
153637,
169334,
169342,
169343,
316837,
1237858,
},
["Fiery Wings"] = {
83729,
},
["Cosmetic - Fire Beam State Base"] = {
83740,
},
["Cosmetic - Frost Beam State Base"] = {
83741,
},
["Cosmetic - Lightning Beam State Base"] = {
83742,
},
["Cosmetic - Twilight Fire Beam State Base"] = {
83743,
},
["Wasserzauberschutz"] = {
83745,
},
["Luftzauberschutz"] = {
83746,
},
["Schrumpftrüffel"] = {
83747,
},
["Summon Deathstalker Yorick"] = {
83751,
},
["Summon Crowley"] = {
83752,
84055,
85877,
},
["Summon Bloodfang"] = {
83753,
84054,
85878,
90209,
},
["Despawn All Summons"] = {
83754,
83770,
83840,
83935,
84011,
84065,
84066,
84173,
84174,
84940,
85080,
85165,
85166,
85520,
85865,
88763,
88794,
89294,
89982,
90127,
90131,
90204,
90414,
90749,
91357,
91392,
91606,
94430,
97583,
110766,
129857,
168608,
},
["Cancel Summon"] = {
83755,
},
["Summon Hiding Spot"] = {
83756,
},
["Fight Fire and Water and Air with...: Haethen Kaul - Dummy Waterbolt"] = {
83757,
},
["Fight Fire and Water and Air with...: Haethen Kaul - Dummy Firebolt"] = {
83758,
},
["Fight Fire and Water and Air with...: Haethen Kaul - Dummy Airbolt"] = {
83759,
},
["Spider Slay Aura"] = {
83761,
},
["Summon Crowley/Bloodfang Master"] = {
83762,
},
["Armoire Camera"] = {
83763,
83764,
84103,
84111,
},
["Fight Fire and Water and Air with...: Haethen Kaul - Dummy Earthbolt"] = {
83765,
},
["Bear Form (Visual)"] = {
83766,
},
["Armore Camera"] = {
83768,
83769,
84104,
84112,
},
["Mustang aus Herdweiler"] = {
83771,
},
["Conversation Trigger 01"] = {
83773,
83774,
83782,
84076,
},
["Conversation Trigger 02"] = {
83775,
83777,
83955,
84077,
85602,
},
["Conversation Trigger 03"] = {
83779,
83787,
85604,
},
["Giftiger Blasrohrpfeil"] = {
83780,
},
["Reverse Cast Ride Vehicle"] = {
83781,
83904,
84109,
84470,
84898,
91945,
119963,
183933,
192549,
198177,
211703,
255427,
255428,
289028,
292278,
296886,
304226,
305113,
},
["Conversation Trigger 04"] = {
83784,
85202,
85606,
},
["Kill Credit Yorick"] = {
83786,
},
["Hide in Armoire"] = {
83788,
},
["Stamp On Mushroom"] = {
83789,
},
["Luftblitz"] = {
83791,
83822,
},
["Beutel mit Wunderwachstumsmittel von Verlok füllen"] = {
83792,
},
["Armoire Invis"] = {
83793,
},
["Pilzwahnsinn"] = {
83796,
},
["Kirtonos Spit"] = {
83797,
},
["Erdbolzen"] = {
83799,
392530,
},
["Gargoyle Spit Aura"] = {
83800,
},
["Reizmorchel"] = {
83803,
},
["Sprengkappe"] = {
83804,
},
["Sohlenkrempling"] = {
83805,
},
["Cosmetic - Air Channel"] = {
83809,
},
["Cosmetic - Water Channel"] = {
83810,
237594,
279908,
},
["Cosmetic - Fire Channel"] = {
83811,
},
["Captive Plaguebear Freed"] = {
83813,
},
["Zerschmetternde Erde"] = {
83824,
165314,
165346,
240634,
240636,
240653,
240688,
374238,
409258,
},
["Skitterweb Web"] = {
83826,
83827,
},
["Cow Innards Visible"] = {
83828,
},
["Betrunkener Seebär"] = {
83829,
83831,
83832,
},
["Cosmetic Wildhammer Fog"] = {
83830,
},
["Summon Orc Crate"] = {
83835,
},
["Summon Twilight Striker"] = {
83836,
},
["Orckiste aufheben"] = {
83837,
83838,
},
["Orcischer Süßwassermatrose"] = {
83839,
},
["Kill Credit Sea Dog Crate"] = {
83843,
},
["End Ambush"] = {
83846,
},
["Basiliskenfleisch platzieren"] = {
83851,
},
["Zwielichtverlangsamung"] = {
83852,
},
["North Tide's Fire"] = {
83859,
},
["Steinstachel"] = {
83861,
170925,
170926,
170927,
170928,
263180,
263185,
263189,
343060,
343063,
343067,
369674,
1270454,
1270455,
1270456,
1270457,
1270468,
1270471,
1270813,
1285030,
1305950,
1321488,
1321843,
1321844,
1321847,
},
["Sea Pup Trigger"] = {
83865,
},
["Idle 1.25 sec - Explode"] = {
83880,
83881,
},
["Tor stören"] = {
83883,
},
["Krank"] = {
83885,
89491,
255503,
},
["Twilight Gate Complete"] = {
83886,
},
["Elemental Gate Complete"] = {
83887,
},
["Mulgore - Coldridge Valley - Judgment Credit Periodic"] = {
83888,
},
["Idle 1.50 sec - Explode"] = {
83890,
83891,
},
["Idle 1.75 sec - Explode"] = {
83892,
83893,
},
["Idle 2 sec - Explode"] = {
83894,
83895,
},
["Consumption Effect"] = {
83900,
},
["Fass zerschmettern"] = {
83901,
256589,
256594,
},
["Release Diseased Mutant Bush Chicken"] = {
83902,
},
["Buschhuhnexplosion!"] = {
83903,
},
["Ettin's Mouth"] = {
83907,
},
["Clear Tidal Surge"] = {
83909,
},
["Cancel Consumption Ride"] = {
83911,
},
["Entering Aura"] = {
83912,
},
["Leaving Aura"] = {
83913,
},
["Hirnstachel"] = {
83915,
},
["Eavesdropping Credit"] = {
83916,
},
["Shurikenwurf"] = {
83918,
114014,
193411,
193412,
1269343,
1269680,
},
["Free Webbed Victim"] = {
83919,
83921,
83927,
},
["Bananen werfen"] = {
83920,
118061,
},
["Groggetränkte Klinge"] = {
83930,
},
["Summon Squawky Jr."] = {
83932,
},
["Banner des Irdenen Rings platzieren"] = {
83934,
},
["Verstärken"] = {
83942,
83943,
300423,
300984,
300985,
300986,
300987,
336010,
369906,
470062,
1233782,
1265423,
},
["Hastige Ruhe"] = {
83944,
},
["Schneller als der Tod"] = {
83950,
84559,
},
["Gildenpost"] = {
83951,
},
["Schattenumwickelt"] = {
83952,
},
["Im Namen der Gerechtigkeit"] = {
83953,
118483,
},
["Supererhitzter Atem"] = {
83956,
},
["Tanzende Flammen"] = {
83957,
83962,
84106,
120348,
149975,
149980,
150529,
217603,
217607,
246654,
},
["Mobile Banking"] = {
83958,
},
["Ehrenhafte Erwähnung"] = {
83959,
83960,
},
["Agatha Broadcast"] = {
83978,
},
["Bund der Val'kyr"] = {
83979,
84204,
},
["Summon Skystrider"] = {
83980,
},
["Summon Agatha"] = {
83982,
85152,
85870,
91768,
},
["Limonensaft"] = {
83983,
},
["Skystrider Exhaust Flames"] = {
83984,
},
["Seuchensprühen"] = {
83985,
83986,
88945,
88946,
89440,
89441,
96365,
96366,
192613,
192614,
248956,
255226,
261748,
268652,
282163,
282167,
282781,
283878,
284989,
286400,
},
["Clear Spirit Power"] = {
83987,
},
["Agatha benachrichtigen"] = {
83990,
},
["Diagonalschlittern"] = {
83991,
},
["Summon Ebon Gargoyle"] = {
83994,
},
["Diagonal Slide Effect"] = {
83995,
},
["Summon FTM 01"] = {
83998,
},
["Summon FTM 02"] = {
83999,
},
["Summon FTM 03"] = {
84000,
},
["Summon FTM 04"] = {
84001,
},
["Summon FTF 01"] = {
84002,
},
["Summon FTF 02"] = {
84003,
},
["Summon FTF 03"] = {
84004,
},
["Summon FTF 04"] = {
84005,
},
["Ride Gargoyle"] = {
84006,
},
["Forcecast Ride Gargoyle"] = {
84007,
},
["Elementium Grapple Line Break"] = {
84008,
},
["Release Ebon Gargoyle"] = {
84009,
},
["Unheilige Finsternis"] = {
84013,
},
["Unheilige Pein"] = {
84014,
},
["Summon Enthralled Val'kyr"] = {
84016,
84149,
84198,
},
["Flug der Val'kyr"] = {
84017,
84691,
84692,
84693,
84695,
85073,
85074,
1252190,
1252191,
1252192,
1252516,
1252517,
1252527,
},
["Luftschild"] = {
84018,
},
["Generic Quest Invisibility 13"] = {
84020,
},
["Erhebt euch!"] = {
84022,
113143,
113144,
},
["Close Escort: Earthen Catapult Arm"] = {
84023,
},
["Close Escort: Earthen Catapult Trunk 01"] = {
84024,
},
["Close Escort: Earthen Catapult Trunk 02"] = {
84025,
},
["Close Escort: Earthen Catapult Wheel"] = {
84026,
},
["Close Escort: Earthen Catapult Beam 01"] = {
84027,
},
["Close Escort: Earthen Catapult Beam 02"] = {
84028,
},
["Rise! Summon Effect"] = {
84029,
},
["Rückgratbohrer"] = {
84031,
96099,
},
["Samuelson Unmasked"] = {
84033,
},
["Update Zone Auras and Phase Shift (Demon Creator)"] = {
84034,
1289720,
},
["Obsidium verhütten"] = {
84038,
},
["Diamant Ping 000"] = {
84040,
},
["Diamant Ping 000, Master"] = {
84041,
},
["Diamant Ping 001"] = {
84042,
},
["Diamant Ping 001, Master"] = {
84043,
},
["Diamant Ping 002"] = {
84044,
},
["Diamant Ping 002, Master"] = {
84045,
},
["Diamant Ping 003"] = {
84046,
},
["Diamant Ping 003, Master"] = {
84047,
},
["Diamant Ping 004"] = {
84048,
},
["Diamant Ping 004, Master"] = {
84049,
},
["Diamant Ping 005"] = {
84050,
},
["Diamant Ping 005, Master"] = {
84051,
},
["Zwielichtschild"] = {
84052,
},
["Summon Fenris Actors"] = {
84053,
},
["Summon Phin Odelic"] = {
84056,
},
["Summon Bartolo Ginsetti"] = {
84057,
},
["Summon Loremaster Dibbs"] = {
84058,
},
["Summon Magistrate Henry Maleb"] = {
84059,
},
["Summon Caretaker Smithers"] = {
84060,
},
["Summon Sophia"] = {
84061,
},
["Emote State - Applause / Cheer"] = {
84062,
},
["Cosmetic - State Dead (Animation Kit)"] = {
84063,
359824,
},
["Steinstachelexplosion"] = {
84064,
},
["Summon Fenris Camera"] = {
84068,
},
["Summon Therazane"] = {
84069,
},
["Emote State - Shout / Cheer"] = {
84070,
},
["Emote State - Exclaim / No"] = {
84072,
},
["Deepholm Intro Teleport"] = {
84073,
},
["Summon Chest Visual"] = {
84074,
},
["General Trigger 08"] = {
84078,
},
["General Trigger 09"] = {
84079,
},
["Messer werfen"] = {
84088,
103597,
278092,
278093,
278096,
328969,
419460,
1222072,
1222086,
1285148,
1285149,
1285150,
1285153,
1285167,
1285168,
1285169,
1285171,
1285396,
1295429,
},
["Seat 02"] = {
84090,
84091,
90791,
90792,
91658,
91659,
},
["Forcecast Teleport"] = {
84093,
},
["Blut der Worgen"] = {
84094,
84095,
84096,
84097,
84098,
84099,
},
["Headhunter Spears"] = {
84100,
},
["Deepholm Intro Taxi"] = {
84101,
},
["General Trigger 10"] = {
84102,
84107,
},
["Slimesplosion Blob"] = {
84105,
},
["Ozumat Channel Backwards"] = {
84110,
},
["Force Cast Fenris Camera"] = {
84113,
},
["General Trigger 11"] = {
84114,
253555,
263800,
281053,
},
["Crystal Absorb Channel"] = {
84115,
},
["Set Therazane Faction Neutral"] = {
84116,
},
["See Quest Invis 16"] = {
84117,
87015,
89340,
91970,
98415,
98539,
105160,
106494,
124266,
},
["Sit Ground / Sit Loop / Ground Up on fade"] = {
84119,
},
["Cosmetic - Strike Impact (Visual Only - Base - no sound)"] = {
84121,
},
["Paralysierendes Gift"] = {
84125,
88876,
372836,
},
["Skorpid rufen"] = {
84126,
89424,
},
["Summon Lordaeron Actors"] = {
84127,
},
["Summon Sylvanas + Horse"] = {
84128,
},
["Summon FT Felstone 01"] = {
84129,
},
["Summon FT Felstone 02"] = {
84130,
},
["Summon FT Felstone 03"] = {
84131,
},
["Summon FT Andorhal 01"] = {
84132,
},
["Summon FT Andorhal 02"] = {
84133,
},
["Summon FT Andorhal 03"] = {
84134,
},
["Summon FT Andorhal 04"] = {
84135,
},
["Wurfwaren"] = {
84136,
84138,
84141,
84142,
84144,
},
["Notify Val'kyr"] = {
84145,
84195,
},
["Rasierklinge"] = {
84146,
},
["Verstrahlungspistole"] = {
84148,
},
["Toxischer Rückstand"] = {
84150,
},
["Klagende Sirene"] = {
84152,
},
["Petrified Delicacies Complete Trigger"] = {
84153,
},
["Ruf zu den Waffen"] = {
84155,
160051,
161332,
161334,
161337,
161340,
161341,
161363,
161364,
161368,
161369,
161370,
161371,
161676,
161677,
161678,
161679,
161904,
161929,
161930,
161931,
164978,
166291,
166331,
173678,
174884,
174888,
176427,
176429,
176455,
176456,
188735,
258372,
283662,
284524,
338387,
339625,
339626,
339637,
339646,
345917,
348123,
356684,
364858,
395266,
395268,
397251,
},
["Cancel Pebble Summon Aura"] = {
84156,
},
["Gefallener Drache"] = {
84160,
},
["Energie einfangen"] = {
84163,
384414,
398044,
},
["Summon Forsaken Warhorse"] = {
84164,
},
["Ride Sylvanas Horse"] = {
84166,
},
["Erschöpftes Totem beschwören"] = {
84169,
},
["Depleted Totem Credit"] = {
84170,
},
["Gardist der Verlassenen"] = {
84177,
},
["Petrified Gloom Bat Cover"] = {
84178,
},
["General Trigger 01"] = {
84179,
84194,
270887,
287761,
},
["Kill Me"] = {
84180,
84181,
},
["Lordaeron Complete"] = {
84185,
},
["Stand Anim w/ No Variants"] = {
84188,
110851,
},
["Lordaeron Area Aura"] = {
84189,
},
["Despawn Enthralled Val'kyr Guardian"] = {
84191,
},
["Glückskartenset"] = {
84193,
},
["Dreadguard Salute"] = {
84199,
84200,
},
["The Reckoning: Summon Sylvanas"] = {
84208,
},
["The Reckoning: Summon Koltira"] = {
84209,
},
["Glyphe der Abwehr"] = {
84210,
84212,
},
["The Reckoning: Summon Camera"] = {
84211,
},
["Gnomische Genialität"] = {
84213,
194543,
},
["The Reckoning: Channel Target Sylvanas"] = {
84214,
},
["Naga Worship"] = {
84216,
},
["Twilight Sermon Completion Credit"] = {
84217,
},
["The Reckoning: Summon Portal"] = {
84218,
},
["The Reckoning: Channel Target Koltira"] = {
84219,
},
["The Reckoning: Channel Target Portal"] = {
84221,
},
["Vehicle - Switch to Seat 1"] = {
84223,
281427,
},
["Vehicle - Switch to Seat 2"] = {
84224,
},
["Vehicle - Switch to Seat 3"] = {
84225,
},
["Vehicle - Switch to Seat 4"] = {
84226,
},
["Wilde Geistesverbindung"] = {
84230,
84231,
84236,
84237,
},
["The Reckoning: Chain 01"] = {
84239,
},
["Summon Crocolisk"] = {
84242,
105309,
},
["Stealthed"] = {
84244,
},
["Fel Spores"] = {
84245,
},
["The Reckoning: Force Phase"] = {
84252,
},
["The Reckoning: Master Script"] = {
84255,
},
["The Reckoning: Cancel Phase and Teleport"] = {
84257,
},
["The Reckoning: Summon Your Doppelganger"] = {
84258,
},
["Eiskaltes Händchen"] = {
84263,
92137,
},
["Pulverfass"] = {
84265,
196318,
196321,
196322,
205236,
205237,
205238,
205239,
205291,
1298916,
},
["Summon Horse"] = {
84267,
},
["Summon Lady Humps"] = {
84268,
86753,
},
["Reverse Cast Ride - CUSTOM"] = {
84273,
},
["Ride Bunny - Seat 2"] = {
84275,
},
["Dust Explosion State Small"] = {
84277,
},
["Summon Harrison"] = {
84278,
87673,
89360,
90384,
90727,
91527,
92855,
94010,
94051,
94249,
94276,
94576,
},
["Summon Chest 00"] = {
84279,
},
["Summon Chest 01"] = {
84280,
},
["Schlitzer der Geißel"] = {
84282,
},
["Summon Brazier Bunny"] = {
84284,
},
["Summon Cloned Image"] = {
84285,
85911,
86266,
86782,
87668,
90717,
94055,
94141,
},
["Reverse Cast Mirror Image"] = {
84287,
85913,
86271,
86783,
87669,
90745,
91429,
93995,
97281,
97650,
98066,
98580,
111233,
153034,
},
["Release Ebon Gargoyle Credit"] = {
84289,
},
["A Different Approach: Bunny to Zen'Kiki"] = {
84290,
},
["Pygmäe beschwören"] = {
84291,
},
["Phase Timer"] = {
84292,
},
["Phase Quest 1 and Transform"] = {
84293,
},
["Ping All Summons 01"] = {
84295,
},
["Selbst benommen machen"] = {
84296,
87691,
},
["Gezündete Lunte"] = {
84299,
137481,
450716,
453207,
465559,
1218010,
},
["Fuse Mod Aura Vision"] = {
84300,
},
["Ping All Summons 02"] = {
84302,
},
["Ping Harrison 00"] = {
84303,
},
["Reverse Cast - Ping Harrison"] = {
84304,
},
["Durchnässen"] = {
84306,
142326,
375249,
458290,
458292,
},
["Dunkle Wiederbelebung"] = {
84307,
181969,
331605,
331607,
},
["The Good People of Hearthglen: Vant Credit"] = {
84312,
},
["The Good People of Hearthglen: Mendelev Credit"] = {
84313,
},
["Summon Chests"] = {
84314,
},
["The Good People of Hearthglen: Bree Credit"] = {
84315,
},
["The Good People of Hearthglen: Alphus Credit"] = {
84316,
},
["Ride Vehicle - Seat 4"] = {
84319,
},
["Player Spawn Nuke"] = {
84320,
},
["Summon Nuke Bunny"] = {
84322,
},
["Play Alarm Sound"] = {
84326,
},
["Opfergabe verbrennen"] = {
84327,
},
["Player Spawn Chests Vehicle"] = {
84328,
},
["Chests Invisible Beam"] = {
84329,
},
["Summon Chests Vehicle"] = {
84330,
},
["Teufelsform"] = {
84331,
},
["Metamorphosis Visual"] = {
84332,
},
["Schreckensfels beschwören"] = {
84333,
},
["Teleport Camera"] = {
84334,
84830,
86952,
89322,
89351,
90802,
91427,
93475,
93944,
93948,
94018,
94056,
94190,
94250,
95489,
97399,
98080,
},
["Reverse Cast Ride Camera Bunny (Seat 5)"] = {
84335,
},
["Ride Vehicle - Seat 5"] = {
84336,
},
["Eject Demon Creator"] = {
84337,
},
["Teleport Player"] = {
84338,
89349,
90093,
90341,
90496,
90812,
91747,
91820,
92101,
94546,
94670,
94689,
95222,
97003,
97410,
97629,
97665,
97714,
97932,
97937,
98063,
98156,
98823,
102784,
102835,
104421,
104548,
105056,
106009,
110360,
110535,
110778,
110998,
113741,
114601,
116373,
116602,
117759,
125382,
129944,
236016,
290972,
},
["Camera Bunny Eject"] = {
84339,
},
["Instabiles Zephyriumsprengpaket"] = {
84340,
84409,
},
["Eject Self"] = {
84341,
},
["Plünderang"] = {
84342,
84421,
140736,
225762,
},
["Beziehungsstrahl"] = {
84343,
},
["Holografischer Projektor"] = {
84349,
},
["Nerviges Piepen"] = {
84350,
},
["Goblinbarbecue"] = {
84351,
84352,
84429,
},
["Sehr zufrieden"] = {
84354,
},
["Stone Visual"] = {
84355,
},
["Create Portal (Blue Portal)"] = {
84358,
},
["Blaues Portal"] = {
84359,
},
["Sturmschnabel reiten"] = {
84362,
},
["Without Captain or Crew Completion"] = {
84363,
},
["Camera 1"] = {
84364,
},
["Camera 2"] = {
84365,
},
["Teleport - Baradin Hold"] = {
84367,
},
["Arkane Fesseln"] = {
84368,
210603,
399025,
452448,
452451,
},
["Goldhaufen beschwören"] = {
84369,
376858,
},
["Zeppy Cosmetic"] = {
84371,
},
["Crackling Flames"] = {
84372,
128880,
},
["Fass und Flammen beschwören"] = {
84373,
},
["Summon Water Elementals"] = {
84374,
},
["Heiliges Weihrauchfass"] = {
84375,
},
["Water Explosion"] = {
84376,
},
["Uther's Blessing: Area Aura"] = {
84377,
},
["Uthers Segen"] = {
84378,
85752,
187359,
},
["Collect Forsaken Insignia"] = {
84379,
},
["Teleport - Erzraffinerie"] = {
84380,
},
["Teleport - Hüterwacht"] = {
84381,
},
["Teleport - Eiserne Garnison"] = {
84382,
},
["Teleport - Ostturm"] = {
84383,
},
["Teleport - Südturm"] = {
84384,
},
["Teleport - Westturm"] = {
84385,
},
["Ophelia's Halo"] = {
84388,
},
["Tawn Winterbluff Credit"] = {
84397,
},
["Stormcaller Mylra Credit"] = {
84398,
},
["Hargoth Dimblaze Credit"] = {
84399,
},
["Ophelia's Transform"] = {
84400,
},
["Skull Shoulders"] = {
84401,
},
["Eine Handvoll Obsidiumbolzen"] = {
84403,
},
["Authentische Junioreningenieursbrille"] = {
84406,
},
["Hochleistungsbolzenschusspistole"] = {
84411,
},
["Ködermeister Spinnerkasten"] = {
84415,
},
["Elementiumwerkzeugkasten"] = {
84416,
},
["Unberechenbarer Donnerstock"] = {
84417,
},
["Feinabgestimmter Kehlennadler"] = {
84420,
},
["Pappkamerad"] = {
84425,
94548,
},
["Hitzebehandelter Spinnerbait"] = {
84430,
95244,
},
["Übermotorisierter Hühnerspalter"] = {
84431,
},
["Rückstoß 5000"] = {
84432,
},
["Launch Quest"] = {
84437,
85968,
86592,
87965,
93079,
93217,
97334,
97335,
97336,
101618,
102470,
102796,
103090,
105423,
106467,
111622,
112086,
118019,
118577,
124050,
128267,
129199,
129202,
129207,
129209,
129214,
130044,
130057,
130058,
130059,
130064,
130072,
130565,
130566,
130567,
130568,
130570,
130572,
130578,
130582,
131745,
131749,
175328,
175354,
175363,
176352,
180189,
180190,
180191,
180194,
180201,
180206,
279850,
279851,
285147,
285251,
285782,
},
["Face Rip"] = {
84440,
89217,
},
["Felbreath Effect"] = {
84443,
},
["Bloody Explosion (Green) (World)"] = {
84444,
},
["Kristalline Barriere"] = {
84445,
},
["Schaft der Sterne erschaffen"] = {
84446,
},
["Lash to the Mash"] = {
84447,
},
["Sengender Atem"] = {
84448,
99384,
196621,
305978,
313973,
316704,
316875,
369799,
371017,
402048,
402049,
402050,
402051,
407393,
412556,
417312,
418680,
},
["Summon Provincial Minuteman 1 (Pet)"] = {
84452,
},
["General Trigger 1 on Rocks"] = {
84453,
},
["Blutwäsche"] = {
84454,
90946,
},
["Summon Provincial Minuteman 2"] = {
84456,
},
["Summon Provincial Minuteman 3"] = {
84457,
},
["Summon Provincial Minuteman 4"] = {
84458,
},
["Detect Sparkle Aura"] = {
84459,
},
["Kampftraining"] = {
84460,
323071,
343235,
},
["Sparkle Aura"] = {
84461,
89097,
93096,
},
["Earth Commune"] = {
84462,
},
["Portal zum Mahlstrom"] = {
84463,
84464,
},
["General Trigger 2 to Current Target"] = {
84471,
},
["Escort Harrison Initialize"] = {
84473,
},
["Summon Harrison 00"] = {
84475,
},
["Harrison Escort Periodic"] = {
84476,
},
["Harrison Aura"] = {
84477,
},
["Harrison Ping Self Applied"] = {
84478,
},
["Harrison Ping Self Removed"] = {
84479,
},
["Bauernmiliz"] = {
84480,
},
["Generic Quest Invisibility Detection 10"] = {
84481,
96718,
},
["Summon Provincial Minuteman 1 (Guardian)"] = {
84482,
},
["The Depravity of the Forsaken: Summon Camera"] = {
84483,
},
["The Depravity of the Forsaken: Summon Aradne"] = {
84484,
},
["Kieselchen"] = {
84492,
},
["Kristalline Woge"] = {
84493,
},
["General Trigger 4 to Current Target"] = {
84494,
},
["Teuflische Verderbnis"] = {
84497,
84498,
180893,
232326,
233070,
233074,
233376,
235860,
},
["The Depravity of the Forsaken: Summon Val'kyr 2"] = {
84503,
},
["Forcecast Trapcap"] = {
84508,
},
["Tödlich verwundet"] = {
84511,
93469,
183989,
223008,
247540,
},
["Teleport to Deepholm"] = {
84513,
84515,
},
["Fass mit explosivem Bier"] = {
84514,
84516,
84517,
},
["Donnerkrachen"] = {
84521,
84522,
188644,
},
["[DND] Immune"] = {
84523,
},
["The Depravity of the Forsaken: Force Phase"] = {
84525,
},
["Elektrische Instabilität"] = {
84526,
84527,
84529,
},
["Bierraserei"] = {
84528,
},
["Generic Camera Channeling Beam"] = {
84530,
88168,
},
["Cosmetic Net"] = {
84531,
84536,
112838,
160214,
},
["The Depravity of the Forsaken: Aradne Lightning"] = {
84532,
},
["Unermüdlichkeit"] = {
84535,
269262,
269267,
270596,
278615,
278982,
278989,
284459,
},
["Ride Orc Demolisher"] = {
84549,
84569,
},
["Schwund"] = {
84550,
146360,
},
["Lying Wounded 1"] = {
84557,
},
["Lying Wounded 2"] = {
84558,
},
["Blut im Wasser"] = {
84563,
128014,
142212,
153237,
153248,
175378,
175379,
216263,
270547,
276431,
276433,
279893,
279895,
297927,
297942,
358443,
358459,
358460,
358461,
},
["Klingenbarriere"] = {
84567,
103419,
149661,
149664,
149696,
},
["Phase-Twist"] = {
84568,
},
["Demolierer verlassen"] = {
84573,
},
["Düsenstrahl"] = {
84576,
84577,
84578,
84610,
89771,
90675,
90676,
285388,
285468,
318587,
465947,
465948,
465949,
},
["Abwehrende Winde"] = {
84589,
},
["[DND] Branching Death"] = {
84592,
},
["Sturmwoge"] = {
84596,
84603,
88055,
88056,
136498,
201845,
201846,
275336,
276726,
386694,
387261,
387269,
387333,
388691,
388762,
396158,
399054,
404238,
427518,
447996,
456045,
456046,
456047,
456048,
456049,
466486,
1252690,
1252691,
1252733,
1258216,
},
["Summon Harrison 01"] = {
84600,
},
["Harrison Throw Staff"] = {
84602,
},
["Defender Control Bonus"] = {
84606,
},
["Verteidigungsbastion"] = {
84608,
199128,
},
["Wasserblitzsalve"] = {
84618,
84623,
245142,
275853,
275861,
277823,
290084,
303284,
304187,
304822,
458161,
},
["Summon Staff Bunny"] = {
84624,
},
["On To Something Quest Complete"] = {
84625,
},
["Staff Impact"] = {
84639,
},
["Graupelsturm"] = {
84644,
86367,
258754,
258755,
1286760,
1286762,
1286763,
1286769,
1286788,
1286949,
1287414,
},
["Windkühle"] = {
84645,
239549,
449731,
},
["Vehicle Timer Aura"] = {
84648,
},
["Norsala Interact Credit"] = {
84649,
},
["Transform Staff"] = {
84656,
},
["Schildwache von Feralas"] = {
84657,
},
["Kriegerheld des Freiwindpostens"] = {
84658,
},
["Moonbeam Visual"] = {
84660,
96433,
98717,
128281,
193218,
240200,
240977,
},
["Generic Quest Invisibility 16"] = {
84667,
},
["Phase Shift 1"] = {
84676,
},
["Staff Camera Beam"] = {
84681,
},
["Ride Vehicle - Seat 1 - From Generic Reverse Cast"] = {
84683,
},
["Reverse Cast Ride S2"] = {
84686,
},
["Player Cast Beam"] = {
84688,
},
["Short Circuit Visual"] = {
84689,
93530,
94659,
},
["Short Circuit Visual 01"] = {
84690,
},
["[DND] Create Item - Sapta (H)"] = {
84694,
},
["[DND] Create Item - Sapta (A)"] = {
84696,
},
["[DND] Create Item - Totem (H)"] = {
84697,
},
["[DND] Create Item - Totem (A)"] = {
84698,
},
["Teleport to Therazane's Throne"] = {
84699,
},
["Teleport to Temple of Earth"] = {
84700,
},
["Blaues Leuchten"] = {
84702,
84744,
},
["Staff to Watcher Beam"] = {
84703,
},
["See Quest Invis 17"] = {
84704,
90941,
91971,
94680,
98218,
105161,
109067,
124267,
},
["See Quest Invis 18"] = {
84707,
87236,
89216,
94477,
98071,
105162,
124268,
175590,
},
["Präsenz von Cenarius"] = {
84708,
86464,
},
["Toxischer Trank"] = {
84713,
114873,
},
["Kontrolle über den Landestrand"] = {
84719,
84720,
},
["Phasenbiegung"] = {
84737,
84838,
},
["Erobern"] = {
84743,
97372,
97383,
97388,
97389,
98322,
98323,
98324,
112934,
124491,
124492,
133444,
156098,
184226,
184227,
184275,
184276,
190009,
190016,
244197,
253820,
253821,
253823,
253824,
254316,
255257,
256486,
258306,
1224787,
1224791,
1224794,
1224795,
1232503,
1233491,
1247142,
1247150,
},
["Staff to Watcher Beam Backup"] = {
84750,
},
["Fossiler Raptor"] = {
84751,
90619,
},
["Fossiles Jungtier"] = {
84752,
89693,
},
["Quest Invisibility 10"] = {
84753,
348617,
},
["Ride Tol Barad Vehicle"] = {
84754,
},
["Quest Invisibility 15"] = {
84755,
},
["Quest Invisibility 5"] = {
84756,
88195,
},
["Quest Invisibility 20"] = {
84757,
},
["Invisibility Detection Quest 5"] = {
84758,
89521,
89531,
89559,
91416,
},
["Invisibility Detection Quest 10"] = {
84759,
},
["Invisibility Detection Quest 20"] = {
84760,
},
["Invisibility Detection Quest 1"] = {
84761,
},
["Beam Test"] = {
84764,
},
["Invisibility Detection Quest 10 PLAYER"] = {
84771,
},
["Invisibility Detection Quest 5 PLAYER"] = {
84772,
},
["Timer Aura - Invis Detect 10"] = {
84773,
},
["Invisibility Detection Quest 15 PLAYER"] = {
84774,
},
["Timer Aura - Invis Detect 20"] = {
84775,
},
["Invisibility Detection Quest 20 PLAYER"] = {
84777,
},
["Timer Aura - Cancel See Invis 5 and 10"] = {
84778,
},
["Reverse Cast Ride S3 (DEMON CREATOR)"] = {
84779,
101334,
},
["Camera to Statue Beam"] = {
84781,
85333,
},
["Timer Aura - Add See Invis 15"] = {
84787,
},
["Fleshburner Cosmetic Fire Aura"] = {
84788,
},
["Fleshburner Cosmetic Fire Start"] = {
84789,
},
["Kommunikationsvorrichtung der Verlassenen"] = {
84793,
},
["Zwergischer Trinkbecher 2"] = {
84796,
},
["Paralysierender Blasrohrpfeil"] = {
84799,
},
["Augh"] = {
84805,
84808,
84809,
},
["Orc Blade"] = {
84818,
},
["Female Dwarf Carrying a Twilight Barrel"] = {
84823,
},
["Sound FX 00"] = {
84826,
},
["Schildbeherrschung"] = {
84827,
},
["Zerlegen"] = {
84832,
187708,
194349,
205435,
207777,
220913,
237243,
239190,
239194,
248566,
248593,
248594,
248595,
251834,
272502,
277483,
303378,
304000,
315910,
315913,
321334,
359282,
386488,
386490,
390515,
413418,
},
["Klingenstoß"] = {
84834,
355697,
},
["Incoming Artillery"] = {
84841,
},
["Seelenklinge"] = {
84849,
84850,
189188,
200084,
},
["Dunkler Teich"] = {
84853,
},
["Hungernde Schatten"] = {
84856,
84859,
103021,
103023,
},
["Steinsplitter"] = {
84857,
334893,
385657,
388817,
397217,
},
["Artilleriebeschuss"] = {
84858,
84864,
108040,
108041,
175840,
175856,
175858,
175859,
175860,
175861,
175862,
175863,
175870,
175874,
177852,
177864,
177876,
177877,
177878,
177879,
177880,
177881,
177882,
177900,
246110,
269089,
269090,
269091,
269092,
285929,
467424,
467426,
467427,
},
["Tentacle Ground Burst Effects"] = {
84860,
},
["Tentacle of Isorath Transform"] = {
84861,
},
["Winterschlaf"] = {
84868,
1273333,
},
["Goldener Bolzen"] = {
84869,
},
["Start Quest: Master Sergeant Zaren"] = {
84870,
},
["Suhlen"] = {
84873,
},
["Generic Quest Invisibility 1 (Vehicle)"] = {
84877,
},
["Protostrahl"] = {
84878,
},
["Überschnappen"] = {
84881,
},
["Gilneas Camera 01"] = {
84882,
84884,
},
["Gilneas Camera 02"] = {
84885,
},
["Generic Quest Invisibility 9"] = {
84886,
},
["Dunkles Zermalmen"] = {
84887,
84888,
195767,
272283,
},
["See Quest Invis 9"] = {
84889,
84894,
94050,
98115,
99040,
102398,
108842,
108879,
114608,
131437,
},
["Earthen Wing Flight Aura (ADD AREA RESTRICT)"] = {
84895,
},
["Summon Fiona's Caravan"] = {
84897,
85066,
85393,
},
["Verwesen"] = {
84900,
139316,
139317,
390220,
1244030,
1247378,
1255821,
1270443,
1270475,
1277016,
},
["Reisegruppe"] = {
84901,
},
["Summon Tarenar Sunstrike"] = {
84902,
85217,
85402,
85405,
},
["The Rattle of Bones: Summon Arikara"] = {
84903,
},
["The Writ of History: Summon Arikara"] = {
84905,
},
["The Drums of War: Summon Arikara"] = {
84906,
},
["Generic Quest Invisibility 2 (Vehicle)"] = {
84908,
},
["Josephs Jagdklinge"] = {
84910,
},
["Lava Seed"] = {
84911,
},
["Lavasäule"] = {
84912,
147115,
147116,
166516,
166518,
166519,
},
["Lavasaat"] = {
84913,
},
["Flüssigeis"] = {
84914,
84915,
84917,
},
["Kryogenische Aura"] = {
84918,
},
["Seat 03"] = {
84920,
84921,
90794,
90795,
91660,
91661,
},
["Shu'haloartefakte"] = {
84925,
},
["Seat 01"] = {
84926,
84927,
},
["Quest Credit: What Tomorrow Brings"] = {
84929,
},
["Teleport to Telescope"] = {
84930,
},
["Summon Gilneas Camera"] = {
84936,
},
["Summon Arthura"] = {
84941,
85154,
85869,
},
["Arthura/Belmont Broadcast"] = {
84942,
},
["Gilneas Summon Master Aura"] = {
84943,
},
["Summon Belmont"] = {
84944,
85079,
},
["Gravitationsschmettern"] = {
84948,
84952,
314054,
315576,
1297108,
1297112,
1297116,
1297117,
},
["Invoking the Serpent: The Rattle of Bones"] = {
84949,
},
["Invoking the Serpent: The Writ of History"] = {
84953,
},
["Invoking the Serpent: The Drums of War"] = {
84954,
},
["See Quest Invis 19"] = {
84955,
94478,
94683,
98070,
108694,
124269,
},
["Ruf des Himmels"] = {
84956,
90750,
90755,
},
["Generic Quest Invisibility 19"] = {
84957,
},
["Beruhigt"] = {
84958,
286380,
374607,
465184,
},
["Amidst Death, Life: Flower Aura"] = {
84961,
},
["Inquisition"] = {
84963,
111341,
200439,
202527,
204239,
207028,
219697,
313916,
},
["Raynes Saat"] = {
84964,
},
["Wirbelströmung"] = {
84965,
84978,
84980,
84988,
84989,
85016,
85017,
85021,
85063,
85394,
85395,
85396,
85397,
87713,
87740,
87742,
89498,
89499,
89500,
89501,
95911,
95912,
207065,
207067,
207090,
207095,
207119,
207146,
212034,
212058,
214244,
298705,
301180,
301190,
301428,
302036,
305085,
309840,
309841,
309842,
315626,
315637,
322893,
388569,
415041,
441257,
1254359,
},
["Ruf des Sieges"] = {
84966,
92224,
99713,
99740,
102434,
105133,
126679,
},
["Ruf der Vorherrschaft"] = {
84968,
92225,
99712,
99741,
102437,
105134,
126683,
},
["Ruf der Eroberung"] = {
84969,
92226,
99711,
99739,
102441,
105132,
126690,
},
["Overcharge Effect"] = {
84972,
},
["Belagerungsmodus"] = {
84974,
175032,
271223,
},
["General Trigger 01 => Belmont"] = {
84975,
},
["Tower Range Finder"] = {
84979,
},
["No Weapons for You!: Weapon Rack Fire"] = {
84981,
},
["Herbeigerufene Stürme"] = {
84982,
84983,
84986,
84987,
},
["Creator See Invis"] = {
84984,
},
["Cosmetic - Chains (Base -> Left Hand)"] = {
84990,
},
["Cosmetic - Chains (Base -> Right Hand)"] = {
84991,
},
["Rayne Transform"] = {
84995,
},
["Raid Marker 1"] = {
84996,
},
["Raid Marker 2"] = {
84997,
},
["Raid Marker 3"] = {
84998,
},
["Raid Marker 4"] = {
84999,
},
["Raid Marker 5"] = {
85000,
},
["Wolfsbannöl"] = {
85003,
},
["Woge der Eroberung"] = {
85011,
85022,
92216,
92220,
92221,
99717,
99718,
99748,
99749,
102439,
102440,
105135,
105136,
126707,
126708,
182059,
182060,
182068,
182072,
190026,
190028,
},
["Initialize Event"] = {
85012,
},
["Woge der Vorherrschaft"] = {
85013,
85024,
85027,
92218,
92219,
99719,
99720,
99742,
99743,
102435,
102436,
105137,
105138,
126705,
126706,
182057,
182058,
182067,
182070,
190027,
190030,
},
["Woge des Sieges"] = {
85014,
85032,
85034,
92217,
99721,
99722,
99746,
99747,
102432,
102433,
105139,
105140,
126700,
126702,
182062,
182063,
182069,
182071,
190025,
190029,
},
["Summon Harrison 02"] = {
85018,
},
["Summon Watcher 00"] = {
85019,
},
["Godfrey Quest Credit"] = {
85036,
},
["Update Godfrey Interactions"] = {
85037,
},
["Nach Vashj'ir teleportieren"] = {
85040,
221694,
},
["Oberster Kreuzfahrer"] = {
85043,
85416,
},
["Harrison's Rope Beam"] = {
85051,
},
["Thunderbrew's Hard Ale Grow"] = {
85070,
},
["Verwobene Schattem"] = {
85072,
},
["Generic Quest Invisibility 3 (Vehicle)"] = {
85076,
},
["Belagerungsmodus verlssen"] = {
85078,
},
["General Trigger 02"] = {
85081,
},
["Heulender Windstoß"] = {
85084,
85085,
85086,
85136,
85137,
85158,
85159,
129963,
129964,
217966,
217967,
217968,
},
["Quest Credit: The Great Escape"] = {
85091,
},
["Update Player Auras"] = {
85092,
},
["Honor and Strength: Summon Rogues"] = {
85093,
},
["Honor and Strength: Summon Rogue SW"] = {
85094,
},
["Honor and Strength: Summon Rogue SE"] = {
85095,
},
["Generic Quest Invisibility 7"] = {
85096,
},
["See Quest Invis 7"] = {
85097,
90431,
91950,
92033,
94704,
97747,
98542,
102396,
102875,
105307,
105396,
118028,
127437,
},
["Creator Summon Debris"] = {
85116,
},
["Thrown Visual"] = {
85118,
},
["Belagerungskanone"] = {
85122,
85123,
85125,
85167,
183699,
224969,
235536,
235542,
260164,
263277,
},
["Verkleidung als Todeskultist"] = {
85141,
},
["Summon Watcher Mount Bunny MAIN"] = {
85142,
},
["Flüssigkeitsprobe aufnehmen"] = {
85144,
},
["Summon Neferset Infantry 1"] = {
85148,
},
["Summon Forsaken Front Actors"] = {
85149,
},
["Summon Cromush"] = {
85151,
85868,
90407,
90408,
},
["Summon Daschla"] = {
85153,
85871,
},
["Summon Walden"] = {
85155,
85518,
85926,
},
["Summon Godfrey"] = {
85156,
85517,
85925,
},
["Summon Ashbury"] = {
85157,
85519,
85927,
},
["Watcher Ride Bunny"] = {
85160,
},
["Summon Neferset Infantry 2"] = {
85162,
},
["Summon Neferset Infantry 3"] = {
85163,
},
["Summon Forsaken Front Camera"] = {
85164,
},
["Summon Neferset Watcher 1"] = {
85168,
},
["Summon Neferset Watcher 2"] = {
85169,
},
["Schockverteidigung"] = {
85170,
86611,
86613,
86614,
86618,
86630,
86635,
94490,
96042,
},
["Nahom Battle Master"] = {
85171,
},
["Cosmetic - Cauldron Explosion (AOE)"] = {
85172,
},
["Cosmetic - BIG Cauldron Explosion (AOE)"] = {
85173,
},
["Cold Flames"] = {
85174,
},
["Godfrey Kill Credit"] = {
85177,
},
["Summon Ramkahen Infantry 1"] = {
85180,
},
["Schmiedefunken"] = {
85185,
},
["Ping Ramkahen Infantry"] = {
85187,
},
["Infanterie von Ramkahen bewegen"] = {
85188,
},
["Orc Carrying Red Dragon Egg"] = {
85193,
},
["False Start"] = {
85194,
},
["Orc Shouldering Red Dragon Egg"] = {
85196,
},
["Godfrey Transform"] = {
85198,
},
["Ashbury Transform"] = {
85200,
},
["Walden Transform"] = {
85201,
},
["Target Demon Creator"] = {
85203,
},
["Forcecast Nahom Battle Master"] = {
85204,
},
["Cancel 85149"] = {
85206,
},
["Summon Nahom Battle Camera"] = {
85208,
},
["Move Ramkahen Infantry"] = {
85212,
},
["Quest Invis 12"] = {
85213,
},
["Summon Axebite Grunt"] = {
85214,
},
["Despawn Same Creator"] = {
85215,
},
["Summon Gidwin Goldbraids"] = {
85218,
85404,
},
["Licht der Morgendämmerung"] = {
85222,
185984,
210376,
295710,
295712,
295736,
},
["Summon Ramkahen Archers 1"] = {
85224,
},
["Ping Light Bunny"] = {
85225,
},
["Move Ramkahen Archers"] = {
85226,
},
["Sonnenleuchten"] = {
85227,
90113,
92728,
},
["Human Carrying Red Dragon Egg"] = {
85229,
},
["Human Shouldering Red Dragon Egg"] = {
85230,
},
["Dwarf Carrying Red Dragon Egg"] = {
85231,
},
["Stinkatem"] = {
85234,
385186,
388060,
},
["Leichenfäulnis"] = {
85236,
331651,
},
["Blink Impact"] = {
85237,
},
["Dust Explosion"] = {
85238,
94026,
133874,
138970,
},
["Summon Dust Bunny 00"] = {
85239,
},
["Plappernden Schwarm beschwören"] = {
85243,
},
["Worgenfluch"] = {
85244,
98531,
98532,
},
["Pygmäe"] = {
85246,
},
["Magic Burst Impact"] = {
85249,
134651,
},
["Klinge vergraben"] = {
85252,
},
["Fauliger Gestank"] = {
85253,
85254,
149839,
152136,
201476,
201477,
},
["Urteil des Templers"] = {
85256,
138165,
138169,
192218,
213842,
224266,
267346,
283585,
339538,
383302,
404427,
},
["Verschlungen"] = {
85261,
134415,
150983,
180018,
236014,
236066,
245024,
250464,
389068,
412422,
445794,
445795,
453865,
453938,
453939,
453940,
459285,
459286,
459419,
459428,
1232272,
1234344,
1247180,
1252049,
1263995,
1263997,
1276292,
1299588,
},
["Lucans Verzauberung"] = {
85262,
},
["Summon Argent Warden NW"] = {
85263,
},
["Summon Argent Warden NE"] = {
85264,
},
["Summon Argent Warden SE"] = {
85265,
},
["Summon Argent Warden SW"] = {
85266,
},
["Catch Fall"] = {
85268,
85269,
85274,
85275,
},
["Summon Lirastrasza"] = {
85270,
},
["Lirastrasza High Elf Transform"] = {
85271,
},
["Portal Cosmetic Beam"] = {
85273,
97703,
},
["Portal Beam Periodic Effect Summon"] = {
85276,
},
["Shadras Gift"] = {
85278,
},
["Beidhändige Schädelhiebe"] = {
85279,
85280,
},
["Lurk Resurrect"] = {
85281,
},
["Sturz abfangen"] = {
85282,
89517,
89522,
89524,
89525,
89526,
214109,
214110,
255634,
255635,
255636,
255637,
391049,
},
["Ride Watcher - Foot Seat"] = {
85286,
},
["Transport Phase Aura"] = {
85287,
},
["Wütender Schlag"] = {
85288,
85384,
96103,
316452,
316453,
},
["Pooled Blood Puddle Visual"] = {
85290,
102254,
},
["Lurk Search"] = {
85291,
85294,
86456,
86493,
413555,
413557,
413565,
},
["Vermillion Sentinel Grab State"] = {
85292,
},
["Drake Swoop"] = {
85293,
},
["Summon Vermillion Sentinel"] = {
85295,
},
["Summon Ride Bunny - Foot"] = {
85296,
},
["Load Screen Phase Aura"] = {
85297,
},
["Ping Foot Seat"] = {
85298,
},
["Reverse Cast Ride Seat 1"] = {
85299,
192114,
280937,
280938,
280963,
280964,
280965,
280966,
280967,
280968,
280969,
280970,
280971,
280972,
280973,
280974,
280975,
280976,
280977,
280978,
280979,
281699,
328162,
330655,
},
["Summon Ride Bunny - Calf"] = {
85300,
},
["Ping Calf Seat"] = {
85301,
},
["Summon Ride Bunny - Hand"] = {
85302,
},
["Ping Hand Seat"] = {
85303,
},
["Summon Ride Bunny - Arm"] = {
85304,
},
["Ping Arm Seat"] = {
85305,
},
["Summon Ride Bunny - Neck"] = {
85306,
},
["Ping Neck Seat"] = {
85307,
},
["Prüfung der Gruft"] = {
85308,
},
["Watcher Ping Head Seat"] = {
85309,
},
["Ping Head Seat"] = {
85310,
},
["Summon Ride Bunny - Head"] = {
85312,
},
["Ping Jump Seat"] = {
85313,
},
["Generic Quest Invisibility 4 (Vehicle)"] = {
85314,
},
["Harrison's Rope Beam 01"] = {
85316,
94020,
},
["Portal zum Dalarankrater"] = {
85317,
},
["Portal zum Grabmal"] = {
85318,
},
["Summon Jump Seat"] = {
85321,
},
["Portal beschwören"] = {
85322,
111633,
114567,
162408,
189995,
199495,
199952,
203523,
217643,
298360,
323840,
323857,
389588,
400905,
421526,
421579,
1287924,
},
["Harrison's Rope Beam 02"] = {
85323,
94021,
},
["Forcecast Summon Lirastrasza"] = {
85324,
},
["Überraschung aus Landros Geschenkkiste"] = {
85325,
},
["Ping Watcher Mount"] = {
85326,
},
["Destroy Thresh'jin's Body"] = {
85327,
},
["Lahmlegender Treffer"] = {
85328,
},
["Camera to Harrison Beam"] = {
85329,
},
["Creator Summon Camera"] = {
85331,
},
["Lirastrasza Credit"] = {
85332,
},
["Summon Vex'tul"] = {
85334,
},
["Vex'tul Death"] = {
85337,
},
["Summon Chest Target"] = {
85338,
},
["Draconic Mending"] = {
85340,
85343,
85344,
85345,
},
["Ping Dust Bunnies"] = {
85341,
},
["Cosmetic - Alpha State 0% - Allow While Dead"] = {
85342,
},
["Summon Dust Bunny 01"] = {
85346,
},
["Ping Watcher Rider"] = {
85347,
},
["Summon Dust Bunny 02"] = {
85348,
},
["Schwer verletzt"] = {
85352,
130854,
148491,
204237,
208093,
210985,
211699,
268618,
307887,
431918,
1251027,
},
["Vermillion Mender Credit"] = {
85353,
},
["Kugelfischatmung"] = {
85354,
91722,
},
["Ping Finale Actors"] = {
85357,
},
["Transport Phase Bunny Spell"] = {
85358,
},
["Worgen Druid Form"] = {
85359,
},
["Portal to the Ambermill"] = {
85360,
},
["Transdimensionale Verschiebung"] = {
85361,
},
["Furor von Al'Akir"] = {
85365,
85367,
},
["Blowdart Anim Replacement"] = {
85370,
},
["Überlebenden retten"] = {
85372,
},
["Dimensional Beam"] = {
85373,
},
["Skeleton Spawn Effect"] = {
85374,
},
["Summon Lightning"] = {
85375,
109062,
},
["Kill Credit: TD Warfare Chapter III"] = {
85376,
},
["Sand Burst"] = {
85377,
85843,
},
["Summon Thordun"] = {
85378,
},
["Kill Credit for Wildhammer Escort"] = {
85382,
},
["Rubinsamen platzieren"] = {
85389,
},
["Update Player Phase/Auras"] = {
85398,
85954,
89457,
94634,
134209,
150096,
152542,
153431,
387852,
1228505,
},
["Generic Quest Invisibility 5 (Vehicle)"] = {
85399,
},
["Dimensional Collapse"] = {
85400,
},
["Verzehrende Flamme"] = {
85401,
221093,
221269,
221270,
286541,
421315,
421316,
423610,
423614,
},
["Detect: Quest Invis Zone 20 (Ambermill Shield)"] = {
85406,
},
["Ogres & Ettins: Cosmetic Throw Boulder - South"] = {
85407,
},
["Gravely Wounded Sleep State"] = {
85408,
},
["Ambermill Mage Transform"] = {
85409,
},
["Archmage Altaeric Transform"] = {
85410,
},
["Blutlache"] = {
85412,
85470,
85471,
275017,
398919,
1301052,
},
["Pooled Blood Grow Visual"] = {
85413,
85414,
},
["See Thordun in the Shores"] = {
85426,
},
["See Thordun in Highbank"] = {
85427,
},
["Pooled Blood Transform"] = {
85430,
},
["Dämmerschwingenflimmern"] = {
85431,
},
["Duskwing's Flare Visual"] = {
85432,
},
["Fluch des Grabwächters"] = {
85434,
},
["Landros Beutekiste"] = {
85435,
},
["Heimtückische Klinge"] = {
85436,
115024,
333376,
333387,
344230,
},
["Summon Flower, Red"] = {
85439,
},
["Summon Flower, Red Stemmed"] = {
85440,
},
["Summon Flower, Blurple"] = {
85441,
},
["Summon Flower, Blurple Stemmed"] = {
85442,
},
["Summon Flower, Green"] = {
85443,
},
["Summon Flower, Green Stemmed"] = {
85444,
},
["Narianna's Enchantment"] = {
85447,
},
["Detonation Master"] = {
85450,
},
["Todeswandeln"] = {
85451,
},
["Stray Land Mine - Summon Explosion Bunny"] = {
85452,
},
["Scourge Siege Engineer Information"] = {
85453,
},
["Ogres & Ettins: Cosmetic Throw Boulder - North"] = {
85465,
},
["Hand Cast Visual"] = {
85469,
85475,
},
["Laser Beam Force Reset"] = {
85472,
},
["[DND] Hide Text"] = {
85474,
},
["Pooled Blood"] = {
85476,
},
["Geronnenes Blut"] = {
85477,
258525,
273198,
311145,
1292505,
1292552,
1306922,
1306925,
},
["Artillerieleuchtpistole"] = {
85478,
85481,
},
["Call in the Artillery: Cannonball - South"] = {
85485,
},
["Call in the Artillery: Cannonball - Southwest"] = {
85486,
},
["Call in the Artillery: Cannonball - Northeast"] = {
85489,
},
["Force Vermillion Egg"] = {
85491,
},
["Call in the Artillery: Cannonball - North"] = {
85493,
},
["Geschwindigkeit des Lichts"] = {
85499,
306396,
1227878,
1253055,
},
["Uldum Mercenary Kit"] = {
85500,
},
["Vermillion Flame Breath Timer"] = {
85501,
},
["Vermillion Flame Breath Aura"] = {
85502,
},
["Vermillion Flame Breath"] = {
85503,
},
["Zinnoberbombardement"] = {
85505,
85506,
},
["Vermillion Strafe Master"] = {
85507,
},
["Battlefront Broadcast"] = {
85515,
},
["Battlefront Summon Master Aura"] = {
85516,
},
["Böse Aegis"] = {
85521,
},
["Land Mine Periodic"] = {
85523,
},
["Macht der Verlassenen"] = {
85524,
280844,
416272,
},
["Lordaerons Ruf"] = {
85525,
},
["Portal formen"] = {
85528,
85529,
},
["Portal to Stormwind Visual"] = {
85530,
},
["Prefight Visual: North"] = {
85532,
},
["See Portal in Highbank"] = {
85533,
},
["Smothering Overgrowth"] = {
85535,
},
["Spektralexplosion"] = {
85536,
},
["Prefight Visual: West"] = {
85537,
},
["Prefight Visual: East"] = {
85538,
},
["Stormwind Portal to Highbank"] = {
85545,
},
["Portal nach Sturmwind in Hochstade"] = {
85546,
},
["Mod Aura Vision - Scout's Journal"] = {
85548,
},
["Cosmetic - Loot Sparkles (Mod Aura Vision 1)"] = {
85549,
112882,
116228,
},
["Reanimate Corpsebeast"] = {
85550,
},
["Bedeckenden Überwuchs beschwören"] = {
85551,
},
["SI:7 Drop: Summon Wildhammer Gryphon"] = {
85552,
},
["Leichnam verbrennen"] = {
85555,
155731,
180071,
194065,
194067,
194068,
194069,
252452,
443881,
},
["The Baron's Cannon - Parachute Periodic"] = {
85557,
},
["The Baron's Cannon - Force Cast Fall Aura"] = {
85558,
},
["Loot Sparkles (Mod Aura Vision 1)"] = {
85560,
},
["Portal to Highbank Visual"] = {
85561,
},
["Verschobene Realität"] = {
85564,
93055,
291411,
},
["Summon Baron's Cannon Bunny"] = {
85565,
},
["Ohrenbetäubende Winde"] = {
85573,
89136,
93166,
},
["Verwitternde Winde"] = {
85576,
89137,
93168,
},
["Unterkühlende Winde"] = {
85578,
89135,
93163,
198348,
198484,
326787,
326788,
326795,
},
["Quest Credit: Of No Consequence"] = {
85580,
},
["Of No Consequence Dummy"] = {
85581,
},
["Dampfdruck-Sprengschirm"] = {
85582,
},
["Argentumlichtbrunnen beschwören"] = {
85590,
},
["Glühen des Lichtbrunnens"] = {
85591,
},
["Leichter Beschuss"] = {
85593,
258051,
258052,
258055,
},
["Holy Overload"] = {
85594,
},
["Light Barrage Visual"] = {
85601,
},
["Force Trigger"] = {
85603,
85605,
85607,
85744,
},
["Gidwins Ruhestein"] = {
85609,
},
["Fiona's Left Hand Rope"] = {
85610,
},
["Fiona's Right Hand Rope"] = {
85611,
},
["Fionas Glücksbringer"] = {
85612,
},
["Gidwins Waffenöl"] = {
85613,
},
["Tarenars Talisman"] = {
85614,
},
["Pamelas Puppe"] = {
85615,
},
["Vex'tuls Armbinden"] = {
85616,
},
["Argus' Tagebuch"] = {
85617,
},
["Rimblats Stein"] = {
85618,
},
["Beezils Zahnrad"] = {
85619,
},
["Alchemietarot"] = {
85621,
85857,
85858,
85859,
85860,
},
["Yances Spezialburger"] = {
85624,
},
["Quest Invis 7"] = {
85629,
},
["Slower Tentacle Stand"] = {
85630,
85632,
85633,
},
["Kor'kron Drop: Summon Crushblow Wind Rider"] = {
85631,
},
["Lichtschlag"] = {
85634,
},
["Vextuls Stärke"] = {
85635,
},
["Ruhe des Erdgeists"] = {
85636,
},
["Companion Periodic Heal"] = {
85642,
},
["Überschatteter Speer"] = {
85644,
85645,
},
["GFR: Summon Gidwin Goldbraids"] = {
85649,
},
["GFR: Summon Baroness Anastari"] = {
85650,
},
["GFR: Summon Tarenar Sunstrike"] = {
85651,
},
["GFR: Summon Fiona"] = {
85652,
},
["GFR: Summon Rimblat Earthshatter"] = {
85653,
},
["Azil Visual"] = {
85654,
},
["GFR: Summon Argus Highbeacon"] = {
85655,
},
["GFR: Summon Vex'tul (Live)"] = {
85656,
},
["GFR: Summon Lord Raymond George"] = {
85657,
},
["GFR: Summon Vex'tul (Dead)"] = {
85658,
},
["GFR: Summon Pamela Redpath"] = {
85659,
},
["GFR: Summon Camera"] = {
85663,
},
["Umbralflammen"] = {
85664,
85679,
},
["Move the Mountain: Hidden Explosives Detonated"] = {
85665,
},
["Guardian Taunt"] = {
85667,
},
["Rundumtritt"] = {
85668,
115156,
121250,
128304,
128305,
131761,
138708,
165553,
182680,
255288,
1238360,
},
["Agro Protectors Script"] = {
85670,
},
["Tower Range Finder Periodic"] = {
85671,
},
["Agro Protectors"] = {
85672,
},
["Wort der Herrlichkeit"] = {
85673,
150631,
280098,
315921,
},
["Summon Dempsey"] = {
85678,
},
["GFR: Summon Doppelganger"] = {
85680,
},
["Stiefelwurf"] = {
85681,
},
["GFR: Mirror Image Aura"] = {
85682,
},
["GFR: Script Effect Player Cast Mirror Image"] = {
85683,
},
["Stand Anim Variation 0 Only"] = {
85684,
},
["Summon Infernal Dummy"] = {
85686,
},
["Agro Protectors Aura"] = {
85688,
},
["Gewitztheit des Fuchses"] = {
85690,
},
["Kommunikation mit Geistern"] = {
85695,
85707,
85708,
85781,
85782,
85783,
140251,
},
["Saphirsicht"] = {
85697,
},
["Move the Mountain: Summon Skullcrusher the Mountain"] = {
85698,
},
["Drachenmalstoß"] = {
85700,
146704,
146747,
},
["Move the Mountain: Purple Cloud"] = {
85701,
},
["Cancel Sapphire Sight"] = {
85703,
},
["Choking Sands Visual"] = {
85704,
},
["Heilige Kraft!"] = {
85705,
},
["Gesegnet vom Feuer"] = {
85709,
},
["Gesegnet von der Luft"] = {
85711,
},
["Gesegnet von der Erde"] = {
85712,
},
["Himmelssturz"] = {
85719,
87850,
124084,
189634,
189635,
},
["Angriffssignal"] = {
85720,
243345,
243350,
243351,
243352,
243353,
},
["Mais aufpoppen"] = {
85723,
},
["Popcornexplosion"] = {
85724,
85729,
},
["Unbewaffnetes Krachen"] = {
85732,
},
["Fauliger Saft"] = {
85733,
},
["Kürbis zermatschen"] = {
85735,
},
["Durchdringende Verderbnis"] = {
85737,
144657,
},
["Conversation Trigger 06"] = {
85743,
},
["Crowley Subdued and Captured"] = {
85750,
},
["Summon Enraged Trogg"] = {
85754,
},
["Winds Distance Checker"] = {
85763,
},
["Seuchenbombennebel"] = {
85764,
85765,
},
["TAD Tractor Beam"] = {
85771,
},
["Ride TAD"] = {
85772,
},
["Goblinbeschuss"] = {
85773,
85774,
133000,
},
["Force Cast Ride TAD"] = {
85775,
},
["Summon Mortar Bunny"] = {
85778,
},
["Cosmetic - Alpha State 50% (Allow While Dead)"] = {
85779,
},
["Schmerzensklagen"] = {
85780,
},
["Heth'Jatar rufen"] = {
85784,
},
["Runenschriftrolle der Seelenstärke II"] = {
85785,
},
["Seelenverderber"] = {
85788,
},
["Verderbte Seele"] = {
85790,
155229,
184700,
},
["Düsterwolkenzorn"] = {
85791,
},
["Seelenzertrümmerung"] = {
85792,
318349,
1218617,
1218619,
1218620,
1317484,
1317487,
1317490,
1317491,
1317564,
},
["Create Scout's Journal"] = {
85796,
},
["Create Broken Spectacles"] = {
85798,
},
["Phasenverbrennung"] = {
85799,
},
["DPS Caster Crit Damage Bonus"] = {
85801,
},
["Selbstloser Heiler"] = {
85804,
114250,
128863,
216777,
469434,
469435,
},
["Cancel Summon Tarenar Sunstrike"] = {
85807,
},
["Generic Quest Invisibility 6 (Vehicle)"] = {
85809,
},
["See Quest Invis 20"] = {
85810,
87867,
89215,
89949,
91953,
98304,
99354,
107027,
108695,
152426,
},
["Ruf des Häuptlings"] = {
85812,
85814,
85815,
},
["Generic Quest Invisibility 20"] = {
85813,
},
["GFR: Summon Beezil Linkspanner"] = {
85833,
},
["Seelenstärke der Ahnen"] = {
85838,
85856,
207400,
207401,
},
["ÜBÄRlebensinstinkte"] = {
85847,
},
["Companion Chat Spell"] = {
85848,
},
["Pamela's Doll - Summon"] = {
85849,
},
["Leerenseele"] = {
85850,
85852,
85853,
140521,
140522,
175816,
},
["Chain Visual 2"] = {
85861,
},
["Mortar Being Fired"] = {
85862,
},
["Summon Slyvanas"] = {
85864,
},
["Troglodytenschlag"] = {
85867,
},
["Silverpine Finale Master Summon Script"] = {
85872,
85955,
},
["Strom der Dankbarkeit"] = {
85873,
},
["Sparking Console With Smoke"] = {
85875,
},
["Summon Wyrmbane"] = {
85879,
},
["Silverpine Finale Master Summon Script (Bad Guys)"] = {
85880,
},
["AICast Bad Guy Summon"] = {
85881,
},
["Powder Keg Mod Aura Vision"] = {
85884,
},
["Summon Watcher 01"] = {
85885,
},
["Deathblade Shredder - Missile Launcher Visual"] = {
85886,
},
["Summon Watcher Mount Bunny 01"] = {
85887,
},
["Argent Flare Visual"] = {
85888,
},
["Argentumleuchtfackel"] = {
85889,
},
["Ping Watcher Mount 01"] = {
85890,
},
["Camera to Statue Beam 01"] = {
85893,
},
["Summon Watcher 02"] = {
85895,
},
["Summon Watcher Mount Bunny 02"] = {
85896,
},
["Bergungsexperten rufen"] = {
85897,
},
["Summon Highbank Skirmisher"] = {
85899,
},
["Up to the Citadel: Summon SI:7 Squad Commander"] = {
85902,
},
["Up to the Citadel: Summon SI:7 Agent"] = {
85903,
},
["Ping Finale Actors 01"] = {
85905,
},
["Summon Watcher 03"] = {
85907,
},
["Summon Watcher Mount Bunny 03"] = {
85908,
},
["Reparaturen"] = {
85910,
},
["Summon Deathblade Shredder"] = {
85914,
},
["Raketenbeschuss des Todesklingenschredders"] = {
85915,
},
["Up to the Citadel: Summon Kor'kron Squad Commander"] = {
85916,
},
["Up to the Citadel: Summon Kor'kron Assassin"] = {
85917,
},
["Schredder verteidigen"] = {
85921,
},
["Pre-Tipping Aura"] = {
85923,
},
["Silverpine Finale Master Summon Script (Godfrey+)"] = {
85924,
},
["AICast Godfrey+ Summon"] = {
85928,
},
["Transform Creator"] = {
85929,
},
["Summon Falling Rocks 00"] = {
85930,
},
["Sylvanas Trigger 01"] = {
85931,
},
["Reverse Cast Summon Rocks"] = {
85932,
},
["Summon Rocks Script"] = {
85933,
},
["Schild der Val'kyr"] = {
85934,
},
["Summon Falling Rocks 01"] = {
85935,
},
["Summon Falling Rocks 02"] = {
85936,
},
["Summon Dust Bunny 03"] = {
85937,
},
["Summon Dust Bunny 04"] = {
85938,
},
["Summon Dust Bunny 05"] = {
85939,
},
["Summon Dust Bunny 06"] = {
85940,
},
["Summon Dust Bunny 07"] = {
85941,
},
["Summon Dust Bunny 08"] = {
85942,
},
["Summon Dust Bunny 09"] = {
85943,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
