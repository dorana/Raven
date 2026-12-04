local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "itIT" then return end

local spells = {
["Item - Demon Hunter T20 Vengeance 2P Bonus"] = {
242228,
},
["Item - Demon Hunter T20 Vengeance 4P Bonus"] = {
242229,
},
["Sigillo della Versatilità"] = {
242230,
},
["Item - Druid T20 Balance 2P Bonus"] = {
242231,
},
["Accelerazione Astrale"] = {
242232,
1299499,
1299500,
1299501,
},
["Item - Druid T20 Balance 4P Bonus"] = {
242233,
},
["Item - Druid T20 Feral 2P Bonus"] = {
242234,
},
["Item - Druid T20 Feral 4P Bonus"] = {
242235,
},
["Item - Druid T20 Guardian 2P Bonus"] = {
242236,
},
["Item - Druid T20 Guardian 4P Bonus"] = {
242237,
},
["Item - Druid T20 Restoration 2P Bonus"] = {
242238,
},
["Item - Hunter T20 Beast Mastery 2P Bonus"] = {
242239,
},
["Item - Hunter T20 Beast Mastery 4P Bonus"] = {
242240,
},
["Item - Hunter T20 Marksmanship 4P Bonus"] = {
242241,
242242,
},
["Mira Critica"] = {
242243,
},
["Item - Hunter T20 Survival 2P Bonus"] = {
242244,
},
["Item - Hunter T20 Survival 4P Bonus"] = {
242245,
},
["Item - Mage T20 Arcane 2P Bonus"] = {
242246,
242248,
},
["Presenza Letale"] = {
242247,
},
["Item - Mage T20 Fire 2P Bonus"] = {
242249,
},
["Item - Mage T20 Fire 4P Bonus"] = {
242250,
},
["Critico Massiccio"] = {
242251,
},
["Item - Mage T20 Frost 2P Bonus"] = {
242252,
},
["Massa Congelata"] = {
242253,
},
["Item - Mage T20 Frost 4P Bonus"] = {
242254,
},
["Item - Monk T20 Brewmaster 2P Bonus"] = {
242255,
},
["Item - Monk T20 Brewmaster 4P Bonus"] = {
242256,
},
["Item - Monk T20 Mistweaver 2P Bonus"] = {
242257,
},
["Item - Monk T20 Mistweaver 4P Bonus"] = {
242258,
},
["Item - Monk T20 Windwalker 2P Bonus"] = {
242259,
},
["Item - Monk T20 Windwalker 4P Bonus"] = {
242260,
},
["Item - Paladin T20 Holy 2P Bonus"] = {
242261,
},
["Item - Paladin T20 Holy 4P Bonus"] = {
242262,
},
["Item - Paladin T20 Protection 2P Bonus"] = {
242263,
},
["Item - Paladin T20 Protection 4P Bonus"] = {
242264,
},
["Protezione del Vendicatore"] = {
242265,
},
["Item - Paladin T20 Retribution 2P Bonus"] = {
242266,
},
["Item - Paladin T20 Retribution 4P Bonus"] = {
242267,
},
["Item - Priest T20 Discipline 2P Bonus"] = {
242268,
},
["Item - Priest T20 Discipline 4P Bonus"] = {
242269,
},
["Item - Priest T20 Holy 2P Bonus"] = {
242270,
},
["Item - Priest T20 Holy 4P Bonus"] = {
242271,
},
["Item - Priest T20 Shadow 2P Bonus"] = {
242272,
},
["Item - Priest T20 Shadow 4P Bonus"] = {
242273,
},
["Vilpredatore in Fuga"] = {
242591,
242592,
242593,
},
["Item - Rogue T20 Assassination 4P Bonus"] = {
242274,
},
["Item - Rogue T20 Assassination 2P Bonus"] = {
242275,
},
["Item - Rogue T20 Outlaw 2P Bonus"] = {
242276,
},
["Item - Rogue T20 Outlaw 4P Bonus"] = {
242278,
},
["Item - Rogue T20 Subtlety 2P Bonus"] = {
242279,
},
["Item - Rogue T20 Subtlety 4P Bonus"] = {
242280,
},
["Item - Shaman T20 Elemental 2P Bonus"] = {
242281,
},
["Item - Shaman T20 Elemental 4P Bonus"] = {
242282,
},
["Item - Shaman T20 Enhancement 2P Bonus"] = {
242283,
},
["Item - Shaman T20 Restoration 2P Bonus"] = {
242287,
},
["Item - Shaman T20 Restoration 4P Bonus"] = {
242288,
},
["Item - Warlock T20 Affliction 2P Bonus"] = {
242290,
},
["Item - Warlock T20 Affliction 4P Bonus"] = {
242291,
},
["Item - Warlock T20 Demonology 2P Bonus"] = {
242293,
},
["Item - Warlock T20 Demonology 4P Bonus"] = {
242294,
},
["Item - Warlock T20 Destruction 2P Bonus"] = {
242295,
},
["Item - Warlock T20 Destruction 4P Bonus"] = {
242296,
},
["Item - Warrior T20 Arms 4P Bonus"] = {
242297,
},
["Item - Warrior T20 Arms 2P Bonus"] = {
242298,
},
["Item - Warrior T20 Fury 2P Bonus"] = {
242299,
},
["Sete Furente"] = {
242300,
},
["Item - Warrior T20 Fury 4P Bonus"] = {
242301,
},
["Item - Warrior T20 Protection 2P Bonus"] = {
242302,
},
["Calcarovina Zibellino"] = {
242305,
},
["Caos Fuso"] = {
242306,
242308,
242309,
},
["Attivazione Falso Dispositivo Exodar"] = {
242310,
},
["Raffica Sapida"] = {
242311,
242312,
242314,
},
["Item - Druid T20 Restoration 4P Bonus"] = {
242313,
},
["Efflorescenza Sbocciante"] = {
242315,
},
["Coscienza Sporca"] = {
242325,
242327,
424856,
},
["Carica Truce"] = {
242326,
242328,
242329,
242330,
},
["Creature - Acceleration"] = {
242331,
242332,
},
["Backup Kill Credit"] = {
242341,
377977,
},
["Divisione Fiammeggiante"] = {
242358,
},
["[DNT] General Trigger 1"] = {
242361,
},
["[DNT] General Trigger 10"] = {
242362,
},
["[DNT] General Trigger 15"] = {
242363,
},
["[DNT] General Trigger 25"] = {
242364,
},
["Cosmetic Tornado"] = {
242371,
},
["Item - Warrior T20 Protection 4P Bonus"] = {
242373,
},
["Thunderaan Talking Head - Intro"] = {
242374,
},
["Kil'jaeden Take Off Sound"] = {
242377,
},
["Evocazione: Sputabile"] = {
242379,
243167,
},
["Highmountain Scene Visual"] = {
242380,
},
["Venti d'Ombra"] = {
242382,
242388,
271868,
271869,
},
["Cosmetic - Void Shader"] = {
242383,
281446,
},
["Annichilimento Arcano"] = {
242386,
242394,
272927,
272929,
272930,
272931,
},
["Fase d'Ombra"] = {
242392,
250000,
},
["Barriera di Fiamma"] = {
242393,
},
["Scarico del Vuoto"] = {
242397,
242466,
},
["Brawl Quest Marker"] = {
242399,
},
["Set: Piastre Oscure Élite del Gladiatore Maligno"] = {
242408,
242409,
},
["Set: Piastre Oscure del Gladiatore Maligno"] = {
242410,
242411,
},
["Set: Pelle Vile Élite del Gladiatore Maligno"] = {
242412,
242413,
},
["Set: Pelle Vile del Gladiatore Maligno"] = {
242414,
242415,
},
["Set: Pelle di Drago Élite del Gladiatore Maligno"] = {
242416,
242417,
},
["Set: Pelle di Drago del Gladiatore Maligno"] = {
242418,
242419,
},
["Set: Maglia Inanellata Élite del Gladiatore Maligno"] = {
242420,
242421,
},
["Set: Maglia Inanellata del Gladiatore Maligno"] = {
242422,
242423,
},
["Set: Seta Élite del Gladiatore Maligno"] = {
242424,
242425,
},
["Set: Seta del Gladiatore Maligno"] = {
242426,
242427,
},
["Set: Cuoioferro Élite del Gladiatore Maligno"] = {
242428,
242429,
},
["Set: Cuoioferro del Gladiatore Maligno"] = {
242430,
242431,
},
["Set: Scaglie Élite del Gladiatore Maligno"] = {
242432,
242433,
},
["Set: Scaglie del Gladiatore Maligno"] = {
242434,
242435,
},
["Set: Raso Élite del Gladiatore Maligno"] = {
242436,
242437,
},
["Set: Raso del Gladiatore Maligno"] = {
242438,
242439,
},
["Set: Cuoio Élite del Gladiatore Maligno"] = {
242440,
242441,
},
["Set: Cuoio del Gladiatore Maligno"] = {
242442,
242443,
},
["Set: Maglia Rinforzata Élite del Gladiatore Maligno"] = {
242444,
242445,
},
["Set: Maglia Rinforzata del Gladiatore Maligno"] = {
242446,
242447,
},
["Set: Viltela Élite del Gladiatore Maligno"] = {
242448,
242449,
},
["Set: Viltela del Gladiatore Maligno"] = {
242450,
242451,
},
["Set: Piastre Élite del Gladiatore Maligno"] = {
242452,
242453,
},
["Set: Piastre del Gladiatore Maligno"] = {
242454,
242455,
},
["Expel Shadows Ended Convo"] = {
242456,
},
["Expel Shadows Started Convo 01"] = {
242457,
},
["Abbraccio dell'Oceano"] = {
242459,
242460,
242461,
242462,
242463,
242464,
242465,
242467,
242474,
303301,
},
["Biscotto a Forma d'Animale"] = {
242473,
},
["Emanazione d'Ombra"] = {
242475,
242476,
},
["Olio di Vilpetalo"] = {
242477,
},
["Dardo Furioso"] = {
242481,
},
["Overspark Talking Head"] = {
242484,
},
["Assalto Avvelenante"] = {
242488,
257436,
257437,
},
["Grido delle Anime Perdute"] = {
242494,
},
["Tossina Incessante"] = {
242497,
},
["Set: Piastre Oscure del Combattente Maligno"] = {
242498,
242499,
},
["Set: Pelle Vile del Combattente Maligno"] = {
242500,
242501,
},
["Set: Pelle di Drago del Combattente Maligno"] = {
242502,
242503,
},
["Set: Maglia Inanellata del Combattente Maligno"] = {
242504,
242505,
},
["Set: Seta del Combattente Maligno"] = {
242506,
242507,
},
["Set: Cuoioferro del Combattente Maligno"] = {
242508,
242509,
},
["Set: Scaglie del Combattente Maligno"] = {
242510,
242511,
},
["Set: Raso del Combattente Maligno"] = {
242512,
242513,
},
["Set: Cuoio del Combattente Maligno"] = {
242514,
242515,
},
["Set: Maglia Rinforzata del Combattente Maligno"] = {
242516,
242517,
},
["Set: Viltela del Combattente Maligno"] = {
242518,
242519,
},
["Set: Piastre del Combattente Maligno"] = {
242520,
242521,
},
["Conferma"] = {
242522,
310190,
311572,
313504,
313505,
372077,
372094,
1300654,
1300657,
},
["Passo Accelerato"] = {
242523,
242527,
},
["Terrore dagli Abissi"] = {
242524,
242525,
246560,
251526,
251531,
270625,
275621,
279897,
279901,
1233592,
1233594,
1233595,
1233596,
1234397,
1234398,
1234399,
1234400,
1234401,
1261118,
},
["Salvataggio Cuccioli"] = {
242529,
242727,
},
["[DNT] General Trigger 30"] = {
242531,
},
["[DNT] General Trigger 35"] = {
242532,
},
["[DNT] General Trigger 40"] = {
242537,
},
["Horde Flag Glow Visual"] = {
242539,
},
["Calice del Chiaro di Luna"] = {
242541,
},
["Infusione di Luna"] = {
242543,
},
["Fel-touched Herb Cosmetic"] = {
242546,
},
["Tributo del Vuoto"] = {
242547,
1237157,
1263342,
},
["Tuono Valoroso"] = {
242548,
},
["Vilfocus"] = {
242551,
1215355,
1215360,
1215387,
1215388,
1215708,
},
["Prigione del Sangue"] = {
242552,
},
["Tempesta di Lame Ombrose"] = {
242553,
242556,
242561,
364271,
},
["Frantumazione Lame Ombrose"] = {
242557,
},
["Schieramento Bersagli Terrestri"] = {
242559,
242787,
},
["Alliance Flag Glow Visual"] = {
242562,
},
["[DNT] General Trigger 50"] = {
242567,
},
["Cambio Parziale di Mondo"] = {
242569,
},
["Gufo Spettrale"] = {
242570,
},
["Dardo Spettrale"] = {
242571,
255999,
270493,
315076,
318773,
388741,
393265,
1295122,
1295125,
},
["Globo d'Immolazione"] = {
242574,
242576,
242577,
242578,
},
["Kill Credit - Examine Crystal"] = {
242579,
},
["Imp in Fuga"] = {
242587,
242588,
242589,
242594,
},
["Fuga Demoniaca"] = {
242595,
252309,
},
["Fascio Fatuo"] = {
242598,
242627,
},
["Fregio Superiore degli Spezzalegione"] = {
242603,
},
["Vigore Demoniaco"] = {
242611,
242612,
},
["Frammento di Vigore"] = {
242613,
242614,
243627,
243628,
243629,
243630,
244584,
244585,
244586,
244587,
},
["Grazia dei Creatori"] = {
242616,
242617,
},
["Baluardo della Grazia"] = {
242618,
},
["Matrice Purificante"] = {
242619,
},
["Mano Guida"] = {
242622,
248747,
},
["Macchinazioni Fruttuose"] = {
242623,
},
["Scaltrezza dell'Ingannatore"] = {
242628,
242629,
242630,
},
["Sickly Fixate Hidden Aura"] = {
242631,
},
["Stolen Warriors Visible"] = {
242634,
},
["Sforzo di Volontà"] = {
242640,
242642,
317138,
},
["Angoscia Opprimente"] = {
242641,
},
["Tocco Febbrile"] = {
242650,
},
["Ticchettio"] = {
242652,
},
["Escluso"] = {
242656,
},
["Last Call Aura"] = {
242657,
242658,
},
["Teletrasporto: Centro dell'Arena"] = {
242659,
},
["Anime Dissolventi"] = {
242661,
},
["Blup"] = {
242664,
242665,
242671,
242672,
242678,
},
["Bluppato"] = {
242666,
},
["Arena del Valore"] = {
242667,
},
["Cosmetic - Memory Crystal State"] = {
242681,
},
["Summon Talanji's Ride (DNT)"] = {
242682,
},
["Reverse Cast Ride Seat 1 (Talanji)"] = {
242683,
},
["Dissoluzione Manifestazione"] = {
242689,
255460,
},
["Effusione del Vuoto"] = {
242691,
242692,
},
["Dissoluzione Ombre"] = {
242695,
},
["Soffio di Fuoco Potenziato"] = {
242698,
},
["Recisione Mentale"] = {
242704,
243289,
282384,
},
["[DNT] General Trigger 55"] = {
242706,
},
["Sussurro dell'Ombra"] = {
242707,
},
["Sguardo Sinistro"] = {
242708,
242709,
242710,
242713,
},
["Vampa Sacra"] = {
242715,
},
["Evocazione: Arkhaan"] = {
242716,
},
["Cover Spell - Arkhaan's Plan"] = {
242719,
},
["Rinforzo Rapido"] = {
242722,
},
["Urlo Truce"] = {
242724,
303543,
},
["Forze Folgoranti"] = {
242725,
242731,
242732,
242736,
242737,
242738,
},
["Re Anduin"] = {
242726,
},
["Taglio d'Artiglio"] = {
242735,
263144,
271873,
386107,
},
["Incendiato"] = {
242745,
1264205,
},
["Destinazione: Superficie di Argus"] = {
242746,
244805,
},
["Rimozione Spallacci"] = {
242748,
},
["Rimozione Elmo"] = {
242749,
353385,
},
["Rimozione Scudo"] = {
242750,
},
["Vilguardia Bruta"] = {
242751,
242752,
242753,
},
["Scudo del Vendicatore Superiore"] = {
242754,
242757,
},
["Spawn Cosmetic"] = {
242755,
253695,
253756,
275412,
420106,
},
["Schianto Sgraziato"] = {
242760,
},
["Protettori del Circolo della Terra"] = {
242761,
242762,
242763,
},
["Assassini di Corvolesto"] = {
242764,
242765,
242766,
},
["Scelta Zona di Kul Tiras"] = {
242771,
},
["Radici Vili"] = {
242772,
242779,
242792,
333214,
333217,
},
["Wave 1 Event"] = {
242773,
},
["Wave 2 Event"] = {
242774,
},
["Wave 3 Event"] = {
242775,
},
["Sacerdote Incappucciato"] = {
242776,
242777,
242778,
},
["Crociati della Mano d'Argento"] = {
242781,
242782,
242783,
},
["Destinazione: Eredath"] = {
242784,
244809,
},
["Raffica Consacrata"] = {
242785,
242786,
},
["Maestri della Serenità"] = {
242789,
242790,
242791,
},
["Guardiani del Kirin Tor"] = {
242793,
242794,
242795,
},
["Eco di Ohn'ahra"] = {
242798,
},
["Cacciatori Nobili Oscuri"] = {
242802,
242803,
242804,
},
["Illusione: Tirannia Demoniaca"] = {
242806,
242835,
},
["Custodi del Bosco dei Sogni"] = {
242807,
242809,
242810,
},
["Destinazione: Nucleo del Mondo"] = {
242808,
244810,
},
["Quest Accept Conversation"] = {
242814,
},
["Mille Frustrate"] = {
242815,
242816,
},
["Cavalieri d'Ebano Razziagelo"] = {
242817,
242819,
242820,
},
["Escort Conversation 1"] = {
242818,
},
["Escort Conversation 2"] = {
242821,
},
["Escort Conversation 3"] = {
242822,
},
["Scoperta!"] = {
242826,
},
["Falciata Atroce"] = {
242828,
465166,
465168,
465174,
465177,
465189,
465272,
},
["Ping Alleria"] = {
242829,
},
["Vilsacche Rigonfie"] = {
242830,
},
["Passo del Corvo"] = {
242843,
242844,
},
["Vuoto Potenziato"] = {
242846,
306733,
424259,
},
["Completamento Battaglia per Alto Monte"] = {
242849,
},
["Completamento Battaglia per Val'sharah"] = {
242850,
},
["Vuoto Frenetico"] = {
242853,
},
["Credit - Torvald Killed"] = {
242865,
},
["Criteria Complete Conversation"] = {
242871,
243541,
246939,
},
["Sentinax Cooldown"] = {
242872,
},
["Grancorno di Alto Monte"] = {
242874,
},
["Calcasogni Selvaggio"] = {
242875,
},
["Espulsione Sanguinaria"] = {
242877,
1302013,
1302048,
1302695,
},
["Ippogrifo Alanube"] = {
242881,
},
["Alatempestosa dei Valarjar"] = {
242882,
},
["Volpe da Guerra Malvagia"] = {
242896,
242897,
},
["Raffica di Scarica dell'Ombra"] = {
242901,
},
["Kil'jaden Intro Conversation"] = {
242902,
},
["Furia Arcuata"] = {
242903,
242905,
},
["Bastoncini Fluo"] = {
242908,
},
["Spore Degeneri"] = {
242916,
},
["Raggio Rovente"] = {
242918,
242920,
309701,
1294422,
},
["Hazards: Storm Visual"] = {
242919,
},
["Ventaglio di Lame Virulenti"] = {
242926,
},
["Microfono"] = {
242932,
},
["Camuffato"] = {
242933,
251833,
251835,
254045,
256026,
256028,
276773,
293965,
294042,
294043,
294047,
306920,
308079,
349098,
373011,
373785,
397488,
413258,
428125,
1218508,
},
["Update Phase Shift (Self) and Zone Aura (Self)"] = {
242941,
},
["Evocazione: Mostruosità"] = {
242942,
242944,
1266486,
},
["Poltiglia di Murloc"] = {
242945,
242946,
},
["Kanrethad Power Bar"] = {
242947,
},
["Kanrethad Energize Aura"] = {
242948,
242949,
},
["Corruzione Potenziata"] = {
242954,
318970,
},
["Risucchio d'Anima Superiore"] = {
242956,
},
["Missione Rissa PvP"] = {
242961,
243673,
246267,
306738,
306739,
369856,
369857,
1286457,
},
["Tutt'uno col Vuoto"] = {
242962,
242963,
},
["7.2 Raid World Boss Bonus Roll"] = {
242965,
242966,
242967,
242968,
},
["7.2 Raid World Boss - Bonus Roll Prompt"] = {
242969,
242970,
242971,
242972,
},
["Fulmine della Viltempesta"] = {
242974,
242979,
242982,
243869,
243886,
243889,
},
["Disco Volante Magico"] = {
242975,
},
["Disco Volante Rimosso"] = {
242976,
242977,
},
["Dark Solitude Safety Clear"] = {
242991,
},
["Nebbia Putrida"] = {
243004,
},
["Completamento Costruzione"] = {
243007,
243008,
243009,
},
["Conversation DNT"] = {
243013,
},
["Prevention Aura DNT"] = {
243014,
243015,
243343,
},
["Abbraccio di Alleria"] = {
243019,
243020,
245314,
253055,
253056,
253057,
},
["Psicoverme dell'Enigmista"] = {
243025,
},
["Locus Walker Convo 1"] = {
243026,
},
["[DNT] Spawn Holograms"] = {
243030,
},
["Locus Walker Convo 2"] = {
243031,
},
["Locus Walker Convo 3"] = {
243032,
},
["Locus Walker Convo 4"] = {
243033,
},
["Fel Titan Intro VO"] = {
243036,
},
["Criteria Complete"] = {
243037,
},
["Set Can't Talk to 1"] = {
243040,
},
["Set Can't Talk to 0"] = {
243041,
},
["Captain Yathae Becomes Active Conversation"] = {
243044,
},
["Dardi Roventi"] = {
243046,
423885,
1280879,
},
["Lunaspyre Becomes Active Conversation"] = {
243047,
},
["Ultimate Time Conversation"] = {
243048,
},
["Kasparian Kill Conversation A"] = {
243051,
},
["Kasparian Kill Conversation B"] = {
243052,
},
["Kasparian Kill Conversation C"] = {
243053,
},
["Teletrasporto: Caverna dei Lamenti"] = {
243054,
},
["Guscio Indurito dal Sale"] = {
243055,
},
["MoonStrike Kill Conversation A"] = {
243056,
},
["MoonStrike Kill Conversation B"] = {
243057,
},
["MoonStrike Kill Conversation C"] = {
243058,
},
["Lunaspyre Kill Conversation A"] = {
243059,
},
["Lunaspyre Kill Conversation B"] = {
243060,
},
["Lunaspyre Kill Conversation C"] = {
243061,
},
["Summon Unstable Portal Boss DNT"] = {
243064,
243065,
243076,
243077,
243078,
243080,
243081,
243082,
243083,
243084,
243085,
},
["Legame Instabile"] = {
243069,
},
["Victory Conversation"] = {
243071,
246087,
246088,
},
["Death Conversation"] = {
243072,
329617,
},
["Fulmine Sismico"] = {
243073,
},
["Creazione Reliquia"] = {
243074,
253033,
254785,
254786,
254787,
254788,
254789,
254790,
254791,
254792,
254793,
254794,
},
["Nether Dissolve Out DNT"] = {
243075,
},
["4 Second Can't Talk"] = {
243079,
},
["Tracciatore Cimitero"] = {
243087,
},
["Detection Aura"] = {
243088,
},
["Shadow of Mephistroth Dissolve Out"] = {
243090,
},
["Capo Squadrone"] = {
243097,
243103,
243105,
},
["Schieramento Squadrone 1"] = {
243099,
},
["Teletrasporto: Giù dal Palco"] = {
243101,
243528,
248241,
248242,
},
["Schieramento Squadrone 2"] = {
243102,
},
["Schieramento Squadrone 3"] = {
243104,
},
["Squad Leader - SPAWNS ARE NOT DONE YET, USE AT OWN RISK"] = {
243106,
},
["Fioritura Esplosiva"] = {
243109,
},
["Rotten Emission Death Aura"] = {
243115,
},
["Mazza Rotante"] = {
243124,
243153,
},
["Tomb of Sargeras - Thal'kiel - 01"] = {
243125,
243130,
},
["Vilpipistrello Orfano"] = {
243136,
},
["Portal Trigger 02 (Red)"] = {
243137,
},
["Piedi Allegri"] = {
243138,
246050,
},
["Travestimento da Custode"] = {
243139,
},
["Tomb of Sargeras - Thal'kiel - 02"] = {
243141,
243142,
},
["Tomb of Sargeras - Thal'kiel - 03"] = {
243143,
243144,
},
["Tomb of Sargeras - Thal'kiel - 04"] = {
243145,
243146,
},
["Tomb of Sargeras - Thal'kiel - 05"] = {
243147,
243148,
243151,
},
["Pillar Cosmetic"] = {
243149,
},
["Tomb of Sargeras - Thal'kiel - 06"] = {
243150,
},
["Conversation - Wave Start"] = {
243162,
},
["Tomb of Sargeras - Thal'kiel - 07"] = {
243169,
243170,
},
["Portale di Tehd"] = {
243172,
},
["Ombre Strazianti"] = {
243173,
},
["Vecchio K'zlotec"] = {
243181,
243186,
},
["Hozen Vaulting DNT"] = {
243185,
},
["Grazia del Danzalame"] = {
243188,
},
["Scoperta della Conoscenza Perduta"] = {
243189,
},
["[DNT] Aluneth - Whispers About Aegwynn"] = {
243191,
243204,
243206,
243250,
243253,
243263,
243268,
},
["Intro Conversation DNT"] = {
243194,
},
["Outro Conversation DNT"] = {
243195,
},
["Chitarra"] = {
243196,
350654,
},
["Odyn"] = {
243199,
},
["Drago della Tempesta del Gladiatore Demoniaco"] = {
243201,
},
["Protezione degli Spezzalegione"] = {
243202,
},
["Shadow Dome State"] = {
243207,
},
["Pietraluna Crescente"] = {
243208,
},
["Ripulitore Derubato"] = {
243209,
243222,
},
["Cannone dell'Ira"] = {
243211,
243235,
243437,
},
["Evocazione: Troll del Sangue"] = {
243213,
},
["Scaglia di K'zlotec"] = {
243216,
},
["World - Send General Trigger 1 To Self - 5s"] = {
243218,
},
["Scherno di Helya"] = {
243223,
},
["Field Promotion - Player Killed Enemy"] = {
243225,
},
["Promozione sul campo"] = {
243226,
},
["Elisir Superiore della Caccia ai Demoni"] = {
243227,
},
["Gloria di Odyn"] = {
243228,
},
["Ufficiale"] = {
243230,
},
["Vilmeteorite"] = {
243232,
},
["Saliva Vilinfusa"] = {
243238,
},
["Kill Credit - Activate Drop Pod"] = {
243239,
},
["Stendardo degli Spezzalegione"] = {
243240,
},
["Saga di Romanzi Rosa"] = {
243244,
},
["Strano Frammento Dimensionale"] = {
243246,
},
["Benda per Occhio Stilosa"] = {
243247,
},
["Evocazione: Barile di Bende per Occhi"] = {
243248,
},
["Tracciatore Benda per Occhio Stilosa"] = {
243249,
},
["Scosso"] = {
243258,
},
["Emozionato"] = {
243259,
},
["Stuzzicato"] = {
243261,
},
["Potenziamento di Elune"] = {
243262,
},
["Pietra della Rovina"] = {
243265,
},
["Luce di Velen"] = {
243267,
1227286,
},
["Teletrasporto: Isola Brumazzurra"] = {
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
["Antidoto al Contagio"] = {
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
["Furia delle Ere"] = {
243290,
347490,
},
["Beam Conflict State"] = {
243291,
},
["Sferzata del Dominio"] = {
243298,
360372,
},
["13° anniversario di WoW"] = {
243305,
},
["Virtos"] = {
243308,
},
["Field Promotion - Promote Generals"] = {
243309,
},
["Teletrasporto: Presidio dell'Esodo"] = {
243310,
254664,
},
["Generale del Fronte di Guerra"] = {
243311,
},
["Stage 4 Conversation"] = {
243312,
265211,
},
["Spiriti degli Eredar Caduti"] = {
243314,
},
["Stage 2 Room 1 Conversation"] = {
243316,
},
["Costume da Trogg"] = {
243317,
},
["Bony Xuk Backup DNT"] = {
243318,
},
["Costume da Verrospino"] = {
243319,
},
["Costume da Yeti Meccanico Pacifico"] = {
243321,
},
["Affilatura Lama"] = {
243322,
322749,
322762,
333484,
369521,
1258357,
1258405,
},
["Orso da Battaglia Bruno"] = {
243323,
},
["Lancio Gettone"] = {
243325,
},
["Incoraggiamento di Guerra"] = {
243327,
},
["Spiriti d'Ombra"] = {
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
["Portale per il Comando Avanzato"] = {
243337,
243340,
},
["Portale: Comando Avanzato"] = {
243338,
},
["Teletrasporto: Fine del Triumvirato"] = {
243339,
},
["Spezzalegione"] = {
243341,
},
["Campana della Nave"] = {
243342,
},
["Terrore Coalescente"] = {
243346,
},
["Terrore Soverchiante"] = {
243349,
},
["Summon Demon"] = {
243354,
},
["Sopportare il Tormento"] = {
243355,
},
["Arsenale: Armamenti della Spada d'Ebano"] = {
243366,
},
["Arsenale: Armamenti della Mano d'Argento"] = {
243367,
},
["Ping Player Aura - 10 seconds DNT"] = {
243368,
},
["Larry Test, Lightbloom"] = {
243372,
},
["Slancio del Vuoto"] = {
243392,
276779,
276780,
1241339,
1241340,
1241834,
},
["Intrappolamento d'Ombra"] = {
243395,
243396,
},
["Evocazione: Massa di Schegge Fatue"] = {
243403,
},
["Evocazione Riflesso dell'Ombra: Disperato"] = {
243404,
},
["Pianta Sferzante Nutritiva"] = {
243406,
},
["Evocazione Riflesso dell'Ombra: Maligno"] = {
243407,
},
["Evocazione Riflesso dell'Ombra: Lamentoso"] = {
243408,
},
["Evocazione: Cucciolo di Cornofurente"] = {
243426,
274348,
},
["Presa di Taeshalach"] = {
243431,
244675,
245990,
252584,
},
["Cucciolo di Cornofurente"] = {
243432,
243434,
},
["The Beam (DNT)"] = {
243436,
},
["Purificazione Acqua"] = {
243440,
},
["Attivazione Sussurro"] = {
243441,
243442,
},
["Esplosione di Sicurezza della Pietra del Vendicatore"] = {
243443,
},
["Guardiano dei Cornofurente"] = {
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
["Infezione Putrida"] = {
243451,
243452,
},
["Ping Direhorn Hatchling"] = {
243453,
},
["Bug 485783 - Positioner difference depending on caster 7.2"] = {
243457,
},
["Whispers of a Frightened World Phasing"] = {
243462,
},
["Dardo Putrido"] = {
243463,
243464,
243465,
395946,
},
["Direhorn Training - Summon Vehicle"] = {
243475,
},
["Infusione Caotica"] = {
243476,
243483,
330408,
},
["Orso Mannaro"] = {
243479,
243595,
},
["Sholazar Guardian Conversation"] = {
243481,
243482,
},
["Notte"] = {
243502,
414789,
417680,
},
["Shrieking Hellbat Non-Target Aura"] = {
243504,
},
["Accetta Conversazione"] = {
243507,
},
["Presenza del Vuoto"] = {
243508,
350141,
350142,
358930,
431239,
434208,
451234,
451235,
455316,
1279165,
1279281,
},
["Vuoto Inevitabile"] = {
243511,
},
["Cercastelle Luminoso"] = {
243512,
},
["Quest Abandon DNT"] = {
243515,
},
["[DNT] General Trigger 53"] = {
243519,
},
["Ombra Turbinante"] = {
243529,
},
["Fonte di Luce"] = {
243532,
451592,
451595,
451597,
},
["Esplorazione del Vuoto"] = {
243535,
},
["Esplosione Persistente"] = {
243536,
},
["Apprendi Insetto da Battaglia Qiraji Nero"] = {
243538,
},
["Teletrasporto: Incursione della Guardia dell'Ombra"] = {
243543,
},
["Vista dello Spirito"] = {
243544,
},
["Evocazione: Imp Fumante"] = {
243547,
},
["Fazione"] = {
243548,
249707,
249751,
253673,
260913,
},
["Prova dello stile"] = {
243549,
},
["Grunt dell'Orda"] = {
243551,
281584,
},
["Missili Sacri"] = {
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
["Trasporto Cesto di Piante"] = {
243569,
243572,
},
["Cerbottana"] = {
243575,
256478,
270302,
270510,
272693,
272704,
277409,
1253745,
1262025,
1262367,
},
["Stella Marina Appiccicosa"] = {
243576,
264742,
},
["Create Speed Trigger"] = {
243583,
},
["Dungeon Finale Convo"] = {
243591,
},
["Cancel Aura DNT"] = {
243609,
},
["Tomb Scene [DNT]"] = {
243614,
},
["Benvenuti a Zuldazar"] = {
243620,
273059,
},
["Speranza Persistente"] = {
243621,
},
["Malignità Persistente"] = {
243622,
},
["Spreco Maligno"] = {
243623,
},
["Lamento Persistente"] = {
243624,
},
["Stretta Lamentosa"] = {
243625,
243626,
},
["Runa dei Mogu"] = {
243632,
248005,
248006,
248007,
248008,
248009,
248010,
248126,
},
["Mogu Rune Visual"] = {
243633,
250621,
},
["Arrivo del Teletrasporto"] = {
243634,
243787,
},
["Spirit Skybox"] = {
243635,
},
["Cimitero Indagato"] = {
243638,
},
["Sisters Intro Conversation"] = {
243640,
},
["Fascio di Corde"] = {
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
},
["Conversation Outro"] = {
243646,
243990,
246499,
249941,
250197,
},
["Ur'zul Incatenato"] = {
243651,
},
["Demonio Vile"] = {
243652,
},
["Abbattimento dell'Anima"] = {
243653,
},
["Paura Incombente"] = {
243654,
243670,
},
["Ti Tengo d'Occhio"] = {
243655,
},
["VPP Glide Mount Test"] = {
243676,
},
["Angeli"] = {
243677,
},
["Possesso Torcia"] = {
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
["Scala -25% - -35%"] = {
243685,
},
["Quiver Visual"] = {
243691,
},
["Evocazione: Lettura"] = {
243695,
},
["Comprensione del Lunagufo"] = {
243697,
},
["Addestramento al Combattimento dei Cornofurente"] = {
243698,
},
["Evocazione: Mazza"] = {
243701,
245271,
},
["Launch Personal Phase Event"] = {
243703,
},
["Evocazione: Abby Lewis"] = {
243704,
},
["Abby è Vicina"] = {
243706,
},
["Presa Oscura"] = {
243716,
243717,
252360,
343504,
343509,
343521,
345832,
1294279,
1294282,
},
["Arsenale: Lame da Guerra di Azzinoth"] = {
243721,
},
["Mangianeve"] = {
243724,
},
["Riflesso di Massa"] = {
243739,
},
["Activate Cheat Death Aura"] = {
243748,
},
["Rosso"] = {
243755,
261129,
291520,
309971,
466243,
},
["Scelta Zona di Zandalar"] = {
243756,
},
["Blu"] = {
243761,
261138,
291522,
},
["Objective 3 - Ambush"] = {
243776,
},
["Sparizione Riflesso Disperato"] = {
243778,
},
["Credit - Agatha"] = {
243786,
},
["Sanguinante"] = {
243791,
243792,
267064,
320147,
361410,
371794,
374862,
375416,
464181,
},
["Anima Maledetta"] = {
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
["Cercavene Guizzante"] = {
243795,
},
["Bomba del Vilvulcano"] = {
243796,
},
["Esplosione del Vilvulcano Fuso"] = {
243797,
},
["Indicatore della Mappa"] = {
243801,
},
["Map Marker (100 Yds)"] = {
243802,
},
["Temp Fire Visuals"] = {
243804,
},
["Distruzione Idolo"] = {
243807,
},
["Scorta del Convoglio"] = {
243817,
},
["Evocazione: Mascotte Preferita Casuale"] = {
243819,
},
["Outro Scene (DNT)"] = {
243824,
},
["Difesa del Capitano Lungamazza"] = {
243826,
},
["Scatto nel Panico"] = {
243830,
},
["Crescita Rapida"] = {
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
["Nutrimento..."] = {
243833,
244020,
274235,
},
["Laser Field - L to R"] = {
243834,
},
["Morti di Cromie"] = {
243836,
245930,
245947,
},
["Laser Field - Visual"] = {
243837,
246789,
},
["Evocazione: Cornofurente Giovane"] = {
243840,
},
["Campo Laser"] = {
243842,
},
["Anima Luccicante"] = {
243844,
243845,
},
["Direhorn Training - Teleport Upon Vehicle Abandon"] = {
243848,
245697,
},
["Spawn Bunny"] = {
243850,
},
["Laser Field - Targeted"] = {
243851,
},
["Cursed Soul - Ping"] = {
243852,
},
["Prima Imboscata"] = {
243854,
},
["Escort Start Trigger"] = {
243856,
},
["Safe Rune State 02"] = {
243857,
},
["Hazard Rune State 02"] = {
243863,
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
["Colpo di Catapulta"] = {
243874,
},
["Seconda Imboscata"] = {
243882,
},
["Guida Viverna"] = {
243885,
},
["Evocazione: Yorrick"] = {
243887,
},
["Pony Gonfiabile Blu"] = {
243888,
347874,
347887,
347891,
},
["Evocazione: Inseguitore dell'Ombra"] = {
243890,
248305,
254588,
254589,
254590,
},
["Conversation: Escort Kaja"] = {
243892,
},
["Dall'Altra Parte"] = {
243894,
243895,
244951,
},
["Larva di Zecca del Terrore"] = {
243902,
},
["Teletrasporto: Andorhal"] = {
243905,
},
["Teletrasporto: Stratholme"] = {
243907,
302185,
321674,
},
["Teletrasporto: Pozzo dell'Eternità"] = {
243911,
246179,
},
["Pony Gonfiabile Arancione"] = {
243913,
},
["Pony Gonfiabile Verde"] = {
243914,
},
["REUSE ME"] = {
243916,
259865,
307198,
356884,
},
["Teletrasporto: Lega dei Draghi"] = {
243918,
247195,
247992,
},
["Pterrordattilo"] = {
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
["Maledizione dell'Anima Vincolata"] = {
243924,
},
["Incremento di Velocità del Pony Gonfiabile"] = {
243933,
},
["Spruzzo Saccheggiante"] = {
243940,
244011,
},
["Corruzione Insidiosa"] = {
243941,
},
["Sanità Estratta"] = {
243942,
},
["Cornofurente"] = {
243944,
},
["Tomo della Sanità Svanente"] = {
243952,
250998,
},
["Possente Pirata"] = {
243955,
},
["Control Aura"] = {
243957,
243975,
},
["Distance Check"] = {
243959,
},
["Azione di Disturbo"] = {
243962,
299491,
346076,
},
["Solo nell'Oscurità"] = {
243963,
244326,
336201,
},
["Tormento del Fuoco"] = {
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
["Tormento delle Ombre"] = {
243973,
243974,
},
["Tormento del Gelo"] = {
243976,
243977,
},
["Tormento del Vile"] = {
243979,
243980,
},
["Mondo Collassante"] = {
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
["Medaglione di Furiafiamma"] = {
243988,
243991,
243992,
},
["Decapitato"] = {
243993,
},
["Demolitore Empireo"] = {
243994,
243996,
},
["Calmed State"] = {
243995,
},
["Test - BJI"] = {
243998,
},
["Sbarramento di Viltempesta"] = {
244000,
244001,
244004,
},
["Marchio..."] = {
244009,
},
["Evocazione: Notley"] = {
244010,
283398,
},
["Bitume Incendiario"] = {
244012,
255247,
255258,
255294,
255783,
255784,
255788,
396975,
},
["Bastoncini Fluo Verdi"] = {
244014,
246229,
},
["Bastoncini Fluo Viola"] = {
244015,
246218,
246228,
},
["Varco: Xoroth"] = {
244017,
244073,
244075,
244111,
244112,
248538,
257939,
},
["Pietraguida del Profeta"] = {
244018,
},
["Squarcio Fiammeggiante"] = {
244021,
314777,
314792,
314796,
},
["Evocazione: Famiglio del Signore del Vuoto"] = {
244022,
253698,
},
["Bombardamento dell'Ammiraglia"] = {
244030,
244031,
},
["Squartamento di Fiamma"] = {
244033,
244208,
245463,
254654,
256216,
},
["Zannascura di Smeraldo"] = {
244034,
244035,
},
["Istruttore del Sonnellino"] = {
244036,
},
["[DNT] General Trigger 16"] = {
244039,
},
["Preda Marchiata"] = {
244042,
244068,
244522,
257156,
322563,
},
["Evocazione: Carrello Minerario A"] = {
244045,
},
["Evocazione: Carrello Minerario B"] = {
244046,
},
["Evocazione: Carrello Minerario C"] = {
244047,
},
["Mine Cart FX"] = {
244048,
},
["Dono del Distruttore"] = {
244049,
244050,
},
["Creazione Equipaggiamento"] = {
244052,
285433,
},
["Toccato dall'Anima"] = {
244053,
251444,
},
["Toccato dall'Ombra"] = {
244055,
264679,
264680,
284556,
453619,
},
["Aspirazione di Corruzione"] = {
244056,
244578,
},
["Fuoco di Corruzione"] = {
244057,
244471,
},
["Sguardo Desolato"] = {
244064,
244441,
244442,
244768,
},
["Follia del Traditore"] = {
244066,
244067,
},
["Peso dell'Oscurità"] = {
244069,
244071,
244679,
254429,
254444,
340691,
340692,
},
["Cacciatore dell'Ombra"] = {
244070,
252105,
},
["Tocco Magmatico"] = {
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
["Reame Fisico"] = {
244074,
},
["Istruttore del Fuoco Lunare"] = {
244076,
},
["Istruttore di Danza"] = {
244079,
},
["Creature - Summon Direhorn Hatchling"] = {
244080,
},
["Physical Realm (Cosmetic)"] = {
244087,
},
["Movimento dello Schermo"] = {
244088,
278233,
345525,
362049,
419124,
423303,
425482,
437959,
472050,
1226538,
1245710,
1251161,
1251162,
1251163,
1308245,
},
["Eredar Brute After Death"] = {
244090,
},
["Abbraccio Necrotico"] = {
244093,
244094,
244097,
},
["Rinforzi Pesanti"] = {
244101,
},
["Warfronts - Barrens - Day Manager"] = {
244102,
},
["Evocazione: Rifu"] = {
244104,
},
["Sfera Consumante"] = {
244107,
244115,
244131,
244159,
254403,
},
["Direhorn Training - Reset Course"] = {
244117,
},
["Memento di Tyrande"] = {
244120,
244134,
},
["Stato Verme"] = {
244121,
},
["Kill Credit - Beacon Placed"] = {
244123,
},
["Conversation - Notley Grabbed"] = {
244127,
},
["Varco: Rancora"] = {
244129,
244136,
244137,
244138,
244139,
248539,
257941,
},
["Detonazione Consumante"] = {
244130,
251366,
258013,
},
["Bwu'ja Ispirato"] = {
244140,
},
["Ingresso Capsula"] = {
244141,
},
["Cieli Ostili"] = {
244143,
},
["Varco: Nathreza"] = {
244144,
244145,
244146,
244148,
244149,
248537,
257942,
},
["Cuccioli di Lunagufo"] = {
244151,
244155,
244157,
244158,
},
["Apprendimento Incantesimo"] = {
244156,
244207,
246039,
435312,
},
["Fiamma Magmatica"] = {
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
["Assalto Psichico"] = {
244172,
314077,
},
["Rifornimento Aereo"] = {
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
["Nutrimento Cucciolo di Lunagufo"] = {
244188,
},
["Annullamento Fazioni (Squadra Viola)"] = {
244192,
},
["Annullamento Fazioni (Squadra Oro)"] = {
244196,
},
["Runa della Velocità di Movimento"] = {
244198,
468984,
1285615,
},
["Zuppa di Murloc"] = {
244199,
},
["Necropolis Summon Bwu'ja"] = {
244201,
},
["Sbocciagiglio Curativo"] = {
244203,
251122,
},
["Set: Piastre Oscure Élite del Gladiatore Violento"] = {
244210,
244211,
},
["Set: Piastre Oscure del Combattente Violento"] = {
244212,
244213,
},
["Set: Piastre Oscure del Gladiatore Violento"] = {
244214,
244215,
},
["Set: Pelle Vile Élite del Gladiatore Violento"] = {
244216,
244217,
},
["Set: Pelle Vile del Combattente Violento"] = {
244218,
244219,
},
["Set: Pelle Vile del Gladiatore Violento"] = {
244220,
244221,
},
["Set: Pelle di Drago Élite del Gladiatore Violento"] = {
244222,
244223,
},
["Set: Pelle di Drago del Combattente Violento"] = {
244224,
244225,
},
["Set: Pelle di Drago del Gladiatore Violento"] = {
244226,
244227,
},
["Set: Maglia Inanellata Élite del Gladiatore Violento"] = {
244228,
244229,
},
["Set: Maglia Inanellata del Combattente Violento"] = {
244230,
244231,
},
["Set: Armatura Inanellata del Gladiatore Violento"] = {
244232,
244233,
},
["Set: Seta Élite del Gladiatore Violento"] = {
244234,
244235,
},
["Set: Seta del Combattente Violento"] = {
244236,
244237,
},
["Set: Seta del Gladiatore Violento"] = {
244238,
244239,
},
["Set: Cuoioferro Élite del Gladiatore Violento"] = {
244240,
244241,
},
["Set: Cuoioferro del Combattente Violento"] = {
244242,
244243,
},
["Set: Cuoioferro del Gladiatore Violento"] = {
244244,
244245,
},
["Set: Scaglie Élite del Gladiatore Violento"] = {
244246,
244247,
},
["Set: Scaglie del Combattente Violento"] = {
244248,
244249,
},
["Set: Scaglie del Gladiatore Violento"] = {
244250,
244251,
},
["Set: Raso Élite del Gladiatore Violento"] = {
244252,
244253,
},
["Set: Raso del Combattente Violento"] = {
244254,
244255,
},
["Set: Raso del Gladiatore Violento"] = {
244256,
244257,
},
["Set: Cuoio del Combattente Violento"] = {
244258,
244259,
},
["Set: Cuoio Élite del Gladiatore Violento"] = {
244260,
244261,
},
["Set: Cuoio del Gladiatore Violento"] = {
244262,
244263,
},
["Set: Maglia Rinforzata Élite del Gladiatore Violento"] = {
244264,
244265,
},
["Set: Maglia Rinforzata del Combattente Violento"] = {
244266,
244267,
},
["Set: Maglia Rinforzata del Gladiatore Violento"] = {
244268,
244269,
},
["Set: Viltela Élite del Gladiatore Violento"] = {
244270,
244271,
},
["Set: Viltela del Combattente Violento"] = {
244272,
244273,
},
["Set: Viltela del Gladiatore Violento"] = {
244274,
244275,
},
["Set: Piastre del Combattente Violento"] = {
244276,
244279,
},
["Set: Piastre Élite del Gladiatore Violento"] = {
244277,
244278,
},
["Set: Piastre del Gladiatore Violento"] = {
244280,
244281,
},
["Clearing Scene"] = {
244285,
},
["Spezzanemici"] = {
244291,
245458,
254655,
256224,
258686,
},
["Velen Escort 2"] = {
244295,
},
["Risorse per l'Enclave (4.000)"] = {
244301,
},
["Convo - 2nd Ambush"] = {
244306,
},
["Carica Scheggiante"] = {
244307,
245718,
245719,
},
["Teletrasporto: Miniere della Morte"] = {
244311,
},
["Assalto Plasmante"] = {
244312,
254919,
257978,
},
["Mina di Fuoco"] = {
244313,
},
["Portale Potenziato: Xoroth"] = {
244316,
244318,
244487,
},
["Portale: Xoroth"] = {
244319,
244320,
244393,
244488,
254507,
254508,
},
["Occhi del Cacciatore dell'Ombra"] = {
244324,
},
["Evocazione: Rokhan"] = {
244325,
262138,
262139,
262140,
285776,
285777,
},
["Riverbero di Fiamma"] = {
244328,
},
["Shadow Dissolve In"] = {
244331,
},
["Accampamento Conteso"] = {
244333,
244702,
244703,
},
["Terza Imboscata"] = {
244334,
},
["Luminosità Fulminante"] = {
244339,
},
["Lancio Gioco"] = {
244343,
296983,
},
["Cannone Portatile"] = {
244345,
},
["End Trigger"] = {
244347,
},
["Sconfinamento"] = {
244350,
262334,
1245416,
1245761,
},
["Necropolis Maintain Bwu'ja"] = {
244351,
},
["Barriera Distrutta"] = {
244380,
},
["Benedizione di Karabor"] = {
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
["Egida delle Fiamme"] = {
244383,
246707,
},
["Rovi Pungenti"] = {
244384,
},
["Sfregio Psichico"] = {
244388,
253306,
253417,
},
["Viliniettore"] = {
244390,
244414,
333496,
333497,
},
["Barriera in Distruzione"] = {
244394,
245192,
},
["Raffica Rovente"] = {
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
458147,
},
["Portale: Nathreza"] = {
244401,
246155,
246159,
254514,
254515,
},
["Portale: Rancora"] = {
244404,
244725,
244730,
244734,
246083,
246084,
254510,
254511,
},
["Finale Addestramento"] = {
244413,
},
["Direhorn Training - Course Complete"] = {
244417,
},
["Impulso del Caos"] = {
244418,
244419,
244420,
257972,
257973,
257974,
257976,
257977,
},
["Sfasamento Ombroso"] = {
244433,
247576,
274665,
},
["Tricorno"] = {
244440,
},
["Arcafiamma"] = {
244443,
244714,
},
["Direhorn Training - Update Auras"] = {
244446,
},
["Piattaforma: Nexus"] = {
244450,
},
["Scala Teletrasporto"] = {
244451,
},
["Piattaforma: Xoroth"] = {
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
["Minimietitore 50"] = {
244466,
},
["Congedato"] = {
244474,
},
["Determinazione dell'Anima"] = {
244475,
244619,
244633,
244634,
244637,
},
["Credit - Quartermaster Notley"] = {
244482,
},
["Null Palm (DEPRECATED)"] = {
244483,
244503,
},
["Credit - Ensign Yorrick"] = {
244484,
},
["Credit - Lieutenant Mace"] = {
244485,
},
["Direhorn Training - Complete"] = {
244491,
},
["Antidoto al Bacio della Luna"] = {
244493,
244495,
244496,
247409,
},
["Kill Credit - Training Course Complete"] = {
244499,
},
["Collegamento di Scoppiamana: Marche Occidentali"] = {
244502,
},
["Collegamento di Scoppiamana: Caverna dei Lamenti"] = {
244506,
},
["Sorellanza dei Sargerei"] = {
244509,
},
["Ondata Calmante"] = {
244510,
},
["Piattaforma: Rancora"] = {
244512,
244515,
251145,
},
["Piattaforma: Nathreza"] = {
244513,
245055,
245060,
251146,
},
["Vuoto Infestato"] = {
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
["Vis Prevention"] = {
244521,
},
["Vis Prevention - Cancel"] = {
244523,
},
["Tamburi Cerimoniali"] = {
244524,
244527,
244528,
},
["Saluto di Rastakhan"] = {
244534,
258384,
},
["Rastakhan Throne Approach Conversation"] = {
244535,
},
["Luminosità"] = {
244539,
244540,
268398,
320177,
320184,
387993,
414378,
431402,
438808,
438809,
438810,
1266503,
},
["Committente"] = {
244542,
},
["Evocazione: Frutto Spinoso"] = {
244545,
},
["Prova Assalto Mortale"] = {
244546,
},
["Cromie"] = {
244549,
},
["Il Futuro!"] = {
244550,
},
["Blessing of Akunda - TEMP"] = {
244553,
},
["Soul Remnant Death"] = {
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
["Love is to die completed"] = {
244568,
244569,
},
["Tamburo degli Spiriti"] = {
244573,
},
["Cosmetic - Raptor Plushie Hat DNT"] = {
244577,
},
["Aspirato"] = {
244583,
248819,
392253,
1244511,
},
["Poltiglia del Vuoto"] = {
244588,
1251533,
1251534,
},
["Percorso Desolato"] = {
244589,
244767,
244825,
244831,
244833,
},
["Vilcalore Fuso"] = {
244590,
},
["Credit - Escape into Gol Inath"] = {
244592,
},
["Sfida"] = {
244594,
283789,
459803,
},
["Anima Aspirata"] = {
244595,
244600,
244615,
},
["Espulsione Oscura"] = {
244599,
249994,
358241,
1290434,
},
["Vuoto Condensato"] = {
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
["Summon Spirit - Drum Beat"] = {
244609,
},
["DEBUG"] = {
244611,
},
["Fiamme Eterne"] = {
244612,
244613,
244661,
244664,
245153,
245211,
245277,
},
["Innalzamento Scudo"] = {
244617,
},
["Rilascio Energia del Vuoto"] = {
244618,
},
["Hold Polearm Upright"] = {
244622,
},
["Potenziamento dell'Anima"] = {
244629,
356855,
338924,
338928,
347054,
347055,
347058,
353744,
353745,
356854,
},
["Dolore Bruciante"] = {
244631,
400283,
400284,
400286,
},
["Applicazione Balsamo"] = {
244636,
},
["Previdenza"] = {
244642,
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
["Fixate Phase Aura"] = {
244646,
},
["Evocazione: Spettro"] = {
244652,
244654,
244655,
257680,
318246,
318247,
330789,
330790,
},
["Maschera di Gee'dae"] = {
244658,
},
["Legion Cruiser Cosmetic"] = {
244660,
},
["Send Event: Alleria Appears"] = {
244662,
},
["Calming Crystal Draenei Spawn"] = {
244666,
},
["Boss DEBUG Script"] = {
244669,
},
["Visione di Gee'dae"] = {
244671,
},
["Sabbie Rallentanti"] = {
244672,
244707,
244726,
377838,
},
["Alleria Peers into the Void"] = {
244673,
250677,
},
["Debug Weather"] = {
244674,
},
["Portale di Trasporto"] = {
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
["Sciame di Meteore"] = {
244678,
244680,
244686,
245767,
245769,
245919,
245920,
414433,
414436,
414437,
},
["[DNT] - Credit Talk To Tokka"] = {
244683,
},
["[DNT] - Credit Talk To Javani"] = {
244685,
},
["Tecnica di Taeshalach"] = {
244688,
256208,
},
["Kill Credit - Inspect Abandoned Altar"] = {
244691,
},
["Scie di Fiamme"] = {
244693,
244718,
244736,
247158,
254257,
},
["Accumulo d'Energia"] = {
244697,
280467,
280557,
280572,
382062,
396431,
404561,
408411,
408446,
409574,
409579,
422983,
440613,
445999,
464949,
1217173,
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
["Evocazione: Batteria Aerea Forgialuce"] = {
244710,
255314,
255315,
},
["Pterrordattilo Spettrale"] = {
244712,
},
["Q: 47250 Accepted"] = {
244715,
244723,
},
["Portale Potenziato: Rancora"] = {
244717,
246081,
246082,
},
["Kil'jaeden Outro"] = {
244719,
246240,
},
["AI Cast - Unlocking"] = {
244720,
244727,
244873,
244876,
},
["Eruzione Ombrosa"] = {
244731,
244732,
1269408,
1270212,
1272074,
1286735,
1286736,
1286737,
},
["Tormento di Khaz'goroth"] = {
244733,
250333,
259066,
},
["TBC Timewalking RAID Marker"] = {
244735,
},
["Luce Penetrante"] = {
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
["Tormento di Norgannon"] = {
244740,
250334,
259069,
},
["Ingresso a Zo'bal"] = {
244741,
},
["Drekal è Vicino"] = {
244746,
},
["Evocazione: Drekal"] = {
244747,
248832,
},
["Caccia d'Ombra"] = {
244749,
246658,
1253647,
},
["Oscurità Ululante"] = {
244751,
245538,
},
["Volo: Zul'jan"] = {
244752,
269365,
},
["Preghiere di Arkhaan"] = {
244754,
244755,
244757,
244759,
244760,
244822,
},
["Tormento di Golganneth"] = {
244756,
249793,
259070,
},
["Gallywix & Nathanos Conversation - Zocalo"] = {
244765,
},
["Inizio Vincolo"] = {
244766,
},
["Tentacoli Ombrosi"] = {
244769,
1263537,
1263538,
1263539,
1268722,
},
["Evocazione: Tentacoli"] = {
244770,
245038,
},
["Summon Tentacle Immunity"] = {
244771,
},
["Remove Summon Tentacle Immunity"] = {
244772,
},
["Taglio a Ganascia"] = {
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
["Lame Affamate"] = {
244785,
257938,
},
["7.0 Dungeon - Cathedral of Eternal Night - Bonus Roll Prompt - Boss 04"] = {
244786,
},
["Testa Parlante di Rokhan"] = {
244788,
},
["Direhorn Training - Vehicle Abandon - Ping Controller"] = {
244791,
},
["Volontà Bruciante di Taeshalach"] = {
244792,
},
["\"Your Next Move\" OnAbandon"] = {
244796,
},
["Cuccioli"] = {
244797,
},
["Inferno Oscurante"] = {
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
["Rimasugli"] = {
244819,
244820,
254895,
},
["Campo di Distorsione"] = {
244821,
244824,
},
["Burrasca Fatua"] = {
244834,
},
["Vuoto Pulsante"] = {
244841,
244842,
244843,
428428,
469963,
469964,
472681,
1262521,
1262522,
},
["8.0 Town Crier - Offhand Scroll"] = {
244848,
274049,
},
["8.0 Town Crier - Offhand Scroll Open"] = {
244851,
274048,
},
["Detonazione Caustica"] = {
244853,
244864,
329748,
},
["8.0 Carry Barrel New Anim"] = {
244863,
},
["Knockdown Area Trigger Ping Creator"] = {
244865,
},
["Knockdown Area Trigger"] = {
244866,
252305,
},
["8.0 Carry Sack New Anim"] = {
244867,
},
["Q47529 Abandon"] = {
244871,
},
["8.0 Carry Crate New Anim"] = {
244874,
303500,
},
["Affondo Sprezzante"] = {
244884,
244885,
},
["Corruzione dell'Egida"] = {
244894,
254022,
},
["Visioni dell'Oscurità"] = {
244895,
},
["Rituale dei Reietti"] = {
244896,
252462,
},
["Update Interactions DNT"] = {
244897,
},
["Kill Me"] = {
244898,
},
["Colpo di Precisione"] = {
244900,
428377,
},
["Presenza Catalizzatrice"] = {
244901,
244903,
},
["Emettitore del Vilscudo"] = {
244902,
255140,
},
["Attivazione Vilscudo"] = {
244907,
},
["Disfatta Oscura"] = {
244911,
244913,
244917,
},
["Salasso d'Essenza"] = {
244915,
244918,
246805,
},
["Conversation: Into the Dunes"] = {
244919,
246649,
246651,
246652,
246665,
280354,
},
["Umbral Lasher Base Visual"] = {
244924,
},
["Avvolgimento di Vilseta"] = {
244926,
244942,
244946,
244948,
244949,
244952,
},
["Deformazione del Vuoto"] = {
244934,
244940,
1242840,
1282348,
},
["Evocazione: Tentacoli Potenziati"] = {
244943,
245037,
},
["Evocazione: Piromante"] = {
244944,
},
["Evocazione: Difensore"] = {
244947,
318031,
},
["Grande Entrata"] = {
244950,
330708,
330709,
454769,
},
["Muro dei Lamenti"] = {
244953,
244954,
244955,
245001,
},
["Conteggio Rinforzi"] = {
244958,
},
["Pianure Sinuose"] = {
244960,
244961,
},
["Soul Be Going On"] = {
244963,
},
["Trascinamento Carro"] = {
244964,
},
["Nucleo del Vuoto"] = {
244965,
1282247,
1282248,
1282250,
},
["Consumo d'Ombra"] = {
244966,
},
["Evocazione: Nucleo del Vuoto"] = {
244967,
},
["Sottomissione all'Oscurità"] = {
244968,
339132,
339133,
},
["Donato al Vuoto"] = {
244970,
},
["Anima Assorbita"] = {
244978,
},
["Mounting Check Aura"] = {
244981,
},
["Attivazione Talenti PvP"] = {
244983,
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
["Plant Bomb Override"] = {
245003,
},
["Tentacolo del Vuoto"] = {
245006,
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
["Buccia Scivolosa"] = {
245009,
245012,
},
["Anima della Lama dell'Ombra"] = {
245011,
247509,
},
["Equilibrio del Mastro Birraio"] = {
245013,
},
["Esplosione Latente"] = {
245014,
245018,
},
["Nazmir loa Choice"] = {
245019,
},
["Resti Infuocati"] = {
245022,
245023,
326456,
328578,
328579,
328600,
328658,
},
["Fuoco Indebolente"] = {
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
["Raccolta Vuoto"] = {
245028,
249346,
},
["Accordi Potenti"] = {
245031,
245032,
245140,
},
["Sbalordimento"] = {
245034,
288933,
},
["Evocazione: Brace"] = {
245042,
245056,
245057,
},
["Blood Dissolve In"] = {
245044,
},
["Detonazione Oscura Potenziata"] = {
245045,
},
["Cosmetic - Raptor Eating - DNT"] = {
245047,
},
["Cura Grifone"] = {
245048,
},
["Creazione Cifrario dell'Armata della Luce"] = {
245051,
},
["Richiamo dell'Ombra"] = {
245052,
245054,
356071,
356072,
},
["Creazione Seconda Missiva"] = {
245053,
},
["Distruzione Oscura"] = {
245059,
245064,
341865,
},
["Fan Occasionale"] = {
245063,
},
["Fan Serio"] = {
245065,
},
["Fan Appassionato"] = {
245066,
},
["Tenebre Affamate"] = {
245075,
},
["Cicatrice d'Ombra"] = {
245077,
245100,
245149,
245151,
},
["Portale: Tempio Nero"] = {
245079,
245111,
245173,
245411,
},
["Congedo Carro di Birbanti"] = {
245084,
},
["Water Boss Cosmetic"] = {
245091,
},
["Sbuffo"] = {
245092,
},
["Ondata Demoniaca"] = {
245095,
},
["Fan Numero Uno"] = {
245102,
},
["Ombre Nauseanti"] = {
245104,
245118,
},
["Salto dal Palco"] = {
245105,
246701,
246702,
470094,
470095,
470099,
470100,
},
["Cambiamento"] = {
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
},
["[DNT]Conversation - Post Fight With Jhasan"] = {
245110,
},
["[DNT] - Credit Rescue Mutumba"] = {
245112,
},
["Perforazione Vile"] = {
245115,
},
["Ricezione Messaggio"] = {
245120,
},
["Esplosione Entropica"] = {
245121,
246638,
253290,
308470,
371823,
371826,
1269378,
},
["Abandon - Q47241 - 47244"] = {
245122,
},
["Scelta Cannone"] = {
245124,
},
["Transform Invisible Cannon"] = {
245125,
},
["Alzati, Antaen"] = {
245132,
},
["Sbarramento di Sabbia"] = {
245141,
},
["Tesoro Maledetto di Zem'lan"] = {
245147,
},
["Sulla Folla"] = {
245148,
},
["Yeaaaah"] = {
245152,
},
["Woooh Yeah!"] = {
245154,
},
["Whooooooah!"] = {
245155,
},
["Luce Eterna"] = {
245157,
},
["Kill Credit TK Lahzarrun"] = {
245158,
},
["Mina Entropica"] = {
245159,
245161,
245304,
257262,
},
["Basso"] = {
245160,
},
["Tenebre Opprimenti"] = {
245163,
245240,
337648,
},
["Frammento della Disperazione"] = {
245164,
245165,
245177,
1261647,
},
["Set Vignette Record Override Points DNT"] = {
245171,
},
["Evocazione: Dislocatore di Disintegrazione"] = {
245174,
255147,
},
["Apertura Squarcio del Vuoto"] = {
245176,
},
["Disperazione Eruttiva"] = {
245178,
},
["Intro Convo DNT"] = {
245182,
},
["Nella Lega dei Draghi"] = {
245183,
},
["Crash Targeting Aura"] = {
245187,
},
["Creazione Buccia Scivolosa"] = {
245195,
},
["Cielo del Vuoto"] = {
245196,
1296936,
},
["Void Tendrils 01"] = {
245197,
},
["Void Tendrils 02"] = {
245198,
},
["Picchiata del Fuoco Solare"] = {
245199,
251219,
},
["Ping Mace"] = {
245201,
},
["Void Tendrils 03"] = {
245202,
},
["Void Tendrils 04"] = {
245203,
},
["Decimazione del Vuoto"] = {
245206,
},
["Attack2H"] = {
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
["Assunzione del Comando"] = {
245227,
245229,
},
["Soulbound - Mambu"] = {
245232,
},
["Soulbound - Gee'dae"] = {
245233,
},
["Dal Vuoto"] = {
245235,
245236,
247911,
},
["Void Despair Visual Aura"] = {
245238,
},
["Residuo dell'Angoscia"] = {
245241,
245242,
245244,
249057,
249058,
1263543,
1263544,
1263545,
},
["Risonanza Oscura"] = {
245246,
245247,
245487,
307357,
343089,
},
["Rimozione Cammino del Vuoto"] = {
245248,
253034,
},
["Ora del Tè"] = {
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
["Pallore Spettrale"] = {
245255,
},
["Ira del Profeta"] = {
245262,
246222,
},
["Mace Vis Controller"] = {
245273,
},
["Mace Vis Controller Cancel"] = {
245274,
},
["Trappola del Vuoto"] = {
245278,
245873,
246027,
470698,
},
["Credit - Crossbows Active"] = {
245279,
},
["Collasso del Vuoto"] = {
245280,
245282,
245347,
267008,
306881,
307632,
309466,
309771,
329569,
1228052,
},
["Chromie RP: All Convos Done"] = {
245283,
},
["Piccone da Minatore"] = {
245284,
},
["Annichilimento Potenziato"] = {
245287,
245288,
245354,
},
["Decimazione Potenziata"] = {
245294,
},
["Ribollitura d'Ombre"] = {
245295,
255223,
},
["Event - Guards Attack"] = {
245297,
},
["Tempesta Rovente"] = {
245301,
246014,
254653,
256225,
},
["Create Arena Trigger"] = {
245306,
265940,
},
["Tempesta dell'Oscurità"] = {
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
["Versamento Tè"] = {
245309,
1291417,
},
["Q: 47248 Ancient Urn"] = {
245313,
},
["Q: 47248 Guranteed Urn"] = {
245318,
},
["Appeso"] = {
245319,
},
["Salute di Metallo"] = {
245327,
},
["Sfasamento Fatuo"] = {
245332,
1223426,
},
["Generazione Morte Apparente"] = {
245333,
312607,
337684,
},
["Scudo di Vilsfera"] = {
245334,
},
["Bombardamento Sacro"] = {
245335,
245336,
},
["Feed Moonkin Hatchling (Visual)"] = {
245342,
},
["Feed Moonkin Hatchling (Visual - Poo)"] = {
245345,
},
["Concentrazione Titanica"] = {
245346,
245704,
245825,
251086,
},
["Impulso Titanico"] = {
245348,
245349,
},
["Ancient Troll Spirit - Visual"] = {
245352,
},
["Headhunter Jo Aftermath"] = {
245356,
},
["Disperazione Crescente"] = {
245360,
245362,
329619,
329623,
336182,
},
["Pozzo del Vuoto"] = {
245361,
245365,
245373,
},
["Conteggio Punti"] = {
245363,
},
["Granraffica"] = {
245366,
245368,
},
["Raccolta Lucciole"] = {
245367,
246096,
340097,
},
["Banner Offhand"] = {
245369,
},
["Cresta della Caduta Oscura"] = {
245370,
245371,
250546,
250547,
},
["Timewalking Artifact Mod"] = {
245372,
},
["Blood Spirit Cosmetic Spell with Hover"] = {
245374,
},
["Mojo Beam"] = {
245375,
},
["Mojo Barrier Beam"] = {
245378,
},
["Near Boat Trigger"] = {
245380,
},
["Mira Sanguinaria di Flynn"] = {
245381,
245619,
},
["Lama Tossica"] = {
245388,
245389,
257281,
257282,
},
["Lamento della Naaru"] = {
245393,
245396,
248535,
1254256,
},
["Marchio per Attacco!"] = {
245398,
},
["Attacco!"] = {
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
["Conversation - Enter Drustvar"] = {
245407,
},
["Evocazione: Controllo Addestramento"] = {
245427,
},
["Channeled Spell (Template)"] = {
245430,
},
["Patch Stand"] = {
245432,
},
["Summon Combat 1 Entry Gate"] = {
245433,
},
["Cancel Aura and Update Phase"] = {
245434,
},
["Open Combat 1 Entry Gate"] = {
245435,
},
["Summon Combat 1 Exit Gate"] = {
245436,
},
["Void Rift State"] = {
245439,
},
["Billboard RP"] = {
245441,
},
["Conversation - Billboard"] = {
245443,
},
["Torre Infernale 1"] = {
245447,
},
["Prayer of Healing (Sarah's Precast Missile Test)"] = {
245448,
},
["Evocazione: Gigantosauro"] = {
245450,
267282,
},
["Training Course - Ping Devilsaur & Handlers"] = {
245454,
},
["Dissoluzione Azione"] = {
245455,
},
["Lancio Trappola Gelida"] = {
245456,
245457,
},
["Evocazione: Addestratore 1"] = {
245460,
},
["Evocazione: Addestratore Finale"] = {
245461,
},
["Evocazione: Addestratore 3"] = {
245462,
},
["Offerte al Loa Rana"] = {
245464,
},
["Ricerca di Zulsan"] = {
245465,
},
["Zulsan Evocato"] = {
245466,
},
["Cumulo di Sabbia"] = {
245476,
280298,
280357,
280414,
280471,
},
["Rampino Pronto"] = {
245477,
347381,
},
["Aegwynn Intro Conversation"] = {
245480,
},
["Sperimentazione Oscura"] = {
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
["Liberazione Lucciole"] = {
245491,
},
["GDI Pedestal - Keystone Vendor"] = {
245492,
},
["Raggio Etereo"] = {
245493,
461141,
1227305,
1227306,
1245450,
},
["Evento Offerte Fallito"] = {
245494,
},
["Trigger Remove Stack of Throw Meat"] = {
245496,
},
["Trigger Remove Stack of Release Glowflies"] = {
245497,
},
["Potere del Drago"] = {
245501,
245503,
},
["Remove Stack of Offering Event Aura"] = {
245502,
},
["Ombre Ululanti"] = {
245504,
249212,
},
["Intrappolato nei Fulmini"] = {
245507,
},
["Vuoto Corrompente"] = {
245510,
246591,
246592,
249077,
254614,
284395,
},
["Potenziamento Ombroso"] = {
245512,
245517,
245519,
1229084,
},
["Espulsione Cannone Decimatore"] = {
245515,
},
["Azzeramento Scontro"] = {
245516,
},
["Congelamento Rapido"] = {
245518,
1290646,
},
["Update Phase - Delay 10s"] = {
245521,
},
["Nebbia Entropica"] = {
245522,
254613,
1232287,
},
["Espulsione Cannone Annichilitore"] = {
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
["Aura del Lich"] = {
245535,
1288779,
},
["Annulla Evocazione: Scorta"] = {
245536,
},
["Forgiatura del Cristallo d'Anima"] = {
245537,
},
["Chromie Interact OK"] = {
245539,
},
["Viladattamento"] = {
245542,
},
["GDI Pedestal - Teleport NPC"] = {
245545,
},
["50.000 Oro"] = {
245547,
},
["GDI Pedestal - Gold Vendor"] = {
245548,
},
["[DNT] Trigger Throw Meat Visual"] = {
245554,
},
["[DNT] Throw Meat Visual"] = {
245555,
},
["Open Combat 1 Exit Gate"] = {
245560,
},
["Colpo Aggressivo"] = {
245561,
},
["Coda per Viaggio nel Tempo: Tempio Nero"] = {
245562,
},
["Gioco dei Morsi"] = {
245563,
},
["Frantumazione di Reade"] = {
245564,
},
["Close Combat 1 Entry Gate"] = {
245567,
},
["Krokuun"] = {
245568,
245569,
},
["Arrivo del Dislocatore Forgialuce"] = {
245570,
},
["Smash Others"] = {
245576,
},
["Aura del Signore del Terrore"] = {
245577,
},
["Aura del Satiro"] = {
245578,
},
["Void God Aura"] = {
245579,
},
["Player Check Aura"] = {
245580,
},
["Fiamme di Taeshalach"] = {
245581,
245582,
245583,
},
["Teletrasporto: Ritorno a Karazhan"] = {
245588,
},
["Close Combat 1 Exit Gate"] = {
245589,
},
["Squarcio Energetico"] = {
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
["Cannone Ardianima"] = {
245598,
},
["Collasso Implodente"] = {
245599,
245602,
},
["Aggressione Accelerata"] = {
245600,
247750,
247760,
247902,
247904,
},
["Dardo Ombroso"] = {
245601,
249350,
254621,
306534,
306537,
448912,
1221207,
1236186,
1237745,
1242824,
1246881,
1263264,
1271094,
1277360,
},
["Determinazione del Drago"] = {
245604,
},
["Cronocarisma Passivo"] = {
245607,
},
["Incantesimo di Copertura"] = {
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
["Monete d'Aria"] = {
245616,
245645,
},
["Isola Completa"] = {
245618,
},
["Imprigionamento del Sangue"] = {
245620,
},
["Ceiling Spider Descend"] = {
245624,
},
["Sciabola Turbinante"] = {
245627,
245629,
245630,
245634,
246486,
},
["Fiamma Incontrollata"] = {
245631,
245632,
246060,
},
["Cosmetic - Question Mark White"] = {
245633,
},
["Squadra Viola dell'Alleanza"] = {
245635,
},
["Assolto"] = {
245637,
},
["Combo di Shuriken"] = {
245639,
245640,
},
["Rabbia del Vuoto"] = {
245647,
245648,
245649,
245650,
245651,
1242956,
},
["Serpenti in Cassa"] = {
245654,
},
["Vuoto Arcuato"] = {
245655,
245656,
426283,
430805,
},
["Posizionamento Tavoletta"] = {
245666,
245667,
245668,
245669,
245670,
},
["Fiamme di Khaz'goroth"] = {
245671,
245674,
245937,
},
["Set: Vessillo Intessuto di Mana"] = {
245680,
},
["Set: Abiti del Predatore d'Ossidiana"] = {
245683,
},
["Set: Armatura di Der'izu"] = {
245684,
},
["Set: Tenuta da Battaglia Virtuosa"] = {
245685,
},
["Elegante!"] = {
245686,
392643,
},
["Ombra Oscura"] = {
245687,
443346,
443352,
443362,
},
["Possesso Remo"] = {
245690,
250943,
278111,
},
["Summon Breakable Barrier 1"] = {
245695,
},
["Door Visuals"] = {
245696,
249432,
},
["Arcane Shield Visual"] = {
245698,
},
["Legion Assault Scenario Quest Reset [DNT]"] = {
245699,
245700,
245701,
245702,
},
["Assalto Rovinoso"] = {
245706,
246660,
246671,
254578,
254579,
254581,
},
["Direhorn Training - Vehicle Abandon"] = {
245711,
},
["Rimozione Infusioni"] = {
245713,
},
["Summon Breakable Barrier 2"] = {
245714,
},
["Apertura Barriera"] = {
245716,
245717,
},
["Ferita Oscura"] = {
245722,
254582,
},
["Predacieli di Roccavento"] = {
245723,
},
["Intercettore di Orgrimmar"] = {
245725,
},
["Dump Auras"] = {
245726,
252910,
},
["Consumo Essenza"] = {
245727,
267459,
267809,
283516,
284889,
284891,
285427,
294665,
308409,
308418,
308428,
472761,
472762,
472763,
474557,
1280317,
1280318,
1280319,
},
["Emergenza di Stile"] = {
245730,
},
["Direhorn Training - Clear Quest"] = {
245733,
},
["Rinsecchimento Oscuro"] = {
245735,
249080,
},
["Squartamento del Vuoto"] = {
245736,
254583,
260199,
274242,
277525,
309894,
309997,
317021,
},
["Stiloso!"] = {
245743,
},
["Raccolta Forze"] = {
245754,
},
["Trasmogrificazione di Marcionero"] = {
245755,
},
["Piena Forza"] = {
245759,
},
["Merendine di Nomi"] = {
245760,
},
["Nomi Snacks Visual"] = {
245761,
},
["Essenza della Protettrice della Vita"] = {
245764,
253875,
},
["Scontro del Vuoto"] = {
245766,
245773,
},
["Rottura Oscura"] = {
245774,
245775,
},
["Fuochi d'Artificio della Linea di Partenza"] = {
245776,
},
["Pod Spawn Transition Cosmetic Missile"] = {
245777,
245785,
},
["Fuoriuscita Ombrosa"] = {
245778,
245780,
},
["Eruzione di Vita"] = {
245781,
245782,
245786,
253874,
254506,
255079,
},
["Cambiamento Oscuro"] = {
245783,
245784,
245789,
254070,
254071,
254072,
},
["Difese Rafforzate"] = {
245788,
},
["Pod Retreat Transition Cosmetic Missile"] = {
245791,
245793,
},
["Arpione del Vuoto"] = {
245795,
245796,
245797,
},
["Residuo Oscuro"] = {
245799,
248128,
248129,
248130,
1233105,
1262060,
1262097,
},
["Pergamena dell'Invocatore del Vuoto"] = {
245805,
},
["Fiancheggiamento Ombroso"] = {
245819,
245820,
245821,
245829,
245837,
247245,
247246,
},
["Incubo Inevitabile"] = {
245822,
},
["Potere del Loa Rana"] = {
245831,
245832,
265126,
265128,
},
["Broken Shore Nether Portal onDeath [DNT]"] = {
245834,
245846,
},
["Immunità al Fiancheggiamento Ombroso"] = {
245840,
},
["Ticker Timer"] = {
245845,
},
["Cancel Ticker Timer"] = {
245847,
},
["Launch Emerald Dragonshrine Quest"] = {
245850,
},
["Acchiappaincubi"] = {
245863,
245865,
},
["Quest Launch: Fangcaller Sk'eth"] = {
245867,
},
["Balzo Oscuro"] = {
245875,
245880,
245886,
273657,
273658,
324842,
324849,
1215313,
},
["Relitto della Libagione"] = {
245876,
245878,
},
["Esplosione Devastante"] = {
245879,
248395,
252097,
252450,
252451,
252453,
},
["Planetary Shift"] = {
245881,
245887,
},
["Emanazione di Veleno"] = {
245883,
},
["Assalto Elettrizzante"] = {
245884,
},
["The Libation's Landing - Abandon"] = {
245893,
},
["Vilcanalizzazione Omni"] = {
245899,
248706,
},
["Esercito Spettrale di Norgannon"] = {
245904,
245906,
245908,
245909,
245910,
245921,
246366,
},
["Resti Fusi"] = {
245905,
245916,
},
["Isolato"] = {
245914,
},
["Punto di Salto"] = {
245925,
245929,
245974,
245976,
},
["Grandassalto"] = {
245932,
245936,
245986,
247155,
},
["Risolutezza di Kruul"] = {
245941,
},
["Paracadute Scadente"] = {
245942,
245943,
},
["Broken Shore Nether Portal Daily [DNT]"] = {
245944,
},
["Decompressione Rapida"] = {
245946,
245950,
245954,
},
["Riduzione dei Danni dei Boss Esterni"] = {
245948,
1308596,
1308726,
},
["Discesa Spericolata"] = {
245952,
},
["Evocazione: Brace Potenziata"] = {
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
["Eruzione Fiammeggiante Potenziata"] = {
245960,
},
["[DNT] General Trigger 1 If Quest Complete"] = {
245961,
},
["Red Dragonshrine Gossip Complete"] = {
245962,
},
["Black Dragonshrine Gossip Complete"] = {
245963,
},
["Green Dragonshrine Gossip Complete"] = {
245964,
},
["Blue Dragonshrine Gossip Complete"] = {
245965,
},
["Dissoluzione Illusione"] = {
245966,
312596,
312616,
312701,
312716,
315737,
321213,
321435,
351205,
458977,
},
["Asse Pericolante"] = {
245968,
279979,
279980,
279982,
279985,
},
["Tazza d'Acqua"] = {
245972,
},
["Due Tazze d'Acqua"] = {
245975,
},
["Direzionamento Corridori"] = {
245979,
245980,
1279528,
},
["Manto Oscuro"] = {
245985,
260237,
325476,
335141,
335142,
1282588,
},
["Lucentezza Vigorosa"] = {
245988,
},
["Fiamma Ustionante"] = {
245993,
245994,
245995,
246036,
},
["Deviazione Globo Arcano"] = {
246005,
},
["Dal Vile"] = {
246009,
},
["Arcane Orb Volleyball 1"] = {
246010,
},
["Arcane Orb Volleyball 2"] = {
246011,
},
["Rigenerazione Salute"] = {
246012,
357514,
358106,
358107,
358108,
},
["Rimozione Manto Ombroso"] = {
246013,
},
["Evocazione: Bottino Catturato"] = {
246015,
},
["Captured Loot Visual"] = {
246017,
246018,
246020,
},
["Bottiglia Rotta"] = {
246021,
279087,
},
["8.0 Town Crier - Bell and Scroll"] = {
246022,
},
["Training Course - Ping Devilsaur"] = {
246024,
},
["Verità Inconfutabile"] = {
246025,
},
["Direhorn Combat Training - Immunity"] = {
246028,
},
["Matrice del Cristallo"] = {
246031,
},
["Runa dello Spirito"] = {
246033,
},
["[DNT] General Trigger 99"] = {
246040,
262416,
1244115,
},
["Generic - Instakill Self - Bloody"] = {
246041,
},
["Kill Credit Speak to Romuul"] = {
246044,
},
["Kill Credit Vindicator's Stone History"] = {
246045,
},
["Consunzione Essenza"] = {
246047,
247784,
273396,
},
["Benedizione di Sargeras"] = {
246057,
},
["Eredar Spirit Death State"] = {
246059,
},
["Borsellino del Combattente: Splat"] = {
246061,
},
["Borsellino del Combattente: L'Orso e la Fanciulla"] = {
246064,
},
["Fauna Brutale"] = {
246066,
},
["Borsellino del Combattente: Bel Bada Boom"] = {
246067,
},
["Borsellino del Combattente: Ty'thar"] = {
246068,
},
["Fuochi d'Artificio dell'Ingresso della Gara"] = {
246069,
1279765,
},
["Fuochi d'Artificio della Linea d'Arrivo"] = {
246070,
},
["Borsellino del Combattente: Grugnaguzzo"] = {
246071,
},
["Implosione Catastrofica"] = {
246075,
},
["Impostazioni Artiglieria"] = {
246076,
},
["Evocazione: Artiglieria"] = {
246078,
272111,
},
["Borsellino del Combattente: Nonno Flauto Dolce"] = {
246080,
},
["Ancora di Vilardesia"] = {
246098,
247700,
},
["Borsellino del Combattente: Bruce il Meccanodrillo"] = {
246099,
},
["Borsellino del Combattente: Dippy e Doppy"] = {
246100,
},
["Reverse Ride ARTILLERY SPECIAL"] = {
246101,
},
["Utilizzo Artiglieria"] = {
246102,
},
["Borsellino del Combattente: Ro-Shambo"] = {
246104,
},
["Borsellino del Combattente: Orotron 3000"] = {
246106,
},
["Felslate Anchor - Cancel Aura"] = {
246107,
},
["Borsellino del Combattente: Mingus Scavafossa"] = {
246108,
},
["Sbarramento d'Artiglieria"] = {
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
["Naga Credit Dummy"] = {
246114,
},
["Rabbia Bestiale"] = {
246116,
1277711,
},
["Borsellino del Combattente: Eroe Cieco"] = {
246119,
},
["Item - Hunter T20 Beast Mastery 2P Bonus Driver"] = {
246126,
},
["Turbinio Letale"] = {
246127,
},
["Raggio Divino"] = {
246130,
},
["Palmo Nullo"] = {
246133,
246134,
246135,
246136,
259980,
259982,
259984,
1268916,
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
["Stalla"] = {
246145,
},
["Portale Potenziato: Nathreza"] = {
246154,
246157,
},
["Scarica a Grappolo"] = {
246156,
},
["Sciame di Vilpipistrelli"] = {
246160,
},
["Sguardo della Distruzione"] = {
246161,
246162,
246171,
},
["Incursione della Linea di Faglia"] = {
246169,
},
["Vigore di Argus"] = {
246172,
},
["Ira Vile"] = {
246173,
},
["Cristallo Fuori Controllo"] = {
246174,
246184,
},
["Canalizzazione Vileruzione"] = {
246176,
},
["Teletrasporto: Trono della Regina Azshara"] = {
246178,
},
["Ping Artillery - Cluster"] = {
246181,
},
["Visioni di Zannadoro"] = {
246186,
263442,
},
["Fel Dissolve In"] = {
246187,
},
["Mietitore di Morte"] = {
246191,
329416,
329417,
359117,
},
["Note di Morte Riecheggianti"] = {
246193,
},
["Ping Artillery - AP"] = {
246200,
},
["Carico Munizioni"] = {
246201,
246311,
},
["Proiettile Potenziato d'Azerite"] = {
246203,
},
["Ragnatela Acida"] = {
246208,
249211,
},
["Fiamma Punitiva"] = {
246209,
},
["Maledizione della Presa della Morte"] = {
246210,
},
["Grido dei Malatomba"] = {
246211,
},
["Borsellino del Combattente: Klunk"] = {
246212,
},
["Raffica Sacra"] = {
246213,
246214,
246219,
246254,
},
["Eco dello Spettacolo"] = {
246215,
246216,
},
["Grobathan Credit Dummy"] = {
246217,
},
["Item - Mage T20 Arcane 4P Bonus"] = {
246225,
},
["Alleria Wave Event Starter Conversation"] = {
246234,
},
["Costume Formidabile da \"Xavius\""] = {
246237,
},
["Naxxy Cosmetic"] = {
246238,
246239,
},
["Parte Posteriore del Costume da Cavallo"] = {
246241,
},
["Parte Anteriore del Costume da Cavallo"] = {
246242,
},
["Torre Infernale 2"] = {
246252,
},
["Pesce Lucescaglia"] = {
246253,
},
["Profitt-O-Matic"] = {
246255,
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
["Artillery - Switch to Seat 2"] = {
246268,
},
["Forma di Cromie"] = {
246269,
},
["Maledizione Eterna di Zem'lan"] = {
246270,
248425,
254366,
},
["Artillery - Switch to Seat 3"] = {
246271,
},
["Terrore di Urok"] = {
246275,
},
["Siamo Sotto Attacco!"] = {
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
["Ondata di Grog"] = {
246282,
},
["Cannoni di Zeb'ahari"] = {
246285,
},
["Hearthstation"] = {
246289,
246351,
},
["Mazz-O-Matico"] = {
246290,
},
["Vuoto Entropico"] = {
246291,
246295,
246299,
246306,
},
["Busta Migliorata"] = {
246292,
},
["Dispiegamento Tabellone"] = {
246293,
},
["Inscatolamento"] = {
246294,
},
["Vilcollera"] = {
246296,
246297,
},
["Gioca Partita"] = {
246308,
246343,
},
["Ferita Tetra"] = {
246312,
},
["Artiglieria della Paraxis"] = {
246313,
246315,
248836,
252510,
},
["Essenza di Veleno"] = {
246316,
},
["Lama della Negazione"] = {
246317,
252695,
},
["Soul Drain REMOVED"] = {
246320,
},
["Jinxed REMOVED"] = {
246322,
},
["AI Cast - Opening"] = {
246323,
},
["Forza Entropica"] = {
246324,
246326,
},
["Bastoncini Fluo Perpetui"] = {
246327,
},
["Impeto delle Nebbie"] = {
246328,
},
["Piedi Lesti"] = {
246330,
},
["Eruzione Fatua"] = {
246340,
},
["Whisper all players"] = {
246342,
},
["Morte del Titano"] = {
246344,
},
["Vittorie Padrone di Casa"] = {
246346,
},
["Vittorie Ospite"] = {
246347,
},
["Vista del Cacciatore"] = {
246364,
},
["Pagina del Diario di Rakera"] = {
246378,
},
["Distruzione Ragnatela"] = {
246388,
328317,
},
["Set d'Armi Giocattolo"] = {
246407,
246413,
},
["Sonno dello Scheletro"] = {
246409,
},
["Pergamena in Eredun"] = {
246415,
},
["Legame del Vilcuore"] = {
246421,
248011,
248019,
248022,
248023,
248953,
255222,
},
["Regalo Perfetto"] = {
246422,
},
["Astuzia dei Profanatori"] = {
246423,
},
["Fame di Varimathras"] = {
246424,
},
["Attivazione Guardia del Corpo e Pietra del Vendicatore"] = {
246431,
},
["Warn Players of Fragment of Despair"] = {
246435,
249905,
},
["Lancio Bacchetta da Batterista"] = {
246438,
},
["Volcano Camera Shake - 4 sec"] = {
246439,
},
["8.0 Wheelbarrow New Anim"] = {
246441,
},
["Attivazione Scorciatoia"] = {
246443,
},
["Spiderling Squish Aura"] = {
246448,
},
["Assalto Crepitante"] = {
246450,
274108,
},
["Ticker Leaves"] = {
246452,
},
["Q47599 Abandon"] = {
246453,
},
["Alimentato dal Tormento"] = {
246454,
246455,
247141,
},
["Q 47597 Abandon"] = {
246456,
},
["Maschera di Guerra Dipinta a Mano"] = {
246457,
},
["Evocazione: Riflesso del Terrore"] = {
246461,
},
["Comando Riflessi del Terrore"] = {
246463,
},
["Flusso del Terrore"] = {
246464,
406342,
406343,
406344,
},
["Riflessi del Terrore"] = {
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
["Scivolata del Vuoto"] = {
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
["Musica"] = {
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
["Stato Versatile"] = {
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
["Attivazione Bersaglio del Pozzo del Cuore"] = {
246494,
},
["Image Cosmetics"] = {
246495,
},
["Flame State"] = {
246496,
},
["Apparizione Razziatore"] = {
246511,
},
["Faro Fatuo"] = {
246514,
},
["Protocollo dell'Apocalisse"] = {
246516,
},
["Sabotaging - Summon Horde Researcher"] = {
246517,
},
["Sabotaging - Summon Alliance Surveyor"] = {
246518,
},
["Postura da Guardia dei Tortolliani"] = {
246529,
},
["Gambe in Spalla!"] = {
246541,
},
["Movimento Piedi"] = {
246546,
},
["Placcatura Pesante in Ferro"] = {
246547,
},
["Griglia di Difesa Elettrocinetica"] = {
246548,
},
["Reagente Sperimentale d'Alchimia"] = {
246551,
246553,
},
["Capsula d'Assorbimento dei Fulmini"] = {
246554,
},
["Esplosivi Militari"] = {
246556,
246557,
},
["Scarica d'Adrenalina Minore"] = {
246558,
},
["Patch Greeting"] = {
246565,
},
["AI Cast - Drinking"] = {
246577,
},
["Chitarrista"] = {
246583,
},
["Bassista"] = {
246584,
},
["Batterista"] = {
246585,
350657,
},
["Cantante"] = {
246586,
},
["Skeleton Sleep On Spawn"] = {
246588,
},
["Lame del Vuoto"] = {
246590,
},
["Elementi Focalizzati"] = {
246594,
},
["Detonazione d'Apocalisse"] = {
246599,
246629,
246634,
250533,
251911,
},
["Entropic Mine Radius Cosmetic"] = {
246601,
},
["Sparizione Scheletro"] = {
246622,
},
["Ping Rune - Despawn"] = {
246627,
},
["Cancel All Auras"] = {
246628,
353819,
},
["Siamo di Nuovo Sotto Attacco!"] = {
246635,
246636,
246637,
248753,
248754,
},
["Field Evaluation - Abandon"] = {
246639,
},
["Sale Infinite"] = {
246640,
247796,
},
["Scheggia Oscura"] = {
246641,
246653,
254618,
254619,
419936,
},
["Sottoterra"] = {
246642,
},
["Void Tear Visual"] = {
246643,
},
["Passaggio del Prigioniero"] = {
246644,
},
["Impero dei Sethrak"] = {
246647,
},
["Globo Titanico"] = {
246648,
},
["Aura Timer Scenario di Cromie"] = {
246650,
},
["Esplosione Titanica"] = {
246656,
},
["Esplosione d'Annichilimento"] = {
246666,
303206,
},
["Vuoto Avvinghiante"] = {
246669,
246672,
246673,
246684,
},
["Teleport Players to Argus Vindicaar on Abandon"] = {
246683,
},
["Trasporto Zucca"] = {
246693,
},
["Scarica del Saurolisco"] = {
246694,
},
["Summon Mobile Area Trigger (R to L)"] = {
246695,
},
["Marchio della Negazione"] = {
246697,
},
["Trasporto Carote"] = {
246699,
},
["Laser Field - Area Trigger Visual"] = {
246700,
},
["Trasporto Rape"] = {
246703,
},
["Evocazione: Scudo di Luce"] = {
246709,
248515,
},
["Qualcosa di Potente"] = {
246710,
},
["Zaino Razzo di Cora"] = {
246712,
246716,
247445,
},
["Scarica di Aladuna"] = {
246713,
},
["Summon Mobile Area Trigger (L to R)"] = {
246718,
},
["Decollo!"] = {
246719,
291613,
},
["Blast Off! DNT"] = {
246720,
},
["Summon Mobile Area Trigger (F to B)"] = {
246721,
},
["Granate Razzo"] = {
246722,
246723,
},
["Qualcosa di Roboante"] = {
246725,
},
["Ritorno dello Zaino Razzo"] = {
246727,
255387,
},
["Summon Mobile Area Trigger (B to F)"] = {
246728,
},
["Antisbornia"] = {
246730,
},
["Item - Shaman T20 Restoration 2P Bonus Dummy Crit Marker"] = {
246733,
},
["Raccolta Artefatto"] = {
246734,
},
["Tempo di Recupero"] = {
246735,
298624,
353098,
374398,
436186,
436193,
436194,
},
["Re Rastakhan"] = {
246736,
246737,
},
["Trasporto Carne di Yak"] = {
246738,
291074,
},
["Trasporto Acqua"] = {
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
["Bomba Diabolica"] = {
246746,
246754,
246779,
248214,
},
["Essenza Stabilizzata"] = {
246747,
},
["Volume Critico"] = {
246749,
},
["Tormento Penetrante"] = {
246751,
414777,
414834,
},
["Sfera Mortale Arcana"] = {
246752,
},
["Lama dell'Oblio"] = {
246765,
},
["Scarica di Adrenalina"] = {
246766,
297863,
},
["Risveglio Rastakhan"] = {
246768,
246781,
246782,
},
["Spirito della Pioggia"] = {
246771,
},
["Mente del Caos"] = {
246774,
},
["Globo della Deviazione"] = {
246775,
},
["Esplosione Sanguinosa Minore"] = {
246777,
246838,
258108,
},
["Ping Start Rune"] = {
246778,
},
["Ballo Direzionamento Corridori"] = {
246780,
},
["Disabilita Protezioni"] = {
246783,
},
["Neve Leggera"] = {
246784,
281429,
},
["Door Visual"] = {
246786,
332242,
333058,
},
["Cosmetic Flies"] = {
246790,
},
["Neve Fitta"] = {
246791,
},
["Polverizzatore"] = {
246793,
246798,
246833,
246840,
255617,
},
["Pioggia Leggera"] = {
246794,
418499,
1280926,
},
["Cenere Leggera"] = {
246796,
},
["Cenere Fitta"] = {
246797,
},
["Item - Warrior T20 Arms 2P Bonus Target Finder"] = {
246799,
},
["Localizzazione"] = {
246803,
},
["Lancio della Sfera"] = {
246809,
363403,
},
["Giocoleria della Sfera (Altro, Lento)"] = {
246810,
},
["Giocoleria della Sfera (Altro, Medio)"] = {
246811,
},
["Giocoleria della Sfera (Altro, Veloce)"] = {
246812,
},
["Lancio della Sfera (Ombra), Veloce"] = {
246813,
},
["Lancio della Sfera (Ombra), Medio"] = {
246814,
},
["Lancio della Sfera (Ombra), Lento"] = {
246815,
},
["Lancio della Sfera (Ombra), Se Stesso"] = {
246816,
},
["Giocoleria della Sfera (Se Stesso)"] = {
246817,
},
["Distintivi Fuoritempo"] = {
246818,
},
["Reputazione con Cromie"] = {
246819,
246827,
246828,
},
["Giocoleria della Sfera (Presa)"] = {
246823,
},
["Warfronts Prototype - Troops Spawner"] = {
246825,
},
["Zanne dello Stormo dei Draghi di Bronzo"] = {
246830,
},
["Pelle dello Stormo dei Draghi di Bronzo"] = {
246831,
},
["Ali dello Stormo dei Draghi di Bronzo"] = {
246832,
},
["Favore dello Stormo dei Draghi di Bronzo"] = {
246835,
},
["Salvataggio Sacerdote"] = {
246842,
},
["Annegamento tra Spruzzi"] = {
246844,
},
["Cattura Posizione"] = {
246845,
246979,
246986,
246993,
247010,
},
["Richiamo della Distruzione"] = {
246848,
247159,
},
["Move Alleria Area Trigger"] = {
246858,
},
["Ondata di Missili del Varco"] = {
246859,
246860,
246861,
1262304,
1266430,
},
["Ballo Direzionamento Corridori (Mano Sinistra)"] = {
246862,
},
["Direzionamento Corridori (Mano Sinistra)"] = {
246864,
},
["Innalzamento..."] = {
246868,
246877,
},
["Giocoleria della Sfera (Mancato, Visuale Esplosione)"] = {
246873,
},
["Emersione Spirito Tormentato"] = {
246875,
},
["Apparizione Saprish"] = {
246880,
},
["Mindcraft"] = {
246882,
},
["Esplosione Muro di Ghiaccio"] = {
246883,
},
["Disabilita Dislocatori"] = {
246886,
},
["Fenditura Caotica"] = {
246887,
246898,
302256,
350394,
},
["Attivazione Munizioni Vicine"] = {
246894,
260105,
},
["Munizioni del Devastatore Instabili"] = {
246895,
},
["Attivazione Riflettori"] = {
246899,
},
["Contagio Oscuro"] = {
246900,
},
["Create Ground Target"] = {
246901,
},
["Vincolo Antico"] = {
246902,
},
["Estrazione Fiamme"] = {
246903,
},
["Squartamento Infuocato"] = {
246904,
289355,
},
["Channel Spotlight Ground Target"] = {
246905,
},
["Maledetto"] = {
246908,
246932,
247182,
248423,
248917,
258625,
262278,
262911,
262912,
264840,
272229,
278677,
341767,
341770,
1238241,
1283470,
1283474,
1309980,
},
["Vincolo: Xoroth"] = {
246911,
},
["Ascia Calcificata"] = {
246912,
246914,
},
["Vuoto in Fase"] = {
246913,
},
["Fade to Black - 2 Seconds - Client Scene"] = {
246915,
},
["Vincolamento Infranto"] = {
246916,
246927,
246930,
},
["Decimazione Fuori Controllo"] = {
246919,
246920,
},
["Contenimento del Vuoto"] = {
246922,
},
["Eyecraft"] = {
246924,
},
["Vincolo: Rancora"] = {
246925,
},
["Vincolo: Nathreza"] = {
246929,
},
["Maintain Summon: Flynn Prison Escape"] = {
246931,
},
["Summon Flynn Guardian"] = {
246933,
255486,
},
["Open Lock - Current Target"] = {
246934,
},
["Teletrasporto: Ingresso Posteriore di Neltharion"] = {
246936,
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
["Celerità del Terrore"] = {
246962,
},
["Spine Vili"] = {
246966,
247008,
},
["Divoramento Urok"] = {
246967,
},
["Annichilimento Fuori Controllo"] = {
246971,
},
["Glifo - Frammenti Sospesi"] = {
246972,
246984,
},
["Glifo - Frammenti di Brace"] = {
246975,
246982,
},
["Warn the Tribes Kill Credit"] = {
246977,
},
["Teletrasporto Drago del Tempo"] = {
246980,
},
["Frammenti di Brace"] = {
246981,
},
["Frammenti Fluttuanti"] = {
246983,
},
["Vilferite"] = {
246989,
},
["Larry Test Shake"] = {
246991,
},
["Signore dei Ghoul"] = {
246995,
},
["Glifo - Frammenti Viltoccati"] = {
246997,
246999,
},
["Frammenti Viltoccati"] = {
246998,
},
["Summon TEST"] = {
247000,
},
["Gara Senza Sosta"] = {
247005,
},
["Scatola Ricordo"] = {
247020,
247021,
247022,
247023,
247024,
247025,
},
["Aura della Fase"] = {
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
249032,
249034,
249036,
249038,
249040,
249042,
249988,
250125,
253441,
253444,
253446,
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
263435,
263452,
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
253442,
253445,
253447,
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
263437,
263454,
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
["Frenesia Impazzita"] = {
247038,
},
["Elmion del Gelo"] = {
247042,
257933,
},
["Getaway Boat Interact"] = {
247045,
},
["Ghost State V2 (Purple)"] = {
247046,
},
["Trasporto Bomba"] = {
247050,
454619,
464637,
1279688,
},
["Armamento Bomba"] = {
247056,
},
["Reverse Cast Threat"] = {
247058,
},
["Faro di Zolfo"] = {
247063,
},
["Ingresso Varco"] = {
247069,
},
["Scala 50%"] = {
247070,
},
["Scelta!"] = {
247072,
247080,
},
["Squartamento di Fiamma Potenziato"] = {
247079,
255058,
},
["Sputo di Goblin"] = {
247081,
},
["Chromie - Player Periodic Aura"] = {
247086,
},
["Teletrasporto: Varco"] = {
247087,
247213,
247232,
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
},
["Potere del Drago Passivo"] = {
247089,
247090,
},
["Catalizzata"] = {
247091,
},
["Aggressione Accelerata Passiva"] = {
247092,
},
["Determinazione del Drago Passiva"] = {
247093,
},
["Fortuito"] = {
247094,
247689,
},
["Teletrasporto: Ritorno dal Varco"] = {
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
["Evocazione: Carne di Yak"] = {
247109,
},
["Blessing of the Bronze Dragonflight Passive"] = {
247111,
},
["Lancia della Morte"] = {
247119,
},
["Marmotta Furtiva"] = {
247123,
},
["Tempo Fermato"] = {
247125,
248586,
},
["Manipolazione del Tempo"] = {
247128,
},
["Ammodernamento delle Forniture su Azeroth"] = {
247129,
},
["Create Crystal + Kill Credit"] = {
247137,
},
["Accetta Oscura"] = {
247138,
},
["In Comunione"] = {
247139,
},
["Completamento Prima Cronoscheggia"] = {
247144,
},
["Rivelazione Anima"] = {
247148,
},
["Ambient Scene - Frog Lair"] = {
247150,
},
["Ottenimento Chiave"] = {
247151,
},
["Ottenimento Faro"] = {
247152,
},
["Ottenimento Pietraluna"] = {
247153,
},
["Ottenimento Documenti"] = {
247154,
},
["Bruciatura Bandiera"] = {
247156,
},
["Jobber Kill Credit"] = {
247160,
},
["Anchoring Crystal Kill Credit"] = {
247161,
},
["Dissoluzione Cadavere"] = {
247163,
265640,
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
["Martello Piazzato"] = {
247171,
},
["Lacrime Piazzate"] = {
247172,
},
["Pietra delle Maree Piazzata"] = {
247173,
},
["Possesso Utensili"] = {
247184,
247185,
},
["Rivendicazione di Shalamayne"] = {
247188,
},
["Assalto di Kil'jaeden"] = {
247190,
},
["Sopravvivere a Kalimdor"] = {
247191,
},
["Apertura della Tomba"] = {
247192,
},
["Pozione della Crescita Mostruosa"] = {
247193,
},
["Scontro con l'Ingannatore"] = {
247194,
},
["Maestro delle Pozioni"] = {
247198,
},
["Uscita di Hanzabu"] = {
247199,
},
["Rimozione Uscita di Hanzabu"] = {
247200,
},
["Trappole Sovraccaricate"] = {
247206,
},
["A Spasso per Kalimdor con la Madre Terra"] = {
247212,
},
["Blood Troll Army Scene"] = {
247216,
},
["Maschera Sconvolta degli Impestati"] = {
247219,
},
["Maschera Moicana degli Impestati"] = {
247220,
},
["Maschera Romero degli Impestati"] = {
247221,
},
["Maschera Elettrizzata degli Impestati"] = {
247222,
},
["Maschera Sorridente degli Impestati"] = {
247223,
},
["Maschera Ferita degli Impestati"] = {
247224,
},
["Maschera di Devlynn Styx"] = {
247225,
},
["Mente Vuota"] = {
247226,
},
["Campagna di Azeroth"] = {
247227,
},
["Getaway Boat Conversation 01"] = {
247230,
},
["Nave d'Esplorazione della Legione"] = {
247233,
250380,
},
["Individuato dalla Legione"] = {
247235,
},
["Evocazione: Impresa"] = {
247238,
},
["Bestia Feroce: Rana"] = {
247242,
},
["Vicinanza all'Accampamento"] = {
247243,
247906,
},
["Punto di Pressione"] = {
247255,
278577,
337482,
393053,
},
["Fiale Instabili"] = {
247257,
247283,
247307,
},
["Schiusura Uova Mitiche"] = {
247258,
},
["Evocazione..."] = {
247259,
},
["[DNT] Reverse Cast Ride Seat 1 (Mutumba)"] = {
247263,
},
["Si Torna al Lavoro"] = {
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
257504,
259061,
},
["Al Passo"] = {
247268,
248454,
322703,
348309,
},
["Scene: Out Like Flynn Getaway Boat"] = {
247271,
281331,
},
["Getaway Boat Conversation 02"] = {
247275,
},
["Miniboss Kill Credit"] = {
247278,
},
["Avviso di Rabbia Incontrollata"] = {
247281,
},
["Evocazione: Turalyon"] = {
247282,
},
["Spazzata dell'Aggressore"] = {
247284,
},
["Mantenimento Evocazione"] = {
247287,
284103,
307986,
307991,
307993,
307995,
307997,
307999,
317523,
},
["Poltiglia Strisciante"] = {
247292,
247306,
},
["Summon Kimbul Visual"] = {
247293,
247304,
},
["Teschio Coperto di Melma"] = {
247294,
},
["Coltello Coperto di Melma"] = {
247301,
},
["Osso Coperto di Melma"] = {
247302,
},
["Mojo Antico"] = {
247309,
},
["Vunanju Summon Visual"] = {
247311,
},
["Kill Credit Search Arcatraz"] = {
247313,
},
["Assorbimento Danni Evitabili"] = {
247317,
},
["Globo Rosso"] = {
247321,
},
["Globo Blu"] = {
247322,
},
["Globo Giallo"] = {
247323,
},
["Globo Viola"] = {
247324,
},
["Globo Verde"] = {
247326,
},
["Piccolo Galoppo"] = {
247327,
248455,
},
["Bestie Maledette"] = {
247328,
},
["Evocazione: Ur'zul"] = {
247329,
247374,
252303,
252458,
268001,
},
["Runa Blu"] = {
247331,
},
["Runa Rossa"] = {
247333,
},
["Runa Gialla"] = {
247334,
},
["Runa Viola"] = {
247335,
},
["Runa Verde"] = {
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
["Suono di Tamburi"] = {
247356,
247359,
247538,
247562,
290123,
},
["Cronoscheggia Scatenata"] = {
247357,
247364,
247365,
247366,
},
["Teletrasporto: Conservatorio dell'Arcano"] = {
247363,
},
["Illusione Vile"] = {
247369,
247370,
247371,
247372,
247393,
},
["Granata a Impulsi"] = {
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
["Porta di Stasi del Sigillo"] = {
247377,
},
["Respiro del Torpore"] = {
247379,
247382,
247389,
},
["Zecca Infetta"] = {
247383,
},
["Granata a Impulsi Potenziata"] = {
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
["Pugnalato con Lancia"] = {
247394,
},
["Permanent Feign Death (Submerged Anim)"] = {
247399,
},
["Presenza Bruciante"] = {
247401,
247411,
417583,
417585,
1283546,
1283547,
},
["Incubo Lucido"] = {
247402,
},
["Show Chronoportals POI"] = {
247405,
},
["Azzeramento di Hyjal"] = {
247406,
},
["Azzeramento di Stratholme"] = {
247407,
},
["Azzeramento del Pozzo dell'Eternità"] = {
247408,
},
["Cittadella"] = {
247434,
},
["Barca di Randall"] = {
247435,
},
["Nausea"] = {
247441,
},
["Apparizione Grottesca"] = {
247443,
247447,
247497,
247498,
247499,
},
["Attivazione Spira"] = {
247446,
},
["Dirigibile di Lunacupa"] = {
247448,
},
["Gas del Morbo"] = {
247450,
247569,
249013,
282199,
282242,
282614,
},
["Scimmia Minatrice"] = {
247452,
},
["Cappello del Capitano"] = {
247462,
},
["[DNT] Summon Frog Loa for Death Ritual"] = {
247470,
},
["Furto del Cappello"] = {
247471,
},
["Cappello da Marinaio"] = {
247472,
},
["Ratto di Fossa"] = {
247474,
},
["Ritorno alle Rane"] = {
247475,
247478,
247482,
},
["Xenedar"] = {
247479,
},
["Birra dell'Occhio di Tigre"] = {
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
["Azzeramento Minaccia"] = {
247500,
247501,
247504,
248097,
267725,
354207,
395114,
},
["Posizionamento Incenso"] = {
247502,
261418,
267183,
1275598,
},
["Anima dell'Arcidruido"] = {
247503,
247505,
247506,
247507,
247508,
},
["Dispiegamento Mortaio"] = {
247514,
},
["Anima del Signore della Morte"] = {
247518,
247523,
247524,
247525,
},
["Creazione Vincoli"] = {
247519,
},
["Anima del Flagello dei Demoni"] = {
247520,
247521,
247786,
},
["Evocazione: Libro"] = {
247522,
},
["Dump Auras Lite"] = {
247527,
},
["Evocazione: Guardiano Taelia"] = {
247528,
265766,
277352,
},
["Anima del Maestro Cacciatore"] = {
247529,
247530,
247531,
247533,
},
["Maintain Summon: Taelia Hub Tour"] = {
247532,
},
["Beat Da Drums - Drum Beat"] = {
247539,
},
["Elfo del Vuoto"] = {
247541,
},
["Legno Avvolgente"] = {
247543,
},
["Visione di Rastakhan"] = {
247545,
},
["Ammaliamento dell'Inganno"] = {
247549,
247551,
},
["Anima dell'Arcimago"] = {
247553,
247554,
247555,
247556,
},
["Anima del Gran Maestro"] = {
247558,
247559,
247560,
247561,
},
["Gas del Torpore"] = {
247565,
},
["Anima del Gran Signore"] = {
247566,
247578,
247579,
247580,
},
["Attivazione Totem"] = {
247581,
247789,
247790,
404989,
404991,
404992,
404993,
},
["Hub Tour Conversation 01"] = {
247583,
},
["Semi del Caos"] = {
247585,
247586,
247588,
247589,
247592,
},
["Anima del Gran Sacerdote"] = {
247591,
247593,
247594,
247595,
},
["Anima del Chiaroveggente"] = {
247598,
247600,
247601,
247602,
},
["Anima del Signore del Fatuo"] = {
247603,
247605,
247607,
247608,
},
["Verifica Minatori"] = {
247606,
},
["Anima del Signore della Battaglia"] = {
247610,
247611,
247612,
247618,
},
["Runa Vantus - Antorus, il Trono Infuocato"] = {
247614,
247615,
247616,
247617,
},
["Elisir di Sangue della Luce"] = {
247619,
247620,
247622,
247625,
252258,
},
["Set: Abiti del Cronoveggente"] = {
247627,
},
["Set: Paramenti Sfregiati dalle Fenditure"] = {
247628,
},
["Set: Maglia della Sentinella delle Ere"] = {
247629,
},
["Set: Piastre del Custode del Tempo"] = {
247630,
},
["Campo di Morte"] = {
247632,
247635,
},
["Eredar Spirit Death State (Large)"] = {
247636,
},
["Completamento Obiettivo Molo del Traghetto"] = {
247639,
},
["Camuffamento da Bracescura"] = {
247642,
247648,
266248,
266466,
},
["Varco Instabile"] = {
247643,
},
["Ombra di Azeroth"] = {
247647,
},
["Soggiogamento e Cattura"] = {
247651,
},
["Hub Tour Conversation 02"] = {
247652,
},
["Forza Letale"] = {
247653,
355479,
355480,
355487,
},
["Creazione Portale della Legione"] = {
247654,
},
["Hub Tour Conversation 03"] = {
247655,
},
["Cannibalismo dei Troll del Sangue"] = {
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
["Inizio della Canzone"] = {
247666,
308656,
},
["Fine della Canzone"] = {
247667,
},
["Hub Tour Conversation Ferry"] = {
247669,
},
["Creazione Boss del Varco"] = {
247670,
},
["Rift Completion Tracking"] = {
247671,
},
["Potenziamento Boss del Varco"] = {
247672,
},
["Aura del Regolamento di Conti"] = {
247675,
},
["Lamento Letale"] = {
247678,
283127,
283129,
286919,
286920,
286947,
287101,
287102,
},
["Consumo Ossa dei Troll del Sangue"] = {
247682,
},
["Lacrime dei Naaru"] = {
247686,
247688,
247690,
247691,
},
["Continuum della Scatola Ricordo"] = {
247692,
247693,
},
["Pietra Alchemica Astrale"] = {
247694,
247695,
247696,
247697,
},
["Trasmutazione: Sargerite Primordiale"] = {
247701,
},
["Esplosioni Caricate"] = {
247704,
247707,
247711,
247716,
247727,
248254,
248968,
257197,
},
["Over the Shoulder"] = {
247705,
},
["Client Scene"] = {
247706,
250914,
255921,
255979,
257835,
260407,
261530,
261637,
261852,
261853,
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
298180,
398147,
398148,
},
["Pettorale Corazzato d'Empirio"] = {
247710,
247713,
247714,
248870,
},
["Crystal State"] = {
247715,
},
["Stivali della Riduzione Gravitazionale"] = {
247717,
247732,
},
["Stivali della Riduzione Gravitazionale: Salto"] = {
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
["Aura dei Devoti"] = {
247735,
},
["Benedizione del Devoto"] = {
247736,
},
["Creazione Acchiappaincubi"] = {
247738,
},
["Alterac Valley Mob Scaling Aura"] = {
247743,
307483,
},
["Generatore di Tunnel Spaziotemporali: Argus"] = {
247744,
},
["Arrive in Andorhal Conversation B"] = {
247747,
},
["Completamento Obiettivo Banca"] = {
247748,
},
["Hub Tour Conversation Bank"] = {
247749,
},
["Corona d'Empirio del Cosmo"] = {
247751,
247754,
247755,
},
["Completamento Obiettivo Maestro di Volo"] = {
247752,
},
["Hub Tour Conversation Flight Master"] = {
247753,
},
["Corona d'Empirio delle Profondità"] = {
247756,
247757,
247758,
},
["Corsa per Gnomeregan"] = {
247759,
247768,
},
["Prospezione di Massa d'Empirio"] = {
247761,
},
["Corona d'Empirio degli Elementi"] = {
247762,
247763,
247764,
},
["Corona d'Empirio dei Titani"] = {
247765,
247766,
247767,
},
["Cronocarisma"] = {
247769,
247770,
},
["Chemirina Profonda Letale"] = {
247771,
},
["Titanite della Luce Rapida"] = {
247772,
},
["Argulite Magistrale"] = {
247773,
},
["Labradorite Versatile"] = {
247774,
},
["Vacuità Persistente"] = {
247788,
},
["Liberazione Gigantosauro"] = {
247794,
},
["Frog Talk 1"] = {
247797,
},
["Spallacci Foderati Demoniaci"] = {
247800,
247801,
247802,
},
["Guardaspalle Demoniaci"] = {
247803,
247804,
247805,
},
["Frog Talk 2"] = {
247806,
},
["Calzoni di Fontemagica"] = {
247807,
247808,
247809,
},
["Frog Talk Complete"] = {
247810,
},
["Shoak Pugnalato"] = {
247811,
},
["Gloria Astrale"] = {
247812,
247813,
247814,
247827,
},
["Tecnica d'Erbalismo: Gloria Astrale (Grado 1)"] = {
247815,
},
["Tecnica d'Erbalismo: Gloria Astrale (Grado 2)"] = {
247817,
},
["Tecnica d'Erbalismo: Gloria Astrale (Grado 3)"] = {
247818,
},
["Acclamazioni dalla Folla"] = {
247821,
1279763,
1279764,
1279768,
1279769,
},
["Completamento Obiettivo Ingresso Locanda"] = {
247828,
},
["Evocazione: Custode Maggiore del Portale"] = {
247831,
},
["Astral Glory - Heal Effect"] = {
247833,
},
["Vincolato al Vuoto"] = {
247835,
434402,
440456,
},
["Argus Dungeon Portal Visual"] = {
247840,
},
["Cuoio Demoniaco"] = {
247842,
247843,
247844,
},
["Tecnica di Scuoiatura: Cuoio Demoniaco (Grado 1)"] = {
247845,
},
["Tecnica di Scuoiatura: Cuoio Demoniaco (Grado 2)"] = {
247846,
},
["Tecnica di Scuoiatura: Cuoio Demoniaco (Grado 3)"] = {
247847,
},
["Deposito d'Empirio"] = {
247848,
247849,
247850,
},
["Vena d'Empirio"] = {
247851,
247852,
247853,
},
["Metodo d'Estrazione: Deposito d'Empirio"] = {
247854,
247855,
247856,
},
["Metodo d'Estrazione: Vena d'Empirio"] = {
247857,
247858,
247859,
},
["Granpestatura di Gloria Astrale"] = {
247861,
},
["Ricetta: Granpestatura di Gloria Astrale"] = {
247862,
},
["Cosmetic Blood Channel"] = {
247863,
},
["Tortura del Sangue"] = {
247864,
},
["Set Health % (Uses Override Points) (No Health Regen)"] = {
247866,
},
["Check for Unbound Rifts/Cast Dark Torrent"] = {
247870,
},
["Esame..."] = {
247874,
251293,
263729,
303574,
371783,
429832,
},
["Creazione Ricetta di Cucina"] = {
247875,
},
["Trappola per Granchi"] = {
247876,
247882,
394272,
},
["Prosciugamento del Vuoto"] = {
247878,
},
["Elmion Potenziato"] = {
247879,
},
["Punto di Cattura"] = {
247883,
247884,
},
["Teletrasporto: Santuario dei Draghi di Ossidiana"] = {
247885,
},
["Teletrasporto: Santuario dei Draghi di Zaffiro"] = {
247887,
},
["Danza delle Nebbie"] = {
247891,
},
["Hub Tour Conversation Inn"] = {
247894,
},
["Evocazione: Kaja"] = {
247900,
256629,
258379,
},
["Esplosione Infuocata"] = {
247901,
247908,
},
["Evocazione: Vuoti Calanti"] = {
247909,
},
["Islands Health And Damage Increase"] = {
247910,
},
["Scudo dell'Evocatore"] = {
247919,
},
["Lura Phase Picker"] = {
247920,
},
["Ritmo Ombroso"] = {
247930,
},
["Play Scene - Goroth Intro"] = {
247931,
},
["Destinazioni Imperdibili di Kalimdor"] = {
247933,
},
["Guida Turistica dei Regni Orientali"] = {
247936,
},
["Scena della Decimazione del Vuoto"] = {
247942,
},
["Folgore della Sofferenza"] = {
247948,
},
["Cannibalismo di Jal'aya"] = {
247952,
},
["Accetta"] = {
247958,
253289,
395768,
395773,
395775,
395776,
395777,
395778,
395779,
395780,
424007,
424011,
424017,
424021,
},
["Lightforged Dissolve In"] = {
247963,
},
["Q47601 - Newt maintain"] = {
247968,
},
["Ping Area"] = {
247972,
253944,
254142,
254145,
256030,
256601,
265155,
},
["Annullamento Evocazione"] = {
247973,
247974,
247975,
247976,
247977,
},
["Scelta: Tauren di Alto Monte"] = {
247978,
},
["Scelta: Nobile Oscuro"] = {
247980,
},
["Conversation: Randall Moves"] = {
247981,
},
["Scelta Alleato"] = {
247982,
251726,
},
["Partenza del Dislocatore Forgialuce"] = {
247987,
},
["Qui Maialino"] = {
247991,
},
["Girocollo Ammantato di Mana"] = {
248012,
},
["Manacatenina Appariscente"] = {
248013,
},
["Catenella Manaforgiata"] = {
248014,
},
["Manatreccia Elegante"] = {
248015,
},
["Medaglione dei Ricordi Magici"] = {
248016,
},
["Cronometro Discreto"] = {
248017,
},
["Carta con Managrafica"] = {
248018,
},
["Teletrasporto di Cromie"] = {
248024,
300347,
343942,
},
["Evocazione: Proto-Draghetto di Bronzo"] = {
248025,
},
["Perizia con la Sfera Verdeggiante"] = {
248026,
},
["Cuore Infuocato"] = {
248029,
},
["Canzone del Camaleonte"] = {
248034,
},
["Passaggio per Nessun luogo"] = {
248035,
},
["Fuoco in Profondità"] = {
248036,
},
["Alone Interiore"] = {
248037,
},
["Tortaka Spirit Aura"] = {
248038,
},
["Ultimo Respiro di Triplo Malto"] = {
248044,
},
["Scissione Essenza"] = {
248049,
248232,
266067,
266068,
266069,
266080,
},
["War-Adept Essence Visual"] = {
248052,
},
["Guscio Igneo"] = {
248053,
453493,
},
["Benedizione di Pa'ku"] = {
248054,
259241,
260072,
},
["Avanzamento Oscuro"] = {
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
["Sputaproiettili di Flynn"] = {
248062,
248082,
248115,
274574,
420187,
},
["Benedizione di Torcali"] = {
248063,
},
["Rifts Exit Point Storage"] = {
248064,
},
["Corruzione dello Scortica Anime"] = {
248066,
},
["Grandaffondo"] = {
248067,
248071,
254601,
},
["Esplosione di Scheggia Potenziata"] = {
248070,
248076,
248077,
248079,
248080,
248094,
248309,
},
["Teoria del Caos"] = {
248072,
337551,
389687,
390195,
},
["Abbraccio dell'Oblio"] = {
248074,
},
["Disattivazione Pozzo del Cuore"] = {
248078,
},
["Copricapo del Behemoth"] = {
248081,
},
["Lingua di Serpe"] = {
248084,
248085,
},
["Benedizione di Gonk"] = {
248086,
},
["Celerità dei Ventolesto"] = {
248087,
248088,
281297,
},
["Mantello del Predatore Invisibile"] = {
248089,
248212,
},
["Barrel Visual"] = {
248090,
},
["Supremo delle Fosse"] = {
248092,
},
["Evocazione Fatua"] = {
248093,
},
["Evocazione: Tenente in Mischia"] = {
248095,
},
["Evocazione: Tenente a Distanza"] = {
248096,
},
["Arcane Barrage Procs Arcane Orb"] = {
248098,
},
["Nucleo Infernale Contenuto"] = {
248099,
248146,
},
["Frammenti della Fossa di Sindragosa"] = {
248100,
248176,
},
["Soffi di Vento"] = {
248101,
281452,
},
["Pilastri della Luce Interiore"] = {
248102,
281291,
},
["Censura dell'Inquisitore Scarlatto"] = {
248103,
248289,
},
["Valore dell'Orda"] = {
248104,
},
["Piazzamento Stendardo dell'Orda"] = {
248105,
},
["Corona Vuota"] = {
248106,
248201,
281492,
},
["Maledizione dell'Irrequietezza"] = {
248107,
281493,
},
["Send Event Delay"] = {
248108,
},
["Primo dei Morti"] = {
248110,
248210,
},
["Invocatori delle Tempeste del Primo Asceso"] = {
248111,
},
["Mietitore Supremo"] = {
248113,
},
["Specchio di Sangue di Ararat"] = {
248117,
},
["Grande Occhio della Tempesta"] = {
248118,
248142,
248145,
},
["Urlatori di Morte"] = {
248119,
},
["Gambiere dei Berserker Valarjar"] = {
248120,
248179,
},
["Dissoluzione Rituale"] = {
248123,
248125,
},
["Sacrificio del Loa"] = {
248124,
},
["Protezione delle Rune"] = {
248127,
},
["ANIM TEST"] = {
248131,
248991,
248992,
248993,
},
["Detonazione Stigia"] = {
248133,
331689,
347095,
347096,
356204,
356205,
356206,
356207,
},
["Catene di Rezan"] = {
248134,
248135,
},
["Evocazione: Inseguitori delle Rupi"] = {
248136,
},
["Near Wave Event Aura"] = {
248143,
},
["Wave Marker Aura Tall"] = {
248144,
},
["Nucleo Infernale in Eruzione"] = {
248147,
},
["Testimonianza"] = {
248160,
249810,
249916,
255198,
275581,
276103,
276106,
276107,
284025,
284029,
284030,
284031,
284032,
284033,
284034,
284035,
284036,
284037,
284038,
284039,
284040,
284041,
284047,
284048,
291812,
291813,
291814,
291815,
291816,
291817,
291818,
291819,
291820,
291821,
291822,
291823,
291824,
291825,
291826,
291827,
312218,
},
["Guida Rezan"] = {
248162,
},
["Chiaro di Luna Irradiante"] = {
248163,
394121,
},
["Liberazione Rezan"] = {
248164,
272998,
},
["Cono della Morte"] = {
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
["Nebbia di Morte"] = {
248167,
248290,
266981,
266982,
342052,
342582,
371202,
},
["Forza del Magma"] = {
248168,
248169,
470647,
470648,
},
["Artiglio Infuocato"] = {
248170,
248171,
},
["Dracartiglio del Macello"] = {
248172,
248173,
},
["Rabbia del Dragone del Gelo"] = {
248177,
},
["Rezan"] = {
248180,
},
["Flagello Oscuro"] = {
248184,
254577,
},
["Profane Aura"] = {
248187,
},
["Attivazione Bersaglio della Vindicaar"] = {
248188,
},
["Conversation with Rezan and Rastakhan"] = {
248189,
},
["Isole"] = {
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
["Pergamena dell'Inferno"] = {
248193,
253210,
},
["Zaini a Reazione"] = {
248194,
248995,
},
["Kil'jaeden Farclip Aura"] = {
248197,
},
["Spaccapietre"] = {
248198,
},
["Falciademoni"] = {
248199,
},
["Naglanello"] = {
248200,
470627,
},
["Tomb of Sargeras - Spirit of Netrezaar - 2"] = {
248202,
},
["Musica da Ballo"] = {
248203,
248207,
},
["Vicinanza al Porto"] = {
248204,
},
["Tomb of Sargeras - Spirit of Netrezaar"] = {
248206,
},
["Conversation: Reunited"] = {
248213,
},
["Aggiornamento Cambio Fase"] = {
248216,
474395,
1245303,
1245706,
},
["Pergamena della Guida"] = {
248217,
256812,
},
["Armi del Maestro dei Segugi"] = {
248218,
470629,
},
["Cuore del Vuoto"] = {
248219,
248296,
},
["Traccia della Guida dei Tortolliani"] = {
248220,
},
["Ritorno Oscuro"] = {
248221,
270374,
},
["Piattaforma di Salto"] = {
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
["Esplosione di Poltiglia"] = {
248236,
},
["Congiunzione Ombrosa"] = {
248239,
248249,
254606,
},
["Evocazione: Draco Bronzeo Senza Età"] = {
248240,
},
["Nebbia del Pantano"] = {
248243,
},
["Scelta Giudizio della Luce"] = {
248244,
},
["Scelta Legame del Vilcuore"] = {
248245,
},
["Aumento Punteggio"] = {
248246,
},
["Diminuzione Punteggio"] = {
248247,
},
["Spore Catalitiche"] = {
248248,
},
["Approdo Infernale"] = {
248250,
255472,
},
["Razzi Infernali"] = {
248252,
248255,
},
["Spada Sputafuoco"] = {
248256,
},
["Pugno Sanguinoso"] = {
248257,
470637,
},
["General Trigger 22 to Self"] = {
248258,
},
["Bottiglia Rotta del Barista"] = {
248260,
},
["Spada del Teschio Forgiato"] = {
248262,
},
["Kris di Zul'serak"] = {
248264,
},
["Tocco Crudele di Timmy"] = {
248265,
},
["Pugno del Dannato"] = {
248266,
},
["Falce della Presenza"] = {
248267,
},
["Lama della Disgrazia"] = {
248269,
},
["Evocazione: Corazza da Guerra Forgialuce"] = {
248272,
248273,
250436,
255492,
},
["Martello Infuocato di Galgann"] = {
248274,
},
["Sputaveleno"] = {
248276,
},
["Daga Uncino"] = {
248277,
},
["Detonazione del Giudizio"] = {
248291,
248292,
249981,
249993,
250433,
250889,
},
["Dama d'Alabastro"] = {
248295,
335928,
},
["Cosmetic Acid Spit"] = {
248299,
},
["Kin'garoth Energize Periodic"] = {
248303,
248316,
},
["Evocazione Selvaggia"] = {
248304,
254592,
281218,
401131,
},
["Evocazione: Pinnaceleste"] = {
248306,
},
["Evocazione: Segugio Distorcente"] = {
248307,
467807,
},
["Distruzione Uova"] = {
248310,
1302953,
},
["Rianimazione Furtivo"] = {
248312,
},
["Globo del Morbo dell'Anima"] = {
248317,
},
["Esplosione Fungo Germogliante"] = {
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
["Costruzione Scuderia"] = {
248331,
248337,
248341,
248378,
248379,
248380,
},
["Barra di Comando del Fronte di Guerra"] = {
248343,
},
["Trasporto Fungo"] = {
248344,
313155,
},
["Talismano del Profeta"] = {
248345,
252295,
},
["Simbolo del Secondo"] = {
248362,
},
["PPLP Active"] = {
248363,
},
["Vilscia"] = {
248365,
248795,
248796,
250151,
250170,
},
["Ferro"] = {
248366,
259942,
260801,
261664,
282542,
282546,
},
["Rovina Avvolgente"] = {
248370,
},
["Lancia dei Naga"] = {
248371,
},
["Credit - Charm Removed"] = {
248372,
},
["Globo del Morbo"] = {
248376,
},
["Acquisto"] = {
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
["Ricetta: Elisir di Sangue della Luce"] = {
248381,
},
["Impostazione Livello Oggetto"] = {
248384,
248385,
248386,
248387,
254483,
},
["Morbo dell'Anima"] = {
248396,
},
["Utilizzo Acchiappaincubi"] = {
248398,
},
["Ricetta: Lacrime dei Naaru"] = {
248402,
},
["Ricetta: Pietra Alchemica Astrale"] = {
248403,
},
["Charm Visual"] = {
248415,
},
["Active Charm Visual"] = {
248416,
},
["Ferma"] = {
248417,
248457,
},
["Legame del Vilcuore Consumato"] = {
248419,
},
["Witch Circle Visual"] = {
248420,
},
["Utilizzo Pergamena dell'Inferno"] = {
248421,
},
["Concentrazione del Potere"] = {
248424,
353288,
355049,
},
["A Cavallo"] = {
248426,
248440,
},
["Generic Fire Dissolve Out"] = {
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
["Cura della Pergamena del Miracolo"] = {
248438,
},
["Immagini della Rovina"] = {
248442,
248444,
},
["Eleganza delle Guardaboschi"] = {
248443,
408518,
408579,
},
["Profit-O-Matic"] = {
248446,
},
["Apparizione Intervallo"] = {
248447,
},
["Andorhal Intro Scene"] = {
248448,
},
["Hyjal Intro Scene"] = {
248449,
},
["Scena d'Introduzione al Pozzo dell'Eternità"] = {
248450,
},
["Open L'ura's Door Conversation"] = {
248451,
},
["Door Barrier Visual"] = {
248453,
},
["Apertura Porta della Barriera"] = {
248460,
248461,
1265989,
1270790,
},
["Credit - Lesser Effigy"] = {
248462,
},
["Guida di Xe'ra"] = {
248463,
},
["Fuochi d'Artificio di Picco del Tuono"] = {
248464,
},
["Mistress Ssin Intro"] = {
248465,
},
["Fuochi d'Artificio Festivi"] = {
248469,
1252155,
},
["Volo: Conca Nera"] = {
248470,
},
["Cosmetic - Kneel and Channel"] = {
248472,
305529,
},
["Consapevolezza del Campo di Battaglia"] = {
248473,
},
["Vittima della Malamorte"] = {
248476,
255674,
271231,
271919,
278242,
},
["Teleport: Death Realm (Fake)"] = {
248477,
248560,
},
["Evocazione: Bastone di Saprish"] = {
248480,
1266451,
},
["Aspetto del Bastone di Saprish"] = {
248481,
},
["Evocazione: Salto sull'Indicatore"] = {
248482,
},
["Dreadlord Spawn"] = {
248493,
},
["Pergamena dell'Illusione"] = {
248495,
},
["Falce Sferzante"] = {
248499,
342050,
342581,
},
["Cielo degli Dei Antichi"] = {
248514,
},
["Intrusione"] = {
248518,
248519,
1245436,
},
["Apparizione di Talgath"] = {
248520,
},
["Shadowy Illusion Visual"] = {
248524,
},
["Sembianze di Gral"] = {
248527,
},
["Nuotatore Letale"] = {
248528,
},
["Rimozione Forma Squalo"] = {
248530,
265418,
265556,
345123,
},
["Offerta di Gral"] = {
248534,
},
["Teletrasporto: Vindicaar"] = {
248543,
250329,
250362,
250365,
250367,
251041,
251898,
251906,
251907,
258297,
258298,
},
["Arrivo"] = {
248544,
257565,
311053,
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
["Disco Volante della Legione"] = {
248550,
},
["Evocazione Ingannatore delle Cripte"] = {
248551,
},
["Lancio di Ragnatela"] = {
248552,
},
["Teletrasporto: Malautunno"] = {
248554,
248561,
265251,
293848,
},
["Reverse Cast Chromie Ride"] = {
248555,
},
["In Sella a Cooper"] = {
248559,
},
["Spire of Woe Trigger"] = {
248564,
},
["Kill Credit: Any Spire Dismantled"] = {
248565,
},
["Cassa d'Oro"] = {
248568,
248571,
248573,
},
["Boost 2.0 - Immune Damage - Cast Visual"] = {
248570,
},
["Detonazione Afflitta"] = {
248572,
},
["Step 2 Start Conversation"] = {
248574,
},
["Warfront Cleanup"] = {
248575,
},
["Dio Antico Corna Nere Controllato"] = {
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
["Progetto: Ancora di Vilardesia"] = {
248582,
},
["Carapace di Krubbs"] = {
248584,
},
["Progetto: Pettorale Corazzato d'Empirio"] = {
248589,
},
["Acque Vincolanti"] = {
248596,
273276,
},
["Dominato"] = {
248597,
278985,
280840,
338300,
360371,
360659,
361333,
364481,
364577,
364912,
470350,
470814,
},
["Schema: Stivali della Riduzione Gravitazionale"] = {
248600,
},
["Evocazione: Elementale della Marea Vincolato"] = {
248605,
272257,
278986,
},
["Verifica Nemici"] = {
248607,
248608,
248611,
267844,
},
["Holy Beam (Base to Base)"] = {
248610,
},
["Conversazione di Talgath"] = {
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
["Senza Pietà"] = {
248621,
248622,
252095,
305759,
350223,
358588,
358589,
358592,
358596,
358602,
358805,
442612,
442613,
444771,
472660,
},
["Preghiera Finale"] = {
248628,
},
["Gang's back together"] = {
248630,
},
["Rocket Flight out of Sundered Span"] = {
248633,
},
["Newt sets up Rocket"] = {
248634,
},
["Rivelazione Razzo"] = {
248635,
},
["Contro i Deboli"] = {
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
["Birra dell'Occhio di Tigre!"] = {
248648,
},
["Schema: Generatore di Tunnel Spaziotemporali: Argus"] = {
248661,
},
["Grenja Skull: Gossip Option 1"] = {
248666,
},
["Zelo della Luce"] = {
248667,
},
["Geyser d'Azerite"] = {
248668,
291100,
291102,
},
["Tormento Sfrenato"] = {
248669,
248671,
},
["Grenja Skull: Gossip Option 2"] = {
248673,
},
["Evocazione: Deposito di Azerite"] = {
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
["Attivazione Azerite"] = {
248688,
305698,
},
["Talgath Encounter End"] = {
248692,
248693,
},
["Canzone del Mare"] = {
248694,
248695,
289971,
289974,
289975,
1240083,
},
["Obiettivo Completato: Barile Colpito"] = {
248699,
},
["Guida Asino"] = {
248703,
},
["Shoot Barrel Conversation"] = {
248704,
},
["Paura Paralizzante"] = {
248724,
250247,
260619,
330722,
365210,
423472,
431003,
460523,
1223432,
1303864,
},
["Echi della Rovina"] = {
248725,
248732,
248740,
248835,
},
["7.3 Argus Dungeon - Void Brute Mythic Image"] = {
248727,
},
["Barile di Pesce"] = {
248728,
344110,
410949,
},
["Chiamata Infuocata"] = {
248729,
},
["The Siren's Call: Force Cast Play Scene"] = {
248731,
},
["Aggancio alla Corda"] = {
248734,
},
["Crepuscolo Eterno"] = {
248736,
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
["Modello: Calzoni di Fontemagica (Grado 1)"] = {
248752,
},
["Scommessa da Ladro"] = {
248762,
},
["Occultamento della Vindicaar"] = {
248778,
248820,
},
["Manto degli Echi Arcani"] = {
248779,
250832,
251491,
251492,
254809,
},
["Lancia della Rovina"] = {
248789,
248861,
},
["Catalogo di Modelli: Gemme di Argus"] = {
248792,
},
["Aponi Brightmane Credit"] = {
248793,
},
["Catalogo di Modelli: Corone di Argus"] = {
248797,
},
["Catalogo di Modelli: Conciatura di Argus"] = {
248798,
},
["Corsa del Crociato"] = {
248802,
248803,
249982,
},
["Ping Da White Shark"] = {
248805,
},
["Applauso"] = {
248806,
452458,
452461,
452471,
1266754,
},
["Taglio Cipolle"] = {
248808,
250130,
},
["Evocazione: Nickel"] = {
248809,
},
["Permanent Feign Death (Stun, Untrackable, Force Var 0)"] = {
248811,
},
["Eligible for Personal Phase"] = {
248816,
},
["Silenzio Logorante"] = {
248818,
},
["Cane da Caccia"] = {
248828,
},
["Spawn Event 1 Check"] = {
248834,
},
["Banane dell'Invisibilità"] = {
248838,
283930,
},
["Apparizione Clone"] = {
248840,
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
["Maestria dei Varchi"] = {
248855,
},
["Sifone Magico"] = {
248857,
250179,
},
["Acqua della Visione"] = {
248858,
},
["Rivetto d'Empirio"] = {
248864,
},
["Cosmetic - Ball On Horn DNT"] = {
248866,
},
["Pettorale Frontale d'Empirio"] = {
248867,
},
["Cosmetic - Flowers On Head DNT"] = {
248868,
},
["Pettorale Posteriore d'Empirio"] = {
248869,
},
["Prototype Gravitational Reduction Slippers - Cover"] = {
248872,
},
["Attivazione Stivali"] = {
248873,
248874,
248875,
},
["Calibrazione Stivali"] = {
248876,
248877,
},
["Trasporto Sacchetto"] = {
248886,
},
["Metamorfosi Critica"] = {
248888,
},
["Holy Fade In with Light Beam (Spawn)"] = {
248895,
},
["Teletrasporto: Dislocatore di Richiamo"] = {
248899,
},
["A Harsh Mistress - Clear Auras"] = {
248903,
},
["Pozione del Potenziamento"] = {
248905,
248921,
},
["A Harsh Mistress - Text Aura 01"] = {
248907,
},
["A Harsh Mistress - Text Aura 02"] = {
248908,
},
["Olio per Tannatura di Enstraa"] = {
248914,
},
["Destroy Mats - Abandon - Empyrial Breastplate"] = {
248916,
},
["Toccato dalla Tempesta"] = {
248918,
257773,
371581,
388935,
389544,
389592,
389608,
},
["Benedizione dell'Invocatore Celeste"] = {
248922,
257730,
},
["Play Client Scene"] = {
248923,
248955,
258631,
258633,
279570,
281154,
},
["Feeding Dinos DNT"] = {
248924,
},
["Legato"] = {
248932,
250699,
254203,
254963,
256441,
262096,
268975,
275757,
275758,
284671,
305504,
372280,
429628,
1226278,
1226840,
1238239,
1239006,
1249333,
},
["Abbandona Teletrasporto"] = {
248935,
249937,
249939,
},
["Vudù della Libertà"] = {
248936,
},
["Tiara d'Empirio"] = {
248937,
},
["Castone d'Empirio di Hesselian"] = {
248938,
},
["Castone d'Empirio per Malachite Florida"] = {
248939,
},
["Corona d'Empirio"] = {
248940,
},
["Destroy Mats - Abandon - Empyrial Crown"] = {
248943,
},
["Fratture sul Terreno"] = {
248946,
288423,
},
["Cadavere Bruciato"] = {
248949,
},
["Generatore dell'Orda"] = {
248950,
},
["Attivatore del Giudizio della Luce"] = {
248952,
},
["Spruzzo di Morbo"] = {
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
287815,
1258469,
1258470,
1259116,
1259155,
1282147,
},
["Periodico"] = {
248957,
272952,
328005,
328759,
331360,
336104,
1236817,
},
["Insetti Pungenti"] = {
248961,
},
["Animation Test - Cauldron"] = {
248963,
},
["Frantumazione..."] = {
248964,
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
["Truppe di Argus: Recluta Vilcorrotti"] = {
248970,
},
["Abandon Scenario - Throne of the Four Winds"] = {
248971,
},
["Truppe di Argus: Recluta Corrotti dal Vuoto"] = {
248972,
},
["Abandon Scenario - Trial of Rage"] = {
248973,
},
["Truppe di Argus: Recluta Armata della Luce"] = {
248974,
},
["Animation Test - Sharpening Stone"] = {
248975,
},
["Animation Test - Jar Hold"] = {
248977,
},
["Corrotto dal Vuoto"] = {
248980,
248981,
},
["Armata della Luce"] = {
248982,
248983,
},
["Scelta Richiamo della Luce"] = {
248996,
},
["Animation Test - Troll Wheelbarrow"] = {
248998,
},
["Scelta Dispositivo di Occultamento della Vindicaar"] = {
248999,
},
["Dispositivo di Occultamento della Vindicaar"] = {
249000,
},
["Teletrasporto Superiore di Dislocazione della Vindicaar"] = {
249001,
},
["Scelta Teletrasporto di Dislocazione della Vindicaar"] = {
249002,
},
["Scelta Corazza da Guerra Forgialuce"] = {
249003,
},
["Tuta Meccanica Forgialuce"] = {
249004,
},
["Apparizione Porta"] = {
249005,
249915,
249950,
},
["Spostamento di Massa"] = {
249009,
},
["Creazione Cipolla"] = {
249012,
},
["Retroazione: Passi Infetti"] = {
249014,
},
["Retroazione: Braci Ardenti"] = {
249015,
},
["Retroazione: Bersaglio"] = {
249016,
},
["Retroazione: Singolarità Arcana"] = {
249017,
},
["Aura d'Individuazione"] = {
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
258613,
},
["Attivatore Detonazione d'Apocalisse"] = {
249048,
},
["+2 Punti Vittoria!"] = {
249049,
},
["+1 Punti Vittoria!"] = {
249050,
},
["+16 Punti Vittoria!"] = {
249051,
},
["+12 Punti Vittoria!"] = {
249052,
},
["Potenziamento: Giallo"] = {
249053,
249907,
},
["Potenziamento: Rosso"] = {
249054,
249908,
},
["Potenziamento: Verde"] = {
249055,
249909,
},
["Potenziamento: Blu"] = {
249056,
249910,
},
["Cancel Aura and Update Phase Shift"] = {
249059,
392769,
},
["7.3 Test (Area Trigger Range Check Summons) - ELM"] = {
249064,
},
["Rane Catturate"] = {
249076,
},
["Entrata Instabile"] = {
249082,
},
["Speak to Zul Loyalist"] = {
249083,
277176,
277177,
},
["Bestia Messaggera"] = {
249092,
249093,
},
["Scala +40%"] = {
249096,
1271264,
},
["Battle Suit Cosmetic Field of Fire"] = {
249099,
249100,
},
["Credit - Onion Looted"] = {
249102,
},
["Breccia nei Cancelli"] = {
249106,
249107,
},
["Liberazione Insetti del Sangue"] = {
249108,
250131,
},
["Somministrazione Veleno"] = {
249110,
250132,
},
["Boss Fell Reaver Approach"] = {
249111,
249112,
},
["Dissoluzione Debole"] = {
249115,
},
["Vilrazziatore Sconfitto"] = {
249117,
},
["Drain Sapped Voidlord Cosmetic"] = {
249120,
},
["Rovina Finale"] = {
249121,
357551,
467900,
},
["Boss Portal Keeper Approach"] = {
249124,
},
["Guardiano del Portale Sconfitto"] = {
249125,
},
["Scudo di Malattia"] = {
249129,
},
["Famished Broken Cannibalize Ooze Cosmetic"] = {
249133,
},
["Boss Hounds Approach"] = {
249145,
249424,
},
["Segugi Sconfitti"] = {
249147,
},
["Boss War Council Approach"] = {
249152,
},
["Concilio di Guerra Sconfitto"] = {
249154,
},
["Carico Allegato"] = {
249197,
249524,
},
["Boss Eonar Approach"] = {
249247,
},
["Vilfenditura"] = {
249262,
249265,
249266,
},
["Contrasto"] = {
249279,
249821,
251723,
253683,
255342,
257988,
385256,
},
["Evocazione: Demone Combattente"] = {
249280,
},
["Disintegrazione Consumante"] = {
249293,
},
["Trasformazione di Eonar"] = {
249296,
},
["Fiamme di Rioriginazione"] = {
249297,
249303,
249418,
},
["Assalto Impazzito"] = {
249298,
},
["Richiamo Rinforzi"] = {
249306,
287133,
332076,
},
["Evocazione: Combattente Forgialuce"] = {
249321,
255706,
},
["Sintonizzazione Raggio: Giallo"] = {
249323,
},
["Sintonizzazione: Rosso"] = {
249324,
},
["Sintonizzazione Raggio: Verde"] = {
249325,
},
["Sintonizzazione Raggio: Blu"] = {
249326,
},
["Riforgiatura Chiave dell'Armeria"] = {
249330,
},
["Evocazione: Guardie Eteree"] = {
249335,
249336,
},
["Cambiamento Planetario"] = {
249347,
},
["Velocità di Crociera"] = {
249352,
},
["Modalità Spettro"] = {
249359,
249362,
},
["Bendaggio..."] = {
249366,
},
["Eonar Salvato"] = {
249373,
},
["Scorta di Rifornimenti da Guerra"] = {
249376,
249378,
},
["Cosmetic Heal Channel"] = {
249402,
},
["Ala 01 Terminata"] = {
249441,
249674,
},
["Porta dell'Armeria Aperta"] = {
249444,
},
["Sblocco Armeria del Triumvirato"] = {
249446,
},
["Partenza della Vindicaar"] = {
249454,
},
["Arrivo della Vindicaar"] = {
249456,
},
["Esplosione di Rovina"] = {
249458,
},
["Fragment Cosmetic Cover"] = {
249470,
},
["Tutta a Babordo!"] = {
249489,
},
["Tutta a Tribordo!"] = {
249490,
},
["Avanti Tutta!"] = {
249491,
},
["Corvetta di Kul Tiras"] = {
249498,
},
["Stato d'Ombra"] = {
249500,
},
["Generic - Town Advert - Socialize with passerby (target self)"] = {
249526,
},
["Demolito"] = {
249535,
356039,
},
["Motori"] = {
249536,
},
["Demolizione Diabolica"] = {
249539,
249541,
},
["Corsa di Detonazione"] = {
249543,
249544,
249547,
249549,
},
["Uscita Nave"] = {
249568,
},
["Sbarco"] = {
249569,
},
["Cannoni di Babordo, Fuoco!"] = {
249592,
},
["Cannoni di Tribordo, Fuoco!"] = {
249594,
},
["Vilstato"] = {
249595,
},
["Vento a Favore"] = {
249597,
270001,
308200,
374149,
374154,
375556,
378105,
391958,
393597,
},
["Essenza Esplosiva"] = {
249629,
},
["Generic - Town NPC - Worker - Push Need - Carry Load to Drop Point, Self"] = {
249650,
},
["Sigillo dell'Armeria"] = {
249655,
},
["Apertura dell'Armeria"] = {
249656,
},
["Pozzo Sacro"] = {
249676,
249677,
250707,
},
["Decimazione Riverberante"] = {
249680,
249686,
249724,
},
["Generic - Town NPC - Worker - Remove Need - Carry Load to Drop Point, Self"] = {
249683,
},
["Inizio Partita"] = {
249685,
249862,
253671,
253672,
271446,
271585,
272999,
273000,
273001,
273002,
273003,
276200,
},
["Taglio Cibo"] = {
249697,
},
["Azzeramento Fazione"] = {
249708,
253674,
260915,
},
["Scudo della Luce Potenziato"] = {
249715,
},
["Vincolo del Dolore"] = {
249755,
},
["Boss Bounty Hunter Approach"] = {
249794,
},
["Boss Engineer Approach"] = {
249802,
},
["Comandante Atalaa Ucciso"] = {
249805,
},
["Ingegnere Sconfitto"] = {
249807,
},
["Volto del Titano"] = {
249863,
},
["Aura d'Attacco"] = {
249865,
},
["Calcio dell'Asino"] = {
249869,
},
["Micronax"] = {
249870,
249889,
},
["Fuochi d'artificio"] = {
249874,
},
["Artigli Roventi"] = {
249875,
249876,
404939,
404942,
},
["Ondata Rovente"] = {
249877,
249878,
249879,
249880,
249881,
249882,
},
["Focus di Micronax"] = {
249888,
},
["Castigo Sacro"] = {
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
["Summon Breakable Barrier 3"] = {
249906,
},
["Training Course - Ping Controller"] = {
249911,
},
["Potenziamento Armi"] = {
249920,
},
["Vilgocciolamento"] = {
249922,
},
["Maschera da Taumaturgo"] = {
249925,
},
["Apparizione d'Anima"] = {
249926,
},
["Pieganima"] = {
249943,
},
["Dissolvenza"] = {
249944,
262165,
447249,
},
["Start the Shadowguard Assault Conversation"] = {
249945,
},
["Emanazione Oscura"] = {
249946,
},
["Destroy the Wall, Start the Assault"] = {
249952,
},
["Obliterum Primordiale"] = {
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
["Arma Sacra"] = {
249976,
432472,
432502,
432616,
432757,
441590,
},
["Cielo Fiammeggiante"] = {
249984,
270758,
},
["Nessun Residuo d'Azerite"] = {
249986,
},
["Alleria Initial Conversation"] = {
249987,
},
["Potere del Loa"] = {
249990,
},
["Razzo Alimentato a Razzo"] = {
249991,
},
["Acquanado"] = {
249992,
257864,
387732,
389745,
},
["Leeching Power Step 02 Convo"] = {
249999,
},
["Alleria Describes L'ura Conversation"] = {
250011,
},
["Echi di Shadra"] = {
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
["Alleria Transforms Conversation (No Cutscene)"] = {
250019,
},
["Talismano del Controincantesimo"] = {
250023,
},
["Alleria Transforms Conversation (With Cutscene) Pt 1"] = {
250024,
},
["Alleria Transforms Conversation (With Cutscene) Pt 2"] = {
250025,
},
["Conversazione della Fiamma"] = {
250026,
},
["Forma del Vuoto di Alleria"] = {
250027,
},
["Determine Argus Dungeon Ending"] = {
250029,
},
["Arsenale: Armi Forgialuce"] = {
250032,
},
["Resti Ombrosi"] = {
250036,
263098,
291434,
},
["Creazione Incisione"] = {
250052,
250054,
250056,
250058,
},
["Rimozione Inamovibile"] = {
250062,
},
["Pergamena della Guida di Kajosh"] = {
250082,
},
["Credit - Lucille Waycrest"] = {
250087,
},
["Carica Esplosiva"] = {
250090,
271451,
329598,
423992,
},
["Cannone Tascabile"] = {
250091,
},
["Libro Evocatore dei Morti"] = {
250092,
},
["Macchinazioni di Aman'thul"] = {
250095,
250097,
},
["Ping Reade"] = {
250098,
},
["Conversation - Area Secured"] = {
250099,
},
["Vigilante Attivato"] = {
250100,
},
["Affondo Scheletrico"] = {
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
["Lo'gwush il Prode"] = {
250115,
},
["Impatto Decollo"] = {
250117,
},
["Ping Lucille"] = {
250118,
},
["Tell Rebecca to Move to Loc C"] = {
250119,
},
["Tocco di Krag'wa"] = {
250127,
259947,
},
["Dissoluzione del Tocco di Krag'wa"] = {
250134,
},
["Passi Infetti"] = {
250139,
250140,
314361,
314363,
314364,
},
["Granata d'Azerite"] = {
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
["Runa Vantus - Aggramar"] = {
250143,
250144,
},
["Runa Vantus - Argus il Distruttore"] = {
250145,
250146,
},
["Runa Vantus - Kin'garoth"] = {
250147,
250148,
},
["Runa Vantus - Eonar la Protettrice della Vita"] = {
250149,
250150,
},
["Runa Vantus - Devastamondi Garothi"] = {
250152,
250153,
},
["Sacche di Sangue"] = {
250154,
},
["Runa Vantus - Vilsegugi di Sargeras"] = {
250155,
250156,
},
["Runa Vantus - Imonar il Cacciatore d'Anime"] = {
250157,
250158,
},
["Runa Vantus - Guardiana dei Portali Hasabel"] = {
250159,
250160,
},
["Runa Vantus - Congrega delle Shivarra"] = {
250162,
250163,
},
["Runa Vantus - Varimathras"] = {
250164,
250165,
},
["Runa Vantus - Concilio di Guerra"] = {
250166,
250167,
},
["Velen Flashback: Escape from Argus"] = {
250174,
},
["Borsa Esplosiva Forgialuce"] = {
250175,
250176,
},
["Sparizione di Velen"] = {
250178,
},
["Amplificazione Squarcio del Vuoto"] = {
250182,
250185,
251115,
251116,
},
["Raggio di Detonazione"] = {
250183,
250186,
253000,
},
["Max Energy"] = {
250189,
},
["Totem della Rianimazione"] = {
250190,
252720,
252726,
252728,
253626,
},
["Vudù Infausto"] = {
250192,
255960,
255967,
255968,
255970,
255971,
255972,
272618,
},
["Summon Blood Beast, On Fire"] = {
250198,
},
["Raccolta Vermi"] = {
250199,
},
["Bruciato dal Fuoco"] = {
250201,
},
["Figlio di Luce e Ombra"] = {
250203,
254677,
1270272,
},
["Completamento Distorsione"] = {
250204,
},
["Morso a Ganascia"] = {
250208,
},
["Totem dell'Anima"] = {
250210,
255642,
},
["Crolloastrale"] = {
250225,
250226,
250228,
},
["Ancora dell'Anima"] = {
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
["Raggio dell'Annichilimento"] = {
250234,
250235,
250236,
250237,
250239,
250242,
250248,
250249,
252459,
272109,
272110,
272115,
274113,
279887,
279896,
280935,
},
["Maledizione Principiante: Sauride"] = {
250238,
},
["Decadimento Rapido"] = {
250241,
250694,
250696,
250697,
},
["Dilatazione del Potere"] = {
250244,
},
["Potere Calante"] = {
250246,
427626,
},
["Void Portal Channel"] = {
250250,
},
["Precognizione Temporale"] = {
250252,
250253,
252488,
},
["ReadyWeapon"] = {
250254,
},
["Lancia Folgorante Potenziata"] = {
250255,
},
["Elettrificazione Potenziata"] = {
250256,
250257,
},
["Balzo Tossico"] = {
250258,
250259,
250708,
395961,
395963,
395964,
},
["Trasformazione da Drago a Umano"] = {
250260,
},
["Mettila Giù!"] = {
250261,
267134,
},
["Sangue Crescente"] = {
250262,
250263,
},
["Pergamene Rubate"] = {
250265,
},
["Generic Energize 50 Energy"] = {
250274,
},
["Uovo di Tartaruga"] = {
250276,
},
["Submerged - NYI"] = {
250277,
},
["Dardi Avvelenati"] = {
250278,
},
["Tuta Danneggiata"] = {
250279,
250286,
},
["Avvelenamento Punta"] = {
250280,
267934,
},
["Furia della Luce"] = {
250281,
250282,
250283,
286447,
286740,
415731,
415732,
415735,
415736,
},
["Pergamena dell'Illusione: Canaglia"] = {
250284,
250337,
},
["Terrore Indotto dal Veleno"] = {
250285,
},
["Avvelenato di Recente"] = {
250291,
},
["Recupero Giudizio della Luce"] = {
250300,
},
["Check if both quests are completed"] = {
250304,
},
["Rilascio Sacca di Sangue"] = {
250308,
250310,
},
["Liberazione Forgialuce"] = {
250325,
},
["Alleato Forgialuce"] = {
250327,
250336,
250339,
250341,
},
["Tormento di Aman'thul"] = {
250335,
252479,
259068,
},
["Evocazione: Zombi Spiritico"] = {
250338,
},
["Nature Dissolve Out DNT"] = {
250344,
},
["Seguace di Bwonsamdi"] = {
250354,
},
["Cenere alla cenere"] = {
250355,
},
["NPC Burning Corpses"] = {
250358,
},
["Spruzzo di Dardi d'Acqua"] = {
250359,
},
["Ondata di Cura di Massa"] = {
250360,
},
["Puzzo Nocivo"] = {
250368,
259572,
301826,
301850,
},
["Nausea Persistente"] = {
250372,
259574,
},
["Scudo Rifrattivo"] = {
250386,
252207,
252208,
},
["Evocazione: Vermi"] = {
250387,
},
["Scatto Felino"] = {
250396,
250397,
250398,
250399,
},
["Test Armor"] = {
250400,
},
["Carne Cruda"] = {
250426,
294947,
},
["Tuta Distrutta"] = {
250427,
},
["Animazioni Ubriache"] = {
250429,
},
["Fuoco della Matrice"] = {
250430,
},
["Matrix Bunny"] = {
250431,
},
["Balzo del Crociato"] = {
250434,
251484,
251485,
251691,
},
["Corazza da Guerra Forgialuce Attivata"] = {
250437,
},
["Metamorfosi del Sangue"] = {
250451,
258080,
},
["Comunicazione del Sangue"] = {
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
["A Colorful Key - Kill Credit - Yellow Gem"] = {
250473,
},
["Buff Ground Visual"] = {
250476,
},
["Piastrella dello Spuntone"] = {
250477,
250478,
250479,
},
["Trappole dei Mogu"] = {
250480,
},
["Aumento Cure e Danni sull'Isola"] = {
250483,
},
["Take Matrix and Activate Light's Judgment"] = {
250492,
},
["AI Avoidance Stalker"] = {
250496,
},
["Taxi Node"] = {
250498,
},
["[DNT] Q: 47696 General Trigger 1"] = {
250506,
},
["[DNT] Q: 47696 General Trigger 2"] = {
250508,
},
["Invocazione Oscura"] = {
250510,
250511,
412348,
412349,
412356,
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
["Scuotimento dello Sbarco"] = {
250519,
250520,
},
["Scuotimento Fulminante"] = {
250521,
},
["Visuale Flusso del Vuoto"] = {
250522,
},
["Raggio Giallo"] = {
250525,
},
["Raggio Arancione"] = {
250526,
},
["Essenza Spirituale"] = {
250529,
250530,
1233447,
1233478,
1284646,
1293072,
1293091,
},
["Evocazione: Forgialuce"] = {
250531,
},
["Scudo del Lich"] = {
250532,
419539,
},
["Raggio Finale"] = {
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
["Vindicaar"] = {
250877,
},
["7.3 Raid Antorus - Bonus Roll Loot - Boss 01"] = {
250541,
},
["[DNT] Q: 47696 General Trigger 3"] = {
250542,
},
["Canzone di Lugeia"] = {
250543,
},
["Pacca al Lich"] = {
250544,
},
["Teach Taxi Node: Vindicaar 1"] = {
250545,
},
["Players Cast Ending"] = {
250553,
},
["Rituale di Bwonsamdi"] = {
250560,
},
["Accensione Torcia"] = {
250572,
280588,
280590,
280591,
1267094,
1267095,
},
["Ruggito Stupefacente"] = {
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
["Canale di Stasi"] = {
250584,
251046,
},
["7.3 Raid Antorus - Bonus Roll Prompt - Boss 01"] = {
250588,
},
["Danni"] = {
250589,
326667,
332133,
},
["Dardi di Terra"] = {
250593,
},
["Cosmetic - Emote Eat (Blood)"] = {
250594,
},
["Incenso da Combattimento"] = {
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
["Kill Credit: Chronicler Arnlek (H)"] = {
250612,
},
["Placeholder Pacing Quest"] = {
250614,
250615,
},
["Collasso dell'Anima"] = {
250624,
346878,
346879,
},
["Esplosione Filatterio"] = {
250626,
},
["Validated Quest Accept"] = {
250633,
253274,
254816,
254831,
258666,
262110,
272917,
273440,
},
["Fiamma Condensata"] = {
250634,
250676,
253082,
},
["Black Hole Channel"] = {
250635,
},
["Board Vehicle - Trip 001"] = {
250636,
},
["Periodic Void Missile"] = {
250640,
250643,
250644,
},
["Balsamo del Capoclan"] = {
250647,
251088,
},
["Tocco del Cosmo"] = {
250648,
394414,
394451,
450356,
450360,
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
["Xibala Ping Player"] = {
250659,
},
["Frantumazione del Varco"] = {
250660,
250661,
250730,
250850,
251679,
251680,
251681,
},
["Infestazione Spettrale"] = {
250665,
255281,
255364,
255468,
},
["Scarica dell'Anima"] = {
250669,
275243,
308388,
314912,
314926,
348134,
1226091,
1226093,
1226095,
1226112,
1226115,
1226117,
1236578,
1239727,
1239728,
1239729,
1297432,
1297433,
},
["Qualcosa si Muove"] = {
250687,
250688,
250689,
250690,
},
["Potere Condensato"] = {
250692,
250740,
250753,
250756,
250759,
250761,
},
["Costruzione Arcana"] = {
250693,
378074,
},
["Arrival at Wing 03"] = {
250695,
},
["Ingresso Area Sacra"] = {
250698,
},
["Aggramar Boss Approach"] = {
250700,
250728,
},
["Pyrox Trigger Aura"] = {
250705,
},
["Evocazione: Attivatore"] = {
250710,
},
["Animazione Sfera"] = {
250715,
250716,
250717,
255731,
255732,
},
["Fontana del Nastro delle Anime"] = {
250719,
256668,
},
["Teach Taxi Node: Krokul Hovel"] = {
250720,
},
["Varco Infuocato"] = {
250722,
},
["Check World State"] = {
250731,
251553,
},
["Balsamo di Sbocciatomba"] = {
250733,
},
["Registrazione Geografia"] = {
250734,
},
["Crog Rigonfio di Sangue"] = {
250735,
},
["Applicazione Balsamo di Sbocciatomba"] = {
250736,
},
["Copia Aspetto"] = {
250738,
460992,
1231374,
},
["Vista Tombale"] = {
250741,
},
["Force Cast Copy Appearance"] = {
250743,
},
["Sealed Void Cache Visual"] = {
250745,
},
["Shadow Pounce Achievement Effect"] = {
250747,
},
["Bagliore Cosmico"] = {
250752,
250755,
250757,
250758,
250763,
250824,
250900,
250912,
},
["Poltiglia Rilasciata"] = {
250764,
},
["Vuoto Gocciolante"] = {
250765,
250896,
251498,
1262506,
1262507,
},
["Pozza di Puro Vuoto"] = {
250766,
},
["Gocciolamento di Vuoto"] = {
250767,
},
["Sussurri di L'ura"] = {
250768,
},
["Possesso Mela"] = {
250769,
274923,
311114,
},
["Munizioni Esplosive"] = {
250771,
250772,
250773,
348497,
},
["Caricamento Cannone"] = {
250774,
252504,
252505,
},
["Chadwick Paxton Forsaken Bleeding"] = {
250778,
},
["Utilizzo del Collegamento alla Matrice"] = {
250779,
},
["Chadwick in Riparazione"] = {
250780,
254820,
},
["Mondo di L'ura"] = {
250781,
},
["Recupero Gambe..."] = {
250782,
},
["Varco Esotermico"] = {
250789,
},
["Liberazione Alleria"] = {
250791,
},
["Risolutezza di Ventolesto"] = {
250792,
250794,
},
["Check if all quests are completed"] = {
250795,
},
["Avvicinamento di Varimathras"] = {
250797,
},
["Lancio Sblocco Scenario Elfi del Vuoto"] = {
250798,
},
["Impatto Raggio dell'Anima"] = {
250799,
},
["Scarica Piroclastica"] = {
250800,
250805,
250807,
250808,
250818,
252790,
},
["Boss della Congrega Sconfitto"] = {
250806,
},
["Visuale Globo del Vuoto"] = {
250809,
},
["Succhiacervello"] = {
250811,
},
["Divoramento Mosca"] = {
250812,
},
["Possesso Chiodo e Martello"] = {
250817,
362776,
},
["In Rottura..."] = {
250819,
252030,
264391,
},
["Pressione Crescente"] = {
250820,
},
["Esortato"] = {
250826,
250828,
},
["Vilcuore di Argus"] = {
250827,
251493,
251494,
254810,
},
["Teletrasporto di Dislocazione della Vindicaar"] = {
250831,
},
["Current Complete Talking Head"] = {
250833,
},
["Presentazione"] = {
250837,
},
["Completamento Evento"] = {
250838,
},
["Current Complete Delay"] = {
250839,
},
["Completion Event Delay"] = {
250842,
250843,
},
["Gemma dell'Invocatore Celeste"] = {
250845,
250849,
250996,
251020,
254999,
},
["Evaporato"] = {
250847,
},
["Schianto Nave"] = {
250852,
},
["Cave Glow"] = {
250854,
},
["Evocazione: Uomo di Vimini"] = {
250858,
251555,
},
["Range Check Area Trigger"] = {
250861,
},
["Summon Joan escort NPC"] = {
250862,
},
["Urto a Terra Avventato"] = {
250863,
250868,
290543,
290544,
},
["Imboscata 1"] = {
250864,
},
["Favore del Mare"] = {
250865,
250866,
255452,
},
["Schianto di Vilfuoco"] = {
250869,
290545,
},
["Pozione Costiera di Cura"] = {
250870,
252382,
252383,
252384,
},
["Pozione Costiera di Mana"] = {
250871,
252385,
252386,
252387,
},
["Pozione Costiera del Rinvigorimento"] = {
250872,
252388,
252389,
252390,
},
["Phase Exclusion Aura"] = {
250874,
258437,
},
["Phase Exclusion Aura Cancel"] = {
250875,
},
["Lancio d'Acqua"] = {
250876,
},
["Pozione del Piè Veloce"] = {
250878,
252394,
252395,
252396,
},
["Fortificazione di Lucefatua"] = {
250879,
},
["Bombardamento della Vilfolgore"] = {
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
["Guida Barca a Remi"] = {
250886,
},
["Vindicaar Goes Gold"] = {
250890,
250892,
},
["Imboscata 2"] = {
250894,
},
["PH Wicker Man Transform"] = {
250902,
},
["Balzo Insanguinato"] = {
250904,
250909,
},
["Teach Taxi Node: Destiny Point"] = {
250905,
},
["Richiamo dell'Inseguitore del Vuoto"] = {
250908,
250966,
251035,
251121,
},
["Malato d'Amore"] = {
250911,
},
["Paracadute a Razzo"] = {
250917,
250921,
262359,
361929,
},
["Immunità alla Vilpoltiglia"] = {
250924,
},
["Schianto della Frantumazione"] = {
250925,
251276,
385762,
386259,
386462,
386665,
386666,
387635,
},
["Terreno Frantumato"] = {
250926,
},
["Ambiente"] = {
250928,
250930,
344937,
},
["Vilturbinio"] = {
250929,
},
["Contaminazione del Dio del Sangue"] = {
250932,
},
["Grandimmolazione"] = {
250933,
},
["Artigli Arrugginiti"] = {
250937,
250938,
},
["Annullamento Guida Barca a Remi"] = {
250940,
},
["Gemma dell'Invocatore Celeste Sovraccarica"] = {
250942,
250959,
250995,
},
["Globo d'Anima"] = {
250944,
},
["Cancel Target Hold Oar"] = {
250945,
},
["Avviso: Sono un Animale"] = {
250946,
},
["Instakill: Critter"] = {
250948,
},
["Dardo del Giudizio"] = {
250949,
},
["Espulsione Vile"] = {
250950,
269813,
269836,
269838,
269842,
269843,
},
["Lame Mietitrici"] = {
250951,
250953,
},
["Essenza Persistente"] = {
250954,
},
["Pozione dell'Occultamento"] = {
250956,
250960,
252400,
252401,
252402,
},
["Schiacciamento del Terrore"] = {
250961,
250962,
},
["Raffica di Colpi Soverchiante"] = {
250963,
250964,
254431,
254432,
},
["Reverse Cast Judgment Bolt"] = {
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
["Costruzione Base"] = {
250994,
},
["Avviso sulla Gemma dell'Invocatore Celeste"] = {
250997,
},
["Pronti alla Battaglia"] = {
250999,
},
["Tracciamento Circolo del Rituale"] = {
251002,
},
["Step Advance Conversation"] = {
251008,
},
["Credit - Cairn interact"] = {
251019,
},
["Consegna Pesce"] = {
251025,
253283,
454448,
1270655,
},
["Masticamento Feroce"] = {
251026,
},
["Fiasca di Flynn"] = {
251027,
},
["Ombre Eruttive"] = {
251033,
257238,
257240,
257484,
},
["Summon Lightforged Combatant Battleground"] = {
251036,
},
["Evocazione: Scorta di Flynn"] = {
251037,
},
["Apparizione Etereo del Vuoto"] = {
251038,
},
["Laccio Squarciante"] = {
251040,
254320,
},
["Scatto del Terrore"] = {
251042,
251043,
},
["Vilruna Esplosiva"] = {
251047,
251048,
},
["Cuore di Maiale"] = {
251049,
},
["Esplosioni"] = {
251052,
251060,
},
["Tunnelporto"] = {
251053,
251054,
251055,
251056,
},
["Artigli Colanti"] = {
251058,
},
["Lancio Fiasca di Flynn"] = {
251065,
},
["Metamorfosi: Talbuk"] = {
251073,
},
["Furia dell'Erudita Suprema"] = {
251075,
251103,
251111,
},
["Circolo di Luce"] = {
251076,
251077,
348540,
},
["Visioni Oscure"] = {
251083,
},
["Macinatura Ingredienti"] = {
251087,
},
["Ordine di Bombardamento"] = {
251091,
},
["Affondo del Terrore"] = {
251094,
},
["Sentiero Viola"] = {
251095,
},
["Sentiero Arancione"] = {
251097,
},
["Sentiero Verde"] = {
251098,
},
["Spaccatura Eruttiva"] = {
251100,
},
["Impronte Feline del Sentiero Viola"] = {
251101,
},
["Mantello degli Antoran"] = {
251104,
},
["Corazza degli Antoran"] = {
251105,
},
["Beat Da Drums - Ritual"] = {
251106,
},
["Spallacci degli Antoran"] = {
251107,
},
["Elmo degli Antoran"] = {
251108,
},
["Gambiere degli Antoran"] = {
251109,
},
["Guanti degli Antoran"] = {
251110,
},
["Spore Incorporate"] = {
251123,
},
["Taglio Arcanetico"] = {
251125,
},
["Sfera Glaciale"] = {
251128,
251130,
},
["Scudo Virtuoso"] = {
251133,
251134,
},
["Tempesta del Vuoto degli Elfi del Vuoto"] = {
251139,
262605,
},
["Piatto Servito"] = {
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
["Pozione della Bruma Marina"] = {
251143,
252397,
252398,
252399,
},
["Whoosh!"] = {
251148,
251149,
275326,
275327,
275328,
275329,
275330,
},
["Lama del Gran Esarca"] = {
251150,
268742,
268753,
343088,
},
["Stelo di Spora"] = {
251153,
},
["Vilondata"] = {
251155,
251156,
},
["Impatto Punitivo"] = {
251159,
},
["Vilcroce"] = {
251160,
422396,
432774,
},
["Vilventola"] = {
251161,
},
["Misture Instabili"] = {
251163,
251164,
},
["Frantumazione Discendente"] = {
251166,
316954,
},
["Vilcrepitio"] = {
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
["Turalyon Talkie 3"] = {
251178,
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
["Maintain Rokhan Summoning"] = {
251184,
251236,
},
["Falciata in Volo"] = {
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
["Esplosione del Porto"] = {
251189,
},
["Squalo Fantasma"] = {
251191,
},
["Scarica della Luce"] = {
251192,
},
["Maintain Jo'Chunga Summoning"] = {
251195,
256335,
},
["Evocazione: Narez"] = {
251196,
},
["Maintain Bwu'ja Summoning"] = {
251197,
},
["Maintain Narez Summoning"] = {
251200,
},
["Maintain Zel'duk Summoning"] = {
251201,
},
["Evocazione: Zel'duk"] = {
251202,
},
["Cosmetic - Demonic Circle (scale x2; Visual in Front)"] = {
251204,
},
["Tell Rebecca to Move onto the Path for the Escort"] = {
251207,
},
["Visuale Portale Presenza del Vuoto Elfo del Vuoto"] = {
251208,
},
["Totem del Peschereccio"] = {
251211,
251216,
},
["Apparizione Boss del Varco"] = {
251212,
},
["Pacca a Rokhan"] = {
251221,
},
["Vilcristallo Instabile"] = {
251225,
251233,
},
["Baldrazar Intro Convo"] = {
251227,
},
["Rianimazione Costrutto"] = {
251229,
251237,
},
["Pozione della Scorza d'Acciaio"] = {
251231,
252334,
252335,
252336,
},
["Cancel Rokhan Summon"] = {
251239,
},
["Insuccesso"] = {
251240,
251242,
251243,
251244,
},
["Cancel Aura: Critter Advert"] = {
251241,
},
["Ispirazione del Terrore"] = {
251245,
},
["Distruzione Scrigno dell'Anima"] = {
251249,
},
["Aiutante di Keula"] = {
251253,
251257,
},
["Cornucopia di Pesci"] = {
251254,
251258,
},
["Spavento Pterrordattilo"] = {
251262,
251263,
},
["Vilritorno di Fiamma"] = {
251265,
251266,
},
["Fischietto per Nutrimento Alpaca"] = {
251267,
},
["Ghostly Troll Child - Complete"] = {
251270,
},
["Ruggito Pterrificante"] = {
251274,
},
["Pterrordattilo Urlante"] = {
251275,
262764,
},
["Lame Corrotte"] = {
251279,
251280,
251281,
251282,
},
["Obbedienza"] = {
251284,
354703,
364927,
},
["Arrow (Miss)"] = {
251287,
},
["Arco Affidabile d'Avvoltoio di Sezahjin"] = {
251288,
},
["Ritiro Rame"] = {
251289,
251297,
},
["Evocazione: Corbyn"] = {
251291,
},
["Mani Artigliate"] = {
251292,
},
["Consegna Rame"] = {
251294,
},
["Dedalo"] = {
251301,
251304,
},
["Sovraccarico Colossale"] = {
251302,
330461,
338362,
},
["Trasmutazione: Erbe in Minerali"] = {
251305,
},
["Trasmutazione: Erbe in Stoffe"] = {
251306,
},
["Trasmutazione: Minerali in Gemme"] = {
251311,
},
["Smeraldo di Sottoluce"] = {
251315,
},
["Pozione del Sangue Detonante"] = {
251316,
252341,
252342,
252343,
265514,
},
["Raggio Imperioso"] = {
251317,
251318,
251319,
},
["Forma dell'Aquila Reale"] = {
251320,
},
["Fuoriuscita Corrosiva"] = {
251324,
251325,
},
["Sputo di Pece"] = {
251329,
},
["Schiaffo Oleoso"] = {
251330,
},
["Assalto del Vespro"] = {
251337,
251338,
251339,
},
["Ululato Soprannaturale"] = {
251341,
300858,
},
["Cannocchiale di Flynn"] = {
251342,
280097,
},
["Forma di Sangue"] = {
251344,
254119,
},
["Concentrazione di Potere"] = {
251356,
},
["Spazzata Vile"] = {
251358,
316192,
},
["Shadowy Ghost Visual Angry"] = {
251361,
},
["Costruzione Edificio"] = {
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
["Bastone del Cavernicolo Gelido"] = {
251364,
253085,
253705,
265287,
265693,
265694,
265695,
},
["Reclutamento"] = {
251365,
251994,
252032,
259179,
266063,
266064,
269390,
269391,
269639,
274068,
274069,
275953,
276694,
281419,
281432,
306433,
351895,
351905,
},
["Teletrasporto A: Inizio"] = {
251367,
},
["Teletrasporto B: Portale Smantellato"] = {
251368,
},
["Teletrasporto C: Immagine di Saprish"] = {
251369,
},
["Teletrasporto D: Forgia del Vuoto"] = {
251370,
},
["Seaweed Credit"] = {
251371,
},
["Spore Oscure"] = {
251378,
251379,
251380,
252072,
252073,
252134,
},
["Assalto Quadruplo"] = {
251386,
251399,
},
["Raggio Bieco"] = {
251388,
},
["Old God Dissolve Out"] = {
251389,
},
["Frenetico"] = {
251392,
339770,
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
["Evocazione: Cancello Finale"] = {
251397,
},
["Close Finale Gate"] = {
251398,
},
["Trasporto Falce"] = {
251400,
},
["Incontrollabile"] = {
251401,
},
["Trasporto Matassa"] = {
251405,
},
["Kill Credit: Peon"] = {
251415,
},
["Evocazione: Peone"] = {
251420,
258411,
},
["Legion Ship Invasion Spawn"] = {
251446,
},
["Fauci Corrotte"] = {
251447,
254760,
},
["Set: Armatura Brunita del Triumvirato"] = {
251449,
},
["Set: Vessillo Intrecciato di Luce del Triumvirato"] = {
251451,
},
["Scoria della Fossa"] = {
251452,
251455,
251456,
251457,
},
["Set: Maglia Inanellata Eccellente del Triumvirato"] = {
251453,
},
["Set: Corazza Feroce Onorata del Triumvirato"] = {
251454,
},
["Abbraccio Abissale"] = {
251458,
442422,
},
["Inseguimento del Vuoto"] = {
251459,
251461,
},
["Training Course - Ping Devilsaur & Finale Handler"] = {
251460,
},
["Lancio Relitto"] = {
251462,
},
["Cristallo della Matrice della Vindicaar"] = {
251463,
255529,
},
["Credit - Evelyn Pare"] = {
251464,
},
["Infusione Infernale"] = {
251466,
},
["Druid Transform Visual"] = {
251471,
},
["Complete Scenario / Teleport To Deliverance Point"] = {
251472,
},
["Restriction Aura [DNT]"] = {
251474,
282270,
},
["Vindicaar Destroys Door"] = {
251475,
},
["Ping Peone"] = {
251480,
267591,
267650,
267674,
},
["Assorbimento Forza Vitale"] = {
251503,
268180,
},
["Potenziamento Edificio"] = {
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
["Massacro Sacro"] = {
251521,
251522,
},
["Sovraccarico Arcanetico"] = {
251529,
},
["Send Event - Vindicaar Destroys Door"] = {
251530,
},
["Pugno Divino"] = {
251532,
269919,
},
["Summon Hunter's Freed Ghost"] = {
251536,
},
["Richiamo di Sar'jun"] = {
251537,
},
["Dono del Ramingo del Locus"] = {
251538,
251539,
251543,
251561,
},
["Antiespulsione"] = {
251540,
},
["Tell Riders to Abandon Vehicle"] = {
251544,
},
["Credit - Wicker Burned"] = {
251545,
},
["Calore del Braciere"] = {
251547,
},
["Controllo Matrice e Attivazione Giudizio della Luce"] = {
251548,
},
["Hunter Phase Exclusion Aura"] = {
251551,
},
["Hunter Phase Exclusion Aura Cancel"] = {
251552,
},
["Kill Credit - Dangerous Dino"] = {
251554,
},
["Esclusione di Fase"] = {
251556,
253002,
253872,
254186,
254939,
259526,
264152,
},
["Cancel Phase Exclusion"] = {
251557,
254940,
259528,
264156,
},
["Ping Wicker Man"] = {
251558,
},
["Rampino di Sur'jan"] = {
251559,
},
["Current Complete Conversation"] = {
251560,
},
["Freddo Paralizzante"] = {
251563,
251564,
397644,
397700,
397729,
397730,
397761,
},
["Squadra Viola"] = {
251567,
251578,
},
["Aura di Dissipazione"] = {
251568,
},
["Bomba dell'Anima"] = {
251570,
260227,
},
["Detonazione Bomba dell'Anima"] = {
251571,
},
["Detonazione Scarica dell'Anima"] = {
251572,
},
["Priest Phase Exclusion Aura"] = {
251573,
},
["Priest Phase Exclusion Aura Cancel"] = {
251574,
},
["Tell Mercy to Move to Loc B"] = {
251576,
},
["Squadra Viola dell'Orda"] = {
251579,
},
["Cosmetic - Infected Corpse"] = {
251583,
},
["Bruciatura Totem"] = {
251584,
},
["Scarica d'Ombra"] = {
251585,
260483,
},
["Sbarramento Divino"] = {
251590,
251591,
251593,
},
["Cadavere Cremato"] = {
251596,
},
["Dardo Onirico"] = {
251601,
},
["On Fire, Dissolve"] = {
251602,
},
["Cadavere Infetto Morto"] = {
251604,
},
["Cadavere Infetto Morto in Fiamme"] = {
251607,
},
["Bastone di Velen"] = {
251608,
},
["Evocazione: Ermellino"] = {
251610,
},
["Risucchio Anime"] = {
251615,
251663,
},
["Vincolo di Sangue"] = {
251616,
254017,
337957,
337960,
465190,
1267028,
1267032,
1267044,
1277365,
},
["Urok's Area Trigger"] = {
251629,
},
["Rito del Vincolo"] = {
251630,
},
["Scatto Divino"] = {
251631,
},
["Potere Rovente"] = {
251636,
251914,
254457,
},
["Pacca a Urok"] = {
251639,
},
["Pozione di Cura Astrale"] = {
251645,
251646,
251651,
251658,
},
["Uscita dall'Uomo di Vimini"] = {
251647,
251648,
},
["Totem di Loti"] = {
251650,
251652,
251685,
272027,
},
["Espulsione dall'Uomo di Vimini"] = {
251653,
251655,
251669,
},
["Update Zone Auras and Phase Shift - 1 Second Delay"] = {
251654,
},
["Runa della Corruzione"] = {
251656,
},
["Vigore di Sur'jan"] = {
251664,
},
["Check if part 1 quests have all been accepted"] = {
251670,
255816,
},
["Fregio della Grande Armata"] = {
251671,
251977,
},
["Furia della Grande Armata"] = {
251673,
251926,
},
["Ira dell'Anziano"] = {
251683,
},
["Attivazione Forgia del Vuoto"] = {
251686,
251688,
},
["Check if part 1 quests have all been completed"] = {
251687,
},
["Rabbia della Matrona"] = {
251689,
251690,
},
["Barile di Polvere da Sparo d'Azerite"] = {
251693,
251694,
251695,
280820,
280821,
280833,
},
["Dardo d'Ira"] = {
251703,
},
["Vilscatto d'Ira"] = {
251706,
},
["Training Course - Ping Finale Handler - Bait Event"] = {
251710,
},
["Espulsione Pece"] = {
251714,
251715,
251716,
},
["Mascotte di Pa'ku"] = {
251717,
},
["Frantumazione Sporca"] = {
251718,
},
["Azzeramento Incantesimo"] = {
251720,
},
["Masticamento"] = {
251721,
253953,
},
["Scelta: Elfo del Vuoto"] = {
251724,
},
["Scelta: Draenei Forgialuce"] = {
251725,
},
["Difesa Antica"] = {
251727,
297051,
297114,
297115,
297305,
300822,
300825,
300826,
389170,
389438,
389442,
},
["Dono Antico"] = {
251728,
},
["Benedizione Antica"] = {
251729,
},
["Vilglobi"] = {
251731,
251732,
251733,
251734,
},
["Onda di Distruzione"] = {
251736,
},
["Venti del Tormento"] = {
251739,
251740,
},
["Vileruzione di Massa"] = {
251745,
251747,
},
["Ata il Signore Alato"] = {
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
["Falce del Terrore"] = {
251759,
251763,
251766,
251768,
},
["Morte del Succhiasangue"] = {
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
["Lava Instabile"] = {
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
["Lama dell'Annientamento"] = {
251779,
251815,
252049,
252152,
255826,
255839,
258687,
258832,
258833,
258834,
258835,
328878,
328880,
328899,
328971,
329613,
342066,
342067,
342068,
342585,
342586,
342587,
342658,
343027,
},
["Innaffiatoio Arrugginito"] = {
251780,
274501,
},
["Item - Rogue T21 Outlaw 4P Bonus"] = {
251783,
},
["Item - Rogue T21 Subtlety 2P Bonus"] = {
251785,
},
["Guida della Corazza da Guerra"] = {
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
["Teach Taxi Node: Xenedar"] = {
251793,
},
["Rabbia Ferita"] = {
251797,
},
["Raffica di Colpi Squarciante"] = {
251798,
251799,
},
["Item - Druid  T21 Balance 2P Bonus"] = {
251803,
},
["Destriero Scalarupi"] = {
251804,
},
["Item - Druid  T21 Balance 4P Bonus"] = {
251809,
},
["Travestimento da Troll del Sangue"] = {
251811,
},
["Saggezza della Grande Armata"] = {
251812,
251930,
},
["Item - Druid  T21 Restoration 2P Bonus"] = {
251813,
},
["Item - Druid  T21 Restoration 4P Bonus"] = {
251814,
},
["Emergenza della Grande Armata"] = {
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
["Cannone della Luce"] = {
251827,
251828,
},
["Item - Monk T21 Brewmaster 2P Bonus"] = {
251829,
},
["Item - Monk T21 Brewmaster 4P Bonus"] = {
251830,
},
["Item - Priest T21 Holy 2P Bonus"] = {
251831,
},
["Trasmutazione: Espulsom"] = {
251832,
},
["Tonico delle Correnti"] = {
251836,
252348,
252349,
252350,
},
["Tonico degli Abissi Infiniti"] = {
251837,
252351,
252352,
252353,
},
["Tonico dell'Orizzonte Vasto"] = {
251838,
252354,
252355,
252356,
},
["Tonico della Risacca"] = {
251839,
252357,
252358,
252359,
},
["Seguito"] = {
251840,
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
["Raggio Alto"] = {
251874,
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
["Fuoco Incantato"] = {
251888,
251917,
},
["Liberazione Ardente"] = {
251890,
251891,
252575,
},
["Vilchitina"] = {
251892,
251893,
},
["Passi Ardenti"] = {
251896,
251900,
251918,
474231,
474234,
474235,
},
["Totem del Chiaroveggente"] = {
251899,
400890,
},
["Lava Fusa"] = {
251901,
252735,
},
["Ritorno alla Terrazza"] = {
251903,
},
["Piantina Cardovigna"] = {
251905,
},
["Lancio Sblocco Scenario Nobili Oscuri"] = {
251908,
},
["Apocalisse Imminente"] = {
251910,
253054,
},
["Runa Rovente"] = {
251915,
},
["Rune Roventi"] = {
251919,
},
["Spell Lock"] = {
251922,
},
["Mortai Ardenti"] = {
251924,
251931,
251933,
},
["Portali Instabili"] = {
251925,
},
["Venti di Kareth"] = {
251927,
251928,
251938,
251939,
},
["Missioni Mondiali della Foresta Pietrificata"] = {
251934,
},
["Nova Gelida"] = {
251940,
},
["Armatura Congelata"] = {
251941,
},
["Barricata di Fuoco"] = {
251946,
255587,
},
["Onda di Fuoco"] = {
251947,
251948,
264099,
264282,
395557,
395558,
410629,
410639,
},
["Forgiato a Martellate"] = {
251949,
251952,
},
["Morso Vile"] = {
251953,
392131,
392132,
1282244,
},
["Voce di Pa'ku"] = {
251954,
251956,
251978,
},
["Occhi dei Segugi"] = {
251963,
255768,
255769,
},
["Damage to Self (90%)"] = {
251965,
},
["Piaga del Terrore"] = {
251966,
252063,
1240996,
1242564,
},
["Occhio di Shatug"] = {
251967,
256718,
},
["Occhio di F'harg"] = {
251968,
256719,
},
["Salvataggio Fante"] = {
251973,
},
["Trascinamento Fante"] = {
251976,
},
["Gocciolamento veleno"] = {
251980,
},
["Trasporto Palla di Cannone d'Azerite"] = {
251982,
},
["Ashvane Cannon Visual"] = {
251983,
},
["Attacco Preda"] = {
251988,
},
["Esplosione Vilscheggia"] = {
251995,
},
["Officina"] = {
251998,
274619,
282599,
285162,
},
["Eonar Cosmetic Wisp"] = {
252003,
},
["Bestia Infetta"] = {
252004,
},
["Infezione Scheletrica"] = {
252006,
},
["Fessura Dirompente"] = {
252008,
252009,
},
["Vilemanazioni"] = {
252010,
252011,
},
["Boss Spawned"] = {
252015,
},
["Ritual Stone Area Trigger"] = {
252016,
},
["Rituale del Potenziamento"] = {
252020,
252028,
252047,
},
["Eonar Cosmetic Fireflies"] = {
252021,
},
["Condotto di Zem'lan"] = {
252022,
},
["Vilraggi Gemelli"] = {
252023,
},
["Scambio Segugi"] = {
252025,
252074,
252075,
255770,
255771,
},
["Check if part 2 quests have all been completed"] = {
252026,
253241,
},
["Consumo Stelo di Spora"] = {
252029,
},
["Succor"] = {
252031,
},
["Detonazione di Dispersione"] = {
252035,
252123,
260495,
},
["Ruggito Maestoso"] = {
252037,
},
["Lacrima del Monarca"] = {
252038,
},
["Check if part 3 quests have all been completed"] = {
252043,
},
["Scarica Paralizzante"] = {
252057,
},
["Frammento d'Anima Corrotto"] = {
252060,
},
["Cosmetic - Interactable"] = {
252082,
},
["Viticci Sacri"] = {
252083,
252084,
252085,
252086,
252093,
},
["Creazione Quintetto"] = {
252089,
},
["Fruscio"] = {
252092,
},
["Fianco Scoperto"] = {
252094,
459861,
459864,
},
["Effetto Flusso del Vuoto"] = {
252102,
252104,
},
["Frantumazione del Caos"] = {
252106,
},
["Fuoco Antiaereo"] = {
252107,
},
["Frammento dell'Ombra"] = {
252108,
},
["Sacrificio di Sangue per Zem'lan"] = {
252110,
},
["Focus Mirato"] = {
252118,
},
["Pozza di Spore"] = {
252119,
252120,
252289,
},
["Spore della Follia"] = {
252121,
252122,
252338,
},
["AI Cast - Blood Sacrifice to Zem'lan"] = {
252124,
},
["Red Rune State"] = {
252125,
},
["Check if part 2 quests have been accepted"] = {
252127,
},
["Spintone"] = {
252128,
},
["Blue Rune State"] = {
252133,
},
["Carico di Spore"] = {
252135,
},
["Edge of Obliteration Warning Vis"] = {
252136,
},
["Vilinfuriato"] = {
252137,
},
["Sovraccarico di Folgore della Terra"] = {
252143,
381725,
},
["Evocazione: Elmion Vincolato dal Mana"] = {
252145,
},
["Sovraccarico Elmion"] = {
252146,
252147,
},
["Elementi Esposti"] = {
252151,
260694,
269808,
},
["Trance Rituale"] = {
252155,
252156,
},
["Furia del Traditore"] = {
252165,
339801,
339815,
339822,
339834,
},
["Kill Credit: Northeastern Foothold"] = {
252167,
},
["Kill Credit: Southern Foothold"] = {
252168,
},
["Spore Consumate"] = {
252173,
},
["Viticcio Energizzato"] = {
252176,
252183,
},
["Corruzione Stelo di Spora"] = {
252177,
},
["Difesa Arcanetica"] = {
252178,
},
["Assalto Onirico"] = {
252181,
},
["Lampo Arcanetico"] = {
252189,
},
["Taxi Node: Conservatory of the Arcane"] = {
252192,
},
["Dislocatore Forgialuce: Conservatorio dell'Arcano"] = {
252193,
},
["Dislocatore Forgialuce: Riflesso del Profeta"] = {
252194,
},
["Taxi Node: Prophet's Reflection"] = {
252195,
},
["Dislocatore Forgialuce: Incursione della Guardia dell'Ombra"] = {
252196,
},
["Taxi Node: Shadowguard Incursion"] = {
252197,
},
["Guardia Magica Superiore"] = {
252198,
},
["Dislocatore Forgialuce: Fine del Triumvirato"] = {
252199,
},
["Taxi Node: Triumvirate's End"] = {
252200,
},
["Dislocatore Forgialuce: Tugurio dei Krokul"] = {
252201,
},
["Dislocatore Forgialuce: Presidio del Destino"] = {
252203,
},
["Sbarramento Mistico"] = {
252204,
252205,
},
["Armi d'Acciaio"] = {
252214,
},
["Scatto della Tigre"] = {
252216,
},
["Taxi Node: City Center"] = {
252219,
254089,
},
["Dislocatore Forgialuce: Centro Cittadino"] = {
252220,
},
["Palla di Cannone d'Azerite"] = {
252230,
252231,
},
["Ignore Snare Effects"] = {
252235,
},
["Consumo Palla di Cannone d'Azerite"] = {
252238,
},
["Urto a Terra di Urok"] = {
252239,
},
["Trascinamento Fuoco"] = {
252241,
},
["Scelta Matrice"] = {
252243,
},
["Inciso"] = {
252244,
},
["Matrice d'Attacco"] = {
252245,
252247,
},
["Neutral ForceReaction"] = {
252246,
},
["Instabilità Temporale"] = {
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
["Aculeo Sismico"] = {
252261,
375033,
378040,
381610,
},
["Terreno Sismico"] = {
252262,
257624,
257625,
375021,
376267,
376268,
378028,
378037,
},
["Chiazza di Gelo"] = {
252265,
252266,
282410,
282414,
341919,
341920,
341922,
341923,
1297648,
},
["Strano Odore"] = {
252275,
},
["Veleni Virulenti"] = {
252277,
381543,
},
["Fluidità del Visir"] = {
252278,
},
["Gran Nova"] = {
252279,
},
["Elmion Scatenati"] = {
252281,
252282,
},
["Sciabole Affilate"] = {
252285,
},
["Ululato Rivelatore"] = {
252286,
},
["Reverse Cast Ride Ashvane Cannon"] = {
252287,
},
["Guida Cannone dei Bracescura"] = {
252288,
},
["Fermo"] = {
252290,
},
["Reforging Armory Key Trigger"] = {
252293,
},
["Conversation: Wagon Departs"] = {
252294,
},
["Creazione Travestimento da Troll del Sangue"] = {
252296,
},
["Forniture dei Bracescura Distrutte"] = {
252298,
},
["Conversation: Jorak Confronted"] = {
252299,
},
["Conversation: Jorak Spotted"] = {
252306,
},
["TEST  - Dripping Wet"] = {
252307,
},
["Schianto Onirico"] = {
252311,
252312,
252313,
334923,
},
["Breccia d'Energia"] = {
252315,
252316,
252317,
},
["Teach Taxi Node: Stygian Wake"] = {
252319,
},
["Pugnalato"] = {
252321,
252323,
258898,
258900,
258912,
1249336,
},
["Credit Pulse- Stuck in P Phase"] = {
252325,
},
["Bloody Channel Cosmetic"] = {
252327,
},
["Assalto Incrociato"] = {
252329,
329764,
329765,
},
["Vilstilettata"] = {
252330,
},
["Pozione del Ripristino"] = {
252337,
252339,
252340,
252753,
},
["Pozione della Morte Nascente"] = {
252344,
252345,
252346,
269853,
271292,
},
["Ululato del Vuoto"] = {
252347,
1244917,
1245058,
1245059,
1245070,
1245301,
1245302,
1285374,
1285375,
},
["Tintura Infinita del Combattimento Rinnovato"] = {
252361,
252362,
252363,
265476,
265477,
},
["Vaccinazione"] = {
252364,
},
["Pietra Alchemica della Sirena"] = {
252368,
252369,
252370,
},
["Tintura Infinita del Potere Infinitesimale"] = {
252376,
252377,
252378,
},
["Pietra Alchemica Eruttante"] = {
252379,
252380,
252381,
},
["Fiasca dell'Inganno di Demitri"] = {
252391,
252392,
252393,
},
["Teletrasporto Scagnozzo"] = {
252404,
},
["Baccello Fluviale"] = {
252405,
252406,
252407,
},
["Muschio Stellare"] = {
252408,
252409,
252410,
},
["Morso di Akunda"] = {
252411,
252412,
252413,
},
["Colpo di Palmo Oscuro"] = {
252414,
},
["Bacio dell'Inverno"] = {
252415,
252416,
252417,
},
["Polline di Sirena"] = {
252418,
252419,
252420,
},
["Stelo Marino"] = {
252421,
252422,
252423,
},
["Alga d'Ancora"] = {
252424,
252425,
252426,
},
["Tecnica d'Erbalismo: Baccello Fluviale (Grado 1)"] = {
252427,
},
["Tecnica d'Erbalismo: Baccello Fluviale (Grado 2)"] = {
252428,
},
["Tecnica d'Erbalismo: Baccello Fluviale (Grado 3)"] = {
252429,
},
["Tecnica d'Erbalismo: Muschio Stellare (Grado 1)"] = {
252430,
},
["Tecnica d'Erbalismo: Muschio Stellare (Grado 2)"] = {
252431,
},
["Tecnica d'Erbalismo: Muschio Stellare (Grado 3)"] = {
252432,
},
["Tecnica d'Erbalismo: Morso di Akunda (Grado 1)"] = {
252433,
},
["Tecnica d'Erbalismo: Morso di Akunda (Grado 2)"] = {
252434,
},
["Tecnica d'Erbalismo: Morso di Akunda (Grado 3)"] = {
252435,
},
["Tecnica d'Erbalismo: Bacio dell'Inverno (Grado 1)"] = {
252436,
},
["Tecnica d'Erbalismo: Bacio dell'Inverno (Grado 2)"] = {
252437,
},
["Tecnica d'Erbalismo: Bacio dell'Inverno (Grado 3)"] = {
252439,
},
["Tecnica d'Erbalismo: Polline di Sirena (Grado 1)"] = {
252440,
},
["Tecnica d'Erbalismo: Polline di Sirena (Grado 2)"] = {
252441,
},
["Tecnica d'Erbalismo: Polline di Sirena (Grado 3)"] = {
252442,
},
["Tecnica d'Erbalismo: Stelo Marino (Grado 1)"] = {
252443,
},
["Tecnica d'Erbalismo: Stelo Marino (Grado 2)"] = {
252444,
},
["Tecnica d'Erbalismo: Stelo Marino (Grado 3)"] = {
252445,
},
["Tecnica d'Erbalismo: Alga d'Ancora (Grado 1)"] = {
252446,
},
["Tecnica d'Erbalismo: Alga d'Ancora (Grado 2)"] = {
252447,
},
["Tecnica d'Erbalismo: Alga d'Ancora (Grado 3)"] = {
252448,
},
["Cosmetic - Chef's Hat visual for Troggs"] = {
252449,
},
["Assalto dello Zelota"] = {
252454,
},
["Vilpugno"] = {
252460,
},
["Colpo del Vilsegugio"] = {
252461,
},
["Vilscissione"] = {
252463,
},
["Cosmetic Fade In"] = {
252464,
},
["Fendente del Boia"] = {
252465,
},
["Esplosione Radiante"] = {
252468,
252469,
},
["Bunker Call Down"] = {
252471,
},
["Forza Oscura"] = {
252473,
299051,
299055,
299056,
299061,
309620,
323932,
324183,
324184,
330890,
331155,
331156,
419664,
},
["Morso Ombroso"] = {
252474,
},
["Dardo del Terrore"] = {
252476,
266460,
288966,
288970,
289972,
289973,
338923,
461843,
461844,
1307184,
},
["In Movimento"] = {
252477,
272075,
272577,
275871,
319693,
330076,
330078,
},
["AI Cast - Moving"] = {
252478,
330066,
},
["Fascio di Corde di Kul Tiras"] = {
252481,
252554,
},
["Mercanzie Vincolate"] = {
252484,
},
["Permanent Feign Death (Blood Pool and Flies, no anim)"] = {
252486,
},
["Paradosso Temporale"] = {
252487,
},
["Sincronia"] = {
252490,
},
["Inizio Attacco"] = {
252493,
},
["Ritorno: Approdo della Speranza"] = {
252494,
},
["Cancel Piloting Aura"] = {
252495,
},
["Enter Antorus Credit"] = {
252497,
},
["Globulo Acido"] = {
252498,
326020,
326021,
326022,
},
["Infusione Acida"] = {
252501,
},
["Paraxis"] = {
252508,
},
["Scudo Lucente"] = {
252509,
},
["Sguardo del Titano"] = {
252514,
252515,
},
["Dischi di Norgannon"] = {
252516,
},
["Rituale del Pipistrello"] = {
252517,
252780,
},
["Attivazione Varco Infuocato"] = {
252518,
},
["Tiro del Vuoto"] = {
252519,
470747,
470750,
1220965,
1220966,
1233772,
1260724,
},
["Sfregio Oscuro"] = {
252521,
278919,
397931,
},
["Attivazione Varco Esotermico"] = {
252522,
},
["Life Cosmetic Spell"] = {
252523,
},
["Make Interactible Area"] = {
252525,
},
["Missione Nascosta"] = {
252527,
},
["Vuoto Lamentoso"] = {
252529,
},
["Contrasto Ombroso"] = {
252534,
},
["Abandon - Sneaking into Shaldra'mah"] = {
252535,
252853,
252855,
},
["Vortice Ombroso"] = {
252539,
252556,
1259772,
1259777,
1259779,
1264309,
},
["Riempimento Borraccia"] = {
252541,
276940,
},
["Soffiafoglie"] = {
252542,
},
["Luce di Absolarn"] = {
252543,
252545,
252546,
252547,
},
["Fiamme di Ruvaraad"] = {
252549,
252550,
252551,
252552,
256415,
},
["Tethered Goods Complete"] = {
252558,
},
["Possesso Erbe"] = {
252561,
},
["Possesso Viscere"] = {
252562,
},
["Possesso Grano"] = {
252563,
},
["Possesso Vimini"] = {
252564,
},
["Tethered Goods Pulled - Barrel"] = {
252565,
},
["Possesso Ossa"] = {
252566,
},
["Vincolo di Thun'ka"] = {
252567,
},
["Possesso Pergamene"] = {
252568,
472786,
},
["Fine Transizione"] = {
252570,
},
["Possesso Frutta"] = {
252572,
},
["Missioni Mondiali di Krokuun"] = {
252573,
},
["Missioni Mondiali del Forte di Nath'raxas"] = {
252574,
},
["Missioni Mondiali delle Distese degli Antoran"] = {
252576,
},
["Folata Distruttiva"] = {
252577,
391115,
},
["Massa Fluttuante"] = {
252580,
},
["Evocazione: Elementale Detonante"] = {
252581,
},
["Segnale per i Grifoni"] = {
252583,
},
["Force Cast: Summon Tethered Barrel"] = {
252587,
},
["Hexlord Raal Conversation"] = {
252588,
},
["Evocazione: Pesce Flaccido"] = {
252592,
},
["Flopping Fish Visual"] = {
252594,
},
["Benedizione di Zardrax"] = {
252597,
252601,
},
["Evocazione: Eddie Norwington"] = {
252598,
},
["Eddie è Vicino"] = {
252599,
},
["Nascita Insanguinata"] = {
252603,
266269,
},
["Adorazione di Zardrax"] = {
252605,
},
["Volo: Sentinax"] = {
252613,
},
["Faro Cosmico"] = {
252616,
},
["Potenziamento del Sangue"] = {
252618,
253682,
261517,
271577,
271578,
},
["Energia Irrequieta"] = {
252625,
1214947,
1215040,
},
["Abbattimento Totem"] = {
252627,
},
["Teletrasporto: Seggio del Triumvirato"] = {
252631,
},
["Missioni Mondiali di Eredath"] = {
252632,
},
["Rimozione Offerte"] = {
252633,
},
["Branco da Guerra"] = {
252636,
252638,
259522,
259567,
259755,
263514,
263518,
275792,
},
["Tethered Goods Pulled - Pool Pony"] = {
252639,
},
["Pony Bounce"] = {
252642,
},
["Force Cast: Pony Bounce"] = {
252643,
},
["Potenziamento Zardrax"] = {
252644,
},
["Tethered Goods Pulled - Crate"] = {
252645,
},
["Force Cast: Summon Crate Contents"] = {
252646,
},
["Evocazione: Contenuti Cassa"] = {
252650,
},
["Tethered Goods Pulled - Bobber"] = {
252652,
},
["Evocazione: Godray"] = {
252655,
},
["Potenziamento Adoratore"] = {
252658,
},
["Anomalia Onirica"] = {
252659,
},
["Lama dalla Punta Avvelenata"] = {
252661,
252666,
1289263,
},
["Ira di Argus"] = {
252663,
},
["Credit - Offering Given"] = {
252667,
},
["Furia degli Eredar"] = {
252668,
252669,
},
["Offering - Entrails"] = {
252671,
},
["Iride Infuocato"] = {
252672,
},
["Offering - Wicker"] = {
252675,
},
["Offering - Bones"] = {
252677,
},
["Offering - Fruit"] = {
252678,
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
["Assalto Zannavenefica"] = {
252687,
},
["Guida Saurolisco"] = {
252688,
},
["Resina Combustibile"] = {
252690,
252691,
},
["Pugno Deviante"] = {
252692,
265678,
},
["Tamburi"] = {
252693,
},
["Raccolta del Sangue"] = {
252696,
254762,
261751,
},
["Gas Nocivo delle Paludi"] = {
252697,
281034,
},
["Collasso del Varco"] = {
252699,
},
["Totem della Scarica di Sangue"] = {
252700,
},
["Montante Colossale"] = {
252701,
},
["Potenziamento Strega"] = {
252706,
},
["Raggio Cosmico"] = {
252707,
252729,
},
["Spruzzo del Vuoto"] = {
252708,
303563,
1231935,
1239677,
1278983,
},
["Artigliata Oscura"] = {
252709,
},
["Condotto del Vuoto"] = {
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
303890,
},
["Distruzione Mucchio"] = {
252718,
},
["Percezione Vitale"] = {
252719,
},
["Contusione Oscura"] = {
252721,
441792,
},
["Scarica delle Tenebre"] = {
252722,
326837,
},
["Carriola di Mojo"] = {
252724,
},
["Egida Fiammeggiante"] = {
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
["Gesti d'Ombra"] = {
252732,
257945,
},
["Sonno della Guardia d'Onore"] = {
252737,
},
["Ascia Ombrosa"] = {
252738,
},
["Oscurità Scheggiata"] = {
252748,
455104,
},
["Taglio Profondo Sanguinante"] = {
252750,
},
["Grande Predatore"] = {
252752,
255984,
},
["Totem di Sumber"] = {
252754,
},
["Missioni Mondiali della Terrazza di Kil'jaeden"] = {
252755,
},
["Talon Firing at Battle Suit Cosmetic"] = {
252756,
252759,
},
["Scelta del Loa"] = {
252757,
},
["Missioni Mondiali di Eredath Occidentale"] = {
252761,
},
["Scelta: Gonk"] = {
252763,
279561,
},
["Scelta: Pa'ku"] = {
252764,
279560,
},
["Solstizio Solare"] = {
252767,
},
["Boccone Oscuro"] = {
252772,
},
["Ululato dal Vuoto"] = {
252775,
1217171,
},
["Domatore di Fuoco"] = {
252778,
},
["Collasso Oscuro"] = {
252779,
306876,
361463,
1281123,
1281131,
1281194,
},
["Maleficio Instabile"] = {
252781,
252845,
279118,
},
["Rifiuto di Zardrax"] = {
252782,
},
["Ping: Elemental to Water Totem"] = {
252786,
},
["Battle Suit Cosmetic Bombardment"] = {
252787,
252789,
252791,
252792,
},
["Discorso Jo'chunga"] = {
252788,
},
["Luce Folgorante"] = {
252799,
252801,
},
["Jo'chunga"] = {
252800,
},
["Inseguimento Jo'chunga"] = {
252802,
},
["Vudù Indebolito"] = {
252804,
252829,
},
["Impeto di Luce"] = {
252827,
252828,
452339,
452340,
},
["Ripristino Elementale"] = {
252831,
},
["Event - Wickerite Chant"] = {
252836,
},
["Immagine Speculare di Zardrax"] = {
252840,
},
["Proiezioni di Zardrax"] = {
252842,
},
["Evocazione: Immagini Speculari"] = {
252843,
252851,
252852,
315111,
},
["Aureola di Luce"] = {
252844,
252850,
252854,
455100,
},
["Slancio Rapido"] = {
252847,
},
["Concentrazione Radiante"] = {
252848,
454558,
454559,
454560,
454782,
463108,
},
["Segno del Consigliere"] = {
252858,
},
["Segno dello Studioso"] = {
252863,
},
["Segno del Risvegliatore"] = {
252869,
},
["Casualizzatore di Benefici"] = {
252876,
},
["Coperto di Api"] = {
252877,
},
["Battle Suit Firing at Talon Cosmetic"] = {
252878,
252880,
},
["Credit - Edwin Saved"] = {
252881,
},
["Pugno del Vendicatore"] = {
252885,
},
["Oscurità Caotica"] = {
252888,
252896,
252897,
},
["Aura della Statua Blu"] = {
252902,
},
["Aura della Statua Rossa"] = {
252903,
},
["Aura della Statua Gialla"] = {
252904,
},
["Evocazione: Immagine Speculare"] = {
252908,
315121,
315122,
315123,
315124,
315125,
},
["Proiezione Spettrale"] = {
252911,
1250975,
1285430,
},
["Immagine Speculare Distrutta"] = {
252913,
},
["Bevanda Sperimentale"] = {
252914,
},
["Sventura"] = {
252921,
253022,
},
["Sventure Oscure"] = {
252922,
},
["Detonazione di Veleno"] = {
252923,
},
["Fiamme di Antorus"] = {
252926,
},
["Infusione Alchemica"] = {
252927,
},
["Condanna della Congrega"] = {
252929,
},
["Snake Cosmetic"] = {
252930,
},
["Argus - Thal'kiel - 01"] = {
252935,
252937,
},
["Agonia Tormentata"] = {
252938,
256807,
},
["Trappola di Thun'ka"] = {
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
["Esilio del Vuoto"] = {
252949,
255879,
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
["Raptor da Guerra"] = {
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
["Rimozione Esclusione di Fase"] = {
253003,
254179,
254187,
},
["Calcarovina d'Ametista"] = {
253004,
},
["Calcarovina di Berillo"] = {
253005,
},
["Calcarovina Rugginoso"] = {
253006,
},
["Calcarovina Ceruleo"] = {
253007,
},
["Calcarovina Ombroso"] = {
253008,
},
["AI Cast - Summon Thun'ka the Witherer"] = {
253009,
},
["Dissacramento Santuario"] = {
253010,
253029,
},
["Attivazione Reazione Alleria"] = {
253013,
},
["Rabbia di Gul'dan"] = {
253014,
257926,
},
["Presenza del Comandante"] = {
253015,
253023,
315168,
315309,
},
["Inevitabilità Imminente"] = {
253026,
},
["Taglio Bramasangue"] = {
253028,
},
["Affondo d'Arpione"] = {
253030,
},
["Unione al Gruppo dell'Evocatore"] = {
253031,
},
["Carica di Pratica"] = {
253044,
},
["Lode a Thun'ka"] = {
253045,
},
["Scuoiato"] = {
253046,
},
["Freeing RP"] = {
253047,
},
["Attivazione Colossus"] = {
253053,
253067,
253091,
},
["Galoppacaos Impazzito"] = {
253058,
},
["Battle Suit Firing at Fel Reaver Cosmetic"] = {
253060,
253062,
253066,
},
["Esplosione Stellare"] = {
253061,
},
["AI Cast - Communing"] = {
253063,
253766,
},
["Arco dell'Avvoltoio"] = {
253064,
},
["Profezia di Calamità"] = {
253068,
},
["Protezione nella Luce"] = {
253070,
253073,
},
["Esposizione Ferita"] = {
253077,
},
["In Sella a Rose"] = {
253086,
290230,
},
["Mastino Tenebroso degli Antoran"] = {
253087,
},
["Mastino Ardente degli Antoran"] = {
253088,
},
["Schianto Demoniaco"] = {
253089,
},
["Assalto di Lame"] = {
253094,
253095,
},
["Riacceso"] = {
253101,
},
["Ritorno a Dazar'alor"] = {
253104,
},
["Canna da Pesca"] = {
253105,
253128,
377829,
454446,
454447,
457186,
457311,
457312,
457313,
457314,
457315,
457316,
1214875,
1237759,
},
["Manta del Mana Vivace"] = {
253106,
},
["Manta del Mana Tremolante"] = {
253107,
},
["Manta del Mana Villucente"] = {
253108,
},
["Manta del Mana Scintillante"] = {
253109,
},
["Parazoccoli Rinforzati di Monelite"] = {
253110,
267557,
267558,
286015,
286016,
},
["Staffe Rinforzate di Monelite"] = {
253112,
267559,
267560,
286017,
286018,
},
["Scudo Rinforzato di Monelite"] = {
253113,
},
["Scudo di Tempestacciaio"] = {
253116,
253117,
253118,
},
["Cinturone Rinforzato"] = {
253119,
332618,
},
["Ricombinatore Magnetico"] = {
253122,
},
["Sciabola Rinforzata di Monelite"] = {
253125,
},
["9.0 Blacksmithing - Modified Crafting Reagent 02"] = {
253129,
},
["Sfondaponte Rinforzato di Monelite"] = {
253132,
},
["Spadone Rinforzato di Monelite"] = {
253135,
},
["Daga Rinforzata di Monelite"] = {
253138,
},
["Guisarma Rinforzata di Monelite"] = {
253141,
},
["Lama Incantata del Combattente Onorevole"] = {
253144,
253149,
256786,
},
["Martello da Forgiatore Khaz'goriano"] = {
253145,
},
["Correttore d'Assetto di Precisione"] = {
253150,
253151,
253152,
},
["Pugnale di Tempestacciaio"] = {
253156,
253157,
253158,
},
["Lancia di Tempestacciaio"] = {
253159,
253160,
253161,
},
["Pettorale Corazzato Rinforzato di Monelite"] = {
253162,
},
["Stivali Rinforzati di Monelite"] = {
253165,
},
["Guanti Lunghi Rinforzati di Monelite"] = {
253168,
},
["Elmo Rinforzato di Monelite"] = {
253171,
},
["Gambiere Rinforzate di Monelite"] = {
253174,
},
["Paraspalle Rinforzati di Monelite"] = {
253177,
},
["Cintura Foderata Rinforzata di Monelite"] = {
253180,
},
["Bracciali Foderati Rinforzati di Monelite"] = {
253183,
},
["Gambali Foderati di Tempestacciaio"] = {
253186,
},
["Gambali Foderati di Tempestacciaio Infusi"] = {
253187,
},
["Gambali Foderati di Tempestacciaio Blasonati"] = {
253188,
},
["Patto delle Shivarra"] = {
253189,
253203,
},
["Cinturone di Tempestacciaio"] = {
253190,
},
["Cinturone di Tempestacciaio Infuso"] = {
253191,
},
["Cinturone di Tempestacciaio Blasonato"] = {
253192,
},
["Chiusura Varchi"] = {
253198,
253199,
},
["Telebomba Gnomesca"] = {
253200,
},
["Khaz'gorian Hammer - Repair"] = {
253201,
},
["Artiglio dei Cieli Arrabbiato"] = {
253204,
},
["Khaz'gorian Hammer - Aura"] = {
253205,
},
["Ping Priestess"] = {
253208,
253209,
253212,
},
["Consumo Fiamma"] = {
253211,
444088,
444089,
445495,
},
["Atterraggio Esoscheletro da Battaglia"] = {
253214,
253832,
},
["Pirolampo"] = {
253217,
},
["Potenziamento Effige"] = {
253223,
},
["Al Coperto"] = {
253226,
327177,
330891,
},
["Trasformazione di Alleria"] = {
253233,
253234,
},
["Evocazione: Majo"] = {
253237,
},
["Assalto Impietoso"] = {
253239,
253279,
344956,
344957,
409983,
},
["Prototipo del Decimatore Personale"] = {
253242,
253243,
255629,
},
["Evocazione: Joma"] = {
253247,
},
["Bombardamento della Legione"] = {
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
["Imbobinamento"] = {
253249,
253270,
454445,
1216089,
},
["Applicazione Copertura Nucleo della Matrice"] = {
253250,
},
["Rimozione Copertura Nucleo della Matrice"] = {
253252,
},
["Detonazione Artica"] = {
253257,
420171,
},
["Vitalità Riverberante"] = {
253258,
},
["Ciclo della Legione"] = {
253259,
253260,
},
["Fervore della Legione"] = {
253261,
},
["Espansione Mentale"] = {
253262,
},
["Rupturing Singularity Stalker Visual"] = {
253267,
},
["Ciclo di Retroazione"] = {
253268,
253269,
405633,
1270061,
1270062,
1270064,
},
["Paura di Poz'ga"] = {
253271,
253272,
},
["Chiave di Tarratus"] = {
253282,
255924,
256046,
256092,
},
["Agonia Ristoratrice"] = {
253284,
255980,
255981,
},
["Precisione del Sommo Padre"] = {
253285,
253287,
253288,
255932,
},
["A Cavallo di Majo"] = {
253294,
},
["Board Vehicle - Trip 002"] = {
253298,
},
["Pensatore Veloce"] = {
253299,
},
["Teleport Visuals"] = {
253303,
},
["Corruzione di Shatug"] = {
253304,
253307,
},
["Fiamme di F'harg"] = {
253305,
253308,
},
["Scossa Fulminante"] = {
253309,
256067,
302274,
381816,
381817,
},
["Accensione Mine"] = {
253310,
253320,
253321,
253322,
256025,
},
["Harpoon Jab Visual"] = {
253319,
},
["Eco di Gorshalach"] = {
253326,
253327,
255672,
256647,
},
["Eredità di Gorshalach"] = {
253329,
255673,
255987,
},
["Scudo del Difensore"] = {
253331,
},
["Deposito di Monelite"] = {
253333,
253334,
253335,
},
["Deposito di Argento della Tempesta"] = {
253336,
253337,
253338,
},
["Deposito di Platino"] = {
253339,
253340,
253341,
},
["Vena di Monelite"] = {
253342,
253343,
253344,
},
["Vena di Argento della Tempesta"] = {
253345,
253346,
253347,
},
["Tecnica d'Estrazione: Deposito di Monelite (Grado 1)"] = {
253349,
},
["Tecnica d'Estrazione: Deposito di Monelite (Grado 2)"] = {
253350,
},
["Tecnica d'Estrazione: Deposito di Monelite (Grado 3)"] = {
253351,
},
["Tecnica d'Estrazione: Deposito di Argento della Tempesta (Grado 1)"] = {
253352,
},
["Tecnica d'Estrazione: Deposito di Argento della Tempesta (Grado 2)"] = {
253353,
},
["Tecnica d'Estrazione: Deposito di Argento della Tempesta (Grado 3)"] = {
253354,
},
["Tecnica d'Estrazione: Deposito di Platino (Grado 1)"] = {
253355,
},
["Tecnica d'Estrazione: Deposito di Platino (Grado 2)"] = {
253356,
},
["Tecnica d'Estrazione: Deposito di Platino (Grado 3)"] = {
253357,
},
["Tecnica d'Estrazione: Vena di Monelite (Grado 1)"] = {
253358,
},
["Tecnica d'Estrazione: Vena di Monelite (Grado 2)"] = {
253359,
},
["Tecnica d'Estrazione: Vena di Monelite (Grado 3)"] = {
253360,
},
["Tecnica d'Estrazione: Vena di Argento della Tempesta (Grado 1)"] = {
253361,
},
["Tecnica d'Estrazione: Vena di Argento della Tempesta (Grado 2)"] = {
253362,
},
["Tecnica d'Estrazione: Vena di Argento della Tempesta (Grado 3)"] = {
253363,
},
["Equipaggiamento di Krokuun"] = {
253365,
},
["Spire di Devastazione"] = {
253367,
},
["Missioni di Krokuun"] = {
253368,
},
["Equipaggiamento di Eredath"] = {
253369,
},
["Missioni di Eredath"] = {
253370,
},
["Costruzione Diga di Rocciarossa"] = {
253373,
},
["Teletrasporto: Vilsegugi di Sargeras"] = {
253374,
},
["Equipaggiamento dei Forgialuce"] = {
253375,
},
["Missioni dei Forgialuce"] = {
253376,
},
["Teletrasporto: Concilio di Guerra"] = {
253377,
},
["Teletrasporto: Guardiana dei Portali Hasabel"] = {
253378,
},
["Teletrasporto: Eonar"] = {
253379,
},
["Teletrasporto: Imonar il Cacciatore d'Anime"] = {
253380,
},
["Maestro delle Rune"] = {
253381,
},
["Veterano di Guerra"] = {
253382,
},
["Lama Bilanciata"] = {
253383,
347227,
},
["Cancel Psychic Assault"] = {
253386,
},
["Maledizione di Jani"] = {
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
273416,
},
["L'Immenso"] = {
253394,
253395,
268258,
268259,
275637,
},
["Comunione con Jani"] = {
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
["Morso di Nokano"] = {
253398,
},
["Cascata di Morte"] = {
253401,
253402,
253403,
253404,
},
["Prosciugamento Essenza Titanica"] = {
253405,
},
["Distrutto"] = {
253406,
377941,
390443,
438437,
447513,
},
["Dislocatore Forgialuce: Campi Infranti"] = {
253409,
},
["Dislocatore Forgialuce: Distese degli Antoran"] = {
253410,
},
["Eonar Cosmetic Globe"] = {
253411,
},
["Dislocatore Forgialuce: Promontorio della Luce"] = {
253412,
},
["Dislocatore Forgialuce: Covo Velato"] = {
253413,
},
["Curse of Jani Wrap Up"] = {
253414,
253415,
268292,
268293,
},
["Oloproiettore"] = {
253416,
253435,
},
["Ping Dog to Fetch"] = {
253419,
},
["Teletrasporto: Kin'garoth"] = {
253421,
},
["Teletrasporto: Congrega delle Shivarra"] = {
253422,
},
["Teletrasporto: Varimathras"] = {
253423,
},
["Teletrasporto: Aggramar"] = {
253424,
},
["Teletrasporto: Argus il Distruttore"] = {
253425,
},
["Cancel Aggramar Boss Approach"] = {
253426,
},
["Muro di Ferro"] = {
253428,
274684,
},
["Impulso Fulminante"] = {
253429,
253520,
253538,
},
["Corruzione di Massa"] = {
253431,
},
["Risvegliato"] = {
253434,
256049,
365575,
375476,
392453,
},
["Preghiere Esaudite"] = {
253437,
391387,
394289,
},
["Cosmetic Life Beam"] = {
253438,
},
["Creazione Generatore di Portali del Calcafatuo"] = {
253439,
},
["Invio Ombre"] = {
253440,
},
["Speranza Perpetua"] = {
253443,
},
["Nebbia Quieta"] = {
253448,
},
["Throw Bolas Visual"] = {
253495,
},
["Avviso: Sono un Giocatore, Seguimi"] = {
253496,
},
["Evocazione: Ser Kennings"] = {
253497,
},
["Stile"] = {
253498,
331191,
333755,
},
["Communing with Jani Clean-up"] = {
253499,
262170,
262203,
262410,
262564,
262919,
262921,
262934,
262935,
262955,
262956,
262973,
262974,
262979,
262981,
262999,
266125,
266126,
266166,
266168,
266194,
266196,
266284,
268284,
},
["Evocazione: Cooper"] = {
253500,
284350,
},
["Kennings è Vicino"] = {
253501,
},
["Raffica di Colpi dell'Assassino"] = {
253502,
},
["Potenziamento Branco da Guerra"] = {
253507,
},
["Parola di Guarigione"] = {
253512,
253517,
278645,
},
["Esamorso"] = {
253516,
},
["Sonno del Trogg"] = {
253518,
},
["Teletrasporto: Antorus, il Trono Infuocato"] = {
253524,
},
["Colpo del Vigilante"] = {
253527,
},
["Muro del Difensore"] = {
253528,
253535,
},
["Reverse Cast Ride Cooper"] = {
253529,
},
["Evocazione: Spirito del Guerriero"] = {
253532,
},
["Summon Corruption Target - War Side"] = {
253533,
},
["Bombardamento Infernale"] = {
253537,
253541,
253542,
253543,
253559,
253560,
253561,
},
["Horse Show Master Aura"] = {
253540,
},
["Manto di Bwonsamdi"] = {
253544,
253548,
},
["Rovina Potenziata"] = {
253545,
253554,
},
["Punti Bersaglio Gnoll"] = {
253551,
253591,
},
["General Trigger 11"] = {
253555,
263800,
281053,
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
["Stella della Rovina"] = {
253563,
253568,
253571,
},
["Evocazione: Bella"] = {
253565,
253720,
},
["Trasporto Cappelle di Spore"] = {
253566,
},
["Trattativa"] = {
253567,
},
["Granulo di Potere Titanico"] = {
253569,
253580,
},
["Interazione di Classe"] = {
253572,
},
["Spore Stalk Interaction"] = {
253573,
},
["Rotolamento Ranishu"] = {
253574,
262456,
},
["Pelliccia Rigenerativa"] = {
253575,
},
["Evocazione: Spirito dell'Accolito"] = {
253576,
},
["Summon Corruption Target - Caster Side"] = {
253577,
},
["Incantamento del Fuoco"] = {
253582,
253583,
253654,
253664,
},
["Copy Cosmetic Life Beam"] = {
253585,
},
["Offerte di Jorak"] = {
253587,
},
["Apparizione Ologramma"] = {
253589,
},
["Morte Raggelante"] = {
253590,
},
["Assalto Inesorabile"] = {
253593,
253594,
253595,
253597,
281043,
},
["Morte di Magura"] = {
253596,
},
["Vilpermeazione"] = {
253602,
},
["Attivazione Impresa"] = {
253604,
},
["Colonna di Vilfuoco"] = {
253606,
},
["Argus Dungeon WQ Dungeon Creature Intro 01"] = {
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
["Teletrasporto: Legione in Marcia"] = {
253636,
},
["Alamagica Violacea"] = {
253639,
},
["Hanging Fiend Trigger"] = {
253642,
253732,
},
["Lancio Sblocco Scenario"] = {
253643,
253751,
255266,
273325,
274462,
279743,
279815,
},
["Teletrasporto Personaggi: Superficie di Eredath"] = {
253646,
254212,
254899,
},
["Dita Inquietanti"] = {
253656,
},
["Sensazione Inquietante"] = {
253657,
},
["Lightly Roasted Cleanup"] = {
253658,
},
["Inizio Spettacolo"] = {
253659,
},
["Masticatore Dentebilioso"] = {
253660,
},
["Faucischiave Cremisi"] = {
253661,
},
["Sputacido"] = {
253662,
},
["Chiusura Fessura"] = {
253663,
364952,
},
["Summon P Vis Vehicle"] = {
253668,
255337,
},
["Despawn Ping"] = {
253670,
275248,
},
["Glifo - Tortura"] = {
253699,
},
["Scalatore d'Ossa"] = {
253702,
},
["Esilio Araldo della Rovina"] = {
253706,
253707,
253727,
},
["Vincoli della Tortura"] = {
253708,
},
["Ortica di Stagno"] = {
253711,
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
["Baluardo di Juju"] = {
253721,
258653,
268931,
},
["Punteggio Cavaliere"] = {
253722,
},
["Evocazione: Bersaglio Gnoll"] = {
253726,
},
["Gelointenso"] = {
253730,
256537,
},
["Senno di Poi"] = {
253733,
},
["Scivolata Dimensionale"] = {
253736,
253737,
253739,
254063,
347407,
347408,
347410,
347773,
},
["Runa del Rituale Oscuro 1"] = {
253740,
},
["Hanging Fiend Cosmetic"] = {
253741,
253742,
},
["Runa del Rituale Oscuro 2"] = {
253743,
},
["Runa del Rituale Oscuro 3"] = {
253744,
},
["Evocazione di Massa: Bersagli Gnoll"] = {
253746,
},
["Lancio Ciottolo"] = {
253749,
},
["Senso di Terrore"] = {
253752,
253753,
253757,
253759,
258018,
},
["Globo della Vita"] = {
253754,
254155,
254156,
254157,
254158,
},
["Talk Blocker"] = {
253762,
},
["000"] = {
253764,
},
["Discorso di Akunda"] = {
253770,
},
["Controllo Attivo 1"] = {
253775,
},
["Controllo Inattivo 1"] = {
253779,
},
["Controllo Attivo 2"] = {
253780,
},
["Controllo Attivo 3"] = {
253781,
},
["Controllo Inattivo 2"] = {
253782,
},
["Controllo Inattivo 3"] = {
253783,
},
["Camuffamento da Collezionista Drachilingua"] = {
253784,
},
["Minitron"] = {
253788,
},
["Danza nel vuoto"] = {
253789,
},
["Esperimento Scartato"] = {
253790,
},
["Artiglio del Vuoto"] = {
253793,
253797,
467908,
},
["Permanent Feign Death (SitGround, Untrackable, Immune)"] = {
253798,
},
["Tremafauci"] = {
253799,
},
["Cacciatore del Vuoto"] = {
253802,
1215372,
},
["Flusso del Sangue"] = {
253803,
},
["Sorella della Covata del Crepuscolo"] = {
253805,
},
["Abbraccio del Vuoto"] = {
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
["Flusso Vincolato"] = {
253809,
},
["Servitore Senzavolto"] = {
253813,
},
["Invocazione della Tempesta"] = {
253815,
},
["Principe Zefirian"] = {
253816,
},
["Brezzolo"] = {
253818,
},
["Cambiamento Ombroso"] = {
253819,
253825,
253826,
1290152,
},
["Folgore Rovente"] = {
253827,
269889,
269891,
},
["Richiamo Completo da Battaglia"] = {
253829,
253830,
253935,
253936,
},
["Cook-Cook"] = {
253831,
},
["Fine del Crepuscolo"] = {
253849,
253850,
},
["Corno da Battaglia della Montagna"] = {
253855,
253908,
272923,
},
["Kill Credit: Enter The Eternal Spring"] = {
253856,
},
["Campione della Gara di Mangiata"] = {
253860,
},
["Accusa"] = {
253861,
253864,
323164,
331299,
},
["Re Gnam Gnam"] = {
253863,
},
["ERRORE"] = {
253869,
303103,
303105,
303178,
303181,
},
["Scegli Zannalunga"] = {
253870,
},
["Riparazione Generatore di Portali"] = {
253871,
},
["Tocco di G'huun"] = {
253876,
262972,
},
["Scegli Spezzafiumi"] = {
253878,
},
["Soffio del Rinsecchimento"] = {
253880,
},
["Spirito di Khaz'goroth"] = {
253881,
},
["Dissolve In/Out Test"] = {
253883,
},
["Dono del Cielo"] = {
253884,
257313,
258646,
},
["Sbarramento Debilitante"] = {
253888,
253890,
253891,
},
["Dono del Mare"] = {
253889,
257306,
258647,
},
["Morte di Spezzafiumi"] = {
253892,
},
["Maschera da Ranishu Rubata"] = {
253893,
},
["Fregio dei Redentori di Argus"] = {
253894,
253895,
1249746,
},
["Fregio dell'Armata della Luce"] = {
253896,
253897,
1249734,
},
["Morte di Zannalunga"] = {
253899,
},
["Forza del Mare"] = {
253901,
},
["Forza del Cielo"] = {
253903,
},
["Rebellious Drudge Aura"] = {
253904,
},
["Trigger Drudge"] = {
253905,
254077,
},
["Raffica Invisibile"] = {
253907,
},
["Teletrasporto: Nave di Vishax"] = {
253910,
},
["Teletrasporto: Ritorno dalla Nave di Vishax"] = {
253911,
},
["Mastino Ardente"] = {
253916,
},
["Reclusa Cinertela"] = {
253918,
},
["Distruzione Fauna"] = {
253919,
253920,
253922,
253923,
253943,
253945,
253946,
253959,
},
["Eruttore"] = {
253924,
},
["Pirochela Infernale"] = {
253925,
},
["Sferzamenti Senzavolto"] = {
253926,
},
["Tentacolo Instabile"] = {
253928,
},
["Amalgama della Distruzione"] = {
253929,
},
["Bengala del Vuoto"] = {
253930,
},
["Ritorno all'Oscurità"] = {
253933,
253934,
},
["Segnale Argussiano dei Krokul"] = {
253938,
},
["Spirito di Aman'thul"] = {
253949,
},
["Spirito di Norgannon"] = {
253950,
},
["Spirito di Golganneth"] = {
253951,
},
["Kill Credit: Trial Passed"] = {
253954,
},
["Il Trono Infuocato"] = {
253955,
},
["Uccisione Caprone"] = {
253962,
},
["Hanging Around"] = {
253963,
},
["Eonar Cosmetic Flower Growth"] = {
253964,
},
["Yeti Morto"] = {
253965,
},
["Balzo Spettrale"] = {
253966,
253967,
253968,
},
["Rituale di Vimini"] = {
253970,
},
["Ululato di Terrore"] = {
253971,
},
["Emettitore del Portale Instabile"] = {
253977,
253992,
},
["Catalizzato - Prova di Velocità"] = {
253980,
},
["Bookcase Visual"] = {
253981,
},
["Maschera da Mangiatore di Ranishu"] = {
253986,
},
["Alzare la Polvere"] = {
253988,
253989,
269184,
},
["Ammaliato"] = {
253996,
},
["Nutrimento Re Gnam Gnam"] = {
253998,
254010,
},
["Avviso: Eruzione Fatua"] = {
253999,
},
["Pugnalata Avvelenata"] = {
254011,
},
["Teletrasporto Mascotte: Fogne di Dalaran"] = {
254013,
},
["Annulla Missile"] = {
254019,
},
["Manto Oscurato"] = {
254020,
254021,
},
["Evocazione: Brulicatore Ranishu"] = {
254023,
},
["Kill Credit: Trolls Questioned"] = {
254025,
},
["Creazione Osso di Demonio"] = {
254030,
},
["Creazione Osso di Ur'zul"] = {
254031,
},
["Ondata di Vendetta"] = {
254032,
254034,
254035,
254036,
254038,
},
["Creazione Osso di Imp"] = {
254033,
},
["Creazione Effige d'Ossa"] = {
254037,
},
["Pergamena della Carica Sacra"] = {
254039,
254040,
},
["Benedizione della Protettrice della Vita"] = {
254042,
254097,
},
["Stridio Devastante"] = {
254044,
411309,
},
["Intaglio Barca Giocattolo Vrykul"] = {
254050,
},
["Distruzione della Carica Sacra"] = {
254051,
},
["Rottura Zanna"] = {
254053,
},
["Cappello a Muffin"] = {
254059,
},
["Muffin!"] = {
254060,
254061,
},
["Saprish di Grande Inverno"] = {
254068,
},
["Frantumavile Glorioso"] = {
254069,
},
["Varimathras di Grande Inverno"] = {
254076,
},
["Disgusting Feast Spawn Visual"] = {
254078,
},
["Schiacciamento Ombroso"] = {
254079,
254091,
254092,
272478,
272485,
272488,
},
["Runa degli Augari"] = {
254086,
},
["Conversation: Directions"] = {
254087,
},
["Conversation: Zombies"] = {
254088,
},
["Pelliccia Insanguinata"] = {
254090,
},
["Base del Tentacolo"] = {
254095,
271955,
},
["Madre Rosula Hint Area"] = {
254098,
},
["Evocazione: Bersaglio Zeppelin"] = {
254103,
281187,
},
["Fiasca di Mojo Velenoso"] = {
254104,
},
["Creazione Banchetto Disgustoso"] = {
254105,
},
["Scatola di Entità Corrotte dal Vuoto"] = {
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
["Piazzamento Banchetto Disgustoso"] = {
254108,
},
["Assaggio Banchetto Disgustoso"] = {
254109,
},
["Crogiolo di Lucefatua"] = {
254111,
},
["Spedizione: Seggio del Triumvirato"] = {
254121,
},
["Nube di Confusione"] = {
254122,
254125,
},
["Apparizione Elementali"] = {
254124,
},
["Evocazione Continua: Alleria"] = {
254126,
},
["Pergamena Sigillata"] = {
254129,
},
["Estrazione Intruso"] = {
254130,
254131,
},
["Copertura Passeggero della Capsula"] = {
254132,
},
["Summon Mythic Bats Periodic"] = {
254133,
},
["Mojo Velenoso"] = {
254134,
},
["Evocazione: Seguace Brulicatore Ranishu"] = {
254138,
},
["Ping Threat List"] = {
254139,
256031,
},
["Gran Sacerdotessa Zenja"] = {
254140,
},
["Ping Arkhaan"] = {
254146,
255192,
},
["Cena in Fuga"] = {
254152,
},
["Grizzly Scuoiato"] = {
254159,
},
["Manto degli Echi Arcani Sovraccaricato"] = {
254161,
},
["Costrutto della Protettrice della Vita"] = {
254167,
},
["Evocazione: Lucille"] = {
254171,
},
["Agente dell'Onnisciente"] = {
254174,
},
["Sferzata del Castigo"] = {
254176,
254178,
},
["Pergamena della Combustione"] = {
254180,
254184,
254726,
267321,
270019,
279534,
},
["Pelle Bruciata"] = {
254181,
254183,
},
["Pergamena della Purificazione"] = {
254185,
272476,
},
["Esplosione Rituale del Sangue"] = {
254189,
},
["Trogg Legato"] = {
254193,
},
["Scrutatore Ibrido"] = {
254196,
},
["Marsuul Orfano"] = {
254197,
},
["Drag Trogg Damage"] = {
254205,
},
["Presa del Sangue"] = {
254207,
254241,
254246,
254247,
254248,
},
["Onore ai Caduti"] = {
254208,
},
["Drag Trogg Damage Periodic"] = {
254209,
},
["Benedizione del Virtuoso"] = {
254210,
},
["Boccone Vomitato"] = {
254211,
},
["Balzo Melmoso"] = {
254213,
254215,
254216,
},
["Fuori dal Campo Visivo"] = {
254214,
},
["Pozza Melmosa"] = {
254218,
},
["Contromisure Difensive"] = {
254219,
254221,
},
["Termine Sospensione della Condanna"] = {
254223,
},
["Prole della Luce"] = {
254224,
254226,
398342,
},
["Glifo - Prole della Luce"] = {
254225,
254227,
},
["Genia del Vuoto"] = {
254230,
254232,
254234,
398364,
1244618,
1244619,
},
["Glifo - Genia del Vuoto"] = {
254231,
254233,
},
["Glifo - Assoluzione Oscura"] = {
254236,
254238,
},
["Assoluzione Oscura"] = {
254237,
},
["Fuoco da Campo Cristallino"] = {
254240,
},
["Artiglio Ardente"] = {
254243,
254700,
1254671,
1254672,
},
["Determinato"] = {
254250,
},
["Evocazione: Torga"] = {
254254,
},
["Marsuul Vilartiglio"] = {
254255,
},
["Frantumavile Benedetto"] = {
254258,
},
["Frantumavile Vendicativo"] = {
254259,
},
["Calcarovina Zoccolotetro"] = {
254260,
},
["Frenesia del Terrore"] = {
254263,
},
["Vilentropia"] = {
254265,
},
["Urlo Vorace"] = {
254266,
},
["Spazzata Insanguinata"] = {
254268,
292179,
},
["Vilpianta Sferzante"] = {
254271,
},
["PTR End Game Cheat"] = {
254274,
},
["Sfiati"] = {
254275,
254277,
},
["Fauci Schiavizzatrici"] = {
254278,
},
["Fauci Scheggiate"] = {
254280,
256715,
277309,
453947,
},
["Teletrasporto: Vindicaar su Argus"] = {
254282,
},
["Giara di Mojo"] = {
254283,
},
["Check if part 5 quests have been accepted"] = {
254284,
},
["Vipera all'Assalto"] = {
254285,
},
["Ombra Debilitante"] = {
254286,
},
["Discesa di Vilfuoco"] = {
254292,
},
["Pinnaceleste Docile"] = {
254295,
},
["Pinnaceleste Vilafflitto"] = {
254296,
},
["Manifestazione Ghermitrice"] = {
254297,
},
["Larva della Bile Scavatrice"] = {
254298,
},
["Board Vehicle - Trip 003"] = {
254300,
},
["Check if part 6 quests have been accepted"] = {
254305,
},
["Vilschiacciamento"] = {
254306,
},
["Forza della Montagna"] = {
254308,
437068,
},
["Protezione degli Augari"] = {
254310,
},
["Titans Assemble Movie"] = {
254311,
},
["Event - Frostmange Engaged"] = {
254313,
},
["Aggramar Sconfitto"] = {
254315,
},
["Spider Conversation"] = {
254321,
},
["Soul Transfer Cosmetic"] = {
254322,
},
["Vilaccetta"] = {
254323,
},
["Check if part 7 quests have been accepted"] = {
254324,
},
["Barriera della Morte"] = {
254326,
},
["Difese Perimetrali"] = {
254327,
254331,
254494,
},
["Totem Santificante Piazzato"] = {
254330,
},
["Purezza della Luce"] = {
254332,
},
["Tower Fire Visual"] = {
254336,
},
["Non Cedere il Passo"] = {
254339,
298193,
298197,
298204,
298351,
298352,
299274,
299277,
},
["Balzo su Hir'eek"] = {
254343,
258213,
258217,
259111,
},
["Pietra dell'Anima del Demone"] = {
254344,
},
["Epurazione Sacra"] = {
254345,
254349,
},
["Tomo Nathrezim della Manipolazione"] = {
254346,
},
["Play Scene: Vindicaar Shoots Wall"] = {
254355,
},
["Ju'ngo Area Trigger"] = {
254357,
},
["Pacca a Ju'ngo"] = {
254358,
},
["Tocco del Dio del Sangue"] = {
254359,
},
["Add Spawn"] = {
254363,
},
["Gemma di Controllo Spaccata di Radinax"] = {
254365,
},
["Esplosione di Ju'ngo"] = {
254367,
},
["A Cavallo di Radinax"] = {
254372,
},
["Guglia della Perfidia"] = {
254376,
},
["Detonazione Laser"] = {
254377,
254378,
267896,
267897,
275450,
275451,
275737,
275738,
},
["Esplorazione di Argus"] = {
254390,
},
["Esploratore di Argus"] = {
254392,
1262734,
},
["Sfogo d'Oscurità"] = {
254394,
474104,
474107,
474123,
474519,
1214628,
1214631,
},
["Sbocciatomba"] = {
254395,
},
["Pergamena dell'Eterno Ritorno"] = {
254396,
268031,
},
["Microartiglieria Vilscarica"] = {
254397,
},
["Become Torga"] = {
254401,
},
["Eterno Ritorno"] = {
254404,
},
["Cubo della Scoperta"] = {
254405,
254406,
},
["Major Corrupting Circle Credit"] = {
254407,
},
["Become Baby Torga"] = {
254408,
},
["Amuleto d'Addestramento dei Man'ari"] = {
254409,
},
["Ping Elemental Spawn"] = {
254426,
},
["Transizione Vista Tombale"] = {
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
["Guardia del Vilfuoco"] = {
254448,
},
["Bruciatura Rifornimenti"] = {
254450,
263846,
},
["Fiammata Vorace"] = {
254451,
254452,
254455,
254458,
254459,
254460,
254461,
},
["Fischietto del Maestro di Volo Aggiornato"] = {
254462,
},
["Briglia del Gran Destriero Valoroso"] = {
254465,
254466,
},
["Briglia del Gran Destriero Vendicativo"] = {
254467,
254468,
},
["Briglia del Gran Destriero Vigile"] = {
254469,
254470,
},
["Briglia del Gran Destriero Dorato"] = {
254475,
254476,
},
["Vile Feroce"] = {
254477,
254478,
},
["Runa Rossa del Potere"] = {
254481,
},
["Bottino Rubato"] = {
254484,
},
["Runa Blu del Potere"] = {
254485,
},
["Runa Gialla del Potere"] = {
254486,
},
["Runa Viola del Potere"] = {
254487,
},
["Runa Verde del Potere"] = {
254488,
},
["Runa Arancione del Potere"] = {
254489,
},
["Flight Out of Hir'eek's Lair"] = {
254490,
},
["Minor Corrupting Circle Credit"] = {
254492,
},
["Adoratore di Bwonsamdi Profanato"] = {
254493,
},
["Balzo Temibile"] = {
254496,
254500,
254501,
254502,
},
["Discesa in Picchiata"] = {
254497,
259946,
},
["1Raid Transition 01"] = {
254498,
},
["Raid Transition 02"] = {
254499,
},
["Lancio Sferaluce"] = {
254503,
},
["Ritorno Sferaluce"] = {
254504,
},
["Ritorno a Zo'bal"] = {
254505,
},
["Generatore di Barriere"] = {
254513,
},
["Cannone Nanico"] = {
254516,
},
["Sabbia Luccicante"] = {
254519,
},
["Visione dell'Onnisciente"] = {
254533,
254541,
},
["Benda Benedetta Superiore"] = {
254534,
254535,
},
["Territorio Ostile"] = {
254536,
},
["Spadaluce Spezzata"] = {
254537,
},
["Vendicatore Asceso"] = {
254539,
},
["7.3 Raid - Antorus - Push Loot - Boss 11"] = {
254540,
},
["7.3 Raid - Antorus - Push Loot - Boss 05"] = {
254542,
},
["Irasolare"] = {
254544,
},
["Turbotalbuk"] = {
254545,
},
["Frantumazione Effige"] = {
254551,
},
["Cancel Deathcursed"] = {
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
["Evocazione: Predatore dei Sussurri"] = {
254569,
},
["Guida Bestia da Guerra"] = {
254571,
254832,
},
["Cappello a Scudo dei Murloc"] = {
254572,
},
["Contrizione del Profeta"] = {
254573,
},
["Sigillo del Risveglio"] = {
254576,
},
["Dono del Risoluto"] = {
254584,
254591,
},
["+6 Competenza in Pesca"] = {
254605,
},
["Lenza Antica"] = {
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
["Teletrasporto: Locus dell'Osservatore"] = {
254665,
},
["Teletrasporto: dal Locus dell'Osservatore"] = {
254666,
254669,
},
["Portale: Locus dell'Osservatore"] = {
254667,
},
["Conversazione: Ultima Volta, su Eredath"] = {
254668,
},
["Occhio di Demone Schiacciato"] = {
254670,
},
["Ricordo di Velen: Fuga da Argus"] = {
254671,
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
256642,
256643,
260472,
260613,
},
["Liberazione Manifestazione"] = {
254694,
},
["Fiammata Eterna"] = {
254695,
429032,
},
["Evocazione: Esiliato Sottomesso"] = {
254704,
},
["Dono del Portaluce"] = {
254706,
254707,
},
["Combattente Evocato da Sfondamento di Scudo"] = {
254708,
},
["Nucleo d'Estrazione"] = {
254710,
},
["Assalto Discendente"] = {
254711,
317894,
},
["Fumo dell'Inganno"] = {
254716,
},
["Nova Malfunzionante"] = {
254718,
254719,
},
["Evocazione: Cobra Animamarcia"] = {
254721,
},
["Sintonizzazione Cristallo"] = {
254722,
},
["Fiancheggiamento"] = {
254724,
347225,
351225,
},
["Carica Malfunzionante"] = {
254725,
},
["Sferzata Oscura"] = {
254727,
254728,
254732,
254733,
260256,
317959,
338917,
358836,
365708,
1300708,
1300714,
},
["Mormorii del Reame"] = {
254730,
},
["Cosmetic - Yellow Crystal Cosmetic Aura"] = {
254737,
},
["Carne di Talbuk Fresca"] = {
254742,
},
["Apertura Rocce"] = {
254743,
},
["Rilascio del Vuoto"] = {
254744,
1278148,
},
["Missile del Vuoto Periodico"] = {
254745,
254746,
},
["Imp Ribelle"] = {
254749,
},
["Intercettore V.M.S."] = {
254752,
254753,
},
["Backpack Credit"] = {
254754,
},
["Journal Found Credit"] = {
254755,
},
["Globo delle Comunicazioni della Legione"] = {
254756,
},
["Uuna"] = {
254763,
260548,
260576,
260578,
262319,
},
["Introduzione di Argus"] = {
254765,
},
["Resurrezione di Xe'ra"] = {
254766,
},
["Piccone da Minatore dei Krokul"] = {
254767,
},
["Incontro di Alleria"] = {
254768,
},
["Tell Marcus to Move to Loc B"] = {
254770,
},
["Assalto Riverberante Potenziato"] = {
254795,
},
["Bomba Diabolica Potenziata"] = {
254796,
},
["Polverizzatore Potenziato"] = {
254797,
},
["COSMETIC - Arcane Dissolve Out"] = {
254799,
1244360,
},
["Credit - Trap Sprung"] = {
254804,
},
["Gracchino"] = {
254811,
},
["Piumarina Reale"] = {
254812,
},
["Evocazione: Skipper"] = {
254813,
},
["Liberazione T'paartos"] = {
254814,
254817,
254819,
255084,
255085,
},
["Set ImmuneNPC ON"] = {
254815,
},
["Zanne di Straziabudella"] = {
254818,
},
["Apparizione Elementali della Reliquia"] = {
254821,
},
["Apparizione Reliquia"] = {
254822,
},
["Anime Divoranti"] = {
254824,
},
["Zuppa di Tartaruga al Vapore"] = {
254825,
},
["Stufato di Pinnanera"] = {
254826,
},
["Zuppa di Tofu e Morsicatore"] = {
254827,
},
["Involtini Primavera al Vapore"] = {
254828,
},
["Bistecca Sfrigolante"] = {
254833,
},
["Granchio al Vapore"] = {
254834,
},
["Salmone di Giada Affumicato"] = {
254835,
},
["Costolette Strofinate a Secco"] = {
254837,
},
["Melone della Costa"] = {
254839,
},
["Cobia alla Griglia"] = {
254840,
},
["Risi e Bisi"] = {
254841,
},
["Assortimento di Riso della Costa"] = {
254842,
},
["Ravioli dei Pandaren"] = {
254844,
},
["Selvaggina Arrosto"] = {
254845,
},
["Pescefango Impanato"] = {
254846,
},
["Panino al Pesce"] = {
254849,
},
["Grano di Cuorflorido"] = {
254851,
},
["Spaghetti di Riso \"del Drago di Giada\""] = {
254852,
},
["Secchio di Vongole"] = {
254853,
},
["Calamaro allo Spiedo"] = {
254856,
},
["Kebab di Bruco"] = {
254857,
},
["Spiedino di Blatte"] = {
254859,
},
["Millepiedi in Gelatina"] = {
254861,
},
["Molluschi Impanati"] = {
254862,
},
["Degustazione dei Sethrak"] = {
254863,
},
["Torre di Kebab dei Sethrak"] = {
254865,
},
["Formaggio Stagionato"] = {
254867,
408036,
},
["Funghifjarn Ripieni"] = {
254868,
},
["Bistecca di Manzo"] = {
254870,
},
["Volontà del Tuono"] = {
254871,
},
["Reclutamento Marferreo"] = {
254873,
},
["Possesso Tazza Vuota"] = {
254878,
267324,
},
["Tazza di Grog Acido"] = {
254879,
},
["Dolce Preferito del Capitano"] = {
254881,
},
["Salumi Stagionati"] = {
254882,
},
["Accostamento Delicato"] = {
254883,
},
["Insalata Mista"] = {
254884,
},
["Nocciole Tropicali Miste"] = {
254885,
},
["Pescato Fresco"] = {
254886,
384842,
384847,
384848,
385492,
},
["Coppia di Pinnamozza Chiazzati"] = {
254887,
},
["Persico Laccato"] = {
254888,
},
["Bulbo Oculare Smangiucchiato"] = {
254889,
},
["Tartare di Gusciorosso"] = {
254890,
},
["Secchio di Interiora"] = {
254891,
},
["Tagliere di Formaggi e Frutta"] = {
254892,
},
["Zampa di Ippogrifo Smangiucchiata"] = {
254893,
},
["Piatto di Pollo e Mele"] = {
254894,
},
["Tomahawk Succosa"] = {
254896,
},
["Costolette di Mushan"] = {
254897,
},
["Spuntino da Spiaggia"] = {
254898,
},
["Raid - Aluneth  - 01"] = {
254902,
},
["Raid - Aluneth - 01"] = {
254903,
},
["Rivitalizzazione Obelisco dello Spirito"] = {
254904,
},
["Raid - Aluneth  - 02"] = {
254905,
},
["Raid - Aluneth  - 03"] = {
254906,
},
["Raid - Aluneth  - 04"] = {
254907,
},
["Raid - Aluneth  - 05"] = {
254908,
},
["Raid - Aluneth - 02"] = {
254909,
},
["Raid - Aluneth - 03"] = {
254910,
},
["Raid - Aluneth - 04"] = {
254911,
},
["Raid - Aluneth - 05"] = {
254912,
},
["Morso Triplo"] = {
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
["Mercante di Salsicce Corrotto"] = {
254930,
},
["Protezione degli Spiriti"] = {
254931,
255728,
},
["Cespuglio di Muffabacche"] = {
254936,
},
["Idoneo alla Fase Personale"] = {
254937,
},
["Corda Improvvisata"] = {
254941,
},
["Trappola di Corda"] = {
254942,
254949,
254950,
254951,
254954,
254955,
},
["Ossa Pietrificate"] = {
254945,
},
["Giant Skeleton T-Rex Suicide"] = {
254947,
},
["Costrutto Forgianima"] = {
254958,
254973,
},
["Spruzzo di Monete"] = {
254960,
267138,
},
["Detonazione Arcuata"] = {
254970,
},
["Maestria nel Borseggio"] = {
254975,
},
["Sfera di Fulmini"] = {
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
["Macchina Volante Tascabile"] = {
254977,
},
["Spawn Skeleton - NOT USED"] = {
254984,
},
["Ricompensa Bonus dell'Arena"] = {
254990,
255025,
},
["Testing"] = {
254997,
},
["Vecchia Rotana"] = {
254998,
271238,
},
["Memoria di Zem'lan"] = {
255000,
255027,
},
["Pugnalata Tripla"] = {
255009,
},
["Squamalesta"] = {
255012,
},
["Carry Crate Cosmetic"] = {
255013,
},
["Credit - Jar Found"] = {
255014,
},
["Effetto del Totem dell'Adescamento Magico"] = {
255016,
},
["Scia del Razzo"] = {
255019,
},
["Incenerimento Effige"] = {
255030,
255031,
255033,
255036,
},
["Erbalismo di Kul Tiras"] = {
255035,
265833,
},
["Estrazione di Kul Tiras"] = {
255040,
265852,
},
["Hologram-ify (Blue, 70% Alpha, No Fade In)"] = {
255042,
},
["Richiamo di Zardrax"] = {
255052,
},
["Spezzanemici Potenziato"] = {
255059,
255060,
},
["Tempesta Rovente Potenziata"] = {
255061,
255062,
255063,
},
["Scuoiatura di Kul Tiras"] = {
255065,
265870,
},
["Rilevamento di Kul Tiras"] = {
255066,
},
["Ritorno Rapido"] = {
255067,
255068,
267495,
},
["Creazione Rapida"] = {
255069,
},
["Artigianato di Kul Tiras"] = {
255070,
},
["Suggello del Colpo Critico"] = {
255071,
255086,
255094,
},
["Suggello della Celerità"] = {
255072,
255087,
255095,
},
["Suggello della Maestria"] = {
255073,
255088,
255096,
},
["Suggello della Versatilità"] = {
255074,
255089,
255097,
},
["Patto del Colpo Critico"] = {
255075,
255090,
255098,
},
["Patto della Celerità"] = {
255076,
255091,
255099,
},
["Patto della Maestria"] = {
255077,
255092,
255100,
},
["Patto della Versatilità"] = {
255078,
255093,
255101,
},
["Aura del Vincolo Esterno"] = {
255081,
},
["Scomparsa di Zardrax"] = {
255083,
},
["Arrivo della Paraxis"] = {
255102,
},
["Impeto delle Coste"] = {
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
["Vigore del Nomade"] = {
255114,
},
["Potere Rivelatore"] = {
255121,
255125,
},
["Arancia"] = {
255126,
},
["Torrente degli Elementi"] = {
255129,
255130,
255131,
255150,
267685,
},
["AI Cast - Zem'lan Bone Pile"] = {
255133,
},
["Maledizione del Gigantismo"] = {
255135,
},
["Soul Feast REMOVED"] = {
255136,
},
["Soul Speed REMOVED"] = {
255138,
},
["Reclutamento del Dannato"] = {
255139,
},
["Assalto della Burrasca"] = {
255141,
255142,
255143,
255151,
267612,
},
["Assalti Squarcianti"] = {
255144,
255146,
277312,
277315,
},
["Apertura Cassa degli Augari"] = {
255145,
},
["Campo di Battaglia: Porta Insanguinata"] = {
255154,
},
["Ping Vehicle Units"] = {
255156,
},
["Rimozione Inferno Vudù"] = {
255174,
},
["Forgiatura della Luce"] = {
255191,
},
["Porte Blindate"] = {
255193,
},
["Ping Adds"] = {
255195,
},
["Re dei Pirati Zem'lan"] = {
255196,
},
["Avatar di Aggramar"] = {
255199,
},
["Dono di Aggramar"] = {
255200,
},
["Sacrificio di Aggramar"] = {
255201,
},
["Sacrificio di Jamboya"] = {
255202,
},
["Raccolta del Sangue, Potenziatore Zardrax"] = {
255204,
},
["8.0 Carry Log"] = {
255205,
},
["Punto di Invasione"] = {
255214,
255215,
255216,
255217,
255218,
},
["Battle Scene Static"] = {
255219,
},
["Prosciugamento del Sangue"] = {
255220,
474341,
474343,
1295229,
},
["Dono della Regina"] = {
255227,
278082,
302268,
302269,
302271,
374546,
},
["Metamorfato"] = {
255228,
386368,
393769,
459457,
1259621,
1259622,
1259623,
1259624,
1292634,
1292635,
1292636,
1292637,
1292638,
1292644,
},
["Pelle Riflettente"] = {
255229,
387528,
387529,
},
["Argus Outro"] = {
255233,
255235,
},
["Summon Steed"] = {
255236,
},
["Grog Balordo Rinfrescante"] = {
255243,
},
["Aura Esplosiva"] = {
255250,
},
["F.R.I.T.T.O."] = {
255251,
255252,
255392,
255393,
255394,
},
["Incantesimo del Pipistrello"] = {
255253,
255269,
255297,
},
["Pagaiata Sinistra"] = {
255263,
274493,
},
["Battle Scene War Council Alive"] = {
255264,
},
["Pirate Crew (Bicorne, Blue)"] = {
255267,
},
["Proiezione Filatterio"] = {
255268,
},
["Quartiermastro Tulmac"] = {
255272,
},
["Pirate Captain (Blue)"] = {
255273,
},
["Pirate Crew (Eyepatch)"] = {
255275,
},
["Rabbia Cannibale"] = {
255276,
},
["Pirate Crew (Eyepatch, Left)"] = {
255277,
},
["Dissoluzione di Kel'vax"] = {
255278,
},
["Giro Turbinante"] = {
255279,
255282,
255307,
255308,
337351,
337352,
},
["Pirate First Mate (Blue)"] = {
255280,
},
["Battle Scene War Council Defeated"] = {
255287,
},
["Battle Scene Portal Keeper Defeated"] = {
255291,
},
["Possesso Insegna dei Pirati"] = {
255292,
},
["Vincolato a Bwonsamdi"] = {
255293,
},
["Dissoluzione Seguace di Bwonsamdi"] = {
255295,
},
["Calcio Rotante Volante"] = {
255300,
255303,
255305,
},
["Spargipiaga Accelerato"] = {
255318,
255319,
},
["Self Combat Ping"] = {
255333,
255334,
255340,
},
["Block Ping"] = {
255338,
},
["Grapple Ping"] = {
255339,
},
["AI Cast - Sumber's Totem"] = {
255346,
},
["Brocca"] = {
255351,
},
["Suono"] = {
255362,
334416,
356500,
356502,
356504,
378219,
},
["Ossa Secche Antiche"] = {
255365,
255444,
},
["Sethrak - Combat Ready"] = {
255367,
},
["Evocazione: Dolly"] = {
255368,
},
["Dolly è Vicina"] = {
255369,
},
["Attacco Combattente da Mischia Sethrak"] = {
255370,
},
["Aspetto Terrorizzante"] = {
255371,
282521,
},
["Evocazione: Dot"] = {
255376,
},
["Dot è Vicino"] = {
255377,
},
["Pirata Crew Hippo"] = {
255382,
},
["Maschera Tiki dei Murloc"] = {
255383,
},
["Allenamento Attacco Combattente da Mischia Sethrak"] = {
255385,
},
["Zaino Razzo di Ferriny"] = {
255388,
255389,
},
["Spargipiaga Termoaccelerato"] = {
255395,
255396,
255397,
},
["Granata Organica Ricombinante"] = {
255407,
255408,
255409,
},
["Tiro dell'Uomo di Vimini"] = {
255416,
},
["Bizmo's Bountiful Bag of Bombs Aura"] = {
255417,
},
["Vulnerabilità al Fisico"] = {
255418,
},
["Vulnerabilità al Sacro"] = {
255419,
283476,
},
["Shoot Wickerman Trigger"] = {
255426,
},
["Vulnerabilità all'Ombra"] = {
255430,
283493,
330725,
},
["Vulnerabilità all'Arcano"] = {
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
["Denti Seghettati"] = {
255434,
454587,
},
["Maestro del Grog"] = {
255443,
},
["Credit - large Cairn interact"] = {
255450,
},
["Distruttore di Tempestacciaio Ben Calibrato"] = {
255457,
255458,
255459,
},
["Assalto Ribelle"] = {
255461,
},
["Bouncer Area Trigger"] = {
255462,
},
["Chat Emote Passed Points 0 @ Target"] = {
255466,
},
["Schiacciamento Ragnetto Brulicante"] = {
255469,
403230,
},
["Prole del Sangue"] = {
255470,
263794,
263808,
263809,
1266133,
},
["Rifugio per Famigli Interdimensionale"] = {
255473,
256080,
256082,
256084,
},
["Lame dell'Eterno"] = {
255478,
},
["Nascita nel Sangue"] = {
255479,
},
["Maintain Summon: Flynn Guardian"] = {
255485,
},
["Ping Flynn Guardian"] = {
255487,
},
["Credit - Egg sac interact"] = {
255489,
},
["Avviso: Sono un Giocatore"] = {
255490,
},
["Metagerride di Superficie XA-1000"] = {
255491,
256073,
256074,
256075,
},
["Velocità di Movimento Casuale"] = {
255494,
},
["Ora del Giorno"] = {
255495,
264875,
267914,
267915,
274810,
274811,
274812,
313254,
1231593,
1231596,
1231597,
1231599,
},
["Spada del Cosmo"] = {
255496,
},
["Sbarramento d'Acqua"] = {
255499,
},
["Interazione con Zombi"] = {
255501,
},
["Eruzione Torcia"] = {
255508,
},
["Egg Hatch Spawn In"] = {
255509,
},
["Punti di Invasione Maggiori"] = {
255510,
},
["Presenza di Bwonsamdi"] = {
255512,
275525,
341843,
},
["Schiusa"] = {
255513,
258735,
260901,
264233,
264239,
264240,
266178,
267244,
271815,
273713,
295575,
299400,
311252,
328067,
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
["Rovine di Zo'bal"] = {
255519,
},
["Morte di Kel'vax"] = {
255524,
},
["Somministrazione Tonico"] = {
255525,
},
["Golem Buono"] = {
255527,
},
["Ceppo Rovente"] = {
255528,
255530,
},
["Golem Cattivo"] = {
255531,
},
["Potere di Zardrax Espulso"] = {
255532,
},
["Moschetto di Scarto Splendente"] = {
255538,
255539,
},
["Canalizzazione Vento"] = {
255540,
},
["Ripristino Forma Celere"] = {
255543,
287120,
},
["Check For Players [DNT]"] = {
255547,
},
["Taglio Corda"] = {
255548,
},
["Corda Pesante"] = {
255561,
255562,
255563,
255564,
272520,
272840,
284448,
},
["Carica Frenetica"] = {
255567,
265541,
299914,
299915,
299917,
300550,
333276,
357512,
},
["Coda Sferzante"] = {
255569,
},
["Kill Credit: Speak to Vorrik"] = {
255570,
},
["Clonazione Personaggio"] = {
255571,
255572,
255573,
262594,
342876,
},
["Ingresso nell'Uomo di Vimini"] = {
255578,
255621,
},
["Artigli Dorati"] = {
255579,
255581,
},
["Oro Fuso"] = {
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
["Fischietto Teschio dei Rastari"] = {
255588,
256090,
263018,
263597,
263598,
},
["Vincolamento Spirito"] = {
255589,
375751,
1263634,
},
["Apparizione Monocolo"] = {
255590,
},
["Cielo e Mare"] = {
255594,
},
["Temp"] = {
255596,
},
["Barricata Distrutta"] = {
255598,
315432,
},
["Morso Marcio"] = {
255599,
},
["Boss Emote Passed Points 0 @ Target"] = {
255600,
},
["Stritolatura"] = {
255608,
},
["Assalto Isolato"] = {
255609,
},
["Risonatore della Vitalità"] = {
255613,
},
["Morso della Mangusta"] = {
255616,
259387,
265888,
265893,
282222,
},
["Torrente Fulminante"] = {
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
["Calderone d'Oro Corrotto dal Sangue"] = {
255619,
255842,
},
["Eruzione Putrescente"] = {
255620,
255626,
},
["Utilizzo Emote"] = {
255623,
},
["Sparizione Clone"] = {
255624,
279915,
342877,
},
["Ira di Lei Shen"] = {
255625,
},
["Affondo Penetrante"] = {
255627,
271841,
},
["Assalti Focalizzati"] = {
255628,
255632,
384760,
},
["Detonazione Tonante"] = {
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
280380,
280383,
280384,
281100,
386410,
389313,
390745,
},
["Tuono Condensato"] = {
255631,
},
["Utilizzo Balsamo"] = {
255633,
},
["Presa Caduta"] = {
255634,
255635,
255636,
255637,
391049,
},
["Ira di Golganneth"] = {
255646,
255648,
255683,
255684,
256674,
},
["Forgia di Luce"] = {
255650,
259930,
},
["Provvidenza Sacra"] = {
255651,
},
["Dottrina della Luce"] = {
255652,
256896,
},
["Orgoglio dei Corno Ferreo"] = {
255655,
},
["Il Risparmio è il Miglior Guadagno"] = {
255656,
258851,
},
["Permesso di Scappare"] = {
255657,
414042,
},
["Familiarità: Montagne"] = {
255658,
},
["Robustezza Tenace"] = {
255659,
},
["Grimorio Postale"] = {
255661,
},
["Storia Antica"] = {
255663,
},
["Affinità Magica"] = {
255665,
},
["Connessione Eterea"] = {
255667,
},
["Brivido della Notte"] = {
255668,
},
["Abbraccio Entropico"] = {
255669,
256374,
259756,
259760,
470224,
1270087,
},
["Quiete Sovrannaturale"] = {
255670,
},
["Pistola di Fuoco"] = {
255676,
271740,
278157,
},
["Focus Cacciatore -40%"] = {
255677,
},
["Nota della Rottura"] = {
255680,
},
["Credit - Seething Cache"] = {
255681,
},
["Ping String ID"] = {
255682,
264756,
271308,
272101,
273039,
274370,
275321,
277229,
277230,
277231,
280495,
287516,
},
["Supporto di Zona - Tutte le Zone/Controllo Attivazione Edificio"] = {
255686,
},
["Getto Vigoroso"] = {
255687,
},
["Spell Vis Debug"] = {
255694,
},
["Stallone Marino"] = {
255695,
},
["Devasauro Dorato"] = {
255696,
},
["Espulsione Vermi"] = {
255697,
},
["Esplosione Destriero delle Sabbie"] = {
255698,
},
["Tarta"] = {
255702,
},
["Evocazione: Destriero delle Sabbie"] = {
255703,
},
["Credit - Wicker Man Charmed"] = {
255707,
},
["Spawn Incited Sandcharger"] = {
255708,
},
["Ondata Travolgente"] = {
255709,
},
["Pronto"] = {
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
["Evocazione: Succhiamente"] = {
255721,
},
["Cura in Ginocchio"] = {
255727,
272673,
307389,
},
["Force Driver to Switch to Seat 2"] = {
255734,
},
["Schiacciamento Alveare"] = {
255735,
312484,
},
["Riflesso Infuocato"] = {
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
["Brutalità della Legione"] = {
255742,
},
["Dissoluzione Dissacrazione"] = {
255743,
},
["Astio della Legione"] = {
255744,
},
["Artiglio Velenoso"] = {
255745,
255750,
1317308,
},
["Force Driver to Abandon Vehicle"] = {
255748,
},
["Torrente Lamentoso"] = {
255751,
255752,
255753,
},
["Cosmetic - WASit02 and Drink Breakable"] = {
255756,
},
["Cosmetic - Vile Corruption Burst"] = {
255757,
},
["Sputo di Naja"] = {
255759,
},
["Tornado Distruttivo"] = {
255763,
255764,
},
["Invocazione del tuono"] = {
255765,
},
["Presa di G'huun"] = {
255767,
},
["Creazione Legna +50"] = {
255774,
},
["Creazione Ferro +50"] = {
255786,
},
["Cadavere Deturpato"] = {
255789,
255791,
255961,
255963,
290737,
},
["Rinnovo della Fenice"] = {
255797,
255798,
},
["Anchor Me"] = {
255801,
},
["Necropolis Ghost Scene"] = {
255807,
},
["Siren Chooser"] = {
255808,
},
["Manata Squarciante"] = {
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
["Rabbia del Fanatico"] = {
255824,
},
["Visione Elementale"] = {
255825,
},
["Schiacciato!"] = {
255828,
255833,
460430,
460643,
463539,
465611,
},
["Diario di Rakera"] = {
255829,
},
["Armatura Eterea"] = {
255840,
},
["Baluardo del Sole"] = {
255841,
},
["Pacca a G'huun"] = {
255850,
},
["Butcher Torga"] = {
255853,
},
["Nullification Totem Periodic"] = {
255862,
},
["Totem della Nullificazione"] = {
255863,
255876,
},
["Evocazione: Brannon"] = {
255864,
},
["Divoramento Crog"] = {
255865,
1229945,
},
["Nullification Totem Aura Credit"] = {
255866,
},
["Trigger A"] = {
255871,
},
["Trigger B"] = {
255872,
},
["Trigger C"] = {
255873,
},
["Kill Credit: Tortollan Freed"] = {
255874,
},
["Kill Credit: Ranishu Food"] = {
255877,
},
["Koloa Cage Accept"] = {
255885,
},
["Piuma della Fenice"] = {
255891,
},
["Storiografo 1"] = {
255892,
},
["Rimozione Storiografo 1"] = {
255896,
},
["Prigioniero Sethrak"] = {
255900,
255902,
},
["Vulnerabilità Pungente"] = {
255909,
},
["Utilizzo Antidoto"] = {
255911,
},
["Guardia 1"] = {
255912,
},
["Rimozione Guardia 1"] = {
255913,
},
["Guardia 2"] = {
255922,
},
["Rimozione Guardia 2"] = {
255923,
},
["Rituale Vudù"] = {
255934,
255943,
258727,
},
["Potere Cosmico"] = {
255935,
364821,
431125,
1240158,
},
["Incantamento Cintura - Proiettore Olografico Orrorifico"] = {
255936,
269205,
},
["Incantamento Cintura - Amplificatore Spaziale Personale"] = {
255940,
269208,
},
["Messaggio di Illidan"] = {
255942,
},
["Personal Clone Despawn"] = {
255944,
255950,
},
["Liberazione Drekal"] = {
255947,
},
["Carrrica"] = {
255952,
258773,
268718,
},
["Amplificatore Spaziale Personale"] = {
255974,
},
["Furto Monile"] = {
255977,
337356,
},
["Bagliore Pallido"] = {
255978,
265346,
},
["Posizionamento Teschio"] = {
255997,
},
["Bombardamento Vile"] = {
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
["Trasformazione Troll del Sangue"] = {
256002,
256004,
256024,
276772,
},
["Veleno dei Cacciatori del Sangue"] = {
256003,
},
["Cristallo di Illidan"] = {
256006,
256012,
256015,
},
["Elettromotivatore per Cavalcature"] = {
256008,
256070,
256071,
256072,
},
["Globo di Cenerfiamma"] = {
256009,
256019,
256022,
},
["Anim Replacement: 1H to 1H Pierce"] = {
256013,
},
["Rivestimento Vile"] = {
256016,
257274,
278994,
},
["Conversation: Heart of Sethraliss"] = {
256027,
},
["Arrivo della Flotta"] = {
256032,
256033,
256081,
},
["Gioia!"] = {
256043,
},
["Trigger Poop"] = {
256052,
},
["Pallabomba d'Azerite"] = {
256054,
},
["Apparizione Pappagallo"] = {
256056,
},
["Accensione Incrociata"] = {
256057,
256078,
256079,
256083,
265161,
},
["Risucchio Vampirico"] = {
256058,
330387,
},
["Miscela Rigenerante"] = {
256060,
256064,
263274,
263292,
263296,
263297,
},
["Cavalcalupi dell'Orda"] = {
256063,
281590,
},
["Richiamo degli Spiriti"] = {
256086,
275555,
},
["AI Cast - Goldtusk Visions"] = {
256093,
},
["AI Cast - Goldtusk Visions (After Quest)"] = {
256094,
},
["Sciamano dell'Orda"] = {
256097,
281589,
},
["Back to Work"] = {
256100,
},
["Viceroy Nezhar Death Transform [DNT]"] = {
256104,
},
["Tiro Polverizzante d'Azerite"] = {
256106,
256107,
},
["Tiro Punta di Lancia"] = {
256108,
},
["Aeroscafo Xiwyllag"] = {
256123,
},
["Scarica di Cantafiori"] = {
256127,
},
["Carry Crate (Zandalari) With Kneeling"] = {
256129,
},
["Carry Crate Stack (Zandalari) With Kneeling"] = {
256130,
},
["Motore Supercaricato"] = {
256132,
},
["Pozione della Rapidità Fantasmatica"] = {
256133,
307501,
},
["Pozione della Purezza Spirituale"] = {
256134,
307199,
},
["Assalto Fervente"] = {
256138,
},
["Don't See Jo'Chunga"] = {
256139,
},
["Cancel Don't See Jo'Chunga"] = {
256140,
},
["Conversation: Confront Jakra'zet"] = {
256141,
},
["Coperto di Miele"] = {
256142,
286351,
},
["Dissoluzione Camuffamento"] = {
256150,
256152,
256168,
309749,
339783,
},
["Riarrangiatore Stilistico Portatile"] = {
256153,
256154,
256155,
256156,
270274,
},
["Drekal Affrontato"] = {
256157,
},
["Carry Barrel (Zandalari) With Kneeling"] = {
256160,
},
["Azerite Fiammeggiante"] = {
256163,
256493,
270882,
},
["Evocazione: Guardia di Spade Tarkaj"] = {
256166,
},
["Offerta di Acqua"] = {
256172,
},
["AI Cast - Give Water"] = {
256173,
},
["Liberazione..."] = {
256174,
258544,
408028,
},
["Offerta di Bende"] = {
256175,
},
["AI Cast - Give Bandages"] = {
256176,
},
["AI Cast - Give Food"] = {
256178,
},
["Offerta di Letto"] = {
256179,
},
["AI Cast - Offer Bed"] = {
256180,
},
["Gancio Retrattile"] = {
256188,
},
["Birra Chiara del Morto"] = {
256190,
},
["Latte di Capra"] = {
256192,
},
["Latte di Capra in una Tazza a Teschio"] = {
256195,
},
["Void Hands Cosmetic"] = {
256197,
},
["Proiettili d'Azerite: Incendiari"] = {
256198,
},
["Proiettili d'Azerite: Esplosivi"] = {
256199,
},
["Veleno Fermacuori"] = {
256200,
256211,
256474,
263116,
472895,
},
["Zaino a Reazione"] = {
256205,
322353,
326791,
326793,
329046,
329047,
448487,
},
["Mangiatore Disattento"] = {
256210,
},
["Schieramento Barile"] = {
256212,
},
["Granpestatura di Baccello Fluviale"] = {
256217,
},
["Granpestatura di Muschio Stellare"] = {
256218,
},
["Granpestatura di Morso di Akunda"] = {
256219,
},
["Granpestatura di Bacio dell'Inverno"] = {
256220,
},
["Granpestatura di Polline di Sirena"] = {
256221,
},
["Belato"] = {
256222,
275569,
},
["Granpestatura di Stelo Marino"] = {
256223,
},
["Codice della Mente Quieta"] = {
256229,
256230,
256232,
256233,
256234,
},
["Tomo della Mente Quieta"] = {
256231,
256235,
256236,
256237,
},
["Carta di Lunacupa Battagliera"] = {
256245,
256246,
278527,
},
["Vaso Inciso del Misticismo"] = {
256247,
256248,
256249,
},
["Bastone dell'Alacrità con Viridio"] = {
256253,
},
["Bastone dell'Intuizione con Rubellite"] = {
256254,
},
["Bastone dell'Alacrità con Laribolo"] = {
256255,
256256,
256257,
},
["Bastone dell'Intuizione con Diamante Scarlatto"] = {
256258,
256259,
256260,
},
["Vista Malefica"] = {
256274,
},
["Contratto - Ammiragliato dei Marefiero"] = {
256275,
256276,
256277,
256434,
},
["Contratto - Ordine delle Braci"] = {
256278,
256279,
256280,
256451,
},
["Contratto - Destatempesta"] = {
256281,
256282,
256283,
256452,
},
["Contratto - Impero degli Zandalari"] = {
256284,
256285,
256286,
256453,
},
["Contratto - Spedizione di Talanji"] = {
256287,
256288,
256289,
256455,
},
["Contratto - Voldunai"] = {
256290,
256291,
256293,
256456,
},
["Contratto - Cercatori Tortolliani"] = {
256294,
256295,
256296,
256459,
},
["Contratto - Campioni di Azeroth"] = {
256297,
256298,
256299,
256460,
},
["Penna Rosso Sangue di Lana'thel"] = {
256301,
},
["Runa Vantus - Uldir"] = {
256302,
256303,
256304,
256305,
},
["Granpestatura di Alga d'Ancora"] = {
256308,
},
["Taglio della Salute"] = {
256309,
},
["Pergamena del Rovesciamento"] = {
256310,
},
["Assalto Uncinato"] = {
256314,
},
["Furia di Hir'eek"] = {
256316,
256328,
256530,
256531,
256917,
},
["Tamburo Instabile"] = {
256317,
256318,
256319,
},
["Ventre Indurito"] = {
256320,
256670,
},
["Rasatura"] = {
256323,
317205,
},
["Check if Q48800 and Q49078 are completed"] = {
256326,
},
["The Coup"] = {
256332,
256345,
279079,
279082,
},
["Dono della Protettrice della Vita"] = {
256338,
256351,
257619,
261239,
467892,
},
["Carapace Chiodato"] = {
256339,
256340,
},
["Within Blood Pool"] = {
256341,
},
["Pacca a Jo'chunga"] = {
256348,
},
["Hir'eek Ride"] = {
256352,
256353,
},
["Dinoficazione Maggiore"] = {
256354,
},
["Masticamento Malvagio"] = {
256355,
392006,
444972,
465820,
},
["Lancio dello Squalo"] = {
256358,
256420,
256424,
256477,
256584,
},
["Objective Complete: Have Drink"] = {
256360,
},
["Pugno dello Squalificatore"] = {
256363,
},
["Pugnalata di Veleno"] = {
256364,
256367,
},
["Guida Squalo a Destra"] = {
256368,
},
["Hir'eek Diving Vehicle"] = {
256373,
},
["Dinoficazione Minore"] = {
256384,
},
["Giardini del Tempio"] = {
256385,
256386,
},
["Zoccolata Maledetta"] = {
256387,
288502,
},
["Sequenza di Inizializzazione"] = {
256388,
256397,
258029,
},
["Conversation: The Keepers' Keys"] = {
256392,
270489,
},
["Impulso di Rioriginazione"] = {
256393,
256396,
},
["Dissolvenza Arcana"] = {
256395,
256543,
},
["Radici del Dono della Vita"] = {
256398,
},
["Radici Avvizzenti"] = {
256399,
},
["Hir'eek Ride Cancel"] = {
256400,
},
["Guida Squalo a Sinistra"] = {
256402,
},
["Tornado di Squali"] = {
256405,
256546,
},
["Superstizione del Terrore"] = {
256407,
},
["Scambio d'Essenza"] = {
256408,
},
["Guida Squalo"] = {
256410,
},
["Campione di Sangue"] = {
256411,
},
["Ricerca Armeria"] = {
256413,
283318,
285243,
},
["Check Player Possessed Aura (Hexxed Sight)"] = {
256414,
},
["Check Player Possessed Aura (Unnerving Howl)"] = {
256417,
},
["Check Player Possessed Aura (Pallid Glare)"] = {
256418,
},
["Check Player Possessed Aura (Cursed Hoof)"] = {
256419,
},
["Veleno di Saurolisco"] = {
256421,
},
["Potenziamento Armi d'Acciaio"] = {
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
["In volo"] = {
256439,
263139,
},
["Potenziamento Armature d'Acciaio"] = {
256449,
},
["Legaccio"] = {
256450,
256465,
262101,
},
["Armature d'Acciaio"] = {
256454,
264740,
},
["Attivatore Abilità di Golganneth"] = {
256471,
},
["Spavento Girino"] = {
256481,
},
["Espulsione Passeggero 2"] = {
256485,
},
["Ride Vehicle (Rope)"] = {
256491,
},
["Orrore di Sangue"] = {
256497,
256548,
},
["Anello con Cianite"] = {
256501,
272230,
},
["Bau Bau"] = {
256506,
},
["Anello con Solpietra"] = {
256507,
272226,
},
["Anello con Berillo Dorato"] = {
256508,
272227,
},
["Anello con Cubolina"] = {
256509,
272228,
},
["Fede con Ambralume"] = {
256510,
256514,
256515,
},
["Fede con Occhio di Gufo"] = {
256511,
256516,
256517,
},
["Fede con Ametista Marina"] = {
256512,
256518,
256519,
},
["Fede con Quarzo Regale"] = {
256513,
256520,
256521,
},
["Planata di Fred"] = {
256527,
256528,
},
["Conversation Delay Aura"] = {
256533,
},
["Falling on Jo'chunga Conversation"] = {
256534,
},
["Copertura Finta"] = {
256540,
256547,
256549,
},
["Fine di Ogni Cosa"] = {
256544,
314610,
1287477,
},
["Squalo Dimenante"] = {
256550,
256551,
256552,
256553,
256555,
},
["Poke Jo'Chunga to Highlight"] = {
256554,
},
["Left Blood Pool"] = {
256556,
},
["Poke Jo'Chunga to remove highlight"] = {
256557,
},
["Finished Gryphon Dummy"] = {
256558,
},
["Mangiato da Hir'eek"] = {
256560,
},
["Sovraccarico di Folgore del Gelo"] = {
256561,
},
["Hir'eek Eat Sacrifice"] = {
256562,
},
["Vomito di Sangue"] = {
256563,
},
["In Spawned WMO"] = {
256571,
},
["Marchio del Dannato"] = {
256573,
350505,
350837,
351376,
},
["Cappello da Maiale"] = {
256574,
},
["Occhiali da Maiale"] = {
256576,
},
["Posizionamento Delicato"] = {
256578,
348496,
},
["Fuga di Ranishu"] = {
256580,
},
["Urto a Terra!"] = {
256581,
441012,
448351,
472345,
1233454,
},
["Berretto da Maiale"] = {
256582,
},
["Frantumazione Barile"] = {
256589,
256594,
},
["reuseme"] = {
256596,
268707,
268727,
296744,
},
["Tiro di Gancio"] = {
256597,
},
["Cintura da Maiale"] = {
256598,
},
["Esplosione Ravvicinata"] = {
256600,
},
["_JKL - Favorites Auto Add Test"] = {
256602,
},
["Elmo di Scheletro Drust"] = {
256604,
},
["Pila d'Ossa"] = {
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
["Utilizzo Cannone"] = {
256609,
272137,
},
["Prospezione di Massa della Monelite"] = {
256611,
},
["Prospezione di Massa dell'Argento della Tempesta"] = {
256613,
},
["Bacchetta Folgorante"] = {
256615,
261688,
261794,
},
["Spaccadenti"] = {
256616,
},
["Arpione dei Chigliatori"] = {
256617,
256618,
},
["Prospezione di Massa del Platino"] = {
256622,
},
["Pugno Scomposto"] = {
256627,
},
["Kaja è Vicina"] = {
256628,
258378,
280395,
},
["Evocazione: Rakera"] = {
256630,
},
["Rakera è Vicina"] = {
256631,
280396,
},
["Raptor Rianimato"] = {
256633,
257525,
},
["AI Controller - Remove Need"] = {
256646,
},
["Corruzione del Loa"] = {
256652,
},
["Don't See Jomubu"] = {
256654,
},
["Cancel Don't See Jomubu"] = {
256655,
},
["Totem Ghermitore di Anime"] = {
256659,
256725,
},
["Soul Siphon Ping"] = {
256662,
},
["Ombra Senz'Anima"] = {
256665,
},
["Evocazione: Kenzou"] = {
256672,
},
["Maiale Appeso"] = {
256677,
},
["Summon Tacha NOT USED"] = {
256680,
},
["Evocazione: Omi"] = {
256684,
},
["Solpietra Mortale"] = {
256689,
},
["Cianite Versatile"] = {
256690,
},
["Viridio Transzonale"] = {
256691,
},
["Cubolina Magistrale"] = {
256692,
},
["Rubellite Natante"] = {
256693,
},
["Berillo Dorato Rapido"] = {
256694,
},
["Quarzo Regale Versatile"] = {
256695,
},
["Ambralume Mortale"] = {
256696,
},
["Ametista Marina Magistrale"] = {
256698,
},
["Occhio di Gufo Rapido"] = {
256699,
},
["Occhio della Forza del Kraken"] = {
256700,
},
["Occhio dell'Agilità del Kraken"] = {
256701,
},
["Occhio dell'Intelletto del Kraken"] = {
256702,
},
["Focus di Martelgemma"] = {
256703,
},
["Rimozione Viaggio Spirituale"] = {
256704,
},
["Acciaio Risonante"] = {
256709,
},
["Arsenale Infuocato"] = {
256710,
265688,
},
["Vai"] = {
256712,
},
["Visione Antica"] = {
256714,
},
["Pozzo Solare (Vuoto)"] = {
256717,
256876,
256877,
},
["Ping Summons String ID"] = {
256721,
},
["Visione Antica, Eretica"] = {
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
["Recupero Filatterio"] = {
256733,
},
["Punzecchiamento"] = {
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
["Bardatura di Cuoio Grezzo"] = {
256739,
256790,
286019,
286021,
},
["Tamburi del Maelstrom"] = {
256740,
256791,
},
["Cristallo Focalizzante"] = {
256741,
256743,
256744,
256746,
256747,
461257,
},
["Tuta da Immersione di Scaglialucida"] = {
256742,
256792,
},
["Casco da Immersione di Scaglialucida"] = {
256745,
256793,
},
["Stivaletti di Cuoio Grezzo"] = {
256748,
},
["Giubba di Cuoio Grezzo"] = {
256749,
},
["Guanti Lunghi di Cuoio Grezzo"] = {
256750,
},
["Elmo di Cuoio Grezzo"] = {
256751,
},
["Gambiere di Cuoio Grezzo"] = {
256752,
},
["Shadow Dissolve Out"] = {
256753,
264928,
},
["Paraspalle di Cuoio Grezzo"] = {
256754,
},
["Cintura Foderata di Cuoio Grezzo"] = {
256755,
},
["Bracciali Foderati di Cuoio Grezzo"] = {
256756,
},
["Bracciali Foderati di Scaglialucida"] = {
256757,
},
["Cintura Foderata di Scaglialucida"] = {
256758,
},
["Paraspalle di Scaglialucida"] = {
256759,
},
["Gambiere di Scaglialucida"] = {
256760,
},
["Elmo di Scaglialucida"] = {
256761,
},
["Guanti Lunghi di Scaglialucida"] = {
256762,
},
["Giubba di Scaglialucida"] = {
256763,
},
["Stivaletti di Scaglialucida"] = {
256764,
},
["Stivali della Tempesta Induriti"] = {
256765,
},
["Stivali della Tempesta Infusi"] = {
256766,
},
["Stivali della Tempesta Blasonati"] = {
256767,
},
["Gambiere della Tempesta Indurite"] = {
256768,
},
["Gambiere della Tempesta Infuse"] = {
256769,
},
["Gambiere della Tempesta Blasonate"] = {
256770,
},
["Stivali di Scaglianebbiosa"] = {
256771,
},
["Stivali di Scaglianebbiosa Infusi"] = {
256772,
},
["Stivali di Scaglianebbiosa Blasonati"] = {
256773,
},
["Gambiere di Scaglianebbiosa"] = {
256774,
},
["Gambiere di Scaglianebbiosa Infuse"] = {
256775,
},
["Gambiere di Scaglianebbiosa Blasonate"] = {
256776,
},
["Tirapugni di Scaglialucida"] = {
256777,
},
["Caestus di Cuoio Grezzo"] = {
256778,
},
["Paranocche di Scaglianebbiosa"] = {
256779,
256780,
256781,
},
["Paranocche della Tempesta Induriti"] = {
256782,
256783,
256784,
},
["Guida Costrutto"] = {
256785,
},
["Arco Ricurvo delle Spiagge"] = {
256787,
256788,
256789,
},
["Lama Curva con Punteruolo Diamantato"] = {
256794,
},
["Conversation: Discovery"] = {
256795,
},
["Ping Death"] = {
256797,
},
["Surv 8 - Flanking Strike"] = {
256802,
},
["Raggio Fantasma"] = {
256804,
1250059,
},
["Shadow Dissolve In (Very Slow)"] = {
256808,
},
["Sguardo Rivelatore"] = {
256811,
370223,
370754,
371042,
397215,
},
["Barile di Grog Acido"] = {
256813,
},
["Marchio del Pantheon"] = {
256814,
257233,
},
["Marchio di Aggramar"] = {
256815,
},
["Baluardo Celestiale"] = {
256816,
},
["Marchio di Aman'thul"] = {
256817,
},
["Barlume d'Illuminazione"] = {
256818,
},
["Marchio di Golganneth"] = {
256819,
256821,
},
["Tempesta Devastante"] = {
256820,
257286,
},
["Marchio di Eonar"] = {
256822,
256824,
},
["Bocciolo di Smeraldo"] = {
256823,
257442,
257503,
355913,
355916,
365261,
367979,
373766,
},
["Marchio di Khaz'goroth"] = {
256825,
},
["Fiamma del Forgiamondi"] = {
256826,
257244,
},
["Scatto di Conoscenza"] = {
256828,
},
["Sguardo del Pantheon"] = {
256829,
},
["Sentiero dei Titani"] = {
256830,
},
["Fermezza di Aggramar"] = {
256831,
},
["Grandezza di Aman'thul"] = {
256832,
},
["Ira Tonante di Golganneth"] = {
256833,
257430,
257671,
},
["Abbraccio Lussureggiante di Eonar"] = {
256834,
257470,
257471,
257472,
257473,
257474,
257475,
},
["Forma di Khaz'goroth"] = {
256835,
},
["Comando di Norgannon"] = {
256836,
},
["Abbandono Keula"] = {
256837,
},
["Golem: Summon Spirit"] = {
256841,
},
["Assegnamento Necessità"] = {
256843,
},
["Golem: Spirit Summon to Threat List"] = {
256845,
},
["Jo'Chunga Ride Along"] = {
256847,
},
["Forza Preistorica"] = {
256849,
256850,
},
["Bacheca di Guerra - Neutrale"] = {
256856,
},
["Ping Jo'chunga to appear"] = {
256858,
},
["Animazione Golem"] = {
256859,
256860,
405812,
405816,
405877,
405878,
408194,
},
["Jo'chunga appears on Hir'eek"] = {
256861,
},
["Richiamo di Keula"] = {
256862,
},
["Vehicle Safe Fall"] = {
256863,
},
["Tiro Veloce"] = {
256864,
},
["Dardo Rovinoso"] = {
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
["Imboscata di Ferro"] = {
256866,
257270,
},
["Raffica Rovinosa"] = {
256871,
265876,
},
["Scheggiaossa"] = {
256880,
260697,
260701,
266035,
},
["Copertura Rifugiato"] = {
256883,
},
["Pergamena dei Perduti"] = {
256886,
},
["Evocazione: Anima Famelica"] = {
256891,
},
["Anima Famelica"] = {
256894,
},
["Fauci a Ganascia"] = {
256897,
256928,
},
["Evocazione: Custode della Morte Chala"] = {
256898,
},
["Possesso Elmetto"] = {
256902,
257943,
},
["A Morte"] = {
256903,
256910,
256961,
440205,
470593,
},
["Lancio Casse"] = {
256911,
256967,
},
["Lama Uncinata"] = {
256913,
256914,
},
["Squalo Martello"] = {
256918,
},
["Squalo Dentesega"] = {
256923,
},
["Evocazione: Mastino Spinoso"] = {
256930,
},
["Evocazione: Boss Tak"] = {
256933,
},
["Boss Tak è Vicino"] = {
256934,
},
["Evocazione: Guardia dei Rovi"] = {
256936,
},
["Krolusk Liberato"] = {
256943,
},
["Pantheon Intro Movie"] = {
256945,
},
["Void Boss Dissolve In"] = {
256946,
},
["Fenditura Spaziale"] = {
256948,
257034,
257040,
1247312,
1297867,
},
["Ripristino Anima"] = {
256949,
256950,
257246,
308004,
308019,
},
["Tocco della Decadenza"] = {
256951,
265881,
318312,
339046,
},
["Cenerfiamma"] = {
256953,
256955,
257016,
},
["Bad Voodoo - Dummy"] = {
256956,
},
["Conchiglia a Tenuta Stagna"] = {
256957,
257069,
},
["Decadimento Putrefatto"] = {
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
["Sbarramento Spinoso"] = {
256962,
256964,
256965,
265760,
265761,
},
["Pergamena della Refrigerazione"] = {
256966,
},
["Pergamena della Lestezza"] = {
256968,
},
["Morte del Maestro delle Bestie"] = {
256972,
},
["Morte della Bestia"] = {
256974,
},
["Trasporto Anima Contenuta"] = {
256975,
},
["Tiro Polverizzante"] = {
256979,
274830,
},
["Urto Spaventato"] = {
256981,
256983,
256991,
256992,
256995,
256996,
262606,
},
["Raccolta Carico"] = {
256985,
},
["Anima Ripristinata"] = {
256987,
},
["Spirit Cosmetic Spell with Hover Lower Body"] = {
256988,
},
["Jump Charge Landing"] = {
256989,
},
["Anima Piangente"] = {
257010,
265878,
},
["Cosmetic Dead Hanging"] = {
257012,
},
["Scheggiassalto"] = {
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
["Inizializzazione Isola"] = {
257025,
},
["Ardimiccia"] = {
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
["Richiamo del Terrore"] = {
257032,
},
["Recisione dello Stomaco"] = {
257035,
},
["Carica a Singhiozzo"] = {
257037,
257038,
},
["Vincolo Ferino"] = {
257042,
257043,
},
["Pioggia della Decadenza"] = {
257046,
257047,
257051,
257060,
257061,
},
["Furia Punzecchiante"] = {
257054,
},
["Larry Bug Test"] = {
257057,
},
["Terreno della Decadenza"] = {
257065,
},
["Ben Servito!"] = {
257067,
},
["Dominio dei Deboli"] = {
257070,
257072,
},
["Dagger Foot Cosmetic"] = {
257071,
},
["Evocazione: Goliath Spinoso"] = {
257085,
},
["Puzzo Vile"] = {
257090,
257094,
},
["Grancalzari di Lino Spruzzato di Mare"] = {
257095,
},
["Guardamani di Lino Spruzzato di Mare"] = {
257096,
},
["Cappuccio di Lino Spruzzato di Mare"] = {
257097,
},
["Pantaloni di Lino Spruzzato di Mare"] = {
257099,
},
["Atterramento Fendente"] = {
257100,
},
["Guardaspalle di Lino Spruzzato di Mare"] = {
257101,
},
["Cintura di Lino Spruzzato di Mare"] = {
257102,
},
["Bracciali di Lino Spruzzato di Mare"] = {
257103,
},
["Tonaca di Lino Spruzzato di Mare"] = {
257104,
},
["Mantello di Lino Spruzzato di Mare"] = {
257107,
},
["Mantello del Mare Profondo Ricamato"] = {
257114,
257115,
257116,
},
["Sette Fortunati"] = {
257117,
},
["Guanti del Mare Profondo Ricamati"] = {
257118,
},
["Guanti del Mare Profondo Infusi"] = {
257120,
},
["Guanti del Mare Profondo Blasonati"] = {
257121,
},
["Brachette del Mare Profondo Ricamate"] = {
257122,
},
["Brachette del Mare Profondo Infuse"] = {
257123,
},
["Brachette del Mare Profondo Blasonate"] = {
257124,
},
["Borsa del Mare Profondo"] = {
257125,
257126,
257127,
},
["Borsa del Mare Profondo Ricamata"] = {
257128,
257129,
257130,
},
["Espulsione Infestante"] = {
257610,
257611,
257613,
257614,
257643,
},
["Bandiera di Guerra - Spirito della Libertà"] = {
257131,
257132,
257133,
274827,
},
["Bandiera di Guerra - Difesa a Falange"] = {
257134,
257135,
257136,
274836,
},
["Bandiera di Guerra - Incoraggiamento alla Rapidità"] = {
257137,
257138,
257139,
},
["Needle - Tool (NEEDS NAME)"] = {
257140,
},
["Pet - Hot Air Balloon (NEEDS NAME)"] = {
257141,
},
["Forte Terrigeno"] = {
257143,
275821,
387657,
},
["Raccolta di Pelli"] = {
257146,
257147,
257148,
},
["Raccolta di Scaglie"] = {
257149,
257150,
257151,
},
["Tecnica di Scuoiatura: Raccolta di Pelli (Grado 1)"] = {
257155,
},
["Tecnica di Scuoiatura: Raccolta di Pelli (Grado 2)"] = {
257158,
},
["Tecnica di Scuoiatura: Raccolta di Pelli (Grado 3)"] = {
257159,
},
["Tecnica di Scuoiatura: Raccolta d'Ossa (Grado 1)"] = {
257162,
},
["Tecnica di Scuoiatura: Raccolta d'Ossa (Grado 2)"] = {
257163,
},
["Tecnica di Scuoiatura: Raccolta d'Ossa (Grado 3)"] = {
257164,
},
["Tecnica di Scuoiatura: Raccolta di Scaglie (Grado 1)"] = {
257165,
},
["Tecnica di Scuoiatura: Raccolta di Scaglie (Grado 2)"] = {
257166,
},
["Tecnica di Scuoiatura: Raccolta di Scaglie (Grado 3)"] = {
257167,
},
["Taglio Maledetto"] = {
257168,
},
["Tempesta Selvaggia"] = {
257170,
275775,
},
["Update Phase Shift and Zone Auras and Despawn Summons"] = {
257177,
},
["Mount is Dead"] = {
257180,
},
["Evocazione: Guardiano Boscaiolo"] = {
257194,
257198,
281891,
281892,
},
["Bomba di Lava Fumante"] = {
257199,
257201,
257202,
257211,
},
["Costume da Cavallo Sporco"] = {
257204,
257205,
},
["Cremazione Sacra"] = {
257206,
},
["Evocazione: Golly"] = {
257207,
},
["Check if all quests are accepted (DNT)"] = {
257210,
},
["Barra dell'Energia di Khaz'goroth"] = {
257213,
},
["Titanforgiatura"] = {
257214,
},
["Titanforgiato"] = {
257215,
},
["Borsa"] = {
257219,
},
["Zanne Frastagliate"] = {
257223,
},
["Artiglio Spinoso"] = {
257225,
264140,
277395,
},
["Zeecha is Dead"] = {
257227,
257245,
},
["Esplosione Spinosa"] = {
257228,
},
["Abbattetelo!"] = {
257229,
257230,
},
["Fiamme Eruttive"] = {
257236,
257239,
257485,
381476,
},
["Palla di Fuoco di Norgannon"] = {
257241,
},
["Dardo di Gelo di Norgannon"] = {
257242,
},
["Missili Arcani di Norgannon"] = {
257243,
},
["Talanji Running Off"] = {
257248,
257249,
},
["Pelle di Rovi"] = {
257250,
257251,
},
["Play Chapter 1 Movie (DNT)"] = {
257255,
},
["Evocazione: Boscaiolo"] = {
257259,
257261,
},
["Sciabolata Repentina"] = {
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
["Ruggito del Terrore"] = {
257275,
325549,
1305775,
},
["Selezionato"] = {
257277,
309312,
},
["Sussurri Misteriosi"] = {
257290,
},
["Nutrimento Macao"] = {
257294,
},
["Wolf Eating"] = {
257295,
},
["Plasmaspine"] = {
257297,
265501,
272285,
},
["Brace della Rabbia"] = {
257298,
257299,
257300,
},
["Fel Dissolve Out"] = {
257307,
},
["Frammenti Fiammeggianti"] = {
257308,
},
["Aimed Sjot"] = {
257312,
},
["Bomba di Polvere Nera"] = {
257314,
257315,
},
["Presa di Zardrax"] = {
257319,
},
["The Dazar'ai Complete"] = {
257323,
},
["Essenza Risvegliata"] = {
257327,
},
["Guardianima"] = {
257328,
274458,
274459,
314797,
},
["Avvertito"] = {
257329,
257331,
257335,
262038,
},
["Ganascia Folgorante"] = {
257333,
257337,
267551,
275102,
1217294,
1217295,
1217296,
},
["Capriolo che Mangia"] = {
257341,
},
["Assalto Impavido"] = {
257345,
},
["Scarica di Spine"] = {
257351,
1256933,
1256934,
},
["Feccia d'Anima"] = {
257359,
},
["none"] = {
257368,
},
["Urlo di Guerra"] = {
257383,
265081,
276699,
},
["Vehicle Aura"] = {
257384,
326720,
346154,
350341,
},
["Raffica di Feccia d'Anima"] = {
257385,
},
["Chiuso"] = {
257386,
320051,
320172,
320173,
320457,
320458,
320459,
320460,
320482,
352837,
352884,
355276,
355277,
355278,
376718,
376719,
376720,
376721,
1237384,
1283778,
1303092,
1303301,
1303306,
1303307,
1303311,
1303312,
1303313,
1303314,
1303972,
1308919,
1309193,
1310203,
},
["Hold Bow State"] = {
257389,
},
["Marciume di Terra"] = {
257390,
257393,
277649,
277650,
},
["Frantumazione Puntuta"] = {
257396,
},
["Ira del Golem"] = {
257400,
257401,
},
["Dadi Truccati: Tutti sul Ponte!"] = {
257402,
},
["Sparizione Gancio"] = {
257406,
257439,
},
["Manrovescio Brutale"] = {
257412,
257426,
},
["Fiamme dello Zaino a Reazione"] = {
257416,
448491,
1219172,
},
["Giavellotto Spinoso"] = {
257429,
},
["Tutti Pronti!"] = {
257435,
278552,
278555,
278568,
1239350,
1239859,
},
["Presa dei Dannati"] = {
257438,
323827,
},
["Sethrak - Guarding"] = {
257441,
},
["Rivincita di Ateena"] = {
257443,
257445,
},
["Abbraccio Lussureggiante"] = {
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
["Rivincita di Jocasta"] = {
257447,
257449,
},
["Totem d'Estrazione"] = {
257455,
257480,
257481,
258475,
268204,
268206,
},
["Pterrordattilo Rilasciato"] = {
257456,
},
["Lancio Lische"] = {
257457,
},
["Dadi Truccati: Medusa"] = {
257458,
},
["Macerie in Fiamme"] = {
257460,
347935,
},
["Sethrak - Combat Ready, Boss"] = {
257463,
},
["Evocazione: Cucciolo di Pterrordattilo"] = {
257466,
},
["Sguardo dell'Anima"] = {
257467,
257468,
257489,
},
["Potenziamento Gemma dell'Invocatore Celeste"] = {
257469,
257486,
257487,
},
["Guscio Incrostato"] = {
257477,
},
["Tiro Lancia Caricata"] = {
257490,
257492,
257493,
},
["Risveglio degli Sferzamaree"] = {
257491,
257494,
},
["Barriera di Bolle"] = {
257496,
},
["Guardia della Foresta"] = {
257499,
1217474,
1217484,
},
["Granululato"] = {
257502,
},
["Liberazione Rakjani"] = {
257509,
266203,
},
["Soggiogamento dell'Invocatore Celeste"] = {
257512,
},
["Find All Piles"] = {
257513,
},
["Ossa Irrequiete"] = {
257515,
},
["Assalto Putrefatto"] = {
257518,
257519,
},
["Coniglio che Mangia"] = {
257529,
},
["Punizione Divina di Norgannon"] = {
257532,
},
["Ira di Norgannon"] = {
257533,
},
["Dardo d'Ombra di Norgannon"] = {
257534,
},
["Trappola dei Verrospino"] = {
257539,
},
["Taglio Frastagliato"] = {
257543,
257544,
308891,
},
["Cosmetic - Boar Eating"] = {
257545,
},
["Evocazione: Erede di Rakjan"] = {
257547,
},
["Ululato Letale"] = {
257548,
358635,
},
["Pietra Turbinante"] = {
257553,
},
["Pestone"] = {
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
["Tainted Guardian Idle (DNT)"] = {
257566,
},
["Morte dello Scheletro"] = {
257569,
257573,
257574,
257576,
},
["Add All Players in 300 yards to Tap List (Dead or Alive)"] = {
257581,
},
["Sguardo Furente"] = {
257582,
271526,
},
["Fuga da Argus"] = {
257586,
},
["Decisione del Triumvirato"] = {
257587,
},
["Vista di Ventolesto"] = {
257589,
},
["Animazione Terrestre"] = {
257590,
257592,
},
["Dono della Corona"] = {
257591,
},
["Richiamo Spaccaterra"] = {
257593,
},
["Apparizione Spaccaterra"] = {
257595,
},
["Infusione d'Azerite"] = {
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
["Pterrordattilo Salvato"] = {
257599,
},
["Pappagallo Peculiare di Perculia"] = {
257603,
},
["Biga di Chaud"] = {
257604,
},
["Evocazione di Argus"] = {
257605,
},
["Congedo di Argus"] = {
257606,
},
["Bagnato"] = {
257607,
257854,
468573,
},
["Sollevazione Terrestre"] = {
257608,
257612,
257615,
257617,
259717,
259718,
259720,
268070,
270438,
272511,
272756,
273615,
274213,
280568,
319273,
375943,
396286,
396288,
408092,
410295,
410296,
410297,
410298,
431620,
1219253,
1219254,
1219255,
1219257,
1306008,
1306011,
1306015,
1306052,
1306329,
},
["Tiri Ingannevoli"] = {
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
["Witch Doctor Spoken"] = {
257623,
},
["Schianto Terrestre"] = {
257629,
},
["Scarico di Polvere"] = {
257640,
},
["Ping Summons: End Rak'jan Bombing Run"] = {
257646,
},
["Gancio Crudele"] = {
257647,
},
["Fumo Soffocante"] = {
257651,
},
["Rabbia Vincolata"] = {
257659,
257660,
257661,
},
["Evocazione: Veicolo Rakjan l'Indomabile"] = {
257668,
},
["Breakable WAHammer 01"] = {
257669,
257888,
},
["Furia di G'huun"] = {
257670,
},
["Larry Test Heal"] = {
257672,
},
["Energia Vitale"] = {
257673,
},
["Apparizione Melme"] = {
257681,
},
["Ping Ooze Spawn"] = {
257682,
},
["Maschera Tiki"] = {
257685,
277065,
},
["See Venrik Cower Emote"] = {
257686,
},
["Venrik Cower Emote"] = {
257687,
},
["Fiammata Tiki"] = {
257689,
257692,
258421,
279247,
279249,
},
["Icona A"] = {
257695,
},
["Icona B"] = {
257696,
},
["Icona C"] = {
257697,
},
["Tazza di Grog Acido Rilasciato"] = {
257698,
},
["Teletrasporto: Atal'dazar"] = {
257700,
272256,
275277,
293667,
293674,
},
["Teletrasporto: Covo della Libertà"] = {
257701,
272262,
},
["Thesis Pages on Boar tusk"] = {
257706,
},
["Spruzzo di Grog Caustico"] = {
257708,
},
["8.0 Blacksmithing"] = {
257709,
},
["Segaossa Cerimoniale"] = {
257715,
},
["Tomo Antico Runico"] = {
257716,
},
["Falce Sbudellante"] = {
257717,
},
["Lama Seghettata dei Drust"] = {
257718,
},
["Feticcio Rituale"] = {
257719,
},
["Vaso di Akun'jar"] = {
257720,
},
["Urna del Passaggio"] = {
257721,
},
["Idolo di Rezan"] = {
257722,
},
["Cappuccio del Gran Speziale"] = {
257723,
},
["Maschera Vudù di Bwonsamdi"] = {
257724,
},
["Cross da Veil"] = {
257731,
},
["Riserva Privata di Raoul"] = {
257734,
},
["Irruenza Tonante"] = {
257736,
257737,
},
["Rabbia Cieca"] = {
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
["Tiro a Rampino"] = {
257745,
257746,
261222,
261233,
},
["Fotocamera S.E.L.F.I.E. in Prestito"] = {
257750,
262333,
},
["Inscimmiamento"] = {
257756,
257757,
},
["Diplomazia: Amani"] = {
257758,
},
["Fiala di Mojo Selvaggio"] = {
257770,
},
["Uomo di Vimini Inattivo"] = {
257771,
},
["Passo della Piaga"] = {
257774,
257775,
},
["Stilettata Paralizzante"] = {
257777,
},
["Diplomazia: Sabbiafurente"] = {
257779,
},
["Imbruttimento"] = {
257780,
},
["Mojo dell'Assalto Spettrale"] = {
257782,
},
["Pugnali Sfolgoranti"] = {
257785,
263019,
263020,
265503,
},
["Freehold Arena Personal Phase"] = {
257786,
},
["A Bordo della Chiatta"] = {
257788,
257789,
},
["Paura Ululante"] = {
257791,
422959,
449455,
},
["Disabled Portal Visual"] = {
257792,
},
["Barge Ride, Summon Troll"] = {
257794,
},
["Mistura Vampirica"] = {
257798,
},
["Vessillo degli Sferzamaree"] = {
257800,
},
["Despawn Freehold Arena Personal Phase"] = {
257801,
},
["Fauci Velenose"] = {
257804,
257805,
},
["Azshara"] = {
257809,
},
["Preparazione Chiatta"] = {
257811,
},
["Sotto un'Unica Bandiera"] = {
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
["Tesoro"] = {
257826,
},
["Grido Motivante"] = {
257827,
273633,
},
["Unto"] = {
257829,
257950,
},
["Ring of Boot Round 1 Intro"] = {
257830,
282337,
282338,
282339,
282340,
282341,
282342,
},
["Strillo!"] = {
257832,
},
["Worshipper Empower (DNT)"] = {
257836,
},
["Scioglimento"] = {
257837,
413109,
419184,
419185,
419326,
423480,
423482,
431131,
451095,
466695,
466703,
466710,
1217954,
1217964,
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
["Ring of Boot Round 2 Intro"] = {
257850,
},
["Canalizzazione Strega"] = {
257853,
262055,
266050,
283256,
},
["Fase Chiatta"] = {
257873,
},
["Scheletri Rabbiosi"] = {
257874,
},
["No Good, Dirty, Rotten, Candy Stealer!"] = {
257875,
},
["Ring of Boot Round 4 Intro"] = {
257876,
},
["Affondo Prode"] = {
257878,
},
["Spaccacqua"] = {
257882,
257883,
257884,
395167,
395168,
395169,
},
["Pozza Salmastra"] = {
257886,
279959,
},
["Evocazione: Grifone per la Fuga"] = {
257897,
},
["Motivazione Dolorosa"] = {
257899,
},
["Guscio Rimbalzante"] = {
257900,
257901,
257902,
257904,
257905,
257906,
},
["Lama Oliata"] = {
257908,
1214712,
},
["Spirito della Madre"] = {
257912,
},
["Distruzione Effige"] = {
257913,
1257871,
1257903,
},
["Recupero Maiale"] = {
257915,
257917,
},
["Difesa Prode"] = {
257916,
},
["Urna delle Voci"] = {
257918,
277739,
277740,
},
["Viltorcia"] = {
257920,
257921,
},
["Breakable WAScrubbing 01"] = {
257925,
314020,
},
["Paura di Sargeras"] = {
257931,
258739,
},
["Harlan Dice Boss Whisper 01"] = {
257934,
},
["Harlan Dice Boss Whisper 02"] = {
257935,
},
["Richiamo della Matriarca"] = {
257936,
257951,
261467,
261475,
},
["Harlan Dice Boss Whisper 03"] = {
257937,
},
["Harlan Dice Boss Whisper 04"] = {
257940,
},
["Brivido della Caccia"] = {
257944,
257946,
312365,
1265051,
},
["Wispy Effect"] = {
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
["Tiki Mask (Zandalari)"] = {
257957,
258061,
},
["Catene di Sargeras"] = {
257961,
},
["Sentenza di Sargeras"] = {
257966,
257987,
258088,
},
["Death Titan Floating in Space Visual"] = {
257967,
},
["Schizzo di Sangue"] = {
257975,
257983,
257984,
257985,
257986,
},
["Idratazione"] = {
257982,
294203,
365873,
431683,
1279690,
1280336,
1283404,
},
["Creazione Cuoio"] = {
257993,
},
["Creazione Maglia"] = {
257994,
},
["Creazione Piastre"] = {
257995,
},
["Annebbiamento dello Zuvembi"] = {
257998,
259060,
},
["Teletrasporto: Portale del Pozzo Solare"] = {
257999,
},
["Legami Recisi"] = {
258000,
},
["Ricerca di Pozze"] = {
258002,
},
["Fury Subsides"] = {
258006,
},
["Modulo d'Apocalisse"] = {
258007,
258206,
258207,
},
["Elevator Audio"] = {
258008,
},
["Dragaggio delle Profondità"] = {
258009,
258010,
258011,
},
["Barge Ride, Summon Skeletal Troll"] = {
258019,
},
["Frantumavile Forgialuce"] = {
258022,
},
["Rottura Alveare di Alabile"] = {
258023,
},
["Punizione Collettiva"] = {
258026,
258027,
258782,
258783,
},
["Doug Test - Undesaturate Aura"] = {
258028,
},
["Zona d'Apocalisse"] = {
258030,
258034,
258035,
},
["AI Whisper Points 0 @ Target"] = {
258031,
304383,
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
["Impulso d'Apocalisse"] = {
258037,
258038,
},
["Falce Letale"] = {
258039,
},
["Argus P1 Energy Controller"] = {
258041,
},
["Argus P2 Energy Controller"] = {
258042,
},
["Anima Esplosiva"] = {
258043,
354511,
},
["Argus P4 Energy Controller"] = {
258044,
},
["Blood Troll Dive (DNT)"] = {
258048,
},
["Barge Ride, Summon Bat Rider"] = {
258049,
},
["Sbarramento di Luce"] = {
258051,
258052,
258055,
288481,
312631,
312632,
312633,
1266210,
1266212,
1266223,
1271228,
1271229,
1271233,
1271234,
},
["Bellificato"] = {
258053,
},
["Turbinio d'Acqua Salata"] = {
258054,
},
["Ping Eel Aggro"] = {
258056,
},
["Kill Credit: Zul"] = {
258057,
},
["Zoccolo Tonante di Alto Monte"] = {
258060,
},
["Feticcio di Mojo di Hanzabu"] = {
258062,
},
["Tributo alla Morte"] = {
258063,
},
["Barge Ride, Summon Talanji"] = {
258064,
},
["Furia di Talanji"] = {
258066,
},
["Trigger Talanji Death Beam (DNT)"] = {
258067,
},
["Placamento Furia"] = {
258069,
},
["Morso Pruriginoso"] = {
258075,
260016,
},
["Raggio dell'Effige"] = {
258077,
},
["Ruggito Raggelante"] = {
258078,
259854,
},
["Masticamento Massiccio"] = {
258079,
326909,
},
["Cosmetic - Ready Thrown Anim Kit"] = {
258081,
},
["Artigli Ghiacciati"] = {
258082,
},
["Mythic P1 Cleanup"] = {
258083,
},
["Conversation: Healed"] = {
258091,
},
["Mojo del Fuoco"] = {
258092,
},
["Respiro di Vol'jamba"] = {
258094,
},
["Occhi di Vol'jamba"] = {
258097,
258799,
},
["Spirale di Morte"] = {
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
["Occhio di Vol'jamba"] = {
258105,
258106,
258109,
},
["Capsula Vuota"] = {
258122,
},
["Avviso Detonazione"] = {
258123,
},
["Effigy Knockback Event"] = {
258127,
},
["8FX Bonfire (With Sound)"] = {
258131,
},
["Attacco delle Piante Sferzanti"] = {
258132,
},
["Passoscuro"] = {
258133,
389424,
391642,
420886,
1286169,
1286173,
},
["Stilettata Improvvisata"] = {
258134,
},
["Presa Prosciugante"] = {
258136,
258137,
258140,
},
["Esplosione di Sabbia"] = {
258138,
265367,
269049,
275364,
279464,
279465,
281318,
296432,
1280187,
},
["Dardo d'Acqua Marina"] = {
258142,
},
["Phase Prereq - Helena's House"] = {
258145,
},
["Detonazione Salata"] = {
258150,
271046,
},
["Cupola d'Acqua"] = {
258153,
},
["Taz'dingo!"] = {
258154,
265319,
},
["Pencil In Ear - Gnome - Cosmetic"] = {
258161,
},
["Conversation: Wagon Ready"] = {
258163,
},
["Sabbia Tremante"] = {
258169,
258170,
258171,
258173,
258174,
},
["Nova di Sabbia"] = {
258175,
258196,
258211,
},
["Fendente Doppio"] = {
258183,
258184,
},
["Trigger Spell"] = {
258185,
},
["Frattura Terrestre"] = {
258188,
},
["Furia della Fenice"] = {
258189,
258191,
260427,
},
["Cappello dei Marferreo"] = {
258192,
},
["Generic - Demon Creator Full Heal"] = {
258193,
},
["Credit - Cyril White"] = {
258198,
},
["Spine Impalanti"] = {
258200,
258201,
258204,
277415,
},
["Detrito"] = {
258202,
322778,
},
["Zala'marTalking - 01"] = {
258214,
},
["Lancio Linfa"] = {
258223,
},
["Lancio Mina"] = {
258224,
258305,
285356,
472633,
},
["Protezione della Vetta"] = {
258225,
},
["Guanto Piombato"] = {
258230,
},
["Dardo di Spine Soporifero"] = {
258235,
258236,
},
["Scatto di Pietra"] = {
258237,
},
["Zala'mar Talking - 02"] = {
258238,
},
["Digging Through The Past - Deliver Book Credit"] = {
258239,
},
["Qui, Ragazzo!"] = {
258242,
259592,
},
["Zala'mar Talking - 03"] = {
258244,
},
["Sottomissione Guardiano Contaminato"] = {
258246,
},
["Sul Trespolo"] = {
258247,
466036,
},
["AI Cast - Give Weapon: Swords"] = {
258248,
},
["AI Cast - Give Helmet"] = {
258251,
},
["AI Cast - Give Banner"] = {
258253,
},
["Scarica di Corruzione Vile"] = {
258255,
},
["Bomba di Spine"] = {
258257,
258258,
260148,
260149,
},
["Quest Credit - The Sea Shrine - Investigate"] = {
258263,
},
["Nisha è Vicina"] = {
258265,
309504,
},
["Nisha Guardian Spawn - Equipment Check"] = {
258267,
},
["Has Swords"] = {
258271,
},
["Zucca"] = {
258273,
258292,
},
["Pistol Shot - Kul Tiran Axe Spell Visual"] = {
258274,
},
["Has Staff"] = {
258275,
},
["Has Scythe"] = {
258276,
},
["Has Helmet"] = {
258277,
},
["Repellente Viscoso per Spine"] = {
258278,
},
["Has Banner"] = {
258279,
},
["Evocazione: Piccola Tika"] = {
258280,
274202,
},
["Nisha Guardian - Helmet"] = {
258281,
},
["Maintain Summon - Lil' Tika"] = {
258282,
},
["Ping Raptor Baby - Quest Complete"] = {
258283,
},
["Nisha Guardian - Banner"] = {
258284,
},
["Phase Prereq - Tea Party"] = {
258286,
},
["AI Cast - Give Weapon: Staff"] = {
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
["NON LA FACCIA"] = {
258295,
258296,
259375,
272143,
},
["Richiamo Falco Pescatore"] = {
258299,
},
["Playing Hard to Get"] = {
258301,
258330,
258331,
258332,
},
["Sparizione Tika"] = {
258302,
},
["Direttive di Natal'hakata"] = {
258308,
},
["Bwonsamdi Final Convo (DNT)"] = {
258311,
},
["Evocazione: Salton"] = {
258312,
},
["Kill Credit Loti"] = {
258314,
},
["Teletrasporto: Scenario"] = {
258315,
294631,
304327,
},
["Possesso Braccio"] = {
258316,
},
["Scudo Antisommossa"] = {
258317,
},
["Opened Bwonsamdi's Gate (DNT)"] = {
258319,
313730,
},
["Possesso Gamba"] = {
258320,
},
["Lama Sudicia"] = {
258321,
},
["Quest Credit - Jewel of the Tides - Talk to Salton"] = {
258322,
},
["Sea Shrine - Glow Effect"] = {
258325,
},
["Vapori Irritanti"] = {
258329,
},
["Portachiavi del Covo della Libertà"] = {
258333,
},
["Abandon - Remove Tracking Quests"] = {
258335,
},
["Barile dell'Oscuramento"] = {
258337,
258338,
258874,
258875,
258878,
},
["Palla di Neve Ghiacciata"] = {
258342,
},
["Gorilla Sleep On Spawn"] = {
258343,
},
["Event - Witch Trial Started"] = {
258345,
},
["Teletrasporto: Scena Finale"] = {
258348,
},
["Sparizione Teletrasporto"] = {
258351,
},
["End Fight Conversation"] = {
258353,
},
["Despawn Tortollan Summons"] = {
258358,
},
["Pila di Scarti"] = {
258365,
},
["Cosmetic Blood Horror"] = {
258367,
258368,
},
["Stretta del Distruttore"] = {
258373,
258375,
},
["Trick Shots Aimed Shot Targeting"] = {
258374,
},
["Trick Shots Rapid Fire Targeting"] = {
258376,
},
["Quest Credit - The Violet Shrine - Investigate"] = {
258377,
},
["Rakera Individuata"] = {
258380,
},
["Conversation: Rakera Spotted"] = {
258382,
},
["Difese Resilienti"] = {
258387,
},
["Stato del Fotografo"] = {
258389,
258395,
258396,
},
["Caposquadra del Mulino"] = {
258391,
},
["Pezzi di Armature"] = {
258393,
258397,
261713,
},
["Kill Credit - Armor Scraps - Normal"] = {
258394,
},
["Barge Ride, Summon T-Rex"] = {
258400,
},
["Sbarramento di Sangue"] = {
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
["Wicker Man Aura"] = {
258402,
},
["Forgiatura Titanica"] = {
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
["General Trigger 4"] = {
258414,
321878,
},
["Chiave di Primordio"] = {
258417,
},
["Summon Blood Troll Bat"] = {
258426,
},
["Connessione all'Arcobaleno"] = {
258428,
},
["Ascia del Boscaiolo"] = {
258430,
259001,
289744,
290150,
},
["Trigger Talanji Take a Breather (DNT)"] = {
258438,
},
["Evocazione: Taelia"] = {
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
["Barge Ride, Summon Blood Witch Cazex"] = {
258439,
},
["Summon Final T-Rex"] = {
258440,
258460,
},
["Trigger Talanji Trigger Finale (DNT)"] = {
258443,
},
["Quest Backup"] = {
258444,
258445,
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
["Escort Phase Exclusion Aura Cancel"] = {
258450,
},
["Tell Joan to Start Escort"] = {
258451,
},
["Recentemente Pietrificato"] = {
258453,
},
["Produzione Truppe"] = {
258456,
},
["Update Phase Shift - 25s Delay"] = {
258459,
},
["Quest Credit - The Storm Shrine - Investigate"] = {
258461,
},
["Akunda Liberato"] = {
258462,
281152,
},
["Coda per Viaggio nel Tempo: Ulduar"] = {
258464,
},
["Arto Incorporeo"] = {
258465,
258466,
},
["Isola"] = {
258467,
},
["Ricordo"] = {
258470,
258471,
262729,
262730,
279486,
283185,
283803,
315116,
335957,
335967,
336285,
340425,
340429,
360819,
365972,
369285,
369483,
434318,
442980,
443034,
443060,
457305,
457321,
457876,
1304189,
},
["Conversation: Rakera Remembers"] = {
258476,
},
["Savane Settentrionali"] = {
258477,
},
["Valtetra"] = {
258479,
258553,
},
["Sottomissione Elementi"] = {
258480,
},
["Vette di Petrartiglio"] = {
258481,
258555,
},
["Savane Meridionali"] = {
258482,
258557,
},
["Desolanda"] = {
258483,
258558,
},
["Millepicchi"] = {
258484,
258559,
},
["Feralas"] = {
258485,
258560,
},
["Acquemorte"] = {
258486,
258561,
},
["Tanaris"] = {
258487,
258562,
},
["Vilbosco"] = {
258488,
258563,
1288386,
},
["Fontefredda"] = {
258489,
258564,
},
["Cratere di Un'Goro"] = {
258490,
258565,
},
["Silitus"] = {
258491,
258566,
},
["Selva Pinargento"] = {
258492,
},
["Terre Spettrali"] = {
258493,
},
["Alture di Colletorto"] = {
258495,
},
["Altopiani d'Arathi"] = {
258497,
258567,
},
["Rovotorto Settentrionale"] = {
258498,
258568,
},
["Entroterre"] = {
258499,
258569,
},
["Capo di Rovotorto"] = {
258500,
258570,
},
["Terre Infette Occidentali"] = {
258501,
258571,
},
["Palude del Dolore"] = {
258502,
258572,
},
["Maleterre"] = {
258503,
258573,
},
["Gorgia Rovente"] = {
258504,
258574,
},
["Terre Devastate"] = {
258505,
258575,
},
["Steppe Ardenti"] = {
258508,
258576,
},
["Terre Infette Orientali"] = {
258509,
258577,
},
["Penisola del Fuoco Infernale"] = {
258510,
258578,
},
["Paludi di Zangar"] = {
258511,
258579,
},
["Foresta di Terokk"] = {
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
["Montagne Spinaguzza"] = {
258514,
258582,
},
["Valle di Torvaluna"] = {
258516,
258584,
258604,
455234,
},
["Dracombra"] = {
258519,
258587,
},
["Colli Bradi"] = {
258520,
258588,
455238,
},
["Zul'drak"] = {
258521,
258589,
},
["Monte Hyjal"] = {
258526,
258593,
455229,
},
["Vashj'ir"] = {
258527,
258594,
},
["Rocciafonda"] = {
258528,
258595,
},
["Uldum"] = {
258529,
258596,
455232,
},
["Alture del Crepuscolo"] = {
258530,
258597,
300078,
300079,
455233,
1219112,
},
["Foresta di Giada"] = {
258531,
258598,
450734,
},
["Valle dei Quattro Venti"] = {
258532,
258599,
455553,
},
["Giungla di Krasarang"] = {
258533,
258600,
},
["Massiccio del Kun-Lai"] = {
258534,
258601,
451776,
},
["Steppe di Tong Long"] = {
258535,
258602,
},
["Distese del Terrore"] = {
258536,
258603,
},
["Landa di Fuocogelo"] = {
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
["Guglie di Arakk"] = {
258540,
258607,
},
["Exit Barge Phase (DNT)"] = {
258545,
258547,
},
["Conversation: Jakra'zet's Plan"] = {
258546,
},
["Rivafosca"] = {
258548,
285803,
285804,
285805,
288172,
288174,
290266,
290268,
},
["Marche Occidentali"] = {
258549,
},
["Loch Modan"] = {
258550,
},
["Isola Brumacremisi"] = {
258551,
},
["Montagne Crestarossa"] = {
258552,
},
["Boscovespro"] = {
258554,
1263003,
},
["Paludi Grigie"] = {
258556,
},
["Campana del Coscritto"] = {
258609,
},
["Canalizzazione Magica"] = {
258616,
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
["Scossa Sismica Risonante"] = {
258622,
258628,
471894,
1213143,
},
["Prisoner Intro Conversation"] = {
258623,
},
["Prisoner Outro Conversation"] = {
258624,
},
["Scossa d'Assestamento Risonante"] = {
258627,
},
["Danza Glaciale"] = {
258636,
258637,
},
["Acquamarea Infusa"] = {
258638,
},
["Trappola delle Fogne"] = {
258639,
},
["Quest Credit - Not All That Glitters - First Objective"] = {
258641,
},
["Sovraccarico di Ritorno"] = {
258643,
},
["Supercura"] = {
258644,
},
["Rubellite - Swim Speed Bonus +5% (DNT)"] = {
258645,
},
["Liberazione Saurolisco"] = {
258655,
},
["Anello da Arrampicata"] = {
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
["Cosmetic Blue Gem - Aura"] = {
258682,
},
["Jeremy's Test Spell"] = {
258688,
258813,
},
["Taglio Carne"] = {
258691,
},
["Backup Credit - Find Edwin"] = {
258692,
},
["Backup Credit - Save  Edwin"] = {
258693,
},
["Reset Ping"] = {
258694,
258708,
259789,
261929,
266062,
266138,
280243,
319442,
},
["Ghiaccio Rinvigorente"] = {
258697,
},
["Oro Corrotto"] = {
258703,
258709,
277072,
},
["Backup Credit - Save  Edwin, Again"] = {
258710,
},
["Dardo Acqueo"] = {
258713,
},
["Salvataggio Graffietta"] = {
258717,
},
["Graffiato!"] = {
258718,
},
["Giant Jewel - Cosmetic"] = {
258720,
},
["Feticcio Suino Appeso"] = {
258721,
},
["Pozza Grottesca"] = {
258723,
},
["Produzione Veicoli"] = {
258728,
},
["Filtro in Sottofondo"] = {
258730,
},
["Potenza di Sargeras"] = {
258731,
},
["Fischietto Militare"] = {
258737,
261734,
},
["Bendato"] = {
258742,
1246980,
},
["Filtro Terre del Fuoco"] = {
258749,
258820,
},
["Filtro Gelidanima"] = {
258750,
258818,
},
["Filtro Sha"] = {
258751,
258819,
},
["Filtro Crepuscolo"] = {
258752,
258815,
},
["Bufera di Neve"] = {
258754,
258755,
1281638,
},
["Controllo Spalle"] = {
258756,
},
["Lancio Pagaia"] = {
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
["Evocazione: Baine"] = {
258763,
258764,
285361,
},
["Vault Gem - Blue Beam"] = {
258765,
},
["Vault Gem - Green Beam"] = {
258766,
},
["Vault Gem - Red Beam"] = {
258767,
},
["Taglio Lacerante"] = {
258768,
260291,
},
["Smeraldo Infranto"] = {
258774,
},
["Zaffiro Infranto"] = {
258775,
},
["Getto di Mare"] = {
258777,
258778,
258779,
},
["First 3 Shrines Complete - Samuel RP"] = {
258784,
},
["Impatto Popcorn"] = {
258786,
},
["Marea"] = {
258787,
},
["Completo del Boscaiolo"] = {
258788,
259335,
259337,
259338,
},
["Evocazione: Pike"] = {
258790,
264664,
283298,
},
["Cosmetic - Reading Book, Standing"] = {
258793,
273259,
389531,
393603,
397765,
},
["Blocco di Ghiaccio Rigenerativo"] = {
258794,
},
["Mosca Luminosa"] = {
258796,
258797,
},
["Modello: Focus di Martelgemma"] = {
258800,
},
["Ectoesplosione"] = {
258802,
},
["Filtro Argus"] = {
258803,
258811,
258817,
},
["Nebbia Vudù"] = {
258806,
},
["Calderone Ribollente"] = {
258807,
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
["Ecco!"] = {
258812,
},
["Da'jul's Fire Stance (DNT)"] = {
258816,
},
["Testing Testing 123"] = {
258821,
},
["Falce Laceranime"] = {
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
["Calderone Rovinato"] = {
258844,
},
["Manafiera dei Nobili Oscuri"] = {
258845,
},
["Set Threat -1 [DNT]"] = {
258847,
263146,
},
["Casco da Immersione Vecchio"] = {
258852,
},
["Rimozione Fantasmi"] = {
258853,
},
["Quest Credit - The Missing Chapter - Search for Clues"] = {
258856,
},
["Rottura Essenza"] = {
258860,
320338,
},
["Creazione Traduzione"] = {
258861,
},
["Ricerca Costrutto Infranto"] = {
258862,
},
["Intervento del Profeta"] = {
258870,
},
["Tutore del Capo Tribù"] = {
258880,
258884,
},
["Scia di Rovina"] = {
258881,
258883,
},
["In Lutto"] = {
258882,
},
["Zanna di Gahz'rilla"] = {
258885,
},
["Ciclo dell'Odio"] = {
258887,
1214887,
1214890,
},
["Morso di Serra'kis"] = {
258896,
},
["Pallottola Penetrante"] = {
258901,
},
["Piattaforma Amplificante PTN-ZA"] = {
258902,
258910,
},
["Uovoso"] = {
258904,
},
["Fiamme Interiori"] = {
258935,
258938,
329422,
329423,
},
["Evocazione: Tenente Albachiara"] = {
258940,
263740,
},
["Mantenimento Evocazioni"] = {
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
["Mano di Antu'sul"] = {
258942,
258943,
},
["Kill Credit: Entranced Soldiers rescued"] = {
258944,
},
["Squarciasega"] = {
258946,
},
["First 3 Shrines Complete - Seshuli RP (DNT)"] = {
258947,
},
["Mask Interact 1"] = {
258952,
258961,
},
["Mask Interact 2"] = {
258953,
258962,
},
["Talwar dell'Acquascura"] = {
258954,
},
["Mask Interact 3"] = {
258955,
258963,
},
["Evocazione: Fratello Pike"] = {
258958,
269633,
272446,
},
["Abandon Ping"] = {
258959,
},
["Cosmetic State Effects"] = {
258964,
},
["Mannaia di Ghiotton"] = {
258969,
},
["Catalizzatore d'Azerite"] = {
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
["JKL - Missile Test"] = {
258975,
},
["Sciabola Diabolica"] = {
258976,
},
["Lama Crudele"] = {
258978,
},
["Vilspada Sanguinaria"] = {
258981,
},
["Incarico Speciale"] = {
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
["Guanti Lunghi Taglienti"] = {
258984,
},
["Ascia del Morso dell'Alligatore"] = {
258989,
},
["Artiglio di Celebras"] = {
259003,
},
["Scettro della Principessa Theradras"] = {
259004,
},
["Lama dell'Oscurità Eterna"] = {
259005,
},
["Arco Venefico"] = {
259006,
},
["Pugnale Rabbiafredda"] = {
259007,
},
["Sferza del Satiro"] = {
259008,
},
["Assalto dell'Idra"] = {
259009,
1289223,
1289224,
},
["Broken Gate Approach Boss Whisper"] = {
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
["Passaggio Secchio d'Acqua"] = {
259036,
},
["Evocazione: Cadavere"] = {
259040,
347053,
356282,
},
["Piazzamento Totem del Vudù di Jangalar"] = {
259041,
},
["Teach Taxi Node: K3, Storm Peaks"] = {
259042,
},
["Raffica di Braci"] = {
259043,
},
["Pedaggio Infausto"] = {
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
["Cancelli Raggiunti"] = {
259045,
},
["Carry Crate (Troll Male)"] = {
259046,
259050,
},
["Anima Posseduta"] = {
259048,
277758,
277762,
284212,
325662,
340489,
},
["Chuck Crate"] = {
259049,
},
["Sharpen Weapon (Troll Male)"] = {
259051,
},
["Water Dissolve Out"] = {
259053,
},
["Impatto dell'Acqua"] = {
259054,
278761,
451052,
},
["Forward Thrust"] = {
259065,
},
["Tiro Bonus 3.0"] = {
259072,
},
["Evocazione: Bracciante del Battaglione"] = {
259073,
},
["Accensione..."] = {
259082,
275677,
},
["Boscaiolo"] = {
259083,
259340,
1233533,
1233534,
1233636,
1266232,
},
["Reap Soul"] = {
259088,
},
["Warfront NPC"] = {
259089,
265395,
265398,
265399,
265400,
266161,
279514,
},
["Finale di Zuldazar"] = {
259090,
},
["Zuldazar Finale - Final Stage"] = {
259091,
},
["Kill Credit: Evidence collected"] = {
259093,
},
["Teletrasporto: Lordaeron"] = {
259094,
},
["Salute Casuale, 30-50%"] = {
259095,
},
["COSMETIC - Bonfire (DNT)"] = {
259096,
280981,
},
["Schivata Furba"] = {
259099,
259102,
},
["Instabilmente Malefico"] = {
259103,
259107,
259108,
259109,
},
["Espulsione Passeggero 1"] = {
259104,
452050,
1218980,
},
["Instabilmente malefico"] = {
259112,
259113,
259114,
259115,
},
["Maschera della Morte Tiki"] = {
259116,
},
["Conversation: Rikal Reacts"] = {
259117,
},
["Portale: Totem del Fulmine"] = {
259122,
},
["Fatalmente Corrotto"] = {
259123,
},
["Molestia"] = {
259126,
},
["Fiamma Tiki"] = {
259127,
259130,
},
["Piazzamento Cannone"] = {
259137,
},
["DEBUG - Get Cursor Loc"] = {
259142,
},
["Rovesciamento Crescita"] = {
259143,
},
["Riduzione..."] = {
259144,
},
["Richiamo degli Abissi"] = {
259148,
264595,
264940,
267299,
267304,
267306,
446079,
446080,
446081,
464931,
},
["Possesso Bevanda"] = {
259149,
},
["Boost 2.0 [DemonHunter|Havoc] - Set CD for Eye Beam for practice"] = {
259153,
},
["Furia..."] = {
259154,
},
["Evocazione: Tenente Bauer"] = {
259155,
},
["Evocazione: Specialista Wembley"] = {
259156,
},
["Bauer è Vicino"] = {
259157,
},
["Wembley è Vicino"] = {
259158,
},
["Evocazione: Alleati"] = {
259159,
},
["Scatto Sbudellante"] = {
259160,
},
["Velocità di Gonk"] = {
259161,
},
["Pallottola Assassina"] = {
259162,
},
["Atterraggio Esplosivo"] = {
259163,
},
["Pronto a Remare"] = {
259164,
},
["Misterificazione"] = {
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
["Arpione degli Zeth'jir"] = {
259173,
259276,
259305,
259312,
259314,
259316,
},
["Tavolo di Costruzione"] = {
259175,
},
["Uccisione Signore della Guerra Zul-Ka"] = {
259177,
},
["Atal'dazar"] = {
259178,
},
["Boost 2.0 [DemonHunter|Havoc] - Advanced Combat B - Watcher"] = {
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
["Kris Mareale Recuperato"] = {
259193,
},
["Assorbimento Mojo"] = {
259194,
},
["Segnalatore Abissale Depredato"] = {
259196,
},
["Coprispalle dell'Invocatore dell'Onda Recuperato"] = {
259197,
},
["Kill Credit: Kraken slain"] = {
259198,
},
["Anime Recuperate"] = {
259199,
},
["Credit - Carved Stone Clue Four"] = {
259200,
},
["Calcavuoto Malastella"] = {
259202,
1272855,
},
["Coprispalle dell'Invocatore dell'Onda"] = {
259203,
259475,
},
["Ormeggi Distrutti"] = {
259204,
},
["Spirito dell'Oro"] = {
259205,
},
["Dama Sacraonda Uccisa"] = {
259206,
},
["Anima Recuperata"] = {
259207,
331146,
},
["Ormeggio Distrutto"] = {
259208,
},
["Evocazione: Spirito dell'Oro"] = {
259209,
},
["Constellar Combat Checker"] = {
259210,
},
["Stallone dell'Ammiragliato"] = {
259213,
},
["Despawn Summons and Update Phase"] = {
259215,
262123,
},
["Vol'Jamba Phasing"] = {
259221,
},
["Guida Har'leena"] = {
259223,
},
["Dardo di Penne Soporifero"] = {
259226,
261567,
},
["Set Health 10% (DNT)"] = {
259227,
1261556,
},
["Spezzaonde"] = {
259232,
277216,
426762,
},
["Barriera Vudù"] = {
259233,
},
["Feticcio di Jin'tiki"] = {
259234,
},
["Prigione di Pietra Runica"] = {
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
["Void Rift Incoming Visual"] = {
259248,
},
["REUSEME"] = {
259249,
259534,
372720,
372752,
372867,
372889,
},
["Credit - Recruit Inducted"] = {
259251,
},
["Ding!"] = {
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
["Spazzata Gelida"] = {
259264,
384385,
},
["Blood Absorb (DNT)"] = {
259265,
},
["Blood Infuse (DNT)"] = {
259266,
},
["Acceso!"] = {
259267,
259289,
},
["Clear Taxi Aura"] = {
259269,
},
["Raptor Strike"] = {
259271,
},
["Assalto Fiancheggiato"] = {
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
["Leave Area RP"] = {
259274,
},
["PRINT ALL INCOMING SPELL DAMAGE"] = {
259280,
},
["Player Objective Advert"] = {
259286,
},
["It's Lit!"] = {
259287,
},
["General Trigger 7"] = {
259288,
270111,
270112,
},
["Espulsione Ritardata"] = {
259292,
},
["Serpent Sting"] = {
259293,
},
["Morso Spregevole"] = {
259296,
},
["Credit - Notes Taken"] = {
259297,
},
["Manciata di Penne"] = {
259300,
},
["Affondo Ampio"] = {
259302,
295492,
295493,
316855,
344935,
},
["Raggio della Fenditura di Alleria"] = {
259307,
},
["Raggio della Fenditura Arcana"] = {
259308,
},
["Reverse Cast Ride Vigil Hill Cannon"] = {
259310,
},
["Guida Cannone di Colle Vigile"] = {
259311,
},
["Rabbia Insaziabile"] = {
259313,
405407,
438041,
},
["Raggio della Fenditura di Fuoco"] = {
259317,
},
["Vigore Abissale"] = {
259318,
},
["Attacchi con Arpione"] = {
259319,
},
["Pugno Gelido"] = {
259323,
},
["Formazione d'Azerite"] = {
259326,
},
["Torrente Congelante"] = {
259329,
259352,
},
["Zona di Sabbia"] = {
259330,
413329,
413332,
},
["Modello: Penna Rosso Sangue di Lana'thel"] = {
259346,
},
["Samuel Notato"] = {
259347,
},
["Ordini per Samuel"] = {
259348,
},
["Invio Pike a Casa"] = {
259351,
},
["Rimozione Fratello Pike"] = {
259354,
},
["Credit - Ritual Circle"] = {
259356,
},
["Stendardo da Battaglia dei Marefiero"] = {
259357,
259360,
},
["Sanguine Feather Quill of Lana'thel - Inventory Buff"] = {
259358,
},
["Risveglio Pietre"] = {
259359,
},
["Ping Raptor Baby - Discover Chief's Corpse"] = {
259371,
},
["Kill Credit - Rescue Tika"] = {
259372,
},
["Teletrasporto: Telogrus"] = {
259377,
},
["Lancio Testa di Pesce"] = {
259378,
},
["Assalto del Comandante"] = {
259380,
},
["Check if part 2 quests have been accepted (DNT)"] = {
259381,
},
["Lacerazione del Guscio"] = {
259382,
303215,
},
["Chele Dominate di Yogg-Saron"] = {
259384,
282121,
},
["Risveglio Mareale"] = {
259386,
259576,
},
["Furia della Mangusta"] = {
259388,
282223,
1252708,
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
["Shu-Zen, la Sentinella Divina"] = {
259395,
},
["Credit - Cellar Explored"] = {
259401,
},
["Spatial Rift - HIDER"] = {
259407,
},
["Banchetto di Bordo"] = {
259409,
259418,
259419,
259420,
},
["Banchetto Abbondante del Capitano"] = {
259410,
259421,
259422,
259423,
},
["Tiramisù di Kul Tiras"] = {
259411,
259412,
259413,
},
["Cosciotti Glassati"] = {
259414,
259415,
259416,
},
["Crostatine di Bacche"] = {
259424,
259425,
259426,
},
["Fritto Misto di Palude"] = {
259427,
259428,
259429,
},
["Pescegatto Grigliato"] = {
259430,
259431,
259432,
},
["Lonza Stagionata"] = {
259433,
259434,
259435,
},
["Pane dei Loa"] = {
259436,
259437,
259438,
},
["Torta del Marinaio"] = {
259439,
259440,
259441,
},
["Cumpàsticcio"] = {
259442,
259443,
259444,
},
["Barracuda Speziato"] = {
259445,
259446,
259447,
},
["Assaltatore Titanico"] = {
259461,
259677,
},
["Esplosione T-Rex"] = {
259463,
},
["Dono di Gonk"] = {
259473,
272118,
277236,
},
["Reagente Ardente"] = {
259474,
280497,
},
["Kris Mareale"] = {
259476,
265333,
265336,
265749,
},
["Segnalatore Abissale"] = {
259477,
264859,
264864,
264868,
265601,
},
["Dono di Pa'ku"] = {
259480,
272119,
277124,
285976,
},
["Capitano Alleato"] = {
259481,
},
["Essenza Camuffata"] = {
259488,
},
["Braciole Oliate"] = {
259494,
259498,
},
["Bomba di Fuocobrado"] = {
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
["Rilascio Essenza"] = {
259497,
},
["Presentazione Paramenti"] = {
259502,
259515,
274958,
278549,
},
["Risveglio Peone"] = {
259505,
268033,
},
["ISPEZIONE DI SICUREZZA"] = {
259506,
},
["Titan Conversation (DNT)"] = {
259508,
},
["Make Chum"] = {
259509,
},
["Guardiano della Primavera"] = {
259510,
275263,
},
["Pietra Evocatrice"] = {
259513,
260814,
},
["Mostra Pietra Evocatrice"] = {
259514,
259518,
},
["Bolster Portal"] = {
259517,
},
["Artigli Vili"] = {
259519,
472327,
},
["Sigillo"] = {
259527,
395479,
395484,
395485,
395494,
395500,
473270,
1247800,
},
["Event - Cleardawn Leaves"] = {
259530,
},
["Spirito del Loa"] = {
259535,
},
["Arrivo Teletrasporto"] = {
259544,
},
["Offerta..."] = {
259546,
},
["Evocazione: Gral"] = {
259548,
},
["Sedia da Pesca di Harold"] = {
259549,
259566,
},
["Cazzotto Vigoroso"] = {
259551,
},
["Teletrasporto: Terre Spettrali"] = {
259553,
},
["Bloodbound Ledger - Kill Credit"] = {
259555,
},
["Frugaombra"] = {
259562,
266115,
283105,
301168,
},
["Scudo del Guardiano dei Titani"] = {
259570,
},
["Titan Hezrel Ride (STM)"] = {
259577,
},
["Argus Mythic Heal"] = {
259581,
},
["Escremento Parabolico"] = {
259582,
},
["Impostazione Assedio"] = {
259585,
},
["Bruciatura di Fuocobrado"] = {
259587,
},
["Bloodbound Ledger - Missile - Left Hand - SCS"] = {
259588,
},
["Accepted"] = {
259589,
},
["Ira di Azshara"] = {
259590,
265329,
},
["Bloodbound Ledger - Missile - Right Hand - SCS"] = {
259591,
},
["Va!"] = {
259593,
},
["Trigger Self and Summons"] = {
259596,
},
["Tutti ai Cannoni"] = {
259605,
259607,
},
["Apocalisse Sanguinaria"] = {
259610,
},
["Protezione di Hezrel"] = {
259611,
},
["Scritti del Sacrificio"] = {
259612,
259624,
259628,
},
["Dilemma del Prigioniero"] = {
259614,
260263,
266463,
266465,
266472,
267601,
},
["Warn about Bloody Apocalypse (DNT)"] = {
259617,
},
["Squarcio Orribile"] = {
259618,
},
["Marciume Sconfinato"] = {
259621,
259727,
259830,
259845,
273055,
273056,
277732,
280567,
},
["Corse con Pinguini da Slitta"] = {
259622,
281133,
},
["Pausa Fortunata"] = {
259630,
},
["Penguin Slide Override"] = {
259631,
},
["Favore di Rastakhan"] = {
259654,
},
["Caduta Divertente di Volapiume"] = {
259658,
},
["Evocazione: Guardiano - Avatar del Sacrificio"] = {
259663,
},
["Avatar del Sacrificio"] = {
259664,
},
["Contratto di Sangue: Sacrificio"] = {
259665,
259666,
},
["Summon Talanji to ride Hezrel (DNT)"] = {
259667,
},
["Detonazione Baccello di Spore"] = {
259668,
},
["Rallentato dalla Neve"] = {
259669,
},
["Soak (Dest)"] = {
259671,
259672,
259673,
},
["Kite Beam (Highmountain, Triangle)"] = {
259680,
},
["Kite Beam (Highmountain, Eagle)"] = {
259681,
},
["Potenziamento..."] = {
259684,
},
["Carry Crate (Horde) With Kneeling"] = {
259686,
},
["Caccia allo Yeti"] = {
259687,
},
["Brama di Miele"] = {
259688,
},
["Cancel Yeti Chase"] = {
259689,
},
["Benedizione di Gral"] = {
259690,
262556,
299760,
299761,
299763,
299765,
299775,
299782,
},
["Lancio Frutta"] = {
259698,
305991,
356403,
367111,
367175,
425115,
},
["Teleport to Pengling Sledding Start"] = {
259699,
},
["Area di Negazione"] = {
259700,
259701,
259702,
259704,
418218,
},
["Brutosauro Carovana"] = {
259705,
},
["Dog Ping"] = {
259713,
},
["Spore Decadenti"] = {
259714,
273226,
324883,
},
["Brivido di Gral"] = {
259722,
},
["Distruzione Circolo del Vincolo"] = {
259726,
263864,
},
["Raccolto Putrescente"] = {
259732,
259888,
},
["Rianimazione Berserker"] = {
259733,
},
["Balzo Scioccante"] = {
259734,
259736,
294110,
294115,
},
["Orecchie Tappate"] = {
259737,
},
["Zone Aura - Screen Effect - Pen and Ink"] = {
259738,
},
["Artigli di Pietra"] = {
259739,
343159,
},
["Saltatore del Pantano Verde"] = {
259740,
},
["Raccoglitore Dolcedorso"] = {
259741,
},
["Pergamena della Mano del Destino"] = {
259742,
259876,
263714,
},
["Black Slime - Aggro Visual"] = {
259743,
},
["Cancelli del Bastione"] = {
259745,
},
["Montante del Destino"] = {
259747,
259770,
},
["Black Ink - Aggro Player"] = {
259748,
},
["Retaggio di Lei Shen"] = {
259750,
259753,
},
["Sasso del Destino"] = {
259752,
},
["Evocazione: Verrospino nel Panico"] = {
259757,
},
["Forbici del Destino"] = {
259759,
},
["Pietra da Affilatura"] = {
259761,
448794,
},
["Client Scene - Introduzione - Impostazione"] = {
259762,
},
["Carta del Destino"] = {
259764,
259818,
},
["Richiamo della Mano del Destino"] = {
259769,
},
["Carica Sacra"] = {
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
["Dardo Crepitante"] = {
259774,
},
["Assalto Divino"] = {
259777,
259778,
259782,
},
["Fortuna del Destino"] = {
259779,
259781,
},
["Raggio d'Anima"] = {
259786,
313931,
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
["Rinfresco del Destino"] = {
259794,
},
["Strofinamento con Spazzola"] = {
259795,
},
["Lucky (Remove Aura)"] = {
259796,
},
["Doomed (Remove Aura)"] = {
259797,
},
["Inzuppato di Miele"] = {
259798,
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
["Fiasca di Fuoco dei Vulpera"] = {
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
["Mantenimento Evocazione: Humphrey"] = {
259810,
},
["Hand of Fate Vanish (DNT)"] = {
259811,
},
["Conjured Ancient Trample (DNT)"] = {
259815,
},
["Trasporto Brocca"] = {
259816,
},
["Balista Frangicieli"] = {
259819,
286399,
},
["Setacciamento Delicato"] = {
259820,
260035,
268805,
},
["Possesso Brocca"] = {
259822,
},
["Artiglio Tagliente"] = {
259825,
302295,
388745,
464825,
},
["Kill Credit - Dirt Pile"] = {
259826,
},
["Ritual Complete - Kill Credit"] = {
259828,
},
["Lama Massiccia"] = {
259832,
277373,
},
["Annuncio di Pa'ku"] = {
259834,
},
["Rezan Conversation"] = {
259835,
},
["Runa Attivata"] = {
259838,
},
["Globo di Sangue"] = {
259839,
260587,
260588,
287593,
},
["Creazione Fuoco Alchemico"] = {
259841,
},
["S.E.L.F.I.E Pose (Blood Elf Male)"] = {
259842,
},
["Flex Pose (Blood Elf Female)"] = {
259844,
},
["Dissipate (DNT)"] = {
259847,
337933,
},
["Schianto Riverberante"] = {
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
["Bruciatura Chimica"] = {
259852,
259853,
259856,
},
["Zanna"] = {
259855,
389112,
},
["Evocazione: Lyco"] = {
259860,
},
["Spore Pod hit by Boss Ability"] = {
259862,
},
["Gallina Cruda"] = {
259863,
259866,
259871,
259881,
259882,
},
["Fiducia Perduta"] = {
259869,
322818,
},
["Trigger Remove Saltpeter"] = {
259877,
},
["Aggiunta Nitrato di Potassio"] = {
259878,
},
["Making Alchemical Fire Failed"] = {
259879,
},
["Falconhurst Alchemist Minigame Tracking Aura"] = {
259884,
},
["Remove a Stack of Falconhurst Alchemist Minigame Tracking Aura"] = {
259887,
},
["Head Cosmetic - Idej"] = {
259889,
},
["Installazione Nucleo"] = {
259890,
473406,
1216649,
},
["Fuoco per Arrostire"] = {
259893,
259894,
259896,
259897,
273270,
},
["Gas Nocivo"] = {
259898,
304769,
450128,
450131,
450133,
},
["Evocazione: Ripulitore"] = {
259901,
263033,
265641,
},
["Trigger Remove Hearthbloom"] = {
259902,
},
["Spruzzo di Condimento"] = {
259903,
259912,
},
["Aggiunta Bocciolo del Focolare"] = {
259905,
},
["Evocazione: Penny Mantoduro"] = {
259908,
},
["Scorta a Penny Mantoduro"] = {
259909,
},
["Trigger Remove Sulfur"] = {
259910,
},
["Aggiunta Solfuro"] = {
259914,
},
["Aggiunta Linfa Instabile"] = {
259915,
},
["Trigger Remove Volatile Sap"] = {
259916,
},
["Cancel Sweeper Aura"] = {
259917,
263031,
},
["Carry Plate (Taco) With Work - Zandalari Female"] = {
259920,
},
["Carry Plate (Pepper) With Work - Zandalari Female"] = {
259922,
},
["Reclutamento Peoni"] = {
259923,
},
["Coda per la Battaglia di Stromgarde"] = {
259925,
275149,
},
["Annullamento Scorta Penny"] = {
259926,
},
["Ping Gravy Target"] = {
259927,
},
["Gallina Deliziosa"] = {
259932,
},
["Ordini di Falconeria"] = {
259934,
},
["Annullamento Ordini di Falconeria"] = {
259935,
},
["Evocazione: Gallina Deliziosa"] = {
259936,
},
["Evocazione: Winston"] = {
259937,
},
["Stivale d'Acciaio"] = {
259939,
},
["Esplosione Propellente"] = {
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
["Lancio Fiasca di Fuoco"] = {
259941,
},
["Void Summons (DNT)"] = {
259951,
263065,
},
["Missile d'Ossa"] = {
259952,
},
["Completamente Sazio"] = {
259953,
},
["Carry Bottle (Monkey) With Work - Zandalari Female"] = {
259954,
},
["Carry Bottle (Skull) With Work - Zandalari Female"] = {
259955,
},
["GROSSA Detonazione Baccello di Spore"] = {
259958,
},
["Aggro Winston"] = {
259961,
},
["Cursed Falcon Area Trigger"] = {
259962,
},
["Attack Winston"] = {
259963,
},
["Espulsione Falco"] = {
259967,
},
["Raggio del Baccello di Spore"] = {
259968,
},
["Crawgling Validate"] = {
259969,
},
["Drum (Goblin Male)"] = {
259972,
},
["Drum (Zandalari Male)"] = {
259974,
},
["Urok Chewing (DNT)"] = {
259976,
},
["Nessun Trucco!"] = {
259977,
},
["Torrente Fiammeggiante"] = {
259978,
259981,
259985,
},
["Evocazioni: Grifoni"] = {
259988,
},
["Dreadtick Burst (DNT)"] = {
259989,
259991,
260003,
267941,
},
["Assalto Perspicace"] = {
259990,
},
["Dardi Statici"] = {
259993,
260015,
},
["Scatto dell'Artiglio"] = {
259994,
1254816,
},
["Crawgling bond"] = {
259996,
},
["Voracità degli Elementi"] = {
259999,
},
["Richiamo della Regina delle Sabbie"] = {
260001,
},
["Rilegatura"] = {
260002,
260004,
260358,
435503,
458507,
},
["Drum (Orc Female)"] = {
260005,
},
["Sconcerto"] = {
260009,
},
["Cosmetic - SitHigh and Drink Breakable (Zandalari Bottle)"] = {
260010,
265886,
},
["Rapporto Informativo dell'IR: 7"] = {
260012,
},
["Vulnerable to Hungering Souls"] = {
260022,
},
["Trigger Saltpeter Visual"] = {
260027,
},
["Trigger Hearthbloom Visual"] = {
260028,
},
["Trigger Sulfur Visual"] = {
260029,
},
["Trigger Volatile Sap Visual"] = {
260030,
},
["Throw Hearthbloom Visual"] = {
260038,
},
["Don't See New Corpses - (DNT)"] = {
260041,
},
["Cancel Don't See New Corpses - (DNT)"] = {
260042,
},
["Ragnatela Infuocata"] = {
260043,
},
["Ruggito Ribelle"] = {
260047,
},
["Brush With Death - Begin Scene A"] = {
260049,
},
["Hold Palm Leaf"] = {
260050,
},
["Cascata Entropica"] = {
260051,
260056,
},
["Insetticida per Zecche del Terrore"] = {
260060,
},
["Strazio Malvagio"] = {
260067,
260266,
267108,
272237,
},
["Saggezza dei Cieli"] = {
260070,
},
["Throw Sulfur Visual"] = {
260071,
},
["Throw Saltpeter Visual"] = {
260076,
},
["Throw Volatile Sap Visual"] = {
260077,
},
["Richiamo Croglino"] = {
260078,
},
["Dardo Cocente"] = {
260089,
304821,
449824,
},
["Dardo di Balestra"] = {
260094,
260095,
260144,
},
["Cursed Crossbowman Area Trigger"] = {
260097,
},
["Fade to Black"] = {
260099,
},
["Scatto d'Ira Squarciante"] = {
260100,
260101,
},
["Palle di Cannone Caricate"] = {
260104,
260106,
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
["Taccuino Sporco di Miele"] = {
260114,
},
["Brush With Death - Cancel Scene"] = {
260115,
},
["Brush With Death - Cancel Scene - Targeted"] = {
260116,
},
["Enchanted Pen - Vehicle"] = {
260117,
},
["Brush With Death - Begin Scene C"] = {
260118,
},
["Brush With Death - Slow Speed"] = {
260119,
},
["Drustvar Intro"] = {
260120,
260121,
},
["Death Realm Phase Out"] = {
260122,
265739,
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
["Avviso Caverna"] = {
260128,
},
["Perla Iridescente"] = {
260130,
299098,
},
["Hanging Man Aura"] = {
260133,
},
["Rasato"] = {
260134,
},
["Cervello Marcio"] = {
260145,
},
["Perla Imperfetta"] = {
260146,
},
["Siege Over, Move Cleardawn to Mayor"] = {
260150,
},
["Seduto e Bevi"] = {
260152,
},
["Armato e Pronto"] = {
260153,
260167,
276149,
},
["Check if part 2 quests have all been accepted (DNT)"] = {
260155,
},
["Tell Cleardawn to Make clone then move to Loc B"] = {
260156,
},
["Spazio Sacro"] = {
260157,
},
["Interruzione Tiro"] = {
260158,
},
["Irresistibile"] = {
260160,
},
["Cavallo Pomellato"] = {
260172,
},
["Gran Destriero Fumoso"] = {
260173,
},
["Mulo da Soma Terrorizzato"] = {
260174,
},
["Mantodorato"] = {
260175,
},
["Proudmoore Horse 2"] = {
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
["Potenziamento dei Jambani"] = {
260188,
263558,
},
["Configurazione: Trivella"] = {
260189,
},
["Configurazione: Combattimento"] = {
260190,
},
["Vampata del Vuoto"] = {
260191,
260337,
},
["Brush With Death - Quest Abandon"] = {
260192,
},
["Urto della Trivella"] = {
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
["Morso del Vuoto"] = {
260196,
},
["Destino Inevitabile"] = {
260197,
},
["Loa Dissolve Out (DNT)"] = {
260198,
},
["Richiamo del Loa"] = {
260203,
271985,
271987,
274920,
},
["Sguardo Vudù"] = {
260205,
},
["Tell player to summon Torga (DNT)"] = {
260206,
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
["Vuoto Persistente"] = {
260215,
424961,
424966,
1270371,
1287810,
1287812,
},
["Evocazione: Brug"] = {
260219,
},
["Tattiche di Guerriglia"] = {
260221,
264332,
},
["Avviso"] = {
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
1289979,
},
["Tiri Precisi"] = {
260240,
260242,
270436,
270437,
1257703,
},
["Morso dell'Idra"] = {
260241,
282907,
282908,
},
["Training Dummy - Zandalari Mask 01"] = {
260245,
},
["Bramasangue"] = {
260248,
260249,
262336,
262343,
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
["Appostamento..."] = {
260255,
260261,
},
["Arcane Cosmetic"] = {
260259,
},
["Wicker Beast Vignette Start"] = {
260260,
260296,
},
["Affondo Squilibrato"] = {
260265,
},
["Spazzata del Vuoto"] = {
260269,
260270,
260272,
260273,
},
["Follia M.O.J.O."] = {
260277,
},
["Goldfield's War Cleanup"] = {
260278,
},
["Punta della Lancia"] = {
260285,
260286,
381653,
381654,
381657,
460852,
471536,
1280140,
},
["Ventaglio di Aghi"] = {
260293,
},
["Bolas Artiche"] = {
260297,
390231,
390232,
},
["Trama d'Anime"] = {
260300,
260301,
260302,
},
["Precisione da Cecchino"] = {
260309,
269576,
},
["Cannone Alfa"] = {
260318,
260323,
1214799,
1214819,
1216794,
1216795,
},
["Wicker Beast Vignette Reset"] = {
260319,
},
["Druida da Guerra Loti"] = {
260328,
262083,
},
["Marchio del Branco da Guerra"] = {
260329,
262084,
},
["Rapaci"] = {
260331,
},
["Surriscaldamento Munizioni"] = {
260335,
260336,
260338,
260339,
},
["Kill Credit: Weapon Looted"] = {
260345,
},
["Evocazione: Zecca del Sangue"] = {
260353,
260768,
},
["Singolarità Nullificante"] = {
260354,
260359,
260374,
260378,
},
["Marchio della Regina Banshee"] = {
260356,
},
["Effetto Impatto Missile"] = {
260357,
},
["Book of Binding Lightning Visual"] = {
260361,
},
["Campo di Vincolamento"] = {
260363,
260370,
},
["Affondo dell'Artiglio"] = {
260365,
260366,
265528,
},
["Flusso Continuo"] = {
260367,
342076,
},
["Summon Blood Tick - Tantrum"] = {
260368,
},
["Scudo di Forza"] = {
260371,
260506,
300011,
},
["Tiro Demolitore"] = {
260372,
273647,
289386,
289391,
465939,
},
["Possesso Dinamite"] = {
260377,
},
["Chiavi della Treruote da Guerra"] = {
260379,
},
["Potenziamento d'Azerite"] = {
260380,
263978,
268539,
268632,
270813,
271993,
275507,
275511,
275765,
280769,
295050,
296706,
298725,
298732,
302866,
},
["Faretra Lesta"] = {
260381,
260382,
473380,
},
["Aggro Outrigger"] = {
260383,
},
["Sfera della Trasmutazione di Silus"] = {
260385,
},
["Saltato dal Traghetto"] = {
260388,
},
["Summon Larva - Tantrum"] = {
260390,
},
["Evocazione: Larva"] = {
260391,
260411,
},
["Tiri Letali"] = {
260393,
260395,
269502,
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
["Sfera della Trasmutazione di Silas"] = {
260403,
},
["Prendere la Mira"] = {
260404,
1273128,
1273129,
1273132,
},
["Fine Discorso"] = {
260408,
263478,
},
["Lotto Inacidito"] = {
260410,
260428,
},
["Geniere Goblin"] = {
260413,
},
["Tell Listeners to Disperse"] = {
260417,
},
["Distruzione Larva"] = {
260418,
},
["Auto Attack Override"] = {
260422,
},
["Missile del Chakram"] = {
260426,
267933,
279797,
},
["Carica Disperata"] = {
260430,
},
["Doppiassalto"] = {
260431,
384157,
384177,
},
["Lancio del Vuoto"] = {
260432,
260434,
313279,
},
["Cosmetic - SitLow and Drink Breakable (Zandalari Bottle)"] = {
260433,
280988,
},
["Istinti Primordiali"] = {
260440,
265952,
279806,
279807,
279810,
},
["Summon Larva - Charge"] = {
260441,
},
["Istinto Primordiale: Ferocia"] = {
260442,
267104,
},
["Istinto Primordiale: Rapidità"] = {
260443,
267133,
},
["Summon Blood Tick - Charge"] = {
260446,
},
["Frammenti di Uul"] = {
260448,
260449,
260451,
},
["Zanne Seghettate"] = {
260455,
314870,
314871,
},
["Tentacoli di Uul"] = {
260459,
260460,
260461,
260467,
},
["Tocco di Uul"] = {
260463,
},
["Oscurità Dirompente"] = {
260464,
260465,
260468,
260479,
260481,
260504,
272021,
273363,
334051,
348648,
348649,
348650,
419685,
1214634,
1214638,
1214645,
1246584,
1246730,
1293962,
1293970,
1293972,
},
["Spedizione Pergamena"] = {
260473,
},
["Evocazione: Totem dell'Invulnerabilità"] = {
260482,
},
["Evocazione: Protezione Sauride"] = {
260485,
},
["Evocazione: Fiamma Eterna"] = {
260486,
},
["Evocazione: Spiriti Sussurranti"] = {
260487,
},
["AI Cast - Collecting"] = {
260489,
},
["Non è Azerite!"] = {
260490,
},
["Tell Questgivers to Move"] = {
260492,
},
["Outrigger Harpoon Dummy"] = {
260493,
260494,
},
["Analisi Portale"] = {
260497,
303795,
303874,
},
["Tiro Salmastro"] = {
260505,
260511,
260513,
},
["Battle of Bloodfire Ravine - Start"] = {
260507,
},
["Kill Credit: Defend the Hatching Egg"] = {
260510,
},
["Summon Concerned Child"] = {
260514,
},
["Maintain Summon: Concerned Child"] = {
260515,
},
["Cancel Summon: Concerned Child"] = {
260517,
},
["Evocazione: Otto"] = {
260518,
},
["Otto è Vicino"] = {
260519,
},
["Ping Demon Creator"] = {
260521,
},
["Otto è Ansioso"] = {
260523,
},
["Scarica Folgorante"] = {
260527,
264012,
264013,
266778,
390920,
390921,
397341,
},
["Lightning Rod Cosmetic"] = {
260528,
},
["Bersaglio del Parafulmine"] = {
260529,
},
["Mani Scivolose"] = {
260537,
},
["Tocco di Gyneth"] = {
260539,
260546,
},
["Controllo del Parafulmine"] = {
260540,
266513,
},
["Vampata Bruciante"] = {
260541,
260547,
},
["Nuu"] = {
260543,
},
["Bacchetta"] = {
260544,
},
["Corona"] = {
260545,
},
["Barriera della Tempesta"] = {
260549,
1314519,
},
["Urto d'Ombra"] = {
260550,
419624,
474206,
},
["Spine d'Anima"] = {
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
["Interattivo"] = {
260565,
},
["Trasformazione Totem del Fuoco"] = {
260571,
},
["Taccuino Sporco di Miele Scoperto"] = {
260574,
260583,
},
["Evocazione: Maschere Vudù"] = {
260577,
260579,
260580,
260581,
},
["Battle of Bloodfire Ravine - Start Event"] = {
260584,
},
["Disinfestazione"] = {
260586,
},
["Inno del Vincolo"] = {
260589,
260595,
260596,
},
["Guida Contadino"] = {
260590,
},
["Ride Winston Vehicle"] = {
260591,
},
["Stivali Inzuppati di Miele Scoperti"] = {
260592,
260594,
},
["Amuleto con Effige Zandalari"] = {
260593,
},
["Kill Credit: Speak with Chronicler Kugro"] = {
260597,
},
["Ira Abissale"] = {
260598,
},
["Cancel Summon on Creator"] = {
260600,
},
["Indicatore d'Esplorazione"] = {
260601,
290484,
},
["Rimozione Taccuino Sporco di Miele"] = {
260603,
},
["Catalizzatore Reattivo"] = {
260607,
260608,
260609,
},
["Estratto Stordente"] = {
260616,
260617,
},
["Set Self to Phase"] = {
260620,
270767,
},
["Cosmetic - Parrot Pirate Hat"] = {
260621,
},
["Fendicranio"] = {
260643,
427040,
447261,
447268,
},
["Mayor Phase Exclusion Aura"] = {
260656,
},
["Mayor Phase Exclusion Aura Cancel"] = {
260657,
},
["Solvente d'Anima"] = {
260672,
260673,
260674,
260675,
},
["Occhiali sul Gorilla"] = {
260676,
},
["Tell Alchemist to Move"] = {
260680,
},
["Cosmetic Explosion - Casting the First Stone"] = {
260682,
},
["Sisma d'Ossa"] = {
260683,
},
["Contaminazione di G'huun"] = {
260685,
},
["Battle Ping"] = {
260689,
260690,
},
["Marchio Runico Instabile"] = {
260702,
260703,
},
["Soul-Eater State"] = {
260704,
},
["Wave 0 Stack"] = {
260711,
},
["Retaggio dei Tauren di Alto Monte"] = {
260718,
},
["Wave 1 Stack"] = {
260719,
},
["Potenziamento di Kaja'mite"] = {
260722,
260865,
260868,
260877,
261432,
262045,
287171,
},
["Retaggio degli Shal'dorei"] = {
260723,
},
["Retaggio dei Ren'dorei"] = {
260724,
},
["Retaggio dei Draenei Forgialuce"] = {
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
["Liberazione Scoiattolo"] = {
260732,
},
["Cosmetic Effects - Elric Whalgrene"] = {
260736,
260739,
},
["Cosmetic Effects - Smoky"] = {
260737,
},
["Residuo d'Azerite"] = {
260738,
273413,
282921,
282980,
282981,
282982,
298499,
},
["Ortiche Seghettate"] = {
260741,
},
["Scala 130%"] = {
260742,
},
["Manto Mortale"] = {
260750,
265067,
281706,
},
["Guardiano dell'Alveare Infuriato"] = {
260751,
},
["Attack1H>Parry [DNT]"] = {
260752,
450618,
1216534,
1284955,
},
["Bolla Cespugliosa - Bottino"] = {
260757,
},
["Jinson Salvato"] = {
260759,
260761,
},
["Metamorphosis - Stage 2"] = {
260766,
},
["Metamorphosis - Stage 3"] = {
260767,
},
["Trasmutazione: Cespugli in Bolle"] = {
260770,
},
["Tiro Infallibile"] = {
260771,
},
["Rituale Infausto"] = {
260773,
},
["Sparizione Globo"] = {
260774,
},
["Marchio dello Spirito"] = {
260775,
},
["Occultamento Cespuglio"] = {
260776,
},
["Ragno Appeso"] = {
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
["Sciame di Api"] = {
260787,
},
["Evocazione: Jinson"] = {
260788,
},
["Spegnimento Fuoco da Campo"] = {
260794,
},
["Spezzabozzolo"] = {
260795,
},
["Soul Eater Actionset"] = {
260796,
261121,
},
["Salvataggio Gorilla Pacifisti"] = {
260797,
262099,
},
["Sparastelle"] = {
260799,
282766,
},
["Ape Regina Onoraria"] = {
260800,
},
["Iron Deposit - Medium"] = {
260803,
},
["Iride Focalizzante"] = {
260805,
370843,
370844,
1232411,
1232412,
1244514,
1250185,
},
["Falloff (Aura)"] = {
260808,
260810,
},
["Summon Blood Tick - Breath"] = {
260809,
},
["Summon Larva - Breath"] = {
260812,
},
["Honorary Queen Bee No More"] = {
260818,
},
["Minaccia del Difensore"] = {
260824,
},
["Pannello di Controllo"] = {
260832,
},
["Dissoluzione Totem"] = {
260833,
},
["Assalto Vigile"] = {
260834,
289642,
},
["Begli Stivali!"] = {
260841,
},
["[DND] Adventure Calls Flagging"] = {
260842,
},
["Spruzzata"] = {
260843,
},
["Canalizzazione Pietra Evocatrice"] = {
260844,
},
["Esame Pietra Evocatrice"] = {
260845,
},
["Possesso Pietra Evocatrice"] = {
260846,
},
["Raccolta Fungo della Morte"] = {
260849,
},
["Distruzione Pietra Evocatrice"] = {
260850,
},
["Sprinkling - Cover Spell"] = {
260851,
},
["Recupero Iride"] = {
260852,
},
["Rilascio Iride"] = {
260853,
260854,
},
["Liberazione Tsunga"] = {
260858,
},
["Bat Scene Static (DNT)"] = {
260860,
264222,
},
["Battle of Bloodfire Ravine - Transition Smoother"] = {
260864,
},
["Teletrasporto: Velo del Destino - Isola 1"] = {
260866,
260867,
},
["Summon Lost Farmer"] = {
260869,
261841,
},
["Maintain Summon: Lost Farmer"] = {
260870,
261842,
},
["Cancel Summon: Lost Farmer"] = {
260871,
261843,
},
["Rabbia Vulcanica"] = {
260876,
},
["Ala di Tempesta"] = {
260880,
260908,
260989,
393592,
393595,
393596,
393598,
},
["Elementale della Posta"] = {
260887,
},
["Soppressione del Vuoto"] = {
260888,
261666,
470126,
},
["Radice Strisciante"] = {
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
},
["Potere Illimitato"] = {
260895,
272737,
454391,
454394,
},
["Ispezione Terreno del Vuoto"] = {
260898,
},
["Manipolazione dell'Anima"] = {
260900,
260907,
260923,
260926,
},
["Schiusa Uova"] = {
260902,
271053,
295602,
296792,
311255,
},
["Calma!"] = {
260918,
260950,
261103,
442427,
},
["Tempesta d'Acciaio"] = {
260924,
273452,
273454,
273455,
382953,
},
["Dorso di Candela"] = {
260927,
},
["Cosmetic - Penguin Sled Flurry"] = {
260945,
},
["Uuna Finale"] = {
260947,
261160,
261161,
261188,
},
["Cosmetic - Missle"] = {
260948,
},
["Sguardo di Ferro"] = {
260953,
260954,
},
["Maschera da Incantatore"] = {
260975,
},
["Lanterna da Testa"] = {
260980,
},
["Scuttling Charge - Engine room"] = {
260981,
},
["Scarpa Marcia"] = {
260988,
},
["Bring the Thunder"] = {
260990,
},
["Guida Devasauro"] = {
260992,
},
["Cosmetic - Frozen Orb"] = {
260996,
},
["Melma Puzzolente"] = {
261003,
},
["Nechala"] = {
261005,
261006,
},
["Ravasaur Racing - Jump Override"] = {
261019,
},
["Zan'ya Attacca!"] = {
261024,
},
["Candela Molto Luminosa"] = {
261025,
261189,
},
["Incarnazione del Dolore"] = {
261026,
},
["Turbinio Meraviglioso"] = {
261028,
},
["Evocazione: Stivale"] = {
261030,
},
["Scarica di Puzza"] = {
261033,
261036,
},
["Infastidito"] = {
261037,
302895,
326761,
338796,
387262,
473165,
},
["Cometa della Tempesta"] = {
261040,
},
["Scavo Frenetico"] = {
261043,
261054,
},
["Sguardo Distante"] = {
261055,
},
["Evocazione: Leon"] = {
261058,
261155,
},
["Reimposta"] = {
261064,
1246634,
},
["Puzzo Terribile"] = {
261082,
261083,
},
["Schianto dell'Uragano"] = {
261088,
261092,
261107,
261167,
261186,
},
["The Torcanata"] = {
261089,
},
["Reach Top Deck - Stage 2"] = {
261094,
},
["Parata di Parassiti"] = {
261095,
261099,
},
["Evocazione: Parassita"] = {
261096,
261098,
},
["Credit - Chest Looted"] = {
261097,
261229,
267259,
},
["Teleport To Ambush Scenario (Alliance)"] = {
261105,
},
["Cappio dell'Impiccato"] = {
261106,
261108,
261428,
},
["Lance di Scorta"] = {
261116,
},
["Fantasma Fantastico"] = {
261117,
},
["Scuttling Charge - Main Gun"] = {
261119,
},
["Torcanata"] = {
261133,
279269,
},
["Verde"] = {
261139,
291526,
1220851,
},
["Sul Pipistrello"] = {
261145,
},
["Rete da Caccia"] = {
261148,
261150,
},
["Caccia Aperta"] = {
261149,
},
["Muro della Morte"] = {
261156,
261158,
274232,
290686,
1299379,
},
["Fiamma di Torcali"] = {
261157,
},
["Scuttling Charge - Command"] = {
261159,
},
["Assalto del Berserker"] = {
261163,
},
["Sterminio degli Gnomi"] = {
261164,
261740,
},
["Bat Ride End"] = {
261176,
},
["Ghiaccio Scricchiolante"] = {
261183,
},
["Armata della Morte Gelida"] = {
261194,
261197,
},
["Grog Forte"] = {
261196,
},
["Summon Demon Creator"] = {
261202,
},
["Movimento"] = {
261203,
272083,
272096,
299077,
334371,
431087,
431088,
436192,
457073,
457393,
457420,
},
["Assalti Scintillanti"] = {
261216,
261218,
},
["Vomito Nocivo"] = {
261217,
},
["Sventramento Raffinato"] = {
261219,
},
["Squadra Gob, Attacco!"] = {
261223,
},
["Squadra Gob - Roxie"] = {
261224,
},
["Squadra Gob - Bloxie"] = {
261225,
},
["Squadra Gob - Loxie"] = {
261226,
},
["Scelta Difficile"] = {
261227,
},
["Ghost Tracker"] = {
261228,
},
["Spararpioni"] = {
261230,
261244,
},
["Rifrazione Stellare"] = {
261247,
261255,
},
["Rifrazione Stellare Blu"] = {
261248,
},
["Rifrazione Stellare Verde"] = {
261249,
},
["Rifrazione Stellare Rossa"] = {
261250,
},
["Rifrazione Stellare Gialla"] = {
261251,
},
["Riflettore Stellare Rotondo"] = {
261252,
},
["Rifrattore Stellare Angolare"] = {
261253,
},
["Riflettore Stellare Seghettato"] = {
261254,
},
["Rilevatore d'Azerite"] = {
261256,
},
["Armatura dell'Anima"] = {
261264,
271590,
},
["Scudo di Legnoduro"] = {
261265,
},
["Guardia Runica"] = {
261266,
},
["Fiaschetta di Mojo Va-Va"] = {
261269,
261271,
},
["Fulmine Rovente"] = {
261278,
},
["Reverse General Trigger 9"] = {
261281,
289891,
291941,
},
["Success"] = {
261290,
},
["Torcanata Checkpoint 01"] = {
261300,
},
["Torcanata Checkpoint 02"] = {
261303,
},
["Torcanata Checkpoint 03"] = {
261304,
},
["Torcanata Checkpoint 04"] = {
261305,
},
["Torcanata Checkpoint 05"] = {
261306,
},
["Morso Scientifico"] = {
261313,
},
["TORCANATA!"] = {
261315,
},
["Uuna Light Beam"] = {
261316,
},
["Affondo di Fusione"] = {
261331,
},
["Uuna Trigger"] = {
261332,
261333,
261334,
261335,
261336,
261338,
261339,
261340,
},
["Bacheca di Guerra"] = {
261341,
},
["Uscita Nucleo di Fusione"] = {
261345,
261738,
261775,
316691,
316694,
316705,
},
["Giocattolo per Gatto Perduto"] = {
261361,
261362,
},
["Fusa"] = {
261364,
},
["Unghiata di Mana"] = {
261365,
},
["Globo Inquietante"] = {
261370,
},
["Impulso d'Analisi"] = {
261378,
},
["Mente Alveare"] = {
261395,
261400,
308166,
313707,
},
["Unione Mente Alveare"] = {
261396,
292555,
},
["Despawn Shroom"] = {
261404,
},
["Nascondiglio Fungo"] = {
261405,
},
["Abbraccio"] = {
261407,
},
["Borsa di Pietre della Trasmutazione"] = {
261416,
261594,
},
["Update Gorilla Gorge Phase"] = {
261419,
},
["Offerta Pasto"] = {
261420,
},
["Creazione Larva"] = {
261422,
},
["Pozione del Rinvigorimento Spirituale"] = {
261423,
307194,
354568,
354706,
},
["Pozione dello Spirito Nascosto"] = {
261424,
},
["Vudù dell'Amore"] = {
261425,
},
["Talanji della Gola Sanguecaldo"] = {
261426,
},
["Talanji a Sanguecaldo"] = {
261427,
},
["Dardo d'Argento"] = {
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
["Validazione Crog"] = {
261430,
},
["Basilisco da Guerra Malvagio"] = {
261433,
261434,
},
["Love Voodoo Cover Spell"] = {
261436,
},
["Meca-Trucirazzi V2"] = {
261437,
274621,
},
["Patogeno Virulento"] = {
261439,
261440,
261441,
},
["Fodera d'Argento"] = {
261442,
},
["Assalto Argentato"] = {
261443,
},
["Cosmetic - SitGround and Drink Breakable (Tankard)"] = {
261444,
},
["Dardo Devastante"] = {
261445,
268281,
},
["Trasferimento Vitalità"] = {
261446,
267953,
},
["Vitalità Putrida"] = {
261447,
},
["Cosmetic Spark"] = {
261457,
261458,
},
["Cosmetic Resonance"] = {
261459,
261460,
261489,
},
["Cosmetic Transformation"] = {
261461,
},
["Create Area Trigger - Transformation Credit"] = {
261462,
261566,
},
["Ricetta: Sfera della Trasmutazione di Silas"] = {
261463,
},
["Primo Sfiato di Vapore di Kaja'mite"] = {
261469,
},
["Derviscio"] = {
261476,
261477,
261478,
261480,
},
["Straziastreghe"] = {
261479,
262094,
},
["Proiettili d'Argento"] = {
261482,
261483,
263231,
},
["Falconhurst Storytime Aura"] = {
261484,
},
["Summon Talanji - Harbor Tour"] = {
261485,
},
["Talanji è Vicina"] = {
261486,
},
["Benedizione della Devozione"] = {
261492,
},
["Q: 50138 Ping Talanji - 3"] = {
261500,
},
["Q: 50138 Ping Talanji - 2"] = {
261503,
},
["Q: 50138 Ping Talanji - 1"] = {
261505,
},
["Bel Tiro"] = {
261507,
261787,
},
["Fascio di Corde dei Troll del Sangue"] = {
261513,
},
["Torretta Spaccatutto"] = {
261516,
},
["Rilascio Gabbia"] = {
261520,
},
["Assalto Spaccatutto"] = {
261526,
},
["Curabot"] = {
261531,
},
["Raschiatura Delicata"] = {
261533,
261534,
},
["Throw Barrel (Zandalari)"] = {
261535,
},
["Attivazione Barile di Idromele"] = {
261537,
},
["Carry Barrel (Zandalari)"] = {
261538,
},
["Esposizione Talanji"] = {
261541,
261549,
265711,
},
["Alito Fresco alla Menta"] = {
261542,
},
["Creazione Fiala Vuota"] = {
261543,
},
["Distruzione Fiala Vuota"] = {
261544,
},
["Raccolta Melma"] = {
261545,
305114,
305701,
},
["Attivazione Raccolta Melma"] = {
261546,
},
["Silenzio Mentale"] = {
261547,
},
["Gemito del Terrore"] = {
261552,
261560,
261718,
},
["Raccolta Schiuma"] = {
261554,
261555,
},
["Grav-o-Bomba 3000"] = {
261556,
261561,
261562,
261623,
261788,
},
["Cosmetic - SitHigh and Talk Breakable"] = {
261557,
},
["Summon Hulk Wave"] = {
261559,
},
["Ping Villager"] = {
261569,
263649,
},
["Clear Tracking Quests"] = {
261573,
261643,
273248,
273938,
273939,
273940,
326081,
},
["Essenza Coagulata"] = {
261575,
261597,
261600,
278224,
278225,
},
["Trasporto Secchio d'Acqua"] = {
261577,
417326,
},
["toy on golem"] = {
261590,
},
["200 Minaccia"] = {
261599,
262207,
},
["Fischietto di Katy"] = {
261602,
},
["Fuoco nella Latrina"] = {
261603,
},
["Spiriti Consumanti"] = {
261605,
261630,
261632,
},
["Rottura Gabbia"] = {
261606,
},
["Training Dummy - Ogre Male Mask"] = {
261607,
},
["Ottimo Lavoro!"] = {
261613,
357646,
1283458,
},
["Post-Haste"] = {
261616,
},
["Stampwhistle Check"] = {
261617,
},
["Cosmetic - Reading Pandaren Book (Zandalari)"] = {
261619,
},
["Ubriaco di Miele"] = {
261620,
},
["Hologram-ify (Purple, 90% Alpha, No Fade In)"] = {
261627,
},
["Presa del Crepuscolo"] = {
261629,
},
["Raggio Tagliente"] = {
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
["Tiro a Ricerca"] = {
261634,
261640,
261649,
},
["Pozione dello Scudosaldo"] = {
261635,
},
["Nutrimento Pterrordattilo"] = {
261639,
261647,
},
["Aracnobomba 2.0"] = {
261648,
261790,
},
["Bacheca di Guerra - Alleanza"] = {
261654,
},
["Bacheca di Guerra - Orda"] = {
261655,
},
["Filtro d'Amore"] = {
261656,
},
["Resina Viscosa"] = {
261658,
261660,
261662,
},
["Rituale dei Sethrak"] = {
261661,
},
["Creazione Azerite Rubata"] = {
261663,
},
["Legna"] = {
261665,
269789,
282590,
291925,
},
["Bruciacieli Abbattuti"] = {
261668,
},
["Scarica d'Artiglieria"] = {
261676,
261690,
},
["Maelstrom Stigio"] = {
261679,
261680,
261681,
},
["Lancio Granata Fumogena"] = {
261695,
},
["Airship Cannon Blast Cosmetic Effect"] = {
261696,
},
["Impulso Fulminante a Cascata"] = {
261697,
261793,
},
["Validated Completion Event"] = {
261698,
},
["Frutto Spinoso"] = {
261699,
},
["Cosmetic Stun"] = {
261700,
},
["Vortice Soffocante"] = {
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
["Carro di Carne"] = {
261705,
},
["Tiro Lancia degli Zandalari"] = {
261709,
},
["Corda per Discese"] = {
261721,
},
["Recipiente di Piaga"] = {
261723,
261724,
},
["Campo d'Ampliamento Api"] = {
261727,
261733,
261800,
},
["Lanciafiamme \"Rigen\""] = {
261728,
},
["Posizionamento Bengala di Segnalazione"] = {
261729,
261736,
},
["Sciabola Ricurva"] = {
261731,
},
["Sabbia Accecante"] = {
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
["Setacciamento Sabbia"] = {
261735,
272655,
274207,
278711,
387217,
1299241,
1310302,
},
["Carica di Esplodio"] = {
261739,
261741,
261743,
},
["Marea Mutevole"] = {
261742,
},
["Cala Strategize Kill Credit"] = {
261749,
},
["Jangalar Strategize Kill Credit"] = {
261750,
},
["Laser Letale"] = {
261752,
},
["Mini-Silitide Corazzato"] = {
261755,
},
["Sitting + Fishing"] = {
261761,
266042,
281526,
},
["Bacheche di Guerra"] = {
261764,
},
["Forza Interiore"] = {
261767,
261769,
272347,
},
["Velo del Loa"] = {
261768,
},
["Outrage"] = {
261778,
},
["Kill Credit - Essence of Storms - POI Boss"] = {
261781,
},
["Completo dell'Inseguitore di Serpenti"] = {
261782,
},
["[PH] Temporary Boss Emote"] = {
261784,
407193,
1237119,
1237183,
},
["Motivazione Prospettori"] = {
261785,
},
["Zanna Tossica"] = {
261798,
},
["Evocazione: Elementale Minore dell'Aria"] = {
261799,
},
["Cosmetic - Water Splash on Landing Interrupt (Large)"] = {
261802,
},
["Hir'eek - Switch to Seat 3"] = {
261803,
},
["Lancio di Hir'eek"] = {
261805,
},
["Evacuazione!"] = {
261807,
261808,
283805,
283970,
308046,
},
["Patto del Falconiere"] = {
261809,
},
["Assalto Estrattivo"] = {
261811,
433002,
},
["Richiamo Leonard"] = {
261812,
},
["Evocazione: Elementale Maggiore dell'Aria"] = {
261813,
},
["Evocazione: Elementale Superiore dell'Aria"] = {
261814,
},
["Evocazione: Elementale Minore della Sabbia"] = {
261815,
},
["Evocazione: Elementale Maggiore della Sabbia"] = {
261816,
},
["Evocazione: Elementale Superiore della Sabbia"] = {
261817,
},
["Eye of Aman'thul Credit"] = {
261818,
},
["I'm Wearing an Amulet proc"] = {
261819,
},
["I'm Wearing an Amulet Aura"] = {
261820,
},
["Colpo di Sciabola"] = {
261827,
277399,
},
["Guardia Forte"] = {
261828,
},
["Green Orb State"] = {
261831,
},
["Grazia del Falco"] = {
261834,
},
["Consegna Fischietto"] = {
261837,
},
["Winston Ferito"] = {
261839,
},
["Assalto Caricato"] = {
261840,
359203,
365572,
385263,
385264,
},
["Completamento Esplorazione"] = {
261844,
},
["Ape Regina Morta"] = {
261847,
},
["Barricate Distrutte"] = {
261849,
},
["Mail Sorting Credit Mythic"] = {
261855,
},
["Invocatore del Vento"] = {
261858,
},
["Canto del Destino"] = {
261859,
},
["Colpo Incisore"] = {
261861,
},
["AI Cast - Summon Hungry Pterrordax Vehicle - Outside City"] = {
261862,
},
["AI Cast - Summon Hungry Pterrordax Vehicle - Inside City"] = {
261863,
},
["Soffio Fungino"] = {
261864,
415253,
},
["Scatto di Rabbia"] = {
261867,
},
["Donazione Piccola"] = {
261869,
},
["Donazione Media"] = {
261870,
},
["Donazione Grande"] = {
261871,
},
["Lancio Trappola"] = {
261874,
261878,
276006,
287210,
317650,
317652,
319445,
319979,
320010,
320020,
354272,
354277,
354284,
377852,
},
["AI Cast - Small Donation"] = {
261875,
},
["AI Cast - Medium Donation"] = {
261876,
},
["AI Cast - Large Donation"] = {
261877,
},
["Trappola Morsa d'Acciaio"] = {
261882,
},
["Spremitura Delicata"] = {
261890,
261891,
},
["Abrasione"] = {
261894,
},
["Ricoperto di Miele"] = {
261895,
},
["Simulazione"] = {
261896,
},
["Frantumazione Miele"] = {
261898,
},
["Formula Aggressiva Vudù"] = {
261899,
},
["Carapace Rinforzato"] = {
261904,
},
["Artigli Bestiali"] = {
261907,
261924,
},
["Creazione Fiala di Melma di Miele"] = {
261908,
},
["Fendente Lacerante"] = {
261910,
},
["Azeroth Scaling Aura"] = {
261912,
},
["Riflessi Affilati"] = {
261917,
},
["Cosmetic - Stage Fire"] = {
261918,
},
["Cosmetic - Stage Spotlight"] = {
261923,
},
["Furia del Vudù..."] = {
261926,
},
["Evocazione: Huiteco"] = {
261930,
261937,
},
["Rimozione Huiteco"] = {
261931,
},
["Cancel Huiteco Aura"] = {
261933,
},
["Pista da Ballo della Prova dello Stile"] = {
261935,
},
["Riflettore della Prova dello Stile"] = {
261938,
},
["Fiamme della Prova dello Stile"] = {
261939,
},
["Jump Charge Point"] = {
261940,
},
["Cosmetic - SitGround - Lower Body Anim Kit - Breakable"] = {
261943,
},
["Credit - Ballaster Rescued"] = {
261946,
},
["Pugno della Tigre Bianca"] = {
261947,
261977,
261978,
},
["Carica del Silitide"] = {
261949,
261950,
261958,
261959,
},
["Veleno di Crog"] = {
261951,
},
["Brindisi a Bavosina"] = {
261952,
},
["Turbine Brutale"] = {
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
["Consegna Equipaggiamento"] = {
261972,
},
["Spazzate Selvagge"] = {
261973,
},
["Mandibola Scheggiata"] = {
261976,
264209,
264210,
},
["Bavosina"] = {
261981,
1224434,
},
["Ferocia del Branco"] = {
261983,
},
["Lavoro di Forgiatura"] = {
261985,
},
["Ping Elsie"] = {
261987,
},
["The Beauty of Marketing Fail Conversation"] = {
261990,
},
["Avviso al Giocatore"] = {
261992,
},
["Silithus Airships Quest Invisibility 27"] = {
261999,
},
["Astuzia del Branco"] = {
262001,
},
["Esca in Acqua"] = {
262003,
},
["Rimozione Pacificazione"] = {
262005,
},
["Pieno di Arpioni"] = {
262008,
},
["Evocazione: Cittadino Ostile"] = {
262010,
},
["Lubrificazione Pistola"] = {
262019,
267980,
280455,
},
["Possesso Straziastreghe"] = {
262021,
},
["Proto-Draco del Gladiatore Terrificante"] = {
262022,
},
["Proto-Draco del Gladiatore Sinistro"] = {
262023,
},
["Proto-Draco del Gladiatore Famigerato"] = {
262024,
},
["Proto-Draco Pallido del Gladiatore"] = {
262025,
},
["Proto-Draco Verde del Gladiatore"] = {
262026,
},
["Proto-Draco del Gladiatore Corrotto"] = {
262027,
},
["Proto-Draco Dorato del Gladiatore"] = {
262028,
},
["Out of Bounds - 02 - Summon Visual: You Were Warned"] = {
262033,
},
["Ritiro Kaja'mite"] = {
262036,
},
["Credit - Gun Looted"] = {
262037,
},
["Sparizione Clone di Taelia"] = {
262039,
},
["8.0 Carry Hay"] = {
262042,
},
["Riaggiustamento Tettonico"] = {
262047,
},
["Calcio del Pescegatto"] = {
262049,
},
["Event Delay"] = {
262050,
262051,
262052,
262053,
},
["Sparafuoco"] = {
262058,
},
["Freshwater Hermit Tracking Aura"] = {
262059,
},
["Cattura del Pesce"] = {
262060,
},
["Nobili Oscuri"] = {
262061,
},
["Elfi del Vuoto"] = {
262062,
},
["Tauren di Alto Monte"] = {
262063,
},
["Draenei Forgialuce"] = {
262064,
},
["Scudo Caricato"] = {
262066,
263628,
1227275,
},
["Locomozione Tramite Traiettoria Balistica"] = {
262069,
262070,
},
["Sangue dal Naso"] = {
262076,
},
["Posizionamento Testa"] = {
262077,
},
["Totem del Vincolo"] = {
262081,
},
["Ricostruzione Corporea"] = {
262082,
},
["Territorio Inesplorato"] = {
262086,
262087,
262088,
262141,
284674,
292374,
292375,
},
["Abbandono Piattaforma Amplificante PTN-ZA"] = {
262091,
},
["Inalazione Vapori"] = {
262092,
},
["Macellazione Carne"] = {
262093,
262095,
},
["Essenza delle Tempeste"] = {
262103,
287111,
},
["Rincuorare"] = {
262104,
},
["Ping Allies"] = {
262106,
},
["Esilio del Regno della Morte"] = {
262109,
262148,
},
["Maestria: Ferite Profonde"] = {
262111,
},
["Bee Seeing You Quest Complete"] = {
262118,
},
["Polvere Illusoria Ricca"] = {
262119,
},
["Polvere Illusoria Leggera"] = {
262120,
},
["Legati Insieme"] = {
262121,
},
["Cosmetic - Love Brutosaur"] = {
262124,
},
["Murloc Prod"] = {
262126,
},
["Scarica di Braci"] = {
262127,
},
["Ringhio di Crog"] = {
262129,
},
["Crawg Reposition 1"] = {
262130,
},
["Rantolo della Morte"] = {
262131,
},
["Amaka Mangiata"] = {
262132,
},
["Crawg Leap Boss"] = {
262133,
262134,
262135,
262137,
},
["Liberazione Crog"] = {
262136,
},
["Artigli Voraci"] = {
262142,
262143,
1306333,
1306335,
1306338,
1306341,
1306342,
},
["Corazzata"] = {
262150,
315961,
315962,
},
["Exit Conversation"] = {
262160,
},
["See Other"] = {
262163,
},
["Evocazione: Brulicasangue"] = {
262167,
},
["Morso di Lupo Spettrale"] = {
262168,
277059,
},
["Terrore di Sangue"] = {
262171,
},
["Nessuna Rigenerazione del Mana"] = {
262173,
1226737,
},
["Pausa del Servitore"] = {
262175,
},
["Nella Tempesta"] = {
262177,
},
["Cappello"] = {
262182,
284001,
291796,
421635,
},
["Jani Cache 01 - Wrap Up 01"] = {
262193,
262961,
266145,
},
["Pergamena di Guarigione"] = {
262194,
},
["Stivali delle Sette Leghe"] = {
262195,
},
["Tenacia del Branco"] = {
262197,
441844,
},
["Summon Boss"] = {
262198,
},
["Client Scene Start (DNT)"] = {
262199,
262205,
281409,
335769,
},
["Hammers - Forgemaster Zak'aal"] = {
262201,
},
["Amorous Very Large"] = {
262204,
},
["Interact Toggle"] = {
262209,
},
["Ira di Rezan"] = {
262210,
},
["Evocazioni del Sangue"] = {
262212,
262214,
262215,
},
["Tentacoli Devastanti"] = {
262216,
},
["Comando del Sangue"] = {
262219,
},
["Talanji Phase Toggle"] = {
262223,
262224,
},
["Maledizione del Furto Mentale"] = {
262229,
},
["Sotto Assalto"] = {
262230,
274901,
282669,
288752,
},
["Accecato dalla Luce"] = {
262250,
341701,
345263,
1230926,
},
["Carne Cotta"] = {
262257,
},
["Siero della Trasfigurazione"] = {
262259,
263066,
466901,
},
["Elementale del Miele"] = {
262261,
},
["Sangue Instabile"] = {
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
["Composto Caustico"] = {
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
["Falciata Terribile"] = {
262274,
262277,
},
["What I Think of You"] = {
262275,
},
["Vitalità Mareale"] = {
262276,
},
["Mortaio di Stromgarde"] = {
262279,
262884,
275761,
},
["Carica a Concussione"] = {
262282,
262284,
262287,
281621,
463785,
463786,
463790,
463796,
},
["Schianto dell'Onda d'Urto"] = {
262288,
},
["Tracciamento Missione"] = {
262290,
278279,
278280,
278281,
281511,
281512,
281513,
309049,
309050,
312116,
317233,
366093,
366094,
366095,
366096,
366806,
366807,
366808,
366809,
377997,
399940,
400630,
400632,
435105,
473042,
1221476,
1281070,
},
["Rigurgito Marcescente"] = {
262291,
262292,
},
["Controllore Energia Chimera"] = {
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
["Crog da Soma"] = {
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
["Credit - Flask of Viscous Mojo"] = {
262306,
},
["Teletrasporto: Avamposto dei Cercatori"] = {
262312,
293678,
},
["Miasma Maleodorante"] = {
262313,
274408,
274409,
},
["Parossismo Putrido"] = {
262314,
274417,
},
["Lame Sudice"] = {
262316,
262326,
277223,
277224,
},
["Piuma di Rapace Volante"] = {
262320,
},
["Pelle di Cervo"] = {
262321,
},
["Invocatempeste Parziale"] = {
262324,
},
["Talanji Credit"] = {
262328,
},
["Dissoluzione Tempesta"] = {
262329,
265801,
},
["Folgorato"] = {
262330,
372980,
442324,
444247,
1231544,
1238947,
},
["Elmo di Baine"] = {
262331,
},
["Final Question - Hammering Out Information"] = {
262344,
},
["Impulso Statico"] = {
262347,
300494,
434604,
434611,
434612,
},
["Totem della Corruzione"] = {
262351,
},
["Skydive Blackout Area Trigger Marker"] = {
262358,
},
["Essenza Attraente"] = {
262364,
},
["Ricerca Semi Maturi"] = {
262368,
},
["Consumo Corruzione"] = {
262370,
},
["Mine Detection - Fixating"] = {
262372,
275097,
},
["Evocazione: Frammenti del Pilastro"] = {
262373,
},
["Missile del Frammento del Pilastro"] = {
262374,
},
["Guida Demolitore"] = {
262376,
265117,
},
["Trova e Distruggi"] = {
262377,
262391,
279825,
311530,
311531,
311533,
311534,
311535,
311570,
463733,
463734,
463738,
471434,
471437,
1215356,
1215357,
1217689,
1219526,
1219528,
1219538,
},
["Frenesia Fetida"] = {
262378,
},
["Mine Detection - Emerge"] = {
262380,
},
["Sparizione Frammenti"] = {
262381,
},
["Piazzamento Mina Strisciante"] = {
262382,
262383,
262384,
},
["Respinta d'Azerite"] = {
262385,
},
["Banchetto Grottesco"] = {
262390,
262393,
262411,
},
["Give Ashton Potion Credit"] = {
262403,
},
["Sguardo del Disfacimento"] = {
262407,
262408,
},
["Thumper Thump - Small Add"] = {
262415,
},
["Percussore Terrestre"] = {
262420,
},
["Raggio di Idromele"] = {
262429,
267465,
},
["Salto a Razzo"] = {
262430,
262435,
262436,
},
["Set: Divisa della Rovina Mentale"] = {
262431,
},
["Set: Armatura della Malatundra"] = {
262432,
},
["Set: Abiti della Sentinella Cremisi"] = {
262433,
},
["Set: Piastre di Spine Dorate"] = {
262434,
},
["Lingua: Shalassiano"] = {
262439,
},
["Hop on Zandalari Boat Service"] = {
262441,
},
["Ufficio del Postino"] = {
262442,
},
["Botta del Pestatore"] = {
262444,
},
["Trasporto Bombe Puzzolenti"] = {
262445,
},
["Calderone Vudù"] = {
262446,
},
["Voodoo Cauldron Kill Credit"] = {
262447,
},
["Cerchio di Puntamento"] = {
262448,
},
["Sparizione Rastakhan"] = {
262450,
262598,
},
["Rastakhan Area Trigger"] = {
262451,
262599,
},
["Lingua: Thalassiano dell'Alleanza"] = {
262454,
},
["Thumper Thump - Despawn Bunny"] = {
262455,
},
["Rumore Sgancio Forniture Aeree"] = {
262457,
},
["Big Hunter Mon Wrap Up"] = {
262459,
262460,
},
["Rastakhan Vis Aura"] = {
262461,
},
["Cancel Rastakhan Vis Aura"] = {
262462,
},
["LANCIAFIAMME!"] = {
262463,
262471,
},
["Bomba a Frammentazione Esplod-O-matic"] = {
262464,
262469,
262470,
},
["Folgorainsetti"] = {
262465,
269305,
},
["Bunker Portatile dei Leoni di Razak"] = {
262467,
262578,
262585,
},
["Evocazione: Verme Piccolo"] = {
262468,
},
["Barca per... Perlatruce"] = {
262476,
278239,
},
["Richiamo Mugambala"] = {
262477,
278394,
},
["Bunny Dust Cosmetic"] = {
262478,
},
["Validazione Perlatruce"] = {
262479,
},
["Validazione Rastari"] = {
262480,
},
["Uscita Rastari"] = {
262481,
},
["Uscita Perlatruce"] = {
262482,
},
["Sguardo di Jarkadiax"] = {
262492,
262549,
},
["Cosmetic - Stink Bomb 30 sec (RMV)"] = {
262495,
},
["Armatura Sacra di Sur'jan"] = {
262496,
},
["Pugnale Rituale di Sur'jan"] = {
262498,
262519,
},
["Ruggito Cacofonico"] = {
262503,
335250,
382954,
},
["Azerite Captured - Alliance Cosmetic FX"] = {
262508,
},
["Centracuori d'Azerite"] = {
262510,
262513,
262515,
262516,
281534,
},
["Azerite Captured - Horde Cosmetic FX"] = {
262512,
},
["Vedetta Esperta"] = {
262518,
},
["Ping Slum Dweller"] = {
262520,
},
["Espulsore Esplosivo Automatico"] = {
262523,
},
["Espulsione Esplosivo"] = {
262524,
296959,
296973,
},
["Evocazione: Abitante dei Bassifondi"] = {
262527,
},
["[NOT USED] AI Cast - Summon Gonk Vehicle - In Lair of Gonk"] = {
262528,
},
["[NOT USED] Accompany Gonk"] = {
262529,
262842,
},
["Lancio Falco"] = {
262530,
262553,
263339,
263340,
263355,
},
["Possesso Falco"] = {
262531,
262532,
262626,
263337,
263342,
},
["Bomba Buconero"] = {
262534,
262535,
262536,
262601,
},
["Evocazione Falco"] = {
262550,
},
["Forma di Anchilodonte"] = {
262551,
},
["Forma di Lamazanna"] = {
262552,
287362,
},
["Evocazione: Rastakhan"] = {
262555,
274243,
279795,
279796,
279808,
},
["Purificazione Corruzione"] = {
262558,
267768,
269373,
269406,
1295157,
},
["Postura Minacciosa"] = {
262560,
},
["Partenza Gral"] = {
262562,
},
["Galleggiamento Bolla"] = {
262566,
},
["Cappello del Mercante Troll"] = {
262567,
262583,
},
["Deadliest Cache: Summon Hook"] = {
262570,
262651,
262704,
278520,
},
["Evocazione: Bailey"] = {
262572,
},
["Lancio Coniglio"] = {
262579,
262584,
262586,
},
["Inizio Duello!"] = {
262581,
262754,
},
["Spirito Guaritore Canalizzato - Spiaggia Ribollente"] = {
262582,
},
["Abbandono Bunker Portatile dei Leoni di Razak"] = {
262587,
},
["Morso del Brutosauro Carovana"] = {
262592,
},
["Lepre Appesa"] = {
262595,
},
["Ping Units 03"] = {
262596,
},
["Armatura Indebolita"] = {
262600,
},
["Holding the Upper Spar"] = {
262602,
},
["Cancel Duel Aura"] = {
262603,
},
["Raggio dello Zefirium"] = {
262607,
262616,
},
["Spegnimento..."] = {
262609,
},
["Rete Piombata"] = {
262610,
276096,
358642,
},
["Bomba d'Olio"] = {
262611,
262615,
},
["Scudo del Crociato"] = {
262617,
},
["Esplosione dello Zefiro"] = {
262619,
262621,
},
["Maintain Summon: Mankrik"] = {
262620,
},
["Cancel Summon: Mankrik"] = {
262623,
},
["Spiriti Elementali"] = {
262624,
262629,
262717,
},
["Fiala Acida"] = {
262625,
284273,
},
["Evocazione: Gemello"] = {
262633,
354303,
354304,
354305,
},
["Epilogo di Silitus dell'Alleanza"] = {
262638,
},
["Epilogo di Silitus dell'Orda"] = {
262640,
},
["Dump Off Passenger"] = {
262643,
},
["Initial Duel Set Up"] = {
262645,
},
["Steal Merchant's Hat"] = {
262646,
},
["Bubble Visual"] = {
262650,
},
["Deadliest Cache: Desummon Hook"] = {
262654,
},
["Forma di Pterrordattilo"] = {
262657,
265524,
},
["The Great Hat Robbery Wrap Up"] = {
262659,
262660,
},
["Evocazione: Hank"] = {
262662,
262864,
},
["Respinto Indietro"] = {
262664,
262726,
431278,
465855,
465857,
},
["Burning Adrenaline"] = {
262666,
},
["Giro di Chiglia"] = {
262673,
262674,
262677,
262678,
278540,
},
["Tormento Psichico"] = {
262682,
262685,
262693,
},
["Robobomba 9000"] = {
262688,
262702,
},
["Gran Finale"] = {
262695,
262853,
465165,
465167,
466203,
472293,
472294,
1214182,
1214183,
},
["Hank è Vicino"] = {
262705,
},
["Barile è Vicino"] = {
262706,
},
["Disimpegno dall'Esca di Dizzy"] = {
262707,
},
["Deadliest Cache: Summon Line"] = {
262709,
262710,
278521,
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
["Evocazione: Figlio di Gonk 1"] = {
262716,
},
["Evocazione: Figlio di Gonk 2"] = {
262718,
},
["Attacco delle Tenebre"] = {
262719,
277468,
277523,
},
["Ping Duelist"] = {
262720,
},
["Anvil Captured - Cosmetic Aura"] = {
262721,
},
["Catena Statica dello Zefirium"] = {
262722,
262725,
},
["Deadliest Cache: Desummon Line"] = {
262724,
275262,
},
["Individuazione Verrospino"] = {
262731,
},
["Kill Credit: Vajera the Huntress"] = {
262734,
},
["Cosmetic - Sleep - Lower Body Anim Kit - Breakable"] = {
262738,
},
["Riparazione Demolitore"] = {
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
["Grossa Chiave Meccanica"] = {
262753,
262781,
285196,
285197,
},
["Generic - Heart over Head Cast"] = {
262755,
},
["Nessuna Esperienza"] = {
262759,
292242,
},
["Berretto del Minatore"] = {
262763,
},
["Cancel Aura - Pterrordax Hatchling"] = {
262765,
262821,
},
["Avvertimento ai Cittadini"] = {
262768,
},
["Ping Hatchling"] = {
262770,
265947,
},
["Enslave Blood Troll War Slaves"] = {
262776,
},
["Sbilanciato!"] = {
262777,
},
["Final Seat Ping"] = {
262778,
},
["Equipaggiamento Fucile"] = {
262784,
1220876,
},
["[NOT USED] Ping Gonk - Time To Rampage"] = {
262786,
},
["Mountain of Fish Created Credit"] = {
262787,
},
["Testa a Bolla"] = {
262790,
},
["Sferzata Mentale"] = {
262794,
1215916,
},
["Ormhun Scelto"] = {
262796,
},
["Gonk Buff + Vehicle Area Trigger"] = {
262797,
},
["Incudine Scelta"] = {
262798,
},
["Abandon Spell"] = {
262803,
},
["Aspirazione Globulo"] = {
262804,
262811,
262908,
262937,
262940,
},
["Respinta di Gonk"] = {
262805,
},
["Accolita Mali"] = {
262806,
262807,
},
["Lonely: Return to Nest"] = {
262808,
},
["Evocazione: Hareth"] = {
262812,
},
["Kill Credit: Invading Headhunter"] = {
262813,
},
["Evocazione: Barry"] = {
262814,
},
["Evocazione: Saraleigh"] = {
262815,
},
["Nutrimento Dinosauro"] = {
262816,
266016,
266089,
},
["Generic Quest Invisibility Detection 1"] = {
262822,
},
["Evocazione: Armigero"] = {
262825,
269454,
},
["Ping Guardsman"] = {
262826,
262830,
},
["Pioggia di Pesci"] = {
262827,
262828,
},
["Ping Duelist for Finale"] = {
262829,
},
["Mankrik Witnesses Pooka"] = {
262831,
},
["The Great Hat Robbery Abandon"] = {
262832,
},
["Salvataggio Pa'ku"] = {
262834,
},
["Trigger Mankrik Travel"] = {
262836,
},
["[NOT USED] Ping Gonk - Boss is Dead"] = {
262843,
},
["General Trigger to Rain of Fish"] = {
262844,
},
["Artefatto Già in Possesso"] = {
262852,
},
["Evocazione: Tomo-nado"] = {
262855,
},
["Ordine: Movimento a Turbine"] = {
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
["Punizione Migliorata"] = {
262861,
},
["Update Phases On Expire"] = {
262867,
},
["Apparizione del Colosso"] = {
262868,
262870,
},
["Kill Credit Delay"] = {
262877,
262882,
387268,
},
["Lancio Lenza"] = {
262883,
275232,
275733,
275735,
275749,
},
["Suggellamento del Patto"] = {
262887,
262909,
275235,
},
["Lancio Penna"] = {
262890,
},
["Anvil Chosen - Quest Complete"] = {
262891,
},
["Anvil Chosen - Clear Quest"] = {
262893,
},
["Deadliest Cache: Summon Sinker"] = {
262895,
262914,
278522,
},
["Pronto a Saltare"] = {
262896,
},
["Mph"] = {
262897,
262913,
},
["Deadliest Cache: Desummon Sinker"] = {
262899,
275603,
278774,
281336,
},
["Mph Mph"] = {
262900,
262901,
},
["Ping Bee Farm Guardian on Death"] = {
262915,
},
["Jani Cache 04 - Wrap Up 01"] = {
262922,
},
["No Movement Spell Aura"] = {
262923,
},
["Ping Ancel on Farm Discovery"] = {
262927,
},
["Trasporto Rocce"] = {
262928,
263662,
267664,
1229416,
},
["Scaglie Rigenerative"] = {
262929,
},
["Jani Cache 05 - Wrap Up 01"] = {
262936,
},
["Agguato Tossico"] = {
262938,
262939,
},
["Sedimenti Tossici"] = {
262941,
262942,
},
["No Arc Blade Spell Aura"] = {
262943,
},
["Richiamo della Marea"] = {
262945,
262953,
262957,
262959,
},
["Sintetizzazione Leggendaria"] = {
262946,
},
["Iniezione d'Azerite"] = {
262947,
},
["Tocco"] = {
262948,
},
["Phase Shift - Shrine of Shadra - Clean Up"] = {
262949,
},
["Fase di Yazma"] = {
262950,
},
["Rantolo di Morte di Shadra"] = {
262951,
262952,
},
["Bacio di Alabile"] = {
262960,
},
["Anima Separata"] = {
262966,
},
["Jani Cache 02 - Wrap Up 01"] = {
262975,
266170,
},
["Barriera di Sangue"] = {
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
["Evocazione: Enciclopedia Antagonizzante"] = {
262985,
},
["Evocazione: Grimorio Animato"] = {
262986,
},
["Cosmetic - Grilling"] = {
262988,
},
["Dinamite Infusa d'Azerite"] = {
262990,
263796,
},
["Torcia Bruciante"] = {
262991,
262992,
268808,
280141,
},
["Pagina Turbine"] = {
262994,
},
["Dono dal Basso"] = {
262997,
303587,
},
["Ping Ancel on Gluttonous Slime"] = {
263001,
},
["Forgiatura Classica"] = {
263004,
},
["Forgiatura delle Terre Esterne"] = {
263005,
264436,
264437,
},
["Forgiatura di Nordania"] = {
263006,
264438,
264439,
},
["Forgiatura di Cataclysm"] = {
263007,
264440,
264441,
},
["Forgiatura di Pandaria"] = {
263008,
264442,
264443,
},
["Tell Baby Torga to Despawn (DNT)"] = {
263012,
},
["Holding Baby Torga (DNT)"] = {
263013,
289936,
},
["Carrying Coin"] = {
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
["Ingegnosità della Prigione"] = {
263022,
},
["Remove Carrying Coin"] = {
263024,
},
["Taking the Loa Road Wrap Up"] = {
263025,
263026,
},
["Sguardo della Rovina"] = {
263027,
312118,
},
["Conversation: First Dirt Pile Removed"] = {
263034,
268806,
},
["Rottura Alveare di Cantafiori"] = {
263036,
},
["Nutrimento Sferzasangue"] = {
263042,
},
["Rimozione Bombe Puzzolenti"] = {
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
["Totem dell'Ira Esplosiva"] = {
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
["Trasporto Scudo"] = {
263076,
390590,
},
["Schiavo Mentale"] = {
263077,
277498,
},
["Cosmetic Spirit Channel"] = {
263078,
263079,
263081,
263121,
},
["Tossina di Pianta Sferzante"] = {
263080,
389033,
425528,
},
["Cosmetic Boss Channel"] = {
263082,
},
["Canalizzazione Raggio di Fuoco"] = {
263084,
424046,
427970,
427988,
},
["Esperimento Alchemico"] = {
263086,
264309,
},
["Manipolatore Titanico"] = {
263088,
},
["Trasporto Stivale"] = {
263090,
},
["Senza Stivale"] = {
263097,
},
["Create Scene"] = {
263099,
263101,
345167,
345177,
},
["Fiamma Ossidrica"] = {
263103,
263105,
466906,
466907,
},
["Furto degli Stivali di Nesingwary"] = {
263104,
},
["Grimorio dell'Aldilà"] = {
263111,
},
["Trasporto Pergamene"] = {
263118,
303321,
310753,
328845,
},
["Cosmetic - Unarmed Drumming - Breakable"] = {
263119,
},
["Lancia da Cacciatore"] = {
263120,
},
["Tiro Lancia dei Sabbiafurente"] = {
263122,
},
["Richiamo Tentacolo"] = {
263123,
263124,
},
["[NOT USED] Summon Rhan'ka"] = {
263130,
},
["Hezrel's mount ride (DNT)"] = {
263133,
267567,
},
["Maestria: Legame Spirituale"] = {
263135,
459722,
459726,
},
["Giant Banana (Right Hand)"] = {
263136,
},
["Zulsan's Skull (Head)"] = {
263137,
},
["Vincolo Spirituale"] = {
263141,
},
["Hezrel Slam Onto Ground (DNT)"] = {
263147,
},
["Liberazione Spirito Incatenato"] = {
263158,
},
["Totem Spirapietra"] = {
263173,
263174,
},
["Big Hunter Mon Abandon"] = {
263175,
},
["Spirapietra"] = {
263180,
263185,
263189,
},
["Trasporto Pietra"] = {
263184,
263203,
298319,
409788,
},
["Flanker's Advantage [NYI]"] = {
263186,
},
["Frenesia Estrattiva"] = {
263199,
263211,
},
["Lancia di Roccia"] = {
263202,
271579,
1215934,
1215943,
},
["Risveglio Spirituale"] = {
263204,
392051,
392066,
1270375,
},
["Ingresso Negato"] = {
263205,
},
["Dardo Stordente"] = {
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
["Ordine: Detonazione"] = {
263214,
264648,
},
["Barriera Tettonica"] = {
263215,
387734,
388393,
388396,
},
["Cursed Coin Prison"] = {
263219,
},
["Marchio del Dio del Sangue"] = {
263224,
},
["Rottura Alveare di Pungisabbia"] = {
263232,
},
["Lama Folgorante"] = {
263234,
},
["Pergamena Sospesa"] = {
263241,
},
["Pegno Personale"] = {
263251,
},
["The Stormwind Extraction Scenario Launch"] = {
263252,
},
["Conduzione"] = {
263256,
263371,
263374,
},
["Sputo Roccioso"] = {
263262,
275178,
361052,
1240561,
},
["Accovacciamento"] = {
263272,
},
["Cosmetic - Cower Breakable"] = {
263280,
},
["Prestito"] = {
263282,
},
["Vigore del Sangue"] = {
263284,
},
["Esplosione della Fenice"] = {
263285,
264404,
},
["Hold Palm Frond"] = {
263286,
},
["Evocazione: Bestia di Vimini"] = {
263293,
263294,
263299,
},
["Abbandono M.IM.MO."] = {
263302,
},
["Abbandono Costrutto"] = {
263303,
264649,
264744,
},
["Conversation: Desert History"] = {
263305,
},
["Chiacchiere Stordenti"] = {
263307,
},
["Credit - Cage Opened"] = {
263308,
},
["Send Event - Rhan'ka Jump Out of Hiding"] = {
263311,
},
["Guida Aquila"] = {
263312,
},
["Massa Ondulante"] = {
263320,
263321,
263326,
271953,
},
["Tell South Forest Questgivers to Move"] = {
263322,
},
["Miele Frantumato"] = {
263324,
},
["Conversation: Temple Spotted"] = {
263327,
},
["Liberazione Sam Robinson"] = {
263329,
},
["Evocazione: Diluvio Incatenato"] = {
263331,
},
["Death Realm Phase In"] = {
263332,
263802,
},
["Falconeria"] = {
263343,
},
["Vuoto Oscuro"] = {
263346,
391450,
},
["Alarm Bot Location Ping location"] = {
263348,
},
["Fuoco..."] = {
263353,
},
["Segnale dei Cannoni"] = {
263356,
},
["Circolo degli Elementi"] = {
263357,
275109,
},
["Heat Visual"] = {
263359,
},
["Send Event - Spawn Spirits"] = {
263366,
},
["Rigurgito dell'Oltretomba"] = {
263367,
263380,
263384,
},
["Risorsa"] = {
263369,
1284946,
},
["Matrice d'Alimentazione"] = {
263372,
263418,
263420,
263426,
263433,
274174,
274559,
274566,
},
["Deposito Matrice d'Alimentazione"] = {
263373,
},
["Breakable Standing Scrubbing 01"] = {
263379,
},
["Impulso d'Allarme di Roballarme"] = {
263381,
266996,
},
["Kill Credit: Padlock"] = {
263382,
},
["Slancio Arcuato"] = {
263389,
263391,
263424,
263425,
263432,
263751,
274322,
274342,
},
["Kill Credit: Gate"] = {
263392,
},
["Lancio Corno"] = {
263398,
},
["Continua a Leggere"] = {
263400,
},
["Credit - Cannon Fired"] = {
263402,
},
["Impatto Sputafuoco"] = {
263403,
},
["Gelatinous Cocoon - Deprecated"] = {
263407,
},
["Cosmetic - Hold Mug Kul Tiras Tankard"] = {
263410,
369877,
},
["Pietra Marrone"] = {
263411,
},
["Lancio Matrice d'Alimentazione"] = {
263416,
},
["Locust Swarm Player Counter"] = {
263422,
},
["Fauci a Tenaglia"] = {
263423,
},
["Generazione Locuste"] = {
263428,
263430,
263431,
},
["Cosmetic - Drink Bamboo Mug"] = {
263434,
},
["Fisiologia Imperfetta"] = {
263436,
273214,
},
["Cosmetic - Eat Sethrak Kebab (Worm)"] = {
263438,
},
["Nucleo Elettrico"] = {
263445,
263448,
},
["Cosmetic - WAHang01 Breakable - With Dead"] = {
263460,
},
["Chain Beam + Shackles"] = {
263464,
},
["Quest Spell"] = {
263465,
},
["Grant Wrex Found Credit"] = {
263466,
},
["Anima Sacrificata"] = {
263469,
},
["Evocazione: Wrex"] = {
263470,
},
["Summon Creature"] = {
263480,
263486,
},
["Detonazione di Rioriginazione"] = {
263482,
263503,
263504,
267761,
269439,
273251,
281444,
},
["Summon Critter (Rabbit)"] = {
263488,
},
["Summon Monster (Honey Slime)"] = {
263490,
},
["Mod Scale -60%"] = {
263498,
},
["Attivazione Condotto"] = {
263499,
},
["Shadowell Visual"] = {
263500,
},
["Raccolta Informazioni Segrete"] = {
263505,
},
["Wavebending"] = {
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
["Impatto Razzo"] = {
263519,
263520,
263521,
},
["Interazione con lo Scarico Fognario"] = {
263522,
263523,
263524,
},
["Città d'Oro"] = {
263525,
263526,
291619,
},
["Palla Curva"] = {
263529,
},
["Bot AI Follow Advert"] = {
263532,
305743,
306160,
307245,
413569,
},
["Carica del Dardo"] = {
263533,
},
["Corrente di Rinforzo"] = {
263534,
263541,
269641,
269642,
},
["Guardia dell'Anima"] = {
263535,
},
["Raccolta Inchiostro"] = {
263538,
263543,
263548,
},
["Direhorn Training Course Bystanders"] = {
263547,
},
["Evocazione: Maschera del Sangue"] = {
263549,
},
["Mod Scale -75%"] = {
263551,
},
["Sparizione Medusa"] = {
263559,
},
["Destriero Rapido"] = {
263560,
},
["Can Be Pulled"] = {
263568,
},
["Immortale"] = {
263570,
263572,
},
["Trasporto Insegna"] = {
263582,
1219240,
},
["Ottenimento Cibo"] = {
263584,
420252,
420315,
},
["Impeto Travolgente"] = {
263588,
270823,
450334,
450335,
450342,
},
["Cibo Marcio"] = {
263592,
268287,
356482,
359222,
},
["Lancio Cibo"] = {
263595,
330968,
348575,
386061,
420253,
420274,
},
["Spazzata Maledetta"] = {
263596,
},
["Misure Disperate"] = {
263601,
300088,
458718,
},
["Maloschianto"] = {
263604,
},
["Cavalcatura Kodo"] = {
263606,
},
["Evocazione: Kodo da Guerra"] = {
263609,
},
["Anim Override"] = {
263611,
263612,
},
["Prerogativa del Re"] = {
263613,
263615,
},
["Conversation: Raal v Loti"] = {
263614,
263625,
},
["Lupo Pazzo"] = {
263616,
263618,
263620,
},
["Ripristino Gemma dell'Invocatore Celeste"] = {
263619,
267376,
},
["Ceneri di Theramore"] = {
263623,
},
["Maschera della Morte"] = {
263624,
447169,
448792,
449838,
464257,
},
["Bagliore Ghiacciato"] = {
263626,
},
["Lancio dei Dadi"] = {
263629,
1259750,
1304225,
},
["Update Phase Shift and Zone Aura"] = {
263631,
344473,
},
["Scavo in Corso"] = {
263632,
},
["Avatar del Deserto"] = {
263633,
263851,
},
["Rilascio Cibo"] = {
263634,
},
["Filo per la Biancheria"] = {
263635,
263636,
263637,
},
["Rimozione Cibo Marcio"] = {
263645,
},
["Witch's Curse: Newt"] = {
263652,
},
["Sangue Torbido"] = {
263657,
263659,
263667,
263669,
263688,
265385,
277155,
},
["Dono della Strega: Eccellenza"] = {
263664,
264815,
},
["Create Totem + Kill Credit"] = {
263666,
},
["Respiratore"] = {
263673,
},
["Tavoletta di Sulthis #1"] = {
263674,
},
["Nutrienti"] = {
263675,
},
["Tavoletta di Sulthis #2"] = {
263676,
},
["Tavoletta di Sulthis #3"] = {
263677,
},
["Tavoletta di Sulthis #4"] = {
263678,
},
["Tavoletta di Sulthis"] = {
263680,
},
["Clear Quests"] = {
263683,
},
["Banana Launch Pattern Alpha"] = {
263684,
},
["Veleno Soffocante"] = {
263685,
},
["Malattia Debilitante"] = {
263690,
338516,
338523,
408089,
},
["Scienza dei Gorilla"] = {
263696,
263699,
263702,
},
["Create Whistle + Kill Credit"] = {
263697,
},
["Cornofurente degli Zandalari"] = {
263707,
},
["Dono della Strega: Fermezza"] = {
263708,
264811,
},
["Abbandono Canali"] = {
263709,
},
["Rimozione Pergamena del Destino"] = {
263710,
},
["Witch's Curse: Inebriation"] = {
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
["Pennacchio di Fumo"] = {
263744,
},
["Cancel Check if all quests are accepted (DNT)"] = {
263747,
263749,
},
["Apparizione Missile"] = {
263748,
263755,
311348,
311349,
},
["Barriera di Talanji"] = {
263750,
},
["Apparizione Spazzatura"] = {
263753,
},
["Evocazione: Maestro Ashton"] = {
263760,
},
["Dardo per Inoculazione"] = {
263762,
},
["Evocazione: Apprendista Marten Webb"] = {
263767,
},
["Rotating Ring"] = {
263769,
},
["Ring Head"] = {
263770,
},
["Possesso Cassa"] = {
263771,
299356,
407149,
454309,
},
["Evocazione: Elmion"] = {
263773,
},
["Presenza Intimidatoria"] = {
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
["Estensione Ancestrale"] = {
263790,
382732,
},
["Bruciatura Fulminante"] = {
263792,
},
["Honey Bear Vignette Chest Credit"] = {
263793,
},
["Control Demolisher Kill Credit"] = {
263798,
},
["Create Dart + Kill Credit"] = {
263810,
264406,
},
["Impiastro Medico"] = {
263811,
},
["Tempesta di Frecce"] = {
263814,
},
["Riduzione Danneggiamento Integrità"] = {
263815,
},
["Spaghetti Finiti"] = {
263816,
},
["In Scala"] = {
263817,
328712,
342190,
345347,
431605,
473480,
473481,
},
["Ali Vigorose"] = {
263818,
},
["Evocazione: Treruote da Guerra"] = {
263820,
},
["Inabilitato"] = {
263822,
329508,
465696,
1225131,
1225842,
1301391,
},
["Esplosione Rigonfia"] = {
263824,
1231494,
1240376,
},
["AI Cast - Sethrak Banner (DNT)"] = {
263825,
},
["Stendardo di Guerra in Fiamme"] = {
263827,
},
["Azerite  Beam Channel"] = {
263830,
},
["Dono della Strega: Rabbia"] = {
263831,
264814,
},
["Dono della Strega: Vigore"] = {
263833,
264813,
},
["Apparizione Necroratore"] = {
263835,
},
["Morso Furioso"] = {
263840,
303183,
},
["Credit - Journal Read"] = {
263842,
263849,
},
["Wicker Servitor Ground Trap"] = {
263844,
},
["AI Cast - Sethrak Supplies (DNT)"] = {
263847,
},
["Pungiglione Tossico"] = {
263858,
313607,
},
["Scudo di Scaglie"] = {
263865,
},
["Pelle d'Ossidiana"] = {
263867,
306005,
306070,
314803,
314907,
315198,
316651,
},
["Pelliccia Dura"] = {
263869,
},
["Volontà della Regina"] = {
263872,
},
["AI Cast - Krolusk Feed"] = {
263875,
},
["Astuzia del Drago"] = {
263887,
},
["Falciata Frenetica"] = {
263889,
263893,
},
["Trattenuta"] = {
263894,
272896,
272897,
},
["Purificazione Infezione"] = {
263895,
},
["Spezzaselce"] = {
263897,
},
["Unghiata Frastagliata"] = {
263899,
},
["Rapidità del Serpente"] = {
263904,
},
["Fendente Marchiante"] = {
263905,
},
["Terrore delle Gallerie"] = {
263906,
},
["Cosmetic - ChannelCastDirected Breakable"] = {
263907,
},
["Lama Impolverata d'Azerite"] = {
263909,
263919,
},
["Kill Credit - Writings"] = {
263913,
},
["Raffica di Piume"] = {
263916,
},
["Blight Visual 1"] = {
263918,
},
["Ruvidità"] = {
263920,
263921,
},
["Wicker Servitor Standby  Trap"] = {
263923,
},
["Vicinanza"] = {
263924,
},
["Pelliccia Spessa"] = {
263926,
263934,
},
["Presa Maledetta"] = {
263928,
},
["Radici Spinose"] = {
263929,
263930,
263931,
263932,
},
["Send Event: Stage Complete"] = {
263935,
263936,
},
["Mantoargenteo"] = {
263938,
263939,
},
["Acque Viventi"] = {
263944,
},
["Completamento Scenario"] = {
263948,
263949,
342657,
},
["Evocazione: Boscaiolo Immobilizzato"] = {
263955,
},
["Energie Instabili"] = {
263956,
},
["Endotossina"] = {
263957,
},
["Groviglio di Serpenti"] = {
263958,
263964,
1290029,
1290030,
1290031,
},
["Raffica d'Anima"] = {
263959,
335783,
},
["Candele Protettive"] = {
263961,
264027,
},
["Protezione Risonante"] = {
263962,
269279,
270568,
},
["Healing Zalu'To (DNT)"] = {
263967,
},
["Zalu'To Injured (DNT)"] = {
263969,
},
["Evocazione: O'no"] = {
263973,
},
["Sparizione O'no"] = {
263974,
},
["Latent Fire Power (DNT)"] = {
263976,
},
["Aggregazione"] = {
263980,
450529,
452058,
452168,
469101,
1257987,
1277686,
1292919,
1292922,
},
["Ondata di Veleno"] = {
263982,
263983,
263985,
263986,
263988,
1287330,
1294637,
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
["Turbine Elementale"] = {
263984,
268953,
268954,
268955,
268956,
270667,
},
["Ascolto della Chiamata"] = {
263987,
271681,
271685,
271686,
443444,
},
["Evocazione dell'Ira"] = {
263990,
},
["Insalata di Matematica"] = {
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
["Morte Strisciante"] = {
264000,
},
["Francois"] = {
264001,
},
["Cosmetic - UseStanding (Sethrak Crystal) Breakable"] = {
264005,
},
["Dono Oscuro"] = {
264006,
1242952,
},
["Escursione dell'Anima"] = {
264007,
},
["Zandalar Finale Scenario Launch"] = {
264009,
},
["Skeleton Freeze State"] = {
264011,
264097,
},
["Torrente in Piena"] = {
264015,
264016,
454526,
454528,
454529,
454530,
454531,
},
["Applicazione Stivali"] = {
264018,
},
["Cavalca Raptor"] = {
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
["Capsula Mareale"] = {
264025,
268280,
},
["Maintain Summon - O'no"] = {
264030,
},
["Medi-Bot"] = {
264031,
},
["Sciame Strisciante"] = {
264032,
264033,
264039,
275772,
279732,
},
["Ride Winston"] = {
264036,
},
["Reverse Cast Ride Winston"] = {
264037,
},
["Spine Sradicate"] = {
264040,
},
["Disimpegno dall'Esca d'Ombra"] = {
264045,
},
["Stabilizzazione Elementale del Magma"] = {
264046,
},
["Congedo Elementale del Magma"] = {
264051,
},
["AI Cast - Spy on Korthek"] = {
264054,
},
["Brutosauro Carovana Possente"] = {
264058,
},
["Grant Clue Credit"] = {
264065,
},
["King Freeze State"] = {
264068,
},
["Frenesia d'Ascia"] = {
264070,
264074,
264075,
},
["Sferzata del Terrore"] = {
264078,
},
["Cosmetic - Thorn State"] = {
264079,
},
["Pergamena Misteriosa"] = {
264081,
265708,
},
["Fendente di Corno"] = {
264084,
},
["Sfuriata Infernale"] = {
264090,
264275,
},
["Occhiali da Corgi Troppo Potenti"] = {
264091,
},
["Kill Credit: Korthek Meeting"] = {
264093,
},
["Client Scene Start"] = {
264095,
264346,
},
["Specialista d'Armi"] = {
264096,
},
["Testata Potente"] = {
264098,
},
["Speed + Transform"] = {
264100,
},
["Scatto Crescente"] = {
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
["Feticcio Potenziato della Bruciatura"] = {
264107,
264120,
264142,
},
["Lama Oscurata"] = {
264110,
264111,
},
["Fiamme degli Antenati"] = {
264113,
},
["Evocazione: Demonio Vile"] = {
264119,
474408,
1251778,
1251781,
},
["Elettropotenza"] = {
264121,
},
["I'm a Cobra"] = {
264124,
},
["Fascinazione"] = {
264127,
264204,
279366,
281875,
1242467,
1242485,
},
["Event - First Witch"] = {
264128,
},
["Uccisione Strega"] = {
264132,
264133,
},
["Event - Second Witch"] = {
264134,
},
["Event - Third Witch"] = {
264136,
},
["Combattimento con Giocatori"] = {
264139,
},
["Cornofurente Sconfitto"] = {
264143,
264157,
},
["Vincolo Abissale"] = {
264147,
264148,
},
["Pergamena della Registrazione"] = {
264149,
},
["Soffio della Decadenza"] = {
264159,
1215738,
},
["Dinomanzia: Cornofurente"] = {
264164,
},
["Despawn Personal Clones"] = {
264165,
},
["Burnt (DNT)"] = {
264167,
},
["Undead  Transform (DNT)"] = {
264168,
},
["Courtyard Scene"] = {
264169,
264171,
},
["Anima Bruciata"] = {
264170,
},
["Nucleo Demoniaco"] = {
264173,
267102,
270171,
270176,
},
["Dardo Stregato Fatale"] = {
264174,
},
["Succo Finito"] = {
264181,
},
["Coming Soon"] = {
264186,
},
["Acque Corrosive"] = {
264187,
},
["Benedizione di Kimbul"] = {
264189,
},
["Ride Raptor (DNT)"] = {
264193,
},
["Fauci Necrotiche"] = {
264195,
},
["A Ritmo"] = {
264198,
272733,
407404,
407405,
461797,
},
["Rimbalzo Turbinante"] = {
264199,
},
["Ping Lumberjack"] = {
264203,
},
["Zandalar Finale Ambient Scene"] = {
264207,
},
["Alchimia delle Terre Esterne"] = {
264213,
264214,
},
["Pozione Indebolente"] = {
264216,
264217,
264218,
},
["Alchimia di Nordania"] = {
264220,
264221,
},
["Guida Vecchio K'zlotec"] = {
264223,
264610,
264839,
},
["Detonazione di Fuoco Selvaggio"] = {
264224,
264225,
264226,
},
["Summon Zalu'To (DNT)"] = {
264228,
},
["Summon Jin'Tiki (DNT)"] = {
264229,
},
["[NOT USED] NYI Sethrin Saps OOC Target"] = {
264230,
},
["Summon Zul'Ajin (DNT)"] = {
264231,
},
["Modalità Attacco"] = {
264232,
},
["Cancel All Summons (DNT)"] = {
264237,
267568,
270574,
271803,
292635,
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
["Alchimia di Cataclysm"] = {
264243,
264244,
},
["Alchimia di Pandaria"] = {
264245,
264246,
},
["Alchimia di Kul Tiras"] = {
264255,
264256,
},
["Detonazione Melmosa"] = {
264257,
},
["Krag'wa"] = {
264709,
274970,
},
["Pozione dell'Acume del Combattimento"] = {
264276,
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
["Boar Taxi"] = {
264303,
},
["Manrovescio Selvaggio"] = {
264305,
},
["Conversation: Unlikely Allies"] = {
264308,
},
["Piazzamento Distrazione"] = {
264310,
},
["Deduzione Letale"] = {
264311,
},
["Assassino dell'Orda"] = {
264314,
},
["Board Vehicle"] = {
264319,
286659,
},
["Ping Raimond on Quest Complete"] = {
264322,
},
["Ghiaccio Spinoso"] = {
264324,
},
["Summon Invisible Bunny (DNT)"] = {
264329,
},
["Contusione della Tartaruga"] = {
264333,
},
["Menomato"] = {
264335,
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
["Sethrak Carry Sack"] = {
264342,
},
["Kill Credit: Korthek Market"] = {
264347,
},
["Spazzata di Coda della Tigre"] = {
264348,
},
["Contrappeso"] = {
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
["Testa Parlante di Inora"] = {
264358,
},
["Spostamento Barriera"] = {
264359,
},
["Agilità Alare"] = {
264360,
},
["Brace Ardente"] = {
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
["Riconoscimento Fuoco Fatuo"] = {
264366,
},
["Empatia della Covata"] = {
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
["Anima a Brandelli"] = {
264378,
},
["Candeliere Fiammeggiante"] = {
264379,
264389,
},
["Kill Credit: East Spire"] = {
264380,
},
["Consumo Frammenti"] = {
264384,
},
["Consumo Brandello"] = {
264385,
},
["Vulnerable(+200%) to Commander Abilities (Encounter 3; Hidden)"] = {
264386,
},
["Fine Saltellante"] = {
264394,
264398,
264399,
264403,
},
["Talismano Spettrale"] = {
264396,
},
["Aspirazione Vigorosa"] = {
264397,
},
["Colpo di Guscio"] = {
264400,
363729,
},
["Barile Invecchiato"] = {
264401,
264465,
308346,
},
["Fulmine Torrione Occidentale"] = {
264405,
},
["Soldato dell'Orda"] = {
264408,
},
["Esplosivo di Tracciamento"] = {
264411,
264456,
264476,
},
["Assassino dell'Alleanza"] = {
264415,
},
["Soldato dell'Alleanza"] = {
264420,
},
["Cancel Aura: Nullification Barrier"] = {
264423,
},
["Fulmine Torrione Orientale"] = {
264426,
},
["Qiraji Warrior Fixate Controller"] = {
264428,
264701,
},
["Incantesimo d'Attacco"] = {
264429,
},
["Armature di Monelite"] = {
264430,
264519,
},
["Armi di Monelite"] = {
264431,
264514,
},
["Forgiatura di Kul Tiras"] = {
264448,
264449,
},
["Armi di Argento della Tempesta"] = {
264450,
264513,
},
["Armature di Argento della Tempesta"] = {
264451,
264517,
},
["Armature di Platino"] = {
264452,
264516,
},
["Armi di Platino"] = {
264453,
264515,
},
["Incantamento delle Terre Esterne"] = {
264460,
264461,
},
["Incantamento di Nordania"] = {
264462,
264463,
},
["Incantamento di Cataclysm"] = {
264464,
264466,
},
["Incantamento di Pandaria"] = {
264467,
264468,
},
["Incantamento di Kul Tiras"] = {
264473,
264474,
},
["Presa dagli Abissi"] = {
264477,
264522,
264526,
},
["Ingegneria delle Terre Esterne"] = {
264479,
264480,
},
["Ingegneria di Nordania"] = {
264481,
264482,
},
["Ingegneria di Cataclysm"] = {
264483,
264484,
},
["Ingegneria di Pandaria"] = {
264485,
264486,
},
["Rilascio Malak"] = {
264489,
},
["Ingegneria di Kul Tiras"] = {
264492,
264493,
},
["Runografia delle Terre Esterne"] = {
264496,
264497,
},
["Runografia di Nordania"] = {
264498,
264499,
},
["Runografia di Cataclysm"] = {
264500,
264501,
},
["Runografia di Pandaria"] = {
264502,
264503,
},
["Runografia di Kul Tiras"] = {
264508,
264509,
},
["Ritorno Irregolare"] = {
264511,
264512,
},
["[NOT USED] Ping Sethrin + Thrakne Guardians"] = {
264518,
},
["Serpente Tagliente"] = {
264520,
},
["Ping Raimond on Quest Start"] = {
264523,
},
["Disembodied Red Ocular Nightvision Extender"] = {
264524,
},
["Trappola di Schegge"] = {
264525,
264527,
264529,
264531,
},
["Tentacoli dell'Afflizione"] = {
264528,
264530,
264552,
268165,
268166,
268168,
},
["Oreficeria delle Terre Esterne"] = {
264534,
264535,
},
["Oreficeria di Nordania"] = {
264537,
264538,
},
["Oreficeria di Cataclysm"] = {
264539,
264541,
},
["Oreficeria di Pandaria"] = {
264542,
264543,
},
["Oreficeria di Kul Tiras"] = {
264548,
264549,
},
["Scheggia Frantumante"] = {
264550,
264551,
341480,
341481,
},
["Attack1H>CombatWound [DNT]"] = {
264554,
391582,
1262593,
},
["Sethrak - 1h Combat Ready (DNT)"] = {
264555,
},
["Salsedine Soffocante"] = {
264560,
264703,
264714,
264773,
266920,
268194,
268196,
},
["Banditore"] = {
264567,
},
["Sethrak Cannon Aura"] = {
264575,
},
["Conciatura delle Terre Esterne"] = {
264579,
264580,
},
["Conciatura di Nordania"] = {
264581,
264582,
},
["Conciatura di Cataclysm"] = {
264583,
264584,
},
["Conciatura di Pandaria"] = {
264585,
264586,
},
["Conciatura di Kul Tiras"] = {
264592,
264593,
},
["Esplosione di Vampafiamma"] = {
264598,
},
["Tending Bar"] = {
264605,
},
["Infuso della Vigoria"] = {
264608,
264715,
265056,
},
["Ping Event"] = {
264615,
265378,
317720,
},
["Sartoria delle Terre Esterne"] = {
264618,
264619,
},
["Sartoria di Nordania"] = {
264620,
264621,
},
["Sartoria di Cataclysm"] = {
264622,
264623,
},
["Sartoria di Pandaria"] = {
264624,
264625,
},
["Sartoria di Kul Tiras"] = {
264630,
264631,
},
["Cucina Classica"] = {
264632,
},
["Cucina delle Terre Esterne"] = {
264634,
264635,
},
["Cucina di Nordania"] = {
264636,
264637,
},
["Cucina di Cataclysm"] = {
264638,
264639,
},
["Cucina di Pandaria"] = {
264640,
264641,
},
["Cucina di Kul Tiras"] = {
264646,
264647,
},
["Globo Morente"] = {
264655,
},
["Maree Devastanti"] = {
264657,
264658,
1287508,
1287513,
1287520,
1287522,
1287552,
},
["Ships Enters Dungeon"] = {
264659,
},
["Bende Marce"] = {
264660,
264661,
},
["Allenamento per Resistenza"] = {
264662,
382940,
},
["Sete del Predatore"] = {
264663,
284301,
1213511,
1215617,
1220714,
},
["Cuore delle Foreste"] = {
264665,
264666,
},
["Cerchio della Vita"] = {
264668,
387228,
},
["Mandibole Fetide"] = {
264669,
264670,
},
["Arcano Antico"] = {
264672,
264673,
304048,
},
["Client Scene Start: Korthek Fall"] = {
264674,
},
["Cercafuoco"] = {
264675,
264676,
},
["Giustizia Scatenata"] = {
264677,
264685,
264687,
},
["Ship Enters Dungeon"] = {
264678,
},
["Zanna Squartante"] = {
264688,
},
["8.0 Town Crier - Offhand Goblin Wanted Poster"] = {
264692,
},
["Espulsione Marcia"] = {
264693,
264694,
264697,
264698,
264712,
268231,
},
["Barra del Tempo"] = {
264699,
},
["Scaglie Rinforzate"] = {
264705,
},
["Scaglie Riflettenti"] = {
264706,
},
["Evento Crescita"] = {
264708,
},
["Artigli Tossici"] = {
264711,
264713,
},
["Armor Visual - Grunt - Rank 1"] = {
264720,
},
["Consumo Totale"] = {
264730,
264734,
274105,
274106,
303895,
},
["Lama Caricata"] = {
264736,
264745,
},
["Eye Beam Stalker Transform"] = {
264738,
264865,
},
["Abilità di Guerra"] = {
264739,
},
["Ride AFMOD (DNT)"] = {
264743,
},
["Channel Lightning From Staff - DO NOT USE"] = {
264748,
},
["Balsamo Curativo di M.IM.MO.VO."] = {
264754,
},
["Event - Inquisitors Charge"] = {
264758,
},
["Pergamena da Guerra dell'Intelletto"] = {
264760,
264766,
},
["Pergamena da Guerra dell'Urlo di Battaglia"] = {
264761,
264767,
},
["Munizione Incendiaria"] = {
264762,
265092,
265097,
265098,
265099,
},
["Passo Scintillante"] = {
264763,
264765,
267287,
},
["Pergamena da Guerra della Fermezza"] = {
264764,
264769,
},
["Arrivo di Genn"] = {
264770,
264771,
264772,
},
["Inchiostro Ultramarino"] = {
264776,
},
["Inchiostro Cremisi"] = {
264777,
},
["Inchiostro Viridescente"] = {
264778,
},
["Benedizione di Akunda"] = {
264780,
265774,
265775,
265776,
272329,
},
["Summon Pike"] = {
264784,
},
["Buco del Divoramento"] = {
264794,
},
["Ping Drone"] = {
264806,
318297,
},
["Abbandono M.IM.MO.VO."] = {
264810,
},
["General Proc Aura"] = {
264817,
281826,
},
["Witch's Boon: All Stat Buff Picker"] = {
264819,
},
["Witch's Boon: Extra Pep Buff Picker"] = {
264821,
},
["Witch's Curse: Damage Buff Picker"] = {
264823,
},
["Set: Piastre del Difensore Sha'tari"] = {
264826,
},
["Witch's Curse: Sluggish Rage Buff Picker"] = {
264827,
},
["Witch's Curse: Inebriation Buff Picker"] = {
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
["Set: Tenuta Feroce dei Lupi Bianchi"] = {
264835,
},
["Talismano Vincolante"] = {
264836,
264860,
},
["Set: Abiti Cerimoniali di Karabor"] = {
264837,
},
["Combat Player Damage Check"] = {
264841,
},
["Guida Pa'ku"] = {
264845,
},
["Attivazione Torrione Occidentale"] = {
264861,
},
["Attivazione Torrione Orientale"] = {
264862,
},
["Lightning Dissolve In"] = {
264866,
},
["Possesso Pozione Puzzolente"] = {
264870,
},
["Cleanup Enraging Vapors"] = {
264873,
},
["Crow's Nest Scope (DND)"] = {
264876,
},
["Mirino della Coffa"] = {
264877,
264878,
264960,
264961,
264962,
},
["Costruzione Orrore d'Ossa"] = {
264879,
},
["Morte Statica"] = {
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
["Evocazione: Lorash"] = {
264886,
264887,
275297,
},
["Liquidazione Brutale"] = {
264893,
264906,
264907,
},
["Raccoglitore Magnetico di Monete"] = {
264894,
},
["Orrore d'Ossa"] = {
264895,
},
["Visione Orripilante"] = {
264896,
1243105,
1243113,
1255584,
},
["Davvero Irascibile"] = {
264897,
},
["Jump To Dest"] = {
264901,
},
["Acque Eruttive"] = {
264903,
264911,
264912,
264913,
264941,
264943,
265030,
},
["Evocazione: Orrore d'Ossa"] = {
264905,
},
["Equipaggiamenti Congelati"] = {
264909,
},
["Rilascio Maialino"] = {
264910,
},
["Trigger Raimond Conversation"] = {
264914,
264915,
},
["Spirale Folgorante"] = {
264917,
},
["Salvato"] = {
264920,
},
["Visione del Mojo di Talanji"] = {
264922,
},
["Mojo del Sangue"] = {
264924,
},
["Evocazione: Moxie Torcitoppe"] = {
264925,
264926,
},
["Water Dissolve In"] = {
264929,
},
["Distruzione Tentacolo"] = {
264930,
},
["Richiamo Servitore"] = {
264931,
264936,
},
["Don't Stalk me - Complete"] = {
264935,
267122,
},
["AI Aggro VO Tag"] = {
264939,
},
["Arco dei Sethrak"] = {
264946,
},
["Lacerazione Crudele"] = {
264947,
},
["Consume Servant Ping"] = {
264948,
},
["Cosmetic Titan Spark"] = {
264950,
},
["Scintilla Titanica"] = {
264954,
265061,
266470,
267019,
293613,
},
["Mirino di Monelite dell'Alacrità"] = {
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
["Soppressione Dolore"] = {
264968,
},
["Old God FX"] = {
264974,
264976,
269587,
269618,
274647,
},
["Flashback Effect"] = {
264975,
265459,
},
["Assistenza del Soldato"] = {
264982,
},
["Human Corpse Visual"] = {
264983,
265068,
},
["Preghiera del Loa: Barriera"] = {
264994,
283977,
287465,
287466,
287581,
},
["Ascia Ardente"] = {
265000,
},
["Detonazione Marina"] = {
265001,
},
["Consumo Servitore"] = {
265002,
},
["Bastone di Boscovespro Nero"] = {
265003,
},
["Geyser Cosmetic"] = {
265012,
},
["Raccolto di Sangue"] = {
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
["Fitolama"] = {
265027,
},
["Summon Taxi"] = {
265029,
},
["Armor Visual - Tauren Warrior - Rank 1"] = {
265033,
},
["Lamanera Runica"] = {
265034,
},
["Creazione Pozione"] = {
265035,
265060,
265063,
265064,
},
["Artiglio dell'Ombromante"] = {
265036,
},
["Armor Visual - Tauren Warrior - Rank 2"] = {
265038,
},
["Armor Visual - Tauren Warrior - Rank 3"] = {
265039,
},
["Focus Fire Target"] = {
265040,
},
["Sacrificio del Sangue"] = {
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
["Richiamo Crostaceo"] = {
265044,
265048,
265050,
},
["Globi Pustolosi"] = {
265045,
265047,
265049,
},
["Planata Marina"] = {
265051,
},
["Bot Leader Designation"] = {
265053,
},
["Possesso Fiori"] = {
265055,
426918,
443809,
},
["Ascia Sanguinaria"] = {
265057,
1301851,
1301964,
},
["Talismano della Servitù"] = {
265062,
},
["Truceartiglio"] = {
265066,
},
["Minaccia Nera"] = {
265071,
},
["Saettatore"] = {
265072,
},
["Squartatore di Silitide"] = {
265073,
},
["Sussurro dalle Profondità"] = {
265077,
},
["Attrezzo del Disarmo di Shoni"] = {
265078,
},
["Martello della Tempesta del Cavaliere di Grifoni"] = {
265079,
},
["Spada Magistrale di Linken"] = {
265082,
},
["Infuso della Confidenza"] = {
265085,
265086,
265088,
},
["Incendiary Ammunition (DND)"] = {
265090,
},
["Dono di G'huun"] = {
265091,
265160,
},
["Fiamme del Profeta Oscuro"] = {
265093,
265115,
265120,
265121,
265122,
},
["Frost-Laced Ammunition (DND)"] = {
265094,
},
["Munizione Gelida"] = {
265095,
265096,
265100,
265101,
265102,
},
["Bacchetta del Crepuscolo Incantata"] = {
265105,
},
["Bacchetta Ombrale dell'Incantatore"] = {
265106,
},
["Scettro Magico dell'Incantatore"] = {
265110,
265111,
265112,
},
["Sfasatore Temporale Instabile"] = {
265116,
283914,
283915,
283916,
348479,
},
["RP Trigger"] = {
265118,
},
["Lama Velenifera"] = {
265119,
1239237,
},
["Pillar FX"] = {
265123,
},
["Coin Missile 3"] = {
265125,
},
["Infezione Persistente"] = {
265127,
281080,
},
["Vettore Omega"] = {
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
["Armato per Esplodere"] = {
265132,
},
["Moxi Bomb Comment"] = {
265134,
},
["Teletrasporto: Brennadam"] = {
265136,
293915,
},
["Modalità Indagine di Earl-E"] = {
265141,
},
["Cosmetic - Mine Armed"] = {
265142,
},
["Esplosione Invernale"] = {
265146,
396447,
},
["Flagellazione Miscredente"] = {
265147,
269357,
},
["Spire Stritolanti"] = {
265150,
},
["Strappacuori"] = {
265152,
},
["Spadaraldo della Rovina"] = {
265162,
},
["Add Warp In Cosmetic"] = {
265164,
},
["Sbudellamento in Carica"] = {
265165,
265166,
},
["Infuso dell'Acidità"] = {
265168,
265171,
278467,
},
["Punta di Darrow"] = {
265174,
},
["Martello Gelaossa"] = {
265176,
},
["Afflizione Evolvente"] = {
265178,
},
["Successo"] = {
265181,
265182,
271696,
276797,
336795,
383655,
393514,
440730,
},
["Evocazione: Tiranno Demoniaco"] = {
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
["Evocazione: Globo di Sangue"] = {
265196,
},
["Normalità"] = {
265197,
},
["Periodic Shield Beam"] = {
265198,
},
["Utilizzo Rimedio"] = {
265199,
},
["Dummy Aura: Large Fire"] = {
265200,
},
["Dummy Aura: Smoke Cloud"] = {
265201,
},
["Parola Sacra: Salvezza"] = {
265202,
},
["Kill Credit Rock Wall"] = {
265203,
},
["Esplosivi di Moxie"] = {
265204,
},
["Immunosoppressione"] = {
265206,
},
["Roccavento in Fiamme"] = {
265207,
},
["Gestazione"] = {
265208,
265209,
265212,
265215,
266077,
},
["Combattimento di Pa'ku"] = {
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
["Evocazione: Roballarme"] = {
265218,
265411,
},
["Pozione Scegli Me"] = {
265219,
},
["Vigore del Re dei Drust"] = {
265220,
},
["Sangue Infuocato"] = {
265221,
265226,
273104,
},
["Produzione di Massa"] = {
265222,
},
["Scavatore delle Caverne"] = {
265223,
},
["Forgiato nelle Fiamme"] = {
265224,
},
["Whisper Threat List Points0"] = {
265228,
},
["Martello da Guerra di Platino Scintillante"] = {
265230,
},
["Storcibudella"] = {
265233,
},
["Lamassassina di Hameya"] = {
265234,
},
["Incidicore"] = {
265238,
},
["Lancio Ossa"] = {
265241,
},
["Tell Cleardawn to Move to Gol Osigr"] = {
265242,
},
["Stage 1"] = {
265244,
},
["Teletrasporto: Valle dei Sacraonda"] = {
265247,
},
["Quel'Serrar"] = {
265255,
},
["Moxi Magnet comment"] = {
265257,
},
["Salvataggio Barbagruggo"] = {
265262,
},
["AI Cast - Pterrodax Egg"] = {
265263,
},
["Spada del Velocista"] = {
265266,
},
["Melma delle Fogne"] = {
265271,
},
["Detonazione di Fuoco Demoniaco"] = {
265279,
},
["Geyser di Sangue"] = {
265281,
265370,
265928,
277438,
},
["Lama dell'Infinito"] = {
265285,
},
["Helm Visual"] = {
265286,
265289,
},
["Cavalcaviverne"] = {
265288,
265290,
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
["Evocazione: Piantina"] = {
265304,
},
["Evocazione: Pianta Cattiva"] = {
265305,
},
["Vis'kag, la Spargisangue Bruciata"] = {
265310,
},
["Cappello del Temibile Pirata"] = {
265313,
},
["Quel'Serrar Luccicante"] = {
265317,
},
["Fendente Gemello"] = {
265323,
265324,
265332,
265341,
},
["Quel'Serrar Brunita"] = {
265327,
},
["Lettura Ordini di Congedo"] = {
265330,
},
["Vis'kag, la Spargisangue Temprata"] = {
265331,
},
["Pugno sul Muso"] = {
265337,
},
["Sciame di Imp"] = {
265339,
434474,
434476,
434479,
},
["Sepoltura Contaminata"] = {
265342,
},
["Morbo del Rospo"] = {
265352,
265354,
},
["Evocazione: K'thir"] = {
265355,
},
["Purificazione Contaminazione di Grottamarcia"] = {
265356,
},
["Inganno Torbido"] = {
265358,
265360,
265361,
265363,
265369,
265402,
265437,
281473,
},
["Leccata Ammorbata"] = {
265364,
},
["Taglio della Rovina"] = {
265365,
},
["Difesa Animata"] = {
265368,
},
["Liberato"] = {
265373,
272117,
289188,
302489,
},
["Graffio di Kimbul"] = {
265375,
},
["Intrappolamento Uncinato"] = {
265377,
1266374,
1266378,
1266381,
},
["Quaggiù!"] = {
265379,
},
["Marching Death Trigger"] = {
265381,
},
["Preghiera del Loa: Rigenerazione"] = {
265382,
265647,
},
["Venti dell'Inverno"] = {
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
["Dalla Morte la Vita"] = {
265384,
},
["Zona di Dolore"] = {
265386,
},
["Sacrificio Rituale"] = {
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
["Postura Sacrificale"] = {
265389,
},
["Lancio Scarto"] = {
265390,
461315,
474438,
},
["Scatto d'Ira Sostanzioso"] = {
265391,
265392,
265393,
},
["Trappole Congelanti"] = {
265394,
},
["Salice Infrangente"] = {
265408,
},
["Salice Pietrificato"] = {
265409,
265413,
292823,
292824,
},
["Squarciadestino di Manonera"] = {
265414,
292975,
},
["Spadone dell'Apocalisse di Manonera"] = {
265416,
},
["A Caccia di Murloc"] = {
265417,
265564,
268597,
273574,
},
["Lama Nera di Shahram"] = {
265419,
292991,
},
["Salice Gocciolante"] = {
265420,
265421,
},
["Piani Recuperati"] = {
265424,
},
["Attacco dello Squalo"] = {
265430,
},
["Danni del Famiglio Aumentati"] = {
265432,
},
["Maledizione Avvizzente"] = {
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
["Carne Puzzolente"] = {
265438,
},
["Tintura del Potere Infinitesimale"] = {
265440,
},
["Scatter Shot Protection Aura"] = {
265441,
},
["Tintura delle Correnti"] = {
265442,
},
["Tintura degli Abissi Infiniti"] = {
265443,
},
["Tintura dell'Orizzonte Vasto"] = {
265444,
},
["Tintura della Risacca"] = {
265446,
},
["Serpente Affascinante"] = {
265447,
},
["Permanent Feign Death On Spawn"] = {
265448,
},
["Clone Kid"] = {
265453,
},
["Credit - Ring Looted"] = {
265457,
},
["Lingua: Binario Gnomesco"] = {
265460,
},
["Lingua: Binario Goblin"] = {
265461,
},
["Langua: Kalimag"] = {
265462,
},
["Lingua: Lunagufo"] = {
265463,
},
["Lingua: Murloc"] = {
265464,
},
["Lingua: Shath'yar"] = {
265465,
},
["Lingua: Folletto"] = {
265466,
},
["Lingua: Zombi"] = {
265467,
},
["Rak'jan Ride (DNT)"] = {
265471,
265472,
265548,
273976,
273985,
},
["Mod Language Shath'Yar"] = {
265473,
},
["Fulmine Potenziato"] = {
265475,
265480,
},
["Summon Finale Vehicle"] = {
265479,
},
["Respinta Potente"] = {
265481,
},
["Kid Run Away"] = {
265483,
},
["Esplosione di Moxie"] = {
265484,
},
["Button Trigger"] = {
265485,
340508,
},
["Kid Perimeter"] = {
265486,
},
["Despawn Kid Ping"] = {
265492,
},
["Ping Trigger Target"] = {
265494,
268863,
},
["[NOT USED] Summon Vorrik Guardian"] = {
265507,
},
["Vapori di Rabbia Caustici"] = {
265508,
},
["Divoramento Spazzatura"] = {
265509,
},
["Somministrazione Antiveleno"] = {
265510,
},
["Credit - Ceremony Observed"] = {
265513,
},
["Zandalar"] = {
265516,
265517,
},
["Presa dell'Abisso"] = {
265518,
265520,
265521,
},
["Forma di Raptor"] = {
265522,
271899,
283966,
285889,
},
["Evocazione: Totem del Risucchio dello Spirito"] = {
265523,
},
["Forma di Cornofurente"] = {
265527,
284018,
},
["Fauci del Sangue"] = {
265533,
},
["Bile Marcia"] = {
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
["Ping Summons (DNT)"] = {
265550,
284557,
1226332,
},
["Raffica di Vorrik"] = {
265551,
},
["Scatto Elettrico"] = {
265552,
265553,
265555,
},
["Summon Hatchling Questgiver [NOT USED]"] = {
265565,
},
["Presagio Oscuro"] = {
265568,
265625,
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
["Rivelazione del Passato"] = {
265576,
},
["Dardo di Bolle"] = {
265581,
440501,
440502,
},
["Sbarramento di Bolle"] = {
265582,
411407,
411596,
411597,
411604,
411610,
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
["Chelicero a Pinza"] = {
265583,
},
["Pelle da Camaleonte"] = {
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
["Target Painter"] = {
265593,
},
["Scenario Start FTB"] = {
265595,
342622,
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
["Richiamo Prole"] = {
265613,
265616,
},
["Carica Gelida"] = {
265614,
265615,
},
["Spazzata Scheggiata"] = {
265618,
325022,
329321,
342250,
344993,
358224,
},
["Pozza d'Annegamento"] = {
265621,
265634,
265681,
},
["Missili d'Acqua"] = {
265626,
},
["Summon Vorrik (DNT)"] = {
265628,
},
["Malattia del Mastino"] = {
265630,
},
["Victory1"] = {
265631,
},
["Trasformazione Cadavere"] = {
265635,
},
["Falciata Spezzaossa"] = {
265636,
265638,
},
["Victory2"] = {
265637,
},
["Maokka Chest Interac"] = {
265643,
},
["Kill Credit: Ask Pa'ku for Help"] = {
265645,
},
["Volontà del Corruttore"] = {
265646,
},
["Codifica Frase"] = {
265652,
265756,
},
["Prosciugamento Bersaglio"] = {
265653,
},
["Sussulto di Negazione"] = {
265654,
265667,
},
["Potenza di Krag'wa"] = {
265655,
265657,
},
["Evocazione: Spia"] = {
265659,
307330,
},
["Patto del Corruttore"] = {
265662,
},
["Poltiglia Infetta"] = {
265663,
265665,
},
["Ripulitore in Arrivo!"] = {
265671,
},
["Orb of Corruption Area Trigger"] = {
265672,
},
["Barra della Crescita"] = {
265674,
265746,
265762,
265768,
268244,
275583,
275593,
275605,
},
["[DNT] WQ: 50786 General Trigger 3"] = {
265676,
},
["Nebbia Nociva"] = {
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
["Energia d'Azerite"] = {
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
["Impatto Sangue di Marea"] = {
265717,
},
["7.3.5 Boost 110 - Artifact Quest Credit Per Spec [DNT]"] = {
265719,
265727,
265996,
282728,
},
["Nether Test"] = {
265728,
},
["Raffica di Granate"] = {
265729,
265730,
265733,
265734,
265744,
},
["Mod Scale 115%"] = {
265731,
},
["Cavalcatura di Vorrik"] = {
265732,
},
["Impulso di Corruzione"] = {
265736,
265738,
265740,
429028,
},
["Prosciugamento Essenza d'Anima"] = {
265741,
},
["Prosciugamento Essenza di Goliath"] = {
265743,
},
["[DNT] WQ: 50613 General Trigger 1"] = {
265747,
},
["Cannone Devastatore"] = {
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
["Globo Rivendicato"] = {
265755,
},
["Sputo d'Oro"] = {
265773,
290421,
1306736,
1312104,
},
["Goliath Drain Flavor"] = {
265777,
265778,
265779,
},
["Folata Serpentina"] = {
265781,
1296536,
1311987,
1311988,
},
["Presenza d'Azerite"] = {
265782,
288187,
},
["Apertura Gabbia Improvvisata"] = {
265784,
},
["Ping Crestfallen Villager"] = {
265785,
},
["Ping Nisha Guardian"] = {
265786,
},
["Alchimia di Zandalar"] = {
265787,
265788,
},
["Risveglio Creatura di Pietra"] = {
265790,
},
["Tempesta di Sabbia Blu"] = {
265794,
},
["Captured Villager Channeled Beam"] = {
265797,
},
["Forgiatura di Zandalar"] = {
265803,
265804,
},
["Incantamento di Zandalar"] = {
265805,
265806,
},
["Ingegneria di Zandalar"] = {
265807,
265808,
},
["Runografia di Zandalar"] = {
265809,
265810,
},
["Oreficeria di Zandalar"] = {
265811,
265812,
},
["Conciatura di Zandalar"] = {
265813,
265814,
},
["Sartoria di Zandalar"] = {
265815,
265816,
},
["Cucina di Zandalar"] = {
265817,
265818,
},
["Erbalismo delle Terre Esterne"] = {
265822,
},
["Erbalismo di Nordania"] = {
265824,
},
["Erbalismo di Cataclysm"] = {
265826,
},
["Erbalismo di Pandaria"] = {
265828,
},
["Erbalismo di Zandalar"] = {
265836,
267458,
},
["Estrazione delle Terre Esterne"] = {
265840,
},
["Estrazione di Nordania"] = {
265842,
},
["Estrazione di Cataclysm"] = {
265844,
},
["Estrazione di Pandaria"] = {
265846,
},
["Estrazione di Zandalar"] = {
265854,
267482,
},
["Scuoiatura delle Terre Esterne"] = {
265858,
},
["Scuoiatura di Nordania"] = {
265860,
},
["Scuoiatura di Cataclysm"] = {
265862,
},
["Scuoiatura di Pandaria"] = {
265864,
},
["Scuoiatura di Zandalar"] = {
265872,
267486,
},
["Generic - Spawn Alpha (10%)"] = {
265873,
},
["Potenziamento Capitano"] = {
265874,
},
["Trasformazione Spia"] = {
265875,
},
["Impostazione Mortaio"] = {
265884,
},
["Assalto della Torcia"] = {
265889,
},
["Zeth'jir Cannon Aura"] = {
265890,
},
["Squartato a Morte"] = {
265891,
},
["Korthek Finale Scene (DNT)"] = {
265894,
},
["Blood Stain Credit"] = {
265897,
},
["Legatura"] = {
265901,
265994,
267300,
267302,
268629,
268643,
268645,
1290665,
},
["Teleport for Korthek Scene (DNT)"] = {
265902,
},
["Salita a Bordo"] = {
265904,
269221,
273850,
277194,
278047,
283196,
286328,
289785,
},
["Emote to Player: Stand var 1"] = {
265907,
},
["Rilascio Carica"] = {
265911,
1293475,
},
["Accumulo Carica"] = {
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
["Richiamo del Guadagno"] = {
265923,
},
["Stendardo dei Vulpera"] = {
265929,
},
["Lanterna Incappucciata"] = {
265934,
},
["Creazione Aeroscafo Xiwyllag"] = {
265935,
},
["Offerta di Pesce"] = {
265936,
},
["Telaio Rinforzato di Monelite"] = {
265937,
},
["9.0 Blacksmithing - Crafted Reagent 05"] = {
265938,
},
["9.0 Blacksmithing - Crafted Reagent 06"] = {
265939,
},
["Gelo Paralizzante"] = {
265942,
1316448,
1328989,
1332196,
},
["Credit - Flowers Placed"] = {
265944,
},
["Bende Rituali"] = {
265946,
},
["Denticolata"] = {
265948,
},
["Denti Seghettati di Gigantosauro"] = {
265950,
},
["Credit - Speak to Lord Waycrest"] = {
265951,
},
["Tocco d'Oro"] = {
265953,
265954,
},
["Ping Roarke on Quest Accept"] = {
265955,
},
["All'Aperto"] = {
265960,
},
["Livello d'Energia"] = {
265970,
265971,
265972,
366484,
},
["Induzione"] = {
265974,
265975,
1290531,
1291817,
1309525,
},
["Spira Fulminante"] = {
265977,
265979,
265986,
265988,
265990,
274006,
1290367,
1290370,
1290378,
1290405,
1290442,
1291597,
1291598,
1291618,
1309413,
1309426,
1309488,
1309491,
},
["Galvanizzazione"] = {
265987,
1284525,
1284526,
1284527,
1284528,
1284529,
1284530,
1284532,
1284533,
1287199,
1287201,
1290862,
},
["Nucleo d'Energia"] = {
265989,
313104,
313106,
313107,
},
["Lustro"] = {
265991,
},
["Apparizione Camole"] = {
265997,
266003,
278437,
278438,
},
["Tuono Rubato"] = {
266000,
},
["Spruzzo di Sudiciume"] = {
266004,
266006,
},
["Fontana"] = {
266017,
428001,
},
["Tocco del Vudù"] = {
266018,
280926,
},
["Scintilla Caotica"] = {
266022,
325427,
326386,
},
["Odore Disgustoso"] = {
266033,
411473,
},
["Hanging Corpse Visual"] = {
266038,
},
["Eruzione delle Fognature"] = {
266039,
266043,
266044,
},
["Ululato Motivante"] = {
266047,
},
["Hanging Corpse Rope Visual"] = {
266051,
},
["Grido della Tartaruga"] = {
266052,
},
["Decaying Corpse Visual"] = {
266057,
266084,
},
["Inseguitore delle Tombe"] = {
266058,
},
["Charged Bolt Protection Aura"] = {
266060,
},
["Piccola Respinta"] = {
266061,
352831,
},
["Immagine Ombrosa"] = {
266073,
},
["Piazzamento Pesce"] = {
266075,
},
["Evocazione: Pezzo di Metallo"] = {
266078,
},
["Credit - Lady Waycrest Found"] = {
266085,
},
["Possesso Teschio"] = {
266088,
},
["Spawn Corpse Worms"] = {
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
["Tell Attackers to Disperse"] = {
266096,
},
["Destroy Smoking Payload"] = {
266098,
},
["Ping Barricade Guard"] = {
266100,
},
["Sonno nell'Amaca"] = {
266101,
},
["Taxi to the Golden Throne"] = {
266110,
},
["Raccolta Arma"] = {
266111,
340468,
},
["Bolle di Sapone"] = {
266112,
},
["Whispering Horror Spawn Cosmetics"] = {
266113,
},
["Sputo di Pietra"] = {
266114,
266965,
},
["Torcia Molto Calda"] = {
266117,
},
["Barriera del Vortice"] = {
266119,
266290,
266292,
},
["Sussurri Distraenti"] = {
266127,
},
["Rigurgito d'Ombre"] = {
266130,
},
["Credit - Assassin Boss Killed"] = {
266131,
},
["Cura Uovo"] = {
266133,
},
["Cosmetic - Goblin with a Flamethrower"] = {
266140,
},
["Salmo di Guerra"] = {
266143,
},
["Rope Channel (current target, Chest caster, base target)"] = {
266148,
},
["Azerite Test Missile Bar"] = {
266149,
},
["Raggio Infestato"] = {
266150,
},
["Potere Irto"] = {
266163,
279634,
281853,
282474,
284517,
284518,
},
["Ripulitura Neve"] = {
266169,
},
["Clone Player Appearance"] = {
266179,
},
["Essenza del Terrore"] = {
266181,
266184,
272829,
},
["Missili del Fuoco Incrociato"] = {
266182,
266186,
284269,
284270,
},
["Fuoco Alchemico"] = {
266188,
266198,
266211,
},
["Crossfire Missiles Protection Aura"] = {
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
["Frenesia Malevola"] = {
266209,
},
["Evocazione: Pterrordattilo Giovane"] = {
266212,
276078,
},
["Provide Alchemical Fire"] = {
266214,
266217,
266219,
},
["Rimozione Totale"] = {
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
339479,
407827,
},
["Ping Juvie"] = {
266221,
},
["Positive Ping"] = {
266222,
267086,
},
["Avatar di Sethraliss"] = {
266223,
1301347,
1302942,
},
["Teletrasporto: Nido"] = {
266224,
267094,
},
["Fulmine Oscurato"] = {
266225,
270464,
},
["Circolo dei Duellanti"] = {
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
["Raptor Zombificato di Zany"] = {
266229,
},
["Ascia da Taglio"] = {
266231,
},
["Manrovescio Debilitante"] = {
266237,
266240,
266241,
},
["Profanazione Tombe"] = {
266244,
266247,
266250,
266251,
},
["Completion Ping"] = {
266246,
266254,
267173,
272583,
},
["Segnalatore Dimenticato"] = {
266249,
},
["Evocazione: Schiavista Sfiorato dalla Morte"] = {
266258,
266260,
266264,
266266,
},
["Problemi di Fiducia"] = {
266259,
},
["Aria Viziata"] = {
266261,
},
["Negative Area Trigger Visual"] = {
266262,
},
["Drust King Portal Visual"] = {
266263,
},
["Abbraccio Malvagio"] = {
266265,
},
["Ping Pterro"] = {
266268,
266270,
267088,
267091,
},
["Farming Stimulator Cleanup"] = {
266271,
},
["Friendly Unit Monitor"] = {
266282,
},
["Carica di Ragnatela"] = {
266287,
266289,
266293,
},
["Fine del Guardiano"] = {
266294,
},
["Cosmetic - Goblin Supply Pile"] = {
266295,
},
["Back to Start"] = {
266296,
266297,
267113,
267114,
},
["Saurid Surprise Abandon"] = {
266303,
},
["Tell Cleardawn and Webb to Move to Ashton"] = {
266305,
},
["Warn Players of Alchemical Fire"] = {
266307,
},
["Lanciafiamme Brevettato degli Acqualorda"] = {
266310,
266313,
},
["Anima Esaurita"] = {
266316,
},
["Campo Arcuato"] = {
266318,
},
["Sfiorato dalla Morte"] = {
266453,
},
["Lancio Fiamme"] = {
266455,
},
["Acquire Alchemist Phase Exclusion Aura"] = {
266456,
},
["Assalto Sfiorato dalla Morte"] = {
266457,
},
["Acquire Alchemist Phase Exclusion Aura Cancel"] = {
266458,
},
["Assorbimento Azerite"] = {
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
313657,
},
["Ping Sezahjin"] = {
266462,
},
["Urto di Cannone"] = {
266464,
},
["Evocazione: Crescita Ossea"] = {
266468,
},
["Lenti della Morte"] = {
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
["Evocazione: Sciame"] = {
266476,
266477,
},
["Evocazione: Abilità dello Sciame"] = {
266481,
},
["Furto Cappello da Chef"] = {
266484,
},
["Infusione: Battaglia"] = {
266486,
},
["Infusione: Intelletto"] = {
266488,
},
["Infusione: Fermezza"] = {
266490,
},
["Essenza della Tempesta"] = {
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
["Infusione: Saggezza"] = {
266496,
},
["Frammento d'Anima Potenziato"] = {
266504,
},
["Artiglio Squarciante"] = {
266505,
289848,
374865,
396476,
1258136,
},
["Azzeramento Frammento d'Anima"] = {
266507,
},
["Consumo Carica"] = {
266512,
},
["Assalto Coordinato"] = {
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
["Evocazione: Destriero dei Marefiero"] = {
266914,
},
["Saurid Surprise Wrap Up"] = {
266915,
266916,
},
["Cavalcatura Semiadulta"] = {
266922,
},
["Galvanizzato"] = {
266923,
},
["Albatros Alalimosa"] = {
266925,
},
["Sovraccarico Elettroshock"] = {
266927,
},
["Cannot Mark Benjin"] = {
266928,
},
["Totem Tell Player To Create Area Trigger"] = {
266930,
},
["Accidenti!"] = {
266931,
},
["Globuli d'Azerite"] = {
266936,
279955,
279956,
279958,
},
["Irruzione"] = {
266939,
266941,
266951,
267494,
},
["Fulmine Rubato"] = {
266945,
},
["Affondo Malvagio"] = {
266946,
266947,
334939,
334942,
334945,
334953,
388644,
389054,
389055,
},
["Vessillo dei Dentineri"] = {
266950,
},
["Vessillo dei Ratti di Sentina"] = {
266952,
},
["Trasporto Criminale"] = {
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
["Fiala del Richiamo Olfattivo"] = {
266966,
267232,
},
["Infuso dalla Tempesta"] = {
266980,
278583,
},
["Evocazione: Gore"] = {
266983,
},
["Tiro Corda"] = {
266984,
421505,
421507,
421514,
421517,
421518,
421537,
421538,
},
["Statua Rovesciata"] = {
266987,
266997,
},
["Raggio della Statua"] = {
266990,
},
["Reverse Cast Statue Beam"] = {
266991,
},
["Brawl Intro Conversation"] = {
266995,
281338,
},
["Pugno Detonante"] = {
267000,
267001,
},
["Lama della Fenditura"] = {
267005,
},
["Cosmetic - SitGround and Cry Breakable"] = {
267006,
},
["Cry (Upper Body) Breakable Effect"] = {
267007,
},
["Rallentamento Cavallo"] = {
267011,
},
["Raggio dell'Impatto"] = {
267012,
},
["Consumo Ombre"] = {
267015,
},
["Feign Death With Reverse Death AnimKit After"] = {
267016,
},
["Event - Treadward Appears"] = {
267017,
268000,
},
["Rovi Ingarbugliati"] = {
267024,
267039,
},
["Trappola per Animali"] = {
267025,
267042,
},
["Fiore Gigante"] = {
267026,
267043,
},
["Seme Luminoso"] = {
267029,
267040,
},
["Cassa Pesante"] = {
267030,
267041,
286791,
},
["Sbudellato"] = {
267032,
},
["Sussurri di Potere"] = {
267034,
267037,
},
["Sputo Sabbioso"] = {
267035,
275183,
},
["Porta Colpita"] = {
267036,
267073,
267074,
267075,
267076,
267078,
267679,
267681,
},
["Evocazione: Semiadulto"] = {
267046,
},
["Scheggia della Fenditura"] = {
267052,
},
["Fiere Ombrose"] = {
267054,
270565,
},
["Failure: Aura Removal Delay"] = {
267062,
},
["Failure: Aura Cancellation"] = {
267063,
},
["Evocazione: Genia del Vuoto"] = {
267065,
},
["Apertura Fenditura Instabile"] = {
267067,
},
["Heart of Azeroth Scene (DNT)"] = {
267070,
268798,
},
["Morbo di G'huun"] = {
267080,
267103,
274723,
274725,
},
["Mazzo delle Maree"] = {
267081,
276135,
},
["Spostamento nell'Arena"] = {
267082,
},
["Mazzo delle Burrasche"] = {
267083,
276123,
},
["Minigame Failure Visual"] = {
267084,
},
["Mazzo degli Abissi"] = {
267085,
276176,
},
["Mazzo delle Barricate"] = {
267087,
276202,
},
["Ping Sub"] = {
267093,
},
["Ping Vulpera Boss Fight Allies - End Fight"] = {
267106,
},
["Potenza Ripristinata"] = {
267107,
},
["Create Garrison: Zandalar"] = {
267109,
},
["Combustione Totale"] = {
267115,
},
["Impronte"] = {
267119,
},
["Più Vicino"] = {
267128,
},
["Hold Hammer"] = {
267132,
},
["Calcio alla Bottiglia"] = {
267135,
},
["Evocazione: Tecnostruzzo"] = {
267136,
},
["Summon Ptero Vehicle"] = {
267142,
},
["Summon Raal and Ata"] = {
267143,
},
["Raal Aura"] = {
267147,
267148,
267149,
},
["Disertore Trovato"] = {
267150,
},
["Ispirazione Oscura"] = {
267157,
274264,
},
["Fauce Malvagia"] = {
267170,
270569,
},
["Forza Demoniaca"] = {
267171,
},
["Shark Dead"] = {
267174,
},
["NON USATO"] = {
267175,
},
["Piccolo Elementale in Vaso"] = {
267177,
},
["Piazzamento Incenso"] = {
267184,
355202,
400696,
},
["Missile dello Spruzzo di Monete"] = {
267185,
},
["Ira della Tigre"] = {
267188,
267254,
},
["Anub'ar Caster Summon Cosmetic Beam"] = {
267191,
},
["Spawn Nerubian Caster"] = {
267192,
278194,
278196,
},
["Esplosione Barile Rosso"] = {
267193,
272708,
},
["Benda di Lino Spruzzato di Mare"] = {
267201,
},
["Benda del Mare Profondo"] = {
267202,
},
["Scatenamento Fulmini"] = {
267205,
},
["Bombe di Straziabile"] = {
267211,
267212,
267213,
282248,
},
["Anime Sacrificate"] = {
267214,
272591,
},
["Consunzione Demoniaca"] = {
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
["Talismano Calmante"] = {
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
["Raccolta Pergamena"] = {
267240,
403400,
403407,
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
["Bombardamento Nave Volante"] = {
267250,
267289,
267378,
},
["Lancio Azerite"] = {
267252,
},
["Muro di Terra"] = {
267256,
},
["Possesso Saccheggio"] = {
267263,
},
["Rilascio Saccheggio"] = {
267265,
},
["Kua'fon"] = {
267270,
301841,
},
["Sussurro di Jani"] = {
267272,
},
["Metalupo dei Mag'har"] = {
267274,
},
["Cart Obstacle"] = {
267281,
},
["Obstacle Hit"] = {
267286,
},
["Teletrasporto: Inizio"] = {
267294,
342669,
},
["Evocazione: Cane Fantasma"] = {
267296,
},
["FTB"] = {
267297,
},
["Ritorno della Flotta"] = {
267298,
},
["Plank Obstacle"] = {
267307,
},
["Eruzione Abissale"] = {
267310,
267311,
},
["Vigore del Vuoto"] = {
267312,
413106,
1241715,
},
["Maestria: Giudizio del Gran Signore"] = {
267316,
},
["Nazmir Template Fix"] = {
267317,
267673,
},
["Chiatta di Kul Tiras"] = {
267320,
},
["Wood Pile Obstacle"] = {
267323,
},
["Dado Truccato: Maestria"] = {
267325,
267326,
},
["Dado Truccato: Celerità"] = {
267327,
267329,
},
["Dado Truccato: Probabilità di Critico"] = {
267330,
267331,
},
["Dado Svelto di Sweete"] = {
267337,
274835,
},
["Rimozione Pergamena della Combustione"] = {
267338,
},
["Tiro di Priscilla"] = {
267339,
},
["Baluardo di Vorrik"] = {
267347,
},
["Ira di Vorrik"] = {
267349,
},
["Birra dei Ratti di Sentina"] = {
267351,
281357,
},
["Keg Obstacle"] = {
267355,
},
["Festaioli dei Ratti di Sentina"] = {
267358,
},
["Presa della Città Sommersa"] = {
267360,
267425,
267442,
267444,
267542,
274556,
278209,
},
["Ricarica di Vorrik"] = {
267361,
},
["Comunione Velata"] = {
267362,
},
["[NOT USED] Lightning Orb Collector"] = {
267366,
},
["Silenzio dei Loa"] = {
267369,
},
["Abbraccio della Foresta"] = {
267374,
},
["Miele Appiccicoso"] = {
267375,
267379,
267399,
438980,
438997,
439003,
439005,
},
["Pietra del Ritorno di Zuldazar"] = {
267381,
},
["Immagine di Ser Sacraonda"] = {
267384,
},
["Interact (Summon Korthek's Krolusk)"] = {
267386,
},
["Hold Beggar Mug"] = {
267387,
},
["Witch Doctor Summon Visual"] = {
267388,
},
["Ora di Combattere!"] = {
267389,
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
["Ghiandola Velenifera Nociva"] = {
267402,
},
["AOE Knockback + Eject All Passengers"] = {
267403,
},
["In Sella!"] = {
267404,
340399,
442689,
442693,
442699,
442703,
442705,
442706,
464298,
464301,
468391,
1245649,
},
["AOE Knockback"] = {
267411,
279950,
316883,
},
["Cosmetic Missile Transform"] = {
267413,
267669,
},
["Kill Credit to Tap List"] = {
267416,
},
["Carriola di Cavoli"] = {
267417,
281626,
},
["Kill Credit AOE"] = {
267420,
},
["Summon Jangalar's Projection Ben'jin"] = {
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
268034,
268057,
268058,
268060,
268083,
},
["Brutosaur Channelling"] = {
267431,
},
["Attivazione Unità Meccanica"] = {
267433,
1213893,
},
["Send Witches on their way"] = {
267436,
},
["Boss 2 Assist"] = {
267437,
},
["Summon Jangalar's Projection Maka'fon"] = {
267440,
269497,
},
["Ascia Seghettata"] = {
267441,
407120,
456653,
},
["Guida Unità Meccanica"] = {
267443,
},
["Waycrest Manor - Horde Intro RP"] = {
267446,
},
["Ride Battle Krolusk - Player (Reverse Cast)"] = {
267451,
},
["Krolusk da Battaglia"] = {
267456,
272731,
},
["Waycrest Manor - Alliance Intro RP Part 01"] = {
267460,
},
["Luce del Protettore"] = {
267461,
},
["Eruzione Decadente"] = {
267462,
},
["Elettrizzato a Morte"] = {
267463,
},
["Waycrest Manor - Alliance Intro RP Part 02"] = {
267469,
},
["Scintille Smosse"] = {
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
["X Segna il Posto"] = {
267481,
333403,
},
["Riflesso Gelido"] = {
267487,
267488,
},
["Rilevamento di Zandalar"] = {
267490,
},
["Berserker Assist Teleport"] = {
267491,
273051,
},
["Detonazione di Idromele"] = {
267492,
267507,
},
["Direzionamento"] = {
267497,
324798,
324800,
},
["Artigianato di Zandalar"] = {
267498,
},
["Cancel Elemental Aura"] = {
267502,
},
["Consegna Arma"] = {
267503,
267577,
267594,
326069,
329920,
1270962,
1270963,
1270964,
1270965,
},
["Millefauci"] = {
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
["Witchdoctor Assist Teleport"] = {
267519,
273050,
},
["Waycrest Manor - Third Boss Defeated (Both)"] = {
267520,
},
["Eruzione Tagliente"] = {
267522,
267523,
},
["Città Sommersa"] = {
267524,
267525,
},
["Cosmetic - WABound01 (With Shackles) Breakable"] = {
267527,
462839,
},
["Applicazione Carica"] = {
267529,
},
["Benedizione della Natura"] = {
267530,
343043,
343047,
343048,
},
["Gorgo di Lame"] = {
267531,
267533,
272374,
272377,
272397,
},
["Artigli di Miele"] = {
267532,
},
["Stupefatto"] = {
267534,
},
["Korthek's Lightning Aura"] = {
267536,
},
["Controllo Progresso"] = {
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
["Pony"] = {
267546,
},
["Fondi Insufficienti"] = {
267547,
},
["Risveglio del Leviatano"] = {
267548,
},
["Sciame di Calabroni"] = {
267550,
},
["Presenza Divina Disturbante"] = {
267552,
268275,
},
["Frenesia del Polline"] = {
267553,
},
["Segatronchi"] = {
267562,
},
["Accampamento Medico"] = {
267563,
},
["Mago Gnomo"] = {
267564,
},
["Palle di Cannone"] = {
267565,
},
["Shredder Credit"] = {
267566,
},
["Waycrest Manor - Waycrests Defeated (Horde)"] = {
267595,
267609,
},
["Waycrest Manor - Waycrests Defeated (Alliance)"] = {
267597,
},
["Potenziamento Ramo"] = {
267614,
},
["Melma Rovistante"] = {
267616,
},
["Risucchio Fluidi"] = {
267618,
334748,
334749,
338690,
},
["Teletrasporto: Silitus"] = {
267619,
269799,
270193,
297010,
297269,
297270,
301590,
301591,
305296,
316727,
321713,
321714,
453374,
460271,
},
["Vendetta Divina"] = {
267620,
267621,
267975,
},
["AI Cast - Destroy Suppression Gate"] = {
267623,
},
["Distruzione Cancello della Soppressione"] = {
267624,
},
["Surging Darkness Energy Bar"] = {
267625,
267629,
},
["Marchio della Cenere"] = {
267627,
},
["Waycrest Manor - Gorak Tul Approach"] = {
267628,
},
["Missioni Mondiali di Magni"] = {
267630,
},
["Kill Credit: Iron"] = {
267632,
275921,
},
["Guscio Salmastro"] = {
267634,
},
["Nazmir Intro Done"] = {
267635,
},
["Rituale della Tempesta"] = {
267636,
267640,
267644,
271037,
},
["Shadowy Portal - Visual"] = {
267638,
},
["Rogo di Corruzione"] = {
267639,
1311956,
},
["Evocazione: Faglia Ombrosa"] = {
267641,
},
["Missili dell'Organo"] = {
267643,
267646,
},
["Scheggia Ombrosa"] = {
267645,
},
["Knollden Joins the Fight"] = {
267651,
267652,
},
["Grix Working At Forge"] = {
267653,
},
["Morte del Fungomante"] = {
267654,
},
["Contagio Impuro"] = {
267657,
267659,
267660,
},
["Grix Working At Anvil"] = {
267658,
},
["Richiamo Peone"] = {
267661,
474284,
},
["Depositi di Ferro"] = {
267662,
},
["Portale: Zuldazar"] = {
267663,
268778,
290662,
290669,
299895,
429298,
464560,
1230162,
1230163,
},
["Velocità Vitale"] = {
267665,
},
["Carica di Knollden"] = {
267668,
267670,
},
["Venti di Guerra"] = {
267671,
269214,
270675,
},
["Artigli di Spine"] = {
267676,
},
["Nebbie Accecanti"] = {
267682,
},
["Vene d'Azerite"] = {
267683,
270673,
270674,
283311,
},
["Chase End Conversation"] = {
267689,
},
["Gigantesco Disastro"] = {
267690,
},
["Priscilla Talking Head 1"] = {
267691,
},
["Priscilla Talking Head 2"] = {
267692,
},
["Priscilla Talking Head 3"] = {
267693,
},
["Waycrest Manor - Lady Waycrest Approach Conversation"] = {
267694,
},
["Trasporto Palle di Cannone"] = {
267695,
273601,
275815,
},
["Waycrest Manor - Gorak Tul Defeated"] = {
267696,
},
["Sguardo di G'huun"] = {
267700,
275160,
},
["Guinzaglio della Protezione"] = {
267701,
},
["Tumulazione"] = {
267702,
267707,
271555,
271556,
271569,
},
["Clonk Credit"] = {
267703,
},
["Fixi Credit"] = {
267704,
},
["Kane Credit"] = {
267705,
},
["Klause Credit"] = {
267706,
},
["Apertura Sarcofago"] = {
267758,
271290,
},
["Avviso Protezione a Distanza"] = {
267760,
},
["Ascia del Terrore"] = {
267762,
},
["Scarica Miserabile"] = {
267763,
},
["Teach Taxi Node: Ferry - Eastpoint Station"] = {
267765,
},
["Brackish Void Base Cosmetic"] = {
267766,
},
["Rituale di Mummificazione"] = {
267770,
267834,
},
["Scorte di Ferro"] = {
267773,
282551,
},
["Shadow Nova Add Timer"] = {
267776,
267777,
},
["Missile Arcano della Celerità"] = {
267780,
},
["Irto d'Essenza"] = {
267784,
281186,
},
["Colpo del Terrore"] = {
267786,
},
["Assalto Sanitizzante"] = {
267787,
},
["Corruzione d'Azerite"] = {
267788,
267921,
268351,
271960,
272044,
272174,
275981,
276067,
},
["Barca a Remi di Kul Tiras"] = {
267794,
270468,
271202,
277551,
},
["Tiro Bruciante"] = {
267796,
},
["Avviso Autodistruzione"] = {
267804,
},
["Griglia di Difesa"] = {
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
["Ospite di Sangue"] = {
267813,
268099,
268103,
},
["1st Room Occupant"] = {
267814,
},
["Proposito Oscuro"] = {
267815,
267816,
268074,
269507,
},
["2nd Room Occupant"] = {
267817,
},
["Combustione Tagliente"] = {
267818,
},
["3rd Room Occupant"] = {
267819,
},
["Canto di Nahjeen"] = {
267822,
},
["Ferita d'Azerite"] = {
267823,
285629,
},
["Cicatrice d'Anima"] = {
267824,
},
["Cosmetic - WAHang01 (With Shackles) Breakable"] = {
267827,
},
["Bottiglia di Zauljin"] = {
267828,
},
["Impostazione Mappa Chiave del Potere: Boschetto Cuortetro"] = {
267835,
1237297,
},
["Respinta nella Caverna"] = {
267837,
},
["Marchia Come Cattivo"] = {
267843,
1316988,
},
["Impostazione Mappa Chiave del Potere: Forte Corvonero"] = {
267846,
},
["Impostazione Mappa Chiave del Potere: Cattedrale della Notte Eterna"] = {
267847,
},
["Impostazione Mappa Chiave del Potere: Corte delle Stelle"] = {
267848,
},
["Impostazione Mappa Chiave del Potere: Occhio di Azshara"] = {
267849,
},
["Impostazione Mappa Chiave del Potere: Sale del Valore"] = {
267850,
},
["Impostazione Mappa Chiave del Potere: Fauci delle Anime"] = {
267851,
},
["Impostazione Mappa Chiave del Potere: Karazhan Inferiore"] = {
267852,
},
["Impostazione Mappa Chiave del Potere: Karazhan Superiore"] = {
267853,
},
["Impostazione Mappa Chiave del Potere: Seggio del Triumvirato"] = {
267854,
},
["Impostazione Mappa Chiave del Potere: Arcavia"] = {
267855,
},
["Impostazione Mappa Chiave del Potere: Segrete delle Custodi"] = {
267856,
},
["Impostazione Livello Chiave del Potere: 15"] = {
267857,
},
["Impostazione Livello Chiave del Potere: 16"] = {
267858,
},
["Impostazione Livello Chiave del Potere: 17"] = {
267860,
},
["Impostazione Livello Chiave del Potere: 18"] = {
267861,
},
["Impostazione Livello Chiave del Potere: 19"] = {
267862,
},
["Impostazione Livello Chiave del Potere: 20"] = {
267863,
},
["Impostazione Livello Chiave del Potere: 21"] = {
267864,
},
["Impostazione Livello Chiave del Potere: 22"] = {
267865,
},
["Impostazione Livello Chiave del Potere: 23"] = {
267866,
},
["Impostazione Livello Chiave del Potere: 24"] = {
267867,
},
["Impostazione Livello Chiave del Potere: 25"] = {
267868,
},
["Impostazione Livello Chiave del Potere: 26"] = {
267869,
},
["Impostazione Livello Chiave del Potere: 27"] = {
267870,
},
["Impostazione Livello Chiave del Potere: 28"] = {
267871,
},
["Impostazione Livello Chiave del Potere: 29"] = {
267872,
},
["Impostazione Livello Chiave del Potere: 30"] = {
267873,
},
["Elmetto Recuperato"] = {
267876,
},
["Portale: Boralus"] = {
267877,
268969,
281400,
288621,
299651,
},
["Sulla Strada"] = {
267879,
},
["Periglio"] = {
267880,
269085,
270677,
},
["Cura Concentrata"] = {
267882,
272258,
272260,
},
["Brivido Corroborante"] = {
267884,
272275,
272276,
272428,
272436,
},
["Recupero Effimero"] = {
267886,
272570,
272572,
289362,
},
["Guardia della Rapidità"] = {
267888,
267890,
267891,
267902,
},
["Portenti Benedetti"] = {
267889,
271818,
271843,
280052,
},
["Crescita Sinergica"] = {
267892,
272089,
272090,
272091,
272092,
272093,
272094,
272095,
},
["Fendente Intralciante"] = {
267899,
},
["Dynamite Trigger"] = {
267900,
},
["Benedizione dei Corazzati"] = {
267901,
},
["Guardia di Rinforzo"] = {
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
["Cuore di Azeroth"] = {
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
["Risucchiamento Sputainchiostro"] = {
267917,
267918,
},
["Riposo Eterno"] = {
267924,
},
["Pergamena di Gusciomolle"] = {
267925,
},
["Alpha Flagging Area Trigger Script"] = {
267927,
},
["Bastone"] = {
267928,
},
["Guardie Difensive"] = {
267931,
},
["Ferry Departure"] = {
267932,
},
["Cosmetic Lord Waycrest Knockdown"] = {
267937,
},
["Urok Dreadtick Burst (DNT)"] = {
267940,
},
["Contaminato"] = {
267944,
274148,
291579,
296544,
311260,
312497,
312499,
312500,
412074,
412075,
},
["Riavvio Difese"] = {
267957,
},
["Prossimo Tunnel del Vento: Est"] = {
267967,
},
["Prossimo Tunnel del Vento: Ovest"] = {
267968,
},
["Essenza Intrecciata"] = {
267979,
},
["Aura Protettiva"] = {
267981,
},
["Sguardo Vigile"] = {
267982,
353108,
353270,
353441,
1254622,
},
["Evocazione: Principe Malchezaar"] = {
267986,
},
["Evocazione: Satiro Illidari"] = {
267987,
},
["Evocazione: Segugio Infernale Malvagio"] = {
267988,
},
["Evocazione: Occhio di Gul'dan"] = {
267989,
1264006,
},
["Evocazione: Terrore del Vuoto"] = {
267991,
},
["Evocazione: Straziabile"] = {
267992,
},
["Evocazione: Segugio Oscuro"] = {
267996,
},
["Nether Portal Dissolve"] = {
268002,
272443,
},
["Scalata Muro"] = {
268003,
},
["Ammaliamento del Serpente"] = {
268008,
},
["Elettrizzato"] = {
268021,
396553,
396556,
413567,
},
["Iron Stores - Can Collect"] = {
268026,
282550,
},
["Rapide Curative"] = {
268030,
},
["Abandon Krag'wa the Terrible."] = {
268032,
},
["Baccelli di Spore Persistenti"] = {
268035,
268062,
268068,
278708,
},
["Aggiunta Modificatore Chiave del Potere: Tirannia"] = {
268036,
},
["Aggiunta Modificatore Chiave del Potere: Potenziamento"] = {
268037,
},
["Aggiunta Modificatore Chiave del Potere: Sciame"] = {
268038,
},
["Aggiunta Modificatore Chiave del Potere: Eruzione"] = {
268039,
},
["Aggiunta Modificatore Chiave del Potere: Vivacità"] = {
268040,
},
["Aggiunta Modificatore Chiave del Potere: Rabbia"] = {
268041,
},
["Aggiunta Modificatore Chiave del Potere: Necrosi"] = {
268042,
},
["Anime Ardenti"] = {
268045,
268047,
},
["Aggiunta Modificatore Chiave del Potere: Rinforzo"] = {
268049,
},
["Ancora Vincolante"] = {
268050,
268059,
},
["Aggiunta Modificatore Chiave del Potere: Atrocità"] = {
268051,
},
["Aggiunta Modificatore Chiave del Potere: Rosso Sangue"] = {
268052,
},
["Aggiunta Modificatore Chiave del Potere: Sisma"] = {
268053,
},
["Aggiunta Modificatore Chiave del Potere: Detonazione"] = {
268055,
},
["Aggiunta Modificatore Chiave del Potere: Esplosione"] = {
268056,
},
["Teletrasporto: Nazmir"] = {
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
["Mantenimento Spirito"] = {
268069,
},
["Tell Cesi to Move into Cove"] = {
268073,
},
["Aura dell'Apatia"] = {
268077,
268080,
},
["Epurazione Purificante"] = {
268089,
268095,
269051,
269057,
279200,
},
["Error - Too Much Iron"] = {
268096,
},
["Error - No Iron to Collect"] = {
268101,
},
["X-P100D"] = {
268128,
268282,
},
["Rinfrescatore di Kaja'Cola"] = {
268129,
268130,
},
["Ridotto"] = {
268131,
290556,
351605,
},
["Forza Calante"] = {
268140,
268144,
},
["Carry Treasure Chest (Zandalari, Iron)"] = {
268158,
},
["Corda del Cannone"] = {
268167,
},
["Rituale del Tormento"] = {
268170,
268171,
268672,
268673,
},
["Carry Gold Nugget (Large)"] = {
268172,
},
["Tentacoli della Corruzione"] = {
268174,
},
["Razziatore del Vuoto"] = {
268175,
},
["Colpo di Vento"] = {
268177,
},
["Carry Statue (Mogu Golden)"] = {
268179,
},
["Guardia della Rapidità Inferiore"] = {
268183,
268184,
},
["Spruzzatore Ghiacciato"] = {
268185,
280604,
1214776,
},
["Cirripede Salmastro"] = {
268191,
},
["Rituale del Vento"] = {
268195,
274440,
297981,
298006,
},
["Cascata di Brina"] = {
268197,
},
["Corruzione Rampicante"] = {
268198,
},
["Schiusa Uova Verdi"] = {
268199,
},
["Schiusa Uova Marroni"] = {
268200,
},
["Lettura Pergamene"] = {
268205,
},
["Portale Tetro"] = {
268208,
},
["Guardia di Rinforzo Inferiore"] = {
268211,
268212,
},
["General Trigger 'A\" (Self and Summons - 50 Yds)"] = {
268213,
},
["Incisione Carne"] = {
268214,
303162,
334488,
},
["Catena di Rocce"] = {
268215,
},
["Scavo nella Sabbia"] = {
268225,
},
["Carry Treasure Chest (Zandalari, Gold)"] = {
268227,
},
["Spazzata Cremisi"] = {
268230,
},
["Registrazione Posizione"] = {
268232,
},
["Folgore Elettrizzante"] = {
268233,
},
["Esplosione di Bile"] = {
268234,
},
["Pipistrello Messaggero dei Nazmani"] = {
268235,
268410,
},
["Tempesta Spezzanavi"] = {
268236,
268239,
268242,
},
["Primo Ufficiale Jamboya"] = {
268241,
},
["Raggio Difensivo di Uldir"] = {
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
["Esterno Arena"] = {
268247,
268269,
},
["Summon Stalker that Pings Summoner"] = {
268249,
},
["Phase 1"] = {
268250,
},
["Phase 2"] = {
268251,
},
["Evocazione: Prole di G'huun"] = {
268262,
268266,
268268,
271813,
},
["Grossa Ferita d'Azerite"] = {
268267,
},
["Accordo Devastante"] = {
268271,
268278,
},
["Wracking Bolt Ping"] = {
268272,
},
["Assalto del Profondo"] = {
268273,
268276,
268279,
},
["Lancio Cibo Marcio"] = {
268274,
},
["Forza della Purezza"] = {
268286,
},
["Recupero Piastrine Militari"] = {
268295,
271936,
},
["Morso del Quartiermastro"] = {
268297,
},
["Sciò!"] = {
268303,
407808,
445247,
1262849,
},
["Cadenza Discordante"] = {
268306,
268307,
268308,
},
["Oscurità Interminabile"] = {
268309,
1241188,
},
["Dono dell'Invocabrezza"] = {
268311,
268314,
281651,
},
["Alterazione Mutevole"] = {
268312,
274305,
},
["Voracità del Raptor"] = {
268313,
},
["Scarica di Miele"] = {
268316,
},
["Squarcio Mentale"] = {
268317,
},
["Tocco dell'Annegato"] = {
268322,
312537,
},
["Volo del Calabrone"] = {
268330,
268331,
268333,
268334,
417848,
},
["Cosmetic - WAHang01 (With Shackles + Chain) Breakable"] = {
268342,
},
["Stasi Cristallina"] = {
268343,
},
["Soppressione d'Azerite"] = {
268345,
},
["Ritiro Vincolato"] = {
268346,
269036,
272418,
},
["Tape"] = {
268349,
},
["Furia del Mare"] = {
268350,
},
["NLC Game Object Test"] = {
268360,
},
["Carica Mineraria"] = {
268361,
268362,
268363,
268364,
268365,
},
["In Volo?"] = {
268372,
},
["Volare è Difficile"] = {
268374,
},
["Rivelazione Pensieri"] = {
268375,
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
["Residui Contagiosi"] = {
268385,
268387,
},
["Attivazione Estrattore"] = {
268389,
285835,
285853,
367536,
},
["Cleanup Water Bucket"] = {
268390,
},
["Assalto Mentale"] = {
268391,
296537,
},
["Pesca nella Sabbia"] = {
268395,
},
["Reverse Cast Ride Vehicle, Seat 3"] = {
268396,
},
["Template Secondary Stat Proc"] = {
268399,
},
["Template Primary Stat Proc"] = {
268401,
},
["Guida Velivolo da Sbarco"] = {
268407,
},
["Fucile Riducente"] = {
268409,
},
["Tiro Riducente"] = {
268411,
},
["Detonatore di Sabbia"] = {
268422,
},
["Landing Craft - Eject"] = {
268425,
},
["Vehicle - Switch to Seat 7"] = {
268426,
},
["Evocazione: Victoria"] = {
268430,
},
["Fortificazione d'Azerite"] = {
268435,
270658,
270659,
},
["Balestra dell'Assaltatore della Tempesta"] = {
268436,
},
["Visione Impassibile"] = {
268437,
270117,
270654,
},
["Vibrazioni Benefiche"] = {
268439,
},
["Cuore Elementale Risonante"] = {
268441,
},
["Range Check Prevention"] = {
268442,
},
["Raffica del Terrore"] = {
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
["Protocollo per Riparazioni d'Emergenza"] = {
268444,
1214708,
},
["Morbo Persistente"] = {
268450,
},
["Wave 1 Start"] = {
268451,
},
["Shrapnel Ping"] = {
268457,
},
["Sete d'Avventura"] = {
268462,
},
["Dardo della Possessione"] = {
268465,
268470,
268486,
},
["Sete di Birra"] = {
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
["Evocazione: Scorte"] = {
268482,
},
["Lancio Tronco"] = {
268483,
},
["Reazione di Forza"] = {
268484,
273393,
398826,
},
["Equipaggiamento Maschera"] = {
268485,
},
["Vecchio Mordiossa"] = {
268490,
},
["Pozione Instabile"] = {
268494,
284059,
},
["Piccone"] = {
268499,
277865,
},
["Veleno della Vipera"] = {
268501,
268552,
},
["Seme Tempestoso dell'Anziano"] = {
268503,
273936,
},
["Ora del Tè!"] = {
268504,
},
["Campane del Vento Burrascoso"] = {
268506,
268518,
},
["Patto del Potere"] = {
268507,
268519,
},
["Reliquia dei Creatori"] = {
268508,
268520,
},
["Picchiata nel Fango"] = {
268509,
268526,
},
["Melodia della Sirena"] = {
268512,
268528,
},
["Servo Civile"] = {
268514,
},
["Spora del Terrore"] = {
268516,
268524,
},
["Intimidatore Troll"] = {
268521,
},
["Alghetta del Primalista"] = {
268522,
325687,
},
["Barriera del Suono"] = {
268531,
268532,
314323,
314332,
314384,
},
["Nessun Desiderio"] = {
268533,
268534,
},
["Campione di Razza"] = {
268535,
268536,
},
["Fulmine in Scatola"] = {
268544,
},
["Esposizione"] = {
268546,
268547,
347142,
432965,
435401,
438845,
1262501,
1266346,
},
["Orgoglio dei Grifoni"] = {
268550,
},
["Contenitore d'Olio Vivente"] = {
268553,
268554,
},
["Vaso di Miele Luminoso"] = {
268557,
268558,
},
["Perle Rituali di Rikal"] = {
268566,
268567,
},
["Prevenzione Fuga"] = {
268582,
},
["Interactable Info"] = {
268585,
},
["Combo di Lama"] = {
268586,
268587,
268589,
268590,
268591,
269503,
1303205,
},
["Passo Lungo"] = {
268594,
270621,
270653,
293712,
},
["Baluardo delle Masse"] = {
268595,
270655,
270656,
270657,
309366,
},
["Pelle Ingioiellata"] = {
268596,
270576,
270579,
},
["Velocità Vampirica"] = {
268599,
269238,
269239,
270652,
434028,
434029,
},
["Autosufficienza"] = {
268600,
270660,
270661,
309352,
418813,
418814,
418834,
418838,
},
["Sguardo del Padrone"] = {
268602,
268603,
316397,
317941,
},
["Catalizzatore Goblin"] = {
268607,
},
["PH Crit Buff - Nazmir"] = {
268608,
},
["Manipolatore della Potenza"] = {
268609,
268610,
},
["Veleno di Zannabile"] = {
268611,
},
["Maledizione del Sonnellino"] = {
268612,
},
["Magia dei Paravolo"] = {
268613,
},
["Ondata di Vudù"] = {
268616,
268617,
},
["Frenesia del Diemetradonte"] = {
268619,
268620,
},
["PH Verse Buff - Zuldazar"] = {
268621,
},
["1st Room Occupant Smoke Bomb"] = {
268625,
},
["Evocazione: Perforatore"] = {
268626,
},
["Red Queen - Room One"] = {
268631,
284585,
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
["Fallimento Controllo Combattimento"] = {
268639,
},
["Controllo Combattimento"] = {
268640,
428539,
437423,
1249144,
},
["Sparasciame Ranishu"] = {
268642,
269038,
},
["Successo Controllo Combattimento"] = {
268644,
},
["Wave 2 Start"] = {
268646,
},
["Sciame Ranishu"] = {
268647,
},
["Luce della Fiamma"] = {
268648,
},
["Ira delle Tempeste"] = {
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
["Incendio Canoa"] = {
268666,
},
["Portale: Oltre"] = {
268674,
268685,
},
["Wave 3 Start"] = {
268675,
},
["Canna da Pesca nella Sabbia"] = {
268692,
},
["Rivelazione di Zul"] = {
268693,
268738,
},
["Evocazione: Pecora Nera"] = {
268694,
},
["Nutrimento Iena"] = {
268695,
268802,
},
["Offerta Dolcetto"] = {
268696,
354098,
417648,
},
["Cancel Summon: Black Sheep"] = {
268697,
},
["Apparizione Polvere da Sparo"] = {
268698,
},
["Hub Tour Conversation 04"] = {
268699,
},
["Scossa Sismica Furiosa"] = {
268702,
268704,
},
["Trigger Dive Bomb"] = {
268711,
},
["Sacca di Bombe"] = {
268712,
268713,
271171,
},
["Bomba in Picchiata"] = {
268715,
268717,
268719,
272046,
272055,
300302,
322724,
322725,
324480,
324482,
346481,
346486,
347228,
364547,
364548,
364637,
377513,
377516,
377520,
377523,
377524,
377742,
377743,
1279233,
1294655,
},
["A Bordo della Barca di Jamboya"] = {
268716,
268881,
},
["Barca di Jamboya"] = {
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
["Attacco dell'Orda"] = {
268750,
275098,
},
["Sparizione Victoria"] = {
268751,
},
["Prossimo a Morire"] = {
268756,
268758,
268769,
},
["Conversation: Enter Harbormaster's Office"] = {
268759,
},
["Torrente Turbinante"] = {
268768,
268779,
},
["Abbandono della Nave"] = {
268770,
},
["Cannocchiale del Capitano Fantasma"] = {
268771,
},
["Despawn Victoria & Taelia"] = {
268773,
},
["Ordigno Instabile"] = {
268774,
268963,
268976,
268986,
268995,
269015,
},
["Armatura da Battaglia Amani"] = {
268776,
},
["Portale: Sala della Comunione"] = {
268780,
},
["Porzionamento"] = {
268782,
},
["Espulsione Capitano dalla Nave"] = {
268784,
},
["Trasmutazione: da Nemico a Melma"] = {
268791,
268797,
},
["Trasporto Sacco di Grano"] = {
268799,
279563,
1232067,
},
["Zanna Affilata"] = {
268803,
268816,
},
["Martello Spirituale"] = {
268807,
268809,
268813,
268825,
},
["Drustvar Dungeon WQ Controller"] = {
268814,
},
["Sangue Arricchito d'Azerite"] = {
268815,
},
["Canalizzazione Azerite"] = {
268817,
},
["Lacerazione Rapida"] = {
268818,
},
["Fearful Aura"] = {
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
["Soffio Rinvigorente"] = {
268826,
268848,
269498,
},
["Waycrest Manor - WQ Conversation 03 (Alliance)"] = {
268827,
},
["Sangue dei Nemici"] = {
268828,
268836,
297108,
297120,
297122,
297969,
297970,
297971,
298182,
298183,
298273,
298277,
299039,
},
["Waycrest Manor - WQ Conversation 01 (Horde)"] = {
268829,
},
["Raccolta Latte"] = {
268830,
276716,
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
["Disturbo Oscuro"] = {
268837,
},
["Zaino con Dinamite"] = {
268838,
},
["Latte"] = {
268840,
},
["Capra Sbagliata!"] = {
268845,
},
["Lama dell'Eco"] = {
268846,
473261,
},
["Sparizione Taelia"] = {
268847,
},
["Navigazione Versatile"] = {
268852,
268854,
268855,
268856,
268878,
268879,
},
["Clone di Sangue Corrotto"] = {
268853,
268871,
268875,
279675,
279694,
},
["Ala Rapida"] = {
268857,
268873,
},
["Waycrest Manor - WQ Conversation 03 Outro (Horde)"] = {
268859,
},
["Waycrest Manor - WQ Conversation 03 Outro (Alliance)"] = {
268860,
},
["Waycrest Manor - WQ Conversation 02 Outro (Horde)"] = {
268864,
},
["Scarica di Cannone"] = {
268865,
268872,
},
["Waycrest Manor - WQ Conversation 02 Outro (Alliance)"] = {
268866,
},
["Attivazione Pulsante"] = {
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
["Ponte"] = {
268876,
},
["Mente Stimolata"] = {
268880,
},
["Jamboya's Treasure (On Boat)"] = {
268882,
},
["Flauto"] = {
268883,
268885,
333270,
409872,
},
["Globulo Prosciugante"] = {
268884,
},
["Ruggito Agghiacciante"] = {
268886,
},
["Navigazione Rapida"] = {
268887,
268888,
268893,
268894,
268895,
268897,
},
["Recupero Pacchetto di Marie"] = {
268889,
},
["Navigazione Magistrale"] = {
268898,
268899,
268900,
268901,
268902,
268903,
},
["Navigazione Mortale"] = {
268904,
268905,
268906,
268907,
268908,
268909,
},
["Navigazione Animosa"] = {
268910,
268911,
268912,
268913,
268914,
268915,
},
["Evocazione: Primo Ufficiale Jamboya"] = {
268920,
274170,
},
["Raccolta Tesoro"] = {
268929,
},
["Balzo Sismico"] = {
268932,
268936,
273654,
273656,
320789,
355938,
355981,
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
1215242,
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
["Evocazione: Quartiermastro Tulmac"] = {
268946,
274181,
},
["Difesa Posteriore"] = {
268947,
},
["Evocazione: Artigliera Bosanya"] = {
268957,
274185,
},
["Evocazione: Jukanga lo Spione"] = {
268961,
274183,
},
["Rete di Lino Spruzzato di Mare"] = {
268965,
268982,
},
["Rete di Profondità con Ganci"] = {
268966,
268983,
},
["Sfregio Terrigeno"] = {
268967,
268970,
268974,
},
["Carry Gold Nugget (Large) - Anim Kit Upper Body"] = {
268968,
},
["Totem della Mietitura d'Anime Periodico"] = {
268977,
269074,
},
["Totem della Mietitura d'Anime"] = {
268980,
269060,
269084,
},
["Sequenza del Cannone"] = {
268981,
286326,
286387,
},
["Pozione della Carnificazione"] = {
268985,
},
["Camp Lastwind Entrance"] = {
268992,
},
["Skeletons Join Vulpera"] = {
268997,
},
["Anima Accesa"] = {
268998,
},
["Ramo della Maestra della Pira"] = {
268999,
},
["Difesa a Sinistra"] = {
269000,
},
["Difesa a Destra"] = {
269004,
},
["Ondata Scioccata"] = {
269011,
},
["Evocazione: Carne"] = {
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
["Miele Cristallizzato"] = {
269017,
},
["Risveglio del Vuoto"] = {
269021,
269094,
269095,
269097,
},
["Spruzzo del Raptor"] = {
269023,
},
["Cyrus Guardian Aura"] = {
269028,
},
["Ripulitura Ponte"] = {
269029,
281579,
},
["Genn Guardian Aura"] = {
269030,
},
["Utilizzo Trasporto"] = {
269037,
269046,
272623,
278429,
278430,
278544,
278554,
278560,
278566,
278581,
278585,
278596,
278611,
278618,
278622,
278628,
278640,
278646,
278648,
278649,
278652,
278653,
279988,
279999,
296009,
447077,
463681,
463697,
},
["Ordigno Pesante"] = {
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
["Clone del Giocatore"] = {
269041,
269042,
361669,
},
["Reclamato"] = {
269043,
269626,
272575,
273024,
},
["Lancio Fiammeggiante"] = {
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
["Forma d'Ombra di Zul"] = {
269058,
},
["Jamboya's Treasure (On Land)"] = {
269059,
},
["Chiave Universale di Monelite"] = {
269062,
269064,
},
["Pergamena dell'Apertura"] = {
269063,
269065,
280493,
},
["Mummia Immersa nell'Oro"] = {
269066,
},
["Bomba di Mojo di Bomb-samdi"] = {
269068,
269069,
},
["Mummia Spiritica"] = {
269071,
269075,
},
["Ira di Viq'goth"] = {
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
["Arruolato"] = {
269083,
282559,
289954,
},
["Void Lash Missile"] = {
269098,
},
["Verga delle Maree"] = {
269101,
269102,
269277,
269307,
276701,
278788,
},
["Vuoto Esplosivo"] = {
269104,
314612,
},
["Quest Bang - Zone Choice Map"] = {
269105,
274053,
},
["Scouting Map - Choice Complete"] = {
269106,
},
["Calcio al Nido"] = {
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
["Scudo al Plasma Miniaturizzato"] = {
269120,
},
["Cosmetic Beguiled"] = {
269121,
},
["Incantamento Cintura - Scudo al Plasma Miniaturizzato"] = {
269123,
269126,
},
["Lancio Piccolama"] = {
269125,
269127,
},
["Cosmetic Beguiling Villager Channel"] = {
269128,
},
["Carica Accumulata"] = {
269129,
1215761,
1215770,
1215774,
},
["Plagiamente Antico"] = {
269131,
269309,
},
["Bonebeak Egg Trigger"] = {
269141,
},
["Call of the Stromgarde Fallen"] = {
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
["Cosmetic - Lloyd with Leonard"] = {
269150,
},
["Cosmetic Witch Frog Usage"] = {
269151,
},
["Viaggio: Vol'dun"] = {
269154,
273827,
},
["Corda della Mina Marina"] = {
269156,
},
["Stato Animato di Zul"] = {
269157,
},
["Summon Slide Bunny"] = {
269160,
},
["Raggio Canalizzazione Invisibile"] = {
269162,
390451,
423227,
},
["Dissezione Scheggiata"] = {
269169,
293089,
},
["Cosmetic - Osprey Take-Off"] = {
269175,
},
["Ping Eggs"] = {
269178,
},
["Traslocatore dei Titani"] = {
269183,
295439,
318381,
318384,
},
["Proiettore Olografico Orrorifico"] = {
269186,
},
["Client Scene: A Nation Divided"] = {
269191,
},
["Evocazione: Grunt"] = {
269197,
},
["Evocazione: Lanciatore d'Asce"] = {
269198,
},
["Evocazione: Sciamano"] = {
269199,
278964,
},
["Evocazione: Cavalcalupi"] = {
269200,
},
["Creazione Scarabeo"] = {
269202,
},
["Spruzzatore di Fuoco"] = {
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
["Nutrimento Rakataka"] = {
269219,
269223,
},
["Evocazione: Gallywix"] = {
269224,
},
["Muschio Stellare In Fiamme"] = {
269229,
271196,
},
["Balzo della Caccia"] = {
269230,
269231,
269232,
270500,
270502,
270503,
277802,
277804,
277805,
},
["Infusione del Fulmine"] = {
269234,
269237,
},
["Rowing (Right)"] = {
269236,
269240,
},
["Resa al Vuoto"] = {
269242,
1261423,
1261442,
},
["Baluardo Virtuoso"] = {
269245,
},
["Rowing (Left)"] = {
269246,
},
["Andre Zaren"] = {
269263,
},
["Andre Zaren Cancel"] = {
269264,
},
["Runa Vantus - Taloc"] = {
269268,
269276,
},
["Runa Vantus - M.A.D.R.E."] = {
269269,
269405,
},
["Runa Vantus - Zek'voz"] = {
269270,
269407,
},
["Runa Vantus - Divoratore Fetido"] = {
269271,
269408,
},
["Runa Vantus - Vectis"] = {
269272,
269409,
},
["Runa Vantus - Zul"] = {
269273,
269411,
},
["Runa Vantus - Mythrax"] = {
269274,
269412,
},
["Runa Vantus - G'huun"] = {
269275,
269413,
},
["Discepolo di Vol'zith"] = {
269289,
},
["Visioni del Sangue"] = {
269291,
269292,
},
["Cosmetic - Trap Armed"] = {
269294,
},
["Shared Event"] = {
269296,
},
["Spruzzo d'Olio"] = {
269304,
269306,
331140,
331143,
331158,
331159,
},
["Contaminante"] = {
269308,
270627,
},
["Addio di Keula"] = {
269311,
},
["Detonazione Finale"] = {
269313,
269314,
269315,
403061,
},
["Cavallo"] = {
269316,
},
["Evocazione: Lupo Cavalcabile"] = {
269317,
},
["Ricoperto d'Olio"] = {
269319,
292860,
346523,
467848,
},
["Volo: Altare del Marciume"] = {
269323,
},
["Quest Credit AOE Backup"] = {
269326,
269327,
},
["Raccolta Tronchi"] = {
269331,
},
["Cancel - Keula's Helper"] = {
269339,
},
["Dissoluzione Sputo"] = {
269340,
},
["Evocazione: Treruote"] = {
269348,
},
["Evocazione: Tutti"] = {
269350,
},
["Trike Guardian Aura"] = {
269354,
},
["Eitrigg Guardian Aura"] = {
269356,
},
["Gallywix Guardian Aura"] = {
269358,
},
["Morte di Soffio Acido"] = {
269359,
},
["Floor FX"] = {
269362,
269363,
},
["Cosmetic Rotten Feast"] = {
269364,
},
["Divoramento Banchetto"] = {
269367,
},
["Ruggito Letale"] = {
269369,
334708,
},
["Giocoleria con Coltelli"] = {
269370,
},
["Feast Pings Raal"] = {
269371,
},
["Witch Boss Dead Phase Exclusion Aura Cancel"] = {
269374,
},
["Witch Boss Dead Phase Exclusion Aura"] = {
269375,
},
["Controllo Schema degli Spuntoni"] = {
269377,
},
["Lunga Notte"] = {
269379,
269380,
270611,
389781,
},
["Bridge Creation FX"] = {
269388,
},
["Coperto di Fiamme"] = {
269397,
390914,
},
["Trasporto Banchetto"] = {
269398,
},
["Varco Spalancato"] = {
269399,
269419,
},
["Piazzamento Banchetto"] = {
269400,
},
["Feast Ping Revelers"] = {
269404,
},
["Cleanup Event"] = {
269410,
},
["Sibilo di Vapore"] = {
269417,
},
["Purificazione Corrotto"] = {
269418,
},
["Guanti Lunghi a Piastre del Combattente Onorevole"] = {
269421,
269422,
269423,
},
["Stivali a Piastre del Combattente Onorevole"] = {
269424,
269425,
269426,
},
["Vortice Vacuo"] = {
269427,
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
["Appiccatore del Fuoco"] = {
269440,
309983,
},
["Occhio di Sethraliss"] = {
269443,
1225647,
1225650,
1225651,
},
["Gambiere Rinforzate a Piastre del Combattente Onorevole"] = {
269444,
269446,
269447,
},
["Scalcio del Grifone"] = {
269445,
},
["Cintura Foderata a Piastre del Combattente Onorevole"] = {
269448,
269449,
269450,
},
["Bracciali Foderati a Piastre del Combattente Onorevole"] = {
269451,
269452,
269453,
},
["Raccolta Matrice d'Alimentazione"] = {
269455,
},
["Scudo del Combattente Onorevole"] = {
269458,
269459,
269460,
},
["Sciabola del Combattente Onorevole"] = {
269464,
269465,
269466,
},
["Sfondaponte del Combattente Onorevole"] = {
269470,
269471,
269472,
},
["Daga del Combattente Onorevole"] = {
269476,
269477,
269478,
},
["Arma ad Asta del Combattente Onorevole"] = {
269479,
269480,
269481,
},
["Cacciatore di Fluttuole"] = {
269482,
277376,
277396,
277402,
277433,
278562,
},
["Cuore"] = {
269483,
284000,
291795,
},
["Metamorfosi: Pianta"] = {
269485,
271013,
},
["Grifone Imbizzarrito"] = {
269491,
},
["Tiro di Redini"] = {
269492,
368621,
},
["Cannone Distrutto"] = {
269494,
},
["Vittima della Ragnatela della Giungla Liberata"] = {
269499,
},
["Conversation and Summons"] = {
269500,
},
["Ratto Instabile"] = {
269501,
},
["Stivaletti di Cuoio del Combattente Onorevole"] = {
269516,
269517,
269518,
},
["Guanti Lunghi di Cuoio del Combattente Onorevole"] = {
269519,
269520,
269521,
},
["Gambiere di Cuoio del Combattente Onorevole"] = {
269522,
269523,
269524,
},
["Cintura Foderata di Cuoio del Combattente Onorevole"] = {
269525,
269526,
269527,
},
["Bracciali Foderati di Cuoio del Combattente Onorevole"] = {
269528,
269529,
269530,
},
["Stivaletti di Maglia del Combattente Onorevole"] = {
269531,
269532,
269533,
},
["Guanti Lunghi di Maglia del Combattente Onorevole"] = {
269534,
269535,
269536,
},
["Gambiere di Maglia del Combattente Onorevole"] = {
269537,
269538,
269539,
},
["Cintura Foderata di Maglia del Combattente Onorevole"] = {
269540,
269541,
269542,
},
["Bracciali Foderati di Maglia del Combattente Onorevole"] = {
269543,
269544,
269545,
},
["Arco del Combattente Onorevole"] = {
269552,
269553,
269554,
},
["Tormento dei Tormenti"] = {
269555,
},
["Ornamento Magico Piumato"] = {
269558,
279184,
},
["Ornamento Magico Discreto"] = {
269559,
279183,
},
["Esplosione Mina"] = {
269560,
306209,
313667,
390578,
},
["Manette del Destino"] = {
269561,
270649,
270650,
},
["Teletrasporto: Gorak Tul"] = {
269562,
},
["Percentuale Salute di Dazar"] = {
269563,
},
["Treruote da Guerra"] = {
269564,
269868,
},
["Esplosione di Legno (Piccola)"] = {
269565,
},
["Via di Guarigione"] = {
269567,
},
["Grazia dell'Assalto"] = {
269570,
},
["Tazza di Kul Tiras"] = {
269572,
281876,
},
["Teletrasporto: Stanza dell'Organo"] = {
269573,
},
["Abandon Q:51229"] = {
269574,
},
["Evocazione: Elementalista Ferroscuro"] = {
269575,
},
["Gatto in Culla"] = {
269579,
},
["Levare le Ancore!"] = {
269580,
},
["Kill Credit: Report to Anduin"] = {
269581,
},
["Placeholder: Vision of Sailor's Memory"] = {
269582,
},
["Urto del Verme"] = {
269586,
269589,
274726,
274727,
},
["Parti di Ricambio"] = {
269588,
269948,
},
["Bagliore Meteoritico"] = {
269590,
269594,
270647,
},
["Mantello di Raso del Combattente Onorevole"] = {
269596,
269597,
269598,
},
["Stivali di Raso del Combattente Onorevole"] = {
269599,
269600,
269601,
},
["Mitene di Raso del Combattente Onorevole"] = {
269602,
269603,
269604,
},
["Pantaloni di Raso del Combattente Onorevole"] = {
269605,
269606,
269607,
},
["Cintura di Raso del Combattente Onorevole"] = {
269608,
269609,
269610,
},
["Bracciali di Raso del Combattente Onorevole"] = {
269611,
269612,
269613,
},
["Redenzione del Vento Abbandonata"] = {
269614,
},
["Zul Summon Visual"] = {
269619,
269623,
},
["Raccolta Cipolla"] = {
269620,
},
["Birra della Vigoria"] = {
269621,
269622,
270639,
},
["Detonazione d'Azerite"] = {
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
["Metamorfosi Corrotta"] = {
269643,
269645,
},
["Tell Cleardawn and Webb to go into the Woods"] = {
269653,
},
["Biscotti Freschi"] = {
269654,
270676,
},
["Bomba Patogena"] = {
269676,
},
["Pioggia di Rospi"] = {
269688,
269689,
1257155,
1257156,
1257158,
1257160,
},
["Schiavitù Mentale"] = {
269691,
273401,
},
["Collegamento Fatale"] = {
269692,
},
["Oil Alert"] = {
269699,
},
["Ping Golems"] = {
269705,
281046,
281047,
},
["Tempesta di Pietre"] = {
269706,
269711,
},
["Polvere \"Magica\""] = {
269708,
},
["Base del Santuario"] = {
269714,
},
["Scettro Magico del Combattente Onorevole"] = {
269715,
269716,
269719,
},
["PH Crit Buff - Zuldazar 2"] = {
269718,
},
["Ricombinatore del Combattente Onorevole"] = {
269724,
269725,
269726,
},
["Distruttore di Tempestacciaio del Combattente Onorevole"] = {
269727,
269728,
269729,
},
["Teletrasporto: Drustvar"] = {
269730,
},
["Bastone dell'Intuito del Combattente Onorevole"] = {
269734,
269735,
269736,
},
["Predatore Alfa"] = {
269737,
1223813,
1277025,
},
["Teschio Intagliato del Combattente Onorevole"] = {
269740,
269741,
269742,
},
["Evocazione: Api!"] = {
269749,
},
["Aromatic Pollen - Dummy Kill Credit"] = {
269750,
},
["Oily Pickup"] = {
269758,
},
["Raffica Gelida"] = {
269763,
269764,
269768,
},
["Evocazione: Samuel Williams"] = {
269765,
272447,
},
["Scorta Armata"] = {
269772,
},
["Teleport Off Ship"] = {
269775,
},
["Iniezione Infestante"] = {
269780,
},
["Potenziamento della Kaja'mite"] = {
269783,
},
["Ondata di Sangue"] = {
269796,
274040,
274050,
274206,
275064,
275065,
345397,
462268,
1225117,
1225146,
1225156,
1226527,
},
["Risveglio Ammorbato"] = {
269800,
},
["Scolopacide Piumasabbiosa Contaminato"] = {
269801,
},
["No Wildfire Cooldown"] = {
269802,
},
["Phase 3"] = {
269803,
},
["Corruzione Esplosiva"] = {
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
["Infezione Fungina"] = {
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
["Leave for Lordaeron Queue"] = {
269807,
},
["Portale: Assedio di Lordaeron"] = {
269811,
},
["Wicker Army Client Scene Aura"] = {
269812,
},
["Cancel Grip Checker"] = {
269814,
},
["Bolla della Tartaruga"] = {
269815,
270826,
},
["Azerite Empowerment - Finish"] = {
269818,
},
["Vomito Periodico"] = {
269819,
},
["Pozione della Detonazione"] = {
269825,
},
["Conversation: Nisha's Bargain"] = {
269826,
},
["Teletrasporto: Thalyssra"] = {
269829,
276290,
},
["Poltiglia Tossica"] = {
269831,
458835,
},
["Scheletro Scoppiaombre"] = {
269832,
},
["Cancel Grip Bar"] = {
269835,
},
["Accoltellamento Guizzante"] = {
269837,
},
["Cookie Quest Started"] = {
269839,
},
["Possesso Biscotti"] = {
269841,
},
["Ferro Indurito"] = {
269851,
},
["Benedizione delle Profondità"] = {
269854,
303187,
303189,
},
["Scrap Helper (DO NOT DISPLAY)"] = {
269857,
},
["Sintonia Riciclaggio"] = {
269858,
},
["Teleport to Jaina"] = {
269865,
},
["Evocazione: Cane di Vimini"] = {
269867,
},
["Spore di Veleno"] = {
269871,
269879,
269894,
},
["Impostazione Mappa Chiave del Potere: Antro di Neltharion"] = {
269876,
},
["Azerite Empowerment - Finish, Cosmetic Only"] = {
269877,
},
["Spore Frigide"] = {
269878,
269881,
269892,
},
["Assalto Soverchiante"] = {
269882,
274511,
1243569,
1243585,
1243590,
1243607,
1243608,
1266160,
1285586,
1285588,
1297792,
1297793,
1297794,
1297795,
1298551,
},
["Potere Sconfinato di Zem'lan"] = {
269883,
269884,
},
["Malevolenza Residua"] = {
269885,
269886,
},
["Tempo di Bollitura"] = {
269887,
269888,
},
["Pugno Agonizzante"] = {
269890,
},
["Spore Cast Picker"] = {
269895,
},
["Vigore Embrionico"] = {
269896,
},
["Radici Nutritive"] = {
269902,
},
["Raggio di Metamorfosi"] = {
269903,
},
["Unione con il Mare"] = {
269904,
271584,
},
["Zul Trash Event State"] = {
269905,
},
["Fioritura Fungina"] = {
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
["Fungo in Decomposizione"] = {
269909,
269913,
269915,
},
["Lanciagelo"] = {
269910,
269912,
},
["Animazione Magma"] = {
269917,
},
["Vincolo dell'Elementale del Fuoco"] = {
269918,
},
["Consumo Latte Caldo"] = {
269920,
270466,
},
["Dislocazione Verticale"] = {
269925,
276722,
},
["Difesa Vigile"] = {
269928,
1257546,
},
["Massacro della M.A.D.R.E."] = {
269929,
280982,
},
["Evocazione: Elementale Fiammatruce"] = {
269930,
},
["Raffica Lacerante"] = {
269931,
269932,
1296541,
},
["Brennadam Square Phasing"] = {
269933,
},
["Vincolato dall'Ombra"] = {
269935,
273432,
},
["Fiammatruce"] = {
269939,
269940,
},
["Pesce su un Bastone"] = {
269944,
},
["Ping Hartman"] = {
269946,
},
["Send General Trigger 90"] = {
269953,
270109,
},
["Bum"] = {
269954,
400190,
416722,
430671,
441211,
464750,
465562,
},
["Maschera dell'Orrore"] = {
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
["Fossa della Disperazione"] = {
269965,
273434,
276031,
},
["Assemblamento Telescopio"] = {
269971,
},
["Raffica Malefica"] = {
269972,
},
["Presa Pezzi di Ricambio"] = {
269974,
},
["Destroy Boat Ping"] = {
269982,
},
["Rilascio Pezzi di Ricambio"] = {
269983,
294987,
294988,
},
["Laser Ingrossatore di Cianite"] = {
269985,
269987,
269989,
269991,
269992,
},
["Posizione"] = {
269988,
269990,
370621,
},
["Presa Cannone"] = {
269993,
},
["Rilascio Cannone"] = {
269995,
269997,
},
["Contusione di Soppressione"] = {
270002,
270003,
},
["Ossessione su Kisha"] = {
270004,
},
["Gambo di Stelo Marino"] = {
270011,
},
["Sbarramento di Difesa"] = {
270012,
282755,
288753,
},
["Teletrasporto: Zuldazar"] = {
270014,
271204,
273617,
274051,
275049,
278127,
279510,
281344,
281350,
281352,
285575,
1321389,
},
["Diavoli di Sabbia"] = {
270015,
},
["Inibitori Liberati"] = {
270016,
},
["Assalto Stringente"] = {
270017,
},
["Bomba di Farina"] = {
270020,
},
["Impulso Psionico"] = {
270024,
426905,
},
["Witch FX"] = {
270027,
270401,
},
["Suono di Tamburo"] = {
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
["Traccia di Scintille"] = {
270039,
1222936,
},
["Balzo Calpestante"] = {
270040,
270043,
275374,
275375,
},
["Summon Spark Bunny"] = {
270041,
},
["Abandon Quest: Lady Katherine's Court"] = {
270046,
},
["Conto del Cannone"] = {
270048,
},
["Evocazione: Abominio"] = {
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
["Potenziamento Sfregiato dalla Battaglia"] = {
270058,
317065,
},
["Has Shield"] = {
270060,
},
["Lame Nascoste"] = {
270061,
270070,
280718,
},
["Wake Up in Tol Dagor"] = {
270081,
},
["Asce Scheggiate"] = {
270084,
},
["Pulsante Destro"] = {
270101,
},
["Apparizione Spora Marcia"] = {
270104,
},
["Ossessione della Spora Marcia"] = {
270107,
},
["Spora Marcia"] = {
270108,
},
["Cosmetic - SitMed and Drink Breakable (Zandalari Bottle)"] = {
270114,
},
["Dead Ringer Cooldown"] = {
270115,
},
["Morte Putrescente"] = {
270116,
},
["Più Furbo della Media"] = {
270118,
},
["Off with their head!"] = {
270124,
},
["Detonazione di Piombo"] = {
270125,
},
["Manrovescio Pesante"] = {
270132,
271448,
277295,
},
["Budello"] = {
270139,
342821,
},
["Occhio Sopraffino"] = {
270143,
},
["General PVP Damaged Aura"] = {
270144,
},
["Ping Raven"] = {
270147,
},
["Crescita del Terrore"] = {
270148,
},
["Door FX"] = {
270154,
},
["Cuore Avvizzente"] = {
270157,
272468,
},
["Pilastro dell'Anima"] = {
270158,
270159,
},
["Apertura Ratti"] = {
270163,
},
["The Siren's Call: Teleport 1"] = {
270164,
},
["Evocazione: Cernia Vorace"] = {
270172,
},
["Detonazione Ombrale"] = {
270173,
316578,
340519,
340524,
340526,
340527,
340750,
},
["The Siren's Call: Play Scene"] = {
270175,
280060,
},
["Magni Teleport In"] = {
270180,
},
["Iniettore del Fuoco"] = {
270188,
},
["Mille Assalti"] = {
270190,
270191,
},
["Eruzione della Burrasca"] = {
270194,
},
["Totem delle Bolle"] = {
270195,
270366,
297723,
297742,
297902,
},
["Legame Elementale"] = {
270196,
297713,
374379,
374380,
},
["Micro-Zaino a Reazione GG-118"] = {
270198,
296420,
296426,
},
["Salto Razzo"] = {
270199,
404215,
},
["Branco di Ratti"] = {
270208,
},
["Miniaturizzatore"] = {
270209,
428792,
},
["Paura dei Ratti"] = {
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
["Dissoluzione del Sangue"] = {
270218,
281563,
},
["Doppio Diretto"] = {
270219,
270220,
},
["No NPC Damage Below 5%"] = {
270221,
281961,
},
["Ombre di Morte"] = {
270223,
},
["Devastatore del Sangue"] = {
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
["Utilizzo Carro"] = {
270229,
319356,
375603,
1235621,
},
["Comunicazione di Magni"] = {
270230,
},
["Protezione Vile"] = {
270235,
270236,
298020,
},
["Annullamento Evocazione: Samuel Williams"] = {
270240,
},
["Annullamento Evocazione: Taelia"] = {
270242,
},
["Annullamento Evocazione: Fratello Pike"] = {
270243,
},
["Guida Trivella"] = {
270268,
},
["A Bordo del Veicolo"] = {
270271,
272961,
},
["Conversation: Friends in Strange Places"] = {
270275,
},
["Raggio Purificante"] = {
270284,
270289,
1247282,
},
["Terreno Ammorbato"] = {
270286,
270287,
},
["Tempesta del Sangue"] = {
270288,
270290,
1330867,
1331075,
},
["Witch Ground FX"] = {
270291,
},
["Assalto Purificante"] = {
270293,
},
["Stabbed, Ghostly"] = {
270294,
},
["Interdimensional Companion Repository Cosmetic"] = {
270307,
},
["Evocazione: Orso Olografico"] = {
270309,
},
["Stand Loop"] = {
270311,
},
["Missile d'Azerite"] = {
270313,
},
["Prelancio Azerite"] = {
270314,
},
["Pioggia di Spine"] = {
270316,
270435,
},
["Evocazione: Mina Marina"] = {
270317,
270319,
},
["Bomba di Feromoni"] = {
270323,
270327,
270329,
270332,
271015,
},
["Mangiaserpenti"] = {
270324,
1287680,
1287681,
},
["Lingering Azerite Credit"] = {
270328,
},
["Player Force Cast - Azerite Poor Loot"] = {
270333,
},
["Evocazione: Felino Olografico"] = {
270344,
},
["Evocazione: Lupo Olografico"] = {
270345,
},
["Evocazione: Raptor Olografico"] = {
270346,
},
["Evocazione: Meccanogallina Olografica"] = {
270347,
},
["Distruzione Campana dei Morti"] = {
270350,
},
["Folgore di Morso di Akunda"] = {
270357,
},
["Assalto di Distanziamento"] = {
270358,
270359,
},
["Colpo di Trivella"] = {
270364,
},
["Forza Bruciante"] = {
270367,
},
["Pugno Ardente"] = {
270371,
},
["Pizza con Ananas"] = {
270372,
},
["Macina Goblin"] = {
270375,
270376,
},
["Assalto della Separazione"] = {
270378,
307577,
316859,
426890,
},
["Piccone Turbinante"] = {
270379,
271441,
},
["Zul Pre Boss 2 Convo"] = {
270382,
},
["Evocazione: Ai'twen"] = {
270384,
270389,
},
["Cristallume"] = {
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
["Bacca Spinosa"] = {
270394,
270395,
},
["Prisoner Wagon Visual"] = {
270396,
},
["Acque dello Spirito"] = {
270397,
270398,
297862,
297873,
297903,
},
["Radici Scatenate"] = {
270399,
297595,
},
["Fiala d'Ambra"] = {
270402,
270403,
},
["Foglie Taglienti"] = {
270404,
1304556,
1304557,
1323027,
},
["Specchio Oscuro"] = {
270413,
},
["Specchio Arcano"] = {
270417,
},
["Granata di Fuoco"] = {
270418,
270423,
},
["Difesa del Tempio Iniziata"] = {
270420,
},
["A Terra"] = {
270426,
},
["Fase Instabile"] = {
270429,
},
["Evocazione: Straziatore"] = {
270432,
270433,
},
["Mistura Esplosiva"] = {
270439,
271844,
378824,
378827,
378831,
},
["Mistura Nutritiva"] = {
270442,
277288,
},
["Morso Corrompente"] = {
270443,
270454,
},
["Assalto dell'Inquisitore"] = {
270448,
},
["Scarica di Plasma"] = {
270449,
271222,
271224,
271225,
278887,
278888,
278889,
},
["Fendente del Terrore"] = {
270451,
278935,
},
["Canalizzazione Omni della Megera"] = {
270452,
},
["Affondo Squarciante"] = {
270458,
},
["Eruzione della Pietra"] = {
270460,
273772,
273773,
273774,
369368,
377394,
387045,
},
["Forza Sismica"] = {
270461,
375011,
375015,
378053,
378058,
},
["Zanne Brinate"] = {
270465,
},
["Tocco Decrepito"] = {
270469,
},
["Incantesimo della Statua di Zul'jin"] = {
270470,
},
["Evocazione: Coscritto"] = {
270472,
},
["Frecce Serrate"] = {
270473,
},
["Missile Spiritico"] = {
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
["Affondo Violento"] = {
270482,
270485,
},
["Acciaio Seghettato"] = {
270486,
},
["Lama Dissecante"] = {
270487,
},
["Pesce Morto"] = {
270491,
},
["Cambio di Bacio dell'Inverno"] = {
270512,
},
["Effusione d'Azerite"] = {
270513,
302799,
302800,
},
["Sconvolgimento Sismico"] = {
270514,
334338,
334498,
334500,
337595,
342569,
460364,
},
["Raffica d'Azerite"] = {
270515,
271707,
271933,
271934,
303351,
456896,
456897,
456977,
457044,
},
["Inizio Missione"] = {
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
["Apparizione Paracadutista"] = {
270518,
},
["Move Ashton to proper phase"] = {
270519,
},
["Cambio di Morso di Akunda"] = {
270521,
},
["51402 Outro"] = {
270523,
},
["Mozzatesta"] = {
270524,
},
["Pietra del Ritorno di Gary"] = {
270525,
},
["Difesa Risoluta"] = {
270531,
270532,
311052,
311073,
},
["Magni Intro"] = {
270534,
270541,
274757,
},
["Pugnalata di Azeroth"] = {
270537,
},
["Tomo-nado"] = {
270540,
277520,
},
["Morso Maledetto"] = {
270546,
},
["Odore di Sangue"] = {
270547,
276431,
276433,
279893,
279895,
292441,
292442,
358443,
358459,
358460,
358461,
434263,
},
["Mammuceronte da Guerra Malvagio"] = {
270560,
},
["Localizzatore d'Energia"] = {
270561,
},
["Evocazione: Montone di Forgiascura"] = {
270562,
},
["Emersione Tentacolo"] = {
270563,
308349,
316347,
316348,
},
["Evocazione: Montone di Forgialba"] = {
270564,
},
["Caduta del Velo"] = {
270566,
270567,
},
["Creazione Bomba Robodemolitrice"] = {
270570,
},
["Scelta Zona Avamposto di Zandalar"] = {
270571,
},
["Lancio Mina Marina"] = {
270572,
},
["Maintain Summon Talanji's Ride (DNT)"] = {
270573,
},
["Lupociclo"] = {
270575,
},
["Gelo del Bacio dell'Inverno"] = {
270577,
},
["Bollicine Sott'acqua"] = {
270578,
},
["Ping Gryphon for Ride"] = {
270580,
},
["Morsicatura Ampia"] = {
270582,
},
["Campione di Azeroth"] = {
270583,
270584,
270586,
270643,
280710,
280712,
280713,
},
["Semina Arboscello di Morso di Akunda"] = {
270585,
},
["Tempo Restante alla Difesa"] = {
270587,
},
["Lamento del Vuoto"] = {
270589,
},
["Sfondascafo"] = {
270590,
},
["Scarica Ammorbata"] = {
270593,
},
["Foglie Spinose"] = {
270594,
},
["Zanne Oscurate"] = {
270597,
305469,
},
["Fauci Tossiche"] = {
270598,
270600,
},
["Giving Back to Nature: Summon Starving Hornet"] = {
270602,
},
["Evocazione: Demolitore"] = {
270605,
277454,
279586,
300735,
},
["Play Scene: Jaina Procession"] = {
270608,
},
["Mietitura della Morte"] = {
270609,
},
["Toki Talk Intro"] = {
270612,
},
["Destatempesta"] = {
270616,
289354,
},
["Detonazione Psionica"] = {
270620,
},
["Abbraccio Devastante"] = {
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
["Summon Ai'twen Spell U.I."] = {
270629,
},
["Global - 2h Ready"] = {
270630,
},
["Cristalli Incorporati"] = {
270631,
},
["Cristallo Incorporato"] = {
270632,
270633,
},
["Evocazione: Equipaggiamento Completo Ai'twen"] = {
270636,
},
["Acquamarea Infetta"] = {
270644,
270645,
270646,
},
["Evocazione: Metà Equipaggiamento Ai'twen"] = {
270664,
},
["Percussione Arcana"] = {
270669,
270670,
270671,
425706,
},
["Rituale della Megera"] = {
270672,
},
["Read Scroll + Talk"] = {
270680,
},
["Barca per... Atal'gral"] = {
270681,
},
["Barca per... Porto"] = {
270683,
},
["Scheggia d'Azerite"] = {
270684,
},
["Tifo"] = {
270686,
},
["Apparizione Spirito Troll Amichevole"] = {
270691,
},
["Zul Despawn Cosmetic Trash"] = {
270692,
},
["Stilettata Avvelenata"] = {
270698,
271329,
},
["Orrore Evocato"] = {
270700,
},
["Turbine di Spiriti"] = {
270704,
270718,
},
["Onda Gelida"] = {
270705,
288504,
},
["Clear Auras"] = {
270706,
},
["Esercito Vincolato all'Anima"] = {
270707,
270708,
270709,
},
["Curse-bound Soul Cosmetic"] = {
270710,
},
["Condor Voraci"] = {
270711,
},
["Evocazione: Condor"] = {
270713,
270714,
},
["Raggio della Volontà del Corruttore"] = {
270717,
},
["Sulla Barca"] = {
270719,
},
["Sfera d'Ombra"] = {
270720,
1303935,
},
["Teletrasporto: Xibala"] = {
270721,
275287,
280214,
},
["Ping Buzzards"] = {
270724,
},
["Beni del Campo"] = {
270727,
},
["Sfera della Negazione"] = {
270756,
},
["Vincolato all'Anima"] = {
270785,
},
["Risucchio delle Anime"] = {
270804,
270808,
357119,
},
["Gemma dell'Anima del Mistico delle Tele"] = {
270809,
270810,
270812,
270827,
270867,
},
["Forza d'Onda"] = {
270815,
},
["Lacerazione d'Irruenza"] = {
270816,
},
["Stile da Pirata"] = {
270820,
},
["Corsaro Sferzamaree"] = {
270824,
},
["Attirato dalla Morte"] = {
270829,
},
["Barbiglio Velenoso"] = {
270831,
},
["Esplosione di Bolle della Tartaruga"] = {
270832,
},
["Assalto Zelante"] = {
270833,
},
["Corsa nel Carretto"] = {
270834,
},
["Zanne Affilate"] = {
270836,
},
["Ratto di Sentina"] = {
270837,
},
["Dissolve FX"] = {
270841,
},
["Schianto del Carretto"] = {
270842,
459589,
},
["Pearl FX"] = {
270843,
},
["Incursore Marferreo"] = {
270844,
},
["Lancia Venefica"] = {
270865,
},
["Pinzatore Ingioiellato"] = {
270866,
},
["Veleno Persistente"] = {
270868,
270869,
439198,
},
["Ingioiellato"] = {
270870,
},
["Crosta Erosa"] = {
270871,
270877,
270879,
},
["Caster Cosmetic"] = {
270873,
},
["Bombardamento di Stromgarde"] = {
270874,
276658,
276715,
276718,
},
["Sbudellamento Feroce"] = {
270878,
279136,
},
["Filibustiere Dentineri"] = {
270881,
},
["Morso di Akunda Caricato"] = {
270885,
},
["Canalizzazione Fulmine"] = {
270890,
},
["Evocazione: Stormo"] = {
270899,
270902,
270903,
270904,
270905,
270960,
270961,
270962,
270963,
270964,
},
["Dead Ringer Text Cooldown"] = {
270900,
},
["Guarigione Empia"] = {
270901,
},
["Nautilus di Hadal"] = {
270908,
270910,
270921,
},
["Vincolamento Anima"] = {
270920,
330810,
},
["Conchiglia Brinosa"] = {
270933,
},
["Offerta di Alga Marina"] = {
270934,
},
["Bel Bada Bum"] = {
270935,
},
["Vicinanza alla Caverna"] = {
270936,
},
["R.A.D.A.R."] = {
270938,
270939,
270949,
},
["Hide Door"] = {
270953,
},
["Nisha"] = {
270955,
},
["Sfasamento: Zanna Spezzata"] = {
270966,
},
["Nascita nelle Fiamme"] = {
270969,
},
["Detonazione di Rovi"] = {
270970,
},
["Lancio del Tridente"] = {
270972,
},
["Risata Pazza"] = {
270975,
},
["Scarica Marcia"] = {
270977,
270978,
376966,
376967,
376968,
383163,
383164,
383165,
1310763,
},
["Fiamme del Dragofalco"] = {
270980,
270981,
},
["Bestia da Guerra Kodo"] = {
270983,
270984,
},
["Boomerang Test"] = {
270985,
},
["Eco del Richiamo"] = {
270991,
},
["Pirate Up"] = {
270994,
},
["Oil Leak"] = {
270996,
},
["Catena di Mine Marine della S.P.R. & Co."] = {
271000,
},
["Ascia Avvelenata"] = {
271001,
},
["Robobomba a Grappolo"] = {
271002,
271011,
},
["Rocket Landing Scene"] = {
271003,
},
["Rocket Landing Scene Teleport"] = {
271004,
},
["Torrente Rinvigorente"] = {
271006,
271010,
},
["Turbinio d'Ombra"] = {
271007,
271008,
},
["Rapidamorte di Nathanos"] = {
271012,
271018,
279403,
},
["Evocazione: Vespe!"] = {
271019,
},
["Kill Credit: Loot Potion"] = {
271021,
},
["Cambio Sedili"] = {
271022,
285924,
286475,
287043,
287348,
287834,
322434,
322448,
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
["Spirito della Lince"] = {
271024,
},
["Totem Curativo"] = {
271026,
},
["Furia della Lince"] = {
271036,
271043,
},
["Teleport to Gorak Tul Area Trigger"] = {
271039,
},
["Teleport to Basement Area Trigger"] = {
271040,
},
["Mina Marina Attivata"] = {
271041,
},
["Passeggero"] = {
271044,
},
["Galleria Segreta"] = {
271051,
271056,
},
["Zanne dell'Essenza Intrecciata"] = {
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
["Vicinanza al Carro"] = {
271069,
},
["Conchiglia dei Sussurri Oscuri"] = {
271071,
271072,
},
["Ferita Salata"] = {
271077,
},
["Scarichi di Fiamme"] = {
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
["Decreto dei Sacraonda"] = {
271083,
},
["Cosmetic - Human Male Kul Tiran Spyglass"] = {
271087,
},
["Fonte Purificatrice"] = {
271094,
},
["Mythic Summon Adds"] = {
271099,
},
["Occhio Luminoso di Rezan"] = {
271102,
271103,
},
["Occhio del Macellaio"] = {
271104,
271105,
},
["Lustro Dorato"] = {
271107,
},
["Spuntone"] = {
271108,
271114,
271186,
272378,
319452,
319455,
319469,
319837,
337796,
},
["Miccia della Maga dell'Ignizione"] = {
271115,
271117,
},
["Rilascio Macigno"] = {
271138,
1306071,
1311720,
1311721,
},
["Maledizione dei Drust"] = {
271144,
},
["Scorta dei Collorozzo"] = {
271157,
},
["Spruzzo Corrompente"] = {
271172,
277245,
},
["Corrente della Tartaruga"] = {
271177,
271179,
},
["Pirate Captain (Green)"] = {
271188,
},
["Pirate Captain (Grey)"] = {
271189,
},
["Cannone Tascabile di Kul Tiras"] = {
271190,
271191,
271194,
271197,
},
["Presenza Innominabile"] = {
271193,
275724,
},
["Carry Book Stack"] = {
271195,
},
["Esplosione Grossa"] = {
271199,
348750,
397440,
411092,
463024,
},
["Pirate Master Quartermaster/Bos'n"] = {
271200,
},
["Mastro Artigliere Pirata"] = {
271201,
},
["Annullamento del Sistema"] = {
271207,
},
["Teletrasporto: Kul Tiras"] = {
271210,
282609,
},
["Pieno di Carburante"] = {
271218,
},
["Non Interrompermi"] = {
271221,
},
["Dissoluzione Barriera di Talanji"] = {
271226,
},
["Canto Purificante"] = {
271229,
},
["Scrigno"] = {
271230,
},
["Amplificatore del Tocco della Morte"] = {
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
["Maleficio Maestro"] = {
271249,
},
["Kill Credit + Knockback Explosion"] = {
271251,
},
["Rituale Bestiale"] = {
271255,
},
["Incertezza"] = {
271258,
271260,
271263,
271266,
271267,
},
["Potere Artefatto Cumulabile"] = {
271259,
271262,
},
["Potere d'Azerite Cumulabile"] = {
271261,
},
["AI Cast - Ringing"] = {
271264,
317241,
},
["Mancanza di Rispetto"] = {
271265,
277350,
277351,
277354,
277355,
},
["Assalto Serrato"] = {
271272,
315711,
1247058,
},
["Tell Zallestrasza to Begin"] = {
271275,
},
["Barriera d'Acqua"] = {
271276,
277769,
391793,
400077,
},
["Tutti Fuori!"] = {
271280,
271284,
271311,
271312,
271860,
271861,
271862,
271863,
},
["Reliquia Perduta"] = {
271281,
},
["Colpo Maledetto"] = {
271283,
},
["Assalto Dorato"] = {
271285,
},
["Urto di Valore"] = {
271286,
},
["Evocazione: Granchio Famelico"] = {
271289,
},
["Correnti Fluenti"] = {
271293,
271294,
271330,
},
["Mazza Ferrata Sanguinante"] = {
271296,
271519,
271636,
271714,
271811,
},
["Teletrasporto: Sacraonda"] = {
271304,
},
["Cosmetic - SitGround and Drink Breakable (Zandalari Bottle)"] = {
271307,
},
["Carica del Salto"] = {
271309,
1213925,
1213926,
1227547,
1254111,
1255192,
},
["Corrente Fluente"] = {
271313,
},
["Collare della Truppa d'Assalto"] = {
271318,
},
["Muoversi!"] = {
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
["Lacerazione Smussante"] = {
271332,
},
["Aculeo di Tentacolo"] = {
271335,
271336,
271339,
271481,
},
["Ritorno Sicuro"] = {
271365,
271366,
},
["Cancel Aura: Blind Eye"] = {
271368,
},
["Scudo del Cuore"] = {
271370,
292182,
},
["Malfunzionamento!"] = {
271372,
271380,
271382,
271385,
271390,
271786,
271787,
271801,
299436,
1213474,
},
["Grosso Pulsante Rosso di Trucirazzi"] = {
271374,
271376,
286603,
358833,
},
["Bouquet"] = {
271377,
},
["Gioco dei Gusci"] = {
271379,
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
["Espulsione Orrida"] = {
271389,
271392,
},
["Travel to Monastery Kill Credit"] = {
271391,
},
["Spruzzata di Polvere"] = {
271399,
},
["PvP Supply Drop Open"] = {
271400,
},
["Travel to Stormsong Kill Credit"] = {
271402,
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
["Nubifragio Torrenziale"] = {
271409,
271410,
271412,
271416,
},
["PvP Supply Drop Open - Horde Wins (Drustvar)"] = {
271427,
},
["Sferzata d'Energia"] = {
271428,
},
["Spawn Neutral Crate On Ground"] = {
271429,
},
["Missile di Prova"] = {
271430,
271432,
415884,
},
["Ritorno Rilassato"] = {
271431,
271433,
},
["Tic Tic Tic"] = {
271435,
289033,
392434,
},
["Spawn Air Drop (Crate with Parachute)"] = {
271436,
},
["Rilascio Bomba"] = {
271439,
282730,
282731,
286616,
286617,
1223207,
},
["Colpo di Fucile"] = {
271440,
271480,
271766,
277290,
360804,
365425,
416162,
},
["Colpo di Badile"] = {
271442,
273604,
},
["Laser d'Estrazione"] = {
271445,
},
["Schianto in Caduta"] = {
271449,
277294,
},
["Selezione"] = {
271450,
1236150,
1245453,
1245455,
},
["Credit - All Offerings"] = {
271461,
},
["Bambola Vudù Incrostata di Marcio"] = {
271462,
271465,
271468,
},
["Indicatore Piazzamento Offerta"] = {
271463,
},
["Barriera Luminosa"] = {
271466,
},
["Torcia del Sovrintendente"] = {
271488,
},
["Sguardo di Disagio"] = {
271489,
},
["Create Bot Buster Bomb"] = {
271490,
},
["Creazione Oggetto: Pendente"] = {
271499,
274735,
},
["Uso"] = {
271500,
332130,
366784,
},
["Taglio del Raccolto"] = {
271508,
},
["Adeguamento al Numero di Personaggi"] = {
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
["Volo: Valle dei Sacraonda"] = {
271530,
},
["Maestria: Grazia"] = {
271534,
},
["Breaking Sea Mine Chains"] = {
271535,
},
["Carapace Cristallino"] = {
271536,
271537,
271538,
271539,
},
["Protezione Ablativa"] = {
271540,
271542,
271543,
271544,
},
["Maschera Antigas Resistente al Morbo"] = {
271541,
},
["Kill Credit: Blockade Cleared"] = {
271549,
},
["Oasi Scintillante"] = {
271557,
271559,
},
["Benessere"] = {
271558,
271560,
274963,
274964,
},
["Lamento del Cordoglio"] = {
271561,
271562,
},
["Fluido per Imbalsamazioni"] = {
271563,
1306083,
},
["Fluido Persistente"] = {
271564,
},
["Spruzzo Fluido"] = {
271565,
271566,
},
["Oil Worker Bomb"] = {
271567,
},
["Update Interactions - Current Target"] = {
271573,
},
["Guscio Selvatico"] = {
271574,
271575,
},
["Cosmetic - Pest Remover Fireball Always misses"] = {
271576,
},
["Polvere Nera Speciale"] = {
271583,
},
["Lohmanji!"] = {
271587,
273013,
273014,
273015,
273016,
273017,
276195,
},
["Evocazione: Loh"] = {
271589,
},
["Queue for Islands (Heroic Difficulty)"] = {
271591,
271592,
},
["Queue for Islands (Mythic Difficulty)"] = {
271593,
271594,
},
["Send Event - Quests Accepted - Shealds"] = {
271597,
},
["Emersione Serpente Dorato"] = {
271598,
},
["Sparizione Loh"] = {
271599,
279626,
},
["Avanti"] = {
271600,
272080,
334368,
334374,
371200,
},
["Svolta a Destra 30"] = {
271603,
},
["Svolta a Sinistra 30"] = {
271604,
},
["Svolta a Destra 45"] = {
271606,
},
["Svolta a Sinistra 45"] = {
271607,
},
["Pergamena della Detonazione"] = {
271608,
271781,
271938,
292149,
},
["Eruzione del Tentacolo"] = {
271609,
},
["Evocazione: Combattente di Kul Tiras"] = {
271610,
},
["Loh, Vai!"] = {
271611,
271760,
},
["Credit - Northern Effigy"] = {
271619,
},
["Diffusione Fuoco Piccola"] = {
271621,
},
["Diffusione Fuoco Verticale"] = {
271622,
},
["Diffusione Fuoco Media"] = {
271623,
},
["Esplosione di Pece"] = {
271624,
},
["Carillon di Dama Crestabianca"] = {
271631,
271683,
},
["Dummy Aura: Tar Puddle"] = {
271635,
},
["Evocazione: Elementali del Gelo"] = {
271637,
271638,
271641,
271643,
271644,
},
["Shul-Nagruth Eye Tentacle Visuals"] = {
271639,
},
["Rivelazione Oscura"] = {
271640,
271684,
271967,
271968,
273365,
273435,
273437,
273438,
1298304,
1298317,
},
["Dummy Aura: Medium Fire Low Slow"] = {
271642,
},
["Segugio del Nucleo dei Ferroscuro"] = {
271646,
},
["World - Meteor Unsoaked Visual (Self, Until Cancelled)"] = {
271647,
},
["Dummy Aura: Fire Low Area"] = {
271650,
},
["World - Meteor Soaked Visual (Self, Until Cancelled)"] = {
271651,
},
["Don't Target Me"] = {
271653,
},
["Morte delle Fauci di Shul-Nagruth"] = {
271654,
},
["Vilgalleggiante"] = {
271655,
},
["Pesca delle Terre Esterne"] = {
271656,
271657,
},
["Pesca di Nordania"] = {
271658,
271659,
},
["Pesca di Cataclysm"] = {
271660,
271661,
},
["Pesca di Pandaria"] = {
271662,
271663,
},
["Granchio"] = {
271666,
},
["Banco di Pesci"] = {
271667,
},
["Pesce Gelatinoso"] = {
271669,
},
["Accordo Cacofonico"] = {
271671,
},
["Obiettivo"] = {
271674,
276663,
276664,
292001,
},
["Pesca di Kul Tiras"] = {
271675,
271719,
},
["Pesca di Zandalar"] = {
271677,
271720,
},
["Dummy Aura: Smoldering Fire"] = {
271680,
},
["Accordo Armonioso"] = {
271682,
},
["Dummy Aura: Tall Vertical Fire"] = {
271687,
},
["Doblone del Marinaio"] = {
271688,
},
["Dummy Aura: Smoke Plume 2x"] = {
271690,
},
["Failure"] = {
271695,
},
["Squalo"] = {
271697,
},
["Failure - Reset Position"] = {
271699,
},
["Fuoco di Pece"] = {
271703,
},
["In Sella al Cavallo di Legno"] = {
271704,
},
["Tieing a Prisoner Cosmetic"] = {
271706,
},
["Vudù Oscuro"] = {
271712,
},
["Contusione Elementale"] = {
271713,
},
["Espulsione Instabile"] = {
271715,
271716,
334064,
334191,
334228,
334266,
336408,
336413,
336467,
336804,
338614,
338619,
338621,
339257,
1226110,
1226111,
1226165,
1236932,
1236933,
1237072,
1237074,
1243618,
1285633,
1285634,
1285635,
},
["Testa Parlante di Jaina"] = {
271717,
271718,
},
["Potenziamento Trasporto di Trucirazzi"] = {
271722,
},
["Attacco Giostrato"] = {
271723,
},
["Sradicamento Arboscello"] = {
271725,
},
["Uproot Sapling Complete"] = {
271727,
},
["Recupero Mazza"] = {
271728,
271729,
271864,
271885,
},
["Blocco Stridente"] = {
271730,
407831,
407837,
407840,
},
["Push Item"] = {
271733,
},
["Conversation: Nisha Arrives"] = {
271736,
},
["Comandante della Macchina da Guerra"] = {
271738,
},
["Tell Zallestrasza to transform"] = {
271739,
},
["Ping Dragon for Ride"] = {
271742,
},
["Brennadam Square Tank Phasing"] = {
271745,
},
["Ritorno a Casa"] = {
271747,
272495,
272496,
274249,
321572,
325738,
332639,
365638,
369282,
383151,
1225211,
1227883,
1227964,
},
["Esplosione d'Azerite"] = {
271748,
271751,
271753,
283718,
},
["Return Home END Aura"] = {
271750,
},
["Assalto Crescente"] = {
271754,
320805,
},
["Essenza del Maestro di Volo"] = {
271756,
},
["Soffio d'Azerite"] = {
271757,
},
["Ricarica Laser"] = {
271758,
},
["Riserve di Razzi"] = {
271761,
},
["Sputo Molliccio"] = {
271762,
275611,
},
["Zanne del Gelo"] = {
271765,
},
["Cassa"] = {
271767,
271773,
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
["Barra dell'Energia dell'Impeto"] = {
271771,
271775,
},
["Frantumazione d'Azerite"] = {
271779,
275456,
},
["Lancio Monete"] = {
271784,
271785,
271796,
1217286,
},
["Protezione Sentinella"] = {
271789,
},
["Evocazione: Spirito di Zalazane"] = {
271791,
271792,
},
["Granata Dirompente"] = {
271793,
271794,
},
["Lama di Vol'jin"] = {
271795,
275713,
},
["Riparazione sul Campo di Battaglia"] = {
271797,
271800,
},
["Clic"] = {
271798,
311324,
},
["Clac"] = {
271799,
},
["Fusione Argento della Tempesta"] = {
271802,
},
["Graffio di Rez'okun"] = {
271804,
271805,
},
["Coltelli Sfolgoranti"] = {
271806,
},
["Sistemazione Scacchiera"] = {
271807,
},
["Crescendo Luttuoso"] = {
271808,
},
["Elaborazione"] = {
271809,
},
["Inno della Speranza"] = {
271810,
},
["Detonazione della Sirena"] = {
271812,
},
["Rifornimento di Carburante"] = {
271819,
},
["Grossa Spada"] = {
271821,
},
["Azione 4"] = {
271825,
},
["Azione 5"] = {
271826,
},
["Rinfodero"] = {
271827,
},
["Scelta: Zuldazar"] = {
271828,
},
["Scelta: Vol'dun"] = {
271829,
},
["Scelta: Nazmir"] = {
271830,
},
["Avvizzito"] = {
271835,
},
["Salto dalla Barca"] = {
271838,
273578,
273581,
},
["Mistura Tossica"] = {
271845,
271846,
271849,
},
["Succo di Vignaspina"] = {
271847,
},
["Return Home Remove END Aura"] = {
271848,
},
["Credit - Ferry Taken"] = {
271850,
},
["Rimuovi Tracciamento Missioni"] = {
271851,
},
["Summon Ai'twen, Exit End"] = {
271853,
},
["Pagare per Vincere"] = {
271859,
271867,
},
["Maledizione della Dominatrice"] = {
271870,
},
["Benedizione Lingotti di Argento della Tempesta"] = {
271871,
274894,
},
["Aura Spirituale d'Ossa"] = {
271872,
},
["Magnete per Monete"] = {
271874,
271898,
271903,
271904,
271905,
474665,
1217533,
1217551,
},
["Rilascio Bestia"] = {
271883,
},
["Sbarramento Abissale"] = {
271887,
271888,
271891,
},
["Stasi Sanguigna"] = {
271890,
271894,
271895,
272582,
},
["Fine Scorta"] = {
271892,
},
["Cosmetic - SitGround + UseStanding (Sethrak Crystal) Breakable"] = {
271897,
},
["Send Event - Quests Accepted - Maokka"] = {
271900,
},
["Cosmetic - SitGround and Eat Breakable (Sethrak Kebab)"] = {
271901,
},
["Taunt Talanji Target"] = {
271908,
},
["Taunt Thalyssra Target"] = {
271909,
},
["Taunt Rokhan Target"] = {
271910,
},
["Taunt Sansa Target"] = {
271911,
},
["Taunt Nathanos Target"] = {
271912,
},
["Taunt Malcolm Target"] = {
271913,
},
["Nova del Tuono"] = {
271914,
},
["Teletrasporto: Thros"] = {
271921,
1285987,
},
["Cannone d'Azerite"] = {
271925,
273378,
277750,
277751,
277752,
282689,
284398,
284576,
284577,
286915,
286916,
286917,
304188,
304191,
304200,
},
["Destino Congelato"] = {
271927,
},
["Witch Power FX"] = {
271928,
},
["Dummy Frost Aura"] = {
271929,
},
["Autodistruzione Armata"] = {
271932,
},
["Rimozione Macchina da Guerra"] = {
271935,
},
["Push Dog Tag"] = {
271937,
},
["Testa di Ponte"] = {
271940,
292060,
},
["Surging Darkness VO"] = {
271943,
},
["Leave Combat VO"] = {
271945,
},
["Evocazione: Sacca di Tesori"] = {
271947,
272020,
},
["Kill Player VO"] = {
271949,
271950,
},
["Imboscata di Rexxar"] = {
271951,
},
["Rimozione Aure"] = {
271954,
283941,
292342,
292470,
300352,
387891,
430210,
456232,
},
["Defeated VO"] = {
271957,
},
["Marcatura Bersaglio Cannone"] = {
271958,
},
["Aggro VO"] = {
271959,
271961,
},
["Cumulo di Terra"] = {
271969,
},
["Dreadbite Cover Spell"] = {
271970,
},
["Spawn Turtles"] = {
271972,
},
["Volontà di Rezan"] = {
271975,
271976,
},
["Spawn Birds"] = {
271980,
},
["Volontà della Regina Banshee"] = {
271981,
271982,
},
["Tempo Inverso"] = {
271984,
369719,
},
["Cronache di Pesca"] = {
271990,
},
["Evocazione: Cucciolo Vulpera (Rosa)"] = {
271995,
},
["Evocazione: Cucciolo Vulpera (Rosso)"] = {
271996,
},
["Evocazione: Cucciolo Vulpera (Arancione)"] = {
271997,
},
["Evocazione: Cucciolo Vulpera (Bianco)"] = {
271998,
},
["Divoramento Tartaruga"] = {
272003,
272050,
292201,
292277,
292850,
},
["Furia dei Vulpera"] = {
272007,
},
["Spawn Crabs"] = {
272010,
},
["Zanne Demoniache"] = {
272013,
},
["Pozza delle Tenebre"] = {
272014,
272015,
272024,
273360,
273361,
1309385,
},
["Assorbito nell'Oscurità"] = {
272018,
274387,
},
["Corruptor's Pact Previs and Whisper"] = {
272023,
},
["Send Event - Vorrik Runs to Rakjan Peak"] = {
272029,
},
["Paracadute di Sicurezza"] = {
272031,
},
["8.0 Town Crier - Just Scroll"] = {
272039,
},
["Post Boss 3 Cinematic"] = {
272049,
},
["Check if quests have all been accepted"] = {
272051,
},
["Serpente"] = {
272054,
272070,
272085,
272086,
},
["Occhiali Sintetici AZ3-R1-T3"] = {
272056,
272057,
272058,
},
["Visori Meccanici AZ3-R1-T3"] = {
272059,
272060,
272061,
},
["Bifocali Bioniche AZ3-R1-T3"] = {
272062,
272063,
272064,
},
["Lenti Ortogonali AZ3-R1-T3"] = {
272065,
272066,
272067,
},
["Ruggito di Rezan"] = {
272071,
},
["Luce Persistente"] = {
272072,
272073,
412265,
},
["Void Wail Previs"] = {
272074,
},
["Coin Missile 1"] = {
272078,
},
["Drunk Cosmetic"] = {
272079,
},
["Movimento a Sinistra"] = {
272081,
292057,
346940,
},
["Movimento a Destra"] = {
272082,
292058,
346938,
},
["Stendardo Benedetto"] = {
272084,
272099,
},
["Synergistic Growth"] = {
272087,
},
["Equipaggiamento Elmo"] = {
272088,
},
["Colpo Stroncante"] = {
272098,
},
["Carrying Lumber"] = {
272105,
},
["Evocazione: Sghigno"] = {
272108,
272194,
},
["Send Event - Quests Completed - Moxie"] = {
272112,
},
["Impostazione Cannone"] = {
272113,
},
["Liberazione Anima Perduta"] = {
272116,
},
["Benedizione dello Stendardo"] = {
272120,
},
["Dono di Akunda"] = {
272121,
277146,
},
["Dono di Kimbul"] = {
272123,
277163,
285978,
},
["Frutto del Drago"] = {
272124,
},
["Attenuatore Magico d'Intrusioni"] = {
272126,
280732,
280733,
280734,
},
["Dono di Krag'wa"] = {
272128,
277119,
278297,
285979,
},
["Partenza per Lordaeron"] = {
272129,
272130,
},
["Spazio"] = {
272134,
},
["Game Object Position Finder"] = {
272135,
},
["Reverse Ride Cannon SPECIAL"] = {
272138,
},
["Attivazione Uova Mitiche"] = {
272139,
},
["Visuale Annebbiata"] = {
272145,
},
["Despawn Brother Alen"] = {
272152,
},
["AI Cast - Drain Power"] = {
272153,
},
["Send Event: Start Boss Fight"] = {
272154,
272155,
},
["Credit Dummy"] = {
272169,
},
["Taglio Multiplo"] = {
272172,
},
["Salto in Scivolata"] = {
272173,
},
["Sfera dell'Oblio"] = {
272177,
272394,
272404,
272407,
272409,
284944,
435313,
435314,
435854,
435874,
436724,
},
["Sputo del Vuoto"] = {
272180,
1270314,
},
["Via Libera"] = {
272185,
},
["Scarica d'Azerite"] = {
272190,
272191,
274310,
277317,
277345,
285237,
},
["Morso Ghiotto"] = {
272192,
},
["Shrink and regrow (2.5 sec)"] = {
272195,
},
["Evocazione: Fantasma Vendicativo"] = {
272201,
},
["Investigation Target Visual"] = {
272204,
272217,
272218,
},
["Investigation Target Mirror Image"] = {
272206,
272208,
272210,
272219,
272220,
272221,
272222,
},
["Estrazione Tubero"] = {
272207,
},
["Completamento Sradicamento Tubero"] = {
272209,
},
["Tubero di Dubbia Origine"] = {
272211,
},
["Farmhand Ping"] = {
272223,
},
["AI Cast - Unlocking Cage"] = {
272224,
},
["Sblocco"] = {
272225,
352846,
363810,
386936,
395826,
403008,
1251085,
1251086,
1251087,
1251088,
},
["Protezione del Nido"] = {
272235,
},
["Fauci delle Profondità"] = {
272243,
},
["Evocazione: Anima Instabile"] = {
272247,
},
["Zanne Ondeggianti"] = {
272249,
},
["Terra Risonante"] = {
272250,
272255,
},
["Rancore Nanico"] = {
272259,
},
["Teletrasporto: Requie dei Re"] = {
272261,
1289778,
},
["Teletrasporto: Santuario della Tempesta"] = {
272263,
},
["Teletrasporto: Assedio di Boralus"] = {
272264,
272265,
},
["Furia della Madre della Guerra"] = {
272266,
},
["Teletrasporto: Tempio di Sethraliss"] = {
272267,
1289782,
},
["Teletrasporto: Vena Madre"] = {
272268,
},
["Teletrasporto: Grottamarcia"] = {
272269,
},
["Teletrasporto: Tol Dagor"] = {
272270,
},
["Teletrasporto: Maniero dei Crestabianca"] = {
272271,
},
["Essenza Oscura"] = {
272277,
},
["Pelle della Tempesta Indurita"] = {
272278,
469989,
},
["Teletrasporto: Uldir"] = {
272280,
290698,
290842,
},
["Schiacciamento Oscuro"] = {
272283,
},
["Uscita dal Cannone"] = {
272286,
},
["Ricordo Indesiderato"] = {
272287,
272371,
},
["Teletrasporto: M.A.D.R.E."] = {
272288,
},
["Teletrasporto: Elementale del Sangue"] = {
272289,
},
["Teletrasporto: Zek'voz"] = {
272290,
},
["Teletrasporto: Divoratore Fetido"] = {
272291,
},
["Teletrasporto: Zul"] = {
272292,
},
["Teletrasporto: Mythrax"] = {
272293,
},
["Teletrasporto: G'huun"] = {
272294,
},
["Cosmetic - Guard Stance while Walking"] = {
272298,
273268,
275258,
},
["Rakjan l'Indomabile"] = {
272299,
273979,
},
["Return to Rakjan's Peak"] = {
272300,
273983,
},
["Carica di Vorrik"] = {
272305,
},
["Kill Credit: Burn Stockpiles"] = {
272306,
},
["Sethrak Missiles (Spiral Vortex)"] = {
272307,
},
["Sethrak Explosion (Final Barrier Death)"] = {
272308,
},
["Creazione Oggetti"] = {
272309,
},
["Testa di Tongo"] = {
272310,
},
["Sigillo del Fato Implacabile"] = {
272311,
272314,
363804,
},
["Ira di Zul"] = {
272313,
363806,
},
["Trincapozione"] = {
272315,
},
["Teletrasporto: Riposo del Leviatano"] = {
272316,
},
["Dragon RP Flight Exclusion Aura"] = {
272317,
},
["Dragon RP Flight Exclusion Aura Cancel"] = {
272318,
},
["Send Event - Vorrik Gets Charged Up"] = {
272319,
},
["Utilizzo Velivolo da Sbarco"] = {
272323,
},
["Conversation: Akunda's Blessing"] = {
272330,
},
["Estinzione Fiamma"] = {
272332,
},
["Cancel Carry"] = {
272334,
},
["Ricordo Infranto"] = {
272339,
366400,
},
["Post Boss 3 Convo"] = {
272340,
},
["Espulsione Azerite"] = {
272342,
},
["Morso delle Tenebre"] = {
272345,
1222242,
1222341,
1227768,
},
["Tormento Interiore"] = {
272346,
},
["Sfiato d'Azerite"] = {
272349,
272350,
275523,
},
["Pugni dello Spezzassedio"] = {
272353,
},
["Rilascio Nocivo"] = {
272355,
},
["Fragore di Mangiafango"] = {
272357,
},
["Mod Scale -23%"] = {
272359,
},
["Traboccante di Potere"] = {
272360,
},
["Polvere di Mangiafango"] = {
272362,
},
["Impatto Potenziato di Vorrik"] = {
272363,
},
["Lancio di Pece"] = {
272364,
},
["Requisizione dell'Anima"] = {
272365,
},
["Tell Zallestrasza to Stop Channel"] = {
272372,
},
["In Coda"] = {
272386,
},
["Possesso Cannone"] = {
272389,
},
["Evocazione: Crog da Guerra"] = {
272390,
272391,
},
["Richiamo dei Crog da Guerra"] = {
272392,
},
["Conca Dimenticata"] = {
272395,
},
["Kill Credit: Jamil"] = {
272400,
},
["Kill Credit: Jol"] = {
272401,
},
["Lancio Rimbalzante"] = {
272402,
},
["Ombra di Bwonsamdi"] = {
272403,
},
["Riforma dello Stato"] = {
272406,
272408,
},
["Arpione Trascinante"] = {
272412,
272413,
272416,
},
["Despawn Bwonsamdi and Torga Summons"] = {
272417,
272833,
},
["Teletrasporto: Cima dell'Ascensore"] = {
272419,
281598,
284953,
},
["Artiglieria Individuata"] = {
272421,
272422,
272425,
272426,
304913,
471578,
471579,
471580,
},
["Evocazione: Lega di Arathor"] = {
272423,
272424,
},
["Uccisione Globo"] = {
272431,
},
["Assalto dall'Alto"] = {
272432,
403573,
403612,
403734,
403787,
},
["Vilmorso"] = {
272435,
},
["Lama del Segatronchi"] = {
272437,
272444,
},
["Morso Multifaccia"] = {
272439,
},
["Raso del Mare Profondo Ricamato"] = {
272440,
},
["Lancio Cipolla"] = {
272442,
},
["Evocazione: Committenti"] = {
272448,
},
["Lame Conduttive"] = {
272452,
272453,
272454,
272455,
},
["Frusta Celeste"] = {
272458,
},
["Goal (Kelp)"] = {
272459,
},
["Montante Ossuto"] = {
272461,
},
["Sabbie Oscuranti"] = {
272462,
272464,
},
["Evocazione: Cavalcatura Krolusk"] = {
272465,
},
["Lama di Cuortetro"] = {
272466,
},
["Frammento dell'Esistenza"] = {
272467,
272480,
272487,
},
["Contusione Abissale"] = {
272469,
},
["Pipistrello Infetto di Sepulcra"] = {
272472,
},
["Richiamo della Zanna"] = {
272473,
272474,
},
["Minacciato"] = {
272475,
272497,
1246747,
1308724,
},
["AE Credit"] = {
272479,
},
["Bestia dei Fiumi da Guerra Malvagia"] = {
272481,
},
["Massacro Immobile"] = {
272486,
272489,
272490,
272493,
},
["Richiamo della Presenza Stregata"] = {
272494,
272500,
},
["Rimozione Barricata"] = {
272499,
272509,
272514,
},
["Return Home Remove START Aura"] = {
272503,
},
["Trappola di Erbalismo - Relitto della Nave"] = {
272510,
},
["Corruzione Virulenta"] = {
272513,
273486,
273540,
277081,
},
["Kill Credit: Pull Lever"] = {
272515,
},
["Raffica di Foglie Taglienti"] = {
272516,
275774,
278045,
339921,
},
["Kill Credit: Get Dressed"] = {
272517,
},
["Morso Cremisi"] = {
272518,
},
["Credit Conversation"] = {
272519,
},
["Fail Conversation"] = {
272521,
},
["Discesa dall'Ascensore"] = {
272524,
},
["Intagliabile"] = {
272529,
323964,
},
["Intagliato"] = {
272530,
},
["Lancio di Carne"] = {
272531,
272534,
272548,
451854,
},
["Cancel Bad Markings"] = {
272532,
},
["Oscurità Innaturale"] = {
272537,
},
["Scudo di Rakera"] = {
272545,
},
["Furia Guggosa"] = {
272546,
272547,
274936,
274941,
274942,
275132,
},
["Aura: Can Click Pot"] = {
272549,
},
["Aura: Can Click Small Bowls"] = {
272550,
},
["Aura: Can Click Powder"] = {
272551,
},
["Aura: Can Click Sea Urchin Brine"] = {
272552,
},
["Aura: Can Click Scroll"] = {
272553,
},
["Massacro Sanguinario"] = {
272554,
315261,
381626,
},
["Kill Credit: Big Jar"] = {
272555,
},
["Scena di Portoponte"] = {
272556,
},
["Kill Credit: Scroll"] = {
272557,
},
["Kill Credit: Spices"] = {
272558,
},
["Kill Credit: Urchin Brine"] = {
272559,
},
["Kill Credit: Pot"] = {
272560,
},
["Evocazione: Jol"] = {
272561,
},
["Cosmetic - WAHang01 Breakable - With Shackles"] = {
272562,
},
["Evocazione: Jamil"] = {
272563,
},
["Petalo Tagliente"] = {
272566,
278044,
339922,
},
["Carburante Instabile"] = {
272568,
273199,
444355,
},
["Consumo Esca"] = {
272569,
},
["Acque Soffocanti"] = {
272571,
},
["Masticamento del Crog"] = {
272576,
},
["Segnalazione"] = {
272578,
272580,
276935,
},
["Carburante Combustibile"] = {
272584,
272586,
277735,
},
["Morso d'Acciaio"] = {
272585,
},
["Ferite Marcescenti"] = {
272588,
},
["Presa Abissale"] = {
272592,
},
["A Ping"] = {
272595,
},
["B Ping"] = {
272596,
},
["Abandon Q:51696"] = {
272597,
273127,
273128,
},
["Sea Mine Activate Remove Aura"] = {
272598,
},
["Criteria 1 Complete"] = {
272599,
},
["Criteria 2 Complete"] = {
272600,
},
["Criteria 3 Complete"] = {
272601,
},
["Criteria 4 Complete"] = {
272602,
},
["Criteria 5 Complete"] = {
272603,
},
["Sguardo Esasperante"] = {
272609,
272635,
272653,
293957,
314205,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
