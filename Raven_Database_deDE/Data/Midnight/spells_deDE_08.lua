local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "deDE" then return end

local spells = {
["Lavafeger"] = {
165152,
},
["Fische dem Drachen vorwerfen"] = {
165153,
},
["[DNT] Cosmetic - Heart State"] = {
165155,
},
["New Babies: Quest Completion Dummy Event to Digrem"] = {
165156,
},
["Zum Thron der Elemente teleportieren"] = {
165158,
},
["Garrison - Has Mug"] = {
165159,
},
["New Babies: Quest Completion Digrem Knocked Down"] = {
165160,
},
["Fisch festhalten"] = {
165163,
},
["Summon Portal and Force Cast Summon Drek'Thar"] = {
165165,
},
["Overgrown Outpost - Ignore Movement Force"] = {
165167,
},
["Spektrale Abstimmung"] = {
165170,
},
["Geisterhafter Nebel"] = {
165171,
165235,
165801,
165869,
},
["Siegesmelodie der Allianz"] = {
165174,
165176,
},
["In den Knollen"] = {
165177,
},
["Grenze der Leere"] = {
165178,
165181,
165675,
166123,
166128,
},
["Geschreddert"] = {
165180,
},
["Erz sammeln"] = {
165184,
437017,
451027,
},
["Glücksbringer der Blutklauen"] = {
165185,
},
["Makelloses Erz"] = {
165186,
},
["Hataarus Kristall lädt sich auf"] = {
165187,
},
["Debug - Garrison - Push Advert - Attack Enemy (short)"] = {
165188,
},
["Debug - Garrison - Suppress Advert - Attack Enemy"] = {
165189,
},
["Fluch von Kor'lok"] = {
165192,
},
["Dornrankenfliegenfalle wachsen lassen"] = {
165199,
},
["Tugging Tendril - Death"] = {
165200,
},
["Hataarus Kristallgeschoss"] = {
165205,
},
["Fischbeißen"] = {
165207,
},
["Verseuchte Krallen"] = {
165208,
1256584,
1256586,
},
["Hataarus Kristalleinschlag"] = {
165212,
},
["Wütendes Gewächs"] = {
165213,
169486,
},
["Architekt beschwören"] = {
165214,
},
["Force Current Target to Ride Me"] = {
165217,
328327,
},
["Vision der Bindung"] = {
165218,
},
["Steinbrecher"] = {
165220,
165224,
165250,
405075,
405219,
405225,
405286,
414552,
1288484,
1288533,
1288538,
1289092,
1289153,
1289154,
1302772,
1310371,
},
["Brennende Infusion"] = {
165223,
},
["Fliegenfallendämpfe"] = {
165226,
165227,
},
["Gronnjägerspeer"] = {
165228,
},
["Gastwirt beschwören"] = {
165240,
300542,
},
["Summon - Khadgar (Opens Portal)"] = {
165242,
},
["Schlammschlacht"] = {
165244,
165245,
},
["Precast / Cast Test Missile"] = {
165251,
},
["Eimer tragen"] = {
165253,
239387,
239397,
272333,
1239523,
},
["Eimer tragen (voll)"] = {
165254,
},
["Kränkliche argianische Hydra beschwören"] = {
165256,
},
["Escape Arena Credit"] = {
165265,
},
["Summon - Pippers (Portal)"] = {
165273,
},
["Summon - Garrison Laborer 001 (Portal)"] = {
165274,
},
["Summon - Assistant Brightstone 002 (Portal)"] = {
165275,
},
["Summon - Garrison Laborer 003 (Portal)"] = {
165276,
},
["Summon - Garrison Laborer 004 (Portal)"] = {
165277,
},
["Summon - Starfall Sentinel 001 (Portal)"] = {
165278,
},
["Apexisgeschützturm beschwören"] = {
165279,
},
["Summon - Delas Moonfang (Portal)"] = {
165280,
},
["Beschwören - Holzstapel"] = {
165281,
165285,
},
["Garrison - Dwarf Male - Carrying Lumber"] = {
165284,
},
["Protuberanz"] = {
165287,
},
["Kill Credit - Portal Opens (Back Up)"] = {
165289,
},
["Cosmetic - Emote Eat"] = {
165290,
},
["Transform - Archmage Khadgar - Raven Form"] = {
165291,
},
["Hemet's Happy Hunting Grounds: Hemet Fires Rifle"] = {
165292,
},
["Hemet's Happy Hunting Grounds: Hemet Throws Dynamite"] = {
165293,
},
["Dummy Aura - See Khadgar (Opening Portal)"] = {
165294,
},
["Cancel Dummy Aura - Dummy Aura - See Khadgar (Opening Portal)"] = {
165295,
},
["Feurige Gitter"] = {
165296,
165297,
},
["Greif beschwören"] = {
165301,
199492,
199691,
252838,
262018,
262048,
277166,
},
["Forschung: Mitternachtstinte"] = {
165304,
},
["Manaraub"] = {
165305,
},
["Mit Nobundo Zwiesprache halten"] = {
165306,
},
["Hemet's Happy Hunting Grounds: Hemet Throws Bottle"] = {
165311,
},
["Cosmetic Void Missile"] = {
165316,
165317,
171058,
},
["Greift mit Erde an"] = {
165318,
165322,
},
["Glitzermottling"] = {
165319,
},
["Sturmbö"] = {
165329,
165330,
},
["Item - Warrior T17 Arms 4P Bonus"] = {
165336,
},
["Item - Warrior T17 Fury 2P Bonus"] = {
165337,
},
["Item - Warrior T17 Protection 2P Bonus"] = {
165338,
},
["Schildmeister"] = {
165340,
},
["Item - Warrior T17 Arms 2P Bonus"] = {
165345,
},
["Drachenschlaf"] = {
165347,
},
["Hemets Fass mit Bräu"] = {
165348,
},
["Item - Warrior T17 Fury 4P Bonus"] = {
165349,
},
["Amokfahrer"] = {
165350,
},
["Item - Warrior T17 Protection 4P Bonus"] = {
165351,
},
["Item - Monk T17 Brewmaster 4P Bonus"] = {
165352,
},
["Item - Monk T17 Brewmaster 2P Bonus"] = {
165353,
},
["Schnelle Reflexe"] = {
165356,
1241851,
},
["Durchbohrender Wirbel"] = {
165371,
165373,
165384,
165385,
},
["Defense System Trigger Aura"] = {
165382,
},
["Netherwahnsinn"] = {
165388,
},
["Item - Monk T17 Windwalker4P Bonus"] = {
165402,
},
["Item - Monk T17 Windwalker2P Bonus"] = {
165403,
},
["Item - Monk T17 Mistweaver 2P Bonus"] = {
165404,
},
["Sägeblattschuss abfeuern"] = {
165405,
},
["Item - Druid T17 Guardian 2P Bonus"] = {
165410,
},
["Arkananomalie"] = {
165412,
165413,
165414,
441959,
452865,
1225330,
1225332,
1225561,
1225563,
1225586,
1227776,
},
["Eisiger Windstoß"] = {
165416,
},
["Tier herbeiholen"] = {
165417,
},
["SpecialUnarmed With Earth"] = {
165420,
},
["Item - Druid T17 Guardian 4P Bonus"] = {
165423,
},
["Armbrust abfeuern"] = {
165426,
182106,
265499,
276657,
329020,
376942,
377722,
},
["Schattenhafte Brut"] = {
165428,
296844,
297007,
},
["Beschwören - Glanzauges Talbuk"] = {
165429,
},
["Item - Druid T17 Feral 2P Bonus"] = {
165431,
},
["Item - Druid T17 Feral 4P Bonus"] = {
165432,
},
["Item - Druid T17 Balance 2P Bonus"] = {
165433,
},
["Zu K'ara zurückkehren"] = {
165434,
},
["Schatteneinheit"] = {
165435,
165436,
},
["Item - Druid T17 Restoration 2P Bonus"] = {
165437,
},
["Item - Paladin T17 Holy 2P Bonus"] = {
165438,
},
["Item - Paladin T17 Retribution 4P Bonus"] = {
165439,
},
["Item - Paladin T17 Retribution 2P Bonus"] = {
165440,
},
["Larry Test Polymorph Turret"] = {
165444,
},
["Item - Paladin T17 Protection 2P Bonus"] = {
165446,
},
["Glaubensbarrikade"] = {
165447,
},
["Item - Warlock T17 Affliction 2P Bonus"] = {
165448,
},
["Item - Warlock T17 Affliction 4P Bonus"] = {
165449,
},
["Item - Warlock T17 Demonology 2P Bonus"] = {
165450,
},
["Item - Warlock T17 Demonology 4P Bonus"] = {
165451,
},
["Item - Warlock T17 Destruction 4P Bonus"] = {
165452,
},
["Item - Warlock T17 Destruction 2P Bonus"] = {
165455,
},
["Forschung: Löwentinte"] = {
165456,
},
["Item - Mage T17 Fire 2P Bonus"] = {
165458,
},
["Item - Mage T17 Fire 4P Bonus"] = {
165459,
},
["Forschung: Jadefeuertinte"] = {
165460,
},
["Forschung: Firmamenttinte"] = {
165461,
},
["Forschung: Perlmutttinte"] = {
165463,
},
["Forschung: Astraltinte"] = {
165464,
},
["Forschung: Meerestinte"] = {
165465,
},
["Forschung: Schwarzfahltinte"] = {
165466,
},
["Forschung: Traumtinte"] = {
165467,
},
["Item - Mage T17 Frost 4P Bonus"] = {
165469,
},
["Item - Mage T17 Frost 2P Bonus"] = {
165470,
},
["Item - Mage T17 Arcane 2P Bonus"] = {
165475,
},
["Item - Mage T17 Arcane 4P Bonus"] = {
165476,
},
["Item - Rogue T17 Combat 4P Bonus"] = {
165478,
},
["Item - Rogue T17 Combat 2P Bonus"] = {
165480,
},
["Item - Rogue T17 Subtlety 2P Bonus"] = {
165482,
},
["Höchst dramatisch"] = {
165483,
},
["Schlafpulver"] = {
165488,
275296,
275301,
},
["Sleep Powder Visual"] = {
165489,
},
["Warm Up Defense of Karabor Scenario"] = {
165490,
},
["Auf Hochtouren"] = {
165491,
177292,
280115,
},
["Rexxar beschwören"] = {
165492,
165493,
166696,
166703,
167374,
167375,
168957,
220816,
284457,
285773,
285775,
460247,
460306,
},
["Schlitzer beschwören"] = {
165496,
165709,
165725,
1219084,
},
["Solarkugel"] = {
165497,
165498,
313017,
1254323,
1254326,
1254353,
1254355,
},
["The Might of the Alliance: Launch Nagrand 6.0 Finale Scenario"] = {
165499,
},
["The Might of the Alliance: Spin Up Scenario"] = {
165500,
},
["Blitze ausstoßen"] = {
165502,
165503,
},
["Verjüngender Helmling"] = {
165504,
},
["Schnelle Klingen"] = {
165509,
},
["Lachender Schädel"] = {
165512,
},
["Item - Rogue T17 Subtlety 4P Bonus"] = {
165514,
},
["Schwächen aufspüren"] = {
165515,
},
["Item - Rogue T17 Assassination 2P Bonus"] = {
165516,
},
["Item - Hunter T17 Beast Mastery 2P Bonus"] = {
165517,
},
["Item - Hunter T17 Beast Mastery 4P Bonus"] = {
165518,
},
["Item - Hunter T17 Marksmanship 2P Bonus"] = {
165519,
},
["The Might of the Horde: Spin Up Scenario"] = {
165522,
},
["Item - Hunter T17 Marksmanship 4P Bonus"] = {
165525,
},
["The Might of the Horde: Launch Nagrand 6.0 Finale Scenario"] = {
165529,
},
["Verwundeter Verteidiger"] = {
165538,
},
["Item - Hunter T17 Survival 2P Bonus"] = {
165544,
},
["Item - Hunter T17 Survival 4P Bonus"] = {
165545,
},
["Item - Death Knight T17 Frost 2P Bonus"] = {
165547,
},
["Flucht aus der Arena"] = {
165549,
},
["The Might of the Alliance: Speak with Vindicator Yrel Kill Credit"] = {
165550,
},
["The Might of the Horde: Speak with Durotan Kill Credit"] = {
165552,
},
["Sterilisierer"] = {
165555,
165560,
},
["Sterilisierungsgas"] = {
165562,
},
["Wiederaufstiegszeit"] = {
165563,
},
["Forschung: Mondlichttinte"] = {
165564,
},
["Cosmetic Lobstrok Undeath"] = {
165565,
},
["Rückschritt"] = {
165566,
},
["Item - Death Knight T17 Frost 4P Bonus"] = {
165568,
},
["Gefrorene Runenklinge"] = {
165569,
170202,
178808,
},
["Item - Death Knight T17 Blood 4P Bonus"] = {
165571,
},
["Erneut auf Eberhard aufsteigen"] = {
165572,
},
["Item - Death Knight T17 Unholy 4P Bonus"] = {
165574,
},
["Item - Death Knight T17 Unholy 2P Bonus"] = {
165575,
},
["Item - Shaman T17 Restoration 2P Bonus"] = {
165576,
},
["Item - Shaman T17 Elemental 2P Bonus"] = {
165577,
},
["Leichenodem"] = {
165578,
165579,
},
["Item - Shaman T17 Elemental 4P Bonus"] = {
165580,
},
["Quest Complete - Ping the Zealot"] = {
165582,
},
["Alptraumgift"] = {
165586,
168889,
190622,
},
["Kaserne beschwören"] = {
165588,
},
["Arsenal beschwören"] = {
165590,
339717,
},
["Bissattacke auslösen"] = {
165592,
},
["Alptraum beschwören"] = {
165593,
168891,
200687,
322283,
322284,
322285,
344437,
344441,
},
["Alptraumschlag"] = {
165594,
168890,
332930,
332931,
},
["Starren des Abgrunds"] = {
165595,
178543,
},
["Illusion Effigy Mirror Image"] = {
165596,
},
["Illusion Effigy Area Trigger"] = {
165597,
},
["Eisernen Ansturm auslösen"] = {
165598,
},
["Jagd - Tempobuff"] = {
165599,
},
["1. Talentgruppe freigeschaltet"] = {
165600,
},
["Cosmetic - Mayor Nurg's Shredder Fungus"] = {
165602,
},
["Sabotieren"] = {
165603,
211643,
252164,
281102,
442595,
},
["Item - Shaman T17 Enhancement 2P Bonus"] = {
165605,
},
["Sonneninfusion"] = {
165606,
171503,
222010,
},
["Leerenfesseln"] = {
165607,
1286239,
1286305,
1286306,
},
["Kill Credit - Iron Demolisher"] = {
165608,
},
["Item - Shaman T17 Enhancement 4P Bonus"] = {
165610,
},
["Naielle beschwören"] = {
165612,
},
["Item - Priest T17 Discipline 2P Bonus"] = {
165614,
},
["Summon Guard 3"] = {
165617,
},
["Fungusmissgeburt beschwören"] = {
165619,
},
["Item - Priest T17 Holy 2P Bonus"] = {
165621,
},
["Garrison - Attack - Victory - Horde - High"] = {
165624,
},
["Test Skybox"] = {
165626,
},
["Garrison - Attack - Victory Sound (Music) - Horde"] = {
165627,
},
["Item - Priest T17 Shadow 2P Bonus"] = {
165628,
},
["Item - Priest T17 Shadow 4P Bonus"] = {
165629,
},
["Maladaar und Qiana kommen herein"] = {
165632,
},
["Liadrin und Olin kommen herein"] = {
165633,
},
["Item - Warrior WoD PvP Arms 2P Bonus"] = {
165636,
},
["Angriffskristall"] = {
165637,
},
["Item - Warrior WoD PvP Fury 2P Bonus"] = {
165639,
},
["Item - Warrior WoD PvP Protection 2P Bonus"] = {
165641,
},
["Tötet Eberhard"] = {
165643,
},
["Minenfeld legen"] = {
165645,
165646,
165649,
165651,
165652,
165654,
165659,
165661,
},
["Vignette - Summon Nizzix Missfire"] = {
165653,
},
["Beschwören - Explosion"] = {
165656,
},
["Insel der Schatten"] = {
165660,
},
["Opferpakt"] = {
165662,
175555,
175556,
175900,
320004,
320005,
327574,
327611,
327965,
},
["Eberhard reiten"] = {
165665,
},
["Arkane Aegis"] = {
165667,
214089,
1232707,
1232711,
1232720,
1234422,
1234423,
1234424,
1234425,
1234426,
},
["Verschmelzende Seelen"] = {
165668,
},
["Item - Warrior WoD Warrior 4P Bonus"] = {
165670,
},
["Teufelsflammensäure"] = {
165673,
},
["Item - 1H Weapon Proc Instant Damage"] = {
165678,
},
["Flammenkuss"] = {
165679,
},
["Peitschende Leere"] = {
165685,
},
["Instabiler Boden"] = {
165686,
211750,
256801,
344503,
403207,
403212,
403214,
},
["Totem der Leerenmonstrosität"] = {
165689,
},
["Verletztes Mannschaftsmitglied beschwören"] = {
165690,
},
["Item - Monk WoD PvP Brewmaster 2P Bonus"] = {
165691,
},
["Force Cast Summon Injured Crewman"] = {
165693,
},
["Leerenmonstrosität"] = {
165694,
},
["Void Totem Maintain Summon"] = {
165695,
},
["Item - Monk WoD PvP Mistweaver 4P Bonus"] = {
165697,
},
["Item - Druid WoD PvP Feral 4P Bonus"] = {
165698,
},
["Wundbrand"] = {
165699,
278514,
},
["Item - Druid WoD PvP Balance 2P Bonus"] = {
165701,
},
["Debug - Garrison - Remove Need, Hotspot (Run)"] = {
165706,
},
["Item - Druid WoD PvP Restoration 4P Bonus"] = {
165707,
},
["Verkohltes Urtum"] = {
165710,
},
["Garrison - Attack - Goren Spawn in, Pre-"] = {
165716,
},
["Kriegsmaschinen zum Schweigen bringen: Eiserne Kriegsmaschine beschwören - Horde"] = {
165724,
},
["Garrison - Attack - Goren Spawn in, Pre-, Attack Guard"] = {
165727,
},
["Garnisonsspezialisierung erlernen: Minenwache"] = {
165728,
},
["Anhängerin: Kaz die Kreischende"] = {
165729,
},
["Schmiedesturm"] = {
165756,
165759,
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
["Leiche auferwecken"] = {
165765,
},
["Giftdurchwobenes Netz"] = {
165776,
165777,
217382,
},
["Spinnlingausbruch"] = {
165780,
},
["Rune des ewigen Verschlingens"] = {
165787,
165794,
},
["Garrison - Attack - Boss Intro Sound - Breakers"] = {
165789,
},
["Garrison - Attack - Boss Intro Sound - minions -  Breakers"] = {
165790,
},
["Mit der Leere Zwiesprache halten"] = {
165791,
1248050,
1248055,
1248060,
1262475,
1263376,
1263378,
},
["Chars Ritual"] = {
165795,
},
["Kampfgetümmel"] = {
165796,
},
["Give Ritual Participant Quest Credit"] = {
165799,
},
["Telaartalbuk"] = {
165803,
},
["Feuerstab des Kriegsmeisters"] = {
165804,
},
["Aufmaul beschwören"] = {
165805,
172365,
172380,
},
["Sturm der Leere"] = {
165806,
165812,
165815,
165818,
167039,
167040,
171689,
171714,
244922,
244925,
244928,
260226,
260229,
260509,
260524,
260525,
286294,
286301,
316011,
316013,
316014,
316016,
426806,
426819,
427353,
427354,
},
["Waffe aufwerten"] = {
165808,
171652,
171653,
177361,
177362,
178250,
181407,
181411,
181413,
187500,
187504,
187506,
187523,
187527,
187529,
187535,
187550,
187552,
189236,
189237,
189238,
189239,
},
["Verbrenner"] = {
165813,
165823,
165829,
464149,
464163,
464164,
464165,
467821,
1221385,
},
["Unheiliger Schleier"] = {
165814,
},
["Scene: Flame On"] = {
165816,
},
["Ping Maraad - Starting Exarch Quests"] = {
165827,
},
["Jump Charge Demon Creator + Ride Me"] = {
165834,
},
["Rüstung aufwerten"] = {
165836,
168095,
168120,
168865,
168867,
171223,
171224,
171640,
171649,
173014,
173023,
178247,
181406,
181408,
181409,
181410,
181412,
181414,
187499,
187501,
187502,
187503,
187505,
187507,
187522,
187524,
187525,
187526,
187528,
187530,
187537,
187538,
187539,
187541,
187546,
187551,
188675,
188677,
225158,
225160,
225161,
239242,
239245,
239246,
239247,
239248,
},
["Durchbohrende Ranken"] = {
165839,
},
["Item - Attacks Proc Versatility"] = {
165840,
},
["Bone Spike Graveyard"] = {
165842,
},
["Auszeichnung des Gladiators"] = {
165844,
181201,
344883,
365043,
396081,
1307761,
1317188,
},
["Einhüllende Nacht"] = {
165846,
165876,
},
["Keuchen"] = {
165851,
169714,
217745,
},
["Zauber der Windfesseln"] = {
165859,
},
["Allzeit schlachtzugsbereit"] = {
165860,
},
["Turog Area Trigger"] = {
165861,
},
["Arenavorschau"] = {
165862,
},
["Dionor beschwören"] = {
165863,
},
["Fortgerissen"] = {
165865,
165868,
},
["Brücke zerstören"] = {
165867,
},
["Leerenvakuum"] = {
165871,
},
["Gefährten zum Beschwören wählen"] = {
165872,
},
["Leerenblitzsalve"] = {
165874,
165875,
269282,
288892,
288909,
303627,
309812,
311046,
311576,
314149,
314763,
314771,
315916,
317507,
463104,
1239448,
1239451,
1240722,
1240735,
},
["Kosmetisches Geschoss der Leere"] = {
165877,
},
["Abandon \"Flame On\""] = {
165882,
},
["Summon - Alliance Marine 001"] = {
165883,
},
["Infernova"] = {
165884,
},
["Item - Paladin WoD PvP Retribution 2P Bonus"] = {
165886,
},
["Rechtschaffene Entschlossenheit"] = {
165889,
},
["Summon - Alliance Marine 002"] = {
165890,
},
["Summon - Alliance Marine 003"] = {
165891,
},
["Schimmerpilzaura"] = {
165892,
},
["Summon - Alliance Marine 004"] = {
165893,
},
["Summon - Alliance Marine 005"] = {
165894,
},
["Item - Paladin WoD PvP Retribution 4P Bonus"] = {
165895,
},
["Hochfelszähigkeit"] = {
165898,
},
["Urleben"] = {
165899,
},
["Schleier von Elune"] = {
165900,
},
["Brutalität"] = {
165901,
188010,
198114,
1292193,
},
["Item - Paladin WoD PvP Protection 2P Bonus"] = {
165905,
},
["Erdzerreißendes Schmettern"] = {
165907,
},
["Erdspaltendes Schmettern"] = {
165908,
},
["Behälter tragen"] = {
165913,
},
["Shinris Aura"] = {
165916,
},
["Was guckst du?"] = {
165918,
},
["Ich sah Solis"] = {
165919,
},
["Remove Powerup Bunny (forward cone)"] = {
165928,
},
["Sporplosion"] = {
165929,
173737,
427710,
441502,
441504,
445910,
1217589,
1280006,
},
["Garnisonsspezialisierung erlernen: Minenloren"] = {
165930,
},
["Test Camera Shake Spell 1"] = {
165931,
},
["Goblinrakete"] = {
165932,
},
["Erdverheerendes Schmettern"] = {
165934,
165935,
166174,
166175,
},
["Goblinraketenlandung"] = {
165936,
},
["Test Camera Shake Spell"] = {
165937,
165938,
},
["Powerup Visual - Fork - Beams (garrison)"] = {
165940,
},
["Powerup Visual - Fork - Find Valid Fork Targets (garrison), parent"] = {
165941,
},
["Bewaffnen"] = {
165943,
165946,
},
["Powerup Visual - Fork (garrison)"] = {
165948,
178732,
178733,
},
["Tiefe Wurzeln"] = {
165950,
206852,
233755,
287610,
},
["Tiefe Wurzeln abbrechen"] = {
165953,
},
["Aktiviert Goblinrakete"] = {
165955,
},
["Jump to Powerup (Get Target) - Fork, Long, (garrison)"] = {
165958,
},
["Plattmachen"] = {
165964,
},
["Zermatschen"] = {
165965,
166172,
313132,
},
["Item - Warlock WoD PvP Demonology 4P Bonus"] = {
165967,
},
["Dämonischer Furor"] = {
165968,
176777,
176780,
176782,
234397,
234398,
},
["Event - AO - PRIMITIVE - Jump to Powerup  (garrison) cooldown"] = {
165969,
},
["Item - Warlock WoD PvP Destruction 4P Bonus"] = {
165970,
189209,
},
["Telekinetischer Wurf"] = {
165971,
323142,
323143,
323148,
323150,
323209,
323221,
329262,
1237634,
},
["Geisterjägerstrahl der Goblins"] = {
165972,
},
["Magical Flying Cat"] = {
165974,
},
["Morgak's Overwatch Portal to Start"] = {
165975,
},
["Item - Mage WoD PvP Fire 2P Bonus"] = {
165977,
},
["Telekinetisches Zermalmen"] = {
165978,
},
["Kimzees Flugmaschine"] = {
165982,
166065,
},
["Flugmaschine benutzen"] = {
165984,
183067,
},
["Powerup - Area Trigger - Generic - OnSpawn (garrison)"] = {
165987,
},
["Spore zerstören"] = {
165989,
165990,
},
["Trail of Flame Visual (Large)"] = {
165991,
},
["Cancel Trail of Flame Visual"] = {
165993,
},
["Item - Rogue WoD PvP 2P Bonus"] = {
165995,
},
["Ogerrunenkreis"] = {
165998,
},
["Spektralgeschwindigkeit"] = {
165999,
},
["Telekinetische Kugel"] = {
166000,
166069,
},
["Gegenstand - Jäger WoD PvP 2P Bonus"] = {
166005,
},
["Tunnelblick"] = {
166007,
},
["Morgaks Überwachungsportal endet"] = {
166011,
},
["Item - Hunter WoD PvP Survival 4P Bonus"] = {
166012,
},
["Brennende Handschuhe"] = {
166013,
},
["Schläft"] = {
166014,
169479,
265229,
274520,
1292086,
1292092,
},
["Eingemulcht"] = {
166019,
},
["Item - Death Knight WoD PvP 2P Bonus"] = {
166020,
},
["Morbider Schlag"] = {
166021,
},
["Flammender Rummsfunken (Kosmetisch)"] = {
166023,
},
["10X Hordenwährung abgeben"] = {
166025,
},
["Der Abfackler explodiert (Kosmetisch)"] = {
166026,
},
["Glühen der Leere"] = {
166027,
},
["Gegenstand reparieren"] = {
166030,
166153,
166156,
166460,
166481,
166487,
166507,
166509,
166513,
166520,
166526,
166529,
166531,
166574,
166578,
166582,
166586,
166589,
166593,
166599,
166600,
166606,
166611,
166619,
166739,
166744,
166764,
166770,
166788,
166796,
166800,
166801,
166900,
166905,
166909,
166915,
166980,
166985,
167089,
167096,
},
["Vernichten!"] = {
166031,
},
["Bodeneffekte Zertrümmern"] = {
166042,
},
["Garrison - Construct - Power Up Control Visual"] = {
166043,
},
["Schatzkarte: Schattenmondtal"] = {
166046,
170681,
},
["Schatzkarte: Gorgrond"] = {
166047,
170682,
},
["Schatzkarte: Talador"] = {
166048,
170683,
},
["Schatzkarte: Spitzen von Arak"] = {
166049,
170684,
},
["Schatzkarte: Nagrand"] = {
166050,
170685,
},
["Schatzkarte: Tanaandschungel"] = {
166051,
},
["Fortbewegungsmittel nutzen (Garnisonsspielzeug)"] = {
166052,
},
["Aus dem Flugzeug springen"] = {
166053,
},
["Anhänger: Goldmähne der Häuter"] = {
166054,
},
["Moosfüller"] = {
166055,
},
["Item - Death Knight WoD PvP Frost 4P Bonus"] = {
166056,
},
["Raketenunterstützter Start"] = {
166058,
},
["Maarad beschwören (Verwüstete Lande Bosskampf)"] = {
166059,
},
["Polymorph"] = {
166060,
181752,
185255,
240134,
246597,
255349,
255350,
259150,
},
["Item - Death Knight WoD PvP Unholy 4P Bonus"] = {
166061,
},
["Item - Shaman WoD PvP Restoration 4P Bonus"] = {
166063,
},
["Nieti - Fahrzeug fahren"] = {
166064,
},
["Farbpinsel"] = {
166067,
294174,
},
["Komzees Flugmaschine - Nieti"] = {
166068,
},
["Plüschelekk"] = {
166071,
168849,
},
["Außenteam beschwören"] = {
166072,
},
["Außenteam beschwören (Umgekehrter Zauber)"] = {
166073,
},
["Signal platzieren"] = {
166074,
},
["Gleiter aktivieren"] = {
166083,
166091,
},
["Rache des Sturms"] = {
166087,
166093,
166114,
423839,
424371,
442345,
442355,
442456,
460190,
460194,
463423,
464271,
},
["Teleport vom Thron weg"] = {
166090,
},
["Garrison - Construct - Powerup - Vehicle - OnSpawn"] = {
166094,
},
["Kosmetisch - Elektrische Explosion"] = {
166095,
},
["Item - Shaman WoD PvP Elemental 4P Bonus"] = {
166096,
},
["Stärkungszauber Sicht - Gabel - Findet gültige Gabelziele (Garnison)"] = {
166097,
},
["General Trigger 3"] = {
166098,
258229,
262886,
275069,
319987,
320792,
1300357,
1300359,
},
["Stärkungszauber Sicht - Gabel - Signale (Garnison), kosmetisch, NICHT in Bewegung"] = {
166099,
},
["Ahnenfokus"] = {
166100,
},
["Cromaug tot - General Trigger 10"] = {
166101,
},
["A- Prüfen, ob Wesir tot ist (Cromaug)"] = {
166102,
166119,
},
["Item - Shaman WoD PvP Enhancement 2P Bonus"] = {
166103,
},
["Zulmork tot - General Trigger 9"] = {
166104,
},
["A- Prüfen, ob Wesir tot ist (Zulmork)"] = {
166105,
166120,
},
["Vorgorsh tot - General Trigger 9"] = {
166106,
},
["A- Prüfen, ob Wesir tot ist (Vorgorsh)"] = {
166107,
166121,
},
["Beschwören - Gift"] = {
166108,
},
["Fernglas benutzen"] = {
166109,
263113,
287602,
287612,
},
["Anhänger: Konstrukteur Romuul"] = {
166111,
},
["Stärkungszauber Sicht - Gabel - Signale (Garnison), in Bewegung"] = {
166112,
},
["Anhängerin: Fiona"] = {
166113,
},
["Stärkungszauber Sicht - Gabel - (Garnison), Spurenstatus, NICHT in Bewegung"] = {
166115,
},
["Anhänger: Gidwin Goldzopf"] = {
166116,
},
["Anhänger: Tarenar Sonnenhieb"] = {
166117,
},
["Kosmetisch - Feurige Explosion + Nova"] = {
166124,
},
["Laichbecken ermächtigen"] = {
166125,
},
["Anhängerin: Roona"] = {
166126,
},
["Anhängerin: Shelly Hamby"] = {
166127,
},
["Ball halten"] = {
166129,
376312,
377111,
385275,
396319,
},
["Anhänger: Konstrukteurslehrling Andren"] = {
166130,
},
["Durchschlag"] = {
166131,
166132,
},
["Kosmetisch - Niederschlag"] = {
166134,
},
["Anhängerin: Rangari Chel"] = {
166135,
},
["Anhängerin: Verteidigerin Onaala"] = {
166136,
},
["Uralter Perlzahn"] = {
166137,
},
["Blendende Strahlen"] = {
166138,
166139,
166140,
309398,
316996,
316997,
},
["Anhängerin: Rulkan"] = {
166141,
},
["Interaktion (Befreiung)"] = {
166144,
},
["Char der Brennende"] = {
166146,
},
["Der Schlächter"] = {
166148,
},
["Khaano beschwören 1"] = {
166151,
},
["Stärkungszauber verwandeln: Springen (Garnison)"] = {
166152,
},
["Stärkungszauber verwandeln: Spurt (Garnison)"] = {
166154,
},
["Stärkungszauber verwandeln: Heilung (Garnison)"] = {
166155,
},
["1 Sekunde Aura"] = {
166158,
},
["Summon Relic Bunny"] = {
166160,
166251,
},
["Betäubung + KB Immunität"] = {
166164,
},
["Anhängerin: Abatha die Alchemistin"] = {
166167,
},
["Energieleitungskater"] = {
166169,
},
["Gleichgewicht"] = {
166176,
169482,
200576,
223256,
226745,
226773,
296665,
1294856,
1294860,
1294862,
1294864,
1294889,
},
["Defile"] = {
166182,
},
["Rache des Lichts"] = {
166184,
},
["Ritual of Binding: Play Scene - Into the Underpale"] = {
166190,
},
["Illusion von Reshad"] = {
166203,
},
["Ogronfelsen"] = {
166206,
166208,
166209,
},
["Illusion zerschmettern"] = {
166211,
166212,
},
["Bloodmaul Kill Credit"] = {
166215,
166217,
166258,
167102,
177659,
},
["Happy Early Arena Phase Time"] = {
166216,
},
["Unterbrecht die Blutschläger"] = {
166220,
166222,
},
["Verstärkte Waffen"] = {
166221,
195777,
},
["Rausch des Ebers"] = {
166224,
166225,
166226,
166288,
239772,
239773,
239774,
239776,
},
["Botanikanalisierung"] = {
166228,
},
["Botanisonne"] = {
166229,
166231,
},
["Summoned Actor Controller"] = {
166235,
166236,
166237,
},
["Zipline Stalker Visuals"] = {
166239,
},
["Shadowlands Area State"] = {
166240,
},
["Personal Phase"] = {
166243,
166254,
166256,
275195,
275198,
283674,
283694,
284681,
290300,
331052,
},
["Relikt tragen"] = {
166244,
},
["Remove Personal Phase"] = {
166245,
},
["5X Allianz 01 Währung abgeben"] = {
166246,
},
["100X Allianzwährung abgeben"] = {
166247,
166485,
167123,
167126,
177613,
},
["Roona zurücklassen"] = {
166248,
},
["Carry Relic Bunny"] = {
166249,
},
["Seelenschänderportal"] = {
166250,
},
["Wave Event Killed"] = {
166257,
},
["Send Event - Inn Greeting"] = {
166287,
194624,
},
["Tollwütiger Biss"] = {
166290,
174896,
328273,
372557,
383452,
394287,
1251539,
},
["Schwarzkralle der Jünger beschwören"] = {
166297,
},
["Cancel All Targeting Auras"] = {
166299,
},
["Schimmernde Schwinge"] = {
166300,
},
["Zeit totschlagen"] = {
166302,
},
["Brillante Klinge"] = {
166303,
166311,
166312,
166327,
166332,
166344,
166345,
},
["Ectoatem beschwören"] = {
166307,
},
["Ektoplasma speien"] = {
166308,
166309,
},
["Leerenlauerer"] = {
166310,
408063,
},
["Talente freigeschaltet"] = {
166315,
},
["Stärkungszauber verwandeln: Gabel (Garnison)"] = {
166316,
},
["Stärkungszauber Sicht - Gabel - (Garnison), Spurenstatus, in Bewegung"] = {
166318,
},
["Unterportal Credit"] = {
166319,
},
["Seelenschändergeschoss"] = {
166320,
166321,
},
["Garnisonsspezialisierung erlernen: Felszertrümmerer"] = {
166323,
},
["Seelenschänderstatus"] = {
166325,
},
["[INTERNAL] - Destroy Toxin Barrel"] = {
166326,
},
["Spawn Waves"] = {
166333,
},
["Freier Gul'dan Credit"] = {
166334,
},
["Auslöser Cho'gall"] = {
166337,
},
["Donnerzone"] = {
166340,
166341,
166346,
},
["Set Off Mana Bombs Credit"] = {
166343,
},
["Aderlassender Biss"] = {
166347,
166348,
330443,
330445,
},
["Garnison - Angriff - Bringt Sergeant dazu, den Kampf zu ignorieren"] = {
166349,
},
["Vorauskundschaften"] = {
166350,
},
["Garnison - Angriff - Force Cast Bringt Sergeant dazu, den Kampf zu ignorieren"] = {
166351,
},
["Machtquelle"] = {
166355,
},
["Stab des Kristallfeuers"] = {
166356,
},
["Ogerblut"] = {
166357,
},
["Quest Credit - Start Ritual [INTERNAL ONLY]"] = {
166358,
},
["Kriegsstab der gravierten Klinge"] = {
166359,
},
["Quest Credit - Finish Ritual [INTERNAL ONLY]"] = {
166360,
},
["Goren Burrow Visual"] = {
166362,
},
["Schattenfoliant"] = {
166363,
},
["Khaano bei totem Herz beschwören"] = {
166365,
},
["Waffenkristall"] = {
166366,
},
["Großer Waffenkristall"] = {
166367,
},
["Grimmgleisvorräte"] = {
166368,
166370,
},
["Khaano zum Finale beschwören"] = {
166383,
},
["Phase Transition Pet Saver"] = {
166384,
},
["Bienenstock plündern"] = {
166386,
},
["Erfolg: Replikation"] = {
166391,
},
["Cho'gall befreien Credit"] = {
166392,
},
["Teron'gor befreien Credit"] = {
166393,
},
["Die Toten beerdigen"] = {
166394,
},
["Wave Event: Summon Reshad"] = {
166395,
},
["Arkaner Blitz"] = {
166397,
166398,
166399,
166404,
197797,
200248,
219536,
235833,
236704,
241069,
1219700,
},
["Hervorbrechende Flammen"] = {
166400,
},
["Dunkles Portal: Machttürme S"] = {
166402,
},
["Brennender Glanz"] = {
166403,
166405,
1277557,
},
["Force Item: The Saga of Terokk"] = {
166406,
},
["Dunkles Portal: Cho'galls Freiheit"] = {
166407,
},
["Dunkles Portal: Teron'gors Freiheit"] = {
166408,
},
["Cho'gall Intro Conversation"] = {
166415,
},
["Khadgar Unterhaltung"] = {
166416,
},
["Grommash Unterhaltung"] = {
166417,
},
["Stärken gefestigt"] = {
166418,
},
["Rune"] = {
166419,
174039,
224349,
261392,
292418,
350401,
350402,
350403,
350404,
},
["Giftiger Schlag"] = {
166421,
166428,
169170,
169171,
169172,
175465,
215319,
278090,
282069,
284737,
317443,
1302841,
1302843,
1307185,
},
["BIC Dummy Effect 1"] = {
166423,
},
["Sound -  Loose File Test zZ-TEST ONLY-Zz"] = {
166424,
},
["Verstärkungsrune aktiv"] = {
166429,
},
["Gravierter Kristall"] = {
166430,
},
["Anzeige (Horde)"] = {
166431,
},
["Unbeständiger Kristall"] = {
166432,
},
["Debug - Garrison - Push Need , Fras' Need"] = {
166433,
},
["Cancel No NPC Damage Below 45-90%"] = {
166438,
166439,
},
["Gefallener Kreuzfahrer"] = {
166441,
333117,
},
["Unterdrückungsrelikt"] = {
166444,
},
["Cosmetic - Electric Explosion"] = {
166446,
282582,
},
["Cosmetic - Knockdown"] = {
166447,
},
["Verkrüppelnder Pfeil"] = {
166449,
},
["Rabenmutter beschwören - Meister"] = {
166450,
},
["Gul'dan's Souls Visual"] = {
166453,
},
["Summon Faerie Dragon Flight to Outpost"] = {
166454,
},
["Syth's Secret: Summon Reshad"] = {
166455,
},
["Sturm des Zweifels"] = {
166456,
166458,
},
["Weapontrail - Warrior - Fury"] = {
166457,
},
["Konfigurieren"] = {
166459,
},
["Blüte der Böswilligkeit"] = {
166461,
166462,
},
["Verderbte Woge"] = {
166463,
},
["Parasitische Evolution: Feuer"] = {
166467,
},
["Parasitische Evolution: Frost"] = {
166468,
},
["Parasitische Evolution: Arkan"] = {
166469,
},
["Konfigurierend"] = {
166470,
},
["In das Rabensprecherlager zurückkehren"] = {
166471,
},
["Grässliches Animat beschwören"] = {
166472,
},
["Gedankenchryralis"] = {
166474,
},
["Feueraffinität"] = {
166475,
},
["Frostaffinität"] = {
166476,
},
["Arkanaffinität"] = {
166477,
429540,
},
["Ug'loks Eisgrab"] = {
166480,
178346,
},
["Rune der Nullifikation aufgeladen"] = {
166482,
},
["5X Allianzwährung abgeben 02"] = {
166483,
},
["Echo Hunters: Summon Reshad"] = {
166486,
},
["Furchteinflößende Präsenz"] = {
166495,
166496,
307282,
307284,
307588,
307613,
307615,
313273,
399061,
},
["Teufelsaura"] = {
166497,
231284,
},
["Garrison Ability Override"] = {
166498,
166499,
166500,
166502,
168474,
168478,
170098,
170109,
171333,
171334,
},
["Flag Tracking Quest - Enavra Varandi"] = {
166501,
},
["Cosmetic Ogre Sword"] = {
166506,
},
["Herausforderung verkünden"] = {
166508,
},
["Auf in den Steinbruch!"] = {
166511,
169259,
},
["Zum Hippodrom!"] = {
166512,
169258,
},
["Friedensangebot überbringen"] = {
166515,
},
["A Gathering of Shadows: Summon Reshad"] = {
166521,
},
["Ranken schreddern"] = {
166522,
170025,
361589,
},
["A Gathering of Shadows: Summon Percy"] = {
166527,
},
["Aufgeworfene Erde"] = {
166530,
166533,
166534,
166535,
172078,
196553,
407015,
407086,
422583,
},
["Geröstete Knusperschaben"] = {
166532,
166684,
},
["Rattenspieße"] = {
166536,
},
["Lore (Allianz)"] = {
166537,
},
["Lore (Horde)"] = {
166538,
},
["Teufelsgefängnis"] = {
166539,
180415,
180418,
181288,
182994,
183017,
183020,
184955,
185153,
185185,
185223,
204605,
204607,
204608,
204631,
226382,
226405,
241398,
},
["Verkohlte Eberrippchen"] = {
166540,
166687,
},
["Garrison - Push Advert - Narrative - Guard Gather"] = {
166541,
},
["Schrapnellkanone"] = {
166543,
166545,
166595,
},
["A Gathering of Shadows: Summon Iskar"] = {
166548,
},
["Schlacht um die Spitzen verlassen"] = {
166549,
},
["Karte umdrehen"] = {
166550,
},
["A Gathering of Shadows: Summon Raastok"] = {
166552,
},
["A Gathering of Shadows: Summon Kura"] = {
166553,
},
["Endlose Kannibalisierung"] = {
166556,
},
["Anvisieren!"] = {
166559,
166561,
293480,
293599,
},
["Leeroy Jenkins mit Mantel des Gläubigen"] = {
166563,
},
["Schlackeschlag"] = {
166565,
166570,
166571,
167370,
},
["Enavraboss beschwören"] = {
166575,
},
["Enavra Summon Cosmetics"] = {
166576,
},
["Akolythen der Rabensprecher beschwören"] = {
166577,
168216,
168249,
},
["Aufgeladenes Erz transportieren"] = {
166579,
},
["Summon Anima Flight to Outpost"] = {
166580,
},
["Ride Summoner's Vehicle"] = {
166581,
168344,
},
["Tödliche Gelassenheit"] = {
166587,
262228,
314522,
},
["Rüstungspflegeset des Verteidigers"] = {
166592,
},
["Sägeblätter"] = {
166594,
},
["Anzeige (Allianz)"] = {
166596,
},
["Cosmetic - Ogre Earth Channel (Omni w/World effects)"] = {
166597,
},
["Force Player to summon Ka'alu"] = {
166602,
},
["Kraftvolle Winde"] = {
166603,
262647,
262652,
},
["Dornenwirbel"] = {
166605,
170369,
},
["Rabid"] = {
166607,
},
["Begleiter aktiv"] = {
166615,
},
["Widerwärtiger Beschuss"] = {
166620,
},
["Magma Channeling"] = {
166622,
166816,
},
["Kämpfender Zivilist"] = {
166626,
},
["Beißwut"] = {
166627,
},
["Infected"] = {
166628,
},
["Giftiges Sekret"] = {
166629,
},
["Echo Hunters: Summon Percy"] = {
166630,
},
["Ablativer Einschlagschild"] = {
166634,
},
["Item - Druid T17 Feral 4P Bonus Proc Driver"] = {
166639,
},
["Das Schicksal von Schattenmond"] = {
166644,
},
["Garrison - Attack - Terrified Townie1 - Current Target"] = {
166645,
},
["Wave Event: Summon Percy"] = {
166647,
},
["Schatz der Blutschläger"] = {
166648,
},
["Sturmschmiede"] = {
166649,
166768,
},
["Dämonisches Bollwerk"] = {
166650,
},
["Garrison - Terrified NPC"] = {
166651,
},
["Kristall zerstören"] = {
166653,
167628,
182678,
},
["Garrison - Terrified NPC, Post"] = {
166654,
},
["Fliegende Steine"] = {
166656,
166667,
},
["Syth's Secret: Summon Percy"] = {
166657,
},
["Seilranken"] = {
166658,
166659,
166662,
},
["Debug - Garrison - Push Need - Terrified Farmer, Following"] = {
166663,
},
["Cosmetic - Daze (Permanent - Head Swirl Only)"] = {
166665,
},
["Give Item -Strumner's Sword"] = {
166666,
},
["Karte der Omen"] = {
166669,
},
["The Others: Arbiter Khan Gossip Kill Credit"] = {
166671,
},
["Socrethars Verwandlung"] = {
166672,
},
["1H Nahkampfangriff"] = {
166674,
},
["Item - Druid T17 Balance 4P Bonus"] = {
166677,
},
["Error If Not Leader"] = {
166678,
},
["Garrison - Push Advert - Terrified Townie, Follow"] = {
166681,
},
["Brennende Brücke"] = {
166683,
166685,
166721,
166730,
},
["Eingelegtes Rattenschaschlik"] = {
166686,
},
["Zugelassene Raketen"] = {
166688,
},
["Zugelassene Kugeln"] = {
166689,
},
["Zugelassene Granaten"] = {
166690,
},
["Dämonischer Riss"] = {
166692,
214254,
214255,
214257,
214631,
242647,
242648,
242649,
},
["Entschlossener Schlag"] = {
166693,
166695,
166845,
166993,
166994,
1214953,
},
["Elevator Sound Trigger"] = {
166694,
},
["Zerfledderte Notiz"] = {
166697,
},
["Debug - Garrison - Terrified Townie2"] = {
166699,
},
["\"Build your Barracks\" - Backup"] = {
166700,
},
["Othaars Phase"] = {
166705,
},
["Finale Kill Credit 1 [INTERNAL ONLY]"] = {
166709,
},
["Finale Kill Credit 2 [INTERNAL ONLY]"] = {
166710,
},
["Erz werfen"] = {
166711,
174877,
},
["Debug - Garrison - Terrified Townie1 Random Townie"] = {
166713,
},
["Bauchunke beschwören"] = {
166717,
166718,
},
["Lebende Organismen"] = {
166719,
},
["Brennendes Magma"] = {
166720,
398804,
},
["Geschmolzene Waffe"] = {
166722,
224125,
271924,
272664,
272665,
},
["Gefrorener Regen"] = {
166723,
166726,
166913,
},
["Garrison - Add Vignette Icon - Terrified Townie"] = {
166724,
},
["Ping Burrian Coalpart"] = {
166741,
166747,
166763,
},
["Cosmetic Ogre Hammer"] = {
166742,
},
["Küken verstecken"] = {
166745,
},
["Summon - Horde Marine 001"] = {
166746,
},
["Morph Powerup: Shield (garrison)"] = {
166750,
},
["Arkanblüte"] = {
166751,
166752,
166753,
166754,
166755,
166756,
166757,
166758,
166759,
166760,
166761,
166802,
},
["Blutiges Spalten"] = {
166767,
273316,
348385,
},
["Debug - Garrison - Terrified Townie3 (Following Player)"] = {
166775,
},
["Zephir"] = {
166778,
166795,
176257,
176263,
177135,
177137,
},
["Worte des Gesetzes"] = {
166780,
},
["Rennelekk der Allianz"] = {
166784,
236928,
},
["Harkenklaue"] = {
166786,
},
["Zephirwind"] = {
166789,
166811,
176265,
176266,
177139,
177142,
},
["Reißklaue beschwören"] = {
166790,
},
["Sister of Secrets Phase"] = {
166791,
},
["Reißklaue ruft Junge"] = {
166792,
166793,
166807,
},
["Netherstrom"] = {
166797,
166799,
1245498,
},
["Lebendigen Wind einsammeln"] = {
166798,
},
["Geistifizierer 12000"] = {
166806,
},
["Mutterliebe"] = {
166808,
194064,
194070,
194071,
216319,
216320,
239859,
239860,
239863,
},
["Uralten Klingenmeister beschwören"] = {
166809,
},
["Bombenangriffdoppelgänger"] = {
166810,
},
["Schattenflammen"] = {
166813,
376473,
},
["Teuflische Überbleibsel"] = {
166814,
},
["Renngrollhuf der Horde"] = {
166819,
236920,
},
["Gefesselt"] = {
166822,
167469,
171967,
248932,
250699,
254963,
264049,
267943,
268975,
284671,
288063,
288064,
291602,
291855,
296631,
296633,
296947,
299328,
305504,
319753,
327674,
335612,
335633,
344210,
354005,
354008,
354009,
354010,
354012,
429628,
430643,
470152,
470153,
1226278,
1226840,
1239006,
1249333,
},
["Arenateleport: Zurück"] = {
166823,
},
["Arenateleport: Vorwärts"] = {
166824,
},
["Ziellinie (Allianz)"] = {
166825,
},
["Lodernde Entschlossenheit"] = {
166831,
},
["Fel Tracking"] = {
166832,
},
["Teufelsfährtensuche abbrechen"] = {
166834,
},
["Summon Thrall (Blasted Lands Boss Fight)"] = {
166843,
},
["Ziellinie (Horde)"] = {
166851,
},
["Trägt Kiste (Zwerg, männlich)"] = {
166852,
},
["Schälen"] = {
166853,
166857,
166858,
},
["Arenateleport: Hinein"] = {
166854,
},
["Fishing Line"] = {
166855,
},
["Zur Angelrute greifen"] = {
166856,
167103,
},
["Vul'gor Dies Crowd Sound"] = {
166860,
},
["Kargath Dies Crowd Sound"] = {
166861,
},
["Innerer Dämon"] = {
166862,
181606,
181608,
225198,
242951,
253765,
272176,
272178,
272182,
337313,
389693,
390137,
390139,
390145,
},
["Nobundo am Thron beschwören"] = {
166863,
},
["Beendungsprobleme"] = {
166867,
},
["Pyromane"] = {
166868,
205020,
451466,
},
["Verteidiger Nobundo folgt Euch"] = {
166870,
},
["Arkane Instabilität"] = {
166872,
390661,
},
["Psychostrahl"] = {
166873,
166874,
166887,
166889,
167284,
167285,
167286,
},
["Anhängerauren beenden"] = {
166876,
},
["Betrug"] = {
166878,
},
["Erneuerung des Lichtbrunnens"] = {
166879,
302500,
},
["Permanent Feign Death (Lasered)"] = {
166880,
166883,
166884,
},
["Item - Rogue T17 Assassination 4P Bonus"] = {
166886,
},
["Terokk Ch. I Phase"] = {
166888,
},
["Drek'Thar am Thron beschwören"] = {
166890,
},
["Schädelspalterzorn"] = {
166898,
},
["Lodernder Angriff"] = {
166902,
166926,
166927,
403443,
403450,
435148,
435165,
456275,
},
["Schneidende Chakram"] = {
166904,
166907,
166908,
176625,
176626,
176627,
176630,
},
["Beeinträchtigender Schuss"] = {
166906,
260749,
},
["Trigger Multi Spells- Summoned Rylak - Quest Accept - Q34354"] = {
166912,
},
["Vulkanhöhle"] = {
166919,
},
["Summon Ka'alu the Raven Mother - Ravenspeaker 1"] = {
166921,
168571,
},
["Summon Ka'alu the Raven Mother - Ravenspeaker 2"] = {
166922,
168573,
},
["Ka'alu die Rabenmutter beschwören"] = {
166924,
168014,
168470,
177344,
},
["Cosmetic Feign Death"] = {
166925,
246019,
325988,
468172,
},
["Schäbige Eisenmünzen"] = {
166929,
166935,
166937,
166946,
166948,
166949,
166951,
166952,
166955,
166956,
166957,
166959,
166961,
166962,
166963,
178704,
},
["Summon Ka'alu the Raven Mother - Ravenspeaker 3"] = {
166931,
168575,
},
["Kampflied"] = {
166932,
},
["Wiedervereinigung des Lichts"] = {
166933,
166939,
168035,
},
["Schlägel"] = {
166936,
},
["Kräftigende Winde"] = {
166938,
},
["Dummy Aura - See Rexxar Quest Giver 002(Darktide Roost)"] = {
166964,
},
["Durchwühlen..."] = {
166966,
},
["Nahe der Morgenterrasse"] = {
166967,
},
["Cancel Dummy Aura - Dummy Aura - See Rexxar Quest Giver 002"] = {
166970,
},
["Trigger Multi Spells - Darktide Roost - Accept Quest - Q34450 (Rylak Rescue)"] = {
166974,
},
["Zornige Winde"] = {
166976,
172336,
172337,
184920,
221202,
221204,
228887,
1299561,
1299626,
1299628,
1299646,
1303627,
},
["Exarchenklinge"] = {
166978,
},
["Schneidender Zephir"] = {
166981,
266029,
},
["Summon Anima (Ride to the top of Darktide Roost)"] = {
166983,
},
["Heulender Tornado"] = {
166984,
166986,
},
["Den Oschi beschwören"] = {
166987,
},
["Nuklearpflücker"] = {
166989,
},
["Zerreißen"] = {
166997,
167006,
167007,
167544,
198496,
268091,
350732,
400417,
1235552,
1235554,
1235555,
},
["Gespenstisches Wesen"] = {
167009,
167010,
},
["Blitzbeherrschung"] = {
167014,
},
["Fesselschlüssel"] = {
167020,
297413,
},
["Grausiges Banner"] = {
167024,
167025,
167026,
},
["Explosiver Sturm"] = {
167028,
167029,
167031,
167032,
},
["Cosmetic Void Storm Missile"] = {
167033,
},
["Schlacketanker"] = {
167034,
167035,
167036,
167038,
167041,
},
["Sorcerer King Spawn"] = {
167047,
},
["Königsteleport zur Arena"] = {
167048,
},
["Arena Intro Conversation"] = {
167052,
},
["Vul'gor Defeated Conversation"] = {
167059,
},
["Tiefer Angriff"] = {
167063,
167064,
167066,
167067,
},
["Uraltes Schmettern"] = {
167068,
},
["Verzerrter Atem"] = {
167071,
167072,
},
["Cho'gall Escapes Explosion"] = {
167073,
},
["Cho'gall Escaped Conversation"] = {
167074,
},
["Void Cosmetics"] = {
167081,
},
["Leerensteinaura abbrechen"] = {
167083,
},
["Permanent Feign Death ( Untrackable) (no Stun)"] = {
167084,
},
["Verderbte Winde"] = {
167085,
167086,
167087,
},
["Geteilte Gesundheit"] = {
167090,
167091,
167093,
167094,
172386,
172387,
172450,
172452,
173769,
173770,
173771,
173772,
185508,
185524,
185525,
185534,
185535,
186366,
212403,
212404,
228748,
228750,
229009,
229010,
235215,
235216,
235878,
235879,
236963,
236964,
245260,
245261,
248884,
248885,
282895,
282896,
309723,
335927,
365991,
365995,
365997,
370200,
370201,
420088,
467056,
467057,
470653,
470654,
},
["Shadow Hunter Kajassa: 1H Melee Instakill"] = {
167099,
},
["Shadow Hunter Kajassa: 2H Melee Instakill"] = {
167101,
},
["Urtumleiche verbrennen"] = {
167108,
},
["Finaler Stich"] = {
167109,
175675,
},
["Kolossales Krachen"] = {
167110,
167111,
},
["Taxi: Shadowmoon Garrison to Darktide Roost, Shadowmoon Valley"] = {
167114,
},
["Bauchschuss"] = {
167115,
256076,
273470,
384343,
384353,
},
["Trixxy Lötbrand beschwören"] = {
167116,
167154,
167160,
},
["Dilbert Tüftelzink beschwören"] = {
167117,
167173,
167174,
167175,
},
["5X Alliance 03 Currency Turn-in"] = {
167121,
},
["5X Alliance 04 Currency Turn-in"] = {
167124,
},
["Void Glow Small"] = {
167127,
},
["The Talon King: Begin"] = {
167128,
},
["Summende Raserei"] = {
167130,
},
["Hologram-ify"] = {
167131,
},
["Die Königin schützen!"] = {
167136,
167137,
},
["Der Klauenkönig"] = {
167138,
},
["The Talon King: Summon Vehicle"] = {
167140,
},
["Stich in den Rücken!"] = {
167142,
},
["Laservorrichtung sehen"] = {
167144,
},
["Taxi: Frostfire Garrison to Darktide Roost, Shadowmoon Valley"] = {
167149,
},
["Azuka beschwören"] = {
167157,
},
["The Talon King: Exit Teleport"] = {
167162,
},
["Summon Client-Side Scene: Crows"] = {
167163,
},
["Seismischer Angriff"] = {
167164,
381576,
381595,
388883,
},
["Gerissenheit des Rylaks"] = {
167165,
},
["Summon Conversation Bunny"] = {
167166,
},
["Control Point Credit"] = {
167168,
168792,
},
["Nach Sonnenwind teleportieren"] = {
167169,
},
["Metzler von Sonnenwind beschwören"] = {
167176,
167177,
},
["Kompression"] = {
167178,
},
["Arcane Cosmetic Spawn Spell Blue"] = {
167181,
},
["Ping Bunny - Despawn Early"] = {
167182,
},
["Trigger Khadgar 01"] = {
167183,
},
["Trigger Khadgar 02"] = {
167184,
},
["Splitterbombenexplosion"] = {
167185,
},
["Arkanhieb"] = {
167186,
387067,
422813,
},
["Wor'var: Peon motivieren"] = {
167189,
},
["Item - Death Knight T17 Blood 2P Bonus"] = {
167192,
},
["Zurück zur Basis!"] = {
167193,
169295,
},
["Sturm kanalisieren"] = {
167196,
289437,
470205,
},
["Ranken wachsen lassen"] = {
167197,
},
["Hydroschlag"] = {
167199,
170874,
275937,
289472,
289478,
289479,
289482,
},
["Arkane Wunde"] = {
167200,
225857,
1223222,
},
["Fokus der Elemente"] = {
167205,
},
["Mittlerer Gelber Pfeil"] = {
167209,
1225181,
},
["Finale: Hordenboot"] = {
167212,
},
["Finale: Allianzboot"] = {
167213,
},
["Anhänger: Bruto"] = {
167218,
},
["Kill Credit - Ogre Jar"] = {
167219,
},
["Rausteleportieren: Horde"] = {
167220,
},
["Rausteleportieren: Allianz"] = {
167221,
},
["Anhänger: Grubenkämpfer Vaandaam"] = {
167225,
},
["Bruto beschwören"] = {
167226,
},
["Zaela - General Trigger 4 to Passengers"] = {
167228,
},
["Chain - Base to Neck"] = {
167235,
},
["Tunnel Trigger"] = {
167236,
},
["Overgrowth"] = {
167237,
},
["Dummy Aura - See Shelly Hamby (Complete Quest - Game of Thorns)"] = {
167238,
},
["Beinschuss"] = {
167240,
},
["Übungsaura abbrechen - Shelly Hamby treffen"] = {
167243,
},
["Geschoss"] = {
167244,
287852,
328004,
328758,
331359,
336101,
427840,
1245360,
1325530,
1325541,
},
["Grubenkämpfer Vaandaam beschwören"] = {
167245,
},
["Verfluchte Seelen"] = {
167247,
351752,
},
["Stabbed with Spears"] = {
167248,
},
["Stahlhaken"] = {
167252,
167255,
},
["A'kumbos Asche"] = {
167253,
},
["Test Axis State"] = {
167256,
},
["Garrison - Attack - Terrified Townie in Tow"] = {
167258,
},
["Obsidianpetroglyphe der Frostwölfe"] = {
167262,
},
["Flint Schattenmoor beschwören"] = {
167263,
},
["Kill Credit: Saw Warlord's Meeting"] = {
167265,
},
["Ba'ruuns buntes Buffet"] = {
167268,
},
["Weiter Schlag"] = {
167269,
203294,
204052,
263583,
},
["Schwere Schläge"] = {
167272,
},
["Flüstern von Rai'Vosh"] = {
167273,
},
["Metzelblüte beschwören"] = {
167274,
},
["Geist von Shinri"] = {
167275,
174004,
},
["Talbukwächter"] = {
167276,
},
["Debug Facing"] = {
167278,
},
["Heilender Weihrauch"] = {
167281,
167282,
410250,
},
["Tollkühner Schlag"] = {
167287,
},
["Teleport zurück"] = {
167288,
},
["Y'kishs Käfig beschwören"] = {
167289,
},
["Abandon Teleport"] = {
167292,
208630,
290257,
},
["Debug - Garrison - Bunny - Safe Location"] = {
167297,
},
["Vorstoß"] = {
167299,
},
["Kristalle entfernen"] = {
167301,
},
["General Trigger 70 to Self and Summons"] = {
167303,
},
["Verheererbrutmutter reiten"] = {
167307,
},
["Kill Credit: Colossal Magnaron"] = {
167310,
},
["Soul Well Cosmetics"] = {
167312,
},
["Kill Credit: Blackrock Foundry"] = {
167313,
},
["Augerundet auf Hundert: Mitstreiter beschwören"] = {
167314,
},
["Basis der Horde verteidigt"] = {
167315,
167425,
},
["Terokk's Fall: Begin"] = {
167316,
},
["The Avatar of Terokk: Begin"] = {
167317,
},
["Zerquetscht"] = {
167318,
254875,
285671,
289858,
294928,
300895,
342396,
361941,
364000,
364015,
442242,
442296,
1234251,
1244367,
1251019,
1285405,
1285909,
1293730,
},
["Bomberangriff - Eroberungspunkt Ziel 1"] = {
167320,
},
["Bomberangriff - Eroberungspunkt Ziel 2"] = {
167321,
},
["Bomberangriff - Eroberungspunkt Ziel 3"] = {
167322,
},
["Bomberangriff - Eroberungspunkt Ziel 4"] = {
167323,
},
["Bomberangriff - Eroberungspunkt Ziel 5"] = {
167324,
},
["Bomberangriff - Eroberungspunkt Ziel 6"] = {
167325,
},
["Hummerstrokmantie"] = {
167326,
},
["Flight from Outpost to Shadow's Defiance"] = {
167328,
167360,
},
["Windzahnbiss"] = {
167329,
167334,
},
["Raufboldangriff"] = {
167331,
},
["Chain Lightning test"] = {
167332,
},
["Terokks Fall"] = {
167333,
},
["Terokk's Fall: Summon Vehicle"] = {
167335,
},
["Zomstrok"] = {
167336,
},
["Kill Credit: Tanaan Gates"] = {
167337,
},
["Weißsee beschwören"] = {
167338,
},
["Bandit beschwören"] = {
167339,
167340,
},
["Entkräftendes Gas"] = {
167344,
},
["Passive Uber DoT"] = {
167347,
},
["Juan's Aura of Goodness"] = {
167349,
},
["Feuer und Flamme"] = {
167356,
194678,
194680,
},
["Gorgrond - Mill Treasure Barrier - B1 - Force Cast on Vehicle"] = {
167359,
},
["Kleiner eiserner Stern"] = {
167362,
},
["Feurigen Schleim beschwören"] = {
167372,
167376,
167377,
167378,
},
["Verwirrendes Räucherwerk"] = {
167379,
},
["Dummy Strike"] = {
167381,
},
["Dunkle Waldläuferin Velonara beschwören"] = {
167382,
176056,
176074,
},
["Hulda Schattenklinge beschwören"] = {
167383,
176095,
176100,
},
["HOTDP - Iron Horde Banner"] = {
167384,
167640,
167711,
167712,
},
["Brut von Magmorast beschwören"] = {
167386,
167387,
167388,
},
["Herbstlicher Sprössling"] = {
167389,
},
["Waldsprössling"] = {
167390,
},
["Brut der Brut von Magmorast beschwören"] = {
167391,
167393,
167396,
},
["Algensprössling"] = {
167392,
},
["Nachtschattensprössling"] = {
167394,
},
["Frecher Sprössling"] = {
167395,
},
["Sonnensprössling"] = {
167397,
},
["Smoldering"] = {
167398,
},
["Baumverwandlung"] = {
167399,
},
["Fronttritt"] = {
167404,
},
["Terokk's Fall: Transform to Cursed"] = {
167408,
},
["Vielseitigkeit-Stärkungszauber"] = {
167409,
},
["Khadgars Wacht"] = {
167410,
167421,
167459,
167461,
},
["Kessel der Macht"] = {
167414,
},
["Gorgrond - Mill Treasure Barrier - Open Method and Validate"] = {
167416,
},
["Tektonischer Schlag"] = {
167417,
372735,
388211,
418121,
455251,
1264503,
},
["Kajassa beschwören"] = {
167418,
},
["Add Incense"] = {
167443,
},
["Incense Added"] = {
167444,
},
["Räucherwerk"] = {
167448,
198730,
290725,
397747,
},
["Fail - Krika Says Random Failure Text"] = {
167450,
},
["Incense Credit"] = {
167452,
},
["Terokk's Fall: Blackout"] = {
167454,
},
["Cosmetic - Void Explosion Self"] = {
167460,
183185,
},
["Interaktion mit Kristall der Leere"] = {
167462,
},
["Trigger Rokhan"] = {
167464,
},
["Zerstörerkanone"] = {
167466,
167467,
167468,
167471,
},
["Erdenbeherrschung"] = {
167470,
199207,
},
["Stuck with Spear"] = {
167473,
},
["Read Sacred Scroll"] = {
167475,
167476,
},
["Sacred Scroll Chosen"] = {
167481,
},
["Scroll Credit"] = {
167482,
},
["Heilige Federn in die Luft werfen"] = {
167488,
167489,
},
["Heilige Federn"] = {
167490,
},
["Feathers Credit"] = {
167491,
},
["Geheiligtes Wasser hinzufügen"] = {
167493,
},
["Geheiligtes Wasser hinzugefügt"] = {
167494,
},
["Blessed Waters Credit"] = {
167495,
},
["Geheiligtes Wasser"] = {
167496,
},
["Speak with Grimjaw Credit"] = {
167500,
176304,
},
["Play Client-Side Scene: Mangled Gronn"] = {
167506,
},
["Krikka beschwören"] = {
167507,
},
["Play Client-Side Scene: Mangled Gronn Quest Credit"] = {
167509,
},
["Force Cast Summon Krikka"] = {
167511,
},
["Play Client-Side Scene: Mangled Gronn Cancel"] = {
167512,
},
["In Eisen"] = {
167513,
167515,
167524,
},
["Alle Fähigkeiten freigeschaltet"] = {
167517,
167518,
168021,
},
["Rylakfalle"] = {
167520,
},
["Zerschmetterte Hand beschwören"] = {
167521,
},
["Befehl des Klauenkönigs"] = {
167522,
},
["Augen"] = {
167536,
},
["Blutkugeleinschlag"] = {
167540,
},
["Holz tragen"] = {
167542,
186005,
244453,
258648,
268469,
329640,
349048,
},
["Losmachen"] = {
167545,
},
["Force Cast - Summon Greblin Fastfizzle (Quest Giver)"] = {
167546,
},
["Terokks Fall: Lithicakteur beschwören"] = {
167548,
},
["Altarteleport"] = {
167550,
},
["Bleeding Hollow Orb Channel"] = {
167551,
},
["Bleeding Hollow Altar FX (Vert)"] = {
167552,
},
["Knochen gefunden"] = {
167557,
},
["Foltergift"] = {
167565,
167566,
167569,
167728,
168589,
168606,
},
["Picker der Majestätische"] = {
167568,
},
["Verletzter Elekk"] = {
167570,
},
["Frostwirbelfokus"] = {
167572,
},
["Aufbrechen"] = {
167573,
264391,
433144,
1289913,
},
["Terokks Fall: Klauenwache beschwören"] = {
167574,
},
["General Trigger 1 to Rexxar"] = {
167575,
},
["Drek'Thar im Geisterwald beschwören"] = {
167578,
},
["Nobundo im Geisterwald beschwören"] = {
167579,
},
["Ka'alu beschwören"] = {
167580,
168579,
174120,
},
["Force Cast Summon Ka'alu"] = {
167581,
},
["Wildes Geheul"] = {
167583,
},
["Überhitzung"] = {
167589,
},
["Klingenfaustamputation"] = {
167593,
167613,
177400,
},
["Zerfetzende Nägel"] = {
167597,
},
["Garrison - Attack - Stage 3 - End Scenario Stage"] = {
167601,
},
["Individualisierter Mechaschredder"] = {
167608,
},
["Firefly Scene"] = {
167611,
},
["Garrison - Push Need - Lumberjack Exit"] = {
167612,
},
["Scharfer Schnabel"] = {
167614,
278139,
},
["Resonierender Schlag"] = {
167616,
},
["Kampf bis zum Tod"] = {
167624,
167751,
167776,
287143,
},
["Blutfeder"] = {
167625,
167626,
167627,
},
["Dummy Aura - See Greblin Fastfizzle (Broken Precipice)"] = {
167635,
},
["Cancel Dummy Aura - See Greblin Fastfizzle (Broken Precipice)"] = {
167636,
},
["Den Grimmzug verlassen"] = {
167638,
167639,
167644,
167645,
},
["Stachelexplosion"] = {
167642,
},
["Anhänger: Blook"] = {
167643,
},
["Lose Federkiele"] = {
167647,
167648,
167649,
167650,
},
["Alle Aschehaufen aktivieren"] = {
167651,
},
["Elementarer Ruin"] = {
167652,
167653,
167654,
},
["Item - Death Knight T17 Frost 4P Driver"] = {
167655,
170205,
},
["Schlafen im Sitzen"] = {
167659,
279653,
},
["Das Grimmgleis"] = {
167663,
167665,
174943,
174944,
},
["Arkanes Geschoss"] = {
167669,
},
["Die Nachtflut brechen"] = {
167673,
},
["Sonnenwind"] = {
167679,
167687,
195263,
1242138,
},
["Felsbrockenexplosion"] = {
167681,
222388,
472370,
},
["Item - Priest T17 Holy 4P Bonus"] = {
167684,
},
["Garrison - Construct - Not Moving"] = {
167685,
},
["Hansel Event"] = {
167689,
},
["Darktide Kill Credit"] = {
167692,
167750,
167964,
170521,
170614,
170870,
171115,
},
["Item - Priest T17 Discipline 4P Bonus"] = {
167694,
},
["Klarer Kopf"] = {
167695,
288979,
288985,
288988,
307873,
319507,
337707,
373445,
},
["Item - Paladin T17 Holy 4P Bonus"] = {
167697,
},
["Hansel Event Flag"] = {
167698,
},
["Item - Shaman T17 Restoration 4P Bonus"] = {
167702,
},
["Harmonie der Elemente"] = {
167703,
},
["Trigger Hansel"] = {
167704,
},
["Garrison - Walla Generator - Tavern"] = {
167705,
178678,
},
["Sonnenstrahlung"] = {
167708,
167710,
},
["Garrison - Walla Generator - Get NPC Density"] = {
167713,
},
["Item - Druid T17 Restoration 4P Bonus"] = {
167714,
},
["Weisheit der Natur"] = {
167715,
177794,
},
["Chi-Jis Führung"] = {
167717,
},
["Item - Monk T17 Mistweaver 4P Bonus"] = {
167718,
},
["Fels"] = {
167720,
},
["Eisenfalle"] = {
167724,
180609,
},
["Geisterhaftes Zicklein"] = {
167731,
},
["Scharf gemachte Falle"] = {
167733,
1259472,
1259706,
},
["Verletzt!"] = {
167734,
172200,
1297031,
},
["5X Horde 04 Currency Turn-in"] = {
167735,
},
["25X Horde 04 Currency Turn-in"] = {
167736,
},
["100X Horde 04 Currency Turn-in"] = {
167737,
},
["Versengende Aura"] = {
167738,
167739,
},
["Item - Paladin T17 Protection 4P Bonus"] = {
167740,
},
["Verteidiger des Lichts"] = {
167742,
},
["Gesegneter Wasserdampf"] = {
167744,
},
["Heilige Schriftrolle lesen"] = {
167745,
},
["A Potential Ally: Scene Flusher"] = {
167747,
},
["Allianzsieg"] = {
167748,
177783,
},
["Hordesieg"] = {
167749,
177782,
},
["Köpfender Schlag"] = {
167753,
},
["Großen Felsen schleppen"] = {
167754,
},
["Blutsucher"] = {
167755,
167759,
167762,
167765,
167767,
260248,
260249,
},
["Garrison - Standard Bearer - Horde"] = {
167758,
},
["Ping Boss For Throw"] = {
167760,
},
["Cosmetic Gore Howl"] = {
167761,
},
["Wind absorbieren"] = {
167763,
},
["Ping Gore Seeker Stalker"] = {
167766,
},
["Play Khadgar's Intro"] = {
167768,
173155,
},
["Nach Tanaan teleportieren"] = {
167771,
},
["Garrison - Standard Bearer - Set New Spot"] = {
167773,
},
["Blendende Explosion"] = {
167774,
396520,
},
["Garrison - Standard Bearer - Set New Spot (interact spell)"] = {
167778,
},
["Garrison - Standard Bearer - Horde (self)"] = {
167779,
},
["Ogersonnenbrille"] = {
167780,
},
["Sturmhieb"] = {
167781,
268403,
268419,
},
["Painting Visual"] = {
167790,
},
["Hurrikanklinge"] = {
167791,
},
["5X Horde 03 Currency Turn-in"] = {
167793,
},
["25X Horde 03 Currency Turn-in"] = {
167794,
},
["100X Horde 03 Currency Turn-in"] = {
167795,
},
["5X Horde 02 Currency Turn-in"] = {
167796,
},
["25X Horde 02 Currency Turn-in"] = {
167797,
},
["100X Horde 02 Currency Turn-in"] = {
167798,
},
["5X Horde 01 Currency Turn-in"] = {
167799,
},
["25X Horde 01 Currency Turn-in"] = {
167800,
},
["100X Horde 01 Currency Turn-in"] = {
167801,
},
["Klingenrückeneber beschwören"] = {
167802,
},
["Jennica Visual"] = {
167804,
},
["Velonara beschwören"] = {
167805,
},
["Gnadentod"] = {
167806,
171961,
},
["Ping Boss for Jump Charge"] = {
167813,
},
["Azuka Klingenwut"] = {
167816,
},
["Hulda beschwören"] = {
167818,
},
["Ogerwaffenscheide"] = {
167820,
},
["Portal nach Ashran"] = {
167821,
167840,
},
["Goren isst Fleisch"] = {
167829,
167836,
},
["Seelenkristall zerstören"] = {
167832,
},
["Hypnosebrille"] = {
167833,
},
["Portal nach Gorgrond"] = {
167835,
373516,
},
["Allow Tormmok Follower Quest"] = {
167837,
},
["Kleintier hypnotisieren"] = {
167839,
},
["Anhänger: Tormmok der Oberste Zenturio"] = {
167843,
},
["Taxi: Shadowmoon Garrison to Broken Precipice, Nagrand"] = {
167848,
},
["Einheitenfenster"] = {
167854,
177684,
244310,
252157,
262260,
},
["Garrison - Standard Bearer Loc Aura"] = {
167858,
},
["Portal nach Talador"] = {
167859,
},
["Portal nach Nagrand"] = {
167861,
1223329,
},
["Tog der Erdberster"] = {
167863,
},
["Garrison - Set Ignmore Combat"] = {
167864,
},
["Murmurs Klagen"] = {
167865,
},
["Plündern und Brandschatzen"] = {
167874,
167875,
167876,
},
["Kettenschleifen"] = {
167879,
167880,
167881,
167882,
172860,
176287,
},
["Dunkelkrallenschlag"] = {
167883,
176227,
177134,
},
["Garrison - Attack - Stage 3 - Begin Scenario Timer"] = {
167886,
},
["Blackrock: Arming Prisoners (A)"] = {
167887,
},
["Khadgar Animation Small"] = {
167890,
},
["Khadgar Animation Big"] = {
167891,
},
["Holzfällen"] = {
167895,
167896,
167897,
168641,
258409,
},
["Garnisonsholz finden"] = {
167898,
167924,
},
["Gebrochene Seele"] = {
167899,
167926,
327649,
340784,
340786,
344919,
},
["Despawn Adds"] = {
167900,
},
["Terokk's Fall: Longer Blackout"] = {
167901,
},
["Teufelsflammenwiderstand"] = {
167909,
},
["Kvaldirlangboot"] = {
167910,
230464,
230491,
},
["Holzfällerlehrling"] = {
167911,
},
["Dämonischer Kodex"] = {
167916,
176538,
176543,
176545,
176546,
},
["Summon Grunt Combatant"] = {
167918,
167939,
},
["Ping Combatant Summoner"] = {
167919,
},
["Kill Summoned Combatant"] = {
167921,
254705,
254709,
},
["Macht"] = {
167922,
183130,
204277,
282002,
282003,
283845,
283846,
289670,
289671,
289749,
289750,
289751,
289752,
289753,
289754,
289755,
289756,
289757,
289758,
289759,
289760,
289761,
289762,
289763,
289764,
289920,
306206,
309006,
309010,
341429,
341430,
342788,
343483,
343518,
343868,
344613,
344687,
344831,
344871,
344902,
345366,
348400,
348401,
358653,
358654,
358655,
358656,
358657,
358732,
369889,
369890,
403743,
1249354,
1249355,
1249356,
1249357,
1249358,
1249572,
},
["Meet Me in the Cavern: Quest Accept"] = {
167925,
},
["Summon Cavalry Combatant"] = {
167930,
167938,
},
["A Worthy Vessel: Phase Aura"] = {
167934,
},
["Homer beschwören"] = {
167936,
169166,
169168,
},
["Tommy Joe beschwören"] = {
167937,
169167,
169169,
},
["Lieferung beginnen"] = {
167940,
},
["Ein würdiges Gefäß: Teleportation"] = {
167941,
},
["Cosmetic - Ogre LavaPillar Impact Base (scale x3.00)"] = {
167943,
},
["Holzfällergeselle"] = {
167946,
},
["Holzfällerexperte"] = {
167947,
},
["Forschung: Tinte des Kriegsbinders"] = {
167948,
167950,
},
["Reiten"] = {
167949,
168144,
168147,
256439,
261141,
263139,
272577,
352560,
362462,
375097,
},
["Tod der gepeinigten Seele"] = {
167951,
199383,
},
["Peon Axe Visual"] = {
167957,
},
["Kill Your Hundred: Teleport to Center"] = {
167960,
},
["Peonholzfäller der Horde beschwören"] = {
167961,
168043,
168200,
170206,
170501,
},
["Summon Lumberjack Faction Picker"] = {
167962,
167970,
},
["Early Cave-In Phase Time"] = {
167963,
},
["Dornendickicht"] = {
167966,
167967,
167977,
177497,
1266013,
},
["Goldstern"] = {
167971,
289409,
},
["Holzfällerkletterhilfe"] = {
167972,
167974,
},
["Überfallgebiet"] = {
167973,
},
["Hoch auf dem Panzer"] = {
167976,
},
["Arakkoa aufhalten"] = {
167990,
},
["Post Wave Event Conversation"] = {
167991,
},
["Verteidiger Mo'mor rufen"] = {
167995,
},
["The Avatar of Terokk: Summon Vehicle"] = {
167996,
},
["Schattenjägerin Kajassa rufen"] = {
167997,
},
["Werkstattflammenwerfer"] = {
168000,
},
["Absetzen"] = {
168001,
168107,
198413,
198420,
330923,
330924,
356358,
377135,
426657,
426814,
436096,
},
["Gelandet"] = {
168007,
168106,
},
["Macht des Kriegshymnenklans"] = {
168008,
168620,
},
["Arrow Patch"] = {
168012,
},
["Windgepeitschte Rabenmutter beschwören - Meister"] = {
168022,
},
["Flammenwerfer der Werkstatt Quetschpfeif - Meister (ELP)"] = {
168024,
},
["Kommandoholzfällerrucksack"] = {
168026,
170069,
},
["Kommandoholzfällerhandsäge"] = {
168028,
},
["Brennende Herausforderung"] = {
168029,
168030,
},
["Blazing Arrow Cosmetic"] = {
168031,
168033,
168034,
169188,
169189,
169190,
169191,
169196,
169197,
},
["Ausgrabung"] = {
168044,
168045,
168046,
168057,
168058,
168060,
168061,
168062,
168066,
168073,
169127,
455799,
459344,
},
["Schlacht um die Spitzen - Boss beschwören"] = {
168047,
},
["Cosmetic - HoldRifle and Shoot B"] = {
168049,
},
["Garrison - Event - Attack -  Building Burning - Cosmetic Low"] = {
168052,
},
["Garrison - Event - Attack -  Building Burning - Cosmetic Med"] = {
168054,
},
["Garrison - Event - Attack -  Building Burning - Cosmetic High (Burning)"] = {
168056,
},
["Schattenhafter Segen von Shango"] = {
168063,
},
["Cosmetic - Shoot B"] = {
168064,
},
["Helden herbeirufen"] = {
168065,
},
["Cosmetic - HoldRifle and Shoot A"] = {
168068,
},
["Cosmetic - Shoot A"] = {
168069,
},
["Elemente herbeirufen"] = {
168070,
},
["Heal Cosmetic"] = {
168074,
168075,
168076,
},
["Schlacht um die Spitzen - Champion beschwören"] = {
168077,
},
["Zerreißendes Brüllen"] = {
168085,
1253799,
1253982,
},
["Vernichtungsbarrikade"] = {
168086,
168203,
169202,
},
["Vernichtungsturm B"] = {
168087,
168090,
168091,
},
["Arkane Mauer"] = {
168089,
168098,
168099,
192933,
373290,
},
["Vernichtungsturm A"] = {
168093,
168094,
168096,
},
["Schredderbombe"] = {
168097,
},
["Spore Burner Area Trigger"] = {
168100,
},
["Nervenzerreißendes Heulen"] = {
168104,
178522,
196543,
255899,
357943,
},
["Reißende Fluten"] = {
168105,
},
["2. Talentgruppe freigeschaltet"] = {
168109,
},
["3. Talentgruppe freigeschaltet"] = {
168110,
},
["4. Talentgruppe freigeschaltet"] = {
168111,
},
["5. Talentgruppe freigeschaltet"] = {
168113,
},
["6. Talentgruppe freigeschaltet"] = {
168114,
},
["Errichtet Eure Garnison"] = {
168116,
},
["Cosmetic - Emote Eat (Bread)"] = {
168117,
},
["ALT - Dionor wiederherstellen"] = {
168119,
},
["Didis kunstvolle Konstruktion"] = {
168121,
169078,
},
["Schlüssel nehmen"] = {
168122,
233981,
},
["Zum Angriff!"] = {
168125,
169784,
289572,
357760,
357763,
357764,
},
["Napalmwerfer"] = {
168127,
},
["Kristallgeschmiedeter Stab"] = {
168130,
},
["Avatar Terokks"] = {
168131,
174708,
},
["Phase einstellen"] = {
168136,
271820,
},
["The Avatar of Terokk: Despawn Phase AICast"] = {
168140,
178794,
},
["Stufe einstellen"] = {
168143,
168150,
168151,
168242,
168243,
168244,
168245,
168389,
},
["Kakerlakenszene"] = {
168145,
},
["Stufe erhöhen"] = {
168154,
168155,
168156,
168157,
168158,
168159,
168160,
168161,
168162,
168235,
168236,
168237,
168238,
168239,
168240,
168241,
168246,
168395,
189387,
},
["Kürbis tragen"] = {
168166,
172879,
246680,
246693,
},
["Gronnschmettern"] = {
168167,
168227,
},
["Despawn Self"] = {
168169,
168649,
414068,
},
["Cosmetic - Dionor Spawning FX"] = {
168170,
},
["Fledermaus"] = {
168171,
168173,
189823,
},
["Wiederverwertung"] = {
168178,
168179,
168180,
174798,
176598,
220971,
220972,
220973,
1229930,
},
["Sleep Visual - Flavor"] = {
168181,
},
["Arena Credit"] = {
168182,
},
["Trigger Charge"] = {
168185,
},
["Trägt Sack"] = {
168189,
172964,
},
["Dionor wiederbeleben"] = {
168190,
},
["Grave Visual"] = {
168193,
},
["Totenbeschwörerkanalisierung"] = {
168194,
},
["Kürbis tragen 2"] = {
168195,
},
["Totenbeschwörerkanalisierungsrakete"] = {
168196,
},
["Aufnehmer der Holzfällerfraktion beschwören"] = {
168202,
170162,
170499,
},
["Lenkrakete XD-57 \"Volltreffer\""] = {
168207,
378089,
},
["Taxi: Frostfire Garrison to Broken Precipice, Nagrand"] = {
168209,
},
["Sprungziel beschwören"] = {
168211,
},
["Einschlag des eisernen Sterns"] = {
168217,
168218,
179530,
179531,
},
["Gespeicherter Diskombobulatorstrahl"] = {
168224,
},
["Raketentreibstoff"] = {
168225,
194021,
},
["Gebrochener Flügel"] = {
168230,
},
["Beute geben"] = {
168231,
},
["Einwegtaschenflugmaschine beschwören"] = {
168232,
170407,
},
["Eiserne Mooring"] = {
168251,
168252,
},
["Abschuss!"] = {
168253,
184194,
405900,
405942,
405945,
},
["Ziehen"] = {
168254,
168256,
170978,
185642,
185651,
193997,
193998,
254149,
254166,
284630,
307271,
307840,
313684,
324361,
324363,
345892,
345964,
358494,
430193,
430197,
434006,
434010,
462615,
464746,
468294,
468295,
474682,
1270894,
1287372,
1287373,
1287377,
1287378,
1287389,
1287390,
1287549,
1287550,
1289550,
1289552,
1289562,
1289563,
1309239,
1309240,
},
["Ogre Raise Visual"] = {
168260,
},
["Donnerklinge pingen"] = {
168262,
},
["Donnerklinge regelmäßig pingen"] = {
168263,
},
["Garrison - Attack - Victory - Horde - Medium"] = {
168265,
},
["Garrison - Attack - Victory - Horde - Low"] = {
168266,
},
["Vergessenen Hüter aktivieren"] = {
168267,
},
["Cosmetic Channeling"] = {
168271,
},
["Vergessenes Konstrukt"] = {
168272,
168276,
},
["Summoned Dionor Perma FX"] = {
168277,
},
["Klang von Kargathgesängen"] = {
168278,
},
["Vergessenen Auflader aktivieren"] = {
168281,
},
["Akolythen pingen"] = {
168282,
},
["Schweberladeeinheit"] = {
168283,
},
["Trinket Visual"] = {
168285,
},
["Der Avatar Terokks: Kargaths Sieg"] = {
168287,
170424,
170439,
},
["Archaeology Template Spell"] = {
168289,
},
["Frostwolfaxt mit Bissspuren"] = {
168290,
},
["Ahnenschnitzereien des Frostwolfklans"] = {
168291,
},
["Wolfspelzschneeschuhe"] = {
168292,
},
["Trommeln des Kriegssängers"] = {
168293,
},
["Kreischendes Schwirrholz"] = {
168294,
},
["Zeremonienpike des Kriegshymnenklans"] = {
168295,
},
["Metallurgenhammer"] = {
168296,
},
["Elementarblasebalg"] = {
168297,
},
["Rasiermesser des Schwarzfelsklans"] = {
168298,
},
["Beschwertes Hackebeil"] = {
168299,
},
["Hakendolch"] = {
168300,
},
["Gezackter Angelhaken"] = {
168301,
},
["Verkalktes eingemachtes Auge"] = {
168302,
},
["Zeremonielle Tätowiernadeln"] = {
168303,
},
["Gesprungener Elfenbeingötze"] = {
168304,
},
["Ahnentalisman"] = {
168305,
},
["Brandfettfläschchen"] = {
168306,
},
["Gronnzahnhalskette"] = {
168307,
},
["Weltuntergangsprophezeiung"] = {
168308,
},
["Nachfolgestein des Steinbrecherklans"] = {
168309,
},
["Steinfesseln"] = {
168310,
},
["Ogerstatuette"] = {
168311,
},
["Geschnitztes Piktogramm"] = {
168312,
},
["Gladiatorenschild"] = {
168313,
},
["Mörser und Stößel"] = {
168314,
},
["Auge von Har'gunn dem Blinden"] = {
168315,
},
["Steingebiss"] = {
168316,
},
["Rylakzaumzeug"] = {
168317,
},
["Imperiale Verordnungsstele"] = {
168318,
},
["Zehenring des Zaubererkönigs"] = {
168319,
},
["Totschläger des Totschlägerhäuptlings"] = {
168320,
},
["Traumfänger"] = {
168321,
},
["Begräbnisurne"] = {
168322,
},
["Dekretschriftrollen"] = {
168323,
},
["Sonnenuhr"] = {
168325,
},
["Krallenpriestermaske"] = {
168326,
},
["Traumfänger der Ausgestoßenen"] = {
168327,
},
["Apexiskristall"] = {
168328,
},
["Apexishieroglyphe"] = {
168329,
},
["Apexisschriftrolle"] = {
168330,
},
["Schnabelbrecher von Terokk"] = {
168331,
},
["Artillerieexplosion"] = {
168338,
178665,
178666,
180080,
180082,
185649,
185658,
188886,
188896,
188898,
261676,
261690,
},
["Schmuckstück herstellen"] = {
168339,
168678,
168701,
168714,
168727,
168740,
168753,
},
["Aggra Geisterwolf"] = {
168340,
},
["Personentransportsystem \"Himmelsschreck\""] = {
168342,
168343,
},
["Gerösteter Marshmallow"] = {
168346,
260079,
1294726,
},
["Holzfällen verlernen"] = {
168353,
},
["Kapselabschuss"] = {
168354,
},
["Im Netz gefangen"] = {
168355,
168357,
168358,
178695,
178699,
178700,
178701,
212483,
212489,
212491,
212511,
212512,
212514,
212579,
212599,
212606,
212608,
212609,
212667,
215188,
226073,
278820,
294329,
296135,
397022,
461388,
461392,
},
["Fisch fallenlassen"] = {
168359,
202097,
202103,
214112,
},
["Kapseleinschlag"] = {
168360,
180855,
181326,
181363,
187996,
},
["Mikrojetpack GG-117"] = {
168362,
378090,
},
["Düsensprung"] = {
168363,
270199,
296383,
404215,
},
["Gefangener Fisch"] = {
168364,
373490,
373537,
1239108,
},
["Borkus beschwören"] = {
168365,
177446,
},
["Bombenraserei"] = {
168367,
},
["Ankunft in Wildwacht"] = {
168368,
},
["Klauen in der Nacht"] = {
168369,
168371,
168372,
},
["Greifende Ranke"] = {
168375,
168376,
168377,
168378,
},
["Fangzähne des Raubtiers"] = {
168392,
},
["Ortsgebundenes Unwetter"] = {
168393,
},
["Der Avatar Terokks: In Abbild verwandeln"] = {
168397,
},
["Gezieltes Schnellfeuer"] = {
168398,
},
["Berserkersprung"] = {
168399,
168400,
168964,
168965,
168970,
},
["Passive Zonenaura"] = {
168405,
},
["Robogockel"] = {
168407,
168496,
168508,
},
["Hordenstall: Weiter mit Werkstatt 03"] = {
168411,
},
["Gefreiter"] = {
168413,
},
["Fußknecht"] = {
168414,
},
["Landsknecht"] = {
168415,
},
["Feldwebel"] = {
168416,
},
["Leutnant"] = {
168418,
},
["Hauptmann"] = {
168419,
},
["Kürassier"] = {
168420,
},
["Ritter der Allianz"] = {
168421,
281666,
281668,
},
["Feldkommandant"] = {
168422,
},
["Rittmeister"] = {
168423,
},
["Marschall"] = {
168424,
},
["Feldmarschall"] = {
168425,
},
["Großmarschall"] = {
168426,
},
["Retter der Stadt"] = {
168427,
168428,
168444,
},
["Grunzer"] = {
168431,
},
["Waffenträger"] = {
168432,
},
["Schlachtrufer"] = {
168433,
},
["Rottenmeister"] = {
168434,
},
["Steingardist"] = {
168435,
},
["Blutgardist"] = {
168436,
},
["Zornbringer"] = {
168437,
182250,
},
["Klinge der Horde"] = {
168438,
},
["Feldherr"] = {
168439,
},
["Kriegsherr"] = {
168441,
},
["Kriegsfürst"] = {
168442,
},
["Oberster Kriegsfürst"] = {
168443,
},
["Hordenwerkstatt: Weiter mit Stall 03"] = {
168445,
},
["Köder mit Eisstachelstecher"] = {
168448,
},
["Allianzstall: Weiter mit Werkstatt 03"] = {
168449,
},
["Allianzwerkstatt: Weiter mit Stall 03"] = {
168452,
},
["Zerbrochene Rüstung"] = {
168460,
},
["Kapsel der Eisernen Horde beschwören Kollision"] = {
168461,
168462,
},
["Scharmützler der Eisernen Horde beschwören"] = {
168463,
168464,
},
["Fische fangen"] = {
168465,
},
["Fall"] = {
168467,
},
["Urtumraserei"] = {
168468,
},
["Garrison - Force Banter - Guard - Danger - Cone - Get Guard"] = {
168483,
},
["Garrison - Force Banter - Guard - Danger - Cone - [Stage 4 Enter]"] = {
168485,
},
["Zweite Heimat"] = {
168487,
168499,
},
["Garrison - Force Banter - Guard - Danger - Cone - [Stage 2 Wave 1 Killed] Breakers"] = {
168488,
},
["Garrison - Force Banter - Guard - Danger - Cone - [Stage 3 Intro] Breakers"] = {
168490,
},
["Schnappt das Licht!"] = {
168492,
},
["Seelen anziehen"] = {
168493,
168526,
252017,
252018,
270804,
270808,
357119,
},
["Explosion Trigger"] = {
168494,
194040,
},
["Truhe"] = {
168498,
417624,
418005,
418006,
418007,
418259,
418309,
418312,
418320,
418321,
418323,
418324,
418325,
418326,
418327,
418367,
418381,
418383,
418384,
418385,
418386,
418387,
418388,
418389,
418390,
420623,
420626,
420760,
420761,
421191,
421192,
423150,
423152,
423213,
423214,
423217,
423220,
423985,
423986,
424078,
424079,
424270,
424271,
424278,
424280,
428383,
428384,
433669,
1281682,
},
["Dämon versklaven"] = {
168501,
183579,
199338,
199339,
},
["Garrison Building Skip Construction Test"] = {
168505,
},
["Uraltes Artefakt"] = {
168506,
176722,
},
["Holzlieferung erstellen"] = {
168507,
169082,
},
["Fischköder ersetzen"] = {
168510,
169212,
},
["Flug beenden"] = {
168512,
183471,
191803,
191804,
},
["Arkaner Einschlag"] = {
168513,
168516,
168518,
300359,
},
["Geschützturmfeuer"] = {
168517,
},
["Test Sentry Turret"] = {
168519,
},
["Stärke der Former"] = {
168520,
},
["Holz herstellen +05"] = {
168523,
},
["Holz herstellen +10"] = {
168524,
},
["Holz herstellen +20"] = {
168525,
},
["Erzwungene Explosion"] = {
168528,
},
["Quest - Mage Portal Explosion Part 2"] = {
168529,
},
["Ka'alu die Rabenmutter beschwören - Reshad"] = {
168530,
168567,
},
["Seelen ausstoßen"] = {
168532,
168533,
},
["Meisterschaft: Elementarüberladung"] = {
168534,
},
["Ultraheftiger Energiehandschuh"] = {
168538,
},
["Garrison - Force Banter - Guard - Danger - Cone - [Stage 2 Wave 2 Killed] Primals"] = {
168546,
},
["Wachgeschütz"] = {
168549,
168550,
},
["Wachgeschütze"] = {
168551,
},
["Pneumatischer Energiehandschuh"] = {
168555,
168653,
},
["Ereignis schicken - 'Auf schwarzen Schwingen' abgeschlossen"] = {
168558,
},
["Rache der Gor'vosh"] = {
168559,
},
["Wir werden Euch beschützen! Horde"] = {
168560,
},
["Verwundbarkeit bei Rache der Gor'vosh"] = {
168561,
},
["Rache der Aschehämmer"] = {
168564,
},
["Rache der Aschehämmer (Verwundbarkeit)"] = {
168565,
},
["Flammenschleier"] = {
168566,
},
["Teufelsgebunden"] = {
168569,
},
["Oger essen"] = {
168570,
},
["Flagquest 36294"] = {
168572,
},
["Flagquest 36295"] = {
168574,
},
["Schinder beschwören"] = {
168576,
},
["Summon Raven Rider 1"] = {
168580,
},
["Rabensprecher Ka'alu beschwören - Meister"] = {
168581,
},
["Summon Raven Rider 2"] = {
168582,
},
["Summon Raven Rider 3"] = {
168583,
},
["Reshad beschwören"] = {
168584,
168918,
181338,
},
["Start Converstion: Thorn vs Burning Blade Assassin 001"] = {
168585,
},
["Stärke des Kriegshymnenklans"] = {
168586,
168587,
},
["Wehklagende Klinge"] = {
168590,
168591,
168592,
},
["Brandrodung"] = {
168593,
168594,
168599,
168603,
},
["Rache der Zerstörer"] = {
168595,
},
["Rache der Former"] = {
168596,
},
["Play Client-Side Scene: Spirit Sight"] = {
168597,
},
["+10 Timber"] = {
168600,
},
["Verwundbarkeit bei Rache der Former"] = {
168601,
},
["Verwundbarkeit bei Rache der Zerstörer"] = {
168602,
},
["Verabreichen"] = {
168609,
168610,
311013,
388502,
388504,
},
["Garrison - Attack -  Building Burning - High (Burning) Force Cast on Ground Target"] = {
168611,
},
["Kolrigg Stoktron beschwören"] = {
168612,
},
["Lunzul beschwören"] = {
168613,
},
["Kanonenkollision"] = {
168618,
168619,
279578,
279580,
},
["Räuber des Kriegshymnenklans!"] = {
168626,
170185,
},
["Seelenschnitt"] = {
168629,
199061,
228363,
},
["Schwefel"] = {
168630,
168633,
168637,
168638,
},
["Ring der Prüfung - Varamhu - Kosmetische Aura"] = {
168631,
},
["Lufttotem aktiviert"] = {
168632,
},
["Totems deaktivieren"] = {
168635,
},
["Himmelsstrahl, Blitze"] = {
168640,
},
["Vertexfarbe: Hellrot (weniger scheußlich)"] = {
168642,
},
["Ulna Drescher anheuern"] = {
168643,
},
["Alpha Ghost Cosmetic Spawn Spell Blue"] = {
168644,
},
["Bruma Sturmstein anheuern"] = {
168645,
176946,
},
["Holz herstellen"] = {
168647,
168942,
168954,
258427,
},
["Portal Channel"] = {
168650,
},
["Horde neu sammeln"] = {
168651,
},
["Logging Work Order Credit"] = {
168652,
},
["Flammenwurf"] = {
168654,
168656,
269047,
269048,
269052,
269053,
269061,
269070,
},
["Blubberblasenzauberstab"] = {
168657,
},
["Cosmetic - Ghost"] = {
168665,
},
["Kleines Wiesentramplerkalb"] = {
168668,
},
["Kirin Tor Control Aura"] = {
168673,
},
["Waffe erschaffen"] = {
168677,
168700,
168713,
168726,
168739,
168752,
181733,
185222,
187910,
400693,
421776,
1261787,
},
["Halskette erschaffen"] = {
168680,
168703,
168716,
168729,
168742,
168755,
181729,
185218,
187908,
240419,
242861,
252894,
254784,
400690,
421772,
1270707,
},
["Hosen herstellen"] = {
168684,
168707,
168720,
168733,
168746,
168759,
},
["Stiefel herstellen"] = {
168687,
168710,
168723,
168736,
168749,
168762,
469460,
},
["Netz spucken"] = {
168689,
168690,
434578,
},
["Garroshs Vernichtungsbarrikade"] = {
168692,
168693,
},
["Scubisnack"] = {
168697,
168815,
},
["Scubi beschwören"] = {
168698,
168767,
},
["Ironmarch Shot"] = {
168699,
},
["Stichelei an den Eisendocks 01"] = {
168765,
},
["Stichelei an den Eisendocks 02"] = {
168768,
},
["Stichelei an den Eisendocks 03"] = {
168769,
},
["Zerstörerische Kraft"] = {
168770,
175061,
},
["Spielercharaktere betäuben"] = {
168771,
},
["Erdtotem aktiviert"] = {
168773,
},
["Himmelsstrahl, Natur"] = {
168775,
},
["Himmelsstrahl, Wasser"] = {
168777,
},
["Stichelei an den Eisendocks 04"] = {
168778,
},
["Himmelsstrahl, Feuer"] = {
168779,
},
["Wassertotem aktiviert"] = {
168780,
},
["Feuertotem aktiviert"] = {
168781,
},
["Ping Players"] = {
168782,
},
["Stichelei an den Eisendocks 05"] = {
168784,
},
["Stichelei an den Eisendocks 06"] = {
168785,
},
["Bossfinale"] = {
168786,
168788,
},
["Stichelei an den Eisendocks 07"] = {
168787,
},
["Trigger Conversation"] = {
168789,
285903,
307424,
307425,
307962,
307967,
307969,
316658,
316660,
326681,
326691,
383957,
441654,
450810,
450812,
463695,
},
["Teuflische Wiederherstellung"] = {
168791,
},
["Siegel des Todesgriffs"] = {
168793,
},
["Foliant des Blinzelns"] = {
168795,
},
["Buch der Fluggestalt"] = {
168796,
},
["Schriftrolle der Berührung des Verhängnisses"] = {
168797,
},
["Handbuch des Taschendiebes"] = {
168798,
},
["Schrifttafel des Geisterwolfs"] = {
168799,
},
["Zauberfoliant der dämonischen Wandlung"] = {
168800,
},
["Handbuch des heldenhaften Sprungs"] = {
168801,
},
["Buchband des Gefängniswärters"] = {
168802,
},
["Kodex des Aufstiegs"] = {
168803,
},
["Vines Cosmetic Channel"] = {
168807,
},
["Geh nach Hause, Scubi"] = {
168813,
},
["Anhängerin: Kimzee Quetschpfeife"] = {
168816,
171588,
},
["Summon - Buring Blade Assassin 003"] = {
168817,
},
["Fliegenfallengifte"] = {
168827,
168829,
},
["Force Cast - Summon Burning Blade Assassin 003"] = {
168830,
},
["Sprudel"] = {
168831,
301975,
415131,
424674,
},
["Sprudelnder Mut"] = {
168832,
},
["[DND]Stacked The Deck"] = {
168834,
177839,
178541,
178542,
183895,
},
["Hexenzwirnstoff"] = {
168835,
169669,
},
["Hexenzwirngarn"] = {
168836,
168864,
},
["Hexenzwirnmantel"] = {
168837,
},
["Hexenzwirngugel"] = {
168838,
},
["Hexenzwirngamaschen"] = {
168839,
},
["Hexenzwirnhandschuhe"] = {
168840,
},
["Hexenzwirnrobe"] = {
168841,
},
["Hexenzwirnarmschienen"] = {
168842,
},
["Hexenzwirnschuhe"] = {
168843,
},
["Hexenzwirngurt"] = {
168844,
},
["Mächtiger Hexenzwirnumhang"] = {
168845,
},
["Wendiger Hexenzwirnumhang"] = {
168846,
},
["Brillanter Hexenzwirnumhang"] = {
168847,
},
["Hexenzwirntasche"] = {
168848,
},
["Kriechender Teppich"] = {
168850,
169952,
},
["Fliegender Miniaturteppich"] = {
168851,
},
["Prächtige Gugel"] = {
168852,
},
["Prächtige Roben"] = {
168853,
},
["Prächtige Gamaschen"] = {
168854,
},
["Hexenzwirnessenz"] = {
168855,
},
["Große Hexenzwirnessenz"] = {
168856,
},
["Ass im Ärmel"] = {
168857,
168899,
278676,
279712,
279714,
381828,
394120,
1257886,
},
["Morgenterrasse"] = {
168858,
},
["Windgepeitschte Terrasse"] = {
168859,
},
["5 Währung abziehen"] = {
168860,
},
["Dummy Aura - Garrison Attack 001"] = {
168862,
},
["Cancel Dummy Aura - Dummy Aura - Garrison Attack 001"] = {
168863,
},
["Köder aus Mondpanzerscheren"] = {
168868,
},
["Klon entfernen"] = {
168869,
},
["Cosmetic Attack Loop"] = {
168872,
},
["Cosmetic - Shoot C"] = {
168875,
},
["Cosmetic - HoldRifle and Shoot C"] = {
168876,
},
["Dummy Aura - Garrison attack fires on"] = {
168882,
},
["Cancel Dummy Aura - Dummy Aura - ON Garrison attack fires"] = {
168884,
},
["Elementarschild aktiviert"] = {
168886,
},
["Ätzendes Gespinst"] = {
168892,
168893,
},
["Cosmetic - Love is in the Air Heart State"] = {
168896,
233822,
},
["Krikkaritual kanalisieren"] = {
168898,
},
["Portal: Sturmschild"] = {
168900,
176246,
176247,
},
["Portaleffekt: Sturmschild"] = {
168901,
176245,
},
["Portaleffekt: Kriegsspeer"] = {
168904,
176241,
},
["Feuersporen"] = {
168905,
},
["Frostsporen"] = {
168906,
},
["Force Cast Summon Reshad"] = {
168919,
},
["Percy beschwören"] = {
168920,
},
["Force Cast Summon Percy"] = {
168921,
},
["Klauenwachen beschwören"] = {
168924,
},
["Force Cast Summon Talon Guards"] = {
168925,
},
["Taktischer Tritt"] = {
168930,
169413,
401065,
401067,
401069,
},
["Explosive Bolas"] = {
168931,
168932,
168946,
168953,
},
["Gerechtigkeit für Thrall: Ende der Filmsequenz 01 - Vollständige Heilung"] = {
168934,
},
["Cosmetic Flame Thrower"] = {
168937,
177621,
},
["Zertrümmernde Klinge"] = {
168939,
168955,
169073,
172538,
172891,
207057,
},
["Aimed Shot Copy"] = {
168941,
},
["Segen des Anführers"] = {
168947,
},
["Larry Test Polymorph Saberon"] = {
168949,
},
["Violent Crash Visual"] = {
168951,
},
["Into the Portal Cinematic"] = {
168956,
176927,
177075,
177076,
177077,
},
["Luftabwehrkristall"] = {
168958,
169398,
169399,
169458,
169459,
169496,
170921,
},
["Heiliges Erdtotem"] = {
168960,
168962,
168972,
},
["Cosmetic - Cauldron"] = {
168966,
178564,
},
["Bürger beschwören"] = {
168973,
},
["Zeppelinabsturz"] = {
168974,
},
["Seekalb"] = {
168977,
},
["Reshad"] = {
168978,
},
["Schläger"] = {
168988,
},
["Heftige Hiebe"] = {
168989,
366823,
},
["Beute gewähren"] = {
168990,
},
["Ping Aggra"] = {
168991,
},
["Kein Zurück"] = {
168992,
},
["Kriegertod"] = {
168993,
},
["Dämonisches Feld"] = {
168995,
173604,
173714,
173795,
173885,
175168,
177959,
},
["Firestorm V2 Periodic"] = {
168996,
},
["Sturm der Klingen"] = {
169000,
169001,
169002,
169004,
169007,
191893,
241954,
241955,
241956,
},
["Hordenhelden kontaktieren"] = {
169003,
169337,
},
["Eiserner Stern"] = {
169005,
169006,
},
["Fel Meteor"] = {
169008,
182577,
187129,
},
["Teufelsfeuerschlag"] = {
169017,
169019,
175729,
175730,
175744,
175769,
222570,
222571,
239759,
239760,
240456,
240457,
242356,
242357,
},
["Teufelsfeuerfamiliar beschwören"] = {
169021,
178577,
},
["Schattenflammenfamiliar beschwören"] = {
169026,
178578,
},
["Brennenden Familiar beschwören"] = {
169027,
178576,
},
["Chopperprototyp des Robogenieurs"] = {
169029,
},
["Explodierender Schleudersitz"] = {
169032,
},
["Schleudersitzfallschirm"] = {
169034,
},
["Feuerstuhlprototyp"] = {
169037,
},
["Der große Stiefel von Schwarzfels"] = {
169041,
},
["Eruption des eisernen Sterns"] = {
169045,
169066,
169067,
},
["Giftbombe tragen"] = {
169049,
},
["Rauchbombe tragen"] = {
169050,
},
["Psychobombe tragen"] = {
169051,
},
["Tracking Quest - Garrison Attack - Hide old Baros / Thorn / Brightstone"] = {
169052,
},
["Blitzbombe tragen"] = {
169053,
},
["Clear Tracking Quest- Garrison Attack - Hide old Baros / Thorn / Brightstone"] = {
169054,
},
["Trigger Multi Spells - Cancel Dummy Auras - Abandon Q36160 (Every Rose has its Thorn)"] = {
169055,
},
["Complete Quest - Tracking Quest - Garrison Attack - See NEW Brightstone, Wolf Thorn"] = {
169057,
},
["Todesurteil aufheben"] = {
169065,
},
["Cosmetic - Archaeology"] = {
169068,
},
["Run to Group Credit"] = {
169070,
},
["Sperrfeuer aufheben"] = {
169072,
},
["Dummy Test"] = {
169074,
},
["Kuppelschmiers Sperrzahnrad"] = {
169076,
},
["Mordens außergewöhnlicher Apparat"] = {
169077,
},
["Getriebefederteile"] = {
169080,
178242,
},
["Kriegsbemalung"] = {
169081,
178240,
208154,
},
["Glitzernder Splitter"] = {
169091,
1257714,
1257718,
1257725,
1257731,
1257735,
1257794,
1257825,
},
["Temporaler Kristall"] = {
169092,
178241,
},
["Zorn des Windes"] = {
169095,
},
["Zorn des Feuers"] = {
169096,
},
["Zorn der Erde"] = {
169097,
},
["Zorn des Wassers"] = {
169098,
},
["Gifteffekt der Truhe"] = {
169099,
},
["Belebendes Blut"] = {
169101,
169102,
169214,
176138,
},
["Kegelerfolg"] = {
169103,
169104,
169105,
},
["Spinnenseide"] = {
169107,
169109,
169111,
169114,
169115,
169116,
},
["Kollateralschaden"] = {
169108,
169110,
227174,
334779,
334783,
},
["Brunnen des Lebens"] = {
169120,
169121,
169123,
279875,
337209,
},
["Genesis"] = {
169124,
169126,
169390,
169613,
173537,
173539,
175974,
175975,
175976,
175977,
175978,
175979,
175980,
177548,
1302255,
},
["Peitschergenesis"] = {
169125,
337558,
337559,
337560,
337561,
337562,
344784,
},
["Springbeine"] = {
169133,
169137,
169138,
},
["Springschlingerrückstände"] = {
169134,
},
["Springschlinger"] = {
169135,
},
["Sprung des Anachoreten"] = {
169139,
},
["Strickleiter erschaffen"] = {
169141,
},
["Rope Ladder Visual"] = {
169142,
},
["Ashran Zone Aura"] = {
169143,
},
["Willkommen in Ashran"] = {
169144,
169146,
},
["Sturmwindportal"] = {
169147,
},
["Fauliger Tauchgang"] = {
169148,
169149,
169150,
},
["Elektrifizierter Stachel"] = {
169152,
},
["Schattenflammenbanditen beschwören"] = {
169153,
},
["Teufelsfeuerschwindler beschwören"] = {
169154,
},
["Brennenden Schwindler beschwören"] = {
169155,
},
["Dämonenatem"] = {
169159,
169184,
169185,
173208,
173209,
176337,
176339,
},
["Jeremy's Test Everywhere Spell"] = {
169160,
},
["Verwundet und am Boden"] = {
169161,
},
["Spielercharakter verletzt Schwarzfaust"] = {
169162,
},
["Magaron Smash Scene"] = {
169173,
},
["Force Player to Deal Final Damage to Blackhand"] = {
169176,
},
["Kolossaler Schlag"] = {
169179,
169755,
169756,
175964,
175973,
},
["Ogron Exit Scene"] = {
169181,
},
["Giftiges Gas"] = {
169182,
169186,
259898,
304769,
450128,
450131,
450133,
},
["Rankenwuchs"] = {
169192,
169237,
169240,
169247,
169251,
170124,
170126,
170127,
170132,
180836,
180837,
180838,
182591,
269678,
269679,
269680,
269681,
},
["Leather Item 1"] = {
169193,
},
["Leather Item 2"] = {
169194,
},
["Leiche durchsuchen"] = {
169195,
201621,
207577,
207590,
224870,
224876,
224883,
263761,
312269,
346768,
},
["Vernichtungsturm D"] = {
169198,
169199,
},
["Dornenwölfeabgang"] = {
169200,
},
["Dummy Aura - Garrison Attack 002"] = {
169210,
},
["Cancel Dummy Aura - Dummy Aura - Garrison Attack 002"] = {
169211,
},
["Samenpfleger Tomen - Verkauf"] = {
169213,
},
["Urahnenleiche verbrennen"] = {
169216,
170769,
},
["Junger Todeswachtverheerer"] = {
169220,
},
["Aufmaul rufen"] = {
169222,
},
["Erfolg - Militaristisch, Expansionist markieren"] = {
169226,
169227,
},
["Ping Durotan Finale"] = {
169228,
},
["Macht der Horde"] = {
169230,
},
["Zeitgefängnis"] = {
169235,
},
["Headbutt (Cosmetic)"] = {
169236,
169238,
169239,
},
["Shaman Kill Summoned Combatant"] = {
169242,
169243,
169245,
},
["Beschwören - Azuka Klingenwut"] = {
169244,
},
["Cosmetic: Dummy Aura - See Azuka Bladefury"] = {
169252,
},
["Cancel Dummy Aura - Cosmetic: Dummy Aura - See Azuka Bladefury"] = {
169253,
},
["Flag Tanaan Boots"] = {
169254,
},
["Flag Tanaan Ring"] = {
169255,
},
["Flag Tanaan Hands"] = {
169256,
},
["Flag Tanaan Wrist"] = {
169257,
},
["Keimende Arborklinge"] = {
169265,
169266,
169306,
169320,
},
["Hoch aufgeladene Überbrückungskabel 9000-XL"] = {
169268,
},
["Netzkrabbeln"] = {
169271,
169293,
},
["Abstieg"] = {
169272,
169275,
169278,
169322,
172643,
218107,
445591,
},
["Hordenwachen beschwören"] = {
169273,
169349,
169351,
169358,
169359,
169360,
169361,
},
["Machtgeode"] = {
169281,
172062,
},
["Demolisher Volley Cosmetic"] = {
169282,
169285,
169286,
},
["Bestie verbrannt"] = {
169283,
},
["Revitalisierendes Wachstum"] = {
169287,
},
["Generic Tracking Aura [INTERNAL ONLY]"] = {
169289,
169290,
},
["Pneumatische Exoskelettrüstung"] = {
169292,
},
["Portal: Kriegsspeer"] = {
169294,
176243,
176244,
},
["Garrison - Attack - Primals - Spawn Plant Aura"] = {
169299,
},
["Garrison - Attack - Primals - Spawn Plant Visual Aura GetHit"] = {
169301,
},
["Durotan betäuben"] = {
169305,
169450,
},
["Garrison - Attack - Primals - Spawn Plant Visual Spawn"] = {
169313,
},
["Forcecast Summon Orc Ancestor"] = {
169315,
},
["Khadgars ersten Wahrsagezauber spielen"] = {
169316,
},
["Orcahnen beschwören"] = {
169321,
},
["Absteigender Strahl"] = {
169326,
},
["Ogerahnen beschwören"] = {
169327,
},
["Geisterarakkoa beschwören"] = {
169328,
},
["Forcecast Ghostly Arakkoa Ancestor"] = {
169329,
},
["Forcecast Summon Ancient Ogre"] = {
169330,
},
["Erdenschlag"] = {
169331,
169332,
},
["Gerechtigkeit für Thrall: Garroshs vorgetäuschter Tod"] = {
169333,
},
["Rüstung bergen"] = {
169335,
},
["Berührung des Verhängnisses"] = {
169340,
},
["Demoralisierendes Brüllen"] = {
169341,
},
["Siegesschlag"] = {
169344,
},
["Teufelssäule"] = {
169350,
},
["Teufelsstachel"] = {
169352,
169354,
169362,
169364,
169377,
171239,
171240,
171241,
171243,
199104,
203330,
203331,
203335,
203338,
204075,
218146,
218311,
218322,
218335,
233219,
240107,
240109,
240222,
240224,
240225,
243163,
248696,
248697,
248701,
248702,
1242909,
1242916,
1242973,
1242997,
1250630,
},
["Die abenteuerlustige Desi und Pug"] = {
169353,
},
["Gesangsblume"] = {
169355,
},
["Reine Liedblumenserenade"] = {
169356,
},
["Garrison - Attack - Primals - Vines attacking Structure"] = {
169357,
},
["Kill Credit and Summon Conversation Bunny"] = {
169363,
},
["Segen der Naaru"] = {
169365,
186555,
},
["Garrison - Attack - Primals - Vines on Structure"] = {
169366,
},
["Schick"] = {
169374,
},
["Schotlingbeißer"] = {
169378,
},
["Boulder Shield Visual"] = {
169379,
169380,
169381,
},
["Gassalve"] = {
169382,
169383,
},
["Create Conversation"] = {
169385,
186024,
187071,
188428,
195372,
195397,
195428,
195430,
195432,
195433,
195434,
195435,
195444,
195445,
198029,
199582,
199662,
199689,
199690,
200808,
200810,
200836,
200838,
200839,
200840,
200841,
201108,
201214,
201224,
201328,
201582,
201586,
201673,
201677,
202023,
202389,
202417,
202683,
203664,
203665,
203680,
204302,
204864,
204865,
204956,
205335,
206510,
206519,
206637,
206771,
206857,
206873,
206874,
206991,
207037,
207045,
207085,
207091,
207110,
207113,
207122,
207207,
207268,
207423,
207676,
207762,
207870,
207941,
208376,
208383,
208388,
208391,
208459,
208460,
208468,
208469,
208471,
208472,
208473,
208475,
209468,
209473,
209800,
209801,
209802,
209803,
209804,
209805,
209806,
209807,
209808,
210388,
210492,
210494,
210498,
210639,
210646,
210720,
210789,
210790,
210791,
210825,
210831,
210848,
211016,
211017,
211018,
211019,
211028,
211029,
211032,
211034,
211046,
211097,
211113,
211220,
211256,
211354,
211566,
212118,
212119,
212250,
212251,
212252,
212253,
212254,
214412,
214469,
214614,
214632,
214636,
214731,
214732,
214734,
214832,
214875,
214895,
214896,
214897,
214898,
214899,
214900,
214901,
215098,
215100,
215101,
215102,
215103,
215104,
215105,
215109,
215110,
217860,
217861,
218941,
219078,
219079,
219101,
228573,
251251,
268084,
275604,
275740,
281319,
281320,
281324,
281326,
290663,
290664,
290674,
290675,
290676,
290677,
290678,
290679,
334179,
},
["Steinformer befreien"] = {
169386,
},
["Zauberlehrlingshut"] = {
169394,
},
["Kairoz (Boss) beschwören"] = {
169396,
},
["Steinformerteleport"] = {
169397,
},
["Platzieren"] = {
169400,
178402,
223976,
230153,
235042,
241513,
242610,
251932,
254340,
260288,
261402,
262067,
265309,
276438,
277807,
291267,
291322,
291323,
291325,
291326,
295289,
295854,
300953,
303511,
311144,
311288,
311305,
311370,
313340,
313348,
315459,
315526,
316479,
317360,
321207,
323329,
323364,
327962,
331617,
331619,
334082,
334681,
334890,
336787,
338347,
343606,
344665,
346001,
350465,
354678,
354680,
354684,
354696,
354697,
354732,
359627,
360360,
361830,
363406,
367299,
369950,
372016,
374799,
374806,
374809,
375636,
388731,
388744,
397573,
398435,
398655,
398656,
398657,
398658,
399325,
400500,
400502,
403918,
406583,
406586,
410546,
411849,
423519,
427038,
430890,
430896,
434709,
436098,
437202,
443692,
443693,
446763,
448390,
448391,
449865,
450354,
450366,
452729,
454543,
455469,
458907,
463307,
464829,
467130,
468204,
471346,
473912,
1215536,
1221270,
1223535,
1223556,
1225326,
1226916,
1227658,
1227719,
1233238,
1237328,
1239460,
1239461,
1239635,
1240291,
1241855,
1246550,
1246670,
1246671,
1246672,
1246675,
1251292,
1251324,
1251325,
1254925,
1259723,
1266336,
1266517,
1272674,
1273069,
1273876,
1283705,
1289680,
1292864,
1295820,
1303118,
1310793,
1310984,
},
["Gronnlingkracher"] = {
169401,
169402,
},
["Blutstein"] = {
169403,
169404,
169405,
169406,
169407,
169408,
169409,
169410,
169411,
169412,
169596,
169604,
207711,
207757,
209984,
211664,
211682,
1218128,
1224133,
},
["Dreifachangriff"] = {
169418,
169424,
169577,
169579,
176292,
176293,
},
["Belagerungsbrecherschlag"] = {
169419,
169420,
169423,
288372,
288374,
288377,
288379,
288380,
},
["Beanspruchen"] = {
169421,
169422,
169455,
169457,
179988,
179989,
182310,
187380,
187381,
188391,
269033,
269035,
274140,
276746,
276747,
1233250,
1294640,
},
["Belagerungsbrecherrakete"] = {
169427,
},
["Meat Item 1"] = {
169434,
},
["Meat Item 2"] = {
169435,
},
["REUSE"] = {
169436,
169439,
169440,
169442,
169446,
179295,
200239,
233282,
236418,
256010,
284473,
288127,
292109,
301486,
360723,
360731,
360732,
360735,
360736,
360739,
360741,
367495,
367529,
438009,
443939,
445743,
445749,
470395,
1244523,
1261247,
1271435,
1285773,
1293121,
1293317,
1293324,
1293860,
1293861,
1293862,
1293865,
1295906,
1311814,
1312151,
},
["Fur Item 1"] = {
169437,
},
["Fur Item 2"] = {
169438,
},
["Giftiger Ausbruch"] = {
169445,
174921,
175997,
177145,
177652,
},
["Schattenflügel"] = {
169451,
},
["Verbesserte Eisenfalle"] = {
169454,
180610,
},
["Tödliche Eisenfalle"] = {
169456,
180606,
},
["Free Our Brothers and Sisters: Summon Frost Wolf - scale x1.00"] = {
169460,
},
["Free Our Brothers and Sisters: Summon Frost Wolf - scale x1.25"] = {
169461,
},
["Free Our Brothers and Sisters: Summon Wor'gol Villager - Male"] = {
169462,
},
["Free Our Brothers and Sisters: Summon Wor'gol Villager - Female"] = {
169463,
},
["Schreiben der Brennenden Legion"] = {
169464,
172969,
172970,
172971,
172972,
172973,
172974,
172975,
172976,
172977,
172978,
172980,
},
["Garrison - Attack - Primals - Spawn Plant Aura, Vine"] = {
169467,
},
["Khadgar beschwören - Ring aufwerten"] = {
169473,
170197,
170589,
},
["Kanone zerstören"] = {
169474,
},
["Schatten kanalisieren"] = {
169475,
440253,
},
["Berührung des Schattens"] = {
169476,
170216,
177950,
259998,
279253,
},
["Flammen von Azuka"] = {
169485,
169578,
169625,
},
["Hataarubegegnung"] = {
169487,
},
["Stahlschlund"] = {
169488,
},
["Goblinraketenrucksack"] = {
169489,
169490,
},
["Essenz verschlingen"] = {
169491,
184773,
184777,
187042,
198251,
239833,
239843,
251340,
253102,
253103,
299499,
299504,
328864,
333612,
333616,
333619,
367428,
394333,
394334,
422277,
424367,
455649,
455651,
1215999,
1216000,
1216002,
},
["Blutgebadet"] = {
169492,
},
["Lebendiges Laub"] = {
169494,
169495,
169497,
},
["Ohrenbetäubender Schrei"] = {
169498,
191527,
330711,
330712,
330713,
336005,
345936,
},
["Crowd Scene"] = {
169501,
},
["Sprecht mit Gurgthock"] = {
169505,
179941,
},
["Kill Credit: Damek Bloombeard"] = {
169506,
},
["Blutbetrieben"] = {
169507,
},
["Stoff durchwirken"] = {
169508,
170566,
},
["Prüfung des Vertrauens beginnen"] = {
169509,
},
["Spawn Check"] = {
169510,
},
["Tuulanibegegnung"] = {
169511,
},
["Garrison - Primals - Spawn Plant - Summon Podling, melee"] = {
169513,
},
["Garrison - Primals - Spawn Plant - Summon Podling, missile"] = {
169514,
},
["Frostverzauberung unterbrechen"] = {
169515,
},
["Torag Steinzorn beschwören"] = {
169517,
},
["Giftsperrfeuer"] = {
169519,
169522,
270507,
270508,
449888,
449889,
},
["Garrison - Attack - Victory - Alliance - High"] = {
169564,
},
["Garrison - Attack - Victory - Alliance - Medium"] = {
169565,
},
["Garrison - Attack - Victory - Alliance - Low"] = {
169566,
},
["Samen werfen"] = {
169567,
345599,
345605,
345621,
},
["Wallender Feuerstoß"] = {
169569,
},
["Garrison - Attack - Primals - Leaf Blow"] = {
169573,
},
["Rüstung vernichten"] = {
169581,
},
["Verzauberung zerschmettern"] = {
169582,
},
["Roter Pfeil"] = {
169583,
},
["Gezackte Stacheln"] = {
169584,
205627,
208790,
208796,
212881,
320517,
320518,
320519,
338959,
338960,
338963,
345754,
345755,
},
["Giftfass"] = {
169586,
173793,
},
["Terokkversteck nach Klauenwacht"] = {
169588,
},
["Erfolgreiches Schmelzen"] = {
169589,
},
["Lärmendes Kreischen"] = {
169590,
},
["Maraads Ankunft"] = {
169591,
},
["Garrison - Force Banter - Guard - Danger - Cone - [Stage 2 Wave 2 Killed] Breakers"] = {
169592,
},
["Glitschig"] = {
169593,
169598,
239420,
338760,
404573,
424269,
1254907,
1266464,
},
["Garrison - Force Banter - Guard - Danger - Cone - [Stage 2 Wave 1 Killed] Primals"] = {
169594,
},
["Schlüpfriger Schleim"] = {
169595,
169597,
450130,
},
["Maraadbegegnung"] = {
169600,
169646,
},
["Züchtigen"] = {
169601,
302477,
316612,
322554,
322567,
418297,
},
["Dragoner"] = {
169605,
},
["Silberdollarclub"] = {
169606,
},
["Meisterspäher"] = {
169607,
},
["Schnelle Genesung"] = {
169608,
169647,
},
["Schlingranke"] = {
169610,
169611,
169617,
},
["Überlebender"] = {
169612,
1306651,
},
["Teilnehmer"] = {
169616,
177374,
178854,
178856,
178857,
178858,
},
["Finales Tor der Horde"] = {
169620,
},
["Garrison - Attack - Primal - Spawn Plant - Trigger Thornbloom"] = {
169624,
},
["Play DP Scene"] = {
169627,
},
["König der Anhöhe"] = {
169633,
},
["Garrison - Attack - Victory - No Buildings Damaged"] = {
169636,
},
["Garrison - Attack - Victory - No Buildings Damaged - Primals"] = {
169637,
},
["Garrison - Attack - Victory - No Buildings Damaged - Breakers"] = {
169638,
},
["Garrison - Attack - Victory - No Buildings Damaged - Thunderlords"] = {
169639,
},
["Garrison - Attack - Victory - No Buildings Damaged - Shadowmoon"] = {
169640,
},
["Garrison - Attack - Victory - No Buildings Damaged - Iron Horde"] = {
169641,
},
["Garrison - Attack - Victory - No Buildings Damaged - Ogre"] = {
169642,
},
["Garrison - Attack - Victory - No Buildings Damaged - Shadow Council"] = {
169644,
},
["Garrison - Attack - Primal - Spawn Plant - Trigger Thornbloom (Self)"] = {
169645,
},
["Garrison - Attack - Victory - Ecology Primals"] = {
169648,
},
["Garrison - Attack - Victory - Ecology Breakers"] = {
169649,
},
["Reitet"] = {
169650,
227584,
},
["Garrison - Attack - Victory - Ecology Thunderlords"] = {
169651,
},
["Garrison - Attack - Victory - Ecology Shadowmoon"] = {
169652,
},
["Garrison - Attack - Victory - Ecology Iron Horde"] = {
169653,
},
["Betti Bummbatz"] = {
169654,
},
["Garrison - Attack - Victory - Ecology Ogre"] = {
169655,
},
["Garrison - Attack - Victory - Ecology Shadow Council"] = {
169656,
},
["Giftige Klauen"] = {
169657,
169658,
172734,
177141,
},
["Anhänger: Phylarch der Immergrüne"] = {
169659,
169661,
169663,
169664,
},
["Garrosh-Intro - Horde"] = {
169660,
},
["Reverse Cast Ride Yrel"] = {
169662,
},
["Mikroverteidiger der Draenei"] = {
169666,
},
["Fel Lava Pillar Cosmetic"] = {
169682,
181298,
195751,
208435,
},
["Chakram werfen"] = {
169687,
169689,
169690,
},
["Schildmeisterschaft"] = {
169688,
184927,
},
["Brennende Macht"] = {
169691,
169698,
169700,
},
["Elekkschmorbraten"] = {
169692,
},
["Geschmolzenes Kernhündchen"] = {
169695,
},
["Mariniertes Elekksteak"] = {
169697,
},
["Gewürztes Elekkrippensteak"] = {
169701,
},
["Mengenskalierungsaura von Süderstade"] = {
169704,
},
["Launisch"] = {
169710,
372849,
469903,
1235802,
},
["Phylarchentarnung"] = {
169713,
},
["Angreifende Dornflora"] = {
169715,
},
["Cosmetic: Dummy Aura - See Thrall Static 002"] = {
169717,
},
["KOPFSTÖSSE!"] = {
169720,
169721,
},
["Vulkanische Explosion"] = {
169722,
},
["Vulkanischer Boden"] = {
169723,
169724,
397505,
},
["Lavaeruptionssalve"] = {
169725,
},
["Summon - Thrall (Running deeper into Blasted Lands)"] = {
169726,
},
["Trigger Multi Spell - Breadcrumb (Deeper into the Blasted Lands)"] = {
169727,
},
["Ursprüngliche erschaffen"] = {
169728,
},
["Ausgehöhlter Splitter des Berges"] = {
169729,
},
["Cosmetic: Dummy Aura - See Maraad Static 002"] = {
169735,
},
["Summon - Maraad (Running deeper into Blasted Lands)"] = {
169738,
},
["Trigger Multi Spell - Breadcrumb (Deeper into the Blasted Lands) (Maraad)"] = {
169739,
},
["Spore unter Kontrolle"] = {
169743,
},
["Khadgar beschwören - Wahrsagerspiel"] = {
169745,
},
["Sporenverseuchung"] = {
169747,
169828,
169829,
},
["Deema beschwören"] = {
169748,
},
["Solarkanalisierung"] = {
169751,
170594,
},
["Rechtschaffener Griff"] = {
169754,
},
["Anvisiert für Eliminierung"] = {
169759,
},
["Vorratstruhe der Allianz öffnen"] = {
169760,
},
["Vorratstruhe der Horde öffnen"] = {
169761,
178292,
},
["Teleport: Eisendocks"] = {
169763,
},
["Teleport: Auchindoun"] = {
169764,
},
["Teleport: Himmelsnadel"] = {
169765,
},
["Teleport: Grimmgleisdepot"] = {
169766,
},
["Teleport: Überwucherter Außenposten"] = {
169767,
},
["Teleport: Schattenmondgrabstätte"] = {
169768,
396131,
},
["Teleport: Obere Schwarzfelsspitze"] = {
169769,
},
["Teleport: Hochfels"] = {
169770,
},
["Teleport: Schwarzfelsgießerei"] = {
169771,
},
["Teleport entfernen"] = {
169772,
169773,
169977,
169978,
288948,
369233,
369234,
369235,
},
["D'kaans Tarnung"] = {
169774,
},
["Cosmetic - HoldBow and Shoot B"] = {
169777,
},
["Cosmetic - Shoot Arrow"] = {
169778,
169782,
169913,
},
["Beinhieb"] = {
169779,
},
["Cosmetic - HoldBow and Shoot C"] = {
169780,
},
["Cosmetic - HoldBow and Shoot A"] = {
169781,
},
["Heimtückisches Schlitzen"] = {
169783,
306694,
306695,
306697,
1232216,
},
["Gruppe"] = {
169785,
247167,
},
["Größte Bedrohung angreifen"] = {
169791,
},
["Die Prüfung der Champions: Abbrechen"] = {
169794,
},
["Teleport zum Einholen"] = {
169795,
},
["Teufelsriss"] = {
169797,
169798,
180243,
184556,
184560,
184564,
186382,
190694,
197542,
197573,
197574,
197589,
197765,
197776,
200465,
200586,
200587,
203186,
203189,
203202,
203217,
203661,
205131,
212269,
215092,
217459,
217463,
217464,
217466,
217494,
217497,
217499,
218885,
218960,
219061,
219269,
223637,
224907,
241664,
241665,
241666,
241667,
241668,
241669,
241676,
243382,
249262,
249265,
249266,
251203,
},
["Teleport unter Aufzug"] = {
169799,
169800,
},
["Abnehmende Kontrolle"] = {
169801,
},
["Skalierung 300%"] = {
169802,
},
["Bild auf das Ziel kopieren"] = {
169817,
},
["Spore Image Spawn Spell"] = {
169818,
169819,
169820,
169821,
169822,
},
["Sporen freisetzen"] = {
169834,
169835,
169836,
169837,
169838,
208939,
208940,
},
["Teufelslavaeruption"] = {
169846,
},
["Kälteeinbruch"] = {
169847,
169848,
169850,
235219,
269771,
321699,
358894,
358897,
358898,
358899,
},
["Habseligkeiten zurückholen"] = {
169853,
},
["Sporeninfektion"] = {
169854,
1280873,
1280874,
1280877,
},
["Besitztum der Sha'tar"] = {
169855,
175616,
},
["Schwebende Sporen"] = {
169856,
169877,
},
["Dr. Hadley Ricard beschwören"] = {
169857,
},
["Schotlinge beschwören - 0"] = {
169864,
},
["Transformationskrankheit"] = {
169869,
},
["Dunkle Leerenaura"] = {
169870,
},
["Eigenleerenexplosion"] = {
169871,
},
["Quaki beschwören"] = {
169875,
},
["Cosmetic Void Omni"] = {
169882,
},
["Sporenabbild beschwören"] = {
169884,
},
["Sporenevolution"] = {
169885,
169886,
169887,
169888,
169889,
169890,
169891,
},
["Allsehendes Auge"] = {
169902,
185295,
},
["Vernichtungsbarrikade der Allianz"] = {
169904,
},
["Vernichtungsbarrikade von Garroshs Allianz"] = {
169907,
},
["Vernichtungsturm A der Allianz"] = {
169908,
},
["Vernichtungsturm B der Allianz"] = {
169909,
},
["Vernichtungsturm D der Allianz"] = {
169910,
},
["Demolisher Volley Alliance Cosmetic"] = {
169911,
169912,
},
["Wir werden Euch beschützen! Allianz"] = {
169914,
},
["Teufelsschmettern"] = {
169917,
169918,
169919,
171236,
171237,
171238,
218620,
241189,
254306,
},
["Finales Tor der Allianz"] = {
169921,
},
["Garrosh-Intro - Allianz"] = {
169922,
},
["Schmiedekunst von Draenor"] = {
169923,
263009,
264444,
264445,
},
["Schneiderei von Draenor"] = {
169924,
264626,
264627,
},
["Lederverarbeitung von Draenor"] = {
169925,
264588,
264589,
},
["Juwelierskunst von Draenor"] = {
169926,
264544,
264545,
},
["Fleisch halten"] = {
169927,
253985,
},
["Interaktionsradius aufheben - 10 Meter"] = {
169928,
},
["Schwerfälliger Schwinger"] = {
169929,
169930,
170456,
277482,
},
["Tectussplitter erschaffen"] = {
169931,
},
["Allianz neu formieren"] = {
169934,
},
["Mutierter Verteidiger"] = {
169935,
},
["Oru'kais Stab"] = {
169936,
169944,
},
["Yrel betäuben"] = {
169937,
},
["Ping Alliance Heroes"] = {
169938,
},
["Ping Yrel Finale"] = {
169939,
},
["Cleanup Phases"] = {
169940,
},
["Ping Yrel"] = {
169941,
},
["Teufelsfluss"] = {
169943,
},
["Pilzvergrößerung"] = {
169945,
},
["Garrison - Attack - Ambient Light - Primals"] = {
169948,
},
["Highmaul Raid - Earth Fury - Spawn Dust Cloud"] = {
169949,
},
["Scene: Exterminator Lemmy Runs Off"] = {
169950,
},
["Penny beschwören"] = {
169953,
172890,
},
["Holding Quill"] = {
169954,
},
["Fungusgehirn beschwören"] = {
169955,
},
["Anchorite's Rise Kill Credit"] = {
169956,
169957,
169959,
169960,
169961,
},
["Munition der Eisernen Horde"] = {
169964,
},
["Sporenkapsel zerstört"] = {
169965,
},
["Temporal Draw"] = {
169970,
},
["Anvisieren mit Zeitzaubern unterbinden"] = {
169973,
},
["Maulwurfmaschine betreten"] = {
169974,
169975,
169983,
170105,
170110,
176639,
176641,
279750,
280906,
280907,
280908,
280909,
280910,
280911,
280912,
280913,
280914,
280915,
280916,
280917,
280918,
280919,
280920,
280921,
280922,
280923,
280924,
281049,
281586,
281698,
288150,
398460,
438396,
438397,
438398,
438399,
438400,
438401,
438402,
438403,
438404,
438405,
438406,
470848,
470850,
1281026,
},
["Macht der Allianz"] = {
169976,
},
["Allianzwachen beschwören"] = {
169979,
169980,
169982,
169984,
169985,
169986,
169988,
},
["Anhänger: Admiral Taylor"] = {
169987,
169991,
},
["Anwendung von Zeitzaubern unterbinden"] = {
169990,
},
["Oru'kais Zeitanomalie"] = {
169996,
},
["Garrison - Attack - Primals - Mutated Defender Start"] = {
169999,
},
["Cosmetic Ice Thrower"] = {
170002,
},
["Lok'lub beschwören"] = {
170004,
170005,
170006,
},
["Cosmetic Frozen Wolves"] = {
170008,
},
["Gefangener"] = {
170010,
252803,
253048,
272512,
325639,
325699,
325704,
},
["Seelenkristall"] = {
170011,
171966,
},
["Frucht essen"] = {
170013,
1285000,
},
["Leuchtknollenpollen"] = {
170016,
170017,
170018,
170348,
170349,
},
["Gorgrond - Vine Obstacle - A - Force Cast on Vehicle"] = {
170026,
},
["Verwundeter"] = {
170027,
},
["Duna beschwören"] = {
170031,
},
["Goldlöwenblüte"] = {
170033,
170043,
170075,
},
["Phylarchenflucht"] = {
170034,
},
["Strahl der Blutritualkugel"] = {
170044,
187398,
},
["Garrison - Attack - Primals - Mutated Defender Dies"] = {
170045,
},
["TEST Logging (NEW VISUAL)"] = {
170048,
},
["Azuka"] = {
170050,
170056,
},
["Glirin beschwören"] = {
170051,
172892,
},
["Dynamitsequenz"] = {
170055,
},
["Horde 01 Currency Turn-in Everything"] = {
170057,
},
["Interaktionsradius aufheben - 7 Meter"] = {
170060,
},
["Flammenansturm"] = {
170061,
170063,
170067,
170068,
174873,
174874,
174875,
174876,
},
["Interaktionsradius aufheben - 6 Meter"] = {
170064,
},
["Interaktionsradius aufheben - 8 Meter"] = {
170065,
},
["Interaktionsradius aufheben - 9 Meter"] = {
170066,
},
["Runenkanalisierung"] = {
170070,
170071,
170072,
170073,
184862,
209164,
216329,
216473,
216475,
216849,
216850,
216851,
216852,
216856,
217911,
217913,
217914,
},
["Kerkerrune der Violetten Festung"] = {
170076,
},
["Stumpf beschwören"] = {
170079,
258413,
},
["Mannschaftsmitglied beschwören"] = {
170082,
},
["Feuerorchideenpollen"] = {
170083,
170084,
170085,
},
["Zeitgetestetes Wissen"] = {
170086,
},
["Statueneffekt"] = {
170087,
1280251,
},
["Durns Kette rechts"] = {
170088,
171392,
},
["General Trigger 5"] = {
170089,
258642,
321879,
},
["Force Summoner to Trigger Event"] = {
170090,
},
["Durns Kette geöffnet"] = {
170093,
},
["Kimzee beschwören"] = {
170096,
},
["Schmuggelaktion!"] = {
170097,
170108,
},
["Hotrod beschwören"] = {
170100,
},
["Kimzeeübergang"] = {
170101,
},
["Oru'kais Szepter"] = {
170103,
170106,
},
["Oru'kais Frostanomalie"] = {
170104,
},
["Durns Kette links"] = {
170112,
},
["Screen Effect Test - For Tina"] = {
170113,
},
["Brennender Pfad"] = {
170114,
170118,
170772,
},
["Invisible Targetting Aura"] = {
170115,
},
["Durn zermalmt Orcs"] = {
170130,
},
["Draenische Birne"] = {
170131,
},
["LOD 1 durchsetzen"] = {
170133,
},
["LOD 2 durchsetzen"] = {
170134,
},
["Edelsteinstaub"] = {
170140,
},
["Duna Tracking Aura"] = {
170142,
},
["Eisblock einberechnen"] = {
170144,
},
["Schattenklingenöl"] = {
170145,
},
["Generic - Scale NPC by -50%"] = {
170147,
},
["Anwendung von Frostzaubern unterbinden"] = {
170149,
},
["Felsbrockenbrecheranimation"] = {
170151,
172371,
},
["Schattenklingenstoß"] = {
170152,
},
["Lavageschleimt"] = {
170153,
},
["Durn bewegungsunfähig machen"] = {
170154,
},
["Eiskanalisierung"] = {
170157,
},
["Leerenwölfe füttern"] = {
170158,
170168,
},
["Lecken"] = {
170159,
256350,
259235,
411409,
444946,
},
["Duna kehrt zum Vater zurück"] = {
170160,
},
["Spore Colony Cosmetic"] = {
170165,
170166,
170172,
},
["Despawn Duna"] = {
170167,
},
["Versteinertes Urtum"] = {
170169,
},
["Bereit zum Schreddern"] = {
170174,
},
["Garrison - Force Banter - Guard - Danger - Cone - [Stage 3 Intro] Primals"] = {
170179,
},
["Kaltwetterexpertise"] = {
170184,
},
["Deadly Aim Driver"] = {
170186,
},
["Verwundender Wirbel"] = {
170196,
217235,
251936,
256476,
260025,
273622,
275011,
1223077,
},
["Schreinnähe"] = {
170198,
},
["Handelsabkommen"] = {
170200,
},
["Grimmiger Stoß"] = {
170201,
},
["Oru'kais Frostaura"] = {
170203,
},
["Oru'kais Frostblitz"] = {
170209,
},
["Schattensicht abbrechen"] = {
170210,
},
["Oru'kais Arkanblitz"] = {
170212,
},
["Oru'kais Zeitaura"] = {
170213,
},
["Schattenimplosion"] = {
170215,
},
["Holzfällerauflösung"] = {
170217,
},
["Ausbreitende Finsternis"] = {
170218,
170220,
170415,
170420,
},
["Khadgar erholt sich"] = {
170219,
},
["Elementarfragment"] = {
170221,
},
["Frostig"] = {
170225,
170293,
375967,
375969,
375970,
},
["Legenden von Azeroth abspielen"] = {
170229,
},
["Garrison - Attack - Gronnling Intro Sound"] = {
170231,
},
["Die Brennende Legion abspielen"] = {
170232,
},
["Zorn des Lichkönigs abspielen"] = {
170233,
},
["Das Weltenbeben abspielen"] = {
170234,
},
["Das Herz Pandarias abspielen"] = {
170257,
},
["Welten unter Belagerung abspielen"] = {
170264,
},
["Sturmwind abspielen"] = {
170265,
},
["Auf hoher See abspielen"] = {
170266,
},
["Hogs"] = {
170267,
},
["Hassfunken junior"] = {
170268,
},
["Netherbrut, Brut der Netherbrut"] = {
170269,
},
["Ikky"] = {
170270,
177399,
},
["Firmamentfeuer"] = {
170271,
},
["Panikpusteblume"] = {
170272,
},
["Hydraling"] = {
170273,
},
["Frostwolfgeisterwelpe"] = {
170274,
},
["Auge des Beobachters"] = {
170275,
212580,
234155,
},
["Seele der Schmiede"] = {
170276,
177169,
},
["Sohn von Sethe"] = {
170277,
},
["Demidosdiener"] = {
170278,
},
["Pfützenschreck"] = {
170279,
},
["Erzfresser"] = {
170280,
},
["Frostwolfwelpe"] = {
170281,
},
["Steinzermalmer"] = {
170282,
},
["Versteckhüterküken"] = {
170283,
},
["Zwergkuh (G4BC)"] = {
170284,
},
["Obstjäger"] = {
170285,
},
["Knochenwespe"] = {
170286,
},
["Albinoflusskalb"] = {
170287,
},
["Mechanischer Skorpid"] = {
170288,
176732,
},
["Sturmschwinge"] = {
170289,
260880,
260908,
260989,
393592,
393595,
393596,
393598,
},
["Zwergkuh (BSG)"] = {
170290,
},
["Feuerflügel"] = {
170291,
},
["Himmel-Bo"] = {
170292,
},
["Garrison - Attack - Gronnling Intro Sound 0"] = {
170294,
},
["Versetzt"] = {
170295,
170298,
},
["Donnerkiste erstellen"] = {
170296,
},
["Doppelstampfer"] = {
170299,
},
["Stumpfstampfer"] = {
170300,
},
["Stampfstumpf"] = {
170302,
},
["Void Phase Screen Effect"] = {
170304,
},
["Greisholz der Versteinerte"] = {
170309,
},
["Munition"] = {
170310,
},
["Unterhaltung mit Yrel"] = {
170315,
},
["Grommash gesehen"] = {
170316,
},
["Beschleunigter Verfall"] = {
170319,
},
["Infection Cure Dummy"] = {
170321,
},
["+5 Munition!"] = {
170323,
172874,
},
["+15 Munition!"] = {
170324,
},
["Sichelwirbel"] = {
170325,
},
["Horde 02 Currency Turn-in Everything"] = {
170326,
265113,
},
["Horde 03 Currency Turn-in Everything"] = {
170327,
},
["Horde 04 Currency Turn-in Everything"] = {
170328,
},
["Gorgrond - Mill Treasure Barrier - A - Riding Shredder Check"] = {
170329,
},
["Alliance 01 Currency Turn-in Everything"] = {
170330,
},
["Alliance 02 Currency Turn-in Everything"] = {
170331,
},
["Alliance 03 Currency Turn-in Everything"] = {
170332,
},
["Alliance 04 Currency Turn-in Everything"] = {
170333,
},
["Gorgrond - Mill Treasure Barrier - B2 - Summon Quickie Shredder"] = {
170334,
},
["Fledermaushalsband"] = {
170335,
},
["Loruk beschwören (Gorgrond)"] = {
170338,
},
["Autuk beschwören (Nagrand)"] = {
170339,
},
["Hanuk beschwören (Spitzen)"] = {
170340,
},
["Kurkuk beschwören (Schattenmondtal)"] = {
170341,
},
["Alliance 00 Currency Turn-in Everything"] = {
170342,
},
["Horde 00 Currency Turn-in Everything"] = {
170343,
},
["Maske des Lachenden Schädels"] = {
170345,
},
["Beutehammer"] = {
170346,
},
["Kernhund"] = {
170347,
},
["Verzehrendes Nichts"] = {
170353,
},
["Gorenbeschützer beschwören"] = {
170356,
185498,
185776,
},
["Heftiger Wurf"] = {
170367,
},
["Femur der Unwahrscheinlichkeit"] = {
170368,
},
["Irdene Wut"] = {
170374,
170377,
170379,
391632,
451837,
},
["Chakrams führen"] = {
170378,
},
["[DND]Raise Alchemy Skill"] = {
170380,
},
["Rakthoth beschwören"] = {
170382,
},
["Aufstieg der Flora"] = {
170383,
},
["Erzwingen: Erzbeschützer beschwören"] = {
170384,
},
["Teleporter lädt auf..."] = {
170385,
},
["Engineering TP Aura - Quest Completed - TP Activated"] = {
170386,
},
["Jungvogel: Abschlussereignis"] = {
170387,
},
["Dornenspucker des Laubschattentals beschwören"] = {
170388,
},
["Spucker des Laubschattentals beschwören"] = {
170391,
},
["Seelentrichter"] = {
170394,
170396,
175688,
175690,
175691,
},
["Sorkas Beute"] = {
170395,
},
["Schnelle Anpassung"] = {
170397,
182073,
},
["Kowalskis Spieluhr"] = {
170398,
170410,
},
["Diamonds Are Forever Quest Credit"] = {
170399,
},
["Rankenzug"] = {
170400,
170404,
},
["Seelenfessel"] = {
170402,
321005,
321006,
321010,
321952,
},
["Ashranheiltrank"] = {
170403,
},
["Maraks Blutgier"] = {
170405,
},
["Persönlicher Raketenkurier"] = {
170406,
},
["Item - Mage T17 Frost 4P Proc Driver"] = {
170408,
},
["Sporenhauch"] = {
170411,
},
["Kapselexplosion"] = {
170412,
},
["Besudeltes Totem"] = {
170414,
170416,
170417,
170426,
174845,
},
["Heimtückischer Schlitzer"] = {
170418,
},
["Unterhaltung mit Durotan"] = {
170419,
},
["Spore abgedeckt"] = {
170421,
},
["Verkleidung eines Astsassinen"] = {
170425,
},
["Ogerstiefel"] = {
170433,
170450,
},
["Oru'kais Frost"] = {
170434,
},
["Losschneiden"] = {
170436,
},
["Glitzernder Splitter herstellen"] = {
170440,
},
["Arkonitpylon"] = {
170441,
},
["Temporalen Kristall herstellen"] = {
170443,
},
["Rauchring"] = {
170445,
172847,
419731,
419829,
},
["Grünling rekrutieren"] = {
170451,
},
["LeBlancs Aufzeichnungsgerät"] = {
170453,
178408,
},
["Arkonit zerschlagen"] = {
170454,
},
["Taladorbaumillusion"] = {
170455,
},
["Arkonitkristall"] = {
170461,
170462,
},
["Purpurschlitzer"] = {
170465,
190133,
},
["Gerechtigkeit für Thrall: Trefferpfeil des Kriegshymnenklans beschwören"] = {
170467,
},
["Spektralschlitzer"] = {
170468,
189288,
1255570,
1255577,
1262577,
},
["Elementarrunen kombinieren"] = {
170470,
},
["Gerechtigkeit für Thrall: Trefferpfeil des Kriegshymnenklans 01"] = {
170471,
},
["Sichtschutzeffekt des Elixiers der Schatten"] = {
170472,
},
["Gerechtigkeit für Thrall: Trefferpfeil des Kriegshymnenklans 02"] = {
170473,
},
["Garrison - Attack - Damage Building"] = {
170476,
},
["Entropischer Wirbel"] = {
170480,
312831,
312832,
312836,
},
["Und Gerechtigkeit für Thrall: Verfehlter Pfeil des Kriegshymnenklans"] = {
170492,
},
["Ehrensache"] = {
170493,
},
["Fläschchen der Eroberung"] = {
170494,
},
["Flinke Reitgerte"] = {
170495,
},
["Granatenhagel"] = {
170496,
170497,
170498,
},
["Alexi Barov beschwören"] = {
170502,
},
["Weldon Barov beschwören"] = {
170503,
},
["Sprungspore"] = {
170504,
170507,
170508,
170510,
342069,
},
["Garnison: Haustiermenagerie"] = {
170506,
},
["Gerechtigkeit für Thrall: Verfehlten Pfeil des Kriegshymnenklans beschwören"] = {
170513,
},
["Giftiger Dunst"] = {
170515,
170519,
342109,
342110,
},
["Barov Dummy Visual"] = {
170516,
},
["Klapprige Röntgenbrille"] = {
170522,
},
["Wilde Windzorngeistesverbindung"] = {
170523,
},
["Röntgenblick"] = {
170524,
170525,
177609,
},
["Kill Credit - Grom'kar Dispatch"] = {
170527,
},
["N.U.K.U.L.A.R.-Explosion"] = {
170529,
466892,
466957,
},
["Wirbelnder Ashranheiltrank"] = {
170530,
},
["Kräuterbeschützer des Frostwurz beschwören"] = {
170531,
},
["Ashranheldenmut"] = {
170532,
170535,
170536,
170537,
170538,
},
["Chat eröffnen"] = {
170533,
},
["Fehlgeschlagene Kreatur 95"] = {
170534,
},
["Kräuterbeschützer des Feuerwurz beschwören"] = {
170539,
},
["Erzwingen: Kräuterbeschützer des Feuerwurz beschwören"] = {
170540,
},
["Kräuterbeschützer der Sternenblumen beschwören"] = {
170541,
},
["Erzwingen: Kräuterbeschützer der Sternenblumen beschwören"] = {
170542,
},
["Kräuterbeschützer der Taladororchideen beschwören"] = {
170543,
},
["Erzwingen: Kräuterbeschützer der Taladororchideen beschwören"] = {
170544,
},
["Kräuterbeschützer der Gorgrondfliegenfallen beschwören"] = {
170545,
},
["Erzwingen: Kräuterbeschützer der Gorgrondfliegenfallen beschwören"] = {
170546,
},
["Kräuterbeschützer der Nagrandpfeilkelche beschwören"] = {
170547,
},
["Erzwingen: Kräuterbeschützer der Nagrandpfeilkelche beschwören"] = {
170548,
},
["Anhänger: Alexi Barov"] = {
170550,
},
["Anhänger: Weldon Barov"] = {
170551,
},
["Kupfer herstellen"] = {
170552,
},
["Krixels Wunderserum"] = {
170553,
170554,
},
["Pennys Leuchtpistole"] = {
170555,
},
["Fließende Schatten"] = {
170558,
},
["Seelenbatterie"] = {
170559,
170561,
170576,
},
["Trigger Creature Special 5 Sec"] = {
170560,
},
["Play Scene - Cosmetic Rylak"] = {
170562,
},
["Demi"] = {
170563,
170564,
},
["Ei treten"] = {
170568,
170570,
},
["Ei-ngeschmiert"] = {
170569,
},
["Frozen Runeblade Visual"] = {
170575,
},
["Felsruf"] = {
170577,
170603,
170606,
},
["Jagende Schatten"] = {
170578,
},
["Dunkle Barriere"] = {
170580,
365890,
445013,
472504,
472505,
},
["Tod vortäuschen (kein Fall)"] = {
170581,
},
["Dust Explosion Self"] = {
170582,
},
["Play Penny Scene"] = {
170583,
},
["Klingenschub"] = {
170584,
},
["Mahlstrom"] = {
170585,
170586,
170587,
170588,
187828,
255832,
255834,
255837,
299785,
343725,
},
["S.O.S.-Leuchtfeuer"] = {
170591,
170593,
226748,
285052,
},
["Meisterhaltung"] = {
170595,
},
["Altauur beschwören"] = {
170600,
},
["Holzfäller rufen"] = {
170601,
},
["Kopfschlag"] = {
170602,
170604,
171042,
171043,
321881,
},
["Himmlischer Schlag"] = {
170607,
},
["Summon Khadgar - Garona Scene"] = {
170609,
},
["Alexi Barov und Bauern beschwören"] = {
170611,
},
["Meister der Peons/Holzfäller beschwören"] = {
170612,
},
["S.O.S. Flare Visual"] = {
170613,
170649,
},
["Haustierdeserteur"] = {
170616,
},
["Verschlingende Leere"] = {
170617,
171057,
177307,
276767,
306645,
450801,
1228179,
1228181,
1228182,
1228184,
1228194,
1231327,
1236689,
1236690,
1236991,
1245068,
1258585,
1258586,
1267104,
1267105,
1267111,
},
["Bösartiger Griff"] = {
170619,
235155,
1261149,
1261153,
1279659,
},
["Reduction in Force Area Trigger"] = {
170623,
},
["Garrison - Attack - Shadowmoon - Summoning Circle 1"] = {
170626,
},
["Ruhm der Donnerfürsten"] = {
170627,
},
["Ruhm des Schattenmondklans"] = {
170628,
},
["Ruhm des Schwarzfelsklans"] = {
170629,
},
["Ruhm des Kriegshymnenklans"] = {
170630,
},
["Ruhm des Frostwolfklans"] = {
170631,
},
["Kreischende Seelen"] = {
170633,
},
["0Garrison - Attack - Shadowmoon - Building Void Vortex"] = {
170634,
},
["Leichenschleifen"] = {
170638,
},
["Pennys Quests abgeschlossen"] = {
170641,
},
["Glirins Quests abgeschlossen"] = {
170642,
},
["Kopfjäger"] = {
170644,
170645,
212359,
411929,
411930,
},
["Generic - Small Cammera Shake on Cast (Players only - 150 yard radius)"] = {
170662,
},
["Water Toss"] = {
170668,
},
["Gorenbrut"] = {
170670,
170671,
172678,
},
["Äxte werfen"] = {
170673,
},
["Leerenkanal"] = {
170677,
207512,
207866,
207873,
244806,
274285,
313454,
448586,
},
["Kettensalve"] = {
170679,
170680,
},
["Gorgrond - Vine Obstacle - A - Riding Shredder Check"] = {
170688,
},
["Cosmetic - Earth Dustcloud State"] = {
170690,
},
["Play Anim Kit Mill Treasure Obstacle"] = {
170692,
},
["Kräuterlieferung erstellen"] = {
170693,
178655,
},
["Minenlieferung erstellen"] = {
170696,
178656,
},
["Taladitkristall"] = {
170700,
170832,
},
["Taladitrekristallisierer"] = {
170701,
173016,
178351,
178381,
178382,
178383,
},
["Taladitverstärker"] = {
170702,
},
["Großer Taladitverstärker"] = {
170703,
},
["Leuchtendes Eisenband"] = {
170704,
},
["Bewegliches Eisenband"] = {
170705,
},
["Flüsterndes Eisenband"] = {
170706,
},
["Leuchtender Eisenhalsreif"] = {
170707,
},
["Beweglicher Eisenhalsreif"] = {
170708,
},
["Flüsternder Eisenhalsreif"] = {
170709,
},
["Leuchtendes Schwarzfelsband"] = {
170710,
},
["Bewegliches Schwarzfelsband"] = {
170711,
},
["Flüsterndes Schwarzfelsband"] = {
170712,
},
["Leuchtender Taladitring"] = {
170713,
},
["Beweglicher Taladitring"] = {
170714,
},
["Flüsternder Taladitring"] = {
170715,
},
["Leuchtender Taladitanhänger"] = {
170716,
},
["Beweglicher Taladitanhänger"] = {
170717,
},
["Flüsternder Taladitanhänger"] = {
170718,
},
["Kritischer Taladit"] = {
170719,
},
["Tempotaladit"] = {
170720,
170722,
},
["Meisterschaftstaladit"] = {
170721,
},
["Vielseitigkeitstaladit"] = {
170723,
},
["Ausdauertaladit"] = {
170724,
},
["Großer kritischer Taladit"] = {
170725,
},
["Großer Tempotaladit"] = {
170726,
170728,
},
["Großer Meisterschaftstaladit"] = {
170727,
},
["Großer Vielseitigkeitstaladit"] = {
170729,
},
["Großer Ausdauertaladit"] = {
170730,
},
["Upgrades"] = {
170733,
},
["Bombenbots aktivieren"] = {
170736,
170737,
170739,
},
["Bombenbot aktivieren"] = {
170745,
},
["Dunkle Entropie"] = {
170746,
170747,
170748,
170749,
},
["Einhüllende Leere"] = {
170752,
339971,
405933,
405934,
1246230,
},
["Endemische Schatten"] = {
170753,
170754,
170765,
170766,
},
["Magmakrabblertarnung"] = {
170755,
},
["Tierausbilder"] = {
170758,
},
["Goren Egg Trigger"] = {
170760,
},
["Nekrose"] = {
170761,
207346,
216974,
337982,
338085,
360618,
},
["Nekrotischer Biss"] = {
170762,
172720,
172723,
},
["Gespräch beginnen"] = {
170763,
170787,
171090,
171122,
175775,
175776,
177682,
177683,
177685,
177700,
195073,
195085,
201962,
201964,
201966,
201968,
201969,
201970,
201974,
201975,
201978,
201985,
222500,
222525,
234102,
234307,
253292,
253293,
258729,
258769,
262222,
262258,
323934,
325198,
325199,
325200,
386447,
386455,
386456,
386457,
386459,
386461,
386463,
386464,
386465,
386466,
386467,
386468,
386469,
386470,
386471,
400876,
401035,
401149,
404237,
404345,
404346,
404347,
404348,
404349,
404350,
404351,
404352,
404353,
404354,
404985,
404986,
404987,
404988,
410697,
410986,
413603,
413604,
413673,
413674,
415931,
415937,
415959,
416027,
418302,
418304,
418307,
418310,
428686,
429511,
429795,
429813,
448901,
448902,
448905,
448907,
448908,
448911,
448913,
448916,
448982,
448985,
448989,
449780,
449781,
449782,
449783,
449784,
449785,
452907,
452937,
452939,
452998,
453025,
453832,
453833,
453834,
453835,
458261,
1219014,
1244028,
},
["Abandon Quest - Dirty Rats (Darktide Roost)"] = {
170768,
},
["Fläschchen trinken"] = {
170770,
},
["Swarmleaf Visual"] = {
170771,
},
["Kalle die Qualle"] = {
170774,
},
["Destillierte Essenz"] = {
170776,
},
["Symbol der Leere"] = {
170781,
170782,
170783,
170813,
170854,
},
["Lösender Beschuss"] = {
170786,
},
["Ring der gebrochenen Versprechen"] = {
170788,
},
["Shadowbark Visual"] = {
170789,
},
["Teleport ins Schattenmondtal"] = {
170790,
},
["Heal Injured Target"] = {
170791,
},
["Essenzkopie"] = {
170793,
170795,
170797,
},
["Item - Monk WoD PvP Mistweaver 2P Bonus"] = {
170799,
},
["Abandon Quest Rylak Rescue (Darktide Roost)"] = {
170805,
},
["Chi-Jis Obhut"] = {
170808,
},
["Ausgestoßenen Arakkoa befreien"] = {
170810,
},
["Seuchenpfütze"] = {
170811,
170812,
170867,
170868,
},
["Bannerträger der Eisernen Horde"] = {
170814,
},
["Ringe beschwören"] = {
170815,
170817,
203742,
420498,
},
["Schlitzer in der Nähe"] = {
170816,
},
["Wind"] = {
170818,
219113,
220515,
250683,
316460,
385446,
1300930,
},
["Leerensturm"] = {
170821,
170826,
1225336,
1226380,
1227729,
1259263,
1259408,
1263532,
1263767,
1265030,
},
["Dummy Aura - Hide Rylak - Quest \"A Good Death\""] = {
170822,
},
["Lodernder Ring"] = {
170823,
},
["Cancel Dummy Aura - Dummy Aura - Hide Rylak - Quest \"A Good Death\""] = {
170829,
},
["Zorkras Paranoia"] = {
170830,
},
["Atem von Talador"] = {
170833,
},
["Magmakrabblerillusion"] = {
170839,
},
["Push Action Set to Self"] = {
170841,
},
["Dehydriert"] = {
170842,
},
["Ausgedörrt"] = {
170843,
},
["Item - Druid WoD PvP Feral 2P Bonus"] = {
170848,
},
["Eifersüchtiger Kuss"] = {
170852,
},
["Item - Druid WoD PvP Restoration 2P Bonus"] = {
170853,
},
["Item - Paladin WoD PvP Holy 2P Bonus"] = {
170860,
},
["Dessicus' Tod"] = {
170861,
},
["Gewinnzauber 10 Ringe"] = {
170862,
},
["Gewinnzauber 25 Ringe"] = {
170863,
},
["Gewinnzauber 50 Ringe"] = {
170864,
},
["Adrian Throw Boulder Test Copy"] = {
170865,
},
["Lodernde Schwingen"] = {
170869,
},
["Chaotisches Gewächs"] = {
170871,
170998,
170999,
171000,
171002,
171005,
171006,
},
["Aquatische Eruption"] = {
170872,
},
["Fauliger Blitz"] = {
170873,
366710,
428889,
},
["Flammenwalze"] = {
170875,
170876,
},
["Item - Rogue WoD PvP Subtlety 4P Bonus"] = {
170877,
},
["Leerenatem"] = {
170878,
215797,
215798,
401448,
401449,
407823,
1231468,
1231470,
1241864,
1241880,
1242353,
1242376,
1242814,
1242816,
1242819,
1242820,
1242821,
1243775,
1243850,
1243853,
1256762,
1256855,
1257607,
1257629,
1259921,
1259923,
1283430,
1286266,
},
["Schattenverschiebung"] = {
170879,
250000,
308575,
334973,
334975,
335269,
},
["Kaltblütigkeit"] = {
170882,
182304,
213981,
213983,
316449,
456330,
1264297,
},
["Item - Rogue WoD PvP Assassination 4P Bonus"] = {
170883,
},
["Item - Hunter WoD PvP Marksmanship 4P Bonus"] = {
170884,
},
["+4 Angelfertigkeit"] = {
170885,
},
["Rooks Glücksangelschnur"] = {
170886,
},
["Seele hingeben"] = {
170887,
},
["Schreddermaul"] = {
170889,
170890,
170891,
},
["Zaubererstein der Ango'rosh"] = {
170895,
},
["Steinverstärkung"] = {
170896,
170897,
},
["2H Nahkampfschwinger"] = {
170899,
},
["Speis & Trank"] = {
170906,
192002,
195472,
225743,
251232,
257427,
257428,
272819,
279739,
297098,
308429,
308433,
318086,
327786,
340109,
360640,
369166,
396921,
452389,
455961,
458739,
460938,
462179,
1232065,
1269916,
1269917,
1284472,
1284501,
1286537,
1290927,
1290928,
1291849,
1291850,
1291851,
1291852,
1291853,
1291854,
1291855,
1291856,
1291857,
1291858,
1291859,
1291860,
1291940,
1291941,
1291942,
1291943,
1291944,
1291945,
1291946,
},
["Leckere Taladormahlzeit"] = {
170908,
},
["Flug vom Außenposten zur Werkstatt Quetschpfeif"] = {
170911,
170912,
},
["Death Cosmetic"] = {
170929,
276274,
},
["Death Cosmetic Buff"] = {
170930,
},
["Eingewickelt."] = {
170932,
246387,
},
["Erneuernder Glanz"] = {
170934,
171052,
171053,
171055,
},
["Taladorgift"] = {
170935,
170936,
},
["Saberonkatzenschlecker"] = {
170937,
},
["Khadgar beschwören (Tank)"] = {
170938,
},
["Chromie beschwören (heilt)"] = {
170939,
},
["Fight Master Aura - DPS"] = {
170940,
},
["Spawns aufräumen"] = {
170941,
},
["Runenstein umwerfen"] = {
170943,
171449,
},
["In Illusionsbildnis verwandeln"] = {
170944,
},
["Summon Raastok Transition"] = {
170945,
},
["Ruf des Zeitwandlers"] = {
170946,
},
["Animation der Beschwörung von Kairoz"] = {
170951,
},
["Schlitzer pingen"] = {
170959,
},
["Die Zeit ist unser Freund"] = {
170962,
},
["Gewandtheit"] = {
170965,
1264996,
1265728,
1265729,
1265730,
},
["Die Leere"] = {
170969,
361241,
361242,
361501,
361832,
361834,
400659,
},
["Die Herde"] = {
170970,
170976,
},
["Die Verzerrung"] = {
170971,
},
["Der Barbar"] = {
170972,
},
["Tauverderbnis"] = {
170973,
},
["Victory Cleanup"] = {
170977,
},
["Schallschläge"] = {
170983,
170984,
},
["Sethe"] = {
170985,
170986,
},
["Chromie beschwören (SPS)"] = {
170987,
},
["Khadgar beschwören (SPS)"] = {
170988,
},
["Fight Master Aura - HEALS"] = {
170989,
},
["Fight Master Aura - TANK"] = {
170990,
},
["Blut von Sethe"] = {
170991,
},
["Die Zeit heilt alle Wunden"] = {
170994,
171004,
},
["Ein Bruch in der Zeit"] = {
171001,
171003,
},
["General Trigger 6"] = {
171007,
179206,
179396,
259270,
},
["Force Summoner to Trigger Event 6"] = {
171008,
},
["Bösartiges Gewächs"] = {
171009,
171010,
274576,
274577,
274582,
274664,
322304,
1322739,
1322745,
1322788,
1323021,
1323041,
},
["Brennende Präsenz"] = {
171011,
171012,
417806,
418974,
418978,
418985,
423463,
1297064,
1297065,
1305901,
1305902,
},
["Belebendes Gewächs"] = {
171013,
171016,
},
["Zustand des kaputten Hotrod"] = {
171015,
},
["Erzmagierrüstung"] = {
171019,
},
["Fungusstoß"] = {
171020,
},
["Magie entflammen"] = {
171021,
},
["Mächtiges Brüllen"] = {
171022,
235748,
270628,
273074,
377347,
392435,
416868,
416870,
},
["Magie verbrennen"] = {
171023,
},
["Lauffeuer"] = {
171026,
171027,
171031,
240431,
253562,
260564,
260566,
260569,
260570,
270835,
271227,
273294,
288755,
288795,
288800,
288803,
375871,
375872,
375873,
375874,
375875,
377896,
380182,
381352,
383489,
383490,
383492,
383493,
389605,
389692,
398872,
412875,
412876,
412879,
414678,
414679,
414686,
414693,
414695,
420422,
421883,
422376,
426836,
429940,
430958,
432443,
432444,
432445,
432495,
433356,
1254828,
},
["Heftiger Netherschlag"] = {
171030,
},
["Flee Cleanup"] = {
171035,
},
["Eiserner Kriegsschrei"] = {
171036,
173042,
},
["Schwelender Ansturm"] = {
171037,
171038,
171040,
},
["Flächendeckender Beschuss"] = {
171039,
},
["Kettenschlag"] = {
171041,
173043,
},
["Update Phase Shift and Interactions"] = {
171048,
},
["Haustierkämpfe - Gesegneter Hammer"] = {
171050,
},
["Leerenimplosion"] = {
171059,
},
["Wachsende Hitze"] = {
171063,
311362,
311364,
357194,
371955,
},
["In Flammen!"] = {
171065,
405677,
1295869,
1323054,
},
["Aura des teuflischer Feuerbrands"] = {
171067,
171328,
},
["Entropischer Schild"] = {
171070,
},
["Schlangenfeuerwerk"] = {
171074,
171083,
171100,
171101,
},
["Entropischer Schild abbrechen"] = {
171075,
},
["Dampf machen"] = {
171078,
},
["Verbesserte Wiederbelebung von Kampfhaustieren"] = {
171081,
},
["Komprimierte Leere"] = {
171088,
171089,
171091,
},
["Clear"] = {
171097,
174178,
180956,
180971,
180972,
180973,
180974,
},
["Schwarzes Feuer"] = {
171103,
},
["Reverse Cast Copy Threat List to Target"] = {
171108,
233140,
},
["Item - Shaman WoD PvP Elemental 2P Bonus"] = {
171109,
},
["Feurige Hitze"] = {
171112,
},
["Garrison - Attack - Shadowmoon - Summon Circle Beam"] = {
171113,
174808,
},
["Liebesvogelküken"] = {
171118,
},
["Ogerfallengeräusch"] = {
171119,
},
["Angriffsaura hinzufügen"] = {
171120,
},
["Item - Shaman WoD PvP Enhancement 4P Bonus"] = {
171121,
},
["Item - Priest WoD PvP Discipline 2P Bonus"] = {
171124,
},
["Taxi Path to Gorgrond"] = {
171127,
},
["Unterhaltung mit Duna und Haephest"] = {
171128,
},
["Garrison - Attack - Shadowmoon - Summoning Circle Despawn (cosmetic)"] = {
171129,
},
["Gezackter Speer"] = {
171132,
},
["Elementarschweißer"] = {
171133,
},
["Garrison - Attack - Shadowmoon - Summoning Circle Spawn In"] = {
171137,
},
["Schattensperre"] = {
171138,
171139,
171140,
},
["Item - Priest WoD PvP Discipline 4P Bonus"] = {
171141,
},
["Item - Priest WoD PvP Holy4P Bonus"] = {
171142,
},
["Leerenhimmel"] = {
171143,
171144,
171145,
245196,
1296936,
},
["Item - Priest WoD PvP Shadow 2P Bonus"] = {
171146,
},
["Garrison - Attack - Shadowmoon - Void attacking Structure"] = {
171147,
},
["Garonas brennendes Teufelsgift"] = {
171149,
},
["Item - Priest WoD PvP Shadow 4P Bonus"] = {
171151,
},
["Item - Priest WoD PvP Holy 2P Bonus"] = {
171158,
},
["Zermalmende Ranken"] = {
171159,
},
["Weldon Barov und Bauern beschwören"] = {
171160,
},
["Heiliger Fokus"] = {
171162,
},
["Roter Holzschlitten"] = {
171164,
192060,
},
["Schwächende Inkandeszenz"] = {
171166,
171168,
},
["Item - Mage WoD PvP Fire 4P Bonus"] = {
171169,
},
["Feuerteufel"] = {
171170,
205026,
378963,
425153,
},
["Brennende Glut"] = {
171171,
171174,
171177,
171179,
171181,
250128,
250691,
264365,
346135,
347798,
374855,
377469,
377473,
377477,
377519,
377531,
387028,
387036,
397376,
456312,
1243630,
1243631,
1243632,
1243633,
1243634,
},
["Giftgegenmittel"] = {
171173,
},
["Mopsige Feuerfreuden"] = {
171182,
171184,
},
["Garrison - Attack - Shadowmoon - Summoning Circle Controller"] = {
171188,
},
["Garrison - Attack - Shadowmoon - Summon Circle - Despawn Nearby Nodes"] = {
171190,
},
["Toxis Schleimschimmel zerquetscht"] = {
171191,
},
["Anhängerin: Seelenbinderin Tuulani"] = {
171192,
},
["Absolutes Inferno"] = {
171194,
171196,
},
["Engineering TP Aura - Flavor - Player Left Elodor"] = {
171195,
},
["Heimtückischer Fluch"] = {
171197,
171486,
171488,
},
["Lodernde Glut"] = {
171200,
},
["Anhängerin: Aeda Morgenglanz"] = {
171202,
},
["Garrison - Attack - Shadowmoon - Summoning Circle Spawn Aura"] = {
171203,
},
["Kiste laden"] = {
171209,
},
["Anhängerin: Beschützerin Illona"] = {
171221,
},
["Mystisches Frühlingsbouquet"] = {
171222,
},
["Portaleffekt: Zerschmetterte Klippe, Horde"] = {
171229,
},
["Summon Kenos - Mid Point Cosmetics"] = {
171230,
},
["Schriftrolle des Geschichtenerzählens"] = {
171234,
},
["Garrison - Shadowmoon - Spawn Skeleton 1"] = {
171235,
},
["[DND] Embedded Gold Icon"] = {
171242,
},
["Anhänger: Ahm"] = {
171244,
},
["Schriftrolle der Unsichtbarkeit"] = {
171245,
255878,
},
["Schriftrolle des Stadtportals"] = {
171247,
259731,
270819,
278212,
299697,
299699,
302809,
302810,
1263901,
},
["Portaleffekt: Zerschmetterter Brückenkopf, Allianz"] = {
171248,
},
["Rolle des Schutzes"] = {
171249,
},
["Schriftrolle der Geschwindigkeit"] = {
171250,
},
["Garrison - Attack - Shadowmoon - Summon Building Damaged Tracker"] = {
171251,
},
["Launch Daily Max-Level Choice"] = {
171252,
172141,
},
["Garnisonsruhestein"] = {
171253,
},
["Tracking Quest - Frostfire Bloodmaul Compound"] = {
171254,
171312,
},
["Tracking Quest - Shadowmoon Darktide Roost"] = {
171255,
171318,
},
["Launch Choice: Frostfire Bloodmaul vs. Shadowmoon Rylak"] = {
171257,
},
["Fahrtenhelm"] = {
171260,
},
["Fahrtenrobe"] = {
171261,
},
["Fahrtenhosen"] = {
171262,
},
["Reisehelm"] = {
171263,
},
["Reisetunika"] = {
171264,
},
["Reisegamaschen"] = {
171265,
},
["Aufarbeitungsset für Lederwaren"] = {
171266,
173362,
},
["Mächtiger polierter Umhang"] = {
171267,
},
["Wendiger polierter Umhang"] = {
171268,
},
["Brillanter polierter Umhang"] = {
171269,
},
["Schmiegsamer Schulterschutz"] = {
171270,
},
["Schmiegsamer Helm"] = {
171271,
},
["Schmiegsame Gamaschen"] = {
171272,
},
["Schmiegsame Handschuhe"] = {
171273,
},
["Schmiegsame Weste"] = {
171274,
},
["Schmiegsame Armschienen"] = {
171275,
},
["Schmiegsame Stiefel"] = {
171276,
},
["Schmiegsamer Taillenschutz"] = {
171277,
},
["Wandererschulterschutz"] = {
171278,
},
["Wandererhelm"] = {
171279,
},
["Wanderergamaschen"] = {
171280,
},
["Wandererhandschuhe"] = {
171281,
},
["Wanderertunika"] = {
171282,
},
["Wandererarmschienen"] = {
171283,
},
["Wandererstiefel"] = {
171284,
},
["Wanderergürtel"] = {
171285,
},
["Lederpolitur"] = {
171286,
},
["Große Lederpolitur"] = {
171287,
},
["Polierte Ledertasche"] = {
171288,
},
["Polierte Bergbautasche"] = {
171289,
},
["Polierte Schreibertasche"] = {
171290,
},
["Reitzaumzeug"] = {
171291,
},
["Tracking Quest - Frostfire Iron Siegeworks"] = {
171294,
171313,
},
["Tracking Quest - Frostfire Magnarok"] = {
171295,
171314,
},
["Tracking Quest - Shadowmoon Sanctum of Othaar"] = {
171296,
171319,
},
["Tracking Quest - Gorgrond Primal Forest"] = {
171297,
171315,
},
["Tracking Quest - Nagrand Broken Precipice"] = {
171298,
171316,
},
["Tracking Quest - Nagrand Sunspring Watchpost"] = {
171299,
171317,
},
["Tracking Quest - Spires Mushroom Swamp"] = {
171300,
171320,
},
["Tracking Quest - Spires Shadowmoon Cliffs"] = {
171301,
171321,
},
["Tracking Quest - Spires Upper Skettis"] = {
171302,
171322,
},
["Tracking Quest - (GROUP) Gorgrond Blackrock Foundry"] = {
171303,
171308,
},
["Tracking Quest - (GROUP) Nagrand Ring of Blood"] = {
171304,
171309,
},
["Tracking Quest - (GROUP) Talador Shattrath City, West"] = {
171305,
171310,
},
["Tracking Quest - (PVP) Ashran"] = {
171306,
171311,
},
["Tracking Quest - Talador Shattrath City, East"] = {
171307,
171323,
},
["Schattenspucke"] = {
171329,
330435,
1231931,
1261180,
},
["Kenos Summon - Cosmetic Vortex"] = {
171330,
},
["Plündernde Flammen"] = {
171331,
171332,
171335,
},
["Cosmetic - Kenos Summon - MRN"] = {
171337,
},
["Peons rufen"] = {
171338,
},
["Hydraei"] = {
171339,
265554,
},
["Falle zerstören"] = {
171340,
},
["Verzerrte Realität"] = {
171342,
174430,
302669,
302670,
403900,
},
["Verneinen"] = {
171343,
},
["Instance Bootstrapper"] = {
171344,
},
["Item - Mage WoD PvP Arcane 2P Bonus"] = {
171349,
},
["Item - Mage WoD PvP Arcane 4P Bonus"] = {
171351,
},
["Geschmolzener Pfad"] = {
171352,
},
["Entflammen"] = {
171354,
171430,
351109,
351110,
417467,
},
["Kuriertes Fortbewegungsmittel"] = {
171356,
},
["Kimzees Flugmaschine - Kurierte Infizierte"] = {
171357,
},
["Generic - Anim Replacement Set (Run/Sprint --> Roll)"] = {
171358,
},
["Schredderbiss"] = {
171359,
171371,
387049,
},
["Kimzees Flugmaschine - Kurierte Infizierte 2"] = {
171360,
},
["Bemaltes Ei"] = {
171361,
171363,
171376,
},
["Schwefelwolke"] = {
171362,
171364,
},
["Garrison - Attack - Shadowmoon - Summon Circle Controller Beam"] = {
171365,
},
["Arkanes Gefängnis"] = {
171366,
171368,
171369,
171370,
174850,
179809,
229150,
238318,
238320,
238321,
238322,
238323,
398947,
1237728,
},
["Leuchtenden Ruhestein ersetzen"] = {
171367,
},
["Blutgebundener Fetisch"] = {
171374,
},
["Item - Warlock WoD PvP Affliction 2P Bonus"] = {
171377,
},
["Item - Warlock WoD PvP Affliction 4P Bonus"] = {
171379,
},
["Dämonische Ermächtigung"] = {
171380,
172681,
172682,
193396,
253430,
},
["Item - Shaman WoD PvP Restoration 2P Bonus"] = {
171381,
},
["Geistesstärke"] = {
171382,
},
["Item - Warlock WoD PvP Destruction 2P Bonus"] = {
171383,
},
["Seil zerstören"] = {
171387,
},
["Schotling treten"] = {
171389,
174732,
},
["Poliertes Leder"] = {
171391,
171713,
},
["Item - Warlock WoD PvP Demonology 2P Bonus"] = {
171393,
174610,
},
["Seilstachel"] = {
171395,
},
["Dämonische Seelenstärke"] = {
171397,
386617,
},
["Selbstverkettung"] = {
171399,
},
["Seilstachel beschwören"] = {
171403,
},
["Item - Warlock WoD PvP Demonology 2P Bonus (Low HP Buff)"] = {
171404,
},
["Krachender Stein"] = {
171405,
171407,
171410,
184062,
184063,
413387,
},
["Item - Druid WoD PvP Guardian 2P Bonus"] = {
171408,
},
["Unterbricht kanalisierende Spielercharaktere"] = {
171413,
},
["Beutebombe"] = {
171415,
171416,
171417,
171423,
171424,
171426,
171428,
171437,
171439,
},
["Destroy Rope Cosmetic"] = {
171419,
},
["Beaufsichtigen"] = {
171420,
},
["In Schmieröl gebratenes Filet"] = {
171421,
},
["Feurige Detonation"] = {
171425,
244709,
249210,
},
["Item - Paladin WoD PvP Protection 4P Bonus"] = {
171427,
},
["Item - WoD PvP Set Bonus Tank PBAOE Target Finder"] = {
171431,
},
["Garona teleportiert sich fort"] = {
171435,
},
["Blutschreitergronnling"] = {
171436,
},
["Kalandrios' Winde"] = {
171441,
},
["Schmelzbiss"] = {
171444,
},
["Item - Monk WoD PvP Brewmaster 4P Bonus"] = {
171445,
},
["Sea Mine Visual"] = {
171447,
},
["Hochexplosive Granate"] = {
171448,
171451,
172620,
172666,
177123,
177124,
177125,
178296,
178297,
178298,
178299,
},
["Absteigen von der Flugmaschine - Nieti"] = {
171450,
},
["Auswahl Sägewerk/Übungsarena - Wechsel der Auswahl"] = {
171453,
171870,
},
["Cosmetic - Throw Spear"] = {
171455,
183940,
},
["Item - Death Knight WoD PvP Blood 4P Bonus"] = {
171456,
},
["Das Auge von Aman'thul"] = {
171458,
206508,
206509,
206516,
206978,
209107,
227081,
227302,
227304,
227310,
227320,
227323,
227378,
227425,
227426,
227427,
227428,
227429,
227430,
227433,
227489,
227494,
227495,
227634,
227694,
227695,
227696,
227698,
227699,
227700,
227701,
227702,
227703,
227704,
227743,
227745,
227749,
227750,
227751,
227752,
227753,
227754,
227755,
227756,
227758,
227759,
227760,
232278,
232751,
232818,
232820,
232821,
232822,
232833,
232848,
232850,
232851,
232853,
},
["Teufelssturmangriff"] = {
171459,
171461,
171466,
219294,
232215,
235919,
235920,
},
["Goblins beschwören"] = {
171464,
},
["Splitterbeschuss"] = {
171467,
171468,
171469,
},
["Kostüm \"Verrückter Alchemist\""] = {
171470,
},
["Absteigen von der Flugmaschine - Kimzee"] = {
171472,
},
["Leerer Kristall der Leere"] = {
171473,
},
["Wiedererlernungsmeister für Holzfällerei"] = {
171474,
},
["Leerenessenz"] = {
171477,
293454,
293461,
293514,
423686,
423689,
463767,
1233445,
1233475,
1266008,
},
["Item - Hunter WoD PvP Beast Mastery 4P Bonus"] = {
171478,
171481,
171482,
171483,
171484,
174519,
174520,
},
["Kostüm \"Sternchen\""] = {
171479,
},
["Seeminenexplosion"] = {
171485,
177814,
},
["Verschlingender Bogen"] = {
171487,
},
["Item - Druid WoD PvP Guardian 4P Bonus"] = {
171489,
},
["Nur Sonneninfusionsstrahl"] = {
171490,
},
["Wilde Besserung"] = {
171491,
},
["[UNUSED] Logging Relearn Trigger"] = {
171492,
},
["Absteigen von der Flugmaschine - Rettung 1"] = {
171493,
},
["Item - Druid WoD PvP Guardian 4P Bonus Heal Driver"] = {
171494,
},
["Absteigen von der Flugmaschine - Rettung 2"] = {
171495,
},
["Sonneninfusionsstrahl mit Zielstatus"] = {
171497,
},
["Wassergeister rufen"] = {
171498,
},
["Wassergeister herbeirufen"] = {
171499,
},
["Buschhuhn"] = {
171500,
},
["Play Client-Side Scene: Bony Xuk vs. Magnaron"] = {
171501,
},
["Leiter hinaufsteigen"] = {
171502,
1263385,
1263386,
},
["Wasserdetonation"] = {
171504,
201293,
},
["Pirate Hat Visual"] = {
171506,
},
["Cosmetic Solar Explosion"] = {
171507,
},
["Tracking Quest - Garrison Attack - See the Closed Chest (Complete Quest)"] = {
171508,
},
["Tracking Quest - Garrison Attack - See the Closed Chest (Clear Quest)"] = {
171510,
},
["Quest beenden - Wo Rauch ist..."] = {
171511,
},
["Luma beschwören"] = {
171512,
},
["6.0 Pet Battles - Pet Supplies"] = {
171513,
178508,
},
["Kampfübungsstein Wasserwesen"] = {
171515,
},
["Kampfübungsstein Drachkin"] = {
171516,
},
["Kampfübungsstein Humanoiden"] = {
171517,
},
["Kampfübungsstein Flugwesen"] = {
171518,
},
["Kampfübungsstein Untote"] = {
171519,
},
["Kampfübungsstein Kleintiere"] = {
171520,
},
["Kampfübungsstein Magiewesen"] = {
171521,
},
["Kampfübungsstein Elementare"] = {
171522,
},
["Kampfübungsstein Mechanoiden"] = {
171523,
},
["Makelloser Kampfübungsstein"] = {
171525,
},
["Säurepfütze"] = {
171530,
171533,
239208,
239209,
239210,
313672,
316047,
316049,
438956,
},
["Ahnen des Schattenmondklans beschwören"] = {
171531,
171532,
},
["Torteleport 01"] = {
171534,
},
["Torteleport 02"] = {
171535,
},
["Mondregen"] = {
171536,
171540,
171542,
171576,
171577,
171578,
171584,
171585,
171586,
172403,
},
["Schlitzender Strudel"] = {
171537,
},
["Cancel Summon Dummy Aura"] = {
171538,
},
["Erlösende Seele"] = {
171541,
},
["Arbeitersolidarität"] = {
171543,
171545,
},
["Stacheldistelfrucht"] = {
171548,
},
["Rylakei zerschlagen"] = {
171550,
},
["Lodernder Flammenkrabbler"] = {
171552,
},
["Summon Khaano to Finale"] = {
171553,
},
["Feuriger Verteidiger"] = {
171554,
},
["Schlachtzugmarkierung 6"] = {
171555,
},
["Schlachtzugmarkierung 7"] = {
171556,
},
["Schlachtzugmarkierung 8"] = {
171557,
},
["Rachegeist"] = {
171567,
185296,
185304,
185312,
185318,
185320,
197442,
197803,
197804,
},
["Federgetriebene Stachelfalle"] = {
171571,
171572,
},
["Geist der Sorgen"] = {
171573,
},
["Geist des Friedens"] = {
171574,
},
["Geist der Ängstlichkeit"] = {
171575,
},
["Wirft einen riesigen Munitionsvorrat."] = {
171580,
171583,
},
["Feuersturmatem"] = {
171581,
171582,
171590,
},
["Kimzee erschaffen"] = {
171587,
},
["Feendrachenflugtaxi zum Szenario beschwören"] = {
171589,
},
["Halbmond"] = {
171591,
171592,
202768,
274282,
373255,
401122,
},
["Flugtaxi des Verheerers des Lachenden Schädels zum Szenario beschwören"] = {
171593,
},
["Flugmaschine entfernen"] = {
171594,
},
["Portal ins Schattenmondtal"] = {
171595,
396417,
},
["Portal zum Frostfeuergrat"] = {
171596,
},
["Portal zu den Spitzen von Arak"] = {
171597,
1277390,
},
["Gorgrondszenario starten"] = {
171598,
},
["Entzugsritual"] = {
171601,
171611,
171679,
171680,
171681,
171682,
171683,
171684,
171685,
},
["Schnelle Demontage"] = {
171603,
171604,
},
["Liebesstrahl"] = {
171607,
},
["Lautstärke"] = {
171608,
},
["Gorgrondfinale"] = {
171610,
172526,
172535,
},
["Kriechende Seele"] = {
171612,
171666,
171669,
171672,
171673,
171674,
171675,
171676,
171677,
171678,
},
["Infernototem"] = {
171613,
},
["Herrliches Feuerwerk"] = {
171615,
1218421,
},
["Dorrhautklippentrampler"] = {
171616,
},
["Zugerittener Eishuf"] = {
171617,
},
["Alte Lederhaut"] = {
171618,
},
["Tundraeishuf"] = {
171619,
},
["Bluthufbulle"] = {
171620,
},
["Eisenhufzerstörer"] = {
171621,
},
["Scheckiger Wiesentrampler"] = {
171622,
},
["Zugerittener Wiesentrampler"] = {
171623,
},
["Schattenfellperlzahn"] = {
171624,
},
["Staubige Steinhaut"] = {
171625,
},
["Gepanzerter Eisenzahn"] = {
171626,
},
["Schwarzstahlkampfeber"] = {
171627,
},
["Felshauerkampfeber"] = {
171628,
},
["Gepanzerter Frosteber"] = {
171629,
},
["Gepanzerter Klingenrücken"] = {
171630,
},
["Frostebenenkampfeber"] = {
171632,
},
["Wilder Geiferzahn"] = {
171633,
},
["Domestizierter Klingenrücken"] = {
171634,
},
["Riesige Kaltschnauze"] = {
171635,
},
["Mächtiger Grauhauer"] = {
171636,
},
["Zugerittener Felshauer"] = {
171637,
},
["Zugerittener Flussfläzer"] = {
171638,
},
["Cosmetic - Dead Bird"] = {
171639,
},
["50 Aura Win Spell"] = {
171643,
},
["25 Aura Win Spell"] = {
171644,
},
["10 Aura Win Spell"] = {
171645,
},
["Born der Macht"] = {
171646,
171651,
227054,
227055,
},
["Eiserne Kanonentrümmer"] = {
171650,
},
["Schnellfeuerraketen"] = {
171654,
171659,
},
["Anhänger auswählen: Rangari Chel"] = {
171655,
},
["Anhänger auswählen: Konstrukteurslehrling Andren"] = {
171656,
},
["Anhänger auswählen: Verteidigerin Onaala"] = {
171657,
},
["Choose Follower: Abandon Quest"] = {
171661,
178302,
},
["Anhänger auswählen: Wahl finalisieren"] = {
171662,
178301,
},
["Kanonentrümmer generieren"] = {
171663,
171667,
171670,
},
["Geschoss aus Eisernen Kanonentrümmern"] = {
171665,
171668,
171671,
},
["PRINT ALL INCOMING SPELLS"] = {
171687,
},
["Echtstahlbarren"] = {
171690,
171718,
},
["Qualmender Helm"] = {
171691,
},
["Qualmende Brustplatte"] = {
171692,
},
["Qualmende Schienbeinschützer"] = {
171693,
},
["Stahlgeschmiedete Großaxt"] = {
171694,
},
["Stahlgeschmiedeter Säbel"] = {
171695,
},
["Stahlgeschmiedeter Dolch"] = {
171696,
},
["Stahlgeschmiedeter Hammer"] = {
171697,
},
["Stahlgeschmiedeter Schild"] = {
171698,
},
["Echtstahlschleifer"] = {
171699,
173347,
},
["Echtstahlschulterstücke"] = {
171700,
},
["Echtstahlhelm"] = {
171701,
},
["Echtstahlschienbeinschützer"] = {
171702,
},
["Echtstahlstulpen"] = {
171703,
},
["Echtstahlbrustplatte"] = {
171704,
},
["Echtstahlarmschützer"] = {
171705,
},
["Echtstahlstiefel"] = {
171706,
},
["Echtstahltaillenschutz"] = {
171707,
},
["Echtstahlessenz"] = {
171708,
},
["Große Echtstahlessenz"] = {
171709,
},
["Stahlgeschmiedete Essenz"] = {
171710,
},
["Große stahlgeschmiedete Essenz"] = {
171711,
},
["Granatenexplosion"] = {
171719,
},
["Wurfgranate"] = {
171720,
},
["Dämonische Aszendenz"] = {
171721,
},
["Zauberstab der Neutralisierung"] = {
171722,
},
["Zauberstab des Manadiebstahls"] = {
171723,
173001,
},
["Zone Aura - Test Aura"] = {
171724,
},
["Zauberstab des Blitzschlagschildes"] = {
171725,
},
["Ausgangszauber für Apexisgeschützturm"] = {
171726,
},
["Ping Primary Pylon"] = {
171729,
},
["Ping Secondary Pylon"] = {
171730,
},
["Ping Tertiary Pylon"] = {
171731,
},
["Ahm beschwören"] = {
171734,
},
["Dreckschleuder"] = {
171739,
},
["Nats Hakenwurfköder"] = {
171740,
},
["Hakenwurfköderaura beenden"] = {
171741,
},
["Anhänger: Nat Pagle"] = {
171742,
},
["Virulentes Toxin"] = {
171747,
},
["Lost Spirit Visual"] = {
171748,
},
["Dunkelstein zerschmettern"] = {
171749,
},
["Dunkelsteinrückkopplung"] = {
171750,
},
["Splitter des Hasses"] = {
171751,
171762,
171763,
},
["Leerenritual"] = {
171754,
171755,
171757,
274215,
287788,
305578,
309697,
312336,
313258,
316814,
318286,
318479,
318480,
422265,
458180,
1214717,
1214720,
1227312,
1227313,
1227314,
1227315,
1258682,
1258683,
1258684,
1261650,
},
["Starkbierlementar"] = {
171758,
},
["Dampfbetriebener Würstchengrill"] = {
171760,
},
["Flagge des Braufests"] = {
171761,
},
["[DND] Seal"] = {
171765,
},
["Flugstatus: Checkaura"] = {
171766,
},
["Lesen"] = {
171767,
180437,
188192,
188872,
208841,
210401,
215272,
215278,
215298,
228937,
240226,
243876,
243878,
243880,
243930,
243936,
243947,
243954,
245653,
278436,
290602,
290603,
303993,
310659,
312393,
317901,
343890,
352486,
353824,
354222,
356203,
356208,
356214,
356215,
356216,
356258,
356373,
356615,
356716,
359657,
359658,
359706,
366983,
371883,
376362,
377712,
383901,
383902,
383903,
383904,
383905,
383906,
383907,
383908,
383909,
383910,
383911,
389743,
395613,
396727,
426210,
427693,
450934,
450935,
450936,
450937,
450938,
450940,
450942,
450943,
450944,
450945,
450947,
464912,
470494,
1228282,
1254495,
1255692,
1259300,
1259301,
1259302,
1259303,
1259305,
1259306,
1259307,
1259308,
1259309,
1259310,
1259313,
1303861,
},
["Zauberformel des Schutzes"] = {
171768,
171781,
},
["Ritual beitreten"] = {
171770,
},
["Blixtraz' Kanone"] = {
171772,
},
["Ananassitzpolster"] = {
171775,
},
["Knallgrünes Sitzpolster"] = {
171776,
},
["Überprüfung von Roardans Rang"] = {
171778,
},
["Zhevrasitzpolster"] = {
171779,
},
["Safarisitzpolster"] = {
171780,
},
["Steuerung für Krachbummschredder"] = {
171782,
},
["Zauberformel der Überlegenheit"] = {
171783,
},
["Gespeicherte Projektion"] = {
171785,
},
["Giftrülpsen"] = {
171786,
171790,
171904,
174990,
174992,
},
["Zauberformel der Schnelligkeit"] = {
171787,
337275,
337278,
382293,
382294,
},
["Gespeicherte Projektion betäuben"] = {
171789,
},
["Trail Visibility 01"] = {
171797,
},
["Trail Visibility 02"] = {
171798,
},
["Trail Visibility 03"] = {
171800,
},
["Trail Visibility 04"] = {
171801,
},
["Trail Visibility 05"] = {
171802,
},
["Glyphe 'Sonne'"] = {
171803,
182158,
},
["Positiv"] = {
171804,
},
["Saphirblaue Flussbestie"] = {
171824,
},
["Mooshautflussfläzer"] = {
171825,
},
["Schlammrückenflussbestie"] = {
171826,
},
["Höllenfeuerbestie"] = {
171827,
},
["Sonnenfalke der Spitzen"] = {
171828,
},
["Schattenmähnenstürmer"] = {
171829,
},
["Flinker Brisenschreiter"] = {
171830,
},
["Zugerittenes Silberfell"] = {
171831,
},
["Brisenschreiterhengst"] = {
171832,
},
["Heller Dornzehrer"] = {
171833,
},
["Boshafter Kriegswidder"] = {
171834,
},
["Boshafter Kriegsraptor"] = {
171835,
},
["Stahlzahngarn"] = {
171836,
},
["Terrorzahn des Kriegshymnenklans"] = {
171837,
},
["Gepanzerter Frostwolf"] = {
171838,
},
["Eisenflankenkriegswolf"] = {
171839,
},
["Kaltflammenhöllenbestie"] = {
171840,
},
["Zugerittener Knurrer"] = {
171841,
},
["Schneller Frostwolf"] = {
171842,
},
["Rauchgrauer Terrorwolf"] = {
171843,
},
["Staubmähnenterrorwolf"] = {
171844,
},
["Todesrad des Kriegsherrn"] = {
171845,
},
["Kettenrad des Champions"] = {
171846,
},
["Glutmähnenschlachtross"] = {
171847,
},
["Kriegsyeti des Herausforderers"] = {
171848,
},
["Sonnenhautgronnling"] = {
171849,
},
["Llothienstreuner"] = {
171850,
},
["Nachtheuler der Garn"] = {
171851,
},
["Sammeln!"] = {
171853,
171855,
177847,
177848,
},
["Demonspeaker Visual"] = {
171854,
},
["Stechender Blitz"] = {
171859,
},
["Vorräte vernichten"] = {
171860,
282782,
},
["Einmischung"] = {
171864,
},
["Giftgas"] = {
171871,
175187,
1294797,
},
["Greifende Dornen"] = {
171873,
263891,
},
["Servosprung"] = {
171874,
171875,
},
["Lieferung erstellen - Schmiedekunst - Introquest"] = {
171885,
173056,
},
["Besudelte Heilung"] = {
171886,
},
["Force LOD low"] = {
171887,
},
["Sonnentreffer"] = {
171889,
},
["Die Sonne"] = {
171891,
},
["Schreddernetz"] = {
171892,
},
["Big Frostfire Gun Kill Credit"] = {
171895,
},
["Nisha beschwören, Flug zum Spalt der Wut"] = {
171896,
171898,
},
["Create Garrison"] = {
171903,
171910,
171976,
171977,
},
["Upgrade Garrison"] = {
171905,
171913,
},
["Berührung der Leere"] = {
171907,
252475,
286296,
310956,
310959,
310967,
1266856,
},
["Schattenhafte Verteidigungen"] = {
171908,
},
["Verfluchte Birmakatze"] = {
171912,
},
["Schrödinger"] = {
171915,
},
["Erde! Erhebe dich!"] = {
171923,
},
["Zeitanomalieeffekt"] = {
171925,
},
["Falle der Zerschmetterten Hand"] = {
171927,
171931,
171932,
171994,
},
["Knochenspalter"] = {
171928,
},
["\"Yipp-Saron\"-Kostüm"] = {
171930,
},
["Baupläne lernen"] = {
171936,
171939,
171940,
171954,
171955,
},
["Finalize Buildings"] = {
171942,
171944,
},
["Garrison - Attack - Terrified Townie1 - Self"] = {
171947,
},
["Lieferung erstellen - Schmiedekunst"] = {
171949,
},
["Verwüster der Eisernen Horde fahren"] = {
171956,
},
["Edelkostüm: Lichkönig"] = {
171958,
},
["Lieferung erstellen - Schmiedekunst - Lieferung"] = {
171959,
173066,
},
["Gefreiten Tristan beschwören"] = {
171960,
},
["Magischer Federkiel"] = {
171962,
171980,
171981,
313898,
},
["Grant Resources"] = {
171964,
171965,
},
["Kristalltod"] = {
171969,
},
["Grant Followers"] = {
171971,
171972,
171978,
171979,
},
["Torvaths Kristallklinge"] = {
171973,
},
["Taxi: Shadowmoon Garrison to Ashran Staging Area"] = {
171974,
},
["Grimoire der Synergie"] = {
171975,
},
["Dämonische Synergie"] = {
171982,
},
["Arkanenergie kanalisieren"] = {
171984,
204625,
366750,
},
["Rylak verschlingen"] = {
171985,
171986,
171988,
},
["Trank halten"] = {
171987,
250770,
333186,
1232222,
},
["Indoktrinieren"] = {
171991,
172013,
},
["Rylak Egg Bloody Explosion (Green, target Object)"] = {
171995,
},
["Large Rylak Egg Bloody Explosion (Green, target Object)"] = {
171996,
},
["Schleimkostüm"] = {
172003,
172004,
},
["Verbrennender Blitz"] = {
172005,
264971,
},
["Ghulkostüm"] = {
172006,
172008,
},
["Monstrositätenkostüm"] = {
172009,
172010,
},
["Leere verschlingen"] = {
172011,
283799,
284890,
},
["Erstickende Dämpfe"] = {
172014,
172024,
172379,
172382,
387582,
387584,
387589,
443850,
443851,
443852,
},
["Spukkostüm"] = {
172015,
172017,
},
["Enslaver Spawn Cosmetics"] = {
172016,
},
["Stachelschwanzgift"] = {
172019,
172023,
},
["Spinnenkostüm"] = {
172020,
172022,
},
["Blühende Rose"] = {
172027,
172045,
},
["Brotkorb halten"] = {
172032,
},
["Have Not completed Quest 34355 Invisiblity 25"] = {
172036,
},
["Am Seil klettern"] = {
172037,
191253,
291202,
},
["Luchadorkostüm"] = {
172039,
},
["Knochenspieß"] = {
172042,
},
["Lila Phantom"] = {
172047,
172048,
},
["Santos Sonne"] = {
172049,
172050,
},
["Nachtdämon"] = {
172051,
172052,
},
["Schneeeule"] = {
172053,
172054,
},
["Have Not completed Quest 34355 See Invisible 25"] = {
172055,
},
["Schneller Schlag"] = {
172057,
172614,
},
["Steinblitzsalve"] = {
172058,
308877,
},
["Wiedererweckte Knochen beschwören"] = {
172059,
},
["Zerbrochenes Schwert tragen"] = {
172063,
},
["Eisernen Wegelagerer beschwören"] = {
172064,
172065,
},
["Giftstrahlung"] = {
172066,
172069,
},
["Erhitztes Schwert tragen"] = {
172067,
},
["Amorpher Kognitor"] = {
172068,
172709,
172945,
173250,
178901,
},
["Neues Schwert tragen"] = {
172072,
},
["Meteorstachel"] = {
172073,
172110,
},
["Donnerstockdonner"] = {
172074,
172075,
},
["Have completed Quest 34355 Invisiblity 26"] = {
172076,
},
["Kristalline Explosion"] = {
172077,
172108,
172109,
339693,
},
["Beschwört ein Nachtschattengespenst"] = {
172079,
},
["Have completed Quest 34355 See Invisible 26"] = {
172080,
},
["Geliehene Gedanken"] = {
172084,
},
["Gespeicherte Gedanken"] = {
172089,
},
["Wirklichkeitsblase"] = {
172090,
},
["Cancel Aura 172076"] = {
172091,
},
["Questintro spielen"] = {
172095,
},
["Spitzhacke eines Peons"] = {
172100,
},
["Ziri'ak aktivieren"] = {
172102,
},
["Weiter im Szenario"] = {
172103,
},
["Der sanfte Griff der Metzelblüte"] = {
172107,
},
["Manasalve"] = {
172111,
172112,
1245611,
1245612,
1245615,
1245618,
},
["Gefangene befreien"] = {
172113,
301534,
301538,
301539,
301540,
301541,
1249239,
},
["Benebelndes Räucherwerk"] = {
172117,
},
["Gegen Schaufel lehnen"] = {
172121,
},
["Laughing Skull Mask Visual"] = {
172123,
295918,
},
["Posten beschwören"] = {
172124,
},
["Seilbindungen"] = {
172125,
},
["Ich werde angegriffen!"] = {
172134,
},
["Nachtentstellter Bund"] = {
172138,
},
["Shivarra"] = {
172143,
172144,
242811,
},
["Leerenfragment beschwören"] = {
172151,
},
["Instabiles Leerenportal"] = {
172152,
},
["Geisterschwinge"] = {
172153,
},
["Ersten Hinweis spielen"] = {
172154,
},
["Zweiten Hinweis spielen"] = {
172155,
},
["Freunden im Umkreis von 10 Metern salutieren"] = {
172156,
},
["Time-Lost Ghost Visual"] = {
172157,
},
["Erschöpfende Energie"] = {
172159,
},
["Leerensplitter"] = {
172161,
172162,
174014,
174015,
175175,
175176,
176875,
250639,
250641,
254748,
254750,
371834,
467575,
1248973,
1266647,
1266648,
},
["Ladung extrahieren"] = {
172175,
174399,
},
["Ladung extrahiert"] = {
172177,
174408,
},
["Temporale Gegenüberstellung - Bei Verlassen"] = {
172180,
},
["Wasserball"] = {
172182,
195595,
240478,
247041,
257968,
258050,
308082,
308102,
1297596,
},
["Nakada Spezial"] = {
172183,
},
["Versuchsobjekt"] = {
172184,
},
["Überbordwerfen"] = {
172192,
172195,
},
["Hilfe leisten..."] = {
172258,
},
["Auge von Anzu"] = {
172318,
172665,
172668,
179202,
181492,
181496,
185128,
},
["Seraphim"] = {
172320,
172321,
},
["Nach unten teleportieren"] = {
172323,
185453,
187745,
343168,
},
["Rylaksuchraketen"] = {
172324,
179948,
},
["Botani Nature Cosmetic Channel"] = {
172325,
},
["Nachtflutrylakinator-3000 fahren"] = {
172326,
},
["Set Self to Normal Phase"] = {
172329,
},
["Kistenexplosion"] = {
172331,
},
["Anhänger: Fleischklops"] = {
172335,
232004,
330698,
},
["Gekrümmte Realität"] = {
172338,
172339,
},
["Kanonenreitensteuerung"] = {
172340,
},
["Zornige Winde beschwören"] = {
172341,
},
["Geschütz der Eisernen Horde fahren"] = {
172342,
},
["Dritten Hinweis spielen"] = {
172344,
},
["Sterilisieren"] = {
172345,
172346,
177086,
208499,
208500,
208501,
208506,
211615,
211617,
214582,
214583,
218247,
},
["Eisernen Stern fahren"] = {
172348,
283274,
},
["A Choice to Make: Workshop Tracking Event Quest Complete - Horde 02"] = {
172353,
},
["A Choice to Make: Workshop Tracking Event Quest Complete - Alliance 02"] = {
172354,
},
["Alte Knochen wiederbeleben"] = {
172355,
},
["A Choice to Make: Stables Tracking Event Quest Complete - Alliance 02"] = {
172356,
},
["A Choice to Make: Stables Tracking Event Quest Complete - Horde 02"] = {
172358,
},
["Staubiger Stampfer"] = {
172362,
},
["Vierten Hinweis spielen"] = {
172363,
},
["Gorgrond - Arena Treasure Barrier - Open Method and Validate"] = {
172364,
},
["Zackenstreich"] = {
172366,
218506,
270463,
450176,
451246,
},
["Call of the Raven Mother - Complete Event"] = {
172367,
},
["Schwarzwassergegengift"] = {
172368,
172541,
},
["Abandon \"Call of the Raven Mother"] = {
172369,
},
["Ab ins Gefängnis!"] = {
172370,
172372,
},
["Sehnenschnapper"] = {
172374,
},
["Call of the Raven Mother - Summon"] = {
172375,
},
["Feuerammonitenöl"] = {
172376,
172542,
},
["5C-H4F beschwören"] = {
172381,
},
["Gebäude fertigstellen"] = {
172384,
172385,
174881,
174882,
},
["Test Poison"] = {
172389,
},
["Giftiger Geifer"] = {
172390,
1283385,
},
["Anhänger: Abu'gar"] = {
172392,
},
["Handbuch: Verschwinden"] = {
172399,
},
["Munition fallen lassen"] = {
172407,
305154,
1241257,
},
["Void Shadowy State"] = {
172408,
413720,
},
["Ping Rider"] = {
172409,
},
["Test Disease"] = {
172410,
},
["Kristall zerschmettern"] = {
172411,
},
["Leerenerfüllt"] = {
172412,
220335,
420876,
1227471,
1233734,
1255429,
1261356,
},
["Zelt aufstellen"] = {
172413,
172501,
172502,
172503,
172504,
172505,
172507,
172508,
172509,
172510,
172511,
172512,
172513,
172514,
172515,
172516,
172517,
172518,
172519,
172520,
172521,
172522,
172523,
},
["Wirbelwindstoß"] = {
172415,
},
["Leerenberührt: Wirbelwindstoß"] = {
172416,
},
["Test Effect - Poison"] = {
172418,
},
["Kollabierende Leere"] = {
172421,
188267,
189210,
244789,
244906,
303926,
360405,
360411,
366078,
448403,
448405,
1263529,
1263530,
1263531,
1263534,
},
["Intro Effect 1"] = {
172422,
},
["Force Send Event 1.0"] = {
172423,
},
["Well-Rested Tracking Aura"] = {
172424,
230389,
},
["Gut erholt"] = {
172425,
222116,
230390,
},
["Taxi: Frostfire Garrison to Ashran Staging Area, Ashran"] = {
172428,
},
["Leerenberührt: Desorientierender Schlag"] = {
172429,
},
["Intro Effect 2"] = {
172430,
},
["Force Send Event 2.0"] = {
172431,
},
["Taxi: Shadowmoon Garrison to Bloodmaul Slag Mines, Frostfire Ridge"] = {
172432,
},
["Force Send Event 3"] = {
172433,
},
["Intro Effect 3"] = {
172434,
},
["Test Magic Debuff"] = {
172435,
},
["Intro Effect 4"] = {
172439,
},
["Force Send Event 4"] = {
172440,
},
["Intro Effect 5"] = {
172441,
},
["Force Send Event 5"] = {
172442,
},
["Intro Effect 6"] = {
172443,
},
["Force Send Event 6"] = {
172444,
},
["Frostwyrmei"] = {
172445,
},
["Tent Visual"] = {
172446,
172462,
172463,
172464,
172465,
172467,
172468,
172470,
172471,
172472,
172473,
172476,
172478,
172480,
172484,
172487,
172488,
172489,
172490,
172491,
172492,
172493,
172494,
},
["Test Magic Debuff - Enemy"] = {
172447,
},
["Teufelsbrecherfrostkanalisierung"] = {
172448,
},
["Geisterhaftes Heulen"] = {
172449,
172451,
172453,
174555,
181466,
215693,
221117,
221120,
329430,
329862,
455012,
},
["Teufelsbrecherfeuerkanalisierung"] = {
172455,
},
["Cosmetic Void Whirl"] = {
172456,
},
["Uralter Nestwächter"] = {
172460,
172632,
},
["Reshad Tracking"] = {
172461,
},
["Uralter Frostwolfzahn"] = {
172466,
},
["Zur Bibliothek teleportieren"] = {
172475,
},
["Reshad Start Ebon"] = {
172481,
},
["Anhänger: Croman"] = {
172483,
345915,
345962,
},
["Verbrennt das Ausbildungshandbuch"] = {
172496,
},
["Kairoz' wahre Gestalt ist sichtbar"] = {
172506,
},
["Lese"] = {
172524,
172694,
},
["Schafplosion"] = {
172525,
},
["General Trigger 55"] = {
172530,
253734,
},
["Handbuch fallen lassen"] = {
172531,
172532,
},
["Force general trigger 55"] = {
172533,
},
["Antiseptischer Verband"] = {
172539,
},
["Schriftrolle der Erfrischung"] = {
172548,
},
["Spawn-Steuerungsaura für Nat Pagle"] = {
172552,
},
["Zorn des Klauenkönigs"] = {
172553,
},
["Kätzchen halten"] = {
172554,
},
["Oh, Tannenzweig!"] = {
172566,
},
["Cancel Nat Pagle Spawn Controller Aura"] = {
172569,
},
["Geistertrüffel"] = {
172571,
},
["Bindender Wirbel"] = {
172576,
172577,
172578,
172579,
},
["Höhle mit Gorenatmosphäre"] = {
172580,
},
["Hühnchentimer"] = {
172584,
},
["Plüschelekk halten"] = {
172587,
},
["Gefreiten Stampfhuf beschwören"] = {
172590,
},
["Starker Feger"] = {
172602,
172615,
},
["Schmelzgriff"] = {
172607,
},
["Zersetzende Verseuchung"] = {
172609,
},
["Klebetropfen"] = {
172612,
},
["Hindernde Winde"] = {
172613,
},
["Die guten Jungs erschaffen"] = {
172617,
},
["Unerbittliche Flammen"] = {
172618,
175854,
},
["Luchador Achievement Tracker"] = {
172621,
185307,
},
["Sturzfluten"] = {
172622,
},
["Kreischende Winde"] = {
172624,
},
["Schleimflasche"] = {
172625,
},
["Gelobt sei das Licht"] = {
172626,
173487,
},
["Göttliche Barriere"] = {
172627,
},
["Fettphiole"] = {
172628,
172629,
172649,
},
["Zu Boden geworfen"] = {
172631,
227567,
282514,
296829,
297911,
378118,
451306,
471265,
471269,
1293353,
},
["Sethekk Hollow: Summon Kurekk Guardian"] = {
172633,
},
["Sethekk Hollow: Kurekk Guardian"] = {
172634,
},
["Gezackte Dorne"] = {
172635,
},
["Rutschiger Schleim"] = {
172636,
},
["Attachment Point Axis Check State"] = {
172637,
},
["Toxischer Atem"] = {
172640,
177909,
276315,
298502,
315980,
1306668,
1306669,
},
["Zauberstab des Todes"] = {
172641,
},
["Test Duration Reduction"] = {
172642,
},
["Leitstein des Draenorarchäologen"] = {
172644,
},
["Karte des Draenorarchäologen"] = {
172645,
},
["Nobundo beschwören"] = {
172647,
},
["Durchstechende Klaue"] = {
172650,
},
["Start Intro Conversation"] = {
172658,
},
["Wachsam"] = {
172662,
172705,
214793,
225489,
254338,
},
["Garrison - Attack - Ogre Spawn in, Pre-"] = {
172663,
},
["Teufelsbrecherteufelskanalisierung"] = {
172664,
},
["Schockierende Berührung"] = {
172667,
386722,
},
["Garrison - Attack - Ogre Spawn in"] = {
172671,
},
["Auf Artefakt zugreifen"] = {
172674,
},
["Start Post-Trash Convo"] = {
172686,
},
["Sprungüberschreibung"] = {
172689,
},
["Entfesselter Ansturm"] = {
172690,
172692,
},
["Frostfeuerreflektor"] = {
172693,
},
["Landhai"] = {
172695,
},
["Kurekk Guardian: Nest Lines Controller"] = {
172699,
},
["Nats artenübergreifender Angelköder"] = {
172700,
},
["Energiesparmodus"] = {
172707,
},
["Ausradieren"] = {
172716,
184590,
184592,
246593,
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
["Donnernder Steinhagel"] = {
172721,
},
["Giftiger Auswurf"] = {
172727,
173052,
202411,
202414,
276048,
276054,
276159,
413588,
413590,
},
["Ruf der Brutmutter"] = {
172729,
172730,
172731,
459347,
459348,
459355,
},
["Anhängerin: Penny Kloppertopp"] = {
172735,
},
["Ursprüngliche Vergeltung"] = {
172738,
172739,
172740,
},
["Gliedmaßenreißer"] = {
172744,
172754,
},
["\"Let the Hunt Begin\" - Personal Phase Pre-Load"] = {
172745,
},
["Gottesschildbolzen"] = {
172755,
},
["Pepe"] = {
172762,
179795,
181943,
188244,
188245,
188246,
188247,
192473,
221341,
241731,
242014,
275094,
275443,
303586,
316936,
433945,
433973,
433977,
438544,
},
["Brandgeschoss"] = {
172771,
176281,
176902,
},
["Gongspinnen"] = {
172776,
},
["Cocktail"] = {
172786,
},
["Blutsplitter"] = {
172788,
273350,
},
["Kanalisierung der Ursprünglichen"] = {
172789,
},
["Fill Ritual Power Meter"] = {
172790,
},
["Ritual Power Meter"] = {
172791,
},
["Aftermath Aura - Applause Trigger"] = {
172792,
},
["Kanalisierung auf den Boss"] = {
172793,
},
["Garrison - Attack - Ambient Light - Iron Horde"] = {
172794,
},
["Garrison - Attack - Ambient Light - Shadow Council"] = {
172796,
},
["Garrison - Attack - Ambient Light - Shadowmoon"] = {
172797,
},
["Kurekk Guardian: Quest Accept Trigger"] = {
172798,
},
["Brandgeschosse"] = {
172802,
256201,
},
["Cosmetic Green Fire - JSB"] = {
172804,
},
["Statue drehen"] = {
172805,
179469,
180514,
},
["Garrison Attack - Max Level Quest"] = {
172806,
},
["Anhänger: Glirin"] = {
172808,
},
["Feuer entzünden"] = {
172809,
174723,
198513,
372795,
},
["Cool-Up Aura"] = {
172811,
},
["Rennbogen"] = {
172820,
},
["Renngeschwindigkeit"] = {
172822,
},
["Truppenschleuder benutzen"] = {
172831,
},
["Lieferung erstellen - Alchemie - Introquest"] = {
172833,
173063,
},
["Lieferung erstellen - Verzauberkunst - Introquest"] = {
172834,
173064,
},
["Lieferung erstellen - Ingenieurskunst - Introquest"] = {
172835,
173062,
},
["Lieferung erstellen - Inschriftenkunde - Introquest"] = {
172836,
173060,
},
["Lieferung erstellen - Juwelierskunst - Introquest"] = {
172837,
173059,
},
["Lieferung erstellen - Lederverarbeitung - Introquest"] = {
172838,
173058,
},
["Lieferung erstellen - Schneiderei - Introquest"] = {
172839,
173057,
},
["Lieferung erstellen - Alchemie - Lieferung"] = {
172840,
173067,
},
["Lieferung erstellen - Verzauberkunst - Lieferung"] = {
172841,
173065,
},
["Lieferung erstellen - Ingenieurskunst - Lieferung"] = {
172842,
173072,
},
["Lieferung erstellen - Inschriftenkunde - Lieferung"] = {
172843,
173071,
},
["Lieferung erstellen - Juwelierskunst - Lieferung"] = {
172844,
173070,
},
["Lieferung erstellen - Lederverarbeitung - Lieferung"] = {
172845,
173069,
},
["Lieferung erstellen - Schneiderei - Lieferung"] = {
172846,
173068,
},
["Blaue Energie"] = {
172848,
},
["\"The Eldest\" - Personal Phase Pre-Load"] = {
172849,
},
["Lieferung erstellen - Alchemie"] = {
172853,
},
["Lieferung erstellen - Verzauberkunst"] = {
172854,
},
["Lieferung erstellen - Ingenieurskunst"] = {
172855,
},
["Lieferung erstellen - Inschriftenkunde"] = {
172856,
},
["Lieferung erstellen - Juwelierskunst"] = {
172857,
},
["Lieferung erstellen - Lederverarbeitung"] = {
172858,
},
["Lieferung erstellen - Schneiderei"] = {
172859,
},
["Effekt Kiste beschwören"] = {
172861,
},
["Artefakt der Ursprünglichen"] = {
172862,
172875,
173905,
},
["Munitionsschlitten"] = {
172863,
172867,
},
["Geborgenheit des Feuers"] = {
172868,
},
["Erzittern"] = {
172871,
},
["Anhänger: Geist des Knochigen Xais"] = {
172894,
},
["Magie ausstoßen: Teufelsenergie"] = {
172895,
172915,
172917,
},
["Regelmäßig Leuchtfeuer wirken"] = {
172896,
},
["Summon NPCs"] = {
172900,
172927,
},
["Spinnlingschwarm"] = {
172902,
172905,
},
["Grappling Hook Visual"] = {
172909,
181178,
182959,
183002,
324311,
347372,
352420,
404211,
413686,
414439,
441190,
441735,
470171,
1241670,
},
["Arachnidenverseuchung"] = {
172913,
},
["Befallener Schlag"] = {
172914,
309403,
},
["Anhängerin: Rangari Erdanii"] = {
172916,
},
["Elementarbarrierenschock"] = {
172918,
},
["Gazlowe beschwören"] = {
172926,
296876,
297516,
299856,
},
["Relikt von Rukhmar"] = {
172929,
},
["Räucherwerk hinzufügen - Erstes"] = {
172930,
},
["Portal deaktivieren"] = {
172931,
172937,
173802,
173810,
173814,
173818,
190371,
},
["Geistkanalisierung"] = {
172932,
},
["Rangari Erdanii beschwören"] = {
172933,
},
["Chest Summon Effect"] = {
172934,
},
["Phylarchenkanalisierung (Wachstum revitalisieren)"] = {
172936,
},
["LeCraft Enchant Visual Test"] = {
172938,
},
["Brüllen des Weltzerschmetterers"] = {
172942,
},
["Brutale Inspiration"] = {
172943,
},
["Eisengranate zünden"] = {
172944,
},
["Interesse an einer Broschüre?"] = {
172946,
},
["Torbrecher werfen"] = {
172952,
172953,
172961,
},
["Add Blessed Water - First"] = {
172954,
},
["Flask Tracker"] = {
172956,
},
["Nehmt ihnen alles"] = {
172957,
},
["Fruit Tracker"] = {
172958,
},
["Gem Tracker"] = {
172959,
},
["Crate Tracker"] = {
172960,
},
["Torbrecher"] = {
172963,
},
["Add Feathers - First"] = {
172985,
},
["Visual Test Spell [Internal Only]"] = {
172988,
},
["Add Scroll - First"] = {
172991,
},
["Schuss aus selbst gebasteltem Gewehr"] = {
172992,
},
["Waffenschuss"] = {
172995,
},
["Bier trinken"] = {
172996,
174780,
174781,
175197,
271692,
271693,
403452,
436802,
1232892,
},
["Verbotener Foliant"] = {
172997,
},
["Lantikorschlüpfling"] = {
172998,
},
["Stolperdraht"] = {
172999,
173007,
231539,
231540,
231553,
247955,
247962,
248237,
1242834,
},
["General Trigger 50"] = {
173004,
},
["Awbee beschwören"] = {
173012,
173013,
},
["Zealot Ritual Channel"] = {
173019,
},
["Summon Zealot 1"] = {
173030,
},
["Summon Zealot 2"] = {
173031,
},
["Elektrostatische Entladung"] = {
173033,
173034,
283808,
306875,
308864,
},
["Summon Zealot 3"] = {
173036,
},
["Sternhagelblau"] = {
173037,
213050,
},
["Summon Zealot 4"] = {
173038,
},
["Roben - Field Cook - Conversation"] = {
173041,
},
["Bodenmarkierung"] = {
173048,
173073,
},
["Klammernde Ranken"] = {
173050,
},
["Räucherwerk einatmen"] = {
173053,
},
["Blitzstab und Blitzvortex"] = {
173074,
},
["Wirbelnde Ketten"] = {
173075,
173105,
173108,
},
["Präsenz des Champions"] = {
173091,
177188,
},
["Anhaltende Essenz von Aegwynn"] = {
173101,
},
["Bienen! BIENEN! BIIIIEEENEN!"] = {
173102,
},
["Herbeigezaubertes Essen"] = {
173110,
},
["Leerenalpha beschwören"] = {
173119,
},
["Froststurm"] = {
173120,
233579,
233584,
233585,
233586,
363535,
363544,
364544,
},
["AAAH!"] = {
173125,
436401,
},
["Bedrohliche Beben"] = {
173128,
173130,
278709,
279522,
279523,
279553,
279556,
},
["Eulenteleportation"] = {
173136,
},
["Keimen"] = {
173138,
173146,
173152,
210866,
210971,
210974,
212174,
212175,
388796,
388797,
388798,
388799,
419697,
419710,
419724,
419732,
419759,
419797,
419803,
419863,
419894,
419895,
1256732,
1256734,
1256739,
1256741,
1256743,
1256750,
1256751,
1256753,
1256754,
1256759,
},
["Nach Ashran teleportieren - Allianz"] = {
173140,
},
["Sethe: Quest Accept"] = {
173141,
},
["Teleport nach Ashran - Horde"] = {
173143,
},
["Flammende Pfeile"] = {
173148,
173149,
173150,
},
["Verjüngende Ranken"] = {
173159,
},
["Summon Khaano At Dead Heart"] = {
173161,
175849,
},
["Portaleffekt: Talador"] = {
173162,
},
["Portal: Talador"] = {
173163,
},
["Elodor Elder Dinner - Conversation"] = {
173171,
},
["Dampfdetonation"] = {
173172,
},
["Zerfetzende Klauen"] = {
173173,
173876,
174820,
184025,
185425,
194639,
258143,
304538,
},
["Doppelflammenbiss"] = {
173174,
222049,
},
["Elementarschlag: Tempo"] = {
173183,
},
["Elementarschlag: Meisterschaft"] = {
173184,
},
["Anhänger: Benjamin Gibb"] = {
173193,
},
["Red Zangar State"] = {
173194,
},
["Benjamin Gibb beschwören"] = {
173199,
},
["Bürger retten"] = {
173200,
},
["Brennende Bilder"] = {
173217,
173218,
173219,
},
["Brennender Sprung"] = {
173220,
173221,
},
["Prototypwaffe"] = {
173223,
173224,
},
["Prototype Weapon Visual"] = {
173225,
},
["Brennender Klingenkristall"] = {
173226,
},
["Taxi: Shadowmoon Garrison to Pinchwhistle Gearworks, Spires"] = {
173227,
},
["Scharfe Klauen"] = {
173230,
},
["Brutaler Spalthieb"] = {
173237,
174491,
},
["Eiserner Kampfrausch"] = {
173238,
},
["Erbitterter Schlag"] = {
173240,
221139,
339975,
},
["Amorphen Kognitor beschwören"] = {
173242,
},
["Schmetter, schmetter!"] = {
173243,
},
["Aufplatzende Pusteln"] = {
173247,
173249,
173252,
},
["Kill Credit to Player Only"] = {
173248,
291630,
298975,
324926,
326565,
328769,
335529,
335983,
337373,
340504,
342715,
342723,
343077,
344507,
344510,
344992,
345047,
345220,
345526,
346810,
346814,
346915,
346916,
346919,
346920,
346921,
346922,
346923,
346924,
346925,
346926,
346927,
346928,
346929,
346930,
346931,
348955,
394358,
},
["Taxi: Frostfire Garrison to Pinchwhistle Gearworks, Spires"] = {
173251,
},
["Geisterhafter Schlag"] = {
173253,
1261758,
},
["Geister rufen"] = {
173254,
173255,
},
["Flüchtige Körperlichkeit"] = {
173256,
},
["Unheiliger Befehl"] = {
173257,
316941,
},
["Ashran Taxi Path"] = {
173259,
},
["Schildtronischer Schild"] = {
173260,
173309,
},
["Reparaturbedürftig"] = {
173261,
},
["Schicksal des Hains"] = {
173262,
173263,
173298,
},
["Bzzzt!"] = {
173265,
247424,
284182,
295303,
366684,
391261,
456414,
1216805,
1294992,
1294995,
},
["Mechaknallrakete"] = {
173266,
173308,
},
["Markerschütternder Schrei"] = {
173267,
198405,
207865,
228609,
},
["Nach Ashran teleportieren"] = {
173268,
176807,
176809,
},
["Plünderschlitzer"] = {
173269,
173270,
173271,
},
["Nadeldornen"] = {
173275,
173276,
173277,
173278,
},
["Wechselhafte Entladung"] = {
173280,
},
["Flüchtigen Schlick beschwören"] = {
173282,
},
["Holografische Energie"] = {
173283,
},
["Sporenbelasteter Staub"] = {
173284,
},
["Hemet's Heartseeker (DND)"] = {
173286,
},
["Hemets Herzsucher"] = {
173287,
173288,
173289,
},
["Verwandeltes Wesen"] = {
173305,
},
["Gezahnter Speer"] = {
173307,
},
["Abrechnung"] = {
173313,
175366,
211348,
247676,
247677,
284449,
343724,
392885,
},
["Mal des Blutenden Auges"] = {
173321,
173322,
173323,
},
["Zackenkrähenfüße"] = {
173324,
173325,
173336,
1272285,
1272289,
1272299,
1272346,
1289621,
},
["Artillerie"] = {
173327,
173332,
173334,
182093,
182094,
182095,
182108,
182280,
182328,
186539,
191455,
},
["Herbeigezaubertes Essen platzieren"] = {
173333,
},
["Geladener Boden"] = {
173341,
173344,
258231,
258234,
368476,
368715,
},
["Tribut des Eroberers erstellen"] = {
173348,
},
["Zerstampfende Stampede"] = {
173350,
173351,
173352,
173384,
},
["Echtstahlverformer"] = {
173353,
173355,
},
["Eisbombe"] = {
173357,
201960,
201961,
201986,
201989,
201993,
201994,
214584,
},
["Gruseloger"] = {
173359,
},
["Überkopfschlagping"] = {
173361,
},
["Garrison - Add Vignette Icon - Enemy Invader"] = {
173364,
},
["Kalt wie Stein"] = {
173365,
175397,
},
["Ready Unarmed"] = {
173366,
},
["Pet Toy - Fetch Ball - Has Ball (Rubber Duck)"] = {
173369,
},
["Pet Toy - Fetch Ball (Rubber Duck) - Change Action Trigger"] = {
173371,
},
["Belebendes Gebräu"] = {
173377,
213376,
256060,
256064,
263274,
263292,
263296,
263297,
422031,
},
["Verwundender Biss"] = {
173378,
258147,
263900,
265536,
285874,
285875,
365336,
366275,
375475,
},
["Heiliges Strahlen"] = {
173379,
215433,
349923,
349929,
424431,
424432,
1259212,
},
["Botani Water Cosmetic Channel"] = {
173380,
},
["Sethe: Quest Complete"] = {
173381,
},
["End Flavor Conversation Bunny"] = {
173382,
},
["Pet Toy - Fetch Ball - Has Ball (Football)"] = {
173385,
},
["Pet Toy - Fetch Ball (Football) - Change Action Trigger"] = {
173387,
},
["Start P2"] = {
173389,
},
["Hungerschmerz"] = {
173391,
},
["Kairoz' Kraft"] = {
173392,
},
["Sethe: Quest Complete 02"] = {
173393,
},
["General Trigger 3 (Target Self and Summons)"] = {
173394,
},
["Pet Toy - Fetch Ball (Muloc Plush) - Change Action Trigger"] = {
173396,
},
["Pet Toy - Fetch Ball - Throw Ball (Murloc Plush)"] = {
173397,
},
["Pet Toy - Fetch Ball - Has Ball (Murloc Plush)"] = {
173399,
},
["Zangarra Shortcut"] = {
173402,
},
["Summon - Khadgar - Alliance - (After Telescope Interact)"] = {
173403,
},
["Test Spell For Bug"] = {
173405,
},
["Pet Toy - Fetch Ball - Has Ball (Bone)"] = {
173407,
},
["Pet Toy - Fetch Ball (Bone) - Change Action Trigger"] = {
173408,
},
["Arkane Euphorie"] = {
173410,
},
["Scroll Flip [Internal Only]"] = {
173413,
},
["Kleiner Fußball"] = {
173416,
},
["Gebrochenen Knochen erstellen"] = {
173417,
173492,
},
["Arkane Verjüngung"] = {
173422,
},
["Artefakt halten"] = {
173423,
},
["Speieiter"] = {
173427,
},
["Feuriger Tod"] = {
173428,
236966,
283333,
290044,
},
["Wall Knockback FX"] = {
173433,
},
["GoGoGo"] = {
173436,
195355,
},
["Unaufhaltbare Rakete"] = {
173442,
},
["Summon - Khadgar - Horde - (After Telescope Interact)"] = {
173443,
},
["Lieferung erstellen - Handelsposten"] = {
173448,
174292,
174293,
174294,
174295,
174296,
174297,
174298,
174299,
174300,
174301,
175225,
175226,
175227,
175228,
175229,
175230,
175231,
175232,
175233,
175234,
175235,
180787,
180788,
},
["Tormmok beschwören"] = {
173449,
},
["Tormmok erhalten"] = {
173450,
},
["Tormmok Tracking Quest"] = {
173452,
},
["Blutige Infusion"] = {
173453,
},
["Garrison - Attack - Shadow Council - Summon Circle Controller Beam"] = {
173456,
},
["Garrison - Attack - Shadow Council - Summoning Circle Controller"] = {
173457,
},
["Garrison - Attack - Shadow Council - Summoning Circle"] = {
173460,
},
["Standing in the Light [INTERNAL ONLY]"] = {
173462,
},
["Give Item - Wayfarer's Bonfire"] = {
173463,
},
["Cancel Light [INTERNAL ONLY]"] = {
173464,
},
["Kraftanzeige für Entzugsritual"] = {
173465,
},
["Give Captain Brak Quest Credit"] = {
173466,
},
["Verzauberte Bewaffnung"] = {
173467,
173472,
},
["Ritualabschlussaura"] = {
173469,
},
["Khadgars Säule des Lichts"] = {
173473,
174131,
174575,
},
["Garrison - Shadow Council - Spawn Demon"] = {
173475,
},
["Garrison - Attack - Shadow Council - Summoning Circle Spawn Aura"] = {
173476,
},
["Säule des Lichts abbrechen"] = {
173478,
},
["Fail - Krika Says Timeout Failure Text"] = {
173483,
},
["Kraftanzeige für niederes Ritual"] = {
173486,
},
["Aufwerten!"] = {
173490,
},
["Aktivierung Ogerportal"] = {
173493,
173504,
173550,
173554,
173806,
173809,
173811,
190372,
190375,
},
["Permanentes Totstellen (Zusammensacken-Animations-Kit)"] = {
173495,
},
["Knochenchirurg"] = {
173496,
},
["Wachturm"] = {
173498,
},
["K.O. im Ring"] = {
173500,
},
["Portal aktivieren"] = {
173503,
173553,
173797,
173808,
173816,
173820,
182252,
182253,
182256,
182260,
182261,
190374,
253909,
315118,
315119,
358845,
},
["Garrison - Attack - Shadow Council - Summon Circle Beam"] = {
173508,
},
["Facing Spell (1) - Unit Face A Unit"] = {
173509,
},
["Facing Spell (2) - Unit Face A Unit"] = {
173510,
},
["Cast Time Spell"] = {
173511,
},
["Verweilender Geist"] = {
173519,
},
["Wachkommandant Bransons Aufschlag"] = {
173520,
},
["Göttliche Bitte"] = {
173521,
415244,
415246,
},
["Zielsuchaura"] = {
173523,
},
["Eisernen Stern beschwören"] = {
173524,
173525,
283266,
},
["Schattenwacht"] = {
173528,
},
["Bedrohungsliste auf Fahrzeug kopieren"] = {
173531,
},
["Zangarspore"] = {
173532,
},
["Standhalten"] = {
173534,
254339,
298193,
298197,
298204,
298351,
298352,
299274,
299277,
332754,
333083,
333085,
333087,
333089,
},
["Turmverteidigung"] = {
173541,
},
["Blutrote Spore"] = {
173542,
},
["Umbrafennspore"] = {
173543,
},
["Meeresspore"] = {
173544,
},
["Teufelsfeuerbombardement"] = {
173546,
178633,
232898,
233743,
233751,
1297693,
1297694,
1297695,
},
["Brillante Spore"] = {
173547,
},
["Grimmige Mühe"] = {
173548,
},
["Durchhalten!"] = {
173549,
1273331,
1283780,
},
["Teufelsfeuerregen"] = {
173561,
204736,
241985,
242026,
338409,
338410,
344546,
1215200,
1215201,
1216555,
1287454,
1294882,
1294884,
1294894,
1294895,
1294896,
},
["Himmlische Ausrichtung"] = {
173562,
194223,
383410,
390381,
395022,
},
["Peitschergift"] = {
173563,
176000,
263080,
337566,
389033,
425528,
441510,
},
["Aufhaltbare Kraft"] = {
173567,
},
["Helm aufsetzen"] = {
173568,
272088,
},
["Mottenkugeln"] = {
173569,
173570,
173573,
},
["Schädelbruch"] = {
173577,
269187,
269192,
},
["Zur Werkstatt Quetschpfeif, Spitzen, reisen"] = {
173589,
},
["Zersetzender Staub"] = {
173592,
173593,
},
["Riten der Krallenpriester"] = {
173594,
173610,
},
["Lebensessenz"] = {
173595,
330523,
330524,
330525,
330682,
},
["Teufelsrune"] = {
173596,
173597,
173677,
173680,
173689,
173690,
173691,
173692,
173693,
173695,
173758,
173807,
180378,
227418,
},
["Menschenwidersacher auswählen"] = {
173598,
},
["Zwergenwidersacher auswählen"] = {
173599,
},
["Gnomwidersacherin auswählen"] = {
173600,
},
["Nachtelfwidersacherin auswählen"] = {
173601,
},
["Draeneiwidersacher auswählen"] = {
173602,
},
["Worgenwidersacher auswählen"] = {
173603,
},
["Pandarenwidersacher auswählen"] = {
173605,
174263,
},
["Meisterschrift beschwören"] = {
173606,
},
["Glimmerschuss"] = {
173607,
173608,
173609,
},
["Wilde Flammen"] = {
173616,
173618,
173763,
173796,
173799,
173823,
173824,
173827,
400999,
401001,
401254,
401264,
406265,
406272,
1278896,
1278898,
1278901,
1278953,
1278955,
1278956,
1278958,
1278959,
},
["Alle Widersacherepisoden abgeschlossen"] = {
173617,
173747,
},
["Steinsäule"] = {
173619,
173621,
173622,
173744,
173787,
173792,
173840,
173926,
173929,
173931,
173933,
173946,
173972,
375968,
375990,
375991,
376014,
376015,
},
["Nemesisfeuer"] = {
173620,
},
["Rauchkartusche"] = {
173623,
173645,
},
["Vivianne Tracking Quest"] = {
173624,
},
["Aeda Brightdawn Tracking Quest"] = {
173625,
},
["Talonpriest Ishaal Tracking Quest"] = {
173626,
},
["Delvar Ironfist Tracking Quest"] = {
173627,
},
["Defender Illona Tracking Quest"] = {
173628,
},
["Vivianne beschwören"] = {
173630,
175951,
},
["Aeda Morgenglanz beschwören"] = {
173631,
175949,
},
["Krallenpriester Ishaal beschwören"] = {
173632,
},
["Delvar Eisenfaust beschwören"] = {
173633,
175947,
},
["Beschützerin Illona beschwören"] = {
173634,
175943,
},
["Vivianne erhalten"] = {
173635,
175952,
},
["Aeda Morgenglanz erhalten"] = {
173636,
175950,
},
["Krallenpriester Ishaal erhalten"] = {
173637,
},
["Delvar Eisenfaust erhalten"] = {
173638,
175948,
},
["Beschützerin Illona erhalten"] = {
173639,
175945,
},
["Mal der Schildwache"] = {
173641,
1253601,
1266960,
},
["Bohrfaust"] = {
173643,
},
["Eulengefährten beschwören"] = {
173644,
},
["Ogre Waygate - Activation"] = {
173646,
},
["Tormmok besiegt"] = {
173649,
173656,
},
["Beschützerin Illona besiegt"] = {
173657,
173662,
},
["Delvar Eisenfaust besiegt"] = {
173658,
173664,
},
["Krallenpriester Ishaal besiegt"] = {
173659,
173665,
},
["Aeda Morgenglanz besiegt"] = {
173660,
173663,
},
["Vivianne besiegt"] = {
173661,
173666,
},
["Kill Credit:Senior Peon II"] = {
173673,
},
["Arkanberührt"] = {
173679,
},
["Defense of Karabor - End Scene"] = {
173681,
},
["Sekara läutet Ralshiaras Untergang ein"] = {
173687,
},
["Defense of Karabor - Celebration Scene"] = {
173694,
},
["I Was Framed! Achievement Trigger"] = {
173698,
},
["Confirmation Credit Horde"] = {
173699,
},
["Reifen"] = {
173700,
},
["Effekt: Lasso zu lang"] = {
173701,
224787,
},
["Lasso reißt"] = {
173702,
224788,
},
["Furchterregende Schlachtstandarte"] = {
173703,
175077,
175087,
176302,
176314,
176316,
},
["Sporenschlag"] = {
173711,
273489,
},
["Summon Scene - Chapter 09 Aftermath"] = {
173712,
},
["Illusion: Beweglichkeit"] = {
173716,
},
["Illusion: Meister des Kampfes"] = {
173717,
},
["Illusion: Berserker"] = {
173718,
},
["Illusion: Große Zaubermacht"] = {
173719,
},
["Illusion: Kreuzfahrer"] = {
173720,
},
["Illusion: Elementarkraft"] = {
173721,
},
["Illusion: Scharfrichter"] = {
173722,
217253,
},
["Illusion: Feurige Waffe"] = {
173723,
},
["Illusion: Versteckt"] = {
173724,
},
["Illusion: Erdrutsch"] = {
173725,
},
["Illusion: Lebensdiebstahl"] = {
173726,
},
["Illusion: Mungo"] = {
173727,
217255,
},
["Illusion: Vergiftet"] = {
173728,
217768,
},
["Illusion: Machtstrom"] = {
173729,
217263,
},
["Illusion: Zauberflut"] = {
173730,
},
["Illusion: Schlagen"] = {
173731,
},
["Illusion: Unheilige Waffe"] = {
173732,
},
["Keegan beschwören"] = {
173734,
},
["Cleanup Client Scene"] = {
173736,
},
["Mount Response"] = {
173738,
178824,
178825,
178826,
178827,
178829,
178830,
178831,
178832,
178833,
178834,
178835,
},
["Defense of Karabor - Celebration Conversation"] = {
173739,
},
["Aktivieren"] = {
173741,
192644,
203356,
207281,
207791,
207792,
213850,
220037,
229027,
229032,
229575,
229694,
229813,
234165,
234869,
235221,
236325,
240423,
243531,
243533,
243534,
245358,
245757,
246792,
246843,
249972,
250718,
251359,
253052,
255679,
256667,
260036,
263971,
266245,
266252,
266253,
266256,
266257,
267589,
270010,
270054,
271301,
276857,
277995,
291222,
291368,
292385,
292581,
292633,
292636,
292958,
296627,
296687,
298542,
301073,
302513,
302624,
306020,
308315,
308707,
308964,
309460,
312743,
313352,
313387,
313389,
315622,
315633,
321865,
322999,
324649,
324713,
325341,
326089,
327895,
327912,
330426,
330427,
330432,
334267,
335664,
337259,
337529,
339419,
339485,
341317,
341330,
341392,
343768,
344627,
344632,
346385,
346386,
346395,
349172,
349180,
349190,
349332,
351059,
351391,
351760,
352830,
353449,
355419,
355676,
359228,
359244,
359930,
360910,
361753,
362219,
362525,
363752,
363754,
365986,
365987,
368633,
368777,
370576,
374417,
374591,
374913,
376735,
383510,
383526,
383893,
383894,
384448,
386198,
389353,
390961,
392577,
398092,
398709,
400982,
401363,
401475,
402701,
402702,
408296,
411397,
411401,
411402,
414310,
414311,
414343,
422263,
429955,
430331,
432034,
432094,
434044,
434222,
441376,
443459,
446145,
456426,
461425,
464046,
466709,
466718,
466726,
467383,
467385,
470918,
472247,
1219620,
1221144,
1223730,
1224803,
1224806,
1224807,
1227524,
1229425,
1230146,
1230147,
1230150,
1230154,
1232433,
1233198,
1239563,
1239586,
1239588,
1239591,
1239592,
1239625,
1239626,
1239627,
1239628,
1239633,
1240587,
1240588,
1240767,
1240768,
1241431,
1247306,
1247307,
1247318,
1247319,
1247320,
1247321,
1247655,
1249106,
1250409,
1250416,
1251282,
1253199,
1254531,
1254532,
1254537,
1254538,
1254540,
1254541,
1261673,
1261674,
1263994,
1263996,
1264474,
1264475,
1266229,
1266231,
1266235,
1266457,
1266459,
1267151,
1267152,
1269774,
1269776,
1269777,
1269778,
1269779,
1269780,
1269782,
1269783,
1269923,
1269924,
1276940,
1277566,
1277567,
1281880,
1281881,
1281882,
1286596,
1288478,
1288951,
1297586,
1299606,
},
["Licht von Rukhmar"] = {
173742,
},
["Stalker Transform (2.0)"] = {
173743,
},
["Talbuk Kill Credit"] = {
173745,
},
["Superwaffe"] = {
173748,
},
["Seidenschuss"] = {
173749,
173750,
453309,
},
["K'ara's Triumph Visual - Fires"] = {
173752,
},
["Summon Aluneth Credit"] = {
173755,
},
["Dunkler Riss"] = {
173756,
249267,
249269,
249270,
254099,
254100,
254101,
294515,
299615,
345932,
345933,
345934,
407294,
407296,
407297,
407298,
407299,
473023,
473629,
473631,
1278960,
1278963,
1278964,
1278967,
1278978,
},
["Kill Aluneth Credit"] = {
173765,
},
["Aluneth Scroll Text 01"] = {
173767,
},
["Aluneth Scroll Text 02"] = {
173774,
},
["Aluneth Scroll Text 03"] = {
173775,
},
["Aluneth Scroll Text 04"] = {
173776,
},
["Aluneth Scroll Text 05"] = {
173777,
},
["Beschwörungskreis beschwören - N"] = {
173780,
174801,
},
["Beschwörungskreis beschwören - O"] = {
173781,
174802,
},
["Beschwörungskreis beschwören - S"] = {
173782,
174803,
},
["Beschwörungskreis beschwören - W"] = {
173783,
174804,
},
["Garrison - Attack - Shadow Council - Summon Summoning Circle Parent"] = {
173784,
},
["Zorn von Sanketsu"] = {
173794,
173822,
174722,
174727,
},
["Wilde Ontogenese"] = {
173798,
173801,
173804,
},
["Nemesisquest komplett zurücksetzen"] = {
173800,
},
["Seele befreien"] = {
173803,
182355,
327185,
364592,
412592,
413009,
413032,
},
["Ogerportal aktivieren"] = {
173815,
173817,
173819,
173821,
},
["Versteinerter Atem"] = {
173826,
},
["Lodernder Schnitt"] = {
173828,
173829,
173830,
384597,
397011,
},
["ROLKOR SCHMETTERN"] = {
173834,
173835,
},
["Buch der Garnisonsbaupläne"] = {
173838,
},
["Brennende Klinge"] = {
173839,
173842,
189363,
241095,
313085,
366876,
366890,
},
["Nebelmeer"] = {
173841,
},
["Apfel"] = {
173844,
},
["Learn Garrison Blueprints level 1"] = {
173845,
},
["Wiederherstellungstrank trinken"] = {
173848,
},
["Test Agility"] = {
173850,
},
["Ewiges Brennen"] = {
173855,
173860,
173863,
},
["Garrison - Event - Attack -  Building Burning - Cosmetic Low, Demonic"] = {
173858,
},
["Garrison - Event - Attack -  Building Burning - Cosmetic Med, Demonic"] = {
173859,
},
["Disarm"] = {
173862,
},
["Freigelegter Zorn"] = {
173864,
173888,
174066,
174084,
174089,
174105,
},
["Test Haste"] = {
173865,
},
["Katsou Spawn Cosmetics"] = {
173867,
174269,
},
["Intro Conversation (Ally)"] = {
173868,
},
["Doppelfangzahn"] = {
173869,
439518,
439520,
450162,
1272139,
},
["Feuersalve"] = {
173870,
173871,
173873,
173874,
244625,
244626,
244627,
257257,
},
["Runenkristall: Teufelsfeuer"] = {
173875,
173904,
173908,
},
["Feuriger Spurt"] = {
173884,
173889,
173890,
174259,
174261,
174264,
},
["Intro Conversation (Horde)"] = {
173887,
},
["Kleintier versteinern"] = {
173893,
},
["Geist von Bashiok"] = {
173895,
},
["Bashiok Visual"] = {
173899,
},
["Flüchtige Blutkugel"] = {
173900,
},
["Flüchtiges Blutbad"] = {
173901,
},
["Flüchtiger Blutschuss"] = {
173902,
173911,
174045,
},
["Enhanced"] = {
173907,
},
["Summon Correct Conversation"] = {
173909,
},
["Ogerbrauausrüstung"] = {
173910,
},
["Ohne Energie"] = {
173912,
},
["Garrison - Attack - Shadow Council - Spawn In"] = {
173913,
},
["Schmettalupagus"] = {
173914,
},
["Vergrößert"] = {
173916,
307391,
309455,
314785,
},
["Rune der erzitternden Erde"] = {
173917,
},
["Großes Schmettern"] = {
173918,
},
["Runenkristall: Feuer"] = {
173921,
173923,
173925,
},
["Abweisungsschwall"] = {
173927,
},
["Garonas Käfig"] = {
173928,
},
["Waygate Credit"] = {
173932,
},
["Garrison - Attack - ALL - Carrion Worm Skirt"] = {
173934,
},
["Khaano Mushroom Visuals"] = {
173936,
},
["Ogre Waygate Reset"] = {
173938,
},
["Erzitternde Erde"] = {
173939,
259598,
263845,
424368,
1218248,
},
["Bulliger Hieb"] = {
173942,
173943,
173944,
},
["Garonas Gefängnisstrahl"] = {
173945,
},
["Runenkristall: Arkan"] = {
173948,
173955,
173957,
173960,
},
["Kostüm: Pirat der Eisernen Horde"] = {
173956,
},
["Menschenherz herstellen"] = {
173961,
},
["Materienübertragung"] = {
173962,
173963,
},
["Üble Giftphiole"] = {
173964,
},
["Murky beschwören"] = {
173966,
194088,
194089,
299286,
299382,
},
["Fangraals Geburt"] = {
173967,
},
["Erneuerndes Licht"] = {
173969,
},
["Flammeninfusion!"] = {
173974,
173980,
},
["Leorajh besiegt"] = {
173976,
173977,
},
["Geschenk Anzus"] = {
173981,
},
["Ruf der Wolfsmutter"] = {
173982,
},
["Wolfswächter aus Nagrand"] = {
173983,
},
["Gestohlenen Waren zurückholen"] = {
173986,
},
["Leorajh Tracking Quest"] = {
173988,
},
["Runenkristall: Seelen"] = {
173989,
174005,
174006,
},
["Neutralisierungszone"] = {
173990,
},
["Leorajh beschwören"] = {
173993,
},
["Leorajh erhalten"] = {
173995,
},
["Nachtelfenherz herstellen"] = {
173996,
},
["Zwergenherz herstellen"] = {
173997,
},
["Gnomenherz herstellen"] = {
173998,
},
["Draeneiherz herstellen"] = {
173999,
},
["Pandarenherz herstellen"] = {
174000,
174290,
},
["Worgenherz herstellen"] = {
174002,
},
["Kriegshymnenschrei"] = {
174007,
},
["Durchbohrender Dolch"] = {
174013,
},
["Trank der fahlen Sicht"] = {
174018,
},
["Runenkristall: Arkane Nova"] = {
174019,
},
["Verlagerungstransformation"] = {
174020,
174023,
},
["Hallender Verrat"] = {
174021,
174038,
174076,
},
["Befestigungstransformation"] = {
174022,
},
["Runenkristall: Teufelsfeuernova"] = {
174025,
},
["Rune of Displacement Base Visual"] = {
174026,
},
["Runenkristall: Feuernova"] = {
174027,
},
["Runenkristall: Seelennova"] = {
174028,
174029,
},
["Opfergabe für die Rabenmutter"] = {
174031,
},
["Rune of Displacement Rune Visual"] = {
174033,
},
["Seelenbinderin Aedraa beschwören"] = {
174036,
},
["Clear Tormmok Tracking Quest"] = {
174042,
},
["Rune of Fortification Base Visual"] = {
174043,
},
["Rune of Replication Base Visual"] = {
174044,
},
["Clear Aeda Brightdawn Tracking Quest"] = {
174051,
},
["Clear Defender Illona Tracking Quest"] = {
174052,
},
["Clear Delvar Ironfist Tracking Quest"] = {
174053,
},
["Clear Leorajh Tracking Quest"] = {
174054,
},
["Clear Talonpriest Ishaal Tracking Quest"] = {
174055,
},
["Clear Vivianne Tracking Quest"] = {
174056,
},
["8.0 Islands - Questgiver - Royston - Generic Aid"] = {
174065,
},
["Setzt die Wolfshöhle in Brand"] = {
174068,
},
["Replikationsrune aktiv"] = {
174085,
},
["General Trigger 60"] = {
174086,
},
["Debug - Garrison - Attack - Traitorous Turncoat"] = {
174088,
},
["General Trigger 60 Vehicle"] = {
174090,
},
["General Trigger 70 Vehicle"] = {
174091,
},
["Tormak beschwören"] = {
174093,
},
["Spawn Everything"] = {
174095,
178642,
},
["Wolf Kill Credit"] = {
174096,
174380,
174381,
174382,
174383,
174384,
174386,
},
["Riverbeast Kill Credit"] = {
174097,
},
["Elekk Kill Credit"] = {
174098,
},
["Boar Kill Credit"] = {
174099,
},
["Clefthoof Kill Credit"] = {
174100,
},
["Gebündelter Strahl"] = {
174107,
},
["Brennende Berührung"] = {
174108,
259829,
269644,
304820,
373869,
402824,
404694,
404703,
},
["Setzt die Kaserne in Brand"] = {
174109,
},
["Lange Gliedmaßen"] = {
174110,
174111,
},
["Cosmetic Small Fireball"] = {
174115,
},
["Verdorrendes Gift"] = {
174118,
},
["Blutstrahl"] = {
174119,
304591,
},
["Windgepeitschte Ka'alu beschwören - Meister"] = {
174121,
},
["Setzt die Taverne in Brand"] = {
174122,
177671,
},
["Hämatophage"] = {
174123,
},
["Aura der Vorherrschaft"] = {
174126,
174128,
},
["UseKneeling"] = {
174127,
1264579,
1279770,
},
["Wave 1 Dialogue"] = {
174129,
},
["Ka'alu Success"] = {
174132,
},
["Nervenzerreißendes Zischen"] = {
174135,
},
["Garrison - Attack - Horde Infiltrator"] = {
174136,
178668,
},
["Wave 2 Dialogue"] = {
174138,
},
["Wave 3 Dialogue"] = {
174142,
},
["Ring - Zu Boden stoßen"] = {
174144,
},
["Großes Feuer"] = {
174150,
},
["Ruf des Kriegshymnenklans"] = {
174151,
},
["Sekretspritzer"] = {
174152,
},
["Bändigender Schrei"] = {
174162,
},
["Garrison - Attack - Mineral Thief"] = {
174175,
},
["Reputation Check"] = {
174179,
174180,
174181,
174182,
174187,
174199,
174200,
174201,
174202,
174203,
174224,
174225,
174227,
174228,
174229,
174230,
174231,
174232,
174233,
174234,
174235,
174236,
174237,
174238,
},
["Fähigkeit von Tormmok: Avatar"] = {
174189,
},
["Human Credit"] = {
174190,
},
["Dwarf Credit"] = {
174191,
},
["Night Elf Credit"] = {
174192,
},
["Gnome Credit"] = {
174193,
},
["Draenei Credit"] = {
174194,
},
["Worgen Credit"] = {
174195,
},
["Pandaren Credit"] = {
174196,
174284,
},
["Strahlender Griff"] = {
174205,
174206,
174207,
},
["Nemesis All Cleared"] = {
174213,
},
["Heilige Bresche"] = {
174214,
},
["Ausbildungsknurrer herbeirufen"] = {
174216,
},
["Ausbildungseishuf herbeirufen"] = {
174218,
},
["Ausbildungswiesentrampler herbeirufen"] = {
174219,
},
["Ausbildungsflussfläzer herbeirufen"] = {
174220,
},
["Ausbildungsfelshauer herbeirufen"] = {
174221,
},
["Ausbildungssilberfell herbeirufen"] = {
174222,
},
["Remove String_ID"] = {
174226,
},
["Anhänger umschulen"] = {
174254,
},
["Orcwidersacher auswählen"] = {
174255,
},
["Verlassenenwidersacher auswählen"] = {
174256,
},
["Taurenwidersacher auswählen"] = {
174257,
},
["Trollwidersacher auswählen"] = {
174258,
},
["Blutelfenwidersacher auswählen"] = {
174260,
},
["Goblinwidersacher auswählen"] = {
174262,
},
["Flammender Zyklon"] = {
174265,
174543,
174715,
},
["Charge N 25yd"] = {
174270,
},
["Charge NE 25yd"] = {
174271,
},
["Charge NW 25yd"] = {
174272,
},
["Blitzansturm"] = {
174273,
174274,
174275,
174276,
174277,
},
["Orc Credit"] = {
174278,
},
["Forsaken Credit"] = {
174279,
},
["Troll Credit"] = {
174280,
},
["Tauren Credit"] = {
174281,
},
["Blood Elf Credit"] = {
174282,
},
["Goblin Credit"] = {
174283,
},
["Orcherz herstellen"] = {
174285,
},
["Trollherz herstellen"] = {
174286,
},
["Verlassenenherz herstellen"] = {
174287,
},
["Taurenherz herstellen"] = {
174288,
},
["Blutelfenherz herstellen"] = {
174289,
},
["Goblinherz herstellen"] = {
174291,
},
["Rezeptidee: Gegrillter Schlucker"] = {
174308,
},
["Rezeptidee: Sämige Schleichersuppe"] = {
174309,
},
["Rezeptidee: Festmahl der Gewässer"] = {
174310,
},
["Rezeptidee: Festmahl des Blutes"] = {
174311,
},
["Rezeptidee: Schwarzfelsschinken"] = {
174312,
},
["Rezeptidee: Schwarzfelsbarbecue"] = {
174313,
},
["Rezeptidee: Störeintopf"] = {
174314,
},
["Rezeptidee: Sautierter Talbuk"] = {
174315,
},
["Rezeptidee: Frostiger Eintopf"] = {
174316,
},
["Rezeptidee: Schläferstäbchen"] = {
174317,
},
["Rezeptidee: Geschmorte Flussbestie"] = {
174318,
},
["Rezeptidee: Schläfer Surprise"] = {
174319,
},
["Rezeptidee: Feurige Calamares"] = {
174320,
},
["Rezeptidee: Rylakcrepes"] = {
174321,
},
["Rezeptidee: Calamarescrepes"] = {
174322,
},
["Rezeptidee: Grollhufwürstchen"] = {
174323,
},
["Rezeptidee: Gorgronder Fischsuppe"] = {
174324,
},
["Rezeptidee: Gedünstete Skorpione"] = {
174325,
},
["Rezeptidee: Herzhaftes Elekksteak"] = {
174326,
},
["Rezeptidee: Meeresschnitzel Talador"] = {
174327,
},
["Great-Tusk Kill Credit"] = {
174335,
174336,
},
["Rakkiri Kill Credit"] = {
174337,
174338,
},
["Riplash Kill Credit"] = {
174339,
174340,
174341,
},
["Gezz'ran Kill Credit"] = {
174342,
174343,
174344,
174345,
},
["Bulbapore Kill Credit"] = {
174346,
174347,
174348,
174349,
},
["Ogre Kill Credit"] = {
174350,
174351,
174352,
174353,
174354,
174355,
},
["Roc Kill Credit"] = {
174356,
174357,
174358,
174359,
174360,
174361,
},
["Orc Kill Credit"] = {
174362,
174363,
174364,
174365,
174366,
174367,
},
["Moth Kill Credit"] = {
174368,
174369,
174370,
174371,
174372,
174373,
},
["Elemental Kill Credit"] = {
174374,
174375,
174376,
174377,
174378,
174379,
},
["Zweihandwaffe ausgerüstet"] = {
174385,
},
["Worm Kill Credit"] = {
174387,
174388,
174389,
174390,
174391,
174392,
},
["Moos verspeisen"] = {
174393,
},
["Pilz verspeisen"] = {
174396,
},
["Waffen aussuchen"] = {
174397,
},
["Schild ausgerüstet"] = {
174398,
},
["Wache aktivieren"] = {
174400,
},
["Teufelsnova"] = {
174403,
192547,
206517,
220627,
223395,
237308,
238643,
474240,
1223906,
},
["Gefrorener Kern"] = {
174404,
174405,
189179,
190509,
196913,
1292228,
1293880,
1293883,
},
["Gewaltiges Schlitzen"] = {
174409,
},
["Volltreffer"] = {
174411,
177269,
211327,
272935,
272936,
272940,
288613,
465577,
465579,
1214937,
},
["Kugelhagel"] = {
174413,
174414,
184800,
184802,
184804,
},
["Arkankristallmodul herstellen"] = {
174418,
},
["Festsetzende Stacheln"] = {
174423,
},
["Eiserne Fesseln"] = {
174424,
174425,
292942,
346255,
346444,
346811,
346812,
347163,
},
["Missile FX [INTERNAL ONLY]"] = {
174426,
},
["Larvlingszorn"] = {
174427,
},
["Netherquell"] = {
174434,
174435,
174437,
},
["Entkräftende Phiole"] = {
174436,
},
["Beine brechen"] = {
174438,
},
["Wilder Keulenschlag"] = {
174439,
},
["Siegel der Schwarzfaust"] = {
174441,
174443,
174444,
},
["Unaufhaltsamer Ansturm"] = {
174461,
174462,
174465,
174466,
330962,
330963,
334948,
1243993,
},
["Faust ins Gesicht"] = {
174467,
},
["Extraordinärer Wurm"] = {
174471,
},
["Verderbter Blutschild"] = {
174474,
},
["Verderbte Blutkugel"] = {
174480,
},
["Solarimpuls"] = {
174487,
174488,
174489,
174490,
},
["Zerschreddinator X-5023"] = {
174501,
},
["T.R.I.T.-Technik"] = {
174502,
174504,
},
["Sublimega-Z-Protokühlung"] = {
174506,
},
["Bei Gruppe sammeln"] = {
174507,
},
["Tap Unit"] = {
174508,
},
["Auktionskontrollmodul herstellen"] = {
174513,
},
["Zu universellem Sprachmodul kombinieren"] = {
174515,
},
["Zu Superkühlmodul kombinieren"] = {
174521,
},
["Zu zyklischem Spannungsmodul kombinieren"] = {
174522,
},
["Pilzwurzel"] = {
174523,
174526,
174527,
},
["Super!"] = {
174524,
},
["Debug - Garrison - Attack - Cat Mark Red"] = {
174525,
},
["Fiese Type"] = {
174528,
},
["Fähigkeit von Illona: Wächter der Uralten Könige"] = {
174537,
},
["Transcendence Teleport Visual Only"] = {
174542,
},
["Glutspanregen"] = {
174547,
},
["Fähigkeit von Aeda: Höllenbestie beschwören"] = {
174550,
},
["Fischrogen"] = {
174551,
},
["Fähigkeit von Delvar: Sindragosas Hauch"] = {
174553,
},
["Totem des Kriegshymnenklans zerstören"] = {
174554,
},
["Fähigkeit von Vivianne: Meteor"] = {
174557,
},
["Fähigkeit von Ishaal: Letzte Riten"] = {
174560,
},
["Fähigkeit von Leorajh: Urtümlicher Kampfrausch"] = {
174562,
},
["Pilzblüte"] = {
174563,
174565,
178952,
},
["Pilzeruption"] = {
174564,
1292177,
1292292,
1305618,
1305772,
1310992,
},
["Rüstung flicken"] = {
174566,
},
["Nicht so schnell!"] = {
174567,
174568,
174571,
456593,
},
["Händler wecken"] = {
174569,
},
["Zack zack!"] = {
174570,
},
["Arkanschaden"] = {
174576,
},
["Ihr seid tot"] = {
174577,
},
["World Broadcast Text Test"] = {
174582,
},
["Porter beschwören"] = {
174583,
174603,
},
["Schamanentotem beschwören"] = {
174584,
174585,
},
["Sensenschwung"] = {
174586,
233426,
248499,
275355,
275359,
324079,
324424,
342050,
342581,
},
["'Säule des Lichts' abbrechen"] = {
174587,
},
["Beam Bunny beschwören"] = {
174588,
},
["Scharfrichterklinge"] = {
174589,
},
["Schwanzlaser"] = {
174590,
174591,
},
["Pestilenzspritzer"] = {
174593,
},
["Rippchen essen"] = {
174594,
},
["Hühnchen essen"] = {
174598,
174778,
197742,
243870,
370740,
403448,
},
["Sensenklinge"] = {
174599,
},
["Kiste beschwören"] = {
174602,
256909,
369529,
369805,
},
["Seele der Flamme"] = {
174604,
174612,
174623,
},
["Phantomhafte Waffen erschaffen"] = {
174605,
},
["Phantomhafte Waffen beschwören"] = {
174608,
},
["Blinder Bleichfisch"] = {
174613,
},
["Windknacker"] = {
174614,
},
["Ein würdiges Gefäß: Terokk verwandelt sich"] = {
174616,
},
["Anhängerin: Thisalee Krähe"] = {
174618,
},
["Anhängerin: Choluna"] = {
174619,
},
["Spektrales Rudel"] = {
174620,
174621,
174622,
},
["Versteinert!"] = {
174624,
200434,
461897,
},
["Spektrale Rückkehr"] = {
174625,
174626,
},
["Hochfelskarawane"] = {
174630,
176184,
},
["Resonanzkristalle"] = {
174634,
},
["Ruf überprüfen"] = {
174636,
174638,
174639,
174640,
174641,
174642,
174644,
174645,
174646,
174647,
174648,
174649,
174651,
174652,
174653,
174654,
174655,
174656,
174657,
174658,
174659,
174660,
174661,
174663,
174666,
174667,
174668,
174669,
174670,
174671,
174672,
174673,
174674,
174675,
174676,
174677,
174678,
174679,
174680,
174681,
174682,
174683,
174684,
174685,
174686,
174687,
174688,
174689,
174692,
174693,
174694,
174695,
174696,
174697,
174698,
174699,
174700,
174701,
174702,
174703,
},
["Nesingwarys verlorenes Horn"] = {
174650,
},
["Beschwörungsschriftrolle: Yu'lon, die Jadeschlange"] = {
174662,
},
["Invoke Yu'lon Visual"] = {
174691,
},
["Debug - Garrison - Spellbar - Test Walla"] = {
174705,
},
["Chili der Legion"] = {
174707,
},
["Yu'lons Belebung"] = {
174710,
174711,
},
["Betrunken."] = {
174714,
},
["Wirbelnde Äxte"] = {
174717,
174720,
264114,
264141,
266206,
1297311,
1300768,
1301203,
1301560,
},
["Teufelsbombe"] = {
174721,
174724,
174725,
181753,
229618,
229619,
229620,
229677,
229678,
233620,
},
["Scharfe Bomben fallen lassen"] = {
174726,
},
["Schusswaffe greifen"] = {
174728,
},
["Teufelsfeuerballsalve"] = {
174730,
174733,
},
["Haufen scharfer Bomben"] = {
174731,
},
["Axt ins Gesicht!"] = {
174734,
},
["Pilztumor"] = {
174735,
174739,
174741,
174742,
174743,
},
["Axterang"] = {
174744,
174757,
},
["Todesketten"] = {
174745,
174746,
174747,
174748,
},
["Brennendes Scheusal beschwören"] = {
174749,
},
["Azuka Boss Whisper"] = {
174751,
},
["Schattenflammenscheusal beschwören"] = {
174753,
},
["Arkane Sphären"] = {
174755,
174756,
},
["Bulliger Tritt"] = {
174758,
198549,
},
["Pokhars Äxte"] = {
174759,
},
["Signalhorn"] = {
174760,
329686,
350199,
},
["Rylakaura"] = {
174762,
174763,
},
["Erdstaubwolke"] = {
174764,
246785,
454926,
464653,
},
["Schreiben verbrennen"] = {
174765,
},
["Schreiben der Sargerei"] = {
174766,
},
["Kolosseumstarter"] = {
174767,
},
["Schriftrolle beschwören"] = {
174771,
174772,
},
["Abgase"] = {
174773,
174774,
468147,
468149,
468713,
1216987,
},
["Eitriger Rülpser"] = {
174775,
326175,
326177,
338679,
338706,
339347,
},
["Faulendes Stampfen"] = {
174777,
},
["Send Local Event 42929 to Headhunter"] = {
174783,
},
["Regeneratives Wachstum"] = {
174787,
},
["Coliseum Debug"] = {
174789,
},
["Kavitationsexplosion"] = {
174793,
276785,
},
["Bebende Stampede"] = {
174797,
},
["Raider Sack Cosmetic"] = {
174799,
},
["Garrison - Attack - Shadowmoon - Summon Summoning Circle Parent"] = {
174800,
},
["Beuteexplosion"] = {
174805,
175039,
175040,
175041,
},
["Leerenausstoß"] = {
174811,
207143,
1231477,
1231482,
1231483,
1233819,
1233822,
1233826,
1255368,
1264531,
1264532,
1264569,
1281383,
1282587,
1282625,
1283236,
1287354,
},
["Garrison - Attack - Shadowmoon- Summoning Circle Spawn Aura"] = {
174813,
},
["Garrison - Attack - Shadowmoon- Summoning Circle"] = {
174814,
},
["Viperlash Vignette Conversation"] = {
174815,
},
["Garrison - Attack - Shadow Council - Summon Circle - Despawn Nearby Nodes"] = {
174818,
},
["Khaanos Helm"] = {
174819,
},
["Schwarze Klaue von Sethe"] = {
174822,
},
["Garnzahnhalskette"] = {
174823,
},
["Garnisonsmagus"] = {
174827,
},
["Tanzen lernen"] = {
174828,
},
["Hearthstone-Profi"] = {
174829,
},
["Umhüllen"] = {
174830,
174831,
321392,
321396,
321397,
322174,
},
["Schwimmangriff"] = {
174836,
},
["Samenkanone"] = {
174839,
},
["Habt Dank!"] = {
174841,
},
["Reaktive Pollen"] = {
174842,
},
["Teufelslavablitzsalve"] = {
174843,
},
["Entkräftender Hieb"] = {
174844,
},
["Death Checker"] = {
174846,
},
["Der Wert im Verborgenen abbrechen"] = {
174851,
},
["Infernalischer Schlag"] = {
174858,
},
["Kerndetonation"] = {
174859,
},
["Roher mordlustiger Piranha"] = {
174862,
},
["Eier zerschlagen"] = {
174866,
174870,
175060,
},
["Transportiert Erz"] = {
174871,
450692,
},
["Feuerkanal"] = {
174883,
},
["Bonus von Tormmok: Waffenmeister"] = {
174886,
},
["Bonus von Illona: Leitendes Licht"] = {
174887,
},
["Bonus von Aeda: Ritual der Beschwörung"] = {
174889,
},
["Ihr werdet bewegt"] = {
174890,
},
["Wibsonschlag!"] = {
174891,
},
["Hinter Wibson verstecken"] = {
174895,
},
["Wibsons Zorn"] = {
174899,
},
["Instabile Schlackeminen"] = {
174900,
174901,
174902,
174903,
174910,
174911,
175199,
},
["Bonus von Delvar: Schwarzes Tor"] = {
174904,
},
["Coliseum Faction Override"] = {
174906,
},
["Garroshs Fesseln"] = {
174907,
},
["Bonus von Vivianne: Portal: Garnison"] = {
174909,
},
["Ätzrückennager herbeirufen"] = {
174912,
174929,
},
["Relikte des Kriegshymnenklans"] = {
174913,
},
["Energieschub!"] = {
174914,
238485,
239221,
239223,
239224,
239227,
},
["Tötungsbefehl: Wibson"] = {
174915,
},
["Überreste eines Kriegshymnenorcs"] = {
174918,
},
["Garrison - Attack - Intro Sound - Terrified Townie, Alliance Male"] = {
174919,
},
["Gestohlener Draeneifoliant"] = {
174920,
},
["Überreste eines Wolfswelpen"] = {
174922,
},
["Knorriger Knochen"] = {
174924,
},
["Bonus von Ishaal: Briefrabe"] = {
174927,
},
["Zusätzliches Geschoss von 'Aufspießender Wurf'"] = {
174933,
},
["Verjüngendes Wasser"] = {
174934,
},
["Säureverschlackt!"] = {
174935,
},
["Dornenmonsun"] = {
174936,
174937,
},
["Erdhaufen"] = {
174942,
271969,
},
["Überreste eines Kriegshymnenorcs beschwören"] = {
174946,
},
["Teufelsermächtigung"] = {
174947,
180785,
181831,
183207,
183783,
183784,
183900,
183903,
183906,
185300,
186675,
193744,
219336,
220095,
234069,
245642,
251467,
362994,
},
["Überreste eines Wolfswelpen beschwören"] = {
174948,
},
["Knorrigen Knochen beschwören"] = {
174949,
},
["Runenritual"] = {
174950,
},
["Fluch der Legion"] = {
174952,
181275,
181276,
183325,
},
["Diabolische Beschwörung"] = {
174953,
},
["Brüllen des Erderschütterers"] = {
174954,
},
["Garrison - Attack - Intro Sound - Shadowmoon Summoner"] = {
174960,
},
["Garrison - Attack - Intro Sound - Horde Opportunist"] = {
174963,
},
["Bonus von Leorajh: Windsprecher"] = {
174965,
},
["Unused"] = {
174966,
194092,
247820,
302140,
429884,
429886,
},
["Gewinneransage"] = {
174969,
},
["Nagrand: Taxi Node Allianz"] = {
174970,
},
["Nagrand: Taxi Node Horde"] = {
174972,
},
["Anhänger: Aknor Stahlbringer"] = {
174973,
},
["Anhänger: Krallenpriester Ishaal"] = {
174975,
},
["Instabiler Orkan"] = {
174976,
174981,
},
["Garrison - Reset Guard Race"] = {
174977,
},
["Illusion: Blutsauger"] = {
174979,
217262,
},
["Säureschlackebeschichtung"] = {
174980,
174982,
},
["Drauf und weg"] = {
174983,
196922,
462784,
462797,
1213890,
1219716,
},
["Anhänger: Leeroy Jenkins"] = {
174984,
},
["Tormmoks Schwert"] = {
174985,
175019,
},
["Bruchstückhafte Gedanken"] = {
174988,
},
["Schwarmschmettern"] = {
174989,
},
["Anhänger: Klauenwache Kurekk"] = {
174991,
},
["Schwarmblattstecher beschwören"] = {
174993,
},
["Ätzende Luft"] = {
174994,
},
["Ihr habt versagt"] = {
174995,
},
["Reinigender Strom"] = {
174996,
},
["Summender Atem"] = {
174997,
},
["Tank Healing"] = {
175000,
},
["Unkontrollierter Wuchs"] = {
175002,
175031,
175038,
},
["Verzauberte Waffe"] = {
175007,
201828,
201829,
327653,
388841,
1270098,
},
["Schlabber"] = {
175008,
175009,
282087,
290290,
},
["KRACH!"] = {
175011,
},
["Anhänger: Delvar Eisenfaust"] = {
175015,
176224,
},
["Anhänger: Leorajh"] = {
175017,
},
["Test Flask"] = {
175021,
},
["Zurückfordern"] = {
175024,
},
["Anhänger: Ziri'ak"] = {
175025,
},
["Ekelschauer"] = {
175027,
},
["Arkane Beschwörung"] = {
175028,
175029,
},
["Legendary Test Spell [INTERNAL ONLY]"] = {
175030,
},
["Vom Vorposten des Kriegsspeers zur Sturmschildfeste"] = {
175042,
177801,
},
["Arkane Überreste"] = {
175047,
175056,
233681,
233682,
233683,
1214089,
1282053,
},
["Steinerne Säule"] = {
175052,
},
["Garrison - Force Banter - Guard - Danger - Cone - [Stage 3 Intro] Shadowmoon"] = {
175053,
},
["Klettert"] = {
175054,
175063,
},
["Champion des Kolosseums"] = {
175059,
176747,
},
["Knuffen"] = {
175062,
},
["Tanzduell!"] = {
175065,
},
["Tick"] = {
175069,
274430,
},
["Illusion: Jadegeist"] = {
175070,
217266,
},
["Illusion: Frostbrand"] = {
175071,
217448,
},
["Illusion: Flammenzunge"] = {
175072,
217447,
},
["Illusion: Windzorn"] = {
175074,
217450,
},
["Gorenknabberer"] = {
175075,
},
["Illusion: Lebensgeister"] = {
175076,
217446,
},
["Illusion: Felsbeißer"] = {
175078,
217449,
},
["Knabberer untertauchen"] = {
175082,
},
["Illusion: Besserung"] = {
175085,
217264,
},
["Illusion: Flussgesang"] = {
175086,
},
["Belebte Schlacke"] = {
175088,
175089,
175091,
},
["Update Resources on Apply"] = {
175090,
},
["Schlachtstandarte des Kommandanten"] = {
175092,
175095,
},
["Belohnung"] = {
175093,
175094,
461316,
},
["Eisenhaut"] = {
175097,
},
["Besudeltes Blut"] = {
175098,
175101,
442268,
},
["Taublitz"] = {
175099,
},
["Riesige Rakete"] = {
175100,
175106,
182437,
},
["Spießstoß"] = {
175105,
},
["Persönliche Sprengladungen"] = {
175109,
175114,
175137,
182438,
182443,
182453,
182699,
},
["Schluck"] = {
175112,
385525,
385551,
385555,
388245,
388248,
454622,
},
["Sack tragen"] = {
175121,
175394,
255711,
370753,
},
["Geisterfeueratem"] = {
175124,
},
["Auf Gronnling aufsitzen"] = {
175125,
},
["Zutritt zum Kolosseum verboten"] = {
175126,
},
["Start P2 (Damaged Floor)"] = {
175127,
},
["Ausschwärmende Raketen"] = {
175128,
175130,
175131,
175133,
175134,
175138,
},
["Explosiver Schleim"] = {
175129,
175140,
175141,
},
["Ansteckende Raserei"] = {
175142,
},
["When All Is Aligned - See Quest Invis 5"] = {
175143,
},
["Klingenzermalmer"] = {
175147,
175148,
175149,
175150,
},
["Tausend Reißzähne"] = {
175151,
},
["Reißzahnraserei"] = {
175153,
},
["Bindung des Rudels"] = {
175154,
},
["Ready 2HL"] = {
175155,
},
["Schmerzhaftes Kneifen"] = {
175156,
},
["Sturmschildfeste zum Vorposten des Kriegsspeers"] = {
175157,
177799,
},
["Outcasts Exalted Quest Launch"] = {
175159,
},
["Outcasts Exalted Quest Pusher"] = {
175160,
},
["Blasenschwall"] = {
175161,
},
["Illusion: Flammen von Ragnaros"] = {
175165,
217451,
},
["Fütterungszeit!"] = {
175169,
175170,
175171,
175172,
},
["Leerenfeld"] = {
175174,
175177,
175181,
175183,
1235726,
1241841,
1241845,
},
["Zerstörung der Terrassen"] = {
175178,
178300,
},
["Saurer Boden"] = {
175179,
},
["Maraad verschwinden lassen"] = {
175180,
},
["Forcecast Summon Ore Protector - Ashran"] = {
175185,
},
["Anbruch der Dunkelheit"] = {
175191,
175193,
},
["Destruction of the Terraces - cancel scene"] = {
175198,
178295,
},
["Garrison - Standard Bearer - Horde - Summon Shieldman"] = {
175200,
},
["Garrison - Standard Bearer - Horde - Summon Shieldmaiden"] = {
175202,
},
["Wildes Festmahl"] = {
175215,
},
["Vergiftete Dolche"] = {
175236,
175240,
192376,
192380,
277989,
277990,
},
["Garrison - Standard Bearer - Alliance (self)"] = {
175237,
},
["Garrison - Standard Bearer - Alliance"] = {
175238,
},
["Lähmender Speichel"] = {
175241,
},
["Set Health (Random 65%-85%)"] = {
175248,
244972,
},
["Mit Hochdruck"] = {
175256,
},
["Ausgewachsenen Goren untertauchen"] = {
175258,
},
["Schneeballschuss"] = {
175261,
175262,
},
["Arkane Verletzung"] = {
175270,
},
["Forcecast Summon Fireweed Herb Protector - Ashran"] = {
175277,
},
["Forcecast Summon Frostweed Herb Protector - Ashran"] = {
175278,
},
["Bogenunterdrückung"] = {
175279,
},
["Forcecast Summon Talador Orchid Herb Protector - Ashran"] = {
175280,
},
["Forcecast Summon Gorgond Flytrap Herb Protector - Ashran"] = {
175281,
},
["Forcecast Summon Starflower Herb Protector - Ashran"] = {
175282,
},
["Forcecast Summon Nagrand Arrowbloom Herb Protector - Ashran"] = {
175284,
},
["Schlackebehältnis tragen"] = {
175285,
},
["Leerenrüstung"] = {
175286,
},
["Sean Whitesea Conversation"] = {
175288,
},
["Schlackebehältnis werfen"] = {
175290,
},
["Schlackenexplosion"] = {
175295,
},
["Darkness Falls: Instantly Despawn Personal Phase"] = {
175298,
},
["Atem der Glut"] = {
175302,
},
["Dark Side of the Moon: Instantly Despawn Personal Phase"] = {
175304,
},
["Azursturm"] = {
175317,
175318,
175334,
},
["Kromogs Zorn"] = {
175329,
175330,
175331,
},
["Raketengeräusche"] = {
175333,
},
["Bluthieb"] = {
175335,
178820,
438599,
472216,
1214897,
1242153,
},
["\"Seeking the Truth\" - spawn check"] = {
175357,
},
["Markerschütterndes Heulen"] = {
175358,
228204,
290720,
357123,
},
["Verzauberte Knochen"] = {
175359,
},
["Entsetzliches Klappern"] = {
175360,
},
["The Talon King: Bonus Objective Blocker Aura"] = {
175361,
},
["Sanketsu"] = {
175364,
},
["Nats Köder"] = {
175369,
},
["Scharfe Zähne"] = {
175372,
},
["Leichenprügler"] = {
175373,
},
["Bodyguard Visual"] = {
175374,
175375,
175376,
175380,
175382,
175383,
175384,
175385,
},
["Ready 1H"] = {
175387,
},
["Meerestarot"] = {
175389,
},
["Lachendes Tarot"] = {
175390,
},
["Tracking Quest - See Rexxar Quest Giver 002 (Complete Quest)"] = {
175391,
},
["Wildes Tarot"] = {
175392,
},
["Tracking Quest - See Rexxar Quest Giver 002 (Clear Quest)"] = {
175393,
},
["Auf Balkon B"] = {
175398,
},
["Auf Balkon A"] = {
175399,
},
["Eiserner Raufer"] = {
175400,
175401,
},
["Wirbelnder Lavaodem"] = {
175407,
175408,
},
["K'ures Segen"] = {
175409,
},
["Glühende Kraft"] = {
175410,
175411,
175412,
},
["Akatha Cosmetics"] = {
175413,
},
["GRABT!!!"] = {
175415,
},
["Eine clevere Verkleidung"] = {
175416,
175819,
},
["Lodernde Winde"] = {
175417,
175420,
175421,
175423,
175424,
},
["No Resurrect Aura"] = {
175422,
},
["K'aras Segen"] = {
175431,
175432,
},
["Kraftverstärkung"] = {
175439,
},
["Clear No Resurrect Aura"] = {
175440,
},
["Crushing Grip"] = {
175443,
175444,
175452,
},
["D'ores Segen"] = {
175446,
175448,
175449,
},
["Knochenmühle"] = {
175453,
175454,
204892,
204903,
},
["Salutieren"] = {
175455,
191515,
191516,
220291,
220293,
220525,
220526,
377006,
454618,
454620,
454649,
466501,
},
["Hyperverstärkung"] = {
175456,
},
["Fokusverstärkung"] = {
175457,
},
["Flammeninferno"] = {
175458,
175459,
205029,
439616,
439698,
1275858,
},
["Sklavenhelfer"] = {
175460,
},
["Sadistenschnitt"] = {
175461,
},
["Schlagstoß"] = {
175462,
},
["Sadistenwut"] = {
175463,
},
["Streicheln"] = {
175466,
175469,
224326,
255537,
261363,
277560,
293081,
312368,
321337,
327075,
333610,
333902,
337459,
339596,
340628,
346145,
356297,
358343,
358349,
358354,
358355,
358646,
359138,
366286,
366763,
366812,
366979,
367319,
373227,
375502,
381914,
382575,
382727,
383177,
383712,
384569,
384984,
386060,
389154,
389957,
390584,
391472,
391971,
392904,
394200,
405390,
406024,
410732,
427686,
428973,
431876,
438995,
456849,
457673,
457698,
467800,
470334,
473259,
473314,
1213580,
1242794,
1259154,
1260584,
1263138,
1270728,
1276762,
1291365,
1292019,
1313809,
},
["Potentes Toxin"] = {
175467,
},
["Artefakte bergen"] = {
175470,
},
["Teufelsregen"] = {
175480,
175484,
218760,
218761,
218762,
238306,
238307,
238312,
238313,
240231,
240232,
},
["Magmabrand"] = {
175481,
407354,
407357,
464362,
},
["Kampfbefehle"] = {
175482,
175485,
},
["Magmaschmetterer"] = {
175483,
},
["Teufelssignal"] = {
175487,
175488,
175489,
},
["Fahlen angreifen"] = {
175491,
175505,
},
["Fahler in der Nähe"] = {
175492,
175504,
},
["Magnarok Kill Credit"] = {
175493,
175580,
177658,
},
["Teleport to Coliseum Start"] = {
175494,
},
["Entstellte Flamme"] = {
175495,
175497,
175501,
175506,
},
["Cancel Invalid Auras"] = {
175496,
},
["Lohe der Legion"] = {
175507,
175512,
},
["Ein würdiges Gefäß: Abbrechen"] = {
175508,
},
["Leitendes Licht"] = {
175509,
175511,
175516,
181197,
181198,
293726,
293727,
294216,
294219,
294371,
1248423,
},
["Signierte Hearthstone-Karte"] = {
175513,
},
["Zu verschlingendes Ziel auswählen"] = {
175514,
},
["Player On Balcony A"] = {
175515,
},
["Player On Balcony B"] = {
175518,
},
["Die Essenz der Flamme"] = {
175519,
175600,
},
["Murlocstampede"] = {
175520,
175521,
175523,
175524,
179088,
388694,
388695,
388719,
},
["Portal: Garnison"] = {
175522,
175525,
},
["Dummy Interact (Looting)"] = {
175534,
},
["Arkane Heilung"] = {
175535,
},
["Das erste Mal in der Garnison"] = {
175536,
},
["Runter!"] = {
175537,
175538,
175889,
175890,
},
["Leerenvereinigung"] = {
175539,
},
["Firaga Kill Credit"] = {
175541,
},
["Göttlicher Eingriff"] = {
175552,
175553,
175893,
348505,
},
["Terokks Umarmung"] = {
175560,
175561,
175921,
},
["Rekindling..."] = {
175568,
},
["Ausgebrannt!"] = {
175569,
175602,
},
["Speerregen"] = {
175570,
175571,
175572,
175574,
184453,
184455,
184459,
1235596,
1235597,
1235611,
},
["Fame Jets Visual"] = {
175575,
},
["Leerenberührung"] = {
175581,
},
["Essenz der Flamme fallen gelassen"] = {
175582,
},
["Lebendiges Feuer"] = {
175583,
175585,
},
["Essenz der Flamme fallen lassen"] = {
175584,
},
["Ruf der Leere"] = {
175589,
201864,
201867,
251468,
251469,
261413,
271700,
276959,
293947,
293948,
293959,
293980,
293982,
403973,
403977,
1228192,
1228325,
1234230,
1234236,
1234237,
1234238,
1237837,
1237868,
1237869,
1237875,
1246134,
1246135,
1251405,
1251409,
1252408,
1252412,
1255462,
1255465,
1255470,
1256787,
1263866,
1263867,
1263868,
1270923,
},
["Quest Invis 18"] = {
175591,
},
["Arkonitermächtigung"] = {
175592,
},
["Ratnachschub: Seelenstärke"] = {
175595,
175669,
},
["Ratnachschub: Geschwindigkeit"] = {
175596,
175667,
},
["Ratnachschub: Erneuerung"] = {
175597,
175662,
},
["Verschlingender Sprung"] = {
175598,
},
["Besudelte Klauen"] = {
175601,
},
["Greifende Schlacke"] = {
175603,
175605,
},
["Auf in die Speerspießerfestung"] = {
175604,
},
["Aufheben..."] = {
175606,
423485,
423490,
426798,
426801,
466771,
466794,
466800,
466804,
},
["Dunkle Raserei"] = {
175607,
178586,
1303260,
1303261,
},
["Auf nach Karabor"] = {
175608,
},
["Flammenbindung lösen"] = {
175609,
},
["Arterienschlitzer"] = {
175611,
219182,
},
["Besitztümer verbrennen"] = {
175615,
},
["Frostfangzahn"] = {
175617,
},
["Tentakelschlag"] = {
175619,
228731,
231295,
231296,
231298,
245005,
267364,
267382,
267385,
271487,
271491,
271596,
277249,
303831,
303832,
304076,
304077,
304079,
304083,
313363,
341839,
343435,
406057,
406058,
456879,
456880,
456884,
1213426,
1213427,
1227280,
1227621,
1243723,
},
["Tapferkeit des Rates"] = {
175623,
},
["Tiefe tödliche Wunden"] = {
175624,
},
["Feuriger Kopfstoß"] = {
175626,
},
["Klaue der Ausgestoßenen"] = {
175630,
},
["Spottender Schädel"] = {
175632,
175639,
},
["Inspirierende Schlachtstandarte"] = {
175637,
176252,
176300,
176303,
176313,
176315,
},
["Arkanpfeil"] = {
175641,
399033,
417699,
},
["Rune der Auflösung"] = {
175648,
175654,
1236583,
1236711,
},
["Das Feuer wird Euch... entfachen?"] = {
175655,
},
["Schlacknarok"] = {
175659,
},
["Rolle tragen"] = {
175660,
},
["Das war absolut unnötig"] = {
175661,
},
["Ratnachschub"] = {
175663,
},
["Trägt explosives Erz"] = {
175670,
},
["Leerer Sack"] = {
175671,
},
["Explosives Erz"] = {
175674,
},
["Stachelschwanzschwarm"] = {
175676,
175677,
},
["Kontrolle der Natur"] = {
175682,
},
["Wilder Rückstoß"] = {
175684,
},
["Durchschlagskraft"] = {
175686,
},
["Seelenleere"] = {
175694,
175695,
175696,
175698,
},
["Verkrüppelnde Technik"] = {
175697,
},
["Smaragddrache"] = {
175700,
},
["Belagerungsexplosion"] = {
175703,
175704,
175705,
175706,
175709,
},
["Brennenden Banditen beschwören"] = {
175711,
},
["Teufelsfeuerbanditen beschwören"] = {
175712,
},
["Schattenflammenschwindler beschwören"] = {
175713,
},
["Bestohlen"] = {
175716,
175717,
175718,
},
["Toxische Eruption"] = {
175719,
175720,
175722,
175731,
175742,
395987,
395988,
1224114,
1296567,
},
["Blutflut"] = {
175721,
175723,
175728,
386357,
},
["Item - 6.0 Reputation - Frostwolf Orcs - Honored - Trinket Proc Summon Guardian"] = {
175724,
},
["Frostwolf"] = {
175725,
},
["Item - 6.0 Reputation - Council of Exarchs - Honored - Trinket Proc Summon Guardian"] = {
175732,
},
["Paladinbeschützer"] = {
175733,
},
["Item - 6.0 Reputation - Outcast Arakkoa - Honored - Trinket Proc Summon Guardian"] = {
175734,
},
["Saberonleibwächter"] = {
175735,
},
["Item - 6.0 Reputation - Steamwheedle Preservation Society - Honored - Trinket Proc Summon Guardian"] = {
175736,
},
["Der Klopper"] = {
175737,
},
["Item - 6.0 Reputation - Laughing Skull Orcs - Honored - Trinket Proc Summon Guardian"] = {
175738,
},
["Berserker des Lachenden Schädels"] = {
175739,
},
["Item - 6.0 Reputation - Sha'tari Defense - Honored - Trinket Proc Summon Guardian"] = {
175740,
},
["Golem der Sha'tar"] = {
175741,
},
["Garrison - Standard Bearer - Set New Spot (Set Guards to Ignore Combat)"] = {
175746,
},
["Große, scharfe, fiese Klauen"] = {
175747,
},
["Schlackenatem"] = {
175748,
175752,
196694,
207284,
226424,
},
["Windgefängnis."] = {
175749,
},
["Lodernder Kristall"] = {
175750,
},
["Zangenzauber"] = {
175753,
},
["Dr. Zwickys wilder Ritt"] = {
175754,
},
["Nahrungskügelchen ausgeben"] = {
175758,
175794,
},
["Tickendes Geräusch"] = {
175759,
},
["Garrison - Guard (Battle Standard)"] = {
175760,
},
["Arakkoagötze"] = {
175761,
},
["Woge der Dunkelheit"] = {
175763,
184098,
},
["Notizen eines Kartografen von Draenor"] = {
175764,
},
["Macht der Ogron"] = {
175766,
176029,
},
["6.0 Pet Battles - Pet Supplies (Bulging)"] = {
175767,
},
["Flügel der Ausgestoßenen"] = {
175771,
},
["Haufen Steine"] = {
175772,
176610,
},
["Ultra-refined Nutrient Sphere Cosmetic"] = {
175773,
},
["Edelsteine entdeckt"] = {
175777,
175778,
},
["Truhe entdeckt"] = {
175782,
175783,
},
["Aggro Slimes"] = {
175786,
},
["Draenischer Hurtigkeitstrank"] = {
175790,
175853,
},
["Arakkoaarbeiter befreien"] = {
175795,
},
["Supersatt"] = {
175797,
},
["Moral"] = {
175802,
178197,
},
["Büste"] = {
175803,
},
["Götze"] = {
175805,
},
["Halskette"] = {
175807,
},
["Hungriges Stampfen"] = {
175810,
},
["Sea Giant Temp FX"] = {
175813,
},
["Draenischer Trank der lebhaften Aktion"] = {
175817,
175867,
299260,
},
["Festmahl (KI-Zauber)"] = {
175818,
},
["Reine Wut"] = {
175821,
},
["Hammer beschwören"] = {
175822,
},
["Büste beschwören"] = {
175823,
},
["Götzen beschwören"] = {
175824,
},
["Halskette beschwören"] = {
175825,
},
["Hungriger Ansturm"] = {
175826,
175846,
354255,
354259,
465785,
465791,
},
["Apexisenergie"] = {
175838,
175843,
},
["Draenisches Elixier des Wasserwandelns"] = {
175841,
175869,
},
["Illusorische Alpträume"] = {
175847,
},
["Grulkor bei totem Herz beschwören"] = {
175852,
},
["Teleportation von Mar'gok"] = {
175855,
},
["Zerschmetternde Lava"] = {
175857,
175878,
175882,
175883,
175886,
},
["Rückeroberung von Faronaar: Auswirkungen des Buchbands der Dämonenkunde"] = {
175864,
},
["Draenischer Unsichtbarkeitstrank"] = {
175865,
},
["Draenisches Elixier der Wasseratmung"] = {
175866,
},
["Purer Wuttrank"] = {
175868,
},
["Blutdieb"] = {
175875,
175877,
},
["Alchemiegeheimnisse von Draenor"] = {
175880,
},
["Dämonische Nova"] = {
175881,
},
["Trophäe zerstören"] = {
175884,
},
["Treibende Kleidungsstücke"] = {
175885,
175908,
},
["Schatzkarte erwerben: Frostfeuer"] = {
175887,
},
["In die Grube springen"] = {
175888,
},
["Schatzkarte erwerben: Schattenmondtal"] = {
175894,
},
["Schatzkarte erwerben: Gorgrond"] = {
175895,
},
["Schatzkarte erwerben: Talador"] = {
175896,
},
["Schatzkarte erwerben: Spitzen von Arak"] = {
175897,
},
["Schatzkarte erwerben: Nagrand"] = {
175898,
},
["Rune der Auslöschung"] = {
175899,
},
["Cosmetic - Sit and Cry Breakable"] = {
175902,
},
["Flammender Schlächter"] = {
175905,
},
["Langeweileanzeige von Mar'gok"] = {
175907,
},
["Psychobombe"] = {
175909,
175927,
},
["Gorendurchbruch"] = {
175911,
175912,
},
["Hauptmannspfeife"] = {
175914,
},
["Geheimes Gespräch"] = {
175916,
},
["Schredderansturm"] = {
175917,
175918,
175919,
175923,
},
["Atem der Auslöschung"] = {
175922,
223204,
},
["Teufelskomet"] = {
175928,
175929,
175930,
175933,
176044,
176045,
176046,
},
["Gezerrte Sehnen"] = {
175934,
175935,
},
["Strapazierte Muskeln"] = {
175936,
175937,
},
["Schlacke beleben"] = {
175941,
175954,
175963,
},
["Gigaschlag"] = {
175953,
},
["Summon Nat Pagle - Draenor Fishing - Garrison Perk"] = {
175955,
},
["Bebendes Stampfen"] = {
175956,
197816,
208730,
211186,
211190,
211193,
217733,
278595,
},
["Ping Summoner"] = {
175958,
249282,
273033,
316352,
},
["Hold Potion"] = {
175959,
},
["Giftzähne"] = {
175960,
254281,
274590,
316915,
316917,
328342,
328343,
369417,
369419,
},
["Cosmetic Axe Throw"] = {
175961,
175962,
},
["Clear Quest"] = {
175965,
175966,
175967,
175968,
175970,
175971,
175972,
},
["Schlackeregen"] = {
175981,
175982,
},
["Rain of Slag Visual"] = {
175983,
175985,
},
["Dämonische Wandlung"] = {
175984,
},
["Gedrehten Dämon beschwören"] = {
175989,
},
["Großes Bier des Großen Grob"] = {
175990,
},
["Todesheuler"] = {
175992,
},
["Schwerfällige Stärke"] = {
175993,
},
["Frostfire Finale Cinematic"] = {
175994,
175995,
175996,
176929,
},
["Leerenberührter Zustand"] = {
175999,
},
["Wilde Ranken"] = {
176001,
176004,
},
["Cosmetic Axe Throw Kill"] = {
176007,
},
["Feuersäulen errichten"] = {
176008,
329419,
},
["Dämonenzorn"] = {
176009,
176932,
177888,
193439,
193440,
},
["Ungezähmte Mandragora wachsen lassen"] = {
176013,
176014,
},
["Buch der Wiedergeburt"] = {
176021,
},
["Zornig werden"] = {
176023,
176024,
241594,
},
["Lavakranz"] = {
176025,
176027,
192571,
192631,
193353,
193354,
213212,
213216,
},
["Unsichtbar"] = {
176026,
228525,
246274,
248603,
250873,
283126,
302332,
307195,
310407,
328120,
336317,
345820,
356741,
358960,
360824,
362956,
363704,
371124,
392191,
395375,
420556,
428208,
441757,
1214685,
1236599,
},
["Leerenzephir"] = {
176030,
176036,
},
["Minenarbeiterkaffee"] = {
176049,
},
["Grobs schickes Bräu"] = {
176057,
},
["Schneidergeheimnisse von Draenor"] = {
176058,
},
["Entfesselter Wahnsinn"] = {
176059,
188571,
188578,
188605,
188612,
188619,
310361,
},
["Gut erhaltene Spitzhacke"] = {
176061,
},
["Ketya Eisenschredder Quest Credit geben"] = {
176063,
},
["Finstere Sporen"] = {
176064,
251378,
251379,
251380,
252072,
252073,
252134,
},
["Phönixstoß"] = {
176066,
176086,
282039,
282043,
284388,
284389,
284390,
284392,
284561,
287163,
},
["Zurück durch die Zeit: Verwüstete Lande"] = {
176068,
},
["Player Health Watcher"] = {
176073,
},
["Anhängerin: Dunkle Waldläuferin Velonara"] = {
176075,
},
["Ziel des Turmmagiers"] = {
176076,
},
["Lichtblitz wirken"] = {
176077,
},
["Handauflegung wirken"] = {
176078,
},
["Juwelenschliffgeheimnisse von Draenor"] = {
176087,
},
["Lederverarbeitungsgeheimnisse von Draenor"] = {
176089,
},
["Schmiedegeheimnisse von Draenor"] = {
176090,
},
["Garonas Teufelsgift"] = {
176091,
},
["Phönixflammen"] = {
176098,
194466,
224637,
257541,
257542,
420182,
420183,
450463,
450506,
1251907,
1251908,
},
["Anhängerin: Hulda Schattenklinge"] = {
176101,
},
["Auf Maladaar fixieren"] = {
176102,
176103,
},
["Anweisungen"] = {
176104,
1325378,
1325584,
},
["Nicht-Rylaksuchraketen"] = {
176105,
},
["Draenischer Beweglichkeitstrank des Raufbolds"] = {
176107,
},
["Draenischer Intelligenztrank des Raufbolds"] = {
176108,
},
["Draenischer Stärketrank des Raufbolds"] = {
176109,
},
["Transformation: Dschinni"] = {
176110,
},
["Heiltonikum der Kampfgilde"] = {
176114,
230038,
},
["Verhängnisvoller Huf"] = {
176118,
326400,
},
["Stechende Sande"] = {
176119,
176461,
177462,
},
["Messerwirbel"] = {
176120,
176122,
176135,
},
["Flüchtiges Feuer"] = {
176121,
176123,
230031,
},
["Vulkanische Aktivität"] = {
176130,
176132,
176149,
},
["Immergrünpfauenküken"] = {
176137,
},
["Schildwachengefährte"] = {
176140,
},
["Gehärtete Schlacke"] = {
176141,
},
["Elementar erschlagen"] = {
176143,
},
["Ungeschützt"] = {
176145,
282055,
282056,
282057,
282058,
282059,
282060,
282062,
282063,
331989,
430199,
430240,
},
["Vulkanischer Niederschlag"] = {
176146,
176150,
},
["Kolosseumsraketenwerfer"] = {
176148,
},
["Geflüster des Wahnsinns"] = {
176151,
385481,
},
["Das Glück ist mit den Mutigen"] = {
176153,
176154,
},
["Spielercharaktere für Gratisschlange kennzeichnen"] = {
176155,
},
["Besoffen"] = {
176156,
},
["Tanaan Intro Finale Cinematic"] = {
176159,
},
["Transformation: Stacheliges Kindermädchen"] = {
176161,
},
["Zielaura des Turmmagiers"] = {
176162,
},
["Frostgebiet"] = {
176163,
176165,
176169,
},
["Uralte Rune"] = {
176164,
176216,
176229,
},
["Leerrufer beschwören"] = {
176166,
1262523,
},
["Leerrufer verschwinden lassen"] = {
176167,
},
["Voidcaller Despawn Aura"] = {
176168,
},
["Sturm geschmolzenen Feuers"] = {
176171,
176172,
176178,
176181,
176182,
176183,
},
["Stacheliges Kindermädchen"] = {
176175,
},
["Coliseum Kill Credit"] = {
176176,
176299,
},
["Gamons heldenhafter Geist"] = {
176179,
176197,
},
["Millhaus verdoppeln"] = {
176180,
176196,
},
["Erdenschmetterer"] = {
176186,
176187,
221126,
221127,
},
["Geheimnisvolles Fass"] = {
176199,
176202,
176203,
176205,
176206,
176209,
176212,
},
["Quest Complete Fight/Kill/Salute"] = {
176200,
},
["Mok'e beschwören"] = {
176201,
},
["Angriffsrolle"] = {
176210,
},
["Ungestümer Ansturm"] = {
176211,
},
["Ice Shard Cosmetic Frozen Wind"] = {
176213,
},
["Mächtig!"] = {
176214,
},
["Korb treten"] = {
176222,
},
["Trostpreis an Verlierer senden"] = {
176223,
},
["Markierung für Trostpreis"] = {
176226,
},
["Aufgeheitert"] = {
176234,
1234618,
},
["Set Gladiator Triggers"] = {
176239,
},
["Teleport: Kriegsspeer"] = {
176242,
},
["Teleport: Sturmschild"] = {
176248,
},
["Hölzerne Fäuste"] = {
176249,
},
["Schnelle Erholung"] = {
176253,
},
["Erderuption"] = {
176259,
178679,
178682,
429428,
},
["Winde von Nordend"] = {
176267,
193977,
204088,
},
["Shadow Wraith Visual"] = {
176272,
},
["Übergreifende Leere"] = {
176277,
178801,
},
["Belebende Wasser"] = {
176280,
444127,
1246664,
},
["Avianas Feder"] = {
176282,
176286,
},
["Knieschuss"] = {
176284,
},
["Controller Bunny Area Trigger"] = {
176294,
},
["Bombenschacht öffnen!"] = {
176298,
},
["Ausbrechende Geysire"] = {
176305,
176307,
176308,
176311,
176317,
},
["Wildes Peitschen"] = {
176309,
},
["Lilians Warnschild"] = {
176310,
},
["Infiltration der Sargerei"] = {
176319,
},
["Filmsequenz: Die Schlacht um Shattrath"] = {
176320,
176321,
176323,
176880,
},
["Ogerkäfigschlüssel"] = {
176324,
},
["Zeitloser Pakt"] = {
176325,
},
["Markierungsstrahl"] = {
176329,
},
["Château Migraine erstellen"] = {
176348,
},
["Würgepulver"] = {
176354,
176355,
176361,
176368,
176370,
},
["Hat Château Migraine"] = {
176372,
},
["Château Migraine"] = {
176375,
},
["Château Migraine (trinken)"] = {
176376,
},
["Château Migraine trinken"] = {
176378,
},
["Fettiger Hammel"] = {
176382,
176383,
176384,
},
["Bonus Objective Credit"] = {
176385,
176423,
176448,
176450,
},
["Zweiter Krug"] = {
176390,
},
["Kostbares blau-goldenes Zelt"] = {
176392,
},
["[DND]Upgrade Ring"] = {
176394,
176906,
177059,
177068,
177072,
177073,
178030,
178031,
178032,
178033,
178034,
178035,
178036,
178037,
178038,
},
["Schattenflammenäxte"] = {
176395,
176396,
176400,
},
["Kostbares blau-violettes Zelt"] = {
176397,
},
["Stachelhalsband"] = {
176398,
176428,
},
["Kostbares blau-grünes Zelt"] = {
176399,
},
["Eisenhautzelt"] = {
176401,
},
["Zelt der Ausgestoßenen"] = {
176402,
},
["Schlüsselring"] = {
176403,
176406,
},
["Zelt des Verzauberers"] = {
176404,
},
["Primitives Lederzelt"] = {
176405,
},
["Zelt des Erzmagiers"] = {
176408,
},
["Zelt des Schlägers"] = {
176409,
},
["Umschlingende Ranken"] = {
176410,
178118,
207908,
284458,
284476,
362183,
387038,
},
["Robustes Zelt"] = {
176411,
},
["Zelt des Kreuzfahrers"] = {
176412,
},
["Blutelfenzelt"] = {
176413,
},
["Hochelfenzelt"] = {
176414,
},
["Todeswebers Zelt"] = {
176415,
},
["Flickenzelt"] = {
176416,
},
["Elunes Zuflucht"] = {
176417,
},
["Rückzugsstätte von Orgrimmar"] = {
176418,
},
["Einfaches Zelt"] = {
176420,
},
["Erschreckend flauschiges Zelt"] = {
176421,
},
["Verziertes Allianzzelt"] = {
176422,
},
["Verziertes Hordezelt"] = {
176424,
},
["Zelt des Voodoodoktors"] = {
176425,
},
["Mit Stacheln versehenes Nomadenzelt"] = {
176426,
},
["Moroes' berühmte Politur"] = {
176438,
},
["Ende der Zeit"] = {
176439,
},
["Schattenflammenscheiterhaufen"] = {
176440,
176441,
176442,
176445,
176446,
176449,
},
["World - No Pants, no Belt, no shirt"] = {
176443,
},
["Ätzender Atem"] = {
176444,
176707,
298768,
298769,
1296957,
1301491,
1301493,
1303103,
},
["Ranzige Krallen"] = {
176451,
176454,
},
["Clear Mage Bonus Objective Auras"] = {
176452,
},
["Clear Bonus Priest Objective Credit"] = {
176453,
},
["Apfel werfen"] = {
176457,
277339,
277938,
1284615,
},
["Ein Zeichen in der Zeit"] = {
176459,
},
["Kybs törichte Beharrlichkeit"] = {
176460,
},
["Ein Kräuseln in der Zeit"] = {
176464,
},
["Arkane Supernova"] = {
176465,
176642,
177569,
},
["Arkane Manipulation"] = {
176466,
},
["Die letzten Schritte - Abbrechen"] = {
176477,
176478,
},
["Solargefängnis"] = {
176479,
},
["Interaktion mit Zeichentisch"] = {
176480,
176723,
},
["Dämonenkonfrontation: Abbrechen"] = {
176481,
},
["Kombinieren"] = {
176482,
176483,
176484,
176485,
176486,
176487,
176488,
176489,
176490,
176491,
176791,
176934,
319109,
351843,
420286,
463482,
1242050,
1250167,
1250183,
1254539,
1255825,
1255826,
1255827,
1255828,
1276358,
},
["Draenorlieferschein"] = {
176513,
},
["Giftausbruch"] = {
176515,
221363,
221371,
},
["Spawn Spell Flames"] = {
176520,
},
["Aus den Schatten"] = {
176523,
176524,
184918,
192428,
192431,
192432,
192434,
192439,
193642,
209240,
320003,
},
["Wachsende Schatten"] = {
176525,
176533,
185314,
197551,
197578,
212267,
213395,
213397,
213411,
213576,
213583,
216870,
216871,
216872,
216873,
216875,
226312,
1271702,
},
["Schattenhafte Formen"] = {
176529,
176530,
},
["Pläne sammeln"] = {
176531,
},
["Schlachtpläne der Sargerei"] = {
176532,
},
["Schattenhafte Form"] = {
176534,
176536,
176541,
1219514,
},
["Kodex öffnen"] = {
176535,
},
["Augen des Abgrunds"] = {
176537,
},
["Gaze Range Indicator"] = {
176539,
},
["Schattenklauen"] = {
176542,
183946,
183948,
183952,
260019,
307545,
310129,
314903,
314904,
315880,
315881,
321249,
337246,
373509,
374273,
},
["Wegelagerer der Eisernen Horde beschwören"] = {
176547,
176557,
176558,
},
["Garrison - Invasion - Assign Score Credit - Bronze"] = {
176550,
},
["Garrison - Invasion - Assign Score Credit - Silver"] = {
176551,
},
["Garrison - Invasion - Assign Score Credit - Gold"] = {
176553,
},
["Orc Male Spawn (Emerge)"] = {
176554,
176555,
},
["Gesucht: Ihr"] = {
176556,
176562,
176564,
},
["Hurtige Winde"] = {
176559,
},
["Wegelagerer der Eisernen Horde präventiv beschwören"] = {
176561,
},
["Rauch beschwören (Löwengeist)"] = {
176563,
},
["Anhänger: Millhaus"] = {
176571,
},
["Cosmetic - Sit Chair Low (Lower/Upper Body - High/Low Priority) (Anim Kit)"] = {
176572,
},
["Transition Visuals"] = {
176576,
176578,
176579,
176580,
176581,
176582,
176583,
176584,
},
["Wächter der Schmiede"] = {
176588,
},
["Berührung der Naaru"] = {
176594,
180670,
},
["Feuerzorntotem"] = {
176595,
},
["Verbrennungsnova"] = {
176605,
176608,
},
["Schwefelsäure"] = {
176606,
},
["Eisensplitter"] = {
176607,
},
["Rostiger Splitter"] = {
176609,
},
["Fumarole"] = {
176611,
176612,
176613,
176614,
},
["Geheiligte Nova"] = {
176617,
176636,
176667,
1295033,
},
["Schwefelsäurepfütze"] = {
176622,
176623,
},
["Ausweidender Stoß"] = {
176628,
176631,
},
["Flammenwerfer des Schwarzfelsklans"] = {
176632,
176653,
176686,
177381,
177627,
177908,
},
["Unvergleichliche Brutalität"] = {
176633,
},
["Geheiligter Ansturm"] = {
176637,
176638,
},
["Zuspruch der Schmiede"] = {
176644,
},
["Netheranziehung"] = {
176646,
176647,
176684,
},
["Push Corpse to Aftermath Phase"] = {
176650,
176651,
},
["Debug"] = {
176654,
176656,
176657,
176658,
176771,
176772,
176774,
176775,
318134,
344092,
451009,
},
["Lavazorn beschwören"] = {
176663,
176664,
369129,
},
["Li-La-Launeschädel"] = {
176665,
},
["Kitzeltotem"] = {
176668,
176669,
},
["Titanenkugel"] = {
176674,
411512,
474730,
},
["Tropfen des Himmels"] = {
176675,
176677,
176680,
},
["Dämonisches Auge"] = {
176678,
1238810,
},
["Schild der Naaru"] = {
176679,
},
["Seeleninhalation"] = {
176681,
176699,
176700,
178485,
178489,
178602,
},
["Summon Leorajh Actor"] = {
176682,
},
["Kraftvolles Stampfen"] = {
176683,
336666,
336667,
336668,
336669,
},
["Göttliches Schmettern"] = {
176689,
176694,
},
["Göttlich"] = {
176690,
},
["Verteidigungskristall von Shattrath"] = {
176692,
},
["Verteidigungssystem von Shattrath"] = {
176693,
176697,
},
["Knochenfragmente"] = {
176695,
259479,
},
["Tier 1 Kill Credit"] = {
176698,
},
["Kette rechts"] = {
176703,
},
["Kette links"] = {
176705,
},
["Verteidigungskristall von Shattrath beschwören"] = {
176706,
},
["Explosive eiserne Sterne"] = {
176714,
},
["Explosiver eiserner Stern"] = {
176717,
176746,
177472,
},
["Gorgrond Finale"] = {
176740,
176741,
176743,
},
["Kreischaura"] = {
176744,
},
["Schwarzer Wirbelwind"] = {
176750,
},
["Kristall"] = {
176751,
176752,
176754,
176757,
176769,
176770,
176861,
176862,
176863,
195987,
423967,
1243781,
1246077,
},
["Die Brennende Klinge"] = {
176755,
},
["Goren-\"Stamm\"-Walze"] = {
176759,
},
["Eisensternkugel"] = {
176762,
},
["Einschlag!"] = {
176763,
},
["Championstein"] = {
176764,
},
["Flüchtige Explosion!"] = {
176765,
},
["Riskanter Rückruf"] = {
176766,
},
["Energiefeld"] = {
176778,
230292,
245082,
389180,
389181,
},
["ACHTUNG!"] = {
176781,
},
["Lebensenergie"] = {
176783,
177479,
178073,
257673,
},
["Schmerzfeld"] = {
176784,
},
["Seelenretter"] = {
176785,
176787,
},
["Portal: Ashran"] = {
176792,
},
["Verjüngungsenergie"] = {
176793,
177480,
},
["Segen der Geister"] = {
176798,
},
["Feuriger Aufschlag"] = {
176800,
176803,
176804,
},
["Quest Complete: 37318"] = {
176801,
},
["Nach Ashran teleportieren - Horde"] = {
176802,
},
["Quest Accept: 37318"] = {
176808,
},
["Anstupsen"] = {
176821,
310063,
310072,
422595,
422668,
422669,
},
["Andenken an die Ahnen"] = {
176832,
},
["Generic Play Temp Mono"] = {
176834,
},
["Fate of Karabor Music Timer"] = {
176835,
},
["Yrel Conversation"] = {
176838,
178710,
},
["Kein Hammer"] = {
176839,
},
["Jewelcrafting Quest Reward Amounts"] = {
176844,
},
["Sporen"] = {
176847,
405648,
405649,
1294524,
},
["Sporenspray"] = {
176848,
333832,
},
["Bösartiges Schmettern"] = {
176851,
176852,
176854,
176855,
},
["Monströse Ranken"] = {
176856,
176857,
176858,
176860,
},
["Zorn des Himmels"] = {
176866,
176867,
176868,
176870,
176871,
232859,
232860,
232861,
421558,
},
["Makelloser Widerstand"] = {
176869,
},
["Fünften Hinweis spielen"] = {
176872,
},
["Spannschraubenschrecken"] = {
176873,
},
["Sicht des Zyklopen"] = {
176876,
},
["Garrison - Attack - Ambient Light - Ogres"] = {
176877,
},
["Lub-Dub"] = {
176878,
},
["Ätzende Heilung"] = {
176879,
},
["Turbulentes Emblem"] = {
176881,
},
["Turbulenter Fokussierkristall"] = {
176882,
},
["Turbulente Phiole des Toxins"] = {
176883,
},
["Turbulentes Relikt der Verlogenheit"] = {
176884,
},
["Turbulentes Siegel des Trotzes"] = {
176885,
},
["Auf Yrel fixieren"] = {
176886,
},
["Verärgerter Braufestbrief"] = {
176887,
},
["Hearthstone-Spielbrett"] = {
176888,
},
["Goldene Hearthstone-Karte: Lord Jaraxxus"] = {
176889,
},
["Siegerhand"] = {
176890,
},
["Finale Cinematic"] = {
176892,
177097,
177100,
177106,
177107,
},
["Stachel beschwören"] = {
176893,
282200,
},
["Farondis' Aufzeichnungen"] = {
176894,
177080,
},
["Siegesflagge der Allianz"] = {
176895,
},
["Siegesflagge der Horde"] = {
176896,
},
["Siegesflagge des Kriegsherrn"] = {
176897,
},
["Gnombobulator"] = {
176898,
},
["Banner des Gladiators"] = {
176899,
176900,
},
["Banner des Kriegsfürsten"] = {
176901,
},
["Zischknalls Torheit"] = {
176903,
},
["Item - Attacks Proc Mastery [Fizzlebang's Folly]"] = {
176904,
},
["Superklebrige Glitzerbombe"] = {
176905,
},
["Decontamination Credit"] = {
176908,
},
["Bajherischer Armreif"] = {
176912,
},
["Item - Attacks Proc Strength [Bajheric Bangle]"] = {
176913,
},
["Immergrüner Dornenhibiskus"] = {
176914,
},
["Item - Attacks Proc Haste [Everblooming Thorny Hibiscus]"] = {
176915,
},
["Gezahnter Dolch"] = {
176916,
},
["Pajeet-Novs ewiges Rätsel"] = {
176917,
},
["Item - Attacks Proc Agility [Pajeet-Nov's Perpetual Puzzle]"] = {
176918,
},
["Abrichter Darmac (Winterhauch)"] = {
176919,
},
["Flammenbändigerin Ka'graz (Winterhauch)"] = {
176920,
},
["Der fröhliche Schlächter"] = {
176921,
},
["Kommandant Tharbek (Winterhauch)"] = {
176922,
},
["Ner'zhul (Winterhauch)"] = {
176923,
},
["Oshir (Winterhauch)"] = {
176924,
},
["Gug'rokk (Winterhauch)"] = {
176925,
},
["Seelenbinderin Nyami (Winterhauch)"] = {
176926,
},
["Talmielekkstatue"] = {
176928,
},
["Item - Attacks Proc Versatility [Bronzed Elekk Statue]"] = {
176930,
},
["Formidabler Fangzahn"] = {
176935,
},
["Item - Attacks Proc Mastery [Formidable Fang]"] = {
176936,
},
["Formidables Relikt des Blutes"] = {
176937,
},
["Item - Attacks Proc Haste [Formidable Relic of Blood]"] = {
176938,
},
["Formidabler Krug der Verdammnis"] = {
176939,
},
["Item - Attacks Proc Mastery [Formidable Jar of Doom]"] = {
176940,
},
["Formidable Kugel der Fäulnis"] = {
176941,
},
["Item - Attacks Proc Mastery [Formidable Orb of Putrescence]"] = {
176942,
},
["Formidabler Rauchbrenner des Glaubens"] = {
176943,
},
["Item - Attacks Proc Haste [Formidable Censer of Faith]"] = {
176944,
},
["Delvar Eisenfaust"] = {
176948,
},
["Rangari Kaalya"] = {
176949,
},
["Rangari Chel"] = {
176950,
},
["Roona"] = {
176951,
},
["Meisterkonstrukteur Romuul"] = {
176952,
},
["Verteidigerin Onaala"] = {
176953,
},
["Konstrukteur Andren"] = {
176954,
},
["Shelly Hamby"] = {
176955,
},
["Qiana Mondschatten"] = {
176956,
},
["Daleera Mondfang"] = {
176957,
},
["Rulkan"] = {
176958,
},
["Fiona"] = {
176959,
},
["Admiral Taylor"] = {
176960,
},
["Beschützerin Illona"] = {
176961,
},
["Fleischklops"] = {
176962,
231702,
},
["Dagg"] = {
176963,
},
["Nat Pagle"] = {
176964,
},
["Erzmagier Vargoth"] = {
176965,
},
["Phylarch der Immergrüne"] = {
176966,
},
["Aknor Stahlbringer"] = {
176967,
},
["Tormmok"] = {
176969,
},
["Blook"] = {
176970,
},
["Millhaus Manasturm"] = {
176971,
220213,
},
["Lantresor von der Klinge"] = {
176972,
},
["Goldmähne"] = {
176973,
260175,
},
["Abu'gar"] = {
176975,
},
["Item - Attacks Proc Versatility [Mote of the Mountain]"] = {
176976,
},
["Croman"] = {
176977,
},
["Makelloser lebender Pilz"] = {
176978,
},
["Item - Attacks Proc Critical Strike [Immaculate Living Mushroom]"] = {
176979,
},
["Herz des Zorns"] = {
176980,
},
["Item - Attacks Proc Haste [Heart of the Fury]"] = {
176981,
},
["Steinherzgötze"] = {
176982,
},
["Item - Attacks Proc Critical Strike [Stoneheart Idol]"] = {
176983,
},
["Medaillon des Schwarzherzvollstreckers"] = {
176984,
},
["Kimzee Quetschpfeife"] = {
176985,
},
["Kurekk"] = {
176986,
},
["Item - Attacks Proc Haste [Blackheart Enforcer's Medallion]"] = {
176987,
},
["Krallenpriester Ishaal"] = {
176988,
},
["Ziri'ak"] = {
176990,
},
["Leorajh"] = {
176991,
},
["Genussbot 8000"] = {
176992,
},
["Seelenbinderin Tuulani"] = {
176993,
},
["Ahm"] = {
176994,
},
["Leeroy Jenkins"] = {
176996,
},
["Choluna"] = {
176997,
},
["Thisalee Krähe"] = {
176998,
235500,
235501,
235502,
235503,
239109,
239110,
292100,
},
["Alexi Barov"] = {
176999,
},
["Weldon Barov"] = {
177000,
},
["Penny Kloppertopp"] = {
177002,
},
["Glirin"] = {
177003,
},
["Bruto"] = {
177004,
},
["Grubenkämpfer Vaandaam"] = {
177005,
},
["Geist des knochigen Xais"] = {
177006,
},
["Rangari Erdanii"] = {
177007,
},
["Kleriker Maluuf"] = {
177008,
},
["Karg Blutfuror"] = {
177009,
},
["Professorin Teufelsflamme"] = {
177010,
},
["Morgensucher Rukaryx"] = {
177011,
},
["Kicherknochen"] = {
177012,
},
["Verteidigerin Heluun"] = {
177013,
},
["Dunkle Waldläuferin Velonara"] = {
177014,
},
["Hulda Schattenklinge"] = {
177015,
},
["Magister Krelas"] = {
177017,
},
["Magistra Serena"] = {
177018,
},
["Vivianne"] = {
177019,
},
["Lokra"] = {
177020,
},
["Klingenmeisterin Na'Shra"] = {
177021,
},
["Gronnjäger Rokash"] = {
177022,
},
["Mulverick"] = {
177024,
},
["Ka'la"] = {
177025,
},
["Olin Umberfell"] = {
177027,
},
["Schattenjäger Rala"] = {
177028,
},
["Kaz die Kreischende"] = {
177029,
},
["Benjamin Gibb"] = {
177030,
},
["Aeda Morgenglanz"] = {
177031,
},
["Blutige Drachenwirbeltrophäe"] = {
177035,
},
["Item - Attacks Proc Haste [Meaty Dragonspine Trophy]"] = {
177036,
},
["Velen's Memorial [INTERNAL ONLY]"] = {
177037,
},
["Ausgewogenes Schicksal"] = {
177038,
},
["Item - Attacks Proc Mastery [Balanced Fate]"] = {
177039,
},
["Tectus' Herzschlag"] = {
177040,
},
["Item - Attacks Proc Critical Strike [Tectus' Beating Heart]"] = {
177041,
},
["Kreischende Geister"] = {
177042,
},
["Verzaubergeheimnisse von Draenor"] = {
177043,
},
["Item - Attacks Proc Mastery [Screaming Spirits]"] = {
177044,
},
["Inschriftengeheimnisse von Draenor"] = {
177045,
},
["Heulende Seele"] = {
177046,
},
["Item - Attacks Proc Critical Strike [Howling Soul]"] = {
177047,
},
["Item - Attacks Proc Haste [Instability]"] = {
177052,
},
["Starrendes Auge"] = {
177053,
297314,
297316,
297811,
297843,
359625,
},
["Ingenieursgeheimnisse von Draenor"] = {
177054,
},
["Item - Attacks Proc Versatility [Gazing Eye]"] = {
177055,
},
["Schmelzofen"] = {
177056,
194487,
194522,
375510,
},
["Item - Attacks Proc Mastery [Blast Furnace]"] = {
177057,
},
["Wives and Family [INTERNAL ONLY]"] = {
177058,
},
["Quietsch quietsch"] = {
177060,
},
["Item - Attacks Proc Spirit [Squeak Squeak]"] = {
177062,
},
["Item - Attacks Proc Critical Strike [Elemental Shield]"] = {
177064,
},
["Tier 3 Kill Credit"] = {
177069,
},
["Einführung der Abschlussfilmsequenz von Tanaan"] = {
177078,
177079,
},
["Strömende Schlacke"] = {
177083,
},
["Reinigender Dampf"] = {
177087,
},
["Flinker Dolchwurf"] = {
177094,
},
["Lebenskraft des Schmiedemeisters"] = {
177096,
},
["Hammerschläge"] = {
177099,
},
["Gerechtigkeit für Thrall: Videosequenz in Szenario mit Teleport abspielen"] = {
177101,
},
["Bricht!"] = {
177103,
},
["Special - Expansion Post-Launch Patch Quest Launch [DND] - JSB"] = {
177111,
},
["Klarschussaura"] = {
177112,
},
["Wildtier rufen"] = {
177129,
177136,
178409,
261913,
261919,
},
["Göttliche Reinheit"] = {
177146,
},
["Gladiatorensprung"] = {
177148,
177149,
177151,
},
["Schnelligkeit des Verheerers"] = {
177153,
177156,
177162,
},
["Barbarisches Heilmittel"] = {
177154,
},
["GEWALTIGER Tritt!"] = {
177157,
},
["Weißglut des Erzmagiers"] = {
177159,
177160,
177161,
},
["Item - Attacks Proc Archmage's Incandescence"] = {
177163,
},
["Segen von Kor'lok"] = {
177164,
},
["Klingenwirbelsturm"] = {
177165,
177167,
177465,
177473,
177547,
178795,
178796,
178797,
178798,
},
["Item - Attacks Proc Archmage's Greater Incandescence"] = {
177171,
},
["Große Weißglut des Erzmagiers"] = {
177172,
177175,
177176,
},
["Zeitstampfer"] = {
177179,
},
["Weltenbrecher werfen"] = {
177183,
177184,
177186,
},
["Schwefelspucke"] = {
177185,
},
["Schwerttechnik"] = {
177189,
},
["Morketh Klingenschrei"] = {
177190,
},
["Miall"] = {
177191,
},
["Beschützermedaillon der Sha'tar"] = {
177192,
},
["Beschützerin der Sha'tar"] = {
177193,
},
["Beschützer der Sha'tar"] = {
177194,
177195,
},
["Magma Elemental Spawn Cosmetic"] = {
177196,
178451,
},
["Taunt Flag Targeting Alliance"] = {
177197,
},
["Taunt Flag Targeting Horde"] = {
177198,
},
["Taunt Flag Targeting Warlord"] = {
177199,
},
["Taunt Flag Alliance"] = {
177200,
},
["Spottflagge - Horde"] = {
177201,
},
["Spottflagge - Kriegsherr"] = {
177202,
},
["Mal des Kopfjägers"] = {
177203,
},
["Fledermausgefährten beschwören"] = {
177204,
},
["Überladenen Verwüster herstellen"] = {
177205,
},
["Weg der Leere"] = {
177206,
},
["Botanitarnung"] = {
177207,
},
["Überladene Belagerungsmaschine herstellen"] = {
177208,
},
["Weg der Flammen der Leere"] = {
177211,
},
["Albinoschimärling"] = {
177212,
},
["Weg der Flamme"] = {
177214,
201909,
210621,
},
["Kaliriküken"] = {
177215,
},
["Zwergkuh"] = {
177216,
},
["Schnapper"] = {
177217,
},
["Junger Talbuk"] = {
177218,
},
["Hüfchen"] = {
177219,
},
["Nethaeras Licht"] = {
177220,
184978,
},
["Schelmischer Zephir"] = {
177221,
},
["Verspielter Frostkin"] = {
177222,
},
["Glitschschockaal"] = {
177223,
},
["Lachender Steinkin"] = {
177224,
},
["Kichernde Flamme"] = {
177225,
},
["Distelstrauchknospe"] = {
177226,
},
["Sonnenfeuerkaliri"] = {
177227,
},
["Todesstachelskorpid"] = {
177228,
},
["Sandpanzerrassler"] = {
177229,
},
["Zunderwelpe"] = {
177230,
},
["Falscher Knöchelhauer"] = {
177231,
},
["Argi"] = {
177232,
},
["Slurf"] = {
177233,
},
["Grommloc"] = {
177234,
},
["Klippenhufkitz"] = {
177235,
},
["Zunderweberspinnling"] = {
177236,
},
["Spiegelpanzersandkrabbler"] = {
177237,
},
["Knochenschlange"] = {
177238,
},
["Tinti"] = {
177239,
},
["Junger Oktopus"] = {
177240,
},
["Poro"] = {
177241,
},
["Barnaby"] = {
177242,
},
["Käpt'n Fips"] = {
177243,
},
["Käpt'n Klack"] = {
177244,
},
["Flammen des Wegs der Flammen"] = {
177245,
},
["Überladene Belagerungsmaschine"] = {
177246,
},
["Überladener Verwüster"] = {
177247,
},
["Schlag in die Magengrube"] = {
177248,
},
["Abandon Scenario Quest"] = {
177249,
},
["Trainingsschuhe"] = {
177250,
},
["Pfeife herstellen"] = {
177251,
177252,
177253,
177254,
177255,
177256,
},
["Stützräder"] = {
177257,
},
["Riesiger Ogerkopf"] = {
177258,
},
["Entsetzliche Säure"] = {
177260,
},
["Magische Irreführung"] = {
177261,
},
["Seelenschnitter"] = {
177262,
180435,
206232,
206986,
208229,
208830,
211109,
220957,
221064,
221065,
227070,
227293,
227294,
},
["Seelenweben"] = {
177263,
260300,
260301,
260302,
1219037,
1219040,
1219052,
1219053,
1239988,
},
["Beweglichkeit der Arakkoa"] = {
177265,
},
["Verbessertes Meucheln"] = {
177266,
319949,
},
["Heroische Proklamation"] = {
177267,
},
["Immergrüner Flor"] = {
177270,
},
["Gliedmaßenspalter"] = {
177271,
177577,
},
["Titanische Verteidigung"] = {
177272,
},
["Hydrokracher 10000"] = {
177275,
177276,
177277,
},
["Zauber 1"] = {
177294,
},
["Zauber 2"] = {
177295,
},
["Zauber 3"] = {
177296,
},
["Reich der Leere"] = {
177297,
244061,
244620,
},
["Zauber 5"] = {
177298,
},
["Zauber 6"] = {
177299,
},
["Zauber 7"] = {
177300,
},
["Bildnis benutzen"] = {
177301,
},
["Bildnis herstellen"] = {
177302,
},
["Schattenbeerensaft"] = {
177304,
},
["Leerenlaterne"] = {
177305,
},
["Kleintierabwehrkanone"] = {
177309,
},
["Ancestral Dialog Aura"] = {
177313,
},
["AoE - Dummy - 60"] = {
177316,
},
["Camera Shake - Large"] = {
177317,
201795,
201797,
209055,
},
["Felsexplosion"] = {
177318,
1303963,
},
["Flammengeysir"] = {
177320,
},
["Wasserfallnebel"] = {
177321,
},
["TEST - DND"] = {
177322,
177323,
177324,
177325,
177326,
177327,
},
["Quest Complete - Ping Questgiver"] = {
177329,
},
["Auge von Shirrak"] = {
177342,
},
["On Abandon \"On Ebon Wings\""] = {
177343,
},
["Award Loot - PvP - Skirmish - Winner"] = {
177346,
},
["Award Loot - PvP - Skirmish - Loser"] = {
177347,
},
["Wildpilz beschwören"] = {
177348,
177349,
},
["Illusion entfernen"] = {
177355,
},
["Echteisenabzug"] = {
177363,
},
["Schwarzfelszüge"] = {
177364,
},
["Dessicus Spawn Visual"] = {
177372,
},
["Repair [DNT]"] = {
177373,
},
["Activate [DNT]"] = {
177382,
177383,
177384,
177385,
227105,
},
["Lower Crucible Ready [DNT]"] = {
177386,
177387,
},
["Blast Wave [DNT]"] = {
177388,
},
["Torment [DNT]"] = {
177389,
},
["Artefakte gesammelt"] = {
177393,
},
["Loading [DNT]"] = {
177397,
},
["[DO NOT LOCALIZE] Irrefutable Challenge Test"] = {
177398,
},
["[DO NOT LOCALIZE] Irrefutable Challenge Effect"] = {
177401,
},
["No Activation [DNT]"] = {
177408,
},
["Fire Pillar Yell 01"] = {
177411,
},
["Fire Pillar Yell 02"] = {
177412,
},
["Fire Pillar Yell 03"] = {
177413,
},
["Impale Yell"] = {
177414,
},
["Berserker Rush Yell"] = {
177415,
},
["_JKL Invisible test aura23"] = {
177418,
},
["Freezing Trap Targeting Spell"] = {
177419,
},
["Rabengestalt"] = {
177425,
187983,
229645,
},
["Murloc beschwören"] = {
177765,
202718,
296391,
1292066,
1292068,
},
["Garrison - Summon Lightning Strike, MANY"] = {
177426,
},
["Federfall"] = {
177430,
230477,
245071,
335675,
378153,
1235339,
1246024,
},
["Contained [DNT]"] = {
177434,
178719,
178720,
178721,
178722,
178723,
178724,
178725,
178726,
178727,
178728,
378388,
},
["Garrison - Remove Follower on Patrol"] = {
177435,
},
["Is Sitting"] = {
177436,
},
["Dunkelseherkuppe"] = {
177437,
},
["Pfeife für Reittierausbildung: Talbuk"] = {
177440,
},
["Pfeife für Reittierausbildung: Grollhuf"] = {
177441,
},
["Pfeife für Reittierausbildung: Eber"] = {
177442,
},
["Pfeife für Reittierausbildung: Flussbestie"] = {
177443,
},
["Pfeife für Reittierausbildung: Elekk"] = {
177444,
},
["Pfeife für Reittierausbildung: Wolf"] = {
177445,
},
["Sande der Zeit beschwören"] = {
177447,
177448,
177463,
177620,
},
["Learn Blueprints - Max Level Cheat Only"] = {
177449,
},
["Borkus unterbrechen"] = {
177450,
},
["Max Level Cheater Realm Aura - ONLY MAX LEVEL BETA (JP3)"] = {
177451,
},
["Award Loot - PvP - Battleground - Loser - Silver"] = {
177453,
},
["Freundlich gegenüber den Elfen der Ertränkten Gärten"] = {
177456,
},
["Kill Credit 1"] = {
177457,
},
["Letzter Ritus"] = {
177459,
266207,
},
["Garrison - Attack - Summon Wounded Defender Kill Credit"] = {
177464,
},
["Kill Credit 2"] = {
177468,
},
["Kill Credit 3"] = {
177469,
},
["Let Sleeping Giants Lie: Sleepy Dhow's Guardian Aura - Success"] = {
177471,
},
["Loading End [DNT]"] = {
177482,
},
["Garrison - Attack - Summon Hungry Goren Kill Credit"] = {
177486,
},
["Einstürzender Boden"] = {
177487,
},
["Gaks Quecksilbertinktur"] = {
177488,
177821,
},
["Avatar of Terokk Visual"] = {
177490,
},
["Jaluks Ingwerlimonade"] = {
177491,
177841,
},
["Tracking Quest - See Qiana Moonshadow - Follower Quest (Complete Quest)"] = {
177492,
},
["Tracking Quest - See Qiana Moonshadow - Follower Quest (Clear Quest)"] = {
177493,
},
["Friskys Feuerwasser"] = {
177495,
},
["Apfelmost der Grom'kar"] = {
177496,
177836,
},
["Kill Credit: Use Banner"] = {
177498,
},
["Summon Qiana Moonshadow - Garrison Intro - Complete Delegating Draenor"] = {
177499,
},
["Trigger Multispells - Complete quest - 34692 (Delegating on Draenor)"] = {
177500,
},
["Kargath Bladefist Bonus Loot"] = {
177503,
},
["Butcher Bonus Loot"] = {
177504,
},
["Tectus Bonus Loot"] = {
177505,
},
["Brackenspore Bonus Loot"] = {
177506,
},
["Twin Ogron Bonus Loot"] = {
177507,
},
["Ko'ragh Bonus Loot"] = {
177508,
},
["Imperator Mar'gok Bonus Loot"] = {
177509,
},
["Gruul Bonus Loot"] = {
177510,
},
["Oregorger Bonus Loot"] = {
177511,
},
["Blast Furnace Bonus Loot"] = {
177512,
},
["Hans'gar & Franzok Bonus Loot"] = {
177513,
},
["Flamebender Ka'graz Bonus Loot"] = {
177515,
},
["Kromog Bonus Loot"] = {
177516,
},
["Beastlord Darmac Bonus Loot"] = {
177517,
},
["Operator Thogar Bonus Loot"] = {
177518,
},
["The Iron Maidens Bonus Loot"] = {
177519,
},
["Blackhand Bonus Loot"] = {
177520,
},
["Kargath Bladefist Bonus"] = {
177521,
},
["Butcher Bonus"] = {
177522,
},
["Tectus Bonus"] = {
177523,
},
["Brackenspore Bonus"] = {
177524,
},
["Twin Ogron Bonus"] = {
177525,
},
["Ko'ragh Bonus"] = {
177526,
},
["Imperator Mar'gok Bonus"] = {
177528,
},
["Gruul Bonus"] = {
177529,
},
["Oregorger Bonus"] = {
177530,
},
["Blast Furnace Bonus"] = {
177531,
},
["Hans'gar & Franzok Bonus"] = {
177533,
},
["Flamebender Ka'graz Bonus"] = {
177534,
},
["Kromog Bonus"] = {
177535,
},
["Beastlord Darmac Bonus"] = {
177536,
},
["Operator Thogar Bonus"] = {
177537,
},
["The Iron Maidens Bonus"] = {
177538,
},
["Blackhand Bonus"] = {
177539,
},
["Let Sleeping Giants Lie: Summon Sleepy Dhow - Success"] = {
177540,
},
["Rankenbestie wachsen lassen"] = {
177541,
177542,
},
["Iyunpusteln"] = {
177543,
177544,
177545,
},
["Heilsalbe"] = {
177563,
177564,
342277,
},
["Bluttoxin"] = {
177576,
},
["Elekk fressen"] = {
177580,
},
["Auferstandene Geister einfangen"] = {
177583,
},
["Auferstandenen Geist einfangen"] = {
177584,
},
["Eingefangene auferstandene Geister"] = {
177585,
},
["Ducken"] = {
177586,
262090,
292042,
310175,
330722,
365210,
423472,
1303864,
},
["Garrison - Attack - Flame Tank Spawn Sound"] = {
177588,
},
["Magma Channeling [INTERNAL ONLY]"] = {
177589,
},
["Plötzliche Klarheit"] = {
177594,
},
["Kopf oder Zahl"] = {
177597,
367464,
},
["Eissplitter beschwören"] = {
177598,
177599,
},
["Taschenflugmaschine beschwören"] = {
177610,
177611,
},
["100X Horde 99 Currency Turn-in"] = {
177612,
},
["Niedere Sande der Zeit"] = {
177619,
},
["Despawn Time Bombs"] = {
177624,
},
["Brandheiß"] = {
177625,
375838,
375840,
375841,
400441,
},
["Flammenwerfer beschwören"] = {
177628,
},
["Supererhitzter Flammenwerfer"] = {
177635,
177636,
},
["Brennender Pfeil"] = {
177641,
177642,
177644,
},
["Verjüngen"] = {
177647,
267608,
300409,
330615,
},
["Spell 8"] = {
177648,
},
["Spell 9"] = {
177649,
},
["Blasenwerfendes Moos"] = {
177653,
},
["Verkleidung: Krieger der Kor'kron"] = {
177655,
},
["Verkleidung: Fußsoldat der Kor'kron"] = {
177656,
},
["Verkleidung: Fußsoldatin der Kor'kron"] = {
177657,
},
["Jump Down [DNT]"] = {
177662,
177663,
1241960,
},
["Macht des Gladiators"] = {
177666,
},
["Ausräucherung"] = {
177669,
},
["Räuchern"] = {
177670,
},
["Felswurm abtauchen"] = {
177694,
},
["Ga'nar Holds Skulls [INTERNAL ONLY]"] = {
177697,
},
["Alliance Charge"] = {
177701,
},
["Horde Charge"] = {
177702,
},
["Baum heilen"] = {
177703,
},
["Garrison - Cosmetic - Human - Accessory"] = {
177706,
},
["Lord Blastington's Scope of Doom (DND)"] = {
177707,
},
["Mirror Scope (DND)"] = {
177708,
},
["Explosive Schlackemine"] = {
177710,
177711,
177712,
177727,
177729,
177730,
177817,
},
["Ken's Test Spell 5"] = {
177714,
},
["Erinnerung A"] = {
177715,
},
["Explosive Slag Mine Kill Credit"] = {
177716,
},
["Farondis' Kanalisierung"] = {
177720,
},
["No Broken Bones"] = {
177721,
},
["Verzauberte Wasser"] = {
177722,
298347,
},
["Memory A: Triggered Scene"] = {
177723,
},
["Durotan's Discarded Axe [INTERNAL ONLY]"] = {
177724,
},
["Debug - Garrison - Push Advert - Tour Guide"] = {
177726,
},
["Erinnerung B"] = {
177728,
},
["Aufgewühlte Wasser"] = {
177731,
177732,
177733,
177734,
},
["Siegesflagge"] = {
177739,
177759,
},
["Doug Test - Script"] = {
177747,
},
["Durability Loss Reduction (Road of Glory)"] = {
177748,
},
["Awbee's Player Ping"] = {
177753,
},
["Farondis beschwören"] = {
177755,
177816,
178100,
},
["Give Iyu Quest Credit"] = {
177758,
},
["Naga beschwören"] = {
177764,
178006,
},
["Ga'nar's Discarded Axe [INTERNAL ONLY]"] = {
177770,
},
["Wächteraura von Farondis/Idri"] = {
177771,
},
["Defense [DNT]"] = {
177773,
177774,
},
["Arena Sweeper"] = {
177776,
},
["Insigne von Vol'jins Speer"] = {
177780,
},
["Insigne von Wrynns Vorhut"] = {
177781,
},
["Flammendüse"] = {
177785,
260340,
269847,
269849,
305710,
307115,
307117,
307129,
},
["Cancel Ga'nar Invisibility [INTERNAL ONLY]"] = {
177786,
},
["Open Fur Shipment NPC L1"] = {
177787,
},
["Mandragorasamen beschwören"] = {
177788,
},
["Erinnerung C"] = {
177789,
},
["Erinnerung D"] = {
177798,
},
["Arena Sweeper Impact"] = {
177802,
},
["Schmelzofenflamme"] = {
177806,
},
["Open Fur Shipment NPC L2"] = {
177808,
},
["Open Leather Shipment NPC L2"] = {
177809,
},
["Open Meat Shipment NPC L2"] = {
177810,
},
["Open Leather Shipment NPC L1"] = {
177811,
},
["Open Meat Shipment NPC L1"] = {
177812,
},
["Koloss beschwören"] = {
177818,
},
["Fleischlieferung 1"] = {
177827,
},
["Fleischlieferung 2"] = {
177828,
},
["Pelzlieferung 1"] = {
177829,
},
["Friskys Feuerwasserbrennerei"] = {
177830,
},
["Pelzlieferung 2"] = {
177831,
},
["Lederlieferung 1"] = {
177832,
},
["Lederlieferung 2"] = {
177833,
},
["Activate Esence Font (CustomSpell01: Start)"] = {
177834,
},
["Activate Esence Font (CustomSpell01: Stop)"] = {
177835,
},
["Garrison - Attack - Alliance Infiltrator"] = {
177842,
},
["Ei aufbrechen"] = {
177853,
227306,
},
["Glutspan im Wind"] = {
177854,
177855,
177856,
177858,
177859,
177860,
},
["Stacheldistelfrucht essen"] = {
177857,
},
["Schwefliges Blut"] = {
177866,
177873,
},
["Boss Walplauze hat das Sagen: Boss Walplauze beschwören"] = {
177867,
},
["Boss Walplauze hat das Sagen: Kimmruder beschwören"] = {
177868,
},
["Ritual of Siphoning [DNT]"] = {
177870,
177871,
177872,
},
["The Iron Wolf: Despawn Phase AICast"] = {
177875,
},
["Statischer Atem"] = {
177887,
177898,
},
["Ausrichtungskontrolle"] = {
177889,
},
["Springender Flammentritt"] = {
177891,
},
["Ritual of Destruction [DNT]"] = {
177893,
177894,
177895,
177899,
},
["Ogerkäfig aufschließen"] = {
177897,
},
["Blitze spucken"] = {
177901,
177902,
},
["Spawn [DNT]"] = {
177903,
1227896,
1255222,
},
["Statischer Boden"] = {
177904,
178601,
},
["Toxische Waffen"] = {
177905,
177906,
},
["Power Growth [DNT]"] = {
177907,
},
["Garrison - Attack - Victory Sound (Music) - Alliance"] = {
177910,
},
["Toxic Gore"] = {
177911,
},
["Power Down [DNT]"] = {
177913,
},
["Peterchen beschwören"] = {
177914,
},
["Peter junior beschwören"] = {
177915,
},
["Den kleinen Peter beschwören"] = {
177916,
},
["Säule der Macht"] = {
177921,
177923,
177924,
447034,
447035,
447044,
447050,
447053,
447058,
447194,
},
["Sklaven befreien"] = {
177922,
222235,
},
["Chain Binds"] = {
177925,
},
["Summon Slave Post"] = {
177926,
},
["Priest Chakra Yellow Spawn Spell Cosmetic"] = {
177927,
},
["Schattenrückstände"] = {
177929,
181205,
181208,
187099,
187100,
187103,
191453,
},
["Das Feuer wird Euch läutern"] = {
177930,
177933,
},
["Sendungstransmitter"] = {
177936,
},
["Cancel Slag Mine Aura"] = {
177937,
},
["VO Controller"] = {
177947,
},
["Empower [DNT]"] = {
177948,
177953,
177954,
177955,
},
["Rostige Gewölbetür öffnen"] = {
177956,
},
["Empowered [DNT]"] = {
177957,
},
["Cower"] = {
177958,
},
["Garrison - Attack - Ogron Intro Sound (Ogre Boss)"] = {
177961,
},
["Abgefahrener Angriff"] = {
177962,
177964,
177965,
},
["Superimage [DNT]"] = {
177963,
177966,
177967,
177971,
},
["Garrison - Attack - Void Intro Sound (Shadowmoon Boss)"] = {
177968,
},
["Urheilung"] = {
177969,
},
["Garrison - Attack - Infernal Intro Sound (Shadow Council Boss)"] = {
177970,
},
["Learn Taxi: Everbloom Overlook"] = {
177973,
},
["Garrison - Attack - Gronn Intro Sound (Breakers Boss)"] = {
177974,
},
["Relic Spell Visual"] = {
177977,
},
["Fel Rune"] = {
177978,
},
["Garrison - Attack - Carrion Worm Intro Sound"] = {
177979,
},
["Ashran Taxi Stop 04"] = {
177980,
},
["Nagrand 6.0:JP3 - Launch Quest - News for Nixxie (Alliance)"] = {
177981,
},
["Whirlwind Prototype"] = {
177982,
178962,
178979,
178980,
179086,
188933,
},
["Vault Door Knockback E"] = {
177984,
},
["Garrison - Attack - Genesaur Intro Sound (Primals Boss)"] = {
177985,
},
["Gewölbetürelektrizität"] = {
177987,
},
["Garrison - Attack - Wolf Intro Sound (Iron Horde Boss)"] = {
177988,
},
["Kill Credit - Nagrand 6.0:JP3 - Broken Precipice - Brokyo's Prized Possession"] = {
177989,
},
["Gruppe zwingen, Dialog zu starten"] = {
177995,
},
["Ashran Taxi Stop 03"] = {
177997,
},
["Ashran Taxi Stop 02"] = {
177998,
},
["Ashran Taxi Stop 01"] = {
177999,
},
["Ashran Taxi Stop 00"] = {
178000,
},
["Ashran Taxi Stop 05"] = {
178001,
},
["Ashran Taxi Stop 06"] = {
178002,
},
["Depot Boss 1 Conversation 01"] = {
178004,
},
["Depot Boss 1 Conversation 02"] = {
178005,
},
["Lava Burst Prototype"] = {
178009,
},
["Lightning Bolt Prototype"] = {
178010,
},
["Garrison - Attack - Intro Sound - Terrified Townie, Horde Male"] = {
178014,
},
["Forcecast Summon Razorfang"] = {
178016,
},
["Messerklauenjäger beschwören"] = {
178017,
},
["Lightning Shock"] = {
178018,
},
["Ereignis: Aufgeladenes Erz"] = {
178019,
},
["Ereignis: Auferstandene Geister"] = {
178020,
},
["Ereignis: Ogerfeuer"] = {
178021,
},
["Ereignis: Stadionrennen"] = {
178022,
},
["Ohne Augen"] = {
178027,
},
["Erinnerung D: Azshara sehen"] = {
178029,
},
["Kill Credit [INTERNAL ONLY]"] = {
178041,
},
["Play Conversation"] = {
178049,
332225,
341653,
341654,
341655,
342178,
342450,
342451,
342452,
342515,
343631,
343735,
343736,
343921,
344681,
345166,
345173,
345751,
352734,
353141,
353285,
353939,
353940,
356905,
356907,
356961,
358851,
},
["Anker werfen"] = {
178065,
178067,
178068,
271979,
276196,
276199,
},
["Random Infection [DNT]"] = {
178066,
},
["Zur Sklavenhöhle teleportieren"] = {
178078,
},
["Athissa beschwören"] = {
178079,
},
["Ashran Zone Location 02"] = {
178084,
},
["Ashran Zone Location 00"] = {
178085,
},
["Ashran Zone Location 03"] = {
178086,
},
["Ashran Zone Location 04"] = {
178087,
},
["Ashran Zone Location 05"] = {
178088,
},
["Ashran Zone Location 06"] = {
178089,
},
["Herausforderungsmodus starten"] = {
178092,
},
["Kettenbefriedung"] = {
178096,
},
["Naga A beschwören"] = {
178097,
},
["Naga B beschwören"] = {
178098,
},
["Naga C beschwören"] = {
178099,
},
["Naga töten"] = {
178105,
},
["Let Sleeping Giants Lie: Summon Sleepy Dhow - Failure"] = {
178106,
},
["Let Sleeping Giants Lie: Sleepy Dhow's Guardian Aura - Failure"] = {
178108,
},
["Stat Negation Aura - Sub 10 - Strength/Intellect"] = {
178112,
},
["Stat Negation Aura - Sub 10 - Agility/Intellect"] = {
178113,
},
["Hecktiefs Begleiter: Okuna Langhauer beschwören"] = {
178117,
},
["Beschleunigtes Lernen"] = {
178119,
},
["Angesammelte Macht"] = {
178122,
287071,
375796,
},
["Boss Walplauze hat das Sagen: Trümmerflutpiraten beschwören"] = {
178127,
},
["Boss Walplauze hat das Sagen: Marinesoldat von Kul Tiras beschwören"] = {
178133,
},
["Quest Complete - Tracking Quest - See Closed Chest - Horde - Garrison Attack"] = {
178136,
},
["Boss Walplauze hat das Sagen: Marinesoldatin von Kul Tiras beschwören"] = {
178137,
},
["Wolf - Aggro"] = {
178138,
},
["Boss Walplauze hat das Sagen: Harpunier der Vrykul beschwören"] = {
178141,
},
["Dummy Aura - See Closed Heart of Gorgorek (Garrison Attack)"] = {
178142,
},
["Cancel Dummy Aura - See Closed Heart of Gorgorek"] = {
178143,
},
["Boss Walplauze hat das Sagen: Angreifer der Zandalari beschwören"] = {
178145,
},
["Trigger Multi Spells - Accept Quest - The Stolen Heart"] = {
178146,
},
["Boss Walplauze hat das Sagen: Raketenflieger des Dampfdruckkartells beschwören"] = {
178148,
},
["Abandon Quest Cleanup"] = {
178151,
178483,
178572,
179826,
},
["Rally To Party"] = {
178158,
178159,
},
["Botani Mutagen Cosmetic Channel"] = {
178171,
178172,
},
["Illusion: Schmetterlinge"] = {
178174,
},
["Krabbe essen"] = {
178181,
},
["Summon Shredder"] = {
178184,
},
["Erfahrungsschub"] = {
178188,
223985,
227183,
227184,
227186,
227187,
227188,
227189,
227190,
227191,
227192,
227193,
227194,
227195,
227196,
227197,
227198,
227199,
227200,
233567,
241413,
286218,
287057,
1217705,
1303631,
},
["Ausgehöhltes Herz des Berges"] = {
178191,
},
["Explodierende Knolle"] = {
178192,
},
["Mittelgroßer Tectus - Schadensreduktion"] = {
178193,
},
["Fragment von Tectus - Schadensreduktion"] = {
178194,
},
["Lieferung erstellen - Arsenal"] = {
178195,
178196,
},
["Reset Morale [DNT]"] = {
178199,
},
["Ghost-Talon Owl Cosmetics"] = {
178200,
},
["Check Skettis Ruins Still Active [DNT]"] = {
178203,
},
["Trommeln der Wut"] = {
178207,
178208,
},
["Eiserne Brustrüstung"] = {
178209,
178217,
178225,
178227,
},
["Eiserne Beinrüstung"] = {
178210,
178218,
178221,
178228,
},
["Eiserne Handschuhe"] = {
178211,
178219,
178222,
178229,
},
["Eiserner Helm"] = {
178212,
178216,
178224,
178226,
},
["Eiserne Schultern"] = {
178213,
178220,
178223,
178230,
},
["Smart Alpha Fade Out (3 sec)"] = {
178233,
},
["Smart Alpha Fade Out"] = {
178234,
178235,
},
["Stahlgeschmiedete Axt"] = {
178243,
},
["Die Schattenlande betreten"] = {
178244,
},
["Stahlgeschmiedete Aegis"] = {
178245,
},
["Tectus Mote Death [DO NOT LOCALIZE]"] = {
178246,
},
["Verzaubertes Tarot"] = {
178248,
},
["Großes verzaubertes Tarot"] = {
178249,
},
["Geistermischen"] = {
178251,
178252,
178253,
178254,
},
["Panischer Ansturm"] = {
178256,
},
["Ritual Stone Collision"] = {
178257,
178258,
},
["Round 1, Fight!: Fight Started Kill Credit"] = {
178259,
},
["Ball and Chain [DNT]"] = {
178263,
},
["Round 1, Fight!: Sternfathom Ride Vehicle Spell"] = {
178267,
},
["Runde 1, Kampf!: Hecktief beschwören"] = {
178268,
},
["Bei Hochtüftler Mekkadrill binden"] = {
178270,
},
["Runde 1, Kampf!: Zauber für Hecktief zum Verlassen des Fahrzeugs"] = {
178272,
},
["Mrgrgrgrgrll!"] = {
178273,
},
["Gul'dan SFX"] = {
178274,
},
["Cosmetic - Cloying Incense"] = {
178275,
},
["Parjesh beschwören"] = {
178278,
},
["Bei Verteidiger Aldar binden"] = {
178280,
},
["Die eigene Rettung: Farondis' Fahrzeug beschwören"] = {
178283,
},
["Farondis' Erzählung"] = {
178284,
},
["Die eigene Rettung: Hineinteleportieren, Startposition"] = {
178285,
},
["Bei Schattenpriester Sarvis binden"] = {
178287,
},
["Die eigene Rettung: Doppelgänger beschwören"] = {
178288,
},
["Bei Ambossar binden"] = {
178289,
},
["Yrels Hammer"] = {
178290,
},
["Anhängerin: Großmutter Geyah"] = {
178303,
},
["Anhänger: Kal'gor der Ehrenhafte"] = {
178304,
},
["Kostüm: Kriegshymnenorc"] = {
178305,
178306,
178307,
},
["Illusion: Glorreiche Tyrannei"] = {
178308,
217454,
},
["Illusion: Sieg der Ursprünglichen"] = {
178309,
217455,
},
["Einheitenfenster anzeigen"] = {
178310,
178311,
220669,
},
["Energize Glowy Orbs [DNT]"] = {
178321,
178330,
},
["Energize Glowy Orbs - Trigger [DNT]"] = {
178322,
178331,
},
["Energize Glowy Orbs - Cover [DNT]"] = {
178324,
},
["Cosmetic: Cancel Dummy Aura - See Thrall Static 002"] = {
178325,
},
["Eskorte abgeschlossen"] = {
178327,
},
["Cosmetic: Cancel Dummy Aura - See Maraad Static 002"] = {
178328,
},
["Play Cho'Gall Scene"] = {
178333,
},
["Rettet Matrosen"] = {
178335,
},
["Cancel Maraad Escort Phase"] = {
178336,
},
["Steine zertrümmern"] = {
178337,
222378,
222397,
222417,
},
["Summon Taxi"] = {
178339,
265029,
},
["Despawn Haratha"] = {
178340,
},
["Garrison Combat Throttle"] = {
178343,
},
["Maraad Escort Range Check"] = {
178344,
},
["Die eigene Rettung: Athissa A beschwören"] = {
178347,
},
["Rettet Euch: Parjesh A beschwören"] = {
178348,
},
["Rettet Euch: Athissa B beschwören"] = {
178349,
},
["Rettet Euch: Parjesh B beschwören"] = {
178350,
},
["Rettet Euch: Parjesh C beschwören"] = {
178356,
},
["Fangraal"] = {
178358,
},
["Kronus"] = {
178359,
},
["Hauptmann der Allianz"] = {
178360,
},
["Hauptmann der Horde"] = {
178361,
},
["Gladiatoren des Kriegsspeers"] = {
178362,
},
["Gladiatoren des Sturmschilds"] = {
178363,
},
["Reward"] = {
178365,
178366,
369830,
},
["Intro Event Backup"] = {
178370,
},
["Cannon Launch Cover Spell"] = {
178374,
178375,
178376,
},
["Kor'lok, der Ogerkönig"] = {
178380,
303877,
},
["Herzschlag"] = {
178384,
260817,
271708,
279007,
341966,
382803,
},
["Zu Khadgars Turm teleportieren"] = {
178386,
},
["Auge des Erzmagiers"] = {
178387,
205305,
},
["Grab Cage [DNT]"] = {
178388,
},
["Put Cage Down [DNT]"] = {
178391,
},
["Ein ziemlich langer Spaziergang: Aldryth beschwören"] = {
178392,
},
["Quälen"] = {
178393,
328593,
},
["Stoke Fire [DNT]"] = {
178396,
},
["What Must Be Done: Collect Remains Item Pickup Kill Credit"] = {
178397,
},
["Lauwarme Yakbrühe"] = {
178398,
},
["Stoke Fire B [DNT]"] = {
178399,
},
["The Avatar of Terokk: Trigger Despawn Phase"] = {
178401,
},
["The Avatar of Terokk: Bonus Objective Blocker Aura"] = {
178403,
},
["Zeitwanderung - Federfall"] = {
178404,
},
["Machtnova: Replikation"] = {
178416,
},
["Invasion Cooldown"] = {
178438,
},
["Gorenbau"] = {
178443,
},
["Rüstungsverbesserung erschaffen"] = {
178444,
212000,
240860,
},
["Waffenverbesserung erschaffen"] = {
178445,
},
["Gorenbaueinsturz"] = {
178446,
},
["Giftrückenroller beschwören"] = {
178449,
},
["Announcer Commentary 01"] = {
178455,
},
["Announcer Commentary 02"] = {
178457,
},
["Announcer Commentary Roar 01"] = {
178460,
},
["Psistrahl"] = {
178461,
},
["Announcer Commentary Roar 02"] = {
178462,
},
["Announcer Commentary Roar 03"] = {
178463,
},
["Announcer Commentary Roar 04"] = {
178464,
},
["Announcer Commentary Death 01"] = {
178465,
},
["Announcer Commentary Death 02"] = {
178466,
},
["Announcer Commentary Death 03"] = {
178467,
},
["Netherenergie"] = {
178468,
224153,
224154,
224155,
344349,
},
["Pale Ritual [DNT]"] = {
178469,
},
["Activate Pale Ritual [DNT]"] = {
178470,
},
["Anhänger aufwerten"] = {
178473,
},
["Solo Pale Ritual [DNT]"] = {
178474,
},
["Soldatenfutter"] = {
178475,
193399,
201514,
201541,
201561,
},
["Eisensterngruppe"] = {
178477,
},
["Trinkfass"] = {
178478,
},
["Portal schließen"] = {
178481,
178482,
186272,
195570,
195572,
203358,
233382,
233383,
236505,
240522,
295931,
342311,
418521,
},
["Überlegenheitserlass"] = {
178487,
178488,
},
["Bronze Award"] = {
178490,
},
["Silver Award"] = {
178491,
},
["Gold Award"] = {
178492,
182787,
},
["Tinte des Kriegsbinders"] = {
178497,
},
["The Future of the Rockpool: Quest Launch Reverse Cast"] = {
178498,
},
["Skelett erwecken"] = {
178499,
288215,
},
["Socrethar Transform Cosmetic"] = {
178500,
},
["Fight Failed"] = {
178501,
},
["Ping Self on Player Damage"] = {
178502,
},
["Abandon Outside: Instantly Despawn Personal Phase"] = {
178511,
},
["Entsetzliche Präsenz"] = {
178524,
178525,
278777,
},
["Schattenheulen"] = {
178526,
},
["Leerenrune"] = {
178527,
178528,
434640,
},
["Runenteleportation"] = {
178530,
},
["Alliance Reward"] = {
178531,
},
["Horde Reward"] = {
178533,
},
["Hexenmeisterportale"] = {
178534,
178535,
},
["Wolfsreiter"] = {
178536,
},
["Kavallerie der Vergeltung"] = {
178537,
},
["Magierportal"] = {
178538,
178539,
356697,
},
["König - Gefängnis"] = {
178540,
178546,
178547,
178548,
},
["Participation Award"] = {
178544,
},
["Handbuch: Scharfschießen"] = {
178545,
178549,
},
["Draenormörser leihen"] = {
178550,
},
["Scharfe Bombe"] = {
178551,
},
["Lange Leitung"] = {
178554,
301330,
301349,
301381,
301388,
},
["Instabile Bombe"] = {
178557,
271045,
271047,
271048,
271049,
271050,
},
["Rune of Nullification Base Visual"] = {
178559,
},
["Finale"] = {
178560,
203996,
232894,
1237180,
1247566,
1250477,
1269656,
1278213,
1281974,
1281975,
1286099,
},
["Dummy Aura - Garrison Intro - On quest \"For the Alliance\""] = {
178563,
},
["Eject Passenger 5 & Dispell"] = {
178566,
},
["Fesselbrecher"] = {
178567,
},
["Force Beam [DNT]"] = {
178570,
},
["Shadows Awaken Music"] = {
178571,
},
["Detect Nearby Player"] = {
178573,
},
["Corpse [DNT]"] = {
178574,
},
["Schlüssel zu den Opfergaben der Hassnattern"] = {
178575,
},
["Frostbombardement"] = {
178579,
178580,
178581,
178585,
},
["Arkane Waffen beschwören"] = {
178582,
},
["Primal Fury: Abandon"] = {
178587,
},
["Kill Credit \"For the Alliance\""] = {
178588,
},
["Ignore Combat 15s"] = {
178589,
},
["Arkaner Rückzug"] = {
178590,
178591,
},
["Ping Self on Player Damage (Not Periodic Damage)"] = {
178592,
},
["Ziel des Auftragsmörders"] = {
178593,
},
["Entkräftende Aura"] = {
178594,
178596,
},
["Downsizing the Darktide - Apply Aura \"Summon Haratha\""] = {
178595,
},
["Donnerndes Bombardement"] = {
178597,
178598,
178599,
178600,
},
["Erfolg gewähren"] = {
178605,
},
["Garrison Follower Invis"] = {
178606,
},
["Meuchelnder Stoß"] = {
178610,
178611,
},
["Throw Chakram [DNT]"] = {
178612,
},
["Twister [DNT]"] = {
178617,
},
["Conjure Sun Orb [DNT]"] = {
178618,
},
["Charged [DNT]"] = {
178619,
},
["Charge [DNT]"] = {
178620,
},
["Firefury Trial"] = {
178626,
178627,
},
["Beat Low-Born [DNT]"] = {
178635,
},
["Verletzt, 35%"] = {
178638,
},
["Verletzt, 20%"] = {
178639,
},
["Garrison - Attack - Shadowmoon Spawn in, Pre-"] = {
178645,
},
["In die Realität zurückkehren"] = {
178648,
296300,
},
["Verzauberter Kristall des Einfrierens"] = {
178651,
178652,
},
["Verzauberter Kristall der Auffrischung"] = {
178653,
},
["Apexis Pylon [DNT]"] = {
178657,
},
["Quest Abandon Cleanup [INTERNAL ONLY]"] = {
178659,
},
["Beständige Phiole der Schnelligkeit"] = {
178660,
},
["V.O. Aura Controller"] = {
178662,
186812,
},
["Donnerschrei freilassen"] = {
178663,
},
["Lava Slashes Reverse Cast"] = {
178674,
},
["Garrison - Walla Generator - Town Hall"] = {
178675,
},
["Speed [DNT]"] = {
178681,
},
["Trägt Kiste (Orc, männlich)"] = {
178683,
},
["Verwundeter Anhänger"] = {
178684,
},
["Schicksal von Karabor - Musiktimer"] = {
178705,
},
["Override Interact Radius - 20 Yards"] = {
178706,
},
["The Scythe of Souls: Quest Accept - Summon Allari the Souleater"] = {
178711,
},
["Reignite the Wards: Bunny Area Trigger"] = {
178712,
},
["Naga beschwören (Deckung)"] = {
178714,
},
["Error If Too Many Players"] = {
178715,
},
["Cosmetic - Ball & Chain (Chain Breaking Sound on State Done)"] = {
178744,
},
["Teron'gor Intro"] = {
178749,
178880,
},
["Die Seelensense: Beschwörung von Allari der Seelenfresserin aufrechterhalten"] = {
178750,
},
["Dämonenseelen: Verwandlung des Seelenedelsteins"] = {
178752,
},
["Dämonenseelen: Seelengeschoss"] = {
178753,
},
["Meerwassertoxin"] = {
178755,
181390,
196059,
303439,
},
["Creature - Suicide (Head Explosion)"] = {
178756,
},
["Rettet Euch: Ziehenaura"] = {
178757,
},
["Rettet Euch: Seil A"] = {
178758,
},
["Rettet Euch: Spielercharakter A beschwören"] = {
178759,
},
["Rettet Euch: Seil B"] = {
178760,
},
["Rettet Euch: Spielercharakter B beschwören"] = {
178761,
},
["Seele gefangen"] = {
178763,
},
["Cosmetic - Goblin Carrying O_Egg_05"] = {
178767,
},
["Hinterhältiger Teleport"] = {
178769,
},
["Queen's Reprisal Sailor: Forsaken Food Rides Mak'rana Elder Vehicle"] = {
178774,
},
["Runen der Kraft"] = {
178777,
},
["Cancel Spell - Trigger Multi Spell - Garrison Intro (Portal Summons)"] = {
178778,
},
["Schleier des Todes"] = {
178780,
178781,
243853,
282114,
315065,
331971,
452253,
},
["Quest Failed - Finding a foothold"] = {
178783,
},
["Matrose der Revanche der Königin: Nahrung der Verlassenen, Fleischbrocken"] = {
178785,
},
["Seelenedelstein"] = {
178787,
},
["Dummy Aura - See Second Velen - backup for quest \"Finding a Foothold\""] = {
178788,
},
["Forcecast - Back up velen - Forces spell 160856 on player"] = {
178790,
},
["PvP-Regeln für Attrappe aktiviert"] = {
178806,
},
["Spawn - Cosmetic"] = {
178809,
},
["All Due Respect: Abandon Cleanup 1"] = {
178817,
},
["Whirlwind Prototype - Visual Test - 50% - AWK"] = {
178836,
},
["Energize [DNT]"] = {
178844,
202143,
205272,
247143,
347779,
},
["Tracking Quest Cleared - See Greblin Fastfizzle (Broken Precipice)"] = {
178846,
},
["Drov Bonus"] = {
178847,
},
["Drov Bonus Loot"] = {
178848,
},
["Tarlna Bonus"] = {
178849,
},
["Tarlna Bonus Loot"] = {
178850,
},
["Rukhmar Bonus"] = {
178851,
},
["Rukhmar Bonus Loot"] = {
178852,
},
["Tracking Quest Cleared - See Shelly Hamby (Gloomshade Grove)"] = {
178855,
},
["Tracking Quest Cleared - See Thrall"] = {
178859,
},
["Faronaar: Kor'vas Blutdorn beschwören"] = {
178860,
},
["Maiden Abandon Cannon"] = {
178861,
},
["RBG Win Loot Roll"] = {
178867,
},
["Naga D beschwören"] = {
178884,
},
["Versteck"] = {
178888,
178892,
},
["Wiederentzündung der Zauberschutze: Zauberschutz neu entzündet"] = {
178889,
},
["Acog reinigen"] = {
178900,
178905,
},
["Zauberschutz des Wärters"] = {
178902,
},
["Schickes Halstuch"] = {
178906,
},
["Okuna Longtusk: Cosmetic Stealth"] = {
178907,
},
["Moralschub: Die Knatzelfiddlerin wirft Flasche"] = {
178908,
},
["Gammelnde Sporen"] = {
178918,
},
["Amorpher Kognitorschwarm"] = {
178921,
},
["Finstere Offenbarungen: Stellagosa als Reittier beschwören"] = {
178923,
188358,
},
["Nowhere to Hide (NYI)"] = {
178927,
},
["Sweeping Rush (NYI)"] = {
178928,
},
["Teuflische Machenschaften: Dämonenjäger beschwören - Weiblicher Blutelf"] = {
178934,
},
["Schrumpffahrzeug"] = {
178935,
},
["Vor zehntausend Jahren: Szene starten - Der Rat von Val'sharah"] = {
178938,
},
["Die Seelensense: Seelenstrahl"] = {
178939,
},
["Zerschmetterte Seelen"] = {
178940,
204254,
209651,
209687,
209693,
209788,
219760,
219767,
221461,
226258,
226259,
226263,
226264,
226370,
228533,
228534,
228535,
228536,
228537,
237867,
237868,
237869,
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
["Myzelienzug"] = {
178953,
178954,
178955,
178996,
179067,
},
["Hat Pilz"] = {
178958,
},
["Stellagosas Rettung: Stellagosa beschwören"] = {
178960,
},
["Idri beschwören"] = {
178969,
},
["The Scythe of Souls: Demon Soul 1 Released Dummy"] = {
178973,
},
["Dämonenseelen: Seelenedelstein pingen"] = {
178974,
},
["Stylish Bandana Tracker"] = {
178975,
},
["Gerüchte gehört"] = {
178984,
},
["Ride Vehicle [DNT]"] = {
178987,
334956,
354239,
355216,
1256079,
1281986,
},
["Flutschlag"] = {
178988,
273394,
},
["Larry Test Summon"] = {
178989,
},
["Larry Test Maintain"] = {
178990,
},
["Larry Test Abandon"] = {
178991,
},
["Fluchtportal"] = {
178997,
406141,
1244962,
},
["Gefräßiger Riese"] = {
178998,
},
["Schattenkoloss"] = {
178999,
},
["Tonnenweise Tücher beschwören"] = {
179001,
},
["Strahlender Zauberschutz"] = {
179005,
179015,
},
["Gezeitenspeer"] = {
179016,
179017,
179020,
179042,
},
["Das Schicksal von Nar'thalas: Szene starten - Erinnerung"] = {
179022,
},
["Kugelfisch"] = {
179023,
179040,
179041,
218504,
218529,
220153,
299329,
299330,
299342,
301809,
},
["Grimrail Depot"] = {
179033,
},
["Schutzblase"] = {
179038,
197875,
299344,
},
["Gedankenverschmelzung"] = {
179052,
231114,
232200,
},
["Marsch der Murlocs"] = {
179062,
179063,
179064,
179066,
232451,
232453,
232455,
299362,
299363,
299365,
299366,
},
["Hatecoil Gonna Hate: Cosmetic Knockdown"] = {
179070,
},
["Waffenstapel"] = {
179071,
281937,
},
["Oublions Unterwerfung"] = {
179073,
},
["Clear Four Winds [DNT]"] = {
179081,
},
["Begrüßer der Ertränkten Gärten"] = {
179083,
},
["Greeter Area Trigger"] = {
179084,
},
["Schlangenansturm"] = {
179089,
240580,
240592,
},
["Die Stürme rufen"] = {
179090,
},
["Rune des Eifers"] = {
179092,
179093,
388334,
388335,
},
["Garrison - Construct - Summon"] = {
179106,
},
["Item - LFR T17 Cloth DPS 4P Bonus"] = {
179107,
},
["Item - LFR T17 Cloth DPS 2P Bonus"] = {
179108,
},
["Item - LFR T17 Cloth Healer 2P Bonus"] = {
179110,
},
["Item - LFR T17 Cloth Healer 4P Bonus"] = {
179111,
},
["Item - LFR T17 Leather Melee DPS 2P Bonus"] = {
179114,
},
["Item - LFR T17 Leather Melee DPS 4P Bonus"] = {
179115,
},
["Item - LFR T17 Leather Caster DPS 2P Bonus"] = {
179117,
},
["Item - LFR T17 Leather Caster DPS 4P Bonus"] = {
179118,
},
["Item - LFR T17 Leather Healer 2P Bonus"] = {
179121,
},
["Item - LFR T17 Leather Healer 4P Bonus"] = {
179122,
},
["Item - LFR T17 Leather Tank 2P Bonus"] = {
179127,
},
["Item - LFR T17 Leather Tank 4P Bonus"] = {
179128,
},
["Geschickte Reflexe"] = {
179129,
},
["Item - LFR T17 Mail Agility 2P Bonus"] = {
179130,
},
["Item - LFR T17 Mail Agility 4P Bonus"] = {
179131,
},
["Metallstachel"] = {
179132,
319834,
319838,
331554,
331558,
331562,
},
["Item - LFR T17 Mail Caster 2P Bonus"] = {
179133,
},
["Item - LFR T17 Mail Caster 4P Bonus"] = {
179134,
},
["Elektrische Kugel"] = {
179135,
179136,
1289165,
1289169,
1289177,
},
["Item - LFR T17 Mail Healer 2P Bonus"] = {
179137,
},
["Item - LFR T17 Mail Healer 4P Bonus"] = {
179138,
},
["Item - LFR T17 Plate Melee 2P Bonus"] = {
179139,
},
["Item - LFR T17 Plate Melee 4P Bonus"] = {
179140,
},
["Rohe Gewalt"] = {
179141,
},
["Item - LFR T17 Plate Tank 2P Bonus"] = {
179142,
},
["Item - LFR T17 Plate Tank 4P Bonus"] = {
179143,
},
["Stahlbarriere"] = {
179144,
203261,
},
["Item - LFR T17 Plate Healer 2P Bonus"] = {
179145,
},
["Item - LFR T17 Plate Healer 4P Bonus"] = {
179146,
},
["Runenzeichnen leicht gemacht: Rune A"] = {
179151,
},
["Runenzeichnen leicht gemacht: Rune B"] = {
179152,
},
["Runenzeichnen leicht gemacht: Rune C"] = {
179153,
},
["Presentation is Everything: Quest Complete - Summon Magister Garuhod"] = {
179162,
},
["Verdichtete Flammenkugel"] = {
179168,
179175,
},
["Große Sprünge: Quest abgeschlossen"] = {
179173,
},
["Zauberstabschuss"] = {
179174,
179178,
},
["Award Honor - PvP - Battleground - Winner"] = {
179176,
},
["Award Honor - PvP - Battleground - Loser"] = {
179177,
},
["Hut verlieren"] = {
179179,
},
["Kein Hut"] = {
179180,
},
["Die Seelensense: Aura von \"Im Seelenedelstein\" abbrechen"] = {
179182,
},
["Im Seelenedelstein"] = {
179183,
},
["The Scythe of Souls: Demon Soul 2 Released Dummy"] = {
179184,
},
["Akademieroben von Nar'thalas"] = {
179186,
},
["Akademiehut von Nar'thalas"] = {
179187,
},
["Akademiezauberstab von Nar'thalas"] = {
179188,
},
["Buch der Akademie von Nar'thalas"] = {
179189,
},
["Verkleidung für die Akademie von Nar'thalas"] = {
179190,
},
["Farondis' Platzwechsel"] = {
179195,
},
["Quetschpfeifs \"Nitrosprit\""] = {
179198,
179201,
},
["Dressing With Class: Quest Complete"] = {
179203,
},
["Pilot 1 erkannt"] = {
179208,
},
["Pilot 2 erkannt"] = {
179209,
},
["Linker Propeller"] = {
179210,
},
["Rechter Propeller"] = {
179211,
},
["Boss Emote 1"] = {
179212,
},
["Feuerstuhl mit Chauffeur"] = {
179214,
},
["Boss Emote 2"] = {
179216,
},
["Imaginäre Auslöschung"] = {
179218,
},
["Imaginäre Teufelsbombe"] = {
179219,
181822,
},
["Ominöse Vorzeichen: Mondstrahl des allsehenden Auges"] = {
179221,
},
["Erblühvenn"] = {
179222,
},
["Glevenwirbel"] = {
179225,
},
["Spellbar - Powermonger, Pedestrian, Basic"] = {
179231,
},
["Boss Emote 3"] = {
179232,
},
["Boss Emote 4"] = {
179233,
},
["Boss Emote 5"] = {
179234,
},
["Boss Emote 6"] = {
179235,
},
["Boss Emote 7"] = {
179236,
},
["Boss Emote 8"] = {
179237,
},
["Boss Emote 9"] = {
179238,
},
["Boss Emote 10"] = {
179239,
},
["Boss Emote 11"] = {
179240,
},
["Spellbar - Rocketeer, Pedestrian, Basic"] = {
179242,
},
["Spellbar - Wanderluster, Pedestrian, Basic"] = {
179243,
},
["Chauffeur beschwören"] = {
179244,
179245,
179247,
},
["Spellbar - Powermonger, Tallstrider, Basic"] = {
179246,
},
["Spellbar - Rocketeer, Mount, Basic"] = {
179248,
},
["Feuerläufer"] = {
179249,
179261,
},
["Spellbar - Wanderluster, Tallstrider, Basic"] = {
179250,
},
["Akkuschredder"] = {
179251,
},
["Spellbar - Powermonger, Pedestrian, Advanced"] = {
179253,
},
["Spellbar - Rocketeer, Pedestrian, Advanced"] = {
179254,
},
["Spellbar - Wanderluster, Pedestrian, Advanced"] = {
179255,
},
["Zugvogel"] = {
179256,
},
["Powerup Visual - Pitstop - Wanderluster Basic"] = {
179270,
},
["Powerup Visual - Pitstop - Wanderluster Advanced"] = {
179271,
},
["Powerup Visual - Pitstop - Wanderluster, Tallstrider Standard"] = {
179272,
},
["Powerup Visual - Pitstop - Wanderluster, Mount Advanced"] = {
179273,
},
["Powerup Visual - Pitstop - Powermonger Standard"] = {
179274,
},
["Powerup Visual - Pitstop - Powermonger Advanced"] = {
179275,
},
["Powerup Visual - Pitstop - Powermonger, Mount Standard"] = {
179276,
},
["Powerup Visual - Pitstop - Powermonger, Mount Advanced"] = {
179277,
},
["Powerup Visual - Pitstop - Rocketeer Standard"] = {
179278,
},
["Powerup Visual - Pitstop - Rocketeer Advanced"] = {
179279,
},
["Powerup Visual - Pitstop - Rocketeer, Mount Standard"] = {
179280,
},
["Powerup Visual - Pitstop - Rocketeer, Mount Advanced"] = {
179281,
},
["Powerup Visual - Pitstop - Tallstrider Standard"] = {
179284,
},
["Event - AO - Score Timer"] = {
179291,
},
["Status"] = {
179293,
},
["Foundry Raid - Iron Maidens - LFR Bonus Objective Push Quest Test"] = {
179301,
},
["Foundry Raid - Iron Maidens - LFR Bonus Objective Clear Quest Test"] = {
179302,
},
["Event - AO - Invis to Non-Racers"] = {
179303,
},
["Generic - Scale by spell points"] = {
179306,
},
["Event - AO - Player - Personal Aggro Radius"] = {
179307,
},
["On a Trial - Timer Running (i.e. mobs and powerups enabled)"] = {
179308,
},
["Draenischer holografischer Feldemitter"] = {
179311,
},
["Hilfsenergie umleiten"] = {
179325,
},
["Reparatursubsystem aktivieren"] = {
179326,
},
["Notfallreparatur"] = {
179327,
},
["Laser ausrichten"] = {
179328,
},
["Laser aufladen"] = {
179329,
},
["Laser abfeuern"] = {
179330,
},
["Emergency Auto-Repair Ping"] = {
179332,
},
["Dreizack ausgerüstet"] = {
179336,
202204,
267797,
},
["Credit"] = {
179340,
179708,
179722,
179723,
179726,
179728,
179729,
179730,
179736,
179754,
179757,
179759,
179789,
179931,
179932,
179933,
179940,
180027,
180095,
180096,
180097,
187508,
198889,
227818,
228324,
228336,
272147,
273379,
273749,
274833,
274854,
276246,
276247,
276661,
276662,
280775,
444453,
452266,
452290,
452920,
1214066,
1225568,
1225815,
1233576,
1252419,
1252421,
1252423,
1252424,
},
["Wassertrichter"] = {
179344,
},
["Taxi: H - Garrison to Iron Docks"] = {
179346,
},
["Check Point Invis, Blue-to-End"] = {
179349,
},
["Kristallpirscher beschwören"] = {
179351,
179352,
179353,
},
["Kristall formen"] = {
179355,
},
["Geisterflammen"] = {
179356,
251131,
},
["Geisterrauch"] = {
179357,
},
["Geisterdampf"] = {
179358,
},
["Crystal Stalker Aura"] = {
179360,
},
["Forge Effect"] = {
179361,
},
["_JKL Test Mount Suppress Transform"] = {
179363,
},
["Einheizen"] = {
179365,
179366,
},
["Grollhuf fressen"] = {
179374,
},
["Interaktionsupdate"] = {
179376,
426250,
},
["Tiefensog"] = {
179381,
179476,
179480,
179481,
182667,
195284,
195288,
195396,
264144,
264166,
265366,
268689,
289487,
289490,
299777,
299805,
299900,
355451,
388529,
389872,
389875,
389876,
396869,
427727,
427728,
1298212,
},
["Feeding Time Summon"] = {
179383,
},
["Der Aschenbringer"] = {
179397,
181511,
181513,
},
["Vom Frost gesprengtes Ei beschwören"] = {
179404,
},
["Spektraler Saberon"] = {
179405,
},
["Körperlos"] = {
179407,
189163,
235684,
235707,
235708,
419844,
},
["Frischfleisch"] = {
179408,
179410,
179412,
179532,
215568,
220713,
259568,
316044,
340395,
340403,
465380,
465384,
465389,
1307703,
1307921,
1307924,
},
["Draenic Field Holographic Emitter - Ground Effect"] = {
179414,
},
["Hereinbrechende Flut"] = {
179415,
179416,
257861,
257862,
257866,
257868,
261563,
261564,
261565,
},
["Pfostenpfeile sehen"] = {
179418,
},
["Boss Emote - Return to the Start Banner"] = {
179419,
},
["Event - AO - Achievement - DMF Starter"] = {
179420,
},
["Event - AO - Achievement - DMF 1 = Under 25"] = {
179421,
},
["Event - AO - Achievement - DMF 1 = Under 20"] = {
179422,
},
["Event - AO - Achievement - DMF 1 = Under 18"] = {
179423,
},
["Event - AO - Achievement - DMF 1 = Under 15"] = {
179424,
},
["Event - AO - Achievement - DMF 1 = Under 14"] = {
179425,
},
["Event - AO - Achievement - DMF 1 = Under 11"] = {
179426,
},
["Krachender Riss"] = {
179428,
179582,
179648,
181937,
252008,
252009,
},
["_JKL Test Visual"] = {
179430,
},
["Szenario \"Die Legende des Aschenbringers\" starten"] = {
179431,
},
["Teufelsgeysire"] = {
179443,
},
["Completion Cleanup"] = {
179444,
},
["Event - AO - Achievement - DMF 1 = Under 20 Rocketeer"] = {
179451,
},
["Event - AO - Achievement - DMF 1 = Under 18 Rocketeer"] = {
179452,
},
["Event - AO - Achievement - DMF 1 = Under 16 Rocketeer"] = {
179453,
},
["Event - AO - Achievement - DMF 1 = Under 14 Rocketeer"] = {
179454,
},
["Event - AO - Achievement - DMF 1 = Under 12 Rocketeer"] = {
179455,
},
["Event - AO - Achievement - DMF 1 = Under 11 Rocketeer"] = {
179456,
},
["Event - AO - Achievement - DMF 1 = Under 20 Powermonger"] = {
179457,
},
["Event - AO - Achievement - DMF 1 = Under 18 Powermonger"] = {
179458,
},
["Event - AO - Achievement - DMF 1 = Under 16 Powermonger"] = {
179459,
},
["Event - AO - Achievement - DMF 1 = Under 14 Powermonger"] = {
179460,
},
["Event - AO - Achievement - DMF 1 = Under 12 Powermonger"] = {
179461,
},
["Event - AO - Achievement - DMF 1 = Under 11 Powermonger"] = {
179462,
},
["Event - AO - Achievement - DMF 1 = Under 20 Wanderluster"] = {
179463,
},
["Event - AO - Achievement - DMF 1 = Under 18 Wanderluster"] = {
179464,
},
["Event - AO - Achievement - DMF 1 = Under 16 Wanderluster"] = {
179465,
},
["Event - AO - Achievement - DMF 1 = Under 14 Wanderluster"] = {
179466,
},
["Event - AO - Achievement - DMF 1 = Under 12 Wanderluster"] = {
179467,
},
["Event - AO - Achievement - DMF 1 = Under 11 Wanderluster"] = {
179468,
},
["Throw Trident, Cosmetic"] = {
179470,
},
["Solarportal"] = {
179471,
179486,
},
["Schildkrötenseil"] = {
179472,
},
["Portal Summon"] = {
179475,
},
["Leerenkralle des dunklen Sterns"] = {
179478,
},
["Portal Summon Impact"] = {
179479,
},
["Finger der Pein"] = {
179488,
192497,
192521,
194552,
194554,
},
["Frostburst Egg Area Trigger Setup"] = {
179489,
},
["Manariss"] = {
179500,
235903,
235904,
235905,
},
["Riss versiegeln"] = {
179501,
179502,
294116,
294118,
294125,
294132,
294595,
1256395,
},
["Copy Damage from Yaeger 357 to 368"] = {
179506,
180566,
},
["Frostsekret"] = {
179507,
},
["Machtstrahl"] = {
179508,
},
["Omega-Relais"] = {
179509,
},
["Servos einschalten"] = {
179510,
},
["Omega-Schlag"] = {
179511,
},
["Arbeiter der Eisendocks beschwören"] = {
179513,
179781,
},
["Geisterfeuer"] = {
179515,
197928,
251129,
},
["Rissportal: Schwebender Fels"] = {
179516,
},
["Rissportal: Leyruinen"] = {
179517,
},
["Aschenbringer werfen"] = {
179518,
179519,
179521,
179522,
},
["Belagerungshof"] = {
179520,
180069,
180153,
180154,
},
["Leerenkrallenszenario starten"] = {
179523,
},
["Voidtalon Backup"] = {
179526,
},
["Eisstacheldrohne beschwören"] = {
179528,
},
["Weiter Sprung"] = {
179533,
283008,
283009,
283014,
298400,
300378,
300379,
},
["Annäherungsauslöser"] = {
179536,
},
["Tagebuchbelohnung"] = {
179541,
179543,
},
["PRINT ALL OUTGOING SPELLS"] = {
179542,
},
["Siegel des Aschenbringers"] = {
179545,
179564,
},
["Asche zu Asche"] = {
179546,
363677,
364370,
364371,
383276,
},
["onDash - Surface Me"] = {
179548,
},
["Zorn des Aschenbringers"] = {
179560,
180765,
183649,
183862,
184323,
186945,
},
["Echteisenbombe"] = {
179561,
179562,
},
["ResueMe 179563"] = {
179563,
},
["Sandtrichter"] = {
179565,
},
["Umschlungen!"] = {
179569,
179578,
179630,
},
["Taxi: H - Iron Docks to Garrison"] = {
179570,
},
["Dagger - Talk About Iron Siegeworks"] = {
179572,
179765,
},
["Dagger - Talk About Tanaan Gates"] = {
179573,
179764,
},
["Dagger - Talk About Ironfist Harbor"] = {
179574,
179766,
},
["Dagger - Talk About Iron Docks"] = {
179575,
179767,
},
["Sandüberwehtes Netz"] = {
179576,
},
["Ritual der Aufhetzerin der Hassnattern"] = {
179580,
},
["Krachende Risse"] = {
179583,
179741,
},
["Infusion des Templers"] = {
179584,
179586,
179588,
179589,
},
["Start Trial, Marker 1 (purple), Long"] = {
179585,
},
["Murlocs beschwören"] = {
179587,
235774,
278462,
428088,
},
["Staubatem"] = {
179590,
179591,
},
["Auf Zustand des Dämonenschöpfers warten"] = {
179592,
},
["Event - AO - Achievement - DMF 2 = Under 35"] = {
179593,
},
["Event - AO - Achievement - DMF 2 = Under 32"] = {
179594,
},
["Event - AO - Achievement - DMF 2 = Under 30"] = {
179595,
},
["Event - AO - Achievement - DMF 2 = Under 40"] = {
179596,
},
["Event - AO - Achievement - DMF 2 = Under 28"] = {
179597,
},
["Event - AO - Achievement - DMF 2 = Under 24"] = {
179598,
},
["Event - AO - Achievement - DMF 2 = Under 26"] = {
179599,
},
["Event - AO - Achievement - DMF 2 = Under 35 Wanderluster"] = {
179600,
},
["Event - AO - Achievement - DMF 2 = Under 32 Wanderluster"] = {
179601,
},
["Event - AO - Achievement - DMF 2 = Under 30 Wanderluster"] = {
179602,
},
["Event - AO - Achievement - DMF 2 = Under 40 Wanderluster"] = {
179603,
},
["Event - AO - Achievement - DMF 2 = Under 28 Wanderluster"] = {
179604,
},
["Event - AO - Achievement - DMF 2 = Under 26 Wanderluster"] = {
179605,
},
["Event - AO - Achievement - DMF 2 = Under 35 Rocketeer"] = {
179606,
},
["Event - AO - Achievement - DMF 2 = Under 32 Rocketeer"] = {
179607,
},
["Event - AO - Achievement - DMF 2 = Under 30 Rocketeer"] = {
179608,
},
["Event - AO - Achievement - DMF 2 = Under 40 Rocketeer"] = {
179609,
},
["Event - AO - Achievement - DMF 2 = Under 28 Rocketeer"] = {
179610,
},
["Event - AO - Achievement - DMF 2 = Under 26 Rocketeer"] = {
179611,
},
["Event - AO - Achievement - DMF 2 = Under 35 Powermonger"] = {
179612,
},
["Event - AO - Achievement - DMF 2 = Under 32 Powermonger"] = {
179613,
},
["Event - AO - Achievement - DMF 2 = Under 30 Powermonger"] = {
179614,
},
["Event - AO - Achievement - DMF 2 = Under 40 Powermonger"] = {
179615,
},
["Event - AO - Achievement - DMF 2 = Under 28 Powermonger"] = {
179616,
},
["Event - AO - Achievement - DMF 2 = Under 26 Powermonger"] = {
179617,
},
["Teufelskristalle"] = {
179619,
},
["Stein der Erbstückaufwertung"] = {
179621,
},
["Teufelsexplosionen"] = {
179622,
179664,
179743,
},
["Mächtige Teufelsexplosion"] = {
179627,
179663,
},
["Schlachtschiffgesundheit"] = {
179628,
},
["Captain Health"] = {
179647,
},
["Strahlenfalle"] = {
179650,
},
["Blinder Ansturm"] = {
179651,
179653,
389412,
389439,
389441,
391066,
1288933,
1288934,
1288941,
1288944,
},
["Teuflischer Schwung"] = {
179652,
},
["Magie aufspüren"] = {
179654,
179751,
},
["Infernogeschoss"] = {
179656,
179657,
180041,
},
["ALLE Reittiere deaktivieren"] = {
179665,
407635,
421175,
421177,
1214501,
},
["Hafenkanone kontrollieren"] = {
179666,
},
["Teufelsaxt"] = {
179669,
184929,
196894,
196984,
204723,
223538,
223557,
223575,
223613,
223618,
223619,
},
["Schwer bewaffnet"] = {
179671,
179672,
259188,
},
["Axt zurückrufen"] = {
179673,
179674,
179675,
184970,
},
["Barriereneffekt"] = {
179676,
},
["Leylinienenergie"] = {
179677,
231950,
},
["Arkaner Zustrom"] = {
179678,
179680,
179685,
},
["Tracking Quest - Ironhold Harbor"] = {
179679,
179904,
},
["Egg Hatch Targeting Cover"] = {
179682,
},
["Bombeneffekt"] = {
179683,
},
["6.2 Tanaan - Launch Daily Max-Level Choice"] = {
179687,
179903,
},
["Event - AO - Test Explode"] = {
179689,
},
["Ersatz für unbewaffneten Angriff"] = {
179690,
189023,
},
["Tanaaninvasion starten"] = {
179693,
},
["Auge von Darkoor"] = {
179694,
},
["Besudeln"] = {
179709,
187964,
},
["Besudelter Pyroklasmus"] = {
179714,
179715,
179718,
179719,
},
["Summon NPCs - Lieutenant B"] = {
179716,
},
["Bomben tragen"] = {
179724,
179727,
},
["Bomben fallen lassen"] = {
179725,
179732,
},
["Mit Garona schleichen"] = {
179738,
},
["Conversation - Council Start"] = {
179739,
179784,
},
["Gleiter abbrechen"] = {
179740,
399677,
399679,
},
["Echteisenpanzerung"] = {
179742,
},
["Maximale Kraft"] = {
179747,
},
["Zum Banner springen"] = {
179748,
},
["Powerup Visual - Pitstop - Tallstrider Advanced"] = {
179749,
},
["Teufelsimmunität: Magie"] = {
179752,
},
["Eisenketten"] = {
179753,
312080,
},
["Wie der Wind"] = {
179768,
355119,
},
["Invasion Prototype Visual"] = {
179769,
179770,
180449,
},
["Jump to Powerup (Get Target) - Fork, Long Wider"] = {
179771,
},
["Craig's Test Area Aura"] = {
179772,
},
["Segen erhalten"] = {
179773,
179774,
179775,
179776,
243757,
243765,
243770,
247534,
247535,
247536,
252857,
252862,
252864,
252867,
252870,
252874,
325584,
336703,
336704,
337624,
370173,
399314,
1280258,
},
["Taxi: A - Garrison to Iron Docks"] = {
179777,
179790,
192029,
192030,
},
["Beflecken"] = {
179778,
179779,
179780,
1257982,
1257983,
},
["Bombenschlitten"] = {
179786,
},
["Miall Transfer"] = {
179791,
},
["Morketh Bladehowl Transfer"] = {
179797,
},
["Zu Läufer springen"] = {
179804,
},
["Elektrischer Stolperdraht"] = {
179807,
},
["Tirions erste Begrüßung"] = {
179808,
},
["Welpling beschwören"] = {
179810,
179816,
180722,
180728,
},
["Groteske"] = {
179811,
179812,
},
["Ziel von 'Zauber umkehren'"] = {
179814,
},
["Anhänger: Zeros"] = {
179815,
},
["Zeros' Transformation"] = {
179817,
},
["Fokussierter Manastrahl"] = {
179818,
},
["Portal zum Sanktum des Hoffnungsvollen Lichts"] = {
179819,
},
["Manaleuchtfeueraura"] = {
179820,
},
["Morduntersuchung"] = {
179821,
},
["Blinzelbooster"] = {
179823,
},
["Statuenüberprüfung"] = {
179824,
180517,
},
["Welplinge befreien"] = {
179825,
},
["Drakas Unterstützung"] = {
179828,
179829,
179855,
},
["Abyssius"] = {
179831,
180549,
},
["Fragment des Zorns"] = {
179832,
180639,
},
["Fragment des Leidens"] = {
179833,
180640,
},
["Fragment der Begierde"] = {
179834,
180641,
},
["Schwester der Versuchung"] = {
179835,
180552,
},
["Faulstink"] = {
179836,
180554,
},
["Irrwisch des Hyjal"] = {
179837,
180556,
},
["Mikroverteidiger der Sonnenklingen"] = {
179838,
180559,
180560,
},
["Chaoswelpe"] = {
179839,
180624,
},
["Getriebener Diener"] = {
179840,
180519,
},
["K'ute"] = {
179841,
180666,
180667,
180668,
},
["Leichnam von Normantis beschwören"] = {
179842,
},
["Überlebenden von Normantis beschwören"] = {
179843,
},
["Wache beschwören"] = {
179845,
212830,
230903,
},
["Opferstein"] = {
179849,
},
["Khadgar hat Euch"] = {
179851,
182266,
182694,
},
["Launch Wander Cloud Variable Dest (Water Surface)"] = {
179854,
},
["Cancel Backup Aura"] = {
179856,
},
["Skull Visual"] = {
179857,
},
["Lady Liadrin rekrutieren"] = {
179859,
},
["Rätselhafte Visionen"] = {
179860,
},
["Verrostetes Konstrukt"] = {
179861,
},
["Welplinge beschwören"] = {
179862,
},
["Glitzerspur"] = {
179863,
179912,
},
["Blutschattens Verderbnis"] = {
179867,
},
["Khadgar hat Garona"] = {
179868,
},
["Blick des Dunkelmonds"] = {
179869,
},
["Gorefiend Death Mechanic"] = {
179871,
},
["Doppelt verfluchte Arakkoafeder"] = {
179872,
},
["Dunkelmond-Starrer"] = {
179873,
},
["Dunkelmond-Starrer - Passiv"] = {
179874,
},
["Kristall fallen lassen"] = {
179876,
},
["Verheerer reiten"] = {
179877,
},
["Event - AO - Error Message - No tokens"] = {
179878,
},
["Powerup - Area Trigger - Start Arch, No Game Tokens"] = {
179879,
},
["Ringe werfen"] = {
179880,
179884,
},
["Stören"] = {
179882,
243962,
299491,
305219,
305220,
305221,
305222,
344424,
346076,
374424,
},
["Welplingsrückverwandlung"] = {
179887,
},
["Krachbummpanzersteuerung"] = {
179892,
},
["Event - AO - Spectators - Cheer"] = {
179893,
},
["Schattensockel"] = {
179906,
262863,
},
["Explosive Zündung"] = {
179911,
179921,
182629,
},
["Kristall werfen"] = {
179913,
335398,
},
["Kristalle werfen"] = {
179915,
179916,
},
["Cosmetic - 2H Melee Attack - With Impact"] = {
179918,
},
["Solarsalve"] = {
179919,
179920,
179926,
},
["Großmutter Geyah"] = {
179922,
},
["Kal'gor der Ehrenhafte"] = {
179923,
},
["Bruma Sturmstein"] = {
179925,
},
["Cosmetic - 1H Melee Attack Unarmed (With Blocked Impact)"] = {
179927,
},
["Manasammlerexplosion"] = {
179935,
180254,
},
["Fieberwahnschläge"] = {
179937,
179939,
},
["Fieberwahnansturm"] = {
179938,
},
["Hinweisschild"] = {
179942,
179944,
},
["Injured Soldier - Credit Aura"] = {
179943,
},
["Wunden versorgen"] = {
179945,
189084,
230266,
231904,
239950,
326969,
330012,
},
["Injured Soldier - Kill Credit"] = {
179946,
},
["Phiole des Feuerschluckers"] = {
179950,
},
["Renn-MiniZep"] = {
179954,
},
["_JKL Area Trigger Charge Test <Effect>"] = {
179955,
},
["_JKL Area Trigger Charge Test"] = {
179956,
},
["Teufelsfeuerkohlenpfanne"] = {
179957,
180848,
180851,
181860,
181869,
181876,
},
["Cannon Exit Jump"] = {
179965,
},
["Gryan Starkmantel rekrutieren"] = {
179966,
},
["Gut geschmierte Rüstung"] = {
179967,
},
["Flasche schnappen"] = {
179968,
},
["Karierte Flagge"] = {
179969,
},
["Blacksmith Hammer Visual"] = {
179970,
},
["Dunkelmond-Kanone"] = {
179971,
},
["Darkmoon Cannon Fire Cosmetic"] = {
179972,
},
["Banner anzünden"] = {
179974,
378156,
},
["Berührung der Verdammnis"] = {
179977,
179978,
182170,
185062,
186872,
189434,
},
["Aura der Verachtung"] = {
179986,
179987,
180789,
180790,
180798,
180946,
180952,
355826,
355827,
1276929,
1276934,
},
["Gefräßige Schatten"] = {
179990,
206922,
222326,
},
["Aura der Bösartigkeit"] = {
179991,
179993,
180804,
180806,
180810,
},
["Unheilsquell"] = {
179992,
179995,
},
["Markierungen"] = {
179994,
180103,
},
["Manaextraktor"] = {
179996,
},
["Conversation - Draka Near Bleeding Hollow"] = {
179998,
},
["Siegel des Verfalls"] = {
179999,
180000,
184985,
184986,
},
["Trefft Liadrin zum Abflug"] = {
180001,
},
["Ihr habt Garona traurig gemacht!"] = {
180002,
},
["Embellish"] = {
180003,
},
["Ansturm des Vollstreckers"] = {
180004,
},
["Conversation - Draka Near Cultists"] = {
180005,
},
["Cosmetic Add Death"] = {
180006,
},
["Schallender Schlag"] = {
180008,
182635,
224738,
244321,
248475,
254926,
257997,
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
343209,
},
["Garona spricht"] = {
180009,
},
["Conversation - Tharguk Shouts Near Cannon"] = {
180010,
},
["Khadgar bringt Euch zurück"] = {
180011,
},
["Schattenringe"] = {
180012,
},
["Summon Victory Movie"] = {
180013,
},
["Erdrückende Dunkelheit"] = {
180016,
180017,
181534,
182788,
182797,
185513,
185520,
185522,
185523,
186358,
222043,
229162,
229163,
229164,
250821,
254008,
277548,
430282,
430288,
432633,
1233074,
1247719,
1247720,
1247721,
1279127,
1279130,
1279131,
1279133,
1279136,
1279137,
1279138,
},
["Runas beschwören"] = {
180019,
180081,
},
["Wächteraura von Runas"] = {
180020,
},
["Heilung des Vorboten"] = {
180025,
180826,
181989,
181990,
183523,
},
["Szenario \"Die Verheerte Küste\" starten"] = {
180028,
},
["Teleport zum Verlies"] = {
180029,
191484,
},
["Tasche mit Splitterbomben"] = {
180030,
},
["Glutodem"] = {
180033,
228785,
236561,
1283598,
1283600,
},
["Infernogeschoss tragen"] = {
180036,
},
["Schutz des Souveräns"] = {
180040,
187355,
},
["Schreckliches Antlitz"] = {
180042,
182533,
189608,
462158,
462159,
},
["Erzmagier Khadgar in Dalaran treffen"] = {
180043,
},
["Conversation - Mutumba Attracts Player"] = {
180044,
},
["Hafenkanone laden"] = {
180045,
},
["Conversation - Mutumba At Hub"] = {
180049,
},
["Summon Mutumba To Run To Hub"] = {
180051,
},
["Dalaran-Videosequenz"] = {
180053,
},
["Bonusziel freigeschaltet"] = {
180056,
},
["Anhängerin: Garona die Halborcin"] = {
180057,
},
["Kristall verschmelzen"] = {
180058,
},
["Ring drehen"] = {
180059,
180060,
180061,
},
["Ring untersuchen"] = {
180062,
},
["Dronen verschwinden lassen"] = {
180064,
},
["Höllenbestie erschaffen"] = {
180065,
180067,
188002,
188003,
190195,
190196,
190704,
190705,
199393,
199396,
219418,
219419,
219443,
219452,
239528,
239530,
239538,
},
["Runaswächter beschwören"] = {
180066,
},
["Runas der Geschmähte: Gespräch mit Senegos"] = {
180074,
},
["Verderbnisentzug"] = {
180076,
187448,
187655,
190735,
},
["Tracking Quest - Temple of Sha'naar"] = {
180078,
182393,
},
["Teufelsfeuermunition"] = {
180079,
180145,
180147,
180226,
180230,
180236,
180264,
181431,
186016,
},
["Kanonengeschoss tragen"] = {
180084,
},
["Geschoss fallen lassen"] = {
180085,
},
["Mechagnom"] = {
180091,
},
["Drake Ride Conversation"] = {
180101,
},
["Mana absorbieren"] = {
180104,
230218,
},
["Error Message Test"] = {
180105,
},
["Mogors Schatztruhe beschwören"] = {
180107,
180108,
},
["Mikro-Garni-Blaster beschwören"] = {
180109,
},
["Conversation - Draka Off Bridge"] = {
180110,
},
["Conversation - Draka - Death of Rulkrik"] = {
180111,
},
["Conversation - Draka - Death of Magril"] = {
180112,
},
["Pylonen zerstören"] = {
180113,
},
["Teufelspylonen beschwören"] = {
180114,
},
["Explosive Energie"] = {
180116,
186880,
189198,
},
["Besudelte Energie"] = {
180117,
186881,
189199,
},
["Conversation - Draka at the Gates"] = {
180118,
},
["Explosiver Schock"] = {
180119,
},
["Globule Trigger"] = {
180121,
},
["Blutwoge"] = {
180127,
384361,
384362,
438620,
438658,
438824,
443275,
443641,
461510,
461512,
461519,
461596,
461880,
461881,
461920,
1254826,
},
["Edikt der Ächtung"] = {
180128,
180156,
180160,
180161,
180167,
180686,
182425,
182429,
182459,
185241,
188670,
},
["Nach dem Leben trachten"] = {
180133,
180146,
180148,
185034,
185038,
},
["Wichtel erschaffen"] = {
180134,
182922,
197246,
203020,
212787,
219258,
296558,
},
["Geister ermächtigen"] = {
180142,
180192,
180202,
180203,
180204,
180205,
180422,
180886,
180887,
180890,
},
["Teufelsblutwoge"] = {
180143,
},
["Launch Kill Quest"] = {
180144,
},
["Questlog Cleanup"] = {
180151,
180152,
180196,
},
["Allgegenwärtige Gerechtigkeit"] = {
180157,
},
["Springender Hammer der Gerechtigkeit als Zielzauber"] = {
180158,
},
["Mikro-Garni-Blaster - Sample 1"] = {
180162,
},
["Berührung des Leids"] = {
180164,
180166,
180168,
180684,
185237,
185238,
188176,
},
["Mikro-Garni-Blaster - Sample 2"] = {
180165,
},
["Mikro-Garni-Blaster - Sample 3"] = {
180169,
},
["Angeschwollen"] = {
180171,
},
["Runenverziert"] = {
180172,
},
["Wogen"] = {
180173,
200071,
216251,
463865,
},
["Teuflische Machenschaften: Dämonenjäger beschwören - Weiblicher Nachtelf"] = {
180174,
},
["Teuflische Machenschaften: Dämonenjäger beschwören - Männlicher Blutelf"] = {
180175,
},
["Teuflische Machenschaften: Dämonenjäger beschwören - Männlicher Nachtelf"] = {
180176,
},
["Blutpakt"] = {
180178,
180180,
182230,
182231,
182232,
182233,
182237,
183861,
262213,
445257,
445272,
1288480,
},
["Legionsinvasion"] = {
180179,
184190,
187092,
216776,
217514,
218273,
218285,
218336,
218337,
227520,
227521,
232186,
233539,
240622,
384604,
384664,
384666,
1240253,
},
["Herz der Flamme"] = {
180182,
},
["Draw Power Trigger"] = {
180186,
},
["Effekte der Heimsuchung"] = {
180188,
},
["Im Todesfall untertauchen"] = {
180193,
},
["Taxi: H - From Vol'mar to Iron Front - JMC"] = {
180195,
},
["Bombenladung"] = {
180197,
},
["Geschredderte Rüstung"] = {
180200,
410167,
},
["Senegos A beschwören"] = {
180208,
},
["Senegos B beschwören"] = {
180209,
},
["Bindungen des Schreckensscheusals"] = {
180214,
},
["Flüchtige Teufelskugel"] = {
180221,
182992,
189627,
},
["Montierte Gronnkanonen"] = {
180222,
184171,
},
["Flüchtige Teufelsexplosion"] = {
180223,
},
["Teufelsabstimmung"] = {
180227,
},
["Tüftlerstadt abspielen"] = {
180228,
},
["Klagelied der Hochgeborenen abspielen"] = {
180229,
},
["Nachtweise abspielen"] = {
180233,
},
["Gnomeregan abspielen"] = {
180235,
},
["Exodar abspielen"] = {
180237,
},
["Der Fluch der Worgen abspielen"] = {
180239,
},
["Der Weg des Mönchs abspielen"] = {
180240,
},
["Lied von Liu Lang abspielen"] = {
180241,
},
["Engel abspielen"] = {
180242,
},
["Geist abspielen"] = {
180245,
},
["Teufelsfeuermunition sammeln"] = {
180247,
},
["Dschungel abspielen"] = {
180249,
},
["Magie abspielen"] = {
180250,
},
["Der Schwarze Tempel abspielen"] = {
180253,
},
["Unbesiegbar abspielen"] = {
180255,
},
["Konstrukt ist böse"] = {
180257,
},
["Konstrukt ist gut"] = {
180258,
},
["Bronze Jam abspielen"] = {
180259,
},
["Grimoire der Eile"] = {
180265,
},
["Schattenkugel"] = {
180270,
270720,
429937,
1222895,
1222896,
1238920,
},
["Violette Welle"] = {
180271,
180273,
180274,
180275,
180648,
180649,
180650,
180651,
},
["Mächtiger Gesundheitsstein"] = {
180272,
262031,
262080,
1271699,
},
["Fuse Crystal Impact"] = {
180276,
},
["Kristall einsammeln"] = {
180277,
},
["Teufelswolf beschwören"] = {
180279,
},
["Beschwörung aufrechterhalten: Teufelswache"] = {
180286,
},
["Beschwörung aufrechterhalten: Wichtel"] = {
180287,
},
["Beschwörung aufrechterhalten: Succubus"] = {
180288,
},
["Beschwörung aufrechterhalten: Wolf"] = {
180289,
},
["Aschenschlag"] = {
180290,
193984,
193985,
193986,
193987,
},
["Stellagosas Rettung: Teufelskette"] = {
180291,
},
["Agapanthus: Gespräch"] = {
180292,
},
["Reißt Euch in Stücke"] = {
180293,
180294,
},
["Camusamen von Tanaan"] = {
180297,
},
["Gaijuperle beschwören"] = {
180299,
},
["Infernalischer Sturm"] = {
180300,
180309,
180312,
187592,
187593,
187594,
187595,
249854,
249855,
249856,
249857,
},
["Orangefarbene Welle"] = {
180301,
180302,
180303,
180304,
180652,
180653,
180654,
180655,
},
["Grüne Welle"] = {
180305,
180306,
180307,
180308,
180656,
180657,
180658,
180659,
},
["Auge von Anzu werfen"] = {
180310,
},
["Dämonenbesessenheit"] = {
180313,
180314,
190687,
190688,
238540,
238647,
284011,
291799,
},
["In Magen teleportieren"] = {
180315,
},
["In Magen teleportieren - Ende"] = {
180318,
},
["Anspornendes Gebrüll"] = {
180319,
189535,
},
["Hyldsmeet Proto-Drake No Rider Peridoic"] = {
180320,
},
["Tractor Beam"] = {
180326,
},
["Teufelsfeuereruption"] = {
180328,
180329,
1223204,
1293157,
},
["Anhängervertrag: Harrison Jones"] = {
180332,
},
["Teufelsfeuerwichtel beschwören"] = {
180333,
180334,
180339,
183286,
183287,
184292,
184294,
},
["Summon Khadgar - Free Garona Scene"] = {
180335,
},
["Zähflüssige Bestie beschwören"] = {
180337,
180338,
180341,
},
["Teufelsschwindler beschwören"] = {
180340,
},
["Riesige Perle"] = {
180342,
},
["Hold the Orb"] = {
180344,
},
["Fighting Shadow Garona [INTERNAL ONLY]"] = {
180346,
},
["Summon Shadow Garona"] = {
180347,
},
["Shadow Garona Timing Aura"] = {
180348,
},
["Victory Aura [INTERNAL ONLY]"] = {
180349,
},
["Player Detection"] = {
180350,
243546,
247354,
},
["Betrachter beschwören"] = {
180352,
},
["Eisenschmiede abspielen"] = {
180357,
},
["Normale Garnisonsmusik abspielen"] = {
180360,
180694,
},
["Teufelsverderbnis beim Heranziehen entfernen"] = {
180362,
},
["Gebirge abspielen"] = {
180363,
},
["Teufelsversengen"] = {
180367,
252457,
},
["Fließender Schlag"] = {
180368,
180369,
180371,
201024,
204573,
},
["Wappenrock von Theramore erstellen"] = {
180373,
},
["Schreckensklingen"] = {
180374,
180376,
201027,
204086,
204087,
219653,
219654,
233404,
},
["Klingennetz!"] = {
180380,
},
["Schwerer Wurf"] = {
180384,
180386,
182183,
182194,
182209,
182389,
182390,
424235,
},
["Passive Schadensverringerung der Teufelswache"] = {
180390,
},
["Teufelsflammenkugel"] = {
180391,
},
["Oper von Karazhan abspielen"] = {
180393,
},
["Fluch der Qual"] = {
180395,
1258434,
1287484,
},
["Das Argentumturnier abspielen"] = {
180397,
},
["Feendrachen abspielen"] = {
180398,
},
["Totems des Grauschlunds abspielen"] = {
180400,
},
["Berge des Donners abspielen"] = {
180401,
},
["Schreckenswache beschwören"] = {
180402,
},
["Dunkelmond-Karussell abspielen"] = {
180403,
},
["Zornbringer beschwören"] = {
180404,
},
["Die Insel Shalandis abspielen"] = {
180405,
},
["Teufelsfeuersalve"] = {
180417,
183449,
183452,
340793,
342532,
},
["Sonnenberührte Feder von Rukhmar"] = {
180420,
},
["Larry Test Polymorph Dreadlord"] = {
180427,
},
["Invasion Pre-Event Large"] = {
180428,
},
["Invasion Pre-Event Medium"] = {
180430,
},
["Invasion Pre-Event Small"] = {
180431,
},
["Legionsinvasion erschaffen"] = {
180433,
216240,
216241,
220433,
},
["Rune bannen"] = {
180434,
},
["Mächtiger Seelenbrunnen"] = {
180438,
},
["Rukhmars heiliges Angedenken"] = {
180441,
},
["Entfesseln"] = {
180442,
180444,
203333,
334079,
339346,
342826,
343415,
344391,
1225692,
},
["Unbenutzte Klingennetzfalle"] = {
180454,
},
["Klingennetzfalle"] = {
180455,
180485,
182875,
},
["Unheilige Auferstehung"] = {
180457,
226096,
},
["Champion der Allianz"] = {
180458,
},
["Blood Globule Spawn"] = {
180459,
},
["Schriftrolle verbrennen"] = {
180462,
},
["Dimensional Anchor Cosmetic"] = {
180465,
},
["Die Welplinge befreien"] = {
180466,
},
["Dancing Flames HD"] = {
180468,
},
["Repräsentanten herbeirufen"] = {
180471,
180475,
180476,
181560,
181561,
181562,
181613,
186075,
},
["live update test"] = {
180479,
},
["Nexus der Seelen"] = {
180491,
},
["Hexagon"] = {
180492,
181127,
181214,
182025,
183983,
197569,
197861,
260979,
261235,
261236,
261287,
261288,
286206,
286207,
},
["Legionsinferno"] = {
180493,
},
["Summon BH Channeler"] = {
180494,
180495,
},
["Tracking Quest - Zeth'Gol"] = {
180499,
180501,
},
["Stellagosa beschwören"] = {
180503,
180542,
180770,
},
["Quest annehmen"] = {
180505,
181058,
181059,
181060,
181061,
185746,
186701,
191185,
198604,
204814,
232915,
232921,
232923,
232924,
232925,
232932,
232933,
232934,
232935,
232936,
232937,
232938,
232939,
232940,
232941,
232942,
232943,
232944,
232945,
232946,
232947,
232948,
232949,
232950,
232952,
232954,
232955,
232956,
232957,
232959,
232960,
232961,
232962,
232963,
232964,
232965,
232966,
233057,
262337,
387535,
},
["Vorsichtig aufheben"] = {
180515,
370778,
},
["Summon Hawk (Holder of Giant Eyes)"] = {
180518,
},
["Cosmetic - Emote Eat Crystal - Pet"] = {
180520,
},
["Angreifer erschaffen"] = {
180521,
180522,
},
["Quell der Verderbnis"] = {
180526,
299463,
},
["Welpling erschaffen"] = {
180527,
183986,
},
["Welplinge werfen"] = {
180529,
180530,
},
["Welpling werfen"] = {
180531,
},
["Besudelte Schatten"] = {
180533,
180568,
180569,
189748,
},
["Verderbte Explosion"] = {
180534,
},
["Agapanthus beschwören"] = {
180535,
},
["Anhänger von Agapanthus A beschwören"] = {
180536,
},
["Anhänger von Agapanthus B beschwören"] = {
180537,
},
["Schlaf des Suchers"] = {
180538,
},
["In Drachen verwandeln"] = {
180541,
},
["Versteckspiel!"] = {
180543,
180544,
},
["Mystischer Runensäbler"] = {
180545,
},
["Teufelsrakete"] = {
180546,
194541,
194557,
},
["Teufelsmacht"] = {
180547,
200627,
200634,
219153,
387338,
},
["Leviathanschlüpfling"] = {
180548,
},
["Kampfstimulanzien"] = {
180550,
},
["Cosmetic - Infernal - Fall apart/Rebuild - Pet"] = {
180551,
},
["Cosmetic - Entice & Force Love Reaction - Pet"] = {
180553,
},
["Stinkbombe"] = {
180555,
258979,
258986,
401214,
432156,
},
["Cosmetic - Grow a Tiny Tree - Pet"] = {
180557,
},
["Aggramars Segen"] = {
180558,
197102,
197103,
255200,
},
["Copy Damage from Yaeger 357 to 369"] = {
180562,
180567,
},
["Terrie's Awesome Bloodlust Test Spell"] = {
180574,
},
["Cosmetic - Bloody Ghost Aura"] = {
180576,
},
["Wetter"] = {
180577,
238513,
238514,
238516,
262869,
346701,
},
["Cosmetic - Blood Spirit"] = {
180579,
},
["Leibwächterschrumpfer"] = {
180580,
181639,
181640,
181641,
181642,
181644,
181645,
181646,
},
["Kaltes Gebirge abspielen"] = {
180581,
},
["Buch fallen lassen"] = {
180582,
180583,
180584,
180585,
180586,
180587,
180588,
},
["Hetzschrift tragen"] = {
180589,
},
["Sleeping Sleep - Battle Pet"] = {
180590,
},
["Freeze (no visual) - AWK"] = {
180591,
},
["Adored - Pet"] = {
180594,
},
["Terrie's Awesome Time Warp Test Spell"] = {
180597,
},
["Terrie's Awesome Heroism Test Spell"] = {
180598,
},
["Push Week 2 Quests"] = {
180599,
},
["Bollwerk der Tyrannin"] = {
180600,
180602,
181692,
},
["Spirit Count <NNF>"] = {
180601,
},
["Besudelter Boden"] = {
180604,
220911,
220916,
221967,
221980,
363965,
363970,
363982,
1282643,
1282656,
},
["Richthammer der Tyrannin"] = {
180608,
189489,
189493,
},
["Hat kürzlich 'Todesstoß' genutzt"] = {
180612,
},
["_JKL Hat on a cat test"] = {
180615,
},
["Orgrimmar abspielen"] = {
180616,
},
["Teufelskristall inaktiv"] = {
180625,
180626,
180627,
},
["Teufelskristallhaut"] = {
180630,
180631,
180632,
},
["Gegnerische Linie durchbrochen"] = {
180634,
},
["Explosive Runen"] = {
180638,
180642,
181296,
187660,
},
["Enrage - Battle Pet"] = {
180643,
},
["Geballte Faust"] = {
180644,
},
["Transponderpaket"] = {
180645,
224454,
},
["Einflüsterungen des Leidens"] = {
180646,
},
["Aufziehende Dunkelheit"] = {
180660,
180661,
180678,
182273,
1255749,
1255750,
1261253,
},
["Renaults Geist beschwören"] = {
180673,
},
["Wächterblick"] = {
180675,
183198,
294537,
388056,
393774,
},
["Push Week 3 Quests"] = {
180679,
},
["Aufgeladene Schuppen"] = {
180681,
},
["Kriegsmarsch abspielen"] = {
180682,
},
["Donnerfels abspielen"] = {
180683,
},
["Mulgoreebene abspielen"] = {
180685,
},
["Unterstadt abspielen"] = {
180687,
},
["Zul'Gurub-Voodoo abspielen"] = {
180689,
},
["Die Zandalari abspielen"] = {
180691,
},
["Silbermond abspielen"] = {
180692,
},
["Rettet den Kriegshäuptling abspielen"] = {
180693,
},
["Quälende Heimsuchung"] = {
180695,
},
["Bossgesundheit"] = {
180696,
},
["Jeremy's Nova"] = {
180697,
},
["\"Legenden von Azeroth\" freischalten"] = {
180698,
},
["Interaktion mit Welpling"] = {
180700,
},
["Broken Shore Screen Effects"] = {
180701,
},
["Anhängerfähigkeit umlernen"] = {
180702,
},
["Anhängereigenschaft umlernen"] = {
180703,
},
["Rush Order Visual"] = {
180704,
},
["Legionsportal zerstört"] = {
180705,
},
["\"Die Brennende Legion\" freischalten"] = {
180706,
},
["Schrecken der Legion"] = {
180707,
180782,
},
["Intro Conversation 1"] = {
180708,
225430,
},
["Unsichtbares Dalaran"] = {
180710,
},
["Jukebox Visual"] = {
180711,
},
["Letzter Atem"] = {
180712,
183991,
183993,
1266500,
},
["Jukebox Player Visual"] = {
180714,
},
["Teufelsverderbnis"] = {
180715,
180771,
182042,
182159,
184383,
184396,
184398,
184430,
184817,
184820,
184821,
184823,
184826,
184827,
185856,
188796,
189508,
193979,
227287,
227318,
228658,
230142,
232068,
232872,
236436,
237175,
237176,
237187,
237393,
237846,
237847,
239026,
239461,
240087,
241424,
241429,
416206,
422562,
1214370,
1272258,
},
["Überwucherter Sternensog"] = {
180716,
},
["Item - Druid WoD PvP Balance 4P Bonus"] = {
180717,
},
["Himmlische Wut"] = {
180719,
},
["Korkenknall"] = {
180720,
},
["Item - Mage WoD PvP Frost 2P Bonus"] = {
180721,
180723,
},
["Rutschiges Eis"] = {
180724,
180740,
327508,
327509,
327511,
368849,
382144,
382148,
382151,
},
["Fortschrittsbalkenüberprüfung"] = {
180730,
},
["Fortschrittsbalken aufladen"] = {
180732,
181044,
181050,
},
["Aufwertung"] = {
180733,
180734,
180735,
180736,
246711,
247249,
247251,
293779,
293780,
296653,
345966,
345970,
345971,
356612,
361234,
361235,
370354,
387544,
397769,
397770,
397771,
404501,
404504,
425694,
425695,
425715,
425749,
425752,
},
["Statisches Feld aufheben"] = {
180737,
},
["Item - Mage WoD PvP Frost 4P Bonus"] = {
180741,
},
["Item - Monk WoD PvP Windwalker 2P Bonus"] = {
180743,
},
["Verlorene Missionsbefehle"] = {
180744,
},
["Salziges Kalmarröllchen"] = {
180757,
},
["Eingelegter Aal"] = {
180758,
},
["Extragroßes Fischbrötchen"] = {
180759,
},
["Peitschflossenfilet"] = {
180760,
},
["Butterstör"] = {
180761,
},
["Schläfersushi"] = {
180762,
},
["Verrat"] = {
180763,
457030,
},
["Item - Paladin WoD PvP Holy 4P Bonus"] = {
180766,
},
["Glaubensbunker"] = {
180767,
},
["Stellagosa"] = {
180768,
},
["Larry Test Polymorph High Arakkoa Warrior"] = {
180772,
},
["Kellermeister Voodani beschwören"] = {
180773,
},
["Überwältigende Flammen"] = {
180776,
},
["Explosive Flammen"] = {
180777,
},
["Ruf der Flamme"] = {
180779,
180793,
180794,
180799,
338303,
1259712,
},
["Elunes Garten"] = {
180786,
},
["Teleport zur Garnison"] = {
180791,
188792,
},
["Mondlichtkanalisierung"] = {
180792,
},
["Dunkles Band"] = {
180796,
246943,
246944,
246945,
},
["Unheilschwinge der Verlassenen herbeirufen"] = {
180797,
185582,
},
["Kanalisierung des Orakels"] = {
180800,
},
["Wächter zerstören"] = {
180801,
},
["Licht der Erlösung"] = {
180803,
180807,
180811,
},
["Alexandros Mograine beschwören"] = {
180812,
337245,
},
["Push Week 1 Quests"] = {
180823,
},
["Schlafspore"] = {
180824,
180825,
},
["Runenstachel"] = {
180830,
180831,
180832,
},
["Garnisonsspäherbericht"] = {
180833,
},
["Eine Klaue wäscht die andere: Gespräch"] = {
180835,
},
["Fire Ascendance"] = {
180841,
},
["Luftaszendenz"] = {
180842,
},
["Wasseraszendenz"] = {
180843,
},
["Säureberstgoren beschwören"] = {
180845,
180879,
},
["Der Tod des Ältesten: Gespräch annehmen"] = {
180847,
},
["Schotlingschwarm"] = {
180849,
180856,
180858,
180902,
},
["Aschenbringer aufnehmen"] = {
180850,
180903,
181257,
182354,
199827,
225110,
},
["Späherbericht: Magnarok"] = {
180852,
},
["Höllenfeuerangriff"] = {
180854,
180934,
181096,
182004,
182044,
183843,
185026,
185592,
185593,
185634,
185643,
185644,
185645,
185646,
185664,
185665,
185671,
185672,
185678,
185679,
185680,
185681,
185682,
185683,
185700,
185701,
185758,
185832,
185885,
185888,
185894,
185895,
185896,
185991,
186002,
},
["Geladenes Transponderpaket"] = {
180860,
},
["Vision des Todes"] = {
180861,
180866,
181488,
181517,
182030,
182428,
182433,
184320,
184329,
185458,
189242,
},
["Hungern"] = {
180864,
1301385,
1301386,
1301387,
1301388,
1330111,
},
["Sieht Runas auf Mana"] = {
180865,
},
["Erdhieb"] = {
180868,
223963,
394765,
394770,
},
["Verstärktes Beschwörungsritual"] = {
180873,
},
["Fronttransport"] = {
180874,
},
["Würgekette"] = {
180880,
},
["Eiserner Sprung"] = {
180885,
180888,
180889,
},
["Teufelsbeschuss"] = {
180894,
182705,
192991,
199833,
200728,
200740,
200742,
200744,
200746,
211052,
211053,
222703,
222707,
235458,
241981,
241982,
242747,
258925,
258926,
388070,
400185,
},
["Spritzstatus des Gezeitenteichs"] = {
180895,
},
["Tracking Quest Complete- Aggramar's Vault"] = {
180896,
},
["Hydrakopf erschaffen"] = {
180897,
180898,
},
["Tracking Quest Cleared- Aggramar's Vault"] = {
180900,
},
["Remove Shadow of Death Aura"] = {
180901,
},
["Eilauftrag: Scheune"] = {
180905,
},
["Eilauftrag: Sägewerk"] = {
180906,
},
["Summon Demon - Quest Razing Your Rivals"] = {
180907,
},
["Irrwisch wiederbeleben"] = {
180910,
},
["Summon Demon - Quest Captured Imp"] = {
180911,
},
["Tanaan Wave Event: Summon Reshad"] = {
180912,
},
["Brennender Himmel"] = {
180914,
189062,
193243,
385151,
427417,
427419,
427420,
427421,
},
["Wille der Nathrezim"] = {
180915,
},
["Flug zur Verheerten Küste"] = {
180919,
183677,
183681,
184177,
193478,
195236,
195237,
197545,
197552,
197554,
197878,
197879,
197881,
197883,
199021,
201568,
202229,
202261,
209441,
209758,
216520,
227213,
227226,
227230,
231695,
232728,
233134,
233518,
233953,
},
["Alexandros Mograine gerächt"] = {
180920,
},
["Vier Reiter besiegt"] = {
180921,
},
["Alexandros Mograine besiegt"] = {
180922,
180978,
},
["Horde beschwören"] = {
180923,
181907,
181910,
},
["Allianz beschwören"] = {
180924,
181906,
181909,
},
["Paladin beschwören"] = {
180925,
181905,
181908,
},
["Ätzende Explosion"] = {
180926,
242153,
242156,
242157,
242161,
242162,
420791,
420795,
420796,
421014,
1295209,
1318849,
1318850,
1318851,
},
["Schwarzfelsschubdüsen"] = {
180927,
},
["Force Item: Iskar's Tome of Shadows"] = {
180929,
},
["Wirbelnde Leere"] = {
180932,
180937,
274712,
274714,
1259685,
},
["Druiden wecken"] = {
180935,
},
["Buchband der Dämonenkunde"] = {
180938,
180941,
241545,
},
["Leerenbombe"] = {
180939,
180940,
245903,
246026,
247175,
247176,
247180,
247197,
404027,
404033,
404035,
404040,
404042,
404046,
404048,
404059,
404060,
404062,
404167,
1220962,
1248138,
1248219,
},
["Dark Ascension - Abandon Cleanup"] = {
180942,
},
["Dark Ascension: Abandon Cleanup 1"] = {
180943,
},
["Belagerungsnova"] = {
180944,
180945,
180955,
181094,
187760,
188575,
188576,
188577,
188579,
188580,
189563,
189600,
},
["Fel Meteor (Large)"] = {
180947,
},
["Gedanken entstellen"] = {
180950,
},
["Malinoths Blut"] = {
180953,
},
["Tanaan Wave Event: Summon Scene 2"] = {
180957,
},
["Tanaan Wave Event: Scene"] = {
180958,
},
["Erhöhte erhaltene Heilung"] = {
180959,
},
["Erhöhte Gesundheit"] = {
180960,
223762,
},
["Erhöhte Heilungsregeneration"] = {
180961,
},
["Erhöhtes Tempo"] = {
180963,
},
["Erhöhter kritischer Schaden"] = {
180964,
},
["Erhöhte Laufgeschwindigkeit"] = {
180965,
},
["Verringerter erlittener körperlicher Schaden"] = {
180966,
},
["Verringerter Kontrollverlust"] = {
180967,
},
["Erhöhter regelmäßiger Schaden"] = {
180968,
},
["Erhöhter Begleiterschaden"] = {
180969,
},
["Erhöhte Kraft"] = {
180970,
},
["Schulterdämon"] = {
180975,
180985,
181013,
239343,
239353,
},
["Flug zum Sanktum des Hoffnungsvollen Lichts"] = {
180977,
},
["Wiedererkennung"] = {
180982,
},
["Befehlstisch"] = {
180983,
185718,
187275,
192250,
192254,
192377,
193406,
194904,
203050,
280629,
280630,
},
["Vom Licht gesegnet"] = {
180984,
245272,
},
["Blutritter beschwören"] = {
181006,
185876,
186057,
186080,
186252,
},
["Versteinerung bannen"] = {
181007,
},
["Anhänger: Maxwell Tyrosus"] = {
181009,
},
["Eslasea beschwören"] = {
181010,
},
["Einführung der Säulen der Schöpfung"] = {
181011,
},
["Schulterdämon - Aufräumen"] = {
181015,
},
["Steine der Schöpfung beschwören"] = {
181019,
181021,
181022,
181023,
181024,
181025,
181026,
181027,
},
["Sharazaan beschwören"] = {
181029,
},
["Tirion Fordring beschwören"] = {
181032,
},
["Daglop pingen 1"] = {
181035,
},
["Daglop pingen 2"] = {
181036,
},
["Daglop pingen 3"] = {
181037,
},
["Daglop pingen 4"] = {
181038,
},
["Zierruhestein"] = {
181040,
1220723,
},
["Charge Prototype"] = {
181051,
},
["Rissverbindung"] = {
181054,
},
["Leylinientransfer"] = {
181055,
},
["Leylinienmagie"] = {
181056,
},
["Leylinienriss"] = {
181057,
224760,
224761,
224762,
233023,
233091,
233092,
},
["Ultimatives Kampftraining"] = {
181062,
},
["Diener rufen"] = {
181063,
199817,
},
["Cloaked Shadowraider Visual"] = {
181064,
},
["Schattenräuber sehen"] = {
181065,
181066,
},
["Bau der Schläfer"] = {
181069,
},
["Reshads flüchtige Mixtur"] = {
181070,
181071,
},
["Eichenherz"] = {
181072,
},
["Verteidigung der Uralten Könige"] = {
181074,
},
["Koda beschwören"] = {
181076,
},
["Blutmond anzapfen"] = {
181077,
},
["Flammenpfütze"] = {
181080,
186559,
},
["Besudelte Pfütze"] = {
181081,
186560,
},
["Runenverzierter Urstein"] = {
181083,
},
["Blutbeschmiertes Banner der Eisernen Horde"] = {
181084,
},
["Grago"] = {
181086,
},
["Blutmondgesundheit"] = {
181087,
},
["Fanal der Legion"] = {
181088,
254757,
},
["Encounter Event"] = {
181089,
},
["Arkanes Hochfelsrelikt"] = {
181095,
},
["Blutmondbossgesundheit"] = {
181097,
},
["Mal der Verdammnis"] = {
181099,
184073,
},
["Tracking Quest - Ruins of Kra'nak"] = {
181101,
181117,
},
["Eruption des Mals"] = {
181102,
190477,
},
["Encounter Spawn"] = {
181113,
},
["Geleiteter Schockimpuls"] = {
181114,
185806,
186762,
187052,
},
["Verdammnisstachel"] = {
181116,
181119,
181122,
189717,
},
["Cosmetic Fel Storm Missile"] = {
181123,
},
["6.1 - Garrison - Jukebox - Jukebox Build Completion World State Set"] = {
181124,
183082,
},
["Teluur Spawn In Visual"] = {
181130,
},
["Teufelsschuss"] = {
181131,
181132,
181134,
181871,
183868,
186820,
187630,
229056,
254147,
},
["Phasenteleport"] = {
181138,
1218142,
1218148,
1220674,
1220679,
1228169,
1235054,
1235101,
1235102,
},
["Gaur Spawn In Visual"] = {
181139,
},
["Macht des Regenbogens"] = {
181140,
},
["Schönufer beschwören"] = {
181142,
},
["Grappling Hook"] = {
181145,
181168,
181174,
467403,
},
["Besudelte Falle"] = {
181152,
181153,
239663,
239665,
},
["Sanderuption"] = {
181157,
},
["Auf der Spur des Gezeitensteins: Gespräch mit Bürger A"] = {
181164,
},
["Donnernder Sand"] = {
181167,
},
["Gogg'nathog Spawn In Visual"] = {
181169,
},
["Instabiler Sand"] = {
181177,
393043,
},
["Fleshsear Spawn In Visual"] = {
181181,
},
["Fleshsear Spawn in Finished"] = {
181182,
},
["Sandspritzer"] = {
181183,
},
["Fel Streak Targeting Periodic Trigger"] = {
181184,
},
["Fel Streak Targeting"] = {
181185,
183420,
},
["Annihilon Spawn In Visual"] = {
181186,
},
["Bear Test"] = {
181187,
},
["Bear Test 2"] = {
181189,
},
["Dämonisches Höllenfeuer"] = {
181191,
181192,
},
["Rückeroberung von Faronaar: Explosion des Legionsportals"] = {
181199,
},
["Dunkler Wahrsager"] = {
181207,
},
["Frei von Rückständen"] = {
181209,
},
["Greifhakenseil"] = {
181211,
},
["Eilauftrag: Zwergenbunker"] = {
181215,
},
["Taxi: Lion's Watch to Aktar's Post"] = {
181216,
},
["Eilauftrag: Kriegswerkstatt"] = {
181217,
},
["Portal nach Azsuna"] = {
181218,
241132,
296901,
},
["Eilauftrag: Kräutergarten"] = {
181219,
181220,
},
["Eilauftrag: Mondsturzausgrabung"] = {
181221,
},
["Eilauftrag: Frostwallmine"] = {
181222,
},
["Legionstor"] = {
181223,
},
["Taxi: Vol'mar to Aktar's Post"] = {
181225,
},
["Donnernder Aufprall"] = {
181227,
187030,
211083,
},
["Eilauftrag: Alchemielabor"] = {
181228,
181229,
181507,
},
["Eilauftrag: Schmiede"] = {
181230,
181231,
181520,
},
["Eilauftrag: Verzauberungsatelier"] = {
181232,
181233,
181524,
},
["Eilauftrag: Ingenieurlabor"] = {
181234,
181235,
181525,
},
["Eilauftrag: Schreibstube"] = {
181236,
181237,
181519,
},
["Eilauftrag: Juwelenschleiferei"] = {
181238,
181239,
181522,
},
["Eilauftrag: Gerberei"] = {
181240,
181241,
181518,
},
["Eilauftrag: Maßschneiderei"] = {
181242,
181243,
181521,
},
["Eilauftrag: Heiligtum des Gladiators"] = {
181244,
},
["Eilauftrag: Handelsposten"] = {
181245,
181246,
},
["Auf der Spur des Gezeitensteins: Gespräch bei Farondis' Ankunft"] = {
181247,
},
["Nar'thalas ist gefallen: Gespräch zu Farondis' Qual"] = {
181248,
},
["Eilauftrag: Gnomische Werkstatt"] = {
181249,
},
["Eilauftrag: Goblinwerkstatt"] = {
181250,
},
["Missionsabschlussbericht"] = {
181253,
},
["Teufelsimplosion"] = {
181255,
215762,
229051,
229054,
237716,
},
["Hügelirrwisch"] = {
181258,
181259,
},
["Spirit Aura"] = {
181260,
},
["TARGETING - Has Soul Link Aura"] = {
181262,
},
["Gezeitenfontäne"] = {
181265,
181267,
181450,
181452,
300309,
300373,
},
["Lehrenstein erschaffen"] = {
181271,
},
["Reshad Spawn"] = {
181272,
181279,
},
["Percy Spawn"] = {
181273,
181278,
},
["\"Zorn des Lichkönigs\" freischalten"] = {
181277,
},
["\"Das Weltenbeben\" freischalten"] = {
181280,
},
["Zug aufsprengen"] = {
181287,
183148,
},
["Summon Ariok 1"] = {
181289,
},
["Nethertiegel"] = {
181290,
},
["The Master's Promontory: Falling Catcher Area Trigger"] = {
181291,
},
["Teufelsflut"] = {
181292,
},
["Mächtige Teufelsflut"] = {
181293,
},
["Verdauen"] = {
181295,
189862,
},
["Mächtige explosive Runen"] = {
181297,
},
["Packende Hände"] = {
181299,
319558,
319567,
319585,
319589,
319639,
333710,
333712,
333713,
333714,
342691,
},
["Verschleppende Hände"] = {
181300,
},
["Hearthstone Flavor"] = {
181304,
},
["Explosive Eruption"] = {
181306,
181324,
256101,
256105,
256128,
307582,
307583,
307587,
307593,
308178,
314583,
314584,
331026,
},
["Besudelter Brecher"] = {
181307,
181345,
},
["Portal On Visual"] = {
181308,
},
["Spirit Form - Targeting Aura"] = {
181309,
},
["Push Week 1 Quests Cover"] = {
181310,
},
["Wirbeln im Nether: Kayn Schattenfuror, Ersatzteleport für SC"] = {
181318,
},
["Wettertest"] = {
181319,
},
["Weather Test - Effect"] = {
181320,
},
["Rechtschaffene Stärke"] = {
181328,
181337,
181352,
181911,
},
["Wie es einst war: Illidan Sturmgrimms Wächteraura"] = {
181329,
},
["Wie es einst war: Illidan Sturmgrimm beschwören"] = {
181330,
},
["Welköl beschwören"] = {
181332,
181333,
181334,
},
["Summon Ariok 2"] = {
181336,
},
["Schleimige Verderbnis beschwören"] = {
181342,
},
["Astralprojiziert"] = {
181343,
},
["Test - Clear Spirit Targeting Aura"] = {
181344,
},
["Schlitzender Prankenhieb"] = {
181346,
288516,
308938,
311748,
},
["Greifhakenkanone"] = {
181347,
181349,
181351,
181364,
181369,
181453,
182292,
182293,
182295,
182297,
182298,
182467,
182469,
182470,
182471,
182478,
182487,
182488,
182489,
182490,
182491,
182492,
182546,
182547,
182548,
182549,
182550,
182551,
182648,
182649,
182650,
182651,
182652,
182653,
182941,
182943,
183015,
215225,
215226,
215227,
215228,
232931,
324297,
324298,
347339,
},
["Hungriger Biss"] = {
181348,
},
["BH Ambush!"] = {
181350,
},
["Ausschlagen"] = {
181353,
258203,
},
["Glevenkombination"] = {
181354,
},
["Glevenstoß"] = {
181358,
183376,
183377,
253094,
253095,
},
["Flüchtige Reaktion"] = {
181365,
181370,
181371,
240884,
252172,
252174,
252185,
},
["Notiz gefunden"] = {
181373,
},
["Ruine gefunden"] = {
181376,
},
["Schrein gefunden"] = {
181377,
},
["Instabiles Anspringen"] = {
181378,
181379,
181380,
},
["Mantel von Kil'jaeden"] = {
181381,
181754,
},
["Das Licht offenbart"] = {
181382,
181387,
181707,
},
["Manareißzahn"] = {
181383,
209515,
209516,
},
["Foliant gefunden"] = {
181384,
},
["Beinkneifer"] = {
181386,
},
["Offenbarendes Licht"] = {
181388,
181389,
181764,
181766,
182506,
182508,
215385,
215386,
433919,
},
["Leylinieninfusion"] = {
181392,
},
["Salzschauer"] = {
181393,
228890,
},
["Ruf des Hochlords"] = {
181395,
},
["Zorn des Gezeitensteins"] = {
181402,
197936,
},
["Kopf der Schlange: Abschließendes Gespräch mit Farondis"] = {
181404,
},
["6.1 Pet Battles - Pet Supplies (Traveler's)"] = {
181405,
},
["Mächtige Lederpolitur"] = {
181415,
},
["Mächtige stahlgeschmiedete Essenz"] = {
181416,
},
["Mächtige Echtstahlessenz"] = {
181417,
},
["Mächtige Hexenzwirnessenz"] = {
181418,
},
["Mächtiger Taladitverstärker"] = {
181419,
},
["Mächtiger Waffenkristall"] = {
181420,
},
["Mächtiges verzaubertes Tarot"] = {
181421,
},
["Präzisionszielfernrohrjustierungsset"] = {
181422,
},
["Glotz' oktagonale Linsen"] = {
181423,
},
["Fluch der Banshee"] = {
181424,
},
["Nervenzerrüttendes Heulen"] = {
181426,
},
["Hat Schaden erlitten"] = {
181432,
},
["Seele ausstoßen"] = {
181433,
213625,
213638,
213648,
272233,
272234,
272238,
288857,
288858,
288859,
290085,
319390,
319414,
319420,
319633,
},
["Teuflischer Höllensturm"] = {
181434,
181557,
181563,
181566,
181567,
181571,
181572,
181961,
},
["Jump to Ground"] = {
181436,
},
["Weitreichender Glevenschwung"] = {
181437,
181548,
181549,
181550,
181554,
181890,
},
["Überschüssiges Mana"] = {
181438,
181439,
},
["Ariok ist hier!"] = {
181440,
181441,
},
["Nachhallende Berührung"] = {
181442,
},
["Lunarer Sturm"] = {
181445,
181446,
181448,
181449,
298992,
298993,
},
["Darkmoon Tonk Achievement Spell"] = {
181451,
},
["Dreizack der Seelen"] = {
181454,
},
["Dreizack entfernen"] = {
181456,
210231,
},
["Vision von Azshara freigeben"] = {
181460,
},
["Kavitation"] = {
181461,
189009,
189964,
247415,
247416,
247417,
292079,
292083,
292084,
416154,
416157,
},
["Teufelshieb"] = {
181462,
181463,
184334,
187994,
187995,
194979,
205090,
238618,
250701,
250703,
1216947,
},
["Gefrorene Tränen"] = {
181468,
181469,
},
["Kill Credit: Spoke with BH Ghost Chief"] = {
181472,
},
["Seele verfluchen"] = {
181473,
},
["Freigelegter Kern"] = {
181477,
181479,
219102,
219104,
269898,
269899,
360409,
360412,
366514,
366556,
366608,
366609,
367224,
1224760,
1246761,
},
["Malfurion beschwören"] = {
181481,
181853,
185825,
189996,
191653,
202555,
},
["Conversation - Reshad Ruin"] = {
181482,
},
["10 Ring Toss Win Spell"] = {
181484,
},
["Cenarius' Misere: Unterhaltung"] = {
181485,
},
["Verfluchtes Gebrechen"] = {
181486,
},
["Conversation - Reshad Note"] = {
181487,
187297,
},
["Trigger Convo - Reshad Shrine"] = {
181489,
},
["Wertvolle Splitter: Gespräch"] = {
181490,
},
["Eye Spawn Spell"] = {
181493,
},
["Greifhakenkanonenknopf"] = {
181497,
},
["Welle der Zerstörung"] = {
181498,
181499,
183876,
184578,
184617,
184687,
210913,
210916,
234807,
234808,
247419,
247432,
247440,
251736,
254201,
},
["Saat der Zerstörung"] = {
181501,
181508,
181515,
210879,
210896,
247437,
247438,
},
["Wachsende Dunkelheit"] = {
181504,
181509,
231817,
247915,
},
["Test - Inflict Shadow Damage"] = {
181514,
},
["Ogerkumpel erlernen"] = {
181523,
},
["Anhänger: Fen Tao"] = {
181526,
},
["Todesverachtung"] = {
181528,
187034,
},
["Ornithologe erlernen"] = {
181529,
},
["Wildling erlernen"] = {
181530,
},
["Mechaniker erlernen"] = {
181531,
},
["Gezeitenschmettern"] = {
181535,
186344,
286992,
286994,
378128,
378129,
388540,
455277,
455304,
464761,
471181,
},
["Rocketeer, Basic Aura"] = {
181537,
},
["Wanderluster, Basic Aura"] = {
181538,
},
["Powermonger, Basic Aura"] = {
181539,
},
["Khadgar Intro Convo"] = {
181544,
187989,
},
["Chaosschild"] = {
181545,
},
["Hafenstufe 3"] = {
181546,
224997,
},
["Freilassen"] = {
181547,
182682,
190979,
192217,
192387,
192493,
195039,
212117,
230905,
231196,
233758,
233792,
245621,
247890,
251546,
251744,
252674,
252830,
254830,
254869,
254972,
255889,
256330,
257991,
258654,
261753,
264831,
276760,
285718,
289185,
294518,
297416,
300656,
302472,
327913,
327914,
330821,
332317,
347724,
352607,
362196,
369914,
370488,
372301,
374581,
440460,
470913,
1257538,
1287193,
},
["Glorreiche Verzauberung!"] = {
181551,
},
["Sha-berührt"] = {
181552,
},
["Kaiserin beschwören"] = {
181556,
},
["Sporenbenebelten Goblin beschwören"] = {
181558,
},
["Blick von Sargeras"] = {
181559,
233457,
},
["Lieferung erzeugen - Magierturm"] = {
181564,
181565,
181677,
},
["\"Das Herz Pandarias\" freischalten"] = {
181570,
},
["Ankerzug"] = {
181573,
},
["\"Welten unter Belagerung\" freischalten"] = {
181575,
},
["\"Sturmwind\" freischalten"] = {
181576,
},
["\"Auf hoher See\" freischalten"] = {
181577,
},
["\"Eisenschmiede\" freischalten"] = {
181578,
},
["\"Kaltes Gebirge\" freischalten"] = {
181579,
},
["\"Nachtweise\" freischalten"] = {
181580,
},
["\"Gnomeregan\" freischalten"] = {
181581,
},
["Gellender Schrei"] = {
181582,
},
["\"Tüftlerstadt\" freischalten"] = {
181583,
},
["\"Exodar\" freischalten"] = {
181584,
},
["\"Der Fluch der Worgen\" freischalten"] = {
181585,
},
["\"Orgrimmar\" freischalten"] = {
181586,
},
["\"Kriegsmarsch\" freischalten"] = {
181587,
},
["\"Unterstadt\" freischalten"] = {
181588,
},
["\"Donnerfels\" freischalten"] = {
181589,
},
["\"Mulgoreebene\" freischalten"] = {
181590,
},
["\"Zul'Gurub-Voodoo\" freischalten"] = {
181591,
},
["\"Die Zandalari\" freischalten"] = {
181592,
},
["Remove Players from Death Phase"] = {
181595,
},
["\"Silbermond\" freischalten"] = {
181596,
},
["Mannoroths Blick"] = {
181597,
181617,
},
["\"Rettet den Kriegshäuptling\" freischalten"] = {
181598,
},
["\"Der Weg des Mönchs\" freischalten"] = {
181599,
},
["\"Lied von Liu Lang\" freischalten"] = {
181600,
},
["\"Engel\" freischalten"] = {
181601,
},
["\"Geist\" freischalten"] = {
181602,
},
["\"Gebirge\" freischalten"] = {
181603,
},
["\"Magie\" freischalten"] = {
181604,
},
["\"Der Schwarze Tempel\" freischalten"] = {
181605,
},
["\"Unbesiegbar\" freischalten"] = {
181607,
},
["\"Oper von Karazhan\" freischalten"] = {
181609,
},
["\"Das Argentumturnier\" freischalten"] = {
181611,
},
["Lebenskraft des Lichts"] = {
181618,
181619,
181620,
},
["Rechtschaffener Heiler"] = {
181621,
181622,
181623,
},
["Transmutieren: Magisches Feuer zu Erde"] = {
181625,
},
["Transmutieren: Magisches Feuer zu Luft"] = {
181627,
},
["Transmutieren: Magisches Feuer zu Wasser"] = {
181628,
},
["Transmutieren: Magisches Wasser zu Erde"] = {
181629,
},
["Transmutieren: Magisches Wasser zu Luft"] = {
181630,
},
["Transmutieren: Magische Erde zu Luft"] = {
181631,
},
["Transmutieren: Magische Erde zu Feuer"] = {
181632,
},
["Transmutieren: Magische Luft zu Feuer"] = {
181633,
},
["Transmutieren: Magisches Wasser zu Feuer"] = {
181634,
},
["Transmutieren: Magische Erde zu Wasser"] = {
181635,
},
["Transmutieren: Magische Luft zu Wasser"] = {
181636,
},
["Transmutieren: Magische Luft zu Erde"] = {
181637,
},
["Foliant der magischen Elemente"] = {
181638,
},
["Transmutation: Wildblut"] = {
181643,
},
["Stein des Windes"] = {
181647,
},
["Stein der Erde"] = {
181648,
},
["Stein des Wassers"] = {
181649,
},
["Stein des Feuers"] = {
181650,
},
["Foliant der Elementarsteine"] = {
181651,
},
["Erkundungsmission"] = {
181652,
456918,
},
["\"Klagelied der Hochgeborenen\" freischalten"] = {
181654,
},
["\"Feendrachen\" freischalten"] = {
181655,
},
["\"Totems des Grauschlunds\" freischalten"] = {
181656,
},
["\"Berge des Donners\" freischalten"] = {
181657,
},
["\"Dunkelmond-Karussell\" freischalten"] = {
181658,
},
["\"Die Insel Shalandis\" freischalten"] = {
181659,
},
["Illusionary Outcast Spawn"] = {
181660,
},
["Pydarter - Costume Scale"] = {
181661,
},
["Conversation - BH Chief Ghost On Enter"] = {
181664,
},
["Teuflisches Anspringen"] = {
181670,
181674,
181675,
},
["Visionen von Kilrogg"] = {
181672,
181673,
181680,
181681,
181682,
184282,
188440,
189037,
},
["Conversation - Visions of Kilrogg"] = {
181676,
},
["Stage 3 Scene Done"] = {
181678,
},
["Cancel Kilrogg Scene"] = {
181685,
},
["Späher beschwören"] = {
181686,
183448,
205485,
205487,
248474,
},
["Leiterteleport"] = {
181687,
244451,
},
["Kill Credit and Cleanup - Ally"] = {
181691,
},
["Flammenrückstände"] = {
181694,
185686,
191452,
419342,
},
["Besudelte Rückstände"] = {
181695,
185687,
191451,
},
["Ritual der Erweckung"] = {
181703,
181850,
1289683,
1289734,
1295124,
},
["Welpen befreien"] = {
181704,
212748,
},
["Kvaldirverkleidung"] = {
181705,
193226,
},
["Wilde Ausdauer"] = {
181706,
},
["Helyas Blick"] = {
181709,
},
["Event - Ariok To Guard Eye Cave"] = {
181713,
},
["Garnisonsjukebox freischalten"] = {
181715,
},
["Cancel Ariok Bodyguard"] = {
181716,
},
["Hosen erschaffen"] = {
181726,
185214,
187904,
187916,
187924,
187932,
240415,
242860,
252886,
254628,
254629,
254630,
254779,
294414,
454411,
},
["Summon Ariok 4"] = {
181727,
},
["Schmuckstück erschaffen"] = {
181732,
185220,
240421,
242864,
252882,
254782,
400691,
421775,
1270703,
},
["Teufelssucher"] = {
181735,
181736,
181738,
181792,
181793,
427688,
434404,
438973,
},
["Item - Monk WoD PvP Windwalker 4P Bonus"] = {
181742,
},
["Zähigkeit von Xuen"] = {
181744,
},
["Gul'dans Becher"] = {
181745,
181761,
181763,
},
["Teufelsdetonation"] = {
181748,
183353,
184537,
193610,
200619,
202473,
211464,
212551,
250169,
1216538,
1290812,
},
["Event - Ariok Sees Ritual Site"] = {
181755,
},
["Nachtsäblerjunges retten"] = {
181756,
},
["Fel Blood Globule Spawn"] = {
181757,
},
["Dämonischer Fußabdruck"] = {
181760,
},
["Larry Test Polymorph - Iskar - Outcast"] = {
181762,
},
["S.E.L.F.I.E.-Kamera"] = {
181765,
286166,
},
["Bleistiftfilter"] = {
181767,
},
["Iskar Transform FX"] = {
181768,
},
["Senegos Breath FX"] = {
181769,
},
["Conversation - Ariok and Angry Spirits"] = {
181771,
},
["Schwarz-Weiß-Filter"] = {
181773,
},
["\"Ghost\" Track Loot"] = {
181774,
},
["S.E.L.F.I.E.-Kamera abbrechen"] = {
181775,
257752,
262340,
355384,
385092,
1226562,
1231661,
},
["Angry Spirit Visual"] = {
181776,
},
["Todesfilter"] = {
181779,
},
["Tanaan Wave Event: Summon Scene 3"] = {
181780,
},
["Tidestone Pool FX"] = {
181782,
},
["Cosmetic - Reshad's Vision"] = {
181784,
},
["Chains of Despair Self Aura A"] = {
181786,
},
["Chains of Despair Self Aura B"] = {
181787,
},
["Helyas Laterne"] = {
181790,
},
["Verwandlung: Würdiger Krieger"] = {
181794,
},
["Retake Faronaar: Lord Perdition's Cosmetic Aura"] = {
181795,
},
["Finale Videosequenz von Azsuna"] = {
181797,
181798,
},
["Reagieren"] = {
181800,
272327,
290744,
290867,
300039,
300041,
300046,
},
["Imaginäres Strahlen"] = {
181823,
},
["Imaginäre Verderbnis"] = {
181824,
187990,
},
["Teufelsverbindung"] = {
181827,
181864,
184452,
185297,
185298,
187998,
188438,
190426,
190429,
190430,
},
["Adam's Hunter's Mark Aura - Double Debug"] = {
181830,
},
["Teufelskettenblitz"] = {
181832,
241198,
},
["Selfie schießen"] = {
181842,
257754,
262332,
385090,
1226560,
1231358,
},
["Azurschwingendrachen beschwören"] = {
181843,
},
["Generic - Aura Blue Tall  (Large)"] = {
181846,
},
["Elothir beschwören"] = {
181855,
},
["Kode Stahlklaue beschwören"] = {
181856,
},
["Summon Ysera Event Bunny"] = {
181857,
},
["Bewaffnung zerstören"] = {
181858,
181859,
},
["\"Totems of the Grizzlemaw\" Track Loot"] = {
181866,
},
["Energie verschlingen"] = {
181868,
186575,
186577,
309985,
309995,
309996,
316336,
},
["Illusion: Heilige Macht"] = {
181870,
},
["_JKL Transform Suppression Test"] = {
181872,
},
["Flucht in die Schatten"] = {
181873,
},
["Mit Elalrea sprechen"] = {
181877,
},
["Nyandra beschwören"] = {
181879,
},
["Reshad Leaves"] = {
181882,
},
["Profi-Objektiv für die S.E.L.F.I.E.-Kamera"] = {
181883,
},
["S.E.L.F.I.E.-Kamera 2.0"] = {
181884,
},
["Firebomb"] = {
181887,
181888,
},
["Mounted Gronn Cannons - Disabled"] = {
181891,
},
["Teufelsbombenbeschuss"] = {
181892,
181893,
181894,
},
["Never Use This Aura"] = {
181895,
},
["Dunkle Inquisition"] = {
181899,
181900,
181901,
181902,
181903,
181904,
},
["General Trigger 1 to DPS Add"] = {
181916,
},
["General Trigger 1 to Healer Add"] = {
181919,
},
["General Trigger 1 to Tank Add"] = {
181920,
},
["Besudelte Explosion"] = {
181921,
},
["Bodenphase"] = {
181923,
},
["Stage 3 Scene"] = {
181926,
},
["Ölspur"] = {
181931,
181932,
182003,
182668,
185283,
},
["Geheiligte Zuflucht"] = {
181933,
181944,
},
["Teufelsschlackenschlag"] = {
181945,
181947,
202590,
},
["Seelensaugerkanalisierung"] = {
181946,
},
["Verstärkter teuflischer Höllensturm"] = {
181948,
181951,
181954,
189279,
189280,
189281,
},
["Obhut des Wächters"] = {
181949,
181950,
347680,
},
["Imaginäre Winde"] = {
181953,
181956,
181957,
182017,
182082,
182691,
185752,
185757,
187037,
187038,
187041,
},
["Sargeras' Umarmung"] = {
181958,
181960,
},
["Verderbter Schlag"] = {
181962,
},
["Selbst anketten"] = {
181963,
182255,
},
["Seelenstrahlziel"] = {
181967,
},
["Sicherheitsbehälter"] = {
181970,
182151,
},
["Sekret vernichten"] = {
181971,
181972,
},
["Festmahl der Seelen"] = {
181973,
182189,
185274,
188663,
188920,
207693,
207697,
218280,
444072,
444842,
449706,
450752,
1232310,
1237270,
},
["Seelenenergie entfernen"] = {
181976,
},
["Tower Destroyed 1"] = {
181978,
},
["Finale Ship VFX"] = {
181979,
},
["Pumpe"] = {
181981,
182144,
287800,
},
["Dunkle Überreste"] = {
181982,
},
["In der Arena"] = {
181983,
203793,
301501,
340413,
},
["Ewige Vergeltung"] = {
181984,
182034,
182035,
341379,
341665,
},
["Ewiger Wächter"] = {
181986,
267922,
267923,
269351,
269361,
},
["GJC"] = {
181995,
},
["Start Quest: New Goods"] = {
181996,
182175,
},
["Instabile Kugel"] = {
182001,
185248,
185250,
187172,
303118,
303132,
},
["Mannoroths verstärkter Blick"] = {
182006,
182011,
},
["Flüchtige Feuerbombe"] = {
182010,
182523,
182534,
},
["Max Health Increase"] = {
182012,
},
["Jump to Pool"] = {
182013,
},
["Dummy Interact (Kick)"] = {
182014,
},
["Tragbares Audiofon aufstellen"] = {
182015,
},
["Eye of Anzu Hidden Movement force canceling aura"] = {
182016,
},
["Phantasmal Winds cleanup"] = {
182019,
},
["Pumpen"] = {
182021,
182139,
287799,
287860,
310107,
310110,
},
["Driftenden Jarl beschwören"] = {
182023,
},
["Späher verschwinden lassen"] = {
182029,
},
["Starrende Schatten"] = {
182031,
185072,
185092,
189425,
},
["Force Clear Advert"] = {
182036,
},
["Senegos beschwören"] = {
182037,
},
["Zerschmetterte Verteidigung"] = {
182038,
209574,
209706,
248580,
248625,
266238,
321312,
427360,
},
["Schrapnellschock"] = {
182039,
350454,
},
["Verstärkter Teufelssucher"] = {
182040,
182076,
182077,
182336,
},
["Bindungen zerstören"] = {
182046,
193480,
193637,
},
["Brodelnde Schatten"] = {
182049,
182052,
299471,
299485,
},
["Teufelsfeueransturm"] = {
182051,
182997,
184247,
190161,
},
["Vollständig aufgeladen"] = {
182055,
232880,
401169,
409539,
},
["Teufelsfeuerschlackenkugel"] = {
182056,
},
["Ashbringer - Jailer - Floating Flavor Scene"] = {
182061,
},
["Aufwärmen für Azsuna-Finale"] = {
182064,
},
["Fallender Schlag"] = {
182066,
182348,
182362,
182370,
186445,
186449,
187377,
},
["Wechselblasterrückkopplung"] = {
182081,
},
["Verstärkte Schattenmacht"] = {
182084,
182085,
182086,
182088,
185080,
},
["Hand von Gul'dan bereit"] = {
182087,
},
["Schutz vor Schattenmacht"] = {
182090,
},
["Teufelsverderbniskanalisierung"] = {
182091,
},
["Verderbnisnova"] = {
182092,
187638,
},
["Verkrustete Klauen"] = {
182096,
},
["Drachen reiten"] = {
182097,
182990,
182998,
210463,
226786,
383284,
},
["Testzauber"] = {
182100,
242495,
263441,
},
["Drachen reiten wirken"] = {
182101,
},
["Task 85743"] = {
182102,
182103,
},
["Helyas Laterne zerstören"] = {
182107,
},
["An Guarm vorbeischleichen: Kvaldirverkleidung entfernen"] = {
182109,
},
["Schlitzer der Legion"] = {
182110,
182136,
182146,
},
["Elothirs Segen"] = {
182111,
},
["Latente Kräfte"] = {
182113,
},
["Energiezuwachs"] = {
182114,
185538,
193245,
200086,
201444,
223304,
},
["Rätsel des Echtstahls"] = {
182116,
},
["Wachrütteln"] = {
182117,
280522,
280574,
325783,
334629,
376369,
},
["Teufelsraserei"] = {
182118,
217975,
227913,
237307,
254293,
417641,
474365,
1229433,
},
["Urkonstruktion"] = {
182120,
},
["Lederhandwerk der Ahnen"] = {
182121,
},
["Urweberei"] = {
182123,
},
["Der Geist des Krieges"] = {
182125,
},
["Infektiöser Fokussierkristall"] = {
182126,
},
["Urjuwelierskunst"] = {
182127,
},
["Temporale Bindung"] = {
182129,
},
["Gallenrülpser"] = {
182132,
182134,
},
["Krankhafter Schlag"] = {
182145,
},
["Dreckwolke"] = {
182147,
},
["Seuchenblitze"] = {
182150,
},
["Teufelskrallen"] = {
182153,
183678,
184419,
190679,
190680,
213575,
420668,
420669,
432789,
1262015,
},
["Conversation - Eredar and Teron on Enter"] = {
182163,
},
["Scene: Teron Defeated"] = {
182164,
},
["Scene: Teron Defeated - Gorefiend Summon"] = {
182165,
},
["Scene: Teron Defeated - Liadrin Summon"] = {
182166,
},
["Scene: Teron Defeated - Yrel Summon"] = {
182167,
},
["Blut von Mannoroth"] = {
182168,
182171,
420083,
},
["Dämonenchakram"] = {
182173,
182178,
182198,
182200,
182202,
182216,
182244,
184874,
184941,
},
["Welt - Ohne Schuhe"] = {
182176,
},
["Stiefel stehlen"] = {
182177,
},
["Blutschattens Schild"] = {
182181,
},
["Warpschritt"] = {
182184,
1295631,
1295634,
1295637,
},
["Warpspalten"] = {
182185,
},
["Conversation - Gorefiend Defeated"] = {
182186,
},
["Teufelswelpe"] = {
182188,
184480,
},
["Cancel Gorefiend Scene"] = {
182190,
},
["Höllenfeuerlohe"] = {
182191,
182192,
},
["Please Recycle!"] = {
182201,
},
["Demon Portal Visual"] = {
182206,
},
["Teufelssprung"] = {
182207,
182208,
182210,
183308,
233812,
239780,
239783,
},
["Wird von Lasern getroffen"] = {
182211,
},
["Aura zur Zusammenrufsverhinderung"] = {
182213,
},
["Teron Ende!"] = {
182214,
},
["Test Grid"] = {
182215,
},
["Teufelsfeuerüberrest"] = {
182218,
},
["Sturmböe unterbrechen"] = {
182219,
},
["Portal nach Vol'mar"] = {
182220,
},
["Spawn Gul'dan Visual"] = {
182221,
},
["Scene: Fel Cannon Explodes - Fel Cannon"] = {
182222,
},
["Scene: Fel Cannon Explodes"] = {
182223,
},
["Gul'dan Spire Cosmetic Channel Visual"] = {
182224,
},
["Klingenknochenhaken"] = {
182226,
},
["Portal zur Löwenwacht"] = {
182228,
},
["Please Recycle"] = {
182229,
},
["Unbeugsamer Wille"] = {
182234,
182496,
182497,
182531,
216693,
216699,
216700,
216701,
216702,
216703,
216704,
216705,
216706,
216707,
217042,
335629,
335635,
384073,
384074,
},
["Verzauberte Hände"] = {
182238,
182239,
182240,
},
["Bote des Lichts"] = {
182241,
182242,
182243,
182479,
200294,
},
["Die Schatten abwehren"] = {
182245,
182246,
182247,
},
["Allgegenwart der Hochklinge"] = {
182248,
183306,
},
["Fluchbrecher"] = {
182249,
},
["Verlangen nach Gerechtigkeit (funktioniert größtenteils)"] = {
182251,
},
["Tracking Quest - W1 - Start Demon Attack"] = {
182254,
},
["Zap Mannoroth Visual"] = {
182258,
182259,
186648,
},
["P3 Transform"] = {
182263,
182264,
},
["Rocket Cheat Detection"] = {
182265,
},
["Garona entlassen"] = {
182267,
},
["Ausnehmen"] = {
182268,
253245,
},
["Quest Abandon Cleanup"] = {
182269,
},
["Scene Cancelled"] = {
182270,
},
["Power Color"] = {
182274,
},
["Sleeping Sleep - Leviathan Hatchling"] = {
182277,
},
["Cosmetic - Drum Stick Hand Visual"] = {
182278,
},
["Power Released On Contact"] = {
182282,
},
["Kill Credit: Destroyed Mortar"] = {
182283,
},
["Tiefenmurloc"] = {
182284,
},
["Teuflisches Zerreißen"] = {
182285,
188909,
387399,
387402,
387417,
},
["Planke tragen"] = {
182286,
182301,
262418,
459928,
},
["Morgan Test 5"] = {
182288,
},
["Abyssisches Schmettern"] = {
182289,
185764,
206886,
206887,
238648,
238649,
251969,
251971,
272469,
314943,
},
["Große Dämonenexplosion"] = {
182291,
189069,
},
["Klingenzorn"] = {
182294,
182296,
182505,
182507,
},
["Greifhaken bereit"] = {
182299,
182300,
182602,
182637,
182638,
182655,
215262,
245477,
347381,
},
["Item - Rogue WoD PvP Combat 4P Bonus"] = {
182303,
},
["Seuchenfass tragen"] = {
182305,
327657,
},
["Transformationsunterdrückung für gewertetes PvP"] = {
182306,
},
["Höllenfeuerschuss"] = {
182309,
183813,
183919,
183920,
183947,
183955,
183957,
229997,
230005,
233881,
233882,
233952,
},
["Gieriger Sprung"] = {
182314,
182315,
196495,
196496,
196497,
197549,
197556,
197558,
197560,
200115,
215662,
221324,
221325,
253605,
339629,
339649,
459751,
459753,
462027,
1285744,
1285746,
1285791,
},
["Dunkles Ritual"] = {
182316,
253240,
306456,
306457,
306458,
308579,
309511,
309537,
309582,
309656,
309657,
322171,
322411,
322414,
455619,
455803,
455808,
1269285,
},
["6.2 - Tanaan Invasion - Boat Scene - Teleport Units"] = {
182317,
},
["Yrels Unterstützung"] = {
182318,
182319,
182320,
},
["Conversation - Yrel Off Bridge"] = {
182321,
},
["Conversation - Yrel Near Bleeding Hollow"] = {
182322,
},
["Imaginäre Wunden"] = {
182323,
182324,
182325,
},
["Chains of Despair Self Aura C"] = {
182326,
},
["Mrgggrrrll!"] = {
182327,
},
["Korallenschnitt"] = {
182330,
241465,
},
["Örtlicher Sturm"] = {
182333,
182334,
392400,
392917,
392918,
392919,
392920,
392921,
392922,
427404,
427439,
427455,
},
["Dämonische Präsenz"] = {
182335,
200382,
},
["Infektiöser Biss"] = {
182338,
195303,
337945,
373581,
},
["Tracking Quest - The Fel Forge"] = {
182339,
182340,
},
["Dorniger Panzer"] = {
182341,
182342,
188456,
},
["Pikkolo des Flammenfeuers"] = {
182346,
259875,
259892,
},
["Aufspießende Koralle"] = {
182347,
},
["Conversation - Yrel - Death of Rulkrik"] = {
182349,
},
["Conversation - Yrel - Death of Magril"] = {
182350,
},
["Conversation - Yrel Near Cultists"] = {
182351,
},
["Conversation - Yrel at the Gates"] = {
182353,
},
["_JKL Test Anim State Kit"] = {
182361,
},
["Area Trigger Dialog"] = {
182363,
182474,
182481,
182501,
},
["Aura anwenden: Gefangene Seele"] = {
182364,
},
["Tollkühne Macht"] = {
182367,
},
["Summon Naielle To Run To Hub"] = {
182368,
},
["Conversation - Naielle Attracts Player"] = {
182371,
},
["Flammenverwundbarkeit"] = {
182373,
376784,
},
["Conversation - Naielle At Hub"] = {
182374,
},
["Cancel Aura: Trapped Soul"] = {
182376,
},
["Nachtmähne beschwören - 1"] = {
182377,
},
["Oldrin beschwören"] = {
182378,
},
["Elalrea beschwören"] = {
182379,
},
["Wort der Agonie"] = {
182384,
},
["Force Cast: Summon"] = {
182385,
},
["Taxi: A - From Lion's Watch to Iron Front - JMC"] = {
182388,
},
["Nathanos verlässt die Insel"] = {
182411,
},
["Cosmetic - Shadowy Construct Death"] = {
182414,
},
["Training Gear"] = {
182422,
},
["Attack Me Cosmetic"] = {
182424,
},
["Nathanos erreicht den Strand"] = {
182426,
},
["Training Gear Area Trigger"] = {
182432,
},
["Strahl zum Portal"] = {
182435,
206576,
1271107,
},
["Arganoth Combat Conversation"] = {
182441,
},
["Von Valk getragen"] = {
182460,
},
["Seuchenpfeil"] = {
182463,
182465,
182466,
},
["Portal zur Garnison"] = {
182464,
},
["Kontaminieren"] = {
182472,
203401,
1284257,
1284258,
1294930,
1294931,
1294932,
},
["Greifhakenziel"] = {
182476,
182484,
182719,
218238,
222312,
275484,
286593,
309392,
324236,
347374,
352430,
404260,
413677,
439625,
441183,
441728,
469702,
470173,
1239130,
1294161,
1295675,
},
["Oldrin beschwören (Mondaufgangshöhle)"] = {
182482,
},
["Geringe Bewegungsgeschwindigkeit"] = {
182495,
281201,
},
["Blood Globule Slow"] = {
182500,
},
["PH Elevator Ride Down"] = {
182502,
},
["PH Elevator Ride Up"] = {
182503,
},
["Ruf der Legion"] = {
182510,
182511,
196977,
1237707,
1237710,
1242433,
1249771,
},
["Foto-B.O.M.B.E"] = {
182512,
182563,
290843,
},
["Marternde Qual"] = {
182513,
},
["Call of the Highlord (NYI)"] = {
182514,
},
["Rabenbärverkleidung"] = {
182517,
192999,
},
["Entfachung"] = {
182522,
421326,
421456,
421461,
421462,
421467,
427299,
427319,
},
["Platzendes Geschwür"] = {
182524,
182525,
182528,
183532,
183533,
186847,
186853,
276994,
277005,
277007,
277092,
277094,
},
["Lady Liadrin beschwören"] = {
182527,
182538,
185877,
186059,
186076,
186141,
186249,
186280,
187343,
222622,
},
["Digest Warning Aura"] = {
182530,
},
["Dunkler Wahn"] = {
182535,
},
["Mondbrunnenwasser"] = {
182536,
},
["Gul'dans Verderbnis"] = {
182537,
},
["Heldenblut beschwören"] = {
182539,
185878,
186060,
186077,
186250,
},
["Blutzorn beschwören"] = {
182540,
185879,
186062,
186079,
186251,
},
["Kelerun beschwören"] = {
182541,
},
["Gul'dans Verderbnisstrahl"] = {
182542,
},
["Mehlar beschwören"] = {
182543,
},
["Besudelte Wunden"] = {
182544,
182545,
},
["Zum aktuellen Ziel springen"] = {
182558,
237347,
},
["Klagender Ruf"] = {
182561,
},
["Intro Convo"] = {
182564,
223950,
},
["Arkaner Biss"] = {
182566,
232971,
},
["Machtentzug"] = {
182567,
309607,
317740,
362205,
425325,
1256097,
},
["Odyns Ruf"] = {
182568,
},
["Wogende Wolke"] = {
182571,
182579,
},
["Einsteigen"] = {
182572,
211607,
250455,
250458,
270271,
272961,
274475,
397762,
399780,
431926,
445987,
1215857,
1215859,
1216125,
1216127,
1263246,
},
["Elementare Teufelsbarriere"] = {
182573,
},
["Lichtes Gefängnis"] = {
182578,
182581,
},
["Meteor Impact"] = {
182580,
},
["Teufelseinäscherung"] = {
182582,
182588,
182595,
184630,
184839,
219395,
230333,
233798,
236608,
238985,
},
["Kapitänin Segelriss verschwindet"] = {
182584,
},
["Soul Searching: Force Cast - Clone Target"] = {
182586,
},
["Beschwörung aufrechterhalten: Driftender Jarl"] = {
182587,
},
["Fixierte Einäscherung"] = {
182589,
},
["Reitstaubwirbelspur"] = {
182590,
270973,
},
["Vertrag unterzeichnen"] = {
182592,
182593,
192924,
},
["Dunkelpirscher beschwören"] = {
182596,
184417,
},
["Sonnenläufer beschwören"] = {
182598,
182613,
182614,
182615,
182616,
182617,
182624,
182683,
182684,
182685,
182686,
182687,
182688,
186159,
186161,
186162,
186163,
186177,
186178,
186179,
186180,
},
["Kniet vor Helya"] = {
182599,
},
["Grapple Point Marker"] = {
182605,
182634,
182636,
},
["Area Dummy"] = {
182607,
182610,
},
["Greifhakenmarkierung"] = {
182612,
},
["Grave Golem Periodic"] = {
182625,
182626,
},
["Cenarius' Beistand"] = {
182628,
},
["Kill Credit: Oronok at Hub"] = {
182630,
191457,
},
["Grapple Marker Area Trigger"] = {
182633,
182645,
182646,
182656,
},
["Game Object Despawn Periodic"] = {
182641,
},
["Dunkles Schicksal"] = {
182644,
182659,
182664,
},
["Arganoth Death Conversation"] = {
182647,
},
["Magie aufzehren"] = {
182657,
186562,
189215,
229714,
245000,
278326,
338834,
1277738,
1295135,
},
["Summon Ships Visual"] = {
182662,
},
["Aspekt von Ursol"] = {
182665,
},
["Game Object Despawn Effect"] = {
182669,
},
["Unausweichlich"] = {
182670,
202524,
328934,
328935,
328936,
330182,
330217,
337783,
1280658,
},
["Paladine beschwören"] = {
182673,
182674,
184627,
184705,
186152,
186172,
},
["Conversation - Flightmaster Shouts At Player"] = {
182676,
},
["Merkwürdiges Gebräu"] = {
182681,
},
["Kern einer Höllenbestie"] = {
182692,
188989,
363744,
363812,
363814,
},
["Feather Cheat Detection"] = {
182695,
},
["Portalschließer existiert"] = {
182696,
},
["Setup Portal Closer Area Trigger"] = {
182697,
},
["Portal unterbrechen"] = {
182698,
183102,
},
["Speer werfen"] = {
182700,
192131,
193113,
197137,
198723,
205748,
211403,
215185,
215187,
217985,
219608,
238675,
238694,
241452,
241453,
243554,
244811,
259603,
259608,
259609,
261124,
262632,
267230,
268378,
268794,
268795,
270665,
270666,
270971,
273337,
273897,
285335,
286841,
286845,
286846,
286847,
318021,
320143,
321570,
346103,
369865,
370976,
370979,
370982,
381280,
385462,
392224,
392737,
392739,
427384,
1214531,
1214532,
1255964,
1280665,
1317426,
},
["Fischiger Schlag"] = {
182701,
},
["Tod einflößen"] = {
182710,
189736,
189738,
},
["Reittier"] = {
182711,
1245622,
},
["Scene: Gul'dan Steals Cipher"] = {
182715,
},
["Scene: Gul'dan Steals Cipher - Gul'dan"] = {
182716,
},
["Omnibus Phantasma"] = {
182718,
},
["Aspekt von Shakama"] = {
182723,
},
["Aspekt von Elune"] = {
182724,
},
["Greifhaken abfeuern"] = {
182725,
184306,
187388,
187390,
187391,
187766,
},
["Gul'dans Feuerkanalisierung"] = {
182729,
},
["Seilspule"] = {
182730,
226390,
},
["Aasfledermäuse beschwören"] = {
182731,
},
["Urtümlicher Ansturm"] = {
182732,
},
["Urtümliche Betäubung"] = {
182733,
},
["Seil straffen"] = {
182737,
226396,
},
["Scene: Gul'dan After Cyrukh Killed"] = {
182738,
},
["Groll"] = {
182739,
224005,
226787,
335872,
335873,
382428,
384979,
384980,
384981,
388550,
},
["Urtümlicher Prankenhieb"] = {
182741,
},
["Beschwörung visuell"] = {
182742,
},
["Grapple to Bunker"] = {
182745,
},
["I am a Coiled Rope"] = {
182746,
},
["Abseilen"] = {
182748,
184301,
213041,
228841,
233523,
263705,
303871,
},
["Gorebeak Area Trigger"] = {
182750,
},
["Unterhaltung: Ankunft von Blutschnabel"] = {
182751,
},
["Scene: Oronok Destroys Wall - H"] = {
182752,
},
["Scene: Oronok Destroys Wall - Oronok"] = {
182753,
190936,
190937,
190938,
},
["Roark eskortieren"] = {
182755,
189973,
},
["Erleuchten"] = {
182756,
287299,
292878,
294468,
294469,
294470,
417970,
417971,
},
["Tell Roark to Despawn"] = {
182757,
},
["Rampant Mandragora Area Trigger"] = {
182761,
},
["Scene: Gul'dan At Finale"] = {
182766,
},
["Scene: Gul'dan At Finale - Gul'dan"] = {
182767,
},
["Unheimliche Fixierung"] = {
182769,
},
["Ping Roark: Docks Flavor"] = {
182771,
},
["Ping Roark: Grapple Flavor"] = {
182772,
},
["Schwere Bewaffnung"] = {
182773,
},
["Wrynns Vorhut"] = {
182775,
},
["Judgment Prototype"] = {
182776,
},
["Wahnvorstellungen"] = {
182778,
182780,
245050,
},
["Elune's Kiss Area Trigger"] = {
182781,
},
["Licht"] = {
182782,
234294,
234783,
234929,
237246,
243893,
279610,
299685,
419658,
426766,
444346,
444419,
445876,
446053,
446065,
1265531,
1270211,
1284936,
1313973,
},
["Entladene Höllenbestie"] = {
182784,
},
["Roarks Seil"] = {
182785,
},
["Ping Roark: Use the Grapple"] = {
182786,
},
["Urtümliches Gebrüll"] = {
182789,
305894,
355417,
355418,
397096,
},
["Roarks Opfer beschwören"] = {
182790,
},
["Judgement Credit"] = {
182792,
182793,
182796,
},
["Hochprozentige Geister"] = {
182794,
},
["Urtümliches Zerfleischen"] = {
182795,
},
["Zum Berg teleportieren"] = {
182799,
182800,
},
["Nethertor"] = {
182802,
},
["Interrupt Credit"] = {
182803,
182804,
182805,
},
["_JKL Test Item In Spell Cast"] = {
182810,
},
["Geistverkostung"] = {
182811,
},
["Vergeistigte Alterung"] = {
182812,
},
["Steinblutgift"] = {
182815,
452912,
},
["RESUE_182816"] = {
182816,
},
["Oakleaf Area Trigger"] = {
182818,
},
["Eichblattreinigungsstrahl"] = {
182821,
},
["Kern einer Höllenbestie transmutieren"] = {
182825,
},
["Tayla's Rescue Trigger"] = {
182827,
},
["Ei fallen lassen"] = {
182834,
1298273,
1298282,
1306390,
1306391,
1306392,
1312181,
1312195,
1316952,
},
["Steinblutsturzflug"] = {
182836,
},
["Steinblutgeysir"] = {
182844,
182847,
},
["Brimbil beschwören: Beschwörung aufrechterhalten"] = {
182850,
},
["Satyrverderber beschwören"] = {
182851,
},
["Instabiler Höllendiener"] = {
182852,
},
["Biber beschwören"] = {
182858,
374884,
},
["Kill Credit: Brimbil's Journey"] = {
182859,
},
["Blutsuchtsanfall"] = {
182860,
},
["Kristallisierte Teufelsessenz"] = {
182863,
182865,
},
["Anhänger: Oronok Herzeleid"] = {
182864,
},
["Windrausch"] = {
182869,
},
["Segen des Hains"] = {
182870,
},
["Steinblutansturm"] = {
182871,
},
["Bonusziel starten"] = {
182873,
192414,
220051,
220065,
},
["Verdammnisfeuerfixierung"] = {
182879,
},
["Portal Kill Credit"] = {
182881,
},
["Infektiöse Larven beschwören"] = {
182884,
182897,
183086,
183087,
},
["Schnippen"] = {
182885,
},
["Reliktinfusion"] = {
182886,
},
["Verseuchte Larve"] = {
182893,
},
["Arkaner Blick"] = {
182894,
},
["Durch die Leere schreiten"] = {
182895,
182896,
241796,
},
["Bösartiger Geist"] = {
182900,
182901,
182925,
},
["Launch Docks Bonus Objective - Alliance"] = {
182902,
},
["Alptraum speien"] = {
182906,
},
["Buchband des Wissens"] = {
182910,
},
["Ruchlose Explosion"] = {
182911,
},
["Teufelsstahlvernichter"] = {
182912,
},
["Hochlord der Silbernen Hand"] = {
182913,
},
["Illusory Cosmetic Effect"] = {
182919,
},
["Vethir reiten"] = {
182921,
209076,
215846,
232855,
},
["Illusion erschaffen"] = {
182923,
182927,
184413,
},
["Light Up Alliance Map"] = {
182924,
},
["Leysteinarmschützer"] = {
182928,
182962,
182970,
},
["Leysteintaillenschutz"] = {
182929,
182963,
182971,
},
["Leysteinschulterstücke"] = {
182930,
182964,
182972,
},
["Leysteinbeinschützer"] = {
182931,
182965,
191931,
},
["Leysteinhelm"] = {
182932,
182966,
191929,
},
["Leysteinstulpen"] = {
182933,
182967,
191930,
},
["Leysteinstiefel"] = {
182934,
182968,
191928,
},
["Leysteinbrustplatte"] = {
182935,
182969,
182973,
},
["Test Glowing Eye"] = {
182936,
},
["Ping Attacker"] = {
182937,
},
["7.0 Vignette PH Fake Rares"] = {
182939,
},
["Ping Attacker Bunny"] = {
182940,
},
["Summon Ariok 3"] = {
182942,
},
["Dämonenstahlarmschützer"] = {
182944,
182974,
182982,
235159,
},
["Dämonenstahltaillenschutz"] = {
182945,
182975,
182983,
235160,
},
["Dämonenstahlschulterstücke"] = {
182946,
182976,
182984,
235161,
},
["Dämonenstahlbeinschützer"] = {
182947,
182977,
182985,
235162,
},
["Dämonenstahlhelm"] = {
182948,
182978,
182986,
235163,
},
["Dämonenstahlstulpen"] = {
182949,
182979,
182987,
235164,
},
["Dämonenstahlstiefel"] = {
182950,
182980,
182988,
235165,
},
["Dämonenstahlbrustplatte"] = {
182951,
182981,
182989,
235166,
},
["Harsche Lektionen"] = {
182952,
},
["Schattenillusion beschwören"] = {
182953,
183011,
183028,
183029,
183030,
183031,
183032,
183033,
183034,
183035,
183036,
183037,
183038,
183039,
183040,
183041,
183043,
183044,
183045,
183046,
183047,
183048,
183049,
183972,
},
["Seelenvernichtung"] = {
182954,
189247,
247957,
452436,
1287486,
},
["_JKL Shadowy Red"] = {
182955,
},
["_JKL Shadowy Blue"] = {
182956,
},
["Schätze von Sturmheim"] = {
182957,
},
["Schätze von Azsuna"] = {
182958,
},
["Strikte Disziplin"] = {
182960,
},
["Ride Dragon Precast"] = {
182961,
},
["Leysteinhufplatten"] = {
182993,
182999,
233044,
},
["Attacker Grapple Area Trigger"] = {
182995,
},
["Instabiles Gebräu"] = {
183005,
184836,
184837,
208007,
350901,
441362,
441368,
441375,
441379,
443003,
},
["Ablöschen"] = {
183018,
260498,
265357,
},
["Seele auswerfen"] = {
183022,
183023,
},
["Zerreißendes Peitschen"] = {
183025,
},
["Fluch der Zerbrechlichkeit"] = {
183026,
288104,
},
["Sturmfuror entfesseln"] = {
183042,
},
["Dämonische Vertreibung"] = {
183050,
184241,
},
["Fauliger Atem"] = {
183051,
397401,
},
["Schwäche entdecken"] = {
183052,
},
["Scene: Oronok and Allies Inside Refuge"] = {
183053,
},
["Scene: Oronok and Allies Inside Refuge - Oronok"] = {
183055,
},
["Event - Cipher Collected"] = {
183056,
},
["Gnomische Flugmaschine"] = {
183057,
},
["Biss des Donners"] = {
183058,
193338,
},
["Geschmolzene Klaue"] = {
183059,
},
["Cancel Stuff At Finale"] = {
183063,
},
["Ruf des Orkans"] = {
183065,
191761,
371986,
381558,
381560,
382622,
382627,
},
["James Shadowy Test"] = {
183071,
},
["Sturmschaden"] = {
183072,
},
["Tempest's Call Bunny Area Trigger"] = {
183073,
},
["Tempest Credit"] = {
183084,
},
["Corrupted Priest Spawn Cosmetic"] = {
183085,
},
["Sengendes Feuer"] = {
183089,
183090,
185502,
185503,
1285508,
1285509,
},
["Machtarkanum"] = {
183098,
183099,
},
["Erhitzen"] = {
183103,
1234200,
},
["Abschrecken"] = {
183104,
},
["Wichtel treten"] = {
183105,
183106,
},
["Die Eigenschaften von Leystein: Szene starten - Explosion"] = {
183107,
},
["Kriegstrommeln"] = {
183113,
183114,
183115,
183138,
183139,
183144,
183159,
183163,
183526,
183527,
183528,
258156,
258159,
263593,
263594,
267023,
267031,
1249529,
1270850,
1306022,
1306048,
1306064,
},
["Verderbte Unheilschwinge"] = {
183117,
},
["Alptraumverderbnis"] = {
183119,
208931,
212886,
217427,
224942,
226451,
},
["Lebenskraft des Auguren"] = {
183120,
},
["Launch Docks Bonus Objective - Horde"] = {
183121,
},
["Dämonische Anrufung"] = {
183122,
},
["Namen eintragen"] = {
183124,
183125,
183133,
183134,
191440,
191539,
191544,
},
["Flip"] = {
183136,
183137,
},
["Titanensturz"] = {
183143,
},
["Schmiede benutzen"] = {
183149,
},
["Ruf der Harpyie"] = {
183150,
},
["Kill Credit and Cleanup - Horde"] = {
183152,
},
["Fragment von Cindral beschwören"] = {
183154,
},
["Teufelswache erschaffen"] = {
183157,
},
["Steinblutblitz"] = {
183160,
188660,
},
["Hungrige Netherklinge"] = {
183168,
183169,
},
["Netherklingenöl"] = {
183170,
},
["_JKL Test Possess"] = {
183171,
},
["Flasche öffnen"] = {
183172,
},
["Schattenimpuls"] = {
183173,
1231341,
},
["Drachenblutgebräu"] = {
183180,
},
["Drinking Precast"] = {
183181,
210005,
215285,
},
["JKL - ABA - Swift Dodge <Passive>"] = {
183182,
},
["JKL - ABA - Swift Dodge <Effect>"] = {
183183,
},
["Fass nach links"] = {
183187,
},
["Fass zur Mitte"] = {
183188,
},
["Fass nach rechts"] = {
183189,
},
["Light Up Horde Map"] = {
183190,
},
["Teleport - Quest - Titan Vehicle - Teleport to Start"] = {
183193,
},
["Tracking Quest - Throne of Kil'jaeden"] = {
183200,
183203,
},
["Überhandschlitzer"] = {
183202,
},
["Pakt der Agonie"] = {
183205,
},
["Schadhafter Stoß"] = {
183209,
},
["Fassritt"] = {
183213,
},
["Teufelsfeuerstoß"] = {
183214,
},
["Weltstatus auf Invasionstyp setzen"] = {
183215,
},
["Legionsportal beschwören"] = {
183217,
183340,
},
["Hand der Hinderung"] = {
183218,
},
["Einheit der Legion erschaffen"] = {
183219,
},
["Vrykulexplosion"] = {
183228,
},
["Teufelsverbindung zerstören"] = {
183229,
183230,
183231,
},
["Schattenprankenhieb"] = {
183233,
},
["Bernsteinspeichel"] = {
183234,
183235,
183238,
},
["Tutorial-Kamera"] = {
183236,
183237,
183450,
183451,
},
["Greifhakeneinschlag"] = {
183240,
},
["Inspirierendes Licht"] = {
183242,
183244,
183338,
184769,
},
["Küken befreit"] = {
183245,
},
["Whitewater Typhoon Cosmetic"] = {
183247,
},
["Wütender Strom"] = {
183249,
},
["Partylöwen anlocken"] = {
183250,
183253,
},
["Reiz der Flamme"] = {
183254,
183591,
190048,
190119,
},
["Consecrate Prototype Effect"] = {
183255,
},
["Scene: Aerial Diagnostic System"] = {
183258,
183259,
},
["Schoßtier"] = {
183260,
183310,
183311,
183312,
183313,
},
["In Schoß sitzen"] = {
183261,
},
["Göttliche Inspiration"] = {
183262,
432964,
},
["Mächtige Waffe"] = {
183264,
},
["Notsignal"] = {
183266,
183267,
470354,
},
["Verheerendes Gebrüll"] = {
183270,
241962,
253433,
253787,
330118,
},
["Verätzender Biss"] = {
183275,
},
["Leysteinschlacke"] = {
183278,
184181,
184308,
},
["Leysteinbarren"] = {
183279,
},
["Erhitzter Leysteinbarren"] = {
183280,
},
["Leysteinmanschettenplatte"] = {
183281,
},
["Leysteinfingerschutz"] = {
183283,
},
["Schnellzünd Spezial"] = {
183289,
183293,
183299,
282359,
282360,
},
["Tiza Kriegshammer beschwören"] = {
183294,
183295,
},
["Gottkönigszene"] = {
183296,
183300,
183301,
},
["Bruder Sammuel beschwören"] = {
183297,
183298,
},
["Schnellzündexplosion"] = {
183302,
252166,
282684,
},
["Beschlagen"] = {
183315,
},
["Sensor platzieren"] = {
183320,
190825,
},
["Verlangen nach Gerechtigkeit"] = {
183321,
183403,
},
["Super Fel Casting"] = {
183322,
},
["Vorherrschaft geltend machen"] = {
183331,
},
["Seelenfeueraura"] = {
183334,
},
["Cannonballs Scene"] = {
183341,
},
["Nature Cosmetic Channel"] = {
183343,
},
["Seelenstich"] = {
183347,
},
["Folter"] = {
183349,
185245,
186454,
189572,
189963,
196778,
202615,
202634,
202635,
206470,
206472,
206483,
206485,
208109,
213527,
213528,
226269,
353682,
356955,
450094,
},
["Blackfang Visual"] = {
183351,
},
["Hastiger Sprung"] = {
183355,
1281788,
},
["Dynamische Leichenverwandlung"] = {
183358,
183360,
},
["Leysteinrüstungsset"] = {
183359,
},
["Dämonenopfergabe"] = {
183361,
183362,
183371,
183372,
},
["Reverse Cast Ride Dreadwing Dropoff"] = {
183364,
},
["Strom der Schatten"] = {
183378,
207673,
217169,
217176,
233306,
277060,
277061,
},
["Bruchkracher"] = {
183379,
},
["Titanische Reise"] = {
183381,
},
["Quest Cleared - Titan Vehicle Bonus Objective"] = {
183384,
},
["Häckselklingen"] = {
183390,
},
["Stammeswissen: Gespräch"] = {
183392,
},
["Loderndes Feuer"] = {
183396,
183399,
205184,
339644,
341433,
341578,
341579,
341589,
372476,
372487,
372490,
391178,
429360,
1244310,
},
["Schmiedekunst erzwingen"] = {
183400,
},
["Teleport: Kapelle des Hoffnungsvollen Lichts"] = {
183405,
},
["Magus der Kirin Tor beschwören"] = {
183406,
},
["Arkane Abschirmung"] = {
183409,
197868,
},
["Teufelsbeben"] = {
183410,
183412,
183413,
183414,
183419,
},
["Gnädige Auren"] = {
183415,
210291,
},
["Segen des Morgens"] = {
183416,
210372,
210380,
210383,
333122,
337747,
385127,
462807,
463422,
1241948,
1266116,
},
["He, Muirn!"] = {
183421,
},
["B-2-Personalverschieber"] = {
183422,
},
["Statischer Mahlstrom"] = {
183423,
183424,
183427,
183434,
183453,
183469,
183478,
259997,
260006,
260007,
260013,
260014,
260020,
},
["Entfesselter Alptraum"] = {
183428,
211433,
211437,
306654,
312909,
313114,
},
["Land des großen Bosses"] = {
183429,
200460,
},
["Klebrige Galle"] = {
183430,
183443,
183465,
},
["Rakete reiten"] = {
183431,
},
["Emerge Test"] = {
183437,
},
["Distress Signal Visual"] = {
183439,
},
["Obliterum"] = {
183440,
183441,
183442,
183484,
193027,
193028,
193029,
193030,
193031,
193032,
193033,
193034,
193035,
193036,
193037,
193038,
193039,
193040,
193041,
193042,
193043,
207520,
},
["Teufelspirscher beschwören"] = {
183444,
202869,
202870,
202871,
202963,
202964,
202966,
205820,
205821,
205822,
208757,
208758,
208759,
208761,
223648,
224499,
224500,
224501,
233317,
233318,
233319,
234247,
309469,
},
["Ausbrennen"] = {
183445,
183446,
282041,
373087,
373614,
426897,
473756,
473757,
1271177,
1271335,
},
["Schleier der Illusion"] = {
183447,
},
["Schwache Knie"] = {
183456,
},
["Modifizierter verursachter Schaden -25%"] = {
183467,
},
["Schwert"] = {
183472,
246038,
},
["Göttliches Gebet"] = {
183474,
},
["Verspätung"] = {
183485,
},
["Knochenjob"] = {
183494,
},
["Irritierende Macht"] = {
183497,
},
["Sphäre der Zerstörung"] = {
183498,
183499,
188057,
188061,
205343,
205344,
205347,
205348,
205361,
221107,
225133,
229700,
},
["Bauern motivieren"] = {
183500,
},
["Mysteriöses sprudelndes Tonikum"] = {
183501,
183503,
183505,
},
["Hass entfernen - Nächsten angreifen"] = {
183504,
},
["Greift mich an"] = {
183507,
211013,
234280,
247133,
319546,
404519,
447441,
},
["Elementarinfusion"] = {
183508,
218295,
288315,
304727,
},
["Teuflisch erfüllen: Zerschlagung"] = {
183509,
},
["Kommandanten der Teufelswache beschwören"] = {
183511,
},
["Teufelsschild"] = {
183514,
184538,
184949,
191170,
199103,
202311,
206638,
231831,
244909,
244910,
245218,
248623,
249131,
250555,
253277,
253278,
254364,
256055,
1217415,
1217989,
},
["Teufelsmanipulation"] = {
183515,
},
["Teuflisch erfüllen: Nova"] = {
183516,
},
["Schildkristalltod"] = {
183518,
},
["Verdammnisfeuerschuss"] = {
183529,
},
["Larry Test Polymorph Fel Siege Cannon"] = {
183530,
},
["Streitkolben"] = {
183534,
},
["Dornenzunge"] = {
183538,
183539,
183540,
194846,
194851,
194852,
204136,
},
["Teleport to Dest"] = {
183544,
321022,
},
["Düsterschwingenalpha anlocken"] = {
183546,
},
["Todesschlag"] = {
183547,
183556,
296839,
344936,
398206,
},
["Wurmruf"] = {
183548,
183554,
183573,
},
["Drain Removed Test"] = {
183552,
},
["Oberfunks' Steuerung"] = {
183557,
},
["Stinkender Teich"] = {
183560,
183566,
193605,
320335,
},
["Handgefertigte Leysteinstulpen"] = {
183562,
},
["Tanaan 6.2 - Fel Forge - Engineer Carrying Crate"] = {
183563,
},
["Tanaan 6.2 - Fel Forge - Engineer Drop Crate"] = {
183564,
},
["Zermürbende Qual"] = {
183568,
335685,
338665,
},
["Summon Storm Dragon - Taxi to Gatekeeper"] = {
183570,
},
["Schreckensfeuer"] = {
183571,
},
["Eisenbeschlagene Kiste zerstören"] = {
183572,
184470,
},
["Höllengeschmiedete Panzerung"] = {
183574,
184322,
},
["Schattenopfergabe"] = {
183575,
183577,
},
["Finstere Absichten"] = {
183582,
},
["Rankenstrahl"] = {
183587,
183588,
317760,
},
["Zersplitterndes Schmettern"] = {
183605,
183606,
183618,
183619,
183620,
183628,
186369,
203777,
203778,
203780,
},
["Verdammt"] = {
183610,
259793,
323833,
323834,
357543,
},
["Vom Nachtschatten markiert"] = {
183612,
},
["Nachtschatten sehen"] = {
183613,
},
["Runenverzierte Schriftrolle"] = {
183614,
},
["Zorn der Eredar"] = {
183617,
183636,
},
["Knistermeister 9000"] = {
183621,
},
["Teufelsseeleninferno"] = {
183623,
183673,
},
["Verderbende Flammen"] = {
183625,
419903,
},
["Summon Storm Dragon - Taxi to Portal"] = {
183627,
},
["Gezackte Scheibe"] = {
183633,
},
["Stapel tragen"] = {
183635,
},
["Wiederbewaffnen"] = {
183639,
184058,
184074,
},
["Benachrichtigung: Hetzende Seele"] = {
183644,
},
["Zauberschutz von Sargeras"] = {
183650,
},
["Mit Teufelseffekten erfüllen"] = {
183659,
},
["Nachtschatten beschwören"] = {
183664,
},
["Teufelsflammenhammer"] = {
183665,
183671,
},
["Hellfire Cannons Periodic 1"] = {
183675,
},
["Sturmangriff!"] = {
183682,
},
["Kill Credit - Quest:Knocking on Valhalla's Door"] = {
183687,
},
["Summon Dragon 001 - Quest Defeat the GateKeeper"] = {
183688,
},
["Summon -  Ashildir - Quest Defeat Bloodbeard"] = {
183689,
},
["Summon Dragon 002 - Quest Defeat the GateKeeper"] = {
183690,
},
["Stärke des Sumpfs"] = {
183693,
},
["Mysteriöse Sumpffrucht"] = {
183694,
},
["Demon Threat Ping"] = {
183696,
184649,
185446,
187816,
196225,
},
["1000 Threat to Current Target"] = {
183697,
},
["Motivierendes Gebrüll"] = {
183698,
217470,
},
["Verschwinden lassen"] = {
183702,
193254,
208488,
263169,
264891,
287368,
296884,
297519,
298350,
298835,
299845,
299911,
299949,
300132,
307842,
309004,
309672,
310146,
311279,
314840,
314844,
317940,
319645,
322901,
332081,
336091,
337909,
346295,
352403,
354451,
418988,
1310453,
},
["Ausbrechendes Schmettern"] = {
183707,
218684,
218686,
218687,
316517,
316518,
316520,
1306017,
1306049,
1306056,
},
["Tirion beschwören"] = {
183717,
183738,
},
["Wyrmtongue Bone Kit - Tier 1"] = {
183718,
},
["Ultimate 1"] = {
183724,
},
["Ultimate 2"] = {
183725,
},
["Ultimate 3"] = {
183726,
},
["Greifenreiter beschwören"] = {
183727,
},
["Dämonenmakel"] = {
183728,
183729,
184431,
189235,
189986,
},
["Licht der Auserwählten"] = {
183730,
250384,
},
["Rudeljägerportal"] = {
183733,
183735,
183739,
},
["Skelett erschießen"] = {
183736,
},
["Die Verlorene Legion: Abgeschlossen"] = {
183741,
},
["Pollenwolke"] = {
183744,
183747,
326703,
367180,
},
["Sternschnuppen"] = {
183745,
202342,
202497,
211285,
211286,
1272339,
1282909,
1283436,
},
["Laser aus dem Weltraum"] = {
183746,
},
["Gefangenen Rhodes ansehen"] = {
183750,
},
["Teufelssplitter zerstören"] = {
183753,
},
["_JKL No Items Test"] = {
183754,
},
["Summon Cosmetic Ysera at Nightmare"] = {
183755,
},
["Pollenschutz"] = {
183756,
},
["Teufelsblume"] = {
183759,
},
["Buff Cover A"] = {
183761,
},
["Kahldorn"] = {
183764,
},
["Mondgras"] = {
183765,
},
["Chaosklee"] = {
183766,
},
["Verdammnispilz"] = {
183767,
270152,
270153,
270156,
327552,
327995,
328000,
330513,
415560,
415561,
1221975,
1221980,
},
["Zufälligen Invasionsdämon beschwören (klein)"] = {
183770,
},
["Teufelsfunkenwichtel beschwören"] = {
183771,
},
["Familie beschwören 1 - Meister"] = {
183772,
},
["Familie beschwören 1 - Kind"] = {
183773,
},
["Entweihtes Schattenmondinsigne"] = {
183775,
},
["Family 1: Force Credit"] = {
183777,
},
["Störender Zorn"] = {
183782,
},
["Antimaterie"] = {
183786,
183799,
364885,
364904,
1243700,
1243701,
1243702,
1243703,
1243704,
1250051,
},
["Entfesselte Qual"] = {
183788,
183804,
183806,
313088,
},
["Höllenfeuerprojektil fallen lassen"] = {
183792,
},
["Höllenfeuerprojektil tragen"] = {
183793,
},
["Hauptmann der Teufelswache beschwören"] = {
183796,
},
["Schattenpakt"] = {
183797,
202623,
207421,
249700,
},
["Eredar beschwören"] = {
183798,
184418,
210085,
},
["Lumbering Charge"] = {
183801,
},
["Familie beschwören 2 - Frau"] = {
183807,
},
["Geist der Vergeltung"] = {
183809,
},
["Beschleunigendes Gebrüll"] = {
183814,
185221,
},
["Teufelsformung"] = {
183815,
},
["Dämonenportal zerstören"] = {
183816,
226984,
},
["Penelope beschwören"] = {
183818,
186926,
},
["Family 3: Force Credit"] = {
183819,
},
["Brennendes Maul"] = {
183820,
210173,
251448,
254747,
},
["Heiliger Wirbel"] = {
183823,
183824,
183825,
184959,
184960,
185016,
},
["1 Schaden"] = {
183826,
},
["Hand des Hochlords"] = {
183827,
185269,
},
["Brandmal des Todes"] = {
183828,
187622,
189003,
190120,
},
["Hellfire Siege Tank Death"] = {
183829,
},
["Schreckenspirscher-Teleport"] = {
183830,
186661,
},
["Geweihte Hiebe"] = {
183831,
183832,
183833,
},
["Flammen der Legion"] = {
183834,
213382,
225268,
225269,
225270,
},
["Pfad des Templers"] = {
183835,
},
["Durchstöbern"] = {
183838,
302471,
304621,
307070,
327844,
331337,
384145,
391032,
391034,
396582,
397613,
428111,
430471,
432272,
444380,
460176,
464741,
468263,
469257,
1220866,
1234109,
1235128,
1243143,
1243147,
1243150,
1243817,
1286603,
},
["Portal verschwinden lassen"] = {
183842,
},
["Stimme der Naaru"] = {
183844,
184756,
184757,
},
["Alexandros' Rache"] = {
183845,
},
["Teufelsflammenschild"] = {
183847,
183849,
205826,
205827,
214716,
214717,
217805,
217806,
240376,
240377,
1270411,
1270412,
},
["Blutrünstige Klinge - Übergang"] = {
183850,
},
["Summon Taxi Ysera to Nightmare"] = {
183851,
},
["Teufelsfeuerdetonation"] = {
183853,
183856,
183860,
},
["Namen ändern"] = {
183855,
466245,
466247,
466249,
},
["Phiole mit Dämonenblut"] = {
183863,
},
["Dämonische Verwüstung"] = {
183865,
183908,
212084,
212105,
212106,
320639,
333105,
333110,
333120,
346502,
346503,
393831,
393834,
1227117,
1227119,
},
["Dämonisches Band"] = {
183866,
183884,
183891,
183892,
},
["Maske des Lachenden Schädels auf dem Kopf"] = {
183867,
},
["Jubeis Ziel"] = {
183869,
183877,
},
["Poison Debuff Spam Test"] = {
183871,
},
["Curse  Debuff Spam Test"] = {
183873,
},
["Disease Debuff Spam Test"] = {
183874,
},
["Nightmare 01 Kill Credit"] = {
183875,
},
["Cosmetic - Big Fire Explosion and Nova"] = {
183880,
},
["Sengender Schlag"] = {
183881,
},
["Cosmetic - Blacksmith Water Steam Impact - In Front of You"] = {
183882,
},
["Wutschrei"] = {
183883,
},
["Verderbte Lebensenergie"] = {
183886,
},
["Bissiger Kriegsroboschreiter"] = {
183889,
},
["Blutiges Geschäft"] = {
183893,
},
["Gestohlene Stärke"] = {
183901,
},
["Fluch der Trägheit"] = {
183902,
351451,
351939,
351941,
420486,
},
["Gestohlene Geschwindigkeit"] = {
183904,
},
["Fluch der Gleichgültigkeit"] = {
183905,
},
["Gestohlener Eifer"] = {
183907,
},
["Chains of Torment (NYI)"] = {
183909,
},
["Den Namenlosen König beschwören"] = {
183911,
},
["Verwundender Schrei"] = {
183917,
186919,
189612,
216843,
},
["Herausforderung an die Schwarzfänge!"] = {
183918,
183973,
183975,
},
["Zeichen des dunklen Sterns"] = {
183924,
},
["Vorstoß durch den Spalt"] = {
183925,
},
["Fratze der Tyrannei"] = {
183926,
},
["Verpestender Rauchschwenker"] = {
183927,
},
["Plötzliche Eingebung"] = {
183929,
},
["Anzus Höhenflug"] = {
183931,
},
["Anzus verfluchte Feder"] = {
183932,
},
["Ihre Zahl ist Legion: König Voras stirbt 02 - TH Gespräch"] = {
183937,
},
["Höllisches Schmettern"] = {
183938,
192142,
192709,
245866,
251470,
},
["Rucksack, kosmetisch"] = {
183939,
},
["Gierige Schläge"] = {
183941,
},
["Nie endender Hunger"] = {
183942,
},
["Begrenzter Treibstoff"] = {
183945,
250001,
},
["Dunkellichtstrahl"] = {
183950,
},
["Sethes Starren"] = {
183951,
},
["Mod Scale -17 to -23%"] = {
183953,
},
["7.0 Artifact Treasure - Interact Effect - Good - Beam"] = {
183954,
},
["Teufelsfeuerhöllenbestie beschwören"] = {
183956,
184044,
},
["Injured Druid - Credit Aura"] = {
183958,
},
["Mondwasserphiole"] = {
183959,
},
["Rumpelkracher"] = {
183960,
},
["7.0 Artifact Treasure - Summon Stalker - Good"] = {
183966,
184026,
},
["Shadow Channeler Notification"] = {
183971,
},
["Teufelsimmunität"] = {
183974,
},
["TEMP - DEBUG - Creature Area Trigger Test"] = {
183976,
},
["Demon Invasion Vignette Marker Test"] = {
183980,
},
["Demon Invasion Vignette Marker Test (100 Yds)"] = {
183981,
},
["Blinde Wut der Matriarchin"] = {
183987,
},
["Stage 1 Crystal Hint"] = {
183988,
},
["Meisterschaft: Lichtbringer"] = {
183997,
},
["Licht des Märtyrers"] = {
183998,
196917,
219562,
447985,
447988,
447998,
448005,
},
["Respekt erweisen"] = {
183999,
184000,
223415,
251372,
251373,
285525,
305185,
461042,
472782,
1243274,
1293465,
1300043,
1300054,
},
["Place Flowers: AI Cast"] = {
184002,
},
["Summon Skeleton: AI Cast"] = {
184004,
},
["Spiegelbilder entfernen"] = {
184008,
420053,
},
["Alptraumkampfphase starten"] = {
184011,
},
["Sengende Wunden"] = {
184013,
184014,
184015,
184016,
208935,
222079,
372860,
},
["Dämonenhandel"] = {
184017,
},
["Leave Combat Check"] = {
184019,
184020,
},
["Seele durchstechen"] = {
184021,
},
["Detonation mit Zeitzünder"] = {
184022,
256137,
},
["Stomach Spirit Cosmetics"] = {
184024,
},
["Erdspalt"] = {
184027,
},
["Alptraumexplosion"] = {
184029,
209471,
210048,
},
["Bombe entschärfen"] = {
184033,
470522,
470525,
470526,
470527,
470528,
470529,
},
["Beschützerwut"] = {
184039,
},
["Activate Stomach Add"] = {
184040,
184041,
184042,
},
["Scharfe Schneide"] = {
184046,
184050,
316422,
1272138,
},
["Verderbnis speien"] = {
184049,
184928,
208928,
208929,
212850,
218755,
218756,
218757,
218758,
},
["_JKL GetVehiclePassengersTargetingTest"] = {
184051,
},
["Maxwell Tyrosus beschwören"] = {
184052,
204822,
},
["Teuflische Barriere"] = {
184053,
},
["Axt"] = {
184055,
281075,
351314,
356904,
410526,
},
["Verderbnisblitz"] = {
184065,
184072,
189598,
189599,
219807,
269897,
273514,
277250,
339934,
364649,
404904,
404905,
414945,
},
["Prophezeiung der Furcht"] = {
184066,
},
["Zielerfassung einschränken"] = {
184068,
271242,
313020,
},
["Ride Tendril"] = {
184070,
},
["Verdammnisnova"] = {
184075,
},
["Brennendes Schmettern"] = {
184077,
198597,
204982,
213780,
},
["Rankenwurf"] = {
184078,
184079,
},
["Interaktive Objektsprechblase"] = {
184080,
},
["Flug nach Dalaran"] = {
184082,
184083,
184084,
184213,
191715,
191718,
191720,
191723,
195171,
195270,
197572,
199693,
201016,
202105,
208341,
212060,
212065,
212073,
212077,
217082,
217083,
217088,
217089,
224109,
},
["Tirion und Tyrosus beschwören"] = {
184085,
184086,
184087,
},
["Seelenfänger"] = {
184088,
1289986,
1290071,
1290327,
1290469,
1290627,
1290630,
},
["Blutiger Bogen"] = {
184090,
},
["Rettung aus Bezauberung"] = {
184093,
189904,
199813,
199815,
204414,
204421,
206639,
233128,
245475,
245478,
},
["Unbegrenzter Wuchs"] = {
184095,
184372,
184373,
},
["Restenergie"] = {
184096,
184101,
186534,
298220,
393605,
393606,
},
["Urtümliches Schleichen"] = {
184097,
},
["Tracking Quest - The Iron Front"] = {
184099,
184106,
},
["Rescue Ally Area Trigger"] = {
184104,
},
["Urtümliches Anspringen"] = {
184105,
184109,
},
["Elektronetz"] = {
184110,
184111,
},
["Schlachtfeldrationen"] = {
184112,
184115,
},
["Nitroinjektoren"] = {
184114,
},
["Gabe der Man'ari"] = {
184124,
184125,
},
["Selbst teleportieren - Hain des Cenarius"] = {
184131,
},
["Anhänger: Ariok"] = {
184133,
},
["Legion Forces Kill Credit via Player"] = {
184151,
},
["Teuflischer Abwind"] = {
184162,
184165,
},
["Luftdetonation des Kriegsgronns"] = {
184163,
184192,
},
["Glaciela beschwören"] = {
184169,
},
["Zersplitterte Seele"] = {
184170,
184186,
},
["Seelenabbild"] = {
184173,
303616,
303786,
307373,
307390,
313240,
329309,
},
["Seele ausreißen"] = {
184174,
189547,
334797,
},
["Urtümlicher Krallenhieb"] = {
184175,
},
["Urtümlicher Biss"] = {
184180,
},
["Hartleysteinbarren"] = {
184182,
184309,
184313,
},
["Erhitzter Hartleysteinbarren"] = {
184183,
184314,
},
["Matte Hartleysteinarmschützer"] = {
184184,
},
["Hartleysteinarmschützer"] = {
184185,
},
["Zähflüssige Erfrischung"] = {
184187,
},
["THE IRON FRONT TEST"] = {
184191,
},
["Urtümliches Mondfeuer"] = {
184196,
},
["Gequälte Barriere"] = {
184198,
186786,
189683,
},
["Kurzstreckenraketen"] = {
184202,
},
["Summon Cosmetic Spirit"] = {
184203,
184685,
},
["Urtümliches Sternenfeuer"] = {
184204,
},
["Teufelsflammenböe"] = {
184206,
184209,
},
["Urtümlicher Sternenregen"] = {
184207,
},
["Shadow Hand Cosmetic"] = {
184210,
},
["Kleines erhitztes Stück Metallschrott"] = {
184214,
},
["Mittelgroßes erhitztes Stück Metallschrott"] = {
184215,
},
["Großes erhitztes Stück Metallschrott"] = {
184216,
},
["Altmetallfingerplatten"] = {
184217,
},
["Altmetallhandplatte"] = {
184218,
},
["Altmetallhandschützer"] = {
184219,
},
["Altmetallmanschettenplatte"] = {
184220,
},
["Neutral Flag"] = {
184221,
},
["Geistfragment"] = {
184222,
221873,
221878,
},
["Gefangene des Folterers befreien"] = {
184224,
},
["Teufelsversengung"] = {
184228,
184233,
217803,
217804,
240378,
240379,
251975,
},
["Benachrichtigung: Dominator der Sargerei"] = {
184230,
},
["Blutgetränkte Phiole"] = {
184231,
},
["Chaosklinge"] = {
184236,
},
["Zusammenzucken"] = {
184238,
190739,
},
["Schattenwort: Agonie"] = {
184239,
},
["Einfache Pflanzkelle des Kräuterkundigen"] = {
184240,
},
["Warteschlange für den Schlund von Nashal"] = {
184245,
228712,
},
["Heulender Wahnsinn"] = {
184249,
},
["Yseras Zorn"] = {
184253,
184254,
184255,
185887,
185893,
187586,
187587,
187588,
187589,
187599,
187600,
187601,
187602,
193185,
193186,
193189,
193205,
193206,
193207,
193208,
193487,
193488,
},
["Blutnebel des Grubenlords"] = {
184257,
},
["Topfit"] = {
184258,
428656,
},
["Rune des Schutzes"] = {
184260,
},
["Ritterfürst Heldenblut beschwören"] = {
184261,
},
["Mehlar Dämmerklinge beschwören"] = {
184262,
},
["Gestiftetes Chaos"] = {
184265,
186123,
186124,
},
["Übermut des Siegers"] = {
184267,
},
["Toggle Finale"] = {
184269,
},
["Brennender Spiegel"] = {
184270,
184271,
184272,
184273,
184274,
},
["Teufelsfeuerrausch"] = {
184277,
184283,
184295,
185049,
193658,
193659,
193660,
222035,
222036,
},
["Fessel brechen"] = {
184285,
},
["Seelenkondensator"] = {
184291,
},
["Ich bin eine Goblinkarte"] = {
184299,
},
["Gequälter Atem"] = {
184302,
},
["Chaosimplosion"] = {
184303,
184305,
184318,
184321,
},
["Yseras Hilfe"] = {
184304,
},
["Greifhaken!"] = {
184307,
351401,
351402,
352474,
352475,
352496,
352531,
354211,
},
["Leysteinsplitter"] = {
184310,
},
["Maiev befreien"] = {
184311,
},
["Klumpen Leysteinschlacke"] = {
184312,
},
["Hartleysteinnagel"] = {
184315,
},
["Totes Auge"] = {
184324,
},
["Vision of Death Summon"] = {
184326,
184594,
},
["Abstieg ins Delirium"] = {
184327,
296262,
302468,
304726,
304728,
304731,
304733,
304735,
304792,
304794,
304797,
304812,
304814,
},
["Weltensaat pflanzen"] = {
184332,
},
["Capture Point Kill Credit"] = {
184333,
},
["Rotglühender Leysteinbarren"] = {
184336,
},
["Leysteinschienbeinplatte"] = {
184337,
},
["Leysteinfersenschutz"] = {
184338,
},
["Leysteinfußschützer"] = {
184339,
},
["Leysteinsohlenplatte"] = {
184340,
},
["Leysteingesichtsschutz"] = {
184341,
},
["Leysteinkuppel"] = {
184342,
},
["Leysteinhalsplatte"] = {
184343,
},
["Handgefertigte Leysteinstiefel"] = {
184344,
},
["Handgefertigter Leysteinhelm"] = {
184345,
},
["Nightmare 02 Tracking Flag Complete"] = {
184349,
},
["Heulende Axt"] = {
184350,
184369,
184370,
184379,
184392,
},
["Wütende Regeneration"] = {
184364,
316474,
397410,
397411,
397412,
},
["Vernichtender Sprung"] = {
184365,
184366,
185379,
185384,
185584,
188562,
279847,
453585,
453586,
453589,
},
["Spirit Cosmetics"] = {
184375,
184451,
},
["Einfache Spitzhacke"] = {
184376,
},
["Geist verschlingen"] = {
184378,
307859,
387821,
387823,
388449,
422527,
1226303,
1226306,
1226355,
1226436,
1248698,
1248699,
1248701,
},
["Black Rook Hold Ghost Visual"] = {
184387,
},
["Permanent Feign Death (25 yds AoE, Stun, Untrackable, ImmunePC, ImmuneNPC)"] = {
184390,
},
["Blutlüsterner Stoß"] = {
184399,
184411,
184415,
},
["Bonusziel: Knochen"] = {
184400,
},
["Gravierte Leysteinarmschützer"] = {
184403,
},
["Schwefelbedeckte Armschützer"] = {
184405,
},
["Schwefelverkrustete Armschützer"] = {
184407,
},
["Meisterliche Leysteinarmschützer"] = {
184408,
},
["Zwang"] = {
184409,
362397,
367198,
368732,
},
["Seuchensaat"] = {
184416,
1233900,
},
["Brüchiger Krieger: Brustkorb"] = {
184423,
},
["Speere tragen"] = {
184426,
1303818,
},
["Makrura Water Cosmetic Channel"] = {
184432,
},
["Clean Up Cover"] = {
184434,
},
["Summon Missile"] = {
184435,
},
["Instabile Seele"] = {
184437,
186634,
201521,
235117,
235125,
235133,
235138,
240170,
240209,
243275,
243276,
249912,
254062,
272248,
318893,
318894,
339639,
1249198,
1281512,
},
["Dämonenstahlbarren"] = {
184442,
},
["Steinerner Titan"] = {
184443,
},
["Demon Hunter: Learn New Ability Spell Visual Test"] = {
184444,
},
["Shadow Beam Cosmetic"] = {
184445,
},
["Papier treten"] = {
184446,
},
["Mal der Nekromantin"] = {
184449,
184450,
184676,
185065,
185066,
185074,
187183,
},
["Leysteinvorkommen"] = {
184454,
184456,
184457,
},
["Treasure Trap Explosion Spawn"] = {
184462,
},
["Beschwören: Seelenkugel"] = {
184466,
},
["Wasserelementar einfangen"] = {
184467,
},
["Titanenstrahl"] = {
184468,
184523,
},
["Gestärkter Wille"] = {
184469,
210544,
210549,
},
["Leerennebel"] = {
184471,
184472,
184473,
184475,
1239705,
1269590,
1271416,
},
["Eredarteleport"] = {
184474,
},
["Divine Retribution Damage Prototype"] = {
184477,
},
["Verirrter Netherwelpe"] = {
184481,
},
["Glutwelpe"] = {
184482,
},
["Jump to Ground Cosmetic"] = {
184483,
184768,
},
["Leysteinflöz"] = {
184484,
184485,
184486,
},
["Lebender Leystein"] = {
184488,
184489,
184490,
},
["Teufelsschiefervorkommen"] = {
184492,
184493,
184494,
},
["Teufelsschieferflöz"] = {
184496,
184497,
184498,
},
["Lebender Teufelsschiefer"] = {
184500,
184501,
184502,
},
["Infernoschwefel"] = {
184504,
184505,
191970,
},
["Pet Sit/Sleep/Dance/Use/Special"] = {
184506,
},
["Soul Orb - Despawn"] = {
184509,
},
["I am an Iron Horde Transport"] = {
184512,
},
["Begleitertanz"] = {
184513,
},
["Pet Use"] = {
184514,
},
["Pet Special"] = {
184515,
},
["Create - Area Trigger (Soul Orb)"] = {
184516,
},
["Cooldown: Creature Special 1 (3s)"] = {
184517,
},
["Jarod beschwören"] = {
184520,
187210,
},
["Truppentransporterexplosion"] = {
184522,
},
["Fallender Meteor"] = {
184524,
},
["Magic Burst Impact (Base / Offset up)"] = {
184536,
},
["Geist der Greisin beschwören"] = {
184539,
184541,
},
["Versenken"] = {
184544,
234214,
306149,
},
["Der Schleier"] = {
184546,
},
["The Veil cleanup"] = {
184547,
},
["Dunkelwasserdryadenkanalisierung"] = {
184548,
},
["Lauft um Euer Leben!"] = {
184549,
247279,
},
["Entweihte Überreste"] = {
184550,
},
["Unheilige Aegis"] = {
184552,
184554,
},
["Alptraumportal"] = {
184555,
204617,
208738,
312722,
},
["Geistereruption"] = {
184559,
},
["Nachlassen des Umkehrzaubers Skelettgreif reiten"] = {
184569,
},
["Launch Docks Intro Quest"] = {
184570,
184577,
197203,
197204,
},
["Gewaltige Belagerungsnova"] = {
184571,
},
["Aktars Illusion"] = {
184572,
184581,
},
["Schattenverzauberung"] = {
184573,
},
["Umhang der Lichtkrümmung"] = {
184574,
},
["Klinge der Gerechtigkeit"] = {
184575,
283580,
294072,
327981,
357784,
357786,
363971,
404358,
},
["Runenstein drehen"] = {
184579,
},
["Cancel Cosmetic Aura"] = {
184580,
},
["Runenstein beschwören"] = {
184582,
184792,
184794,
192155,
192156,
192157,
},
["Eye On the Prize: Summon Infernal Ball Bunny"] = {
184583,
},
["Runenstein aktiviert"] = {
184585,
},
["Berührung der Sterblichkeit"] = {
184586,
184587,
},
["Säulenaktivierung starten"] = {
184588,
},
["Runenstein verschwinden lassen"] = {
184589,
184796,
184797,
},
["Light Bomb Placement Hints"] = {
184598,
},
["Höllenfeuerexplosion"] = {
184607,
184608,
184621,
},
["Clear All Auras"] = {
184609,
189878,
},
["Gedanken versklaven"] = {
184614,
184615,
},
["Darkmoon Gnoll Achievement Spell"] = {
184616,
},
["Geister verschmelzen"] = {
184618,
},
["Höllenfeuerdetonation"] = {
184623,
},
["Segen der gefallenen Könige"] = {
184624,
},
["Hand von Argus beschwören"] = {
184625,
184661,
184663,
184664,
184667,
184668,
184706,
184708,
184711,
184712,
184713,
184715,
186153,
186154,
186156,
186157,
186173,
186174,
186175,
186176,
},
["Besudeltes Licht"] = {
184629,
},
["Begleiter besänftigen"] = {
184634,
},
["Arioks Tod"] = {
184642,
},
["Val'sharah - Fall of the Awakened Scene - JSB"] = {
184643,
},
["Dämonischer Anstifter"] = {
184648,
},
["Ysera (Circling) - OnSpellHit Ping - twh"] = {
184650,
},
["Alptraumhafte Erscheinung"] = {
184657,
184673,
184677,
184678,
203025,
203909,
204084,
},
["Dämonische Barriere"] = {
184658,
184660,
},
["Cosmetic Water Explosion Toss (Large)"] = {
184659,
},
["Kiste tragen"] = {
184665,
185340,
193394,
229996,
237691,
244105,
249661,
261745,
261780,
262247,
262249,
263903,
263908,
264938,
268463,
268843,
268850,
268945,
279671,
280147,
287319,
299076,
306707,
308208,
312431,
313797,
317395,
319519,
319990,
333495,
372485,
373664,
377278,
377279,
382644,
390430,
390904,
399082,
407964,
453999,
457128,
457394,
460124,
472744,
1227920,
1229166,
1237805,
1244032,
1244040,
1247899,
1257167,
1303820,
},
["Despawn Area Trigger"] = {
184666,
},
["Illusionäre Form"] = {
184669,
},
["Teufelsschattenemission"] = {
184670,
},
["Teufelsschattenmacht"] = {
184671,
},
["Klagender Schrecken"] = {
184679,
184680,
184681,
184683,
184684,
},
["Ring der Zerstörung"] = {
184690,
184697,
185426,
},
["Glacielas Abschreckung"] = {
184691,
},
["Namen und Aussehen kopieren"] = {
184694,
},
["Player Death Ping"] = {
184695,
184702,
},
["Clone Player Appearance"] = {
184701,
266179,
},
["Brennende Hände"] = {
184703,
221502,
221504,
260573,
260575,
},
["Dämonenverhör durch Allari: Seelenstrahl"] = {
184710,
},
["Dunkelwasserhüterkanalisierung"] = {
184716,
},
["Spezial"] = {
184717,
184718,
184719,
184786,
},
["Mythic Add Death"] = {
184722,
},
["Phiole der Dämonenläuterung"] = {
184727,
},
["Fass"] = {
184728,
184741,
184751,
184752,
186818,
186821,
210265,
211063,
271182,
271183,
1258500,
},
["Fel Beam Cosmetic"] = {
184731,
187195,
218551,
},
["Fass laden"] = {
184732,
184733,
},
["Höllenfeuerhieb"] = {
184734,
},
["Firmamentstein"] = {
184735,
184737,
184738,
184758,
},
["Fel Hand Cosmetic"] = {
184736,
186150,
186151,
250923,
},
["Portalwächter beschwören"] = {
184739,
190402,
190403,
190404,
190405,
},
["Portalwichtel beschwören"] = {
184742,
},
["Portalhund beschwören"] = {
184743,
},
["Festgesetzter einfallender Zornwächter: Permanentes Totstellen mit Begrüßung im Einfrierfenster"] = {
184744,
},
["Die Kunst des Dämonenstahls: Szene starten - Dreifachtreffer"] = {
184749,
},
["Geschärfte Schneide"] = {
184759,
1273390,
},
["Kilroggs totes Auge"] = {
184762,
},
["Spirit Bear (Summon)"] = {
184765,
},
["Clone Me! (Self)"] = {
184766,
},
["Tyrannisches Dekret"] = {
184767,
},
["Unsterblichkeit der Tyrannin"] = {
184770,
},
["Lebenskraft des Verteidigers"] = {
184771,
},
["ForceCast - Clone Demon Creator"] = {
184772,
},
["Auf ins Getümmel: Erzmagier Khadgar beschwören"] = {
184775,
},
["Ysera (Circling) - OnSpawn Periodic Aura - twh"] = {
184776,
},
["Yseras Verjüngung"] = {
184781,
},
["Temp - Cutscene"] = {
184782,
184790,
194132,
},
["Overrun and Overgrown Kill Credit"] = {
184789,
},
["Arioks Flucht"] = {
184791,
184795,
},
["Aufwühlen"] = {
184793,
184807,
184808,
184811,
184814,
184815,
184816,
255615,
299067,
299107,
},
["Säulenaktivierung abbrechen"] = {
184798,
},
["Elementarbeschützer beschwören"] = {
184803,
},
["Opfern"] = {
184805,
252209,
263455,
263461,
263462,
274809,
274820,
274828,
355882,
355883,
355932,
355937,
355942,
355944,
355957,
355958,
360149,
399299,
1291905,
1296692,
1296693,
1296697,
1296706,
1296708,
1296715,
1296747,
1296748,
1296749,
1296752,
1296753,
1296754,
1302270,
1302271,
1302272,
1302274,
1302275,
1302276,
},
["Anhängerin: Lady Liadrin"] = {
184818,
},
["Anhängerin: Aponi Lichtmähne"] = {
184819,
},
["Preis der Tollkühnheit"] = {
184824,
},
["Anhänger: Verteidiger Boros"] = {
184825,
},
["Well of Souls Cosmetic"] = {
184829,
},
["Torch Flame Visual"] = {
184830,
},
["Incense Visual"] = {
184831,
},
["Bestrahlen"] = {
184832,
},
["Äschern"] = {
184833,
186015,
},
["Leuchtende Hände"] = {
184834,
335359,
},
["Hover Anim Replacement"] = {
184840,
},
["_JKL Hotfix Test - New Spell + Visual"] = {
184841,
},
["Rechtschaffene Klinge"] = {
184843,
251628,
},
["Geweihte Klinge"] = {
184848,
184849,
184850,
382275,
382522,
404834,
407475,
462970,
},
["Sturm der Rache"] = {
184851,
184855,
},
["Radioaktiv"] = {
184852,
184853,
184854,
},
["VFX Bunny -  Spirit Chain"] = {
184856,
},
["Verstrahlung - Schatten"] = {
184858,
},
["Strahlenkrankheit"] = {
184861,
184888,
184889,
304802,
304803,
469076,
},
["Mod Damage % Done +100% (All Magic Schools)"] = {
184868,
},
["Verzerrte Seelen"] = {
184870,
184871,
},
["Kreischender Schädel"] = {
184872,
184873,
},
["Geschmeidigkeit der Wildkatze"] = {
184877,
},
["Tapferer Wächter"] = {
184878,
185321,
},
["Gedeihen"] = {
184879,
185019,
197721,
373628,
1261079,
},
["Aktar Conversation"] = {
184882,
192524,
192525,
192527,
},
["7.0 Artifact Treasure - Altar - Prayer"] = {
184883,
},
["Verstrahlung - Feuer"] = {
184884,
},
["Verstrahlung - Natur"] = {
184885,
},
["Erschaffen eines Legionsgebäudes, kosmetisch"] = {
184892,
},
["Unheilige Windung"] = {
184897,
184968,
},
["Eisige Auslöschung"] = {
184898,
184982,
},
["Herr der Wildnis"] = {
184900,
},
["Weitblick"] = {
184901,
},
["Schwärze"] = {
184902,
},
["Wilder Arkanist"] = {
184903,
},
["Pyrosog"] = {
184904,
},
["Splitterlanze"] = {
184905,
185058,
},
["Flüssige Bewegung"] = {
184906,
387230,
},
["Sengende Strahlen"] = {
184908,
},
["Gunst des Retters"] = {
184910,
185101,
},
["Gebündelte Rache"] = {
184911,
185102,
},
["Disziplin der Naaru"] = {
184912,
185103,
},
["Unversehrtheit"] = {
184914,
},
["Geistige Ermüdung"] = {
184915,
185104,
},
["Giftmörder"] = {
184916,
},
["Ausweidende Klinge"] = {
184917,
},
["Elementardonner"] = {
184919,
},
["Ebbe und Flut"] = {
184921,
185201,
273597,
},
["Epidemie"] = {
184922,
207317,
212739,
215969,
1237172,
},
["Gul'dans Meute"] = {
184923,
},
["Brandstifter"] = {
184924,
185229,
269440,
309983,
1219438,
1219442,
1219445,
1219446,
1219447,
1219448,
},
["Taktischer Vormarsch"] = {
184925,
186604,
},
["Zorn des Berserkers"] = {
184926,
185230,
},
["Gefesselte Pein"] = {
184931,
184942,
184943,
184964,
185005,
},
["Runenschutz"] = {
184932,
454788,
},
["Todeswahrnehmung"] = {
184934,
469642,
},
["Erddiener kontrollieren"] = {
184935,
},
["Okularstrahl"] = {
184936,
184939,
184940,
330822,
330843,
359359,
1243769,
1243772,
1243774,
1243777,
1246923,
},
["Ritter von Sturmwind beschwören"] = {
184951,
},
["7.0 Artifact Treasure - Altar - Prayer Puddle"] = {
184953,
},
["7.0 Artifact Treasure - Altar - Prayer Master"] = {
184961,
},
["7.0 Artifact Treasure - Altar - Prayer Lightning"] = {
184962,
},
["Mal des Spurenlesers"] = {
184969,
},
["Chaoskugel"] = {
184972,
184974,
185001,
185024,
185028,
195050,
195052,
223036,
},
["Teufelspirscher erschaffen"] = {
184973,
},
["Nethaeras Licht (regelmäßig)"] = {
184977,
},
["Zornwächter erschaffen"] = {
184981,
},
["Kette oben rechts"] = {
184988,
264563,
},
["Kette oben links"] = {
184992,
264564,
},
["Kette unten rechts"] = {
184993,
264565,
},
["Geist brechen"] = {
184994,
185006,
280358,
305366,
305368,
305369,
1270278,
},
["Kette unten links"] = {
184995,
264566,
},
["Heal Detection"] = {
184998,
},
["Fallschirm der Himmelsfeuer"] = {
185004,
186356,
},
["Höllenfeuerkanone"] = {
185007,
},
["Scene: Velhari/Gorefiend Talk - Summon Velhari"] = {
185009,
},
["Opferpose"] = {
185010,
},
["Katapult A"] = {
185012,
},
["Fokussiertes Chaos"] = {
185014,
328438,
},
["7.0 Artifact Treasure - Detected DK/Paladin"] = {
185018,
},
["Zu den Waffen!"] = {
185020,
185021,
185023,
185025,
},
["Katapult B"] = {
185022,
},
["Tyr's Hand Visual"] = {
185029,
185031,
},
["Runenseher konfrontiert"] = {
185032,
},
["Teleport nach Helheim"] = {
185033,
185037,
},
["Höllenfeuerfräskugel"] = {
185042,
185044,
185067,
},
["Ein Gefallen für Herrn Fessel: Seska Seekrall beschwören"] = {
185045,
},
["Ereignis starten"] = {
185051,
241025,
313103,
323514,
343000,
414211,
},
["Bissiger Kriegskodo"] = {
185052,
},
["Ein Gefallen für Herrn Fessel: Spalt Donnerhügel beschwören"] = {
185054,
},
["Alptraumglocke"] = {
185055,
},
["Ein Gefallen für Herrn Fessel: Den sanftmütigen Rosh beschwören"] = {
185056,
},
["Kriegergeist beschwören"] = {
185060,
253532,
},
["Speer zerbrechen"] = {
185061,
398998,
},
["Mystikergeist beschwören"] = {
185063,
},
["Drachenreitergeist beschwören"] = {
185064,
},
["Geläuterter Aschenbringer"] = {
185068,
198754,
199685,
},
["Distelblattranken"] = {
185069,
},
["Aschenbringer beschwören"] = {
185070,
185078,
},
["Mondschwinge befreien"] = {
185071,
225082,
234146,
},
["Ein Gefallen für Herrn Fessel: Grazia die Grüne beschwören"] = {
185073,
},
["Befreite Mondschwinge beschwören"] = {
185076,
},
["Sandwüterillusion beschwören"] = {
185079,
185081,
185082,
185084,
185085,
},
["Unerschöpfliche Entschlossenheit"] = {
185086,
},
["Segen des Uralten Wächters"] = {
185088,
},
["Inspirierende Präsenz"] = {
185089,
185090,
192944,
320973,
320980,
327808,
327812,
335034,
343502,
382310,
1264923,
},
["Fehlschlag"] = {
185094,
219296,
219420,
251312,
259471,
261123,
261125,
261380,
271695,
382142,
412478,
417173,
419581,
419590,
1323780,
},
["Unerwarteter Hieb"] = {
185096,
277375,
},
["Brennende Fackel"] = {
185109,
262991,
262992,
268808,
277541,
280141,
289578,
1281488,
1281490,
1281518,
1299520,
1299521,
},
["Ping Legion Invaders"] = {
185111,
},
["Nachtmähne besteigen"] = {
185112,
},
["Dornenranken werfen"] = {
185113,
186638,
},
["Teufelsrausch"] = {
185117,
185118,
188669,
192611,
195072,
197514,
197515,
197518,
197520,
197922,
197923,
199737,
200879,
202817,
202829,
205066,
208101,
223107,
223109,
239812,
239813,
290322,
290323,
290332,
344865,
346123,
389659,
394564,
418000,
418625,
427747,
427785,
427857,
427867,
427873,
427891,
427909,
429365,
429370,
429469,
429475,
429505,
1222992,
1222993,
1223034,
1223042,
1223068,
1223069,
1223076,
1223080,
1223097,
1223109,
1224987,
1225005,
1233860,
1233861,
1233863,
1233923,
1233959,
},
["Teufelsklingenschlitzer"] = {
185119,
212950,
212951,
},
["Summon - Colborn the Unworthy 001"] = {
185120,
},
["Gilnearische Königswache beschwören"] = {
185122,
},
["Abscheulicher"] = {
185124,
},
["Tüftler von Gnomeregan beschwören"] = {
185125,
},
["Item - Monk T18 Mistweaver 2P Bonus"] = {
185126,
},
["Lumpen tragen"] = {
185132,
},
["Holy Beam Cosmetic"] = {
185133,
},
["Energiebogen"] = {
185144,
386135,
386141,
386240,
386242,
},
["Runenraserei"] = {
185151,
},
["Flammen binden"] = {
185152,
},
["Verlängertes Leben"] = {
185158,
185208,
},
["Alptraumsäbler beschwören"] = {
185161,
},
["Meisterschaft: Dämonische Präsenz"] = {
185164,
},
["Sea Dog Visual"] = {
185166,
},
["7.0 Val'sharah - BO: Faerie Pond - Monster - Sprite - twh"] = {
185174,
},
["Vollständig geheilt"] = {
185176,
203942,
203943,
},
["Axtschwung"] = {
185177,
},
["Force Cast - Drain Soul"] = {
185179,
},
["Geschütz der Eisernen Horde"] = {
185184,
},
["Geschützfeuer"] = {
185186,
194408,
},
["Doom Lord Transform"] = {
185192,
185193,
185194,
185196,
185198,
},
["Geplauderinteraktion"] = {
185195,
209897,
245551,
},
["Animalische Affinität"] = {
185202,
},
["Leyfall: Szene starten - Drache hebt großen Kristall"] = {
185203,
},
["Alphatieraktivierung"] = {
185204,
},
["Gnadenheilung"] = {
185207,
},
["Force Cast - Kneel Before Helira"] = {
185211,
},
["Sanfte Brise"] = {
185224,
185227,
},
["Aktualisierung der zeitgesteuerten Phase - 7 Sek."] = {
185225,
},
["Anzus Glanz"] = {
185239,
},
["Phantasmal Resonance Spawn"] = {
185243,
},
["General Trigger 1 to Target"] = {
185246,
},
["Drunk Sea Dog Visual"] = {
185247,
},
["Trügerisches Echo beschwören"] = {
185251,
},
["Aufwecken"] = {
185252,
210035,
221582,
295506,
295507,
295509,
295510,
295511,
295512,
325543,
379695,
381472,
381473,
381474,
381860,
383171,
415182,
1261063,
1261064,
},
["Scene: Oronok Destroys Wall - Yrel"] = {
185253,
},
["Scene: Oronok Destroys Wall - Drek'thar"] = {
185254,
},
["Empower Spire Visual"] = {
185256,
185257,
186633,
},
["Item - Monk T18 Mistweaver 4P Bonus"] = {
185258,
},
["Grommash"] = {
185263,
185578,
190734,
},
["Nachtmähne beschwören - 2"] = {
185264,
},
["Für die Allianz!"] = {
185265,
279533,
289062,
425720,
460680,
},
["Nachtmähne beschwören - 3"] = {
185266,
},
["Fahrzeugaura"] = {
185270,
257384,
},
["Arganoth 25% Conversation"] = {
185271,
},
["Earth Channeling Level 2"] = {
185272,
},
["Fel Wall Prop Breaking - Earth"] = {
185273,
},
["Chaossturm"] = {
185277,
185278,
185279,
},
["Elindya wiederbeleben"] = {
185285,
},
["Scene: Oronok Destroys Wall - A"] = {
185286,
},
["7.0 - Soul Explosion"] = {
185289,
},
["Führungspfadmarkierung vertikal"] = {
185290,
},
["Führungspfadmarkierung horizontal"] = {
185292,
},
["Item - Druid T18 Restoration 2P Bonus"] = {
185294,
},
["Infernal Spawn v2"] = {
185302,
185303,
185309,
185310,
205266,
205267,
227657,
},
["Satyr der Schattenteufel beschwören"] = {
185305,
},
["Summon Ashildir's Guard  001 - Quest Beat up Bloodbeard"] = {
185308,
},
["Blutrote Phiole"] = {
185311,
212198,
224557,
248774,
283672,
354494,
1293149,
},
["Conversation - Finale Gul'dan Shouts at Player"] = {
185316,
},
["Scene: Gul'dan After Cyrukh Killed - Gul'dan"] = {
185317,
},
["Teufelskette"] = {
185322,
202825,
202826,
214625,
216819,
216821,
230875,
},
["Täuschender Stoß"] = {
185325,
199232,
199235,
199250,
},
["Scene: Oronok and Allies Inside Refuge - Yrel"] = {
185332,
},
["Gesundheit auf 1 und Status auf Tot festsetzen"] = {
185333,
},
["Scene: Oronok and Allies Inside Refuge - Drek'thar"] = {
185336,
},
["Gesundheit auf 50% und Status auf Tot festsetzen"] = {
185341,
},
["Himmelsmarschall Steinzopf beschwören"] = {
185342,
},
["Schattenriposte"] = {
185343,
185345,
185348,
185349,
},
["Frisch aufgewertet"] = {
185344,
},
["Doug Test - Phase Shift Spell"] = {
185346,
},
["Scene: Oronok and Allies Inside Refuge - Shamans"] = {
185351,
},
["Aura - Shards Gathered"] = {
185352,
},
["Bezaubert"] = {
185354,
254001,
257881,
259634,
259635,
259712,
259716,
273813,
281391,
292111,
292115,
292116,
414396,
1272816,
},
["Seilstrahl"] = {
185355,
185356,
194305,
198194,
220958,
226884,
243642,
244114,
244982,
246824,
251711,
253318,
254495,
254764,
255729,
255730,
258144,
259225,
260055,
260733,
261932,
263704,
265294,
265429,
280571,
302230,
308574,
311829,
337285,
370168,
383663,
383673,
405398,
445314,
446742,
449148,
453241,
453280,
460129,
460130,
1237260,
},
["Auf der Himmelsfeuer"] = {
185359,
},
["Shivering Ashmaw Cub Area Trigger"] = {
185363,
},
["Macht der Templer"] = {
185368,
},
["Schattenflut"] = {
185376,
185377,
185382,
185383,
185386,
},
["Dunkelmond-Abenteurer"] = {
185381,
185387,
185391,
},
["Blutiger Zorn"] = {
185388,
356393,
},
["Schredderstampfer"] = {
185389,
185395,
257767,
257768,
},
["Pechschwärze"] = {
185394,
},
["Abbildzähler"] = {
185396,
186956,
},
["Item - Druid T18 Restoration 4P Bonus"] = {
185397,
},
["Item - Monk T18 Brewmaster 2P Bonus"] = {
185398,
},
["Item - Monk T18 Brewmaster 4P Bonus"] = {
185399,
},
["Artifact Weapon Visual Copy"] = {
185402,
},
["Steinblutgift verborgen"] = {
185403,
},
["Teufelssturmböe"] = {
185405,
185406,
185407,
185408,
185410,
},
["Vignettenbelohnung - Zitterndes Aschenmauljunges"] = {
185412,
},
["Holy Channeling Level 2"] = {
185414,
190933,
},
["Fel Wall Prop Breaking - Holy"] = {
185418,
190929,
},
["TEST LOL"] = {
185423,
},
["Instabiler Ausbruch"] = {
185429,
286907,
385290,
385291,
385294,
453044,
453046,
453057,
453066,
455156,
458040,
460036,
462251,
462252,
462253,
462254,
462255,
464989,
465941,
474007,
1261067,
1261069,
1261070,
1277946,
1316812,
},
["Quest um zitterndes Bärenjunges erlauben"] = {
185439,
},
["Bedrohung für die Spitzel der Legion"] = {
185441,
},
["Nitroelektrischer Schock"] = {
185443,
185572,
185573,
},
["In Stücke reißen"] = {
185450,
185451,
},
["Zur Mitte teleportieren"] = {
185454,
187744,
},
["Ketten der Verzweiflung"] = {
185456,
},
["Hexenmeisterbeschwörung"] = {
185463,
},
["Gebräu der Überlegenheit"] = {
185464,
},
["MRN Reuse"] = {
185466,
},
["Tinktur der Überlegenheit"] = {
185470,
},
["Gebräu der Flexibilität"] = {
185471,
},
["Tinktur der Flexibilität"] = {
185472,
},
["Gebräu der Abwehr"] = {
185474,
},
["Tinktur der Abwehr"] = {
185475,
},
["Tinktur der Geschmeidigkeit"] = {
185476,
},
["Gebräu der Geschmeidigkeit"] = {
185477,
},
["Gebräu der Verteidigung"] = {
185478,
},
["Tinktur der Verteidigung"] = {
185479,
},
["Gebräu der Replikation"] = {
185480,
},
["Tinktur der Replikation"] = {
185481,
},
["Gebräu der Eile"] = {
185482,
},
["Tinktur der Eile"] = {
185483,
},
["Gebräu der Präzision"] = {
185484,
},
["Tinktur der Präzision"] = {
185485,
},
["Custom 01 Loop"] = {
185486,
},
["Custom 02 Loop"] = {
185487,
},
["Custom 03 Loop"] = {
185488,
},
["Dunkelmond-Heiltonikum"] = {
185490,
},
["Gladiatorenheiltrank"] = {
185491,
},
["Bergarbeiterfalle - Leysteinvorkommen"] = {
185496,
},
["Flammender Einschlag"] = {
185500,
185501,
},
["Umschlingender Alptraum"] = {
185504,
},
["Rethu A beschwören"] = {
185505,
},
["Garnison erschaffen: Artefakt"] = {
185506,
192190,
192191,
},
["NSC-Gebietsauslöser, groß"] = {
185507,
},
["Dunkle Bindungen"] = {
185510,
409576,
409578,
409581,
409585,
413785,
413787,
},
["Kleines Teufelsfeuer"] = {
185511,
},
["Mittleres Teufelsfeuer"] = {
185514,
},
["Chains of Despair Vehicle Detector"] = {
185516,
},
["Chains of Despair Targetting Aura A"] = {
185517,
185526,
185527,
185537,
},
["Chaotisches Teufelsfeuer"] = {
185518,
186082,
},
["Besudelte Kugel"] = {
185521,
},
["Bergarbeiterfalle - Leysteinflöz"] = {
185528,
},
["Bergarbeiterfalle - Lebender Leystein"] = {
185529,
},
["Rethu B beschwören"] = {
185530,
},
["Rethu C beschwören"] = {
185531,
},
["Quest abbrechen - Kriegsmaschinen"] = {
185532,
},
["Schnelle Blutung"] = {
185539,
197952,
},
["Einstehen und aushalten"] = {
185540,
},
["Festsetzende Präsenz"] = {
185541,
185544,
185610,
},
["Item - Monk T18 Windwalker 2P Bonus"] = {
185542,
},
["Item - Monk T18 Windwalker 4P Bonus"] = {
185543,
},
["Item - Paladin T18 Holy 2P Bonus"] = {
185545,
},
["Chains of Despair Targetting Aura B"] = {
185546,
185547,
185548,
185549,
},
["Chains of Despair Targetting Aura C"] = {
185550,
185551,
185552,
185553,
},
["Blutbesudelte Raserei"] = {
185554,
265633,
},
["Zerfetzender Schnabel"] = {
185557,
},
["Mächtiger Prankenhieb"] = {
185559,
326997,
},
["Antydas Nightcaller Interaction Tracking"] = {
185560,
},
["Unsterbliche Erlösung"] = {
185563,
185577,
},
["Nitroelektrische Starthilfe übergeben"] = {
185564,
},
["Giftdolch"] = {
185565,
291355,
},
["Conversation A"] = {
185566,
},
["Conversation B"] = {
185567,
},
["Conversation C"] = {
185568,
},
["Conversation D"] = {
185569,
},
["Conversation E"] = {
185570,
},
["Item - Paladin T18 Holy 4P Bonus"] = {
185571,
},
["Tribut der Flamme"] = {
185576,
},
["Rausschleudern"] = {
185579,
},
["Item - Paladin T18 Retribution 2P Bonus"] = {
185581,
},
["UnPause"] = {
185583,
},
["Zu Brei schlagen"] = {
185586,
},
["Dunkelmond-Doughnut von gestern"] = {
185587,
},
["Verprügelt"] = {
185588,
296297,
1269486,
},
["Geisterschalenkrabbe"] = {
185591,
},
["Gateway Destruction Visual"] = {
185595,
},
["Höllenfeuerkanonen"] = {
185596,
185597,
200461,
200463,
224955,
224957,
224959,
},
["Heftige Eruption"] = {
185598,
185599,
185600,
185602,
185608,
185612,
185617,
219913,
405375,
405383,
407507,
407775,
408992,
409004,
},
["Blorp"] = {
185601,
},
["Zerstörer bauen"] = {
185603,
189658,
},
["Verkrüppelnder Schuss"] = {
185605,
},
["Bilgenpumpe"] = {
185606,
},
["Teleport: Wrack der Himmelsfeuer"] = {
185613,
},
["Maw of Nashal Alliance Outro"] = {
185614,
},
["Teleport: Wrack der Flotte der Verlassenen"] = {
185615,
},
["Maw of Nashal Horde Outro"] = {
185616,
},
["Todesteleport zu den Hallen der Tapferkeit"] = {
185620,
185622,
},
["Stärkungszauber der Horde"] = {
185621,
228742,
},
["Stärkungszauber der Allianz"] = {
185623,
228741,
228836,
},
["Ketten der Verzweiflung - Bannung"] = {
185624,
185629,
},
["Falscher Tod des Kriegers"] = {
185627,
},
["Malwicks Bomben"] = {
185628,
186126,
},
["Verlorene Hoffnung"] = {
185630,
344971,
344973,
344975,
},
["Kriechende Leere"] = {
185635,
207384,
314598,
314600,
314601,
1281635,
1281636,
},
["Wings of Liberty"] = {
185647,
},
["Item - Paladin T18 Retribution 4P Bonus"] = {
185648,
},
["Attack Override"] = {
185654,
},
["Wings of Liberty Driver"] = {
185655,
},
["Teufelsschattenvernichtung"] = {
185656,
},
["Scene: Val'kyr Rescue Player"] = {
185673,
185674,
},
["Item - Paladin T18 Protection 2P Bonus"] = {
185675,
},
["Gnade des Rächers"] = {
185676,
},
["Item - Paladin T18 Protection 4P Bonus"] = {
185677,
},
["Weitreichender Stoß"] = {
185684,
221354,
221356,
},
["Wütender Schnabelhieb"] = {
185685,
188894,
},
["Hardwarefehlfunktion"] = {
185688,
},
["P4 Transform"] = {
185690,
190401,
},
["Arm anreichern"] = {
185691,
},
["Dicke rote Rakete"] = {
185696,
185697,
270276,
270277,
270278,
270279,
270281,
270282,
},
["Blutiges Hacken"] = {
185698,
},
["Vogelkreischen"] = {
185702,
},
["Zitronenkrautfilet"] = {
185703,
185704,
},
["Opulentes Dunkelmond-Festmahl"] = {
185705,
185706,
185707,
347524,
},
["Zuckerglasiertes Fischfestmahl"] = {
185708,
185709,
185710,
347184,
},
["Seemannskolbenflöte"] = {
185712,
},
["Teufelsenergieschub"] = {
185713,
},
["Reißkrallen"] = {
185715,
186319,
259836,
286313,
311811,
},
["Mehr Macht!"] = {
185717,
},
["Schätze von Val'sharah"] = {
185719,
},
["Charge v2"] = {
185720,
},
["Richtig große Dämonenexplosion"] = {
185725,
},
["Umwerfendes Brüllen"] = {
185728,
256661,
454905,
},
["Wuchtiger Ansturm"] = {
185729,
185741,
198099,
198108,
406873,
406874,
406875,
406876,
406903,
},
["Improvisiertes Transportmittel"] = {
185730,
185731,
},
["Bombern signalisieren"] = {
185740,
185745,
185756,
},
["Hochschleudern"] = {
185742,
406073,
406074,
1243610,
},
["Event - Close to Gul'Dan"] = {
185744,
},
["Teufelsstrahlfixierung"] = {
185747,
},
["Skalden beschwören"] = {
185749,
},
["Tank Add Exploit Protection"] = {
185753,
185754,
},
["Arkanes Niesen"] = {
185755,
},
["Bomber herbeirufen"] = {
185760,
186131,
186139,
311398,
319344,
},
["Manaschmettern"] = {
185761,
},
["Pistolenschuss"] = {
185763,
207820,
214779,
223933,
240073,
255966,
267241,
267452,
268229,
274253,
275000,
285167,
294934,
450550,
472566,
473199,
1257324,
},
["Verschiebung"] = {
185766,
245106,
245107,
245109,
245390,
346613,
346614,
1223215,
1223229,
1223231,
1223255,
1223256,
1223303,
1223309,
1223377,
1223411,
1234796,
1234814,
1234818,
1242880,
},
["Bergarbeiterfalle - Teufelsschiefervorkommen"] = {
185768,
},
["Bergarbeiterfalle - Teufelsschieferflöz"] = {
185769,
},
["Bergarbeiterfalle - Lebender Teufelsschiefer"] = {
185770,
},
["Rin'thissa beschwören"] = {
185772,
},
["Lyrelle beschwören"] = {
185774,
},
["Ondri beschwören"] = {
185775,
},
["Lieferung erstellen - Werft - Zerstörer"] = {
185781,
189246,
},
["Teufelsrunenbarriere"] = {
185783,
185784,
241082,
241083,
245939,
245940,
},
["Standaura verwenden"] = {
185787,
},
["Wilder Ruf"] = {
185789,
185791,
},
["Item - Warrior T18 Protection 2P Bonus"] = {
185796,
},
["Item - Warrior T18 Protection 4P Bonus"] = {
185797,
},
["Item - Warrior T18 Fury 2P Bonus"] = {
185798,
},
["Item - Warrior T18 Fury 4P Bonus"] = {
185799,
},
["Item - Warrior T18 Arms 2P Bonus"] = {
185800,
},
["Imaginäre Nova"] = {
185803,
187991,
},
["Item - Warrior T18 Arms 4P Bonus"] = {
185804,
},
["Item - Druid T18 Feral 2P Bonus"] = {
185805,
},
["Magenphase"] = {
185807,
},
["Item - Druid T18 Feral 4P Bonus"] = {
185811,
},
["Item - Druid T18 Guardian 2P Bonus"] = {
185813,
},
["Item - Druid T18 Guardian 4P Bonus"] = {
185814,
},
["Gediegener Schlemmer"] = {
185815,
185833,
185834,
185837,
},
["Feuriges Zerschmettern"] = {
185819,
185823,
227097,
},
["Verstärkte massive Explosion"] = {
185821,
},
["In Flammen"] = {
185822,
417807,
1301417,
},
["Mächtige massive Explosion"] = {
185826,
185830,
191581,
},
["Sengende Peitsche"] = {
185827,
},
["Versengung"] = {
185829,
225813,
},
["Verstärkter Glevenstoß"] = {
185831,
185847,
},
["U-Boot bauen"] = {
185842,
189660,
},
["Gezeitenrüstung"] = {
185843,
},
["Lieferung erstellen - Werft - U-Boot"] = {
185844,
189226,
},
["Transformation: Malfurion zu Hirsch"] = {
185846,
},
["Wellenschmettern"] = {
185850,
185851,
185853,
212113,
212195,
212197,
212199,
212200,
255709,
},
["Alptraumbombe"] = {
185854,
194450,
194456,
},
["Explosiver Rückstoß"] = {
185859,
381991,
387654,
},
["Explosion der Dämonenzitadelle"] = {
185860,
188746,
},
["Enter Icecrown Credit"] = {
185861,
},
["Manahunger"] = {
185862,
185863,
185864,
},
["Zum Thron teleportieren"] = {
185869,
},
["Raues Brüllen"] = {
185870,
},
["Item - Shaman T18 Enhancement 2P Bonus"] = {
185871,
},
["Item - Shaman T18 Enhancement 4P Bonus"] = {
185872,
},
["Item - Shaman T18 Restoration 2P Bonus"] = {
185873,
},
["Item - Shaman T18 Restoration 4P Bonus"] = {
185874,
},
["Item - Shaman T18 Elemental 2P Bonus"] = {
185880,
},
["Item - Shaman T18 Elemental 4P Bonus"] = {
185881,
},
["Item - Warlock T18 Affliction 2P Bonus"] = {
185882,
},
["Item - Warlock T18 Affliction 4P Bonus"] = {
185883,
},
["Item - Warlock T18 Demonology 2P Bonus"] = {
185884,
},
["Blutschattens Befehl"] = {
185898,
185899,
},
["Verkleinerungsfluch"] = {
185900,
},
["Zustand der verbrannten Welt"] = {
185906,
},
["Wahnsinn 1"] = {
185908,
},
["Wahnsinn 2"] = {
185909,
},
["Wahnsinn 3"] = {
185910,
},
["Wahnsinn 4"] = {
185911,
},
["Garnisonswerft"] = {
185915,
186007,
},
["Seidengewebte Armschienen"] = {
185918,
185934,
185942,
},
["Seidengewebter Hüftgurt"] = {
185919,
185935,
185943,
},
["Seidengewebte Schulterklappen"] = {
185920,
185936,
185944,
},
["Seidengewebte Pantalons"] = {
185921,
185937,
186020,
208353,
},
["Seidengewebte Kapuze"] = {
185922,
185938,
186023,
208351,
},
["Seidengewebte Handschuhe"] = {
185923,
185939,
186022,
208350,
},
["Seidengewebte Pantoffeln"] = {
185924,
185940,
186021,
208352,
},
["Seidengewebte Robe"] = {
185925,
185941,
185945,
},
["Machtgetränkte seidengewebte Armschienen"] = {
185926,
185946,
185954,
186029,
},
["Machtgetränkter seidengewebter Hüftgurt"] = {
185927,
185947,
185955,
186031,
},
["Machtgetränkte seidengewebte Schulterklappen"] = {
185928,
185948,
185956,
186032,
},
["Machtgetränkte seidengewebte Pantalons"] = {
185929,
185949,
185957,
186033,
186611,
},
["Machtgetränkte seidengewebte Kapuze"] = {
185930,
185950,
185958,
186034,
},
["Machtgetränkte seidengewebte Handschuhe"] = {
185931,
185951,
185959,
186035,
186603,
},
["Machtgetränkte seidengewebte Pantoffeln"] = {
185932,
185952,
185960,
186036,
},
["Machtgetränkte seidengewebte Robe"] = {
185933,
185953,
185961,
186037,
186623,
},
["Machtgetränktes Seidengewebe"] = {
185962,
},
["Item - Warlock T18 Demonology 4P Bonus"] = {
185964,
},
["Item - Warlock T18 Destruction 2P Bonus"] = {
185965,
},
["Item - Warlock T18 Destruction 4P Bonus"] = {
185967,
},
["Pfeil des Lichts"] = {
185968,
185975,
186345,
232605,
},
["Item - Mage T18 Frost 2P Bonus"] = {
185969,
},
["Unterwerfende Ketten"] = {
185970,
185972,
},
["Item - Mage T18 Frost 4P Bonus"] = {
185971,
},
["Titan Defense Orb Lightning"] = {
185974,
},
["Feuerbombenverwundbarkeit"] = {
185978,
},
["Alptraumaegis"] = {
185981,
},
["Blutige Gegenwehr"] = {
185982,
434136,
},
["Cosmetic - Citadel Vortex"] = {
185983,
},
["Hallendes Beben"] = {
185985,
185986,
},
["Zerrüttender Schlag"] = {
185990,
185992,
235927,
235956,
238627,
},
["Imaginäre Hirngespinste"] = {
185993,
},
["Docks Conversation (Horde)"] = {
185994,
},
["Gesegneter Bogen"] = {
185998,
},
["Black Rook Micro Boss Fight Conversation 01"] = {
186003,
},
["Digest Screen Effect"] = {
186004,
},
["Feuerpfeile"] = {
186006,
186008,
186012,
},
["Schwächen ausmerzen"] = {
186009,
},
["Instabile Mischung ablegen"] = {
186010,
},
["Docks Conversation (Ally)"] = {
186011,
},
["Plötzliches Chaos"] = {
186013,
},
["Einführung in das Seidenweben"] = {
186017,
},
["Seidenweben für Anfänger"] = {
186018,
},
["Seidenweben für Geübte"] = {
186019,
186351,
},
["Seidenweben für Fortgeschrittene"] = {
186025,
},
["Einführung in machtgetränktes Seidenweben"] = {
186028,
186587,
},
["Arganoths Einführungsgebrüll"] = {
186030,
},
["Fortschrittliches machtgetränktes Seidenweben"] = {
186038,
},
["Tor zum Eiskronegletscher"] = {
186039,
191275,
},
["Encounter Botanist TRACKING AURA"] = {
186043,
},
["Solarchakram"] = {
186044,
186045,
186046,
309059,
309060,
401140,
},
["Seuchenpfeilwarnung"] = {
186047,
},
["Sorcery and Suction Area Trigger"] = {
186050,
},
["Verwüstende Leere"] = {
186051,
186063,
186896,
},
["Klauenschnappen"] = {
186054,
186055,
271482,
271483,
276165,
276771,
445704,
445705,
445745,
445746,
},
["[UNBENUTZT]Repräsentanten herbeirufen"] = {
186056,
},
["Gargoyle - Tötet mich"] = {
186058,
},
["Random Circumference Point Meat"] = {
186066,
},
["Random Circumference Point TJ Large Rock C03"] = {
186067,
},
["Atem von Senegos"] = {
186071,
186074,
186078,
186120,
},
["Teufelsversengt"] = {
186073,
1221490,
},
["Leben verbrennen"] = {
186081,
},
["Champion von Senegos"] = {
186083,
},
["Zweig von Nordrassil"] = {
186087,
},
["Seidengewebtes Schirmtuch"] = {
186091,
},
["Seidengewebtes Triumphtuch"] = {
186094,
},
["Seidengewebter Überwurf"] = {
186097,
},
["Seidengewebtes Tuch"] = {
186100,
},
["Machtgetränktes seidengewebtes Schirmtuch"] = {
186106,
186107,
186108,
},
["Machtgetränktes seidengewebtes Triumphtuch"] = {
186109,
186110,
186111,
},
["Machtgetränkter seidengewebter Überwurf"] = {
186112,
186113,
186114,
},
["Machtgetränktes seidengewebtes Tuch"] = {
186115,
186116,
186117,
},
["Plague Bomb Visual"] = {
186119,
186121,
},
["Befehl: Töten!"] = {
186122,
186125,
274121,
},
["Damage Tracker Aura"] = {
186133,
},
["Teufelsberührt"] = {
186134,
217009,
236622,
237582,
239407,
1231982,
1293510,
1293546,
},
["Befehl: Ansturm!"] = {
186136,
186137,
186140,
216158,
216245,
216253,
216254,
216276,
},
["Cosmetic Explosion 01"] = {
186145,
186147,
},
["Cosmetic Explosion 02"] = {
186146,
},
["Seelensäuberung"] = {
186158,
},
["Aasfledermaus beschwören"] = {
186164,
},
["Item - Mage T18 Arcane 4P Bonus"] = {
186165,
},
["Item - Mage T18 Arcane 2P Bonus"] = {
186166,
},
["Item - Mage T18 Fire 2P Bonus"] = {
186167,
},
["Item - Mage T18 Fire 4P Bonus"] = {
186168,
},
["Aufstand des Ikarus"] = {
186170,
},
["Phönix beschwören"] = {
186181,
328739,
361535,
361536,
370787,
1249779,
},
["Item - Rogue T18 Assassination 2P Bonus"] = {
186182,
},
["AI Brain - AI Need - Add Need (Override Points)"] = {
186184,
},
["Dämonische Opferung"] = {
186185,
186187,
186188,
186197,
},
["Szenario Tempel von Elune vorbereiten"] = {
186186,
},
["Knirschender Biss"] = {
186189,
195105,
213851,
213856,
312542,
346770,
},
["Unterbrechendes Kreischen"] = {
186190,
471643,
1235326,
},
["Blutvergießendes Schlitzen"] = {
186191,
210013,
},
["Sichtaura"] = {
186196,
186425,
188521,
188709,
191575,
191576,
},
["Glyphe 'Aszendenz'"] = {
186199,
186200,
186201,
},
["Die Klingen des gefallenen Prinzen"] = {
186202,
190435,
190789,
201217,
},
["Zwillingsklingen von Frostgram aufnehmen"] = {
186203,
186209,
},
["Was könnte es diesmal sein: Gespräch"] = {
186210,
},
["DEBUG - 25 Demon Points"] = {
186212,
},
["Wichtel mit Edelstein"] = {
186213,
},
["Teufelseinschlag"] = {
186214,
186216,
197613,
197624,
206433,
208426,
423087,
423093,
423097,
},
["Lieferung erstellen - Werft - Träger"] = {
186219,
},
["Lieferung erstellen - Werft - Truppentransporter"] = {
186220,
},
["Lieferung erstellen - Werft - Schlachtschiff"] = {
186221,
189228,
},
["Schlachtschiff bauen"] = {
186222,
189659,
},
["Transportschiff bauen"] = {
186223,
},
["Trägerschiff bauen"] = {
186225,
},
["Tosendes Feuer"] = {
186227,
186237,
258785,
260873,
},
["Hyperladung"] = {
186229,
},
["Mod Scale 50-150%"] = {
186243,
1264218,
},
["Ereignis: Apexismale"] = {
186255,
},
["Dunkle Verbindung"] = {
186262,
186273,
190394,
190395,
190396,
190397,
},
["Aspekt der Schildkröte"] = {
186265,
210761,
437461,
},
["Fel Drill Beam"] = {
186266,
},
["Dummy AoE"] = {
186275,
192420,
209465,
245606,
258472,
273517,
306007,
306072,
},
["Item - Rogue T18 Assassination 4P Bonus"] = {
186277,
},
["Item - Rogue T18 Subtlety 2P Bonus"] = {
186278,
},
["Item - Rogue T18 Subtlety 4P Bonus"] = {
186279,
},
["Item - Rogue T18 Combat 2P Bonus"] = {
186285,
},
["Summon Cosmetic Botanist Darkgrove"] = {
186287,
},
["Item - Rogue T18 Combat 4P Bonus"] = {
186288,
},
["Aspekt des Adlers"] = {
186289,
},
["Der eigenwillige Schneider: Gespräch"] = {
186291,
},
["Der eigenwillige Schneider: Abschlussgespräch"] = {
186297,
},
["Item - Priest T18 Holy 2P Bonus"] = {
186298,
},
["Brummer"] = {
186299,
},
["Federwirbel"] = {
186301,
186303,
186306,
186307,
186308,
263916,
286315,
286316,
286317,
286319,
286320,
311812,
311813,
311814,
311815,
311816,
},
["Fauliger Biss"] = {
186302,
228571,
260138,
277037,
385023,
385024,
},
["Lodernder Terrorwolf"] = {
186305,
},
["Tiffany Cartier arbeiten sehen"] = {
186311,
},
["Apexismal der Erlösung"] = {
186312,
189899,
},
["Testcast Felfire"] = {
186315,
186317,
},
["Großmeister der Arena"] = {
186318,
},
["Hainwandler"] = {
186320,
},
["Ausdauer des Champions"] = {
186323,
},
["Berührung der Natur"] = {
186324,
186329,
186330,
186331,
},
["Umsicht des Champions"] = {
186325,
},
["On Fire"] = {
186326,
},
["Brackwasserblitz"] = {
186327,
217884,
217991,
228373,
228868,
257063,
272016,
278433,
298820,
356843,
},
["Botanist Darkgrove Despawn FX"] = {
186328,
},
["Wütendes Kreischen"] = {
186332,
311810,
377389,
1276632,
},
["Leerensog"] = {
186333,
203215,
203246,
206815,
215322,
250801,
250802,
250803,
250804,
404152,
404154,
404231,
410644,
410710,
438625,
438629,
438633,
438634,
438636,
438637,
438638,
438639,
438641,
438643,
438644,
438645,
438646,
438688,
438689,
438690,
438691,
438692,
438693,
438694,
438695,
438697,
438698,
438700,
438701,
450077,
450078,
450079,
450080,
450081,
465438,
465439,
465440,
1221889,
1227310,
1243637,
1243641,
1247046,
1261763,
},
["Geehrter Champion"] = {
186334,
},
["Lyndras beschwören"] = {
186335,
186359,
186392,
186405,
},
["Generic - Instakill Self"] = {
186336,
},
["Unheiliger Geist"] = {
186337,
},
["Ashran Mine Event Turnin Spell"] = {
186340,
},
["Event - Enter Combat with Gorefiend"] = {
186341,
189903,
},
["Rostiger Entersäbel"] = {
186343,
},
["Ankerkette"] = {
186346,
346547,
},
["Gul'dans Zorn"] = {
186348,
186362,
186374,
},
["Tome of Chaos Visual"] = {
186349,
},
["Create Turnin Area Trigger"] = {
186353,
},
["Ashran Mine Event Turnin NPC Cast"] = {
186354,
},
["Explodierende Himmelsfeuer"] = {
186355,
},
["Teufelsgriff"] = {
186357,
},
["Cosmetic Explosion 03"] = {
186361,
},
["Fegende Klinge"] = {
186365,
},
["Erfüllende Besserung"] = {
186367,
},
["Mal des Wandels"] = {
186370,
186372,
224392,
},
["AI Brain - AI Advert - Add Advertisement (Override Points)"] = {
186373,
},
["AI Brain - AI Advert - Remove Advertisement (Override Points)"] = {
186375,
},
["Item - Priest T18 Holy 4P Bonus"] = {
186378,
},
["Summoner Encounter Grid Fill"] = {
186379,
},
["Toxin der Lethargie"] = {
186380,
196058,
},
["Betäubendes Toxin"] = {
186381,
196060,
275081,
},
["Wiederherstellung des Gleichgewichts"] = {
186385,
},
["Stoßfeuer"] = {
186387,
205439,
224729,
238559,
256707,
},
["Seidengewebter Ranzen"] = {
186388,
186390,
186391,
},
["Klingen des gefallenen Prinzen"] = {
186389,
192436,
192437,
197962,
},
["Blüten G'Hanirs"] = {
186393,
},
["Teufelspentagramstrahl"] = {
186394,
},
["Persistenz"] = {
186396,
},
["Cosmetic - SitGround (Breakable)"] = {
186399,
},
["Zeichen der Apexis"] = {
186400,
},
["Zeichen des Geplänkels"] = {
186401,
},
["Samenkörner des Lebens"] = {
186402,
},
["Zeichen der Schlacht"] = {
186403,
},
["Zeichen des Gesandten"] = {
186404,
225788,
415451,
},
["Zeichen der Pfote"] = {
186406,
},
["Wrath of Gul'dan Visual"] = {
186408,
},
["Trennender Schlag"] = {
186409,
198553,
222494,
222499,
},
["Portal aufrechterhalten"] = {
186411,
1234257,
1241593,
},
["Warrior Fake Death Kill Credit"] = {
186412,
},
["Cosmetic - EmoteEat (Breakable)"] = {
186413,
},
["Wirbelnde Lohe"] = {
186414,
186415,
186416,
},
["Ruf des Namenlosen Königs"] = {
186417,
186418,
186419,
186420,
186421,
},
["[UNUSED]Fake Warrior Death"] = {
186422,
},
["Legionsbefehl: Töten!"] = {
186423,
},
["Argentumknappen beschwören"] = {
186424,
},
["Spielercharaktere beim Sieg teleportieren"] = {
186426,
},
["Chaotische Unverwundbarkeit"] = {
186427,
},
["Schildstapel entfernen"] = {
186428,
},
["Sprungindikator"] = {
186430,
186431,
186432,
186434,
186435,
186436,
},
["Namenloser Fluch"] = {
186437,
},
["Cosmetic - EmoteWork (Breakable)"] = {
186438,
},
["Command Ship Cosmetic"] = {
186442,
},
["Luftphase"] = {
186443,
331409,
},
["Widerwärtiger Auswurf"] = {
186446,
},
["Jaina Crystal Hint Conversation"] = {
186447,
},
["Teuflischer Schlaghagel"] = {
186448,
186453,
},
["Cordana's Glaive Visual"] = {
186451,
},
["Phasenexplosion"] = {
186458,
200256,
219534,
235836,
},
["Energize Visual"] = {
186465,
},
["Eklige Tinte"] = {
186468,
},
["Kanonensperrfeuer der Himmelsfeuer rechts"] = {
186473,
},
["Summoned Creature - God-King Intro"] = {
186475,
},
["Stahlwirbel"] = {
186476,
277039,
455896,
},
["Item - Priest T18 Discipline 2P Bonus"] = {
186477,
},
["Entschädigung"] = {
186478,
},
["Schlachtrausch"] = {
186480,
251350,
261175,
277038,
357870,
455869,
456513,
1234585,
1264036,
},
["Teufelsblendung"] = {
186481,
},
["Permanent Feign Death (50 yds AoE, Stun, Untrackable, ImmunePC, ImmuneNPC)"] = {
186482,
},
["Kanonensperrfeuer der Himmelsfeuer verfehlt links"] = {
186483,
},
["Cosmetic - Fel Fire"] = {
186484,
209797,
},
["Check Quest Progress"] = {
186487,
},
["Überkopfschlitzer"] = {
186488,
247181,
277481,
277922,
320866,
320959,
320960,
320966,
1283402,
},
["Item - Priest T18 Discipline 4P Bonus"] = {
186492,
},
["Glevenschleuder"] = {
186495,
},
["Tracking Quest - Complete Quest \"God King Intro\""] = {
186498,
},
["Kanonensperrfeuer der Himmelsfeuer links"] = {
186502,
},
["Kanonensperrfeuer der Himmelsfeuer verfehlt rechts"] = {
186503,
},
["Fracht detonieren"] = {
186513,
203706,
},
["Seidengewebeset"] = {
186514,
},
["Schultertackling"] = {
186516,
217030,
294337,
294339,
},
["Ballistenschuss"] = {
186519,
186520,
197012,
197025,
205754,
205767,
225910,
225913,
225955,
1266332,
1266387,
},
["Totem der Versteinerung"] = {
186522,
202108,
226371,
},
["Sylvanas beschwören"] = {
186524,
186551,
186563,
366540,
},
["Draeneiansammlung zerfleischen"] = {
186525,
},
["Explosiver Verdammnisstachel"] = {
186526,
},
["Allianz-Intro zum Schlund von Nashal"] = {
186528,
},
["Salzige Welle"] = {
186529,
186531,
186536,
},
["Klappriger Gleiter"] = {
186530,
},
["Teufelskugel"] = {
186532,
189951,
208275,
226219,
226220,
245266,
},
["Versteinernde Wolke"] = {
186533,
186576,
470556,
},
["Area Trigger Scale Test - MRN"] = {
186535,
},
["Teufelsvergiftete Klinge"] = {
186541,
},
["Teufelsgift"] = {
186542,
188189,
205096,
},
["Flammen spucken"] = {
186545,
186883,
186887,
188101,
188103,
188888,
},
["Distelblattwaldgeist - Drachen reiten"] = {
186548,
},
["Summon Yotnar - Aggramar's Vault - Yotnar Enters Vault"] = {
186550,
},
["Beschwörung von Sylvanas aufrechterhalten"] = {
186552,
},
["Seele des Nebels"] = {
186553,
188271,
217140,
277040,
},
["Relikt ausgraben"] = {
186556,
},
["Beschwörung von Sylvanas abbrechen"] = {
186557,
},
["Schreckensdurchdringung"] = {
186558,
},
["Loom Credit"] = {
186564,
},
["Vrykulseele"] = {
186565,
186567,
186568,
},
["Kniet nieder"] = {
186566,
186804,
},
["Permanent Feign Death (Burned, Fel)"] = {
186571,
236130,
},
["Stun (Kneeling)"] = {
186573,
},
["Überlebenden befreien"] = {
186585,
},
["Der Webstuhl der anmutigen Königin: Abschlussgespräch"] = {
186586,
},
["Teufelsketten"] = {
186589,
232717,
},
["Verzauberten Sand werfen"] = {
186592,
},
["Fleischwunde"] = {
186594,
205437,
459552,
459555,
459560,
1217677,
1327340,
},
["Cosmetic - Fel Chain to demon"] = {
186595,
},
["Bottom of Cliff Conversation"] = {
186598,
},
["Zersetzende Eruption"] = {
186599,
186600,
186601,
186602,
332431,
},
["Stein zerschlagen"] = {
186608,
215350,
},
["Verrottendes Aas"] = {
186609,
186610,
186612,
},
["Verkrüppelnder Trübsinn"] = {
186620,
186622,
},
["Ashran Dominance Weekly"] = {
186626,
186829,
190538,
190539,
},
["Öffnung des Wärtersteins"] = {
186628,
},
["Drain Summoners Visual"] = {
186632,
},
["Mrrgrl!"] = {
186636,
},
["Grrlmmggr..."] = {
186637,
},
["Große, scharfe, fiese Zähne"] = {
186639,
277077,
},
["Schnellzündende Feuerbombe"] = {
186652,
186660,
},
["Mythic Add Timer"] = {
186659,
},
["Herz von Argus"] = {
186662,
},
["Flammen von Argus"] = {
186663,
216465,
216685,
218507,
248652,
253097,
},
["Brennende Feuerbombe"] = {
186666,
186667,
},
["Tragen"] = {
186669,
186677,
186678,
295038,
317297,
339364,
360356,
361181,
365923,
365939,
365946,
368497,
369324,
1303023,
1303507,
},
["Lighting Storm - Aggramar's Vault \"Quest Accepted\""] = {
186670,
},
["Flug zur Teufelsseelenbastion"] = {
186671,
186709,
227214,
227218,
},
["Abstellen"] = {
186672,
285498,
285683,
285711,
290293,
},
["Test Teleport"] = {
186673,
},
["Erderschütterndes Schmettern"] = {
186674,
454875,
454889,
454891,
},
["Reaktive Feuerbombe"] = {
186676,
186684,
},
["Reaktiver Sprung"] = {
186680,
},
["Reaktive Zerstörung"] = {
186681,
},
["Kriegsgleven"] = {
186685,
195304,
},
["Große Entkräftung"] = {
186687,
},
["Schrat frisst Vogel"] = {
186690,
},
["Tanaan Wave Event: Summon Scene 1"] = {
186698,
},
["Kristall entfernen"] = {
186703,
},
["Segen von K'ara"] = {
186708,
},
["Seuchenpaket"] = {
186725,
204400,
342850,
},
["Schneiderei erzwingen"] = {
186732,
},
["Handgefertigte seidengewebte Robe"] = {
186738,
},
["Richturteil des Aschenbringers"] = {
186742,
186743,
186744,
186753,
186759,
},
["Brennendes Seuchenbehältnis"] = {
186745,
186746,
186747,
186748,
},
["Elementare Ermächtigung"] = {
186756,
263487,
303320,
303322,
},
["Play Client-Side Scene: DH Camp Explosion"] = {
186760,
},
["Runenbestickte seidengewebte Robe"] = {
186763,
},
["Runenbestickte seidengewebte Armschienen"] = {
186764,
},
["Dominanz über Ashran, wiederholbar"] = {
186765,
186830,
190540,
190541,
},
["Holloway Event Tracking Aura"] = {
186769,
},
["Seelenpfütze"] = {
186770,
},
["DH Camp Explosion (Event)"] = {
186771,
},
["Dämonischer Einfluss"] = {
186772,
186774,
186891,
187696,
187783,
192174,
},
["Göttliches Gewitter"] = {
186773,
186775,
1272324,
},
["Gorebound Spirit Cosmetics"] = {
186776,
},
["Orcansammlung zerfleischen"] = {
186782,
},
["Verheerender Blick"] = {
186783,
186785,
},
["Forcecast - Summon Hawk (Holder of Giant Eyes)"] = {
186784,
},
["Echo des Hochlords"] = {
186788,
186800,
186802,
186811,
186825,
186878,
186902,
},
["Ashran Kill Quest"] = {
186789,
186806,
190536,
190537,
},
["Einfache seidengewebte Robe"] = {
186799,
},
["Bestickte seidengewebte Robe"] = {
186801,
},
["Handgefertigte seidengewebte Tasche"] = {
186803,
},
["Der Segen Draenors"] = {
186809,
},
["Doppelschlag"] = {
186814,
193607,
203412,
203414,
203486,
257464,
257465,
270697,
271310,
277291,
277907,
317904,
317905,
324779,
324781,
329744,
329745,
351972,
351975,
384157,
384177,
389247,
413473,
413474,
470296,
470316,
},
["Target Filter Aura"] = {
186817,
},
["Seelensammlung"] = {
186819,
186910,
186913,
},
["Gespräch"] = {
186822,
186823,
186824,
186832,
186834,
195173,
195174,
195180,
195190,
195192,
195193,
195194,
195195,
195196,
195198,
195199,
195200,
195201,
195202,
195203,
195204,
195205,
195206,
195207,
195210,
195211,
195229,
195261,
195262,
195274,
195275,
195276,
195277,
195278,
195280,
195281,
195414,
195466,
195469,
195496,
195522,
195524,
195563,
195565,
195569,
195629,
195788,
195887,
195889,
195890,
195891,
195892,
195946,
195951,
195952,
195953,
195954,
195955,
195956,
195957,
195958,
195960,
195961,
195963,
195964,
195965,
195966,
195967,
195968,
195969,
195971,
195972,
195973,
195976,
195977,
195979,
195980,
195981,
195982,
196109,
196110,
196112,
196113,
196119,
196124,
196139,
196140,
196141,
196165,
196377,
196378,
197402,
197580,
197583,
197592,
197658,
197659,
197660,
197661,
197662,
197663,
197664,
197668,
197675,
197837,
197838,
197840,
197841,
197842,
199066,
199068,
199069,
199070,
199071,
199072,
199073,
199074,
199076,
199077,
199078,
199079,
199080,
199211,
199218,
199222,
199225,
199244,
199320,
199321,
199322,
199323,
199493,
199588,
199611,
199628,
199633,
199634,
199636,
199647,
199648,
199669,
199670,
199729,
199730,
199731,
199732,
199733,
199774,
199924,
199925,
199926,
199927,
199928,
199929,
199930,
199931,
199933,
199934,
199936,
199937,
199938,
199939,
199940,
199941,
199943,
199945,
199946,
199947,
199949,
199950,
200012,
200118,
200119,
200120,
200121,
200123,
200124,
200125,
200130,
200131,
200132,
200133,
200140,
200142,
200233,
200234,
200235,
200455,
200519,
201650,
203291,
203989,
204941,
205328,
209578,
209822,
209823,
214091,
214094,
214100,
216382,
216383,
216386,
216388,
216390,
216392,
216393,
216394,
216395,
216396,
216398,
216399,
216400,
216401,
216402,
220325,
220327,
220328,
220329,
220330,
220331,
220337,
220338,
220339,
220341,
220342,
220343,
220344,
220346,
220347,
220348,
220349,
220350,
223706,
223788,
223789,
223790,
223791,
223792,
223793,
223794,
223795,
223796,
223797,
223798,
223987,
224010,
224193,
224217,
224287,
224294,
224296,
226428,
226429,
226430,
226431,
226432,
226433,
226434,
226435,
226436,
226437,
226438,
226439,
226462,
226463,
226464,
226466,
226468,
226470,
226472,
226473,
226474,
226475,
226476,
226477,
226517,
226518,
226519,
226520,
226521,
226522,
226532,
226534,
226537,
226539,
226541,
226542,
226543,
226544,
226546,
226547,
226548,
226549,
226551,
226554,
226556,
226559,
226561,
226563,
226597,
226598,
226602,
226604,
226606,
226609,
226612,
226614,
226616,
226617,
226620,
226623,
226628,
226630,
226631,
226632,
226664,
226665,
226671,
226672,
226673,
226674,
226675,
226676,
228496,
233529,
233992,
234447,
234448,
234692,
235835,
236552,
236554,
236557,
236620,
236625,
236785,
236787,
236789,
237193,
237212,
237213,
237697,
237698,
237699,
237700,
237958,
237959,
237960,
237961,
237962,
237963,
237964,
237965,
237966,
237967,
237968,
237969,
237970,
237971,
237972,
237973,
237975,
237977,
237978,
237979,
237980,
237981,
237982,
237983,
237984,
237985,
237986,
237987,
237988,
237989,
237990,
237991,
238010,
238011,
238487,
238488,
239064,
239065,
239074,
239075,
240021,
240024,
240044,
240049,
240053,
240056,
240057,
240058,
240060,
241439,
242336,
242337,
242338,
242339,
242340,
242342,
242349,
242354,
243494,
244109,
244116,
246802,
248994,
250094,
250180,
250181,
250972,
251348,
252491,
252492,
252604,
253637,
253638,
253792,
253800,
253811,
253812,
253835,
253836,
254520,
254522,
254524,
254525,
254526,
254527,
254528,
254529,
254530,
254531,
255003,
255766,
255823,
256541,
256839,
256840,
256844,
256904,
256905,
256906,
256907,
256908,
258350,
258542,
259238,
259636,
259637,
259638,
259639,
259640,
259641,
259642,
259643,
259644,
259645,
259646,
259647,
259648,
259649,
259650,
259651,
259652,
259653,
259987,
260423,
260429,
260435,
260436,
260437,
260438,
260637,
260862,
260863,
261408,
261449,
261450,
261451,
261452,
261453,
261454,
261455,
261456,
261493,
261494,
261495,
262179,
262180,
262181,
263044,
263045,
263047,
263048,
263061,
263062,
263131,
263132,
263161,
263162,
263230,
263233,
263298,
263300,
263387,
263388,
263456,
263457,
263507,
263508,
263602,
263605,
263650,
263651,
263689,
263693,
263694,
263695,
263711,
263712,
263727,
263728,
263731,
263732,
263735,
263736,
263737,
263738,
263756,
263757,
263787,
263788,
264041,
264042,
264196,
264197,
264269,
264272,
264291,
264292,
264293,
264371,
264372,
264424,
264425,
264553,
267698,
267708,
267709,
267710,
267711,
267712,
267713,
267714,
267715,
267716,
267717,
267718,
267719,
267720,
267721,
267722,
267723,
267724,
267726,
267727,
267728,
267729,
267730,
267731,
267732,
267733,
267734,
267735,
267736,
267737,
267738,
267739,
267740,
267741,
267742,
267743,
267744,
267745,
267746,
267747,
267748,
267749,
267750,
267751,
267752,
267753,
267754,
267755,
267756,
267757,
267767,
304050,
304052,
304053,
304054,
304057,
304058,
304059,
304060,
304061,
304069,
304071,
304072,
304073,
304078,
304080,
304082,
304084,
304085,
304090,
304091,
304092,
304920,
305624,
306156,
306188,
306205,
306231,
306438,
306550,
306555,
306780,
307035,
307820,
308254,
308255,
308256,
308440,
308465,
308564,
310680,
315251,
315354,
316819,
316876,
319488,
319489,
325071,
325287,
339592,
363492,
391860,
391861,
396546,
433220,
435027,
435036,
435037,
435038,
435039,
435040,
435042,
435043,
435045,
435046,
435047,
435048,
435049,
435050,
435051,
435052,
435053,
435054,
435056,
435057,
435058,
435059,
435060,
435061,
435062,
435063,
435064,
435065,
435066,
435067,
435068,
435069,
435070,
435071,
435072,
435073,
435074,
435075,
435076,
435077,
435078,
435079,
454221,
455677,
1251302,
1251431,
1251460,
1251463,
1251468,
1251469,
1251471,
1251473,
1251483,
1251484,
1251485,
1251486,
1251487,
1251488,
1251489,
1251490,
1251491,
1251492,
1264967,
1286383,
1299936,
1307000,
},
["Teufelsblutgronnling des wilden Gladiators"] = {
186828,
},
["Cosmetic - Fel Barrier"] = {
186831,
},
["Loslösen"] = {
186839,
339586,
},
["Kristall veredeln"] = {
186840,
},
["Schotlingtarnung"] = {
186842,
},
["Giftspur"] = {
186844,
},
["Kriegsneurose"] = {
186850,
186862,
186869,
},
["Fluch der schwelenden Verdammnis"] = {
186861,
},
["Summon Frostmourne Bunny"] = {
186886,
},
["Frostgramübergang"] = {
186888,
},
["Frostgramaura"] = {
186892,
},
["Unterhaltung: Ankunft in Bradenbach"] = {
186894,
},
["Statue Effect"] = {
186895,
187967,
},
["Mächtiger Spritzer"] = {
186897,
},
["Stimme des Lichkönigs"] = {
186904,
},
["Seilrutsche beschwören"] = {
186906,
187364,
},
["Rastloses Tempo"] = {
186907,
},
["Corrupted Soul Energy Periodic"] = {
186908,
},
["Teleport zum Nexus"] = {
186909,
398516,
},
["Teleport zu Mannoroth"] = {
186911,
},
["Teleport zum Dunklen Portal"] = {
186912,
},
["Seilrutsche"] = {
186915,
191711,
363650,
363673,
363926,
377862,
378064,
},
["1% Credit"] = {
186916,
},
["Frostgramfragment"] = {
186921,
},
["Construct Teleport"] = {
186922,
},
["Cosmetic - Void Beam"] = {
186924,
468961,
},
["Bote der Gerechtigkeit"] = {
186927,
},
["Gnade des Lichts"] = {
186930,
216327,
216328,
249891,
250290,
295706,
},
["Test Invisibility"] = {
186933,
},
["Greift nach dem Licht"] = {
186934,
},
["Eine Audienz beim König"] = {
186935,
200023,
},
["Freiheit des Aschenbringers"] = {
186938,
186939,
186940,
},
["Urteil des Hochlords"] = {
186941,
231738,
231790,
383271,
383921,
449198,
},
["Hüter der Aschenklinge"] = {
186944,
},
["Frost Death Knight - Dalaran Aura"] = {
186946,
},
["Docks Built Kill Credit"] = {
186948,
191501,
},
["Prüfung, ob Docks bereits gebaut wurden"] = {
186949,
},
["Bösartiger Schlag"] = {
186950,
186979,
186993,
187969,
188180,
190605,
},
["Netherverbannung"] = {
186952,
186961,
186978,
},
["Totenreich des Nethers"] = {
186954,
190798,
190799,
190802,
},
["Ashildirs Anmut"] = {
186962,
187785,
},
["Traumgestalt"] = {
186963,
189483,
},
["Lebenskraft der Aspiranten"] = {
186964,
},
["Weisheit der Aspiranten"] = {
186965,
},
["P2 Transform"] = {
186966,
},
["Macht der Aspiranten"] = {
186972,
},
["Eyirs Urteil"] = {
186973,
},
["Item - Priest T18 Shadow 2P Bonus"] = {
186980,
},
["Item - Priest T18 Shadow 4P Bonus"] = {
186981,
},
["Zwiesprache halten"] = {
186982,
199767,
199768,
200655,
253767,
253814,
253817,
261758,
261759,
261763,
268094,
290201,
312443,
312448,
319538,
327932,
327934,
327935,
327937,
327943,
327944,
327945,
327946,
327947,
327948,
336322,
336323,
343370,
343374,
343375,
357016,
361760,
407528,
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
456579,
1258333,
1289336,
},
["Teufelsklingen"] = {
186984,
},
["Heilige Macht"] = {
186986,
186987,
215970,
276197,
409681,
414214,
},
["Teufelsklingenfächer"] = {
186988,
186990,
186991,
186992,
},
["Giftpfeiltod"] = {
186989,
},
["Ausschluss"] = {
186995,
},
["Distelblattwaldgeist - Drachen fangen"] = {
186996,
},
["Distelblattfang beschwören"] = {
186997,
},
["Horde-Warteschlange für den Schlund von Nashal"] = {
186998,
228560,
},
["Hochleistungsnebelleuchten"] = {
187001,
},
["Abgerichtete Haie"] = {
187002,
},
["Teufelsportal aktivieren"] = {
187003,
190306,
},
["Leerenportal aktivieren"] = {
187006,
190307,
},
["Gesichtsziel"] = {
187007,
433280,
},
["Crowley beschwören"] = {
187008,
187011,
187020,
},
["Beschwörung von Crowley aufrechterhalten"] = {
187009,
},
["Beschwörung von Crowley abbrechen"] = {
187010,
},
["Teufelsportal aktiv"] = {
187012,
},
["Leerenportal aktiv"] = {
187013,
},
["Macht der Natur"] = {
187017,
286510,
},
["Despawn Image"] = {
187024,
},
["Irdene Rache"] = {
187032,
187035,
188160,
410219,
},
["Big Fel Add Summon Projectile"] = {
187033,
},
["Big Fel Add Summon"] = {
187036,
},
["Big Void Add Summon"] = {
187039,
},
["Big Void Add Summon Projectile"] = {
187040,
},
["Leben verschlingen"] = {
187047,
},
["Gewicht der Leere"] = {
187048,
187049,
},
["Mal der Legion"] = {
187050,
187051,
188514,
190399,
},
["Stoff färben"] = {
187055,
187061,
},
["Bernsteingelbes Färbemittel"] = {
187056,
},
["Dye Bunny Visual"] = {
187057,
187063,
},
["Seidengewebtes Kapuzenfutter"] = {
187058,
},
["Seidengewebte Kapuzenaußenhülle"] = {
187059,
},
["Handgefertigte seidengewebte Kapuze"] = {
187060,
},
["Schwefelangereicherter grüner Farbstoff"] = {
187062,
},
["Seidengewebtes Armschienenfutter"] = {
187064,
},
["Seidengewebte Armschienenaußenhülle"] = {
187065,
},
["Meisterliche seidengewebte Armschienen"] = {
187066,
},
["Schwefelstaub aufnehmen"] = {
187067,
},
["Mythic Add Mana Periodic"] = {
187070,
},
["Item - LFR T18 Cloth DPS 2P Bonus"] = {
187075,
},
["Entstellter Geist"] = {
187076,
307785,
},
["Item - LFR T18 Cloth DPS 4P Bonus"] = {
187079,
},
["Teleport: Azsuna"] = {
187087,
},
["TEST Undying Salvation TEST"] = {
187088,
},
["Reinigende Aura"] = {
187089,
239814,
},
["Bladesquall Cosmetics"] = {
187097,
},
["Netherfokus zerstört"] = {
187102,
},
["Citadel Kill Credit via Player"] = {
187104,
},
["Clear Assault Base Tracking Quests"] = {
187109,
},
["Infernal Doombringer Spawn"] = {
187111,
},
["Interaktionen aktualisieren"] = {
187114,
228471,
238589,
239063,
241945,
287223,
319040,
336671,
350386,
448372,
1223915,
1301503,
},
["Alptraumwasserelementar beschwören"] = {
187116,
},
["Kessel reinigen"] = {
187118,
},
["Teleport nach Donnertotem"] = {
187119,
207954,
207955,
},
["Teleport zum Fuß von Donnertotem"] = {
187120,
},
["Urtümliche Energien"] = {
187122,
187123,
187130,
1223479,
1223491,
},
["Totmarschen läutern"] = {
187125,
},
["Barriere errichten"] = {
187128,
},
["Item - LFR T18 Cloth Healer 2P Bonus"] = {
187132,
},
["Item - LFR T18 Leather Caster DPS 2P Bonus"] = {
187133,
},
["Item - LFR T18 Leather Healer 2P Bonus"] = {
187134,
},
["Item - LFR T18 Leather Melee DPS 2P Bonus"] = {
187135,
},
["Item - LFR T18 Leather Tank 2P Bonus"] = {
187136,
},
["Item - LFR T18 Mail Agility 2P Bonus"] = {
187137,
},
["Item - LFR T18 Mail Caster 2P Bonus"] = {
187138,
},
["Item - LFR T18 Mail Healer 2P Bonus"] = {
187139,
},
["Item - LFR T18 Plate Healer 2P Bonus"] = {
187140,
},
["Item - LFR T18 Plate Melee 2P Bonus"] = {
187141,
},
["Item - LFR T18 Plate Tank 2P Bonus"] = {
187142,
},
["Item - LFR T18 Plate Tank 4P Bonus"] = {
187143,
},
["Teuflisches Bollwerk"] = {
187145,
254342,
254356,
456193,
456204,
},
["Foliant der Geheimnisse"] = {
187146,
},
["Teufelswinde"] = {
187147,
193906,
193907,
193908,
193909,
193910,
216681,
},
["Artifact Class Shrine Teleport Storage Aura I"] = {
187149,
},
["Höllenfeuerjuwel"] = {
187150,
187174,
},
["Item - LFR T18 Plate Melee 4P Bonus"] = {
187151,
},
["Unterhaltung: Bürgermeister und Penelope"] = {
187152,
},
["Item - LFR T18 Plate Healer 4P Bonus"] = {
187155,
},
["Little Fel Add Summon"] = {
187156,
},
["Little Fel Add Summon Projectile"] = {
187157,
},
["Item - LFR T18 Mail Healer 4P Bonus"] = {
187158,
},
["Little Void Add Summon"] = {
187161,
},
["Little Void Add Summon Projectile"] = {
187163,
},
["Blutehre"] = {
187175,
187177,
},
["Blood Honor: Heartbeat Ping"] = {
187176,
},
["Blutehre: Erfüllt"] = {
187178,
},
["Blutender Dämon"] = {
187179,
},
["Dämonische Rückkopplung"] = {
187180,
187182,
189203,
},
["Licht von Argus / Anbruch des Lichts"] = {
187184,
},
["Licht von Argus"] = {
187185,
187186,
},
["Licht von Argus: Verblasst"] = {
187187,
},
["Nebel der Totmarschen"] = {
187189,
},
["Hand der Aufopferung"] = {
187190,
},
["Brutales Schlitzen"] = {
187191,
202028,
218613,
236973,
274252,
283720,
292625,
},
["Kill Credit - Cleansing the Fountain"] = {
187192,
},
["Force Cast - \"Cleansing the Fountains\" [WIP]"] = {
187193,
},
["Verkrüppelndes Schlitzen"] = {
187194,
194584,
212755,
277479,
381519,
455865,
},
["Teufelsrückkopplung"] = {
187196,
235051,
},
["Anbruch des Lichts"] = {
187198,
187199,
},
["Anbruch des Lichts: Aufgegangen"] = {
187200,
},
["Summon VFX - Cleansing the Fountain"] = {
187201,
},
["Ergebener Beschützer"] = {
187202,
187215,
},
["Überwältigendes Chaos"] = {
187204,
187209,
},
["Thorims Blitz"] = {
187207,
},
["Devout Protection: Heartbeat Ping"] = {
187211,
},
["Ungeduldiges Gemüt"] = {
187213,
},
["Ergebener Beschützer: Schwurgebunden"] = {
187214,
},
["Ungeduld"] = {
187216,
},
["Summon Nathanos Taxi 1"] = {
187217,
},
["Frostmourne Finale Aura"] = {
187222,
},
["Walhaihäppchen"] = {
187224,
297429,
},
["Violetter Modus"] = {
187225,
},
["Unsichtbares Spielerfahrzeug beschwören"] = {
187227,
187280,
},
["Vom Speer getötet"] = {
187234,
300998,
301170,
304956,
},
["Leitstein"] = {
187235,
187273,
},
["Lodestone Cosmetics"] = {
187236,
187992,
},
["Larry Test Swarm"] = {
187245,
},
["TEST Vision of Death"] = {
187246,
},
["Seelenstärke des Erzmagiers"] = {
187247,
},
["Nethersturm"] = {
187250,
187254,
187255,
188537,
188551,
188558,
188561,
189893,
239969,
240763,
240782,
240784,
240790,
258515,
258583,
260324,
260325,
260326,
260327,
},
["Amethysterweckung"] = {
187251,
},
["Aura der Flamme"] = {
187257,
},
["Explosionsstab"] = {
187258,
},
["Aegwynns Gebot"] = {
187264,
},
["Strahlen des Lichts"] = {
187267,
187268,
251640,
251643,
251644,
252712,
252717,
},
["Felblood Fountain - Impact"] = {
187270,
},
["Wicked Strike Test"] = {
187271,
},
["Astralempfindlichkeit"] = {
187276,
},
["Theryssia beschwören"] = {
187279,
},
["Aegwynns Wut"] = {
187287,
},
["Dreisatz"] = {
187292,
215463,
264354,
264774,
},
["Oakin herbeirufen"] = {
187296,
},
["Jale Flussmähne ist in der Nähe"] = {
187298,
},
["Überall gleichzeitig"] = {
187301,
},
["Reißender Beschuss"] = {
187304,
},
["Knisternde Energie"] = {
187310,
224549,
246224,
321752,
391281,
391282,
1221071,
},
["Arkane Reinigung"] = {
187313,
},
["Macht der Wächter"] = {
187318,
},
["Aegwynns Zorn"] = {
187321,
},
["Get to High Ground - Resolve"] = {
187324,
211009,
},
["Band des Lichts"] = {
187326,
187407,
187428,
},
["Teleport: Höllenfeuerzitadelle"] = {
187328,
},
["Teleport: Tanaandschungel (Allianz)"] = {
187329,
},
["Teleport: Tanaandschungel (Horde)"] = {
187330,
},
["Kabumm"] = {
187331,
187333,
424907,
},
["Geist schocken"] = {
187334,
},
["Aufzehren"] = {
187340,
240594,
240598,
},
["Imaginäre Einäscherung"] = {
187344,
},
["Summon -  Ashildir - Quest Defeat Gatekeeper"] = {
187345,
},
["Mächtige Glevenkombination"] = {
187347,
},
["Macht des Aschenbringers"] = {
187348,
187350,
192716,
192717,
192718,
192719,
192720,
192721,
},
["Geisterschleier"] = {
187349,
1312131,
},
["Distelblatthappen treten"] = {
187351,
},
["Kanonen signalisieren"] = {
187352,
187353,
187354,
},
["Mystisches Abbild"] = {
187356,
187358,
},
["Summon Cannon Bunnies"] = {
187357,
187419,
187476,
},
["Summon - Storm Dragon - \"Defeat the Gatekeeper:Awaken the Gatekeeper\""] = {
187360,
},
["Cannon Bunny Fire"] = {
187361,
187415,
187472,
},
["Cosmetic - Fel Barrier Explosion"] = {
187362,
},
["Visual - Storm Dragon Breath"] = {
187363,
},
["Summon Left Cannon Bunny"] = {
187366,
187416,
187473,
},
["Summon Right Cannon Bunny"] = {
187367,
187417,
187474,
},
["Summon Center Cannon Bunny"] = {
187368,
187418,
187475,
},
["Door Opener Test"] = {
187369,
},
["Kill Credit: Chief Lasa Skyhorn"] = {
187371,
},
["Kill Credit: Chief Ragebull Bloodtotem"] = {
187373,
},
["Kill Credit: Chief Molan Rivermane"] = {
187374,
},
["Leuchtender Sporensegler"] = {
187376,
},
["Odyn's Horn - \"Defeat the Gatekeeper:Awaken the Gatekeeper\""] = {
187378,
},
["Die Invasion beginnt: Quest annehmen"] = {
187379,
},
["Die Invasion beginnt: Zornkrieger beschwören"] = {
187382,
},
["Staubige Sporenschwinge"] = {
187383,
},
["Blutdornjungtier"] = {
187384,
},
["Chaossperrfeuer"] = {
187385,
187394,
187412,
387984,
387985,
387986,
1230298,
},
["Windblut beschwören"] = {
187387,
},
["Gebäude angreifen"] = {
187389,
},
["Erschaffungsportal für Teufelshäscher"] = {
187392,
},
["Fire Bunny Effect"] = {
187397,
},
["Unzerstörbarer Knochen"] = {
187399,
},
["Seelenenergien"] = {
187400,
187402,
188452,
},
["Unterhaltung: Bradenbach - Toter Falke"] = {
187401,
},
["6.2 - Tanaan Invasion - Boat Scene - A - Play Scene Leaving"] = {
187403,
},
["Sichtbestätigung"] = {
187404,
200882,
},
["Dargrul herbeirufen"] = {
187405,
},
["Der Ruf der Eiskronenzitadelle"] = {
187409,
},
["Bulliger Sprung"] = {
187411,
187414,
},
["Begin Tanaan Invasion 2"] = {
187413,
},
["Häschereinschlag"] = {
187420,
187421,
},
["Gespensterschocker"] = {
187422,
},
["Greifenschmelzen"] = {
187423,
187424,
},
["Gemenge"] = {
187425,
},
["Verderbte Kraft"] = {
187427,
},
["Horn von Hrydshal"] = {
187429,
},
["Item - LFR T18 Cloth Healer 4P Bonus"] = {
187430,
},
["Distelblattwoge"] = {
187432,
},
["Item - LFR T18 Leather Caster DPS 4P Bonus"] = {
187435,
},
["Teufelschaos"] = {
187436,
},
["Aura von 'Alptraumbombe werfen'"] = {
187437,
},
["Umkehrzauber von 'Nyandra beschwören'"] = {
187438,
},
["Abbild von Aegwynn"] = {
187443,
},
["Artefaktmacht eingesetzt"] = {
187446,
187447,
191787,
191790,
},
["Schädel des irren Häuptlings"] = {
187451,
},
["Echos von Aegwynn"] = {
187452,
},
["Übermächtige Verdammnis"] = {
187466,
187471,
},
["Drago Schwarzstein herbeirufen"] = {
187467,
},
["Scharfrichterportal"] = {
187478,
},
["6.2 - Tanaan Invasion - Boat Scene - H - Play Scene"] = {
187479,
},
["Seelenportal"] = {
187480,
241646,
},
["Seele verlieren"] = {
187481,
},
["Pilz treten"] = {
187487,
},
["Sporenbedeckt"] = {
187488,
248517,
},
["Kraftvolle Lederpolitur"] = {
187489,
},
["Kraftvolle stahlgeschmiedete Essenz"] = {
187490,
},
["Kraftvolle Echtstahlessenz"] = {
187491,
},
["Kraftvolle Hexenzwirnessenz"] = {
187492,
},
["Kraftvoller Taladitverstärker"] = {
187493,
},
["Kraftvoller Waffenkristall"] = {
187494,
},
["Kraftvolles verzaubertes Tarot"] = {
187495,
},
["Verbesserte Mündungsvertrichterung"] = {
187496,
},
["Bidirektionalverpuffungsreduktionator"] = {
187497,
},
["Überspringende Ladung"] = {
187510,
},
["EP"] = {
187511,
187512,
},
["Wilde Lederpolitur"] = {
187513,
},
["Wilde stahlgeschmiedete Essenz"] = {
187514,
},
["Wilde Echtstahlessenz"] = {
187515,
},
["Wilde Hexenzwirnessenz"] = {
187516,
},
["Wilder Taladitverstärker"] = {
187517,
},
["Wilder Waffenkristall"] = {
187518,
},
["Wildes verzaubertes Tarot"] = {
187519,
},
["Taladitschlagbolzen"] = {
187520,
},
["Infrablaublockerlinsen"] = {
187521,
},
["Entdeckung"] = {
187531,
256799,
256800,
317965,
317966,
317967,
317968,
317969,
317970,
317973,
317974,
317975,
318013,
318014,
318039,
318040,
319244,
319246,
319247,
},
["Verderbter Nestwächter"] = {
187532,
},
["Fahrzeug und Reiter teilen Gesundheit"] = {
187533,
},
["6.2 Pet Battles - Pet Supplies (Fel-Touched)"] = {
187534,
},
["Eichhörnchengestalt"] = {
187540,
},
["Mechanische Eichhörnchengestalt"] = {
187542,
},
["Sprengladungen platzieren"] = {
187547,
},
["Nächstes Ziel"] = {
187549,
187739,
188013,
188014,
},
["Lilablassblaues Kalb"] = {
187555,
},
["Unbeugsam"] = {
187556,
324725,
324728,
324734,
335303,
457529,
},
["Black Hole Beam Visual"] = {
187557,
},
["Alptraumstoß"] = {
187565,
203147,
203151,
203153,
213162,
214711,
277588,
},
["Stabilisieren"] = {
187566,
187568,
187569,
187570,
187571,
187572,
187573,
187574,
187575,
187576,
187577,
187578,
187579,
187580,
187581,
187582,
187583,
187584,
188595,
188596,
188597,
188598,
188599,
188601,
188602,
188603,
188604,
211155,
211696,
215146,
215147,
221990,
233342,
247414,
284298,
284739,
284742,
284975,
360173,
408960,
435393,
1217320,
1219667,
1234024,
1264339,
1264425,
1264462,
1264463,
1264464,
},
["Teufelsberührter Kampfübungsstein"] = {
187567,
},
["Aura von 'Probe nehmen'"] = {
187597,
187662,
},
["Item - LFR T18 Leather Healer 4P Bonus"] = {
187604,
},
["Maalus"] = {
187605,
187615,
187620,
187623,
187626,
187806,
},
["Nithramus"] = {
187607,
187611,
187616,
187625,
},
["Thorasus"] = {
187608,
187614,
187619,
187624,
},
["Sanctus"] = {
187609,
187613,
187617,
187720,
187808,
},
["Etheralus"] = {
187610,
187612,
187618,
187805,
187807,
},
["Das Totemspiel"] = {
187627,
},
["Totemischer Einfluss"] = {
187628,
},
["Teufelsfeuermaul"] = {
187631,
},
["Explosive Verdammnis"] = {
187632,
},
["Makelloser kritischer Taladit"] = {
187634,
187750,
},
["Makelloser Tempotaladit"] = {
187635,
187637,
187754,
187756,
},
["Makelloser Meisterschaftstaladit"] = {
187636,
187755,
},
["Makelloser Vielseitigkeitstaladit"] = {
187639,
},
["Makelloser Ausdauertaladit"] = {
187640,
187757,
},
["Illusion erzeugen"] = {
187643,
187644,
187669,
187670,
187672,
187674,
},
["Aderlasssprung"] = {
187645,
187647,
},
["Teufelsheilung"] = {
187649,
},
["Teufelslohenspalten"] = {
187653,
},
["Teufelsklinge entzünden"] = {
187656,
187661,
233563,
},
["Bomb Collected Credit"] = {
187657,
},
["Mächtige explosive Rune"] = {
187658,
},
["Apexis Crystal Credit"] = {
187666,
},
["Feuerfokus"] = {
187673,
},
["Die perfekte Blüte"] = {
187676,
},
["Aegwynns Aszendenz"] = {
187677,
187680,
210847,
},
["Juwelenschleiferkonstrukt beschwören"] = {
187679,
},
["Teufelsflammenkiste"] = {
187682,
187683,
187692,
187721,
187722,
},
["Sylvanas Talk 01"] = {
187684,
},
["Selbstattrappe"] = {
187686,
277226,
},
["Item - LFR T18 Mail Agility 4P Bonus"] = {
187688,
},
["Rune gelöscht"] = {
187693,
},
["Unkontrollierte Strahlung"] = {
187694,
},
["Unkontrollierte Macht"] = {
187701,
317727,
},
["Entstellte Reflexion"] = {
187702,
187703,
187709,
187711,
},
["Maulkorb"] = {
187707,
282220,
},
["NLC Fight Pacing Tester"] = {
187712,
},
["Fluch der Harpyien"] = {
187713,
},
["Fiebriger Durst"] = {
187715,
},
["DH_Template_WeaponAndGlobal"] = {
187723,
},
["Verlocken"] = {
187726,
},
["Valkyra beschwören"] = {
187735,
},
["Sylvanas Talk 02"] = {
187736,
},
["Eyir binden"] = {
187740,
},
["Chaotische Flamme"] = {
187741,
187773,
},
["Dunkle Val'kyr beschwören"] = {
187746,
187747,
},
["Kohlenbecken des Erwachens"] = {
187748,
187759,
187761,
},
["Trash Event Visual"] = {
187752,
},
["Trash Event Stalker Grow"] = {
187758,
},
["Umgestoßen"] = {
187762,
},
["Shadow Channeling 2"] = {
187764,
},
["Kerze fallen lassen"] = {
187765,
},
["Alptraumhafte Visionen"] = {
187767,
218533,
218534,
218543,
218546,
},
["Vrykulgeist beschwören"] = {
187771,
},
["I am a Thunderlord Spear"] = {
187772,
},
["A Hunter at Heart: Quest Complete"] = {
187774,
},
["Folterrakete"] = {
187775,
},
["Wiedererwachen"] = {
187777,
212051,
274813,
274814,
},
["Item - LFR T18 Mail Caster 4P Bonus"] = {
187778,
},
["_JKL Guardian Death Bug"] = {
187779,
},
["Überzeugung der Aspiranten"] = {
187780,
},
["Summon Spear Vehicle"] = {
187781,
},
["Cancel Aura - Area Trigger Cosmetics"] = {
187784,
},
["Kurenai gegenüber neutral"] = {
187786,
},
["Garnison: Werft - Stufe 2"] = {
187787,
},
["Garnison: Werft - Stufe 3"] = {
187788,
},
["Frostfeuernova"] = {
187789,
},
["Gefängnisstrahl"] = {
187790,
187796,
},
["Katapulte auftauen"] = {
187794,
},
["Event - Start Amulet Fight"] = {
187795,
},
["Event - End Amulet Fight"] = {
187799,
},
["Sprung zum Schutzszenario"] = {
187803,
191216,
},
["Chosen Visual"] = {
187804,
},
["Tobender Ansturm"] = {
187814,
187815,
},
["Kettenkordel aufrollen"] = {
187817,
},
["Kette festziehen"] = {
187818,
},
["Mondbrunnenkrug zerbrechen"] = {
187820,
},
["Scene: Demon Scout at Tomb"] = {
187822,
187823,
},
["Ashildirs Segen"] = {
187826,
},
["Ashildir beschwören"] = {
187829,
187830,
187831,
187832,
187858,
192298,
192470,
},
["Xhul'horac Spawn Visual"] = {
187836,
},
["Summon Nathanos Taxi 2"] = {
187838,
},
["Summon Levitate Bunny"] = {
187860,
192666,
192667,
228702,
},
["Shared Fate - Clear Auras"] = {
187861,
},
["Item - LFR T18 Leather Tank 4P Bonus"] = {
187862,
},
["Item - LFR T18 Leather Melee DPS 4P Bonus"] = {
187863,
},
["Item - Death Knight T18 Unholy 2P Bonus"] = {
187865,
},
["Item - Death Knight T18 Unholy 4P Bonus"] = {
187866,
},
["Summon Nathanos Taxi 3"] = {
187867,
},
["Item - Death Knight T18 Frost 2P Bonus"] = {
187868,
},
["Taxi Path Cosmetics"] = {
187869,
},
["Item - Death Knight T18 Frost 4P Bonus"] = {
187870,
},
["Item - Death Knight T18 Blood 2P Bonus"] = {
187872,
},
["Item - Death Knight T18 Blood 4P Bonus"] = {
187873,
},
["Tobende Blitze"] = {
187874,
187878,
193730,
195592,
217856,
333964,
420301,
451456,
1252415,
1252433,
},
["Item - Druid T18 Balance 2P Bonus"] = {
187875,
},
["Item - Druid T18 Balance 4P Bonus"] = {
187877,
},
["Leerenblick"] = {
187879,
310332,
310333,
310390,
310393,
310396,
310404,
310406,
310540,
1223666,
1223667,
1223671,
1223715,
1241929,
},
["Shadow Beam Cosmetic 2"] = {
187882,
},
["Schillernder Blitz"] = {
187892,
432989,
},
["Kaltes Erwachen"] = {
187894,
201142,
},
["Katastrophaler Zusammenbruch"] = {
187896,
187897,
337336,
337337,
},
["Schillernde Rute"] = {
187935,
188095,
},
["Machtinfusion"] = {
187958,
189305,
189306,
189307,
189308,
189309,
189310,
189311,
189312,
189313,
189314,
189315,
189316,
189317,
189318,
189319,
189320,
189321,
189322,
189323,
189324,
359794,
359797,
365722,
},
["Vault Phase Prereq"] = {
187962,
},
["Cosmetic Shoot"] = {
187966,
},
["Wahnsinnige Monstrosität"] = {
187970,
187981,
},
["Kill Credit: Spiritwalker Ebonhorn"] = {
187971,
},
["Schillernd"] = {
187973,
187982,
},
["Schillernde Rute - Punktestand"] = {
187974,
},
["Ready to Forge Credit"] = {
187977,
},
["Seek the Fragments - Abandon Cleanup"] = {
187978,
},
["Schillernde Rute - Größe"] = {
187980,
},
["Geladener Leitstein"] = {
187985,
187987,
187988,
280633,
280634,
404669,
},
["Zerstörerportal"] = {
187993,
},
["Kerze zerstören"] = {
188001,
},
["Brutaler Schrei"] = {
188004,
188012,
},
["Alptraumkerzenaura"] = {
188005,
},
["Summon Nathanos Taxi 4"] = {
188007,
},
["Feuerball des Runenwächters"] = {
188009,
},
["Uralter Heiltrank"] = {
188016,
188297,
188299,
188300,
},
["Uralter Manatrank"] = {
188017,
188301,
188302,
188303,
},
["Uralter Verjüngungstrank"] = {
188018,
188304,
188305,
188306,
},
["Destillat aus roher Magie"] = {
188019,
188151,
188152,
188153,
188155,
188178,
188227,
188307,
188308,
188309,
188854,
188856,
},
["Sylvanelixier"] = {
188020,
188310,
188311,
188312,
},
["Lawinenelixier"] = {
188021,
188313,
188314,
188315,
188414,
188416,
},
["Icecrown - Mograine Ping"] = {
188022,
},
["Himmelslauftrank"] = {
188024,
188319,
188320,
188321,
},
["Cosmetic - Demon Cart"] = {
188025,
},
["Infernaler Alchemistenstein"] = {
188026,
188322,
188323,
188324,
237235,
},
["Trank der tödlichen Anmut"] = {
188027,
188325,
188326,
188327,
208646,
208653,
},
["Trank des Alten Krieges"] = {
188028,
188328,
188329,
188330,
233150,
},
["Unbeugsamer Trank"] = {
188029,
188331,
188332,
188333,
},
["Leywirbeltrank"] = {
188030,
188334,
188335,
188336,
},
["Fläschchen des geflüsterten Pakts"] = {
188031,
188337,
188338,
188339,
},
["Cosmetic Dressing - Havi"] = {
188032,
},
["Fläschchen des Siebten Dämons"] = {
188033,
188340,
188341,
188342,
},
["Fläschchen der zahllosen Armeen"] = {
188034,
188343,
188344,
188345,
},
["Fläschchen der zehntausend Narben"] = {
188035,
188346,
188347,
188348,
},
["Geisterkessel"] = {
188036,
188115,
188349,
188350,
188351,
},
["Taldath beschwören"] = {
188037,
189977,
},
["Eitriger Krug"] = {
188039,
188040,
223799,
},
["Tiefenlichtsegen"] = {
188042,
188051,
201948,
},
["Von Mondwasser durchtränkt"] = {
188044,
},
["Feengeschoss"] = {
188046,
},
["Drachen ausschalten"] = {
188047,
},
["Demon Interrogation: Master Aura"] = {
188049,
},
["Summon Spikes Scene"] = {
188050,
},
["Send Trial Start Event"] = {
188052,
},
["Generic Quest Zone-Specific 23 Invisibility"] = {
188055,
},
["Brennende Peitsche"] = {
188059,
188060,
188076,
188100,
189981,
190006,
190007,
190013,
190301,
},
["'Chaossturm' erlaubt"] = {
188062,
},
["Prüfung abschließen"] = {
188064,
},
["Von Mondwasser durchnässt"] = {
188066,
},
["Die Waffen ergreifen"] = {
188067,
188068,
188074,
},
["Orb of Destruction Visual"] = {
188069,
},
["Teufelszerstörung"] = {
188072,
204452,
204453,
204876,
204878,
220501,
},
["Dimensionaler Ausbruch"] = {
188073,
},
["Mark sammeln"] = {
188077,
},
["Packende Hand"] = {
188078,
188082,
188088,
229022,
229023,
236751,
},
["Feenmondschwinge"] = {
188083,
},
["Zurückgelassener Hai"] = {
188084,
188094,
188096,
},
["Höllenweben"] = {
188085,
188087,
},
["Feensegen"] = {
188086,
313053,
},
["Tödliche Anmut"] = {
188091,
},
["Mächtiger Teufelsschlag"] = {
188092,
418464,
},
["Schildsprungeinschlag"] = {
188093,
},
["Schildsprung"] = {
188097,
188098,
},
["Tödliche Wunden"] = {
188099,
287672,
1261062,
},
["Erschaffen - Naturexplosion"] = {
188102,
},
["Begrenzte Explosion"] = {
188104,
188106,
},
["Cosmetic - Wyrmtongue Pack Visual"] = {
188107,
},
["Unheilige Schmiede"] = {
188108,
},
["Dimensionale Abweichung"] = {
188109,
},
["Friedhof von Haus Rabenkrone"] = {
188110,
},
["Send Demon Boss Spawn Shout Event"] = {
188111,
},
["Geisterfläschchen"] = {
188116,
},
["Tyrande Wisperwind"] = {
188117,
},
["Dämonenverhör: Ergebnis 1"] = {
188118,
},
["Dämonenverhör: Ergebnis 2"] = {
188119,
},
["Dämonenverhör: Ergebnis 3"] = {
188120,
},
["End Scene"] = {
188121,
239198,
239200,
239497,
239498,
239499,
240181,
},
["Dämonenverhör: Ergebnis 4"] = {
188122,
},
["Bauen"] = {
188126,
188127,
188128,
188129,
188130,
188131,
188132,
188133,
188134,
188135,
188136,
188137,
188138,
188139,
188140,
188141,
188142,
188143,
188145,
188146,
189327,
189328,
189329,
189330,
189331,
189332,
189333,
189334,
189335,
189336,
189337,
189338,
189339,
189340,
189341,
189342,
189343,
189344,
189345,
189346,
189347,
189348,
189349,
189350,
189351,
189352,
189353,
189354,
189355,
189356,
189365,
189366,
189367,
189368,
189369,
189370,
189371,
189372,
189373,
189374,
189376,
189377,
189378,
189379,
189380,
189381,
189382,
189383,
189384,
189385,
189388,
189390,
189391,
189392,
189393,
189394,
189395,
189396,
189397,
189398,
189399,
189400,
189401,
189402,
189403,
189404,
189405,
189406,
189407,
189408,
189409,
189410,
189411,
189412,
189413,
189414,
189415,
189416,
189417,
189418,
190713,
191189,
191190,
191191,
191942,
191981,
387946,
387959,
387961,
388000,
388001,
388002,
410293,
1271420,
1272118,
1272129,
1272131,
1272135,
1285756,
1293012,
},
["Flammen der Gefallenen"] = {
188154,
188161,
188167,
188170,
188171,
},
["Brennende Peitsche abgeblockt"] = {
188157,
},
["Maultiertritt"] = {
188165,
188166,
},
["Plötzlicher Funken"] = {
188168,
},
["Klingensplitter"] = {
188169,
188207,
197920,
209718,
},
["Persönliches Rampenlicht"] = {
188172,
188175,
},
["Bleeding Dreadlord Interact"] = {
188174,
},
["Willen dominieren"] = {
188177,
},
["Sturmgewitterleiste"] = {
188179,
},
["Sylvanas Talk 03"] = {
188184,
},
["Verringerung der Sturmgewittersteuerung"] = {
188186,
},
["Verringerung der Sturmgewittermacht"] = {
188187,
},
["Erhöhung der Sturmgewittermacht"] = {
188188,
},
["Item - Hunter T18 Marksmanship 2P Bonus"] = {
188190,
},
["Item - Hunter T18 Marksmanship 4P Bonus"] = {
188191,
},
["Hinweis 3"] = {
188193,
},
["Höhlenpilzstuhl"] = {
188194,
},
["Clue 3: Kill Credit"] = {
188195,
},
["Collision Area Trigger"] = {
188197,
200116,
200126,
},
["Item - Hunter T18 Survival 2P Bonus"] = {
188198,
},
["Item - Hunter T18 Survival 4P Bonus"] = {
188199,
},
["Item - Hunter T18 Beast Mastery 2P Bonus"] = {
188200,
},
["Item - Hunter T18 Beast Mastery 4P Bonus"] = {
188201,
},
["Security Panel Credit"] = {
188203,
},
["Gesammeltes Mark"] = {
188209,
},
["Teuflische Kauterisierung"] = {
188213,
},
["Sturmschock"] = {
188214,
260008,
381530,
396206,
1246210,
1262602,
1278253,
},
["Jaina Prachtmeer"] = {
188217,
283992,
},
["Markwurf"] = {
188218,
188219,
},
["Explosive Kiste werfen"] = {
188221,
},
["_JKL Mushroom Test"] = {
188222,
},
["Explosive Kiste - Einschlag"] = {
188223,
},
["Teufelslavastrahl"] = {
188225,
205118,
},
["Ein klitzekleiner Wikingerhelm"] = {
188226,
},
["Eisenbarts Hut"] = {
188228,
},
["Ein klitzekleiner Ninjamantel"] = {
188230,
},
["Teufelsrückstände"] = {
188231,
221676,
221680,
1214079,
},
["Schwert der Wahrheit"] = {
188232,
188233,
188377,
},
["Subtiler Scheinwerfer"] = {
188234,
},
["Mod Scale 125%"] = {
188236,
},
["Teufelsstrahlkanalisierung"] = {
188237,
},
["Ein klitzekleiner Plattenhelm"] = {
188239,
},
["Ein klitzekleiner Piratenhut"] = {
188241,
},
["Launch The Warglaives of Kil'Jaeden Scenario"] = {
188242,
},
["Diablojubel"] = {
188243,
},
["Höllenfeuerzerstörung"] = {
188248,
},
["Anhänger: Altruis der Leidende"] = {
188249,
},
["Munitionsreserven"] = {
188250,
},
["Automatischer Himmelsscanner"] = {
188251,
},
["Heizkessel"] = {
188252,
192039,
},
["Zusätzliche Kojen"] = {
188253,
},
["Teufelsrauchwerfer"] = {
188254,
},
["Nahrungsvorrat"] = {
188255,
},
["Geisterhaftes Fernglas"] = {
188256,
},
["Interner Gyrostabilisator"] = {
188257,
},
["Nitrotanks"] = {
188259,
},
["Q43-Radaumacherminen"] = {
188260,
},
["Raubeinige Besatzung"] = {
188261,
},
["Schallverstärkerfeld"] = {
188262,
},
["Echteisenruder"] = {
188263,
},
["Tuskarrfischernetz"] = {
188264,
},
["Unsinkbar"] = {
188265,
},
["Wrackbergungsmodul"] = {
188266,
},
["Stürmischer Schlag"] = {
188269,
396330,
},
["Bitteres Kreischen"] = {
188270,
},
["Auf Dämonenrangari Anaara anzuwenden, damit sie nicht wieder in den Verstohlenheitsmodus geht"] = {
188274,
},
["Spektraler Schuss"] = {
188279,
},
["Sylvanas Windläufer"] = {
188280,
},
["Priesterinnenheilung"] = {
188285,
1307233,
},
["Prinz Arthas Menethil"] = {
188289,
},
["Astrales Zustoßen"] = {
188291,
},
["Verstärkte Feuerbombe"] = {
188293,
188294,
},
["Totmarschenspeier"] = {
188295,
},
["Windblut herbeirufen"] = {
188296,
},
["Skaggldrynk"] = {
188316,
188317,
188318,
},
["Rottholzstrahl"] = {
188354,
},
["[UNUSED]Dark Revelations: Summon Stellagosa Ride"] = {
188357,
},
["Ziel der teuflischen Kauterisierung"] = {
188359,
},
["Schattenaura"] = {
188360,
351470,
363191,
363228,
},
["Create Shipment - Shipyard - Transport - Both - Tutorial"] = {
188361,
},
["Pssssssst..."] = {
188363,
},
["Schlickfalle"] = {
188364,
188367,
188373,
188376,
},
["Schattenfeuer"] = {
188366,
},
["Sturmgewitter"] = {
188369,
192234,
199920,
199948,
200198,
210770,
210774,
210822,
210838,
272331,
274435,
274437,
274438,
386024,
386025,
418784,
452201,
454009,
454015,
466921,
466931,
466940,
466947,
466950,
1223147,
1241106,
},
["Sturmgewitteraufladung"] = {
188372,
},
["Durotan spricht"] = {
188374,
},
["Erhöhung der Sturmgewittersteuerung"] = {
188379,
},
["Aura der Wahrheit"] = {
188381,
},
["Maladaar spricht"] = {
188382,
},
["Teich der Wahrheit"] = {
188383,
},
["Altruis den Leidenden beschwören"] = {
188388,
188415,
222927,
},
["Nethrandamus beschwören"] = {
188392,
188420,
188459,
188525,
188707,
188717,
188824,
},
["Irrer Tobsuchtsanfall"] = {
188394,
188396,
188399,
},
["Teufelsflammenlagerfeuer"] = {
188401,
188409,
},
["Szenario \"Die Klingen des gefallenen Prinzen\" starten"] = {
188406,
},
["Schildmaid verspotten"] = {
188407,
},
["Hologramm von Rabenkrone beschwören"] = {
188412,
},
["Auf Sturmfluggreif aufsitzen"] = {
188417,
},
["Altruis beschwören"] = {
188418,
188419,
188458,
188460,
188472,
188522,
188710,
188825,
222350,
},
["Brustschutz des Höllenfeuers"] = {
188421,
},
["Handschuhe des Höllenfeuers"] = {
188422,
},
["Helm des Höllenfeuers"] = {
188423,
},
["Beinkleider des Höllenfeuers"] = {
188425,
},
["Schultern des Höllenfeuers"] = {
188426,
},
["Insigne des Höllenfeuers"] = {
188427,
},
["Adler freilassen"] = {
188432,
},
["Schattenvortexloch"] = {
188433,
},
["Gefangener Adler"] = {
188434,
},
["Allari the Souleater: Scythe of Souls Beam"] = {
188437,
},
["Realitätsschwankung"] = {
188441,
},
["Mit Gewehr trinken"] = {
188442,
},
["Riesige Zange"] = {
188446,
},
["Karpfen treten"] = {
188447,
196798,
296563,
},
["Lodernde Teufelsberührung"] = {
188448,
188450,
},
["Infernoschlag"] = {
188449,
202661,
215354,
394426,
438447,
},
["Netherkontrolle"] = {
188451,
},
["Flatternde Ablenkung"] = {
188453,
275769,
340674,
},
["Der 11. Geburtstag von WoW"] = {
188454,
},
["Fragmenttod"] = {
188457,
},
["Gefangenen 3 befreien"] = {
188463,
},
["Kreatur: Epische Fluggestalt (NE)"] = {
188464,
},
["Käferspray"] = {
188465,
188466,
190419,
190420,
204484,
},
["Macht des Blutmonds"] = {
188467,
},
["Nether Control Ping"] = {
188468,
},
["Dornensturm"] = {
188470,
188471,
},
["Play Client-Side Scene: 7.0 Camera Test"] = {
188473,
189230,
},
["Teufelsinfektion"] = {
188479,
188482,
188483,
},
["Gegnerische Larven beschwören"] = {
188481,
188487,
190421,
},
["Teufelskrankheit"] = {
188484,
},
["Teufelskanalisierung"] = {
188485,
195898,
196368,
213626,
214820,
215282,
228243,
229992,
230001,
230860,
232325,
232501,
233324,
233436,
233446,
234145,
234149,
234798,
234859,
236484,
237587,
237692,
237706,
237888,
240638,
241024,
242061,
242679,
243513,
244481,
245270,
245915,
247596,
248541,
249157,
249172,
249179,
251154,
253390,
255246,
418037,
468600,
},
["Schwere Teufelsexplosion"] = {
188488,
},
["Furorgesang"] = {
188489,
188491,
389275,
389276,
},
["Stinkendes Maul"] = {
188492,
188493,
188494,
205549,
205609,
215404,
215405,
},
["Summon Invasion Bat Taxi"] = {
188497,
188540,
},
["Geistersicht"] = {
188501,
199461,
199490,
202688,
215725,
220239,
220243,
233028,
243544,
320379,
1251417,
1251707,
1268900,
},
["Allari beschwören"] = {
188502,
188518,
188688,
188689,
188708,
188814,
189978,
189979,
189980,
},
["Teufelseber"] = {
188507,
},
["Aura von 'Jarod beschwören' bannen"] = {
188509,
232600,
},
["Graggra haut drauf"] = {
188510,
188511,
188516,
},
["Explosive Seuche"] = {
188515,
188574,
},
["Dämonenschleim"] = {
188517,
188520,
},
["Eiskalter Blick"] = {
188519,
263626,
},
["Totem des Erdbebens - Passiv"] = {
188524,
},
["Illidari beschwören"] = {
188527,
188528,
188529,
188690,
188691,
224838,
},
["Kick Carp Kill Credit"] = {
188532,
296564,
},
["Hexing Harpies: Hexbag Explosion"] = {
188535,
},
["Treffen mit der Königin: Ritual abgeschlossen"] = {
188539,
},
["NPC Smasher"] = {
188549,
},
["Cosmetic - Fel Fire Channel Omni [Allow While Invisible]"] = {
188553,
},
["Beschwörer der Eredar: Omni-Teufelskanalisierung"] = {
188560,
},
["Seelengefängnis"] = {
188567,
188568,
188573,
188609,
188873,
193125,
193166,
194414,
194426,
200063,
241207,
241208,
304276,
304279,
307845,
307846,
324457,
324458,
327651,
},
["Black Rook Micro Boss Health Dummy 01"] = {
188569,
},
["Kentern!"] = {
188570,
},
["Black Rook Micro Boss Fight Dummy"] = {
188572,
},
["NPC Threat Passive Effect"] = {
188581,
},
["NPC Threat Passive"] = {
188582,
},
["Jale Flussmähne beschwören"] = {
188583,
},
["Kohlhaut"] = {
188587,
},
["Feuerelementar"] = {
188592,
198067,
263819,
},
["Mannoroths Spitze - Blitz"] = {
188611,
},
["Zielschutz"] = {
188617,
},
["Geburt der Alptraumsicht"] = {
188620,
},
["Vengeance Cosmetic"] = {
188621,
},
["Die Wildnis verderben"] = {
188622,
},
["Velhari Cosmetic"] = {
188623,
},
["Schweres Schlitzen"] = {
188625,
189869,
257287,
257288,
257289,
257292,
279760,
279761,
279762,
279763,
1213140,
1213141,
},
["Black Rook Micro Boss Fight Conversation 02"] = {
188628,
},
["Black Rook Micro Boss Fight Conversation 03"] = {
188631,
},
["Schildtraining der Vrykul"] = {
188635,
},
["Knochen zertrümmern"] = {
188639,
},
["Stärke des Aspekts der Erde"] = {
188647,
},
["Totem des Sturms - Feuersog"] = {
188650,
188653,
},
["Grollende Stimme"] = {
188651,
},
["Fixate Periodic"] = {
188654,
},
["Maiev finden"] = {
188657,
188684,
},
["Before We're Overrun: Brood Queen Tyranna's Teleport"] = {
188658,
},
["Anhängerin: Allari die Seelenfresserin"] = {
188659,
},
["6.2 - Tanaan Invasion - Boat Scene - Taxi"] = {
188661,
},
["Ewiger Hunger"] = {
188666,
203462,
208985,
216758,
270212,
270361,
337381,
1268903,
},
["Quälender Prankenhieb"] = {
188671,
205595,
224649,
},
["Reflektierender Beschlag"] = {
188672,
203234,
},
["Alptraumqual"] = {
188673,
189958,
189960,
189966,
189967,
189975,
226227,
},
["Wildwasser"] = {
188674,
462587,
},
["Elementares Destillat"] = {
188676,
},
["Generic - 1s Fade In"] = {
188678,
},
["Unaufhaltsame Zähigkeit"] = {
188692,
},
["Apokalyptische Teufelsexplosion"] = {
188693,
188703,
190651,
},
["Augen auf das Ziel: Seele des Vernichters der Verdammniswachen"] = {
188695,
},
["Fledermausmoschus"] = {
188696,
},
["Tödliche Schatten"] = {
188700,
340092,
341202,
350964,
},
["Schwimmendes Taurentragetuch"] = {
188702,
},
["Kräuterbeschützer von Tanaan beschwören"] = {
188705,
},
["Forcecast Summon Tanaan Herb Protector"] = {
188706,
},
["Shadow Channeling 2 Large"] = {
188711,
},
["6.2 - Tanaan Invasion - Boat Scene - A - Play Scene Arriving"] = {
188712,
},
["Leibwache von Rußschmied & Co."] = {
188713,
188716,
},
["Addie beschwören"] = {
188720,
194936,
194964,
194977,
},
["Addie ist in der Nähe"] = {
188723,
194937,
194963,
194978,
},
["Karpfen"] = {
188729,
188740,
281597,
304618,
},
["Rasende Raketen"] = {
188732,
188733,
460587,
},
["Mecharüstung"] = {
188739,
},
["Schätze des Hochbergs"] = {
188741,
},
["Carp Dummy Aura"] = {
188742,
},
["Test Black Out Screen"] = {
188743,
},
["Kosmetisch - Gebäudeexplosion"] = {
188744,
216994,
},
["Verrückte Bomben"] = {
188747,
188765,
},
["Carp Area Check"] = {
188748,
262756,
},
["Cosmetic - Citadel Explosion Missiles"] = {
188751,
},
["Destillierte Essenz von Zanzil"] = {
188755,
188756,
},
["Kosmetisch - Gebäudeexplosionsnova"] = {
188760,
},
["Blut geleckt"] = {
188767,
},
["Sturmblitzschlag"] = {
188768,
278977,
278978,
},
["Kerzennehmer"] = {
188769,
},
["Tanaanbonus"] = {
188772,
},
["Versenkte Lob-omb"] = {
188773,
188777,
},
["Macht der Vrykul"] = {
188778,
188783,
189041,
189046,
},
["Eyir Visual Effect"] = {
188780,
},
["P4 Skybox"] = {
188781,
},
["Gargoyleverfolger beschwören"] = {
188785,
188786,
},
["Aufheben"] = {
188791,
206182,
206183,
214697,
215338,
256492,
258992,
262767,
262820,
262823,
265610,
272612,
284559,
284565,
284682,
284683,
284766,
284767,
285494,
285503,
285600,
286685,
286686,
286751,
286752,
286767,
286768,
289021,
303470,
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
323328,
338268,
342833,
343139,
346732,
348492,
348493,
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
1217707,
1217820,
1231621,
1240806,
1241211,
1242639,
1243820,
1253756,
1286986,
1290975,
1299250,
1302186,
},
["Nachtschattenmarkierungen beenden"] = {
188797,
188798,
},
["Alchemie erzwingen"] = {
188799,
},
["Wilde Transmutation"] = {
188800,
188801,
188802,
224505,
224506,
},
["Syndrelles Sicht"] = {
188817,
},
["Schattenfesseln"] = {
188818,
237584,
253625,
},
["Jägerbegleiter beschwören"] = {
188819,
189436,
193916,
},
["[TEMP]Inferno Peak: Fel Lava Pillar Cosmetic"] = {
188827,
},
["Schatzsuche"] = {
188830,
188843,
188844,
363925,
370090,
370304,
370306,
},
["Sadism [PH Effects]"] = {
188831,
},
["Raubtiergebrüll"] = {
188833,
},
["Megalomania [PH Effects]"] = {
188835,
},
["Nebenwirkungen des Pilzbräus"] = {
188840,
},
["Gegenstand aufwerten"] = {
188845,
189832,
189833,
},
["Masochism [PH Effects]"] = {
188846,
188848,
},
["Blood Splatter Spawn"] = {
188847,
},
["Panic [PH Effects, PH Icon]"] = {
188849,
},
["Grauenhaftes Heulen"] = {
188851,
},
["Dämonenrausch"] = {
188857,
},
["Neltharions Hort"] = {
188860,
219727,
},
["Portal zur Welt der Legion"] = {
188861,
},
["6.2 - Tanaan Invasion - Boat Scene - H - Play Scene Leaving"] = {
188862,
},
["Geisterhafte Aura"] = {
188874,
227526,
230196,
236752,
1286911,
},
["Summon Theryssia: AI Cast"] = {
188877,
},
["Gierigen Seelenpirscher beschwören"] = {
188890,
188891,
},
["Blasterblitz"] = {
188892,
},
["Mechapiep beschwören"] = {
188897,
},
["Legion Ship Cosmetic"] = {
188899,
213496,
217825,
235782,
},
["Teufelsartillerie"] = {
188901,
188902,
192942,
192946,
192964,
207540,
207541,
212437,
223951,
225717,
225718,
228701,
232425,
232435,
233944,
233945,
241973,
},
["Umrüstung"] = {
188903,
},
["Köder für Dämonenschlundfrenzys"] = {
188904,
},
["Critter Kill Credit"] = {
188906,
},
["Erntebehüter beschwören"] = {
188910,
188916,
188917,
},
["Himmelshornfeuer"] = {
188911,
188914,
},
["Syndrelles Sicht entfernen"] = {
188915,
},
["Teleport zur Teufelsseelenbastion"] = {
188922,
210920,
},
["Feuerbrandbiss"] = {
188924,
},
["Folterblitz"] = {
188927,
},
["Kesselkatalysator"] = {
188932,
188956,
188990,
188991,
188994,
189007,
},
["CastSpellAnimTest - ShaSpellPrecastBoth - ShaSpellCastBothFront"] = {
188935,
},
["Flüchtiger Leerenschritt"] = {
188939,
224179,
},
["Cosmetic - Falling Green Motes"] = {
188940,
},
["Chaosbombe"] = {
188944,
188945,
189054,
189119,
189120,
189122,
189642,
189643,
189644,
189702,
189703,
189704,
189712,
189716,
189719,
190205,
190234,
190263,
200819,
200820,
205726,
216812,
},
["CastSpellAnimTest - ShaSpellCastBothFront"] = {
188952,
},
["Quest: Wiedervereinigung der Schattensangs - Maiev beschwören"] = {
188954,
},
["Quest: Wiedervereinigung der Schattensangs - Jarod beschwören"] = {
188955,
},
["6.2 Raid Bonus Roll Loot - Boss 01"] = {
188958,
},
["6.2 Raid Bonus Roll Loot - Boss 02"] = {
188959,
},
["6.2 Raid Bonus Roll Loot - Boss 03"] = {
188960,
},
["6.2 Raid Bonus Roll Loot - Boss 04"] = {
188961,
},
["6.2 Raid Bonus Roll Loot - Boss 05"] = {
188962,
},
["6.2 Raid Bonus Roll Loot - Boss 06"] = {
188963,
},
["6.2 Raid Bonus Roll Loot - Boss 07"] = {
188964,
},
["6.2 Raid Bonus Roll Loot - Boss 08"] = {
188965,
},
["6.2 Raid Bonus Roll Loot - Boss 09"] = {
188966,
},
["6.2 Raid Bonus Roll Loot - Boss 10"] = {
188967,
},
["6.2 Raid Bonus Roll Loot - Boss 11"] = {
188968,
},
["6.2 Raid Bonus Roll Loot - Boss 12"] = {
188969,
},
["6.2 Raid Bonus Roll Loot - Boss 13"] = {
188970,
},
["6.2 Raid Bonus Roll Loot - World Boss 01"] = {
188971,
},
["6.2 Raid Bonus Roll Prompt - Boss 01"] = {
188972,
},
["6.2 Raid Bonus Roll Prompt - Boss 02"] = {
188973,
},
["6.2 Raid Bonus Roll Prompt - Boss 03"] = {
188974,
},
["6.2 Raid Bonus Roll Prompt - Boss 04"] = {
188975,
},
["6.2 Raid Bonus Roll Prompt - Boss 05"] = {
188976,
},
["6.2 Raid Bonus Roll Prompt - Boss 06"] = {
188977,
},
["6.2 Raid Bonus Roll Prompt - Boss 07"] = {
188978,
},
["6.2 Raid Bonus Roll Prompt - Boss 08"] = {
188979,
},
["6.2 Raid Bonus Roll Prompt - Boss 09"] = {
188980,
},
["6.2 Raid Bonus Roll Prompt - Boss 10"] = {
188981,
},
["6.2 Raid Bonus Roll Prompt - Boss 11"] = {
188982,
},
["6.2 Raid Bonus Roll Prompt - Boss 12"] = {
188983,
},
["6.2 Raid Bonus Roll Prompt - Boss 13"] = {
188984,
},
["6.2 Raid Bonus Roll Prompt - World Boss 01"] = {
188985,
},
["Eye Fail Safe Aura"] = {
188988,
},
["Hinweise auf Bomben aktualisieren"] = {
188992,
},
["Entkräftete Seele"] = {
188998,
},
["Explosion des Dämonenjägerlagers"] = {
189002,
},
["Teleport zu Eyir"] = {
189005,
},
["Eyir Teleport Trigger"] = {
189006,
},
["Donnerbüchsenschuss"] = {
189011,
189021,
},
["Greymane Check"] = {
189014,
},
["Sylvanas Check"] = {
189015,
},
["Geheimnis des Schleims"] = {
189016,
},
["Zephyr herbeirufen"] = {
189018,
189476,
190248,
},
["Cosmetic Main Hand"] = {
189028,
},
["Graumähnenkampf"] = {
189033,
},
["Ner'zhul verleiht Frostgram Macht"] = {
189034,
},
["Gezackter Entersäbel"] = {
189035,
},
["Geläuterte Mondkappen"] = {
189036,
},
["Verstohlenheitsfalle"] = {
189039,
189050,
},
["Fluch der Entweihten"] = {
189040,
},
["Teufelsblutgronnling des unbändigen Gladiators"] = {
189043,
},
["Teufelsblutgronnling des kriegstreibenden Gladiators"] = {
189044,
},
["Scene Trigger"] = {
189045,
300906,
301870,
},
["Teufelsschattenverschiebung"] = {
189047,
},
["Greymane Death"] = {
189051,
},
["Verblassender Stoß"] = {
189052,
},
["Graumähne erschießen"] = {
189058,
190054,
},
["Erdschuppen"] = {
189059,
189064,
203559,
},
["Teufelsbegierde"] = {
189061,
},
["Schrei der Vergessenen"] = {
189068,
219108,
},
["Bindende Dunkelheit"] = {
189071,
189072,
189073,
},
["Ansammelnder Vortex"] = {
189078,
},
["Immer feste druff!"] = {
189079,
189282,
189284,
189788,
189791,
189793,
189798,
189801,
},
["Eiskalt"] = {
189080,
222536,
233583,
239639,
241554,
242100,
242151,
245025,
245026,
312752,
370088,
391419,
396050,
397045,
414658,
414659,
1294342,
},
["Cosmetic - Fel Cloud"] = {
189081,
},
["Böenradius"] = {
189086,
},
["Zephyzid"] = {
189089,
},
["Übermächtig"] = {
189097,
},
["Gewährt Invasionspunkte gemäß maximaler Gesundheit"] = {
189103,
},
["Backpack Visual"] = {
189107,
219748,
344606,
},
["Bitteres Schlitzen"] = {
189108,
},
["Infernoeinschlag"] = {
189110,
189111,
189112,
207965,
208461,
217392,
226778,
248664,
248715,
248716,
248720,
320791,
343016,
1220888,
1223602,
1223606,
1223608,
1223619,
1225483,
1227113,
1227115,
1227340,
1227380,
1230539,
1233670,
1233672,
1233674,
1246551,
},
["Seelen"] = {
189113,
189115,
},
["Akrobatische Attacke"] = {
189116,
189121,
},
["Huschende Seele"] = {
189117,
},
["Krieger zum Alptraum teleportieren"] = {
189125,
},
["Amulettalptraum"] = {
189126,
},
["Cosmetic - Fel Crystal Explosion"] = {
189127,
229003,
},
["Cosmetic - Fel Crystal Explosion Nova"] = {
189128,
},
["Krieger zurück zum Amulett teleportieren"] = {
189130,
},
["Widerstehen"] = {
189131,
365499,
1310550,
},
["Aura aktiver Legionsenergiequelle"] = {
189136,
},
["Destroy Legion Structure Test"] = {
189140,
},
["Nichts als die Stiefel"] = {
189144,
},
["Durch und durch böse"] = {
189147,
},
["Zünder erschaffen"] = {
189152,
},
["AI Cast: Reading"] = {
189153,
},
["Eis in den Adern"] = {
189154,
},
["Todesheulen"] = {
189157,
194684,
},
["Mauern"] = {
189161,
},
["Ship Proximity Aura"] = {
189162,
},
["Tödlicher Winter"] = {
189164,
287250,
287254,
289959,
},
["Struktur verschwinden lassen"] = {
189167,
},
["Unterdrückender Wind"] = {
189168,
},
["Der Klang des Unvermeidlichen"] = {
189173,
},
["Seuchenfass abfeuern"] = {
189176,
},
["Legion im Brachland töten"] = {
189177,
},
["Seuchenfass halten"] = {
189178,
217948,
},
["Spiegelsphäre"] = {
189180,
204917,
},
["Erhebt Euch und dient"] = {
189181,
},
["Totem der Winde"] = {
189182,
},
["Eisseele"] = {
189184,
204957,
204959,
},
["Kristallene Schwerter"] = {
189186,
205159,
205160,
205164,
205165,
214838,
243122,
},
["Verbesserte Logistik"] = {
189189,
},
["Professor Pallin beim Arbeiten zusehen"] = {
189191,
},
["Launch Test Faction Scenario"] = {
189195,
},
["IN KÜRZE!!!"] = {
189196,
189220,
},
["Querschlägerklingen"] = {
189200,
189216,
},
["Zauberschutzstrahl"] = {
189204,
189206,
189299,
189645,
200975,
291291,
},
["Handelsvertrag: Ausgestoßene Arakkoa"] = {
189205,
},
["Portalfehler"] = {
189207,
},
["BOT - Stats - Armor"] = {
189208,
},
["Portal to Draenor Visual"] = {
189211,
},
["Portal nach Draenor beschwören"] = {
189212,
},
["Encounter Botanist TRACKING"] = {
189214,
},
["Rausteleportieren: Deckung"] = {
189221,
},
["Darkfeather Valley Phase"] = {
189224,
},
["Feuervogel"] = {
189227,
},
["Soul Visual"] = {
189229,
},
["Geisterhafte Rüstung"] = {
189231,
},
["World - Cancel All Camera Effects Scene"] = {
189232,
},
["Play Client-Side Scene: 7.0 Camera Test - Zoomed-Out"] = {
189240,
},
["Armbrustschuss"] = {
189241,
194155,
},
["Ysera beschwören"] = {
189243,
189792,
189795,
189994,
},
["Havis Horn"] = {
189244,
},
["Fallenrücksetzung"] = {
189249,
189253,
},
["Bergstreuner"] = {
189252,
235519,
239577,
},
["Nekrotischer Speichel"] = {
189255,
332902,
332952,
332953,
332954,
332956,
343050,
},
["Epilog"] = {
189256,
210742,
},
["Kosmetik: Gequälte Essenz"] = {
189257,
},
["Gespaltene Seele"] = {
189260,
247444,
434424,
},
["Enter the Illidari: Ashtongue - Play Scene"] = {
189261,
},
["Enormes Einatmen"] = {
189264,
},
["Verderbter urzeitlicher Obelisk"] = {
189269,
189428,
},
["Graumähnes Raserei"] = {
189270,
189271,
189630,
},
["Summon Bat Taxi"] = {
189272,
189273,
190387,
190388,
190440,
190441,
190444,
190445,
190451,
190452,
190460,
190461,
190474,
190475,
194694,
194782,
194800,
194801,
194930,
194931,
194932,
194933,
197187,
197188,
197189,
197190,
197192,
197193,
197194,
197195,
197271,
197272,
197274,
197275,
197511,
197512,
197528,
197529,
197530,
},
["Das Szenario \"Das Vermächtnis des Eisbrechers\" starten"] = {
189274,
},
["Die Himmelsfeuer stürzt ab"] = {
189275,
},
["NPC Control Aura"] = {
189283,
},
["Höllenbestienüberreste"] = {
189285,
189286,
},
["Schleifen"] = {
189287,
1231447,
},
["Zorn der Legion"] = {
189291,
211126,
419331,
419332,
419333,
419334,
419335,
419336,
1247004,
1247005,
1247006,
1247007,
1247008,
1272245,
},
["Prinz Malchezaar"] = {
189296,
},
["Satyr der Illidari"] = {
189297,
},
["Bösartiger Höllenhund"] = {
189298,
},
["König des Dschungels"] = {
189325,
189326,
203052,
203059,
203080,
429075,
},
["Splitter von Cyrukh"] = {
189357,
},
["Kohlefaustgronnling"] = {
189364,
},
["Blitzdenker"] = {
189375,
},
["Medaillon der Legion"] = {
189389,
},
["In Öl umwandeln"] = {
189419,
},
["In Eroberung umwandeln"] = {
189420,
190471,
},
["Leerententakel beschwören"] = {
189422,
312729,
312730,
},
["[DND] Launch"] = {
189423,
},
["Mächtige massive Explosionswelle"] = {
189424,
},
["De-Generierung"] = {
189426,
189427,
},
["Garnison: Minenmarkierung"] = {
189437,
},
["Segel"] = {
189438,
206077,
206084,
},
["Boot des Kapitäns beschwören"] = {
189439,
},
["Wachenschlag"] = {
189441,
},
["Saber Visual Aura"] = {
189442,
},
["Aktuell"] = {
189443,
189458,
},
["Born des Träumens"] = {
189446,
210743,
210832,
},
["Legion - Spawn from Portal"] = {
189447,
},
["Alptraumnachklingen"] = {
189448,
},
["Traumklonabsorption"] = {
189449,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
