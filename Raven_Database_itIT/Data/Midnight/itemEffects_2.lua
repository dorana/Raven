local _, database = ...
if database.expansion ~= "Midnight" or database.spellDataLoaded then return end

local spells = {
["Paraspalle di Draconium del Combattente Verdeggiante"] = {
419036,
},
["Calzari di Draconium del Combattente Verdeggiante"] = {
419037,
},
["Cintura Foderata di Draconium del Combattente Verdeggiante"] = {
419038,
},
["Medaglione del Combattente Verdeggiante"] = {
419039,
},
["Fregio dell'Alacrità del Combattente Verdeggiante"] = {
419040,
},
["Emblema del Combattente Verdeggiante"] = {
419041,
},
["Occhiali di Stoffa del Combattente Verdeggiante"] = {
419042,
},
["Occhiali di Cuoio del Combattente Verdeggiante"] = {
419043,
},
["Occhiali di Maglia del Combattente Verdeggiante"] = {
419044,
},
["Occhiali a Piastre del Combattente Verdeggiante"] = {
419045,
},
["Creazione Scintilla dei Sogni"] = {
419168,
},
["Sete del Culto Senza Nome"] = {
419178,
},
["Uniforme d'Onice di Sangue"] = {
419220,
},
["Vesti Arcane degli Alti Studiosi"] = {
419249,
},
["Squartamento del Capoguerra"] = {
419261,
},
["Luce del Leone"] = {
419267,
},
["Cronostasi"] = {
419271,
},
["Tempofuria"] = {
419290,
},
["Urloatroce, Vigore del Capoguerra"] = {
419341,
},
["Scopa Spettrale della Veglia"] = {
419345,
},
["Talismano del Curasogni"] = {
419368,
420740,
},
["Dominio dell'Infinito"] = {
419421,
},
["Fyrn"] = {
419467,
},
["Intrico Purificante"] = {
419528,
},
["Consume Infinitea [DNT]"] = {
419543,
},
["Metronografo di Melly +++"] = {
419549,
},
["Grrloc Grandissimo"] = {
419567,
},
["Anello Animoso"] = {
419734,
},
["Anello con Sigillo del Teurgo"] = {
419739,
},
["Piccola Alazzurra"] = {
419773,
},
["[DNT] Slime Glob Looted Event"] = {
419776,
},
["[DNT] On Looted Send Event"] = {
419813,
419816,
},
["Set: Vessillo dell'Accolito dell'Infinito"] = {
419820,
},
["Falò Acceso"] = {
419822,
},
["Fragranze delle Spore"] = {
420046,
},
["Medaglia della Conquista"] = {
471864,
},
["Bocciolo Sfarfallante"] = {
420085,
},
["Congelamondi Azzurro"] = {
420097,
},
["Innaffiatura Pianta"] = {
469643,
},
["[DNT] Secrets - Toast - Found Clue"] = {
420213,
},
["[DNT] Secret Complete"] = {
420215,
},
["Specchio dell'Umiltà"] = {
420343,
},
["Paramenti della Rinascita di Grigiomanto"] = {
420359,
},
["Benedizioni della Rinascita di Grigiomanto"] = {
420361,
},
["Esoscheletro Interconnesso di Saronite"] = {
420362,
},
["Armamenti Interconnessi di Saronite"] = {
420365,
},
["Fiamme del Blasfemo di Nathreza"] = {
420366,
},
["Lame del Blasfemo di Nathreza"] = {
420367,
},
["Vesti del Guardiano Posseduto"] = {
420368,
},
["Arsenale del Guardiano Posseduto"] = {
420369,
},
["Gioielli della Chiamata Irresistibile"] = {
420370,
},
["Strumenti della Chiamata Irresistibile"] = {
420371,
},
["Trofei del Campione Selvaggio"] = {
420372,
},
["Aggressione del Campione Selvaggio"] = {
420373,
},
["Pietra del Ritorno Terrigena dell'Abitante del Profondo"] = {
420418,
},
["Vessillo del Magistro da Battaglia"] = {
420520,
},
["Incantamento del Magistro da Battaglia"] = {
420521,
},
["Totem Druidico"] = {
420578,
},
["Scaglie dell'Incettatore d'Argento"] = {
420596,
},
["Tesoro dell'Incettatore d'Argento"] = {
420597,
},
["Mimetizzazione del Lottatore Cornolesto"] = {
420598,
},
["Preferenza del Lottatore Cornolesto"] = {
420599,
},
["Imminenza dell'Esecutore di Krag'wa"] = {
420600,
},
["Attrezzi dell'Esecutore di Krag'wa"] = {
420601,
},
["Impostazione Appunti di Eadward"] = {
420649,
},
["[DNT]  Prologue Skip Prompt"] = {
420655,
},
["Burraschio"] = {
420759,
},
["Lame Kaldorei della Tradizione"] = {
421070,
},
["Evocazione: Disco dei Titani"] = {
421085,
},
["Pietra del Ritorno di Medivh"] = {
421147,
},
["Tracciamento Percorso"] = {
421225,
},
["Chiave dei Titani di Tyr"] = {
421255,
},
["[DNT] 10.2.0 Mount Unlock - Q2 - Ash's Book Read"] = {
421426,
},
["Piccolo Maggz"] = {
421516,
},
["Birretto"] = {
421645,
},
["Set: Ornamenti del Protettore Kaldorei"] = {
421666,
},
["Grifone della Tempesta Giocattolo"] = {
421692,
},
["Arsenale: Cassa di Armi Cosmiche"] = {
421823,
},
["Innaffiatoio Incantato"] = {
421843,
},
["Cristallo Focalizzante Titanico"] = {
421889,
},
["Chiave del Blocco Titanico"] = {
421891,
},
["Cubo Energetico Titanico"] = {
421892,
},
["Condensatore Titanico Grande"] = {
421894,
},
["Dono della Vendetta dell'Orso"] = {
421990,
},
["Posizionamento Scaltro del Cappello"] = {
422008,
},
["Avviatore del Teletrasporto"] = {
422059,
},
["Sorbetto all'Acquavite Senza Zucchero"] = {
422075,
},
["Piantina Infuocata"] = {
422081,
422083,
},
["Belor'relos, l'Invocasole"] = {
422141,
},
["Maelstrom Solare"] = {
422146,
},
["Pietra del Ritorno delle Fiamme"] = {
422284,
},
["Bandoliera delle Lame Distorte"] = {
422297,
},
["Lama Inglobata"] = {
422303,
},
["Guida di Erden"] = {
422326,
},
["Guida di Lydiara"] = {
422327,
},
["Guida di Shalasar"] = {
422328,
},
["Set: Vesti del Campione dei Reietti"] = {
422437,
},
["Ramo dell'Antico Tormentato"] = {
422440,
},
["Radici dell'Antico Tormentato"] = {
422441,
},
["Marchio con Sigillo Cataclismico"] = {
422479,
},
["Coraceronte Verdeggiante"] = {
422486,
},
["Set: Visori Calibrati Cromaticamente"] = {
422554,
},
["Set: Occhiali Bio-Ottici Calibrati Cromaticamente"] = {
422556,
},
["Set: Armatura Retinica Calibrata Cromaticamente"] = {
422557,
},
["Set: Cannoni Craniali Calibrati Cromaticamente"] = {
422579,
},
["Set: Visori Ectoplasmatici Calibrati Cromaticamente"] = {
422580,
},
["Cuordirabbia Contaminato"] = {
422652,
},
["Set: Vesti del Cavalcatempesta"] = {
422666,
},
["Set: Vesti del Cavalcatempesta Tonante"] = {
422722,
},
["Unione Resti dell'Elementale"] = {
422739,
},
["Druid Feral 10.2 Class Set 2pc"] = {
422747,
},
["Druid Feral 10.2 Class Set 4pc"] = {
422748,
},
["Rabbia d'Ombrofuoco"] = {
422750,
},
["Fungo Salutare"] = {
422840,
},
["Fungo della Maestria"] = {
422842,
},
["Fungo Rapido"] = {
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
["Distintivo dell'Amicizia di Smeraldo di Pip"] = {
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
["Evocatore della Devastazione, Set di Classe, 10.2, 2 Pezzi"] = {
422870,
},
["Evocatore della Devastazione, Set di Classe, 10.2, 4 Pezzi"] = {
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
["Fuso Srotolato di Nymue"] = {
422953,
422956,
},
["Frozenheart's Wrath - 1 [DNT]"] = {
422973,
},
["Ceneri dell'Anima Ardente"] = {
423021,
},
["Set: Divisa di Amirdrassil"] = {
423067,
},
["Cristallo Scintillante"] = {
423074,
},
["Divinazione della Fiamma Primordiale"] = {
423124,
},
["Cristallo della Dispersione Depredato"] = {
423404,
},
["Globo Ripristinato"] = {
423408,
},
["Bocciolo di Amirdrassil"] = {
423418,
},
["Sussurri Deboli del Sogno"] = {
423532,
},
["Sussurri Tangibili del Sogno"] = {
423537,
},
["Pozione del Cammino Acquatico Instabile"] = {
423637,
},
["Pepe Festivo"] = {
423674,
},
["Mezzo-Ricordo del Sovronirico"] = {
423721,
},
["Presa Sovronirica"] = {
423764,
},
["Conoscenza dei Flussi Temporali"] = {
423860,
471543,
1229052,
1258529,
},
["Difensori Sovramici"] = {
423865,
},
["Cervonirico Fiorente"] = {
423871,
},
["Cervonirico Toccasole"] = {
423873,
},
["Evocazione: Custode della Primavera"] = {
423875,
},
["Evocazione: Supporto dell'Inverno"] = {
423876,
},
["Cervonirico Riacceso"] = {
423877,
},
["Marchio di Q'onzu"] = {
423878,
},
["Custode della Primavera"] = {
423880,
},
["Cervonirico Lunare"] = {
423891,
},
["Supporto dell'Inverno"] = {
423902,
},
["Boccioli del Sogno Danzanti"] = {
423905,
},
["Roccia Preferita di Moragh"] = {
423920,
},
["Piuma Verdeggiante di Ori"] = {
423921,
},
["Zanna di Zannacupa Frenetica"] = {
423925,
},
["Runa di Crinierombra"] = {
423926,
},
["Pizzico di Magia del Sogno"] = {
423927,
},
["Condivisione Erbonirica Lacera"] = {
423947,
},
["Ombrovincolo"] = {
423972,
},
["Signore del Fuoco Vincolato alle Rune"] = {
424009,
},
["Stendardo della Celebrazione Raggelante"] = {
424022,
},
["Impugnatura di Spore Luminose Simbiotiche"] = {
424024,
429135,
},
["Semonirico Senza Età"] = {
424029,
},
["Filo di Delizie"] = {
424051,
},
["Manto di Sognagufo"] = {
424056,
},
["Cattura!"] = {
424061,
},
["Kris Ardente di Fystia"] = {
424073,
},
["Saltarazzi di Mimiron"] = {
424082,
},
["Fusione del Saltarazzi"] = {
424084,
},
["Set: Fardelli Temporali"] = {
424097,
},
["Radice di Fuoco"] = {
424105,
},
["Lancia delle Selve"] = {
424213,
},
["Applicazione Succo di Frutta"] = {
424219,
},
["Impostazione Mappa Chiave del Potere: Trono delle Maree"] = {
424249,
},
["Mantello Caldo di Henri"] = {
424297,
},
["Ombrofuoco Famelico"] = {
424320,
},
["Tessitore del Fato"] = {
443568,
1240695,
},
["Ordine Indomabile"] = {
424385,
},
["Artiglio dell'Invocatore delle Spine"] = {
424406,
425177,
},
["Fieronirica del Vespro d'Ombra"] = {
424474,
},
["Fieronirica della Notte Invernale"] = {
424476,
},
["Fieronirica del Sole Serale"] = {
424479,
},
["Fieronirica della Fioritura Mattutina"] = {
424482,
},
["Anu'relos, Guida della Fiamma"] = {
424484,
},
["Paladin Retribution 10.2 Class Set 2pc"] = {
424513,
},
["Bestia Lunare Malvagia"] = {
424534,
424535,
},
["Draco del Gladiatore Draconico"] = {
424539,
},
["Completo Formale del Capitano dei Cieli"] = {
424542,
},
["Completo da Mascherata del Capitano dei Cieli"] = {
424544,
},
["Colpo di Torcia"] = {
424546,
},
["Paladin Retribution 10.2 Class Set 4pc"] = {
424572,
},
["Bakar Spinoso Marrone"] = {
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
["Legame Spiravincolo"] = {
424845,
},
["Mangiasogni"] = {
424846,
},
["Erbonirica Ripristinata"] = {
425023,
},
["Residuo d'Ombrofuoco"] = {
1266976,
},
["Piuma Fatata di Q'onzu"] = {
425126,
},
["Restituzione Elemento Risolto"] = {
425135,
},
["Stabilità Risvegliata"] = {
425248,
},
["Contratto - Custodi del Sogno"] = {
425263,
425305,
425306,
425308,
},
["Stranodraco Rigoglioso"] = {
425338,
},
["Bon-Bomba!"] = {
425347,
},
["Controllo a Distanza di F.I.D.O."] = {
425399,
428367,
430206,
430227,
},
["Dracondoso del Gladiatore Verdeggiante"] = {
425416,
},
["Sergente Quaccherino"] = {
425454,
},
["Seme a Crescita Rapida"] = {
425503,
},
["Presenza Curativa"] = {
425579,
},
["Fregio dei Custodi del Sogno"] = {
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
["Bon-Bombardamento a Tappeto!"] = {
425641,
},
["Culla della Natura"] = {
425693,
},
["Bottiglia di Luce"] = {
425813,
},
["Essenza Incandescente"] = {
425838,
426327,
},
["[DND] Summon Magical Monument"] = {
425839,
},
["Runa Vantus - Amirdrassil, Speranza del Sogno"] = {
425914,
425915,
425916,
425954,
},
["Dracondoso Serpeggiante - Mento Peloso"] = {
425958,
},
["Draco Alafatua della Grotta - Mascella Chiodata"] = {
425959,
},
["Draco Alafatua della Grotta - Tentacoli sul Mento"] = {
425961,
},
["Vessillo della Leggenda Verdeggiante"] = {
425994,
},
["Potenziamento Effimero Echeggiante"] = {
425996,
},
["Anatria"] = {
426037,
},
["Bluetto"] = {
426060,
},
["Marchio del Sognagufo Dormiente"] = {
426075,
},
["[DNT] Ping Ducks"] = {
426120,
436279,
},
["Impostazione Mappa Chiave del Potere: Alba degli Infiniti: Caduta di Galakrond"] = {
426122,
},
["Impostazione Mappa Chiave del Potere: Alba degli Infiniti: Ascesa di Murozond"] = {
426123,
},
["Scarabeo Portato dal Sogno"] = {
426137,
},
["Sognazoccoli"] = {
426148,
},
["Edera"] = {
426156,
},
["Memorì"] = {
426168,
},
["Creazione Filo di Piume di Sognagufo"] = {
426169,
},
["Creazione Marchio del Sognagufo Dormiente"] = {
426172,
},
["Sonn"] = {
426187,
},
["Sonnacchiolo"] = {
426193,
},
["Chi-Ji, la Gru Rossa"] = {
437072,
437108,
},
["Manie di Grandezza di Ardiron"] = {
426288,
},
["Kal'andu"] = {
426319,
},
["Elmo del Sogno Rigoglioso"] = {
426332,
426386,
},
["Marchio di Crinierombra"] = {
426335,
},
["Semignolo"] = {
426343,
},
["Marchio della Fieronirica Acuta"] = {
426354,
},
["Polverotto"] = {
426355,
},
["Sognello"] = {
426357,
},
["Torcia della Caverna di Attica"] = {
443037,
},
["Calzini Festivi"] = {
426377,
},
["Marchio della Fieronirica Sempreverde"] = {
426426,
},
["Vincolo Verdeggiante"] = {
426434,
426552,
},
["Marchio dello Sognartiglio Scuro"] = {
426439,
},
["[DNT] Conversation Trigger"] = {
426440,
428754,
428755,
428756,
1227057,
},
["Marchio della Matriarca Sognartiglio"] = {
426455,
},
["Marchio del Sognartiglio Fiorente"] = {
426457,
},
["Scaglia di Pescebaffo Prismatico"] = {
426459,
},
["Marchio del Pelobruno Verdeggiante"] = {
426460,
},
["Campione di Pelliccia di Pelobruno Infuso di Polline"] = {
426462,
},
["Marchio dell'Artigliombra Argilloso"] = {
426465,
},
["Marchio dell'Artigliombra Nevoso"] = {
426473,
},
["Marchio del Cervonirico Rigoglioso"] = {
426475,
},
["Marchio del Cervonirico Aureo"] = {
426476,
427956,
},
["Marchio del Cervonirico Infuocato"] = {
426477,
},
["Piuma del Sognagufo Fiammeggiante"] = {
426478,
},
["Marchio dell'Orsorunico in Letargo"] = {
426483,
},
["Artiglio Benedetto dalla Luna"] = {
426485,
},
["Mus"] = {
426539,
},
["Elmer"] = {
426540,
},
["Abete"] = {
426544,
},
["Ginepro"] = {
426545,
},
["Ologemma di Scorta"] = {
426620,
},
["[DNT] Flower Kill Credit"] = {
426646,
},
["Palo del Gufo"] = {
426679,
},
["Emblema dei Custodi del Sogno"] = {
426729,
427475,
428818,
428836,
428839,
428890,
428980,
},
["Fotocamera Presa in Prestito"] = {
426767,
},
["Idolo della Serpe Avviluppata"] = {
426827,
},
["Borsa Riflettente di Emblemi Onirici del Draco"] = {
426882,
},
["Involucro Scintillante di Emblemi Onirici del Dragone"] = {
426937,
},
["Bouquet Viridescente di Emblemi Onirici dell'Aspetto"] = {
426939,
},
["Sognartiglio Primaverile"] = {
426955,
},
["Borsa di Emblemi Onirici del Draco"] = {
426966,
},
["Sciame Famelico"] = {
444301,
},
["Sognartiglio Ocra"] = {
427041,
},
["Sognartiglio Nevoloso"] = {
427043,
},
["Totem del Vento di Roska"] = {
427046,
},
["Opportunista"] = {
427054,
},
["Ankh della Reincarnazione"] = {
427064,
443858,
},
["Abbraccio di Fyr'alath"] = {
427075,
},
["Ronff"] = {
427104,
},
["Vincolasogni, Telaio del Grande Ciclo"] = {
427110,
},
["Ragnatela di Sogni"] = {
427113,
},
["Xena, il Pescebaffo Bizzarro"] = {
427125,
},
["Set: Abbigliamento da Esterno Elegante dei Draghi Verdi"] = {
427129,
},
["Essenza di Pesceluna"] = {
427130,
},
["Essenza di Pescesole"] = {
427134,
},
["Canalizzazione Luce"] = {
1252131,
},
["Pietra Alchemica Algari"] = {
427185,
432421,
},
["Diluvion"] = {
427222,
},
["Artigliont"] = {
427224,
},
["Brucastelle"] = {
427226,
},
["Totem della Terra di Roska"] = {
427228,
},
["Strappasogni Crudele"] = {
427265,
},
["Collanina dell'Uroboro"] = {
427267,
},
["Letto di Foglie Improvvisato"] = {
427288,
},
["Mitzy"] = {
427289,
},
["Set: Ornamenti dello Zelota Scarlatto"] = {
427383,
},
["Borsello di Emblemi Onirici del Draghetto"] = {
427431,
},
["Unguento Raffreddante Adattivo"] = {
427434,
},
["Mantolume Cremisi"] = {
427435,
},
["Involucro di Emblemi Onirici del Dragone"] = {
427476,
},
["Mammyt"] = {
427546,
},
["Alaforma"] = {
427549,
},
["Totem del Fuoco di Roska"] = {
427611,
428525,
},
["Alara'shinu"] = {
427676,
},
["Piccolo Irathion"] = {
427682,
},
["Salatranza"] = {
427724,
},
["Pegno Depredato"] = {
427731,
},
["Manta del Mana Centracuori"] = {
427777,
},
["Occhi Solo per Te"] = {
427779,
},
["Evocazione: Simulatore Modulato di Appuntamenti"] = {
427782,
},
["Combinazione delle Fiale"] = {
427813,
},
["Chiar di Luna Concentrato"] = {
427844,
},
["Elmo Depredato"] = {
427849,
},
["Combina Molti Guai di Baccaluna"] = {
427939,
},
["Talismano di Kevo ya Siti"] = {
427968,
},
["Bengala Sentinella"] = {
427993,
},
["Scarabeo di Rame Ingioiellato"] = {
428005,
},
["Incognitro, l'Indecifrabile Vilmoto"] = {
428013,
},
["Filo della Potenza"] = {
428022,
443201,
443211,
443221,
452596,
452604,
452612,
452620,
},
["Marchio del Sognartiglio Boreale"] = {
428045,
},
["Marchio del Sognartiglio Aurorale"] = {
428050,
},
["Scarabeo Regale Dorato"] = {
428060,
},
["Scarabeo di Zaffiro Ingioiellato"] = {
428062,
},
["Scarabeo di Giada Ingioiellato"] = {
428065,
},
["Moto Fiammante Forgiata dall'Odio"] = {
428067,
},
["Mortociclo a Fuocovuoto"] = {
428068,
},
["Set: Fardello della Giustizia Implacabile"] = {
428081,
},
["Set: Kit del Braccatore Nomade"] = {
428119,
},
["[DNT] Bomb Credit"] = {
428127,
},
["Onnitempesta"] = {
428181,
},
["Set: Piastre dello Spezzadrachi"] = {
428218,
},
["Set: Piastre del Guardiascaglie"] = {
428222,
},
["Set: Maglia dello Spezzadrachi"] = {
428234,
},
["Set: Maglia del Guardiascaglie"] = {
428236,
},
["Set: Cuoio dello Spezzadrachi"] = {
428240,
},
["Set: Cuoio del Guardiascaglie"] = {
428246,
},
["Set: Stoffa dello Spezzadrachi"] = {
428247,
},
["Set: Stoffa del Guardiascaglie"] = {
428248,
},
["[DNT] Big Relax Kill Credit"] = {
428251,
},
["Arsenale: Martello Chiodato dello Spezzadrachi"] = {
428262,
},
["Arsenale: Clava dello Spezzadrachi"] = {
428260,
},
["Arsenale: Coltello dello Spezzadrachi"] = {
428264,
},
["Arsenale: Lame da Guerra dello Spezzadrachi"] = {
428265,
},
["Arsenale: Ascia dello Spezzadrachi"] = {
428270,
},
["Arsenale: Scudo dello Spezzadrachi"] = {
428272,
},
["Arsenale: Arma ad Asta dello Spezzadrachi"] = {
428274,
},
["Arsenale: Granspada dello Spezzadrachi"] = {
428275,
},
["Arsenale: Bastone dello Spezzadrachi"] = {
428277,
},
["Arsenale: Mano Secondaria dello Spezzadrachi"] = {
428286,
},
["Arsenale: Bacchetta dello Spezzadrachi"] = {
428287,
},
["Arsenale: Archibugio dello Spezzadrachi"] = {
428289,
},
["Arsenale: Archibugio del Guardiascaglie"] = {
428301,
},
["Arsenale: Bacchetta del Guardiascaglie"] = {
428302,
},
["Arsenale: Mano Secondaria del Guardiascaglie"] = {
428305,
},
["Arsenale: Bastone del Guardiascaglie"] = {
428306,
},
["Arsenale: Granspada del Guardiascaglie"] = {
428308,
},
["Arsenale: Arma ad Asta del Guardiascaglie"] = {
428311,
},
["Arsenale: Scudo del Guardiascaglie"] = {
428313,
},
["Arsenale: Ascia del Guardiascaglie"] = {
428315,
},
["Arsenale: Lame da Guerra del Guardiascaglie"] = {
428318,
},
["Arsenale: Pugnale del Guardiascaglie"] = {
428319,
},
["Arsenale: Mazza del Guardiascaglie"] = {
428321,
},
["Arsenale: Clava del Guardiascaglie"] = {
428322,
},
["Arsenale: Spada Corta del Guardiascaglie"] = {
428323,
},
["Candela Depredata"] = {
428379,
453791,
},
["Bendaggio del Corridore nel Tempo"] = {
428448,
},
["Arsenale: Martelli della Tempesta del Cavalcatempesta"] = {
428460,
},
["Rosa del Romanticismo"] = {
428495,
},
["Piuma della Luna Rosso Fuoco"] = {
428622,
},
["Rivelazione dei Presagi"] = {
428667,
},
["Arsenale: Lame del Tempio Sussurrante"] = {
428681,
},
["Lancio Fruttorpore"] = {
428702,
},
["Set: Retaggio dei Draenei"] = {
428734,
},
["Brace della Compagnia"] = {
428736,
},
["Perle da Preghiera Divine"] = {
428768,
},
["Guscio dello Scarabeo"] = {
428788,
},
["Gigantificatore"] = {
428791,
},
["Collana del Tempo"] = {
428803,
},
["Rosa dell'Amicizia"] = {
428817,
},
["Rosa della Purezza"] = {
428826,
},
["Rosa della Gioia"] = {
428827,
},
["Vincolamento"] = {
428854,
443957,
},
["Rosa dell'Indipendenza"] = {
428830,
},
["Rosa dei Sogni Realizzati"] = {
428831,
},
["Rosa della Tragedia"] = {
428832,
},
["Runa del Vincolo d'Ombra"] = {
429136,
},
["Vello Sofico Concentrato"] = {
429137,
},
["Glifo - Camaleonte Lunare"] = {
429149,
},
["Camaleonte Lunare"] = {
429141,
},
["[DNT] Normal Loot"] = {
429702,
},
["Infiorescenza di Solealto"] = {
429214,
436465,
},
["Spore Alacri"] = {
429225,
},
["Scudo del Mastro Meccanista"] = {
429230,
436466,
},
["Sangue di Genesauro Coagulato"] = {
429244,
},
["Rabdomanzia Acquea"] = {
429257,
},
["Difesa di Xeri'tac"] = {
429267,
},
["Vantaggio dell'Arcanista"] = {
429270,
436459,
},
["Protezione Antica"] = {
429271,
},
["Stendardo Sognante degli Aspetti"] = {
429364,
},
["Fuoco della Vittoria"] = {
429410,
436467,
},
["Teino"] = {
429423,
},
["Set: Retaggio dei Lanciascura"] = {
429468,
},
["Gancio per Zucca"] = {
429561,
},
["Scarpe Depredate"] = {
429656,
},
["Creazione Scintilla del Risveglio"] = {
429921,
},
["Amuleto Ingioiellato del Combattente Draconico"] = {
430055,
},
["Anello con Sigillo Ingioiellato del Combattente Draconico"] = {
430056,
},
["Maschera Resiliente del Combattente Draconico"] = {
430057,
},
["Corazza Resiliente del Combattente Draconico"] = {
430058,
},
["Calzoni Resilienti del Combattente Draconico"] = {
430059,
},
["Spalletti Resilienti del Combattente Draconico"] = {
430060,
},
["Guanti Resilienti del Combattente Draconico"] = {
430061,
},
["Stivali Resilienti del Combattente Draconico"] = {
430062,
},
["Bracciali Leggeri Resilienti del Combattente Draconico"] = {
430063,
},
["Cintura Resiliente del Combattente Draconico"] = {
430064,
},
["Copricapo Adamantino del Combattente Draconico"] = {
430065,
},
["Cotta di Maglia Adamantina del Combattente Draconico"] = {
430066,
},
["Gambiere Adamantine del Combattente Draconico"] = {
430067,
},
["Spalline Adamantine del Combattente Draconico"] = {
430068,
},
["Guanti Lunghi Adamantini del Combattente Draconico"] = {
430069,
},
["Stivaletti Adamantini del Combattente Draconico"] = {
430070,
},
["Polsiere Adamantine del Combattente Draconico"] = {
430071,
},
["Cinturone Adamantino del Combattente Draconico"] = {
430072,
},
["Mantello di Stoffabrada del Combattente Draconico"] = {
430073,
},
["Tunica di Stoffabrada del Combattente Draconico"] = {
430074,
},
["Stivaletti di Stoffabrada del Combattente Draconico"] = {
430075,
},
["Guanti di Stoffabrada del Combattente Draconico"] = {
430076,
},
["Cappuccio di Stoffabrada del Combattente Draconico"] = {
430077,
},
["Gambiere di Stoffabrada del Combattente Draconico"] = {
430078,
},
["Spalletti di Stoffabrada del Combattente Draconico"] = {
430079,
},
["Fascia di Stoffabrada del Combattente Draconico"] = {
430080,
},
["Fasce di Stoffabrada del Combattente Draconico"] = {
430081,
},
["Bracciali Foderati di Draconium del Combattente Draconico"] = {
430082,
},
["Pettorale Corazzato di Draconium del Combattente Draconico"] = {
430083,
},
["Guanti Lunghi di Draconium del Combattente Draconico"] = {
430084,
},
["Gambiere Rinforzate di Draconium del Combattente Draconico"] = {
430085,
},
["Elmo di Draconium del Combattente Draconico"] = {
430086,
},
["Paraspalle di Draconium del Combattente Draconico"] = {
430087,
},
["Calzari di Draconium del Combattente Draconico"] = {
430088,
},
["Cintura Foderata di Draconium del Combattente Draconico"] = {
430089,
},
["Medaglione del Combattente Draconico"] = {
430090,
},
["Fregio dell'Alacrità del Combattente Draconico"] = {
430091,
},
["Emblema del Combattente Draconico"] = {
430092,
},
["Occhiali di Stoffa del Combattente Draconico"] = {
430093,
},
["Occhiali di Cuoio del Combattente Draconico"] = {
430094,
},
["Occhiali di Maglia del Combattente Draconico"] = {
430095,
},
["Occhiali a Piastre del Combattente Draconico"] = {
430096,
},
["Ramo di Scorzasecca"] = {
430142,
},
["Creazione Limo Elementale"] = {
430164,
},
["Kit Depredato"] = {
430190,
},
["Predatore Gilneano"] = {
430225,
},
["Ricordi di Gilneas"] = {
430265,
},
["Scegli Scorribanda"] = {
430308,
},
["Istruzioni per la Riparazione"] = {
430351,
},
["Barca dell'Amore Splendida"] = {
430488,
},
["Vessillo della Leggenda Draconica"] = {
430508,
},
["Pozione di Cura Algari"] = {
431416,
},
["Pozione di Mana Algari"] = {
431418,
},
["Delizia dell'Abitante delle Caverne"] = {
431419,
},
["Siero dell'Anima Addormentata"] = {
431422,
},
["Spina delle Rivelazioni Scioccanti"] = {
431432,
},
["Fiala Grottesca"] = {
460074,
},
["Pozione del Focus Incrollabile"] = {
431914,
},
["Pozione della Prima Linea"] = {
431925,
},
["Pozione Temprata"] = {
431932,
},
["Pozione del Ghepardo Rinato"] = {
431941,
},
["Tonico dell'Aggressione Temprata"] = {
431971,
},
["Tonico della Rapidità Temprata"] = {
431972,
},
["Tonico della Versatilità Temprata"] = {
431973,
},
["Tonico della Maestria Temprata"] = {
431974,
},
["Tonico del Caos Alchemico"] = {
432021,
},
["Tonico Malvagio degli Spiriti Classici"] = {
430607,
432403,
},
["Tonico Malvagio dell'Onore"] = {
430608,
432430,
},
["Tonico Malvagio della Demolizione"] = {
430611,
432452,
},
["Tonico delle Grazie Salvifiche"] = {
432473,
},
["Fiala di Ingegno Concentrato"] = {
432306,
},
["Fiala del Verosguardo"] = {
432265,
},
["Fiala dell'Ambidestrismo Potenziata"] = {
432304,
},
["Fiala delle Stagioni Fruttuose"] = {
432286,
},
["Corno Invocatore dell'Abisso"] = {
430760,
},
["Sparalungo di Auebry"] = {
460610,
},
["Ingranaggio di Exgi"] = {
430801,
},
["Evocazione: Tavolo da Gioco"] = {
430884,
},
["Lancio Pupilla di Vetro"] = {
430921,
},
["Create Item and Kill Credit [DNT]"] = {
431009,
},
["Spazzatore dei Soffitti"] = {
431013,
},
["Gioca Carta Selvaggia"] = {
431019,
},
["Lancio Scariche di Luce Rosa"] = {
431058,
},
["Segnalazione Missione"] = {
431124,
431126,
431127,
},
["[DNT] Starter Pirate Gear - Health Poition"] = {
431140,
},
["[DNT] Kill Credit - Orders"] = {
431153,
},
["Bonus del Set da 2 Pezzi 10.2 del Cacciatore Precisione di Tiro"] = {
431168,
},
["Bonus del Set da 4 Pezzi 10.2 del Cacciatore Precisione di Tiro"] = {
431172,
},
["Encomio Draconico"] = {
431284,
},
["Set: Vessillo Ombrale del Signore del Terrore"] = {
431325,
},
["Set: Vessillo Venefico del Signore del Terrore"] = {
431326,
},
["Set: Vesti della Megera dell'Amore"] = {
431329,
},
["Set: Vesti della Megera del Cielo"] = {
431330,
},
["Set: Vesti della Megera del Crepuscolo"] = {
431331,
},
["Volpe Pelosona"] = {
431357,
},
["Volpe Celeste Volteggiante"] = {
431359,
},
["Predatore Celeste del Crepuscolo"] = {
431360,
},
["Passo Leggero"] = {
431424,
},
["Guinzaglio della Lince"] = {
431465,
},
["Sfera di Mana"] = {
431501,
432730,
432737,
432744,
},
["Vaso Depredato"] = {
431553,
},
["Possibilità Infinite"] = {
431709,
},
["Mantello del Potenziale Infinito"] = {
431760,
},
["Involucro di Emblemi Risvegliati del Dragone"] = {
431789,
},
["Cestino Sbadigliante degli Emblemi Risvegliati dell'Aspetto"] = {
431857,
},
["Borsa Irrequieta degli Emblemi Risvegliati del Draco"] = {
431859,
},
["Involucro Vivace di Emblemi Risvegliati del Dragone"] = {
431867,
},
["[DNT] Item Purchase Check"] = {
431869,
},
["[DNT] Starter Pirate Gear - Consumable"] = {
431882,
},
["Barile Rotolante"] = {
431883,
},
["Parasole di Seta Delicato"] = {
431949,
},
["Rosa dei Venti"] = {
431992,
},
["Parasole di Giada Delicato"] = {
431994,
},
["Parasole Cremisi Delicato"] = {
431998,
},
["Parasole d'Ebano Delicato"] = {
432001,
},
["Arsenale: Lame Celesti Quel'Serrar"] = {
432347,
},
["Salta all'Ultima Fase dello Scenario"] = {
432350,
},
["Terrore Incendiario"] = {
432438,
433360,
},
["Tappeto Volante Nobile"] = {
432455,
},
["Unione Metà della Chiave"] = {
432471,
},
["Burba"] = {
432486,
},
["Ascia Rovente"] = {
432490,
432752,
432754,
432756,
},
["Camuffamento da Anatra"] = {
432494,
436280,
},
["Tonico Malvagio della Furia Manifesta"] = {
432497,
},
["Triboli Esplosivi"] = {
432541,
432759,
432762,
432764,
},
["Dissolvenza in Ombra"] = {
432547,
432765,
432766,
432767,
},
["Pavone Azzurro Maestoso"] = {
432558,
},
["Pavone Radioso Brillante"] = {
432562,
},
["Pavone del Crepuscolo Stellato"] = {
432564,
},
["Forma da Silfo"] = {
432594,
432768,
432769,
432770,
},
["Cornolesto Scagliargilla"] = {
432610,
},
["Nella"] = {
432844,
},
["Preparazione Calderone di Tonici Algari"] = {
432877,
432878,
432879,
},
["Coccy"] = {
432888,
},
["Rito dell'Osservatore Antico"] = {
432954,
},
["Vita da Poltiglia"] = {
433647,
},
["Qualcosa di Sbagliato"] = {
433648,
},
["Rito del Tiranno Vile"] = {
433076,
},
["Rito del Tiranno della Rabbia del Sangue"] = {
433077,
},
["Rito del Tiranno Vilbruto"] = {
433081,
},
["Rito del Tiranno Calcafatuo"] = {
433083,
},
["Anatroccolo Amoroso"] = {
433085,
},
["Maia"] = {
433098,
},
["Putrido"] = {
433649,
},
["Pesce Fuor d'Acqua"] = {
433650,
},
["Minerale Depredato"] = {
433179,
},
["Carta di Hearthstone: Crociata Scarlatta"] = {
433197,
},
["Carta di Hearthstone: Parola d'Ombra: Rovina"] = {
433202,
},
["Tartaruga da Battaglia Blu Selvaggia"] = {
433281,
},
["Preparazione Calderone di Pozioni Algari"] = {
433292,
433293,
433294,
},
["Carta di Hearthstone: Yeti di Ventofreddo"] = {
433298,
},
["Carta di Hearthstone: Gatto Randagio"] = {
433299,
},
["Carta di Hearthstone: Driade dei Boschi"] = {
433300,
},
["Carta di Hearthstone: Abominio"] = {
433302,
},
["Carta di Hearthstone: Golem Arcano"] = {
433303,
},
["Carta di Hearthstone: Antico del Sapere"] = {
433304,
},
["Carta di Hearthstone: Boccalarga"] = {
433305,
},
["Carta di Hearthstone: Barone Geddon"] = {
433306,
},
["Carta di Hearthstone: Benedizione dei Re"] = {
433307,
},
["Carta di Hearthstone: Missili Arcani"] = {
433309,
},
["Carta di Hearthstone: Esplosione Arcana"] = {
433310,
},
["Carta di Hearthstone: Tiro Arcano"] = {
433311,
},
["Carta di Hearthstone: Pirosfera"] = {
433312,
},
["Carta di Hearthstone: Tormenta"] = {
433313,
},
["Carta di Hearthstone: Rettitudine"] = {
433314,
},
["Carta di Hearthstone: Preparazione"] = {
433315,
},
["Carta di Hearthstone: Gigantosauro Folgorante"] = {
433316,
},
["Carta di Hearthstone: Scatenati, Insetto"] = {
433317,
},
["Set: Collezione Color Lavanda del Festaiolo Primaverile"] = {
433352,
},
["Rito dell'Osservatore Devastato"] = {
433451,
},
["Rito dell'Osservatore Zelante"] = {
433452,
},
["Rito dell'Osservatore Assetato di Mana"] = {
433456,
},
["Rito dell'Osservatore Infausto"] = {
433467,
},
["Rito dell'Osservatore Appestato"] = {
433468,
},
["Rito dell'Osservatore Sussurrante"] = {
433469,
},
["Decor Item Test"] = {
433476,
},
["Torcia Depredata"] = {
433500,
436338,
440810,
},
["Rito del Lumenero Xorotiano"] = {
433532,
},
["Rito del Lumenero Eredathiano"] = {
433533,
},
["Rito del Lumenero Abissale"] = {
433534,
},
["Rito del Lumenero Bruciavarchi"] = {
433535,
},
["Carta di Hearthstone: Cairne Zoccolo Sanguinario"] = {
433543,
},
["Spruzzato!"] = {
433651,
},
["Filo del Colpo Critico"] = {
433609,
443197,
443207,
443216,
452599,
452607,
452615,
463469,
},
["Filo della Celerità"] = {
433610,
443195,
443205,
443214,
452593,
452601,
452609,
452617,
},
["Filo del Ritorno Vitale"] = {
433611,
443194,
443204,
443213,
452594,
452602,
452610,
452618,
},
["Filo della Maestria"] = {
433612,
443193,
443202,
443212,
452595,
452603,
452611,
452619,
},
["Filo della Velocità"] = {
433613,
443200,
443210,
443220,
452623,
452624,
452625,
452626,
},
["Filo della Tempra"] = {
433614,
443199,
443209,
443218,
452597,
452605,
452613,
452621,
},
["Filo della Versatilità"] = {
433615,
443198,
443208,
443217,
452598,
452606,
452614,
452622,
},
["Set: Completo Color Lavanda del Festaiolo Primaverile"] = {
433644,
},
["Tesoro Depredato"] = {
433659,
436108,
436238,
436250,
},
["Totem dell'Acqua di Roska"] = {
433676,
},
["Lanciatore Gravitazionale Gnomesco"] = {
433793,
},
["Borsa di Emblemi Risvegliati del Draco"] = {
433790,
},
["Reese"] = {
433791,
},
["Borsello di Emblemi Risvegliati del Draghetto"] = {
433800,
},
["Hap'he"] = {
433802,
},
["TEMP [DNT]"] = {
1217174,
},
["Set: Kit della Generale dei Guardaboschi Oscuri"] = {
433822,
},
["[DNT] Get Thread"] = {
433916,
},
["Calice del Drago Minuscolo"] = {
433944,
},
["Applicazione Impiastro"] = {
433951,
434045,
},
["Cappello da Esploratore Minuscolo"] = {
433972,
},
["Scaldaorecchie Minuscolo"] = {
433975,
},
["Carta di Hearthstone: Imposizione: Protezione"] = {
434088,
},
["Tempo Imbottigliato"] = {
434134,
},
["Stuzzichini per Pappagallo"] = {
434146,
},
["Incarichi di Lavoro"] = {
434156,
},
["Caramella dei Draconidi Antica"] = {
434173,
},
["Strano Pupazzo di Neve"] = {
434228,
},
["Coraceronte Infinito"] = {
434462,
},
["Sognartiglio Malvagio"] = {
434470,
434477,
},
["Ambra Solida"] = {
434536,
},
["Trappole d'Acciaio"] = {
434598,
434679,
434681,
434684,
},
["Bomba di Fuoco Anti-Fungina"] = {
434736,
},
["TBD Earthen DPS Trinket effect"] = {
434764,
},
["Hoplet"] = {
434792,
},
["Bomba Stellare"] = {
434880,
435030,
435032,
435034,
},
["Oggetto di Prova A"] = {
434886,
434891,
},
["Oggetto di Prova B"] = {
434887,
434893,
},
["Cappello Disinfestante"] = {
434916,
},
["[DNT] Hold"] = {
474099,
},
["Fiala di Olio Essenziale"] = {
435035,
435055,
},
["Disco Dorato"] = {
435044,
},
["Sfreccianubi dei Mogu"] = {
435082,
},
["Solcacieli"] = {
435084,
},
["Destriero del Vento Scattante"] = {
435103,
},
["Destriero del Vento Boschivo"] = {
435107,
},
["Destriero del Vento della Tempesta Diurna"] = {
435108,
},
["Solcavento Piumato"] = {
435109,
},
["Quilen Marmoreo"] = {
435118,
},
["Gru Cavalcabile Aurea"] = {
435123,
},
["Gru Cavalcabile Lussuosa"] = {
435124,
},
["Gru Cavalcabile Tropicale"] = {
435125,
},
["Gru Cavalcabile Argentea"] = {
435126,
},
["Gru Cavalcabile Rosa"] = {
435127,
},
["Gru Cavalcabile Chiara"] = {
435128,
},
["Caprone Cavalcabile Nevoso"] = {
435131,
},
["Mini Caprone Cavalcabile Rosso"] = {
435133,
},
["Urlacieli Insanguinato"] = {
435145,
},
["Pterrordattilo Notturno"] = {
435146,
},
["Pterrordattilo di Giada"] = {
435147,
},
["Mastodonte di Cobalto"] = {
435149,
},
["Mastodonte di Vilferro"] = {
435150,
},
["Tigre Cavalcabile Viola degli Shandaren"] = {
435153,
},
["Mushan Calcafiume"] = {
435160,
},
["Mushan Mantopallido"] = {
435161,
},
["Luce Cristallizzata"] = {
435228,
},
["Blasfemite Consapevole"] = {
435230,
},
["Vento di Freya"] = {
435273,
435773,
},
["Freccia Brinosa"] = {
435276,
435288,
435290,
435295,
},
["Set: Fardello Scintillante della Giustizia Implacabile"] = {
435299,
},
["Set: Fardello Lunare della Giustizia Implacabile"] = {
435300,
},
["Blasfemite Conclusiva"] = {
435318,
},
["Blasfemite Elusiva"] = {
435319,
},
["Sanguinite Persistente"] = {
435320,
},
["Sanguinite Cognitiva"] = {
435321,
},
["Sanguinite Determinata"] = {
435322,
},
["Sabbia di Caverna Setacciata"] = {
435329,
},
["Cristallo di Energia Inquietante"] = {
435330,
},
["Lenti del Focus Elementali"] = {
435331,
461177,
},
["Pietra del Nulla Prismatica"] = {
435332,
435992,
},
["Luce Stellare Catturata"] = {
435333,
460521,
},
["Castone dell'Orefice Magnifico"] = {
435334,
438737,
},
["Semina Seme di Khaz Algar"] = {
435343,
},
["Lenti d'Ingrandimento Stravaganti"] = {
435372,
},
["Cristallo da Incantatore"] = {
435374,
},
["Ispettore di Caratteri del Forgiatore"] = {
435376,
},
["Visori dello Scrittore"] = {
435378,
},
["Vera del Vincolo"] = {
435382,
},
["Medaglione con Gemma Infranta"] = {
435383,
},
["Anello con Sigillo del Concorrente Algari"] = {
435386,
},
["Amuleto del Concorrente Algari"] = {
435387,
},
["Pietra della Rimembranza"] = {
435389,
435792,
},
["Iride dell'Abbellimento"] = {
435391,
435608,
},
["Blasfemite Cubica"] = {
435392,
},
["Trappola Abissale"] = {
435475,
440771,
},
["Flauto dell'Amico Fungino"] = {
435479,
},
["Nodo Inanellato di Seta"] = {
435482,
},
["Siero del Piacere Illimitato"] = {
438592,
},
["Mistura: Bacio della Morte"] = {
435493,
},
["Coltello Rituale Vincolaombra"] = {
435502,
},
["Set: 5.0 - CLOTH_DUNGEONCLOTH_C_06 - Originale"] = {
435574,
},
["Set: 5.0 - CLOTH_DUNGEONCLOTH_C_06 - Viola"] = {
435575,
},
["Set: 5.0 - CLOTH_DUNGEONCLOTH_C_06 - Rosso"] = {
435576,
},
["Set: 5.0 - CLOTH_PANDA_B_01 - Blu"] = {
435577,
},
["Set: 5.0 - CLOTH_PANDA_B_01 - Verde"] = {
435578,
},
["Set: 5.0 - CLOTH_PANDA_B_01 - Rosso"] = {
435580,
},
["Set: 5.0 - CLOTH_PANDA_B_02 - Blu"] = {
435581,
},
["Set: 5.0 - CLOTH_PANDA_B_02 - Originale"] = {
435582,
},
["Set: 5.0 - CLOTH_PANDA_B_02 - Bianco"] = {
435587,
},
["Set: 5.0 - CLOTH_RAIDMAGE_L_01 - Verde"] = {
435589,
},
["Set: 5.0 - CLOTH_RAIDMAGE_L_01 - Viola"] = {
435590,
},
["Set: 5.0 - CLOTH_RAIDMAGE_L_01 - Rosso"] = {
435591,
},
["Set: 5.0 - CLOTH_RAIDMAGE_M_01 - Blu"] = {
435592,
},
["Set: 5.0 - CLOTH_RAIDMAGE_M_01 - Verde"] = {
435593,
},
["Set: 5.0 - CLOTH_RAIDMAGE_M_01 - Rosso"] = {
435594,
},
["Set: 5.0 - CLOTH_RAIDMAGE_N_01 - Blu"] = {
435595,
},
["Set: 5.0 - CLOTH_RAIDMAGE_N_01 - Originale"] = {
435596,
},
["Set: 5.0 - CLOTH_RAIDMAGE_N_01 - Viola"] = {
435597,
},
["Set: 5.0 - CLOTH_RAIDPRIEST_L_01 - Verde"] = {
435598,
},
["Set: 5.0 - CLOTH_RAIDPRIEST_L_01 - Rosso"] = {
435599,
},
["Set: 5.0 - CLOTH_RAIDPRIEST_L_01 - Beige"] = {
435600,
},
["Set: 5.0 - CLOTH_RAIDPRIEST_M_01 - Blu"] = {
435601,
},
["Set: 5.0 - CLOTH_RAIDPRIEST_M_01 - Scuro"] = {
435602,
},
["Set: 5.0 - CLOTH_RAIDPRIEST_M_01 - Originale"] = {
435603,
},
["Set: 5.0 - CLOTH_RAIDPRIEST_N_01 - Disciplina"] = {
435604,
},
["Set: 5.0 - CLOTH_RAIDPRIEST_N_01 - Ombra"] = {
435605,
},
["Set: 5.0 - CLOTH_RAIDPRIEST_N_01 - Sacro"] = {
435606,
},
["Set: 5.0 - CLOTH_RAIDWARLOCK_L_01 - Verde"] = {
435612,
},
["Set: 5.0 - CLOTH_RAIDWARLOCK_L_01 - Viola"] = {
435613,
},
["Set: 5.0 - CLOTH_RAIDWARLOCK_L_01 - Rosso"] = {
435614,
},
["Set: 5.0 - CLOTH_RAIDWARLOCK_M_01 - Marrone"] = {
435616,
},
["Set: 5.0 - CLOTH_RAIDWARLOCK_M_01 - Viola"] = {
435617,
},
["Set: 5.0 - CLOTH_RAIDWARLOCK_M_01 - Grigio"] = {
435618,
},
["Set: 5.0 - CLOTH_RAIDWARLOCK_N_01 - Oro"] = {
435619,
},
["Set: 5.0 - CLOTH_RAIDWARLOCK_N_01 - Rosso"] = {
435621,
},
["Set: 5.0 - CLOTH_RAIDWARLOCK_N_01 - Blu"] = {
435623,
},
["Set: 5.0 - CLOTH_REPUTATION_C_01 - Nero"] = {
435624,
},
["Set: 5.0 - CLOTH_REPUTATION_C_01 - Blu"] = {
435625,
},
["Set: 5.0 - CLOTH_REPUTATION_C_01 - Giallo"] = {
435626,
},
["Set: 5.0 - CLOTH_OMBRAPAN_A_01 - Scuro"] = {
435627,
},
["Set: 5.0 - CLOTH_OMBRAPAN_A_01 - Originale"] = {
435628,
},
["Set: 5.0 - LEATHER_DUNGEONLEATHER_C_06 - Nero"] = {
435629,
},
["Set: 5.0 - LEATHER_DUNGEONLEATHER_C_06 - Originale"] = {
435630,
},
["Set: 5.0 - LEATHER_DUNGEONLEATHER_C_06 - Rosso"] = {
435631,
},
["Set: 5.0 - LEATHER_DUNGEONLEATHER_C_06 - Giallo"] = {
435632,
},
["Set: 5.0 - LEATHER_PANDA_B_01 - Scuro"] = {
435634,
},
["Set: 5.0 - LEATHER_PANDA_B_01 - Chiaro"] = {
435635,
},
["Set: 5.0 - LEATHER_PANDA_B_01 - Originale"] = {
435636,
},
["Set: 5.0 - LEATHER_PANDA_B_01 - Rosso"] = {
435637,
},
["Set: 5.0 - LEATHER_PANDA_B_02 - Nero"] = {
435641,
},
["Set: 5.0 - LEATHER_PANDA_B_02 - Marrone"] = {
435642,
},
["Set: 5.0 - LEATHER_PANDA_B_02 - Cremisi"] = {
435643,
},
["Set: 5.0 - LEATHER_PANDA_B_02 - Indaco"] = {
435644,
},
["Set: 5.0 - LEATHER_PANPROG_B_01 - Blu (No testa/spalle)"] = {
435645,
},
["Set: 5.0 - LEATHER_PANPROG_B_01 - Rosso (No testa/spalle)"] = {
435646,
},
["Set: 5.0 - LEATHER_PANPROG_B_01 - Bianco (No testa/spalle)"] = {
435647,
},
["Set: 5.0 - LEATHER_REPUTATION_C_01 - Blu"] = {
435648,
},
["Set: 5.0 - LEATHER_REPUTATION_C_01 - Marrone"] = {
435650,
},
["Set: 5.0 - LEATHER_REPUTATION_C_01 - Rosso"] = {
435652,
},
["Set: 5.0 - LEATHER_RAIDDRUID_L_01 - Aqua"] = {
435653,
},
["Set: 5.0 - LEATHER_RAIDDRUID_L_01 - Giallo"] = {
435654,
},
["Set: 5.0 - LEATHER_RAIDDRUID_L_01 - Rosso"] = {
435656,
},
["Set: 5.0 - LEATHER_RAIDDRUID_M_01 - Verde"] = {
435658,
},
["Set: 5.0 - LEATHER_RAIDDRUID_M_01 - Rosso"] = {
435659,
},
["Set: 5.0 - LEATHER_RAIDDRUID_M_01 - Blu"] = {
435660,
},
["Set: 5.0 - LEATHER_RAIDDRUID_N_01 - Scuro"] = {
435662,
},
["Set: 5.0 - LEATHER_RAIDDRUID_N_01 - Originale"] = {
435663,
},
["Set: 5.0 - LEATHER_RAIDDRUID_N_01 - Chiaro"] = {
435664,
},
["Set: 5.0 - LEATHER_RAIDMONK_L_01 - Bianco"] = {
435665,
},
["Set: 5.0 - LEATHER_RAIDMONK_L_01 - Marrone"] = {
435666,
},
["Set: 5.0 - LEATHER_RAIDMONK_L_01 - Nero"] = {
435667,
},
["Set: 5.0 - LEATHER_RAIDMONK_M_01 - Giallo"] = {
435668,
},
["Set: 5.0 - LEATHER_RAIDMONK_M_01 - Nero"] = {
435669,
},
["Set: 5.0 - LEATHER_RAIDMONK_M_01 - Rosso"] = {
435670,
},
["Set: 5.0 - LEATHER_RAIDMONK_N_01 - Blu"] = {
435671,
},
["Set: 5.0 - LEATHER_RAIDMONK_N_01 - Originale"] = {
435672,
},
["Set: 5.0 - LEATHER_RAIDMONK_N_01 - Rosso"] = {
435673,
},
["Set: 5.0 - LEATHER_RAIDROGUE_L_01 - Blu"] = {
435674,
},
["Set: 5.0 - LEATHER_RAIDROGUE_L_01 - Nero"] = {
435675,
},
["Set: 5.0 - LEATHER_RAIDROGUE_L_01 - Bianco"] = {
435676,
},
["Set: 5.0 - LEATHER_RAIDROGUE_M_01 - Originale"] = {
435677,
},
["Set: 5.0 - LEATHER_RAIDROGUE_M_01 - Ombra"] = {
435678,
},
["Set: 5.0 - LEATHER_RAIDROGUE_M_01 - Bianco"] = {
435679,
},
["Set: 5.0 - LEATHER_RAIDROGUE_N_01 - Verde"] = {
435680,
},
["Set: 5.0 - LEATHER_RAIDROGUE_N_01 - Blu"] = {
435681,
},
["Set: 5.0 - LEATHER_RAIDROGUE_N_01 - Rosso"] = {
435682,
},
["Set: 5.0 - MAIL_DUNGEONMAIL_C_06 - Nero"] = {
435683,
},
["Set: 5.0 - MAIL_DUNGEONMAIL_C_06 - Oro"] = {
435684,
},
["Set: 5.0 - MAIL_DUNGEONMAIL_C_06 - Giada"] = {
435685,
},
["Set: 5.0 - MAIL_KORKRONSHAMAN_D_01 - Freddo"] = {
435686,
},
["Set: 5.0 - MAIL_KORKRONSHAMAN_D_01 - Caldo"] = {
435687,
},
["Set: 5.0 - MAIL_KORKRONSHAMAN_D_01 - Giallo"] = {
435688,
},
["Set: 5.0 - MAIL_PANDA_B_01 - Nero"] = {
435689,
},
["Set: 5.0 - MAIL_PANDA_B_01 - Oro"] = {
435690,
},
["Set: 5.0 - MAIL_PANDA_B_01 - Verde"] = {
435691,
},
["Set: 5.0 - MAIL_PANDA_B_01 - Bianco"] = {
435692,
},
["Set: 5.0 - MAIL_PANDA_B_02 - Blu"] = {
435693,
},
["Set: 5.0 - MAIL_PANDA_B_02 - Viola"] = {
435694,
},
["Set: 5.0 - MAIL_PANDA_B_02 - Rosso"] = {
435695,
},
["Set: 5.0 - MAIL_PANPROG_B_01 - Verde (No testa/spalle)"] = {
435696,
},
["Set: 5.0 - MAIL_PANPROG_B_01 - Rosso (No testa/spalle)"] = {
435697,
},
["Set: 5.0 - MAIL_PANPROG_B_01 - Giallo (No testa/spalle)"] = {
435698,
},
["Set: 5.0 - MAIL_REPUTATION_C_01 - Blu"] = {
435699,
},
["Set: 5.0 - MAIL_REPUTATION_C_01 - Marrone"] = {
435700,
},
["Set: 5.0 - MAIL_REPUTATION_C_01 - Rosso"] = {
435701,
},
["Set: 5.0 - MAIL_REPUTATION_C_01 - Giallo"] = {
435702,
},
["Set: 5.0 - MAIL_RAIDHUNTER_L_01 - Originale"] = {
435703,
},
["Set: 5.0 - MAIL_RAIDHUNTER_L_01 - Nero"] = {
435704,
},
["Set: 5.0 - MAIL_RAIDHUNTER_L_01 - Rosso"] = {
435705,
},
["Set: 5.0 - MAIL_RAIDHUNTER_M_01 - Rosso"] = {
435706,
},
["Set: 5.0 - MAIL_RAIDHUNTER_M_01 - Verde"] = {
435707,
},
["Set: 5.0 - MAIL_RAIDHUNTER_M_01 - Blu"] = {
435708,
},
["Set: 5.0 - MAIL_RAIDHUNTER_N_01 - Grigio"] = {
435709,
},
["Set: 5.0 - MAIL_RAIDHUNTER_N_01 - Nero"] = {
435710,
},
["Set: 5.0 - MAIL_RAIDHUNTER_N_01 - Rosso"] = {
435711,
},
["Set: 5.0 - MAIL_RAIDSHAMAN_L_01 - Verde"] = {
435712,
},
["Set: 5.0 - MAIL_RAIDSHAMAN_L_01 - Nero"] = {
435713,
},
["Set: 5.0 - MAIL_RAIDSHAMAN_L_01 - Rosso"] = {
435714,
},
["Set: 5.0 - MAIL_RAIDSHAMAN_M_01 - Rosso"] = {
435715,
},
["Set: 5.0 - MAIL_RAIDSHAMAN_M_01 - Nero"] = {
435717,
},
["Set: 5.0 - MAIL_RAIDSHAMAN_M_01 - Bronzo"] = {
435719,
},
["Set: 5.0 - MAIL_RAIDSHAMAN_N_01 - Verde"] = {
435720,
},
["Set: 5.0 - MAIL_RAIDSHAMAN_N_01 - Blu"] = {
435721,
},
["Set: 5.0 - MAIL_RAIDSHAMAN_N_01 - Arancione"] = {
435722,
},
["Set: 5.0 - PLATE_DUNGEONPLATE_C_07 - Scuro"] = {
435723,
},
["Set: 5.0 - PLATE_DUNGEONPLATE_C_07 - Chiaro"] = {
435724,
},
["Set: 5.0 - PLATE_DUNGEONPLATE_C_07 - Originale"] = {
435725,
},
["Set: 5.0 - PLATE_PANDA_B_01 - Blu"] = {
435726,
},
["Set: 5.0 - PLATE_PANDA_B_01 - Oro"] = {
435727,
},
["Set: 5.0 - PLATE_PANDA_B_01 - Argento"] = {
435728,
},
["Set: 5.0 - PLATE_PANDA_B_02 - Verde"] = {
435730,
},
["Set: 5.0 - PLATE_PANDA_B_02 - Viola"] = {
435732,
},
["Set: 5.0 - PLATE_PANDA_B_02 - Rosso"] = {
435734,
},
["Set: 5.0 - PLATE_PANDA_B_02 - Giallo"] = {
435735,
},
["Set: 5.0 - PLATE_REPUTATION_C_01 - Nero"] = {
435736,
},
["Set: 5.0 - PLATE_REPUTATION_C_01 - Blu"] = {
435739,
},
["Set: 5.0 - PLATE_REPUTATION_C_01 - Verde"] = {
435740,
},
["Set: 5.0 - PLATE_REPUTATION_C_01 - Rosso"] = {
435741,
},
["Set: 5.0 - ROBE_PANDA_A_02 - Marrone"] = {
435743,
},
["Set: 5.0 - ROBE_PANDA_A_02 - Verde"] = {
435744,
},
["Set: 5.0 - ROBE_PANDA_A_02 - Rosso"] = {
435745,
},
["Set: 5.0 - ROBE_PANDA_A_02 - Giallo"] = {
435746,
},
["Set: 5.0 - ROBE_PANPROG_B_01 - Blu"] = {
435747,
},
["Set: 5.0 - ROBE_PANPROG_B_01 - Verde"] = {
435748,
},
["Set: 5.0 - ROBE_PANPROG_B_01 - Bianco"] = {
435749,
},
["Set: 5.0 - PLATE_RAIDDEATHKNIGHT_L_01 - Blu"] = {
435750,
},
["Set: 5.0 - PLATE_RAIDDEATHKNIGHT_L_01 - Originale"] = {
435751,
},
["Set: 5.0 - PLATE_RAIDDEATHKNIGHT_L_01 - Rosso"] = {
435752,
},
["Set: 5.0 - PLATE_RAIDDEATHKNIGHT_M_01 - Verde"] = {
435753,
},
["Set: 5.0 - PLATE_RAIDDEATHKNIGHT_M_01 - Rosso"] = {
435754,
},
["Set: 5.0 - PLATE_RAIDDEATHKNIGHT_M_01 - Blu"] = {
435755,
},
["Set: 5.0 - PLATE_RAIDDEATHKNIGHT_N_01 - Verde"] = {
435756,
},
["Set: 5.0 - PLATE_RAIDDEATHKNIGHT_N_01 - Blu"] = {
435759,
},
["Set: 5.0 - PLATE_RAIDDEATHKNIGHT_N_01 - Rosso"] = {
435760,
},
["Set: 5.0 - PLATE_RAIDPALADIN_L_01 - Rosso"] = {
435766,
},
["Set: 5.0 - PLATE_RAIDPALADIN_L_01 - Nero"] = {
435767,
},
["Set: 5.0 - PLATE_RAIDPALADIN_L_01 - Bianco"] = {
435768,
},
["Set: 5.0 - PLATE_RAIDPALADIN_M_01 - Bianco"] = {
435769,
},
["Set: 5.0 - PLATE_RAIDPALADIN_M_01 - Oro"] = {
435770,
},
["Set: 5.0 - PLATE_RAIDPALADIN_M_01 - Argento"] = {
435771,
},
["Set: 5.0 - PLATE_RAIDPALADIN_N_01 - Blu"] = {
435772,
},
["Set: 5.0 - PLATE_RAIDPALADIN_N_01 - Originale"] = {
435774,
},
["Set: 5.0 - PLATE_RAIDPALADIN_N_01 - Scuro"] = {
435775,
},
["Set: 5.0 - PLATE_RAIDWARRIOR_L_01 - Oro"] = {
435776,
},
["Set: 5.0 - PLATE_RAIDWARRIOR_L_01 - Nero"] = {
435777,
},
["Set: 5.0 - PLATE_RAIDWARRIOR_L_01 - Rosso"] = {
435778,
},
["Set: 5.0 - PLATE_RAIDWARRIOR_L_01 - Argento"] = {
435779,
},
["Set: 5.0 - PLATE_RAIDWARRIOR_M_01 - Oro"] = {
435780,
},
["Set: 5.0 - PLATE_RAIDWARRIOR_M_01 - Argento"] = {
435781,
},
["Set: 5.0 - PLATE_RAIDWARRIOR_M_01 - Scuro"] = {
435782,
},
["Set: 5.0 - PLATE_RAIDWARRIOR_N_01 - Viola"] = {
435783,
},
["Set: 5.0 - PLATE_RAIDWARRIOR_N_01 - Rosso"] = {
435784,
},
["Set: 5.0 - PLATE_RAIDWARRIOR_N_01 - Marrone"] = {
435785,
},
["Candela al Caffè"] = {
435882,
},
["[DNT] Purchase Buckle"] = {
436007,
},
["Catene del Cacciatore"] = {
436031,
436211,
436229,
436240,
},
["Vincolamento Vera del Vincolo"] = {
436085,
},
["Dono del Vincolo"] = {
436132,
},
["Piccone Spaccaterra"] = {
436133,
},
["Fiala di Feromoni Aggressivi"] = {
436176,
},
["Sgombro Tossico"] = {
436254,
436308,
436310,
436312,
},
["Unione Gemme"] = {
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
["Ricordo della Vendetta"] = {
436583,
436585,
},
["Razzi Colla dei Goblin"] = {
436603,
},
["Oggetto di Prova C"] = {
436651,
},
["Esca per Ragnetti"] = {
436717,
},
["Gemme Infrante"] = {
436869,
},
["Play Convo [DNT]"] = {
468254,
},
["Tempesta di Vita"] = {
437014,
437016,
},
["[DNT] Portal to the Windward Isle"] = {
437035,
},
["Cernia Ciecombra"] = {
437097,
},
["Cannoneggiamento di Gambafusto"] = {
437110,
},
["Polly Roger"] = {
437162,
},
["Pollaio"] = {
437263,
},
["Elementi Mutanti"] = {
437495,
438489,
},
["Chelio"] = {
437600,
},
["Pinzia"] = {
437601,
},
["Bengala di Segnalazione dei Precipizi Sacri"] = {
437628,
},
["Camuffatore da Anatra"] = {
437726,
},
["Esplosivi Depredati"] = {
437759,
},
["Cassa da Battaglia"] = {
437770,
},
["Sblocco Camuffamento da Anatra Nera"] = {
437903,
},
["Sblocco Camuffamento da Anatra Marrone"] = {
437910,
},
["Sblocco Camuffamento da Germano Reale"] = {
437911,
},
["Sblocco Camuffamento da Anatra Rosa"] = {
437967,
},
["Sblocco Camuffamento da Anatra Bianca"] = {
437970,
},
["Sblocco Camuffamento da Anatra Gialla"] = {
437974,
},
["Tricorno Piumato Minuscolo"] = {
438055,
},
["Granata di Profumo"] = {
438274,
},
["Birra della Salute"] = {
438407,
},
["Segnale di Pericolo Scuro"] = {
438546,
},
["Presa del Corridore nel Tempo"] = {
438570,
},
["Ologemma Draenoriana"] = {
438606,
},
["Imbarcazione a Prova di Tempesta"] = {
438619,
},
["Set: Armatura Lacera del Gladiatore"] = {
438746,
},
["Set: Armatura Rovinata del Gladiatore"] = {
438747,
},
["Corno della Dichiarazione"] = {
438753,
},
["Pungy"] = {
438775,
},
["[DNT] Push Socket Gem Tutorial"] = {
438882,
},
["[DNT] Socket Gem Tutorial Credit"] = {
438884,
},
["Gambiere di Stoffa del Concorrente Algari"] = {
438889,
},
["Spalletti di Stoffa del Concorrente Algari"] = {
438890,
},
["Stivaletti di Stoffa del Concorrente Algari"] = {
438891,
},
["Fasce di Stoffa del Concorrente Algari"] = {
438892,
},
["Cappuccio di Stoffa del Concorrente Algari"] = {
438893,
},
["Guanti di Stoffa del Concorrente Algari"] = {
438894,
},
["Tunica di Stoffa del Concorrente Algari"] = {
438895,
},
["Fascia di Stoffa del Concorrente Algari"] = {
438896,
},
["Mantello di Stoffa del Concorrente Algari"] = {
438897,
},
["Stivali di Cuoio del Concorrente Algari"] = {
438898,
},
["Corazza di Cuoio del Concorrente Algari"] = {
438899,
},
["Maschera di Cuoio del Concorrente Algari"] = {
438900,
},
["Spalletti di Cuoio del Concorrente Algari"] = {
438901,
},
["Cintura di Cuoio del Concorrente Algari"] = {
438902,
},
["Calzoni di Cuoio del Concorrente Algari"] = {
438903,
},
["Guanti di Cuoio del Concorrente Algari"] = {
438904,
},
["Bracciali Leggeri di Cuoio del Concorrente Algari"] = {
438905,
},
["Stivaletti Inanellati del Concorrente Algari"] = {
438906,
},
["Cotta Inanellata del Concorrente Algari"] = {
438907,
},
["Copricapo Inanellato del Concorrente Algari"] = {
438908,
},
["Spalline Inanellate del Concorrente Algari"] = {
438909,
},
["Cinturone Inanellato del Concorrente Algari"] = {
438910,
},
["Gambiere Inanellate del Concorrente Algari"] = {
438911,
},
["Guanti Lunghi Inanellati del Concorrente Algari"] = {
438912,
},
["Polsiere Inanellate del Concorrente Algari"] = {
438913,
},
["Pettorale Corazzato a Piastre del Concorrente Algari"] = {
438914,
},
["Calzari a Piastre del Concorrente Algari"] = {
438915,
},
["Guanti Lunghi a Piastre del Concorrente Algari"] = {
438916,
},
["Elmo a Piastre del Concorrente Algari"] = {
438917,
},
["Gambiere Rinforzate a Piastre del Concorrente Algari"] = {
438918,
},
["Paraspalle a Piastre del Concorrente Algari"] = {
438919,
},
["Cintura Foderata a Piastre del Concorrente Algari"] = {
438920,
},
["Bracciali Foderati a Piastre del Concorrente Algari"] = {
438921,
},
["Occhiali di Stoffa del Concorrente Algari"] = {
438922,
},
["Occhiali di Cuoio del Concorrente Algari"] = {
438923,
},
["Occhiali di Maglia del Concorrente Algari"] = {
438924,
},
["Occhiali a Piastre del Concorrente Algari"] = {
438925,
},
["Bracciali di Stoffa del Concorrente Algari"] = {
438926,
},
["Bracciali di Cuoio del Concorrente Algari"] = {
438927,
},
["Bracciali di Maglia del Concorrente Algari"] = {
438928,
},
["Bracciali a Piastre del Concorrente Algari"] = {
438929,
},
["[DNT] Push Scrapping Tutorial"] = {
438978,
},
["Kill Credit: Improved Poultice Acquired [DNT]"] = {
439011,
},
["Ala di Pietra del Risveglio"] = {
439058,
},
["Risveglio Ala di Rubino"] = {
439060,
},
["Adunata delle Forze"] = {
439137,
},
["Selvante da Viaggio"] = {
439138,
},
["Clessidra Sfuggente"] = {
439228,
},
["Pietrabronzea Rapida"] = {
439229,
},
["Cronografo Decelerante"] = {
439230,
},
["Ipersfera Effimera"] = {
439231,
},
["Filo Temporale Sincrono"] = {
439232,
},
["Coraggio Impavido"] = {
439413,
},
["Residuo Divoratore"] = {
450905,
},
["Residuo Vorace"] = {
450903,
},
["Residuo Affamato"] = {
450904,
},
["Lanciatore di Bengala Sentinella"] = {
439572,
},
["Set: Stracci del Bucaniere Temerario"] = {
439634,
},
["Candela di Sangue Nero"] = {
439819,
},
["Zucca A Depredata"] = {
439833,
441446,
},
["Zucca B Depredata"] = {
439839,
},
["Zucca C Depredata"] = {
439844,
},
["Vecchio Scarpone Depredato"] = {
439855,
},
["Evocazione: Trivellatore delle Caverne a Due Teste"] = {
439898,
},
["Evocazione: Fondalio"] = {
439994,
},
["Motore Fantastico"] = {
440003,
},
["Spazzola Impolverata"] = {
440009,
},
["Borsa Grande di Emblemi Onirici del Draco"] = {
440088,
},
["Borsello Grande di Emblemi Risvegliati del Draghetto"] = {
440103,
},
["Vecchio Scarpone"] = {
440230,
},
["Carriola"] = {
440244,
},
["Scopa"] = {
440245,
},
["Pergamena Senza Tempo dell'Intelletto"] = {
440354,
},
["Pergamena Senza Tempo della Fermezza"] = {
440355,
},
["Pergamena Senza Tempo della Selva"] = {
440361,
},
["Pergamena Senza Tempo dell'Urlo di Battaglia"] = {
440364,
},
["Mangiatore di Anime di Zovaal"] = {
440444,
},
["Scaglia del Risveglio"] = {
440537,
440572,
},
["Completamento Tracciamento Missione"] = {
440654,
},
["Combinazione Pietra del Nulla"] = {
440698,
},
["Bende Raccolte"] = {
440729,
},
["Filo dell'Esperienza"] = {
440831,
443196,
443206,
443215,
452592,
452600,
452608,
452616,
},
["Gentilezza di Chi-Ji"] = {
440839,
},
["Pergamena Senza Tempo del Caos"] = {
440851,
},
["Pergamena Senza Tempo della Potenza Mistica"] = {
440852,
},
["Preghiera della Disperazione Purificata"] = {
440853,
},
["Preghiera del Dubbio Purificato"] = {
440854,
},
["Preghiera della Paura Purificata"] = {
440855,
},
["Mettimi in Acqua"] = {
440905,
},
["Set: Piastre del Vendicatore Sacro"] = {
440944,
},
["Set: Sete del Culto Abissale"] = {
440946,
},
["Set: Uniforme d'Onice Igneo"] = {
440947,
},
["Set: Paramenti della Rinascita di Ela'lothen"] = {
440948,
},
["Set: Fiamme del Blasfemo Aldrachi"] = {
440949,
},
["Set: Completo del Guardiano Shandaren"] = {
440950,
},
["Set: Gioielli della Chiamata della Tentazione"] = {
440952,
},
["Set: Trofei del Campione Fanatico"] = {
440953,
},
["Set: Esoscheletro Forgiato nell'Anima Avvolta"] = {
440954,
},
["Set: Vessillo del Magistro Sin'dorei"] = {
440955,
},
["Set: Scaglie dell'Incettatore d'Oro"] = {
440956,
},
["Set: Mimetizzazione del Cacciatore Nubetetra"] = {
440957,
},
["Set: Imminenza del Discepolo di Krag'wa"] = {
440958,
},
["Arsenale: Armamenti del Vendicatore Sacro"] = {
440959,
},
["Arsenale: Segreti del Culto Abissale"] = {
440961,
},
["Arsenale: Lame d'Onice Igneo"] = {
440962,
},
["Arsenale: Benedizioni della Rinascita"] = {
440963,
},
["Arsenale: Lame del Blasfemo Aldrachi"] = {
440964,
},
["Arsenale: Arsenale del Guardiano Shandaren"] = {
440965,
},
["Arsenale: Strumenti della Chiamata della Tentazione"] = {
440966,
},
["Arsenale: Aggressione del Campione Fanatico"] = {
440967,
},
["Arsenale: Armamenti Forgiati nell'Anima Avvolta"] = {
440968,
},
["Arsenale: Incantamento del Magistro Sin'dorei"] = {
440969,
},
["Arsenale: Tesoro dell'Incettatore d'Oro"] = {
440970,
},
["Arsenale: Preferenza del Cacciatore Nubetetra"] = {
440971,
},
["Arsenale: Attrezzi del Discepolo di Krag'wa"] = {
440973,
},
["Attacco: Freccia Brinosa"] = {
440983,
},
["Feromoni Nerubiani"] = {
441023,
},
["Bottiglia Depredata"] = {
441031,
},
["Tamburi Eterni"] = {
441076,
},
["Fiala del Corridore nel Tempo"] = {
441079,
},
["Fiasca del Potere del Corridore nel Tempo"] = {
441108,
},
["Fiasca di Salute del Corridore nel Tempo"] = {
441109,
},
["Dolcetto per Draco"] = {
441117,
1225965,
},
["Api?"] = {
441148,
},
["Buono di Nostwin"] = {
441154,
1225967,
},
["Pergamena d'Evocazione"] = {
441169,
},
["Frenesia Virtuosa"] = {
441198,
441199,
},
["Martire Sacro"] = {
441209,
441210,
},
["Kit per Riparazioni"] = {
441251,
},
["Incisione Piccone"] = {
441296,
},
["Ricordo di Grifone Dorato"] = {
441324,
},
["Viverna dei Venti Ricordata"] = {
441325,
},
["Uovo Delizioso"] = {
441330,
},
["Propaganda dell'Ordine della Notte"] = {
441366,
},
["Modalità Aracnofobia"] = {
441437,
},
["Cozza Appetitosa"] = {
441443,
},
["Sacca di Spezie"] = {
441444,
},
["Impugnatura dell'Arma Benedetta"] = {
443743,
},
["Legatura d'Armatura Informe"] = {
443902,
},
["Trascinamento Ragnatela"] = {
450901,
},
["Telecomando di Remy"] = {
441563,
},
["Ricordo di Zampaumida"] = {
441643,
},
["Granata di Feromoni"] = {
441663,
},
["Trappola per Rane di Pietraferma"] = {
441756,
},
["Pterrordattilo d'Ambra"] = {
441794,
},
["Casco di Sicurezza"] = {
441807,
},
["Sdraio Colorata"] = {
441839,
},
["Modellazione"] = {
444278,
},
["Occhio del Risveglio"] = {
441871,
},
["Vaso di Scintillucciole"] = {
442106,
},
["Attacco: Spaccaterra"] = {
441970,
},
["Attacco: Turbinio di Fuoco"] = {
441971,
},
["Attacco: Scudo Benedetto"] = {
441972,
},
["Attacco: Sfera di Mana"] = {
441973,
},
["Attacco: Ascia Rovente"] = {
441974,
},
["Attacco: Venti Taglienti"] = {
441975,
},
["Attacco: Bomba Stellare"] = {
441976,
},
["Attacco: Sgombro Tossico"] = {
441978,
},
["Utilità: Triboli Esplosivi"] = {
441979,
},
["Utilità: Dissolvenza in Ombra"] = {
441980,
},
["Utilità: Forma da Silfo"] = {
441982,
},
["Utilità: Catene del Cacciatore"] = {
441983,
},
["Utilità: Balzo Sismico"] = {
441984,
},
["Utilità: Respinta"] = {
441985,
},
["Utilità: Cumulo di Neve"] = {
441986,
},
["Utilità: Trappole d'Acciaio"] = {
441995,
},
["Utilità: Tempesta di Vento"] = {
441996,
},
["Oggetto: Tempo Imbottigliato"] = {
442057,
},
["Oggetto: Barile Rotolante"] = {
442070,
},
["Oggetto: Pollaio"] = {
442071,
},
["Oggetto: Lanciatore Gravitazionale Gnomesco"] = {
442072,
},
["Oggetto: Razzi Colla dei Goblin"] = {
442073,
},
["Oggetto: Cannoneggiamento di Gambafusto"] = {
442074,
},
["Oggetto: Meccanomoto"] = {
442075,
},
["Oggetto: Stuzzichini per Pappagallo"] = {
442076,
},
["Oggetto: Cassa Manomessa"] = {
442080,
},
["Oggetto: Bomba Fumogena"] = {
442081,
},
["Oggetto: Imbarcazione a Prova di Tempesta"] = {
442082,
},
["Oggetto: Strano Pupazzo di Neve"] = {
442083,
},
["Oggetto: Imboscata"] = {
442085,
},
["Scheggia Depredata"] = {
442093,
},
["Scheggia Brillante"] = {
442136,
},
["Estrazione Elementale"] = {
442171,
},
["Siringa del Contaminatore"] = {
442205,
},
["Ragnatela Reattiva"] = {
442208,
},
["Stendardo Draconico degli Aspetti"] = {
442240,
},
["Ricordo di Costrutto"] = {
442327,
},
["Ricordo di Progenie"] = {
442337,
},
["Meccanotuta della Volta di Pietra"] = {
442358,
},
["Scudo Barricata Fulminante"] = {
442371,
442404,
442407,
442411,
},
["Tomo del Risveglio Draconico"] = {
442401,
},
["Utilità: Scudo Barricata Fulminante"] = {
442413,
},
["Miccia di Fuocobrado"] = {
442429,
},
["Arconte della Tempesta"] = {
442445,
442816,
442819,
442840,
442862,
},
["Scatola di Lanciabili"] = {
442444,
},
["Esca per Pesce Arcobaleno Speculare"] = {
451523,
},
["Esca per Spigola di Fiume Quieta"] = {
451525,
},
["Esca per Luccio di Dorn"] = {
451526,
},
["Esca per Pesce Martello di Arathor"] = {
451527,
},
["Esca per Grandocchio Ruggente"] = {
451528,
},
["Odore dell'Esca per Bestie"] = {
442807,
},
["Esca per Bestie Suprema"] = {
460482,
},
["Spirito del Fuoco Vendicativo"] = {
442701,
},
["Set: Conoscenza dell'Educatore Porpora"] = {
442753,
},
["Set: Conoscenza dell'Educatore Lilla"] = {
442754,
},
["Set: Conoscenza dell'Educatore Rigoglioso"] = {
442755,
},
["Set: Conoscenza dell'Educatore di Cobalto"] = {
442756,
},
["Set: Conoscenza dell'Educatore di Mezzanotte"] = {
442757,
},
["Set: Indumenti Quotidiani Sabbiosi"] = {
442758,
},
["Set: Indumenti Quotidiani Marroni"] = {
442759,
},
["Set: Indumenti Quotidiani Terrestri"] = {
442760,
},
["Set: Indumenti Quotidiani Bruni"] = {
442761,
},
["Set: Indumenti Quotidiani Tortora"] = {
442762,
},
["Set: Eleganza del Patrono Vermiglio"] = {
442763,
},
["Set: Eleganza del Patrono Regale"] = {
442764,
},
["Set: Eleganza del Patrono Verdeggiante"] = {
442765,
},
["Set: Eleganza del Patrono Celestiale"] = {
442766,
},
["Set: Eleganza del Patrono di Corte"] = {
442767,
},
["Set: Monili del Ricettatore Versatile"] = {
442768,
},
["Set: Monili del Ricettatore Arcano"] = {
442769,
},
["Set: Monili del Ricettatore Bizzarro"] = {
442770,
},
["Set: Monili del Ricettatore Peculiare"] = {
442771,
},
["Set: Monili del Ricettatore Occulto"] = {
442772,
},
["Set: Uniforme del Gran Lavoratore Cachi"] = {
442773,
},
["Set: Uniforme del Gran Lavoratore Ocra"] = {
442774,
},
["Set: Uniforme del Gran Lavoratore Borgogna"] = {
442775,
},
["Set: Uniforme del Gran Lavoratore Beige"] = {
442776,
},
["Set: Uniforme del Gran Lavoratore Blu"] = {
442777,
},
["Set: Talento dell'Artigiano Plasmato"] = {
442778,
},
["Set: Talento dell'Artigiano Intrecciato"] = {
442779,
},
["Set: Talento dell'Artigiano Scelto"] = {
442780,
},
["Set: Talento dell'Artigiano Macchiato"] = {
442781,
},
["Set: Talento dell'Artigiano Fuligginoso"] = {
442782,
},
["Set: Orientamento del Cartografo Zafferano"] = {
442783,
},
["Set: Orientamento del Cartografo Oceanico"] = {
442784,
},
["Set: Orientamento del Cartografo Cremisi"] = {
442785,
},
["Set: Orientamento del Cartografo Profondo"] = {
442786,
},
["Set: Orientamento del Cartografo Muschioso"] = {
442787,
},
["Emblema di Stima dei Terrigeni"] = {
442792,
},
["Attacco. Arconte della Tempesta"] = {
442809,
},
["Semina Seme di Khaz Algar Cristallino"] = {
442854,
},
["Semina Seme di Khaz Algar Irradiato"] = {
442888,
},
["Semina Seme di Khaz Algar Infuso di Spore"] = {
442889,
},
["Impostazione Mappa Chiave del Potere: Prioria della Fiamma Sacra"] = {
442933,
},
["Impostazione Mappa Chiave del Potere: Corveria"] = {
442934,
},
["Impostazione Mappa Chiave del Potere: Volta di Pietra"] = {
442935,
},
["Impostazione Mappa Chiave del Potere: Città dei Fili"] = {
442936,
},
["Impostazione Mappa Chiave del Potere: Ara-Kara, Città degli Echi"] = {
442938,
},
["Impostazione Mappa Chiave del Potere: Faglia di Fiammoscura"] = {
442939,
},
["Impostazione Mappa Chiave del Potere: Alba Infranta"] = {
442940,
},
["Impostazione Mappa Chiave del Potere: Idromelificio Cinereo"] = {
442941,
},
["Torcia della Pattuglia"] = {
442962,
},
["Concime Magico"] = {
443019,
1223396,
},
["Concime Infuso"] = {
443023,
1223395,
},
["Concime Potenziato"] = {
443024,
1223394,
},
["[DNT] Set Thread Count to Expected"] = {
443104,
},
["Ingordigia Abissale"] = {
443124,
},
["Mandato della Regina Folle"] = {
443128,
},
["Sblocco Aiutante Putrido"] = {
443153,
},
["Sblocco Yeti Misterioso"] = {
443161,
},
["Sblocco Pupazzo di Neve Piccino"] = {
443164,
},
["Sblocco Mini Greench"] = {
443165,
},
["Unguento Gelatinoso"] = {
443241,
},
["Elisir Torbido"] = {
443242,
},
["Filtro Magico Maleodorante"] = {
443243,
},
["Piuma di Corvo della Tempesta Caricata"] = {
460469,
},
["Sigillo dell'Armonia Algari"] = {
443378,
},
["Nucleo Entropico degli Skardyn"] = {
443380,
},
["Boccale di Idromele Cinereo"] = {
446648,
},
["Ago di Destintela"] = {
443384,
},
["Vespa del Miele Vorace"] = {
448904,
},
["Locus della Potenza"] = {
443417,
443426,
},
["Materializzatore di Barili Sinergico"] = {
443393,
},
["Scheggia di Skarmorak"] = {
443407,
443409,
},
["Lanciatore di Ingranarang"] = {
443411,
},
["Sinfonia del Cantascarti"] = {
443414,
},
["Concrezione del Gran Oratore"] = {
443415,
462035,
},
["Preghiera della Rabbia Purificata"] = {
443455,
},
["Preghiera dell'Orgoglio Purificato"] = {
443456,
},
["Preghiera dell'Odio Purificato"] = {
443457,
},
["Preghiera della Violenza Purificata"] = {
443483,
},
["Impostazione Mappa Chiave del Potere: Grim Batol"] = {
443501,
},
["Flussafiamme 7000"] = {
443513,
},
["Fischietto del Portatore di Candela"] = {
443525,
},
["Cera di Ardikon Intagliata"] = {
443527,
},
["Bulino del Re delle Candele"] = {
443529,
462044,
},
["Residuo di Tenebra"] = {
443530,
},
["Luce di Rinforzo"] = {
443531,
},
["Tomo della Devozione alla Luce"] = {
443533,
443535,
},
["Scheggialuce Esplosiva"] = {
443536,
450916,
},
["Pietra del Patto del Vuoto"] = {
443537,
},
["Cristallo Potenziante di Anub'ikkaj"] = {
443538,
},
["Rintocco di Mereldar"] = {
450561,
450641,
},
["Sacca della Stirpe di Ara-Kara"] = {
443541,
},
["Modulo d'Aggressione Rifrangente"] = {
443544,
},
["Ghiandola di Sciame Incessante"] = {
443545,
},
["Orazione Opprimente"] = {
443552,
},
["Strumenti delle Zanne Gemelle"] = {
443556,
450044,
},
["Amalgama Coagulato Viscoso"] = {
443557,
},
["Membrana Coagulata"] = {
443558,
},
["Mistura Cirrale"] = {
443559,
},
["Lanterna Legapietra"] = {
443570,
453265,
},
["Corriere Affascinante"] = {
443660,
},
["Candela Sacra"] = {
443688,
},
["Vittoria Tossica"] = {
443689,
},
["Individuatore di Bestie delle Nebbie"] = {
443721,
},
["Brace Unificatrice"] = {
443735,
},
["Scintilla di Beledar"] = {
443736,
},
["Fiamma Rituale"] = {
443737,
},
["Impeto Adrenalinico"] = {
443762,
},
["Brigliavento"] = {
443770,
443787,
},
["Nutrimento di Freya"] = {
443814,
},
["Bracciali Leggeri di Piume di Corvo"] = {
443949,
},
["Artigli del Tuonassalto Roboante"] = {
443950,
},
["Fibbia dell'Ape Operosa"] = {
443958,
},
["Stivali Volanti Rinforzati"] = {
443960,
},
["Brigata Sacra"] = {
450964,
},
["[DNT] Deviate Fish Buff Randomizer"] = {
444025,
},
["Somministrazione Siero Antiparalisi"] = {
451574,
},
["Contratto della Mietitrice del Vuoto"] = {
444067,
},
["Avambracci dell'Oscurità Crescente"] = {
444068,
},
["Fibbia dell'Impeto Adrenalinico"] = {
444070,
},
["Stivaloni della Fiamma Unificatrice"] = {
444071,
},
["Paramani del Portatore della Torcia Benedetto"] = {
444073,
},
["Potenziamento d'Armatura Tempestoso"] = {
444102,
},
["Potenziamento d'Armatura del Difensore"] = {
444103,
},
["Cappello dell'Alchimista Nerubiano"] = {
444106,
},
["Grembiule del Mastro Forgiatore Terrigeno"] = {
444108,
},
["Guanti Lunghi del Signore degli Scarti Caricati"] = {
444111,
},
["Pacchetto dell'Erbalista Legapietra"] = {
444113,
},
["Copertura del Gioielliere Terrigeno"] = {
444115,
},
["Camice del Conciatore Arathi"] = {
444117,
},
["Pacchetto del Braccatore Profondo"] = {
444119,
},
["Cappello del Braccatore Profondo"] = {
444121,
},
["Tamburi Tonanti"] = {
444257,
},
["Spirito Instancabile"] = {
444136,
444137,
},
["Lama Distorta della Mietitrice del Vuoto"] = {
444135,
},
["Runa Vantus - Palazzo dei Nerub'ar"] = {
458642,
458674,
458694,
},
["Verga da Mescolatura dell'Alchimista Paziente"] = {
444207,
},
["Mattarello Inciso"] = {
444209,
},
["Contratto - Adunanza delle Profondità"] = {
444217,
454934,
454935,
454936,
},
["Contratto - Arathi dei Precipizi Sacri"] = {
444218,
454937,
454938,
454939,
},
["Contratto - Fili Recisi"] = {
444219,
454940,
454941,
454942,
},
["Contratto - Concilio di Dornogal"] = {
444220,
454931,
454932,
454933,
},
["Missiva Algari dell'Ingegno"] = {
444229,
},
["Missiva Algari della Parsimonia"] = {
444230,
},
["Missiva Algari della Creazione Multipla"] = {
444231,
},
["Missiva Algari della Velocità di Creazione"] = {
444232,
},
["Missiva Algari della Precisione"] = {
444233,
},
["Missiva Algari della Percezione"] = {
444234,
},
["Missiva Algari della Destrezza"] = {
444235,
},
["Chelicero del Behemoth Corrotto"] = {
444258,
},
["Veleno Digestivo"] = {
444264,
},
["Bussola della Famiglia Barbabronzea"] = {
444265,
444266,
},
["Coagulo Strisciante"] = {
444271,
444282,
},
["Arma da Fuoco del Lampionaio"] = {
444274,
},
["Siringa Terrificante"] = {
444276,
452839,
},
["Autorità del Signore dello Sciame"] = {
444292,
},
["Medaglione del Concorrente Algari"] = {
444336,
},
["Fregio dell'Alacrità del Concorrente Algari"] = {
444337,
},
["Emblema del Concorrente Algari"] = {
444338,
},
["Organo Corrosivo del Terrore dei Cieli"] = {
444488,
},
["Marchiato dall'Acido"] = {
444489,
},
["Aspiratore di Fuchi del Miele"] = {
444491,
},
["Protezione della Salvezza"] = {
444621,
445055,
},
["Combinazione delle Offerte"] = {
444691,
},
["Invocazione di Morte"] = {
444700,
},
["Cera Ribollente"] = {
444755,
},
["Lucerna Sussurrante"] = {
456158,
},
["Pesce Martello di Arathor"] = {
456584,
},
["Redundant Update Zone Auras, Phase Shift, and Interactions"] = {
444913,
},
["Baratro della Follia"] = {
444977,
444982,
},
["Ragnatela del Maestro delle Spie"] = {
444958,
444959,
},
["Uovo Mercuriale di Ovi'nax"] = {
445066,
},
["Specialità di Sushi"] = {
457302,
},
["Dono di Beledar"] = {
445108,
},
["Addio dell'Imperatrice"] = {
445109,
},
["Tagliere del Buffone"] = {
445110,
},
["Provviste dello Straniero"] = {
445111,
},
["Banchetto del Giorno Divino"] = {
445112,
457283,
},
["Banchetto della Mascherata di Mezzanotte"] = {
445113,
457285,
},
["Stufato di Tutto"] = {
445115,
455960,
},
["Pesce Fritto e Patatine"] = {
457301,
},
["Carica per Demolizione degli Arathi"] = {
445165,
},
["Arsenale Interminabile di Sikran"] = {
445203,
447970,
},
["Raffica di Vilpigne"] = {
445245,
},
["Furia dei Cavalcatempesta"] = {
445317,
},
["Olio della Grazia di Beledar"] = {
451925,
451926,
451927,
},
["Celerità Radiosa"] = {
445320,
},
["Forza degli Ossequenti"] = {
445321,
},
["Intelletto del Concilio"] = {
445322,
},
["Verga Runica di Pietra del Nulla"] = {
445323,
462040,
},
["Canto del Ritorno Vitale Corazzato"] = {
445325,
},
["Ornamento Illusorio - Cristallo"] = {
445327,
},
["Precisione Algari"] = {
445328,
},
["Canto della Velocità Corazzata"] = {
445330,
},
["Autorità dell'Aria"] = {
445331,
},
["Radiosità Cristallina"] = {
445333,
},
["Canto dell'Elusione Corazzata"] = {
445334,
},
["Marcia della Cavalleria"] = {
445335,
},
["Autorità delle Tempeste"] = {
445336,
},
["Ornamento Illusorio - Ombra"] = {
445337,
},
["Olio di Mana Algari"] = {
451869,
451873,
451874,
},
["Autorità della Potenza Radiosa"] = {
445339,
},
["Versatilità Luccicante"] = {
445340,
},
["Autorità delle Profondità"] = {
445341,
},
["Sussurro dell'Elusione Setosa"] = {
445344,
},
["Olio delle Tossine Profonde"] = {
445346,
451882,
451901,
451902,
},
["Emblema dell'Aralda Runico Incantato"] = {
445347,
},
["Sussurro del Ritorno Vitale Setoso"] = {
445348,
},
["Versatilità Radiosa"] = {
445349,
},
["Tenacia degli Ossequenti"] = {
445351,
},
["Agilità dei Cavalcatempesta"] = {
445353,
},
["Emblema dell'Aralda Dorato Incantato"] = {
445354,
},
["Colpo Critico Luccicante"] = {
445358,
},
["Maestria Maledetta"] = {
445359,
},
["Ornamento Illusorio - Rune"] = {
445360,
},
["Destrezza Algari"] = {
445364,
},
["Marcia dell'Esploratore"] = {
445368,
},
["Sussurro della Velocità Setosa"] = {
445373,
},
["Sussurro del Ritorno Vitale Corazzato"] = {
445374,
},
["Maestria Radiosa"] = {
445375,
},
["Sussurro della Velocità Corazzata"] = {
445376,
},
["Ingegno Algari"] = {
445378,
},
["Astuzia del Concilio"] = {
445379,
},
["Percezione Algari"] = {
445380,
},
["Maestria Luccicante"] = {
445381,
},
["Stile Gioioso - Terrigeni"] = {
445382,
},
["Versatilità Maledetta"] = {
445383,
},
["Celerità Luccicante"] = {
445384,
455488,
},
["Artisticità dei Legapietra"] = {
445385,
},
["Canto della Grazia Alata"] = {
445386,
},
["Colpo Critico Radioso"] = {
445387,
},
["Celerità Maledetta"] = {
445388,
},
["Canto della Rapidità d'Immersione"] = {
445389,
},
["Sussurro dell'Elusione Corazzata"] = {
445392,
},
["Canto delle Zanne Prosciuganti"] = {
445393,
},
["Colpo Critico Maledetto"] = {
445394,
},
["Marcia del Difensore"] = {
445396,
},
["Parsimonia Algari"] = {
445398,
},
["Emblema dell'Aralda Logoro Incantato"] = {
445399,
},
["Ornamento Illusorio - Radiosità"] = {
445401,
},
["Autorità della Determinazione Ardente"] = {
445403,
},
["Nettare Cinereo"] = {
445479,
456574,
},
["Sprintapasso"] = {
445480,
456575,
},
["Frappé di Frana"] = {
445482,
456413,
},
["Dolcetto Appiccicaticcio"] = {
445483,
456577,
},
["Barretta di Candela Sciolta"] = {
445484,
456363,
},
["Brulicamalanni"] = {
445488,
},
["Saltatore del Muschio"] = {
445493,
},
["Barile di Demolizione degli Arathi"] = {
445516,
},
["Sistemazione Difese"] = {
445549,
},
["Incubazione Sospesa"] = {
445560,
},
["Forgiamagie Aberrante"] = {
445593,
445619,
},
["Tiberius"] = {
445823,
},
["Zampina"] = {
445824,
},
["Vaniglia"] = {
445826,
},
["Argo"] = {
445828,
},
["Supporto dell'Acquadator Extremo"] = {
445938,
},
["Torcia Guizzante"] = {
445981,
},
["Arsenale: Martelli della Tempesta Oscuri del Cavalcatempesta"] = {
445983,
},
["Arsenale: Martelli della Tempesta di Bronzo del Cavalcatempesta"] = {
445990,
},
["Esperienza Bonus"] = {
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
["Arsenale: Martelli della Tempesta d'Argento del Cavalcatempesta"] = {
445992,
},
["Fulgola Benedetta"] = {
446004,
},
["Illusione: Corruzione dello Sha"] = {
446009,
1251395,
},
["Fenice Venerabile"] = {
446017,
},
["Serpe dell'Imperatore Astrale"] = {
446022,
},
["Borsa Trionfale di Emblemi dell'Aralda Intagliati"] = {
446023,
},
["Apesto"] = {
446024,
},
["Oop'lajax"] = {
446027,
},
["Salterino Paludombra"] = {
446031,
},
["Possesso Martello della Tempesta"] = {
446033,
},
["Pacchetto Celebrativo di Emblemi dell'Aralda Runici"] = {
446038,
},
["Aggregato Glorioso di Emblemi dell'Aralda Dorati"] = {
446045,
},
["Filatore"] = {
446046,
},
["Anub'rekyute"] = {
446047,
},
["Telino"] = {
446048,
},
["Pizzimorso"] = {
446049,
},
["Dirigibile delle Scorribande"] = {
446052,
},
["Trasmutageno Informe"] = {
446059,
},
["Zecca del Sangue Frenetica"] = {
446119,
},
["Tutina da Murloc Pinnabbraccio Verde"] = {
446137,
},
["Tutina da Murloc Pinnabbraccio Viola"] = {
446151,
},
["Trasmittente Infida"] = {
446209,
},
["Borsa di Emblemi dell'Aralda Intagliati"] = {
446346,
},
["Tagliaonde Scalciante di Kezan"] = {
446352,
},
["Saltinragno"] = {
446434,
},
["Nuvola"] = {
446435,
},
["Salto Saltino"] = {
446438,
},
["Frang"] = {
446440,
},
["Salterino Golarossa"] = {
446452,
},
["Salticchio"] = {
446463,
},
["Saltorino"] = {
446464,
},
["Acquetto"] = {
446465,
},
["Piccolo Tritaossa"] = {
446493,
},
["Microspora Viola"] = {
446498,
},
["Microspora di Smeraldo"] = {
446501,
},
["Alavenefica"] = {
446512,
},
["Sceaduthax"] = {
446513,
},
["Beviossa Nidiale"] = {
446514,
},
["Fulgola Vibrante"] = {
446585,
},
["Borsello di Emblemi dell'Aralda Logori"] = {
446686,
},
["Pacchetto di Emblemi dell'Aralda Runici"] = {
446691,
},
["Stoppetto"] = {
446734,
},
["Bruciam"] = {
446750,
},
["Strisciatore delle Profondità"] = {
446755,
},
["Troglorana"] = {
446768,
},
["Laringe dell'Oratore Opprimente"] = {
446787,
},
["Salterino Striscianetta"] = {
446791,
},
["Rosetta Muschietta"] = {
446798,
},
["Terriccino"] = {
446801,
},
["Ragnetto Filatore di Rak-Ush"] = {
446820,
},
["Reliquia Amorfa"] = {
472120,
},
["Bracciali dell'Alba Calda"] = {
457629,
},
["Bracciali del Vespro Fresco"] = {
455524,
},
["Cappello da Giardinaggio Artigianale"] = {
446970,
},
["Cappello da Pesca Artigianale"] = {
446971,
},
["Cappello da Incantatore Artigianale"] = {
446972,
},
["Tonaca dell'Alchimista Artigianale"] = {
446973,
},
["Cappello da Chef Artigianale"] = {
446974,
},
["Borsetta del Miscelatore"] = {
446982,
},
["Borsa d'Accensione"] = {
446983,
455663,
},
["Borsa da Lavoro del Plasmapelli"] = {
446984,
455979,
},
["Messaggero Magicamente \"Infinito\""] = {
446985,
456873,
},
["Cassetta degli Attrezzi del Prodigio"] = {
446986,
},
["Borsone di Lunacupa"] = {
446987,
455664,
},
["Sacchetto di Semi da Giardiniere"] = {
446988,
456164,
},
["Sacca da Scavatore"] = {
446989,
},
["Borsellino da Orefice"] = {
446990,
},
["Imbottitura di Filodalba"] = {
446991,
457665,
},
["Imbottitura di Fildivespro"] = {
446992,
457677,
},
["Ornamento Magico di Tessistoffa"] = {
457624,
457625,
457626,
},
["Ornamento Magico del Tramonto"] = {
457621,
457622,
457623,
},
["Ornamento Magico del Chiarore dell'Alba"] = {
457618,
457619,
457620,
},
["Benda di Tessistoffa"] = {
462166,
},
["Piantina Coltivanotte"] = {
447009,
},
["Bulbomorbo"] = {
447012,
},
["Chester"] = {
447016,
},
["Set: Costume da Spiaggia Tropicale Nero"] = {
447027,
},
["Set: Tropicale Blu"] = {
447028,
},
["Set: Tropicale Rosa"] = {
447029,
},
["Set: Costume da Spiaggia Tropicale Solare"] = {
447030,
},
["Ape di Cenere Infuocata"] = {
447057,
},
["NOT USED ANYMORE"] = {
447092,
},
["[PH] Firebee Mount (Grey Skin, Silver Saddle)"] = {
447149,
},
["Ape Volteggiante dell'Idromelificio"] = {
447151,
},
["[PH] Firebee Mount (White Skin, White Saddle)"] = {
447156,
},
["Ape di Cenere Furente"] = {
447160,
},
["[PH] Firefly2 Mount (Yellow)"] = {
447161,
},
["Luminacaro Anziano"] = {
447173,
},
["Luminacaro Ciano"] = {
447176,
},
["[PH] Firefly2 Mount (Purple)"] = {
447181,
},
["Acaro Sciamante d'Acquamarina"] = {
447185,
},
["Acaro Sciamante Nidificante"] = {
447189,
},
["Acaro Sciamante Adombrato"] = {
447190,
},
["Acaro Sciamante Predacieli"] = {
447195,
},
["Alunira"] = {
447213,
},
["[PH] Gryphon_Air_Mount (White Skin, Gold Saddle)"] = {
447214,
},
["Pozione Esplosiva della Rapidità"] = {
453040,
},
["Pozione Esplosiva del Recupero"] = {
453162,
},
["Pozione Esplosiva della Potenza"] = {
453205,
},
["Dispositivo di Reindirizzamento Colpa"] = {
454450,
},
["Quadro Elettrico Complicato"] = {
454455,
},
["Borsello di Granate Tascabili"] = {
453503,
},
["Segnalatore di Redistribuzione Energetica"] = {
455147,
},
["Pulsante Rosso Irresistibile"] = {
453949,
},
["Pilone di Pausa"] = {
452993,
},
["Riparabot degli Algari 11O"] = {
453942,
},
["Capsula di Salvataggio Difettosa"] = {
452311,
},
["Fotocamera Senza Pellicola"] = {
455023,
},
["Pungolatore 2-30"] = {
448186,
},
["Sfregiacieli Malvagio"] = {
447405,
449325,
},
["Tagliaonde Perlescente dei Goblin"] = {
447413,
},
["[DNT] Kill Credit - Pheromones"] = {
447430,
},
["[DNT] Kill Credit - Broken Flask"] = {
447432,
},
["Scia di Boccioli di Ciliegio"] = {
447446,
},
["[PH] MoleMount (Pink Skin, Blue Saddle, Teeth Rodent, Nose Large Pointed)"] = {
447466,
},
["Set: Costume da Bagno Tropicale Nero"] = {
447468,
},
["Sintonizzato colnle Profondità"] = {
447479,
},
["Sintonizzato con le Profondità"] = {
447904,
448241,
448242,
},
["Sincronizzazione Gemma Ingranaggio"] = {
447558,
},
["Sincronizzazione Gemma Meta"] = {
447559,
},
["Sincronizzazione Gemma Modifica"] = {
447560,
},
["Baluardo dello Yak Nero"] = {
447592,
447594,
},
["Polvere d'Uovo Fine"] = {
447869,
},
["Tutto su un Bastoncino"] = {
447870,
},
["Sorsata di Proteine"] = {
447871,
456576,
},
["Uova Strapazzate Spugnose"] = {
447872,
},
["Biscotti Piccoli Amici"] = {
447874,
},
["Speciale di Azj-Kahet"] = {
447875,
456578,
},
["Delizia di Pesce Ghoul"] = {
447876,
},
["Sporta del Cercapelle"] = {
447888,
456864,
},
["Secco"] = {
447900,
},
["Ser Losky Mrrgglton Junior"] = {
447902,
},
["Rocciariete d'Argilla"] = {
447933,
},
["Montone Litico d'Arenaria"] = {
447934,
},
["[PH] CaveBorerWormMount (Blue Skin, Purple Saddle)"] = {
447938,
},
["[PH] CaveBorerWormMount (Forest Skin, Blue Saddle)"] = {
447956,
},
["Strisciafauci Feroce"] = {
447957,
},
["[PH] CaveBorerWormMount (Nocturne Skin, Red Saddle)"] = {
447958,
},
["Esperienza Personaggio"] = {
448095,
1261502,
},
["Set: Costume da Bagno Tropicale Crepuscolare"] = {
448120,
},
["Set: Costume da Bagno Tropicale Rosa"] = {
448121,
},
["Set: Costume da Bagno Tropicale Solare"] = {
448123,
},
["Generazione Tunnel Spaziotemporale"] = {
448126,
1247149,
},
["Unità di Difesa della Macchina 1-11"] = {
448188,
},
["[PH] Firebee Mount (Blue Variant)"] = {
448265,
},
["Arsenale: Armamenti di Vilfuoco Ardente"] = {
448277,
},
["Sistemazione Appunti"] = {
448280,
448282,
},
["Marrlok"] = {
448355,
},
["Borsa di Semi Tempestosi"] = {
448389,
},
["Esperienza del Compagno"] = {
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
["Strisciafondo della Vedova"] = {
448680,
},
["[PH] SpiderUndergroundMount (Green)"] = {
448682,
},
["Strisciafondo del Retaggio"] = {
448685,
},
["Strisciafondo della Corte Reale"] = {
448689,
},
["Pulizia dello Sporco"] = {
448727,
},
["Set: Tuta da Sommozzatore Blu"] = {
448781,
},
["Set: Tuta da Sommozzatore di Profondità"] = {
448782,
},
["Set: Tuta da Sommozzatore Verde"] = {
448784,
},
["Set: Tuta da Sommozzatore Ramata"] = {
448785,
},
["Cavalcatura Ittica Dio Antico Blu"] = {
448845,
},
["Guardiano tra le Onde"] = {
448849,
},
["Kah, Leggenda delle Profondità"] = {
448850,
},
["Behemoth Corrotto di Sottoluce"] = {
448851,
},
["Poltiglia Salina Atomizzata"] = {
448856,
},
["Ombra del Dubbio"] = {
448934,
},
["Cappello Fidato"] = {
448938,
},
["Ombra Incatenata"] = {
448939,
},
["Prole di Beledar"] = {
448941,
},
["Lince Imperiale Vermiglia"] = {
448978,
},
["Lince Imperiale Impavida"] = {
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
["Raccolta Magia"] = {
448991,
},
["Riparazioni Urgenti"] = {
449036,
},
["Trishi"] = {
449046,
},
["Arsenale: Lame Marine Quel'Serrar"] = {
449103,
},
["Arsenale: Lame Infuocate Quel'Serrar"] = {
449104,
},
["Fiera da Guerra dei Kor'kron"] = {
449126,
},
["Fiera da Guerra dei Roccianera"] = {
449132,
},
["Lupo da Guerra Sentinella"] = {
449140,
},
["Difensore del Sacrario di Goldrinn"] = {
449141,
},
["Lupo da Guerra dei Kaldorei"] = {
449142,
},
["Interpretazione"] = {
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
["Grazia della Macchina"] = {
449163,
},
["Impostazione Livello Chiave del Potere: 2"] = {
449168,
1289311,
},
["Impostazione Livello Chiave del Potere: 6"] = {
449171,
},
["Muorlic l'Apprensivo"] = {
449173,
},
["Impostazione Livello Chiave del Potere: 4"] = {
449174,
},
["Impostazione Livello Chiave del Potere: 5"] = {
449175,
},
["Impostazione Livello Chiave del Potere: 7"] = {
449176,
},
["Impostazione Livello Chiave del Potere: 8"] = {
449177,
},
["Forgia Interiore"] = {
449178,
},
["Impostazione Livello Chiave del Potere: 9"] = {
449179,
},
["Impostazione Livello Chiave del Potere: 3"] = {
449180,
},
["Tromba della Recluta"] = {
449257,
},
["Rufus la Vecchia Talpa"] = {
449258,
},
["[PH] MoleMount (Gray Skin, Purple Saddle, Teeth Tusks, Nose Base)"] = {
449260,
},
["Miccia"] = {
449264,
},
["[PH] MoleMountBasic (Yellow Skin, Blue Saddle, Teeth Rodent, Nose Large Pointed)"] = {
449265,
},
["Grugnofango Cremisi"] = {
449269,
},
["[PH] MoleMountBasic (Blue Skin, Purple Saddle, Teeth Tusks, Nose Base)"] = {
449271,
},
["Edvige"] = {
449280,
},
["[PH] MoleMountBasic (Green Skin, Black Saddle, Teeth Tusks, Nose Star)"] = {
449283,
},
["Sigillo di Nordania Logoro"] = {
449284,
},
["Piccolo Manny"] = {
449286,
},
["Editto della Celerità"] = {
449297,
},
["Editto della Tempra"] = {
449340,
},
["Editto dell'Alacrità"] = {
449341,
},
["Editto della Rigenerazione"] = {
449342,
},
["Editto della Rabbia"] = {
449343,
},
["Piazzamento Pettorale Corazzato e Accendifiamma"] = {
449354,
},
["Scavaterra Pellerosa"] = {
449369,
},
["Corno da Guerra della Recluta"] = {
449406,
},
["Talismano della Bestia del Sottosuolo"] = {
449410,
},
["Montone Litico d'Ardesia"] = {
449415,
},
["Montone Litico Pelle d'Ebano"] = {
449416,
},
["Montone Litico di Scisto"] = {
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
["Vilpipistrello del Gladiatore Forgiato"] = {
449466,
},
["Sniff"] = {
449475,
},
["Guacamole"] = {
449477,
},
["Aggregato del Fungariano Mistico"] = {
449504,
},
["Aculeo Cocente di Cenerandia"] = {
449511,
},
["Pungibraci di Cenermiele"] = {
449513,
},
["Gancio Insanguinato del Cacciatore delle Profondità"] = {
449541,
},
["Cucciolo di Palmo Muschiato"] = {
449550,
},
["Dardo Avvelenato dei Nerubiani"] = {
449563,
},
["Set: Rastrelliera dei Mantelli del Pretendente Insepolto"] = {
449577,
},
["Set: Rastrelliera dei Mantelli del Gladiatore Insepolto"] = {
449588,
},
["Unione Ricordi"] = {
449621,
449623,
449628,
},
["Cucciolo di Serpe dell'Imperatore Astrale"] = {
449626,
},
["Ricordi Infusi"] = {
449639,
},
["Evocazione: Cassetta degli Attrezzi"] = {
449718,
},
["Gusciocorno Occhio di Rubino"] = {
449807,
},
["Dorsoguerra di Rak-Ush"] = {
449808,
},
["Trasporto Beni degli Arathi"] = {
449867,
},
["Istruzioni Criptiche"] = {
449946,
},
["Sincronizzazione Gemma Prismatica"] = {
450099,
},
["Spada Maledetta Carica"] = {
450235,
},
["Ascia Runica Carica"] = {
450236,
},
["Sfondafacce Carico"] = {
450237,
},
["Spadone Carico"] = {
450238,
},
["Alabarda Carica"] = {
450239,
},
["Frantumatore Carico"] = {
450240,
},
["Invocatore Carico"] = {
450241,
},
["Ascia Tagliente Caricata"] = {
450242,
},
["Passi Santificati"] = {
450245,
455211,
},
["Baluardo di Beledar"] = {
450246,
},
["Stiletto Aspirante"] = {
450250,
453573,
},
["Falcetto Artigianale"] = {
450275,
},
["Piccone Artigianale"] = {
450276,
},
["Coltello da Scuoiatore Artigianale"] = {
450277,
},
["Set di Aghi Artigianali"] = {
450278,
},
["Coltello da Conciatore Artigianale"] = {
450279,
},
["Attrezzi da Conciatore Artigianali"] = {
450280,
},
["Martello per Riparazioni Nucleoforgiato"] = {
455531,
},
["Chiave Universale Nucleoforgiata"] = {
450292,
455532,
},
["Vermevile Sussurrante"] = {
450402,
},
["Arsenale: Clava del Bocciolo Infernale"] = {
450472,
},
["Arsenale: Martello del Bocciolo Infernale"] = {
450474,
},
["Arsenale: Coltello del Bocciolo Infernale"] = {
450475,
},
["Arsenale: Bacchetta del Bocciolo Infernale"] = {
450476,
},
["Arsenale: Arma ad Asta del Bocciolo Infernale"] = {
450477,
},
["Arsenale: Scudo del Bocciolo Infernale"] = {
450478,
},
["Arsenale: Bastone del Bocciolo Infernale"] = {
450479,
},
["Arsenale: Arco del Bocciolo Infernale"] = {
450481,
},
["Arsenale: Lame da Guerra del Bocciolo Infernale"] = {
450482,
},
["Arsenale: Spada del Bocciolo Infernale"] = {
450484,
},
["Arsenale: Granspada del Bocciolo Infernale"] = {
450485,
},
["Arsenale: Ascia del Bocciolo Infernale"] = {
450486,
},
["Arsenale: Ramo del Bocciolo Infernale"] = {
450487,
},
["Biscotto del Survivalista"] = {
450770,
},
["Acqua Purificata del Survivalista"] = {
450774,
},
["Pozione di Cura del Survivalista"] = {
450794,
},
["Pozione di Mana del Survivalista"] = {
450802,
},
["Combinazione Schegge"] = {
450842,
},
["Aspirazione Veltempesta"] = {
450843,
},
["Anello con Sigillo della Prioria"] = {
450877,
},
["Stretta d'Alga"] = {
450906,
},
["Tornado di Sabbia"] = {
450907,
},
["Riserva di Pessimus"] = {
450959,
},
["Candela Sputascintille"] = {
450974,
},
["Fillio Marrone"] = {
451193,
},
["Holy Fire Flashbang - 1 [DNT]"] = {
451269,
},
["Sferzacieli Sureki"] = {
451486,
},
["Sferzacieli Riaddestrato"] = {
451487,
},
["[PH] NerubianWarbeastMount (Orange)"] = {
451488,
},
["Siesbarg"] = {
451489,
},
["Sferzacieli Asceso"] = {
451491,
},
["Camuffamento da Mascotte"] = {
451708,
},
["Distintivo di Volo del Cavalcatempesta"] = {
451742,
451750,
},
["Applicazione Potenziamento d'Armatura Tempestoso"] = {
451821,
451824,
451825,
},
["Applicazione Potenziamento d'Armatura del Difensore"] = {
451826,
451827,
451828,
},
["Applicazione Potenziamento d'Armatura a Doppio Strato"] = {
451829,
451830,
451831,
},
["Chiave dello Scrigno Ripristinata"] = {
451838,
1254739,
1269905,
1269906,
},
["Guida del Crostaceo"] = {
451876,
},
["Cronache di Pesca - Apprendimento - Annotazione"] = {
451969,
},
["Spina Robusta di Kreeg"] = {
451981,
},
["Devastatore d'Allenamento"] = {
451985,
},
["Nastro"] = {
452010,
},
["Indicatore Viaggi nel Tempo di Classic"] = {
454925,
},
["Ricordo di Se Stessi"] = {
452114,
},
["Lapide Nerubiana"] = {
452143,
},
["Latte di Mieldifuoco Infuso"] = {
452172,
},
["Borsa di Funghi Arrabbiati"] = {
452191,
},
["Tuony"] = {
452223,
},
["Ascia del Difensore della Tempesta"] = {
452381,
},
["Combinazione Schegge di Carburante"] = {
452385,
},
["Appunti di Studio"] = {
452422,
},
["Bocciolo di Rubino"] = {
452480,
},
["Giglio Azzurro"] = {
452481,
},
["Bocciolo Verdastro"] = {
452482,
},
["Iris d'Ossidiana"] = {
452483,
},
["Margherita Toccata dal Tempo"] = {
452484,
},
["Dispetto Magico"] = {
452533,
1236603,
},
["Rocchetto di Filo Eterno"] = {
457985,
},
["Ippogrifo Piumaribelle"] = {
452643,
},
["Orso da Caccia Amani"] = {
452645,
},
["Evocazione: Proiettore di Possibilità Professionale Portatile"] = {
452647,
},
["Nebby"] = {
452706,
},
["Zannetta"] = {
452711,
},
["Supporto del Calcaferro"] = {
452735,
},
["Iniettore di Salute Centracuori"] = {
452767,
452871,
},
["[PH] NerubianBeetleLargeMount (Blue)"] = {
452768,
},
["[PH] NerubianBeetleLargeMount (Green)"] = {
452777,
},
["Goliathus d'Avorio"] = {
452779,
},
["[PH] NerubianBeetleLargeMount (Purple)"] = {
452780,
},
["Eco di Spezzapaura"] = {
452867,
452872,
},
["Fotocamera S.E.L.F.I.E. Velocizzata"] = {
452869,
},
["Trivella da Consegna dei Terrigeni"] = {
452870,
452929,
},
["Pietra della Salute Demoniaca"] = {
452930,
},
["Supporto del Meccapasso"] = {
452992,
},
["Tartaruga delle Fogne di Dalaran"] = {
453076,
},
["Sintonia di Beledar"] = {
453156,
},
["Torcia dello Speleologo"] = {
453163,
},
["Scettro del Lato Positivo"] = {
453193,
},
["Encomio della Fratellanza del Torio"] = {
453215,
},
["Encomio della Tribù Zandalari"] = {
453217,
},
["Encomio dei Profanatori"] = {
453218,
},
["Encomio della Lega di Arathor"] = {
453219,
},
["Encomio dell'Alba d'Argento"] = {
453220,
},
["Encomio del Rifugio dei Mordilegno"] = {
453221,
},
["Encomio degli Addestratori delle Fiere Glaciali"] = {
453223,
},
["Encomio degli Istruttori di Devasauri"] = {
453225,
},
["Encomio del Clan Lupi Bianchi"] = {
453226,
},
["Encomio della Guardia dei Piccatonante"] = {
453227,
},
["Encomio dei Seguaci di Idraxis"] = {
453228,
},
["Encomio dei Predoni Cantaguerra"] = {
453229,
},
["Encomio delle Sentinelle Alargentea"] = {
453230,
},
["Encomio della Stirpe di Nozdormu"] = {
453231,
},
["Tartaruga da Battaglia d'Ebano Selvaggia"] = {
453255,
},
["Piccolo Fiammeo"] = {
453266,
},
["Azzeramento Tempi di Recupero di Alchimia"] = {
453274,
},
["Pezzo di Zaffiro Massiccio"] = {
453304,
},
["Prisma Pentadorato del Professore"] = {
453313,
},
["Funghi di Zucchero"] = {
453324,
},
["Ologramma di Ranuncolo"] = {
453419,
},
["Bagno di Lava"] = {
453435,
},
["Fusibili di Sicurezza Ricalibrati"] = {
453488,
},
["Benedizione di Beledar"] = {
466607,
},
["Candela per Mascotte"] = {
453621,
},
["Monaco Mastro Birraio, Set di Classe 11.0, 2 Pezzi"] = {
453623,
},
["Monaco Mastro Birraio, Set di Classe 11.0, 4 Pezzi"] = {
453624,
},
["Monaco Impeto, Set di Classe 11.0, 4 Pezzi"] = {
453625,
},
["Monaco Impeto, Set di Classe 11.0, 2 Pezzi"] = {
453626,
},
["Monaco Misticismo, Set di Classe 11.0, 4 Pezzi"] = {
453627,
},
["Monaco Misticismo, Set di Classe 11.0, 2 Pezzi"] = {
453628,
},
["Cavaliere della Morte Sangue, Set di Classe 11.0, 2 Pezzi"] = {
453629,
},
["Cavaliere della Morte Sangue, Set di Classe 11.0, 4 Pezzi"] = {
453630,
},
["Cavaliere della Morte Gelo, Set di Classe 11.0, 4 Pezzi"] = {
453631,
},
["Cavaliere della Morte Empietà, Set di Classe 11.0, 4 Pezzi"] = {
453632,
},
["Cavaliere della Morte Empietà, Set di Classe 11.0, 2 Pezzi"] = {
453633,
},
["Cavaliere della Morte Gelo, Set di Classe 11.0, 2 Pezzi"] = {
453634,
},
["Guerriero Armi, Set di Classe 11.0, 2 Pezzi"] = {
453636,
},
["Guerriero Armi, Set di Classe 11.0, 4 Pezzi"] = {
453637,
},
["Guerriero Furia, Set di Classe 11.0, 4 Pezzi"] = {
453638,
},
["Guerriero Furia, Set di Classe 11.0, 2 Pezzi"] = {
453639,
},
["Guerriero Protezione, Set di Classe 11.0, 2 Pezzi"] = {
453640,
},
["Guerriero Protezione, Set di Classe 11.0, 4 Pezzi"] = {
453641,
},
["Stregone Afflizione, Set di Classe 11.0, 4 Pezzi"] = {
453642,
},
["Stregone Afflizione, Set di Classe 11.0, 2 Pezzi"] = {
453643,
},
["Stregone Demonologia, Set di Classe 11.0, 2 Pezzi"] = {
453644,
},
["Stregone Demonologia, Set di Classe 11.0, 4 Pezzi"] = {
453645,
},
["Stregone Distruzione, Set di Classe 11.0, 4 Pezzi"] = {
453646,
},
["Stregone Distruzione, Set di Classe 11.0, 2 Pezzi"] = {
453647,
},
["Cacciatore Precisione di Tiro, Set di Classe 11.0, 2 Pezzi"] = {
453648,
},
["Cacciatore Precisione di Tiro, Set di Classe 11.0, 4 Pezzi"] = {
453650,
},
["Cacciatore Affinità Animale, Set di Classe 11.0, 4 Pezzi"] = {
453651,
},
["Cacciatore Sopravvivenza, Set di Classe 11.0, 2 Pezzi"] = {
453652,
},
["Cacciatore Sopravvivenza, Set di Classe 11.0, 4 Pezzi"] = {
453653,
},
["Cacciatore Affinità Animale, Set di Classe 11.0, 2 Pezzi"] = {
453654,
},
["Paladino Castigo, Set di Classe 11.0, 2 Pezzi"] = {
453655,
},
["Paladino Castigo, Set di Classe 11.0, 4 Pezzi"] = {
453656,
},
["Paladino Protezione, Set di Classe 11.0, 2 Pezzi"] = {
453657,
},
["Paladino Sacro, Set di Classe 11.0, 2 Pezzi"] = {
453658,
},
["Paladino Sacro, Set di Classe 11.0, 4 Pezzi"] = {
453659,
},
["Paladino Protezione, Set di Classe 11.0, 4 Pezzi"] = {
453662,
},
["Druido Guardiano Ferino, Set di Classe 11.0, 4 Pezzi"] = {
453664,
},
["Druido Guardiano Ferino, Set di Classe 11.0, 2 Pezzi"] = {
453665,
},
["Druido Equilibrio, Set di Classe 11.0, 2 Pezzi"] = {
453666,
},
["Druido Equilibrio, Set di Classe 11.0, 4 Pezzi"] = {
453667,
},
["Druido Rigenerazione, Set di Classe 11.0, 4 Pezzi"] = {
453668,
},
["Druido Rigenerazione, Set di Classe 11.0, 2 Pezzi"] = {
453669,
},
["Druido Aggressore Ferino, Set di Classe 11.0, 2 Pezzi"] = {
453670,
},
["Evocatore Fortificazione, Set di Classe 11.0, 4 Pezzi"] = {
453671,
},
["Evocatore Fortificazione, Set di Classe 11.0, 2 Pezzi"] = {
453672,
},
["Evocatore Conservazione, Set di Classe 11.0, 2 Pezzi"] = {
453673,
},
["Evocatore Conservazione, Set di Classe 11.0, 4 Pezzi"] = {
453674,
},
["Evocatore Devastazione, Set di Classe 11.0, 4 Pezzi"] = {
453675,
},
["Evocatore Devastazione, Set di Classe 11.0, 2 Pezzi"] = {
453676,
},
["Sacerdote Sacro, Set di Classe 11.0, 2 Pezzi"] = {
453677,
},
["Sacerdote Sacro, Set di Classe 11.0, 4 Pezzi"] = {
453678,
},
["Sacerdote Disciplina, Set di Classe 11.0, 4 Pezzi"] = {
453679,
},
["Sacerdote Disciplina, Set di Classe 11.0, 2 Pezzi"] = {
453680,
},
["Sacerdote Ombra, Set di Classe 11.0, 2 Pezzi"] = {
453681,
},
["Sacerdote Ombra, Set di Classe 11.0, 4 Pezzi"] = {
453682,
},
["Sciamano Elementale, Set di Classe 11.0, 2 Pezzi"] = {
453684,
},
["Sciamano Elementale, Set di Classe 11.0, 4 Pezzi"] = {
453685,
},
["Sciamano Rigenerazione, Set di Classe 11.0, 2 Pezzi"] = {
453705,
},
["Sciamano Rigenerazione, Set di Classe 11.0, 4 Pezzi"] = {
453706,
},
["Cacciatore di Demoni Vendetta, Set di Classe 11.0, 2 Pezzi"] = {
453707,
},
["Sciamano Potenziamento, Set di Classe 11.0, 4 Pezzi"] = {
453708,
},
["Cacciatore di Demoni Vendetta, Set di Classe 11.0, 4 Pezzi"] = {
453710,
},
["Ladro Assassinio, Set di Classe 11.0, 2 Pezzi"] = {
453713,
},
["Ladro Assassinio, Set di Classe 11.0, 4 Pezzi"] = {
453714,
},
["Ladro Fuorilegge, Set di Classe 11.0, 2 Pezzi"] = {
453715,
},
["Ladro Scaltrezza, Set di Classe 11.0, 2 Pezzi"] = {
453716,
},
["Ladro Scaltrezza, Set di Classe 11.0, 4 Pezzi"] = {
453717,
},
["Ladro Fuorilegge, Set di Classe 11.0, 4 Pezzi"] = {
453718,
},
["Mago Gelo, Set di Classe 11.0, 2 Pezzi"] = {
453719,
},
["Mago Gelo, Set di Classe 11.0, 4 Pezzi"] = {
453720,
},
["Mago Fuoco, Set di Classe 11.0, 4 Pezzi"] = {
453721,
},
["Mago Fuoco, Set di Classe 11.0, 2 Pezzi"] = {
453722,
},
["Mago Arcano, Set di Classe 11.0, 2 Pezzi"] = {
453723,
},
["Mago Arcano, Set di Classe 11.0, 4 Pezzi"] = {
453724,
},
["Accensione Inestinguibile"] = {
453734,
},
["Cane Fedele"] = {
453741,
},
["Kit Rapido per Candele di Micciaspiccia"] = {
453759,
},
["Componente Caotica Nascosta"] = {
453813,
},
["Mr. Gelatina"] = {
453913,
},
["Scrigno di Sfarzosità del Sovrano"] = {
453922,
},
["Ramio"] = {
453923,
},
["Completo del Re Scheletro"] = {
453930,
},
["Completo del Signore Dorato"] = {
453961,
},
["Completo dell'Aristocratico Rosso Sangue"] = {
453966,
},
["Trattamento con Pozione"] = {
453985,
},
["Rinfresco Abbondante"] = {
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
["Condotto dell'Idraulico Terrigeno"] = {
454291,
},
["Fischietto del Grande Felino"] = {
454320,
},
["Talismano della Fiamma"] = {
454349,
},
["Azzeramento Tempi di Recupero di Ingegneria"] = {
454387,
},
["Piccone Maledetto"] = {
454396,
461368,
},
["Borsa Recisa"] = {
455548,
},
["Demon Hunter Havoc 11.0 Class Set 2pc"] = {
454616,
},
["Demon Hunter Havoc 11.0 Class Set 4pc"] = {
454626,
},
["Sofficiotto Astrale"] = {
454682,
},
["Sacchetto d'Oro Risonante"] = {
454738,
1282128,
},
["Impulso Mentale"] = {
454798,
},
["Sostegno della Fiamma Lampeggiante"] = {
454799,
},
["Sacca da Ingegnere"] = {
454801,
},
["Borsa di Alchimia"] = {
454802,
},
["Borsa di Oreficeria"] = {
454803,
},
["Sacca da minatore"] = {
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
["[DNT] Kill Credit 02"] = {
454892,
},
["[DNT] Kill Credit 01"] = {
454893,
},
["[DNT] Kill Credit 03"] = {
454894,
},
["Filatoio del Vandalo della Tela"] = {
454947,
},
["Piccone del Concorrente Algari"] = {
454997,
},
["Pugnale del Concorrente Algari"] = {
454998,
},
["Scettro del Concorrente Algari"] = {
454999,
},
["Scudo del Concorrente Algari"] = {
455000,
},
["Ascia del Concorrente Algari"] = {
455001,
},
["Spiedo del Concorrente Algari"] = {
455002,
},
["Granspada del Concorrente Algari"] = {
455003,
},
["Spada del Concorrente Algari"] = {
455004,
},
["Archibugio del Concorrente Algari"] = {
455005,
},
["Lampada del Concorrente Algari"] = {
455006,
},
["Pilastro del Concorrente Algari"] = {
455007,
},
["Bastone del Concorrente Algari"] = {
455008,
},
["Risucchio Mentale"] = {
455184,
},
["Agglomerazione"] = {
455256,
},
["Dono della Pura Fiamma"] = {
455272,
},
["Costrutto Antico"] = {
455291,
},
["Simbiosi"] = {
455392,
463232,
463610,
},
["Candela Consumata dello Speleologo"] = {
455419,
},
["Muscolo Attentamente Eviscerato"] = {
455424,
},
["Esca per Kobyss Illusoria"] = {
455426,
},
["Fregio Lucente di Arathor"] = {
455432,
},
["Confidente di Candela"] = {
455435,
},
["Nucleo di Armatura del Potere Instabile"] = {
455436,
},
["Marchio di Luce del Prosciugamento"] = {
455446,
},
["Passo di Miccia Spiccio di Micciaspiccia"] = {
455451,
},
["Emblema del Tessiombre Kaheti"] = {
455452,
455467,
},
["Candela Feroce Puzzolente"] = {
455472,
},
["Zanna Staccabile"] = {
455484,
},
["Collezione di Libri degli Arathi"] = {
455494,
},
["Incensiere di Luce Dorata"] = {
455500,
},
["Fungo Lucelucente"] = {
455632,
},
["Essenza Adombrata"] = {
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
["Manto della Luce"] = {
455818,
},
["Interdizione del Mietitore"] = {
455819,
},
["Tessilenza degli Algari"] = {
455829,
},
["Invocatempeste Voltaico"] = {
455887,
},
["Carta di Lunacupa Incrostata"] = {
456068,
},
["Traslazione Polimorfica: Nerubiano"] = {
456122,
},
["Cercafilo Algari"] = {
456126,
},
["Pescafilo Algari"] = {
456127,
},
["Esca Esperta"] = {
456156,
1303623,
},
["Esca di Sangue"] = {
456157,
458864,
},
["Maledizione del Pesce Ghoul"] = {
456216,
},
["Lancio Pesce Ghoul"] = {
456408,
},
["Fiala Vile di Bile dei Kaheti"] = {
456431,
},
["Uovo Acido"] = {
456501,
},
["Uovo Corrotto"] = {
456502,
},
["Uovo Garrulo"] = {
456503,
},
["Uovo Vile"] = {
456504,
},
["Delizia del Pileo"] = {
456572,
},
["Esca Perspicace"] = {
456586,
1303624,
},
["Esca Reale"] = {
456587,
},
["Tesoro dell'Ombropesce"] = {
456592,
},
["Sussurri delle Profondità"] = {
458863,
},
["Benedizione di Branchiadoro"] = {
456596,
},
["Visione Eterea"] = {
456739,
},
["Vessillo della Leggenda Forgiata"] = {
456798,
},
["Bandiera della Vittoria Forgiata"] = {
457156,
},
["Bocconcini Agrumati Abbondanti"] = {
457401,
},
["Filetto Glassato allo Zenzero Abbondante"] = {
457402,
},
["Lupo di Mare Abbondante"] = {
457403,
},
["Polpetta di Pinnafonda Abbondante"] = {
457404,
},
["Zuppa Dolce e Piccante Abbondante"] = {
457405,
},
["Pesce e Patatine Abbondanti"] = {
457406,
},
["Frutti di Mare in Crosta di Sale Abbondanti"] = {
457407,
},
["Filetti Marinati Abbondanti"] = {
457408,
},
["Arrosto al Miele Sfrigolante Abbondante"] = {
457409,
},
["Peperoncini di Caverna Ripieni Abbondanti"] = {
457410,
},
["Delizia del Pescatore Abbondante"] = {
457411,
},
["Costine Appiccichine Abbondanti"] = {
457412,
},
["Carne e Patate Abbondanti"] = {
457413,
},
["Polpette Agrodolci Abbondanti"] = {
457414,
},
["Carne Secca Tenera del Crepuscolo Abbondante"] = {
457415,
},
["Pesce Fritto e Patatine Abbondanti"] = {
457416,
},
["Risotto al Micofiore Abbondante"] = {
457417,
},
["Pranzo Tier 1 Abbondante"] = {
457418,
},
["Pranzo Tier 2 Abbondante"] = {
457419,
},
["Set: Vesti Radiose del Signore del Saccheggio"] = {
457435,
},
["Pranzo Tier 4.2 Abbondante"] = {
457482,
},
["Mastrobranco dei Colli Bradi"] = {
457485,
},
["Stufato di Tutto Abbondante"] = {
457487,
},
["Ali del Dolore Infranto"] = {
457489,
},
["Barattolo di Cetriolini"] = {
457509,
},
["Bastoncini di Pesce Ardenti Abbondanti"] = {
457528,
},
["Rivelazione Arcaica"] = {
457577,
},
["[DNT] Check Remove Extra Tunic"] = {
457632,
},
["Crocolisco Dorato del Signore del Saccheggio"] = {
457650,
},
["Crocolisco Radioso di Gambafusto"] = {
457654,
},
["Crocolisco di Mezzanotte del Signore del Saccheggio"] = {
457656,
},
["Crocolisco Logoro del Signore del Saccheggio"] = {
457659,
},
["Fregio dello Zelota Sureki"] = {
457683,
},
["Claudius"] = {
457689,
},
["[DNT] Debug Profession Stats"] = {
457732,
},
["Fiala della Traslazione Casalinga"] = {
457733,
},
["Sacca dello Sciame Divincolante"] = {
457737,
},
["Bomba di Fusione Elementale"] = {
457757,
},
["Rifornimenti di Battaglia da Campo"] = {
457800,
},
["Anello con Sigillo del Patto Avvelenato"] = {
457815,
457918,
},
["Guglia Cattura-Vento da Campo"] = {
457916,
},
["Stazione di Recupero da Campo"] = {
457926,
},
["Rocchetto di Filo Eterno Minore"] = {
457983,
},
["Rocchetto di Filo Eterno Inferiore"] = {
457984,
},
["Rocchetto di Filo Eterno Superiore"] = {
457986,
},
["Elisir di Granstrippo Semi-Deluxe"] = {
458049,
},
["Feromoni della Piazza della Seta"] = {
458132,
},
["Ferofuga"] = {
458140,
},
["Influenza del Visir"] = {
458146,
},
["Intruglio di Metamorfosi"] = {
458155,
},
["Facciata della Tessitrice"] = {
458164,
},
["Sfregatele del Dahn dei Veleni"] = {
458171,
},
["Consapevolezza del Generale"] = {
458174,
},
["Perizia del Generale"] = {
458175,
},
["Feromoni della Regina"] = {
458178,
},
["Mappa delle Voci: Spionaggio"] = {
458179,
},
["Guinzaglio di Ragnatela per Mascotte"] = {
458182,
},
["Mappa del Tesoro: Cassa delle Tessispie"] = {
458186,
},
["Mappa delle Voci: Taglie"] = {
458187,
},
["Mappa del Tesoro: Memoriale Dimenticato"] = {
458188,
},
["Mappa delle Voci: Disgregazione"] = {
458189,
},
["Mappa del Tesoro: Scavi dei Kaheti"] = {
458190,
},
["Meccanotuta Adamantina"] = {
458335,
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
["Pietra Catalizzatrice Nerubiana Luminosa"] = {
458517,
},
["Sacchetto di Reagenti delle Scorribande"] = {
458612,
},
["Sacchetto di Cristalli di Risonanza delle Scorribande"] = {
458613,
},
["Sacchetto d'Oro delle Scorribande"] = {
458614,
},
["Disturbatore Sonico"] = {
458645,
},
["Camuffamento della S.P.R. & Co."] = {
458737,
},
["Miscelatura di Granstrippo Deluxe"] = {
458811,
},
["Elisir di Granstrippo Interminabile"] = {
458812,
},
["Marchio della Gara"] = {
458859,
},
["Zaino a Reazione in Scatola"] = {
458865,
},
["Attrezzo di Grinfiaferro Potenziato"] = {
458929,
458930,
458931,
},
["Arma Affilata di Grinfiaferro"] = {
458932,
458933,
458934,
},
["Arma con Contrappeso di Grinfiaferro"] = {
458935,
458936,
458937,
},
["Set: Golem Mietitore Cencioso"] = {
458981,
},
["Set: Golem Mietitore Rappezzato"] = {
459021,
},
["Set: Golem Mietitore Sporco"] = {
459081,
},
["Set: Golem Mietitore Rovinato"] = {
459082,
},
["Aggiunta Modificatore Chiave del Potere: Concentrato"] = {
459174,
},
["Aggiunta Modificatore Chiave del Potere: Trafitto da Spine"] = {
459175,
},
["Aggiunta Modificatore Chiave del Potere: Avventato"] = {
459176,
},
["Aggiunta Modificatore Chiave del Potere: Sintonizzato"] = {
459177,
},
["Tessigemme Nerubiano"] = {
459187,
},
["Mano di Reshkigaal"] = {
459193,
},
["Rivestimento di Cera Rinforzato"] = {
459206,
},
["Ologemma Parzialmente Caricata"] = {
459211,
},
["Pergamena dell'Impeto"] = {
459222,
},
["Manto dell'Infiltrato"] = {
459531,
},
["Auto-Arpionatore degli Acqualorda"] = {
459577,
},
["Ceneri Dorate di Al'ar"] = {
459784,
},
["Aggiunta Pagina"] = {
459857,
},
["G-99 Rottadicollo"] = {
460013,
},
["Vessillo della Leggenda Svincolata"] = {
460082,
},
["Vessillo dello Stratega Svincolato"] = {
460083,
},
["Per l'Orda"] = {
1277849,
},
["Zanne di Mannoroth"] = {
460105,
},
["[DNT] Debt Marker Collected"] = {
460121,
},
["Accensione Ceride"] = {
460239,
},
["Looted Priceless Pumpkin (DNT)"] = {
460309,
},
["Esame del Prototipo"] = {
460969,
},
["Distorsione Temporale Potenziata"] = {
461202,
},
["Set: Divisa della Nemesi Eterna"] = {
461365,
},
["Set: Armatura del Giudizio Eterna"] = {
461366,
},
["Set: Armatura degli Zannacremisi Eterna"] = {
461367,
},
["Set: Tenuta Feroce dell'Ira Eterna"] = {
461369,
},
["Set: Tenuta Feroce dell'Accolito Venerabile Eterna"] = {
461370,
},
["Set: Armatura del Custode della Terra Eterna"] = {
461371,
},
["Set: Armatura del Predatore dei Draghi Eterna"] = {
461372,
},
["Set: Armatura delle Dieci Tempeste Eterne"] = {
461374,
},
["Set: Paramenti della Trascendenza Eterni"] = {
461375,
},
["Set: Vessillo di Ariafatua Eterno"] = {
461376,
},
["Set: Armatura di Grantempesta Eterna"] = {
461377,
},
["Set: Armatura dell'Inseguitore Fatuo Eterna"] = {
461378,
},
["Set: Armatura del Cavaliere Pallido Eterna"] = {
461379,
},
["Opuscolo Anti-Gallywix"] = {
461431,
},
["Oggetto Acquistato"] = {
461462,
},
["Preghiera di Nola"] = {
461481,
},
["Riduzione!"] = {
461800,
},
["Nutrimento di Granstrippo Deluxe"] = {
461823,
},
["Roccia Felice"] = {
462052,
},
["Candela Solare"] = {
462056,
},
["Candela Brucia-Insetti"] = {
462120,
},
["Mappa d'Esplorazione delle Isole dei Draghi"] = {
462136,
},
["Esca per Lampiridi"] = {
462145,
},
["Uso Pietra della Salute"] = {
462156,
},
["Aspetto Terribile"] = {
462158,
},
["Roccia Sporca"] = {
462169,
},
["Miglior Amico"] = {
462172,
},
["Specialità di Sushi Abbondante"] = {
462211,
},
["Banchetto del Giorno Divino Abbondante"] = {
462212,
},
["Banchetto della Mascherata di Mezzanotte Abbondante"] = {
462213,
},
["Cerchio di Cyrce"] = {
462342,
1215495,
},
["Magma Vivente"] = {
469762,
},
["Pozione della Comprensione dei Ratti"] = {
462407,
},
["Cassa di Rifornimenti dei Ratti di Sentina"] = {
462442,
},
["Citrino della Regina della Guerra Ruggente"] = {
462526,
},
["Citrino del Leviatano dei Fondali"] = {
462527,
},
["Citrino del Capobarca Leggendario"] = {
462528,
},
["Citrino Consacrato del Marinaio"] = {
462530,
},
["Citrino Bardico del Vecchio Lupo di Mare"] = {
462531,
},
["Citrino del Sarto della Tempesta"] = {
462532,
},
["Citrino Runico del Cantavento"] = {
462534,
},
["Citrino Runico del Varcabissi"] = {
462535,
},
["Citrino Runico dell'Araldo della Tempesta"] = {
462536,
},
["Citrino del Sovrintendente Sottomarino"] = {
462538,
},
["Citrino del Marinaio della Burrasca"] = {
462539,
},
["Citrino Crepitante degli Spaccatuono"] = {
462540,
},
["Occhiali Aracnofili"] = {
462576,
},
["[DNT] Generic Dummy: Show Quest Item in Quest Frame"] = {
462610,
471084,
},
["Richiamo di Miccetta"] = {
462683,
},
["Pietra e Roccia"] = {
462924,
},
["Prova della Luce Bruciante"] = {
462768,
},
["Aracnoplasmatura"] = {
462934,
},
["Nastro l'Innocente"] = {
462942,
},
["Grrloc Immane"] = {
463025,
},
["Parrlok"] = {
463079,
},
["Tempesta di Fiammafredda"] = {
463133,
},
["Gommy"] = {
463148,
},
["Fremibot 9000"] = {
463242,
},
["Gelibot 9000"] = {
463251,
},
["Vitalità Dubbia"] = {
463329,
},
["Filo Reciso della Maestra delle Spie"] = {
463493,
},
["Filo Reciso del Signore delle Cripte"] = {
463497,
},
["Filo Reciso dell'Esecutore"] = {
463498,
},
["Rianimatore Roccioso"] = {
1216891,
},
["Pietra del Ritorno del Filo Famigerato"] = {
463481,
},
["Tavolo da Lavoro dell'Antro della Tessitrice"] = {
463510,
},
["Mappa delle Voci"] = {
463513,
},
["Mucchio di Mappe delle Voci"] = {
463514,
},
["Mappa del Tesoro del Patto"] = {
463516,
},
["Mucchio di Mappe del Tesoro"] = {
463517,
},
["<DNT> Flag Tracking Quest"] = {
463559,
},
["[DNT] Flag"] = {
1269781,
1282290,
},
["Occhiali Stellati"] = {
463749,
},
["Rilascio Vapore"] = {
463949,
},
["[DNT][DNT] Rep with Meerah"] = {
464067,
464070,
464071,
},
["Reliquia delle Connessioni Cristalline"] = {
464106,
},
["Arsenale: Emblemi del Regno"] = {
464296,
},
["Orso dei Saluti Armoniosi"] = {
464443,
},
["Incenso Spirituale"] = {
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
["Rinforzo del Cerchio di Cyrce"] = {
464797,
},
["Brrrgl"] = {
464798,
},
["Pinn'el"] = {
464808,
},
["Gallybux Lucidato"] = {
464833,
},
["Gallybux Arrugginito"] = {
464834,
},
["Gallybux Dorato"] = {
464835,
},
["Gallybux Oliato"] = {
464836,
},
["Gallybux Insanguinato"] = {
464837,
},
["DNT Fishing Lure Dummy"] = {
464862,
},
["Allargatore Neurale"] = {
464886,
},
["Fotocamera da Documentatori"] = {
465005,
468060,
474056,
1221223,
},
["Patto di Xal'atath: Voracità"] = {
465051,
},
["Lancio Dispositivo di Riduzione"] = {
470320,
1221355,
},
["Brutosauro Dorato del Mercante"] = {
465235,
},
["Aspiratore d'Animum"] = {
465340,
1221228,
},
["Arsenale: Emblemi Dorati del Regno"] = {
465518,
},
["Titolo della Celebrazione di Bronzo: Escursionista dei Colli Bradi"] = {
465629,
},
["Titolo della Celebrazione di Bronzo: Sopravvissuto alle Terre Infette"] = {
465630,
},
["Anello Sfarzoso di Blizzard"] = {
465642,
},
["Palloncini dell'Anniversario"] = {
465643,
},
["Palloncino Azzurro"] = {
465644,
},
["Palloncino Blu"] = {
465645,
},
["Palloncino Dorato"] = {
465646,
},
["Dispositivo di Cattura"] = {
465697,
},
["Anello di Prova"] = {
465714,
},
["Costume da \"Yogg-Cagnon\""] = {
465854,
},
["Fiamma dell'Intrattenitore Arathi"] = {
465887,
},
["Ringhiatore Corazzato Cremisi"] = {
465999,
},
["Sgranocchiatore dei Micciascura"] = {
466000,
},
["Spaccaossa degli Acquanera"] = {
466001,
},
["Ringhiatore Corazzato Violetto"] = {
466002,
},
["Motorendo il Furioso"] = {
466011,
},
["Razzo Cilecca Tonante"] = {
466012,
},
["Razzo per Consegne Ocra"] = {
466013,
},
["Erogatore degli Spargifumo"] = {
466014,
},
["Speciale di Schiumacima"] = {
466016,
},
["Sperimentatore dell'Innovazione"] = {
466017,
},
["Demolitore dei Micciascura"] = {
466018,
},
["Segatutto Deluxe degli Acquanera v2"] = {
466019,
},
["S.C.A.R.T.O.M.A.N.T.E. Personalizzato dei Goblin"] = {
466020,
},
["Sbrindellatore Goblin Violetto"] = {
466021,
},
["Sprecatore della S.P.R. & Co."] = {
466022,
},
["Difensore del Patrimonio"] = {
466023,
},
["Bombardiera degli Acqualorda"] = {
466024,
},
["Manipolatore Marginale"] = {
466025,
},
["Macchina Volante Recuperata del Goblin Gazzilionario"] = {
466026,
},
["Occhio-Spia dei Micciascura"] = {
466027,
},
["Macchina Volante Verdognola"] = {
466028,
},
["Giramondo Goblin delle Scorribande"] = {
466133,
},
["Vilpipistrello del Gladiatore Stimato"] = {
466144,
},
["Anguilla Elettrica Malvagia"] = {
466145,
466146,
},
["Bludù"] = {
466179,
},
["Piccolo Rovyn"] = {
466575,
},
["Piccolo Kazzak"] = {
466576,
},
["Fischietto della Fossa di Vexie"] = {
466646,
},
["Fossabot Attrezzus"] = {
466652,
},
["Scartacampo 9001"] = {
466671,
},
["Castello di Carte"] = {
466680,
466681,
},
["Tuta da Artificiere Cromobustibile"] = {
466693,
466810,
},
["Carica dell'Eco"] = {
466700,
},
["Set: Copricapo di Mezzanotte del Predatore"] = {
466766,
},
["Set: Copricapo Azzurro del Predatore"] = {
466775,
},
["Set: Copricapo Color Seppia del Predatore"] = {
466776,
},
["Set: Copricapo Erboso del Predatore"] = {
466777,
},
["Set: Copricapo Torbido del Predatore"] = {
466778,
},
["Set: Copricapo Profondo del Predatore"] = {
466779,
},
["Set: Copricapo Mimetico del Predatore"] = {
466781,
},
["Set: Copricapo Color Mattone del Predatore"] = {
466782,
},
["Set: Copricapo Vivace del Predatore"] = {
466783,
},
["Set: Copricapo Sbiadito del Predatore"] = {
466784,
},
["Set: Copricapo Gelido del Predatore"] = {
466785,
},
["Set: Copricapo Rosa del Predatore"] = {
466786,
},
["Set: Copricapo Arancione del Predatore"] = {
466787,
},
["Set: Copricapo Roseo del Predatore"] = {
466789,
},
["Set: Copricapo Color Prugna del Predatore"] = {
466790,
},
["Set: Copricapo Cremisi del Predatore"] = {
466791,
},
["Set: Copricapo Viola del Predatore"] = {
466792,
},
["Set: Copricapo Acquatico del Predatore"] = {
466793,
},
["Set: Copricapo Nevoso del Predatore"] = {
466796,
},
["Set: Copricapo Solare del Predatore"] = {
466797,
},
["Grifone Forgiato dal Caos"] = {
466811,
},
["Ippogrifo Forgiato dal Caos"] = {
466812,
},
["Alatorva Forgiato dal Caos"] = {
466838,
},
["Viverna dei Venti Forgiata dal Caos"] = {
466845,
},
["Aggiunta Modificatore Chiave del Potere: Patto di Xal'atath: Ascendente"] = {
466873,
},
["Aggiunta Modificatore Chiave del Potere: Patto di Xal'atath: Vincolato dal Vuoto"] = {
466874,
},
["Aggiunta Modificatore Chiave del Potere: Patto di Xal'atath: Oblio"] = {
466875,
},
["Aggiunta Modificatore Chiave del Potere: Patto di Xal'atath: Voracità"] = {
466876,
},
["Aggiunta Modificatore Chiave del Potere: Inganno di Xal'atath"] = {
466877,
},
["Aggiunta Modificatore Chiave del Potere: Pericolo dello Sfidante"] = {
466879,
},
["Launch Quest [DNT] NOT USED"] = {
466996,
},
["R4D4R D3L T3S0R-0"] = {
468187,
},
["Equipaggiamento Razzo a Biocarburante"] = {
1214882,
},
["Titolo della Celebrazione di Bronzo: Entusiasta di Classic"] = {
467151,
},
["Titolo della Celebrazione di Bronzo: Entusiasta delle Terre Esterne"] = {
467152,
},
["Titolo della Celebrazione di Bronzo: Entusiasta di Nordania"] = {
467153,
},
["Titolo della Celebrazione di Bronzo: Entusiasta di Cataclysm"] = {
467154,
},
["Titolo della Celebrazione di Bronzo: Entusiasta di Pandaria"] = {
467155,
},
["Titolo della Celebrazione di Bronzo: Entusiasta di Draenor"] = {
467156,
},
["Titolo della Celebrazione di Bronzo: Entusiasta delle Isole Disperse"] = {
467157,
},
["Titolo della Celebrazione di Bronzo: Entusiasta di Zandalar"] = {
467158,
},
["Titolo della Celebrazione di Bronzo: Entusiasta di Kul Tiras"] = {
467159,
},
["Titolo della Celebrazione di Bronzo: Entusiasta delle Terretetre"] = {
467160,
},
["Titolo della Celebrazione di Bronzo: Entusiasta delle Isole dei Draghi"] = {
467161,
},
["Signor Polveri-Al-Fuoco"] = {
467250,
},
["Vittoria Esplosiva"] = {
467285,
},
["Zaino Razzo Sperimentale"] = {
469820,
},
["Uso dell'Invenzione!"] = {
467300,
},
["Tracciamento a Ritroso del Segnale"] = {
467406,
},
["Evocazione: Scorribot 7001"] = {
467470,
},
["Signor Fuoco-Alle-Polveri"] = {
467469,
467485,
},
["Raddoppiamento"] = {
467635,
},
["Set: Stoffa del Pretendente Cremisi"] = {
467668,
},
["Set: Cuoio del Pretendente Cremisi"] = {
467669,
},
["Set: Maglia del Pretendente Cremisi"] = {
467670,
},
["Set: Piastre del Pretendente Cremisi"] = {
467671,
},
["Set: Armatura da Cavaliere della Morte del Gladiatore Cremisi"] = {
467672,
},
["Set: Armatura da Cacciatore di Demoni del Gladiatore Cremisi"] = {
467673,
},
["Set: Armatura da Druido del Gladiatore Cremisi"] = {
467674,
},
["Set: Armatura da Evocatore del Gladiatore Cremisi"] = {
467675,
},
["Set: Armatura da Cacciatore del Gladiatore Cremisi"] = {
467676,
},
["Set: Armatura da Mago del Gladiatore Cremisi"] = {
467677,
},
["Set: Armatura da Monaco del Gladiatore Cremisi"] = {
467678,
},
["Set: Armatura da Paladino del Gladiatore Cremisi"] = {
467679,
},
["Set: Armatura da Sacerdote del Gladiatore Cremisi"] = {
467680,
},
["Set: Armatura da Ladro del Gladiatore Cremisi"] = {
467681,
},
["Set: Armatura da Sciamano del Gladiatore Cremisi"] = {
467682,
},
["Set: Armatura da Stregone del Gladiatore Cremisi"] = {
467683,
},
["Set: Armatura da Guerriero del Gladiatore Cremisi"] = {
467684,
},
["Set: Armatura da Cavaliere della Morte d'Élite del Gladiatore Cremisi"] = {
467685,
},
["Set: Armatura da Cacciatore di Demoni d'Élite del Gladiatore Cremisi"] = {
467686,
},
["Set: Armatura da Druido d'Élite del Gladiatore Cremisi"] = {
467687,
},
["Set: Armatura da Evocatore d'Élite del Gladiatore Cremisi"] = {
467688,
},
["Set: Armatura da Cacciatore d'Élite del Gladiatore Cremisi"] = {
467689,
},
["Set: Armatura da Mago d'Élite del Gladiatore Cremisi"] = {
467690,
},
["Set: Armatura da Monaco d'Élite del Gladiatore Cremisi"] = {
467691,
},
["Set: Armatura da Paladino d'Élite del Gladiatore Cremisi"] = {
467692,
},
["Set: Armatura da Sacerdote d'Élite del Gladiatore Cremisi"] = {
467693,
},
["Set: Armatura da Ladro d'Élite del Gladiatore Cremisi"] = {
467694,
},
["Set: Armatura da Sciamano d'Élite del Gladiatore Cremisi"] = {
467695,
},
["Set: Armatura da Stregone d'Élite del Gladiatore Cremisi"] = {
467696,
},
["Set: Armatura da Guerriero d'Élite del Gladiatore Cremisi"] = {
467697,
},
["Arsenale: Armi del Pretendente Cremisi"] = {
467698,
},
["Arsenale: Armi del Gladiatore Cremisi"] = {
467699,
},
["Arsenale: Armi d'Élite del Gladiatore Cremisi"] = {
467700,
},
["Lanterna del Vrykul Ribelle"] = {
467767,
},
["Paranocche Fuse di Capo"] = {
467774,
},
["Impostazione Mappa Chiave del Potere: Operazione: Paratoia"] = {
467808,
},
["Set: Stoffa del Pretendente d'Ossidiana"] = {
467943,
},
["Set: Cuoio del Pretendente d'Ossidiana"] = {
467944,
},
["Set: Maglia del Pretendente d'Ossidiana"] = {
467945,
},
["Set: Piastre del Pretendente d'Ossidiana"] = {
467946,
},
["Set: Armatura da Cavaliere della Morte del Gladiatore d'Ossidiana"] = {
467947,
},
["Set: Armatura da Cacciatore di Demoni del Gladiatore d'Ossidiana"] = {
467948,
},
["Set: Armatura da Druido del Gladiatore d'Ossidiana"] = {
467949,
},
["Set: Armatura da Evocatore del Gladiatore d'Ossidiana"] = {
467950,
},
["Set: Armatura da Cacciatore del Gladiatore d'Ossidiana"] = {
467951,
},
["Set: Armatura da Mago del Gladiatore d'Ossidiana"] = {
467952,
},
["Set: Armatura da Monaco del Gladiatore d'Ossidiana"] = {
467953,
},
["Set: Armatura da Paladino del Gladiatore d'Ossidiana"] = {
467954,
},
["Set: Armatura da Sacerdote del Gladiatore d'Ossidiana"] = {
467955,
},
["Set: Armatura da Ladro del Gladiatore d'Ossidiana"] = {
467956,
},
["Set: Armatura da Sciamano del Gladiatore d'Ossidiana"] = {
467957,
},
["Set: Armatura da Stregone del Gladiatore d'Ossidiana"] = {
467958,
},
["Set: Armatura da Guerriero del Gladiatore d'Ossidiana"] = {
467959,
},
["Set: Armatura da Cavaliere della Morte d'Élite del Gladiatore d'Ossidiana"] = {
467960,
},
["Set: Armatura da Cacciatore di Demoni d'Élite del Gladiatore d'Ossidiana"] = {
467961,
},
["Set: Armatura da Druido d'Élite del Gladiatore d'Ossidiana"] = {
467962,
},
["Set: Armatura da Evocatore d'Élite del Gladiatore d'Ossidiana"] = {
467963,
},
["Set: Armatura da Cacciatore d'Élite del Gladiatore d'Ossidiana"] = {
467964,
},
["Set: Armatura da Mago d'Élite del Gladiatore d'Ossidiana"] = {
467965,
},
["Set: Armatura da Monaco d'Élite del Gladiatore d'Ossidiana"] = {
467966,
},
["Set: Armatura da Paladino d'Élite del Gladiatore d'Ossidiana"] = {
467967,
},
["Set: Armatura da Sacerdote d'Élite del Gladiatore d'Ossidiana"] = {
467968,
},
["Set: Armatura da Ladro d'Élite del Gladiatore d'Ossidiana"] = {
467969,
},
["Set: Armatura da Sciamano d'Élite del Gladiatore d'Ossidiana"] = {
467970,
},
["Set: Armatura da Stregone d'Élite del Gladiatore d'Ossidiana"] = {
467971,
},
["Set: Armatura da Guerriero d'Élite del Gladiatore d'Ossidiana"] = {
467972,
},
["Arsenale: Armi del Gladiatore d'Ossidiana"] = {
467973,
467974,
},
["Camuffamento da Gangster di Cavafonda"] = {
467987,
},
["Arsenale: Armi d'Élite del Gladiatore d'Ossidiana"] = {
468006,
},
["Missile da Schiena"] = {
468016,
},
["Runa Tempestosa del Lanciarune"] = {
468033,
},
["Globo del Piegaonde Foscamarea"] = {
468034,
},
["Teschio del Pirata Maledetto"] = {
468035,
},
["Borsa Trionfale di Emblemi di Cavafonda Intagliati"] = {
468040,
},
["Pacchetto Celebrativo di Emblemi di Cavafonda Runici"] = {
468045,
},
["Rampino Goblin"] = {
468063,
},
["Robomagnete della Maestra dei Rottami"] = {
468068,
},
["Set: Stoffa del Pretendente Verdeggiante"] = {
468085,
},
["Set: Cuoio del Pretendente Verdeggiante"] = {
468086,
},
["Set: Maglia del Pretendente Verdeggiante"] = {
468087,
},
["Set: Piastre del Pretendente Verdeggiante"] = {
468088,
},
["Set: Armatura da Cavaliere della Morte del Gladiatore Verdeggiante"] = {
468089,
},
["Set: Armatura da Cacciatore di Demoni del Gladiatore Verdeggiante"] = {
468090,
},
["Set: Armatura da Druido del Gladiatore Verdeggiante"] = {
468091,
},
["Set: Armatura da Evocatore del Gladiatore Verdeggiante"] = {
468092,
},
["Set: Armatura da Cacciatore del Gladiatore Verdeggiante"] = {
468093,
},
["Set: Armatura da Mago del Gladiatore Verdeggiante"] = {
468094,
},
["Set: Armatura da Monaco del Gladiatore Verdeggiante"] = {
468095,
},
["Set: Armatura da Paladino del Gladiatore Verdeggiante"] = {
468096,
},
["Set: Armatura da Sacerdote del Gladiatore Verdeggiante"] = {
468097,
},
["Set: Armatura da Ladro del Gladiatore Verdeggiante"] = {
468098,
},
["Set: Armatura da Sciamano del Gladiatore Verdeggiante"] = {
468099,
},
["Set: Armatura da Stregone del Gladiatore Verdeggiante"] = {
468100,
},
["Set: Armatura da Guerriero del Gladiatore Verdeggiante"] = {
468101,
},
["Set: Armatura da Cavaliere della Morte d'Élite del Gladiatore Verdeggiante"] = {
468102,
},
["Set: Armatura da Cacciatore di Demoni d'Élite del Gladiatore Verdeggiante"] = {
468103,
},
["Set: Armatura da Druido d'Élite del Gladiatore Verdeggiante"] = {
468104,
},
["Set: Armatura da Evocatore d'Élite del Gladiatore Verdeggiante"] = {
468105,
},
["Set: Armatura da Cacciatore d'Élite del Gladiatore Verdeggiante"] = {
468106,
},
["Set: Armatura da Mago d'Élite del Gladiatore Verdeggiante"] = {
468107,
},
["Set: Armatura da Monaco d'Élite del Gladiatore Verdeggiante"] = {
468108,
},
["Set: Armatura da Paladino d'Élite del Gladiatore Verdeggiante"] = {
468109,
},
["Set: Armatura da Sacerdote d'Élite del Gladiatore Verdeggiante"] = {
468110,
},
["Set: Armatura da Ladro d'Élite del Gladiatore Verdeggiante"] = {
468111,
},
["Set: Armatura da Sciamano d'Élite del Gladiatore Verdeggiante"] = {
468112,
},
["Set: Armatura da Stregone d'Élite del Gladiatore Verdeggiante"] = {
468113,
},
["Set: Armatura da Guerriero d'Élite del Gladiatore Verdeggiante"] = {
468114,
},
["Arsenale: Armi del Gladiatore Verdeggiante"] = {
468115,
468116,
},
["Arsenale: Armi d'Élite del Gladiatore Verdeggiante"] = {
468117,
},
["Borsello di Emblemi di Cavafonda Logori"] = {
468148,
},
["Borsa di Emblemi di Cavafonda Intagliati"] = {
468151,
},
["Pacchetto di Emblemi di Cavafonda Runici"] = {
468153,
},
["Aggregato Glorioso di Emblemi di Cavafonda Dorati"] = {
468158,
},
["[DNT] Summon Voidfire"] = {
468178,
},
["Reven"] = {
468186,
},
["Serpente Celeste Ligneo"] = {
468205,
},
["Serpentello Celeste Ligneo"] = {
468228,
},
["Sdraio Comoda"] = {
468291,
},
["Succhiamana di Karazhan"] = {
468338,
},
["Tappeto Volante Incantato"] = {
468353,
},
["Accensione Astrale"] = {
468717,
},
["Apertura Cassa di Oggetti Smarriti"] = {
468732,
},
["Corno di Requie del Martello"] = {
468739,
},
["Scaccia le Ombre"] = {
468827,
},
["Palla delle Meraviglie"] = {
473040,
},
["Titolo della Celebrazione di Bronzo: Prospettore del Nucleo Ardente"] = {
469046,
},
["Titolo della Celebrazione di Bronzo: Laureato di Karazhan"] = {
469048,
},
["Protezione Luminosa"] = {
469098,
},
["Lettere"] = {
469256,
},
["Stendardo degli Algari Temprato"] = {
469612,
},
["Stendardo degli Algari Stimato"] = {
469613,
},
["Stendardo degli Algari Svincolato"] = {
469614,
},
["[Stagione] Stendardo degli Algari"] = {
469615,
},
["Stendardo Prestigioso del Campione Forgiato"] = {
469616,
},
["Stendardo Prestigioso del Campione Stimato"] = {
469617,
},
["Stendardo Prestigioso del Campione Astrale"] = {
469618,
},
["[Stagione] Stendardo Prestigioso del Campione"] = {
469619,
},
["Set: Vessillo del Vincolamagie di Ibernia"] = {
469657,
},
["Corazza Feroce del Berserker di Jotunheim"] = {
469658,
},
["Corazza Feroce dell'Araldo della Morte degli Ymirjar"] = {
469659,
},
["Set: Completo da Esploratore di Brunnhildar"] = {
469660,
},
["Set: Ornamenti dell'Inseguitore Drakkari"] = {
469661,
},
["Set: Paramenti dello Stregone Torvaluna"] = {
469663,
},
["Set: Divisa del Sacerdote Auchenai"] = {
469664,
},
["Set: Divisa dell'Anacoreta di Telhamat"] = {
469665,
},
["Set: Tenuta Feroce del Mistico Rocciadura"] = {
469666,
},
["Set: Tenuta Feroce del Guaritore Cenariano"] = {
469667,
},
["Cuore di Roccor"] = {
469768,
},
["Per l'Alleanza"] = {
1267100,
},
["Occhio di Kezan"] = {
469888,
},
["Golem in Scatola"] = {
469915,
},
["Runa del Richiamo di Celen'rel"] = {
469922,
},
["Ferroavverso Fuso"] = {
469933,
},
["Bastone Guida della Saggezza"] = {
469936,
},
["Spuntone Ardente"] = {
469951,
},
["<DNT> Tier 2 Set"] = {
469958,
},
["Grosso Pulsante Rosso di Torq"] = {
470042,
470286,
},
["D.A.I."] = {
470055,
},
["Allontanamento dalla Tempesta"] = {
470530,
},
["Aureola delle Fiamme"] = {
470626,
},
["Daga del Barista"] = {
470631,
},
["Pugnale Rovente"] = {
470634,
},
["Granstrippo Deluxe Definitivo"] = {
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
["Tintinnio"] = {
1290269,
},
["Glifo - Elmion Arcano"] = {
470970,
},
["Stabilizzazione della Biosfera"] = {
470993,
},
["Fiamma Pilota di Motorendo"] = {
471057,
471142,
},
["Telecomando del Pestaruote"] = {
471058,
471059,
},
["Leva della Slot"] = {
471063,
},
["Ascesa Tradizionale"] = {
471066,
},
["Grunch"] = {
471121,
},
["Contratto: Cartelli di Cavafonda"] = {
471128,
471130,
471131,
471132,
},
["Megamagnete della Maestra dei Rottami"] = {
471211,
471212,
},
["Servizio in Bottiglia del Gallagio"] = {
471213,
471214,
},
["Zaino Razzo di Prova del Pilota"] = {
471383,
},
["Brillachela"] = {
471479,
},
["Ascesa Energetica"] = {
471528,
},
["Ronzante Tempestivo"] = {
471538,
},
["Contenitore Grintoso di Mug"] = {
471548,
},
["Thrayir, Occhi della Sirena"] = {
471562,
},
["Radio Riverbero"] = {
471567,
},
["Camuffamento da Alienatore"] = {
471610,
},
["Attacco Combo"] = {
471633,
},
["Raffica Celestiale"] = {
471717,
472390,
472403,
472406,
},
["Attacco: Raffica Celestiale"] = {
471665,
},
["Zampa d'Uncino"] = {
471696,
},
["Regalo Portentoso"] = {
471751,
},
["Set: Stoffa del Pretendente Forgiato"] = {
471764,
},
["Set: Cuoio del Pretendente Forgiato"] = {
471765,
},
["Set: Maglia del Pretendente Forgiato"] = {
471766,
},
["Set: Piastre del Pretendente Forgiato"] = {
471767,
},
["Set: Armatura da Cavaliere della Morte del Gladiatore Forgiato"] = {
471768,
},
["Set: Armatura da Cacciatore del Gladiatore Forgiato"] = {
471769,
471772,
},
["Set: Armatura da Druido del Gladiatore Forgiato"] = {
471770,
},
["Set: Armatura da Evocatore del Gladiatore Forgiato"] = {
471771,
},
["Set: Armatura da Mago del Gladiatore Forgiato"] = {
471773,
},
["Set: Armatura da Monaco del Gladiatore Forgiato"] = {
471774,
},
["Set: Armatura da Paladino del Gladiatore Forgiato"] = {
471775,
},
["Set: Armatura da Sacerdote del Gladiatore Forgiato"] = {
471776,
},
["Set: Armatura da Ladro del Gladiatore Forgiato"] = {
471777,
},
["Set: Armatura da Sciamano del Gladiatore Forgiato"] = {
471778,
},
["Set: Armatura da Stregone del Gladiatore Forgiato"] = {
471779,
},
["Set: Armatura da Guerriero del Gladiatore Forgiato"] = {
471780,
},
["Set: Armatura da Cavaliere della Morte d'Élite del Gladiatore Forgiato"] = {
471781,
},
["Set: Armatura da Cacciatore di Demoni d'Élite del Gladiatore Forgiato"] = {
471782,
},
["Set: Armatura da Druido d'Élite del Gladiatore Forgiato"] = {
471783,
},
["Set: Armatura da Evocatore d'Élite del Gladiatore Forgiato"] = {
471784,
},
["Set: Armatura da Cacciatore d'Élite del Gladiatore Forgiato"] = {
471785,
},
["Set: Armatura da Mago d'Élite del Gladiatore Forgiato"] = {
471786,
},
["Set: Armatura da Monaco d'Élite del Gladiatore Forgiato"] = {
471787,
},
["Set: Armatura da Paladino d'Élite del Gladiatore Forgiato"] = {
471788,
},
["Set: Armatura da Sacerdote d'Élite del Gladiatore Forgiato"] = {
471789,
},
["Set: Armatura da Ladro d'Élite del Gladiatore Forgiato"] = {
471790,
},
["Set: Armatura da Sciamano d'Élite del Gladiatore Forgiato"] = {
471791,
},
["Set: Armatura da Stregone d'Élite del Gladiatore Forgiato"] = {
471792,
},
["Set: Armatura da Guerriero d'Élite del Gladiatore Forgiato"] = {
471793,
},
["Set: Stoffa del Pretendente Stimato"] = {
471794,
},
["Set: Cuoio del Pretendente Stimato"] = {
471795,
},
["Set: Maglia del Pretendente Stimato"] = {
471796,
},
["Parlagallo"] = {
471798,
},
["Set: Piastre del Pretendente Stimato"] = {
471812,
},
["Set: Armatura da Cavaliere della Morte del Gladiatore Stimato"] = {
471813,
},
["Set: Armatura da Cacciatore di Demoni del Gladiatore Stimato"] = {
471814,
},
["Set: Armatura da Druido del Gladiatore Stimato"] = {
471815,
},
["Set: Armatura da Evocatore del Gladiatore Stimato"] = {
471816,
},
["Set: Armatura da Cacciatore del Gladiatore Stimato"] = {
471817,
},
["Set: Armatura da Mago del Gladiatore Stimato"] = {
471818,
},
["Set: Armatura da Monaco del Gladiatore Stimato"] = {
471819,
},
["Set: Armatura da Paladino del Gladiatore Stimato"] = {
471820,
},
["Set: Armatura da Sacerdote del Gladiatore Stimato"] = {
471821,
},
["Set: Armatura da Ladro del Gladiatore Stimato"] = {
471822,
},
["Set: Armatura da Sciamano del Gladiatore Stimato"] = {
471823,
},
["Set: Armatura da Stregone del Gladiatore Stimato"] = {
471824,
},
["Set: Armatura da Guerriero del Gladiatore Stimato"] = {
471825,
},
["Set: Armatura da Cavaliere della Morte d'Élite del Gladiatore Stimato"] = {
471826,
},
["Set: Armatura da Cacciatore di Demoni d'Élite del Gladiatore Stimato"] = {
471827,
},
["Set: Armatura da Druido d'Élite del Gladiatore Stimato"] = {
471828,
},
["Set: Armatura da Evocatore d'Élite del Gladiatore Stimato"] = {
471829,
},
["Set: Armatura da Cacciatore d'Élite del Gladiatore Stimato"] = {
471830,
},
["Set: Armatura da Mago d'Élite del Gladiatore Stimato"] = {
471831,
},
["Set: Armatura da Monaco d'Élite del Gladiatore Stimato"] = {
471832,
},
["Set: Armatura da Paladino d'Élite del Gladiatore Stimato"] = {
471833,
},
["Set: Armatura da Sacerdote d'Élite del Gladiatore Stimato"] = {
471834,
},
["Set: Armatura da Ladro d'Élite del Gladiatore Stimato"] = {
471835,
},
["Set: Armatura da Sciamano d'Élite del Gladiatore Stimato"] = {
471836,
},
["Set: Armatura da Stregone d'Élite del Gladiatore Stimato"] = {
471837,
},
["Set: Armatura da Guerriero d'Élite del Gladiatore Stimato"] = {
471838,
},
["Ratto da Laboratorio"] = {
471895,
},
["Occhialetto"] = {
471900,
},
["Arruffio"] = {
471901,
},
["Caposghigno"] = {
471902,
},
["Smorfino"] = {
471903,
},
["Eepy"] = {
471904,
},
["Ienino"] = {
471907,
},
["Pugnorazzo"] = {
471918,
},
["Spostabotti degli Acquanera"] = {
471920,
},
["Membro Leale della S.P.R. & Co."] = {
471921,
},
["Signor SCORRIBOT"] = {
471922,
},
["Geniere a Uso Personale"] = {
471923,
},
["Tirapiedi degli Spargifumo"] = {
471924,
},
["Spostascarti degli Acqualorda"] = {
471925,
},
["Motorendino"] = {
471933,
},
["Gorilla Megameccanico"] = {
471935,
},
["Meccasauro Cremisi"] = {
471939,
},
["Professor Cazzotto"] = {
471940,
},
["Meccatalpa"] = {
471941,
},
["Meccasauro Spezzaonde"] = {
471942,
},
["Meccasauro Verdastro"] = {
471944,
},
["Torquccio"] = {
471945,
},
["Pulcino di Ferro"] = {
471946,
},
["Set: Stoffa del Pretendente Astrale"] = {
471959,
},
["Set: Cuoio del Pretendente Astrale"] = {
471960,
},
["Set: Maglia del Pretendente Astrale"] = {
471961,
},
["Set: Piastre del Pretendente Astrale"] = {
471962,
},
["Set: Armatura da Cavaliere della Morte del Gladiatore Astrale"] = {
471963,
},
["Set: Armatura da Cacciatore del Gladiatore Astrale"] = {
471964,
471967,
},
["Set: Armatura da Druido del Gladiatore Astrale"] = {
471965,
},
["Set: Armatura da Evocatore del Gladiatore Astrale"] = {
471966,
},
["Set: Armatura da Mago del Gladiatore Astrale"] = {
471968,
},
["Set: Armatura da Monaco del Gladiatore Astrale"] = {
471969,
},
["Set: Armatura da Paladino del Gladiatore Astrale"] = {
471970,
},
["Set: Armatura da Sacerdote del Gladiatore Astrale"] = {
471971,
},
["Set: Armatura da Ladro del Gladiatore Astrale"] = {
471972,
},
["Set: Armatura da Sciamano del Gladiatore Astrale"] = {
471973,
},
["Set: Armatura da Stregone del Gladiatore Astrale"] = {
471974,
},
["Set: Armatura da Guerriero del Gladiatore Astrale"] = {
471975,
},
["Set: Armatura da Cavaliere della Morte d'Élite del Gladiatore Astrale"] = {
471976,
},
["Set: Armatura da Cacciatore di Demoni d'Élite del Gladiatore Astrale"] = {
471977,
},
["Set: Armatura da Druido d'Élite del Gladiatore Astrale"] = {
471978,
},
["Set: Armatura da Evocatore d'Élite del Gladiatore Astrale"] = {
471979,
},
["Set: Armatura da Cacciatore d'Élite del Gladiatore Astrale"] = {
471980,
},
["Set: Armatura da Mago d'Élite del Gladiatore Astrale"] = {
471981,
},
["Set: Armatura da Monaco d'Élite del Gladiatore Astrale"] = {
471982,
},
["Set: Armatura da Paladino d'Élite del Gladiatore Astrale"] = {
471983,
},
["Set: Armatura da Sacerdote d'Élite del Gladiatore Astrale"] = {
471984,
},
["Set: Armatura da Ladro d'Élite del Gladiatore Astrale"] = {
471985,
},
["Set: Armatura da Sciamano d'Élite del Gladiatore Astrale"] = {
471986,
},
["Set: Armatura da Stregone d'Élite del Gladiatore Astrale"] = {
471987,
},
["Set: Armatura da Guerriero d'Élite del Gladiatore Astrale"] = {
471988,
},
["Arsenale: Armi del Pretendente Forgiato"] = {
472010,
},
["Arsenale: Armi del Gladiatore Forgiato"] = {
472011,
},
["Arsenale: Armi d'Élite del Gladiatore Forgiato"] = {
472012,
},
["Arsenale: Armi del Pretendente Stimato"] = {
472013,
},
["Arsenale: Armi del Gladiatore Stimato"] = {
472014,
},
["Arsenale: Armi d'Élite del Gladiatore Stimato"] = {
472015,
},
["Deposito di Cavafonda"] = {
472017,
},
["Arsenale: Armi del Pretendente Astrale"] = {
472021,
},
["Arsenale: Armi del Gladiatore Astrale"] = {
472022,
},
["Arsenale: Armi d'Élite del Gladiatore Astrale"] = {
472023,
},
["Smacchiasangue"] = {
1219478,
},
["Turbo-Risucchio 5000"] = {
472125,
},
["Vilpipistrello del Gladiatore Astrale"] = {
472157,
},
["Punty"] = {
472194,
},
["Modulo di Rischieramento"] = {
1217281,
},
["Lanciatore Lunare"] = {
472253,
},
["add decor item test"] = {
472255,
},
["Rosa Vivente"] = {
472439,
},
["Set: Spallacci della Gratitudine Vera"] = {
472477,
},
["Scopa della Megera dell'Amore"] = {
472479,
},
["Scopa di Lunargenta"] = {
472487,
1263739,
},
["Scopa della Megera del Crepuscolo"] = {
472488,
},
["Scopa della Megera del Cielo"] = {
472489,
},
["Assunzione"] = {
472491,
472612,
472613,
472614,
},
["Set: Spallacci della Gratitudine della Megera del Cielo"] = {
472509,
},
["Set: Spallacci della Gratitudine della Megera del Crepuscolo"] = {
472514,
},
["Runa Vantus - Cavafonda"] = {
472516,
1222234,
1222239,
},
["Runa Vantus - Liberazione di Cavafonda"] = {
472951,
},
["Sansone"] = {
472536,
},
["Tubo"] = {
472725,
},
["Verifica di 51CUR3ZZ-4"] = {
472737,
},
["Canto del Demolitore"] = {
472752,
},
["Spezzettamento Insetti"] = {
472756,
},
["Cassa di Poltiglia Molto Remunerativa"] = {
472770,
},
["Cassa di Poltiglia Vagamente Remunerativa"] = {
472772,
},
["Scatola di Poltiglia Leggermente Remunerativa"] = {
472773,
},
["Utilità: Squarcio del Vuoto"] = {
472869,
},
["Guanto G.R.A.V."] = {
472908,
},
["Bruciaaa!"] = {
472989,
},
["Set: Vesti dei Cieli Brillanti"] = {
473025,
},
["Set: Vesti dei Cieli Radiose"] = {
473026,
},
["Pulitore di Cadaveri"] = {
473069,
},
["[DNT] Blocker"] = {
1247021,
},
["Segugio delle Rocce Mica"] = {
473127,
},
["Tagliaonde d'Annata di Soweezi"] = {
473137,
},
["Roccia in Bottiglia"] = {
473163,
},
["Tagliaonde Bronzeo dei Goblin"] = {
473188,
},
["Liu il Viandante"] = {
473300,
},
["Dispersore di Feromoni"] = {
473353,
474034,
},
["Riconfigurazione per Lancio d'Incantesimi"] = {
473400,
},
["Riconfigurazione per Combattimento in Mischia"] = {
473401,
},
["G.O.L.E.M. Jr."] = {
473407,
},
["Succo Sprint"] = {
473434,
},
["Puzzo di Putrobranchia"] = {
473468,
},
["Pila di Spazzatura di Jani"] = {
473472,
},
["Bombavuota"] = {
473548,
},
["Arruffapelo Meeksi"] = {
473739,
},
["Zampamolle Meeksi"] = {
473741,
},
["Ruzzolazampa Meeksi"] = {
473743,
},
["Pelditè Meeksi"] = {
473744,
},
["Rubabirra Meeksi"] = {
473745,
},
["Completo Meccanico Cobalto"] = {
473777,
},
["Completo Meccanico Dorato"] = {
473778,
},
["Completo Meccanico Verde"] = {
473779,
},
["Completo Meccanico Violetto"] = {
473780,
},
["Aura del Fanatismo"] = {
473810,
473813,
473819,
473823,
473828,
},
["Attacco: Aura del Fanatismo"] = {
473811,
},
["Tartaruga da Battaglia d'Alabastro Selvaggia"] = {
473861,
},
["Collezione di Congegni Meccanici Verdi"] = {
473926,
},
["Fuffi a Carica Manuale"] = {
473942,
},
["Bauffo a Carica Manuale"] = {
473945,
},
["\"Amico Anatroso\""] = {
473953,
},
["Kaja'Cola E-S-Trema"] = {
473977,
},
["Mega Lattina di Kaja'Cola E-S-Trema"] = {
473978,
},
["Confezione Multipla di Kaja'Cola"] = {
473980,
},
["Drago Carnivoro Prismatico"] = {
474086,
},
["Cassa di Rifornimenti dei Precipizi Sacri"] = {
474100,
},
["Dolcetto per Drago Carnivoro Verde Acqua"] = {
474103,
},
["Dolcetto per Drago Carnivoro Fangoso"] = {
474106,
},
["Dolcetto per Drago Carnivoro Nero"] = {
474108,
},
["Dolcetto per Drago Carnivoro alla Kaja'Cola"] = {
474109,
},
["Dolcetto per Drago Carnivoro Infuso di Tempesta"] = {
474110,
},
["Dolcetto per Drago Carnivoro Regale"] = {
474111,
},
["Dolcetto per Drago Carnivoro Cremisi"] = {
474112,
},
["Dolcetto per Drago Carnivoro Beige"] = {
474113,
},
["Richiamo di Buferapiumata"] = {
474121,
474650,
474651,
474652,
},
["Camuffamento dello Scorribandiere"] = {
474420,
},
["Esca del Vuoto"] = {
1227158,
},
["Vesti della Celebrazione della Luna"] = {
474638,
},
["Vesti della Celebrazione della Luna - Rosa"] = {
474639,
},
["Vesti della Celebrazione della Luna - Viola"] = {
474640,
},
["Vesti della Celebrazione della Luna - Verde Acqua"] = {
474641,
},
["Utilità: Richiamo di Buferapiumata"] = {
474653,
},
["Sblocco Brontolino"] = {
474688,
},
["Dottor Curascarto"] = {
1213303,
1213431,
},
["Codice dell'Archivista"] = {
1213428,
},
["Lenti a Specchio"] = {
1213432,
1214603,
},
["Granata Viscida dei Goblin"] = {
1213437,
1214609,
},
["Glifo - Colpo di Pistola del Crepuscolo"] = {
1213512,
1213581,
},
["Glifo - Colpo di Pistola Dorato"] = {
1213514,
1213582,
},
["Glifo - Colpo di Pistola dell'Ammiraglio"] = {
1213515,
1213583,
},
["Glifo - Colpo di Pistola dei Bracescura"] = {
1213517,
1213561,
},
["Distributore Automatico di Calciobombe"] = {
1234022,
},
["Glifo - Colpo di Pistola dei Velerosse"] = {
1213584,
},
["Interpretazione Sacra"] = {
1213974,
},
["Gomme Lisce 22H"] = {
1213620,
},
["Kit Introduttivo dello Scorribandiere"] = {
1213630,
1246296,
1269869,
1298425,
},
["Borsa a Sorpresa di Oggetti Cosmetici dello Scorribandiere"] = {
1213632,
1246295,
1269871,
1316982,
},
["Fenicottero da Giardino Decorativo"] = {
1213663,
},
["Add Decor 404 To Storage"] = {
1213697,
},
["Unità di Riciclaggio dei Nuclei"] = {
1213757,
1213760,
1214704,
},
["Gracchiaringhio"] = {
1213821,
},
["Morsolesto"] = {
1213831,
},
["Set: Panoplia di Cerastoffa Fredda"] = {
1213839,
},
["Set: Guscio Miconico"] = {
1213840,
},
["Set: Catene del Mare Stigio"] = {
1213842,
},
["Set: Egida delle Stelle Nascoste"] = {
1213843,
},
["Arsenale: Armamenti dei Precipizi Sacri"] = {
1213858,
},
["Domatore di Pelditè"] = {
1213903,
},
["Ruzzolazampa Panciapiena"] = {
1213933,
},
["Inno della Fiamma"] = {
1213975,
},
["Trasporto Bomba Ragnatela"] = {
1214026,
},
["Bottino Bruciato dalla Tempesta"] = {
1214033,
},
["Combinazione di Poteri Megameccanici"] = {
1214131,
},
["Diamante di Jastor"] = {
1214161,
1214822,
},
["Merci Rubate"] = {
1214202,
1214231,
},
["Libro Mastro del Sacredita"] = {
1214287,
},
["[DNT] Game Points"] = {
1214354,
},
["Set: Vesti dello Scriba Runico"] = {
1214435,
},
["Set: Completo dell'Esploratore del Sangue"] = {
1214436,
},
["Set: Vessillo dell'Idra Scorticatrice"] = {
1214437,
},
["Set: Armatura dello Sfondamarea"] = {
1214438,
},
["Set: Vesti dei Lampionai Avventurosi"] = {
1214439,
},
["Set: Vesti Sacre del Vagabondo"] = {
1214441,
},
["Set: Abbigliamento da Spiaggia del Paradiso"] = {
1214443,
},
["Set: Vestiti Impregnati di Sole"] = {
1214444,
},
["Set: Completo Arrugginito del Buttafuori"] = {
1214445,
},
["Set: Abbigliamento da Crociera dei Mari del Sud"] = {
1214446,
},
["Set: Indumenti dell'Impianto di Recupero"] = {
1214447,
},
["Set: Uniforme dell'Ambasciatore Risvegliato"] = {
1214450,
},
["Set: Abiti del Mozzo di Sentina"] = {
1214488,
},
["Set: Abiti Rubati del Marinaio"] = {
1214489,
},
["Set: Abiti Sporchi di Sale"] = {
1214490,
},
["Scrivania in Scatola"] = {
1214519,
},
["Bomba al Mirtillo Deluxe"] = {
1214551,
1248417,
},
["Ostricola Omega"] = {
1214555,
1248415,
},
["O-pocalisse all'Arancia Definitiva"] = {
1214556,
1248410,
},
["Mangoro Mania Suprema"] = {
1214574,
1248416,
},
["Kaja'Classic Originale"] = {
1214575,
1248409,
},
["Chiave Runica Turbolenta"] = {
1214587,
},
["Chiave Runica Ciclonica"] = {
1214588,
},
["Chiave Runica Torrenziale"] = {
1214589,
},
["Chiave Runica Turbinante"] = {
1214592,
},
["Chiave Runica Tonante"] = {
1214593,
},
["Amplificatore del Nucleo Meccanico"] = {
1214787,
},
["Razziacieli di Notte Fonda"] = {
1214920,
},
["Scoppiomastro 3000"] = {
1214939,
1214941,
},
["Squartacarne Ur'zul"] = {
1214940,
},
["Progenie di Sinestra"] = {
1214946,
},
["Quilen dal Manto Ramato"] = {
1214974,
},
["Mago Fuoco, Set di Classe 11.1, 2 Pezzi"] = {
1215132,
},
["Mago Gelo, Set di Classe 11.1, 2 Pezzi"] = {
1215133,
},
["Mago Arcano, Set di Classe 11.1, 2 Pezzi"] = {
1215136,
},
["Putter Preferito di Papà"] = {
1215238,
},
["Set: Vesti del Boschetto Corrotto"] = {
1215252,
},
["Set: Corazza Feroce dello Zelota del Crepuscolo"] = {
1215261,
},
["Set: Completo del Cacciatore del Crepuscolo"] = {
1215262,
},
["Set: Vessillo dell'Accolito del Crepuscolo"] = {
1215263,
},
["Set: Vesti del Sacerdote di Karabor"] = {
1215307,
},
["Set: Vessillo dell'Ingegnere di Shattrath"] = {
1215310,
},
["Set: Tenuta da Caccia del Calcarupi di Gorgrond"] = {
1215311,
},
["Set: Guardapiastre dell'Anacoreta di Torvaluna"] = {
1215314,
},
["Maya Meccamica"] = {
1215317,
},
["Sacerdote Sacro, Set di Classe 11.1, 2 Pezzi"] = {
1215319,
},
["Set: Completo degli Inseguitori dell'Invasione"] = {
1215340,
},
["Set: Tenuta del Guaritore da Battaglia della Riva Dispersa"] = {
1215342,
},
["Set: Kit del Cacciatore di Drachi"] = {
1215343,
},
["Set: Tenuta Feroce del Guerriero Drekirjar"] = {
1215344,
},
["Rigoblinatore Atomico"] = {
1215362,
},
["Regali da Frigo"] = {
1215364,
},
["Entusiasta della Kaja'Cola"] = {
1215373,
},
["Riserva Speciale di Toccasole"] = {
1219518,
},
["Telaio dell'Archivista"] = {
1215422,
},
["Cassa di Rifornimenti Risvegliati"] = {
1215461,
},
["Scheggia della Cripta Splendente"] = {
1215470,
},
["Sacerdote Disciplina, Set di Classe 11.1, 2 Pezzi"] = {
1215500,
},
["Druido Rigenerazione, Set di Classe 11.1, 2 Pezzi"] = {
1215502,
},
["Paladino Sacro, Set di Classe 11.1, 2 Pezzi"] = {
1215533,
},
["Sciamano Rigenerazione, Set di Classe 11.1, 2 Pezzi"] = {
1215538,
},
["Monaco Misticismo, Set di Classe 11.1, 2 Pezzi"] = {
1215543,
},
["Evocatore Conservazione, Set di Classe 11.1, 2 Pezzi"] = {
1215549,
},
["Fuochi d'Artificio sul Punto di Esplodere"] = {
1215564,
},
["Taglia il Filo!"] = {
1215566,
},
["Monaco Misticismo, Set di Classe 11.1, 4 Pezzi"] = {
1215609,
},
["Evocatore Conservazione, Set di Classe 11.1, 4 Pezzi"] = {
1215610,
},
["Sciamano Rigenerazione, Set di Classe 11.1, 4 Pezzi"] = {
1215611,
},
["Paladino Sacro, Set di Classe 11.1, 4 Pezzi"] = {
1215613,
},
["Druido Rigenerazione, Set di Classe 11.1, 4 Pezzi"] = {
1215619,
},
["Sacerdote Disciplina, Set di Classe 11.1, 4 Pezzi"] = {
1215621,
},
["Sacerdote Sacro, Set di Classe 11.1, 4 Pezzi"] = {
1215623,
},
["Mago Arcano, Set di Classe 11.1, 4 Pezzi"] = {
1215624,
},
["Mago Gelo, Set di Classe 11.1, 4 Pezzi"] = {
1215629,
},
["Mago Fuoco, Set di Classe 11.1, 4 Pezzi"] = {
1215632,
},
["Cacciatore Precisione di Tiro, Set di Classe 11.1, 2 Pezzi"] = {
1215633,
},
["Cacciatore Affinità Animale, Set di Classe 11.1, 2 Pezzi"] = {
1215634,
},
["Cacciatore Affinità Animale, Set di Classe 11.1, 4 Pezzi"] = {
1215644,
},
["Cacciatore Precisione di Tiro, Set di Classe 11.1, 4 Pezzi"] = {
1215645,
},
["Sciamano Elementale, Set di Classe 11.1, 2 Pezzi"] = {
1215675,
},
["Sciamano Elementale, Set di Classe 11.1, 4 Pezzi"] = {
1215676,
},
["Stregone Afflizione, Set di Classe 11.1, 2 Pezzi"] = {
1215678,
},
["Stregone Demonologia, Set di Classe 11.1, 2 Pezzi"] = {
1215679,
},
["Stregone Distruzione, Set di Classe 11.1, 2 Pezzi"] = {
1215680,
},
["Stregone Distruzione, Set di Classe 11.1, 4 Pezzi"] = {
1215681,
},
["Stregone Demonologia, Set di Classe 11.1, 4 Pezzi"] = {
1215682,
},
["Stregone Afflizione, Set di Classe 11.1, 4 Pezzi"] = {
1215683,
},
["Evocatore Devastazione, Set di Classe 11.1, 2 Pezzi"] = {
1215687,
},
["Evocatore Fortificazione, Set di Classe 11.1, 2 Pezzi"] = {
1215689,
},
["Evocatore Fortificazione, Set di Classe 11.1, 4 Pezzi"] = {
1215691,
},
["Evocatore Devastazione, Set di Classe 11.1, 4 Pezzi"] = {
1215692,
},
["Druido Equilibrio, Set di Classe 11.1, 2 Pezzi"] = {
1215695,
},
["Druido Equilibrio, Set di Classe 11.1, 4 Pezzi"] = {
1215698,
},
["Sacerdote Ombra, Set di Classe 11.1, 2 Pezzi"] = {
1215702,
},
["Sacerdote Ombra, Set di Classe 11.1, 4 Pezzi"] = {
1215703,
},
["Paladino Castigo, Set di Classe 11.1, 2 Pezzi"] = {
1215707,
},
["Paladino Castigo, Set di Classe 11.1, 4 Pezzi"] = {
1215709,
},
["Sciamano del Potenziamento, Set di Classe 11.1, 2 Pezzi"] = {
1215710,
},
["Sciamano Potenziamento, Set di Classe 11.1, 4 Pezzi"] = {
1215712,
},
["Guerriero Armi, Set di Classe 11.1, 2 Pezzi"] = {
1215713,
},
["Guerriero Furia, Set di Classe 11.1, 2 Pezzi"] = {
1215714,
},
["Guerriero Furia, Set di Classe 11.1, 4 Pezzi"] = {
1215715,
},
["Guerriero Armi, Set di Classe 11.1, 4 Pezzi"] = {
1215716,
},
["Monaco Impeto, Set di Classe 11.1, 2 Pezzi"] = {
1215717,
},
["Monaco Impeto, Set di Classe 11.1, 4 Pezzi"] = {
1215718,
},
["Ladro Assassinio, Set di Classe 11.1, 2 Pezzi"] = {
1215719,
},
["Ladro Fuorilegge, Set di Classe 11.1, 2 Pezzi"] = {
1215720,
},
["Ladro Scaltrezza, Set di Classe 11.1, 2 Pezzi"] = {
1215721,
},
["Ladro Scaltrezza, Set di Classe 11.1, 4 Pezzi"] = {
1215722,
},
["Ladro Assassinio, Set di Classe 11.1, 4 Pezzi"] = {
1215724,
},
["Ladro Fuorilegge, Set di Classe 11.1, 4 Pezzi"] = {
1215725,
},
["Cavaliere della Morte Empietà, Set di Classe 11.1, 2 Pezzi"] = {
1215726,
},
["Cavaliere della Morte Gelo, Set di Classe 11.1, 2 Pezzi"] = {
1215727,
},
["Cavaliere della Morte Empietà, Set di Classe 11.1, 4 Pezzi"] = {
1215728,
},
["Cavaliere della Morte Gelo, Set di Classe 11.1, 4 Pezzi"] = {
1215729,
},
["Cacciatore Sopravvivenza, Set di Classe 11.1, 2 Pezzi"] = {
1215730,
},
["Cacciatore di Demoni Rovina, Set di Classe 11.1, 2 Pezzi"] = {
1215731,
},
["Sacrificio Necessario"] = {
1215732,
},
["Druido Aggressore Ferino, Set di Classe 11.1, 2 Pezzi"] = {
1215734,
},
["Druido Aggressore Ferino, Set di Classe 11.1, 4 Pezzi"] = {
1215735,
},
["Druido Guardiano Ferino, Set di Classe 11.1, 2 Pezzi"] = {
1215986,
},
["Paladino Protezione, Set di Classe 11.1, 2 Pezzi"] = {
1215987,
},
["Druido Guardiano Ferino, Set di Classe 11.1, 4 Pezzi"] = {
1215988,
},
["Paladino Protezione, Set di Classe 11.1, 4 Pezzi"] = {
1215989,
},
["Cacciatore di Demoni Vendetta, Set di Classe 11.1, 2 Pezzi"] = {
1215990,
},
["Cacciatore di Demoni Vendetta, Set di Classe 11.1, 4 Pezzi"] = {
1215991,
},
["Cavaliere della Morte Sangue, Set di Classe 11.1, 2 Pezzi"] = {
1215992,
},
["Cavaliere della Morte Sangue, Set di Classe 11.1, 4 Pezzi"] = {
1215993,
},
["Guerriero Protezione, Set di Classe 11.1, 2 Pezzi"] = {
1215994,
},
["Guerriero Protezione, Set di Classe 11.1, 4 Pezzi"] = {
1215995,
},
["Monaco Mastro Birraio, Set di Classe 11.1, 2 Pezzi"] = {
1215996,
},
["Monaco Mastro Birraio, Set di Classe 11.1, 4 Pezzi"] = {
1215997,
},
["Cacciatore Sopravvivenza, Set di Classe 11.1, 4 Pezzi"] = {
1216064,
},
["Ornamenti della Farfalla Perlescente"] = {
1216097,
},
["Cappello d'Artificio"] = {
1216099,
},
["Lampadina Particolarmente Luminosa"] = {
1216112,
},
["Ornamenti della Farfalla Primaverile"] = {
1216148,
},
["Ornamenti della Monarca di Sangue"] = {
1216150,
},
["Ornamenti della Farfalla di Mezzanotte"] = {
1216152,
},
["Bevanda Impotente"] = {
1216158,
},
["Piazzamento Detonatore Esploso"] = {
1216162,
},
["Dadi Durevoli"] = {
1216185,
},
["Eco di N'zoth"] = {
1216207,
1216213,
1216214,
},
["Manufatti Saccheggiati"] = {
1216235,
},
["Fenicottero Galleggiante Distraente"] = {
1216285,
},
["Libro Timido"] = {
1216398,
},
["Serpe delle Nubi Distorta dallo Sha"] = {
1216422,
},
["Tigre Cavalcabile Distorta dallo Sha"] = {
1216430,
},
["Set da Tè Distorto dallo Sha"] = {
1216435,
},
["Applicazione Potenziamento d'Armatura Caricato"] = {
1216517,
1216518,
1216519,
},
["Potenziamento d'Armatura Caricato"] = {
1216520,
},
["Falco di Fuoco Regale Ardente"] = {
1216542,
},
["Allegria"] = {
1216564,
},
["Tossina di Zanna di Ratto"] = {
1216603,
1216605,
},
["Bevanda Energetica Sospetta"] = {
1216625,
},
["Allestimento Accampamento"] = {
1216648,
1217505,
1278769,
},
["Volt Abissale"] = {
1216712,
1216773,
},
["Scatola del Bottino a Sorpresa di Landro"] = {
1216746,
},
["Cronometro Usa e Getta"] = {
1216749,
},
["GROSSO Cronometro Usa e Getta"] = {
1216761,
},
["Verniciatura Nuova"] = {
1216778,
1216779,
1216780,
1216782,
},
["Dardo di Individuazione"] = {
1216851,
},
["Residuo d'Olio Dannoso"] = {
1216916,
},
["Add Decor 496 To Storage"] = {
1216931,
},
["Energia Eterea"] = {
1217091,
},
["Vessillo della Leggenda Stimata"] = {
1217166,
},
["Add Decor 495 To Storage"] = {
1217177,
},
["Add Decor 497 To Storage"] = {
1217178,
},
["Raccolta Sedia di Legno Robusta"] = {
1217181,
},
["Lista C.I.H.T.T."] = {
1217214,
1219241,
},
["11.1 Renown - Delves - Purchaseable Rare Delve Key - 2"] = {
1217225,
},
["11.1 Renown - Delves - Purchaseable Rare Delve Key - 1"] = {
1217226,
},
["Segatronchi di Difesa Cremisi"] = {
1217235,
},
["Giumenta Smarrita della Fiera della Follia"] = {
1217340,
},
["Gran Destriero Vivace di Lunacupa"] = {
1217341,
},
["Gran Destriero Violetto di Lunacupa"] = {
1217342,
},
["Gran Destriero Nevoso di Lunacupa"] = {
1217343,
},
["Linea Diretta Criminale di Zee"] = {
1217356,
1217829,
},
["Completo Infangato dell'Abitante della Foresta"] = {
1217517,
},
["Vesti della Farfalla dell'Abitante della Foresta"] = {
1217591,
},
["Vesti dei Boccioli dell'Abitante della Foresta"] = {
1217592,
},
["Vesti delle Radici dell'Abitante della Foresta"] = {
1217593,
},
["Add Decor 378 To Storage"] = {
1217678,
},
["Il Grande G"] = {
1217760,
},
["Supplemento di CARBURANTE Goblin Sperimentale"] = {
1217891,
},
["Raccolta Tappeto di Lana Circolare"] = {
1217904,
},
["Add Decor 520 To Storage"] = {
1217909,
},
["Pistola Celata"] = {
1217961,
},
["Cavalcatore Brumaluce Libero"] = {
1217965,
},
["Farfalla Perlescente"] = {
1217994,
},
["Farfalla di Rubino"] = {
1218012,
},
["Farfalla Primaverile"] = {
1218013,
},
["Corriere della Corte Notturna"] = {
1218014,
},
["Scrigno del Mozzo"] = {
1218030,
},
["Lumaca di Smeraldo"] = {
1218069,
},
["Set: Maschera Sottosopra"] = {
1218079,
},
["Aggiunta Modificatore Chiave del Potere: Patto di Xal'atath: Pulsar"] = {
1218110,
},
["Stendardo del Cartello degli Spargifumo"] = {
1218160,
},
["Stendardo del Cartello degli Acquanera"] = {
1218161,
},
["Stendardo della S.P.R. & Co."] = {
1218162,
},
["Add Decor 373 To Storage"] = {
1218165,
},
["Add Decor 374 To Storage"] = {
1218166,
},
["Raccolta Lampadario in Ferro Battuto con Tre Candele"] = {
1218167,
},
["Add Decor 379 To Storage"] = {
1218168,
},
["Raccolta Lampada da Terra in Ferro Battuto"] = {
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
["Grifone Sfregiato dal Vuoto"] = {
1218229,
},
["Schieramento Riciclatore Meccanico"] = {
1218259,
},
["Bugbrain"] = {
1218293,
},
["SU della Selezione di Granstrippo"] = {
1218297,
},
["GIÙ della Selezione di Granstrippo"] = {
1218300,
},
["Prototipo di Inserzionista Automatico"] = {
1218301,
},
["Stallone Forgiato dal Vuoto"] = {
1218305,
},
["Capobranco Sfregiata dal Vuoto"] = {
1218306,
},
["Viverna dei Venti Sfregiata dal Vuoto"] = {
1218307,
},
["Modello di Prova per l'Elettropuntura"] = {
1218310,
},
["FRESCO della Selezione di Granstrippo"] = {
1218311,
},
["Verme d'Ombra di Ny'alotha"] = {
1218314,
},
["Corruzione degli Aspetti"] = {
1218316,
},
["Pantera di Cristallo del Vuoto"] = {
1218317,
1226650,
},
["Set: Mantello del Potenziale Infinito"] = {
1218357,
},
["Occhio del Caos"] = {
1218378,
},
["Pappagallo Sfregiato dal Vuoto"] = {
1218379,
},
["Scorpide Sfregiato dal Vuoto"] = {
1218381,
},
["Cucciolo di Zampalunga Sfregiato dal Vuoto"] = {
1218383,
},
["Add Decor 521 To Storage"] = {
1218384,
},
["[DNT] Diluted Potion of Celerity [Do Not Use]"] = {
1218387,
},
["Celerità Misteriosa"] = {
1218388,
},
["[DNT] Concentrated Potion of Celerity [Do Not Use]"] = {
1218389,
},
["Marchiato come Preda"] = {
1218405,
},
["Guazzetto di Bivalve Piccante Autentico"] = {
1218414,
},
["Chiatta da Pesca Personale"] = {
1218420,
},
["Bancarella in Scatola"] = {
1218435,
},
["Sorriso di Ferro del Goblin Macchina"] = {
1218442,
},
["[DNT] Diluted Potion of Swiftstrike [Do Not Use]"] = {
1218453,
},
["Colpolesto Misterioso"] = {
1218454,
},
["[DNT] Concentrated Potion of Swiftstrike [Do Not Use]"] = {
1218456,
},
["[DNT] Diluted Potion of Tenacity [Do Not Use]"] = {
1218496,
},
["Tenacia Misteriosa"] = {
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
["Bivalve di Cavafonda"] = {
1218567,
},
["Sanguiniti"] = {
1218698,
},
["Mai Smettere di Esplodere"] = {
1218712,
},
["Pacemaker di Nitronite Improvvisato"] = {
1218714,
},
["Sfiati di K.U.-J.O."] = {
1218716,
1219410,
},
["Set: Vessillo del Defunto Prescelto"] = {
1218718,
1218719,
1218720,
1218721,
},
["Set: Vessillo della Conoscenza Inestinguibile"] = {
1218739,
1218740,
1218741,
1218742,
},
["Set: Paramenti del Purificatore"] = {
1218743,
1218744,
1218745,
1218746,
},
["Set: Retaggio di Azj'aqir"] = {
1218747,
1218748,
1218749,
1218750,
},
["Set: Paramenti della Seconda Vista"] = {
1218751,
1218752,
1218753,
1218754,
},
["Set: Abiti della Custode Astrale"] = {
1218755,
1218756,
1218757,
1218758,
},
["Set: Paramenti della Dissonanza Avvolta"] = {
1218759,
1218760,
1218761,
1218762,
},
["Set: Tenuta Feroce della Lama Spietata"] = {
1218763,
1218764,
1218765,
1218766,
},
["Set: Tenuta Feroce dell'Artiglio dell'Aquila"] = {
1218767,
1218768,
1218769,
1218770,
},
["Set: Vessillo degli Elementi Incatenati"] = {
1218771,
1218772,
1218773,
1218774,
1218775,
},
["Set: Tenuta da Battaglia del Dragone del Terrore"] = {
1218776,
1218777,
1218778,
1218779,
},
["Set: Tenuta da Battaglia del Gran Signore"] = {
1218780,
1218781,
1218782,
1218783,
},
["Set: Tenuta da Guerra dell'Aspetto di Ossidiana"] = {
1218784,
1218785,
1218786,
1218787,
},
["Set: Vessillo della Tempesta Arcana"] = {
1218788,
1218789,
1218790,
1218791,
},
["Set: Paramenti dell'Assoluzione Cieca"] = {
1218792,
1218793,
1218794,
1218795,
},
["Set: Divisa del Diabolico"] = {
1218796,
1218797,
1218798,
1218799,
},
["Set: Armatura Flagellademoni"] = {
1218800,
1218801,
1218802,
1218803,
},
["Set: Divisa di Cuor Tempesta"] = {
1218804,
1218805,
1218806,
1218807,
},
["Set: Tenuta Feroce di Xuen"] = {
1218808,
1218809,
1218810,
1218811,
},
["Set: Armatura dell'Omicida Zannuto"] = {
1218812,
1218813,
1218814,
1218815,
},
["Set: Armatura del Cacciaselve"] = {
1218816,
1218817,
1218818,
1218819,
},
["Set: Vessillo dello Spaccacieli"] = {
1218820,
1218821,
1218822,
1218823,
},
["Set: Armamenti del Custode delle Tombe"] = {
1218824,
1218825,
1218826,
1218827,
},
["Set: Armatura dell'Araldo della Luce Radioso"] = {
1218828,
1218829,
1218830,
1218831,
},
["Set: Armatura del Massacro Titanico"] = {
1218832,
1218833,
1218834,
1218835,
},
["Set: Vessillo Vincolato alle Rune"] = {
1218836,
1218837,
1218838,
1218839,
},
["Set: Divisa del Serafino Dorato"] = {
1218840,
1218841,
1218842,
1218843,
},
["Set: Vessillo dell'Inquisitore Tetro"] = {
1218844,
1218845,
1218846,
1218847,
},
["Set: Paramenti del Vilmietitore"] = {
1218848,
1218849,
1218850,
1218851,
},
["Set: Tenuta Feroce degli Orsomanto"] = {
1218852,
1218853,
1218854,
1218855,
},
["Set: Tenuta Feroce di Chi-Ji"] = {
1218856,
1218857,
1218858,
1218859,
},
["Set: Vessillo del Farabutto Ardito"] = {
1218860,
1218861,
1218862,
1218863,
},
["Set: Completo dell'Inseguitore di Serpenti"] = {
1218864,
1218865,
1218866,
1218867,
},
["Set: Abiti degli Spiriti Venerati"] = {
1218868,
1218869,
1218870,
1218871,
},
["Set: Armatura dei Destamorte"] = {
1218872,
1218873,
1218874,
1218875,
},
["Set: Tenuta da Battaglia dell'Avanguardia della Luce"] = {
1218876,
1218877,
1218878,
1218879,
},
["Set: Tenuta Feroce del Colosso Portentoso"] = {
1218880,
1218881,
1218882,
1218883,
},
["Set: Paramenti di Tessuto Vile"] = {
1218884,
},
["Set: Tenuta Feroce del Demonio Fatuo"] = {
1218885,
},
["Set: Scaglie di Maglia degli Ered'ruin"] = {
1218886,
},
["Set: Piastre Xorotiane"] = {
1218887,
},
["Set: Paramenti del Bruciato dal Mana"] = {
1218888,
},
["Set: Pannorrore della Megera del Mare"] = {
1218889,
},
["Set: Vesti degli Ombroluna"] = {
1218890,
},
["Set: Abiti da Battaglia dell'Inseguitore di Pelle Terrificante"] = {
1218891,
},
["Set: Mantello di Pelle Notturna"] = {
1218892,
},
["Set: Pelle d'Osso di Valambrata"] = {
1218893,
},
["Set: Catene dell'Abbraccio dell'Incubo"] = {
1218894,
},
["Set: Catene di Helheim"] = {
1218895,
},
["Set: Vincoli del Guardiano Oscuro"] = {
1218896,
},
["Set: Piastre d'Argento di Suramar"] = {
1218897,
},
["Set: Metallo del Sommozzatore di Jandvik"] = {
1218898,
},
["Set: Piastre Solari del Difensore della Linea di Faglia"] = {
1218899,
},
["Set: Abiti delle Anime Attinte"] = {
1218900,
},
["Set: Paramenti del Giuramento di Sangue"] = {
1218901,
},
["Set: Divisa della Notte Eterna"] = {
1218902,
},
["Set: Vincoli della Carne Famelica"] = {
1218903,
},
["Set: Pelli Assetate"] = {
1218904,
},
["Set: Completo del Cacciatore Furtivo"] = {
1218905,
},
["Set: Armatura del Prescelto del Padre Celeste"] = {
1218906,
},
["Set: Maglia di Corvacciaio"] = {
1218907,
},
["Set: Scaglie di Maglia della Notte Famelica"] = {
1218908,
},
["Set: Piastre Valorose Onorforgiate"] = {
1218909,
},
["Set: Tenuta da Battaglia Forgiata nel Sangue"] = {
1218910,
},
["Set: Vilpiastre Forgiate dalla Notte"] = {
1218911,
},
["Set: Vesti Verdeggianti dell'Incisione Onirica"] = {
1218912,
},
["Set: Vesti Fiammeggianti dell'Incisione Onirica"] = {
1218913,
},
["Set: Paramenti del Guardasogni"] = {
1218914,
},
["Set: Paramenti del Cercasogni"] = {
1218915,
},
["Set: Vesti della Runa Notturna"] = {
1218916,
},
["Set: Vesti della Runa Terrena"] = {
1218917,
},
["Set: Vesti della Runa Celeste"] = {
1218918,
},
["Set: Protezioni Cicatriziali Dorate del Carnefice"] = {
1218919,
},
["Set: Protezioni Cicatriziali Argentate del Carnefice"] = {
1218920,
},
["Set: Tenuta Feroce del Vilsangue"] = {
1218921,
},
["Set: Abiti da Battaglia dell'Incursore Marino"] = {
1218922,
},
["Set: Abiti da Battaglia dell'Incursore delle Radure"] = {
1218923,
},
["Set: Brigantina Celeste"] = {
1218926,
},
["Set: Brigantina Marina"] = {
1218928,
},
["Set: Scaglie da Guerra dello Jarl"] = {
1218929,
},
["Set: Kit del Cacciatore di Drachi di Smeraldo"] = {
1218930,
},
["Set: Kit del Cacciatore di Drachi di Rubino"] = {
1218931,
},
["Set: Scaglie Vilmarchiate"] = {
1218932,
},
["Set: Maglia Runica Solare"] = {
1218933,
},
["Set: Scaglie di Drago di Granvetta"] = {
1218934,
},
["Set: Scaglie di Drago del Bosconirico"] = {
1218935,
},
["Set: Scaglie di Drago dello Spaccaterra"] = {
1218936,
},
["Set: Scaglie di Drago del Verme Fiammante"] = {
1218937,
},
["Set: Corna da Battaglia dello Jarl"] = {
1218939,
},
["Set: Imbracatura da Guerra del Campione delle Tempeste"] = {
1218940,
},
["Set: Imbracatura da Guerra delle Val'kyr"] = {
1218941,
},
["Set: Guardapiastre di Smeraldo del Difensore del Sogno"] = {
1218942,
},
["Set: Piastre Alate del Campione di Valhalas"] = {
1218943,
},
["Set: Armatura Flagellademoni di Argus"] = {
1218944,
},
["Set: Pelli Stigie"] = {
1218945,
},
["Set: Paramenti del Sacrificio di Eredath"] = {
1218946,
},
["Set: Tenuta da Battaglia Dorata della Guardia degli Antoran"] = {
1218947,
},
["Set: Retaggio dei Draenei Forgialuce - Oro Sacro"] = {
1218949,
},
["Set: Retaggio dei Draenei Forgialuce - Ologemma"] = {
1218950,
},
["Set: Retaggio dei Draenei Forgialuce - Vendetta Cremisi"] = {
1218951,
},
["Set: Retaggio degli Shal'dorei - Rosso Vinaccia"] = {
1218952,
},
["Set: Vessillo dell'Oratore Runico di Hrydshal"] = {
1218953,
},
["Set: Divisa della Vallata della Mezzaluna"] = {
1218954,
},
["Set: Vesti Regali Porpora"] = {
1218955,
},
["Set: Vessillo dello Studioso di Linee di Faglia"] = {
1218956,
},
["Set: Pelli di Alto Monte"] = {
1218957,
},
["Set: Cuoio di Haustvelt"] = {
1218958,
},
["Set: Paramenti di Pelle di Zibellino"] = {
1218959,
},
["Set: Kit del Predatore di Llothien"] = {
1218960,
},
["Set: Tenuta Feroce delle Spine del Terrore"] = {
1218961,
},
["Set: Scaglie dell'Eternità Rimembrata"] = {
1218962,
},
["Set: Armatura Laminata Tempestosa"] = {
1218963,
},
["Set: Scaglie Fluviali di Alto Monte"] = {
1218964,
},
["Set: Guardie d'Ossa del Culmine del Tuono"] = {
1218965,
},
["Set: Rifiniture del Laureato di Nar'thalas"] = {
1218966,
},
["Set: Tenuta da Battaglia di Kal'delar"] = {
1218967,
},
["Set: Vessillo Lugubre dei Vrykul"] = {
1218968,
},
["Set: Stoffa del Cantarovina"] = {
1218969,
},
["Set: Cuoio del Custode di Arinor"] = {
1218970,
},
["Set: Maglia del Discepolo di Oronaar"] = {
1218971,
},
["Set: Piastre della Guardia del Pretorio"] = {
1218972,
},
["Set: Vessillo del Sacerdozio Spezzato"] = {
1218973,
},
["Set: Cuoio della Rovina Lunare"] = {
1218974,
},
["Set: Tenuta Feroce dello Spezzasacrari"] = {
1218975,
},
["Set: Tenuta da Guerra della Luna Spezzata"] = {
1218976,
},
["Set: Sete Stigie"] = {
1218977,
},
["Set: Tenuta da Battaglia dei Garothi"] = {
1218978,
},
["Infangamento"] = {
1219102,
},
["Folgoratore di Gigascossa"] = {
1219103,
},
["Medicottero dei Micciascura"] = {
1220488,
1220605,
},
["Flagello degli Aspetti"] = {
1219265,
},
["Ultima Spiaggia del Pattumante"] = {
1219294,
1219296,
},
["Raccolta Camino di Pietra Lavorata Adornato"] = {
1219380,
},
["Add Decor 81 To Storage"] = {
1219381,
},
["Add Decor 386 To Storage"] = {
1219437,
},
["Frumpy Zampamolle"] = {
1219626,
},
["Punch \"Ignifugo\""] = {
1219656,
},
["Soda \"Elettrifuga\""] = {
1219665,
},
["Caprone Cavalcabile Nero Maculato"] = {
1219705,
},
["Raccolta Muro Stretto Interno di Orgrimmar"] = {
1220524,
},
["Raccolta Passaggio Interno di Orgrimmar"] = {
1220525,
},
["Raccolta Muro Interno di Orgrimmar"] = {
1220526,
},
["Raccolta Pilastro Interno Rotondo di Orgrimmar"] = {
1220575,
},
["Raccolta Pilastro Interno Quadrato di Orgrimmar"] = {
1220576,
},
["Raccolta Pilastro Interno di Roccavento"] = {
1220599,
},
["Raccolta Muro Stretto Interno di Roccavento"] = {
1220600,
},
["Raccolta Muro Interno di Roccavento"] = {
1220601,
},
["Raccolta Passaggio Interno di Roccavento"] = {
1220603,
},
["Lattina di Potenziamenti"] = {
1220620,
},
["Bottiglia dell'Invisibilità"] = {
1220621,
},
["Fiala della Guarigione"] = {
1220625,
},
["11.1.5 Repeatable Event - Dastardly Duos - Potion - Goblet"] = {
1220629,
},
["Scansione Identità"] = {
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
["Pietra del Ritorno Esplosiva"] = {
1220729,
},
["Rivivificazione Misteriosa"] = {
1220736,
},
["Torq Tascabile"] = {
1220759,
},
["Motorendo Tascabile"] = {
1220768,
},
["Quota del Ritrovatore"] = {
1220833,
1220837,
1220838,
1220839,
},
["Deflagranchio"] = {
1220834,
},
["Reindirizzatore delle Condutture del Gallagio"] = {
1220840,
},
["Conflagrazione Misteriosa"] = {
1220872,
},
["Shock Sistemico Misterioso"] = {
1220895,
},
["Add Decor 562 To Storage"] = {
1220986,
},
["Pietraboom dello Scommettitore del Gallagio"] = {
1220989,
},
["Vincolagelo Misterioso"] = {
1220992,
},
["Schegge Tremanti Misteriose"] = {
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
["Lacca Stimata del Conquistatore"] = {
1221088,
},
["Smalto Stimato del Conquistatore"] = {
1221091,
},
["K'arroc Risplendente"] = {
1221132,
},
["Fango Rituale Risonante"] = {
1221145,
},
["Prototipo A.S.M.R."] = {
1221155,
},
["Fonte di Saggezza Misteriosa"] = {
1221184,
},
["Equipaggiamento di Sicurezza per Zo'kita"] = {
1221202,
},
["Encomio dei Fili Recisi"] = {
1221237,
1238127,
1259728,
},
["Set: Più Intelligente della Città"] = {
1221358,
},
["Cassa di Rifornimenti di Cavafonda"] = {
1221382,
},
["Sensazione di Fortuna"] = {
1221429,
1243749,
},
["Set: Più Furbo della Città"] = {
1221443,
},
["Set: Più Creativo della Città"] = {
1221444,
},
["Set: Più Forte della Città"] = {
1221445,
},
["Lancia della Spira di Luce"] = {
1221696,
1221748,
},
["Segatronchi di Difesa Intraprendente"] = {
1221694,
},
["Completo del Procione Boschivo"] = {
1222040,
},
["Completo Boschivo del Lupo Grigio"] = {
1222041,
},
["Completo della Volpe Rapida"] = {
1222043,
},
["Completo della Volpe di Gilneas"] = {
1222045,
},
["Aliante Razzo Rinnovato"] = {
1222357,
},
["NUOVA Patata che Scotta dei Goblin"] = {
1222637,
},
["Postura da Combattimento a Mani Nude"] = {
1222727,
},
["Postura da Combattimento Armato"] = {
1222733,
},
["Postura da Combattimento Magico"] = {
1222740,
},
["Postura da Combattimento Corpo a Corpo"] = {
1222744,
},
["Contatore Punteggio"] = {
1222751,
},
["Rimozione Punto"] = {
1222754,
},
["Aggiunta Punto"] = {
1222757,
},
["Panino Usa e Getta"] = {
1222833,
},
["Griglia Monouso"] = {
1222834,
},
["Polpetta Usa e Getta"] = {
1222835,
},
["Cassa di Cavafonda"] = {
1222837,
},
["Boccale di Cocktail all'Ananas Collezionabile"] = {
1222839,
},
["Asporto Smangiucchiato"] = {
1222840,
},
["Galleggiante Razzo in Edizione Limitata"] = {
1222880,
},
["Galleggiante Calice di Bibita Artigianale"] = {
1222884,
},
["Galleggiante di Filetto Biologico"] = {
1222888,
},
["Bottino del Mare"] = {
1227082,
},
["Sogni di Freya"] = {
1222954,
},
["Sfrecciarazzi di Mimiron"] = {
1222955,
},
["Pascal il Cucciolo Meraviglia"] = {
1222968,
},
["Visualizzatore Ottico Sintonizzato sui Parassiti"] = {
1222969,
},
["Set: Collezione di Triplo Malto"] = {
1223019,
},
["Carta Fedeltà del Gallagio"] = {
1223041,
},
["Terrore delle Distese"] = {
1223187,
},
["Terrore della Notte"] = {
1223191,
},
["Semina del Seme di Mezzanotte"] = {
1223244,
},
["Offerta Arma"] = {
1223258,
},
["Trattato sulla Saggezza del Concilio"] = {
1223471,
},
["Dislocatore di Precisione XL \"Innocuo\""] = {
1223510,
},
["Vilpietra"] = {
1223534,
},
["Contaminante di Vuotovitreo"] = {
1223542,
},
["Agente Legante"] = {
1223543,
},
["Becher Profetico"] = {
1223544,
},
["Offerta Setosa"] = {
1223545,
},
["Marchio Maledetto Anelante"] = {
1223546,
},
["Quadro Raffinato"] = {
1223555,
},
["Pugnale Fermacuore"] = {
1223563,
},
["Uovo di Vildragone"] = {
1223569,
},
["Dente di Skrog"] = {
1223600,
},
["Evocazioni della Luce"] = {
1227749,
},
["Convocazione"] = {
1223627,
},
["Tomo Benedetto dell'Abate"] = {
1223886,
},
["Tomo Benedetto dello Zelota"] = {
1223899,
},
["Tomo Benedetto del Crociato"] = {
1223902,
},
["Tomo Benedetto del Chierico"] = {
1223904,
},
["Devoto"] = {
1223952,
},
["Acqua sul Serpente Inaridito"] = {
1223969,
},
["Set: Piastre del Razziascarti"] = {
1224030,
},
["Set: Armamenti della Genia Esplosiva"] = {
1224035,
},
["Set: Dotazione Nitrorivestita"] = {
1224038,
},
["Set: Imbracatura a Iniezione Nociva"] = {
1224040,
},
["Arsenale: Armamenti di Cavafonda"] = {
1224041,
},
["Sfioramana delle Scorribande"] = {
1224048,
},
["Glifo - Strige"] = {
1234336,
1234338,
},
["Set: Collezione Distorta dallo Sha di Triplo Malto"] = {
1224080,
},
["Cote Rifulgente"] = {
1224328,
1224331,
},
["Pietra da Contrappeso Rifulgente"] = {
1224332,
1224333,
},
["Pietra Tagliente Rifulgente"] = {
1224334,
1224335,
},
["Martello per Riparazioni Rifulgente"] = {
1224338,
},
["Pacificazione Serpenti Agitati"] = {
1224356,
},
["Taglio della Lama Maledetta"] = {
1224456,
},
["Scossa Sismica dell'Ombra"] = {
1224457,
},
["Egida del Camminatore dell'Ombra"] = {
1224459,
},
["Uno dei Devoti"] = {
1234212,
},
["Tictoc l'Orocker Spaniel"] = {
1224569,
},
["Semina del Seme Resiliente Luminoso"] = {
1224738,
},
["Semina del Seme Resiliente Primordiale"] = {
1224758,
},
["Semina del Seme Resiliente Selvaggio"] = {
1224759,
},
["Collana del Devoto"] = {
1224775,
},
["Approvazione di Faol"] = {
1224826,
},
["Frammento Toccato dal Vuoto"] = {
1224856,
1224917,
},
["Sigillo dello Spezzanime"] = {
1224870,
},
["Ricettacolo del Ministro di Arathor"] = {
1224902,
},
["Runa Inferiore della Devastazione del Crepuscolo"] = {
1225074,
},
["Estratto Malefico"] = {
1225126,
},
["Estratto sulle Evocazioni Oscure"] = {
1225232,
},
["Estratto sui Rituali Sacrificali"] = {
1225233,
},
["Estratto sulla Morte Profetica"] = {
1225234,
},
["Tenuta Feroce di Fiammafredda"] = {
1225236,
},
["Completo di Smeraldo della Lava"] = {
1225238,
},
["Tenuta da Battaglia della Lava"] = {
1225239,
},
["Completo di Citrino della Lava"] = {
1225242,
},
["Saggiola della Distorsione"] = {
1235207,
},
["Fishing Journal - Looted - Learn - Entry"] = {
1225292,
},
["Apertura Statuto del Vicinato"] = {
1225512,
},
["11.2 Renown - Delves - Purchasable Rare Delve Key - 1"] = {
1225596,
},
["Energia della Fioritura di Luce"] = {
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
["Pozione dell'Invulnerabilità"] = {
1225843,
},
["Runa Superiore del Vuoto Riecheggiante"] = {
1225873,
},
["Esca Maestosa di Cantoeterno"] = {
1226226,
},
["Esca Maestosa di Zul'aman"] = {
1226227,
},
["Esca Maestosa di Harandar"] = {
1226228,
},
["Esca Maestosa della Tempesta del Vuoto"] = {
1226229,
},
["Esca per Bestie Superba"] = {
1226230,
},
["Orologio Arcano"] = {
1226081,
},
["Cronocorsaro"] = {
1226144,
},
["Esca per Loa della Fortuna"] = {
1226157,
1237964,
},
["Protezione del Pescatore Amani"] = {
1226159,
1237919,
},
["Esca per Cacciatrice del Sangue"] = {
1235486,
1237974,
},
["Esca per Polpo Minaccioso"] = {
1226161,
1237965,
},
["Assortimento dei Quel'dorei"] = {
1259657,
},
["Banchetto Fiorente"] = {
1259656,
},
["Celebrazione di Harandar"] = {
1259658,
},
["Tè di Argentemo"] = {
1226194,
},
["Battle for Azeroth Timewalking Marker"] = {
1226276,
},
["Cucciolo Divorante"] = {
1226298,
},
["Thrrrdgl"] = {
1226305,
},
["Encomio dell'Ordine delle Braci"] = {
1226352,
},
["Encomio dell'Ammiragliato dei Marefiero"] = {
1226353,
},
["Encomio dei Destatempesta"] = {
1226356,
},
["Encomio della VII Legione"] = {
1226361,
},
["Encomio degli Ankoan Lamaonda"] = {
1226379,
},
["Encomio della Spedizione di Talanji"] = {
1226390,
},
["Encomio dei Voldunai"] = {
1226391,
},
["Encomio della Brigata dell'Onore"] = {
1226392,
},
["Encomio dell'Impero degli Zandalari"] = {
1226399,
},
["Encomio dei Liberti"] = {
1226400,
},
["Encomio dei Campioni di Azeroth"] = {
1226403,
},
["Encomio dei Cercatori Tortolliani"] = {
1226405,
},
["Encomio della Resistenza di Bullonaccio"] = {
1226410,
},
["Ada la Più Cucciola"] = {
1226412,
},
["Encomio della Coalizione di Uldum"] = {
1226419,
},
["Lince Imperiale Radiosa"] = {
1226421,
},
["Raccolta Cassa del Magazzino Benedetta dalla Luna"] = {
1226470,
},
["Add Decor 674 To Storage"] = {
1226471,
},
["Raccolta Paravento Cenariano"] = {
1226472,
},
["Raccolta Letto di Val'sharah Pregiato"] = {
1226473,
},
["Raccolta Tappeto Rettangolare Cenariano"] = {
1226474,
},
["[DNT] [AUTOGEN] Collect Cenarion Round Rug - do not use - new asset"] = {
1226475,
},
["Raccolta Scrivania dei Kaldorei"] = {
1226476,
},
["Ricciospino Primaverile"] = {
1226511,
},
["Viandante Boschivo Incantato"] = {
1226531,
},
["Ricciospino Invernale"] = {
1226532,
},
["Ricciospino Autunnale"] = {
1226533,
},
["Cormera di Fiammafredda"] = {
1226740,
},
["Weechi"] = {
1226743,
},
["Tomo Benedetto"] = {
1226749,
},
["Grancorvo del Profeta"] = {
1226760,
},
["Rottura Scheggia di Chiarolegno"] = {
1226825,
},
["Cormera Vilnata"] = {
1226851,
},
["Cormera Fusa"] = {
1226855,
},
["Cormera della Lava"] = {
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
["Raccolta Telescopio del Reliquiario"] = {
1226898,
},
["Signor Mans"] = {
1226942,
},
["Grancorvo dell'Arcimago"] = {
1226983,
},
["Stendardo Ignobile"] = {
1227030,
},
["Podio del Vincitore"] = {
1227063,
},
["Birbante Peperina"] = {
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
["Raccolta Lampadario in Ferro Battuto"] = {
1227187,
},
["Alfiere di Sa'bak"] = {
1227192,
},
["Runa Superiore delle Stelle Infinite"] = {
1227206,
},
["Benedetto di Sa'bak"] = {
1227251,
},
["Runa Superiore della Ferita Zampillante"] = {
1227288,
},
["Runa Superiore dell'Appendice Distorta"] = {
1227294,
},
["Runa Superiore del Rituale del Vuoto"] = {
1227311,
},
["Stendardo della Radiosità della Fiamma"] = {
1227383,
},
["Evocazione: Orfano di Khaz Algar"] = {
1227498,
},
["Tentacolo di Dubbia Origine"] = {
1227612,
},
["Dissolvitore dell'Ombra"] = {
1227652,
},
["Add Decor 744 To Storage"] = {
1227716,
},
["Riforgiatura della Maschera della Nemesi"] = {
1227781,
},
["Raccolta Tazza di Legno"] = {
1227826,
},
["Raccolta Miniera di Dornic e Tagliere di Formaggi"] = {
1227834,
},
["Raccolta Tomo Aperto del Nichilismo del Crepuscolo"] = {
1227842,
},
["Raccolta Tomo del Nichilismo del Crepuscolo"] = {
1227844,
},
["Raccolta Amorino dell'Incontinental Ben Illuminato"] = {
1227997,
},
["Raccolta Divano dell'Incontinental Ben Illuminato"] = {
1227998,
},
["Corno da Guerra Runico"] = {
1228128,
},
["Campana Antica dei Rintocchi Perpetui"] = {
1228183,
},
["Campana Maledetta dei Rintocchi Infiniti"] = {
1228200,
},
["Set: Completo del Foriero dello Spirito"] = {
1228299,
},
["Set: Completo del Foriero dell'Anima"] = {
1228320,
},
["Set: Completo della Runa dello Spirito"] = {
1228323,
},
["Set: Completo della Runa dell'Anima"] = {
1228326,
},
["Arsenale: Collezione Toccata dallo Spirito"] = {
1228332,
},
["Arsenale: Collezione Toccata dall'Anima"] = {
1228334,
},
["Fibra Energizzante Pura"] = {
1228338,
},
["Fibra Precisa Pura"] = {
1228342,
},
["Fibra Agile Pura"] = {
1228343,
},
["Fibra Cronomantica Pura"] = {
1228344,
},
["Lince Sfregiata dal Vuoto"] = {
1228865,
},
["Imbottitura di Seta del Fuoco Solare"] = {
1228960,
1241711,
},
["Imbottitura di Tramarcana"] = {
1228961,
1283697,
},
["Tuta da Alchimista dell'Artigiano Elegante"] = {
1228962,
},
["Cappello da Cuoco dell'Artigiano Elegante"] = {
1228963,
},
["Cappello da Incantatore dell'Artigiano Elegante"] = {
1228964,
},
["Cappello da Pesca dell'Artigiano Elegante"] = {
1228965,
},
["Cappello da Erbalista dell'Artigiano Elegante"] = {
1228966,
},
["Tonaca da Sarto dell'Artigiano Elegante"] = {
1228967,
},
["Ornamento Magico di Seta del Fuoco Solare"] = {
1228974,
1229437,
1229442,
},
["Ornamento Magico di Tramarcana"] = {
1228975,
1229453,
1229454,
},
["Ornamento Magico di Lino Brillante"] = {
1229456,
1229457,
},
["Fascia del Fuoco Solare"] = {
1228987,
1241503,
},
["Fascione di Tramarcana"] = {
1228988,
1241529,
},
["Fasce di Stoffa del Concorrente Thalassiano"] = {
1228989,
},
["Mantello di Stoffa del Concorrente Thalassiano"] = {
1228990,
},
["Guanti di Stoffa del Concorrente Thalassiano"] = {
1228991,
},
["Cappuccio di Stoffa del Concorrente Thalassiano"] = {
1228992,
},
["Gambiere di Stoffa del Concorrente Thalassiano"] = {
1228993,
},
["Fascia di Stoffa del Concorrente Thalassiano"] = {
1228994,
},
["Spalletti di Stoffa del Concorrente Thalassiano"] = {
1228995,
},
["Stivaletti di Stoffa del Concorrente Thalassiano"] = {
1228996,
},
["Tunica di Stoffa del Concorrente Thalassiano"] = {
1228997,
},
["Tende di Lunargenta"] = {
1229000,
},
["Tappeto di Telogrus Lussuoso"] = {
1229001,
},
["Cuscino da Salotto Lussuoso di Lunargenta"] = {
1229002,
},
["Letto di Lunargenta Morbido"] = {
1229003,
},
["Raccolta Tappeto Rotondo dei Reietti"] = {
1229067,
},
["Vilpipistrello Guardia del Sangue"] = {
1229264,
},
["Vilpipistrello Cacciatore del Sangue"] = {
1229276,
},
["Vilpipistrello Rianimato"] = {
1229278,
},
["Vilpipistrello della Piaga Cinerea"] = {
1229283,
},
["Vilpipistrello Dimenticato"] = {
1229286,
},
["Vilpipistrello Miserabile"] = {
1229288,
},
["Lince Corriera"] = {
1229295,
},
["Ghiottolo"] = {
1229381,
},
["Bocconcino"] = {
1229382,
},
["Spada del Concorrente Thalassiano"] = {
1229630,
},
["Granspada del Concorrente Thalassiano"] = {
1229631,
},
["Spiedo del Concorrente Thalassiano"] = {
1229632,
},
["Spezzaossa del Concorrente Thalassiano"] = {
1229633,
},
["Baluardo del Concorrente Thalassiano"] = {
1229634,
},
["Maxim del Concorrente Thalassiano"] = {
1229635,
},
["Coltello del Concorrente Thalassiano"] = {
1229636,
},
["Piccone del Concorrente Thalassiano"] = {
1229637,
},
["Bracciali Foderati a Piastre del Concorrente Thalassiano"] = {
1229638,
},
["Cintura Foderata a Piastre del Concorrente Thalassiano"] = {
1229639,
},
["Paraspalle a Piastre del Concorrente Thalassiano"] = {
1229640,
},
["Elmo a Piastre del Concorrente Thalassiano"] = {
1229641,
},
["Guanti Lunghi a Piastre del Concorrente Thalassiano"] = {
1229642,
},
["Calzari a Piastre del Concorrente Thalassiano"] = {
1229643,
},
["Gambiere Rinforzate a Piastre del Concorrente Thalassiano"] = {
1229644,
},
["Pettorale Corazzato a Piastre del Concorrente Thalassiano"] = {
1229645,
},
["Commiato del Magistro"] = {
1229647,
},
["Spadone da Guerra del Cavaliere del Sangue"] = {
1229648,
},
["Artiglio Forgiato dalla Fioritura"] = {
1229649,
},
["Coltello Rituale del Magistro"] = {
1229650,
},
["Spada di Mana del Magistro"] = {
1229651,
},
["Pietà del Cavaliere del Sangue"] = {
1229652,
},
["Impeto del Cavaliere del Sangue"] = {
1229653,
},
["Mannaia del Magistro"] = {
1229654,
},
["Grandascia Forgiata dalla Fioritura"] = {
1229655,
},
["Ruota della Fiammavuota"] = {
1229679,
},
["Sedile di Pelle di Cinghiale del Mortociclo"] = {
1229680,
},
["Manubrio con Teschi e Falci"] = {
1229682,
},
["Cristallo del Vuoto Pulsante"] = {
1229690,
},
["Motore a Quattro Cilindri in Linea Forgiato dal Vuoto"] = {
1229691,
},
["Sistema di Scarico del Mortociclo"] = {
1229702,
},
["Occhiali di Stoffa del Concorrente Thalassiano"] = {
1229908,
},
["Ottiche di Cuoio del Concorrente Thalassiano"] = {
1229909,
},
["Visiera di Maglia del Concorrente Thalassiano"] = {
1229910,
},
["Cimiero a Piastre del Concorrente Thalassiano"] = {
1229911,
},
["Polsiere di Stoffa del Concorrente Thalassiano"] = {
1229912,
},
["Fasce di Cuoio del Concorrente Thalassiano"] = {
1229913,
},
["Vincoli di Maglia del Concorrente Thalassiano"] = {
1229914,
},
["Manette a Piastre del Concorrente Thalassiano"] = {
1229915,
},
["Portachiavi Fortunato"] = {
1246298,
1246299,
},
["Inneschi Cinetici da Caviglia"] = {
1246302,
1246308,
},
["SSSHHH, Cucciolo Imperturbabile"] = {
1259648,
},
["B1P, il Bruciatore d'Anime"] = {
1246309,
},
["Vincolo d'Anima d'Emergenza"] = {
1259644,
1259646,
},
["Missiva della Destrezza Thalassiana"] = {
1230043,
},
["Missiva della Percezione Thalassiana"] = {
1230044,
},
["Missiva della Precisione Thalassiana"] = {
1230045,
},
["Missiva della Velocità di Creazione Thalassiana"] = {
1230046,
},
["Missiva della Creazione Multipla Thalassiana"] = {
1230047,
},
["Missiva della Parsimonia Thalassiana"] = {
1230048,
},
["Missiva dell'Ingegno Thalassiana"] = {
1230049,
},
["Runa Vantus - Radiosità"] = {
1276340,
1276471,
},
["Contratto - Corte di Lunargenta"] = {
1230051,
1241690,
1241691,
},
["Contratto - Tribù Amani"] = {
1230052,
1241981,
1241984,
},
["Contratto - Hara'ti"] = {
1230053,
1241982,
1241985,
},
["Contratto - Singolarità"] = {
1230054,
1241983,
1241986,
},
["Lampada del Concorrente Thalassiano"] = {
1230064,
},
["Bastone del Concorrente Thalassiano"] = {
1230065,
},
["Pilastro del Concorrente Thalassiano"] = {
1230066,
},
["Emblema del Concorrente Thalassiano"] = {
1230067,
},
["Fregio dell'Alacrità del Concorrente Thalassiano"] = {
1230068,
},
["Medaglione del Concorrente Thalassiano"] = {
1230069,
},
["Ottenimento Misurazione: Più Combattivo"] = {
1230131,
},
["Ottenimento Misurazione: Sessione di Sopravvivenza Più Lunga"] = {
1230133,
},
["Ottenimento Misurazione: Tempo Più Lungo Sotto i Riflettori"] = {
1230134,
},
["Ottenimento Misurazione: Più Metri Percorsi"] = {
1230135,
},
["Ottenimento Misurazione: Combattivo"] = {
1230136,
},
["Ottenimento Misurazione: Durata Sessione di Sopravvivenza Attuale"] = {
1230138,
},
["Ottenimento Misurazione: Tempo Sotto i Riflettori"] = {
1230139,
},
["Ottenimento Misurazione: Metri Percorsi Ultima Partita"] = {
1230140,
},
["Catene d'Anima dell'Osservatore"] = {
1230281,
1230285,
1231065,
},
["Diamante di Cantoeterno Potente"] = {
1230470,
},
["Diamante di Cantoeterno Tellurico"] = {
1230471,
},
["Diamante di Cantoeterno Stoico"] = {
1230472,
},
["Diamante di Cantoeterno Indecifrabile"] = {
1230473,
},
["Iride Focalizzante Prismatica"] = {
1230477,
1251906,
},
["Bandoliera di Gemme Stabilizzante"] = {
1230478,
1251905,
},
["Vera degli Adoratori dei Loa"] = {
1230479,
1251904,
},
["Anello con Sigillo delle Benedizioni Azerothiane"] = {
1230487,
1251902,
},
["Collare di Fenice Thalassiano"] = {
1230488,
1251815,
},
["Cristallo dell'Incantatore dei Sin'dorei"] = {
1230495,
},
["Lenti d'Ingrandimento dell'Orefice dei Sin'dorei"] = {
1230496,
},
["Lente d'Ingrandimento per Destrimani Migliorata"] = {
1230497,
},
["Occhiali del Runografo dei Sin'dorei"] = {
1230498,
},
["Calice del Monologante"] = {
1235258,
},
["Eliotropio Determinato"] = {
1230500,
},
["Eliotropio Cognitivo"] = {
1230501,
},
["Eliotropio Resistente"] = {
1230502,
},
["Anello con Sigillo del Concorrente Thalassiano"] = {
1230503,
},
["Amuleto del Concorrente Thalassiano"] = {
1230504,
},
["Affilatino"] = {
1230550,
},
["Pacchetto di Emblemi Eterei Runici"] = {
1230660,
},
["Borsa di Emblemi Eterei Intagliati"] = {
1230662,
},
["Borsello di Emblemi Eterei Logori"] = {
1230663,
},
["Aggregato Glorioso di Emblemi Eterei Dorati"] = {
1230665,
},
["Pacchetto Celebrativo di Emblemi Eterei Runici"] = {
1230667,
},
["Borsa Trionfale di Emblemi Eterei Intagliati"] = {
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
["Scarpe Veloci della Traversa degli Intrighi"] = {
1230766,
1237362,
},
["Palizzata del Cavalier Comandante"] = {
1230767,
1237608,
},
["Pugnale ad Amo della Traversa degli Intrighi"] = {
1230768,
1250529,
},
["Martello del Fabbro di Forgiasole"] = {
1230769,
},
["Conservazione della Luce"] = {
1235568,
},
["Pozione dell'Avventatezza"] = {
1230859,
1236994,
},
["Fiasca dell'Abbandono Selvaggio"] = {
1236998,
},
["Pozione dei Sogni Divorati"] = {
1239479,
},
["Pozione del Fanatismo"] = {
1238443,
},
["Estratto degli Amani"] = {
1230864,
1263074,
},
["Pozione di Mana Lucefusa"] = {
1236648,
},
["Pozione di Cura di Lunargenta"] = {
1234768,
},
["Potenziale della Luce"] = {
1236616,
},
["Fiala della Precisione degli Haranir"] = {
1236767,
},
["Fiala d'Ingegno degli Haranir"] = {
1239755,
},
["Fiala della Percezione degli Haranir"] = {
1230873,
1236763,
},
["Tonico della Resistenza Thalassiana"] = {
1235057,
},
["Tonico dei Magistri"] = {
1235108,
},
["Tonico dei Cavalieri del Sangue"] = {
1235110,
},
["Tonico del Sole Infranto"] = {
1235111,
},
["Tonico Malvagio dell'Onore Thalassiano"] = {
1230883,
1239355,
},
["Pietra Alchemica del Magistro"] = {
1280591,
},
["Raccolta Barile di Elodor"] = {
1230952,
},
["Raccolta Cassa Argussiana"] = {
1230953,
},
["Raccolta Tappeto Rettangolare di Lordaeron"] = {
1230972,
},
["Raccolta Braciere Chiodato dei Reietti"] = {
1230976,
},
["Raccolta Braciere Chiodato dei Reietti Grande"] = {
1230977,
},
["Offerta Giocattolo Artigianale"] = {
1231045,
},
["Esca per Divorastelle a Spirale"] = {
1231090,
},
["Batteria K'areshi Esaurita"] = {
1231099,
1231107,
},
["Zampasvelta"] = {
1231110,
},
["Manto di Mana Velato"] = {
1231217,
},
["Guardia di Mana Velata"] = {
1231220,
},
["Fotocamera S.E.L.F.I.E. Appropriata"] = {
1231357,
},
["Raccolta Sedia Foderata Elegante"] = {
1231527,
},
["Raccolta Poggiapiedi Foderato Elegante"] = {
1231528,
},
["Raccolta Cassettone di Legno Elegante"] = {
1231531,
},
["Raccolta Tavolino Elegante Piccolo"] = {
1231532,
},
["Raccolta Rastrelliera delle Armi Adornata"] = {
1231533,
},
["Raccolta Barile Elfico Elegante"] = {
1231534,
},
["Raccolta Cassa di Legno Elfica Aperta"] = {
1231536,
},
["[DNT] [AUTOGEN] Collect Open Elegant Elven Barrel - DO NOT USE - duplicate"] = {
1231537,
},
["Ammirate!"] = {
1269949,
},
["Giardino di Sabbia Reshi in Miniatura"] = {
1231665,
},
["Set: Fasciature dell'Oratore Runico"] = {
1231729,
},
["Set: Mantelli Tempestosi"] = {
1231730,
},
["Set: Cappe del Cacciatore della Legione"] = {
1231731,
},
["Set: Mantelli del Combattente Perduto"] = {
1231732,
},
["Set: Mantelli del Gladiatore Perduto"] = {
1231733,
},
["Set: Sudari di Azj'aqir"] = {
1231734,
},
["Set: Drappi di Pelliccia Druidici"] = {
1231735,
},
["Set: Sudari dei Dragoni della Morte Perduti"] = {
1231736,
},
["Set: Mantelli del Vilcombattente"] = {
1231737,
},
["Set: Mantelli del Gladiatore Pelleferrea"] = {
1231738,
},
["Set: Mantelli della Conoscenza Setosa"] = {
1231739,
},
["Set: Mantelli di Seta d'Eccellenza di Dalaran"] = {
1231740,
},
["Set: Drappi della Notte Famelica"] = {
1231741,
},
["Set: Drappi Sfarzosi degli Eredar"] = {
1231742,
},
["Set: Mantelli Flagellademoni di Argus"] = {
1231743,
},
["Set: Mantelli della Guardia degli Antoran"] = {
1231744,
},
["Set: Cappe da Battaglia degli Eredar"] = {
1231745,
},
["Set: Mantelli delle Cime Verdeggianti"] = {
1231746,
},
["Chiave del Potere Frammentata"] = {
1231856,
},
["Raccolta Tappeto da Sala di Roccavento"] = {
1231895,
},
["Arsenale: Armi da Bambini della Guardia di Roccavento"] = {
1231936,
},
["Arsenale: Armi da Bambini della Guardia di Orgrimmar"] = {
1231938,
},
["Xy'bucha Slegata"] = {
1231999,
},
["Nastro Preferito di Chowdar"] = {
1232024,
},
["Completo Antiburrasca"] = {
1232072,
},
["Completo Bardato della Nebbia"] = {
1232075,
},
["Completo da Pioggia"] = {
1232081,
},
["Completo Impermeabile"] = {
1232085,
},
["Guardaspalle del Primo Satiro"] = {
1232194,
},
["Importazioni del Commercio dell'Ombra"] = {
1232229,
},
["Ritorsione Temporale"] = {
1234418,
1234419,
1234420,
1234421,
},
["Set: Tuta di Mezzanotte"] = {
1232362,
},
["Set: Tuta Azzurra"] = {
1232368,
},
["Set: Tuta Color Seppia"] = {
1232370,
},
["Set: Tuta Erbosa"] = {
1232371,
},
["Set: Tuta Nebulosa"] = {
1232372,
},
["Set: Tuta Profonda"] = {
1232373,
},
["Set: Tuta Mimetica"] = {
1232374,
},
["Set: Tuta Color Mattone"] = {
1232375,
},
["Set: Tuta Vivace"] = {
1232439,
},
["Set: Tuta Sbiadita"] = {
1232440,
},
["Set: Tuta Arancione"] = {
1232441,
},
["Set: Tuta Rosea"] = {
1232443,
},
["Set: Tuta Color Prugna"] = {
1232444,
},
["Set: Tuta Cremisi"] = {
1232445,
},
["Set: Tuta Viola"] = {
1232446,
},
["Set: Tuta Acquatica"] = {
1232447,
},
["Set: Tuta Nevosa"] = {
1232448,
},
["Set: Tuta Solare"] = {
1232449,
},
["Ricordo dell'Era"] = {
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
["Posizionamento Mongolfiera Festiva"] = {
1232535,
},
["Scialuppa di Mare Azzurra"] = {
1232666,
},
["Seta Vivente di Loom'ithar"] = {
1232719,
1232721,
},
["Comando del Re del Nexus"] = {
1232776,
},
["Forgia Rituale di Araz"] = {
1232797,
1232802,
},
["[DNT] Loot Bronze Simulacrum"] = {
1232939,
},
["Purificazione della Brigata"] = {
1232960,
1232961,
},
["Trasporto Dadi e Bulloni"] = {
1233115,
},
["Illuminante Entropico"] = {
1233132,
},
["Tinozza Vincolata dalla Radice"] = {
1233133,
},
["Incensiere di Fumo Solare"] = {
1233135,
},
["Pietra del Varco"] = {
1233136,
},
["Conservanti degli Haranir"] = {
1233137,
},
["Fontana a Guglia di Lunargenta"] = {
1233138,
},
["Vessillo della Leggenda Astrale"] = {
1233142,
},
["Runa Superiore della Devastazione del Crepuscolo"] = {
1233223,
},
["Deposito Informazioni Sicure a Controllo Ottimale"] = {
1233262,
1233515,
1236137,
1236138,
},
["Runa Inferiore del Vuoto Riecheggiante"] = {
1233355,
},
["Runa Inferiore delle Stelle Infinite"] = {
1233375,
},
["Arcanucleo Eradicante"] = {
1233384,
},
["Runa Inferiore della Ferita Zampillante"] = {
1233385,
},
["Runa Inferiore dell'Appendice Distorta"] = {
1233392,
},
["Runa Inferiore del Rituale del Vuoto"] = {
1233394,
},
["K'arroc Ombrale"] = {
1233511,
},
["K'arroc Alalesta"] = {
1233516,
},
["K'arroc Lavanda"] = {
1233518,
},
["Creazione Equipaggiamento Essenziale"] = {
1233528,
},
["Strisciante del Vuoto di Rubino"] = {
1233546,
},
["Strisciante del Vuoto Acido"] = {
1233547,
},
["Prisma Fatuo Inflessibile"] = {
1233553,
1233556,
},
["Barry il Blu"] = {
1233559,
},
["Scistodorso Strano"] = {
1233561,
},
["Arco Etereo Fasico"] = {
1235082,
},
["[DNT] Equip Artifact"] = {
1233913,
},
["[DNT] Remix Artifact Weapon"] = {
1233922,
},
["Cascata Cremisi di Lana'thel"] = {
1233925,
},
["Raccolta Tappeto di Pelle d'Orso di Loch Modan"] = {
1234094,
},
["Raccolta Panca di Legno Robusta"] = {
1234097,
},
["Smascheramento Illusione"] = {
1248257,
},
["[DNT] Artifact Weapon"] = {
1263415,
},
["Fermezza degli Alto Monte"] = {
1234286,
1234433,
1234434,
1234435,
},
["Dragofalco Ala del Vuoto"] = {
1234303,
},
["Dragofalco Ala di Luce"] = {
1234305,
},
["Io Sono le Mie Cicatrici!"] = {
1234358,
1234359,
1234360,
1234361,
},
["Tocco di Malizia"] = {
1234363,
1234364,
1234365,
1234366,
},
["Mrrmgmrl Grmmlmglrg"] = {
1234411,
},
["Magie Instabili"] = {
1234413,
1234414,
1234415,
1234416,
},
["Anime Aquiline"] = {
1234428,
1234429,
1234430,
1234431,
},
["Varco Etereo Vincolato dal Mana"] = {
1234526,
},
["Mangiastelle Svincolato"] = {
1234573,
},
["Volasperanza"] = {
1234588,
},
["Volarovina"] = {
1234591,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Furniture_Bench01.m2 - DUPLICATE do not use"] = {
1234604,
},
["Raccolta Rastrelliera delle Armi Adornata da Terra"] = {
1234621,
},
["Raccolta Sedia degli Haranir Robusta"] = {
1234623,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Furniture_Chair01_SitMedium.m2"] = {
1234624,
},
["Raccolta Tappeto di Dazar'alor Rosso"] = {
1234634,
},
["[DNT] [AUTOGEN] Add Decor 1171 To Storage"] = {
1234637,
},
["Raccolta Lanterna di Cantoeterno Gemmata"] = {
1234639,
},
["Raccolta Tappeto di Dazar'alor Blu"] = {
1234646,
},
["Raccolta Rastrelliera delle Armi degli Zandalari"] = {
1234663,
},
["Pilone di Difesa Etereo"] = {
1238119,
},
["Frammenti del Cristallo Reshii"] = {
1234687,
},
["Sforzo dei Ren'dorei"] = {
1234710,
},
["Antenna Astrale"] = {
1234714,
},
["Strisciante del Vuoto Malvagio"] = {
1234820,
1234821,
},
["Ixthal il Piccolo Osservatore"] = {
1234822,
},
["Gran Destriero Raggelante della Banshee"] = {
1234859,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Structure_Fountain01.m2 - DUPLICATE do not use"] = {
1234882,
},
["Fortificazione Eterea"] = {
1234969,
},
["Grrloc Grandioso"] = {
1234971,
},
["Nucleo del Vuoto Adamantino"] = {
1234996,
},
["Schegge del Vuoto"] = {
1235136,
},
["1237974"] = {
1235169,
},
["Raccolta Tappeto da Pavimento Elfico Circolare"] = {
1235196,
},
["Raccolta Tappeto da Pavimento Elfico Rettangolare"] = {
1235197,
},
["Abbraccio della Vincolatrice d'Anime"] = {
1235218,
1235425,
},
["Filamento dell'Anomalia"] = {
1235221,
1235485,
},
["Amuleto dell'Ira Incessante"] = {
1235225,
},
["Sorpresa del Pacchetto dell'Avventuriero di Khaz Algar"] = {
1235243,
},
["Set: Completo Profetico del Grande Maestro"] = {
1235265,
},
["Grida di un Cielo Dimenticato"] = {
1235272,
},
["Set: Completo Profondo del Grande Maestro"] = {
1235277,
},
["Set: Completo Regale del Grande Maestro"] = {
1235280,
},
["Set: Completo Fumoso del Grande Maestro"] = {
1235282,
},
["Raccolta Ruota Idraulica dei Tauren"] = {
1235288,
},
["Bocciolo di Aquarius"] = {
1235333,
},
["Sigillo della Caccia Cosmica"] = {
1235360,
},
["Frusta Mistica di Naazindhri"] = {
1235387,
},
["Pupazzo di Neve Gioioso"] = {
1235401,
},
["Grazia Reshii"] = {
1235409,
1254904,
1254905,
1254906,
},
["Raccolta Tavolo Rettangolare di Cavafonda"] = {
1235431,
},
["Raccolta Scrivania Sfarzosa del Capo del Cartello"] = {
1235440,
},
["Raccolta Tappeto Zebrato"] = {
1235446,
},
["Raccolta Forziere di Legno Rinforzato"] = {
1235453,
},
["Raccolta Tappeto del Picco dei Tauren"] = {
1235454,
},
["Raccolta Tappeto dell'Altura degli Anziani"] = {
1235455,
},
["Raccolta Drappi di Lunargenta Legati a Sinistra"] = {
1235456,
},
["Raccolta Drappi di Lunargenta Legati a Destra"] = {
1235457,
},
["Bolla in Bocciolo"] = {
1235484,
},
["Nucleo del Divoratore"] = {
1235500,
},
["Aquila delle Nevi di Alto Monte"] = {
1235513,
},
["Raccolta Mulino a Vento dei Tauren"] = {
1235521,
},
["Proiettore Perfido"] = {
1235557,
1244636,
},
["Set: Collezione Piumata dell'Arcimago"] = {
1235693,
},
["Set: Collezione Piumata del Profeta"] = {
1235696,
},
["Raccolta Dormeuse Foderata Elegante"] = {
1235725,
},
["Spedizione delle Corse nel Tempo casuale (Legion)"] = {
1235756,
},
["Tavola Profonda del Grande Maestro"] = {
1235763,
},
["Pilone Eterico"] = {
1235780,
},
["Innesto d'Ombra"] = {
1250729,
},
["Tavola Regale del Grande Maestro"] = {
1235803,
},
["Tavola Fumosa del Grande Maestro"] = {
1235806,
},
["Gran Destriero Grottesco dei Reietti"] = {
1235817,
},
["Destriero della Banshee Lamentosa"] = {
1235819,
},
["Corsiero Maledetto dalla Fede"] = {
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
["Contratto - Concordato di K'aresh"] = {
1235985,
1235987,
1235988,
1236170,
},
["Incantamento Torso - Marchio di Nalorakk"] = {
1236054,
},
["Incantamento Elmo - Maleficio dell'Assorbimento"] = {
1236055,
},
["Incantamento Elmo - Maleficio dell'Assorbimento Potenziato"] = {
1236056,
},
["Incantamento Stivali - Destrezza della Lince"] = {
1236057,
},
["Incantamento Anello - Maestria degli Amani"] = {
1236058,
},
["Incantamento Anello - Occhi dell'Aquila"] = {
1236059,
},
["Incantamento Anello - Maestria di Zul'jin"] = {
1236060,
},
["Incantamento Spalle - Volo dell'Aquila"] = {
1236061,
},
["Incantamento Spalle - Rapidità di Akil'zon"] = {
1236062,
},
["Incantamento Attrezzo - Percezione degli Amani"] = {
1236063,
},
["Incantamento Attrezzo - Parsimonia degli Amani"] = {
1236064,
},
["Incantamento Arma - Forza di Halazzi"] = {
1236065,
},
["Incantamento Arma - Precisione di Jan'alai"] = {
1236066,
},
["Incantamento Arma - Rabbia del Berserker"] = {
1236067,
},
["Incantamento Torso - Marchio del Guardaradici"] = {
1236068,
},
["Incantamento Torso - Marchio dell'Anima del Mondo"] = {
1236069,
},
["Incantamento Elmo - Benedizione della Velocità"] = {
1236070,
},
["Incantamento Elmo - Benedizione della Velocità Potenziata"] = {
1236071,
},
["Incantamento Stivali - Radici di Shaladrassil"] = {
1236072,
},
["Incantamento Anello - Ira Naturale"] = {
1236073,
},
["Incantamento Anello - Furia della Natura"] = {
1236074,
},
["Incantamento Spalle - Grazia della Natura"] = {
1236075,
},
["Incantamento Spalle - Grazia di Amirdrassil"] = {
1236076,
},
["Incantamento Attrezzo - Precisione degli Haranir"] = {
1236077,
},
["Incantamento Attrezzo - Creazione Multipla degli Haranir"] = {
1236078,
},
["Incantamento Arma - Culla dell'Anima del Mondo"] = {
1236079,
},
["Incantamento Arma - Egida dell'Anima del Mondo"] = {
1236080,
},
["Incantamento Arma - Tenacia dell'Anima del Mondo"] = {
1236081,
},
["Incantamento Torso - Marchio del Magistro"] = {
1236082,
},
["Incantamento Elmo - Runa dell'Elusione"] = {
1236083,
},
["Incantamento Elmo - Runa dell'Elusione Potenziata"] = {
1236084,
},
["Incantamento Stivali - Caccia dei Lungopasso"] = {
1236085,
},
["Incantamento Anello - Celerità Thalassiana"] = {
1236086,
},
["Incantamento Anello - Versatilità Thalassiana"] = {
1236087,
},
["Incantamento Anello - Alacrità di Lunargenta"] = {
1236088,
},
["Incantamento Anello - Tenacia di Lunargenta"] = {
1236089,
},
["Incantamento Spalle - Recupero Thalassiano"] = {
1236090,
},
["Incantamento Spalle - Guarigione di Lunargenta"] = {
1236091,
},
["Incantamento Attrezzo - Destrezza dei Sin'dorei"] = {
1236092,
},
["Incantamento Attrezzo - Ingegno dei Ren'dorei"] = {
1236093,
},
["Incantamento Arma - Fiamme dei Sin'dorei"] = {
1236094,
},
["Incantamento Arma - Acutezza dei Ren'dorei"] = {
1236095,
},
["Incantamento Arma - Maestria Arcana"] = {
1236097,
},
["Ornamento Illusorio - Luce Fiorente"] = {
1236098,
1291455,
1291459,
},
["Ornamento Illusorio - Abbraccio della Natura"] = {
1236099,
1291464,
1291466,
},
["Ornamento Illusorio - Toccato dal Vuoto"] = {
1236100,
1291460,
1291465,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Storage_Rowboat01.m2"] = {
1236248,
},
["Raccolta Tavolo Elegante Rettangolare"] = {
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
["Serpente Saggio di Shaohao"] = {
1236262,
},
["Set: Completo dei Contrabbandieri Bracescura"] = {
1236309,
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
["Stile Gioioso - Haranir"] = {
1236464,
},
["Verga Runica di Torio Abbagliante"] = {
1236488,
},
["Olio di Fenice Thalassiano"] = {
1237006,
1237008,
},
["Olio dell'Alba"] = {
1237001,
1237002,
},
["Affinatura Incantata da Contrabbandiere"] = {
1236493,
1237003,
1237004,
},
["Raccolta Tavolo in Mandorlo Elegante"] = {
1236505,
},
["Ammantato nel Vuoto"] = {
1236551,
},
["Pozione del Rinvigorimento di Base"] = {
1236590,
},
["Mini R4D4R D3L T3S0R-0"] = {
1236623,
},
["Reliquia della Liberazione"] = {
1236645,
},
["Set: Completo dei Contrabbandieri Velerosse"] = {
1236651,
},
["Set: Collezione Raggelante della Banshee"] = {
1236660,
},
["Set: Collezione Grottesca dei Reietti"] = {
1236661,
},
["Set: Completo della Banshee Lamentosa"] = {
1236662,
},
["Set: Paramenti Maledetti dalla Fede"] = {
1236663,
},
["Set: Completo da Pescatore di Acquaferma"] = {
1236676,
},
["Potenziato dal Nucleo"] = {
1272071,
},
["Set: Completo da Vela della Flotta d'Oro"] = {
1236826,
},
["Scheda di Memoria del Deposito Informazioni Sicure a Controllo Ottimale"] = {
1236836,
},
["Raccolta Recinzione Orchesca"] = {
1236854,
},
["Raccolta Tavolo dell'Architetto di Rocciafredda"] = {
1236855,
},
["Raccolta Tavolo di Pianificazione del Signore della Guerra degli Orchi"] = {
1236856,
},
["Raccolta Banco da Lavoro dei Cantaguerra"] = {
1236857,
},
["Raccolta Barile Rinforzato Orchesco"] = {
1236858,
},
["Raccolta Barile di Vino"] = {
1236859,
},
["Raccolta Cassa per Spedizioni di Legno"] = {
1236860,
},
["Raccolta Cavallini Giocattolo per Giovani"] = {
1236861,
},
["Raccolta Sgabello del Taglialegna Orchesco"] = {
1236862,
},
["Raccolta Sgabello Rinforzato dei Lupi Bianchi"] = {
1236863,
},
["Raccolta Branda Orchesca"] = {
1236864,
},
["Raccolta Secchio da Lavoro del Peone"] = {
1236865,
},
["Raccolta Piastra del Cuoco di Zuldazar"] = {
1236866,
},
["Raccolta Mensola degli Zandalari"] = {
1236867,
},
["Set: Vesti del Mercante dello Zocalo"] = {
1236868,
},
["Runa Vantus - Manaforgia Omega"] = {
1236886,
1236887,
1236888,
1236908,
},
["Cucciolo di Zampalesta"] = {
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
["Raccolta Ricettacolo dell'Ossario Ululante"] = {
1237022,
},
["Raccolta Urna Spettrale Mistica di Griftah"] = {
1237023,
},
["Raccolta Urna degli Amani Dimenticata"] = {
1237024,
},
["Raccolta Urna Rituale degli Amani Rotta"] = {
1237025,
},
["Raccolta Urna dei Troll Purificata"] = {
1237028,
},
["Raccolta Urna Funeraria degli Amani Incrinata"] = {
1237029,
},
["Raccolta Urna Rituale degli Amani Rovinata"] = {
1237030,
},
["Raccolta Urna Rituale degli Amani Frantumata"] = {
1237031,
},
["Impostazione Mappa Chiave del Potere: Ecosfera Al'dani"] = {
1237145,
},
["Aggiunta Modificatore Chiave del Potere: Sabbie del Tempo"] = {
1237331,
},
["Cucciolo di Volpe di K'aresh - Arancione"] = {
1237372,
},
["Codaspina Veridiana"] = {
1237377,
},
["Codaspina Attaccabrighe"] = {
1237379,
},
["Deflettori del Camminatore della Traversa"] = {
1237486,
},
["Protezione del Camminatore della Traversa"] = {
1237487,
},
["Impugnature del Camminatore della Traversa"] = {
1237488,
},
["Laccio Intessuto di Malastoffa"] = {
1237489,
},
["Stivali di Cuoio del Concorrente Thalassiano"] = {
1237490,
},
["Corazza di Cuoio del Concorrente Thalassiano"] = {
1237491,
},
["Guanti di Cuoio del Concorrente Thalassiano"] = {
1237492,
},
["Maschera di Cuoio del Concorrente Thalassiano"] = {
1237493,
},
["Calzoni di Cuoio del Concorrente Thalassiano"] = {
1237494,
},
["Spalletti di Cuoio del Concorrente Thalassiano"] = {
1237495,
},
["Cintura di Cuoio del Concorrente Thalassiano"] = {
1237496,
},
["Bracciali Leggeri di Cuoio del Concorrente Thalassiano"] = {
1237497,
},
["Fasce Radicali dell'Albero del Mondo"] = {
1237498,
},
["Paramani del Generale dei Guardaboschi"] = {
1237515,
},
["Polsiere da Lancio dell'Ascia"] = {
1237516,
},
["Corazza Massiccia del Custode del Mondo"] = {
1237517,
},
["Stivali Radicali del Custode del Mondo"] = {
1237518,
},
["Fibbia Corticale del Custode del Mondo"] = {
1237519,
},
["Giubba Inanellata del Concorrente Thalassiano"] = {
1237520,
},
["Stivalacci Inanellati del Concorrente Thalassiano"] = {
1237521,
},
["Paramani Inanellati del Concorrente Thalassiano"] = {
1237522,
},
["Copricapo Inanellato del Concorrente Thalassiano"] = {
1237523,
},
["Gambiere Inanellate del Concorrente Thalassiano"] = {
1237524,
},
["Spalline Inanellate del Concorrente Thalassiano"] = {
1237525,
},
["Cinturone Inanellato del Concorrente Thalassiano"] = {
1237526,
},
["Polsiere Inanellate del Concorrente Thalassiano"] = {
1237527,
},
["Giubba di Scaglie dell'Esploratore"] = {
1237528,
},
["Potenziamento d'Armatura del Cacciatore Silvano"] = {
1237544,
},
["Tamburi Toccati dal Vuoto"] = {
1243972,
},
["Cappello dell'Alchimista Sin'dorei"] = {
1237549,
},
["Cappello con Livrea dell'Alchimista Thalassiano"] = {
1237550,
},
["Grembiule del Mastro Forgiatore Sin'dorei"] = {
1237552,
},
["Vessillo del Torciferro Thalassiano"] = {
1237553,
},
["Guanti dell'Ingegnere Sin'dorei"] = {
1237555,
},
["Guanti Lunghi del Signore degli Scarti Thalassiano"] = {
1237556,
},
["Zaino dell'Erbalista Sin'dorei"] = {
1237558,
},
["Culla dell'Erbaiolo Thalassiano"] = {
1237559,
},
["Grembiule del Gioielliere Sin'dorei"] = {
1237561,
},
["Gran Grembiule del Plasmagemme Thalassiano"] = {
1237562,
},
["Camice del Plasmacuoio Sin'dorei"] = {
1237564,
},
["Vessillo del Plasmapelli Thalassiano"] = {
1237565,
},
["Zaino del Cacciatore Sin'dorei"] = {
1237567,
},
["Borsa da Lavoro del Cercaselve Thalassiano"] = {
1237568,
},
["Copricapo del Cacciatore di Cantoeterno"] = {
1237570,
},
["Cappello da Viaggio del Cercaselve Thalassiano"] = {
1237571,
},
["Talismano di Pango Benedetto"] = {
1237577,
1259060,
},
["Vincolo di Spore Primordiali"] = {
1237578,
1244276,
},
["Legatura Divorante"] = {
1244238,
},
["Vittoria Eterica"] = {
1237584,
},
["Fiera della Notte Lunare"] = {
1237631,
},
["Raccolta Rastrelliera a Muro Robusta"] = {
1237678,
},
["Raccolta Camino Robusto"] = {
1237679,
},
["Raccolta Sgabello Rustico"] = {
1237680,
},
["Raccolta Lampadario con Catene di Ferro"] = {
1237681,
},
["Raccolta Porta Rinforzata di Ferro"] = {
1237682,
},
["Raccolta Padiglione Zannuto"] = {
1237683,
},
["Raccolta Camino dei Nobili Oscuri"] = {
1237684,
},
["Collect [DNT] Small String of Schmancy Goblin Lights - DO NOT USE - duplicate"] = {
1237692,
},
["Raccolta Meridiana di Lunargenta"] = {
1237693,
},
["Crineferoce d'Avorio"] = {
1237703,
},
["Vera dell'Anima Infranta"] = {
1237777,
},
["Raccolta Tavolo da Disegno dello Scriba Orchesco"] = {
1237782,
},
["Raccolta Cuscino da Seduta di Suramar Viola Piccolo"] = {
1237783,
},
["Raccolta Tappeto Circolare Gilneano"] = {
1237784,
},
["Raccolta Cuscino del Pittore di Lunargenta"] = {
1237785,
},
["Raccolta Cuscino da Seduta di Lunargenta Piccolo"] = {
1237786,
},
["Raccolta Cuscino da Seduta di Lunargenta Triangolare"] = {
1237788,
},
["Raccolta Cuscino da Seduta di Lunargenta Circolare"] = {
1237789,
},
["Raccolta Cuscino a Rullo di Lunargenta"] = {
1237790,
},
["Raccolta Tende di Cuoio Raccolte a Sinistra"] = {
1237791,
},
["Raccolta Tende di Cuoio Chiuse"] = {
1237792,
},
["Raccolta Mantovana di Cuoio"] = {
1237793,
},
["Raccolta Tende Folcloristiche Raccolte"] = {
1237794,
},
["Raccolta Tende Folcloristiche Chiuse"] = {
1237795,
},
["Raccolta Mantovana Folcloristica Durevole"] = {
1237796,
},
["Raccolta Panca di Legno Confortevole"] = {
1237797,
},
["Raccolta Fontana Infusa di Luce"] = {
1237798,
},
["Raccolta Stringa Minuscola di Luci Sfarzose dei Goblin"] = {
1237799,
},
["Raccolta Stringa Piccola di Luci Sfarzose dei Goblin"] = {
1237800,
},
["Raccolta Stringa Penzolante di Luci Sfarzose dei Goblin"] = {
1237801,
},
["Raccolta Stringa Molto Lunga di Luci Sfarzose dei Goblin"] = {
1237802,
},
["Raccolta Stringa Lunga di Luci Sfarzose dei Goblin"] = {
1237803,
},
["Raccolta Cuscino da Seduta di Suramar Verde Acqua"] = {
1237809,
},
["Raccolta Cuscino da Seduta di Suramar Viola"] = {
1237810,
},
["Raccolta Cuscino da Seduta di Suramar Rosso Piccolo"] = {
1237811,
},
["Raccolta Carro del Ricettatore di Surwich"] = {
1237895,
},
["Raccolta Cuscino del Sacerdote di Sethraliss"] = {
1237896,
},
["Raccolta Cuscino Poggiatesta dei Sethrak"] = {
1237897,
},
["Raccolta Tavolo Elfico Circolare"] = {
1237898,
},
["Raccolta Drappo da Muro Elegante"] = {
1237899,
},
["Raccolta Finestra in Fiore Elfica"] = {
1237900,
},
["Raccolta Tavolo di Chiarolegno Imponente"] = {
1237901,
},
["Brannformatore Eterico"] = {
1237944,
},
["Set: Vessillo del Vento di Braci"] = {
1237957,
},
["Set: Armatura del Predatempo"] = {
1237958,
},
["Set: Armatura della Protettrice della Vita"] = {
1237959,
},
["Set: Armatura di Elmocervo"] = {
1237960,
},
["Set: Armatura del Tormento"] = {
1237961,
},
["Set: Armatura Tetroforgiata"] = {
1237962,
},
["Set: Tenuta Feroce Tagliente del Carnefice"] = {
1237966,
},
["Set: Divisa del Fuoco Infernale"] = {
1237967,
},
["Set: Armatura di Sferzardente"] = {
1237968,
},
["Set: Armatura dell'Assassino dell'Ombra"] = {
1237969,
},
["Set: Vesti della Radiosità Rovente"] = {
1237970,
},
["Set: Armatura del Vendicatore di Sangue"] = {
1237972,
},
["Set: Tenuta Feroce Toccata dalla Morte"] = {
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
["Pozione di Cura Rinvigorente"] = {
1238009,
1238010,
},
["Bruciatura della Lama Incantata"] = {
1238016,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Crafting_Workbench02.m2"] = {
1238059,
},
["Raccolta Testa della Madre della Stirpe"] = {
1238162,
},
["Evento di Raccolta Bottino"] = {
1238174,
1238179,
1238184,
1238192,
1238195,
1238196,
1238199,
1238248,
},
["Eco di Xal'atath, Lama dell'Impero Nero"] = {
1238260,
},
["Orrorino Straziante"] = {
1238270,
},
["Osservatore Imparziale"] = {
1238271,
},
["Terrore della Penombra"] = {
1238272,
},
["Rhay'dahr"] = {
1238273,
},
["Osservatore, Cucciolo (Blu) - Nessuna Icona"] = {
1238274,
},
["Fissatore Gaz'kreth Jr."] = {
1238275,
},
["Acaro Risucchiatore Giallastro"] = {
1238282,
},
["Jimmy"] = {
1238283,
},
["Acaro Risucchiatore Ciano"] = {
1238284,
},
["Strisciadune Vetriolico"] = {
1238328,
},
["Verme, Cosmico - Animale (Rosso)"] = {
1238329,
},
["Palek'ti, la Bocca del Nulla"] = {
1238330,
},
["Strisciadune Scintillante"] = {
1238331,
},
["Cucciolo di Manta Cosmica Grazioso"] = {
1238332,
},
["Sao'rhon"] = {
1238334,
},
["Cucciolo di Manta Cosmica Curioso"] = {
1238335,
},
["Ladro del Crepuscolo"] = {
1238336,
},
["Signor Gambelunghe"] = {
1238337,
},
["Heka'tarnos, Foriero di Discordia"] = {
1238338,
},
["Raccolta Libreria di Val'sharah"] = {
1238339,
},
["Raccolta Libreria di Val'sharah Piccola"] = {
1238340,
},
["Lappino di Rame"] = {
1238341,
},
["Raccolta Tavolo dello Chef dei Kaldorei"] = {
1238342,
},
["Raccolta Lavabo dei Kaldorei"] = {
1238343,
},
["Raccolta Bevande dello Zocalo"] = {
1238345,
},
["Lappino Ceruleo"] = {
1238346,
},
["Raccolta Cuscino Ricucito Rotondo"] = {
1238347,
},
["Raccolta Cuscino a Rullo Ricucito"] = {
1238348,
},
["Raccolta Finestra di Legno Borchiata di Ferro"] = {
1238349,
},
["Raccolta Cuscino da Seduta Incantevole"] = {
1238350,
},
["Raccolta Cuscino da Seduta Incantevole a Scacchi"] = {
1238351,
},
["Raccolta Fornace di Totem del Fulmine"] = {
1238352,
},
["Raccolta Camino del Lupo di Mare"] = {
1238353,
},
["Raccolta Pergamena Arrotolata"] = {
1238355,
},
["Raccolta Quadro \"Aspetti tra le Nubi\""] = {
1238364,
},
["Raccolta Quadro \"Casa delle Cascate\""] = {
1238371,
},
["Raccolta Libreria di Lunargenta Piccola"] = {
1238372,
},
["Raccolta Vetrina dei Sin'dorei"] = {
1238374,
1285933,
},
["Raccolta Libreria della Biblioteca di Lunargenta"] = {
1238375,
},
["Raccolta Candelabro degli Elfi del Sangue"] = {
1238377,
},
["Raccolta Sedia di Legno di Lunargenta"] = {
1238378,
},
["Raccolta Cassa del Magazzino del Reliquiario"] = {
1238379,
},
["Raccolta Tappeto dei Sin'dorei Rettangolare"] = {
1238380,
},
["Raccolta Tappeto dei Sin'dorei Lungo"] = {
1238381,
},
["Raccolta Tappeto dei Sin'dorei Circolare"] = {
1238382,
},
["Raccolta Tavolo di Lunargenta Circolare"] = {
1238385,
},
["Raccolta Tavolo di Lunargenta Lungo"] = {
1238388,
},
["Raccolta Replica della Trivella dei Ferroscuro"] = {
1238389,
},
["Raccolta Albero di Grande Inverno"] = {
1238390,
},
["Raccolta Raccolta di Scritture degli Arathi"] = {
1238391,
},
["Raccolta Calice Ingioiellato del Custode del Concilio"] = {
1238393,
},
["Raccolta Letteratura di Dornogal"] = {
1238394,
},
["Raccolta Letteratura di Taelloch"] = {
1238395,
},
["Raccolta Letteratura di Gundargaz"] = {
1238396,
},
["Raccolta Campanule Violacee Selvatiche"] = {
1238397,
},
["Raccolta Campanule Violacee Slanciate"] = {
1238398,
},
["Raccolta Campanule Violacee Arcuate"] = {
1238399,
},
["Raccolta Pianta di Lattuga degli Algari"] = {
1238400,
},
["Raccolta Ruota della F.O.R.T.U.N.A. del Gallagio"] = {
1238401,
},
["Raccolta Razzo Senza Propulsore"] = {
1238402,
},
["[DNT] [AUTOGEN] Collect Relaxing Goblin Beach Chair with Cup Gripper - DO NOT USE - new asset"] = {
1238403,
},
["Raccolta Poltrona a Sacco di Cavafonda"] = {
1238404,
},
["Raccolta Letto a Quattro Colonne Accogliente"] = {
1238405,
},
["Raccolta Libreria di Cavafonda"] = {
1238406,
},
["Raccolta Fenicottero da Giardino \"Elegante\""] = {
1238407,
},
["Raccolta Vasca Rattoppata Arrugginita"] = {
1238408,
},
["Raccolta Ombrello dei Goblin Rinforzato"] = {
1238409,
},
["Raccolta Mensola di Cavafonda"] = {
1238410,
},
["Raccolta Panca Bullonata Rugginosa"] = {
1238411,
},
["Raccolta Sedia di Cavafonda a Molla"] = {
1238412,
},
["Raccolta Tavolo Rotondo di Cavafonda"] = {
1238413,
},
["Raccolta Barile di Spazzafuoco"] = {
1238414,
},
["Aggiunta Stringa di Luci Sfarzose dei Goblin al Magazzino"] = {
1238415,
},
["Collect [DNT] Spring-Powered Pointer - DO NOT USE - new asset coming"] = {
1238416,
},
["Raccolta Recinzione di Cavafonda"] = {
1238417,
},
["Raccolta Palo per Recinzione di Cavafonda"] = {
1238418,
},
["Raccolta Lampione di Cavafonda Molto Affidabile"] = {
1238419,
},
["Raccolta Barile del Magazzino Coperto di Ruggine"] = {
1238420,
},
["Raccolta Cassa del Magazzino Coperta di Ruggine"] = {
1238422,
},
["Raccolta Forziere del Magazzino Tritaruota"] = {
1238423,
},
["Raccolta Fontana a Razzo"] = {
1238424,
},
["Raccolta Chiosco del Mercato di Cavafonda"] = {
1238425,
},
["Raccolta Assortimento del Predatore Kaheti"] = {
1238426,
},
["Raccolta Edera ad Angolo Rampicante"] = {
1238427,
},
["Raccolta Cespuglio di Bosso Piccolo"] = {
1238428,
},
["Raccolta Ammasso di Papaveri Piccolo"] = {
1238429,
},
["Raccolta Candelabro degli Elfi del Sangue Incantato"] = {
1238430,
},
["Raccolta Quadro \"Al Confine di Val'sharah\""] = {
1238431,
},
["Raccolta Tomo dell'Intrigo di Lunargenta"] = {
1238432,
},
["Raccolta Scatola di Legno di Forgiascura"] = {
1238433,
},
["Raccolta Cesto di Vimini"] = {
1238434,
},
["Raccolta Cesto di Vimini Vuoto"] = {
1238435,
},
["Raccolta Letto di Legno Robusto"] = {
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
["Raccolta Bara di Legno Robusta"] = {
1238473,
},
["Raccolta Bara di Legno Aperta"] = {
1238475,
},
["Raccolta Coperchio di Bara di Legno"] = {
1238476,
},
["Raccolta Porta Interna di Legno Robusta"] = {
1238477,
},
["Raccolta Finestra di Borgodoro"] = {
1238478,
},
["Raccolta Nido dei Grifoni"] = {
1238479,
},
["Raccolta Piatto di Frutta Piccolo"] = {
1238480,
},
["Raccolta Fontana di Pietra Lavorata Grande"] = {
1238481,
},
["Raccolta Fontana di Pietra Lavorata Piccola"] = {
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
["Raccolta Bancarella del Mercato di Roccavento Vuota"] = {
1238487,
},
["Raccolta Bancarella del Venditore di Fagioli di Roccavento"] = {
1238489,
},
["Raccolta Bancarella del Venditore di Prodotti Tipici di Roccavento"] = {
1238490,
},
["Raccolta Bancarella del Mercante di Spezie di Roccavento"] = {
1238491,
},
["Raccolta Regalo di Gilneas"] = {
1238492,
},
["Raccolta Muro con Libreria Segreta"] = {
1238493,
},
["Raccolta Alloro Incantevole"] = {
1238494,
},
["Raccolta Tavolo di Legno Coperto"] = {
1238496,
},
["Collect [DNT] Sturdy Wooden Table - DO NOT USE"] = {
1238497,
},
["Raccolta Tavolo di Legno Robusto"] = {
1238498,
},
["Raccolta Libreria di Legno Robusta"] = {
1238500,
},
["Raccolta Libreria di Legno Robusta e Alta"] = {
1238501,
},
["Raccolta Tenda a Cielo Aperto Robusta"] = {
1238503,
},
["Raccolta Tenda con Riparo Robusta"] = {
1238504,
},
["Raccolta Carro con Tettoia Robusto"] = {
1238505,
},
["Raccolta Carro Scoperto Robusto"] = {
1238506,
},
["Raccolta Carro Coperto Robusto"] = {
1238507,
},
["Raccolta Quadro \"Gola all'Alba\""] = {
1238508,
},
["Raccolta Scaffale di Legno Robusto"] = {
1238509,
},
["Raccolta Pozzo Ben Costruito"] = {
1238510,
},
["Raccolta Carriola di Legno Robusta"] = {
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
["Raccolta Pilastro Interno di Legno Robusto"] = {
1238516,
},
["Raccolta Muro Interno Semplice"] = {
1238517,
},
["Raccolta Passaggio Interno Semplice"] = {
1238519,
},
["Raccolta Muro Stretto Interno Semplice"] = {
1238520,
},
["Raccolta Cassettone di Suramar"] = {
1238521,
},
["Raccolta Scrivania del Sin'dorei Diligente"] = {
1238522,
},
["Raccolta Camino Zannuto"] = {
1238523,
},
["[DNT] [AUTOGEN] Collect Orgrimmar Interior Wall - DO NOT USE"] = {
1238524,
},
["Raccolta Ragnatela sul Soffitto"] = {
1238525,
},
["Raccolta Ragnatela ad Arco"] = {
1238526,
},
["Raccolta Ragnatela Penzolante Piccola"] = {
1238527,
},
["Raccolta Ragnatela Penzolante Grande"] = {
1238528,
},
["Raccolta Ragnatela sul Pilastro"] = {
1238529,
},
["Raccolta Tamburo degli Alto Monte Grande"] = {
1238530,
},
["Raccolta Recinzione di Cuoio dei Tauren"] = {
1238531,
},
["Raccolta Palo per Recinzione dei Tauren"] = {
1238532,
},
["Raccolta Pentolone di Zuppa dei Tauren"] = {
1238533,
},
["Raccolta Corno Bianco Essiccato"] = {
1238534,
},
["Raccolta Libreria Abbandonata"] = {
1238535,
},
["Raccolta Lanterna della Nave Oscura"] = {
1238539,
},
["Raccolta Tamburo Rituale degli Zandalari"] = {
1238542,
},
["Raccolta Candeliere degli Zandalari"] = {
1238543,
},
["Raccolta Lampada Fuocoteschio degli Zandalari"] = {
1238544,
},
["Raccolta Recinzione di Zuldazar"] = {
1238545,
},
["Raccolta Palo per Recinzione di Zuldazar"] = {
1238546,
},
["Raccolta Arazzo di Akunda"] = {
1238547,
},
["Raccolta Arazzo degli Zanchuli"] = {
1238548,
},
["[DNT] [AUTOGEN] Collect Partition Doorway (WMO) - DO NOT USE"] = {
1238549,
},
["[DNT] [AUTOGEN] Collect Partition Pillar (WMO) - DO NOT USE"] = {
1238550,
},
["Raccolta Letto di Karabor"] = {
1238551,
},
["Raccolta Libreria Draenoriana"] = {
1238552,
},
["Raccolta Scultura Vegetale Draenoriana Sferica"] = {
1238553,
},
["Raccolta Forziere del Magazzino Draenoriano"] = {
1238556,
},
["Raccolta Luce di Draenetista a Sospensione"] = {
1238557,
},
["Raccolta Braciere dei Ferroscuro"] = {
1238558,
},
["Raccolta Tenda della Spedizione dei Ferroscuro"] = {
1238559,
},
["Raccolta Piatto dell'Umano Affamato"] = {
1238560,
},
["Raccolta Libro della Tempesta del Tirisgarde"] = {
1238561,
},
["Raccolta Panca di Legno Orchesca"] = {
1238562,
},
["Raccolta Pentola di Draenor"] = {
1238563,
},
["Raccolta Letto a Castello dei Roccianera"] = {
1238564,
},
["Raccolta Forziere dei Roccianera"] = {
1238565,
},
["Raccolta Candeliere di Orgrimmar"] = {
1238566,
},
["Raccolta Emblema di Battaglia dell'Orda"] = {
1238567,
},
["Raccolta Rastrelliera delle Armi dei Roccianera"] = {
1238568,
},
["Raccolta Armamenti Forgiati dagli Orchi"] = {
1238569,
},
["Raccolta Libreria dei Lupi Bianchi"] = {
1238570,
},
["Raccolta Braciere di Segnalazione di Durotar"] = {
1238571,
},
["Raccolta Braciere a Sospensione di Durotar"] = {
1238573,
},
["Raccolta Palo per Recinzione Orchesca"] = {
1238574,
},
["Raccolta Poggiapiedi dei Cantaguerra"] = {
1238575,
},
["Raccolta Tavolo Rotondo dei Lupi Bianchi"] = {
1238576,
},
["Raccolta Postazione di Cottura Comunitaria Orchesca"] = {
1238577,
},
["Raccolta Bersaglio per Asce-Freccette dei Lupi Bianchi"] = {
1238578,
},
["Raccolta Quadro \"L'Arcimago Caduto\""] = {
1238579,
},
["Raccolta Quadro \"Lo Studio Finale\""] = {
1238580,
},
["Raccolta Quadro \"Notte nella Tenuta delle Gioie\""] = {
1238582,
},
["Raccolta Sedia Elfica Antica con Schienale"] = {
1238585,
},
["Raccolta Totem di Alto Monte"] = {
1238586,
},
["Raccolta Braciere di Totem del Fulmine"] = {
1238587,
},
["Raccolta Canoa di Toro di Pietra"] = {
1238589,
},
["Raccolta Cesto del Fiume Bianco"] = {
1238590,
},
["Raccolta Tamburo degli Alto Monte Piccolo"] = {
1238591,
},
["Collect [DNT] Tauren Hanging Brazier - DO NOT USE - new asset"] = {
1238592,
},
["Raccolta Braciere del Gran Guerriero"] = {
1238593,
},
["Raccolta Rete di Rivocurvo"] = {
1238594,
},
["Raccolta Vasetto di Rivocurvo"] = {
1238595,
},
["Raccolta Forziere del Magazzino dei Tauren"] = {
1238596,
},
["Raccolta Forziere del Magazzino dei Corno Celeste"] = {
1238597,
},
["Raccolta Mulino a Vento Verticale dei Tauren"] = {
1238598,
},
["Raccolta Stendardo della Regina Banshee"] = {
1238599,
},
["Raccolta Barile Rinforzato di Lordaeron"] = {
1238600,
},
["Raccolta Recipiente di Piaga Inerte"] = {
1238601,
},
["Raccolta Sedia di Legno di Tirisfal"] = {
1238602,
},
["Raccolta Sedia Chiodata dei Reietti"] = {
1238603,
},
["Raccolta Cassa Rinforzata di Lordaeron"] = {
1238604,
},
["Raccolta Cassa Rinforzata di Lordaeron Aperta"] = {
1238605,
},
["Raccolta Lanterna di Lordaeron"] = {
1238606,
},
["Raccolta Lanterna a Sospensione di Lordaeron"] = {
1238608,
},
["Raccolta Lanterna di Piagafuoco"] = {
1238609,
},
["Raccolta Lanterna a Sospensione di Piagafuoco"] = {
1238610,
},
["Raccolta Tavolo Borchiato dei Reietti"] = {
1238612,
},
["Raccolta Tavolo di Pianificazione Bellica dei Reietti"] = {
1238613,
},
["Raccolta Tavolo Lungo dei Reietti"] = {
1238614,
},
["Raccolta Tenda di Guerra dei Reietti Grande"] = {
1238615,
},
["Raccolta Tenda di Guerra dei Reietti Piccola"] = {
1238616,
},
["Raccolta Candeliere di Lordaeron"] = {
1238618,
},
["Raccolta Candeliere di Piagafuoco"] = {
1238619,
},
["Raccolta Torcia di Lordaeron"] = {
1238620,
},
["Raccolta Torcia di Piagafuoco"] = {
1238621,
},
["Raccolta Forziere Chiodato di Sepulcra"] = {
1238622,
},
["Raccolta Rastrelliera delle Armi Chiodata di Lordaeron"] = {
1238624,
},
["Raccolta Piatto di Aragosta alla Boralus"] = {
1238625,
},
["Raccolta Letto degli Zandalari Dorato"] = {
1238627,
},
["Raccolta Panca del Troll Stanco"] = {
1238628,
},
["Raccolta Libreria di Gonk"] = {
1238629,
},
["Raccolta Risciò degli Zandalari"] = {
1238631,
},
["Raccolta Sgabello di Zuldazar"] = {
1238632,
},
["Raccolta Forgia di Dazar'alor"] = {
1238633,
},
["Raccolta Gong Dorato di Bwonsamdi"] = {
1238634,
},
["Collect [DNT] Zuldazar Cook's Griddle - DO NOT USE"] = {
1238635,
1250577,
},
["Raccolta Idolo di Rezan, Loa dei Re"] = {
1238637,
},
["Raccolta Idolo di Pa'ku, Signora dei Venti"] = {
1238639,
},
["Raccolta Tenda del Mercato di Dazar'alor"] = {
1238641,
},
["Raccolta Maschera Piccola di Bwonsamdi, Loa delle Tombe"] = {
1238643,
},
["Raccolta Altare del Loa Dorato"] = {
1238645,
},
["Collect [DNT] Zandalari Wall Shelf - DO NOT USE"] = {
1238646,
},
["Raccolta Tavolo degli Zandalari Dorato"] = {
1238647,
},
["Raccolta Tenda di Dazar'alor Rossa"] = {
1238649,
},
["Raccolta Tomo dei Peccati Senza Perdono dei Venthyr"] = {
1238650,
},
["Raccolta Bara di Brill"] = {
1238651,
},
["Raccolta Coperchio di Bara di Brill"] = {
1238652,
},
["Raccolta Recinzione di Lordaeron"] = {
1238653,
},
["Raccolta Palo per Recinzione di Lordaeron"] = {
1238654,
},
["[DNT] [AUTOGEN] Collect Green Book of Runes - DO NOT USE"] = {
1238655,
},
["Raccolta Sedia di Legno Borchiata"] = {
1238657,
},
["Raccolta Tavolo da Cucina dei Pandaren"] = {
1238658,
},
["Raccolta Muro di Pietra dei Pandaren"] = {
1238659,
},
["Raccolta Sgabello a Culla dei Pandaren"] = {
1238661,
},
["Raccolta Tavolo dei Pandaren Quadrato"] = {
1238662,
},
["Raccolta Tavolo di Legno dei Pandaren"] = {
1238663,
},
["Raccolta Letto di Legno Gilneano"] = {
1238664,
},
["Raccolta Panca Gilneana"] = {
1238665,
},
["Raccolta Calderone Gilneano"] = {
1238666,
},
["Raccolta Pollaio del Worgen"] = {
1238667,
},
["[DNT] [AUTOGEN] Collect Gilnean Problem Solver - Do Not Use - Updated Asset Available"] = {
1238668,
},
["Raccolta Barilotto delle Celebrazioni Gilneano"] = {
1238669,
},
["Raccolta Lampada degli Zandalari di Pietra"] = {
1238670,
},
["Raccolta Maschera Grande di Bwonsamdi, Loa delle Tombe"] = {
1238671,
},
["Basilisco di Scorie"] = {
1238729,
},
["Raccolta Sedia di Orgrimmar"] = {
1238730,
},
["Raccolta Braciere Rustico"] = {
1238731,
},
["Raccolta Braciere Rialzato di Rocciafredda"] = {
1238752,
},
["Raccolta Carretto degli Haranir Robusto"] = {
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
["Raccolta Toeletta Incantata Elegante"] = {
1238757,
},
["Raccoglitore di Detriti"] = {
1238913,
},
["Piccolo Pulsante Rosso"] = {
1238914,
},
["Amichetto di Neve"] = {
1238915,
},
["Raccolta Comodino di Orgrimmar"] = {
1238933,
},
["Raccolta Forziere di Legno Durevole"] = {
1238935,
},
["Raccolta Divano Incantevole Ampio"] = {
1238936,
},
["Raccolta Credenza Rinforzata di Ferro"] = {
1238937,
},
["Raccolta Camino del Rifugio Tirosaldo"] = {
1238938,
},
["Raccolta Pietraluna dei Plasmasogni Runica"] = {
1238948,
},
["Raccolta Scrivania di Legno del Lavoratore"] = {
1238949,
},
["[DNT] [AUTOGEN] Collect Cornerstone 02 - DO NOT USE"] = {
1238950,
},
["Raccolta Letto Zannuto di Orgrimmar"] = {
1239012,
},
["Raccolta Specchio da Terra Rinforzato di Ferro"] = {
1239013,
},
["Raccolta Finestra di Suramar Oscurata"] = {
1239014,
},
["Raccolta Finestra di Suramar Elaborata"] = {
1239015,
},
["Raccolta Finestra Ocra Ottagonale"] = {
1239016,
},
["Raccolta Finestra Ocra dell'Idromelificio"] = {
1239017,
},
["Raccolta Finestra Ocra Adornata"] = {
1239018,
},
["[DNT] [AUTOGEN] Collect Cornerstone 01 - DO NOT USE"] = {
1239019,
},
["Apprendi Giocattolo: Eco di Xal'atath, Lama dell'Impero Nero"] = {
1239072,
},
["Traslocatore della Guardia dell'Ombra"] = {
1239107,
},
["Sfolgoratore di Lucevuota"] = {
1239138,
},
["Piccolo Daz'ti"] = {
1239142,
},
["Raccolta Muro Interno di Bel'ameth"] = {
1239159,
},
["Raccolta Pilastro Interno Rotondo di Bel'ameth"] = {
1239160,
},
["Raccolta Passaggio Interno di Bel'ameth"] = {
1239161,
},
["Raccolta Muro Stretto Interno di Bel'ameth"] = {
1239162,
},
["Palla di Neve Rotolante"] = {
1239176,
},
["Raccolta Pilastro Interno Rotondo di Lunargenta"] = {
1239185,
},
["Raccolta Muro Stretto Interno di Lunargenta"] = {
1239192,
},
["Raccolta Muro Interno di Lunargenta"] = {
1239193,
},
["Lancio Elisir"] = {
1239306,
},
["Raccolta Forgia di Rocciafredda"] = {
1239337,
},
["Raccolta Braciere di Segnalazione Ancestrale"] = {
1239338,
},
["Raccolta Risolutore di Problemi Gilneano"] = {
1239339,
},
["Raccolta Traliccio del Nobile Gilneano"] = {
1239340,
},
["Raccolta Traliccio con Rose Arcuato"] = {
1239342,
},
["Raccolta Muro di Pietra Gilneano"] = {
1239343,
},
["Raccolta Lanterna Fumosa di Rivofosco"] = {
1239402,
},
["Raccolta Pozzo Spinoso di Rivofosco"] = {
1239404,
},
["Raccolta Riserve Gilneane"] = {
1239430,
},
["Raccolta Tenda della Spedizione di Surwich"] = {
1239431,
},
["Collect [DNT] Smoke Sconce - DO NOT USE - new asset"] = {
1239432,
},
["Raccolta Gabinetto del Piccolo Lupo"] = {
1239433,
},
["Raccolta Tavolo di Legno Gilneano"] = {
1239434,
},
["Raccolta Mensola Gilneana"] = {
1239435,
},
["Raccolta Sedia a Dondolo Gilneana"] = {
1239436,
},
["Raccolta Recinzione di Legno Morente"] = {
1239437,
},
["Raccolta Panca di Bel'ameth"] = {
1239438,
},
["[DNT] [AUTOGEN] Collect Ornamental Kaldorei Glaive - DO NOT USE - new asset coming"] = {
1239439,
},
["Raccolta Braciere del Tempio Elfico"] = {
1239440,
},
["Aspetto Regale"] = {
1239480,
},
["Raccolta Passaggio Interno di Lunargenta"] = {
1239527,
},
["Raccolta Lampada della Luna in Filigrana"] = {
1239613,
},
["Raccolta Padiglione di Legno"] = {
1239614,
},
["Raccolta Fontana di Pietra Lavorata"] = {
1239615,
},
["Raccolta Ciottolo Rotondo di Elwynn"] = {
1239616,
},
["Raccolta Ciottolo di Elwynn"] = {
1239617,
},
["Raccolta Coppia di Ciottoli di Elwynn"] = {
1239618,
},
["Raccolta Ammasso di Ciottoli di Elwynn"] = {
1239619,
},
["Raccolta Tavolo della Locanda di Legno Intagliato"] = {
1239623,
},
["Raccolta Scrivania del Burocrate di Orgrimmar"] = {
1239679,
},
["Raccolta Camino del Saggio delle Maree"] = {
1239680,
},
["Cristallo dei Ricordi di K'aresh"] = {
1239717,
},
["Raccolta Letto di Piume di Shala'nir"] = {
1239813,
},
["Raccolta Recinzione di Pietra dei Kaldorei"] = {
1239814,
},
["Raccolta Palo per Recinzione di Pietra dei Kaldorei"] = {
1239815,
},
["Raccolta Sedile Imbottito dei Kaldorei"] = {
1239816,
},
["Raccolta Tavolo Rotondo Elfico"] = {
1239817,
},
["Raccolta Mensola dei Kaldorei"] = {
1239818,
},
["Raccolta Tesoro dei Kaldorei"] = {
1239819,
},
["Raccolta Barile di Bel'ameth"] = {
1239820,
},
["Raccolta Lampione della Luna Crescente"] = {
1239827,
},
["11.2 Delves - Ethereals01 - V04 - Energy: Destroy Item + Event (Hufton)"] = {
1239876,
},
["Talismano della Perizia"] = {
1239931,
},
["Talismano della Ferocia"] = {
1239933,
},
["Talismano dell'Adattabilità"] = {
1239936,
},
["Gran Talismano del Pipistrello"] = {
1239938,
},
["Gran Talismano della Mangusta"] = {
1239941,
},
["Vilcinghiale Zannaletale Senza Armatura"] = {
1240003,
},
["Preparazione Calderone di Tonici di Midnight"] = {
1240019,
1240195,
},
["Potenziale Infinito"] = {
1250078,
1250110,
},
["Raccolta Traliccio degli Arathi Erboso"] = {
1240035,
},
["Raccolta Fontana Corrotta dal Vuoto"] = {
1240036,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Special_TeleportPad01.m2"] = {
1240037,
},
["Raccolta Focus del Santuario di Lunargenta"] = {
1240038,
},
["Santuario Benedetto dal Mare"] = {
1240082,
},
["Pallone del Birraiolo"] = {
1240088,
},
["Encomio dei Rajani"] = {
1240103,
},
["Pietra del Ritorno Espressa del Direttore della P.O.S.T.A."] = {
1240219,
},
["Preparazione Calderone di Pozioni di Midnight"] = {
1240225,
1240267,
},
["Raccolta Finestra della Loggia dei Saggi"] = {
1240268,
},
["Raccolta Lanterna Azzurra Fluttuante"] = {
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
["Raccolta Candela dei Sin'dorei Purificata"] = {
1240276,
},
["Raccolta Candelabro di Lunargenta Adornato"] = {
1240277,
},
["Raccolta Lanterna Fluttuante Purificata"] = {
1240278,
},
["Raccolta Cuscino da Seduta di Suramar Arancione"] = {
1240354,
},
["Raccolta Cuscino da Seduta di Suramar Rosso"] = {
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
["Guglia Benedetta dal Fulmine"] = {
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
["Raccolta Sedia di Orgrimmar con Schienale Alto"] = {
1240463,
},
["Raccolta Rastrelliera di Legno Rinforzata di Ferro"] = {
1240464,
},
["Raccolta Tappeto di Cuoio Ricucito"] = {
1240465,
},
["11.2 Delves - Ethereals01 - V04 - Waygate Piece: Destroy Item (Hufton)"] = {
1240570,
},
["Raccolta Stringa di Luci Sfarzose dei Goblin"] = {
1240580,
},
["Krolusk Perlescente"] = {
1240632,
},
["Ago Arcano del Cucimana"] = {
1240700,
},
["Raccolta Tavolo di Legno di Bel'ameth"] = {
1240743,
},
["[DNT] [AUTOGEN] Collect Amirdrassil Stool - DO NOT USE - new asset"] = {
1240744,
},
["Raccolta Tenda dell'Artigiano di Bel'ameth"] = {
1240746,
},
["Raccolta Tenda di Bel'ameth Piccola"] = {
1240787,
},
["Raccolta Sgabello di Legno Piccolo"] = {
1240788,
},
["Raccolta Tavolo di Legno Coperto Grande"] = {
1240789,
},
["Raccolta Comodino di Legno Piccolo"] = {
1240790,
},
["Raccolta Cassa di Legno Intagliato"] = {
1240791,
},
["Raccolta Rastrelliera delle Armi Robusta"] = {
1240792,
},
["Raccolta Portacandela di Legno"] = {
1240793,
},
["Raccolta Tavolo di Legno Robusto Grande"] = {
1240794,
},
["Raccolta Tomo Nanico Abbellito"] = {
1240795,
},
["Raccolta Cassa di Legno Intagliato Aperta"] = {
1240796,
},
["Raccolta Candeliere della Luna in Filigrana"] = {
1240797,
},
["Raccolta Candeliere di Forgiascura"] = {
1240798,
},
["[DNT] [AUTOGEN] Collect Ornate Ironforge Bench - DO NOT USE - new asset coming"] = {
1240888,
},
["[DNT] [AUTOGEN] Collect Pyrewood Glass Bottle - DO NOT USE - duplicate"] = {
1240889,
},
["Mangiatore Traslocato"] = {
1241070,
},
["Ultimo Pasto di Sthaarbs"] = {
1241076,
},
["Raccolta Lampione Germogliante"] = {
1241181,
},
["Raccolta Panca di Orgrimmar Corta"] = {
1241183,
},
["Raccolta Cassa Rinforzata di Ferro"] = {
1241184,
},
["Raccolta Tavolo di Legno Resistente alle Intemperie"] = {
1241185,
},
["Raccolta Panca di Legno Rinforzata con Cuoio"] = {
1241186,
},
["Raccolta Stringa di Luci di Boralus"] = {
1241202,
},
["Raccolta Panca con Pellicce Comoda"] = {
1241203,
},
["Raccolta Libreria di Orgrimmar Grande"] = {
1241204,
},
["Raccolta Tappeto di Cuoio Piccolo"] = {
1241205,
},
["Collect [DNT] Spiky Banded Barrel - DO NOT USE - duplicate"] = {
1241206,
},
["Biga OC91"] = {
1241263,
},
["Attivazione Capsula d'Energia"] = {
1241314,
},
["Raccolta Barile Rinforzato Puntuto"] = {
1241323,
},
["Raccolta Piattaforma a Trave di Roccavento"] = {
1241365,
},
["Raccolta Piattaforma Rotonda di Roccavento"] = {
1241383,
},
["Raccolta Piattaforma Grande di Roccavento"] = {
1241384,
},
["Raccolta Piattaforma Piccola di Roccavento"] = {
1241385,
},
["Raccolta Piattaforma Angolare di Roccavento"] = {
1241386,
},
["Raccolta Piattaforma a Trave di Lunargenta"] = {
1241387,
},
["Raccolta Piattaforma Grande di Lunargenta"] = {
1241388,
},
["Raccolta Piattaforma Piccola di Lunargenta"] = {
1241389,
},
["Raccolta Piattaforma Angolare di Lunargenta"] = {
1241390,
},
["Raccolta Piattaforma Rotonda di Lunargenta"] = {
1241391,
},
["Raccolta Piattaforma a Trave di Bel'ameth"] = {
1241392,
},
["Raccolta Piattaforma Grande di Bel'ameth"] = {
1241393,
},
["Piattaforma Piccola di Bel'ameth"] = {
1241394,
},
["Raccolta Piattaforma Angolare di Bel'ameth"] = {
1241395,
},
["Raccolta Piattaforma Rotonda di Bel'ameth"] = {
1241396,
},
["Raccolta Piattaforma a Trave di Orgrimmar"] = {
1241397,
},
["Raccolta Piattaforma Rotonda di Orgrimmar"] = {
1241398,
},
["Raccolta Piattaforma Grande di Orgrimmar"] = {
1241399,
},
["Raccolta Piattaforma Piccola di Orgrimmar"] = {
1241400,
},
["Raccolta Piattaforma Angolare di Orgrimmar"] = {
1241401,
},
["Gran Destriero di Inarius"] = {
1241429,
},
["Addestramento Strategico della Lama del Crepuscolo"] = {
1249102,
},
["Pergamena della Resistenza"] = {
1249543,
},
["Set: Eleganza Cremisi di Lana'thel"] = {
1241657,
},
["Vilannusatore Radicaruggine"] = {
1241750,
},
["Vilannusatore Dentefosco"] = {
1241756,
},
["Vilannusatore Pelostantio"] = {
1241760,
},
["Vilannusatore Cornotorvo"] = {
1241763,
},
["Dali"] = {
1241794,
},
["Idolo di Pietra Maledetto"] = {
1241801,
1242326,
},
["12.0 Delves - DevouringHost01 - All - Destroy Items (Hufton)"] = {
1241815,
},
["Trasporto Arma ad Asta"] = {
1243148,
},
["Trasporto Dardo di Balista"] = {
1241928,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_Gourd01.m2"] = {
1242052,
},
["Raccolta Zucche Vuote di Harandar"] = {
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
["Raccolta Fiasca di Acqua di Sorgente Tappata"] = {
1242058,
},
["Raccolta Rastrelliera per Erbe degli Haranir"] = {
1242059,
},
["Raccolta Mola di Forgiascura"] = {
1242063,
},
["Raccolta Sega da Tavolo dei Ferroscuro"] = {
1242064,
},
["Raccolta Libreria di Forgiardente"] = {
1242065,
},
["Raccolta Libreria di Forgiardente Piccola"] = {
1242066,
},
["Raccolta Lampione di Roccianera"] = {
1242067,
},
["Raccolta Rotonda Infusa di Luce"] = {
1242068,
},
["Raccolta Scodella di Pigmenti degli Haranir Rossastra"] = {
1242079,
},
["Raccolta Scodella di Pigmenti degli Haranir Fradicia"] = {
1242080,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Crafting_PaintBowl03.m2"] = {
1242081,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Crafting_PaintBowl04.m2"] = {
1242082,
},
["Raccolta Libreria di Kharanos"] = {
1242104,
},
["Raccolta Sedile di Forgiardente Rubato"] = {
1242105,
},
["Raccolta Lanterna a Sospensione di Thelsamar"] = {
1242106,
},
["Raccolta Tavolo di Legno di Forgiardente"] = {
1242107,
},
["Raccolta Tavolo dei Piccatonante Quadrato"] = {
1242108,
},
["Raccolta Tavolo Nanico Rotondo"] = {
1242109,
},
["Raccolta Tavolo di Forgiardente Adornato"] = {
1242110,
},
["Raccolta Pozzo dei Granmartello Fatiscente"] = {
1242111,
},
["Raccolta Fontana dei Granmartello Erbosa"] = {
1242112,
},
["Raccolta Lampadario dei Ferroscuro"] = {
1242117,
},
["Trasporto Aiuti"] = {
1242168,
},
["Raccolta Tende Legate a Destra Eleganti"] = {
1242176,
},
["Rubabirra Pelombra"] = {
1242265,
},
["Ala del Vuoto Reale"] = {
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
["Raccolta Cristallo Etercaricato Maestoso"] = {
1242300,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Ritual_Crystal02_Floating.m2"] = {
1242301,
},
["Raccolta Cristallo Etercaricato Ambientale"] = {
1242302,
},
["Raccolta C.A.S.S.E.T.T.A. degli Gnomi"] = {
1242327,
},
["Raccolta Guardiano di Gnomeregan Automatizzato"] = {
1242328,
},
["Raccolta Gru Gnomesca Industriale Dismessa"] = {
1242329,
},
["Raccolta Lampione degli Gnomi Meccanico"] = {
1242330,
},
["Raccolta Macchinario di Recupero Superfluo"] = {
1242331,
},
["Raccolta Proiettore a Sospensione di Meccagon"] = {
1242332,
},
["Raccolta Distributore di Sostentamento dei Meccagnomi"] = {
1242333,
},
["Raccolta Mega Bobina Elettromagnetica Gnomesca"] = {
1242334,
},
["Raccolta Bobina Elettromagnetica Gnomesca"] = {
1242335,
},
["Raccolta Lampadario di Forgiardente"] = {
1242336,
},
["Raccolta Emblema di Forgiardente d'Acciaio"] = {
1242337,
},
["Raccolta Palo per Recinzione di Forgiardente"] = {
1242338,
},
["Raccolta Recinzione di Forgiardente"] = {
1242339,
},
["Potenziamento Abbuffato d'Anime"] = {
1242347,
},
["Raccolta Lampada Segnaletica d'Emergenza Piccola"] = {
1242361,
},
["Raccolta Lampada Segnaletica d'Emergenza"] = {
1242362,
},
["Raccolta Lampada a Forma di Occhio di Meccagon"] = {
1242363,
},
["Raccolta Sole Artificiale in Miniatura di Meccagon"] = {
1242364,
},
["Raccolta Lanciafiamme di Sicurezza Gnomesco"] = {
1242365,
},
["Raccolta Divano Incantevole"] = {
1242366,
},
["Raccolta Ingranaggio C.A.S.A. Grande"] = {
1242367,
},
["Lenti d'Ingrandimento di Precisione dell'Occhio Magico"] = {
1242461,
},
["Lente Cristallina dello Scriba Thalassiano"] = {
1242462,
},
["Scrutatori di Testo Impeccabili"] = {
1242463,
},
["Prismaruna Thalassiana Sintonizzata"] = {
1242464,
},
["Pietra del Ritorno Cosmica"] = {
1242509,
},
["Raccolta Libreria di Orgrimmar Bassa"] = {
1242811,
},
["Raccolta Traliccio di Legno Robusto"] = {
1242813,
},
["Ceneri di Belo'ren"] = {
1242904,
},
["Meccanotuta Forgiata nella Luce"] = {
1243003,
},
["Raccolta Palo per Recinzione Gnomesca"] = {
1243031,
},
["Raccolta Recinzione Gnomesca"] = {
1243032,
},
["Raccolta Cassa del Moto Perpetuo"] = {
1243033,
},
["Raccolta Barile a Vapore Sigillato con Vite"] = {
1243034,
},
["Raccolta Barile a Vapore Auto-Sigillante"] = {
1243035,
},
["Raccolta Cassa Meccanica Piccola"] = {
1243036,
},
["Raccolta Sedia a Bullone"] = {
1243037,
},
["Raccolta Ingranaggio C.A.S.A. Piccolo"] = {
1243038,
},
["Raccolta Pila di Ingranaggi degli Gnomi"] = {
1243039,
},
["Raccolta Ricalibratore Atomico Disattivato"] = {
1243040,
},
["Raccolta Mecca-Forziere del Mecca-Magazzino"] = {
1243041,
},
["Raccolta Rastrelliera dell'Armeria di Meccagon"] = {
1243042,
},
["Raccolta Tavolo Esagonale Durevole"] = {
1243043,
},
["Raccolta Tavolo Rivestito di Cuoio Lungo"] = {
1243044,
},
["Raccolta Cassettone di Orgrimmar Aperto"] = {
1243045,
},
["Raccolta Specchio da Terra di Brezza Aguzza"] = {
1243046,
},
["Raccolta Fontana di Brezza Aguzza"] = {
1243047,
},
["Raccolta Tavolo da Picnic del Taglialegna"] = {
1243048,
},
["Raccolta Tavolo Durevole Lungo"] = {
1243049,
},
["Raccolta Tavolo della Locanda di Brezza Aguzza"] = {
1243050,
},
["Raccolta Barile Rinforzato Puntuto Aperto"] = {
1243051,
},
["Raccolta Cassa Rinforzata di Ferro Aperta"] = {
1243052,
},
["Zanna Distorcente Incorporea"] = {
1243118,
},
["Zo'ya"] = {
1243337,
},
["Esploratore Tranquillo"] = {
1243343,
},
["Raccolta Stendardo del Distretto dei Nani"] = {
1243353,
},
["Raccolta Sacco a Pelo dei Grumyan"] = {
1243354,
},
["Raccolta Portacandela Zannuto"] = {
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
["Raccolta Tenda Elfica Maestosa"] = {
1243360,
},
["Raccolta Decanter per Vino della Traversa degli Intrighi"] = {
1243361,
},
["Raccolta Vino Solare Thalassiano Autoversante"] = {
1243362,
},
["Assalto della Lancia Distorta"] = {
1243411,
},
["Raccolta Letto a Vapore degli Gnomi"] = {
1243422,
},
["Raccolta Tavolo con Pignone degli Gnomi"] = {
1243423,
},
["Raccolta Tavolo a Doppio Pignone"] = {
1243424,
},
["Raccolta Piatto di Spaghetti al Caramello e Menta"] = {
1243425,
},
["Raccolta Tazza di Tè del Dracthyr Elegante"] = {
1243426,
},
["Raccolta Vaso di Miele Cinereo Decorativo"] = {
1243427,
},
["Raccolta Minapane a Fette di Dornic"] = {
1243428,
},
["Raccolta Mattone Simile a Formaggio dell'Ospitalità dei Terrigeni"] = {
1243429,
},
["[DNT] [AUTOGEN] Collect 12BE_BloodElf_Food_CheeseBoard01.m2 - DO NOT USE - duplicate"] = {
1243430,
},
["Raccolta Cuscino a Rullo Elegante"] = {
1243431,
},
["Lincetetra del Vespro"] = {
1243582,
},
["Sovrintendente Forgiato dal Vuoto"] = {
1243589,
},
["Lincetetra Feroce"] = {
1243593,
},
["Lincetetra Cacciaradici"] = {
1243597,
},
["Lincetetra d'Avorio"] = {
1243598,
},
["Raccolta Futon dei Grumyan"] = {
1243650,
},
["Raccolta Sedia di Legno Robusta e Alta"] = {
1243651,
},
["Borsa Trionfale di Emblemi dell'Alba del Campione"] = {
1243680,
},
["Pacchetto Celebrativo di Emblemi dell'Alba dell'Eroe"] = {
1243682,
},
["Aggregato Glorioso di Emblemi dell'Alba del Mito"] = {
1243683,
},
["Borsello di Emblemi dell'Alba del Veterano"] = {
1243685,
},
["Borsa di Emblemi dell'Alba del Campione"] = {
1243686,
},
["Pacchetto di Emblemi dell'Alba dell'Eroe"] = {
1243687,
},
["Pozione dell'Arcanista"] = {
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
["Raccolta Braciere del Mana a Sospensione"] = {
1243761,
},
["Small Test Memento"] = {
1243778,
},
["Escrescenze di Azhiccar"] = {
1243818,
},
["Zelo della Battaglia"] = {
1243871,
},
["Richiamo del Generale dei Guardaboschi"] = {
1243876,
},
["Malastoffa Necrotica"] = {
1243883,
},
["Potenza Azerothiana"] = {
1243903,
},
["Large Test Memento"] = {
1243906,
},
["Raccolta Zolla di Funghi di Zangar"] = {
1243930,
},
["Raccolta Panca di Legno Arcuata"] = {
1243932,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Decor_Spool01.m2"] = {
1243934,
},
["Intingere la Penna"] = {
1243971,
},
["Applicazione Potenziamento d'Armatura del Cacciatore Silvano"] = {
1243975,
1243976,
},
["Applicazione Potenziamento d'Armatura dell'Esploratore Thalassiano"] = {
1243977,
1243978,
},
["Applicazione Potenziamento d'Armatura del Cavaliere del Sangue"] = {
1243979,
1243980,
},
["Penna Ispirata dello Scriba"] = {
1243994,
},
["Materiali della Traversa degli Intrighi"] = {
1259297,
},
["Mietitore Distorto della Guardia dell'Ombra"] = {
1244007,
1246544,
},
["Cancello del Fatuo Caotico"] = {
1244008,
1246837,
},
["Cassa di Rifornimenti di K'aresh"] = {
1244013,
},
["Destino Intrecciato"] = {
1244029,
},
["Cassa di Rifornimenti degli Alienatori"] = {
1244065,
},
["Console del Locus"] = {
1244076,
},
["Banco Etereo"] = {
1244085,
},
["Occhiali di K'aresh Eccessivamente Calibrati"] = {
1244099,
},
["Sentiero Invisibile dell'Inseguitore Fasico"] = {
1244113,
},
["Raccolta Tomo della Scaltrezza di Forgiascura"] = {
1244117,
},
["Raccolta Tomo della Saggezza dei Pandaren"] = {
1244118,
},
["Raccolta Tomo della Fede dei Draenei"] = {
1244119,
},
["Raccolta Appunti di Lavoro dello Scriba"] = {
1244120,
},
["Raccolta Quadro \"Dispensa Accogliente\""] = {
1244121,
},
["Raccolta Quadro \"Frutto dell'Arcan'dor\""] = {
1244122,
},
["Raccolta Quadro \"Alzare lo Sguardo\""] = {
1244123,
},
["Raccolta Quadro \"Evocazione Salutare\""] = {
1244124,
},
["Raccolta Quadro \"Le Ninfee\""] = {
1244125,
},
["Raccolta Quadro \"Gradini Rotti\""] = {
1244126,
},
["Raccolta Quadro \"Attraverso il Portale\""] = {
1244127,
},
["Raccolta Quadro \"Soli Sorridenti\""] = {
1244128,
},
["Raccolta Quadro \"Prospettiva degli Shu'halo\""] = {
1244129,
},
["Raccolta Quadro \"Presagio del Saggio delle Maree\""] = {
1244130,
},
["Raccolta Quadro \"Destino di Ogni Vita\""] = {
1244131,
},
["Raccolta Tomo della Resilienza dei Reietti"] = {
1244132,
},
["Raccolta Quadro \"Tè e Peccato\""] = {
1244133,
},
["Raccolta Quadro \"Vendetta della Luce\""] = {
1244134,
},
["Raccolta Tomo Aperto della Dedizione del Drago"] = {
1244135,
},
["Raccolta Tomo del Drago Perduto"] = {
1244136,
},
["Raccolta Tomo delle Conoscenze del Reliquiario"] = {
1244137,
},
["Raccolta Registri dello Scriba Kaheti"] = {
1244138,
},
["Raccolta Tomo delle Direttive dei Terrigeni"] = {
1244139,
},
["Raccolta Panca con Pellicce Ampia"] = {
1244140,
},
["Raccolta Specchio a Muro di Brezza Aguzza"] = {
1244141,
},
["Raccolta Abbeveratoio del Contadino"] = {
1244142,
},
["Raccolta Mangiatoia Robusta Piena di Fieno"] = {
1244143,
},
["Raccolta Panca in Pietra Scolpita"] = {
1244144,
},
["[DNT] [AUTOGEN] Collect Plush Cushioned Chair - DO NOT USE - new asset coming"] = {
1244145,
},
["Raccolta Braciere Robusto"] = {
1244146,
},
["Raccolta Luce Stradale di Punta della Fondazione"] = {
1244147,
},
["Raccolta Lampione di Punta della Fondazione"] = {
1244148,
},
["Raccolta Mangiatoia Robusta"] = {
1244149,
},
["Collect [DNT] Unlit Tusked Sconce - DO NOT USE"] = {
1244150,
},
["Raccolta Candeliere a Sospensione Zannuto"] = {
1244151,
},
["Raccolta Barile Rinforzato con Corna"] = {
1244152,
},
["Raccolta Barile Rinforzato con Corna Aperto"] = {
1244153,
},
["Raccolta Panca di Orgrimmar Lunga"] = {
1244154,
},
["Raccolta Cassa Rinforzata Rudimentale"] = {
1244155,
},
["Raccolta Cassa Rinforzata Rudimentale Aperta"] = {
1244156,
},
["Sincronizzazione Potenza Infinita"] = {
1244172,
},
["Maschera dell'Esploratore Fasico"] = {
1244178,
},
["Set: Costume da Bagno Vincolato al Vuoto"] = {
1244197,
},
["Scintilla di Luce Stellare Spaccata"] = {
1244210,
},
["Elekk Solcato dai Fulmini"] = {
1244247,
},
["Elekk Marchiato dalle Braci"] = {
1244259,
},
["Elekk Annientato dal Vuoto"] = {
1244260,
},
["Elekk Forgiato dalla Legione"] = {
1244261,
},
["Evocazione: Monumento di Giada"] = {
1244268,
},
["Arsenale: Armamenti Eterei"] = {
1244280,
},
["Marciume"] = {
1245051,
1245055,
1253222,
},
["Raccolta Tavolo di Legno Coperto Piccolo"] = {
1244372,
},
["Raccolta Tavolo di Legno Robusto Piccolo"] = {
1244373,
},
["Ricordo dell'Era Risonante"] = {
1244387,
},
["Ricordo dell'Era Perfezionato"] = {
1244388,
},
["Cannocchiale del Cacciatore d'Essenza"] = {
1244402,
},
["Cella Eterea Manaforgiata"] = {
1244405,
},
["Garza dell'Etere Simbiotica"] = {
1244406,
},
["Mangiatore di Essenza Incorporeo"] = {
1244410,
1247205,
},
["Spirito del Mana Distorto"] = {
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
["Raccolta Fioriera Fungina Meravigliosa per Filari"] = {
1244426,
},
["Raccolta Vasetto Fungino Sigillato"] = {
1244427,
},
["Raccolta Vasetto Fungino Aperto"] = {
1244428,
},
["Raccolta Cuscino da Seduta Elegante"] = {
1244429,
},
["Set: Completo Azzurro del Cavalcavile"] = {
1244438,
},
["Set: Vesti del Vilciclista Visionario"] = {
1244440,
},
["Set: Completo del Fuoco Infernale del Vilrazziatore"] = {
1244442,
},
["Set: Completo Arcano del Vilrazziatore"] = {
1244445,
},
["Raccolta Pila di Ravioli dei Mushan"] = {
1244573,
},
["Raccolta Sedia di Orgrimmar Piccola"] = {
1244574,
},
["Raccolta Piatto di Kebab di Draco"] = {
1244575,
},
["Raccolta Piatto di Bestia dei Fiumi Arrosto"] = {
1244576,
},
["Raccolta Piatto di Fruttifiore di Valdrakken"] = {
1244577,
},
["Raccolta Piatto di Costolette di Bruffalo"] = {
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
["Raccolta Vaso di Fiori di Harandar Rustico"] = {
1244588,
},
["Raccolta Fungomarcio Luminoso"] = {
1244589,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Lighting_Brazier01_Unlit.m2"] = {
1244590,
},
["Spore Promettenti"] = {
1244614,
},
["Raccolta Porta Intagliata Elegante"] = {
1244954,
},
["Raccolta Traliccio di Legno con Rampicante Elfico"] = {
1244955,
},
["Raccolta Braciere di Segnalazione dei Pandaren"] = {
1245016,
},
["Raccolta Leggio dello Studioso dei Pandaren"] = {
1245017,
},
["Raccolta Libreria dello Studioso dei Pandaren"] = {
1245019,
},
["Raccolta Incensiere del Tempio di Giada"] = {
1245020,
},
["Raccolta Cancello degli Apexis"] = {
1245021,
},
["Raccolta Piedistallo di Dalaran"] = {
1245023,
},
["Raccolta Braciere Titanico della MADRE"] = {
1245024,
},
["Raccolta Occhio Catturato di N'zoth"] = {
1245026,
},
["Raccolta Libreria del Ramingo della Sapienza"] = {
1245027,
},
["Raccolta Dispensa dei Pandaren"] = {
1245028,
},
["Odio Spezzamente"] = {
1245148,
1246378,
},
["Destriero Agghiacciante del Cavaliere Senza Testa"] = {
1245197,
},
["Destriero Spaventoso del Cavaliere Senza Testa"] = {
1245198,
},
["Destriero Fiammante del Cavaliere Senza Testa"] = {
1245202,
},
["Destriero Benedetto del Cavaliere Senza Testa"] = {
1245205,
},
["Raccolta Cancello di Ferro delle Fauci di Drago"] = {
1245211,
},
["Raccolta Paletto di Pietra dei Pandaren"] = {
1245212,
},
["Raccolta Lampione di Pietra dei Pandaren"] = {
1245213,
},
["Raccolta Aquilone della Gru Rossa"] = {
1245214,
},
["Raccolta Lanterne di Carta a Sospensione"] = {
1245215,
},
["Raccolta Lanterna a Sospensione Fortunata"] = {
1245216,
},
["Raccolta Pentola di Mezzocolle"] = {
1245217,
},
["Raccolta Pozzo di Pan'don"] = {
1245218,
},
["Raccolta Panca del Viandante Fortunato"] = {
1245220,
},
["Raccolta Fontana del Drago del Tempio di Giada"] = {
1245221,
},
["Raccolta Barilotto di Birra Triplo Malto"] = {
1245222,
},
["Raccolta Tappeto del Girovago Pandaren"] = {
1245223,
},
["[DNT] [AUTOGEN] Collect Kun-Lai Lacquered Rickshaw - do not use - new asset"] = {
1245224,
},
["Raccolta Piedistallo di Kotmogu"] = {
1245225,
},
["Raccolta Globo del Potere di Kotmogu"] = {
1245226,
},
["Raccolta Carretto di Ravioli Senza Tempo"] = {
1245227,
},
["[DNT] [AUTOGEN] Collect Hanging Paper Lanterns - do not use - duplicate"] = {
1245228,
},
["Raccolta Bandiera da Duello dell'Alleanza"] = {
1245229,
},
["Raccolta Bandiera da Duello dell'Orda"] = {
1245230,
},
["Raccolta Bandiera delle Sentinelle Alargentea"] = {
1245231,
},
["Raccolta Bandiera dei Predoni Cantaguerra"] = {
1245232,
},
["[DNT] [AUTOGEN] Collect Kyrian Spirit Healer - DO NOT USE - NPC tech not ready yet"] = {
1245233,
},
["Raccolta Carrello della Miniera Strisciaterra"] = {
1245234,
},
["Raccolta Cristallo di Cavafonda"] = {
1245235,
},
["Raccolta Cannone Distorto dei K'areshi Disattivato"] = {
1245236,
},
["Raccolta Camino dei Pandaren"] = {
1245237,
},
["Raccolta Bandiera da Duello dello Sfidante"] = {
1245253,
},
["Raccolta Stendardo da Campo dell'Alleanza"] = {
1245254,
},
["Raccolta Stendardo dell'Alleanza Rinforzato"] = {
1245255,
},
["Raccolta Stendardo da Campo dell'Orda"] = {
1245256,
},
["Raccolta Stendardo dell'Orda Rinforzato"] = {
1245257,
},
["Raccolta Stendardo da Campo Incontestato"] = {
1245258,
},
["Raccolta Bandiera del Campo di Battaglia della Landa Fatua"] = {
1245259,
},
["Raccolta Potenziamento del Berserker"] = {
1245260,
},
["Raccolta Cristallo Viola Enigmatico"] = {
1245261,
},
["Raccolta Potenziamento del Guaritore"] = {
1245262,
},
["Raccolta Potenziamento del Corridore"] = {
1245263,
},
["Raccolta Letto del Pandaren Saggio"] = {
1245264,
},
["Raccolta Potenziamento del Guardiano"] = {
1245265,
},
["Raccolta Potenziamento Caotico"] = {
1245266,
},
["Raccolta Potenziamento Misterioso"] = {
1245267,
},
["Raccolta Lampione delle Paludi di Zangar"] = {
1245268,
},
["Raccolta Piccola Zolla di Funghi di Zangar"] = {
1245269,
},
["Raccolta Mensola di Zangar Resistente"] = {
1245270,
},
["Raccolta Albero Arancione delle Paludi di Zangar"] = {
1245272,
},
["Raccolta Ciotola Brillante di Funghi di Zangar"] = {
1245273,
},
["Raccolta Coppa Brillante di Funghi di Zangar"] = {
1245274,
},
["Raccolta Albero Blu delle Paludi di Zangar"] = {
1245275,
},
["Raccolta Albero Verde delle Paludi di Zangar"] = {
1245276,
},
["Raccolta Albero Viola delle Paludi di Zangar"] = {
1245277,
},
["Raccolta Albero Avvizzito delle Paludi di Zangar"] = {
1245278,
},
["Raccolta Albero Avvizzito Luminoso delle Paludi di Zangar"] = {
1245279,
},
["Raccolta Fungo di Zangar Pulsante"] = {
1245281,
},
["[DNT] [AUTOGEN] Collect Orange Spore Light - endeavor canceled (inside only)"] = {
1245282,
},
["[DNT] [AUTOGEN] Collect Spore Light - endeavor canceled (inside only)"] = {
1245283,
},
["Raccolta Stendardo Sfregiato dal Vuoto Galattico"] = {
1245285,
},
["Grifone di Norderon Adornato"] = {
1245357,
},
["Grifone di Picco dell'Aquila del Gran Sciamano"] = {
1245358,
},
["Grifone delle Alture dalle Piume Cineree"] = {
1245359,
},
["Guida dei Cieli Alardente"] = {
1245361,
},
["Calcabrezza Irascibile"] = {
1245370,
},
["Pietra del Vuoto di K'aresh"] = {
1245440,
},
["Volatile del Vuoto Scarlatto"] = {
1245517,
},
["Ricordo Cristallizzato"] = {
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
["Raccolta Chiosco del Mercante dei Nobili Oscuri"] = {
1245601,
},
["Raccolta Letto di Suramar Pregiato"] = {
1245603,
},
["Uro Astrale"] = {
1245604,
},
["Raccolta Biblioteca di Suramar"] = {
1245605,
},
["Raccolta Panca dei Nobili Oscuri"] = {
1245606,
},
["Raccolta Bancone di Arcavino"] = {
1245607,
},
["Pigmenti del Vento"] = {
1245621,
},
["Raccolta Cassa Laccata dei Pandaren"] = {
1245655,
},
["Raccolta Tenda del Picco della Serenità"] = {
1245656,
},
["Raccolta Campana Cerimoniale di Shaohao"] = {
1245657,
},
["Spore Bomba"] = {
1245662,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Decor_Pillow01_Destroyed.m2"] = {
1245802,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Furniture_BeanBag01_Destroyed.m2"] = {
1245803,
},
["Set: Collezione Agghiacciante del Cavaliere Senza Testa"] = {
1245880,
},
["Raccolta Lanterna dei Nobili Oscuri"] = {
1245894,
},
["Raccolta Palo per Recinzione di Suramar"] = {
1245895,
},
["Raccolta Candeliere di Suramar"] = {
1245896,
},
["Raccolta Sedile degli Shal'dorei"] = {
1245897,
},
["Raccolta Tappeto degli Shal'dorei Tradizionale Grande"] = {
1245898,
},
["Raccolta Tavolo di Suramar Adornato"] = {
1245899,
},
["Raccolta Tavolo di Suramar Adornato Coperto"] = {
1245900,
},
["Raccolta Tavolo di Suramar Quadrato"] = {
1245901,
},
["Raccolta Tavolo di Suramar Quadrato Coperto"] = {
1245902,
},
["Raccolta Tavolo di Suramar Piccolo Coperto"] = {
1245903,
},
["Raccolta Tavolo del Gioielliere dei Nobili Oscuri"] = {
1245904,
},
["Raccolta Tappeto degli Shal'dorei Tradizionale"] = {
1245905,
},
["Raccolta Tappeto degli Shal'dorei Circolare"] = {
1245906,
},
["Raccolta Mensola dei Nobili Oscuri"] = {
1245907,
},
["Raccolta Recinzione di Suramar"] = {
1245908,
},
["Raccolta Cella di Contenimento di Suramar"] = {
1245909,
},
["Raccolta Luce Stradale di Suramar"] = {
1245910,
},
["Raccolta Cassa del Magazzino di Suramar"] = {
1245912,
},
["Miniera di Dornic e Tagliere di Formaggi"] = {
1245993,
},
["Set: Collezione Spaventosa del Cavaliere Senza Testa"] = {
1246036,
},
["Set: Collezione Fiammante del Cavaliere Senza Testa"] = {
1246039,
},
["Set: Collezione Benedetta del Cavaliere Senza Testa"] = {
1246041,
},
["Raccolta Finestra di Suramar"] = {
1246069,
},
["Raccolta Tenda a Cielo Aperto degli Shal'dorei"] = {
1246070,
},
["Raccolta Trofeo del Drago Scheletrico di Tirosaldo"] = {
1246075,
},
["Valore Infuocato"] = {
1246166,
},
["Raccolta Manichino d'Allenamento dei Pandaren"] = {
1246181,
},
["Raccolta Boccale della Festa della Birra Tradizionale"] = {
1246265,
},
["Raccolta Manichino d'Allenamento dei Venthyr"] = {
1246266,
},
["Raccolta Tavolo di Pietra Draconico"] = {
1246267,
},
["Raccolta Tavolo di Pietra Pentagonale"] = {
1246268,
},
["Raccolta Candeliere di Valdrakken"] = {
1246269,
},
["Raccolta Barile Rinforzato di Valdrakken"] = {
1246270,
},
["Raccolta Cassa del Magazzino di Valdrakken"] = {
1246271,
},
["Raccolta Cassa del Magazzino di Valdrakken Lunga"] = {
1246272,
},
["Raccolta Recinzione di Valdrakken"] = {
1246273,
},
["Raccolta Palo per Recinzione di Valdrakken"] = {
1246274,
},
["Raccolta Vaso di Valdrakken Verdeggiante"] = {
1246275,
},
["Raccolta Fontana del Giardino di Valdrakken"] = {
1246276,
},
["Raccolta Telescopio di Thaldraszus"] = {
1246277,
},
["Raccolta Letto a Nido Draconico"] = {
1246278,
},
["Collect [DNT] Valdrakken Bookcase - DO NOT USE - newer asset in place"] = {
1246279,
},
["Raccolta Lampadario di Valdrakken"] = {
1246280,
},
["Raccolta Tomi del Dracthyr Studioso"] = {
1246281,
},
["Raccolta Letteratura dello Stormo dei Draghi Blu"] = {
1246282,
},
["Raccolta Letteratura dello Stormo dei Draghi Verdi"] = {
1246283,
},
["Raccolta Letteratura dello Stormo dei Draghi Rossi"] = {
1246284,
},
["Raccolta Tappeto Circolare Draconico"] = {
1246285,
},
["Raccolta Bandito con un Braccio Solo Non Letale"] = {
1246286,
},
["[DNT] [AUTOGEN] Collect DuelingFlag_HousingProp.m2 - DO NOT USE - tester asset"] = {
1246287,
},
["Raccolta Il Grande Tesoro"] = {
1246288,
},
["Raccolta Portale per la Dannazione"] = {
1246289,
},
["M3DDY Tascabile"] = {
1246312,
},
["Evocazione: Meddy"] = {
1246335,
},
["Arsenale: Armamenti Logori del Martello del Crepuscolo"] = {
1246619,
},
["Pozione dell'Erudito"] = {
1246679,
},
["Pozione dell'Energia"] = {
1319562,
},
["Misura della Corruzione"] = {
1246762,
},
["Raccolta Tavolo del Magazzino di Brezza Aguzza"] = {
1246777,
},
["Volatile del Vuoto Azzurro"] = {
1246781,
},
["Divisa del Calcaluce"] = {
1246785,
},
["Lira dei Sin'dorei Ingioiellata"] = {
1246891,
},
["Statua degli Alti Nobili Risplendente"] = {
1246892,
},
["Replica del Murale degli Haranir"] = {
1246893,
},
["Clessidra dei Sin'dorei Lucente"] = {
1246894,
},
["Piccone Animato dei Sin'dorei"] = {
1246902,
},
["Deposito di Posta dei Ren'dorei"] = {
1246903,
},
["Martello Animato dei Sin'dorei"] = {
1246906,
},
["Tomo Magico Thalassiano"] = {
1246907,
},
["Fuoco da Campo di Radici Infuocate"] = {
1246908,
},
["Vino Solare Thalassiano Autoversante"] = {
1246909,
},
["Cuscino di Lunargenta Raffinato"] = {
1246919,
},
["Set: Collezione Cerimoniale dei Barbabronzea"] = {
1246924,
},
["Set: Collezione Cerimoniale dell'Oratore"] = {
1246928,
},
["Bisaccia di Pelle del Calcavuoto"] = {
1246929,
},
["Letto a Baldacchino degli Haranir"] = {
1246939,
},
["Tavolo Semplice degli Haranir"] = {
1246940,
},
["Tappeto degli Haranir Ricucito"] = {
1246941,
},
["Sedia degli Haranir Robusta"] = {
1246942,
},
["Cuscino di Cuoio degli Haranir Sontuoso"] = {
1246943,
},
["Set: Collezione Cerimoniale dei Granmartello"] = {
1246946,
},
["Set: Collezione Cerimoniale dei Ferroscuro"] = {
1246951,
},
["Essenza Ombrale"] = {
1246966,
},
["Raccolta Scrigno di Roccavento"] = {
1246969,
},
["Raccolta Tavolo di Legno Grande di Roccavento"] = {
1246970,
},
["Raccolta Panca di Legno di Roccavento"] = {
1246971,
},
["Raccolta Sgabello di Legno di Roccavento"] = {
1246972,
},
["Raccolta Tavolo di Legno di Roccavento"] = {
1246973,
},
["Raccolta Macigno dalla Cima Arrotondata"] = {
1246974,
},
["Raccolta Macigno Piatto"] = {
1246975,
},
["Raccolta Macigno di Collina"] = {
1246976,
},
["Raccolta Cartello di Punta della Fondazione"] = {
1247068,
},
["Raccolta Lama dei Kaldorei Ornamentale"] = {
1247069,
},
["Raccolta Raffineria di Kafa dei Grumyan"] = {
1247070,
1262463,
},
["Raccolta Tenda dei Grumyan"] = {
1247071,
},
["Raccolta Pila di Tazze da Kafa"] = {
1247072,
},
["Raccolta Lattiera da Kafa"] = {
1247073,
1262469,
},
["Raccolta Insegna dell'Abracadabar"] = {
1247074,
1262470,
},
["Raccolta Tavolo da Kafa di Dalaran"] = {
1247075,
1262474,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Structure_Statue02.m2"] = {
1247076,
},
["Pilone della Stasi"] = {
1247083,
},
["Ammantato dalle Ombre"] = {
1247091,
},
["Dono del Tecnomante"] = {
1247093,
},
["Tamburo dei Legami Rinnovati"] = {
1247311,
},
["Raccolta Supporto per Barilotto di Roccavento"] = {
1247323,
},
["Raccolta Cesto Intrecciato delle Marche Occidentali"] = {
1247324,
},
["Raccolta Padiglione di Roccavento"] = {
1247325,
},
["Raccolta Traliccio e Bacinella di Roccavento"] = {
1247326,
},
["Raccolta Traliccio Arcuato di Roccavento"] = {
1247327,
},
["Raccolta Latrina di Legno"] = {
1247328,
},
["Raccolta Scaffale dello Scriba Kaldorei"] = {
1247329,
},
["Raccolta Fuoco da Campo per Cucinare"] = {
1247331,
},
["Raccolta Palma Succulenta di Brezza Aguzza"] = {
1247332,
},
["Raccolta Cactus Combattente di Brezza Aguzza"] = {
1247333,
},
["Raccolta Rotolacampo di Brezza Aguzza"] = {
1247334,
},
["Raccolta Palma di Brezza Aguzza"] = {
1247335,
},
["Raccolta Cespuglio di Mirtilli di Nagrand"] = {
1247336,
},
["Raccolta Cespuglio di Hosta delle Savane"] = {
1247337,
},
["Raccolta Albero di Lanciafuoco di Azshara"] = {
1247338,
},
["Raccolta Zolla d'Erba di Brezza Aguzza Inspessita"] = {
1247339,
},
["Raccolta Cactus di Durotar Fiorente"] = {
1247340,
},
["Raccolta Acacia di Brezza Aguzza"] = {
1247341,
},
["Raccolta Biancespuglio di Elwynn"] = {
1247342,
},
["Raccolta Gobbero di Brezza Aguzza"] = {
1247343,
},
["Raccolta Fiori d'Astro del Tramonto"] = {
1247344,
},
["Raccolta Pennello Rosa di Brezza Aguzza"] = {
1247345,
},
["Raccolta Rosacupa"] = {
1247346,
},
["Raccolta Cespuglio di Bacchevespro"] = {
1247347,
},
["Raccolta Cespuglio d'Ombra di Boscovespro"] = {
1247348,
},
["Raccolta Edera con Graticcio Rampicante"] = {
1247349,
},
["Raccolta Arbusto di Sicomoro di Boscovespro"] = {
1247350,
},
["Raccolta Fiore della Fioritura Spirituale"] = {
1247351,
},
["Raccolta Rosa Gilneana Rosa"] = {
1247352,
},
["Raccolta Cespuglio dell'Alba di Lunargenta"] = {
1247353,
},
["Raccolta Zolla d'Erba Fiorita di Punta della Fondazione"] = {
1247354,
},
["Raccolta Mucchio di Foglie Autunnali"] = {
1247355,
},
["Raccolta Castagno Giovane"] = {
1247356,
},
["Raccolta Cespuglio Fiammeggiante di Brezza Aguzza"] = {
1247357,
},
["Raccolta Pietra Commemorativa Draconica"] = {
1247358,
},
["Raccolta Specchio Grande del Drago"] = {
1247359,
},
["Raccolta Sgabello di Pietra di Valdrakken"] = {
1247360,
},
["Raccolta Trono Dorato di Valdrakken"] = {
1247361,
},
["Raccolta Set da Tè del Dracthyr Elegante"] = {
1247362,
},
["Raccolta Forziere del Tesoro dei Draghi"] = {
1247363,
},
["Raccolta Tenda del Mercato di Valdrakken"] = {
1247364,
},
["Raccolta Cassa di Legno Elfica"] = {
1247365,
},
["Raccolta Banco da Lavoro di Roccavento"] = {
1247389,
},
["Raccolta Scrivania del Runografo della Contea del Nord"] = {
1247390,
},
["Raccolta Tenda dell'Orefice"] = {
1247391,
},
["Raccolta Cuccia di Legno"] = {
1247392,
},
["Raccolta Letto del Soldato dell'Alleanza"] = {
1247393,
},
["Raccolta Carretto del Ricettatore di Roccavento"] = {
1247394,
},
["Valore Bruciante"] = {
1247422,
},
["Probabilità di Critico Rinnovata"] = {
1247568,
},
["Celerità Rinnovata"] = {
1247569,
},
["Maestria Rinnovata"] = {
1247570,
},
["Versatilità Rinnovata"] = {
1247571,
},
["[DNT] Freedom"] = {
1247603,
},
["Dono di Shadra"] = {
1247624,
},
["Stella Imbottigliata"] = {
1247681,
},
["Raccolta Sedia da Spiaggia dei Goblin Rilassante con Portabicchiere"] = {
1247660,
},
["Raccolta Sgabello di Amirdrassil"] = {
1247661,
},
["Bombardiere della Festa della Birra"] = {
1247662,
},
["Raccolta Scaffale Elfico Adorabile"] = {
1247666,
},
["Trappola di Traslazione Artigianale"] = {
1247687,
},
["Set: Piastre del Capitano Sfregiato dal Vuoto"] = {
1247748,
},
["Set: Tenuta Feroce dell'Assalitore Sfregiato dal Vuoto"] = {
1247749,
},
["Set: Completo della Lama Sfregiata dal Vuoto"] = {
1247750,
},
["Set: Fasce Avvolgenti del Veggente Sfregiato dal Vuoto"] = {
1247751,
},
["Set: Pacchetto di Mantelli Eterei"] = {
1247772,
},
["Set: Scorta di Nastri di K'aresh"] = {
1247776,
},
["Set: Cassa di Mantelli Eterei"] = {
1247779,
},
["Raccolta Recinzione di Elwynn"] = {
1247780,
},
["Raccolta Palo per Recinzione di Elwynn"] = {
1247781,
},
["Raccolta Carretto del Cibo di Borgodoro"] = {
1247782,
},
["Raccolta Portacandela del Viandante di Città"] = {
1247783,
},
["Raccolta Barile della Contea del Nord"] = {
1247784,
},
["Raccolta Cassa del Magazzino di Legno"] = {
1247785,
},
["Raccolta Tavolo da Disegno dell'Architetto"] = {
1247786,
},
["Raccolta Rastrelliera delle Armi di Roccavento"] = {
1247787,
},
["Raccolta Zolla d'Erba di Elwynn"] = {
1247788,
},
["Raccolta Estensione d'Erba di Elwynn"] = {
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
["Raccolta Testa di Zannapiatta di Nesingwary da Parete"] = {
1247793,
},
["Raccolta Testa d'Alce di Nesingwary da Parete"] = {
1247794,
},
["Raccolta Rotonda Corrotta dal Vuoto"] = {
1247795,
},
["Raccolta Sedia di Legno Grezza"] = {
1247796,
},
["Raccolta Zolla d'Erba Piccola di Elwynn"] = {
1247797,
},
["Raccolta Cassa del Tesoro della Serpe delle Nubi Dorata"] = {
1248037,
},
["Raccolta Rastrelliera delle Armi delle Cinque Albe"] = {
1248039,
},
["Raccolta Santuario delle Cinque Albe del Pesce Fumante"] = {
1248040,
},
["Raccolta Carretto della Zuppa degli Zampa Forte"] = {
1248041,
},
["Raccolta Lanterna di Ferro Incappucciata"] = {
1248042,
},
["Raccolta Lampione di Roccavento"] = {
1248043,
},
["Raccolta Replica dell'Altare del Vilsangue"] = {
1248044,
},
["[DNT] [AUTOGEN] Collect Dreadscar Battle Planning Map - do not use - new asset"] = {
1248045,
},
["Raccolta Tavolo di Pianificazione delle Cinque Albe"] = {
1248046,
},
["Raccolta Stendardo della Mietitura Oscura"] = {
1248047,
},
["Abiti del Corsaro Sartiesalate"] = {
1248104,
},
["Piantina Distorta dal Fatuo"] = {
1248307,
},
["Estrazione Fibra"] = {
1248106,
},
["Raccolta Gong del Monastero"] = {
1248166,
},
["Raccolta Libreria di Malosfregio"] = {
1248167,
},
["Raccolta Pedana di Malosfregio"] = {
1248168,
},
["Raccolta Maschera Tiki Furiosa"] = {
1248176,
},
["Raccolta Maschera Vudù Misteriosa"] = {
1248177,
},
["Raccolta Maschera degli Amani Toccata dallo Spirito"] = {
1248178,
},
["Raccolta Tavolo del Vuoto Cosmico"] = {
1248179,
},
["Raccolta Statua degli Alti Nobili Risplendente"] = {
1248180,
},
["Set: Paramenti Alati della Sentinella Cava"] = {
1248215,
},
["Set: Vilmanto Brutale del Mastino Ardente"] = {
1248220,
},
["Set: Piumaggio della Madre Aquila"] = {
1248221,
},
["Set: Mantelli Runici Immacolati del Plasmamagie"] = {
1248223,
},
["Set: Sudari dell'Alfiere della Mezzanotte"] = {
1248224,
},
["Set: Acume Effimero dell'Augure"] = {
1248225,
},
["Set: Brezza delle Tempeste Cadute"] = {
1248226,
},
["Set: Mantelli Dorati del Battaglione Lucente"] = {
1248228,
},
["Set: Ricordi di una Stella Morente"] = {
1248230,
},
["Set: Cappe dell'Eclissi Improvvisa"] = {
1248231,
},
["Set: Scialli della Furia Canalizzata"] = {
1248232,
},
["Set: Follia Onniveggente dell'Inquisitore"] = {
1248233,
},
["Set: Mantelli dell'Arma Vivente"] = {
1248234,
},
["Divisa del Calcavuoto"] = {
1248235,
},
["Raccolta Braciere a Sospensione dei Tauren"] = {
1248238,
},
["Cornocresta dei Kalu'ak"] = {
1248309,
},
["Set: Paramenti del Veggente Slegato"] = {
1248310,
},
["Set: Abiti della Lama Slegata"] = {
1248311,
},
["Set: Dotazione dell'Assalitore Slegato"] = {
1248312,
},
["Set: Corazza Completa del Capitano Slegato"] = {
1248313,
},
["Raccolta Planetario Meccanico della Mietitura Oscura"] = {
1248330,
},
["Raccolta Candeliere Fumoso"] = {
1248448,
},
["Pergamena del Tempio di Zin-Malor"] = {
1248495,
},
["Segnale per Astre"] = {
1248496,
},
["Sacca Senza Fondo dell'Entropia"] = {
1248507,
},
["Titolo della Celebrazione di Bronzo: Entusiasta di Khaz Algar"] = {
1248520,
},
["Barile Robusto dei Ren'dorei"] = {
1248619,
},
["Panca di Bronzo Confortevole"] = {
1248620,
},
["Tomo Fluttuante Toccato dal Vuoto"] = {
1248621,
},
["Scaffale Casalingo dei Sin'dorei"] = {
1248622,
},
["Penna del Compositore Vivace"] = {
1248623,
},
["Pergamena Aperta dei Sin'dorei"] = {
1248624,
},
["Libro di Cantoeterno Dorato"] = {
1248625,
},
["Piuma di Fenice dei Sin'dorei"] = {
1248626,
},
["Mensole Casalinghe"] = {
1248627,
},
["Pergamena a Sospensione Selvaggia"] = {
1248628,
},
["Cartello di Harandar"] = {
1248630,
},
["Libreria Torreggiante Magnifica"] = {
1248631,
},
["Assemblamento Copricapo"] = {
1248651,
},
["Equipaggiamento Fantasma"] = {
1263310,
},
["Mucchio di Cronoquesiti"] = {
1248769,
},
["Set: Completo Consumato del Cultista del Crepuscolo"] = {
1248993,
},
["Bacchetta delle Proporzioni Ridotte"] = {
1248999,
},
["Raccolta Replica della Forgia Maledetta dei Nathrezim"] = {
1249083,
},
["Raccolta Replica della Forgia di Odyn"] = {
1249084,
},
["Raccolta Poggialama degli Illidari"] = {
1249085,
},
["Raccolta Braciere della Rocca Celeste"] = {
1249086,
},
["Raccolta Tavolo di Guerra della Rocca Celeste"] = {
1249087,
},
["Raccolta Stendardo degli Illidari"] = {
1249088,
},
["Raccolta Teschio Sentinella degli Illidari"] = {
1249089,
},
["Raccolta Stendardo dei Valarjar"] = {
1249090,
},
["Raccolta Barilotto delle Celebrazioni dei Valarjar"] = {
1249091,
},
["Raccolta Muro di Scudi dei Valarjar"] = {
1249092,
},
["[DNT] Turn Snapdragons"] = {
1249137,
},
["Pergamena del Vigore"] = {
1249178,
},
["Raccolta Mappa d'Esplorazione della Vilmartello"] = {
1249218,
},
["Raccolta Incensiere del Conservatore"] = {
1249225,
},
["Raccolta Rastrelliera delle Armi dei Dracthyr"] = {
1249226,
},
["Raccolta Tappeto Elegante dell'Evocatore"] = {
1249227,
},
["Raccolta Stendardo d'Opale del Potenziatore"] = {
1249228,
},
["Raccolta Tavolo dell'Artigiano Draconico"] = {
1249229,
},
["Raccolta Voliera delle Viverne dei Venti"] = {
1249231,
},
["Raccolta Rastrelliera di Lance della Rocca Celeste"] = {
1249232,
},
["Raccolta Specchio da Terra Elfico"] = {
1249242,
},
["Raccolta Statua del Sin'dorei Riverente"] = {
1249243,
},
["Dundun"] = {
1249256,
1298951,
},
["Raccolta Replica del Tomo dei Vilsegreti"] = {
1249367,
},
["Bruciatura Solare"] = {
1249369,
},
["Canto del Mare"] = {
1249457,
},
["Accordo - Cartello Zo"] = {
1249462,
1249463,
},
["Accordo - Cartello Ba"] = {
1249465,
1249466,
},
["Accordo - Cartello Om"] = {
1249467,
1249468,
},
["Stile Gioioso - Etereo"] = {
1249469,
},
["Trasmutante del Cartello"] = {
1249473,
},
["Pergamena degli Elementi"] = {
1249538,
},
["Pergamena della Fluidità"] = {
1249541,
},
["Set: La Collezione Invernale del Nobile"] = {
1249608,
},
["Set: La Collezione Invernale del Marinaio"] = {
1249611,
},
["Set: La Collezione Invernale di Drustvar"] = {
1249614,
},
["Set: Collezione Invernale Toccata dal Vuoto"] = {
1249622,
},
["Raccolta Sacca di Rifornimenti degli Amani"] = {
1249653,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Crafting_Tool03.m2"] = {
1249654,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Storage_Barrel01.m2"] = {
1249655,
},
["Raccolta Barile Fungariano"] = {
1249656,
},
["Consegna Regalo"] = {
1249821,
},
["Raccolta Cartello Stradale di Punta della Fondazione"] = {
1249842,
},
["Raccolta Cartello Direzionale di Punta della Fondazione"] = {
1249843,
},
["Raccolta Braciere del Devastatore"] = {
1249844,
},
["Vackpack [DNT]"] = {
1249861,
},
["Set: Completo da Abitante della Foresta"] = {
1250083,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Lighting_Lantern01.m2"] = {
1250086,
},
["Raccolta Benvenuto Dorato dei Sin'dorei"] = {
1250092,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Lighting_Lantern01_Unlit.m2"] = {
1250093,
},
["Set: Completo da Abitante di Mare"] = {
1250109,
},
["Set: Completo da Abitante di Campagna"] = {
1250112,
},
["Set: Completo da Abitante di Città"] = {
1250113,
},
["Raccolta Poggiapiedi di Legno Piccolo"] = {
1250219,
},
["Raccolta Rastrelliera delle Armi Zannuta"] = {
1250220,
},
["Raccolta Vasca da Bagno di Orgrimmar Vuota"] = {
1250221,
},
["Raccolta Placca di Pietra Runica"] = {
1250222,
},
["11.2 Delves - Fungarians01 - V04 - Pickup and Carry Object: Send Event (Hufton)"] = {
1250281,
},
["Cornocresta a Prova di Balena"] = {
1250285,
},
["Cornocresta Cavalcaghiacci"] = {
1250287,
},
["Cornocresta Solcarupi"] = {
1250288,
},
["Raccolta Rastrelliera delle Armi del Rifugio Tirosaldo"] = {
1250326,
},
["Raccolta Replica del Tomo degli Antichi"] = {
1250327,
},
["Raccolta Mappa dei Piani della Spada d'Ebano"] = {
1250328,
},
["Raccolta Tomo della Spada d'Ebano"] = {
1250329,
},
["Raccolta Tavolo da Lavoro di Acherus"] = {
1250330,
},
["Raccolta Rastrelliera delle Armi della Spada d'Ebano"] = {
1250332,
},
["Raccolta Quadro \"Beatitudine Autunnale Eterna\""] = {
1250343,
},
["Raccolta Quadro \"Cuore di Quel'Thalas\""] = {
1250344,
},
["Raccolta Quadro \"Cittadella del Vuoto Interminabile\""] = {
1250345,
},
["Raccolta Quadro \"Baluardo della Foresta\""] = {
1250346,
},
["Raccolta Quadro \"Il Sottobosco Verdeggiante\""] = {
1250347,
},
["Raccolta Replica della Forgia delle Anime di Acherus"] = {
1250348,
},
["Raccolta Stendardo della Spada d'Ebano"] = {
1250349,
1256817,
},
["Raccolta Replica dell'Altare della Caccia Eterna"] = {
1250352,
},
["Raccolta Esposizione dell'Arciere del Sentiero Invisibile"] = {
1250353,
},
["Raccolta Replica dei Racconti di Caccia"] = {
1250354,
},
["Raccolta Stendardo del Sentiero Invisibile"] = {
1250355,
},
["Scarabollino"] = {
1250360,
},
["Zampaseta"] = {
1250361,
},
["Rospo della Rovina"] = {
1250362,
},
["Pangoletto"] = {
1250363,
},
["Cucciolo di Dragofalco Verde"] = {
1250365,
},
["Sporofago Azzurro"] = {
1250366,
},
["Sanguisuga della Palude Viola"] = {
1250367,
1267222,
},
["Sanguisuga della Palude Verde"] = {
1250368,
},
["Cucciolo di Faucertola Nera"] = {
1250369,
},
["Patagirino Marrone Chiaro"] = {
1250371,
},
["Strisciabosco Marrone Chiaro"] = {
1250373,
},
["Cucciolo di Akil"] = {
1250374,
},
["Raccolta Candela del Tirisgarde"] = {
1250389,
},
["Raccolta Mappa di Guerra del Tirisgarde"] = {
1250390,
},
["Raccolta Braciere del Tirisgarde"] = {
1250391,
},
["Raccolta Stendardo dei Plasmasogni"] = {
1250392,
},
["Raccolta Talea del Seme delle Ere"] = {
1250393,
},
["Ur'zul Vincolato alla Bile"] = {
1250481,
},
["Ur'zul Spettrale"] = {
1250482,
},
["Ondata di Calore Alardente"] = {
1250508,
},
["Nucleo della Spira di Luce"] = {
1250527,
},
["Fiasca del Trasportatore Merci"] = {
1250533,
},
["Eco della Sventura"] = {
1250541,
},
["Sigillo dello Straziamente"] = {
1250546,
},
["Mandato dell'Esecuzione del Vuoto"] = {
1250557,
},
["Gancio Storto di Ganks"] = {
1254193,
1255379,
},
["Stendardo di Guerra di Kroluk"] = {
1250563,
},
["Ultimo Ruggito di Xathuux"] = {
1250564,
},
["Rabbia di Nalorakk"] = {
1250567,
},
["Raccolta Replica dell'Altare dei Re Antichi"] = {
1250570,
},
["Raccolta Stendardo della Mano d'Argento"] = {
1250571,
},
["Raccolta Tappeto da Corridoio del Santuario della Luce"] = {
1250572,
},
["Raccolta Replica del Libram dei Re Antichi"] = {
1250573,
},
["Raccolta Candelabro del Santuario della Luce"] = {
1250574,
},
["Raccolta Tributo ai Caduti della Mano d'Argento"] = {
1250575,
},
["Raccolta Rastrelliera delle Armi della Mano d'Argento"] = {
1250576,
},
["Scistodorso Fuori Fase"] = {
1250578,
},
["Raccolta Stendardo del Tirisgarde"] = {
1250579,
},
["Seme della Natura Famelica"] = {
1250580,
1259351,
},
["Replicatore di Gelatine"] = {
1250584,
},
["Fiamma Vincolante"] = {
1250587,
1283373,
},
["Bacino di Permagelo"] = {
1250588,
},
["Piaga Brulicante"] = {
1250589,
},
["Medicina Micolica"] = {
1250591,
},
["Raccolta Lapide di Punta della Fondazione"] = {
1250592,
},
["Raccolta Lapide di Punta della Fondazione Piccola"] = {
1250593,
},
["Raccolta Lapide di Punta della Fondazione Alta"] = {
1250594,
},
["Raccolta Lapide di Punta della Fondazione Grande"] = {
1250595,
},
["Sussurro della Presenza del Vespro"] = {
1250596,
},
["Cuore del Vento"] = {
1250599,
},
["Occhio del Vuoto Sommerso"] = {
1250601,
},
["Ricettacolo d'Anime"] = {
1250602,
},
["Virgulto dell'Auroradice"] = {
1250604,
},
["Raccolta Pozzo di Vuoto del Conclave di Lucefatua"] = {
1250677,
},
["Raccolta Piedistallo del Conclave"] = {
1250678,
},
["Raccolta Pozzo di Luce di Lucefatua"] = {
1250679,
},
["Raccolta Altare del Guardiano Evocato"] = {
1250680,
},
["Raccolta Tomo del Corrotto"] = {
1250681,
},
["Arcavino Riserva di Dama Marilin"] = {
1257884,
},
["Spuntino Perpetuo"] = {
1250721,
},
["Innesto di Luce"] = {
1250731,
},
["Draco dei Thorignir"] = {
1250740,
},
["Abbraccio della Notte"] = {
1250761,
},
["Raccolta Trono del Signore dei Vrykul"] = {
1250856,
},
["Raccolta Comunicatore Olografico della Legione"] = {
1250858,
},
["Raccolta Catena di Vilacciaio a Sospensione"] = {
1250859,
},
["Raccolta Viltorcia della Legione"] = {
1250860,
},
["Raccolta Fossa della Corruzione"] = {
1250861,
},
["Raccolta Vilbraciere della Legione"] = {
1250862,
},
["Aggiunta Modificatore Chiave del Potere: Vespro dell'Infinito"] = {
1250864,
},
["Aggiunta Modificatore Chiave del Potere: Flussi Temporali Manifesti"] = {
1250865,
},
["Aggiunta Modificatore Chiave del Potere: Riflessi del Crepuscolo"] = {
1250866,
},
["Pietra del Ritorno del Corridore nel Tempo"] = {
1250878,
},
["Basilisco di Fagliaroccia"] = {
1250879,
},
["Basilisco di Vilardesia"] = {
1250880,
},
["Basilisco d'Acquamarina"] = {
1250881,
},
["Inseguitore Maligno degli Illidari"] = {
1250882,
},
["Calcapiaga degli Illidari"] = {
1250884,
},
["Grancorno delle Alture"] = {
1250886,
},
["Set: Spallacci Foderati del Veggente Desertico"] = {
1250890,
},
["Set: Cappe Antiche dei Reshii"] = {
1250891,
},
["Lancio Volantino"] = {
1250893,
},
["Raccolta Catena di Vilacciaio Verticale"] = {
1251031,
},
["Raccolta Forchetta Proibita"] = {
1251048,
1262486,
},
["Raccolta Cavalletto da Tortura della Legione"] = {
1251177,
},
["Raccolta Viltorcia del Signore degli Eredar"] = {
1251178,
},
["Raccolta Arazzo di Cuoio Zannuto"] = {
1251179,
},
["Raccolta Pelliccia Stendardo di Brezza Aguzza"] = {
1251180,
},
["Raccolta Altare delle Fiamme Corrotte"] = {
1251181,
},
["Raccolta Incudine del Plasmacciaio Draconico"] = {
1251182,
},
["Raccolta Replica del Martello di Grathardormu"] = {
1251184,
},
["Raccolta Innaffiatoio per Pollice Verde"] = {
1251185,
1262485,
},
["Raccolta Leggio del Banditore d'Asta Draconico"] = {
1251186,
1262487,
},
["Raccolta Vessillo del Custode d'Ossidiana"] = {
1251187,
1262488,
},
["Raccolta Vessillo dell'Artiglio Oscuro"] = {
1251188,
},
["Raccolta Zampa di Montone Arrosto"] = {
1251189,
1262489,
},
["Raccolta Carrello del Mercante Draconico"] = {
1251190,
1262490,
},
["Raccolta Bilancia di Precisione dell'Artigiano"] = {
1251191,
},
["Raccolta Cristallo Didattico dell'Asilo della Guerra"] = {
1251192,
1262491,
},
["Raccolta Dispositivo del Weyrn Antico"] = {
1251193,
},
["Aquila delle Cime di Alto Monte"] = {
1251255,
},
["Manafiera Fagliagelo"] = {
1251257,
},
["Aggiunta Modificatore Chiave del Potere: Potenziamento Tirannico"] = {
1251259,
},
["Manafiera del Pozzo Oscuro"] = {
1251264,
},
["Manafiera Arcabacca"] = {
1251265,
},
["Manta del Mana Vilsfregiata"] = {
1251279,
},
["Manta del Mana Denterosso"] = {
1251281,
},
["Manta del Mana Albina"] = {
1251283,
},
["Manta del Mana Luminosa"] = {
1251284,
},
["Corsiero del Crepuscolo"] = {
1251295,
},
["Cercasole Dorato"] = {
1251297,
},
["Corsiero Turchese"] = {
1251298,
},
["Incubo Buiocupo"] = {
1251300,
},
["Destriero d'Ossa del Trionfo"] = {
1251305,
},
["Destriero d'Ossa della Carneficina"] = {
1251307,
},
["Destriero d'Ossa della Piaga"] = {
1251309,
},
["Destriero d'Ossa dell'Oblio"] = {
1251311,
},
["Raccolta Paravento di Lunargenta"] = {
1251353,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Decor_Screen02.m2"] = {
1251354,
},
["Raccolta Paravento di Chiarolegno Cremisi"] = {
1251355,
},
["Talbuk Cornalunghe Scuro"] = {
1251396,
},
["Calcarovina di Granato"] = {
1251397,
},
["Talbuk Cornalunghe Zoccolotetro"] = {
1251398,
},
["Talbuk Cornalunghe Argussiano"] = {
1251399,
},
["Talbuk Cornalunghe di Berillio"] = {
1251400,
},
["Solpiuma Amani"] = {
1251433,
},
["Raccolta Mobiletto dello Speziale dei Senza Corona"] = {
1251442,
},
["Raccolta Rifornimenti dello Speziale dei Senza Corona"] = {
1251443,
},
["Raccolta Stendardo dei Senza Corona"] = {
1251444,
},
["Raccolta Tavolo di Pianificazione dei Senza Corona"] = {
1251445,
},
["Raccolta Replica del Crogiolo dei Senza Corona"] = {
1251446,
},
["Raccolta Copia Rubata del Libro Mastro del Sangue"] = {
1251447,
},
["Raccolta Stendardo del Conclave di Lucefatua"] = {
1251449,
},
["Raccolta Replica dell'Altare di Luce e Ombra"] = {
1251450,
},
["Raccolta Replica della Parola del Conclave"] = {
1251451,
},
["Raccolta Pergamena del Conclave"] = {
1251452,
},
["Raccolta Traliccio del Giardino Lussureggiante"] = {
1251453,
},
["Raccolta Uovo Fungino Colorato"] = {
1251454,
},
["Raccolta Uovo Punteggiato Colorato"] = {
1251455,
},
["Raccolta Uovo Striato Colorato"] = {
1251456,
},
["Raccolta Luce da Soffitto del Bocciolo Primaverile"] = {
1251457,
},
["Raccolta Scaffale del Bocciolo Primaverile"] = {
1251458,
},
["Energia del Sole"] = {
1251504,
},
["Naloki"] = {
1251593,
},
["Raccolta Colonna di Cristallo Cremisi"] = {
1251604,
},
["Raccolta Nucleo di Cristallo Cremisi"] = {
1251605,
},
["Raccolta Frammento di Cristallo Cremisi"] = {
1251606,
},
["Invocatore del Vento Amani"] = {
1251630,
},
["Set: Collezione da Abitante della Foresta"] = {
1251631,
},
["Set: Collezione da Abitante di Mare"] = {
1251633,
},
["Set: Collezione da Abitante di Campagna"] = {
1251635,
},
["Set: Collezione da Abitante di Città"] = {
1251636,
},
["Raccolta Forgia dell'Artigiano Draconico"] = {
1251637,
},
["Raccolta Tavolo della Locanda di Brezza Aguzza Piccolo"] = {
1251638,
},
["Raccolta Altare Elementale del Maelstrom"] = {
1251639,
},
["Raccolta Replica delle Parole di Vento e Terra"] = {
1251640,
},
["Raccolta Piedistallo della Saggezza del Maelstrom"] = {
1251641,
},
["Raccolta Pellicce del Chiaroveggente"] = {
1251642,
},
["Raccolta Stendardo del Maelstrom"] = {
1251643,
},
["Aspirazione Seta"] = {
1251647,
},
["Raccolta Candeliere a Sospensione con Corna"] = {
1251656,
},
["Glugot delle Alture"] = {
1251680,
},
["Tacchino Bizzaro"] = {
1251685,
},
["Tacchino Guerriero Melanzana"] = {
1251689,
},
["Tacchino Pregiato"] = {
1251690,
},
["Planabosco Calagelo"] = {
1251697,
},
["Dragone di Mana Viola"] = {
1251746,
},
["Planabosco Cenerciuffo"] = {
1251762,
},
["Planabosco Frondatetra"] = {
1251764,
},
["Planabosco Bocciolramo"] = {
1251765,
},
["Dragone di Mana Blu"] = {
1251770,
},
["Dragone di Mana Iracondo"] = {
1251771,
},
["Dragone di Mana del Vuoto"] = {
1251782,
},
["Guidone della Compagnia della Luce"] = {
1251817,
},
["Cuore della Fame Antica"] = {
1251822,
},
["Spinta Aerea di Akil'zon"] = {
1251827,
},
["Raccolta Pezzi di Legno Dipinti"] = {
1251879,
},
["Raccolta Pila di Pezzi di Legno Dipinti"] = {
1251880,
},
["Raccolta Arco Cenariano"] = {
1251881,
},
["Raccolta Mappa d'Esplorazione del Circolo della Terra"] = {
1251882,
},
["Raccolta Campane del Vento del Maelstrom"] = {
1251884,
},
["Set: Stoffa del Guerrafondaio Forgiato"] = {
1251895,
},
["Set: Cuoio del Guerrafondaio Forgiato"] = {
1251896,
},
["Set: Maglia del Guerrafondaio Forgiato"] = {
1251897,
},
["Set: Piastre del Guerrafondaio Forgiato"] = {
1251898,
},
["Arsenale: Armi del Guerrafondaio Forgiato"] = {
1251899,
},
["Raccolta Zaino del Viaggiatore di Bel'ameth"] = {
1251901,
},
["Barriera della Pietra del Vuoto"] = {
1251903,
},
["Smerrrgl"] = {
1251934,
},
["Matrice Protettiva della Pietra del Vuoto"] = {
1251983,
},
["Set: Stoffa del Guerrafondaio Stimato"] = {
1252052,
},
["Set: Cuoio del Guerrafondaio Stimato"] = {
1252055,
},
["Set: Maglia del Guerrafondaio Stimato"] = {
1252056,
},
["Set: Piastre del Guerrafondaio Stimato"] = {
1252057,
},
["Arsenale: Armi del Guerrafondaio Stimato"] = {
1252059,
},
["Set: Stoffa del Guerrafondaio Astrale"] = {
1252066,
},
["Set: Cuoio del Guerrafondaio Astrale"] = {
1252068,
},
["Set: Maglia del Guerrafondaio Astrale"] = {
1252069,
},
["Set: Piastre del Guerrafondaio Astrale"] = {
1252070,
},
["Arsenale: Armi del Guerrafondaio Astrale"] = {
1252071,
},
["Set: Tenuta Feroce Inzuppata dalla Marea"] = {
1252090,
},
["Marchio della Consumazione"] = {
1252114,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Structure_Statue01_Mirrored.m2"] = {
1252150,
},
["Cliccatore Magico per Mascotte"] = {
1252228,
},
["Raccolta Capanno a Cielo Aperto dei Torvaluna"] = {
1252380,
},
["Raccolta Palo per Recinzione Draenoriano"] = {
1252381,
},
["Raccolta Ottomana Draenoriana"] = {
1252382,
},
["Raccolta Carretto di Legno dei Pandaren"] = {
1252384,
1262462,
},
["Raccolta Tazza di Kafa del Comandante"] = {
1252385,
1262467,
},
["Raccolta Tazza di Kafa di Ceramica"] = {
1252386,
},
["Raccolta Macinino per Kafa di Dalaran"] = {
1252387,
1262471,
},
["Raccolta Tenda di Embaari Ricamata"] = {
1252395,
},
["Raccolta Tavolo di Legno Draenoriano"] = {
1252396,
},
["Raccolta Tavolo Quadrato Draenoriano"] = {
1252397,
},
["Raccolta Serra dei Torvaluna"] = {
1252398,
},
["Raccolta Mensola in Legno Draenoriano"] = {
1252399,
},
["Raccolta Rastrelliera dell'Armeria di Elodor"] = {
1252400,
},
["Raccolta Telescopio da Scrutastelle dei Draenei"] = {
1252401,
},
["Raccolta Lanterna di Draenetista"] = {
1252402,
},
["Raccolta Mosaico \"Speranza Nascente\""] = {
1252403,
},
["Raccolta Fontana Piccola di Karabor"] = {
1252441,
},
["Raccolta Barile Benedetto dalla Luna"] = {
1252442,
},
["Raccolta Bacino Draenoriano"] = {
1252443,
},
["Fuocodraco di Zaffiro"] = {
1252638,
},
["Raccolta Poltrona Reclinabile di Telredor"] = {
1252639,
},
["Raccolta Griglia di Cottura di Brezza Aguzza"] = {
1252640,
},
["Raccolta Tappeto Circolare di Argus"] = {
1252647,
},
["Raccolta Traliccio da Fattoria dei Draenei"] = {
1252648,
},
["Raccolta Recinzione Draenoriana"] = {
1252649,
},
["Raccolta Emblema della Benedizione dei Naaru"] = {
1252651,
},
["Raccolta Candeliere di Draenetista"] = {
1252652,
},
["Raccolta Lampada di Draenetista Grandiosa"] = {
1252653,
},
["Tomo dell'Addestramento al Combattimento"] = {
1252671,
1253373,
},
["Emettitore Cosmico Illegale"] = {
1252831,
},
["Aspiratore Biologico"] = {
1252797,
},
["Fagotto Abbondante"] = {
1252822,
},
["Raccolta Mappa di Comando di Lucefatua"] = {
1252835,
},
["Raccolta Supporto per Armi Zannuto"] = {
1252836,
},
["Raccolta Traliccio di Orgrimmar Irregolare"] = {
1252839,
},
["Raccolta Panca con Pellicce"] = {
1252840,
},
["Apprendimento Mascotte d'Argento"] = {
1252847,
},
["Raccolta Forgia Draenoriana"] = {
1252870,
},
["Raccolta Lampione di Draenetista"] = {
1252915,
},
["Raccolta Fontana Grande di Karabor"] = {
1252916,
},
["Raccolta Stringa di Luci di Draenetista"] = {
1252917,
},
["Cassa di Reliquie Vuota"] = {
1253042,
},
["Ricerca nella Cassa"] = {
1253043,
},
["Raccolta Sguardo della Sentinella Alaluna"] = {
1253095,
},
["Raccolta Vilfontana"] = {
1253096,
},
["Zampa di Raptolinfa Avvizzita"] = {
1253110,
},
["Idolo Perduto degli Hash'ey"] = {
1253111,
},
["Wakrapuku Silvano"] = {
1253112,
},
["Libram del Mietitore del Vuoto"] = {
1253113,
},
["Fessura del Vuoto Omnicollassante"] = {
1253114,
},
["Urna del Caos Sigillata"] = {
1253115,
},
["Calice Consacrato"] = {
1253117,
1259988,
},
["Calice Dissacrato"] = {
1253118,
},
["Ordine del Castigatore Sacro"] = {
1253119,
},
["Ricordo del Crociato Glorioso"] = {
1253120,
},
["Dispositivo Rilasciaspore"] = {
1253121,
},
["Gris-gris della Fiducia"] = {
1253122,
},
["Corsiero Castagna"] = {
1253129,
},
["Corsiero Sulfureo"] = {
1253130,
},
["Dispositivo Esplosivo Instabile"] = {
1253133,
},
["Raccolta Decorazione di Prova"] = {
1253273,
},
["Rosso Elrendar di Areyn"] = {
1257863,
},
["Rosato Ridente di Sheri"] = {
1257892,
},
["Infusione Arcana di Limien"] = {
1257887,
},
["Imitazione di Khadgar di Kreynna"] = {
1258410,
},
["Fiasca di Melone Moscato di Landraelanis"] = {
1257885,
},
["Visione del Solcanuvole di Heron"] = {
1256593,
},
["Essenza della Farfalla di Nara"] = {
1257889,
},
["Merlot Danzante di Lungovespro"] = {
1257888,
},
["Bianco Veluccicante di Vehn"] = {
1257893,
},
["Sciabola dell'Abisso"] = {
1253357,
},
["Dualità del Tormento"] = {
1253358,
},
["Fioretto Radioso"] = {
1253359,
},
["Sigillo di Mana Instabile"] = {
1253360,
},
["Affare Rosso Sangue di Quarelestra"] = {
1257891,
},
["Possesso Patarospo"] = {
1253466,
},
["Raccolta Piatto della Festa di Cantoeterno"] = {
1253494,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Food_LargePlatter02.m2"] = {
1253495,
},
["Raccolta Piatto di Dolci di Cantoeterno"] = {
1253496,
},
["Raccolta Uve di Brumadoro"] = {
1253498,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Food_Meat01.m2"] = {
1253499,
},
["Raccolta Torta ai Mirtilli Splendida"] = {
1253500,
},
["[DNT] [AUTOGEN] Collect Elegant Silvermoon Dessert Tray - DO NOT USE - duplicate"] = {
1253501,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Food_Cheese01.m2"] = {
1253502,
},
["Anello con Sigillo Benedetto"] = {
1253547,
},
["Radice del Mondo della Presa di Luce"] = {
1253549,
},
["Bastone Ferrato Nullificato"] = {
1253550,
1253551,
},
["Raccolta Stendardo Fungariano"] = {
1253684,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Decor_Banner02.m2"] = {
1253685,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Storage_Barrel_Fel_01.m2"] = {
1253687,
},
["Raccolta Mensola con Pellicce"] = {
1253706,
},
["Raccolta Lampadario Zannuto"] = {
1253713,
},
["Raccolta Candeliere Zannuto"] = {
1253714,
},
["Raccolta Tappeto di Pelliccia di Lupo"] = {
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
["Raccolta Sacca Fungariana"] = {
1253719,
},
["Raccolta Lampadario Elfico Elegante"] = {
1253720,
},
["Raccolta Candelabro di Lunargenta Dorato"] = {
1253721,
},
["Raccolta Poltrona Alata dei Sin'dorei"] = {
1253829,
},
["Raccolta Fioriera di Legno"] = {
1253894,
},
["Raccolta Fila di Fioriere di Legno"] = {
1253895,
},
["Raccolta Recinzione di Punta della Fondazione"] = {
1253896,
},
["Raccolta Recinzione di Punta della Fondazione Lunga"] = {
1253897,
},
["Raccolta Carriola di Brezza Aguzza"] = {
1253898,
},
["Raccolta Panca di Forgiardente Adornata"] = {
1253922,
},
["Alapetalo Brillante"] = {
1253924,
},
["Alapetalo Vivace"] = {
1253927,
},
["Solcaspore Ceruleo"] = {
1253929,
},
["Solcaspore Rossastro"] = {
1253938,
},
["Raccolta Barile di Boralus"] = {
1254099,
},
["Raccolta Libreria del Saggio delle Maree"] = {
1254100,
},
["Raccolta Scrivania di Legno Coperta"] = {
1254101,
},
["Raccolta Scrivania di Legno Robusta"] = {
1254102,
},
["Raccolta Sacco Aperto di Kafa Tostato"] = {
1254104,
1262468,
},
["Raccolta Sacco Sigillato di Kafa Tostato"] = {
1254105,
},
["Raccolta Macchina per Espresso di Dalaran"] = {
1254106,
},
["Raccolta Brocca dei Troll Purificata"] = {
1254107,
},
["Raccolta Becher di Corno degli Amani"] = {
1254108,
},
["Raccolta Tazza di Corno degli Amani"] = {
1254109,
},
["Raccolta Pergola Fungina"] = {
1254110,
},
["Smozzichina"] = {
1254162,
},
["Viscidotto"] = {
1254201,
},
["Nuotania"] = {
1254207,
},
["Capitan Fochindus"] = {
1254208,
},
["Inverna"] = {
1254212,
},
["Bob Imbacuccato"] = {
1254213,
},
["Cristallo del Vilcuore Instabile"] = {
1254339,
1266821,
},
["Patarospo Maledetto"] = {
1254376,
},
["Cucciolo di Gufo del Guardiano"] = {
1254381,
},
["Globo del Rifornimento"] = {
1254752,
},
["Raccolta Sedia Foderata dell'Ammiragliato"] = {
1254602,
},
["Raccolta Recinzione di Boralus"] = {
1254603,
},
["Raccolta Palo per Recinzione di Boralus"] = {
1254604,
},
["Raccolta Cassa per Spedizioni dei Marefiero"] = {
1254605,
},
["Raccolta Tavolo di Casa e Carena Piccolo"] = {
1254606,
},
["Raccolta Tavolo di Casa e Carena Grande"] = {
1254607,
},
["Raccolta Lampadario dell'Ammiraglio"] = {
1254608,
},
["Raccolta Cassettone di Casa e Carena"] = {
1254609,
},
["Raccolta Libreria Scafocurvo"] = {
1254610,
},
["Raccolta Pollaio di Brennadam"] = {
1254611,
},
["Raccolta Lanterna di Rame dell'Ammiragliato"] = {
1254612,
},
["Raccolta Tritacarne di Brennadam"] = {
1254613,
},
["Raccolta Pompa dei Sacraonda"] = {
1254614,
},
["Raccolta Stufa dei Sacraonda"] = {
1254615,
},
["Raccolta Emblema di Tiragarde"] = {
1254616,
},
["Raccolta Scaffale di Boralus"] = {
1254617,
},
["Raccolta Doppio Scaffale del Saggio delle Maree"] = {
1254618,
},
["Raccolta Letto dell'Ammiraglio"] = {
1254619,
},
["Raccolta Sedia di Casa e Carena"] = {
1254620,
},
["Raccolta Lampadario a Sospensione Bassa dell'Ammiraglio"] = {
1254621,
},
["Raccolta Tenda del Mercato di Boralus Verde"] = {
1254623,
},
["Benedizione Radiosa"] = {
1254624,
},
["Raccolta Torcia Montata di Punta della Fondazione"] = {
1254625,
},
["Raccolta Recinzione di Punta della Fondazione Lunga Vecchia"] = {
1254626,
},
["Raccolta Recinzione di Punta della Fondazione Vecchia"] = {
1254627,
},
["Raccolta Palo per Recinzione di Punta della Fondazione"] = {
1254628,
},
["Raccolta Palo per Recinzione di Punta della Fondazione Vecchio"] = {
1254629,
},
["Raccolta Ruota Idraulica di Punta della Fondazione"] = {
1254630,
},
["Raccolta Recinzione di Punta della Fondazione Rotta"] = {
1254632,
},
["Raccolta Recinzione di Punta della Fondazione Vecchia Rotta"] = {
1254633,
},
["Raccolta Sedia Imbottita Morbida"] = {
1254636,
},
["Innesco del Nucleo Solare"] = {
1254638,
1257989,
},
["Raccolta Bacinella Fungina del Giardino Lussureggiante"] = {
1254639,
},
["Prisma del Bagliore Solare"] = {
1254640,
},
["Globulo Marcescente"] = {
1254641,
1257925,
},
["[DNT] Kill Credit - Item Purchased"] = {
1254734,
},
["Scheggia di Chiave dello Scrigno"] = {
1254774,
},
["Sentinella Cuordilume"] = {
1254822,
},
["Raccolta Pozzo di Rame dei Sacraonda"] = {
1254844,
},
["Raccolta Cassa del Tesoro di Tiragarde"] = {
1254846,
},
["Raccolta Drappo Verde dei Marefiero"] = {
1254847,
},
["Raccolta Candeliere del Saggio delle Maree di Rame"] = {
1254848,
},
["Rifornimenti a Sorpresa della Spedizione Scientifica K'areshi"] = {
1254850,
},
["Raccolta Tende di Cuoio Raccolte a Destra"] = {
1254852,
},
["Impostazione Mappa Chiave del Potere: Pinnacolo dei Ventolesto"] = {
1254855,
},
["Raccolta Porta d'Ingresso di Punta della Fondazione"] = {
1254859,
},
["Raccolta Quadro \"Il Gran Esarca\""] = {
1254913,
},
["Raccolta Quadro \"La Guardaboschi del Vuoto\""] = {
1254914,
},
["Raccolta Quadro \"L'Aralda\""] = {
1254915,
},
["Raccolta Quadro \"Il Redentore\""] = {
1254916,
},
["Prototipo Meccanico Pantera MK-0"] = {
1255159,
},
["Prototipo d'Acciaio Pantera MK-0"] = {
1255179,
},
["Raccolta Forziere del Magazzino Demoniaco"] = {
1255212,
},
["Raccolta Campana di Boralus del Navigatore Abile"] = {
1255213,
},
["Raccolta Tappeto Bordato di Dornogal"] = {
1255214,
},
["Raccolta Top di Pietraluce"] = {
1255215,
},
["Raccolta Poltrona Reclinabile delle Sorgenti dei Macigni"] = {
1255216,
},
["Raccolta Vasca Riscaldata delle Sorgenti dei Macigni"] = {
1255217,
},
["Draco Fatuo della Scintilla Stellare"] = {
1255246,
},
["Impostazione Mappa Chiave del Potere: Caverne di Maisara"] = {
1255252,
},
["Dominatore Stirpevile Vilderiso"] = {
1255264,
},
["Essenza Legata ad Aln"] = {
1255277,
},
["Groviglio di Viticci Vibranti"] = {
1255278,
},
["Impostazione Mappa Chiave del Potere: Fossa di Saron"] = {
1255365,
},
["Impostazione Mappa Chiave del Potere: Punta del Nexus Xenas"] = {
1255396,
},
["Intruglio Brutale della Guarigione dei Combattenti"] = {
1255411,
},
["Impostazione Mappa Chiave del Potere: Terrazza dei Magisteri"] = {
1255430,
},
["Strillatore del Flagello dei Demoni Vilderiso"] = {
1255431,
},
["Tonico da Battaglia della Forza dei Combattenti"] = {
1255432,
},
["Tonico da Battaglia dell'Agilità dei Combattenti"] = {
1255439,
},
["Tonico da Battaglia dell'Intelletto dei Combattenti"] = {
1255440,
},
["Raccolta Torcia da Terra di Punta della Fondazione"] = {
1255442,
},
["Raccolta Fioriera a Bande di Brezza Aguzza"] = {
1255443,
},
["Raccolta Trono Intarsiato dei Terrigeni"] = {
1255445,
},
["Raccolta Panca di Borgo Frey"] = {
1255446,
},
["Raccolta Libreria di Dornogal"] = {
1255447,
},
["Raccolta Piattaforma di Riposo di Raminborgo"] = {
1255448,
},
["Forma Ala Derisa del Vildruido"] = {
1255451,
},
["Falcolupo Vilderiso"] = {
1255456,
},
["Disco dell'Arcimago Vilderiso"] = {
1255463,
},
["Compagno del Gran Maestro Vilderiso"] = {
1255467,
},
["Gran Destriero del Gran Signore Vilderiso"] = {
1255471,
},
["Cercatore del Gran Sacerdote Vilderiso"] = {
1255475,
},
["Presagio della Lama dell'Ombra Vilderiso"] = {
1255477,
},
["Tempesta del Chiaroveggente Vilderisa"] = {
1255478,
},
["Maldestriero del Signore del Fatuo Vilderiso"] = {
1255480,
},
["Dragone da Guerra Vilderiso"] = {
1255482,
},
["Raccolta Lanterna della Cascata"] = {
1255490,
},
["Raccolta Sedile di Borgo Frey"] = {
1255491,
},
["Raccolta Tavolo di Borgo Frey"] = {
1255492,
},
["Raccolta Braciere di Dornogal"] = {
1255493,
},
["Raccolta Lanterna a Sospensione di Dornogal"] = {
1255494,
},
["Raccolta Candeliere a Sospensione di Dornogal"] = {
1255495,
},
["Raccolta Lampione della Sentinella dell'Arteria del Nucleo"] = {
1255496,
},
["Raccolta Mensola con Catena dei Terrigeni"] = {
1255714,
},
["Raccolta Tenda del Magazzino della Cascata"] = {
1255715,
},
["Raccolta Recinzione degli Algari"] = {
1255716,
},
["Raccolta Palo per Recinzione degli Algari"] = {
1255717,
},
["Raccolta Fontana di Borgo Frey"] = {
1255718,
},
["Raccolta Cestini del Mercato dei Campi delle Forge"] = {
1255719,
},
["Raccolta Cassa del Magazzino dei Terrigeni"] = {
1255720,
},
["Raccolta Forziere del Magazzino dell'Idromelificio"] = {
1255721,
},
["Raccolta Bersaglio del Contendente Terrigeno"] = {
1255722,
},
["Raccolta Replica della Capsula di Stasi della Macchina del Risveglio"] = {
1255723,
},
["Raccolta Barilotto Grandioso di Gundargaz"] = {
1255724,
},
["Raccolta Barile del Magazzino dell'Idromelificio"] = {
1255725,
},
["Raccolta Rose Essiccate Gilneane"] = {
1255726,
},
["Raccolta Viticcio Rampicante di Hyjal"] = {
1255727,
1262464,
},
["Raccolta Pergamena Rituale Antica degli Zandalari"] = {
1255728,
1262465,
},
["Raccolta Frammento di Pilone"] = {
1255729,
1262472,
},
["Raccolta Lampada della Luna in Filigrana Inattiva"] = {
1255730,
},
["Raccolta Ancora Ornamentale dei Marefiero"] = {
1255731,
1262476,
},
["Raccolta Letto a Baldacchino Elfico Elegante"] = {
1255732,
},
["Raccolta Forziere Elfico Gemmato"] = {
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
["Falce Vilderisa del Distruttore"] = {
1255777,
},
["Chiave dell'Arcantina"] = {
1255801,
1258081,
},
["Pietrasole Radiosa"] = {
1255804,
},
["Lame Corrotte del Re Caduto"] = {
1255831,
},
["Raccolta Tenda del Reliquiario"] = {
1255873,
},
["[DNT] [AUTOGEN] Collect Horde Warlord's Throne - DO NOT USE - new asset here"] = {
1255874,
},
["Raccolta Trono del Signore della Guerra dell'Orda"] = {
1255876,
},
["Raccolta Porta d'Ingresso di Bel'ameth"] = {
1255877,
},
["Raccolta Acquario del Celebrante Lunare"] = {
1255878,
},
["Raccolta Fuoco da Campo Vuoto di Tirisfal"] = {
1255900,
},
["Raccolta Candela di Piagafuoco"] = {
1255901,
},
["Raccolta Replica della Capsula di Perforazione delle Distese Rimbombanti"] = {
1255902,
},
["Raccolta Candelabro di Gundargaz"] = {
1255903,
},
["Raccolta Culla del Celebrante Lunare"] = {
1255904,
},
["Raccolta Cuscino a Rullo Ampio del Celebrante Lunare"] = {
1255905,
},
["Raccolta Cuscino a Rullo del Celebrante Lunare"] = {
1255906,
},
["Raccolta Paravento del Celebrante Lunare"] = {
1255907,
},
["Falce del Distruttore"] = {
1255968,
1255977,
},
["Raccolta Toeletta Decorata del Celebrante Lunare"] = {
1255991,
},
["Raccolta Cipria del Celebrante Lunare"] = {
1255992,
},
["Raccolta Recipiente in Bambù del Celebrante Lunare"] = {
1255993,
},
["Raccolta Vassoio da Tè del Celebrante Lunare"] = {
1255994,
},
["Raccolta Tazza da Tè del Celebrante Lunare"] = {
1255995,
},
["Raccolta Teiera del Celebrante Lunare"] = {
1255996,
},
["Raccolta Set da Tè del Celebrante Lunare"] = {
1255997,
},
["Raccolta Vaso con Ramo d'Acero del Celebrante Lunare"] = {
1255998,
},
["Max Falcon Furtiva con Teleobiettivo 90"] = {
1256057,
1269952,
},
["Set: Vessillo Vilderiso del Comandante Sargerei"] = {
1256063,
},
["Set: Vessillo Vincolaluce del Comandante Sargerei"] = {
1256064,
},
["Set: Vessillo Infernale del Comandante Sargerei"] = {
1256065,
},
["Set: Vessillo Sfregiato dal Vuoto del Comandante Sargerei"] = {
1256066,
},
["Illusione: Vilspacco"] = {
1256110,
},
["Set: Munizioni del Cacciatore Abiskorn"] = {
1256149,
},
["Set: Faretre di Ventolesto"] = {
1256152,
},
["Arsenale: Armi del Cavaliere Vilforgiato"] = {
1256156,
},
["Set: Coprispalle del Pozzo Oscuro"] = {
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
["Raccolta Ascia Grezza Purificata"] = {
1256290,
},
["Raccolta Tavolo di Pietrafonda Riverito"] = {
1256291,
},
["[DNT] [AUTOGEN] Collect 12PM_Primitive_Furniture_Bed01.m2"] = {
1256292,
},
["Pixiu Propizio"] = {
1256380,
},
["Uovo Eterno"] = {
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
["Raccolta Lavabo di Legno Robusto"] = {
1256808,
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
["Raccolta Panca Ricoperta Elegante"] = {
1256430,
},
["Raccolta Panca Intagliata Elegante"] = {
1256432,
},
["Raccolta Libreria Elfica Maestosa"] = {
1256434,
},
["Raccolta Replica della Speranza del Cielo"] = {
1256436,
},
["[DNT] [AUTOGEN] Collect 11WE_WildElves_Decor_HangingBanner03.m2"] = {
1256438,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Crafting_Forge01.m2 - DUPLICATE do not use"] = {
1256440,
},
["Raccolta Drappi di Lunargenta Legati"] = {
1256442,
},
["Raccolta Fontana di Veldiradice"] = {
1256444,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Navigation_FenceCapper01.m2 - DUPLICATE do not use"] = {
1256447,
},
["Raccolta Coperchio del Sarcofago degli Amani Dissotterrato"] = {
1256448,
},
["Raccolta Mensola degli Haranir Legato col Cuoio"] = {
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
["Raccolta Baccello Radiceo"] = {
1256461,
},
["Raccolta Sarcofago Maledetto dal Rituale"] = {
1256463,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_WallShelf01.m2"] = {
1256465,
},
["Raccolta Base del Sarcofago degli Amani Dissotterrato"] = {
1256467,
},
["Collect [DNT] [AUTOGEN] 12RU_Rutaani_Storage_SporeContainer01_Lightbloom.m2"] = {
1256469,
},
["Collect [DNT] [AUTOGEN] 12RU_Rutaani_Storage_SporeContainer01.m2"] = {
1256471,
},
["Raccolta Sedia Foderata Elegante Piccola"] = {
1256473,
},
["Raccolta Lapide dei Sin'dorei Magistrale"] = {
1256475,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone05.m2"] = {
1256477,
},
["Raccolta Pietra d'Onore dei Sin'dorei"] = {
1256479,
},
["Raccolta Pietra d'Onore di Diamante"] = {
1256482,
},
["Raccolta Scrivania Elfica Elegante"] = {
1256484,
},
["Raccolta Libreria Elfica Intagliata"] = {
1256487,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Furniture_Table01.m2"] = {
1256488,
},
["Raccolta Panca Elfica Maestosa"] = {
1256489,
},
["Collect Sunsmoke Censer DEPRECATED DONT USE"] = {
1256490,
},
["Raccolta Sedia dei Furia del Sole Ricamata"] = {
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
["Raccolta Tinozza Vincolata dalla Radice"] = {
1256500,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Navigation_Signpost01.m2"] = {
1256501,
},
["Raccolta Cartello di Harandar"] = {
1256502,
},
["Bombola Usata del Sommozzatore"] = {
1256521,
},
["Shadowlands Timewalking Marker"] = {
1256534,
},
["Raccolta Forziere Thalassiano"] = {
1256587,
},
["Raccolta Narghilè di Astalor"] = {
1256588,
},
["Raccolta Bottiglia Espositiva di Rosso di Quel'lithien 590"] = {
1256589,
},
["Raccolta Dispositivo per Dettatura dell'Accademia Thalassiana"] = {
1256590,
},
["Raccolta Espositore di Vini dei Sin'dorei"] = {
1256591,
},
["Raccolta Guardaroba di Borgodoro"] = {
1256595,
},
["Raccolta Tenda a Cielo Aperto di Iskaara"] = {
1256596,
},
["Raccolta Incudine da Fabbro di Iskaara"] = {
1256597,
},
["Raccolta Pentola di Iskaara"] = {
1256598,
},
["Raccolta Lanterna a Pesce a Sospensione di Iskaara"] = {
1256599,
},
["Raccolta Lanterna a Sospensione di Iskaara"] = {
1256600,
},
["Raccolta Lanterna da Terra di Iskaara"] = {
1256601,
},
["Raccolta Incensiere da Meditazione dei Tuskarr"] = {
1256602,
},
["Raccolta Cesto del Pescatore di Granchi Tuskarr"] = {
1256603,
},
["Raccolta Tavolo da Lavoro di Iskaara Impellicciato"] = {
1256604,
},
["Raccolta Sacca Postale dei Tuskarr"] = {
1256605,
},
["Raccolta Teiera di Iskaara con Pinne"] = {
1256606,
},
["Raccolta Tagliere di Salumi di Iskaara"] = {
1256607,
},
["Raccolta Pentolone di Zuppa Leggendario di Kinook il Grosso"] = {
1256608,
},
["Raccolta Arco di Iskaara"] = {
1256609,
},
["Raccolta Lancia Orchesca Sfregiata"] = {
1256610,
},
["Raccolta Tappeto di Pelle di Mammuceronte"] = {
1256611,
},
["Raccolta Cronache Logore dei Capoguerra"] = {
1256612,
},
["Raccolta Arazzo dei Vulpera Sabbioso"] = {
1256613,
},
["Raccolta Candeliere con Farfalle del Giardino Lussureggiante"] = {
1256614,
},
["Raccolta Corona di Fiori del Bocciolo Primaverile"] = {
1256615,
},
["Arsenale: Spade dei Mo'arg"] = {
1256620,
},
["Arsenale: Falci d'Ossa"] = {
1256623,
},
["Arsenale: Mazze Immortali"] = {
1256624,
},
["Arsenale: Mazzecorno dei Mo'arg"] = {
1256625,
},
["Arsenale: Gemme dei Draenei Forgialuce"] = {
1256626,
},
["Cacciatore Fasico Cobalto"] = {
1256677,
},
["Roccia Perpetua"] = {
1256686,
},
["Vestigia Melmosa del Dio Mai Sognato"] = {
1256790,
},
["Set: Armatura da Battaglia del Profanatore di Mondi"] = {
1256805,
},
["Raccolta Mobiletto di Legno Corto"] = {
1256806,
},
["Raccolta Piano Cottura a Carbone"] = {
1256807,
},
["Raccolta Vasca da Bagno di Legno Robusta"] = {
1256809,
},
["Set: Armatura da Battaglia degli Scagliavile Zelanti"] = {
1256810,
},
["Raccolta Tenda Espositiva Artigianale"] = {
1256818,
},
["Raccolta Vetro di Cristallo di Cantoeterno"] = {
1256819,
},
["Raccolta Rosso di Quel'lithien 590"] = {
1256820,
},
["Raccolta Quadro \"Lunargenta d'Estate\""] = {
1256821,
},
["Raccolta Quadro \"Ultimo Giorno del Semestre\""] = {
1256822,
},
["Raccolta Quadro \"Ponte su Acque Tranquille\""] = {
1256823,
},
["Raccolta Quadro \"Ritratto di Famiglia\""] = {
1256824,
},
["Raccolta Quadro Senza Cornice \"Brunch e un Libro\""] = {
1256825,
},
["Raccolta Quadro \"Fioritura di Cantoeterno\""] = {
1256826,
},
["Raccolta Quadro \"Forza della Natura\""] = {
1256827,
},
["Raccolta Quadro Senza Cornice \"Protettori del Fiume\""] = {
1256828,
},
["Raccolta Quadro Senza Cornice \"Isolamento\""] = {
1256829,
},
["Raccolta Quadro Senza Cornice \"Protettori Caduti\""] = {
1256830,
},
["Raccolta Quadro Senza Cornice \"Cantoeterno Autunnale\""] = {
1256831,
},
["Raccolta Quadro Senza Cornice \"Rivendicazione\""] = {
1256832,
},
["Raccolta Quadro \"Brunch e un Libro\""] = {
1256833,
},
["Raccolta Quadro \"Cantoeterno Autunnale\""] = {
1256834,
},
["Raccolta Quadro \"Isolamento\""] = {
1256835,
},
["Raccolta Quadro \"Rivendicazione\""] = {
1256836,
},
["Raccolta Quadro \"Fioritura della Luce\""] = {
1256837,
},
["Raccolta Quadro \"Protettori Caduti\""] = {
1256838,
},
["Raccolta Quadro \"Protettori del Fiume\""] = {
1256839,
},
["Bombola Testata in Profondità"] = {
1256868,
},
["Bombola del Respiro di Nalorakk"] = {
1256869,
},
["Giunti Rinforzati"] = {
1256871,
},
["Lubrificante delle Profondità"] = {
1256872,
},
["Pinne della Fossa di Pahk"] = {
1256873,
},
["Sguardo dell'Alniveggente"] = {
1256896,
},
["Avvoltoio Funesto"] = {
1257058,
},
["Draghetto della Scheggia Stellare"] = {
1257069,
},
["Raccolta Stendardo dei Vulpera Sabbioso"] = {
1257070,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Crafting_WeaponRack01.m2"] = {
1257071,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Crafting_WeaponRack01_Empty.m2"] = {
1257072,
},
["Raccolta Martello Grezzo Purificato"] = {
1257073,
},
["Raccolta Tela Immacolata"] = {
1257074,
},
["Raccolta Quadro Senza Cornice \"Fioritura della Luce\""] = {
1257075,
},
["Raccolta Cassa di Legno Robusta Aperta"] = {
1257077,
},
["Avvoltoio Convalescente"] = {
1257081,
},
["Fregio delle Isole Disperse"] = {
1257179,
},
["Canvas Vendor Unlock [DNT]"] = {
1257276,
},
["Raccolta Cavalletto dell'Artigiano Sin'dorei"] = {
1257513,
},
["Sfide del Ricordo delle Ere"] = {
1257555,
1282312,
},
["Lacca Astrale del Conquistatore"] = {
1257668,
},
["Smalto Astrale del Conquistatore"] = {
1257669,
},
["Raccolta Letto Zannuto di Orgrimmar Piccolo"] = {
1257688,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Furniture_Table02.m2"] = {
1257689,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Structure_Cage01.m2"] = {
1257690,
},
["Raccolta Porta di Radici Intrecciate"] = {
1257691,
},
["KC: Eagle Feather Collected (DNT)"] = {
1257719,
},
["Replica di Exodar"] = {
1257742,
},
["Ostentazione di Lunargenta"] = {
1259659,
},
["Raccolta Martello da Fabbro di Brezza Aguzza"] = {
1257929,
},
["Raccolta Piccone da Minatore di Brezza Aguzza"] = {
1257930,
},
["Raccolta Sega a Mano da Falegname di Brezza Aguzza"] = {
1257931,
},
["Raccolta Scalpello dell'Artigiano di Brezza Aguzza"] = {
1257932,
},
["Raccolta Badile del Peone di Brezza Aguzza"] = {
1257933,
},
["Raccolta Valvola a Vapore Collaudata Tre Volte"] = {
1257951,
},
["Raccolta Progetti Scientifici Folli"] = {
1257952,
},
["Raccolta Cablaggio Elettrico di Sicurezza"] = {
1257953,
},
["Raccolta Console di Comando di Meccagon"] = {
1257954,
},
["Raccolta Leva Appiccicosa"] = {
1257955,
},
["Raccolta Leva Turbo Pro a Doppia Azione"] = {
1257956,
},
["Raccolta Indicatore Meccanico"] = {
1257957,
},
["Raccolta Doppio Indicatore Meccanico"] = {
1257958,
},
["Raccolta Pistoni Vivaci"] = {
1257959,
},
["Raccolta Cinghia di Trasmissione Resistente"] = {
1257960,
},
["Raccolta Lanterna al Blubagliore"] = {
1257961,
},
["Raccolta Dispositivo Meccanico Z-205"] = {
1257962,
},
["Raccolta Ingranaggio Ben Oliato"] = {
1257963,
},
["Raccolta Raccordo Elettrico Improvvisato"] = {
1257964,
},
["[DNT] [AUTOGEN] Collect Gnomeregan Recyli-Kiln - DO NOT USE - duplicate"] = {
1257965,
},
["Raccolta Stazione di Ricarica in Miniatura"] = {
1257966,
},
["Raccolta Accumulo Galvanico e Dispositivo di Manutenzione"] = {
1257967,
},
["Raccolta Sedia a Sospensione del Bocciolo Primaverile"] = {
1257968,
},
["Visualizzazione Avventura Successiva"] = {
1258142,
},
["[DNT] [AUTOGEN] Collect Sandy Vulpera Banner - do not use - duplicate"] = {
1258211,
},
["Raccolta Tavolo Quadrato di Brezza Aguzza Piccolo"] = {
1258212,
},
["Raccolta Teschio Pregiato del Campione Ogre"] = {
1258213,
},
["[DNT] Count Loot"] = {
1258271,
},
["Litania dell'Ira Lucecieca"] = {
1258275,
},
["Faro dell'Ira Lucecieca"] = {
1258283,
},
["Raccolta Ascia da Taglialegna di Brezza Aguzza"] = {
1258421,
},
["Diffusore di Vuoto Instabile"] = {
1258535,
},
["Celestiale Zoccolo Tonante"] = {
1258573,
},
["Celestiale Tempesta Dorata"] = {
1258574,
},
["Set: Tenuta Feroce della Gran Guardia del Triumvirato"] = {
1258612,
},
["Set: Vestiti del Conservatorio Dimenticato"] = {
1258614,
},
["Set: Vessillo del Cercaluce di Eredath"] = {
1258617,
},
["Encomio della Corte dei Mietitori"] = {
1258627,
},
["Encomio della Caccia Selvaggia"] = {
1258629,
},
["Encomio dell'Armata Imperitura"] = {
1258631,
},
["Encomio degli Ascesi"] = {
1258633,
},
["Encomio di Ve'nari"] = {
1258634,
},
["Encomio degli Affermati"] = {
1258635,
},
["Encomio della Corte della Notte"] = {
1258636,
},
["Encomio della Corte delle Braci"] = {
1258637,
},
["Encomio dei Maestri delle Suture"] = {
1258642,
},
["Raccolta Paravento Meccanico Inefficace"] = {
1258643,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_RopeHanging02_NonAnimated.m2"] = {
1258644,
1262492,
},
["Encomio di Marasmio"] = {
1258645,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Cooking_BBQRoaster01.m2"] = {
1258646,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Cooking_Plate01.m2"] = {
1258647,
},
["Encomio della Marcia della Morte"] = {
1258648,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Crafting_Canvas09.m2"] = {
1258650,
},
["Raccolta Quadro \"Lanterna di Cantoeterno\""] = {
1258651,
},
["Encomio del Codice dell'Archivista"] = {
1258652,
},
["Encomio degli Illuminati"] = {
1258653,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_Chandelier01_Void.m2"] = {
1258654,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_LanternHanging04_Void.m2"] = {
1258655,
},
["Luce del Crescendo Cosmico"] = {
1258672,
},
["Tè di Fioranima con Solarancia"] = {
1258850,
},
["Assistente P.O.S.T.A."] = {
1258852,
},
["Raccolta Finestra di Radici Intrecciate"] = {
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
["Raccolta Padiglione Grande di Brezza Aguzza"] = {
1258902,
},
["Taeshalach"] = {
1258970,
},
["Beccoispido"] = {
1258975,
},
["Arsenale: Lance di Odyn"] = {
1258983,
},
["Nastri della Follia Cosmica"] = {
1259103,
1259153,
},
["Raccolta Lampada a Sospensione del Meccanico di Cavafonda"] = {
1259136,
},
["Raccolta Candeliere dei Vicoli di Cavafonda"] = {
1259137,
},
["Raccolta Barile di Lunargenta"] = {
1259138,
},
["Raccolta Melo di Elwynn"] = {
1259139,
},
["Raccolta Melo di Punta della Fondazione"] = {
1259161,
},
["Raccolta Puntatore a Molla"] = {
1259162,
},
["Raccolta Fontana Ancestrale di Zul'aman"] = {
1259163,
},
["Raccolta Sorgente d'Acqua degli Amani"] = {
1259164,
},
["Raccolta Lampada da Tavolo Elegante"] = {
1259165,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Cooking_Bowl01.m2"] = {
1259166,
},
["Raccolta Fede dei Troll Purificata"] = {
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
["Raccolta Torre Elettromagnetica Gnomesca"] = {
1259251,
},
["Raccolta Borsa con Fibbia Lunare"] = {
1259252,
},
["Raccolta Lampada da Tavolo dell'Incontinental"] = {
1259253,
},
["Sguardo Finale di Vaelgor"] = {
1259293,
},
["Raccolta Lampadario di Ferro di Brezza Aguzza"] = {
1259312,
},
["Nastro del Ramingo del Locus"] = {
1259314,
},
["Raccolta Lampadario di Ferro a Sospensione Bassa di Brezza Aguzza"] = {
1259315,
},
["Raccolta Traliccio di Orgrimmar Irregolare Piccolo"] = {
1259316,
},
["Raccolta Canoa delle Sponde Brezza Aguzza"] = {
1259320,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Defense_Banner01.m2"] = {
1259321,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Storage_Urn01.m2"] = {
1259322,
},
["Raccolta Urna Antica Purificata"] = {
1259323,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Defense_Banner02.m2"] = {
1259324,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Furniture_Table02.m2"] = {
1259325,
},
["Set: Vessillo di Piume di Fuoco"] = {
1259428,
},
["Set: Ali di Drago Fatato"] = {
1259430,
},
["Set: Osservatore Celestiale"] = {
1259468,
},
["Trappola Riarmata"] = {
1259472,
1259706,
},
["Collezione: Ali del Risveglio"] = {
1259474,
},
["Collezione: Guscioborse dei Piccoli Murloc"] = {
1259484,
},
["Ombra del Requiem Empireo"] = {
1259518,
},
["Raccolta Guanti del Campione dei Combattenti"] = {
1259617,
},
["Frenesia Floreale"] = {
1259660,
},
["Cavallo a Molla"] = {
1259687,
},
["Raccolta Sedia Gemmata di Lunargenta"] = {
1259841,
},
["Raccolta Panca di Lunargenta"] = {
1259843,
},
["Raccolta Palo per Recinzione di Lunargenta"] = {
1259844,
},
["Raccolta Letto dei Sin'dorei"] = {
1259847,
},
["Raccolta Porta d'Ingresso delle Sponde Brezza Aguzza"] = {
1259849,
},
["[DNT] [AUTOGEN] Collect Legion's Fel Brazier - DO NOT USE - new asset in place"] = {
1259919,
},
["Gatto Portafortuna"] = {
1259999,
},
["Poliedro Pentadorato del Professore"] = {
1260050,
},
["Raccolta Candeliere Draconico"] = {
1260067,
},
["Raccolta Forno di Valdrakken"] = {
1260068,
},
["Raccolta Bacino dello Scriba Draconico"] = {
1260069,
},
["Raccolta Grimorio dei Cinque Stormi"] = {
1260070,
},
["Raccolta Recinzione di Lunargenta"] = {
1260071,
},
["Raccolta Porta d'Ingresso di Lunargenta"] = {
1260072,
},
["Raccolta Cassa del Magazzino Coperta di Ruggine Aperta"] = {
1260218,
},
["Raccolta Avanzi da Asporto di Cavafonda"] = {
1260219,
},
["Raccolta Zanna da Terra di Brezza Aguzza"] = {
1260220,
},
["Raccolta Letto di Pietra di Kharanos"] = {
1260221,
},
["Raccolta Lampione di Forgiascura"] = {
1260222,
},
["Raccolta Guardaroba Nanico Adornato"] = {
1260241,
},
["Idolo Fetido del Dendrobate"] = {
1260244,
},
["Polvere d'Abbellimento a Prova di Bomba di Griftah"] = {
1260254,
},
["Fregio Iridescente della Capitana dei Guardaboschi"] = {
1260265,
},
["Tiro Ingannevole Argenteo"] = {
1260266,
},
["Raccolta Gulasch dei Qalashi"] = {
1260274,
},
["Raccolta Incensiere di Fumo Solare"] = {
1260275,
},
["Raccolta Sedia del Portico di Brezza Aguzza"] = {
1260276,
},
["Raccolta Pendente dei Troll Purificato"] = {
1260280,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_RopeKnot01.m2"] = {
1260281,
},
["Strisciabosco Incontaminato"] = {
1260354,
},
["Eco di Aln'sharan"] = {
1260356,
},
["Raccolta Sedia di Pietra di Forgiascura"] = {
1260360,
},
["[DNT] [AUTOGEN] Collect Kharanos Stone Bed - DO NOT USE - new asset present"] = {
1260361,
},
["Raccolta Braciere di Segnalazione di Riposo Alato"] = {
1260363,
},
["Raccolta Lampada a Sospensione di Valdrakken"] = {
1260364,
},
["Raccolta Lampione di Valdrakken"] = {
1260365,
},
["Raccolta Calderone a Sospensione di Valdrakken"] = {
1260366,
},
["Vista Nulla"] = {
1260459,
},
["Seme dei Radicei Verdeggiante"] = {
1260483,
},
["Piuma Radiosa"] = {
1260592,
1265806,
},
["Terrorscaglia Ricoperta di Tenebre"] = {
1260627,
1260633,
},
["Raccolta Forgia di Roccavento"] = {
1260651,
},
["Raccolta Registro del Tirisgarde Evocato"] = {
1260652,
},
["Raccolta Tenda degli Illidari"] = {
1260653,
},
["Raccolta Replica del Martello di Khaz'goroth"] = {
1260654,
},
["Raccolta Candela della Legione Grande"] = {
1260655,
},
["Raccolta Candela della Legione Piccola"] = {
1260656,
},
["Raccolta Replica delle Cronache delle Ere"] = {
1260657,
},
["Raccolta Fontana da Taglio dell'Arcan'dor"] = {
1260659,
},
["Raccolta Fontana della Guglia della Notte"] = {
1260660,
},
["Raccolta Fontana del Giardino della Magistra"] = {
1260661,
},
["Raccolta Manichino d'Allenamento di Lunargenta"] = {
1260663,
},
["Raccolta Amuleto dei Troll Purificato"] = {
1260664,
},
["Raccolta Cubo Horadrico di Sanctuarium"] = {
1260747,
},
["Arco del Concorrente Thalassiano"] = {
1260760,
},
["Bolla del Factotum"] = {
1260784,
},
["Marchio del Dragatore Miserabile"] = {
1260864,
},
["Raccolta Lampione Fumoso"] = {
1260891,
},
["Raccolta Cassa Rinforzata Gilneana"] = {
1260897,
},
["Raccolta Tavolo Gilneano Piccolo"] = {
1260901,
},
["Raccolta Replica del Tomo degli Strumenti della Rovina"] = {
1260903,
},
["Raccolta Rullo del Gioielliere Tauren"] = {
1260911,
},
["Collect [DNT] Tauren Soup Pot - do not use - new asset"] = {
1260912,
},
["Raccolta Lampadario da Guerra degli Zandalari"] = {
1260915,
},
["Raccolta Arazzo di Valdrakken Pentagonale"] = {
1260926,
},
["Raccolta Rastrelliera di Strumenti degli Artigiani Amani"] = {
1260927,
},
["Raccolta Calderone con Brodo Nutriente dell'Hash'ey"] = {
1260928,
},
["Raccolta Spiedo del Caccialance Amani"] = {
1260929,
},
["Raccolta Calderone Vuoto degli Amani"] = {
1260930,
},
["Raccolta Idolo Intagliato di Nalorakk, Loa della Guerra"] = {
1260931,
},
["Raccolta Stendardo della Tribù Amani"] = {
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
["Raccolta Idolo Intagliato di Jan'alai, Loa del Fuoco"] = {
1260978,
},
["Raccolta Calderone degli Amani Ribollente"] = {
1260979,
},
["Barile di Vino"] = {
1260985,
},
["Forgia di Rocciafredda"] = {
1260987,
},
["Rastrelliera delle Armi dei Roccianera"] = {
1260988,
},
["Braciere di Segnalazione Ancestrale"] = {
1260990,
},
["Stringa di Luci di Draenetista"] = {
1261008,
},
["Telescopio da Scrutastelle dei Draenei"] = {
1261025,
},
["Tavolo dell'Architetto di Rocciafredda"] = {
1261027,
},
["Braciere Rialzato di Rocciafredda"] = {
1261032,
},
["Cassa per Spedizioni di Legno"] = {
1261045,
},
["Barile Rinforzato Orchesco"] = {
1261066,
},
["Bacino Draenoriano"] = {
1261071,
},
["Candeliere di Draenetista"] = {
1261075,
},
["Letto a Castello dei Roccianera"] = {
1261081,
},
["Raccolta Stendardo di Bronzo degli Esiliati"] = {
1261084,
},
["Raccolta Incudine da Fabbro dei Draenei"] = {
1261085,
},
["Raccolta Olopedana dei Draenei"] = {
1261086,
},
["Raccolta Olovia dei Draenei"] = {
1261087,
},
["Raccolta Forgia di Cristallo dei Draenei"] = {
1261088,
},
["Raccolta Incudine Runica di Dalaran"] = {
1261089,
},
["Raccolta Pozione Nera Tappata"] = {
1261090,
},
["Raccolta Forcone Gilneano"] = {
1261091,
},
["Raccolta Alambicco dell'Alchimista Pandaren"] = {
1261092,
},
["Raccolta Calderone di Vilsangue Orchesco"] = {
1261093,
},
["Raccolta Pozza della Divinazione Stellata"] = {
1261094,
},
["Raccolta Lampada in Bottiglia di Boralus"] = {
1261096,
},
["Raccolta Spedizione di Bottiglie degli Zandalari"] = {
1261097,
},
["Raccolta Pozza di Meditazione dell'Aspirante"] = {
1261098,
},
["Raccolta Calice Ingioiellato dei Venthyr"] = {
1261099,
},
["Raccolta Cono d'Animum Protetto da un Velo"] = {
1261100,
},
["Raccolta Candele di Sego del Peccato"] = {
1261101,
},
["Raccolta Bottiglia di Elisir del Drago"] = {
1261102,
},
["Raccolta Arazzo dei Cinque Stormi"] = {
1261103,
},
["Branda Orchesca"] = {
1261122,
},
["Razza della Tempesta Accresciuta"] = {
1261155,
},
["Raccolta Console Stellare degli Aldor"] = {
1261194,
},
["Raccolta Simbolo dell'Occhio dei Maghi"] = {
1261195,
},
["Raccolta Recipiente del Fuoco del Crepuscolo"] = {
1261196,
},
["Raccolta Lampada da Tavolo dei Pandaren"] = {
1261197,
},
["Raccolta Braciere dei Mogu Intenso"] = {
1261198,
},
["Raccolta Bottiglia d'Animum dei Venthyr"] = {
1261199,
},
["Raccolta Pozzo Coperto di Brezza Aguzza"] = {
1261200,
},
["Raccolta Tavolo da Lavoro dello Speziale"] = {
1261201,
},
["Raccolta Portale Postale di Stampafischi"] = {
1261204,
},
["Raccolta Alambicco dell'Alchimista Nerubiano"] = {
1261205,
},
["Tappeto Circolare di Argus"] = {
1261231,
},
["Letto di Karabor"] = {
1261232,
},
["Dragofalco Ardente"] = {
1261291,
},
["Dragofalco d'Olivina"] = {
1261293,
},
["Dragofalco Ombrale"] = {
1261296,
},
["Dragofalco Cremisi"] = {
1261298,
},
["Dragofalco di Cobalto"] = {
1261302,
},
["Grinfiafina degli Amani"] = {
1261316,
},
["Zampalesta di Lunargenta Cremisi"] = {
1261322,
},
["Zampalesta Ceruleo"] = {
1261323,
},
["Straziatore Brutovespro"] = {
1261332,
},
["Difensore di Buferion Confinato"] = {
1261334,
},
["Superbia del Cercaprede"] = {
1261336,
},
["Ira del Cercaprede"] = {
1261337,
},
["Incubo del Cercaprede"] = {
1261338,
},
["Scavaterra Benedetto degli Amani"] = {
1261348,
},
["Giganto Manis"] = {
1261349,
},
["Pango degli Scorzasecca"] = {
1261351,
},
["Orso Benedetto degli Amani"] = {
1261357,
},
["Orso da Guerra Ancestrale"] = {
1261360,
},
["Mamma Orsa da Guerra degli Scorzasecca"] = {
1261362,
},
["Orso Malefico degli Amani"] = {
1261369,
},
["Destriero Scarlatto Abbandonato"] = {
1261391,
},
["[DNT] Fish Pickup"] = {
1261428,
},
["Raccolta Icona di Cristallo dei Naaru"] = {
1261465,
},
["Raccolta Storia del Penultimo Re dei Lich"] = {
1261467,
},
["Raccolta Braciere Grande di Elune"] = {
1261468,
},
["Raccolta Cuore Oscuro di Galakrond Prosciugato"] = {
1261469,
},
["Raccolta Pergamena della Caduta di K'aresh"] = {
1261470,
},
["Raccolta Tomo del Sopravvissuto"] = {
1261473,
},
["Raccolta Coppia di Ciottoli di Ardesia"] = {
1261477,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Structure_Awning01.m2"] = {
1261486,
},
["Raccolta Focus Energetico di Lunargenta"] = {
1261488,
},
["Sandali di Stoffa del Concorrente Thalassiano"] = {
1261490,
},
["Scarpe di Cuoio del Concorrente Thalassiano"] = {
1261491,
},
["Stivali di Maglia del Concorrente Thalassiano"] = {
1261492,
},
["Stivali a Piastre del Concorrente Thalassiano"] = {
1261493,
},
["Raccolta Ciottolo di Ardesia"] = {
1261506,
},
["Raccolta Finestra di Legno Rinforzata di Ferro"] = {
1261507,
},
["Raccolta Sentiero di Ciottoli di Ardesia"] = {
1261508,
},
["Raccolta Trio di Ciottoli di Ardesia"] = {
1261510,
},
["Raccolta Pietra Miliare di Suramar"] = {
1261511,
},
["Raccolta Torcia da Guerra degli Zandalari"] = {
1261513,
},
["Raccolta Zona Ristoro del Rifugio Tirosaldo"] = {
1261514,
},
["Raccolta Replica della Saga dei Valarjar"] = {
1261515,
},
["Raccolta Struttura del Cantastorie Tauren"] = {
1261516,
},
["Raccolta Quadro \"Ritratto dell'Artista come Giovane Goblin\""] = {
1261517,
},
["Raccolta Braciere da Guerra degli Zandalari"] = {
1261518,
},
["Raccolta Struttura del Conciatore di Alto Monte"] = {
1261523,
},
["Raccolta Stendardo dei Corno Celeste"] = {
1261524,
},
["Raccolta Arazzo \"Unità delle Spine\""] = {
1261527,
},
["Raccolta Lampada di Lava del Maelstrom"] = {
1261528,
},
["Raccolta Bottiglia di Vetro di Rovonero"] = {
1261529,
},
["Raccolta Rastrelliera per Pesce della Baia di Baradin"] = {
1261533,
},
["Raccolta Lampada Fumosa"] = {
1261537,
},
["Raccolta Lampada Fumosa da Terra"] = {
1261538,
},
["Raccolta Barile Gilneano Tappato"] = {
1261539,
},
["Raccolta Candeliere dei Sin'dorei Adornato"] = {
1261542,
},
["Raccolta Forgia dell'Artigiano Sin'dorei"] = {
1261544,
},
["Raccolta Fontana a Guglia di Lunargenta"] = {
1261545,
},
["Raccolta Lampadario Ingioiellato di Lunargenta"] = {
1261547,
},
["Raccolta Sedia dei Furia del Sole Dorata"] = {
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
["Aquila Piumavile Maledetta"] = {
1261576,
},
["Lacerartiglio Famelico"] = {
1261579,
},
["Lacerartiglio Insaziabile"] = {
1261583,
},
["Lacerartiglio Furtivo"] = {
1261584,
},
["Lacerartiglio Frenetico"] = {
1261585,
},
["Faucertola Malvagia"] = {
1261629,
1261648,
},
["Selvante Bronzeo"] = {
1261668,
},
["Aquilon Bronzeo"] = {
1261671,
},
["Piccolo Carboncino"] = {
1261676,
},
["Insetto Necrofago Bronzeo"] = {
1261677,
},
["Alagreve Bronzeo"] = {
1261681,
},
["[DNT] Infinite Knowledge"] = {
1270148,
},
["Piccola Cenerina"] = {
1261687,
},
["Set: Conquistatore Rovente"] = {
1261729,
},
["Raccolta Pubblicità \"Quello Che Hai Sempre Voluto\""] = {
1261767,
},
["Raccolta Set di Pietre Miliari di Suramar"] = {
1261768,
},
["Nullonucleo Svelato"] = {
1261831,
},
["Nullonucleo Corrotto"] = {
1261832,
},
["Nullonucleo Fanatico"] = {
1261837,
},
["Nullonucleo Famelico"] = {
1261838,
},
["Bocciolo di Fenditura"] = {
1261839,
},
["Raccolta Mulino a Vento Gilneano Piccolo"] = {
1261850,
},
["Raccolta Poltrona Foderata Elegante"] = {
1261851,
},
["Raccolta Barile Elfico Elegante Aperto"] = {
1261852,
},
["Raccolta Tavolo Curvo Elegante"] = {
1261853,
},
["Raccolta Totem Intimidatorio della Tribù di Nevealta"] = {
1261857,
},
["Raccolta Pozione Verde Gilneana"] = {
1261858,
},
["Raccolta Cassetta della Posta Gilneana"] = {
1261859,
},
["Raccolta Mappa Gilneana"] = {
1261860,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Cooking_Cauldron01.m2"] = {
1261861,
},
["Occhio di Falco dei Lungopasso"] = {
1262341,
1262344,
},
["Occhio di Lince del Contrabbandiere"] = {
1262297,
1262300,
},
["Colpi di Precisione Addizionati"] = {
1262057,
1262110,
},
["Colpi Esplosivi Piombati"] = {
1262121,
1262123,
},
["B0P, Curatore dei Bum"] = {
1261968,
},
["Raccolta Aquilone a Freccia dei Corno Celeste"] = {
1261949,
},
["Raccolta Aquilone a Freccia a Sospensione"] = {
1261950,
},
["Raccolta Aquilone ad Aquila dei Corno Celeste"] = {
1261951,
},
["Raccolta Stendardo dei Totem Sanguinario"] = {
1261952,
},
["Raccolta Tappeto del Campo Narache"] = {
1261953,
},
["M0LL1, Anomalia Atomica"] = {
1261971,
},
["Pietra del Ritorno Richiamata dalla Luce"] = {
1261979,
},
["Calderone di Vilsangue Orchesco"] = {
1262011,
},
["Riempimento Borsello con Sabbia"] = {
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
["Raccolta Mosaico del Crepuscolo a Scaglie"] = {
1262136,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Storage_Urn04.m2"] = {
1262137,
},
["[DNT] Summon Dog"] = {
1262413,
},
["Scintilla della Radiosità"] = {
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
["Raccolta Ricicloforno di Gnomeregan"] = {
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
["Set: Abiti di Mezzanotte dell'Occultista"] = {
1262572,
},
["Set: Abiti Azzurri dell'Occultista"] = {
1262576,
},
["Set: Abiti Color Seppia dell'Occultista"] = {
1262584,
},
["Set: Abiti Erbosi dell'Occultista"] = {
1262585,
},
["Set: Abiti Nebulosi dell'Occultista"] = {
1262591,
},
["Set: Abiti Profondi dell'Occultista"] = {
1262592,
},
["Set: Abiti Mimetici dell'Occultista"] = {
1262613,
},
["Set: Abiti Color Mattone dell'Occultista"] = {
1262615,
},
["Set: Abiti Vivaci dell'Occultista"] = {
1262639,
},
["Set: Abiti Sbiaditi dell'Occultista"] = {
1262640,
},
["Set: Abiti Arancioni dell'Occultista"] = {
1262641,
},
["Set: Abiti Rosei dell'Occultista"] = {
1262642,
},
["Set: Divisa Color Prugna dell'Occultista"] = {
1262644,
},
["Set: Vesti del Danzaradici Hara'ti"] = {
1262677,
},
["Set: Vesti del Guardaradici Hara'ti"] = {
1262685,
},
["Set: Completo dell'Esploratore Hara'ti"] = {
1262689,
},
["Set: Armatura del Guardiano Hara'ti"] = {
1262693,
},
["Set: Divisa Cremisi dell'Occultista"] = {
1262725,
},
["Set: Divisa Viola dell'Occultista"] = {
1262728,
},
["Set: Divisa Acquatica dell'Occultista"] = {
1262729,
},
["Set: Divisa Nevosa dell'Occultista"] = {
1262730,
},
["Set: Divisa Solare dell'Occultista"] = {
1262732,
},
["Cucciolo di Smeraldo"] = {
1262832,
},
["Guglia a Spirale Dorata"] = {
1262837,
},
["Sanguidraco del Gladiatore Galattico"] = {
1262840,
},
["Pilastro a Spirale del Tuono Azzurro"] = {
1262850,
},
["Pozione di Cura Potente"] = {
1262857,
},
["Raccolta Palo Strutturale di Nazjatar"] = {
1262867,
},
["Raccolta Anemoni Spirituali"] = {
1262868,
},
["Raccolta Vassoio per Dolci di Lunargenta Elegante"] = {
1262869,
},
["Raccolta Piatto di Gruppo di Cantoeterno"] = {
1262870,
},
["Raccolta Libreria Vuota del Ramingo della Sapienza"] = {
1262871,
},
["Raccolta Vasca da Bagno di Orgrimmar"] = {
1262872,
},
["Essenza di Carogna"] = {
1262873,
},
["Pestaruote v11"] = {
1262886,
},
["Coltello da Conciatore di Forgiasole"] = {
1262899,
},
["Coltello da Scuoiatore di Forgiasole"] = {
1262905,
},
["Set: Vessillo Corrotto del Crociato"] = {
1262915,
},
["Piccone di Forgiasole"] = {
1262919,
},
["Do, Figlio di Fi'lo"] = {
1262925,
},
["Raccolta Stendardo dei Mag'har delle Terre Esterne"] = {
1262944,
},
["Raccolta Spaventapasseri Esca degli Arakkoa"] = {
1262945,
},
["Raccolta Totem del Re Artiglio"] = {
1262946,
},
["Raccolta Piedistallo dell'Oloproiettore dei Draenei"] = {
1262947,
},
["Raccolta Criobaccello di Forte Tempesta"] = {
1262948,
},
["Raccolta Telaio della Tessitrice dei Draenei"] = {
1262949,
},
["Raccolta Trasmittente dei Draenei"] = {
1262950,
},
["Raccolta Cartello di Cristallo"] = {
1262951,
},
["Raccolta Tavolo Rotondo dei Draenei Dorato"] = {
1262952,
},
["Raccolta Libreria degli Aldor"] = {
1262953,
},
["Raccolta Candeliere di Shattrath"] = {
1262954,
},
["Raccolta Lampione di Shattrath"] = {
1262955,
},
["Raccolta Drappo degli Esiliati Maestoso"] = {
1262956,
},
["Raccolta Panca di Dalaran Argentata"] = {
1262957,
},
["Raccolta Paletto di Dalaran"] = {
1262958,
},
["Raccolta Sacca Postale dei Volvar"] = {
1262960,
},
["Raccolta Stendardo di Dalaran Dorato"] = {
1262963,
},
["Raccolta Libreria dello Studioso di Dalaran"] = {
1262964,
},
["Raccolta Lampadario Solare del Kirin Tor"] = {
1262965,
},
["Raccolta Cassa del Kirin Tor"] = {
1262966,
},
["Raccolta Cartello Stradale di Dalaran"] = {
1262968,
},
["Raccolta Tavolo di Vetro del Kirin Tor"] = {
1262969,
},
["Raccolta Globo di Sangue dei San'layn"] = {
1262970,
},
["Raccolta Recipiente di Piaga della Corona di Ghiaccio"] = {
1262971,
},
["Raccolta Kit dell'Alchimista Pandaren"] = {
1262976,
},
["Raccolta Panca di Halaa"] = {
1262977,
},
["Raccolta Trivella Elettrificata dei Mogu Ricostruita"] = {
1262979,
},
["Raccolta Barile di Legno di Mare"] = {
1262991,
},
["Raccolta Capanna di Legno di Mare dei Murloc"] = {
1262992,
},
["Raccolta Pila di Rifiuti di Legno di Mare"] = {
1262993,
},
["Raccolta Stendardo di Scaglie e Conchiglie"] = {
1262994,
},
["Raccolta Campane del Vento dei Murloc"] = {
1262995,
},
["Raccolta Mensole da Esposizione di Dalaran"] = {
1263006,
},
["Raccolta Pilone d'Individuazione Fallimenti Inefficace"] = {
1263007,
},
["Raccolta Automartello di Dalaran"] = {
1263008,
},
["Raccolta Assortimento del Gioielliere di Suramar"] = {
1263009,
},
["Raccolta Borsa di Scaglie dei Naga"] = {
1263010,
},
["Raccolta Premio Eterno di Azshara"] = {
1263011,
},
["Raccolta Braciere di Azshara"] = {
1263012,
},
["Raccolta Sedia dell'Anima Aspirante"] = {
1263013,
},
["Raccolta Lampione di Selvarden"] = {
1263014,
},
["Raccolta Cassa di Maldraxxus"] = {
1263015,
},
["Raccolta Tomo dei Rituali di Maldraxxus"] = {
1263016,
},
["Raccolta Barile di Animum dei Kyrian"] = {
1263017,
},
["Raccolta Santuario dei Silfi della Notte Cavo"] = {
1263018,
},
["Raccolta Tavolo Esagonale degli Alienatori"] = {
1263019,
},
["Raccolta Cesti a Sospensione di Selvarden"] = {
1263020,
},
["Raccolta Cassa del Magazzino Grande di Revendreth"] = {
1263021,
},
["Raccolta Tappeto di Cuoio Ricucito del Margravio"] = {
1263022,
},
["Raccolta Libreria del Cartello Ta"] = {
1263025,
},
["Raccolta Cassa da Cattura del Cartello Xy"] = {
1263029,
},
["Set: Vessillo del Crepuscolo del Crociato"] = {
1263030,
},
["Raccolta Fontana del Forte di Tyr Titanica"] = {
1263035,
},
["Raccolta Sedia del Coboldo Scavatore"] = {
1263037,
},
["Raccolta Trio di Candele dei Coboldi"] = {
1263038,
},
["Raccolta Carro dei Coboldi"] = {
1263039,
},
["Raccolta Tendone di Legno Addobbato con Candele"] = {
1263040,
},
["Raccolta Rastrelliera per Candele del Maestro della Cera"] = {
1263042,
},
["Set: Vessillo Vendicativo del Crociato"] = {
1263043,
},
["Raccolta Totem di Picco del Tuono"] = {
1263085,
},
["Raccolta Idolo Intagliato di Halazzi, Loa della Caccia"] = {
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
["Raccolta Statua a Forma di Gnomo del Giardino Lussureggiante"] = {
1263112,
},
["Raccolta Stendardo con Orizzonte del Kirin Tor"] = {
1263122,
},
["Raccolta Gabbia di Vilacciaio a Sospensione"] = {
1263123,
},
["Raccolta Rastrelliera del Pescatore di Brezza Aguzza Minimale"] = {
1263124,
},
["Raccolta Corda per il Bucato Gilneana"] = {
1263125,
},
["Raccolta Rete da Pesca dei Pandaren"] = {
1263126,
},
["Raccolta Elekk di Peluche Adorato"] = {
1263127,
},
["Raccolta Aquilone Volante ad Aquila dei Corno Celeste"] = {
1263128,
},
["Raccolta Piattaforma di Trasporto di K'aresh"] = {
1263132,
},
["Raccolta Rastrelliera del Pescatore di Brezza Aguzza"] = {
1263133,
},
["Set: Vessillo Pio del Crociato"] = {
1263140,
},
["Raccolta Braciere di Naakroa"] = {
1263150,
},
["Raccolta Pilone di Raccolta della Guardia dell'Ombra"] = {
1263151,
},
["Raccolta Portale del Protettorato dei K'areshi"] = {
1263152,
},
["Raccolta Sifone d'Energia della Guardia dell'Ombra"] = {
1263153,
},
["Set: Wendigo Lanoso"] = {
1263286,
},
["Elekk di Peluche Adorato"] = {
1263360,
},
["Predatore Mantolume Zampacielo"] = {
1263369,
},
["Alalacera della Progenie Oscura"] = {
1263384,
},
["Lupino Cremisi"] = {
1263387,
},
["Raccolta Talismano Legato con Osso Semplice"] = {
1263452,
},
["Raccolta Talismano Tribale Marchiato dal Vento"] = {
1263453,
},
["Raccolta Talismano del Sognatore Amani"] = {
1263454,
},
["Raccolta Talismano di Corda Grezzo"] = {
1263455,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_KnickKnack01.m2"] = {
1263456,
},
["Raccolta Anello dei Troll Purificato"] = {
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
["Raccolta Pigna Ardente degli Amani"] = {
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
["Raccolta Raptor di Peluche Adorato"] = {
1263485,
},
["Raccolta Stendardo del Diplomatico Sabbiafurente"] = {
1263486,
},
["Raccolta Totem dei Saggi delle Maree"] = {
1263487,
},
["Raccolta Verga da Incantamento dei Drust"] = {
1263488,
},
["Raccolta Cuscino Arrotolato dell'Aspirante Kyrian"] = {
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
["Raccolta Barile di Legno Rinforzato"] = {
1263497,
},
["Raccolta Barile di Legno Rinforzato Vuoto"] = {
1263498,
},
["Raccolta Sedia Fungina del Giardino Lussureggiante"] = {
1263499,
},
["Raccolta Finestra del Bocciolo Primaverile"] = {
1263500,
},
["Raccolta Gazebo del Bocciolo Primaverile"] = {
1263501,
},
["Raccolta Letto di Legno Raffinato"] = {
1263502,
},
["Zampalesta Spettrale"] = {
1263635,
},
["Seme della Speranza Radiosa"] = {
1263644,
1285918,
},
["Set: Retaggio dell'Isola Errante"] = {
1263665,
1263719,
},
["Raccolta Melo Autunnale di Elwynn"] = {
1263736,
},
["Raccolta Melo Autunnale di Punta della Fondazione"] = {
1263737,
},
["Raccolta Pagaia da Fiume di Brezza Aguzza"] = {
1263792,
},
["Raccolta Tappeto Ricucito Decorato di Zanne"] = {
1263793,
},
["Raccolta Tappeto Ricucito Piccolo"] = {
1263794,
},
["Raccolta Segmento di Condotto Etereo"] = {
1263795,
},
["Raccolta Segmento di Condotto Etereo Inclinato"] = {
1263796,
},
["Raccolta Segmento di Condotto Etereo Lungo"] = {
1263797,
},
["Raccolta Segmento di Condotto Etereo ad Angolo"] = {
1263798,
},
["Raccolta Vasca da Bagno di Legno Vuota"] = {
1263799,
},
["Set: Telamagica Elaborata di Carbone"] = {
1263852,
},
["Set: Telamagica Elaborata di Lavanda"] = {
1263854,
},
["Set: Telamagica Elaborata di Rubino"] = {
1263856,
},
["Set: Telamagica Elaborata d'Oro"] = {
1263857,
},
["Draghetto Lunare"] = {
1263911,
},
["Ragnofreddo"] = {
1263916,
},
["Raccolta Glorioso Pendente di Rukhmar"] = {
1263925,
},
["Raccolta Scritti di Reshad l'Esiliato"] = {
1263926,
},
["Raccolta Pergamena del Proselito"] = {
1263927,
},
["Raccolta Attrezzi di Alchimia degli Arakkoa"] = {
1263928,
},
["Raccolta Tavolo Circolare della Vetta dei Cieli"] = {
1263929,
},
["Raccolta Scaffale di Libreria degli Alti Arakkoa"] = {
1263930,
},
["Raccolta Scaffale dell'Alchimista degli Alti Arakkoa"] = {
1263931,
},
["Raccolta Scaffale degli Alti Arakkoa"] = {
1263932,
},
["Raccolta Statua \"Gloria Crescente di Rukhmar\""] = {
1263933,
},
["Raccolta Occhio di Terokk Incorrotto"] = {
1263936,
},
["Zelo del Vuoto Portatile"] = {
1263966,
},
["Raccolta Finestra di Casa e Carena"] = {
1263973,
},
["Raccolta Segmento di Condotto Etereo ad Angolo Esposto"] = {
1263974,
},
["Raccolta Segmento di Condotto Etereo Lungo Esposto"] = {
1263975,
},
["Set: Divisa d'Argento del Guardiano del Sud"] = {
1264004,
},
["Set: Divisa d'Oro del Guardiano del Sud"] = {
1264009,
},
["Set: Divisa di Rame del Guardiano del Sud"] = {
1264011,
},
["Set: Divisa di Ferro del Guardiano del Sud"] = {
1264013,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Storage_Urn03.m2"] = {
1264019,
},
["Raccolta Panca di Legno Foderata"] = {
1264021,
},
["Raccolta Cassa di Legno Robusta"] = {
1264022,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Incense02.m2"] = {
1264023,
},
["Cauterizzazione Tossine"] = {
1264030,
},
["Raccolta Segmento di Condotto Etereo Intersecante Esposto"] = {
1264045,
},
["Raccolta Segmento di Condotto Etereo ad Angolo Rinforzato"] = {
1264046,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Furniture_Shelf01.m2"] = {
1264049,
},
["Fontana Dorata"] = {
1264100,
},
["Encomio della Spedizione delle Scaglie di Drago"] = {
1264120,
},
["Encomio dei Centauri Maruuk"] = {
1264121,
},
["Encomio dei Tuskarr di Iskaara"] = {
1264122,
},
["Encomio dell'Accordo di Valdrakken"] = {
1264123,
},
["Encomio dei Niffen di Loamm"] = {
1264125,
},
["Encomio dei Custodi del Sogno"] = {
1264127,
},
["Prole di Vyranoth"] = {
1264184,
},
["Raccolta Segmento di Condotto Etereo Inclinato Esposto"] = {
1264195,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Brazier01.m2"] = {
1264197,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope01_NoAnim.m2"] = {
1264198,
},
["Raccolta Fontana Fungina del Giardino Lussureggiante"] = {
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
["Paracadute del Saltafunghi"] = {
1264273,
},
["Set: Vessillo Elegante dei Cavalieri del Sangue"] = {
1264348,
},
["Set: Vessillo Elegante del Rifugio"] = {
1264350,
},
["Raccolta Ciotola d'Acqua per l'Amico di Zampa"] = {
1264368,
},
["Raccolta Letto e Copertina per l'Amico di Zampa"] = {
1264369,
},
["Raccolta Letto per l'Amico di Zampa"] = {
1264370,
},
["Raccolta Tappeto di Pelliccia di Lupo dell'Odio"] = {
1264380,
},
["Raccolta Forziere del Primo Maligno"] = {
1264381,
},
["Raccolta Partita a Scacchi di Sanctuarium"] = {
1264382,
},
["Raccolta Scacchiera di Sanctuarium"] = {
1264383,
},
["Raccolta Alfiere Oscuro degli Scacchi di Sanctuarium"] = {
1264384,
},
["Raccolta Torre Oscura degli Scacchi di Sanctuarium"] = {
1264385,
},
["Raccolta Regina Oscura degli Scacchi di Sanctuarium"] = {
1264386,
},
["Raccolta Pedone Oscuro degli Scacchi di Sanctuarium"] = {
1264387,
},
["Raccolta Cavallo Oscuro degli Scacchi di Sanctuarium"] = {
1264388,
},
["Raccolta Re Oscuro degli Scacchi di Sanctuarium"] = {
1264389,
},
["Raccolta Alfiere Luminoso degli Scacchi di Sanctuarium"] = {
1264390,
},
["Raccolta Torre Luminosa degli Scacchi di Sanctuarium"] = {
1264391,
},
["Raccolta Regina Luminosa degli Scacchi di Sanctuarium"] = {
1264392,
},
["Raccolta Pedone Luminoso degli Scacchi di Sanctuarium"] = {
1264393,
},
["Raccolta Cavallo Luminoso degli Scacchi di Sanctuarium"] = {
1264394,
},
["Raccolta Re Luminoso degli Scacchi di Sanctuarium"] = {
1264395,
},
["Raccolta Sacca da Pugilato del Circolo dei Combattenti"] = {
1264396,
},
["Arsenale: Armi degli Hara'ti"] = {
1264403,
},
["Set: Vessillo Elegante dei Magistri"] = {
1264409,
},
["Set: Vessillo Elegante Derubato"] = {
1264412,
},
["Set: Vessillo Elegante dei Lungopasso"] = {
1264414,
},
["Set: Ornamenti del Dignitario dei Lungopasso"] = {
1264420,
},
["Set: Ornamenti del Dignitario dei Magistri"] = {
1264421,
},
["Set: Ornamenti del Dignitario dei Cavalieri del Sangue"] = {
1264422,
},
["Set: Ornamenti del Dignitario del Rifugio"] = {
1264423,
},
["Set: Ornamenti del Dignitario Derubato"] = {
1264424,
},
["Set: Completo del Mondano Derubato"] = {
1264428,
},
["Set: Completo del Mondano dei Cavalieri del Sangue"] = {
1264430,
},
["Set: Completo del Mondano dei Magistri"] = {
1264432,
},
["Set: Completo del Mondano dei Lungopasso"] = {
1264433,
},
["Set: Completo del Mondano del Rifugio"] = {
1264435,
},
["Pozione della Libertà d'Azione Intrisa di Vuoto"] = {
1264446,
},
["Raccolta Struttura di Cuccia per l'Amico di Zampa"] = {
1264448,
},
["Raccolta Tetto di Cuccia di Elwynn per l'Amico di Zampa"] = {
1264449,
},
["Fotocamera per Finali"] = {
1264476,
},
["Smorzatore di Luce Craniale"] = {
1264523,
},
["Caschetto Spaccarocce"] = {
1264524,
},
["Supporto Roccioso da Carico Pesante"] = {
1264525,
},
["Forbicine Autoaffilanti dei Sin'dorei"] = {
1264526,
},
["Canna da Pesca con Avvolgitore dei Sin'dorei"] = {
1264527,
},
["Tenaglie da Gigagemme"] = {
1264528,
},
["Strumento Multiuso del Turborottamatore V9"] = {
1264529,
},
["Scalinata"] = {
1264534,
},
["Verga da Mescolatura dell'Alchimista Dorata"] = {
1264550,
},
["Mattarello Dorato dei Sin'dorei"] = {
1264551,
},
["Penna Dorata dei Sin'dorei"] = {
1264552,
},
["Aggiunta Cristallo Etercaricato Ambientale al Magazzino"] = {
1264573,
},
["Dragofalco Piccino"] = {
1264611,
},
["Bruno Battagliero"] = {
1264621,
},
["Bronco Balistico"] = {
1264643,
},
["Attrezzi da Fabbro di Forgiasole"] = {
1264644,
},
["Attrezzi da Conciatore di Forgiasole"] = {
1264645,
},
["Set di Aghi di Forgiasole"] = {
1264646,
},
["Falcetto di Forgiasole"] = {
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
["Pozione della Fase del Vuoto"] = {
1264689,
},
["Croccantino"] = {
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
["Raccolta Sacchetto di Carta Marrone"] = {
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
["Predatore Mantolume Zampaneve"] = {
1264988,
},
["Raccolta Pezzi di Cuoio di Brezza Aguzza Arrotolati"] = {
1265031,
},
["Raccolta Corde di Brezza Aguzza a Sospensione Bassa"] = {
1265032,
},
["Raccolta Corde di Brezza Aguzza a Sospensione Annodate"] = {
1265033,
},
["Raccolta Corde di Brezza Aguzza a Sospensione Zannute"] = {
1265034,
},
["Raccolta Corde di Brezza Aguzza a Sospensione Semplici"] = {
1265035,
},
["Raccolta Corde di Brezza Aguzza a Sospensione Decorate"] = {
1265036,
},
["Raccolta Corde di Brezza Aguzza a Sospensione Leggermente Decorate"] = {
1265037,
},
["Ramo di Essenza Rigogliosa"] = {
1265127,
},
["Corno Cinereo del Custode Caduto"] = {
1265309,
},
["Scudo dell'Albero Guardiano"] = {
1265336,
1282103,
},
["Piccolo Cercaprede"] = {
1265397,
},
["Lancio Frammento di Pietra del Giuramento"] = {
1265476,
},
["Consiglio Ingegnoso"] = {
1265528,
},
["Raccolta Maschera di Akil'zon, Loa della Vittoria"] = {
1265622,
},
["Zampalesta Lucente"] = {
1265784,
},
["Zampalesta di Smeraldo"] = {
1265785,
},
["Chiave Universale Thalassiana"] = {
1265786,
1265906,
},
["Piuma Ombrale"] = {
1265805,
1265809,
},
["Ricordo Distorto"] = {
1265969,
},
["Totem del Vudù Rivitalizzante"] = {
1265990,
},
["Posizionamento Nucleo di Vildragone"] = {
1266040,
},
["Stella il Drago Fortunato"] = {
1266115,
},
["Gummi il Dragone Luminoso"] = {
1266148,
},
["Raccolta Libreria di Valdrakken"] = {
1266209,
},
["Sanguidraco del Gladiatore Velenoso"] = {
1266211,
},
["Bastone del Mago Contraffatto"] = {
1266234,
},
["Tartaruga da Battaglia Cremisi Selvaggia"] = {
1266248,
},
["Lama da Guerra del Cielo"] = {
1266257,
},
["Squittio"] = {
1266305,
},
["Raccolta Mucchio di Fieno di Fattoria di Brezza Aguzza Grande"] = {
1266426,
},
["Raccolta Mucchio di Fieno di Fattoria di Brezza Aguzza"] = {
1266427,
},
["Raccolta Mucchio di Fieno di Fattoria di Brezza Aguzza Piccolo"] = {
1266428,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy07.m2"] = {
1266439,
},
["Raccolta Maschera di Nalorakk, Loa della Guerra"] = {
1266440,
},
["Raccolta Maschera di Halazzi, Loa della Caccia"] = {
1266441,
},
["Raccolta Maschera di Jan'alai, Loa del Fuoco"] = {
1266442,
},
["Collect [DNT] [AUTOGEN] 12PH_Leg_6HU_BLACKSMITH_FORGE03.m2 - DUPLICATE do not use"] = {
1266443,
},
["Occhio di Mezzanotte"] = {
1266505,
},
["Dono della Vistanomala"] = {
1266536,
},
["Piatto dell'Umano Affamato"] = {
1266560,
},
["Alafina Nubegenito"] = {
1266579,
},
["Raccolta Braciere di Elune"] = {
1266581,
},
["Raccolta Gabbia del Collezionista del Cartello"] = {
1266582,
},
["Raccolta Scaffali del Barista Arathi"] = {
1266583,
},
["Raccolta Replica del Libram dei Morti"] = {
1266585,
},
["Linda la Fortunata"] = {
1266590,
},
["Straziatore Sanguigno"] = {
1266700,
},
["Razza della Tempesta Vincolata dal Vuoto"] = {
1266702,
},
["Razza della Tempesta Allevata in Laboratorio"] = {
1266703,
},
["Raccolta Mucchio di Tesori dei Coboldi"] = {
1266725,
},
["Raccolta Tavoletta Runica di Maldraxxus"] = {
1266726,
},
["Raccolta Mucchio di Spazzatura Gobcanica"] = {
1266727,
},
["Raccolta Pennello Rosso di Brezza Aguzza"] = {
1266728,
},
["Raccolta Zolla d'Erba di Brezza Aguzza Secca"] = {
1266729,
},
["Assistente Botanico Foglioso"] = {
1266770,
},
["Raccolta Zerbino dell'Alleanza"] = {
1266832,
},
["Raccolta Zerbino dell'Orda"] = {
1266833,
},
["Sporofago Perturbato"] = {
1266834,
},
["Raccolta Bancarella del Mercato dei Senza Corona"] = {
1266882,
},
["Raccolta Replica in Miniatura del Portale Oscuro"] = {
1266894,
},
["Dono delle Possibilità"] = {
1266962,
1279742,
},
["Dono della Potenza"] = {
1266974,
1279746,
},
["Dono della Temperanza"] = {
1266977,
1279741,
},
["Straziatore Tenebroso"] = {
1266980,
},
["Pseudoguscio Arboreo"] = {
1266993,
},
["Pseudoguscio Cappuccino"] = {
1266997,
},
["Pseudoguscio Lavanda"] = {
1267002,
},
["Pseudoguscio Ornato"] = {
1267004,
},
["Set: Tenuta Feroce del Custode della Terra"] = {
1267011,
},
["Dono della Vitalità"] = {
1267036,
1279745,
1279748,
},
["Dono della Fermezza"] = {
1267038,
1279744,
},
["Arsenale: Chiavi del Bottino Perdute"] = {
1267040,
},
["Benedizione Cremisi"] = {
1272710,
},
["Arsenale: Chiave del Bottino Ritrovate"] = {
1267043,
},
["Impeto dello Zelota"] = {
1267047,
},
["Fidoficus"] = {
1267050,
},
["Benedizione della Sentinella"] = {
1272713,
},
["Set: Druido dell'Ombrofuoco"] = {
1267056,
},
["Faucertolino Allegro"] = {
1267090,
},
["Respiro di Jan'alai"] = {
1281693,
1288219,
1308728,
},
["Spormiliano"] = {
1267219,
},
["Raccolta Lampadario di Cristallo dei Draenei"] = {
1267636,
},
["Raccolta Tappeto Cosmico Adornato"] = {
1268653,
},
["Raccolta Tappeto di Telogrus Lussuoso"] = {
1268654,
},
["Collect [DNT] [AUTOGEN] 12VE_VoidElf_Decor_Rugs03.m2"] = {
1268655,
},
["Raccolta Pietra del Varco"] = {
1268656,
},
["Raccolta Illuminante Entropico"] = {
1268657,
},
["Raccolta Conservanti degli Haranir"] = {
1268658,
},
["Benedizione Velata"] = {
1272711,
},
["Sporbie"] = {
1268686,
},
["Domanus Inquietantus"] = {
1268687,
},
["Mordicchiello"] = {
1268690,
},
["Inquie'zoyd"] = {
1268693,
},
["Scattazecca"] = {
1268696,
},
["Ziorg'pharon"] = {
1268698,
},
["Coniglio Maledetto"] = {
1268704,
},
["Stella Perduta"] = {
1268718,
},
["Tutina da Coboldo Luce di Candela Rosa"] = {
1268750,
},
["Tutina da Coboldo Luce di Candela Blu"] = {
1268755,
},
["Tutina da Coboldo Luce di Candela Marrone"] = {
1268756,
},
["Tutina da Coboldo Luce di Candela Marrone Chiaro"] = {
1268764,
},
["Fungo Rimbalzante"] = {
1268773,
},
["Tagliaonde Fantastico dei Goblin"] = {
1268809,
},
["Set: Sartoria dello Studioso Draconico Immacolata"] = {
1268831,
},
["Set: Abiti Onirici dell'Inverno"] = {
1268835,
},
["Raccolta Tappeto di Pelliccia dei Sin'dorei Goffrato"] = {
1268842,
},
["Raccolta Scopa Stregata"] = {
1268843,
},
["Raccolta Incudine di Lunargenta Dorata"] = {
1268844,
},
["Raccolta Martello da Artigianato Eccellente"] = {
1268845,
},
["Raccolta Armilla della Luce del Focolare"] = {
1280666,
},
["Raccolta Clessidra dei Sin'dorei Lucente"] = {
1268847,
},
["Raccolta Fonte d'Acqua Lucente"] = {
1268848,
},
["Raccolta Gancio di Lunargenta Ornamentale"] = {
1268849,
},
["Raccolta Gancio di Lunargenta Dorato"] = {
1268850,
},
["Raccolta Piccone Animato dei Sin'dorei"] = {
1268851,
},
["Raccolta Martello Animato dei Sin'dorei"] = {
1268852,
},
["Raccolta Incudine dei Ren'dorei"] = {
1268853,
},
["Raccolta Armilla dei Ren'dorei Tenebrosa"] = {
1268855,
},
["Raccolta Calamaio di Vuoto Oscuro"] = {
1268856,
},
["Raccolta Cenere del Vuoto Cosmico"] = {
1268857,
},
["Raccolta Tomo Fluttuante Toccato dal Vuoto"] = {
1268858,
},
["Raccolta Scrutastelle dei Ren'dorei"] = {
1268859,
},
["Raccolta Tavolo degli Elfi del Vuoto"] = {
1268860,
},
["Raccolta Tavolo Rotondo degli Elfi del Vuoto"] = {
1268861,
},
["Raccolta Deposito di Posta dei Ren'dorei"] = {
1268862,
},
["Raccolta Arpa a Fenice Sfavillante"] = {
1268863,
},
["Raccolta Tomo Magico Thalassiano"] = {
1268864,
},
["Raccolta Lira dei Sin'dorei Ingioiellata"] = {
1268865,
},
["Raccolta Pentola Cosmica"] = {
1268866,
},
["Raccolta Calice Cosmico"] = {
1268867,
},
["Set: Paraspalle di Scagliafusa"] = {
1268883,
},
["Golem Arcano dello Scorribandiere"] = {
1268919,
},
["Difensore Arcano di Lunargenta"] = {
1268924,
},
["Guardiano Arcano Elfico"] = {
1268926,
},
["Costrutto Arcanovuoto"] = {
1268949,
},
["Set: Spallacci Foderati di Pietra di Drago"] = {
1268990,
},
["Nutrimento del Vuoto"] = {
1279511,
},
["Sacca Senza Fondo di Catene Cantavuoto"] = {
1269001,
},
["Raccolta Tavolo Semplice degli Haranir"] = {
1269008,
},
["Raccolta Fuoco da Campo di Radici Infuocate"] = {
1269009,
},
["Raccolta Cuscino da Salotto Lussuoso di Lunargenta"] = {
1269010,
},
["Raccolta Letto di Lunargenta Morbido"] = {
1269011,
},
["Raccolta Cuscino di Lunargenta Raffinato"] = {
1269012,
},
["Raccolta Scaffale Casalingo dei Sin'dorei"] = {
1269013,
},
["Raccolta Mensole Casalinghe"] = {
1269014,
},
["Raccolta Libro di Cantoeterno Dorato"] = {
1269015,
},
["Raccolta Pergamena Aperta dei Sin'dorei"] = {
1269016,
},
["Raccolta Tende di Lunargenta"] = {
1269018,
},
["Raccolta Tappeto degli Haranir Ricucito"] = {
1269019,
},
["Raccolta Pergamena a Sospensione Selvaggia"] = {
1269020,
},
["Raccolta Globo della Distorsione dei Ren'dorei"] = {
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
["Raccolta Forgia d'Energia Ribollente"] = {
1269025,
},
["Raccolta Trono degli Elfi del Vuoto"] = {
1269026,
},
["Raccolta Sgabello degli Elfi del Vuoto"] = {
1269027,
},
["Raccolta Lanterna Fluttuante degli Elfi del Vuoto"] = {
1269028,
},
["Raccolta Piedistallo del Rituale Turbinante"] = {
1269029,
},
["Raccolta Bisaccia di Pelle del Calcavuoto"] = {
1269030,
},
["Raccolta Barile Robusto dei Ren'dorei"] = {
1269031,
},
["Raccolta Replica del Murale degli Haranir"] = {
1269032,
},
["Raccolta Pietra Runica di Harandar"] = {
1269033,
},
["Raccolta Piuma di Fenice dei Sin'dorei"] = {
1269034,
},
["Raccolta Penna del Compositore Vivace"] = {
1269035,
},
["Raccolta Struttura da Artigianato dei Ren'dorei"] = {
1269036,
},
["Raccolta Proiettore del Vuoto dei Ren'dorei"] = {
1269037,
},
["Raccolta Replica della Forgia della Montagna Ruggente"] = {
1269043,
},
["Kit \"Guardaboschi Arcano\""] = {
1269046,
},
["Raccolta Stanza NomeStanza"] = {
1269117,
},
["Raccolta Stile dei Muri TemaCasa"] = {
1269124,
},
["Raccolta Materiale per Muri AspettoComponenteStanza"] = {
1269149,
},
["Spettropode"] = {
1269181,
},
["Raccolta Lampada Fluttuante dei Kyrian"] = {
1269200,
},
["Raccolta Guida Completa alle Fasciature K'areshi, Vol. 11"] = {
1269201,
},
["Raccolta Proiettore di Olocristallo K'areshi"] = {
1269202,
},
["Raccolta Incensiere K'areshi"] = {
1269203,
},
["Raccolta Bilancia del Giuramento"] = {
1269204,
},
["Raccolta Componente da Esterni"] = {
1269237,
},
["Scattafusto Brutale"] = {
1269273,
},
["Scattafusto Feroce"] = {
1269277,
},
["Scattafusto Sanguinoso"] = {
1269279,
},
["Scattafusto Selvaggio"] = {
1269280,
},
["Kit \"Salto Dissolvente\""] = {
1269320,
},
["Kit \"Rapido"] = {
1269321,
},
["Kit \"Campo di Annullamento\""] = {
1269324,
},
["Kit \"Calcavarchi\""] = {
1269326,
},
["Kit \"Sentinella Meccanica\""] = {
1269328,
},
["Kit \"Furtività\""] = {
1269331,
},
["Mandragora Scontrosa"] = {
1269346,
},
["Mandragora Paffuta"] = {
1269350,
},
["Mandragora Addormentata"] = {
1269356,
},
["Mandragora Stridente"] = {
1269358,
},
["Gortham"] = {
1269361,
},
["Interrogatorio Negromantico"] = {
1269407,
},
["Raccolta Lampada di Telogrus Piccola"] = {
1269419,
},
["Raccolta Panca di Bronzo Confortevole"] = {
1269420,
},
["Smistamento Parsimonioso"] = {
1269426,
},
["Collettore della Creazione Multipla"] = {
1269427,
},
["Identità Ingegnosa"] = {
1269429,
},
["Registro dell'Artigiano"] = {
1269450,
},
["Opere Utili del Mentore"] = {
1269451,
},
["Stella Dorata del Consorzio degli Artigiani"] = {
1269452,
},
["Lenza Fiorita Abbandonata"] = {
1269453,
},
["Lenza Fiorita Debole"] = {
1269454,
},
["Lenza Fiorita da Pesca"] = {
1269455,
},
["Lenza Luccicante Abbandonata"] = {
1269458,
},
["Lenza Luccicante Debole"] = {
1269459,
},
["Lenza Luccicante da Pesca"] = {
1269460,
},
["Lenza Maestosa da Pesca di Midnight"] = {
1269472,
1269474,
},
["Acqua Blu, Cielo Blu"] = {
1269487,
},
["Recinzione Orchesca"] = {
1269500,
},
["Palo per Recinzione Orchesca"] = {
1269501,
},
["Piccolo Stellopode"] = {
1269535,
},
["Potenziamento \"Metamorfosi Superiore\""] = {
1269541,
},
["Incantamento \"Creazione Esca"] = {
1269542,
},
["Incantamento \"Impulso Eccentromagico"] = {
1269543,
},
["Iposaetta X6000"] = {
1269556,
},
["Raccolta Lampione del Consorzio"] = {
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
["Raccolta Incudine di Harandar"] = {
1269570,
},
["Raccolta Narghilè di Tazavesh"] = {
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
["Raccolta Stendardo dell'Avanguardia Strappato"] = {
1269607,
},
["Scultura"] = {
1269612,
1269618,
1269620,
1269621,
1269622,
1306484,
1306485,
},
["Raccolta Sedia di Legno Intagliata"] = {
1269615,
},
["Roofus"] = {
1269627,
},
["Raccolta Vessillo degli Haranir"] = {
1269681,
},
["Raccolta Protezione degli Shul'ka"] = {
1269683,
},
["Raccolta Zolla Erbosa della Valle di Boscobruma"] = {
1269684,
},
["Raccolta Estensione Erbosa della Valle di Boscobruma"] = {
1269685,
},
["Raccolta Zolla Erbosa di Punta della Fondazione"] = {
1269686,
},
["Raccolta Estensione Erbosa di Punta della Fondazione"] = {
1269687,
},
["Raccolta Torchio per Vino Robusto"] = {
1269689,
},
["Raccolta Barricata da Combattente"] = {
1269690,
},
["Raccolta Braciere Mistico del Maestro Oscuro"] = {
1269691,
},
["Raccolta Corda Arrotolata Contorta"] = {
1269693,
},
["Raccolta Rete da Pesca di Brezza Aguzza"] = {
1269694,
},
["Collect [DNT] [AUTOGEN] 12PH_Leg_12BE_BloodElf_Structure_Statue02.M2 - DUPLICATE do not use"] = {
1269695,
},
["Raccolta Libreria Torreggiante Magnifica"] = {
1269696,
},
["Collect [DNT] [AUTOGEN] 12PH_Leg_12BE_BloodElf_Decor_DraperySet01_Small.M2"] = {
1269697,
},
["Raccolta Fioralbore a Sospensione"] = {
1269698,
},
["Raccolta Replica della Protezione di Wey'nan"] = {
1269699,
},
["Raccolta Letto Reclinato degli Haranir"] = {
1269700,
},
["Raccolta Lampada Floreale di Harandar"] = {
1269701,
},
["[DNT] [AUTOGEN] Collect 11WE_WildElves_Lighting_Campfire01_off.m2 - DO NOT USE - no off lights"] = {
1269702,
},
["Raccolta Replica della Radice del Mondo"] = {
1269703,
},
["Raccolta Lampione di Lumiradice"] = {
1269704,
},
["Raccolta Barile d'Energia del Consorzio"] = {
1269705,
},
["Raccolta Barile d'Energia del Consorzio Vuoto"] = {
1269706,
},
["Raccolta Collettore d'Energia del Consorzio"] = {
1269708,
},
["Raccolta Cassa d'Energia del Consorzio"] = {
1269709,
},
["Raccolta Cassa d'Energia del Consorzio Vuota"] = {
1269710,
},
["Raccolta Stendardo d'Energia del Consorzio"] = {
1269711,
},
["Raccolta Lampione dei Ren'dorei"] = {
1269712,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Cooking_Cup02.m2"] = {
1269713,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Cooking_Cup03.m2"] = {
1269714,
},
["Raccolta Leone di Peluche Adorato"] = {
1269715,
},
["Raccolta Lupo di Peluche Adorato"] = {
1269716,
},
["Luma"] = {
1269889,
},
["Asse Marcia"] = {
1269898,
},
["Raccolta Candeliere di Lumivite di Harandar"] = {
1269938,
},
["Raccolta Lampione di Lumivite di Harandar"] = {
1269943,
},
["Raccolta Lampada di Lumivite di Harandar"] = {
1269944,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_11WE_WildElves_Special_Mural05.M2"] = {
1269948,
},
["Raccolta Rastrelliera di Armi di Lunargenta"] = {
1269951,
},
["Raccolta Passatoia di Lunargenta Cremisi"] = {
1269953,
},
["Raccolta Tappeto di Cantoeterno Color Prugna"] = {
1269956,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Decor_PlanterFloating01.m2"] = {
1269959,
},
["Raccolta Tazza di Cantoeterno Dorata"] = {
1269963,
},
["Raccolta Cuscino Comodo dei Lungopasso"] = {
1269964,
},
["Pennello del Plasmamiti"] = {
1269965,
},
["Raccolta Guardaroba di Chiarolegno Dorato"] = {
1269968,
},
["Raccolta Drappeggio Azzurro Cielo Dorato"] = {
1269974,
},
["Raccolta Vaso di Fiori Fluttuante Delicato"] = {
1269989,
},
["Raccolta Specchio di Vetro Soleggiato"] = {
1270008,
},
["Set: Stoffa del Pretendente Galattico"] = {
1270075,
},
["Set: Cuoio del Pretendente Galattico"] = {
1270090,
},
["Set: Maglia del Pretendente Galattico"] = {
1270091,
},
["Set: Piastre del Pretendente Galattico"] = {
1270092,
},
["Arsenale: Armi del Pretendente Galattico"] = {
1270100,
},
["Set: Stoffa del Guerrafondaio Galattico"] = {
1270109,
},
["Set: Cuoio del Guerrafondaio Galattico"] = {
1270110,
},
["Set: Maglia del Guerrafondaio Galattico"] = {
1270111,
},
["Set: Piastre del Guerrafondaio Galattico"] = {
1270112,
},
["Arsenale: Armi del Guerrafondaio Galattico"] = {
1270113,
},
["Raccolta Tavolo di Chiarolegno Maestoso"] = {
1270129,
},
["Raccolta Tavolo di Chiarolegno Adornato"] = {
1270130,
},
["Raccolta Scaffale del Magistro"] = {
1270131,
},
["Raccolta Scaffali di Gingilli di Lunargenta"] = {
1270132,
},
["Raccolta Scaffale a Spirale Fluttuante"] = {
1270133,
},
["Raccolta Libreria Girevole dei Sin'dorei"] = {
1270134,
},
["Raccolta Archivi di Lunargenta Girevoli"] = {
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
["Raccolta Tavolo Lungo Illecito"] = {
1270139,
},
["Raccolta Grrgle Soffice Marroncino"] = {
1270140,
},
["Raccolta Cassa degli Elfi del Vuoto Robusta"] = {
1270141,
},
["Raccolta Grrgle Soffice Turchese"] = {
1270142,
},
["Raccolta Grrgle Soffice Zafferano"] = {
1270143,
},
["Raccolta Grrgle Soffice Salvia"] = {
1270144,
},
["Fontana Enigmatica"] = {
1270149,
},
["Manacella Instabile Ricondizionata"] = {
1270337,
},
["Raccolta Stagno dell'Albero del Bocciolo Primaverile"] = {
1270359,
},
["Raccolta Grrgle Soffice Lavanda"] = {
1270360,
},
["Raccolta Grrgle Soffice Rosa"] = {
1270361,
},
["Raccolta Grrgle Soffice Color Oro"] = {
1270362,
},
["Raccolta Grrgle Soffice Lime"] = {
1270363,
},
["Raccolta Grrgle Soffice Arancione"] = {
1270364,
},
["Raccolta Grrgle Soffice Azzurro"] = {
1270365,
},
["Raccolta Grrgle Soffice Blu dell'Alleanza"] = {
1270366,
},
["Raccolta Grrgle Soffice Rosso dell'Orda"] = {
1270367,
},
["Raccolta Grrgle Soffice Viola"] = {
1270368,
},
["Raccolta Grrgle Soffice Verde"] = {
1270369,
},
["Raccolta Grrgle Soffice Rosso"] = {
1270370,
},
["Raccolta Grrgle Soffice Blu"] = {
1270372,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_KnickKnack11.M2"] = {
1270373,
},
["Raccolta Calderone degli Haranir Ribollente"] = {
1270377,
},
["Raccolta Cassa del Magazzino degli Amani"] = {
1270378,
},
["Raccolta Cassa di Vimini degli Amani"] = {
1270380,
},
["Raccolta Cesto degli Amani Semplice"] = {
1270381,
},
["Collect [DNT] [AUTOGEN] 12TR_Amani_Storage_Basket02.m2"] = {
1270382,
},
["Raccolta Cesto di Corda degli Amani"] = {
1270383,
},
["Raccolta Cesto delle Offerte degli Amani Sfilacciato"] = {
1270384,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Cooking_Ladle01.m2"] = {
1270385,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Structure_Statue03.M2"] = {
1270386,
},
["Raccolta Bottiglia Tappata di Mistero Liquido"] = {
1270445,
},
["Vestito da Murloc di Scorta"] = {
1270517,
},
["Trapunta Volante Comoda Morbida"] = {
1270520,
},
["Trapunta Volante Comoda Scontrosa"] = {
1270521,
},
["Trapunta Volante Comoda di Bel'ameth"] = {
1270522,
},
["Trapunta Volante Comoda di Lunargenta"] = {
1270523,
},
["Willie"] = {
1270553,
},
["Abbraccio dei Naaru"] = {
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
["Raccolta Baule degli Elfi del Vuoto Robusto"] = {
1270629,
},
["Deviatore di Sovraccarico"] = {
1270634,
},
["Set: Abiti Proliferanti"] = {
1270653,
},
["Set: Completo di Osseomanto"] = {
1270664,
},
["Set: Completo del Muschio Antico"] = {
1270669,
},
["Set: Armatura Spinosa Rigogliosa"] = {
1270670,
},
["Arsenale: Armamenti di Radicalia"] = {
1270671,
},
["Cloroceronte Brioso"] = {
1270673,
},
["Cloroceronte Vivace"] = {
1270675,
},
["Raccolta Tegola del Carpentiere di Brezza Aguzza"] = {
1270683,
},
["Raccolta Pila di Tegole del Carpentiere di Brezza Aguzza"] = {
1270684,
},
["Raccolta Cumulo di Fieno Piccolo"] = {
1270685,
},
["Raccolta Gru da Costruzione di Brezza Aguzza"] = {
1270686,
},
["Raccolta Incudine degli Amani"] = {
1270720,
},
["Raccolta Banco da Lavoro del Mastro Forgiatore Amani"] = {
1270721,
1306490,
},
["Apertura Cassa della Corveria"] = {
1270733,
},
["Guinzaglio Sacro per Mascotte"] = {
1270734,
},
["Raccolta Forgia degli Amani"] = {
1270747,
},
["Raccolta Teschio Rituale degli Amani Incrostato di Smeraldi"] = {
1270748,
},
["Raccolta Teschio Malefico del Ridimensionamento di Griftah"] = {
1270749,
},
["Raccolta Specchio Folcloristico Purificato"] = {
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
["Raccolta Tappeto dell'Amata Mascotte"] = {
1270755,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_Sconce01.M2"] = {
1270756,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_Window_Interior01.M2"] = {
1270757,
},
["Raccolta Traliccio di Legno Robusto Piccolo"] = {
1270758,
},
["Legagemma Radioso"] = {
1270804,
},
["Pietra del Ritorno del Cercaprede"] = {
1270814,
},
["Raccolta Stanza Rotonda Diurna"] = {
1290139,
},
["Campo di Emozioni v7"] = {
1270879,
},
["Pacchetto di Emblemi dell'Alba dell'Avventuriero"] = {
1270905,
},
["Borsa Venerabile di Emblemi dell'Alba del Veterano"] = {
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
["Raccolta Cassa Fungina"] = {
1271024,
},
["Raccolta Scrigno Fruttuoso dello Scorribandiere"] = {
1271025,
},
["Raccolta Tabernacolo del Crepuscolo"] = {
1271026,
},
["Raccolta Insegna del Negozio dell'Alchimista di Midnight"] = {
1271028,
},
["Raccolta Insegna del Negozio del Fabbro di Midnight"] = {
1271029,
},
["Raccolta Insegna del Negozio del Cuoco di Midnight"] = {
1271030,
},
["Raccolta Insegna del Negozio dell'Incantatore di Midnight"] = {
1271031,
},
["Raccolta Insegna del Negozio dell'Ingegnere di Midnight"] = {
1271032,
},
["Raccolta Insegna del Negozio del Pescatore di Midnight"] = {
1271033,
},
["Raccolta Insegna del Negozio dell'Erbalista di Midnight"] = {
1271034,
},
["Raccolta Insegna del Negozio dello Scriba di Midnight"] = {
1271035,
},
["Raccolta Insegna del Negozio del Gioielliere di Midnight"] = {
1271036,
},
["Raccolta Insegna del Negozio del Conciatore di Midnight"] = {
1271037,
},
["Raccolta Spoglie di Custode del Nucleo"] = {
1271038,
},
["Raccolta Reliquiario Avvolto da Radici"] = {
1271039,
},
["Catenina Cantavuoto Eterna"] = {
1271211,
},
["Raccolta Tappeto Rotondo Cenariano"] = {
1271214,
},
["Set: Armatura da Cavaliere della Morte del Gladiatore Galattico"] = {
1271215,
},
["Set: Armatura da Cacciatore di Demoni del Gladiatore Galattico"] = {
1271216,
},
["Set: Armatura da Druido del Gladiatore Galattico"] = {
1271217,
},
["Set: Armatura da Evocatore del Gladiatore Galattico"] = {
1271218,
},
["Set: Armatura da Cacciatore del Gladiatore Galattico"] = {
1271220,
},
["Raccolta Zerbino di Pietracasa"] = {
1271224,
},
["Set: Armatura da Mago del Gladiatore Galattico"] = {
1271227,
},
["Set: Armatura da Monaco del Gladiatore Galattico"] = {
1271230,
},
["Set: Armatura da Paladino del Gladiatore Galattico"] = {
1271232,
},
["Set: Armatura da Sacerdote del Gladiatore Galattico"] = {
1271235,
},
["Set: Armatura da Ladro del Gladiatore Galattico"] = {
1271239,
},
["Set: Armatura da Sciamano del Gladiatore Galattico"] = {
1271241,
},
["Set: Armatura da Stregone del Gladiatore Galattico"] = {
1271243,
},
["Set: Armatura da Guerriero del Gladiatore Galattico"] = {
1271244,
},
["Arsenale: Armi del Gladiatore Galattico"] = {
1271245,
},
["Set: Armatura da Cavaliere della Morte d'Élite del Gladiatore Galattico"] = {
1271246,
},
["Set: Armatura da Cacciatore di Demoni d'Élite del Gladiatore Galattico"] = {
1271247,
},
["Set: Armatura da Druido d'Élite del Gladiatore Galattico"] = {
1271248,
},
["Set: Armatura da Evocatore d'Élite del Gladiatore Galattico"] = {
1271249,
},
["Set: Armatura da Cacciatore d'Élite del Gladiatore Galattico"] = {
1271250,
},
["Set: Armatura da Mago d'Élite del Gladiatore Galattico"] = {
1271251,
},
["Set: Armatura da Monaco d'Élite del Gladiatore Galattico"] = {
1271252,
},
["Set: Armatura da Paladino d'Élite del Gladiatore Galattico"] = {
1271253,
},
["Set: Armatura da Sacerdote d'Élite del Gladiatore Galattico"] = {
1271254,
},
["Set: Armatura da Ladro d'Élite del Gladiatore Galattico"] = {
1271255,
},
["Set: Armatura da Sciamano d'Élite del Gladiatore Galattico"] = {
1271256,
},
["Set: Armatura da Stregone d'Élite del Gladiatore Galattico"] = {
1271257,
},
["Set: Armatura da Guerriero d'Élite del Gladiatore Galattico"] = {
1271258,
},
["Arsenale: Armi d'Élite del Gladiatore Galattico"] = {
1271259,
},
["Raccolta Antico Scrigno dei Kaldorei"] = {
1271268,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Cooking_Food01.m2"] = {
1271269,
},
["Raccolta Insegna del Negozio del Minatore di Midnight"] = {
1271270,
},
["Raccolta Insegna del Negozio dello Scuoiatore di Midnight"] = {
1271271,
},
["Raccolta Insegna del Negozio del Sarto di Midnight"] = {
1271272,
},
["Raccolta Forziere degli Amani"] = {
1271273,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Cooking_Food02.m2"] = {
1271274,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Cooking_Food03.m2"] = {
1271275,
},
["Raccolta Tagliere di Salumi di Harandar"] = {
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
["Cimeli di Atal'aman"] = {
1271291,
},
["Raccolta Uovo di Fenice Benedetto"] = {
1271354,
},
["Segnalatore Abbondante"] = {
1271425,
},
["Raccolta Mappa dei Piani di Battaglia di Malosfregio"] = {
1271486,
},
["Raccolta Cuscino Compatto degli Haranir"] = {
1271488,
},
["Raccolta Cuscino di Cuoio degli Haranir Sontuoso"] = {
1271489,
},
["Raccolta Coperta degli Haranir Calda"] = {
1271490,
},
["Raccolta Fungo di Fenditura Iridescente Innaturale"] = {
1271491,
},
["Collect [DNT] [AUTOGEN] 12ESW_Main_Topiary_CubeYellow_B02.m2"] = {
1271492,
},
["Raccolta Vaso di Magazzino dei Sin'dorei"] = {
1271493,
},
["Raccolta Sgabello Ceppo"] = {
1271494,
},
["Collect [DNT] [AUTOGEN] 12TR_Amani_Crafting_ToolRack01.m2"] = {
1271495,
},
["Raccolta Spiedo per Cucinare del Sommozzatore"] = {
1271496,
},
["Raccolta Amaca da Foresta di Zul'aman"] = {
1271497,
},
["Raccolta Barricata Sfregiata dal Vuoto Galattica"] = {
1271498,
},
["Raccolta Scaffale a Tre Ripiani di Zul'aman"] = {
1271499,
},
["Raccolta Cornice Trofeo degli Amani"] = {
1271500,
},
["Raccolta Trofeo Animale degli Amani da Parete"] = {
1271501,
},
["Raccolta Supporto per Armamenti di Zul'aman"] = {
1271502,
},
["Raccolta Forgia Rigogliosa"] = {
1271503,
},
["Raccolta Richiamo di On'ohia"] = {
1271504,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Defense_Bow01.m2"] = {
1271505,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Defense_Quiver01.m2"] = {
1271506,
},
["Raccolta Freccia Fischiante degli Haranir"] = {
1271507,
},
["Collect [DNT] [AUTOGEN] 12ESW_main_tree_cypressRed_a02.m2"] = {
1271508,
},
["Raccolta Paletto di Guardia Dorato"] = {
1271509,
},
["Raccolta Lanterna con Fiamma Consacrata"] = {
1271510,
},
["Raccolta Tumulo di Muschio della Fioritura di Luce"] = {
1271512,
},
["Raccolta Mangiatoia per Uccelli Radicea"] = {
1271515,
},
["Raccolta Fontanella per Uccelli Radicea"] = {
1271516,
},
["Raccolta Trespolo per Uccelli Radiceo"] = {
1271517,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Ritual_Tome_Bloodknight01_Open.m2"] = {
1271518,
},
["Raccolta Totem Rituale degli Amani"] = {
1271519,
},
["Falco delle Guglie Vile"] = {
1271549,
},
["Raccolta Tetto di Cuccia di Durotar per l'Amico di Zampa"] = {
1271555,
},
["Raccolta Tetto di Cuccia di Cantoeterno per l'Amico di Zampa"] = {
1271556,
},
["Raccolta Tetto di Cuccia di Vallombra per l'Amico di Zampa"] = {
1271558,
},
["Raccolta Forziere di Ghiaccio Portatile Robusto"] = {
1271559,
},
["Raccolta Bottiglia Tappata Alta di Mistero Liquido"] = {
1271560,
},
["Raccolta Bottiglia Tappata Bassa di Mistero Liquido"] = {
1271561,
},
["Raccolta Regalo Conservato di Gilneas"] = {
1271562,
},
["Raccolta Gabbia Dorata per Uccello Azzurro"] = {
1271563,
},
["Raccolta Set da Gioco con Tabellone e Canestro"] = {
1271564,
},
["Cappello Rossomatto"] = {
1271680,
},
["Dragone di Mana Svincolato"] = {
1271698,
},
["Raccolta Tavolo da Cena degli Amani"] = {
1271716,
},
["Raccolta Braciere a Sospensione degli Amani"] = {
1271717,
},
["Raccolta Torcia del Pellegrino Amani"] = {
1271718,
},
["Raccolta Altare Rituale degli Amani"] = {
1271719,
},
["Raccolta Incensiere degli Amani"] = {
1271720,
},
["Raccolta Tamburo da Guerra Amani"] = {
1271721,
},
["Raccolta Volto di Pietra Colossale degli Amani"] = {
1271722,
},
["Raccolta Braciere di Lucevuota"] = {
1271723,
},
["Raccolta Manichino d'Allenamento del Vuoto Cosmico"] = {
1271724,
},
["Raccolta Console di Comando dei Domanaar"] = {
1271726,
},
["Raccolta Cristallo d'Evocazione del Vuoto Cosmico"] = {
1271727,
},
["Raccolta Barile Cosmico"] = {
1271728,
},
["Raccolta Cassa del Vuoto Cosmico"] = {
1271730,
},
["Raccolta Gingillo del Vuoto Cosmico"] = {
1271731,
},
["Raccolta Globo Gravitazionale del Vuoto Cosmico"] = {
1271732,
},
["Raccolta Globo del Vuoto Cosmico"] = {
1271733,
},
["Raccolta Globo del Comandante Galattico"] = {
1271734,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_KnickKnack12.M2"] = {
1271735,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_Plate01.m2"] = {
1271736,
},
["Raccolta Risciò Laccato del Kun-Lai"] = {
1271782,
},
["Raccolta Idolo Intagliato di Akil'zon, Loa della Vittoria"] = {
1271784,
},
["Raccolta Stendardo Cosmico Adornato"] = {
1271785,
},
["Raccolta Vasca da Bagno Elfica Elegante"] = {
1271786,
},
["Raccolta Vasca da Bagno Elfica Elegante Vuota"] = {
1271787,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_Sofa_Medium01.m2"] = {
1271791,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_TableLight02.M2"] = {
1271792,
},
["Raccolta Paravento Dorato dei Pandaren"] = {
1271810,
},
["Razeshi C."] = {
1271843,
},
["Spora del Ritorno del Micomante"] = {
1299014,
},
["Raccolta Folgoratic 3000"] = {
1271900,
},
["Tocco Benedetto"] = {
1271918,
},
["Raccolta Zerbino Naturalmente Elegante"] = {
1271935,
},
["Raccolta Vaso con Decorazione Semplice e Fiori"] = {
1271936,
},
["Vittoria Assoluta"] = {
1271973,
},
["Evocazione: Mercante delle Scorribande"] = {
1271978,
},
["Ombry"] = {
1271988,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_Worgen_Bench_02.M2"] = {
1272039,
},
["Raccolta Cassetta della Posta di Totem del Fulmine"] = {
1272040,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_7NE_Nightelf_Chair03.M2"] = {
1272041,
},
["Raccolta Arazzo Intessuto di Cielo degli Amani"] = {
1272042,
},
["Raccolta Arazzo di Viticcio Verde degli Amani"] = {
1272043,
},
["Raccolta Arazzo di Pelle Terrestre degli Amani"] = {
1272044,
},
["Raccolta Torcia degli Elfi del Vuoto"] = {
1272045,
},
["Raccolta Fuoco da Campo del Vuoto Cosmico"] = {
1272046,
},
["Raccolta Arazzo Blu degli Amani"] = {
1272047,
},
["Raccolta Arazzo Verde degli Amani"] = {
1272048,
},
["Raccolta Arazzo Marrone degli Amani"] = {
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
["Raccolta Cella di Contenimento Vincolata dal Vuoto"] = {
1272054,
},
["Raccolta Fauce del Vuoto Caotica"] = {
1272055,
},
["Raccolta Cassa del Magazzino dei Domanaar Aperta"] = {
1272056,
},
["Raccolta Cassa del Magazzino dei Domanaar Legata"] = {
1272057,
},
["Collect [DNT] [AUTOGEN] 12XP_Generic_BearTotem_Ice01.m2"] = {
1272058,
},
["Collect [DNT] [AUTOGEN] 12XP_Generic_ElementalFloatingRocks01.m2"] = {
1272059,
},
["Raccolta Cristallo del Tormento dell'Imperatore"] = {
1272060,
},
["Raccolta Uovo di Trigore Voltaica"] = {
1272061,
},
["Raccolta Motore Rituale dello Sciame Famelico"] = {
1272063,
},
["Raccolta Barricata degli Elfi del Vuoto Robusta"] = {
1272087,
},
["Raccolta Barile degli Elfi del Vuoto"] = {
1272088,
},
["Collect [DNT] [AUTOGEN] 12VE_VoidElf_Special_SingularityAnchor01_Base01.m2"] = {
1272089,
},
["Collect [DNT] [AUTOGEN] 12VE_VoidElf_Special_SingularityAnchor01_Bomb01.m2"] = {
1272090,
},
["Crogiolo delle Energie Erratiche"] = {
1272091,
},
["Dono della Velocità"] = {
1272148,
1279743,
1279747,
},
["Borsello di Marne di Lucevuota dello Scorribandiere"] = {
1272164,
},
["Cucciolo di Alardente"] = {
1272165,
},
["Raccolta Panca d'Ardesia degli Amani"] = {
1272177,
},
["Bandiera della Vittoria Galattica"] = {
1272178,
},
["Raccolta Rastrelliera delle Armi degli Elfi del Vuoto"] = {
1272186,
},
["Raccolta Baule degli Elfi del Vuoto Robusto Aperto"] = {
1272187,
},
["Collect [DNT] [AUTOGEN] 12VE_VoidElf_Storage_Crate04.m2"] = {
1272190,
},
["Raccolta Borsa del Viandante Cosmico"] = {
1272191,
},
["Raccolta Tenda a Guglia dei Ren'dorei"] = {
1272192,
},
["Collect [DNT] [AUTOGEN] 12VE_VoidElf_Structure_Tent02.m2"] = {
1272193,
},
["Dissangosciamento"] = {
1272270,
},
["Benedizione della Potenza"] = {
1272321,
},
["Rituale Cosmico"] = {
1272307,
},
["Benedizione dello Zelo"] = {
1272350,
},
["Raccolta Cancello delle Fogne di Dalaran"] = {
1272373,
},
["Raccolta Tappeto con Scarabei Arrotolato"] = {
1272374,
},
["Raccolta Stendardo con Anello del Pretendente"] = {
1272375,
},
["Raccolta Mensola di Valdrakken"] = {
1272377,
},
["Raccolta Grrgle Soffice Verde Acqua"] = {
1272391,
1276136,
},
["Raccolta Grrgle Soffice Marrone"] = {
1272392,
},
["Raccolta Grrgle Soffice Paglierino"] = {
1272393,
},
["Raccolta Grrgle Soffice Scarlatto"] = {
1272394,
},
["Raccolta Grrgle Soffice Rosa Gomma"] = {
1272396,
},
["Raccolta Grrgle Soffice Violetto"] = {
1272397,
},
["Raccolta Grrgle Soffice Oliva"] = {
1272398,
},
["Raccolta Grrgle Soffice Prugna"] = {
1272399,
},
["Raccolta Grrgle Soffice Mandarino"] = {
1272400,
},
["Raccolta Grrgle Soffice Zaffiro"] = {
1272401,
},
["Raccolta Grrgle Soffice Trifoglio"] = {
1272402,
},
["Raccolta Grrgle Soffice Pesca"] = {
1272403,
},
["Raccolta Finestra del Giardino Lussureggiante"] = {
1272404,
},
["Corazza di Ultradonte"] = {
1272460,
},
["Segnale del Pacchetto Interdimensionale"] = {
1272463,
},
["Campana Cosmica"] = {
1272482,
},
["Raccolta Fiala dei Sin'dorei Smaltata"] = {
1272499,
},
["Raccolta Torcia del Concilio dell'Ombra"] = {
1272500,
},
["Raccolta Equipaggiamento Universale Adattabile"] = {
1272501,
},
["Raccolta Dispositivo da Difesa della Casa"] = {
1272502,
},
["Raccolta Sacca di Algatorta"] = {
1272504,
},
["Raccolta Candeliere Solare di Dalaran"] = {
1272505,
},
["Raccolta Muro di Trenini Gioioso di Belgioioso"] = {
1272506,
},
["Raccolta Sella di Scorta Gilneana"] = {
1272507,
},
["Raccolta Stendardo del Cuore della Foresta"] = {
1272509,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_PA_innBench_01.M2"] = {
1272510,
},
["Raccolta Culla delle Fiamme di Zul'aman"] = {
1272511,
},
["Raccolta Braciere Tombale Maledetto"] = {
1272512,
},
["Raccolta Maleficio di Protezione degli Amani"] = {
1272513,
},
["Raccolta Canoa da Pesca degli Amani"] = {
1272514,
},
["Raccolta Remo degli Amani Consumato"] = {
1272515,
},
["Raccogli Futon degli Elfi del Vuoto"] = {
1272516,
},
["Raccolta Vetrinetta di Reperti Propizia"] = {
1272517,
},
["Raccolta Scrivania del Mastro Scriba Propizia"] = {
1272518,
},
["Raccolta Albero della Fortuna Propizio"] = {
1272519,
},
["Raccolta Lanterna a Carpa Dorata Propizia"] = {
1272520,
},
["Raccolta Leone Imperiale Propizio"] = {
1272521,
},
["Brannocchiale 3000"] = {
1272576,
},
["Agitatore dell'Angoscia di Astalor"] = {
1272690,
1272693,
},
["Prove del Cacciatore di Florafauna"] = {
1272785,
},
["Raccolta Mistura da Alchimista Arakkoa"] = {
1272805,
},
["Raccolta Bottiglia da Alchimista Arakkoa"] = {
1272806,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_7NE_Druid_StoneRune01.M2"] = {
1272808,
},
["Raccolta Tavolo del Sottosuolo Decorato"] = {
1272869,
},
["Raccolta Chiosco del Baratto di Loamm"] = {
1272870,
},
["Raccolta Scodella di Ceramica di Loamm"] = {
1272871,
},
["Raccolta Candele di Zaralek"] = {
1272872,
},
["Raccolta Arcata di Loamm"] = {
1272873,
},
["Raccolta Vasetto Appiccicoso dei Niffen"] = {
1272874,
},
["Raccolta Carretto per Lumache di Zaralek"] = {
1272875,
},
["Raccolta Incenso dal Forte Odore"] = {
1272876,
},
["Raccolta Tavolo del Sottosuolo Poco Decorato"] = {
1272877,
},
["Raccolta Pentola con Ruote di Loamm"] = {
1272878,
},
["Raccolta Secchio del Signore della Fornace"] = {
1272879,
},
["Bocciolo di Faglia Tellurico"] = {
1272939,
},
["Raccolta Gioco da Tavolo \"Hol'da\""] = {
1273056,
},
["Medaglione con Lince Fortunata"] = {
1273106,
},
["Set: Paramenti Cremisi del Cortigiano"] = {
1273109,
},
["Kai"] = {
1273131,
},
["Raccolta Portale di Traslocazione del Consorzio Disattivato"] = {
1273136,
},
["Raccolta Pasto Nutriente dei Niffen"] = {
1273137,
},
["Raccolta Braciere di Zul'aman"] = {
1273138,
},
["Collect [DNT] [AUTOGEN] 12DU_MaisaraHills_Ritual_EncounterAltar01.M2"] = {
1273139,
},
["Granulo del Sole Lucente"] = {
1273357,
},
["Pietra del Ritorno del Custode del Nucleo"] = {
1273401,
},
["Raccolta Statua dell'Orgoglio dei Lungopasso"] = {
1274824,
},
["Raccolta Ologiunzione dei Draenei"] = {
1275561,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_WaterWell01.M2"] = {
1275562,
},
["[DNT] Generic - Update Interaction"] = {
1275652,
},
["Arsenale: Lama del Crepuscolo"] = {
1275718,
},
["Raccolta Tendone degli Amani Rinforzato"] = {
1275754,
},
["Raccolta Grrgle Soffice Pomodoro"] = {
1275763,
},
["Raccolta Grrgle Soffice Limone"] = {
1275764,
},
["Raccolta Grrgle Soffice Zucchero Filato"] = {
1275765,
},
["Raccolta Grrgle Soffice Menta"] = {
1275766,
},
["Raccolta Grrgle Soffice Magenta"] = {
1275767,
},
["Raccolta Grrgle Soffice Tramonto"] = {
1275768,
},
["Raccolta Grrgle Soffice Malva"] = {
1275769,
},
["Raccolta Grrgle Soffice Perla"] = {
1275771,
},
["Raccolta Grrgle Soffice Carbone"] = {
1275773,
},
["Raccolta Grrgle Soffice Onice"] = {
1275774,
},
["Raccolta Grrgle Soffice Brillante"] = {
1275775,
},
["Raccolta Grrgle Soffice Ginepro"] = {
1275776,
},
["Set: Paramenti Viridiani del Cortigiano"] = {
1275879,
},
["Set: Paramenti Azzurri del Cortigiano"] = {
1275881,
},
["Set: Paramenti Ombrali del Cortigiano"] = {
1275882,
},
["Set: Paramenti Lucenti del Cortigiano"] = {
1275883,
},
["Set: Indumenti Cremisi dell'Augure"] = {
1275884,
},
["Set: Indumenti Viridiani dell'Augure"] = {
1275892,
},
["Set: Indumenti Azzurri dell'Augure"] = {
1275893,
},
["Set: Indumenti Ombrali dell'Augure"] = {
1275894,
},
["Set: Indumenti Lucenti dell'Augure"] = {
1275896,
},
["Incudine di Lunargenta Dorata"] = {
1276108,
},
["Gancio di Lunargenta Ornamentale"] = {
1276109,
},
["Gancio di Lunargenta Dorato"] = {
1276110,
},
["Incudine dei Ren'dorei"] = {
1276111,
},
["Martello da Artigianato Eccellente"] = {
1276112,
},
["Raccolta Suolo Argilloso"] = {
1276120,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Decor_DraperySet05.m2"] = {
1276124,
},
["Raccolta Grrgle Soffice Basilico"] = {
1276128,
},
["Raccolta Grrgle Soffice del Vuoto"] = {
1276129,
},
["Raccolta Grrgle Soffice di Vile"] = {
1276130,
},
["Raccolta Grrgle Soffice Spettrale"] = {
1276131,
},
["Raccolta Grrgle Soffice Smeraldo"] = {
1276132,
},
["Raccolta Grrgle Soffice Metallico"] = {
1276133,
},
["Raccolta Grrgle Soffice Verdeggiante"] = {
1276134,
},
["Raccolta Grrgle Soffice Cobalto"] = {
1276135,
},
["Raccolta Grrgle Soffice Ocra"] = {
1276137,
},
["Raccolta Pietra Miliare del Bocciolo Primaverile"] = {
1276140,
},
["Raccolta Paravento del Bocciolo Primaverile"] = {
1276141,
},
["Raccolta Coppia di Pietre Miliari del Bocciolo Primaverile"] = {
1276142,
},
["Raccolta Trio di Pietre Miliari del Bocciolo Primaverile"] = {
1276143,
},
["Raccolta Collezione di Pietre Miliari del Bocciolo Primaverile"] = {
1276144,
},
["Combinazione dei Pezzi"] = {
1276160,
},
["Principessa della Carneficina"] = {
1276430,
},
["Raccolta Statua della Gloria dei Lungopasso"] = {
1276489,
},
["Raccolta Tavolo del Magazzino Elegante"] = {
1276634,
},
["Raccolta Lavabo Elfico Elegante"] = {
1276636,
},
["Anu'shalla, Guida dell'Ombra"] = {
1276650,
},
["Fibra dell'Agonia Vivente"] = {
1276678,
},
["Raccolta Effige del Magistro del Cercaprede"] = {
1276749,
},
["Raccolta Effige del Meccanista del Cercaprede"] = {
1276751,
},
["Raccolta Effige dell'Etereo del Cercaprede"] = {
1276753,
},
["Raccolta Effige del Distruttore del Cercaprede"] = {
1276754,
},
["Raccolta Effige dell'Amani del Cercaprede"] = {
1276755,
},
["Raccolta Effige del Radiceo del Cercaprede"] = {
1276756,
},
["Raccolta Effige del Vendicatore del Cercaprede"] = {
1276757,
},
["Raccolta Effige del Console del Cercaprede"] = {
1276758,
},
["Raccolta Effige dell'Esecutore del Cercaprede"] = {
1276760,
},
["Raccolta Effige del Cavaliere Errante del Cercaprede"] = {
1276761,
},
["Raccolta Effige del Miserabile del Cercaprede"] = {
1276763,
},
["Raccolta Effige del Cantaspine del Cercaprede"] = {
1276765,
},
["Raccolta Effige del Crepuscolo del Cercaprede"] = {
1276766,
},
["Raccolta Busto del Magistro del Cercaprede"] = {
1276768,
},
["Raccolta Busto del Meccanista del Cercaprede"] = {
1276769,
},
["Raccolta Busto dell'Etereo del Cercaprede"] = {
1276772,
},
["Raccolta Busto del Distruttore del Cercaprede"] = {
1276773,
},
["Raccolta Busto dell'Amani del Cercaprede"] = {
1276774,
},
["Raccolta Busto del Radiceo del Cercaprede"] = {
1276775,
},
["Raccolta Busto del Vendicatore del Cercaprede"] = {
1276776,
},
["Raccolta Busto del Console del Cercaprede"] = {
1276777,
},
["Raccolta Busto dell'Esecutore del Cercaprede"] = {
1276778,
},
["Raccolta Busto del Cavaliere Errante del Cercaprede"] = {
1276779,
},
["Raccolta Busto del Miserabile del Cercaprede"] = {
1276780,
},
["Raccolta Busto del Cantaspine del Cercaprede"] = {
1276783,
},
["Raccolta Busto del Crepuscolo del Cercaprede"] = {
1276785,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Crafting_Tongs01.m2"] = {
1276786,
},
["Rete da Secche"] = {
1277090,
},
["Rete a Triplo Filo"] = {
1277091,
},
["Raccolta Letto a Baldacchino degli Haranir"] = {
1277171,
},
["Raccolta Recinzione di Viticci dei Fungariani"] = {
1277172,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Navigation_Fence02.m2"] = {
1277173,
},
["Raccolta Plinto del Cercaprede"] = {
1277174,
},
["Raccolta Plinto Adornato del Cercaprede"] = {
1277175,
},
["Raccolta Effige del Ren'dorei del Cercaprede"] = {
1277176,
},
["Raccolta Effige del Lungopasso del Cercaprede"] = {
1277177,
},
["Raccolta Busto del Ren'dorei del Cercaprede"] = {
1277178,
},
["Raccolta Busto del Lungopasso del Cercaprede"] = {
1277179,
},
["Collezione di Scacchi di Sanctuarium"] = {
1277191,
},
["Riposizionatron di Meccagon Instabile"] = {
1277282,
},
["Unione Pagine di Sonetti"] = {
1277307,
},
["Raccolta Lampadario a Ciotola di Brezza Aguzza Montato in Alto"] = {
1277392,
},
["Raccolta Lampadario a Ciotola di Brezza Aguzza"] = {
1277393,
},
["Raccolta Lampadario a Ciotola di Brezza Aguzza a Sospensione Bassa"] = {
1277394,
},
["Ripristino Pagine"] = {
1277423,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Furniture_Table01.m2"] = {
1277437,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Furniture_Table03.m2"] = {
1277439,
},
["Raccolta Trofeo del Dominio sulla Marcia su Quel'Danas Aureo"] = {
1277440,
},
["Raccolta Trofeo del Dominio sulla Frattura del Sogno Aureo"] = {
1277441,
},
["Raccolta Trofeo del Dominio sul Pinnacolo del Vuoto Aureo"] = {
1277442,
},
["Raccolta Poltrona Imbottita Elegante"] = {
1277650,
},
["[DNT] Looted Boar - Transform CDI"] = {
1277668,
},
["Raccolta Set da Tè del Bocciolo Primaverile"] = {
1277669,
},
["Raccolta Tavolo del Bocciolo Primaverile"] = {
1277670,
},
["Raccolta Tavolo Fungino del Giardino Lussureggiante"] = {
1277671,
},
["Raccolta Sedia di Legno Propizia"] = {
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
["Risucchiatore del Fauto"] = {
1277679,
},
["Decisamente Non una Roccia"] = {
1277697,
},
["Lattina da Calciare"] = {
1277701,
},
["Roccia Ambigua"] = {
1277702,
},
["Il Tesoro di un Altro"] = {
1277705,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Lighting_LampPost01.m2"] = {
1277750,
},
["[DNT] [AUTOGEN] Collect - Anim doesn't play - Self-Pouring 590 Quel'Lithien Red"] = {
1277751,
},
["Raccolta Gazebo di Lunargenta Dorato"] = {
1277766,
},
["Raccolta Siepe del Giardino Lussureggiante"] = {
1277810,
},
["Raccolta Vaso di Fiori Fungino del Giardino Lussureggiante"] = {
1277811,
},
["Raccolta Picnic Fungino del Giardino Lussureggiante"] = {
1277812,
},
["Raccolta Lanterna del Bocciolo Primaverile"] = {
1277813,
},
["Raccolta Giardino della Tranquillità del Bocciolo Primaverile"] = {
1277814,
},
["Raccolta Stagno del Bocciolo Primaverile"] = {
1277815,
},
["Raccolta Tettoia della Spiranima"] = {
1277817,
},
["Raccolta Tettoia in Pelle di Serpente Piatta"] = {
1277818,
1306508,
},
["Set: Armatura Raffinata del Cercaprede"] = {
1277891,
},
["Set: Armatura Lucente del Cercaprede"] = {
1277892,
},
["Set: Armatura Grezza del Cercaprede"] = {
1277893,
},
["Set: Armatura Lucidata del Cercaprede"] = {
1277894,
},
["Raccolta Lanterna da Locanda a Sospensione Corta"] = {
1277985,
},
["Raccolta Mucchio di Piante Grande delle Secche di Salzanna"] = {
1277986,
},
["Raccolta Mucchio di Piante Grande con Cactus di Brezza Aguzza"] = {
1277987,
},
["Raccolta Mucchio di Piante Grande con Boccioli di Brezza Aguzza"] = {
1277988,
},
["Raccolta Mucchio di Piante Grande di Abbondanza dei Totem Runico"] = {
1277989,
},
["Raccolta Mucchio di Piante Grande degli Altopiani Spinacava"] = {
1277990,
},
["Raccolta Mucchio di Piante Grande delle Sponde Esterne"] = {
1277991,
},
["Raccolta Mucchio di Piante Grande di Punta della Fondazione"] = {
1277994,
},
["Raccolta Mucchio di Piante Grande della Valle di Boscobruma"] = {
1277995,
},
["Raccolta Mucchio di Piante Grande delle Querce Dorate"] = {
1277996,
},
["Raccolta Mucchio di Piante Grande della Cresta di Pietravelata"] = {
1277997,
},
["Raccolta Angolo del Sentiero di Ciottoli di Granito"] = {
1277998,
},
["Raccolta Arco del Sentiero di Ciottoli di Granito"] = {
1277999,
},
["Raccolta Lanterna da Locanda a Sospensione"] = {
1278013,
},
["Raccolta Lanterna da Locanda a Sospensione Lunga"] = {
1278014,
},
["Raccolta Altare degli Shul'ka"] = {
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
["Metodo di Viaggio Abbondante di Dundun"] = {
1278093,
},
["Lancio Merende Spettrali"] = {
1278220,
},
["Raccolta Sentiero Lungo di Ciottoli di Granito"] = {
1278237,
},
["Raccolta Sentiero di Ciottoli di Granito"] = {
1278238,
},
["Raccolta Trofeo del Dominio sulla Marcia su Quel'Danas Lucente"] = {
1278755,
},
["Raccolta Trofeo del Dominio sulla Frattura del Sogno Lucente"] = {
1278756,
},
["Raccolta Trofeo del Dominio sul Pinnacolo del Vuoto Lucente"] = {
1278757,
},
["Set: Paramenti del Sommozzatore"] = {
1278883,
},
["Set: Divisa Abbondante"] = {
1278884,
},
["[PH] Hara'ti Set - Yellow"] = {
1278887,
},
["[PH] Hara'ti Set - Blue"] = {
1278888,
},
["Ostentazione di Lunargenta Abbondante"] = {
1278895,
},
["Banchetto Fiorente Abbondante"] = {
1278909,
},
["Assortimento dei Quel'dorei Abbondante"] = {
1278915,
},
["Celebrazione di Harandar Abbondante"] = {
1278929,
},
["[DNT] [AUTOGEN] Collect DR_DRAENEI_HOLORUNES02.M2 - Do not use - duplicate"] = {
1278996,
},
["Raccolta Occhio di Acherus"] = {
1278997,
},
["Raccolta Rastrelliera di Candele Votive"] = {
1278998,
},
["Raccolta Manichino d'Allenamento degli Amani"] = {
1278999,
},
["Tuta da Alchimista Thalassiano"] = {
1279123,
},
["Cappello da Cuoco Thalassiano"] = {
1279124,
},
["Cuffia dell'Incantatore Thalassiano"] = {
1279125,
},
["Copricapo dell'Erbalista Thalassiano"] = {
1279128,
},
["Fili del Sarto Thalassiano"] = {
1279129,
},
["[DNT] Hookshot"] = {
1279217,
},
["Raccolta Stufa Elfica Adornata"] = {
1279319,
},
["Sentinella Forgiata nella Pietra"] = {
1279352,
},
["Raccolta Lampadario di Fiammablu degli Amani"] = {
1279374,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Ritual_Tome02_Open.m2"] = {
1279375,
},
["Raccolta Tavolo Cosmico Adornato"] = {
1279376,
},
["Raccolta Griglia per Fuoco da Campo di Brezza Aguzza"] = {
1279377,
},
["Raccolta Balla di Fieno di Punta della Fondazione"] = {
1279378,
},
["Raccolta Lanterna con Luce di Candela di Ferro"] = {
1279396,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_7NB_Nightborn_Fountain03.M2"] = {
1279660,
},
["Raccolta Pozzo d'Acqua Elfico Elegante"] = {
1279661,
},
["Raccolta Stalla del Giardino Lussureggiante"] = {
1279662,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_Candelabra01.m2"] = {
1279663,
},
["Raccolta Candela Folcloristica Purificata"] = {
1279664,
},
["[DNT] [AUTOGEN] Collect 12PH_Opulent_Chair_Dining_Small01.M2"] = {
1279665,
},
["Raccolta Totem Territoriale degli Amani"] = {
1279670,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Crafting_Anvil01.m2"] = {
1279671,
},
["Raccolta Futon degli Elfi del Vuoto Aperto"] = {
1279672,
},
["Collect [DNT] [AUTOGEN] 12AL_ArmyofLight_Defense_WeaponRack01.m2"] = {
1279673,
},
["Raccolta Recinzione Dorata dell'Esploratore Illuminante"] = {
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
["Intruglio Disintossicante"] = {
1279975,
},
["Colla della Chiave dello Scrigno"] = {
1280020,
},
["Pergamena dei Troll della Capriola Arcobaleno"] = {
1280169,
},
["Raccolta Specchio Elfico Purificato"] = {
1280260,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Bed_Small01.M2"] = {
1280261,
},
["Raccolta Stendardo della Quinta Alba"] = {
1280311,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_7NB_Nightborn_Bookshelf01_filled.M2"] = {
1280312,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_Chandelier02.m2"] = {
1280313,
},
["Raccolta Monolito Rituale di Ula'tek"] = {
1280314,
},
["Raccolta Focus dello Studioso di Veleno"] = {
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
["Proiettore Gnomesco"] = {
1280448,
},
["Apprendi Ritrovamento Legname"] = {
1280456,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_7NB_Nightborn_Fountain02.M2"] = {
1280493,
},
["Raccolta Candela dei Kaldorei Purificata"] = {
1280494,
},
["Possesso Scoots"] = {
1280563,
},
["Tazza della Locanda"] = {
1280595,
},
["Boccale Semplice"] = {
1280627,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_7SR_SteppingStone_B01.M2 - duplicate do not use"] = {
1280650,
},
["Lacca Galattica del Conquistatore"] = {
1280759,
},
["Smalto Galattico del Conquistatore"] = {
1280764,
},
["Raccolta Ciuffi di Fieno Sciolti"] = {
1280848,
},
["Calice Sofisticato"] = {
1280849,
},
["Boccale Pesante"] = {
1280850,
},
["Vassoio di Bambù"] = {
1280851,
},
["Formaggio Decorativo"] = {
1280855,
},
["Tomo dello Storico"] = {
1280865,
},
["Raccolta Trofeo del Dominio sulla Frattura del Sogno Argenteo"] = {
1280916,
},
["Raccolta Trofeo del Dominio sulla Marcia su Quel'Danas Argenteo"] = {
1280917,
},
["Dono del Vigore"] = {
1280923,
1280924,
1280925,
},
["Manuale d'Addestramento dei Cavalieri del Sangue"] = {
1280929,
},
["Libram dello Scudiero della Mano d'Argento"] = {
1280930,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12BE_BloodElf_Navigation_SecretDoor03.M2"] = {
1280942,
},
["Tazza Imperiale"] = {
1280950,
},
["Boccale Resistente"] = {
1281013,
},
["Cucciolo di Alasole"] = {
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
["Boccale da Bevuta"] = {
1281320,
},
["Raccolta Ciuffi di Fieno Sparpagliati"] = {
1281321,
},
["Raccolta Ciuffi di Fieno Mossi dal Vento"] = {
1281322,
},
["Raccolta Ciuffi di Fieno Calpestati"] = {
1281323,
},
["Raccolta Lanterna di Punta della Fondazione a Muro"] = {
1281324,
},
["Raccolta Lanterna da Locanda a Muro"] = {
1281325,
},
["Recipiente Arrugginito"] = {
1281328,
},
["Ornamento Illusorio Evocato - Luce Fiorente"] = {
1281332,
},
["Ornamento Illusorio Evocato - Abbraccio della Natura"] = {
1281333,
},
["Ornamento Illusorio Evocato - Toccato dal Vuoto"] = {
1281334,
},
["Codice Infinito della Luce Fiorente"] = {
1281342,
},
["Codice Infinito della Grazia della Natura"] = {
1281348,
},
["Codice Infinito del Toccato dal Vuoto"] = {
1281349,
},
["Raccolta Codice Infinito della Luce Fiorente"] = {
1281355,
},
["Raccolta Codice Infinito della Grazia della Natura"] = {
1281356,
},
["Raccolta Codice Infinito del Toccato dal Vuoto"] = {
1281357,
},
["Raccolta Trofeo del Dominio sul Pinnacolo del Vuoto Argenteo"] = {
1281392,
},
["Bicchiere da Degustazione"] = {
1281452,
},
["Vincoli di Lucevuota"] = {
1281581,
},
["Tagliere di Formaggi"] = {
1281667,
},
["Segnalatore Acceso"] = {
1281673,
1281674,
},
["Brace di Jan'alai"] = {
1281691,
},
["Ciambella Bruciata"] = {
1281702,
},
["Panca Animata"] = {
1282018,
},
["Collare di Lampeggino"] = {
1282029,
},
["12.1 Delves - Mixed01 - V04 - Ingredients: Large"] = {
1282081,
},
["Destriero Gilneano di Ferro"] = {
1282268,
},
["Ronzino del Viaggiatore di Mulino d'Ambra"] = {
1282274,
},
["Ronzino del Ribelle di Rovonero"] = {
1282275,
},
["Ronzino del Lealista di Gilneas"] = {
1282276,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Opulent_Sofa_Medium01.M2"] = {
1282418,
},
["Set: Abbigliamento del Lealista di Gilneas"] = {
1282420,
},
["Set: Abbigliamento del Lealista di Pietrardente"] = {
1282421,
},
["Set: Abbigliamento del Ribelle di Rovonero"] = {
1282424,
},
["Set: Completo del Viaggiatore di Mulino d'Ambra"] = {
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
["Raccolta Lampada Stile Tiffin dei Sin'dorei"] = {
1282449,
},
["Arboorea Dorsofiorito"] = {
1282450,
},
["Arbuino Dorsoambrato"] = {
1282453,
},
["Spaccateste di Nucleterno"] = {
1282455,
},
["B.A.N.G. x3"] = {
1282456,
},
["Archibugio del Concorrente Thalassiano"] = {
1282457,
},
["Ape Spezzatrice"] = {
1282471,
},
["Pietra da Zavorra"] = {
1282581,
},
["12.1 Delves - Mixed01 - V04 - Ingredients: Small"] = {
1282661,
},
["[DNT] Sanctum's Decree"] = {
1282741,
},
["Raccolta Tappeto del Giardino Lussureggiante"] = {
1282788,
},
["Pergamena del Riflesso"] = {
1282789,
},
["Akiki"] = {
1282832,
},
["Protezione della Polvere di Aln Sfuggente"] = {
1282888,
},
["Zampalesta Corrotto dal Vuoto"] = {
1282936,
},
["Lancio Ghiandola di Ventrilampo"] = {
1282990,
},
["Set: Armatura del Campione del Sole Blu"] = {
1283002,
},
["Dardo Malefico"] = {
1283079,
},
["Zan"] = {
1283105,
},
["Scheggia di Luce Frammentata"] = {
1283377,
},
["Reliquia della Cripta Enigmatica"] = {
1283380,
},
["Set: Abiti da Battaglia Dipinti del Calcavespro"] = {
1283382,
},
["Scarpe da Corsa Arcobaleno"] = {
1283386,
},
["Rivestimento del Pango"] = {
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
["Raccolta Poltrona delle Sorgenti dei Macigni"] = {
1283501,
},
["Balsamo del Raptolinfa"] = {
1283502,
},
["Collect [DNT] [AUTOGEN] 12PH_Shop_Spring_CherryBlossom_HangingLight01.m2"] = {
1283504,
},
["Set: Abiti da Battaglia Dipinti del Portasole"] = {
1283515,
},
["Set: Abiti da Battaglia Dipinti del Braccaurora"] = {
1283673,
},
["Pergamena della Ricerca"] = {
1283790,
},
["Cercacupo Alazoth"] = {
1283837,
},
["Cercafondo Alazoth"] = {
1283838,
},
["[PH] Giant Eagle Sunwalker Mount Blue"] = {
1283906,
},
["Grifalco del Sole Dipinto dal Vespro"] = {
1283908,
},
["Grifalco del Sole Dipinto dalle Fiamme"] = {
1283910,
},
["[PH] Giant Eagle Sunwalker Mount White"] = {
1283911,
},
["Set: Totem del Campione del Sole Blu"] = {
1283969,
},
["Set: Totem del Campione del Sole Scuro"] = {
1283980,
},
["Set: Totem del Campione del Sole Dorato"] = {
1283985,
},
["Set: Totem del Campione del Sole Bianco"] = {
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
["Raccolta Lanterna Elfica Purificata"] = {
1284117,
},
["Intriso di Vuoto"] = {
1284260,
},
["[DNT] Grant Field Accolade - Currency"] = {
1284514,
},
["Arsenale: Armi dello Spezzadrachi"] = {
1284566,
},
["Arsenale: Armi del Bocciolo Infernale"] = {
1284569,
},
["[DNT] Preyseeker's Prize"] = {
1284573,
},
["Cataclisma Cinereo Dorato"] = {
1284640,
},
["Lupo Cavalcabile Distorto dallo Sha"] = {
1284679,
},
["Micelio del Signore delle Spore"] = {
1284696,
},
["Zampacenere"] = {
1284800,
},
["Solcaspore Luminoso"] = {
1284973,
},
["Combinazione Spuntino di Spore Delizioso"] = {
1284976,
},
["Lumaca di Mare Spinosa"] = {
1284999,
},
["Raccolta Guglia Rituale Divorante"] = {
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
["Raccolta Rastrelliera \"Non Sono Ammesse Armi\" del Barista Bob"] = {
1285118,
},
["Anello Fiorito dell'Invocatore delle Spore"] = {
1285138,
},
["Cuore di Spore di Fangorrido"] = {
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
["Velo del Domanaar"] = {
1294419,
},
["Raccolta Germoglio di Palma di Zuldazar"] = {
1285511,
},
["Raccolta Palma di Zuldazar Matura"] = {
1285512,
},
["Raccolta Palma di Zuldazar in Crescita"] = {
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
["Raccolta Cestino da Picnic Propizio"] = {
1285734,
},
["Raccolta Portavivande Propizio"] = {
1285735,
},
["Fotocamera Pin-o-Matic"] = {
1285766,
},
["Raccolta Pentola Coperta dei Sin'dorei"] = {
1285829,
},
["Raccolta Pentola Aperta dei Sin'dorei"] = {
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
["Raccolta Coperchio di Pentola dei Sin'dorei"] = {
1285875,
},
["Raccolta Spuntone dell'Evocaserpenti"] = {
1285876,
},
["Gufo Distorto dallo Sha"] = {
1285897,
},
["Scatola Dorata del Bottino a Sorpresa di Landro"] = {
1286271,
},
["Raccolta Borsa di Zannabolla Ricucita"] = {
1286526,
},
["Raccolta Borsello di Pelle a Scaglie Zannuto"] = {
1286527,
},
["Set: Divisa degli Scagliascura di Azshara"] = {
1286531,
},
["Set: Divisa degli Scagliafonda di Azshara"] = {
1286532,
},
["Pacchetto di Emblemi della Nebbia dell'Avventuriero"] = {
1286592,
},
["Borsa di Emblemi della Nebbia del Campione"] = {
1286602,
},
["Pacchetto di Emblemi della Nebbia dell'Eroe"] = {
1286604,
},
["Borsello di Emblemi della Nebbia del Veterano"] = {
1286605,
},
["Aquila Malvincolata Corrotta dal Vuoto"] = {
1286606,
},
["Aquilotto Sfregiato dal Vuoto"] = {
1286610,
},
["Borsa Trionfale di Emblemi della Nebbia del Campione"] = {
1286611,
},
["Pacchetto Celebrativo di Emblemi della Nebbia dell'Eroe"] = {
1286612,
},
["Aggregato Glorioso di Emblemi della Nebbia del Mito"] = {
1286613,
},
["Borsa Venerabile di Emblemi della Nebbia del Veterano"] = {
1286614,
},
["Orsacchiotto"] = {
1286634,
},
["Creatura del Mana Sovraccaricata"] = {
1287339,
},
["Drago Carnivoro Toccato dal Vuoto"] = {
1287357,
},
["Lince Corrotta dal Vuoto"] = {
1287359,
},
["Drago Carnivoro Bagnato dal Vuoto"] = {
1287374,
},
["Pulcino Toccato dal Vuoto"] = {
1287376,
},
["Cucciolo di Lince Toccato dal Vuoto"] = {
1287380,
},
["Gancio Leggero"] = {
1287466,
},
["Piccolo Kruul"] = {
1287493,
},
["Furiostrasza"] = {
1287534,
},
["Parassita Avvelenato"] = {
1287537,
},
["Set: Completo Adornato del Sire"] = {
1287542,
},
["Bastone da Palude Nodoso"] = {
1287583,
},
["Serpentello Caustico"] = {
1287592,
},
["Strisciante Scontroso"] = {
1287593,
},
["Kapara Peldinotte"] = {
1287594,
},
["Mordiserpe Liscio"] = {
1287598,
},
["Gracidarana Stabile"] = {
1287599,
},
["Apparizione Maledetta"] = {
1287600,
},
["Draghetto Carnivoro Autunnale"] = {
1287603,
},
["Pulcino di Dragofalco Soccorso"] = {
1287849,
},
["Avannotto Spezzamente Infuso dal Vuoto"] = {
1287856,
},
["Esilio del Crepuscolo"] = {
1287974,
},
["Decriptazione Spirito"] = {
1288068,
},
["Imbottitura in Pelle di Serpente"] = {
1288335,
1296550,
},
["Capibara Dimenante"] = {
1288378,
},
["Cappi"] = {
1288380,
},
["Cucciolo di Lince Curioso"] = {
1288381,
},
["Set: Petalotrama Soleggiata"] = {
1288433,
},
["Set: Petalotrama Scarlatta"] = {
1288438,
},
["Set: Petalotrama Rosa"] = {
1288441,
},
["Set: Petalotrama Azzurra"] = {
1288444,
},
["Analisi in Corso"] = {
1288474,
},
["Manufatto Rubato"] = {
1288723,
},
["Raccolta Obelisco Oscuro"] = {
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
["Raccolta Altalena da Giardino dei Sin'dorei"] = {
1288729,
},
["Raccolta Collana di Giadavenefica"] = {
1288742,
},
["Raccolta Talismano di Ula'tek Piumato"] = {
1288743,
},
["Raccolta Reliquiario Serpentino Aperto"] = {
1288745,
},
["Esca per Pinnette"] = {
1288763,
},
["Esca per Plecopinna"] = {
1288766,
},
["Carne di Metagerride"] = {
1288768,
},
["Monocolo Pressurizzato"] = {
1288771,
},
["Bracelyn"] = {
1288774,
},
["Raccolta Obelisco del Crepuscolo"] = {
1288843,
},
["Combina Scheggia del Vuoto Galattico"] = {
1288884,
},
["Matrice del Vuoto Galattico"] = {
1288889,
},
["Raccolta Covata di Ula'tek"] = {
1288966,
},
["Assemblamento Chiave"] = {
1289036,
},
["[DNT] Major Attack Completed Aura"] = {
1289083,
},
["Set: Araldo della Legge Virtuoso"] = {
1289099,
},
["Set: Fuorilegge di Mirasangue"] = {
1289100,
},
["Set: Fuorilegge della Guardia del Vespro"] = {
1289101,
},
["Set: Araldo della Legge delle Maleterre"] = {
1289104,
},
["Set: Fuorilegge di Mezzanotte"] = {
1289108,
},
["Raccolta Uovo di Ula'tek"] = {
1289113,
},
["Raccolta Covata di Ula'tek Distrutta"] = {
1289118,
},
["Dono di Ula'tek"] = {
1291581,
},
["Aggiunta Modificatore Chiave del Potere: Guida di Lindormi"] = {
1289155,
},
["Ricompensa del Guardiano della Luce"] = {
1289221,
},
["Residuo di Hakkar"] = {
1289281,
},
["Reliquia di Dambala"] = {
1289283,
},
["Effige di Hethiss"] = {
1289284,
},
["Idolo di Sseratus"] = {
1289285,
},
["Icona di Mot'amra"] = {
1289287,
},
["Stridente Spettrale del Sire"] = {
1289296,
},
["Titolo: Volontario"] = {
1289351,
},
["Titolo: Cittadino Premuroso"] = {
1289357,
},
["Raccolta Elemento Fisso per Alloggi: Base della Casa sull'Albero del Giardino Lussureggiante"] = {
1289358,
},
["Raccolta Elemento Fisso per Alloggi: Porta della Casa sull'Albero del Giardino Lussureggiante"] = {
1291538,
},
["Raccolta Elemento Fisso per Alloggi: Tetto della Casa sull'Albero del Giardino Lussureggiante"] = {
1291539,
},
["Titolo: Il Pilastro del Regno"] = {
1289362,
},
["Titolo: Il Filantropo"] = {
1289363,
},
["Titolo: L'Imperituro"] = {
1289364,
},
["Titolo: Dominatore del Mondo"] = {
1289365,
},
["Titolo: Top Ten della Gioventù di Azeroth"] = {
1289367,
},
["Titolo: Modello di un'Era"] = {
1289370,
},
["Titolo: Fratellone"] = {
1289371,
},
["Fama del Sito Rituale"] = {
1289514,
1292799,
1292800,
},
["Riconoscimenti sul Campo"] = {
1289516,
1298536,
1298537,
},
["Spoglie Rituali"] = {
1289518,
1289829,
1289830,
1289831,
1289832,
1289833,
},
["Raccolta Tentacolo Velenoso"] = {
1289634,
},
["Raccolta Barricata di Sfregiovile Melmosa"] = {
1289635,
},
["Giardino"] = {
1289667,
},
["Pozione di Cura di Lunargenta Concentrata"] = {
1289744,
1295247,
},
["Lustro Liquido"] = {
1289745,
1295132,
},
["Panacea Invitante"] = {
1289746,
1295015,
},
["Impostazione Mappa Chiave del Potere: Altare delle Zanne"] = {
1289791,
},
["Impostazione Mappa Chiave del Potere: Traversa degli Intrighi"] = {
1289792,
},
["Impostazione Mappa Chiave del Potere: Arena Sfregiavuoto"] = {
1289793,
},
["Impostazione Mappa Chiave del Potere: Tana di Nalorakk"] = {
1289794,
},
["Impostazione Mappa Chiave del Potere: Valle Accecante"] = {
1289795,
},
["Raccolta Tomo dei Re"] = {
1289826,
},
["Lamento di Velen"] = {
1290000,
},
["Raccolta Vaso dei Tauren Purificato"] = {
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
["Raccolta Torcia di Ferro del Sorvegliante"] = {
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
["Raccolta Vaso dei Terrigeni Purificato"] = {
1290297,
},
["Raccolta Casa sull'Albero del Giardino Lussureggiante"] = {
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
["Runa Vantus - Maree"] = {
1290561,
1303164,
1303166,
},
["Materassino per Sonnellino"] = {
1290644,
},
["Set: Completo dei Draghi di Zaffiro di Varian"] = {
1290952,
},
["Stendardo Illustre del Campione Ombrale"] = {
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
["Raccolta Bacinella Verde Propizia"] = {
1291006,
},
["Raccolta Leone di Pietra Propizio"] = {
1291007,
},
["Raccolta Orchestrion della Redenzione Riecheggiante"] = {
1291008,
},
["Raccolta Trono delle Anime Soggiogate"] = {
1291009,
},
["Raccolta Vasetto di Lucciole Marino"] = {
1291010,
},
["Raccolta Tappeto di Lana Quadrato"] = {
1291011,
},
["Raccolta Pietra Rituale di Ula'tek"] = {
1291012,
},
["Raccolta Pira Velenosa"] = {
1291013,
},
["Raccolta Corde Vincolate al Veleno"] = {
1291014,
},
["Imbracatura di Corda della Lince"] = {
1291046,
},
["Raccolta Catasta di Legna Piccola"] = {
1291114,
},
["Raccolta Cassetta degli Attrezzi di Legno Vuota"] = {
1291115,
},
["Raccolta Scodella di Arcafrutto di Suramar"] = {
1291116,
},
["Raccolta Opale di Dornogal Decorativo Piccolo"] = {
1291117,
},
["Raccolta Opale di Dornogal Decorativo"] = {
1291118,
},
["Raccolta Opale di Dornogal Decorativo Grande"] = {
1291119,
},
["Panda Primaverile"] = {
1291315,
},
["Volafalena Soltremore"] = {
1291367,
},
["Raccolta Casa sull'Albero del Bocciolo Primaverile"] = {
1291534,
},
["Raccolta Elemento Fisso per Alloggi: Base della Casa sull'Albero del Bocciolo Primaverile"] = {
1291535,
},
["Raccolta Elemento Fisso per Alloggi: Porta della Casa sull'Albero del Bocciolo Primaverile"] = {
1291536,
},
["Raccolta Elemento Fisso per Alloggi: Tetto della Casa sull'Albero del Bocciolo Primaverile"] = {
1291537,
},
["Anima Corrosiva"] = {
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
["Fauce Ofidica"] = {
1291580,
},
["Alterazione Corrosiva"] = {
1291585,
},
["Cucciolo di Ippogrifo Distorto dallo Sha"] = {
1291667,
},
["Lega Odiosa"] = {
1291682,
},
["Pietra Rituale del Cacciatore"] = {
1291683,
1297382,
},
["Occhio di Serpente a Spirale"] = {
1291687,
1297384,
},
["Ammolite Lucidata"] = {
1291690,
1296982,
},
["Zanna Adornata"] = {
1291691,
1296870,
},
["Incantamento Arma - Rito degli Hash'ey"] = {
1291694,
},
["Occhio Corrosivo"] = {
1291701,
},
["Squama Corrosiva"] = {
1291702,
},
["Ala Corrosiva"] = {
1291705,
},
["Presa Viperina"] = {
1291723,
},
["Nube Mefitica"] = {
1291724,
},
["Sguardo delle Gorgoni"] = {
1291725,
},
["Raccolta Scrivania Fluttuante degli Elfi del Vuoto"] = {
1291783,
},
["Raccolta Cartapecora Runica"] = {
1291799,
},
["Raccolta Calamaio di Vuoto"] = {
1291804,
},
["Raccolta Candela con Fiammavuota"] = {
1291871,
},
["Raccolta Scrivania dello Scriba degli Elfi del Vuoto"] = {
1291875,
},
["Ricettacolo Rituale degli Spiranima"] = {
1291885,
1291894,
},
["Cuore Corrosivo"] = {
1292056,
},
["Nucleo Ribollente del Custode"] = {
1292065,
},
["Fiala di Limonata Intrepida"] = {
1292077,
},
["Raccolta Collezione di Candele dei Coboldi"] = {
1292079,
},
["Raccolta Cristallo della Exodar Grande"] = {
1292080,
},
["Raccolta Lanterna del Birrificio Triplo Malto"] = {
1292081,
},
["Razzo d'Artificio X-TREMO degli Acquanera"] = {
1292102,
},
["Coda Corrosiva"] = {
1292114,
},
["Piumaggio Litico"] = {
1292159,
},
["Pustola Corrosiva"] = {
1292230,
},
["Ciclo Uroborico"] = {
1292247,
},
["Raccolta Globo d'Animum Condensato"] = {
1292255,
},
["Sacca Senza Fondo di Gebbo"] = {
1292291,
},
["Green Rocket Mount [PH]"] = {
1292342,
},
["Razzo d'Artificio X-TREMO degli Acqualorda"] = {
1292344,
},
["Pink Rocket Mount [PH]"] = {
1292345,
},
["Volafalena Solvampata"] = {
1292356,
},
["Set: Munizioni del Fromboliere"] = {
1292477,
},
["[DNT] Template - Studying"] = {
1292586,
},
["Spirito di Tok'jara"] = {
1292668,
},
["Guscio Antiveleno"] = {
1292846,
},
["Evocazione: Alaspirito"] = {
1292852,
},
["Pioggia Sssacrificale di Ula'tek"] = {
1293322,
},
["Pacchetto Guerrafondaio di Emblemi dell'Alba dell'Eroe"] = {
1293136,
},
["Pacchetto Guerrafondaio di Emblemi dell'Alba del Campione"] = {
1293139,
1309602,
},
["Pacchetto Guerrafondaio di Emblemi dell'Alba del Veterano"] = {
1293143,
},
["Murl'atath"] = {
1293301,
},
["Nodo di Serpenti Frementi"] = {
1293304,
},
["Pietrazanna a Spirale"] = {
1293311,
1295491,
},
["Veleno Potenziante"] = {
1293316,
},
["Stendardo da Guerra degli Amani Lacero"] = {
1293326,
1295725,
},
["Balz'atath"] = {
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
["Acqua Purificatrice di Shaja"] = {
1293937,
},
["Forziere dello Sha"] = {
1294060,
},
["Protezione dal Veleno"] = {
1294093,
},
["Draghetto del Nexus"] = {
1294114,
},
["Granchietto Strillaspine"] = {
1294115,
},
["Proto-Draghetto di Smeraldo"] = {
1294125,
},
["Scoiattolo Infetto"] = {
1294126,
},
["Coniglio"] = {
1294130,
},
["Buccino Salmastro"] = {
1294131,
},
["Ratto Pelogelido"] = {
1294132,
},
["Piccolo Tornado"] = {
1294133,
},
["Occhio Arcano"] = {
1294137,
},
["Granchio Imperatore"] = {
1294141,
},
["Cucciolo del Kun-Lai"] = {
1294162,
},
["Elisir Risanante"] = {
1294170,
},
["Scintilla delle Maree"] = {
1294209,
},
["Granulo della Ricerca Omniale"] = {
1294322,
},
["Innesto di Midollo Chirale"] = {
1294323,
},
["Oculus del Cercatore d'Impulsi"] = {
1294326,
},
["Fischietto d'Osso Ofidico"] = {
1296883,
1306743,
},
["Veleno Laceraspirito"] = {
1297051,
1297145,
},
["Effige del Fedele di Ula'tek"] = {
1294329,
},
["Trasfusione Tossifera"] = {
1294333,
},
["Raccolta Santuario di Akil'zon, Loa della Vittoria"] = {
1294349,
},
["Raccolta Plinto Decorativo degli Amani"] = {
1294364,
},
["Raccolta Indicatore Stradale degli Amani"] = {
1294367,
},
["Raccolta Tappeto dei Troll delle Foreste Intrecciato"] = {
1294369,
},
["Raccolta Romanzo Rosa su Tavoletta"] = {
1294371,
},
["Raccolta Perno da Costruzione degli Amani"] = {
1294373,
},
["Raccolta Recinzione dei Troll delle Foreste"] = {
1294375,
},
["Raccolta Palo per Recinzione dei Troll delle Foreste"] = {
1294378,
},
["Raccolta Scodella da Punch da Taumaturgo"] = {
1294388,
},
["Raccolta Santuario di Nalorakk, Loa della Guerra"] = {
1294396,
},
["Raccolta Santuario di Jan'alai, Loa del Fuoco"] = {
1294400,
},
["Raccolta Santuario di Halazzi, Loa della Caccia"] = {
1294403,
},
["Scavastelle del Sacerdote del Vuoto"] = {
1294648,
},
["Corazza Nulla Fatuoforgiata"] = {
1294663,
},
["Raccolta Stanza Stanza Espositiva di Lunargenta"] = {
1294698,
},
["Raccolta Stanza Studio Piccolo di Lunargenta"] = {
1294699,
},
["Raccolta Stanza Armeria di Lunargenta"] = {
1294700,
},
["Raccolta Stanza Studio Raffinato di Lunargenta"] = {
1294701,
},
["Raccolta Stanza Sala Grande di Roccavento"] = {
1294702,
},
["Raccolta Stanza Stanza Espositiva di Roccavento"] = {
1294704,
},
["Raccolta Stanza Armeria di Roccavento"] = {
1294705,
},
["Raccolta Stanza Sala Riunioni di Bel'ameth"] = {
1294706,
},
["Raccolta Stanza Teatro di Bel'ameth"] = {
1294707,
},
["Raccolta Stanza Stanza del Tempio di Bel'ameth"] = {
1294708,
},
["Raccolta Stanza Camera Appartata di Bel'ameth"] = {
1294709,
},
["Raccolta Stanza Stanza del Concilio di Orgrimmar"] = {
1294712,
},
["Raccolta Stanza Teatro di Orgrimmar"] = {
1294713,
},
["Raccolta Stanza Stanza con Fossa di Pietra di Orgrimmar"] = {
1294715,
},
["Raccolta Stanza Stanza Espositiva di Orgrimmar"] = {
1294717,
},
["Vento Inflessibile del Re"] = {
1294744,
1295275,
},
["Maledizione della Ferita"] = {
1294746,
1294747,
},
["Condor delle Maleterre"] = {
1294767,
},
["[DNT] TEST - Quest Reward Treasure"] = {
1294879,
},
["Eradicatore d'Infestazione di Ruma"] = {
1294901,
},
["Pietra Marina dell'Invocatrice dell'Onda"] = {
1295058,
},
["Raccolta Globo Prezioso di Azeroth"] = {
1295137,
},
["Raccolta Orgoglio dell'Orda in Cornice"] = {
1295142,
},
["Raccolta Orgoglio dell'Alleanza in Cornice"] = {
1295145,
},
["Fiala Vile di Veleno Instabile"] = {
1295179,
},
["Raccolta Sedia da Riposo Marina"] = {
1295210,
},
["Zanna della Malignità Ombrale"] = {
1295219,
},
["Bendaggio Etereo"] = {
1295239,
},
["Vapore Iniettato di Gelo"] = {
1295333,
},
["Vapore del Famelico del Vuoto"] = {
1295336,
},
["Vapore di Spore Fungine"] = {
1295335,
},
["Vapore Spezza-Legame"] = {
1295332,
},
["Raccolta Albero Frondoso di Tiki Marino"] = {
1295280,
},
["Raccolta Bacinella della Cascata Marina"] = {
1295282,
},
["Raccolta Oblò delle Profondità Marine"] = {
1295284,
},
["Proiettore della Barriera di Mana"] = {
1295337,
},
["Amplificatore di Onda d'Urto"] = {
1295338,
},
["Paraguscio del Primo Ufficiale"] = {
1295323,
1295328,
},
["Bancoingordo Torrenziale"] = {
1295423,
},
["Stella Marina Dorata"] = {
1295425,
},
["Trasmissione a Ingranaggi V2"] = {
1295443,
},
["Vilsangue Resiliente"] = {
1295445,
},
["Pungitore Klaxxide Gelato"] = {
1295447,
},
["Rivestimento di Poltiglia"] = {
1295513,
},
["Raccolta Griglia con Carbone Marina"] = {
1295514,
},
["Raccolta Chiosco del Mercato di Tiki Marino"] = {
1295516,
},
["Raccolta Sedia Imbottita Marina"] = {
1295518,
},
["Raccolta Lanterna a Sospensione Marina"] = {
1295520,
},
["Raccolta Ombrello di Paglia Marino"] = {
1295522,
},
["Raccolta Tavola da Surf Dipinta Marina"] = {
1295524,
},
["Raccolta Totem Tiki dei Murloc Marino"] = {
1295526,
},
["Cornucopia degli Amani"] = {
1295534,
1296432,
},
["Rancore Rosso Sangue di Vashnik"] = {
1295553,
},
["Ferocia di Sszorak"] = {
1295617,
1307356,
},
["Perla del Giubilo"] = {
1295623,
},
["Idolo del Nexus Ululante"] = {
1295643,
},
["Sfregiatore Aqir"] = {
1295644,
},
["Alarazzia degli Aqir"] = {
1295663,
},
["Antiveleno Sovrannaturale"] = {
1295775,
},
["Raccolto dei Loa"] = {
1295776,
1296433,
},
["Banchetto della Conoscenza"] = {
1295777,
1296434,
},
["Cotolette Speziate di Veleno"] = {
1295783,
},
["Ghiandola Traboccante di Vexhul"] = {
1295832,
1295833,
},
["Raccolta Gazebo di Tiki Marino"] = {
1295867,
},
["Raccolta Fossa Infuocata Marina"] = {
1295878,
},
["Idolo di Sventura del Signore del Maleficio"] = {
1295884,
},
["Sventura del Signore del Maleficio"] = {
1295885,
},
["Multiguardia di Tokka"] = {
1295922,
1305149,
},
["Elementale del Veleno"] = {
1295938,
},
["Maledizione degli Aqir"] = {
1296034,
},
["Illusione: Spiraveleno"] = {
1296158,
},
["Libro di Ombrovincolo"] = {
1296315,
},
["12.0.7 Showdowns - Naigtal - Mushroom - Unlock - Kill Credit - Naigtal Spore"] = {
1296397,
},
["Piatto di Pesce Palla"] = {
1296418,
},
["Spiedini Agrodolci"] = {
1296419,
},
["Spruzzo di Veleno di Ersatz"] = {
1296429,
},
["Banco da Lavoro del Mastro Forgiatore Amani"] = {
1296495,
},
["Lancia Decorativa del Mastro Forgiatore Amani"] = {
1296496,
},
["Rastrelliera del Mastro Forgiatore Amani"] = {
1296497,
},
["Maschera Malefica Affilata"] = {
1296498,
},
["Maschera Tiki Furiosa"] = {
1296499,
},
["Pesce del Pozzo di Vuoto Incantato"] = {
1296500,
},
["Arpione degli Amani a Spirale"] = {
1296501,
},
["Nave in Bottiglia dei Marefiero"] = {
1296502,
},
["Lampada da Campo di Eterlume"] = {
1296503,
},
["Monile del Felino Feroce"] = {
1296504,
},
["Murale \"Sguardo Maledetto di Ula'tek\""] = {
1296505,
},
["Tavoletta Scolpita degli Amani"] = {
1296506,
},
["Tettoia in Pelle di Serpente Piatta"] = {
1296509,
},
["Rastrelliera in Pelle di Serpente Allungata"] = {
1296510,
},
["Bacheca Ittica"] = {
1296511,
},
["Futon della Lama del Crepuscolo"] = {
1296512,
},
["Sacca a Tracolla dei Tortolliani"] = {
1296514,
},
["Raccolta Musitron 6000"] = {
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
["Ritmo Sostenuto"] = {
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
["Cacciatore Sopravvivenza, Set di Classe 12.1, 4 Pezzi"] = {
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
["Cinghiale della Fioritura di Luce Malvagio"] = {
1296670,
1296672,
},
["Scopa da Strega Autunnale"] = {
1296724,
},
["Calcamorte Ceruleo"] = {
1296731,
},
["Sferzatore di Chiarolegno Affilato"] = {
1296732,
},
["Meccanotuta di Ametista"] = {
1296734,
},
["Segatronchi Blu Contante"] = {
1296756,
},
["Segatronchi Verde Profitto"] = {
1296758,
},
["Segatronchi ad Alto Rendimento"] = {
1296759,
},
["Segatronchi Speculativo"] = {
1296760,
},
["Canalizzatore di Chiarolegno Lucidato"] = {
1296874,
},
["Scopa da Strega Muschiosa"] = {
1296985,
},
["Scopa da Strega Lunare"] = {
1296986,
},
["Scopa da Strega Scarlatta"] = {
1296987,
},
["Scopa da Strega Rossastra"] = {
1296988,
},
["Scopa da Strega Carminio"] = {
1296989,
},
["Raccolta Candeliere della Spiranima"] = {
1297066,
},
["Raccolta Calderone di Ula'tek"] = {
1297069,
},
["Serpentello Corrosivo"] = {
1297094,
},
["Zannavenefica Instabile"] = {
1297098,
},
["Serpente Velenoso Viola"] = {
1297216,
},
["Zannavenefica Caustico"] = {
1297217,
},
["Zannavenefica Cremisi"] = {
1297220,
},
["Serpente Velenoso Bianco"] = {
1297223,
},
["Zannavenefica Aurifera"] = {
1297224,
},
["Frangianime Apofico"] = {
1297404,
},
["Amico del Cielo Primevo"] = {
1297405,
},
["Razziatore di Malafiamma"] = {
1297407,
},
["Furia del Cacciatore di Prede"] = {
1297408,
},
["Maximus Gelidus"] = {
1297417,
},
["Silento"] = {
1297418,
},
["Divoratore Torturato"] = {
1297427,
},
["P0LV3"] = {
1297523,
1297585,
1297638,
},
["M3LMY"] = {
1297647,
},
["Olivina degli Amani Opalescente"] = {
1297679,
},
["Lapislazzuli degli Amani Penetrante"] = {
1297680,
},
["Granato degli Amani Ruggente"] = {
1297681,
},
["Guardiano Prismatico del Cacciatore di Prede"] = {
1297702,
},
["Spezzavarchi del Cacciatore di Prede"] = {
1297704,
},
["Legagemma Miasmatico"] = {
1309820,
},
["Cuore Vorace di Ula'tek"] = {
1297760,
1297761,
},
["Calderone delle Frangicuore Vivente"] = {
1297808,
},
["Fonte della Furia Venefica"] = {
1297908,
1297911,
},
["Raccolta Pigna Ardente di Zul'aman"] = {
1298012,
},
["Raccolta Germoglio di Palma di Palude di Zul'aman"] = {
1298014,
},
["Raccolta Pangoradice Rampicante di Zul'aman"] = {
1298016,
},
["Zatha'tek, Soffio della Corruzione"] = {
1298023,
},
["Raccolta Covata di Uova della Stirpe Nutrite"] = {
1298034,
},
["Raccolta Ammasso di Uova della Stirpe Nutrite"] = {
1298036,
},
["Raccolta Uova della Stirpe Nutrite"] = {
1298038,
},
["Raccolta Covata di Uova della Stirpe Dormienti"] = {
1298040,
},
["Raccolta Uovo della Stirpe Dormiente"] = {
1298042,
},
["Raccolta Ammasso di Uova della Stirpe Dormienti"] = {
1298048,
},
["Evocazione: Scorribot 8002"] = {
1298054,
},
["Jan'thrazet, la Zanna Spiritica"] = {
1298085,
},
["Vittoria Corrosiva"] = {
1298433,
},
["Grifalco Dipinto del Festival del Sole"] = {
1298439,
},
["Set: Totem della Fiamma del Festival del Sole"] = {
1298441,
},
["Raccolta Simulacro dell'Omnium dei Solealto"] = {
1298527,
},
["Bottini Rari"] = {
1298538,
1298540,
1298542,
},
["Oggetti Depredati"] = {
1298543,
},
["Emetico di Dezi"] = {
1298659,
},
["Frangianime Corroso"] = {
1298808,
},
["[DNT] Delete Item"] = {
1298918,
},
["Mascherata"] = {
1298957,
},
["Supporto per Trofeo del Cacciatore di Prede"] = {
1299034,
},
["Raccolta Pepe"] = {
1299046,
},
["Zannavenefica Vivace"] = {
1299089,
},
["Raccolta Stanza Granaio Autunnale delle Marche Occidentali"] = {
1299150,
},
["Raccolta Stanza Granaio Primaverile delle Marche Occidentali"] = {
1299151,
},
["Uccidi per Me!"] = {
1299193,
},
["Serp'zali"] = {
1299255,
},
["Raccolta Stanza Cucina di Roccavento"] = {
1299265,
},
["Posizionamento Palla"] = {
1299336,
},
["Insegna dell'Alleanza Temporanea"] = {
1299384,
},
["Insegna dell'Orda Temporanea"] = {
1299385,
},
["Raccolta Torcia della Rotazione di Griftah"] = {
1299420,
},
["Raccolta Piattaforma di Trasporto del Velo di Luce"] = {
1299424,
},
["Raccolta Stendardo da Guerra del Soldato Illuminante"] = {
1299426,
},
["Raccolta Barricata Dorata del Difensore Illuminante"] = {
1299429,
},
["Arsenale: Armamenti dei Forgialuce"] = {
1299505,
},
["Segnalatore del Focolare del Velo di Luce"] = {
1299513,
},
["Segnalatore di Richiamo del Velo di Luce"] = {
1299515,
1299516,
1299517,
},
["Leggirune del Velo di Luce"] = {
1299518,
},
["Matrice di Veggenza del Tecnomante"] = {
1299519,
},
["Raccolta Console Forgialuce del Gran Ingegnere"] = {
1299662,
},
["Raccolta Spezzassedio dei Forgialuce Disattivato"] = {
1299665,
},
["Raccolta Candela da Adorazione degli Amani"] = {
1299718,
},
["Raccolta Candele Rituali degli Amani"] = {
1299720,
},
["Illusione - Bocciolo di Sole di Mezza Estate"] = {
1299923,
},
["Zannalata di Topazio"] = {
1299961,
},
["Zannalata dal Dorso Viola"] = {
1299963,
},
["Zannalata di Smeraldo"] = {
1299965,
},
["Alcool Analcolico"] = {
1300021,
},
["Raccolta Barricata di Maruukai Ampia"] = {
1300051,
},
["Pergamena del Lungo Respiro"] = {
1300058,
},
["Pergamena del Pesce Vela"] = {
1300069,
},
["Raccolta Barricata di Maruukai"] = {
1300266,
},
["Raccolta Barricata di Maruukai Rastremata"] = {
1300268,
},
["Raccolta Palla Preferita per Bakar"] = {
1300270,
},
["Raccolta Tavolo di Legno di Maruukai"] = {
1300272,
},
["Raccolta Tavolo del Banchetto di Maruukai"] = {
1300274,
},
["Raccolta Stufa dello Chef di Maruukai"] = {
1300277,
},
["Raccolta Tappeto da Sonnellino per Bakar"] = {
1300279,
},
["Raccolta Tappeto della Khanam Adornato"] = {
1300281,
},
["Raccolta Tappeto della Khanam Adornato Grande"] = {
1300283,
},
["Raccolta Cestino del Magazzino di Maruukai"] = {
1300285,
},
["Raccolta Cestino del Magazzino di Maruukai Aperto"] = {
1300287,
},
["Raccolta Spuntino per Bakar"] = {
1300289,
},
["Raccolta Cena di Bakar"] = {
1300291,
},
["Raccolta Vassoio di Cibo e Acqua per Animali"] = {
1300293,
},
["Pergamena del Souvenir Salato"] = {
1300536,
1300538,
1300540,
},
["Prole Contorcente"] = {
1300776,
},
["Spiraserpe Velenosa"] = {
1300777,
},
["Orrore Arrotolato Indaco"] = {
1300778,
},
["Torsius di Rubino"] = {
1300779,
},
["Set: Abiti della Fenice di Albafuoco"] = {
1300978,
},
["Raccolta Trespolo della Fenice di Albafuoco"] = {
1300983,
},
["Soffio del Morbo"] = {
1301070,
},
["Soffio della Rovina"] = {
1301074,
},
["Set: Paramenti del Prescelto di Jan'alai"] = {
1301099,
},
["Set: Tenuta Feroce del Prescelto di Halazzi"] = {
1301100,
},
["Set: Maglia Inanellata del Prescelto di Akil'zon"] = {
1301101,
},
["Set: Tenuta da Guerra del Prescelto di Nalorakk"] = {
1301102,
},
["Arsenale: Armamenti dei Loa"] = {
1301243,
},
["Brulicatore Corrotto"] = {
1301331,
},
["Alafina degli Aqir"] = {
1301393,
},
["Idolo di Ula'tek"] = {
1301489,
},
["Raccolta Nido d'Uccello Accogliente"] = {
1301617,
},
["Raccolta Incubatore per Draghifalco di Lunargenta"] = {
1301691,
},
["Raccolta Trasportino delle Marche Occidentali"] = {
1301698,
},
["Raccolta Trasportino del Crocevia"] = {
1301700,
},
["Raccolta Trasportino Grezzo"] = {
1301704,
},
["Raccolta Acquario del Serraglio di Breanni"] = {
1301723,
},
["Raccolta Ninfea della Fioritura di Luce Accogliente"] = {
1301725,
},
["Raccolta Plinto del Compagno Leale"] = {
1301730,
},
["Ceneri Ombrali"] = {
1301775,
},
["Alaspinosa Piumato"] = {
1301817,
},
["Apprendimento Libro"] = {
1301850,
},
["Famiglio Incantevole"] = {
1301935,
},
["Raccolta Urna di Pelle a Scaglie Avvolta"] = {
1301939,
},
["Raccolta Urna degli Sfregiovile Incrinata"] = {
1301942,
},
["Raccolta Urna di Zannabolla Incantata"] = {
1301944,
},
["Raccolta Rastrelliera delle Armi degli Sfregiovile"] = {
1302004,
},
["Famiglio dell'Arcimago"] = {
1302008,
},
["Gatsramas"] = {
1302084,
},
["Gat'thuzad"] = {
1302088,
},
["Miaokahen"] = {
1302094,
},
["Amiaobisath"] = {
1302095,
},
["Raccolta Reliquiario Serpentino Sigillato"] = {
1302103,
},
["Candela da Maleficio"] = {
1302216,
},
["Unguento delle Mosche"] = {
1302221,
},
["Muco Virulento"] = {
1302577,
},
["Veleno Maledetto"] = {
1302580,
},
["Geyser del Miasma"] = {
1302600,
},
["Piaga della Corrosione"] = {
1302602,
},
["Esca per Cannide di Ula'tek"] = {
1302819,
1302820,
},
["Raccolta Tenda dei Tortolliani Tradizionale"] = {
1302899,
},
["Raccolta Custodia della Pergamena dei Tortolliani Invecchiata"] = {
1302901,
},
["Raccolta Cartello dei Tortolliani Blu"] = {
1302903,
},
["Raccolta Mucchio di Alghe Ingiallito"] = {
1302905,
},
["Raccolta Rastrelliera per Pesce Rustica"] = {
1302907,
},
["Raccolta Alghe Ingiallite Appese"] = {
1302909,
},
["Lama Maledetta di Jaktu"] = {
1303056,
},
["Contratto - Forze di Zul'jarra"] = {
1303144,
1303146,
1303151,
},
["Maschera degli Amani Antica"] = {
1303320,
},
["Raccolta Spada Giocattolo degli Arathi"] = {
1303363,
},
["Raccolta Candele Sospese dei Coboldi"] = {
1303370,
},
["Cornucopia degli Amani Abbondante"] = {
1303407,
},
["Raccolto dei Loa Abbondante"] = {
1303408,
},
["Banchetto della Conoscenza Abbondante"] = {
1303409,
},
["Pelle di Muta"] = {
1303586,
},
["Set: Armatura Lucidata del Cacciatore di Prede"] = {
1303606,
},
["Set: Armatura Grezza del Cacciatore di Prede"] = {
1303607,
},
["Set: Armatura Lucente del Cacciatore di Prede"] = {
1303608,
},
["Set: Armatura Raffinata del Cacciatore di Prede"] = {
1303609,
},
["Raccolta Coperchio della Cassa di Lunargenta Robusta"] = {
1303636,
},
["Raccolta Candelabro dei Sin'dorei Misterioso"] = {
1303639,
},
["Raccolta Bussola di Lunargenta Dorata"] = {
1303642,
},
["Raccolta Cassa di Lunargenta Robusta"] = {
1303645,
},
["Raccolta Vaso dei Sin'dorei Scolpito nella Pietra"] = {
1303654,
},
["Raccolta Borsa dei Sin'dorei Adornata"] = {
1303657,
},
["Raccolta Scudo Decorativo dei Cavalieri del Sangue"] = {
1303660,
},
["Raccolta Rete Trappola con Ganci"] = {
1303663,
},
["Pesce a Tre Occhi"] = {
1303722,
},
["Anatra Meccanica Classica"] = {
1304105,
},
["Anatra Meccanica Acquatica"] = {
1304106,
},
["Arsenale: Armamenti Smarriti del Cercaprede"] = {
1304280,
},
["Raccolta Bara dell'Attendente Reale"] = {
1304312,
},
["Arsenale: Armamenti Smarriti del Cacciatore di Prede"] = {
1304394,
},
["Zannammorbata Ammaliante"] = {
1304469,
},
["Residuo Spiranima"] = {
1304581,
},
["Perla Cerulea"] = {
1304657,
},
["Perla Peccaminosa"] = {
1304663,
},
["Perla Ambrata"] = {
1304665,
},
["Perla Maledetta"] = {
1304667,
},
["Perla Ammorbata"] = {
1304670,
},
["Reticolo Corrosivo"] = {
1304693,
},
["Raccolta Effige a Squame del Cacciatore di Prede"] = {
1304700,
},
["Raccolta Effige con Zanne del Cacciatore di Prede"] = {
1304706,
},
["Raccolta Busto con Zanne del Cacciatore di Prede"] = {
1304708,
},
["Raccolta Effige del Terrore del Cercaprede"] = {
1304711,
},
["Raccolta Busto a Squame del Cacciatore di Prede"] = {
1304713,
},
["Raccolta Busto del Terrore del Cercaprede"] = {
1304715,
},
["Ninnolo Lugubre"] = {
1304752,
},
["Richiamo Pesce a Tre Occhi"] = {
1304786,
},
["Stella Dorata Appuntabile"] = {
1305146,
},
["ACC3l3-Razzo"] = {
1305148,
},
["Benedizione Serpeggiante"] = {
1305166,
},
["Prof Gear Venom Bonus (DNT)"] = {
1305168,
},
["Malasquama Pallida"] = {
1305199,
},
["Imitafoglia Ardente Crestato"] = {
1305204,
},
["Imitafoglia d'Acqua Crestato"] = {
1305206,
},
["Imitafoglia Verdeggiante Crestato"] = {
1305207,
},
["Imitafoglia Viola Crestato"] = {
1305209,
},
["Set: Completo dell'Assassino di Corvolesto"] = {
1305221,
},
["Set: Completo dell'Assassino Spinombra"] = {
1305229,
},
["Set: Completo dell'Assassino Zannacremisi"] = {
1305231,
},
["Set: Completo dell'Assassino Lunare"] = {
1305232,
},
["Set: Armatura da Cavaliere della Morte d'Élite del Gladiatore Velenoso"] = {
1305235,
},
["Set: Armatura da Cacciatore di Demoni d'Élite del Gladiatore Velenoso"] = {
1305236,
},
["Set: Armatura da Druido d'Élite del Gladiatore Velenoso"] = {
1305237,
},
["Set: Armatura da Evocatore d'Élite del Gladiatore Velenoso"] = {
1305238,
},
["Set: Armatura da Cacciatore d'Élite del Gladiatore Velenoso"] = {
1305239,
},
["Set: Armatura da Mago d'Élite del Gladiatore Velenoso"] = {
1305240,
},
["Set: Armatura da Monaco d'Élite del Gladiatore Velenoso"] = {
1305241,
},
["Set: Armatura da Paladino d'Élite del Gladiatore Velenoso"] = {
1305242,
},
["Set: Armatura da Sacerdote d'Élite del Gladiatore Velenoso"] = {
1305243,
},
["Set: Armatura da Ladro d'Élite del Gladiatore Velenoso"] = {
1305244,
},
["Set: Armatura da Sciamano d'Élite del Gladiatore Velenoso"] = {
1305245,
},
["Set: Armatura da Stregone d'Élite del Gladiatore Velenoso"] = {
1305246,
},
["Set: Armatura da Guerriero d'Élite del Gladiatore Velenoso"] = {
1305247,
},
["Arsenale: Armi d'Élite del Gladiatore Velenoso"] = {
1305248,
},
["Set: Stoffa dello Schermagliatore Velenoso"] = {
1305249,
},
["Set: Cuoio dello Schermagliatore Velenoso"] = {
1305250,
},
["Set: Maglia dello Schermagliatore Velenoso"] = {
1305251,
},
["Set: Piastre dello Schermagliatore Velenoso"] = {
1305252,
},
["Arsenale: Armi del Pretendente Velenoso"] = {
1305253,
},
["Set: Armatura da Cavaliere della Morte del Gladiatore Velenoso"] = {
1305254,
},
["Set: Armatura da Cacciatore di Demoni del Gladiatore Velenoso"] = {
1305255,
},
["Set: Armatura da Druido del Gladiatore Velenoso"] = {
1305256,
},
["Set: Armatura da Evocatore del Gladiatore Velenoso"] = {
1305257,
},
["Set: Armatura da Cacciatore del Gladiatore Velenoso"] = {
1305258,
},
["Set: Armatura da Mago del Gladiatore Velenoso"] = {
1305259,
},
["Set: Armatura da Monaco del Gladiatore Velenoso"] = {
1305260,
},
["Set: Armatura da Paladino del Gladiatore Velenoso"] = {
1305261,
},
["Set: Armatura da Sacerdote del Gladiatore Velenoso"] = {
1305262,
},
["Set: Armatura da Ladro del Gladiatore Velenoso"] = {
1305263,
},
["Set: Armatura da Sciamano del Gladiatore Velenoso"] = {
1305264,
},
["Set: Armatura da Stregone del Gladiatore Velenoso"] = {
1305265,
},
["Set: Armatura da Guerriero del Gladiatore Velenoso"] = {
1305266,
},
["Arsenale: Armi del Gladiatore Velenoso"] = {
1305267,
},
["Arsenale: Armi del Guerrafondaio Velenoso"] = {
1305272,
},
["Raccolta Braciere del Crepuscolo"] = {
1305401,
},
["Raccolta Lanterna a Sospensione dei Triplo Malto"] = {
1305414,
},
["Raccolta Boccale dei Dracthyr Purificato"] = {
1305431,
},
["Raccolta Coppa dei Goblin Purificata"] = {
1305436,
},
["Collezione: Maschera dei Mogu"] = {
1305708,
},
["Collezione: Maschera della Strega"] = {
1305719,
},
["Collezione: Maschera dei Tol'vir"] = {
1305740,
},
["Collezione: Maschera dell'Abominio"] = {
1305743,
},
["Collezione: Maschera degli Sha"] = {
1305746,
},
["Collezione: Maschera del Treant"] = {
1305747,
},
["Set: Panoplia del Calcapira"] = {
1305755,
},
["Set: Bardatura del Predanebbia"] = {
1305756,
},
["Set: Tenuta Feroce dell'Incursore delle Radure"] = {
1305757,
},
["Set: Tenuta da Guerra del Portatore di Voti"] = {
1305758,
},
["Arsenale: Armamenti Amani"] = {
1305759,
},
["Protezione Districata"] = {
1305830,
1305837,
1305838,
},
["Raccolta Vivaio con Uova Sibilanti"] = {
1305879,
},
["Ricordo Dimenticato"] = {
1305951,
},
["Set: Completo da Strega Invernale"] = {
1305953,
},
["Teschio Ridacchiante"] = {
1309188,
},
["Set: Completo da Strega Muschiosa"] = {
1306002,
},
["Raccolta Simbolo di Halazzi, Loa della Caccia"] = {
1306005,
},
["Set: Completo da Strega Lunare"] = {
1306009,
},
["Set: Completo da Strega Scarlatta"] = {
1306013,
},
["Set: Completo da Strega Autunnale"] = {
1306025,
},
["Raccolta Cumulo di Asteroidei"] = {
1306027,
},
["Raccolta Candela Rituale degli Spiranima"] = {
1306029,
},
["Raccolta Cassetta della Posta degli Esploratori Smarriti"] = {
1306032,
},
["Raccolta Fonte con Zanne Velenose"] = {
1306036,
},
["Raccolta Trofeo degli Abissi Velenosi Aureo"] = {
1306039,
},
["Raccolta Trofeo degli Abissi Velenosi Argenteo"] = {
1306041,
},
["Raccolta Trofeo degli Abissi Velenosi Lucente"] = {
1306043,
},
["Raccolta Pilastro dell'Isola Serpeggiante"] = {
1306045,
},
["Set: Completo da Strega Rossastra"] = {
1306050,
},
["Zanna Strisciante"] = {
1306197,
},
["Raccolta Pilastro dell'Altare Zannuto"] = {
1306276,
},
["Set: Divisa del Dragofalco Maledetto dal Veleno"] = {
1306321,
},
["Set: Abiti della Lince Maledetta dal Veleno"] = {
1306354,
},
["Set: Scaglie dell'Aquila Maledetta dal Veleno"] = {
1306355,
},
["Set: Guardia dell'Orso Maledetto dal Veleno"] = {
1306358,
},
["Raccolta Pergamena dei Tortolliani Perduta"] = {
1306457,
},
["Raccolta Pino di Zul'aman"] = {
1306493,
},
["Raccolta Rastrelliera del Mastro Forgiatore Amani"] = {
1306559,
},
["Raccolta Arpione degli Amani a Spirale"] = {
1306566,
},
["Raccolta Lampada da Campo di Eterlume"] = {
1306570,
},
["Raccolta Lapislazzuli degli Amani Penetrante"] = {
1306574,
},
["Raccolta Murale Inciso degli Amani"] = {
1306505,
},
["Raccolta Tavoletta Scolpita degli Amani"] = {
1306506,
1309662,
},
["Raccolta Granato degli Amani Ruggente"] = {
1306507,
1309668,
},
["Raccolta Rastrelliera in Pelle di Serpente Allungata"] = {
1306587,
},
["Raccolta Bacheca Ittica"] = {
1306589,
},
["Raccolta Lenzuola Arrotolate"] = {
1306511,
},
["Raccolta Sacca a Tracolla dei Tortolliani"] = {
1306595,
},
["Raccolta Lancia Decorativa del Mastro Forgiatore Amani"] = {
1306554,
},
["Raccolta Spruzzo di Veleno di Ersatz"] = {
1306557,
},
["Raccolta Maschera Malefica Affilata"] = {
1306561,
},
["Raccolta Pesce del Pozzo di Vuoto Incantato"] = {
1306564,
},
["Raccolta Nave in Bottiglia dei Marefiero"] = {
1306568,
},
["Raccolta Futon della Lama del Crepuscolo"] = {
1306591,
},
["Raccolta Olivina degli Amani Opalescente"] = {
1306598,
},
["Arsenale: Armi Maledette dal Veleno"] = {
1306601,
},
["Ula'took"] = {
1306694,
},
["Tintura del Viaggiatore Tortolliano"] = {
1306702,
},
["Forziere del Viaggiatore Tortolliano"] = {
1306703,
},
["Focolare Compatto"] = {
1306704,
},
["Stufato su Mezzo Guscio"] = {
1306705,
},
["Antichi Ricordi del Mare"] = {
1306706,
},
["Luce di Vetro Marino"] = {
1306707,
},
["Lampione di Vetro Marino"] = {
1306708,
},
["Rastrelliera dei Tortolliani Vuota"] = {
1306709,
},
["Rastrelliera dei Tortolliani dello Speziale"] = {
1306710,
},
["Rastrelliera dei Tortolliani del Costruttore"] = {
1306711,
},
["Rastrelliera dei Tortolliani del Collezionista"] = {
1306712,
},
["Sacca in Pelle di Mare"] = {
1306713,
},
["Borsa in Pelle di Mare"] = {
1306714,
},
["Tenda Cerata Tortolliana"] = {
1306715,
},
["Combinazione Frammenti di Maschera dei Troll Malefica"] = {
1306733,
},
["Raccolta Murale \"Evocazione di Ula'tek\""] = {
1306738,
},
["Raccolta Tazza da Tè dei K'areshi"] = {
1306767,
},
["Raccolta Calice di Roccia dei Draenei"] = {
1306771,
},
["Raccolta Murale \"Furia dell'Incatenata\""] = {
1306832,
},
["Raccolta Murale \"La Fame Si Risveglia\""] = {
1306839,
},
["Pozione del Ritorno Velenoso"] = {
1307435,
},
["Posizionamento Accampamento di Lunargenta"] = {
1306929,
},
["Ricordo del Passato di Lunargenta"] = {
1306938,
},
["Stendardo Illustre del Campione Velenoso"] = {
1306978,
},
["Raccolta Teschio Spiranima"] = {
1307311,
},
["Raccolta Fauce Spiranima"] = {
1307313,
},
["Raccolta Altare della Corrosione"] = {
1307326,
},
["Ki'clak"] = {
1307328,
},
["Pietra Velenosa Insidiosa"] = {
1307442,
},
["Campana Piumata"] = {
1307581,
1307582,
},
["Raccolta Trofeo del Cacciatore Aqir"] = {
1307620,
},
["Purificatore Latente"] = {
1307640,
1307641,
},
["Fondina per Ascia Affilata"] = {
1307781,
},
["Scorzetta"] = {
1307843,
},
["Raccolta Piastrella di Legno Piccola"] = {
1307851,
},
["Raccolta Piastrella di Legno Grande"] = {
1307853,
},
["Raccolta Piastrella di Legno Triangolare Piccola"] = {
1307855,
},
["Raccolta Piastrella di Legno Triangolare Grande"] = {
1307857,
},
["Raccolta Colonna di Legno Rotonda Alta"] = {
1307859,
},
["Raccolta Colonna di Legno Rotonda Bassa"] = {
1307861,
},
["Raccolta Colonna di Legno Squadrata Bassa"] = {
1307863,
},
["Raccolta Colonna di Legno Squadrata Alta"] = {
1307865,
},
["Raccolta Pannello di Legno Piccolo"] = {
1307867,
},
["Raccolta Pannello di Legno Grande"] = {
1307869,
},
["Raccolta Scalinata di Legno Ampia"] = {
1307871,
},
["Raccolta Scale di Legno a Spirale"] = {
1307873,
},
["Rana Dardo di Veleno"] = {
1307875,
},
["Fondicandele delle Tane Comunicanti"] = {
1307900,
},
["Scavacose dei Coboldi"] = {
1307901,
},
["Mistura del Calderone"] = {
1307902,
},
["Sediaffare dei Coboldi"] = {
1307903,
},
["Lume Alto Illuminante"] = {
1307904,
},
["Candela delle Tane Comunicanti Piccola"] = {
1307905,
},
["Colpo Critico Maledetto dal Veleno"] = {
1307906,
},
["Candela delle Tane Comunicanti Media"] = {
1307907,
},
["Candela delle Tane Comunicanti Grande"] = {
1307908,
},
["Triade di Candele delle Tane Comunicanti Grande"] = {
1307909,
},
["Gabbia per Candela"] = {
1307911,
},
["Tesoro Caldo dei Coboldi"] = {
1307912,
},
["Cabina del Baldo Coboldo"] = {
1307913,
},
["Cassa dei Coboldi Confortevole"] = {
1307914,
},
["Corda Lungamiccia"] = {
1307917,
},
["Corda Lungamiccia Penzolante"] = {
1307918,
},
["Corda Lungamiccia Sospesa"] = {
1307920,
},
["Maestria Maledetta dal Veleno"] = {
1307923,
},
["Libro di Storie"] = {
1307925,
},
["Celerità Maledetta dal Veleno"] = {
1307928,
},
["Raccolta Tenda Cerata Tortolliana"] = {
1307947,
},
["Raccolta Borsa da Studioso Tortolliano"] = {
1307950,
},
["Raccolta Sacca in Pelle di Mare"] = {
1307953,
},
["Raccolta Rastrelliera dei Tortolliani del Collezionista"] = {
1307955,
},
["Raccolta Rastrelliera dei Tortolliani del Costruttore"] = {
1307957,
},
["Raccolta Rastrelliera dei Tortolliani dello Speziale"] = {
1307960,
},
["Raccolta Rastrelliera dei Tortolliani Vuota"] = {
1307963,
},
["Raccolta Lampione di Vetro Marino"] = {
1307965,
},
["Raccolta Luce di Vetro Marino"] = {
1307968,
},
["Raccolta Antichi Ricordi del Mare"] = {
1307970,
},
["Raccolta Stufato su Mezzo Guscio"] = {
1307972,
},
["Raccolta Focolare Compatto"] = {
1307974,
},
["Raccolta Forziere del Viaggiatore Tortolliano"] = {
1307976,
},
["Raccolta Tintura del Viaggiatore Tortolliano"] = {
1307978,
},
["Raccolta Fondicandele delle Tane Comunicanti"] = {
1307980,
},
["Raccolta Scavacose dei Coboldi"] = {
1307982,
},
["Raccolta Sediaffare dei Coboldi"] = {
1307984,
},
["Raccolta Lume Alto Illuminante"] = {
1307986,
},
["Raccolta Candela delle Tane Comunicanti Piccola"] = {
1307988,
},
["Raccolta Candela delle Tane Comunicanti Media"] = {
1307990,
},
["Raccolta Candela delle Tane Comunicanti Grande"] = {
1307992,
},
["Raccolta Triade di Candele delle Tane Comunicanti Grande"] = {
1307994,
},
["Raccolta Gabbia per Candela"] = {
1307996,
},
["Raccolta Tesoro Caldo dei Coboldi"] = {
1307998,
},
["Raccolta Cabina del Baldo Coboldo"] = {
1308000,
},
["Raccolta Cassa dei Coboldi Confortevole"] = {
1308002,
},
["Raccolta Corda Lungamiccia"] = {
1308004,
},
["Raccolta Corda Lungamiccia Penzolante"] = {
1308006,
},
["Raccolta Corda Lungamiccia Sospesa"] = {
1308008,
},
["Raccolta Cassa della Festa della Birra"] = {
1308292,
},
["Raccolta Stendardo della Festa della Birra Tradizionale"] = {
1308294,
},
["Raccolta Recinzione della Festa della Birra"] = {
1308296,
},
["Raccolta Palo per Recinzione della Festa della Birra"] = {
1308298,
},
["Raccolta Corona della Festa della Birra Appesa"] = {
1308300,
},
["Scaglia di Scheggia d'Ombra"] = {
1308559,
},
["Pozione della Non Morte Liquida"] = {
1308593,
},
["Distintivo Maledetto degli Spiranima"] = {
1308693,
},
["Germogli Spirituali"] = {
1308717,
},
["Birra dell'Aldilà"] = {
1308734,
},
["Esca Snervante"] = {
1308829,
},
["Sacchetto Corroso di Sottomonete delle Scorribande"] = {
1308957,
},
["Candela Amante dei Colori"] = {
1309097,
},
["Castone dell'Orefice Velenoso"] = {
1309139,
},
["Piccolo Cumpà"] = {
1309175,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_Book_Troll_03.M2"] = {
1309301,
},
["Scopa da Strega Invernale"] = {
1309340,
},
["Frammento di Scudo del Portaluce"] = {
1309434,
1309441,
},
["Raccolta Trapunta di Rivoluna in Cornice"] = {
1309460,
},
["Raccolta Cestino di Fiori della Cascina dei Jansen"] = {
1309464,
},
["Raccolta Sedia a Dondolo di Guardiacolle"] = {
1309466,
},
["Raccolta Spremitore del Frutteto dei Demont"] = {
1309469,
},
["Raccolta Lampada da Raccolto delle Marche Occidentali"] = {
1309473,
},
["Raccolta Sella della Scuderia dei Maxwell"] = {
1309475,
},
["Raccolta Trattore dei Torcichiave"] = {
1309477,
},
["Raccolta Tappeto Intrecciato Autunnale dei Saldean"] = {
1309479,
},
["Raccolta Trio di Zucche della Fattoria dei Ciglioarcuato"] = {
1309481,
},
["Raccolta Fila di Mais della Fattoria dei Molsen"] = {
1309484,
},
["Raccolta Edera Strisciante di Rivoluna Vecchia"] = {
1309486,
},
["Raccolta Capanno del Contadino delle Marche Occidentali"] = {
1309489,
},
["Raccolta Tavolo da Picnic di Guardiacolle"] = {
1309492,
},
["Raccolta Finestra Diurna di Rivoluna Vecchia"] = {
1309494,
},
["Pacchetto Guerrafondaio di Emblemi della Nebbia dell'Eroe"] = {
1309600,
},
["Pacchetto Guerrafondaio di Emblemi della Nebbia del Veterano"] = {
1309609,
},
["Raccolta Murale \"Sguardo Maledetto di Ula'tek\""] = {
1309657,
},
["Raccolta Barricata del Difensore Velenoso"] = {
1309683,
},
["Giustizia della Luce"] = {
1309762,
},
["Vittoria Benedetta"] = {
1309827,
},
["Scia di Halazzi"] = {
1309828,
},
["Talismano della Forza di Nalorakk"] = {
1309830,
},
["Piume di Akil'zon"] = {
1309831,
},
["Rito della Fiamma di Jan'alai"] = {
1309844,
},
["Sigillo dell'Eclissi Incombente"] = {
1309868,
},
["Raccolta Ammalianti Ricordi del Mare"] = {
1309929,
},
["Raccolta Custodia della Pergamena dei Tortolliani Protetta"] = {
1309942,
},
["Raccolta Prima Bozza del Cercatore"] = {
1309948,
},
["Esca Lugubre"] = {
1310061,
},
["Set: Completo d'Ombra dei Cacciatori di Streghe"] = {
1310182,
},
["Set: Completo Silvano dei Cacciatori di Streghe"] = {
1310187,
},
["Set: Completo Insanguinato dei Cacciatori di Streghe"] = {
1310188,
},
["Set: Completo Eburneo dei Cacciatori di Streghe"] = {
1310192,
},
["Raccolta Zerbino BlizzCon"] = {
1310204,
},
["Pietra del Ritorno Alvearide"] = {
1310234,
},
["Spada della Fenice Luminescente"] = {
1310252,
},
["Set: Uniforme da Direttore di Cucina"] = {
1310399,
},
["Raccolta Sigillo di Kith'ix"] = {
1310400,
},
["Tentacolo dell'Orrore Contorto"] = {
1310404,
1310446,
},
["Set: Uniforme da Sous Chef"] = {
1310405,
},
["Set: Uniforme da Grigliere"] = {
1310406,
},
["Set: Uniforme da Pasticciere"] = {
1310409,
},
["Set: Uniforme da Salsiere"] = {
1310410,
},
["Set: Uniforme da Capo Chef"] = {
1310411,
},
["Lacca Velenosa del Conquistatore"] = {
1310575,
},
["Smalto Velenoso del Conquistatore"] = {
1310578,
},
["Arsenale: Armi della Squadra d'Esplorazione Sette"] = {
1310620,
},
["Pietra del Ritorno Maledetta dai Boschi"] = {
1310840,
},
["Raccolta Tappeto di Pelle di Zevra"] = {
1310965,
},
["Raccolta Antico Tomo di Uldaman"] = {
1311069,
},
["Raccolta Statua Infranta di Uldaman"] = {
1311071,
},
["Set: Copricapo Nero dei Cantastorie"] = {
1311548,
},
["Set: Copricapo Scuro dei Cantastorie"] = {
1311549,
},
["Set: Copricapo Verde dei Cantastorie"] = {
1311550,
},
["Set: Copricapo Cremisi dei Cantastorie"] = {
1311552,
},
["Set: Copricapo Blu dei Cantastorie"] = {
1311553,
},
["Set: Copricapo Marrone dei Cantastorie"] = {
1311554,
},
["Set: Copricapo Bianco dei Cantastorie"] = {
1311555,
},
["Collect a Bunch of Rooms"] = {
1311707,
},
["Raccolta Filo Velenoso"] = {
1311824,
},
["Raccolta Globulo Velenoso"] = {
1311828,
},
["Raccolta Fungo di Atal'utek Acre"] = {
1311831,
},
["Raccolta Edera di Atal'utek"] = {
1311833,
},
["Raccolta Pergamena Rituale da Parete Minacciosa"] = {
1311878,
},
["Pietra del Ritorno del Tessiombre"] = {
1311934,
},
["Raccolta Cassa Corrosiva"] = {
1311944,
},
["Raccolta Racconto del Primo Capoguerra"] = {
1311970,
},
["Raccolta Acchiappasogni Infuso d'Animum"] = {
1312186,
},
["Raccolta Pilone Forgialuce Schermato"] = {
1312254,
},
["Raccolta Oloschermo Decorativo dei Forgialuce"] = {
1312748,
},
["Raccolta Candela della Veglia delle Ombre Semplice"] = {
1312906,
},
["Raccolta Candela della Veglia delle Ombre Incantata"] = {
1312941,
},
["Raccolta Candela delle Frangicuore"] = {
1312944,
},
["Raccolta Spaventapasseri Sinistro"] = {
1312952,
},
["Raccolta Jack Lanterna Sorridente Illuminato"] = {
1312960,
},
["Raccolta Jack Lanterna Sorridente Spento"] = {
1312978,
},
["Raccolta Cappello da Strega con Fibbia"] = {
1312990,
},
["Raccolta Teschio Luminoso dell'Energia Eterna"] = {
1313001,
},
["Raccolta Segni Rituali delle Frangicuore"] = {
1313004,
},
["Raccolta Stendardo delle Frangicuore Inquietante"] = {
1313006,
},
["Raccolta Acchiappasventure delle Frangicuore Elaborato"] = {
1313008,
},
["Raccolta Acchiappasventure delle Frangicuore"] = {
1313011,
},
["Raccolta Stendardo dei Forgialuce Appeso"] = {
1313036,
},
["Raccolta Olotorre dei Forgialuce"] = {
1313038,
},
["Raccolta Olobarricata dei Forgialuce"] = {
1313040,
},
["Raccolta Oloparapetto dei Forgialuce"] = {
1313042,
},
["Raccolta Oloscudo dei Forgialuce"] = {
1313045,
},
["Raccolta Altare di Pietra Dorato"] = {
1313048,
},
["Raccolta Forgia della Luce Splendente"] = {
1313050,
},
["Raccolta Lampada di Argunite a Sospensione"] = {
1313052,
},
["Raccolta Candeliere di Argunite"] = {
1313054,
},
["Raccolta Lampada di Argunite da Terra"] = {
1313056,
},
["Raccolta Banco da Lavoro dell'Artigiano di Eredath"] = {
1313058,
},
["Raccolta Magazzino di Cristalli di Argunite"] = {
1313060,
},
["Raccolta Scorta di Argunite Grezza"] = {
1313062,
},
["Raccolta Scorta di Argunite Intagliata"] = {
1313064,
},
["Raccolta Recipiente dei Forgialuce Luccicante"] = {
1313066,
},
["Raccolta Mola dei Forgialuce Splendente"] = {
1313068,
},
["Raccolta Segnalatore di Richiamo dei Forgialuce"] = {
1313070,
},
["Raccolta Console di Comando dei Forgialuce"] = {
1313073,
},
["Raccolta Replica della Corona del Triumvirato"] = {
1313075,
},
["Raccolta Cristallo di Argunite d'Oro"] = {
1313077,
},
["Raccolta Cristallo di Argunite di Celadon"] = {
1313079,
},
["Raccolta Cristallo di Argunite d'Ametista"] = {
1313081,
},
["Raccolta Piastrella d'Empirio Rinforzata"] = {
1313083,
},
["Raccolta Rotolo Decorativo di Fontemagica"] = {
1313085,
},
["Raccolta Anello di Mana Solare"] = {
1313087,
},
["Raccolta Stendardo Cerimoniale dei Forgialuce"] = {
1313089,
},
["Raccolta Tavolo da Lavoro di Eredath"] = {
1313091,
},
["Raccolta Cappello da Strega Ragnesco"] = {
1313159,
},
["Raccolta Secchio da Pesca delle Mele"] = {
1313172,
},
["Raccolta Jack Lanterna Urlante Illuminato"] = {
1313175,
},
["Raccolta Jack Lanterna dell'Ogre Illuminato"] = {
1313177,
},
["Raccolta Secchio delle Caramelle Pieno"] = {
1313179,
},
["Raccolta Jack Lanterna Urlante Spento"] = {
1313181,
},
["Raccolta Jack Lanterna dell'Ogre Spento"] = {
1313184,
},
["Raccolta Segni Rituali delle Frangicuore Elaborati"] = {
1313186,
},
["Raccolta Santuario delle Frangicuore Inquietante"] = {
1313188,
},
["Raccolta Cerchio di Pietra delle Frangicuore"] = {
1313190,
},
["Raccolta Stendardo delle Frangicuore"] = {
1313192,
},
["Raccolta Effige delle Frangicuore Minacciosa"] = {
1313216,
},
["Frantumatore di Pietra"] = {
1313280,
},
["Saltatrice del Sogno Autunnale"] = {
1313284,
},
["Guardiano dei Boschi Zampa Ombrosa"] = {
1313363,
},
["Raccolta Pepe Spaventapasseri"] = {
1313383,
},
["Raccolta Testa del Cavaliere Raccapricciante"] = {
1313385,
},
["Set: Completo dei Contrabbandieri di Drustvar"] = {
1313434,
},
["Set: Completo dei Contrabbandieri Marittimi"] = {
1313435,
},
["Set: Completo dei Contrabbandieri del Porto"] = {
1313436,
},
["Set: Vessillo dei Pattugliatori del Villaggio"] = {
1313437,
},
["Manciata di Dolcetti"] = {
1313454,
},
["Raccolta Animafungo dei Silfi"] = {
1313595,
},
["Set: Giubba Autunnale degli Stilisti"] = {
1313607,
},
["Set: Completo Formale degli Stilisti"] = {
1313608,
},
["Set: Giubba Marittima degli Stilisti"] = {
1313609,
},
["Set: Giubba Color Quercia degli Stilisti"] = {
1313610,
},
["Set: Giubba Grigio-Rosa degli Stilisti"] = {
1313611,
},
["Set: Giubba Color Vinaccia degli Stilisti"] = {
1313612,
},
["Raccolta Facciata del Granaio Autunnale delle Marche Occidentali"] = {
1313651,
},
["Raccolta Facciata del Granaio Primaverile delle Marche Occidentali"] = {
1313655,
},
["Raccolta Finestra Notturna di Rivoluna Vecchia"] = {
1313663,
},
["Zampalesta Fungino Portaspore"] = {
1313788,
},
["J'imothy"] = {
1313813,
},
["Rapidità di Akil'zon"] = {
1313862,
},
["Ferocia di Nalorakk"] = {
1313875,
},
["Individuatore Fedele del Carnefice"] = {
1314164,
},
["Spostapanini da Motocross Rovente 4.000"] = {
1314165,
},
["Spostapanini da Motocross Rovente 4.200"] = {
1314166,
},
["Spostapanini da Motocross Rovente 4.400"] = {
1314168,
},
["Spostapanini da Motocross Rovente 4.600"] = {
1314169,
},
["Messaggero dell'Inquisitore"] = {
1314175,
},
["Solcaterrore Cinereo"] = {
1314189,
},
["Raccolta Rovo Rampicante di Nathria"] = {
1314217,
},
["Raccolta Rovo Biforcuto di Nathria"] = {
1314219,
},
["Raccolta Radice di Rovo di Nathria Grande"] = {
1314221,
},
["Raccolta Radice di Rovo di Nathria Piccola"] = {
1314223,
},
["Raccolta Rovo Rigoglioso di Nathria"] = {
1314225,
},
["Raccolta Siepe del Boschetto di Nathria"] = {
1314227,
},
["Raccolta Pino Solitario della Foresta della Rovina"] = {
1314229,
},
["Raccolta Scultura Vegetale Sferica di Nathria"] = {
1314231,
},
["Raccolta Quercia Macchiata dal Peccato di Nathria"] = {
1314233,
},
["Raccolta Cespuglio Macchiato dal Peccato di Nathria"] = {
1314235,
},
["Raccolta Rovartiglio Bruciato dalla Luce di Nathria"] = {
1314237,
},
["Raccolta Radice Bruciata dalla Luce di Nathria"] = {
1314239,
},
["Raccolta Groviglio di Edera Macchiata dal Peccato di Nathria"] = {
1314241,
},
["Raccolta Cespuglio Punto dal Peccato di Ultimo Limo"] = {
1314243,
},
["Raccolta Bocciolo d'Animum di Ultimo Limo"] = {
1314245,
},
["Raccolta Fungomarcio di Nathria"] = {
1314247,
},
["Raccolta Rosa Pallida di Nathria"] = {
1314249,
},
["Raccolta Lamarbusto di Nathria Grande"] = {
1314251,
},
["Raccolta Crescita di Rubiradice di Nathria"] = {
1314253,
},
["Raccolta Lanterna da Muro d'Animum dei Silfi"] = {
1314361,
},
["Manto di Halazzi"] = {
1314367,
},
["Assalti del Falco"] = {
1314402,
},
["Raccolta Cespuglio d'Ombra di Torvaluna Piccolo"] = {
1314477,
},
["Raccolta Cespuglio Erboso di Valuun"] = {
1314479,
},
["Raccolta Pesafoglia del Pantano Verdeggiante"] = {
1314481,
},
["Raccolta Giglio Stella Maturo"] = {
1314483,
},
["Raccolta Faggio di Embaari"] = {
1314485,
},
["Raccolta Salice Pallido di Torvaluna"] = {
1314487,
},
["Raccolta Bocciolo Raccolto della Palude dell'Incubo"] = {
1314490,
},
["Raccolta Siepe di Karabor Ricurva"] = {
1314492,
},
["Raccolta Siepe di Karabor Elaborata"] = {
1314494,
},
["Raccolta Siepe di Karabor"] = {
1314496,
},
["Raccolta Bocciolo di Giglio d'Ombra"] = {
1314498,
},
["Raccolta Bocciolo Luminoso di Ombracupa"] = {
1314500,
},
["Raccolta Faggio di Karabor"] = {
1314502,
},
["Raccolta Salice Verdeggiante di Torvaluna"] = {
1314504,
},
["Raccolta Faggio di Calaluna"] = {
1314506,
},
["Raccolta Incudine Potenziata dall'Animum"] = {
1314605,
},
["Raccolta Santuario dei Silfi della Notte Restaurato"] = {
1314607,
},
["Raccolta Bocciolo della Lanterna dei Silfi"] = {
1314610,
},
["Raccolta Cespuglio del Boschetto Celestiale"] = {
1314612,
},
["Raccolta Stendardo da Guerra dei Vulpera"] = {
1314614,
},
["Raccolta Erbonirica Celestiale Fiorita"] = {
1314616,
},
["Raccolta Tavolo di Ramolunare dei Silfi"] = {
1314618,
},
["Raccolta Vitelunare Scintillante Piccola"] = {
1314620,
},
["Raccolta Carovana dei Vulpera di Legno"] = {
1314622,
},
["Raccolta Barricata Improvvisata del Nomade Danneggiata"] = {
1314624,
},
["Raccolta Mucchio di Foglie di Boscofauno"] = {
1314626,
},
["Raccolta Bozzolo di Ramolunare dei Silfi"] = {
1314628,
},
["Raccolta Felce di Boscofauno Lussureggiante"] = {
1314630,
},
["Raccolta Fiasca di Acqua del Nomade Deformata"] = {
1314632,
},
["Raccolta Lanterna d'Acciaio del Nomade"] = {
1314634,
},
["Raccolta Griglia per Fuoco da Campo del Nomade"] = {
1314636,
},
["Raccolta Utensili da Servizio del Nomade"] = {
1314638,
},
["Raccolta Cuscino dei Vulpera Rosso Lungo"] = {
1314640,
},
["Raccolta Cassetta della Posta dei Vulpera"] = {
1314642,
},
["Raccolta Cuscino Rotondo del Nomade"] = {
1314644,
},
["Raccolta Pergamena di Ramolunare dei Silfi"] = {
1314646,
},
["Raccolta Forgia d'Acciaio del Nomade"] = {
1314648,
},
["Raccolta Barricata Improvvisata del Nomade Fortificata"] = {
1314650,
},
["Raccolta Mortaio e Pestello del Nomade"] = {
1314652,
},
["Raccolta Scodella da Servizio con Coperchio del Nomade"] = {
1314654,
},
["Raccolta Scodella da Servizio del Nomade"] = {
1314656,
},
["Raccolta Brocca di Pietra del Nomade"] = {
1314658,
},
["Raccolta Servizio di Scodelle del Nomade"] = {
1314660,
},
["Raccolta Barricata Improvvisata del Nomade Rinforzata"] = {
1314662,
},
["Raccolta Nido di Condor Abbandonato"] = {
1314664,
},
["Raccolta Pergamena dei Vulpera Chiusa"] = {
1314666,
},
["Raccolta Lampione di Legno del Nomade"] = {
1314668,
},
["Raccolta Fiasca di Acqua del Nomade Consumata"] = {
1314670,
},
["Raccolta Fiasca di Acqua del Nomade"] = {
1314672,
},
["Raccolta Tavolo di Legno del Nomade"] = {
1314674,
},
["Raccolta Urna di Pietra del Nomade"] = {
1314676,
},
["Raccolta Servizio da Rinfresco del Nomade"] = {
1314678,
},
["Raccolta Cuscino dei Vulpera Blu"] = {
1314680,
},
["Raccolta Cuscino dei Vulpera Nero"] = {
1314682,
},
["Raccolta Arboscello Semestellare"] = {
1314684,
},
["Raccolta Semebrado Dormiente"] = {
1314686,
},
["Raccolta Carovana dei Vulpera Adornata"] = {
1314688,
},
["Raccolta Semebrado Sospeso"] = {
1314690,
},
["Set: Completo Leggendario di Rexxar"] = {
1314712,
},
["Viandante Benedetto dai Loa"] = {
1314715,
},
["Raccolta Incudine del Fabbro della Carovana"] = {
1314719,
},
["Raccolta Varco di Ramolunare dei Silfi"] = {
1314725,
},
["Raccolta Albero di Boscofauno Pendente"] = {
1314730,
},
["Raccolta Edera di Boscofauno Sospesa"] = {
1314732,
},
["Raccolta Ramolunare Celestiale Lussureggiante"] = {
1314734,
},
["Raccolta Orchidea Celestiale Pendente"] = {
1314736,
},
["Raccolta Cerchio di Animafunghi dei Silfi"] = {
1314738,
},
["Armamenti dei Loa"] = {
1314756,
},
["Raccolta Tomo del Mare"] = {
1314786,
},
["Raccolta Origine della Mano d'Argento"] = {
1314796,
},
["Raccolta Breve Storia dei Titani"] = {
1314801,
},
["Set: Costume da Wight dell'Infestatore Silvano"] = {
1314836,
},
["Set: Costume da Wight del Calcaghiacci"] = {
1314839,
},
["Set: Costume da Wight Bruciante"] = {
1314840,
},
["Set: Costume da Wight dello Spettro Ghiacciato"] = {
1314841,
},
["Manifestazione Maledetta"] = {
1315041,
},
["Pellegrama dell'Orso"] = {
1315082,
},
["Occhio della Lince"] = {
1315084,
},
["Raccolta Mazzo di Trifogli di Nagrand"] = {
1315126,
},
["Raccolta Grano Selvatico di Nagrand"] = {
1315128,
},
["Raccolta Albero Sentinella Giovane"] = {
1315131,
},
["Raccolta Albero Sentinella di Altomaglio"] = {
1315133,
},
["Raccolta Albero Sentinella Errante"] = {
1315135,
},
["Raccolta Quercia di Legnospirito Matura"] = {
1315137,
},
["Raccolta Ceppo di Quercia di Legnospirito"] = {
1315139,
},
["Raccolta Radice dell'Albero Sentinella"] = {
1315141,
},
["Raccolta Albero Sentinella di Pietrarotta"] = {
1315143,
},
["Raccolta Giglio di Kalandrios"] = {
1315145,
},
["Raccolta Pianta con Baccelli di Aborius"] = {
1315147,
},
["Raccolta Roccia Coperta di Muschio di Gordag"] = {
1315149,
},
["Raccolta Edera a Cuore di Nagrand"] = {
1315151,
},
["Raccolta Albero Sentinella di Canto Celeste"] = {
1315153,
},
["Raccolta Zolla d'Erba di Incineratus"] = {
1315155,
},
["Libram della Matriarca"] = {
1315208,
},
["Ali della Matriarca"] = {
1315209,
},
["Raccolta Sottobosco di Verdeterno"] = {
1315337,
},
["Zyg'ee"] = {
1315373,
},
["Secchio da Pesca delle Mele"] = {
1315433,
},
["Cappello da Strega Ragnesco"] = {
1315440,
},
["Raccolta Piranha Importato Misterioso"] = {
1315492,
},
["Raccolta Statua \"Orgoglio di Roccavento\""] = {
1315529,
},
["Raccolta Murloc di Peluche Adorato"] = {
1315668,
},
["Raccolta Lontruk di Peluche Adorata"] = {
1315670,
},
["Raccolta Lontruuuuuuk di Peluche Adorata"] = {
1315672,
},
["Raccolta Anatra Portafortuna di Peluche di Lillistrasza"] = {
1315674,
},
["Raccolta Bambola di Peluche Adorata"] = {
1315676,
},
["Anatra Portafortuna di Peluche di Lillistrasza"] = {
1315691,
},
["Lontruk di Peluche Adorata"] = {
1315719,
},
["Lontruuuuuuk di Peluche Adorata"] = {
1315728,
},
["Murloc di Peluche Adorato"] = {
1315766,
},
["Raccolta Quadro \"La Gnomonda\""] = {
1315776,
},
["Raccolta Griglia a Fuoco Vivo degli Amani"] = {
1315975,
},
["Raccolta Candela del Maleficio degli Amani"] = {
1315977,
},
["Raccolta Murale degli Amani Antico"] = {
1315979,
},
["Raccolta Candeliere Corroso degli Amani"] = {
1315982,
},
["Raccolta Canoa Zannuta degli Amani"] = {
1315984,
},
["Raccolta Bottiglia di Melma di Boralus"] = {
1316040,
},
["Trasformazione del Famiglio di Rexxar"] = {
1316093,
},
["Moneta per i Rifornimenti di Valdrakken"] = {
1316100,
},
["Raccolta Placca Segnavia dei Kyrian"] = {
1316161,
},
["Raccolta Edera Cremisi Ricurva"] = {
1316163,
},
["Raccolta Radice Cremisi Contorta"] = {
1316165,
},
["Raccolta Formazione di Cappaluce di Drustvar"] = {
1316167,
},
["Raccolta Ceppo di Quercia Cremisi Corto"] = {
1316169,
},
["Raccolta Erbaccia Sepolcrale Avvizzita"] = {
1316171,
},
["Raccolta Mensola Fungina di Drustvar"] = {
1316173,
},
["Raccolta Pino del Passo Montano Vincolato dalla Neve"] = {
1316175,
},
["Raccolta Stregafelce Lussureggiante di Drustvar"] = {
1316177,
},
["Raccolta Quercia Cremisi Avvizzita"] = {
1316179,
},
["Raccolta Quercia Cremisi Slanciata"] = {
1316181,
},
["Raccolta Quercia Scarlatta di Drustvar"] = {
1316183,
},
["Raccolta Legnospino Scarlatto di Drustvar"] = {
1316185,
},
["Raccolta Ceppo di Quercia di Drustvar Corto"] = {
1316187,
},
["Raccolta Chiazza di Foglie di Drustvar"] = {
1316189,
},
["Raccolta Mucchio di Foglie di Drustvar"] = {
1316191,
},
["Raccolta Barile di Legnosseo Aperto"] = {
1316193,
},
["Raccolta Spuntone Ossificato dei Maldraxxi"] = {
1316195,
},
["Raccolta Sedia di Legnosseo con Schienale"] = {
1316197,
},
["Raccolta Cristallo d'Animum dei Maldraxxi"] = {
1316199,
},
["Raccolta Reticolo Protettivo dei Maldraxxi"] = {
1316201,
},
["Raccolta Cranio di Bestia Cornuta dei Maldraxxi"] = {
1316203,
},
["Raccolta Biblioteca Levitante dei Lich"] = {
1316205,
},
["Raccolta Pergamena Sospesa dei Lich"] = {
1316207,
},
["Raccolta Loto Elisio Lussureggiante"] = {
1316209,
},
["Raccolta Loto a Cuore Elisio"] = {
1316211,
},
["Raccolta Fiorcorona Elisio Verdeggiante"] = {
1316213,
},
["Raccolta Palustrerba Elisia Diradata"] = {
1316215,
},
["Raccolta Piumaceleste Elisia Scompigliata"] = {
1316217,
},
["Raccolta Cespuglio Elisio Scompigliato"] = {
1316219,
},
["Raccolta Celestedera Elisia Appesa"] = {
1316221,
},
["Raccolta Cespuglio di Campanule Elisie Lussureggiante"] = {
1316223,
},
["Raccolta Fiore a Bulbo Elisio"] = {
1316225,
},
["Raccolta Giglio Elisio Lussureggiante"] = {
1316227,
},
["Raccolta Salice Elisio Scompigliato"] = {
1316229,
},
["Raccolta Fiorspirale Elisio Alato"] = {
1316231,
},
["Raccolta Ninfea Elisia Radiosa"] = {
1316233,
},
["Raccolta Erba Elisia Scompigliata"] = {
1316235,
},
["Raccolta Fronda Celeste Elisia"] = {
1316237,
},
["Raccolta Forno dei Kyrian Potenziato dall'Animum"] = {
1316239,
},
["Raccolta Drappi dei Kyrian Stretti"] = {
1316241,
},
["Raccolta Effige dell'Assistente dei Kyrian"] = {
1316243,
},
["Raccolta Segnavia dei Kyrian"] = {
1316245,
},
["Raccolta Reliquiario Runico dei Kyrian"] = {
1316247,
},
["Raccolta Stendardo Cerimoniale dei Kyrian"] = {
1316249,
},
["Raccolta Piattaforma di Vetro Adornata dei Kyrian"] = {
1316251,
},
["Raccolta Scaffale Alchemico dei Venthyr"] = {
1316253,
},
["Raccolta Vasetto d'Animum del Confessore"] = {
1316255,
},
["Raccolta Libreria ad Arco di Oblio del Peccato"] = {
1316257,
},
["Raccolta Forca del Peccatore"] = {
1316259,
},
["Raccolta Prigione del Peccatore di Revendreth"] = {
1316261,
},
["Raccolta Finestra di Nathria"] = {
1316263,
},
["Raccolta Recinzione dei Venthyr"] = {
1316265,
},
["Raccolta Palo per Recinzione dei Venthyr"] = {
1316267,
},
["Raccolta Tavolo da Cena di Oblio del Peccato"] = {
1316269,
},
["Raccolta Finestra di Lidoscuro Piccola"] = {
1316271,
},
["Raccolta Pozza di Lava d'Ossidiana"] = {
1316298,
},
["Raccolta Totem Urlante dei Pinnavento"] = {
1316532,
},
["Raccolta Candillusioni di Ayada"] = {
1316562,
},
["Raccolta Pozza del Giudizio delle Custodi"] = {
1316572,
},
["Raccolta Mortaio e Pestello d'Onice dello Sperimentatore"] = {
1316633,
},
["Raccolta Casse di Rifornimenti della Lega degli Esploratori"] = {
1316635,
},
["Raccolta Globo della Lega degli Esploratori"] = {
1316637,
},
["Raccolta Lenti da Ispezione della Lega degli Esploratori"] = {
1316639,
},
["Raccolta Corda Arrotolata della Lega degli Esploratori"] = {
1316641,
},
["Raccolta Borraccia della Lega degli Esploratori"] = {
1316643,
},
["Raccolta Carte Distribuite del Raduno dei Goblin"] = {
1316645,
},
["Raccolta Mazzo da Gioco del Raduno dei Goblin"] = {
1316648,
},
["Raccolta Set di Dadi di Goblin e Grumyan"] = {
1316650,
},
["Raccolta Dado a Quattro Facce di Goblin e Grumyan"] = {
1316652,
},
["Raccolta Cestino di Rifornimenti del Cartello Vuoto"] = {
1316654,
},
["Raccolta Emblema di Scudo Illuminato di Cavafonda"] = {
1316656,
},
["Raccolta Lanterna con Luce di Candela a Levitazione di Suramar"] = {
1316658,
},
["Raccolta Vaso di Fiori d'Arciluce di Suramar"] = {
1316660,
},
["Raccolta Piatto del Banchetto di Suramar"] = {
1316662,
},
["Raccolta Tavola da Ricerca dell'Archivista"] = {
1316664,
},
["Raccolta Statua della Tenacia del Bosco dei Sogni"] = {
1316666,
},
["Raccolta Statua della Ferocia del Bosco dei Sogni"] = {
1316668,
},
["Raccolta Statua dell'Equilibrio del Bosco dei Sogni"] = {
1316670,
},
["Raccolta Statua della Ricrescita del Bosco dei Sogni"] = {
1316672,
},
["Raccolta Candeliere dei Kraken dei Sacraonda"] = {
1316674,
},
["Raccolta Gran Lampadario di Dalaran"] = {
1317203,
},
["Raccolta Pacco Premium, Spedizione Pagata"] = {
1317210,
},
["Armamento Venerato dei Loa"] = {
1317337,
},
["Raccolta Runa del Vilfuoco del Clan Torvaluna"] = {
1317453,
},
["Raccolta Runa della Stella Oscura del Clan Torvaluna"] = {
1317455,
},
["Raccolta Lampione della Cittadella del Crepuscolo"] = {
1317495,
},
["Raccolta Cerchio Runico del Cacciatore di Maghi Azzurro"] = {
1317510,
},
["Ascesa Maledetta dal Veleno"] = {
1317582,
},
["Raccolta Cassa del Tesoro Classica"] = {
1317682,
},
["Raccolta Fontana Zen di Pandaria"] = {
1317689,
},
["Raccolta Tavolo da Lavoro Incantato di Ayada"] = {
1317701,
},
["Raccolta Arco Rituale di Embaari"] = {
1317707,
},
["Frammento dell'Anima Eroico"] = {
1318437,
},
["Raccolta Canonica di Ondacupa Infestata"] = {
1318594,
},
["Set: Abiti Comuni di Velluto del Viaggiatore"] = {
1319346,
},
["Set: Abiti Comuni di Carbone del Viaggiatore"] = {
1319347,
},
["Set: Abiti Comuni di Lino dell'Abitante"] = {
1319349,
},
["Set: Abiti Comuni di Lana dell'Abitante"] = {
1319350,
},
["Set: Collezione di Mantelli Colorati del Viaggiatore"] = {
1319448,
},
["Set: Collezione di Maschere della Strega dei Boschi Maledetta"] = {
1319449,
},
["Set: Copricapi Letterari da Nobile"] = {
1319450,
},
["Chiave degli Amani Arcaica"] = {
1319902,
},
["Raccolta Pianta Carnivora di Zuldazar"] = {
1320032,
},
["Raccolta Pianta Trappola di Zuldazar"] = {
1320034,
},
["Raccolta Palma a Ventaglio Benedetta dai Loa"] = {
1320036,
},
["Raccolta Esplosione di Boccioli di Zuldazar"] = {
1320038,
},
["Raccolta Viticcio Predatore di Zuldazar"] = {
1320040,
},
["Raccolta Stendardo di Edera di Zuldazar"] = {
1320042,
},
["Raccolta Radiviticcio a Spirale di Zuldazar"] = {
1320044,
},
["Raccolta Radiviticcio Ghermitore di Zuldazar"] = {
1320046,
},
["Raccolta Muschio Murale degli Zanchuli"] = {
1320048,
},
["Raccolta Palma di Zuldazar in Fiore"] = {
1320053,
},
["Raccolta Palma di Pa'ku"] = {
1320055,
},
["Raccolta Sbocciacresta di Zuldazar"] = {
1320057,
},
["Raccolta Albero con Corona di Spine di Zuldazar"] = {
1320059,
},
["Raccolta Assortimento di Sbocciaterra di Zuldazar"] = {
1320061,
},
["Buono della Singolarità"] = {
1320729,
},
["Stegodonte Antico Sintonizzato"] = {
1320798,
},
["Stegodonte Antico Crepitante"] = {
1320801,
},
["Stegodonte della Giungla Roboante"] = {
1320802,
},
["Stegodonte Primordiale Tonante"] = {
1320803,
},
["Piuma Spirituale di Kinduru"] = {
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
["Fiocco da Lancio"] = {
1320966,
},
["Amicuccio di Neve"] = {
1320982,
},
["Bastoncino di Zucchero Alimentato a Pini di Inverrrgl"] = {
1321944,
},
["Raccolta Ornamento di Mezzanotte"] = {
1322033,
},
["Raccolta Letto della Baita Accogliente"] = {
1322035,
},
["Raccolta Boccale della Baita Accogliente"] = {
1322105,
},
["Raccolta Camino della Baita Accogliente"] = {
1322118,
},
["Raccolta Cuccia della Baita Accogliente"] = {
1322121,
},
["Raccolta Sofà della Baita Accogliente"] = {
1322123,
},
["Raccolta Calza della Baita Accogliente"] = {
1322125,
},
["Raccolta Stringa di Luci Gialle della Baita Accogliente"] = {
1322127,
},
["Raccolta Tenda della Baita Accogliente"] = {
1322129,
},
["Raccolta Vasca Riscaldata del Gelo dell'Inverno"] = {
1322132,
},
["Raccolta Trono del Gelo dell'Inverno"] = {
1322134,
},
["Raccolta Frammento di Ghiaccio Piccolo del Gelo dell'Inverno"] = {
1322136,
},
["Raccolta Frammento di Ghiaccio Grande del Gelo dell'Inverno"] = {
1322138,
},
["Raccolta Pezzo di Frammento di Ghiaccio del Gelo dell'Inverno"] = {
1322141,
},
["Raccolta Pupazzo di Neve del Gelo dell'Inverno"] = {
1322144,
},
["Raccolta Albero Coperto di Neve del Gelo dell'Inverno"] = {
1322146,
},
["Raccolta Finestra Diurna della Baita Accogliente"] = {
1322148,
},
["Raccolta Finestra Notturna della Baita Accogliente"] = {
1322150,
},
["Raccolta Stringa di Luci Bianche della Baita Accogliente"] = {
1322726,
},
["Raccolta Stringa di Luci Blu della Baita Accogliente"] = {
1322728,
},
["Markeet dell'Infinito"] = {
1323203,
},
["Raccolta Scale di Legno a Spirale Opposta"] = {
1323264,
},
["Raccolta Tende Legate a Sinistra Eleganti"] = {
1323279,
},
["Raccolta Cannone della Crociata Scarlatta"] = {
1324010,
},
["Raccolta Scudo della Crociata Scarlatta"] = {
1324012,
},
["Raccolta Tenda di Comando della Crociata d'Argento"] = {
1324018,
},
["Raccolta Stendardo della Crociata Scarlatta"] = {
1324023,
},
["Raccolta Altare della Cattedrale Scarlatta"] = {
1324025,
},
["Raccolta Incudine Intagliata dei Tuskarr"] = {
1324027,
},
["Raccolta Tenda da Campo della Crociata d'Argento"] = {
1324029,
},
["Raccolta Mucchio di Libri di Karazhan"] = {
1324032,
},
["Raccolta Sfondo di Romulo e Julianne"] = {
1324037,
},
["Raccolta Sfondo di Cappuccetto Rosso"] = {
1324039,
},
["Raccolta Sfondo dei Viaggi di Dorothee"] = {
1324044,
},
["Raccolta Replica dell'Antico di Pietra"] = {
1324053,
},
["Raccolta Statua del Montone Ammun'ari"] = {
1324065,
},
["Raccolta Statua del Falco Rajh'ari"] = {
1324067,
},
["Raccolta Statua dello Sciacallo Anub'ari"] = {
1324095,
},
["Raccolta Fontana della Piramide di Ramkahen"] = {
1324104,
},
["Raccolta Fonte del Pescatore Pinnavitrea"] = {
1324111,
},
["Raccolta Fontana del Loto dei Jinyu"] = {
1324113,
},
["Raccolta Cassetta Postale dei Jinyu"] = {
1324115,
},
["Raccolta Rampicaluce a Bolla dei Pinnavitrea"] = {
1324119,
},
["Raccolta Cassa del Tesoro Azsh'ari"] = {
1324133,
},
["Raccolta Culla per Uova di Drago di Valdrakken"] = {
1324141,
},
["Raccolta Uovo di Drago di Bronzo Decorativo"] = {
1324146,
},
["Raccolta Uovo di Drago Nero Decorativo"] = {
1324151,
},
["Raccolta Uovo di Drago Verde Decorativo"] = {
1324153,
},
["Raccolta Uovo di Drago Rosso Decorativo"] = {
1324155,
},
["Raccolta Uovo di Drago Blu Decorativo"] = {
1324157,
},
["Raccolta Piatto da Servizio del Palazzo Eterno"] = {
1324159,
},
["Raccolta Pilastro della Biblioteca del Palazzo Eterno"] = {
1324161,
},
["Raccolta Lampione di Nazjatar di Coralrovo"] = {
1324163,
},
["Raccolta Manichino d'Allenamento dell'Aspirante Kyrian"] = {
1324167,
},
["Raccolta Arco del Necrosignore di Maldraxxus"] = {
1324170,
},
["Raccolta Fonte dei Silfi della Notte Runica"] = {
1324172,
},
["Raccolta Lampione dei Venthyr Infuso d'Animum"] = {
1324174,
},
["Raccolta Arco di Passaggio di Valdrakken"] = {
1324178,
},
["Raccolta Arco di Vetro dei Giardini dell'Unità"] = {
1324182,
},
["Raccolta Candeliere di Marluce"] = {
1324377,
},
["Raccolta Sfregio Malefico delle Frangicuore"] = {
1324519,
},
["Raccolta Marchio Runico Intagliato dai Drust"] = {
1324521,
},
["Raccolta Pilastro Runico Intagliato dai Drust"] = {
1324523,
},
["Raccolta Effige di Vimini delle Frangicuore"] = {
1324525,
},
["Raccolta Mascherone di Rame Sinistro del Saggio delle Maree"] = {
1324527,
},
["Raccolta Mascherone di Rame Destro del Saggio delle Maree"] = {
1324529,
},
["Raccolta Marchi Malefici delle Frangicuore"] = {
1324532,
},
["Raccolta Incisioni Malefiche delle Frangicuore"] = {
1324534,
},
["Raccolta Anello di Pietra Runica delle Frangicuore"] = {
1324536,
},
["Raccolta Ceraluce delle Frangicuore"] = {
1324706,
},
["Raccolta Acchiappamali delle Frangicuore"] = {
1324709,
},
["Collect Gift Bow"] = {
1324804,
},
["Raccolta Filo di Luci di Grande Inverno"] = {
1324808,
},
["Raccolta Filo Lungo di Luci di Grande Inverno"] = {
1324813,
},
["Raccolta Regalo di Grande Inverno Bianco Grande"] = {
1324817,
},
["Raccolta Calze Ricucite di Grande Inverno"] = {
1324823,
},
["Raccolta Bastoncino di Zucchero Piccolo"] = {
1324828,
},
["Raccolta Regalo di Grande Inverno Verde Piccolo"] = {
1324831,
},
["Raccolta Regalo di Grande Inverno Rosso Grande"] = {
1324833,
},
["Raccolta Regalo Incartato Rosso Dorato"] = {
1324835,
},
["Raccolta Regalo di Grande Inverno Rosso Piccolo"] = {
1324839,
},
["Raccolta Regalo Incartato Verde Piccolo"] = {
1324843,
},
["Raccolta Tende da Teatro dell'Ammiragliato"] = {
1324845,
},
["Raccolta Tende da Teatro Gloriose"] = {
1324847,
},
["Raccolta Tende da Teatro Regali"] = {
1324849,
},
["Raccolta Tende da Teatro Improvvisate"] = {
1324851,
},
["Raccolta Tende da Teatro Leggere"] = {
1324853,
},
["Raccolta Tende da Teatro Studentesche"] = {
1324855,
},
["Raccolta Tende da Teatro Tradizionali"] = {
1324857,
},
["Raccolta Tende da Teatro Striate"] = {
1324859,
},
["Raccolta Tende da Teatro Rovinate"] = {
1324861,
},
["Raccolta Tende da Teatro Logore"] = {
1324863,
},
["Raccolta Palo per Corda a Bastoncino di Zucchero"] = {
1324866,
},
["Raccolta Cordone a Bastoncino di Zucchero"] = {
1324872,
},
["Raccolta Calze Striate di Grande Inverno"] = {
1324874,
},
["Raccolta Slitta Invernale Adornata"] = {
1324880,
},
["Raccolta Ghirlanda di Grande Inverno"] = {
1324882,
},
["Raccolta Regalo Incartato Nero Dorato"] = {
1324885,
},
["Raccolta Pacco Dono Nero Dorato"] = {
1324893,
},
["Raccolta Fiocco per Regalo Viola"] = {
1324901,
},
["Raccolta Vischio di Grande Inverno"] = {
1324907,
},
["Set: Kit del Cacciatore Nomade"] = {
1325206,
},
["Raptor Scheletrico Rianimato"] = {
1325226,
},
["Pozione della Barriera"] = {
1326214,
},
["Raccolta Candela Rossa Festiva"] = {
1326321,
},
["Set: Tuta Rossa e Greench"] = {
1326630,
},
["Raccolta Specchio Maledetto del Cantastorie"] = {
1326829,
},
["Raccolta Specchio del Cantastorie"] = {
1326834,
},
["Raccolta Specchio Spettrale"] = {
1326838,
},
["Raccolta Specchio Insanguinato"] = {
1326842,
},
["Raccolta Specchio Stregato"] = {
1326844,
},
["Raccolta Specchio Fatato"] = {
1326846,
},
["Raccolta Pepe Piumaregale"] = {
1326956,
},
["Piccolo Tomo Maledetto"] = {
1327156,
},
["Impeto di Saggezza Narrativa"] = {
1327239,
},
["Raccolta Rifugio a Baita Gelido"] = {
1328437,
},
["Raccolta Rifugio a Baita Accogliente"] = {
1328439,
},
["Raccolta Avamposto dei Forgialuce di Roccavento"] = {
1329323,
},
["Set: Armatura d'Argento Brutale"] = {
1329374,
},
["Set: Armatura d'Oro Brutale"] = {
1329391,
},
["Set: Armatura di Ferro Brutale"] = {
1329413,
},
["Set: Armatura d'Acciaio Brutale"] = {
1329423,
},
["Raccolta Statuetta di Reietto in Cartone"] = {
1309251,
},
["Raccolta Statuetta di Umano in Cartone"] = {
1309253,
},
["Raccolta Stanza Full_Layout_HalloweenManor_Prefab_L01"] = {
1316945,
},
["Raccolta Tavolo Maestoso di Ondacupa"] = {
1317615,
},
["Raccolta Tavolo d'Appoggio di Ondacupa"] = {
1317618,
},
["Raccolta Sedia da Tavolo di Ondacupa"] = {
1317620,
},
["Raccolta Divano di Ondacupa"] = {
1317626,
},
["Raccolta Tappeto Piccolo di Ondacupa"] = {
1317628,
},
["Raccolta Tappeto di Ondacupa"] = {
1317630,
},
["Raccolta Tavolino da Salotto di Ondacupa"] = {
1317632,
},
["Raccolta Pianoforte a Coda di Ondacupa"] = {
1317634,
},
["Raccolta Tentacolo di Ondacupa"] = {
1317640,
},
["Raccolta Ancora da Tavolo di Ondacupa"] = {
1317642,
},
["Raccolta Candele Incantate di Ondacupa"] = {
1317644,
},
["Raccolta Lampadario di Ondacupa"] = {
1317646,
},
["Raccolta Candeliere di Ondacupa"] = {
1317650,
},
["Raccolta Candelabro di Ondacupa"] = {
1317653,
},
["Raccolta Libreria di Ondacupa"] = {
1317655,
},
["Raccolta Botola da Pavimento di Ondacupa"] = {
1317657,
},
["Raccolta Candela Incantata Alta di Ondacupa"] = {
1317660,
},
["Raccolta Candela Incantata di Ondacupa"] = {
1317665,
},
["Raccolta Candela Incantata Piccola di Ondacupa"] = {
1317668,
},
["Raccolta Finestra di Ondacupa Notturna"] = {
1318784,
},
["Raccolta Finestra di Ondacupa Diurna"] = {
1318786,
},
["Raccolta Pozzo Ventoso"] = {
1282233,
},
["Raccolta Campane del Vento del Plasmatore di Venti"] = {
1282234,
},
["Raccolta Stendardo degli Shen'dorei"] = {
1282235,
},
["Raccolta Drappeggio di Zephras"] = {
1282236,
},
["Raccolta Cuscino degli Shen'dorei Fatto a Mano"] = {
1283496,
},
["Granchio Eremita dei Tuskarr"] = {
1293028,
},
["Runa del Potenziamento Consacrata alle Maree"] = {
1295329,
},
["Palanchino del Sire"] = {
1266982,
},
["Set: Abbigliamento da Esterno dell'Avventuriero Veterano"] = {
1306128,
},
["Tenda per la Pesca nel Ghiaccio dei Tuskarr"] = {
1295126,
},
["Mignolo"] = {
1297823,
},
["Dama Scarlatta"] = {
1267077,
},
["Delta"] = {
1295658,
},
["Falco delle Guglie d'Ombra"] = {
1299156,
},
["Set: Abiti del Magistro Shen'dorei"] = {
1289402,
},
["Set: Abiti del Pacificatore Shen'dorei"] = {
1289407,
},
["Set: Abiti dello Scrutacieli Shen'dorei"] = {
1289417,
},
["Set: Abiti dello Zelota Al'aketh"] = {
1289419,
},
["Compagno Leale dell'Avventuriero Veterano"] = {
1309376,
},
["Malizia Nera"] = {
1311627,
},
["Pozzo Ventoso degli Shen'dorei"] = {
1309196,
},
["Raccolta Fossa Infuocata dei Tuskarr"] = {
1309118,
},
["Raccolta Griglia a Sospensione dei Tuskarr"] = {
1309123,
},
["Raccolta Rastrelliera per Equipaggiamento da Pesca dei Tuskarr"] = {
1309127,
},
["Fierartiglio Ceruleo"] = {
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
["Raccolta Forziere Sfuggente"] = {
1317813,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
