local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "itIT" then return end

local spells = {
["Respinta ad Area"] = {
301880,
},
["Acquefonde Potenziate"] = {
301883,
301885,
},
["Dardo di Terra Potenziato"] = {
301889,
301890,
},
["Verniciabot Arancione"] = {
301892,
},
["Verniciabot Blu"] = {
301893,
},
["Verniciabot Verde"] = {
301894,
},
["Stato di Proiezione"] = {
301904,
302327,
},
["Teleport to Capper Boss"] = {
301905,
},
["[DNT] Loot Cooldown"] = {
301906,
},
["Cosmetic Fire (Structure)"] = {
301908,
},
["Azshara Provocazione 03"] = {
301909,
},
["Azshara Provocazione 04"] = {
301910,
},
["Già Completato"] = {
301926,
},
["Accettazione \"Il Laboratorio di Mardivas\""] = {
301927,
},
["Evocazione: Okani"] = {
301934,
302607,
},
["Pronto per il Brindisi"] = {
301939,
},
["Collegamento di Scoppiamana: Stratholme"] = {
301941,
},
["Già Connesso"] = {
301942,
},
["[DNT] Honey Smash"] = {
301943,
},
["Brindisi alla Resistenza"] = {
301945,
},
["Tempesta di Fuoco del Crepuscolo"] = {
301950,
301954,
301961,
302055,
302090,
302099,
302105,
},
["Cosmetic - BarPatronStand and Drink Breakable (Gnome Mug)"] = {
301953,
},
["[DNT] Credit - Eastern Marker Examined"] = {
301955,
},
["[DNT] Credit - Western Marker Examined"] = {
301956,
},
["[DNT] Credit - Southern Marker Examined"] = {
301957,
},
["[DNT] Credit - Accord Formed"] = {
301958,
},
["Riproduzione Scena di Azshara"] = {
301959,
},
["Cosmetic - SitChairLow and Drink Breakable (Gnome Mug)"] = {
301960,
},
["[DNT] Conversation - Amathet RP"] = {
301962,
},
["[DNT] Conversation - Aqir RP"] = {
301964,
},
["[DNT] Conversation - N'Zoth RP"] = {
301965,
},
["[DNT] Conversation - Accord RP"] = {
301966,
},
["[DNT] Credit - Threat Complete"] = {
301970,
},
["[DNT] Launch Amathet Threat"] = {
301971,
},
["Evocazione: Oculeth"] = {
301978,
301983,
},
["Pozione della Mente Lucida"] = {
301981,
},
["Vescica Piena d'Acqua"] = {
301984,
301987,
301988,
302635,
},
["Sputatore Raccapricciante"] = {
301985,
},
["Respinta Pozza Sporcheria"] = {
301989,
},
["Ziggy"] = {
301992,
},
["Ragno delle Cripte"] = {
301996,
},
["Pulizia Pietra delle Maree"] = {
302002,
},
["Strillatore"] = {
302003,
},
["Cuoio Riesumato"] = {
302007,
302010,
302011,
},
["Tecnica di Scuoiatura: Cuoio Riesumato (Grado 1)"] = {
302008,
},
["Tecnica di Scuoiatura: Cuoio Riesumato (Grado 2)"] = {
302012,
},
["Tecnica di Scuoiatura: Cuoio Riesumato (Grado 3)"] = {
302013,
},
["Scagliarupe"] = {
302014,
302015,
302016,
},
["Tentativo di Ricostruzione"] = {
302017,
302018,
},
["Smantellato"] = {
302019,
313781,
},
["Discorso con Janius"] = {
302020,
},
["BOOM-TASTICO 3000"] = {
302021,
},
["Razzo di Norbit"] = {
302022,
302147,
},
["Neri al Relitto"] = {
302024,
},
["Sopraffatto dai Sussurri"] = {
302026,
},
["Favore della Regina"] = {
302029,
},
["Disgusto della Regina"] = {
302030,
304757,
304758,
304759,
304760,
304761,
304762,
304763,
304764,
304766,
304768,
304770,
304771,
},
["Sputo di Moneta"] = {
302038,
302039,
},
["Correzione Autonomia"] = {
302041,
},
["Correzione Ranghi Serrati"] = {
302042,
},
["Correzione Sentenza Rinviata"] = {
302043,
},
["Correzione Obbedienza o Sofferenza"] = {
302044,
},
["Correzione Ripetizione Prestazione"] = {
302045,
},
["Ecodivisione"] = {
302046,
302051,
302085,
},
["Scontento della Regina"] = {
302047,
},
["Sputo Sanguescuro"] = {
302048,
},
["[DNT] Ping - \"To Ramkahen\" Started"] = {
302050,
},
["Controllo Impresa Corte della Regina"] = {
302054,
},
["Play RTC: Magni, Wrathion"] = {
302057,
302058,
},
["Bottino del Combattente Famigerato"] = {
302061,
302062,
302063,
302064,
302065,
},
["Bottino dello Sfidante Famigerato"] = {
302066,
302067,
302068,
302069,
302070,
},
["Bottino del Duellante Famigerato"] = {
302071,
302072,
302073,
302074,
302075,
},
["Bottino del Bottino del Rivale Famigerato"] = {
302076,
302077,
302078,
302079,
302080,
},
["Bottino Élite Famigerato"] = {
302081,
},
["Channel Ley Line"] = {
302084,
302091,
},
["Ping: Run to Oglethorpe"] = {
302086,
},
["Ping: Explode"] = {
302092,
},
["Ping: Guardian"] = {
302093,
},
["Ping: Battle Pet"] = {
302094,
},
["Wandering Phantasm Cosmetic"] = {
302097,
},
["Paladin Spawn Cosmetic"] = {
302101,
},
["Algabacca di Neri"] = {
302108,
},
["[DNT] Teleport"] = {
302109,
302113,
302114,
302899,
304807,
311095,
311598,
314190,
314216,
314632,
314645,
314670,
318317,
319583,
319614,
320150,
321238,
321474,
326225,
329983,
335331,
339548,
339762,
342209,
347261,
347271,
351476,
352497,
353526,
353607,
353608,
353610,
353662,
358839,
359404,
359405,
359406,
360057,
360276,
360306,
360307,
365582,
366210,
372609,
376189,
376277,
385463,
404622,
406972,
406997,
422412,
425834,
430100,
430107,
430136,
430515,
431746,
433558,
433976,
438352,
441512,
457309,
466098,
466122,
466129,
466134,
466140,
466161,
467226,
468218,
469739,
469741,
469885,
469887,
470798,
470860,
471189,
472066,
473787,
1225740,
1225811,
1226497,
1227094,
1227433,
1227795,
1227911,
1238221,
1239272,
1239408,
1239464,
1239466,
1239467,
1239468,
1239469,
1239470,
1239471,
1239472,
1239529,
1239858,
1239943,
1239945,
1239946,
1239951,
1239959,
1240057,
1240372,
1240861,
1240866,
1243957,
1246474,
1247373,
1250422,
1257710,
1258119,
1259271,
1260727,
1262039,
1265365,
1265368,
1265791,
1266224,
1269327,
1270578,
1270725,
1271531,
1271532,
1271533,
1272461,
1272466,
1273130,
1273149,
1278024,
1278031,
1278032,
1279625,
1281347,
1285817,
1286096,
1286153,
1286179,
1286261,
1286410,
1286419,
1286547,
1286588,
1286999,
1287054,
1287303,
1287345,
1289907,
1293600,
1294893,
1294907,
1294918,
1295255,
1318852,
1319068,
1319275,
},
["Sottostante Unità di Oppressione Aerea HK-8"] = {
302111,
},
["Zanne del Vuoto"] = {
302112,
},
["Music Choice: TBD"] = {
302115,
302116,
302118,
302120,
302122,
},
["Carica del Vecchio Zannone"] = {
302117,
302121,
302124,
302126,
},
["Scelta Musica: Tutte le Canzoni"] = {
302123,
},
["Vinile: Gnomeregan Per Sempre"] = {
302127,
},
["Blackmane Cosmetic State"] = {
302129,
},
["Cosmetic - Tideskorn Squid Head"] = {
302130,
},
["Trappola Chiusa"] = {
302132,
},
["Vinile: Genio di Mimiron"] = {
302133,
},
["Vinile: Battaglia di Gnomeregan"] = {
302134,
},
["Vinile: Profondità di Ulduar"] = {
302136,
},
["Vinile: Trionfo di Gnomeregan"] = {
302137,
},
["Trappola Aperta"] = {
302138,
302142,
302151,
302152,
},
["Ala del Vuoto Incorrotta"] = {
302143,
},
["Blackmane Supercharged Cosmetic State"] = {
302149,
},
["Mappa del Tesoro Perduto di Zem'lan"] = {
302150,
302933,
},
["Sbiadimento"] = {
302155,
302156,
},
["Follia di Lumaca!"] = {
302163,
302168,
302174,
},
["Baccello Schiavo di Neri"] = {
302164,
},
["Aracnoprole Scatenata"] = {
302171,
302176,
302177,
},
["[DNT] Halls of Origination Image"] = {
302172,
},
["Strana Melma"] = {
302179,
302180,
302215,
},
["Bomba di Rottami"] = {
302183,
302195,
302199,
1286942,
},
["[DNT] Mogu'shan Vaults Image"] = {
302184,
},
["In Volo"] = {
302186,
309444,
309467,
315352,
315411,
333872,
355544,
356465,
1257584,
},
["Compendio degli Alti Nobili sulle Maree Turbinanti"] = {
302187,
},
["Compendio degli Alti Nobili sul Baluardo Mistico"] = {
302190,
},
["Caos Prossimale"] = {
302191,
302193,
302203,
302207,
},
["Inserimento Interiora"] = {
302194,
},
["Cosmetic - Dance Aura"] = {
302212,
},
["Guscio Energizzato"] = {
302213,
},
["Dafne Discoritmo: Riproduzione Musica"] = {
302214,
},
["Utilizzo OOX-Bombardiere/Corsa MG"] = {
302217,
},
["OOX-Bomber/MG - Player (Reverse Cast)"] = {
302218,
},
["Evocazione: Incantesimo Norbit"] = {
302220,
},
["Crescita Stupefacente"] = {
302222,
328015,
328016,
},
["Radici Tramortenti"] = {
302224,
302226,
302251,
339936,
339937,
339938,
},
["Evocazione: Prima Arcanista Thalyssra"] = {
302228,
},
["Congedo Thalyssra"] = {
302229,
},
["PTR ONLY Template Character War Campaign fixup [DNT]"] = {
302231,
},
["Rimozione: Fascio della Fune"] = {
302233,
},
["Esplosione Mucosa"] = {
302237,
302240,
302244,
302248,
302249,
},
["Investigazione sulle Voci"] = {
302238,
302239,
},
["Ritrovamento Chiave"] = {
302245,
302246,
},
["Caccia della Vena del Mondo"] = {
302247,
},
["Fenditura della Follia"] = {
302255,
},
["Scudo del Meccaciclo Recuperato"] = {
302258,
},
["Servitori Caduti: Elementale dell'Oblio"] = {
302259,
},
["Approfondimento Conoscenza della Visione"] = {
302260,
},
["Approfondimento Conoscenza della Visione: +10% Ricordi Purificati"] = {
302261,
},
["Tasca di Neri"] = {
302264,
},
["Tasca di Poen"] = {
302265,
},
["Cuore di un Campione"] = {
302273,
},
["Immagine Instabile"] = {
302280,
},
["Bullone Scisso"] = {
302282,
},
["Furia della Regina"] = {
302284,
440188,
},
["Spezzaspina"] = {
302288,
},
["Prosciugamento Mentale"] = {
302289,
302294,
302304,
},
["Usha Eyegouge Conversation"] = {
302290,
},
["Unità di Riparazione Nanobot"] = {
302291,
},
["Norbit: Avviso di Allontanamento"] = {
302292,
},
["Grumbol Grimhammer Conversation"] = {
302296,
},
["Cosmetic - SitGround and Drink Breakable (Gnome Mug)"] = {
302298,
},
["20% Wrapper - Exit Norbit"] = {
302306,
},
["Dispositivo di Guida Remota"] = {
302307,
302308,
302311,
302312,
},
["Kill Credit: Kalecgos Met"] = {
302313,
},
["Ricezione Equipaggiamento da Guerriero"] = {
302316,
},
["[UNUSED]Controlling"] = {
302320,
},
["[UNUSED]Enter Mine-Bot Vehicle [DNT]"] = {
302321,
},
["[UNUSED]Remove Mine"] = {
302328,
},
["The Restless Cabal [DNT]"] = {
302334,
},
["Scheggia del Crepuscolo"] = {
302336,
},
["Moving Mine-Bot 5000 Knockback Effect [DNT]"] = {
302345,
},
["Scatola Ingegneristica del Potenziamento Perfetto"] = {
302348,
},
["Guscio del Mare Profondo"] = {
302350,
302568,
},
["[UNUSED]Tampering Deterrent Field"] = {
302351,
302355,
},
["Pedal to the Metal VO Dummy"] = {
302353,
},
["Burnout VO Dummy"] = {
302354,
302600,
},
["Nemici Ittici"] = {
302358,
},
["Acrobata del Fondale Marino"] = {
302359,
},
["Navigazione Inter-Oceanica"] = {
302360,
},
["Ghermilampo d'Alabastro"] = {
302361,
},
["Alatuono d'Alabastro"] = {
302362,
},
["Spira del Crepuscolo"] = {
302364,
302368,
},
["Fauci del Vuoto"] = {
302365,
302366,
1235531,
1237929,
1238128,
},
["Controllo Rari"] = {
302370,
},
["Concentramento Anima della Vita"] = {
302372,
308598,
343803,
343804,
343805,
343806,
343807,
343808,
343809,
343810,
343811,
343812,
343813,
343814,
343815,
},
["Purificato dalla Follia"] = {
302373,
},
["Lettera Depredata"] = {
302376,
},
["Scorta del Commerciante"] = {
302380,
},
["Istinti Elementali"] = {
302381,
},
["Danni alle Aberrazioni"] = {
302382,
},
["Corridore del Fondale Marino"] = {
302383,
},
["Salute di Resurrezione"] = {
302385,
305670,
},
["Miniatura di Azeroth: Izira Giurabulloni"] = {
302389,
302506,
303052,
},
["Miniature di Azeroth: Base"] = {
302391,
},
["Miniature di Azeroth - Controllo per Combattimento"] = {
302392,
},
["Miniature di Azeroth - Combattiamo"] = {
302393,
},
["Emanazione del Vuoto"] = {
302394,
302395,
},
["Cosmetic - ChannelCastOmni Breakable (Priest - Void)"] = {
302397,
},
["Cosmetic - ChannelCastOmni Breakable (Druid - Nature)"] = {
302400,
},
["Miniature di Azeroth - Esplosione"] = {
302401,
303143,
},
["Cosmetic - Using Wrench Breakable"] = {
302403,
},
["Miniatura di Azeroth: Bondo Granblocco"] = {
302404,
302511,
303058,
},
["Miniatura di Azeroth: Robochiave"] = {
302405,
303144,
303145,
},
["Visuale Senzocchi"] = {
302406,
},
["Miniatura di Azeroth: Roadtrogg"] = {
302407,
302551,
303035,
},
["Base delle Miniature di Azeroth: Meccagon"] = {
302408,
302445,
},
["Completo di Roadtrogg (Miniatura)"] = {
302409,
},
["Immagine Arcana"] = {
302410,
401648,
1228033,
1228034,
1297745,
},
["Immagine del Vuoto"] = {
302411,
},
["Immagine Acquea"] = {
302412,
},
["Controllore Energia"] = {
302413,
312019,
312498,
381759,
382827,
385423,
390784,
391094,
401897,
439749,
443357,
464555,
},
["Utilizzo Base delle Miniature di Azeroth"] = {
302414,
},
["Teletrasporto: Palazzo Eterno"] = {
302415,
},
["Miniatura di Azeroth: Granfavilla"] = {
302416,
302557,
303054,
},
["Decreto della Regina: Inarrestabile"] = {
302417,
302418,
},
["Sguardo del Vuoto"] = {
302419,
310331,
310332,
310333,
310540,
1220978,
1221016,
1231432,
1233380,
},
["Decreto della Regina: Nascondiglio"] = {
302420,
302421,
},
["Miniatura di Azeroth: Sparachiodi"] = {
302422,
302518,
303053,
},
["Miniatura di Azeroth: HK-8"] = {
302423,
302559,
303057,
},
["Miniatura di Azeroth: Re Meccagon"] = {
302424,
302572,
303055,
},
["Miniatura di Azeroth: Erazmin"] = {
302425,
302519,
303056,
},
["Miniatura di Azeroth: Cork Guardiagoffa"] = {
302426,
302574,
303060,
},
["Cannone del Cacciatore Assassino (Miniatura)"] = {
302427,
},
["Cura di Corna Nere"] = {
302430,
},
["Livello di Potenza"] = {
302432,
302433,
302434,
302435,
302436,
302437,
302438,
302439,
302440,
302441,
302442,
302443,
302573,
},
["Miniatura di Azeroth: Sgranastelle"] = {
302444,
302582,
303062,
},
["Frammento di Gelo Corrotto"] = {
302454,
},
["Frammento di Fuoco Corrotto"] = {
302456,
},
["[DNT] Summon Eye Spy Whisper"] = {
302458,
},
["Gambe da Nuotatore"] = {
302459,
},
["[DNT] Pheromone Trail"] = {
302462,
},
["Miniature di Azeroth - Uccisione Istantanea"] = {
302464,
},
["Navigazione Intra-Oceanica"] = {
302467,
},
["Lacerazione Fantasma"] = {
302474,
},
["Morso dell'Oltretomba"] = {
302475,
},
["Scansionatore Semi-piatto"] = {
302476,
302485,
305256,
},
["Evocazione: Civile"] = {
302479,
},
["Kill Credit: Scrying Stone used"] = {
302481,
},
["Evocazione: Mano"] = {
302486,
310048,
},
["Tregua Arcana"] = {
302490,
},
["Apparizione Thalyssra"] = {
302492,
},
["Scarica del Vuoto"] = {
302494,
423324,
423327,
442162,
442163,
442164,
1268670,
},
["Dafne Discoritmo: Cuffia"] = {
302495,
},
["Reliquiario Acqueo"] = {
302496,
304540,
304541,
304542,
304543,
304544,
304545,
304609,
304615,
304616,
304651,
304652,
304653,
304654,
304655,
304656,
304657,
304658,
304659,
},
["Sangue del Dominato Coagulante"] = {
302498,
},
["Furore Fiorente del Campo di Battaglia"] = {
302499,
},
["Miniature di Azeroth - Seconda Possibilità"] = {
302501,
},
["Ambientalista Bentico"] = {
302502,
},
["Miniatura di Azeroth: Naeno Megaschianto"] = {
302505,
302576,
303059,
},
["Puntura Finale"] = {
302507,
305996,
441485,
441489,
443487,
443491,
450697,
450700,
},
["Trogg Defeated Conversation"] = {
302510,
},
["Gunker Defeated Conversation"] = {
302514,
},
["Corpo Esposto"] = {
302515,
},
["Junker Gang Defeated Conversation"] = {
302516,
},
["HK enroute to the Heaps Conversation"] = {
302520,
},
["HK sulla Strada per Cortile di Bondo"] = {
302526,
},
["HK sulla Strada per Tana dei Rodiscarti"] = {
302527,
},
["Recipiente Riesumato Bottino"] = {
302528,
},
["HK sulla Strada per Deposito Elettroscarto"] = {
302532,
},
["Recipiente Riesumato"] = {
302533,
},
["Poltiglia Animata"] = {
302535,
302649,
},
["Generazione Fanghiglia"] = {
302536,
},
["Maree Furenti"] = {
302538,
302539,
302542,
},
["Barriera Scintillante"] = {
302543,
},
["Ingresso Personaggi nel Cortile di Bondo"] = {
302544,
},
["Javelin of Suramar (DNT)"] = {
302545,
302548,
},
["Fondale Marino Spaccato"] = {
302546,
},
["Zone Intro RP"] = {
302549,
},
["Flusso Crescente"] = {
302550,
302579,
302580,
306146,
},
["Polvere Sedativa"] = {
302552,
},
["Ingresso Personaggi nella Tana dei Rodiscarti"] = {
302553,
},
["Grido del Re dei Trogg ai Personaggi"] = {
302554,
},
["HK Attenzione"] = {
302556,
},
["Fae Boss 01 - Visibility and Conversation"] = {
302566,
},
["Play Scene - Seeing the Army"] = {
302567,
},
["Naga Channel"] = {
302569,
},
["Animazione"] = {
302570,
302650,
309410,
312785,
317355,
318069,
327108,
328112,
328174,
347749,
350898,
387730,
1303334,
},
["Tracciamento Miniatura di Azeroth: Junkmatt"] = {
302575,
},
["Muta di Spine"] = {
302578,
},
["Ingresso Personaggi nei Cumuli"] = {
302581,
},
["Miniatura di Azeroth: Detonatron"] = {
302584,
302586,
303061,
},
["[DNT] Teleport - Mogu'shan Palace"] = {
302590,
},
["Contusione del Vuoto"] = {
302593,
303963,
304635,
313897,
316088,
316383,
1234020,
1269079,
1269081,
},
["Uscita dal Veicolo"] = {
302598,
369953,
370399,
372199,
},
["Fermezza della Prima Linea"] = {
302599,
},
["Mano di Neptulon"] = {
302602,
},
["Play Scene - Meeting Azshara"] = {
302609,
304957,
},
["test knockback"] = {
302613,
},
["Algabacca di Neri Corta"] = {
302615,
},
["Miniature di Azeroth: Freccia"] = {
302616,
},
["Shared Aura"] = {
302625,
302627,
302628,
302629,
302630,
302631,
302632,
},
["Neri Flavor 01"] = {
302626,
},
["Neri Flavor 08"] = {
302634,
},
["Presenza Tenente Centauro Naga"] = {
302638,
},
["Poen Pocket Trigger"] = {
302641,
},
["Dono delle Maree"] = {
302642,
},
["Base delle Miniature di Azeroth: Nazjatar"] = {
302643,
302644,
},
["Corruzione di Kypari"] = {
302647,
302741,
},
["Miniatura di Azeroth: X- Dama Silazsi"] = {
302652,
},
["Miniatura di Azeroth: X- Turg"] = {
302653,
},
["Finished Ralia's Ritual Aura (DNT)"] = {
302654,
},
["Miniatura di Azeroth: X- Ulmath"] = {
302655,
},
["Cosmetic Unlock"] = {
302658,
},
["Neri POI Gate"] = {
302660,
},
["Neri Strillaspine"] = {
302661,
},
["Vim POI Gate"] = {
302663,
},
["Vim POI Tidestone"] = {
302665,
},
["Alga di Neri, Alta"] = {
302666,
},
["Alga di Neri, Corta"] = {
302667,
},
["Drago Carnivoro di Neri"] = {
302672,
},
["[DNT] Statue Visual"] = {
302673,
306901,
},
["Idraxis"] = {
302675,
},
["Vim POI Zin-Azshari"] = {
302678,
},
["Neri POI Zin-Azshari"] = {
302679,
},
["Summon Wind (DNT)"] = {
302683,
},
["Neri - Rottura Uova"] = {
302684,
},
["Poen POI Nar'anan"] = {
302688,
},
["Negoziazione del Vuoto"] = {
302696,
302702,
302960,
303104,
},
["[DNT] Puzzle Solved"] = {
302705,
},
["Neri Flavor 02"] = {
302715,
},
["Neri Flavor 03"] = {
302716,
},
["Neri Flavor 04"] = {
302717,
},
["Neri Flavor 05"] = {
302719,
},
["Neri Flavor 06"] = {
302720,
},
["Aura del Sole"] = {
302721,
317445,
},
["Trofeo dell'Ingozzatutto della Festa della Birra"] = {
302723,
302750,
362988,
},
["[DNT] Summon Collision"] = {
302725,
},
["Ritorno da Idraxis"] = {
302726,
},
["Neri Flavor 07"] = {
302727,
},
["Neri Flavor 09"] = {
302728,
},
["Neri Flavor 10"] = {
302729,
},
["Campione dell'Ingozzatutto della Festa della Birra"] = {
302730,
},
["Poen Flavor 01"] = {
302737,
},
["Poen Flavor 02"] = {
302738,
},
["Poen Flavor 03"] = {
302739,
},
["Poen Flavor 04"] = {
302740,
},
["Poen Flavor 05"] = {
302742,
},
["Poen Flavor 06"] = {
302743,
},
["Poen Flavor 07"] = {
302744,
},
["Poen Flavor 08"] = {
302745,
},
["Poen Flavor 09"] = {
302746,
},
["Poen Flavor 10"] = {
302747,
},
["Esplosione Ragno Motocervello"] = {
302748,
},
["Carne d'Anguilla di Poen"] = {
302749,
},
["Conchiglie di Poen"] = {
302751,
},
["Acqua di Poen"] = {
302752,
},
["Collare di Poen"] = {
302753,
},
["Uova di Manta di Poen"] = {
302754,
},
["Carne di Manta di Poen"] = {
302755,
},
["Aura - Ground/Swim Interrupt"] = {
302756,
313057,
},
["Pergamene di Poen"] = {
302757,
},
["Gloria dell'Ingozzatutto della Festa della Birra"] = {
302758,
302759,
304930,
},
["In Guardia"] = {
302761,
302762,
346998,
1238644,
1238656,
},
["Masticamento del Leviatano"] = {
302763,
302773,
},
["Anti-Gravity Backpack Ride [DNT]"] = {
302764,
},
["Anti-Gravity Backpack - Reverse Cast Ride [DNT]"] = {
302765,
},
["Trasporto Animale Indifeso"] = {
302766,
302787,
},
["Cambiamento Durata Autonomia"] = {
302767,
},
["Morso Caricato"] = {
302768,
302772,
447921,
},
["Alghe Luminose"] = {
302775,
302776,
},
["[UNUSED]Remove Mine Success Visual [DNT]"] = {
302777,
},
["Onda Increspata Potenziata"] = {
302779,
},
["Cambiamento Durata Ranghi Serrati"] = {
302781,
},
["Cambiamento Durata Sentenza Rinviata"] = {
302782,
},
["Cambiamento Durata Obbedienza o Sofferenza"] = {
302783,
},
["Cambiamento Durata Ripetizione Prestazione"] = {
302784,
},
["[DNT] Long Walk"] = {
302786,
302788,
302789,
},
["Sputo Conduttivo"] = {
302792,
302798,
},
["Manta delle Profondità Spettrale Rapida"] = {
302794,
},
["Magnetomobile Spettrale Rapida"] = {
302795,
},
["Grifone Corazzato Spettrale Rapido"] = {
302796,
},
["Pterrordattilo Spettrale Rapido"] = {
302797,
},
["Gossip Cooldown [DNT]"] = {
302801,
},
["[DNT] Bee On Wall"] = {
302802,
},
["Animale Indifeso Bottino"] = {
302803,
},
["[DNT] Bee On Wall 02"] = {
302804,
},
["[DNT] Bee On Wall 03"] = {
302805,
},
["Evento Hozen Sconfitti"] = {
302806,
},
["Schegge d'Azerite"] = {
302816,
302819,
},
["8.2 Junkyard Dungeon - Sludge Boss - Achievement Critter - 01 Cosmetics"] = {
302817,
},
["Vim  Flavor 01"] = {
302821,
},
["Vim  Flavor 02"] = {
302822,
},
["Vim  Flavor 03"] = {
302823,
},
["Vim  Flavor 04"] = {
302824,
},
["Vim  Flavor 05"] = {
302825,
},
["Vim  Flavor 06"] = {
302826,
},
["Vim  Flavor 07"] = {
302827,
},
["Vim  Flavor 08"] = {
302828,
},
["Vim  Flavor 09"] = {
302829,
},
["Vim  Flavor 10"] = {
302830,
},
["Missione dell'Arco di Vim"] = {
302831,
},
["Missione Cagnara di Vim"] = {
302832,
},
["Missione dell'Idra di Vim"] = {
302833,
},
["Rivelazione Missione di Vim"] = {
302834,
},
["Intruso!"] = {
302835,
336498,
},
["[DNT] Fade Out + Trigger Teleport"] = {
302838,
},
["[DNT] Fade Out"] = {
302839,
312216,
312220,
314007,
388775,
431768,
},
["Numerose Punture Dolorose"] = {
302842,
},
["Olosfera Ottica"] = {
302845,
},
["Generazione Minaccia"] = {
302846,
},
["Digestione Bioelettrica"] = {
302852,
302857,
302862,
304835,
},
["Taoshi è Vicina"] = {
302854,
},
["Regina Azshara"] = {
302860,
304752,
304753,
304754,
304755,
304756,
},
["First Pedestal Ping (DNT)"] = {
302871,
},
["Second Pedestal Ping (DNT)"] = {
302872,
},
["Third Pedestal Ping (DNT)"] = {
302873,
},
["Fourth Pedestal Ping (DNT)"] = {
302874,
},
["Ralia Ping (DNT)"] = {
302875,
},
["Controllo Completamento Incontro"] = {
302876,
},
["Aura Iniziale"] = {
302877,
},
["Scudo Inesauribile"] = {
302878,
302879,
302898,
},
["Bocconcini per Squali"] = {
302880,
},
["Teletrasporto: Piano J"] = {
302881,
},
["Tecnica di Scuoiatura: Scagliarupe (Grado 1)"] = {
302886,
},
["Tecnica di Scuoiatura: Scagliarupe (Grado 2)"] = {
302887,
},
["Tecnica di Scuoiatura: Scagliarupe (Grado 3)"] = {
302888,
},
["[DNT] Trigger Wall Spears"] = {
302889,
},
["Imbuto d'Essenza"] = {
302890,
},
["Miniatura di Azeroth: Saffronetta"] = {
302891,
302894,
303063,
},
["Registro d'Energizzazione"] = {
302897,
},
["[DNT] Summon Bee"] = {
302901,
1271106,
1271336,
1275660,
},
["[DNT] Trigger Fade + Execute Teleport Delay"] = {
302902,
},
["[DNT] Arrival Ping"] = {
302903,
},
["Bocciolo Irresistibile"] = {
302906,
},
["Runa Vantus - Regina Azshara"] = {
302913,
302914,
},
["Cambio di Realtà"] = {
302916,
302952,
302953,
302957,
302961,
302962,
302984,
302985,
},
["Evocazione: Zoatroide"] = {
302918,
},
["Trappola di Lance"] = {
302919,
303743,
303744,
1249670,
1253933,
1278795,
1293592,
1295880,
1295881,
},
["Dama Priscilla Bracescura"] = {
302920,
},
["Stand Alone Mythic Area Trigger"] = {
302934,
},
["Uovo in Faccia"] = {
302935,
},
["Form Ranks Mythic Area Trigger"] = {
302938,
},
["Urto Assorbente"] = {
302939,
},
["Repeat Performance Mythic Area Trigger"] = {
302941,
},
["Deferred Sentence Mythic Area Trigger"] = {
302942,
},
["Preda della Trappola"] = {
302943,
},
["Obey or Suffer Mythic Area Trigger"] = {
302944,
},
["API?!?"] = {
302945,
},
["Vendetta dei Morti"] = {
302946,
},
["Caricamento: Progetti delle Risorse"] = {
302947,
},
["Contusione Conduttiva"] = {
302948,
},
["Incantesimo Posizionamento Decreto"] = {
302959,
},
["Arrivo di Azshara"] = {
302974,
},
["Ascesa dei Bracescura"] = {
302976,
},
["Creazione Bottino"] = {
302978,
},
["Fendente Mentale"] = {
302979,
},
["Efficacia del Prodigio"] = {
302986,
302988,
302995,
303017,
303018,
},
["Rigenerazione Instabile"] = {
302987,
},
["Endless Tincture of Renewed Combat (DNT)"] = {
302996,
},
["Siren's Alchemist Stone (DNT)"] = {
302997,
},
["Statuetta di Saffronetta Flivvers"] = {
303000,
},
["Effetto Attivazione"] = {
303001,
},
["Manto Irradiato"] = {
303003,
},
["Brewfest - Alliance - Tapping Of The Keg - Event Starting - SOUND"] = {
303004,
},
["Cuore Arcano"] = {
303006,
303209,
303210,
303211,
},
["Leale Fino alla Fine"] = {
303007,
303250,
303365,
},
["Maree Ondeggianti"] = {
303008,
303388,
303389,
303390,
303438,
},
["Brewfest - Alliance -InvasionEvent - EventStart - SOUND"] = {
303010,
},
["Brewfest - Alliance - InvasionEvent - EventEnd - SOUND"] = {
303013,
},
["Brewfest - Alliance - Tapping Of The Keg - CountDown Cheers - SOUND"] = {
303014,
},
["Brewfest - Alliance - Tapping Of The Keg - Final Cheer - SOUND"] = {
303015,
},
["Cavalcatura Subacquea di Nazjatar"] = {
303016,
},
["[DNT] Teleport: Thundetotem"] = {
303019,
},
["Corallo delle Profondità Germogliante"] = {
303020,
},
["Spruzzabot 0D"] = {
303023,
},
["Emanazione dell'Editto"] = {
303028,
},
["Placeholder [DNT]"] = {
303029,
},
["Editti dei Senzafede"] = {
303036,
},
["Edict of the Myrmidon - Controller (DNT)"] = {
303040,
},
["Editto del Mirmidone"] = {
303041,
},
["Edict of the Sea Witch - Controller (DNT)"] = {
303042,
},
["Abbassamento Barriera Protettiva"] = {
303043,
305186,
},
["Editto della Strega del Mare"] = {
303044,
},
["Ritorno alla Protezione"] = {
303047,
},
["Summon Cole (DNT)"] = {
303064,
},
["Summon Cole - Combat Training (DNT)"] = {
303065,
306397,
},
["Roped (DNT)"] = {
303067,
},
["Summon Rupert - Combat Training (DNT)"] = {
303068,
},
["Brewfest - Horde - Tapping Of The Keg - Event Starting - SOUND"] = {
303069,
},
["Brewfest - Horde - Tapping Of The Keg - Final Cheer - SOUND"] = {
303070,
},
["Brewfest - Horde - Tapping Of The Keg - CountDown Cheers - SOUND"] = {
303071,
},
["Brewfest - Horde - InvasionEvent - EventEnd - SOUND"] = {
303072,
},
["Brewfest - Horde -InvasionEvent - EventStart - SOUND"] = {
303073,
},
["Multiplier Dummy Aura (DNT)"] = {
303074,
},
["Globo Crepitante"] = {
303077,
303082,
303085,
},
["Crackling Orb Cosmetics"] = {
303079,
},
["Jump Behind (DNT)"] = {
303081,
303110,
312755,
312757,
},
["Cole Aura - Phase 1 (DNT)"] = {
303083,
},
["Contributo Celle d'Energia (1) - Piattaforma di Lancio 1"] = {
303086,
},
["Contributo Celle d'Energia (1) - Piattaforma di Lancio 2"] = {
303087,
},
["Contributo Celle d'Energia (1) - Piattaforma di Lancio 3"] = {
303088,
},
["Contributo Celle d'Energia (1) - Piattaforma di Lancio 4"] = {
303090,
},
["Contributo Celle d'Energia (1) - Piattaforma di Lancio 5"] = {
303091,
},
["Contributo Celle d'Energia (1) - Piattaforma di Lancio 6"] = {
303092,
},
["Contributo Celle d'Energia (1) - Piattaforma di Lancio 7"] = {
303093,
},
["Balzo Statico"] = {
303095,
303096,
},
["Raggio Scalare"] = {
303097,
},
["Azeroth Mini - Response Combat Ping"] = {
303098,
},
["jkwon speel t1a"] = {
303099,
},
["jktes2a jkwon"] = {
303100,
},
["jkwon test3aa"] = {
303101,
},
["jkwontest4aa"] = {
303102,
},
["jkwon test 5a"] = {
303106,
},
["Miniature di Azeroth - Rimozione Freccia"] = {
303107,
},
["Cole Aura - Phase 2 (DNT)"] = {
303108,
},
["Espansione Pezzi di Ricambio"] = {
303112,
},
["Cole Aura - Phase 3 (DNT)"] = {
303116,
},
["Combat Training Complete (DNT)"] = {
303120,
317091,
},
["Rope Training Complete (DNT)"] = {
303122,
},
["Corrente Purificatrice"] = {
303125,
},
["Pacchetti d'Energia"] = {
303128,
},
["Riproduzione Scena - Nave nella Cascata"] = {
303129,
},
["Miniature di Azeroth - Battaglia - Sconfitta"] = {
303130,
},
["Miniature di Azeroth - Battaglia - Tuo Turno"] = {
303131,
},
["Pesce Palla Esplosivo"] = {
303133,
305313,
305314,
305315,
305331,
355423,
},
["Cacciatore d'Incubi"] = {
303134,
305180,
},
["Miniature di Azeroth - Battaglia - Combattimento Finito"] = {
303136,
},
["Resource Proc Spell (DNT)"] = {
303137,
},
["Play Scene Meet Other Faction (Alliance)"] = {
303138,
},
["Miniature di Azeroth - Battaglia - Attacco Speciale ad Area"] = {
303139,
},
["Miniature di Azeroth - Battaglia - Inizio - Attacco Speciale"] = {
303140,
},
["Soppressione Aerea"] = {
303151,
},
["Speciale di Sparachiodi"] = {
303153,
},
["Miniature di Azeroth - Trasformazione Scoiattolo"] = {
303154,
},
["Fendente Profondo"] = {
303158,
398780,
},
["Miniature di Azeroth - Granfavilla Speciale"] = {
303159,
},
["Scudo Corallino"] = {
303160,
},
["Miniatura di Azeroth: Pascal-R3"] = {
303163,
303169,
303170,
},
["Miniature di Azeroth - Scoiattolo"] = {
303164,
},
["Contusione di Marea"] = {
303167,
398796,
},
["Miniatura di Azeroth: Robobestia"] = {
303171,
303172,
303173,
},
["Miniature di Azeroth - Pulizia"] = {
303174,
},
["Collegamento Scioccante"] = {
303184,
303186,
304856,
305692,
305693,
},
["In Formazione"] = {
303188,
325073,
325443,
348392,
},
["Candela di Accensione"] = {
303194,
},
["Rabbia Abissale"] = {
303197,
303198,
455307,
},
["Widget Aura"] = {
303208,
},
["Onnipotenza"] = {
303212,
},
["FALLO!"] = {
303213,
},
["Ping Rupert (DNT)"] = {
303216,
},
["Schiavizzazione dello Spirito"] = {
303217,
303219,
},
["Ordine della Regina"] = {
303225,
303244,
399071,
399073,
},
["Concentrazione su Taoshi"] = {
303229,
},
["Incantamento della Speranza"] = {
303230,
},
["Random Talk Trigger"] = {
303231,
},
["Rimozione Azioni Erranti"] = {
303235,
},
["Campo Anti-Sconfinamento"] = {
303252,
303259,
303264,
},
["Furia del Signore delle Maree"] = {
303260,
399069,
},
["Varco della Bizzarria"] = {
303262,
303270,
303273,
},
["Evocazione: Warg della Morte"] = {
303263,
},
["Regno della Bizzarria"] = {
303266,
},
["Visione di Disfatta"] = {
303277,
303431,
303455,
},
["Epurazione a Palle di Fuoco"] = {
303281,
},
["Teletrasporto: Centro dell'Area"] = {
303291,
},
["Freccia con Punta Avvelenata"] = {
303296,
},
["Cava del Cacciatore"] = {
303298,
},
["Furia dell'Oceano"] = {
303302,
303303,
303304,
303305,
},
["Sfera d'Influenza"] = {
303306,
},
["Annullamento Campo Anti-Sconfinamento"] = {
303307,
},
["Taglio di Capelli"] = {
303309,
303323,
303435,
},
["Exiting Mission Area"] = {
303313,
},
["Exiting Mission Area Insta Kill"] = {
303314,
},
["Pittura del Meccafelino"] = {
303315,
},
["Risonanza Intralciante"] = {
303316,
303318,
},
["Guadagno Ricordi"] = {
303317,
304950,
304994,
304995,
307687,
},
["Detonazione Bioelettrica"] = {
303319,
},
["Fodero Cerimoniale Ankoan"] = {
303325,
},
["Scoppio!"] = {
303327,
449859,
449860,
449862,
471711,
1258150,
1258154,
1266340,
1298878,
},
["Impostazione Quantità Valuta"] = {
303329,
303331,
303336,
303337,
303340,
303341,
303354,
303394,
303395,
},
["Alveare"] = {
303330,
},
["Cavi Intrecciati"] = {
303333,
},
["Bocciolo di Mare Fremente"] = {
303334,
},
["8.2 Nazjatar - Week 1 - Horde - Eel Raid Boss - Spawn SOUND [DNT]"] = {
303335,
},
["[DNT] N'Zoth Whispers"] = {
303338,
303434,
304833,
},
["Eleganza"] = {
303346,
373765,
},
["Spine Paralizzanti"] = {
303350,
305191,
},
["Fez"] = {
303352,
},
["Carica Bioelettrica"] = {
303353,
303580,
303583,
303621,
},
["Tesoro dei Mari"] = {
303355,
},
["Frenesia Delirante"] = {
303356,
303584,
},
["Potenziamento Fischietto del Maestro di Volo: Nazjatar"] = {
303357,
},
["Dardo Velenoso"] = {
303358,
303558,
},
["[DNT] Aviana Wind  Missile"] = {
303359,
},
["[DNT] Aviana Wind Missile"] = {
303360,
},
["Lancia Tremante"] = {
303361,
303560,
371853,
371855,
371856,
371857,
371862,
376306,
},
["Esperienza dei Guardiani Liberti"] = {
303362,
},
["Tiro di Spina"] = {
303364,
1266090,
},
["Spruzzo Elettrificato"] = {
303368,
303374,
303379,
303443,
303444,
303446,
},
["Raffica di Dardi Tossici"] = {
303373,
},
["Carica Scatenata"] = {
303376,
303385,
303387,
},
["Richiamo del Guardiano Zannuto"] = {
303377,
},
["Teletrasporto: Confluenza Mareale"] = {
303383,
},
["8.2 Nazjatar - Week 1 - Horde - Eel Raid Boss - Despawn SOUND [DNT]"] = {
303393,
304863,
},
["Minaccia: Uldum"] = {
303402,
},
["Evocazione: Elementale del Gelo"] = {
303405,
},
["Trasporto Azerite Grezza"] = {
303408,
303423,
},
["Esperienza dei Guardiani Ankoan"] = {
303426,
},
["Lancio Azerite Grezza"] = {
303427,
},
["Ritual Complete - Burst (DNT)"] = {
303429,
},
["Minabot 5000"] = {
303442,
},
["Ospite della Regina"] = {
303445,
},
["Make NPCs Neutral to Alliance ForceReact [DNT]"] = {
303452,
},
["Macchinazioni Titaniche"] = {
303457,
},
["Maschera Senza Volto del Temerario"] = {
303459,
313414,
313436,
314714,
},
["[DNT] Shared Health"] = {
303461,
303462,
1232682,
1232683,
1232687,
1282451,
1282452,
},
["Equipaggiamento Armi d'Azerite Instabili"] = {
303464,
},
["Saggezza del Volo"] = {
303466,
},
["Wekemara World Boss - Player Tester"] = {
303477,
303479,
},
["Sottomissione Bruto"] = {
303478,
303481,
},
["Fulmine Guidato"] = {
303482,
303484,
303485,
303495,
},
["Sangue di N'zoth"] = {
303483,
307559,
},
["Water Lightning Visual"] = {
303486,
},
["Folgore Detonante"] = {
303488,
303491,
303498,
},
["Griglia di Junkmatt"] = {
303489,
303490,
303769,
303770,
303785,
},
["Water Channel Visual"] = {
303493,
303494,
},
["Annientamento Macigno"] = {
303497,
},
["Corallo Sanguinario"] = {
303499,
303505,
303520,
444433,
444434,
444435,
444455,
},
["Exit Mine-Bot Vehicle [DNT]"] = {
303507,
},
["[DNT] Caverns of Time Portal Channel"] = {
303508,
},
["Portale per le Caverne del Tempo"] = {
303510,
},
["Kate's Dummy Spell [DNT]"] = {
303514,
},
["Vescicola Oscura"] = {
303523,
303533,
},
["Superpotenziamento"] = {
303525,
},
["[DNT]Summon: Tier 1 Stalker"] = {
303527,
},
["[DNT] Stealth Gauntlet Clean Up"] = {
303528,
},
["Residuo Appiccicoso"] = {
303529,
},
["Prestanza di Azshara"] = {
303531,
303534,
},
["Maree Ruggenti"] = {
303532,
303536,
},
["Perfezione di Azshara"] = {
303535,
},
["Scaltrezza di Azshara"] = {
303537,
},
["[DNT] Mount Acquisition Cover"] = {
303538,
},
["Crudeltà di Azshara"] = {
303539,
},
["Paguro Eremita Stranamente Saggio"] = {
303541,
},
["Correnti Salubri"] = {
303545,
303546,
378056,
},
["[DNT] Drone Hatch Scene"] = {
303547,
},
["[DNT] Honey Bee Hatch Scene"] = {
303548,
},
["[DNT] Queen Hatch Scene"] = {
303549,
},
["Raffica di Dardi di Ghiaccio"] = {
303550,
455093,
},
["[DNT] Teleport + Fade In"] = {
303551,
},
["Utilizzo Serpe"] = {
303555,
},
["Consumo Formaggio"] = {
303557,
},
["Dardo Tremante"] = {
303559,
},
["[UNUSED]Remove Impediment Visual [DNT]"] = {
303561,
},
["Lancia Velenosa"] = {
303562,
1287628,
},
["Evocazione: Ragno del Terrore"] = {
303578,
303751,
},
["Residuo di Sangue"] = {
303589,
303594,
303597,
303682,
},
["Scheda Logica Critica"] = {
303590,
305340,
306402,
306403,
},
["Scheda Logica Rapida"] = {
303592,
305341,
306404,
306405,
},
["Lama Avvolta dall'Ombra"] = {
303593,
303598,
304866,
304867,
},
["Scheda Logica Magistrale"] = {
303595,
305342,
306406,
306407,
},
["Scheda Logica Versatile"] = {
303596,
305343,
306409,
306410,
},
["Cosmetic - Sit + Work on Arm [DNT]"] = {
303599,
},
["Maschera Senza Volto dell'Afflitto"] = {
303600,
313417,
313438,
314717,
},
["Benedizione della Luna"] = {
303601,
303860,
1253825,
},
["Rituale della Luna"] = {
303602,
303721,
},
["Sollecito Finale"] = {
303604,
},
["Arma ad Asta Potenziata"] = {
303605,
303606,
},
["Elementalino Irradiato"] = {
303608,
},
["Anima Persistente"] = {
303614,
303913,
1287105,
},
["Scatola di Razzi"] = {
303615,
},
["Game - Active"] = {
303617,
308616,
},
["Game - Active - Cancel"] = {
303620,
308615,
},
["Migliori Amici"] = {
303624,
303746,
},
["Migliore tra Noi"] = {
303626,
},
["Sidro Oceanico Bioluminescente"] = {
303628,
},
["Oscurità Esplosiva"] = {
303630,
303633,
},
["Lame Infuse di Tempesta"] = {
303677,
303686,
},
["Evocazione Potenziata"] = {
303679,
303681,
},
["[DNT] Statue Effect"] = {
303683,
},
["Riempimento..."] = {
303688,
452896,
452898,
},
["Tornado Crepitante"] = {
303690,
303694,
303729,
},
["[DNT] Awaken"] = {
303691,
},
["Urlo Disumano"] = {
303695,
},
["Alga Gelatinosa Luminosa"] = {
303696,
303698,
303699,
304617,
},
["Learn Azerite Essence"] = {
303703,
},
["[DNT] Rep Delay"] = {
303705,
303708,
303710,
},
["Cosmetic Arcane Cast DNT"] = {
303711,
},
["Trapped Dredger Reward 001"] = {
303715,
},
["Tempesta dell'Eterno"] = {
303718,
303722,
303723,
303724,
303725,
303726,
303731,
303732,
303733,
303734,
303735,
},
["Colpo di Fuoco d'Artificio"] = {
303720,
303859,
},
["Annichilimento Purificante"] = {
303727,
303736,
303742,
303755,
303757,
303760,
},
["Veicolo Serpe"] = {
303730,
},
["Evocazione: Elementale Glaciale"] = {
303738,
303739,
314602,
},
["[DNT] Trigger Ceiling Spears"] = {
303740,
},
["Abbattimento Devastante"] = {
303741,
},
["Cosmetic Siege Sound DNT"] = {
303745,
},
["Sentinella Congelata"] = {
303752,
},
["Balzo Artigliante"] = {
303761,
303762,
303794,
1275900,
1275901,
1275902,
},
["Rimozione Bandiera del Duello"] = {
303763,
},
["Partecipato"] = {
303764,
},
["Fuco Dolcedorso"] = {
303766,
},
["Madre dell'Alveare Dolcedorso"] = {
303767,
},
["Robobanca Corazzata"] = {
303784,
},
["Catapulta"] = {
303789,
},
["[DNT] Ping Tiles"] = {
303790,
303792,
303806,
},
["[DNT] Air Tile Trigger"] = {
303791,
},
["[DNT] Storm Tile Trigger"] = {
303793,
},
["[DNT] Storm Tile Active"] = {
303796,
},
["Detonazione Oppressiva"] = {
303800,
},
["Esercito di Azshara"] = {
303802,
306176,
306177,
},
["Piaga delle Fiamme"] = {
303803,
303805,
303808,
303811,
},
["[DNT] Fire Tile Trigger"] = {
303807,
},
["Aspiratinche - Annullamento"] = {
303809,
},
["Campo d'Oppressione"] = {
303810,
},
["[DNT] Fire Tile Active"] = {
303812,
},
["Void Periodic Visual"] = {
303813,
304331,
},
["[DNT] Air Tile Active"] = {
303815,
},
["Stage 2 Area Trigger Loc 2 Attack [DNT]"] = {
303817,
},
["Water Periodic Visual"] = {
303821,
304329,
},
["Conflitto"] = {
303823,
303892,
303894,
304086,
304088,
304121,
304375,
304720,
304724,
304775,
308986,
},
["Lotta e Conflitto"] = {
303824,
303834,
303835,
303836,
303837,
303868,
303891,
303897,
304014,
304015,
304016,
304017,
304018,
304019,
304020,
304021,
304022,
304023,
305350,
305352,
},
["Scudo Maestoso"] = {
303829,
},
["Pioggia Arcana"] = {
303833,
303879,
303880,
303881,
388884,
388885,
388886,
388887,
388888,
388889,
388895,
388898,
388899,
},
["Rimozione Purificatore"] = {
303839,
},
["Fiasca Alchemica di Cura"] = {
303849,
303851,
},
["Anello degli Amanti Maledetti"] = {
303854,
303855,
304922,
304923,
304924,
304925,
304943,
},
["Conchiglia Abissale"] = {
303856,
303857,
},
["[DNT] Tiles Reset"] = {
303861,
},
["Trappola a Turbine"] = {
303862,
303863,
},
["[DNT] Ping Shandris"] = {
303865,
342915,
342916,
},
["Annullamento Valuta"] = {
303866,
},
["Io Inferiore"] = {
303871,
},
["Odio della Corte"] = {
303872,
303873,
},
["Gelo Insopportabile"] = {
303875,
},
["Tossina Insopportabile"] = {
303876,
},
["Kor'lok, Re degli Ogre"] = {
303877,
},
["Ricompensa Rara Acquistata"] = {
303882,
},
["Flag Tracking Quest [DNT]"] = {
303884,
396944,
397059,
453564,
453565,
455046,
455047,
455048,
455049,
455051,
455053,
455457,
455458,
455459,
455460,
455462,
455463,
469629,
470113,
470121,
470134,
473103,
473104,
473105,
473106,
473107,
473108,
473109,
1215176,
1218654,
1218655,
1218656,
1218657,
1218658,
1218659,
1218660,
1218661,
1218662,
1218663,
1218664,
1218665,
1218666,
1218667,
1234082,
1255976,
1305952,
},
["Nessuna Esperienza / Nessun Bottino"] = {
303887,
},
["Tuono Frantumante"] = {
303888,
},
["Carnivoro del Profondo"] = {
303893,
},
["Arcane Wall [DNT]"] = {
303896,
},
["Tizzone"] = {
303899,
},
["Evocazione: Elementale dell'Orgoglio"] = {
303900,
},
["[DNT] Ping - Secret Stairs Open"] = {
303901,
},
["8.2 Nazjatar - World Boss - Bonus Roll - Ulmath"] = {
303908,
},
["8.2 Nazjatar - World Boss - Bonus Roll - Wekemara"] = {
303910,
},
["8.2 Nazjatar - World Boss - Bonus Roll Prompt"] = {
303912,
303914,
306687,
},
["Uccisione di Algan"] = {
303918,
},
["Difese Anguilettrificate"] = {
303919,
303929,
},
["Oliato"] = {
303924,
},
["Lame della Tempesta"] = {
303935,
303961,
},
["Influenza dello Schiavista"] = {
303937,
303943,
},
["Incubi Condensati"] = {
303939,
303942,
303945,
},
["Turbina della Meccaperfezione"] = {
303947,
},
["Meccaragno"] = {
303948,
},
["Morso della Folgore"] = {
303953,
},
["[DNT] Conversation - Statue Moved"] = {
303959,
},
["[DNT] Conversation - Tile Pressed"] = {
303960,
},
["Perdita di Sanità Mentale"] = {
303964,
314365,
314366,
},
["Incubazione Zoatroide"] = {
303965,
305322,
305338,
},
["Incubazione da Incubo"] = {
303966,
305346,
},
["Ritorno all'Entrata"] = {
303967,
},
["Datemi un Martello"] = {
303968,
},
["Cosmetic [Do Not Translate]"] = {
303983,
303984,
304362,
304364,
304366,
304718,
305031,
305035,
},
["Mappa dell'Ultima Vena del Mondo"] = {
303988,
303989,
},
["Piccola Chiave Meccanica"] = {
303990,
},
["Pittura dell'Aeroscafo"] = {
303991,
},
["Libro dei Liberti"] = {
303994,
},
["Talismano Ankoan Intagliato"] = {
303995,
},
["Azeroth Mini - Cogstar Visual"] = {
303996,
},
["Setacciamento"] = {
303998,
},
["Azeroth Mini - Cogstar Effect"] = {
303999,
},
["Miniatura di Azeroth - Scienza"] = {
304001,
304003,
304004,
},
["Miniatura di Azeroth - Trasformazione Scienza"] = {
304002,
},
["Exit Macaw Check"] = {
304024,
},
["Glifo - Profondità Oscure"] = {
304028,
304029,
304030,
},
["Glifo - Furia Fumante"] = {
304031,
304032,
304033,
},
["Glifo - Onde Gelide"] = {
304034,
304035,
304036,
},
["Pesce Mutante Fermentato"] = {
304037,
},
["Glifo - Api Feroci"] = {
304039,
304042,
},
["Api Feroci"] = {
304041,
},
["Trasformazione Elementale dell'Acqua in Elementale degli Abissi"] = {
304044,
},
["Trasformazione Elementale dell'Acqua in Elementale del Vapore"] = {
304045,
},
["Trasformazione Elementale dell'Acqua in Elementale della Burrasca"] = {
304046,
},
["Lotta"] = {
304055,
304056,
304081,
304089,
304123,
304125,
304533,
305148,
305723,
449319,
},
["Conduttivo"] = {
304063,
},
["Vincolo dei Caduti"] = {
304075,
},
["Prosciugamento Orgoglio"] = {
304087,
},
["Debilitazione di Massa"] = {
304093,
},
["[DNT] Conversation - Underground Door Opened"] = {
304094,
},
["Refresh Revival Vehicle Record"] = {
304099,
},
["[DNT] Conversation - First Door Opened"] = {
304100,
},
["Vescica Piena di Vernice"] = {
304102,
304103,
304104,
},
["Faro dell'Annientamento"] = {
304106,
},
["Autosbarco di Kerpezz"] = {
304107,
},
["Esilio Marino"] = {
304108,
304725,
},
["Vigore Battagliero"] = {
304109,
},
["Pezzo Arrugginito"] = {
304110,
304113,
},
["Vitalità della Battaglia"] = {
304111,
},
["Scintilla degli Elementi"] = {
304112,
},
["Spore Cancrenose"] = {
304114,
},
["Nebbia in Muscoli"] = {
304115,
},
["Combatti-o-Telabatti"] = {
304116,
},
["Cote Avvelenata"] = {
304117,
},
["Trivella d'Estrazione Potenziata"] = {
304118,
},
["Paracolpi"] = {
304119,
},
["Velocità Liquida"] = {
304120,
},
["Epurazione Naturale"] = {
304122,
},
["Medicina d'Erbe"] = {
304126,
},
["Naga Centaur/Council Reuseable Spell 01"] = {
304127,
},
["Naga Centaur/Council Reuseable Spell 03"] = {
304130,
},
["Naga Centaur/Council Reuseable Spell 04"] = {
304131,
},
["Naga Centaur/Council Reuseable Spell 05"] = {
304132,
},
["Naga Centaur/Council Reuseable Spell 06"] = {
304133,
},
["Difensore di Pandaria"] = {
304134,
},
["Naga Centaur/Council Reuseable Spell 07"] = {
304135,
},
["Naga Centaur/Council Reuseable Spell 08"] = {
304136,
},
["Drustvar Dungeon On Path Failing Check"] = {
304138,
},
["Riposo della Natura"] = {
304139,
},
["Naga Centaur/Council Reuseable Spell 11"] = {
304140,
},
["Revendreth Reuseable Spell 01"] = {
304144,
},
["Revendreth Reuseable Spell 02"] = {
304145,
},
["Distintivo dell'Ammazza-Maghi"] = {
304146,
},
["Revendreth Reuseable Spell 03"] = {
304147,
},
["Revendreth Reuseable Spell 04"] = {
304148,
},
["Revendreth Reuseable Spell 05"] = {
304149,
},
["Revendreth Reuseable Spell 06"] = {
304150,
},
["Svolta Magica"] = {
304151,
},
["Revendreth Reuseable Spell 07"] = {
304152,
},
["Revendreth Reuseable Spell 08"] = {
304153,
},
["Revendreth Reuseable Spell 09"] = {
304154,
},
["Revendreth Reuseable Spell 10"] = {
304155,
},
["Revendreth Reuseable Spell 11"] = {
304156,
},
["Revendreth Reuseable Spell 13"] = {
304158,
},
["Revendreth Reuseable Spell 14"] = {
304159,
},
["Conato Disperato"] = {
304165,
},
["[DNT] Conversation - Step 05 Complete"] = {
304174,
},
["Ping MOTHER"] = {
304181,
},
["Botta Feroce"] = {
304182,
},
["Spuntone Arcano"] = {
304186,
},
["Turbinio di Tentacoli"] = {
304205,
304207,
304208,
304232,
304248,
},
["Stormling Spawn Visual"] = {
304210,
},
["See Recap Cutscene [ DNT]"] = {
304220,
305210,
305364,
314460,
},
["Sorso"] = {
304223,
},
["[DNT] Boss Defeat Backup"] = {
304233,
},
["Favore: Grado 1"] = {
304234,
},
["Ricordo delle Profondità"] = {
304237,
304238,
304239,
304272,
304336,
304448,
304449,
304450,
304550,
},
["Distorcimento Realtà"] = {
304241,
},
["Lancia Tossica"] = {
304245,
},
["Mente Alterata"] = {
304246,
},
["Presa Imperitura"] = {
304247,
304325,
},
["Fame Empia"] = {
304249,
},
["[DNT] Clear Quest Highlight"] = {
304250,
},
["Penne del Vuoto"] = {
304251,
},
["Occhio Vigile di Faucisaure"] = {
304252,
},
["Cosmetic Flare"] = {
304257,
432189,
},
["Alga Rinvigorente"] = {
304259,
304261,
},
["Sterminio dei Vivi"] = {
304262,
304270,
304277,
},
["Cosmetic Spirit Chains"] = {
304263,
},
["[DNT] Ping - Engine Activated"] = {
304265,
},
["Sussurri Calmanti"] = {
304274,
},
["Corruzione Impetuosa"] = {
304282,
304285,
304334,
},
["Activate Titan Console - Stand"] = {
304283,
},
["Activate Titan Console - Open, Opened"] = {
304284,
},
["Activate Titan Console - Custom1"] = {
304286,
},
["Activate Titan Console - Close, Closed"] = {
304287,
},
["Activate Titan Console - Custom2"] = {
304288,
},
["Activate Titan Console - Custom3"] = {
304289,
},
["[DNT] Ping - HoA Linked"] = {
304290,
},
["Ossessione di Thrall"] = {
304291,
304293,
},
["Ossessione di Faucisaure"] = {
304292,
304294,
},
["Creazione Corona"] = {
304295,
},
["[DNT] Self Screen Shake"] = {
304296,
},
["Mostra Bastone"] = {
304299,
},
["Teletrasporto: Interno del Tempio della Serpe di Giada"] = {
304304,
},
["Stivali a Piastre del Combattente Prodigioso"] = {
304307,
306086,
306087,
},
["Guanti Lunghi a Piastre del Combattente Prodigioso"] = {
304308,
306084,
306085,
},
["Teletrasporto: Esterno del Tempio della Serpe di Giada"] = {
304309,
},
["[DNT] Entrance Teleport"] = {
304310,
},
["Senza Tempo"] = {
304311,
},
["Gambiere Rinforzate a Piastre del Combattente Prodigioso"] = {
304312,
306082,
306083,
},
["[DNT] Exit Teleport"] = {
304313,
469299,
},
["Scudo del Combattente Prodigioso"] = {
304314,
306310,
306312,
},
["Cintura Foderata a Piastre del Combattente Prodigioso"] = {
304315,
306080,
306081,
},
["Bracciali Foderati a Piastre del Combattente Prodigioso"] = {
304317,
306078,
306079,
},
["Sciabola del Combattente Prodigioso"] = {
304318,
305852,
305853,
},
["Sfondaponte del Combattente Prodigioso"] = {
304320,
305850,
305851,
},
["Lama Incantata del Combattente Prodigioso"] = {
304322,
305848,
305849,
},
["Daga del Combattente Prodigioso"] = {
304323,
305846,
305847,
},
["Arma ad Asta del Combattente Prodigioso"] = {
304324,
305844,
305845,
},
["Canalizzazione del Vuoto Direzionata"] = {
304326,
},
["Stridio Pacificante"] = {
304349,
},
["Fumi Caustici"] = {
304358,
304359,
304360,
},
["Sabbia Scaldata dal Sole"] = {
304369,
},
["Ombroscaglia"] = {
304370,
},
["Simbolo di Gral"] = {
304372,
},
["Set da Cena del Palazzo Eterno"] = {
304373,
},
["Check"] = {
304378,
},
["Conchiglia Senza Visuale"] = {
304380,
},
["[DNT] Credit - Ambush Defeated"] = {
304381,
},
["Compagno Automatron"] = {
304385,
304390,
304407,
304408,
304467,
304468,
},
["Bagno Fluido"] = {
304388,
},
["Bagno di Fuoco"] = {
304392,
},
["Placeholder Cutscene Announce [DNT]"] = {
304393,
},
["Proprietà Perduta"] = {
304394,
},
["Evocazione: Compagno Automatron"] = {
304395,
},
["Area Interdetta"] = {
304396,
},
["Sharas'dal"] = {
304397,
},
["Teletrasporto: Tranciacolle"] = {
304399,
305209,
},
["HK Cosmetics"] = {
304400,
},
["Leone Automatron"] = {
304405,
},
["Pretore"] = {
304411,
},
["Stivaletti di Cuoio del Combattente Prodigioso"] = {
304412,
304413,
304414,
},
["Guanti Lunghi di Cuoio del Combattente Prodigioso"] = {
304415,
304416,
304417,
},
["Gambiere di Cuoio del Combattente Prodigioso"] = {
304418,
304419,
304420,
},
["Cintura Foderata di Cuoio del Combattente Prodigioso"] = {
304421,
304422,
304423,
},
["Bracciali Foderati di Cuoio del Combattente Prodigioso"] = {
304424,
304425,
304426,
},
["Stivaletti di Maglia del Combattente Prodigioso"] = {
304427,
304428,
304429,
},
["Guanti Lunghi di Maglia del Combattente Prodigioso"] = {
304430,
304431,
304432,
},
["Gambiere di Maglia del Combattente Prodigioso"] = {
304433,
304434,
304435,
},
["Cintura Foderata di Maglia del Combattente Prodigioso"] = {
304436,
304437,
304438,
},
["Bracciali Foderati di Maglia del Combattente Prodigioso"] = {
304439,
304440,
304441,
},
["Arco del Combattente Prodigioso"] = {
304442,
304443,
304444,
},
["ForceCast - CustomSpell02"] = {
304445,
},
["Forcecast - Activate Ward - CustomSpell01"] = {
304446,
},
["Fauci d'Idra"] = {
304451,
304453,
},
["[DNT] Enable The Haunting"] = {
304455,
},
["Sputo Viscoso"] = {
304459,
304461,
304462,
},
["Incenerito"] = {
304464,
305034,
305037,
412078,
415465,
425483,
1221036,
1226128,
1227622,
},
["Misuratore di Vita"] = {
304466,
},
["Mastodonte"] = {
304469,
},
["Torre del Carceriere"] = {
304470,
},
["Calderone Rovente"] = {
304474,
},
["Massa d'Anime"] = {
304477,
304478,
},
["Spruzzo Ribollente"] = {
304479,
339930,
},
["Ping [DNT]"] = {
304480,
333076,
333166,
334020,
337358,
339441,
339537,
387537,
388495,
389022,
393613,
393614,
393755,
393920,
393921,
393922,
393923,
393924,
393925,
393926,
393927,
393928,
397743,
398598,
401206,
403277,
405184,
405185,
408825,
409851,
414529,
416875,
419971,
420357,
420583,
420978,
421078,
422802,
437089,
437106,
441241,
443137,
447108,
456301,
458848,
463683,
1223089,
1225148,
1229047,
1237812,
1238019,
1238022,
1243815,
1288035,
},
["Bocciolo d'Alga"] = {
304481,
446430,
},
["Sfinimento Arcano"] = {
304482,
},
["Elementale Baluardo di Alghe"] = {
304494,
304525,
304531,
304535,
},
["Potenziamento d'Ossidiana"] = {
304495,
},
["Trasformazione di Janius"] = {
304497,
},
["Grifone Cavalcabile"] = {
304498,
},
["Quiet Aura [DNT]"] = {
304499,
304742,
},
["Pesce Flaccido"] = {
304502,
},
["Rastrelliera delle Armi degli Zanj'ir"] = {
304504,
},
["Segnale di Pericolo degli Shirakess"] = {
304505,
},
["Waterwall Reaction [DNT]"] = {
304506,
},
["Torrente di Gelo"] = {
304507,
304508,
304509,
304512,
304514,
},
["Ultimo Limo"] = {
304510,
},
["[DNT] Fake Melee"] = {
304513,
304515,
304516,
304517,
},
["Kill Credit: Third Page Found"] = {
304518,
},
["Kill Credit: Second Page Found"] = {
304519,
},
["Kill Credit: First Page Found"] = {
304520,
},
["Cleansing Light Visual 1"] = {
304521,
},
["Mazzafaccia è Vicino"] = {
304522,
},
["Evocazione: Mazzafaccia"] = {
304524,
305960,
312504,
},
["Evocazione: Ciambellano Supremo"] = {
304527,
},
["Ciambellano Supremo è Vicino"] = {
304528,
},
["[DNT] Building"] = {
304536,
},
["Spruzzo di Alghe Marine"] = {
304546,
446409,
},
["Frammento di Sanità Mentale"] = {
304549,
304551,
304552,
313284,
313285,
313305,
313306,
313307,
313315,
313316,
313322,
317892,
317893,
317895,
317913,
},
["Gunker Player Tester"] = {
304554,
304555,
},
["Rigenerazione della Sanità Mentale"] = {
304557,
},
["Luce Purificante Vicina"] = {
304558,
},
["Guanti di Tessuto Mareale Inquietanti"] = {
304559,
},
["Guanti di Tessuto Mareale Esasperanti"] = {
304560,
},
["Guanti di Tessuto Mareale Sinistri"] = {
304561,
},
["Brache di Tessuto Mareale Inquietanti"] = {
304562,
},
["Brache di Tessuto Mareale Esasperanti"] = {
304563,
},
["Brache di Tessuto Mareale Sinistre"] = {
304564,
},
["Mantello di Raso del Combattente Prodigioso"] = {
304565,
304566,
304567,
},
["Stivali di Raso del Combattente Prodigioso"] = {
304568,
304569,
304570,
},
["Mitene di Raso del Combattente Prodigioso"] = {
304571,
304572,
304573,
},
["Pantaloni di Raso del Combattente Prodigioso"] = {
304574,
304575,
304576,
},
["Cintura di Raso del Combattente Prodigioso"] = {
304577,
304578,
304579,
},
["Bracciali di Raso del Combattente Prodigioso"] = {
304580,
304581,
304582,
},
["[DNT] Lightning Strike"] = {
304585,
1266683,
1266685,
1266691,
1266693,
},
["[DNT] Hangin' Out"] = {
304587,
304588,
},
["Utilizzo Carrozza"] = {
304590,
304592,
304977,
304978,
308685,
347864,
},
["[DNT] Event - Intro Scene 01"] = {
304593,
},
["[DNT] Event - Intro Scene 02"] = {
304594,
},
["[DNT] Event - Zan-Tien Scene"] = {
304595,
},
["Scambio Bottino"] = {
304596,
304597,
304598,
},
["[DNT] Event - Dokani Scene"] = {
304599,
},
["[DNT] Event - Baruk Scene"] = {
304600,
},
["[DNT] Event - Rajani Scene"] = {
304601,
},
["Maledizione delle Maree"] = {
304603,
304604,
304605,
304606,
},
["Segnalatore dei Titani"] = {
304610,
304622,
304670,
},
["Maledizione delle Maree: Decadimento"] = {
304611,
},
["Maledizione delle Maree: Pressione"] = {
304612,
},
["[in frantumi] Nexus Oscuro"] = {
304613,
304625,
},
["Maledizione delle Maree: Acqua Scura"] = {
304614,
304619,
},
["Lampada Marina di Sottoluce"] = {
304620,
},
["Respinta in Salvo"] = {
304626,
},
["Disciplina dei Lamaonda"] = {
304627,
304628,
},
["Caccia delle Profondità"] = {
304637,
},
["Utilizzo Ascensore: Livello 05"] = {
304641,
},
["Chiave dell'Ascensore: Livello 10"] = {
304642,
},
["Chiave dell'Ascensore: Livello 15"] = {
304643,
},
["Chiave dell'Ascensore: Livello 20"] = {
304644,
},
["Guscio di Spinaluce"] = {
304660,
},
["Balsamo Fangoso"] = {
304661,
304662,
},
["Melma di Fango"] = {
304663,
},
["Scivolata sulla Melma"] = {
304664,
},
["Scudo Elettroscaglia"] = {
304665,
304666,
},
["Soffio Elettroscaglia"] = {
304667,
},
["Guardia Mareale"] = {
304668,
},
["Prima Pagina di Diario"] = {
304669,
304674,
},
["[DNT] Ping - Rajani Guards Reset"] = {
304671,
},
["Totem del Mare"] = {
304672,
},
["Totem della Tempesta Marina"] = {
304675,
},
["Pulizia Pagine di Diario"] = {
304677,
304695,
},
["[DNT] Phase Exception - Stormspeaker"] = {
304678,
},
["Swim Down [DNT]"] = {
304679,
},
["[DNT] Event - Spawn Ra-den"] = {
304680,
},
["Swim UP [DNT]"] = {
304681,
},
["Cosmetic - Blood Channel"] = {
304682,
304683,
},
["Evocazione: Drago Carnivoro"] = {
304685,
304687,
304688,
304689,
304690,
361078,
},
["Blood Magic Visual"] = {
304686,
},
["Seconda Pagina di Diario"] = {
304691,
},
["Ghiandola Odorosa di Drago Carnivoro"] = {
304692,
},
["Prima e Seconda Pagina di Diario"] = {
304694,
},
["Pinna Alfa"] = {
304696,
},
["Assalto della Conchiglia"] = {
304697,
304698,
},
["Perla dell'Abisso"] = {
304699,
},
["Conoscenza Abissale"] = {
304700,
316286,
376183,
},
["Guscio Tagliente"] = {
304701,
304703,
304705,
304706,
},
["Terza Pagina di Diario"] = {
304702,
},
["Kill Credit: Catacombs Reached"] = {
304704,
},
["Prima, Seconda e Terza Pagina di Diario"] = {
304707,
},
["[DNT] Clean Up Journal Pages"] = {
304708,
},
["Pinne Affilate"] = {
304711,
304712,
},
["Rimozione Punture"] = {
304713,
},
["Goccia Mareale"] = {
304715,
304716,
305271,
305286,
},
["Iridescenza Lucente"] = {
304717,
},
["Passaggio Dimensionale"] = {
304723,
},
["Velocità Sanguinante"] = {
304732,
},
["Fermezza Spirituale"] = {
304734,
},
["Lama dell'Epurazione"] = {
304736,
},
["Rigurgito Preda"] = {
304737,
},
["Sovraccarico Magico"] = {
304738,
},
["Dono dell'Ammazza-Maghi"] = {
304739,
305458,
305460,
310549,
},
["Vendetta di Pandaria"] = {
304740,
},
["Veleno da Caccia Illegale"] = {
304741,
},
["Random 100yd Dummy, 1 Target limit [DNT]"] = {
304743,
},
["Talk [DNT]"] = {
304744,
306804,
352242,
352249,
352251,
397872,
397876,
397910,
397916,
397921,
},
["Ping Anduin to Start RP W/ Genn  [DNT]"] = {
304748,
},
["Orders Credit: Mages [DNT]"] = {
304749,
},
["Orders Credit: Thunder Bluff [DNT]"] = {
304750,
},
["Orders Credit: Rear Gate [DNT]"] = {
304751,
},
["Sudiciume"] = {
304765,
351589,
351591,
351603,
},
["Junkyard Dungeon Hardmode Tester"] = {
304772,
},
["HK enroute to the Hunter-Killer Trash Section"] = {
304773,
},
["See Gates of Orgrimmar Cutscene [ DNT]"] = {
304776,
305254,
305790,
314401,
},
["Statuetta Felina Cristallina"] = {
304777,
304778,
304779,
304780,
304781,
304782,
304783,
304784,
304785,
304786,
},
["Morso Voltaico"] = {
304793,
},
["Schianto della Pietra Marina"] = {
304796,
},
["Defibrillazione Cranica d'Emergenza"] = {
304815,
304816,
317864,
317865,
472161,
},
["Rete di Bolle"] = {
304817,
304823,
304825,
},
["Icore Insanguinato"] = {
304819,
314726,
},
["Modifica"] = {
304824,
389635,
389642,
390128,
390150,
403867,
462835,
464961,
464963,
1250967,
1251644,
1288210,
1300040,
1323439,
},
["Melma Radioattiva"] = {
304826,
},
["Tridente del Gelo"] = {
304827,
},
["Lancio Fissile"] = {
304830,
304832,
304834,
},
["Kill Credit: Blackwing Descent Reached"] = {
304836,
},
["Reazione di Forza 2"] = {
304837,
},
["Emanazione Neutronica"] = {
304838,
304839,
},
["Schianto del Tridente"] = {
304842,
},
["Procedure di Vivificazione"] = {
304844,
},
["Staffe del Rattofauce"] = {
304845,
},
["Procedure di Purificazione"] = {
304846,
},
["Partecipazione alla Battaglia per Nazjatar"] = {
304851,
307930,
},
["Eccezionale Perizia nella Sanitizzazione"] = {
304852,
304853,
312544,
312545,
471497,
},
["Ricerca della M.A.D.R.E."] = {
304854,
},
["RTC EXAMPLE (DNT)"] = {
304857,
},
["Talk to me, goose [DNT]"] = {
304862,
},
["Grido di Trixie ai Personaggi"] = {
304868,
},
["Finale Azshara"] = {
304869,
},
["Inversione: Succhiasangue"] = {
304873,
},
["Inversione: Annegamento"] = {
304876,
},
["Inversione: Terrificato"] = {
304878,
},
["Inversione: Paura della Morte"] = {
304881,
},
["Inversione: Piedi di Piombo"] = {
304883,
},
["Inversione: Desincronizzato"] = {
304884,
311314,
},
["Inversione: Sospettoso"] = {
304885,
},
["Inversione: Confuso"] = {
304891,
},
["Inversione: Trucco dell'Occhio"] = {
304893,
},
["Inversione: Fuga della Mente Debole"] = {
304894,
},
["Radiosità di Azshara"] = {
304895,
},
["Inversione: Esposto"] = {
304896,
},
["Inversione: Mormorio Incontrollato"] = {
304897,
},
["Cella di Animum Vorace"] = {
304898,
304899,
},
["Spedizione Eseguita"] = {
304901,
},
["Sostegno Bentico"] = {
304904,
},
["Bardatura del Segugio Animamorta"] = {
304912,
304914,
304917,
343635,
},
["Bardatura del Cercatore della Fauce"] = {
304915,
304916,
304918,
343632,
},
["Echi di Mardivas"] = {
304927,
},
["Ultimi Respiri"] = {
304931,
},
["Lamento dell'Alta Nobile"] = {
304933,
},
["Rottura Macerie"] = {
304935,
313375,
},
["Apparizione Tormento"] = {
304937,
},
["Sussurri di Azshara"] = {
304939,
},
["Fortezza Oscura"] = {
304942,
335944,
337878,
337879,
356825,
356826,
1282981,
1282982,
},
["Bevuta..."] = {
304944,
},
["Assalto in Caduta"] = {
304948,
304949,
356814,
358871,
},
["Honor Him Ping [ DNT]"] = {
304955,
},
["Fa' la Tua Parte!"] = {
304959,
305601,
},
["Idoneo alle Ricompense"] = {
304966,
},
["Armamenti Caduti"] = {
304970,
335945,
337880,
337881,
355695,
355696,
},
["Rintocco Divino"] = {
304971,
312952,
314594,
326011,
375576,
375609,
440337,
1248644,
1248646,
1248652,
1248655,
1248659,
},
["Sostituzione"] = {
304972,
471222,
},
["Urla del Vuoto"] = {
304975,
304976,
319643,
375767,
393919,
},
["Caverne del Tempo"] = {
304981,
304982,
304983,
304984,
304985,
304986,
304987,
304988,
304989,
453147,
},
["Benvenuto a Revendreth"] = {
304991,
},
["Fascio delle Bruciature Profonde"] = {
304992,
},
["Bruciature Profonde"] = {
304993,
},
["Spezzagelo"] = {
304996,
304997,
305119,
},
["Peridoto della Tempesta Ciclica"] = {
304998,
305000,
},
["Teleport [DNT]"] = {
304999,
305419,
325122,
332558,
332600,
332601,
333648,
336970,
337935,
342355,
343568,
343571,
372850,
372854,
389613,
397458,
397556,
397557,
397558,
397562,
397563,
397564,
400994,
400996,
401459,
404371,
407303,
414939,
423055,
428072,
428074,
435586,
439845,
440318,
440321,
447211,
448076,
451540,
456609,
461614,
472702,
474304,
1217890,
1217892,
1217893,
1217894,
1217898,
1217899,
1217900,
1217901,
1226778,
1230322,
1231183,
1231185,
1231186,
1243859,
1256910,
1257854,
1269488,
1280218,
},
["Trasporto Vaso"] = {
305001,
},
["Iride d'Ombra"] = {
305002,
305003,
},
["Parole di Gloria Incomprensibile"] = {
305004,
},
["Gloria Incomprensibile"] = {
305005,
},
["Pergamena di Elchaver"] = {
305006,
305007,
},
["Pipistrello dell'Ematoma"] = {
305008,
321928,
},
["Ematoma"] = {
305009,
},
["Benedizione della Regina"] = {
305010,
},
["Teletrasporto: Nazjatar"] = {
305017,
305019,
1262375,
1285607,
},
["Play Exit IGC Alliance [DNT]"] = {
305018,
},
["Influenza di N'zoth"] = {
305023,
1215284,
1215285,
},
["Mattarello"] = {
305025,
},
["Cornofurente della Mano d'Argento"] = {
305032,
},
["Water Channel (Cosmetic)"] = {
305033,
},
["Dito della Furia Congelata"] = {
305042,
305043,
308194,
},
["Polvere Fulminante"] = {
305044,
305045,
308195,
352069,
352070,
447396,
},
["Venti Accecanti"] = {
305046,
},
["Antenna della Corruzione"] = {
305047,
305049,
308196,
},
["Raggiola Vigile"] = {
305050,
305051,
},
["Lente di Elchaver"] = {
305052,
305053,
308193,
352072,
352099,
355698,
355699,
},
["Guanto Potente di Yel'shir"] = {
305054,
305055,
305060,
},
["Visione dei Kyrian"] = {
305056,
},
["Richiamo della Prole"] = {
305057,
},
["Anello"] = {
305058,
305059,
305062,
305063,
305064,
305065,
320514,
426965,
},
["Escort Area Trigger"] = {
305061,
},
["Has Data"] = {
305067,
},
["In Sella al Cinghiale Gigante"] = {
305068,
321670,
},
["Caricamento: Teletrasporto Ultrasicuro: Meccagon"] = {
305072,
},
["[DNT] Void Beam"] = {
305076,
},
["Retaggio di Kezan"] = {
305084,
313605,
},
["Nuovo Traguardo"] = {
305086,
305088,
},
["[DNT] \"An End to the End\" - Combat Start Area Trigger"] = {
305087,
},
["Scarica Bioelettrica"] = {
305094,
},
["Pietra del Peccato"] = {
305096,
305924,
},
["[DNT] Generic - Kyrian Channel Directed"] = {
305097,
},
["[DNT] Generic - Kyrian Channel Omni"] = {
305098,
},
["[DNT] Generic - Kyrian Beam Channel"] = {
305099,
},
["[DNT] Generic - Dark Kyrian Channel Omni"] = {
305100,
},
["Rarità di Nazjatar"] = {
305101,
},
["[DNT] Generic - Dark Kyrian Channel Directed"] = {
305102,
},
["[DNT] Generic - Dark Kyrian Beam Channel"] = {
305103,
},
["Statua di Denathrius"] = {
305104,
},
["Volo in Alto"] = {
305110,
},
["Stabilizzatore Mentale Sincronizzato"] = {
305111,
305118,
318307,
472166,
},
["Potenziamento Bentico"] = {
305120,
305121,
},
["Trans-Mogu-Rificatore"] = {
305123,
},
["Carapace Indurito dall'Azerite"] = {
305141,
},
["[DNT] Ping Shadow-Pan Bomb"] = {
305144,
},
["Lucidità Portatile"] = {
305146,
},
["Munizioni degli Shandaren"] = {
305149,
305150,
},
["Globo della Rigenerazione della Sanità Mentale"] = {
305152,
307870,
308040,
308064,
308088,
314952,
314955,
},
["Copia"] = {
305156,
305158,
337615,
},
["Corsa Divertente"] = {
305157,
305173,
305175,
},
["Caricamento: Granata di Scarti"] = {
305160,
},
["Scavaterra"] = {
305162,
428572,
429842,
459681,
459682,
1221339,
},
["Cannon Blast (DNT)"] = {
305163,
305164,
},
["Global - Failure Message - Not In Combat [DNT]"] = {
305165,
},
["Global - Failure Message - Not Right Now [DNT]"] = {
305166,
},
["Bastone dell'Intuito del Combattente Prodigioso"] = {
305168,
305170,
305171,
},
["Pratica Comportamento Sperimentale"] = {
305169,
},
["Speak with Baine Credit [DNT]"] = {
305176,
},
["Onore a Faucisaure"] = {
305181,
306700,
},
["Serpe Nera di N'zoth"] = {
305182,
},
["Follia: Allucinazioni"] = {
305189,
},
["[DNT] Orange Paint Filled Bladder"] = {
305193,
},
["[DNT] Green Paint Filled Bladder"] = {
305194,
},
["[DNT] Blue Paint Filled Bladder"] = {
305195,
},
["Salta Lezione Amico"] = {
305199,
},
["[DNT] Credit - Vil'Thik War Wagon"] = {
305201,
},
["[DNT] Destroyed"] = {
305202,
305257,
309347,
347769,
403951,
},
["[DNT] Light Damage"] = {
305203,
},
["Cavalcatura Aquilone di Chen"] = {
305206,
},
["[DNT] Medium Damage"] = {
305208,
},
["[DNT] Heavy Damage"] = {
305211,
},
["Carica Azzurra"] = {
305213,
},
["Carica Scarlatta"] = {
305214,
},
["Carica Viridiana"] = {
305217,
},
["Carica d'Ametista"] = {
305218,
},
["Ciambellano è Vicino"] = {
305223,
305224,
},
["Campana dell'Umiltà"] = {
305228,
305357,
},
["Viverna per Orgrimmar"] = {
305234,
},
["[DNT] Credit: Egg Chamber"] = {
305235,
},
["Placeholder Clientscene Announce [DNT]"] = {
305255,
},
["Cupola di Protezione"] = {
305259,
},
["Autorità del Custode"] = {
305266,
305309,
},
["[DNT] Egg Chamber Tracker"] = {
305267,
},
["[DNT] Check Egg Chambers"] = {
305268,
},
["Gabbia d'Anime Intascata"] = {
305269,
},
["[DNT] Credit: Objective 02"] = {
305272,
},
["Fiala di Potenziale Perduto"] = {
305273,
},
["Armamenti Oscuri"] = {
305274,
305276,
},
["Uccisione Bentica"] = {
305275,
},
["Ceneri Senzafiamma"] = {
305277,
},
["Talismano di Alavitrea"] = {
305282,
305284,
356920,
356921,
},
["Mestolo di Medulla"] = {
305287,
},
["Protezione Scheletrica"] = {
305288,
305289,
308198,
},
["Accordo del Prigioniero"] = {
305293,
305295,
},
["Muta d'Orgoglio"] = {
305294,
},
["Ritorno all'Umiltà"] = {
305300,
306368,
},
["Lanciafiamme degli Shandaren"] = {
305301,
},
["Raccolta Anima"] = {
305306,
305311,
305312,
},
["Borsellino dell'Alienatore"] = {
305308,
331668,
331669,
331670,
331671,
},
["Teletrasporto Sicuro alla Barca"] = {
305310,
},
["Speed Limit [DNT]"] = {
305317,
},
["NPE - Alliance - General Aura"] = {
305324,
},
["Viaggio verso Pattumia"] = {
305325,
306977,
},
["Mardivas"] = {
305333,
305370,
},
["Apparizione Vuoto"] = {
305344,
},
["Taglio d'Onda"] = {
305348,
456302,
},
["Tridente del Veleno"] = {
305349,
},
["Open Sea (DNT)"] = {
305351,
327210,
},
["[DNT] Sleeping Bat"] = {
305358,
},
["Formazione Pietra"] = {
305363,
},
["[DNT][UNUSED]PH Ping"] = {
305374,
},
["Grido Orripilante"] = {
305378,
402772,
},
["Destabilizzazione Sperimentale"] = {
305380,
305381,
305385,
312620,
312621,
472261,
472263,
472264,
1215082,
},
["Placcatura Rimossa"] = {
305393,
},
["Speak with Eitrigg Credit [DNT]"] = {
305396,
305423,
},
["Speak with Gallywix Credit [DNT]"] = {
305397,
},
["Speak with Overlord G Credit [DNT]"] = {
305398,
},
["Guida Cavalluccio Marino"] = {
305400,
305402,
},
["Impossibile Volare"] = {
305407,
},
["Effetti della Morte di Meccatork"] = {
305412,
},
["Light Fog + Rain (DNT)"] = {
305416,
},
["Medium Fog + Rain (DNT)"] = {
305418,
305420,
},
["Heavy Fog + Rain (DNT)"] = {
305421,
305422,
},
["Ship Crash (DNT)"] = {
305425,
325131,
344881,
344882,
346797,
346799,
347654,
},
["Eitrigg Defeated Credit [DNT]"] = {
305426,
},
["Boss Emerge [DNT]"] = {
305430,
465367,
},
["Fuoco di Cannone dei Mogu"] = {
305437,
305440,
305444,
},
["You Were Warned"] = {
305442,
305443,
},
["Knocked Down (DNT)"] = {
305445,
344889,
},
["Crashed On Island (DNT)"] = {
305446,
325133,
},
["Creatura - Impostazione Mana al 10%"] = {
305448,
},
["Tracciamento Anima"] = {
305453,
305465,
305514,
305517,
305521,
305526,
305664,
306693,
},
["Occhi Striscianti"] = {
305457,
305459,
305461,
305495,
},
["Occhio Insidioso"] = {
305463,
},
["Ping Chamberlain"] = {
305466,
},
["Bagliore Blu del Giardino"] = {
305467,
},
["Utilizzo Aquilone di Chen"] = {
305468,
},
["Segnalatore Titanico"] = {
305470,
},
["Stormwraith Spawn Visual [DNT]"] = {
305474,
},
["Escort - Visibility and Conversation"] = {
305477,
},
["Moneta Galleggiante"] = {
305482,
},
["Ping Fire Bunnies"] = {
305486,
},
["Reclutamento Varlassen"] = {
305487,
},
["Occupante dell'Anfratto"] = {
305491,
},
["Mantenimento Guardiano: Cacciapaura"] = {
305492,
305493,
},
["Evocazione: Eitrigg/Orco Catturato"] = {
305502,
},
["Speak with Eitrigg Credit and Defect! [DNT]"] = {
305505,
},
["Totem Destroyed (DNT)"] = {
305507,
},
["Cosmetic - Fire + Smoke Trail"] = {
305508,
403916,
468393,
},
["Indagine..."] = {
305512,
305516,
305667,
310140,
463465,
},
["Necrotic Ritual (DNT)"] = {
305513,
319128,
319136,
},
["Liberazione Yak"] = {
305519,
},
["Riding Scout O Matic 500 (DNT)"] = {
305522,
305523,
},
["Interruzione Tracciamento Anima"] = {
305527,
},
["Speak with Genn Credit [DNT]"] = {
305530,
},
["Switch to Seat 2, Trigger Event (DNT)"] = {
305532,
},
["Spostamento sul Sedile 1"] = {
305533,
},
["Raccolta Barili di Triplo Malto"] = {
305535,
306544,
},
["Kill Credit - End Personal Phase"] = {
305540,
},
["Sparizione Fase"] = {
305545,
},
["Controllo Posizione"] = {
305546,
305552,
305553,
305814,
305816,
305864,
306261,
306263,
306266,
306269,
307473,
322413,
345291,
354170,
421005,
421007,
421050,
421051,
421053,
1252946,
},
["Evocazione: Yak - Triplo Malto"] = {
305547,
},
["Sparizione Roboesploratore"] = {
305548,
},
["Effetti di Azshara"] = {
305550,
},
["Perdita Controllo"] = {
305554,
305780,
350191,
350193,
350197,
421039,
421040,
},
["Difesa della Balista"] = {
305555,
},
["Ping Vehicle (DNT)"] = {
305559,
352183,
376665,
},
["Control Location - Attacker Ping"] = {
305560,
},
["Dummy 1"] = {
305563,
},
["Dummy 2"] = {
305564,
},
["Barili sullo Yak"] = {
305565,
305581,
305582,
305583,
305593,
305594,
305595,
305767,
},
["Placeholder RTC"] = {
305566,
306388,
},
["Avvio Portale del Vuoto"] = {
305569,
},
["Missile Necrotico"] = {
305573,
},
["Evocazione: Myska"] = {
305574,
},
["Campo Rituale"] = {
305575,
314297,
1307919,
},
["Scelta Portale Globo"] = {
305577,
},
["Evocazione: Globo del Vuoto"] = {
305579,
312603,
},
["Creazione Vedovia"] = {
305580,
},
["[DNT] Training Lightblade Tracker"] = {
305585,
},
["Raccolta Barili di Pinta Errante"] = {
305586,
306551,
},
["[DNT] Check Training Lightblades"] = {
305587,
},
["Raccolta Barili di Sorso Dorato"] = {
305588,
306639,
},
["Evocazione: Yak - Pinta Errante"] = {
305590,
},
["Evocazione: Yak - Sorso Dorato"] = {
305591,
},
["Tecnostruzzo di Meccagon"] = {
305592,
},
["Viaggio verso la Costa Selvaggia"] = {
305598,
},
["Colpo di Chiusura"] = {
305600,
},
["Scelta Portale Bersaglio"] = {
305605,
},
["Gooooooooooooooooool!!!"] = {
305607,
},
["Dispersione Necrotica"] = {
305622,
},
["Levitazione Seme"] = {
305623,
},
["Manifestazione Oscura"] = {
305625,
308903,
308904,
308908,
312111,
312117,
312125,
},
["Ali Nere"] = {
305663,
},
["Congedo Ammiraglio Garrick"] = {
305666,
},
["Ordigno Esplosivo"] = {
305672,
305674,
305708,
305717,
305718,
312119,
312121,
312260,
},
["Tarragrue Warning A"] = {
305673,
},
["Egida Oscura"] = {
305675,
},
["Tarragrue Warning B"] = {
305677,
},
["Tarragrue Warning C"] = {
305678,
},
["Sfiato del Gelo"] = {
305680,
},
["Trigger Chatty Citizens [ DNT]"] = {
305685,
310030,
310040,
},
["Kill Credit: Bolt of Cloth Found"] = {
305688,
},
["Kill Credit: Old Gods Book Found"] = {
305689,
},
["Freccia Su"] = {
305691,
},
["Giro delle Pietre del Peccato 001"] = {
305695,
},
["Rimozione Giro delle Pietre del Peccato"] = {
305696,
305704,
},
["Giro delle Pietre del Peccato 002"] = {
305700,
},
["Trigger Eitrigg go stand captive [ DNT]"] = {
305702,
},
["Giro delle Pietre del Peccato 003"] = {
305705,
},
["Giro delle Pietre del Peccato 004"] = {
305707,
},
["Cancel Tied up Aura [ DNT]"] = {
305709,
},
["Ping Nathanos for Rp exit  [DNT]"] = {
305711,
},
["Generale Draven"] = {
305713,
305714,
305715,
},
["Ridimensionamento"] = {
305716,
313269,
325345,
325346,
},
["Colpo Ridimensionante"] = {
305721,
305724,
305742,
},
["Frantumazione d'Ossidiana"] = {
305722,
314909,
314911,
315098,
},
["[INTERNAL, DNT] Mana Plus"] = {
305725,
},
["[INTERNAL, DNT] Mana Minus"] = {
305726,
},
["Attivazione Sfiato del Gelo"] = {
305728,
},
["Attivazione Sfiato della Fiamma"] = {
305733,
},
["Annullamento Attacco Automatico"] = {
305739,
305740,
308613,
320724,
320732,
354295,
355796,
390757,
390761,
471484,
},
["Orientamento"] = {
305745,
305746,
305748,
},
["Summon Lindie Springstock Guardian (DNT)"] = {
305750,
},
["Giavellotto della Giustizia"] = {
305752,
},
["Trasporto Giavellotto"] = {
305753,
324308,
},
["Ping Lindie (DNT)"] = {
305754,
},
["Lindie Desummon (DNT)"] = {
305756,
},
["Occhio del Carceriere"] = {
305760,
315525,
334745,
336355,
347216,
348254,
348782,
348783,
351068,
},
["Creazione Torcia della Veglia"] = {
305761,
},
["Loyalist Override Aura [DNT]"] = {
305763,
},
["Creazione Bocciolo di Morte"] = {
305764,
},
["Vicino al Bordo del Ponte"] = {
305770,
},
["Ambizione"] = {
305772,
},
["Summon Darkmaul Plains Questgivers (DNT)"] = {
305776,
305777,
305778,
305779,
},
["Utilizzo Yak"] = {
305782,
305819,
305927,
},
["Test Sound Frostbolt [DNT]"] = {
305783,
},
["Stivali di Cuoio Riesumato Esasperanti"] = {
305795,
},
["Stivali di Cuoio Riesumato Inquietanti"] = {
305796,
},
["Gambiere di Cuoio Riesumato Esasperanti"] = {
305798,
},
["Gambiere di Cuoio Riesumato Sinistre"] = {
305799,
},
["Gambali di Scagliarupe Inquietanti"] = {
305800,
},
["Stivali di Scagliarupe Sinistri"] = {
305801,
},
["Stivali di Scagliarupe Esasperanti"] = {
305802,
},
["Stivali di Scagliarupe Inquietanti"] = {
305803,
},
["Gambiere di Cuoio Riesumato Inquietanti"] = {
305804,
},
["Stivali di Cuoio Riesumato Sinistri"] = {
305805,
},
["Gambali di Scagliarupe Esasperanti"] = {
305806,
},
["Gambali di Scagliarupe Sinistri"] = {
305807,
},
["Giù a Sud"] = {
305808,
305811,
},
["Giù a Nord"] = {
305809,
},
["Corsa Meridionale"] = {
305812,
},
["South Reverse Cast"] = {
305813,
},
["Boar Charge Convo (DNT)"] = {
305815,
},
["Cancel Riding Yak"] = {
305821,
305906,
305929,
306173,
},
["Guardamorte Necrotico"] = {
305824,
305825,
305828,
305829,
305854,
306200,
},
["Cancel All Skeletal Army Spells (DNT)"] = {
305830,
},
["Echelon's Watchful Gaze [DNT]"] = {
305831,
},
["[DNT] Solar Beam"] = {
305834,
305878,
315386,
},
["Cinturone di Osmenite Sinistro"] = {
305838,
},
["Cinturone di Osmenite Esasperante"] = {
305839,
},
["Cinturone di Osmenite Inquietante"] = {
305840,
},
["Gambali Foderati di Osmenite Sinistri"] = {
305841,
},
["Gambali Foderati di Osmenite Esasperanti"] = {
305842,
},
["Gambali Foderati di Osmenite Inquietanti"] = {
305843,
},
["Distruttore di Tempestacciaio del Combattente Prodigioso"] = {
305858,
305859,
305860,
},
["Ricombinatore del Combattente Prodigioso"] = {
305861,
305862,
305863,
},
["[DNT] Floating Journal"] = {
305865,
},
["Spazzata del Favo"] = {
305867,
},
["[DNT] Solar Rays"] = {
305868,
},
["[DNT] Empowered"] = {
305869,
1240049,
1240050,
},
["Statue Visual"] = {
305871,
316415,
},
["Fluido Viscerale"] = {
305872,
305875,
305892,
},
["[DNT] Ping Mirror Controller"] = {
305874,
},
["Control Location - Slow Remove"] = {
305876,
},
["Pelo Mieloso"] = {
305877,
},
["[DNT] In Trigger"] = {
305879,
},
["[DNT] Lens Tracker"] = {
305883,
},
["[DNT] Objective Credit"] = {
305884,
306180,
306201,
307356,
307544,
307958,
308039,
308301,
312844,
312999,
313022,
313029,
313156,
313225,
313243,
313466,
313520,
313540,
314015,
314034,
314072,
314094,
314192,
315456,
315461,
315464,
315625,
315665,
315728,
316946,
317318,
317371,
317470,
317520,
317560,
317689,
321158,
},
["Chiusura Arcana"] = {
305885,
},
["Reunion (DNT)"] = {
305893,
326678,
},
["Reverse Cast Ride Seat 7"] = {
305895,
319663,
},
["[DNT] Credit - Statue Pushed"] = {
305896,
306903,
},
["Evocazione: Drog"] = {
305899,
},
["Dragatori Vicini"] = {
305903,
},
["Estrazione Punti"] = {
305904,
},
["Urto di Rango"] = {
305914,
},
["[DNT] Buried"] = {
305923,
305965,
305967,
305986,
315349,
},
["Reverse Cast: Ride Aura"] = {
305925,
},
["[DNT] Summon Amathet Healer"] = {
305931,
},
["[DNT] Summon Amathet Melee"] = {
305932,
},
["[DNT] Summon Amathet Paladin"] = {
305933,
},
["Accorgimento Smaltimento ad Alta Temperatura"] = {
305935,
},
["Scettro Magico del Combattente Prodigioso"] = {
305936,
305937,
305938,
},
["[DNT] Death Effect"] = {
305939,
},
["Visori Meccanici Fondamentali"] = {
305940,
},
["Visori Meccanici Superiori"] = {
305941,
},
["Visori Meccanici A-N0M-A-L1"] = {
305942,
},
["Occhiali Sintetici Fondamentali"] = {
305943,
},
["Occhiali Sintetici Superiori"] = {
305944,
},
["Occhiali Sintetici A-N0M-A-L1"] = {
305945,
},
["Lenti Ortogonali Fondamentali"] = {
305946,
},
["Lenti Ortogonali Superiori"] = {
305947,
},
["Lenti Ortogonali A-N0M-A-L3"] = {
305948,
},
["Bifocali Bioniche Fondamentali"] = {
305949,
},
["Bifocali Bioniche Superiori"] = {
305950,
},
["Bifocali Bioniche A-N0M-A-L3"] = {
305951,
},
["Teschio Intagliato del Combattente Prodigioso"] = {
305952,
305953,
305954,
},
["Ping Chen to Ride Yak"] = {
305955,
},
["Ping Li Li to Ride Yak"] = {
305956,
},
["Tell Summons to Mount"] = {
305957,
},
["Evocazione: Squartacus"] = {
305962,
318642,
},
["Lancio Birra"] = {
305963,
469694,
469695,
},
["Frantumazione Birraria"] = {
305964,
306599,
},
["Zona di Volo Interdetta!"] = {
305969,
},
["Autorizzazione a Volare"] = {
305970,
},
["Immagine Speculare Informatore Spiato Bersaglio"] = {
305972,
305998,
305999,
},
["Vergogna! Vergogna! Vergogna!"] = {
305973,
},
["Vignette Triggered Conversation"] = {
305976,
305984,
305985,
306003,
306073,
},
["Rimozione Dragatori Vicini"] = {
305979,
},
["Anello dell'Occhio del Leviatano Impareggiabile"] = {
305980,
},
["Anello dell'Occhio del Leviatano Risvegliato"] = {
305981,
},
["Anello dell'Occhio del Leviatano Indomabile"] = {
305982,
},
["Ping Dredgers"] = {
305983,
},
["Predica dell'Accusatore"] = {
305987,
305988,
},
["Ping Dredgers 02"] = {
305989,
},
["Eavesdrop Target Visual"] = {
305990,
},
["Pietra Alchemica Impareggiabile"] = {
305992,
},
["Pietra Alchemica Risvegliata"] = {
305993,
},
["Pietra Alchemica Indomabile"] = {
305994,
},
["Trap Visuals"] = {
306002,
},
["Ping: Honored Fearstalkers"] = {
306006,
},
["[DNT] Ping Gems"] = {
306024,
},
["[DNT] Activated"] = {
306025,
},
["[DNT] Gem Visual"] = {
306027,
},
["Sputo di Miele"] = {
306028,
448067,
},
["Lettura Pietra del Peccato"] = {
306069,
306246,
306248,
306250,
306251,
310270,
310276,
310282,
310287,
310294,
310301,
310307,
319046,
319050,
},
["Servitori Caduti: Inquisitore Gnshal"] = {
306075,
},
["Servitori Caduti: Rexxar"] = {
306076,
},
["Debito Non Pagato"] = {
306077,
},
["NPC Hide (DNT)"] = {
306088,
306122,
},
["NPC Cancel Hide (DNT)"] = {
306089,
306123,
306155,
},
["Materiali di Distruzione"] = {
306091,
},
["Richiamo di Vita"] = {
306092,
},
["Torment Visuals"] = {
306093,
},
["[DNT] Launch Quest"] = {
306094,
442338,
442351,
442354,
443365,
443367,
443368,
469570,
469571,
470001,
470002,
470003,
1228253,
1228255,
1228256,
1228257,
1228258,
1228259,
1228385,
1228387,
1228388,
1228389,
1228390,
1228391,
1228392,
1228393,
1228394,
1228395,
1228396,
1228397,
1228398,
1228399,
1228400,
1228401,
1228402,
1228403,
1228404,
1228405,
1228406,
1228407,
1228408,
1228409,
1228410,
1228411,
1228412,
1228413,
1228414,
1228415,
1228416,
1228417,
1228418,
1228419,
1228420,
1228421,
1228422,
1228423,
1228424,
1228425,
1228426,
1228427,
1228428,
1229085,
1229086,
1229087,
1229088,
1229089,
1229090,
1229091,
1229092,
1229093,
1229094,
1229095,
1229096,
1229097,
1229098,
1229099,
1229100,
1229101,
1229102,
1229103,
1229104,
1229105,
1229106,
1229107,
1229108,
1229109,
1229110,
1229111,
1229112,
1229113,
1229250,
1229251,
1229252,
1229253,
1229254,
1229257,
1229273,
1229277,
1229349,
1229351,
1229356,
1229357,
1229358,
1229359,
1229360,
1229361,
1235856,
1242651,
1242652,
1242653,
1242655,
1242656,
1242657,
1242658,
1242659,
1242660,
1242661,
1242663,
1252969,
1252970,
1252971,
1252972,
1301556,
1301557,
1301558,
1310048,
1310049,
1310050,
1310057,
1310063,
1310066,
1310067,
1310068,
1310069,
1318528,
1318530,
1318531,
1318533,
1318534,
1326877,
},
["Receive Necrotic Gems (DNT)"] = {
306096,
},
["Cleansing Light Visual 2"] = {
306098,
},
["Cleansing Light Visual 3"] = {
306099,
},
["Zephyr State (DNT)"] = {
306102,
},
["Tiro Inevitabile"] = {
306106,
},
["Ride Austin Huxworth (DNT)"] = {
306112,
},
["Riding Austin Huxworth (DNT)"] = {
306113,
},
["Cancel Austin Huxworth Vehicle (DNT)"] = {
306116,
},
["Mutazione Infetta"] = {
306121,
306775,
},
["Corpse Run Effect"] = {
306124,
},
["Scorta Aspirante"] = {
306130,
},
["Corazzatura Personale X-52"] = {
306131,
307174,
313293,
313300,
313421,
313633,
313728,
},
["Kill Credit: Mogu Armies Surveyed"] = {
306134,
},
["Summon Meredy Huntswell (DNT)"] = {
306143,
},
["[DNT] Hauling"] = {
306144,
},
["Summon Austin Huxworth (DNT)"] = {
306145,
},
["[DNT] Check Gems"] = {
306147,
},
["[DNT] Scout Assignment"] = {
306148,
},
["Viverna per Tranciacolle"] = {
306151,
},
["Attivazione Prova D"] = {
306157,
},
["Incontro con Denathrius"] = {
306159,
315617,
},
["Luce Rianimante"] = {
306161,
},
["Raggio del Risveglio"] = {
306162,
},
["Ghoul Attack (DNT)"] = {
306166,
},
["Remove Weapons (DNT)"] = {
306167,
},
["Estrazione del Vuoto"] = {
306168,
472764,
1322632,
},
["Ritorno alla Porta"] = {
306170,
306182,
306185,
},
["Evocazione: Magni"] = {
306171,
306172,
},
["Osservazione Conversazione"] = {
306174,
306607,
},
["I Have a Rider"] = {
306178,
},
["[DNT] Crystal Tracker"] = {
306179,
},
["Aura della Pressione"] = {
306181,
},
["Esplosione di Vuoto"] = {
306184,
426458,
426461,
426463,
426466,
447019,
1231933,
1231934,
},
["Trasporto della Mente Perduta"] = {
306186,
},
["[DNT] Credit - Power Crystal"] = {
306189,
},
["Ululato di Dolore"] = {
306199,
},
["Potere"] = {
306206,
},
["Anatema degli Orgogliosi"] = {
306210,
306213,
307352,
},
["Teletrasporto al Forziere Bonus"] = {
306212,
306215,
306221,
306239,
},
["In viaggio"] = {
306217,
},
["Ritorno in Vita"] = {
306218,
306232,
306237,
306244,
341279,
},
["Follia: Guasto Critico"] = {
306220,
},
["Guasto Critico"] = {
306222,
},
["Passaggio per le Terretetre"] = {
306223,
306233,
306238,
306245,
341278,
},
["Introduzione Conversazione con Irathion"] = {
306227,
},
["[DNT] Ping Prisoner"] = {
306235,
316382,
316933,
},
["Follia: Piedi Bruciati"] = {
306241,
},
["Vicinanza Inquisitore Sorin"] = {
306252,
},
["Vicinanza Inquisitore Petre"] = {
306253,
},
["Vicinanza Inquisitrice Otilia"] = {
306254,
},
["Piedi Bruciati"] = {
306255,
306275,
313963,
315385,
},
["Carica del Ciambellano nella Cattedrale"] = {
306262,
},
["[DNT] Barking"] = {
306264,
306265,
},
["Volo Veloce del Ciambellano Supremo"] = {
306267,
},
["[DNT] Prisoner Tracker"] = {
306270,
},
["[DNT] Spawn Boss"] = {
306271,
306558,
336120,
336130,
336131,
345707,
345708,
346457,
},
["Control Location - Boss Spawn"] = {
306274,
},
["[DNT] Kill Credit: Anima Collector 2"] = {
306276,
},
["Scrollamento Polline"] = {
306277,
306278,
},
["Esposizione all'Instabilità"] = {
306279,
},
["Ragnatela Vischiosa"] = {
306280,
},
["Lightning Bolt (DNT)"] = {
306285,
},
["Teletrasporto: Accusatrice in Volo nella Cattedrale"] = {
306286,
},
["Rituale Proibito"] = {
306290,
440306,
440324,
440326,
440606,
440679,
440680,
440754,
440913,
440914,
442238,
442239,
442253,
454778,
1282570,
1291717,
1291719,
1291720,
1291776,
1291866,
1291902,
1291903,
1292868,
1292871,
},
["[DNT] Kill Credit: Anima Collector 3"] = {
306291,
},
["[DNT] Kill Credit: Anima Collector 1"] = {
306292,
347626,
},
["Mana Proibito"] = {
306293,
306295,
306296,
306301,
310611,
312367,
315305,
315306,
},
["Rimozione Evacuazione"] = {
306297,
},
["Annullamento Cambiamento di Fase"] = {
306302,
},
["Rituale dell'Accusatrice"] = {
306303,
},
["Ravenous Soul Creature Cosmetics"] = {
306307,
},
["Soul Flay Invisiblity Cosmetic"] = {
306309,
312233,
},
["Globo d'Animateria"] = {
306316,
306318,
320582,
},
["Dardo di Potere"] = {
306317,
308959,
308961,
309415,
319682,
327940,
331526,
345389,
345626,
345896,
},
["Ping: Huntmaster Banefist"] = {
306320,
},
["Veleno di Ragno delle Botole"] = {
306321,
},
["Beam Visual"] = {
306326,
306331,
306332,
306333,
310554,
356005,
},
["Scorta Accusatore"] = {
306329,
306330,
},
["Accuser Trap Visuals [DNT]"] = {
306335,
},
["See Sylvanas RTC Cutscene [ DNT]"] = {
306343,
},
["Summon Area Trigger"] = {
306345,
307889,
308696,
308697,
308698,
308699,
308700,
308701,
340777,
375272,
},
["Estrazione d'Animum"] = {
306346,
321250,
321254,
},
["Knockback Hint (DNT)"] = {
306357,
377541,
},
["Cancel: Escorting the Accuser"] = {
306367,
},
["Evocazione: Creatura Rianimata Decerebrata"] = {
306369,
},
["Follia: Avventato"] = {
306370,
},
["Infusione d'Animateria"] = {
306373,
306416,
306490,
306492,
},
["Accusatrice Consegnata"] = {
306376,
},
["Estrazione Animum"] = {
306378,
323368,
323973,
323978,
323980,
328806,
328813,
328825,
328979,
},
["Cancel: Accuser Trap Visuals"] = {
306379,
},
["Fine dell'Animateria"] = {
306382,
},
["Ambient Pedestal Ping"] = {
306385,
},
["Magia Consumata"] = {
306386,
306387,
},
["Generic - Eject All Player Passengers"] = {
306390,
},
["Evocazione: Creatura Rianimata Furiosa"] = {
306401,
},
["OLD AURA [DNT]"] = {
306411,
},
["Follia: Desincronizzato"] = {
306413,
},
["Razor Hill Army Client Scene Aura"] = {
306414,
},
["Alla Gogna"] = {
306415,
306428,
306429,
306430,
310367,
310368,
310369,
310370,
310371,
310372,
310373,
319045,
319048,
319051,
319816,
},
["Bound (DNT)"] = {
306417,
319104,
319171,
},
["Aperto"] = {
306420,
},
["Ringhiatore dei Lupi Bianchi"] = {
306421,
},
["Evocazione: Creatura Rianimata Disorientata"] = {
306422,
306518,
306561,
},
["Iena della Carovana"] = {
306423,
},
["[DNT] Start Conversation"] = {
306425,
331128,
331135,
331137,
331139,
332190,
347358,
362031,
363071,
369321,
372698,
374901,
382642,
391879,
398263,
401995,
407109,
408409,
420595,
422647,
422825,
431071,
431072,
431073,
431074,
431355,
432435,
433120,
433866,
433924,
434468,
434775,
439176,
446076,
448538,
448540,
450350,
450368,
470496,
473082,
1214527,
1223025,
1223102,
1226580,
1226699,
1226713,
1226716,
1226726,
1226826,
1227647,
1234268,
1235296,
1235759,
1237367,
1237657,
1238934,
1239246,
1239253,
1240139,
1242451,
1244545,
1245753,
1245754,
1248846,
1258487,
1285710,
1285761,
1285771,
1285782,
1285789,
1285796,
1285814,
1285831,
1285832,
1285841,
1285843,
1285848,
1291489,
1294013,
1295005,
1316380,
1317522,
1317523,
1317524,
1317525,
1317526,
1317527,
1317529,
1317530,
1317531,
1317532,
1317533,
1317534,
1317535,
1317536,
1317537,
1317538,
1317539,
1317571,
1317573,
1317575,
1317576,
1317577,
},
["Caramella Eterea"] = {
306426,
},
["Nuovonome dell'Animateria"] = {
306437,
},
["Guida dei Perduti"] = {
306439,
306460,
306461,
306462,
},
["Meet with Sylvanas Credit [DNT]"] = {
306444,
},
["Lancio Alveare"] = {
306445,
},
["Mantello Ombrale"] = {
306447,
306448,
1272271,
1272582,
},
["Membro della Congrega del Bastione"] = {
306451,
},
["APIII!"] = {
306459,
306463,
306467,
309571,
},
["Elisir Sguggafrugghe"] = {
306464,
306468,
306472,
},
["Portatore del Martello Benedetto"] = {
306469,
},
["Runa Vantus - Irathion, l'Imperatore Nero"] = {
306475,
306498,
},
["Runa Vantus - Profeta Skitra"] = {
306476,
306504,
},
["Runa Vantus - Inquisitrice Oscura Xanesh"] = {
306477,
306503,
},
["Runa Vantus - Mente Alveare"] = {
306478,
306502,
},
["Runa Vantus - Vexiona"] = {
306479,
306499,
},
["Runa Vantus - Maut"] = {
306480,
306505,
},
["Runa Vantus - Ny'alotha, la Città Risvegliata"] = {
306481,
306482,
306483,
306506,
},
["Runa Vantus - Shad'har l'Insaziabile"] = {
306484,
306501,
},
["Runa Vantus - Drest'agath"] = {
306485,
306500,
},
["Ritual Obelisk Area Denial"] = {
306493,
},
["Evocazione: Obelisco del Rituale"] = {
306495,
},
["Open Void Portal Cosmetics"] = {
306510,
},
["Colpo Appiccicoso"] = {
306511,
306512,
306514,
},
["Ululato Tetro"] = {
306523,
},
["Suole in Fiamme"] = {
306524,
},
["Bevanda Deliziosa"] = {
306525,
},
["Richiamo dell'Alfa"] = {
306527,
},
["Liberazione Mobi"] = {
306528,
},
["Follia: Ombre Infestanti"] = {
306531,
},
["Ombre Infestanti"] = {
306532,
306545,
310173,
1279355,
},
["Slancio Spettrale"] = {
306533,
306536,
306538,
},
["Piedi Appiccicosi"] = {
306539,
},
["Ping Mobi"] = {
306540,
306549,
306554,
},
["Doug Test - Enter Jailers Tower At Level X"] = {
306543,
},
["[DNT] Web Spinning"] = {
306547,
},
["Frenesia Schiumante"] = {
306548,
},
["[DNT] Spider Tracker"] = {
306557,
},
["Speak with Lenara Credit [DNT]"] = {
306560,
},
["Benedizione dei Kyrian"] = {
306563,
306565,
346311,
351992,
},
["Rimborso di Maldraxxus"] = {
306571,
306572,
},
["Dono di Selvarden"] = {
306573,
306574,
},
["Gratitudine dei Venthyr"] = {
306575,
306577,
},
["Cancel Summon Yak"] = {
306580,
},
["Raggio del Portale del Vuoto"] = {
306582,
},
["Piedi di Piombo"] = {
306583,
},
["Sword Off My Back"] = {
306590,
},
["Borsa Insanguinata"] = {
306591,
},
["Borsa di Generosità della Natura"] = {
306592,
},
["Borsellino di Monete dei Venthyr"] = {
306593,
},
["Offerta di Anime"] = {
306594,
342027,
},
["Spazzata d'Anima"] = {
306595,
309696,
1297373,
},
["Sintonizzato"] = {
306596,
362426,
372195,
459158,
459924,
},
["Vuoto Instabile"] = {
306597,
306603,
306605,
306626,
306628,
306634,
306641,
316012,
316084,
316085,
316248,
472547,
472549,
1215163,
},
["[DNT] Remove Attunement"] = {
306598,
},
["Stivali di Bellaton"] = {
306604,
},
["Trasporto Melma Miscibile"] = {
306606,
},
["Gancio dello Sbudellatore"] = {
306609,
306610,
306611,
},
["Radici dell'Albero dei Sogni"] = {
306615,
306623,
},
["Anello del Caos"] = {
306617,
306618,
306646,
},
["[DNT] Dark Sermon Cover"] = {
306619,
},
["[DNT] Dark Sermon 01"] = {
306620,
},
["[DNT] Dark Sermon 02"] = {
306621,
},
["[DNT] Dark Sermon 03"] = {
306622,
},
["[DNT] Talk to Aspirants: Neutral Response"] = {
306624,
},
["Cilicio di Denathrius"] = {
306625,
},
["Trasporto Gelatina Mefitica"] = {
306630,
},
["Scudo della Serenità"] = {
306633,
},
["Trasporto Olio Viscoso"] = {
306636,
},
["Scarica del Vuoto Instabile"] = {
306637,
},
["Pozza Rimescolante"] = {
306640,
306664,
306665,
306666,
306728,
306737,
306741,
306742,
306744,
306781,
306782,
306783,
},
["Pozza del Vuoto"] = {
306643,
1235206,
},
["Lancio Gelatina Mefitica"] = {
306648,
},
["Pantera Accovacciata"] = {
306652,
306672,
},
["Lancio Viscidume Miscibile"] = {
306657,
},
["Lancio Olio Viscoso"] = {
306659,
},
["Emanazione d'Anima"] = {
306660,
306662,
306670,
319811,
319812,
319813,
324109,
348131,
358189,
358190,
358191,
358192,
},
["Interazione col Globo del Vuoto"] = {
306663,
},
["Specchio Riflesso - Futuro"] = {
306675,
},
["Specchio Riflesso - Passato"] = {
306676,
},
["Lotta con l'Ombra"] = {
306680,
},
["[DNT] Positive Ping"] = {
306681,
387749,
},
["[DNT] Neutral Ping"] = {
306683,
},
["Servitori Caduti: Vez'okk il Senza Luce"] = {
306685,
},
["Immagine Speculare Personale"] = {
306686,
306698,
307565,
},
["[UNUSED]Crush!"] = {
306689,
},
["Carico!"] = {
306690,
401444,
},
["Miasma Vivente"] = {
306692,
},
["Vallata della Purezza"] = {
306701,
307065,
307066,
307081,
307609,
307740,
},
["Melma Miscibile"] = {
306713,
},
["Gelatina Mefitica"] = {
306719,
},
["[DNT] Digging Assignment"] = {
306720,
},
["[DNT] Guard Assignment"] = {
306721,
},
["Olio Viscoso"] = {
306722,
},
["[DNT] Armory Assignment"] = {
306723,
},
["[DNT] Medic Assignment"] = {
306724,
},
["Corna Nere Guarito"] = {
306725,
},
["Rimozione Corna Nere Guarito"] = {
306727,
},
["Potenziato dalla Vita"] = {
306732,
},
["Assalto Terminale"] = {
306734,
315206,
},
["Cataclisma Infuocato"] = {
306735,
306751,
306948,
306949,
306956,
},
["Soffio di Liquami"] = {
306736,
},
["[DNT] Smash Door"] = {
306743,
},
["Guida del Ragno"] = {
306745,
},
["Decimato"] = {
306746,
309860,
365423,
},
["Uscita Ragno"] = {
306747,
313121,
},
["Bagliore sul Bordo"] = {
306753,
306754,
306755,
306757,
306759,
306760,
306761,
323806,
328196,
343487,
1264173,
},
["Creazione Martello"] = {
306762,
},
["Respiro della Forgia"] = {
306770,
},
["Falce dell'Anima"] = {
306771,
327967,
333722,
343593,
343597,
343599,
343601,
343603,
},
["Falce Massiccia"] = {
306772,
},
["Corruzione Marcia"] = {
306776,
323171,
339262,
383599,
383602,
383603,
383766,
383768,
},
["Dalla Fiamma"] = {
306778,
},
["Temporary Teleport: Cathedral Interior [DNT]"] = {
306784,
},
["Temporary Teleport: Accuser's Chamber [DNT]"] = {
306790,
},
["Risultati inaspettati"] = {
306791,
},
["Temporary Teleport: Cathedral Exterior [DNT]"] = {
306792,
},
["Esortazione alla Corruzione"] = {
306796,
306855,
308090,
},
["Consunzione Vile"] = {
306802,
},
["Z.A.P."] = {
306808,
},
["[DNT] Anima Collector Defender Aura"] = {
306809,
},
["Calderone degli Scheletri"] = {
306810,
},
["Trasporto Fiala"] = {
306812,
},
["Jared's Script Test Spell"] = {
306815,
},
["[UNUSED]Zapper Disintegration"] = {
306816,
},
["Assalto Nullificante"] = {
306819,
},
["Conversazione Accusatrice"] = {
306826,
},
["Decreto Elisio"] = {
306830,
307046,
312941,
327839,
339893,
339894,
394985,
440341,
},
["Lancio dello Sciame"] = {
306831,
306838,
},
["Cancel: Accuser Conversation"] = {
306832,
},
["Inizio Evento Combattimento"] = {
306835,
},
["Aggressione Sprezzante"] = {
306844,
},
["[DNT] Pacify - Silence"] = {
306846,
},
["Concentrated Flame Cooldown (DNT)"] = {
306848,
},
["Richiamo Inseguitore Crepitante"] = {
306865,
},
["Richiamo Cacciatore del Vuoto"] = {
306866,
},
["Credit [DNT]"] = {
306868,
306869,
306871,
374759,
404502,
404969,
429905,
452774,
452782,
452784,
452938,
456892,
468293,
470326,
472388,
473271,
473273,
473275,
1215766,
1216054,
1220841,
1231817,
1252034,
1252035,
1252036,
1252037,
1252038,
1252039,
1252040,
1252041,
1252042,
1252043,
1252044,
1259068,
1296042,
1296071,
1296083,
1296084,
},
["Assalto della Capacitanza"] = {
306870,
},
["Dono del Vuoto"] = {
306878,
306981,
306983,
306996,
307715,
307723,
310833,
1272847,
},
["Slug Jump"] = {
306879,
},
["Mantenimento Rituale d'Evocazione"] = {
306880,
},
["Collettore d'Animum"] = {
306882,
324034,
327012,
332864,
336816,
},
["[DNT] Anima Collector"] = {
306885,
},
["Orgrimmar Army Client Scene Aura"] = {
306887,
},
["Follia: Non Guardare"] = {
306888,
306889,
},
["Non Guardare"] = {
306890,
},
["Accecato"] = {
306891,
},
["Prosciugamento Animum"] = {
306892,
309556,
310984,
319572,
319573,
319574,
319728,
324167,
327658,
335856,
335859,
340701,
353988,
354230,
},
["[DNT][UNUSED] Area Trigger"] = {
306897,
},
["An Abyssal Opportunity - Quest Aura (DNT)"] = {
306906,
},
["[DNT] Condition Aura"] = {
306918,
324696,
324697,
},
["Ombre Animamorta"] = {
306919,
},
["[DNT] 8.2 Hotfix Fixing pacing mission tracking quest not being flagged in 8.1.5 Bug WOW8-107336"] = {
306925,
},
["Soffio Ombrale"] = {
306928,
312528,
455838,
},
["Soffio Ribollente"] = {
306929,
312529,
},
["Soffio Entropico"] = {
306930,
312530,
},
["Mantello Nocivo"] = {
306931,
306932,
},
["Mantello Entropico"] = {
306933,
306934,
},
["Annullamento Colore Barra dell'Energia (Ombrale)"] = {
306943,
},
["Annullamento Colore Barra dell'Energia (Ribollente)"] = {
306944,
},
["Annullamento Colore Barra dell'Energia (Entropica)"] = {
306945,
},
["Sputo Debilitante"] = {
306946,
306952,
306953,
307350,
307351,
307358,
307408,
450505,
472128,
},
["Phase B End"] = {
306947,
},
["Follia: Fissazioni Oscure"] = {
306954,
306955,
306960,
319653,
},
["Corrotto di Recente"] = {
306968,
},
["Dono del Vuoto (Dati Veicolo Giocatore)"] = {
306970,
},
["Bomba della Follia"] = {
306971,
306973,
306978,
316197,
417691,
417706,
},
["Dono del Vuoto (Mantenimento Dati Veicolo Giocatore)"] = {
306980,
},
["Bomba della Pazzia"] = {
306984,
306985,
306986,
307564,
316224,
},
["Membrana Adattiva"] = {
306988,
306990,
307052,
316847,
316848,
},
["Specchietto per le Allodole"] = {
306995,
307051,
},
["Ricarica Energia, Fase B"] = {
306998,
},
["Sguardo Perspicace"] = {
307001,
352172,
},
["Infiltramento"] = {
307002,
457883,
461166,
},
["Mantenimento Adorazione"] = {
307004,
},
["Indicatore Limiti Arena"] = {
307005,
},
["Coltivazione della Follia"] = {
307008,
307010,
307011,
307012,
},
["Statua di Warg della Morte"] = {
307009,
},
["Follia Bruciante"] = {
307013,
307056,
307085,
307086,
309733,
},
["Flusso Piroclastico"] = {
307017,
},
["[DNT] Player Count Aura"] = {
307021,
307022,
307025,
370147,
370149,
370154,
410803,
410804,
410805,
414228,
414230,
414234,
415517,
415518,
415519,
415543,
415544,
415545,
},
["Potenziamento Ashjra'kamas"] = {
307026,
},
["[DNT] Controller Periodic"] = {
307027,
410891,
415531,
415535,
432302,
},
["Impostazione Potenza 100%"] = {
307028,
},
["Varco Oscuro"] = {
307029,
307043,
307057,
},
["Pozze di Lava"] = {
307031,
307053,
},
["Canyon Army Client Scene Aura"] = {
307032,
},
["Evocazione: Cultista Fanatico"] = {
307034,
},
["Canyon Army Client Scene Aura Cancel"] = {
307036,
},
["Evocazione: Cultista Inquietante"] = {
307038,
},
["Evocazione: Cultista Vincolamagie"] = {
307039,
},
["Evocazione: Cultista Determinato"] = {
307040,
},
["Antigene Adattivo"] = {
307042,
},
["Anticorpo dell'Incubo"] = {
307044,
},
["GGO - Test Beam Channel"] = {
307054,
},
["Massa Rigenerativa"] = {
307058,
},
["Crescita Miceliare"] = {
307059,
307060,
307061,
307062,
417725,
417731,
},
["Genesi della Ciste"] = {
307063,
307064,
307826,
313118,
313119,
},
["GGO - Test - Spatial Rift"] = {
307067,
},
["GGO - Test - Spatial Rift - Cast"] = {
307068,
},
["Evocazione: Calcapietra"] = {
307069,
},
["Sintesi"] = {
307071,
307079,
307080,
311018,
317423,
},
["GGO - Test - Void Blink"] = {
307072,
},
["Borsa di Bottino"] = {
307073,
},
["Potere del Prescelto"] = {
307075,
307116,
307141,
316009,
316745,
},
["Galleggiante"] = {
307078,
},
["Spadone del Terrore"] = {
307082,
307084,
},
["Calderone Eterno"] = {
307087,
307150,
307151,
307153,
307154,
307157,
},
["9.0 Professions - REUSE"] = {
307088,
307090,
307091,
},
["Detonazione Occipitale"] = {
307089,
307092,
315878,
315891,
},
["Pozione dell'Agilità Spettrale"] = {
307093,
307159,
},
["Pozione delle Ombre Indurite"] = {
307094,
307160,
},
["Pozione della Lucidità Spirituale"] = {
307095,
307161,
},
["Pozione dell'Intelletto Spettrale"] = {
307096,
307162,
},
["Pozione della Tempra Spettrale"] = {
307097,
307163,
},
["Pozione della Forza Spettrale"] = {
307098,
307164,
},
["Calcapietra Vivente"] = {
307099,
307226,
},
["Antiveleno Spirituale"] = {
307100,
307165,
},
["Tonico del Potere Spettrale"] = {
307101,
307185,
},
["Tonico della Tempra Spettrale"] = {
307103,
307187,
},
["Borsello dell'Alchimista"] = {
307105,
},
["9.0 Alchemy - Modified Crafting Reagent 02"] = {
307106,
},
["9.0 Alchemy - Modified Crafting Reagent 03"] = {
307107,
},
["9.0 Alchemy - Modified Crafting Reagent 04"] = {
307108,
},
["Calcapietra Controllato"] = {
307113,
},
["Sfiato di Fiamme"] = {
307115,
307117,
307129,
},
["Olio di Nucleombra"] = {
307118,
320798,
321382,
},
["Olio dell'Imbalsamatore"] = {
307119,
321389,
321393,
321442,
321444,
},
["Bocciolo di Morte Macinato"] = {
307120,
},
["Torcia della Veglia Macinata"] = {
307121,
},
["Vedovia Macinata"] = {
307122,
},
["Bulbosso Macinato"] = {
307123,
},
["Fior di Gloria Macinata"] = {
307124,
},
["Ombranotte Macinata"] = {
307125,
},
["Tentacolo Coperto dalla Crescita"] = {
307130,
307131,
307178,
307228,
307259,
313130,
313131,
313418,
313419,
313564,
313618,
313619,
317344,
317348,
317356,
317484,
},
["Apprendimento Segreti di N'zoth"] = {
307132,
315104,
},
["Segreti di Forgiatura di N'zoth"] = {
307133,
},
["Segreti di Ingegneria di N'zoth"] = {
307134,
},
["Segreti di Alchimia di N'zoth"] = {
307135,
},
["Segreti di Oreficeria di N'zoth"] = {
307136,
},
["Segreti di Conciatura di N'zoth"] = {
307137,
},
["Segreti di Sartoria di N'zoth"] = {
307138,
},
["General Draven Trigger 001"] = {
307139,
},
["Lingotto di Spettrombra"] = {
307142,
307611,
},
["Pietrombra"] = {
307143,
},
["Pietre in Minerali"] = {
307144,
},
["9.0 Trasmutazione: 04"] = {
307145,
},
["9.0 Trasmutazione: 05"] = {
307146,
},
["9.0 Trasmutazione: 06"] = {
307147,
},
["9.0 Trasmutazione: 07"] = {
307148,
},
["9.0 Trasmutazione: 08"] = {
307149,
},
["Tonico Eterno"] = {
307166,
},
["Gabbia Mentale"] = {
307169,
},
["Focus del Vuoto"] = {
307172,
307175,
307176,
307219,
307220,
307221,
},
["Cappello Elegante"] = {
307179,
},
["Tentacolo Terrificante"] = {
307180,
},
["Fiore Adorabile"] = {
307181,
},
["[DNT] Automaton Caravan"] = {
307182,
},
["Torre del Carceriere: Teletrasporto al Livello 5"] = {
307184,
},
["Torre del Carceriere: Teletrasporto al Livello 10"] = {
307188,
},
["Torre del Carceriere: Teletrasporto al Livello 15"] = {
307190,
},
["Torre del Carceriere: Teletrasporto al Livello 20"] = {
307191,
},
["Pozione della Visione d'Ombra"] = {
307196,
},
["Pietra Alchemica Spirituale"] = {
307200,
},
["Controllo Mente Alveare di Ka'zir"] = {
307201,
315889,
},
["Hivemind Failure Trigger"] = {
307204,
},
["Decimatore del Crepuscolo"] = {
307206,
307212,
307218,
307250,
310225,
310237,
310238,
315762,
},
["Cancel Spread Bosses Failed"] = {
307210,
},
["Controllo Mente Alveare di Tek'ris"] = {
307213,
315884,
},
["Stack Bosses Failure Prevention Dummy"] = {
307215,
},
["Risonanza Psionica"] = {
307217,
},
["General Draven Trigger 002"] = {
307229,
},
["General Draven Trigger 003"] = {
307230,
},
["Vuoto Riecheggiante"] = {
307232,
307236,
317014,
317020,
317022,
317029,
318280,
318485,
318486,
1225878,
1225879,
1225880,
1225883,
1225886,
1225887,
1225889,
},
["Eco del Vuoto"] = {
307233,
1239409,
},
["Volto dell'Ombra Letale"] = {
307238,
316559,
},
["Addio Completato"] = {
307239,
},
["Sfogo di Liquami"] = {
307240,
311849,
},
["Disertore di Nazjatar"] = {
307241,
},
["Disertore di Nazjatar - Tracciatore Frammento"] = {
307242,
},
["Nazjatar Deserter"] = {
307243,
},
["World State Tracker"] = {
307244,
309017,
},
["Barile d'Animum"] = {
307252,
},
["Saltatore della Giungla dell'Esploratore"] = {
307256,
449833,
},
["Follia: Desiderio di Sangue"] = {
307257,
311344,
},
["Calcadune dell'Esploratore"] = {
307263,
},
["Rikki"] = {
307264,
},
["Emorragia Orribile"] = {
307270,
307290,
307293,
307299,
307306,
316866,
},
["Anima Torturata Incatenata"] = {
307272,
},
["Occhio Fremente"] = {
307273,
},
["Occhio Tentacolare"] = {
307276,
307301,
},
["[DNT] Encroaching Shadows (Recently Targeted)"] = {
307280,
},
["Controllo Minabot 5000"] = {
307286,
},
["Reverse Cast Dummy Spell (Current Target)"] = {
307288,
},
["Connessione"] = {
307294,
337237,
337385,
337391,
337396,
427132,
427133,
430366,
1237007,
},
["Stonehead Pickup + Throw Outside (Reverse Cast)"] = {
307295,
},
["Stonehead Pickup + Throw Outside"] = {
307296,
},
["Calia Visibile"] = {
307298,
},
["Estrazione Bulbo Oculare Completa"] = {
307300,
},
["Evento del Guardaboschi"] = {
307302,
},
["Dardo della Capacitanza"] = {
307303,
310121,
},
["Permanent Feign Death [DNT]"] = {
307309,
},
["Attraversamento della Rete"] = {
307310,
308356,
343935,
343936,
343938,
343939,
343940,
343941,
343945,
343946,
},
["Stonehead Pickup (Reverse Cast)"] = {
307321,
},
["Stonehead Pickup + Throw Inside (Reverse Cast)"] = {
307322,
307341,
},
["Stonehead Pickup + Throw Inside"] = {
307323,
307346,
},
["Stonehead Pickup + Hold (Reverse Cast)"] = {
307324,
},
["Stonehead Pickup + Hold"] = {
307325,
},
["Potenziato dall'Anima"] = {
307326,
},
["[DNT] Shadowy Dome State"] = {
307336,
},
["Vincolo dell'Anima: Nadjia la Lamabruma"] = {
307337,
345653,
},
["Interconnessione"] = {
307340,
312810,
},
["[DNT] Mending Amber"] = {
307342,
},
["Residuo Ombroso"] = {
307343,
},
["Release Me (Outside)"] = {
307347,
307348,
343293,
},
["Conversazione: Obiezione del Caposquadra"] = {
307353,
307360,
},
["Tono Esasperante"] = {
307354,
},
["[DNT] Credit - Mending Amber"] = {
307355,
},
["Cancel Conversation: Welcome"] = {
307362,
},
["Nadjia la Lamabruma è Vicina"] = {
307363,
},
["Evocazione: Nadjia la Lamabruma"] = {
307364,
360338,
},
["Ping Messengers"] = {
307366,
},
["Lesser Aqir Dummy"] = {
307369,
},
["Totem Ingrandente"] = {
307378,
},
["Cosmetic - ChannelCastOmni Breakable (Anima Orb)"] = {
307379,
},
["Assorbimento Duetto di Insetti"] = {
307380,
},
["Pozione degli Esorcismi Potenziati"] = {
307381,
307494,
},
["Pozione del Fuoco Fantasma"] = {
307382,
307495,
},
["Pozione del Risveglio Divino"] = {
307383,
307496,
},
["Pozione della Fissazione Letale"] = {
307384,
307497,
},
["[DNT] Hive Tracker"] = {
307385,
},
["Falsificazione Lettera di Condanna"] = {
307386,
},
["[DNT] Spawn Queen"] = {
307387,
},
["Release Me (Inside)"] = {
307394,
},
["Assalto Adirato"] = {
307396,
310298,
310311,
310315,
311267,
311268,
311269,
},
["9.0 Hearthstone Test"] = {
307397,
},
["Perdita di Segnale!"] = {
307398,
},
["Ferite d'Ombra"] = {
307399,
310455,
314905,
314906,
315882,
},
["[DNT] TEMP: Elevator Skip - UP"] = {
307404,
},
["[DNT] TEMP: Elevator Skip - DOWN"] = {
307406,
},
["Espulsione di Emozioni"] = {
307407,
307409,
},
["[DNT] Small Emotion Spawn"] = {
307412,
},
["[DNT] Big Emotion Spawn"] = {
307413,
},
["LUIS TEST - Enchant"] = {
307414,
},
["Enchant Visual - Test - LIA"] = {
307418,
},
["Volo con Draka"] = {
307422,
332742,
},
["Pozione di Lucidità Temporanea"] = {
307423,
},
["Assemblamento Martello Tonale"] = {
307426,
},
["[DNT] Kill Credit: Bell 01"] = {
307428,
},
["[DNT] Kill Credit: Bell 02"] = {
307429,
},
["[DNT] Kill Credit: Bell 03"] = {
307430,
},
["Fleshbeast Spawn In"] = {
307431,
},
["Evocazione: Meerah"] = {
307437,
},
["Meerah è Vicina"] = {
307439,
},
["Scintilla Radiante"] = {
307443,
307747,
312950,
314450,
376103,
376105,
440336,
},
["Attach to Player [DNT]"] = {
307449,
364880,
365564,
365566,
},
["Ability Callout Incineration 01"] = {
307450,
},
["Ability Callout Incineration 02"] = {
307451,
},
["Vulnerabilità alla Scintilla Radiante"] = {
307454,
376104,
},
["Ability Callout Burning Cataclysm 01"] = {
307455,
},
["Ability Callout  Burning Cataclysm 02"] = {
307456,
},
["Ability Callout Phase B End"] = {
307457,
},
["Ability Callout Phase B Start"] = {
307458,
},
["Carriage Ride Conversation"] = {
307459,
},
["Uccisioni Giocatore 01"] = {
307460,
},
["Consumo Indicatore"] = {
307461,
},
["Uccisioni Giocatore 02"] = {
307462,
},
["Uccisioni Giocatore"] = {
307463,
329868,
329869,
329870,
331419,
331420,
331421,
333414,
333415,
333416,
},
["Kill Credit: Mark of the Amalgamated"] = {
307466,
},
["[DNT] Dark Beer Bubbles"] = {
307468,
},
["Copertura Schiacciamento e Dissoluzione"] = {
307469,
},
["Dragaggio"] = {
307474,
307934,
324206,
324216,
329902,
337703,
337872,
337906,
337908,
},
["Achievements Gossip"] = {
307475,
},
["Possesso Veicolo dei Dragatori"] = {
307477,
},
["Possesso Draga"] = {
307479,
307926,
},
["Lancio Draga"] = {
307480,
},
["Lancio Pulsante"] = {
307481,
},
["[DNT] Decal + Spawn"] = {
307484,
},
["Rimozione Campana"] = {
307486,
},
["Aura del Miasma Vivente"] = {
307487,
},
["Aumento di Velocità Periodico del Miasma Vivente"] = {
307489,
},
["Seguito di Teotar"] = {
307508,
309026,
},
["Sanity Lost [DNT]"] = {
307509,
},
["Vulnerabile alla Luce"] = {
307511,
324682,
},
["Ammantato nell'Oscurità"] = {
307512,
382507,
},
["Sopraffatto dalla Luce"] = {
307513,
},
["Materiali Sfruttati"] = {
307515,
},
["Maestria nella Sanitizzazione"] = {
307517,
},
["Cacciatore della Visione"] = {
307518,
312562,
312583,
312585,
472265,
472266,
472267,
},
["Rimozione Visuale"] = {
307519,
},
["Cartografia della Visione"] = {
307520,
},
["Riorganizzazione della Visione"] = {
307525,
},
["Manuale d'Uso del Globo"] = {
307527,
470990,
},
["[DNT] Self Periodic Stun"] = {
307534,
319744,
},
["Canalizzazione d'Animum"] = {
307535,
},
["[DNT] Noodle Cart"] = {
307536,
},
["[DNT] Broken Cart"] = {
307538,
},
["Conversation Blocker: Dark Start [DNT]"] = {
307539,
344777,
376628,
},
["Conversation Blocker: Dark End [DNT]"] = {
307541,
},
["Conversation Blocker: Light Start [DNT]"] = {
307542,
},
["Conversation Blocker: Light End [DNT]"] = {
307543,
},
["Evocazione: Mangiatore Divoratore"] = {
307548,
},
["Evocazione: Minacce dei Dragatori (Venthyr)"] = {
307549,
},
["Remove All Sanity Aura Stacks [DNT]"] = {
307550,
},
["Selezione Visione"] = {
307551,
},
["Status: 75% Sanity [DNT]"] = {
307554,
},
["Status: 50% Sanity [DNT]"] = {
307555,
},
["Status: 25% Sanity [DNT]"] = {
307556,
},
["Status: 0% Sanity [DNT]"] = {
307557,
},
["Carne di N'zoth"] = {
307558,
},
["Sangue Acido"] = {
307560,
307561,
313671,
313676,
1292642,
},
["Presenza di N'zoth"] = {
307562,
307563,
},
["Attacco Nemici Più Vicini"] = {
307568,
},
["Apertura Porta Chiusa"] = {
307570,
},
["Permanent Feign Death (SitGround Anim Kit)"] = {
307573,
},
["Evocazione: Vandalo Pozza di Fango"] = {
307578,
337460,
},
["Dono dell'Assorbimento del Boss"] = {
307579,
},
["Dismiss Pronk [DNT]"] = {
307580,
},
["[DNT] Generic - Kyrian Beam"] = {
307584,
},
["[DNT] Reverse Missile"] = {
307585,
342685,
356396,
1266046,
1266047,
},
["Abisso Divorato"] = {
307586,
307839,
309853,
310028,
310117,
315291,
},
["[DNT] Energize Taplist: Minus Mob"] = {
307590,
},
["Bottino del Bosco"] = {
307595,
},
["Giardino Ipertrofico"] = {
307597,
},
["Bosco Solare"] = {
307598,
307602,
},
["Richiamo Sciame di Scarabei"] = {
307599,
},
["[DNT] Ping Dredger"] = {
307600,
},
["Richiamo Sciame Volante Gruppo 1"] = {
307601,
},
["Catch - Hold"] = {
307604,
378806,
},
["Copertura Oscurante"] = {
307605,
307612,
},
["Catch - Wait"] = {
307606,
378802,
},
["Inside Carapace (P2-P3)"] = {
307607,
},
["Catch - Search"] = {
307614,
378817,
},
["Inside Carapace (P4)"] = {
307617,
},
["Mod Velocità Cavalcatura: Cavalcatura Epica"] = {
307622,
},
["[DNT] Ping Dredgers Objective Complete"] = {
307624,
307924,
},
["Ascesa Fanatica"] = {
307625,
307729,
310826,
},
["Evocazione: Scorta dei Venthyr"] = {
307626,
307627,
},
["Catch - Throwing"] = {
307628,
378822,
},
["Evocazione: Scorta dei Silfi"] = {
307629,
307630,
},
["Evocazione: Scorta del Necrosignore"] = {
307633,
307634,
},
["Evoluzione Accelerata"] = {
307635,
307636,
307637,
308227,
},
["Cuore di Tenebra"] = {
307639,
307645,
316101,
317137,
},
["Quest - Self Stun (2 sec, Hidden)"] = {
307640,
},
["Catch - Impact"] = {
307643,
378823,
},
["Saggezza e Furia"] = {
307647,
307652,
},
["Castone di Elezio"] = {
307648,
},
["9.0 Blacksmithing - Crafted Reagent 03"] = {
307649,
},
["9.0 Blacksmithing - Crafted Reagent 04"] = {
307650,
},
["Branchianas"] = {
307654,
},
["Pinnduin"] = {
307655,
},
["Abbraccio della Saggezza"] = {
307660,
},
["Albero dei Doni"] = {
307661,
307662,
},
["Pettorale Corazzato Cerimonioso"] = {
307663,
},
["Calzari Cerimoniosi"] = {
307664,
},
["Guanti Lunghi Cerimoniosi"] = {
307665,
},
["Elmo Cerimonioso"] = {
307666,
},
["Gambiere Rinforzate Cerimoniose"] = {
307667,
},
["Paraspalle Cerimoniosi"] = {
307668,
},
["Cintura Foderata Cerimoniosa"] = {
307669,
},
["Bracciali Foderati Cerimoniosi"] = {
307670,
},
["Scudo Cerimonioso"] = {
307671,
},
["Ascia Cerimoniosa"] = {
307672,
},
["Mazza Cerimoniosa"] = {
307674,
},
["Stocco Cerimonioso"] = {
307675,
},
["Mietitrice Cerimoniosa"] = {
307676,
},
["Fracassatore Cerimonioso"] = {
307677,
},
["Spadone Cerimonioso"] = {
307678,
},
["Lama Cerimoniosa"] = {
307679,
},
["Daga Cerimoniosa"] = {
307680,
},
["Lancia Cerimoniosa"] = {
307681,
},
["Lame da Guerra Cerimoniose"] = {
307682,
},
["[DNT] Inactive"] = {
307693,
},
["Bracciali Foderati di Spettrombra"] = {
307705,
332006,
332041,
338976,
},
["Cintura Foderata di Spettrombra"] = {
307706,
332007,
332042,
338975,
},
["Paraspalle di Spettrombra"] = {
307707,
332008,
332043,
338974,
},
["Gambiere Rinforzate di Spettrombra"] = {
307708,
332009,
332044,
338972,
},
["Elmo di Spettrombra"] = {
307709,
332010,
332045,
338971,
},
["Guanti Lunghi di Spettrombra"] = {
307710,
332011,
332046,
338970,
},
["Calzari di Spettrombra"] = {
307711,
332012,
332047,
338969,
},
["Pettorale Corazzato di Spettrombra"] = {
307712,
332013,
332048,
338968,
},
["Illusione del Profeta"] = {
307713,
307714,
307788,
},
["Pietra da Affilatura Porosa"] = {
307717,
},
["Pietra da Affilatura Ombrosa"] = {
307718,
},
["Pietra da Contrappeso Porosa"] = {
307719,
},
["Pietra da Contrappeso Ombrosa"] = {
307720,
},
["Chiave Universale di Laestrite"] = {
307721,
346245,
},
["Assistenza d'Incursione"] = {
307726,
},
["Fungomante"] = {
307727,
343009,
},
["[DNT] Summon Amber-Mender"] = {
307728,
},
["Barriera della Marea"] = {
307731,
307748,
},
["Start Conversation [DNT]"] = {
307734,
374187,
374240,
374279,
375003,
375290,
375780,
376407,
376689,
382943,
398579,
399991,
403004,
418797,
419394,
419439,
419550,
422406,
433479,
433480,
436083,
439080,
439140,
439145,
453353,
453851,
454217,
},
["Force Cast: Max Sanity Lost Auras [DNT]"] = {
307735,
},
["Max Sanity Lost Auras [DNT]"] = {
307736,
},
["Venti del Bastione"] = {
307738,
},
["[DNT] Summon Warrior"] = {
307739,
},
["Comando Bosco"] = {
307741,
},
["Cura d'Ambra"] = {
307742,
},
["Teleport Behind Target [DNT]"] = {
307745,
390557,
396357,
},
["Nadjia la Lamabruma"] = {
307749,
307755,
},
["[DNT] Transition to Top Temple"] = {
307750,
307751,
307752,
307754,
},
["Manutenzione della Rete"] = {
307753,
},
["Ossessione sul Difensore"] = {
307756,
},
["Raggio Radice di Funghi"] = {
307757,
},
["Kill Credit: Black Obelisk"] = {
307758,
},
["[DNT] Force Cast: Ping Location"] = {
307762,
},
["Depurazione Ardente"] = {
307763,
},
["Consegna Ricordi"] = {
307764,
},
["[DNT] Ping Cosmetic Spawns"] = {
307766,
},
["Riflettore sulla Folla"] = {
307767,
307782,
},
["Saffy Ping"] = {
307768,
},
["Riflettore sul Palco"] = {
307770,
},
["Annientamento Stigio"] = {
307773,
308044,
347224,
},
["[DNT] Purity Area Trigger"] = {
307774,
},
["Play RTC: Fairy Theft"] = {
307777,
307778,
320758,
},
["[DNT] Ping All Cosmetic Spawns"] = {
307779,
},
["Sonno Istantaneo"] = {
307780,
307781,
},
["Carcassa Recuperabile"] = {
307787,
307789,
327021,
},
["Tramortimento dello Spirito"] = {
307790,
},
["Forzatura Nome: Parlatorio del Duca Folle"] = {
307791,
},
["Achievements Intro"] = {
307792,
},
["Ping Defenders"] = {
307794,
},
["Verifica Personaggi Vivi"] = {
307796,
320187,
337075,
},
["Frammento dell'Arconte"] = {
307797,
307804,
307824,
307830,
308015,
},
["Spirito Prosciugato"] = {
307800,
},
["Frammento dell'Arconte - Trascinamento Polvere"] = {
307801,
},
["Immune Silence/Pacify/No Actions [DNT]"] = {
307813,
},
["Sfera Oscurante"] = {
307814,
},
["Cancel Chamber Conversations"] = {
307815,
},
["Frammento dell'Arconte - Contributo"] = {
307816,
307825,
},
["Sconcertato"] = {
307817,
319039,
1314781,
},
["Maw Cosmetic Aura"] = {
307823,
},
["Frammento dell'Arconte - Balzo"] = {
307827,
},
["Corruzione del Vuoto Potenziata"] = {
307828,
},
["Frammento dell'Arconte - Esplosione"] = {
307829,
345647,
},
["Servitore di N'zoth"] = {
307832,
308996,
313172,
316577,
316587,
},
["Nessun Ballo"] = {
307833,
},
["EotJ: Add Points (100)"] = {
307834,
},
["EotJ: Add Points (200)"] = {
307836,
},
["EotJ: Add Points (300)"] = {
307838,
},
["Outside Carapace (P1)"] = {
307857,
},
["Banchetto dello Spirito"] = {
307859,
387821,
387823,
388449,
},
["Ping Greeters"] = {
307862,
320736,
320738,
345185,
},
["Squassamente"] = {
307864,
},
["Lancia del Bastione"] = {
307865,
307871,
307954,
307961,
307963,
312957,
324497,
324499,
324500,
440331,
},
["Soccorso Temporaneo"] = {
307886,
},
["Kill Credit: Spirit Drinker"] = {
307888,
},
["[DNT] Ping Pandaren"] = {
307891,
312436,
},
["Hearthstone - Ethereal - TEST"] = {
307896,
},
["Martello Usato"] = {
307898,
},
["Cosmetic Phase"] = {
307899,
326167,
},
["Summon Tubbins [DNT]"] = {
307901,
309011,
309034,
324584,
},
["Gubbins e Tubbins"] = {
307902,
309009,
309033,
},
["Kill Credit: Threat Objective"] = {
307903,
},
["Catene Opprimenti"] = {
307909,
319505,
319509,
},
["Mine-Bot 5000 Self Destruct 02 - Explosion Visual [DNT]"] = {
307910,
},
["Corno dell'Allarme"] = {
307912,
},
["Throw Frond [DNT]"] = {
307913,
344771,
404508,
},
["Kill Credit: Arrived at Dying Tree"] = {
307915,
},
["Play RTC: Dying Tree Arrival"] = {
307916,
307917,
},
["Trasporto Fronde Fortemente Fragranti"] = {
307920,
},
["Cancel Hivemind Area Triggers"] = {
307925,
},
["Visectus - Scansione Nemici"] = {
307928,
},
["Frammento dell'Arconte - Apparizione Nemici"] = {
307929,
},
["Dragone Eterno Stregato"] = {
307932,
},
["Draga Statica"] = {
307933,
},
["Kill Credit: Fronds"] = {
307935,
},
["Squarciamento Psiche"] = {
307937,
307950,
307952,
307955,
308063,
308065,
308066,
309680,
313276,
418238,
418240,
418241,
},
["Kill Credit: Gravel"] = {
307938,
},
["Kill Credit: Shroom"] = {
307939,
},
["Kill Credit: Root"] = {
307940,
},
["Kill Credit: Thorn"] = {
307941,
},
["Eruzione Ombrale"] = {
307943,
307944,
307945,
308157,
446404,
1215842,
1269668,
1269677,
1269679,
1272130,
},
["Periodic Send Event"] = {
307946,
},
["Trasporto Ghiaia di Tomba"] = {
307947,
},
["Throw Gravel [DNT]"] = {
307948,
344772,
},
["Trasporto Lupo"] = {
307949,
},
["Laghetto dell'Ossessione"] = {
307957,
},
["Evocazione: Incatenatore Carnecucita"] = {
307960,
},
["Riconnesso"] = {
307965,
324869,
},
["Detonazione di Nullificazione"] = {
307966,
307968,
},
["[DNT] Credit - Object Broken"] = {
307973,
},
["Throw Shroom [DNT]"] = {
307975,
344774,
},
["Trasporto Ardifungo Acre"] = {
307976,
},
["Evocazione: Orrore di Metallo Ricucito"] = {
307979,
},
["Throw Root [DNT]"] = {
307980,
344773,
},
["Trasporto Radiluce Luminosa"] = {
307981,
},
["Throw Thorn [DNT]"] = {
307982,
344775,
},
["Trasporto Boschetto Arduo"] = {
307983,
},
["Set: Tenuta Feroce del Valore"] = {
308006,
},
["Set: Divisa di Brumafunesta"] = {
308007,
},
["Set: Completo Elementale"] = {
308008,
},
["Set: Armatura del Creatore d'Ombra"] = {
308009,
},
["Set: Paramenti del Devoto"] = {
308010,
},
["Set: Armatura della Forgia della Luce"] = {
308011,
},
["Set: Vessillo del Magistro"] = {
308012,
},
["Set: Armatura del Predatore di Bestie"] = {
308013,
},
["Set: Divisa del Cuorselvaggio"] = {
308014,
},
["Anomalia dell'Animum"] = {
308016,
308041,
},
["[DNT] Encased"] = {
308017,
},
["Carapace Perforato"] = {
308018,
308028,
},
["Documenti Acquisiti"] = {
308022,
},
["Localizzatore di Risonanza"] = {
308023,
},
["Inondazione Ribollente"] = {
308025,
308149,
314735,
314736,
315885,
315886,
315888,
},
["Alimentare le Fiamme"] = {
308026,
308030,
369846,
383845,
383846,
405874,
411288,
411299,
426950,
429617,
444318,
},
["[DNT] Klaxxi Mind Meld"] = {
308031,
},
["[DNT] Klaxxi Mind Meld Sonic Missile"] = {
308032,
},
["[DNT] Klaxxi Mind Meld Periodic"] = {
308033,
},
["Frammento dell'Arconte - Luce Missile"] = {
308034,
},
["Riformazione Ossa"] = {
308037,
308057,
},
["Cosmetic - Beer Beam Channel (Dredger Formation)"] = {
308045,
},
["Evocazione: Corl"] = {
308047,
308048,
},
["Trasporto Teiera"] = {
308049,
311008,
},
["Pacificazione Corl"] = {
308050,
},
["Maldraxxus - Build an Abom - Tracking Progress Aura"] = {
308051,
},
["Bottinus"] = {
308052,
308053,
308054,
},
["Infestazione degli Aqir"] = {
308056,
308058,
},
["Spear of Bastion Visual"] = {
308062,
358785,
358789,
},
["Dragoserpe dell'Anima"] = {
308067,
},
["Assalto del Padrone"] = {
308068,
308084,
},
["Evocazione: Hanrax Hug'oth"] = {
308069,
308070,
},
["Dispersione Spore"] = {
308071,
},
["Spazzata Cimiteriale"] = {
308073,
},
["Squittino il Dispettoso"] = {
308078,
},
["Infusione Ombre"] = {
308080,
309785,
},
["Applicazione Camuffamento"] = {
308081,
},
["Pallone da Spiaggia"] = {
308082,
308102,
},
["Cancel: Gubbins and Tubbins"] = {
308085,
},
["Cancel All Tea Auras"] = {
308086,
},
["Yun il Fortunato"] = {
308087,
},
["Obelisco Nero"] = {
308091,
},
["Wave Event"] = {
308092,
},
["Inferno Schiacciante"] = {
308095,
308096,
308097,
308098,
},
["Pallone della Saggezza"] = {
308109,
},
["Bevanda di Bottinus!"] = {
308113,
},
["Consumo Fango"] = {
308114,
308117,
},
["Pozza dei Dragatori"] = {
308115,
},
["Anima dei Kyrian"] = {
308116,
},
["Teschio sulla Testa"] = {
308119,
},
["Calcio al Pallone della Saggezza"] = {
308120,
},
["Summon Savior - Ghost Wolf"] = {
308121,
308122,
},
["Trascinamento Capsula"] = {
308125,
},
["Distruzione Funghi"] = {
308126,
},
["Summon Savior - Faun"] = {
308127,
308128,
},
["Trasporto Capsula"] = {
308129,
309758,
309764,
309765,
310199,
316426,
327928,
352988,
353381,
},
["Aggiunta Cartilagine Rinforzata"] = {
308133,
308344,
},
["Aggiunta Suture di Intorpidacciaio"] = {
308134,
308345,
},
["Aggiunta Osso con Incisioni Runiche"] = {
308135,
308347,
},
["Evocazione: Retrospettro"] = {
308144,
308145,
},
["Vincolo della Luce"] = {
308165,
},
["Accumulo Entropico"] = {
308167,
308169,
308173,
308177,
},
["Completamento Missione Mercante di Maschere"] = {
308180,
},
["Morbo Corrotto"] = {
308181,
308265,
},
["Meditate Cosmetic"] = {
308191,
},
["Pietrapira Perduta"] = {
308197,
},
["Stracci di Forma d'Ombra"] = {
308202,
},
["Fuoco d'Artificio Festivo"] = {
308211,
},
["15° anniversario di WoW"] = {
308212,
},
["Ender Visual"] = {
308213,
},
["Evento"] = {
308214,
442739,
1230108,
},
["Palloncini da Anniversario Rossi"] = {
308217,
},
["Palloncini da Anniversario Blu"] = {
308218,
},
["Spilla Affilata"] = {
308219,
},
["Inizio Salvataggio"] = {
308220,
},
["Reinforced Gristle - Visual"] = {
308223,
},
["Trigger Remove Reinforced Gristle"] = {
308224,
},
["Trigger Remove Numbingsteel Sutures"] = {
308225,
},
["Trigger Remove Runescribed Bone"] = {
308226,
},
["Numbingsteel Sutures - Visual"] = {
308230,
},
["Runescribed Bone - Visual"] = {
308231,
},
["Lancio Cartilagine Rinforzata"] = {
308232,
},
["Lancio Suture di Intorpidacciaio"] = {
308233,
},
["Lancio Osso con Incisioni Runiche"] = {
308234,
},
["Visualizzazione Ricordi..."] = {
308235,
},
["Mantello della Congrega"] = {
308237,
308238,
},
["Testimonianza del Passato"] = {
308239,
308243,
320547,
345527,
},
["Carro Baccello Vuoto"] = {
308240,
},
["GOOOOOOLLLLLLLLL!"] = {
308241,
},
["Teletrasporto: Forte Elisio"] = {
308242,
},
["Rebels on the Road - Quest Accept"] = {
308246,
},
["Montone da Battaglia dei Piccatonante"] = {
308250,
},
["Evocazione: Trucidasque"] = {
308251,
308252,
},
["Autocorrezione"] = {
308253,
},
["Maldraxxus - Event - Hanarx - Comment Aura"] = {
308257,
},
["Carro Baccello Pieno"] = {
308261,
},
["Evocazione: Messana"] = {
308263,
308264,
},
["Eruzione di Morbo"] = {
308266,
308271,
308275,
308305,
},
["Distruzione Spilla"] = {
308267,
},
["Raccolta Ombre"] = {
308268,
308351,
1262901,
1263593,
},
["Manto di Ve'nari"] = {
308270,
345014,
345015,
350923,
},
["Lama Runica Antica"] = {
308272,
308273,
},
["Coltello Runico Antico"] = {
308274,
308276,
336552,
},
["Spore Avvolgenti"] = {
308277,
325094,
},
["Cielo Fosco"] = {
308278,
308286,
308287,
308288,
458416,
458417,
458418,
458419,
1234044,
1234047,
1234049,
1234050,
1234051,
1234052,
1236294,
1244354,
},
["Aggiunta Pelle di Abominio"] = {
308281,
308331,
},
["Capsula di Vita"] = {
308282,
},
["Bastone Runico Antico"] = {
308283,
308285,
},
["Gabbia"] = {
308290,
},
["Lancio Pallone da Spiaggia (Altro, Lento)"] = {
308291,
},
["Conversation - Xem'altan's Discovery"] = {
308292,
},
["Trigger Collect Skin"] = {
308293,
},
["Abomination Skin - Visual"] = {
308294,
},
["[DNT] Wait 2 Seconds then Phase Shift"] = {
308297,
308298,
},
["Pallavolo"] = {
308299,
},
["[DNT] Knockback Trigger"] = {
308300,
334185,
334186,
},
["[DNT] Running a Muck Clean Up"] = {
308302,
},
["[DNT] Destroy Visual"] = {
308304,
},
["Allenamento Prova a Tempo"] = {
308312,
308393,
},
["Pelle Rinforzata d'Acciaio Scelta"] = {
308314,
},
["Dissolvenza di Fuoco"] = {
308318,
},
["Aggiunta Testa di Abominio"] = {
308326,
308330,
},
["Anima Impavida Scelta"] = {
308327,
},
["Trigger Collect Head"] = {
308328,
},
["Scelta Cartilagine Rinforzata"] = {
308332,
},
["Scelta Suture di Intorpidacciaio"] = {
308333,
},
["Scelta Osso con Incisioni Runiche"] = {
308334,
},
["Soffio Ionizzato"] = {
308335,
308336,
},
["Restoring - Cover Spell"] = {
308338,
},
["Presa Pallone da Spiaggia"] = {
308343,
},
["Forgia dell'Essenza"] = {
308348,
308362,
308364,
308379,
308382,
308383,
308384,
},
["Verga Vacua"] = {
308350,
308999,
},
["Scarica Caricata"] = {
308352,
313930,
},
["Event - Abom"] = {
308353,
},
["Crescita Improvvisa"] = {
308358,
319366,
347526,
347527,
350692,
408303,
},
["Servizio"] = {
308365,
308370,
358002,
1213673,
1213680,
1213683,
1247588,
},
["Tormento Agonizzante"] = {
308366,
},
["Aqir Drone Spawn Visuals"] = {
308367,
},
["Evocazione: Ratti"] = {
308368,
308371,
308376,
},
["Daisy"] = {
308369,
311796,
},
["Abbandono Rete"] = {
308372,
343937,
},
["Rigenerazione Aberrante"] = {
308373,
308456,
},
["Flight Conversation"] = {
308374,
},
["Icore Infuso di Vuoto"] = {
308377,
310670,
310964,
310968,
317989,
317990,
},
["Fatuatela"] = {
308385,
308592,
},
["Remove a Stack of Maldraxxus - Build an Abom - Tracking Progress"] = {
308389,
},
["Aggiunta Tirare Bene i Punti"] = {
308391,
308572,
},
["Stitching Pull Complete"] = {
308392,
},
["Raggio Estrazione Punti"] = {
308394,
},
["Compilazione Memoria..."] = {
308396,
},
["Costolette Marinate al Toffee"] = {
308397,
},
["LUIS TEST - Enchant - Base Visual"] = {
308398,
},
["Soufflé di Pinnaspina con Patatine"] = {
308400,
},
["Balzo Entropico"] = {
308401,
308406,
308408,
},
["Banchetto Incredibilmente Gustoso"] = {
308402,
308458,
},
["Banchetto dell'Edonismo Ingordo"] = {
308403,
308462,
},
["Pesci Ossei Stufati alla Cannella"] = {
308404,
},
["Gelatina Arrosto Tenebrosa"] = {
308405,
},
["Tartine al Caviale"] = {
308410,
},
["Tortini di Ricciole Candite"] = {
308411,
},
["Ravioli di Mele Succosi"] = {
308412,
},
["Ravioli Iridescenti con Salsa di Mele"] = {
308413,
},
["Frappè di Carne in Salamoia"] = {
308414,
},
["Budino di Carne e Banane"] = {
308415,
},
["Segugi Silenziosi"] = {
308416,
},
["Bocconcini di Serafino"] = {
308417,
},
["Stinco Ripieno"] = {
308419,
},
["Pesce Osseo Fritto"] = {
308420,
},
["Salsicce Dolci di Branchiargento"] = {
308425,
},
["Bistecca alla Moda"] = {
308426,
},
["Lame Contaminate dal Vuoto"] = {
308432,
308438,
},
["Attraversamento: Millesteli"] = {
308436,
},
["Attraversamento: Anello"] = {
308437,
},
["[DNT] Credit: Objective 15"] = {
308441,
},
["Teleport To Target Unit[DNT]"] = {
308447,
},
["Assalto della Fenditura"] = {
308448,
308449,
308481,
308484,
308497,
308508,
},
["Protocollo di Rigenerazione"] = {
308451,
308453,
308485,
393430,
393561,
},
["Scelta Armi"] = {
308461,
},
["Trigger Collect Arm"] = {
308464,
},
["Braci della Fornace"] = {
308471,
308483,
},
["Dispersione..."] = {
308472,
},
["Aggiunta Braccia di Abominio"] = {
308473,
308477,
},
["Fiamme Rinvigorenti"] = {
308478,
},
["Permanent Feign Death (Stun, Untrackable, Immune, WADead01)"] = {
308479,
},
["Permanent Feign Death (Stun, Untrackable, Immune, WADead02)"] = {
308480,
},
["Permanent Feign Death (Stun, Untrackable, Immune, WADead03)"] = {
308482,
},
["Freccia Risonante"] = {
308491,
308495,
308498,
312947,
314559,
},
["Sentry In Range [DNT]"] = {
308492,
},
["Ombre Instabili"] = {
308499,
308502,
308527,
422732,
},
["Reverse Cast: Missile Shot [DNT]"] = {
308501,
},
["Assorbimento Danni Nascosti"] = {
308503,
},
["Gallinato"] = {
308528,
},
["Kill Credit: Fragment Collected"] = {
308551,
319846,
319847,
},
["Scene (DNT)"] = {
308560,
374268,
374337,
374354,
374359,
375019,
377274,
377528,
385836,
392476,
392925,
457958,
467578,
468054,
473156,
},
["Scuoiatura di Shadowlands"] = {
308570,
},
["Spawn Aura"] = {
308571,
},
["Trigger Remove Pull the Stitches Tight"] = {
308573,
},
["Sigillo del Cultista"] = {
308576,
308577,
308578,
},
["Kneeling (DNT)"] = {
308580,
308586,
308587,
308588,
308589,
},
["Visibility (DNT)"] = {
308581,
308583,
308584,
308585,
},
["Illusione: Sabbie Pungenti"] = {
308594,
308595,
},
["[DNT] Generic - Void Beam Channel"] = {
308597,
415115,
},
["Slab (DNT)"] = {
308600,
},
["Raggio di Medusa"] = {
308601,
308602,
},
["The Anathema's Fate Kill Credit"] = {
308603,
},
["Ronzio"] = {
308604,
359366,
365048,
},
["Scie Sciape"] = {
308609,
},
["Teletrasporto: Necropoli"] = {
308619,
311805,
315402,
315789,
320594,
334637,
345893,
353033,
},
["Controllo Mercante dei Viaggi nel Tempo"] = {
308620,
},
["Coda per Viaggio nel Tempo: Terre del Fuoco"] = {
308623,
},
["Scomparso"] = {
308624,
},
["Campo Magnetico Pulsante"] = {
308625,
},
["Staff Cosmetic"] = {
308626,
},
["Risucchio d'Animum"] = {
308627,
316843,
337221,
337383,
337387,
337395,
345782,
345783,
345787,
345788,
345790,
345791,
345793,
345795,
},
["Kill Credit: Executor of N'Zoth"] = {
308628,
},
["Abomination - DPS V1"] = {
308631,
310728,
},
["Abomination - Sniff V1"] = {
308634,
310723,
},
["Abomination - Ride V1"] = {
308635,
},
["Abomination - Tank V1"] = {
308636,
310733,
},
["Chained (DNT)"] = {
308642,
308644,
308647,
324228,
324229,
358155,
},
["Razzi Meccanici"] = {
308643,
402744,
},
["Rutto Pungente"] = {
308646,
},
["Raggio Magnetico Pulsante"] = {
308649,
},
["Rilascio Bastone"] = {
308650,
},
["Visuale Liquame Instabile"] = {
308652,
},
["Crepa dello Scudo"] = {
308654,
},
["Estrazione Spada"] = {
308655,
308663,
308666,
333095,
333236,
333237,
333246,
333247,
333248,
333249,
334462,
},
["Riparazione Giocattolo"] = {
308664,
},
["Infusione d'Animum"] = {
308671,
310771,
311637,
315744,
317160,
317754,
317982,
318009,
318340,
318341,
319849,
319882,
320761,
320860,
328197,
330763,
330781,
331918,
332406,
332538,
333074,
334709,
341271,
343386,
343531,
344750,
346706,
346735,
358188,
},
["Brandello della Pazzia"] = {
308674,
308675,
308686,
308711,
308784,
308809,
},
["Deriva Magnetica Pulsante"] = {
308678,
},
["Scaglie di Irathion"] = {
308679,
308680,
308682,
308797,
},
["Evocazione: Occhio del Caos"] = {
308681,
308704,
},
["Tiro Braccio"] = {
308683,
308684,
334455,
334457,
},
["Unità Principale del Magnetocondensatore"] = {
308691,
308693,
},
["[DNT] Kill Credit: Food or Drink"] = {
308692,
},
["Teleport Outside"] = {
308695,
311199,
},
["Cambiamento Cromatico"] = {
308702,
},
["Illusione: Brivido Fantasma"] = {
308706,
308725,
},
["Introduzione Classic"] = {
308710,
},
["Introduzione The Burning Crusade"] = {
308712,
},
["Introduzione Wrath of the Lich King"] = {
308713,
},
["Attivazione Ancora dell'Anima"] = {
308714,
308740,
},
["Introduzione Cataclysm"] = {
308715,
},
["Introduzione Mists of Pandaria"] = {
308718,
},
["Introduzione Warlords of Draenor"] = {
308719,
},
["Introduzione Legion"] = {
308720,
},
["Introduzione Battle for Azeroth"] = {
308721,
},
["Ping Anathema - Death"] = {
308722,
},
["Ping Anathema - Relinquish"] = {
308723,
},
["Ricordo del Cancello dell'Ira"] = {
308724,
},
["Ricordo dei Worgen"] = {
308727,
},
["Ricordo dei Goblin"] = {
308732,
},
["Ricordo della Caduta del Re dei Lich"] = {
308736,
},
["Anima del Drago - Atto 1"] = {
308737,
},
["Anima del Drago - Atto 2"] = {
308738,
},
["Anima del Drago - Atto 3"] = {
308739,
},
["Anima del Drago - Atto 4"] = {
308741,
},
["Pietra del Ritorno del Viandante Eterno"] = {
308742,
},
["Ricordo dell'Assedio di Orgrimmar"] = {
308743,
308744,
308745,
},
["Warlord Baron Visual"] = {
308746,
},
["Palla Sbavata di Kala"] = {
308747,
},
["Ricordo della Sconfitta di Archimonde"] = {
308749,
},
["Slobber Ball Visual"] = {
308750,
},
["[DNT] Extra Action Button"] = {
308753,
311241,
314752,
327026,
334696,
343905,
454627,
},
["Purificazione Rituale"] = {
308754,
},
["[DNT] Kill Credit: Bathe in Pool"] = {
308755,
},
["[DNT] Kill Credit: Record Your Arrival"] = {
308758,
},
["Consumo Brandello della Pazzia"] = {
308761,
308781,
},
["Ricerca Spaccatreni a Molla"] = {
308763,
},
["Scuotimondo"] = {
308768,
308812,
339353,
},
["Supersollevamento"] = {
308769,
308789,
308791,
336397,
},
["Indicatore d'Arena"] = {
308775,
},
["Kill Credit: Ritual Focus"] = {
308778,
},
["Liberazione Dragatore"] = {
308782,
},
["Lancio Palla Sbavata"] = {
308783,
337218,
},
["Cancel Conversation [DNT]"] = {
308785,
312153,
316827,
384176,
417142,
440309,
442735,
442750,
1227971,
1276280,
},
["Trasferimento Acquisito"] = {
308788,
308795,
},
["[DNT] Summon Kyrian Guardian"] = {
308792,
308793,
},
["Controllore di Fazione"] = {
308794,
325164,
},
["Sforzo Mostruoso"] = {
308798,
327000,
327020,
},
["Hide Crafting Focus"] = {
308800,
},
["[PH] Maldraxxus Covenant Power"] = {
308802,
},
["Assalti Decerebrati"] = {
308803,
315082,
326999,
330618,
},
["Statua d'Ossidiana"] = {
308805,
},
["[DNT] Player Has Looted A Chest"] = {
308806,
},
["Abomination U.I."] = {
308808,
},
["Onniveggente di Ny'alotha"] = {
308814,
},
["Evocazione: Principe Renathal"] = {
308815,
309378,
},
["Mantenimento Evocazione: Principe Renathal"] = {
308816,
309379,
},
["Ape in Bottiglia"] = {
308817,
308818,
},
["Thanthaldis - Shadowy Ghost Visual 01 (DNT)"] = {
308822,
},
["Thanthaldis - Shadowy Ghost Visual 02 (DNT)"] = {
308823,
},
["Thanthaldis - Shadowy Ghost Visual 03 (DNT)"] = {
308824,
},
["Thanthaldis  - Shadowy Ghost Visual 04 (DNT)"] = {
308825,
},
["Arma in Alto"] = {
308826,
308829,
},
["Bagliore dal Passato"] = {
308827,
308835,
},
["Abomination - Visual - Prop - Safe Fall Pack"] = {
308830,
},
["Jorek Ironside - Shadowy Ghost Visual 01 (DNT)"] = {
308831,
},
["Jorek Ironside - Shadowy Ghost Visual 02 (DNT)"] = {
308832,
},
["Jorek Ironside - Shadowy Ghost Visual 03 (DNT)"] = {
308833,
},
["Jorek Ironside - Shadowy Ghost Visual 04 (DNT)"] = {
308834,
},
["Visuale Prototipo"] = {
308836,
},
["[DNT] Void Rain"] = {
308837,
},
["Abomination - Visual - Prop - Happiness Bird"] = {
308839,
},
["Ritorno a Tranquillien"] = {
308841,
},
["Fase Mentale"] = {
308842,
317296,
},
["Fase Fisica"] = {
308843,
},
["Aggiunta Modificatore Chiave del Potere: Inganno"] = {
308844,
},
["Emissione Vile"] = {
308850,
308851,
},
["Abomination - Visual - Prop - Holiday Hat"] = {
308852,
},
["Periodico Mascotte"] = {
308853,
312625,
346589,
1224593,
},
["Evocazione: Guardiano Quilen"] = {
308857,
},
["[DNT] Player Has Participated"] = {
308860,
},
["Calcio dei Venti Nascenti"] = {
308863,
},
["Evocazioni Distorte"] = {
308865,
308866,
308867,
308868,
308869,
308878,
},
["Granata Elettrostatica"] = {
308870,
308871,
},
["Essenza Sfuggente"] = {
308876,
},
["Formazione Costrutto"] = {
308879,
309651,
},
["Pronto per Tempratura Arma"] = {
308881,
},
["Generic - Spawn Alpha (90%)"] = {
308882,
},
["Void Touched State with Alpha"] = {
308883,
},
["Stretta del Signore della Pietra"] = {
308886,
},
["Coperto d'Animum"] = {
308889,
},
["Creazione Spuntoni di Lava"] = {
308894,
308905,
},
["Cuoio Desolato"] = {
308895,
},
["Pelle Callosa"] = {
308896,
},
["Pelle Callosa Pesante"] = {
308897,
},
["Cuoio Desolato Pesante"] = {
308899,
},
["Caught [DNT]"] = {
308901,
353243,
1251412,
1252153,
},
["[DNT]"] = {
308902,
311808,
462788,
463520,
463522,
464267,
464268,
464269,
464270,
464282,
464306,
464307,
465748,
467614,
468084,
472290,
472904,
472928,
472930,
1224591,
1227720,
1227722,
1234567,
1249747,
1249749,
1253794,
1259649,
1259650,
1259792,
1260494,
1261764,
1261821,
1261923,
1261943,
1261983,
1262016,
1262024,
1262723,
1262724,
1263068,
1263089,
1263090,
1263096,
1263612,
1264574,
1264888,
1266169,
1266179,
1266204,
1266303,
1267114,
1269196,
1269975,
1269987,
1270014,
1270069,
1270152,
1270202,
1270332,
1270334,
1270339,
1270493,
1270657,
1270961,
1271334,
1271445,
1271534,
1271535,
1276605,
1277652,
1280053,
1281069,
1281976,
1282229,
1282579,
1282878,
1284479,
1284481,
1285203,
1285436,
1285438,
1285439,
1285440,
1288370,
1289308,
1298308,
1298383,
1298435,
1298436,
1302244,
1302288,
1302557,
1303156,
1303976,
1304013,
1306451,
1306487,
1310159,
1314979,
1314984,
1315026,
1321372,
1321685,
1321693,
1321982,
1328397,
1328398,
1328421,
1328528,
},
["Creazione Pilastri di Lava"] = {
308906,
},
["Scheggia Crepitante"] = {
308907,
},
["Evocazione: Heirmir"] = {
308909,
308910,
352584,
},
["Tocco di Therazane"] = {
308911,
},
["Tocco del Signore del Ghiaccio"] = {
308912,
},
["Arcano Ardente"] = {
308913,
},
["Tocco dell'Arcano"] = {
308915,
},
["Manifestazione della Voracità"] = {
308916,
309315,
309316,
},
["Mazzo del Portatore di Vita"] = {
308917,
},
["Palla!"] = {
308919,
},
["Corazzata Radiocomandata"] = {
308921,
},
["Ammiraglia Radiocomandata"] = {
308922,
},
["Agrifoglio Selvatico"] = {
308923,
308929,
},
["Kill Credit: Escaped Dying Tree"] = {
308924,
309646,
},
["Play RTC: Dying Tree Exit"] = {
308925,
308926,
},
["Renna Selvaggia"] = {
308930,
},
["Tentacle Spawn Cosmetic"] = {
308933,
},
["Ping Fairy"] = {
308934,
309464,
},
["Prova Giocatore"] = {
308935,
},
["Follia Ghermitrice"] = {
308940,
308943,
308950,
},
["Spasmi d'Agonia"] = {
308941,
308947,
},
["[DNT] Well 1"] = {
308942,
},
["Sacca di Serpenti"] = {
308944,
308946,
},
["Detonazione Errante"] = {
308953,
308957,
315388,
315400,
315401,
318901,
},
["Interiora Cadenti"] = {
308956,
},
["Parasole Artigianale"] = {
308963,
340430,
},
["Battiti Continui"] = {
308967,
308970,
1231046,
},
["Impolverato"] = {
308969,
330406,
},
["Campo di Proiezione Mentale"] = {
308973,
},
["Trasporto Parasole"] = {
308974,
},
["Crescita della Corruzione"] = {
308976,
308980,
},
["[DNT] Absorb Well 1"] = {
308977,
},
["Portacavalcature"] = {
308981,
},
["Utilizzo Trasportatore"] = {
308982,
},
["Eruzione Insanguinata"] = {
308983,
},
["Cancel Riding Carrier"] = {
308988,
310156,
},
["Carrying Teapot [DNT]"] = {
308989,
},
["[DNT] Blood Shield"] = {
308991,
},
["Miglioramento del Morale"] = {
308998,
309000,
1231047,
1231048,
},
["[DNT] Well 2"] = {
309002,
},
["Bomba d'Animum"] = {
309005,
309066,
309294,
322514,
322515,
329027,
329037,
},
["Agente Nascosto"] = {
309007,
},
["Fairy Magic (Cosmetic)"] = {
309012,
},
["Evocazione: Piccoli"] = {
309014,
309409,
},
["Cattura dell'Insetto Gustoso"] = {
309016,
},
["Pressione Massima"] = {
309018,
},
["Attizzatoio"] = {
309019,
},
["Cannone del Ponte"] = {
309020,
},
["RP Ping"] = {
309022,
},
["Ondata dell'Oblio"] = {
309023,
445457,
445537,
},
["Summon: Theotar [DNT]"] = {
309025,
},
["Kill Credit: Get to the Waning Grove"] = {
309027,
},
["Kill Credit: Followed Faun to Cave"] = {
309028,
},
["Canalizzazione Sangue"] = {
309029,
309058,
},
["Missili Entropici"] = {
309035,
309373,
448940,
1228136,
1228142,
1272158,
},
["Trasporto Martello"] = {
309036,
},
["Conciatura di Shadowlands"] = {
309038,
309039,
},
["Summon Gubbins [DNT]"] = {
309040,
324768,
324772,
},
["Ape Volante"] = {
309041,
},
["Vuoto Increspato"] = {
309043,
309044,
},
["Accesso Mentale"] = {
309046,
312127,
316463,
316467,
},
["Dono del Portatore di Vita"] = {
309047,
},
["Cancel Guardian Aura"] = {
309048,
309542,
},
["Kill Credit: Small Treasure"] = {
309052,
312364,
312899,
319608,
},
["Kill Credit: Large Treasure"] = {
309053,
312363,
316381,
},
["Sferzata Infausta"] = {
309061,
309062,
309063,
},
["Pilone Stellare"] = {
309065,
},
["Potenziamento Stellare"] = {
309118,
},
["Tamburi della Ferocia Letale"] = {
309173,
309658,
},
["Stivaletti di Cuoio Desolato"] = {
309174,
},
["Giubba di Cuoio Desolato"] = {
309175,
},
["Guanti Lunghi di Cuoio Desolato"] = {
309176,
},
["Elmo di Cuoio Desolato"] = {
309177,
},
["Gambiere di Cuoio Desolato"] = {
309178,
},
["Paraspalle di Cuoio Desolato"] = {
309179,
},
["Cintura Foderata di Cuoio Desolato"] = {
309180,
},
["Bracciali Foderati di Cuoio Desolato"] = {
309181,
},
["Stivaletti di Scaglie Desolate"] = {
309182,
},
["Maglia di Scaglie Desolate"] = {
309183,
},
["Guanti Lunghi di Scaglie Desolate"] = {
309184,
},
["Elmo di Scaglie Desolate"] = {
309185,
},
["Gambiere Rinforzate di Scaglie Desolate"] = {
309186,
},
["Paraspalle di Scaglie Desolate"] = {
309187,
},
["Cintura Foderata di Scaglie Desolate"] = {
309188,
},
["Bracciali Foderati di Scaglie Desolate"] = {
309189,
},
["Tirapugni Fasciato d'Ossa"] = {
309190,
},
["Caestus di Cuoio Desolato"] = {
309191,
},
["Arco Composito"] = {
309192,
},
["Balestra Composita"] = {
309193,
},
["Stivaletti di Pelle Ombrosa"] = {
309198,
332014,
332049,
338980,
},
["Giubba di Pelle Ombrosa"] = {
309199,
332015,
332050,
338979,
},
["Guanti Lunghi di Pelle Ombrosa"] = {
309200,
332016,
332051,
338981,
},
["Elmo di Pelle Ombrosa"] = {
309201,
332017,
332052,
338982,
},
["Gambiere di Pelle Ombrosa"] = {
309202,
332018,
332053,
338983,
},
["Paraspalle di Pelle Ombrosa"] = {
309203,
332019,
332054,
338984,
},
["Cintura Foderata di Pelle Ombrosa"] = {
309204,
332020,
332055,
338985,
},
["Bracciali Foderati di Pelle Ombrosa"] = {
309205,
332021,
332056,
338986,
},
["Stivaletti Spaccaossa"] = {
309206,
332022,
332057,
338988,
},
["Maglia Spaccaossa"] = {
309207,
332023,
332058,
338987,
},
["Guanti Lunghi Spaccaossa"] = {
309208,
332024,
332059,
338989,
},
["Elmo Spaccaossa"] = {
309209,
332025,
332060,
338990,
},
["Gambiere Rinforzate Spaccaossa"] = {
309210,
332026,
332061,
338991,
},
["Paraspalle Spaccaossa"] = {
309211,
332027,
332062,
338992,
},
["Cintura Foderata Spaccaossa"] = {
309212,
332028,
332063,
338993,
},
["Bracciali Foderati Spaccaossa"] = {
309213,
332029,
332064,
338994,
},
["Cuoio Malefico"] = {
309214,
},
["Cuoio Peccaminoso"] = {
309215,
},
["Cuoio Necrotico"] = {
309216,
},
["Cuoio Purificato"] = {
309217,
},
["Cintura Allentata"] = {
309222,
},
["Stivaletti del Vincolo dell'Ombra"] = {
309230,
},
["Giubba del Vincolo dell'Ombra"] = {
309231,
},
["Guanti Lunghi del Vincolo dell'Ombra"] = {
309232,
},
["Elmo del Vincolo dell'Ombra"] = {
309233,
},
["Gambiere del Vincolo dell'Ombra"] = {
309234,
},
["Paraspalle del Vincolo dell'Ombra"] = {
309235,
},
["Cintura Foderata del Vincolo dell'Ombra"] = {
309236,
},
["Bracciali Foderati del Vincolo dell'Ombra"] = {
309237,
},
["Stivaletti d'Ombroscaglie"] = {
309238,
},
["Maglia d'Ombroscaglie"] = {
309239,
},
["Guanti Lunghi d'Ombroscaglie"] = {
309240,
},
["Elmo d'Ombroscaglie"] = {
309241,
},
["Gambiere d'Ombroscaglie"] = {
309242,
},
["Paraspalle d'Ombroscaglie"] = {
309243,
},
["Cintura Foderata d'Ombroscaglie"] = {
309244,
},
["Bracciali Foderati d'Ombroscaglie"] = {
309245,
},
["Coscienza Spezzata"] = {
309296,
309297,
309299,
315149,
315163,
315222,
315224,
315263,
},
["Miele di Bocciolo della Marea"] = {
309298,
},
["Eruzione Solare"] = {
309305,
309308,
309310,
309311,
},
["Summon: Sybille [DNT]"] = {
309306,
},
["Ripristino Coscienza"] = {
309307,
},
["Cancel Mind Phase"] = {
309309,
},
["Trasporto Cassa Apertura Bottiglia"] = {
309313,
328844,
},
["[DNT] Ping Chaise Left"] = {
309314,
},
["[DNT] Ping Chaise Right"] = {
309319,
},
["[DNT] Aura 1"] = {
309320,
},
["[DNT] Aura 2"] = {
309321,
},
["All'Albero"] = {
309323,
},
["Cancel To the Tree"] = {
309324,
309334,
},
["[DNT] Well Barrier"] = {
309325,
},
["Inibizione Pozzo"] = {
309327,
},
["See Prince at Well 1 (JRC)"] = {
309330,
},
["Prince at Well 1 (JRC)"] = {
309331,
},
["[DNT] Test Aura"] = {
309332,
345719,
1298580,
},
["Previously (DNT)"] = {
309333,
310962,
},
["Shift Phase, Reset and Despawn [DNT]"] = {
309337,
},
["Trigger Event: Well 1 End"] = {
309339,
309340,
},
["Applicazione Argilla"] = {
309343,
},
["Draka Visual"] = {
309351,
309518,
},
["[DNT] Holding Bucket"] = {
309358,
313233,
313465,
},
["Trasporto Cinghiale"] = {
309361,
},
["Ambush 1 [DNT]"] = {
309374,
},
["[DNT] Scroll of Remembrance"] = {
309375,
309380,
},
["See Prince at Well 2 (JRC)"] = {
309381,
},
["Vorpalia"] = {
309383,
},
["Nella Fauce"] = {
309386,
},
["Creazione Guarnigione - Manufatto"] = {
309389,
309390,
393759,
462901,
},
["Evocazione: Globo Guida"] = {
309393,
},
["Forcecast Port to Location"] = {
309394,
309791,
312131,
312133,
324212,
324213,
334209,
360776,
},
["Teletrasporto: Punto d'Esplorazione della Necropoli"] = {
309395,
309792,
},
["Dardo del Sole"] = {
309396,
},
["Conforto"] = {
309397,
315060,
333338,
371844,
383198,
383199,
417555,
470325,
470327,
470331,
470332,
1232538,
1245891,
1245923,
},
["Emissione Stellare"] = {
309399,
1234569,
1234570,
},
["Tirna Rowen Contro le Onde"] = {
309401,
},
["Ping: Animate Warg [DNT]"] = {
309405,
},
["Trigger Event: Well 2 End"] = {
309406,
309407,
},
["Cancel Tirna Rowen Fighting Waves"] = {
309408,
},
["Maintain Summon: Blisterback [DNT]"] = {
309412,
},
["Summon Blisterback [DNT]"] = {
309413,
},
["See Prince at Finale (JRC)"] = {
309414,
},
["Ispirazione del Mietitore"] = {
309417,
},
["Force Cast: Summon [DNT]"] = {
309419,
309486,
313725,
},
["Mod Phase: Personal - Tithelord"] = {
309421,
},
["Ping: Talk + Ambush [DNT]"] = {
309422,
},
["Lapislazzuli Instabile"] = {
309423,
309425,
309427,
},
["Tempio della Purezza Scelto"] = {
309424,
},
["Daily Bang Visual"] = {
309426,
},
["Ping Krelnor"] = {
309428,
},
["Dita Appiccicose"] = {
309429,
},
["Ambush 2 [DNT]"] = {
309430,
309521,
},
["Nova dell'Odio"] = {
309435,
309446,
},
["Glifo - Porzioni Sontuose"] = {
309440,
309443,
},
["Porzioni Sontuose"] = {
309441,
},
["[DNT] Brazier"] = {
309448,
},
["[DNT] Quest Complete: Tap List"] = {
309450,
},
["Set: Paramenti del Viandante Eterno"] = {
309452,
},
["Cercatore Cieco"] = {
309453,
},
["Anima Nobile: Sfinita"] = {
309457,
},
["Anima Nobile"] = {
309458,
309459,
},
["Profeta Skitra"] = {
309461,
},
["Rifugio di Costel"] = {
309462,
},
["Evocazione: Vilpredatore e Imp"] = {
309468,
},
["Summon: Ashgul Loc 1 [DNT]"] = {
309474,
},
["Summon: Ashgul Loc 2 [DNT]"] = {
309475,
},
["Evocazione: Vilsignore e Imp"] = {
309478,
},
["Evocazione: Vilsignore"] = {
309481,
1220773,
},
["Evocazione: Guardiano Vorpalia"] = {
309483,
},
["Vorpalia è Vicina"] = {
309484,
},
["Summon: Boss Loc 1 [DNT]"] = {
309485,
},
["Ping: Enter Camp [DNT]"] = {
309488,
383029,
},
["[DNT] Messana Ping"] = {
309490,
312385,
},
["Evocazione: Guardiano di Renathal"] = {
309494,
},
["Renathal è Vicino"] = {
309496,
},
["Holding Chisel + Gem Work"] = {
309502,
345925,
},
["Force Cast: Maintain Summon [DNT]"] = {
309505,
},
["Maintain Summons: Vulca + Wicklick [DNT]"] = {
309506,
},
["Ken's Test Spell"] = {
309507,
362050,
},
["Summon Vulca [DNT]"] = {
309508,
324579,
},
["Teletrasporto: Oblio del Peccato"] = {
309509,
309970,
321332,
325467,
325758,
325897,
325898,
325900,
325901,
338221,
},
["Summon Wicklick [DNT]"] = {
309510,
},
["Papi"] = {
309516,
},
["Clean Up Personal Phase"] = {
309517,
},
["Falena Assolata"] = {
309519,
},
["Ambush 3 [DNT]"] = {
309520,
},
["Farfallina Cremisi"] = {
309522,
},
["Tecnica: Glifo - Porzioni Sontuose"] = {
309523,
},
["Raccolta di Shadowlands"] = {
309524,
323316,
},
["Forza Eterna"] = {
309526,
},
["Velocità Rinforzata"] = {
309528,
},
["Elusione Rinforzata"] = {
309530,
},
["Ritorno Vitale Rinforzato"] = {
309531,
},
["Calcanime Agile"] = {
309532,
},
["Furia della Primogenita"] = {
309533,
309536,
},
["Agilità Eterna"] = {
309534,
},
["Baluardo Eterno"] = {
309535,
},
["Ingresso nell'Accampamento"] = {
309538,
},
["[DNT] Ride Theonara"] = {
309540,
},
["Group Conversation: Ambush Exit [DNT]"] = {
309541,
348417,
348419,
348421,
},
["Raggio di Luce di Oblio del Peccato"] = {
309543,
},
["Controllore"] = {
309549,
350893,
366523,
368997,
368998,
370238,
372551,
372763,
372764,
373019,
373021,
374555,
374558,
374587,
374637,
374643,
374644,
374647,
383776,
388411,
388412,
388413,
388467,
388468,
388469,
388471,
388492,
1215880,
1242020,
1255297,
},
["Lancia di Agthia"] = {
309554,
309555,
},
["Oblio del Peccato Sbloccata"] = {
309558,
},
["Prosciugamento dell'Animum"] = {
309560,
315393,
315394,
315698,
315699,
316086,
317926,
317944,
319620,
319625,
320419,
321114,
321116,
325421,
327617,
328195,
328684,
329391,
334256,
335334,
335681,
341331,
341335,
341342,
350074,
351938,
352908,
354279,
355554,
},
["Laceratore Nero"] = {
309563,
},
["[DNT] Placeholder Broadcast"] = {
309564,
},
["Risvegliato dal Vuoto"] = {
309569,
312406,
},
["Kill Credit: Follow the Fairy"] = {
309570,
},
["Kill Credit: Fairy Caught Up To"] = {
309574,
},
["Vigore in Evoluzione"] = {
309592,
314893,
},
["Kill Credit: Backup Got to Waning Grove"] = {
309601,
},
["Anima Illuminata"] = {
309608,
},
["Intelletto Eterno"] = {
309609,
},
["Ritorno Ombroso"] = {
309610,
323929,
},
["Intesa del Colpo Critico"] = {
309612,
},
["Intesa della Celerità"] = {
309613,
},
["Intesa della Maestria"] = {
309614,
},
["Intesa della Versatilità"] = {
309615,
},
["Principio del Colpo Critico"] = {
309616,
},
["Principio della Celerità"] = {
309617,
},
["Principio della Maestria"] = {
309618,
},
["Principio della Versatilità"] = {
309619,
},
["Grazia Eterna"] = {
309621,
324200,
324202,
},
["Vigore Asceso"] = {
309622,
324224,
324226,
383892,
},
["Rivelazione Peccaminosa"] = {
309623,
324260,
},
["Vessillo di Grande Inverno"] = {
309626,
309692,
309693,
309694,
},
["Guida Celestiale"] = {
309627,
324748,
},
["Lingotto di Elezio Incantato"] = {
309636,
},
["Pelle Callosa Pesante Incantata"] = {
309637,
},
["Seta Oscura Incantata"] = {
309638,
},
["Scheggia Sacra"] = {
309644,
},
["Cristallo Eterno"] = {
309645,
},
["Steph Test"] = {
309647,
},
["Metamorfosi Contaminata"] = {
309648,
312346,
},
["Ingresso nel Campo di Battaglia"] = {
309649,
},
["Golem dell'Anima"] = {
309653,
319865,
},
["Incapsulato"] = {
309660,
311222,
},
["Respiro della Forgia Potenziato"] = {
309661,
309665,
309671,
},
["Attivazione Scelta Aggiuntiva"] = {
309670,
},
["Dono delle Tempeste"] = {
309673,
309676,
309820,
},
["Utilizzo Flauti"] = {
309678,
},
["Psiche Squarciata"] = {
309681,
316019,
},
["Mente Illuminata"] = {
309683,
309684,
309685,
309686,
},
["Scarica Psichica"] = {
309687,
318768,
319013,
},
["Tempio della Saggezza Scelto"] = {
309689,
},
["Mente Illuminata: Carico"] = {
309690,
},
["Any Choice Made Ping"] = {
309695,
321967,
},
["Rivestimento Caustico"] = {
309704,
309707,
},
["Dono di Legnoculice"] = {
309710,
},
["Evocazione: Miliziano"] = {
309715,
},
["Arriva la Cavalleria"] = {
309716,
},
["Statua di Alacupa Maschio"] = {
309722,
},
["Volatile Slurry Visual"] = {
309724,
},
["Bubbling Slurry Visual"] = {
309725,
},
["Entropic Slurry Visual"] = {
309730,
},
["_JKL - Mod Healing Test"] = {
309734,
},
["[DNT] Cosmetic - Heart State (Lower Visual)"] = {
309737,
},
["Ping Faun"] = {
309738,
313380,
313383,
313940,
},
["Ping Ghost Wolf"] = {
309739,
},
["[DNT] Etherwyrm Anima Suck Channel"] = {
309740,
},
["[DNT] Anima Missile Reverse"] = {
309741,
310987,
},
["Frantumazione Furiosa"] = {
309744,
385005,
387670,
},
["Alla Caverna"] = {
309750,
},
["Cancel To the Grotto"] = {
309751,
309753,
},
["Territorio Pericoloso"] = {
309754,
},
["A Terra!"] = {
309759,
},
["Rimozione Trasporto Capsula"] = {
309761,
},
["Start Battle RTC [DNT]"] = {
309769,
309770,
},
["Mirino da Ricognizione"] = {
309772,
1283791,
},
["Vincolo Insettoide"] = {
309773,
},
["Viltracimazione"] = {
309775,
},
["Compostaggio Esca"] = {
309778,
348365,
},
["Totem Esca per Gormini"] = {
309779,
329210,
},
["_JKL - Instant Cast"] = {
309787,
},
["Carry Barrel [Duplicate of 306708]"] = {
309789,
},
["Kill Credit: Void Tear"] = {
309793,
},
["[DNT] Rejuvenate Pod"] = {
309795,
309796,
},
["[DNT] Cancel All \"Balance of Nature\" Auras"] = {
309798,
},
["Permanent Feign Death (Floating)"] = {
309800,
},
["Runografia di Shadowlands"] = {
309804,
309805,
},
["Gormini Adescati"] = {
309806,
},
["Sputo di Giada"] = {
309807,
},
["Ordini della Regina"] = {
309808,
},
["Scarica di Giada"] = {
309809,
309811,
309813,
},
["Perdita Compostaggio"] = {
309814,
},
["Kill Credit: Primal Alkorn Saved"] = {
309815,
},
["Start Conversation / Flag Tracking Quest"] = {
309816,
},
["Alchimia di Shadowlands"] = {
309822,
309823,
},
["Forgiatura di Shadowlands"] = {
309827,
309828,
},
["Cucina di Shadowlands"] = {
309830,
309831,
},
["Incantamento di Shadowlands"] = {
309832,
309833,
},
["Agguato del Lupo"] = {
309844,
309845,
},
["[DNT] Ping: Level 01"] = {
309846,
},
["[DNT] Ping: Level 02"] = {
309847,
},
["[DNT] Ping: Level 03"] = {
309848,
},
["[DNT] Decay"] = {
309851,
},
["[DNT] Energize"] = {
309855,
457542,
},
["[DNT] Praetor Self Heal Periodic"] = {
309856,
},
["[DNT] Communicator"] = {
309862,
},
["Obiettivo Mandriano del Compostaggio"] = {
309864,
309884,
309885,
},
["Kill Credit: Elder Dunmira Saved"] = {
309867,
},
["Consumo Latte"] = {
309868,
},
["Schiusa Anticipata"] = {
309870,
},
["Medicina da Battaglia"] = {
309871,
},
["[DNT] Test Convo"] = {
309872,
},
["Consegna Compostaggio"] = {
309873,
309878,
309879,
},
["[DNT] Dunmira Saved"] = {
309874,
},
["[DNT] Alkorn Saved"] = {
309875,
},
["Controllo Sparizione Periodica"] = {
309876,
},
["Eruzione Tumultuosa"] = {
309877,
},
["Dunmira Neonato"] = {
309880,
309881,
},
["Stretta di N'zoth"] = {
309886,
309889,
},
["Mega Hertz"] = {
309887,
},
["[DNT] \"Balance of Nature\" Completed"] = {
309888,
},
["Tutti i Miei Circuiti - CENTR-0"] = {
309891,
},
["Sfidante Mastodonte"] = {
309892,
},
["[DNT] Aura Ping Periodic"] = {
309900,
},
["[DNT] Apply Instakill Aura to Taplist"] = {
309902,
},
["[DNT] Kill Me Sequence"] = {
309903,
},
["[DNT] Ping Goliath"] = {
309904,
335157,
},
["Effetto del Portale: Torgast"] = {
309907,
},
["Animum Soverchiante"] = {
309908,
328010,
348195,
},
["Sentinella del Fulmine"] = {
309938,
309962,
309964,
309966,
},
["[DNT] Kill Credit + Sanctuary"] = {
309950,
},
["Occhio di N'zoth"] = {
309961,
311454,
},
["Porta della Fuga"] = {
309963,
321335,
},
["Forcecast Command Lattice"] = {
309967,
},
["Cura dell'Animum"] = {
309968,
},
["Fumo e Fuoco"] = {
309969,
},
["Rimozione Furtività"] = {
309972,
},
["Evocazione: Curatrice"] = {
309973,
},
["Evocazione: Devahia"] = {
309974,
},
["Evocazione: Tenaval"] = {
309975,
},
["Salvataggio Venthyr"] = {
309976,
},
["Alkorn Neonato"] = {
309979,
309981,
},
["Lama della Danza d'Ombra"] = {
309982,
309986,
309987,
309992,
},
["Abbuffata d'Energia"] = {
309985,
309995,
309996,
316336,
},
["Velo dell'Angoscia"] = {
309988,
309990,
312602,
},
["Equipaggio di Piston"] = {
309989,
},
["Scala 175%"] = {
309994,
},
["Light Cannon Test"] = {
309998,
310002,
},
["Corona del Vuoto"] = {
309999,
310000,
310001,
312077,
312482,
314561,
314636,
314927,
314931,
314933,
314936,
314938,
},
["Maschera Senza Volto del Ponte Bruciato"] = {
310007,
313413,
313435,
314713,
},
["Maschera Senza Volto della Lunga Notte"] = {
310008,
313416,
313437,
314716,
},
["Maschera Senza Volto della Fantasia Oscura"] = {
310010,
313415,
313433,
314715,
},
["Canalizzazione Cannone della Luce"] = {
310013,
},
["Walkup Conversation"] = {
310014,
311770,
},
["Legami Caricati"] = {
310018,
310019,
310021,
310022,
},
["Adeguamento Legami Caricati"] = {
310020,
},
["Trasformazione Luccicante"] = {
310026,
310037,
310039,
310041,
329418,
342082,
342830,
},
["Picchiata Capsula"] = {
310029,
},
["Alba"] = {
310031,
},
["Contusione Furente"] = {
310032,
310033,
310103,
310104,
361204,
361208,
361209,
361288,
361327,
},
["Living Chow Controller"] = {
310035,
},
["Cavalcaragno"] = {
310038,
},
["Detonazione Tumultuosa"] = {
310042,
},
["Evocazione: Piston"] = {
310050,
},
["Trama Lignea"] = {
310052,
},
["[DNT] Destroy Construct"] = {
310054,
},
["Evocazione: Guardiano del Vuoto"] = {
310055,
},
["Comando Costrutto"] = {
310056,
1312848,
1312911,
},
["Trasporto Capsula Esaurita"] = {
310058,
},
["Rimozione Trasporto Capsula Esaurita"] = {
310059,
},
["[DNT] Trigger Wave Event"] = {
310061,
310350,
},
["Trasporto Cercavento"] = {
310067,
},
["Ritardo Punizione"] = {
310070,
},
["Oggetti Esotici"] = {
310071,
},
["Stretta Mentale"] = {
310073,
311392,
312209,
314372,
315772,
315788,
315834,
315876,
316025,
316027,
316180,
317295,
},
["Cancel AOE Voidwoken"] = {
310074,
},
["Voidwoken Lockout Aura"] = {
310075,
},
["Kill Credit: Composter Herded"] = {
310076,
},
["Ping Docile Composter"] = {
310077,
},
["Eruzione di Spine"] = {
310078,
310079,
310080,
310081,
310082,
310083,
310090,
313113,
456973,
},
["Profitto: Più 10"] = {
310084,
},
["Profitto: Più 5"] = {
310086,
},
["Profitto: Più 20"] = {
310087,
},
["Profitto: Più 30"] = {
310088,
},
["Profitto: Più 200"] = {
310089,
},
["Shadowy Ghost Visual (Green)"] = {
310091,
},
["[DNT] Kill Credit to Everyone In Phase"] = {
310094,
},
["Rimozione Cercavento"] = {
310096,
},
["Dog Gone"] = {
310097,
},
["Evocazione: Servan"] = {
310098,
310100,
310101,
310102,
310111,
},
["N'Zoth Phased Cosmetic"] = {
310099,
},
["Ramo dello Sciame di Gorm"] = {
310105,
311721,
333840,
},
["Pompa del Portale"] = {
310106,
},
["Mantenimento Squadra di Svalvolabidoni"] = {
310108,
},
["Void Phase Alpha Out"] = {
310122,
},
["Evocazione: Capsula"] = {
310123,
},
["Abbandono Area Capsula"] = {
310125,
},
["Guscio Psichico"] = {
310126,
314585,
314621,
},
["Odio Eterno"] = {
310128,
310130,
310131,
},
["Rilascio Capsula"] = {
310132,
},
["Warmode Shift - Saurfang and Alliance [DNT]"] = {
310133,
},
["Manifestazione di Follia"] = {
310134,
310135,
},
["Barra dell'Energia del Rituale del Vuoto"] = {
310136,
310137,
},
["Dog Gone Aura"] = {
310139,
},
["Animorfosi"] = {
310143,
321080,
321081,
321119,
321123,
321203,
321204,
326151,
326152,
326153,
326154,
326157,
326158,
326161,
326162,
326165,
326166,
326168,
326169,
326173,
326174,
326178,
326179,
326181,
326182,
326184,
326185,
326186,
326187,
326191,
326192,
326195,
326196,
326197,
326198,
326200,
326201,
326202,
326203,
326204,
326205,
326207,
326208,
326209,
326210,
326212,
326213,
326215,
326216,
333206,
333207,
336693,
344402,
349209,
349210,
349212,
349213,
349214,
349215,
349216,
349217,
349218,
349219,
349220,
349221,
349222,
349223,
349225,
349226,
349366,
349573,
349575,
349577,
349580,
349581,
349585,
349586,
349589,
349601,
349602,
349603,
349604,
349605,
349606,
349607,
359903,
359969,
359970,
359971,
359972,
360020,
360021,
360470,
360471,
360475,
360476,
360478,
360479,
360480,
360481,
360483,
360484,
360485,
360486,
360489,
360490,
360491,
360492,
360493,
360494,
360495,
360497,
360499,
360500,
360501,
360502,
360503,
360504,
360505,
360506,
360628,
360629,
360632,
366133,
366134,
366499,
366500,
366501,
366503,
366504,
366505,
366506,
366507,
366508,
366509,
366510,
366511,
366512,
366513,
366516,
366517,
366519,
366520,
366525,
366526,
366528,
366529,
366530,
366531,
366532,
366533,
366534,
366535,
366536,
366537,
367285,
367286,
441759,
441764,
441765,
},
["\"To Tirna Vaal\" - On Arrival Conversation"] = {
310144,
},
["Allinearune: Facile"] = {
310145,
},
["Allinearune: Normale"] = {
310147,
},
["Allinearune: Difficile"] = {
310148,
},
["Allinearune: Difficilissimo"] = {
310149,
},
["Allinearune: Difficilissimissimo"] = {
310150,
},
["Allinearune: Vittoria"] = {
310151,
310152,
310153,
310154,
310155,
310166,
},
["Ping Riders"] = {
310158,
},
["Focus Abissale"] = {
310160,
},
["Individuazione Melma"] = {
310161,
313054,
},
["Summon: Crypt Reward 1 [DNT]"] = {
310162,
},
["Prosciugamento Spirito"] = {
310163,
319310,
},
["Summon: Crypt Reward 2 [DNT]"] = {
310164,
},
["Summon: Crypt Reward 3 [DNT]"] = {
310165,
},
["Summon: Crypt Reward 4 [DNT]"] = {
310167,
},
["Summon: Crypt Reward 5 [DNT]"] = {
310168,
},
["Summon: Crypt Reward 6 [DNT]"] = {
310169,
},
["Summon: Crypt Reward 7 [DNT]"] = {
310170,
},
["Summon: Crypt Reward 8 [DNT]"] = {
310171,
},
["Summon: Crypt Reward 9 [DNT]"] = {
310172,
},
["Summon: Crypt Reward 10 [DNT]"] = {
310176,
},
["Manifestazione della Paura"] = {
310180,
},
["Angoscia Strisciante"] = {
310184,
313224,
},
["Flag Tracking Quest: Dunmira Saved"] = {
310187,
},
["Flag Tracking Quest: Alkorn Saved"] = {
310188,
},
["Forza Modesta"] = {
310193,
},
["Ricerca Detriti"] = {
310194,
},
["Vistacupa"] = {
310195,
},
["Teletrasporto Speculare: Cripte della Cattedrale (alla Casa)"] = {
310200,
},
["Tempo di Barili"] = {
310201,
},
["Scavo Tunnel per la Fuga"] = {
310202,
1214187,
},
["Barilate di Divertimento"] = {
310209,
414910,
},
["Ricordaty"] = {
310210,
},
["Matrice Totemica"] = {
310212,
310218,
310219,
310220,
310221,
310222,
},
["Vittoria Livello 01"] = {
310213,
},
["Vittoria Livello 02"] = {
310214,
},
["Vittoria Livello 03"] = {
310215,
},
["Vittoria Livello 04"] = {
310216,
},
["Vittoria Livello 05"] = {
310217,
},
["Kill Credit - Codex Looted"] = {
310223,
},
["Bocciolo di Acquafonda"] = {
310226,
310227,
310228,
310230,
310232,
},
["Evocazione: Xennir"] = {
310229,
337183,
337184,
},
["Moltiplicatori di Combattimento"] = {
310233,
},
["Scena Conclusiva"] = {
310234,
},
["Morso della Decadenza"] = {
310236,
},
["Respiro del Terrore"] = {
310239,
},
["A Caccia dell'Inquisitore Sorin"] = {
310240,
},
["Summon Temel: Inquisitor 1 [DNT]"] = {
310241,
},
["Profitto: Più 100"] = {
310242,
},
["Profitto: Più 50"] = {
310243,
},
["Maintain Summon Temel: Inquisitor 1 [DNT]"] = {
310244,
},
["Lettura Pietra del Peccato dell'Inquisitore Sorin"] = {
310248,
},
["Raccolta Animum"] = {
310249,
318776,
318778,
322476,
},
["Esterni"] = {
310250,
},
["Sussurro di Xennir"] = {
310252,
},
["Profitto: Virmercanzia Raccolta"] = {
310253,
},
["A Caccia dell'Inquisitore Petre"] = {
310256,
},
["Maintain Summon Temel: Inquisitor 2 [DNT]"] = {
310257,
},
["Summon Temel: Inquisitor 2 [DNT]"] = {
310258,
},
["Lettura Pietra del Peccato dell'Inquisitore Petre"] = {
310259,
},
["A Caccia dell'Inquisitrice Otilia"] = {
310261,
},
["Maintain Summon Temel: Inquisitor 3 [DNT]"] = {
310262,
},
["Summon Temel: Inquisitor 3 [DNT]"] = {
310263,
},
["Lettura Pietra del Peccato dell'Inquisitrice Otilia"] = {
310264,
},
["A Caccia dell'Inquisitore Traian"] = {
310266,
},
["Maintain Summon Temel: Inquisitor 4 [DNT]"] = {
310267,
},
["Summon Temel: Inquisitor 4 [DNT]"] = {
310268,
},
["Lettura Pietra del Peccato dell'Inquisitore Traian"] = {
310269,
},
["Sguardo Sconcertante"] = {
310271,
},
["A Caccia del Gran Inquisitore Gabi"] = {
310272,
},
["Maintain Summon Temel: Inquisitor 5 [DNT]"] = {
310273,
},
["Summon Temel: Inquisitor 5 [DNT]"] = {
310274,
},
["Lettura Pietra del Peccato della Grande Inquisitrice Gabi"] = {
310275,
},
["Seme Instabile"] = {
310277,
},
["A Caccia della Gran Inquisitrice Radu"] = {
310278,
},
["Maintain Summon Temel: Inquisitor 6 [DNT]"] = {
310279,
},
["Summon Temel: Inquisitor 6 [DNT]"] = {
310280,
},
["Lettura Pietra del Peccato della Grande Inquisitrice Radu"] = {
310281,
},
["A Caccia della Gran Inquisitrice Magda"] = {
310283,
},
["Maintain Summon Temel: Inquisitor 7 [DNT]"] = {
310284,
},
["Summon Temel: Inquisitor 7 [DNT]"] = {
310285,
},
["Lettura Pietra del Peccato della Grande Inquisitrice Magda"] = {
310286,
},
["Corruzione Concentrica"] = {
310289,
310308,
310310,
310418,
310779,
310781,
310786,
310806,
310809,
},
["A Caccia del Gran Inquisitore Dacian"] = {
310290,
},
["Maintain Summon Temel: Inquisitor 8 [DNT]"] = {
310291,
},
["Summon Temel: Inquisitor 8 [DNT]"] = {
310292,
},
["Lettura Pietra del Peccato del Gran Inquisitore Dacian"] = {
310293,
},
["A Caccia del Supremo Inquisitore Nicu"] = {
310295,
},
["[DNT] Soul Ping"] = {
310296,
},
["Maintain Summon Temel: Inquisitor 9 [DNT]"] = {
310297,
},
["Summon Temel: Inquisitor 9 [DNT]"] = {
310299,
},
["Lettura Pietra del Peccato del Supremo Inquisitore Nicu"] = {
310300,
},
["A Caccia della Suprema Inquisitrice Aurica"] = {
310303,
},
["Maintain Summon Temel: Inquisitor 10 [DNT]"] = {
310304,
},
["Summon Temel: Inquisitor 10 [DNT]"] = {
310305,
},
["Lettura Pietra del Peccato della Suprema Inquisitrice Aurica"] = {
310306,
},
["Vulnerabilità Instabile"] = {
310309,
},
["Trascinamento Anima"] = {
310312,
},
["Conversation - Decipher Lens"] = {
310313,
},
["Conversation - Make Connections"] = {
310316,
},
["Passaggio di Minaccia di Wekemara"] = {
310317,
},
["Conversation - Get Notcied"] = {
310318,
},
["Sguardo del Corruttore"] = {
310319,
310320,
310321,
310334,
310433,
},
["Palude della Corruzione"] = {
310322,
320515,
320516,
},
["Security Bypassed Visual"] = {
310328,
},
["Schianto Entropico"] = {
310329,
310348,
},
["Camuffamento di D'yet"] = {
310336,
310338,
310339,
},
["Zaino Pieno di Teste"] = {
310337,
},
["Apparizione Aqir Acido"] = {
310340,
313441,
},
["Aqir Acidi"] = {
310343,
310346,
310349,
312662,
313420,
},
["[DNT] Conversation - First Pack RP"] = {
310344,
},
["Mormorii di Pazzia"] = {
310351,
310352,
310358,
310359,
310380,
310381,
},
["Pazzia Scatenata"] = {
310361,
},
["Immunità dell'Inquisitore"] = {
310364,
},
["Sacrificio a N'zoth"] = {
310397,
},
["Pronto al Sacrificio"] = {
310400,
},
["[DNT] Ping - Beam Puzzle Backup"] = {
310401,
},
["Frenesia Divorante"] = {
310402,
310403,
313720,
315194,
1264670,
1264678,
1264755,
},
["Solidificazione"] = {
310405,
},
["Tributo d'Animum"] = {
310408,
319038,
319059,
348597,
},
["Abomination - Choose"] = {
310429,
},
["Inversione: Avventato"] = {
310450,
},
["Inversione: Non Guardare"] = {
310451,
},
["Armi dell'Ordine"] = {
310454,
311054,
311075,
311123,
312106,
312951,
314473,
387179,
387181,
387184,
387185,
440345,
},
["[DNT] Create Bearer Scroll"] = {
310456,
},
["[DNT] Create Watcher Scroll"] = {
310457,
},
["[DNT] Create Collector Scroll"] = {
310458,
},
["[DNT] Clean Up Soul Drag"] = {
310459,
},
["Inversione: Piedi Bruciati"] = {
310462,
},
["[DNT] Soul Ping End"] = {
310465,
},
["Dimensioni Fatate"] = {
310466,
},
["Faerie Sized - Cancel"] = {
310467,
},
["Cancel Aura: Hunting Inquisitor 01 [DNT]"] = {
310473,
},
["Esecuzione Prigioniero"] = {
310475,
310476,
310477,
},
["Miasma del Vuoto"] = {
310478,
310499,
},
["Presidio di Salvataggio"] = {
310479,
},
["Granata Spaccanoci"] = {
310484,
321269,
321271,
},
["Mina d'Ombra"] = {
310485,
321278,
321283,
321346,
},
["Lanciatore di Bolas a Bomba"] = {
310486,
},
["Stivali Ridistributori dell'Impeto"] = {
310490,
322227,
322231,
330914,
},
["Cannone del Disturbatore Gravimetrico"] = {
310492,
321635,
341717,
},
["Trappola 4N1M4"] = {
310493,
330338,
330609,
343987,
},
["Sfasatore Dimensionale"] = {
310495,
321405,
321422,
},
["Elettrosalto"] = {
310496,
321419,
321425,
},
["Restituitore di Danni"] = {
310497,
321473,
321476,
321503,
},
["Cancel Aura: Hunting Inquisitor 02 [DNT]"] = {
310498,
},
["Visori Ectoplasmici Flessibili"] = {
310501,
},
["Cancel Aura: Hunting Inquisitor 03 [DNT]"] = {
310503,
},
["Visori Ectoplasmici Terrestri"] = {
310504,
},
["Cancel Aura: Hunting Inquisitor 04 [DNT]"] = {
310505,
},
["Cancel Aura: Hunting Inquisitor 05 [DNT]"] = {
310506,
},
["Visori Ectoplasmici Articolati"] = {
310507,
},
["Cancel Aura: Hunting Inquisitor 06 [DNT]"] = {
310508,
},
["Visori Ectoplasmici Rinforzati"] = {
310509,
},
["Cancel Aura: Hunting Inquisitor 07 [DNT]"] = {
310510,
},
["Cancel Aura: Hunting Inquisitor 08 [DNT]"] = {
310511,
},
["Cancel Aura: Hunting Inquisitor 09 [DNT]"] = {
310512,
},
["Microcondensatore Necrostatico"] = {
310513,
332979,
332992,
339564,
},
["Cancel Aura: Hunting Inquisitor 10 [DNT]"] = {
310514,
},
["Acceleratori Idrodinamici"] = {
310515,
},
["9.0 Engineering - Modified Crafting Reagent 03"] = {
310516,
},
["9.0 Engineering - Modified Crafting Reagent 04"] = {
310517,
},
["Manciata di Viti di Laestrite"] = {
310522,
},
["9.0 Professions - REUSE ME"] = {
310523,
},
["Abrasivo Lucidante Poroso"] = {
310524,
},
["Molla dalle Spire Mortali"] = {
310525,
},
["Ingranaggio Vermipotenziato"] = {
310526,
},
["9.0 Engineering - Reagent 06"] = {
310528,
},
["9.0 Engineering - Reagent 07"] = {
310529,
},
["9.0 Engineering - Reagent 08"] = {
310532,
},
["Ingrossatore Ottico del Bersaglio"] = {
310533,
321533,
321536,
330038,
},
["Mirino a Raggi Infraverdi"] = {
310534,
321532,
321535,
329666,
},
["Generatore di Tunnel Spaziotemporali: Terretetre"] = {
310535,
},
["Invertitore di Forza Vitale di Precisione"] = {
310536,
},
["Ingegneria di Shadowlands"] = {
310539,
310542,
},
["Alkorn Primordiale"] = {
310551,
},
["Inizio Accumuli Equilibrio Naturale"] = {
310553,
310558,
310569,
},
["Danni di Dunmira"] = {
310559,
},
["Alkorn in Deterioramento"] = {
310560,
312863,
},
["Mormorii di Tradimento"] = {
310561,
310563,
},
["Radiosità di Azeroth"] = {
310564,
310565,
314819,
316271,
318741,
318744,
318761,
318762,
318763,
318764,
319258,
},
["Accumuli dell'Anziana Dunmira"] = {
310566,
},
["Tradito"] = {
310567,
},
["Trasporto Vassoio dell'Aspirante"] = {
310568,
328840,
338429,
358517,
358539,
},
["[DNT] Heal Dunmira"] = {
310570,
},
["[DNT] Damage Alkorn"] = {
310571,
},
["Cancel All \"Balance of Nature\" Auras"] = {
310572,
312822,
},
["Cancel All Deterioration Auras"] = {
310575,
},
["[DNT] Cancel In Pod Choice Vehicle"] = {
310577,
},
["[DNT] Kill Credit: Prepare the Forge"] = {
310585,
324946,
},
["Cosmetic Cloak"] = {
310587,
},
["Summon Soul [DNT]"] = {
310589,
310628,
311777,
311788,
311878,
},
["Cosmetic - Ardenweald Druid State [DNT]"] = {
310590,
},
["Protettore Vigile"] = {
310592,
310595,
310597,
310599,
310600,
310601,
310602,
},
["[DNT] Raw Material Visual"] = {
310598,
},
["[DNT] Commune with Tirna Vaal"] = {
310612,
},
["Camuffamento da Indegno"] = {
310616,
},
["Ping Soul Guardians [DNT]"] = {
310618,
},
["Pavimento Tossico"] = {
310619,
},
["Reverse Cast: Ritual Beam [DNT]"] = {
310621,
311995,
},
["Comunione con Tirna Vaal"] = {
310622,
310624,
},
["Cancel: Soul Ward [DNT]"] = {
310625,
},
["Reverse Cast: Summon Soul [DNT]"] = {
310626,
},
["Trasporto Pezzo di Costrutto"] = {
310630,
312488,
312589,
319398,
319399,
},
["Trasporto Vassoio dell'Aspirante con Bobina"] = {
310632,
},
["Trasporto Stoffa"] = {
310634,
},
["[DNT] Stack Test"] = {
310636,
},
["[DNT] Kill Credit: Aura Stacks"] = {
310637,
},
["Calore della Forgia"] = {
310638,
},
["Eruzione d'Animum"] = {
310639,
323373,
331997,
},
["[DNT] Low Heat Warning"] = {
310641,
},
["[DNT] High Heat Warning"] = {
310642,
},
["[DNT] Anima Surge"] = {
310645,
},
["Aggiunta Carburante"] = {
310646,
},
["Apertura Sfiato"] = {
310647,
},
["[DNT] All Dialogue Cooldown"] = {
310650,
},
["[DNT] Forge Heat Area Restriction"] = {
310651,
},
["Bound Soul [DNT]"] = {
310652,
316770,
317279,
317280,
318404,
319576,
329361,
344901,
346745,
350912,
351354,
},
["Evocazione: Scarabei"] = {
310654,
},
["Animazione Alkorn Primordiale"] = {
310655,
},
["Backup Credit"] = {
310657,
342424,
1242169,
},
["Animazione Anziana Dunmira"] = {
310658,
},
["Soul Ritual: Soul to Well [DNT]"] = {
310661,
316885,
325557,
},
["Esca per Sogliole Perdute"] = {
310663,
331688,
},
["Esca per Ricciole Iridescenti"] = {
310664,
331692,
},
["Esca per Lucci Branchiargento"] = {
310665,
331690,
},
["Esca per Pesci Ossei Butterati"] = {
310666,
331695,
},
["Esca per Piranha Pinnaspina"] = {
310667,
331699,
},
["Esca per Pesci Elisi"] = {
310668,
331698,
},
["Canna da Pesca Intrecciata"] = {
310669,
},
["[DNT] Just Right Warning"] = {
310673,
},
["The Brokers Angle'r - Bait Aura"] = {
310674,
},
["Pesca di Shadowlands"] = {
310675,
310676,
},
["Spargimento Polvere Fatata"] = {
310677,
},
["[DNT] Cosmetic - Periodic Explosion"] = {
310678,
},
["Cinturone di Teschi"] = {
310679,
},
["[DNT] Armor Piece Cosmetic"] = {
310683,
},
["[DNT] Event Interrupt"] = {
310684,
},
["[DNT] Kill Credit: Assist Forgelite"] = {
310685,
},
["Transform [DNT]"] = {
310686,
400593,
431566,
465540,
467096,
},
["Bloccaggio armatura"] = {
310687,
},
["Regressione Degenerata"] = {
310688,
310691,
310692,
310693,
310694,
310695,
310696,
310697,
310698,
310699,
310703,
},
["Fiamme della Mietitura"] = {
310690,
310705,
310710,
310711,
311194,
311195,
311202,
311947,
311959,
311964,
},
["Trasporto Vassoio dell'Aspirante con Globo dell'Animum"] = {
310702,
},
["Summon Abomination - Visual"] = {
310707,
},
["Carry Me Away [DNT]"] = {
310716,
},
["Abomination - Ride V2"] = {
310717,
},
["Abomination - Ride V3"] = {
310718,
},
["Abomination - Ride V4"] = {
310719,
},
["Carneficina d'Élite"] = {
310720,
312456,
472241,
1215782,
1215783,
},
["Benedizione Modesta"] = {
310722,
},
["Strappo d'Animum"] = {
310724,
},
["Abomination - Sniff V2"] = {
310725,
},
["Abomination - Sniff V3"] = {
310726,
},
["Abomination - Sniff V4"] = {
310727,
},
["Trapped Soul [DNT]"] = {
310729,
},
["Abomination - DPS V2"] = {
310730,
},
["Abomination - DPS V3"] = {
310731,
},
["Abomination - DPS V4"] = {
310732,
},
["Abomination - Tank V2"] = {
310734,
},
["Abomination - Tank V3"] = {
310735,
},
["Abomination - Tank V4"] = {
310736,
},
["Summon Abomination - Reset"] = {
310742,
},
["Visualizzazione Ricordo"] = {
310743,
315330,
},
["Maestro delle Menzogne"] = {
310747,
},
["Vilmercanzia"] = {
310751,
310759,
},
["Teletrasporto: Durotar"] = {
310752,
},
["Trasporto Pergamene sul Vassoio"] = {
310757,
},
["[DNT] Challenge Aspirant 01"] = {
310760,
},
["[DNT] Challenge Aspirant 02"] = {
310761,
},
["Fiala di Viscidume Caustico"] = {
310763,
},
["Mietitura Degenerata"] = {
310765,
327016,
},
["Evocazione: Antico Manufatto"] = {
310767,
},
["Camuffamento Disponibile"] = {
310774,
},
["Stoneborn Can Wake [DNT]"] = {
310778,
},
["Statua di Litogeno Maschio"] = {
310782,
310978,
319098,
329351,
},
["Reverse Cast Mirror Image"] = {
310783,
},
["Pompaggio Sangue"] = {
310788,
310793,
319005,
319006,
},
["Abomination - Visual - Extra - Crown"] = {
310789,
},
["Generic Ride Aura Seat 1 with Flight"] = {
310791,
},
["Abomination - Visual - Extra - Gas"] = {
310802,
},
["Pazienza di Andira"] = {
310805,
328074,
},
["Abomination - Visual - Extra - Arrows"] = {
310810,
},
["Abomination - Visual - Prop - Green Doll"] = {
310811,
},
["Gioco in Corso"] = {
310812,
},
["Non Divertente!"] = {
310813,
},
["Abomination - Visual - Extra - Bugs"] = {
310815,
},
["Keeping Conversation"] = {
310816,
},
["Risposta Appropriata"] = {
310820,
},
["Abomination - Visual - Prop - Skull Protector"] = {
310824,
},
["Reattore a Scintilla"] = {
310827,
},
["Abomination - Visual - Extra - Impaled Skull"] = {
310828,
},
["Assalto Disorientante"] = {
310830,
},
["Abomination - Visual - Extra - Papers"] = {
310831,
},
["Pugnale Fosco"] = {
310834,
},
["Armi Caricate"] = {
310835,
},
["Raffica di Lame d'Ombra"] = {
310836,
},
["Void Trap Ping"] = {
310837,
},
["Spazzata Oscura"] = {
310838,
452032,
1234524,
1234534,
},
["Canto Funebre dalle Profondità"] = {
310839,
310840,
},
["Sfera Solare"] = {
310849,
},
["Anello di Nuvole Verticale"] = {
310850,
},
["[DNT] Feign Death - Azerite Shards"] = {
310853,
},
["Evocazione: Fauno"] = {
310854,
310867,
313367,
313368,
},
["Trasporto Bobina"] = {
310857,
},
["[DNT] Kill Credit: First Cleansing Completed"] = {
310858,
},
["[DNT] Magni Teleport Out"] = {
310859,
},
["[DNT] Kill Credit: Vesper of Clarity"] = {
310860,
},
["[DNT] Kill Credit: Reflect on Life"] = {
310861,
},
["[DNT] Kill Credit: Don the Vestments"] = {
310862,
},
["Paramenti Rituali dei Kyrian"] = {
310863,
314669,
},
["Suono di Campana"] = {
310864,
},
["Abomination - Visual - Extra - Collector Dash"] = {
310865,
},
["Grancalzari di Stoffa Ammantata"] = {
310869,
},
["Tonaca di Stoffa Ammantata"] = {
310870,
},
["Cappa di Stoffa Ammantata"] = {
310871,
},
["Mezzi Guanti di Stoffa Ammantata"] = {
310872,
},
["Cappuccio di Stoffa Ammantata"] = {
310873,
},
["Pantaloni di Stoffa Ammantata"] = {
310874,
},
["Guardaspalle di Stoffa Ammantata"] = {
310875,
},
["Cintura di Stoffa Ammantata"] = {
310876,
},
["Bracciali di Stoffa Ammantata"] = {
310877,
},
["Grancalzari Velati di Tetro"] = {
310878,
332030,
332065,
338997,
350378,
},
["Tonaca Velata di Tetro"] = {
310879,
332031,
332066,
338996,
},
["Cappa Velata di Tetro"] = {
310880,
332032,
332067,
338995,
},
["Mezzi Guanti Velati di Tetro"] = {
310881,
332033,
332068,
338998,
},
["Cappuccio Velato di Tetro"] = {
310882,
332034,
332069,
339000,
},
["Pantaloni Velati di Tetro"] = {
310883,
332035,
332070,
339001,
},
["Guardaspalle Velati di Tetro"] = {
310884,
332036,
332071,
339002,
},
["Cintura Velata di Tetro"] = {
310885,
332037,
332072,
339003,
},
["Bracciali Velati di Tetro"] = {
310886,
332038,
332073,
339004,
},
["Calzari con Lacci d'Ombra"] = {
310896,
},
["Tunica con Lacci d'Ombra"] = {
310897,
},
["Mantello con Lacci d'Ombra"] = {
310898,
},
["Mitene con Lacci d'Ombra"] = {
310899,
},
["Copricapo con Lacci d'Ombra"] = {
310900,
},
["Calzoni con Lacci d'Ombra"] = {
310901,
},
["Coprispalle con Lacci d'Ombra"] = {
310902,
},
["Fascione con Lacci d'Ombra"] = {
310903,
},
["Polsiere con Lacci d'Ombra"] = {
310904,
},
["Bende di Stoffa Ammantata Pesanti"] = {
310923,
},
["Bende di Stoffa Ammantata"] = {
310924,
},
["Sacchetto dell'Artigiano"] = {
310933,
332684,
},
["Ornamenti Magici d'Incantamento 01"] = {
310941,
310946,
},
["Ornamenti Magici d'Incantamento 02"] = {
310942,
310947,
},
["Ornamenti Magici d'Incantamento 03"] = {
310943,
310948,
},
["Sartoria di Shadowlands"] = {
310949,
310950,
},
["Contusione Caricata"] = {
310951,
310952,
310954,
311071,
311072,
368465,
368466,
368712,
368714,
382768,
382780,
382783,
},
["Amica Farfalla"] = {
310953,
},
["Permanent Feign Death (Bound, Sitting)"] = {
310955,
},
["Slow Fall + Safe Fall"] = {
310963,
348053,
},
["Periodic: Cast Missile [DNT]"] = {
310970,
312025,
354470,
},
["Missile: Summon Manifestation [DNT]"] = {
310972,
312026,
354471,
},
["Scia d'Animum"] = {
310974,
310975,
},
["Summon Manifestation [DNT]"] = {
310977,
312027,
354472,
},
["Vomitus"] = {
310979,
},
["Random Maw Stuff"] = {
310981,
310982,
},
["Summon Sentry Bunny"] = {
310983,
311297,
},
["Ali di Dicchiupo"] = {
310988,
310989,
310993,
337699,
337700,
341685,
347904,
},
["Cosmetic - ChannelCastOmni Breakable (Revendreth Anima)"] = {
310991,
},
["Planata di Dicchiupo"] = {
310994,
310997,
343514,
},
["Trasporto Sedia"] = {
310995,
},
["Atterraggio di Dicchiupo"] = {
310996,
},
["Trappola del Cestino Scattata"] = {
310998,
311771,
},
["Evocazione: Piducchio"] = {
310999,
311006,
323307,
323308,
},
["Trasporto Reliquie in Ginocchio"] = {
311001,
},
["Cosmetic - Hold Candelabra (Dredger)"] = {
311009,
},
["Discussion Credit"] = {
311011,
311012,
},
["Eruzione Mostruosa"] = {
311014,
311015,
311016,
},
["Evocazione: Scoiattolo Spiritico"] = {
311022,
311024,
328233,
},
["Frantumazione del Terrore"] = {
311023,
314883,
},
["[DNT] Unused"] = {
311026,
321983,
375702,
},
["Dottore della Pestilenza"] = {
311033,
},
["Gratitudine Silenziosa"] = {
311035,
},
["[DNT] Summon Malfunctioning Gatamatos"] = {
311038,
},
["Verso la Follia"] = {
311041,
},
["[DNT] Force Cast Meditation"] = {
311044,
},
["Evocazione: Lontra Spiritica"] = {
311047,
311048,
},
["Evocazione: Felino Spiritico"] = {
311055,
311056,
},
["Maw Cosmetic"] = {
311057,
313045,
326326,
347433,
},
["Coperto di Polvere Luccicante"] = {
311058,
},
["Evocazione: Gufo Spiritico"] = {
311059,
311060,
},
["Ispezione Cestino"] = {
311062,
},
["[DNT] Soul Mirror Cover"] = {
311063,
},
["[DNT] Trigger 01"] = {
311064,
},
["[DNT] Credit Ping"] = {
311067,
},
["Introspezione Profonda"] = {
311068,
311077,
311079,
},
["[DNT] Summon Wave 01 Creature"] = {
311070,
},
["[DNT] Summon Wave 02 Creature"] = {
311076,
},
["[DNT] Trigger 02"] = {
311078,
},
["Sepolto"] = {
311080,
331225,
395798,
},
["[DNT] Trigger 03"] = {
311082,
},
["Kyrian"] = {
311083,
321076,
341774,
},
["Lucidità Opprimente"] = {
311085,
},
["Cancel and Cleanup conversations [DNT]"] = {
311087,
},
["Sepoltura Gorm"] = {
311088,
},
["Controllore Cupola"] = {
311089,
318797,
318800,
},
["Condensazione del Vuoto"] = {
311091,
311097,
311098,
},
["Ping Squirrel"] = {
311092,
326677,
},
["Arrampicata sul Muro"] = {
311096,
312354,
},
["Rimozione Sepoltura Gorm"] = {
311100,
},
["Cancel All Spirit Summons"] = {
311101,
},
["[DNT] Magni Teleport In"] = {
311102,
},
["Alito Profumato di Menta"] = {
311103,
},
["Lacci Leggerissimi"] = {
311107,
},
["Ammi Conversation"] = {
311108,
},
["Danza"] = {
311113,
311773,
},
["Battito d'Ali di Dicchiupo"] = {
311115,
},
["Lontra Spiritica Appena Salvata"] = {
311118,
},
["Felino Spiritico Appena Salvato"] = {
311119,
},
["Gufo Spiritico Appena Salvato"] = {
311120,
},
["Carapace Serrato"] = {
311121,
},
["Runasalda"] = {
311125,
},
["Corte dell'Inverno"] = {
311126,
},
["Oblio del Peccato"] = {
311127,
},
["[DNT] Ping - Sanctuary RP"] = {
311128,
},
["Energia Calmante"] = {
311129,
},
["Dardo d'Animum"] = {
311133,
318221,
318223,
319296,
319297,
323538,
324526,
327014,
328601,
336768,
343622,
362383,
364236,
364241,
},
["Cosmetic - Pouring Liquid"] = {
311134,
316196,
},
["Gatamatos è Vicino"] = {
311135,
311157,
347859,
},
["Ispezione Acchiappasogni"] = {
311136,
},
["Beneficio dell'Animum"] = {
311137,
},
["Rigenerazione dell'Animum"] = {
311138,
326540,
330775,
330937,
345563,
},
["Kill Credit: Dreamcatcher Filled"] = {
311140,
},
["Periodic - Credit for filling Dreamcatcher"] = {
311141,
},
["[DNT] Dismiss Gatamatos"] = {
311142,
},
["Cadence Conversation"] = {
311146,
},
["Gruppo 1 Conversazione"] = {
311147,
},
["Ululato della Tempesta"] = {
311148,
311149,
311155,
436420,
436421,
},
["Gruppo 2 Conversazione"] = {
311150,
},
["Gruppo 3 Conversazione"] = {
311151,
},
["Gruppo 4 Conversazione"] = {
311152,
},
["Gruppo 5 Conversazione"] = {
311153,
},
["Rimozione di Tutte le Scelte"] = {
311154,
},
["[DNT] Summon Gatamatos"] = {
311156,
347860,
},
["Rigenerazione da Incubo"] = {
311161,
},
["Madre dei Serpenti"] = {
311164,
311165,
311169,
311170,
311171,
},
["Sedia Adorna"] = {
311174,
311175,
},
["Barlume d'Infinito"] = {
311176,
314118,
314125,
},
["Difensore di Torgast"] = {
311180,
},
["Teletrasporto Speculare: Torre dei Redelav"] = {
311183,
},
["Respiro dei Morenti"] = {
311185,
311186,
311187,
311188,
},
["Cosmetic - ChannelCastOmni Breakable (Venthyr - Sinstone + Anima)"] = {
311191,
},
["Vigore Elisio"] = {
311193,
357996,
364930,
},
["Trasporto Pietra del Peccato 1"] = {
311196,
},
["Teletrasporto: Meccagon"] = {
311204,
},
["Salute al Re!"] = {
311208,
},
["Forza Unificata"] = {
311210,
311211,
311212,
311213,
311304,
311306,
313643,
},
["Scintilla dell'Ispirazione"] = {
311214,
311215,
311216,
311217,
},
["Teletrasporto: Incursione di N'zoth"] = {
311219,
},
["Teletrasporto Trivella al Torvo Beone (Portale)"] = {
311220,
},
["Anello della Purificazione"] = {
311224,
311226,
},
["Teletrasporto: Irathion"] = {
311227,
},
["Teletrasporto: Maut"] = {
311228,
},
["Confisca..."] = {
311229,
},
["Teletrasporto: Profeta Skitra"] = {
311230,
},
["Globo Guida"] = {
311231,
},
["Teletrasporto: Ka'zir e Zek'tix"] = {
311232,
},
["Teletrasporto: Inquisitrice Oscura Xanesh"] = {
311233,
},
["Teletrasporto: Vexiona"] = {
311234,
},
["Teletrasporto: Shad'har l'Insaziabile"] = {
311235,
},
["Teletrasporto: Il'gynoth, Corruzione Rinata"] = {
311236,
},
["Teletrasporto: Ra-Den il Detronizzato"] = {
311237,
},
["Teletrasporto: Drest'agath"] = {
311238,
},
["Teletrasporto: Carapace di N'zoth"] = {
311239,
},
["Teletrasporto: Mente di N'zoth"] = {
311240,
},
["Uova Vivaci"] = {
311242,
},
["[DNT] Cosmetic Area Trigger"] = {
311243,
},
["Sparizione Evocazioni Globo Guida"] = {
311244,
},
["Grazia di Kalisthene"] = {
311245,
},
["[DNT] Placeholder RP Ping"] = {
311246,
},
["Fiala dell'Autoconservazione"] = {
311248,
},
["Placeholder: Covenent Ability"] = {
311251,
},
["Animum Prosciugato"] = {
311253,
311298,
319895,
},
["Coilhead Kill"] = {
311254,
},
["Kill Credit: Dreamcatcher Reached"] = {
311263,
},
["Evocazione dalle Profondità"] = {
311266,
},
["Certificato dell'Esploratore"] = {
311270,
},
["Lancio Potenza"] = {
311271,
},
["Cadavere Infestato"] = {
311275,
},
["Lettera Eversiva"] = {
311276,
},
["Rigenerazione Vacua"] = {
311277,
},
["Trasporto Barile di Animum"] = {
311278,
311286,
},
["Spolverata d'Animum"] = {
311281,
311282,
311283,
311284,
313090,
},
["Jennifusa"] = {
311289,
},
["Abominio del Bastione"] = {
311290,
343929,
},
["Totem del Vespro"] = {
311293,
312955,
324386,
324519,
324520,
324522,
324549,
356790,
356791,
375956,
375961,
375962,
375963,
375964,
375973,
},
["[DNT] Broken Effect"] = {
311294,
},
["Coda per Rivafosca (Eroica)"] = {
311301,
},
["[DNT] Broken Floor"] = {
311307,
},
["Forza del Custode"] = {
311308,
311309,
311310,
311311,
},
["Inversione: Seguito dalle Ombre"] = {
311312,
},
["[DNT] Summon Tentacle"] = {
311313,
},
["Conversation: Sitting"] = {
311319,
},
["Colpi Finali"] = {
311320,
311321,
},
["Mannaia Maledetta"] = {
311323,
},
["Schemi dei Tormenti"] = {
311330,
311334,
311335,
311336,
311395,
},
["Coda per la Battaglia di Rivafosca Eroica"] = {
311337,
311341,
},
["Trasformazione del Segugio Infernale"] = {
311346,
311347,
311350,
311352,
311356,
311357,
},
["[DNT] Tentacle Death"] = {
311351,
311353,
},
["Corona di Fiori di Gunn"] = {
311354,
},
["Void Realm Phase In"] = {
311358,
},
["Ottenere la Cavalcatura Ape"] = {
311359,
},
["Kill Credit: Eat the Grand Feast"] = {
311365,
},
["Tocco del Corruttore"] = {
311367,
311401,
},
["Allineamento Parallelo"] = {
311371,
311372,
},
["[DNT] Generic - Flying Kyrian Beam Channel"] = {
311374,
336607,
},
["[DNT] Generic - Flying Kyrian Channel Omni"] = {
311375,
},
["[DNT] Generic - Flying Kyrian Channel Directed"] = {
311376,
},
["[DNT] Collapsing"] = {
311377,
311379,
},
["Emanazioni del Crepuscolo"] = {
311378,
311380,
},
["Kill Credit: Calibrated Mawstone Used"] = {
311381,
},
["Recisione del Vuoto"] = {
311382,
1266715,
1266718,
},
["Sincronizzazione"] = {
311384,
313360,
313452,
1226993,
1226996,
1227037,
},
["Lancio Polvere di Sbuffopetalo"] = {
311385,
},
["Follia: Entomofobia"] = {
311389,
311390,
311521,
311524,
311525,
311526,
311527,
},
["[DNT] Channel Anima"] = {
311391,
311393,
},
["Deflusso"] = {
311394,
},
["Raggio Cavo Statico"] = {
311396,
},
["[DNT] Shock"] = {
311397,
},
["Fioritura di Lame"] = {
311399,
311400,
},
["Sangue Accelerato"] = {
311402,
},
["Inchiostro Ombrale"] = {
311405,
},
["Inchiostro Luminoso"] = {
311406,
},
["Codice Defunto da Poco"] = {
311408,
},
["Contratto - Ascesi"] = {
311409,
311458,
},
["Contratto - Caccia Selvaggia"] = {
311410,
311459,
},
["Contratto - Armata Imperitura"] = {
311411,
311460,
},
["Contratto - Corte dei Mietitori"] = {
311412,
311457,
},
["Granpestatura di Bocciolo della Morte"] = {
311413,
},
["Granpestatura di Torcia della Veglia"] = {
311414,
},
["Granpestatura di Vedovia"] = {
311415,
},
["Granpestatura di Bulbosso"] = {
311416,
},
["Granpestatura di Fior di Gloria"] = {
311417,
},
["Granpestatura di Ombranotte"] = {
311418,
},
["Ordinanza del Saccheggio delle Tombe"] = {
311423,
311649,
311650,
},
["Codice della Mente Ferma"] = {
311424,
324028,
324029,
},
["Tomo della Mente Ferma"] = {
311425,
321923,
},
["Carta di Lunacupa della Morte"] = {
311441,
},
["[DNT] [REUSE ME] [MTMM]"] = {
311443,
},
["Mazzo dell'Indomabile"] = {
311444,
},
["Runa Vantus - Alagrigia"] = {
311445,
311500,
},
["Runa Vantus - Distruttore Famelico"] = {
311446,
311501,
},
["Runa Vantus - Ingegnere Xy'mox"] = {
311447,
311502,
367123,
367124,
},
["Runa Vantus - Salvezza del Re del Sole"] = {
311448,
311503,
},
["Runa Vantus - Dama Inerva Venascura"] = {
311449,
311504,
},
["Runa Vantus - Concilio del Sangue"] = {
311450,
311505,
},
["Runa Vantus - Picchiapoltiglia"] = {
311451,
311506,
},
["Runa Vantus - Generali della Legione di Pietra"] = {
311452,
311507,
},
["Runa Vantus - Castello di Nathria"] = {
311453,
311685,
},
["CC Soul Flay Creature Cosmetics"] = {
311455,
},
["Detonazione Roboante"] = {
311456,
},
["Ordinanza della Resistenza Ultraterrena"] = {
311461,
},
["Ordinanza delle Urla di Battaglia Ultraterrene"] = {
311462,
},
["Ordinanza dell'Intelletto Ultraterreno"] = {
311463,
},
["Asso di Putrescenza"] = {
311464,
},
["Due di Putrescenza"] = {
311465,
},
["Tre di Putrescenza"] = {
311466,
},
["Quattro di Putrescenza"] = {
311467,
},
["Cinque di Putrescenza"] = {
311468,
},
["Sei di Putrescenza"] = {
311469,
},
["Sette di Putrescenza"] = {
311470,
},
["Otto di Putrescenza"] = {
311471,
},
["Asso di Riposo"] = {
311474,
},
["Due di Riposo"] = {
311475,
},
["Tre di Riposo"] = {
311476,
},
["Quattro di Riposo"] = {
311477,
},
["Cinque di Riposo"] = {
311478,
},
["Sei di Riposo"] = {
311479,
},
["Sette di Riposo"] = {
311480,
},
["Otto di Riposo"] = {
311481,
},
["Asso di Voracità"] = {
311483,
},
["Due di Voracità"] = {
311484,
},
["Tre di Voracità"] = {
311485,
},
["Quattro di Voracità"] = {
311486,
},
["Cinque di Voracità"] = {
311487,
},
["Sei di Voracità"] = {
311488,
},
["Sette di Voracità"] = {
311489,
},
["Otto di Voracità"] = {
311490,
},
["Celerità Vorace"] = {
311491,
},
["Asso d'Indomabile"] = {
311492,
},
["Due d'Indomabile"] = {
311493,
},
["Tre d'Indomabile"] = {
311494,
},
["Quattro d'Indomabile"] = {
311495,
},
["Cinque d'Indomabile"] = {
311496,
},
["Sei d'Indomabile"] = {
311497,
},
["Sette d'Indomabile"] = {
311498,
},
["Otto d'Indomabile"] = {
311499,
},
["Coagulazione del Sangue"] = {
311508,
465862,
465866,
465867,
469088,
469092,
},
["Scarica di Sangue Coagulato"] = {
311509,
},
["Evocazione: Fantasmi"] = {
311511,
311515,
},
["[DNT] Germinating Spore"] = {
311514,
},
["Premi l'Interruttore!"] = {
311519,
},
["Sguardo da Incubo"] = {
311520,
311522,
311523,
},
["Evocazione: MekkaT"] = {
311542,
},
["Flayed Soul Creature Cosmetics"] = {
311543,
},
["Ascia Dinamica"] = {
311549,
343592,
343596,
343598,
343600,
343602,
},
["Paura del Vuoto"] = {
311550,
311552,
314614,
},
["[DNT] Origination Protocol Image"] = {
311555,
},
["Follia: Intento Instabile"] = {
311557,
311560,
},
["Intento Instabile"] = {
311558,
311631,
311638,
},
["[DNT] Summon Minos Mobs"] = {
311559,
},
["[DNT] Summon Nikolon"] = {
311566,
351247,
},
["[DNT] Dummy Ping - Leave Area Trigger"] = {
311567,
},
["[DNT] Dummy Ping - Enter Area Trigger"] = {
311569,
},
["Risveglio di Meccatork"] = {
311573,
},
["Fendente Mostruoso"] = {
311574,
},
["Organo Danneggiato"] = {
311577,
},
["Invitato"] = {
311578,
},
["[DNT] Personal Phase"] = {
311580,
315286,
321154,
350822,
},
["[DNT] Instantly Despawn Personal Phase"] = {
311582,
},
["[DNT] Force Nearby Players to Send Event"] = {
311585,
311588,
311590,
},
["[DNT] Send Event 02"] = {
311586,
},
["[DNT] Send Event 03"] = {
311587,
},
["[DNT] Send Event 04"] = {
311589,
},
["Void Orb Stalker Visual"] = {
311591,
},
["Raggio del Globo del Vuoto"] = {
311592,
},
["[DNT] Attack of the Dark Kyrian RTC - FTB"] = {
311593,
},
["Ricettacolo delle Visioni Orripilanti"] = {
311594,
311597,
311599,
313708,
313710,
},
["[DNT] Attack of the Dark Kyrian RTC"] = {
311595,
},
["Visioni Coalescenti"] = {
311600,
},
["[DNT] Formation Selection"] = {
311601,
311604,
311605,
},
["Kill Credit -Latchpick Looted"] = {
311607,
},
["Kill Credit - Lens Looted"] = {
311608,
},
["Apparizione Psichicus"] = {
311609,
},
["Trasformazione Inseguitore Occhio della Mente"] = {
311610,
},
["Mostra della Necropoli"] = {
311611,
323907,
},
["Abomination - Visual - Extra - Flies"] = {
311612,
},
["Abomination - Visual - Prop - Pirate Flag"] = {
311613,
},
["Abomination - Visual - Prop - Top Hat"] = {
311614,
},
["Abomination - Visual - Prop - Dash's Pack"] = {
311615,
},
["Scelta Espansione - Alleanza"] = {
311616,
},
["Lenti Decifranti"] = {
311617,
311618,
311640,
},
["Teletrasporto: Occhio della Mente"] = {
311621,
},
["Torrente Ardente"] = {
311623,
311624,
311627,
},
["Mazzo del Riposo"] = {
311625,
333812,
},
["Creazione Mazzo dell'Indomabile"] = {
311626,
},
["Creazione Mazzo della Voracità"] = {
311628,
},
["Mazzo della Putrescenza"] = {
311629,
},
["Lancio Sacco Pieno di Monete"] = {
311630,
311635,
},
["Sacco Pieno di Monete"] = {
311633,
311644,
},
["Occhio Misterioso"] = {
311636,
321044,
},
["Vento del Terrore"] = {
311639,
1258174,
1260720,
},
["Kill Credit: All Gorm Burrows Collapsed"] = {
311642,
},
["Ritorno al Sepolcro di Faol"] = {
311643,
},
["Fregio dei Rajani"] = {
311646,
},
["Fregio della Coalizione di Uldum"] = {
311647,
},
["Nebbia Sciamante"] = {
311648,
311730,
312546,
337043,
},
["Pietra della Purificazione"] = {
311651,
},
["Riparazione Focus"] = {
311653,
},
["Evocazione: Matriarca Gorm"] = {
311658,
312446,
},
["In un Sol Boccone"] = {
311659,
},
["Arrivo Matriarca Gorm"] = {
311662,
},
["Cosmetic - Hold Lantern - Breakable (Venthyr)"] = {
311665,
},
["Cancel Shortcut Summon (DNT)"] = {
311669,
344030,
397930,
},
["Evocazione: Stormo dei Draghi"] = {
311670,
397925,
},
["Shortcut Summon (DNT)"] = {
311671,
311779,
311874,
344033,
397926,
},
["Cancel Vehicle Shortcut (DNT)"] = {
311673,
344031,
397929,
},
["Poltiglia della Piaga"] = {
311675,
311676,
312833,
},
["Aiuto del Drago"] = {
311677,
397924,
},
["Pergamena del Teletrasporto del Nexus"] = {
311678,
},
["Cultist Boss - Arena Visuals"] = {
311679,
},
["Pergamena delle Radure di Tirisfal"] = {
311681,
},
["Ordine di Ricerca"] = {
311682,
311735,
311739,
323388,
323419,
340772,
340809,
340810,
340820,
340821,
},
["Guardiano della Runa"] = {
311683,
},
["Rune Visual Zap"] = {
311684,
},
["Colonna del Custode dell'Anima"] = {
311688,
},
["Spira del Custode dell'Anima"] = {
311689,
},
["Guardiano delle Rune"] = {
311693,
},
["Balzo Celeste: Radure di Tirisfal"] = {
311694,
311695,
},
["Installazione Reticolo"] = {
311702,
},
["Pergamena di Caer Darrow"] = {
311703,
},
["Pergamena di Boscovespro"] = {
311704,
311709,
},
["Ritorno a Baia del Bottino"] = {
311705,
},
["Istruzione..."] = {
311710,
},
["Pergamena delle Terre Devastate"] = {
311711,
311800,
},
["Pergamena della Foresta di Elwynn"] = {
311712,
},
["Piaga Ricondizionata"] = {
311713,
},
["Kill Credit - 1st Portal"] = {
311717,
321816,
},
["Presa della Città"] = {
311718,
},
["Scorta Fallita"] = {
311719,
},
["Unica Orda"] = {
312043,
},
["Abomination - Visual - Prop - Tea Table"] = {
311720,
},
["Rifiuto della Piaga"] = {
311723,
},
["Encomio del Campo di Battaglia"] = {
311724,
},
["Fornitura Elisir"] = {
311725,
},
["Fly to Shield Hill (DNT)"] = {
311728,
311729,
},
["Raccolta..."] = {
311733,
311734,
312965,
312966,
377887,
401199,
423485,
423490,
426798,
426801,
438781,
466771,
466794,
466800,
466804,
1295768,
1295784,
1295787,
},
["Shield Hill Teleport (DNT)"] = {
311737,
},
["Ride Hippogryph (DNT)"] = {
311740,
311741,
311742,
311751,
},
["Ritorno al Sepolcro di Uther"] = {
311749,
},
["Empowered Flying [DNT]"] = {
311752,
},
["Empowered Flying - Moving Fast [DNT]"] = {
311753,
},
["Tracciamento Disattivato"] = {
311754,
311968,
},
["Tracciamento Attivato"] = {
311755,
311971,
},
["Attenzione: Crolli"] = {
311757,
},
["Trap Self [DNT]"] = {
311762,
317352,
319710,
319929,
},
["Casata Rovotossico"] = {
311768,
},
["Ottenimento Sanità Mentale"] = {
311776,
},
["Casata Primulan"] = {
311781,
},
["Casata Venascura"] = {
311782,
},
["Casata Asprovino"] = {
311783,
},
["Casata Stagnofosco"] = {
311784,
},
["Casata Peccazanna"] = {
311785,
},
["Vermi dello Scarico"] = {
311786,
},
["Wig'nit Vehicle One Enter"] = {
311787,
},
["Riduzione e Ricrescita (1 s)"] = {
311790,
},
["Daisy Movement Aura"] = {
311793,
},
["Twigin's Ride Aura"] = {
311795,
},
["Accusatrice Fuori dalla Cripta"] = {
311797,
},
["Pergamena di Karazhan"] = {
311798,
},
["Evocazione: Camola"] = {
311799,
},
["Consiglio Utile"] = {
311801,
311802,
311803,
},
["[DNT] Summon Andira"] = {
311804,
312096,
},
["Ascolto dell'Annuncio"] = {
311817,
},
["Matriarca Gorm Respinta"] = {
311821,
312654,
312673,
},
["Bottino dello Sfidante Corrotto"] = {
311822,
311823,
311824,
311825,
311826,
},
["Tracciamento Matriarca Gorm"] = {
311827,
311965,
},
["Periodic Agony World State Puller"] = {
311828,
},
["80% Salute"] = {
311833,
},
["70% di Salute"] = {
311834,
},
["60% Salute"] = {
311835,
},
["Bottino del Combattente Corrotto"] = {
311838,
311839,
311840,
311841,
311842,
},
["FX Test Spell"] = {
311843,
},
["Bottino del Rivale Corrotto"] = {
311844,
313403,
313405,
313407,
313411,
},
["Andira è Vicina"] = {
311846,
312097,
},
["Mantenimento Candele Accese"] = {
311847,
},
["Brocca della Purezza"] = {
311850,
311851,
},
["Evocazione: Erazmin"] = {
311854,
},
["Equipaggio Incursione Cittadina"] = {
311855,
},
["Brocca del Granaio"] = {
311857,
311858,
},
["Aggregato di Gioielli Versatili"] = {
311859,
},
["Bottino Élite Corrotto"] = {
311860,
},
["Brocca di Giada"] = {
311861,
311862,
},
["Aggregato di Gioielli Letali"] = {
311863,
},
["Aggregato di Gioielli Magistrali"] = {
311864,
},
["Aggregato di Gioielli Rapidi"] = {
311865,
},
["Coppia di Gioielli Versatili"] = {
311866,
},
["Coppia di Gioielli Transzonali"] = {
311867,
},
["Coppia di Gioielli Letali"] = {
311868,
},
["Coppia di Gioielli Magistrali"] = {
311869,
},
["Coppia di Gioielli Rivitalizzanti"] = {
311870,
325492,
},
["Coppia di Gioielli Rapidi"] = {
311871,
},
["Evocazione: Aquilone di Li Li"] = {
311873,
},
["9.x Jewelcrafting - Cut Prim Stat Gem - STR"] = {
311875,
},
["9.x Jewelcrafting - Cut Prim Stat Gem - AGI"] = {
311876,
},
["9.x Jewelcrafting - Cut Prim Stat Gem - INT"] = {
311879,
},
["Vera di Laestrite Letale"] = {
311880,
},
["Vera di Laestrite Rapida"] = {
311881,
},
["Vera di Laestrite Magistrale"] = {
311882,
},
["Vera di Laestrite Versatile"] = {
311883,
},
["Anello di Peccavyr Letale"] = {
311884,
},
["Anello di Oxeina Rapida"] = {
311885,
},
["Anello di Fedrio Magistrale"] = {
311886,
},
["Anello di Solenio Versatile"] = {
311887,
},
["Pronto per Salire"] = {
311891,
},
["[DNT] Demi Lich Minigame Tracking Aura"] = {
311892,
},
["Sfregiato dal Vuoto"] = {
311893,
311912,
311986,
1244642,
},
["Remove a Stack of Demi Lich Minigame Tracking Aura"] = {
311894,
},
["Impostazione Guardaroba 1"] = {
311895,
},
["Trigger Remove Candle"] = {
311896,
},
["Ritorno a Radaluna"] = {
311897,
},
["Kill Credit: Gorm Matriarch Final Found"] = {
311900,
},
["Favore di Gunn"] = {
311901,
},
["Girocollo di Laestrite Letale"] = {
311902,
},
["Girocollo di Laestrite Rapida"] = {
311903,
},
["Girocollo di Laestrite Magistrale"] = {
311904,
},
["Girocollo di Laestrite Versatile"] = {
311905,
},
["Collana di Peccavyr Letale"] = {
311906,
},
["Collana di Oxeina Rapida"] = {
311907,
},
["Collana di Fedrio Magistrale"] = {
311908,
},
["Collana di Solenio Versatile"] = {
311909,
},
["Impostazione Guardaroba 2"] = {
311910,
},
["Impostazione Guardaroba 3"] = {
311911,
},
["Sparizione Tutte le Anime"] = {
311913,
},
["Ascolta"] = {
311915,
},
["Incantesimo"] = {
311916,
},
["Fly to Mistmantle (DNT)"] = {
311917,
311918,
},
["Saluto!"] = {
311926,
413371,
417120,
},
["Prospezione di Massa della Laestrite"] = {
311948,
},
["Prospezione di Massa del Solenio"] = {
311949,
},
["Prospezione di Massa dell'Oxeina"] = {
311950,
},
["Prospezione di Massa del Fedrio"] = {
311951,
},
["Prospezione di Massa del Peccavyr"] = {
311952,
},
["Prospezione di Massa dell'Elezio"] = {
311953,
},
["[DNT] Track Gorm Matriarch"] = {
311955,
},
["Fly to Lea Stonepaw (DNT)"] = {
311956,
311958,
},
["[DNT] Tracking Off"] = {
311961,
},
["[DNT] Tracking On"] = {
311962,
},
["Oreficeria di Shadowlands"] = {
311967,
311969,
},
["Cancel All Tracking"] = {
311974,
},
["Bound Soul: Kael'thas [DNT]"] = {
311978,
},
["Ancora della Sanità Mentale"] = {
311980,
311983,
311987,
},
["Teleport To Current Target [DNT]"] = {
311982,
400070,
1314439,
1314443,
},
["Learn Zen Pilgrimage (DNT)"] = {
311988,
},
["Apertura Visione"] = {
311992,
311996,
},
["Kill Credit: Foreman Magrok confronted"] = {
311994,
},
["Scelta Espansione - Orda"] = {
311997,
343923,
},
["Spina della Zampa"] = {
311999,
312006,
312011,
},
["Ritual Crew [DNT]"] = {
312000,
},
["Summon: The Accuser [DNT]"] = {
312002,
312074,
},
["Summon: Ritualist 1 [DNT]"] = {
312004,
},
["Summon: Ritualist 2 [DNT]"] = {
312005,
},
["Maintain Summon: Soul 3 [DNT]"] = {
312009,
},
["Summon Soul 2 [DNT]"] = {
312012,
},
["Summon Soul 3 [DNT]"] = {
312013,
},
["[DNT] Trigger Larion"] = {
312016,
},
["Rimozione Spina"] = {
312018,
},
["Maintain Summon: Soul 2 [DNT]"] = {
312020,
},
["Summon Soul 1 [DNT]"] = {
312021,
},
["Summon Soul 4 [DNT]"] = {
312022,
},
["Maintain Summon: Soul 4 [DNT]"] = {
312023,
},
["Rospo Sfregiato dal Vuoto"] = {
312029,
},
["Cucciolo Sfregiato dal Vuoto"] = {
312030,
},
["Portale: Isola Errante"] = {
312037,
},
["Leale a Sylvanas"] = {
312041,
},
["Schierato con Faucisaure"] = {
312042,
},
["Participating in Rituals [DNT]"] = {
312045,
},
["Q04 Complete [DNT]"] = {
312046,
},
["Mano sulla Roccia"] = {
312047,
},
["Summon: Ritualist 3 [DNT]"] = {
312048,
},
["Riserva di Nomi"] = {
312049,
312055,
},
["Consegna Energia"] = {
312052,
},
["Clear Mekka Wake"] = {
312059,
},
["Attiva Genny"] = {
312060,
},
["Camuffamento Rituale dei Venthyr"] = {
312061,
312062,
312064,
},
["Punizione Fatata"] = {
312063,
},
["Venthyr Ritualist Disguise [DNT]"] = {
312065,
},
["Mascheramento Identità"] = {
312066,
},
["Judgment Ritual Crew [DNT]"] = {
312067,
},
["Summon: Soul [DNT]"] = {
312068,
},
["Summon: Inquisitor Traian [DNT]"] = {
312069,
},
["Summon: Judge 1 [DNT]"] = {
312070,
},
["Summon: Judge 2 [DNT]"] = {
312071,
},
["Summon: Judge 3 [DNT]"] = {
312072,
},
["Summon: Judge 4 [DNT]"] = {
312073,
},
["Q05 Complete [DNT]"] = {
312076,
},
["Abomination - Visual - Extra - Back Hooks"] = {
312081,
},
["Carico d'Ossa"] = {
312082,
},
["Proxy Personaggio"] = {
312085,
312086,
},
["[DNT] Dismiss Andira"] = {
312092,
},
["Azshara Shackle Visuals"] = {
312094,
},
["Boccone Succoso"] = {
312099,
312311,
312316,
458068,
},
["Collisione di Azshara"] = {
312100,
312103,
},
["Taxi Nodes (DNT)"] = {
312112,
395968,
},
["Cancel Take City"] = {
312115,
},
["Intercessione"] = {
312123,
391054,
428227,
461622,
1270818,
1270841,
},
["Teletrasporto: Tetto della Necropoli"] = {
312132,
},
["Teletrasporto: Comando della Necropoli"] = {
312134,
},
["In Disuso"] = {
312142,
},
["Possesso Aculeo Osseo"] = {
312150,
},
["Discorso Ascoltato"] = {
312151,
},
["Combat Phase Aura Two"] = {
312152,
},
["Trasformazione Proibita"] = {
312154,
},
["Ego Infranto"] = {
312155,
315664,
315672,
315675,
319015,
},
["Cosmetic - Possessed Fae State"] = {
312156,
320814,
},
["Ashjra'kamas, Manto della Risolutezza"] = {
312157,
312158,
312227,
312231,
312232,
312234,
317428,
},
["Affermazione"] = {
312159,
},
["Evocazione: Ismini"] = {
312161,
313482,
},
["Utilizzo Bombardiere"] = {
312163,
},
["Cancel Bomber"] = {
312164,
},
["Cancel Aura [DNT]"] = {
312167,
317759,
334038,
335739,
336817,
337941,
343992,
347100,
354515,
368153,
381892,
384635,
392829,
400567,
400828,
406568,
408020,
409543,
412763,
413362,
418470,
421185,
430701,
433994,
446653,
448081,
450159,
453360,
454716,
454858,
463692,
465542,
467126,
467871,
468404,
472577,
1214497,
1215179,
1224272,
1224292,
1224358,
1228191,
1228269,
1228270,
1228271,
1232339,
1235673,
1237161,
1240307,
1240496,
1240548,
1240752,
1241645,
1246741,
1250070,
1288971,
},
["Retro-Estimatore"] = {
312169,
},
["Say Goodbye [DNT]"] = {
312170,
},
["Immagine delle Sale della Creazione"] = {
312171,
316265,
},
["Opened Crypt For Quest [DNT]"] = {
312172,
},
["Cripte della Redenzione"] = {
312173,
},
["Battito del Cuore Oscuro"] = {
312174,
312183,
},
["[INTERNAL, DNT] Mana Full"] = {
312177,
},
["[INTERNAL, DNT] Mana None"] = {
312179,
},
["Check For Key [DNT]"] = {
312180,
312181,
},
["Twigin - Ping"] = {
312184,
},
["Destroy All Atonement Crypt Keys [DNT]"] = {
312185,
},
["Cuore Fosco"] = {
312186,
},
["Wig'nit Vehicle Two Enter"] = {
312187,
},
["Summon: Crypt Reward Quest [DNT]"] = {
312188,
},
["Impatto Cosmetico Globo del Vuoto"] = {
312191,
},
["In Sella a Dicchiupo"] = {
312192,
312195,
312238,
323349,
328070,
334617,
353176,
},
["Rituale dell'Impavido"] = {
312193,
},
["[DNT] Flyover/Crowd Client Scene"] = {
312197,
},
["Incatenamento Immeritevoli"] = {
312202,
312940,
},
["Pantano di Il'gynoth"] = {
312203,
312204,
},
["Battle Ring Attacker Ping"] = {
312205,
},
["Wrathion Defeated Teleport"] = {
312206,
312245,
312259,
},
["Paura Casuale"] = {
312207,
},
["Teleferica dell'Animum"] = {
312208,
312219,
312247,
312254,
312255,
312256,
325926,
325931,
327505,
327506,
334231,
334241,
334244,
334250,
334313,
334317,
334351,
334354,
334357,
334358,
334362,
334363,
334405,
334420,
334421,
334422,
334423,
335018,
335022,
344448,
344461,
344463,
344493,
346169,
},
["Chiamata di N'zoth"] = {
312210,
},
["Fiuto per i Guai"] = {
312215,
},
["[DNT] Fade In"] = {
312217,
319584,
1281759,
},
["Guard Defeated Credit"] = {
312221,
},
["[DNT] Leave Area Trigger"] = {
312223,
},
["Servitori Caduti: Therum Forgiafonda"] = {
312226,
},
["Servitori Caduti: Schiavista Ul'rok"] = {
312228,
},
["Servitori Caduti: Sovrintendente Shaw"] = {
312229,
},
["Servitori Caduti: Magistro Umbric"] = {
312230,
},
["Send Event: Build Temel [DNT]"] = {
312235,
},
["Evocazione: Camole"] = {
312236,
312240,
313134,
},
["Complete: Cast Other Spells [DNT]"] = {
312239,
},
["Dicchiupo"] = {
312241,
323350,
334619,
353178,
},
["Letargo d'Ambra"] = {
312248,
312249,
},
["Inside Carapace (P2-P3 Right Side)"] = {
312250,
},
["Inside Carapace (P2-P3 Left Side)"] = {
312251,
},
["Manto di Fumo"] = {
312266,
},
["Soffocato dal Fumo"] = {
312267,
},
["Attivazione Specchio"] = {
312270,
},
["Kill Credit - Necropolis Activated"] = {
312309,
},
["Inside Carapace (P2-P3 Center)"] = {
312312,
},
["Control Location - Reset 1"] = {
312314,
},
["Evocazione Famiglio: Grenich"] = {
312317,
},
["Creatura d'Ombra"] = {
312318,
},
["Evocazione Famiglio: Grond"] = {
312319,
},
["Taglio della Progenie"] = {
312320,
},
["Obolo"] = {
312321,
312379,
312397,
312420,
312956,
314462,
},
["Fusione dell'Animum"] = {
312324,
312608,
312609,
312612,
},
["Portale del Vuoto Obiettivo"] = {
312326,
},
["Incontrollabilmente Famelico"] = {
312329,
},
["Teletrasporto Speculare: Casa"] = {
312330,
},
["Residuo Viscido"] = {
312332,
359779,
},
["Follia Crescente"] = {
312333,
},
["Catena di Comando"] = {
312334,
312335,
},
["South Voidwoken Soak"] = {
312337,
},
["Esca dell'Essenza d'Ombra"] = {
312340,
312341,
},
["Pendente Lamentoso"] = {
312342,
312343,
},
["Shared: Mirror Visuals [DNT]"] = {
312344,
},
["Teletrasporto Speculare: Torre"] = {
312345,
},
["Guscio Esplosivo"] = {
312347,
312349,
312350,
470925,
470930,
470953,
470954,
},
["Chiacchiere del Re"] = {
312348,
},
["Voidwoken Soak Visual Area Trigger"] = {
312351,
},
["Voidwoken Soak Visuals"] = {
312352,
},
["Spirito dell'Orso"] = {
312355,
},
["Assorbimenti Risvegliato dal Vuoto"] = {
312358,
},
["Assorbimento Risvegliato dal Vuoto Occidentale"] = {
312359,
},
["Assorbimento Risvegliato dal Vuoto Orientale"] = {
312361,
},
["Trap Visuals [DNT]"] = {
312362,
315506,
},
["Teletrasporto Speculare: Fossato"] = {
312366,
},
["Teletrasporto Speculare: Casa (dal Fossato)"] = {
312369,
},
["Campo"] = {
312370,
315322,
315327,
},
["Aura Malvagia"] = {
312371,
},
["Ritorno al Campo"] = {
312372,
},
["Evocazione Famiglio: Divoratore"] = {
312373,
},
["Rimozione Stordimento"] = {
312375,
},
["Chained (Devourer) [DNT]"] = {
312377,
},
["Ping Escort"] = {
312387,
},
["Creazione Assassini"] = {
312389,
312391,
316929,
},
["Arrampicata sul Soffitto"] = {
312395,
},
["[DNT] Ping Summon"] = {
312396,
363312,
415786,
444809,
444814,
1249103,
1249150,
1249275,
1249289,
},
["Voidwoken Soak Missile Effect"] = {
312399,
},
["Battle Pet - Generic - Jump Charge Forward [DNT]"] = {
312405,
},
["Nucleo d'Animum"] = {
312412,
},
["Cancel Soaked Voidwoken"] = {
312416,
},
["Ululato Divoranima"] = {
312419,
},
["Group Conversation: Ritual 1"] = {
312421,
325566,
},
["Group Conversation: Ritual 2"] = {
312422,
325567,
},
["Rituali dei Venthyr"] = {
312427,
},
["Test Blindness"] = {
312429,
},
["[DNT] Fog FX"] = {
312432,
},
["Cancel: Venthyr Ritualist Disguise [DNT]"] = {
312433,
},
["Teletrasporto Speculare: Cripte della Cattedrale (alle Cripte)"] = {
312435,
},
["Evocazione: Kota"] = {
312437,
312439,
},
["Sguardo dell'Inquisitore"] = {
312438,
386344,
386401,
386402,
386448,
386454,
388067,
388068,
},
["Evocazione: Sha'lor"] = {
312440,
312441,
},
["[DNT] Override Anims"] = {
312442,
},
["[DNT] Yellow Aura"] = {
312445,
},
["[DNT] Friendly Shader + Threat Increase"] = {
312449,
359209,
},
["[DNT] Hostile Shader"] = {
312450,
},
["Cancel Swallowed Whole"] = {
312452,
312453,
},
["Trasformazione Malefica"] = {
312455,
},
["Arma Malvagia"] = {
312457,
},
["Miglioramento"] = {
312458,
},
["Aderenza al Cespuglio"] = {
312460,
},
["[DNT] Praetor Transform"] = {
312462,
},
["Escape (DNT)"] = {
312463,
325531,
},
["Pietra Livello 2"] = {
312465,
},
["Cosmetic Zap Test"] = {
312471,
},
["Occhio del Tentacolo"] = {
312474,
},
["Sangue di Ny'alotha"] = {
312485,
},
["Incubo Ricorrente"] = {
312486,
},
["[DNT] Goliath Transform"] = {
312487,
},
["Nel proprio ruolo"] = {
312489,
},
["Bolla Bruciante"] = {
312490,
312541,
312698,
313959,
},
["[DNT] Mirror Image Spawn + Shader"] = {
312495,
},
["[DNT] Piing Tol'Vir"] = {
312501,
},
["Mazzafaccia Catturato"] = {
312503,
},
["Evocazione: Acaro Famelico"] = {
312505,
},
["Conversation Music [DNT]"] = {
312506,
},
["Corsa di Mazzafaccia"] = {
312507,
},
["[DNT] Pheromone Trail Engaged"] = {
312509,
},
["[DNT] Covered in Pheromones"] = {
312510,
},
["Attacco Sonico"] = {
312511,
312512,
312513,
},
["Coperto di Feromoni"] = {
312514,
312579,
312581,
312663,
312664,
312665,
312667,
312668,
312669,
384066,
},
["Veleno Intriso d'Ambra"] = {
312516,
312517,
},
["N'zoth"] = {
312521,
316763,
},
["Ping - Nit"] = {
312525,
},
["Attacco in Linea del Vuoto"] = {
312527,
},
["Carne Infusa"] = {
312532,
312598,
},
["Incisioni Runiche"] = {
312533,
312536,
},
["Animum Affamato"] = {
312535,
312538,
312539,
},
["[DNT] Void Channel Omni"] = {
312540,
},
["[DNT] Void Channel Directed"] = {
312543,
},
["Essenza Simbiotica"] = {
312547,
312610,
},
["Borsa di Caccia"] = {
312549,
312604,
312606,
313068,
313069,
348041,
348042,
357815,
357816,
359122,
},
["Artigli Innaturali"] = {
312552,
312601,
313012,
},
["Cerimonia Blasfema"] = {
312560,
312619,
},
["Veleno Concentrato"] = {
312568,
312584,
312587,
},
["Scaglie d'Animum"] = {
312586,
},
["Mano Morsa"] = {
312590,
},
["Cane Obbediente"] = {
312592,
},
["Polvere a Roccavento"] = {
312593,
},
["Maestria nelle Visioni"] = {
312594,
},
["Cambio Fase Scenario"] = {
312599,
},
["Ambience (DNT)"] = {
312605,
},
["Evocazione: Globo"] = {
312611,
312613,
313025,
1217016,
},
["Energie del Vuoto"] = {
312614,
1245067,
},
["Globo del Vuoto Evocato"] = {
312615,
},
["Cancel All Pheromone Stacks"] = {
312618,
},
["Sala delle Bestie"] = {
312623,
},
["Pozza di Poltiglia"] = {
312627,
312634,
312635,
312636,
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
["Visione Nitida"] = {
312628,
312629,
472238,
472246,
472248,
},
["Trasporto Automatron"] = {
312639,
},
["Inizio Atto 1, Xavius"] = {
312641,
},
["Ebbrezza nella Violenza"] = {
312643,
312647,
},
["Sciame Vorace"] = {
312645,
},
["Inizio Atto 2, Gul'dan"] = {
312651,
},
["[DNT] Ping Slime"] = {
312652,
},
["[DNT] Hungering"] = {
312653,
},
["Salto Giù"] = {
312655,
},
["[DNT] Standing Army"] = {
312656,
},
["[DNT] Emberward Lightbeam"] = {
312659,
},
["Frangianima"] = {
312666,
},
["Vettovaglie Stigie"] = {
312670,
312671,
312672,
},
["Inizio Atto 3, Kil'jaeden"] = {
312675,
},
["Tormenta Ululante"] = {
312676,
354198,
354206,
354208,
354212,
354529,
359397,
362494,
362495,
362499,
362893,
362898,
},
["Dardo Orripilante"] = {
312680,
},
["In Between Travel (old, do not use)"] = {
312689,
},
["Benedizione di N'zoth"] = {
312693,
},
["Animum Fedele"] = {
312695,
312709,
},
["Annullamento Evocazione: Lupo Fantasma"] = {
312704,
},
["Annullamento Evocazione: Fauno"] = {
312705,
313384,
313385,
},
["Effetto Visivo Dissoluzione Illusione"] = {
312708,
},
["Richiamo Sciame Volante"] = {
312710,
},
["Richiamo Sciame Volante Gruppo 2"] = {
312711,
},
["[DNT] Ping Captive"] = {
312713,
1223335,
},
["Cosmetic - Wear Blindfold"] = {
312719,
},
["Riverberi Psichici"] = {
312721,
312741,
},
["Replica della Conoscenza"] = {
312725,
312764,
312768,
312770,
313046,
313921,
313922,
},
["[DNT] Generic Life Burden Shader"] = {
312726,
},
["[DNT] Create Conversation: Speak to Fotima"] = {
312728,
},
["Discharge (DNT)"] = {
312731,
},
["Vuoto Informe"] = {
312734,
312793,
312794,
312795,
312796,
},
["Inizio Atto 4, Argus"] = {
312736,
},
["Invito del Maestro"] = {
312740,
},
["Forge Letter [DNT]"] = {
312746,
},
["Richiamo dell'Incubo"] = {
312747,
},
["Animum Residuo"] = {
312748,
},
["Estrazione dell'Incubo"] = {
312750,
},
["Grinfia di Ha-Li"] = {
312751,
},
["Gargon Spezzasperanze"] = {
312753,
},
["Gargon da Battaglia Vrednic"] = {
312754,
},
["PH Phalynx"] = {
312756,
},
["PH Epic Phalynx"] = {
312758,
},
["Cervo delle Rune della Luce dei Sogni"] = {
312759,
},
["[DNT] Kill Credit: Assist Helene"] = {
312760,
},
["Cervo delle Rune della Luce dei Sogni Incantato"] = {
312761,
},
["Cacciatore d'Anime dei Giurafauce"] = {
312762,
},
["Guscioduro Antronero"] = {
312763,
},
["Ballasole"] = {
312765,
},
["Zoccolotetro Rapido"] = {
312767,
},
["Presenza Simbiotica"] = {
312771,
312773,
312774,
312775,
312915,
313917,
313918,
313919,
313920,
319943,
},
["Predatore Dorato"] = {
312772,
342334,
},
["Acaro dell'Animum Stridente"] = {
312776,
},
["Alatorva Puntargento"] = {
312777,
},
["Isteria di Massa"] = {
312778,
},
["[DNT] Ring Bell Large"] = {
312780,
},
["Rimozione Morte Apparente"] = {
312781,
448490,
},
["Convergenza"] = {
312782,
312784,
319779,
},
["Cosmetic - Levitate Books - Breakable (Venthyr)"] = {
312786,
},
["Animazione Poltiglia"] = {
312787,
},
["Possesso Piatto"] = {
312791,
},
["Lancio Poltiglia"] = {
312792,
312819,
312821,
312850,
316072,
319208,
321698,
321784,
325946,
325947,
329178,
335139,
335244,
335259,
336253,
339201,
339202,
339203,
339208,
339725,
341239,
342742,
342768,
348018,
468725,
1291914,
},
["[DNT] Ring Bell Medium"] = {
312797,
},
["[DNT] Ring Bell Small"] = {
312798,
},
["[DNT] Despawn Clones"] = {
312800,
403354,
418822,
},
["[DNT] Maw Teleport"] = {
312801,
312802,
},
["Fire ze Missile!"] = {
312803,
},
["Disconnessione da Tirna Vaal"] = {
312812,
},
["Sacrificio Altruista"] = {
312813,
},
["Posta Aerea"] = {
312817,
},
["[DNT] Eject"] = {
312823,
312825,
343542,
},
["[DNT] Mograine Ping"] = {
312829,
},
["Posta"] = {
312830,
313111,
},
["[DNT] Chuain Ping"] = {
312834,
},
["Bottino Filtrato"] = {
312835,
312837,
312838,
},
["Ricordi delle Reminiscenze"] = {
312840,
312841,
312847,
312851,
312852,
312853,
},
["[DNT] Life Burden Channel"] = {
312846,
},
["Cosmetic - UseStanding Breakable (Anima)"] = {
312848,
},
["Riverberi Concentrici"] = {
312854,
312856,
312857,
312858,
312860,
},
["Ricerca Cassetta della Posta"] = {
312859,
312881,
},
["[DNT] Generic Life Burden Shader (Large Creatures)"] = {
312861,
},
["Deterioramento di Dunmira"] = {
312864,
312865,
},
["Fiamme Cataclismiche"] = {
312866,
312873,
313789,
},
["Fiamme della Pazzia"] = {
312867,
313793,
319353,
},
["Evocazione: Fuchi Periodico"] = {
312868,
},
["Evocazione: Fuchi"] = {
312869,
},
["[DNT] Out of Combat"] = {
312870,
},
["[DNT] In Combat"] = {
312871,
312938,
},
["Poltiglia Ribollente"] = {
312874,
},
["Kill Credit: Portal Summons"] = {
312876,
},
["Dissolvimento Effetti"] = {
312877,
},
["Bubbling Sludge - Ping"] = {
312878,
},
["Maintain Summons: Taxi"] = {
312880,
},
["Mignolo Universale"] = {
312890,
},
["Trigger Self and Plagueborn Slime"] = {
312892,
},
["[DNT] Observer Base"] = {
312894,
},
["Assetto Artigiano"] = {
312896,
},
["Auspicio Instabile"] = {
312897,
312901,
312902,
},
["[DNT] Abandon Spell"] = {
312898,
319586,
},
["[DNT] Void Channel Epic"] = {
312903,
},
["[DNT] Send Event: Stop 01"] = {
312904,
},
["[DNT] Send Event: Stop 02"] = {
312905,
},
["[DNT] Send Event: Stop 03"] = {
312906,
},
["Lavori in Corso"] = {
312907,
},
["Salvavita d'Emergenza"] = {
312916,
313010,
396112,
396114,
},
["Scorta Factotum"] = {
312918,
},
["Conversazione - Alleria e Arator - Personaggi nella Cattedrale"] = {
312921,
},
["Analisi di Combattimento"] = {
312923,
313424,
},
["Originatore di Luce Organica"] = {
312924,
313514,
313531,
313535,
317121,
317730,
351978,
351985,
},
["Fake Xavius Credit [DNT]"] = {
312925,
},
["Atto 1, Inizio!"] = {
312929,
},
["Act 1 ongoing [DNT]"] = {
312935,
},
["Cancel Xavius Exclusion Aura [DNT]"] = {
312937,
},
["Apparizione Tentacolo"] = {
312939,
},
["Act 2 ongoing [DNT]"] = {
312943,
},
["Vehicle Aura [DNT]"] = {
312944,
},
["Atto 2, Inizio!"] = {
312945,
},
["Fake Gul'dan Credit [DNT]"] = {
312948,
},
["Cancel Gul'dan Exclusion Aura [DNT]"] = {
312949,
},
["Dono degli Ascesi"] = {
312953,
325013,
},
["Rimprovero Rimbombante"] = {
312954,
323547,
323558,
323559,
323560,
354835,
354838,
375912,
375913,
375914,
375915,
375916,
385616,
394136,
394138,
394140,
440333,
470669,
470671,
470672,
},
["Rivelazione dei Perduti"] = {
312958,
},
["Act 3 ongoing [DNT]"] = {
312959,
},
["Atto 3, Inizio!"] = {
312960,
},
["Cancel Kil'jaeden Exclusion Aura [DNT]"] = {
312961,
},
["Fake Kil'jaeden Credit [DNT]"] = {
312962,
},
["Melma Assorbente"] = {
312967,
312968,
312971,
},
["Atto 4, Inizio!"] = {
312969,
},
["Act 4 ongoing [DNT]"] = {
312970,
},
["Cancel Argus Exclusion Aura [DNT]"] = {
312972,
},
["Vigore del Sole"] = {
312973,
},
["Fake Argus Credit [DNT]"] = {
312974,
},
["Anima Estinta"] = {
312975,
},
["Mia Isola"] = {
312976,
},
["Summon: Mite [DNT]"] = {
312982,
},
["Carretto dei Prigionieri"] = {
312984,
},
["Collare di Denti"] = {
312985,
312986,
},
["Supporto dell'Occhio della Mente"] = {
312989,
},
["Trasporto Tomi Proibiti"] = {
312993,
},
["[DNT] Add Covenant Ability"] = {
312994,
},
["Interact Forbidden Books [DNT]"] = {
312995,
},
["Potenziato dall'Incubo"] = {
312996,
},
["Rilascio Tomi Proibiti"] = {
312997,
},
["Incubo Instabile"] = {
313002,
313003,
313077,
313109,
313133,
316035,
},
["Ping Self - At Library [DNT]"] = {
313005,
},
["[DNT] Grant Covenant Ability"] = {
313006,
},
["Crisalide Schiusa Posizionata"] = {
313013,
},
["Becco Ardente"] = {
313014,
},
["Fallito di Recente"] = {
313015,
},
["Globo Solare Evocato"] = {
313018,
},
["Evocazione: Globo Solare"] = {
313023,
313028,
},
["Zanne in Mostra"] = {
313026,
},
["Sputo d'Animum"] = {
313031,
318181,
},
["Sparizione Portale del Vuoto"] = {
313034,
412726,
},
["Testimone"] = {
313036,
313037,
313043,
},
["[DNT] Ritual"] = {
313044,
313969,
382269,
},
["Evocazione: Primula"] = {
313047,
313313,
347735,
},
["Mantenimento Evocazione: Primula"] = {
313048,
},
["Brazier Anima Visual [DNT]"] = {
313049,
},
["Frantumazione del Mondo"] = {
313050,
313051,
},
["Localizzazione Campo"] = {
313055,
},
["Ali Fatate"] = {
313056,
331311,
331325,
},
["Esca d'Animum"] = {
313058,
},
["Anima Lure: Set World State [DNT]"] = {
313059,
},
["Trasporto Resto della Luce"] = {
313064,
},
["Impalamento Luce"] = {
313065,
},
["Chiacchiere di Elya"] = {
313070,
},
["Chiacchiere di Idi"] = {
313071,
},
["Chiacchiere di Pegi"] = {
313072,
},
["Chiacchiere di Quimby"] = {
313073,
},
["Chiacchiere di Flores"] = {
313074,
},
["Chiacchiere di Stuard"] = {
313075,
},
["Evocazione: Re Scavamidollo"] = {
313076,
},
["Mantenimento Capsula"] = {
313078,
},
["Casa Capsula"] = {
313080,
},
["Castigo del Sole"] = {
313081,
},
["Zone Yell [DNT]"] = {
313083,
},
["Attacco dello Sciame"] = {
313084,
313086,
},
["Tormento in Vitro"] = {
313087,
},
["Agonia Scatenata"] = {
313088,
},
["Esplosione di Agonia"] = {
313089,
},
["Trasporto Aculeo"] = {
313098,
},
["[DNT] Periodic Ping Self"] = {
313099,
313100,
},
["Fiala di Cure"] = {
313110,
317821,
},
["Trasporto Vassoio dell'Aspirante con Piccola Pila di Frutta"] = {
313115,
328847,
},
["[DNT] Carry Crate Dynamic"] = {
313120,
},
["Contro la Maschera"] = {
313122,
},
["Trasporto Recipiente d'Animum"] = {
313123,
323986,
340656,
},
["Controllo Posizione Bandiere"] = {
313126,
},
["Abomination - Visual - Extra - Maps"] = {
313127,
},
["Irrazionale"] = {
313129,
313935,
},
["Apparizione Martello"] = {
313138,
},
["Fiammaforgia"] = {
313140,
313141,
313146,
},
["Assalto Cacofonico"] = {
313143,
313144,
313145,
},
["\"Always Room for Improvement\" - On Arrival Conversation"] = {
313147,
},
["Artiglio d'Ossidiana"] = {
313148,
313162,
313194,
318476,
},
["Raggi Curativi"] = {
313151,
313152,
313153,
313154,
},
["Conchiglia Abissale Splendente"] = {
313157,
313158,
},
["Costo in Energia dell'Assalto del Difensore"] = {
313159,
},
["Trasporto Vassoio dell'Aspirante con Morsetti"] = {
313163,
},
["Disattivazione Modalità Difficile"] = {
313164,
},
["Run (Anim Replacement)"] = {
313165,
},
["Furia Spontanea"] = {
313168,
313171,
313188,
},
["Nucleo Temprato"] = {
313175,
},
["Invocazione Dubbio"] = {
313177,
329435,
},
["Conversation: Escort Start [DNT]"] = {
313178,
376645,
},
["[DNT] Skybox"] = {
313179,
328755,
},
["Conversation: Animate Warg [DNT]"] = {
313180,
},
["\"Eyes Are On You\" Accept Conversation"] = {
313181,
},
["Folgore Sinaptica"] = {
313182,
313184,
319309,
},
["Conversation: View Asylum [DNT]"] = {
313183,
},
["Conversation: Enter Camp [DNT]"] = {
313185,
},
["Fase Imboscata"] = {
313192,
313214,
},
["Sinapsi Resilienti"] = {
313195,
318193,
},
["Cancel All Maw Ambush Auras"] = {
313196,
},
["Globo d'Exanimus"] = {
313197,
313202,
313205,
},
["Sfogo Isterico"] = {
313199,
},
["Illusione Intangibile"] = {
313208,
},
["Immagini Crescenti"] = {
313210,
313215,
},
["Masochistico"] = {
313211,
313212,
},
["Arrogante"] = {
313216,
313217,
},
["Ribelli sulla Strada"] = {
313218,
},
["Ribelli sulla Strada - Accettazione Missione"] = {
313219,
},
["[DNT] Clear Buff Bot Buffs"] = {
313221,
},
["Group Warning: Theotar Disappears [DNT]"] = {
313223,
},
["Ferita in Decomposizione"] = {
313227,
},
["Terrore del Profondo"] = {
313231,
313241,
313242,
313244,
},
["Controllo Incendio"] = {
313232,
313464,
},
["Force Target's Party to Cast Spell Points 0 [DNT]"] = {
313234,
344778,
},
["Cloak Rank [DNT]"] = {
313236,
313237,
313238,
1216620,
1216622,
},
["Immagini dell'Assoluzione"] = {
313239,
},
["Ultimo Tentativo"] = {
313246,
313272,
},
["Fantasia Oscura"] = {
313247,
315971,
315975,
315976,
315979,
},
["Follia Strisciante"] = {
313250,
313253,
314413,
314414,
},
["Ride to Covenant Hall [DNT]"] = {
313256,
},
["Installazione Cassa"] = {
313257,
},
["Energizzazione del Terrore"] = {
313262,
},
["Perso in un Incubo"] = {
313263,
313266,
313268,
},
["Quilboar Sleep (DNT)"] = {
313265,
},
["Dolore del Passato"] = {
313277,
313278,
},
["Vuoto Lanciato"] = {
313281,
313282,
},
["Carica Piazzata"] = {
313289,
329601,
329602,
},
["Ponte Bruciato"] = {
313292,
313294,
313303,
},
["Evocazione: Christy"] = {
313295,
313357,
},
["Fiamme della Fauce"] = {
313296,
},
["Evocazione: Geniere"] = {
313297,
313302,
},
["Evocazione: Mevix"] = {
313298,
313304,
},
["Bombardamento dei Kyrian"] = {
313299,
323021,
323493,
323494,
323518,
323519,
334908,
334910,
353231,
},
["Creatura dell'Aldilà"] = {
313301,
313321,
313333,
373277,
},
["Pugno Nascosto"] = {
313311,
},
["Sapper Zap A"] = {
313314,
},
["\"Eyes Are On You\" - On Arrival Conversation"] = {
313323,
},
["Freed Expedition Member (DNT)"] = {
313324,
325524,
},
["Eredità Mentale"] = {
313326,
},
["Creatura dell'Aldilà - Invisibilità"] = {
313327,
},
["Giavellotto dell'Animum"] = {
313329,
313338,
},
["Grazia del Principe Nero"] = {
313330,
},
["Colpo a Spazzata"] = {
313332,
317943,
345232,
352674,
},
["Insegnamenti del Bastione"] = {
313335,
326532,
340757,
340835,
341085,
341168,
},
["Assalto dall'Aldilà"] = {
313336,
},
["Missile dei Goblin"] = {
313337,
313339,
313342,
313355,
},
["Trasporto Pietra del Peccato"] = {
313341,
313351,
314185,
340629,
},
["Trasporto Pietra del Peccato 02"] = {
313346,
},
["Abilità della Congrega"] = {
313347,
},
["Inseguitore della Pergamena"] = {
313350,
},
["Emote Boss"] = {
313353,
314393,
330998,
401691,
},
["Sapper Zap C"] = {
313354,
},
["Trigger Remove Synch"] = {
313356,
},
["Sapper Zap B"] = {
313358,
},
["Decomposizione Mentale"] = {
313362,
313364,
313391,
313610,
313611,
375994,
},
["FX Test Beam"] = {
313366,
},
["Sapper Zap END"] = {
313371,
},
["Prova Calore Ex-Tremo"] = {
313372,
313393,
313394,
},
["Old Wounds (DNT)"] = {
313373,
},
["Flower Path [DNT]"] = {
313374,
},
["Verità Ineluttabile"] = {
313377,
313379,
},
["Pergamena Sinistra - Aura Apparizione"] = {
313390,
},
["Vita Non Rivendicata"] = {
313395,
315972,
},
["Prova Ex-Plosivi"] = {
313396,
313401,
},
["Bevanda Purificante"] = {
313397,
},
["Vuoto Non Rivendicato"] = {
313398,
315974,
},
["Incubo Non Rivendicato"] = {
313399,
},
["Bottino del Duellante Corrotto"] = {
313412,
},
["Reattore QUI"] = {
313422,
},
["Dardo d'Exanimus"] = {
313423,
},
["Ping Primrose"] = {
313426,
313546,
313547,
313548,
313772,
},
["Verità Ineluttabile - Verità Ignorata"] = {
313427,
},
["Maschera Senza Volto"] = {
313428,
},
["Verità Ignorata"] = {
313429,
313431,
},
["Kill Credit: Talk to Theotar If Have Guardian [DNT]"] = {
313432,
},
["Force Demon Creator's Party to Cast Conversation [DNT]"] = {
313434,
328616,
348418,
348420,
348422,
},
["Esaurimento d'Animum"] = {
313439,
335158,
335159,
335160,
335161,
344421,
344422,
},
["Scudo Indomabile"] = {
313440,
315090,
335574,
},
["Evocazione: Corruttore Attaccabile"] = {
313442,
},
["Realtà"] = {
313443,
},
["Summon Acidic Aqir Cosmetics"] = {
313444,
},
["Incursione di Ny'alotha"] = {
313445,
},
["Setting Stage [DNT]"] = {
313447,
},
["Verità Ottenuta"] = {
313448,
},
["Peso del Mondo"] = {
313449,
},
["Specialità di Senzamiccia"] = {
313450,
313451,
},
["Impostazione Congrega: Kyrian"] = {
313455,
},
["Impostazione Palco"] = {
313457,
},
["Nel Ruolo di Sargeras"] = {
313458,
},
["Carrying Huge Sword [DNT]"] = {
313459,
},
["Esplosione Senza Miccia"] = {
313462,
},
["Drone con Mina dei Goblin"] = {
313467,
},
["Maschere Senza Volto"] = {
313471,
1233529,
1234356,
},
["BUG - MaintainAura on Debuff - B"] = {
313472,
},
["BUG - MaintainAura on Debuff - A"] = {
313473,
},
["Immunità a Calaverna"] = {
313475,
317426,
},
["Manganello dei Goblin"] = {
313476,
},
["Cancel: Sargeras Costume [ DNT]"] = {
313479,
},
["Campana Tubolare"] = {
313480,
},
["[DNT] Parachute Delay"] = {
313481,
400498,
},
["Pulvilume"] = {
313483,
},
["[DNT] Generic - Dark Kyrian Beam Channel on Stalkers"] = {
313485,
},
["Pietrafauce Calibrata Usata"] = {
313486,
},
["Void Hivemind Cosmetics"] = {
313488,
},
["[DNT] Unlock Assaults"] = {
313489,
313490,
},
["Poison Hivemind Cosmetics"] = {
313491,
},
["Colpo Difensore Mitico"] = {
313493,
},
["Accettazione Incantesimi"] = {
313494,
},
["Ride Gryphon (DNT)"] = {
313495,
313496,
327263,
},
["ContusiooOoone!"] = {
313497,
},
["Incertezza Crescente"] = {
313498,
313499,
},
["Campo di Folgoramento"] = {
313500,
},
["[DNT] Stoneshaper Ritual"] = {
313501,
},
["Whisper Test (DNT)"] = {
313502,
},
["Aggiornamento Fasi - La sostanza di cui sono fatti i sogni"] = {
313503,
},
["Campana Tubolare della Velocità"] = {
313506,
},
["Globo Energizzato"] = {
313507,
313508,
313509,
384651,
},
["Pre-Finale Conversation"] = {
313511,
},
["Catene del Rimpianto"] = {
313512,
},
["[DNT] Break"] = {
313513,
315689,
},
["Catene della Solitudine"] = {
313518,
},
["Salto dell'Animum"] = {
313524,
313539,
},
["Tiro Tracciante"] = {
313526,
313527,
313528,
317173,
317176,
317387,
},
["Trafiggimento del Mondo"] = {
313536,
313538,
},
["Arcane Burst (DNT)"] = {
313541,
},
["Cancel: Huge Sword [ DNT]"] = {
313543,
345711,
},
["Completamento Incantesimo"] = {
313545,
316667,
},
["Runa Vantus - Ra-Den il Detronizzato"] = {
313549,
313550,
},
["Runa Vantus - Il'gynoth, Corruzione Rinata"] = {
313551,
313552,
},
["Runa Vantus - Carapace di N'zoth"] = {
313553,
313554,
},
["Runa Vantus - N'zoth il Corruttore"] = {
313555,
313556,
},
["Nel Ruolo di Nathanos"] = {
313557,
},
["Teldrassil in Fiamme"] = {
313558,
313559,
},
["Ara'lon in Movimento"] = {
313560,
},
["Cancel Ara'lon on the Move"] = {
313561,
313563,
},
["Sella del Terrore"] = {
313565,
},
["Nucleo d'Odio"] = {
313566,
313582,
},
["Vista Penetrante di Corraph"] = {
313567,
313570,
},
["Stormo del Drago - Copertura"] = {
313568,
},
["Stormo del Drago"] = {
313571,
},
["Scarpe dalla Suola Soffice"] = {
313572,
313573,
},
["Scopo della Pietrafauce Scoperto"] = {
313574,
314146,
314362,
321824,
},
["Start \"No Mawstone Unturned\""] = {
313575,
},
["Death-Triggered Anima Bomb"] = {
313576,
313578,
},
["Uscita Re Scavamidollo"] = {
313577,
313617,
},
["Resistenza Elisia"] = {
313579,
314226,
},
["Zelo dell'Aspirante"] = {
313580,
314222,
},
["Vento a Favore Effimero"] = {
313581,
},
["Trasformazione dell'Ogre"] = {
313583,
},
["Event Trigger"] = {
313584,
313585,
313586,
},
["Consumo Scudi"] = {
313587,
},
["Apparizione Manifestazione"] = {
313588,
313589,
},
["Cancel: Nathanos Costume [ DNT]"] = {
313590,
},
["Equino Asinino"] = {
313591,
},
["Apparizione Boss"] = {
313592,
313593,
317068,
443136,
443257,
443261,
443262,
443266,
},
["Potenziato da Azeroth(R)"] = {
313595,
},
["Intrappolato dalla Necromanzia"] = {
313597,
},
["Ogre Transformation (DNT)"] = {
313598,
},
["Missione Offerta"] = {
313602,
},
["Perso in un Libro"] = {
313603,
},
["Abbandono di Ny'alotha"] = {
313613,
},
["Scarica Rigenerativa"] = {
313615,
},
["Evocazione: Falco"] = {
313620,
},
["[DNT] Spire State VFX"] = {
313624,
},
["Necrorituale"] = {
313626,
},
["Psiche Squarciata - Aura"] = {
313627,
},
["Raffica di Dardi d'Ambra"] = {
313632,
313936,
314321,
},
["Fontana d'Ambra"] = {
313634,
313637,
313638,
},
["[DNT] Revendreth Anima Beam"] = {
313635,
328512,
},
["Squarciapsiche"] = {
313640,
313663,
},
["Struttura Aggressivamente Rapida Scelta"] = {
313644,
},
["Scheletro Resistente al Trasporto Scelto"] = {
313645,
},
["Pelle Specializzata Scelta"] = {
313646,
},
["Ossessione su Ismini"] = {
313647,
},
["Sparizione Fase Personale"] = {
313650,
364970,
365083,
367020,
},
["Nova Stordente"] = {
313652,
},
["[DNT] Summon Brutal LT"] = {
313653,
},
["Pelle Indomabile Scelta"] = {
313654,
},
["Pelle Magnifica Scelta"] = {
313655,
},
["Struttura Rigenerativa Scelta"] = {
313656,
},
["Carne Trascesa Scelta"] = {
313658,
},
["Divoratore di Anime"] = {
313659,
313661,
},
["Garrick Ping (DNT)"] = {
313664,
},
["Scheggia di Proiettile"] = {
313665,
313666,
474310,
},
["[DNT] Dark Gateway"] = {
313668,
},
["Spirito del Vento"] = {
313670,
},
["[DNT] Dissolve In"] = {
313677,
1227552,
},
["Cancel: Horse Head Costume [ DNT]"] = {
313678,
},
["Equino Sublime"] = {
313679,
},
["Alaria Injured (DNT)"] = {
313682,
},
["[DNT] Stop Ping"] = {
313683,
},
["Evocazione: Scheggia d'Ambra"] = {
313685,
},
["[DNT] Resume Ping"] = {
313686,
},
["[DNT] Summon: Watcher Emil"] = {
313687,
313758,
},
["Eco Entropica"] = {
313688,
313689,
313692,
},
["[DNT] Despawn Units"] = {
313690,
319786,
358893,
},
["Palmo del Tentacolo"] = {
313691,
},
["Anima Durevole Scelta"] = {
313693,
},
["Anima Ambiziosa Scelta"] = {
313694,
},
["Scelta Costrutto Abominio"] = {
313695,
},
["Energia Entropica"] = {
313696,
},
["Pilastro di Arenaria"] = {
313699,
},
["Frantumazione di Arenaria"] = {
313702,
},
["Anima Inusuale Scelta"] = {
313705,
},
["Kill Monitor"] = {
313706,
},
["Stage Hand Magic [DNT]"] = {
313709,
},
["Uscita da Torgast"] = {
313711,
324063,
329266,
330346,
340120,
340121,
342838,
344451,
344452,
344453,
344454,
344455,
344456,
344457,
344497,
344644,
348349,
359600,
},
["Spargimento Polvere di Alinth"] = {
313712,
},
["Combattimento con \"Anduin\""] = {
313713,
},
["Summon: Anduin [ DNT]"] = {
313714,
},
["Nobile Destriero"] = {
313715,
},
["Nessuna Mina"] = {
313717,
},
["Corazzatura Personale X-52: Sovraccarico"] = {
313719,
},
["Richiamo Terrore dell'Incubo"] = {
313721,
},
["Ombre Turbinanti"] = {
313723,
},
["Summon Sinstone [DNT]"] = {
313724,
},
["Barra dell'Energia della Mente Alveare"] = {
313726,
},
["One Time Alliance Faction Swap Cleanup"] = {
313727,
},
["Gestione dell'Energia della Mente Alveare"] = {
313732,
},
["Abomination - Visual"] = {
313735,
},
["Devastazione Abissale"] = {
313737,
313738,
313739,
313740,
313741,
313742,
313743,
},
["[DNT] Dummy"] = {
313745,
398407,
413932,
463475,
464205,
464522,
464574,
464576,
464577,
464910,
474677,
1222217,
1223547,
1223548,
1223580,
1233919,
1241049,
1242839,
1245847,
1256678,
1256799,
1264031,
},
["Distruzione Abissale"] = {
313748,
},
["Baluardo degli Eroi"] = {
313749,
},
["Scarica d'Ambra"] = {
313751,
},
["Lancio Arenaria"] = {
313752,
313754,
},
["Lancio Factotum"] = {
313757,
313769,
},
["Event - Player Starts Over"] = {
313761,
313780,
},
["Retaggio del Chiaroveggente"] = {
313766,
},
["Meccaclone"] = {
313767,
},
["Forza da Fabbro"] = {
313770,
},
["Saurfang from pre-7.0 Should not be visible phase update"] = {
313771,
},
["Clear Skies (DNT)"] = {
313775,
},
["[DNT] Credit - Rare Kill"] = {
313776,
313785,
},
["[DNT] Credit - Elite Kill"] = {
313777,
},
["Pugni del Delirio"] = {
313784,
313786,
313794,
},
["Ribaltamento 1"] = {
313791,
},
["Ribaltamento 2"] = {
313792,
},
["Cazzotto Violento"] = {
313795,
339926,
352322,
},
["[DNT] Cloned LT"] = {
313796,
},
["Fendente della Mietitura"] = {
313798,
},
["Estrazione d'Anima"] = {
313816,
},
["Codice del Flagello dei Demoni"] = {
313817,
},
["Dono del Flagello dei Demoni"] = {
313818,
},
["Lezione del Flagello dei Demoni"] = {
313819,
},
["Invocazione del Flagello dei Demoni"] = {
313820,
},
["Retaggio del Flagello dei Demoni"] = {
313821,
},
["Mito del Flagello dei Demoni"] = {
313822,
},
["Ultimatum del Flagello dei Demoni"] = {
313823,
},
["Codice dell'Arcidruido"] = {
313824,
},
["Dono dell'Arcidruido"] = {
313825,
},
["Lezione dell'Arcidruido"] = {
313826,
},
["Invocazione dell'Arcidruido"] = {
313827,
},
["Retaggio dell'Arcidruido"] = {
313828,
},
["Mito dell'Arcidruido"] = {
313829,
},
["Ultimatum dell'Arcidruido"] = {
313831,
},
["Codice della Lama dell'Ombra"] = {
313832,
},
["Dono della Lama dell'Ombra"] = {
313833,
},
["Lezione della Lama dell'Ombra"] = {
313834,
},
["Invocazione della Lama dell'Ombra"] = {
313835,
},
["Retaggio della Lama dell'Ombra"] = {
313836,
},
["Mito della Lama dell'Ombra"] = {
313837,
},
["Ultimatum della Lama dell'Ombra"] = {
313838,
},
["Codice del Gran Signore"] = {
313839,
},
["Dono del Gran Signore"] = {
313840,
},
["Lezione del Gran Signore"] = {
313841,
},
["Invocazione del Gran Signore"] = {
313842,
},
["Mito del Gran Signore"] = {
313844,
},
["Ultimatum del Gran Signore"] = {
313845,
},
["Codice del Signore della Morte"] = {
313846,
},
["Dono del Signore della Morte"] = {
313847,
},
["Lezione del Signore della Morte"] = {
313848,
},
["Invocazione del Signore della Morte"] = {
313849,
},
["Mito del Signore della Morte"] = {
313851,
},
["Ultimatum del Signore della Morte"] = {
313852,
},
["Codice del Signore della Battaglia"] = {
313853,
},
["Dono del Signore della Battaglia"] = {
313854,
},
["Lezione del Signore della Battaglia"] = {
313855,
},
["Invocazione del Signore della Battaglia"] = {
313856,
},
["Mito del Signore della Battaglia"] = {
313858,
},
["Ultimatum del Signore della Battaglia"] = {
313859,
},
["Codice del Gran Maestro"] = {
313860,
},
["Dono del Gran Maestro"] = {
313861,
},
["Lezione del Gran Maestro"] = {
313862,
},
["Invocazione del Gran Maestro"] = {
313863,
},
["Retaggio del Gran Maestro"] = {
313864,
},
["Mito del Gran Maestro"] = {
313865,
},
["Ultimatum del Gran Maestro"] = {
313866,
},
["Codice dell'Arcimago"] = {
313867,
},
["Dono dell'Arcimago"] = {
313868,
},
["Lezione dell'Arcimago"] = {
313869,
},
["Invocazione dell'Arcimago"] = {
313870,
},
["Retaggio dell'Arcimago"] = {
313871,
},
["Mito dell'Arcimago"] = {
313872,
},
["Ultimatum dell'Arcimago"] = {
313873,
},
["Codice del Signore del Fatuo"] = {
313874,
},
["Dono del Signore del Fatuo"] = {
313875,
},
["Lezione del Signore del Fatuo"] = {
313876,
},
["Invocazione del Signore del Fatuo"] = {
313877,
},
["Retaggio del Signore del Fatuo"] = {
313878,
},
["Mito del Signore del Fatuo"] = {
313879,
},
["Ultimatum del Signore del Fatuo"] = {
313880,
},
["Codice del Maestro Cacciatore"] = {
313881,
},
["Dono del Maestro Cacciatore"] = {
313882,
},
["Lezione del Maestro Cacciatore"] = {
313883,
},
["Invocazione del Maestro Cacciatore"] = {
313884,
},
["Retaggio del Maestro Cacciatore"] = {
313885,
},
["Mito del Maestro Cacciatore"] = {
313886,
},
["Ultimatum del Maestro Cacciatore"] = {
313887,
},
["Codice del Gran Sacerdote"] = {
313888,
},
["Dono del Gran Sacerdote"] = {
313889,
},
["Lezione del Gran Sacerdote"] = {
313890,
},
["Invocazione del Gran Sacerdote"] = {
313891,
},
["Mito del Gran Sacerdote"] = {
313893,
},
["Ultimatum del Gran Sacerdote"] = {
313894,
},
["Occhio Carbonizzato Tre Volte"] = {
313900,
},
["Ordine del Giorno dell'Esecutore"] = {
313902,
},
["Trasmogrificato"] = {
313904,
313906,
313907,
313908,
313909,
313911,
313913,
313914,
313915,
},
["[DNT] Spire Destroyed"] = {
313910,
},
["[DNT] Goliath Vehicle"] = {
313912,
320084,
338720,
338721,
},
["Ingresso nella Fenditura"] = {
313923,
355666,
},
["[DNT] Ny'alothan Rift VFX"] = {
313924,
},
["Accensione Scintilla"] = {
313925,
422331,
422332,
},
["Attacco Diretto"] = {
313926,
},
["Omniattacco"] = {
313927,
},
["Rilascio d'Ambra"] = {
313932,
},
["Scudo Appiccicoso"] = {
313934,
},
["Void Priest Visuals"] = {
313937,
},
["Sbarramento Incendiario"] = {
313939,
},
["Raffica Nera"] = {
313941,
313942,
313955,
313960,
318437,
318438,
},
["Bastone Necrotico"] = {
313943,
313944,
},
["Frenesia Psionica"] = {
313945,
},
["Manifesto della Follia: Capitolo Uno"] = {
313948,
},
["Varco di Ny'alotha"] = {
313949,
315071,
315080,
315214,
323391,
326057,
},
["Ferita della Mietitura"] = {
313951,
},
["Totem del Capo Tribù Ancestrale"] = {
313952,
},
["Fuco Instabile"] = {
313953,
313956,
},
["Pozioni della Pozza Rimescolante"] = {
313954,
},
["Essenza Eterea"] = {
313961,
},
["Marea Tumultuosa"] = {
313962,
},
["Rilevatore d'Anima"] = {
313965,
},
["Morso all'Anello"] = {
313966,
},
["Abbattimento!"] = {
313972,
},
["Ny'alotha"] = {
313975,
314778,
314860,
314886,
314910,
314925,
314954,
315126,
315796,
315895,
315901,
315902,
315964,
317819,
317827,
317855,
317856,
317858,
317998,
318003,
318005,
318568,
319268,
319271,
320347,
320612,
},
["Maledizione del Vuoto"] = {
313977,
1255701,
},
["Abbattimento Porta"] = {
313978,
314003,
326288,
326292,
},
["[DNT] Summon Cursed LT"] = {
313979,
},
["[DNT] Summon Entropic LT"] = {
313981,
},
["[DNT] Summon Defiled LT"] = {
313982,
},
["Niya in Movimento"] = {
313983,
},
["Rimozione Niya in Movimento"] = {
313984,
313987,
},
["In Sella a Ombratetra"] = {
313986,
346268,
},
["Crypt Trap [DNT]"] = {
313990,
313992,
313995,
},
["Reverence Credit"] = {
313993,
},
["Clear - Mixing Pool Potions"] = {
313997,
},
["Maintain Summon: Kael'thas [DNT]"] = {
313998,
314417,
314420,
314423,
314425,
315473,
333189,
},
["Guida di Kael'thas Solealto"] = {
313999,
314419,
314421,
314422,
314424,
315475,
333190,
},
["Start \"Try Not to Explode\""] = {
314001,
},
["Posizionamento Pietrafauce"] = {
314004,
},
["Siege Engine Area trigger Aura [ DNT]"] = {
314005,
},
["Siege Engine Area trigger Aura Cancel [ DNT]"] = {
314006,
},
["Order Kael'thas [DNT]"] = {
314010,
314029,
314038,
},
["Summon Jrokgar (DNT)"] = {
314012,
},
["Accumuli di Pietrafauce"] = {
314014,
},
["Accumuli di Pietrafauce Vuoti"] = {
314016,
},
["Ride Jrokgar (DNT)"] = {
314017,
},
["Accumuli di Pietrafauce Pieni"] = {
314019,
},
["Sacrificio d'Animum"] = {
314023,
314030,
314039,
},
["Lanciato!"] = {
314024,
383954,
441275,
463860,
},
["Mascherato"] = {
314025,
},
["[DNT] Completion Effect"] = {
314027,
},
["Abomination - Starter"] = {
314031,
},
["Naso Fortunato"] = {
314037,
},
["Manifesto della Follia: Capitolo Due"] = {
314040,
},
["Manifesto della Follia"] = {
314042,
},
["Ping Threat List [DNT]"] = {
314049,
314821,
315575,
},
["Ping Simona [DNT]"] = {
314052,
},
["Cancel Everything On Abandon [DNT]"] = {
314056,
},
["PvP Rune Berserking Visual"] = {
314057,
},
["Anima Interrupt - With Knockdown [DNT]"] = {
314060,
},
["[DNT] Challenge Aspirant 03"] = {
314061,
},
["Send Event [DNT]"] = {
314062,
319187,
333528,
333615,
356132,
357486,
365978,
371881,
374526,
375220,
376604,
383043,
387430,
390874,
398093,
398094,
398095,
398097,
398112,
400083,
400084,
400316,
400318,
401226,
403036,
408532,
410278,
410308,
410309,
419201,
425842,
429941,
439337,
439463,
449359,
453063,
453092,
453095,
453097,
453102,
458608,
459083,
459561,
1224471,
1224586,
1236508,
1236827,
1238061,
1238062,
1249124,
1253832,
1255659,
1277937,
1277958,
1277959,
1277960,
1277961,
1277962,
1277963,
1284776,
},
["Ping Simona: Despawn [DNT]"] = {
314063,
},
["Reverse Cast: Trapped Soul [DNT]"] = {
314064,
},
["Retaggio dei Meccagnomi"] = {
314068,
},
["Retaggio dei Vulpera"] = {
314069,
},
["Coagulo Melmoso"] = {
314070,
314071,
314073,
},
["Globo Coagulato"] = {
314074,
},
["Trasferimento dell'Animum"] = {
314076,
324418,
},
["Morbo della Terra"] = {
314078,
314082,
314088,
},
["Frantumazione Filatterio"] = {
314080,
},
["Calcio della Notte Senza Luna"] = {
314083,
},
["Conoscenza dei Nomi"] = {
314084,
314086,
},
["Dark Ritualist Death Cosmetic"] = {
314085,
},
["Arricchito"] = {
314087,
},
["Campana della Rimembranza"] = {
314089,
315988,
315989,
315990,
},
["Parti Utili"] = {
314090,
314091,
314093,
314096,
},
["Terra Ammorbata"] = {
314092,
},
["Do Not Offer Q03c [DNT]"] = {
314095,
},
["Stocco dell'Impavido"] = {
314099,
314101,
},
["Parti Inutili"] = {
314100,
},
["Focus del Vuoto Potenziato"] = {
314109,
},
["Focus del Vuoto Truce"] = {
314110,
},
["Cambio del Resto"] = {
314112,
},
["Volo Accusatore sulla Statua"] = {
314114,
},
["Potenza del Tramortimento"] = {
314115,
},
["Enzimi ad Azione Lenta"] = {
314117,
},
["Globi della Pazzia"] = {
314119,
314122,
314133,
314138,
},
["Enzimi ad Azione Rapida"] = {
314121,
},
["[DNT] Create Turtles"] = {
314124,
402785,
},
["Achievement Trigger Horde"] = {
314126,
},
["Achievement Trigger Alliance"] = {
314127,
},
["Mind Phase Skybox"] = {
314128,
},
["Ping Self - Prison Break [DNT]"] = {
314131,
},
["Consumo Pensieri"] = {
314135,
},
["Ogre Credit (DNT)"] = {
314136,
},
["AOE Kill Credit: Prisoner Released [DNT]"] = {
314137,
},
["Cancel: Be Reverence Auras [ DNT]"] = {
314140,
},
["Cancel: Anduin Auras [ DNT]"] = {
314141,
},
["Pulizia Pavimento"] = {
314143,
},
["Rituale Necrotico"] = {
314144,
316979,
319131,
325406,
325408,
326249,
360295,
360333,
360591,
360625,
364949,
366847,
},
["\"Try Not to Explode\" - Full Conversation"] = {
314145,
},
["Strigliatura Cavallo"] = {
314148,
},
["Arma Infusa di Vuoto"] = {
314156,
1281517,
1281760,
},
["[DNT] Teleport to Under Archivam"] = {
314159,
},
["Polvere di Loto della Morte"] = {
314163,
314360,
315150,
},
["Evocazione: Disassemblatore"] = {
314164,
314200,
320021,
},
["Calderone"] = {
314167,
},
["Specchio Maledetto!"] = {
314168,
314169,
315219,
315220,
},
["[DNT] Cover"] = {
314171,
422025,
431397,
434748,
462295,
1241897,
1260048,
1282093,
1282122,
1282126,
1282154,
1282834,
1288591,
1289648,
1306717,
1306718,
},
["Pietrafauce di Ara'lon"] = {
314172,
},
["Pietrafauce di Niya"] = {
314173,
},
["Rimozione Ara'lon Pietrafauce"] = {
314174,
314175,
},
["Rimozione Niya Pietrafauce"] = {
314176,
314177,
},
["\"Try Not to Explode\" Abandoned"] = {
314178,
},
["Sferzata del Peccato"] = {
314182,
332860,
},
["Muro del Peccato"] = {
314183,
343842,
344825,
},
["Heal Wounds Credit"] = {
314201,
},
["Baluardo Vendicato"] = {
314203,
},
["Cosmetic - Work With Hammer (Dredger)"] = {
314207,
},
["Disassemblamento Costrutto"] = {
314208,
},
["Cosmetic - Open Jar (Dredger)"] = {
314209,
},
["[DNT] Hold Mawstone"] = {
314210,
},
["Cosmetic - Carrying Crate (Dredger)"] = {
314211,
},
["Sparizione Oggetto Rituale"] = {
314212,
},
["Cosmetic - Holding Platter (Dredger)"] = {
314213,
},
["Lustrini di Diamante"] = {
314214,
},
["Collegamento di Scoppiamana: Sotterranei di Roccianera"] = {
314215,
},
["Missile: Send Event 1 [DNT]"] = {
314220,
},
["Send Event - Small Manifestation 1 [DNT]"] = {
314221,
},
["Prop Tentacle [DNT]"] = {
314223,
},
["Suole Fiocafiamma"] = {
314225,
},
["Accelerazione dell'Asceso"] = {
314227,
},
["Campana Antica del Meditatore"] = {
314228,
},
["Ode all'Umiltà"] = {
314229,
},
["Occhi dell'Incessante"] = {
314230,
},
["Manette Rinforzate"] = {
314231,
344066,
},
["Elmoscuro di Nuren"] = {
314232,
314691,
},
["Cilicio Forgiato con l'Odio"] = {
314233,
},
["Strozzinferno Distorto"] = {
314234,
314702,
},
["Catena dell'Oppressore"] = {
314235,
},
["Flagello di Merkur"] = {
314236,
},
["Maschera del Dominatore Alato"] = {
314237,
314725,
},
["Marchio della Morte Ardente"] = {
314238,
},
["Artiglio del Mangianime"] = {
314239,
},
["Cenere d'Anima Sacrificale"] = {
314240,
314732,
},
["Cenci Strofinanti di Torgast"] = {
314241,
},
["Cavo della Morte"] = {
314242,
},
["Aspetto di Animamorta"] = {
314243,
},
["Quarzite Indurita dall'Inferno"] = {
314244,
},
["Super Mirino d'Anima"] = {
314245,
},
["Fionda dello Sconosciuto"] = {
314246,
335537,
335541,
335546,
},
["Patto degli Inseguitori d'Anime"] = {
314247,
356262,
356263,
364739,
},
["Topazio Macchiato d'Animum"] = {
314248,
},
["Pergamena del Meditatore Arcano"] = {
314249,
},
["Stranezza Alata"] = {
314250,
},
["Parole da Tempo Dimenticate"] = {
314251,
},
["Atto Finale di Urael"] = {
314252,
},
["Preghiera del Mago"] = {
314253,
335752,
},
["Soffio del Rifugio"] = {
314254,
},
["Olio per Armi Intinto d'Animum"] = {
314255,
},
["Stivali Anneriti dalla Fauce"] = {
314256,
},
["Armatura dell'Ordine Dimenticata"] = {
314257,
},
["Asta del Bilanciamento"] = {
314258,
},
["Brace del Carillon"] = {
314260,
},
["Cintura del Vendicatore Giurafauce"] = {
314262,
},
["Grosso Batacchio"] = {
314264,
314590,
},
["Pietra della Fede"] = {
314266,
327370,
},
["Voto Mantenuto"] = {
314267,
327469,
},
["Secondo Coro"] = {
314268,
327468,
},
["Marchio della Fede Cieca"] = {
314269,
},
["Preghiera Esaudita"] = {
314270,
},
["Manto Annerito"] = {
314271,
},
["Anello Ingannatore Elisio"] = {
314272,
},
["Impugnatura dei Lamalucente"] = {
314273,
},
["Sigillo Urlante"] = {
314274,
},
["Piumatagliente"] = {
314275,
},
["Patto del Cantaombra"] = {
314276,
},
["Corda d'Arpa Tagliente"] = {
314277,
},
["Abito dello Zelo Selvaggio"] = {
314278,
},
["Generosità del Veggente Alato"] = {
314279,
333264,
},
["Pezzo di Vento del Vespro"] = {
314281,
333262,
},
["Spilla dello Spirito della Vallata"] = {
314282,
},
["Vespro di Diamante"] = {
314283,
333261,
},
["Tomo della Ricezione"] = {
314284,
},
["Piatto in Tributo"] = {
314285,
},
["Scheggia di Slath'gerrar"] = {
314286,
},
["Parola Indebitante"] = {
314287,
},
["Detrito d'Anima Stagnante"] = {
314288,
332873,
332876,
356254,
356255,
356641,
360953,
364937,
},
["Cenere e Animum"] = {
314289,
},
["Elmo da Guerra dei Kyrian"] = {
314290,
},
["Spalletti Elisi"] = {
314291,
},
["Sigillo del Perforapietra"] = {
314292,
},
["Prolegomeni Antichi"] = {
314293,
},
["Voto Inciso nell'Anima"] = {
314294,
},
["Avanguardia dell'Eternità"] = {
314295,
314654,
},
["Raccolta Esemplare"] = {
314302,
},
["Trasporto Esemplare"] = {
314303,
315035,
315036,
},
["Evocazione: Guardia dello Sciame"] = {
314307,
},
["Spezzaspirito"] = {
314308,
417569,
417577,
417582,
417590,
1250010,
1250992,
1251023,
1251024,
1253765,
1253767,
},
["Cancel Hivemind Area Triggers on Tek'ris"] = {
314313,
},
["Cancel Hivemind Area Triggers on Ka'zir"] = {
314314,
},
["Horde Achievement Trigger Spell"] = {
314318,
},
["Alliance Achievement Trigger Spell"] = {
314319,
},
["Indagine sulla Pietrafauce"] = {
314320,
321825,
321835,
},
["Muta del Carapace"] = {
314322,
},
["Send Event - Small Manifestation 2 [DNT]"] = {
314327,
},
["Missile: Send Event 2 [DNT]"] = {
314328,
},
["Missile: Send Event 3 [DNT]"] = {
314334,
},
["Send Event - Big Manifestation  [DNT]"] = {
314336,
},
["Drest'agath Achievement Aura"] = {
314338,
},
["Manifestazione Selvaggia"] = {
314339,
},
["Gravitas"] = {
314341,
},
["Anima Destruction - With Explosion [DNT]"] = {
314343,
},
["Globulo Vile"] = {
314346,
314348,
},
["Soffocamento Tossico"] = {
314347,
},
["Costruzione Spirito"] = {
314350,
314351,
},
["Inizio Eventi Pietrafauce"] = {
314352,
},
["Inizio Accumuli Pietrafauce"] = {
314353,
},
["Cancel all \"Try Not to Explode\" Mechanics"] = {
314354,
},
["Interruzione Connessione"] = {
314355,
},
["Play RTC: [PPV] Paragon of Purity Vignette"] = {
314358,
},
["Protezione dell'Avarizia"] = {
314359,
},
["Liturgia Blasfema"] = {
314367,
314369,
},
["Riduzione Energia"] = {
314368,
314391,
},
["Localizzazione Lich"] = {
314370,
},
["Imboscata Oscura"] = {
314373,
},
["Melma Entropica"] = {
314374,
314375,
},
["Aumento Energia"] = {
314376,
314388,
},
["Silenzio di Massa"] = {
314377,
314380,
314381,
314382,
},
["Pietra del Peccato di Kael'thas"] = {
314379,
},
["Corruzione Vile"] = {
314387,
314392,
},
["[DNT] Cleanup"] = {
314389,
350678,
430651,
430886,
431323,
433545,
433692,
469181,
},
["Massa Instabile"] = {
314395,
314398,
314403,
351626,
351629,
351630,
},
["Armate di N'zoth"] = {
314397,
},
["Sangue Zampillante"] = {
314400,
},
["[DNT] Summon Malicious Growth"] = {
314402,
},
["Manto di Fumo Rimosso"] = {
314404,
},
["Pestilenza Paralizzante"] = {
314406,
},
["Cancel Scene Auras"] = {
314407,
},
["Finale, Inizio!"] = {
314408,
321125,
},
["Azshara ongoing [DNT]"] = {
314409,
},
["OLD DO NOT USE Act 5, Begin!"] = {
314410,
},
["Dubbio Persistente"] = {
314411,
322816,
322817,
},
["Inizio Atto 6, N'zoth"] = {
314412,
},
["N'Zoth Ongoing [DNT]"] = {
314415,
},
["Perforazione Instabile"] = {
314426,
314463,
314467,
},
["Incremento Testuggine"] = {
314427,
},
["Riduzione Testuggine"] = {
314428,
},
["Sangue Persistente"] = {
314430,
},
["Fontana di Sangue"] = {
314433,
314443,
314449,
},
["Shek'zara Spell Picker"] = {
314434,
},
["Incremento Cavalcanubi"] = {
314435,
},
["Riduzione Cavalcanubi"] = {
314436,
},
["Incremento Volpino"] = {
314438,
},
["Evocazione: Ara'lon"] = {
314439,
314441,
},
["Riduzione Volpino"] = {
314440,
},
["Incremento Larion"] = {
314444,
},
["Inizio Evocazioni Albero Caduto"] = {
314445,
},
["Riduzione Larion"] = {
314446,
},
["Evocazione: Niya"] = {
314447,
314448,
326239,
},
["Spruzzo Cremisi"] = {
314452,
314457,
1318731,
},
["Terrapin Visual"] = {
314453,
},
["Affondo Travolgente"] = {
314454,
},
["Guida di Draka"] = {
314465,
314641,
},
["[INTERNAL, DNT] Encounter Cleanup"] = {
314468,
},
["Terrore a Cascata"] = {
314477,
314478,
314483,
442248,
442269,
442270,
442271,
},
["Assalto dell'Animum"] = {
314479,
319617,
323161,
323341,
},
["Cancel Azshara Exclusion Aura [DNT]"] = {
314480,
},
["Fake Azshara Credit [DNT]"] = {
314482,
},
["Richiamo Terrore della Notte"] = {
314484,
},
["Tank Joins (DNT)"] = {
314485,
},
["Fake N'Zoth Credit [DNT]"] = {
314490,
},
["[DNT] Fearbreaker"] = {
314495,
},
["Osso Saporito"] = {
314497,
},
["8.3 N'Zoth Threats - World Boss - Bonus Roll Prompt - Mogu"] = {
314500,
314501,
},
["Maledizione Spezzata"] = {
314502,
},
["Ispirazione Malvagia"] = {
314503,
314504,
},
["Annullamento Evocazione: Ara'lon"] = {
314505,
314506,
},
["8.3 N'Zoth Threats - World Boss - Bonus Roll Prompt - Grand Empress"] = {
314507,
314512,
},
["8.3 N'Zoth Threats - World Boss - Bonus Roll Prompt - Sun King"] = {
314508,
314513,
},
["8.3 N'Zoth Threats - World Boss - Bonus Roll Prompt - Aqir"] = {
314509,
314514,
},
["Annullamento Evocazione: Niya"] = {
314510,
314511,
},
["[DNT] Scene"] = {
314515,
314548,
314712,
314788,
314830,
314832,
315114,
315115,
315159,
319354,
319355,
339134,
416814,
434471,
470916,
1223646,
1223953,
1233374,
1248174,
},
["Escursione del Vuoto"] = {
314517,
315344,
320685,
451332,
451333,
451335,
451510,
},
["Frantumazione della Negazione"] = {
314518,
},
["Enter Dungeon (DNT)"] = {
314521,
},
["N'Zoth Defeated [DNT]"] = {
314523,
},
["Tasty Bone Location Ping location"] = {
314525,
},
["Pensieri Invasivi"] = {
314526,
},
["Onda Tremante"] = {
314527,
},
["Carrying Suspicious Crate [DNT]"] = {
314528,
},
["Drop Crate [DNT]"] = {
314529,
},
["Leave (DNT)"] = {
314532,
1236773,
},
["MOP Jade Forest Crash"] = {
314534,
},
["Summon Crate [DNT]"] = {
314535,
},
["MOP Horde Intro"] = {
314537,
},
["MOP Alliance Intro"] = {
314538,
},
["MOP Turtle Boat Explosion"] = {
314539,
},
["[DNT] Summon Ravenous Fleshfiend"] = {
314541,
},
["MOP Jade Statue Destruction"] = {
314542,
},
["Lordaeron Throne Room Confrontation – Horde"] = {
314549,
},
["Assedio di Lordaeron: Ribaltare le Sorti"] = {
314550,
},
["Arrivo a Zandalar - Orda"] = {
314551,
},
["Patto di Rastakhan con Bwonsamdi"] = {
314552,
},
["Cane Mangia Vermi"] = {
314553,
},
["Arrivo a Kul Tiras"] = {
314554,
},
["Evocazione: Accusatore"] = {
314555,
314638,
358160,
},
["Reame del Tormento"] = {
314556,
},
["Terrore di Rivafosca"] = {
314557,
},
["Incontro Inatteso"] = {
314560,
},
["Rise of Azshara Intro – Alliance"] = {
314562,
},
["Finale del Palazzo Eterno di Azshara"] = {
314564,
},
["Priest Join (DNT)"] = {
314567,
},
["DPS 1 Joins (DNT)"] = {
314570,
},
["DPS 2 Joins (DNT)"] = {
314571,
},
["Breccia del Gladiatore"] = {
314572,
314576,
},
["Vulnerabilità al Vuoto"] = {
314573,
},
["Dog Ping Sinew Chewers"] = {
314580,
},
["Nexus Ombroso"] = {
314581,
},
["[DNT] Summon Mindrend Tentacle"] = {
314588,
},
["Send Event: Fly Away [DNT]"] = {
314595,
},
["Sparizione Kael'thas"] = {
314596,
},
["Blocker: No Kael'thas Aura"] = {
314603,
},
["Raffica Corrompente"] = {
314604,
},
["Moscorrenda della Rabbia"] = {
314605,
},
["Corruzione Montante"] = {
314608,
},
["Condanna di Kael'thas"] = {
314613,
314637,
},
["[DNT] All Phases"] = {
314615,
},
["Morte per Oscurità"] = {
314616,
},
["Rituale del Vuoto di Ny'alotha"] = {
314624,
314626,
314627,
314631,
},
["Impostazione Salute Casuale"] = {
314629,
},
["CJBall"] = {
314633,
},
["Ira del Sole"] = {
314635,
},
["[DNT] Whispers of N'Zoth"] = {
314639,
},
["Abbandono Accusatore"] = {
314640,
},
["Crocevia"] = {
314642,
},
["Ride the Carriage [DNT]"] = {
314651,
},
["Visible Ride Aura TBD Seat 7"] = {
314652,
347762,
},
["Visible Ride Aura TBD Seat 8"] = {
314653,
347763,
},
["Sabbie Inquiete"] = {
314659,
314680,
},
["Carriage Interact [DNT]"] = {
314661,
},
["Summon Manifestations 1 [DNT]"] = {
314666,
314672,
314673,
},
["Scintilla della Forza Incrollabile"] = {
314671,
314678,
314679,
},
["[DNT] Credit - 10% Defended"] = {
314674,
},
["Necrotic Weather Effect (DNT)"] = {
314675,
},
["Ping Guardians: Kael'thas Hop On Carriage [DNT]"] = {
314677,
},
["Evocazione: Bestia del Bastione"] = {
314683,
},
["Respiro dello Spirito Eterno"] = {
314685,
314686,
314689,
},
["Sblocco Console di Gioco"] = {
314688,
314692,
},
["[DNT] Eternal Forge Located"] = {
314690,
},
["Frutto Puriano in Fermentazione"] = {
314693,
},
["Healbot AI Mk I"] = {
314694,
314695,
},
["Lancia Abissale"] = {
314696,
1267207,
1268598,
1268646,
1268647,
},
["RP Scene Convo"] = {
314697,
315190,
315196,
315199,
315201,
315247,
315250,
315405,
315406,
315407,
315426,
315428,
315429,
315431,
315452,
315485,
315490,
315492,
315522,
315650,
315651,
317951,
317979,
317983,
332453,
332483,
332486,
332490,
332502,
},
["Spine Taglienti"] = {
314698,
314727,
316679,
316680,
},
["Teleport Cosmetic"] = {
314699,
315460,
},
["[DNT] Kyrian FX 01"] = {
314700,
},
["Creatura del Vuoto"] = {
314703,
1227381,
1250138,
},
["[DNT] Kyrian FX 02"] = {
314704,
},
["Teletrasporto: Xanesh"] = {
314707,
},
["Luce Solare Concentrata"] = {
314709,
314711,
314718,
314719,
},
["Incremento Punteggio Frutta"] = {
314710,
},
["Campane Tubolari Armoniose"] = {
314737,
},
["[DNT] Kyrian FX 03"] = {
314738,
},
["[DNT] Kyrian Missile - Base to Chest"] = {
314739,
},
["\"Go for the Heart\" Abandoned"] = {
314740,
},
["Rivelazione Aspiratore"] = {
314741,
314747,
314753,
},
["Play RTC: Fallen Tree Swarmed"] = {
314743,
314744,
},
["[DNT] FlyFly"] = {
314746,
},
["Recipiente d'Animum"] = {
314749,
314783,
323931,
},
["[DNT] Anima Beam"] = {
314750,
},
["[DNT] Empowered Area Aura (0.5 Scale)"] = {
314751,
},
["In Quest Area"] = {
314757,
343949,
369377,
},
["Cosmetic Dust Base"] = {
314760,
},
["Cosmetic - Drust Spectral Form"] = {
314761,
},
["Sputo Cassa"] = {
314762,
},
["Fame Incontrollata"] = {
314764,
},
["Bomba Fatata"] = {
314765,
314766,
335706,
335707,
},
["Guida di Teotar"] = {
314767,
314768,
332321,
},
["Dono di Dama Baccaluna"] = {
314772,
332435,
335686,
335914,
335916,
344131,
},
["Rimozione Ali Fatate"] = {
314773,
335494,
335716,
335717,
},
["Kill Credit: Normal Interact"] = {
314775,
},
["Kill Credit: Small Interact"] = {
314776,
},
["Ping Braccatrice Samara"] = {
314779,
314780,
},
["Possesso Torcia Sinistra"] = {
314786,
333397,
},
["Potere Mutevole"] = {
314791,
325130,
337435,
382440,
382445,
440344,
},
["Specchi del Tormento"] = {
314793,
337048,
345417,
345977,
347436,
},
["Aura della Vittoria"] = {
314795,
},
["Attivazione Braciere dei Guardianima"] = {
314799,
},
["Nomade Infestato"] = {
314800,
},
["Aria Sottile"] = {
314805,
314919,
},
["Possesso Torcia dei Guardianima"] = {
314809,
},
["[DNT] Enable Threat Zones"] = {
314811,
344134,
},
["Spruzzo Viscoso"] = {
314812,
314813,
},
["Arco Spezzanima"] = {
314814,
314815,
314845,
314848,
},
["Freccia della Frantumazione d'Anima"] = {
314817,
},
["[DNT] Red Anima State"] = {
314818,
},
["Tentacolo Ingordo"] = {
314820,
314824,
},
["Ping Lady Dana'triss [DNT]"] = {
314822,
},
["Esplosione di Potere"] = {
314823,
},
["Pirosfera Vendicativa"] = {
314825,
317643,
},
["Attacco Aggiuntivo"] = {
314827,
},
["Specialista in Armi a Due Mani"] = {
314829,
},
["[DNT] Zone Ambience"] = {
314831,
},
["Bombing Run Complete"] = {
314833,
},
["Cosmetic Orb Channel"] = {
314837,
},
["Minaccia di Krator Gol"] = {
314839,
},
["Trasporto Necrocristallo"] = {
314841,
},
["Permanent Feign Death (Stun, Untrackable, Immune, WADead04)"] = {
314842,
},
["Dono del Corruttore"] = {
314843,
},
["Infusione Animum"] = {
314846,
319782,
319783,
},
["Assoluzione dell'Animum"] = {
314849,
},
["Oscurità in Espansione"] = {
314850,
314851,
},
["Incursione dello Schianto d'Ombra"] = {
314853,
314854,
314855,
},
["Zanne Venate di Vuoto"] = {
314861,
314862,
},
["Protoplasma Fosco"] = {
314863,
},
["Urlo dall'Abisso"] = {
314868,
},
["Torrente di Veleno"] = {
314872,
314876,
1307170,
},
["Portale per la Follia"] = {
314875,
314877,
314879,
},
["Ondata d'Isteria"] = {
314880,
},
["Anima-bound Wraps - Turn-in"] = {
314888,
},
["Tentacolo Esplosivo"] = {
314894,
314895,
314896,
314897,
315578,
315579,
315580,
315582,
315600,
315601,
},
["Visectus"] = {
314898,
331833,
},
["Cosmetic - Goo Puddle"] = {
314899,
},
["Antro della Matriarca Gorm Individuato"] = {
314900,
},
["Matriarch Cave 1 Emote"] = {
314901,
314902,
},
["Summon Manifestations 2 [DNT]"] = {
314913,
314914,
314915,
},
["Summon Manifestations 3 [DNT]"] = {
314918,
},
["Aureola Frammentata"] = {
314920,
314922,
314930,
314956,
314958,
},
["Forma d'Aquila"] = {
314921,
},
["Prosciugamento Nucleo d'Animum"] = {
314923,
314924,
},
["Buzzer Beater Achievement Tester"] = {
314928,
},
["Occhio del Carceriere: Scarica dell'Anima"] = {
314932,
},
["Sentinella Necrotica"] = {
314934,
},
["Scarica di Luce"] = {
314935,
361316,
361393,
361654,
1230609,
1230612,
1230640,
1237284,
1246549,
1282897,
1284126,
1284176,
},
["Assalto della Forgia"] = {
314937,
},
["Sintonizzazione del Cuore"] = {
314940,
315005,
315007,
},
["Pulsante di Zona Runa 1"] = {
314941,
},
["\"Restless Dreamer\" First Conversation"] = {
314945,
},
["All Talked Out"] = {
314946,
},
["Test Summon Void Orb"] = {
314947,
},
["Dome Cosmetic"] = {
314948,
315089,
},
["Occhio del Carceriere: Preda"] = {
314949,
},
["Fog FX"] = {
314950,
},
["[DNT] LT Ghost VFX"] = {
314951,
},
["Pinnavuota Impanato"] = {
314959,
},
["K'bab"] = {
314960,
},
["Delizia Dubbia"] = {
314961,
},
["Gulasch Spettrale"] = {
314962,
},
["Masticatore alla Griglia"] = {
314963,
},
["Cancel and Cleanup Quest 01 [DNT]"] = {
314964,
},
["Cancel and Cleanup Quest 04 [DNT]"] = {
314965,
},
["Scene 1A - Jealousy [DNT]"] = {
314968,
},
["Scene 1B - Arrogance [DNT]"] = {
314971,
},
["Scene 1C - Greed [DNT]"] = {
314972,
},
["Scene 2A - Lich King [DNT]"] = {
314976,
},
["Scene 2B - Void Lords [DNT]"] = {
314977,
},
["Scene 2C - Burning Legion [DNT]"] = {
314978,
},
["Scene 3 - All of Them [DNT]"] = {
314979,
},
["Start Inquisition [DNT]"] = {
314981,
},
["Force Cast: Determine Which Step I'm On [DNT]"] = {
314982,
},
["Send Event: Sins 1 [DNT]"] = {
314983,
},
["Send Event: Sins 2 [DNT]"] = {
314984,
},
["Send Event: Sins 3 [DNT]"] = {
314985,
},
["Eco degli Eoni"] = {
314988,
},
["Nel Ruolo di Xavius"] = {
314989,
344486,
},
["Cleanup NPCs"] = {
314990,
},
["Nel Ruolo di Illidan"] = {
314991,
},
["Raccolta Mana"] = {
314997,
315204,
315205,
315236,
},
["Scalpello d'Ombra"] = {
315000,
1260707,
},
["Indicatore Runa"] = {
315001,
},
["Pulsante di Zona Runa 2"] = {
315004,
},
["Pulsante di Zona Runa 3"] = {
315006,
},
["\"The Restless Dreamer\" Abandoned"] = {
315008,
},
["\"The Restless Dreamer\" Completed"] = {
315009,
},
["Serpe delle Nubi d'Avorio"] = {
315014,
},
["Missile: Expelled Anima (Kael'thas Visions) [DNT]"] = {
315015,
},
["Crisalide del Sognatore Vincolata"] = {
315016,
},
["Portal Closing Visuals"] = {
315017,
},
["Avvistatore Sentinella"] = {
315020,
},
["Missile: Absorb Anima [DNT]"] = {
315021,
},
["Spuntone della Sentinella"] = {
315022,
315023,
427826,
},
["Sentry Ping (DNT)"] = {
315024,
315028,
315030,
315031,
315032,
315033,
},
["[DNT] Teleport - Chamber of Heart"] = {
315034,
},
["Vuoto Profondo"] = {
315039,
315041,
},
["Despawn All Clones [DNT]"] = {
315044,
376453,
397522,
397546,
407050,
1280216,
},
["Evocazione: Esemplare Evoluto"] = {
315045,
315047,
315048,
315049,
315050,
315051,
},
["Forma della Visione"] = {
315052,
315053,
315110,
456478,
},
["Spedizione Scontri tra Mascotte: Sotterranei di Roccianera"] = {
315054,
},
["Cosmetic Kneel"] = {
315055,
},
["Sentinella Visibile"] = {
315057,
},
["Bug Duo Achievement Spell A"] = {
315058,
},
["Contenitore d'Animum"] = {
315061,
},
["Sins Credit"] = {
315068,
315069,
},
["Ping Self and Summons On Lich Death [DNT]"] = {
315078,
},
["Fiamme della Furia"] = {
315084,
389694,
395001,
},
["Ombre Sinistre"] = {
315085,
},
["Necromancer Auto Attack Override"] = {
315086,
},
["Denti del Drago"] = {
315087,
},
["Illusione dei Venthyr"] = {
315091,
},
["Slancio di Ferro"] = {
315095,
},
["Transizione Fase della Mente"] = {
315096,
315103,
315106,
315185,
316986,
317774,
},
["Stanza Vivente"] = {
315097,
},
["[DNT]Clear Dialogue And Flag Quests"] = {
315105,
},
["Evocazione: Fuoco Fatuo dell'Animum"] = {
315109,
},
["Bug Duo Achievement Spell B"] = {
315117,
},
["Bug Duo Achievement Spell C"] = {
315120,
},
["Bug Duo Achievement Cover"] = {
315128,
},
["Salto della Fiducia"] = {
315130,
},
["Grrloc Gigantesco"] = {
315132,
1305612,
},
["Entrata nelle Visioni"] = {
315136,
},
["Trucidasque è Vicino"] = {
315137,
},
["Trasformazione Iniziale di Irathion"] = {
315140,
320348,
},
["Disattivazione Vasca di Piaga"] = {
315141,
},
["Rimozione Trasformazione Irathion"] = {
315142,
},
["Segui il Sentiero"] = {
315143,
},
["Potenziamento Sigillo di Trucimorte"] = {
315144,
315170,
315172,
315173,
},
["Abbandono Visioni"] = {
315147,
},
["Cosmetic - Runes"] = {
315148,
315167,
315171,
315174,
},
["Infusione della Fiamma Eterna"] = {
315151,
315152,
},
["Ping Huln"] = {
315153,
315239,
315824,
315835,
315836,
315837,
321788,
},
["Occhio della Corruzione"] = {
315154,
315161,
315169,
315270,
},
["Ingresso Fine del Sogno"] = {
315155,
315223,
337455,
},
["Difese della Biblioteca"] = {
315156,
315157,
315158,
315164,
315166,
},
["Abbandono Fine del Sogno"] = {
315160,
337450,
},
["[DNT] Convo - Pre-Attack"] = {
315162,
},
["Costruzione Specchio"] = {
315165,
},
["Abomination - Visual - Prop - Weapon Pack"] = {
315177,
},
["Chat Whisper Points 0 @ Target"] = {
315181,
},
["Draining Anima [DNT]"] = {
315183,
},
["Archivist Visual"] = {
315188,
},
["[DNT] Black Empire Image"] = {
315191,
},
["Libro Selvaggio"] = {
315192,
315193,
},
["[COSMETIC, DNT] Intro 2"] = {
315200,
},
["[DNT] Countess Mirror Teleport"] = {
315210,
315213,
},
["Pozze delle Fiamme"] = {
315212,
315238,
},
["Offerta di Mana"] = {
315216,
315227,
315228,
},
["Evocazione: Huln"] = {
315217,
323389,
},
["Mantenimento Evocazione: Huln"] = {
315218,
},
["Muar"] = {
315221,
},
["Anubisath Sfregiato dal Vuoto"] = {
315225,
},
["Crescita Ossea"] = {
315226,
315234,
315245,
315435,
315436,
320428,
320429,
320430,
320431,
323022,
323052,
323055,
},
["Prole dell'Alveare Aqir"] = {
315229,
},
["Lumiole"] = {
315230,
321436,
322245,
322264,
322265,
322266,
},
["Ra'kim"] = {
315231,
},
["Cosmetic - Obelisk"] = {
315232,
},
["Inno della Purezza"] = {
315233,
338911,
},
["Assassino"] = {
315237,
},
["Richiamo del Signore del Profondo"] = {
315243,
315244,
315246,
},
["Testa Fumante"] = {
315248,
},
["Ping Accuser, Kael'thas and Draka"] = {
315249,
},
["Fase 3: Il Profeta"] = {
315253,
},
["Discepoli Illusori"] = {
315255,
315256,
},
["Sicurezza Fuori Controllo"] = {
315260,
315262,
},
["[DNT] Countess Mirror Teleport Back"] = {
315264,
},
["Portale della Vita"] = {
315265,
},
["Torcia di Alalesta"] = {
315266,
},
["Conoscenza Sinistra"] = {
315267,
315272,
},
["Corona dei Mietitori"] = {
315268,
315570,
315684,
332853,
354219,
},
["Risolutezza dei Reietti"] = {
315273,
315310,
},
["[DNT] Summon Dellorah"] = {
315274,
315275,
319459,
},
["Tocco della Follia"] = {
315276,
315278,
315279,
},
["Cancellante"] = {
315277,
315281,
315282,
320249,
},
["Teletrasporto Speculare: verso Maldraxxus"] = {
315280,
},
["Teletrasporto Speculare: da Maldraxxus"] = {
315283,
},
["[DNT] Wave Event 01"] = {
315284,
},
["Muco"] = {
315285,
419957,
420000,
420005,
420006,
420007,
1256181,
1256182,
1256183,
1256184,
1256185,
},
["Aggiunta Modificatore Chiave del Potere: Risveglio"] = {
315287,
},
["Bacchetta della Morsa Gelida"] = {
315288,
315289,
315293,
337194,
},
["C'thuffer"] = {
315290,
},
["Colore Barra dell'Energia"] = {
315294,
348742,
},
["Lepre Sfregiata dal Vuoto"] = {
315297,
},
["Gatto Sfregiato dal Vuoto"] = {
315298,
},
["Crosta del Cuore Ghiacciata"] = {
315300,
315312,
315313,
},
["Ratto Sfregiato dal Vuoto"] = {
315301,
},
["Anomalus"] = {
315302,
},
["Scarabeo Sfregiato dal Vuoto"] = {
315303,
},
["Tanfo"] = {
315304,
},
["Attivazione Inseguitori"] = {
315307,
},
["Light down Stalkers"] = {
315308,
},
["Briglie Spettrali"] = {
315314,
315315,
},
["Spine Sotterranee"] = {
315316,
},
["Introduzione Tributiere"] = {
315318,
},
["Avena Spettrale"] = {
315319,
347978,
},
["Manomissione Cristallo del Comando"] = {
315320,
},
["Bolla d'Animum"] = {
315321,
},
["Ysera"] = {
315323,
315332,
},
["[DNT] Send Event - Stage 1 Done"] = {
315324,
},
["The Tithelord Intro - Mihaela"] = {
315325,
},
["The Tithelord Intro 03 - Clean Up"] = {
315328,
},
["The Tithelord Intro 04 - Clean Up Mihaela Only"] = {
315329,
},
["[DNT] Mirror to Countess"] = {
315333,
},
["[DNT] Wave Event 02"] = {
315337,
},
["[DNT] Wave Event 03"] = {
315338,
},
["K'arin"] = {
315339,
},
["In Mezzo agli Occhi"] = {
315341,
},
["Inizio Acchiappasogni A"] = {
315343,
},
["Attacco al Tempio"] = {
315345,
},
["[DNT] Sand Pile"] = {
315346,
},
["Litogeni - Rimozione"] = {
315347,
},
["Ping Ysera"] = {
315348,
335999,
},
["Uccisione di Ysera"] = {
315351,
315500,
},
["Tentacolo Corrotto"] = {
315353,
},
["Fiatomarcio"] = {
315355,
},
["Scambio di Cavalcatura"] = {
315356,
315357,
},
["Summon Laser Bunny"] = {
315359,
},
["Perforatore Aqir"] = {
315360,
},
["Osservazione Larion"] = {
315361,
},
["Perfidia del Gladiatore"] = {
315362,
315364,
315391,
315392,
316008,
},
["Cammello Pigmeo"] = {
315363,
},
["Presa della Contessa"] = {
315365,
},
["Guardiano delle Dune Maledetto"] = {
315367,
},
["Carovana"] = {
315368,
},
["Guardingo Malvagio"] = {
315370,
},
["Difensore di Giada"] = {
315371,
},
["Gru Piumariosa"] = {
315372,
},
["Lama della Sofferenza"] = {
315373,
},
["Controllo Distanza"] = {
315374,
315375,
315376,
},
["Inizio Acchiappasogni B"] = {
315377,
},
["Inizio Acchiappasogni C"] = {
315378,
},
["Mantenimento Evocazioni: Shandris"] = {
315380,
},
["Mantenimento Evocazioni: Qadarin"] = {
315382,
},
["Evocazione: Qadarin"] = {
315384,
},
["Portal Eye Cosmetic"] = {
315389,
},
["Chat Whisper Points 0 @ Self"] = {
315390,
},
["Fine Acchiappasogni"] = {
315397,
},
["Dreamcatcher A Credit"] = {
315398,
},
["Tomo del Trasporto"] = {
315399,
},
["Sussurro di Il'gynoth"] = {
315403,
315404,
315478,
315479,
315483,
315486,
315487,
},
["Rimozione Volo"] = {
315408,
315409,
},
["[DNT] Stomp"] = {
315412,
},
["[DNT] Emerging"] = {
315420,
},
["Fine della Fine del Sogno"] = {
315421,
315422,
},
["Dreamcatcher B Credit"] = {
315423,
},
["Dreamcatcher C Credit"] = {
315424,
},
["[DNT] Mikanikos Holding Bubble of Crown Materials"] = {
315425,
},
["Serpe da Guerra dei Rajani"] = {
315427,
},
["Incantesimo del Trasporto"] = {
315430,
317839,
318015,
320466,
320754,
326613,
327061,
328607,
328614,
328636,
328637,
334622,
334624,
341485,
359056,
},
["Tomo delle Prelibatezze Indicibili"] = {
315434,
316389,
},
["[DNT] Metals"] = {
315438,
},
["[DNT] Splat"] = {
315439,
},
["Avanzata Alata"] = {
315441,
316845,
},
["Dovere della Morte"] = {
315442,
324128,
324164,
324165,
337430,
341340,
},
["Arto di Abominio"] = {
315443,
323710,
323798,
323950,
335486,
335933,
340735,
383312,
383315,
431048,
440346,
1263566,
1263568,
1263569,
},
["Riduzione Salute di Ysera"] = {
315444,
315447,
},
["Tenda del Negozio"] = {
315445,
},
["Apertura della Tenda"] = {
315446,
},
["Death Credit"] = {
315448,
},
["Cast Guardians [DNT]"] = {
315450,
},
["Clear Guardians [DNT]"] = {
315451,
345747,
345748,
},
["Dardo Prode"] = {
315454,
342168,
348019,
},
["Spinta Cavalcatura verso le Barre"] = {
315462,
315488,
315489,
},
["Cosmetic Hang Upside Down"] = {
315463,
},
["Apparizione Coltello"] = {
315467,
315602,
},
["[DNT] Bell Cosmetic 1"] = {
315469,
},
["Knife Cosmetic"] = {
315470,
},
["Rimozione Aura della Condizione"] = {
315472,
},
["[DNT] Bell Cosmetic 2"] = {
315474,
},
["Incorporamento"] = {
315476,
315610,
},
["[DNT] Bell Cosmetic 3"] = {
315477,
},
["Forza della Fiamma"] = {
315480,
315481,
315537,
},
["Draven Vola nello Specchio"] = {
315482,
},
["[DNT] Obsidian"] = {
315484,
},
["Cosmetic - Offhand Book"] = {
315493,
},
["Large Ritual Obelisk Area Denial"] = {
315494,
},
["Caldo Fiammeggiante"] = {
315497,
318359,
390416,
390417,
391251,
391257,
408639,
408640,
408839,
408851,
410676,
411400,
},
["[INTERNAL, DNT] Kill Trash"] = {
315498,
330494,
},
["[DNT] Eternal Flame"] = {
315499,
},
["Visuali"] = {
315501,
315503,
315693,
},
["[DNT] Trigger Summons"] = {
315504,
},
["Valido"] = {
315509,
},
["Ping Skeletons [DNT]"] = {
315510,
339439,
},
["Trappola Vincolaossa"] = {
315511,
339440,
},
["[DNT] Mikanikos Work on Forge"] = {
315518,
315519,
},
["Inanimate Skeleton [DNT]"] = {
315523,
},
["[DNT] Summon Alwin"] = {
315528,
},
["Magistrale"] = {
315529,
315530,
315531,
320253,
},
["Cosmetic Stoneform"] = {
315536,
330971,
335592,
345968,
},
["[DNT] Emissary Tracker: Amathet"] = {
315538,
315539,
},
["Book Tornado Visuals [DNT]"] = {
315540,
},
["[DNT] Emissary Tracker: Aqir"] = {
315541,
315542,
},
["Espediente"] = {
315544,
315545,
315546,
320257,
},
["[DNT] Emissary Tracker: Mantid"] = {
315547,
315548,
},
["Versatile"] = {
315549,
315552,
315553,
320259,
},
["[DNT] Emissary Tracker: Mogu"] = {
315550,
315551,
},
["Criticità"] = {
315554,
315557,
315558,
320261,
1281178,
1281184,
1284702,
},
["[DNT] Emissary Tracker: N'Zoth (Uldum)"] = {
315555,
315556,
},
["[DNT] Emissary Tracker: N'Zoth (Vale)"] = {
315559,
315560,
},
["Attivazione Ancora"] = {
315562,
315893,
},
["Arrivo di Tyrande"] = {
315566,
315568,
},
["Fase di Voras"] = {
315567,
},
["Barlume di Lucidità"] = {
315573,
315574,
318239,
},
["Ping Necromancer [DNT]"] = {
315577,
},
["Al Tempio"] = {
315581,
},
["Maledizione dei Mietitori"] = {
315583,
315612,
},
["Vita Caricata"] = {
315586,
315787,
316522,
},
["Aspirante"] = {
315590,
315591,
315592,
351242,
},
["Autorità di Revendreth"] = {
315593,
329350,
329887,
329896,
340716,
341092,
341093,
341174,
},
["Abilità dei Venthyr"] = {
315594,
},
["Immunità al Miasma"] = {
315596,
},
["Evocazione: Emeni"] = {
315598,
315599,
315934,
315935,
322731,
322732,
341961,
359896,
359897,
},
["Elusivo"] = {
315607,
315608,
315609,
},
["Lacrima di Azeroth"] = {
315613,
315629,
},
["Alwin è Vicino"] = {
315614,
},
["Bunny Shouter [DNT]"] = {
315615,
},
["Gioielli Adornati dei Voldunai"] = {
315616,
},
["[DNT] Cancel Alwin Aura"] = {
315619,
},
["Carota con Spezie Esotiche"] = {
315623,
},
["Rame di Guerra dei Marefiero"] = {
315627,
},
["Tomo dell'Oratore delle Maree"] = {
315628,
},
["Evocazione: Daelos"] = {
315630,
315631,
},
["Estrazione Condotto dell'Enzima"] = {
315634,
},
["Raggio del Condotto dell'Animum"] = {
315635,
315670,
},
["Conversation to Threat List [DNT]"] = {
315636,
315646,
315652,
315653,
315654,
315655,
},
["Fregio del Soldato Caduto"] = {
315638,
315649,
},
["Ping Self - If Demon Creator Fails Condition"] = {
315639,
},
["[DNT] Maintain Aura: Crown of the Harvesters 01"] = {
315641,
},
["[DNT] Credit - Void Conduit"] = {
315644,
315726,
},
["Kill Credit to Threat List [DNT]"] = {
315657,
},
["Collegamento Condotto dell'Animum"] = {
315661,
315662,
},
["Statuetta di Jani"] = {
315663,
},
["Estrazione Condotto della Bile"] = {
315666,
},
["Kill Credit: Interrogation Complete [DNT]"] = {
315669,
},
["Tentacolo Falciante"] = {
315673,
315820,
315862,
},
["Annullamento Condotto dell'Animum"] = {
315676,
},
["Favore di N'zoth"] = {
315678,
315679,
},
["Emeni"] = {
315680,
325188,
},
["Verdastri Colline di Rovostrozzo"] = {
315682,
},
["[DNT] Maintain Aura: Crown of the Harvesters 02"] = {
315686,
},
["Instillamento di Vita"] = {
315687,
},
["Combinazione..."] = {
315688,
},
["Evocazione: Demoni di Oblio del Peccato"] = {
315692,
},
["Summon Crystal [DNT]"] = {
315694,
},
["Risequenziazione"] = {
315695,
},
["Procedere con Cautela"] = {
315700,
315702,
315709,
},
["Summon Gargoyle [DNT]"] = {
315701,
},
["Spasmi dello Smembramento"] = {
315712,
315713,
315714,
},
["Permanent Feign Death (Crit Wound Anim Kit + Stun) (No Movement)"] = {
315719,
},
["[DNT] Ping Fans"] = {
315721,
},
["Salto d'Anima"] = {
315729,
},
["Purezza dell'Anima del Mondo"] = {
315730,
316922,
},
["Ping Speaker"] = {
315731,
348052,
},
["[DNT] Ping Questgivers"] = {
315735,
315861,
327047,
327081,
},
["Vuoto Caricato"] = {
315736,
1227475,
},
["Costrutto"] = {
315738,
323564,
},
["Trasporto Corpo"] = {
315739,
339358,
339429,
},
["Energizzazione Condotto dell'Animum"] = {
315741,
315743,
},
["Assalto Infuso d'Animum"] = {
315745,
334660,
},
["Periodic Agony World State Updater"] = {
315754,
},
["Autorità Concessa"] = {
315755,
},
["Trasmutazione Cristallo"] = {
315756,
},
["Morso del Segugio d'Ombra"] = {
315757,
},
["Manto del Vuoto"] = {
315763,
315774,
1227516,
},
["Trasmutazione Pietra"] = {
315764,
},
["Interact (Summon General Draven) [DNT]"] = {
315768,
},
["Reverse Cast: Ride [DNT]"] = {
315770,
319947,
356476,
362604,
},
["Ride Gargoyle [DNT]"] = {
315771,
315798,
315799,
315800,
315812,
315813,
362602,
366774,
},
["Post Intro Conversation"] = {
315773,
317424,
317671,
318334,
318432,
},
["Anim Test - Cast to Channel"] = {
315775,
},
["Anim Test - Submerge to Submerged to Emerge"] = {
315776,
},
["[DNT] Ping Plague Deviser"] = {
315777,
},
["[DNT] Ping Plague Deviser - Cauldron Last"] = {
315778,
},
["[DNT] Ping Plague Deviser - Venom Last"] = {
315779,
},
["[DNT] Ping Plague Deviser - Spores Last"] = {
315781,
},
["Coperto di Fango"] = {
315786,
},
["Initial Rp Credit [DNT]"] = {
315792,
},
["Daelos"] = {
315794,
},
["[DNT] Force Cast - Ping"] = {
315795,
},
["[DNT] Cancel - Instill Life"] = {
315797,
},
["Raggio d'Animum"] = {
315801,
324587,
473467,
},
["Trappola Azzoppante"] = {
315802,
315803,
315804,
315805,
315806,
},
["Geode d'Azerite Luminoso"] = {
315809,
},
["Protezione della Genialità Inimmaginabile"] = {
315810,
},
["Distintivo del Custode Risplendente"] = {
315811,
},
["Mistura Fermentata"] = {
315814,
},
["[DNT] Spell Haste Scaling w/ Group Size"] = {
315815,
},
["Pozione Speziata"] = {
315817,
},
["Fiato Speziato"] = {
315819,
},
["Giudizio Finale"] = {
315822,
315825,
315828,
},
["Incappucciato"] = {
315831,
},
["[DNT] Bell of Transport"] = {
315833,
},
["Nascita della Poltiglia"] = {
315839,
},
["Pozione Fiacca"] = {
315845,
316100,
},
["Draco dei Quattro Venti"] = {
315847,
},
["Pozione Nauseante"] = {
315849,
},
["[DNT] Piing Prisoner"] = {
315852,
},
["Shift Phase [DNT]"] = {
315855,
329411,
331351,
342289,
352240,
354181,
422421,
},
["Cancel Shift Phase and Despawn [DNT]"] = {
315856,
343914,
343915,
348399,
},
["Disastro a Cascata"] = {
315857,
},
["Archivio di Ricerca"] = {
315863,
},
["Varco Tenebroso"] = {
315864,
},
["Lancio Contenitore d'Animum"] = {
315869,
346242,
},
["Evocazione: Maximus"] = {
315870,
},
["Evocazione: Floki"] = {
315871,
},
["Anim Test - ReadySpellOmni -> SpellCastOmni -> ChannelCast"] = {
315873,
},
["Anim Test - ReadyOmni to CustomSpell01"] = {
315874,
},
["Furia di N'zoth"] = {
315875,
316198,
},
["Reliquia Sacra"] = {
315879,
317829,
1245872,
},
["Anima di Emeni Scelta"] = {
315883,
},
["Vuoto del Silenzio"] = {
315887,
315890,
315892,
},
["Cancel Shift Phase [DNT]"] = {
315896,
331352,
354187,
},
["[DNT] IN Redelav Hall"] = {
315898,
},
["Morte della Sinapsi"] = {
315899,
},
["Sparizione Aqir Acido"] = {
315905,
},
["Costeggiamento Tentacolare"] = {
315908,
315909,
315917,
315922,
315923,
},
["[DNT] Start 8.3 Main Line"] = {
315911,
315912,
315914,
315915,
},
["Inseguimento Implacabile"] = {
315918,
315945,
389819,
394828,
394829,
444776,
446040,
446044,
1262514,
1262516,
1262517,
},
["Carve Devourer Cleanup"] = {
315920,
},
["Credit: Dragon Remains"] = {
315925,
},
["Missioni Dopo Emeni"] = {
315929,
},
["Contusione Mandibolare"] = {
315947,
},
["Energizzazione Ra-Den"] = {
315950,
},
["Apparizione Velo dell'Angoscia"] = {
315953,
},
["Cicatrice Nera"] = {
315954,
},
["Verga del Riutilizzo"] = {
315956,
},
["Pacificazione Gorm"] = {
315957,
},
["Teletrasporto: Città di Meccagon"] = {
315958,
319451,
},
["Colpito dal Panico"] = {
315963,
},
["[DNT] Condemn Soul"] = {
315977,
},
["[DNT] Relinquish Soul"] = {
315981,
},
["Neurone Corrotto"] = {
315982,
318896,
},
["[DNT] Create Loot"] = {
315986,
},
["Mangialettere"] = {
315987,
},
["Sguardo Malevolo"] = {
315991,
316020,
},
["Coraggio Risoluto"] = {
315993,
},
["Solitudine Ossessionante"] = {
315999,
},
["[DNT] Spawn Adds"] = {
316000,
316001,
},
["Consumo Liquame Instabile"] = {
316002,
},
["Resilienza dell'Aspetto"] = {
316006,
},
["Possesso Oggetto da Collezione"] = {
316010,
},
["Pappa Reale"] = {
316026,
},
["Consumo Carcassa Nociva"] = {
316030,
},
["Consumo Carcassa Entropica"] = {
316031,
},
["Enter Garden ping [DNT]"] = {
316032,
},
["Mossa di Emeni"] = {
316033,
},
["Tell Food to Ride"] = {
316039,
},
["Spruzzo Coagulato"] = {
316040,
},
["Evocazione: Spirito Frammentato"] = {
316041,
},
["Enter Garden credit [DNT]"] = {
316048,
},
["Impostazione Mappa Chiave del Potere: Operazione: Meccagon - Discarica"] = {
316052,
},
["Impostazione Mappa Chiave del Potere: Operazione: Meccagon - Officina"] = {
316053,
},
["Gargoyle - Mount Anim Replacements"] = {
316055,
},
["Strattone della Catena della Saracinesca"] = {
316058,
},
["Terreno Esplosivo"] = {
316061,
316069,
316070,
316071,
429839,
},
["Motore dell'Animum"] = {
316064,
316083,
},
["Esistenza Corrotta"] = {
316065,
317276,
},
["[DNT] Shadow of Vexiona VFX"] = {
316067,
},
["Pantano di Fango"] = {
316075,
316078,
316497,
316498,
},
["Scene, Small"] = {
316076,
},
["Cristallo Rotto"] = {
316079,
},
["[DNT] Candle Ping"] = {
316091,
},
["Grido Terrificante"] = {
316093,
350653,
465718,
},
["Possesso Osso"] = {
316095,
},
["Divoramento Animum"] = {
316096,
316419,
316423,
320307,
350503,
350597,
365268,
},
["Cura degli Aqir"] = {
316097,
},
["[DNT] Enter Phase First Time Cooldown Aura"] = {
316098,
},
["Aculeo Vile"] = {
316102,
316103,
316105,
316106,
},
["Estasi Malefica"] = {
316107,
324536,
324540,
324557,
417875,
418015,
1253939,
1254057,
},
["[DNT] Failsafe Teleport"] = {
316114,
},
["Assalitore Mortale"] = {
316141,
},
["Aura del Tuono"] = {
316152,
},
["Spine degli Aqir"] = {
316181,
},
["Start Event [DNT]"] = {
316190,
356074,
356376,
375060,
391908,
407587,
},
["[DNT] Candle Ping 2"] = {
316195,
},
["Terrore Risvegliato"] = {
316200,
316223,
1313762,
1313763,
1314096,
1314097,
1314100,
1314101,
},
["Mythic Add Creature Cosmetics"] = {
316210,
},
["Onda di Terrore"] = {
316211,
1264693,
},
["Sputo di Sudiciume"] = {
316212,
316213,
316214,
},
["Sguardo di Visectus"] = {
316221,
331824,
337568,
},
["Spruzzo Nocivo"] = {
316222,
421904,
421908,
421915,
421916,
1294934,
1294958,
1307635,
},
["[DNT] Hide Players - Exit Vehicle Cancels"] = {
316228,
},
["Perduto"] = {
316233,
1298796,
},
["Maledetto!"] = {
316238,
318329,
1245472,
1308503,
},
["Placeholder Event Announce: Self [DNT]"] = {
316240,
},
["Obelisco del Terrore"] = {
316241,
},
["Animazione Ciottolo"] = {
316244,
},
["Danza degli Scheletri"] = {
316245,
},
["Pelle di Pietra Inferiore"] = {
316250,
},
["Rimozione Ombratetra"] = {
316251,
},
["Pergamena del Teletrasporto"] = {
316255,
},
["Evocazione: Ta'eran"] = {
316268,
316277,
},
["Lightning Pool Trigger Targetting"] = {
316269,
},
["Lightning Pool Trigger Targetting Aura"] = {
316270,
},
["Vesti di Dundae"] = {
316272,
},
["Cultist Boss Melee Override"] = {
316273,
},
["Tocco di Dolore"] = {
316274,
},
["Predone delle Distese"] = {
316275,
},
["Terrore dei Cieli dei Nomadi"] = {
316276,
},
["Placeholder Event Announce: Dest [DNT]"] = {
316280,
},
["Conoscenza Mietitore"] = {
316287,
},
["Test [DNT]"] = {
316288,
332441,
341806,
383890,
401185,
407126,
434971,
452083,
1233427,
1279440,
1279578,
},
["Defend Qadarin credit [DNT]"] = {
316291,
},
["Conoscenza del Vuoto"] = {
316292,
},
["Cosmetic Boss Submerge"] = {
316299,
316300,
317288,
},
["Chele"] = {
316311,
317528,
},
["Bubbling Overflow Cosmetic Missile"] = {
316312,
316313,
},
["Zolla di Terra"] = {
316314,
316315,
317531,
317532,
317533,
},
["[DNT] Sinstone Golem Chest"] = {
316316,
},
["Dondolamento Mordicchio Succoso"] = {
316317,
},
["Tentacoli della Sala del Cuore"] = {
316324,
},
["Essenza Protetta"] = {
316325,
},
["[DNT] Unstable Memory"] = {
316328,
316365,
},
["Lettura Peccati"] = {
316329,
},
["[DNT] Well Fed"] = {
316330,
316335,
316342,
},
["Drone Malevolo"] = {
316337,
},
["Museruola della Forgiafatua"] = {
316338,
},
["Fuco Barbigliombra"] = {
316339,
},
["Brulicatore Malvagio"] = {
316340,
},
["Velocità dello Zoccolo"] = {
316341,
325938,
},
["Parassita Semovente"] = {
316343,
},
["Soffio del Corno"] = {
316344,
},
["[DNT] Treasure Chest Spawn"] = {
316345,
316346,
},
["Furia Vorace"] = {
316354,
},
["Winged Feather Fall Starting Knockback"] = {
316356,
},
["Ali Residue"] = {
316357,
342417,
},
["Essenza Persistente della Creatura Alata"] = {
316359,
},
["Avvertimento di Baccaluna"] = {
316363,
},
["Riflesso Astrale"] = {
316367,
},
["Portatore d'Ombra"] = {
316368,
},
["Kill Credit: Korayn Found"] = {
316369,
},
["Ping Korayn"] = {
316370,
330559,
330599,
330601,
330603,
334868,
},
["Vortice di Selvarden"] = {
316379,
316380,
},
["Portatore del Vuoto"] = {
316384,
},
["Riflesso d'Ombrofuoco"] = {
316386,
},
["Ping - Bloody Lump"] = {
316388,
},
["Trasporto Cuscino"] = {
316394,
316535,
},
["Shandris Depart ping [DNT]"] = {
316395,
345117,
345118,
},
["Trasporto Pianta"] = {
316396,
},
["[INTERNAL, DNT] Phase Control - A"] = {
316398,
},
["[INTERNAL, DNT] Phase Control - B"] = {
316399,
},
["Maintain Summons: Thiernax Ride [DNT]"] = {
316400,
},
["Summon: Thiernax Ride [DNT]"] = {
316401,
},
["Esecuzione Migliorata"] = {
316402,
316405,
397569,
397708,
1292024,
},
["[DNT] Ping Vashj to Read"] = {
316407,
},
["Girocottero a Ricerca"] = {
316410,
},
["[DNT] Generic - Devourer Gorger Beam"] = {
316416,
354217,
},
["Caricamento Capsula di Salvataggio"] = {
316417,
},
["Cancel Maintain Summons: Thiernax Ride [DNT]"] = {
316418,
},
["Caccia Selvaggia in Movimento"] = {
316420,
343887,
343888,
},
["[DNT] Anima Missile Transform"] = {
316429,
},
["Ping - Dundae"] = {
316436,
},
["Prestanza Marziale"] = {
316440,
1273062,
},
["[DNT] Ping Followers to Despawn"] = {
316446,
},
["Bastone Aggiustatore Acquisito"] = {
316447,
},
["[DNT] Ny'alotha Trinket Aura"] = {
316455,
},
["Denteossa Stordito"] = {
316456,
316495,
343754,
343757,
},
["[DNT] Ny'alotha Trinket Aura CANCEL"] = {
316457,
},
["Risata Illusoria"] = {
316458,
},
["Denteossa Catturato"] = {
316462,
},
["Cosmetic - Confused State (Head)"] = {
316465,
1246086,
},
["Denteossa Neonato"] = {
316466,
316554,
316555,
344814,
},
["[DNT] Ride Vehicle"] = {
316471,
316472,
322787,
344320,
348004,
359445,
381667,
414281,
430586,
446893,
453074,
462799,
465410,
465413,
1225031,
1228484,
1233795,
1281731,
1290647,
1293882,
1296129,
},
["Teletrasporto: Corte"] = {
316475,
},
["Defense Repaired Credit"] = {
316476,
},
["Flusso del Vuoto"] = {
316477,
},
["[DNT] Eject Passenger"] = {
316478,
},
["Camminatore dei Cadaveri"] = {
316480,
326757,
326758,
326759,
326760,
336794,
},
["Veleno Perforacuori"] = {
316483,
316496,
316506,
316513,
316521,
316524,
},
["[DNT] Aspirant Ritual"] = {
316487,
316488,
316489,
317909,
317921,
317933,
},
["Bomba di Fuoco dei Mantid"] = {
316492,
316500,
316501,
316512,
316516,
},
["Zoccolorapido Elusivo"] = {
316493,
},
["Consumato da N'zoth"] = {
316526,
},
["Velocità dei Quattro Venti"] = {
316530,
},
["Abominevole Trasformazione"] = {
316532,
316581,
316603,
},
["Bava Caustica"] = {
316533,
},
["Sfogo Oscuro"] = {
316538,
},
["Evocazione: Thiernax"] = {
316539,
319103,
319172,
},
["Maintain Summons: Thiernax (Guardian) [DNT]"] = {
316540,
319105,
319173,
},
["Follia: Sdoppiamento della Personalità"] = {
316557,
},
["Esplosione di Carne"] = {
316558,
1257908,
1257912,
},
["Cosmetic Noxious Meat Pile"] = {
316570,
},
["Cosmetic Entropic Meat Pile"] = {
316576,
},
["Feromoni di Zannambrata"] = {
316579,
316586,
316592,
},
["Lancio Maceria"] = {
316580,
322734,
323058,
369831,
},
["Passo Velato"] = {
316596,
316654,
347285,
365766,
365879,
},
["[DNT] Kill Credit - Rescue Stewards"] = {
316597,
},
["Shazam!"] = {
316601,
316602,
316613,
},
["Cancel Maintain Summons: Thiernax (Guardian) [DNT]"] = {
316604,
319106,
319174,
},
["Fortezza"] = {
316605,
},
["Detonazione Nociva"] = {
316607,
316608,
1270859,
1284452,
},
["Spezzateschi"] = {
316609,
},
["Lingua: Vulpera"] = {
316614,
},
["Divoramento Vitalità"] = {
316615,
316617,
318294,
365400,
365401,
365420,
},
["Conversione Runica Migliorata"] = {
316616,
},
["Tossina Rabbiosa"] = {
316618,
316633,
316636,
},
["Detonazione Psichica"] = {
316623,
316626,
322802,
341367,
358468,
},
["Rimozione Dissoluzione"] = {
316624,
},
["Pianta Sferzante Lamentosa"] = {
316627,
},
["Minizanna"] = {
316628,
},
["Esperimento 13"] = {
316629,
},
["Trapanamente Risvegliato"] = {
316637,
},
["[DNT] Ping Stewards"] = {
316638,
},
["[DNT] Benchflip"] = {
316639,
},
["[DNT] Tableflip"] = {
316640,
},
["[DNT] Throw Fencepost"] = {
316641,
},
["Direzione di Thiernax"] = {
316649,
316650,
},
["Rinascita!"] = {
316653,
},
["Evocazione: Sally"] = {
316655,
317240,
321781,
},
["Sally è Vicina"] = {
316656,
317239,
},
["Cancel Revive Override Button Aura [DNT]"] = {
316659,
},
["Distruzione d'Ossidiana"] = {
316661,
317420,
},
["Sciame Oscuro"] = {
316663,
316674,
455357,
1298798,
},
["[DNT] Redridge Farmer Vehicle"] = {
316665,
},
["Entropia del Vuoto"] = {
316666,
316675,
318017,
318025,
318026,
318088,
},
["Cambiato"] = {
316668,
316729,
},
["Essenza del Vuoto Instabile"] = {
316672,
1215067,
1215076,
1215087,
1215093,
1215099,
1215101,
1215121,
1215157,
1243586,
1243588,
1243602,
1243605,
1243613,
1243615,
1243616,
1250675,
},
["ReviveCredit [DNT]"] = {
316673,
},
["Parassita Germinante"] = {
316677,
316678,
},
["Cancel Maintain Summons & Override: Eventide Orchard [DNT]"] = {
316685,
},
["Tol'annientamento"] = {
316687,
316692,
},
["Fucilata Fidata"] = {
316689,
},
["Formaggio Irresistibile"] = {
316693,
343087,
},
["Limonata di Millie"] = {
316696,
},
["Pioggia di Libri"] = {
316697,
316700,
},
["Infusione Miceliare"] = {
316701,
},
["Nucleo di Fusione Collassato"] = {
316706,
},
["Follia: Potere Promesso"] = {
316707,
},
["[DNT] Generic - Devourer Mite Beam"] = {
316708,
},
["Nucleo di Fusione Carico"] = {
316709,
},
["Play Scene: Crisis at Splintertree"] = {
316715,
},
["Lampo di Consapevolezza"] = {
316717,
316744,
318299,
},
["Script Effect Play Scene"] = {
316719,
319080,
},
["[DNT] Start Mogu Assault"] = {
316720,
316721,
},
["Segugio Animoso di Ren"] = {
316722,
},
["Xinlao"] = {
316723,
},
["[DNT] Credit - Tolbliteration"] = {
316726,
},
["Distruzione Feticcio Oscuro"] = {
316731,
},
["[INTERNAL, DNT ]Override Display Power (Bastion Anima)"] = {
316735,
},
["R'nfrsc"] = {
316736,
316738,
316739,
316740,
316741,
},
["Ping - Slime Combine"] = {
316742,
},
["Irathion"] = {
316743,
316747,
316748,
370505,
412562,
},
["Lancio Pozione Misteriosa"] = {
316749,
316750,
316757,
316758,
316894,
317480,
},
["Ciste Bruciata"] = {
316751,
},
["Sangue Mischiato"] = {
316752,
},
["Aqir Acido"] = {
316756,
},
["Potere Promesso"] = {
316759,
316762,
316767,
316772,
},
["Arrivo Insanguinato"] = {
316765,
},
["Potere Negato"] = {
316768,
},
["Soppressione Resurrezione"] = {
316769,
},
["Pozzo della Vita"] = {
316773,
316774,
356794,
},
["Phase B End Early"] = {
316775,
316812,
},
["Hidden Cloak Visual, Suppresses Shoulder Sheathing"] = {
316776,
},
["Verità Sussurrate"] = {
316780,
316782,
},
["Prosciugatore d'Animum"] = {
316787,
334848,
334870,
334924,
334925,
334930,
339325,
348285,
348290,
},
["Catene dell'Agonia"] = {
316788,
316789,
},
["Anima Siphon: +40 [DNT]"] = {
316793,
},
["Phase B End Early (Mythic)"] = {
316796,
},
["Ritorno alla Cattedrale"] = {
316797,
},
["Prosciugatore d'Animum Caricato"] = {
316798,
},
["Verità Ineffabile"] = {
316799,
316801,
318303,
318484,
},
["Alpaca Primopelo"] = {
316802,
},
["Sovrabbondanza Runica"] = {
316803,
440097,
},
["Anima Siphon: Check % [DNT]"] = {
316804,
},
["Dummy Vehicle Ping"] = {
316805,
},
["Conferimento di Potere"] = {
316807,
316808,
316888,
},
["Remove a Stack of Bestow Power [DNT]"] = {
316810,
},
["Anima Siphon: +10 [DNT]"] = {
316811,
},
["Impulso Maledetto"] = {
316813,
},
["Appendice Distorta"] = {
316815,
316818,
318481,
318482,
318483,
1227295,
1227296,
1227297,
1227300,
1227301,
1303681,
1303682,
1303683,
1303684,
1303685,
},
["Uovo Infuocato"] = {
316816,
1253424,
},
["Cosmetic Empowerment Channel"] = {
316817,
},
["La Fine si Avvicina"] = {
316823,
1227316,
},
["[DNT] Cancel - Anima Siphon"] = {
316824,
},
["Brina Migliorata"] = {
316838,
},
["Tutorial - Health (DNT)"] = {
316840,
316841,
},
["Risucchio d'Animum di Massa"] = {
316846,
},
["Esca di Fantaplasma Instabile"] = {
316850,
},
["Maintain Summon: Soul 1 [DNT]"] = {
316851,
},
["Protezione di Ossidiana"] = {
316852,
401279,
},
["Chained to Reliquary [DNT]"] = {
316854,
325556,
},
["Rabbia dei Litogeni"] = {
316856,
},
["Ping Creature"] = {
316860,
},
["Miasma di Pietrapolvere"] = {
316861,
316862,
},
["Assalto Putrescente Migliorato"] = {
316867,
},
["Estrazione Filo"] = {
316868,
},
["Scudo d'Animum"] = {
316869,
},
["Voglia di Viaggiare"] = {
316872,
449383,
},
["Evocazione Necromantica"] = {
316874,
},
["Giuramento Fedeltà"] = {
316884,
316907,
},
["Raffica d'Animum"] = {
316886,
316887,
321914,
321915,
321916,
321917,
321922,
322819,
323317,
323318,
323320,
325939,
325940,
325941,
325943,
325948,
329301,
329304,
337717,
337970,
339025,
339027,
339030,
346632,
346748,
},
["[DNT] Channel Amber Omni"] = {
316889,
},
["[DNT] Cancel - Bestow Power"] = {
316891,
},
["Horrific Visions Hard Objective 2"] = {
316895,
},
["Horrific Visions Hard Objective 1"] = {
316897,
},
["Horrific Visions Medium Objective 1"] = {
316899,
},
["Horrific Visions Medium Objective 2"] = {
316900,
},
["Occhi della Foresta"] = {
316904,
316909,
},
["Spia Vicina"] = {
316905,
},
["Globi della Rigenerazione della Sanità Mentale Disponibili"] = {
316910,
},
["Cosmetic - Ritual Component"] = {
316912,
},
["Suono della Chiamata"] = {
316914,
},
["Urto Cibo"] = {
316919,
316921,
316924,
},
["Fluidi Gastrici"] = {
316923,
316925,
317149,
},
["Morso Avvelenato"] = {
316927,
1295535,
},
["Thiernax Depart ping [DNT]"] = {
316928,
},
["Cast guardian ping spell [DNT]"] = {
316931,
},
["Combinamente della Confusione"] = {
316932,
316937,
},
["Berrettino di Grande Inverno"] = {
316934,
},
["Tutorial - LFD (DNT)"] = {
316938,
},
["Anima del Testimone"] = {
316939,
325109,
},
["Apparizione Assassino"] = {
316940,
},
["[DNT] Scene Transition"] = {
316943,
},
["Discesa Draconica"] = {
316944,
},
["Blade Area Denial Visual"] = {
316948,
},
["[DNT] Cancel Redridge Farmer Vehicle"] = {
316953,
},
["Speak to Herne Credit"] = {
316957,
},
["Santificazione Cinerea"] = {
316958,
317221,
317223,
330382,
337050,
367918,
},
["Acido Divorante"] = {
316959,
},
["Occhio Cavato di N'zoth"] = {
316964,
316985,
316988,
316989,
},
["Richiamo delle Lame"] = {
316968,
},
["8.3 Raid - Ny'alotha - Push Loot - Boss 12"] = {
316969,
},
["Portale: Corona di Ghiaccio"] = {
316980,
336360,
336365,
},
["Ping Garrick (DNT)"] = {
316982,
},
["\"Defender of Azeroth\": Speak with Highlord Darion Mograine [DNT]"] = {
316983,
},
["Ping Garrick to ride Boar (DNT)"] = {
316984,
},
["Obelisco del Sole"] = {
316991,
},
["Assalto Lampo"] = {
316995,
429373,
429374,
436463,
469928,
469929,
},
["Possesso Nucleo dell'Animus"] = {
316998,
},
["Ripugnanza Ombrale"] = {
317001,
},
["AFM Aura"] = {
317002,
317732,
},
["Ping Dead"] = {
317005,
},
["Marchio Peccaminoso"] = {
317009,
317075,
317076,
337044,
},
["Ping Vashj"] = {
317011,
},
["Trasporto Barile di Frutta"] = {
317012,
},
["[DNT] Ping Vashj to Eat Animus core"] = {
317015,
},
["Assorbimento Necrotico"] = {
317017,
},
["Freccia Potenziata"] = {
317018,
317971,
352666,
},
["Missile d'Animum"] = {
317024,
317026,
321267,
325547,
326043,
326048,
326056,
326066,
326067,
328093,
328095,
328100,
328101,
328104,
328105,
328106,
328107,
328108,
328109,
328110,
328111,
328236,
328243,
328911,
332826,
},
["Insegnamenti di Xavian"] = {
317031,
},
["Riavvio Evento"] = {
317056,
},
["Reclutamento: Lancieri Ramkahen Veterani"] = {
317057,
},
["Reclutamento: Invocascintille Rajani Veterani"] = {
317059,
},
["Tutore Demoniaco"] = {
317062,
317284,
},
["8.3 Missions - Uldum Accord - Troops Unlocked"] = {
317063,
},
["8.3 Missions - Rajani  - Troops Unlocked"] = {
317064,
},
["Raccolta Pensieri"] = {
317066,
317166,
322684,
456044,
},
["Provviste dei Nomadi"] = {
317067,
},
["Cosmetic Anguish"] = {
317069,
},
["Containment Cell Visuals"] = {
317070,
317095,
317096,
317145,
332458,
340472,
343473,
},
["Ingresso Battaglia per Tirna Glayn"] = {
317071,
},
["Apprendimento Esecuzione"] = {
317072,
},
["Hjalmar the Undying (DNT)"] = {
317074,
317283,
},
["Tutorial - Begin Class Quest (DNT)"] = {
317078,
},
["Teletrasporto Speculare: Maniero Rovocolle"] = {
317079,
},
["[DNT] Ping Vashj to Torture Prisoner"] = {
317080,
},
["Anima Orgogliosa"] = {
317082,
},
["Imperituro"] = {
317083,
358679,
},
["[DNT] Maintain Aura: Summon Prideful Soul"] = {
317084,
},
["Interrogatorio Potenziato"] = {
317086,
},
["Play RTC: End of the Road"] = {
317087,
317089,
317098,
},
["Kill Credit: Corruption Tumor"] = {
317097,
317162,
},
["Apprendimento Veleno Istantaneo"] = {
317100,
},
["Evocazione: Chirorrore"] = {
317101,
},
["Evocazione d'Angoscia"] = {
317102,
317107,
317112,
317113,
317114,
319347,
319348,
},
["Effetti Visivi Cella di Contenimento"] = {
317105,
324119,
},
["Feasting Soul Eater Area Trigger"] = {
317108,
319421,
319422,
},
["Play RTC: [???] Centurions Move Out"] = {
317111,
},
["Inseguitore d'Anime in Allerta"] = {
317115,
},
["Invito"] = {
317116,
},
["Transizione Fase 2"] = {
317123,
317132,
317134,
317144,
317146,
},
["[DNT] Credit - Tutorial Rare Kill"] = {
317124,
},
["Draining Channel [DNT]"] = {
317126,
},
["Umiltà di Chyrus"] = {
317128,
},
["Apparizione Raccoglitore"] = {
317129,
},
["Apprendimento Scudo Divino"] = {
317130,
},
["Sangue Vampirico Migliorato"] = {
317133,
},
["Stanza dei Portali"] = {
317135,
},
["Comando Anima"] = {
317139,
317182,
317183,
},
["Anim Replacement - Mistress Dyrax"] = {
317140,
},
["Paladin Dissolve Out (STM)"] = {
317142,
},
["Devastazione del Crepuscolo"] = {
317147,
317155,
317159,
318276,
318477,
318478,
1225038,
1225039,
1225040,
1225042,
1225043,
1225045,
},
["Grounds -> Temple Base"] = {
317150,
},
["Trasferimento della Vita"] = {
317152,
},
["Base del Tempio -> Terre"] = {
317153,
},
["Annullamento: Preludio del Terrore"] = {
317154,
},
["Trasferimento del Vuoto"] = {
317156,
},
["Rabbia Distruttiva"] = {
317157,
},
["Saggezza di Thenios"] = {
317161,
},
["Massa Reattiva"] = {
317163,
317164,
},
["Espulsione Rigenerativa"] = {
317165,
},
["Necromante Incatenato"] = {
317167,
},
["[DNT] Ping Mephiles"] = {
317168,
},
["Potenziamento Necrotico"] = {
317170,
319392,
355948,
355959,
},
["Testimonianza del Droman Aliothe"] = {
317171,
},
["Trasferimento dell'Incubo"] = {
317174,
},
["Sofficiotto Caldomanto"] = {
317177,
},
["[DNT] Ping Vashj to Start Ritual"] = {
317178,
},
["Purezza di Vesifone"] = {
317180,
},
["Coraggio di Xandria"] = {
317181,
},
["Ping - Ladder Boss Opponents"] = {
317184,
317187,
},
["Testimonianza del Droman Tashmur"] = {
317185,
},
["Blocker: Stay in Combat Phase"] = {
317186,
},
["Spalle Forti"] = {
317192,
},
["Evocazione: Themelios"] = {
317195,
},
["Quest Invisibility 1 (DNT)"] = {
317196,
},
["Assalti Runici"] = {
317198,
},
["Evocazione: Stilios"] = {
317199,
},
["Evocazione: Koryfis"] = {
317201,
},
["Visione dell'Inganno"] = {
317203,
},
["Kit da Barba di Bebri"] = {
317204,
},
["Gutgruk (DNT)"] = {
317207,
},
["Gutgruk the Tough (DNT)"] = {
317208,
},
["Teschio Toccato dal Vuoto"] = {
317210,
317211,
318407,
},
["Mani Toccate dal Vuoto"] = {
317212,
},
["Mietigelo"] = {
317214,
1230301,
1230306,
1233351,
1233609,
1233619,
1233621,
},
["[DNT] Eating"] = {
317215,
362744,
1277477,
},
["Elisir di Stagnofosco"] = {
317216,
},
["Totem Souvenir Toccato dal Vuoto"] = {
317217,
317218,
317925,
317938,
},
["Guinzaglio per Mascotte Tentacolo del Vuoto"] = {
317219,
},
["Necrotic Field (DNT)"] = {
317220,
},
["Occhiali del Vuoto Ultrasensibili"] = {
317222,
},
["[DNT] Ping Vashj and Mephiles to End Ritual"] = {
317235,
},
["Evocazione: Flagellaterrore"] = {
317236,
317248,
},
["Cosmetic - Venthyr Bell"] = {
317246,
},
["Barriera Necrotica"] = {
317254,
331032,
334794,
},
["Stelle Infinite"] = {
317257,
317260,
317262,
317265,
318274,
318487,
318488,
318489,
318490,
1227210,
1227211,
1227212,
1227215,
1227216,
1227217,
1227218,
},
["[DNT] Infesting"] = {
317261,
},
["AFM Stacks"] = {
317263,
},
["Testimonianza di Korayn"] = {
317264,
},
["[DNT] Corruiption Effect Debug"] = {
317267,
317441,
317446,
317447,
317448,
317449,
317451,
317452,
317454,
317455,
317456,
317457,
317461,
317462,
317463,
317469,
317471,
317472,
317476,
317477,
317479,
317482,
},
["AFM Widget Best Cat"] = {
317268,
},
["Ping Stilios"] = {
317269,
317572,
},
["Ping Koryfis"] = {
317270,
317271,
},
["Illusione: Confine del Vuoto"] = {
317273,
},
["Failure Credit (DNT)"] = {
317281,
},
["Ping Themelios"] = {
317282,
317573,
},
["Paesaggio Mentale Collassante"] = {
317292,
},
["[DNT] Ping Body"] = {
317298,
},
["[DNT] Burning"] = {
317299,
317305,
353675,
1306219,
1306237,
},
["Rilascio Corpo"] = {
317302,
317303,
339359,
1279213,
},
["Vigore di Maldraxxus"] = {
317304,
317685,
320050,
325863,
325888,
325889,
334387,
334388,
339446,
341090,
341091,
341170,
356699,
362180,
362181,
},
["[DNT] Kill Credit - Crystal 1"] = {
317306,
},
["[DNT] Despawn Bodies"] = {
317308,
},
["\"Defender of Azeroth\": 01 Death Gate Master [DNT]"] = {
317309,
},
["Canalizzazione Raggio dei Kyrian"] = {
317310,
317746,
321534,
331309,
},
["[DNT] Kill Credit - Crystal 2"] = {
317312,
},
["[DNT] Kill Credit - Crystal 3"] = {
317313,
},
["[DNT] Kill Credit - Crystal 4"] = {
317314,
},
["[DNT] Place Here"] = {
317317,
},
["[DNT] Toss Scroll"] = {
317322,
},
["[DNT] Toss Thing"] = {
317323,
},
["Vassoio di Pergamene"] = {
317325,
},
["[DNT] Checkpoint 1"] = {
317332,
},
["[DNT] Checkpoint 2"] = {
317333,
},
["[DNT] Checkpoint 3"] = {
317334,
},
["Testimonianza di Dama Baccaluna"] = {
317335,
},
["[DNT] Checkpoint 4"] = {
317336,
},
["Cancel All Conversations"] = {
317338,
332208,
347754,
},
["Play IGC: Reborn"] = {
317340,
317342,
},
["Anima Riluttante"] = {
317341,
338646,
},
["Pentito"] = {
317343,
},
["Colpito dalla Paura"] = {
317345,
317347,
},
["Riflessione sugli Errori Passati"] = {
317346,
},
["Evocazione: Lindie"] = {
317351,
322525,
},
["Lindie Portamolle"] = {
317353,
343532,
},
["Disfacimento del Vuoto"] = {
317357,
317363,
451751,
},
["Sfregio Infetto"] = {
317362,
},
["Missili dei Lich"] = {
317365,
317366,
317368,
317369,
317393,
317399,
},
["Sforzo d'Attacco"] = {
317373,
317376,
317592,
},
["Anima Testarda"] = {
317381,
},
["[DNT] Cosmetic Death Spawn State"] = {
317384,
},
["Sbarramento Finestre"] = {
317390,
325380,
325407,
325417,
},
["Seconda Vista"] = {
317394,
},
["Lich Missiles Player Targeting Dummy"] = {
317396,
},
["Protezione (Bolla)"] = {
317400,
317402,
},
["Protezione della Pietra del Peccato dell'Accusatore"] = {
317403,
},
["Martello e Scalpello"] = {
317406,
1219534,
},
["[DNT] Cosmetic Cannibalize Spawn State"] = {
317421,
},
["Chamber of Heart RP Scene Script"] = {
317425,
},
["Apprendimento Resurrezione"] = {
317429,
},
["Trascinamento Mefil"] = {
317431,
320169,
320178,
},
["[DNT] Cancel - Dragging Mephiles"] = {
317437,
},
["Doug Test - Cackle"] = {
317438,
},
["Essenza di Chi-Ji"] = {
317439,
317444,
},
["[DNT] Bat Event Over"] = {
317450,
},
["Melma Gocciolante"] = {
317453,
317466,
},
["Flag Quest - Convo Seen (DNT)"] = {
317481,
},
["[DNT] Trap Placed"] = {
317486,
317600,
317604,
317606,
317607,
317608,
317609,
317611,
317613,
},
["[DNT] Spear of Courage"] = {
317487,
},
["Condanna Mano Secondaria"] = {
317489,
},
["Condannato"] = {
317491,
},
["[DNT] Cosmetic ChannelOmni Spawn State"] = {
317492,
},
["Ritardo Stordimento"] = {
317498,
},
["Vincolo della Corruzione"] = {
317503,
},
["Trasporto Macerie"] = {
317508,
320799,
},
["Raggio della Presa in Giro"] = {
317510,
},
["Missile dei Gorm"] = {
317514,
317525,
},
["Fine Evocazione"] = {
317524,
},
["Equipaggiamento Sega"] = {
317526,
},
["Assistenza a Marileth"] = {
317534,
},
["Ping Marileth"] = {
317540,
},
["Lancio Pozione"] = {
317541,
333213,
398419,
1227502,
},
["[DNT] Ping NPC"] = {
317542,
1217722,
},
["Zampa d'Acaro Scavatore"] = {
317544,
},
["Lanciafiamme dei Nomadi"] = {
317550,
},
["Voidwalker Missile Left (DNT)"] = {
317556,
},
["Affondo Fluente"] = {
317559,
317561,
},
["[DNT] Arcane Bolt"] = {
317562,
},
["Urto del Vuoto"] = {
317563,
317587,
429728,
448910,
456243,
1264576,
1264581,
1264583,
1271976,
1272295,
1280326,
},
["Voidwalker Missile Right (DNT)"] = {
317564,
},
["Dispersione del Vuoto"] = {
317565,
317612,
423196,
423197,
423221,
423230,
1276884,
},
["Trasporto Globo dell'Esercizio"] = {
317568,
},
["Anima Terrorizzata"] = {
317569,
317577,
},
["Trasporto Casse Numerose"] = {
317570,
},
["Cosmetic - Slime Lab"] = {
317574,
},
["Rimozione Spalle Forti"] = {
317575,
},
["Terrified Soul Area Trigger"] = {
317576,
319423,
319424,
},
["Copertura Oculare della Sala del Cuore"] = {
317578,
},
["[DNT] Mage Armor"] = {
317580,
},
["Contraccolpo Tormentante"] = {
317589,
342375,
},
["Killing Blow 1H"] = {
317590,
},
["Dueling Warlord Cosmetic Fighting"] = {
317593,
},
["[DNT] Spinning"] = {
317594,
317603,
},
["Distruzione Ricettacolo d'Ambra"] = {
317596,
},
["[DNT] Trap Triggered"] = {
317599,
1327938,
},
["Soddisfazione di Sangue"] = {
317610,
317614,
},
["Corpi in Fiamme"] = {
317615,
},
["Intrappolamento Gravitazionale"] = {
317618,
317640,
},
["[DNT] Scourge Attack"] = {
317619,
317629,
},
["Generale Kaal Sconfitto"] = {
317620,
},
["Veleno Toccato dalla Fauce"] = {
317622,
317623,
317624,
317626,
317655,
317657,
},
["Vuoto Infinito"] = {
317627,
317630,
317631,
317634,
317699,
},
["Cosmetic - Ardenweald Kate tests Stuff Spell [DNT]"] = {
317632,
},
["[DNT] Ping Egg"] = {
317633,
},
["[DNT] Cancel Scourge Attack"] = {
317636,
},
["Potere Trascendente"] = {
317639,
},
["Purificazione Titanica"] = {
317647,
},
["[DNT] Cocoon"] = {
317651,
317690,
},
["Ping Summoning Controller"] = {
317654,
},
["Veleno Insidioso"] = {
317661,
323636,
357532,
1302568,
1302621,
1302624,
1302625,
1302662,
1303478,
},
["Rabbia del Corruttore"] = {
317669,
},
["Shackled Soul Area Trigger"] = {
317674,
319425,
319426,
},
["[DNT] Throw Bottle Vehicle"] = {
317677,
},
["Nube d'Animum"] = {
317678,
},
["Catapulta di Arden"] = {
317679,
},
["Missili della Campana"] = {
317680,
317681,
},
["Trappola Pronta"] = {
317683,
},
["[DNT] Hold Bottle"] = {
317684,
},
["[DNT] Explode"] = {
317686,
433552,
436715,
1295169,
},
["Inizio Assalto"] = {
317687,
},
["[DNT] Cancel - Carriage Ride"] = {
317688,
},
["Catene Necrotiche"] = {
317691,
317709,
317712,
317737,
317738,
321270,
335687,
},
["Apprendimento Abilità/Competenza"] = {
317692,
},
["Evocazione: Anima Vendicativa"] = {
317694,
},
["Injured FX"] = {
317696,
},
["Apprendimento Evocazione: Ombra del Vuoto"] = {
317697,
},
["Bonespike Visual"] = {
317698,
},
["Evocazione: Tormir"] = {
317701,
},
["[DNT] Throw Javelin"] = {
317702,
317739,
},
["Apprendimento Lupo Spettrale"] = {
317704,
},
["Viticci Vincolanti"] = {
317705,
},
["Missili Curativi dei Kyrian"] = {
317714,
317715,
},
["Injured Flying FX"] = {
317717,
},
["Vista Velata"] = {
317719,
},
["Applicazione Fasica"] = {
317722,
317725,
},
["Potere Incontrollato"] = {
317727,
},
["Liberazione Silfi"] = {
317734,
332884,
},
["Cure di Plasmasogni"] = {
317735,
},
["Fiorriposo"] = {
317741,
},
["Croccosuccoso Maturo"] = {
317742,
},
["Estrazione Viticci"] = {
317758,
},
["Corruption Death (DNT)"] = {
317762,
},
["Reputazione Ottenuta"] = {
317766,
},
["Balzo del Giavellotto"] = {
317770,
317771,
317815,
317820,
},
["Paragon Spawn"] = {
317772,
},
["[DNT] Anima State Chest"] = {
317777,
317914,
},
["Eruzione Stigia"] = {
317779,
317781,
1295025,
1295078,
1295261,
1295563,
},
["Ping Warbeast"] = {
317784,
},
["Bisacce di Pelle di Alpaca"] = {
317795,
},
["Foro d'Anima Periodico"] = {
317803,
},
["Cosmetic - Bastion Hostile Memory State"] = {
317804,
},
["Piuma Magica (Silenzio)"] = {
317809,
},
["Soul Hole Area Trigger"] = {
317810,
319427,
319428,
},
["Viticci dei Rovofalce"] = {
317811,
},
["Rimozione Viticci Rovofalce"] = {
317812,
317813,
},
["Attivazione Fossato"] = {
317814,
},
["Estrazione Storie"] = {
317817,
},
["Abom Explosion Credit"] = {
317822,
},
["Abom Explosion Scene"] = {
317823,
},
["[DNT] Visions Food Buff"] = {
317828,
},
["[DNT] Credit - Elite Objective Complete"] = {
317831,
317832,
317833,
},
["Kill Credit: Elite Objective"] = {
317834,
},
["Istruzioni di Niya"] = {
317837,
},
["Stocco nel Lupo"] = {
317842,
},
["Lama Radiante"] = {
317853,
317857,
317862,
317863,
},
["Potenziamento Draconico"] = {
317859,
317860,
393438,
},
["Sangue Rubato"] = {
317861,
},
["Warm Up Maldraxxus Finale Scenario"] = {
317867,
},
["Sguardo Stupefacente"] = {
317873,
317874,
318975,
318976,
318977,
},
["Spirito Energizzato"] = {
317878,
319444,
351078,
},
["Tutorial - Mounts (DNT)"] = {
317879,
},
["Fuliggine Intralciante"] = {
317880,
317882,
317883,
317884,
},
["Tutorial - Specs (DNT)"] = {
317881,
},
["Benedizione del Vuoto"] = {
317885,
},
["Jump To Dest, Set Anchor"] = {
317886,
},
["[DNT] Credit - War Wagon"] = {
317887,
},
["[DNT] Credit - War Wagon Objective Complete"] = {
317888,
},
["[DNT] Ping Vashj to Run Off to Ritual Site"] = {
317889,
},
["Suono Flauto"] = {
317891,
},
["Scheggia di Sanità Mentale"] = {
317896,
},
["Pugnale di Scheggia di Pietra"] = {
317899,
},
["Consumo Fiala Misteriosa"] = {
317910,
},
["Scarica Emorragica"] = {
317915,
},
["Laccio Tagliente"] = {
317916,
},
["Fase Estrazione del Ricordo"] = {
317917,
},
["Posizionamento Ragno"] = {
317919,
317922,
317924,
},
["Aura della Concentrazione"] = {
317920,
344220,
},
["Scatto Stigio"] = {
317923,
},
["[DNT] Enrage Ready"] = {
317930,
},
["Dottrina degli Indegni"] = {
317936,
331213,
},
["[DNT] Activate Stalkers"] = {
317937,
},
["[DNT] Generic - Kyrian Cast Omni"] = {
317945,
},
["[DNT] Deactivate Stalkers"] = {
317946,
},
["Colla di Gorm"] = {
317948,
317950,
317952,
317954,
317955,
317960,
},
["[DNT] Ping Vashj to Fight Mor'Bitan"] = {
317949,
},
["Interact (Send Event) [DNT]"] = {
317953,
319580,
319928,
351855,
359771,
362591,
362989,
397361,
},
["Lanciaincantesimo"] = {
317957,
},
["Passo Traslato"] = {
317958,
322292,
327811,
329013,
329749,
329750,
337780,
338837,
339913,
342005,
357199,
},
["Tempesta di Progenie della Polvere"] = {
317962,
317972,
1283123,
},
["Fardello della Conoscenza"] = {
317963,
},
["[DNT] Ping Vashj to Shoot Mor'Bitan"] = {
317964,
},
["[DNT] Spear Visual"] = {
317977,
387029,
},
["Codice del Districamento"] = {
317978,
},
["Assalto Schiacciante"] = {
317985,
335531,
336447,
},
["Cosmetic - Bastion Friendly Memory State"] = {
317987,
},
["Not USed"] = {
317988,
},
["In Fase Normale"] = {
317992,
},
["Tutorial - Holy Power (DNT)"] = {
317993,
317994,
},
["Guardiano Inerte"] = {
317995,
},
["Evocazione: Fecolino"] = {
317996,
},
["Evocazione: Kevin"] = {
317997,
350680,
350681,
},
["Sguardo Dimensionale"] = {
317999,
},
["Quest Launch [DNT]"] = {
318004,
416710,
},
["Sfida del Signore della Guerra"] = {
318006,
},
["Assalto in Duello"] = {
318007,
318012,
318023,
},
["Ingresso nella fascia di totalità"] = {
318008,
},
["Anima Disintegrata"] = {
318010,
318011,
},
["Duel Soak Visual Area Trigger"] = {
318018,
},
["Duel Soak Visuals"] = {
318019,
318020,
},
["Lancia Necrotica"] = {
318022,
},
["Raccolta Ovetto"] = {
318027,
318033,
318042,
318047,
318048,
318050,
318054,
},
["Raccolta Uovo"] = {
318029,
},
["Ossessione del Duello"] = {
318030,
},
["[DNT] Summon Stingers"] = {
318034,
318035,
},
["Evocazione: Incantatore"] = {
318036,
},
["Copertura del Duello"] = {
318037,
},
["[DNT] Warning Bell"] = {
318041,
318043,
},
["Scorte d'Animum"] = {
318046,
321927,
},
["Falena Brillante Setosa"] = {
318051,
},
["Alalacera dell'Araldo della Morte"] = {
318052,
},
["Summon: Quest Crypt 1 [DNT]"] = {
318053,
},
["Vigore delle Lame"] = {
318055,
318057,
},
["Summon: Quest Crypt 2 [DNT]"] = {
318056,
},
["Risolutezza Modesta"] = {
318058,
},
["[DNT] Aqir Egg"] = {
318061,
},
["Animum"] = {
318062,
318070,
318085,
345126,
347718,
347719,
347748,
},
["Anima-Filled [DNT]"] = {
318064,
},
["Trasporto Cuore"] = {
318066,
},
["Summon: Quest Crypt 3 [DNT]"] = {
318067,
},
["Summon: Quest Crypt 4 [DNT]"] = {
318072,
},
["Ascia Empia"] = {
318080,
318081,
},
["Cuore di Emeni"] = {
318082,
},
["Stone Fiend on Arm [DNT]"] = {
318083,
},
["Lancio Cuore"] = {
318084,
},
["Maintain Summon Temel [DNT]"] = {
318089,
},
["Evocazione: Varco"] = {
318091,
},
["Attraversamento Dimensioni"] = {
318092,
318093,
319314,
319341,
},
["Attivazione Varco"] = {
318094,
318095,
318096,
318097,
318098,
472482,
472486,
},
["[DNT] Gyrocopter Rope"] = {
318099,
},
["[DNT] Carry Incubator"] = {
318100,
},
["[DNT] Marked"] = {
318101,
},
["Summon Temel: QUEST [DNT]"] = {
318103,
},
["Ping - Marileth"] = {
318104,
},
["Vespro dello Stormo del Velo"] = {
318105,
318107,
},
["[DNT] Summon Parts"] = {
318106,
},
["Dono del Principe Nero"] = {
318108,
},
["Anello della Necromanzia"] = {
318119,
},
["Scivolata d'Ombra"] = {
318121,
318126,
},
["Consumato dal Vuoto"] = {
318123,
318129,
1236610,
},
["[DNT] Dark Sermon 04"] = {
318130,
},
["[DNT] Dark Sermon 05"] = {
318131,
},
["[DNT] Dark Sermon 06"] = {
318132,
},
["Benedizione del Dannato"] = {
318133,
},
["Ping Mograine"] = {
318136,
368016,
},
["[DNT] Advance Stage"] = {
318138,
},
["[DNT] Credit - Egg Hatched"] = {
318139,
},
["Shadow Ground Visual"] = {
318140,
},
["Cosmetic Unstable Afterimage"] = {
318142,
},
["Immagine Residua Instabile"] = {
318143,
},
["Cosmetic - Moonbeam State"] = {
318144,
},
["Zanna di Chirorrore Cava"] = {
318145,
},
["Cosmetic - Frozen Memory State"] = {
318150,
},
["Aura del Corno"] = {
318153,
},
["[DNT] Credit - Yu'gaz Picked"] = {
318155,
},
["Rilascio Ricordo"] = {
318156,
318167,
318175,
318176,
318177,
318353,
},
["[DNT] Credit - Bitey Picked"] = {
318157,
},
["[DNT] Credit - Reginald Picked"] = {
318160,
},
["[DNT] Credit - Spike Picked"] = {
318161,
},
["Dissolutore d'Insetti"] = {
318164,
318172,
319189,
331009,
331015,
},
["Bone Wing Visual"] = {
318166,
},
["[DNT] Place Meat"] = {
318168,
},
["[DNT] Ping - Beast Meat"] = {
318169,
},
["[DNT] Credit - Chunk of Meat"] = {
318170,
},
["[DNT] Ping - Bug Meat"] = {
318171,
},
["[DNT] Credit - Bug Meat"] = {
318173,
},
["[DNT] Credit - Void Meat"] = {
318180,
},
["[DNT] Ping - Void Meat"] = {
318182,
},
["Cosmetic - Night Warrior State"] = {
318183,
},
["Cacciatore Cornuto"] = {
318186,
321057,
},
["Guerriera della Notte"] = {
318188,
},
["[DNT] Hop"] = {
318191,
},
["Orizzonte degli Eventi"] = {
318196,
319261,
362206,
363735,
411164,
425422,
425423,
425433,
425436,
1233968,
1234898,
1234899,
1234900,
1234901,
1235291,
1252819,
1257711,
1257713,
1257916,
1257921,
1257922,
1257923,
1260359,
},
["Peso dell'Infinito"] = {
318197,
},
["[DNT] Necro Orb"] = {
318199,
},
["[DNT] Ping - Void Meat (Daily)"] = {
318200,
},
["Scarica Sacra"] = {
318201,
318205,
318206,
318208,
1246213,
},
["[DNT] Ping - Amathet Toys"] = {
318203,
},
["[DNT] Ping - Sandstone Hatchling"] = {
318209,
},
["Vitalità Crescente"] = {
318211,
318212,
318270,
318495,
318499,
},
["Mente Concentrata"] = {
318214,
318216,
318269,
318494,
318498,
},
["Missile di Frammenti d'Anima"] = {
318215,
},
["Protezione di Sally"] = {
318217,
},
["Impeto Letale"] = {
318218,
318219,
318268,
318493,
318497,
1250271,
1250272,
},
["Impulso di Corsa"] = {
318220,
318227,
318266,
318492,
318496,
},
["[DNT] Ping - Mogu Anima"] = {
318228,
},
["Fune di Selvarden"] = {
318235,
318261,
},
["Evocazione: Elementale della Cenere"] = {
318236,
319419,
},
["Vigore del Signore della Guerra"] = {
318238,
},
["Death (DNT)"] = {
318240,
},
["Evocazione: Alavelata"] = {
318241,
},
["[DNT] Ping - Royal Jelly"] = {
318244,
},
["[DNT] Credit - Royal Jelly"] = {
318249,
},
["Guardiano dei Danni Instabile"] = {
318253,
},
["Dardo Cinereo"] = {
318255,
347153,
384194,
384197,
1305860,
},
["Sovraccarico d'Animum"] = {
318259,
324307,
324317,
325599,
325600,
338291,
338293,
},
["Begin Conversation"] = {
318288,
318290,
318291,
318292,
},
["Benedizione dell'Arconte"] = {
318295,
335435,
345499,
},
["Scansionatore di Calore"] = {
318298,
},
["Cucciolo di Barbigliombra"] = {
318300,
318320,
318321,
318328,
318330,
318333,
},
["Flusso di Poltiglia"] = {
318301,
},
["Veleno di Poltiglia"] = {
318306,
},
["Raffica di Poltiglia"] = {
318309,
318311,
318315,
},
["[DNT] Change Name - Bitey"] = {
318310,
},
["[DNT] Play RTC: Kleia's Ascension"] = {
318313,
},
["Zelek in Allerta"] = {
318314,
},
["Awaken (DNT)"] = {
318318,
},
["Prosciugamento d'Essenza"] = {
318319,
318345,
356320,
},
["[DNT] Minus Kill"] = {
318322,
},
["[DNT] Normal  Kill"] = {
318323,
},
["[DNT] Elite Kill"] = {
318324,
},
["[DNT] Rare Kill"] = {
318325,
},
["[DNT] Rare Elite Kill"] = {
318326,
},
["Listen to Moonberry Credit [DNT]"] = {
318331,
},
["[DNT] Credit - Training Complete"] = {
318332,
},
["[DNT] Level Up"] = {
318338,
},
["Avatar delle Terretetre"] = {
318339,
318342,
318344,
},
["[DNT] Generic - Kyrian Ready Omni"] = {
318343,
},
["Sunset (DNT)"] = {
318347,
},
["[DNT] Kill"] = {
318348,
},
["Frantumazione dell'Anima"] = {
318349,
1302028,
},
["Flusso delle Anime"] = {
318350,
318366,
},
["Visuals"] = {
318354,
327438,
338943,
1250483,
},
["Rimozione Guerriera della Notte"] = {
318355,
},
["[DNT] Change Name - Yu'gaz"] = {
318356,
},
["[DNT] Change Name - Reginald"] = {
318357,
},
["[DNT] Change Name - Spike"] = {
318358,
},
["Sfogo d'Animum"] = {
318362,
319923,
323010,
337490,
},
["[DNT] Hatchling Dance"] = {
318372,
},
["Well Gorged Achievement Tracker"] = {
318373,
},
["Missile: Summon Manifestation (Flavor) [DNT]"] = {
318374,
},
["Periodic: Cast Missile (Flavor) [DNT]"] = {
318375,
},
["Summon Manifestation (Flavor) [DNT]"] = {
318376,
},
["Selezione Bersaglio Dardo d'Ambra"] = {
318377,
},
["Risolutezza Determinata"] = {
318378,
},
["Consiglio Esperto di Emeni"] = {
318379,
},
["Effetto Margine della Sala del Cuore"] = {
318380,
},
["Carica Assorbente"] = {
318382,
318383,
318395,
},
["Consiglio Esperto di Marileth"] = {
318390,
},
["Lezzo Infetto del Grande Verme"] = {
318391,
318619,
},
["Respiro dell'Aldilà"] = {
318394,
},
["Sangue Ricostituito"] = {
318396,
},
["[DNT] Flag Daily Tracker"] = {
318398,
},
["Play Scene - Cosmetic Flavor"] = {
318399,
},
["Consiglio Esperto di Are'lon"] = {
318400,
},
["Cosmetic - Stoneskin - Gargoyle"] = {
318401,
},
["Burrasca Cinerea"] = {
318402,
},
["Spinta Carriola"] = {
318403,
337498,
344651,
348014,
352558,
1255304,
},
["Colpo Pestacarne"] = {
318406,
},
["Sussurri Discordanti"] = {
318409,
318491,
},
["Pozione Verde"] = {
318425,
409636,
},
["Brodo"] = {
318426,
318987,
},
["Reclutamento: Truppa di Veterani da Mischia"] = {
318427,
},
["Reclutamento: Truppa di Veterani da Distanza"] = {
318428,
},
["Reclutamento: Truppa di Veterani in Sella"] = {
318429,
},
["Reclutamento: Truppa di Veterani Figli dell'Acqua"] = {
318430,
},
["Circondato dallo Sciame"] = {
318452,
457742,
},
["Ammasso di Uova di Aqir"] = {
318453,
},
["Potere Purificante"] = {
318465,
},
["[DNT] Corruption Effect Debug"] = {
318500,
318501,
318502,
318503,
318504,
318505,
318506,
318507,
318508,
318509,
318510,
318511,
318512,
318513,
318514,
318515,
318516,
318517,
318518,
318519,
318520,
318521,
318522,
318523,
318524,
318526,
318527,
318528,
318529,
318530,
318531,
},
["[DNT] Gateway to Beyond"] = {
318533,
318536,
},
["Varco dell'Aldilà"] = {
318534,
},
["[DNT] Portal Cast Enabled"] = {
318535,
},
["Affamato di Vuoto"] = {
318537,
},
["[DNT] Jump Out"] = {
318545,
},
["Spettacolo Privato"] = {
318546,
318593,
},
["Abbandono Incubatore"] = {
318549,
},
["Mutazione dei Vil'thik"] = {
318550,
},
["Lancia dell'Animum"] = {
318563,
318577,
318578,
318599,
318703,
318885,
318903,
318914,
319345,
332918,
332980,
332988,
},
["Occhi Onniscienti"] = {
318571,
},
["Caccia alla Volpe"] = {
318582,
},
["Piano"] = {
318591,
},
["Proclamazione Vile"] = {
318623,
318656,
318673,
318705,
326417,
326418,
},
["Piano 6"] = {
318624,
},
["Piano 11"] = {
318627,
},
["Piano 16"] = {
318628,
},
["Evocazione: Paranomos"] = {
318633,
},
["Servitori!"] = {
318634,
318936,
348772,
},
["Evocazione: Terrasnaz"] = {
318637,
},
["Evocazione: Lo Stupido"] = {
318639,
},
["Piano 1"] = {
318648,
352894,
},
["Viscere Corrotte"] = {
318657,
318678,
318688,
318708,
318714,
},
["Tipo Scivoloso"] = {
318679,
},
["Scorrazzamento"] = {
318680,
},
["Inciampato"] = {
318685,
},
["Cattura di Renny"] = {
318692,
318693,
},
["[DNT] Curling"] = {
318695,
},
["[DNT] Immune To Bolster"] = {
318696,
},
["Odio Vorace"] = {
318706,
318795,
318811,
318816,
318837,
318845,
319057,
319115,
319476,
},
["Segnale per Paranomos"] = {
318709,
318719,
},
["Potenziamento dell'Animum"] = {
318718,
},
["Cattura Quella Volpe!"] = {
318722,
318726,
318733,
318802,
318803,
318882,
318883,
},
["Segnale Terrasnaz"] = {
318731,
318732,
318749,
318750,
},
["Timer della Fuga"] = {
318735,
},
["Rimozione Caccia alla Volpe"] = {
318752,
},
["Inseguimento Topo"] = {
318753,
},
["Segnale Lo Stupido"] = {
318756,
318757,
},
["Apparizione Psicofago"] = {
318766,
318767,
},
["Sinapsi Potenziate"] = {
318769,
},
["Anomalia Psicofagica"] = {
318770,
318969,
},
["Ghostly Cosmetic (Hover, Allow While Dead)"] = {
318781,
},
["Evocazione: Mago"] = {
318782,
318783,
},
["Fuoco Fatuo dell'Animum"] = {
318792,
},
["Cancel All Maintain Summons/Despawn Personal Phase [DNT]"] = {
318794,
},
["Taglio di Lama"] = {
318796,
},
["Rianimazione Spettri"] = {
318798,
330788,
},
["Catch Renny: Ardenweald Credit"] = {
318805,
},
["Catch Renny: Bastion Credit"] = {
318806,
},
["Lama Tagliente"] = {
318807,
324230,
324232,
},
["Portale: Paradiso"] = {
318820,
},
["Morte Stritolante"] = {
318825,
318830,
},
["Conca Fatua"] = {
318826,
},
["Assalti Eruttivi"] = {
318835,
318841,
318857,
},
["Dardo del Peccato"] = {
318844,
319447,
341133,
344946,
},
["Cosmetic Summon In Gargoyle Male"] = {
318858,
324237,
344872,
},
["Scudo Famelico"] = {
318860,
},
["Mosche Persistenti"] = {
318862,
},
["Lezzo Infetto dall'Aldilà"] = {
318872,
},
["Catch Renny: Maldraxxus Credit"] = {
318874,
},
["Renny"] = {
318876,
},
["Renny Hidden Passive"] = {
318886,
},
["Traslazione Renny"] = {
318887,
},
["Interessante"] = {
318902,
318904,
},
["Suono della Lama"] = {
318911,
318979,
318992,
},
["Spirito Ghermitore"] = {
318920,
318924,
318925,
},
["Grasping Spirit Teleport Self"] = {
318928,
},
["Folletti Volpini"] = {
318939,
},
["Lama del Peccato"] = {
318946,
319009,
},
["Regno Successivo!"] = {
318953,
},
["Selezione Abilità"] = {
318954,
},
["Maniero dei Servitori"] = {
318959,
},
["Pugno di Krengaath"] = {
318988,
318996,
318997,
319077,
319087,
319088,
319092,
319093,
319094,
319095,
319096,
},
["Fist of Krengaath Dummy Aura"] = {
318989,
},
["Armatura della Stretta Mortale"] = {
318998,
},
["Voce del Carceriere"] = {
319000,
},
["Detonazione Fremente"] = {
319001,
},
["Picchiata Famelica"] = {
319002,
319014,
},
["Liberazione dei Segugi!"] = {
319003,
319007,
},
["Frenesia Disperata"] = {
319011,
},
["Passo Nebbioso"] = {
319012,
337887,
},
["[DNT] Burrow"] = {
319018,
319024,
319025,
},
["Muta Rigenerativa"] = {
319021,
319022,
347539,
},
["Raffica Oscurata"] = {
319026,
365895,
},
["Richiamo Psicofagi"] = {
319028,
},
["Stilettata Migliorata"] = {
319032,
},
["Pugno all'Albero"] = {
319034,
},
["Creazione Pergamena della Putrefazione d'Anima Sigillata"] = {
319035,
},
["[DNT] Mustered Wagon"] = {
319036,
},
["[DNT] Mustering"] = {
319037,
},
["Pesi di Elezio"] = {
319041,
347968,
},
["Lettura Pietra del Peccato dell'Inquisitrice Stelia"] = {
319043,
},
["Gorgoa"] = {
319044,
326951,
},
["Lettura Pietra del Peccato dell'Inquisitore Vilhelm"] = {
319049,
},
["Teletrasporto: Inizio Scenario"] = {
319055,
},
["Velo di Elezio"] = {
319056,
356954,
},
["Piano 21"] = {
319060,
},
["Piano 26"] = {
319061,
},
["[DNT] Credit Check"] = {
319062,
319072,
},
["Veleno Tossico Migliorato"] = {
319066,
},
["[DNT] Willowblossom Gossip Convo 1"] = {
319067,
},
["[DNT] Willowblossom Gossip Convo 2"] = {
319068,
},
["[DNT] Willowblossom Gossip Convo 3"] = {
319069,
},
["Porcheria Corrosiva"] = {
319070,
328531,
338889,
340210,
340211,
340219,
1215412,
1215413,
},
["[DNT] Willowblossom Combat Convo 1"] = {
319073,
},
["[DNT] Willowblossom Combat Convo 2"] = {
319074,
},
["[DNT] Create Tonal Mallet"] = {
319075,
},
["Play Scene: Easy Money"] = {
319081,
},
["Ribelle Alacupa"] = {
319083,
321933,
321941,
328220,
},
["Diversivo Nebbioso"] = {
319085,
319086,
319089,
},
["Pedestal Used (DNT)"] = {
319102,
},
["Lightspawn Freed (DNT)"] = {
319108,
},
["Combinazione"] = {
319109,
363809,
420286,
463482,
1242050,
1254539,
1255825,
1255826,
1255827,
1255828,
},
["Speak with Alexstrasza Credit"] = {
319114,
},
["[DNT] Ping - Watcher Doors Closing"] = {
319116,
},
["Cosmetic Stalker Siphon"] = {
319117,
},
["Esecutore Litogeno Dormiente"] = {
319118,
},
["Construction Window: Stoneborn Executor [DNT]"] = {
319119,
},
["Dummy [DNT]"] = {
319121,
321423,
413019,
1284128,
1284181,
1284760,
1284761,
1284762,
1284763,
1284764,
1284765,
1284766,
1284767,
1284768,
1284769,
1284770,
1284771,
1284772,
1284773,
1284774,
1285703,
1302798,
1302799,
},
["Contribute Anima [DNT]"] = {
319122,
},
["Ping Alexstrasza for RP"] = {
319123,
},
["[DNT] Wielding Fearbreaker"] = {
319130,
},
["Rimozione Brodo"] = {
319133,
},
["Light Ritual (DNT)"] = {
319137,
},
["Impatto Silvano"] = {
319138,
319140,
},
["Sfera Purificante"] = {
319139,
319141,
319142,
},
["Override: Inquisitor Stelia [DNT]"] = {
319143,
},
["Mite Holding Soul"] = {
319144,
},
["Teletrasporto: Acaro"] = {
319146,
},
["Fist of Krengaath Unlurk FX"] = {
319148,
},
["Ping Varlassen 1"] = {
319154,
},
["Detonazione d'Animum"] = {
319155,
319156,
325226,
340061,
349999,
353592,
364194,
368731,
},
["Ask for Secret Credit"] = {
319159,
},
["Dono della Luce"] = {
319160,
1253116,
1259228,
1259741,
},
["[DNT] Cancel Convo - Uldir Diagnostic"] = {
319161,
},
["[DNT] Cancel Convo - Network Diagnostics"] = {
319162,
},
["[DNT] Cancel Convo - Uldaman Diagnostics"] = {
319163,
},
["[DNT] Cancel Convo - Ulduar Diagnostics"] = {
319164,
},
["[DNT] Cancel Convo - Chamber Intro"] = {
319165,
},
["Return with Book Credit"] = {
319166,
},
["Rimozione Attivatore Respinta"] = {
319169,
},
["[DNT] Titan Channel"] = {
319170,
},
["Countercurse Channel Done credit"] = {
319176,
},
["Lancio Contromaledizione"] = {
319177,
345021,
345227,
},
["Cosmetic Glow"] = {
319179,
},
["Canalizzazione Portale"] = {
319180,
319183,
1241576,
1268963,
},
["Esecuzione Contromaledizione!"] = {
319181,
},
["[DNT] Generic - Dark Kyrian Drain Beam Channel on Stalkers"] = {
319182,
},
["Ruggito Pietrificante"] = {
319186,
},
["Campo di Boccioli"] = {
319191,
320101,
342761,
342774,
342781,
},
["Raggio Divoratore"] = {
319193,
319436,
},
["Kill Credit: Destroy Statue [DNT]"] = {
319195,
388737,
},
["Kill Credit: Dig Dirt [DNT]"] = {
319196,
},
["Kill Credit: Destroy Planks 2 [DNT]"] = {
319198,
},
["Kill Credit: Destroy Planks 3 [DNT]"] = {
319200,
},
["Kill Credit: Open Shutters [DNT]"] = {
319201,
319396,
},
["Conversazione Fine a Modo Mio"] = {
319202,
},
["Kill Credit: Light Candle 1 [DNT]"] = {
319203,
},
["Kill Credit: Light Candle 2 [DNT]"] = {
319204,
},
["Kill Credit: Light Candle 3 [DNT]"] = {
319205,
},
["Diffusore di Elezio"] = {
319206,
319209,
347969,
347970,
356851,
356852,
},
["Cenere Pietrificante"] = {
319207,
},
["Farfallone"] = {
319210,
320127,
320130,
320209,
320212,
},
["Voce Rassicurante"] = {
319211,
320267,
},
["Crisalide Potenziata"] = {
319213,
320009,
},
["Cura dei Baccelli"] = {
319217,
320221,
320224,
320225,
320226,
348121,
350041,
},
["Tutorial -  Remind Use Item"] = {
319220,
},
["Getto Brillante"] = {
319224,
319400,
},
["Petrifying Shout Followup Missile"] = {
319225,
},
["Zanne Corrotte"] = {
319226,
319228,
},
["Schiacciamento dell'Animum"] = {
319227,
},
["Invocazione Iraconda"] = {
319229,
},
["Patto Empio"] = {
319230,
319232,
319233,
319236,
319238,
319240,
319243,
319245,
319248,
319249,
319255,
},
["[DNT] Scene - Restart Forge"] = {
319242,
319888,
320205,
320206,
},
["Prosciugamento del Perfido"] = {
319250,
319253,
},
["Prosciugamento della Rabbia"] = {
319251,
319490,
},
["Kill Credit: Light Candle 4 [DNT]"] = {
319252,
},
["Raggio Esca"] = {
319254,
},
["Ping Bunny + Update Phase [DNT]"] = {
319256,
},
["Disarmo Contromisura"] = {
319257,
},
["[DNT] Cancel - Webbed"] = {
319263,
},
["[DNT] Magni Exclusion"] = {
319264,
319265,
},
["Evento Respinta Esca"] = {
319267,
},
["Summon Ash Elemental Add Unlurk FX"] = {
319272,
},
["Museruola di Elezio"] = {
319276,
},
["Veterano della Quarta Guerra"] = {
319278,
},
["Alambicco di Elezio"] = {
319279,
},
["Faro di Elezio"] = {
319280,
},
["Fiasco di Elezio"] = {
319281,
},
["Generic Dust Poof Visual - Charge or Leap arrival Visual"] = {
319283,
},
["Lacrima di Elezio"] = {
319285,
},
["Lanterna di Elezio"] = {
319287,
},
["Incensiere di Elezio"] = {
319288,
},
["Assorbimento dell'Animum"] = {
319291,
328766,
328793,
},
["[DNT] Scene - Uldum Intro"] = {
319299,
319302,
319303,
},
["Ping Varlassen 2"] = {
319300,
},
["Controllo Anello di Funghi"] = {
319301,
},
["Evocazione: Macabro"] = {
319306,
},
["Summon Ash Elemental Broadcast Local Push Data"] = {
319307,
},
["Impollinazione Scintillante"] = {
319308,
},
["Kill Credit: End of the Road"] = {
319312,
319313,
},
["Rosa di Mezzanotte"] = {
319315,
},
["Energia dell'Animum"] = {
319316,
},
["[DNT] Credit - Zan-Tien Lore"] = {
319317,
},
["[DNT] Credit - Dokani Lore"] = {
319318,
},
["[DNT] Credit - Baruk Lore"] = {
319319,
},
["[DNT] Credit - Rajani Lore"] = {
319320,
},
["[DNT] Event - Serpent Masters Read"] = {
319321,
319329,
},
["[DNT] Event - Will of Stone Read"] = {
319322,
319331,
},
["[DNT] Event - Power Through Blood Read"] = {
319323,
319330,
},
["[DNT] Event - Origins Read"] = {
319324,
319332,
},
["Apparizione Matriarca"] = {
319333,
319378,
319379,
},
["Rimozione Matriarca"] = {
319337,
},
["[DNT] Blood Casting"] = {
319338,
},
["[DNT] Blood Channel"] = {
319339,
},
["[DNT] Channel Lightning"] = {
319340,
},
["[DNT] Subjugation"] = {
319342,
},
["Tuono Sismico"] = {
319343,
},
["Tributo Infinito"] = {
319346,
321428,
},
["Reincarnazione Migliorata"] = {
319352,
},
["[DNT] Phalynx Transform"] = {
319358,
},
["Kill Credit: Find Fragment [DNT]"] = {
319359,
359612,
},
["Test  AOE Sinstone Golem Spell"] = {
319360,
319362,
},
["Evocazione: Mo'stro"] = {
319361,
},
["Semina Fungo"] = {
319368,
390237,
},
["Scarico Truce"] = {
319375,
},
["[DNT] Mirror Bunny Ping"] = {
319377,
},
["[DNT] Teleport - Back to Palace"] = {
319381,
},
["[DNT] Generic - Dark Kyrian Beam Channel Omni on Stalkers"] = {
319382,
},
["Caos del Terrore"] = {
319383,
319384,
319385,
319404,
},
["Uscita..."] = {
319387,
},
["Formula Essiccante"] = {
319388,
319418,
},
["Ping Tizo"] = {
319389,
},
["Kill Credit: Destroy Planks 1 [DNT]"] = {
319393,
},
["Distruzione del Vuoto"] = {
319401,
319402,
319944,
1215161,
},
["[DNT] Scene - Restart Engine"] = {
319405,
319410,
319413,
},
["Peccato Condensato"] = {
319406,
319409,
},
["Rakheo Area Trigger"] = {
319407,
},
["Festus, Genesi degli Eoni"] = {
319408,
319590,
319901,
320241,
334043,
348164,
},
["Piano 31"] = {
319412,
},
["[DNT] Javelin Throw"] = {
319415,
},
["Striscianti Inquietanti"] = {
319417,
319440,
319443,
329238,
329239,
345414,
346862,
346863,
},
["Bocconcini Guizzanti"] = {
319429,
319536,
},
["[DNT] POI Prereq"] = {
319430,
},
["Copy Appearance"] = {
319431,
319542,
},
["Cosmetic Transform: Revendreth Statues"] = {
319433,
},
["Cosmetic Cancel All Stoneborn Transforms"] = {
319434,
},
["Guscio Senz'anima"] = {
319435,
},
["Invis and Stalker"] = {
319437,
319461,
},
["Evocazione: Sferzarmortis"] = {
319438,
},
["Trap Triggered"] = {
319446,
354273,
},
["[DNT] Ping - Reset Gossip"] = {
319448,
},
["Timer Controllo Spuntone"] = {
319450,
319464,
319468,
319577,
319833,
331555,
331559,
331563,
},
["[DNT] Suppress Gossip"] = {
319453,
},
["Chiamata del Druido Anziano"] = {
319454,
426784,
426790,
},
["Tentacolo Trascinante"] = {
319456,
},
["Esplosione dell'Animum"] = {
319457,
337210,
339450,
346377,
},
["[DNT] Ping - Questline Complete"] = {
319458,
},
["Comment Ping Emeni"] = {
319462,
},
["Impulso di Combattimento di Dionae"] = {
319463,
319467,
319471,
},
["Start Maldraxxus Finale Scenario"] = {
319466,
},
["[DNT] Reset Names"] = {
319472,
},
["[DNT] Ping - Mount Up"] = {
319474,
},
["Clemenza degli Indegni"] = {
319475,
},
["Ping Dredgers [DNT]"] = {
319491,
},
["Uprooting Creature - Uprooting [DNT]"] = {
319492,
},
["Occhio del Carceriere: Grado Attuale 00"] = {
319493,
},
["Occhio del Carceriere: Grado Attuale 01"] = {
319494,
},
["Occhio del Carceriere: Grado Attuale 02"] = {
319495,
},
["Occhio del Carceriere: Grado Attuale 03"] = {
319496,
},
["Uprooting Creature - Cleanup [DNT]"] = {
319498,
},
["Dummy Bat Hanging Anim"] = {
319499,
},
["Cosmetic - Slime Cauldron"] = {
319502,
},
["Occhio del Carceriere: Grado Attuale 04"] = {
319503,
},
["Scuoiatura Attenta"] = {
319508,
319511,
322727,
322776,
322792,
},
["Morte della Matriarca"] = {
319512,
},
["Anomalia Sconosciuta"] = {
319513,
319520,
},
["Prosciugamento dell'Odio"] = {
319514,
319529,
319532,
319533,
},
["[DNT] Reuse Me [MTMM]"] = {
319515,
},
["[DNT] See Mikanikos Hammer"] = {
319516,
},
["Uprooting Creature - Complete [DNT]"] = {
319518,
},
["Abbandono Battaglia"] = {
319523,
},
["Lancio Martello dei Kyrian"] = {
319525,
},
["Evocazione Periodica Attaccanti"] = {
319527,
319530,
336765,
336766,
},
["[DNT] Summon Kyrian"] = {
319528,
321429,
321430,
321431,
325592,
325598,
330787,
331002,
335065,
335066,
339462,
},
["Senz'anima"] = {
319539,
},
["Ombroso (Necromantico)"] = {
319540,
},
["Folata d'Ali"] = {
319541,
319559,
319569,
374797,
},
["Calice Traboccante"] = {
319544,
336839,
357747,
},
["[DNT] Kill Credit: Vesper"] = {
319550,
},
["Costruzione Barricata Rapida"] = {
319556,
},
["Barricato"] = {
319557,
},
["Prosciugamento dello Spirito"] = {
319560,
319562,
319563,
319940,
},
["Martello del Dragatore"] = {
319565,
},
["Harry"] = {
319566,
},
["Override: Inquisitor Vilhelm [DNT]"] = {
319570,
},
["Communing channel done credit"] = {
319578,
},
["Ricerca Preda d'Animum"] = {
319579,
319582,
},
["[DNT] Countdown"] = {
319581,
344064,
416721,
},
["[DNT] Grant Supplies"] = {
319587,
319596,
},
["Eject All Players [DNT]"] = {
319588,
},
["Balzo della Frantumazione della Pietra"] = {
319592,
319941,
319962,
},
["[DNT] Talking Heads 01"] = {
319593,
},
["[DNT] Talking Heads 02"] = {
319594,
327153,
},
["[DNT] Talking Heads 03"] = {
319595,
327157,
},
["Sacrificato a N'zoth"] = {
319601,
},
["Sblocco Scorciatoia"] = {
319605,
319649,
},
["Shortcut - Floor 11"] = {
319607,
},
["[DNT] Fade to White"] = {
319612,
342205,
351497,
},
["[DNT] Fade From White"] = {
319613,
325536,
},
["[DNT] Completion Dummy Ping"] = {
319615,
},
["Energizzazione di Eminenth"] = {
319616,
},
["Preparazione Assalto dell'Animum"] = {
319618,
},
["Trappola della Dislocazione"] = {
319619,
319627,
319634,
319636,
320155,
320183,
320271,
320275,
320834,
334199,
},
["[DNT] Paralytic Toxin"] = {
319621,
},
["Riallineamento Dispositivo di Puntamento di Maldracite"] = {
319622,
},
["Turbinio d'Animum"] = {
319623,
},
["Ultimo Piano"] = {
319624,
},
["Parassita Ectoplasmico"] = {
319626,
319765,
473577,
},
["Hide Death Knights (DNT)"] = {
319630,
},
["Summon Shandris (DNT)"] = {
319631,
319635,
320110,
320111,
320119,
323677,
323678,
},
["Anima Reclamata"] = {
319637,
},
["Instakill AOE"] = {
319638,
},
["[DNT] Anima Ward Ping"] = {
319640,
},
["Teleport to Ledge [DNT]"] = {
319641,
356135,
},
["Door of Shadows Teleport Visuals [DNT]"] = {
319642,
},
["Riflessi Empirei"] = {
319644,
},
["[DNT] Gauntlet Right"] = {
319647,
},
["Patto dell'Alienatore"] = {
319648,
},
["Testata Malvagia"] = {
319650,
},
["Risucchio Affamato"] = {
319654,
319655,
},
["Carry Sinstone Medium 3 [DNT]"] = {
319656,
},
["Impeto d'Essenza"] = {
319657,
320862,
},
["[DNT] Gauntlet Left"] = {
319658,
},
["[DNT] Breastplate"] = {
319659,
},
["[DNT] Neckplate"] = {
319660,
},
["Override Energy Bar Color (Blue)"] = {
319662,
},
["[DNT] Credit - Minus Kill"] = {
319665,
},
["[DNT] Transition to Boss Phase"] = {
319667,
319670,
327424,
},
["[DNT] Transition To Boss Phase"] = {
319668,
},
["Estensione Spettrale"] = {
319669,
},
["Dardo della Potenza Opprimente"] = {
319673,
332357,
},
["AICast: Despawn Personal Phase [DNT]"] = {
319675,
340697,
353003,
},
["Stordito e Caduto"] = {
319680,
},
["Blocker: No Phase Aura"] = {
319681,
},
["8.3 N'Zoth Raid - Obsidian Destroyer - Boss - [INTERNAL] Damage Add - 01 Damage - TJS"] = {
319683,
},
["Essenza Vivente"] = {
319684,
330470,
},
["Frantumazione Squartante"] = {
319685,
},
["Enter Torghast (DNT)"] = {
319692,
},
["[DNT] Fearstalker Slain By Accuser"] = {
319700,
},
["Torrente di Sangue"] = {
319702,
319703,
326389,
1300980,
1300982,
1300985,
1300997,
1303230,
1303235,
1306821,
1308540,
},
["[DNT] Place Crystal"] = {
319704,
},
["[DNT] Red Shadowy Effect"] = {
319705,
},
["[DNT] Sabotage Obelisk"] = {
319708,
},
["Agguato della Schermaglia"] = {
319711,
319714,
},
["Scatto della Forza Inesorabile"] = {
319713,
319715,
319718,
},
["Scarica della Guerriera della Notte"] = {
319716,
320052,
320053,
320059,
320065,
349950,
349952,
349953,
349955,
355272,
355274,
355275,
355281,
},
["Schianto Brutale"] = {
319719,
},
["Salto della Fauce verso Cociro"] = {
319721,
319722,
328867,
328941,
348311,
350000,
350001,
350004,
},
["Proiezione Contaminata"] = {
319723,
},
["[DNT] Generic - Kyrian Impact"] = {
319725,
},
["[DNT] Eridia Conversation"] = {
319726,
},
["Ruggito Empireo"] = {
319727,
},
["Reverse Cast: Drain Anima [DNT]"] = {
319730,
},
["[DNT] HoO Interior"] = {
319731,
},
["Carne di Poltiglia Vivente"] = {
319732,
324366,
324377,
},
["[DNT] Activate Obelisk"] = {
319736,
},
["Evocazione: Domagorm Tizo"] = {
319740,
},
["Luce Riflessa"] = {
319742,
319771,
319772,
321411,
321493,
},
["[DNT] Rendle Work on Gargon"] = {
319747,
319748,
},
["CH03 Personal Phase"] = {
319750,
},
["Maw Jump to Planes of Torment"] = {
319751,
319752,
},
["Maw Jump to Crucible of the Damned"] = {
319754,
},
["Throughput Conduit Entry"] = {
319755,
},
["Balzo dalla Fauce al Crogiolo dei Dannati"] = {
319756,
},
["Survival Conduit Entry"] = {
319757,
},
["Utility Conduit Entry"] = {
319758,
},
["[DNT] Cancel Conversation"] = {
319759,
319768,
338602,
345190,
361131,
361862,
363803,
364056,
364260,
365079,
366481,
366482,
366483,
366485,
366487,
366502,
366568,
366569,
366570,
366572,
366761,
366772,
366783,
368752,
368834,
369228,
369441,
369449,
370116,
371474,
371481,
373697,
373719,
373847,
374078,
374435,
374464,
374843,
383324,
383360,
383966,
392857,
392975,
394360,
394374,
394510,
394511,
396837,
397345,
397944,
399955,
400560,
403055,
403343,
403572,
403581,
404081,
408240,
426100,
435099,
435346,
435530,
435562,
436301,
440690,
440692,
440693,
463400,
464254,
1221546,
1221547,
1221548,
1221669,
1224336,
1224361,
1224687,
1235103,
1236672,
1236673,
1308969,
},
["Controllore Vagabacchetta"] = {
319762,
},
["ForceCast: Conversation 1 [DNT]"] = {
319763,
},
["Conversation 1 [DNT]"] = {
319764,
},
["Occhio del Carceriere: Aggiunta Punti"] = {
319766,
319769,
335346,
335348,
335350,
335352,
335353,
340449,
343018,
345040,
345049,
345603,
347464,
347465,
347466,
347467,
347468,
347469,
347470,
347471,
347472,
347473,
347474,
347475,
347476,
347477,
347478,
347479,
348182,
348183,
348594,
354832,
},
["Start Private Conversation [DNT]"] = {
319767,
},
["Richiamo Poltiglia"] = {
319776,
319777,
324459,
324490,
326247,
326248,
326273,
327062,
327063,
327064,
327067,
327068,
327224,
327228,
327229,
327230,
327232,
327581,
327584,
327585,
327586,
327587,
327597,
327598,
327599,
327600,
327603,
327604,
327605,
327608,
327609,
327612,
327613,
327614,
328663,
333417,
333418,
333419,
335514,
335517,
335524,
335525,
339209,
339210,
339211,
339217,
339218,
339219,
1255703,
1255705,
},
["Consumo Poltiglia"] = {
319780,
},
["[DNT] Sin'dane Ping"] = {
319784,
},
["Night Warrior Charge (DNT)"] = {
319785,
},
["Empowered Visuals Only [DNT]"] = {
319810,
},
["Morso Regale"] = {
319821,
},
["Protezione del Ciambellano Supremo"] = {
319823,
},
["[DNT] Play RTC: Workshop Move Out"] = {
319824,
},
["Aculeo di Metallo"] = {
319834,
319838,
331554,
331558,
331562,
},
["[DNT] Credit - Banner Interact"] = {
319839,
},
["[DNT] Credit - Zara'thik War Banner"] = {
319841,
},
["Ping Breach Controller"] = {
319842,
},
["Terra dei Morti"] = {
319874,
319887,
319897,
319900,
319902,
319909,
321226,
333626,
333627,
},
["Stato della Barriera d'Anima"] = {
319884,
},
["Ping Breach Members"] = {
319885,
},
["Arretramento d'Anima"] = {
319886,
},
["Carne Putrefatta"] = {
319889,
319890,
},
["Prosciugamento d'Anima"] = {
319891,
323790,
323829,
},
["Cristallo d'Animum Spaccato"] = {
319892,
},
["Tainted Anima Crystal Ping"] = {
319893,
},
["Missile del Prosciugatore d'Animum Contaminato"] = {
319896,
},
["Sostituzione Attacco Automatico"] = {
319905,
320578,
320590,
},
["Soffio dell'Animum"] = {
319910,
319917,
},
["Visione del Peccato"] = {
319911,
},
["Orrore Disfacente"] = {
319916,
},
["Abominio Disfacente"] = {
319920,
319921,
320075,
320391,
320392,
320393,
320406,
321959,
},
["Teletrasporto Speculare: Santuario del Folle"] = {
319932,
},
["Trasformazione Cristallo d'Animum Contaminato"] = {
319933,
},
["[DNT] Teleport: Dredhaven"] = {
319934,
},
["Proiezione dell'Animum"] = {
319937,
323728,
},
["Nel Ruolo di Gul'dan"] = {
319945,
},
["Test Jump Up"] = {
319946,
},
["Grashaal Ride [DNT]"] = {
319948,
},
["Teleport to Balcony [DNT]"] = {
319950,
},
["Tempesta di Shuriken Migliorata"] = {
319951,
},
["Void Control <NYI>"] = {
319953,
},
["Reverse Cast Ride Seat 2"] = {
319955,
320318,
364983,
},
["Collasso della Carne"] = {
319956,
},
["[DNT] Diffuse Flower"] = {
319961,
},
["Mirror Teleport: The Shrouded Asylum - 1b"] = {
319963,
},
["Ingresso Scenario"] = {
319964,
341823,
434492,
},
["Distruzione Pietra"] = {
319965,
},
["Frenesia Disfacente"] = {
319966,
363027,
363028,
},
["[DNT] Collect Rune of Adroit Ingenuity"] = {
319967,
},
["[DNT] Ping Plague Deviser to Say Goodbye (First Location)"] = {
319971,
},
["Dispersione Floreale"] = {
319972,
},
["Costruito per la Guerra"] = {
319973,
332841,
332842,
},
["Tenebre Durature"] = {
319978,
321012,
},
["Movimento all'Unisono"] = {
319982,
333104,
},
["Proprietà della Terra Desolata"] = {
319983,
333218,
333221,
333251,
},
["Viscere dell'Anima"] = {
319984,
},
["Annullamento a Distanza"] = {
319985,
},
["Animum Crepitante"] = {
319995,
320006,
},
["Drum Cosmetic"] = {
319999,
},
["Fendente Funesto"] = {
320002,
},
["Contusione Putrida"] = {
320018,
},
["Skeletal Archer Cosmetics"] = {
320024,
},
["[DNT] Cosmetic Boss Channel"] = {
320025,
},
["Rianimato"] = {
320026,
},
["Death's Door (DNT)"] = {
320027,
338598,
},
["Exit Torghast (DNT)"] = {
320030,
},
["Treasure Key Placeholder"] = {
320031,
320032,
},
["Fiamma della Conoscenza"] = {
320033,
},
["Contraccolpo Agonizzante"] = {
320035,
},
["Barriera Necromantica"] = {
320036,
},
["Carogna Infetta"] = {
320040,
},
["Illusione Scintillante"] = {
320041,
320071,
320077,
320078,
320098,
320134,
320773,
320776,
},
["[DNT] Anima Barrier"] = {
320042,
},
["[DNT] Barrier Periodic"] = {
320044,
},
["Incorporazione Animum"] = {
320046,
},
["[DNT] Anima Missile"] = {
320047,
357133,
357134,
},
["Potere della Guerriera della Notte"] = {
320049,
349949,
355270,
355442,
},
["Fuoriuscita Tossica"] = {
320062,
320066,
320068,
329603,
},
["Cura della Guerriera della Notte"] = {
320064,
349951,
355273,
},
["Return [DNT]"] = {
320073,
338859,
339077,
339078,
339082,
339083,
339084,
339085,
339086,
339087,
339088,
339089,
1241968,
},
["Oribos - Portale tra i Piani - Su - Nord"] = {
320074,
},
["Portale: Piani di Oribos"] = {
320076,
},
["Barbiglio Fragile"] = {
320081,
},
["Portal: Oribos Floors - Down"] = {
320082,
},
["Oribos - Portale tra i Piani - Giù - Nord"] = {
320083,
},
["Shandris Joins (DNT)"] = {
320086,
},
["Tyrande Joins (DNT)"] = {
320087,
},
["[DNT] Paragon Shield Channel"] = {
320088,
},
["Teletrasporto: Area A"] = {
320089,
},
["Vortice d'Acciaio"] = {
320091,
320094,
320095,
324082,
},
["Grande Corno del Cervo delle Rune"] = {
320092,
320096,
},
["Sangue e Gloria"] = {
320102,
320112,
320114,
320287,
},
["Guida delle Anime"] = {
320108,
320118,
},
["Raccolta Chiave"] = {
320109,
355288,
355290,
355293,
},
["Forma di Nebbia"] = {
320116,
324599,
329413,
},
["Spostamento Personaggi nell'Arena"] = {
320117,
320315,
320316,
320330,
},
["Poltiglia Iniettata"] = {
320121,
320128,
320129,
332581,
},
["Magia Ovunque"] = {
320122,
},
["Richiamo degli Alleati Nebbiosi"] = {
320123,
320131,
},
["[DNT] Spell Visual - Necro Casting"] = {
320124,
},
["[DNT] Has Spear"] = {
320126,
},
["Rigurgito di Poltiglia"] = {
320135,
320138,
320159,
320161,
320163,
320367,
320368,
320369,
320373,
320375,
333921,
343667,
343668,
343669,
343670,
343671,
458610,
},
["Rooooooovina Diabolica!"] = {
320141,
320142,
},
["Cattura della Lancia"] = {
320146,
},
["Talismano dei Silfidi"] = {
320148,
},
["PvP Mechanic Dueling Ring Area Trigger"] = {
320149,
},
["[DNT] Flavor Area Trigger"] = {
320151,
},
["Nella Fossa del Duello"] = {
320153,
},
["Portale: Oribos"] = {
320160,
329132,
329135,
332557,
344597,
344598,
359102,
359412,
359473,
361238,
},
["Glorificato"] = {
320165,
},
["Portale: Santuario di Selvarden"] = {
320166,
},
["Lancio Sega Rotante"] = {
320168,
326523,
326536,
},
["Summon Garrick - Combat Training (DNT)"] = {
320175,
},
["Occhio del Carceriere - Evocazione: Segugio d'Ombra Malefico"] = {
320176,
},
["Occhio del Carceriere - Evocazione: Sentinella Giurafauce"] = {
320181,
},
["Bagliore Basso"] = {
320185,
320188,
320234,
},
["Occhio del Carceriere - Evocazione: Inseguitore Giurafauce"] = {
320189,
},
["Occhio del Carceriere - Evocazione: Tessianime Giurafauce"] = {
320190,
},
["Occhio del Carceriere - Evocazione: Guardia Giurafauce"] = {
320191,
},
["Occhio del Carceriere - Evocazione: Inquisitore Giurafauce"] = {
320192,
},
["Occhio del Carceriere - Evocazione: Incatenatore Giurafauce"] = {
320193,
},
["[DNT] Cosmetic Kyrian Melee Periodic"] = {
320194,
},
["Occhio del Carceriere - Evocazione: Guardianera Giurafauce"] = {
320195,
},
["[DNT] Cosmetic Kyrian Melee Faked Attack"] = {
320198,
},
["[DNT] Cosmetic Kyrian Melee Faked Combo"] = {
320199,
},
["Ago per Cuciture"] = {
320200,
334487,
},
["Occhio del Carceriere - Evocazione: Venditore di Morte Ankoros"] = {
320201,
},
["Occhio del Carceriere - Evocazione: Grallox"] = {
320202,
},
["Occhio del Carceriere - Evocazione: Intercettore Bliforn"] = {
320203,
},
["Summon Garrick - (STM)"] = {
320211,
},
["Necrodardo"] = {
320214,
339223,
342358,
1254433,
},
["Gormino Esplosivo"] = {
320215,
},
["Checking Main Ability Used (DNT)"] = {
320220,
},
["Tutorial - Check Resource"] = {
320222,
},
["Tutorial - Player Has Enough Points (DNT)"] = {
320223,
},
["Protezione Esaurita"] = {
320227,
},
["Dissoluzione Baccello"] = {
320228,
320231,
},
["Stratagemma Esplosivo"] = {
320230,
320232,
},
["Aggro Ping [DNT]"] = {
320233,
},
["Apparizione Divoratore"] = {
320236,
320237,
331258,
368559,
},
["Stacking Test 1"] = {
320238,
},
["[DNT] Kill Mor'Bitan -- AOE"] = {
320239,
},
["Stacking Test 2"] = {
320240,
},
["[DNT] Remove Phaestus"] = {
320242,
},
["Poltiglia Grondante"] = {
320243,
320255,
320256,
320263,
320282,
320283,
320290,
320312,
320778,
343918,
},
["Combat Pt 2 Base Tutorial - Point System Start"] = {
320246,
},
["Combat Tutorial Pt 2 - Ability Reminder"] = {
320247,
},
["Combat Tutorial Pt 2 - Clear Tutorials"] = {
320250,
},
["Combat Tutorial Pt 2 - Point Usage Reminder"] = {
320251,
},
["Combat Tutorial Pt 2 - Tutorial Finished"] = {
320260,
},
["PvP Mechanic Purge Debuffs"] = {
320265,
},
["Comment Ping Vashj"] = {
320270,
},
["Trasferimento Spettrale"] = {
320272,
320277,
320278,
333222,
345701,
},
["Paul's Test Spell"] = {
320273,
},
["Check Player Class, Change Trigger (DNT)"] = {
320274,
},
["Barra dell'Energia Sangue e Gloria"] = {
320276,
},
["Energizzazione di Sangue e Gloria (Tempo di Recupero)"] = {
320279,
},
["Trasferimento di Massa"] = {
320281,
},
["Tutorial - Check Combo Points"] = {
320284,
},
["Schiacciamento Poltiglia"] = {
320285,
320286,
320777,
343673,
343674,
344002,
},
["Possesso Lanterna dell'Animum"] = {
320288,
329000,
333398,
},
["Rogue - Eviscerate Proc (DNT)"] = {
320289,
},
["Tutt'uno con la Morte"] = {
320293,
320294,
342360,
},
["Apparizione Rune"] = {
320295,
376722,
},
["Cattiveria Persistente"] = {
320297,
},
["Ossa Gocciolanti"] = {
320298,
320304,
320308,
320309,
},
["Dardo Necromantico"] = {
320300,
},
["Campo dei Sogni"] = {
320302,
370062,
},
["Lancia di Kalliope"] = {
320311,
},
["Rabbia Inghiottita"] = {
320313,
},
["Melma Rivitalizzante"] = {
320319,
},
["Polvere Fortunata"] = {
320322,
320401,
},
["Comment Ping Helpers"] = {
320323,
},
["Garrick Charge to Dest (DNT)"] = {
320324,
},
["Charge Check (DNT)"] = {
320325,
320595,
320597,
},
["Esplosione Dislocata"] = {
320326,
320327,
320329,
320723,
320727,
320730,
324090,
},
["Ping - Ardenweald Approach"] = {
320339,
},
["Warrior - Charge Proc (DNT)"] = {
320340,
320344,
},
["Estrazione Forzata"] = {
320341,
470308,
470321,
},
["Creazione Risvegliata"] = {
320358,
334612,
348371,
},
["Distruzione Migliorata"] = {
320361,
},
["Icore per Imbalsamazioni"] = {
320363,
320365,
320366,
327664,
334476,
},
["[DNT] Upstairs"] = {
320371,
355555,
},
["[DNT] Downstairs"] = {
320372,
355556,
},
["Protezioni Migliorate"] = {
320383,
1297073,
},
["Combat Tutorial Pt 2 - Rage (DNT)"] = {
320385,
},
["Lama Perfettamente Bilanciata"] = {
320387,
},
["Combat Tutorial Pt 2 - Rage Reminder"] = {
320388,
},
["[DNT] Stewards Riding Bron"] = {
320389,
320395,
320396,
320399,
},
["Slam Check (DNT)"] = {
320394,
},
["Ricoperto di Poltiglia"] = {
320400,
346524,
378423,
379011,
410190,
410193,
462249,
},
["[DNT] Right Chains"] = {
320403,
},
["Ping Passenger 2"] = {
320404,
},
["[DNT] Left Chains"] = {
320410,
},
["[DNT] Chain Ping"] = {
320411,
320414,
},
["Frammenti del Caos"] = {
320412,
},
["Raggi Assassini"] = {
320415,
},
["Percorso Fiammeggiante"] = {
320416,
},
["Sigillo della Miseria Migliorato"] = {
320418,
},
["Scatto del Caos"] = {
320421,
427793,
428160,
428393,
},
["Ping - Whisper Vyn"] = {
320423,
},
["Rimozione Macerie"] = {
320425,
320426,
437612,
},
["Traccia Luminosa"] = {
320427,
},
["Ping - Bone Growth"] = {
320432,
},
["Utilizzo Catalizzatore"] = {
320433,
},
["Ping - Angier"] = {
320434,
},
["Ping - Xennir"] = {
320435,
},
["Ping - Wig'nit"] = {
320436,
},
["Ping - Guard Talk"] = {
320454,
320855,
},
["Tranciatendine"] = {
320463,
323793,
},
["Pozzo d'Ombra"] = {
320464,
320571,
320573,
320574,
345931,
},
["_JKL - Spell Visual Scene Script Test"] = {
320469,
},
["Apparizione Leve"] = {
320471,
376655,
1283771,
},
["Leva"] = {
320475,
320477,
324356,
324373,
418471,
418472,
418473,
1283775,
1283776,
},
["Barcollante"] = {
320480,
409599,
410699,
439328,
441711,
},
["Artigli Corrosi"] = {
320512,
},
["Spine Scheggiate"] = {
320517,
320518,
320519,
338959,
338960,
338963,
345754,
345755,
},
["Morbo Debilitante"] = {
320529,
320542,
},
["[DNT] Hold Broom"] = {
320533,
},
["Roccia Vuota"] = {
320559,
},
["AICast: Hollow Rock Disguise [DNT]"] = {
320565,
},
["Skip Engine of Nalak'sha Scenario [DNT]"] = {
320570,
},
["Skip Halls of Origination Scenario [DNT]"] = {
320572,
},
["[DNT] Summon Trigger"] = {
320575,
},
["Melma Annientante"] = {
320576,
328762,
},
["Benefici del Tesoro di Testaroccia"] = {
320577,
},
["Release Me (Drop Down)"] = {
320579,
339199,
},
["Create Light Snack [DNT]"] = {
320581,
},
["Charge Knockback (DNT)"] = {
320583,
320585,
320605,
320767,
},
["[DNT] Spell Visual - Necromancer Channeling"] = {
320584,
336780,
},
["Penne di Larion"] = {
320588,
},
["Sciame di Nemici"] = {
320592,
427024,
},
["Conato di Vomito"] = {
320596,
320697,
320699,
320700,
441097,
441116,
441126,
441130,
},
["Nel Ruolo di Kil'jaeden"] = {
320599,
},
["Ringhio Esasperante"] = {
320602,
},
["Nel Ruolo di Argus il Distruttore"] = {
320603,
},
["Combat Pt 2 DOT Tutorial (DNT)"] = {
320604,
},
["Aggro Radius Check (DNT)"] = {
320606,
320649,
320705,
320741,
320766,
328550,
},
["Proper Attack Check (DNT)"] = {
320607,
},
["Ranged - Root (DNT)"] = {
320608,
},
["Check Corruption DoT (DNT)"] = {
320609,
},
["Turbine Travolgente"] = {
320611,
320617,
},
["Decrepitudine"] = {
320613,
320615,
},
["Gorgia di Sangue"] = {
320614,
320630,
},
["Prosciugamento della Poltiglia"] = {
320616,
},
["Prosciugamento Poltiglia"] = {
320618,
320619,
320620,
320627,
341080,
},
["Combat Pt 2 DoT Tutorial"] = {
320622,
320625,
320626,
320629,
},
["[DNT] Messana Ping 2"] = {
320623,
},
["[DNT] Messana Ping 3"] = {
320624,
},
["Eruzione Carogna"] = {
320631,
},
["Necrolaser"] = {
320632,
},
["Slime Siphon - Spawn Nodules"] = {
320633,
},
["Evocazione: Esantema Frammentato"] = {
320634,
},
["Legami Vendicativi"] = {
320635,
},
["Gas Fetido"] = {
320637,
320646,
328146,
},
["Cascata Cinerea"] = {
320638,
320648,
320650,
},
["Frastornamento!"] = {
320640,
},
["Rivelazione!"] = {
320641,
441796,
441932,
448309,
},
["Combo Brutale"] = {
320644,
},
["Check Shadow Word: Pain DoT (DNT)"] = {
320652,
},
["Evocazione: Reldorn"] = {
320653,
},
["Sempre in Movimento"] = {
320658,
321467,
},
["Attrezzi di Niya: Ricci"] = {
320659,
},
["Attrezzi di Niya: Veleno"] = {
320660,
},
["Attrezzi di Niya: Erbe"] = {
320662,
},
["Scuotimento Vigoroso"] = {
320669,
},
["Raccolto a Catena"] = {
320674,
320748,
320749,
320751,
320752,
320762,
337054,
368583,
376034,
376036,
376037,
376038,
376039,
376045,
376047,
376048,
376055,
},
["Decal Test - LIA - DO NOT USE"] = {
320675,
},
["Risolutezza di Xandria"] = {
320677,
320680,
},
["Ping Reldorn"] = {
320681,
320682,
320683,
321055,
321288,
},
["Portal Down Visual"] = {
320684,
},
["Sfinimento del Portale"] = {
320686,
},
["Pattuglia Celere"] = {
320687,
321527,
},
["Harvest Thoughts"] = {
320689,
320690,
},
["Bird Cave Personal Phase SHift"] = {
320691,
},
["Start Conversation and Fight"] = {
320694,
},
["Xav"] = {
320695,
},
["Sfregio d'Ossa"] = {
320696,
},
["Teletrasporto della Biblioteca"] = {
320698,
325099,
},
["Risorsa d'Animum"] = {
320704,
320712,
},
["Stendardo di Guerra Malvagio"] = {
320707,
320709,
320716,
332736,
347629,
347630,
},
["Set Clear Skies DEBUG (DNT)"] = {
320713,
},
["Set Medium Fog DEBUG (DNT)"] = {
320714,
},
["Fame di Sangue"] = {
320717,
},
["Shaman - Melee Checker (DNT)"] = {
320719,
},
["Morte per Scintille"] = {
320721,
},
["[DNT] Void Chest Effect"] = {
320725,
},
["Esumazione Colossale"] = {
320726,
},
["Saluti in Movimento"] = {
320731,
320808,
321180,
},
["Cancel Greeters on the Move"] = {
320733,
},
["Knockback (DNT)"] = {
320735,
},
["Play RTC: Big Bad Drust Arrives"] = {
320742,
320743,
},
["Ping Garrick Check Finish (DNT)"] = {
320757,
},
["Marea di Mana"] = {
320763,
1217525,
},
["Quest Interact Visual"] = {
320764,
},
["Check Moonfire DoT (DNT)"] = {
320769,
},
["[DNT] Ritual Tower Personal Phase"] = {
320781,
},
["Evocazione: Cristallo Energetico"] = {
320787,
326899,
},
["Vincoli Gelidi"] = {
320788,
320790,
323730,
357298,
374623,
397385,
},
["9.0 Carry Maldraxxus Barrel"] = {
320796,
},
["Escort Spawn Safety"] = {
320797,
},
["Agguato Tagliente"] = {
320800,
320820,
},
["Artiglio Affamato"] = {
320803,
},
["Bomba Scoiattolo Sperimentale"] = {
320804,
320811,
320823,
},
["Rimozione Saluti in Movimento"] = {
320809,
321181,
321182,
},
["Quest Tracker Gallath"] = {
320810,
},
["[DNT] Broker Channel on Cage"] = {
320812,
},
["Burning Cataclysm"] = {
320817,
},
["Patto Finale"] = {
320822,
},
["Mano del Vuoto"] = {
320824,
320826,
},
["Quest Tracker Renavyth"] = {
320828,
},
["Check Pet (DNT)"] = {
320833,
},
["Ipercalibrazione dell'Animum"] = {
320838,
},
["Equip Saw + Mace"] = {
320841,
},
["Raffica di Gallina a Reazione Aerea"] = {
320844,
321011,
321061,
},
["Quest Tracker Phantoriax"] = {
320845,
},
["Apprendimento Porta delle Ombre"] = {
320846,
},
["Quest Tracker Indri"] = {
320850,
},
["Apprendimento Addomesticamento"] = {
320852,
},
["Assalto Diretto"] = {
320854,
},
["Apprendimento Abilità del Cacciatore"] = {
320858,
},
["Contusione Empia"] = {
320859,
},
["Don't See Kee-La (DNT)"] = {
320867,
},
["Dizionario Orripilante"] = {
320868,
320964,
},
["Brandelli Tinti di Luce"] = {
320869,
},
["Concentrazione Lampeggiante"] = {
320870,
321008,
},
["Zelo del Vandalo"] = {
320871,
321152,
},
["Lanterna Rovente"] = {
320873,
},
["Benedizione del Sacerdote Caduto"] = {
320874,
350068,
},
["Melodia Logorante"] = {
320875,
},
["Fiasca di Sacrofuoco"] = {
320876,
},
["Marchio della Protezione Virtuosa"] = {
320877,
321168,
},
["Pietra Infernale Sacra"] = {
320878,
321171,
},
["Mangiatore di Idee"] = {
320879,
},
["Ruota del Dolore"] = {
320880,
},
["Fluorite del Dolore"] = {
320881,
321179,
},
["Pensieri Incandescenti"] = {
320882,
},
["Sacca con Cadavere di Ratto"] = {
320883,
},
["Impulsor"] = {
320884,
},
["Impulsor Modificato"] = {
320885,
},
["Catastecca"] = {
320886,
321197,
},
["Salmo Alleviante"] = {
320887,
336165,
336167,
351631,
},
["Scoppiamente"] = {
320888,
},
["Diario di Pensieri Necrotici"] = {
320889,
},
["Borsellino Psichico"] = {
320890,
},
["Ordine di Contagio"] = {
320891,
},
["Fili del Marionettista"] = {
320892,
444294,
452778,
},
["Incensiere della Crudeltà"] = {
320893,
},
["Presa dell'Animum"] = {
320894,
},
["Cintura di Iuta Spessa"] = {
320895,
},
["Manto Incantato"] = {
320896,
},
["Lenzuolo Caldo"] = {
320897,
321286,
},
["Pergamena del Cercatore"] = {
320898,
321629,
},
["Grasso per Bacchette"] = {
320899,
},
["Lenti del Pandemonio"] = {
320900,
},
["Cappello da Ultramago"] = {
320901,
321634,
},
["Incisione del Bombardiere"] = {
320902,
},
["Invito del Caos"] = {
320903,
321661,
321665,
321667,
},
["Manascaglia"] = {
320904,
},
["Prisma di Zaffiro"] = {
320905,
},
["Pergamena dell'Esplosizione"] = {
320906,
321594,
},
["Specchietto Ben Lucidato"] = {
320907,
},
["Anima Congelata dell'Occultista"] = {
320908,
},
["Insegnamenti Spettrali"] = {
320909,
},
["Scudo della Costellazione"] = {
320910,
321417,
},
["Medaglione Risoluto"] = {
320911,
},
["Fiala di Tundrid"] = {
320912,
},
["Calzini Scaldini"] = {
320913,
},
["Clessidra del Cronomante"] = {
320914,
},
["Stalattite Spaventosa"] = {
320915,
333393,
348007,
},
["Protezione della Trinità"] = {
320916,
333373,
},
["Tesseratto Imbottigliato"] = {
320917,
},
["Echi di Elisande"] = {
320919,
},
["Paradosso dello Spezzatempo"] = {
320920,
356346,
},
["Fasce di Telarunica"] = {
320921,
},
["Scarabocchi del Mago Pazzo"] = {
320922,
},
["Rilevatore Pulsazione Arcanica"] = {
320923,
},
["Filo del Tessispazio"] = {
320924,
},
["Lama Dimensionale"] = {
320925,
321706,
330766,
},
["Arte della Traslazione Magica"] = {
320926,
},
["Diamante Annebbiato"] = {
320927,
},
["Effige Caotica"] = {
320928,
322214,
},
["Sigillo di Mormoscuro"] = {
320930,
},
["Camuffamento da Ghiottone"] = {
320931,
},
["Marchio del Potere Preso in Prestito"] = {
320932,
342824,
},
["Infrangiscudi"] = {
320933,
},
["Fregio del Signore del Regno"] = {
320934,
},
["Cuore di Endereth"] = {
320935,
322326,
322335,
},
["Piatto d'Anima"] = {
320936,
322247,
322249,
},
["Torcia della Detonazione"] = {
320937,
},
["Spuntoni Infernali"] = {
320938,
},
["Fiala della Dissoluzione"] = {
320939,
322136,
},
["Occhio di Endereth"] = {
320940,
},
["Sacca di Vuoto d'Anima"] = {
320941,
322157,
},
["Catene Soffocanti"] = {
320942,
},
["Patto dello Spessore"] = {
320943,
322360,
},
["Patto del Fuoco Infernale"] = {
320944,
},
["Patto dell'Intimità Infernale"] = {
320945,
322421,
},
["Bacio dell'Avventatezza"] = {
320946,
},
["Ceneri Maledette"] = {
320947,
},
["Catena Assetata"] = {
320948,
},
["Sussurri del Carceriere"] = {
320949,
},
["Parassita Sacrificale"] = {
320950,
},
["Artiglio di Endereth"] = {
320951,
337038,
},
["Visione della Letalità"] = {
320952,
350958,
},
["Lama Corta d'Ombra"] = {
320953,
},
["Risolutezza di Zovaal"] = {
320954,
},
["Arte del Passaggio di Sangue"] = {
320955,
322168,
},
["Lingua Mozzata"] = {
320956,
322454,
322455,
},
["Patto dello Stregone"] = {
320957,
},
["Guinzaglio a Catena"] = {
320968,
320969,
320970,
355583,
},
["[DNT] Ping Krexus to do RP"] = {
320971,
},
["Presenza Speranzosa"] = {
320972,
320979,
},
["[DNT] Relocation"] = {
320977,
},
["[DNT] Ping Vashj and Draka to Leave Necropolis"] = {
320978,
},
["Forgiato dalla Conquista"] = {
320982,
321243,
321245,
321248,
341266,
341268,
347578,
354495,
354501,
354503,
354506,
354508,
354512,
354513,
354611,
354618,
354621,
354622,
354623,
354624,
354627,
372882,
372883,
372884,
372885,
372886,
372887,
372888,
},
["Vertex Color Arancione"] = {
320983,
},
["Summon Kee-La (DNT)"] = {
320984,
321015,
321016,
},
["[DNT] Hand of Courage"] = {
320987,
},
["[DNT] Summon Hand of Courage"] = {
320988,
},
["Fendente Rapido"] = {
320989,
321001,
323786,
},
["Fade to Black (DNT)"] = {
320990,
321004,
406497,
},
["Affondo Echeggiante"] = {
320991,
320999,
},
["[DNT] Found All"] = {
320992,
},
["Meditating (DNT)"] = {
320996,
},
["Summon Master Hight (DNT)"] = {
320997,
},
["Mirror Image Regal Mistdancer"] = {
320998,
},
["Baluardo Empio"] = {
321000,
},
["Knowledge! (DNT)"] = {
321007,
},
["Nebbie Consacrate"] = {
321019,
321020,
334673,
334676,
},
["Teleport to Dest"] = {
321022,
},
["Cura del Centurione"] = {
321024,
321025,
322142,
348192,
356522,
},
["Inchiostro Quieto"] = {
321029,
},
["[DNT] Reclaim Anima Ping"] = {
321031,
},
["Annihilate [DNT]"] = {
321032,
},
["Scarica Disgustosa"] = {
321039,
321041,
},
["Raccolta Cuore"] = {
321042,
},
["Stoccata Vitale"] = {
321043,
},
["Stendardo di Guerra Sanguinario"] = {
321045,
321050,
321053,
},
["Abandon \"Our Land Stand\""] = {
321058,
},
["Cancel Fighting waves"] = {
321059,
},
["Hanging Hook Visual"] = {
321060,
},
["Peccato Alleggerito"] = {
321063,
321070,
},
["Nel Ruolo di Azshara"] = {
321064,
},
["Stendardo di Guerra Animoso"] = {
321065,
321066,
321071,
},
["AI Cast - Empowering"] = {
321074,
},
["Silfi della Notte"] = {
321077,
341779,
},
["Necrosignori"] = {
321078,
341782,
},
["Venthyr"] = {
321079,
341778,
},
["[DNT] Play Scene Placeholder"] = {
321082,
321083,
321084,
321093,
321097,
321098,
},
["Druid Ritual (DNT)"] = {
321089,
321091,
},
["Teletrasporto Speculare: Oblio del Peccato - Piano Superiore"] = {
321092,
},
["Teletrasporto Speculare: Oblio del Peccato - Piano Inferiore"] = {
321094,
},
["Artigli Penetranti"] = {
321099,
},
["Risucchio di Sangue Vitale"] = {
321105,
},
["Tramortito"] = {
321107,
330290,
},
["Ricezione Prima Abilità"] = {
321109,
321110,
},
["Fuoco Incrociato d'Essenza"] = {
321111,
321112,
321115,
},
["Conversation Area"] = {
321118,
},
["OLD DO NOT USE [DNT]"] = {
321121,
},
["Atto 7, Inizio!"] = {
321122,
322676,
},
["Senthii clear out Ping [DNT]"] = {
321128,
},
["Uccisione di G'huun"] = {
321129,
},
["Lancio Organi"] = {
321130,
321131,
},
["Ember Court - Scenario - Group Queue [DNT]"] = {
321137,
},
["Ember Court - Scenario - Teleport Out [DNT]"] = {
321138,
},
["Colpo Intralciante"] = {
321141,
},
["Kill Credit - Wig'nit Location"] = {
321142,
},
["Atto 6, Inizio!"] = {
321143,
321145,
},
["G'huun Fight ongoing [DNT]"] = {
321144,
},
["DNT - TEST PvP UPGRADE SPELL"] = {
321146,
},
["Summon Meredy + Cole (DNT)"] = {
321147,
321148,
321149,
},
["Luminosità Rovente"] = {
321155,
321156,
},
["Kill Credit - Command Lattice"] = {
321157,
},
["Receive Ice Mote - (DNT)"] = {
321160,
},
["Griglia Laser"] = {
321161,
323201,
},
["Arte della Cura Fantaplasmica"] = {
321162,
},
["Freezing Trap Override (DNT)"] = {
321163,
},
["Contusione Crescente"] = {
321166,
},
["Enable Taxi 01"] = {
321169,
},
["Freezing Trap Ping (DNT)"] = {
321170,
},
["Summon Ralia + Stalker (DNT)"] = {
321174,
321175,
321176,
},
["Cancel Summon Aura (DNT)"] = {
321187,
},
["Rattofauce Morto"] = {
321189,
362524,
362554,
362555,
},
["[DNT] Dummy Reverse Missile"] = {
321190,
},
["[DNT] Event Placeholder"] = {
321191,
},
["Mantenimento Evocazione: Reldorn"] = {
321193,
},
["Trasporto Abominio"] = {
321194,
},
["Espulsione Poltiglia"] = {
321195,
321209,
321210,
473924,
473925,
473927,
},
["Coraggio per Procura"] = {
321198,
},
["Depredato"] = {
321199,
},
["Cancel G'huun Exclusion Aura [DNT]"] = {
321202,
},
["Update Happiness [DNT]"] = {
321205,
},
["[DNT] Curator Vehicle"] = {
321211,
322005,
},
["Illusione Marchiante"] = {
321212,
},
["[DNT] Name Override"] = {
321214,
},
["Oscurità Risvegliata"] = {
321215,
321216,
321229,
321231,
},
["Contagio Rapido"] = {
321217,
321224,
321228,
344566,
},
["Dissolve Aura"] = {
321219,
},
["[DNT] Summon Pelagos"] = {
321221,
321222,
326276,
326531,
326905,
355095,
355096,
362013,
362015,
363664,
},
["Trasporto Animum di Tirna Vaal"] = {
321223,
},
["Melma Coagulante"] = {
321230,
321246,
321447,
323130,
333743,
333747,
},
["Ganci Appesi"] = {
321232,
321903,
},
["Carry Barrel, Orange Goo, With Kneeling"] = {
321236,
},
["Carry Barrel, Orange Goo, Pour"] = {
321237,
},
["[DNT] Summon Dredger"] = {
321239,
321252,
},
["Carry Barrel, Empty, With Kneeling End"] = {
321241,
},
["Dissolvenza in Bianco"] = {
321242,
470538,
1215146,
1227753,
1246614,
1279402,
1287304,
},
["Raccolta Finale"] = {
321247,
321253,
321258,
327241,
327242,
327243,
333635,
333768,
333770,
},
["Campo dell'Animum"] = {
321256,
321336,
323791,
323792,
324388,
324392,
328135,
333153,
345535,
345536,
345589,
348473,
},
["Nel Ruolo della M.A.D.R.E."] = {
321261,
},
["Bocciolo Spinoso"] = {
321263,
321300,
321301,
321302,
321303,
321304,
321305,
321306,
321307,
321308,
321515,
},
["Evocazione: Olio Viscoso"] = {
321265,
},
["Dissolvenza Necrotica"] = {
321266,
344898,
350114,
1285693,
1296477,
1312046,
},
["Contagio Coagulato"] = {
321268,
328175,
333737,
340271,
340273,
},
["Vittime di Caduta della Piaga"] = {
321272,
},
["[DNT] Ping Flying Captive"] = {
321273,
},
["Infezione Rapida"] = {
321275,
321976,
331966,
331967,
340225,
340227,
340355,
340356,
340357,
340358,
},
["Bile Coagulata"] = {
321279,
321521,
},
["Espulsione Coagulata"] = {
321280,
321282,
322369,
},
["Rapidità di Tiro Migliorata"] = {
321281,
},
["Contusione Coagulata"] = {
321285,
},
["Pratica di Tiro"] = {
321287,
376456,
376457,
},
["Parola del Potere: Coccole"] = {
321289,
},
["Bomba di Fuocobrado Migliorata"] = {
321290,
},
["Morte e Follia"] = {
321291,
321973,
322098,
390628,
},
["Bolas a Bomba"] = {
321294,
321295,
321375,
330555,
},
["Palla di Luce"] = {
321296,
},
["Occhi della Bestia"] = {
321297,
},
["Chain Harvest"] = {
321310,
321311,
},
["Crescita Strana"] = {
321313,
},
["Nero"] = {
321314,
},
["RSVP: Baronessa Vashj"] = {
321317,
321546,
},
["Iniezione di Poltiglia"] = {
321318,
321319,
321320,
329110,
333531,
333532,
333534,
335641,
341108,
341109,
341110,
358234,
358235,
358236,
},
["Contusione della Pestilenza"] = {
321321,
},
["Discover: Honor 1 [DNT]"] = {
321322,
},
["[DNT] Play RTC"] = {
321323,
353985,
420674,
420688,
431832,
},
["Raggio della Crescita Strana"] = {
321325,
},
["Select: Honor 1 [DNT]"] = {
321327,
},
["Unselect: Honor 1 [DNT]"] = {
321328,
},
["Update Spawns (Choices) [DNT]"] = {
321333,
},
["Sporiasi"] = {
321339,
423851,
},
["Scout-o-Matic Ping (DNT)"] = {
321340,
},
["Gor'groth Scene (DNT)"] = {
321342,
326626,
},
["Vento Affilato"] = {
321344,
},
["Vigore del Mietitore"] = {
321345,
321347,
321348,
},
["Assorbimento Ebbrezza"] = {
321349,
321723,
321724,
},
["Camuffamento Somigliante"] = {
321350,
321359,
361096,
361102,
361103,
361104,
361105,
361106,
361107,
361108,
361111,
361112,
361113,
361114,
361115,
361116,
361117,
365624,
365634,
365662,
},
["I am the Prince of Parties [DNT]"] = {
321351,
},
["Clear: Party Leader Aura [DNT]"] = {
321353,
},
["Make Me: Party Leader [DNT]"] = {
321354,
},
["Cella d'Animum"] = {
321357,
348100,
354267,
355590,
355678,
355680,
355681,
356051,
356052,
356053,
357921,
359510,
359511,
359512,
},
["Magia Concentrata"] = {
321358,
321363,
334180,
},
["Globi della Morte"] = {
321360,
},
["Globo Necrotico"] = {
321362,
321372,
321373,
321399,
},
["Raffica Cremisi"] = {
321364,
321365,
321366,
326583,
326584,
326586,
341473,
341474,
341475,
},
["Ricarica Animum"] = {
321367,
324046,
327280,
327416,
},
["Egida Glaciale"] = {
321368,
321370,
321754,
321755,
},
["Missione Iniziata"] = {
321376,
},
["Circolo di Preghiera"] = {
321377,
321379,
},
["Evocazione: Gancio Appeso"] = {
321400,
},
["Scarica Ingorda"] = {
321401,
},
["Rimpinzamento"] = {
321402,
334653,
457359,
457388,
1217381,
1217383,
1220890,
1220891,
},
["Rinascita Empia"] = {
321403,
},
["Esplosione Virulenta"] = {
321406,
329200,
329855,
329952,
},
["[DNT] Conversation 01"] = {
321407,
321408,
},
["[DNT] Force Conversation"] = {
321409,
},
["Gancio Raccoglitore"] = {
321410,
330485,
330490,
330492,
330493,
330497,
330518,
},
["[DNT]Abom Visual"] = {
321412,
},
["Permanent Feign Death (Stun, Untrackable, Immune, Bastion Anima)"] = {
321414,
},
["Lancio Istintivo Migliorato"] = {
321420,
},
["Player Choice Window: Guests of Honor [DNT]"] = {
321421,
},
["Send Invitation: Honor 1 [DNT]"] = {
321424,
},
["Ingegneria Perfetta"] = {
321427,
},
["Intuizione del Mago Pazzo"] = {
321433,
},
["Lancio di Larvy"] = {
321434,
},
["More Wings: Area Trigger Dummy"] = {
321437,
},
["Nova dell'Animum"] = {
321438,
346251,
},
["[DNT] Collect Lucent Heart"] = {
321440,
},
["Protezione Cremisi"] = {
321441,
},
["Libro dell'Organizzazione delle Feste di Temel"] = {
321443,
},
["Intelletto del Mago Pazzo"] = {
321445,
},
["9.0 Bastion - Steward Workshop - More Wings Dummy Aura"] = {
321449,
},
["Player Choice Window: Guests [DNT]"] = {
321451,
343884,
},
["Player Choice Window: Amenities [DNT]"] = {
321452,
},
["Player Choice Window: Decorations [DNT]"] = {
321454,
},
["Player Choice Window: Entertainment [DNT]"] = {
321455,
},
["Player Choice Window: Refreshments [DNT]"] = {
321456,
},
["Player Choice Window: Security [DNT]"] = {
321457,
},
["Ingegneria Difettosa"] = {
321459,
},
["Send Invitation: Honor 2 [DNT]"] = {
321462,
},
["Send Invitation: Honor 3 [DNT]"] = {
321463,
},
["Send Invitation: Honor 4 [DNT]"] = {
321464,
},
["Send Invitation: Honor 5 [DNT]"] = {
321465,
},
["Send Invitation: Honor 6 [DNT]"] = {
321466,
},
["Catene Vincolanti"] = {
321468,
321469,
358323,
358330,
358331,
358332,
365857,
365897,
},
["Contrattempo dello Sfasatore Dimensionale"] = {
321470,
},
["Indovinelli"] = {
321471,
336499,
},
["[DNT] Dummy Ping Kleia"] = {
321472,
},
["[TEMP] Teleport to Maldraxxus"] = {
321475,
334190,
},
["Pelagos è Vicino"] = {
321477,
},
["Evocazione: Pelagos"] = {
321478,
321782,
363242,
363243,
363678,
363679,
363680,
},
["Discover: Honor 2 [DNT]"] = {
321479,
},
["Discover: Honor 3 [DNT]"] = {
321480,
},
["Discover: Honor 4 [DNT]"] = {
321481,
},
["Discover: Honor 5 [DNT]"] = {
321482,
},
["Discover: Honor 6 [DNT]"] = {
321483,
},
["RSVP: Dama Baccaluna"] = {
321484,
321551,
},
["RSVP: La Contessa"] = {
321485,
321584,
},
["RSVP: Mikanikos"] = {
321486,
321555,
},
["RSVP: Onore 5"] = {
321487,
},
["RSVP: Onore 6"] = {
321488,
},
["Select: Honor 2 [DNT]"] = {
321490,
},
["Select: Honor 3 [DNT]"] = {
321491,
},
["Select: Honor 4 [DNT]"] = {
321492,
},
["Select: Honor 5 [DNT]"] = {
321494,
},
["Select: Honor 6 [DNT]"] = {
321495,
},
["Unselect: Honor 2 [DNT]"] = {
321496,
},
["Unselect: Honor 3 [DNT]"] = {
321497,
},
["Unselect: Honor 4 [DNT]"] = {
321498,
},
["Unselect: Honor 5 [DNT]"] = {
321499,
},
["Unselect: Honor 6 [DNT]"] = {
321500,
},
["Zaino di Pelagos"] = {
321501,
},
["Fantaplasma"] = {
321504,
321506,
321517,
332153,
332155,
},
["Ritardo del Gancio Appeso"] = {
321509,
},
["Erbe Rinvigorenti"] = {
321510,
},
["Beni Interreame"] = {
321512,
},
["Brucobomba"] = {
321514,
},
["Semi di Sferzardente"] = {
321516,
322177,
322202,
},
["Evocazione d'Osseina"] = {
321520,
333618,
337986,
},
["Contagio Ardente"] = {
321522,
322099,
322100,
},
["Catena Spettrale"] = {
321525,
},
["Adepto del Mana"] = {
321526,
},
["Burning Escape (DNT)"] = {
321537,
322355,
},
["Discover: VIP 1 [DNT]"] = {
321545,
},
["Select: VIP 1 [DNT]"] = {
321548,
},
["Unselect: VIP 1 [DNT]"] = {
321549,
},
["Discover: VIP 2 [DNT]"] = {
321550,
},
["Select: VIP 2 [DNT]"] = {
321552,
},
["Unselect: VIP 2 [DNT]"] = {
321553,
},
["Discover: VIP 3 [DNT]"] = {
321554,
},
["Select: VIP 3 [DNT]"] = {
321556,
},
["Unselect: VIP 3 [DNT]"] = {
321557,
},
["Kou e Koa"] = {
321559,
},
["Slime Pool Cosmetic"] = {
321560,
333915,
},
["Ricarica Energia Rossa"] = {
321561,
},
["Ricarica Energia Blu"] = {
321562,
},
["Contagio Melmoso"] = {
321563,
333808,
334528,
},
["Evocazione: Alafolle"] = {
321566,
321567,
},
["Alafolle"] = {
321568,
},
["Evocazione: Alafolle, Azzeramento"] = {
321569,
},
["Colpo di Lancia di Heirmir"] = {
321571,
},
["Ping - Draka"] = {
321573,
},
["Gateway Visual"] = {
321574,
},
["Servitori Imperituri"] = {
321575,
},
["Aura Imperitura"] = {
321576,
328575,
328686,
},
["Gancio Appeso"] = {
321577,
},
["Visione Ingannatrice"] = {
321578,
},
["Dardo Fatato"] = {
321579,
337406,
},
["Ago del Tessitempo"] = {
321580,
330743,
330745,
},
["Attesa del Giudizio della Regina"] = {
321581,
321582,
321587,
},
["Discover: VIP 4 [DNT]"] = {
321583,
},
["Discover: VIP 5 [DNT]"] = {
321585,
},
["RSVP: Alexandros Mograine"] = {
321586,
},
["Discover: VIP 6 [DNT]"] = {
321588,
},
["RSVP: Capitano della Caccia Korayn"] = {
321589,
},
["Discover: VIP 7 [DNT]"] = {
321590,
},
["RSVP: Polemarco Adrestes"] = {
321591,
},
["Discover: VIP 8 [DNT]"] = {
321592,
},
["RSVP: Squartacus e Mazzafaccia"] = {
321593,
},
["Discover: VIP 9 [DNT]"] = {
321596,
},
["RSVP: Chufa"] = {
321597,
},
["Discover: VIP 10 [DNT]"] = {
321598,
},
["RSVP: Custode delle Cripte Kassir"] = {
321599,
},
["Discover: VIP 11 [DNT]"] = {
321600,
},
["RSVP: Droman Aliothe"] = {
321601,
},
["Discover: VIP 12 [DNT]"] = {
321602,
},
["RSVP: Gran Maestro Vole"] = {
321603,
},
["Discover: VIP 13 [DNT]"] = {
321604,
},
["RSVP: Kleia e Pelagos"] = {
321605,
},
["Discover: VIP 14 [DNT]"] = {
321606,
},
["RSVP: Architetto della Piaga Marileth"] = {
321607,
},
["Discover: VIP 15 [DNT]"] = {
321608,
},
["RSVP: Sika"] = {
321609,
},
["Discover: Decoration 1 [DNT]"] = {
321610,
},
["Contratto - Decorazioni Tradizionali"] = {
321611,
},
["Discover: Decoration 2 [DNT]"] = {
321612,
},
["Contratto - Specchi del Mistero"] = {
321613,
},
["Discover: Decoration 3 [DNT]"] = {
321614,
},
["Contratto - Ricordi Mortali"] = {
321615,
},
["Discover: Decoration 4 [DNT]"] = {
321616,
},
["Contratto - Decorazione 4"] = {
321617,
},
["Discover: Entertainment 1 [DNT]"] = {
321618,
},
["Contratto - Rituali di Redenzione"] = {
321619,
},
["Discover: Entertainment 2 [DNT]"] = {
321620,
},
["Contratto - Scorci Selvaggi"] = {
321621,
},
["Discover: Entertainment 3 [DNT]"] = {
321622,
},
["[DNT] First Letter"] = {
321623,
},
["[DNT] Second Letter"] = {
321624,
},
["[DNT] Third Letter"] = {
321625,
},
["[DNT] Fourth Letter"] = {
321626,
},
["Carapace Esterno (P1)"] = {
321631,
321632,
},
["Rallentamento del Buco Nero"] = {
321636,
},
["Contratto - Caliceamaro"] = {
321637,
},
["Discover: Entertainment 4 [DNT]"] = {
321638,
},
["Contratto - Intrattenimento 4"] = {
321639,
},
["Discover: Refreshment 1 [DNT]"] = {
321640,
},
["Contratto - Ora del Tè di Tubbins"] = {
321641,
},
["Discover: Refreshment 2 [DNT]"] = {
321642,
},
["Contratto - Dolci Divini"] = {
321643,
},
["Discover: Refreshment 3 [DNT]"] = {
321644,
},
["Contratto - Funghi a Sorpresa"] = {
321645,
},
["Discover: Refreshment 4 [DNT]"] = {
321646,
},
["Contratto - Rinfresco 4"] = {
321647,
},
["Discover: Security 1 [DNT]"] = {
321648,
},
["Contratto - Venthyr Volontari"] = {
321649,
},
["Discover: Security 2 [DNT]"] = {
321650,
},
["Contratto - Riserve Litogene"] = {
321651,
},
["Aculei Ossei"] = {
321652,
321757,
331237,
331240,
331242,
331243,
341815,
341816,
1292614,
1305702,
1305706,
1305766,
1305770,
},
["Freccia Bianca"] = {
321653,
},
["Discover: Security 3 [DNT]"] = {
321655,
},
["Contratto - Armata di Maldraxxus"] = {
321656,
},
["Discover: Security 4 [DNT]"] = {
321657,
},
["Contratto - Sicurezza 4"] = {
321658,
},
["Ricci Spinosi"] = {
321659,
321660,
321931,
333526,
},
["Scenario Start [DNT]"] = {
321663,
},
["Esplosione Penalizzante"] = {
321669,
},
["Impostazione Congrega: Maldraxxus"] = {
321679,
335949,
},
["Scelta Pozza"] = {
321680,
},
["Congrega di Maldraxxus"] = {
321681,
},
["Forgiatura della Carne"] = {
321687,
324631,
324867,
331180,
346969,
350228,
350229,
},
["Ritual Scene - Main Beam (DNT)"] = {
321690,
},
["Ritual Scene - Harpy Beam (DNT)"] = {
321691,
},
["Ritual Scene - Hrun Beam (DNT)"] = {
321692,
},
["Ritual Scene - Ogre Citadel (DNT)"] = {
321693,
},
["[DNT] Anima Channel"] = {
321694,
},
["Forza della Moltitudine"] = {
321700,
345749,
},
["Vene Gelide Migliorate"] = {
321702,
},
["Rigurgito Purificante"] = {
321703,
321705,
339389,
339390,
},
["Barriera Fiammeggiante Migliorata"] = {
321708,
},
["Left Hand Is Full [DNT]"] = {
321716,
},
["[DNT] Spawn Manifestation"] = {
321718,
},
["[DNT] Summon Manifestaton Small"] = {
321721,
},
["[DNT] Summon Steward"] = {
321722,
328688,
328689,
328690,
328691,
328692,
328693,
335943,
},
["Minaccia Crescente"] = {
321725,
},
["[DNT] Ping Steward: Enter Combat"] = {
321726,
321731,
},
["[DNT] Leave Combat"] = {
321727,
321728,
321732,
1242120,
1242121,
},
["Agguato Letale"] = {
321729,
321734,
321744,
1233459,
1270557,
1270560,
},
["[DNT] Summon Pride Boss"] = {
321735,
321736,
},
["Right Hand Is Full [DNT]"] = {
321737,
},
["[DNT] Summon Manifestation"] = {
321741,
},
["Barriera Prismatica Migliorata"] = {
321745,
},
["Riverbero d'Animum"] = {
321746,
321801,
},
["Play RTC: Maw Ambush"] = {
321750,
321751,
},
["Caccia al Portatore"] = {
321759,
329779,
},
["[DNT] Warm Up Lich Assault Scenario"] = {
321760,
},
["Rimozione Preda"] = {
321761,
},
["Evocazione: Kleia"] = {
321762,
351083,
351084,
352266,
352267,
353770,
353772,
363229,
363230,
},
["Armatura di Corteccia"] = {
321764,
},
["Risveglio della Lama Runica"] = {
321765,
321767,
321800,
335925,
},
["Reverse Cast Ride Hanging Hook - Vehicle Seat 1"] = {
321766,
},
["Holding Chalice[DNT]"] = {
321773,
},
["Animum Rotante"] = {
321776,
321777,
},
["Scomparsa Nebbiosa"] = {
321779,
},
["Ombre Viventi"] = {
321785,
321789,
},
["Catastrofe Imminente"] = {
321792,
322167,
322170,
337055,
},
["Kill Credit - Stand"] = {
321794,
},
["Reverse Cast: Shadow Infusion [DNT]"] = {
321795,
},
["Permanent Feign Death (Stun, Untrackable, Immune, Bastion Anima, WASit01/Stun)"] = {
321796,
},
["[DNT] Spawn: Endlurker"] = {
321797,
},
["Marchio del Necromante"] = {
321802,
},
["Ping - Sword Raisers"] = {
321803,
},
["Sollevamento Spada"] = {
321804,
},
["Trasporto Barile (Necromante)"] = {
321805,
},
["Necrotic Storm (Cosmetic 01)"] = {
321806,
},
["Scorticaossa"] = {
321807,
},
["Adjust World State: Cleanliness (JDA)"] = {
321808,
},
["Adjust World State: Danger (JDA)"] = {
321809,
},
["Adjust World State: Decadence (JDA)"] = {
321810,
},
["Adjust World State: Excitement (JDA)"] = {
321811,
},
["Adjust World State: Formality (JDA)"] = {
321812,
},
["[DNT] Ping - Walk In"] = {
321817,
},
["Interiora Disgustose"] = {
321821,
335164,
},
["Interiora Instabili"] = {
321822,
},
["Palo di Animum"] = {
321827,
326980,
},
["Tortina da Tè"] = {
321828,
321830,
},
["Palla Prigioniera"] = {
321832,
321833,
321834,
321836,
336752,
336755,
336759,
336762,
336813,
386662,
},
["Ops"] = {
321837,
},
["Update Spawns (Upgrade) [DNT]"] = {
321838,
},
["Apprendimento Volo"] = {
321839,
},
["Ping Self: Start Work (+Attribute) [DNT]"] = {
321840,
},
["Ping Self: Stop Work [DNT]"] = {
321841,
},
["Lancia d'Allenamento"] = {
321842,
},
["[DNT] Training Sequence"] = {
321848,
},
["[DNT] Expecting Strike"] = {
321849,
},
["[DNT] Block Cover"] = {
321850,
},
["[DNT] Attack Cover"] = {
321851,
},
["[DNT] Expecting Sweep"] = {
321852,
},
["[DNT] Parry Cover"] = {
321853,
355860,
},
["[DNT] Kill Credit: Hit"] = {
321854,
355848,
},
["[DNT] Cancel Auras"] = {
321855,
355345,
361970,
365429,
390385,
414175,
427227,
428437,
428925,
429155,
430650,
443420,
457933,
1217799,
1220420,
1265753,
1288892,
1318397,
1318448,
1318453,
1318565,
1318578,
1326880,
},
["[DNT] Kill Credit: Streak"] = {
321858,
355844,
},
["[DNT] Small Empowered Area"] = {
321860,
355674,
},
["Client Scene Fae Audience [DNT]"] = {
321867,
},
["Evocazione: Mikanikos"] = {
321870,
},
["Marchiatura Gelida"] = {
321873,
321886,
326180,
326183,
326194,
341709,
},
["[DNT] Abandon \"Through Glass\" Cleanup"] = {
321876,
},
["[DNT] Ornate Chair"] = {
321880,
321882,
},
["Colpo"] = {
321881,
392698,
1254510,
1321348,
1321350,
},
["Dragon's Flight - Feather Fall (DNT)"] = {
321883,
},
["Esilio Oscuro"] = {
321887,
321889,
321892,
321894,
321895,
321898,
323198,
323199,
327531,
432525,
},
["Evocazione: Alamorbo"] = {
321888,
},
["Fissaggio della Marchiatura Gelida"] = {
321891,
326223,
},
["QA Debug - SpellGetStartCooldownCategory success debugger"] = {
321896,
},
["Update All Spawns [DNT]"] = {
321897,
},
["Pozione dell'Essenza Oscurante"] = {
321899,
},
["Piattaforma Superiore"] = {
321900,
},
["Piattaforma Inferiore"] = {
321901,
},
["AbomSmall Hanging Hook Delay"] = {
321902,
},
["Necrotic Storm (Cosmetic 02)"] = {
321904,
},
["Guscio Ardente"] = {
321905,
321909,
},
["Seggio del Supremo"] = {
321906,
},
["Evaporazione d'Animum"] = {
321907,
},
["Campo Necrotico"] = {
321912,
330104,
},
["Utilizzo Abominio"] = {
321913,
},
["[DNT] Conditional Quest Glow"] = {
321918,
1218329,
1219524,
},
["Play Socialize Anims [DNT]"] = {
321919,
},
["Play Flatter Anims [DNT]"] = {
321921,
},
["Potere di Classe"] = {
321924,
},
["Give Credit for My Work [DNT]"] = {
321932,
},
["Congedo Nemico Ammaliato"] = {
321934,
},
["Sudiciume Avvizzito"] = {
321935,
322410,
337002,
},
["Ordigno Empireo"] = {
321936,
323313,
323319,
323372,
323375,
324427,
324444,
345539,
345540,
345542,
345543,
},
["Fuoco Fantasma"] = {
321937,
},
["Espulsione Passeggero"] = {
321939,
},
["Statua di Litogena Femmina"] = {
321940,
340483,
},
["Stratagemma Esplosivo Localizzato"] = {
321948,
342961,
342962,
},
["Carezza della Luce"] = {
321950,
322103,
},
["Bat Wings"] = {
321957,
},
["Risveglio Divino"] = {
321958,
},
["Duel Me [DNT]"] = {
321960,
},
["Caricamento Balista"] = {
321962,
462613,
1214359,
1254325,
},
["Duel Me (Target) [DNT]"] = {
321963,
},
["Spirito Spezzato"] = {
321966,
1272143,
},
["Polline Sconcertante"] = {
321968,
323137,
343128,
357499,
358219,
},
["Duel Attacks [DNT]"] = {
321969,
},
["Munizioni Balistiche"] = {
321970,
},
["Holding Fae Chalice [DNT]"] = {
321972,
},
["Globi Virali"] = {
321975,
321999,
},
["Canalizzazione Animum"] = {
321980,
342262,
},
["[DNT] Back Up - Start Assault Scenario"] = {
321982,
},
["[DNT] Mograine: Barrier"] = {
321984,
},
["Fumo Accecante"] = {
321985,
321986,
321987,
},
["Carry Vase, Filled with Crystals, With Kneeling"] = {
321988,
},
["Clean Up (DNT)"] = {
321989,
343753,
},
["Trasporto Candela"] = {
321990,
333472,
344880,
},
["[DNT] Channel Anima (Shield)"] = {
321991,
},
["Presenza Ipotermica"] = {
321995,
},
["Magic Show [DNT]"] = {
321996,
},
["Magic Show: Visuals [DNT]"] = {
321998,
},
["Ombre Rianimate"] = {
322000,
322002,
322004,
322014,
322063,
329080,
},
["Camuffamento: Rattofauce"] = {
322006,
},
["[DNT] Crystal Amplify Tracking Aura"] = {
322007,
},
["[DNT] Ping Kleia"] = {
322348,
331776,
},
["[DNT] Remove a Stack of Crystal Amplifier Tracking Aura"] = {
322008,
},
["[DNT] Crystal Amplifier Ping"] = {
322009,
},
["[DNT] Generic - Flying Kyrian Channel Omni With Area"] = {
322011,
},
["[DNT] Kill Summoners"] = {
322012,
},
["Frenesia Sfuggente"] = {
322013,
},
["Esorcismi Potenziati"] = {
322015,
},
["[DNT] Kel'Thuzad Summon Bone Guard"] = {
322016,
},
["[DNT] Bat Vehicle"] = {
322017,
},
["Cancel Storm (DNT)"] = {
322018,
},
["Blue Slime Pool Cosmetic Visual"] = {
322019,
},
["Red Slime Pool Cosmetic Visual"] = {
322020,
},
["Tè di Tubbins"] = {
322021,
},
["Decreto del Campione"] = {
322023,
322054,
},
["Dente del Segugio d'Ombra"] = {
322024,
},
["Baratro dell'Odio"] = {
322025,
},
["Baluardo Tagliente"] = {
322026,
},
["Stendardo di Guerra di Zovaal"] = {
322027,
},
["Lama Propellente"] = {
322028,
},
["Ventaglio di Spade Lunghe"] = {
322029,
},
["Cuore dell'Uragano"] = {
322030,
329122,
},
["Suole Macchiate"] = {
322031,
322081,
},
["Inerzia Infuocata"] = {
322032,
329316,
},
["Cavalletta Essiccata"] = {
322033,
},
["Pietra della Cittadella Immobile"] = {
322034,
},
["Comando della Pleonexia"] = {
322035,
329165,
},
["Cote Macchiata di Sangue"] = {
322036,
},
["Millanteria di Victor"] = {
322037,
},
["Carpaccio Succulento"] = {
322038,
},
["Coltello Graffiato"] = {
322039,
322084,
},
["Calice dei Passolungo"] = {
322040,
},
["Treccia del Velocista"] = {
322041,
},
["Visore Spazzato dal Vento"] = {
322042,
},
["Sottogola Risonanti"] = {
322043,
322091,
},
["Corno da Guerra del Mastodonte"] = {
322044,
},
["Sguardo Intimidatorio"] = {
322045,
},
["Granulorabbia"] = {
322046,
},
["Paranocche d'Ottone del Combattente"] = {
322047,
},
["Sigillo della Furia Incessante"] = {
322048,
},
["Amuleto del Furore"] = {
322049,
},
["Marchio del Masochismo"] = {
322050,
},
["Risolutezza del Signore della Guerra"] = {
322051,
},
["Intimidatore del Signore delle Lame"] = {
322052,
},
["Teiera di Tubbins"] = {
322057,
},
["Offerta di Tè"] = {
322061,
322733,
336677,
336680,
336688,
},
["Living Shadows (Permanent) [DNT]"] = {
322066,
},
["No Free Hands [DNT]"] = {
322067,
},
["Placeholder Scene"] = {
322068,
333164,
377239,
},
["[DNT] Countess to Crypt Teleport"] = {
322083,
},
["Azzeramento Aure"] = {
322085,
},
["Colore Barra della Potenza"] = {
322086,
383684,
406308,
442460,
442461,
442462,
442463,
},
["Gelo dell'Aldilà"] = {
322087,
322088,
},
["[DNT] Pelagos Vehicle"] = {
322089,
329048,
345562,
},
["[DNT] Grubby Vehicle"] = {
322090,
},
["Evocazione: Thales"] = {
322094,
},
["Aiuto Thales"] = {
322095,
},
["Nel Ruolo di N'zoth"] = {
322096,
},
["Tocco della Morte Migliorato"] = {
322113,
},
["Promessa della Luce"] = {
322115,
},
["Invocazione: Yu'lon, la Serpe di Giada"] = {
322118,
331644,
358521,
},
["Percorso"] = {
322121,
322122,
431844,
},
["Possesso Ragnatela dell'Anima"] = {
322123,
},
["Consegna Missiva"] = {
322124,
},
["Missiva Rubata"] = {
322125,
},
["[DNT] Flight Test"] = {
322126,
},
["Tessitura d'Animum"] = {
322130,
322132,
},
["Frenesia d'Animum"] = {
322135,
},
["Pinzate Devastanti"] = {
322139,
},
["Schianto Turbante"] = {
322141,
},
["Lama dell'Animum"] = {
322146,
},
["Digestori Gormini"] = {
322148,
322322,
},
["Kill Credit: Stolen Missives delivered"] = {
322152,
},
["Cancellazione Oggetti"] = {
322153,
323770,
},
["Folgore della Catastecca"] = {
322154,
},
["Sentieri dell'Animum"] = {
322155,
322182,
322183,
322187,
322242,
322243,
322244,
322246,
322248,
322258,
322260,
322261,
322263,
322267,
322268,
322269,
322270,
322275,
322276,
322286,
322287,
322288,
322289,
322293,
322294,
322297,
322298,
322303,
322305,
322307,
322308,
322309,
322316,
322317,
322318,
322319,
322327,
322328,
322329,
322330,
322333,
322336,
322338,
322339,
322341,
},
["Sfiducia Crescente"] = {
322169,
322207,
322212,
342480,
342481,
},
["Select: VIP 4 [DNT]"] = {
322180,
},
["Unselect: VIP 4 [DNT]"] = {
322181,
},
["Unselect: VIP 5 [DNT]"] = {
322184,
},
["Select: VIP 5 [DNT]"] = {
322185,
},
["Unselect: VIP 6 [DNT]"] = {
322186,
},
["Select: VIP 6 [DNT]"] = {
322188,
},
["Unselect: VIP 7 [DNT]"] = {
322189,
},
["Select: VIP 7 [DNT]"] = {
322190,
},
["Unselect: VIP 8 [DNT]"] = {
322191,
},
["Select: VIP 8 [DNT]"] = {
322192,
},
["Giavellotto Caricato"] = {
322193,
325359,
327135,
337484,
338352,
342969,
342970,
},
["Unselect: VIP 9 [DNT]"] = {
322194,
},
["Select: VIP 9 [DNT]"] = {
322195,
},
["Unselect: VIP 10 [DNT]"] = {
322196,
},
["Select: VIP 10 [DNT]"] = {
322197,
},
["Select: VIP 11 [DNT]"] = {
322198,
},
["Unselect: VIP 11 [DNT]"] = {
322199,
},
["Select: VIP 12 [DNT]"] = {
322200,
},
["Unselect: VIP 12 [DNT]"] = {
322201,
},
["Select: VIP 13 [DNT]"] = {
322203,
},
["Unselect: VIP 13 [DNT]"] = {
322204,
},
["Select: VIP 14 [DNT]"] = {
322205,
},
["Unselect: VIP 14 [DNT]"] = {
322206,
},
["Select: VIP 15 [DNT]"] = {
322208,
},
["Unselect: VIP 15 [DNT]"] = {
322209,
},
["Lancia del Coraggio"] = {
322215,
327501,
327504,
327527,
},
["9.0 Trasporto Armatura di Maldraxxus"] = {
322217,
333395,
},
["Lancio Armatura"] = {
322221,
322235,
},
["Sit Ground/Use Standing Channel"] = {
322222,
},
["Bussola dell'Animum"] = {
322225,
},
["Spinta Carriola Vuota"] = {
322226,
},
["[REUSE ME] [MTMM]"] = {
322228,
},
["In Testa!"] = {
322229,
},
["Dictate to Floating Scroll [DNT]"] = {
322230,
},
["Pioggia Infetta"] = {
322232,
331399,
},
["Carry Bundle of Letters [DNT]"] = {
322234,
326993,
},
["Tocco della Poltiglia"] = {
322236,
322239,
322240,
322311,
322313,
331460,
},
["Seguito dai Due Factotum"] = {
322238,
330563,
},
["Globo della Diffidenza Mirata"] = {
322250,
},
["Fissazione Letale"] = {
322253,
},
["Crescita Fibrosa"] = {
322254,
322272,
322290,
331531,
},
["Eruzione Letale"] = {
322256,
},
["Raggio della Crescita Fibrosa"] = {
322257,
},
["Controllo Costrutto"] = {
322259,
322273,
322440,
},
["Unghiata Disperata"] = {
322271,
},
["Assalto Valoroso"] = {
322281,
},
["In Gara!"] = {
322291,
},
["Possesso Cuore Arboreo"] = {
322295,
332408,
344488,
},
["Molto Ben Riposato"] = {
322296,
},
["Cosmetic - Kyrian Gurney"] = {
322300,
},
["Pozione dell'Animum Sacrificale"] = {
322301,
322302,
},
["Renathal e la Curatrice"] = {
322310,
},
["Dipinto di Nero"] = {
322314,
},
["Ping Summons 01"] = {
322315,
},
["Tracciatore Cadaveri"] = {
322320,
333871,
},
["Randomize Guests [DNT]"] = {
322321,
},
["Ping Summons 02"] = {
322323,
},
["Animum Sacrificale"] = {
322324,
},
["Posizionamento Bocciolo d'Animum"] = {
322325,
},
["Cosmetic - Anima Bloom"] = {
322342,
},
["Rilascio Animum"] = {
322343,
328858,
},
["[DNT] Ping Herculon"] = {
322344,
},
["[DNT] Area Kill Credit"] = {
322345,
325645,
1330704,
},
["Corsa delle Carriole"] = {
322347,
337338,
},
["[DNT] Periodic Dummy Ping + Threat Mod"] = {
322349,
353080,
},
["[DNT] AOE Taunt"] = {
322351,
353085,
1226154,
},
["FX Test Enchant - High"] = {
322354,
},
["Bile Rancida"] = {
322356,
342026,
342088,
342093,
342103,
},
["Sforzo Ardente"] = {
322358,
},
["Supporto Aereo"] = {
322363,
322426,
322428,
322430,
322435,
322452,
335843,
337985,
},
["Catapulta di Fuoco"] = {
322367,
},
["Assalto Devoto"] = {
322370,
},
["Select: Decoration 1 [DNT]"] = {
322377,
},
["Unselect: Decoration 1 [DNT]"] = {
322378,
},
["Select: Decoration 2 [DNT]"] = {
322379,
},
["Unselect: Decoration 2 [DNT]"] = {
322380,
},
["Unselect: Decoration 3 [DNT]"] = {
322381,
},
["Select: Decoration 3 [DNT]"] = {
322382,
},
["Unselect: Decoration 4 [DNT]"] = {
322383,
},
["Select: Decoration 4 [DNT]"] = {
322384,
},
["Select: Entertainment 1 [DNT]"] = {
322385,
},
["Unselect: Entertainment 1 [DNT]"] = {
322386,
},
["Select: Entertainment 2 [DNT]"] = {
322387,
},
["Unselect: Entertainment 2 [DNT]"] = {
322388,
},
["Select: Entertainment 3 [DNT]"] = {
322389,
},
["Unselect: Entertainment 3 [DNT]"] = {
322390,
},
["Unselect: Entertainment 4 [DNT]"] = {
322391,
},
["Select: Entertainment 4 [DNT]"] = {
322392,
},
["Select: Refreshment 1 [DNT]"] = {
322393,
},
["Unselect: Refreshment 1 [DNT]"] = {
322394,
},
["Select: Refreshment 2 [DNT]"] = {
322395,
},
["Unselect: Refreshment 2 [DNT]"] = {
322396,
},
["Select: Refreshment 3 [DNT]"] = {
322397,
},
["Unselect: Refreshment 3 [DNT]"] = {
322398,
},
["Select: Refreshment 4 [DNT]"] = {
322399,
},
["Unselect: Refreshment 4 [DNT]"] = {
322400,
},
["Select: Security 1 [DNT]"] = {
322401,
},
["Unselect: Security 1 [DNT]"] = {
322402,
},
["Select: Security 2 [DNT]"] = {
322403,
},
["Unselect: Security 2 [DNT]"] = {
322404,
},
["Select: Security 3 [DNT]"] = {
322405,
},
["Unselect: Security 3 [DNT]"] = {
322407,
},
["Select: Security 4 [DNT]"] = {
322408,
},
["Unselect: Security 4 [DNT]"] = {
322409,
},
["Corsa completata"] = {
322412,
},
["Frattura Rocciosa"] = {
322416,
322417,
322418,
328170,
},
["Captured Glimmerfly - Maintain Cosmetic Visuals"] = {
322419,
},
["Evocazione: Devoto"] = {
322424,
322466,
322467,
},
["Livello dell'Animum"] = {
322425,
327058,
327065,
},
["Taglio Squartante"] = {
322429,
375919,
388911,
388912,
},
["Rifiuto dell'Animum"] = {
322465,
},
["Ebollizioni Crescenti"] = {
322468,
322469,
},
["[DNT] Display Color Override"] = {
322472,
},
["Schianto della Piaga"] = {
322473,
322474,
322475,
322479,
322480,
322481,
322482,
322483,
322484,
322485,
331289,
331290,
333941,
339195,
},
["Start Plague Crash Phase"] = {
322477,
},
["Emersione Pozza di Poltiglia"] = {
322489,
},
["Floor Scene"] = {
322498,
322528,
322529,
322531,
322532,
322533,
322534,
322536,
324414,
328783,
},
["Infezione!"] = {
322500,
333394,
},
["Fenditura dell'Animum"] = {
322504,
322511,
322520,
322543,
322549,
322575,
322707,
322742,
322935,
341988,
341991,
341995,
347723,
349972,
350232,
350738,
350754,
351287,
352362,
352363,
352406,
352409,
352410,
352480,
352481,
352482,
354185,
354285,
},
["Peccato Concentrato"] = {
322506,
},
["Birra Celestiale"] = {
322507,
425965,
},
["A Sinistra"] = {
322508,
},
["A Destra"] = {
322509,
},
["Birra Celestiale Migliorata"] = {
322510,
},
["Aura del Bombardamento"] = {
322513,
},
["Spargimento d'Animum"] = {
322526,
326263,
326278,
326281,
},
["Scudo Insaziabile"] = {
322527,
},
["Raggio di Luce Riflessa"] = {
322530,
},
["Aura d'Interruzione Consunzione"] = {
322535,
},
["Queen's Audience Chamber Taxi Up"] = {
322539,
322586,
},
["Estrazione Potenza"] = {
322541,
},
["Queen's Audience Chamber Taxi Down"] = {
322542,
322666,
},
["Incubazione Accelerata"] = {
322550,
322551,
},
["Specchio Allineante"] = {
322553,
},
["Azzeramento Esca per Gormini"] = {
322556,
343975,
345614,
},
["[DNT] General Trigger 77"] = {
322559,
},
["Mano di Thros"] = {
322569,
322576,
},
["Ossessione sul Marchio della Preda"] = {
322572,
},
["Condensazione Manifestazione"] = {
322573,
322574,
},
["Effetti di Luce"] = {
322582,
},
["Richiamo Elisio"] = {
322584,
},
["Pettorale Corazzato di Ombracciaio"] = {
322587,
},
["Calzari di Ombracciaio"] = {
322588,
},
["Guanti Lunghi di Ombracciaio"] = {
322589,
},
["Elmo di Ombracciaio"] = {
322590,
},
["Gambiere Rinforzate di Ombracciaio"] = {
322591,
},
["Paraspalle di Ombracciaio"] = {
322593,
},
["Cintura Foderata di Ombracciaio"] = {
322594,
},
["Bracciali Foderati di Ombracciaio"] = {
322595,
},
["Vincolo Mentale"] = {
322614,
322648,
322649,
331172,
331432,
419956,
},
["Echi dell'Odio"] = {
322650,
322661,
322760,
},
["Espulsione Acida"] = {
322651,
322654,
322655,
322658,
322706,
322709,
1313531,
},
["Azzeramento Variabile Danni Periodici"] = {
322656,
},
["Lancio Coraggioso"] = {
322659,
},
["[DNT] Placeholder RTC: Sin'dane Confrontation"] = {
322660,
},
["Potenza Vincolata"] = {
322664,
326122,
},
["Effetto Evocato"] = {
322667,
},
["[DNT] Kel'Thuzad Ping"] = {
322668,
},
["Nel Ruolo di Jaina"] = {
322669,
},
["[DNT] Player Too Close"] = {
322671,
},
["[DNT] Extreme Anima Removal"] = {
322672,
},
["[DNT] Placeholder RTC: Sin'dane Moment"] = {
322673,
333614,
},
["Nel Ruolo del Capitano degli Zandalari"] = {
322674,
},
["Jaina ongoing [DNT]"] = {
322677,
},
["Fake Jaina Credit [DNT]"] = {
322678,
},
["Cancel Jaina Exclusion Aura [DNT]"] = {
322679,
},
["Stun [DNT]"] = {
322680,
},
["Cancel Blizzard [DNT]"] = {
322687,
},
["Evocazione: Puntatore Laser"] = {
322688,
},
["Folgore dell'Animum"] = {
322689,
322690,
},
["Quest Aura Removal"] = {
322691,
378401,
},
["Cancel Chained (DNT)"] = {
322699,
},
["[DNT] Maw Trip: Raid Warning"] = {
322701,
},
["Spauracchio Spettrale"] = {
322702,
322710,
},
["Giustizia di Mograine"] = {
322704,
322705,
},
["Luce del Peccato Rifratta"] = {
322711,
322913,
322918,
323006,
324044,
337929,
},
["Persecuzione alle Spalle"] = {
322713,
},
["Volo con Xandria"] = {
322714,
325221,
334761,
351962,
352198,
},
["Fracassamento di Cose"] = {
322715,
},
["Sintonizzato col Santuario"] = {
322717,
},
["Invigorimento del Bosco"] = {
322721,
342937,
},
["Adjust World State: Bonus Happiness (JDA)"] = {
322728,
},
["Confuso"] = {
322737,
405869,
1217685,
1271277,
1302282,
1306667,
1317497,
},
["Varco di Zolramus"] = {
322738,
322741,
334907,
},
["Carica del Sogno"] = {
322745,
322752,
322765,
322769,
322770,
338800,
345462,
},
["Scorta"] = {
322755,
431848,
},
["Ira di Zolramus"] = {
322756,
322757,
323344,
},
["Pietra del Peccato Minore"] = {
322764,
322970,
},
["Raffica Fervente"] = {
322768,
322772,
322780,
},
["Barcollo!"] = {
322779,
342745,
},
["Scala 90-100%"] = {
322791,
345408,
372691,
},
["Unlock Ember Court [DNT]"] = {
322794,
},
["Ganci per Carne"] = {
322795,
},
["Squarcio Maligno"] = {
322796,
327814,
331415,
339163,
},
["+10 Competenza in Scuoiatura"] = {
322799,
},
["Annullamento Colore Barra dell'Energia (Rosso)"] = {
322800,
335561,
},
["Guinzaglio con Gancio Appeso"] = {
322804,
},
["Eruzione Putrida"] = {
322805,
},
["Dreaming Charge - Knockback Self"] = {
322807,
},
["Accensione Candele"] = {
322809,
},
["Shadowlands Scaling Aura"] = {
322810,
},
["Seme dell'Abisso"] = {
322814,
322815,
335817,
},
["Summon Fire Elemental [DNT]"] = {
322820,
333628,
},
["Costrizione Aerea"] = {
322821,
},
["Rabbia del Cercatore"] = {
322822,
322987,
},
["Pendente di Vilnato"] = {
322824,
326467,
},
["Torcia di Vilnato"] = {
322825,
},
["Scudo di Vilnato"] = {
322826,
},
["Lame d'Ossa Ben Levigate"] = {
322827,
},
["Stranezza di Vetro Demoniaco"] = {
322828,
},
["Fasce della Furia"] = {
322829,
323076,
},
["Fiasca del Predatore Oscuro"] = {
322830,
323115,
},
["Iride Ectoplasmico"] = {
322831,
323153,
},
["Medaglione Lumenero"] = {
322832,
},
["Scudo della Furia Incessante"] = {
322833,
323220,
352138,
352139,
},
["Zoccolo Rabbioso"] = {
322834,
},
["Marchio degli Ogre"] = {
322835,
326486,
},
["Sigillo Mutevole"] = {
322836,
},
["Occhio Cadaverico"] = {
322837,
326502,
},
["Alafrenetica"] = {
322838,
348338,
},
["Alalesta"] = {
322839,
324917,
},
["Alaforte"] = {
322840,
},
["Alafuriosa"] = {
322841,
324919,
},
["Catene dell'Oltretomba"] = {
322842,
},
["Cappio Puntuto del Tormentatore"] = {
322843,
},
["Benda del Focus"] = {
322844,
326510,
},
["Spina Centracuori"] = {
322845,
326553,
},
["Zannafauce Risonante"] = {
322846,
326558,
},
["Esca Torva"] = {
322847,
},
["Flusso del Rogo"] = {
322848,
},
["Pettorina del Divoramana"] = {
322849,
326559,
},
["Pietra del Volteggio"] = {
322850,
},
["Laceratore d'Anime di Zovaal"] = {
322851,
326581,
},
["Pelle Cinerea"] = {
322852,
322997,
},
["Sacchetto del Predatore"] = {
322853,
},
["Fascia del Predatore"] = {
322854,
},
["Feticcio Ectoplasmico"] = {
322855,
},
["Arte del Corteo Infinito"] = {
322856,
},
["Sigillo del Predatore di Bestie"] = {
322857,
331186,
},
["Fasce del Predatore di Bestie"] = {
322858,
},
["Mocassini dell'Ascesa"] = {
322859,
},
["Anello con Scheggia d'Odio"] = {
322860,
331357,
331362,
331363,
},
["Flauto di Skoldus"] = {
322861,
},
["Carne Essiccata del Mangiatore di Anime"] = {
322862,
},
["Collare d'Ossa"] = {
322863,
},
["Flauto di Skoldus Intatto"] = {
322864,
},
["Borsa del Tiro Accurato"] = {
322865,
331365,
331366,
350350,
},
["Razioni dell'Acrobata"] = {
322866,
331179,
},
["Visione dell'Acrobata"] = {
322867,
},
["Ramponi Cadaverici"] = {
322868,
331187,
331188,
348662,
},
["Rasoio dell'Acrobata"] = {
322869,
331369,
},
["Femore di Felino"] = {
322870,
331193,
},
["Venti Incisi"] = {
322872,
},
["Sigillo di Squame"] = {
322873,
},
["Cimiero delle Tartarughe"] = {
322874,
331300,
},
["Emblema dell'Euforia"] = {
322875,
331190,
},
["Bende di Pellebrada"] = {
322876,
},
["Barbigli di Permagelo"] = {
322877,
},
["Determinazione dell'Intrappolatore"] = {
322878,
331283,
331284,
},
["Salsa Appetitosa"] = {
322880,
},
["Stratagemma Vile"] = {
322881,
331355,
331356,
336747,
336748,
364469,
},
["Carne Disfacente"] = {
322883,
322884,
322886,
322887,
323309,
323311,
323312,
},
["[DNT] Teleport Player"] = {
322885,
325269,
328057,
},
["Disfacimento Carne"] = {
322888,
},
["Trasporto Acqua Infusa d'Animum"] = {
322889,
},
["[DNT] Summon Captive"] = {
322894,
},
["Burrasca delle Tenebre"] = {
322895,
322898,
322903,
322969,
322976,
323891,
324103,
324104,
},
["Teletrasporto Speculare: Esterno di Oblio del Peccato"] = {
322896,
},
["Teletrasporto Speculare: Interno di Oblio del Peccato"] = {
322897,
},
["Autolevel (DNT)"] = {
322899,
},
["Richiamo Larva di Gormino"] = {
322905,
322909,
},
["\"Aiuto\""] = {
322906,
},
["[DNT] Lich Name Randomization"] = {
322911,
},
["[DNT] Kill Barriers"] = {
322912,
},
["Ossessione su Kaal"] = {
322914,
},
["Nascosto dalla Perforazione"] = {
322916,
322919,
322957,
},
["Immersione Polvere"] = {
322920,
},
["Lancia dell'Arconte"] = {
322921,
322923,
322924,
322958,
322959,
322962,
322966,
328417,
330480,
330483,
333773,
333774,
333775,
351488,
352719,
352720,
},
["Ember Court - Scenario - Tutorial: Queue Solo [DNT]"] = {
322925,
},
["Contusione Sgretolante"] = {
322936,
1235214,
1245784,
1245788,
1245789,
},
["Ritorno al Carro"] = {
322937,
},
["Runa d'Animum"] = {
322940,
323002,
323050,
338803,
340731,
340732,
340740,
345463,
},
["Ospite d'Onore"] = {
322955,
399316,
},
["Sia Fatta la Luce"] = {
322956,
},
["Birra Fortificante: Determinazione"] = {
322960,
},
["Cilindro dell'Ora del Tè"] = {
322964,
322971,
322973,
},
["Countdown to Gust of Wind [DNT]"] = {
322975,
},
["Visioni di Luce del Peccato"] = {
322977,
322982,
339237,
},
["[DNT] Summon Bell"] = {
322979,
},
["Sputo Acre"] = {
322980,
362480,
445830,
},
["[DNT] Area Trigger Aura on Summon"] = {
322981,
},
["Campana Tubolare della Purezza"] = {
322983,
323054,
},
["[DNT] Ping Chime: Minus Mob"] = {
322986,
},
["Raggio dei Kyrian Giurafauce"] = {
322988,
},
["Inseguimento della Serenità"] = {
322989,
},
["[DNT] Ping Chime: Normal Mob"] = {
322990,
},
["[DNT] Ping Chime: Lt. Mob"] = {
322992,
},
["[DNT] Ping Chime: Elite Mob"] = {
322994,
},
["Pietra del Peccato Emergente"] = {
322998,
},
["Schegge di Vetro"] = {
323001,
},
["Perso nei Pensieri"] = {
323004,
325010,
468122,
1293351,
},
["Discussione sui Gusti del Tè"] = {
323005,
325015,
},
["Piacere dell'Aroma"] = {
323007,
325016,
},
["Vincolato dal Vuoto"] = {
323008,
},
["Esplosione d'Animum"] = {
323011,
323060,
327274,
327275,
},
["Scudo dell'Animum"] = {
323013,
333874,
},
["Bruciatura Sacra"] = {
323017,
323018,
},
["[DNT] On Mob Death"] = {
323027,
},
["Potenza del Carceriere"] = {
323028,
323032,
323045,
323324,
323331,
},
["Hold Candles [DNT]"] = {
323030,
},
["Veleno Debilitante Veemente"] = {
323033,
},
["Evocazione: Demonio Formale"] = {
323034,
345856,
},
["Maggiordomo Demonio Formale"] = {
323035,
345857,
},
["Puntali con Lame"] = {
323037,
},
["Add Advert to Boot the Beaut [DNT]"] = {
323039,
323040,
323041,
323042,
},
["[DNT] Painted Light Red"] = {
323047,
},
["Update Spawns (Random) [DNT]"] = {
323049,
},
["Impact: EmoteTalk [DNT]"] = {
323053,
},
["Ira del Droman"] = {
323059,
},
["L'Arconte"] = {
323061,
},
["Luce Condensata"] = {
323062,
},
["Hanging Hook Leash Prevention Aura"] = {
323063,
},
["Cancel Hanging Hook Leash Prevention Aura"] = {
323065,
},
["Reticolo di Comando Attivato"] = {
323066,
},
["Luce della Benedizione"] = {
323070,
},
["Lista degli Ospiti"] = {
323073,
},
["Solvente Instabile"] = {
323074,
336093,
},
["Risonanza Malefica"] = {
323075,
323092,
323096,
323112,
323113,
},
["[DNT] Painted Light Green"] = {
323077,
},
["[DNT] Painted Light Purple"] = {
323078,
},
["Portachiavi di Kevin"] = {
323079,
323427,
},
["Animum Grezzo"] = {
323080,
330683,
336562,
},
["Poltiglia Purificante della Piaga"] = {
323081,
323476,
323478,
},
["Summon Maldracite Laser - Aura"] = {
323087,
},
["Frammento di Vita"] = {
323088,
323100,
323958,
345496,
345505,
},
["Viaggio con Blup"] = {
323089,
},
["Attacco Preventivo di Piaghetto"] = {
323090,
323416,
},
["Rivestimento Antiattrito di Melm"] = {
323091,
323385,
323536,
},
["Evocazione: Cristallo di Maldracite"] = {
323093,
},
["[DNT] Missile"] = {
323094,
323099,
342221,
420489,
421585,
421586,
421588,
},
["Forma Definitiva"] = {
323095,
323524,
},
["Staffetta di Rocce"] = {
323101,
},
["Summon Maldracite Laser - Aura - Cancel"] = {
323102,
},
["Volo con Xandria: Necropoli"] = {
323103,
},
["Dono dell'Arconte"] = {
323104,
345474,
345484,
345485,
345502,
345537,
345538,
},
["Collisione Telecinetica"] = {
323116,
323124,
323126,
323222,
323223,
1252635,
},
["Volo Oscuro"] = {
323117,
323227,
323260,
323337,
324755,
324757,
338627,
338930,
338944,
338951,
339011,
339020,
339798,
339805,
339994,
340114,
340122,
340434,
343494,
343495,
353151,
},
["[DNT] Zone Aura: Unempowered Bell"] = {
323119,
},
["[DNT] Zone Aura: Empowered Bell"] = {
323120,
},
["Campana Tubolare della Purezza Potenziata"] = {
323121,
},
["Barra dell'Energia di Assalto Perfido"] = {
323122,
},
["Tempesta di Stelle d'Animum"] = {
323123,
323133,
323136,
323576,
345493,
345498,
345503,
345504,
},
["Barra dell'Energia del Boss Abominio"] = {
323125,
},
["Tono Puro"] = {
323127,
323128,
323132,
},
["Repulsione Telecinetica"] = {
323129,
323134,
323135,
},
["Disciplina delle Forze"] = {
323138,
},
["Bewildering Pollen (Lockout Aura)"] = {
323145,
},
["[DNT] Ping Alexandros and Xandria to Fight Antolyte"] = {
323147,
},
["Sbudellamento dell'Animum"] = {
323155,
323157,
},
["Sabotaggio Amaro"] = {
323159,
323207,
},
["Accusato"] = {
323162,
},
["Lighting Kit 1"] = {
323165,
},
["Infusione Catalizzatore"] = {
323169,
324624,
},
["Giudizio: Orgoglio"] = {
323170,
},
["Right Answer [DNT]"] = {
323172,
},
["Potenza del Laser di Maldracite"] = {
323175,
},
["[DNT] General Trigger 6 - Distract"] = {
323176,
},
["Lacrime della Foresta"] = {
323177,
323187,
323197,
323202,
323203,
323263,
},
["Giudizio: Offesa"] = {
323179,
},
["Giudizio: Codardia"] = {
323181,
},
["Giudizio: Avidità"] = {
323183,
},
["Giudizio: Ipocrisia"] = {
323185,
},
["Cancel: Accused Aura [DNT]"] = {
323196,
},
["[DNT] Crystal Ping"] = {
323200,
},
["Do Not Give Attribute Credit [DNT]"] = {
323204,
},
["Wrong Answer [DNT]"] = {
323205,
},
["Parasol - Venthyr Female [DNT]"] = {
323206,
},
["Beneficio: Acqua Infusa d'Animum"] = {
323208,
},
["Aura Cast Unit Test"] = {
323214,
323219,
},
["Rinnovo dell'Animum"] = {
323229,
323394,
323395,
323400,
338802,
},
["Sofferenza Scatenata"] = {
323230,
323232,
323236,
354114,
1236954,
1236955,
1236956,
1237687,
},
["Periodic: Cast Missile (Ember Court) [DNT]"] = {
323233,
},
["Missile: Summon Manifestation (Ember Court) [DNT]"] = {
323234,
},
["Summon Manifestation (Ember Court) [DNT]"] = {
323235,
},
["Pozzanghera d'Animum"] = {
323250,
},
["Beneficio: Corona dell'Onore"] = {
323289,
},
["Beneficio: Guardaroba Stregato"] = {
323290,
},
["Beneficio: Funghi Vincolanti"] = {
323291,
},
["Beneficio: Campana del Raduno"] = {
323293,
},
["Beneficio: Teiera Fortunata di Tubbins"] = {
323294,
},
["Beneficio: Osso di Ossoduro"] = {
323295,
},
["Beneficio: Festa nella Pozza dei Dragatori"] = {
323296,
},
["Beneficio: Beneficio 9"] = {
323297,
},
["Beneficio: Permesso di Correre"] = {
323298,
},
["Beneficio: Beneficio 11"] = {
323299,
},
["Beneficio: Beneficio 14"] = {
323300,
},
["Beneficio: Beneficio 13"] = {
323301,
},
["Beneficio: Beneficio 12"] = {
323302,
},
["Beneficio: Beneficio 15"] = {
323303,
},
["Volo con Xandria: Tempio del Coraggio"] = {
323306,
},
["Upgrade Catalyst To Rare (temp name)"] = {
323310,
},
["[DNT] Necro Ping"] = {
323314,
329816,
},
["[DNT] General Trigger 7 - Get Brush"] = {
323321,
},
["FX Test Enchant - Low"] = {
323326,
},
["Colpo Pestacarne del Gancio per Carne"] = {
323327,
332629,
},
["Possesso Macigno"] = {
323335,
},
["[DNT] Spider Ping"] = {
323338,
328119,
},
["Temel!"] = {
323339,
323340,
},
["Oscurità Rampicante"] = {
323347,
323365,
323378,
419670,
419671,
},
["Sentenza di Xandria"] = {
323366,
323403,
},
["Ira di Xandria"] = {
323367,
},
["Prova di Torgast"] = {
323369,
323817,
323818,
324132,
},
["Ghost Shadowy Visual"] = {
323370,
},
["[DNT] Ping Questgiver"] = {
323371,
325135,
},
["Parasole \"Assolutamente Sicuro\" di Teotar"] = {
323374,
323408,
323472,
},
["[DNT] Near Training Gem"] = {
323377,
},
["[DNT] Summon Area Trigger"] = {
323379,
324962,
325576,
335369,
},
["Rilascio Peccato"] = {
323380,
323381,
328341,
},
["[DNT] Anima Pick Up Visual"] = {
323383,
},
["Impatto Raccolta d'Animum"] = {
323384,
},
["[DNT] Clean Up"] = {
323386,
338645,
422309,
422311,
1285468,
},
["Rituale della Sofferenza"] = {
323392,
323393,
323398,
323401,
323412,
323414,
328791,
328861,
328872,
328893,
335338,
335345,
343986,
},
["Voglia di Viaggiare di Blup"] = {
323396,
323399,
327186,
},
["Controllo Cure"] = {
323397,
},
["Riflesso di Colpa"] = {
323402,
},
["Messaggio Importante"] = {
323404,
},
["Frantumazione Pietra del Peccato"] = {
323405,
},
["Squarcio Frastagliato"] = {
323406,
},
["Dardo della Sofferenza"] = {
323409,
},
["Step: Start Refreshments (JDA)"] = {
323417,
},
["Marchio Inferiore della Crociata"] = {
323421,
},
["Marchio della Crociata"] = {
323422,
334208,
},
["Marchio Maggiore della Crociata"] = {
323423,
},
["Volare con un Parasole"] = {
323424,
},
["Atterraggio Poltiglia"] = {
323426,
},
["Dissoluzione Bastione"] = {
323429,
325635,
},
["Luogo Finale"] = {
323430,
},
["Consumo del Mondo"] = {
323433,
323873,
},
["Stigma dell'Orgoglio"] = {
323437,
338903,
},
["Exit Vignette"] = {
323439,
},
["Vignette Area Trigger"] = {
323440,
},
["Penalità dell'Orgoglio Nascosto"] = {
323441,
},
["Assalto Caustico"] = {
323444,
},
["Tossina dell'Animum"] = {
323446,
},
["Stile di Reldorn"] = {
323447,
323448,
},
["Handmade Parasol (Permanent) [DNT]"] = {
323449,
},
["Canalizzazione Contrasto"] = {
323451,
323452,
323512,
323513,
345159,
345160,
},
["[DNT] Moonberry Dye"] = {
323453,
},
["Visual [DNT]"] = {
323454,
324282,
396939,
404787,
405163,
405889,
406715,
409193,
409393,
409731,
409737,
409753,
409781,
409823,
409827,
410302,
410304,
410348,
410350,
411619,
411951,
411953,
412404,
412511,
413952,
416239,
422249,
422640,
433864,
433868,
454499,
463995,
464229,
470568,
471868,
472381,
472623,
474706,
474708,
1219669,
1223043,
1224016,
1224529,
1224530,
1224549,
1224648,
1226644,
1227354,
1227364,
1227374,
1231321,
1231647,
1232744,
1235124,
1243647,
1256886,
1257050,
1263162,
1265049,
1270642,
1270854,
1270878,
1270891,
1270892,
1285021,
1285023,
1287952,
},
["Caduta Lenta e Caduta Sicura"] = {
323459,
342286,
},
["Jake Test Spell [DNT]"] = {
323460,
},
["Holding Chalice [DNT]"] = {
323465,
},
["Caduta del Dragatore"] = {
323467,
},
["[DNT] Anima Impact"] = {
323469,
},
["Evocazione: Generale Draven"] = {
323475,
},
["Rituale della Sfida"] = {
323479,
},
["Salvataggio!"] = {
323484,
323487,
},
["I'm Busy [DNT]"] = {
323490,
},
["Solvente Instabile: Umanoide"] = {
323491,
},
["Effetto Mitico Bomba d'Animum"] = {
323495,
},
["Solvente Instabile: Aberrazione"] = {
323497,
},
["Solvente Instabile: Bestia"] = {
323498,
},
["Solvente Instabile: Demone"] = {
323500,
},
["Solvente Instabile: Dragoide"] = {
323502,
},
["Solvente Instabile: Elementale"] = {
323504,
},
["Solvente Instabile: Gigante"] = {
323506,
},
["Solvente Instabile: Unità Meccanica"] = {
323507,
},
["Solvente Instabile: Non Morto"] = {
323509,
323510,
},
["[DNT] Fake Combat"] = {
323522,
323532,
1263298,
1318896,
},
["[DNT] Fake Attack"] = {
323525,
323530,
323533,
323534,
1263299,
1263300,
},
["Step: Start Closing Ceremony (JDA)"] = {
323527,
},
["Entrata a Torgast"] = {
323528,
328145,
328160,
334551,
338288,
339269,
339304,
342935,
344389,
344642,
},
["Step: Start Tribute (JDA)"] = {
323529,
},
["Alfiere della Festa"] = {
323535,
},
["[DNT] Channel Anima (Ritual Crystals)"] = {
323539,
},
["Sussurro Fatato"] = {
323541,
},
["Melmoso"] = {
323542,
323543,
},
["Frenesia Vorace"] = {
323546,
323557,
337045,
355315,
},
["Statua di Bruto Litogeno"] = {
323550,
},
["Raffica di Potere"] = {
323552,
},
["Credit - Sinstone A Examined [DNT]"] = {
323555,
},
["Battaglia di Cibo!"] = {
323562,
323574,
},
["Lancio Gelatina"] = {
323563,
327880,
},
["Spruzzo Viola"] = {
323566,
1216110,
},
["Essenza Versata"] = {
323567,
323569,
332332,
332334,
},
["Spruzzo Verde"] = {
323568,
326671,
1216108,
},
["Piaga Rotolante"] = {
323572,
328031,
330098,
331922,
},
["Scena della Corte"] = {
323577,
323578,
323579,
342829,
},
["Free Hands [DNT]"] = {
323580,
},
["Specchio di Nathria"] = {
323581,
323582,
345767,
},
["Dessert Destruction [DNT]"] = {
323584,
},
["Portale della Necropoli"] = {
323585,
338899,
338900,
},
["Benedizione degli Occhi"] = {
323591,
},
["Veleno della Vedova"] = {
323592,
},
["Holding Cake [DNT]"] = {
323595,
344322,
},
["Chiave del Piano 6"] = {
323596,
},
["Processione Spettrale"] = {
323597,
323743,
},
["Chiave del Piano 11"] = {
323598,
},
["Chiave del Piano 16"] = {
323600,
},
["Chiave del Piano 21"] = {
323601,
},
["Pulizia Mani"] = {
323602,
},
["Ambrosia del Luppolo dell'Alveare"] = {
323603,
},
["Luppolo dell'Alveare"] = {
323604,
},
["Ossessione Infestante"] = {
323605,
323650,
323656,
},
["Devastazione Oscura"] = {
323608,
323681,
324170,
1304925,
1304929,
1304930,
1304945,
1304946,
1304947,
1316062,
},
["Stivaletti dell'Anima"] = {
323609,
323612,
},
["Sacrificio Incrollabile"] = {
323610,
},
["Carico del Peccato"] = {
323611,
},
["Peccato Traboccante"] = {
323613,
323635,
},
["Impulso del Baccello in Crescita nel Giardino"] = {
323616,
},
["Infusione Spirito"] = {
323617,
347873,
347875,
347876,
347877,
347878,
347879,
347880,
347881,
347882,
347883,
347884,
347885,
},
["Giardino di Selvarden Pregiato"] = {
323628,
},
["Giardino di Selvarden Raro"] = {
323630,
},
["[DNT] Consume Souls"] = {
323631,
},
["Giardino di Selvarden Epico"] = {
323632,
},
["[DNT] Eating Souls"] = {
323633,
333869,
},
["Sputo Toccato dalla Fauce"] = {
323642,
323643,
323644,
323645,
},
["Holding Mushroom 1 [DNT]"] = {
323653,
},
["Sfogo Gassoso"] = {
323655,
323661,
323664,
341694,
341695,
341696,
},
["Veleno del Massacro"] = {
323658,
323659,
323660,
323662,
},
["Incantesimi dei Kyrian"] = {
323663,
},
["Corruzione Putrida"] = {
323670,
},
["Credit - Sinstone B Examined [DNT]"] = {
323671,
},
["Credit - Sinstone C Examined [DNT]"] = {
323672,
},
["Assalti Devastanti"] = {
323675,
323676,
},
["Carne Putrida"] = {
323680,
},
["Fenditura Ghermitrice"] = {
323683,
323685,
323825,
},
["Grasping Rift Creature Cosmetics"] = {
323686,
},
["Ferite Marce"] = {
323689,
323726,
},
["Carne Contaminata"] = {
323694,
},
["Globo delle Comunicazioni"] = {
323697,
},
["Tempo Libero"] = {
323699,
},
["Ping Self: Start Work (-Attribute) [DNT]"] = {
323700,
},
["Exanimazione"] = {
323702,
323709,
},
["Tubbins's Tea (Permanent) [DNT]"] = {
323704,
},
["Baluardo Necrotico"] = {
323713,
349868,
},
["Picchiata Kyrian"] = {
323715,
323717,
332689,
332690,
332870,
332872,
},
["Polvere per Trucchi"] = {
323723,
},
["Foglie Temporali"] = {
323725,
},
["Travestimento da Luna"] = {
323729,
},
["Anim Replacement - Hover"] = {
323731,
},
["Teletrasporto Speculare: Oblio del Peccato"] = {
323738,
},
["Impatto Residuo"] = {
323739,
},
["Visione Effimera"] = {
323741,
},
["Teletrasporto Speculare: Stanza Dimenticata"] = {
323742,
},
["Chiamata al Bastione"] = {
323746,
323751,
},
["Schiacciamento Carne"] = {
323748,
},
["Ricettacolo della Redenzione"] = {
323749,
323848,
335365,
335368,
},
["Scelta Personaggio 1"] = {
323754,
},
["Vitalità dell'Anima"] = {
323755,
},
["Initial Spawns [DNT]"] = {
323756,
337266,
},
["Ritirata Strategica"] = {
323757,
323758,
},
["Carne Residua"] = {
323759,
},
["Schermaglia Eterna"] = {
323760,
323879,
323889,
},
["Vincoli Eterni"] = {
323761,
323923,
},
["Attributi Sacri"] = {
323762,
},
["Teletrasporto Speculare: Distretto delle Braci"] = {
323763,
},
["Convocazione degli Spiriti"] = {
323764,
337433,
391528,
440335,
},
["Sfida di Emeni"] = {
323766,
},
["Kill Credit: Open Battered Chest"] = {
323774,
},
["Fase: Inizio Tributo"] = {
323776,
},
["Ira Dominatrice"] = {
323778,
},
["Choking Gas Visuals"] = {
323784,
},
["Bocciolo Notturno Selvaggio"] = {
323787,
},
["Manifestazione dell'Invidia"] = {
323788,
323789,
},
["Copione di Scena"] = {
323795,
},
["Unione Polvere d'Anima"] = {
323796,
},
["Unione Schegge Sacre"] = {
323797,
},
["Tap Ping"] = {
323803,
},
["Cercatore Oscuro"] = {
323804,
},
["Stand Var 0"] = {
323805,
},
["Offuscamento Penetrante"] = {
323810,
323821,
335915,
},
["Bile Pulsante"] = {
323811,
},
["Barra di Carica dello Stratagemma Esplosivo"] = {
323812,
},
["Piercing Blur Cosmetic Shadowy Visual"] = {
323814,
},
["Barra di Energia dello Stratagemma Esplosivo"] = {
323815,
},
["Vendicatore Indegno"] = {
323816,
},
["Baluardo Eterno - Cima"] = {
323820,
},
["Melma Vorace"] = {
323826,
323843,
348448,
},
["Infused - TESTING VISUALS"] = {
323830,
},
["Dannato"] = {
323833,
323834,
},
["Risveglio dei Dannati"] = {
323835,
323837,
},
["Spargimento Polvere da Sparo"] = {
323836,
},
["Apertura Porta Fosca"] = {
323839,
323844,
},
["Scatto Maligno"] = {
323845,
323846,
323880,
},
["Neutralizzazione Catalizzatore"] = {
323847,
},
["Soul Cosmetics"] = {
323850,
},
["Impulso dall'Aldilà"] = {
323852,
323853,
},
["Parola di Nathria"] = {
323858,
323859,
},
["Rintanamento Virulento"] = {
323860,
323861,
},
["Borsa di Piaga di Marileth"] = {
323866,
323870,
},
["Aura della Forgia"] = {
323868,
},
["Spotlight Cosmetic"] = {
323869,
},
["Play Scene (DNT)"] = {
323872,
324492,
344999,
346561,
346600,
406718,
456357,
},
["Credit - Ingredient A Mixed [DNT]"] = {
323874,
},
["Credit - Compelled Venthyr Resolved [DNT]"] = {
323875,
},
["Avvelenamento Bottiglia"] = {
323876,
},
["Laser Estremo Eco"] = {
323877,
323895,
323900,
323903,
323992,
324011,
324047,
},
["Copertura di Nebbia"] = {
323881,
323888,
},
["Disintegrazione Anima"] = {
323882,
323890,
323994,
325114,
325115,
325116,
},
["Potatura Siepi"] = {
323883,
323886,
325465,
},
["Mojo Maggiore di Bwonsamdi"] = {
323884,
},
["Credit - Poison Ready [DNT]"] = {
323887,
},
["Anima della Fauce"] = {
323906,
346798,
},
["Osso Intarsiato di Rune"] = {
323911,
324358,
},
["Teletrasporto: Seggio del Primus"] = {
323912,
324272,
338624,
345729,
},
["Carne Sussultante"] = {
323913,
},
["Fildilama"] = {
323914,
},
["Stabilità del Giudicato"] = {
323915,
},
["Emissione Solforica"] = {
323916,
324263,
347684,
},
["Lista Nera"] = {
323917,
},
["Dita Cartilaginee"] = {
323918,
324463,
},
["Masticatori Digrignati"] = {
323919,
324242,
},
["Avvertimento Avanzato"] = {
323920,
},
["Pelle Magnifica di Emeni"] = {
323921,
328210,
},
["Litogeno con Recipiente d'Animum"] = {
323922,
},
["Giavellotto Perforatore di Ali"] = {
323925,
},
["Turbinombra"] = {
323927,
323928,
324072,
324108,
348749,
},
["Teletrasporto: Giardino di Selvarden"] = {
323933,
324002,
},
["Recupero Arma"] = {
323937,
323955,
323956,
},
["Tracciatore Missione Indaco"] = {
323939,
},
["Tracciatore Missione Calix"] = {
323942,
},
["Tracciatore Missione Segh"] = {
323948,
},
["Tracciatore Missione Moriaz"] = {
323949,
},
["Rimozione Testa"] = {
323959,
323963,
344247,
344249,
345574,
345575,
345576,
},
["Sparizione Eletta"] = {
323960,
},
["Resistenza al Controllo"] = {
323966,
},
["Interruzione Controllo"] = {
323968,
441709,
470110,
},
["Casa della Morte"] = {
323970,
},
["Rianimazione sul Posto"] = {
323974,
},
["[DNT] Kill Credit: Colossus"] = {
323975,
},
["[DNT] Kill Credit: Goliath 02"] = {
323976,
},
["In Between Tunnel/Weather"] = {
323977,
343644,
},
["[DNT] Kill Credit: Goliath 01"] = {
323979,
},
["Connessione Vitale"] = {
323981,
323983,
323984,
},
["[DNT] Cancel Barrel Aura"] = {
323985,
},
["Flusso Rinvigorente"] = {
323987,
325025,
},
["Presenza Inquieta"] = {
323989,
323990,
},
["Morte di un Progenitore"] = {
323995,
},
["Fulmine della Tigre Potenziato"] = {
323999,
335913,
360829,
},
["Fornitore d'Indizi"] = {
324005,
},
["Dealer G'exa - Player Tester"] = {
324006,
324007,
},
["Squartanime"] = {
324012,
336749,
},
["Ping: Combat Stage Started (JDA)"] = {
324013,
},
["Ping: Entertainment Stage Started (JDA)"] = {
324014,
},
["Portale: Selvarden"] = {
324015,
329128,
462480,
},
["Necrosfera"] = {
324018,
324032,
},
["Atterraggio Devastante"] = {
324019,
},
["No Combat Credit [DNT]"] = {
324020,
362698,
},
["Carta di Lunacupa della Voracità"] = {
324035,
},
["Carta di Lunacupa del Riposo"] = {
324036,
},
["Carta di Lunacupa della Putrescenza"] = {
324037,
},
["Tonico dello Spirito di Squadra"] = {
324038,
},
["Carta di Lunacupa dell'Indomabile"] = {
324039,
},
["Spruzzo dello Spirito di Squadra"] = {
324040,
},
["Cosmetic - Cursed Ardenweald Druid State"] = {
324042,
},
["AI Cast - Ingredient Mixed [DNT]"] = {
324055,
},
["Lancio Spaccaossa"] = {
324061,
},
["Duello del Destino"] = {
324069,
324121,
338833,
},
["Aculeo Osseo Seghettato"] = {
324073,
324074,
325333,
328547,
328548,
328549,
335940,
341277,
343217,
385424,
394036,
394038,
455366,
},
["For Honor World Quest Driver"] = {
324075,
},
["Duel of Fate Trigger"] = {
324076,
},
["Kill Credit: For Honor"] = {
324077,
324078,
},
["Summon Vol'jin (DNT)"] = {
324080,
324081,
},
["Tinta"] = {
324084,
353614,
},
["Radiosità Brillante"] = {
324086,
324092,
325742,
325747,
325752,
327107,
337778,
372986,
},
["Potenziamento d'Armatura Desolato"] = {
324087,
},
["Potenziamento d'Armatura Desolato Pesante"] = {
324088,
},
["Essenza di Z'rali"] = {
324089,
},
["Oltre la Carne"] = {
324091,
},
["Clue 01  (DNT)"] = {
324093,
},
["Clue 02  (DNT)"] = {
324095,
},
["Tutti Contro Tutti"] = {
324099,
},
["Teletrasporto: Tossilanar"] = {
324100,
},
["[DNT] Greeter Image Spawn"] = {
324101,
},
["[DNT] Armor Rack Credit"] = {
324107,
},
["Marchio dell'Inquisitore"] = {
324110,
},
["Attivazione Cassa degli Alienatori"] = {
324111,
},
["Dardo Malvagio"] = {
324112,
326829,
328322,
338003,
338615,
},
["Lancio Immondizia"] = {
324115,
},
["[DNT] Spawn Slime"] = {
324116,
324120,
},
["Interazione Incantesimo di Copertura"] = {
324117,
324124,
324302,
330056,
330058,
},
["Veleno Bevuto"] = {
324125,
},
["Alla Tua Salute"] = {
324126,
},
["Evocazione Cassa di Ricordi"] = {
324130,
},
["[DNT] Spawn Caster"] = {
324133,
324134,
},
["[DNT] Spawn Melee"] = {
324135,
324136,
324137,
},
["[DNT] Summon Kleia"] = {
324138,
325731,
326904,
331177,
331792,
331793,
},
["[DNT] Spawn Void Lord"] = {
324139,
324140,
},
["Stendardo del Conquistatore"] = {
324143,
325788,
325862,
335931,
343714,
},
["[DNT] Ping Kleia 02"] = {
324144,
},
["Passo Oscuro"] = {
324146,
324148,
324154,
1256005,
1256006,
1256042,
1256132,
1286327,
},
["Tiro Scorticato"] = {
324149,
337046,
},
["[DNT] Spawn Voidcaller"] = {
324151,
324152,
},
["Cesellatura"] = {
324155,
324157,
338716,
},
["Marchio dello Scorticatore"] = {
324156,
},
["Stato del Vortice"] = {
324158,
},
["Trasporto Cono d'Animum"] = {
324159,
324681,
},
["Trauma Risolto"] = {
324161,
},
["[DNT]UseStanding: Fungus"] = {
324162,
},
["AI Cast - Propose Toast [DNT]"] = {
324166,
},
["Lancio Cono d'Animum"] = {
324168,
},
["Kill Credit: Seed Hunting"] = {
324169,
},
["[DNT] Bench Kicker"] = {
324173,
324174,
},
["Missile Scatto Maligno"] = {
324175,
324176,
324177,
},
["Spinta Carriola di Funghi"] = {
324178,
},
["Chiave del Piano 26"] = {
324179,
},
["Chiave del Piano 31"] = {
324180,
},
["Chiave del Piano 36"] = {
324181,
},
["Chiave del Piano 41"] = {
324182,
},
["Bestia del Pantano"] = {
324187,
},
["Evocazione: Eletta della Purezza"] = {
324188,
},
["Grazia Purificatrice"] = {
324189,
324191,
},
["Summon Ashamane (DNT)"] = {
324192,
},
["Summon Ashamane  (DNT)"] = {
324193,
},
["Missiva della Versatilità"] = {
324195,
},
["Missiva della Maestria"] = {
324196,
},
["Missiva del Colpo Critico"] = {
324197,
},
["Missiva della Celerità"] = {
324198,
},
["Furtività di Grigiomanto"] = {
324203,
324207,
},
["Carica del Cacciatore dell'Ombra"] = {
324204,
},
["Carica di Vol'jin"] = {
324208,
},
["Collasso Gassoso"] = {
324209,
324211,
324217,
324218,
},
["Port to Broker Scouting Loc"] = {
324214,
324219,
},
["Ashamane's Stealth (DNT)"] = {
324215,
},
["Stirpe della Morte"] = {
324220,
335936,
},
["Tregua Guardinga"] = {
324222,
324238,
324241,
324245,
324257,
324264,
},
["Rituale dei Kyrian"] = {
324223,
},
["Forma di Morte"] = {
324227,
324233,
},
["Catacombs Dungeon Venthyr Dissolve Out"] = {
324234,
},
["Door of Shadows Cosmetic Dissolve In"] = {
324235,
},
["Ritirata di Copertura del Generale Kaal"] = {
324244,
},
["Lavoro di Ricostruzione"] = {
324246,
},
["Espulsione Animum"] = {
324248,
324249,
},
["Sinful Revelation - Passive (DNT)"] = {
324250,
},
["Summon Hir'eek (DNT)"] = {
324255,
324261,
},
["Rinvigorimento Verdeggiante"] = {
324262,
428715,
428716,
428721,
428730,
},
["Porta delle Ombre (Arrivo)"] = {
324265,
336934,
},
["Summon Shadra (DNT)"] = {
324267,
324268,
},
["Porta delle Ombre (Partenza)"] = {
324269,
},
["Seme dell'Animum Maturo"] = {
324273,
324274,
},
["[DNT] Crown and Seed Cosmetic"] = {
324275,
},
["[DNT] Vyraz Spawns Ping"] = {
324276,
},
["[DNT] Mining Maldraxxian Living Ore - Effects"] = {
324277,
},
["[DNT] Purify Armor Pieces"] = {
324278,
},
["[DNT] Marileth Ping"] = {
324279,
},
["Raccolta Fiamma Eterna"] = {
324280,
},
["Cella di Contenimento"] = {
324281,
345763,
345764,
345765,
345990,
348006,
348031,
348032,
},
["Ossa Infuse di Poltiglia"] = {
324284,
},
["Trasporto Stendardo"] = {
324286,
},
["Costellazione della Divinità"] = {
324287,
324337,
324339,
324340,
342065,
345609,
},
["Lancia di Viticcio"] = {
324289,
324336,
324341,
},
["Visione Ombrosa"] = {
324291,
},
["Forgiatura dell'Anima"] = {
324292,
357623,
},
["Show Attributes Sidebar [DNT]"] = {
324294,
},
["Ambush Test"] = {
324296,
324299,
},
["Barra dell'Energia dello Scudo della Poltiglia"] = {
324300,
},
["Tomo Rituale"] = {
324303,
},
["Barra dell'Energia della Poltiglia"] = {
324304,
},
["[DNT] Heirmir Ping"] = {
324313,
},
["Bastone Rinnegato"] = {
324316,
324319,
},
["Ember Court: Owner Aura (Periodic) [DNT]"] = {
324318,
},
["Kill Credit [DNT]"] = {
324320,
334029,
334395,
338355,
338725,
338830,
339138,
345283,
345284,
347099,
350409,
350779,
350820,
351647,
351751,
351802,
351803,
351804,
351817,
352004,
370755,
371173,
371658,
372928,
372984,
373066,
374404,
377916,
378265,
379042,
382198,
382202,
382208,
382209,
382653,
382655,
382881,
382910,
383053,
383054,
383056,
383711,
383720,
383721,
384199,
385430,
385437,
385439,
385445,
385447,
385526,
386261,
387530,
388494,
390390,
398169,
398425,
398554,
398972,
399068,
399083,
400118,
400167,
400170,
400178,
400194,
400257,
400551,
400552,
400553,
400558,
401143,
401499,
404253,
404863,
404886,
406567,
406930,
407455,
407588,
407634,
408312,
410767,
413055,
414037,
414292,
416079,
416838,
417024,
418169,
418195,
418494,
418495,
418496,
418761,
419122,
419142,
420506,
420957,
421995,
423446,
423528,
424480,
424485,
424486,
427131,
430943,
431069,
432413,
433278,
434280,
435418,
435419,
435430,
435431,
435432,
435462,
435495,
436183,
438858,
439423,
440304,
441401,
441847,
441862,
441873,
442724,
442738,
446263,
446366,
446375,
447095,
448214,
450161,
450398,
450655,
450656,
450657,
451534,
451544,
451545,
451566,
453108,
458398,
458435,
459046,
459758,
460632,
461271,
461620,
461899,
462380,
462484,
462485,
462652,
463141,
463341,
464049,
464050,
464051,
464052,
464153,
464154,
464155,
464156,
464715,
464831,
466704,
466887,
470957,
471879,
472258,
472974,
472975,
474371,
1214868,
1215151,
1215723,
1215772,
1215939,
1215954,
1215976,
1216117,
1216184,
1216452,
1216707,
1217118,
1218449,
1218455,
1218460,
1219200,
1219300,
1220630,
1222962,
1222971,
1224017,
1224440,
1224910,
1225153,
1225376,
1225538,
1226519,
1226762,
1226764,
1226765,
1227003,
1227326,
1227504,
1227506,
1227522,
1228517,
1231451,
1231474,
1235607,
1236529,
1236885,
1237190,
1237582,
1237912,
1237994,
1238081,
1238313,
1238688,
1244236,
1244338,
1248961,
1248968,
1251768,
1252422,
1254243,
1254327,
1256258,
1260491,
1270789,
1276486,
1277010,
1278048,
1279527,
1279781,
1282460,
1282476,
1284743,
1284744,
1284745,
1284746,
1284747,
1284748,
1286181,
1286182,
1286866,
1288138,
1288353,
1288445,
1288448,
1288468,
1296493,
1296494,
1319904,
},
["Maschera di Bwonsamdi"] = {
324322,
324324,
},
["Ammutolimento"] = {
324325,
324338,
324379,
},
["Maledizione della Rovina Migliorata"] = {
324326,
},
["Schermaglia"] = {
324327,
328198,
334325,
1257107,
},
["Maw Bestiary Test"] = {
324328,
},
["Force Cast: Play Socialize Anims [DNT]"] = {
324342,
},
["[DNT] Combat Blocker"] = {
324344,
},
["[DNT] Swirl Cosmetic"] = {
324347,
},
["Tregua Crepuscolare"] = {
324355,
},
["Venti Mietitori"] = {
324362,
324372,
},
["Inseguimento del Crepuscolo"] = {
324367,
},
["Sbarramento Attenuato"] = {
324368,
324369,
324370,
342654,
},
["Rotolo di Corda"] = {
324371,
406461,
},
["Longevità Alchemica"] = {
324375,
},
["Longevità Culinaria"] = {
324376,
},
["Falce Gelida"] = {
324381,
},
["Punte Frigide"] = {
324387,
324391,
},
["[DNT] Test Sound Anima Bastion Bolt"] = {
324389,
},
["Aculei Cimiteriali"] = {
324390,
},
["Stocco Equipaggiato"] = {
324404,
},
["Energia Proibita"] = {
324409,
},
["[DNT] Eat Me"] = {
324410,
},
["Draining Essence (DNT)"] = {
324411,
324412,
335387,
335388,
335391,
335392,
},
["Consumo Baccello"] = {
324413,
},
["[DNT] Ping Alexandros and Xandria to Chat about Bastion"] = {
324415,
},
["Evocazione: Gelatina Mefitica"] = {
324416,
},
["Animum di Vol'jin"] = {
324419,
},
["[DNT] Test Sound Anima Bastion Nova"] = {
324420,
},
["Missile Incursione Furente"] = {
324421,
324423,
},
["Per: Gruppo 1"] = {
324422,
},
["Per: Inizio"] = {
324426,
340135,
340136,
340137,
340138,
},
["Gauntlet Controller Aura"] = {
324430,
},
["Fine Toccata"] = {
324433,
337930,
},
["Flag Quest: WQ13a (Theotar) [DNT]"] = {
324434,
},
["Flag Quest: WQ13b (Vulca) [DNT]"] = {
324435,
},
["Flag Quest: WQ13c (Gubbins and Tubbins) [DNT]"] = {
324436,
},
["Flag Quest: WQ13d (Lost Sybille) [DNT]"] = {
324437,
},
["Gambe Cartilaginose"] = {
324440,
324523,
},
["Pietra del Ritorno Renale"] = {
324441,
324547,
},
["[DNT] Test Sound Anima Bastion Channel Beam"] = {
324446,
},
["Squartamento Tagliente"] = {
324447,
},
["Morte Manifesta"] = {
324449,
324514,
},
["Bardatura di Cuoio Desolato"] = {
324454,
324456,
},
["Richiamo di Zolramus"] = {
324455,
325850,
},
["Evocazione: Poltiglia Vivente"] = {
324460,
},
["[DNT] Sha'lor Gormling Reactions"] = {
324461,
324462,
},
["[DNT] Cancel Sha'lor Gormling Reactions"] = {
324468,
},
["Per: Strada Senza Uscita 1"] = {
324472,
},
["Prelancio"] = {
324474,
326029,
},
["Fontana dell'Animum"] = {
324475,
327465,
327472,
327473,
327475,
327482,
327485,
327493,
328467,
328470,
328471,
328472,
329340,
338007,
338009,
338012,
338013,
346585,
},
["Per: Gruppo 2"] = {
324476,
},
["Lancia Caricata ad Animum"] = {
324483,
},
["[DNT] Test Sound Anima Bastion Channel Omni"] = {
324486,
},
["Per: Strada Senza Uscita 2"] = {
324487,
},
["Per: Gruppo 3"] = {
324489,
},
["Ping Summons [DNT]"] = {
324495,
},
["Start General Kaal In Combat"] = {
324496,
},
["Per: Strada Senza Uscita 3"] = {
324502,
},
["Ondata di Poltiglia"] = {
324506,
324511,
324513,
324667,
324740,
326242,
326243,
332865,
333420,
333421,
333422,
342771,
342772,
448506,
448570,
448613,
450132,
453036,
453037,
453068,
453069,
},
["[DNT] Summon: Famu the Infinite"] = {
324507,
324508,
},
["Marcia Prensile"] = {
324509,
324510,
324512,
324517,
},
["Potenziamento Osso Intarsiato di Rune"] = {
324516,
},
["Tè delle Ombre Viventi"] = {
324521,
},
["Urto della Piaga"] = {
324527,
331236,
333424,
333425,
333426,
446477,
459022,
459024,
},
["Per: Gruppo 4"] = {
324530,
},
["[DNT] Brazier Visual 01"] = {
324531,
},
["Per: Gruppo 5"] = {
324532,
},
["[DNT] Brazier Visual 02"] = {
324533,
},
["Death Elemental Cosmetics"] = {
324534,
},
["Scherzi da Festa"] = {
324535,
340612,
346526,
346527,
346584,
346802,
},
["Lumiole Legate"] = {
324537,
324551,
330812,
343958,
359105,
},
["Per: Strada Senza Uscita 4"] = {
324538,
},
["In Sfida"] = {
324539,
},
["Frecce d'Animum"] = {
324541,
},
["[DNT] Beam"] = {
324543,
},
["Interact (Fade to Black and Summon) [DNT]"] = {
324544,
324570,
324580,
324585,
333407,
},
["Sintonizzazione Pietra del Ritorno Renale"] = {
324545,
324559,
},
["Cancel Glimmerflies"] = {
324546,
},
["Ricerca nell'Area"] = {
324548,
324633,
},
["Summon Lost Sybille [DNT]"] = {
324550,
},
["Per: Strada Senza Uscita 5"] = {
324552,
},
["Per: Fine"] = {
324553,
},
["Storia di Sibilla Perduta"] = {
324554,
},
["Reverse Cast: Lost Sybille Ride [DNT]"] = {
324555,
},
["Credit - Dredger 1 (Cob)  Questioned Credit  [DNT]"] = {
324556,
},
["Teleport to Mad Duke's Parlor [DNT]"] = {
324558,
},
["Credit - Dredger 2 (Dob)  Questioned Credit  [DNT]"] = {
324560,
},
["Credit - Dredger 3 (Slob)  Questioned Credit  [DNT]"] = {
324561,
},
["Animum a Cascata"] = {
324563,
324564,
324565,
324566,
324643,
324646,
324647,
324648,
},
["Summon Theotar [DNT]"] = {
324571,
},
["Reverse Cast: Theotar Ride [DNT]"] = {
324572,
},
["Storia di Teotar"] = {
324573,
},
["Storia di Vulca"] = {
324576,
},
["Reverse Cast: Vulca Ride [DNT]"] = {
324577,
},
["Incantesimo del Novizio"] = {
324578,
},
["Storia di Gubbins e Tubbins"] = {
324582,
347809,
},
["Reverse Cast: Tubbins Ride [DNT]"] = {
324583,
},
["Gauntlet Targeting Check"] = {
324588,
},
["Conversation - Dungeon Intro Start"] = {
324590,
},
["Spolverata della Teiera Fortunata"] = {
324591,
},
["AICast: Find Teapot [DNT]"] = {
324592,
},
["Per Oribos"] = {
324594,
351237,
},
["Holding Chisel + Gem Work (Sitting)"] = {
324597,
},
["Stato delle Ceneri"] = {
324598,
},
["Drinking Tea With Parasol (Sitting) [DNT]"] = {
324602,
},
["Venti Cinerei"] = {
324603,
},
["Drinking Two Teas (Sitting) [DNT]"] = {
324606,
},
["Protezione Infuocata"] = {
324607,
},
["Urto Caricato"] = {
324608,
425149,
},
["Arma Animata"] = {
324609,
},
["Semina Seme dell'Anima"] = {
324625,
},
["Liberazione Spirito Ripristinato"] = {
324626,
},
["Check: Skip to Start 2 Location [DNT]"] = {
324628,
347702,
},
["[DNT] Kill Credit: Activate Extractor"] = {
324630,
},
["Richiamo Incoraggiante"] = {
324634,
324636,
324638,
},
["Costretto a Servire"] = {
324639,
},
["Rimozione Parasole"] = {
324640,
},
["AICast: Find Parasol [DNT]"] = {
324641,
},
["Has Tools [DNT]"] = {
324642,
},
["[DNT] Expel Anima"] = {
324644,
},
["[DNT] Broker Chain on Cage"] = {
324645,
},
["Sollevamento Parasole"] = {
324651,
},
["Piaga Debilitante"] = {
324652,
331238,
446475,
},
["Evocazione: Eletto dell'Umiltà"] = {
324653,
},
["[DNT] Test Sound Anima Bastion Bolt Heavy"] = {
324654,
},
["[DNT] Kneel Stun"] = {
324655,
},
["Dardo della Follia"] = {
324657,
},
["[DNT] Ruiner Smash"] = {
324658,
},
["Freccia d'Animum"] = {
324661,
324664,
},
["Plasma Ionizzato"] = {
324662,
},
["Discesa del Duca"] = {
324666,
},
["[DNT] Combat Tracker"] = {
324668,
376809,
},
["Tazza di Tè"] = {
324669,
},
["Detonazione Arcontica"] = {
324670,
324671,
324705,
},
["Uscita Scenario"] = {
324672,
},
["Ping Ghost"] = {
324673,
},
["Parasol - Venthyr Male [DNT]"] = {
324676,
},
["Summon: Venthyr Loc 1 [DNT]"] = {
324677,
},
["Summon: Venthyr Loc 2 [DNT]"] = {
324678,
},
["Force Cast: Ambushers [DNT]"] = {
324679,
324828,
},
["Corruzione - Impeto Letale 1"] = {
324680,
},
["Brama di Semi"] = {
324684,
},
["Evocazione: Cono d'Animum"] = {
324685,
},
["Ping Stoneborn"] = {
324686,
},
["Cancello della Morte"] = {
324690,
324698,
324702,
324729,
326960,
334644,
334944,
},
["Torrente di Cenere"] = {
324691,
324692,
358625,
},
["Anima Band Test"] = {
324700,
},
["Sbalzo"] = {
324701,
345339,
},
["Dissoluzione Essenza di Z'rali"] = {
324703,
},
["Porta della Cella"] = {
324704,
324769,
324820,
325354,
328353,
328369,
329469,
},
["Zrali Cosmetic Dissolve"] = {
324707,
},
["Hold Tea - Venthyr [DNT]"] = {
324710,
325899,
},
["AICast: Find Toolkit [DNT]"] = {
324715,
},
["Ispezione Attrezzi da Vetraio"] = {
324716,
},
["Benedizione del Residuo d'Anima"] = {
324717,
},
["Attivazione Salvatore dell'Anima"] = {
324720,
},
["Sminuzzamento Scheggia"] = {
324722,
},
["Rivelatore d'Indizi"] = {
324723,
331482,
331517,
},
["Nova Empia"] = {
324724,
337069,
344467,
344481,
344482,
344483,
344484,
344485,
347788,
},
["Inflessibile"] = {
324725,
324728,
324734,
335303,
457529,
},
["Ardenweald - Garden - Tutorial - Abandon"] = {
324726,
},
["Base dell'Indizio"] = {
324727,
},
["Aura del Difensore"] = {
324736,
},
["Evocazione: Factotum"] = {
324739,
328519,
329312,
332574,
341232,
341233,
341297,
341299,
345224,
},
["Teletrasporto dell'Arconte"] = {
324741,
},
["Enrage Trigger"] = {
324742,
},
["Consegna Fiala"] = {
324743,
324792,
325806,
325809,
325838,
325841,
},
["Celestial Guidance - Proc (DNT)"] = {
324747,
},
["Carry Tray [DNT]"] = {
324749,
},
["Evocazione: Cane d'Ossa"] = {
324751,
324752,
},
["Sempliciotto"] = {
324754,
},
["Cassa del Tesoro"] = {
324756,
},
["Assalto Fendente"] = {
324758,
325163,
},
["Trasferimento Animum"] = {
324759,
324760,
350762,
},
["Manifestazione dell'Avidità"] = {
324761,
324763,
},
["Rapporto Operativo da Boscovespro"] = {
324764,
},
["Rapporto Operativo da Crestarossa"] = {
324765,
},
["Rapporto Operativo da Elwynn"] = {
324766,
},
["Trasformazione in Ghianda"] = {
324767,
344527,
358856,
},
["Emettitore Fungino"] = {
324770,
},
["Rilascio Cassa del Tesoro"] = {
324771,
324774,
},
["Attributi Eterni"] = {
324773,
},
["Appesantito dalla Luce"] = {
324775,
},
["Copertura di Rovospina"] = {
324776,
},
["Incoraggiato dalle Ombre"] = {
324777,
},
["Consumo Cinghiale"] = {
324778,
},
["Ardenweald - Garden - Tutorial - Phase 3 abandon"] = {
324780,
},
["Trasporto Baccello"] = {
324782,
},
["Ardenweald - Garden - Tutorial - Phase 4 abandon"] = {
324783,
},
["Ardenweald - Garden - Tutorial - Phase 5 abandon"] = {
324784,
},
["Discorso Motivazionale"] = {
324785,
351979,
},
["Fratelli Maneschi"] = {
324790,
324794,
351989,
351991,
},
["Carry Bottle [DNT]"] = {
324791,
},
["Match Target's Facing [DNT]"] = {
324793,
337591,
337596,
},
["Detonazione di Poltiglia"] = {
324795,
408719,
412483,
412485,
412549,
},
["Sparamelma"] = {
324796,
},
["Time Lost [DNT]"] = {
324801,
},
["Tracking Spell [DNT]"] = {
324802,
324805,
325008,
325102,
342493,
342530,
342653,
},
["Vendor Access [DNT]"] = {
324803,
},
["Mission Access [DNT]"] = {
324806,
},
["Dismiss [DNT]"] = {
324807,
325422,
358931,
358933,
},
["Status: 0% Time [DNT]"] = {
324808,
},
["Status: 25% Time [DNT]"] = {
324809,
},
["Status: 50% Time [DNT]"] = {
324810,
},
["Status: 75% Time [DNT]"] = {
324811,
},
["[DNT] Ping Kyrian to follow Alexandros"] = {
324815,
},
["Punch Repeatedly [DNT]"] = {
324817,
351990,
},
["Cancel: Punch Repeatedly [DNT]"] = {
324818,
},
["Scuotimento della Serratura"] = {
324819,
},
["Freccia dell'Aspirante"] = {
324821,
326099,
},
["Arco dell'Aspirante"] = {
324822,
},
["[DNT] Flag: Bridge Crossed"] = {
324823,
},
["[DNT] Summon Darion"] = {
324826,
324827,
325479,
327516,
333606,
333657,
},
["Summon: Ghoul Loc 1 [DNT]"] = {
324829,
},
["Summon: Ghoul Loc 2 [DNT]"] = {
324830,
},
["Deformato dalla Luce"] = {
324832,
},
["Passo d'Ossa"] = {
324833,
},
["Bruciato dalla Luce"] = {
324834,
},
["Corruzione - Impeto Letale 2"] = {
324837,
},
["[DNT] Ping Xandria and Draka to Chat"] = {
324838,
},
["Corruzione - Impeto Letale 3"] = {
324839,
},
["Decadimento Necrotico"] = {
324840,
324841,
395937,
395938,
},
["[DNT] Body Backpack"] = {
324843,
},
["Tonfo Mostruoso"] = {
324844,
},
["Corruzione - Vuoto Riecheggiante 3"] = {
324845,
},
["Corruzione - Vuoto Riecheggiante 2"] = {
324848,
},
["Corruzione - Vuoto Riecheggiante 1"] = {
324850,
},
["Corruzione - Espediente 3"] = {
324851,
},
["Corruzione - Espediente 2"] = {
324852,
},
["Corruzione - Espediente 1"] = {
324853,
},
["Corruzione - Cancellante 3"] = {
324854,
},
["Anima Vulnerabile"] = {
324855,
324971,
},
["Corruzione - Cancellante 2"] = {
324856,
},
["Corruzione - Cancellante 1"] = {
324857,
},
["Corruzione - Magistrale 3"] = {
324858,
},
["Intrappolamento di Rovospina"] = {
324859,
},
["Corruzione - Magistrale 2"] = {
324860,
},
["Corruzione - Magistrale 1"] = {
324861,
},
["Corruzione - Versatile 1"] = {
324862,
},
["Visione del Futuro"] = {
324863,
324876,
347818,
347820,
},
["Corruzione - Versatile 2"] = {
324864,
},
["Corruzione - Versatile 3"] = {
324865,
},
["Corruzione - Criticità 1"] = {
324866,
},
["Corruzione - Criticità 2"] = {
324868,
},
["Corruzione - Criticità 3"] = {
324870,
},
["Contenimento dell'Animum"] = {
324871,
},
["Corruzione - Elusivo 3"] = {
324874,
},
["Corruzione - Elusivo 2"] = {
324875,
},
["Corruzione - Aspirante 1"] = {
324877,
},
["Rimozione Accumulo"] = {
324878,
398387,
412681,
417183,
442549,
1257919,
},
["Corruzione - Aspirante 2"] = {
324879,
},
["Corruzione - Aspirante 3"] = {
324880,
},
["Corruzione - Barlume di Lucidità"] = {
324881,
},
["Corruzione - Rituale del Vuoto 1"] = {
324882,
},
["Corruzione - Rituale del Vuoto 2"] = {
324884,
},
["Corruzione - Rituale del Vuoto 3"] = {
324885,
},
["Corruzione - Appendice Distorta 1"] = {
324886,
},
["Corruzione - Appendice Distorta 2"] = {
324887,
},
["Corruzione - Appendice Distorta 3"] = {
324888,
},
["Corruzione - Stelle Infinite 1"] = {
324889,
},
["Corruzione - Stelle Infinite 2"] = {
324890,
},
["Corruzione - Stelle Infinite 3"] = {
324891,
},
["Corruzione - Vitalità Crescente 1"] = {
324892,
},
["Corruzione - Vitalità Crescente 2"] = {
324893,
},
["Corruzione - Vitalità Crescente 3"] = {
324894,
},
["Corruzione - Elusivo 1"] = {
324895,
},
["Corruzione - Impulso di Corsa 1"] = {
324896,
},
["Corruzione - Impulso di Corsa 2"] = {
324897,
},
["Corruzione - Impulso di Corsa 3"] = {
324898,
},
["Corruzione - Mente Concentrata 1"] = {
324899,
},
["Corruzione - Mente Concentrata 2"] = {
324900,
},
["Corruzione - Mente Concentrata 3"] = {
324901,
},
["Corruzione - Ferita Zampillante"] = {
324902,
},
["Corruzione - Verità Ineffabile 1"] = {
324903,
},
["Corruzione - Verità Ineffabile 2"] = {
324904,
},
["Corruzione - Devastazione del Crepuscolo 1"] = {
324905,
},
["Corruzione - Devastazione del Crepuscolo 2"] = {
324906,
},
["Corruzione - Devastazione del Crepuscolo 3"] = {
324907,
},
["Carica Impetuosa"] = {
324908,
324910,
324911,
324912,
324913,
331909,
332798,
386656,
386657,
386658,
400428,
419409,
419410,
419411,
419412,
420935,
420938,
448942,
448944,
448946,
448949,
1321951,
1321956,
1321962,
},
["Falciata Furiosa"] = {
324909,
324922,
337683,
340818,
340819,
},
["Nutrimento della Foresta"] = {
324914,
},
["Send Event - Ta'eran"] = {
324916,
},
["Lancio Viscosità"] = {
324920,
},
["Scarica di Rovi"] = {
324923,
325006,
325027,
341895,
341896,
341898,
426587,
1234743,
},
["[DNT] Summon Spell Focus"] = {
324925,
324942,
},
["Play RTC: Soulbind with Mikanikos"] = {
324927,
},
["Volontà di Lysonia"] = {
324929,
},
["Trasporto Materiali Grezzi"] = {
324930,
},
["Start Private Conversation"] = {
324931,
324934,
324935,
324936,
324938,
324939,
324940,
324941,
324943,
324944,
324945,
324949,
324950,
324951,
324952,
324953,
327165,
},
["[DNT] Kill Credit: Raw Materials"] = {
324932,
},
["[DNT] Cancel Carry Aura"] = {
324933,
},
["Spolverata"] = {
324937,
},
["[DNT] Summon Alluvium"] = {
324947,
},
["Estrazione Midollo Osseo dei Maldraxxi"] = {
324948,
},
["Breakable BarSweepStand"] = {
324954,
},
["Riflessione"] = {
324955,
324956,
324959,
324960,
324963,
324964,
1306360,
},
["[DNT] Sika Read Scroll"] = {
324957,
},
["[DNT] Mod Phase Shift : Cave Forge with Heirmir"] = {
324958,
},
["[DNT] Sophone Holds the Flame"] = {
324961,
},
["[DNT] Kill Credit: Creatures"] = {
324965,
324967,
324969,
},
["Stendardo del Primus"] = {
324966,
324968,
324970,
},
["Ricerca Catalizzatore"] = {
324981,
324985,
},
["Morso dei Velofosco"] = {
324986,
324987,
},
["Moltiplicatore: Testa"] = {
324992,
325033,
},
["Moltiplicatore: Braccio"] = {
324993,
325034,
},
["Moltiplicatore: Gamba"] = {
324994,
325036,
},
["Torgast"] = {
324995,
324996,
324999,
325007,
325044,
325045,
325047,
325049,
325050,
325051,
325053,
325054,
325055,
325623,
325625,
},
["Lame dai Molti Occhi"] = {
325001,
325002,
},
["Drinking Tea (Sitting) [DNT]"] = {
325003,
450327,
},
["Essenza Esaurita"] = {
325011,
},
["Momento di Riflessione"] = {
325012,
},
["Talent Access [DNT]"] = {
325014,
},
["Ardenweald - Garden - Tutorial - Phase 6 abandon"] = {
325017,
},
["Sitting [DNT]"] = {
325018,
},
["Estrazione di Shadowlands"] = {
325019,
},
["Nova Ascesa"] = {
325020,
325041,
},
["Squarcio dei Velofosco"] = {
325021,
},
["Fauci di Pietra"] = {
325024,
329324,
},
["State FX"] = {
325026,
},
["Chakram della Morte"] = {
325028,
325037,
325507,
325553,
335932,
361756,
440343,
},
["Dalla Carne"] = {
325029,
},
["Illusione Debole"] = {
325035,
},
["Identificazione Catalizzatore"] = {
325039,
},
["Selezionato: Nordania"] = {
325042,
},
["Estrazione Peccati"] = {
325063,
326542,
},
["Peccati e Sofferenza"] = {
325064,
339615,
342288,
},
["Carica della Caccia Selvaggia"] = {
325065,
325296,
325303,
325304,
325305,
325321,
},
["Tattiche della Caccia Selvaggia"] = {
325066,
343594,
},
["Corno della Caccia Selvaggia"] = {
325067,
325268,
325270,
},
["Sfida ai Nemici"] = {
325068,
325437,
372126,
372127,
},
["Tecniche di Affilatura dei Vorkai"] = {
325072,
325485,
325486,
},
["Summon Warlord Grimaxe (DNT)"] = {
325075,
325076,
},
["Campione in Carriera"] = {
325077,
334704,
},
["Combattimento nell'Anello"] = {
325078,
},
["[DNT] Test Sound Anima Bastion Nova Heavy"] = {
325079,
},
["Segnalazione Punti di Volo"] = {
325083,
325086,
},
["Ping Guardians: Go Away [DNT]"] = {
325088,
},
["Maintain Summon: Chitchat [DNT]"] = {
325089,
},
["Summon Chitchat [DNT]"] = {
325090,
},
["Chi Purificato"] = {
325092,
},
["Uscita Bombardamento con Xandria"] = {
325096,
},
["Visuale Porta Illusoria"] = {
325097,
},
["[DNT] Empower Pauldrons"] = {
325098,
},
["[DNT] Empower Pauldrons Visual"] = {
325100,
},
["Lusingato"] = {
325101,
},
["Flattery Access [DNT]"] = {
325103,
},
["Complimento"] = {
325104,
},
["Barra dell'Energia della Lama Venefica"] = {
325105,
},
["[DNT] Gorger Stomp"] = {
325106,
},
["Summon Throg (DNT)"] = {
325107,
},
["Summon Throg - Combat Training (DNT)"] = {
325108,
},
["[DNT] Despawn Kleia"] = {
325110,
},
["Interact (Send Event) - Witherfall Ruins [DNT]"] = {
325111,
},
["Parasole Rubato"] = {
325112,
},
["[DNT] Abandon Quest"] = {
325113,
361681,
468976,
470481,
1223584,
1224559,
1224571,
1260509,
1260510,
},
["Rilascio d'Animum"] = {
325117,
339073,
339100,
},
["Trasfusione Empia"] = {
325118,
325203,
},
["Fiamma Valorosa"] = {
325119,
327131,
342543,
},
["Kill Credit: Find Parasol [DNT]"] = {
325120,
},
["[DNT] Ping: Crucible Complete"] = {
325123,
},
["AICast: Place Parasol [DNT]"] = {
325124,
},
["Horde Introduction (DNT)"] = {
325125,
},
["Scena del Parasole"] = {
325126,
},
["Evocazione: Mangiatore di Anime"] = {
325127,
325176,
347222,
},
["Ricerca Kit"] = {
325132,
},
["AICast: Loot Crate [DNT]"] = {
325134,
},
["Mission Disabled [DNT]"] = {
325138,
},
["Resti dei Kyrian"] = {
325141,
325152,
},
["Campana Tubolare Untrice"] = {
325142,
},
["Talent Visual [DNT]"] = {
325144,
325146,
},
["Apertura Contenitore d'Animum"] = {
325145,
},
["AICast: Place Toolkit [DNT]"] = {
325148,
},
["Posizionamento Kit di Vulca"] = {
325149,
},
["Parti Dipanate"] = {
325151,
},
["Lanciatore di Seta"] = {
325154,
325155,
325637,
},
["AICast: Loot Teapot [DNT]"] = {
325156,
},
["Raccolta Teiera Caduta"] = {
325157,
},
["Contenimento Mastodonte"] = {
325158,
},
["Dragatore Coscritto"] = {
325160,
},
["AICast: Place Teapot [DNT]"] = {
325161,
},
["Posizionamento Teiera di Tubbins"] = {
325162,
},
["[DNT] Anima Barrier - Parallel to Ground"] = {
325167,
},
["Teleport to Finale Scenario [DNT]"] = {
325168,
},
["Assassino della Stirpe"] = {
325170,
332314,
},
["Scudo Valoroso"] = {
325171,
},
["Check: Skip to Start 3 Location [DNT]"] = {
325172,
},
["Check: Skip to Start 4 Location [DNT]"] = {
325173,
},
["Visuale Fantasma d'Ombra"] = {
325175,
},
["Fiamme Celestiali"] = {
325177,
325190,
1248716,
1263353,
1263641,
1263661,
1263667,
1316481,
1316482,
1316483,
1316484,
1316485,
},
["[DNT] Dummy - Nothing Happens"] = {
325178,
351618,
},
["Animazione Chirorrore"] = {
325179,
325185,
325187,
},
["Summon Grimaxe - Combat Training (DNT)"] = {
325180,
325181,
},
["Ammaccatura"] = {
325182,
},
["Assalto Ammaccante"] = {
325183,
},
["Animum Libero"] = {
325184,
325186,
341130,
341136,
341183,
341230,
341249,
341285,
344136,
344137,
344138,
},
["Scudo Scartato"] = {
325189,
325191,
328050,
328051,
328397,
},
["Evocazione: Alienatore"] = {
325192,
325193,
},
["Kill Credit - Freed Soul"] = {
325195,
},
["Invocazione: Chi-Ji, la Gru Rossa"] = {
325197,
325211,
331645,
343818,
343820,
343821,
344035,
358522,
},
["Latrato"] = {
325204,
},
["Screen Effect: Bright Light [DNT]"] = {
325206,
},
["Screen Effect: Dark Spot [DNT]"] = {
325207,
},
["Respiro Avvolgente"] = {
325209,
358560,
},
["Birra di Polvere d'Ossa"] = {
325216,
325217,
325218,
328296,
335937,
386274,
386275,
386276,
},
["Glifo della Distruzione"] = {
325219,
325236,
325324,
325331,
325361,
},
["Codice Caotico"] = {
325220,
},
["Iniezione d'Animum"] = {
325223,
325224,
},
["Breccia nel Contenitore"] = {
325225,
327101,
327102,
},
["Sventagliata di Lametossiche"] = {
325230,
},
["[DNT] Vision"] = {
325231,
358840,
},
["Tiro d'Animum"] = {
325233,
},
["Tral'ruthen"] = {
325235,
},
["Breakable WAScrubbing 01 (Upper Only)"] = {
325237,
},
["Possesso Lapide"] = {
325239,
},
["Trasporto Mucchio di Casse (2)"] = {
325242,
},
["Trasporto Mucchio di Casse (3)"] = {
325244,
},
["Trasporto Spora"] = {
325247,
331837,
},
["Prospezione di Shadowlands"] = {
325248,
},
["Impatto Scavo"] = {
325250,
},
["Peccato dell'Orgoglio"] = {
325251,
},
["Segnalatore dell'Orgoglio"] = {
325252,
},
["Ping Emeni Stitchyard"] = {
325253,
},
["Aculei di Ferro"] = {
325254,
325257,
325260,
325261,
325262,
351867,
351872,
},
["Rinvigorimento Orgoglioso"] = {
325255,
},
["Detonazione Rallentante"] = {
325256,
},
["Maestro della Morte"] = {
325258,
325274,
325279,
325281,
325288,
334913,
345676,
408375,
},
["Lussuria Bruciante"] = {
325263,
325265,
},
["Coglimento dell'Attimo"] = {
325264,
},
["Fuoco alle Polveri!"] = {
325266,
},
["Ira Devota"] = {
325272,
},
["250 Stigia"] = {
325275,
},
["Vigore Sedentario"] = {
325276,
},
["Velocità Pigra"] = {
325282,
},
["Detonazione Ascesa"] = {
325283,
325315,
},
["Corpo del Costrutto: \"Accordino\""] = {
325284,
},
["Barra della Potenza"] = {
325285,
},
["[DNT] Energize Missile"] = {
325286,
},
["Dardo della Decimazione"] = {
325289,
325299,
327059,
327070,
327072,
335942,
386696,
386698,
386699,
386704,
386705,
},
["[DNT] Ping: Jaina Found"] = {
325290,
},
["Devozione Fervente"] = {
325291,
},
["[DNT] Energize Medium"] = {
325292,
},
["[DNT] Event: DKs Advance to Calcis"] = {
325293,
},
["Kill Credit: Alexandros Area Secured"] = {
325295,
},
["Summon Warlord Breka (DNT)"] = {
325301,
325302,
},
["Scelta della Fauce"] = {
325310,
},
["Tiro a Legaccio"] = {
325312,
325336,
325362,
325369,
325425,
327806,
345045,
},
["Attivazione Runa d'Élite"] = {
325313,
325317,
},
["Movimento Rapido"] = {
325316,
1263027,
},
["3 Anime Liberate"] = {
325318,
},
["Peccato dell'Invidia"] = {
325320,
},
["Miasma Invidioso"] = {
325322,
},
["[DNT] Scene - Kyrian Ambush"] = {
325323,
},
["Eruzione Ascesa"] = {
325326,
347625,
},
["Cura Avida"] = {
325327,
},
["9.0 Jewelcrafting - Gem Counter (DNT)"] = {
325328,
},
["9.0 Jewelcrafting - Cut Blue Gem (DNT)"] = {
325329,
},
["Anelli dei Silfi"] = {
325330,
},
["Chiusura Contenitore d'Animum"] = {
325332,
},
["Dissoluzione di Maldraxxus"] = {
325334,
},
["Straddling Jewel Doublet - Aura (DNT)"] = {
325335,
},
["Impatto Apparizione"] = {
325337,
1221950,
},
["Energizzazione Media"] = {
325339,
},
["Energizzazione Missile"] = {
325340,
},
["Energize Force Cast"] = {
325342,
},
["[DNT] Heirmir Moves to Forge"] = {
325343,
},
["Torghast - Elite Rune Boss Aura"] = {
325344,
},
["Sovraccarico Ridimensionatore"] = {
325347,
325348,
},
["Invidia Famelica"] = {
325349,
},
["Frammenti Distruttivi"] = {
325350,
325351,
325357,
},
["Immunità al Glifo della Distruzione"] = {
325353,
},
["Lancia dei Giurafauce"] = {
325355,
325423,
325604,
331241,
335027,
335063,
335064,
352195,
353406,
},
["[DNT] Placeholder RTC - Week 7"] = {
325358,
},
["Colpo Ridimensionatore"] = {
325364,
},
["Re-Sizer Blast (DNT)"] = {
325365,
},
["Punti Combo"] = {
325367,
},
["Re-sizer Slaughter (DNT)"] = {
325368,
},
["Trasporto di Mograine"] = {
325370,
326631,
},
["Velocità Rigenerazione Energia"] = {
325372,
},
["[DNT] Test Sound Anima Bastion Forsworn Bolt"] = {
325373,
},
["[DNT] Test Sound Anima Bastion Forsworn Channel Beam"] = {
325375,
},
["Consumo Punto Combo"] = {
325376,
},
["[DNT] Placeholder RTC : Ossium Horror Spawn"] = {
325377,
333529,
347266,
},
["Grazia Rigenerativa"] = {
325378,
},
["Esposizione Desideri"] = {
325379,
325914,
325915,
326256,
331911,
331968,
331969,
331970,
339529,
341621,
},
["Desideri Deformi"] = {
325382,
339528,
},
["Scelta"] = {
325383,
325409,
325410,
422092,
422101,
428561,
442306,
449861,
463366,
1228224,
1267127,
1299491,
1299492,
},
["Ripensamento"] = {
325384,
340452,
340569,
},
["Fardello della Rabbia"] = {
325385,
},
["Kill Credit - Construct Parts"] = {
325387,
},
["Coperto di Spriggan"] = {
325388,
},
["Cancel 1 Stack Covered in Spriggans"] = {
325389,
},
["Pulsante d'Azione Aggiuntivo"] = {
325391,
336664,
},
["Niente Spriggan Addosso"] = {
325392,
},
["Temp Objective Check (DNT)"] = {
325394,
},
["Tessitura Cloni d'Ombra"] = {
325396,
},
["Tethering Shot Stacking Slow"] = {
325397,
},
["Open Door + Reset All [DNT]"] = {
325398,
},
["Scintilla d'Ultraluce"] = {
325399,
350796,
355922,
},
["Selezionato: Burning Crusade"] = {
325400,
},
["Rough Landing (DNT)"] = {
325401,
},
["[DNT] Validated Conversation Begin"] = {
325402,
},
["[DNT] Calcis Teleport"] = {
325403,
325405,
325411,
325412,
},
["Lama Runica Caricata"] = {
325404,
335589,
352724,
352725,
},
["[DNT] Bootus Conversation"] = {
325414,
},
["Shadowlands Soul - Anim Replacements [DNT]"] = {
325416,
},
["Assalto Prosciugante"] = {
325419,
377629,
377633,
},
["Vuoto dell'Animum"] = {
325420,
},
["Riassorbimento Animum"] = {
325424,
325433,
344840,
},
["Evocazione: Asciatetra"] = {
325428,
325429,
},
["Volo con Kynthia"] = {
325431,
},
["[DNT] Body Burst"] = {
325432,
},
["[DNT] In Range"] = {
325434,
},
["[DNT] Out of Range"] = {
325435,
334303,
},
["[DNT] Range Trigger"] = {
325436,
334304,
},
["Lancio Dolcetto"] = {
325438,
},
["[DNT] Summon Jaina"] = {
325439,
326478,
326479,
327512,
},
["Assalto Sbaragliante"] = {
325440,
},
["Spawn FX"] = {
325441,
327231,
328335,
328599,
336544,
336548,
336557,
339293,
},
["Sbaragliato"] = {
325442,
},
["Incubazione Completata"] = {
325445,
},
["Guerriero Iniziale"] = {
325446,
},
["[DNT] Goo Pool"] = {
325449,
},
["Corpo del Costrutto: \"Bollirose\""] = {
325451,
},
["Corpo del Costrutto: \"Marz\""] = {
325452,
},
["Corpo del Costrutto: \"Acchiappamosche\""] = {
325453,
},
["Corpo del Costrutto: \"Atticus\""] = {
325454,
},
["Evocazione: Mano del Coraggio"] = {
325455,
},
["Corpo del Costrutto: \"Miru\""] = {
325458,
},
["Coperto di Viscidume"] = {
325460,
},
["Teletrasporto: Oblio dell'Orgoglio"] = {
325462,
},
["Cloni dei Kyrian"] = {
325463,
},
["Cosmetic - Kneel With Plate (Meats, Long Plate) (Dredger)"] = {
325466,
},
["Abbuffata"] = {
325470,
},
["[DNT] Riding Necropolis"] = {
325471,
},
["[DNT] Summon Thrall"] = {
325472,
326488,
326491,
327517,
},
["[DNT] Calcis Escort"] = {
325473,
},
["Baluardo della Guardia di Pietra"] = {
325474,
},
["[DNT] Event: Calcis Ambush 01"] = {
325475,
},
["9.0 Jewelcrafting - Cut Green Gem (DNT)"] = {
325480,
},
["9.0 Jewelcrafting - Cut Orange Gem (DNT)"] = {
325481,
},
["9.0 Jewelcrafting - Cut Purple Gem (DNT)"] = {
325482,
},
["9.0 Jewelcrafting - Cut Red Gem (DNT)"] = {
325483,
},
["9.0 Jewelcrafting - Cut Yellow Gem (DNT)"] = {
325484,
},
["Crogiolo delle Anime"] = {
325487,
},
["Evocazione: Acaro Divoratore"] = {
325488,
325603,
345885,
345951,
},
["[DNT] Summon DK 01"] = {
325489,
},
["[DNT] Summon DK 02"] = {
325490,
},
["Conversation - Blightbone Entrance"] = {
325491,
},
["[DNT] Summon DK 03"] = {
325493,
327564,
},
["[DNT] Summon DK 04"] = {
325494,
327566,
},
["[DNT] Summon DK 05"] = {
325495,
327567,
},
["Rilascio Fardelli"] = {
325498,
325504,
325516,
336572,
},
["[DNT] Extractor FX"] = {
325499,
},
["[DNT] Extractor FX 02"] = {
325500,
},
["TEST - Experience Bonus +5%"] = {
325505,
},
["Frantumazione Stordente"] = {
325506,
341308,
341471,
341472,
427382,
464876,
474223,
},
["[DNT] Summon DK 06"] = {
325508,
327568,
},
["Animum di Halkias"] = {
325509,
},
["[DNT] Summon DK 07"] = {
325510,
327569,
},
["[DNT] Summon DK 08"] = {
325511,
},
["[DNT] Mikanikos Rune Display"] = {
325515,
},
["[DNT] Summon DK 09"] = {
325517,
},
["[DNT] Summon DK 10"] = {
325518,
},
["[DNT] Summon DK 11"] = {
325520,
},
["[DNT] Summon DK 12"] = {
325521,
},
["Affondo Letale"] = {
325523,
392854,
},
["[DNT] Phase Exclusion"] = {
325525,
329824,
1327647,
},
["Portatore di Piaga"] = {
325527,
325548,
1313767,
},
["Peso Collettivo"] = {
325528,
},
["Selezionato: Pandaria"] = {
325530,
},
["[DNT] Event: Calcis Ambush 02"] = {
325532,
},
["[PH] Extractor Shenanigans"] = {
325533,
325540,
},
["Selezionato: Draenor"] = {
325534,
},
["Selezionato: Cataclysm"] = {
325537,
},
["Visioni Corrotte"] = {
325538,
},
["Selezionato: Legion"] = {
325539,
},
["Manto d'Animum"] = {
325541,
325542,
343948,
348736,
350924,
350926,
350932,
},
["Rilascio Fardello"] = {
325544,
327133,
},
["Baluardo di Ombroseta"] = {
325545,
},
["[DNT] Event: Calcis Ambush 03"] = {
325546,
},
["Lametossiche"] = {
325550,
325551,
331742,
},
["Taglio Citotossico"] = {
325552,
333434,
333437,
333438,
},
["See Summons [DNT]"] = {
325555,
},
["Phased [DNT]"] = {
325559,
342265,
},
["Don't See Summons [DNT]"] = {
325561,
},
["9.0 Trasporto Munizioni di Balista"] = {
325562,
326019,
},
["Volontà Immortale"] = {
325563,
325564,
325565,
325568,
325569,
325570,
325572,
326744,
},
["Interact  (Summon Saddle Ready Tauralus)"] = {
325573,
},
["Benedizione della Regina dell'Inverno"] = {
325582,
326599,
},
["Attesa della Benedizione della Regina"] = {
325583,
},
["Ottenimento Benedizione"] = {
325584,
},
["Benedetto dalla Regina dell'Inverno"] = {
325585,
},
["Furia di Bwonsamdi"] = {
325587,
327891,
330101,
334663,
},
["Evocazione: Minacce dei Dragatori"] = {
325588,
345906,
345954,
},
["Detonazione Sprezzante"] = {
325590,
},
["Giavellotti Leali"] = {
325591,
327132,
},
["Frammenti d'Ombra"] = {
325593,
325596,
325611,
327125,
335307,
},
["Vampata d'Animum"] = {
325595,
},
["Attraversamento: Cuore della Foresta"] = {
325602,
},
["Frantumazione Echeggiante"] = {
325605,
325632,
},
["Attraversamento: Cresta Sbriciolata"] = {
325607,
},
["Estrazione Ricordo"] = {
325609,
329017,
329019,
329021,
334021,
336568,
336571,
336678,
336679,
337132,
337138,
337365,
337366,
337487,
337489,
339387,
339388,
339568,
339569,
339817,
339821,
340372,
340373,
340386,
340387,
344440,
},
["[DNT] Mirror Channel"] = {
325610,
325978,
},
["Attraversamento: Radura della Quiete"] = {
325614,
345302,
},
["Attraversamento: Sponde della Vita"] = {
325616,
},
["Attraversamento: Bosco del Vespro"] = {
325617,
},
["Attraversamento: Alveare di Gorm"] = {
325618,
},
["Attraversamento: Tirna Falcis"] = {
325619,
},
["Attraversamento: Bosco degli Anziani"] = {
325620,
},
["Attraversamento: Bordobosco"] = {
325621,
},
["[DNT] Ping: DKs Run"] = {
325622,
},
["Codice del Riposizionamento"] = {
325624,
325848,
334775,
},
["Attraversamento: Ignoto"] = {
325626,
325627,
325628,
325629,
325657,
325658,
325660,
325663,
336475,
336480,
343559,
343573,
},
["[DNT] Lysonia Transform"] = {
325630,
332728,
},
["Ping Dead Kyrian"] = {
325633,
344151,
},
["Crystal FX"] = {
325638,
},
["All'Interno dell'Anello"] = {
325641,
325668,
325669,
325670,
325671,
325672,
325674,
325675,
325676,
325677,
325678,
325679,
325680,
325681,
325682,
325683,
325685,
325686,
325688,
355203,
},
["[DNT] Janet Transform"] = {
325643,
},
["[DNT] Summon DK A"] = {
325646,
325648,
},
["Collasso Cosmico"] = {
325647,
325691,
1234261,
1234263,
1234264,
1234265,
1234269,
1234270,
1234271,
1234273,
1247002,
},
["[DNT] Summon DK B"] = {
325649,
325652,
},
["Conversation - Blightbone Exit"] = {
325650,
},
["Risonatore Arcontico"] = {
325651,
325653,
325656,
},
["Conversation - Amarth Approach"] = {
325654,
},
["Evocazione: Instillatore"] = {
325655,
},
["Conversation - Amarth/Xandria Encounter"] = {
325664,
},
["Conversation - Amarth Death"] = {
325666,
},
["Conversation - Zolramus Entrance"] = {
325667,
},
["Cosmetic Sin Removal"] = {
325689,
},
["Conversation - Nalthor Intro"] = {
325690,
},
["Ragnatele di Seta"] = {
325692,
},
["Shadowlands - Ambient Sound State - Core"] = {
325693,
},
["Shadowlands - Ambient Sound State - Override Positive"] = {
325695,
},
["Richiamo del Caos"] = {
325696,
325698,
325706,
403382,
408487,
},
["Raccolta Peccati"] = {
325700,
},
["[DNT] Summon Flight"] = {
325703,
325712,
},
["Raccolta Lanciatori di Seta"] = {
325707,
},
["Assorbimento Peccato"] = {
325708,
325715,
},
["Shadowlands - Ambient Sound State - Override Negative"] = {
325709,
},
["Shadowlands - Ambient Sound State - Nearby Threat"] = {
325710,
},
["[DNT] Drop Combat"] = {
325711,
325746,
},
["Animum Persistente"] = {
325713,
325718,
332669,
339553,
339554,
342281,
},
["Malvagità Libera"] = {
325717,
325750,
325754,
},
["Aggiunta Punto Combo"] = {
325720,
},
["Tranquillizzazione Passosetoso"] = {
325722,
326008,
},
["Artificio Cosmico"] = {
325725,
},
["Canalizzatore d'Animum"] = {
325726,
337263,
},
["Sciame Adattivo"] = {
325727,
325733,
325748,
335935,
391888,
391889,
391891,
440342,
446701,
},
["Granata con Schegge Ossee"] = {
325728,
},
["Cristalli Prosciugati"] = {
325729,
},
["[DNT] Summon Mikanikos"] = {
325730,
},
["Benda per Occhio di Herne"] = {
325734,
},
["Barriera d'Animum"] = {
325735,
331021,
},
["[DNT] Anima Shield"] = {
325736,
},
["Attivazione Baccello del Semebrado"] = {
325739,
},
["[RP ONLY] Cosmetic Transform: Revendreth Statues"] = {
325741,
},
["Seme di Maldraxxus"] = {
325743,
},
["Consegna Seta"] = {
325744,
326098,
},
["Trasporto Vassoio"] = {
325745,
325824,
325825,
},
["Faction Check (DNT)"] = {
325749,
},
["Summon Mithdran + Stalker (DNT)"] = {
325751,
325753,
},
["Parametri della Luce: Sala di Skoldus"] = {
325755,
},
["Teletrasporto: Terrazza Eterna"] = {
325756,
},
["Parametri della Luce: Stanze delle Fratture"] = {
325759,
},
["Parametri della Luce: Forge dell'Anima"] = {
325760,
},
["Parametri della Luce: Interstizi dei Cuorfreddo"] = {
325761,
},
["Parametri della Luce: Mort'regar"] = {
325762,
},
["Parametri della Luce: Bastioni Superiori"] = {
325766,
},
["Animum Imbottigliato"] = {
325768,
325769,
325774,
325917,
326257,
329620,
331975,
331976,
331977,
331980,
339075,
339555,
339556,
339557,
342280,
},
["Approach [DNT]"] = {
325770,
},
["[DNT] Ping Mikanikos - Cache 01"] = {
325771,
},
["[DNT] Ping Mikanikos - Cache 02"] = {
325772,
},
["Start Oribos Intro Quests"] = {
325773,
},
["Push Oribos Intro Quest"] = {
325775,
},
["Fregio dell'Armata dell'Oscurità"] = {
325776,
},
["Teletrasporto: Sale della Redenzione"] = {
325777,
348534,
},
["Teletrasporto: Foresta della Rovina"] = {
325778,
},
["Missili di Cristallo"] = {
325779,
},
["Teletrasporto: Fortezza del Dominio"] = {
325780,
},
["Teletrasporto: Boschetto dei Necrofagi"] = {
325781,
},
["[DNT] Ping Steward"] = {
325785,
1270496,
},
["Rilascio Offerta"] = {
325786,
},
["Gloria"] = {
325787,
326068,
353577,
364934,
},
["Forgiato dall'Onore"] = {
325792,
325794,
325795,
325796,
341517,
341518,
347579,
349965,
349966,
349967,
349968,
349969,
349970,
349971,
354537,
354595,
354596,
354599,
354604,
354606,
354608,
372875,
372876,
372877,
372878,
372879,
372880,
372881,
},
["Fiala di Luce"] = {
325800,
},
["Fiala di Dolore"] = {
325801,
},
["Cosmi Svincolati"] = {
325807,
},
["Nube Tossica"] = {
325811,
455885,
455891,
},
["Raccolta Seta"] = {
325813,
325843,
},
["Summon Tamable Pet (DNT)"] = {
325816,
325817,
},
["[DNT] Cosmetic Spawn State Dead"] = {
325819,
344800,
387851,
398936,
413591,
421412,
421906,
421907,
463462,
},
["Passosetoso Rotante"] = {
325822,
},
["[DNT] Kill Credit: Gain Entry"] = {
325826,
},
["Creatore di Liste"] = {
325828,
},
["Vigore Necrotico"] = {
325829,
325832,
},
["Calice Senza Fondo"] = {
325830,
325865,
},
["Sulla Lista"] = {
325837,
},
["Dardo Dissolvente"] = {
325844,
},
["Seme di Revendreth"] = {
325845,
},
["Aggravio Peccati"] = {
325846,
},
["Fardello del Peccato"] = {
325851,
326693,
326699,
326700,
338569,
361607,
361608,
361609,
365318,
365320,
},
["List Marker Ping"] = {
325853,
},
["Tornado d'Ossa"] = {
325854,
},
["Globo Caustico"] = {
325855,
325858,
325921,
325927,
325960,
453131,
},
["Race Check for Critter (DNT)"] = {
325857,
325945,
},
["Animum Replicato"] = {
325859,
},
["Send Gossip Event"] = {
325864,
326300,
336505,
},
["Consumo Peccato"] = {
325866,
326838,
326840,
},
["Pietra dell'Assemblea"] = {
325867,
325870,
},
["[DNT] Cosmetic Spawn State HandsClosed"] = {
325871,
},
["Maledizione dell'Annientamento"] = {
325872,
325879,
},
["Strattone della Catena della Cella"] = {
325874,
329129,
},
["Marchio dell'Annientamento"] = {
325876,
},
["Prosciugamento Cadavere"] = {
325880,
},
["Grida d'Angoscia"] = {
325881,
325885,
326038,
326042,
353741,
353752,
353754,
1243811,
1243813,
1243819,
1255898,
},
["Thanikos Flies Off"] = {
325884,
},
["Scossa d'Assestamento Antica"] = {
325886,
326062,
326076,
326083,
337446,
343607,
343626,
},
["Strigidio"] = {
325887,
},
["Globi di Vistacupa"] = {
325890,
},
["Peccato Consumato"] = {
325891,
},
["Flag Anima Service [DNT]"] = {
325894,
},
["Anima Pending [DNT]"] = {
325895,
},
["Anima Reward [DNT]"] = {
325896,
},
["Flag Souls Service [DNT]"] = {
325902,
},
["Souls Pending [DNT]"] = {
325903,
},
["Souls Reward [DNT]"] = {
325904,
},
["[DNT] Ping: Calcis Ambush 01"] = {
325905,
},
["[DNT] Ping: Calcis Ambush 02"] = {
325906,
},
["[DNT] Ping: Calcis Ambush 03"] = {
325907,
},
["Cognizione Condivisa"] = {
325908,
325936,
},
["Desensibilizzato"] = {
325910,
},
["Mograine Vicino"] = {
325911,
},
["Trigger Fighting [DNT]"] = {
325918,
},
["Trigger Healing [DNT]"] = {
325919,
},
["Trigger Buffing [DNT]"] = {
325920,
},
["Animum Concentrato"] = {
325922,
325923,
326258,
331588,
331589,
331590,
332664,
332665,
332674,
332675,
332676,
342321,
},
["Peccati del Passato"] = {
325924,
325925,
326036,
326040,
326259,
332494,
332495,
332496,
339609,
339610,
342308,
},
["Evocazione: Veicolo del Colosso"] = {
325930,
},
["Superbia Incontrollata"] = {
325932,
331935,
},
["Conto alla Rovescia per gli Spriggan"] = {
325944,
325951,
},
["Picked Up Orb Cosmetics"] = {
325954,
},
["Raccolta Ricordi"] = {
325955,
},
["[DNT] AOE Kill Credit"] = {
325956,
},
["Force Exit Vehicle"] = {
325957,
},
["Esploratore Oscurato"] = {
325958,
},
["Evocazione: Thanikos"] = {
325962,
},
["Rituale di Dimitri"] = {
325963,
},
["Salto della Fauce verso Ve'nari"] = {
325968,
325969,
},
["[DNT] Dummy Missile"] = {
325970,
325991,
327171,
1224490,
1224520,
1224522,
},
["Anima Disabled [DNT]"] = {
325971,
},
["Souls Disabled [DNT]"] = {
325972,
},
["Fighting Disabled [DNT]"] = {
325973,
},
["Healing Disabled [DNT]"] = {
325974,
},
["Velenizie"] = {
325975,
325977,
},
["Buffing Disabled [DNT]"] = {
325976,
},
["Morte Rituale"] = {
325982,
},
["Teletrasporto: Stanza dell'Arbiter"] = {
325986,
},
["Blocker Aura: Lord Chamberlain Talking Head [DNT]"] = {
325987,
},
["Trasporto di Gertie Jr."] = {
325989,
325996,
},
["Rimozione Trasporto Gertie Jr."] = {
325990,
325997,
},
["Giostra Pronta"] = {
325992,
330687,
330689,
},
["Animum Ricevuto"] = {
325995,
},
["Marcia del Penitente"] = {
325999,
328117,
328122,
328222,
328264,
328274,
328276,
328277,
},
["Accucciamento"] = {
326002,
},
["Raggio Cadaverico"] = {
326004,
326006,
326025,
},
["Indignazione"] = {
326005,
332724,
332734,
332746,
332749,
},
["Elmo di Legno"] = {
326007,
},
["Filatura Seta"] = {
326009,
},
["P4 Transition PH [UNUSED]"] = {
326010,
},
["[DNT] Kill Credit: Help Kleia"] = {
326014,
},
["[DNT] Blue Jade Lightning State"] = {
326015,
},
["Pozza di Decomposizione"] = {
326016,
326308,
337182,
},
["Acido della Decomposizione"] = {
326017,
326309,
},
["Pieno d'Acido"] = {
326018,
},
["Healing Aura [DNT]"] = {
326023,
},
["Fiala Curativa"] = {
326024,
},
["Buffing Aura [DNT]"] = {
326026,
},
["Fiala della Maestria"] = {
326027,
},
["Cosmetic - Ready Spell Directed Channel (Holy)"] = {
326028,
},
["Fiamme del Tormento"] = {
326031,
357232,
357234,
357236,
},
["Nutrimento Implacabile"] = {
326032,
326047,
326050,
},
["Summon Herbert + Throg (DNT)"] = {
326033,
326034,
326035,
},
["[DNT] Revendreth Hologram"] = {
326037,
},
["Summon Bo (DNT)"] = {
326045,
326070,
326072,
},
["Stimolazione della Resistenza"] = {
326046,
},
["[DNT] Convo: Boss RP"] = {
326051,
},
["Distillazione Essenza"] = {
326052,
},
["Ondata Primordiale"] = {
326059,
327161,
327162,
327163,
327164,
335941,
375982,
375984,
375985,
375986,
398809,
428332,
440347,
},
["Teletrasporto: dalla Stanza dell'Arbiter"] = {
326060,
},
["Teletrasporto: Casata degli Occhi"] = {
326061,
},
["Teletrasporto: Casata dei Rituali"] = {
326063,
},
["Pietra del Ritorno di Selvarden"] = {
326064,
},
["Teletrasporto: Casata delle Piaghe"] = {
326065,
},
["Teletrasporto: Eremo Svenfold"] = {
326071,
},
["Globo dell'Instillatore"] = {
326073,
326075,
335173,
},
["[DNT] Trigger Event"] = {
326074,
474723,
},
["Dono dell'Instillatore"] = {
326078,
},
["Teletrasporto: Contenitore"] = {
326084,
326086,
},
["Assalto Pungente"] = {
326090,
341246,
},
["Stendardo dai Molti Occhi"] = {
326091,
},
["Rete dell'Animum"] = {
326094,
326138,
326139,
326538,
339612,
339613,
339614,
},
["[DNT] Fragment Shader"] = {
326095,
},
["Evocazione: Zannamortale"] = {
326097,
326111,
334867,
},
["[DNT] Delay Transition Out"] = {
326100,
326101,
},
["Essenza di Lysonia"] = {
326102,
},
["[DNT] Create Conversation"] = {
326103,
326130,
326131,
436228,
441030,
441069,
441194,
444637,
447452,
447454,
447455,
448321,
453272,
457488,
467191,
467192,
467193,
471498,
471501,
471502,
471503,
1296482,
},
["Mueh'zala"] = {
326104,
326107,
326108,
326148,
326150,
326211,
327429,
327442,
327443,
327444,
327554,
330612,
331575,
334565,
334578,
334740,
334807,
334813,
},
["Evocazione: Apolon"] = {
326109,
},
["[DNT] Conversation Begin + Despawn Clones"] = {
326110,
},
["Apolon in Posizione"] = {
326112,
},
["Artemede in Posizione"] = {
326113,
},
["Evocazione: Artemede"] = {
326114,
},
["Teletrasporto: Varco nel Muro"] = {
326115,
},
["Cancel Curse [DNT]"] = {
326116,
},
["All'Interno dei Vincoli"] = {
326118,
332961,
},
["Baine Cosmetic"] = {
326121,
},
["Ricordi Infranti"] = {
326123,
326124,
},
["Assalto di Necrofuoco"] = {
326125,
326126,
},
["Trasporto Poltiglia"] = {
326128,
},
["Randomize Name: Pride [DNT]"] = {
326129,
},
["Sofferenza Continua"] = {
326134,
339605,
},
["Bunny Aura [DNT]"] = {
326137,
},
["Posizionamento Elmo"] = {
326140,
326141,
336284,
},
["Near Cage [DNT]"] = {
326142,
},
["Gabbia dell'Umiltà"] = {
326144,
326145,
},
["Ricordo Penetrante"] = {
326146,
329437,
362154,
},
["Open Object [DNT]"] = {
326147,
},
["Close Object [DNT]"] = {
326149,
},
["Speronata!"] = {
326156,
326163,
},
["Frantumazione della Realtà"] = {
326171,
326221,
327147,
334192,
},
["Evocazione: Trasporto Larion"] = {
326172,
326716,
326717,
},
["[DNT] Zap Construct"] = {
326189,
328752,
},
["Plasmatura Animum"] = {
326206,
},
["[DNT] Mod Speed Flight 150%"] = {
326214,
},
["Credit - Anima Container Emptied [DNT]"] = {
326218,
},
["Ansie Insidiose"] = {
326227,
326261,
326262,
326264,
329436,
329439,
329440,
},
["Saggezza Naturale"] = {
326228,
},
["Evocazione: Signora della Guerra Breka"] = {
326232,
},
["Summon Shuja Grimaxe (DNT)"] = {
326233,
},
["Summon Herbert Gloomburstl (DNT)"] = {
326234,
},
["Summon Wrathion (DNT)"] = {
326235,
},
["Utilizzo Corno"] = {
326236,
326237,
},
["Maintain Summons: Soulbinds [DNT]"] = {
326238,
},
["Evocazione: Plasmasogni"] = {
326240,
},
["Evocazione: Korayn"] = {
326241,
330505,
330506,
330979,
},
["Suono Liuto"] = {
326244,
},
["Lancio Viscidume"] = {
326245,
},
["Effetti Tattici"] = {
326246,
},
["Inizio Missione 4"] = {
326250,
},
["Conversation - Workshop Event A"] = {
326255,
},
["Cattura di Anime"] = {
326265,
},
["Conversation - Workshop Event B"] = {
326268,
},
["Conversation - Workshop Event C"] = {
326269,
},
["Conversation - Workshop Event D"] = {
326270,
},
["[DNT] Gutter Out"] = {
326283,
},
["[DNT] Bad Event Cooldown"] = {
326284,
},
["Credit - Tithed Anima from Interaction [DNT]"] = {
326286,
},
["Assalti Impareggiabili"] = {
326293,
},
["Kill Credit: Soul Well"] = {
326296,
},
["Hit Me! [DNT]"] = {
326299,
},
["[DNT] Phase Set: Stunned Shade Boss"] = {
326301,
},
["Ride Wyvern (DNT)"] = {
326304,
},
["Stasis Trap Teleport Self"] = {
326305,
},
["Ride Wyvern Confirm (DNT)"] = {
326306,
},
["Utilizzo Viverna"] = {
326310,
},
["Corno da Guerra del Barone"] = {
326314,
326315,
},
["Colpo Massiccio"] = {
326316,
},
["[DNT] Summon Shade"] = {
326317,
326318,
1254390,
1254391,
},
["[DNT] Shackled"] = {
326320,
},
["Rituale dell'Animum"] = {
326321,
326327,
326331,
},
["[DNT] Convo: Shade Boss Stunned"] = {
326323,
},
["[DNT] Convo: Shade Stunned"] = {
326324,
},
["[DNT] Convo: Shade Boss Aggro"] = {
326325,
},
["[DNT] Despawn Pelagos"] = {
326328,
},
["[DNT] Ping: 10 Started"] = {
326330,
},
["Steward Name Override [DNT]"] = {
326333,
326336,
326337,
326338,
326339,
326340,
326341,
326342,
326343,
326344,
326345,
326346,
326347,
326348,
326349,
326350,
326351,
326352,
326353,
326354,
326355,
326356,
326357,
326358,
326359,
326361,
326363,
326364,
326365,
326366,
},
["[DNT] Shackle Shade"] = {
326334,
},
["[DNT] Clear Cooldown"] = {
326335,
},
["Credit - Double Tithed Anima from Interaction [DNT]"] = {
326378,
},
["Corpo del Costrutto: \"Neena\""] = {
326379,
},
["Corpo del Costrutto: \"Gassino\""] = {
326380,
},
["[DNT] Summon Minion"] = {
326382,
338693,
},
["Teletrasporto: Dietro Kael'thas"] = {
326383,
326384,
},
["Cosmetic Channeling on Kael'thas"] = {
326385,
},
["[DNT] Dominating"] = {
326388,
},
["Inceneritore Scagliabollente"] = {
326390,
},
["Chaotic Spark Proc Aura"] = {
326391,
},
["Raffica di Giavellotti Leali"] = {
326392,
326393,
},
["Copertura Scintilla Caotica"] = {
326395,
},
["16° anniversario di WoW"] = {
326396,
},
["Drink Tea (Sitting) [DNT]"] = {
326401,
},
["[DNT] Ping: Calcis Escort End"] = {
326402,
},
["[DNT] Event: Calcis Escort End"] = {
326403,
},
["Corpo del Costrutto: \"Professore\""] = {
326406,
},
["Corpo del Costrutto: \"Stecchino\""] = {
326407,
},
["Corpo del Costrutto: \"Mamma Tomalin\""] = {
326408,
},
["Tortina con Sorpresa Ricucita"] = {
326411,
326448,
},
["Preserve summon (DNT)"] = {
326414,
},
["Ali dei Kyrian"] = {
326415,
},
["Venti della Saggezza"] = {
326419,
369687,
},
["Braci Persistenti"] = {
326430,
424582,
461145,
},
["Credit - Tithed Anima from Interaction Donation [DNT]"] = {
326431,
},
["Teletrasporto: Stanza del Trasporto"] = {
326435,
},
["9.0 - Oribos - Intro - Credit for Quest 8"] = {
326436,
},
["Scossa del Peccato"] = {
326438,
326440,
326441,
},
["[DNT] Athanos Periodic Heal"] = {
326439,
},
["Ping Stoneborn [DNT]"] = {
326442,
},
["Cancel Followers [DNT]"] = {
326443,
},
["Rimozione Attenta"] = {
326445,
},
["Vincolo Potenziato"] = {
326446,
326462,
326647,
},
["Fetta Animata"] = {
326447,
},
["Fetta di Torta"] = {
326449,
382882,
},
["Bestie Leali"] = {
326450,
},
["Animazione Peccato"] = {
326451,
326452,
},
["Lancio Corona"] = {
326457,
326458,
},
["Singolarità Oscurata"] = {
326461,
326465,
326472,
326473,
},
["Impatto Rintanante"] = {
326463,
326530,
},
["Assalto Rintanante"] = {
326464,
326575,
},
["Tormento: Calore della Forgia dell'Anima"] = {
326469,
},
["[DNT] Carry Jello Mold"] = {
326471,
},
["[DNT] DO NOT USE, REUSE ME"] = {
326476,
},
["[DNT] Holding Shard"] = {
326477,
},
["Evocazione: Oggetto Recuperabile"] = {
326481,
},
["Raccolta Oggetto Recuperabile"] = {
326485,
326487,
},
["[DNT] Quest Accept"] = {
326492,
464492,
464622,
1223274,
1223276,
1223279,
1223340,
1223463,
1223465,
1223833,
1224024,
1237704,
1265792,
1265811,
1277419,
},
["[DNT] Quest Complete"] = {
326493,
332579,
461889,
469857,
469858,
469859,
1239296,
1239298,
1239299,
1239301,
1239477,
1246448,
1248018,
1248671,
1248768,
1266009,
1277213,
1277217,
1277542,
1284594,
},
["Globo Strano"] = {
326494,
326496,
326497,
329252,
},
["Oggetto Recuperabile"] = {
326495,
},
["Teletrasporto: Oribos"] = {
326498,
326524,
329260,
329263,
329264,
329911,
339944,
344587,
347650,
347652,
347657,
347661,
359602,
},
["Chiave Applicata"] = {
326499,
326500,
326501,
329245,
329247,
329253,
},
["Guardaspalle Dentati"] = {
326504,
326939,
},
["[DNT] Generic - Kyrian Nova"] = {
326505,
},
["Steward Spawn VFX [DNT]"] = {
326506,
},
["Forgiatura della Carne Fruttuosa"] = {
326507,
326866,
},
["Arsenale di Heirmir: Pendente Vorace"] = {
326509,
326946,
},
["Arsenale di Heirmir: Pestasangue"] = {
326511,
327158,
327159,
},
["Speroni Runaforgiati"] = {
326512,
327852,
},
["Sacca della Forgiaossa"] = {
326513,
},
["Fantasticherie della Forgia"] = {
326514,
327140,
327654,
327676,
327677,
328225,
347831,
348272,
348303,
348304,
},
["[DNT] Anima Hands"] = {
326515,
},
["Richiamo di Accordino"] = {
326517,
326525,
},
["[DNT] Chosen Steward"] = {
326519,
326522,
326535,
},
["Abilità Distintiva"] = {
326526,
},
["[DNT] Maintain Summon: Pelagos"] = {
326528,
},
["EotJ: Add Points (1500)"] = {
326533,
},
["[DNT] Teleport Up"] = {
326537,
334706,
359064,
366349,
400306,
},
["[DNT] Teleport Down"] = {
326539,
334705,
359063,
},
["Drinking Tea (Sitting Chair) [DNT]"] = {
326541,
},
["[DNT] Bell Missile 01"] = {
326543,
},
["[DNT] Vesiphone Channel"] = {
326545,
},
["[DNT] Bell Missile 02"] = {
326548,
},
["[DNT] Bell Missile 03"] = {
326549,
},
["Volo: Tempio del Coraggio"] = {
326551,
},
["Tono Calmante"] = {
326552,
326555,
},
["Evocazione: Guardiano delle Uova Leh'go"] = {
326554,
},
["Rovina In Fiamme"] = {
326563,
326580,
},
["Play RTC: Maldraxxus Attack"] = {
326566,
326567,
},
["[DNT] Ping: Anduin/Sylvanas Scene"] = {
326569,
},
["Armamenti Vincolati"] = {
326570,
},
["Teletrasporto: Piattaforma Superiore"] = {
326571,
326587,
},
["Arsenale di Heirmir: Gemma Midollare"] = {
326572,
347690,
},
["testevent (DNT)"] = {
326573,
},
["Rilascio Ombra Immortale"] = {
326576,
326577,
},
["Ambasciatore di Torgast"] = {
326579,
},
["[DNT] Fix Beacon"] = {
326585,
},
["Tempesta di Brina"] = {
326588,
326589,
},
["Riparazione Segnalatore"] = {
326594,
},
["[DNT] Beacon Working"] = {
326595,
},
["Occhio del Carceriere:|CFFff2020 +1000 |R"] = {
326596,
},
["Test |CFF1eff00Stygia |R"] = {
326601,
},
["Dardi del Carapace"] = {
326602,
326606,
326610,
},
["Colpo degli Assalti Rapidi"] = {
326603,
326621,
326622,
},
["[DNT] Credit: Mawforged Lock Opened"] = {
326604,
},
["[DNT] Activating Beacon"] = {
326605,
},
["Trasformazione in Pietra"] = {
326607,
326617,
1235270,
1235271,
1235762,
},
["[DNT] Chained Anims"] = {
326608,
},
["Spada da Guerra"] = {
326609,
},
["[DNT] Credit: Right Lock Opened"] = {
326611,
326614,
},
["[DNT] Credit: Left Lock Opened"] = {
326615,
326616,
},
["Furto di Ricordi"] = {
326619,
326633,
},
["Assalto Mietitore"] = {
326623,
},
["Riding Choppy Booster Mk 5 (DNT)"] = {
326624,
326625,
},
["[DNT] Summon Anduin"] = {
326627,
326628,
327520,
429611,
},
["Vene Pietrose"] = {
326632,
326636,
},
["Summon Cork Fizzlepop (DNT)"] = {
326634,
},
["Summon Cork (DNT)"] = {
326635,
},
["Slancio Sventrante"] = {
326641,
326642,
326644,
},
["[DNT] Ping: Shackled Soul"] = {
326649,
},
["Animum Rivendicato"] = {
326655,
},
["Ninna Nanna di Indri"] = {
326656,
326662,
},
["Sfogo Pio"] = {
326657,
},
["Barriera Truce"] = {
326661,
},
["Potenziato dai Kyrian"] = {
326663,
},
["[DNT] Well 1 Cosmetic Fighters"] = {
326673,
},
["Cosmetic Sin Chanel"] = {
326676,
},
["Urlo del Gran Maestro"] = {
326682,
},
["Force Awesome In-Game Event"] = {
326685,
},
["Taglia e Fendi"] = {
326694,
},
["[DNT] Break Will"] = {
326695,
334881,
},
["[DNT] Scary Pose"] = {
326702,
},
["Nerf The Drust [DNT]"] = {
326704,
},
["Potenziamento dell'Invidia"] = {
326706,
326708,
326709,
326714,
326715,
326719,
342472,
},
["Dolore Purificante"] = {
326707,
326797,
326798,
327040,
337785,
},
["Portaglobo"] = {
326711,
},
["Raffica Invidiosa"] = {
326721,
326722,
326723,
326781,
},
["[DNT] Ping: Tremaculum Portal Found"] = {
326724,
},
["Teletrasporto Onirico"] = {
326728,
},
["Polline Sparso"] = {
326729,
},
["Mani Curative"] = {
326734,
},
["Favore del Ritualista"] = {
326735,
},
["Favore della Folla"] = {
326736,
326738,
326740,
},
["Favore del Giuralama"] = {
326737,
},
["Favore del Costrutto"] = {
326739,
},
["Lama Runica di Kein"] = {
326741,
},
["Borsa di Insetti Raccapriccianti"] = {
326750,
326751,
326752,
326753,
326754,
326755,
326762,
},
["Viscidume Inquietante"] = {
326763,
},
["[DNT] Test Spell TJS"] = {
326765,
},
["Kill Credit: Slimed Player"] = {
326766,
},
["PvP World Quest Kill Tracker"] = {
326767,
},
["Door of Shadows Cosmetic Dissolve In (Infinite Wave Creature)"] = {
326768,
},
["Spirit Druids on the Move"] = {
326772,
},
["Cancel Spirit Druids on the Move"] = {
326773,
},
["Falò"] = {
326774,
327922,
},
["[DNT] Summon Theonara"] = {
326779,
},
["Calore Persistente"] = {
326786,
},
["Cosmetic - ChannelCastOmni (Revendreth Anima + Devourer Magic)"] = {
326789,
},
["Ricarica Radiosa"] = {
326790,
},
["Runa del Dissanguamento"] = {
326801,
326805,
326808,
333114,
},
["[DNT] Well 2 Cosmetic Fighters"] = {
326803,
},
["Eco del Peccato"] = {
326807,
326810,
},
["[DNT] Negative Ping"] = {
326811,
387750,
},
["Cosmetic Illusion Behavior"] = {
326812,
},
["Armamenti dei Kyrian"] = {
326813,
},
["Armamenti di Maldraxxus"] = {
326814,
},
["Armamenti dei Silfi"] = {
326815,
},
["Armamenti dei Venthyr"] = {
326816,
},
["Tessibosco Intricato dei Silfi"] = {
326818,
},
["Difensore Kyrian Venerabile"] = {
326819,
},
["Lama d'Ossa Storica di Maldraxxus"] = {
326820,
},
["Reliquia Antica dei Venthyr"] = {
326821,
},
["Presenza Dispotica"] = {
326825,
326826,
448843,
},
["[DNT] Play RTC: Meet the Archon"] = {
326828,
},
["Indurimento Guscio"] = {
326830,
},
["Sottomissione al Dubbio"] = {
326834,
328441,
334039,
},
["Maledizione della Soppressione"] = {
326836,
},
["Rilascio Chiave"] = {
326839,
326841,
326842,
326843,
326844,
326845,
329250,
329251,
},
["Dispersione del Peccato"] = {
326846,
326847,
},
["Covata Incombente"] = {
326848,
},
["Peccato Disperso"] = {
326849,
},
["Prezzo di Sangue"] = {
326851,
326857,
326858,
326988,
326994,
327373,
327436,
328527,
328842,
339188,
339196,
},
["Baluardo Rovinoso"] = {
326853,
326863,
},
["Teleport - Sinfall"] = {
326854,
},
["Runa della Protezione Magica"] = {
326855,
326864,
326867,
333115,
356337,
},
["Evocazione: Trasporto a Oblio del Peccato"] = {
326856,
},
["Mantenimento Evocazione: Trasporto a Oblio del Peccato"] = {
326859,
},
["Ordine Caduto"] = {
326860,
327001,
327004,
327005,
327006,
328284,
329434,
330905,
335684,
339482,
347826,
},
["Cosmetic Ready2HL Aura"] = {
326862,
},
["TEST - Generic Bunny Spawn Aura (DNT)"] = {
326865,
},
["Nowhere to Hide: Ride Master Foreski Vehicle"] = {
326870,
},
["Disfacimento Organico Improvviso"] = {
326871,
},
["Tentacolo di Poltiglia"] = {
326872,
326873,
329667,
329673,
336022,
},
["Morsi alla Caviglia"] = {
326874,
326875,
326878,
326879,
326922,
},
["Caviglie a Pezzi"] = {
326876,
},
["Kirin Zoccololucente"] = {
326877,
},
["Kirin Zoccololucente Cavalcabile"] = {
326880,
},
["Inseguitore Volpino Cavalcabile"] = {
326882,
},
["Larion Cavalcabile"] = {
326883,
},
["Inseguitore Volpino"] = {
326884,
},
["Larion"] = {
326885,
},
["Scatto Elusivo"] = {
326886,
},
["Volo Selvaggio"] = {
326887,
},
["Influenza del Carceriere"] = {
326894,
328048,
347790,
},
["Assorbimento Venthyr Morto"] = {
326895,
},
["[DNT] Ward Activated"] = {
326896,
344379,
},
["[DNT] Ping: By and Down Started"] = {
326897,
},
["Illusione di Nebbia Gloriosa"] = {
326898,
},
["Braccio Indolenzito"] = {
326900,
326901,
},
["[DNT] Kleia is Near"] = {
326902,
},
["Nastri Vincolati dall'Animum"] = {
326903,
},
["[DNT] Pelagos is Near"] = {
326907,
},
["Cosmetic Devourer Rift"] = {
326908,
},
["Corruzione dell'Uovo"] = {
326910,
},
["Runa dell'Isteria"] = {
326911,
326913,
326918,
333113,
},
["Bersaglio Restrittivo"] = {
326912,
355426,
},
["Assorbimento Guardie Venthyr"] = {
326916,
},
["[DNT] Conversation: Assist Helene"] = {
326917,
},
["[DNT] Movement Force Cancel"] = {
326919,
},
["Cosmetic - Stealth Ready1H Breakable (Out of Combat)"] = {
326921,
},
["Devourer Absorb VFX Review"] = {
326927,
},
["[DNT] Broken Ground"] = {
326928,
},
["[DNT] Canoe"] = {
326929,
},
["Missile: Summon Manifestation - Darkhaven [DNT]"] = {
326931,
},
["[DNT] Cookfire"] = {
326932,
},
["Individuazione Invisibilità"] = {
326934,
},
["[DNT] Big Drum"] = {
326935,
},
["Chains [DNT]"] = {
326936,
},
["Assalto a Tre Lame"] = {
326941,
326947,
326949,
326954,
326978,
326981,
327025,
327038,
327054,
327156,
327212,
},
["[DNT] Helya's Tentacles"] = {
326942,
326943,
},
["[DNT] Baby Tauren"] = {
326944,
},
["Incantesimo Bruciante"] = {
326952,
},
["Start Private TH Conversation"] = {
326955,
326957,
},
["[DNT] Ping Pelagos"] = {
326956,
336058,
367660,
},
["Cosmetic Writing w/ Quill"] = {
326962,
},
["Evocazione: Gladiatore Sfrenato"] = {
326963,
},
["Injured Ally - Kill Credit"] = {
326964,
},
["Legame Necrotico"] = {
326965,
},
["Injured Ally - Credit Aura"] = {
326966,
},
["Ondata di Anime"] = {
326970,
326972,
326979,
327008,
327009,
434711,
435802,
439851,
442664,
443404,
455804,
455857,
},
["Chiusura Cancello"] = {
326976,
},
["Runa della Sete Implacabile"] = {
326977,
326984,
},
["Cosmetic - Eat/Drink (Trigger Emote)"] = {
326985,
},
["Knockback Test"] = {
326986,
},
["Holding Chisel + Slime Work (Sitting)"] = {
326989,
},
["Assoluzione di Keltesh"] = {
326990,
},
["Fede Spinosa"] = {
326991,
338388,
338389,
},
["Periodic: Cast Missile  [DNT]"] = {
326992,
},
["Summon Manifestation - Darkhaven[DNT]"] = {
326995,
},
["Evocazione: Melma Miscibile"] = {
326996,
},
["Abom Rider - Anim Overrides"] = {
326998,
},
["Richiamo Acchiappamosche"] = {
327002,
327003,
},
["Cosmetic - Eat Breakable (Orc Steak)"] = {
327010,
},
["Cosmetic Anima Drain (Venthyr Target)"] = {
327011,
},
["Cosmetic Anima Drain (Ghoul Target)"] = {
327015,
},
["Freccia d'Aiuto di Torgast"] = {
327017,
},
["Depraved Harvest [DNT]"] = {
327018,
},
["Potenziamento Affine"] = {
327022,
327139,
338411,
338525,
344991,
},
["Raffica Punzecchiante"] = {
327023,
327024,
},
["Zoppicamento"] = {
327029,
},
["Motivazione Istantanea"] = {
327030,
},
["Credit - Participated in Atonement Ritual [DNT]"] = {
327031,
},
["Protezione Affine"] = {
327037,
},
["[DNT] Clear Tracking Quests"] = {
327043,
327045,
327046,
398640,
417004,
422471,
},
["Canalizzatore d'Animum Recuperato"] = {
327048,
},
["Larva di Baco da Seta Cullata"] = {
327049,
},
["Rivestimenti Eterni Recuperati"] = {
327050,
},
["Risonatore Arcontico Recuperato"] = {
327051,
},
["[DNT] Eridia's Hammer"] = {
327053,
},
["Gormino Cullato"] = {
327060,
},
["Caricamento Gemma Midollare"] = {
327066,
},
["Potenziamento Gemma Midollare"] = {
327069,
},
["Focus Affine"] = {
327071,
327148,
327149,
},
["Gemma Smussata"] = {
327073,
},
["Runecarver Backstory Converstation (DNT)"] = {
327074,
},
["Boccone Viscido"] = {
327076,
327077,
327305,
327311,
327589,
327590,
327591,
327593,
327594,
327595,
339213,
339214,
339215,
339216,
345681,
345689,
346107,
},
["Runa dell'Apocalisse"] = {
327082,
327087,
333116,
},
["Sogno dell'Ombra"] = {
327083,
},
["Fuori dal Sogno"] = {
327084,
},
["Ripristino Costrutto"] = {
327090,
329065,
329066,
},
["Duplicato Abominevole"] = {
327091,
},
["Credit - Questioned Soul of Keltesh [DNT]"] = {
327094,
},
["Bwonsamdi"] = {
327103,
327117,
327742,
327743,
327744,
327745,
327747,
327756,
327862,
329919,
329938,
331583,
334097,
334101,
334552,
334628,
334635,
334744,
},
["Urto di Silfaglia"] = {
327104,
327195,
327257,
327264,
327276,
329481,
329578,
329604,
331840,
337436,
345727,
347480,
440169,
440196,
},
["Eliminazione di Kaal Parte 1"] = {
327106,
},
["Eliminazione di Kaal Parte 2"] = {
327109,
},
["Eliminazione di Kaal Parte 0"] = {
327111,
},
["Temprato dal Fuoco"] = {
327112,
},
["In Sogno"] = {
327113,
},
["Manifestazione Imbottigliata"] = {
327114,
327120,
328087,
},
["Cancel Tempered by Fire Aura"] = {
327115,
},
["[DNT] Force Demon Creator to Summon Enemy"] = {
327118,
},
["[DNT] Summon Enemy"] = {
327119,
},
["[DNT] Fly Wounded"] = {
327121,
},
["[DEBUG] Add Sin Stack"] = {
327124,
},
["[DEBUG] Remove Sin Stack"] = {
327126,
},
["Riparazione Carne"] = {
327127,
327130,
327134,
327884,
},
["Sabriel la Fendiossa"] = {
327136,
},
["[DNT] Corrupted Bell"] = {
327141,
327142,
327143,
},
["Chiamata alla Pietra"] = {
327145,
},
["Strato della Base della Fauce"] = {
327150,
},
["[DNT] Talking Heads 01B"] = {
327152,
},
["Pestasangue Soddisfatti"] = {
327160,
},
["Cattura dei Sogni"] = {
327166,
},
["Primo Nemico Sconfitto"] = {
327167,
},
["Ping Overburdened Soul [DNT]"] = {
327168,
},
["[DNT] Ping Controller"] = {
327170,
473479,
1216752,
},
["[DNT] Kill Credit: All Burdens"] = {
327174,
},
["[DNT] Kill Credit: Fragment"] = {
327175,
},
["Volo: Boss 1"] = {
327176,
345725,
},
["Riparazione Specchio"] = {
327180,
346455,
},
["Volo: Inizio"] = {
327181,
},
["Minaccia della Spora Marcescente"] = {
327182,
327254,
},
["Volo: Boss 3"] = {
327183,
327184,
},
["Mostruoso"] = {
327187,
},
["Create Fractured Anima Crystal [DNT]"] = {
327190,
},
["Totem"] = {
327191,
},
["Emote Work"] = {
327198,
},
["UI: Miserable [DNT]"] = {
327199,
},
["UI: Uncomfortable [DNT]"] = {
327200,
},
["UI: Happy [DNT]"] = {
327201,
},
["UI: Elated [DNT]"] = {
327202,
},
["Richiamo di Atticus"] = {
327203,
327204,
},
["[DNT] Scene: Jailer Intro"] = {
327205,
327206,
},
["[DNT] Carry Baine"] = {
327208,
},
["[DNT] Credit: Anduin Defended"] = {
327213,
},
["Atmosfera: Caotica"] = {
327214,
},
["Atmosfera: Pulita"] = {
327215,
},
["Atmosfera: Sicura"] = {
327216,
},
["Atmosfera: Pericolosa"] = {
327217,
},
["Atmosfera: Modesta"] = {
327218,
},
["Atmosfera: Decadente"] = {
327219,
},
["Atmosfera: Entusiasmante"] = {
327220,
},
["Atmosfera: Rilassante"] = {
327221,
},
["Atmosfera: Informale"] = {
327222,
},
["Atmosfera: Formale"] = {
327223,
},
["Lua Table Test"] = {
327226,
},
["Ordine: Devastazione"] = {
327227,
},
["Eruzione della Piaga"] = {
327233,
327234,
327235,
327236,
327237,
327238,
327239,
327272,
1315048,
1315049,
1315050,
},
["Schiacciamento Spinale"] = {
327240,
},
["[DNT] Cinematic Scale"] = {
327244,
},
["Carica d'Animum"] = {
327246,
327247,
327248,
327249,
327251,
327252,
327253,
339806,
350636,
350913,
},
["Volo: Boss 4"] = {
327250,
327265,
327266,
327268,
327269,
327281,
327283,
},
["Marchio del Pentimento"] = {
327255,
},
["Sfiato d'Animum"] = {
327256,
},
["Lancio Gormino"] = {
327259,
339634,
346010,
},
["Impatto Gormino"] = {
327260,
339635,
},
["Ride Gryphon Confirm (DNT)"] = {
327261,
},
["Detonazione d'Animum Caricata"] = {
327262,
},
["Trappola d'Animum"] = {
327271,
327287,
327295,
327322,
327621,
327622,
},
["Reindirizzamento Elementale"] = {
327273,
327277,
327282,
},
["Fronte Gelido"] = {
327284,
327327,
327330,
382110,
382113,
382114,
413275,
413292,
436573,
436574,
436575,
436577,
451989,
1316445,
1316446,
1316447,
},
["Salto a Destra"] = {
327285,
327286,
327288,
327290,
327292,
327293,
},
["1.500 Stigia"] = {
327289,
},
["[DNT] Toss Gormling"] = {
327291,
336070,
},
["Discover: VIP 16 [DNT]"] = {
327297,
},
["Select: VIP 16 [DNT]"] = {
327298,
},
["RSVP: Testaroccia"] = {
327299,
},
["Unselect: VIP 16 [DNT]"] = {
327300,
},
["Select: VIP 17 [DNT]"] = {
327301,
},
["Discover: VIP 17 [DNT]"] = {
327302,
},
["RSVP: VIP 17"] = {
327303,
},
["Unselect: VIP 17 [DNT]"] = {
327304,
},
["Select: VIP 18 [DNT]"] = {
327306,
},
["Discover: VIP 18 [DNT]"] = {
327307,
},
["RSVP: VIP 18"] = {
327308,
},
["Unselect: VIP 18 [DNT]"] = {
327309,
},
["Select: VIP 19 [DNT]"] = {
327310,
},
["Discover: VIP 19 [DNT]"] = {
327312,
},
["RSVP: VIP 19"] = {
327313,
},
["Unselect: VIP 19 [DNT]"] = {
327314,
},
["Select: VIP 20 [DNT]"] = {
327316,
},
["Discover: VIP 20 [DNT]"] = {
327317,
},
["RSVP: VIP 20"] = {
327318,
},
["Unselect: VIP 20 [DNT]"] = {
327319,
},
["[DNT] Forsworn Avoidance"] = {
327323,
327324,
},
["[DNT] Picking Up"] = {
327328,
},
["Fradicio d'Animum"] = {
327329,
},
["Arma Infusa"] = {
327331,
327653,
},
["[DNT] Can Pick Up Gormling"] = {
327335,
},
["Evocazione: Ritorno Gormino"] = {
327337,
339636,
346011,
},
["Caotica"] = {
327339,
327446,
},
["Pulita"] = {
327340,
327447,
336512,
},
["Pericolosa"] = {
327342,
327449,
},
["Modesta"] = {
327343,
327450,
333163,
},
["Decadente"] = {
327344,
327451,
346750,
},
["A Caccia!"] = {
327345,
327350,
327423,
},
["Entusiasmante"] = {
327346,
327452,
333322,
},
["Informale"] = {
327348,
327454,
},
["Formale"] = {
327349,
327455,
335870,
},
["Ecila il Ghiro"] = {
327352,
423852,
},
["Presa Primeva"] = {
327353,
327359,
327418,
327555,
335033,
344378,
344380,
344397,
344399,
344416,
},
["Evocazione: Fiutacadaveri"] = {
327360,
333524,
},
["[DNT] Splints"] = {
327362,
},
["Torcia dell'Umiltà"] = {
327363,
},
["Comando Disciplinare"] = {
327365,
327371,
},
["Disciplinary Command - Frost Aura (DNT)"] = {
327366,
},
["Amanita Commestibile"] = {
327367,
},
["Disciplinary Command - Fire Aura (DNT)"] = {
327368,
},
["Disciplinary Command - Arcane Aura (DNT)"] = {
327369,
},
["Trinary Efflux"] = {
327372,
},
["Star Shower"] = {
327374,
},
["Chase the Sun"] = {
327376,
},
["Dark Star"] = {
327377,
},
["Steel Leaves"] = {
327378,
},
["Ethereal Shape"] = {
327379,
},
["Personal Growth"] = {
327380,
},
["Master of Shapes"] = {
327381,
},
["Continuing Stampede"] = {
327382,
},
["Controlled Affinity"] = {
327383,
},
["High Winds"] = {
327384,
},
["Vento della Piaga"] = {
327391,
327392,
327394,
327395,
327398,
327431,
327543,
329964,
329966,
},
["Agonia Condivisa"] = {
327399,
327400,
327401,
327402,
328763,
1259825,
1272038,
1273338,
},
["Artigliamassacro Colossale"] = {
327405,
},
["Infusione di Mojo"] = {
327406,
335032,
},
["Ragno da Guerra Malvagio"] = {
327407,
327408,
},
["Sigillo Vincolante"] = {
327409,
},
["Sphere of Displacement Cosmetics"] = {
327410,
},
["Calcadistorsioni"] = {
327412,
},
["Pugno Ribelle"] = {
327413,
},
["Purificazione Dubbio"] = {
327417,
},
["Ti avevano avvertito..."] = {
327421,
},
["Grazia Lugubre"] = {
327425,
},
["Dominio Infranto"] = {
327426,
327427,
},
["Viaggio a Selvarden"] = {
327428,
},
["Tocco della Fauce"] = {
327430,
327433,
},
["Ping Tirnenn Greeter"] = {
327434,
},
["Caduta Foglie"] = {
327435,
328768,
},
["[DNT] Ping Paragon"] = {
327445,
},
["[DNT] Instructor Ping"] = {
327460,
},
["Animum Turbolento"] = {
327462,
327464,
},
["Stato della Piaga"] = {
327466,
},
["Schizzo d'Animum"] = {
327476,
},
["Cosmetic Sleep State"] = {
327477,
},
["Lancia Nera"] = {
327481,
},
["Plague Cosmetic"] = {
327484,
},
["Raccolta di Rune"] = {
327486,
},
["Canalizzazione della Piaga"] = {
327487,
},
["Sumon Area Trigger"] = {
327488,
},
["Potenziale Esteso"] = {
327489,
327495,
},
["Slimed Cosmetic"] = {
327490,
327494,
328964,
},
["Frammenti Glaciali"] = {
327492,
327498,
},
["Affondo Evasivo"] = {
327497,
327503,
327610,
},
["\"Welcome to Ardenweald\" Conversation"] = {
327500,
},
["[DNT] Uther Callout"] = {
327502,
},
["Nella Notte"] = {
327507,
327530,
327533,
},
["Catene Piumate"] = {
327513,
},
["Aculeo della Palude"] = {
327515,
},
["[DNT] Cauldron Escort"] = {
327522,
328597,
},
["Portale: Bastione"] = {
327523,
462556,
},
["Immunità ai Danni"] = {
327526,
1282186,
1297619,
},
["Bolla della Gabbia dell'Alienatore"] = {
327529,
},
["Evocazione: Falena"] = {
327534,
},
["9.0 Ardenweald - Garden - Deity - Generic - Thank you"] = {
327535,
},
["Preghiera Gloriosa"] = {
327536,
327562,
327563,
},
["Combustione Eterea"] = {
327541,
},
["Pericolosamente Sospetto"] = {
327542,
},
["Slime Tentacle Cosmetic"] = {
327544,
327545,
327546,
327547,
},
["Richiamo di Marz"] = {
327556,
327557,
},
["Baccaluna in Movimento"] = {
327558,
},
["Annullamento Baccaluna in Movimento"] = {
327559,
},
["Baccaluna Seguita"] = {
327560,
},
["Play Movie - Teleport"] = {
327570,
},
["Raggio Mano Sinistra"] = {
327572,
},
["Raggio della Gabbia dell'Alienatore"] = {
327573,
},
["Ping Guards"] = {
327575,
327576,
},
["[DNT] Play RTC: Soulbind with Kleia"] = {
327578,
},
["Raggio Mano Destra"] = {
327579,
},
["Richiamo di Bollirose"] = {
327580,
331279,
351967,
},
["[DNT] Ping: DK Last Stand"] = {
327582,
},
["[DNT] Event: DK Last Stand"] = {
327583,
},
["Evocazione: Dolore"] = {
327588,
},
["Rimozione Giglio Notturno"] = {
327592,
},
["Scala +25%"] = {
327601,
},
["Impeding Brood Spell Visuals"] = {
327602,
},
["Valzer del Sangue"] = {
327615,
327616,
327619,
327721,
327722,
327723,
327724,
327725,
327726,
327727,
327728,
342848,
342852,
342853,
346800,
346824,
346833,
346836,
},
["Fischio"] = {
327618,
1257858,
},
["Kill Credit: Start Scenario [DNT]"] = {
327620,
},
["Schiaccianime"] = {
327646,
389985,
1242284,
},
["Conflitto Interiore"] = {
327647,
327648,
},
["Anima Schiacciata"] = {
327649,
},
["Lancio Barile di Piaga"] = {
327650,
327739,
340441,
340453,
},
["Benvenuti a Selvarden"] = {
327652,
},
["Guardiani Silfi"] = {
327661,
337439,
},
["Cancel Hjalmar (DNT)"] = {
327663,
},
["[DNT] Event: Shacklers Spawn"] = {
327673,
},
["Salva Oscura"] = {
327675,
327683,
327692,
327693,
328033,
},
["Guardiano Silfide"] = {
327694,
},
["Evocazione: Spriggan"] = {
327696,
328425,
},
["[DNT] Conversation"] = {
327698,
327717,
327718,
327719,
328001,
348149,
348150,
348151,
348152,
348153,
348154,
348155,
348156,
358350,
358351,
365114,
365115,
365116,
365118,
365164,
365197,
365415,
368933,
368934,
368988,
406224,
406228,
406679,
406748,
406749,
406750,
407328,
407861,
407863,
416280,
417849,
421610,
421611,
421735,
422537,
429366,
429368,
434390,
455964,
455998,
456008,
456013,
456018,
456483,
456582,
456583,
456734,
457885,
459288,
462396,
462397,
463546,
472608,
472609,
472610,
472611,
472942,
473835,
473879,
473888,
473894,
473905,
1216510,
1226878,
1226985,
1227188,
1227774,
1231789,
1238157,
1239381,
1239463,
1239473,
1239474,
1240096,
1241605,
1241681,
1241726,
1241802,
1241803,
1242809,
1243280,
1243283,
1243284,
1247634,
1247646,
1247694,
1248476,
1250883,
1259917,
1260234,
1260246,
1261582,
1261701,
1261848,
1262091,
1262296,
1262347,
1263024,
1264519,
1270912,
1276208,
1280885,
1282092,
1286095,
1286152,
1286195,
1286220,
1286227,
1286374,
1286392,
1286409,
1286546,
1286587,
1286660,
1287007,
1287037,
1292409,
1292410,
1292411,
},
["Silfide Infuriato"] = {
327703,
342132,
},
["Silfide Benevolo"] = {
327710,
},
["Obolo Eccessivo"] = {
327713,
},
["[DNT] Conversation Cover"] = {
327716,
400778,
400795,
},
["Ride Darkhaven Carriage - Clean Up"] = {
327720,
},
["[DNT] Cosmetic Channel"] = {
327729,
327730,
327734,
343505,
1226593,
1226615,
1259405,
1259406,
1259448,
1259449,
1259478,
1259479,
1264056,
1264057,
},
["Icona"] = {
327735,
327736,
327737,
327738,
},
["[DNT] Giggling"] = {
327746,
},
["[DNT] Summon Shackler 01"] = {
327748,
},
["[DNT] Summon Shackler 02"] = {
327749,
},
["[DNT] Summon Shackler 03"] = {
327750,
},
["[DNT] Summon Shackler 04"] = {
327751,
},
["[DNT] Summon Shacklers"] = {
327752,
},
["Trappola Frangianime"] = {
327753,
327754,
327755,
336575,
336579,
},
["Armamenti del Frangifede"] = {
327758,
327759,
},
["Pozzo della Negazione"] = {
327761,
327762,
327765,
348040,
356922,
361254,
},
["Decreto: Favore della Baronessa Vashj"] = {
327766,
},
["Decreto: Stima della Baronessa Vashj"] = {
327767,
},
["Canto della Fine"] = {
327768,
},
["Decreto: Dono della Baronessa Vashj"] = {
327769,
},
["Campane Dissonanti"] = {
327775,
327794,
327801,
327802,
327805,
},
["Kill Credit: First Cave"] = {
327776,
},
["Kill Credit: Followed the Fairy"] = {
327777,
},
["Sfera del Vincolo"] = {
327778,
},
["Predatore della Notte"] = {
327779,
327796,
327804,
327810,
327815,
327849,
332213,
334873,
361742,
361743,
361744,
361745,
361746,
361783,
361785,
366161,
366162,
366163,
366164,
366174,
378766,
},
["Inno della Distruzione"] = {
327780,
},
["UI: Very Happy [DNT]"] = {
327781,
},
["Risolutezza Incrollabile"] = {
327782,
327783,
327785,
329570,
},
["[DNT] Carry Maldraxxus Crate"] = {
327784,
},
["Guardia Inflessibile"] = {
327787,
327788,
327828,
334842,
},
["[DNT] Ping: Soul Anchor"] = {
327791,
328610,
},
["Conversation Start"] = {
327792,
327833,
327834,
327835,
327836,
},
["Canto Funebre della Rovina"] = {
327793,
452164,
},
["Animazione Urna"] = {
327798,
},
["Urna Potenziata"] = {
327803,
},
["Evocazione: Cork"] = {
327807,
327964,
},
["Vincolo Enigmatico"] = {
327809,
327816,
327817,
367321,
},
["Night Hunter"] = {
327813,
},
["Update Score [DNT]"] = {
327819,
},
["Kill Credit: Search For Clues"] = {
327822,
},
["Germoglio di Treant"] = {
327824,
},
["Peperone in Decomposizione"] = {
327825,
},
["Carne Pepata in Decomposizione"] = {
327829,
},
["Ramoscello Rinvigorente"] = {
327831,
343656,
343657,
},
["Tocco della Notte"] = {
327842,
361784,
},
["Favore della Baronessa Vashj"] = {
327847,
},
["Scarto Cianfrusaglie"] = {
327848,
469258,
},
["Stima della Baronessa Vashj"] = {
327850,
},
["Dono della Baronessa Vashj"] = {
327856,
},
["Borsa di Saronite"] = {
327857,
330001,
},
["Incisione Circolo Rituale"] = {
327859,
},
["[DNT] Activating"] = {
327866,
327871,
327896,
},
["Ricerca Detrito"] = {
327867,
},
["Cork Sibilotto"] = {
327873,
343534,
},
["Beccoinfetto"] = {
327878,
327882,
328029,
369254,
},
["[DNT] Kill Workshop Trash"] = {
327883,
},
["Tormento Eruttante"] = {
327885,
1236962,
1236964,
1236965,
1236973,
},
["Crystal of Phantasms Cosmetics"] = {
327886,
},
["Cristallo di Fantasmi"] = {
327887,
328133,
328171,
},
["Fervore di Bwonsamdi"] = {
327893,
331547,
},
["Frantumazione di Saronite"] = {
327897,
},
["Registrazione Completa"] = {
327898,
},
["Spiriti Sfuggenti"] = {
327899,
340756,
340758,
},
["Posa Drammatica"] = {
327900,
},
["Evocazione: Spirito Sfuggente"] = {
327901,
},
["Fixate Cosmetics and Whisper"] = {
327903,
},
["Upgrade Catalyst To Epic (temp name)"] = {
327904,
},
["Vandalismo"] = {
327907,
327909,
352300,
352301,
400218,
414764,
414766,
},
["VIPs: First Greeting [DNT]"] = {
327908,
},
["Seme di Selvarden"] = {
327910,
342202,
347694,
347758,
347759,
},
["Spuntoni"] = {
327915,
327918,
328792,
328809,
331282,
331285,
331301,
331302,
331306,
331307,
333040,
333047,
333051,
333054,
333066,
333158,
333160,
333565,
333568,
333571,
333581,
333582,
333583,
333590,
333593,
333595,
338324,
},
["[DNT] Boss Emote at Self"] = {
327917,
327919,
327931,
413949,
413950,
433730,
434632,
450897,
454994,
454995,
473908,
473914,
1237027,
1271781,
1280278,
1280592,
1308899,
1308900,
1308901,
1308920,
1308921,
1312015,
},
["Anello di Spettrombra"] = {
327920,
332039,
332074,
338978,
},
["Collana di Spettrombra"] = {
327921,
332040,
332075,
338977,
},
["Intrappolamento Mefil"] = {
327923,
},
["Seme del Bastione"] = {
327924,
},
["Trigger the Trap"] = {
327927,
327929,
346740,
},
["[DNT] Hold Chains"] = {
327933,
},
["Ghoul Cinereo"] = {
327936,
},
["Prosciugamento Colosso"] = {
327950,
327951,
},
["Falce"] = {
327953,
343616,
343617,
343619,
343620,
343621,
},
["Fiala di Animum Condensato"] = {
327955,
327956,
327957,
327958,
327961,
},
["Bell Tribute Tracking Aura 01"] = {
327966,
},
["Benedizione della Grazia Purificata"] = {
327974,
},
["Benedizione del Potere Purificata"] = {
327975,
},
["Benedizione della Fermezza Purificata"] = {
327976,
},
["Steward Cooldown Reset [DNT]"] = {
327978,
},
["[DNT] Ping Clones"] = {
327986,
355399,
359441,
362004,
369242,
369245,
383702,
385433,
386337,
392852,
472669,
},
["[DNT] Cancel Conversation 01"] = {
327987,
},
["[DNT] Cancel Conversation 02"] = {
327988,
},
["[DNT] Cancel Conversation 03"] = {
327989,
},
["Pelledura Migliorata"] = {
327993,
},
["Sollevamento Risonante"] = {
327994,
},
["Ricordi Incoerenti"] = {
327996,
},
["[DNT] Override Volatile Faction"] = {
327997,
},
["Modificatore Velocità -20%"] = {
327998,
},
["Modificatore Velocità 50%"] = {
327999,
},
["Lancio Spore"] = {
328002,
342897,
},
["Trasporto Spazzatura"] = {
328006,
},
["Missile: Summon Trash Pile [DNT]"] = {
328007,
},
["Summon Trash Pile [DNT]"] = {
328008,
},
["Dump Trash [DNT]"] = {
328009,
},
["Smelly Trash Visuals [DNT]"] = {
328011,
},
["Fungo Vincolante"] = {
328012,
329917,
330975,
331028,
331029,
331030,
331031,
336328,
336332,
336334,
340635,
340636,
340637,
340639,
342083,
344442,
},
["Fungo Stagnante"] = {
328013,
329918,
},
["Schiusa della Palude"] = {
328017,
},
["Carica del Pidocchio del Sangue"] = {
328018,
},
["Trivellapiaga"] = {
328019,
329001,
329240,
},
["Base della Trivellapiaga"] = {
328020,
},
["Fuoco Lunare Migliorato"] = {
328023,
},
["Crescita Rigogliosa Migliorata"] = {
328025,
},
["Carry Barrel, Blue Goo, Pour"] = {
328026,
},
["Carry Barrel, Blue Goo, With Kneeling"] = {
328027,
},
["Caduto della Piaga Mangiato"] = {
328028,
},
["Questioned Bela [DNT]"] = {
328030,
},
["Lancio Animum"] = {
328034,
},
["Bombardamento di Saronite"] = {
328038,
328039,
328040,
328043,
},
["Condition Aura"] = {
328044,
329045,
333934,
338281,
342029,
342030,
},
["\"Aid for the Forest\" Conversation"] = {
328045,
},
["Baccelli sul Carro"] = {
328049,
},
["[DNT] Teleport to Safe Loc"] = {
328052,
337273,
337279,
465544,
465691,
465797,
},
["Canalizzazione Arma"] = {
328058,
328415,
},
["9.0 Ardenweald - Garden - DEBUG - Gardentaur - 1h bag"] = {
328059,
},
["Furia di Piume"] = {
328062,
},
["9.0 Ardenweald - Garden - DEBUG - Gardentaur - 4h bag"] = {
328063,
},
["9.0 Ardenweald - Garden - DEBUG - Gardentaur - 8h bag"] = {
328064,
},
["9.0 Ardenweald - Garden - DEBUG - Gardentaur - weekly bag"] = {
328065,
},
["Kill Credit: Wagonmaster"] = {
328068,
},
["Furto d'Armatura"] = {
328069,
},
["Rimozione Mantenimento Veicolo"] = {
328073,
},
["Oribos Intro - Teleport to Arbiter's Room"] = {
328075,
},
["Oribos Intro - Teleport From Arbiter's Room"] = {
328076,
},
["Caduta degli (In)Degni"] = {
328079,
328086,
328089,
328090,
328091,
328103,
329864,
329866,
346432,
346436,
},
["Tiro Annientante"] = {
328080,
},
["Esplosione Morte dell'Anima"] = {
328092,
328822,
},
["Dardo della Pestilenza"] = {
328094,
},
["Caduta degli Indegni"] = {
328096,
328098,
334015,
},
["Chufa"] = {
328097,
332649,
334756,
},
["Martello Forgiato Dimenticato"] = {
328099,
328126,
328128,
328130,
328131,
345608,
},
["Lama Runica Finita"] = {
328115,
},
["Reverse Cast Ride Seat 8"] = {
328121,
},
["Benedizione dell'Estate"] = {
328123,
328620,
337438,
388007,
388009,
448227,
},
["Pietra Imperitura"] = {
328124,
},
["Trasformazione Instabile"] = {
328125,
},
["Carne alla Fiamma"] = {
328127,
328606,
329554,
329621,
329622,
329625,
329626,
329627,
329633,
330846,
330874,
330910,
333483,
335934,
336862,
342357,
350570,
350631,
350644,
391429,
391430,
},
["Restituzione Cristallo di Fantasmi"] = {
328134,
},
["Ascendente Notevole"] = {
328136,
},
["Visione Cieca"] = {
328141,
328230,
},
["Raid Rot Object Cosmetics"] = {
328157,
},
["[DNT] Reset Ping Aura"] = {
328164,
387568,
},
["Mantenimento Distanze"] = {
328165,
328168,
328182,
},
["Flag Flight Points"] = {
328167,
328194,
328200,
328202,
328207,
328223,
328226,
328227,
328238,
328246,
328247,
328249,
328255,
328267,
328356,
328358,
328359,
328361,
328364,
328366,
328371,
328373,
328375,
328376,
328379,
328381,
328384,
328385,
328386,
328387,
328388,
328419,
328420,
328426,
328428,
328449,
328455,
328459,
328460,
328469,
328478,
344387,
344390,
},
["[DNT] Player Tier Choice: Boss 1"] = {
328169,
},
["[DNT] Scene: Maw Exit"] = {
328172,
328173,
},
["Tempesta di Funghi"] = {
328176,
328177,
330422,
330423,
340480,
340481,
340492,
340633,
340634,
461446,
461447,
},
["Freddo Gelido"] = {
328179,
328181,
},
["Infezione Avvinghiante"] = {
328180,
},
["Stato Contorno"] = {
328183,
328184,
328185,
328186,
328187,
328188,
328189,
},
["Sergente Krashj"] = {
328191,
},
["Corno di Chirorrore Cavo"] = {
328192,
},
["Rimozione Chufa"] = {
328199,
},
["Martello del Dominatore"] = {
328204,
335939,
375884,
},
["[DNT] Ping Xandria to Fly Up in Separation Chamber"] = {
328208,
},
["[DNT] Begin Sin'dane Convo"] = {
328209,
},
["9.0 Ardenweald - Garden - Tutorial - Harvest Pod Kill Credit"] = {
328213,
},
["Clarino d'Ebano"] = {
328215,
328216,
328218,
328221,
328224,
},
["Kill Credit: Master Sha'lor"] = {
328228,
},
["Chisel Stone [DNT]"] = {
328229,
},
["Spiriti Selvatici"] = {
328231,
328757,
328837,
337434,
},
["Standing Portal Visual A"] = {
328232,
},
["9.0 Oribos intro - Activate Bastion Gate - Credit"] = {
328234,
},
["Grounded Portal Visual A"] = {
328235,
},
["Trigger Portal Cosmetics A"] = {
328237,
},
["Attrezzi del Dragatore"] = {
328241,
},
["[PH] Potency Conduit - Class - Spec - Potency Trait 1"] = {
328242,
},
["Frantumazione Rubino"] = {
328254,
335540,
},
["Il Passato è Passato"] = {
328257,
328868,
328900,
},
["Sempre Dritto"] = {
328258,
328925,
328926,
},
["[DNT] Set World State: Tier 1"] = {
328259,
},
["Mantra Focalizzante"] = {
328261,
328738,
},
["Paramenti Purificati"] = {
328263,
},
["Vincolo d'Amicizia"] = {
328265,
458791,
},
["Meditazione in Combattimento"] = {
328266,
328908,
328913,
328917,
345861,
},
["[DNT] Set World State: Tier 2"] = {
328268,
},
["[DNT] Set World State: Tier 3"] = {
328269,
},
["[DNT] Set World State: Tier 4"] = {
328270,
},
["Marchio Selvatico"] = {
328275,
},
["Benedizione delle Stagioni"] = {
328278,
329720,
329722,
388014,
388015,
388017,
395355,
440338,
},
["Benedizione dell'Inverno"] = {
328281,
328506,
388011,
388012,
417489,
432602,
},
["Benedizione della Primavera"] = {
328282,
388013,
},
["Schivata Rapida"] = {
328286,
},
["Benedizione Arma"] = {
328288,
328292,
328293,
},
["Arma Benedetta"] = {
328289,
328290,
},
["Abominio Kyrian"] = {
328294,
},
["[DNT] Maldracite Tracking Aura"] = {
328297,
},
["[DNT] Remove a Stack of Maldracite Tracking Aura"] = {
328298,
},
["[DNT] Maldracite Ping"] = {
328299,
},
["Rigenerazione Sacra"] = {
328301,
},
["Danneggiamento"] = {
328302,
},
["Sepsi"] = {
328305,
328306,
337440,
347037,
385408,
394026,
440332,
1269128,
},
["Evocazione: Tunnel Spaziotemporale A"] = {
328308,
},
["Wormhole A Area Trigger"] = {
328309,
},
["Wormhole B Area Trigger"] = {
328310,
},
["[DNT] Summon Gormling"] = {
328311,
},
["Evocazione: Tunnel Spaziotemporale B"] = {
328312,
},
["Teletrasporto: Tunnel Spaziotemporale da A a B"] = {
328313,
},
["Teletrasporto: Tunnel Spaziotemporale da B ad A"] = {
328315,
},
["Nucleo del Mastodonte Sovraccarico"] = {
328321,
},
["Torrente d'Anima"] = {
328323,
328377,
328378,
},
["Giavellotto Insanguinato"] = {
328325,
328351,
328392,
328393,
328396,
},
["Ragno Rampicante"] = {
328326,
},
["Animum Rinvigorente"] = {
328328,
},
["Scrubbing Wall (w/ brush + bubbles)"] = {
328329,
},
["Segreti Oscuri"] = {
328332,
328336,
},
["Teletrasporto d'Ombra: Arena"] = {
328333,
},
["Entrata Rovente"] = {
328337,
345775,
},
["Richiamo Zannavenefica"] = {
328338,
328651,
},
["Zannavenefica"] = {
328339,
328342,
328343,
402124,
1282281,
1282283,
1282287,
1291718,
1306635,
1306906,
},
["Circolo del Rituale"] = {
328346,
344211,
346453,
401445,
428052,
1259801,
},
["Coro del Sadico"] = {
328348,
},
["Evocazione: Spezzatutto"] = {
328349,
},
["Mantenimento Guardiano: Spezzatutto"] = {
328350,
},
["[DNT] Ping Krusher"] = {
328352,
},
["Update PZone Auras - Demon Creator - Long Range"] = {
328354,
},
["Completamento Evocazione"] = {
328355,
},
["Ora di Andare"] = {
328357,
348445,
1218046,
},
["[DNT] Sylvanas Poof"] = {
328360,
},
["Evocazione: Orrore"] = {
328368,
},
["[DNT] Flag Quest: Jaina's Staff"] = {
328372,
},
["Straziaveleno"] = {
328380,
328394,
328395,
334900,
},
["Bossolo Coagulato"] = {
328383,
},
["Intensificazione Evocazione"] = {
328389,
},
["Animum Scaricato"] = {
328398,
328399,
328404,
328406,
},
["Furtivetti"] = {
328400,
328401,
328402,
},
["Furtivetto"] = {
328403,
},
["Maw Corpses (DNT)"] = {
328405,
},
["Summon Shandris Feathermoon (DNT)"] = {
328407,
328408,
},
["Fardello Penoso"] = {
328413,
},
["Teletrasporto: Copertura Tunnel Spaziotemporale da A a B"] = {
328422,
},
["Teletrasporto: Copertura Tunnel Spaziotemporale da B ad A"] = {
328423,
},
["Animum Toccato dal Peccato"] = {
328424,
328494,
},
["Forgiatura Lama Runica"] = {
328427,
},
["Esplosione di Baccaluna"] = {
328430,
},
["Evocazione: Tessipaura"] = {
328433,
},
["Aura dell'Intimidazione"] = {
328435,
},
["Stordimento/Morte Permanente"] = {
328436,
},
["Squarcio Dimensionale"] = {
328437,
328448,
328468,
328545,
342310,
362612,
362613,
362614,
362615,
362721,
364396,
364670,
},
["[DNT] Teleport: Forlorn Respite"] = {
328439,
328440,
335263,
},
["Annegato/Appeso Permanente"] = {
328443,
},
["[DNT] Ping: Mouths of Madness Started"] = {
328444,
},
["Crescendo Crescente"] = {
328450,
328451,
},
["Diminuendo"] = {
328452,
328458,
334811,
336420,
351733,
},
["Oppressione"] = {
328453,
328454,
362617,
},
["Sollevamento Catene"] = {
328456,
},
["Annegato/Impalato Permanente"] = {
328457,
334963,
334965,
343650,
343651,
},
["Impalato/Stordimento Permanente"] = {
328464,
},
["Picchiata Empirea"] = {
328474,
328488,
},
["[DNT] Teleport LFG Dungeon: Path of Ascension"] = {
328476,
333914,
336473,
342278,
},
["Occhi sul Bersaglio"] = {
328477,
328479,
},
["Danza Macabra"] = {
328480,
328485,
328495,
328497,
328500,
330959,
331006,
344181,
347215,
347217,
382528,
393969,
1217068,
1221039,
1221040,
1318836,
1318837,
1318838,
1318840,
1318841,
1318844,
1318960,
1320875,
1320876,
1320877,
1327885,
1327886,
1327887,
1327896,
1327914,
1327928,
1327977,
1328561,
1328562,
1328563,
1328564,
1328566,
1328571,
1328941,
1328942,
1328943,
},
["[DNT] Ping: Tentacles Kill DKs"] = {
328481,
},
["[DNT] Ping: DK Death"] = {
328482,
},
["Kill Credit: Droman Krelnor"] = {
328484,
},
["Vapori Rinvigorenti"] = {
328490,
},
["Pomander dei Silfidi"] = {
328491,
328499,
},
["Parola Sacra Superiore: Santuario"] = {
328492,
328493,
},
["[DNT] Ping: Baine Recovers"] = {
328502,
},
["Ricordi Rubati"] = {
328504,
},
["Banchetto d'Animum"] = {
328505,
339886,
},
["Benedizione dell'Oratore Oscuro"] = {
328507,
},
["Colori di Guerra dei Vorkai"] = {
328508,
},
["Ragnatela del Torpore"] = {
328511,
328513,
},
["Sussurratore dei Gorm"] = {
328515,
},
["Evocazione: Guardaguscio"] = {
328516,
},
["[DNT] Revendreth Anima Cloud"] = {
328517,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
