local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "itIT" then return end

local spells = {
["Grazia dell'Arconte"] = {
328521,
331963,
331965,
332422,
332463,
332645,
347460,
},
["Discussione Brillante"] = {
328522,
},
["Offerta Pietra del Peccato"] = {
328524,
},
["Ascensione Divina"] = {
328530,
329541,
329543,
387560,
},
["Venti Taglienti"] = {
328541,
385484,
385644,
386872,
389266,
389874,
391113,
391114,
391116,
391731,
391741,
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
["Lumaca del Terrore"] = {
328543,
328558,
341864,
},
["Collisione Statua"] = {
328551,
1237645,
},
["Evocazione: Crociata Renn"] = {
328552,
328554,
},
["Forze di Mueh'zala"] = {
328560,
328594,
333057,
},
["Ambush Phase"] = {
328561,
435506,
},
["Teletrasporto: Fortezza del Maestro"] = {
328562,
},
["Teletrasporto: Esterno di Oblio del Peccato"] = {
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
["Impeto Fiammeggiante"] = {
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
["Cleanup Area Triggers/Buffs"] = {
328581,
},
["Gloria dei Kyrian"] = {
328582,
328587,
328588,
},
["Canalizzazione Broonie"] = {
328589,
},
["Spallucce"] = {
328596,
333838,
343934,
},
["Assorbimento di Ultimo Limo"] = {
328603,
},
["Apprendimento Evocazione: Factotum"] = {
328604,
},
["Conflitto Inarrestabile"] = {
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
["Benedizione dell'Autunno"] = {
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
["Versamento Pozione"] = {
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
["Evocazione: Adrestes"] = {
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
["Ossessione Bruciante"] = {
328654,
328655,
},
["Quest Invisibility 29 (DNT)"] = {
328656,
},
["Piumaggio Infuocato"] = {
328659,
329470,
341254,
},
["Poltiglia Zampillante"] = {
328660,
328661,
472679,
},
["Coperto di Poltiglia"] = {
328662,
335140,
335245,
335246,
344109,
},
["[DNT] Impact Gormling"] = {
328668,
},
["Capriola Migliorata"] = {
328669,
},
["Provocazione Rapida"] = {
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
["Inizio Scalata"] = {
328700,
},
["9.0 Trasporto Bomba di Maldraxxus"] = {
328701,
},
["Scala di Viticci"] = {
328703,
328710,
},
["Trascrizione"] = {
328706,
328707,
328709,
362450,
},
["Traslazione Frantumante"] = {
328711,
328714,
328715,
328727,
328750,
},
["Play RTC: Audience with the Queen"] = {
328713,
328716,
},
["Cupola dell'Ombra Antica"] = {
328718,
},
["Danza Mortale"] = {
328725,
356608,
},
["Loto Oscuro"] = {
328726,
328728,
328729,
328740,
},
["Medaglione della Strada"] = {
328730,
},
["Braci della Fenice"] = {
328731,
1264565,
},
["Rituale Aereo"] = {
328734,
},
["Frammento di Radiosità"] = {
328735,
328737,
328753,
328754,
},
["Mazzo dell'Indomabile di Lunacupa"] = {
328741,
},
["Sorso Lento"] = {
328743,
},
["Play RTC: Soulbind with Nadjia"] = {
328744,
},
["AI Cast: Drink Tea [JDA]"] = {
328746,
},
["Kill Credit: Soulbind with Nadjia"] = {
328747,
},
["Sostituzione Animazione"] = {
328749,
420089,
},
["[DNT] Placeholder: Glittering Falls"] = {
328751,
},
["Visione Ripugnante"] = {
328756,
},
["Livello d'Energia Ghianda d'Animum"] = {
328765,
},
["Istinto di Sopravvivenza Migliorato"] = {
328767,
},
["Credit: Speak with Moonberry"] = {
328771,
},
["Imboscata Divorante"] = {
328773,
},
["Amplificazione Maledizione"] = {
328774,
},
["Possesso Corda"] = {
328775,
},
["Canto dei Filatela"] = {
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
["Trasporto Anima"] = {
328787,
330043,
},
["Lancio Anima"] = {
328788,
},
["[DNT] Teleport: Frozen Throne"] = {
328796,
},
["Forzatura Movimento Spezzamondi"] = {
328798,
},
["9.0 Oribos intro - Activate Bastion Gate - Overseer"] = {
328800,
},
["Forza di Movimento Lama dell'Annientamento"] = {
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
["Danza del Mietitore"] = {
328831,
328833,
},
["[DNT] Kill Credit: Chore"] = {
328834,
},
["[DNT] Ping Chore 01"] = {
328835,
},
["Presenza Maestosa"] = {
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
["Rabbia Morente"] = {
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
["Vincolato nel Ferro"] = {
328852,
},
["[DNT] Nightmare Mist"] = {
328855,
},
["Morso Dissanguante"] = {
328857,
328887,
328912,
328914,
328915,
},
["Risveglio di Zayhad"] = {
328862,
328881,
331633,
},
["Cancel Moonberry"] = {
328863,
},
["Divoramento Essenza"] = {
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
1256358,
1256359,
1280088,
},
["[DNT] Shard of Domination 01"] = {
328866,
359553,
},
["Raffica di Dardi Oscuri"] = {
328869,
329401,
339911,
341390,
342160,
},
["Peccati Striscianti"] = {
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
["Rimprovero Superiore"] = {
328885,
328889,
328890,
328894,
332871,
},
["Teletrasporto: Nessuna Fauce"] = {
328886,
},
["[DNT] Shard Base FX"] = {
328888,
359552,
},
["Prospettiva Dorata"] = {
328891,
},
["[DNT] Shard of Domination Main"] = {
328892,
359557,
},
["Remornia"] = {
328895,
330871,
378018,
},
["[DNT] Domination Beam"] = {
328896,
},
["Ambizione Smisurata"] = {
328902,
},
["Distruzione Maldracite"] = {
328905,
},
["Barlume Invidioso"] = {
328906,
328981,
},
["[DEBUG] Teleport Downstairs"] = {
328907,
},
["Spada Animata"] = {
328916,
},
["Summon Dreamweaver (DNT)"] = {
328918,
328919,
},
["Weapon Rack [DNT]"] = {
328920,
},
["Manto di Sangue"] = {
328921,
340036,
343995,
},
["Trasfusione dei Silfi"] = {
328923,
328928,
328930,
328933,
337441,
},
["Periodic Check Demon Creator Distance (DNT)"] = {
328924,
},
["Seguire gli Ordini"] = {
328932,
329099,
},
["Evocazione: Magia Oscura"] = {
328938,
},
["Evocazione: Fiore Spriggan 02"] = {
328939,
},
["Summon Spriggan [DNT]"] = {
328942,
342036,
},
["TEMP MAW RUN"] = {
328943,
},
["Schianto dell'Animum"] = {
328946,
328947,
},
["Zona di Decadimento"] = {
328948,
328958,
},
["[DNT] Necro Zone Ping"] = {
328949,
},
["[DNT] Blood Loss"] = {
328961,
},
["Distance Check (DNT)"] = {
328966,
328967,
328968,
},
["Postura di Difesa"] = {
328970,
},
["Ritorno Martellaccio Spezzamondi"] = {
328972,
329775,
},
["Cancel Dreamweaver (DNT)"] = {
328973,
},
["Velocità Animata"] = {
328978,
},
["Hanging Chain [DNT]"] = {
328982,
},
["Zelante"] = {
328983,
328987,
},
["[DNT] Portal Trigger"] = {
328984,
329018,
},
["Rituale dell'Agonia"] = {
328985,
},
["Detonazione Violenta"] = {
328986,
},
["Evocazione: Mastino del Terrore"] = {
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
["Cancel Gather Shadows"] = {
328999,
},
["Sonar Echeggiante"] = {
329002,
329005,
329362,
343022,
},
["Generale Alver"] = {
329003,
333642,
},
["Segnale d'Attacco"] = {
329006,
},
["Maestro"] = {
329009,
},
["Peccati d'Orgoglio"] = {
329012,
},
["Brama Orgogliosa di Salute"] = {
329014,
},
["Brama Orgogliosa di Mana"] = {
329015,
},
["Tela di Ragno Molto Appiccicosa"] = {
329023,
},
["Quest Tracker Meatball"] = {
329025,
},
["[DNT] Maw Dissolve"] = {
329026,
352986,
},
["Resistenza al Sacro Limitata"] = {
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
["In Alto i Calici - Dragatori"] = {
329034,
},
["Guillotine <NYI>"] = {
329036,
},
["Sonno di Smeraldo"] = {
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
["Piuma Lussuosa"] = {
329049,
},
["Credit/summon maintains: Speak with Moonberry"] = {
329054,
},
["Shadow Mending <NYI>"] = {
329056,
},
["Zampa di Coniglio Ombroso"] = {
329058,
},
["Spore Riducenti"] = {
329059,
1237237,
},
["Spore di Tempra"] = {
329060,
},
["Spore Rinforzanti"] = {
329062,
},
["Send Event: Flowers placed"] = {
329063,
},
["Credit: Flowers placed"] = {
329064,
},
["Evocazione: Baccaluna"] = {
329067,
357250,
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
["Squartamento dell'Idra"] = {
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
["Esplosione Barilotto"] = {
329084,
},
["Offuscato"] = {
329086,
},
["Birra Offuscata"] = {
329087,
},
["Trasporto Barilotto"] = {
329088,
},
["Seme dello Sterminio"] = {
329090,
},
["Evocazione: Silvar Spaventato"] = {
329091,
},
["Mantenimento: Silvar Spaventato"] = {
329092,
},
["Cancel Frightened Sylvar"] = {
329093,
},
["Cancel Everything on Abandon"] = {
329094,
329403,
},
["Broker Curator Pick Up Orb"] = {
329095,
},
["Teletrasporto Speculare"] = {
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
["Broker Picked Up Orb Player Vehicle Record"] = {
329101,
},
["Corno da Battaglia"] = {
329102,
},
["[DNT] Pelagos Vehicle Cancel"] = {
329108,
},
["Massacro Telecinetico"] = {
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
["Treasure Boss Placeholder"] = {
329119,
},
["[UNUSED]The Battle for Lordaeron: Unlearned Taxi to Nathanos atop the Gates of Orgrimmar"] = {
329120,
},
["Teletrasporto: Distretto del Calice"] = {
329125,
},
["Fuggito"] = {
329126,
},
["Puntura Prosciugante"] = {
329127,
},
["Portale: Revendreth"] = {
329130,
1251565,
},
["Espulsione d'Animum"] = {
329131,
335721,
339768,
344489,
},
["[DNT] Bron Pet"] = {
329133,
},
["Rilascio Seme dello Sterminio"] = {
329134,
},
["Picked Up Orb Snare"] = {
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
["Chiave della Mietitura"] = {
329140,
},
["Mantenimento: Spriggan Inseguitori"] = {
329141,
329148,
329150,
329152,
},
["Evocazione: Spriggan Inseguitori"] = {
329143,
329149,
329153,
329154,
},
["Cancel Chasing Spriggans"] = {
329144,
},
["Borchie dell'Anima"] = {
329146,
},
["Animazione Guardiano"] = {
329151,
},
["Cover Maintain: Chasing Spriggans"] = {
329155,
},
["Copertura Teletrasporto"] = {
329157,
},
["Pioggia d'Essenza"] = {
329162,
329164,
329166,
},
["Acceleratore Idrodinamico"] = {
329169,
},
["Avvertito..."] = {
329174,
},
["Affrontare le Conseguenze!"] = {
329175,
},
["Affrontare le Conseguenze"] = {
329176,
},
["Trasporto Scheggia"] = {
329185,
329254,
329255,
329257,
361730,
361813,
361822,
361825,
},
["Risonanza Bieca"] = {
329204,
329205,
329206,
329221,
329231,
},
["Fermezza Svincolata"] = {
329207,
},
["Esca per Gormino"] = {
329209,
},
["Lama dell'Epurazione Vorace"] = {
329213,
329214,
},
["Affondo di Poltiglia"] = {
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
["Ordine a Vorpalia"] = {
329235,
329236,
},
["Maschera del Terrore Puro"] = {
329237,
},
["Fantasma Instabile"] = {
329241,
329242,
329281,
},
["Radice dello Sterminio"] = {
329243,
329769,
329770,
329773,
329832,
329982,
},
["Moonberry Ping Self"] = {
329259,
},
["Oribos - Portal Between Floors - UP - South"] = {
329261,
},
["Portale tra i Piani"] = {
329265,
347653,
347656,
},
["Specchio Deformato"] = {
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
["Detonazione Ectoplasmica"] = {
329274,
},
["Bricco Strillante"] = {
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
["Culmine Alfa di Revendreth"] = {
329282,
},
["Cornetto Acustico Ombrale"] = {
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
["Musica del Bastione"] = {
329289,
344873,
344893,
344894,
344895,
344896,
344897,
344912,
},
["Arpa dei Kyrian"] = {
329290,
},
["Strumenti dei Kyrian: Gong Benevolo"] = {
329291,
},
["Lame Vorpal"] = {
329292,
329297,
329311,
},
["Ferita Vorpal"] = {
329293,
},
["Dummy - Only Peaceful"] = {
329294,
},
["Miasma Insaziabile"] = {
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
["Ira del Terrore"] = {
329296,
},
["Fede del Pandemonio"] = {
329300,
},
["Vorpal Blades Sword Cosmetic"] = {
329302,
},
["Copertura Lama Vorpal"] = {
329303,
},
["Raggio Necrotico"] = {
329308,
1318847,
},
["Statue Tribute Tracking Aura 001 - Vestibule of Eternity"] = {
329313,
},
["Lama Vorpal"] = {
329315,
},
["Dreamtenders Move (DNT)"] = {
329317,
},
["Morte Apparente (Seduto)"] = {
329320,
},
["Animum Infranto"] = {
329323,
},
["Receive Animacone (DNT)"] = {
329327,
329342,
},
["Corso per Principianti sui Dragatori"] = {
329329,
},
["Teschio Farfugliante"] = {
329335,
},
["Furia del Carceriere"] = {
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
["Anello con Sigillo dei Re Tormentati"] = {
329345,
335266,
347829,
382949,
382950,
},
["Arpa Armoniosa"] = {
329348,
329354,
329472,
},
["Falange Indomabile"] = {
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
["Trappola dell'Inseguitore"] = {
329392,
329393,
329394,
},
["Segreti Nascosti"] = {
329396,
},
["Essenza del Vincolo"] = {
329397,
},
["Pandemonio"] = {
329398,
387509,
},
["Credit: Speak with Upset Sylvar"] = {
329399,
},
["Credit: Examine Elder"] = {
329400,
},
["Rilascio Ombrale"] = {
329402,
},
["Pioggia Nera"] = {
329404,
329407,
329409,
329410,
339905,
339906,
339907,
339908,
341353,
341460,
341478,
341479,
},
["Mantenimento: Silvar Turbato"] = {
329405,
},
["Evocazione: Silvar Turbato"] = {
329406,
},
["Cancel Upset Sylvar"] = {
329408,
},
["Cancel Phase Shift & Despawn"] = {
329412,
331832,
},
["Trazione"] = {
329415,
},
["L'Arte Perduta degli Specchi"] = {
329427,
},
["Scaglie di Trauma"] = {
329428,
329429,
329457,
},
["Mazzo della Voracità di Lunacupa"] = {
329446,
},
["Letargia Vorace"] = {
329449,
},
["Drop Plate [DNT]"] = {
329451,
},
["Pugno di Ogundimu"] = {
329452,
329454,
},
["Set da Tè di Teotar"] = {
329473,
},
["Possesso Vassoio da Tè di Teotar"] = {
329474,
},
["[DNT] Ritual Stance"] = {
329476,
},
["Trasporto Piatti"] = {
329477,
},
["Pietre Risonanti della Battaglia"] = {
329482,
},
["Pietre Risonanti del Coraggio"] = {
329483,
},
["Pietre Risonanti dell'Intimidazione"] = {
329484,
},
["Pietre Risonanti dell'Audacia"] = {
329485,
},
["Pietre Risonanti del Terrore"] = {
329486,
},
["Abilità della Congrega di Selvarden"] = {
329487,
},
["Pietre Risonanti dell'Inquietudine"] = {
329488,
},
["Pietre Risonanti"] = {
329489,
},
["Vera del Legno del Riposo"] = {
329490,
329491,
329492,
},
["Spasmi Catastrofici"] = {
329494,
329496,
},
["Barriera di Vita"] = {
329510,
},
["Sferzata Rapida"] = {
329516,
},
["Terra Sopita"] = {
329534,
},
["Germoglio di Rovomarcio"] = {
329536,
329540,
329548,
},
["Essenza degli Antenati"] = {
329537,
},
["Baluardo Astrale"] = {
329538,
377933,
},
["Bacino Incrinato"] = {
329539,
},
["Inondazione d'Essenza"] = {
329561,
},
["Ingannato!"] = {
329562,
},
["Evocazione: Fonte dell'Essenza"] = {
329565,
},
["Tazza da Brindisi di Teotar"] = {
329568,
},
["Fiamme del Calderone"] = {
329572,
378266,
},
["Fiala delle Acque del Sollievo"] = {
329573,
},
["Reliquia dello Tsunami"] = {
329576,
329579,
330988,
},
["Bottiglia di Maelstrom Turbinoso"] = {
329580,
350121,
350122,
},
["Brindisi all'Ospite"] = {
329581,
},
["Lancio Frammento"] = {
329582,
384279,
},
["Creazione Pretzel alla Birra della Festa della Birra"] = {
329583,
},
["Scodella di Pretzel della Festa della Birra"] = {
329585,
},
["Kill credit and send swap event 1"] = {
329587,
},
["Frammenti dell'Oscurità"] = {
329588,
},
["Dissonanza Planare"] = {
329589,
},
["Nucleo Elementale"] = {
329590,
329591,
329592,
},
["Pretzel alla Birra della Festa della Birra"] = {
329593,
},
["Send swap event 2"] = {
329594,
},
["Giglio Prosciugante"] = {
329595,
329596,
330512,
},
["Carica Detonata"] = {
329600,
},
["Fomentato"] = {
329610,
},
["Canalizzazione Fungariana"] = {
329611,
329818,
},
["Aggro Conversation"] = {
329614,
},
["Leave Combat Conversation"] = {
329616,
},
["Instabilità Scatenata"] = {
329618,
339552,
},
["Direttiva del Carceriere"] = {
329628,
},
["Fixate Ping Spell"] = {
329629,
},
["Assassina Alacupa"] = {
329630,
330340,
330341,
330342,
},
["Trasformazione: Assassino Alacupa"] = {
329631,
330343,
330344,
330345,
},
["Uovo Infuso di Luce"] = {
329632,
},
["Combinazione Granuli"] = {
329634,
},
["Artigli da Caccia"] = {
329635,
329642,
},
["Forma di Pietra Indurita"] = {
329636,
329808,
},
["Geniere dell'Anima"] = {
329645,
},
["Guida Veicolo 1"] = {
329653,
},
["[DNT] Missteps Lich Ping"] = {
329658,
},
["[DNT] Kill Credit: Throwin Skull"] = {
329660,
},
["Morso Intinto d'Animum"] = {
329672,
},
["Strillo dall'Aldilà"] = {
329679,
},
["Ping - Soldier Talk"] = {
329683,
},
["Visione Lamentosa"] = {
329689,
},
["Corno da Battaglia di Draka"] = {
329690,
350532,
350536,
350537,
350539,
350540,
350546,
355358,
},
["Disturbatore Gravimetrico"] = {
329692,
330742,
330744,
339672,
341765,
},
["Spirito Resistente"] = {
329693,
},
["GGO - FX Test Beam"] = {
329694,
},
["Crystal of Phantasms Cosmetic Missile"] = {
329695,
},
["Inizio del Coro"] = {
329697,
},
["[DNT] Ritual Gone Wrong Inclusion"] = {
329700,
},
["Globo del Terrore"] = {
329703,
329704,
329705,
356022,
356023,
},
["Tentacoli Striscianti"] = {
329707,
329709,
329710,
},
["Coro Cremisi"] = {
329711,
329785,
329807,
329810,
344803,
344806,
344820,
},
["Selezione Globo del Terrore"] = {
329712,
},
["\"Origins\" Dreamer Conversation"] = {
329713,
},
["Liberazione Costrutto Assoggettato"] = {
329714,
},
["\"Future\" Dreamer Conversation"] = {
329715,
},
["Aggressore Alacupa"] = {
329716,
342300,
342303,
342304,
},
["Trasformazione: Aggressore Alacupa"] = {
329717,
342302,
342305,
342306,
},
["Moonberry's News (DNT)"] = {
329721,
},
["Animum Reindirizzato"] = {
329724,
342802,
342814,
},
["Brinasangue"] = {
329726,
329728,
},
["Acque Incontaminabili"] = {
329732,
329767,
},
["Liquido Caustico"] = {
329737,
329756,
},
["Disturbo Fenditura"] = {
329763,
},
["Ricostruzione Parziale"] = {
329766,
},
["Catene della Devastazione"] = {
329768,
329771,
329772,
336735,
336736,
336737,
},
["Fiala dell'Ascesa"] = {
329776,
330752,
},
["Fiala della Pazienza"] = {
329777,
330749,
},
["Coraggio Acuto"] = {
329778,
330511,
335171,
335172,
},
["Encomi Risonanti"] = {
329781,
330859,
},
["Fenditura del Divoratore"] = {
329782,
356017,
356018,
356019,
356020,
},
["Riti Purificatori"] = {
329784,
330921,
330927,
},
["Strada delle Sfide"] = {
329786,
},
["Frusta del Veggente della Morte"] = {
329789,
347646,
},
["Teletrasporto Isterico"] = {
329790,
329871,
},
["Assalti Valorosi"] = {
329791,
330942,
330943,
330944,
330945,
331449,
347664,
},
["Zaino a Reazione Indossato"] = {
329792,
},
["Rattifauce sul Ghiaccio"] = {
329793,
329794,
},
["Covenant Empower (DNT)"] = {
329795,
329876,
},
["Catena di Zanne e Artigli"] = {
329796,
},
["Apparizione Difensori"] = {
329797,
},
["Pietra del Tremore Profondo"] = {
329798,
336739,
},
["Cerchietto di Erbacce"] = {
329799,
},
["Lastrone di Legnacciaio"] = {
329800,
},
["Essenza dello Spirito della Luna"] = {
329802,
},
["Pelle Indurita dalla Piaga"] = {
329803,
},
["Corrente di Vento"] = {
329804,
},
["Scudo degli Spiriti"] = {
329805,
329806,
},
["Aculeo del Guardiano del Ghiaccio"] = {
329811,
329814,
},
["[DNT] Viren Ping"] = {
329812,
},
["[DNT] Kill Credit: Chest 1"] = {
329813,
},
["Pietre dell'Affinità"] = {
329815,
334586,
334596,
334597,
334598,
},
["Flussi Impetuosi"] = {
329817,
},
["Ali (Cosmetico)"] = {
329819,
},
["Bastion Arena PvP Reaction Trigger"] = {
329820,
},
["PvP Bastion Arena Death Bell  (Sound Only)"] = {
329821,
},
["[DNT] Random FX"] = {
329822,
329823,
},
["Animazione Balestra"] = {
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
["Semi dello Sterminio"] = {
329834,
340787,
340788,
},
["Fenditura Annientante"] = {
329835,
332375,
},
["Porzionatore d'Animum"] = {
329837,
},
["Paletto"] = {
329842,
329881,
329882,
329884,
},
["Individuazione Sicurezza"] = {
329854,
},
["[DNT] Jaina Tornado Visual"] = {
329856,
},
["Borsa del Veggente della Morte"] = {
329857,
},
["GGO - Test Decal"] = {
329859,
},
["Depressione Opprimente"] = {
329867,
},
["Totem della Stretta d'Ombra"] = {
329872,
329878,
331523,
331532,
331537,
},
["Rilascio Catena"] = {
329880,
},
["Macigno Annerito"] = {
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
["Grow Cosmetic"] = {
329928,
329931,
330424,
},
["Teletrasporto: Bastione"] = {
329932,
},
["Teletrasporto: Maldraxxus"] = {
329935,
},
["Girocollo del Veggente della Morte"] = {
329937,
329941,
},
["Teletrasporto: Selvarden"] = {
329942,
370341,
},
["Teletrasporto: Revendreth"] = {
329945,
},
["Dimensional Tear Rimuovi Varchi Attivi"] = {
329947,
},
["Teletrasporto: La Fauce"] = {
329948,
353627,
},
["Sangue degli Eroi"] = {
329949,
329950,
},
["Allenamento Completato"] = {
329954,
},
["Annullamento Forma di Basalto"] = {
329956,
},
["Annullamento Forma di Granito"] = {
329957,
},
["Anello di Petrus"] = {
329959,
},
["Accordo di Lycara"] = {
329960,
329961,
},
["Spiriti Furiosi"] = {
329962,
},
["Redini del Veggente della Morte"] = {
329963,
},
["Giuramento dei Druidi"] = {
329968,
},
["Ammaliamento Silvantico"] = {
329969,
},
["Demolitore Orbitale"] = {
329970,
383197,
1303480,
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
["Sfregio di Roccia"] = {
329985,
},
["Minerale di Saronite"] = {
329988,
},
["Spazzata Rocciosa"] = {
329990,
},
["Veggenza Profonda"] = {
329991,
329992,
},
["Vorpal Blades Boss Periodic"] = {
329993,
},
["Verifica Nemici Vivi"] = {
329995,
},
["+ 20 Ingegneria di Shadowlands"] = {
329998,
},
["Ride Droman (DNT)"] = {
329999,
347085,
},
["Servo Dragatore"] = {
330002,
330107,
330139,
330294,
},
["Stratagemma Isterico"] = {
330003,
},
["Palla d'Ombra"] = {
330004,
},
["Catch Player (DNT)"] = {
330007,
},
["Schiacciata Riuscita"] = {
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
["Lamento della Gorgone"] = {
330029,
330030,
341261,
347168,
},
["Chiave d'Argento del Factotum"] = {
330032,
},
["Ordine: Massacro"] = {
330041,
330042,
},
["Bracieri dei Guardianima"] = {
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
["Piaga Concentrata"] = {
330065,
330069,
330085,
330133,
},
["Ocarina dell'Evocanebbie"] = {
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
["Frecce dalla Punta di Piaga"] = {
330071,
330079,
330082,
330095,
331253,
},
["Individuatore Arma"] = {
330075,
},
["Servan Svincolato"] = {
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
["Richiesta Servizio"] = {
330084,
},
["Necessità di Mangiare"] = {
330086,
},
["Necessità di Bere"] = {
330087,
},
["Caduto della Piaga"] = {
330092,
},
["Diminuzione Felicità"] = {
330093,
},
["Permesso di Contusione"] = {
330094,
},
["Vorkai Posessed Feign Death (DNT)"] = {
330097,
},
["Fonte della Pestilenza"] = {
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
["Trasformazione: Servo Dragatore"] = {
330110,
},
["Acquisizione Gemma Sinistra"] = {
330119,
},
["Kill Credit: Happiness"] = {
330122,
330276,
347778,
},
["Offerta di Bevanda"] = {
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
["Acquisizione Gemma Destra"] = {
330125,
},
["Occhio Sinistro"] = {
330127,
},
["Occhio Destro"] = {
330128,
},
["Dolce di Riso Lunare"] = {
330129,
},
["Aria dell'Evocanebbie"] = {
330132,
},
["Reliquia del Passato I"] = {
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
["Reliquia del Passato II"] = {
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
["Reliquia del Passato III"] = {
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
["Reliquia del Passato IV"] = {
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
["Reliquia del Passato V"] = {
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
["Cuore del Veggente della Morte"] = {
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
["Ratto della Poltiglia"] = {
330270,
},
["Kael'thas Prison: Chain Hands [DNT]"] = {
330272,
},
["Nota Ratto della Poltiglia"] = {
330273,
},
["Fascia di Lycara"] = {
330274,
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
["Sguardo dello Spezzatore"] = {
330285,
330289,
},
["Sparizione Unità Evocate"] = {
330288,
},
["Vigore Indistruttibile"] = {
330292,
},
["Resti Gelidi"] = {
330296,
},
["Negazione d'Animum"] = {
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
["In Ginocchio e Inchino"] = {
330303,
},
["Kael'thas Prison: Break Out [DNT]"] = {
330304,
330313,
},
["Rimbalzato"] = {
330305,
330309,
},
["[DNT] Left Chain"] = {
330308,
},
["[DNT] Right Chain"] = {
330314,
},
["Terra Scheggiata"] = {
330316,
330317,
330318,
330319,
},
["Presto!"] = {
330320,
353817,
},
["Dispositivo Quantico Imperscrutabile"] = {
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
["[DNT] Soul Siphon"] = {
330333,
346364,
346367,
346450,
355622,
},
["Entrata in Combattimento"] = {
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
["Percezione Anime"] = {
330375,
},
["Cosmetic - Stealth ReadyCrossbow Breakable (Out of Combat)"] = {
330381,
},
["Mazza Ferrata del Guardiano"] = {
330383,
346052,
381819,
},
["In Forbidden Library Area [DNT]"] = {
330384,
},
["Consunzione Vampirica"] = {
330390,
338358,
},
["Aura Tetra"] = {
330395,
330396,
},
["Spazzata Sanguinante"] = {
330400,
},
["Cenere Accecante"] = {
330402,
},
["[DNT] Ping - Abom"] = {
330413,
},
["Guinzaglio dello Squartacarne"] = {
330414,
},
["Crescita Fungo della Rovina"] = {
330425,
},
["Prova di Volo"] = {
330431,
},
["Intrappolamento Anima"] = {
330436,
},
["Dissoluzione Mano Primaria"] = {
330439,
},
["Grido Silenziante"] = {
330440,
},
["[DNT] Maw Channel Omni"] = {
330444,
},
["Drain Nightseed (DNT)"] = {
330446,
330450,
},
["Frattura Fisica sul Terreno"] = {
330459,
},
["Drust Magic Leak (DNT)"] = {
330460,
330465,
},
["Aura del Cancello"] = {
330463,
339627,
},
["[DNT] Thales - Ping END"] = {
330464,
},
["Profezia di Morte"] = {
330471,
330473,
330474,
330477,
},
["Spine Vorticose"] = {
330475,
},
["Respinta della Carica a Salto"] = {
330476,
},
["Porcheria"] = {
330479,
},
["Missile d'Uccisione Istantanea del Divoratore"] = {
330486,
330488,
},
["Zona d'Uccisione Istantanea"] = {
330489,
},
["Presa del Gargoyle"] = {
330491,
},
["Nelle Ombre"] = {
330495,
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
["Amore Contagioso"] = {
330509,
},
["Sputo Divoratore"] = {
330510,
},
["Salvataggio Anima"] = {
330515,
330517,
331581,
331627,
341826,
342615,
363049,
363066,
},
["Arrivo Gancio Raccoglitore"] = {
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
["Rinforzi Corazzati"] = {
330526,
357295,
},
["Fire Devourer Missile Cover"] = {
330527,
},
["Divoramento Venthyr"] = {
330528,
},
["Giavellotto dei Kyrian"] = {
330529,
330530,
342762,
},
["Annullamento Evocazione: Korayn"] = {
330531,
},
["Litigio Scheggiata"] = {
330532,
},
["Completamento Missione Validato"] = {
330538,
},
["Pietra Livello 3"] = {
330541,
},
["[DNT] Anima Ward"] = {
330543,
},
["[DNT] Escaping Soul"] = {
330547,
},
["Posizionamento Equalizzatore d'Animum"] = {
330548,
},
["[DNT] Stun Thrall"] = {
330549,
},
["9.0 Trasporto Scudo dei Kyrian di Maldraxxus"] = {
330550,
},
["Mojo del Plasmamagie"] = {
330551,
330556,
330558,
330560,
},
["Scheggia di Gelo"] = {
330553,
443722,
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
["Colpo Spinale"] = {
330568,
330582,
330587,
},
["Fenditura del Dardo Mortale"] = {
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
["Bottino della Foresta"] = {
330573,
},
["Seguito da Hipokos"] = {
330575,
},
["Hipokos"] = {
330576,
},
["Occhi Allenati"] = {
330577,
},
["Vincolasangue"] = {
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
["River Soul Random Bark"] = {
330589,
},
["Holding Animacone, 2 (DNT)"] = {
330594,
},
["Maschera del Dio della Morte"] = {
330596,
},
["Tempesta di Morte"] = {
330597,
330605,
330606,
342939,
342941,
342949,
347858,
360707,
360708,
360709,
},
["Veleno Torvo"] = {
330604,
330969,
440372,
452119,
},
["Trappola 4N1M4!"] = {
330607,
},
["Flagello d'Ebano"] = {
330611,
},
["Mano della Distruzione"] = {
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
["Nessuna Lettiga"] = {
330620,
},
["Trapped (DNT)"] = {
330623,
},
["Zanne Infuocate"] = {
330624,
404400,
},
["Vile Eruption Front Precast"] = {
330626,
},
["Evocazione: Gigante"] = {
330628,
330629,
330645,
},
["Dinamo Gravitazionale"] = {
330630,
350234,
},
["Assalto del Cacciatore"] = {
330633,
330679,
330680,
330684,
345313,
435085,
435091,
},
["Galleggiante di Oribos"] = {
330634,
},
["Both Ends Rear Precast"] = {
330637,
},
["Formaggio Invitante"] = {
330638,
},
["Radici del Teletrasporto"] = {
330639,
330644,
},
["Detonazione Velenosa"] = {
330640,
330641,
330642,
330643,
1288662,
},
["Succhi Nauseanti"] = {
330646,
},
["Convocazione della Pena"] = {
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
["Bottiglia di Torcibudella"] = {
330652,
},
["Mantello di Spine"] = {
330653,
330656,
},
["Scritti di Lycara"] = {
330657,
330658,
330661,
330662,
330663,
},
["Cosmetic - Hold Lantern - Breakable (Venthyr, Right Hand)"] = {
330660,
},
["Rametto di Lycara"] = {
330666,
330668,
},
["Cosmetic - Hold Lantern - (Venthyr, Right Hand)"] = {
330667,
},
["Strana Scheggia di Rovo"] = {
330670,
},
["Detonatore di Pecore a Distanza"] = {
330671,
330674,
},
["Denti Venati di Sangue"] = {
330672,
330673,
},
["Detonazione Pecora"] = {
330675,
},
["Teleport (Exit Vehicle) [DNT]"] = {
330688,
},
["Fire Venthyr Missile Cover"] = {
330690,
},
["Ride (Tauren) [DNT]"] = {
330691,
347764,
},
["Cosmetic Venthyr Missile"] = {
330692,
},
["Morbo Decadente"] = {
330700,
},
["Paura Crescente"] = {
330701,
330704,
330727,
},
["Feccia Decadente"] = {
330703,
},
["Ping Wracked Scout"] = {
330707,
},
["Rilascio Preda"] = {
330710,
330719,
330731,
330791,
331113,
331919,
1252809,
},
["Apprendimento Illusione di Trasmogrificazione"] = {
330714,
},
["Divoramento Venthyr Cover"] = {
330715,
},
["Furto della Lancia"] = {
330717,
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
["Sostituzioni Animazione"] = {
330756,
},
["Drust Magic Dissipate (DNT)"] = {
330758,
330760,
},
["Summon Niya  (DNT)"] = {
330769,
},
["Immortalità"] = {
330770,
},
["Summon Niya (DNT)"] = {
330771,
331841,
},
["Filatterio del Lich"] = {
330772,
330782,
330952,
},
["Tumulto Interiore"] = {
330776,
330777,
330778,
330779,
330799,
330879,
348411,
},
["Carcassa Melmosa"] = {
330785,
330786,
340702,
341022,
},
["Assalti Aerei"] = {
330793,
330795,
330808,
330811,
330813,
},
["Set: Stoffa del Pretendente Terrificante"] = {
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
["Set: Cuoio del Pretendente Terrificante"] = {
330801,
330802,
},
["Set: Maglia del Pretendente Terrificante"] = {
330803,
330805,
},
["Set: Piastre del Pretendente Terrificante"] = {
330806,
330807,
},
["Kill Credit: Broken Mirror Restored"] = {
330809,
},
["Passo di Fantasma"] = {
330814,
330816,
330817,
330895,
1238129,
},
["Teletrasporto: Stanza Dimenticata"] = {
330818,
},
["Teletrasporto: Rifugio Ammantato"] = {
330819,
},
["Evocazione Nemici dell'Equalizzatore d'Animum"] = {
330820,
330834,
},
["Set: Piastre del Pretendente Sinistro"] = {
330823,
330824,
},
["Set: Maglia del Pretendente Sinistro"] = {
330825,
330826,
},
["Set: Cuoio del Pretendente Sinistro"] = {
330827,
330828,
},
["Set: Stoffa del Pretendente Sinistro"] = {
330829,
330830,
},
["Evocazione: Skoldus"] = {
330832,
},
["Grazia dei Kyrian"] = {
330833,
},
["Set: Piastre del Pretendente Famigerato"] = {
330835,
330836,
},
["Set: Maglia del Pretendente Famigerato"] = {
330837,
330838,
},
["Set: Cuoio del Pretendente Famigerato"] = {
330839,
330840,
},
["Set: Stoffa del Pretendente Famigerato"] = {
330841,
330842,
},
["Evocazione: Entrata"] = {
330844,
},
["Condotti Sovraccaricati"] = {
330847,
330849,
},
["Passi Sbagliati"] = {
330848,
347218,
347219,
},
["Congelamento Strisciante"] = {
330855,
330858,
330860,
330888,
},
["Trucchi della Caccia Selvaggia"] = {
330856,
},
["Evocazione: Pipistrello Volato Via"] = {
330857,
},
["Raffica di Dardi Necrotici"] = {
330868,
},
["Gelo Spirituale"] = {
330875,
},
["Remornia P3 Transition"] = {
330881,
330882,
330885,
},
["[DNT] Sneaky"] = {
330883,
},
["Emersione Ekfora"] = {
330886,
},
["[DNT] Ping - Mevix"] = {
330887,
},
["Evocazione: Immagine di Kaal"] = {
330892,
},
["Offuscamento Penetrante Finto"] = {
330893,
},
["Strada delle Prove"] = {
330896,
},
["Teletrasporto: Cima"] = {
330902,
343197,
},
["Scarabeo Legnomarcio"] = {
330904,
330906,
},
["Theater of Pain - Teleporter to the Top Cosmetics"] = {
330908,
},
["Corruzione della Magia"] = {
330913,
331001,
331058,
332140,
335509,
335511,
335536,
},
["Fiasca dei Bagliori di Mezzanotte"] = {
330915,
330916,
},
["Send Kill Messages to Flyers"] = {
330917,
},
["Maschera Infuriata"] = {
330919,
333790,
342869,
342870,
342871,
},
["Scarica di Corruzione della Magia"] = {
330922,
},
["Cosmetic - Explode, then Burn (4 seconds) (Small)"] = {
330925,
},
["[DNT] Cancel Kyrian Assault"] = {
330928,
},
["Attivazione Custode delle Anime"] = {
330929,
},
["Set: Piastre del Gladiatore Corrotto"] = {
330932,
},
["Set: Maglia del Gladiatore Corrotto"] = {
330933,
},
["Set: Cuoio del Gladiatore Corrotto"] = {
330934,
},
["Set: Stoffa del Gladiatore Corrotto"] = {
330935,
},
["Assalto Intralciante"] = {
330940,
1295601,
},
["Fenditura Gelida"] = {
330953,
330954,
330956,
341854,
},
["Scheggia di Freddanima"] = {
330958,
},
["Passi Grandiosi"] = {
330960,
},
["Pazzi Danzanti"] = {
330964,
346826,
346827,
346830,
346846,
346856,
},
["Brigata del Castellano"] = {
330965,
346788,
346795,
346796,
},
["Salto dal Piedistallo"] = {
330974,
},
["Spore Vincolanti"] = {
330976,
336326,
1261306,
1261309,
},
["Draining (DNT)"] = {
330977,
331053,
},
["Servi Dragatori"] = {
330978,
},
["Epurazione dell'Orgoglio"] = {
330980,
},
["Theater of Pain Abom Small RP Jump Charge"] = {
330981,
},
["Set Myskia Taplist"] = {
330983,
},
["Portatore di Semebrado"] = {
330984,
},
["GGO - Test Spell - Dissolve"] = {
330985,
},
["Fase Tranquilla"] = {
330990,
},
["Temp Phase Aura"] = {
330991,
},
["Evocazione: Pretore Recuperato"] = {
330994,
330995,
},
["Summoned Salvaged Praetor - Abandon Vehicle"] = {
330996,
342879,
},
["FA7-INC3"] = {
330997,
331007,
},
["Ritorno in Pista"] = {
331004,
},
["Schifoloso"] = {
331008,
331123,
331125,
},
["Infuriamorbo"] = {
331011,
},
["Counterspell (DNT)"] = {
331013,
331059,
332136,
332143,
},
["Esantema Ribollente"] = {
331016,
},
["Terrore Manifesto"] = {
331017,
331018,
331019,
340759,
},
["Dama Inerva Venascura"] = {
331022,
},
["Richiamo Peccatore"] = {
331023,
331391,
},
["Pretore Recuperato"] = {
331024,
331099,
},
["[DNT] Generic - Dark Kyrian Beam Channel Reverse on Stalkers"] = {
331027,
},
["Vehicle: Fake Treasure Chest [DNT]"] = {
331033,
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
["Destroy All Books (JDA)"] = {
331041,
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
["Piumaggio Esplosivo"] = {
331066,
},
["Lancio Appiccicoso"] = {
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
["Evocazione: Maestro di Spade Mevix"] = {
331101,
},
["Evocazione: Secutor Mevix"] = {
331102,
},
["Soulfused Construct - Abandon Vehicle"] = {
331104,
},
["Costrutto Animafusa"] = {
331105,
331106,
331107,
331208,
332280,
},
["Rivestimento Viscido"] = {
331108,
331479,
446483,
452133,
1233890,
},
["Test Swim Animation 02"] = {
331109,
},
["Cancel Soulweb"] = {
331112,
},
["Essenza di Selvarden"] = {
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
["Rapporto da Tranciacolle"] = {
331118,
},
["Rapporto dalla Barricata Dranosh'ar"] = {
331121,
},
["GGO - Test Spell - Vertical Impact"] = {
331124,
},
["Schifolosissimo"] = {
331126,
331127,
},
["Manifestazione dell'Ira"] = {
331129,
331130,
331131,
},
["Trucco del Viticcio"] = {
331132,
331142,
331723,
},
["Scala +180%"] = {
331136,
},
["Distruzione Barriere"] = {
331138,
334135,
},
["[DNT] Ping: Out of Formation"] = {
331141,
},
["Apply Personal Phase"] = {
331144,
},
["Assassino di Boggart"] = {
331147,
},
["Tormento: Occhio di Skoldus"] = {
331148,
331226,
331228,
331229,
},
["Tormento: Forze Divisive"] = {
331149,
331175,
331176,
331219,
},
["Bomba delle Radici"] = {
331150,
331257,
},
["Tormento: Soffio dei Cuorfreddo"] = {
331151,
},
["Castigo a Cascata"] = {
331152,
331157,
331234,
},
["Tormento: Echi di Mort'regar"] = {
331153,
},
["Tormento: Vigore dei Bastioni Superiori"] = {
331154,
},
["Potenza Traumatica"] = {
331160,
},
["Grosso Pugno Blu"] = {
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
["Rapporto dal Presidio Lungosguardo"] = {
331171,
},
["Falling FX"] = {
331178,
},
["Mirino Penetrante"] = {
331183,
342707,
},
["Barbigli d'Ossa"] = {
331185,
},
["Ratto Fifone"] = {
331194,
331195,
331196,
},
["Braci della Forgia dell'Anima"] = {
331197,
331269,
336745,
336746,
},
["|CFF34ccebCaotica|R"] = {
331198,
332259,
},
["|CFF34ccebPulita|R"] = {
331199,
332260,
},
["|CFFdb453dSicura|R"] = {
331200,
332261,
},
["|CFFdb453dPericolosa|R"] = {
331201,
332262,
},
["|CFF1b8729Modesta|R"] = {
331202,
332263,
},
["|CFF1b8729Decadente|R"] = {
331203,
332264,
},
["|CFFfbdd52Rilassante|R"] = {
331204,
332266,
},
["|CFFfbdd52Entusiasmante|R"] = {
331205,
332267,
},
["|CFFfb95ffInformale|R"] = {
331206,
332268,
},
["|CFFfb95ffFormale|R"] = {
331207,
332269,
},
["Carica Sconsiderata"] = {
331212,
339067,
339068,
339069,
1217300,
1217301,
1217302,
1217303,
},
["Pena Condivisa"] = {
331217,
},
["Adjust World State: Timer (JDA)"] = {
331221,
},
["Risolutezza Demoniaca"] = {
331227,
},
["[DNT] Kyrian AoE Heal"] = {
331231,
352521,
},
["[DNT] Generic - Flying Kyrian Channel Omni (Maw)"] = {
331233,
},
["Malfunzionamento..."] = {
331239,
331244,
331247,
331250,
331326,
469575,
},
["Connessione Profonda"] = {
331249,
331251,
342079,
},
["Echo of Carnage Spell Picker"] = {
331252,
},
["Prospettiva di Kleia"] = {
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
["Individuatore dei Demoni di Pietra"] = {
331263,
},
["Third Totem Conversation"] = {
331264,
},
["Fourth Totem Conversation"] = {
331265,
},
["Segnalatore d'Animum"] = {
331266,
},
["[DNT] Phase Shift Aura"] = {
331267,
},
["Finale di Nathanos"] = {
331268,
},
["Kill Credit: Redelav Location"] = {
331272,
},
["Kill Credit: Chalice Location"] = {
331273,
},
["Guardia Indistruttibile"] = {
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
["Pece Esplosiva"] = {
331287,
},
["Estrazione del Pozzo delle Anime"] = {
331291,
},
["Ping Fae Rider"] = {
331294,
},
["Piuma degli Indegni"] = {
331296,
331297,
},
["Martellaccio Stigio"] = {
331312,
},
["[DNT] tjs test"] = {
331313,
},
["Impatto Distruttivo"] = {
331314,
332969,
},
["Raffica Selvaggia"] = {
331316,
331319,
331320,
},
["Korayn in Movimento"] = {
331317,
},
["Cancel Korayn on the Move"] = {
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
["Sputo della Morte"] = {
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
["Mangime Pietrificato"] = {
331338,
331339,
331350,
},
["Spazzata della Piaga"] = {
331340,
},
["Apparizione Anima Imprigionata"] = {
331342,
},
["Anime Munifiche"] = {
331345,
},
["Frenesia Inarrestabile"] = {
331347,
},
["Apparizione Anima Sepolta"] = {
331348,
},
["Riserva dell'Ambasciatore"] = {
331354,
},
["Credit: Deliver Message"] = {
331364,
},
["Sigillo di Skoldus"] = {
331367,
331368,
},
["Blocco di Animacciaio"] = {
331370,
331430,
},
["Spirito Rivitalizzante"] = {
331375,
},
["Raffica di Dardi Spettrali"] = {
331377,
},
["Kyrestia la Primogenita"] = {
331378,
},
["Livello di Pulizia"] = {
331380,
336477,
},
["Scivolato"] = {
331381,
338762,
391295,
},
["Livello di Pericolosità"] = {
331382,
},
["Livello di Decadenza"] = {
331383,
},
["Livello di Entusiasmo"] = {
331384,
},
["Livello di Formalità"] = {
331385,
336486,
},
["Potere del Monaco"] = {
331386,
},
["Rinforzo Abominevole"] = {
331389,
},
["Piume di Cento Stormi"] = {
331390,
},
["[DNT] Scene: Sylvanas and Anduin"] = {
331392,
331393,
},
["Condensatore Instabile"] = {
331396,
331398,
},
["Coltre Evasiva"] = {
331401,
},
["Piccolo Eddie"] = {
331403,
331427,
331437,
331438,
},
["Camuffamento da Costrutto"] = {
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
["Prova del Personaggio Sangue e Gloria"] = {
331408,
},
["Air Phase"] = {
331409,
},
["GGO - Test Breath - Channel"] = {
331410,
},
["Compassione, Lama dell'Umiltà"] = {
331413,
331423,
331707,
334831,
},
["Bomba del Costrutto"] = {
331414,
339009,
},
["Credit: Final RP"] = {
331417,
},
["Controllo di Sicurezza dell'Area"] = {
331425,
},
["Tecnica della Tigre Impetuosa"] = {
331426,
},
["Bocciolo Rimbalzino"] = {
331428,
333748,
},
["Calcio al Piccolo Eddie"] = {
331429,
331435,
},
["Assalti della Tigre Scattante"] = {
331431,
},
["Raccolta Stigia Fusa"] = {
331434,
},
["Bracciali Fortificati"] = {
331439,
},
["[DNT] Ping: Despawn Scene Actors"] = {
331441,
},
["Dinastia Celestiale"] = {
331442,
331446,
},
["Initial Maze Hint Conversation"] = {
331443,
},
["Richiamo del Piccolo Eddie"] = {
331444,
},
["Lama Runica Brillante"] = {
331445,
331795,
},
["Propensione Demoniaca"] = {
331447,
},
["Reclamo Runa"] = {
331450,
331567,
},
["Apparizione Granulo della Morte"] = {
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
["Specchio Amplificante"] = {
331455,
331461,
},
["Distruzione Contenitore d'Animum"] = {
331456,
},
["Finestra di Passi di Danza"] = {
331458,
343903,
},
["Apparizione Stigia Fusa"] = {
331459,
331468,
331867,
},
["Puzzolente"] = {
331462,
470373,
470376,
1218064,
},
["Cristallo Annebbiato"] = {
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
["Borsa di Occhi di Rattofauce"] = {
331476,
331477,
},
["Respiro Strano"] = {
331478,
},
["Sfregio Elegante"] = {
331480,
331683,
},
["Nube Malata"] = {
331483,
331484,
331485,
331502,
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
["Ora Più Oscura"] = {
331492,
331493,
331497,
337539,
},
["Carica Valorosa"] = {
331494,
331495,
331496,
331498,
},
["Sigillo di Lucidità"] = {
331499,
331500,
331501,
331551,
331553,
},
["Devos"] = {
331505,
},
["Rimozione Culla Spiritica"] = {
331509,
},
["Tecnica dei 36 Punti di Pressione"] = {
331511,
},
["Stivaletti dei Pugni a Vuoto"] = {
331512,
387638,
392982,
},
["Potenziamento Custode delle Anime"] = {
331516,
331571,
},
["Chiamata dei Cavalieri"] = {
331519,
},
["[DNT] Event: Sylvanas/Jailer"] = {
331522,
},
["Indennizzo"] = {
331527,
345811,
},
["Dosaggio Corrosivo"] = {
331528,
331535,
331536,
},
["Calcio Meritato"] = {
331529,
},
["Lamatossica"] = {
331530,
},
["Recipiente Sovraccarico"] = {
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
["ESPLOSIONE!"] = {
331543,
},
["Chiave della Gabbia"] = {
331545,
},
["Cage Opened [DNT]"] = {
331546,
},
["Costrutto d'Animum"] = {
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
["Colpa Irragionevole"] = {
331573,
},
["Dispersione Nebbie"] = {
331574,
331578,
},
["Agente del Caos"] = {
331576,
331866,
338836,
},
["Stivaletti Stravaganti"] = {
331577,
331868,
346035,
},
["Amici di Basso Profilo"] = {
331579,
},
["Preparazione Impegnativa"] = {
331580,
},
["Imbarazzi Familiari"] = {
331582,
},
["Duellante Impavido"] = {
331584,
382904,
384305,
},
["Concentrazione Animum"] = {
331585,
339522,
339525,
339527,
},
["Cercaguai"] = {
331586,
331939,
},
["[DNT] Event: Souls"] = {
331587,
},
["Immagine Speculare: Danzanebbia Regale"] = {
331591,
},
["Bruciatura Anime"] = {
331592,
331604,
},
["Calpestamento Larva"] = {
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
["Stendardo Opprimente"] = {
331603,
331606,
331613,
331618,
},
["[DNT] Purge Pride"] = {
331608,
},
["Filtro del Forgialita"] = {
331609,
332328,
333882,
333940,
},
["Additivo Caricato"] = {
331610,
332336,
},
["Morse di Animacciaio"] = {
331611,
332505,
332506,
332507,
},
["Nucleo del Globo Vagante Scintillante"] = {
331612,
332423,
},
["Schema d'Impatto"] = {
331620,
331622,
383696,
},
["busted chain spell"] = {
331628,
},
["Larva in Fiamme"] = {
331629,
331631,
331632,
},
["Esibizione Oscura"] = {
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
["Commento"] = {
331640,
},
["Mappa Stellare della Costellazione"] = {
331641,
},
["Birra Toccata dalla Morte"] = {
331647,
331649,
},
["Capriole del Chi Fluente"] = {
331650,
331652,
347703,
},
["Campioni Amplificati"] = {
331654,
},
["Colpo dell'Eleganza"] = {
331655,
},
["Carry Basket (Drust) With Kneeling"] = {
331658,
},
["Karma Negativo"] = {
331660,
},
["Conoscenza Rubata"] = {
331661,
331664,
331666,
331678,
364900,
},
["Tigri Rotolanti"] = {
331663,
331665,
},
["Statue della Tigre e della Gru"] = {
331667,
346004,
},
["Stile della Gru"] = {
331673,
443572,
446260,
446264,
},
["Distruzione Nucleo Forgianima"] = {
331674,
331732,
},
["Raduno Rinforzi"] = {
331675,
331701,
1259635,
},
["Ghigliottina Fatale Volante"] = {
331679,
394923,
},
["Enchant Visual - Test - GGO"] = {
331680,
},
["Clear Out Remaining Forsworn"] = {
331685,
},
["Maintain: Featherlight"] = {
331686,
},
["Evocazione: Piumaleggera"] = {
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
["Lettera Scarlatta"] = {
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
["Cancel Maintain Featherlight"] = {
331715,
},
["Tiro di Disturbo"] = {
331717,
331719,
},
["Inevitabilità (Azzeramento Minaccia)"] = {
331722,
},
["Piumaggio Resiliente"] = {
331725,
337697,
338019,
},
["Rigenerazione Materiali"] = {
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
["Tiro Traditore"] = {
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
["Grande Rivelazione"] = {
331737,
366518,
366565,
},
["Catacomb Dungeon - General Draven Orders Z'rali Pickup, Kaal interjects"] = {
331738,
},
["Scatto d'Ira Disarcionante"] = {
331743,
331745,
},
["Prova di Fede"] = {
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
["Dono Puriano"] = {
331760,
},
["Scudo Necrotico"] = {
331762,
339291,
347064,
1280264,
},
["Catene della Custode"] = {
331763,
},
["Return Tea Set [DNT]"] = {
331764,
},
["[DNT] Summon Burdens Periodic"] = {
331768,
},
["Creazione Chiave"] = {
331769,
341952,
363038,
},
["Anima Diverter Quest Flagging"] = {
331770,
331771,
},
["Diverter Weather Aura - Bastion - 1"] = {
331772,
},
["Diverter Weather Aura - Ardenweald  - 1"] = {
331773,
},
["Utilizzo Pretore Sinistro"] = {
331774,
},
["Utilizzo Pretore Destro"] = {
331775,
},
["Arrivo del Personaggio al Boss"] = {
331777,
},
["Assalto del Cordoglio"] = {
331778,
331779,
331781,
},
["In sella ad Alalacera"] = {
331780,
},
["Convocazione della Perdita"] = {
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
["Scatto dell'Esecutore"] = {
331796,
331799,
331802,
},
["Convocazione del Dolore"] = {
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
["Detonazione Luminosa"] = {
331812,
},
["Massacro Divino"] = {
331813,
331814,
331815,
331817,
},
["Arrivo Principe"] = {
331816,
},
["Credit - Matyas Journal Found Credit  [DNT]"] = {
331821,
},
["Gemma Tempestosa Turbinante"] = {
331823,
331825,
},
["Capriola a Valanga"] = {
331826,
331828,
331829,
},
["Inseguimento Draven"] = {
331827,
},
["Colpito dal Calcio Volante"] = {
331830,
331831,
},
["Equilibrio dello Yak"] = {
331834,
331835,
},
["Lancio Spora"] = {
331838,
},
["Rilascio Cestino"] = {
331839,
},
["Focus dell'Animum"] = {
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
["Scarica Radiosa"] = {
331845,
},
["B4U"] = {
331846,
331847,
},
["Ping 10 (DNT)"] = {
331848,
},
["Canzone Calmante"] = {
331852,
331904,
331905,
345812,
346013,
},
["Primo Giocattolo Trovato"] = {
331857,
},
["Secondo Giocattolo Trovato"] = {
331858,
},
["Terzo Giocattolo Trovato"] = {
331859,
},
["Quarto Giocattolo Trovato"] = {
331860,
},
["Quinto Giocattolo Trovato"] = {
331861,
},
["Sesto Giocattolo Trovato"] = {
331862,
},
["Spira Suprema del Teschio"] = {
331865,
},
["Fregio dei Silfi della Notte"] = {
331869,
},
["Tocco della Piaga"] = {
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
["Vista dell'Orrore"] = {
331895,
331925,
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
["Gancio della Morte"] = {
331916,
331917,
350557,
},
["Tomo della Scherma"] = {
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
["Supersforzo"] = {
331931,
331959,
334974,
390283,
1242078,
1282554,
},
["Avversario"] = {
331934,
},
["Amalgama del Peccato"] = {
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
["Ambizione Crescente"] = {
331960,
332265,
},
["Ira di Aliothe"] = {
331961,
331964,
},
["DNT WIP"] = {
331973,
},
["Pozione di Cura dell'Anima"] = {
331974,
},
["Pozione di Mana dell'Anima"] = {
331978,
},
["Bonus Happiness: +10 [DNT]"] = {
331979,
},
["Theater of Pain Dungeon Intro Conversation"] = {
331981,
},
["Ferita Debilitante"] = {
331982,
333703,
333709,
},
["Ping 20 (DNT)"] = {
331983,
},
["Sputabile"] = {
331984,
331995,
},
["Reflection of Guilt Cosmetic Missile"] = {
331985,
},
["Catene della Soppressione"] = {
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
["Bombardamento a Grappolo"] = {
331992,
332150,
336231,
340051,
},
["Theater of Pain Wing Boss Defeated Conversation 01"] = {
332000,
},
["Pozione Mostruosa"] = {
332001,
332004,
},
["Divoramento Fantaplasma"] = {
332002,
333527,
},
["Theater of Pain Wing Boss Defeated Conversation 02"] = {
332003,
},
["[DNT] Validated Accept Conversation"] = {
332005,
},
["Canto Funebre dell'Evocanebbie"] = {
332077,
},
["Marcia dell'Evocanebbie"] = {
332078,
},
["Ballata dell'Evocanebbie"] = {
332079,
},
["Theater of Pain Wing Boss Defeated Conversation 03"] = {
332080,
},
["Bile Dissolvente"] = {
332082,
},
["Ciclo Autopulente"] = {
332084,
},
["Blocco Sacro"] = {
332121,
},
["Horrorscape - TESTING"] = {
332131,
332132,
},
["Pietra del Peccato Sgretolata"] = {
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
["Inizio Scontro"] = {
332151,
},
["Scontro Fallito"] = {
332152,
},
["Theater of Pain Lich Boss Approach Conversation"] = {
332154,
},
["Fili Aggiuntivi"] = {
332158,
},
["Fame di Fantaplasma"] = {
332159,
},
["[DNT] Horse FX"] = {
332161,
},
["Pietra Famelica"] = {
332163,
348768,
},
["[DNT] Platform Pet Saver"] = {
332166,
},
["Catalizzatore d'Animum"] = {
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
["Carica Lanciata"] = {
332180,
332254,
332289,
332293,
332399,
332442,
},
["Voracità di Massa"] = {
332181,
332273,
332292,
},
["[DNT] Necro Zone End Ping"] = {
332182,
},
["Collasso Strutturale"] = {
332184,
332810,
332811,
332812,
332814,
332815,
332817,
},
["Pugnale Sporco di Sangue"] = {
332185,
332192,
},
["Borsa Gracidante"] = {
332186,
332611,
},
["Morte del Personaggio"] = {
332187,
332188,
332189,
332193,
},
["Equipaggiamento dell'Isola dell'Esilio"] = {
332194,
},
["Theater of Pain Mordretha RP Conversation"] = {
332195,
},
["Collasso delle Fondamenta"] = {
332197,
332241,
},
["Morte e Disperazione"] = {
332199,
335177,
},
["Cristallo della Dislocazione Perpetua"] = {
332200,
},
["Scheggia Fumante del Teletrasporto"] = {
332201,
332205,
348403,
},
["Modretha Cosmetic Spawn"] = {
332202,
332203,
},
["Canzoni e Danze"] = {
332204,
},
["Fiala di Sangue Corrotto"] = {
332206,
332207,
},
["Ring Visual"] = {
332209,
345617,
389796,
},
["Riecheggiatore Galoppante"] = {
332210,
332218,
},
["Catena di Gargon Arrugginita"] = {
332211,
},
["Emettitore Occulto"] = {
332212,
},
["Crema da Viso Luccicante"] = {
332214,
},
["Ring Credit"] = {
332215,
345618,
},
["Cancel: Everything"] = {
332221,
},
["Cancel: Bird vehicle [DNT]"] = {
332222,
},
["Clear Z'rali"] = {
332226,
},
["[DNT] Ping Mevix"] = {
332227,
},
["Name Override"] = {
332229,
},
["Post Gorechop Teleport"] = {
332230,
},
["Offensiva Aerea"] = {
332231,
332233,
332237,
332238,
332249,
332279,
},
["Olio Essenziale"] = {
332232,
332234,
},
["Squeak!"] = {
332235,
},
["Portapoltiglia"] = {
332236,
},
["Evocazione: Silvar"] = {
332240,
335579,
},
["Cervo delle Rune Foglialosca"] = {
332243,
},
["Cervo delle Rune del Risvegliatore"] = {
332244,
},
["Cervo delle Rune Invernale"] = {
332245,
},
["Cervo delle Rune Foglialosca Incantato"] = {
332246,
},
["Cervo delle Rune del Risvegliatore Incantato"] = {
332247,
},
["Cervo delle Rune Invernale Incantato"] = {
332248,
},
["Cavalcatore Brumaluce"] = {
332252,
},
["Falenarden Battivespro"] = {
332256,
},
["[DNT] Kel'Thuzad Kyrian Ping"] = {
332258,
},
["Attivatore Salto"] = {
332270,
},
["Sparizione (con Ritardo)"] = {
332271,
},
["Valutazione Debolezza"] = {
332272,
},
["Teletrasporto: Fauce"] = {
332274,
},
["|CFFfbdd52Felicità Bonus|R"] = {
332276,
},
["|CFF34ccebTempo Bonus|R"] = {
332277,
},
["Ragnatela della Stirpe"] = {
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
["Essenza Divorata"] = {
332291,
1262534,
},
["Assalti Affamati"] = {
332294,
332296,
},
["Fame Crescente"] = {
332295,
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
["Aliante dello Struzzo dei Cieli"] = {
332308,
342503,
},
["Benedizione del Cavalcasole"] = {
332309,
},
["Prossimità Rovente"] = {
332311,
341599,
341600,
},
["[DNT] Scouting Marker"] = {
332312,
},
["Assassini della Stirpe"] = {
332313,
333439,
333440,
333441,
},
["Raccolta Granulo della Morte"] = {
332315,
},
["Mietitore d'Ossa"] = {
332316,
},
["Urto Distruttivo"] = {
332318,
332358,
332845,
347761,
},
["Kill Credit: Barrier"] = {
332322,
},
["In Between LightParam (Oribos to Bastion)"] = {
332323,
},
["Visualizzazione Tormento di Thrall"] = {
332324,
},
["Ping Sylvar"] = {
332325,
332555,
344065,
},
["Sacrificio Devoto"] = {
332329,
332699,
},
["Pavoneggiamento"] = {
332338,
472693,
},
["Andatura Pavoneggiante"] = {
332339,
},
["Richiamo d'Accoppiamento"] = {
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
["Caccia Selvaggia"] = {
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
["Soffio del Draco Antico"] = {
332365,
332366,
332531,
332773,
},
["Drago del Ghiaccio Spettrale"] = {
332367,
},
["Misty Forest Screen FX"] = {
332368,
},
["Stealth Targeter"] = {
332369,
},
["Danni Furtivi"] = {
332370,
},
["Rilascio Mojo"] = {
332371,
},
["Individuazione Animum"] = {
332377,
332383,
332392,
346205,
},
["Respinta Fuori dai Confini dell'Arena"] = {
332378,
345665,
},
["Richiamo Abilità: Apparizione Maligna"] = {
332380,
332381,
332382,
},
["Richiamo Abilità: Schianto della Piaga"] = {
332384,
332385,
332386,
},
["Richiamo Abilità: Affondo di Poltiglia"] = {
332389,
332391,
332395,
},
["Globo dell'Animum"] = {
332390,
332393,
332402,
338938,
338952,
342651,
},
["Mantotela"] = {
332397,
},
["Sfida Infranta"] = {
332398,
},
["Mangiatore di Anime del Gladiatore Peccatore"] = {
332400,
},
["Vestigia di Speranza"] = {
332401,
},
["[DNT] Teleport Maw"] = {
332405,
},
["Perle della Preghiera Profanate"] = {
332407,
},
["Medaglione Alato"] = {
332409,
},
["Respinta Fuori dai Confini del Sentiero Introduttivo"] = {
332411,
},
["Detonazione d'Animum Instabile"] = {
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
["Scambio Zelante"] = {
332427,
},
["Posizione Scomoda"] = {
332428,
},
["Annientamento Concentrato"] = {
332430,
348757,
},
["Ali di Baccaluna"] = {
332434,
},
["In Between LightParam (Bastion to Oribos)"] = {
332438,
},
["Fondamenta Pericolanti"] = {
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
["Grab Ara'lon (DNT)"] = {
332454,
},
["Tauralus da Guerra"] = {
332455,
},
["Tauralus della Piaga Corrotta"] = {
332456,
},
["Tauralus Zoccolo Osseo"] = {
332457,
},
["Tauralus Prescelto"] = {
332460,
},
["Eco di Dresaelus"] = {
332461,
348957,
},
["Tauralus da Guerra Corazzato"] = {
332462,
},
["Tauralus della Piaga Corrotta Corazzato"] = {
332464,
},
["Tauralus Zoccolo Osseo Corazzato"] = {
332466,
},
["Tauralus Prescelto Corazzato"] = {
332467,
},
["Tagli Sferzanti"] = {
332473,
332499,
332503,
332752,
332768,
332771,
},
["Energia Ammorbata"] = {
332474,
},
["Teletrasporto: da Oribos a Orgrimmar"] = {
332475,
1282337,
},
["Ping Theotar"] = {
332476,
},
["Zannacruenta Dorsoinfermo"] = {
332478,
},
["Squartaspine"] = {
332480,
},
["Balzo della Nuvola"] = {
332481,
338298,
},
["Cinghiale Scheletrico della Fendiossa"] = {
332482,
},
["Zannacruenta Vivace"] = {
332484,
},
["Horn Fall (DNT)"] = {
332485,
332488,
},
["Teletrasporto: da Oribos a Roccavento"] = {
332487,
},
["Hold the Horn (DNT)"] = {
332491,
},
["Richiamo della Caccia Selvaggia"] = {
332492,
337361,
345119,
347742,
},
["Holding Chalices [DNT]"] = {
332493,
},
["Bramosia dell'Animum"] = {
332497,
},
["Consumo Animum"] = {
332498,
},
["Schiaffo di Pinna"] = {
332500,
},
["Trasformato"] = {
332508,
350162,
},
["Calibrazione..."] = {
332509,
},
["[DNT] Soothe Spell Override"] = {
332511,
},
["Individua Invisibilità Missione 5"] = {
332512,
},
["Chiamata all'Azione di Bron"] = {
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
["Armatura d'Animum del Centurione"] = {
332516,
},
["Terreno dei Morti"] = {
332517,
332523,
335180,
348761,
},
["[DNT] Push Mount to Taplist"] = {
332518,
},
["Granbalzo della Nuvola"] = {
332522,
338301,
},
["Raccolta Manufatti"] = {
332524,
},
["Cannone d'Animum"] = {
332525,
356100,
},
["Dardo Rivitalizzante"] = {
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
["Cattura Rana"] = {
332530,
},
["Fermezza Sconfinata"] = {
332532,
},
["Incensiere Forgianima"] = {
332534,
332536,
},
["Redini Toccate d'Anima"] = {
332539,
},
["Antica Ordinanza"] = {
332540,
},
["Essenza Radiosa"] = {
332541,
},
["Fermaglio di Animacciaio"] = {
332542,
},
["Pozza Entropica"] = {
332543,
350242,
},
["Anello della Liberazione"] = {
332545,
},
["Animazione Armamenti"] = {
332546,
332547,
},
["Bile Necromantica"] = {
332548,
},
["PvP Mechanic Boss Emote"] = {
332549,
},
["Tocco dell'Anima"] = {
332550,
},
["Hurl Spear 01 (DNT)"] = {
332553,
332554,
},
["Dismount and Update Interactions"] = {
332556,
},
["Infliggere Agonia"] = {
332560,
},
["Pietre del Peccato"] = {
332563,
},
["Patrol [DNT]"] = {
332564,
},
["Patrol: Proc [DNT]"] = {
332565,
},
["Lancia Inchiodante"] = {
332568,
332569,
},
["Vesti del Lich"] = {
332573,
},
["Cassa Manomessa"] = {
332575,
332577,
437334,
437338,
437391,
437392,
437421,
437501,
437542,
437593,
},
["Succo della Crescita Ossea"] = {
332578,
332580,
},
["Mark of Humiliity / Knowledge: Quest Accept Conversation"] = {
332583,
},
["Lama Insaziabile"] = {
332584,
377637,
},
["Scherno"] = {
332585,
355236,
355238,
355240,
1232507,
},
["Credit: Talk to Te'zan [DNT]"] = {
332586,
},
["Rituale Stigio"] = {
332591,
353760,
},
["Teoria della Giustizia"] = {
332592,
},
["[DNT] Kill Them All Ping"] = {
332593,
},
["Trasformazione Falenarden"] = {
332595,
332596,
},
["Sinstone Stories [DNT]"] = {
332597,
},
["Brezza Rigenerante"] = {
332599,
},
["Credit Trigger Visual"] = {
332604,
},
["Consapevolezza Penetrante"] = {
332610,
},
["Nube di Allergeni"] = {
332613,
},
["Impeto di Pestilenza"] = {
332614,
332615,
332616,
332617,
348159,
},
["Dolore Frantumante"] = {
332619,
332620,
332621,
332626,
333223,
339148,
},
["Pedaggio Mortale"] = {
332627,
},
["Fionda dell'Inseguitore"] = {
332628,
},
["Colpo di Grazia a Una Mano"] = {
332631,
},
["Elevator Hook Visual"] = {
332632,
},
["Ride Meat Hook Pet Saver"] = {
332633,
},
["Utilizzo Gancio per Carne"] = {
332634,
},
["Abandon Meat Hook"] = {
332637,
},
["Abandon Meat Hook Jump Charge"] = {
332638,
},
["Luce del Gancio per Carne"] = {
332641,
},
["Polvere Onirica"] = {
332642,
417860,
},
["Tentazione di Massa"] = {
332643,
337587,
},
["Glide Home Trigger Visual"] = {
332644,
},
["Respiro Ammorbato"] = {
332646,
},
["Incantesimi di Fuocogelo"] = {
332651,
},
["Incantesimo di Gelo"] = {
332652,
332653,
},
["Incantesimo di Fuoco"] = {
332654,
332655,
},
["Sputo della Chimera"] = {
332657,
332658,
332659,
338933,
},
["Clear Ember Blast Targeting"] = {
332663,
},
["Abandon Meat Hook Cancel Pet Saver"] = {
332667,
},
["Combattimento Glorioso"] = {
332670,
},
["Ping Storage Warden"] = {
332677,
},
["Avvicinamento Boss"] = {
332680,
},
["Cosmetic Draw Back In"] = {
332681,
},
["Detonazione Devastante"] = {
332683,
332963,
332989,
359856,
359868,
359869,
364138,
385930,
404496,
},
["Araldo della Piaga"] = {
332685,
332688,
352135,
352136,
390175,
390178,
},
["Fardello del Pentimento"] = {
332686,
336388,
336404,
},
["Benda del Compagno Caduto"] = {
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
["Forza di Movimento"] = {
332716,
},
["Taglio degli Indegni"] = {
332717,
},
["Slime Visual"] = {
332718,
},
["Credit: Talk to Moonberry [DNT]"] = {
332719,
333043,
},
["Detonazione Malefica"] = {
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
["Colpo alla Barriera"] = {
332722,
},
["Bottom Barrier Visual"] = {
332726,
345061,
354135,
},
["Feccia Debilitante"] = {
332731,
},
["Vendetta Alimentata"] = {
332733,
332738,
332741,
332765,
},
["Lenti del Razziabuio"] = {
332739,
},
["Abom Trash Missile Gauntlet Target Aura"] = {
332743,
},
["Infettato!"] = {
332748,
344401,
},
["Interact (Summon Wicklick) [DNT]"] = {
332751,
},
["Tattiche Superiori"] = {
332753,
332922,
332926,
},
["Corpo Indistruttibile"] = {
332755,
},
["Capo della Spedizione"] = {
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
["Detonazione Decimante"] = {
332761,
332763,
332774,
},
["Talismano Inciso dal Vuoto"] = {
332762,
332764,
},
["Teleport: Waiter Vehicle [DNT]"] = {
332767,
},
["Armonia Arcana"] = {
332769,
332777,
384455,
1244328,
},
["Pulizia Energica"] = {
332770,
342989,
342990,
343578,
},
["Ombra in Bottiglia"] = {
332775,
332784,
},
["Teleport Cheat (DNT)"] = {
332779,
337452,
},
["Teletrasporto Iniziale"] = {
332780,
332781,
},
["[DNT] Event Incrementer"] = {
332782,
332822,
},
["Offerta della Torta"] = {
332783,
},
["Prova della Purezza"] = {
332785,
333168,
},
["Trigger NPCs (DNT)"] = {
332786,
},
["Carica di Occhiomorto"] = {
332788,
},
["Assetato"] = {
332789,
441408,
1287967,
},
["Holding Bastion Bottle [DNT]"] = {
332791,
},
["Sottigliezza Fatale"] = {
332793,
332794,
332795,
332796,
332797,
},
["Segnalatore di Sangue"] = {
332799,
332802,
},
["Visore del Pendraco"] = {
332800,
332801,
},
["Martellaccio del Giudizio Vero"] = {
332803,
},
["Giudizio: Immeritevole"] = {
332804,
},
["Giudizio: Meritevole"] = {
332805,
},
["Distintivo dell'Eletto Pazzo"] = {
332806,
},
["Piuma dei Cuorfreddo"] = {
332807,
333107,
},
["Egida Spezzata del Pendraco"] = {
332808,
},
["Escort (DNT)"] = {
332809,
333329,
},
["[DNT] Visual State"] = {
332816,
},
["Offerta delle Bevande"] = {
332818,
345368,
345370,
},
["Theater of Pain End of Dungeon RP Conversation"] = {
332819,
},
["Fate Largo!"] = {
332820,
},
["Consegna Rapida"] = {
332821,
},
["Aura della Stanza del Margravio"] = {
332823,
},
["Assorbimento Impurità"] = {
332824,
},
["Rinvigorimento della Caccia Selvaggia"] = {
332825,
},
["Assalti Spietati"] = {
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
["Riflesso: Devastazione"] = {
332849,
333210,
},
["Evocazione: Bocconi Viscidi"] = {
332854,
332858,
339212,
339220,
},
["Nell'Arena di Fendisangue"] = {
332859,
},
["Protezione del Razziabuio"] = {
332861,
},
["Mietuto"] = {
332867,
343187,
},
["Fenditura della Botola"] = {
332868,
332875,
332878,
332893,
},
["Manufatto Luminoso"] = {
332874,
},
["Afferrapensieri"] = {
332877,
},
["Sacchetto di Polvere d'Anima"] = {
332880,
},
["Stage 2 [DNT]"] = {
332881,
},
["Alatorva Orrido"] = {
332882,
},
["Clear Greater Castigation Targeting"] = {
332885,
},
["Credit: Talk to Moonberry again after RTC [DNT]"] = {
332886,
},
["Mucchio di Ceneri Fumanti"] = {
332887,
332896,
},
["Furia del Mietitore"] = {
332888,
332890,
332891,
},
["Sfera delle Anime Esaurita"] = {
332897,
},
["Specchio"] = {
332898,
420179,
},
["Close [DNT]"] = {
332901,
},
["Stridente dei Bastioni"] = {
332903,
},
["Alatorva del Mietitore"] = {
332904,
},
["Volatile di Ultimo Limo"] = {
332905,
},
["Ping - Stage 1 [DNT]"] = {
332906,
},
["Gruppo di Radici Avvizzite"] = {
332907,
},
["PH Devourer Mite (Green)"] = {
332908,
},
["Uccisione Istantanea ad Area"] = {
332910,
},
["Conversation: Draven Approaches"] = {
332914,
},
["Conversing [DNT]"] = {
332916,
},
["Gargon dell'Inquisizione"] = {
332923,
},
["Pungolatore Venato di Sangue"] = {
332924,
},
["Gargon di Oblio del Peccato"] = {
332927,
},
["Tempesta d'Aspirazione"] = {
332928,
332929,
332934,
384187,
384265,
384267,
},
["Gargon della Cripta"] = {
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
["Marchio della Conquista Martellante"] = {
332939,
332940,
},
["Termine Teletrasporto"] = {
332945,
},
["Spilla del Pendraco"] = {
332947,
332948,
},
["Gargon da Battaglia del Desiderio"] = {
332949,
},
["Fire Proc (DNT)"] = {
332950,
},
["Morso di Faucicarnose"] = {
332955,
},
["Folgoratore Corporeo"] = {
332958,
},
["Glow (DNT)"] = {
332959,
332994,
},
["Scossa Corporea"] = {
332960,
332983,
},
["Cavalieri, all'Attacco!"] = {
332962,
332971,
332972,
},
["[DNT] Despawn Boss Memory"] = {
332964,
},
["Schegge Frantumanti"] = {
332965,
371005,
371007,
371021,
},
["Trap Door Rift No Actions"] = {
332970,
},
["Ping Ara'lon"] = {
332973,
},
["Drust Ucciso"] = {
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
["Lancia Vincolante"] = {
332981,
332985,
332990,
337770,
338336,
373424,
373433,
373652,
374476,
374479,
375057,
389160,
389161,
389164,
389166,
396424,
396672,
},
["Piaga Paralizzante"] = {
332984,
},
["Dreamweaver Knocked Back (DNT)"] = {
332987,
},
["Polvere Dissolvente"] = {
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
["Dissoluzione Aspirante"] = {
333001,
},
["Marchiatura Grossolana"] = {
333002,
},
["Bandiera di Fazione"] = {
333004,
342843,
},
["Summon: Poison [DNT]"] = {
333005,
},
["Sonnifero"] = {
333009,
},
["Veleno Selvatico"] = {
333010,
409651,
},
["Runa del Guardiano della Lama"] = {
333011,
333192,
333240,
},
["Rilascio Veleno"] = {
333015,
1285901,
},
["Aura di Stradama"] = {
333016,
},
["[DNT] Ping Units to Despawn"] = {
333019,
},
["Gargon da Battaglia della Lapide"] = {
333021,
},
["Imprigionamento di Jaina"] = {
333022,
},
["Gargon da Battaglia Silessa"] = {
333023,
},
["Idolo delle Anime Perdute"] = {
333024,
},
["Divoratore Leale"] = {
333027,
},
["Guanti Maledetti"] = {
333029,
333037,
},
["Incantamento Febbrile"] = {
333030,
333049,
383810,
383811,
},
["Spore Curative"] = {
333032,
1246010,
1256523,
},
["Occhio di Vetro della Perfezione"] = {
333038,
},
["Manette Indistruttibili"] = {
333041,
},
["Esplosione Perpetua Contenuta"] = {
333042,
356259,
364938,
},
["Possesso Recipiente d'Animum"] = {
333044,
},
["Prova dell'Umiltà"] = {
333045,
},
["Trap Door Rift Safe Fall"] = {
333046,
},
["Summon: Ysera Escort Cradle [DNT]"] = {
333050,
333053,
},
["Cancel: spirit cradle [DNT]"] = {
333056,
},
["Lancia di Xandria"] = {
333059,
333062,
333065,
333092,
},
["Prova del Coraggio"] = {
333063,
},
["Teleport Warrior Boss Corpse"] = {
333064,
},
["Cacciatore di Rune"] = {
333067,
},
["Prova della Saggezza"] = {
333068,
},
["Prova della Lealtà"] = {
333070,
333909,
334070,
},
["Assalto dei Cuorfreddo"] = {
333071,
333072,
333088,
},
["Teleport Warlorck Boss Corpse"] = {
333073,
},
["Teleport Mage Boss Corpse"] = {
333075,
},
["Aura Vincolante"] = {
333077,
},
["Anima Crystal [DNT]"] = {
333079,
},
["Incantamento per Arma Runica"] = {
333080,
},
["[DNT] Ping Shade: Low Health"] = {
333082,
333086,
},
["Lancia dell'Oscurità"] = {
333090,
333091,
},
["Cristallo di Contenimento Instabile"] = {
333093,
},
["Cerimonia del Medaglione"] = {
333094,
333205,
333749,
334384,
},
["Holding Ooze [DNT]"] = {
333106,
},
["Formality: -5 [DNT]"] = {
333112,
},
["Del Tramonto e dell'Alba"] = {
333121,
337746,
385125,
409436,
409439,
409441,
},
["Benedizione del Tramonto"] = {
333123,
337757,
385126,
443482,
458879,
470592,
1241945,
},
["Pietramarcia"] = {
333124,
},
["Scena della Gabbia"] = {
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
["Teleport Players to Central Hub"] = {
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
["Creazione Essenza"] = {
333144,
333147,
333149,
},
["Clear Rapid Strikes Targeting"] = {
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
["Sostanza Instabile"] = {
333157,
333162,
333173,
},
["Sinister Reflection (Disarm While Hidden) [DNT]"] = {
333165,
},
["Cielo Fuso"] = {
333167,
333170,
333182,
},
["Rivestimento Instabile"] = {
333178,
333252,
343627,
},
["[DNT] Send Event: Reward Collected"] = {
333180,
},
["Parametri della Luce: Ingresso"] = {
333183,
},
["Manto dei Silfi"] = {
333184,
333487,
344012,
},
["Serving Platter [DNT]"] = {
333185,
},
["Aura di Prova"] = {
333187,
},
["Possesso Giara"] = {
333191,
},
["Interface Aura + Timer"] = {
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
["Sconvolgimento Necrotico"] = {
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
["Ardifungo"] = {
333203,
333204,
},
["[DNT] POI Condition"] = {
333208,
},
["Calzature dell'Alfiere"] = {
333209,
333780,
333907,
333916,
335836,
345406,
},
["Scontro coi Ricordi"] = {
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
["Talismano della Fermezza"] = {
333220,
333226,
337260,
},
["Purificazione Impurità"] = {
333224,
},
["Rabbia Imperitura"] = {
333227,
355297,
356490,
356492,
},
["Grashaal Stone Phase End Conversation"] = {
333228,
},
["Tridente dell'Eco Profonda"] = {
333230,
336818,
337204,
345409,
},
["Attivazione Vincoli"] = {
333232,
},
["[DNT] Summon Impurity"] = {
333233,
},
["Scatto del Corno"] = {
333234,
333235,
342589,
342590,
},
["Residuo Emotivo"] = {
333239,
},
["Eccesso d'Ira Furente"] = {
333241,
333242,
449339,
1225210,
},
["Razziatore"] = {
333243,
333250,
333641,
333643,
333673,
333680,
},
["Raffica Ascendente"] = {
333244,
333307,
333318,
361276,
},
["Ride Random Dancer Vehicle [DNT]"] = {
333245,
},
["Aggro [DNT]"] = {
333257,
},
["Ascia da Lancio di Maldraxxus"] = {
333259,
333260,
333272,
333273,
},
["Apprendimento Progetto"] = {
333263,
333378,
333380,
333383,
335616,
335623,
},
["Artigianato: Tridente dell'Eco Profonda"] = {
333265,
},
["Artigianato: Talismano della Fermezza"] = {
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
["Ricordi Corazzati"] = {
333284,
344953,
},
["Ricordi Rapidi"] = {
333285,
},
["Ricordi Preveggenti"] = {
333286,
343181,
},
["Playing Violin [DNT]"] = {
333291,
},
["Venti della Morte"] = {
333294,
333297,
},
["Bone Spear Cosmetic"] = {
333295,
335299,
},
["Maledizione della Desolazione"] = {
333299,
333300,
333301,
},
["[DNT] Collect Rune of Banded Strength"] = {
333303,
},
["Activate Stage Element [DNT]"] = {
333310,
},
["Fiala di Sostanza Instabile"] = {
333311,
333379,
},
["Benedizione del Re del Sole"] = {
333313,
333314,
333315,
383882,
383886,
},
["Transform: Soul [DNT]"] = {
333316,
},
["Taxi Path 1 to 2 Right"] = {
333317,
},
["Fiamma di Agthia"] = {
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
["Linfa Corrotta"] = {
333327,
},
["Frammenti d'Ossa Fossilizzati"] = {
333334,
333337,
},
["Verga Elementale Scheggiata"] = {
333339,
333340,
},
["Cassa Risonante"] = {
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
["Clessidra di Polvere d'Anima"] = {
333344,
},
["Foglia Cristallina"] = {
333348,
},
["Stelo di Spine di Sangue"] = {
333349,
},
["Benservito"] = {
333350,
},
["Spirito Coraggioso"] = {
333351,
},
["Semi della Crescita Sfrenata"] = {
333352,
356218,
358945,
364735,
},
["Sfida Macchiata di Sangue"] = {
333355,
},
["Condotto Elementale"] = {
333357,
356250,
364734,
390388,
390393,
1262845,
},
["Fascino Oscuro"] = {
333358,
},
["Safety Net (DNT)"] = {
333361,
},
["Fiala di Gelo del Lich"] = {
333362,
344618,
345411,
},
["Cuore Elementale Cristallino"] = {
333366,
333371,
333375,
},
["Camuffamento della Casata Landalivida"] = {
333367,
333369,
333370,
},
["Canalizzazione dei Drust"] = {
333368,
},
["Fiala della Serenità"] = {
333372,
344884,
344918,
345413,
},
["Egida dello Spirito Forgiato"] = {
333374,
343950,
343972,
344013,
345410,
},
["Marchio Malvagio"] = {
333377,
425154,
425180,
},
["[DNT] Encounter Complete Ping"] = {
333381,
},
["[DNT] Quest Credit to Tap List"] = {
333382,
334120,
},
["Non Autorizzato!"] = {
333384,
334050,
},
["Ospite Invitato"] = {
333385,
},
["Accumulatore Tossico"] = {
333388,
},
["Bisogno di Mangiare!"] = {
333392,
342746,
},
["Conversation: Decline Transformation [DNT]"] = {
333404,
},
["Sosia di Zena"] = {
333405,
},
["Summon Iven [DNT]"] = {
333408,
},
["Teleport: Iven Vehicle [DNT]"] = {
333409,
},
["Esercizio di Danza"] = {
333410,
},
["Reverse Cast: Iven Ride [DNT]"] = {
333411,
},
["Scoppio d'Arroganza"] = {
333427,
},
["Richiesta Tributo"] = {
333435,
333436,
},
["Uccisione Giocatore"] = {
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
["Taxi Path 1 to 2  Left"] = {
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
["Corona del Becchino"] = {
333471,
},
["Squarcio delle Budella"] = {
333477,
333478,
},
["Eruzione di Malattia"] = {
333479,
},
["Contratto Vilbruciato"] = {
333480,
},
["Sensi Allertati"] = {
333490,
},
["Ara'lon"] = {
333491,
334451,
},
["Icore Necrotico"] = {
333492,
},
["Interact  (Summon Battle Ready Tauralus)"] = {
333494,
},
["Polline di Rose del Terrore"] = {
333498,
333542,
333597,
},
["Evocazione: Ta'lani"] = {
333499,
},
["Potere del Ladro"] = {
333500,
},
["Sacchetto di Cenere d'Anima"] = {
333501,
},
["Spirafiera Scivolosa"] = {
333502,
},
["Primi Passi"] = {
333503,
333504,
},
["Spuntone Dirompente"] = {
333505,
},
["Collegamento a Catena Incessante"] = {
333506,
333507,
},
["Ultima Lama"] = {
333508,
},
["Pergamena dell'Avvertimento"] = {
333509,
},
["Grasso di Passocerto"] = {
333510,
},
["Polvere d'Ombra Rinvigorente"] = {
333511,
340080,
382523,
},
["Geodi d'Onice Irrequieti"] = {
333512,
},
["Generatore I"] = {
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
["Guida di Iven"] = {
333519,
},
["Incoraggiamento per Iven"] = {
333520,
},
["Istruzione di Iven"] = {
333521,
},
["Al Comando"] = {
333522,
},
["Canalizzazione del Mostro dei Drust"] = {
333525,
},
["Olio da Consacrazione"] = {
333530,
},
["Giavellotto Perforacuori"] = {
333533,
339375,
339378,
339510,
},
["Fontana del Rinvigorimento"] = {
333535,
},
["Ping Corpsehound"] = {
333536,
},
["Colpi d'Opportunità"] = {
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
["Catalizzatore della Creazione"] = {
333545,
359534,
368843,
368966,
368967,
368968,
},
["Segnalatore della Risonanza del Pretore"] = {
333546,
},
["Cristallo del Cercatore d'Anime"] = {
333547,
},
["Chiave di Cenere"] = {
333548,
},
["Guardia dell'Umiltà"] = {
333549,
336663,
},
["Esca 10"] = {
333550,
},
["Ping Self - At Vehicle Delivery (DNT)"] = {
333551,
336656,
},
["Soffio dei Cuorfreddo"] = {
333553,
},
["Piuma di Drago"] = {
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
["Sentiero della Bramosia"] = {
333560,
333563,
333564,
347319,
},
["Tentacoli dell'Incubo"] = {
333561,
333608,
},
["[DNT] Jump Charge Dest"] = {
333562,
},
["Announce Conversation"] = {
333573,
333574,
333576,
},
["Echi di Mort'regar"] = {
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
["Vigore dei Bastioni Superiori"] = {
333579,
},
["Corsa del Peccato!"] = {
333580,
},
["Cappio Irrequieto"] = {
333585,
},
["Incudine dello Spezzorgoglio"] = {
333598,
333599,
},
["[DNT] Ping: Darion Exit Portal"] = {
333603,
},
["Rituale dell'Osso"] = {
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
["Distillazione del Peccato"] = {
333620,
333621,
},
["Camuffamento Posseduto"] = {
333625,
339295,
},
["Squartamento d'Ossa"] = {
333630,
},
["Echi Torturati"] = {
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
["Furia di Teotar"] = {
333666,
},
["Anims: Fly -> Swim (Stoneborn)"] = {
333667,
},
["Sospetto Crescente"] = {
333668,
},
["Despawn All Bunny Clones [DNT]"] = {
333671,
},
["Salto della Fauce verso Revendreth"] = {
333674,
333675,
},
["Tripla Scelta"] = {
333683,
333685,
333686,
},
["Bava di Gorm"] = {
333684,
},
["Rimozione Pila"] = {
333691,
333884,
},
["Bolla Fragile"] = {
333692,
403077,
},
["Guardia Suprema"] = {
333693,
450384,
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
["Morso Decrepito"] = {
333711,
},
["Despawn Upset House Briarbane [DNT]"] = {
333715,
},
["Detonazione Malvagia"] = {
333716,
},
["Mazzo del Riposo di Lunacupa"] = {
333721,
},
["Ride Balthazar (DNT)"] = {
333727,
},
["Assalto d'Ossa"] = {
333728,
},
["Guardia Troll"] = {
333729,
},
["Teletrasporto: Tirna Vaal"] = {
333730,
},
["Riposo Delicato"] = {
333732,
},
["Ragnatela del Riposo"] = {
333734,
},
["Arrow Pointing [DNT]"] = {
333738,
333754,
},
["Animazione Stordito"] = {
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
["Grembiule di Cuoio"] = {
333759,
333760,
},
["Bolas da Caccia"] = {
333761,
},
["Fiala di Veleno Invisibile"] = {
333763,
333764,
345373,
},
["Cariche Distraenti"] = {
333765,
333766,
333767,
348267,
},
["Gingillo Macabro"] = {
333771,
333772,
},
["Sparizione Clone Personale"] = {
333776,
},
["[DNT] Placeholder: Dusty Burrows"] = {
333778,
},
["Sguardo Umile"] = {
333779,
},
["[DNT] Send Event: Turn in Tome"] = {
333781,
},
["[DNT] Soul Snack"] = {
333782,
333784,
},
["Fiocchi Intessuti di Vigore"] = {
333786,
},
["Ragnetto Arrossito"] = {
333794,
},
["Iralino"] = {
333795,
},
["Prole della Luce Vincolata"] = {
333796,
346419,
},
["Tomo Animato"] = {
333797,
},
["Tempo di Recupero Sforzo Ardente/Iniezione di Poltiglia"] = {
333798,
},
["Paludino Primordiale"] = {
333799,
},
["Anima Oppressa"] = {
333800,
},
["Emozione Grezza"] = {
333802,
},
["Bestiaroccia Intrappolata"] = {
333803,
},
["Messaggero di Corte"] = {
333804,
},
["Scrollamento!"] = {
333810,
},
["Polline del Terrore"] = {
333811,
343889,
},
["Kop"] = {
333819,
},
["Tomo Antico"] = {
333821,
},
["In Sella a Balthazar"] = {
333824,
},
["Ping Delivery Trigger Bunny (DNT)"] = {
333825,
},
["Evocazione: Fungario"] = {
333828,
},
["Fungario"] = {
333829,
},
["Fungariano Furioso"] = {
333831,
},
["Alleato Fungario"] = {
333833,
},
["Raccolto Abbondante"] = {
333842,
333844,
},
["Inchiostro Rosso"] = {
333846,
333847,
},
["Produzione Gris di Gorm"] = {
333848,
},
["Sboccialestezza"] = {
333851,
333853,
},
["Raccolta Polline"] = {
333852,
417845,
},
["Crescita Afferrante"] = {
333854,
347313,
},
["Sblocco Numero Massimo Mascotte"] = {
333855,
},
["Vessillo Rivoltante"] = {
333858,
333860,
350605,
},
["[DNT] Drag Soul"] = {
333859,
},
["[DNT] Carry Treasure"] = {
333862,
},
["Cucciolo di Alatorva Fosco"] = {
333863,
},
["Cucciolo di Alatorva Cremisi"] = {
333865,
},
["Accesso alla Rete di Teletrasporto Remoto"] = {
333866,
},
["Tracciamento Rete di Teletrasporto"] = {
333867,
},
["Cucciolo di Alatorva Violetto"] = {
333868,
},
["Rete di Teletrasporto Remoto"] = {
333873,
333886,
},
["Segnalatore Elisio"] = {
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
["Mazzo della Putrescenza di Lunacupa"] = {
333885,
},
["Area Trigger [DNT]"] = {
333888,
399280,
1223714,
1237254,
1248102,
},
["Rete dei Vorkai"] = {
333890,
351876,
},
["Feticcio Perfido"] = {
333891,
333892,
},
["Elisir dei Silfi Potenziato"] = {
333893,
},
["Esame del Corpo"] = {
333894,
433842,
444751,
},
["Rete di Teletrasporto Grado 1"] = {
333896,
},
["Secrezione Vile"] = {
333897,
},
["Rete di Teletrasporto Grado 2"] = {
333898,
},
["Rete di Teletrasporto Grado 3"] = {
333899,
},
["Dusty Burrows - Cave 1 - Phase Enter"] = {
333900,
},
["Dusty Burrows - Cave 1 - Phase Leave"] = {
333901,
},
["Anima Disfatta"] = {
333903,
333905,
333906,
333928,
334915,
},
["Ferro per Marchiare"] = {
333911,
},
["Fiamma della Devozione"] = {
333912,
333959,
},
["Lacerazione Malvagia"] = {
333913,
},
["Essenza Ombrosa"] = {
333917,
333926,
},
["Benedizione della Lealtà"] = {
333918,
333922,
333924,
},
["Lampada dei Silfidi"] = {
333923,
},
["Catalizzatore di Crescita Eccessiva"] = {
333927,
},
["Morso Elementale"] = {
333931,
},
["Flopping [DNT]"] = {
333933,
},
["Martello della Genesi"] = {
333935,
333943,
347685,
},
["Pomello di Legno Vivente"] = {
333937,
},
["[DNT] Building Anima"] = {
333942,
},
["Distorsione Necrotica"] = {
333944,
333962,
},
["Animum Colante"] = {
333945,
},
["Schieramento Fornitore"] = {
333947,
333960,
356463,
356464,
},
["Draven Vehicle Aura"] = {
333948,
},
["Semebrado Pietrificato"] = {
333949,
333953,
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
["Presidio di Bron"] = {
333963,
},
["Apprendi Punto Volo di Oribos"] = {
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
["Fendente del Gladiatore"] = {
333975,
347645,
},
["Riflesso: Massacro"] = {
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
["Assalto dell'Epurazione"] = {
333985,
},
["Balzo Affrettato"] = {
333986,
333988,
},
["ReverseCast: Collecting [DNT]"] = {
333990,
},
["Trasporto Gormino"] = {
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
["Registro Incriminante"] = {
333996,
},
["Testata Devastante"] = {
333997,
445581,
},
["Tunneling [DNT]"] = {
333998,
},
["Dusty Burrows - Matriarch's Den - Phase Enter"] = {
334000,
},
["Aggiornamento Indicatore"] = {
334001,
},
["Barriera del Tempio della Lealtà"] = {
334003,
},
["Balzo Riverberante"] = {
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
["Pietra del Peccato Perpetua"] = {
334005,
},
["Stendardo di Guerra del Gladiatore"] = {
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
["Drop Target [DNT]"] = {
334026,
},
["Posizionamento Condotto Stigio"] = {
334027,
},
["Vincoli dell'Aspirante"] = {
334030,
334040,
},
["Visibilità Varco"] = {
334031,
334032,
334258,
334259,
334260,
},
["Assalto Fuso"] = {
334033,
},
["Costrutto Instabile"] = {
334034,
},
["Z'rali periodic Z Check"] = {
334035,
},
["Ping Vehicle [DNT]"] = {
334037,
1245741,
1245861,
},
["Evocazione: Agonia Condensata"] = {
334041,
},
["[DNT] Summon Weapon"] = {
334042,
},
["Matriarch Cave 2 Emote"] = {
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
["Presagi Inquietanti"] = {
334049,
},
["Riproduzione Conversazione"] = {
334052,
},
["Esplosione Putrida"] = {
334058,
347047,
472355,
1245593,
},
["Trasfusione Mortale"] = {
334061,
},
["Apparizione Zombi"] = {
334062,
},
["Dissotterramento Anima"] = {
334063,
},
["Affiancamento"] = {
334066,
334067,
334068,
334069,
},
["Soulkeeper Enter (DNT)"] = {
334074,
334075,
},
["Nucleombra"] = {
334076,
},
["[DNT] Equip Herald's Footpads"] = {
334078,
},
["Release (DNT)"] = {
334086,
},
["Tossina Detonante"] = {
334089,
334090,
},
["Nebbia Caustica"] = {
334091,
334092,
},
["Visualizzazione"] = {
334095,
334098,
334115,
334116,
334118,
334121,
334122,
334124,
334125,
334126,
334127,
334164,
334165,
356589,
},
["Carry Revendreth Barrel [DNT]"] = {
334102,
},
["[DNT] Ping Hand of Courage"] = {
334104,
},
["Potenza PvP 9.0"] = {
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
["Rabbia Truce"] = {
334128,
},
["Eruzione Echeggiante"] = {
334130,
},
["Runa Vantus - Sire Denathrius"] = {
334131,
334136,
},
["Runa Vantus - Altimor il Predatore"] = {
334132,
334137,
},
["Trampoliere Sereno"] = {
334138,
},
["Airone Alaperlacea"] = {
334139,
},
["[DNT] Malfunction"] = {
334140,
},
["Acaro dell'Animum Divorante"] = {
334141,
},
["Predatore Gorm"] = {
334142,
},
["Pungitore Gorm"] = {
334143,
},
["Pungiradice Gorm"] = {
334144,
},
["Larvy"] = {
334145,
},
["Melmalercia, nel Ruolo di G'huun"] = {
334146,
},
["Scavaterra Affamato"] = {
334149,
},
["Brezza di Salice"] = {
334150,
},
["Puledro Onirico Stellare"] = {
334151,
},
["Falena Brillante Lanuginosa"] = {
334153,
},
["Falena delle Spore Polverosa"] = {
334154,
},
["Alalucente d'Ambra"] = {
334155,
},
["Fuffola"] = {
334156,
},
["Cucciolo di Piumanube"] = {
334157,
},
["Riecheggiatore Gioioso"] = {
334158,
},
["Rocco"] = {
334159,
},
["Schivio"] = {
334160,
},
["Fenditure dei Dardi Mortali"] = {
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
["Succo Turbolento"] = {
334170,
334171,
334172,
},
["[DNT] Credit: Waystone Open"] = {
334173,
},
["Creazione Acchiappasogni dei Silfi"] = {
334176,
},
["Disfatta della Morte"] = {
334177,
},
["Create Trigger"] = {
334178,
395866,
},
["Ondata d'Oscurità"] = {
334187,
334243,
},
["Bonding (DNT)"] = {
334188,
},
["In Between LightParam (Oribos to Ardenweald)"] = {
334193,
},
["In Between LightParam (Ardenweald to Oribos)"] = {
334197,
334370,
},
["Apparizione Clone di Kah-Delen"] = {
334198,
},
["Piaga in un Vaso"] = {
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
["Mazzo dell'Indomabile di Lunacupa in Recupero"] = {
334206,
},
["Teletrasporto: Punto d'Esplorazione degli Alienatori"] = {
334210,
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
["Mazzo della Putrescenza di Lunacupa in Recupero"] = {
334229,
},
["Medium Missiles (DNT)"] = {
334230,
},
["Fast  Missiles (DNT)"] = {
334236,
},
["Schianto Vigoroso"] = {
334239,
},
["Mazzo del Riposo di Lunacupa in Recupero"] = {
334249,
},
["Mazzo della Voracità di Lunacupa in Recupero"] = {
334255,
},
["Intrappolato nella Luce"] = {
334257,
},
["Breakout [DNT]"] = {
334261,
},
["Estrazione Agonia"] = {
334263,
},
["Cancello"] = {
334270,
339417,
341339,
},
["Icore Cristallizzato"] = {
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
["Missile Chiave"] = {
334273,
339457,
341338,
344639,
},
["Reading Book (Sitting) [DNT]"] = {
334276,
345979,
},
["Conversation Target"] = {
334279,
},
["Icore Stordente"] = {
334284,
334285,
},
["Controllo Speculare"] = {
334286,
},
["Antagonista"] = {
334287,
343298,
343299,
},
["Dono della Pazienza"] = {
334289,
},
["Dono della Conoscenza"] = {
334291,
},
["Avvizziluce"] = {
334292,
},
["Dono della Consapevolezza"] = {
334296,
},
["Mirror Base [DNT]"] = {
334297,
},
["Cleanup Conversation"] = {
334299,
339470,
},
["Runa dei Rituali"] = {
334300,
334327,
334328,
},
["Metamorfosi Imperfetta"] = {
334307,
},
["Tempeste Concatenate"] = {
334308,
},
["Dono del Giudizio"] = {
334310,
},
["Afflizione Nefanda"] = {
334311,
334339,
},
["Activate Mirror [DNT]"] = {
334312,
},
["Fiasca della Calma di Mezzodì"] = {
334314,
},
["Summon: Ash Ghoul [DNT]"] = {
334316,
},
["Shared: Mirror Visuals (Dissolve In Only) [DNT]"] = {
334318,
},
["Marciume Putrescente"] = {
334321,
334322,
338470,
348170,
445594,
445597,
},
["Mazzate Motivazionali"] = {
334323,
334324,
},
["Urto Debilitante"] = {
334326,
},
["Runa dei Costrutti"] = {
334330,
334331,
334332,
},
["Raccolta Scatola"] = {
334333,
},
["Stivali Giganteschi"] = {
334337,
},
["Umpfazione!"] = {
334340,
},
["Fiducioso"] = {
334341,
},
["Prestanza Marziale Limitata"] = {
334343,
},
["Ispirazione del Campo di Battaglia"] = {
334344,
},
["Prestanza Marziale Estesa"] = {
334345,
},
["Valore del Campo di Battaglia"] = {
334346,
},
["[DNT] Blood Splat (Purple)"] = {
334347,
},
["Ghianda Beccata"] = {
334348,
334350,
},
["Lettura Diario"] = {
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
["Culla di Semebrado"] = {
334352,
},
["Sguardo della Luna"] = {
334353,
334414,
},
["[DNT] Obelisk Ping"] = {
334355,
},
["Summon Beam Bunny [DNT]"] = {
334356,
},
["Masticaradure Spinafauce"] = {
334364,
},
["Acidalingua Pallido"] = {
334365,
},
["Predatore Mantolume Selvaggio"] = {
334366,
},
["Indietro"] = {
334369,
334375,
470323,
470333,
471872,
471892,
471929,
1213798,
1213799,
},
["Niya Linger (DNT)"] = {
334376,
},
["Vello Esplosivo"] = {
334377,
334378,
},
["Chiusura Fenditura"] = {
334380,
473028,
},
["Rilascio Esemplare"] = {
334381,
},
["Falince della Lealtà"] = {
334382,
},
["[DNT] Kill Credit: Rift"] = {
334385,
},
["Falince dell'Umiltà"] = {
334386,
},
["Frantumazione Prigione"] = {
334389,
},
["Abilità della Congrega di Maldraxxus"] = {
334390,
},
["Falince del Coraggio"] = {
334391,
},
["Fiasca del Crepuscolo Calante"] = {
334393,
334400,
},
["Schegge Impalanti"] = {
334394,
334489,
435144,
},
["Unione Attrezzi"] = {
334397,
},
["Falince della Purezza"] = {
334398,
},
["[DNT] Smoldering"] = {
334399,
},
["In Between LightParam (Maldraxxus to Oribos)"] = {
334401,
},
["In Between LightParam (Oribos to Maldraxxus)"] = {
334402,
},
["Falince Eterna della Purezza"] = {
334403,
},
["Colpo Diffuso"] = {
334404,
335230,
},
["Falince Eterna del Coraggio"] = {
334406,
},
["Compito Nobile"] = {
334407,
},
["Falince Eterna della Lealtà"] = {
334408,
},
["Falince Eterna dell'Umiltà"] = {
334409,
},
["[DNT] Wrong Incense Order"] = {
334410,
},
["Seme di Legnoduro Conservato"] = {
334412,
},
["Candela Testa Rossa"] = {
334413,
},
["[DNT] Adrestes Summoned"] = {
334424,
},
["[DNT] Medium Fire Effect"] = {
334425,
},
["Barriera del Guardiano"] = {
334428,
},
["Illusione dei Silfi"] = {
334430,
},
["Barriera della Sentinella"] = {
334431,
},
["Larion di Vento Argentato"] = {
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
["Pozione della Forza Inusuale"] = {
334436,
},
["Pietra dell'Anima \"In Prestito\""] = {
334438,
334439,
},
["Residuo d'Animum"] = {
334443,
},
["Attrazione Acari"] = {
334444,
},
["Balsamo di Ultimo Limo"] = {
334448,
},
["Riparazione sul Campo"] = {
334453,
},
["Specchi del Mistero"] = {
334454,
},
["Braci Tascabili"] = {
334458,
},
["Spirito Silente"] = {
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
["Viscidume di Uovo di Gorm"] = {
334477,
},
["Clonazione Poltiglia"] = {
334478,
},
["On Spawn Slime Perimeter (DNT)"] = {
334479,
},
["Paura di Poltiglia"] = {
334480,
},
["Reached Slime Delivery Point (DNT)"] = {
334481,
},
["Calcamorte della Rigenerazione"] = {
334482,
},
["Posizionamento Feticcio"] = {
334483,
},
["Verifica Assorbimento Danni Generale Kaal"] = {
334492,
},
["Polvere Luccicante Soporifera"] = {
334493,
334496,
339777,
},
["Esplosione della Fauce"] = {
334497,
},
["Cappello da Festa Rosa"] = {
334499,
355383,
},
["Vigore di Bryndaor"] = {
334501,
334502,
},
["Vincolo del Predatore"] = {
334504,
334671,
334685,
335118,
344384,
344388,
344394,
344400,
},
["Sonno di Polvere Luccicante"] = {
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
["Contusione del Signore della Guerra"] = {
334509,
},
["Teletrasporto: Teatro del Dolore"] = {
334510,
348536,
},
["Manifestazione Ingorda"] = {
334511,
},
["Organo Tisico Viscido"] = {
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
["Pezzi di Ricambio"] = {
334524,
334550,
334611,
340751,
},
["Arma Runica Cremisi"] = {
334525,
334526,
},
["Sbudellamento Intrappolante"] = {
334529,
334530,
},
["Scudo di Laguas"] = {
334532,
},
["Lancio Ricerca"] = {
334534,
},
["Taglio di Becco"] = {
334535,
},
["Ira dei Tirnenn"] = {
334536,
334669,
334679,
},
["Maschera da Festa dei Silfi"] = {
334537,
},
["Assopimento Terra"] = {
334538,
},
["Carica dei Vorkai"] = {
334539,
334699,
334700,
334702,
334715,
},
["Mosse dell'Ingannatore"] = {
334540,
},
["Maledizione della Pietrificazione"] = {
334541,
1231867,
},
["_JKL - Favorite Auto Test"] = {
334543,
},
["Corona del Virtuoso"] = {
334548,
},
["Cuore dell'Emblema: Completamento Missione"] = {
334557,
},
["Credit - Rury Agrees [DNT]"] = {
334560,
},
["Tiro del Terrore"] = {
334567,
336605,
},
["Credit - Awool Agrees [DNT]"] = {
334569,
},
["Fulmine Elementale"] = {
334570,
},
["Colpo allo Sfiato Sinistro"] = {
334572,
334574,
},
["Impresa della Morte Apparente"] = {
334573,
},
["Colpo allo Sfiato Destro"] = {
334576,
334577,
},
["Dominio di Malacarne"] = {
334580,
350914,
},
["Favore di Koltira"] = {
334583,
334584,
},
["Tiranna Vincolata"] = {
334585,
},
["Trappola di Ta'saran"] = {
334587,
334588,
},
["Scatto dell'Orso - Impatto"] = {
334590,
},
["Stretta dell'Anima"] = {
334592,
352140,
1293213,
1295090,
1295091,
1295093,
},
["Scatto dell'Orso - Scatto"] = {
334593,
},
["Fire Ping"] = {
334594,
334600,
334601,
},
["Corruzione dei Drust"] = {
334595,
},
["Bear Rush - Area Trigger"] = {
334599,
},
["Bear Rush - Area Trigger cancel"] = {
334602,
},
["Giustizia Cartello Ta"] = {
334603,
334648,
},
["Foglia sull'Acqua"] = {
334604,
},
["Evocazione: Pezzi di Ricambio"] = {
334607,
334608,
},
["Ossessione Decerebrata"] = {
334609,
},
["[DNT] Compassion Spawn Effect"] = {
334621,
},
["Detonazione Abissale"] = {
334625,
334626,
343481,
451119,
1236343,
},
["Scrigno Elusivo dei Silfidi"] = {
334627,
},
["Condotti Frantumati"] = {
334630,
334718,
},
["Lancio Dono"] = {
334631,
},
["Bound to Bwonsamdi (DNT)"] = {
334632,
},
["Cosmetic Anima Drain"] = {
334633,
},
["Nella Fognatura"] = {
334638,
},
["Nell'Anfiteatro"] = {
334639,
},
["Antipasto"] = {
334640,
},
["Near Cliff [DNT]"] = {
334642,
},
["Lancia del Dovere"] = {
334643,
334649,
334652,
334659,
334684,
},
["Nube di Cenere"] = {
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
["Piantato in Asso"] = {
334654,
},
["Bruciatura Fiori"] = {
334655,
},
["Stuzzichino"] = {
334656,
334657,
},
["SbiLANCIAmento"] = {
334658,
},
["Grida Spaventate"] = {
334664,
},
["Cancel: Dragging Thief [DNT]"] = {
334665,
},
["Esame Dono"] = {
334666,
},
["Cenere Oscurante"] = {
334667,
},
["Trigger: Cancel [DNT]"] = {
334668,
},
["Lancio Trappola dell'Inseguitore d'Anime"] = {
334670,
347412,
},
["Animintrappolato"] = {
334672,
},
["Cronache Cicloniche"] = {
334677,
334680,
},
["Back to Lily Pad (DNT)"] = {
334682,
},
["Stendardo dei Silfi"] = {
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
["Puntamento Danneggiato"] = {
334721,
},
["Stretta dell'Imperituro"] = {
334722,
334724,
},
["Dummy Targeter [DNT]"] = {
334723,
},
["[DNT] Give Memorial Shrine Key"] = {
334726,
},
["Medaglione del Pendraco"] = {
334730,
334731,
},
["Detonazione Disperante"] = {
334733,
},
["Credit - Slanknen Agrees [DNT]"] = {
334734,
},
["Portenti Oscuri"] = {
334735,
},
["Evocazione: Ombra dell'Anima"] = {
334736,
},
["Summon: Rare [DNT]"] = {
334737,
},
["Dissoluzione Regina dell'Inverno"] = {
334738,
355452,
389586,
},
["Dissoluzione di Selvarden"] = {
334739,
},
["Accesso a Torgast"] = {
334746,
},
["Fronte Unito"] = {
334752,
334753,
},
["Question [DNT]"] = {
334754,
},
["Furto d'Essenza"] = {
334755,
462263,
462264,
462266,
},
["Ombre di Bargast"] = {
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
["Squartacuore"] = {
334765,
},
["Consumo Venthyr Morto"] = {
334766,
},
["Benedizione di Plasmasogni"] = {
334767,
},
["Tomo del Potere"] = {
334768,
386859,
400657,
},
["Emorragia Cardiaca"] = {
334771,
},
["Magia Oscura"] = {
334773,
},
["Coesione Alare"] = {
334776,
},
["Trasporto Bottiglie sul Vassoio"] = {
334777,
},
["Ping Sentry"] = {
334780,
334790,
},
["Cosmetic - Ready Rifle"] = {
334781,
},
["Da qui posso vedere casa mia"] = {
334782,
},
["Teschio"] = {
334788,
334822,
},
["Piumanube Dorato"] = {
334789,
},
["Barriera della Non Morte"] = {
334791,
},
["Ordine a Bargast"] = {
334792,
335126,
},
["Evocazione: Grinfiafurente Argenteo"] = {
334793,
},
["Energia del Sangue"] = {
334795,
1284727,
},
["Zibellino"] = {
334796,
},
["Cucciolo di Scagliachiara"] = {
334798,
},
["Blood Beam (DNT)"] = {
334799,
},
["Presenza Ispiralitrice"] = {
334802,
334804,
},
["Remove Barrier - Event [DNT]"] = {
334803,
},
["Conoscenza Spirituale"] = {
334809,
},
["Loa Prigioniero"] = {
334810,
},
["Evocazione: Teschio"] = {
334815,
},
["Ripped Soul Ghost Visual"] = {
334816,
},
["Rimozione Penalità Personaggio"] = {
334817,
},
["Stendardo dei Drust"] = {
334818,
},
["Palla di Fuoco del Rattofauce"] = {
334823,
},
["Rapidità di Zoccolo"] = {
334829,
354268,
},
["Ping Niya"] = {
334830,
},
["Benedizione di Niya"] = {
334832,
},
["Fibra Arricchita"] = {
334833,
},
["Feticcio Infuso"] = {
334835,
},
["Errante Rianimato"] = {
334836,
},
["Evocazione: Orrore Abominevole Rianimato"] = {
334837,
},
["Annullamento Magico"] = {
334838,
334839,
334861,
334892,
},
["Bocciolo Luccicante"] = {
334840,
},
["Cosmetic - Speed Circle"] = {
334843,
},
["Evocazione Necrotica"] = {
334844,
334846,
},
["Passo Gelido"] = {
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
["Addestramento dei Gargon"] = {
334850,
},
["Necrodetonazione"] = {
334851,
},
["Ululato Pietrificante"] = {
334852,
334889,
334919,
},
["Utilizzo Arpa dei Silfi"] = {
334853,
},
["Pietra Devastante"] = {
334858,
334860,
},
["Defend Yourself [DNT]"] = {
334859,
},
["Cosmetic - Damage Circle"] = {
334862,
},
["Fango Corrosivo"] = {
334863,
334864,
357203,
},
["Efficienza del Cacciatore"] = {
334865,
},
["Benedizione di Korayn"] = {
334869,
},
["Utilizzo Tamburo dei Silfi"] = {
334871,
},
["Rilascio Forziere"] = {
334876,
334877,
},
["Fango Appiccicoso"] = {
334878,
334882,
347411,
},
["Carica di Vittoria"] = {
334879,
},
["Cloned Slime Perimeter (DNT)"] = {
334880,
},
["Richiamo della Guerra"] = {
334885,
},
["Riflesso Disperante"] = {
334886,
},
["Disperazione Persistente"] = {
334887,
},
["Mostruosità Frenetica"] = {
334888,
334895,
334896,
},
["Fogliastella Azzurra"] = {
334891,
},
["Frammenti di Pietra"] = {
334893,
385657,
388817,
397217,
},
["Fungonirico Maculato"] = {
334894,
},
["Certezza della Morte"] = {
334898,
},
["Palla di Poltiglia"] = {
334902,
334903,
},
["Assalto di Xandria"] = {
334904,
334905,
},
["[DNT] Gateway Shard Active Visual"] = {
334906,
},
["Atmosfera Opprimente"] = {
334909,
334952,
334955,
},
["Spawn State Dead (No Anim)"] = {
334911,
},
["Schianto Ombrale"] = {
334917,
334918,
334921,
},
["Arma ad Asta"] = {
334922,
},
["Muco Miserabile"] = {
334926,
334928,
},
["Spazzata Dentellata"] = {
334929,
},
["[DNT] Ping: Bridge Reached"] = {
334931,
},
["Vibrante d'Ira"] = {
334935,
334937,
},
["Ping Healer"] = {
334946,
},
["Apparizione Gigantesca"] = {
334947,
},
["Cambio Spaziale"] = {
334951,
},
["Evocazione: Guardiana Ryleth"] = {
334954,
},
["Cosmetic - Drust Soul Shade"] = {
334958,
},
["Risonanza Armonica"] = {
334959,
},
["Fiamme del Coraggio"] = {
334962,
335117,
335987,
335998,
345337,
},
["Carne Frantumata"] = {
334964,
},
["Mastodonte: Disattivo"] = {
334966,
},
["Grido Irritante"] = {
334967,
},
["Cambiamento d'Essenza"] = {
334972,
335457,
336614,
338563,
342639,
342644,
342645,
346280,
},
["Temporizzatore 1"] = {
334978,
},
["Temporizzatore 2"] = {
334979,
},
["Temporizzatore 3"] = {
334981,
},
["Evocazione: Lumiola Blu"] = {
334982,
},
["Evocazione: Dragone dell'Etere Blu"] = {
334985,
},
["Lumiola Benevola"] = {
334987,
},
["Annichilimento della Piaga"] = {
334988,
342751,
},
["Evocazione: Lumiola Rosa"] = {
334989,
},
["Evocazione: Testuggine Draconica Olivastra"] = {
334991,
},
["Fili di Perle"] = {
334992,
},
["Lancia d'Ossa"] = {
334995,
335296,
342675,
},
["Potenza PvP Scontri tra Mascotte"] = {
334997,
},
["Nube Stellare"] = {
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
["Vitalità Brutale"] = {
335010,
384036,
},
["Polvereccelsa"] = {
335012,
},
["Ego Gonfio"] = {
335019,
},
["Spettacolo Arrogante"] = {
335020,
},
["Animum Instabile"] = {
335021,
338730,
338739,
338783,
341215,
349989,
1236512,
1236513,
1236514,
1236515,
},
["Guardiani Allertati"] = {
335023,
},
["Volontà di Thros"] = {
335025,
},
["Lancio Pezzo di Legno"] = {
335026,
335166,
},
["Start Covenant Choice Convo"] = {
335029,
},
["Orgoglio Tossico"] = {
335030,
335031,
},
["[DNT] Event - Waystone Charged"] = {
335037,
},
["Cercapeccati"] = {
335038,
335114,
335115,
335116,
335304,
},
["Impatto del Pezzo di Legno"] = {
335039,
},
["Carne Artica"] = {
335040,
},
["Maldracite Caricata"] = {
335041,
},
["Comando Scheletrico"] = {
335042,
335089,
350240,
},
["Baluardo del Mastodonte"] = {
335047,
338639,
},
["Evocazione: Morsicatore della Conchiglia Argentea"] = {
335050,
},
["Essenza di Fuocomorte"] = {
335051,
},
["Afflizioni Dilaganti"] = {
335052,
},
["Cucciolo di Zampadoro"] = {
335053,
},
["Brace Debolmente Luminosa"] = {
335054,
335057,
},
["EotJ: Set Points (0)"] = {
335058,
},
["Evocazione: Volpino Arancione"] = {
335060,
},
["Evocazione: Volpino Rosso"] = {
335062,
},
["Animum Cristallizzante"] = {
335068,
335074,
},
["Emblema dell'Energia Negativa"] = {
335069,
345693,
},
["Potenza Opprimente!"] = {
335072,
},
["Forgiatura Mazzuolo Cristallino"] = {
335073,
},
["Randomize Name: Violence (Expelled) [DNT]"] = {
335075,
},
["Trampoliere Dorato"] = {
335076,
},
["Randomize Name: Gluttony (Expelled) [DNT]"] = {
335078,
},
["Rivestimento di Maldracite"] = {
335079,
},
["Evocazione: Gru Argentea"] = {
335080,
},
["Ricarica di Maldracite"] = {
335081,
},
["Trampoliere Divorato"] = {
335083,
},
["Catene del Carceriere"] = {
335084,
335086,
338906,
},
["Indaco"] = {
335085,
},
["Puledro Celeste Vivace"] = {
335087,
},
["Piccolo Spuntone Smussato"] = {
335088,
},
["[DNT] Ping Units"] = {
335093,
335094,
},
["Scheggia di Vetro Opalino"] = {
335095,
},
["Mangiatore Suggestionabile"] = {
335102,
},
["[DNT] Cosmetic - Hephaesius Forging"] = {
335104,
},
["Credit - Banner Planted [DNT]"] = {
335106,
},
["Drop Anima Canister [DNT]"] = {
335108,
},
["Rilascio Macerie"] = {
335109,
335110,
},
["Ordine a Squartarovina"] = {
335119,
335120,
},
["Evocazione: Piccola Poltiglia"] = {
335121,
354829,
354859,
358997,
358998,
},
["Jagged Claws Dummy"] = {
335122,
},
["Raccolta Poltiglia"] = {
335123,
},
["Poltiglia Reclamata"] = {
335124,
},
["Rip Soul Dummy"] = {
335125,
},
["Ordine a Hecutis"] = {
335127,
335129,
},
["Salto della Poltiglia"] = {
335128,
},
["Accumulatore di Materiale Acqueo"] = {
335130,
335708,
},
["Creazione Zaino"] = {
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
["Curaossa"] = {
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
["Marchio della Distorsione Fatua"] = {
335148,
},
["Marchio del Flagello"] = {
335149,
},
["Marchio del Distruttore"] = {
335150,
},
["Marchio delle Nebbie"] = {
335151,
},
["Marchio del Ferro"] = {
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
["Caricamento Amuleto"] = {
335167,
},
["[DNT] Ping Hephaesius"] = {
335168,
},
["[DNT] Ping Vashj to Head to Whisperer Vyn"] = {
335169,
},
["Trasformazione in Nascosto"] = {
335176,
},
["Death Anima [DNT]"] = {
335178,
},
["Play RTC: Wildseed Damaged"] = {
335179,
},
["Missili di Nebbia"] = {
335182,
335183,
},
["Frost Anima [DNT]"] = {
335184,
},
["Catene Destre di Kael'thas"] = {
335185,
},
["Catene Sinistre di Kael'thas"] = {
335186,
},
["Contusione Ingorda"] = {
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
["Forgiatura della Carne Potenziata"] = {
335199,
},
["[DNT] Summon Kleia and Uther"] = {
335207,
335213,
},
["Covered in Muck [DNT]"] = {
335212,
},
["Saltatore"] = {
335214,
1305392,
},
["Briglie"] = {
335216,
335248,
},
["Checkpoint 0 - Mistveil Tangle [DNT]"] = {
335217,
},
["Channel Anima [DNT]"] = {
335224,
},
["Vergine di Ferro"] = {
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
["Spaccatuono"] = {
335229,
385840,
},
["Mastodonte Cinereo"] = {
335232,
335234,
392536,
392537,
},
["Frantumazione Insaziabile"] = {
335233,
1216012,
1221152,
1221170,
1221174,
},
["Set dello Specchio Mobile"] = {
335238,
335265,
},
["Muro"] = {
335239,
},
["Sete d'Animum"] = {
335240,
335432,
335434,
},
["Urna di Ceneri"] = {
335241,
335446,
},
["Frantumazione Bastioni"] = {
335242,
},
["[DNT] DK Shadow Channel"] = {
335247,
},
["Evocazione: Ve'nari"] = {
335249,
358144,
},
["Ricordi Stritolanti"] = {
335251,
},
["Corte delle Braci"] = {
335252,
},
["La Contessa"] = {
335254,
},
["Mikanikos"] = {
335256,
},
["Decreto d'Introduzione"] = {
335258,
},
["Tritaossa Spietato"] = {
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
["Dardo degli Indegni"] = {
335268,
},
["Signore della Battaglia"] = {
335274,
346369,
346370,
386630,
386631,
386632,
},
["Collettore di Tributi"] = {
335276,
},
["Manifestation Power [DNT]"] = {
335277,
},
["Grifalco Guerratemprato"] = {
335280,
335288,
335701,
},
["Squilibrato"] = {
335282,
386628,
},
["Sistemazione Grifalco"] = {
335283,
},
["Bersaglio di Squilibrato"] = {
335285,
386627,
},
["Consapevolezza Acuta"] = {
335289,
335290,
335917,
335921,
346548,
},
["Carne nel Panico"] = {
335291,
},
["Catena Frantumante"] = {
335295,
},
["Pugni Giganti"] = {
335297,
335298,
},
["Energia delle Ombre di Bargast"] = {
335302,
},
["Manette con Barbigli"] = {
335305,
335306,
342080,
},
["Do Thing [DNT]"] = {
335309,
},
["Protezione Bersaglio Ululato Pietrificante"] = {
335310,
},
["Summon: Devourer (Swarmer) [DNT]"] = {
335311,
},
["Summon: Devourer (Mite) [DNT]"] = {
335312,
},
["Egida del Guardiano"] = {
335313,
},
["Summon: Devourer (Gorger) [DNT]"] = {
335314,
},
["Summon: Devourer (Worldeater) [DNT]"] = {
335315,
},
["Fauce di Thros"] = {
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
["Desiderio Nascosto"] = {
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
["Frangifede"] = {
335344,
357727,
361815,
361816,
361817,
361818,
364237,
},
["Eruzione Famelica"] = {
335351,
335445,
335447,
},
["Contusione con Catena"] = {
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
["Terremoto Pietroso"] = {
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
["Animum Divorato"] = {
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
["Velocità di Movimento Anima Lacerata"] = {
335379,
335381,
},
["Emote To Player Success"] = {
335382,
335394,
},
["Ikaran's Promise (DNT)"] = {
335383,
},
["Carne Debole"] = {
335390,
},
["Brutalize (DNT)"] = {
335393,
},
["Schianto Necrotico"] = {
335399,
1257855,
1257856,
1283703,
},
["Clora's Promise (DNT)"] = {
335402,
},
["Summon Vol'jin in Beastwarrens (DNT)"] = {
335403,
335410,
},
["Evocazione: Guardiano delle Uova"] = {
335407,
},
["Ologramma + Nome"] = {
335408,
},
["Bear and Dragon Conversation"] = {
335409,
},
["[DNT] Remornia (Clickable Box)"] = {
335411,
},
["Assalto Mutevole"] = {
335412,
335413,
},
["Track Hir'eek (DNT)"] = {
335414,
},
["[DNT] Kill Credit: Exit Rift"] = {
335415,
},
["Occhio del Carceriere: Faro delle Anime"] = {
335417,
},
["[DNT] Transition Aura + Trigger Credit, Cancel Phase Aura, Teleport"] = {
335418,
},
["Ping Vol'jin (DNT)"] = {
335422,
},
["Seguace: Thela Sorbianime"] = {
335423,
},
["Speroni Toccati d'Anima"] = {
335424,
},
["Seguace: Scav Tombaprofonda"] = {
335425,
},
["Seguace: Nerith Alacupa"] = {
335426,
},
["Seguace: Scagliapietre"] = {
335427,
},
["Track Shadra (DNT)"] = {
335428,
},
["Seguace: Kaletar il Guaritore"] = {
335429,
},
["Seguace: Ayeleth il Disagiato"] = {
335430,
},
["Rezan Fades (DNT)"] = {
335436,
},
["Lira Eoniana"] = {
335437,
},
["Rezan's Essence (DNT)"] = {
335440,
},
["Piuma Dorata"] = {
335441,
},
["Ser Herne in Posizione"] = {
335442,
},
["Fame Cinerea"] = {
335448,
335449,
},
["Ragno delle Ceneri"] = {
335450,
},
["Sfruttatore"] = {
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
["Colpo Duraturo"] = {
335458,
},
["Catena Restrittiva"] = {
335465,
335476,
},
["[DNT] Anima Crystal Shard Complete 01"] = {
335466,
},
["Anima Sfinita"] = {
335474,
335737,
},
["Occhio del Carceriere: Grado Attuale 05"] = {
335478,
},
["Selezionato: Battle for Azeroth"] = {
335482,
420122,
420123,
},
["Tracciatore Missione Polpetta"] = {
335483,
},
["Testa di Pipistrello"] = {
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
["Ruggito Tagliente"] = {
335495,
335518,
335519,
335521,
},
["[DNT] Ping: Leave Trigger"] = {
335496,
},
["Sferzata di Potenza"] = {
335497,
335523,
335553,
335556,
},
["[DNT] Apply Trigger to Unit"] = {
335498,
},
["Poggioscuro"] = {
335501,
},
["Occhio del Carceriere: Ordine di Morte"] = {
335503,
},
["Tracciatore Missione Scagliapietre"] = {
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
["Trappola dello Specchio"] = {
335516,
335527,
350494,
350495,
350497,
350499,
},
["Giuramento dei Mietitori"] = {
335533,
335539,
},
["Tracciatore Missione Thela"] = {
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
["Anima Risucchiata"] = {
335550,
},
["[DNT] Anima Crystal Shard Complete 10"] = {
335551,
},
["Animum Restante"] = {
335552,
},
["Tracciatore Missione Kaletar"] = {
335554,
},
["Cadenza di Fujieda"] = {
335555,
335558,
383918,
383919,
},
["Pendolo della Rovina Imminente"] = {
335557,
},
["[DNT] Anima Crystal Shard Complete 11"] = {
335560,
},
["Lanciachakram"] = {
335562,
},
["[DNT] Anima Crystal Shard Complete 12"] = {
335563,
},
["[DNT] Anima Crystal Shard Complete 13"] = {
335565,
},
["Borsa di Munizioni"] = {
335566,
356264,
364741,
},
["Portatore di Morte"] = {
335567,
1302277,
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
["Sparizione Silvar"] = {
335573,
},
["Taxi Path - Beat Boss Return"] = {
335575,
},
["Stella Polare dell'Ascendente"] = {
335576,
},
["Osservazione del Saggio"] = {
335577,
335704,
335839,
335842,
347580,
347581,
},
["Vespro della Lucidità"] = {
335578,
335812,
347628,
356503,
},
["Tracciatore Missione Ayeleth"] = {
335580,
335585,
},
["Trasporto Fonte dell'Essenza"] = {
335581,
},
["[DNT] Anima Crystal Shard Complete 18"] = {
335583,
},
["[DNT] Anima Crystal Shard Complete 19"] = {
335584,
},
["Sterminio Immediato"] = {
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
["Artigianato: Talismano dell'Alacrità"] = {
335591,
},
["Talismano dell'Alacrità"] = {
335593,
335596,
338127,
1239928,
1239929,
},
["Volontà del Berserker"] = {
335594,
335597,
},
["Selezionato: Presente"] = {
335595,
},
["Borsa di Polline Luminoso"] = {
335600,
},
["Scheggia di Vetro Argentato"] = {
335601,
},
["Talismano della Persistenza"] = {
335602,
335603,
338075,
},
["Artigianato: Talismano della Persistenza"] = {
335605,
},
["Marchiato per la Raccolta"] = {
335606,
457357,
},
["Granulo di Sete di Sangue"] = {
335607,
},
["Frammento di Corna Maestose"] = {
335608,
},
["[DNT] Anima Crystal Shard Complete 22"] = {
335609,
},
["Animum Recuperato"] = {
335610,
},
["Capsula di Puro Chiaro di Luna"] = {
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
["Talismano del Beneficio 4"] = {
335618,
},
["Talismano della Discordia"] = {
335619,
338128,
338129,
338130,
},
["Punta di Freccia Seghettata"] = {
335620,
},
["[DNT] Anima Crystal Shard Complete 25"] = {
335621,
},
["[DNT] Anima Crystal Shard Complete 26"] = {
335622,
},
["Talismano del Beneficio 5"] = {
335624,
},
["[DNT] Anima Crystal Shard Complete 27"] = {
335625,
},
["Talismano della Concentrazione"] = {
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
["Corda d'Arco Macchiata di Sangue"] = {
335630,
},
["[DNT] Anima Crystal Shard Complete 30"] = {
335631,
},
["Mirino del Venditore di Morte"] = {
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
["Sangue Secco della Bestia"] = {
335643,
},
["Granulo di Polline Bianco"] = {
335644,
},
["Insetto Perfettamente Conservato"] = {
335645,
},
["Assalto Potenziato"] = {
335646,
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
["Attivazione Scorciatoia Dritta"] = {
335663,
},
["[DNT] Teleport: Waystone"] = {
335665,
},
["Pergamena del Teletrasporto: Teatro del Dolore"] = {
335671,
},
["Ripped Soul Despawn Cosmetic"] = {
335672,
},
["Sky Battle RTC"] = {
335673,
},
["Steward Hold Broom (NOT SWEEPING ANIM) - Breakable"] = {
335688,
},
["Petalo di Fiore Inaridito"] = {
335689,
},
["Altra Metà"] = {
335691,
},
["Reverse Cast Other Half (DEMON CREATOR)"] = {
335692,
},
["Impeto di Dolore"] = {
335694,
},
["Artigianato: Kit del Fabbro dei Kyrian"] = {
335696,
},
["Caricamento Scudo"] = {
335697,
335815,
335819,
},
["Braccio di Oonar"] = {
335698,
},
["Sigillo dei Ricordi Infestanti"] = {
335700,
335705,
},
["Attraversamento per il Vivaio della Regina"] = {
335702,
},
["Vivaio della Regina"] = {
335703,
335787,
344292,
344304,
},
["Evocazione: Condannato"] = {
335709,
335732,
335835,
},
["Ordine del Carceriere"] = {
335710,
},
["Completamento Bombardamento"] = {
335712,
350255,
366460,
399676,
400501,
},
["Disperazione Tetra"] = {
335713,
},
["Convergenza Armonica"] = {
335714,
},
["Seguace: Kythekios"] = {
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
["Evocazione: Sparizione Mancante"] = {
335728,
},
["Debilitazione d'Animum"] = {
335730,
},
["Lancio Potenziato"] = {
335735,
335736,
},
["A Disagio"] = {
335738,
},
["Anello dell'Amicizia Gemella"] = {
335741,
},
["Seguace: Teliah"] = {
335742,
},
["Seguace: Telethakas"] = {
335743,
},
["Carica Massiccia"] = {
335744,
335748,
335756,
335761,
396600,
396601,
},
["Grow Aura"] = {
335745,
},
["Scheggia di Corteccia Indurita"] = {
335747,
},
["Summon Memories [DNT]"] = {
335749,
},
["Missile: Summon Memories [DNT]"] = {
335750,
},
["Zannaossea Corpulento"] = {
335753,
},
["Bobina di Cavo"] = {
335754,
335757,
},
["Zannaossea Funesto"] = {
335755,
},
["Riverbero Sismico"] = {
335758,
335759,
335760,
382956,
424889,
},
["Filatela Luminoso"] = {
335762,
},
["Esecuzione Canzone"] = {
335763,
},
["Cucciolo di Plasmaossa"] = {
335764,
},
["Sputaveleno Brulicante"] = {
335765,
},
["Goccia di Spirito Condensato"] = {
335766,
},
["Trascinamento Inesorabile"] = {
335767,
},
["Frantumazione Anima"] = {
335768,
335794,
335801,
336856,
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
},
["Credit - Gazed into the Mirror [DNT]"] = {
335770,
},
["Cristallo Focalizzante dell'Energia"] = {
335771,
},
["Stand Here [DNT]"] = {
335772,
},
["Ballerino di Valzer Venthyr"] = {
335773,
},
["Scudo Inflessibile"] = {
335774,
335775,
335776,
335777,
335778,
346693,
346694,
},
["[DNT] Send Event to Khaliiq"] = {
335782,
},
["Alla Ricerca di Darion"] = {
335785,
},
["Attraversamento dal Vivaio della Regina"] = {
335786,
},
["Tracciatore Missione Kythekios"] = {
335788,
},
["Kill Credit: Soulbind with Draven"] = {
335790,
},
["Ping Spell Bunny"] = {
335797,
},
["Tracciatore Missione Teliah"] = {
335799,
335818,
335830,
335841,
},
["Tiro Lancia Selvaggia"] = {
335802,
},
["Trasporto Lancia Selvaggia"] = {
335803,
},
["Truppe di Mograine"] = {
335804,
},
["Bastione dell'Arconte"] = {
335805,
335806,
335809,
335816,
},
["Presente Selezionato"] = {
335807,
},
["[DNT] Shielded Charging"] = {
335808,
},
["\"Restless Dreamer\" Second Conversation"] = {
335810,
},
["Attacco dei Kyrian"] = {
335813,
},
["Tono Pulito"] = {
335820,
335821,
335826,
},
["Anima Ring [DNT]"] = {
335823,
},
["Ammaliamento Bestia"] = {
335825,
},
["[DNT] Fel Reaver Spawn"] = {
335827,
},
["[DNT] Ping Self"] = {
335828,
356473,
},
["Liberazione Mograine"] = {
335829,
},
["Utilizzo Equipaggiamento"] = {
335832,
},
["Kleia Skill 2 (DNT)"] = {
335833,
},
["Kleia Skill 3 (DNT)"] = {
335834,
},
["Cimitero"] = {
335838,
383269,
383313,
1242218,
1263602,
},
["Tormento d'Angoscia"] = {
335840,
335851,
},
["Kill Credit: Soulbind with Theotar"] = {
335846,
},
["Fine dell'Illusione"] = {
335848,
335850,
},
["Talismano dell'Energizzazione"] = {
335849,
},
["Talismano del Beneficio 7"] = {
335852,
335854,
},
["Teletrasporto dell'Alienatore"] = {
335855,
},
["Ride dragon [DNT]"] = {
335860,
},
["Olio della Forza Eterea"] = {
335861,
},
["Distruzione Pietra del Peccato"] = {
335862,
},
["Bomba Larva"] = {
335865,
335866,
335867,
335869,
335877,
336417,
344005,
},
["Schianto della Pietra del Peccato"] = {
335868,
},
["Quest Complete: Ancient Sinstone [DNT]"] = {
335871,
},
["Elegia del Crepuscolo"] = {
335875,
},
["Sprone al Grifalco"] = {
335876,
},
["Infestazione Rampicante"] = {
335881,
335882,
340648,
340649,
},
["Flap!"] = {
335883,
},
["Ritorno di Temel"] = {
335884,
},
["Temel Aura"] = {
335885,
},
["Armonia Terrestre"] = {
335886,
382020,
},
["Post Darkreach [DNT]"] = {
335887,
},
["Nucleo della Marea Primordiale"] = {
335889,
382045,
},
["Volo da Poggioscuro"] = {
335890,
},
["Totem della Marea dello Spiritista"] = {
335891,
335892,
404522,
404523,
},
["Focus Naturale di Jonat"] = {
335893,
335894,
347815,
},
["Attuatori della Lava Primordiale"] = {
335895,
335896,
},
["Ossa di Lupo del Taumaturgo"] = {
335897,
},
["Mangiatore di Messaggeri"] = {
335898,
},
["Retaggio della Megera del Gelo"] = {
335899,
335901,
},
["Allied Forces [dnt]"] = {
335905,
},
["Rimozione Trascinamento Inesorabile"] = {
335906,
},
["Portata Principale"] = {
335908,
},
["Dolce"] = {
335909,
},
["Vortice Necrotico"] = {
335918,
},
["Plasmatura Ragnatela"] = {
335919,
},
["Riparazione Ragnatela dell'Anima"] = {
335920,
},
["[DNT] Javelin Visual"] = {
335922,
},
["Vincolo di Poltiglia"] = {
335926,
},
["Pollo Spirituale sulla Testa"] = {
335929,
},
["Giudizio Affilato"] = {
335930,
},
["Impulso Congelante"] = {
335938,
335955,
335956,
},
["Arti Congelanti"] = {
335946,
},
["[DNT] Heraclor Kills a Unit"] = {
335950,
},
["Espulsione Divorante"] = {
335954,
335968,
},
["Potere del Primus"] = {
335958,
335959,
335961,
361409,
361667,
},
["Rimozione Poggioscuro"] = {
335964,
},
["Pustola Ribollente"] = {
335966,
},
["Timido Melvin"] = {
335969,
},
["Cancel Stand Here [DNT]"] = {
335971,
},
["Larva di Pidocchio della Piaga"] = {
335972,
},
["Evocazione: Barricata di Collisione"] = {
335973,
},
["Larva di Necropidocchio"] = {
335974,
},
["Segnalatore del Coraggio"] = {
335975,
},
["Larva Banchettante"] = {
335977,
},
["Spina Turbinante"] = {
335979,
},
["Dorsosso"] = {
335980,
338057,
},
["Febbre della Piaga"] = {
335982,
},
["Evocazione: Succhiavita"] = {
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
["Incantamento Ragnatela dell'Anima"] = {
335993,
},
["Fungovespro Vincolante"] = {
335994,
335995,
},
["Mentalfungo Nebbioso"] = {
335996,
},
["Ira Infuocata"] = {
335997,
336000,
336004,
336007,
336008,
},
["Remove final Barrier - Event [DNT]"] = {
336001,
},
["Ira della Regina"] = {
336003,
336006,
},
["Il Penitente"] = {
336009,
336011,
},
["Remove: 1 Extra Invitation [DNT]"] = {
336013,
},
["Rimozione Battaglia"] = {
336017,
},
["Micromante"] = {
336020,
},
["Olio Invertebrato"] = {
336021,
},
["Boss 01 RP Charge to Dest"] = {
336023,
},
["Unghia del Piede"] = {
336024,
},
["Boss 01 RP Knock Down"] = {
336025,
},
["Filtrofunghi Increspati"] = {
336026,
},
["Mattofungo Ruvido"] = {
336027,
},
["Cuorfungo Pesante"] = {
336028,
},
["Mu'dud"] = {
336030,
338058,
},
["Vespa Alamarcia"] = {
336031,
},
["Vomito Incontrollato"] = {
336033,
},
["Tracciatore Missione Ispiron"] = {
336035,
},
["Ossazanna"] = {
336036,
},
["Orlo dell'Oblio"] = {
336037,
},
["Alalacera Immaturo"] = {
336038,
},
["Alalacera Raccapricciante"] = {
336039,
1263383,
},
["Bubbone di Cuorfungo"] = {
336040,
},
["Grifalco d'Ossa Ricucite"] = {
336041,
338052,
},
["Grifalco della Morte Gigantesco"] = {
336042,
},
["Vertigine di Mentalfungo"] = {
336043,
},
["Infermità da Mattofungo"] = {
336044,
},
["Grifalco della Piaga Predatore"] = {
336045,
},
["[DNT] Create Items"] = {
336049,
},
["Aura: Do Things After Exit Scenario [DNT]"] = {
336050,
},
["Espulsione Bruciante"] = {
336051,
336052,
336056,
},
["Inseguitore delle Foreste"] = {
336054,
},
["Abilità di sopravvivenza"] = {
336055,
},
["Acquitrino Bruciante"] = {
336057,
336134,
345630,
},
["Ricordi Immobili"] = {
336059,
344931,
344932,
},
["Carica di Poltiglia"] = {
336061,
336090,
336105,
},
["Rinascita di Lava dell'Oratore del Vento"] = {
336063,
336065,
378268,
378269,
},
["Calcavespro Impavido"] = {
336064,
},
["Nube Riflettente"] = {
336069,
},
["Nella Borsa"] = {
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
["Gormino nel Sacco"] = {
336092,
336109,
339620,
339621,
},
["[DNT] Summon Abomination"] = {
336094,
},
["Valuta"] = {
336095,
336113,
336198,
1251089,
1251296,
1251591,
1254073,
},
["Fumi Disorientanti"] = {
336096,
},
["Nebbia Fatua Catturata"] = {
336097,
},
["Uccisione Abominio"] = {
336099,
336106,
},
["Ping Barricata"] = {
336100,
},
["Baccello d'Animum Instabile"] = {
336108,
},
["Remove Guardian Aura From Player"] = {
336112,
},
["Massacro degli Alacupa"] = {
336114,
336115,
},
["Potenziamento Rituale"] = {
336117,
336119,
1289191,
1289234,
1307171,
},
["Trasporto Sacca di Gorm"] = {
336118,
},
["Gormoni"] = {
336123,
},
["Knockerbocker's Wares [DNT]"] = {
336129,
336189,
336274,
},
["Onda d'Urto Distruttiva"] = {
336137,
},
["I Dreamed a Dream: Client-Side Scene"] = {
336138,
},
["Attenzione alle Scarpe!"] = {
336140,
},
["Prisma d'Ombrofuoco"] = {
336142,
336143,
},
["Passo Rilassato"] = {
336147,
343296,
},
["Stile Impeccabile"] = {
336150,
},
["WQ Active"] = {
336152,
},
["Rana nello Zaino"] = {
336156,
},
["Riserve di Draka"] = {
336157,
},
["Trasporto Celere"] = {
336159,
},
["Servizio Celere"] = {
336160,
},
["Nebbia Profonda"] = {
336177,
},
["Vesti del Collaboratore"] = {
336178,
342094,
},
["Joyful Aura (DNT)"] = {
336179,
},
["Scarica di Disperazione"] = {
336183,
},
["Ingredienti Squisiti"] = {
336184,
},
["Gnam! Gnam! Gnam!"] = {
336185,
},
["Chopping (DNT)"] = {
336186,
},
["Preda Solitaria"] = {
336190,
336258,
},
["Vittoria Indelebile"] = {
336191,
336642,
},
["Maestria dell'Anima - Artigiani"] = {
336194,
},
["Maestria dell'Anima - Architetti"] = {
336195,
},
["Maestria dell'Anima - Tessitori dell'Animum"] = {
336196,
},
["Maestria dell'Anima - Tutti"] = {
336197,
},
["WAWheelBarrowStand [DNT]"] = {
336202,
},
["[DNT] Ping: Darion Pull"] = {
336205,
},
["Eruzione di Basalto"] = {
336206,
},
["[DNT] Pull Player"] = {
336207,
},
["Trappola dell'Alienatore"] = {
336208,
336209,
},
["Giuramento del Soldato"] = {
336210,
336212,
},
["Quest Complete: Faulty Fireworks [DNT]"] = {
336213,
},
["Richiesta di Duello"] = {
336219,
336236,
},
["Seguace: Alagioia"] = {
336220,
},
["Seguace: Fogliavespro"] = {
336221,
},
["Assalto del Duellante"] = {
336222,
},
["Seguace: Karynmwylyann"] = {
336223,
},
["Seguage: Gessino"] = {
336224,
},
["Seguace: Lloth'wellyn"] = {
336226,
},
["Seguace: Yira'lya"] = {
336227,
},
["Disperazione Echeggiante"] = {
336228,
},
["Tiro del Duellante"] = {
336234,
},
["Pettegolezzi Dilaganti"] = {
336238,
336391,
336457,
},
["Ombra Rassicurante"] = {
336239,
336808,
336885,
},
["Palato Raffinato"] = {
336243,
},
["Emblema di Gratitudine"] = {
336245,
337470,
337471,
},
["Urto Viscido"] = {
336246,
},
["Anima della Festa"] = {
336247,
},
["Tracciatore Missione Alagioia"] = {
336248,
},
["Kill Credit: Wayward Gormling"] = {
336251,
},
["Scaracchio Appiccicoso"] = {
336252,
},
["Espulsione di Fango"] = {
336255,
},
["Tracciatore Missione Fogliavespro"] = {
336259,
},
["Tracciatore Missione Karynmwylyann"] = {
336261,
},
["Tracciatore Missione Gessino"] = {
336263,
},
["Mord'rethar Aura"] = {
336264,
},
["Tracciatore Missione Lloth'wellyn"] = {
336265,
},
["Concentrazione Rapida"] = {
336266,
336267,
336269,
373474,
373475,
},
["Rabbia Traboccante"] = {
336270,
},
["Evocazione: Sfera del Teletrasporto"] = {
336275,
},
["Rabbia Esplosiva"] = {
336277,
336279,
337996,
337997,
413584,
},
["Recupero Ricordi"] = {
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
["Segnale d'Avanzata"] = {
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
["Grano di Radice di Semebrado"] = {
336307,
},
["Validated Objectives Completed (DNT)"] = {
336308,
},
["Zayhad Final Credit (DNT)"] = {
336310,
},
["Ragnetto Mangiasangue"] = {
336311,
},
["Apparato Armonioso"] = {
336314,
},
["Ragnetti Neonati"] = {
336320,
},
["Teleport From Finale Scenario [DNT]"] = {
336324,
},
["Teiera Fortunata di Tubbins"] = {
336325,
},
["Deposito d'Animum"] = {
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
["Aspirazione delle Anime"] = {
336347,
336348,
418617,
},
["Recovering Memories (DNT)"] = {
336353,
},
["Energia Infuocata"] = {
336358,
374031,
},
["Evocazione: Poltiglie"] = {
336361,
405589,
405590,
},
["Dono Generoso"] = {
336362,
336378,
},
["Ping Self: Find Rare Mushroom [DNT]"] = {
336363,
},
["Avvio Missione"] = {
336364,
345901,
349867,
360028,
362891,
},
["TP Credit"] = {
336366,
},
["Perk 7: Quest Complete [DNT]"] = {
336368,
},
["Stimolante Instabile"] = {
336369,
},
["Ombre Cauterizzanti"] = {
336370,
336373,
459990,
459992,
},
["Resistenza Critica"] = {
336371,
336372,
},
["Globo Bruciante"] = {
336374,
},
["[DNT] Return Hammer"] = {
336375,
},
["Offerta Dono Generoso"] = {
336376,
},
["Negazione del Dolore"] = {
336379,
},
["[DNT] Dummy Visual"] = {
336381,
462561,
},
["Stigia Instabile"] = {
336383,
},
["Cancel Rooted Memories (DNT)"] = {
336386,
},
["Sfera dell'Essenza Sigillata"] = {
336387,
},
["Evocazione: Carriola"] = {
336403,
},
["Preveggenza della Morte"] = {
336409,
},
["Gossip Blocker [DNT]"] = {
336410,
},
["Qualità"] = {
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
["Scintilla della Morte"] = {
336412,
},
["La Torcia della Sfida"] = {
336414,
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
["Accensione della Fiamma della Sfida"] = {
336442,
},
["Legendary Crafting - Armor - Pants (DNT)"] = {
336443,
},
["Cristallizzazione di Massa"] = {
336448,
},
["Baluardo di Maldraxxus"] = {
336449,
336450,
336451,
357426,
357427,
357428,
},
["Furia Interiore"] = {
336452,
},
["Applicazione Fase"] = {
336454,
342365,
},
["Credit - Asked for Transport to Mushroom Ring [DNT]"] = {
336455,
},
["[DNT] Replace Hammer"] = {
336459,
},
["Freddo Implacabile"] = {
336460,
},
["Met Marasmius (DNT)"] = {
336462,
},
["Detonazione Olio di Nucleombra"] = {
336463,
},
["Credit - Met Marasmius [DNT]"] = {
336464,
},
["Scudo di Luce Pulsante"] = {
336465,
336850,
},
["Volta dei Cieli"] = {
336470,
},
["Nucleo Tremante"] = {
336472,
},
["[DNT] Slime Trigger"] = {
336474,
},
["Credit Eligible"] = {
336476,
},
["Atmosfera di Corte"] = {
336483,
336484,
},
["Cenere d'Ossa di Non Morti"] = {
336485,
},
["On the Island (DNT)"] = {
336487,
},
["Candela Santificata"] = {
336489,
},
["Umori e Tributi degli Ospiti"] = {
336490,
},
["Punteggio Totale"] = {
336491,
},
["Fiore di Fuoco Essiccato"] = {
336492,
},
["Foglia Caduta Intatta"] = {
336493,
},
["Credit - Got Compost [DNT]"] = {
336495,
},
["Destini Intrecciati"] = {
336496,
1249215,
},
["[DNT] Periodic Dummy Ping"] = {
336500,
},
["Rilassante"] = {
336502,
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
1224518,
1250001,
},
["Riflesso Cristallino"] = {
336507,
336509,
401211,
401212,
},
["Tutorial Scenario Start [DNT]"] = {
336510,
},
["Creazione Bottiglia"] = {
336511,
},
["Quest Complete: Blob of Slime [DNT]"] = {
336513,
},
["Maleficio Minore"] = {
336514,
336519,
},
["Sfregio Inclemente"] = {
336515,
},
["Ascia Runica dei Maldraxxi"] = {
336516,
},
["50% increased crit damage/healing test"] = {
336518,
},
["10% shadow bolt crit damage % modifier"] = {
336521,
},
["Propulsione Ghiacciata"] = {
336522,
378433,
},
["Quest Complete: Cluster of Seeds [DNT]"] = {
336523,
},
["Cancel Minor Hex"] = {
336525,
},
["Assalti Calcolati"] = {
336526,
},
["Beneficio: Specchio della Vanità"] = {
336527,
},
["Beneficio: Manichini d'Allenamento"] = {
336528,
},
["Beneficio: Beneficio 18"] = {
336529,
},
["Beneficio: Beneficio 19"] = {
336530,
},
["Beneficio: Slips"] = {
336531,
},
["Beneficio: Beneficio 21"] = {
336532,
},
["Visioni di Sire Denathrius"] = {
336533,
},
["Beneficio: Cappello da Festa dell'Alfiere della Festa"] = {
336534,
},
["Beneficio: Beneficio 24"] = {
336535,
},
["Beneficio: Beneficio 25"] = {
336536,
},
["Beneficio: Beneficio 26"] = {
336537,
},
["Beneficio: Beneficio 27"] = {
336538,
},
["Beneficio: Beneficio 28"] = {
336539,
},
["Beneficio: Beneficio 29"] = {
336540,
},
["Beneficio: Beneficio 30"] = {
336541,
},
["Presa del Profondo"] = {
336543,
},
["Traslocazione Cronomagica"] = {
336545,
},
["Bastone Runico dei Maldraxxi"] = {
336546,
346551,
},
["Vetro d'Argento Santificato"] = {
336549,
},
["Lama Runica dei Maldraxxi"] = {
336550,
},
["Condotto dell'Animum"] = {
336551,
336555,
},
["Sguardo Purificante"] = {
336559,
336561,
},
["Getto Divorante"] = {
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
["Animum Rovente"] = {
336563,
},
["Martello della Purificazione"] = {
336566,
},
["Ululato Discordante"] = {
336567,
},
["Morso di Ghiaccio"] = {
336569,
},
["Rabbia Virtuosa"] = {
336578,
},
["Scheggiola di Avvizzibosco"] = {
336586,
336587,
},
["Fronda del Risvegliatore"] = {
336588,
},
["Vigilanza della Guardia della Regina"] = {
336592,
336595,
336791,
},
["Bug - Track target in channel issue"] = {
336594,
},
["Offensiva Coordinata"] = {
336598,
336602,
},
["Grida Distruttive"] = {
336601,
},
["Apertura Condotto"] = {
336604,
},
["Radice del Setacciatore d'Anime"] = {
336606,
336608,
336609,
336610,
},
["Balestra del Terrore"] = {
336611,
},
["Cinghia di Cuoio Consumata"] = {
336612,
},
["Protezione dell'Inverno"] = {
336613,
382424,
},
["Brace Oscurata"] = {
336615,
336619,
},
["Vincolo di Xuen"] = {
336616,
345690,
392986,
393058,
},
["Timer Corte delle Braci"] = {
336617,
336620,
336622,
336623,
},
["Baluardo della Lealtà"] = {
336618,
336621,
},
["9.0 Carry Maldraxxus Thread Spool"] = {
336624,
},
["Tomo dello Sconfitto"] = {
336625,
},
["Condotto di Poltiglia"] = {
336626,
347552,
},
["Evocazione: Bobina di Fildilama"] = {
336627,
},
["Guisarma Eterna"] = {
336628,
336629,
},
["Respiro Fondamentale"] = {
336632,
336637,
336638,
342330,
},
["Fenditura Divoratrice"] = {
336641,
336833,
336835,
336837,
363122,
},
["Sestante Calibrato"] = {
336643,
},
["Ride Runestag (DNT)"] = {
336644,
},
["Evocazione: Collisione Baluardo Scheletrico"] = {
336645,
},
["Nova della Fenditura"] = {
336646,
336648,
336653,
336654,
},
["Paura della Perdita"] = {
336652,
},
["Prova: Mortimer il Folle"] = {
336655,
},
["Uscita Fenice Rinata"] = {
336658,
},
["Comando: Scatto d'Ira"] = {
336659,
},
["Nuovo Amico"] = {
336665,
390446,
397178,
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
["Prova: Athanos"] = {
336675,
},
["Teiera Formale"] = {
336676,
336689,
},
["Tè Formale di Stefan"] = {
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
["Apprendimento Animorfosi"] = {
336692,
},
["Stendardo della Sfida"] = {
336694,
},
["Promosso"] = {
336695,
340344,
},
["ReverseCast: Challenge (JDA)"] = {
336696,
336698,
340347,
},
["Duello Informale"] = {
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
["Ricezione Dono"] = {
336703,
336704,
337624,
},
["No Guard Gossip [DNT]"] = {
336706,
},
["Evocazione: Crostacei"] = {
336709,
},
["Rifiuto Schifoso"] = {
336710,
336712,
336713,
336715,
341242,
},
["Contenitore d'Animum Pericoloso"] = {
336711,
},
["Pozione della Fortificazione"] = {
336714,
},
["Piastra Ossea Fiammeggiante"] = {
336716,
},
["Libro dei Rituali"] = {
336717,
336718,
336719,
},
["Rituale della Debolezza"] = {
336720,
},
["Rituale della Decadenza"] = {
336721,
},
["Rituale del Destino"] = {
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
["Freccia Infusa"] = {
336728,
336729,
},
["Equilibrio Elementale"] = {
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
["Disfatta Ardente della Spaccacieli"] = {
336734,
378310,
},
["Elementi Profondamente Radicati"] = {
336738,
378270,
},
["Promemoria Ancestrale"] = {
336741,
},
["Apparato da Bracconaggio di Nesingwary"] = {
336743,
336744,
378759,
378761,
},
["Campana Elisia Silente"] = {
336750,
},
["Lancia Selvaggia"] = {
336753,
336754,
},
["Manifestazione del Vincolo"] = {
336756,
},
["Rigenerazione Irta"] = {
336757,
},
["Carapace Destabilizzato"] = {
336758,
337258,
},
["Bastone della Foresta di Rovi"] = {
336760,
},
["Tocco dell'Angoscia"] = {
336763,
},
["Vincolo di Giada"] = {
336773,
388031,
},
["Summon Devourer [DNT]"] = {
336776,
},
["Impeto Fondamentale"] = {
336777,
},
["[DNT] Glutharn's Chest Locked"] = {
336781,
},
["Chiave dei Necroratori"] = {
336784,
},
["Cancel Slaughter Ping"] = {
336785,
},
["Placement Visual"] = {
336786,
},
["Corpse Tickler Launch to Player"] = {
336790,
},
["Mordretha Spawn RP Aura"] = {
336793,
},
["Flusso Paralizzante"] = {
336796,
336797,
336799,
},
["Generic Ping to Self"] = {
336798,
342313,
372251,
372252,
372253,
372255,
1244495,
},
["Taxi Taxi to the Top"] = {
336800,
342640,
},
["Fenditura Infestante"] = {
336801,
},
["Scenario Completed [DNT]"] = {
336802,
},
["Morso Vuoto"] = {
336803,
355214,
},
["Artigli Irregolari"] = {
336810,
},
["Contusione Divoratrice"] = {
336811,
},
["Nebbia Risplendente"] = {
336812,
388020,
},
["Equipaggiamento Danneggiato"] = {
336814,
},
["Catalyst Beam Visual"] = {
336815,
},
["Comando Feroce"] = {
336819,
378743,
},
["Liberazione Anime"] = {
336820,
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
["Cascata Infernale"] = {
336821,
336832,
},
["Morso del Cobra del Destafiamme"] = {
336822,
336826,
},
["Frantumazione Debilitante"] = {
336834,
1236957,
},
["[DNT] Generic - Flying Kyrian Channel Omni Special"] = {
336836,
},
["Fame Letale"] = {
336838,
},
["Ysera Bombing Run (DNT)"] = {
336840,
},
["Fiamma della Battaglia"] = {
336841,
346746,
},
["Vilfessure"] = {
336842,
336843,
344858,
344860,
344861,
344863,
},
["Zanne Perforanti del Predatore di Rylak"] = {
336844,
336845,
},
["Immagine Evocata"] = {
336846,
},
["Glaive Collection (DNT)"] = {
336847,
},
["9.0 Archaeology Power"] = {
336848,
},
["Focus Preciso dell'Artiglio dell'Aquila"] = {
336849,
336851,
389449,
389450,
},
["Maestro della Fiamma"] = {
336852,
384174,
1217750,
},
["Ingredienti Fortificanti"] = {
336853,
336874,
},
["Collasso Divorante"] = {
336854,
337496,
345636,
},
["Ping Tender"] = {
336855,
},
["Vil Armamento"] = {
336857,
336859,
},
["Spia Posseduta"] = {
336860,
},
["Nucleo Pulsante d'Abominio"] = {
336864,
336865,
336871,
},
["Focus della Brace"] = {
336866,
},
["Astuzia dell'Inseguitore di Serpenti"] = {
336870,
378888,
},
["Prodigio Arcano"] = {
336873,
},
["Send Event: Mortal Soul Image [DNT]"] = {
336876,
},
["Send Event: Winter Queen Image [DNT]"] = {
336877,
},
["Segreti della Veglia Impassibile"] = {
336878,
336892,
},
["Empower Area (soulshape) [DNT]"] = {
336883,
},
["Intorpidimento Persistente"] = {
336884,
336887,
},
["Precisione Fatua"] = {
336886,
336889,
383782,
383783,
},
["Incantamento dello Spezzavolontà"] = {
336888,
},
["Crollo Frastornante"] = {
336890,
336891,
},
["Caos Terrificante"] = {
336893,
},
["Gemelli delle Sacerdotesse del Sole"] = {
336897,
373466,
},
["Marchio del Tiratore"] = {
336898,
},
["Assalti Frustranti del Predatore di Rylak"] = {
336901,
},
["Iniettori di Veleno Latente"] = {
336902,
336903,
336904,
},
["Chelra il Muro di Lame"] = {
336905,
336906,
},
["Frammenti d'Ossa del Macellaio"] = {
336907,
336908,
347827,
},
["L'Alfiere della Festa"] = {
336909,
},
["Edificio: Pozza dei Dragatori"] = {
336912,
},
["Edificio: Sala del Corpo di Guardia"] = {
336913,
347294,
},
["Personale: Decoratori Dragatori"] = {
336914,
},
["Personale: Tecnici di Scena"] = {
336916,
},
["Personale: Ambasciatore"] = {
336918,
336937,
339146,
339147,
},
["Personale: Camerieri"] = {
336925,
},
["Personale: Buttafuori"] = {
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
["Vulcano Attivo"] = {
336955,
336956,
337156,
337188,
337196,
337198,
337199,
338289,
},
["Vulcani Dormienti"] = {
336957,
},
["Vulcano Dormiente"] = {
336958,
},
["Adventures Debug - Ardenweald"] = {
336959,
338350,
},
["Sputo di Braci"] = {
336964,
},
["Derviscio d'Animum"] = {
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
["Dalle Ceneri"] = {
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
["Trappola Accecante"] = {
336971,
336975,
336991,
},
["Strilli Ultraterreni"] = {
336972,
346652,
},
["Terreni Ghiacciati"] = {
336973,
},
["Follia Stridente"] = {
336974,
},
["Beneficio: Anfitrioni"] = {
336980,
},
["Beneficio: Antipasto"] = {
336981,
},
["Beneficio: Assaggio d'Animum"] = {
336982,
},
["Beneficio: Sedie Comode"] = {
336983,
},
["Consegna del Dolore"] = {
336984,
},
["Soul Warden Spell Visual"] = {
336985,
337016,
337017,
337018,
},
["Potenziamento: Lista degli Ospiti"] = {
336986,
336987,
336988,
},
["Animum Esposto"] = {
336990,
},
["Disciplina del Bosco"] = {
336992,
},
["Update Timers [DNT]"] = {
336993,
},
["Dono del Lich"] = {
336999,
},
["[DNT] Absorption Complete FX"] = {
337004,
},
["Gancio Potente"] = {
337006,
337679,
337711,
341713,
},
["Torpore del Sognatore"] = {
337014,
},
["Seme dell'Animum"] = {
337015,
337024,
337175,
344447,
},
["Utilizzo Veicolo Dicchiupo"] = {
337019,
337740,
337895,
},
["Pioggia Oscura"] = {
337021,
337026,
337027,
337028,
337029,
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
["Cuorpeccato"] = {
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
["Vortice dell'Animum"] = {
337036,
337115,
337118,
341649,
344443,
},
["Aumento Conoscenza"] = {
337039,
},
["[DNT] Generic - Kyrian Beam Channel on Stalkers"] = {
337040,
},
["Conoscenza del Ritualista"] = {
337041,
},
["Trasformazione Spina"] = {
337042,
},
["Reliquia della Sinergia Demoniaca"] = {
337057,
337060,
},
["Ira degli Ascesi"] = {
337058,
},
["Abilità di Classe dei Venthyr"] = {
337059,
},
["Chiusura Accesso all'Area"] = {
337062,
},
["Raffica di Dardi Cinerei"] = {
337063,
},
["Voce Dimenticata"] = {
337064,
},
["Escissione"] = {
337071,
1307498,
},
["Raffica di Ombramorte"] = {
337072,
},
["Favore di Mikanikos"] = {
337076,
},
["Stima di Mikanikos"] = {
337077,
},
["Trasferimento Rapido"] = {
337078,
337079,
},
["Dono di Mikanikos"] = {
337080,
},
["Credit - Convinced Nadjia[DNT]"] = {
337081,
},
["Risonanza Avvolgente"] = {
337082,
},
["Cosmetic FX"] = {
337083,
337094,
},
["Tecnica di Ruzzolamento"] = {
337084,
},
["Decreto: Dono di Mikanikos"] = {
337086,
},
["Malizia Prosciugata"] = {
337087,
337090,
},
["Decreto: Stima di Mikanikos"] = {
337088,
},
["Decreto: Favore di Mikanikos"] = {
337089,
},
["Favore di Baccaluna"] = {
337091,
},
["Stima di Baccaluna"] = {
337092,
},
["Colore"] = {
337093,
},
["Dono di Baccaluna"] = {
337095,
},
["Rovi Spinosi"] = {
337098,
},
["Palingenesi del Sole Nascente"] = {
337099,
337101,
},
["Canto Funebre Soverchiante"] = {
337102,
337109,
337112,
337121,
},
["Decreto: Dono di Baccaluna"] = {
337103,
},
["Decreto: Stima di Baccaluna"] = {
337104,
},
["Decreto: Favore di Baccaluna"] = {
337105,
},
["Agonia Perpetua di Azj'aqir"] = {
337106,
},
["Raffica di Dardi del Terrore"] = {
337110,
},
["Tempesta d'Animum"] = {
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
["Birra Bollente"] = {
337119,
383698,
},
["Ira Malefica"] = {
337122,
337125,
387013,
387014,
},
["Criocongelamento"] = {
337123,
382292,
},
["Creazione Nota"] = {
337127,
},
["Nuova Recluta"] = {
337129,
342978,
343512,
343515,
},
["Ombramorte"] = {
337131,
},
["Prova: Echthra"] = {
337133,
},
["Fermento Celestiale"] = {
337134,
},
["Potenziale Implosivo"] = {
337135,
337139,
},
["Energia Dirottata"] = {
337136,
337137,
382270,
382272,
},
["Evocazione del Terrore dell'Inquisitore Tetro"] = {
337141,
337142,
342997,
},
["Amuleto di Eurydea"] = {
337143,
337150,
},
["Favore della Contessa"] = {
337145,
},
["Forze dell'Incubo Cornuto"] = {
337146,
},
["Stima della Contessa"] = {
337147,
},
["Dono della Contessa"] = {
337148,
},
["Decreto: Dono della Contessa"] = {
337151,
},
["Decreto: Stima della Contessa"] = {
337152,
},
["Decreto: Favore della Contessa"] = {
337153,
},
["Focus Snervante"] = {
337154,
337155,
384042,
384043,
},
["Canzone Triste"] = {
337157,
},
["Volcano Cosmetic"] = {
337158,
},
["Nucleo Ardente della Pena del Ragno"] = {
337159,
337161,
},
["Profondità della Pazzia"] = {
337162,
383922,
},
["Evocazione: Tavolo delle Cuciture"] = {
337165,
},
["Braci degli Azj'aqir"] = {
337166,
},
["Follia degli Azj'aqir"] = {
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
["Contenitore della Volontà Oscura"] = {
337173,
},
["Credit - Recruiting Poster Placed [DNT]"] = {
337174,
},
["I'm a Bird"] = {
337179,
},
["Cancel I'm a Bird"] = {
337181,
},
["Arena Boss - Plague Doctor Spawn Cosmetic"] = {
337185,
},
["Arena Boss - Necromancer Spawn Cosmetic"] = {
337186,
},
["Abilità di Classe dei Kyrian"] = {
337187,
},
["Pena Infinita"] = {
337189,
},
["Abilità di Classe dei Necrosignori"] = {
337190,
},
["Abilità di Classe dei Silfi della Notte"] = {
337191,
339043,
},
["Marchio dei Magi"] = {
337192,
},
["Cosmetic - Rune Lock (DNT)"] = {
337195,
},
["Leggenda della Gru"] = {
337201,
},
["Risalita Arcana"] = {
337202,
},
["Lancia dell'Esilio"] = {
337207,
},
["[DNT] Equip Deep Echo Trident"] = {
337208,
},
["Scatto Lavico"] = {
337211,
337277,
412046,
412047,
423406,
423410,
423411,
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
["Pacificazione Parassitica"] = {
337220,
337235,
},
["Evocazione: Anima Mezza Sepolta"] = {
337222,
},
["Warlord Boss - PvP Mechanic - Winner Emote"] = {
337223,
},
["Accrescimento Fiamma"] = {
337224,
},
["Sussurro di Yu'lon"] = {
337225,
337267,
337268,
388038,
388040,
388044,
},
["Agonia Vorticosa"] = {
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
["Recisione Vitalità"] = {
337238,
},
["Soulshaped Audience [dnt]"] = {
337239,
},
["Artificio dell'Arcimago"] = {
337240,
337244,
},
["Chi Nutritivo"] = {
337241,
337242,
387765,
387766,
},
["REUSE ME [DNT]"] = {
337243,
},
["Inabilitazione Parassitica"] = {
337249,
337251,
},
["Passo Sfuggente"] = {
337250,
343764,
},
["Dominio Parassitico"] = {
337253,
337255,
},
["Statua della Legione di Pietra (Maschio)"] = {
337256,
},
["Tempesta dell'Araldo della Luce"] = {
337257,
383396,
383427,
423591,
},
["A Passo di Yak"] = {
337264,
387219,
},
["Brawling Flame <NYI>"] = {
337271,
},
["Braci della Divisa del Diabolico"] = {
337272,
},
["Mordretha Floor Test"] = {
337274,
},
["Incantamento della Velocità"] = {
337275,
337278,
382293,
382294,
},
["[DNT] Aura of Darkness"] = {
337281,
337284,
},
["Controllo Aggiunte"] = {
337283,
},
["Assalto Lucido"] = {
337286,
},
["Ultimo Barilotto di Triplo Malto"] = {
337288,
383707,
},
["Summon Covenant Ability Bunny"] = {
337289,
},
["Mescita Vigorosa"] = {
337290,
337994,
},
["Condensatore dell'Ultimo Imperatore"] = {
337292,
392989,
1248213,
},
["Barriera Tempestosa"] = {
337293,
337299,
382289,
382290,
396315,
},
["Ricapriola"] = {
337294,
388810,
},
["Luppoli di Midollo Osseo"] = {
337295,
392987,
},
["Tocco Fatale"] = {
337296,
394123,
450832,
},
["Delizia dell'Invocatore"] = {
337298,
338321,
388661,
388663,
},
["Riflessioni Infuse"] = {
337301,
},
["Disprezzo Feroce"] = {
337302,
383885,
},
["Via dei Silfi"] = {
337303,
},
["Kill Credit: Soulbind with Niya"] = {
337306,
},
["Morbo Necrotico"] = {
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
["Scarica Proteica dei Gorm"] = {
337317,
},
["Piatto di Quiche di Gorm"] = {
337319,
},
["Summon Covenant Ability Aura"] = {
337320,
},
["Tattiche Magistrali"] = {
337322,
337323,
337324,
},
["Runecarver Break Free (DNT)"] = {
337325,
},
["Fluorescenza"] = {
337327,
},
["Poltiglia Irradiata"] = {
337328,
},
["Poltiglia Iperreattiva"] = {
337329,
343566,
343567,
343572,
343576,
},
["Effetto Circolo"] = {
337330,
338839,
},
["Rimozione Effetto Circolo"] = {
337331,
},
["Palmo della Tigre Travolgente"] = {
337332,
393049,
},
["Rabbia Entropica"] = {
337333,
},
["Altocielo di Keefer"] = {
337334,
337340,
344021,
358759,
},
["Sfinimento di Altocielo"] = {
337341,
},
["Esplosione di Chi"] = {
337342,
393056,
},
["Focus Torbido"] = {
337343,
337476,
},
["Tripla Falciata"] = {
337349,
},
["Griglia Esagonale"] = {
337355,
},
["Prova: Kalisthene"] = {
337360,
},
["Scheggiamorte"] = {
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
["Docilità"] = {
337363,
348242,
},
["Nucleo di Centurione Inerte"] = {
337367,
},
["[DNT] Death Missile"] = {
337370,
342157,
},
["Fedrio Fuso"] = {
337374,
},
["[DNT] Charged Core"] = {
337375,
},
["Silfide Vivace"] = {
337378,
},
["Silfide Avvizzito"] = {
337379,
},
["[DNT] Unlock Ansid's Cage"] = {
337384,
},
["Apprendimento Forgiatura della Carne"] = {
337388,
},
["See Usurper Simona @ Darkwall Tower"] = {
337390,
},
["Credit: Examine Elder (Backup)"] = {
337393,
},
["Fenditure dell'Anima"] = {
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
["Vita"] = {
337402,
},
["Credit: Found Tirna Vaal (Backup)"] = {
337404,
},
["Abbraccio del Bocciolo dei Drust"] = {
337405,
},
["Condivisione di Salute"] = {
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
["Vincolo di Pietra"] = {
337412,
337465,
337467,
},
["Soffio del Terminatore"] = {
337414,
},
["Cascata di Ghiaccio"] = {
337415,
337416,
337417,
337418,
},
["Rabbia Scheggiombra"] = {
337419,
},
["Guida Reclutata"] = {
337421,
},
["Urto Scheggiombra"] = {
337422,
},
["[DNT] Give Currency"] = {
337423,
},
["AICast: Queue [DNT]"] = {
337424,
},
["Griglia di Valutazione"] = {
337425,
337572,
337573,
337574,
340865,
},
["Punte di Freccia Grezze"] = {
337426,
},
["Mucchio di Punte di Freccia dell'Inseguitore"] = {
337427,
},
["[DNT] Bron Vehicle Cancel"] = {
337428,
},
["Salva i prigionieri"] = {
337442,
},
["Boss Intrappolato"] = {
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
["Voracità Floreale"] = {
337457,
},
["Evocazione: Collezionista Pozza di Fango"] = {
337461,
},
["Effetto Dissolvenza"] = {
337464,
},
["Shattering Lance Convo 01"] = {
337468,
},
["Shattering Lance Convo 02"] = {
337469,
},
["Lacrima del Mattino"] = {
337473,
337992,
337993,
387991,
387994,
387995,
},
["Eruzione di Granito"] = {
337474,
428703,
428706,
428709,
},
["X'anshi, Ritorno dell'Arcivescovo Benedictus"] = {
337477,
},
["Tiri Scheggianti"] = {
337478,
337479,
339349,
},
["Tenuta Feroce di Xuen"] = {
337481,
392993,
},
["Accensione di Giada"] = {
337483,
392979,
},
["Canto Funebre di Orofea"] = {
337485,
337486,
},
["Prova: Azaruux"] = {
337488,
},
["Contusione Annientante"] = {
337491,
},
["Fenditura Divorante"] = {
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
["Richiesta di fermata"] = {
337499,
},
["Bastone tra le Ruote"] = {
337500,
},
["Don't Show Spear [DNT]"] = {
337503,
},
["Angoscia Collettiva"] = {
337504,
390152,
},
["Taste Test"] = {
337505,
},
["Toast: Crasher 1 (Bar Fill) [DNT]"] = {
337507,
},
["Scorta d'Animum Esplosiva"] = {
337508,
},
["Puntura Sanguigna"] = {
337510,
},
["Lampo Lumibrace"] = {
337511,
},
["Lanterna Lumibrace"] = {
337512,
},
["Tempesta di Cartapecora"] = {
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
["Permafiamma"] = {
337516,
},
["Lanterna Inestinguibile"] = {
337517,
435473,
},
["Consapevolezza Improvvisa"] = {
337518,
},
["Toast: Crasher 1 (Boss) [DNT]"] = {
337519,
},
["Grido del Guardiano"] = {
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
["Potenziamento del Mezzo-Gigante"] = {
337532,
345871,
},
["Holding Mug [DNT]"] = {
337533,
345982,
},
["Dono Lumenero"] = {
337534,
350726,
389708,
391345,
},
["Cilindro Elegante"] = {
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
["Bandiera dei Fuorilegge"] = {
337540,
},
["Fortificazione di Vilfiamma"] = {
337545,
337546,
389705,
393009,
},
["Bambola Affidabile"] = {
337554,
},
["Bambola Rosa"] = {
337555,
},
["Rabbia Fusa"] = {
337557,
},
["Sferzagenesi"] = {
337559,
337560,
337562,
344784,
},
["Lame Caotiche"] = {
337567,
408122,
},
["Vigore di Shaohao"] = {
337570,
},
["Energia Chi"] = {
337571,
393057,
},
["Nuovo Silfide"] = {
337575,
342612,
342613,
345434,
345685,
},
["Sorvegliante Silfide"] = {
337582,
},
["Aura Polverosa"] = {
337583,
},
["Hold Chalice(Fancy) - Venthyr [DNT]"] = {
337584,
346009,
},
["Protezione di Pietra"] = {
337585,
337590,
347962,
347963,
357524,
357525,
},
["Teleport to Target (Object) [DNT]"] = {
337593,
},
["Eletto Pazzo"] = {
337594,
},
["Lamento da Incubo"] = {
337598,
337635,
337640,
339367,
},
["Devozione di Uther"] = {
337600,
},
["[DNT] Channel Necromancy Omni"] = {
337602,
342326,
},
["Bomba di Ansid"] = {
337604,
},
["Esplosivo di Ansid"] = {
337605,
},
["Carica Armata"] = {
337606,
},
["Fanatico d'Animum"] = {
337607,
},
["Protected From Light [DNT]"] = {
337609,
},
["Carica per Demolizione"] = {
337610,
},
["Conseguenze Inevitabili"] = {
337612,
337816,
1234963,
},
["Ululatore Errante"] = {
337613,
348027,
356914,
},
["Ululato Erratico"] = {
337614,
348029,
356915,
},
["Filatterio del Dolore"] = {
337618,
},
["Scudo dei Kyrian Lucidato"] = {
337619,
},
["Forma Instabile"] = {
337620,
337622,
347980,
347981,
378965,
1277301,
},
["Scudo dei Kyrian Brunito"] = {
337621,
},
["[DNT] Vehicle Cancel and Reapply"] = {
337623,
},
["Scudo dei Kyrian Riforgiato"] = {
337626,
},
["Potere: Dolore"] = {
337627,
337692,
},
["Filatterio della Sofferenza"] = {
337628,
},
["Potere: Sofferenza"] = {
337630,
337693,
},
["Filatterio della Morte"] = {
337632,
},
["Potere: Morte"] = {
337634,
337695,
},
["Filatterio della Distruzione"] = {
337636,
},
["Potere: Distruzione"] = {
337637,
337696,
},
["Impeto dell'Avanguardia"] = {
337638,
345046,
383314,
403081,
416869,
},
["Fortuna di Finnan"] = {
337639,
},
["Weaken [DNT]"] = {
337642,
},
["Appoggio Instabile"] = {
337643,
344502,
},
["Polvere d'Ossa Friabili"] = {
337645,
337646,
},
["Dardo Necrotico Superiore"] = {
337649,
342867,
},
["Parola di Sofferenza"] = {
337650,
},
["Generazione d'Energia"] = {
337652,
},
["Resilienza di Tirnenn"] = {
337654,
},
["Quinto Teschio"] = {
337657,
337658,
352065,
352067,
357839,
357840,
357841,
},
["Tempesta d'Ossa!"] = {
337659,
},
["Drust Vacuum (DNT)"] = {
337660,
},
["Immagine Trasparente"] = {
337661,
337662,
373446,
373447,
},
["Distruzione Terminale"] = {
337664,
},
["Esposto al Pericolo"] = {
337666,
344742,
},
["Summon: Gargoyle [DNT]"] = {
337669,
},
["Esecuzione Inevitabile"] = {
337677,
},
["Movimento Aggraziato"] = {
337678,
343988,
390620,
},
["Giudizio del Magistrato"] = {
337681,
337682,
},
["Vilnucleo Erratico"] = {
337685,
391397,
},
["Risposta Frammentata"] = {
337686,
},
["Teletrasporto: Grado Superiore"] = {
337688,
},
["Teletrasporto: Grado Inferiore"] = {
337689,
},
["Soggiogamento Preda"] = {
337690,
337691,
},
["Contratto del Maggiordomo"] = {
337694,
},
["Linked Wormhole Cosmetics"] = {
337702,
},
["Resilienza Gelida"] = {
337704,
},
["Yero Dialog"] = {
337706,
},
["[DNT] Despawn Dredgers"] = {
337708,
337713,
},
["Anima Caritatevole"] = {
337715,
337716,
373452,
373453,
},
["Zanna Cercacuore"] = {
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
["Espulsione Caricata"] = {
337726,
359313,
},
["Amuleto della Lacerazione di Kerim"] = {
337728,
},
["Lacerazione di Kerim"] = {
337729,
},
["Globo Ionizzato"] = {
337730,
},
["Cosmetic Aura Opened"] = {
337731,
},
["Cosmetic Deposit Anima"] = {
337732,
},
["Ventaglio della Desolazione"] = {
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
["Irapietra"] = {
337738,
},
["Combo dello Spacca Rocce"] = {
337739,
339645,
},
["Diluvio Vile"] = {
337742,
337743,
337744,
1286461,
1286464,
1290893,
},
["Zolfo Ardente"] = {
337745,
337753,
337755,
337756,
337760,
337761,
345154,
},
["Ispirazione della Luce"] = {
337748,
337749,
373450,
},
["Esca di Fantaplasma Rotta"] = {
337750,
},
["[DNT] Flayedwing Taxi"] = {
337751,
},
["Addomesticamento Alalacera"] = {
337752,
},
["[DNT] Begin Taming"] = {
337759,
},
["Potere Altruistico"] = {
337762,
},
["Proiettile Rinforzato"] = {
337764,
},
["Rivestimento d'Esca Rinforzato"] = {
337765,
},
["Talismano della Rapidità"] = {
337766,
337794,
338384,
},
["Scarica di Scheggialuce"] = {
337768,
},
["Anima Diverter Visual State"] = {
337771,
337772,
337773,
337774,
},
["Inflorescenza del Pozzo Solare"] = {
337777,
392907,
398901,
},
["Scelta dei Kyrian"] = {
337779,
360992,
},
["Scelta dei Necrosignori"] = {
337781,
361033,
},
["Scelta dei Venthyr"] = {
337782,
361039,
},
["Scelta dei Silfi della Notte"] = {
337784,
361041,
},
["Trasformazione del Dolore"] = {
337786,
337787,
372991,
372994,
},
["[DNT] Energy Level Tracking"] = {
337788,
},
["Esaltazione"] = {
337790,
373042,
},
["Rasatura di fino"] = {
337791,
},
["Capellone"] = {
337792,
},
["Fonte delle Anime"] = {
337793,
},
["Ingellato"] = {
337795,
},
["Tanto di cappello"] = {
337797,
},
["Torso Nudo"] = {
337798,
},
["Moraa Stalker Effects"] = {
337799,
},
["Camicia a Maniche Corte"] = {
337800,
},
["Camicia a Maniche Lunghe"] = {
337801,
},
["Tintura Nera"] = {
337802,
},
["Tintura Blu"] = {
337803,
},
["Tintura Verde"] = {
337804,
},
["Tintura Rossa"] = {
337805,
},
["Tintura con Pigmento Blu"] = {
337806,
},
["Tintura con Pigmento Verde"] = {
337807,
},
["Tintura con Pigmento Viola"] = {
337808,
},
["Tortura Anima"] = {
337809,
338063,
},
["Tintura con Pigmento Rosso"] = {
337810,
},
["Spezzaombre, Alba del Sole"] = {
337812,
337815,
},
["Freddo Accelerato"] = {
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
["Spaventato e nel Panico"] = {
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
["Sigillo Inciso del Vendicatore Sacro"] = {
337831,
},
["Potrebbe Andare Bene"] = {
337833,
},
["[DNT] Successful Remove Aura Visual"] = {
337834,
},
["Impostazione Mappa Chiave del Potere: Scia Necrotica"] = {
337836,
},
["Tenersi Forte"] = {
337837,
},
["Santuario del Protettore Ardente"] = {
337838,
},
["Impostazione Mappa Chiave del Potere: Piagafunesta"] = {
337839,
},
["Impostazione Mappa Chiave del Potere: Nebbie di Tirna Falcis"] = {
337840,
},
["Impostazione Mappa Chiave del Potere: Sale della Redenzione"] = {
337841,
},
["Impostazione Mappa Chiave del Potere: Guglie dell'Ascensione"] = {
337843,
},
["Impostazione Mappa Chiave del Potere: Teatro del Dolore"] = {
337844,
},
["Impostazione Mappa Chiave del Potere: L'Aldilà"] = {
337845,
},
["Impostazione Mappa Chiave del Potere: Profondità Sanguigne"] = {
337846,
},
["Baluardo della Giusta Furia"] = {
337847,
337848,
386652,
386653,
},
["Regno dei Re Eterni"] = {
337850,
},
["Regno dei Re Antichi"] = {
337852,
},
["Mantello delle Fiamme"] = {
337859,
338600,
343026,
},
["Quadrante Centrale"] = {
337860,
},
["Impostazione Quadranti"] = {
337861,
},
["Stratagemma d'Aggiramento"] = {
337862,
337864,
337866,
338156,
},
["Soulkeeper Exit (DNT)"] = {
337863,
},
["Piroclasma Scatenato"] = {
337865,
343025,
},
["[DNT] Despawn Dredger"] = {
337867,
},
["Controllo Dispositivo"] = {
337868,
337882,
338014,
343350,
},
["Vanish (DNT)"] = {
337869,
337871,
},
["Evocazione: Darion"] = {
337870,
},
["Completamento Missione Mondiale Dragatori"] = {
337873,
},
["Focus Entropico"] = {
337874,
337876,
},
["Annientatore del Vuoto"] = {
337875,
},
["Applicazione \"Arma Segreta\""] = {
337877,
},
["Stato del Flusso di Combattimento"] = {
337883,
},
["Piaga Avvizzente"] = {
337884,
},
["Attivazione Misure di Controllo"] = {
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
["Penitenza Rapida"] = {
337891,
372997,
},
["Taglia e Sbudella"] = {
337893,
337894,
},
["Animazione Stigia"] = {
337896,
},
["Carico di Stigia"] = {
337897,
},
["Esistenza Sfuggente"] = {
337899,
337904,
346489,
346492,
},
["Sfregio del Vuoto"] = {
337900,
},
["Sfregi del Vuoto"] = {
337901,
337902,
337903,
},
["Portale dell'Alienatore"] = {
337905,
},
["Stratagemma della Formazione Serrata"] = {
337907,
337910,
337911,
338153,
},
["Zombificazione Potenziata"] = {
337912,
},
["[DNT] Generic - Flying Kyrian Channel - ReadySpell Anim"] = {
337913,
},
["Summon Test Subject"] = {
337915,
},
["Ping Dreamweaver [DNT]"] = {
337917,
},
["Tenebre Instabili"] = {
337918,
337919,
337920,
337922,
},
["Vacanza Mattanza"] = {
337921,
338056,
},
["Ghiandola Acida Potente"] = {
337927,
337928,
348025,
348026,
355602,
355603,
},
["ATTENZIONE: Controllo Instabilità"] = {
337931,
},
["Complete [DNT]"] = {
337932,
},
["Colpo Eradicante"] = {
337934,
337936,
},
["Forma Goffa"] = {
337938,
337940,
337942,
348043,
348044,
348045,
},
["Volo: Tremacolo"] = {
337944,
344167,
},
["Parole Risonanti"] = {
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
["Fame di Carne"] = {
337952,
},
["Recupero Mentale"] = {
337954,
337956,
},
["Credit - Activated Center Pylon [DNT]"] = {
337955,
},
["Volo: Antri delle Bestie"] = {
337962,
},
["Protezione Astrale"] = {
337964,
},
["[DNT] Set World State: Soulbind Selection"] = {
337965,
},
["Ascensione Coraggiosa"] = {
337966,
},
["Raggio di Iperluce"] = {
337967,
346639,
},
["Ossa Indurite"] = {
337972,
337973,
},
["Acque Rinfrescanti"] = {
337974,
378211,
393905,
},
["Credit - Got Emeni's Remains [DNT]"] = {
337976,
},
["Evocazione: Litogeno"] = {
337977,
},
["[DNT] Generic - Kyrian Beam Channel (No Aura Cancels)"] = {
337978,
},
["Trasfusione Putrescente"] = {
337979,
},
["Accrescimento Vitale"] = {
337981,
337984,
},
["Credit - Placing Emeni's Remains [DNT]"] = {
337983,
},
["Rituale della Carne"] = {
337987,
},
["Semprefreddo"] = {
337988,
337989,
376938,
376974,
},
["Rete di Volo"] = {
337990,
},
["First Real Scenario Done [DNT]"] = {
337991,
},
["Ira Traboccante"] = {
337995,
},
["Cancel Flower Conversation [DNT]"] = {
337999,
},
["Order Blast (DNT)"] = {
338000,
},
["Furtività di Xennir"] = {
338006,
},
["Impeto Fuso"] = {
338008,
338010,
338020,
},
["Raggio Assorbente"] = {
338016,
},
["Flusso Frizzante"] = {
338017,
338112,
338114,
},
["Protezione Solitaria"] = {
338018,
},
["Evocazione: Bron"] = {
338021,
338132,
},
["Polvere Irritante di Falena"] = {
338023,
338024,
338027,
},
["Ali Scintillanti"] = {
338029,
},
["Freccia di Fumo"] = {
338031,
338032,
},
["Zampe Tonanti"] = {
338033,
338036,
378075,
378076,
},
["[DNT] Kalisthene Cleanup"] = {
338034,
},
["Meditazione Solitaria"] = {
338035,
},
["Corpo del Costrutto: \"Phillip il Ferreo\""] = {
338037,
},
["Velo Nebbioso"] = {
338038,
},
["Corpo del Costrutto: \"Ghigliottina\""] = {
338039,
},
["Corpo del Costrutto: \"Sabrina\""] = {
338040,
},
["Spirito Solitario"] = {
338041,
},
["Corpo del Costrutto: \"Naxx\""] = {
338043,
},
["Spezzamondi"] = {
338044,
},
["Luce del Seme d'Animum"] = {
338045,
},
["Manette del Benessere"] = {
338046,
342173,
},
["Trasporto Seme d'Animum"] = {
338047,
},
["Risonanza Spirituale"] = {
338048,
},
["Incenerimento Rovente"] = {
338049,
},
["Ordine del Custode"] = {
338051,
338053,
},
["Maleficio Paralizzante"] = {
338054,
338055,
},
["Borsa di Dolcetti per Dicchiupo"] = {
338059,
},
["[DNT] Cleanup Debuffs"] = {
338061,
},
["Statuina di Carne di Pietra"] = {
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
["Richiamo del Generale Draven"] = {
338067,
338068,
338083,
338084,
338086,
338087,
347696,
},
["Smoke Arrow (DNT)"] = {
338071,
},
["Unghia del Piede Spezzata di Gruul"] = {
338072,
338076,
},
["Dubbio Concentrato"] = {
338080,
},
["[DNT] Initial Blistering Pool"] = {
338082,
},
["Vento Sfuggente"] = {
338089,
338093,
},
["Rasoio Pesante Indurito"] = {
338090,
},
["Rasoio Pesante Morbido"] = {
338091,
},
["Manette Orgogliose"] = {
338094,
},
["Catene per Manette Temprate"] = {
338095,
},
["Catene per Manette Morbide"] = {
338096,
},
["Polsiere Vincolanti"] = {
338097,
},
["[DNT] Remove Darkness"] = {
338098,
347377,
},
["Torta di Melarden"] = {
338100,
},
["Crosta di Torta d'Avena"] = {
338101,
},
["Melarden a Fette"] = {
338102,
},
["Immune alle Distrazioni"] = {
338104,
},
["Stufato del Factotum"] = {
338105,
},
["Brodo d'Ossa di Pascolatore"] = {
338106,
},
["Verdure a Dadini"] = {
338107,
},
["Servitore del Morbo"] = {
338109,
},
["Ragno Essiccato"] = {
338110,
},
["Carne Spessa di Ragno"] = {
338113,
},
["Salsa delle Braci"] = {
338115,
},
["Carni allo Spiedo"] = {
338116,
},
["Cotolette Scottate"] = {
338117,
},
["Folgoratore per Insetti"] = {
338119,
},
["Lancia della Mira Assoluta"] = {
338121,
},
["Cristallo Indistruttibile"] = {
338123,
},
["Marchio Inestinguibile"] = {
338125,
},
["Feign Death (REUSE ME)"] = {
338133,
},
["Rituale del Tracciamento dell'Anima"] = {
338135,
338136,
338143,
},
["Passioni Carbonizzate"] = {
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
["Potenziamento Solitario"] = {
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
["Area del Veicolo"] = {
338149,
},
["Pioggia di Rubini"] = {
338159,
338163,
338165,
338166,
},
["Schifo"] = {
338183,
389177,
},
["Shandris Heal (DNT)"] = {
338189,
338206,
},
["Pozione del Riposo Ibernato"] = {
338190,
},
["Sonno Liquido"] = {
338191,
},
["Radiceonirica in Polvere"] = {
338192,
},
["Tonico della Disciplina Misurata"] = {
338194,
},
["Risolutezza Distillata"] = {
338195,
},
["Bocciolvento Polverizzato"] = {
338196,
},
["Fiasca della Forza Grottesca"] = {
338198,
},
["Olio Brutale"] = {
338199,
},
["Elisir dell'Umiltà"] = {
338202,
},
["Sottomissione Raffinata"] = {
338203,
},
["Succo di Rovospina"] = {
338204,
},
["Runa dei Prescelti"] = {
338208,
338209,
338211,
},
["Batteria Energizzata"] = {
338210,
},
["Elettrocavo"] = {
338212,
},
["Martello di Forza"] = {
338213,
},
["Pistone d'Assemblaggio"] = {
338214,
},
["Bulloni Induriti"] = {
338216,
},
["Sparapaletti in Osso"] = {
338217,
},
["Tubi in Oxeina Rinforzati con Ossa"] = {
338218,
},
["Manciata di Bulloni di Oxeina"] = {
338219,
},
["Pistola da Duellante"] = {
338220,
},
["Canna di Peccavyr"] = {
338222,
},
["Meccanismo Attivatore del Peccavyr"] = {
338223,
},
["Occupazione Posto"] = {
338224,
},
["Innario del Riposo"] = {
338225,
},
["Pergamena delle Liriche Calmanti"] = {
338226,
},
["Inchiostro di Baccarden"] = {
338227,
},
["Invocazione del Dovere"] = {
338228,
},
["Poema sul Servizio"] = {
338229,
},
["Inchiostro Opalescente"] = {
338230,
},
["Litania del Vigore"] = {
338231,
},
["Pergamena della Forza Inflessibile"] = {
338232,
},
["Inchiostro Necrotico"] = {
338233,
},
["Catalogo dei Peccati"] = {
338234,
},
["Pergamena del Castigo"] = {
338235,
},
["Inchiostro Orgoglioso"] = {
338236,
},
["Tensioni Affinate"] = {
338237,
},
["Braccialetto Tempestato di Gemme"] = {
338238,
},
["Vera di Fedrio Incisa"] = {
338239,
},
["Gemme Lucidate"] = {
338240,
},
["Collana di Kyranite Scintillante"] = {
338241,
},
["Pendente di Kyranite"] = {
338242,
},
["Cavo di Solenio"] = {
338243,
},
["Anello di Cristallo Scolpito"] = {
338244,
},
["Cristallo Cavo"] = {
338245,
},
["Cristallo Sfaccettato"] = {
338246,
},
["Girocollo Sinistro"] = {
338247,
},
["Ninnolo Brillante"] = {
338248,
},
["Catenina di Peccavyr"] = {
338249,
},
["Catalyst Beam Missile Visual"] = {
338250,
},
["9.0 Anima Diversion - Grant Channeled Anima"] = {
338251,
},
["Cuoio Essiccato di Cervo delle Rune"] = {
338253,
},
["Cinghia di Cuoio di Cervo delle Rune"] = {
338254,
},
["Faretra di Cuoio del Predatore"] = {
338255,
},
["DNT - Test Push Currency Spell"] = {
338256,
},
["Bardatura di Cuoio di Pellacciaio"] = {
338257,
},
["Cintura di Cuoio di Pellacciaio"] = {
338258,
},
["Cinghia di Cuoio di Pellacciaio"] = {
338259,
},
["Pugno Rinforzato d'Ossa"] = {
338260,
},
["Pelle Pulita"] = {
338262,
},
["Stivali di Cuoio da Corte"] = {
338263,
},
["Suola Torturata"] = {
338264,
},
["Cuoio Ammorbidito"] = {
338265,
},
["Mantello della Mimetizzazione"] = {
338267,
},
["Rotolo di Tessuto di Setarden"] = {
338269,
},
["Tessuto di Setarden"] = {
338270,
},
["Tunica di Spettroseta Intrecciata"] = {
338271,
},
["Rotolo di Spettroseta Intrecciata"] = {
338272,
},
["Stoffa di Spettroseta"] = {
338273,
},
["Seme di Idra"] = {
338274,
},
["Cappuccio Infestante"] = {
338275,
},
["Rotolo di Stoffatetra"] = {
338276,
},
["Stoffatetra"] = {
338277,
},
["Arazzo Minaccioso"] = {
338278,
},
["Rotolo di Telorgoglio"] = {
338279,
},
["Tessuto di Telorgoglio"] = {
338280,
},
["Rilascio Seme"] = {
338282,
},
["Roccia"] = {
338290,
338292,
338299,
338314,
338316,
340062,
344974,
381720,
381843,
386121,
386122,
},
["Final Cov 6 Quest: Kalisthene Guardian Aura"] = {
338302,
},
["Ping Curator"] = {
338304,
},
["Pausa dei Silfi"] = {
338305,
},
["Terra e Cielo"] = {
338307,
},
["On Spawn, Ardenweald Soul Shader [DNT]"] = {
338310,
},
["Presa Infinita"] = {
338311,
338312,
},
["Anima Trasportata"] = {
338313,
},
["Percezioni Infrante"] = {
338315,
391112,
},
["Dono di Aliothe"] = {
338317,
},
["Venti Indisciplinati"] = {
338318,
390288,
},
["Apparizioni Infestanti"] = {
338319,
373200,
},
["Abandon \"Battle for Hibernal Hollow\""] = {
338320,
},
["Dissolvimento Benefici"] = {
338327,
},
["[DNT] Cleanse"] = {
338328,
},
["Abbraccio della Terra"] = {
338329,
},
["Appetito Insaziabile"] = {
338330,
},
["Divoratore della Mente"] = {
338332,
338333,
373202,
373204,
},
["Ombre Rabbiose"] = {
338338,
373426,
},
["Correnti Turbinanti"] = {
338339,
338340,
378094,
},
["Echi Dissonanti"] = {
338342,
343144,
},
["Orazione Sacra"] = {
338345,
372345,
},
["Focus della Natura"] = {
338346,
382019,
},
["In Ghingheri"] = {
338348,
},
["Pietre del Peccato dell'Inquisitore"] = {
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
["Vortice Orrifico"] = {
338360,
338361,
},
["Kill Credits: End of Scenario [DNT]"] = {
338364,
},
["Molten Rush Stalker Cosmetic"] = {
338365,
},
["Respinta del Vulcano"] = {
338368,
},
["Chiacchiera"] = {
338369,
338373,
338376,
},
["ReverseCast: Small Talk (Speed) (JDA)"] = {
338370,
},
["Viaggiatore Rinomato"] = {
338371,
358112,
},
["Combattente Rinomato"] = {
338372,
},
["ReverseCast: Small Talk (Fight) (JDA)"] = {
338374,
},
["Sopravvissuto Rinomato"] = {
338375,
},
["ReverseCast: Small Talk (Survival) [DNT]"] = {
338377,
},
["Benefici"] = {
338379,
},
["Bombardamento Magico"] = {
338382,
339221,
339222,
339225,
},
["Cappello Festivo"] = {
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
["Forza del Sangue"] = {
338385,
},
["Servizio Factotum: Deposito di Reagenti"] = {
338386,
},
["Pietra Indurita"] = {
338391,
},
["Protezione del Peccato"] = {
338394,
338396,
},
["Utilizzo Flauto"] = {
338397,
339737,
345815,
346059,
},
["Drop Stolen Memento [DNT]"] = {
338398,
},
["Summon Memento [DNT]"] = {
338399,
},
["Spazzata Risucchiante"] = {
338401,
},
["Sigillatura Ferite"] = {
338404,
},
["Purificazione dei Peccati"] = {
338405,
},
["Venti Glaciali"] = {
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
["+1 Forgiatura di Shadowlands"] = {
338413,
},
["Specchio della Vanità"] = {
338414,
338443,
338497,
338585,
338586,
},
["Tortura Inerte"] = {
338415,
342060,
},
["Occultamento Specchio"] = {
338417,
338584,
},
["+1 Alchimia di Shadowlands"] = {
338422,
},
["Cattura del Riflesso"] = {
338423,
338583,
},
["+1 Cucina di Shadowlands"] = {
338424,
},
["+1 Incantamento di Shadowlands"] = {
338425,
},
["+1 Ingegneria di Shadowlands"] = {
338426,
},
["+1 Pesca di Shadowlands"] = {
338427,
},
["+1 Erbalismo di Shadowlands"] = {
338428,
},
["+1 Runografia di Shadowlands"] = {
338430,
},
["+1 Oreficeria di Shadowlands"] = {
338431,
},
["+1 Conciatura di Shadowlands"] = {
338432,
},
["+1 Estrazione di Shadowlands"] = {
338433,
},
["+1 Scuoiatura di Shadowlands"] = {
338436,
},
["+1 Sartoria di Shadowlands"] = {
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
["Scrigno dei Sussurri Spettrali"] = {
338446,
},
["Rinfresco d'Anime"] = {
338447,
358523,
},
["Disintegratore d'Insetti"] = {
338448,
},
["Braccia Scheletriche Allungate"] = {
338449,
},
["Rete Debole"] = {
338450,
},
["Evocazione: Missili dell'Abilità della Congrega"] = {
338451,
338478,
},
["Uccisioni Mastodonti"] = {
338467,
338473,
},
["[DNT] Infectious Attacks"] = {
338475,
342954,
},
["Abbandono Missione o Veicolo"] = {
338476,
},
["Eco di Eonar"] = {
338477,
338489,
347458,
347660,
347662,
347663,
347665,
},
["Vigore del Prescelto"] = {
338479,
338500,
338513,
338533,
338545,
338546,
338549,
338550,
338551,
338571,
338572,
338573,
338574,
338575,
},
["Decoration 2: Quest Complete [DNT]"] = {
338483,
},
["Effetto Luminoso"] = {
338484,
},
["Gormling Quest Invis"] = {
338485,
},
["Conversione Trance"] = {
338486,
},
["Frenesia Scatenata"] = {
338492,
338501,
376905,
376907,
},
["Possesso Specchio"] = {
338499,
},
["Bagliore di Sprizzaluce in Bottiglia"] = {
338502,
338505,
},
["Reimpostazione Congrega"] = {
338503,
},
["Fissazione Morbosa"] = {
338504,
338606,
338610,
343555,
343556,
343558,
},
["Relazione Simbiotica"] = {
338506,
338507,
474750,
474754,
474760,
1301638,
},
["Catene Spettrali"] = {
338509,
338514,
},
["Adirato"] = {
338510,
348022,
},
["Flauto dei Silfi"] = {
338511,
338698,
339726,
339733,
},
["Sguardo della Morte"] = {
338512,
338515,
338524,
},
["Glacial Spike Cosmetic"] = {
338517,
346559,
},
["Canto della Battaglia"] = {
338518,
338522,
},
["Possesso Flauto dei Silfi"] = {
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
["Seguace: Rahel"] = {
338527,
},
["Seguace: Testaroccia"] = {
338528,
},
["Seguace: Symona"] = {
338529,
},
["Seguace: Sibilla Perduta"] = {
338530,
},
["Seguace: Vulca"] = {
338531,
},
["Seguace: Bogdan"] = {
338532,
},
["Seguace: Nemea"] = {
338534,
},
["Seguace: Pelodis"] = {
338535,
},
["Seguace: Sika"] = {
338536,
},
["Seguace: Clora"] = {
338537,
},
["Seguace: Apolon"] = {
338538,
},
["Seguace: Bron"] = {
338539,
},
["Manette del Carnefice"] = {
338540,
},
["Seguace: Discepolo Kosmas"] = {
338541,
},
["Illusione: Ira del Peccato"] = {
338542,
},
["Seguace: Guardiana Kota"] = {
338543,
},
["Seguace: Te'zan"] = {
338544,
},
["Seguace: Maestro Sha'lor"] = {
338547,
},
["Seguace: Qadarin"] = {
338548,
},
["Seguace: Guardiana Sbocciavespro"] = {
338552,
},
["Convocazione dei Morti"] = {
338553,
},
["Illusione: Lama del Peccato"] = {
338554,
},
["Seguace: Gramcrok"] = {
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
["Apparizione Pozza del Succhiavita"] = {
338562,
},
["Nutrimento Bestia"] = {
338565,
338568,
338647,
338669,
342218,
342233,
342234,
342235,
342238,
342274,
},
["Piaga Persistente"] = {
338566,
},
["Ember Court: Remove Hide Need [DNT]"] = {
338567,
},
["Armatura Benedetta del Caduto"] = {
338570,
},
["Trama nascosta"] = {
338576,
},
["Trauma Collettivo"] = {
338581,
338582,
},
["Statua Cesellata"] = {
338592,
338594,
338595,
338613,
338713,
341811,
},
["Tiro Infranto"] = {
338593,
340641,
},
["Sfida della Morte"] = {
338596,
391757,
401304,
401305,
},
["Distruzione Chiave del Torturatore"] = {
338603,
},
["Felicità Bonus"] = {
338605,
350433,
},
["VIP 3: Quest Complete [DNT]"] = {
338607,
},
["Giuramento del Druido Anziano"] = {
338608,
338643,
},
["[DNT] Cosmetic - Gormling Burrow"] = {
338611,
338640,
339741,
},
["Alveare Marcio Pulsante"] = {
338616,
338620,
338623,
353747,
353748,
353749,
},
["Guardia della Nobiltà"] = {
338618,
},
["Risolutezza Oscura"] = {
338625,
},
["Ali d'Animum"] = {
338626,
},
["Tenebre Impenetrabili"] = {
338628,
},
["Nullificatore di Combattimento 07-X"] = {
338630,
},
["Forma di Sciame"] = {
338631,
},
["Scrutare Torgast"] = {
338632,
},
["Annullamento!"] = {
338633,
},
["Tecnica Combinata"] = {
338634,
338635,
},
["Separazione Carne"] = {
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
["Cattura Moscerini delle Braci"] = {
338648,
},
["Increase Cleanliness [DNT]"] = {
338649,
},
["Evocazione: Segugio d'Ombra Imbrigliato"] = {
338650,
},
["Presa Brutale"] = {
338651,
},
["Disintegrazione Moscerini delle Braci"] = {
338655,
},
["Animazione Mano"] = {
338656,
340620,
340658,
},
["Circolo della Vita e della Morte"] = {
338657,
391969,
400320,
469012,
},
["Fiasca del Focus Profondo"] = {
338658,
},
["Segugio d'Ombra Rubato"] = {
338659,
},
["Increase Messy [DNT]"] = {
338660,
},
["Visione Limpida di Oneth"] = {
338661,
339797,
},
["Cosmetic Steward Sunglasses"] = {
338663,
},
["Proliferazione"] = {
338664,
},
["Cognizione Deforme"] = {
338666,
346468,
},
["Segugio d'Ombra Inerte"] = {
338667,
},
["Pulsazione Arcanica Primordiale"] = {
338668,
338825,
338828,
393960,
393961,
},
["Furto del Segugio d'Ombra"] = {
338670,
348176,
},
["Vildifensore"] = {
338671,
},
["Vesti Formali"] = {
338672,
},
["Vesti Informali"] = {
338673,
},
["Raccomandazione: Ottimo Organizzatore di Feste"] = {
338674,
},
["Materiali di Lavoro Depredati"] = {
338675,
},
["Inno di Nathria: Peccardente"] = {
338677,
338683,
341728,
341730,
},
["Inchiostro Viscoso"] = {
338682,
},
["Inno di Nathria: Perombra"] = {
338684,
338685,
341648,
341651,
},
["Inno di Nathria: Vesprovuoto"] = {
338686,
338687,
341637,
341638,
},
["Inno di Nathria: Veloscuro"] = {
338688,
338689,
341714,
341715,
},
["Aspetto di Zoccololucente"] = {
338691,
338692,
},
["Z-z-z-Zap!"] = {
338699,
338700,
338701,
},
["Chained, Loa (DNT)"] = {
338702,
},
["Carica del Folgoratore"] = {
338703,
},
["Energia Trasmessa"] = {
338704,
},
["Piantina Eccessiva"] = {
338705,
347934,
},
["[INTERNAL] Powerup Exclusion Aura"] = {
338708,
},
["Aspetto di Litogeno"] = {
338711,
},
["Fiamme Protettive"] = {
338714,
426313,
},
["Kaja'mente!"] = {
338715,
},
["Torcia da Cerimonia"] = {
338718,
},
["Modulo di Conversione dell'Energia"] = {
338722,
},
["Chained Loa, Shadra (DNT)"] = {
338727,
},
["Nucleo di Centurione Instabile"] = {
338728,
},
["Animum Caricato"] = {
338729,
338731,
},
["Cuore Sempre Pulsante"] = {
338733,
347966,
355663,
},
["Lancio Nucleo"] = {
338734,
},
["Credit + Play Scene"] = {
338735,
},
["Piccola Spezia Frizzante"] = {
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
["Promozione del Gruppo Locale"] = {
338740,
},
["Richiamo Divino"] = {
338741,
338748,
},
["Dissezione del Mietitore"] = {
338742,
},
["Sacrificio della Vitalità"] = {
338743,
338746,
},
["Promozione del Gruppo"] = {
338745,
},
["Contenitore Disabilitato"] = {
338749,
},
["Contenitore Abilitato"] = {
338750,
},
["Richiamo del Desiderato"] = {
338751,
338761,
},
["Cervo delle Rune Maestoso"] = {
338752,
338753,
},
["Apparizione Mangiatore di Anime"] = {
338759,
},
["Rogi"] = {
338763,
},
["Sgobbolo"] = {
338764,
},
["Geppi"] = {
338765,
},
["Smontolo"] = {
338766,
},
["Higgus"] = {
338767,
},
["Melmario Fangodegno III"] = {
338768,
},
["Belvy"] = {
338769,
},
["Wustur"] = {
338770,
},
["Mar"] = {
338771,
},
["Dragalberto"] = {
338773,
},
["Furgus"] = {
338774,
},
["Colem"] = {
338775,
},
["Pann"] = {
338776,
},
["Inizio Inseguimento"] = {
338777,
},
["Polty"] = {
338778,
},
["Dobb"] = {
338779,
},
["Spazzo"] = {
338780,
},
["Solorame"] = {
338781,
},
["Mantello Spirituale dell'Assassino"] = {
338784,
},
["[DNT] Forge Stack Counter"] = {
338785,
},
["[DNT] Forge Cone"] = {
338786,
},
["Parole di Protezione"] = {
338787,
338788,
358829,
},
["Scarico della Forgia"] = {
338789,
338790,
},
["Promote the Band [DNT]"] = {
338792,
},
["Rigenerazione Infranta"] = {
338793,
389824,
},
["Fred"] = {
338794,
},
["Egor"] = {
338795,
},
["Fan dei Caliceamaro"] = {
338797,
},
["Tecnico dei Caliceamaro"] = {
338798,
},
["Celerità del Vilfuoco"] = {
338799,
338804,
389846,
389847,
},
["Nome"] = {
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
["Infusione Verdeggiante"] = {
338829,
392410,
},
["Lezione del Titano Oscuro"] = {
338831,
},
["Visione della Crescita Eterna"] = {
338832,
},
["Consunzione Vorace"] = {
338835,
445019,
445132,
},
["Rigurgito Instabile"] = {
338840,
338844,
},
["Evocazione: Missili del Bracciale della Congrega"] = {
338841,
338842,
338843,
},
["Fendente d'Ossa"] = {
338846,
},
["Formicolio Spinale"] = {
338848,
339122,
},
["Resti Indisciplinati"] = {
338849,
339239,
339240,
339241,
339252,
},
["Signore dei Caduti"] = {
338850,
},
["Impianto"] = {
338852,
338916,
440118,
455496,
},
["Venti Avvizziti"] = {
338854,
339039,
339040,
},
["Semi della Sofferenza"] = {
338855,
},
["Canto Funebre del Santuario Caduto"] = {
338856,
339023,
},
["Fango Scatenato"] = {
338860,
338861,
},
["Mietitura dell'Invidia"] = {
338862,
338869,
338874,
},
["Danza delle Ombre"] = {
338865,
338871,
},
["Grandinata di Pietre"] = {
338867,
},
["Pozza di Fango"] = {
338870,
1254064,
},
["Fango Indurito"] = {
338872,
},
["Fuoriuscita di Petrolio"] = {
338873,
413853,
459666,
459669,
459671,
459674,
459678,
468545,
},
["Feccia Concentrata"] = {
338901,
338902,
338905,
},
["Araldo della Furia"] = {
338904,
338913,
},
["Rifugio dei Dannati"] = {
338907,
339676,
354444,
},
["[DNT] Menacing Stance"] = {
338908,
},
["Inno della Saggezza"] = {
338909,
},
["Inno dell'Umiltà"] = {
338910,
},
["Inno del Coraggio"] = {
338912,
},
["Recitazione"] = {
338915,
},
["[DNT] Teleport to Quest Start"] = {
338918,
341583,
341930,
344459,
},
["Apparizione Divoratore dei Confini del Mondo"] = {
338919,
},
["Filtraggio Aria Personale"] = {
338920,
},
["Secrezione Appiccicosa"] = {
338921,
442627,
442628,
},
["Stretta Tutelare"] = {
338922,
353743,
},
["Martello del Castigo"] = {
338925,
338931,
338932,
390523,
405397,
},
["Ombre Lamentose"] = {
338926,
},
["Energie Curative"] = {
338927,
},
["Prendi!"] = {
338934,
339033,
465297,
},
["Petali Taglienti"] = {
338935,
1242912,
},
["Taglio Foglia"] = {
338940,
338941,
},
["[DNT] Scene - Kyrian Abduction"] = {
338942,
},
["Protezione Nascosta"] = {
338945,
},
["Marchio dell'Accusatrice"] = {
338947,
},
["Cappa del Sotterfugio di V'lara"] = {
338948,
338949,
347985,
347986,
},
["Marchio della Contrizione"] = {
338950,
},
["Protezione della Dissoluzione"] = {
338954,
},
["Iniezione Acida"] = {
338955,
},
["Evocazione: Xandria"] = {
338961,
},
["Confessione Oscura"] = {
338964,
338999,
339005,
},
["Animum Rigenerante"] = {
338965,
},
["Corpo Effimero"] = {
339006,
},
["Grido Sbilanciante"] = {
339007,
},
["Corpo Risonante"] = {
339010,
},
["Gran Perforazione"] = {
339012,
341784,
},
["Emanazioni del Terrore"] = {
339015,
},
["Detonazione Regale"] = {
339016,
344933,
},
["Marchio Indebolito"] = {
339018,
},
["Benedizione Selvaggia"] = {
339019,
},
["Morso del Drago"] = {
339021,
},
["Effige Effimera"] = {
339024,
347961,
},
["Effige Risonante"] = {
339026,
347960,
},
["Morso Rivitalizzante"] = {
339028,
339031,
},
["Anima Pesante"] = {
339032,
},
["Anima Alleggerita"] = {
339034,
},
["Pesatura Anima"] = {
339035,
},
["Chiamate della Congrega"] = {
339036,
339037,
339038,
339041,
},
["Adunata Brulicatori"] = {
339042,
},
["Creazione Richiamo del Dominio"] = {
339047,
},
["Rilascio Demoniaco"] = {
339048,
339051,
},
["[DNT] Flagquest: Death Gate"] = {
339050,
},
["Rinomata Furia di Ursoc"] = {
339056,
345048,
},
["Terzo Occhio del Carceriere"] = {
339058,
},
["Rilascio Potenziato"] = {
339059,
339061,
},
["Abbraccio Infuso di Luffa"] = {
339060,
},
["Retaggio del Dormiente"] = {
339062,
},
["Volontà dell'Ordine Naturale"] = {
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
["Apparizione del Commando"] = {
339076,
},
["Teletrasporto: Area B"] = {
339079,
},
["Animum Crescente"] = {
339080,
},
["Teletrasporto: Area C"] = {
339081,
},
["Scenario Trigger Area"] = {
339090,
339135,
339136,
346397,
},
["\"One-Way Ticket to the Heart\" Wrap Up, New Chamber"] = {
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
["Animum Incendiario"] = {
339102,
339103,
339106,
339107,
},
["Runecarver Unlock - Teleport Player (DNT)"] = {
339104,
},
["RP Scene 01 Convo"] = {
339108,
},
["Encomio Nobile Suffuso"] = {
339111,
},
["Intagliacuori"] = {
339112,
},
["Percorso Dorato"] = {
339114,
339119,
377128,
377129,
},
["Missili del Cuore"] = {
339115,
339116,
},
["Distorsione del Cuore"] = {
339118,
},
["Cambio Ombra"] = {
339123,
1264027,
1264043,
1264051,
1264085,
1264088,
1264090,
1264099,
1264113,
1264162,
1264220,
1264241,
1264246,
1264252,
},
["Concentrazione Pura"] = {
339124,
},
["Garanzia Imperiale"] = {
339126,
},
["Immune to Stat Buff"] = {
339127,
},
["Vilfluidità"] = {
339130,
},
["Bramosia del Grande Predatore"] = {
339139,
339140,
391881,
391882,
},
["Occhio della Simmetria Spaventosa"] = {
339141,
339142,
339143,
},
["Ninnolo Occhio Felino"] = {
339144,
339145,
},
["Perso nell'Oscurità"] = {
339149,
389849,
},
["Equipaggi di Dragatori"] = {
339150,
},
["Massacro Implacabile"] = {
339151,
389977,
},
["Clear All Cleaning Tracking Quests [DNT]"] = {
339152,
},
["Frecce Velenose"] = {
339155,
},
["Nessun Paracadute"] = {
339158,
},
["Modalità Facile"] = {
339161,
},
["Fontana Sudicia"] = {
339168,
},
["Miasma Tossico"] = {
339169,
339173,
},
["Evocazione: Kyrian"] = {
339171,
355116,
355117,
358877,
},
["Teletrasporto ai Confini del Mondo"] = {
339177,
},
["Getto Nocivo"] = {
339179,
339180,
},
["Contusione con Catena (Immobilizzazione)"] = {
339181,
},
["Canto Funebre Elisio"] = {
339182,
},
["Estrazione d'Essenza"] = {
339183,
345980,
},
["Raccolto Sontuoso"] = {
339185,
},
["Onde Rotolanti"] = {
339186,
339187,
382040,
382041,
},
["Sanguinamento a Catena"] = {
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
["Allontanamento Mograine"] = {
339200,
},
["Kill Credit: All Jars [DNT]"] = {
339204,
},
["Kill Credit: 1 Jar [DNT]"] = {
339205,
},
["Poltiglia Vivente"] = {
339206,
343785,
343786,
343787,
},
["Insozzato"] = {
339207,
},
["Tonico della Resistenza Vile"] = {
339227,
},
["Danza col Destino"] = {
339228,
389978,
},
["Ferita Esposta"] = {
339229,
410147,
},
["Abomination - Visual - Prop - Engineer Pack"] = {
339233,
},
["Luce della Redenzione"] = {
339234,
339235,
},
["Abomination - Visual - Prop - Wing Pack"] = {
339236,
},
["Stalker Visual"] = {
339238,
},
["Seguace: Ashraka"] = {
339245,
},
["Seguace: Mangiabraccia"] = {
339246,
},
["Seguace: Talethi"] = {
339247,
},
["Seguace: Xertora"] = {
339248,
},
["Seguace: Sferraglia"] = {
339249,
},
["Seguace: Velkein"] = {
339250,
},
["Malignità"] = {
339254,
341189,
341194,
350961,
350962,
1304459,
1311537,
1311539,
1311540,
1312662,
},
["Request of the Highlord Conversation"] = {
339255,
},
["Controllore Collisione Piedistallo"] = {
339258,
},
["Verdetto Penetrante"] = {
339259,
},
["Assalto Maligno"] = {
339260,
339263,
339266,
},
["Evocazione: Oggetto di Collisione"] = {
339261,
366152,
367430,
1271468,
1312653,
1312874,
},
["Vantaggio del Tiratore"] = {
339264,
339284,
},
["Reputazione del Veterano"] = {
339265,
339267,
},
["Bardatura della Luce"] = {
339268,
},
["Barriera Risoluta"] = {
339272,
389359,
},
["Assorbimento Animum"] = {
339276,
341147,
},
["Missili di Frattaglie"] = {
339277,
},
["Richiamo di Lysonia"] = {
339278,
},
["Scrigno di Contrabbando"] = {
339280,
},
["Vitalità Accumulata"] = {
339282,
339298,
386613,
386614,
},
["[DNT] Apply Phase"] = {
339285,
},
["Trasformazione di Mortanis"] = {
339286,
},
["Evocazione: Interiora"] = {
339287,
},
["Occhiata nell'Oscurità"] = {
339290,
339323,
},
["Malvagità Distorta"] = {
339292,
460720,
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
["Rovi del Brivido Eterno"] = {
339301,
339303,
339309,
},
["Gorm Esplosivo"] = {
339302,
},
["Carica di Ritorno degli Assalti Rapidi"] = {
339308,
},
["[DNT] Summon Myn'ir"] = {
339310,
339312,
},
["Kaal Draven Conversation 1"] = {
339314,
},
["Benedizioni Echeggianti"] = {
339316,
387801,
},
["Libertà Echeggiante"] = {
339321,
394454,
},
["Protezione Echeggiante"] = {
339324,
387804,
},
["[DNT] Kill Credit: Restore Instructor"] = {
339328,
},
["Fonte dell'Animum"] = {
339331,
339332,
339333,
339334,
343394,
343395,
343396,
344414,
},
["Sagacia di Norgannon"] = {
339340,
339443,
339445,
},
["Calar della Notte"] = {
339342,
},
["Mormorii nell'Oscurità"] = {
339343,
},
["Giudizio dell'Arbiter"] = {
339344,
339560,
339567,
339675,
},
["Proclamazione di Sephuz"] = {
339348,
339463,
345675,
},
["Esca di Fantaplasma Stabile"] = {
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
["Huntsman Altimor Achievement - Margore Check"] = {
339363,
},
["Huntsman Altimor Achievement - Margore Complete"] = {
339365,
},
["[DNT] Phase: Acolyte's Corpse"] = {
339366,
},
["Affondo Tagliente"] = {
339368,
355697,
},
["Punizione Straziante"] = {
339370,
},
["Sonno Eterno"] = {
339372,
},
["Chitina Impenetrabile"] = {
339373,
},
["Risveglio della Verità"] = {
339374,
339376,
383350,
383351,
403695,
403696,
},
["Armonia dei Tortolliani"] = {
339377,
},
["Ombra del Terrore"] = {
339379,
},
["Seminato!"] = {
339394,
},
["Huntsman Altimor Achievement - Bargast Check"] = {
339395,
},
["Huntsman Altimor Achievement - Bargast Complete"] = {
339396,
},
["Vento Rinvigorente"] = {
339399,
339400,
385539,
385540,
},
["Huntsman Altimor Achievement - Hecutis Check"] = {
339401,
},
["Raffica di Cuorpeccato"] = {
339402,
339405,
339407,
339409,
339410,
},
["Huntsman Altimor Achievement - Hecutis Complete"] = {
339403,
},
["Sul Caso!"] = {
339404,
429556,
},
["Case Closed [DNT]"] = {
339406,
},
["Impeto Demoniaco"] = {
339411,
339412,
451258,
451263,
451266,
452402,
452416,
452435,
452443,
452449,
452452,
452462,
452463,
452489,
452491,
452492,
452493,
452499,
453323,
456641,
469995,
1238696,
1245496,
1245511,
1245514,
1245628,
1245630,
},
["Nascosto dalla Giustizia"] = {
339413,
},
["Cancel Case Aura [DNT]"] = {
339414,
},
["Forma di Pietra Cosmetica"] = {
339421,
},
["Ancora dell'Approdo"] = {
339422,
},
["Fornace dell'Anima"] = {
339423,
339424,
391165,
391166,
391172,
},
["Vuoto Famelico"] = {
339426,
339958,
339969,
339980,
345218,
345219,
445428,
},
["Globo Famelico"] = {
339427,
339490,
339493,
},
["Slegamento Cadavere"] = {
339428,
},
["Detonazione Guscio di Pietra"] = {
339430,
339437,
340038,
},
["Test - Set Kyrian"] = {
339431,
},
["Test - Set None"] = {
339432,
},
["Test - Set Necrolord"] = {
339433,
},
["Test - Set Night Fae"] = {
339434,
},
["[DNT] Vorkai Run to Spawn"] = {
339435,
},
["Parole Magiche"] = {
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
["Richiamo di Sabrina"] = {
339451,
339456,
},
["Penna Tesoro"] = {
339452,
},
["Detonazione dei Giuranotte"] = {
339453,
339454,
339789,
339790,
},
["Sguardo Corruttore"] = {
339455,
},
["Resilienza del Cacciatore"] = {
339459,
339461,
},
["Commissione Scultura"] = {
339466,
},
["Raccolta Tomo"] = {
339467,
},
["Surprise 9: Quest Complete [DNT]"] = {
339468,
},
["Oscurità Senzafiato"] = {
339471,
339474,
339478,
341850,
},
["Holding Torch [DNT]"] = {
339473,
},
["Agonia Graduale"] = {
339481,
},
["Scorticamento dell'Animum"] = {
339483,
339489,
339514,
339519,
},
["Protezione di Basalto"] = {
339486,
},
["Generazione Evento"] = {
339487,
345336,
359500,
374063,
},
["Protezione di Granito"] = {
339494,
},
["Push Covenant Choice for alts"] = {
339497,
},
["Push Covenant Choice Quest for Alts"] = {
339499,
},
["Malignità Concentrata"] = {
339500,
399668,
},
["[DNT] Loot Aura"] = {
339502,
339503,
},
["Forgia Eterna -> Cappella di Miri"] = {
339504,
},
["Essenza del Demone di Fantaplasma"] = {
339507,
},
["Camuffamento Illusorio"] = {
339508,
339509,
339515,
345391,
},
["Cappella di Miri -> Forgia Eterna"] = {
339512,
},
["Mina a Fungo"] = {
339513,
340851,
},
["Manto Luccicante"] = {
339516,
},
["Comando Virtuoso"] = {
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
["Prova: Alderyn e Myn'ir"] = {
339523,
},
["Manichino del Gladiatore degli Echi del Massacro (1 bersagli 2)"] = {
339524,
},
["9.0 Maw - Torghast - Grant StatSoulkeeper"] = {
339526,
},
["Manichino del Gladiatore degli Echi del Massacro (2 bersagli 1)"] = {
339530,
},
["Rivendicazione dei Templari"] = {
339531,
383274,
},
["Estirpazione Disperata"] = {
339532,
339534,
339579,
},
["NPE - Horde - General Aura"] = {
339533,
},
["Richiamo del Dominio"] = {
339536,
},
["[DNT] Carrying Crate"] = {
339539,
404036,
422098,
},
["Trasmutazione Stigia"] = {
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
["Eco della Battaglia"] = {
339550,
339561,
},
["Evocazione: Eco del Gladiatore"] = {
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
["Vigore del Ghepardo"] = {
339558,
},
["Fed Oats (DNT)"] = {
339562,
},
["Rosa Sanguigna Appassita"] = {
339563,
},
["Bouquet di Rose Sanguigne Avvizzite"] = {
339565,
},
["Spirito Acceso"] = {
339570,
341741,
},
["Raccolta Rampicante"] = {
339571,
339572,
},
["Echi del Massacro"] = {
339573,
339575,
339759,
},
["Bouquet di Rose Sanguigne in Bocciolo"] = {
339574,
},
["Dardo Indebolente"] = {
339576,
386976,
},
["Nato nel Sangue"] = {
339578,
},
["Cancel Drust Vacuum [DNT]"] = {
339580,
},
["Trasmutazione Animum"] = {
339581,
339648,
},
["Push Covenant Redemption Quest"] = {
339582,
339773,
339774,
339775,
},
["Groomed Blanchy (DNT)"] = {
339583,
},
["Museruola Demoniaca"] = {
339587,
339589,
388111,
394933,
1266329,
1266616,
},
["Calcapeccati Blanchy"] = {
339588,
},
["Cucciolo di Alatorva Pellepietrosa"] = {
339590,
},
["Ragnetto Puntascarlatta"] = {
339591,
},
["Penna Perduta"] = {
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
["Assassinio della Preda"] = {
339599,
345424,
345425,
},
["Sasso Dirompente"] = {
339600,
339601,
339602,
},
["Manrovescio Roccioso"] = {
339604,
},
["Maw Infernous Defeated Convo"] = {
339616,
},
["Forza Devastante"] = {
339617,
382764,
},
["Squarciafato"] = {
339619,
},
["Explosion [DNT]"] = {
339624,
339628,
},
["Balzo Insaziabile"] = {
339629,
339649,
},
["Evocazione: Avvistatrice Blair"] = {
339630,
},
["Rana Arborea"] = {
339632,
},
["Kel'Thuzad Approach Convo"] = {
339633,
},
["Ripped Soul AoE"] = {
339638,
},
["Evocazione: Avvistatore Lenuvas"] = {
339640,
},
["Fuoco Fragoroso"] = {
339644,
391178,
},
["Vampire Barrel [DNT]"] = {
339653,
},
["Inseguitori Carnivori"] = {
339656,
339673,
386194,
386195,
},
["Approvvigionamento Decorazioni"] = {
339657,
},
["Ascia Spettrale"] = {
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
["Infusione Rubini"] = {
339665,
339702,
},
["Conte"] = {
339668,
339705,
},
["Stridente di Oblio del Peccato"] = {
339670,
353587,
},
["Pipy"] = {
339671,
},
["Pietro"] = {
339674,
},
["Larva di Pidocchio del Sangue"] = {
339677,
},
["Fato Travolgente"] = {
339681,
339754,
339758,
},
["Summon Stone Fiend [DNT]"] = {
339687,
},
["Debolezza: Acquitrino Bruciante"] = {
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
["Pericolo: Terreno Ghiacciato"] = {
339692,
},
["Ridiventare un Kyrian"] = {
339694,
},
["Respiro Divoratore"] = {
339695,
339703,
},
["Luce Luccicante"] = {
339698,
339699,
339700,
},
["Appetito Feroce"] = {
339704,
},
["Uccisione: Pietra del Peccato Perduta"] = {
339710,
},
["[DNT] Create Scroll"] = {
339711,
},
["Luce Risplendente"] = {
339712,
339744,
390765,
392902,
392903,
},
["Scatto Impetuoso"] = {
339713,
340415,
},
["Evocazione: Eco del Cavalcatoro"] = {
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
["Evocazione: Arsenale"] = {
339717,
},
["[DNT] Summon Praetor"] = {
339719,
},
["[DNT] Summon Phalynx"] = {
339720,
},
["Rampicante di Ultimo Limo Giovane"] = {
339722,
},
["Lanterna Stellare"] = {
339723,
},
["Meteora Polverizzante"] = {
339728,
342544,
},
["Approvvigionamento Intrattenimento"] = {
339730,
},
["Cleaning Complete: Entertainment [DNT]"] = {
339732,
},
["Apples for Blanchy (DNT)"] = {
339734,
},
["Cura del Sognatore"] = {
339735,
339738,
},
["Risveglio Totale"] = {
339736,
415179,
},
["Applicazione Stile"] = {
339739,
},
["Arrow [DNT]"] = {
339740,
456279,
472277,
},
["Uovo della Fauce"] = {
339743,
339752,
},
["[DNT] Create Book"] = {
339748,
},
["[DNT] Create Quill"] = {
339749,
},
["Tutt'uno con le Bestie"] = {
339750,
},
["Nuovamente Venthyr"] = {
339755,
361037,
},
["Nuovamente Necrosignore"] = {
339756,
361036,
},
["Nuovamente Silfo della Notte"] = {
339757,
361038,
},
["[DNT] Soulseeker Crystal Charge"] = {
339760,
},
["Get Grooming Brush (DNT)"] = {
339765,
},
["Anima del Tiranno"] = {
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
["Rifornimento Rinfreschi"] = {
339787,
},
["Percezione di Oneth"] = {
339800,
},
["Sciame di Ratti"] = {
339803,
},
["Maglio dei Rattofauce"] = {
339820,
339828,
},
["Retrieve Staff Cosmetic"] = {
339829,
},
["Bastone del Primus Equipaggiato"] = {
339831,
},
["Cleaning Complete: Security [DNT]"] = {
339837,
},
["Rifornimento Sicurezza"] = {
339839,
},
["Agguato dei Rattofauce"] = {
339844,
354346,
},
["Vilcommando"] = {
339845,
339848,
},
["Terra degli Indegni"] = {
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
["Globo dell'Animum Enorme"] = {
339883,
339884,
},
["Infezione d'Animum"] = {
339885,
},
["Calamità Ipocrita"] = {
339890,
},
["Frantumazione Divoratrice"] = {
339891,
},
["Resti di Cenere"] = {
339892,
387252,
},
["Ripetizione Decreto"] = {
339895,
},
["Motrice Bruciante"] = {
339896,
339986,
},
["Tormento dell'Inquisitore"] = {
339900,
},
["Teleporter VFX"] = {
339902,
340888,
},
["Rammarico"] = {
339903,
},
["Margravio Sin'dane"] = {
339909,
},
["On Spawn, Revendreth Soul Shader [DNT]"] = {
339915,
},
["Lancia del Destino"] = {
339916,
339917,
339919,
339953,
340142,
343479,
},
["Traccia Necromantica"] = {
339918,
339968,
391964,
391979,
391980,
},
["Focus del Tiratore Scelto"] = {
339920,
},
["Coprispalle della Vittoria Eterna"] = {
339923,
},
["Proiettili Brutali"] = {
339924,
339928,
339929,
},
["Dardo di Poltiglia"] = {
339925,
},
["Riverberi Distruttivi"] = {
339939,
},
["Quest Abandon - Audience with the Arbiter"] = {
339940,
},
["Soul Well Credit"] = {
339941,
},
["Equilibrio di Tutte le Cose"] = {
339942,
339943,
339946,
394048,
394049,
394050,
},
["Morso della Falince"] = {
339947,
},
["Disturbo della Quiete"] = {
339948,
},
["Vincolasogni Logoro"] = {
339949,
340049,
},
["Dolcetto per Larion"] = {
339950,
},
["Aerial Offensive Target Aura"] = {
339951,
},
["Spazzata Metallica"] = {
339954,
},
["Anima Spawn"] = {
339955,
},
["Destriero dei Giurafauce"] = {
339956,
},
["Mano di Hrestimorak"] = {
339957,
},
["Ruggito Dominante"] = {
339960,
},
["[DNT] Placeholder RTC : Kel'Thuzad Defeated"] = {
339964,
},
["Nebbie Tranquillanti"] = {
339966,
339978,
},
["Terzo Occhio"] = {
339970,
},
["Catena Letale"] = {
339973,
},
["Buffofungo"] = {
339976,
},
["Slancio Animatico"] = {
339977,
340139,
340141,
},
["Librofilo"] = {
339979,
340020,
},
["Verafoglia"] = {
339981,
},
["Radicina"] = {
339982,
},
["Gambetto"] = {
339983,
},
["Dedizione Incontrollata"] = {
339987,
339990,
387814,
387815,
},
["Conversazione Armistizio"] = {
339988,
},
["Teletrasporto: Gonfiore di Sangue"] = {
339989,
},
["Choose Bastion (DNT)"] = {
339995,
},
["Despawn [DNT]"] = {
339996,
345212,
1264635,
},
["Saltatore della Luce Runica"] = {
339997,
},
["Saltatore Nebbioso"] = {
339998,
},
["Accaparratore di Bosco Luminoso"] = {
339999,
},
["Choose Maldraxxus (DNT)"] = {
340001,
},
["Ser Reginald"] = {
340002,
},
["Conversazione della Redenzione di Balmedar"] = {
340003,
},
["Choose Ardenweald  (DNT)"] = {
340005,
},
["Folgore Vendicativa"] = {
340006,
340007,
},
["Choose Revendreth (DNT)"] = {
340008,
},
["Baluardo d'Animum"] = {
340011,
340015,
},
["Punizione del Colpevole"] = {
340012,
},
["Shadowlands Alt Check (DNT)"] = {
340017,
340497,
344434,
},
["Divoramento Peccati"] = {
340019,
},
["Kel'Thuzad Sconfitto"] = {
340021,
},
["Certificazione da Maggiordomo Dragatore"] = {
340022,
},
["Difensore Risoluto"] = {
340023,
385422,
},
["Nika"] = {
340024,
},
["Pena Lamentosa"] = {
340026,
347751,
},
["Cautela Aumentata"] = {
340028,
},
["Decreto Reale"] = {
340030,
340147,
},
["Ossessione Cieca"] = {
340032,
},
["Precisione Potente"] = {
340033,
},
["Paraspalle dell'Impero"] = {
340035,
},
["Guscio di Pietra Instabile"] = {
340037,
},
["Aerial Offensive Disable Target Aura"] = {
340039,
},
["Marchio Infernale"] = {
340041,
340045,
340048,
387475,
387476,
387478,
},
["Codice dell'Offuscamento"] = {
340046,
340050,
},
["Stylish Parasol - WIP"] = {
340052,
},
["Green Parasol - WIP"] = {
340054,
},
["Purple Party Parasol - WIP"] = {
340055,
},
["Straziacuore"] = {
340058,
},
["Barlume Sfuggente di Lycara"] = {
340059,
340060,
},
["Pozza della Stirpe"] = {
340063,
},
["Controllo Criteri"] = {
340064,
},
["Fischio!"] = {
340067,
409378,
},
["Calcamorte Toccato dal Peccato"] = {
340068,
},
["Rutto di Organi"] = {
340071,
340072,
340073,
},
["Marchio del Maestro Assassino"] = {
340076,
340094,
},
["Piuma di Drago Vigorosa"] = {
340077,
},
["Piccola Lama Tossica"] = {
340078,
343474,
381800,
},
["Essenza di Zannacremisi"] = {
340079,
},
["Farabutto Ardito"] = {
340081,
340426,
381797,
},
["Lama Spietata"] = {
340082,
381673,
450400,
},
["Fregio di Zoldyck"] = {
340083,
},
["Pezza del Calcavespro"] = {
340084,
},
["Vimini di Pelleverde"] = {
340085,
340573,
386823,
394131,
},
["Talismano dell'Astuzia"] = {
340086,
340580,
},
["Schioppo Nascosto"] = {
340088,
340587,
},
["Frammento d'Anima di Akaari"] = {
340090,
341111,
},
["Il Marcio"] = {
340091,
341134,
382015,
394203,
},
["Scia di Stellaria"] = {
340093,
},
["Condotti della Purificazione"] = {
340095,
340098,
},
["Dead End 1 [DNT]"] = {
340099,
},
["Raccolta Stellaria"] = {
340101,
},
["Vincolo dell'Animum"] = {
340103,
340106,
},
["Prova: Corinth il Codardo"] = {
340105,
},
["Prova: Incubo Spezzacortecce"] = {
340108,
},
["Necronom-i-nom"] = {
340110,
340118,
340161,
340183,
340184,
},
["Dead End 2 [DNT]"] = {
340113,
},
["Angoscia Rabbiosa"] = {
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
["Evocazione: Contendente Spettrale"] = {
340132,
},
["Ornate Mirror [DNT]"] = {
340133,
},
["Turbine di Lame Ventose"] = {
340144,
},
["Kit per Riparazioni da Cintura"] = {
340145,
344041,
},
["Attacchi Carichi"] = {
340146,
340148,
},
["Balzo sulla Vetta"] = {
340149,
},
["[DNT] Waves Done Ping"] = {
340150,
},
["[DNT] Prereq: Broker Caravan"] = {
340151,
},
["Schegge di Stigia"] = {
340152,
},
["Ali di Kyrian Rigurgitate"] = {
340153,
340155,
340156,
},
["Lancia della Vetta"] = {
340154,
340157,
},
["Fungoforte Appetitoso"] = {
340158,
},
["Servizio di Pietra"] = {
340159,
340217,
340223,
340454,
340457,
340462,
340463,
},
["Soffio Radioso"] = {
340160,
340163,
340469,
},
["Fungosaldo Saporito"] = {
340162,
},
["Raccolta Insegnamenti"] = {
340164,
340181,
340187,
340195,
},
["Esuberanza Fungina"] = {
340167,
340173,
340178,
340179,
},
["Calpestamento!"] = {
340168,
},
["[DNT] Lich Visual"] = {
340175,
},
["Esplosione della Bomba Runica"] = {
340176,
},
["Occhi del Lich"] = {
340177,
},
["Fiala dell'Oscurità Sfrenata"] = {
340180,
340182,
},
["Lunga Estate"] = {
340185,
},
["Pozza della Radiosità"] = {
340189,
340470,
},
["Ferita Esanimante"] = {
340190,
},
["Radiosità Rinvigorente"] = {
340191,
340471,
},
["Vigore Virtuoso"] = {
340192,
340193,
467771,
},
["Ingredienti Speciali"] = {
340196,
340198,
340199,
},
["Rantolo della Fauce"] = {
340197,
340201,
341617,
},
["Pietra del Ritorno dei Necrosignori"] = {
340200,
346060,
},
["Maledizione del Patto di Renagal"] = {
340202,
},
["Discernimento Benedetto"] = {
340203,
340212,
340214,
},
["[DNT] Broker Caravan"] = {
340205,
},
["Maledizione dell'Eredità di Teramanik"] = {
340206,
},
["Lampo d'Animum"] = {
340207,
},
["Nasconditi e Aspetta"] = {
340215,
340216,
340220,
},
["Lucidità Risonante"] = {
340218,
354837,
364925,
381622,
},
["Remove Aura-Learn Special Recipes - Inscription Ardenweald"] = {
340221,
},
["Anima a Riposo"] = {
340222,
},
["Strazio Implacabile"] = {
340224,
340226,
340228,
340236,
340240,
},
["Obolo dell'Anima"] = {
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
["Pentola di Pozza di Fango"] = {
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
["Decimazione Fatale"] = {
340268,
},
["Remove Aura-Learn Special Recipes - Enchanting Revendreth"] = {
340269,
},
["Remove Aura-Learn Special Recipes - Engineering Revendreth"] = {
340270,
},
["Remove Aura-Learn Special Recipes - Inscription Revendreth"] = {
340272,
},
["Recita Rapida"] = {
340276,
},
["Codice dell'Indebolimento"] = {
340284,
},
["Boneguard Lt Spell Picker"] = {
340287,
},
["Manifestazione dell'Orgoglio"] = {
340290,
340381,
340382,
340383,
},
["Melma Pulsante"] = {
340293,
340294,
340295,
},
["Beam Rune to Boss [DNT]"] = {
340296,
},
["Ancoraggio Barriera Runica"] = {
340297,
},
["Cancel anchoring rune barrier [dnt]"] = {
340298,
},
["Flagellazione di Lingua"] = {
340300,
},
["Frantumazione Poltiglia"] = {
340301,
},
["Do Not Give Butler Credit [DNT]"] = {
340302,
},
["Give Butler Credit [DNT]"] = {
340303,
},
["Secrezioni Velenose"] = {
340304,
},
["Initialize Butler [DNT]"] = {
340306,
},
["Frenesia di Sfregiofondo"] = {
340308,
340309,
},
["Maniere di Selvarden"] = {
340312,
},
["Origine Catastrofica"] = {
340316,
},
["Puntatore dell'Accidia"] = {
340317,
},
["Puntatore della Lussuria"] = {
340318,
},
["Puntatore della Bramosia"] = {
340319,
},
["Maniere del Bastione"] = {
340323,
},
["Cuore Famelico"] = {
340325,
340330,
340332,
340335,
},
["Maniere di Maldraxxus"] = {
340326,
},
["Maniere di Revendreth"] = {
340327,
},
["Maggiordomo dell'Oscuramento"] = {
340328,
},
["In Pausa"] = {
340329,
},
["Avarizia Dorata"] = {
340331,
340422,
340423,
},
["Frenesia Lucente"] = {
340333,
},
["Bastion Manners - Visuals [DNT]"] = {
340338,
},
["Richiamo di Phillip il Ferreo"] = {
340340,
},
["Melma della Bolla Bruciante"] = {
340341,
340342,
340343,
340345,
},
["Addestramento per la Promozione"] = {
340346,
},
["Mangiatore di Anime"] = {
340348,
363324,
363331,
368566,
415010,
454949,
454950,
},
["Consapevolezza del Duellante"] = {
340349,
},
["Accesso al Forte della Perdizione nella Fauce."] = {
340350,
},
["Accesso agli Antri delle Bestie"] = {
340351,
},
["Yeet Self [DNT]"] = {
340353,
},
["Remove Final Barrier [DNT]"] = {
340354,
},
["Recluta Fedele"] = {
340360,
340362,
340442,
340443,
},
["Maledizione dei Riti di Demoltrov"] = {
340361,
},
["[DNT] Necro Dissolve Out"] = {
340368,
},
["[DNT] Necrotic Bolt"] = {
340369,
342620,
},
["Prova: Thran'tiok"] = {
340371,
},
["Eccesso d'Ira Sanguinario"] = {
340374,
340375,
},
["[DNT] Generic - Maldraxxus Nova"] = {
340377,
},
["Prescelto dei Necrosignori"] = {
340378,
},
["Comando dei Necrosignori"] = {
340379,
349928,
},
["Taglio di Sabriel"] = {
340380,
340389,
},
["Orgoglioso"] = {
340384,
340880,
342333,
},
["Trinciaossa"] = {
340385,
},
["Prova: Nuuminuuru"] = {
340388,
},
["Feticcio Purificante"] = {
340391,
340418,
},
["Corna Pesanti"] = {
340392,
},
["Angosciato"] = {
340394,
352014,
457513,
1250739,
},
["Evocazione: Mostro"] = {
340396,
},
["Forma di Drust"] = {
340397,
},
["[DNT] Play Flute"] = {
340400,
},
["Raggio dei Drust"] = {
340402,
},
["[DNT] Ping Rider"] = {
340406,
},
["Vanteria Bellicosa"] = {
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
["Residuo Corrotto"] = {
340409,
340410,
340411,
340412,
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
["Puntatore d'Animum"] = {
340432,
},
["Dono di Oblio del Peccato"] = {
340433,
},
["Tonico dell'Oscurità Sfrenata"] = {
340435,
340438,
},
["Shadowlands Complete (DNT)"] = {
340436,
},
["Cancel Bloody Thrash Meteor Visual"] = {
340437,
},
["Quest Tracker Talethi"] = {
340440,
340447,
},
["Quest Tracker Xertora"] = {
340444,
},
["Incensiere delle Ombre Soffocanti"] = {
340445,
340585,
},
["Marchio dell'Invidia"] = {
340446,
},
["Vesti Danzanti di Tollar"] = {
340448,
},
["Forma dell'Oscurità"] = {
340451,
},
["Quest Tracker Velkein"] = {
340455,
},
["Richiamo di Stecchino"] = {
340465,
340466,
},
["[DNT] Curator's Mirror Corpse Teleport"] = {
340475,
},
["[DNT] Crypt Corpse Catcher"] = {
340476,
345377,
348039,
},
["Animum Altamente Concentrato"] = {
340477,
342322,
},
["Tempesta di Funghi Esplosivi"] = {
340482,
},
["Lenitura"] = {
340484,
345140,
},
["Bastone Lenitivo"] = {
340485,
340486,
340491,
},
["Lenito"] = {
340488,
},
["Scambio del Braciere"] = {
340490,
},
["Raffica di Pungiglioni"] = {
340493,
340494,
368522,
368523,
},
["Fiery Brazier Achievement Hit"] = {
340495,
},
["Ember Blast Achievement Hit"] = {
340496,
},
["Smoldering Brazier Achievement Hit"] = {
340499,
},
["Contusione Terrificante"] = {
340500,
427001,
427002,
427007,
451115,
451116,
451117,
},
["Blazing Brazier Achievement Hit"] = {
340501,
},
["Spirito Pacificato"] = {
340502,
},
["Cornofalce Ombroso"] = {
340503,
},
["Zerekriss"] = {
340505,
},
["Famiglio della Signora"] = {
340506,
},
["Liberazione di Korinna"] = {
340507,
},
["Test Sparkles"] = {
340510,
},
["Cancel Test Sparkles"] = {
340511,
},
["Sguardo Impalante"] = {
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
["Duro come Corteccia"] = {
340529,
},
["Carica di Smorgas"] = {
340530,
340535,
},
["[DNT] Play IGC: Uther 2.5D"] = {
340531,
},
["Retroazione Necromantica"] = {
340532,
},
["[DNT] Kick"] = {
340536,
340537,
340538,
},
["Carne Misteriosa"] = {
340539,
340547,
340548,
},
["Vigore dell'Orso"] = {
340540,
340541,
377842,
393903,
474542,
},
["Risolutezza Innata"] = {
340543,
377811,
},
["Rigenerazione Stimolante"] = {
340544,
},
["Inseguimento Prolungato"] = {
340545,
340546,
377801,
393897,
},
["Crescita Inarrestabile"] = {
340549,
372953,
382559,
},
["Pronto a Tutto"] = {
340550,
341535,
},
["Aggressività Libera"] = {
340552,
},
["Verga del Tormentatore"] = {
340554,
340650,
},
["Raccolta Cono d'Animum"] = {
340557,
},
["Transizione di Fase di Xy'mox"] = {
340558,
},
["Sangue in Coagulazione"] = {
340559,
},
["Sanguinite Diabolica"] = {
340562,
340563,
},
["Colpo di Gieger"] = {
340567,
},
["Furia di Borgulla"] = {
340568,
},
["Ombre Soffocanti"] = {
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
["Polline Contaminato"] = {
340578,
340579,
},
["Impatto Tormentoso"] = {
340581,
},
["Consapevolezza Dissacrata"] = {
340582,
},
["Consapevolezza Moderata"] = {
340583,
},
["Consapevolezza Profonda"] = {
340584,
},
["Tormento d'Anima"] = {
340586,
345024,
345025,
346990,
},
["Occhio Seducente"] = {
340590,
},
["Tono Purificante"] = {
340592,
},
["Contusione Sconcertante"] = {
340593,
},
["Rutto Miserabile"] = {
340594,
340596,
},
["[DNT] Launch Quests: Jailbreak"] = {
340595,
340598,
},
["Danza nell'Ombra"] = {
340597,
},
["Controllo Salute Ombra dell'Anima"] = {
340599,
},
["Atto Finale: Perforazione"] = {
340601,
385951,
},
["Atto Finale: Polvere Nera"] = {
340603,
385948,
},
["Pierced Soul Ghost Visual"] = {
340604,
},
["Recupero Cassa di Animum"] = {
340606,
},
["Combattente Selvaggio"] = {
340609,
340613,
},
["Espulsione Gas"] = {
340611,
340625,
},
["Formazione 1 Corretta"] = {
340615,
},
["Lampo di Lucidità"] = {
340616,
392220,
1272262,
},
["Divoramento Anima Inferiore"] = {
340617,
},
["Vestizione"] = {
340618,
},
["Riciclo Floreale"] = {
340621,
},
["Quest Tracker Rattlebag"] = {
340624,
},
["Marcescente"] = {
340630,
388260,
},
["Formazione 2 Corretta"] = {
340632,
},
["Pozza Fetida"] = {
340638,
},
["Fetido"] = {
340640,
340645,
340654,
},
["Flagello Selvaggio di Tollar"] = {
340643,
340644,
340651,
340653,
},
["Pietra Incrinata"] = {
340646,
340647,
},
["[DNT] Teleport: KT's Cell"] = {
340652,
},
["Anima Charge [DNT]"] = {
340657,
},
["Hammer Throw"] = {
340659,
},
["Codice del Gonfiaggio"] = {
340660,
340661,
340667,
340669,
},
["[DNT] Summon Balmedar"] = {
340664,
340665,
},
["Consegna Emblemi Rari"] = {
340671,
},
["Globulo dell'Oscurità Nauseante"] = {
340672,
340673,
},
["Tonico Nascosto della Fortificazione di Tollar"] = {
340676,
340677,
},
["Gratitudine del Factotum"] = {
340680,
},
["Esternalizzazione Rabbia"] = {
340681,
340689,
340695,
340704,
340713,
},
["[DNT] Summon Sapphrion"] = {
340684,
},
["Velo delle Tenebre"] = {
340685,
340687,
341719,
341720,
},
["Cacciatore Incessante"] = {
340686,
340688,
},
["Aria Congelata"] = {
340690,
},
["Rabbia Esternalizzata"] = {
340693,
},
["Imboscata Improvvisa"] = {
340694,
340698,
384667,
1244483,
},
["Covenant Choice Personal Phase"] = {
340699,
},
["Istinto Carnivoro"] = {
340705,
390902,
},
["Allineamento Preciso"] = {
340706,
},
["Esame Scarto"] = {
340709,
},
["Carbonella"] = {
340710,
},
["Kill Credit - Broker Corpse"] = {
340711,
},
["Sollevazione Corrotta"] = {
340712,
342496,
342525,
},
["Dare una Mano"] = {
340714,
},
["Formazione 3 Corretta"] = {
340715,
},
["Carpo"] = {
340717,
},
["Intensità Ombrosa"] = {
340719,
383195,
},
["Ispirazione Stellare"] = {
340720,
383194,
},
["Scarafaggio della Morte della Torre"] = {
340721,
},
["Scarafaggio della Morte Sibilante"] = {
340722,
},
["Squarcino"] = {
340723,
},
["Eruzione Bizzarra"] = {
340724,
},
["Arto Rigonfio"] = {
340725,
},
["Cosmetic - AttackUnarmed (With Target)"] = {
340726,
},
["Frenesia della Baronessa"] = {
340727,
},
["Stretta Fatale"] = {
340728,
1256204,
1256210,
},
["Bomba della Danza Macabra"] = {
340729,
340730,
},
["Scatto dell'Arcobaleno"] = {
340733,
340734,
340736,
},
["Immagini Ipocrite"] = {
340737,
340738,
},
["Tossina Oscura"] = {
340739,
342904,
},
["Chromie Time Kick (DNT)"] = {
340741,
},
["Sabbie della Disperazione"] = {
340742,
340744,
},
["Jimi"] = {
340743,
},
["Chiave Stranamente Intangibile"] = {
340745,
340747,
347967,
},
["Tossina Infida"] = {
340746,
},
["Nucleo Oscuro"] = {
340749,
},
["Trasporto Foglie"] = {
340752,
},
["Calcio del Tempo di Cromie"] = {
340753,
},
["[DNT] Summon Sapphiron"] = {
340754,
},
["Afferratore Protesico"] = {
340755,
},
["Chromie Time Port, Stormwind (DNT)"] = {
340765,
},
["Mantello della Morte"] = {
340766,
},
["Pergamena del Teletrasporto di Cromie"] = {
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
["Paraocchi Caparbio di Tollar"] = {
340774,
},
["Gemma dell'Addestramento Vicina"] = {
340776,
},
["Emersione Ghiaccio"] = {
340778,
},
["[DNT] Hold Staff"] = {
340779,
},
["[DNT] Overpower"] = {
340782,
},
["Portale: Apogeo del Dominio"] = {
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
["Raffica di Fiamma Terrificante"] = {
340799,
342561,
},
["Fragore Gelido"] = {
340800,
},
["Incisioni Raggruppate"] = {
340801,
340804,
340830,
347972,
347973,
347974,
},
["Spostamento Sismico"] = {
340803,
340817,
341087,
342437,
},
["[DNT] Credit: Kel'Thuzad"] = {
340813,
},
["Appostato nell'Oscurità"] = {
340823,
},
["Strinatura dell'Anima"] = {
340824,
340842,
},
["Tomo Semplice del Vincolo d'Ossa"] = {
340825,
},
["Come Istruire la Tua Serpe"] = {
340826,
},
["[DNT] Send Event - Gutter"] = {
340833,
},
["[DNT] Fight Gutter - Cover Spell"] = {
340834,
},
["Oscurità Sfrenata"] = {
340836,
},
["Richiamo di Ghigliottina"] = {
340839,
},
["Portale da Apogeo del Dominio"] = {
340840,
},
["Richiamo di Naxx"] = {
340841,
},
["Rivestimento Abrasivo"] = {
340844,
340846,
},
["Ancora di Stigia"] = {
340845,
340853,
340868,
},
["Tocco Avvizzente"] = {
340849,
340852,
340854,
340860,
},
["Mietitore di Ombre"] = {
340850,
340855,
340856,
340861,
},
["Ospite Indesiderato"] = {
340857,
1293854,
},
["Mutandato!"] = {
340858,
},
["Ready to Open [DNT]"] = {
340863,
},
["Parola degli Indegni: Scudo"] = {
340867,
340885,
},
["Vincoli Torvi"] = {
340869,
340871,
},
["Esplosione d'Orgoglio"] = {
340873,
342332,
},
["Impulso del Terrore"] = {
340875,
1258798,
1258802,
},
["Richiamo Echeggiante"] = {
340876,
},
["[DNT] Test Sound Anima Ardenweald"] = {
340878,
},
["Schiaffo Gassoso"] = {
340879,
},
["Illusione: Favore della Caccia"] = {
340881,
},
["Richiamo di Gassino"] = {
340882,
},
["Evocazione dei Caduti"] = {
340883,
340884,
340887,
},
["[DNT] Ping Pox"] = {
340886,
340889,
341088,
},
["Gioia del Volo"] = {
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
["Carnefice Informe"] = {
340928,
340969,
},
["Detonazione Maligna"] = {
340975,
357399,
},
["Professions - Reuse"] = {
341000,
},
["Force Door (DNT)"] = {
341077,
},
["Rattofauce Incendiario"] = {
341081,
341082,
},
["Gas Potenziante"] = {
341083,
},
["Ospite dello Sciame"] = {
341095,
},
["Stabilizzatore del Flusso d'Animum"] = {
341097,
341284,
},
["Liberazione della Morte"] = {
341098,
341100,
},
["Mani Affilate"] = {
341099,
},
["Macigno Infranto"] = {
341102,
341483,
},
["Raffica di Dardi Mortali"] = {
341104,
387411,
387412,
455839,
},
["Eclissi Totale"] = {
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
["Carica Astrale"] = {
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
["Inspessimento"] = {
341114,
341115,
},
["Doccia Cosmica"] = {
341116,
341120,
341122,
341126,
},
["Zoccolorapido"] = {
341117,
},
["Perdita Empatica"] = {
341128,
},
["Vincolato al Servizio"] = {
341129,
},
["Sintonia dell'Animum"] = {
341132,
341135,
341186,
341253,
},
["Tentacoli d'Ombra Inquieti"] = {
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
["Animum Opprimente"] = {
341142,
341209,
341262,
},
["Detonazione Torturata"] = {
341143,
352248,
},
["Maturazione Fungina"] = {
341144,
},
["Potenziamento Tagliente"] = {
341145,
},
["Raffica di Dardi del Peccato"] = {
341146,
},
["Evocazione: Animum Libero"] = {
341148,
341149,
341216,
341221,
341287,
341288,
},
["Emersione Gorm"] = {
341152,
},
["Magma di Stigia"] = {
341155,
341173,
343146,
},
["Trasporto Prisma Speculare"] = {
341158,
},
["Sfida di Kalisthene"] = {
341162,
341348,
},
["Agilità Mentale"] = {
341167,
},
["Grimorio Scartato"] = {
341169,
},
["[DNT] Acolyte Disguise: Base"] = {
341171,
},
["Raccolta Campione di Spore"] = {
341172,
},
["Camuffamento dell'Accolito"] = {
341175,
},
["Frenesia del Vuoto"] = {
341176,
341177,
469968,
1245952,
},
["Richiamo Abilità: Pioggia Infetta"] = {
341180,
},
["Richiamo del Professore"] = {
341181,
},
["Fungo Nutrito"] = {
341182,
},
["Limitare della Morte"] = {
341184,
},
["Residui d'Anima"] = {
341191,
},
["Boss 04 Trash Room Cleared"] = {
341195,
341201,
},
["Intraprendenza sul Campo di Battaglia"] = {
341203,
341204,
},
["Mappa d'Esplorazione - Scelta dei Kyrian Completata"] = {
341210,
},
["Balestra dei Giurafauce"] = {
341212,
341220,
},
["Evocazione: Gargon Leale"] = {
341218,
},
["Mappa d'Esplorazione - Scelta di Selvarden Completata"] = {
341224,
},
["Mappa d'Esplorazione - Scelta di Maldraxxus Completata"] = {
341225,
},
["Mappa d'Esplorazione - Scelta di Revendreth Completata"] = {
341227,
},
["Lente per Nidore"] = {
341228,
},
["Posizionamento Corna"] = {
341229,
},
["Vibrante d'Esperienza"] = {
341235,
},
["Sguardo Oltre l'Odore"] = {
341236,
},
["Manufatto del Coordinatore"] = {
341237,
348233,
},
["Camuffamento da Accolito"] = {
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
["Forma del Vuoto Migliorata"] = {
341240,
},
["Kael'thas Dummy Data"] = {
341241,
},
["Coro del Ciambellano"] = {
341245,
},
["Chromie Quest Launch (DNT)"] = {
341247,
344596,
347004,
},
["Massimizzazione Resti"] = {
341248,
341381,
},
["Rabbia Terribile"] = {
341250,
},
["Remove Aura (DNT)"] = {
341252,
348235,
},
["Trasporto Cassa di Bottiglie Aperte"] = {
341255,
341303,
356178,
},
["Incanto del Tessiombre"] = {
341267,
341290,
},
["Clear Chromie Time + Scroll (DNT)"] = {
341270,
},
["Fratture Improvvise"] = {
341272,
},
["Oscurità Dispiegata"] = {
341273,
341282,
341291,
},
["Illusione: Spirito Imperituro"] = {
341276,
},
["Appena Nato"] = {
341280,
341448,
},
["[DNT] Otherside Broker Boss Achievement Visuals"] = {
341281,
},
["Cosmetic - Chef's Hat visual for Dredgers"] = {
341283,
},
["Codice di Oublion"] = {
341286,
},
["Strisciatore della Fauce"] = {
341289,
},
["Masticatore Cinereo"] = {
341292,
},
["Rattofauce Frenetico"] = {
341293,
},
["Inseguitore della Fauce"] = {
341295,
},
["Lampo d'Acume"] = {
341296,
},
["Guardingo di Torgast"] = {
341298,
},
["Trappola del Cacciatore Esperto"] = {
341300,
341304,
341351,
341352,
341520,
341521,
341522,
},
["Mordicchio Lavanda"] = {
341301,
},
["Volontà di Remornia"] = {
341302,
},
["Macerie Spezzate"] = {
341305,
341306,
341307,
},
["Folgore Settica"] = {
341309,
},
["Cicatrici Sferzanti"] = {
341310,
},
["Recuperatore"] = {
341312,
378996,
},
["Spostamento verso la Regina dell'Inverno"] = {
341314,
},
["Cancel Move (DNT)"] = {
341315,
},
["Spirito Sfuggente"] = {
341318,
},
["[DNT]Primus Rock Visual"] = {
341319,
},
["Energizzazione Seme dell'Animum"] = {
341320,
},
["Evocazione: Inseguitore del Collettore d'Animum"] = {
341321,
},
["Tree Upgrade Stage 1 (DNT)"] = {
341322,
},
["Tiro Repulsivo"] = {
341323,
341346,
},
["Oscurità Incontrollata"] = {
341324,
341375,
343174,
},
["Distruzione Controllata"] = {
341325,
383669,
453268,
},
["Conteggio dell'Animum"] = {
341343,
},
["Terreno Avvizzito"] = {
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
["Chiusura Gabbia dell'Animum"] = {
341347,
},
["Tandem Letale"] = {
341350,
},
["Infusione Empia"] = {
341358,
341456,
},
["Brama-Anime"] = {
341359,
341455,
341486,
341487,
},
["Fiume del Tormento"] = {
341360,
341454,
341526,
341528,
},
["Fiamma Congelata"] = {
341362,
341452,
341511,
341512,
341513,
341514,
},
["Protezione dell'Arcilich"] = {
341365,
},
["Stretta Vuota"] = {
341366,
341371,
341372,
341636,
358827,
},
["Dictate Cosmetic Behavior"] = {
341368,
},
["Guscio Riflettente"] = {
341369,
},
["Oscurità Svanente"] = {
341373,
},
["Dannazione"] = {
341374,
355456,
355458,
356381,
},
["Play RTC: Hand of Courage Death"] = {
341377,
},
["Lealtà Profonda"] = {
341378,
},
["Rappresaglia Eterna"] = {
341379,
341665,
},
["Sete Interminabile"] = {
341383,
},
["[DNT] Reset Acolyte Disguise"] = {
341386,
},
["Censura Rovente"] = {
341391,
341419,
341426,
341731,
341732,
341733,
},
["Reindirizzamento Sferico"] = {
341393,
341395,
341396,
341397,
},
["Update Player Phase/Auras After 5 Sec"] = {
341394,
},
["Penitenza del Giudice"] = {
341402,
341411,
},
["Sollevamento Attento"] = {
341403,
},
["Esplosione Orbitale"] = {
341404,
341405,
341406,
},
["Lancio Bomba di Piaga"] = {
341407,
},
["Seguace: Secutor Mevix"] = {
341412,
},
["Seguace: Gunn Ossotetro"] = {
341413,
},
["Seguace: Rencissa la Dinamo"] = {
341414,
},
["Seguace: Khaliiq"] = {
341415,
},
["Alleato Volgare"] = {
341416,
341422,
},
["Seguace: Piaghetto"] = {
341417,
},
["Seguace: Rathan"] = {
341418,
},
["Lama dell'Occultista"] = {
341420,
},
["Anime Gemelle"] = {
341423,
},
["Coprispalle del Ritualista"] = {
341424,
},
["Affitto"] = {
341425,
},
["Tintura di Ametista"] = {
341428,
},
["Attivazione Forgia dei Vincoli"] = {
341431,
},
["Grande Fuoco"] = {
341433,
341578,
341579,
341589,
},
["Effetto Terreno"] = {
341434,
},
["Attack2HL (Target Reacts - Randomized)"] = {
341437,
},
["EOTJ Rare Trigger"] = {
341439,
348091,
},
["Confluenza degli Elementi"] = {
341446,
},
["Sciame Evoluto"] = {
341447,
},
["Fronte del Branco"] = {
341450,
377835,
},
["Nati dalle Selve"] = {
341451,
},
["9.0 Pre-Launch Maw Affix"] = {
341462,
},
["Pronto al Lancio"] = {
341464,
369578,
369836,
},
["Lancio in Alto!"] = {
341465,
},
["Lancio in Basso!"] = {
341466,
},
["Lancio a Sinistra!"] = {
341467,
},
["Lancio a Destra!"] = {
341468,
},
["Parasole Incantato"] = {
341469,
},
["Anima Collected [DNT]"] = {
341476,
},
["Adjust World State: Bonus Happiness - ALL GUESTS (JDA)"] = {
341477,
},
["Impatto Infranto"] = {
341482,
341484,
},
["Luce di Sangue"] = {
341489,
343306,
343384,
344234,
344235,
346301,
},
["La Lanterna Insanguinata"] = {
341490,
341684,
341690,
},
["Apparizioni d'Ombra"] = {
341491,
},
["Scarafaggio della Morte Imperituro"] = {
341493,
},
["Rattofauce Decadente"] = {
341494,
},
["Unghiafina"] = {
341495,
},
["Set: Autorità Ricucita di Maldraxxus"] = {
341496,
},
["Cercamorte"] = {
341497,
},
["Costruzione Set: Autorità Ricucita di Maldraxxus"] = {
341498,
},
["Set: Alacrità Ricucita di Maldraxxus"] = {
341499,
},
["Costruzione Set: Alacrità Ricucita di Maldraxxus"] = {
341500,
},
["Set: Astuzia Ricucita di Maldraxxus"] = {
341501,
},
["Costruzione Set: Astuzia Ricucita di Maldraxxus"] = {
341502,
},
["Set: Razionalità Ricucita di Maldraxxus"] = {
341503,
},
["Costruzione Set: Razionalità Ricucita di Maldraxxus"] = {
341504,
},
["Coppia Riunita"] = {
341505,
341506,
341507,
341508,
},
["Arruffotto"] = {
341515,
},
["Tino"] = {
341516,
},
["Gormino Spinafauce"] = {
341519,
},
["Ammantato nelle Ombre"] = {
341529,
341530,
382515,
386165,
},
["Decisioni Rapide"] = {
341531,
382503,
},
["Dissolvenza in Nulla"] = {
341532,
341533,
382514,
386237,
},
["Impostazione Affrettata"] = {
341534,
378803,
},
["Katar Avvelenata"] = {
341536,
},
["Acciaio Ben Piazzato"] = {
341537,
},
["Menomazione, Dilaniamento"] = {
341538,
},
["Veleni Letali"] = {
341539,
},
["Minaccia Tripla"] = {
341540,
},
["Conta delle Probabilità"] = {
341546,
},
["Pugnali Profondi"] = {
341549,
341550,
382517,
383405,
},
["Bombardamento dei Litogeni"] = {
341555,
341558,
341561,
341563,
353233,
},
["Esecuzione Pianificata"] = {
341556,
382508,
},
["Stiletto Intermittente"] = {
341559,
382509,
},
["Vene Perforate"] = {
341567,
341572,
382518,
394254,
426602,
},
["[DNT] Attack Player"] = {
341570,
},
["Nucleo d'Anima Ululante"] = {
341576,
},
["Detonazione Lamentosa"] = {
341580,
},
["Impronta"] = {
341581,
},
["Spargimorbo Sperimentale"] = {
341582,
341588,
341613,
},
["Penalità della Morte dell'Occhio del Carceriere"] = {
341584,
},
["Requisizione Spargimorbo Sperimentale"] = {
341585,
},
["Fluido Sperimentale"] = {
341591,
},
["[DNT] Reset Scenario and Teleport"] = {
341594,
345762,
1222891,
},
["Urlo di Dolore"] = {
341596,
397892,
},
["Illusione: Risolutezza Indistruttibile"] = {
341598,
},
["Coro delle Anime dei Morti"] = {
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
["Vista Squarciavelo"] = {
341607,
},
["[DNT] Kill Credit: Miss"] = {
341609,
355847,
},
["Adrestes Summoned Beacon (DNT)"] = {
341610,
},
["Ritorno all'Esistenza"] = {
341614,
},
["Boost Experience - BfA / Shadowlands - Gryphon Teleport"] = {
341618,
},
["Esposizione Convinzione"] = {
341623,
},
["Parasole della Contessa"] = {
341624,
},
["Esposizione Cuore"] = {
341625,
},
["Applicazione Fluido Sperimentale"] = {
341627,
341628,
},
["Caduta col Parasole"] = {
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
["Sovraccarico Sperimentale"] = {
341632,
},
["Melma Iridescente"] = {
341635,
},
["Calcapeccati di Corte"] = {
341639,
},
["Il Necronom-i-nom"] = {
341640,
},
["Pagina 76 del Necronom-i-nom"] = {
341641,
},
["[DNT] Reset Buffs"] = {
341642,
},
["[DNT] Summon Carcaeus"] = {
341644,
341647,
},
["Carne Ambulante di Emeni"] = {
341650,
},
["Giochiamo!"] = {
341657,
341702,
},
["Uno Fra Tanti"] = {
341658,
341700,
},
["[DNT] Sword and Shield Visual"] = {
341660,
},
["Bruchi Grati"] = {
341664,
},
["Spruzzo di Bruco"] = {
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
["Infusione Seme Catalizzatore"] = {
341670,
},
["Falciata Corazzata"] = {
341672,
},
["Filatterio Miniaturizzato"] = {
341673,
341674,
},
["Spazzata di Stigia"] = {
341675,
},
["Parasole Nero Stiloso"] = {
341678,
},
["Divoranimum"] = {
341681,
341683,
341711,
},
["Parasole Viola Logoro"] = {
341682,
},
["Evocazione: Lanterna"] = {
341686,
341687,
},
["Testa Lanciabile"] = {
341698,
342782,
},
["[DNT] Item Clean Up"] = {
341699,
},
["Amplificatore Echeggiante"] = {
341710,
},
["Despawn FX"] = {
341712,
},
["Summon Visual"] = {
341718,
341729,
},
["Statuette Urlanti"] = {
341721,
},
["Rabbia del Campione Ghiacciato"] = {
341724,
341725,
377076,
377077,
},
["Pacificazione Anima"] = {
341726,
350067,
},
["Ripristino Pietra"] = {
341735,
},
["Reset Tracking Quests"] = {
341736,
},
["Frattura dell'Aura"] = {
341737,
341738,
},
["Globo Mutevole Improbabile"] = {
341745,
},
["Immobilizzato nell'Animum"] = {
341746,
},
["Miseria Opprimente"] = {
341747,
},
["[DNT] Driver Immunities"] = {
341748,
},
["Attrazione Violenta"] = {
341751,
341752,
341759,
},
["Ghermitore di Anime Pendente"] = {
341753,
341754,
341756,
},
["Appiccicoso!"] = {
341757,
},
["[DNT] Cancel Ritual"] = {
341758,
},
["Sostanza Mutevole"] = {
341762,
341763,
},
["Segugio Oscuro Ricucito in Guerra"] = {
341766,
},
["Spuntone Tombale"] = {
341771,
},
["Messaggio Antico"] = {
341773,
},
["Mantonero Fortevento"] = {
341776,
},
["Ondata Incorporea"] = {
341780,
341783,
},
["Perforapiaga"] = {
341785,
341786,
},
["Portale da Thros"] = {
341789,
},
["Richiamo di Piagolino"] = {
341790,
},
["[DNT] Credit: Ritual Completed"] = {
341791,
},
["Aura Chiave"] = {
341794,
},
["Piagolino"] = {
341797,
},
["Marchio dell'Instabilità"] = {
341798,
341799,
},
["Pozza di Stigia"] = {
341803,
341809,
341812,
346818,
},
["Contemplazione Moderata"] = {
341804,
341824,
343290,
},
["Idolo Contorto"] = {
341805,
},
["Clessidra Contorta"] = {
341813,
341814,
},
["Egida delle Anime Perdute"] = {
341817,
341818,
},
["Apertura Gabbia dell'Anima"] = {
341819,
},
["Geist Putrido"] = {
341825,
},
["Dardo di Stigia"] = {
341828,
},
["Richiamo di Stigia"] = {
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
["Bastone del Primus"] = {
341836,
},
["Gloria del Bastione"] = {
341837,
341838,
},
["Illusione: Anima Trascendente"] = {
341842,
},
["Raccolta Semi"] = {
341845,
},
["Illusione: Anima Selvaggia"] = {
341849,
},
["Soffio d'Ombrogelo"] = {
341856,
341858,
},
["Spazzata Congelata"] = {
341871,
341872,
},
["Sputo Raggelato"] = {
341883,
},
["Conversazione Rabbiosa"] = {
341888,
},
["Fervore Empio"] = {
341902,
341910,
},
["Inchiostro Cinereo"] = {
341908,
},
["Pigmento Mucoso"] = {
341909,
},
["Segaossa Scheggiato"] = {
341911,
},
["Maschera del Dottore della Piaga"] = {
341912,
},
["Bombolo"] = {
341915,
341916,
341950,
},
["[DNT] Spear Override"] = {
341917,
},
["Armi d'Addestramento"] = {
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
["Morbo Avvizzente"] = {
341949,
},
["Le Mani Spettrali di Arcadne"] = {
341954,
341955,
},
["Rumore della Folla"] = {
341956,
},
["Pentimento Estorto"] = {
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
["Crescita Completata"] = {
341965,
},
["BUG - Large Aura Icons flag doesn't affect target frames"] = {
341967,
},
["Rubacuori"] = {
341968,
},
["Scarica Avvizzente"] = {
341969,
},
["Bulbo del Cortigiano della Notte"] = {
341971,
},
["Talismano della Scarica dell'Anima"] = {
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
["Rinforzi della Corona di Ghiaccio"] = {
341980,
},
["Sforzo Costante"] = {
341981,
},
["(DNT) Kindred Spirits"] = {
341982,
},
["Swearing Oath [DNT]"] = {
341984,
},
["Abito da Addestramento"] = {
341985,
},
["Martello del Forgialita"] = {
341987,
342042,
343068,
343410,
},
["Ascia Necrotica"] = {
341994,
},
["Pacco del Cortigiano della Notte"] = {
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
["Marchio del Banchetto di Arcadne"] = {
342008,
342024,
},
["[DNT] Perfect Kick"] = {
342009,
},
["Torrente di Pugnali"] = {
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
["Litogeno Leale"] = {
342021,
342165,
342171,
348444,
},
["Maschera Rituale di Arcadne"] = {
342023,
342025,
},
["Organo Rancido"] = {
342028,
342031,
},
["Cann-occhi-ale"] = {
342032,
342035,
},
["Vacanza Mattanza di Emeni"] = {
342033,
342087,
},
["Affondo Tormentoso"] = {
342038,
},
["Ripristino Ricordo"] = {
342040,
367716,
},
["Necropolis Overview Cutscene (DNT)"] = {
342041,
},
["Lama Rovinosa"] = {
342045,
342046,
342047,
342136,
342138,
},
["Ben Addestrato"] = {
342051,
},
["Carapace dei Giurafauce"] = {
342057,
365594,
},
["Dono del Vincolo dell'Anima"] = {
342059,
},
["Fare Arte"] = {
342062,
},
["[DNT] Blood Gain"] = {
342063,
},
["Take Pigment (DNT)"] = {
342064,
},
["Spore Rimbalzanti"] = {
342070,
342099,
342105,
},
["Ecolocalizzazione"] = {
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
["Nome Cancellato dalla Lista"] = {
342085,
},
["Chiazza di Neve"] = {
342086,
1236194,
1236412,
1236427,
},
["Richiamo del Membro del Branco"] = {
342100,
},
["Seguace: Molako"] = {
342101,
},
["Seguace: Ispiron"] = {
342102,
},
["Seguace: Hala"] = {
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
["Pietra del Peccato dei Venthyr"] = {
342122,
},
["[DNT] Kyrian Ready Omni"] = {
342123,
},
["Balzo Brutale"] = {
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
["Pioggia di Saggezza"] = {
342141,
342143,
342148,
342150,
},
["Mutevole"] = {
342146,
},
["Free Transmog [DNT]"] = {
342151,
},
["Esempio Guida"] = {
342156,
342181,
},
["Nucleo Colossale"] = {
342158,
},
["Kill Credit: Charge the Core"] = {
342161,
},
["Possesso del Nucleo"] = {
342169,
},
["[DNT] Carry Core"] = {
342170,
356063,
},
["Incarnazione del Costrutto"] = {
342174,
342179,
342183,
},
["Detonazione Puzzolente"] = {
342182,
342184,
342185,
342186,
},
["Inserimento Nucleo"] = {
342188,
},
["Dono dei Litogeni"] = {
342189,
},
["[DNT] Ping Colossus"] = {
342192,
},
["Pulsante"] = {
342193,
},
["Chiavi del Maestro dei Segugi"] = {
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
["Dissoluzione Infusa d'Anima"] = {
342203,
},
["[DNT] Balmedar Cast Directed"] = {
342206,
},
["[DNT] Fade from White"] = {
342208,
},
["Set Falir Tracking Quest"] = {
342211,
},
["Set Up Falir"] = {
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
["Porcheria di Gorm Super Appiccicosa"] = {
342216,
342224,
},
["Benvenuto del Principe Caduto"] = {
342217,
},
["Utilizzo strumento"] = {
342222,
342568,
},
["Rilassamento!"] = {
342223,
},
["Lancio IA"] = {
342225,
342343,
342567,
},
["Trigger Falir Quest"] = {
342226,
},
["TEST - Runecarving (DNT)"] = {
342230,
},
["Eco Arcana"] = {
342231,
342232,
464515,
1228220,
1293543,
},
["Sfida a Duello"] = {
342236,
464539,
465131,
465134,
1214484,
1214496,
1230946,
1230947,
1254103,
},
["Reclutamento per Addestramento"] = {
342237,
},
["Assalto di Ghiaccio"] = {
342240,
384357,
466467,
466469,
470194,
},
["Maestro del Tempo"] = {
342249,
},
["Massacro Malvagio"] = {
342253,
342254,
},
["Richiamo delle Forze dell'Ombra"] = {
342256,
342257,
342258,
342259,
342260,
},
["ReverseCast: Duel (JDA)"] = {
342263,
},
["Vene Ardenti"] = {
342266,
392454,
},
["[DNT] Kill Credit: Steward"] = {
342267,
},
["Fuga Senza Sosta"] = {
342270,
342309,
},
["Orgoglio del Re del Sole"] = {
342272,
342273,
},
["Gratitudine dei Liberati"] = {
342276,
},
["Lancio Nettare"] = {
342279,
},
["Animum Replicante"] = {
342282,
},
["Bramosia del Re del Sole"] = {
342283,
342307,
},
["Controllo Necrotico"] = {
342284,
342301,
},
["Estrazione Stigia"] = {
342285,
347666,
347667,
347669,
},
["Peccati e Sofferenza Inferiori"] = {
342287,
},
["Peccati e Sofferenza Superiori"] = {
342290,
},
["Cancel Phase Shift and Despawn [DNT]"] = {
342291,
},
["Fenditura della Fauce"] = {
342292,
},
["Impulso Ardente"] = {
342294,
},
["Piccolo Sbuffo di Nube"] = {
342296,
},
["Broker Curator Phase 1 Spell Rotator"] = {
342297,
},
["Meccanico Factotum"] = {
342298,
352323,
},
["Consegna Rete"] = {
342299,
},
["Consapevolezza Eterna"] = {
342314,
342315,
342316,
},
["Salto di Tachioni"] = {
342317,
348275,
348279,
361034,
363125,
366941,
},
["Lussuria del Re del Sole"] = {
342318,
},
["Lussuria"] = {
342319,
},
["Animum Leggermente Concentrato"] = {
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
["Cambio Accessorio"] = {
342329,
},
["Assorbimento Senzacuore"] = {
342331,
},
["Pelolustro Asceso"] = {
342335,
},
["Ricerca di Funghi"] = {
342337,
},
["Trappola di Tunnel Spaziotemporali"] = {
342338,
342339,
342340,
},
["Nausea da Tunnel Spaziotemporali"] = {
342341,
},
["Velenizia"] = {
342350,
},
["Canzone di Chelicera"] = {
342351,
342352,
342353,
},
["In alto nel Cielo"] = {
342361,
342369,
377920,
396737,
441514,
},
["Aumento di Velocità di Movimento dello Spirito in Fuga"] = {
342363,
342364,
},
["Wormhole A Lockout Aura"] = {
342367,
},
["Wormhole B Lockout Aura"] = {
342368,
},
["Concentrazione dei Silfi"] = {
342371,
},
["Tentacoli dei Silfi"] = {
342372,
342373,
},
["Tormenti Persistenti"] = {
342374,
},
["Meditazione Malvagia"] = {
342376,
},
["Broker Curator Phase 2 Spell Rotator"] = {
342379,
},
["Broker Curator Phase 3 Spell Rotator"] = {
342380,
},
["Semi dello Sterminio Mitici"] = {
342381,
},
["Infusione di Necropotenza"] = {
342382,
342384,
},
["Mythic Crystal of Phantasms Ping"] = {
342383,
},
["Mythic Root of Extinction Ping"] = {
342385,
},
["Spruzzo Poltiglioso"] = {
342386,
},
["Fede della Piaga Perduta della Baronessa"] = {
342387,
},
["Mythic Edge of Annihilation Ping"] = {
342388,
},
["Guida Veicolo 2"] = {
342389,
},
["Esplosione Anima di Maldo"] = {
342390,
},
["Fendente dell'Epurazione"] = {
342391,
},
["Urto di Sfida"] = {
342392,
342393,
},
["Polvere di Spiritelli"] = {
342397,
342398,
373573,
},
["Lanterna dei Silfi"] = {
342399,
},
["Volo Spaventoso"] = {
342400,
342401,
342403,
342407,
342408,
342545,
},
["Silfide Divino"] = {
342402,
},
["Ruggito Vittorioso"] = {
342404,
},
["Stato Vittorioso"] = {
342405,
},
["Funghi Spuntati dal Sogno"] = {
342409,
},
["Guanti del Tritamente"] = {
342411,
},
["Tormentone"] = {
342412,
},
["Stridamenti Incrinato"] = {
342413,
342414,
},
["Stratagemma di Talbadar"] = {
342415,
342416,
},
["Zaino d'Ingegneria"] = {
342418,
},
["Incatenateli!"] = {
342419,
342420,
346955,
},
["Istruzioni Operative"] = {
342421,
},
["Abomination - Visual - Prop - Operational Instructions"] = {
342422,
},
["Armatura del Danzalame"] = {
342423,
342426,
},
["Spruzzo di Vento Carico d'Animum"] = {
342427,
342428,
},
["Annullamento Animazione"] = {
342429,
360249,
360250,
376629,
},
["Abomination - Visual - Prop - Flower Crown"] = {
342431,
},
["Granulo del Sole Persistente"] = {
342432,
342433,
342434,
},
["Abbraccio del Sole"] = {
342435,
344412,
},
["Summon Soot (DNT)"] = {
342436,
},
["Birra Stracolma"] = {
342444,
},
["Carbonatazione Corrosiva"] = {
342445,
342446,
},
["Corona di Fiori"] = {
342447,
},
["Aureola della Purezza"] = {
342448,
},
["Brodo d'Ossa Non Filtrato"] = {
342453,
},
["Protettore a Teschio"] = {
342454,
},
["Lente Oculare Rossa"] = {
342455,
},
["Febbre Danzante"] = {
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
["Scossa dei Silfi"] = {
342458,
342459,
348631,
},
["[DNT] Steward Selfie"] = {
342460,
342461,
},
["Raffica di Giavellotti"] = {
342462,
342464,
},
["Uccello della Felicità"] = {
342468,
},
["Kael'thas RP Teleport to Arena"] = {
342469,
},
["Profusione d'Animum"] = {
342470,
342471,
},
["Kael'thas RP Teleport Away"] = {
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
["Attenuatore Stigio"] = {
342478,
},
["Abomination - Visual - Prop - Red Eye Lens"] = {
342479,
},
["Zaino delle Sei Leghe"] = {
342483,
},
["Attenuamento Stigio"] = {
342484,
342485,
349931,
350884,
},
["Stue il Maestro dei Piatti"] = {
342487,
342490,
},
["9.0 Carry Maldraxxus Platter"] = {
342491,
},
["Posizionamento Segnalatore d'Osservazione"] = {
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
["Giogo Psichico"] = {
342519,
},
["Rinfresco Empireo"] = {
342520,
342521,
342523,
},
["Tiri Calcolati"] = {
342522,
},
["Tiri Totalizzanti"] = {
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
["Potenziatore Neurale per Famigli"] = {
342540,
342541,
},
["Ghiandola Odorosa di Rattofauce"] = {
342546,
342547,
},
["Random Thing Happens (DNT)"] = {
342548,
},
["Sazio di Rattifauce"] = {
342549,
342556,
},
["[DNT] Corpse Pile Backup"] = {
342550,
},
["Cancel Shift Phase only [DNT]"] = {
342551,
},
["Dita Bruciate"] = {
342552,
},
["Emersione Bruco"] = {
342553,
},
["Abominio Abbandonato"] = {
342558,
},
["Colpo dall'alto"] = {
342570,
},
["Distorsione Stigia"] = {
342571,
347206,
347207,
},
["Summon Kobold Spirit (DNT)"] = {
342573,
344307,
344308,
},
["Pezzo di Terra"] = {
342574,
342576,
342577,
342578,
342588,
},
["Echo Bullrider Cosmetic Missile"] = {
342575,
},
["Copertura dello Scatto del Corno"] = {
342591,
},
["Evocazione: Runoscura"] = {
342592,
},
["Runoscura"] = {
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
["Bottino del Combattente Peccatore"] = {
342602,
345506,
345507,
345508,
345509,
},
["Bottino dello Sfidante Peccatore"] = {
342603,
345510,
345511,
345512,
345513,
},
["Bottino del Rivale Peccatore"] = {
342604,
345514,
345515,
345516,
345517,
},
["Bottino del Duellante Peccatore"] = {
342605,
},
["Bottino del Gladiatore Peccatore"] = {
342608,
},
["Immunità di Vigore di Maldraxxus"] = {
342610,
},
["Cancel Aura 342610"] = {
342611,
},
["Anima Salvata"] = {
342616,
},
["Assalto Abominevole"] = {
342618,
1238114,
},
["[DNT] LocReadySpellCast"] = {
342619,
},
["Scenario di Lancio \"Estrazione da Roccavento\""] = {
342623,
},
["Eliminazione di Kaal Parte 0 v2"] = {
342624,
342627,
},
["Bocciolo dei Drust"] = {
342625,
342628,
342646,
342649,
},
["Gormino Tetro"] = {
342631,
342633,
},
["Cucitura Malevola"] = {
342632,
342662,
},
["Catalizzatore Mutevole"] = {
342634,
},
["Vincitore del Duello"] = {
342635,
},
["Flag Stormwind Extraction Complete (DNT)"] = {
342636,
},
["Sella di Ferro"] = {
342638,
347220,
},
["Carico d'Animum"] = {
342647,
},
["Carico d'Animum Instabile"] = {
342648,
},
["Crafting Access [DNT]"] = {
342650,
},
["Infusione d'Animum Instabile"] = {
342655,
},
["Consumo Animum Instabile"] = {
342659,
},
["Potenziamento Estrattore"] = {
342661,
342663,
},
["Femore Misofobico"] = {
342664,
},
["Falenarden Ambrata"] = {
342666,
},
["Alasalda Vivace"] = {
342667,
},
["Cacciatore del Deserto"] = {
342668,
365050,
},
["Cervide Regale Tenue"] = {
342671,
365040,
},
["PH Progenitor Spider"] = {
342677,
},
["Vespide Svolazzatore"] = {
342678,
365046,
},
["Aurelide Stellafonda"] = {
342680,
},
["Eruzione di Foglie Taglienti"] = {
342681,
},
["Evocazione: Mangiatore"] = {
342682,
342683,
342684,
342687,
},
["PH Progenitor Wombat"] = {
342686,
},
["Mantenimento Aura Mangiatore"] = {
342688,
342711,
342713,
342714,
},
["[DNT] Maw Gauntlet Clean Up"] = {
342692,
},
["Cucciolo di Rattofauce"] = {
342693,
},
["Rigonfio d'Animum"] = {
342694,
},
["Mamma Rattofauce"] = {
342695,
},
["[DNT] Drop Shard"] = {
342696,
},
["Animum Instabile Rigonfio"] = {
342697,
},
["Infezione d'Animum Instabile"] = {
342698,
},
["Aggiunta Modificatore Chiave del Potere: Orgoglio"] = {
342699,
},
["Banchetto dell'Animum Instabile"] = {
342700,
},
["Tempesta Marcescente"] = {
342701,
342703,
342704,
342705,
342706,
},
["Carne Instabile"] = {
342710,
342717,
},
["Scarico d'Irapietra"] = {
342712,
342722,
},
["Play RTC: Centerpiece Upgrade"] = {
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
["Coercizione Stigia"] = {
342725,
},
["Evocazione: Corsiero della Sventura"] = {
342726,
},
["Cavalcatura Corsiero della Sventura"] = {
342727,
342756,
},
["Bum!"] = {
342729,
342764,
384377,
431263,
},
["Abbigliato in Modo Adeguato"] = {
342730,
},
["Banchetto Famelico"] = {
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
["Morte Apparente Permanente (Nessuna Animazione di Morte)"] = {
342734,
},
["Ricucitorium"] = {
342737,
},
["Cosmetic Slime Missile Volley"] = {
342738,
342739,
},
["Spazzata Vorace"] = {
342740,
343274,
},
["Zolramus"] = {
342743,
},
["Gelo Criogenico"] = {
342747,
342755,
},
["Nervi Congelati"] = {
342748,
},
["Cosmetic Slime Missile Volley Large"] = {
342749,
342750,
},
["Fardello Piangente"] = {
342752,
},
["Nebbia Vischiosa"] = {
342757,
342758,
},
["Pergamena delle Bolle"] = {
342760,
},
["Bubble Easter Egg (DNT)"] = {
342763,
},
["Phantasma Demon Cosmetic (DNT)"] = {
342766,
},
["Ispezione Estorsore Giurafauce"] = {
342769,
},
["Semi dell'Estirpazione"] = {
342770,
342776,
342777,
},
["Manto di Xennir"] = {
342773,
},
["Vigore degli Indegni"] = {
342778,
342784,
342790,
},
["Sogni Cristallizzati"] = {
342779,
342783,
},
["Tributo del Margravio Krexus"] = {
342785,
342786,
},
["Semebrado di Contrabbando"] = {
342789,
},
["Miniatura delle Terretetre: Gran Maestro Vole"] = {
342791,
},
["Base della Miniatura: Gran Maestro Vole"] = {
342792,
},
["Scialle Mormorante"] = {
342793,
342796,
},
["[DNT] Returned"] = {
342798,
343569,
343577,
},
["Chiave Contorta"] = {
342799,
342801,
},
["Miglior Amico del Costrutto"] = {
342803,
342811,
342825,
},
["Matrice di Possibilità"] = {
342815,
},
["Maschera dell'Inaridimento"] = {
342818,
342819,
},
["Credit - Grandmaster Vole Convinced [DNT]"] = {
342827,
},
["Completamento Modalità Difficile"] = {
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
["Zaino del Collezionista Kash"] = {
342841,
},
["Zaino della Caduta Sicura"] = {
342842,
},
["Gatto Appiccicoso"] = {
342845,
},
["Farfalle"] = {
342846,
},
["Ritmo di Revendreth"] = {
342847,
},
["Zaino di Piaga"] = {
342850,
},
["Cappello del Prestigiatore"] = {
342851,
},
["Sfogo di Potenza"] = {
342854,
},
["Eco dello Stridio"] = {
342862,
},
["Stridio Echeggiante"] = {
342863,
342864,
342865,
342866,
},
["Scudo di Stasi"] = {
342874,
},
["Venti di Saggezza"] = {
342878,
342880,
},
["Pozione del Passaggio Agevole"] = {
342887,
},
["Passaggio Agevole"] = {
342890,
},
["Carica Esplosione"] = {
342892,
},
["Sguardo Inquietante"] = {
342893,
},
["Sfidante Asceso"] = {
342894,
},
["Monocolo da Intellettuale"] = {
342895,
},
["Leccata Velenosa"] = {
342896,
388747,
},
["Arma di Riserva"] = {
342899,
},
["Infusione di Potere Illimitato"] = {
342901,
},
["Pollice in Su"] = {
342902,
},
["Muco Vomitato"] = {
342906,
342907,
},
["9.0 - Shadowlands - Volo: Bastione"] = {
342908,
},
["Detonazione Colossale"] = {
342911,
},
["Richiamo Guardia dell'Artiglio"] = {
342912,
},
["[DNT] Ping Khaliiq to do RP"] = {
342913,
},
["Ping Shandris"] = {
342917,
342918,
},
["Taglio di Gelo"] = {
342922,
},
["Lama Putrescente"] = {
342925,
},
["[DNT] Summon Nelves"] = {
342927,
342944,
},
["Legendary Crafting - Finished - Cancel Auras"] = {
342930,
},
["Stato Caccia: Preda"] = {
342940,
},
["Stato Caccia: Predatore"] = {
342942,
},
["DK Mount react Cooldown [DNT]"] = {
342943,
},
["[DNT] Summon Elves"] = {
342946,
342951,
},
["Presenza Proiettata"] = {
342950,
},
["Riporto!"] = {
342955,
},
["Vehicle Teleport [DNT]"] = {
342956,
},
["Controllo Stato Ricompensa Caccia"] = {
342959,
342960,
},
["Slancio del Cane"] = {
342963,
342965,
},
["Barriera d'Osseina"] = {
342980,
},
["Fili di Purezza"] = {
342981,
342983,
342993,
342996,
},
["Risposta Sbagliata"] = {
342982,
345057,
1287951,
},
["Effige dei Venti Tempestosi"] = {
342985,
},
["Rimprovero del Guardiano"] = {
342987,
},
["Whisper [DNT]"] = {
342994,
},
["Spazzata Cieca"] = {
343005,
},
["Visitatore Indesiderato"] = {
343007,
343008,
},
["Norgannon's Sagacity - Move While Casting Aura (DNT)"] = {
343012,
},
["Ricompense di Caccia"] = {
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
["Vilscatto Migliorato"] = {
343017,
},
["Discesa Letale"] = {
343020,
343021,
},
["Luce Lunare"] = {
343028,
},
["Second Sky Battle RTC"] = {
343030,
},
["Teletrasporto Supremo"] = {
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
["Arcana Scatenata"] = {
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
["Guscio Magico"] = {
343046,
},
["Cleanup Aura"] = {
343049,
},
["Set Ohm Tracking Quest"] = {
343051,
},
["Impostazioni Ohm"] = {
343052,
},
["Scavacadaveri"] = {
343053,
},
["Raggio Scavacadaveri"] = {
343054,
},
["Assalto Incisivo"] = {
343055,
},
["Cannone Purificante"] = {
343056,
354667,
},
["Maestro Frangifede"] = {
343061,
},
["Carica Divina"] = {
343064,
343065,
343071,
343079,
},
["Dardo Vitale"] = {
343069,
},
["Show UI Widget [DNT]"] = {
343073,
348828,
348829,
348980,
350717,
},
["Cadavere Sotterrato"] = {
343074,
343075,
},
["Spuntone Indurito"] = {
343078,
343080,
343081,
},
["Lacerazione dell'Eletto"] = {
343083,
},
["Shuriken Rimbalzante"] = {
343085,
343086,
},
["Lacrime di Dolore"] = {
343091,
343092,
343093,
343094,
396008,
396009,
396010,
},
["Soffio dello Stige"] = {
343098,
},
["Marchio dell'Artigiano I"] = {
343099,
343184,
343195,
343204,
343679,
343684,
343691,
343697,
},
["Marchio dell'Artigiano II"] = {
343100,
343185,
343193,
343202,
343678,
343683,
343689,
343696,
},
["Marchio dell'Artigiano III"] = {
343102,
343186,
343192,
343201,
343677,
343695,
},
["Marchio dell'Artigiano dell'Isola Incatenata"] = {
343103,
343188,
343189,
343200,
343676,
343694,
},
["Eco nell'Oscurità"] = {
343106,
},
["Anello del Vespro"] = {
343107,
},
["Vittoria Maggiore"] = {
343108,
},
["Vittoria Minore"] = {
343109,
},
["Esplosione Torcia"] = {
343112,
},
["Redenzione per il Redentore"] = {
343114,
343116,
345633,
},
["Sigillo del Crociato"] = {
343115,
385723,
385728,
416770,
416771,
},
["Giudizio della Rettitudine"] = {
343117,
},
["Canto Funebre Luttuoso"] = {
343119,
},
["Atticus"] = {
343123,
},
["Cassa Gigante di Tesori Epici"] = {
343124,
},
["Baluardo d'Anima Peccaminosa"] = {
343126,
343135,
},
["Tormento delle Anime"] = {
343129,
343130,
},
["Ritorno in Superficie"] = {
343133,
},
["Ascia Oscura"] = {
343138,
},
["Mistura del Calore Morto"] = {
343148,
},
["Urto Sprezzante"] = {
343149,
},
["[DNT] Generic Kyrian Vision Shader"] = {
343156,
},
["The Highlord's Vision Conversation"] = {
343157,
},
["Runa dell'Anima Gelida"] = {
343158,
343166,
343172,
},
["Vertebruco"] = {
343161,
},
["Pietra Eruttiva"] = {
343162,
343164,
343319,
},
["Vertebrucato"] = {
343163,
},
["Send Event - Food Vendor Greeting"] = {
343167,
},
["Teletrasporto: Base"] = {
343168,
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
["Esplosione Gelida Migliorata"] = {
343183,
},
["Forza del Fuoco"] = {
343191,
},
["Rovina Squillante"] = {
343203,
},
["Assalto del Caos Migliorato"] = {
343206,
},
["Fendente Concentrato"] = {
343207,
},
["Contendente Disonorato"] = {
343210,
},
["Proiezione d'Addestramento"] = {
343213,
343218,
},
["Schegge di Osso Fratturato"] = {
343220,
},
["Ossa Vuote"] = {
343221,
},
["Chiamata del Re del Sole"] = {
343222,
},
["Colpo Stigio"] = {
343224,
343613,
},
["Totem dell'Elementale del Fuoco"] = {
343226,
},
["Corsa Silenziosa"] = {
343227,
343234,
346704,
},
["Trasporto Blu"] = {
343229,
343254,
345938,
},
["Sacca d'Ossa a Molla"] = {
343231,
},
["Artigliata Migliorata"] = {
343232,
},
["Addestramento al Combattimento"] = {
343235,
},
["Residuo Stigio"] = {
343236,
343623,
},
["Piaghe di Veleno Ribollenti"] = {
343237,
},
["Infiammazione Esplosiva"] = {
343239,
},
["Berserk: Devastazione"] = {
343240,
},
["Medicina della Selva"] = {
343242,
384784,
},
["Proiezione Benevola"] = {
343243,
},
["Proiettili Perturbanti"] = {
343244,
459976,
},
["Iniettori di Veleno di Riserva"] = {
343245,
},
["Fuga dalla Realtà"] = {
343249,
343250,
343539,
343543,
394110,
394112,
},
["Scatto Avvelenato"] = {
343251,
},
["Fionda del Massacro"] = {
343255,
343256,
},
["Capitolo Finale"] = {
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
["Spoglie del Peccato"] = {
343270,
},
["Abomination - Visual - Prop - Six-League pack"] = {
343275,
},
["Abomination - Visual - Prop - Plague Pack"] = {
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
["Abomination - Visual - Prop - Magician's Hat"] = {
343284,
},
["Abomination - Visual - Prop - Halo of Purity"] = {
343285,
},
["Tavolino da Tè"] = {
343286,
},
["Divoramento Rattofauce"] = {
343297,
},
["Stato Anima Volante"] = {
343300,
},
["Meandering Story [DNT]"] = {
343301,
343310,
},
["Ali di Granito"] = {
343302,
},
["Lanterna Insanguinata"] = {
343303,
344124,
344126,
345307,
},
["Dettatura Lettera"] = {
343305,
},
["Light Reading [DNT]"] = {
343307,
351175,
},
["Scudo Sanguigno"] = {
343309,
},
["Frantumazione Sanguigna"] = {
343313,
},
["Pietra Risvegliata"] = {
343314,
343315,
345308,
345309,
345310,
345311,
},
["Maledizione di Hargitas"] = {
343316,
343317,
343318,
},
["Maledizione di Caramain"] = {
343320,
343321,
},
["Maledizione di Moldovaak"] = {
343322,
343323,
343324,
},
["Maledizione di Sindrel"] = {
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
["Io Affamato!"] = {
343356,
},
["Spinta Gassosa"] = {
343357,
343358,
},
["Fumi Gassosi"] = {
343359,
},
["Assalti Putridi"] = {
343360,
343362,
},
["Set Lia Tracking Quest"] = {
343361,
},
["Impostazioni Lia"] = {
343363,
},
["Orrori Famelici"] = {
343365,
343367,
343368,
344761,
344762,
344764,
},
["Congedo Dragatore"] = {
343373,
348799,
},
["Presenza del Re"] = {
343376,
},
["Sferzate Spinose"] = {
343377,
},
["Cronometro Calibrato in Modo Preciso"] = {
343378,
},
["Dolore Prolungato"] = {
343379,
},
["Fiala di Veleno Assetata"] = {
343380,
},
["Borsa di Fiale Organizzate"] = {
343381,
},
["Armamenti Intrecciati d'Ombra"] = {
343382,
343383,
},
["Gabbia dell'Animum Traboccante"] = {
343385,
343387,
343388,
},
["Calzari Silenti"] = {
343389,
343390,
343391,
},
["Scie di Copertura Scintillanti"] = {
343392,
343439,
},
["Squarcio d'Animum"] = {
343393,
343397,
},
["Cuore di un Gargoyle"] = {
343399,
343401,
},
["Cucito di Pietra"] = {
343400,
},
["Set da Tè di Peccavyr"] = {
343403,
},
["Lavoro Indefesso"] = {
343404,
343405,
347523,
},
["Piastre dell'Armatura Canina"] = {
343406,
343407,
},
["Rapidità del Corriere"] = {
343408,
343409,
},
["Tagli Penitenti"] = {
343412,
343413,
343414,
343437,
343438,
},
["Energico!"] = {
343440,
},
["Seme Debolmente Luminoso"] = {
343441,
},
["Scialle Drappeggiato di Prismi"] = {
343442,
343444,
},
["Invulnerabile!"] = {
343443,
},
["Veloce!"] = {
343445,
},
["Mistura di Argentovivo"] = {
343446,
},
["Beneficio!"] = {
343447,
},
["GROSSO!"] = {
343448,
},
["Bende Potenziali Fluenti"] = {
343449,
347525,
},
["Torpore del Terrore Condiviso"] = {
343450,
343779,
},
["Metronomo Smorzato"] = {
343452,
343782,
},
["Lancio Seme Debolmente Luminoso"] = {
343453,
343457,
},
["Armi Incatenate Celestiali"] = {
343454,
},
["Cancel Toss a Faintly Glowing Seed Overlay [DNT]"] = {
343455,
},
["Spezzanocche Taglienti"] = {
343456,
},
["Calzari dei Silfi"] = {
343458,
},
["Fade Unconscious (DNT)"] = {
343459,
},
["Toss a Faintly Glowing Seed Area Trigger  [DNT]"] = {
343460,
},
["Scaglie dell'Ordine"] = {
343461,
343825,
},
["Urti Sbilancianti"] = {
343468,
},
["Teleport to Recovery Chamber (DNT)"] = {
343469,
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
["Richiamo di Cromie"] = {
343485,
343486,
},
["Ombra Maligna"] = {
343488,
343491,
},
["[DNT] What We Ride In the Shadows"] = {
343490,
},
["Jailer Take Memories - Runecarver RTC (DNT)"] = {
343492,
},
["Proiezione Difensiva"] = {
343500,
},
["Manette Incorporee"] = {
343501,
},
["[DNT] Area Trigger Stun"] = {
343507,
},
["Shadowlands - Sound Squisher"] = {
343510,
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
["Aquilon Temprato dalla Battaglia"] = {
343550,
},
["Perfidia Totale"] = {
343553,
},
["Acqua Santa Imbottigliata con Cura"] = {
343562,
},
["Affermati"] = {
343563,
},
["Recupero Acqua Limpida"] = {
343579,
},
["Risonanza Rigenerante"] = {
343580,
},
["Teletrasporto: Fuori dalla Necropoli"] = {
343585,
},
["[DNT] Quaking Shockwave"] = {
343588,
},
["[DNT] Test of Faith Slowfall"] = {
343590,
},
["Evocazione: Airone Sottomesso"] = {
343595,
},
["Scarica Stigia"] = {
343604,
343605,
1302487,
1302489,
},
["[DNT] Showing Lich Assault"] = {
343608,
},
["Runa Crudele"] = {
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
["Lamento Stigio"] = {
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
["Recupero di Stoffe di Shadowlands"] = {
343634,
},
["Predica Crudele"] = {
343636,
},
["Evocazione di Valis: Missile"] = {
343637,
},
["Arrivo Crudele"] = {
343638,
},
["Cosmetic - Rope (Chest-> LeftHand, Demon Creator)"] = {
343645,
},
["Solstizio"] = {
343647,
343648,
},
["[DNT] Racial Callouts"] = {
343649,
},
["[DNT] Ping Clones to Despawn/Update Phase"] = {
343653,
},
["Armonia Celestiale"] = {
343655,
1242405,
},
["[DNT] Trigger Despawn/Update with Delay [6s]"] = {
343658,
},
["Marchio dell'Artigiano Novizio"] = {
343659,
343660,
343661,
343662,
343675,
343680,
343686,
343693,
},
["Fendente di Catena"] = {
343664,
},
["[DNT] Lantern Impact Effects"] = {
343665,
},
["Sollevamento Stendardo"] = {
343666,
344444,
},
["Frenesia del Conquistatore"] = {
343672,
},
["Maestria: Tessitura dell'Ombra"] = {
343690,
},
["[DNT] Pelagos Ascendant Spell VFX"] = {
343699,
},
["Aggiunta Modificatore Chiave del Potere: Tempesta"] = {
343700,
},
["Aggiunta Modificatore Chiave del Potere: Malvagità"] = {
343701,
},
["Aggiunta Modificatore Chiave del Potere: Ispirazione"] = {
343702,
},
["Reset Phase"] = {
343703,
355905,
},
["Ping Heron Delivery (DNT)"] = {
343704,
},
["Lamento dell'Alfiere"] = {
343705,
},
["Pena Insopportabile"] = {
343706,
343709,
343710,
},
["Sintonizzazione Anime"] = {
343707,
},
["Carry Ingredients (DNT)"] = {
343715,
},
["Dardo Miserabile"] = {
343716,
},
["[DNT] Kill Credit: Words have Power"] = {
343717,
},
["Tesoro di Testaroccia"] = {
343719,
},
["Araldo dell'Umiltà"] = {
343720,
},
["Regolamento di Conti Finale"] = {
343721,
343723,
},
["Lezione Appresa"] = {
343728,
},
["Riflesso Interiore"] = {
343729,
},
["Respiro Calmante"] = {
343737,
},
["Tracciamento Forniture di Cucina"] = {
343740,
},
["Birra Purificatrice Migliorata"] = {
343743,
},
["Banana a Sorpresa"] = {
343745,
},
["[DNT] Passenger Leaving Mikanikos Involuntary"] = {
343746,
},
["[DNT] Passenger Leaving Mikanikos Voluntary"] = {
343747,
},
["Sfiato di Soppressione"] = {
343748,
347066,
347093,
},
["Chef a Tuttotondo"] = {
343756,
},
["Disfatta Improvvisa"] = {
343769,
423136,
429844,
},
["[DNT] Credit: Tormented Amalgamation"] = {
343771,
343772,
},
["Invito: Chufa"] = {
343780,
},
["Invito: Gran Maestro Vole"] = {
343781,
},
["Pietra Eternamente Ruzzolante"] = {
343788,
343789,
348722,
},
["Nuvola di Piume"] = {
343790,
343791,
343792,
},
["Vento in Bottiglia"] = {
343793,
343794,
},
["Polsiere del Maestro Zen"] = {
343795,
343796,
},
["Theater of Pain - Portal Switch Cosmetics"] = {
343798,
},
["Lich Boss Shortcut [DNT]"] = {
343799,
},
["Anima della Vita Concentrata"] = {
343816,
},
["Talismano dell'Inverno Eterno"] = {
343817,
},
["Lazo Celestiale"] = {
343822,
343823,
343824,
},
["Gelatina Puzzolente"] = {
343827,
},
["Lama Pesante"] = {
343828,
},
["Presa Dominante"] = {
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
["Completamento Missione Mondiale - Alchimia di Selvarden"] = {
343837,
},
["[DNT] Passenger Leaving Bron Involuntary"] = {
343838,
},
["Miscela"] = {
343839,
},
["Completamento Missione Mondiale - Alchimia del Bastione"] = {
343841,
},
["Completamento Missione Mondiale - Alchimia di Maldraxxus"] = {
343843,
},
["Completamento Missione Mondiale - Alchimia di Revendreth"] = {
343844,
},
["Completamento Missione Mondiale - Forgiatura del Bastione"] = {
343845,
},
["Completamento Missione Mondiale - Forgiatura di Maldraxxus"] = {
343846,
},
["Completamento Missione Mondiale - Forgiatura di Revendreth"] = {
343847,
},
["Completamento Missione Mondiale - Forgiatura di Selvarden"] = {
343848,
},
["Completamento Missione Mondiale - Cucina di Revendreth"] = {
343849,
},
["Completamento Missione Mondiale - Cucina del Bastione"] = {
343850,
},
["Completamento Missione Mondiale - Cucina di Maldraxxus"] = {
343851,
},
["Completamento Missione Mondiale - Cucina di Selvarden"] = {
343852,
},
["Completamento Missione Mondiale - Incantamento del Bastione"] = {
343853,
},
["Completamento Missione Mondiale - Incantamento di Maldraxxus"] = {
343854,
},
["Completamento Missione Mondiale - Incantamento di Revendreth"] = {
343855,
},
["Completamento Missione Mondiale - Incantamento di Selvarden"] = {
343856,
},
["Completamento Missione Mondiale - Ingegneria di Selvarden"] = {
343857,
},
["Completamento Missione Mondiale - Ingegneria del Bastione"] = {
343858,
},
["Completamento Missione Mondiale - Ingegneria di Maldraxxus"] = {
343859,
},
["Completamento Missione Mondiale - Ingegneria di Revendreth"] = {
343860,
},
["Completamento Missione Mondiale - Runografia di Revendreth"] = {
343861,
},
["Completamento Missione Mondiale - Runografia di Maldraxxus"] = {
343862,
},
["Completamento Missione Mondiale - Runografia del Bastione"] = {
343863,
},
["Completamento Missione Mondiale - Runografia di Selvarden"] = {
343864,
},
["Completamento Missione Mondiale - Oreficeria di Revendreth"] = {
343866,
},
["Completamento Missione Mondiale - Oreficeria di Maldraxxus"] = {
343867,
},
["Completamento Missione Mondiale - Oreficeria del Bastione"] = {
343869,
},
["Completamento Missione Mondiale - Oreficeria di Selvarden"] = {
343870,
},
["Completamento Missione Mondiale - Conciatura di Revendreth"] = {
343871,
},
["Completamento Missione Mondiale - Conciatura di Maldraxxus"] = {
343872,
},
["Completamento Missione Mondiale - Conciatura del Bastione"] = {
343873,
},
["Completamento Missione Mondiale - Conciatura di Selvarden"] = {
343874,
},
["Completamento Missione Mondiale - Sartoria di Revendreth"] = {
343875,
},
["Completamento Missione Mondiale - Sartoria di Maldraxxus"] = {
343876,
},
["Completamento Missione Mondiale - Sartoria del Bastione"] = {
343877,
},
["Completamento Missione Mondiale - Sartoria di Selvarden"] = {
343878,
},
["Mordretha Spawn RP Conversation"] = {
343880,
},
["Squarcio Seghettato"] = {
343881,
},
["RotS - Test Copy (DNT)"] = {
343886,
},
["Contaminazione d'Anima"] = {
343895,
},
["[DNT] Kill Credit: Destroy Scroll"] = {
343897,
},
["Effige della Contaminazione d'Anima"] = {
343898,
},
["Time Skip Prompt (DNT)"] = {
343925,
},
["[DNT] Event: \"Though the Shattered Sky\" Started"] = {
343944,
},
["9.0 Maldraxxus - Build Abom - Accessories - Head Visuals (summoned)"] = {
343955,
},
["Vincolo della Pietra del Peccato"] = {
343960,
344354,
344355,
344356,
},
["[DNT] Bookkeeper Mnemis Spawn"] = {
343961,
},
["Vincolo della Val'kyr"] = {
343963,
345928,
345929,
345930,
},
["Effetti di Morte"] = {
343969,
343970,
343993,
},
["[DNT] Acolyte Spawn"] = {
343974,
},
["Congelato sul Posto"] = {
343980,
1265778,
},
["Spiritforged Aegis"] = {
343984,
},
["Riempimento Barra di Spinta"] = {
343991,
344085,
344105,
344187,
},
["[DNT] Bloodgorge"] = {
343994,
},
["Trivellacarne"] = {
344003,
344004,
346305,
},
["Apprendimento Nodo Trasporto: Requie dell'Eroe"] = {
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
["Razzo di Cortesia"] = {
344032,
},
["Razzo di Cortesia di Granstrippo"] = {
344034,
},
["Treasure"] = {
344042,
344043,
344044,
344045,
344046,
344047,
344048,
344049,
},
["Armatura da Battaglia dei Prescelti"] = {
344051,
},
["Legame Crescente"] = {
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
["Attivatore Cordoglio alla Deriva"] = {
344055,
},
["[DNT] Ping Andira"] = {
344058,
},
["Punta Ingorda"] = {
344063,
344153,
344154,
344155,
344158,
},
["[DNT] Refuge of Revendreth"] = {
344071,
},
["Rune Instabili"] = {
344075,
},
["Cappello di Dundae"] = {
344095,
},
["Portacandela Adorabile"] = {
344096,
},
["Pidocchio Addestrato"] = {
344097,
},
["Cappello Uovo"] = {
344101,
},
["Ombrellone Festivo"] = {
344107,
},
["Equipaggiamento da Pesca"] = {
344108,
},
["9.0 Maldraxxus - Build Abom - Accessories - Misc Visuals - Operational Instructions (summoned)"] = {
344115,
},
["Retroazione Sinaptica"] = {
344117,
344118,
},
["Clear Chromie Time (DNT)"] = {
344122,
},
["Cancel Polymorph (DNT)"] = {
344123,
},
["Lamalesta Potente"] = {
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
["Contenitore della Poltiglia Contagiosa"] = {
344147,
},
["Formula Purificatrice"] = {
344148,
344149,
344150,
},
["Volo: Calcis"] = {
344160,
},
["Volo: Zovaal"] = {
344161,
350396,
},
["Countdown"] = {
344162,
344163,
344164,
468946,
468947,
468948,
468951,
468953,
},
["Volo: Crogiolo"] = {
344165,
},
["Piedistallo del Passavarchi"] = {
344169,
},
["Sfinimento da Fenditura"] = {
344171,
},
["Portabene Contraffatto"] = {
344177,
},
["Check Attackers (DNT)"] = {
344178,
344183,
},
["Check Death  (DNT)"] = {
344180,
},
["Onore e Conquista"] = {
344182,
},
["Livello 60"] = {
344202,
},
["Tonfo Globulare"] = {
344203,
},
["Falena Curativa"] = {
344205,
},
["Infusione Tisica"] = {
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
["Segugio da Guerra Vincolato dalla Battaglia"] = {
344228,
},
["Monile del Passato Sanguigno"] = {
344231,
344232,
},
["Specchio Vincolato dal Mana"] = {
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
["Ysera: Dragon to Elf [DNT]"] = {
344302,
},
["[DNT] Cancel Conversation: Purity Complete"] = {
344306,
},
["Ombre Bieche"] = {
344313,
344315,
344830,
345556,
345557,
345558,
},
["Pozione della Velocità dello Psicopompo"] = {
344314,
344316,
},
["Rappresaglia Bieca"] = {
344317,
344318,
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
["Glifo - Camaleonte Celere"] = {
344335,
344336,
},
["Camaleonte Celere"] = {
344337,
},
["Glifo - Camaleonte Acquatico"] = {
344338,
344340,
},
["Camaleonte Acquatico"] = {
344339,
},
["Glifo - Camaleonte Volante"] = {
344341,
344342,
},
["Camaleonte Volante"] = {
344343,
},
["Sentinella Testarda"] = {
344345,
347673,
},
["Piume Oliate"] = {
344350,
},
["Impulso Spirituale"] = {
344351,
},
["Polvere della Serenità"] = {
344353,
},
["Malizia Innaturale"] = {
344358,
389811,
},
["Arti Antiche"] = {
344359,
1268932,
1268936,
1268939,
1269163,
1269579,
1269584,
1269592,
},
["Risolutezza del Liberatore"] = {
344395,
},
["Anima Visual Test"] = {
344396,
},
["[DNT] Undeath's Mark"] = {
344398,
},
["Consegna Parasole"] = {
344406,
352284,
},
["Segugio d'Ombra Imbrigliato"] = {
344410,
},
["Richiamo del Tormentato"] = {
344411,
346484,
346485,
},
["Sala dell'Arbiter"] = {
344420,
351743,
},
["Cenere Sedimentata"] = {
344428,
},
["Lancio Cenere"] = {
344430,
},
["Tormento della Gorgone"] = {
344431,
},
["Al Servizio"] = {
344432,
},
["Impatto di Cenere"] = {
344433,
},
["Tormento Lamentoso"] = {
344435,
},
["Tormento del Flagello del Ricordo"] = {
344436,
},
["[DNT] Fixate Warning"] = {
344445,
},
["[DNT] Flight Hygiene"] = {
344446,
},
["Scoria d'Anima"] = {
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
["Tessitura d'Ombre"] = {
344471,
},
["Potenza Grezza"] = {
344472,
346380,
},
["Player Is Near Forge of Bonds [DNT]"] = {
344476,
},
["[DNT] Cosmetic Face Dest"] = {
344480,
},
["Dissoluzione Visione"] = {
344490,
},
["Eruzione Riverberante"] = {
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
["Cuore di Ricambio"] = {
344508,
},
["Cervello di Ricambio"] = {
344509,
},
["Occhio di Ricambio"] = {
344511,
},
["Piede di Ricambio"] = {
344512,
},
["Stomaco di Ricambio"] = {
344513,
},
["Client Side Trail"] = {
344517,
},
["Set: Piastre da Guerra dell'Inverno"] = {
344518,
},
["Set: Completo dell'Inverno"] = {
344519,
},
["Set: Divisa dell'Inverno"] = {
344520,
},
["Set: Vessillo dell'Inverno"] = {
344521,
},
["Set: Piastre da Guerra del Conservatore"] = {
344522,
},
["Set: Completo del Conservatore"] = {
344523,
},
["Set: Divisa del Conservatore"] = {
344524,
},
["Set: Vessillo del Conservatore"] = {
344525,
},
["Arsenale: Armi dell'Inverno"] = {
344526,
},
["Editto degli Eterni"] = {
344530,
344532,
344536,
344537,
},
["Poliedro Metamorfico"] = {
344531,
},
["Olfatto Sopraffino"] = {
344533,
},
["Galateo dei Venthyr"] = {
344551,
},
["Protocolli dei Maldraxxi"] = {
344555,
},
["Galateo di Selvarden"] = {
344556,
},
["Galateo del Bastione"] = {
344557,
},
["Tintura di Fango Nera"] = {
344558,
},
["Tintura di Fango Blu"] = {
344559,
345904,
},
["Tintura di Fango Verde"] = {
344560,
},
["Tintura di Fango Ribollente"] = {
344561,
},
["Camaglio di Cuoio del Dragatore"] = {
344562,
},
["Acconciatura a Spuntoni"] = {
344563,
},
["Acconciatura Fluente"] = {
344564,
},
["Acconciatura Classica"] = {
344565,
},
["Farsetto a Maniche Lunghe"] = {
344568,
},
["Farsetto a Maniche Corte"] = {
344569,
},
["Chirorrore Giovane"] = {
344570,
},
["Pony Calcapeccati"] = {
344571,
},
["Necromanta Bulbosa"] = {
344574,
},
["Necromanta Pestilenziale"] = {
344575,
},
["Necromanta Infestata"] = {
344576,
},
["Segugio d'Ombra Vincolato"] = {
344577,
},
["Orrore dei Cunicoli"] = {
344578,
},
["Riflesso Profondo"] = {
344580,
},
["Frammenti di Ricordo Sbiaditi"] = {
344581,
344582,
344583,
},
["Insegnamenti Laceri"] = {
344588,
},
["Fuori dai Confini (Avvertimento)"] = {
344601,
344652,
428935,
449230,
},
["Effetto del Portale: Oribos"] = {
344603,
359475,
},
["Creazione Scena"] = {
344604,
344826,
344940,
},
["Strattone della Catena delle Segrete"] = {
344607,
},
["Apprendimento Nodo Trasporto"] = {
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
["Carriola da Corsa"] = {
344646,
},
["Inizio Corsa"] = {
344647,
392559,
393343,
},
["Esplosione di Gelo del Lich"] = {
344650,
},
["Addestratore della Morte della Fauce"] = {
344654,
},
["Vulnerabilità Riverberante"] = {
344655,
},
["[DNT] Periodic PVP Trigger"] = {
344656,
},
["Fenditura di Fiammata d'Ombra"] = {
344658,
344748,
},
["Divoratore Vorace"] = {
344659,
},
["Turalyon Throne Sit"] = {
344660,
},
["Tonico della Disfatta"] = {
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
["Legionario di Pietra"] = {
344686,
},
["Maleficio Pestilenziale"] = {
344713,
},
["Brivido Tombale"] = {
344715,
},
["Protezioni del Serpente"] = {
344720,
},
["Annichilimento Echeggiante"] = {
344721,
},
["Ricettacolo del Fuoco del Terrore"] = {
344732,
349857,
},
["Protezione dalla Pestilenza"] = {
344741,
},
["Azioni su Azeroth: Aura di Completamento Missione del Guardiano Alonsus"] = {
344749,
},
["Draghetto Fatuo Toccato dalla Luna"] = {
344755,
},
["Vincolo dell'Anima: Pelagos"] = {
344756,
345645,
},
["Vincolo dell'Anima: Kleia"] = {
344757,
345646,
},
["Vincolo dell'Anima: Mikanikos"] = {
344758,
345648,
},
["Abilità Distintiva dei Kyrian + Abilità di Classe"] = {
344763,
},
["Testa di Zucca"] = {
344765,
1258787,
},
["Teschio Fungino"] = {
344766,
},
["Corona dell'Immeritevole"] = {
344770,
},
["Force Target's Party to Cancel Conversation (Points 0) [DNT]"] = {
344779,
},
["Fornitura Animum del Bacino"] = {
344780,
},
["Arbiter di Cattivo Gusto"] = {
344785,
},
["Contrizione per Volgarità"] = {
344786,
344787,
344788,
344789,
344790,
},
["Acquisizione della Pietra del Peccato"] = {
344791,
},
["Penna dell'Archivista"] = {
344792,
},
["Esternalizzazione Pietra del Peccato"] = {
344793,
},
["Elmo del Dominato"] = {
344795,
},
["Funghi sulla Schiena"] = {
344796,
},
["Zaino Gravitazionale Sottoalimentato"] = {
344797,
},
["Fiorellini da Spalla"] = {
344798,
},
["[DNT] Jump Dest"] = {
344799,
},
["Backdraft"] = {
344801,
},
["Astuzia Angelica"] = {
344802,
},
["Azzeramento Storia della Congrega per Personaggi Secondari"] = {
344804,
},
[" Azzeramento Totale Storia della Congrega"] = {
344805,
},
["Azzeramento Cambio Congrega per Personaggi Secondari"] = {
344807,
},
["Silfi della Notte - Azzeramento Cambio Congrega per Personaggi Secondari"] = {
344808,
},
["Kyrian - Azzeramento Cambio Congrega per Personaggi Secondari"] = {
344809,
},
["Venthyr - Azzeramento Cambio Congrega per Personaggi Secondari"] = {
344810,
},
["Necrosignori - Azzeramento Cambio Congrega per Personaggi Secondari"] = {
344811,
},
["Silfi della Notte - Azzeramento Totale Storia della Congrega"] = {
344812,
359349,
359819,
},
["Kyrian - Azzeramento Totale Storia della Congrega"] = {
344813,
359348,
359820,
},
["Venthyr - Azzeramento Totale Storia della Congrega"] = {
344815,
359347,
359821,
},
["Necrosignori - Azzeramento Totale Storia della Congrega"] = {
344816,
359346,
359823,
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
["Complete Objective [DNT]"] = {
344834,
},
["[DNT] Shared Health Idle"] = {
344835,
344837,
},
["Quest Abandon: Teleport [DNT]"] = {
344845,
344846,
},
["Elegia Discordante"] = {
344847,
344848,
},
["Drifting Sorrow Forecast"] = {
344853,
344855,
},
["Sparizione Evocazioni Richiamate"] = {
344877,
364286,
368889,
},
["Cuore di Al'ar Spezzato"] = {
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
["Ciuffo di Piumaggio Infuocato"] = {
344915,
344916,
344917,
},
["[DNT] Exit Scenario"] = {
344920,
},
["Dolore Concentrato"] = {
344925,
344926,
344927,
344928,
},
["Trasporto: Bastione"] = {
344960,
},
["Trasporto: Maldraxxus"] = {
344961,
},
["Trasporto: Selvarden"] = {
344962,
},
["Trasporto: Revendreth"] = {
344963,
},
["Riproduzione Filmato di Shadowlands"] = {
344964,
},
["Vincolo dell'Anima: Architetto della Piaga Marileth"] = {
344967,
345650,
},
["Vincolo dell'Anima: Emeni"] = {
344968,
},
["Vincolo dell'Anima: Forgiaossa Heirmir"] = {
344969,
345649,
},
[" SperanzaPerduta"] = {
344971,
344973,
344975,
},
["Doccia di Miseria"] = {
344986,
344987,
344988,
},
["Calcificazione"] = {
345002,
405930,
},
["9.0 Maldraxxus - Arena Saftey Trigger - Cancel all Containment Auras (MDE)"] = {
345006,
},
["Inquisizione Letale"] = {
345011,
},
["Annullamento Contenitori"] = {
345013,
},
["Predatore Furtivo"] = {
345019,
345020,
345113,
},
["Tormento d'Anima RP"] = {
345022,
},
["Anello della Protezione"] = {
345023,
345026,
345027,
345028,
345412,
345978,
},
["Scene: SiT"] = {
345033,
},
["Flag Tracking Quest: Runecarver Jailer Memory (DNT)"] = {
345039,
},
["Costrutto Animafusa - Abbandono Veicolo"] = {
345041,
},
["Placing (DNT)"] = {
345042,
},
["Talking Head (DNT)"] = {
345043,
},
["Bastone di Scorta"] = {
345052,
},
["[DNT] Blinded by the Light - Cutscene Complete"] = {
345058,
},
["Modalità Difficile"] = {
345065,
},
["Ordine dell'Aiutante"] = {
345066,
},
["Evocazione: Depredabile"] = {
345069,
345070,
},
["Evocazione: Scorta d'Animum Instabile"] = {
345072,
},
["Evocazione: Baccello d'Animum Instabile"] = {
345073,
},
["Evocazione: Scorta d'Animum Esplosiva"] = {
345074,
},
["Evocazione: Contenitore d'Animum Pericoloso"] = {
345075,
},
["Campo dell'Animum Stoico"] = {
345076,
345084,
},
["Campo dell'Animum del Maestro"] = {
345077,
345083,
},
["Campo dell'Animum del Guerrafondaio"] = {
345078,
345082,
},
["Campo dell'Animum Rinvigorente"] = {
345079,
345081,
},
["Recluta Pronta"] = {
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
["Tempo di Recupero Recluta"] = {
345086,
},
["Arsenale: Armi dei Maestri delle Suture"] = {
345098,
},
["Arrivo del Tipo Tosto"] = {
345100,
},
["Alafina"] = {
345102,
345182,
345183,
},
["Amici Piumati"] = {
345107,
426328,
},
["Richiamo della Caccia"] = {
345110,
},
["Grandispine"] = {
345111,
345207,
},
["Polvere Scintillante"] = {
345112,
345168,
345169,
},
["Veste dell'Esilio Imperscrutabile"] = {
345124,
345125,
},
["Spell Reflect Test"] = {
345127,
},
["Rianimatore Spettrofasico Usa e Getta"] = {
345130,
345179,
348477,
},
["Noblesse Oblige"] = {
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
["Schegge Roventi"] = {
345142,
345143,
345151,
418520,
418522,
},
["Echi di Miseria"] = {
345145,
345146,
345148,
345149,
345150,
345152,
345153,
},
["Benedizione Grata"] = {
345155,
},
["Fiamme Raffreddate"] = {
345156,
345157,
},
["Soulkeeper Obtained (DNT)"] = {
345158,
},
["Sfida di Zo'sorg"] = {
345161,
345162,
345921,
345922,
345923,
},
["Sconfitta alla Sfida di Zo'sorg"] = {
345163,
345164,
},
["Attivazione Effetti Artefatto"] = {
345165,
},
["Artefatto Nascosto Scoperto"] = {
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
["Amuleto di Kel'Thuzad"] = {
345203,
},
["Play Flute - Dredgers (DNT)"] = {
345222,
1222966,
1222972,
},
["Evocazione: Cacciatori"] = {
345225,
},
["Evocazione: Tipo Tosto"] = {
345226,
},
["Arma Runica"] = {
345233,
345234,
},
["[DNT] Flying Spawn"] = {
345235,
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
["Tributo a Krexus"] = {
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
["Krexxus Ping"] = {
345268,
},
["Grido di Battaglia di Krexus"] = {
345274,
},
["Crypt Trigger"] = {
345281,
},
["Dardo dell'Eternità"] = {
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
["Artigli di Pece"] = {
345293,
},
["Attraversamento: Cantina Radice"] = {
345294,
},
["Attraversamento: Grotta Lontana"] = {
345295,
},
["Attraversamento: Pozze Distanti"] = {
345296,
},
["Attraversamento: Conforto di Arkelios"] = {
345297,
},
["Attraversamento: Ritiro Dimenticato"] = {
345298,
},
["Attraversamento: Sottobosco"] = {
345299,
345300,
345301,
},
["Dentro la Necropoli"] = {
345303,
},
["Lancio Vino"] = {
345304,
},
["Presidio del Carceriere"] = {
345312,
},
["Mannaia Teschiata"] = {
345315,
},
["Glifo dell'Assimilazione"] = {
345319,
345320,
345500,
},
["Ping Instructor"] = {
345322,
},
["Dono del Campione"] = {
345323,
},
["Prudenza"] = {
345325,
},
["Colpo su Colpo 2020"] = {
345326,
},
["[DNT] Player Buff Enable Footpads"] = {
345327,
},
["Silenzio di Tomba"] = {
345328,
345329,
345331,
345340,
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
["Spinta Naturale"] = {
345341,
345342,
345343,
},
["Animum Debilitante"] = {
345344,
},
["[DNT] PoA Playtest Cheat"] = {
345346,
},
["Copy Me"] = {
345348,
345386,
},
["Tormento Urlante"] = {
345353,
},
["[DNT] Magister Soul Channel"] = {
345355,
},
["Annullamento Cambiamenti"] = {
345356,
},
["Catena d'Odio"] = {
345357,
},
["Rabbia d'Odio"] = {
345361,
},
["Infusione della Poltiglia"] = {
345364,
},
["Riparazione..."] = {
345367,
345369,
},
["[DNT] Shadowlands - Sound Squisher - Cancel Aura"] = {
345374,
},
["Verso l'Infinito e Otre"] = {
345384,
},
["Semi Catalizzatori"] = {
345387,
},
["Illusione: Spirito Devoto"] = {
345392,
},
["Pietra del Ritorno dei Kyrian"] = {
345393,
},
["[DNT] Z'rali Rescue Credit"] = {
345394,
},
["Portal Guardian Cosmetic"] = {
345395,
},
["Sfida dell'Eletto"] = {
345398,
345399,
},
["[DNT] Player Buff Enable Aegis"] = {
345403,
},
["Flag Quest - Neena Cage"] = {
345404,
},
["Altare del Dominio"] = {
345405,
},
["Orgoglio Esposto"] = {
345415,
345418,
},
["[DNT] Prideful Atonement"] = {
345416,
},
["Inquisitore Pietoso"] = {
345419,
},
["Ostracizzato"] = {
345421,
},
["Saw Bwonsamdi (DNT)"] = {
345430,
},
["Valzer di Sangue"] = {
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
["Scudo Simbiotico"] = {
345441,
},
["[DNT] Flag Quest: Intro Complete"] = {
345445,
345446,
},
["Sblocco Traghetto di Kul Tiras"] = {
345450,
},
["Pausa del Guardiano Silfide"] = {
345451,
},
["Pausa del Silfide Infuriato"] = {
345452,
345456,
},
["Pausa del Silfide Benevolo"] = {
345453,
},
["[DNT] Convo: \"Through the Shattered Sky\" Started"] = {
345458,
},
["Maw Intro - Corpse Scene 01"] = {
345460,
},
["Boccone Gigantesco"] = {
345461,
},
["Fiala della Putrefazione"] = {
345464,
345465,
},
["Melma Liquefatta"] = {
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
["Realtà Svincolata"] = {
345482,
},
["Informazioni a Pagamento"] = {
345486,
},
["Apparato di Riallineamento Spaziale"] = {
345487,
},
["Melma Infinitamente Divisibile"] = {
345489,
345490,
},
["Interrogatori dei Locali"] = {
345491,
},
["Is This A Repeat? [DNT]"] = {
345492,
},
["[DNT] Contrivance Protection"] = {
345518,
},
["Ansimo della Folla"] = {
345519,
},
["Frantumazione di Ferro"] = {
345520,
357081,
358748,
365723,
},
["Esplosione di Fuoco Superiore"] = {
345523,
},
["Confusione del Mago Pazzo"] = {
345524,
},
["[DNT] Ping-Vole"] = {
345529,
},
["Batteria di Animum Sovraccaricata"] = {
345530,
},
["Emettitore del Campo dell'Animum"] = {
345531,
345533,
345534,
},
["Fiamme Necrotiche"] = {
345532,
},
["Impeto Empireo"] = {
345541,
345544,
},
["Tossina di Alalacera"] = {
345545,
345546,
345547,
},
["Gancio per Carne di Riserva"] = {
345548,
},
["Filatterio Caricato"] = {
345549,
},
["Rigenerazione Filatterio"] = {
345550,
},
["Filatterio Turbinante"] = {
345551,
},
["Scudo Stigio"] = {
345554,
407787,
407816,
413760,
},
["Vincolo Vitale"] = {
345561,
371908,
373267,
373268,
373270,
},
["Borsa dei Servitori Sbagliati"] = {
345567,
},
["Servitore Mal Concepito"] = {
345568,
345640,
346032,
},
["[DNT] Equipment VFX Enabler Cover Spell"] = {
345572,
},
["Testa Rimossa"] = {
345579,
345597,
},
["Folgore Piroclastica"] = {
345594,
},
["Guscio Inutile"] = {
345596,
},
["Lancio del Seme"] = {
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
["Ripristino d'Anima"] = {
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
["Tempesta Stigia"] = {
345613,
345616,
},
["Benedizione della Serenità"] = {
345615,
345620,
345634,
},
["Testa Presa"] = {
345619,
},
["Filmato Introduttivo dell'Arbiter"] = {
345622,
},
["Scarica Letale"] = {
345623,
345624,
345625,
},
["Rimorso"] = {
345632,
},
["Abominesplosione"] = {
345638,
},
["Vincolo dell'Anima: Niya"] = {
345641,
},
["Vincolo dell'Anima: Plasmasogni"] = {
345643,
},
["Vincolo dell'Anima: Capitano della Caccia Korayn"] = {
345644,
},
["Vincolo dell'Anima: Principessa Emeni"] = {
345651,
},
["Vincolo dell'Anima: Generale Draven"] = {
345652,
372692,
},
["Vincolo dell'Anima: Teotar"] = {
345654,
372694,
},
["[DNT] Crystal Active West (MDE)"] = {
345657,
},
["[DNT] Crystal Active East (MDE)"] = {
345663,
},
["Tocco dell'Aspirante"] = {
345666,
345667,
345668,
},
["[DNT] Snapped"] = {
345670,
},
["Infusione di Carne"] = {
345672,
345673,
},
["[DNT] A Mourneblade Born"] = {
345682,
},
["Vantaggio dei Vincitori"] = {
345686,
345688,
345691,
},
["Esempio - Specifico su Cavalcatura"] = {
345692,
},
["Rapidità dei Silfi"] = {
345694,
345696,
},
["Fiala di Essenza Spettrale"] = {
345695,
},
["Viscere d'Odio Condensato"] = {
345697,
},
["Favore Soddisfatto"] = {
345702,
},
["Confische di Rifornimento"] = {
345703,
},
["Scarica Spettrale"] = {
345704,
},
["Marchio della Penitenza"] = {
345709,
345710,
},
["Kit del Fabbro dei Kyrian"] = {
345713,
},
["Diventare un Venthyr"] = {
345715,
},
["Torna Indietro!"] = {
345717,
345718,
},
["Restrictive Targeting"] = {
345720,
353530,
},
["Uscita Spedizione"] = {
345721,
345723,
},
["Gruppo Raccolto"] = {
345722,
},
["Visual Effect [DNT]"] = {
345731,
},
["Esplorazione Ulteriore di Torgast"] = {
345733,
},
["Sulle Tracce di Thrall"] = {
345736,
},
["Tutt'uno con le Ombre"] = {
345737,
},
["Falce Spettrale"] = {
345739,
},
["Factotum Piumino"] = {
345740,
},
["Piumino Perduto"] = {
345741,
},
["Larion Saltatore"] = {
345742,
},
["Cucciolo di Larion"] = {
345744,
},
["Focolare Sovrabbondante"] = {
345745,
},
["[DNT] Gurney Visual"] = {
345752,
},
["Spiegamento Lettiga"] = {
345753,
},
["Corazza degli Alienatori"] = {
345756,
347993,
},
["Borsello della Posta del Factotum"] = {
345757,
},
["[DNT] RTC - SIN"] = {
345759,
},
["Abaco Dorato"] = {
345760,
},
["Protocollo di Contenimento"] = {
345766,
347925,
},
["Guardiano dei Silfi"] = {
345769,
345771,
},
["Confisca di Contrabbando"] = {
345770,
345996,
345997,
346006,
346096,
},
["Cura dei Silfi"] = {
345772,
},
["Benedizione dei Silfi"] = {
345773,
},
["Scrutatore"] = {
345780,
1315275,
},
["[DNT] Summon Memory"] = {
345784,
345785,
},
["Cintura d'Attrezzi da Artigiano"] = {
345786,
},
["[DNT] Ring"] = {
345792,
},
["Set: Stoffa del Gladiatore Terrificante"] = {
345794,
345796,
},
["Set: Cuoio del Gladiatore Terrificante"] = {
345797,
345798,
},
["[DNT] Summon Soothing Vesper"] = {
345799,
},
["Set: Maglia del Gladiatore Terrificante"] = {
345800,
345831,
},
["Rubino del Liberanime"] = {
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
["Codice Tetro"] = {
345828,
345858,
345859,
345877,
},
["Predestinazione"] = {
345829,
},
["Set: Piastre del Gladiatore Terrificante"] = {
345833,
345835,
},
["[DNT] Harvester of Wrath - Phase"] = {
345834,
},
["Set: Piastre del Gladiatore Sinistro"] = {
345836,
345838,
},
["Richiamo Factotum"] = {
345837,
},
["Enchanted Instrument [DNT]"] = {
345839,
345855,
345860,
},
["Set: Maglia del Gladiatore Sinistro"] = {
345840,
345841,
},
["Set: Cuoio del Gladiatore Sinistro"] = {
345842,
345843,
},
["Set: Stoffa del Gladiatore Sinistro"] = {
345844,
345845,
},
["Set: Piastre del Gladiatore Famigerato"] = {
345846,
345847,
},
["Set: Maglia del Gladiatore Famigerato"] = {
345849,
345850,
},
["Set: Cuoio del Gladiatore Famigerato"] = {
345851,
345852,
},
["Set: Stoffa del Gladiatore Famigerato"] = {
345853,
345854,
},
["Frenesia Concentrata"] = {
345862,
1244544,
},
["Marchio della Purezza"] = {
345863,
},
["Sussurro di Morte"] = {
345864,
345963,
},
["Misure di Sicurezza"] = {
345869,
345870,
363164,
363165,
},
["[DNT] Spawn Note Periodic Controller"] = {
345873,
},
["Ondata di Morte"] = {
345876,
345889,
351100,
357871,
458289,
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
["Medaglione del Servizio"] = {
345894,
},
["Giocattolo Preferito di Tino"] = {
345897,
345907,
345908,
},
["Rifornimenti da Festa di Kevin"] = {
345899,
},
["[DNT] Jaina Beam"] = {
345903,
},
["[DNT] Jailer Beam"] = {
345909,
},
["Vespro del Richiamo"] = {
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
["Fermata Improvvisa"] = {
345926,
362515,
362516,
},
["Perforazione Oscura"] = {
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
["Fiala di Poltiglia Rigenerante"] = {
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
["Mano"] = {
345955,
},
["Arsenale: Scorta di Armi del Dubbio"] = {
345956,
},
["Arsenale: Scorta di Armi della Saggezza"] = {
345958,
},
["In Crescita..."] = {
345961,
376876,
},
["[DNT] Interact Cover"] = {
345967,
},
["Tracciatore Missione Croman"] = {
345969,
},
["Arsenale: Armamenti dell'Aspirante Riverente"] = {
345972,
},
["Splendido!"] = {
345974,
},
["Estrattore d'Essenza"] = {
345981,
},
["Summon Baby Slime"] = {
345983,
},
["Sacca di Stoffa Ammantata"] = {
345985,
},
["Borsello di Seta Oscura"] = {
345986,
},
["Protocollo d'Assalto"] = {
345991,
345993,
345994,
345995,
},
["Sicurezza Armata"] = {
345992,
346195,
346201,
346204,
348274,
348366,
348731,
},
["Resa Inerte"] = {
345999,
1317846,
},
["[DNT] Test Cooldowns"] = {
346005,
},
["Salta Tutorial delle Congreghe"] = {
346015,
346016,
346017,
346018,
},
["Ricette d'Armatura di Spettrombra"] = {
346019,
},
["Ricette di Gioielli di Spettrombra"] = {
346020,
},
["Ricette d'Armatura Spaccaossa"] = {
346021,
},
["Ricette d'Armatura di Pelle Ombrosa"] = {
346022,
},
["Ricette d'Armatura Velata di Tetro"] = {
346023,
},
["Play Spotlight Bunny Legion Backup [DNT]"] = {
346024,
},
["Learn Spell - Cosmetic - Caster Only (DNT)"] = {
346025,
},
["Cestino Infinito"] = {
346026,
},
["Capture Players (DNT)"] = {
346031,
},
["Re-apply Aura (DNT)"] = {
346033,
346203,
},
["Pedaggio del Filatterio"] = {
346040,
},
["Rottura Serrature"] = {
346047,
},
["Armi Forgiate nella Fauce"] = {
346048,
346049,
346050,
346051,
346053,
346054,
346056,
354538,
},
["Sicurezza del Codice"] = {
346058,
},
["[DNT] Sleep State"] = {
346062,
346063,
},
["Cosmetic Anima Chest"] = {
346064,
},
["Indicatore del Portale Attivo"] = {
346065,
1242879,
},
["Indicatore Portale Bersaglio Arancione"] = {
346066,
},
["[DNT] Egg Spawn"] = {
346067,
},
["Indicatore Portale Bersaglio Giallo"] = {
346068,
},
["Indicatore Portale Bersaglio Verde"] = {
346069,
},
["Indicatore Portale Bersaglio Blu"] = {
346070,
},
["Indicatore Portale Bersaglio Viola"] = {
346071,
},
["Visualizzazione Portale Attivo"] = {
346072,
},
["Visualizzazione Indicatore Portale Bersaglio Arancione"] = {
346073,
},
["Visualizzazione Indicatore Portale Bersaglio Giallo"] = {
346074,
},
["Visualizzazione Indicatore Portale Bersaglio Verde"] = {
346075,
},
["Visualizzazione Indicatore Portale Bersaglio Blu"] = {
346077,
},
["Visualizzazione Indicatore Portale Bersaglio Viola"] = {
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
["Armatura del Dominio"] = {
346095,
},
["Blobgrog Festivo"] = {
346098,
},
["Area Trigger Friction Test"] = {
346099,
},
["Devos Festiva"] = {
346100,
},
["Denathrius Festivo"] = {
346101,
},
["Concilio del Sangue Festivo"] = {
346102,
346110,
},
["Windwalker Monk Two-Hand Adjustment"] = {
346104,
},
["Rovina Tagliente"] = {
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
["Abbraccio Facciale"] = {
346109,
},
["Tessitura dell'Ombra"] = {
346111,
},
["Attivazione Passiva Mascotte Tessitura dell'Ombra"] = {
346112,
},
["Play Spotlight Bunny BFA Backup [DNT]"] = {
346114,
},
["Spazzate Taglienti"] = {
346116,
346876,
346877,
},
["Frattaglie del Vuoto"] = {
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
["Tocco della Fiamma"] = {
346121,
346216,
357392,
370176,
},
["Set: Paramenti del Discordante"] = {
346126,
},
["Set: Abito del Discordante"] = {
346128,
},
["Set: Catena del Discordante"] = {
346129,
},
["Set: Piastre Feroci del Discordante"] = {
346131,
},
["Cacciatore Fasico Verdastro"] = {
346136,
},
["Serpe di Poltiglia"] = {
346141,
},
["Corrus Festiva"] = {
346144,
},
["Oratore del Decadimento Festivo"] = {
346146,
},
["Ramolungo Festivo"] = {
346147,
},
["Zelgar Festiva"] = {
346148,
},
["Thonar Festivo"] = {
346149,
},
["Controllo Personaggi In Istanza"] = {
346150,
},
["Skoldus Festivo"] = {
346153,
},
["Spara e Corri"] = {
346155,
},
["Massa d'Anime Festiva"] = {
346156,
},
["Kosarus Festivo"] = {
346158,
},
["Mallear Festivo"] = {
346159,
},
["Sentinella Festiva"] = {
346161,
},
["Guardiani della Morte Festivi"] = {
346162,
},
["Custode delle Anime Festivo"] = {
346163,
},
["Vincolatore Baritas Festivo"] = {
346164,
},
["History of Corruption [DNT]"] = {
346166,
},
["Portale Tascabile dell'Attendente: Bastione"] = {
346167,
},
["Portale Tascabile dell'Attendente: Oribos"] = {
346168,
},
["Portale Tascabile dell'Attendente: Selvarden"] = {
346170,
},
["Portale Tascabile dell'Attendente: Maldraxxus"] = {
346171,
},
["Portale Tascabile dell'Attendente: Revendreth"] = {
346173,
},
["On the Hunt (DNT)"] = {
346174,
},
["Sinod Festivo"] = {
346175,
},
["Cromwell Festivo"] = {
346178,
},
["Rapimento"] = {
346180,
346892,
1307153,
1307155,
},
["\"Adorabile Asceso\""] = {
346181,
},
[" \"Silfide Svolazzante\""] = {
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
["Tiro dell'Anima"] = {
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
["Abbandona Tutorial"] = {
346199,
346200,
453420,
453430,
},
["Absorbing (DNT)"] = {
346206,
346207,
346211,
372189,
},
["Calcaombre"] = {
346208,
457057,
},
["Spinta del Solvente"] = {
346213,
},
["Attivazione Bacino del Santuario"] = {
346214,
},
["Player Is Near Sanctum Reservoir [DNT]"] = {
346215,
},
["Accesso a Torgast: Corridoi Contorti"] = {
346217,
},
["Base della Luce Blu"] = {
346218,
},
["Base della Luce Gialla"] = {
346220,
},
["Base della Luce Rossa"] = {
346222,
},
["Sofferenza Condensata"] = {
346224,
346225,
},
["Guinzaglio per Mascotte dei Giurafauce"] = {
346226,
},
["Stigia Infuocata"] = {
346227,
346228,
346229,
},
["Shutoff Valve"] = {
346231,
},
["Posta Prioritaria"] = {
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
["Ingannatore Spriggan"] = {
346236,
},
["Broker Teleport In (DNT)"] = {
346238,
},
["Frastornamento Incalcolabile"] = {
346239,
346376,
},
["Guarigione dell'Animum"] = {
346240,
346241,
},
["Frantumazione Risolutezza"] = {
346243,
1228438,
1228439,
},
["[DNT] Archon Invis Aura"] = {
346249,
},
["Portale: Cannoniera"] = {
346250,
},
["Create Crypt Key [DNT]"] = {
346254,
},
["Cucciolo di Mascotte"] = {
346258,
},
["Coraggio della Mascotte"] = {
346259,
},
["Foglinvernale Spriggan"] = {
346260,
},
["[DNT] Immunity Aura"] = {
346261,
346262,
347181,
},
["Natura Oscura"] = {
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
["Globo di Contenimento"] = {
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
["Liquidi Pericolosi"] = {
346286,
},
["Consegna Posta: Liquidi Pericolosi"] = {
346287,
},
["Consegna Posta"] = {
346288,
346289,
346291,
346292,
346381,
346382,
1275790,
1275829,
1276296,
1276316,
1276349,
1276350,
1276362,
1276497,
},
["Posta degli Ammiratori"] = {
346293,
346294,
346741,
346742,
347346,
},
["Cassetta di Sicurezza"] = {
346299,
346300,
346302,
},
["Tumulto Violento"] = {
346303,
346314,
347537,
},
["[DNT] Credit: Monument Built"] = {
346306,
},
["Sbocconcellamento"] = {
346307,
355392,
},
["[DNT] Credit: Ebon Runeblade"] = {
346309,
},
["Cura dell'Anima"] = {
346310,
363672,
364470,
366779,
366780,
369064,
},
["Devourer Feed (Flying)"] = {
346313,
},
["Lanterna della Forza"] = {
346315,
346319,
},
["[DNT] Shadowlands - Sound Squisher - VO"] = {
346316,
},
["Mucchio di Anime"] = {
346317,
},
["Bruciatura della Lanterna"] = {
346318,
},
["Trappola Avvolgente"] = {
346320,
346323,
346325,
},
["Tocco di Maldraxxus"] = {
346321,
},
["Annullamento Colore Barra dell'Energia (Blu)"] = {
346322,
},
["Dono degli Alienatori"] = {
346326,
},
["Liberazione Alienatore"] = {
346327,
},
["Trap Protection"] = {
346328,
},
["Liquidi Rovesciati"] = {
346329,
346763,
},
["[DNT] Trap Trigger"] = {
346331,
},
["Disturbo dei Demoni di Pietra"] = {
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
["Autorizzato"] = {
346338,
},
["Ondata Disintegrante"] = {
346339,
},
["Ferocia Svincolata"] = {
346340,
1296898,
},
["UI: Angry [DNT]"] = {
346342,
},
["Protesta"] = {
346344,
},
["Play RTC: Activate Adventures"] = {
346345,
346580,
346582,
346633,
},
["Ruggito Stridente"] = {
346347,
346360,
},
["Marea di Parassiti"] = {
346348,
},
["Palla di Ratto"] = {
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
["Protettore Faucisalde"] = {
346379,
},
["[DNT] Visitor Aura"] = {
346383,
},
["Missile del Prosciugamento dell'Animum"] = {
346384,
},
["Cone Line Test"] = {
346388,
},
["Vanishing (DNT)"] = {
346391,
},
["Operazione Dubbia"] = {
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
["Beni Instabili"] = {
346403,
346947,
347248,
352542,
356374,
369133,
369134,
1257733,
},
["Lancio Pacco"] = {
346404,
369138,
},
["Carica a Salto del Pacco"] = {
346405,
346406,
369140,
369141,
},
["Pet Whirlwind/Sleep/MountSpecial"] = {
346407,
},
["Effetto Speciale Cavalcatura Mascotte"] = {
346408,
},
["Turbine della Mascotte"] = {
346409,
},
["Torrente Selvaggio"] = {
346410,
346411,
346413,
},
["[DNT] Package Ignore Gravity"] = {
346412,
},
["Accordo Oscuro"] = {
346415,
386659,
},
["Accordo Fatto"] = {
346416,
},
["Make Active"] = {
346417,
},
["Pacco Consegnato"] = {
346420,
},
["Combattimento Forzato"] = {
346425,
},
["Avviso del Vil Armamento"] = {
346426,
},
["Consapevolezza Titanica"] = {
346427,
},
["Avvertimento dell'Ombramorte"] = {
346430,
},
["Lame dell'Epurazione"] = {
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
["Avviso Incursione Urtz"] = {
346443,
346445,
346448,
},
["Evocazione: Veggente della Morte"] = {
346451,
},
["Avviso Incursione Drolkrad"] = {
346452,
},
["Bianco"] = {
346454,
},
["Active Mirror [DNT]"] = {
346456,
},
["Caldo!"] = {
346458,
},
["Ira Glaciale"] = {
346459,
346469,
346525,
352999,
353808,
362566,
},
["Anima Vendicativa"] = {
346460,
},
["[DNT] Emergency Mirror"] = {
346461,
},
["Avviso Incursione Devmorta"] = {
346464,
},
["Avviso Incursione Ti'or"] = {
346465,
},
["Attività Sospetta"] = {
346470,
},
["Comando del Ciclo"] = {
346471,
},
["Play RTC: Activate Anima Conductor"] = {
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
["Detonazione Fasica"] = {
346480,
},
["Scarica Dolorosa"] = {
346483,
},
["Richiamo Tormentato"] = {
346487,
},
["[DNT] Boss Spawn"] = {
346491,
346493,
346494,
352653,
},
["Guardia Alata Spettrale"] = {
346495,
},
["Catena Celeste"] = {
346496,
346546,
346552,
347226,
347230,
},
["Esca: Membri del Gruppo"] = {
346497,
},
["Play RTC: Activate Path of Ascension"] = {
346498,
},
["Play RTC: Activate Teleportation Network"] = {
346501,
346568,
346583,
},
["Anima Depredata"] = {
346507,
},
["Distruzione Pacchi"] = {
346509,
},
["Ricoperto di Fango"] = {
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
["Ricoperto di Sangue Coagulato"] = {
346520,
},
["Ricoperto di Pus"] = {
346521,
},
["Distruzione Congelata"] = {
346530,
348744,
356957,
356958,
},
["Uccisione Remornia"] = {
346533,
},
["Ping Soul"] = {
346536,
},
["Runa dell'Oblio Stigia"] = {
346539,
},
["Oblio Stigio"] = {
346541,
},
["Ira di Sin'dane"] = {
346549,
},
["AICast: Start Escort [DNT]"] = {
346550,
},
["Meccaliante di Tazavesh"] = {
346554,
},
["Escort: Aura Applied [DNT]"] = {
346560,
},
["Rivestimento Arma"] = {
346564,
},
["Consapevolezza Rubata"] = {
346565,
346566,
},
["Catena Celeste Ancorata"] = {
346569,
},
["Regolazione PE"] = {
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
["Veicolo Gatto di Poltiglia"] = {
346587,
354528,
},
["Play RTC: Activate Abomination Factory"] = {
346601,
},
["Tossina dell'Esilio dell'Anima"] = {
346604,
},
["Trasporto Libro"] = {
346606,
},
["Irradiazione di Dolore"] = {
346607,
346610,
346611,
},
["Soul Ward State (DNT)"] = {
346609,
},
["Risucchiatore Fasico"] = {
346615,
},
["Tormento Prosciugato"] = {
346616,
346626,
},
["Apprendimento Nodo Trasporto: Mastio Tetro"] = {
346617,
},
["Apprendimento Nodo Trasporto: Campo dei Rifugiati"] = {
346618,
},
["Apprendimento Nodo Trasporto: Lidoscuro"] = {
346620,
},
["[DNT] Credit: Siphoner Full"] = {
346621,
},
["Boccone Vorace"] = {
346624,
},
["Anima Svuotata"] = {
346625,
},
["Segugio d'Ombra Infuriato"] = {
346627,
},
["Assalto Punitivo"] = {
346629,
354857,
},
["Conoscenza Percorsi Aerei dei Kyrian"] = {
346635,
},
["Conoscenza Percorsi Aerei dei Venthyr"] = {
346636,
},
["Conoscenza Percorsi Aerei dei Necrosignori"] = {
346637,
},
["Conoscenza Percorsi Aerei dei Silfi della Notte"] = {
346638,
},
["Play RTC: Activate Ember Court"] = {
346640,
},
["Play RTC: Activate Teleport Network"] = {
346646,
346647,
},
["Play RTC: Activate Queen's Conservatory"] = {
346648,
},
["Bricconate Magiche"] = {
346649,
},
["[DNT] Fox Ping"] = {
346650,
},
["Eruzione d'Orgoglio"] = {
346655,
346656,
346657,
346658,
346660,
346661,
},
["Bombardamento Stigio"] = {
346659,
346662,
346689,
346691,
},
["Artigianato: Cintura d'Attrezzi da Artigiano"] = {
346666,
},
["Artigianato: Talismano della Discordia"] = {
346667,
},
["Artigianato: Talismano della Concentrazione"] = {
346668,
},
["Artigianato: Talismano della Rapidità"] = {
346669,
},
["Artigianato: Rinfresco Empireo"] = {
346670,
},
["Artigianato: Abaco Dorato"] = {
346671,
},
["Artigianato: Medaglione del Servizio"] = {
346672,
},
["Artigianato: Fiala della Serenità"] = {
346673,
},
["Artigianato: Anello della Protezione"] = {
346674,
},
["Artigianato: Aliante dello Struzzo dei Cieli"] = {
346675,
},
["Artigianato: Egida dello Spirito Forgiato"] = {
346676,
},
["Artigianato: Borsello della Posta del Factotum"] = {
346677,
},
["Artigianato: Vespro del Richiamo"] = {
346678,
},
["Artigianato: Fiala di Gelo del Lich"] = {
346679,
},
["Artigianato: Calzature dell'Alfiere"] = {
346680,
},
["Aculei dell'Anima"] = {
346681,
346685,
346705,
346762,
346775,
346776,
346777,
346778,
},
["Soul Spikes Damage Listener"] = {
346682,
},
["In Possesso di Esplosivi"] = {
346686,
},
["Espulsione Stigia"] = {
346688,
348117,
348118,
350066,
},
["Replica Immediata del Duellante"] = {
346690,
},
["Evocazione: Attendente Diligente"] = {
346692,
346695,
346696,
346698,
},
["Apparizione Cosmetici"] = {
346697,
},
["Creazione Campana Tubolare"] = {
346699,
},
["Reazione Emote"] = {
346700,
},
["Evocazione: Pietra del Peccato"] = {
346702,
},
["Redenzione del Rapitore"] = {
346707,
},
["Redenzione del Profanatore"] = {
346708,
},
["Redenzione del Traditore"] = {
346710,
},
["Redenzione del Disonorato"] = {
346711,
},
["Redenzione del Vendicativo"] = {
346712,
347284,
347288,
},
["Redenzione del Tiranno"] = {
346713,
},
["Redenzione degli Archivisti"] = {
346714,
},
["Redenzione del Cospiratore"] = {
346715,
},
["Redenzione del Predatore"] = {
346716,
},
["Redenzione dell'Asceso"] = {
346717,
},
["PH Wolf Serpent"] = {
346718,
},
["Serenata"] = {
346719,
365072,
},
["Zona di Preghiera"] = {
346720,
},
["Ping Alexandros"] = {
346721,
},
["Infezione Stigia"] = {
346722,
1294993,
1294994,
1295022,
1295080,
1298817,
1299950,
},
["Effetti di Garrosh"] = {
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
["Riparazione Campana"] = {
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
["Catene Celesti"] = {
346733,
},
["Morso Rantolante"] = {
346737,
},
["Permanent Feign Death (Dark Blood Pool and Flies, no anim)"] = {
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
["Repaired: Bell 01 [DNT]"] = {
346749,
},
["Bava dell'Ombra"] = {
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
["Cazzotto di Monete"] = {
346761,
},
["Ciclo Sanitizzante"] = {
346766,
366826,
366827,
},
["Rapitore Stigio"] = {
346767,
346769,
},
["Ricerca sul Corpo"] = {
346768,
},
["Morso Macinante"] = {
346770,
},
["Rapimento Improvviso"] = {
346771,
346773,
346779,
346780,
},
["Piazzamento Catene Celesti"] = {
346772,
},
["Give Loot (DNT)"] = {
346774,
},
["Ricerca delle Provviste"] = {
346781,
347019,
},
["Corriere della Pietra del Peccato"] = {
346782,
},
["Chiave delle Cripte"] = {
346783,
},
["[DNT] Check Achievements"] = {
346787,
},
["Occhio del Carceriere - Rapitori Alati"] = {
346789,
},
["Lama Toccata dal Peccato"] = {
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
["Ruggito Squarciante"] = {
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
["Campi di Caccia"] = {
346820,
},
["Dissoluzione Fauce"] = {
346821,
},
["Assalto di Quietus"] = {
346822,
},
["Fendente Furioso"] = {
346823,
},
["Teletrasporto e Sparizione"] = {
346825,
},
["Campo Sanitizzante"] = {
346828,
},
["Marchio dell'Anima"] = {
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
["Talismano della Sfida Fatale"] = {
346841,
346849,
346850,
346864,
},
["Residuo Alchemico"] = {
346844,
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
["Marchio del Carceriere"] = {
346871,
346875,
348168,
348169,
348187,
},
["Rapimento Alato"] = {
346880,
346881,
},
["Due Piedi Sinistri"] = {
346891,
346912,
346932,
},
["Ring Bell [DNT]"] = {
346910,
346911,
},
["Sussurri Interminabili"] = {
346914,
},
["Talismano Stabilizzante d'Anime"] = {
346917,
},
["Furia del Castellano"] = {
346933,
346934,
346935,
},
["Health Check (DNT)"] = {
346936,
},
["Dolore Distorto"] = {
346937,
346939,
},
["Mascella Serrata"] = {
346941,
},
["Buttons (DNT)"] = {
346943,
},
["Manifestazione di Dolore"] = {
346944,
346945,
},
["Consegna Posta: Beni Instabili"] = {
346946,
},
["Attivazione Controllo del Portale"] = {
346948,
},
["Apparizione Balestra"] = {
346951,
},
["Purificato dal Fuoco"] = {
346957,
346959,
346960,
346964,
347036,
348359,
348360,
359415,
},
["Scheggia Nascente"] = {
346958,
346982,
},
["Campo di Epurazione"] = {
346961,
},
["Vaglia"] = {
346962,
346966,
346967,
},
["Cosmetic (DNT)"] = {
346963,
346965,
},
["Copertura Attivazione Forgiatura della Carne"] = {
346968,
346970,
},
["[DNT] Summon Vault Defender"] = {
346971,
},
["Manto dell'Anima"] = {
346972,
},
["Anima Nascente"] = {
346977,
},
["Lettera a Catena"] = {
346979,
346981,
346984,
347025,
347071,
},
["Difesa Potenziata"] = {
346980,
347015,
1234686,
},
["Armatura Frantumata"] = {
346986,
374642,
},
["[DNT] Glimmerflies"] = {
346988,
},
["Carne di Poltiglia Reattiva"] = {
346989,
},
["Ricettacolo del Tormento RP"] = {
346993,
},
["Riposizionamento ad Alta Tecnologia"] = {
346994,
},
["[DNT] Bron Eject Launch to Point"] = {
346997,
347259,
},
["Corrosione della Carne"] = {
347000,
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
["Abilità del Costrutto"] = {
347013,
},
["Deconversione Titanica"] = {
347014,
347028,
},
["Dummy Magic Nuke"] = {
347018,
},
["Sigillo dell'Invisibile"] = {
347020,
},
["Cucitura Stretta"] = {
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
["Lettera a Catena V2"] = {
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
["Infusione Stigia"] = {
347042,
},
["Volteggio di Lettera a Catena"] = {
347043,
},
["Corruzione Stigia"] = {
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
["Conversione Runica Stigia"] = {
347073,
},
["Essenza del Calcavarchi Intrappolata"] = {
347080,
},
["Parola del Richiamo"] = {
347086,
350687,
352763,
352764,
355318,
357919,
358713,
},
["Assalto Cristallino"] = {
347090,
},
["Schianto Titanico"] = {
347094,
},
["Scudo di Sicurezza"] = {
347097,
},
["Rockjaw Protector Summon (DNT)"] = {
347098,
},
["Tasche Extradimensionali"] = {
347107,
},
["Ciondolo dell'Anzianità di Servizio"] = {
347108,
},
["Lente del Talismano Inusuale"] = {
347109,
},
["Grado Fregio: Acquisizionista"] = {
347110,
},
["Ricettacolo degli Spiriti Sfortunati"] = {
347111,
},
["Catalizzatore dell'Apocalisse"] = {
347112,
347133,
347144,
},
["Prisma della Fortuna Rituale"] = {
347113,
},
["Attacco dell'Orrore Osseo"] = {
347127,
},
["Rottura del Guscio"] = {
347128,
},
["Artigli Anneriti"] = {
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
["Ondata di Trepidazione"] = {
347143,
347145,
347146,
},
["Condotto della Miseria"] = {
347147,
347186,
},
["Tecnica Tripla"] = {
347150,
347152,
348706,
348707,
352343,
1245751,
1245752,
1245756,
},
["Uncino a Spazzata"] = {
347151,
348058,
353595,
353596,
},
["Disgusto Concentrato"] = {
347154,
},
["Bufera Tempestosa"] = {
347156,
347157,
},
["Forgiatura delle Rune"] = {
347158,
},
["Ruggito Costruito"] = {
347161,
},
["Venti dell'Infinito"] = {
347162,
347382,
347383,
347398,
347401,
347521,
},
["Abominio - Moma Tomalin"] = {
347169,
},
["Kill Credit: Mawrat"] = {
347170,
},
["Heard Covenant Flavor Callout"] = {
347171,
},
["Lancio Bottiglia del Bastione"] = {
347172,
},
["Grigliata di Pesce Extra Dolce"] = {
347174,
347175,
347176,
347177,
},
["[DNT] Animation Aura"] = {
347187,
347188,
347189,
},
["Dono Festivo"] = {
347190,
347192,
},
["Diffusione dell'Allegria Festiva"] = {
347191,
},
["Sacrificio dell'Anziano"] = {
347193,
},
["Visuals [DNT]"] = {
347194,
353850,
353893,
353913,
354418,
},
["Protezione dell'Anziano"] = {
347195,
},
["Evocazione: Stanikos"] = {
347196,
},
["Rose Eterne di Teotar"] = {
347197,
347198,
},
["Drag Geode (DNT)"] = {
347199,
347200,
},
["Candele Romantiche"] = {
347201,
},
["Luci Romantiche"] = {
347202,
},
["Acqua di Colonia Attraente di Teotar"] = {
347203,
},
["Profumo Attraente di Teotar"] = {
347204,
},
["Ira del Carceriere"] = {
347208,
1234582,
},
["Pugno Ricucito"] = {
347209,
},
["Alimentato dalla Violenza"] = {
347213,
347214,
383103,
383104,
},
["Barriera Fanatica"] = {
347223,
},
["test - ljs"] = {
347229,
},
["Rattofauce della Velocità Inusuale"] = {
347231,
},
["Miasma Toccato dalla Fauce"] = {
347232,
348065,
},
["Instillatore Fantasmatico"] = {
347233,
347234,
347235,
347236,
347237,
347238,
347239,
347240,
},
["Catena Levitante Animata"] = {
347241,
},
["Squartamento Adombrato"] = {
347242,
},
["Grido Vuoto"] = {
347243,
},
["Recisione Abissale"] = {
347244,
},
["Vuoto Stigio"] = {
347245,
347246,
347247,
},
["Signore degli Insetti Necrofagi"] = {
347250,
},
["Alafina Planante"] = {
347251,
},
["Activate Object - Open"] = {
347252,
},
["Activate Object - Close"] = {
347253,
},
["Rospo da Guerra Malvagio"] = {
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
["Rilocatore"] = {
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
["Catene dell'Eternità"] = {
347269,
347554,
347556,
350280,
354173,
},
["9.0 Oribos - Azeroth Visitors - Thassarian and Koltira - RA"] = {
347270,
},
["Frantumazione Annientante"] = {
347274,
},
["[DNT] Convo: Withering Presence Aggro"] = {
347278,
},
["[DNT] Convo: Withering Presence Mid-Fight"] = {
347279,
},
["Ululato del Predatore"] = {
347283,
},
["Terrore Incrollabile"] = {
347286,
},
["[DNT] Cancel Convo: Icecrown Intro"] = {
347287,
},
["Morte Apparente Permanente (Pozza di Sangue)"] = {
347289,
},
["Anima in Fuga"] = {
347290,
},
["Eco dell'Oblio"] = {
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
["Ore Visual"] = {
347296,
347297,
347583,
347586,
347587,
347590,
347592,
},
["Apparizione Progenitore"] = {
347304,
},
["Risucchio Energetico del Guardiano Progenitore"] = {
347305,
},
["Fuoco di Fusione"] = {
347314,
},
["Rifrazione d'Energia: Attacco"] = {
347321,
},
["Energy Core Cosmetics A"] = {
347328,
},
["Transform"] = {
347329,
},
["Raggio d'Amplificazione: Attacco"] = {
347330,
347331,
},
["Impulso di Disfacimento"] = {
347337,
},
["Realtà Disintegrata"] = {
347361,
},
["Sguardo del Carceriere"] = {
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
["Atterraggio con Rampino"] = {
347374,
470173,
1294161,
1295675,
},
["Dance Area Trigger"] = {
347376,
},
["Mano Scheletrica dalle Dita Appiccicose"] = {
347378,
},
["[DNT] Energy Coloration"] = {
347380,
},
["Limbo"] = {
347384,
},
["Schieramento Rilocatori"] = {
347392,
1245377,
1246898,
},
["Lancio Rilocatori"] = {
347396,
347397,
347997,
},
["Vessazione"] = {
347404,
356310,
356314,
},
["[DNT] Dionae Defeated"] = {
347406,
},
["Ricerca dei Ricordi Perduti"] = {
347413,
},
["Random Package Visual (Thunderfury)"] = {
347415,
},
["Summon Hand Pet (DNT)"] = {
347420,
},
["Mari Letali"] = {
347422,
347423,
354497,
},
["Rilocatori"] = {
347426,
358783,
},
["Ritorno a Riva Sicuro"] = {
347430,
347431,
},
["Arsenale: Armi del Gladiatore Terrificante"] = {
347437,
347438,
},
["Arsenale: Armi del Pretendente Terrificante"] = {
347439,
347440,
},
["Arsenale: Armi del Pretendente Sinistro"] = {
347441,
347442,
},
["Arsenale: Armi del Gladiatore Sinistro"] = {
347443,
347444,
},
["Arsenale: Armi del Pretendente Famigerato"] = {
347445,
347446,
},
["Arsenale: Armi del Gladiatore Famigerato"] = {
347447,
347448,
},
["Arsenale: Armi del Pretendente Corrotto"] = {
347449,
347450,
},
["Arsenale: Armi del Gladiatore Corrotto"] = {
347451,
347452,
},
["[DNT] Summon Blocker"] = {
347453,
},
["Superfiletto alle Foglie di Limone"] = {
347455,
347457,
},
["Divinità Generica"] = {
347456,
},
["Occhio del Carceriere: Nessun Grado 5"] = {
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
["Famelicante"] = {
347491,
},
["Livello Oggetti PvP Non Classificato"] = {
347492,
347503,
356141,
356142,
},
["Scheletro Morto"] = {
347502,
},
["Ventolesto"] = {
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
["Rianima Servitore"] = {
347507,
},
["Superbanchetto Fantasia di Lunacupa"] = {
347508,
347509,
347510,
347511,
},
["Raffica da Cecchino"] = {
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
["Mazzuolatore Addomesticato"] = {
347536,
},
["Controllo Volo"] = {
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
["Tiro della Guardaboschi"] = {
347548,
1236622,
},
["Start Trail [DNT]"] = {
347557,
377816,
},
["Guardaboschi (Arco)"] = {
347560,
},
["Sprigganizzazione"] = {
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
["Neutralizzatore di Sentinelle"] = {
347596,
},
["Atterramento Carrozza"] = {
347598,
358841,
},
["Tracciamento di Rubini Infusi"] = {
347600,
347601,
},
["Marchio della Banshee"] = {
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
["Lamalesta"] = {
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
["Lama d'Energia"] = {
347632,
347633,
},
["Stella d'Energia"] = {
347635,
347636,
},
["Fase: Guardie Post-Salvataggio"] = {
347639,
},
["Burning Impact (Audio Only) [DNT]"] = {
347640,
347641,
347642,
347643,
},
["Evocazione: Falince"] = {
347644,
},
["Seed of the Abyss"] = {
347648,
},
["Privilegio di Denathrius"] = {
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
["Pugnale d'Ombra"] = {
347670,
348089,
353935,
467741,
467745,
},
["Nebbia Famelica"] = {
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
["Osservazione Necrotica"] = {
347674,
},
["Presidio del Guardiano"] = {
347680,
},
["Riproduzione Scena: Soldi facili"] = {
347682,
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
["Vigore del Generale Draven"] = {
347698,
347700,
},
["Create Backpack"] = {
347701,
},
["Richiamo Rilocatori"] = {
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
["Tagliacarte"] = {
347716,
},
["Nucleo di Fissione"] = {
347717,
},
["Kassir: +10 Bonus Happiness [DNT]"] = {
347722,
},
["Stormo!"] = {
347727,
347728,
347743,
},
["Dissolvenza Portale"] = {
347734,
358807,
},
["Apertura Pacco"] = {
347738,
},
["Rilascio Animali"] = {
347739,
},
["Music (DNT)"] = {
347753,
347890,
347892,
},
["Reliquia dei Primi"] = {
347760,
},
["[DNT] Hit Stalkers"] = {
347770,
},
["Prioritaria"] = {
347771,
},
["Zona Prioritaria"] = {
347772,
},
["Filtro Messaggi Indesiderati"] = {
347775,
},
["Mano del Carceriere"] = {
347795,
353618,
},
["Freccia Uncinata"] = {
347807,
351000,
},
["Pellescheggia di Berillo"] = {
347810,
},
["Ardicieli di Zaffiro"] = {
347812,
},
["Fenice della Piuma di Fuoco"] = {
347813,
},
["Lancio della Posta"] = {
347814,
347822,
},
["Catalizzatore Cinereo"] = {
347819,
390370,
390371,
},
["Linea d'Arrivo"] = {
347830,
1285729,
},
["Ferino"] = {
347840,
},
["Tempo Rallentato"] = {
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
["Potenziamento Velato"] = {
347901,
},
["Posta Indesiderata"] = {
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
["Lancio del Pacco Schiacciato"] = {
347938,
347942,
},
["Distruzione Posta"] = {
347956,
347959,
},
["Protezione del Custode"] = {
347958,
1306857,
1306858,
1306859,
1307405,
1307406,
1309824,
1311818,
1313155,
1313965,
1314285,
1314286,
1314287,
1314288,
1314289,
1314290,
},
["Corazza Rotante"] = {
347964,
347992,
353422,
365745,
},
["Warlord Lt Safety Aura"] = {
347987,
},
["Decina di Torri"] = {
347988,
347990,
347991,
352787,
354172,
},
["Carica della Porta del Signore della Guerra"] = {
347995,
},
["Parlato di Recente"] = {
348000,
366817,
},
["Ping Random Unique Customer"] = {
348001,
348002,
},
["Francobollo"] = {
348008,
},
["Guardaboschi (Pugnale)"] = {
348010,
},
["Possesso Sacca"] = {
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
["Dardo Oculare"] = {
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
["Samoflago Distorto"] = {
348059,
},
["Samoflago Positivo"] = {
348060,
348061,
},
["Tempo Accelerato"] = {
348062,
348171,
415089,
},
["Mani Mistiche Incorporee"] = {
348063,
348068,
348073,
356919,
},
["Controllo Giocattoli & Mascotte"] = {
348066,
},
["Frattura d'Anima"] = {
348071,
348072,
348076,
358611,
358613,
358616,
362565,
},
["Lancia d'Assalto"] = {
348074,
},
["Network Maintenance [DNT]"] = {
348079,
},
["Amplificazione: Matrice di Difesa"] = {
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
["Torre d'Animum"] = {
348101,
348104,
348110,
348111,
348112,
},
["Prosciugamento dell'Animum..."] = {
348103,
},
["Torre d'Animum A"] = {
348105,
},
["Poteri della Fauce"] = {
348106,
352276,
},
["Torre d'Animum B"] = {
348113,
},
["Torre d'Animum C"] = {
348114,
},
["Torre d'Animum D"] = {
348115,
},
["Epurazione Poteri della Fauce"] = {
348116,
348120,
},
["Ospite Grazioso"] = {
348119,
},
["Azzeramento Missioni di Tracciamento"] = {
348122,
},
["Cavalcatura a Destra"] = {
348126,
353415,
},
["Riarmo a Destra"] = {
348127,
},
["Pienamente Operativo"] = {
348128,
},
["Body Armor Left Cosmetic"] = {
348129,
353423,
},
["Corazza"] = {
348130,
348282,
353220,
},
["Innario della Via"] = {
348135,
348140,
348141,
},
["Lira del Sacro Scopo"] = {
348136,
348137,
},
["Campana Divina dell'Istruttore"] = {
348138,
348139,
367896,
},
["[DNT] Leap Of Faith Cooldown Reset"] = {
348142,
},
["Scena di Jeremy con Testo"] = {
348144,
},
["Forma di Banshee"] = {
348146,
350564,
352690,
353224,
359361,
},
["[DNT] Launch 8.3 Breadcrumb Quest"] = {
348158,
},
["Impeto Coagulato"] = {
348160,
},
["Antico Errante"] = {
348162,
},
["Tempo Temprato"] = {
348173,
348174,
348695,
},
["Inizio Conversazione Privata"] = {
348184,
348185,
348188,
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
["Annullamento Conversazione"] = {
348222,
349051,
349205,
367242,
411291,
411295,
414472,
419702,
428462,
428463,
428602,
464608,
466104,
1219502,
1241469,
1246842,
1265379,
},
["[DNT] Passenger Protection Aura"] = {
348223,
},
["Safety"] = {
348227,
},
["Valore Dormiente"] = {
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
["Inizializzazione Griglia"] = {
348253,
},
["Sugli Spuntoni"] = {
348256,
348257,
},
["Spike Floor Precast Anim"] = {
348258,
},
["Spike Floor Cast Anim"] = {
348259,
},
["Attivazione Spuntoni Inseguitori"] = {
348260,
},
["[DNT] Leap Into Battle"] = {
348269,
},
["Annientamento Mirato"] = {
348273,
348384,
},
["Epurazione Poteri"] = {
348287,
348288,
},
["Potere della Fauce"] = {
348289,
},
["Torre Grande"] = {
348291,
},
["Torre Piccola"] = {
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
["Assalto della Guardaboschi"] = {
348299,
},
["Onda delle Trappole a Spuntoni"] = {
348301,
},
["[DNT] Drumset EAB"] = {
348308,
},
["Schema degli Spuntoni 01: Scacchiera Alternata"] = {
348316,
},
["Wakeru"] = {
348326,
348333,
},
["Pioggia!"] = {
348330,
1214135,
1214453,
1214454,
1214455,
1214457,
},
["Annullamento Pioggia"] = {
348332,
},
["Campo di Rifrazione"] = {
348334,
348339,
348340,
348353,
},
["[DNT] Energy Regen"] = {
348336,
},
["Spike Pattern 02: Collapsing Square"] = {
348351,
},
["[DNT] Spike Balls Area Trigger"] = {
348354,
},
["Pavimento della Cella di Contenimento"] = {
348358,
},
["Mirror Teleport"] = {
348362,
},
["Palla Chiodata"] = {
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
["Generazione Nucleo d'Energia"] = {
348378,
},
["Raggio d'Amplificazione: Difesa"] = {
348379,
348380,
},
["Missili della Matrice di Difesa"] = {
348381,
348382,
348383,
},
["Paracolpi a Spuntoni"] = {
348390,
},
["Soul Shard Cosmetic"] = {
348395,
},
["Rimozione Aura Azerite"] = {
348396,
},
["[DNT] Check Stage Positions"] = {
348397,
359438,
},
["[DNT] Exit Instance"] = {
348404,
348405,
},
["Chiave degli Occhi"] = {
348408,
},
["Artigianato Leggendario"] = {
348409,
},
["Ricordo di N'zoth"] = {
348416,
},
["Lamento Penetrante"] = {
348428,
445207,
},
["Copia Immagine"] = {
348429,
348430,
362419,
362420,
},
["Rimozione Frammento d'Anima"] = {
348431,
349021,
},
["[DNT] Orange Rune Pick Up"] = {
348435,
},
["Codice di Aggiramento: Helvete"] = {
348437,
},
["[DNT] Security Panel Trigger"] = {
348438,
},
["Codice di Aggiramento: Lys"] = {
348447,
},
["Codice di Aggiramento: Skog"] = {
348449,
},
["Codice di Aggiramento: Fryse"] = {
348450,
},
["Codice di Aggiramento: Morke"] = {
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
["Trappola di Fiammate"] = {
348456,
348460,
348461,
359261,
359487,
},
["Salto a Sinistra di Tachioni"] = {
348457,
},
["Salto a Destra di Tachioni"] = {
348458,
},
["Mina d'Anima"] = {
348462,
359110,
359111,
},
["Eruzione di Fiammate"] = {
348463,
356870,
},
["Manto Persistente di Ve'nari"] = {
348464,
348466,
},
["Capture Target Area Trigger"] = {
348469,
},
["Forza di Movimento Periodica"] = {
348470,
348471,
350147,
350148,
350149,
350150,
},
["Difensore Vigile"] = {
348472,
},
["Stretta del Tormento"] = {
348474,
350144,
350145,
350151,
},
["Rovina a Spuntoni"] = {
348475,
},
["Ritorno di Fiamma della Rianimazione Spettrofasica"] = {
348478,
},
["Sostituzione Animazione Inattiva"] = {
348480,
},
["Ascia Sbeccata"] = {
348482,
},
["Medaglione Annerito"] = {
348483,
348484,
348485,
},
["Lancio Barile di Polvere da Sparo"] = {
348499,
348500,
348501,
348502,
348705,
},
["Sigillo della Vendetta"] = {
348506,
348507,
},
["Martello Risonante"] = {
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
["Sanguisuga Piena di Sangue"] = {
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
["Teletrasporto: Scia Necrotica"] = {
348529,
},
["Teletrasporto: Piagafunesta"] = {
348531,
},
["Teletrasporto: Nebbie di Tirna Falcis"] = {
348533,
},
["Teletrasporto: Guglie dell'Ascensione"] = {
348535,
},
["Teletrasporto: L'Aldilà"] = {
348537,
},
["Teletrasporto: Profondità Sanguigne"] = {
348538,
},
["Elisir della Vita Rigenerante"] = {
348541,
348542,
348543,
},
["[DNT] Titan Console Display"] = {
348544,
},
["Globo del Ripristino"] = {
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
["Annullamento Colore Barra dell'Energia (Grigio)"] = {
348555,
},
["Borsa dei Grumyan"] = {
348560,
},
["Cocoribot"] = {
348561,
},
["[DNT] Note Stacks"] = {
348563,
},
["Lancio Bevanda"] = {
348566,
},
["Jazz"] = {
348567,
350319,
},
["Interludio Infinito"] = {
348568,
},
["Attivazione Spuntoni"] = {
348583,
},
["Uccisione: Vincolo dell'Anima con Plasmasogni"] = {
348589,
},
["Uccisione: Vincolo dell'Anima con Korayn"] = {
348590,
},
["Intermediario Schema degli Spuntoni"] = {
348598,
355110,
355527,
355531,
355532,
359193,
},
["Balzo del Nano"] = {
348601,
},
["Animum Marcio"] = {
348603,
348743,
},
["Colonna Fulminante"] = {
348609,
348610,
},
["Esplosione dell'Entroterra"] = {
348611,
348612,
348613,
},
["Martello Fedele"] = {
348614,
348615,
348616,
348657,
348658,
348659,
},
["[DNT] Bron Driver Record Aura"] = {
348624,
},
["Telesalto"] = {
348625,
},
["Tiro Dissacrante"] = {
348626,
348627,
350652,
356377,
356378,
356379,
},
["Rabdomanzia Stigia"] = {
348628,
},
["Visual (DNT)"] = {
348630,
},
["Aspirazione Stigia"] = {
348633,
348713,
348714,
},
["GGO - Test Spell - Shield"] = {
348637,
},
["Ritorno dei Dannati"] = {
348638,
},
["Broker Curator Teleport Impact [DNT]"] = {
348641,
},
["Dark Evocation Cosmetic"] = {
348651,
357954,
},
["Raccolta Frammento d'Anima"] = {
348652,
348653,
352196,
},
["Salto sul Piedistallo"] = {
348664,
},
["Intermission Spike Trap On Enter (DEPRECATED)"] = {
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
["Push Torment Chamber: Thrall"] = {
348732,
},
["Broker Curator MoveForce Reduction [DNT]"] = {
348741,
},
["Gorm da Guerra Malvagio"] = {
348769,
348770,
},
["Scheggia Glaciale"] = {
348774,
348777,
},
["Cosmetic Spawn Spell"] = {
348781,
},
["Valutazione Minaccia"] = {
348784,
},
["Ingresso nel Filatterio"] = {
348785,
352190,
354539,
},
["Barra dell'Energia della Rabbia"] = {
348786,
},
["Filatterio"] = {
348787,
348790,
352199,
},
["Protolucchetto Cantarico"] = {
348792,
365840,
366107,
},
["Uscita dal Filatterio"] = {
348794,
351923,
351924,
352194,
354591,
},
["Grandine Nera"] = {
348797,
348798,
432565,
432603,
432606,
},
["Scudoscuro Stigio"] = {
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
["Zattera da Pesca dei Tuskarr"] = {
348852,
348854,
},
["Summon: Fishing Raft [DNT]"] = {
348853,
},
["Latte di Foca Aromatico"] = {
348855,
},
["Incenso Ancestrale"] = {
348857,
},
["Pesca nel Sonno"] = {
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
["Coesione Necrotica"] = {
348867,
348873,
348880,
348883,
348886,
348887,
348889,
348890,
},
["Condotti"] = {
348869,
},
["Knockback All Nearby (Construction Site Spawn) [DNT]"] = {
348884,
},
["Dest Selector [DNT]"] = {
348888,
},
["Ingrandimento del Mirino d'Archibugio Estremo"] = {
348893,
},
["Mirino d'Archibugio Estremo"] = {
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
["Chitina Desolata"] = {
348904,
},
["Construction Finished [DNT]"] = {
348906,
},
["Semebrado Etereo"] = {
348908,
348909,
},
["Semebrado Glaciale"] = {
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
["Rimpicciolimento del Mirino d'Archibugio Estremo"] = {
348936,
348946,
},
["Extreme Scope Rifle (Visual Effect)"] = {
348954,
},
["Intro Phase 1 Conversation"] = {
348960,
},
["Granata di Schegge Incatenate"] = {
348963,
},
["Nido dei Vilfilatori"] = {
348964,
},
["Esplosione di Schegge Incatenate"] = {
348965,
348966,
348967,
348968,
},
["Nebbia Profetica"] = {
348971,
},
["Teletrasporto: Sale della Redenzione -> Sud"] = {
348975,
},
["Teletrasporto: Sale della Redenzione -> Nord"] = {
348976,
},
["Looted Antonement Crypt Key [DNT]"] = {
348982,
},
["Catene del Guerrafondaio"] = {
348985,
350415,
},
["Catena del Guerrafondaio"] = {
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
["[DNT] Vehicle Check"] = {
349016,
349018,
},
["Pulsante Offerta"] = {
349017,
},
["Pulsante Annullamento Offerta"] = {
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
["Giro di Chitarra"] = {
349026,
},
["Sguardo della Morte Titanico"] = {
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
["Trasportatore del Sito di Costruzione"] = {
349044,
},
["Controller: Gathering [DNT]"] = {
349045,
},
["Pavimento Ghiacciato"] = {
349050,
349053,
349139,
349150,
1236214,
},
["[DNT] Listened to Briefing"] = {
349052,
},
["Evocazione: Drago Meccanico"] = {
349062,
349078,
},
["[DNT] Portal Opened"] = {
349075,
},
["Portale: Tranquillien"] = {
349076,
},
["Granata Nullificatrice"] = {
349087,
},
["Gabbia d'Energia"] = {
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
["Radiosità Arcuata"] = {
349101,
},
["Eco delle Terretetre"] = {
349102,
},
["Ballo del Quac Quac"] = {
349103,
349633,
},
["Giravolta Potente"] = {
349104,
349635,
},
["Pugno d'Esultanza"] = {
349105,
349636,
},
["Camuffamento da Umano Elegante"] = {
349107,
365767,
},
["Tirarsi Indietro"] = {
349108,
},
["Gather: Check Materials [DNT]"] = {
349112,
},
["Teletrasporto!"] = {
349116,
366105,
},
["Gather: Turn In Materials [DNT]"] = {
349126,
},
["Discesa dal Drago Meccanico"] = {
349128,
349227,
349491,
},
["Salita sul Drago Meccanico"] = {
349129,
349224,
349489,
},
["Comparizione Visuale"] = {
349138,
},
["Dardo Radioso"] = {
349141,
},
["Trasporto Corda"] = {
349144,
},
["Trasporto Equipaggiamento da Pesca"] = {
349148,
},
["Corte di Sire Renard"] = {
349151,
349252,
},
["Summon: Lord Renard [DNT]"] = {
349153,
},
["Drago Meccanico"] = {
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
["Benedizione Sanguigna"] = {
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
["Lancio Brandistocco"] = {
349270,
},
["Brandistocco Pronto"] = {
349271,
},
["Preparazione Brandistocco"] = {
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
["Evocazione: Amalgama dell'Ira"] = {
349294,
},
["Gancio del Fischio del Vento"] = {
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
["Gancio della Corrente di Vento"] = {
349315,
},
["Baffizzazione!"] = {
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
["Guardia del Sito di Costruzione"] = {
349338,
},
["Anello della Determinazione"] = {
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
["Viaggio"] = {
349367,
349426,
},
["Potenziamento Campana"] = {
349396,
349453,
},
["Potenziatore di Traversata degli Alienatori"] = {
349397,
},
["Trasformazione Corruzione"] = {
349405,
},
["Catene del Dominio"] = {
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
["Evocazione: Salandria"] = {
349465,
},
["Addestramento Salandria"] = {
349466,
},
["Ping Vandellor"] = {
349468,
},
["Ping Salandria"] = {
349476,
},
["Anello Sinistro"] = {
349477,
349481,
},
["Banchetto Ingordo"] = {
349496,
349498,
349628,
349629,
350013,
},
["Proiettile di Vento"] = {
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
["Sterminatore del Sito di Costruzione"] = {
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
["Urto Disinfestante"] = {
349527,
349528,
},
["Cancel turalyon Moustache override [DNT]"] = {
349529,
},
["Calcio Disinfestante"] = {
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
["Avvio Conversazione"] = {
349551,
1265905,
},
["Possesso Scansionatore"] = {
349552,
},
["[DNT] Brew 2"] = {
349554,
},
["[DNT] Brew 3"] = {
349555,
},
["Propulsori del Drago Meccanico"] = {
349557,
349668,
},
["[DNT] Brew 4"] = {
349558,
},
["[DNT] Brew 5"] = {
349559,
},
["Egida della Protezione"] = {
349562,
372298,
403654,
},
["Cavalcatura Destriero"] = {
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
["Fischio del Vento di Winthorpe"] = {
349631,
349649,
},
["Consumo Ingordo"] = {
349637,
},
["Morsa della Fame"] = {
349653,
349658,
349663,
},
["Detonazione d'Azerite del Drago Meccanico"] = {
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
["Assolo di Sassofono"] = {
349771,
},
["[DNT] Vocal EAB"] = {
349772,
},
["[DNT] Trumpet EAB"] = {
349788,
},
["Scivolata con Tromba"] = {
349789,
},
["Rapporto di Valutazione"] = {
349793,
},
["GGO - Test - Line Attack"] = {
349795,
},
["Gran Consumo"] = {
349797,
349798,
349800,
349801,
349803,
349808,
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
["Parte di Centurione"] = {
349820,
349828,
349833,
},
["Pezzo di Costrutto"] = {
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
["[DNT] Note spawning"] = {
349827,
},
["Boost 2.0 [Hunter] - Grant Generic Hunter Pet"] = {
349836,
},
["Matrice della Barriera d'Energia"] = {
349839,
349841,
349913,
349930,
},
["Foreman Killed: Ping [DNT]"] = {
349842,
},
["Carica Necrotica"] = {
349845,
},
["Controllo Centuriano Sovraccarico"] = {
349846,
},
["Evocazione: Centurione Sovraccarico"] = {
349847,
349849,
},
["Summoned Necrotic Bulwark - Abandon Vehicle"] = {
349848,
},
["Evocazione: Baluardo Necrotico U.I"] = {
349851,
},
["Bocciolo d'Animum"] = {
349852,
350417,
350430,
350432,
350434,
},
["Ascensione a Passipuri"] = {
349853,
},
["DNT - Test Spell for Descriptions"] = {
349856,
},
["Copricapo dell'Influenza"] = {
349859,
},
["Delirio Stigio"] = {
349864,
},
["Mantenimento Anime"] = {
349870,
349871,
},
["Bacchetta da Rabdomante di Stigia"] = {
349872,
},
["Esplosione Completamente Carica"] = {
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
["Cono di Dolore A"] = {
349879,
},
["Cono di Dolore B"] = {
349880,
},
["Cono di Dolore C"] = {
349881,
},
["Cono di Dolore D"] = {
349882,
},
["[DNT] Rampart Loc 3"] = {
349883,
},
["Selettore Cono di Dolore"] = {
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
["Dislocazione Runica"] = {
349906,
},
["Globo del Tormento"] = {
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
["Pietra Runica Logora"] = {
349916,
349917,
351074,
},
["Evocazione: Assassini"] = {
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
["Protocollo di Flagellazione"] = {
349933,
349934,
349940,
349942,
},
["Bruffalo Nobile"] = {
349935,
},
["Play IGC: Bastion"] = {
349936,
349937,
349946,
},
["Svolazzina d'Ambra"] = {
349943,
},
["Forcina di Torio"] = {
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
["Fine della Battaglia di Selvarden"] = {
349960,
359263,
},
["Abbandono della Battaglia di Selvarden"] = {
349961,
},
["Ingresso nella Battaglia di Selvarden"] = {
349973,
351736,
},
["Tiro di Zerekriss"] = {
349975,
349990,
350014,
350130,
357186,
},
["Catene Trascinanti"] = {
349978,
349979,
355180,
356009,
356010,
356073,
358609,
358760,
},
["Inserimento Pagina"] = {
349982,
349983,
349984,
},
["Eruzioni Tormentate"] = {
349985,
352933,
},
["Protocollo di Sfiato"] = {
349987,
},
["Modificatore 1"] = {
349991,
},
["Modificatore 2"] = {
349992,
},
["Modificatore 3"] = {
349993,
},
["Modificatore Nemico 1"] = {
349994,
},
["Modificatore Nemico 2"] = {
349995,
},
["Nebbia Fitta"] = {
349998,
433026,
},
["Gloria di Rocca Celeste"] = {
350005,
},
["Abbattuto"] = {
350006,
350009,
},
["Mano Mozza di Gargolmar"] = {
350007,
},
["Anima Sprezzante"] = {
350011,
},
["Lama Eterna di Agatha"] = {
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
["Anima Frantumata"] = {
350034,
351229,
351230,
351231,
351232,
352066,
353069,
354002,
354004,
421873,
1221010,
},
["Sguardo Devastante di Arthura"] = {
350036,
350038,
350039,
350040,
355670,
356075,
},
["Nucleo d'Animum Esposto"] = {
350037,
},
["Coda per Sale del Contenimento"] = {
350042,
},
["Coda per Discesa Cremisi"] = {
350043,
},
["Coda per Cuore della Corruzione"] = {
350044,
},
["Animum Corrosivo"] = {
350045,
},
["Coda per Difesa di Dazar'alor"] = {
350046,
},
["Coda per Patto della Morte"] = {
350047,
},
["Coda per Vittoria o Morte"] = {
350048,
},
["Coda per Assedio di Dazar'alor"] = {
350049,
},
["Coda per La caduta dell'impero"] = {
350050,
},
["Coda per La forza dell'Alleanza"] = {
350051,
},
["Coda per Crogiolo delle Tempeste"] = {
350052,
},
["Coda per Gran Ricevimento"] = {
350053,
},
["Coda per Abissi dei Devoti"] = {
350054,
},
["Coda per Circolo delle Stelle"] = {
350055,
},
["Coda per Visione del Destino"] = {
350056,
},
["Coda per Sale della Devozione"] = {
350057,
},
["Coda per Dono della Carne"] = {
350058,
},
["Coda per Sogno a Occhi Aperti"] = {
350059,
},
["Macerie Antiche"] = {
350060,
350061,
350063,
},
["Lama degli Abiskorn"] = {
350065,
},
["Stretta della Malizia"] = {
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
["Assalto in Caduta di Aradne"] = {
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
["Annientamento Turbinante"] = {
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
["Scarica d'Agonia"] = {
350096,
350100,
350110,
350691,
},
["Catene della Dannazione"] = {
350101,
350102,
},
["Terminale"] = {
350103,
350563,
},
["Canto Funebre di Brynja"] = {
350104,
350107,
350109,
350111,
351139,
351142,
},
["Agente di"] = {
350105,
},
["Locus Penoso"] = {
350112,
350152,
},
["[NYI] Hot Streak"] = {
350113,
350115,
},
["Uccisore di Rattifauce"] = {
350116,
350590,
},
["Anima di un Arconte"] = {
350117,
350119,
},
["Precognizione"] = {
350124,
350135,
377360,
377362,
},
["Cosmetic - Slime Helmet"] = {
350125,
},
["Fantasmagorico"] = {
350127,
},
["Potere Fantasmagorico"] = {
350128,
},
["Tecnica Oscura"] = {
350129,
350131,
350133,
},
["Stendardo Piantato"] = {
350139,
},
["Sigillo della Presenza del Vuoto"] = {
350140,
},
["Egida Luminosa di Annhylde"] = {
350154,
350155,
350157,
350158,
355592,
355594,
},
["Difesa della Posizione"] = {
350156,
350194,
},
["Evocazione: Carrozza del Principe"] = {
350160,
},
["Carrozza del Principe"] = {
350161,
353343,
353352,
353359,
},
["Congiunzione Predestinata"] = {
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
["Fantaplasma Rubato"] = {
350177,
350257,
},
["Impatto Vigoroso di Daschla"] = {
350179,
350183,
350184,
350185,
},
["Restituzione Fantaplasma"] = {
350182,
350266,
359341,
},
["Rivivi il Ricordo"] = {
350186,
350187,
350192,
},
["Fantaplasma Instabile"] = {
350188,
},
["Barra dell'Energia del Tormento"] = {
350189,
},
["Evocazione: Ladro di Fantaplasma"] = {
350190,
350420,
},
["Assalto Imperituro"] = {
350202,
350205,
},
["Freccia Personale"] = {
350203,
},
["Taglio a Ripetizione"] = {
350206,
358644,
},
["Ossessione Maligna"] = {
350209,
},
["Anteprima Cono di Dolore"] = {
350210,
350214,
350215,
350216,
},
["Missile Cono di Dolore"] = {
350211,
},
["Clemente"] = {
350218,
350230,
352819,
353284,
354498,
},
["Gusciomagma"] = {
350219,
},
["Lumacone di Magma Liquido Caldo"] = {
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
["Missile nel Cielo"] = {
350227,
421646,
421661,
},
["Affrontami"] = {
350231,
350559,
350560,
458214,
},
["Pozione della Purificazione"] = {
350233,
350237,
},
["Toggle 20% Pass Notes (DNT)"] = {
350235,
350236,
},
["Anteprima Eco del Cono di Dolore"] = {
350244,
350245,
350246,
},
["Bobina Elettromagnetica Esaurita"] = {
350248,
},
["Rimuovirune"] = {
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
["Nucleo Elementale Puro"] = {
350252,
350262,
350263,
},
["Rituale dell'Annegato"] = {
350261,
},
["Rimozione Accumuli"] = {
350264,
350265,
},
["Protezione dell'Incantatore"] = {
350267,
350269,
},
["Trasformazione dei Giurafauce"] = {
350268,
},
["Phylactery Exclusion Target"] = {
350272,
},
["Glacial Spike Near Death Cosmetic"] = {
350273,
},
["Evocazione: Segugio d'Ombra Ferino"] = {
350274,
},
["Segugio d'Ombra Ferino"] = {
350275,
},
["Guscio Corazzato"] = {
350276,
448179,
},
["Conversione Helsvorn"] = {
350279,
},
["RSVP Permanente"] = {
350282,
},
["Detonazione Profonda"] = {
350283,
},
["[DNT] Attendant Hand Orb"] = {
350285,
},
["Canto della Dissoluzione"] = {
350286,
350287,
},
["Balzo Necrotico"] = {
350310,
},
["[DNT] Rampart Loc 4"] = {
350340,
},
["Massa Informe"] = {
350342,
350343,
357154,
},
["Cancel Vehicle Aura"] = {
350344,
355233,
355235,
},
["Ali di Rabbia"] = {
350365,
350374,
352756,
352757,
},
["[DNT] Rampart Loc 5"] = {
350376,
},
["Ritornello Riverberante"] = {
350385,
350462,
352752,
352753,
},
["Processione Dolorosa"] = {
350388,
350390,
},
["Scarica Frammentaria"] = {
350389,
350391,
350492,
},
["Nascosto alla Vista"] = {
350395,
362956,
},
["Artigianato Stigio"] = {
350398,
},
["Lingotto di Stigia"] = {
350399,
},
["Tradotto"] = {
350405,
350406,
},
["Riproduzione RCT"] = {
350410,
},
["Malogrido"] = {
350411,
350797,
350798,
351946,
357776,
},
["Verifica d'Energia"] = {
350412,
364918,
},
["[DNT] Eye Ping"] = {
350414,
},
["Cavalcata negli abissi: Aura Guardiana del Cavalluccio Marino Abissale"] = {
350416,
},
["Fase Incudine"] = {
350418,
},
["Evocazione: Rattofauce"] = {
350428,
350431,
},
["Caccia alle Uova di Teotar"] = {
350429,
},
["Egg 1: Quest Complete [DNT]"] = {
350435,
},
["Find Huln Credit [DNT]"] = {
350436,
},
["Connessione Recisa"] = {
350438,
350538,
1287587,
1292858,
},
["Egg 2: Quest Complete [DNT]"] = {
350439,
},
["Tempo Bonus"] = {
350441,
},
["Egg 3: Quest Complete [DNT]"] = {
350442,
},
["Egg 4: Quest Complete [DNT]"] = {
350443,
},
["Amplificazione d'Attacco"] = {
350444,
350445,
},
["Annullamento 350445"] = {
350446,
},
["Rifrazione d'Energia: Difesa"] = {
350450,
350513,
},
["Dipluovazia Eccellente"] = {
350451,
},
["Lenti Penetranti"] = {
350453,
350803,
358526,
},
["Sovraccarico Instabile"] = {
350457,
},
["[DNT] Soul Shader"] = {
350460,
},
["Potenziamento Trasformazione"] = {
350463,
352611,
357008,
},
["End Ritual [DNT]"] = {
350471,
},
["Lealtà di Celestja"] = {
350472,
356066,
356067,
356068,
},
["Moratoria"] = {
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
["Attivatori di Distanza"] = {
350477,
},
["Prossimità"] = {
350478,
350526,
350533,
},
["Vettore dell'Archivista"] = {
350479,
},
["Canalizzazione della Fauce"] = {
350480,
350696,
},
["Vincolo d'Essenza"] = {
350482,
350483,
350486,
355380,
355381,
},
["[DNT] Ride Drum Vehicle"] = {
350484,
},
["Reclamo Punteggio"] = {
350487,
},
["Malevolenza Persistente"] = {
350489,
350490,
},
["Obiettivo Completato"] = {
350493,
},
["[DNT] Relic Detector"] = {
350500,
},
["Speak with Khaliiq Credi [DNT]"] = {
350501,
},
["[DNT] Empower Soul"] = {
350512,
},
["Velocità Doppia"] = {
350517,
358974,
},
["Tormento Implacabile"] = {
350518,
350520,
354103,
354107,
354151,
354159,
355388,
355389,
355390,
355391,
358929,
358938,
358940,
358941,
410511,
410515,
410517,
},
["Signore del Terrore Infiltrato"] = {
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
["Ritorno al Fronte"] = {
350535,
},
["Frammenti del Destino"] = {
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
["Presidio della Necropoli"] = {
350547,
},
["Uccisione della Banshee"] = {
350552,
},
["Scheggia del Destino"] = {
350553,
350555,
357159,
},
["Richiamo dell'Eternità"] = {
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
["Cosmetic - Sleep (Zzz only) - Small Zs [Break on Movement/Combat]"] = {
350558,
},
["[DNT] Phicks Test Spell"] = {
350565,
},
["[DNT] Conversation Cancel"] = {
350566,
},
["Evocazione Immateriale"] = {
350571,
},
["Necessità di Strigliatura"] = {
350573,
},
["Possesso Secchio d'Acqua"] = {
350574,
},
["Prestatore d'Ossa"] = {
350575,
350576,
350577,
350578,
},
["Balzo della Banshee"] = {
350581,
},
["Scudo di Kleia"] = {
350582,
},
["[DNT] Soul Mirror"] = {
350584,
},
["[DNT] Wooden Explosion"] = {
350585,
},
["Occhi di Zerekriss"] = {
350587,
},
["Individuazione Inganno"] = {
350591,
},
["Completamento Missione: Giornaliera"] = {
350595,
359319,
},
["Evocazione: Alalacera"] = {
350599,
350600,
},
["Speak with Vashj Credit [DNT]"] = {
350601,
},
["Ping Flayedwing"] = {
350602,
},
["Forca Ardente"] = {
350603,
},
["Letargia Disperata"] = {
350604,
350606,
},
["Rivelazione del Signore del Terrore!"] = {
350609,
},
["Ping to Start RP [dnt]"] = {
350611,
},
["Annullamento Evocazione: Alalacera"] = {
350612,
},
["Richiamo Giurafauce"] = {
350615,
},
["Ferito Immortalmente"] = {
350616,
},
["[DNT] Ceremony Trigger"] = {
350619,
},
["Evocazione: Dolorasma B"] = {
350622,
},
["Evocazione: Dolorasma C"] = {
350623,
},
["Evocazione: Dolorasma D"] = {
350624,
},
["Chase with Danica (DNT)"] = {
350626,
350755,
},
["Theotar - Holidays [DNT]"] = {
350628,
},
["Nova dell'Agonia"] = {
350629,
},
["Conigliosità"] = {
350630,
},
["Aura Nova dell'Agonia"] = {
350632,
},
["Choice: Parasol [DNT]"] = {
350633,
},
["Tè Motivante di Teotar"] = {
350634,
},
["Choice: Why [DNT]"] = {
350635,
},
["Dredger Juggle Torch [DNT]"] = {
350638,
},
["PNG Giocoleria con Torce (Giocoleria)"] = {
350639,
},
["PNG Giocoleria con Torce II"] = {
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
["Marchiatura del Tormento"] = {
350647,
350648,
350736,
353746,
354293,
},
["[DNT] Instrument Rack Visuals"] = {
350651,
},
["Trombettista"] = {
350655,
},
["Sassofonista"] = {
350656,
},
["Barra dell'Energia del Dolorasma"] = {
350659,
},
["Rifornimento Responsabilità"] = {
350667,
},
["Aura di Perfidia"] = {
350671,
350672,
354439,
354440,
354441,
354475,
354535,
354632,
},
["Verifica d'Energia 100 Dolorasma"] = {
350673,
},
["Spawn Visual Spell"] = {
350677,
},
["Gruppo di Caccia ai Signori del Terrore"] = {
350683,
},
["Evocazione: Kael'thas"] = {
350684,
},
["Anima Commestibile"] = {
350685,
350686,
350688,
350697,
350699,
},
["Residuo di Stigia"] = {
350690,
},
["Evocazione: Baronessa Vashj"] = {
350693,
},
["[DNT] Kill Credit: Ceremony"] = {
350695,
},
["[DNT] Eye Bite Override"] = {
350698,
},
["Catene Potenziate"] = {
350702,
},
["Archiviazione"] = {
350704,
350705,
},
["Stato di Fuga"] = {
350706,
350770,
350948,
351958,
},
["[DNT] Credit: Rare Relic Analyzed"] = {
350707,
},
["Inizio Missioni Fase 2 dell'Archivista"] = {
350709,
},
["Corruzione Oziosa"] = {
350713,
351835,
},
["Inviato Diplomatico"] = {
350714,
},
["Viaggio Viscido"] = {
350715,
350716,
350718,
},
["Kevin"] = {
350719,
351050,
},
["Alfiere della Fiamma di Teotar"] = {
350722,
},
["Bile Crescente"] = {
350723,
350724,
},
["A Cavallo della Poltiglia"] = {
350725,
350728,
},
["[DNT] Ready Spotlight"] = {
350729,
352137,
},
["[DNT] Start Note Sequence"] = {
350730,
358024,
},
["Improvvisazione col Corno"] = {
350731,
359291,
},
["Schema d'Eliminazione"] = {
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
["Avanzata di Celestja"] = {
350745,
},
["Ali Legate"] = {
350748,
},
["Proiettile di Poltiglia"] = {
350749,
350750,
357013,
},
["Volo: Rocca Celeste"] = {
350751,
},
["Attendant Wounded Visual (DNT)"] = {
350757,
350955,
350956,
351154,
},
["Sguardo Annientante"] = {
350763,
350764,
351189,
351413,
351421,
},
["Forza dei Dannati"] = {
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
["Prosciugamento Val'kyr"] = {
350771,
},
["Send Event: Draka Leaves Loc 1 [DNT]"] = {
350774,
351046,
},
["Buttato Fuori!"] = {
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
["Tirannia Scatenata"] = {
350801,
358843,
},
["Energia Collassante"] = {
350804,
},
["Ultima Ora"] = {
350805,
350811,
350838,
350841,
350843,
},
["Miseria del Carceriere"] = {
350808,
350809,
352559,
355756,
},
["Miseria Dilagante"] = {
350816,
351827,
355753,
355754,
},
["Bottino Bonus: Essenza Oscurante"] = {
350818,
},
["Waygate Scene (DNT)"] = {
350821,
},
["Barriera Animatica"] = {
350824,
350825,
},
["Eco dell'Eternità"] = {
350826,
},
["Vincolo Mortale"] = {
350828,
351143,
351155,
354772,
},
["Anima Incorporea"] = {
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
["Echi del Dolore"] = {
350835,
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
["Raggio della Desolazione"] = {
350846,
350847,
355914,
358610,
},
["Evocazione: Winslow Swan"] = {
350848,
350879,
},
["Evocazione: Acchiappamosche"] = {
350849,
350883,
},
["Evocazione: Maestro delle Pustole Yetch"] = {
350850,
350881,
},
["Fiume di Anime"] = {
350851,
},
["Evocazione: Kearnen la Lama"] = {
350852,
350859,
},
["Evocazione: Pinna Tagliente"] = {
350853,
350886,
},
["Scossa d'Ultraluce"] = {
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
["Corsa di Velocità"] = {
350855,
},
["Manto della Banshee"] = {
350857,
},
["9.1 Maw Assault - Maldraxxus - Clean up Champion Quests (MDE)"] = {
350861,
},
["Vigore Maledetto"] = {
350865,
351307,
},
["Uccisore degli Sfidanti"] = {
350871,
350873,
},
["Teletrasporto: Exoramas"] = {
350874,
},
["[DNT] Sound Loop Intro"] = {
350878,
},
["Uccisore di Servitori"] = {
350880,
350882,
},
["Dissoluzione del Primus"] = {
350890,
},
["[DNT] Conversation Timing Aura"] = {
350891,
},
["Caccia con Khaliiq"] = {
350896,
350897,
},
["Occhio dell'Incisore"] = {
350899,
351414,
},
["Prosciugamento Incantamento"] = {
350900,
},
["Detonazione Ribollente"] = {
350907,
},
["[DNT] Ghost Timing Aura"] = {
350908,
},
["Unguento per Anime"] = {
350909,
350910,
350911,
356775,
356776,
},
["Furto Strumento"] = {
350915,
},
["Contusione della Sicurezza"] = {
350916,
359028,
},
["[DNT] Shield Visuals"] = {
350917,
},
["Campione della Morte"] = {
350918,
350930,
},
["Controllo delle Creature"] = {
350919,
350921,
},
["Reliquia del Progenitore"] = {
350920,
354492,
},
["Apparizione Effetti Ladro"] = {
350925,
},
["Prosciugamento del Fantaplasma"] = {
350928,
},
["Protezione Fantasmatica"] = {
350931,
},
["Varco della Fauce"] = {
350933,
354738,
355107,
470258,
472564,
472940,
},
["Apparizione Effetto"] = {
350934,
},
["Risveglio del Pettorale Corazzato d'Ossa"] = {
350935,
351433,
},
["Equipaggiamento Mnemonico"] = {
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
["Alla Goccia da Seduti"] = {
350939,
},
["Chiusura Varco"] = {
350941,
},
["Ve'nari Stealth Gauntlet (DNT)"] = {
350942,
},
["Alla Goccia"] = {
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
["Salvata"] = {
350963,
},
["Spike Pattern 03: Four Quadrants"] = {
350965,
},
["Spike Pattern 04: Cross and Inverse"] = {
350966,
},
["Canto Funebre del Terrore"] = {
351043,
351044,
},
["Suono di Dolore"] = {
351045,
},
["Assalto per Procura"] = {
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
["Disfatta della Poltiglia"] = {
351053,
},
["Riposizionamento Reliquie"] = {
351061,
},
["Rimozione dagli Scenari"] = {
351065,
},
["Impatto di Sfiato"] = {
351070,
},
["Mawsworn Troops (DNT)"] = {
351079,
},
["[DNT] Teleporter Visual"] = {
351085,
352548,
429341,
},
["Vincolo della Reliquia"] = {
351088,
},
["Impantanamento"] = {
351089,
351913,
351914,
351915,
351917,
},
["Persecuzione"] = {
351090,
363952,
366545,
366558,
},
["Cucitura Resiliente"] = {
351093,
351921,
351922,
},
["Frammentazione d'Energia"] = {
351095,
351096,
351098,
351099,
351101,
},
["Annullamento Evocazione: Kleia"] = {
351097,
},
["Phase Transition"] = {
351102,
351104,
},
["Bombardamento di Shuriken"] = {
351119,
351120,
351121,
351122,
},
["[DNT] Vehicle Channel"] = {
351128,
},
["Dono del Drago"] = {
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
["Codice del Vigore Rinnovato"] = {
351138,
},
["Spike Pattern 05: Columns Random Direction"] = {
351144,
},
["Insieme è Meglio"] = {
351146,
352498,
352527,
358879,
472357,
},
["Via del Devoto"] = {
351147,
352874,
352875,
352876,
},
["Nuova Risolutezza"] = {
351149,
352916,
352917,
352918,
},
["Richiamo Bruti"] = {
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
["Evocazione: Prima Creatura"] = {
351164,
},
["Inizio Seconda Ondata"] = {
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
["Lancia del Cuorsincero"] = {
351169,
351170,
351188,
351936,
356062,
356552,
356553,
358878,
},
["Portal Arrive (DNT)"] = {
351171,
357511,
},
["Bolvar Arrives (DNT)"] = {
351177,
},
["Assalto Sferzante"] = {
351178,
351179,
351181,
},
["Ferita Sferzante"] = {
351180,
},
["Spike Pattern 06: Rows Random Direction"] = {
351186,
},
["[DNT] Deny Aura"] = {
351192,
},
["Luce degli Alienatori Potenziata"] = {
351196,
},
["Sollevamento Forche"] = {
351203,
},
["Festa della Rivelazione di Chelra"] = {
351204,
},
["Nal'ragas"] = {
351207,
},
["Pulizia Festa della Rivelazione di Chelra"] = {
351208,
},
["Infuriato!"] = {
351211,
351243,
},
["Sofferenza Morente"] = {
351215,
351994,
},
["Replica del Tormento"] = {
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
["Sembianza"] = {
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
["Forgiatura Corno"] = {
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
["Trasporto Beni"] = {
351275,
},
["Darkmoon Dance Competition - Play Scene - Pro"] = {
351277,
},
["Darkmoon Dance Competition - Play Scene - Master"] = {
351278,
},
["Fauce"] = {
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
["Ira di Renathal"] = {
351285,
351693,
},
["Ping Prisoners (DNT)"] = {
351286,
},
["Rearm Aura Check"] = {
351289,
},
["Braci della Forgia"] = {
351293,
351300,
383912,
},
["Invio Evento di Gioco a Clone Generato"] = {
351294,
},
["Parasole Antifauce"] = {
351295,
},
["[DNT] Ping Nikolon"] = {
351297,
351302,
},
["[DNT] Permanent Feign Death - Protector"] = {
351299,
},
["Scena: Cameo di Mal'ganis"] = {
351303,
},
["Prima Tecnica"] = {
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
["Globo Decrepito"] = {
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
["Stile Litogeno"] = {
351329,
},
["Evocazione: Navrataal"] = {
351331,
},
["[DNT] Fractal Lore (Small)"] = {
351332,
},
["In Sella a Navrataal"] = {
351333,
},
["[DNT] Credit: Small Console Activated"] = {
351335,
},
["[DNT] Activate Console: Lore (Small, Random)"] = {
351336,
},
["Sedazione"] = {
351338,
431157,
},
["Azzeramento Danni da Caduta"] = {
351342,
397777,
},
["Scriba del Destino Rivelato"] = {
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
351968,
},
["Transferal (DNT)"] = {
351352,
},
["Evocazione: Globi Decrepiti"] = {
351353,
},
["Carry Fae Lamp [DNT]"] = {
351356,
352453,
},
["[DNT] Generic - Kyrian Ready Omni 50%"] = {
351361,
},
["Nuova Partita"] = {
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
["Marchio dei Cuorfreddo"] = {
351378,
},
["Marchio di Skoldus"] = {
351379,
},
["Marchio delle Stanze delle Fratture"] = {
351382,
},
["Rinascita Infuocata"] = {
351385,
},
["Marchio delle Forge dell'Anima"] = {
351390,
},
["Ping - Everlasting Flame"] = {
351395,
},
["Marchio di Mort'regar"] = {
351396,
},
["Marchio del Bastioni Superiori"] = {
351397,
},
["Bastone Spezzato"] = {
351398,
},
["Risentimento"] = {
351399,
355294,
382428,
388550,
},
["[DNT] Chain Pile Visual"] = {
351400,
},
["Protolucchetto Mezzonico"] = {
351405,
366042,
366106,
},
["Capobranco degli Spinatonante Insigne"] = {
351408,
},
["Actuate Lever on Staff"] = {
351411,
},
["Teleport to Floor"] = {
351418,
},
["Teletrasporto: Piano"] = {
351428,
352495,
},
["Cosmetic - Attack2HL (Target Parry)"] = {
351443,
},
["Teletrasporto del Flusso d'Animum"] = {
351448,
},
["Replica alla Prima Tecnica"] = {
351450,
},
["Focus Letargico"] = {
351452,
},
["Riavvio Partita"] = {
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
["Gioco dei Picchetti"] = {
351461,
},
["[DNT] Dominate"] = {
351463,
365010,
},
["Stunned [DNT]"] = {
351464,
},
["Molto Confuso"] = {
351465,
},
["In Sella al Centurione"] = {
351467,
351468,
},
["Aura della Fauce"] = {
351473,
},
["Benedizione dell'Anima Rapida"] = {
351486,
},
["Sorgenti di Speranza Eterna"] = {
351489,
353192,
},
["17° anniversario di WoW"] = {
351490,
},
["Luce sulla Via"] = {
351491,
352981,
},
["Detonazione del Centurione"] = {
351494,
351508,
},
["Signore del Terrore - Tavian"] = {
351501,
},
["Bubble Spell and Ping Allies"] = {
351515,
},
["Summon Boss Guardian"] = {
351526,
},
["Carica Sovrannaturale"] = {
351527,
351531,
351561,
},
["Lancio Rosa"] = {
351529,
},
["Heirmir Summon (DNT)"] = {
351530,
351532,
},
["Benedizione dell'Anima Resiliente"] = {
351534,
},
["Blessing of the Vengeful Soul [DEPRECATED]"] = {
351549,
},
["Colpi Riducenti"] = {
351550,
},
["Tiro Lungo d'Animum"] = {
351553,
351622,
},
["Pressione Pulsante sull'Impugnatura"] = {
351558,
},
["Credit - Odyn Informed [DNT]"] = {
351560,
},
["[DNT] Entered Room"] = {
351563,
353838,
},
["Bastone Spezzato 2"] = {
351566,
},
["Bastone Spezzato 3"] = {
351568,
},
["Fare di Tutto!"] = {
351569,
},
["Trucco di Baccaluna"] = {
351572,
351688,
351848,
352729,
353364,
},
["Signora del Terrore - Solivane"] = {
351573,
},
["Signore del Terrore - Nadras"] = {
351574,
},
["Anteprima di Replica del Tormento"] = {
351584,
351585,
351586,
351587,
},
["Ricettacolo del Tormento"] = {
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
["Bombardamento d'Animum"] = {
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
["Spuntoni Impalanti"] = {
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
["Forma di Dracthyr"] = {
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
["Danni Raggelati o Danni Contro Bersagli Congelati"] = {
351635,
},
["Sbrilloverme Perfetto d'Ametista"] = {
351636,
},
["[DNT] Generic Arbiter Vision Shader"] = {
351638,
},
["Rilascio Beni"] = {
351645,
},
["Nova d'Ultraluce"] = {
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
["Teletrasporto della Campana"] = {
351678,
},
["Borsa Instabile"] = {
351679,
351682,
367901,
367902,
},
["Invocazione del Destino"] = {
351680,
351685,
353044,
},
["Cicatrici del Destino"] = {
351690,
},
["[DNT] Stone Gorging"] = {
351691,
351692,
},
["Teletrasporto: Specchio 1A"] = {
351695,
},
["Mercante"] = {
351704,
352124,
393594,
1218097,
1262247,
1320449,
1331605,
},
["Heal Self Max (DNT)"] = {
351705,
430004,
},
["[DNT] Summon Bell Loc A"] = {
351707,
},
["Possesso Anima"] = {
351708,
},
["Teletrasporto: Specchio 1B"] = {
351709,
},
["[DNT] Summon Bell Loc B"] = {
351710,
},
["[DNT] Summon Bell Loc C"] = {
351711,
},
["Teletrasporto: Specchio 2A"] = {
351712,
},
["Teletrasporto: Specchio 2B"] = {
351713,
},
["Teletrasporto: Specchio 3B"] = {
351714,
},
["Teletrasporto: Specchio 4B"] = {
351715,
},
["Teletrasporto: Specchio 3A"] = {
351716,
},
["Leaving Scholar's Den (DNT)"] = {
351718,
},
["Teletrasporto: Specchio 4A"] = {
351720,
},
["Rinforzo: Inarrestabile"] = {
351721,
351722,
351725,
363245,
363246,
},
["Rigenerazione della Reliquia"] = {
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
["Gladiatore della Torre"] = {
351738,
},
["Rotazione Magica dell'Alienatore Potenziato"] = {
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
["Sempre Ora del Tè"] = {
351747,
353334,
},
["Antipasto di Vita"] = {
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
["Favori della Festa"] = {
351750,
354024,
359040,
401048,
401049,
},
["Maledizione del Residuo d'Anima"] = {
351753,
},
["Segnalatore della Matrice"] = {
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
["Marprofondo"] = {
351759,
},
["Guscio di Ghiaccio"] = {
351762,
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
["Nova Agonizzante"] = {
351779,
351787,
351794,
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
1224516,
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
["Trasferimento Protocollo di Sicurezza"] = {
351792,
},
["Visione Chiara"] = {
351793,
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
["Potenza Soprannaturale"] = {
351809,
},
["Inizio RTC: Morte Boss della Fauce"] = {
351819,
},
["End RTC: Maw Boss Death [DNT]"] = {
351820,
},
["Boss Dead [DNT]"] = {
351823,
},
["Incettatore d'Animum"] = {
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
["Abbinamento"] = {
351843,
},
["Hidden FX [DNT]"] = {
351846,
353054,
},
["Dinaratti Codalunga"] = {
351847,
},
["Manto Etereo"] = {
351849,
457022,
},
["Malattia dei Dinaratti"] = {
351850,
},
["Ethereal Cloak Button [DNT]"] = {
351851,
},
["Esplosione Dinaratti"] = {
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
["Portale d'Uscita del Filatterio"] = {
351860,
},
["Spaccapietra"] = {
351862,
357136,
357137,
357138,
357139,
414552,
},
["Misture Caotiche"] = {
351866,
},
["Ondata Ossessionante"] = {
351869,
351870,
352271,
354070,
359134,
},
["Assalti Prosciuganti"] = {
351871,
382258,
},
["Distruzione Vendicativa"] = {
351875,
352292,
352293,
},
["Lancia di Korayn"] = {
351878,
},
["Force Cast [DNT]"] = {
351879,
},
["Jump to Caster [DNT]"] = {
351880,
},
["Ira Tracciante"] = {
351881,
352005,
},
["Scatto Temporale"] = {
351896,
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
["Pelle Spinosa"] = {
351897,
},
["Rimozione Misture Caotiche"] = {
351898,
},
["Gallina del Fiume d'Anime"] = {
351899,
352919,
353996,
},
["Evocazione: Gatamatos"] = {
351900,
351901,
351906,
},
["Evocazione: Andira"] = {
351902,
},
["Ricompense"] = {
351903,
},
["In Scenario (DNT)"] = {
351904,
},
["Enter the Phylactery"] = {
351908,
},
["Ispezione Anima"] = {
351909,
351910,
},
["Anima Degna"] = {
351911,
},
["Appear (DNT)"] = {
351925,
},
["Tecnica Segreta di So'leah"] = {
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
["Portatore di Dolore"] = {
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
["Tubbins al Salvataggio!"] = {
351935,
},
["Summon: Gubbins [DNT]"] = {
351940,
},
["[DNT] In Market Tracking Aura"] = {
351943,
},
["Rompicapo a Scorrimento"] = {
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
["Bersaglio di Alto Valore"] = {
351956,
},
["Mazza in Carica"] = {
351959,
},
["Mazza Statica"] = {
351961,
358919,
},
["Primus Beam (DNT)"] = {
351963,
},
["Rituale della Corte dei Mietitori"] = {
351964,
},
["Jailer Beam (DNT)"] = {
351965,
},
["Energie Erratiche"] = {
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
["Riallineamento del Destino"] = {
351969,
353428,
357739,
},
["Bloodlet Tracker - Girs"] = {
351970,
},
["Tritatutto"] = {
351976,
},
["Sangue del Branco"] = {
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
["Credenziali False"] = {
351986,
351987,
},
["Tiro d'Ancora"] = {
351995,
352345,
},
["Offerta del Tè"] = {
351996,
},
["Tè dell'Ascensione di Teotar"] = {
351997,
},
["Medaglione dell'Ira"] = {
351999,
356125,
357453,
358534,
},
["[DNT] Client B - Zovaal's Cauldron"] = {
352001,
},
["Evocazione: Residui A"] = {
352006,
352007,
352008,
},
["Evocazione: Residui B"] = {
352009,
352010,
},
["Evocazione: Residui C"] = {
352011,
},
["Evocazione: Residui D"] = {
352012,
},
["Seamless Transfer to Scenario (DNT)"] = {
352015,
},
["Tormentatore dell'Anima"] = {
352016,
352037,
352074,
354165,
354166,
},
["Attivazione Nucleo d'Energia B"] = {
352017,
},
["Evocazione di Lava"] = {
352018,
},
["Salto alla Fine del Piedistallo"] = {
352024,
},
["Cosmetic - Fireball Always misses"] = {
352050,
},
["Impeto Necrotico"] = {
352051,
362778,
394698,
},
["Palle Chiodate"] = {
352052,
358989,
359400,
359495,
},
["Active Energy Core A Player Trigger"] = {
352053,
},
["Protocollo di Guardia"] = {
352054,
354245,
355165,
},
["Terra di Xandria"] = {
352056,
},
["Push Cash"] = {
352058,
},
["Cloud Visual (DNT)"] = {
352064,
},
["Adunata dei Soldati"] = {
352068,
352078,
1221759,
1221761,
1221789,
},
["Cancel Active Energy Core Trigger Player"] = {
352071,
},
["Telaio dei Destini"] = {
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
["Ascensore Verso l'Alto"] = {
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
["Credenziali Passabili"] = {
352081,
352091,
},
["Pustole Tremanti"] = {
352086,
},
["Exit Arena (DNT)"] = {
352087,
},
["Enter Arena (DNT)"] = {
352089,
},
["Marcia dei Reietti"] = {
352090,
352092,
352094,
352096,
352899,
352900,
352901,
359354,
},
["Volo Radente dei Kyrian"] = {
352093,
352111,
},
["Potenziamento di Torgast"] = {
352101,
},
["Traccia Viscosa"] = {
352108,
352427,
},
["Manovre Ondeggianti"] = {
352109,
352561,
352562,
},
["Melmina di Kevin"] = {
352110,
352500,
358127,
},
["Ripresa di Massa"] = {
352112,
},
["Libero dal Tormento"] = {
352113,
352114,
},
["Travestimento Debole"] = {
352115,
},
["Giavellotto d'Animum"] = {
352116,
352117,
},
["Perseveranza Potenziata"] = {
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
["Beni Commerciali"] = {
352123,
},
["Opale Smussato"] = {
352125,
},
["Stoffa Logora"] = {
352127,
},
["Pane Raffermo"] = {
352128,
1280854,
},
["Spezie Economiche"] = {
352129,
},
["Tonico Danneggiato"] = {
352130,
},
["Martello da Guerra Spaccato"] = {
352131,
},
["Diario Consumato"] = {
352132,
},
["Tamburo Comune"] = {
352133,
},
["Teschio Polveroso"] = {
352134,
},
["Grido della Banshee"] = {
352141,
352142,
352143,
352144,
352147,
355935,
357330,
358023,
358026,
},
["Sfogo d'Aria"] = {
352157,
352982,
},
["Fuori!"] = {
352159,
},
["Volo di Shadowlands"] = {
352177,
},
["[DNT] Wrapper Phase 2"] = {
352178,
},
["Cosmetic - Sit and Chug (DNT)"] = {
352179,
},
["Nucleo Forgiato tra le Fiamme"] = {
352181,
},
["Spettrometro del Bagliore dell'Anima"] = {
352186,
352938,
352939,
352940,
358379,
},
["Ricalibrazione Reattiva"] = {
352187,
352789,
352790,
352791,
352792,
},
["Acceleratore d'Animum Effusivo"] = {
352188,
353248,
353349,
360277,
},
["All'Interno del Filatterio"] = {
352191,
},
["[DNT] Teleport to Spires of Ascension"] = {
352193,
},
["Portal from Skyhold to Oribos (DNT)"] = {
352197,
},
["[DNT] Cancel Dummy Aura"] = {
352200,
},
["Sacca Strapiena"] = {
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
["Rivelazione di Mal'Ganis"] = {
352207,
},
["Got Newly Forged Horn (DNT)"] = {
352210,
},
["Miscela Terrificante"] = {
352214,
352216,
352220,
352238,
352257,
352258,
352269,
355155,
},
["Urla dei Tormentati"] = {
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
["Urto Torturato"] = {
352223,
358328,
},
["Uscita Scenario del Primus"] = {
352224,
},
["Postura da Guardiano"] = {
352226,
},
["Nathrezim - Abbandono"] = {
352227,
},
["Carriola del Tè"] = {
352228,
352294,
},
["Rovina Instabile"] = {
352229,
352234,
363249,
},
["Anima Condannata"] = {
352231,
352233,
363250,
363251,
},
["Dragone dell'Anima"] = {
352245,
352246,
361261,
362921,
362922,
},
["Soulbind Trait [DNT]"] = {
352247,
},
["Sconfitta di Mal'Ganis"] = {
352253,
354213,
354221,
},
["Evocazione: Marileth"] = {
352254,
352255,
},
["Select Conversation [DNT]"] = {
352256,
369108,
},
["Rituale del Dolore"] = {
352259,
352262,
352264,
352265,
},
["Ping: Kill Credit [DNT]"] = {
352261,
353950,
},
["Cure di Prima Classe"] = {
352270,
352273,
},
["Rimozione Evocazioni"] = {
352272,
},
["Consegna di Prima Classe"] = {
352274,
},
["Legione di Pietra"] = {
352275,
},
["Move to Front of Primus (DNT)"] = {
352277,
},
["Forte di Cuore"] = {
352280,
},
["Bind Val'kyr to Ilskahorn (DNT)"] = {
352281,
},
["Forte di Testa"] = {
352282,
},
["Parasole da Battaglia di Gubbins"] = {
352285,
},
["Surprised [dnt]"] = {
352286,
},
["Ping Gubbins [DNT]"] = {
352287,
},
["Chiamata di Chufa"] = {
352289,
},
["Prova di Degustazione"] = {
352295,
},
["Interact (Summon Temel) [DNT]"] = {
352297,
},
["Missione di Temel"] = {
352299,
},
["Veleno di Sangue di Gorm"] = {
352302,
},
["[DNT] Inside Boss Death Plane"] = {
352305,
362387,
366747,
},
["Mano di Bahmethra"] = {
352309,
},
["Vincoli di Bahmeht"] = {
352310,
},
["Cono d'Animum"] = {
352315,
},
["Credit - Ve'nari Consulted About Maw [DNT]"] = {
352324,
},
["Ve'nari Consulted Conversation [DNT]"] = {
352326,
},
["Fiamme della Forgia dell'Anima"] = {
352327,
352331,
355707,
355709,
},
["[DNT] Learn Bananas"] = {
352329,
},
["Soggiogato!"] = {
352335,
},
["TALK TO sTONEWRIGHT cREDITt [DNT]"] = {
352339,
},
["Dardo Valoroso"] = {
352347,
},
["Massacro dei Dannati"] = {
352348,
},
["Dama Maledetta"] = {
352351,
},
["Ping Ve'nari Debug (DNT)"] = {
352352,
},
["[DNT] Incoming Appearance"] = {
352353,
},
["Ira Imperitura"] = {
352355,
354848,
},
["Missile: Ground [DNT]"] = {
352359,
},
["Presenza delle Forge dell'Anima"] = {
352360,
},
["Tocco e Rilascio"] = {
352361,
},
["Presenza dei Cuorfreddo"] = {
352364,
},
["Pelle di Pietra Rigenerante"] = {
352365,
352802,
},
["Passi Evasivi"] = {
352366,
354050,
354051,
354052,
},
["Forma Fasica"] = {
352367,
},
["Residuo dei Tormenti Dimenticati"] = {
352368,
352571,
352573,
352575,
352576,
352578,
352579,
},
["Passaggio per la Chiave dello Scudo"] = {
352369,
352412,
},
["Passaggio della Chiave dello Scudo"] = {
352370,
},
["Difetto Fatale"] = {
352373,
354053,
354054,
},
["Unstable Energy Trigger A"] = {
352376,
},
["Presenza di Mort'regar"] = {
352377,
},
["Residuo: Vigore dei Bastioni Superiori"] = {
352382,
352384,
352473,
353651,
353653,
353654,
353655,
353657,
},
["Attivazione Nucleo d'Energia"] = {
352383,
},
["Vincolo Energizzante"] = {
352385,
},
["Energia Radiosa"] = {
352386,
352394,
},
["Residuo: Echi di Mort'regar"] = {
352387,
352389,
352491,
353668,
353671,
353672,
353673,
353674,
},
["Presa del Torturatore"] = {
352388,
352425,
},
["Detonazioni della Fenditura"] = {
352390,
352393,
355331,
},
["Chiamata a Raccolta dei Supervisori"] = {
352391,
},
["Residuo: Calore della Forgia dell'Anima"] = {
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
["Rampino Modificato"] = {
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
["Preservazione Peccaminosa"] = {
352405,
352882,
},
["Tattiche di Intimidazione"] = {
352415,
353210,
353211,
},
["Carica a Salto di Aldalil"] = {
352416,
},
["Presenza sul Campo di Battaglia"] = {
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
["Kill Credit: Poison Enemy [DNT]"] = {
352428,
},
["Minuscolo Elementale della Posta in Busta"] = {
352429,
352436,
352452,
352540,
},
["Blocker: Already Poisoned [DNT]"] = {
352434,
},
["Lancio di Maldraxxus"] = {
352438,
357780,
},
["Vestigia delle Origini"] = {
352439,
352443,
352444,
352445,
},
["Lancio Occasionale"] = {
352440,
},
["Spezzagambe della Caccia Selvaggia"] = {
352441,
},
["Corona di Fiori del Dragatore"] = {
352442,
},
["Rivestimento Viscoso"] = {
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
["Festa a Sorpresa!"] = {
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
["Dono di Benvenuto Personalizzato di Baccaluna"] = {
352460,
352642,
},
["Dono di Benvenuto di Baccaluna"] = {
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
["Adunata dei Sopravvissuti"] = {
352502,
352857,
352861,
},
["Cuori Vincolati"] = {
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
["Ira di Kevin"] = {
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
["Aiuto di Kevin"] = {
352536,
},
["[DNT] Ire Visual"] = {
352537,
},
["Second Anima Trail (DNT)"] = {
352539,
},
["Crescita Puzzolo"] = {
352541,
},
["Cresciuto"] = {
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
["Aggiunta Apparizione"] = {
352557,
},
["Concludere in Bellezza"] = {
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
["Carica in Avanti"] = {
352581,
1216784,
1216790,
1216791,
1216792,
1216793,
},
["Evocazione: Tal-Galan"] = {
352582,
},
["Bastone di Niya"] = {
352583,
},
["Rifornimenti del Rituale"] = {
352585,
352586,
354826,
355195,
},
["Evocazione: Kah-Rev"] = {
352587,
},
["Rovina Eterna"] = {
352588,
455585,
},
["Raffica della Sentinella"] = {
352592,
352593,
},
["Scatto d'Ira Potenziato"] = {
352595,
352596,
},
["Evocazione: Tal-Yor"] = {
352597,
352598,
},
["Evocazione: Tal-Rahl"] = {
352599,
352600,
},
["Potere Inspiegabile"] = {
352601,
352602,
352603,
352604,
352605,
352606,
},
["Scena Rivelazione di Vashj"] = {
352608,
},
["Ora di Festeggiare"] = {
352609,
352618,
},
["Incantevole"] = {
352610,
352619,
},
["Vista Perfetta"] = {
352612,
},
["Animale da Palcoscenico"] = {
352613,
352620,
},
["Quattrocchi"] = {
352614,
352621,
},
["Aspetto Impeccabile"] = {
352615,
352622,
},
["Una Lettura Leggera"] = {
352616,
352623,
},
["All'Ultimo Grido"] = {
352617,
352624,
},
["Ping Gorm: Eat Me! [DNT]"] = {
352625,
},
["Siphon Fury (DNT)"] = {
352626,
},
["Consumo Cadaveri"] = {
352627,
},
["Kill Credit: Eat Corpse [DNT]"] = {
352629,
},
["Gorm Chains [DNT]"] = {
352630,
},
["Missile del Tormento A"] = {
352633,
352637,
},
["Missile del Tormento B"] = {
352634,
352638,
},
["Missile del Tormento C"] = {
352635,
352639,
},
["Missile del Tormento D"] = {
352636,
352641,
},
["Ritual Set up Credit [DNT]"] = {
352643,
},
["Ritual ready to Start Credit [DNT]"] = {
352644,
},
["Collaborazione al Rituale"] = {
352647,
},
["Trigger Tyrande Combat"] = {
352648,
},
["Centracuori della Guardaboschi"] = {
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
["Cosmetic Pursuit Beam"] = {
352659,
},
["Attack Sentry Creature Visuals"] = {
352661,
},
["Scena Rivelazione di Vashj Completata"] = {
352662,
},
["Fuoco della Sentinella"] = {
352664,
352665,
365305,
365307,
385501,
385517,
385524,
},
["Visione dei Mietitori"] = {
352669,
},
["Collect Sigil Credit [DNT]"] = {
352670,
},
["Cover Spell (DNT)"] = {
352673,
1290608,
},
["Ping Rescuees (DNT)"] = {
352675,
},
["Crescita Bubbo"] = {
352679,
},
["Crescita Radicio"] = {
352680,
},
["Crescita Strisciolo"] = {
352681,
},
["Crescita Bluo"] = {
352682,
},
["Crescita Ombro"] = {
352683,
},
["Summon: Shadow [DNT]"] = {
352685,
352706,
},
["Summon: Goo Goo [DNT]"] = {
352686,
352707,
},
["Summon: Roots [DNT]"] = {
352687,
352708,
},
["Summon: Creep [DNT]"] = {
352688,
352709,
},
["Summon: Bubbles [DNT]"] = {
352689,
352710,
},
["Ping Guardians (DNT)"] = {
352693,
},
["Carica della Lama Runica"] = {
352696,
},
["Boss Spawn Conversation [DNT]"] = {
352701,
},
["Intervento Connesso"] = {
352703,
352754,
},
["Reindirizzamento Incidentale"] = {
352705,
},
["Air Battle [DNT]"] = {
352721,
358743,
358756,
375228,
},
["Area Trigger: Circle Ground [DNT]"] = {
352722,
376695,
400058,
400060,
403258,
406338,
406350,
406383,
406384,
},
["Turn in Gorm [DNT]"] = {
352723,
},
["Dark Ascended Conversation"] = {
352726,
},
["Bubbles [DNT]"] = {
352727,
},
["Soul Devourer Conversation [DNT]"] = {
352730,
},
["Dreadbark Elder Conversation [DNT]"] = {
352731,
},
["Intercessor Conversation [DNT]"] = {
352732,
},
["Malleus Conversation [DNT]"] = {
352733,
},
["Deadsoul Mass Conversation [DNT]"] = {
352735,
},
["Ectoplasmic Devourer Conversation [DNT]"] = {
352736,
},
["Open Vault (DNT)"] = {
352739,
},
["Segugio Oscuro Imperituro"] = {
352742,
},
["Evocazione: Dita Animate"] = {
352745,
352746,
352750,
352751,
352758,
352759,
},
["Brace della Forgia dell'Anima"] = {
352748,
352755,
352767,
354557,
358540,
},
["Mani Aggiuntive"] = {
352760,
352761,
1255591,
},
["Brace Esplosiva"] = {
352768,
1242010,
1246574,
},
["[DNT] Summon Wild Hunt Guardian"] = {
352775,
352777,
352784,
352785,
},
["[DNT] Base Titanic Gaze Vis"] = {
352776,
},
["Sogni a Occhi Aperti"] = {
352779,
353477,
358122,
},
["Sogni Subdoli"] = {
352782,
353472,
},
["Indagatore dei Sogni"] = {
352786,
353353,
353354,
},
["Pietra della Fenditura Sbilanciata"] = {
352788,
352795,
352915,
353628,
354799,
},
["Turbinio di Braci"] = {
352793,
},
["Placato"] = {
352794,
361217,
456858,
},
["Maw Blast (DNT)"] = {
352797,
352801,
},
["Uscita dalla Fenditura"] = {
352798,
355691,
},
["Imboscata dei Vorkai"] = {
352800,
353077,
353138,
353733,
353773,
},
["Quest Launch - Focusing the Eye [DNT]"] = {
352804,
},
["Stratagemma della Caccia Selvaggia"] = {
352805,
353254,
353286,
353793,
},
["Euforia della Caccia"] = {
352806,
353203,
},
["Tempo Scaduto"] = {
352808,
},
["Vincoli di Fratellanza"] = {
352810,
},
["Spectral Attendant [DNT]"] = {
352815,
},
["[DNT] Fornitura Chiave del Potere"] = {
352816,
},
["Trucco di Baccaluna: Rimpicciolimento"] = {
352817,
},
["Trucco di Baccaluna: Ingrossamento"] = {
352818,
},
["Scholar Illusion [DNT]"] = {
352821,
353061,
},
["Teletrasporto di Tal-Galan"] = {
352822,
},
["Scholar Casting FX [DNT]"] = {
352825,
352851,
},
["Globo dell'Esame"] = {
352827,
},
["[DNT] Guard Stand"] = {
352828,
},
["Intrappolato dal Velo"] = {
352829,
},
["Trasporto Bottons"] = {
352832,
},
["Bolvar Discussion (DNT)"] = {
352835,
},
["Imprigionamento Anima"] = {
352838,
358227,
},
["Raccolta Delicata"] = {
352839,
},
["Ombra in Maturazione"] = {
352841,
},
["Imprigionamento Anime"] = {
352847,
352850,
},
["Detonazione d'Annegamento"] = {
352849,
},
["Moriaz la Rossa"] = {
352853,
},
["Cosmetic - Helya Casting"] = {
352855,
},
["Cosmetic - Primus Casting"] = {
352856,
},
["Riuniti di Nuovo"] = {
352859,
},
["Bottons"] = {
352860,
},
["Bottino del Rivale Liberato"] = {
352862,
355026,
355033,
355036,
355040,
},
["Bottino del Combattente Liberato"] = {
352863,
355028,
355034,
355037,
355042,
},
["Bottino dello Sfidante Liberato"] = {
352866,
355025,
355031,
355035,
355038,
},
["Bottino del Gladiatore Liberato"] = {
352867,
},
["Morso Oltremisura"] = {
352868,
},
["Bottino del Duellante Liberato"] = {
352869,
},
["Completo della Melmina"] = {
352870,
},
["[DNT] Summon Uther"] = {
352873,
},
["Runecarver Returns (DNT)"] = {
352877,
},
["Docile"] = {
352880,
},
["Teach Taxi Node (DNT)"] = {
352889,
},
["Keeper's Respite Meeting (DNT)"] = {
352890,
},
["Piano 2"] = {
352895,
},
["Piano 3"] = {
352896,
},
["Piano 4"] = {
352897,
},
["Piano 5"] = {
352898,
},
["I Can Drain This Devourer [DNT]"] = {
352904,
},
["9.1 Soul River - FX - Chicken - Terragrue - Aura - EZ"] = {
352913,
},
["[DNT] Maw Blast Instakill"] = {
352920,
},
["[DNT] Maw Fire Instakill"] = {
352922,
},
["Cornolesto Celeste"] = {
352926,
},
["Raccolta Magma"] = {
352934,
352935,
352945,
},
["Imperterrito"] = {
352937,
352941,
352942,
352943,
352944,
355332,
},
["Autoripristino"] = {
352946,
352947,
352948,
},
["Ottimi Riflessi"] = {
352949,
354590,
},
["Trappola con Filo Spinato"] = {
352953,
},
["Risoluzione"] = {
352954,
352955,
352956,
352957,
352958,
},
["Sintonia d'Animum"] = {
352959,
352960,
},
["Assassino d'Élite"] = {
352961,
352963,
352964,
},
["Immischiarsi col Destino"] = {
352966,
352967,
352968,
356164,
},
["Saccheggiatore d'Animum"] = {
352972,
355374,
355375,
355626,
},
["Eroe dei Punti"] = {
352973,
},
["Nova Potenziata"] = {
352975,
358000,
},
["Chapter 3 Notes (DNT)"] = {
352983,
},
["Potenziato degli Elementi"] = {
352985,
},
["Eye of the Jailer Personal Phase (DNT)"] = {
352992,
},
["Ombra di Baccaluna"] = {
352995,
353055,
353056,
},
["Maw Wall [DNT]"] = {
352996,
},
["Play RTC: TEMP Helya Conversation (DNT)"] = {
353008,
},
["Play RTC: TEMP Helya Message (DNT)"] = {
353009,
},
["Play RTC: TEMP Helya (DNT)"] = {
353010,
},
["Credit - Ilskahorn Used  [DNT]"] = {
353011,
},
["Blow Ilskahorn [DNT]"] = {
353013,
},
["Meccanismo Vigoroso"] = {
353016,
353017,
},
["Periodic Push - Overhearing Here (DNT)"] = {
353018,
},
["Periodic Push - Birds of a Feather (DNT)"] = {
353019,
},
["Ping Maldraxxi Troop 1 (DNT)"] = {
353020,
},
["Ping Maldraxxi Troop 2 (DNT)"] = {
353021,
},
["Maldraxxi Troop Chatter [DNT]"] = {
353022,
},
["Wrath of Odyn Creation (DNT)"] = {
353024,
},
["Wrath of Odyn Creation Visuals (DNT)"] = {
353025,
},
["[DNT] Revendreth Anima"] = {
353026,
353027,
},
["Courier from Oribos to Skyhold (DNT)"] = {
353028,
},
["Periodic Push - Focusing the Eye (DNT)"] = {
353029,
},
["Summon Hostile"] = {
353031,
},
["Evocazione: Studioso Roh-Suir"] = {
353034,
},
["Mangiatore di Anime del Gladiatore Liberato"] = {
353036,
},
["Pioggia di Stelle Cosmica"] = {
353038,
353062,
360890,
360892,
360893,
360894,
360896,
},
["Combat Phase Aura"] = {
353039,
},
["Torment Missile Garrosh"] = {
353046,
},
["Torment Missile B"] = {
353047,
},
["Torment Missile C"] = {
353048,
},
["Torment Missile D"] = {
353049,
},
["Start RTC: Allies Captured [DNT]"] = {
353050,
},
["End RTC: Allies Captured [DNT]"] = {
353051,
},
["Memorial Interact"] = {
353052,
},
["Memorial Interact 2"] = {
353053,
},
["Maintain Summon: Scholar Roh-Suir"] = {
353057,
},
["Claustrofobico"] = {
353059,
353060,
363708,
},
["Claustrofobia"] = {
353066,
1301310,
1301565,
1301929,
1301931,
1301932,
1301933,
},
["Trappola Tagliente"] = {
353067,
353068,
},
["Razzia degli Impauriti"] = {
353070,
},
["Cosmic Starfall"] = {
353074,
},
["Quest Tracker Ve'lor"] = {
353078,
},
["Pressione del Pulsante"] = {
353088,
},
["Armato - Guadagno di Potenza"] = {
353089,
},
["Colpo in Testa"] = {
353092,
},
["Pulsante Pronto"] = {
353095,
353558,
},
["Leva Pronta"] = {
353096,
353559,
},
["Colpo Pronto"] = {
353097,
353560,
},
["Assalto Anestetizzante"] = {
353100,
413538,
416809,
},
["Devotion Aura"] = {
353101,
},
["Schianto della Valigetta"] = {
353104,
},
["Credit - Eye of the Jailer Defeated  [DNT]"] = {
353112,
},
["Ride with Danica to Korthia (DNT)"] = {
353113,
},
["Preservare la Natura"] = {
353114,
362486,
},
["Marea Vivente"] = {
353115,
},
["Formula Potenziante"] = {
353118,
},
["Tanatofobia"] = {
353119,
353121,
355712,
355714,
},
["Insensibile"] = {
353120,
},
["Execution Order"] = {
353125,
},
["[DNT] Debug all Spikes up"] = {
353126,
355112,
},
["[DNT] Debug all Spikes down"] = {
353127,
},
["Arcanosfera"] = {
353128,
353129,
353132,
361382,
361383,
361384,
397622,
397623,
397624,
397689,
397690,
397693,
397694,
397697,
397698,
},
["Detonazione Restrittiva"] = {
353133,
},
["Salvataggio Prigioniero"] = {
353135,
},
["Restraining Blast"] = {
353136,
},
["Summon Defiance Acolyte"] = {
353137,
},
["[DNT] Final Battle"] = {
353140,
},
["Summon: Bonesmith Heirmir [DNT]"] = {
353142,
},
["Taccheggiatore"] = {
353145,
353146,
353164,
353165,
353168,
353169,
353170,
353208,
355430,
355431,
},
["Maintain: Bonesmith Heirmir [DNT]"] = {
353148,
},
["Riallineamento: Senso Orario"] = {
353149,
358123,
},
["Riallineamento: Sento Antiorario"] = {
353150,
},
["[DNT] Vehicle Record"] = {
353152,
},
["Summon: Lord Herne [DNT]"] = {
353153,
},
["Maintain: Lord Herne [DNT]"] = {
353154,
},
["Summon: Margrave Sin'dane [DNT]"] = {
353156,
},
["Maintain: Margrave Sin'dane [DNT]"] = {
353157,
},
["Summon: Thiernax [DNT]"] = {
353158,
},
["Maintain: Thiernax [DNT]"] = {
353159,
},
["Frammento del Destino"] = {
353160,
353162,
353179,
353182,
353507,
},
["[DNT] Summon Rune - Orange"] = {
353161,
},
["[DNT] Summon Plaguey"] = {
353163,
353166,
},
["A Caccia con Huln"] = {
353171,
353172,
},
["Reached Boss Area [DNT]"] = {
353173,
359129,
},
["Nebbia Stigia"] = {
353174,
353175,
353183,
355595,
356653,
},
["Boss Killed [DNT]"] = {
353177,
},
["Remove All Guardians [DNT]"] = {
353180,
},
["Pace Mistica"] = {
353181,
353331,
},
["Archivist Ritual Position [DNT]"] = {
353185,
},
["Comando di Piaghetto"] = {
353186,
},
["Piaghetto"] = {
353187,
},
["Sintonizzazione Bastone Guida"] = {
353188,
},
["Ritual Participation [DNT]"] = {
353190,
374745,
391223,
},
["Destino Improvvisato"] = {
353193,
353194,
353195,
},
["Catene Superiore Destra del Guerrafondaio"] = {
353199,
},
["Cosmetic Chain Trigger"] = {
353200,
353437,
353438,
353439,
},
["Illusione Distraente"] = {
353201,
},
["Abominietto"] = {
353204,
},
["Empowering the Lodestaff, NPC [DNT]"] = {
353205,
},
["Piccolo Abominio"] = {
353206,
},
["Empowering the Lodestaff, NPC - Large [DNT]"] = {
353207,
},
["Empowering the Lodestaff Cancel"] = {
353212,
},
["Broker Carry Box Aura"] = {
353213,
},
["Calcafauce Originale"] = {
353214,
},
["[DNT] Summon Rune - Yellow"] = {
353216,
},
["[DNT] Summon Rune - Blue"] = {
353217,
},
["[DNT] Summon Rune - Purple"] = {
353218,
},
["Relocate"] = {
353219,
},
["Colpo di Tamburo"] = {
353221,
},
["[DNT] Kill Credit: Infected"] = {
353222,
},
["Bombardamento dei Silfidi"] = {
353228,
},
["Dragone dell'Etere Infuso"] = {
353230,
},
["Cosmetic - Sit (WASit02) - RZN"] = {
353235,
},
["Read Book Credit [DNT]"] = {
353239,
353240,
353241,
353246,
},
["[DNT] Korthia - Sound Squisher"] = {
353249,
},
["[DNT] Weakened"] = {
353250,
},
["[DNT] Already Infected"] = {
353251,
},
["Incudine Vigorosa di Daschla"] = {
353253,
355854,
},
["Controllo dell'Aquilon"] = {
353257,
},
["Rally the Troops (DNT)"] = {
353258,
},
["[DNT] Teleport: Broker Camp"] = {
353261,
},
["Campo di Comunicazione Consentita"] = {
353262,
353340,
},
["Meccaliante del Maestro del Cartello"] = {
353263,
},
["Meccaliante dell'Amministratore Xy"] = {
353264,
},
["Meccaliante del Vandalo"] = {
353265,
},
["Tè del Duca Folle"] = {
353266,
354016,
354017,
354018,
},
["Trappola di Libri!"] = {
353267,
353268,
353320,
353471,
},
["Comunicazione Consentita"] = {
353269,
},
["Blocker Aura: No Watchers [DNT]"] = {
353271,
},
["Prova di Tal-Galan"] = {
353274,
353275,
353282,
},
["Purging Protocol Pulse Visual"] = {
353276,
},
["[DNT] RTC Bastion"] = {
353277,
},
["Dispersione d'Animum"] = {
353281,
},
["Benedizione dei Necrosignori"] = {
353287,
},
["Tessipace"] = {
353313,
353319,
},
["[DNT] Summon: Mawsworn"] = {
353318,
},
["Schiacciamento Lumaca"] = {
353324,
353326,
},
["Trucco di Baccaluna: Lumaca"] = {
353333,
},
["Descrizione"] = {
353335,
353337,
353338,
353339,
353341,
353344,
353345,
353346,
353347,
353356,
353357,
353358,
362231,
362233,
362234,
362235,
440513,
},
["[DNT] Chaineling"] = {
353336,
353342,
353370,
},
["Trap rp [KRB]"] = {
353351,
},
["Rinforzo Cancelli"] = {
353355,
},
["Sogno Arcano"] = {
353360,
},
["Kill Credit: Use Wand [DNT]"] = {
353363,
},
["Reinforcements [DNT]"] = {
353369,
},
["Rassicurazione"] = {
353371,
353479,
353541,
355862,
1234267,
1251519,
1287985,
},
["Completamento Missione: Tormentatore"] = {
353372,
},
["Furbix"] = {
353373,
353374,
353450,
},
["Estrapolazione dell'Animum"] = {
353378,
},
["Potenza Effusiva"] = {
353379,
353382,
353383,
353384,
},
["Kill Credit: Treasure"] = {
353380,
360789,
365820,
},
["Impatto Oscuro"] = {
353386,
},
["Rimozione Guanto Lungo"] = {
353387,
},
["Anomalia del Destino"] = {
353388,
353512,
},
["Rimozione Scuotiossa"] = {
353389,
},
["Eye of the Jailer Summons (DNT)"] = {
353391,
353392,
353393,
},
["Detonazione dell'Occhio del Carceriere"] = {
353394,
353395,
},
["Detonazione Residua"] = {
353396,
353397,
353403,
353404,
},
["Detonazione Anomala"] = {
353398,
},
["Canalizzazione dell'Occhio del Carceriere"] = {
353401,
},
["Summon Interactable Aquilon"] = {
353405,
353407,
},
["Summon: Guard [DNT]"] = {
353408,
},
["Maintain: Guard [DNT]"] = {
353409,
},
["Tattiche d'Interrogatorio"] = {
353411,
355145,
},
["Boss Summon"] = {
353412,
},
["Macerie Strappate"] = {
353413,
},
["Misura di Sicurezza"] = {
353424,
},
["Fardello del Destino"] = {
353431,
353432,
353433,
353434,
353516,
353927,
353928,
354889,
356733,
356734,
},
["Fardello Opprimente"] = {
353435,
353436,
},
["Minidrago Meccanico Senza Tempo"] = {
353442,
},
["Dissacrazione Infuocata"] = {
353443,
353444,
},
["Frenesia dell'Abominio"] = {
353447,
353546,
364754,
},
["Dragone dell'Etere Mantoramato"] = {
353451,
},
["Cancel Auras By Label (DNT)"] = {
353454,
353494,
354525,
354563,
354567,
357468,
},
["Trasformazione Incatenatore Giurafauce Potenziato"] = {
353455,
},
["Sbrilloverme di Rubino"] = {
353456,
},
["Sbrilloverme di Turchese"] = {
353457,
},
["Sbrilloverme di Topazio"] = {
353458,
},
["[DNT] Uther Corrupted"] = {
353459,
},
["Gorgolo"] = {
353460,
},
["Cancel Convo (DNT)"] = {
353461,
354509,
354523,
371262,
397506,
410370,
438648,
438649,
438650,
438652,
},
["Rimozione Trasformazione Custode delle Anime Giurafauce Potenziato"] = {
353462,
},
["Template Trinket Proc Trigger"] = {
353463,
},
["Vincolo del Teletrasporto del Flusso d'Animum"] = {
353465,
},
["Allegria Sadica"] = {
353466,
357588,
358095,
359168,
},
["Trappola Acida"] = {
353467,
1265551,
},
["Trappola di Libri Acida!"] = {
353469,
353470,
},
["Template [DNT]"] = {
353473,
390484,
},
["[DNT] Ping Dests"] = {
353476,
},
["Blocker Aura: No Hint Conversation [DNT]"] = {
353478,
},
["Bruciatura di Nova"] = {
353481,
},
["In Darkness [DNT]"] = {
353487,
369760,
369761,
369764,
369766,
},
["Tomo Necromantico Proibito"] = {
353492,
356351,
},
["<DNT> Kel'Thuzad Mage Cheat Death"] = {
353495,
},
["Cancel Auras (DNT)"] = {
353496,
354014,
354301,
363285,
},
["Rimozione A Caccia con Huln"] = {
353500,
},
["Cosmetic Maw Missile"] = {
353505,
},
["Summon: Cradle [DNT]"] = {
353520,
},
["Missione di Salvataggio di Thiernax"] = {
353521,
},
["Consegna Spiriti Druidici"] = {
353523,
},
["Alienamicio"] = {
353525,
},
["Rattità"] = {
353528,
},
["Biadino"] = {
353529,
},
["Portami un Golem di Ferro"] = {
353534,
356422,
356426,
356430,
},
["Fail Conversation Trigger"] = {
353536,
353539,
353563,
353564,
353565,
},
["Salvataggio Spiritico"] = {
353543,
},
["Teletrasporto: Korthia"] = {
353544,
},
["Schiuso"] = {
353550,
372488,
1302252,
},
["Evocazione: Tiranno della Ribellione"] = {
353551,
353552,
353626,
},
["Infusione di Ribellione"] = {
353554,
353562,
},
["Svantaggio"] = {
353567,
},
["Vespa Invasiva"] = {
353569,
},
["Pungitore Amaranto"] = {
353570,
},
["NAME"] = {
353571,
},
["Summon: Alpaca [DNT]"] = {
353572,
},
["Guardiano dei Perduti"] = {
353575,
},
["Summon: Cat [DNT]"] = {
353579,
},
["Summon: Corgi [DNT]"] = {
353580,
},
["Summon: Frog [DNT]"] = {
353581,
},
["Portale del Panico"] = {
353582,
355819,
},
["Ride Cradle [DNT]"] = {
353585,
},
["Waiting for Cradle [DNT]"] = {
353586,
},
["Hook Swipe (Ride Vehicle)"] = {
353593,
},
["Invio a Thiernax"] = {
353597,
},
["Ping Druid Spirits (Despawn) [DNT]"] = {
353598,
},
["Cancel Ethereal Cloak (DNT)"] = {
353599,
},
["Disamina del Divinatore"] = {
353603,
353604,
353605,
},
["Accecamento dell'Occhio"] = {
353606,
},
["Cleanup Spawns [DNT]"] = {
353612,
},
["Q03 - Quest Complete [DNT]"] = {
353613,
},
["Guard Stand 2/Ready 2HL"] = {
353615,
},
["Surging Orb 1"] = {
353616,
},
["Distruzione Globo"] = {
353619,
},
["Piaga d'Insetti"] = {
353621,
353633,
},
["Surging Orb 2"] = {
353623,
},
["Surging Orb 3"] = {
353624,
},
["Ping Druid Spirits (Kill Credit) [DNT]"] = {
353625,
},
["Queue Jump"] = {
353634,
},
["Portal Test (DNT)"] = {
353637,
},
["Guanto a Rampino"] = {
353638,
},
["Manoferrea"] = {
353639,
},
["Mawsworn Missile (DNT)"] = {
353641,
},
["Campo Rinvigorente"] = {
353642,
354175,
},
["Occhio Dorato"] = {
353644,
},
["Gnammi"] = {
353645,
},
["Respinta della Stella Collassante"] = {
353647,
},
["Occhio dell'Onniveggenza"] = {
353648,
},
["Occhio dello Sterminio"] = {
353649,
},
["Scuranotte Dorato"] = {
353656,
},
["Servitore Giurafauce"] = {
353658,
},
["Mord'al Stellasera"] = {
353659,
},
["Ruc"] = {
353661,
},
["Esemplare di Korthia"] = {
353663,
},
["Gromit Muschioso"] = {
353664,
},
["Aunian Addomesticato"] = {
353665,
},
["Dentestridulo"] = {
353666,
},
["Dardo Respingente"] = {
353667,
353669,
},
["[DNT] Guardian Stance"] = {
353670,
},
["Maw Beam [TBD / DNT]"] = {
353677,
353718,
},
["Riforgiatura"] = {
353683,
354232,
474698,
},
["Playtesting"] = {
353684,
354763,
354771,
365113,
367370,
367371,
381494,
381495,
381502,
381503,
381504,
},
["Accrescimento Instabile"] = {
353685,
353693,
353696,
354966,
},
["Cambio del Clima dell'Alienatore Potenziato"] = {
353689,
356452,
},
["Worthy Check [DNT]"] = {
353698,
},
["Throw Ingredient (DNT)"] = {
353700,
1221262,
1253292,
},
["Power Override/Max"] = {
353702,
},
["[DNT] Visual Only"] = {
353704,
357432,
},
["Chiassoso"] = {
353706,
383765,
},
["[DNT] Leap"] = {
353707,
413611,
413644,
447281,
455267,
},
["Hunting Mawsworn: Spawn Attackers [DNT]"] = {
353712,
},
["Puntini di Lava"] = {
353713,
},
["Braccato dal Droman Aliothe"] = {
353717,
},
["Estrazione Sanguigna"] = {
353721,
353727,
353728,
353734,
353735,
353738,
353739,
353742,
},
["Blocker Aura: No Droman Aura [DNT]"] = {
353722,
},
["Sferzata della Rovina"] = {
353724,
},
["Evocazione: Condotto della Rovina"] = {
353730,
353751,
},
["Rinforzo: Condotti della Rovina"] = {
353736,
353757,
363207,
},
["Tracciamento Animum degli Archivi"] = {
353737,
},
["Oribos Assault (DNT)"] = {
353750,
},
["Carrying Ilskahorn (DNT)"] = {
353755,
},
["Fendente Prosciugante"] = {
353763,
},
["Kael'thas & Vashj Banter 001"] = {
353766,
353789,
},
["Kael'thas & Vashj Banter 002"] = {
353767,
},
["Kael'thas & Vashj Banter 003"] = {
353768,
353804,
},
["Kael'thas & Vashj Banter 004"] = {
353771,
},
["[DNT] Conduit Cleanup"] = {
353774,
},
["[DNT] Kill Credit: Place Soul Shard"] = {
353775,
},
["Annullamento Potenza/Massimo"] = {
353776,
},
["Effige Energizzante"] = {
353784,
353785,
},
["Cancel Carrying Ilskahorn (DNT)"] = {
353790,
},
["Guard Stand 3/Ready 2HL"] = {
353792,
},
["Parti di Centurione"] = {
353794,
},
["Interact (Summon Krrprripripkraak) [DNT]"] = {
353795,
},
["Giretto con Chufa"] = {
353796,
},
["Guard At Attention/Ready 2HL"] = {
353797,
},
["Done: Ping Krrprripripkraak [DNT]"] = {
353798,
},
["Teleport to Crucible of the Damned [DNT]"] = {
353801,
},
["[DNT] Staff Visual"] = {
353805,
1288883,
},
["Summon Choofa [DNT]"] = {
353806,
},
["Summon Awool [DNT]"] = {
353809,
},
["Summon Slanknen [DNT]"] = {
353810,
},
["Summon Rury  [DNT]"] = {
353811,
},
["Sleeping [DNT]"] = {
353814,
},
["Dragofalco Nero"] = {
353815,
},
["Cancel Disguise Aura"] = {
353818,
},
["Sentenza Finale"] = {
353822,
353823,
364748,
},
["Trasporto Bevanda"] = {
353826,
},
["[DNT] Lockout Aura"] = {
353827,
356327,
368816,
369882,
430954,
},
["Messaggio di Helya"] = {
353828,
},
["Deliver Helya's Message Button [DNT]"] = {
353829,
},
["Credit - Helya's Message Delivered [DNT]"] = {
353830,
},
["Cancel Helya Message Button (DNT)"] = {
353831,
},
["Dardo d'Ultraluce"] = {
353836,
354297,
356303,
357196,
361027,
366182,
366706,
},
["[DNT] Eligible Aura"] = {
353837,
},
["[DNT] Cancel Entered Room"] = {
353839,
},
["Ammollo Salmastro di Celontra"] = {
353841,
353848,
353849,
353990,
},
["Slanknen: Jump Charge [DNT]"] = {
353842,
},
["Riproduzione RTC"] = {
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
["Slanknen: Bubble [DNT]"] = {
353844,
},
["Confine dello Scontro"] = {
353847,
},
["Slanknen: Area Trigger [DNT]"] = {
353851,
},
["Fuochi Fatui dei Ricordi"] = {
353852,
},
["Rinforzo: Riflesso"] = {
353853,
353861,
353869,
363225,
363709,
},
["Bastone Invernale Piccolino"] = {
353855,
},
["Selvante di Selvarden"] = {
353856,
},
["Selvante Autunnale"] = {
353857,
},
["Selvante Invernale"] = {
353858,
},
["Selvante Estivo"] = {
353859,
},
["Selvante Primaverile"] = {
353860,
},
["Challenge Finished (DNT)"] = {
353862,
},
["Announce Challenger (DNT)"] = {
353864,
},
["Cosmetic Broker Teleport [DNT]"] = {
353865,
},
["Alagreve d'Ossidiana"] = {
353866,
},
["Alagreve di Oblio del Peccato"] = {
353872,
},
["Alagreve Pallido"] = {
353873,
},
["Blocker: No Kill Credit [DNT]"] = {
353874,
},
["Aquilon Elisio"] = {
353875,
},
["Kill Credit: Help Ally [DNT]"] = {
353876,
},
["Aquilon Indegno"] = {
353877,
},
["Kill Credit: Hinder Enemy [DNT]"] = {
353879,
},
["Aquilon dell'Ascendente"] = {
353880,
},
["Trasferimento Dilagante"] = {
353882,
364755,
},
["Insetto Necrofago di Maldraxxus"] = {
353883,
},
["Insetto Necrofago Regale"] = {
353884,
},
["Brulicatore del Campo di Battaglia"] = {
353885,
},
["Nal'ragas Chase 01"] = {
353888,
353889,
},
["Nal'ragas Chase 02"] = {
353890,
353891,
},
["Nal'ragas Chase 03"] = {
353892,
353895,
},
["Awool: Area Trigger [DNT]"] = {
353894,
},
["Venti Rinvigorenti di Grufo"] = {
353896,
353900,
353953,
},
["Awool: Fly [DNT]"] = {
353897,
},
["Awool: Jump Charge [DNT]"] = {
353898,
},
["Set: Abiti della Vista Pura"] = {
353899,
},
["Set: Abiti del Bosco del Crepuscolo"] = {
353901,
},
["Set: Abiti della Promessa Autunnale"] = {
353902,
},
["Set: Abiti del Vespro Azzurro"] = {
353903,
},
["Supporto per Trofeo del Calcarovina"] = {
353904,
},
["Rury: Area Trigger [DNT]"] = {
353905,
},
["Rury: Slash [DNT]"] = {
353906,
},
["Set: Paramenti dell'Assistente di Marileth"] = {
353907,
},
["Rury: Jump Charge [DNT]"] = {
353908,
},
["Set: Paramenti Necrotici dell'Iniziato"] = {
353909,
},
["Set: Paramenti del Necromante del Fronte"] = {
353910,
},
["Collera Assonnata di Rury"] = {
353911,
353919,
},
["Set: Paramenti del Ladro Necromante"] = {
353912,
},
["Set: Completo della Corte del Mietitore"] = {
353914,
},
["Set: Paramenti dell'Inquisitore di Corte"] = {
353915,
},
["Set: Completo dei Venthyr di Oblio del Peccato"] = {
353916,
},
["Set: Paramenti dell'Inquisitore Peccaminoso"] = {
353917,
},
["Set: Completo da Campo di Battaglia di Renathal"] = {
353918,
},
["Set: Paramenti dell'Inquisitore da Campo di Renathal"] = {
353920,
},
["Set: Completo della Corte Radiosa"] = {
353921,
},
["Set: Paramenti dell'Inquisitore Redento"] = {
353922,
},
["Set: Vessillo dell'Aspirante Ambizioso"] = {
353923,
},
["Set: Vessillo dell'Aspirante Devoto"] = {
353924,
},
["Set: Vessillo del Messaggero del Campo di Battaglia"] = {
353925,
},
["Set: Vessillo dell'Aspirante Indegno"] = {
353926,
},
["Flagello della Banshee"] = {
353929,
353930,
354374,
357882,
},
["Distorsione del Destino"] = {
353931,
354265,
354281,
},
["Play RTC: Defeat of EOTJ (DNT)"] = {
353932,
},
["Listening to Wrap Up (DNT)"] = {
353933,
},
["Good News Wrap Up (DNT)"] = {
353934,
},
["Tè della Concentrazione Tonante"] = {
353936,
407058,
},
["Creazione Oggetti Essenziali"] = {
353944,
442459,
},
["Rinforzo: Comando"] = {
353945,
353946,
353947,
353949,
363203,
363205,
},
["Comandato"] = {
353948,
363204,
},
["Urlo della Banshee"] = {
353951,
353952,
353955,
353956,
353957,
353958,
357720,
},
["Flag Quests"] = {
353954,
354020,
354155,
354156,
354157,
356441,
358753,
359901,
360421,
360630,
365370,
365377,
365378,
369255,
369256,
369259,
},
["Need Special Buff [DNT]"] = {
353959,
},
["Attribuzione Fama"] = {
353960,
},
["[DNT] Spawn Portal"] = {
353961,
},
["Attribuzione Condotti"] = {
353962,
},
["Anime di Gelidanima"] = {
353964,
},
["Centracuori della Banshee"] = {
353965,
353966,
353967,
353968,
353969,
},
["Affondo Valoroso"] = {
353971,
},
["Frecce del Flagello"] = {
353972,
354011,
},
["veronica test"] = {
353980,
},
["Mawsworn Hold Crate Visual (DNT)"] = {
353989,
},
["Morte del Guardiano Abominio"] = {
353995,
},
["Vincolato e Contenuto"] = {
353997,
},
["Contratto - Marcia della Morte"] = {
353999,
354000,
},
["Troops March (DNT)"] = {
354007,
},
["Spoglie di Nathria"] = {
354013,
},
["Fiala di Poltiglia Piccolina"] = {
354019,
},
["Pazzia di Chufa!"] = {
354022,
354035,
},
["Choofa: Throw Acorn [DNT]"] = {
354028,
},
["Choofa: Ping Bunny [DNT]"] = {
354029,
},
["[DNT] Ping Harpoon"] = {
354031,
355094,
},
["Distese Ghiacciate"] = {
354033,
},
["Turn In Circle Visual"] = {
354034,
355781,
378100,
408515,
431853,
473554,
1219337,
1257776,
1257779,
},
["Raccolta Arpione"] = {
354044,
},
["Sigil Collected Credit [DNT]"] = {
354046,
},
["Arpione Valoroso"] = {
354047,
354048,
354119,
},
["Ribelle"] = {
354055,
},
["Canto Rivitalizzante di Krrprripripkraak"] = {
354056,
354057,
},
["Cibo?"] = {
354059,
},
["Ping Critter"] = {
354062,
354063,
354111,
358786,
358787,
},
["50% Intermission Trigger"] = {
354064,
},
["Ritardo Energizzazione Vincolo"] = {
354065,
},
["Intermission Trigger"] = {
354066,
},
["Furia della Banshee"] = {
354068,
357526,
357527,
357692,
},
["Accumuli di Animali"] = {
354069,
},
["[DNT] Kill Credit: Critter Fed"] = {
354071,
},
["Blocco del Protocollo di Purificazione"] = {
354072,
},
["Evocazione: Saprofago"] = {
354073,
},
["Inizio Accumuli di Animali"] = {
354074,
354075,
354092,
},
["[DNT] Cancel Everything"] = {
354078,
354079,
354089,
362007,
368590,
368881,
369102,
375101,
398954,
399792,
406547,
407657,
416099,
417266,
417283,
419424,
419425,
425829,
425980,
426007,
426812,
430301,
432312,
434235,
434751,
435543,
437210,
444238,
456920,
1231796,
1248477,
1249267,
1250234,
1250243,
1282854,
},
["[DNT] Jump Charge"] = {
354084,
1249612,
1295192,
1295204,
1295550,
1295551,
},
["Al Lavoro con gli Animali"] = {
354090,
},
["Kah-Rev Comments (DNT)"] = {
354095,
},
["Offerte di Animali"] = {
354096,
},
["Boss Emote Passed Points 0 @ Threat List"] = {
354100,
},
["Motivazione Culinaria"] = {
354101,
},
["Aggiunta Accumuli di Animali"] = {
354104,
354106,
},
["Animale Molto Felice"] = {
354105,
},
["Saprofago Morto"] = {
354108,
},
["Indulgenza Peccaminosa"] = {
354109,
364816,
},
["Ilskahorn Visuals (DNT)"] = {
354113,
},
["Affinità tra Simili"] = {
354115,
355435,
355779,
357564,
364815,
},
["Dolore Insostenibile"] = {
354116,
354117,
354127,
},
["Spiriti Celestiali"] = {
354118,
364819,
},
["Ricerca di Attenzioni"] = {
354120,
},
["Offerta di Animali"] = {
354121,
},
["Essenza Prosciugata"] = {
354122,
444426,
},
["Sciame Sfrenato"] = {
354123,
364818,
391951,
},
["[DNT] Generic Ride"] = {
354126,
},
["Impeto Peccaminoso"] = {
354131,
364933,
383241,
383242,
},
["Evocazione: Legione di Pietra"] = {
354132,
},
["Utilizzo Ilskahorn"] = {
354133,
},
["AI Cast Horn (DNT)"] = {
354134,
},
["Planata del Drago"] = {
354136,
354144,
},
["Immunità dell'Alfiere"] = {
354148,
},
["Disfatta dell'Alfiere"] = {
354149,
},
["Individuazione Presenza Animamorta"] = {
354150,
},
["Maintain: Wasps [DNT]"] = {
354152,
},
["Summon Wasp 1 [DNT]"] = {
354153,
},
["Summon Wasp 2 [DNT]"] = {
354158,
},
["Illusion Effect [DNT]"] = {
354160,
},
["35% Intermission Trigger"] = {
354169,
},
["Nido di Pungitore Arrabbiato"] = {
354171,
},
["Pungitori Arrabbiati"] = {
354174,
},
["Sconfitta Paralizzante"] = {
354176,
},
["Guscio Necrotico"] = {
354177,
},
["Evocazione: Aldermeigh"] = {
354182,
354183,
},
["Destroy Ilksahorn (DNT)"] = {
354184,
},
["Eco Armonica"] = {
354186,
354189,
364853,
384683,
384685,
},
["Pietra del Peccato Piccolina"] = {
354188,
},
["Ping Aldermeigh"] = {
354193,
},
["Annullamento Evocazione: Aldermeigh"] = {
354194,
},
["Coppia di Ali Piccoline"] = {
354214,
},
["Copertura Incantesimo del Portale"] = {
354220,
},
["[DNT] Kill Credit: Plagued Grain Outer"] = {
354224,
},
["Manette dell'Anima"] = {
354231,
358865,
},
["Rituale del Massacro"] = {
354240,
354246,
354247,
354248,
354249,
354251,
354254,
},
["Inno del Dubbio"] = {
354242,
354244,
},
["Dardo Benedetto"] = {
354250,
372847,
},
["Aspirazione Lealtà"] = {
354256,
354260,
},
["Scudo del Dissenso"] = {
354261,
},
["Taglio d'Arma ad Asta"] = {
354270,
354275,
},
["[DNT] Cancel Counter"] = {
354271,
},
["Evocazione: Sondadubbi"] = {
354274,
354286,
363210,
363211,
},
["Benedizione dell'Anima Vendicativa"] = {
354276,
},
["Medicazione"] = {
354278,
},
["Liberazione Fantasma"] = {
354282,
354290,
},
["[DNT] Omni Channel Cosmetic"] = {
354287,
},
["Miasma Sinistro"] = {
354288,
354289,
359659,
359660,
},
["Hammering Time (DNT)"] = {
354292,
},
["Profondità della Morte"] = {
354294,
364855,
},
["Power Hologram (DNT)"] = {
354296,
354300,
},
["talk to Cudgelface Credit [DNT]"] = {
354298,
},
["Dominance Keep Credit [DNT]"] = {
354299,
},
["Danza col Pericolo"] = {
354307,
354323,
},
["[DNT] Spawn"] = {
354308,
421593,
468477,
1217720,
1258289,
1321835,
1321836,
},
["[DNT] Holy Cosmetic"] = {
354309,
},
["[DNT] Ping Summons"] = {
354310,
386948,
386953,
407540,
411636,
414734,
},
["Danza della Fiamma"] = {
354311,
354312,
354313,
354314,
354315,
354316,
354317,
354318,
},
["Evocazione: Chiatta"] = {
354324,
},
["Sondadubbi"] = {
354325,
363209,
},
["Barge Cosmetic"] = {
354326,
},
["Dominance Keep Credit, Approach 3 RP [DNT]"] = {
354331,
},
["Benedizione dell'Anima Maligna"] = {
354332,
},
["Delizia Peccaminosa"] = {
354333,
364854,
},
["Agganciato!"] = {
354334,
},
["Prole di Rattofauce"] = {
354336,
354340,
},
["talk to agitated stoneborn first time Credit [DNT]"] = {
354337,
},
["Ping Revendreth guardians [DNT]"] = {
354338,
},
["Benedizione dell'Anima Rigenerante"] = {
354342,
},
["Destriero Tenebroso del Sanctum"] = {
354351,
},
["Destriero Tenebroso Vincolato all'Anima"] = {
354352,
},
["Destriero Caduto"] = {
354353,
},
["Mano di Nilganihmaht"] = {
354354,
},
["Mano di Salaranga"] = {
354355,
},
["Pellescheggia d'Ambra"] = {
354356,
},
["Pellescheggia Cremisi"] = {
354357,
},
["Zampaoscura"] = {
354358,
},
["Alafina Audace"] = {
354359,
},
["Alafina Granato"] = {
354360,
},
["Alafina di Albascura"] = {
354361,
},
["Unicorno Girovago"] = {
354362,
},
["Portento Tetro"] = {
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
["Summon Rift (DNT)"] = {
354375,
355219,
},
["Calci Furenti"] = {
354376,
354407,
},
["Multiboss Summon (DNT)"] = {
354377,
},
["Rilevatore d'Animum"] = {
354378,
},
["Rift Grow (DNT)"] = {
354379,
354380,
},
["Summon Devourer Boss  (DNT)"] = {
354381,
},
["Evocazione: Gatto Spione"] = {
354382,
},
["Runa Vantus - Sanctum del Dominio"] = {
354383,
354394,
},
["Runa Vantus - Trucidasque"] = {
354384,
354399,
},
["Runa Vantus - Occhio del Carceriere"] = {
354385,
354398,
},
["Runa Vantus - Le Nove"] = {
354386,
354397,
},
["Runa Vantus - Residuo di Ner'zhul"] = {
354387,
354396,
},
["Runa Vantus - Laceratore d'Anime Dormazain"] = {
354388,
354395,
},
["Runa Vantus - Fabbro del Dolore Raznal"] = {
354389,
354404,
},
["Runa Vantus - Guardiano dei Primi"] = {
354390,
354403,
},
["Runa Vantus - Scriba del Destino Roh-Kalo"] = {
354391,
354402,
},
["Runa Vantus - Kel'Thuzad"] = {
354392,
354401,
},
["Runa Vantus - Sylvanas Ventolesto"] = {
354393,
354400,
},
["Ricordo di Korthia"] = {
354408,
354449,
},
["Guida di Fiona"] = {
354409,
},
["Ali Effimere"] = {
354411,
354413,
},
["Seguace: Spora di Marasmio"] = {
354416,
},
["[DNT] Collected"] = {
354419,
},
["Seguace: Ella"] = {
354421,
},
["Seguace: ELGU-007"] = {
354422,
354424,
},
["Seguace: Ryuja Pugnondoso"] = {
354426,
},
["[DNT] Ping Uther"] = {
354427,
354853,
354854,
},
["Trucchi e Trappole"] = {
354428,
354491,
},
["Seguace: Kinessa il Prosciugante"] = {
354429,
},
["Seguace: Maniferme"] = {
354430,
},
["Seguace: Lassik Piegavertebre"] = {
354431,
},
["Fantaplasma Carico"] = {
354433,
358729,
},
["Altrimenti!"] = {
354434,
354442,
354443,
354445,
354446,
354448,
},
["Filatterio Cinereo"] = {
354435,
},
["Points Tracking"] = {
354436,
},
["[DNT] Ghost Spawn"] = {
354438,
},
["[DNT] Kill Credit: Scared Citizen Saved"] = {
354456,
},
["Aiuto a Baccaluna"] = {
354458,
},
["cancel Assisting Moonberry [DNT]"] = {
354459,
},
["Forza dei Giurafauce"] = {
354460,
354542,
354565,
},
["Anima Illimitata"] = {
354461,
354487,
354564,
},
["Via dei Coraggiosi"] = {
354462,
},
["Via degli Appestati"] = {
354463,
},
["Via della Foresta Nebbiosa"] = {
354464,
},
["Via dell'Anima Peccaminosa"] = {
354465,
},
["Via degli Ascendenti"] = {
354466,
},
["Via dell'Imbattuto"] = {
354467,
},
["Via del Loa Cospiratore"] = {
354468,
},
["Via del Custode di Pietra"] = {
354469,
},
["Massacro Tossico"] = {
354473,
364928,
},
["Salvataggio del Drago"] = {
354474,
},
["Despawn Summons: Maw Assault [DNT]"] = {
354477,
},
["Dimensioni Notevoli"] = {
354478,
354550,
354905,
},
["Portale per l'Ignoto"] = {
354480,
354551,
354906,
354969,
354971,
404014,
404043,
404249,
404251,
},
["Bambino Interiore"] = {
354481,
354546,
354902,
354909,
354910,
354911,
354912,
354913,
354914,
354915,
354916,
354917,
354919,
354920,
354922,
354924,
354940,
354941,
354942,
354943,
354944,
354945,
354946,
354947,
354948,
354949,
354950,
354951,
354952,
354953,
354954,
354955,
354956,
354957,
354958,
354959,
354960,
354961,
354962,
355522,
404224,
404226,
473138,
1273334,
1273335,
},
["Evento di Gala"] = {
354482,
354552,
354903,
355338,
355339,
355520,
355521,
358600,
},
["Assassino Spettrale"] = {
354483,
354543,
354566,
355328,
},
["[DND] Gossip Trigger"] = {
354485,
354502,
354504,
},
["Spazzata Torturante"] = {
354490,
},
["Emergency Hook Display (DNT)"] = {
354499,
},
["Attivazione Area di Negazione Nucleo d'Energia"] = {
354520,
},
["Ingresso nelle Ombre"] = {
354530,
1244473,
1244477,
1244859,
},
["[DNT] Protection"] = {
354536,
},
["Adepto Gufoide"] = {
354541,
357745,
},
["Runa del Dominio"] = {
354544,
356871,
365147,
365150,
365151,
},
["Nebbia Dormiente"] = {
354545,
354556,
},
["Forza del Dominio"] = {
354553,
},
["Scorta di Animum"] = {
354558,
354559,
354562,
354908,
354965,
},
["Evocazione: Avanguardia"] = {
354560,
354561,
},
["Pozione Potente"] = {
354569,
},
["Pozioni Potenti"] = {
354570,
},
["Lancio Rifiuto"] = {
354572,
},
["Uscita Inopportuna"] = {
354578,
354581,
354582,
},
["Ricordi di Tempi Migliori"] = {
354583,
},
["Annullamento Evocazione: Avanguardia"] = {
354585,
},
["Cerimonia dell'Odio"] = {
354586,
354594,
354597,
354615,
354617,
354619,
},
["Radici Ghermenti"] = {
354587,
354588,
},
["Receive Relic Fragment (DNT)"] = {
354593,
},
["[DNT] Ride Vehicle Bunny"] = {
354598,
},
["Cunicolo"] = {
354600,
},
["Prigione dell'Anima Rilasciata"] = {
354601,
354651,
354652,
354803,
354813,
354814,
354817,
354818,
354819,
354820,
},
["[DNT] Uther Death Vehicle"] = {
354602,
},
["Consultazione delle Ossa"] = {
354603,
},
["[DNT] Uther Death"] = {
354605,
354609,
358886,
},
["Cancel Constume Auras"] = {
354612,
},
["Rimozione A Caccia con Khaliiq"] = {
354613,
},
["Imboscata Strisciante"] = {
354614,
},
["[DNT] Ping Arthas"] = {
354630,
357845,
},
["Schianto della Nave di Consegna"] = {
354633,
},
["[DNT] Fight Arthas Aura"] = {
354641,
},
["Fenditura del Caos"] = {
354642,
354849,
354867,
354887,
},
["Gas di Gorm"] = {
354643,
354646,
},
["Elementi Scheggiati"] = {
354647,
354648,
364736,
},
["Schianto della Nave di Consegna ed Evocazione"] = {
354650,
},
["Essenza Ammorbata"] = {
354653,
},
["Protezione del Bosco"] = {
354654,
354704,
354789,
},
["Effetti della Scia della Barca degli Alienatori"] = {
354655,
},
["Dissolvimento Barca degli Alienatori"] = {
354657,
},
["Detonazione Ammorbata"] = {
354659,
},
["Runecarver - Memory Version Cosmetic (DNT)"] = {
354660,
},
["Miraggio Distraente"] = {
354661,
354665,
354669,
354670,
354673,
354689,
},
["Sentinel Conversation [DNT]"] = {
354662,
},
["Construct Conversation [DNT]"] = {
354664,
},
["Crusher Conversation [DNT]"] = {
354671,
},
["Giant Conversation [DNT]"] = {
354672,
},
["Miraggio Distraente: Teletrasporto"] = {
354674,
},
["Salti Potenziati"] = {
354675,
354698,
},
["Dardo Potenziato"] = {
354677,
354690,
357263,
433946,
},
["Scarica di Bocciolo"] = {
354681,
354885,
473919,
},
["Hide Rune (DNT)"] = {
354685,
},
["[DNT] Kill Credit: Meet Adrestes"] = {
354687,
},
["[DNT] Play RTC: TOD - Temple of Devotion"] = {
354688,
},
["Devourer Rift (DNT)"] = {
354691,
},
["Flauto d'Osso Pallido"] = {
354692,
354800,
},
["Area Trigger: Draven Flight [DNT]"] = {
354699,
354700,
},
["Toss Relic (DNT)"] = {
354702,
},
["Scudo d'Essenza"] = {
354705,
},
["Audacia Potenziata"] = {
354707,
354722,
},
["Rigenerazione Potenziata"] = {
354708,
354725,
},
["Fantaplasma Potenziato"] = {
354709,
354727,
},
["Rare Boss Check (DNT)"] = {
354710,
},
["Via dell'Eroe"] = {
354714,
354715,
354716,
354717,
354718,
354719,
354720,
354721,
367414,
373196,
373263,
373275,
393246,
393258,
393263,
393268,
393274,
393277,
393280,
393285,
393765,
393767,
410072,
410076,
410079,
410081,
424145,
424154,
424164,
424168,
424189,
424199,
440846,
445429,
445430,
445432,
445433,
445437,
445438,
445446,
445447,
445448,
445449,
467547,
467552,
1216783,
1226483,
1239156,
1254401,
1254553,
1254556,
1254558,
1254560,
1254564,
1254574,
1256166,
1286802,
1286805,
1286808,
1286810,
1286813,
1286829,
1286832,
},
["Niya: Hold Tea + Gorm [DNT]"] = {
354734,
},
["Trasformazione di Nilganihmaht"] = {
354735,
},
["In Servizio"] = {
354736,
},
["Rimozione Attivazione Area di Negazione Nucleo d'Energia"] = {
354737,
},
["Perso nell'Inframondo"] = {
354739,
354740,
},
["Campo di Radiazione"] = {
354741,
},
["Lampeggino"] = {
354743,
},
["Tutte le Ricerche"] = {
354744,
},
["Individuazione Frammento"] = {
354745,
},
["Globo dell'Autoripristino"] = {
354746,
},
["Trasformazione di Rapidino IV"] = {
354758,
},
["Caramella Dura Porosa"] = {
354759,
354768,
},
["Gira e Stordisci"] = {
354762,
},
["Tè del Crepuscolo"] = {
354764,
},
["Pane d'Ossa"] = {
354766,
},
["Controllo di Blup"] = {
354773,
},
["Leggero Trauma Mentale"] = {
354775,
},
["Matrice della Tempesta del Portale"] = {
354776,
354786,
354824,
},
["Fenditura"] = {
354778,
354779,
},
["Mascotte Blup"] = {
354781,
},
["Consegna Reliquie"] = {
354782,
355904,
357844,
392862,
},
["[DNT] Summon Bloop"] = {
354783,
354785,
},
["[DNT] Test Sound - Cry Emote Sound"] = {
354784,
},
["Cacciatore di Reliquie delle Terretetre"] = {
354790,
},
["Occhio d'Animum"] = {
354792,
},
["Pietra della Fenditura Riparata"] = {
354795,
},
["Ossa dell'Oracolo Pallide"] = {
354797,
},
["Gabbia Sigillata del Dominio"] = {
354804,
},
["Copertura della Fenditura della Fauce"] = {
354807,
},
["Luce Prismatica"] = {
354808,
},
["Rapidità Potenziata"] = {
354809,
354810,
354811,
},
["Miraggio Distraente: Rallentamento"] = {
354812,
},
["Trasformazione Vecchia"] = {
354816,
},
["Trasformazione Lich"] = {
354822,
},
["Seme della Propagazione"] = {
354823,
},
["Possesso della Scatola dalle Molte Cose"] = {
354828,
},
["[DNT] Picked Up"] = {
354833,
},
["[DNT] Screen Effect"] = {
354834,
},
["[DNT] Note Break"] = {
354836,
},
["Fenditura Velata"] = {
354840,
355763,
},
["Fuori dalla Fenditura"] = {
354842,
},
["Combattente Persistente"] = {
354843,
354844,
354845,
354847,
},
["Carica di Respinta 500"] = {
354846,
},
["Scatola dalle Molte Cose"] = {
354850,
},
["[DNT] Cancel Ride"] = {
354855,
},
["[DNT] Any Identity"] = {
354856,
},
["Raggio di Guardia"] = {
354858,
},
["[DNT] Kneel and Guard Stand"] = {
354861,
},
["Spaccatura nell'Armatura"] = {
354868,
},
["[DNT] Summon Ooz"] = {
354869,
354871,
},
["Attraversamento Fenditura"] = {
354870,
1216723,
},
["Scarica di Torcia"] = {
354872,
354884,
},
["Scarica di Vedovia"] = {
354873,
354882,
},
["[DNT] Threaten Steward"] = {
354874,
354891,
},
["Scarica di Gloria"] = {
354875,
354881,
},
["Controllo di Melm"] = {
354876,
},
["Scarica di Bulbosso"] = {
354877,
354880,
},
["Mascotte Melm"] = {
354879,
},
["Fenditura del Caos: Ombra"] = {
354883,
},
["Area d'Azione Aggiuntiva"] = {
354886,
},
["Guinzaglio d'Animum"] = {
354888,
355184,
},
["Vola come una Farfalla"] = {
354897,
},
["Asciardente"] = {
354898,
354899,
},
["Frantumazione Separante"] = {
354904,
},
["Glifo della Disintegrazione"] = {
354932,
355020,
},
["Schegge Frigide"] = {
354933,
354934,
354935,
},
["Raffica di Comete"] = {
354936,
354937,
354938,
},
["Esplosione Porta dell'Ufficio Postale"] = {
354939,
},
["[DNT] Vignette Elevator Up"] = {
354963,
},
["Affinità Runica"] = {
354964,
357113,
},
["Portale per Ognidove"] = {
354972,
354973,
354974,
354975,
354976,
354977,
354978,
354979,
354980,
354981,
354982,
354983,
354984,
354985,
354986,
354987,
354988,
354989,
354990,
354991,
354992,
354993,
354994,
354995,
354996,
354997,
354998,
354999,
355000,
355001,
355002,
355003,
355004,
355005,
355006,
355007,
355008,
355009,
355010,
355011,
355012,
355013,
},
["Destino Spezzato"] = {
355014,
},
["Stealth and Invisibility Detection with Circle 1.0 [DNT]"] = {
355015,
},
["Stealth and Invisibility Detection with Circle 4.2 [DNT]"] = {
355016,
},
["[DNT] Shuriken Blitz Visuals"] = {
355018,
355019,
},
["[DNT] Aura Stun Upper With FX"] = {
355021,
},
["Tracciatore Missione Spora di Marasmio"] = {
355022,
},
["Scintilla di Consapevolezza"] = {
355023,
355044,
377099,
},
["Tracciatore Missione Ella"] = {
355027,
},
["Quest Tracker ELGU - 007"] = {
355029,
},
["Tracciatore Missione Kiaranyka"] = {
355030,
},
["Tracciatore Missione Kinessa il Prosciugante"] = {
355032,
},
["Tracciatore Missione Ryuja Pugnondoso"] = {
355039,
},
["Tracciatore Missione Lassik Piegavertebre"] = {
355041,
},
["Tracciatori Missione Maniferme"] = {
355043,
},
["Resilienza"] = {
355047,
},
["Spaccaguscio"] = {
355048,
388875,
},
["Urla di Mrrggllrrgg"] = {
355057,
},
["Soppressione Uditiva"] = {
355065,
355068,
},
["Focus del Custode"] = {
355071,
},
["Detonazione di Dolore"] = {
355072,
},
["Agonia Devastante"] = {
355074,
355077,
356050,
},
["Credits 01"] = {
355076,
},
["Credits 02"] = {
355079,
},
["Credits 03"] = {
355081,
},
["Penna di Alafina Eccellente"] = {
355085,
},
["Piuma Penetrante"] = {
355087,
},
["Teleport: Mirror to Maw [DNT]"] = {
355089,
},
["Egida dell'Oscurità"] = {
355090,
},
["[DNT] Create Spike Grid"] = {
355097,
},
["Risonanza Divina"] = {
355098,
355455,
356890,
364724,
367662,
384027,
384028,
384029,
384030,
386730,
386731,
386732,
386738,
387893,
387895,
387896,
1266308,
},
["Martellaccio Obbligato"] = {
355099,
364719,
367664,
},
["Stagioni Abbondanti"] = {
355100,
355949,
364715,
367665,
},
["Diffusione Floreale"] = {
355101,
355162,
355164,
355200,
},
["Diffusione Floreale Profumata"] = {
355102,
355161,
},
["flower dummy spell [DNT]"] = {
355103,
},
["[DNT] Spikes Despawn"] = {
355106,
},
["[DNT] Spike Pattern Start"] = {
355108,
},
["[DNT] Spikes Up Anim"] = {
355109,
},
["[DNT] Spike Up Anim"] = {
355111,
355528,
355529,
355530,
},
["Barra dell'Energia di Zo'phex"] = {
355115,
},
["Balzo Mrrggrrglrrlr"] = {
355118,
355121,
},
["Annullamento Evocazione: Kyrian"] = {
355120,
},
["Sentinel Creature Visuals"] = {
355122,
},
["Bastoncino di Pesce Rinvigorente"] = {
355132,
},
["Contusione in Corsa"] = {
355134,
355186,
},
["Forza di Sfondamento"] = {
355135,
},
["Tonificazione"] = {
355139,
392160,
443979,
1253680,
1305080,
1305081,
1306090,
},
["Depredatore Efficiente"] = {
355141,
355146,
355149,
356366,
356370,
356455,
},
["Confini dello Spazio di Combattimento"] = {
355142,
355143,
355144,
},
["Invigorimento Ittico"] = {
355147,
},
["Formazione Sentinella"] = {
355150,
},
["[DNT] So'leah Power Play"] = {
355156,
358961,
359002,
},
["[DNT] Rededication"] = {
355158,
355160,
},
["Statua di Pietra Porosa"] = {
355159,
355187,
},
["Cancel Override Aura"] = {
355168,
},
["Sfidante Val'kyr Degna"] = {
355170,
},
["[DNT] REUSE ME [MTMM]"] = {
355171,
},
["Statua di Pietra Oscurata"] = {
355175,
355189,
},
["Asciugamano Ammantato"] = {
355183,
},
["Nido Caduto"] = {
355185,
},
["Teleport: Mirror to Sinfall [DNT]"] = {
355190,
},
["Annullamento Totale"] = {
355191,
355255,
355314,
364579,
431167,
448622,
},
["Test Weather"] = {
355196,
},
["Trasporto Fiori"] = {
355197,
},
["Trasporto Oli Rituali dei Silfi"] = {
355198,
},
["Trasporto Incenso dei Silfi"] = {
355199,
},
["Cancel flower carrying Aura"] = {
355201,
},
["Attraversamento della Fauce"] = {
355204,
},
["Piazzamento Olio"] = {
355205,
},
["Annullamento Trasporto Oli"] = {
355206,
},
["Incantesimo Evocazione: Salvataggio del Drago"] = {
355208,
},
["Teleport: Gateway to Maw [DNT]"] = {
355209,
},
["Gateway: Maw Visuals [DNT]"] = {
355210,
},
["Teleport: Gateway to Elysian Hold [DNT]"] = {
355211,
},
["Dolcetto per Mascotte Elusivo"] = {
355215,
355271,
355354,
},
["Send Event: Fly to Necropolis [DNT]"] = {
355217,
},
["Rinforzo: Seguace di Klontzas"] = {
355220,
355237,
355239,
363216,
363217,
},
["Risucchio di Consunzione"] = {
355222,
355247,
},
["Summon Maw Boss  (DNT)"] = {
355223,
},
["Soggiogamento Spirito Inferiore"] = {
355224,
},
["Soggiogamento Essenza Inferiore"] = {
355226,
},
["Arm Walk Anim Replacement"] = {
355229,
},
["Soggiogamento Anima Inferiore"] = {
355230,
},
["Scherno e Collera"] = {
355232,
},
["Pesce Palla Instabile"] = {
355234,
355420,
},
["Annientamento Schernito"] = {
355246,
},
["Amico"] = {
355248,
},
["Rimpinzato d'Animum"] = {
355249,
355258,
355259,
356471,
},
["Tormentors EOTJ Trigger"] = {
355253,
},
["[DNT] Portal Teleport Tazavesh"] = {
355260,
357783,
},
["Fritz"] = {
355261,
},
["Impresa Pronta"] = {
355266,
},
["Frantumazione del Pacchetto"] = {
355267,
355268,
},
["Cassa Scoperta"] = {
355279,
355286,
355292,
},
["Impresa Compiuta"] = {
355284,
1277752,
},
["[DNT] Portal Network Area Trigger Aura"] = {
355285,
},
["Evocazione: Salvataggio del Drago"] = {
355287,
},
["Catene Restrittive"] = {
355296,
1286319,
1286730,
},
["Dovere Infinito"] = {
355298,
356511,
356526,
356535,
359045,
},
["Scarica di Catena"] = {
355299,
355300,
355302,
366818,
366821,
},
["Reliquia delle Distese Ghiacciate"] = {
355301,
},
["Richiamo del Signore del Gelo"] = {
355303,
},
["Felino Spettrale"] = {
355304,
356134,
356140,
358247,
358716,
},
["Previdenza Invasiva"] = {
355305,
355984,
355985,
},
["Detonazione della Fenditura"] = {
355306,
355307,
355308,
362841,
},
["Disfacimento del Destino"] = {
355309,
357247,
357252,
357581,
357629,
358715,
368205,
368206,
},
["Annullamento Trasporto Incenso"] = {
355310,
},
["REUSE ME - UNUSED SPELL"] = {
355311,
},
["Necromanzia Proibita"] = {
355312,
356212,
356213,
1232556,
},
["Ghiandola Oculare Titanica"] = {
355313,
},
["Egida di Annhylde"] = {
355316,
358712,
359152,
},
["[DND] Exit Vehicle - 01 - Update Zone Auras, Phase Shift, Combat Removal"] = {
355317,
357964,
},
["Voce nell'Oscurità"] = {
355319,
357184,
357237,
357249,
357491,
357493,
357494,
357569,
357577,
},
["Logica del Cannone della Clessidra"] = {
355320,
},
["Consapevolezza Tormentata"] = {
355321,
356326,
356334,
},
["Cannoni della Clessidra"] = {
355322,
},
["Caraffa dell'Ululato Interminabile"] = {
355323,
},
["Frammento di Rastrelliera del Tormentatore"] = {
355324,
},
["RP Exclusion Aura"] = {
355325,
},
["Cancel RP Exclusion Aura"] = {
355326,
},
["Morsa dell'Anima Nera"] = {
355327,
357558,
},
["Matrice di Difesa Reattiva"] = {
355329,
356813,
356857,
356868,
},
["Stonewright RP Exclusion Aura"] = {
355330,
},
["Amplificatore di Fusione Recuperato"] = {
355333,
},
["Cancel Stonewright RP Exclusion Aura"] = {
355334,
},
["LJS test"] = {
355337,
},
["[DNT] Make Player a Vehicle"] = {
355340,
},
["[DNT] Visuals"] = {
355342,
},
["[DNT] Instrument Periodic Check Self"] = {
355343,
},
["[DNT] Teleport Home"] = {
355344,
},
["Fenditura d'Essenza"] = {
355349,
355350,
355351,
355353,
355355,
366326,
366328,
366329,
},
["Energia Titanica"] = {
355356,
381820,
381826,
381838,
381865,
385707,
404440,
},
["Ready for Finale [DNT]"] = {
355359,
},
["Risposta Runica"] = {
355360,
356796,
},
["Forza in Sovraccarico"] = {
355361,
355362,
355364,
},
["[DNT] Combat Phase"] = {
355372,
417425,
424857,
},
["Fotocamera S.E.L.F.I.E. Recuperata"] = {
355379,
355382,
},
["[DNT] Tazavesh Portal Gossip Selector: Mailroom"] = {
355385,
},
["Collasso d'Essenza"] = {
355393,
355394,
355395,
355396,
},
["[DNT] Kalisthene Name Change"] = {
355401,
355402,
},
["[DNT] Teleport to Seat of the Archon"] = {
355403,
},
["[DNT] Kill Credit: Ceremony Attended"] = {
355404,
},
["[DNT] Play RTC: BPA - Bastion Paragon Adrestes"] = {
355405,
},
["Volo Potenziato"] = {
355408,
356167,
1285035,
1285037,
1285040,
},
["[DNT] Tutorial Message"] = {
355409,
384698,
},
["[DNT] Remove Crowd Meter"] = {
355410,
},
["[DNT] Tazavesh Portal Gossip Selector: Speakeasy"] = {
355411,
},
["[DNT] Tazavesh Portal Gossip Selector: Elevator"] = {
355412,
},
["[DNT] Tazavesh Portal Gossip Selector: Menagerie"] = {
355413,
},
["[DNT] Tazavesh Portal Gossip Selector: So'leah"] = {
355414,
},
["Pelle Affilata"] = {
355415,
355416,
356444,
356445,
},
["Empower Area (9.1 ch6 Ritual) [DNT]"] = {
355421,
},
["Night Warrior Ritual Beams [ DNT]"] = {
355424,
355523,
357482,
357483,
357656,
},
["Rapidità dell'Anima"] = {
355425,
358686,
358991,
},
["Flash!"] = {
355427,
},
["Catene dei Giurafauce"] = {
355428,
355441,
357843,
},
["Urto Mareale"] = {
355429,
},
["Scintilla di Soppressione"] = {
355437,
355438,
355439,
355440,
356479,
},
["Assalto Curativo"] = {
355444,
355445,
},
["Braci Radiose"] = {
355447,
364722,
367663,
},
["Play RTC Scene [DNT]"] = {
355448,
},
["Fantaplasma Rinvigorente"] = {
355457,
},
["Salto Capitolo 2 della Congrega - Torgast"] = {
355460,
},
["Visuale del Reliquiario"] = {
355462,
359210,
359211,
},
["Giavellotto Spettrale"] = {
355467,
},
["Maw Rift (DNT)"] = {
355468,
},
["Mine Folgoranti"] = {
355473,
355474,
355475,
355476,
1244211,
1244212,
},
["Messaggio Urgente da Selvarden"] = {
355481,
355482,
355483,
355484,
355497,
355498,
},
["Anime Resistenti"] = {
355485,
},
["Maestria Potenziata"] = {
355486,
},
["Varietà d'Armi"] = {
355493,
},
["Credit - Worthy Val'kyr Chosen [DNT]"] = {
355494,
},
["Caduta con Stile!"] = {
355499,
355503,
},
["Barriera di Luce Folgorante"] = {
355500,
355501,
355502,
},
["Catene di Ombracciaio"] = {
355504,
355505,
355506,
355518,
355524,
356847,
357721,
357740,
},
["Battling EOTJ (DNT)"] = {
355510,
},
["Respingente di Reindirizzamento"] = {
355511,
355572,
355601,
355604,
355607,
355672,
},
["Cancel Everything [DNT]"] = {
355512,
368807,
368808,
419155,
463682,
1217968,
1218484,
1240762,
1245859,
1254255,
1255684,
1256895,
1256922,
1279797,
1282506,
1282774,
},
["Protocollo di Soppressione: 6"] = {
355513,
355514,
355515,
355516,
355517,
355679,
},
["Salto Missioni Progresso della Storia a Torgast"] = {
355519,
},
["Forgiatura Arma"] = {
355525,
358922,
359081,
359201,
457664,
},
["Infilzato"] = {
355526,
356808,
359112,
359114,
},
["Salto al Piano"] = {
355533,
359091,
359099,
},
["Braci di Ombracciaio"] = {
355534,
355535,
357716,
357755,
357936,
359116,
},
["Evocazione: Orrore di Ombracciaio"] = {
355536,
},
["Guscio Protettivo"] = {
355538,
355539,
},
["Urto Necrofago"] = {
355542,
},
["Matrice d'Arresto"] = {
355543,
355557,
355565,
},
["Archivi dei Segreti"] = {
355547,
},
["Rogo Caotico"] = {
355548,
},
["Ping Kyrian"] = {
355549,
},
["Annullamento Archivi dei Segreti"] = {
355552,
},
["Cieli Oscuri"] = {
355560,
},
["Sciame del Torpore"] = {
355562,
355563,
355564,
358802,
},
["Languore Distratto"] = {
355566,
},
["Equinozio"] = {
355567,
},
["Ascia Cruciforme"] = {
355568,
355571,
355573,
356459,
359034,
},
["Focus della Precisione"] = {
355569,
},
["Incantesimo Apparizione Tenente della Fauce"] = {
355570,
},
["Maw Lieutenant A Interact Condition Aura"] = {
355574,
},
["Salto Capitolo 3 della Congrega - Scrutare l'Oscurità"] = {
355576,
},
["Totem del Campo Statico"] = {
355580,
},
["Piuma Dimenticata"] = {
355582,
},
["[DNT] Duel Sequence"] = {
355593,
},
["Segrete Impenetrabili"] = {
355600,
},
["Amplificazione di Fusione"] = {
355605,
},
["Rimozione Poteri d'Animum"] = {
355606,
},
["Posizionamento Uovo"] = {
355610,
355612,
},
["Uovo Piazzato"] = {
355611,
},
["Presa Torturatrice"] = {
355613,
},
["Trasporto Reliquie"] = {
355616,
},
["Scarica della Reliquia"] = {
355617,
355618,
},
["Assalto Azzurro"] = {
355627,
362969,
406529,
430844,
1237211,
},
["Velo del Vento"] = {
355630,
355634,
},
["Campo della Falange"] = {
355640,
},
["Salva d'Ultraluce"] = {
355642,
355643,
355644,
},
["Catena dello Scrigno di Zovaal"] = {
355647,
355650,
355651,
355661,
355671,
355685,
355687,
355750,
355751,
356113,
398098,
},
["Rinomina Incantesimo d'Apparizione dell'Asta"] = {
355662,
},
["Stivali di Ferro Inamovibili"] = {
355665,
},
["Grancalzari Imperturbabili"] = {
355667,
},
["Evocazione: Alafina"] = {
355669,
},
["Stocco d'Addestramento"] = {
355677,
},
["Urlo della Fenditura"] = {
355682,
},
["[DND] Exit Vehicle - 02 - Teleport"] = {
355684,
357966,
},
["Exit the Rift [DNT]"] = {
355692,
},
["Nube di Cenere Pungente"] = {
355694,
355770,
356606,
},
["Presenza Raggelante"] = {
355710,
355711,
375825,
382036,
396207,
396212,
},
["Scheggia di Bek"] = {
355721,
},
["Scheggia di Jas"] = {
355731,
},
["Fusione Anima"] = {
355732,
},
["Scheggia di Rev"] = {
355739,
},
["Scheggia di Cor"] = {
355741,
},
["Scheggia di Kyr"] = {
355743,
},
["Scheggia di Tel"] = {
355748,
},
["Dominio Runico"] = {
355752,
},
["Scheggia di Dyz"] = {
355755,
},
["Scheggia di Oth"] = {
355757,
},
["Distruzione Statua"] = {
355758,
},
["Cuore Gelido"] = {
355759,
},
["Scatola di Catene Risonanti"] = {
355760,
},
["Scheggia di Zed"] = {
355766,
},
["[DNT] Teleport to Elysian Hold"] = {
355777,
},
["Falce Doppialama"] = {
355778,
355787,
355788,
356461,
359036,
},
["Forza Moltiplicata"] = {
355783,
},
["[DNT] Send Event <Points> On Enter Combat"] = {
355784,
},
["Armatura Annerita"] = {
355786,
358988,
},
["Fissazione della Fenditura"] = {
355795,
},
["Contusione della Fenditura"] = {
355799,
},
["Tortura Devastante"] = {
355805,
},
["[DNT] Counter"] = {
355807,
355818,
458396,
},
["[DNT] Death Gate Visual"] = {
355809,
},
["Scarica Residua"] = {
355810,
},
["Nessun Dubbio"] = {
355812,
355813,
355815,
},
["Test Random Conversations (DNT)"] = {
355816,
},
["Scarica Incontrollata"] = {
355820,
},
["Imboscata del Divoratore"] = {
355824,
},
["[DNT] Rapier Override"] = {
355837,
},
["Dead Drop Quest Cleanup"] = {
355852,
},
["Stage 2 Started [DNT]"] = {
355856,
},
["Stage 3 Started [DNT]"] = {
355857,
},
["[DNT] Perfect Repost"] = {
355863,
},
["Risolutezza di Krelva"] = {
355864,
},
["[DNT] Repost Cover"] = {
355865,
},
["Evocazione: Lacchè"] = {
355870,
356106,
356619,
},
["[DNT] Ping: Site Au Event Start"] = {
355871,
},
["Martellaccio del Custode"] = {
355872,
},
["[DNT] Perfect Lunge"] = {
355873,
},
["[DNT] Lunge Cover"] = {
355874,
},
["Sacrificio Lacchè"] = {
355876,
},
["Giostra dell'Araldo"] = {
355881,
},
["Segrete Impenetrabili Aperte"] = {
355884,
},
["Anims: ReadyUnarmed-> FlyReadyUnarmed"] = {
355885,
},
["Sguardo dell'Agonia"] = {
355886,
364827,
},
["Bastone di Luce Intensa"] = {
355888,
355889,
355963,
355964,
},
["Massacro Fiammeggiante"] = {
355890,
355892,
364825,
},
["[DNT] Teleport Out"] = {
355895,
},
["Potenziamento Metallurgico"] = {
355896,
},
["Ombra Interiore"] = {
355898,
},
["Granata Disgregante"] = {
355899,
355900,
355902,
355903,
355969,
355970,
355971,
355974,
364443,
364444,
364445,
1236971,
1236981,
1240577,
1240579,
1240581,
},
["Fonte del Tormento"] = {
355907,
355908,
355910,
},
["Imboscata Nerubiana"] = {
355912,
355933,
},
["Glifo della Costrizione"] = {
355915,
},
["Rodeo"] = {
355917,
355918,
355940,
},
["Editto del Mietitore"] = {
355920,
443549,
451055,
451991,
},
["Tempesta del Portapena"] = {
355928,
355929,
355931,
},
["Bruciatura di Scintilla"] = {
355930,
},
["Barriera di Luce Intensa"] = {
355934,
364422,
},
["Soffio del Sogno"] = {
355936,
355941,
363922,
376788,
382614,
400943,
423808,
425847,
},
["Interrogatorio Devastante"] = {
355939,
},
["Sfera della Fauce Esplosiva"] = {
355947,
},
["Immeritevole"] = {
355951,
},
["Palla con Catena Personale"] = {
355953,
355954,
355955,
355967,
},
["Malvagità Persistente"] = {
355965,
},
["Infusione di Miramorte"] = {
355975,
358548,
358549,
},
["Globi Fusi nella Fauce"] = {
355976,
355977,
355978,
355979,
},
["Scudo di Rifrazione"] = {
355980,
356549,
356662,
},
["[DNT] Expelling Force"] = {
355983,
},
["Scarica Lampeggiante"] = {
355986,
377759,
},
["[DNT] Credit: O'ara"] = {
355988,
},
["Ping - Zovaal's Vault"] = {
355990,
},
["Giuramento Demoniaco"] = {
355996,
364826,
},
["Connettiraggi"] = {
355998,
356001,
356003,
356011,
},
["Cutter Beam Creature Visual"] = {
356000,
},
["Segnale per Renathal"] = {
356002,
},
["Sovraccarico del Manufatto"] = {
356006,
356007,
356008,
356012,
356146,
},
["Dardi Tranquillizzanti"] = {
356015,
356016,
},
["Miseria"] = {
356024,
360864,
362189,
362190,
},
["Detonazione Rovinosa"] = {
356025,
356026,
356027,
356028,
1257504,
1257510,
},
["Delay: Cleanup Spawns [DNT]"] = {
356034,
},
["[DND] Make Cat Go"] = {
356036,
356038,
},
["[DND] Make Cat Go 3"] = {
356040,
},
["RP Chat Bubble on Shandris"] = {
356045,
},
["[DNT] Devourer Beam"] = {
356048,
},
["Repairing [DNT]"] = {
356049,
},
["Trova-la-Spia"] = {
356054,
},
["Shandris/Tyrande RP Heard"] = {
356055,
},
["Cosmetic Shopping!"] = {
356056,
356057,
356058,
356059,
356060,
356061,
},
["[DNT] Ping: Run to Cradle Door"] = {
356069,
},
["Bombardamento Esplosivo"] = {
356078,
356080,
356081,
},
["[DNT] Pre-trash highlight"] = {
356079,
},
["[DNT] Start Recipe Convo"] = {
356082,
},
["[DNT] Credit: Information Found"] = {
356083,
},
["Luce e Ombra Interiori"] = {
356085,
},
["Spawn Enemy [DNT]"] = {
356086,
356681,
},
["Summon Enemy [DNT]"] = {
356087,
356682,
},
["Broker Energy Shield Cosmetic"] = {
356089,
},
["Threat Neutralization Stalker Cosmetics"] = {
356091,
},
["Ordigno Corrotto"] = {
356094,
356095,
356096,
356097,
356123,
},
["Threat Neutralization Empty Dummy"] = {
356102,
},
["Lacchè Sacrificabile"] = {
356104,
},
["Destabilizzazione dei Lacchè"] = {
356107,
},
["Detonazione dei Lacchè"] = {
356108,
},
["Compagno Drago"] = {
356114,
359744,
359791,
359973,
360324,
360325,
},
["[DNT] Hub RP"] = {
356116,
},
["[DNT] Cancel Hub RP"] = {
356117,
},
["Instrument Being Played [DNT]"] = {
356118,
},
["Play Harp [DNT]"] = {
356119,
},
["Play Drum [DNT]"] = {
356120,
},
["Play Horn [DNT]"] = {
356121,
},
["PTR - Scelta dei Necrosignori"] = {
356124,
},
["PTR - Scelta dei Venthyr"] = {
356126,
},
["PTR - Scelta dei Kyrian"] = {
356127,
},
["PTR - Scelta dei Silfi della Notte"] = {
356128,
},
["Wilderling Chains [DNT]"] = {
356131,
},
["Superbirra"] = {
356133,
},
["Addomesticamento del Selvante"] = {
356137,
},
["Potenziamento Lancia"] = {
356139,
},
["Phase 2 Trigger Hardmode"] = {
356144,
},
["Phase 3 Trigger Hardmode"] = {
356145,
},
["[DND] Clone Player"] = {
356147,
357980,
412432,
469067,
1282515,
},
["Need [DNT]"] = {
356148,
},
["[DND] Clone Player Hit by Spin"] = {
356149,
},
["Salto Progressione Storia di Torgast - Indietro"] = {
356150,
},
["Roll For Relic Drop (DNT)"] = {
356152,
359109,
},
["Progress [DNT]"] = {
356153,
416763,
},
["RP Chat Bubble on Darion"] = {
356155,
},
["Mograines RP Heard"] = {
356156,
},
["Contusione della Profanazione"] = {
356158,
356159,
356160,
356183,
},
["[DND] Exit Vehicle - 03 - Player Clone Clean Up"] = {
356161,
357984,
},
["Hot Streak [DNT]"] = {
356166,
},
["Remove 1 Stack: Progress (Ping Clones+Summon) [DNT]"] = {
356168,
},
["Ruggito Pesante"] = {
356169,
},
["Game Won: Ping Summons [DNT]"] = {
356170,
},
["Give Need to Self + Emote (JDA)"] = {
356171,
358262,
},
["Need: Ping Summons (Including Clones) [DNT]"] = {
356172,
},
["Speed Boost [DNT]"] = {
356173,
1292076,
},
["Rare 19: Loot [DNT]"] = {
356175,
},
["End Game [DNT]"] = {
356176,
358281,
406140,
},
["Start Escort [DNT]"] = {
356177,
},
["Send Local Event: Spawn Attackers [DNT]"] = {
356180,
},
["Fitta Lancinante"] = {
356181,
},
["Portale della Fenditura"] = {
356182,
356196,
356197,
356497,
},
["Find Relic Gorgers (DNT)"] = {
356185,
},
["[DND] Gurgl Becomes Personal Clone"] = {
356187,
},
["Find Relic Holders (DNT)"] = {
356189,
},
["Pozioni Potenti di Popo"] = {
356190,
},
["Pozione di Popo"] = {
356192,
356193,
},
["Conversation In Progress [DNT]"] = {
356194,
1277710,
},
["Conversation Ended [DNT]"] = {
356195,
},
["Anello della Doppiezza"] = {
356199,
356202,
357741,
},
["[DND] Stringfellowe Personal Despawn"] = {
356201,
},
["[DND] Stringfellowe Trigger"] = {
356209,
356211,
},
["RP Chat Bubble on Astarii"] = {
356210,
},
["[DNT] Kill Credit: Defended"] = {
356217,
},
["Summon Enemy Check (DNT)"] = {
356219,
},
["[DNT] Emeni Ping"] = {
356220,
},
["Tyrande/Astarii RP Heard"] = {
356222,
},
["[DNT] From Emeni Ping"] = {
356223,
},
["Summon Invading Scavenger"] = {
356224,
},
["Avvoltoio di Stigia"] = {
356226,
},
["[DNT] Under the Illusion RTC"] = {
356227,
},
["Evocazione: Acaro Invasore"] = {
356228,
},
["Rune Antiche di Korthia"] = {
356229,
},
["Evocazione: Orrore Invasore"] = {
356230,
},
["Evocazione: Ombra Invaditrice"] = {
356232,
357885,
},
["[DNT] RTC Complete"] = {
356233,
356893,
376400,
},
["Taglio Rianimato"] = {
356236,
},
["Estrazione del Bruciatore d'Anime"] = {
356237,
356243,
356244,
},
["Fendente Necrotico"] = {
356238,
},
["Sfaccettatore d'Incavi di Animasorta"] = {
356242,
},
["DNT - Shards of Domination - Tuning Buff"] = {
356245,
},
["Infiammazione dell'Anima"] = {
356247,
},
["Vincolo dall'Aldilà"] = {
356248,
},
["Cella di Contenimento d'Ultraluce"] = {
356251,
356560,
357798,
465119,
},
["[DNT] Broker Dungeon - Speakeasy - Enable AMB Sound"] = {
356252,
},
["Insetti del Terrore"] = {
356253,
356440,
356447,
356685,
},
["Camera di Contenimento Iperspaziale"] = {
356256,
},
["Brina Gelida"] = {
356257,
},
["Fusione della Fauce"] = {
356261,
},
["Trasporto Cadavere"] = {
356266,
356363,
},
["Cosmetic Combat"] = {
356267,
356268,
},
["Find Rifts (DNT)"] = {
356269,
},
["Aura Removed: Cover [DNT]"] = {
356270,
},
["Condotto Concentrato"] = {
356271,
356275,
356278,
356286,
356293,
356601,
356602,
358314,
358315,
358316,
366176,
366177,
366178,
},
["Corpse Pile Visuals [DNT]"] = {
356272,
},
["Corpse Pile Counter [DNT]"] = {
356273,
},
["Copy Weapons"] = {
356274,
},
["Anima Squarciata"] = {
356276,
356281,
357785,
357788,
},
["Throw Corpse on Heap [DNT]"] = {
356279,
356371,
},
["Vigilanza del Compagno Drago"] = {
356280,
},
["Throw Corpse on Ground [DNT]"] = {
356283,
},
["Maschera del Servan"] = {
356284,
356322,
},
["Penzolamento Fungofauce Appetitoso"] = {
356287,
},
["[DNT] Summon Gurney"] = {
356288,
356289,
},
["[DNT] Summon Hipokos"] = {
356290,
356291,
},
["Congedo: Felino"] = {
356294,
},
["Assalto Calcolato"] = {
356295,
356600,
366175,
},
["Cuore Scongelato"] = {
356296,
},
["Kill Credit: Rare"] = {
356301,
359320,
365264,
},
["Baluardo di Luce Intensa"] = {
356304,
},
["Eruzione d'Ultraluce"] = {
356308,
},
["[DND] Speedy IV Transformation - Summon Vehicle"] = {
356311,
},
["[DND] Speedy IV Transformation - Summon Clone"] = {
356312,
},
["Dardo Straziante"] = {
356313,
},
["[DND] Abandon Quest"] = {
356315,
},
["Corsa Amichevole"] = {
356316,
},
["Catene Tristemente Insufficienti"] = {
356318,
356323,
},
["Rinomina Incantesimo d'Apparizione"] = {
356319,
},
["Glifo della Costrizione Potenziato"] = {
356324,
356537,
},
["Draka and Thrall RP Heard"] = {
356325,
},
["Taunt Visual"] = {
356328,
},
["Tocco d'Erosione"] = {
356329,
},
["[DNT] Ping: Cave Found"] = {
356330,
},
["Nutrimento di Zampaoscura"] = {
356331,
},
["Find Relic Caches (DNT)"] = {
356333,
357883,
},
["Evocazione: Gorgolo"] = {
356338,
},
["Eroe di Gorgolo"] = {
356339,
},
["Hold Torch (Necro)"] = {
356341,
},
["Scheggia dell'Annientamento"] = {
356342,
356344,
364936,
},
["Trasporto del Signor Bigolo"] = {
356347,
},
["Kill Credit: Key [DNT]"] = {
356348,
},
["Sensi Sincronizzati"] = {
356354,
},
["Trasporto dello Stato del Signor Bigolo"] = {
356355,
},
["Spada della Recisione"] = {
356357,
356360,
},
["Difesa Sanguigna"] = {
356359,
356361,
356365,
},
["Borsa d'Anime Decadente"] = {
356362,
356369,
364935,
},
["Eco della Morte"] = {
356367,
},
["Frammenti delle Corna Antiche"] = {
356375,
364742,
},
["[DNT] Start a Performance"] = {
356380,
},
["Ira Condensata"] = {
356385,
},
["Artigli di Sath'zuul"] = {
356389,
356394,
},
["Ordine Pallido"] = {
356390,
356418,
356466,
356467,
358364,
364916,
},
["Parola d'Ombra: Manipolazione"] = {
356392,
357028,
364914,
},
["Furia Sanguigna"] = {
356393,
},
["Armonia delle Sfere"] = {
356395,
364913,
},
["Frutta Frullata"] = {
356397,
356401,
356402,
},
["Jaina and Uther RP Heard"] = {
356398,
},
["RP Chat Bubble on Uther"] = {
356399,
},
["[DNT] Cosmetic Wait"] = {
356400,
},
["On EOTJ Battle Platform (DNT)"] = {
356409,
},
["FX Test Decal"] = {
356410,
},
["Line Attack Reverse Cast Dummy"] = {
356412,
},
["[DNT] Weapon Picker"] = {
356416,
},
["Si Frullerà?"] = {
356417,
},
["Giudizio dell'Anima"] = {
356419,
356420,
356421,
},
["[DNT] Emanating Heat Rez Check"] = {
356423,
},
["Resurrezione del Segugio del Nucleo"] = {
356425,
},
["RP Chat Bubble on Thrall"] = {
356429,
},
["Dardo Empio"] = {
356431,
358543,
358544,
},
["Convoglio delle Congreghe"] = {
356434,
356435,
},
["Carne Frullata"] = {
356436,
356437,
356438,
},
["Puntura Avvelenata"] = {
356442,
},
["Tempesta di Beccate"] = {
356448,
356449,
},
["Vespro dell'Armonia"] = {
356451,
},
["[DNT] Broker Disc Mount"] = {
356462,
},
["Gelo Amaro"] = {
356470,
},
["[DNT] Ping Quest Complete"] = {
356477,
},
["Verdura Marcia"] = {
356480,
356481,
},
["Dead: Hide Outline [DNT]"] = {
356483,
391246,
391255,
},
["Giocattolo Frullato"] = {
356484,
356485,
356486,
},
["Lancio Giocattolo"] = {
356487,
},
["Storia di Burba"] = {
356488,
},
["Felino delle Consegne"] = {
356489,
356491,
},
["Bastoncino Fluorescente Frullato"] = {
356493,
356494,
356495,
},
["Lancio Bastoncino Fluorescente"] = {
356496,
},
["Mazzuolatore Sfrenato"] = {
356501,
},
["Vespro della Fede"] = {
356505,
},
["Sogni d'Oro"] = {
356506,
356507,
356508,
1262372,
},
["Impronta Caotica"] = {
356510,
},
["Scarica della Rovina"] = {
356512,
356518,
},
["Impostore"] = {
356516,
356519,
356524,
},
["Ferite Necrotiche"] = {
356520,
},
["9.1  Maw Assault - Bastion - Quest \"Saved By the Bell\" - Visible Interact Sparkles - West  (MDE)"] = {
356529,
},
["Vincolo del Terrore"] = {
356530,
356538,
356540,
356541,
356542,
356640,
},
["9.1  Maw Assault - Bastion - Quest \"Saved By the Bell\" - Visible Interact Sparkles - South (MDE)"] = {
356531,
},
["Direzionamento Maschera"] = {
356532,
},
["Protezione del Terrore"] = {
356533,
},
["9.1  Maw Assault - Bastion - Quest \"Saved By the Bell\" - Visible Interact Sparkles - East (MDE)"] = {
356534,
},
["[DNT] Anima Drop Target"] = {
356543,
},
["Ferite Necrotiche: Cura"] = {
356544,
},
["Piazzamento Animum"] = {
356545,
356546,
},
["Impulso Radiante"] = {
356548,
},
["Abilità del Campione"] = {
356550,
},
["[DNT] Send Event 78761 On Enter Combat"] = {
356551,
},
["[DNT] Drop Quest Complete?"] = {
356554,
},
["[DNT] Temporal Dragon Spawn In VFX"] = {
356556,
356557,
356558,
},
["Respinto!"] = {
356559,
357799,
},
["Esame dell'Uovo"] = {
356561,
},
["Catene della Maledizione"] = {
356565,
356566,
356567,
356568,
},
["Torturato"] = {
356569,
358992,
},
["[DNT] Aura Vendor AreaTrigger"] = {
356570,
356574,
356575,
359442,
},
["[DNT] Ping: Place Animate Cores"] = {
356572,
},
["Seguace: Chachi l'Artista"] = {
356577,
},
["Seguace: Dama Iza"] = {
356578,
},
["Seguace: Lucia"] = {
356579,
},
["Seguace: Hermestes"] = {
356580,
},
["Seguace: Cromas il Mistico"] = {
356581,
},
["Seguace: Guida Spirituale Aurica"] = {
356582,
},
["Seguace: Sulana"] = {
356583,
},
["Seguace: Elwyn"] = {
356584,
},
["Seguace: Yanlar"] = {
356585,
},
["Seguace: Lyra Grandine"] = {
356586,
},
["Seguace: Enceladus"] = {
356587,
},
["Seguace: Zannamortale"] = {
356588,
},
["Rabbia Impenitente"] = {
356590,
},
["Birra Copiosa"] = {
356592,
364860,
386949,
},
["Energia Disfacente"] = {
356593,
},
["Korrak's Revenge: On Aura Removed Start Quest"] = {
356595,
},
["Toast"] = {
356596,
356597,
357992,
357993,
357994,
},
["[DNT] Credit: Relic Archived"] = {
356603,
},
["Marchio del Caos - Ombra"] = {
356604,
},
["Rivendicazione Indulgente"] = {
356607,
},
["[DNT] Summon Al'firim"] = {
356609,
356610,
},
["[DNT] Ping: Relic Archived"] = {
356611,
},
["Sfaccettatore Modellalega"] = {
356613,
},
["Possessione Gelosa"] = {
356614,
},
["Marchio del Caos - Fuoco"] = {
356616,
},
["Sacchetto di Frammenti Taglienti"] = {
356618,
356620,
364740,
},
["Marchio del Caos - Natura"] = {
356621,
},
["Conversation: No Quiz [DNT]"] = {
356623,
},
["Marchio del Caos - Gelo"] = {
356626,
},
["Betray Ve'nari Immediately [DNT]"] = {
356627,
},
["Potere: Assalto Calcolato"] = {
356628,
},
["Betray Ve'nari Eventually  [DNT]"] = {
356629,
},
["Loyal to Ve'nari [DNT]"] = {
356630,
},
["Evocazione: Air Blade"] = {
356631,
},
["Marchio del Caos - Arcano"] = {
356632,
},
["Lancio Mistura Viscosa"] = {
356633,
},
["Nitro Fulminante"] = {
356635,
},
["Destroy Pylon [DNT]"] = {
356636,
},
["500 Stigia"] = {
356637,
},
["Lancio Dosaggio Salutare"] = {
356638,
},
["Sparpagliatore K.OS"] = {
356639,
356644,
356645,
},
["Ferite Ricucite"] = {
356642,
357769,
358403,
},
["Evocazione: Vil'thras"] = {
356643,
},
["[DNT] Gate"] = {
356648,
},
["Moving [DNT]"] = {
356655,
1229289,
1250773,
},
["Impronta Caotica - Ombra"] = {
356656,
},
["Impronta Caotica - Arcano"] = {
356658,
},
["Impronta Caotica - Gelo"] = {
356659,
},
["Impronta Caotica - Natura"] = {
356660,
},
["Impronta Caotica - Fuoco"] = {
356661,
},
["Scarica Rifrattiva"] = {
356663,
},
["Rifratto"] = {
356669,
},
["Scorta dei Rifornimenti d'Assalto"] = {
356670,
},
["Potere: Scudo di Rifrazione"] = {
356672,
},
["Caraffa Oscura di Zovaal"] = {
356676,
356683,
356688,
},
["Degustazione d'Animum"] = {
356677,
},
["[DNT] Trade"] = {
356678,
},
["Missile Rogue"] = {
356679,
},
["Canto di Guerra Decantato"] = {
356687,
},
["[DNT] Eligible To Trade"] = {
356691,
},
["Commerciante Impegnato"] = {
356694,
},
["Complete Steps (DNT)"] = {
356698,
356782,
356861,
356872,
356906,
},
["Armonia di Silfaglia"] = {
356705,
364861,
},
["Regno Selvaggio"] = {
356707,
358250,
},
["Funghifauce Dubbi"] = {
356708,
356709,
356715,
356754,
},
["Can I Leave Yet [DNT]"] = {
356710,
356725,
356728,
},
["Mormorii di Ner'zhul"] = {
356713,
},
["Danni del Missile Rogue"] = {
356718,
},
["Puntura della Chimera"] = {
356719,
},
["Veleno di Scorpide"] = {
356723,
},
["Being Ambushed [DNT]"] = {
356724,
356726,
356729,
},
["Veleno di Ragno"] = {
356727,
},
["Veleno di Vipera"] = {
356730,
},
["Fardello di Malogrido"] = {
356731,
357045,
},
["Fucili al Plasma VK"] = {
356735,
},
["Danni del Fucile al Plasma VK"] = {
356737,
},
["Scommessa dello Sciocco"] = {
356740,
356779,
},
["Fedora di Scorta di Fianc"] = {
356742,
},
["Cappellino Incantevole"] = {
356743,
},
["Mod Velocità Cavalcatura: Velocità Compagno Drago Livello 1"] = {
356747,
},
["Mod Velocità Cavalcatura: Velocità Compagno Drago Livello 2"] = {
356748,
},
["Mod Velocità Cavalcatura: Velocità Compagno Drago Livello 3"] = {
356749,
},
["Modifica Arma"] = {
356750,
356752,
356753,
},
["Apparizione Tormento Boss Finale"] = {
356755,
},
["[DNT] Carry Stuff"] = {
356756,
367297,
},
["Salsa Scivolosa"] = {
356757,
357457,
},
["[DND] Oil Slicked"] = {
356761,
},
["[DNT] Carry Food Stuffs"] = {
356762,
},
["Scudo dei Giurafauce"] = {
356764,
356928,
},
["[DNT] Serve Food"] = {
356765,
},
["Baluardo dei Giurafauce"] = {
356770,
356804,
356805,
356807,
},
["Riparazione Carrozza"] = {
356771,
},
["Cerchio Oscillante"] = {
356772,
356856,
},
["Esposizione dei Silfi"] = {
356773,
356774,
},
["All'erta"] = {
356786,
},
["[DND] Cosmetic - Spin Out"] = {
356787,
},
["Vortice del Vespro Furioso"] = {
356789,
364733,
},
["Portale: Tazavesh"] = {
356792,
356793,
1251551,
},
["Malganis Update Credit [DNT]"] = {
356797,
},
["Scommessa Persa"] = {
356799,
},
["Play Scene [DNT]"] = {
356800,
377238,
377398,
377400,
377430,
400708,
401051,
405187,
406111,
406135,
406136,
406137,
412521,
413102,
416080,
421280,
421869,
424453,
425148,
426326,
428069,
433274,
433529,
434123,
435400,
436050,
440712,
449893,
449902,
449903,
449904,
449905,
459822,
460653,
461334,
461458,
462923,
462925,
462927,
462928,
462943,
462944,
463952,
464238,
466558,
468611,
468678,
469170,
470980,
1215041,
1216396,
1217229,
1217687,
1217809,
1217814,
1218361,
1223136,
1224206,
1224986,
1225169,
1225874,
1232563,
1235138,
1239998,
1256095,
1264208,
1266499,
1271917,
1280214,
1281599,
},
["Calcaluce Sacro"] = {
356802,
},
["Grab Bunny [DNT]"] = {
356806,
},
["Evocatore della Devastazione"] = {
356809,
},
["Evocatore della Conservazione"] = {
356810,
},
["Disgiunzione Frustrante"] = {
356812,
},
["Evocatore Iniziale"] = {
356816,
},
["Contusione dei Giurafauce"] = {
356817,
356819,
357114,
},
["Insegnamenti Sinistri"] = {
356818,
364859,
},
["Fiamme Mortali"] = {
356820,
},
["Mina Artiglio d'Orso"] = {
356821,
},
["Danni della Mina Artiglio d'Orso"] = {
356823,
},
["Scarpette da Danza"] = {
356827,
357540,
360831,
},
["Zanna Gocciolante"] = {
356828,
356829,
356831,
},
["[DNT] Arm VFX Right"] = {
356830,
},
["[DNT] Arm VFX Left"] = {
356832,
},
["[DNT] Summon Tauralus"] = {
356833,
356834,
},
["[DNT] Cancel Tauralus"] = {
356836,
},
["[DNT] Ping Tauralus"] = {
356837,
},
["Brivido della Battaglia"] = {
356838,
},
["[DNT] Area Trigger Visual"] = {
356839,
356841,
361642,
400938,
409390,
410347,
410817,
418411,
436813,
437459,
468793,
1239457,
1245548,
1251662,
1265514,
1269262,
1292134,
1293492,
1294196,
1302980,
1308782,
1312074,
},
["Maw Spirit (DNT)"] = {
356840,
},
["[DNT] Blood Stains"] = {
356842,
1232653,
},
["Fiamme Nere"] = {
356844,
},
["Sfere della Fauce Esplosive"] = {
356853,
},
["Phylactery Revives Kel'Thuzad Cosmetic"] = {
356859,
356876,
356879,
},
["Canzoni Rock N Roll"] = {
356860,
},
["Guardia Runica del Dominio"] = {
356863,
356867,
},
["North Side  Rename Spawn Spell"] = {
356864,
},
["Morte Dirompente"] = {
356865,
356869,
356875,
},
["[DNT] Serve Drink"] = {
356866,
473534,
1226651,
},
["Rune del Dominio"] = {
356873,
},
["Play Movie and Despawn Summons"] = {
356874,
},
["Cuore dei Silfi"] = {
356877,
356881,
364856,
},
["[DNT] Poorly Forged Security Credentials"] = {
356878,
},
["Volo Preso"] = {
356883,
},
["[DNT] Ghostly Appearance"] = {
356889,
},
["[DNT] RTC Maldraxxus"] = {
356891,
},
["Sigillo della Creazione dei Venthyr"] = {
356895,
},
["[DNT] Passable Forged Security Credentials"] = {
356899,
},
["initial Khaliiq RP done [DNT]"] = {
356909,
},
["Caricato per la Battaglia"] = {
356910,
},
["Risonanza Metallica"] = {
356911,
},
["Baionetta del Tauralus"] = {
356912,
},
["Fauce del Gigante"] = {
356913,
},
["Catena di Custodia"] = {
356929,
356930,
356932,
357691,
},
["Consegna Reliquia"] = {
356931,
356933,
356934,
356935,
356936,
356937,
356938,
356939,
356940,
1245757,
},
["Venti della Corona di Ghiaccio"] = {
356941,
356986,
},
["Emersione dagli Abissi"] = {
356944,
356945,
356946,
},
["Maw Lieutenant A Interaction Marker Dummy [DNT]"] = {
356947,
},
["Maw Lieutenant B Interaction Marker Dummy [DNT]"] = {
356948,
},
["Maw Lieutenant C Interaction Marker Dummy [DNT]"] = {
356949,
},
["Maw Lieutenant D Interaction Marker Dummy [DNT]"] = {
356950,
},
["Tormento Perpetuo"] = {
356952,
356953,
},
["Rituale dell'Ombra della Fauce"] = {
356956,
},
["Ricerca del Reliquiario"] = {
356960,
},
["Bestie Affini"] = {
356962,
},
["Urla di Terrore"] = {
356963,
356966,
356969,
},
["Furia dei Giurafauce"] = {
356965,
},
["Manrovescio d'Ultraluce"] = {
356967,
},
["Maschera Infestata"] = {
356968,
},
["Furia Ultraterrena"] = {
356970,
},
["Perfidia Persistente"] = {
356975,
},
["Schianto del Terrore Profanatore"] = {
356981,
356982,
357364,
357365,
},
["[DNT] Party Aura"] = {
356983,
},
["Tempesta Iraconda"] = {
356987,
356988,
},
["Equipaggiamento da Arrampicata"] = {
356998,
},
["Aggrappato"] = {
357003,
371801,
400210,
406852,
1268667,
},
["[DNT] Customs Entrance Teleport"] = {
357004,
},
["Consumo Ira"] = {
357011,
357015,
357017,
},
["Fischietto Acuto"] = {
357012,
},
["Concussione Consecutiva"] = {
357018,
357021,
357025,
},
["Ritirata di Scheggialuce"] = {
357019,
357197,
357200,
357201,
},
["Preparazione Kit dell'Offerta"] = {
357020,
},
["[DNT] Aura Update Interact"] = {
357022,
},
["[DNT] Ping The Gang"] = {
357024,
},
["[DNT] Ping: Main Console"] = {
357026,
},
["Bomba d'Ultraluce"] = {
357029,
357042,
},
["Scheggia Inquietante di Bek"] = {
357031,
},
["Scheggia Inquietante di Jas"] = {
357032,
},
["Scheggia Inquietante di Rev"] = {
357033,
},
["Scheggia Inquietante di Cor"] = {
357034,
},
["Scheggia Inquietante di Kyr"] = {
357035,
},
["Scheggia Inquietante di Tel"] = {
357036,
},
["Scheggia Inquietante di Dyz"] = {
357037,
},
["Scheggia Inquietante di Oth"] = {
357038,
},
["Scheggia Inquietante di Zed"] = {
357040,
},
["Cuore Scaldato"] = {
357044,
},
["Jump to End Point [DNT]"] = {
357048,
},
["Scheggia Desolata di Bek"] = {
357049,
},
["Scheggia Desolata di Jas"] = {
357050,
},
["Scheggia Desolata di Rev"] = {
357051,
},
["Scheggia Desolata di Cor"] = {
357052,
},
["Scheggia Desolata di Kyr"] = {
357053,
},
["Scheggia Desolata di Tel"] = {
357054,
},
["Scheggia Desolata di Dyz"] = {
357055,
},
["Scheggia Desolata di Oth"] = {
357056,
},
["Scheggia Desolata di Zed"] = {
357057,
},
["Scheggia Profetica di Bek"] = {
357058,
},
["Scheggia Profetica di Jas"] = {
357060,
},
["Scheggia Profetica di Rev"] = {
357061,
},
["Scheggia Profetica di Cor"] = {
357062,
},
["Scheggia Profetica di Kyr"] = {
357063,
},
["Scheggia Profetica di Tel"] = {
357064,
},
["Scheggia Profetica di Dyz"] = {
357065,
},
["Scheggia Profetica di Oth"] = {
357066,
},
["Scheggia Profetica di Zed"] = {
357067,
},
["Scheggia Portentosa di Oth"] = {
357068,
},
["Scheggia Portentosa di Bek"] = {
357069,
},
["Scheggia Portentosa di Jas"] = {
357071,
},
["Scheggia Portentosa di Rev"] = {
357072,
},
["Scheggia Portentosa di Cor"] = {
357073,
},
["Scheggia Portentosa di Kyr"] = {
357074,
},
["Scheggia Portentosa di Tel"] = {
357075,
},
["Scheggia Portentosa di Dyz"] = {
357076,
},
["Scheggia Portentosa di Zed"] = {
357077,
},
["Scaldacuore"] = {
357078,
},
["Spruzzo di Tè"] = {
357079,
},
["Rilascio delle Grida"] = {
357087,
357090,
},
["[DNT] Kill Credit: Tea"] = {
357088,
},
["Fendente di Carne"] = {
357091,
357239,
},
["[DNT] Kill Credit: Situation"] = {
357092,
},
["[DNT] Bear Credit"] = {
357093,
},
["[DNT] Moar Bears"] = {
357095,
},
["Cosmetic - Carry Barrel"] = {
357099,
},
["Cosmetic - Carry Box"] = {
357100,
},
["Portale d'Incursione: Oribos"] = {
357102,
},
["Onda di Stasi Arcana"] = {
357109,
},
["Catene della Fauce"] = {
357110,
},
["[DNT] Automa Sound Test - Talk Emote"] = {
357111,
},
["Fervore dei Giurafauce"] = {
357115,
},
["[DNT] Automa Sound Test - Talk Question Emote"] = {
357117,
},
["[DNT] Automa Sound Test - Talk Exclaim Emote"] = {
357118,
},
["Offerta Finale"] = {
357122,
},
["Ululato Gelasangue"] = {
357123,
},
["Mietitura d'Agonia"] = {
357125,
357126,
357127,
},
["Catene del Secondino"] = {
357128,
357129,
360158,
},
["Dono della Mostruosità"] = {
357141,
},
["Aculeo della Brace"] = {
357143,
},
["Detecting (DNT)"] = {
357151,
},
["[DNT] Kill Credit: Tea Shenanigans Done"] = {
357156,
},
["Fuori di Tè"] = {
357158,
},
["Comprensione dello Studioso"] = {
357163,
357168,
},
["[DNT] You Did It"] = {
357164,
},
["Tomo delle Costruzioni Mostruose"] = {
357169,
},
["Raffica Potenziata"] = {
357172,
357173,
357177,
},
["Odyn Wants Everyone Silent (DNT)"] = {
357175,
},
["[DNT] Ping Bear"] = {
357176,
},
["Energize (Fills in 70s) [DNT]"] = {
357178,
},
["Cancel Odyn Wants Everyone Silent (DNT)"] = {
357180,
},
["Forza nella Fedeltà"] = {
357185,
},
["Tecnica Doppia"] = {
357188,
357189,
1245669,
1245677,
},
["Vulnerabilità Stellare"] = {
357190,
357700,
},
["Assaggiatore di Teotar"] = {
357191,
},
["Turbinio Oscuro"] = {
357192,
},
["Evocazione: Marauder"] = {
357193,
},
["Cancel Auras for Quest on Abort  (DNT)"] = {
357195,
},
["Theotar Gossip (JDA)"] = {
357202,
},
["Pira"] = {
357211,
357212,
373467,
373471,
373630,
393568,
431148,
431151,
431152,
1236970,
},
["Empowered Flight (Forced)"] = {
357215,
},
["Rilascio Anime"] = {
357219,
357220,
357221,
1271067,
1271075,
},
["Stella Vagante"] = {
357226,
357228,
},
["Potenziatore di Cronoluce"] = {
357229,
},
["Pulsazione Errante"] = {
357238,
357256,
},
["Pulsar Visual"] = {
357241,
},
["Calore Fragoroso"] = {
357242,
357257,
357258,
},
["Evocazione: Madrepietra"] = {
357244,
},
["Evocazione: Uther"] = {
357246,
366486,
},
["Adunata degli Alleati della Congrega"] = {
357251,
372041,
372042,
372043,
},
["[PH] Test Vehicle Summon"] = {
357264,
},
["[DND] Summon - Vehicle - A Triangle Car"] = {
357265,
},
["Calcio Rotante della Coda di Drago"] = {
357266,
},
["Fuoco Infernale di Zovaal"] = {
357267,
357268,
357269,
357272,
357273,
357324,
},
["Guardastelle"] = {
357276,
},
["Sparizione Pulsazione"] = {
357277,
},
["Brivido di Morte"] = {
357278,
357279,
357282,
357283,
},
["Fontana di Dolore"] = {
357280,
},
["Taglio d'Energia"] = {
357281,
1231315,
1231759,
},
["[DNT] Ping Little Bear"] = {
357285,
},
["Morsa del Fiume"] = {
357286,
357288,
},
["Borsa di Sicurezza"] = {
357287,
},
["Spirito di Ka-Sha"] = {
357293,
357318,
357326,
357335,
},
["Sifone di Calore"] = {
357294,
357297,
357303,
357304,
},
["[DNT] Test Spell"] = {
357296,
400151,
415647,
1294922,
},
["Preda Isolata"] = {
357300,
357305,
357323,
388113,
},
["Lama della Notte"] = {
357320,
357322,
357529,
357671,
},
["Torrente dell'Anima Fiammeggiante"] = {
357327,
357328,
357329,
357331,
357333,
},
["Raggi Sundog"] = {
357336,
},
["[[DND] Summon Tracking Missile 1"] = {
357338,
},
["[DND] Summon Tracking Missile 2"] = {
357339,
},
["[DND] Summon Tracking Missile 3"] = {
357342,
},
["Fiamme del Fato"] = {
357343,
357350,
357351,
357352,
357353,
},
["[DND] Summon Tracking Missile 1a - Area Trigger"] = {
357344,
},
["Raggio Sundog"] = {
357346,
},
["Scudo del Destino"] = {
357354,
},
["Onde Cineree"] = {
357356,
357357,
357422,
357423,
},
["Flagello Ardente"] = {
357359,
357360,
357361,
},
["Phase: Hide Korthia Intro Players [DNT]"] = {
357368,
},
["Acciaio Affilato"] = {
357369,
},
["[DND] Tracking Missile Damage Dummy Signal"] = {
357372,
},
["Sentenza d'Esilio"] = {
357374,
357376,
357378,
357380,
357411,
},
["[DND] Target Lock"] = {
357375,
},
["Cella di Lusso del Carceriere"] = {
357381,
357383,
},
["Rivelazione Segreti"] = {
357382,
357385,
357386,
},
["Forgiaschegge Fiammeggianti"] = {
357387,
357388,
357389,
357390,
},
["Primo Incontro con Tal-Galan"] = {
357393,
},
["Folata Straziante"] = {
357394,
357396,
357397,
357398,
},
["Sorpresa di Sire Denathrius!"] = {
357401,
},
["Raffica di Dardi d'Anima"] = {
357402,
},
["Canto Disarmonico"] = {
357404,
},
["Evocazione: Dirt Devil"] = {
357405,
},
["Evocazione: Battle Trak"] = {
357406,
},
["Evocazione: Havac"] = {
357407,
},
["Aculei di Carapace Venati di Gelo"] = {
357409,
},
["Funghifauce Evoluti"] = {
357410,
357433,
},
["Stop Scaring [DNT]"] = {
357412,
},
["Start Scaring [DNT]"] = {
357413,
},
["Braci Forgiate tra le Fiamme"] = {
357414,
357415,
357416,
357417,
357418,
},
["Ping Theotar: Summon [DNT]"] = {
357420,
},
["Ping Theotar: Desummon [DNT]"] = {
357421,
},
["Evocazione Visione"] = {
357424,
},
["Sparizione Visione"] = {
357425,
},
["Semi di Fuoco"] = {
357429,
357430,
357435,
},
["Assolo Infetto"] = {
357436,
},
["Prima Piuma del Factotum"] = {
357437,
357666,
},
["Radici Vuote"] = {
357441,
357449,
357455,
},
["Radici Fameliche"] = {
357442,
357443,
},
["[DNT] Artifact Creation"] = {
357444,
357456,
},
["So'leah Death Effects [DNT]"] = {
357446,
},
["Sbandata per Chiazza d'Olio"] = {
357458,
},
["Visione Oculare della Fauce"] = {
357459,
},
["Regno dell'Ombra in Miniatura"] = {
357460,
357463,
357470,
357474,
357475,
357476,
357477,
},
["Sazio!"] = {
357461,
408747,
408750,
408751,
415032,
},
["Banchetto Infinito di Teotar"] = {
357462,
},
["Campo di Rallentamento"] = {
357464,
358416,
},
["Camminata di Tal-Galan"] = {
357465,
},
["Sparpagliatore K.OS Armato"] = {
357466,
},
["Danni dello Sparpagliatore K.OS"] = {
357467,
},
["Banchetto Perpetuo"] = {
357469,
},
["[DND] KO Scatterpack Trigger"] = {
357471,
},
["Reliquia Stellare Finta"] = {
357472,
},
["[DNT] Artifact Collection"] = {
357473,
},
["Polvere d'Ombra"] = {
357478,
424492,
431298,
},
["Convocazione di Elune"] = {
357479,
},
["[DNT] Sax"] = {
357484,
},
["Ossessione Musicale"] = {
357485,
357572,
},
["Rinforzo dell'Assalto"] = {
357487,
357488,
357490,
},
["Linimento Cinereo"] = {
357489,
},
["Covenants Arrive (DNT)"] = {
357492,
},
["Paralisi Perpetua"] = {
357495,
357500,
},
["Spuntone Vitale"] = {
357497,
},
["REUSE ME - Unused Spell"] = {
357501,
},
["Protezione della Sentinella"] = {
357502,
357504,
388057,
393777,
},
["Schianto Gelaossa"] = {
357507,
357510,
},
["Rullo di Tamburi"] = {
357513,
357517,
412750,
412755,
},
["Tomba di Gelaossa"] = {
357515,
358256,
358258,
358269,
},
["Mutanima"] = {
357516,
357521,
},
["Trascinamento del Vuoto"] = {
357518,
357651,
},
["[DNT] Sticks"] = {
357519,
},
["[DNT] Guitar"] = {
357523,
},
["Leggenda del Grandanimum"] = {
357528,
358935,
358936,
358937,
358939,
},
["[DNT] Player Pings Emeni"] = {
357530,
},
["Sciame della Rovina"] = {
357535,
357536,
357539,
357561,
},
["[DNT] Disassemble"] = {
357537,
},
["Evocazione: Piccolo Abominio"] = {
357538,
},
["Accordo Squarciante"] = {
357542,
},
["Rovina Persistente"] = {
357544,
},
["Reliquia di Maldraxxus"] = {
357545,
},
["Personalizzatore Pilota 19.9.3"] = {
357546,
},
["Reliquia dei Kyrian"] = {
357548,
},
["Reliquia della Caccia Selvaggia"] = {
357552,
},
["Kit per Auto-imbalsamazione"] = {
357556,
},
["Reliquia del Mietitore"] = {
357562,
},
["Colore Successivo"] = {
357563,
},
["Guanti Lunghi Fiammeggianti"] = {
357565,
357566,
},
["[DNT] Owl Visage"] = {
357568,
},
["[DNT] Emeni Clone Ping"] = {
357570,
},
["Fuocobrado Stigio"] = {
357573,
357576,
357578,
357580,
},
["Marchio del Campione"] = {
357575,
},
["[DNT] Teleport to Font of Fealty"] = {
357579,
},
["Maestria del Campione"] = {
357582,
},
["Brutalità del Campione"] = {
357584,
},
["Offerta Tributo"] = {
357585,
358607,
358617,
358618,
358620,
358621,
},
["Occhi di Elune"] = {
357586,
},
["Giudizio di Elune"] = {
357587,
357597,
},
["Fardello della Divinità"] = {
357589,
357773,
359003,
},
["Armamenti Dormienti"] = {
357590,
357592,
357593,
357594,
},
["Squartamento Gelido"] = {
357591,
},
["Colore Precedente"] = {
357599,
},
["Selezione ed Evocazione"] = {
357600,
},
["Fili del Fato Esposti"] = {
357602,
357611,
357612,
357613,
357614,
357615,
357686,
358546,
},
["Posizione dello Spezzassedio"] = {
357604,
357607,
},
["[DNT] Emeni Done Ping"] = {
357606,
},
["Pugnale della Ferita Necrotica"] = {
357609,
},
["Nebbia della Fauce"] = {
357622,
},
["Summon Test Bot"] = {
357624,
357625,
},
["Sfiato di Mortegelida"] = {
357631,
357638,
},
["Consiglio della Guerriera della Notte"] = {
357632,
},
["[DNT] Hammering State"] = {
357637,
},
["Protezione dell'Anima di Gelo"] = {
357641,
},
["Parametri della Luce: Segrete Impenetrabili"] = {
357642,
},
["Clone di Uther Attivo"] = {
357645,
},
["Clone di Uther Scomparso"] = {
357647,
},
["Clone di Jaina Attivo"] = {
357648,
},
["Clone di Jaina Scomparso"] = {
357649,
},
["Modello Successivo"] = {
357654,
},
["Modello Precedente"] = {
357655,
},
["Schegge di Cristallo"] = {
357657,
422250,
422272,
422273,
422294,
},
["Lancio di Schegge di Cristallo"] = {
357658,
357659,
},
["Maintain: Dragon 1 [DNT]"] = {
357660,
},
["Summon: Dragon 1 [DNT]"] = {
357661,
},
["Clone di Bolvar Attivo"] = {
357662,
},
["Clone di Bolvar Scomparso"] = {
357663,
},
["Carne Cristallina"] = {
357664,
357665,
},
["Cannone di Vetro"] = {
357667,
357668,
357669,
357670,
372260,
390428,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
