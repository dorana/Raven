local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "itIT" then return end

local spells = {
["Essenza Dirottata"] = {
387943,
387982,
387997,
388029,
388198,
388202,
397431,
},
["Lancio Orso"] = {
387944,
},
["[PH] Wind Proto-Drake"] = {
387948,
},
["Scudo Celestiale"] = {
387955,
},
["Lancio Missile Orso"] = {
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
["Rigorosità Celestiale"] = {
387970,
},
["Insegnamenti dei Satiri"] = {
387972,
},
["Attivazione Scala Veicolo"] = {
387978,
},
["Trasporto Cucciolo"] = {
387980,
},
["Jump to Center [DNT]"] = {
387981,
},
["Luce Interminabile"] = {
387998,
394709,
1271221,
},
["Assalti Massacranti"] = {
388004,
393931,
},
["Salvatore Lucente"] = {
388005,
},
["Avenging Wrath: Might (NYI)"] = {
388006,
},
["Difese Dissolte"] = {
388016,
},
["Rimozione Cavalcatura Taivan"] = {
388021,
},
["Antichi Insegnamenti"] = {
388023,
388024,
388025,
},
["Insegnamenti di Giadafulgida"] = {
388026,
467293,
},
["Solo Sopravvissuto"] = {
388039,
},
["Gufo Sentinella"] = {
388045,
},
["[DNT] Waiting for High Five"] = {
388050,
},
["Time Punch: Force Normal [DNT]"] = {
388051,
395734,
},
["Paramenti di Telazzurra"] = {
388055,
388061,
388064,
393768,
393987,
},
["Percezione della Sentinella"] = {
388056,
393774,
},
["Scappa Fuocotroccolo Scappa!"] = {
388062,
},
["Runa della Cripta"] = {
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
["Set: Vestiti di Valdrakken Cremisi"] = {
388075,
},
["Set: Vestiti di Valdrakken Azzurri"] = {
388076,
},
["Set: Vestiti di Valdrakken Neri"] = {
388077,
},
["Ring Out Bubble"] = {
388078,
388087,
388120,
},
["Set: Vestiti di Valdrakken Verdi"] = {
388079,
},
["Set: Vestiti di Valdrakken di Bronzo"] = {
388080,
},
["Jump to Platform [DNT]"] = {
388082,
},
["Scudo Glaciale"] = {
388084,
},
["Mordicchio Magico"] = {
388085,
},
["Proto-Draghetto Cremisi"] = {
388086,
},
["Stendardo dei Draghi Rossi"] = {
388088,
},
["Stendardo dei Draghi Neri"] = {
388089,
},
["Stendardo dei Draghi Blu"] = {
388090,
},
["Stendardo dei Draghi di Bronzo"] = {
388091,
},
["Stendardo dei Draghi Verdi"] = {
388092,
},
["[DNT] Centaur Spirits RP Visual"] = {
388093,
},
["Vento Distruttivo"] = {
388100,
388101,
},
["[DNT] Out of Bounds - Safe"] = {
388102,
},
["Rituale della Dissacrazione"] = {
388104,
389029,
395680,
},
["[DNT] Gravelord Area Trigger"] = {
388105,
},
["Sfregio dell'Anima"] = {
388106,
390181,
},
["Cuore di Vilfuoco"] = {
388109,
},
["Miseria nella Sconfitta"] = {
388110,
391369,
},
["A Qualunque Costo"] = {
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
["Conosci il Tuo Nemico"] = {
388118,
},
["Sguardo dell'Osservatore del Cielo"] = {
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
["Roccia Scivolosa"] = {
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
["Storia Successiva di Tarjin"] = {
388161,
},
["Evocazione: Colossale Drosp'ranka"] = {
388162,
},
["[DNT] Hold SOUP"] = {
388164,
},
["Reliquia dei Centauri Maruuk"] = {
388165,
388169,
},
["Manufatto della Spedizione delle Scaglie di Drago"] = {
388166,
388170,
},
["Manufatto dei Tuskarr di Iskaara"] = {
388167,
388171,
},
["Reliquia dell'Accordo di Valdrakken"] = {
388168,
388172,
},
["Sblocco Volo Draconico"] = {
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
["Esplosione della Cripta"] = {
388180,
},
["Trascinamento Vetraculeo"] = {
388181,
},
["Scudoscheggia"] = {
388185,
388192,
},
["[DNT] Summon Pet Musken - Stablemaster"] = {
388186,
},
["Apprendimento Talenti Volo Draconico"] = {
388187,
},
["Calcio allo Scarabeo di Montagna"] = {
388188,
},
["Administer Medicine Gossip Cast [DNT]"] = {
388189,
},
["[DNT] Kid Eat SOUP"] = {
388190,
},
["Urto di Giadafulgida"] = {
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
["Dono dei Celestiali"] = {
388212,
},
["Sovraccarico Deposito Elementale"] = {
388213,
},
["Cespuglio d'Occultamento"] = {
388214,
401524,
},
["Trasporto Asce"] = {
388217,
},
["Aggregazione Calmante"] = {
388218,
388219,
388220,
},
["Aura Tracciamento Scarabeo"] = {
388221,
},
["Palla di Neve Gigante"] = {
388225,
},
["Summon Emberthal [DNT]"] = {
388226,
388227,
403554,
407450,
},
["Manichino d'Allenamento dei Tuskarr"] = {
388229,
},
["Energizzazione Vexamus"] = {
388230,
388462,
},
["Usura e Rovina"] = {
388231,
},
["Tablet 1 Ghosts Killed Ping Summons [DNT]"] = {
388232,
},
["Esplosione Girocottero"] = {
388233,
},
["Dummy Copy 01"] = {
388234,
},
["Dummy Copy 02"] = {
388236,
},
["Felice e Sano"] = {
388237,
},
["Channel: Storm Eagle Drain Life [DNT]"] = {
388238,
},
["Anguilla Testadrago"] = {
388240,
},
["Vipera di Mare Affumicata"] = {
388241,
},
["Indigestione..."] = {
388244,
},
["Apparizione Trasportatore Tarasek"] = {
388246,
},
["Frammento in Mano"] = {
388247,
},
["Punta dell'Arpione di Serevite Scheggiato"] = {
388249,
},
["Corda dell'Arpione di Fibre Marine"] = {
388250,
},
["Corda dell'Arpione di Fibre Marine Intrecciate"] = {
388251,
},
["Pesi per Rete di Draconium"] = {
388252,
},
["Pesi per Rete di Draconium Densa"] = {
388253,
},
["Nodo di Imbu"] = {
388254,
},
["Nodo Doppio di Imbu"] = {
388255,
},
["[DNT] Whelp Sauna"] = {
388256,
},
["Set: Armature di Cuoio del Mercante Tuskarr"] = {
388257,
},
["Pentolone di Zuppa da Viaggio dei Tuskarr"] = {
388258,
},
["Follia del Pescatore"] = {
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
["Testa di Pesce Gommosa"] = {
388261,
},
["Poltrona a Sacco Coperta di Blu"] = {
388262,
},
["Slitta di Iskaara"] = {
388263,
},
["Casse Magiche delle Isole dei Draghi"] = {
388264,
},
["Tesori sepolti e indizi per trovarli"] = {
388265,
},
["Send Event - Bellocq"] = {
388266,
},
["Attrezzi per Rilevamenti di Seconda Mano"] = {
388267,
},
["Scarabeo Saltatore Nero"] = {
388268,
},
["Messaggio Vincolato Magicamente"] = {
388270,
},
["Baluardo di Nefarian"] = {
388271,
},
["\"Dolcetto\" dei Gorloc"] = {
388730,
},
["Zaini da Esploratore della Spedizione Perduti"] = {
388272,
},
["Vendetta di Nefarian"] = {
388273,
},
["Estrazione: Fuoco Risvegliato"] = {
388274,
},
["Bussola del Trovavie"] = {
388275,
},
["Spedizione di Catalogazione"] = {
388276,
},
["Esploratore Intrepido"] = {
388278,
},
["Badile della Spedizione Robusto"] = {
388279,
},
["Estrazione: Gelo Risvegliato"] = {
388280,
},
["Estrazione: Terra Risvegliata"] = {
388281,
},
["Estrazione: Aria Risvegliata"] = {
388282,
},
["Evocazione: Lingotto"] = {
388286,
388287,
},
["Test - Burning Chain"] = {
388289,
},
["[DND] Attempted to Reclaim Supplies"] = {
388298,
},
["Scarica Furente"] = {
388302,
388306,
388309,
},
["Reliquie dei Titani"] = {
388303,
},
["Calpestamento Congelato"] = {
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
["Taivan in Movimento"] = {
388315,
},
["Accendifiamma"] = {
388319,
},
["Aiuto di Kalecgos"] = {
388320,
394760,
396403,
},
["Guglie Infrante"] = {
388321,
388333,
},
["Evocazione: Immagine Speculare di Kalecgos"] = {
388322,
},
["Keep Leather Ball Handy [DND]"] = {
388325,
},
["Taiwan Fermato"] = {
388326,
},
["Discard Ball [DND]"] = {
388327,
},
["Sostentamento del Cavalcadraghi"] = {
388330,
388338,
},
["Odore di Pianta Profumata"] = {
388331,
},
["Overload - Hardened (DNT)"] = {
388336,
388394,
388554,
},
["Egida del Crepuscolo"] = {
388343,
},
["Cosmetic Taxi Path Stalker"] = {
388344,
},
["Evocazione: Colossale - Saggianguilla"] = {
388351,
389394,
},
["Evocazione: Colossale - Mot'go"] = {
388352,
389396,
},
["[DND] Temporary Elemental Vessel Turn In at AT"] = {
388372,
388419,
},
["Stridio Orripilante"] = {
388374,
400057,
433728,
434802,
},
["Compassione del Cavalcadraghi"] = {
388380,
},
["Cazzotto dei Tuskarr"] = {
388383,
},
["Conferenza Monotona"] = {
388392,
},
["Bloccato dalla Trave Pesante"] = {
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
["Salto nella Pentola"] = {
388417,
},
["Lancio Lontano"] = {
388420,
388486,
388507,
388515,
388522,
388526,
388527,
},
["Onde Coalescenti"] = {
388421,
},
["Manto Rovinoso"] = {
388431,
398817,
},
["Zuppa di Iskaara"] = {
388434,
388441,
388442,
388443,
388444,
388445,
},
["Furia dell'Invocatempeste"] = {
388446,
388450,
388451,
388453,
398696,
398700,
},
["Torcia Lanciafiamme"] = {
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
["Mietitore di Ghiande"] = {
388487,
},
["Ricercatore delle Scaglie di Drago Spaventato"] = {
388489,
},
["Salvataggio Ricercatore delle Scaglie di Drago"] = {
388490,
},
["Cavalcata"] = {
388501,
390106,
390107,
390108,
390109,
390110,
417771,
422797,
423827,
423828,
423829,
427495,
427496,
428018,
428020,
428080,
440744,
440752,
440774,
456869,
474226,
},
["Scheggia Putrescente di Ramobocca"] = {
388503,
395175,
395178,
},
["Proliferazione Curativa"] = {
388508,
388509,
388510,
},
["Tè dell'Abbondanza"] = {
388517,
388524,
388525,
393988,
},
["Tè della Serenità"] = {
388518,
388519,
388520,
393460,
},
["Rottura Trappola"] = {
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
["Agitazione Selvaggia"] = {
388535,
388552,
449298,
449321,
449451,
},
["Cantosmunto"] = {
388538,
},
["Ruggito Gigante"] = {
388542,
394362,
},
["Spezzacorteccia"] = {
388544,
},
["Bendaggio Lubbins"] = {
388553,
},
["Tiro Semplice"] = {
388556,
},
["Tomo del Potere Instabile"] = {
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
["Nebbia Accumulativa"] = {
388564,
388566,
},
["Arco d'Addestramento del Puledro"] = {
388565,
},
["Ramificazione"] = {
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
["Palla di Neve Grande"] = {
388573,
},
["Liberazione (Ragnatela)"] = {
388574,
},
["Missili di Carne"] = {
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
["Pinzata ad Artiglio"] = {
388585,
},
["Arcane Escape [DNT]"] = {
388586,
},
["Viaggio in Compagnia"] = {
388588,
388598,
388599,
388600,
388602,
422785,
427487,
427490,
428079,
440734,
440751,
440773,
456820,
474227,
},
["Gnoll Back Banner [DNT]"] = {
388589,
},
["Lancio \"Dolcetto\" dell'Enigma"] = {
388590,
},
["Mescolatura \"Dolcetto\" dell'Enigma"] = {
388591,
},
["Guarigione Pacifica"] = {
388593,
},
["Ghiaccio Vincolante"] = {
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
["Riverbero Echeggiante"] = {
388604,
},
["[DNT] Decay Gnoll Beam"] = {
388607,
},
["MINI Projection Activates (Cosmetic)"] = {
388612,
},
["Ping Nemici"] = {
388613,
388614,
},
["Unujaak water bubble [DNT]"] = {
388617,
},
["Anima della Tempesta"] = {
388621,
},
["Assegnazione Veicolo"] = {
388627,
},
["Annullamento Passeggero"] = {
388632,
},
["Corrente Instabile"] = {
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
["Sacca Rigurgitata di Tesori di Drospo"] = {
388639,
},
["Tonno Pinnabrina Congelato"] = {
388640,
},
["Recognize Iskaaran Fishing Net [DND]"] = {
388641,
},
["Delayed Cast Recognize Iskaaran Fishing Net [DND]"] = {
388642,
},
["Arboscello Instabile"] = {
388654,
},
["Cosmetic - SitChairMed (Lower Body Anim Kit) - Breakable [DNT]"] = {
388655,
},
["Equipaggiato per la Forgiatura"] = {
388658,
},
["Presenza Calmante"] = {
388664,
424526,
424530,
1234549,
},
["Channel: Sharpen Sword (T3) [DNT]"] = {
388666,
},
["Zanne Congelate"] = {
388669,
},
["Aria Pesante"] = {
388671,
},
["Iniziativa del Calcacieli"] = {
388672,
},
["Ferocia di Xuen"] = {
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
["Nebbie Elusive"] = {
388681,
},
["Pronto al Fuoco"] = {
388687,
},
["Mrgrglhjorn Superiore"] = {
388689,
396963,
396965,
396966,
396968,
},
["Hidden Key [DNT]"] = {
388693,
388995,
388999,
},
["Impeto di Murloc"] = {
388694,
388695,
388719,
},
["Dragon Chair Object Activation [DNT]"] = {
388697,
},
["Fuga Furiosa"] = {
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
["[DNT] Remove Quest Item"] = {
388705,
389528,
},
["Trasporto Mucchio di Pelli"] = {
388709,
},
["Dardo Seducente"] = {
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
["Segnavia"] = {
388729,
388733,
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
["Decadimento Puro"] = {
388739,
393935,
},
["Concordia Antica"] = {
388740,
389391,
},
["[DNT] I Am Pelt Bundle"] = {
388742,
},
["Inerzia Arcana"] = {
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
["Freccia Cercanime"] = {
388755,
},
["[DNT] Escape Rope"] = {
388756,
},
["Onde Anomale"] = {
388758,
388760,
388786,
388788,
},
["[DNT] Post Tyrhold Aura"] = {
388761,
},
["Presa Viziosa"] = {
388764,
1270432,
},
["Kill Credit: Destroy Half Arch 1a [DNT]"] = {
388765,
},
["In Sella a Ohuna"] = {
388766,
},
["Kill Credit: Destroy Dragon Table 2a [DNT]"] = {
388768,
},
["Miasma Oppressivo"] = {
388770,
388773,
388777,
},
["Kill Credit: Destroy Dragon Brazier [DNT]"] = {
388771,
},
["Sgranchiato"] = {
388774,
},
["[DNT] Granyth Energy"] = {
388776,
},
["[DNT] Granyth Energize (Fills in 27s)"] = {
388778,
},
["Via della Gru"] = {
388779,
389325,
389328,
},
["Forma di Murloc"] = {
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
["Quest Abandon: Climb (Dirt) (JDA)"] = {
388787,
},
["Pianta Sferzante Dormiente"] = {
388789,
},
["Messaggio urgente del Dottor Nanner"] = {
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
["Carico con Mucchio di Pelli"] = {
388795,
},
["Ricetta in Bottiglia Draconica"] = {
388800,
},
["Ricetta in Bottiglia Invecchiata"] = {
388802,
},
["Throw Ball Back [DND]"] = {
388803,
},
["Raggiante"] = {
388805,
},
["Catch [DND]"] = {
388806,
},
["Muro di Tempesta"] = {
388807,
388808,
},
["Grazia della Gru"] = {
388811,
},
["Vivificazione Vivace"] = {
388812,
392883,
},
["Fortificazione Veloce"] = {
388813,
},
["Birra del Guscio di Ferro"] = {
388814,
},
["Espansione Arcana"] = {
388818,
},
["Compattazione Arcana"] = {
388819,
},
["Vuoto di Potenza"] = {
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
["Richiamo Abilità: Eruzione Arcana"] = {
388826,
},
["Potenziale Illuminato"] = {
388828,
},
["Elementi Esplosivi"] = {
388829,
},
["Furia della Battaglia"] = {
388830,
},
["Parole di Osoria"] = {
388831,
},
["Fiamme Bollenti"] = {
388832,
},
["Duck Standing on Turtle [DNT]"] = {
388833,
},
["Richiamo Abilità: Ruggito Cristallino"] = {
388834,
388836,
388837,
},
["Lamento Addolorato"] = {
388835,
},
["[DNT] Summon Flame Sentry"] = {
388838,
},
["Richiamo Abilità: Distruzione Scatenata"] = {
388839,
},
["Richiamo Abilità: Morte del Personaggio"] = {
388840,
388842,
},
["Arma Vincolamagie"] = {
388841,
1270098,
},
["Turbinio Crescente"] = {
388846,
},
["Dispersione Rapida"] = {
388847,
},
["Vortice della Gru"] = {
388848,
},
["Arresto Arcano"] = {
388851,
},
["Pugni Lampeggianti"] = {
388854,
},
["Pietra Risonante in Miniatura"] = {
388855,
388860,
388878,
388879,
388880,
388881,
396588,
},
["Tocco della Tigre"] = {
388856,
},
["Carica a Salto dell'Instillatore"] = {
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
["Catene della Mrgrlazione"] = {
388869,
},
["[DNT] Decay Gnoll Creature Death"] = {
388871,
},
["Disintossicazione Migliorata"] = {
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
["Annullamento Stasi Arcana"] = {
388893,
},
["Spazzolamento"] = {
388896,
1249545,
1249546,
1254957,
},
["Nokhudon Proving Grounds VO Cooldown Aura"] = {
388904,
},
["Velleità del Destino"] = {
388905,
},
["Cleanup: Coneflower [DNT]"] = {
388907,
},
["Cleanup: Shallowlily [DNT]"] = {
388908,
},
["Tempestria"] = {
388913,
},
["Push Potion [DNT]"] = {
388915,
},
["Manto Congelato"] = {
388918,
388920,
388949,
390306,
},
["Annullamento Arresto Arcano"] = {
388919,
},
["Duroz Axe Stalker Appearance [DNT]"] = {
388921,
},
["Accordo di Valdrakken"] = {
388922,
},
["Totem Rubati"] = {
388926,
},
["Soffio Disperato"] = {
388927,
},
["Nega-Salto"] = {
388928,
388936,
},
["Encomio del Colpo Critico"] = {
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
["Imboscata Malvagia"] = {
388940,
388942,
388982,
388984,
},
["Prima Volta del Weyrn"] = {
388943,
},
["Assedio al Forte del Flagello dei Draghi"] = {
388945,
},
["Missioni Mondiali del Cavalcadraghi"] = {
388947,
},
["Rottura del Ghiaccio"] = {
388948,
389317,
389319,
389323,
},
["Push Vessel [DNT]"] = {
388950,
},
["Energia Incontrollata"] = {
388951,
391280,
392086,
},
["Rifornimenti Aggiuntivi I"] = {
388955,
},
["Serie di Missioni: Missione 1 di Valdrakken"] = {
388956,
},
["Fendisoffio"] = {
388957,
388958,
388976,
},
["Banchetti della Comunità"] = {
388961,
},
["Racconti del Campione dei Tuskarr"] = {
388964,
},
["Corno Perpetuo di Lava"] = {
388966,
},
["Serie di Missioni: Missione 2 di Valdrakken"] = {
388967,
},
["Zone di Pesca"] = {
388968,
},
["Nokhudon Proving Grounds Reaction Trigger - Low Health"] = {
388969,
},
["Nokhudon Proving Grounds Reaction Trigger"] = {
388970,
},
["Rifornimenti Aggiuntivi II"] = {
388972,
},
["Richiamo della Famiglia"] = {
388974,
420776,
424701,
424787,
},
["Richiamo Salamantera"] = {
388977,
},
["Alleati dei Draghi"] = {
388978,
},
["Teletrasporto Toccato dai Titani"] = {
388983,
390398,
},
["Casse da Pesca"] = {
388985,
},
["Hit By \"Treat\" [DNT]"] = {
388986,
},
["Weapon Visual Duroz- Hand [DNT]"] = {
388987,
},
["Blocco della Tempesta"] = {
388991,
389013,
389015,
},
["Alia Scene (DNT)"] = {
388993,
389004,
},
["Eruzione d'Energia"] = {
388996,
},
["[DNT] Throw Ingots"] = {
389000,
},
["[DNT] Throw Ingot"] = {
389003,
},
["Nucleo Energetico di Irideus"] = {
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
["Modificatore Furia di Odyn"] = {
389014,
},
["Dissonanza della Lunghezza d'Onda"] = {
389016,
},
["Ritorno a Maruukai"] = {
389017,
},
["Day Blocker Aura [DNT]"] = {
389018,
},
["Tempesta di Proiettili"] = {
389019,
389020,
468880,
471419,
471574,
},
["Di Iskaara"] = {
389021,
},
["Nucleo Energetico Completamente Sintonizzato"] = {
389023,
},
["Racconti del Campione delle Isole dei Draghi"] = {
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
["Tossico"] = {
389032,
425526,
},
["Vento Primordiale"] = {
389034,
},
["Venti Adirati"] = {
389037,
389038,
389039,
},
["Evocazione: Pezzi di Geode"] = {
389041,
389042,
389043,
},
["Incubazione Seme"] = {
389049,
389053,
389311,
389329,
389331,
389334,
389520,
},
["Fortuna del Principiante"] = {
389051,
},
["Portale Toccato dai Titani"] = {
389057,
389127,
390400,
},
["[DNT] Summon Scale"] = {
389060,
},
["Fasce di Supporto"] = {
389061,
},
["Kolgar Axe Stalker Appearance [DNT]"] = {
389062,
},
["Nucleo al 20% - Inizio Conversazione"] = {
389063,
},
["Nucleo al 60% - Inizio Conversazione"] = {
389064,
},
["Nucleo al 100% - Inizio Conversazione"] = {
389065,
},
["Pulsante Applicazione Trascinamento"] = {
389066,
},
["Tiro!"] = {
389067,
},
["Trascinamento!"] = {
389069,
},
["Kolgar Drink Beer [DNT]"] = {
389070,
},
["Trigger Summons and Cancel Hunting Party"] = {
389071,
},
["Collezione di Me"] = {
389072,
389087,
389091,
389115,
},
["Registrazione Ologramma del Fuoco"] = {
389073,
389094,
},
["Granata dei Goblin Generosa"] = {
389074,
},
["Zombificato"] = {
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
["Esplosione Moneta"] = {
389083,
389111,
},
["Ultimo Sorso"] = {
389084,
389085,
},
["Morso di Bakar"] = {
389086,
},
["Set del Cavalcadraghi"] = {
389088,
389102,
},
["Registrazione Ologramma del Ghiaccio"] = {
389089,
},
["Puzzo Insostenibile"] = {
389090,
389107,
},
["Strattone delle Fasce di Supporto"] = {
389093,
},
["Registrazione Ologramma della Terra"] = {
389095,
},
["Dardo di Gelo Maledetto"] = {
389096,
},
["Dardo Arcano Maledetto"] = {
389098,
},
["Kite Fall [DNT]"] = {
389100,
},
["Calamità di Valthux"] = {
389101,
},
["Applicazione Pulsante Nucleo Energetico"] = {
389105,
},
["Kite Rope - Tuskarr [DNT]"] = {
389108,
},
["Benedizione Fendivento"] = {
389114,
},
["Talismano Fendivento"] = {
389116,
},
["[DNT] End Story Ping"] = {
389121,
},
["Tosata"] = {
389122,
},
["Tosatura"] = {
389123,
},
["Inserimento Nucleo Energetico"] = {
389124,
},
["Lazo da Cornolesto"] = {
389130,
394296,
},
["Souls Freed Scene (DNT)"] = {
389132,
},
["Encomio della Celerità"] = {
389135,
},
["Encomio della Maestria"] = {
389136,
},
["[DNT] End Story Ping - Scary"] = {
389137,
},
["Prigione dei Primalisti"] = {
389140,
389142,
389156,
},
["Fishing Net In Bounds [DNT]"] = {
389141,
},
["Eco della Caverna"] = {
389143,
},
["Ottuk Ping [DNT]"] = {
389145,
},
["[DNT]Accelerated Aging"] = {
389147,
389299,
389309,
},
["Encomio della Versatilità"] = {
389151,
},
["Attiramento"] = {
389153,
394239,
},
["Butterfly Visual [DNT]"] = {
389155,
},
["Creazione Tenuta Feroce dei Nokhud"] = {
389162,
397802,
397803,
},
["Visuale Senza Tempo"] = {
389165,
389169,
},
["Crab Visual [DNT]"] = {
389167,
},
["Marziale Nokhud"] = {
389168,
},
["Copricapo dello Sputafuoco"] = {
389171,
389173,
},
["Pasto Abbondante di Musken"] = {
389174,
},
["Essenza Fiammeggiante"] = {
389175,
389233,
389235,
389236,
},
["Campo di Potenza"] = {
389180,
389181,
},
["Fiamme Erratiche"] = {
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
["Cristalli dei Gorloc"] = {
389199,
},
["Pigmento di Campanula Bianca"] = {
389200,
},
["Disgelo Rapido"] = {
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
["Pietra del Portale Congelata"] = {
389209,
},
["Evocazione: Behemoth Congelato"] = {
389210,
389211,
389212,
},
["Fiamma Imprevedibile"] = {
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
["Apparato di Contenimento"] = {
389219,
},
["Espulsione della Burrasca"] = {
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
["Piantare un Fiore"] = {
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
["Spazzata del Tuono"] = {
389242,
},
["Arcane Mana [DNT]"] = {
389248,
389252,
389340,
},
["Petali Seghettati"] = {
389251,
389253,
},
["[DNT] Wrathion Rep Turn-In"] = {
389254,
389305,
},
["Muro Fuso - Inizio Conversazione"] = {
389259,
},
["[DNT]Give Fang Flap Fire Achievement"] = {
389265,
},
["Raszageth la Mangiatempeste"] = {
389281,
},
["[DNT] Incense Bowl"] = {
389282,
},
["Lancio Giocattolo all'Anatra"] = {
389283,
389288,
},
["Chiavi della Meccanomoto"] = {
389290,
},
["Devozione del Colpo Critico"] = {
389292,
},
["Devozione della Celerità"] = {
389293,
},
["Devozione della Maestria"] = {
389294,
},
["Devozione della Versatilità"] = {
389295,
},
["Encomio dell'Elusione"] = {
389297,
389397,
},
["Encomio del Ritorno Vitale"] = {
389298,
389398,
},
["Encomio della Velocità"] = {
389300,
389400,
},
["Devozione dell'Elusione"] = {
389301,
},
["Ricordo di Nulltheria"] = {
389302,
},
["Devozione del Ritorno Vitale"] = {
389303,
},
["Devozione della Velocità"] = {
389304,
},
["Orrore Toccato dal Vuoto"] = {
389307,
389310,
},
["Nullesplosione"] = {
389314,
1264295,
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
["Regressione Guizzante"] = {
389322,
401465,
},
["[DNT] Sound - Activate Test Sound Aura"] = {
389326,
},
["RP Scene Leymor Approach Convo"] = {
389330,
},
["Spinta Evento Incantesimo Evocazione: Assassino"] = {
389348,
},
["RP Scene Leymor Defeat Convo"] = {
389351,
},
["[DNT] Teleport Target"] = {
389356,
},
["Eco dell'Inferno"] = {
389363,
},
["RP Scene Azureblade Defeat Convo"] = {
389365,
},
["Sinergia Vile"] = {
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
["Esperimento del Terzo Anno, Octothorpe 302 Punto 5"] = {
389375,
},
["[DNT] Summon Pickup"] = {
389377,
},
["Eco delle Profondità"] = {
389378,
},
["RP Scene Telash Greywing Approach Convo"] = {
389379,
},
["RP Scene Umbreskul Approach Convo"] = {
389380,
},
["Arpione MANCATO"] = {
389381,
},
["RP Scene Azureblade Approach Convo"] = {
389382,
},
["[DNT] Kill Credit - Yak Milk Pudding Purchased"] = {
389383,
},
["Eco delle Vette"] = {
389384,
},
["Benedizione di Im'bunata"] = {
389385,
},
["Emberthal Fire Channel [DNT]"] = {
389386,
},
["Campo Energetico Magico"] = {
389388,
},
["Rabbia di Im'bunata"] = {
389392,
389408,
395060,
},
["Battaglia di Soldi!"] = {
389393,
},
["Sulle Ricchezze"] = {
389399,
},
["Fortunato"] = {
389402,
1216209,
},
["Elusione Leggiadra"] = {
389403,
389624,
389625,
389626,
},
["Ritorno Vitale Rigenerativo"] = {
389404,
389984,
389995,
389998,
},
["Velocità di Casa"] = {
389405,
390001,
390002,
390004,
},
["Deposito Toccato dai Titani di Draconium"] = {
389406,
},
["Deposito Primordiale di Draconium"] = {
389409,
},
["Attributi Risvegliati"] = {
389410,
},
["Cristalli Crescenti"] = {
389411,
},
["Deposito Indurito di Draconium"] = {
389413,
},
["Spider Ambient Scene (DNT)"] = {
389415,
},
["Agilità Accelerata"] = {
389416,
390112,
390113,
390114,
},
["Riserva d'Intelletto"] = {
389417,
390116,
390117,
390119,
},
["Forza Persistente"] = {
389419,
390120,
390121,
390122,
},
["Deposito Impetuoso di Draconium"] = {
389420,
},
["Examine Explosives Clue (DNT)"] = {
389421,
},
["Compagno Ohuna"] = {
389429,
},
["Fiamma Deterrente"] = {
389431,
},
["Creazione Scintilla d'Ingegno"] = {
389432,
391331,
},
["Maledizione di Dentescuro"] = {
389435,
},
["Ice Visual [DNT]"] = {
389436,
},
["Sintonizzazione Nucleo Energetico"] = {
389437,
},
["[DNT] Test - Wolf Mask"] = {
389440,
},
["Ricalibrazione..."] = {
389444,
1217248,
},
["Nuovo Nucleo Installato"] = {
389445,
},
["Impulso Nullificante"] = {
389446,
454600,
},
["Raggio d'Avvertimento"] = {
389447,
},
["RP Scene Telash Defeat Teleport"] = {
389451,
},
["RP Scene Umbreskul Defeated Teleport"] = {
389452,
},
["Potenza del Ghiaccio"] = {
389453,
389454,
},
["[DNT] Teleporter to Academy - Area Trigger Visual"] = {
389455,
},
["Teletrasporto: Torre"] = {
389456,
},
["Circondato dall'Energia della Magia"] = {
389457,
},
["Vena di Draconium"] = {
389458,
},
["Deposito Fuso di Serevite"] = {
389459,
},
["Deposito di Serevite Ricco"] = {
389460,
},
["Deposito Toccato dai Titani di Serevite"] = {
389461,
},
["Deposito Primordiale di Serevite"] = {
389462,
},
["Deposito Indurito di Serevite"] = {
389463,
},
["Deposito Impetuoso di Serevite"] = {
389464,
},
["Vene di Serevite"] = {
389465,
},
["Steamy Romance Novel Signing [DNT]"] = {
389470,
},
["Tossina di Drospo Calda"] = {
389472,
389473,
389476,
},
["Acquanova"] = {
389474,
389475,
},
["Diluvio Congelato"] = {
389477,
389482,
},
["Brezza del Vagapianure"] = {
389479,
390098,
390099,
390100,
},
["Sicurezza del Cavaliere"] = {
389480,
390102,
390103,
390104,
},
["Porta della Fiamma Rovente"] = {
389481,
},
["Porta dei Venti Impetuosi"] = {
389483,
},
["Terriccio del Guardiano"] = {
389484,
},
["[DNT] Spirit Form"] = {
389485,
},
["RP Scene Telash Defeated Teleport"] = {
389491,
},
["Vento Contrario"] = {
389495,
},
["Scintilla dei Primordiali"] = {
389498,
390529,
390546,
390579,
392038,
},
["Disgiunzione Mentale"] = {
389499,
},
["Fregio della Spedizione delle Scaglie di Drago"] = {
389500,
389664,
395658,
396830,
},
["Giuramento dello Stormo dei Draghi Rossi"] = {
389501,
},
["Fregio dei Tuskarr di Iskaara"] = {
389502,
389667,
395659,
396832,
},
["Famiglio Bakar"] = {
389503,
396532,
396648,
},
["Fregio dei Centauri Maruuk"] = {
389504,
389668,
395660,
396835,
},
["Stoccata Squarciante"] = {
389505,
},
["Fregio dell'Accordo di Valdrakken"] = {
389506,
389669,
395661,
396834,
},
["Destrezza Draconica"] = {
389508,
},
["Risvolto Arcano"] = {
389509,
},
["Circondato dalla Magia"] = {
389510,
},
["Giuramento dello Stormo dei Draghi di Bronzo"] = {
389512,
},
["Precisione Draconica"] = {
389513,
},
["Giuramento dello Stormo dei Draghi Neri"] = {
389516,
},
["Salto Pesante"] = {
389517,
389524,
389529,
},
["Ingegno Draconico"] = {
389519,
},
["Giuramento dello Stormo dei Draghi Blu"] = {
389521,
},
["Percezione Draconica"] = {
389525,
},
["Martellata di Pietra"] = {
389526,
},
["Scaglie Resistenti"] = {
389527,
389535,
396590,
},
["Parsimonia Draconica"] = {
389530,
},
["Scarica di Scaglie"] = {
389533,
434069,
},
["Urto Infuocato"] = {
389534,
},
["Giuramento dello Stormo dei Draghi Verdi"] = {
389536,
},
["Encomio Bruciante"] = {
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
["Encomio Terrigeno"] = {
389540,
390170,
390172,
390183,
390190,
396784,
},
["Encomio Sofico"] = {
389542,
390215,
390216,
390217,
390219,
396791,
},
["Encomio Gelido"] = {
389543,
390242,
390243,
390244,
390246,
396816,
},
["Encomio Aleggiante"] = {
389546,
390247,
390248,
390249,
390251,
396818,
},
["Devozione Bruciante"] = {
389547,
390339,
390340,
390341,
390342,
390375,
396822,
},
["Devozione Terrigena"] = {
389549,
390345,
390346,
390347,
390348,
396824,
},
["Devozione Sofica"] = {
389550,
390222,
390224,
390227,
390229,
396811,
},
["Devozione Gelida"] = {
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
["Devozione Aleggiante"] = {
389558,
390357,
390358,
390359,
390360,
396848,
},
["Ghiaccio Amaro"] = {
389560,
},
["Boccone Velenoso"] = {
389564,
},
["[DNT] Shell basket"] = {
389565,
421372,
},
["Evocazione: Colossale - Snasafolata"] = {
389566,
},
["Evocazione: Colossale - Skald"] = {
389568,
},
["Respinta Volante di Bazual"] = {
389569,
},
["Raduna il Gregge!"] = {
389571,
389573,
},
["Vicino al Cuore"] = {
389574,
389684,
},
["Versamento Generoso"] = {
389575,
389685,
},
["Patto Blasfemo"] = {
389576,
394747,
},
["Rimbalzo Indietro"] = {
389577,
390239,
1271484,
},
["Pugni Risonanti"] = {
389578,
391400,
},
["Salviamoli Tutti"] = {
389579,
390105,
},
["Rimozione Mandria"] = {
389580,
},
["[DNT]Goblin Wine Visuals"] = {
389585,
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
["Abitante dell'Abisso"] = {
389609,
389614,
},
["Aiuto dall'Alto"] = {
389610,
},
["Piccoli Amici"] = {
389611,
},
["Skybox Master"] = {
389622,
},
["Risolutezza di Malacarne"] = {
389623,
},
["Affiancamento degli Shikaar"] = {
389628,
},
["Ingordigia del Mangiatore di Anime"] = {
389630,
},
["Draghetto Patetico"] = {
389632,
},
["[DNT] Drakonid Wearing Fancy Sunglasses"] = {
389639,
},
["Summon Bubbled Duckling 2 [DNT]"] = {
389646,
389647,
},
["Ricoperto di Budella"] = {
389649,
395774,
},
["Maestro Addestratore"] = {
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
["Summon Bubbled Duckling 5 [DNT]"] = {
389662,
389663,
},
["Missili Corrotti"] = {
389665,
389666,
},
["[DNT]Tina's Little Top Hat"] = {
389670,
},
["Spira Corrotta"] = {
389671,
},
["Amici Finiti"] = {
389672,
},
["Presa Stringente"] = {
389679,
389681,
},
["Teleport Taken Ping Summons [DNT]"] = {
389680,
},
["Loc 2 Net 1 Controller Aura [DNT]"] = {
389689,
},
["Preparazione Rete da Pesca"] = {
389690,
},
["Collect Fishing Net [DNT]"] = {
389691,
},
["Sigilli Estesi"] = {
389697,
},
["Sovraccarico Deposito Fuso"] = {
389700,
},
["Sovraccarico Deposito Indurito"] = {
389701,
},
["Sovraccarico Deposito Primordiale"] = {
389702,
},
["Sovraccarico Deposito dei Titani"] = {
389703,
},
["Sovraccarico Erba Impetuosa"] = {
389704,
391558,
},
["Ondata di Surriscaldamento"] = {
389710,
},
["[DNT] Allow Shikaar Enabler"] = {
389712,
},
["Catene della Rabbia"] = {
389715,
},
["Frantumazione Tremenda"] = {
389716,
},
["Crystallized Horror Spell [DNT]"] = {
389719,
},
["Aculei Calcificati"] = {
389720,
391171,
},
["Aculei Estesi"] = {
389721,
},
["Pugno di Vilfuoco"] = {
389724,
1265751,
1265759,
},
["Cosmetic - SitHigh and Drink Breakable (10.0 Explorers Tankard)"] = {
389730,
},
["Rimozione Cristallina"] = {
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
["Tra le Fiamme"] = {
389732,
1301417,
},
["Canto della Vita"] = {
389733,
393290,
393291,
393292,
393293,
},
["RTC: RTE (DNT)"] = {
389736,
},
["Distruzione del Male"] = {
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
["Forza delle Armi"] = {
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
["Afflizione Malefica"] = {
389761,
389845,
},
["Illusione - Maestria Primordiale"] = {
389768,
390839,
},
["Disincantamento Personaggio"] = {
389769,
},
["Portale: Boss della Cripta Azzurra 02"] = {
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
["Portale: Boss della Cripta Azzurra 03"] = {
389773,
},
["Tocco del Terrore"] = {
389775,
389868,
},
["Cosmetic Aura: Rake [DNT]"] = {
389776,
},
["Ramoscello Illusorio: Fusione"] = {
389777,
},
["Squalo di Frodo"] = {
389780,
},
["Ornamento Illusorio - Fuoco"] = {
389782,
390951,
393457,
},
["Nero Pece"] = {
389783,
},
["[DNT] Flying Aura"] = {
389784,
},
["Frammento di Irideus"] = {
389785,
},
["Scorciatoia al Portale"] = {
389786,
},
["Razzia dei Deboli"] = {
389788,
389806,
},
["Evento Privato"] = {
389793,
389795,
392679,
392680,
},
["Sigilli Precisi"] = {
389799,
389828,
},
["Start Timer [DNT]"] = {
389800,
401483,
},
["Amalgama Sofico"] = {
389801,
390831,
},
["Cosmetic Aura: Jar [DNT]"] = {
389802,
},
["Tomo Pesante"] = {
389804,
},
["Istinti Predatori"] = {
389808,
},
["Espulsione Piroclastica"] = {
389814,
389825,
389826,
389829,
389830,
389851,
389854,
},
["Sigillo della Perfidia"] = {
389815,
389858,
389860,
390163,
},
["Soffio Curativo"] = {
389817,
390896,
},
["Soffio Guaritore"] = {
389818,
390941,
},
["Sotto Ali Rosse"] = {
389820,
},
["Trasporto Pietra Runica"] = {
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
["Scarica Sbudellante del Cucciolo"] = {
389863,
},
["Ipko Spirit [DNT]"] = {
389864,
},
["Raffica di Ventolesto"] = {
389866,
},
["Creazione Esca"] = {
389867,
389986,
1287507,
},
["Bombardiera"] = {
389880,
459859,
1311963,
},
["Tiri Seghettati"] = {
389882,
},
["Runa Sospesa"] = {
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
["Drospo Cornuto Ostruito"] = {
389895,
},
["Broken Fishing Pole Stalker Appearance [DNT]"] = {
389897,
},
["Convergenza Arcana"] = {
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
["Disenergizzazione della Prigione dei Titani"] = {
389925,
},
["Orb Visual Updater [DNT]"] = {
389939,
},
["[DNT] Clap Ping"] = {
389940,
},
["Evocazione: Colossale (Banchetto Futuro, al Cartoccio)"] = {
389941,
},
["[DNT] Shock Water"] = {
389944,
},
["Recupero Bagaglio Perduto"] = {
389945,
},
["Illusion Despawn Visual [DNT]"] = {
389955,
},
["Evocazione: Colossale (Granchio)"] = {
389961,
},
["[DNT] Fetter"] = {
389974,
},
["Accensione di Massa"] = {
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
["Potere primordiale"] = {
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
["Conoscenza e Potere"] = {
389991,
},
["Presa Tetra"] = {
389992,
389996,
390097,
},
["[DNT] Create Thursday Item - Summon Fish - 1"] = {
389994,
},
["Recisione Furiosa"] = {
389997,
},
["Vortice Incandescente"] = {
389999,
},
["Motocicletta"] = {
390000,
},
["Ciclone del Gelo"] = {
390006,
390111,
390118,
},
["+4 Competenza in Forgiatura"] = {
390067,
},
["Tormento del Berserker"] = {
390123,
},
["Scettro dello Spettacolo: Fuoco"] = {
390124,
390149,
391196,
},
["Portale Antico: Approdo di Rusza'thar"] = {
390126,
},
["Tormento dei Titani"] = {
390135,
},
["Tormento del Maestro di Spade"] = {
390138,
},
["Tormento del Signore della Guerra"] = {
390140,
},
["Cacciatore Irrequieto"] = {
390142,
390212,
},
["Contusione Vulcanica"] = {
390151,
},
["Detonazione di Convergenza"] = {
390153,
390208,
390214,
},
["Assalti Divoranti"] = {
390162,
},
["Maestria della Piaga"] = {
390166,
},
["Accampamento di Antonidas Khadgar Incontra Bracithal e Alagrigia"] = {
390174,
},
["[DNT] Ping Mushroom"] = {
390199,
},
["Protezione dei Personaggi"] = {
390201,
},
["[DNT] Shrinking"] = {
390206,
},
["Attivazione Runa della Cripta"] = {
390209,
},
["Sovraccarico Sangue"] = {
390211,
},
["Artigli Congelanti"] = {
390223,
},
["Evocazioni Arcane"] = {
390233,
},
["Scettro dello Spettacolo: Gelo"] = {
390235,
390273,
391197,
},
["Viscere Perforate"] = {
390236,
1247379,
1280645,
},
["Runa della Cripta Inattiva"] = {
390238,
},
["Addestramento Aquila"] = {
390240,
390250,
},
["Lancia con Punta Avvelenata"] = {
390245,
458425,
1291716,
1291721,
},
["Materia Fungina"] = {
390252,
},
["[DNT] Zorig goes home"] = {
390254,
},
["Trigger Explosives (DNT)"] = {
390257,
392616,
},
["Comandante dei Morti"] = {
390259,
390260,
390264,
},
["Tempi della Corsa dei Draghi"] = {
390261,
390429,
},
["Shocking Cosmetic"] = {
390265,
390266,
},
["Spira di Devastazione"] = {
390270,
390271,
},
["Contagio Vile"] = {
390279,
},
["Volteggio Potenziato"] = {
390280,
390356,
390877,
390878,
392564,
430846,
},
["A Riposo con l'Aquila"] = {
390281,
390282,
},
["Bubbled Duckling Weekly Blocker [DNT]"] = {
390284,
},
["A Riposo con il Falco"] = {
390285,
},
["Emersione dall'Acqua"] = {
390293,
441746,
},
["Riduzione della Forma"] = {
390300,
},
["Indurimento Scaglie"] = {
390301,
397516,
},
["In Fishing Hole: Grimtusk [DNT]"] = {
390304,
},
["Disgiunzione Arcana"] = {
390305,
},
["Schedule Mail [DNT]"] = {
390307,
},
["Geyser Gelidi"] = {
390323,
390327,
390328,
390331,
390332,
390333,
390334,
},
["Intro Conversazione Uccello"] = {
390325,
},
["Glassatura Gelida"] = {
390326,
},
["Fucile di Raschiacolpi"] = {
390349,
},
["Compagno Ventoso"] = {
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
["Stabilizzazione dell'Arcano"] = {
390372,
390728,
390732,
390736,
390740,
},
["Scuotimento Vaso"] = {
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
["Talento Temporaneo"] = {
390376,
},
["Potenziatore di Volteggio Autorizzato"] = {
390379,
},
["[DNT] Titan Holographic Memory"] = {
390383,
397542,
},
["Frammento di Globo Antico"] = {
390384,
390461,
390462,
},
["Furia degli Aspetti"] = {
390386,
397744,
431286,
},
["Cancel Drink Auras [DNT]"] = {
390387,
},
["Sovraccarico Erba Elementale"] = {
390392,
},
["Water Funnel [DNT]"] = {
390394,
},
["Energia del Portale"] = {
390396,
},
["Channel: Elemental Beam [DNT]"] = {
390402,
},
["10.0 Explorers - Ch1Q6 - NPCs Move for Ch2"] = {
390405,
},
["Dissoluzione Condotto"] = {
390409,
},
["Decadimento Controllato"] = {
390418,
},
["Manufatto dei Titani Restaurato"] = {
390420,
},
["Scompigliato"] = {
390421,
},
["Grandine della Decimazione"] = {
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
["Petali Gelidi"] = {
390423,
},
["10.0. Blues flying to Thladrazsuz (YGR) [DNT]"] = {
390426,
},
["Martello Rotto 01"] = {
390427,
},
["Pelliccia Molto Comoda"] = {
390444,
},
["Begin Misty Vale Stage 2 Quests"] = {
390445,
},
["Hall of Aspects Quest Accept Ping"] = {
390447,
},
["Attivazione Completata"] = {
390448,
},
["Spray Water [DNT]"] = {
390452,
1219703,
},
["Pila di Pelli Confortevoli"] = {
390453,
},
["Scudo Titanico"] = {
390454,
},
["Conversation: Zeppelin Master [DNT]"] = {
390455,
},
["Holding Crab [DNT]"] = {
390456,
},
["Velocità Titanica"] = {
390457,
},
["Portatore Torrenziale"] = {
390458,
390459,
390517,
},
["Guscio dell'Invocatore del Torrente"] = {
390460,
390497,
},
["Nettare di Pantis"] = {
390466,
},
["Testa di Gorcino Oleoso"] = {
390467,
},
["Semi Infernali"] = {
390468,
},
["Artigli Glaciali"] = {
390469,
390470,
394479,
},
["Marchio dell'Artico"] = {
390471,
390472,
},
["Emanazione Raggelante"] = {
390473,
},
["Add Vigor [DNT]"] = {
390475,
},
["Slancio Lesto"] = {
390481,
390485,
391738,
392592,
392629,
},
["Portale Antico: Osservatorio della Vetta"] = {
390491,
},
["Potenziamento di Cobalto"] = {
390493,
},
["Venderthvan Name Override [DNT]"] = {
390495,
},
["Portale Antico: Vakthros"] = {
390498,
},
["Portale Antico: Algeth'era"] = {
390504,
},
["Sfiorimento e Decadimento"] = {
390508,
},
["[DNT] Entrance RP Convo"] = {
390510,
},
["Terra Crescente"] = {
390511,
390512,
390513,
390514,
390541,
390542,
390543,
},
["Risveglio Azzurro"] = {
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
["Portale Antico: Confine degli Eoni"] = {
390522,
},
["Lampo Caldo"] = {
390533,
},
["Invocatore del Torrente"] = {
390540,
},
["Picco Slancio in Avanti"] = {
390550,
},
["Picco di Salita in Alto"] = {
390555,
},
["[DNT] Tremors - Targeting"] = {
390556,
},
["Getto del Fiume"] = {
390560,
391737,
},
["Sguardo di Diurna"] = {
390561,
390569,
},
["Pet Saver Area Trigger"] = {
390562,
},
["Tana della Progenie"] = {
390573,
394212,
},
["Trasporto Lancia"] = {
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
["Controllo Uscita Irathion"] = {
390582,
},
["Taglialegna"] = {
390583,
391736,
},
["Equipaggiamento Lancia"] = {
390585,
},
["Pietra Rituale del Monarca"] = {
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
["Post-Celerità"] = {
390599,
},
["Bozzolo di Ragnatele"] = {
390609,
390791,
},
["Overload - Decay (DNT)"] = {
390611,
},
["Frenesia d'Ossa"] = {
390613,
390624,
390805,
390819,
390836,
},
["Luce dall'Oscurità"] = {
390615,
390617,
},
["Rapsodia"] = {
390622,
390636,
425500,
},
["Chiamata all'Azione"] = {
390623,
},
["Addomesticamento Lontruk"] = {
390631,
},
["Depurazione Migliorata"] = {
390632,
},
["Indignazione Sismica"] = {
390633,
396646,
},
["+1 Valuta: Fama 8"] = {
390634,
},
["Pioggia di Distruzione"] = {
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
["Archivio Azzurro Bracithal e Telash Incontrano Sindragosa"] = {
390637,
},
["Fazione Azzurra"] = {
390640,
},
["Fuochi d'Artificio Azzurri"] = {
390641,
},
["Pugno del Monolito"] = {
390644,
394443,
396317,
428047,
},
["+1 Valuta: Fama 10"] = {
390645,
},
["Remove Pepper Override Spell [DNT]"] = {
390648,
},
["Terra Rinata"] = {
390650,
390653,
},
["Benedizione della Tartaruga di Pietra"] = {
390655,
},
["+1 Valuta: Fama 13"] = {
390656,
},
["Unstable Crystal (DNT)"] = {
390657,
},
["+1 Valuta: Fama 15"] = {
390658,
},
["+1 Valuta: Fama 17"] = {
390659,
},
["Arcano Esplosivo"] = {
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
["+1 Valuta: Fama 20"] = {
390665,
},
["Grant +1 Currency: Renown 23"] = {
390666,
},
["Protezione Magica"] = {
390667,
},
["Trasparenza Migliorata"] = {
390670,
},
["Bolla d'Uscita dal Ring"] = {
390671,
},
["Macerie del Monolito"] = {
390672,
390673,
394446,
394448,
396318,
396320,
428061,
428063,
},
["Caccia Tettonica"] = {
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
["Pupilla Luminosa"] = {
390684,
},
["Punizione Dolorosa"] = {
390686,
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
["Gambo Carnoso"] = {
390703,
},
["Idroseme della Vita"] = {
390704,
},
["Equilibrio del Crepuscolo"] = {
390705,
390706,
390707,
},
["Fenditura di Fiamme"] = {
390715,
390717,
394832,
},
["Tarasek Scagliafiamma"] = {
390716,
},
["Rete Aggiuntiva - Fonti dei Draghi Ruggenti"] = {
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
["Gelo Sovraccaricato"] = {
390758,
},
["Controllo della Terra della Pietra Rituale della Tartaruga"] = {
390762,
},
["Energia Tonante"] = {
390763,
390817,
},
["Schiacciamento Mammut"] = {
390766,
},
["Recupero Benedetto"] = {
390767,
390771,
},
["Evocatore del Vuoto"] = {
390770,
391218,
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
["Archivi Azzurri Sindragosa e Telash Discutono"] = {
390779,
},
["Guscio della Tartaruga Primordiale"] = {
390785,
},
["Sputo Elettrico"] = {
390788,
},
["Evocazione: Colossale - Orso di Ghiaccio Primordiale"] = {
390789,
},
["10.0 Unique - Azure Span - Tuskarr - Triggered - Elite - Ice Bear (PN)"] = {
390793,
},
["Cancel Aura - Blue Dragonflight over Archives Trigger Aura [DNT]"] = {
390795,
},
["Primal Avatar Cosmetic"] = {
390796,
},
["[DNT] Summon Spiderlings"] = {
390797,
390803,
456121,
463812,
},
["Distruzione Oggetto Missione: Fama 8"] = {
390799,
},
["Speronato"] = {
390804,
},
["Distruzione Oggetto Missione: Fama 10"] = {
390807,
},
["Fiammasangue Instabile"] = {
390808,
392997,
},
["Distruzione Oggetto Missione: Fama 13"] = {
390810,
},
["Distruzione Oggetto Missione: Fama 15"] = {
390812,
},
["Distruzione Oggetto Missione: Fama 17"] = {
390813,
},
["Distruzione Oggetto Missione: Fama 20"] = {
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
["Agguato Vigoroso"] = {
390821,
390822,
391733,
},
["Verga Runica di Draconium"] = {
390823,
},
["Overload - Windswept (DNT)"] = {
390824,
390841,
390843,
},
["Verga Runica di Khaz'gorite"] = {
390825,
},
["Riabilitazione"] = {
390832,
390844,
},
["Controllo del Fuoco della Pietra Rituale della Tartaruga"] = {
390833,
},
["Squartamento Primordiale"] = {
390834,
391734,
},
["Benedizione della Tartaruga di Fuoco"] = {
390835,
},
["Rabbia della Tartaruga Primordiale"] = {
390838,
},
["Veleno di Pinzatore"] = {
390840,
},
["Missiva Draconica dell'Ingegno"] = {
390847,
},
["Missiva Draconica della Parsimonia"] = {
390848,
},
["Missiva Draconica della Creazione Multipla"] = {
390849,
},
["Missiva Draconica della Velocità di Creazione"] = {
390850,
},
["Missiva Draconica della Precisione"] = {
390851,
},
["Missiva Draconica della Percezione"] = {
390852,
},
["Missiva Draconica della Destrezza"] = {
390853,
},
["Verga da Disincantamento di Khadgar"] = {
390855,
},
["Spore Invigorenti"] = {
390856,
415252,
415375,
415377,
415383,
},
["[DNT] Drake Grotto WQ - 1 - Kill Credit"] = {
390857,
},
["Evocazione: Colossale - Elementale dell'Acqua Primordiale"] = {
390858,
},
["Event Ping [DNT]"] = {
390859,
},
["Alleviato"] = {
390860,
},
["Vortice d'Ali"] = {
390861,
466820,
466840,
},
["Controllo dell'Acqua della Pietra Rituale della Tartaruga"] = {
390868,
},
["Benedizione della Tartaruga di Mare"] = {
390869,
},
["Dance! [DNT]"] = {
390870,
390871,
390901,
},
["Stretta Marcia"] = {
390873,
390940,
},
["Apertura Borsa"] = {
390875,
},
["Alianti Acquatici di Iskaara"] = {
390876,
},
["Coro Curativo"] = {
390881,
390885,
},
["[DNT] Throw Net - Override Button"] = {
390882,
},
["Invigorimento Elementale"] = {
390891,
},
["Spazzata della Forgia"] = {
390892,
390897,
},
["Controllo del Vento della Pietra Rituale della Tartaruga"] = {
390898,
},
["Benedizione della Tartaruga di Vento"] = {
390899,
},
["Lancio Bouquet"] = {
390907,
427700,
},
["Carica Persistente"] = {
390911,
},
["Semi della Detonazione"] = {
390912,
390915,
},
["Raffica Vile"] = {
390916,
390922,
390923,
390924,
392135,
395654,
},
["Tocco della Tartaruga Primordiale"] = {
390917,
},
["Evocazione: Segugio delle Braci 2"] = {
390928,
390931,
},
["Evocazione: Segugio delle Braci 3"] = {
390929,
},
["Artigli di Burrasca"] = {
390930,
},
["Scaracchio Scivoloso"] = {
390934,
391740,
},
["[DNT] Spell Active Aura - Eclipse Lake WQ 02"] = {
390935,
},
["Desiderio della Tartaruga Primordiale"] = {
390936,
},
["[DNT] Watergliders - Override Button"] = {
390937,
},
["Evocazione: Colossale (Banchetto Futuro)"] = {
390939,
},
["Puntura Guizzante"] = {
390942,
390944,
},
["Cataclisma Elettrico"] = {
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
["Orazione"] = {
390947,
454689,
},
["Dragonriding: Reset [DNT]"] = {
390950,
},
["Spruzzo di Magma"] = {
390952,
390953,
390955,
390969,
390970,
396386,
401342,
401345,
405673,
},
["Gestione Crisi"] = {
390954,
},
["[DNT] Cancel Spells - Eclipse Lake WQ 02"] = {
390966,
},
["Echi Prismatici"] = {
390967,
},
["Frenesia Affamata"] = {
390968,
},
["Break Chains (DNT)"] = {
390973,
},
["Invocazione Primordiale"] = {
390975,
390986,
391075,
391076,
391122,
},
["Reticle [DNT]"] = {
390976,
},
["Preghiere del Virtuoso"] = {
390977,
},
["Pontefice"] = {
390980,
390989,
},
["[DNT] Cancel Net - Eclipse Lake WQ 02"] = {
390985,
},
["Terra Frantumante"] = {
390990,
390997,
},
["Tessitura della Luce"] = {
390992,
390993,
},
["Voce dell'Armonia"] = {
390994,
},
["RTC [DAO] Dracthyr Arrive at Orgrimmar [DNT]"] = {
390998,
},
["RTC [DAS] - Dracthyr Arrive at Stormwind [DNT]"] = {
390999,
},
["Evocazione: Decadimelme"] = {
391002,
391003,
},
["Ossessione del Creatore dei Demoni"] = {
391004,
444706,
},
["Rifiuto di Morire"] = {
391006,
},
["Messaggio Urgente dell'Alfiere"] = {
391008,
},
["Maintain Aura: Herald Flaps [DNT]"] = {
391009,
},
["Corsaro"] = {
391012,
},
["Torrente Gelido"] = {
391019,
391020,
391021,
391022,
395873,
},
["Arcano Abbastanza Stabilizzato"] = {
391023,
391025,
},
["Barriera della Nube Tempestosa"] = {
391031,
},
["Sfregi Primordiali"] = {
391037,
393617,
},
["Tormenta Localizzata"] = {
391038,
},
["Atmosfera Convergente"] = {
391039,
391040,
},
["Channel: Earth Orb [DNT]"] = {
391041,
},
["Pietra del Ritorno del Saggio delle Nubi Ohn'ir"] = {
391042,
},
["Sanguinamento Terrificante"] = {
391045,
},
["Pistola"] = {
391046,
391819,
},
["Ultrapalooza dei Tuskarr"] = {
391048,
391067,
391069,
391070,
391071,
391072,
391073,
391074,
},
["Scudo del Vento della Tempesta"] = {
391050,
391130,
1306373,
1306375,
1310355,
1310361,
1310363,
1311769,
},
["Circolo della Terra"] = {
391051,
},
["Ultrapalooza di Pesce dei Tuskarr"] = {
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
["Domabestie"] = {
391080,
391349,
401913,
401924,
},
["Germoglio Conservante"] = {
391081,
},
["Fragmented Memory Missile [DNT]"] = {
391087,
},
["Raffinamento Erbe - |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
391088,
438811,
},
["Raffinamento Erbe - |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
391089,
438812,
},
["Spruzzo Grande"] = {
391091,
391629,
414626,
},
["Selezione dei Danni"] = {
391096,
418124,
},
["Impalamento Perforante"] = {
391098,
391788,
},
["Evangelismo Oscuro"] = {
391099,
},
["Annullamento Selezione"] = {
391100,
},
["Spinta Palla di Neve"] = {
391103,
},
["Raccolta Ascia"] = {
391105,
1291451,
},
["Cancel Axe [DNT]"] = {
391108,
},
["Duroz Axe Stalker Appearance 2 [DNT]"] = {
391111,
},
["Protezione dei Draghi Caduti"] = {
391117,
392255,
},
["Soffio di Geloincanto"] = {
391118,
391120,
},
["[DNT] Snowball Size"] = {
391119,
},
["Cutting Winds [DNT]"] = {
391121,
},
["Ombre Penetranti"] = {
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
["Invocazione Suprema"] = {
391132,
},
["Fish Bolts Away (cosmetic)"] = {
391135,
},
["Contusione di Spalla"] = {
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
["Eletto dello Zelota"] = {
391142,
},
["[DNT] Dryad Waiter"] = {
391145,
},
["[DNT] Destroy Snowball"] = {
391146,
391342,
},
["Gruppo di Uova d'Ossidiana"] = {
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
["Rotolamento Palla"] = {
391157,
391360,
},
["Draghetto d'Ossidiana"] = {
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
["Berserk: Cuore del Leone"] = {
391174,
},
["Cosmetic - Hold Meat"] = {
391175,
},
["Bacchetta di Scorzatorta Incantata"] = {
391176,
},
["Raffica di Fiamme Antiche"] = {
391177,
391180,
391182,
},
["Torcia del Risveglio Primordiale"] = {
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
["Estratto d'Invocazione Primordiale"] = {
391185,
},
["Fiamma del Draghetto"] = {
391193,
395315,
411735,
},
["Ebollizione"] = {
391195,
},
["Trasformazione Uovo d'Ossidiana"] = {
391199,
391201,
},
["Perforazioni Sismiche"] = {
391204,
391206,
391217,
391220,
467066,
},
["[DNT] Icy Boulder"] = {
391207,
},
["Preghiere Rivitalizzanti"] = {
391208,
},
["Ping Draghetto d'Ossidiana"] = {
391210,
391211,
391212,
},
["[DNT] Storms - Not Valid For Storms"] = {
391219,
},
["Sintonia con l'Acqua Cadente"] = {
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
["Tocco Esasperante"] = {
391228,
391232,
},
["Exclamation>Yes (Seated Med Chair) [DNT]"] = {
391229,
},
["Ira di Tarjin"] = {
391231,
},
["Servizio Divino"] = {
391233,
},
["Dispositivo d'Immortalità Limitata"] = {
391239,
},
["Immortalità Limitata"] = {
391241,
397013,
},
["Pieno di Rifornimenti"] = {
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
["Motore di Tyr Elettrificato"] = {
391252,
},
["Caloroso"] = {
391254,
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
["Ferito 30%"] = {
391266,
},
["Punizione Terrigena"] = {
391268,
391269,
},
["Riflessi Perfezionati"] = {
391271,
1271964,
},
["Lama Accelerata"] = {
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
["Spiriti Tormentati"] = {
391284,
},
["Armatura del Fragore del Tuono"] = {
391285,
},
["Pericolo di Scivolare"] = {
391287,
},
["Dolore della Morte"] = {
391288,
391371,
},
["Offerta di Merithra"] = {
391289,
},
["Bruciato dal Draghetto"] = {
391292,
391533,
411734,
},
["Artiglio della Breccia Temporale"] = {
391293,
},
["Ombre Imbrigliate"] = {
391296,
},
["Catarsi"] = {
391297,
391314,
391321,
405029,
},
["Frantumazione Cristallina"] = {
391302,
422233,
},
["Frantumazione Elementale"] = {
391304,
},
["Ricaduta Infusa"] = {
391306,
391592,
396351,
396412,
396538,
},
["Apparizione Cathan nelle Vicinanze"] = {
391307,
},
["Avvolto nella Tessitura"] = {
391312,
},
["Picchiata Fluente"] = {
391313,
391707,
391725,
},
["Salmo dell'Alleviante"] = {
391316,
391318,
391320,
},
["Reazione Esplosiva"] = {
391322,
396365,
},
["Nokhudon Proving Grounds VO Cooldown Aura Player Death"] = {
391325,
},
["Raffica Sismica"] = {
391326,
391328,
391329,
391333,
391856,
391858,
391859,
},
["Teletrasporto Attacco dei Primalisti all'Accampamento Antonidas"] = {
391335,
},
["Lancio Inverso"] = {
391336,
412385,
},
["Rinnovamento Potenziato"] = {
391339,
430538,
},
["Richiamo Draghetto d'Ossidiana"] = {
391340,
},
["Raffica Potente"] = {
391341,
},
["The Boulder[DNT]"] = {
391343,
},
["[DNT] Snowball Periodic Scale"] = {
391344,
},
["Squarcia e Strappa"] = {
391347,
468633,
1214614,
1231388,
1240436,
1287650,
},
["Bersaglio della Respinta della Piattaforma Laterale"] = {
391351,
},
["Rimozione Dono dell'Acqua Cadente"] = {
391352,
},
["Arato"] = {
391353,
431283,
},
["Messaggio dai Maruuk"] = {
391357,
},
["Maintain Aura: Hunting Bird [DNT]"] = {
391358,
},
["[test] Fire Breath RTPC"] = {
391361,
},
["Messaggio da Iskaara"] = {
391365,
},
["Maintain Aura: Rowie [DNT]"] = {
391366,
},
["Camouflage Visual"] = {
391372,
},
["Applicazione Pulsante per Creazione Scintilla"] = {
391373,
},
["[DNT] Conditioned Shiny Visual"] = {
391375,
391377,
391379,
},
["Tempi Duri"] = {
391381,
},
["Suole Rinforzate"] = {
391383,
},
["Pira Magmatica"] = {
391384,
},
["Strappo Fuso"] = {
391385,
},
["Livello Chiave del Potere Impostato: 36"] = {
391388,
},
["Livello Chiave del Potere Impostato: 37"] = {
391390,
},
["Livello Chiave del Potere Impostato: 38"] = {
391391,
},
["Livello Chiave del Potere Impostato: 39"] = {
391392,
},
["Livello Chiave del Potere Impostato: 40"] = {
391393,
},
["Weapon Visual Kolgar 2 [DNT]"] = {
391394,
},
["Sputasangue"] = {
391398,
},
["Impeto di Pazzia"] = {
391399,
409129,
},
["Flagello Mentale: Pazzia"] = {
391401,
391403,
},
["Ricoperto di Decadimento"] = {
391404,
391463,
},
["Kolgar Conditional Transform [DNT]"] = {
391405,
},
["Altofiore"] = {
391406,
},
["[test] Empowered Spells RTPC v2"] = {
391408,
},
["Armonia di Giadafulgida"] = {
391412,
},
["Gnoll Back Banner x3 [DNT]"] = {
391413,
},
["Presa del Mare"] = {
391414,
461781,
},
["Altofiore Lussureggiante"] = {
391415,
},
["[DNT] Salute!"] = {
391416,
1316701,
},
["Moto Oceanico"] = {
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
["Altofiore Scompigliato"] = {
391431,
},
["Sassifraga"] = {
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
["Papavero Bolla"] = {
391444,
},
["Ira del Mare"] = {
391445,
391449,
461785,
461789,
},
["Scorzatorta"] = {
391447,
},
["Pick Renown Quest Giver Maintain Aura [DNT]"] = {
391448,
},
["Carta Evocata"] = {
391451,
},
["Pulitore del Palato"] = {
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
["Potenziamento di Lava"] = {
391457,
},
["Terreno Sanguigno"] = {
391458,
391459,
},
["Altofiore Gelato"] = {
391460,
},
["Cristallo Leggermente Ghiacciato"] = {
391461,
},
["Spore Purificatrici"] = {
391471,
391577,
414883,
414884,
},
["Creazione Equipaggiamento da Pesca di Tavio"] = {
391473,
},
["Area Trigger Death Count TEST"] = {
391474,
},
["Inalazione d'Ossidiana"] = {
391482,
},
["Cancel Maintain Auras [DNT]"] = {
391485,
1279784,
},
["Polvere Reattiva"] = {
391488,
391570,
},
["Obsidian Inhale Trigger"] = {
391489,
},
["Contusione Resistente"] = {
391491,
},
["Altofiore Decaduto"] = {
391492,
},
["Minerale Infuocato"] = {
391493,
},
["Altofiore Toccato dai Titani"] = {
391496,
},
["Esplosione del Draghetto"] = {
391497,
411736,
},
["Altofiore Impetuoso"] = {
391498,
},
["Sassifraga Impetuosa"] = {
391499,
},
["Sassifraga Decaduta"] = {
391500,
},
["Sassifraga Gelata"] = {
391501,
},
["Sassifraga Lussureggiante"] = {
391502,
},
["Sassifraga Toccata dai Titani"] = {
391503,
},
["Sassifraga Scompigliata"] = {
391504,
},
["Papavero Bolla Impetuoso"] = {
391505,
},
["Scorzatorta Impetuosa"] = {
391506,
},
["Papavero Bolla Decaduto"] = {
391507,
},
["Scorzatorta Decaduta"] = {
391508,
},
["Papavero Bolla Gelato"] = {
391509,
},
["Scorzatorta Gelata"] = {
391510,
},
["Papavero Bolla Lussureggiante"] = {
391511,
},
["Scorzatorta Lussureggiante"] = {
391512,
},
["Papavero Bolla Toccato dai Titani"] = {
391513,
},
["Scorzatorta Toccata dai Titani"] = {
391514,
},
["Papavero Bolla Scompigliato"] = {
391515,
},
["Scorzatorta Scompigliata"] = {
391516,
},
["Ombelico Eterno"] = {
391517,
391519,
391527,
},
["Ghepardo a Caccia"] = {
391522,
391575,
},
["Ghepardo in Fuga"] = {
391523,
391579,
391580,
},
["Annoying Protowhelp: Target Selector [DNT]"] = {
391524,
},
["Fauci Spalancate di Algeti"] = {
391525,
},
["Proto-Draghetto Fastidioso"] = {
391526,
},
["Mimetizzazione Superiore"] = {
391529,
},
["Fire Breath: Target Selector [DNT]"] = {
391530,
417199,
},
["Taglio della Mano"] = {
391531,
},
["Copertura dell'Imboscata"] = {
391532,
},
["Azzeramento Trappola"] = {
391536,
},
["Guida di Grigiomanto"] = {
391538,
391548,
421440,
421442,
1244546,
},
["Eruzione di Veleno"] = {
391539,
391611,
391617,
},
["[DNT] [IGC] Return to the Seat of the Aspects"] = {
391543,
},
["Marcia dell'Oscurità"] = {
391546,
391547,
},
["Sovraccarico Erba Toccata dai Titani"] = {
391557,
},
["Sovraccarico Erba Scompigliata"] = {
391560,
},
["Sovraccarico Erba Gelata"] = {
391562,
},
["Fishing (Tuskarr Pole + Giant Bobber) [DNT]"] = {
391563,
},
["Sovraccarico Erba Decaduta"] = {
391564,
},
["Brivido Insidioso"] = {
391566,
391568,
},
["Incurante"] = {
391567,
},
["Protezione Tenebrosa"] = {
391571,
},
["Tintura Draconica"] = {
391574,
391662,
},
["Aura Minaccia Ridotta"] = {
391576,
},
["[DNT] RP Combat aura - periodic"] = {
391583,
},
["Sparizione Ghiaccio"] = {
391587,
},
["Lit [DNT]"] = {
391588,
},
["Costolette alla Brace"] = {
391589,
},
["Scura Carbonizzata"] = {
391590,
},
["Tè al Limone di Fogliargenta"] = {
391594,
411178,
},
["Tè alla Cannellacenere"] = {
391596,
},
["Uovo di Rubino Nascente"] = {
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
["Torta di Bacche di Aruunem"] = {
391603,
},
["Costume da Centauro Economico"] = {
391605,
391608,
},
["Creazione Infusione Primordiale Concentrata"] = {
391609,
},
["Venti Vincolanti"] = {
391610,
},
["Spiedino di Boccioli di Petrartiglio"] = {
391615,
},
["Insalata di Sogni Druidica"] = {
391618,
412533,
},
["Punch di Frutto del Drago"] = {
391619,
},
["Aragosta di Azsuna"] = {
391620,
},
["Nube di Veleno Antico"] = {
391621,
},
["Transports - Crew Runs On (DNT)"] = {
391623,
391691,
},
["Arcavino d'Annata Rara"] = {
391624,
},
["Pescegatto Caramellizzato del Capitano"] = {
391626,
},
["Calcio alla Polvere"] = {
391627,
},
["Cocktail di Gamberi Mantide"] = {
391628,
},
["KC: Campfire [DNT]"] = {
391630,
},
["Latte di Capra di Venrik"] = {
391635,
412535,
},
["[DNT] Dust Kick-up Passenger"] = {
391636,
},
["Essenza dell'Ombra di Solethus"] = {
391637,
},
["[DNT] Cancel Dust Kick-up Passenger"] = {
391638,
},
["Minaccia a Tutti i Personaggi"] = {
391639,
},
["[DNT] Start PT Timer"] = {
391640,
},
["Caricato dalla Tempesta"] = {
391989,
394572,
394581,
439476,
},
["Spaghetti di Riso alla Nebbia Marina"] = {
391641,
},
["Piadine Fritte dell'Imperatore"] = {
391643,
},
["Frostbite's KC: Campfire Catch Up Aura [DNT]"] = {
391644,
},
["Peperoni Ripieni di Formaggio"] = {
391645,
412536,
},
["Channel: Red Magic [DNT]"] = {
391646,
},
["Channel: Red Magic Enchant [DNT]"] = {
391647,
},
["Sparaproiettili"] = {
391648,
},
["Bombe Appiccicose"] = {
391650,
404439,
404442,
1262384,
1321570,
},
["Fuoco a Ripetizione"] = {
391651,
},
["Portale Antico: Santuario Ombroso"] = {
391652,
},
["Torta di Pomo d'Oro Piccante"] = {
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
["Panacea di Pannacotta alle Bacche"] = {
391657,
},
["Raccolta Tintura Draconica"] = {
391658,
},
["Flusso di Ghiaccio"] = {
391659,
},
["Stalagmite"] = {
391660,
},
["Channel: Carry Bookstack [DNT]"] = {
391661,
391663,
},
["Espresso Preferito di Moira"] = {
391664,
},
["[DNT] Squish Bug"] = {
391665,
},
["Lancio Tintura Draconica"] = {
391667,
},
["Rifornimenti Corrotti"] = {
391672,
391674,
},
["Won't Light Until RP Is Done [DNT]"] = {
391675,
},
["Destroy Foci (DNT)"] = {
391676,
},
["Mutazione Draconica"] = {
391677,
},
["Bussola Incantata"] = {
391679,
},
["Channel: Read Dragon Book (SitChair) [DNT]"] = {
391680,
},
["Vigore d'Ossidiana"] = {
391681,
},
["Creazione Infusione Primordiale"] = {
391682,
},
["Eating Fish [DNT]"] = {
391687,
},
["Rimozione 1 Energia del Portale"] = {
391692,
},
["Tagliere di Formaggi Raffinati Taladoriano"] = {
391693,
412534,
},
["Aspirazioni d'Epurazione"] = {
391694,
391699,
},
["Corrente Letale"] = {
391696,
391711,
411001,
413562,
},
["[DNT] Self Healing Aura"] = {
391698,
},
["Graffio a Doppio Artiglio"] = {
391700,
},
["Fire Wall Protection (DNT)"] = {
391701,
},
["Gryphon Goggles & Engineering Gear [DNT]"] = {
391708,
},
["Carta di Hearthstone"] = {
391712,
},
["Channel: Look Through Spyglass (Gnome Female) [DNT]"] = {
391721,
},
["Cristallo Abbastanza Ghiacciato"] = {
391728,
},
["Cristallo Moderatamente Ghiacciato"] = {
391729,
},
["Cristallo Veramente Ghiacciato"] = {
391730,
},
["Assalto del Tifone"] = {
391732,
400355,
},
["Kill Credit: Watcher Log Collected + Create Item - OG"] = {
391745,
},
["Kill Credit: Watcher Log Collected Credit Only"] = {
391746,
},
["Petali di Ritherem"] = {
391747,
},
["Barbigli di Cardartiglio"] = {
391748,
},
["Dono del Boschetto"] = {
391749,
},
["Foglie di Terata"] = {
391750,
},
["Bulbi di Campanule dei Fiumi"] = {
391751,
},
["Petali di Dentacuto"] = {
391752,
},
["Bacche Invernali"] = {
391753,
},
["Fungo del Morbo"] = {
391754,
},
["Globo della Faglia"] = {
391756,
},
["Fibre di Asclepiade"] = {
391758,
},
["Bacche di Cipresso"] = {
391759,
},
["Maledizione del Tesoro dei Draghi"] = {
391762,
},
["Estratto di Orchidea Tiziano"] = {
391763,
},
["Estratto di Orchidea Tiziano Magenta"] = {
391764,
},
["Guscio di Magma"] = {
391765,
},
["Fibre Floreali di Viticci"] = {
391766,
},
["Seme di Gratona"] = {
391767,
},
["Radice di Thaldraszus"] = {
391768,
},
["Eruzione del Drago"] = {
391769,
391770,
391771,
391772,
391773,
392540,
},
["Cosa Bolle in Pentola?"] = {
391775,
},
["Comò dei Mantelli Infiniti"] = {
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
["Armadio dei Mantelli di Irathion"] = {
391780,
},
["Strappo delle Ferite Aperte"] = {
391785,
391786,
},
["[DNT] Fish Food"] = {
391787,
},
["Urti Sismici"] = {
391790,
391794,
391795,
391801,
391820,
391826,
391827,
391829,
391830,
393340,
},
["Mantello della Gru Favoloso"] = {
391796,
},
["Dragonwhelp Wear Hat: Witch [DNT]"] = {
391797,
},
["Scettro dello Spettacolo: Aria"] = {
391806,
393353,
393356,
},
["Scettro dello Spettacolo: Terra"] = {
391807,
393369,
393370,
},
["Scettro dello Spettacolo: Ordine"] = {
391808,
393373,
393375,
},
["Ornamento Illusorio - Gelo"] = {
391809,
393410,
},
["Ornamento Illusorio - Aria"] = {
391810,
393415,
},
["Ornamento Illusorio - Terra"] = {
391811,
393422,
},
["Ornamento Illusorio - Ordine"] = {
391812,
393440,
},
["Illusione - Aria Primordiale"] = {
391813,
392448,
},
["Illusione - Terra Primordiale"] = {
391814,
392469,
},
["Illusione - Fuoco Primordiale"] = {
391815,
392473,
},
["Illusione - Gelo Primordiale"] = {
391816,
392475,
},
["Manto della Risolutezza - Replica"] = {
391822,
},
["Gorloc Shore Field Experiment Cancel [DNT]"] = {
391824,
},
["Xing-Ho, Soffio di Yu'lon - Replica"] = {
391831,
},
["Velocidraco del Vento: Armatura Argento e Blu"] = {
391832,
},
["Draco delle Alture: Armatura Argento e Blu"] = {
391834,
},
["Xing-Ho, Soffio di Yu'lon"] = {
391835,
391843,
},
["Dracobrado della Rupe: Armatura Argento e Blu"] = {
391836,
},
["Draco delle Alture: Armatura Acciaio e Giallo"] = {
391845,
},
["Dracobrado della Rupe: Armatura Acciaio e Giallo"] = {
391846,
},
["Jina-Kang, Gentilezza di Chi-Ji - Replica"] = {
391847,
},
["Velocidraco del Vento: Armatura Acciaio e Arancione"] = {
391848,
},
["Jina-Kang, Gentilezza di Chi-Ji"] = {
391857,
},
["Qian-Le, Coraggio di Niuzao - Replica"] = {
391862,
},
["Qian-Le, Coraggio di Niuzao"] = {
391863,
},
["Mantello delle Scelte Sbagliate"] = {
391868,
},
["Strappo dei Tendini"] = {
391871,
},
["Tenacia della Tigre"] = {
391872,
391873,
391874,
},
["Impeto della Disperazione"] = {
391875,
391876,
457067,
457115,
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
["Mantello Energizzato"] = {
391886,
392079,
},
["Stalag-mito"] = {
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
["Mantello Viola Potente"] = {
391897,
},
["Fist Weapon Visual - Drakonid Breaker [DNT]"] = {
391901,
},
["[DNT] Shrink"] = {
391904,
},
["Mantello e Cappuccio Nero Abbinati"] = {
391906,
},
["Carica Ridacchiante"] = {
391913,
391919,
},
["Imboscata Elementale"] = {
391914,
},
["Fiore Fatato Magicamente Incantato"] = {
391949,
},
["Mantello Leggermente Corrotto"] = {
391950,
},
["Scudo Fatato Magicamente Incantato"] = {
391952,
},
["velocità Fatata Magicamente Incantata"] = {
391954,
},
["Lancio Trappola d'Acqua"] = {
391963,
392244,
392247,
},
["Hold Stone Figure [DNT]"] = {
391966,
},
["Pendente Prestigioso della Protezione di Sbrillpip"] = {
391968,
},
["Scudo Protettivo del vento di Sbrillpip"] = {
391973,
},
["Pipspark's Wind Shield of Protection Dummy"] = {
391976,
},
["Superimpeto"] = {
391977,
445030,
},
["Strappavene"] = {
391978,
},
["Carry Rock [DNT]"] = {
391981,
},
["Evocazione: Portale dei Primalisti"] = {
391984,
},
["Dragon Isles All Creatures Spawn Spell (DNT)"] = {
391986,
391987,
},
["Carica Concentrata"] = {
391992,
394582,
},
["Carica Sparsa"] = {
391993,
392196,
394583,
395781,
},
["Bolas Avvolgenti"] = {
391999,
},
["Raszageth Phase Transition Info Dummy"] = {
392000,
},
["Anatroccolo Ben Nutrito"] = {
392001,
392004,
392005,
392157,
},
["Ricompensa Missione: Essenza Imbottigliata"] = {
392002,
},
["Corno Ammaccato di Gruffy"] = {
392008,
},
["Carica di Gruffy"] = {
392009,
392011,
},
["Capra a Sorpresa"] = {
392010,
392064,
},
["Schianto del Golem"] = {
392013,
442924,
442928,
452009,
1239731,
},
["Inseguimento Sismico"] = {
392014,
392015,
392016,
392017,
},
["Clima di Fuoco"] = {
392018,
392028,
},
["Punto di Ebollizione"] = {
392021,
392022,
1265790,
1265968,
1265982,
},
["Djaradin Seduto"] = {
392024,
},
["[DNT] Aggro VO Check"] = {
392026,
},
["Getti Bollenti"] = {
392033,
392035,
392037,
392043,
},
["Burrasca Condensata"] = {
392034,
392048,
392049,
},
["Trascinamento Globo Infranto"] = {
392039,
392040,
},
["Spirito Libero"] = {
392042,
},
["Clima di Ghiaccio"] = {
392044,
392045,
},
["Clima di Tempesta"] = {
392046,
392050,
},
["[Raszageth Debug] Denergize Titan Prisons by 10%"] = {
392047,
},
["Clima di Terra"] = {
392052,
392056,
},
["Battaglia dei Draghi"] = {
392057,
},
["Gong-Lu, Forza di Xuen - Replica"] = {
392067,
},
["Wind - centaur flavor [DNT]"] = {
392068,
392102,
392107,
392112,
},
["Gong-Lu, Forza di Xuen"] = {
392069,
},
["Ping Spirito Caduto"] = {
392070,
},
["Fiori della Spa"] = {
392071,
},
["Mantello Piumato Favoloso"] = {
392074,
},
["[DNT] Ping Softpaw"] = {
392076,
},
["[DNT] Generic Sound Squisher - Object Obliterator"] = {
392077,
1294001,
},
["Gelido"] = {
392078,
},
["[DNT]Energy Display Override Aura"] = {
392081,
},
["Cella Arcana Instabile"] = {
392090,
392100,
392104,
392148,
},
["Serie di Missioni: Arrampicata"] = {
392092,
},
["Serie di Missioni: Catalogazione"] = {
392095,
},
["Sabbie Erosive"] = {
392097,
},
["Fracassatore in Ferro Battuto"] = {
392098,
397432,
397442,
397443,
397444,
},
["Inattività Curativa"] = {
392099,
392101,
392103,
},
["Sabbie Ruggenti"] = {
392106,
392113,
},
["Wearing Hot Springs Lei [DNT]"] = {
392109,
},
["[DNT] Summon Snowman Base"] = {
392114,
},
["Cuordilegno Rigenerativo"] = {
392116,
392117,
},
["[DNT] Achievement Credit - Earth"] = {
392121,
},
["[DNT] Match Size"] = {
392122,
},
["Cosciotto Molto Speziato"] = {
392123,
412531,
},
["Abbraccio del Sogno"] = {
392124,
392146,
392147,
},
["Libro del Teletrasporto"] = {
392130,
392139,
},
["Wearing a Mud mask [DNT]"] = {
392134,
},
["Palla Arcana Instabile"] = {
392136,
392137,
392138,
},
["[DNT] Achievement Credit - Air"] = {
392140,
},
["Sfiati di Lava"] = {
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
["Anatroccolo Avventuriero"] = {
392158,
392246,
},
["Esercito dei Castori"] = {
392159,
392161,
},
["Pietra del Vigore Azzurra"] = {
392164,
392165,
392166,
},
["Ultrafioritura"] = {
392167,
1237197,
1237200,
1237207,
1237210,
1244286,
1244315,
1244331,
1244341,
1244470,
1265301,
1265302,
},
["Abbigliamento della Domenica del Tirisgarde"] = {
392169,
},
["Rosa della Vallata"] = {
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
["Legame Ancestrale"] = {
392197,
392198,
},
["Talismano di Sargha"] = {
392200,
392209,
392210,
},
["Spazzata di Vento"] = {
392207,
},
["Piuma dei Dimenticati"] = {
392208,
},
["[DNT] Get Bone"] = {
392211,
392212,
},
["[DNT] Teleport Visuals"] = {
392213,
},
["Corsa d'Addestramento di Nokhudon"] = {
392215,
},
["Dono del Grifone"] = {
392216,
},
["[DNT] Duckling"] = {
392219,
},
["Urto Primordiale"] = {
392222,
1292435,
1292437,
},
["Raffica di Lava"] = {
392227,
392229,
392230,
400953,
400954,
},
["[DNT] Fishing Rod Kill Credit"] = {
392231,
},
["[DNT] Carry Sack"] = {
392234,
},
["Trofeo del Cacciatore Esperto"] = {
392237,
},
["[DNT] Dracthyr Painting"] = {
392238,
},
["[DNT] Blue Dragon Missile Low"] = {
392240,
},
["Protezione dalla Burrasca"] = {
392241,
},
["[DNT] Wave Plush"] = {
392242,
},
["Aliante della Spa Sogni Sereni"] = {
392245,
393800,
},
["[DNT] Get Plush"] = {
392249,
392251,
392252,
},
["Fioritura Armoniosa"] = {
392256,
},
["Stivali Sismici"] = {
392258,
392260,
},
["Caught in Water Trap [DNT]"] = {
392259,
392266,
},
["Alla Ricerca di Colossali"] = {
392270,
},
["Cacciatore Contro la Selva"] = {
392271,
},
["Rotazione Vigorosa"] = {
392273,
392278,
},
["Migliore Amico di un Cacciatore"] = {
392275,
},
["Alla Ricerca di Colossali, Annullamento"] = {
392276,
},
["Custodia della Progenie"] = {
392277,
392292,
},
["Sbarramento di Pietre"] = {
392280,
392289,
392307,
392308,
392309,
392314,
392662,
392668,
},
["Trama"] = {
392282,
392291,
},
["Colossale Trovato!"] = {
392286,
},
["Raffica d'Acqua"] = {
392293,
392294,
392295,
429766,
429768,
},
["Sputo Scintillante"] = {
392298,
421777,
421778,
},
["Crescita Ridotta"] = {
392301,
},
["Trascinamento Slittino"] = {
392311,
},
["Terreno Lussureggiante"] = {
392315,
},
["Water Trap Visual [DNT]"] = {
392316,
},
["Nuotata nel Fiume"] = {
392317,
392320,
392321,
392596,
394028,
},
["Colpo d'Ala Frantumante"] = {
392323,
},
["Estrazione Cataclismica"] = {
392324,
},
["Verdefilia"] = {
392325,
392329,
},
["Incornata Sanguinaria"] = {
392330,
392332,
},
["Water Beam [DNT]"] = {
392333,
},
["Spargimento della Tempesta"] = {
392335,
392339,
},
["Cazzotto Cataclismico"] = {
392340,
392359,
392376,
},
["Consumo Bevanda Ohn alla Goccia"] = {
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
["Contusione di Lava"] = {
392347,
392472,
},
["[DNT] Have Book"] = {
392348,
},
["Dracthyr Wearing Sunglasses [DNT]"] = {
392350,
},
["Maschera di Fango Vivente"] = {
392351,
},
["[DNT] Paige Test appearance"] = {
392353,
},
["Kill Credit: Dragonriding [DNT]"] = {
392354,
},
["Riforestazione"] = {
392356,
392360,
},
["Armatura Meccanica"] = {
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
["Arma Terrestre"] = {
392375,
},
["[DNT] Dracthyr Initial Login (Template Only)"] = {
392377,
},
["Dama Piumadegna"] = {
392380,
},
["Impatto Straziante"] = {
392383,
392385,
392386,
392387,
},
["Mistura Fatale"] = {
392384,
},
["Fauci di Fuoco"] = {
392394,
395292,
},
["Mandibole del Tuono"] = {
392395,
395303,
},
["Recupero di Stoffe delle Isole dei Draghi"] = {
392396,
},
["Rastrelliera di Pergamene"] = {
392397,
},
["Detonazione della Nube Tempestosa"] = {
392398,
392399,
1313127,
},
["Capsula di Mana Sigillata dal Vento"] = {
392409,
392421,
},
["Affondo dello Scarabeo"] = {
392411,
392412,
},
["Carica dello Scarabeo"] = {
392413,
392414,
392416,
},
["Pile di Ghiaccio"] = {
392417,
},
["Apertura del Sigillo"] = {
392418,
},
["Arco di Sartaq Contaminato"] = {
392419,
},
["Aiuto per Habb"] = {
392422,
392429,
},
["Telecomando della Barca Galleggiante con Ruote"] = {
392427,
},
["Risveglio Terra"] = {
392436,
395960,
403209,
},
["[DNT] Shield Equipped"] = {
392437,
},
["Anatroccolo"] = {
392439,
392441,
},
["Scuoiatura del Cuoio"] = {
392440,
},
["Rabbia del Montone"] = {
392442,
},
["Combo"] = {
392443,
392444,
392446,
392447,
392483,
395026,
},
["Scuoiatura delle Scaglie"] = {
392445,
},
["Contusione Terrena"] = {
392449,
},
["Set: Maglia del Cavalcadraghi Glorioso"] = {
392450,
},
["Testata Arrabbiata"] = {
392455,
392458,
},
["Cip!"] = {
392456,
},
["Scatto Arrabbiato"] = {
392459,
392460,
392461,
392462,
392464,
},
["[DNT] Fear Self"] = {
392463,
},
["[DNT] Growlbossify Success"] = {
392468,
},
["Preparazione Esca"] = {
392470,
},
["Infusione di Terra"] = {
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
["Giro di Lava"] = {
392480,
},
["[DNT] Bow of Sartaq visual"] = {
392485,
},
["Spostamento Spirituale"] = {
392492,
392497,
392512,
},
["[DNT] Summon Bread"] = {
392494,
},
["[DNT] Throw Bread"] = {
392495,
},
["Set: Vessillo del Signore Runico Corrotto"] = {
392499,
},
["Set: Tenuta da Battaglia del Protettore di Val'sharah"] = {
392500,
},
["[DNT] Achievement Credit - Nesingwary 001"] = {
392501,
},
["Set: Cuoio del Predatore Silvano"] = {
392502,
},
["Nutrimento Anatroccolo"] = {
392504,
},
["Controllo Barca sull'Acqua"] = {
392506,
},
["Necroratore"] = {
392507,
},
["[DNT] Entrance Convo"] = {
392515,
},
["[DNT] Full Absorb Storm Damage"] = {
392516,
},
["Anatroccolo Ripieno"] = {
392517,
},
["[DNT]Grimrail Assault Skip Protection"] = {
392518,
},
["Sorseggio Tè"] = {
392520,
392702,
1270881,
},
["Evocazione: Eruzione del Drago"] = {
392521,
},
["Set: Maglia Inanellata dell'Invocatore delle Maree"] = {
392522,
},
["Decharge Essence [DNT]"] = {
392523,
},
["Dardo dell'Essenza"] = {
392524,
1261997,
1262001,
},
["Carica a Salto del Drospetto"] = {
392525,
},
["Set: Divisa Vincolata dal Vuoto"] = {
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
["Contatore Imprese"] = {
392528,
},
["Lancia di Tolui Contaminata"] = {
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
["Triste e Infuriato"] = {
392538,
},
["Eruzione Terrestre"] = {
392539,
392545,
394470,
394473,
394476,
397466,
412249,
412260,
412263,
412580,
412581,
},
["Ascia di Berke Contaminata"] = {
392541,
},
["Set: Tenuta Feroce Vincolata dal Vuoto"] = {
392551,
},
["[DNT] Find Bread (Quest)"] = {
392558,
},
["Count Harpooners (DNT)"] = {
392560,
},
["Distruzione Turbinante"] = {
392561,
392563,
392565,
},
["[DNT] War Axe of Berke visual"] = {
392567,
},
["Sangue Fuso"] = {
392569,
392570,
407706,
410643,
410651,
1306111,
},
["Fracassatore Cosmetico in Ferro Battuto"] = {
392571,
},
["Evocazione: Nubi Tonanti Primordiali"] = {
392573,
392574,
392575,
1307502,
1307511,
},
["Boato del Tuono"] = {
392576,
435222,
435607,
435615,
436793,
},
["Balzo Spaccapietra"] = {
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
["Rilevatore d'Essenza"] = {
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
["Incendio Armamenti"] = {
392594,
},
["Navigazione verso Iskaara"] = {
392595,
},
["Inserimento Codice di Aggiramento"] = {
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
["Set: Abiti del Sorvegliante Solenne"] = {
392601,
},
["Compendio dell'Amore"] = {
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
["Consumo Antipasti"] = {
392618,
423222,
},
["Consumo Piatto di Frutta"] = {
392619,
423218,
},
["Sorseggio Vino"] = {
392620,
},
["Scaglie Scintillanti"] = {
392622,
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
["Soffio Polverizzante"] = {
392631,
392633,
392635,
},
["Greeter Flowers On [DNT]"] = {
392632,
},
["Attesa della Scaglia di Drago Frastagliata"] = {
392634,
},
["[DNT] Dragonspawn Cooking"] = {
392637,
},
["Wearing Hot Springs Sunglasses [DNT]"] = {
392639,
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
["Nettare Luminoso"] = {
392647,
},
["Specializzazione in Runografia Appresa"] = {
392652,
},
["Specializzazione in Conciatura Appresa"] = {
392654,
},
["Specializzazione in Estrazione Appresa"] = {
392655,
},
["[DNT] Flying from Archives to Assembly"] = {
392658,
392664,
392667,
},
["Salto Devastante"] = {
392660,
},
["Maschera Trofeo dei Djaradin"] = {
392661,
392690,
},
["Liberazione Aquilone della Speranza"] = {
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
["Spruzzo Massiccio"] = {
392675,
},
["Perform Actionset [DNT]"] = {
392676,
},
["Vortice di Ghiaccio"] = {
392681,
392682,
392684,
},
["Kite Rope [DNT]"] = {
392683,
},
["Detonazione Assordante"] = {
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
["Orgoglio dei Verrospino"] = {
392692,
},
["Lancio Fiore di Papavero"] = {
392693,
},
["Unique Creature Ping - 1 (DNT)"] = {
392694,
},
["Catene Gelide"] = {
392695,
1231016,
},
["Gabbia dell'Anima Vuota"] = {
392697,
},
["Seme delle Anime Rinnovate"] = {
392700,
},
["[DNT] Frost Tomb Warning Aura"] = {
392705,
392723,
},
["Unique Creature Ping - 2 (DNT)"] = {
392706,
},
["Set: Maglia della Tenuta Feroce dei Dracthyr d'Ossidiana"] = {
392707,
},
["[DNT] Dragonspawn Taking Notes"] = {
392710,
},
["Tè del Dolcesonno"] = {
392726,
},
["Tè di Papavero Bolla"] = {
392727,
},
["Taglio Graffiante"] = {
392734,
404945,
},
["Effetto di Fuoco"] = {
392736,
},
["Effetto Cura"] = {
392746,
},
["Set: Paramenti di Stoffa di Sabellian"] = {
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
["Potenziamento di Lancio"] = {
392752,
392886,
401659,
},
["Evocazione: Totem del Decadimento"] = {
392754,
392755,
},
["Soffio di Tempesta"] = {
392757,
1293154,
1293155,
1293167,
1293175,
1293176,
1293178,
},
["Frantumazione Elementale: Aria"] = {
392761,
},
["Balzo del Montone"] = {
392762,
392764,
392765,
392766,
},
["FX - Test - ScreenEffect - SK"] = {
392767,
},
["Attesa della Scaglia di Drago Ribelle"] = {
392770,
},
["Turbine Glaciale"] = {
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
["Assalti Crudeli"] = {
392777,
},
["Berserker Schiumante"] = {
392792,
392793,
},
["Unique Creature Ping - 3 (DNT)"] = {
392798,
},
["Elmo Aiutante di Cornosaldo"] = {
392799,
},
["Unique Creature Ping - 4 (DNT)"] = {
392801,
},
["Mangiatempeste Localizzata"] = {
392802,
},
["Capra Perturbante"] = {
392806,
392874,
},
["Disruptive Goat: Target Selector [DNT]"] = {
392807,
},
["Unique Creature Area Trigger (DNT)"] = {
392811,
},
["Frantumazione Elementale: Terra"] = {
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
["Frantumazione Elementale: Fuoco"] = {
392819,
},
["Frantumazione Elementale: Gelo"] = {
392820,
},
["Frantumazione Elementale: Ordine"] = {
392821,
},
["Trascinamento Arpione, Lava"] = {
392822,
},
["Release Fish [DNT]"] = {
392823,
},
["Gang del Super Shellkhan"] = {
392825,
392827,
},
["Interact  (Summon Trained Magamammoth )"] = {
392830,
392831,
392834,
},
["Bagno di Fango"] = {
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
["Divoramento Famelico"] = {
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
["Set: Catene Vincolate dal Vuoto"] = {
392850,
},
["[DNT] QA Test +5% Block Chance"] = {
392851,
},
["Evocazione: Colossale"] = {
392861,
396633,
},
["[DNT] Cancel Conversation 1"] = {
392865,
},
["Belato Infernale"] = {
392867,
392870,
},
["Set: Tenuta da Guerra Vincolata dal Vuoto"] = {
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
["Nutrimento Frenetico"] = {
392884,
},
["Bar Gossip Suppression [DNT]"] = {
392887,
},
["Panico da Picnic"] = {
392889,
392892,
392893,
},
["Channel: Blue Beam to Target [DNT]"] = {
392890,
},
["Buona Fredda"] = {
392894,
},
["[DNT] Kul Tiras Tankard Cosmetic"] = {
392895,
},
["Montagna Indurita"] = {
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
["Espulsione Vigorosa"] = {
392900,
},
["Channel: Spell Practice - Blue [DNT]"] = {
392901,
},
["[DNT]Stun Boss"] = {
392905,
408906,
},
["Apparizione della Montagna"] = {
392909,
},
["Obiezione Intensa"] = {
392910,
},
["Spirito Incrollabile"] = {
392911,
},
["Lightning Shield Bunny [DNT]"] = {
392912,
},
["Goblin Trap Appearance [DNT]"] = {
392913,
},
["Consapevolezza Divina"] = {
392914,
},
["Emergenza Incendiaria"] = {
392926,
},
["Temperatura Doppia"] = {
392927,
},
["Devozione di Tirion"] = {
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
["Cavalcata Folle"] = {
392932,
392933,
392934,
},
["Conversation Aura: Talk Only - upper body [DNT]"] = {
392942,
396209,
},
["Trattato Draconico sulla Scuoiatura"] = {
392944,
},
["Caos Fiammeggiante"] = {
392945,
392971,
392977,
392981,
392984,
},
["Lancio Sale"] = {
392946,
392947,
},
["[DNT] Ping Slurpo to Spawn"] = {
392948,
},
["[DNT] Toss Salt"] = {
392949,
},
["Salvezza Sconfinata"] = {
392951,
},
["Fiamma Mietitrice"] = {
392953,
392955,
},
["Infusioni Infuse"] = {
392961,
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
["Esca Piccante"] = {
392978,
},
["[DNT] Standing in Fishing Spot"] = {
392980,
},
["Altocielo"] = {
392991,
393048,
},
["Lava Silente"] = {
392992,
},
["Striscia di Giada"] = {
392994,
},
["Provviste Arcanostabilizzate"] = {
392998,
},
["Istinti della Bolla"] = {
393003,
393015,
},
["Scatto Mareale"] = {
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
["Pelle Sensibile"] = {
393008,
},
["Maestria: Invocazione Astrale"] = {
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
["Favolosità Totale"] = {
393021,
},
["Mano Celestiale Migliorata"] = {
393027,
},
["Set: Cuoio dell'Esploratore Kvaldir"] = {
393028,
},
["Lanci Furiosi"] = {
393029,
},
["Scudo Benedetto Migliorato"] = {
393030,
},
["Set: Tenuta da Guerra del Berserker Helarjar"] = {
393032,
},
["Tè della Fiamma Serena"] = {
393034,
},
["Forza nell'Avversità"] = {
393038,
393071,
},
["Tocco del Cielo"] = {
393047,
405044,
},
["Sfinimento del Tocco del Cielo"] = {
393050,
},
["Piranha Millemorsi"] = {
393059,
},
["Pesce Scorpione Ceruleo"] = {
393060,
},
["Falena di Mare"] = {
393061,
},
["Testa di Drago Temporale"] = {
393062,
},
["Sgombro Panzascaglia"] = {
393063,
},
["Corifena delle Isole"] = {
393064,
},
["Tonno Pinnabrina"] = {
393066,
},
["Plesiosauro del Magma"] = {
393067,
},
["Saltatore Prismatico"] = {
393068,
},
["[DNT] Ride Minecart Ready"] = {
393069,
},
["New Class Order"] = {
393070,
},
["Potenziamento Equipaggiamento PvP"] = {
393073,
},
["Medaglia d'Onore"] = {
393075,
432163,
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
["Riallineamento della Linea di Faglia"] = {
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
["Tecnica Proibita"] = {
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
["Fervido Difensore Migliorato"] = {
393114,
},
["OnLunkerr Handler (Harpooned!) (threat reduction)"] = {
393119,
407575,
},
["Ciclone Vagante"] = {
393122,
393204,
393211,
},
["Eruzione di Fango"] = {
393143,
393148,
393149,
393207,
393209,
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
["Corona della Tempesta"] = {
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
["Harpoon Beam Test"] = {
393205,
},
["Scarica Tonante"] = {
393206,
},
["Sfinimento Elementale"] = {
393208,
},
["Trasporto Uovo di Ohuna"] = {
393210,
},
["Tempesta Fiammeggiante"] = {
393213,
393215,
393217,
},
["[DNT] Stalker: Achievement Visual"] = {
393214,
},
["Begin Misty Vale Stage 7AB Quests"] = {
393216,
},
["Hellish Bleat [DNT]"] = {
393219,
},
["Deposito Uovo"] = {
393220,
},
["Sentiero del Retaggio del Guardiano"] = {
393222,
},
["Acclamazione!"] = {
393223,
},
["[DNT] Drakonid Lifting"] = {
393247,
393257,
393260,
396871,
396878,
},
["Rianimazione Compagno Infetto"] = {
393250,
},
["Accelerazione Disperata"] = {
393251,
},
["Apprendista di Iskaara"] = {
393254,
393255,
},
["Segreto del Difensore della Covata"] = {
393256,
},
["Guida Apprendista"] = {
393261,
},
["Sentiero delle Pianure Scompigliate"] = {
393262,
},
["[DNT] Dracthyr Visage F Painting"] = {
393264,
},
["Soffio di Roccia"] = {
393266,
408622,
413993,
413996,
414001,
414007,
414009,
},
["Sentiero dei Boschi Marcescenti"] = {
393267,
},
["Happy Hornswog [DNT]"] = {
393269,
},
["[DNT] Eclipse Lake - WQ 01 - Ping - 3"] = {
393272,
},
["Sentiero del Diploma Draconico"] = {
393273,
},
["[DNT] Worldstate Event periodic"] = {
393275,
},
["Sentiero del Tesoro d'Ossidiana"] = {
393276,
},
["Sentiero dei Segreti Arcani"] = {
393279,
},
["[DNT] Instruct Apprentice - Override Button"] = {
393281,
},
["Sentiero del Bacino Titanico"] = {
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
["Saggezza di Khadin"] = {
393294,
},
["Dominatore di Gelobattuto"] = {
393295,
},
["Punizione Gelida"] = {
393296,
393297,
},
["Piagnucolio"] = {
393301,
410374,
},
["Pugno di Fuoco"] = {
393302,
426869,
},
["Schegge di Roccia"] = {
393306,
458672,
458673,
},
["Punizione Infuocata"] = {
393309,
393310,
393311,
393312,
393313,
},
["Eradicatore Frangifiamma"] = {
393314,
},
["[DNT]Arctic Slam AI Aura"] = {
393316,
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
["Incubazione dell'Ohuna"] = {
393322,
},
["[DNT] Tuskarr Apprentice Collecting"] = {
393323,
},
["Carica dei Nokhud"] = {
393324,
393325,
},
["Gelo Maledetto"] = {
393326,
},
["Soffio Congelato"] = {
393327,
},
["Despawn Missiles (DNT)"] = {
393329,
},
["Proto-Draghetto d'Ossidiana"] = {
393330,
},
["Aggressione Implacabile"] = {
393334,
393348,
393358,
393407,
},
["Frana"] = {
393336,
393350,
393351,
393362,
393386,
394843,
394853,
394865,
},
["Tempesta Concentrata"] = {
393337,
393532,
393533,
428374,
428375,
428376,
471424,
471425,
},
["[DNT] Eclipse Lake - WQ 01 - Ping - 4"] = {
393338,
},
["[DNT] Eclipse Lake - WQ 01 - Ping - 5"] = {
393342,
},
["Marcia degli Anatroccoli"] = {
393345,
393346,
393347,
393352,
},
["In Scenario Area"] = {
393349,
},
["[DNT] Jump to Pedestal"] = {
393354,
},
["Spirito Tranquillo"] = {
393357,
},
["[DNT] Aura: In Area Trigger"] = {
393360,
397328,
397344,
},
["Essenza della Tempesta Concentrata"] = {
393365,
},
["Disidratazione"] = {
393366,
},
["Soffio Fenditerra"] = {
393367,
393385,
},
["Protocollo di Destabilizzazione"] = {
393368,
},
["Guida di Cenarius"] = {
393371,
393374,
393381,
393418,
},
["Correttamente Nutrito"] = {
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
["Filo di Lama Rovente"] = {
393396,
},
["Scarica di Chi"] = {
393400,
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
["Scudo Difensore di Draconium"] = {
393404,
},
["Fiamma Rubata"] = {
393405,
},
["Slancio Ventoso"] = {
393408,
393412,
},
["Danza dei Venti"] = {
393413,
},
["Guida di Ursoc"] = {
393414,
},
["Grandascia di Draconium"] = {
393416,
},
["[DND] Cancel Not Valid for Storms"] = {
393423,
},
["[DNT] Ping Crystalspine Winner"] = {
393424,
},
["Artigli Lampeggianti"] = {
393427,
},
["[DNT] Ping Crystalspine Winner's pet"] = {
393428,
},
["Punizione della Tempesta"] = {
393429,
393431,
393452,
},
["Raffica Forte"] = {
393439,
},
["Crow's Nest [DNT]"] = {
393445,
393473,
},
["On Rugged Dragonscale [DNT]"] = {
393447,
},
["Volontario di Vedetta"] = {
393450,
393474,
},
["Scaglie Indurite"] = {
393453,
441180,
},
["Tempo del Sogno di Smeraldo"] = {
393455,
},
["Depredatore Forgiato dalla Tempesta"] = {
393459,
},
["Disarm (visual)"] = {
393461,
},
["Annuncio del Tempo della Corsa"] = {
393462,
393529,
},
["Rappresaglia Selvaggia"] = {
393465,
},
["Don't Fight Me [DNT]"] = {
393466,
},
["Vedetta della Scaglia di Drago Frastagliata"] = {
393468,
},
["Ritorno sul Ponte"] = {
393469,
393477,
},
["Vedetta della Scaglia di Drago Ribelle"] = {
393475,
},
["Ruspa"] = {
393476,
393478,
1266275,
1266286,
},
["On Defiant Dragonscale [DNT]"] = {
393479,
},
["Zona di Morte"] = {
393480,
459919,
459921,
1232952,
},
["Impostazione Mappa Chiave del Potere: Bastioni di Roccianera Superiori"] = {
393481,
},
["Impostazione Mappa Chiave del Potere: Verdeterno"] = {
393482,
},
["Impostazione Mappa Chiave del Potere: Necropoli dei Torvaluna"] = {
393483,
},
["Impostazione Mappa Chiave del Potere: Auchindoun"] = {
393484,
},
["Impostazione Mappa Chiave del Potere: Miniere dei Magliorosso"] = {
393485,
},
["Impostazione Mappa Chiave del Potere: Vetta dei Cieli"] = {
393486,
},
["Impostazione Mappa Chiave del Potere: Tempio della Serpe di Giada"] = {
393487,
},
["Impostazione Mappa Chiave del Potere: Birrificio Triplo Malto"] = {
393488,
},
["Impostazione Mappa Chiave del Potere: Porta del Sole Calante"] = {
393489,
},
["Impostazione Mappa Chiave del Potere: Monastero degli Shandaren"] = {
393490,
},
["Impostazione Mappa Chiave del Potere: Assedio al Tempio di Niuzao"] = {
393491,
},
["Impostazione Mappa Chiave del Potere: Palazzo Mogu'shan"] = {
393492,
},
["Impostazione Mappa Chiave del Potere: Scholomance"] = {
393493,
},
["Impostazione Mappa Chiave del Potere: Sale Scarlatte"] = {
393494,
},
["Impostazione Mappa Chiave del Potere: Monastero Scarlatto"] = {
393495,
},
["Impostazione Mappa Chiave del Potere: Accademia di Algeth'ar"] = {
393496,
},
["Impostazione Mappa Chiave del Potere: Sale dell'Infusione"] = {
393497,
},
["Impostazione Mappa Chiave del Potere: Conca dei Felcepelle"] = {
393498,
},
["Impostazione Mappa Chiave del Potere: Cripta Azzurra"] = {
393499,
},
["Impostazione Mappa Chiave del Potere: Offensiva dei Nokhud"] = {
393500,
},
["Impostazione Mappa Chiave del Potere: Neltharus"] = {
393501,
},
["Impostazione Mappa Chiave del Potere: Pozze della Vita di Rubino"] = {
393502,
},
["Impostazione Mappa Chiave del Potere: Uldaman: Eredità di Tyr"] = {
393503,
},
["Trappola Inversa"] = {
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
["Colata Ardente"] = {
393510,
393511,
393512,
393526,
408635,
409091,
413075,
},
["Simulazione d'Instabilità"] = {
393515,
393516,
},
["Event if Q03a/b Both Done [DNT]"] = {
393517,
394039,
},
["Urto Riscaldato"] = {
393521,
393522,
393524,
393525,
393552,
},
["Trappola di Marciume"] = {
393527,
393535,
393545,
},
["Channel: Carry Bookstack Upper [DNT]"] = {
393530,
},
["Atmosfera Congelante"] = {
393531,
393544,
},
["[DNT] Scalewatch Caverns - WQ 01 - Kill Credit"] = {
393534,
},
["Percorso del Fuoco"] = {
393537,
393539,
393546,
393548,
393567,
393577,
393578,
393581,
},
["10.0 Sound"] = {
393541,
},
["Spazzata Burrascosa"] = {
393547,
},
["Ispirazione Primordiale"] = {
393549,
},
["Soffio di Catena di Fulmini"] = {
393556,
393557,
393559,
393560,
393564,
},
["Inceneritore della Scheggia Cinerea"] = {
393573,
393576,
},
["Inceneritore di Fuoco"] = {
393582,
},
["Martello del Maestro"] = {
393583,
393853,
396958,
455533,
1224093,
},
["Spazzata con Corno"] = {
393584,
},
["Sparizione Oggetti del Mercante"] = {
393591,
},
["Evocazione: Nucleo d'Energia Frammentato"] = {
393600,
},
["Combustione Violenta"] = {
393604,
393612,
393749,
398204,
398985,
422484,
},
["Inghiottimento Vitale"] = {
393607,
},
["Cavaliere della Morte del Sangue, Set di Classe, 2 Pezzi"] = {
393621,
},
["Cavaliere della Morte del Sangue, Set di Classe, 4 Pezzi"] = {
393622,
},
["Cavaliere della Morte del Gelo, Set di Classe, 2 Pezzi"] = {
393623,
},
["Cavaliere della Morte del Gelo, Set di Classe, 4 Pezzi"] = {
393624,
},
["[DNT] Scalewatch Caverns - WQ 01 - Take Key"] = {
393625,
},
["Cavaliere della Morte dell'Empietà, Set di Classe, 2 Pezzi"] = {
393626,
},
["Cavaliere della Morte dell'Empietà, Set di Classe, 4 Pezzi"] = {
393627,
394896,
},
["Cacciatore di Demoni della Rovina, Set di Classe, 2 Pezzi"] = {
393628,
},
["Cacciatore di Demoni della Rovina, Set di Classe, 4 Pezzi"] = {
393629,
},
["Cacciatore di Demoni della Vendetta, Set di Classe, 2 Pezzi"] = {
393630,
},
["Cacciatore di Demoni della Vendetta, Set di Classe, 4 Pezzi"] = {
393631,
},
["Druido dell'Equilibrio, Set di Classe, 2 Pezzi"] = {
393632,
},
["Druido dell'Equilibrio, Set di Classe, 4 Pezzi"] = {
393633,
},
["Druido Aggressore Ferino, Set di Classe, 2 Pezzi"] = {
393635,
},
["Druido Aggressore Ferino, Set di Classe, 4 Pezzi"] = {
393636,
},
["Druido Guardiano Ferino, Set di Classe, 2 Pezzi"] = {
393637,
},
["Druido Guardiano Ferino, Set di Classe, 4 Pezzi"] = {
393638,
},
["Druido della Rigenerazione, Set di Classe, 2 Pezzi"] = {
393639,
},
["Druido della Rigenerazione, Set di Classe, 4 Pezzi"] = {
393641,
},
["Evocatore della Devastazione, Set di Classe, 2 Pezzi"] = {
393642,
},
["Evocatore della Devastazione, Set di Classe, 4 Pezzi"] = {
393643,
},
["Evocatore della Conservazione, Set di Classe, 2 Pezzi"] = {
393644,
},
["Evocatore della Conservazione, Set di Classe, 4 Pezzi"] = {
393645,
},
["Cacciatore dell'Affinità Animale, Set di Classe, 2 Pezzi"] = {
393646,
},
["Cacciatore dell'Affinità Animale, Set di Classe, 4 Pezzi"] = {
393647,
},
["Cacciatore della Precisione di Tiro, Set di Classe, 2 Pezzi"] = {
393648,
},
["Cacciatore della Precisione di Tiro, Set di Classe, 4 Pezzi"] = {
393649,
},
["Cacciatore della Sopravvivenza, Set di Classe, 2 Pezzi"] = {
393650,
},
["Cacciatore della Sopravvivenza, Set di Classe, 4 Pezzi"] = {
393652,
},
["Mago Arcano, Set di Classe, 2 Pezzi"] = {
393653,
},
["Mago Arcano, Set di Classe, 4 Pezzi"] = {
393654,
},
["Mago del Fuoco, Set di Classe, 2 Pezzi"] = {
393655,
},
["Mago del Fuoco, Set di Classe, 4 Pezzi"] = {
393656,
},
["Mago del Gelo, Set di Classe, 2 Pezzi"] = {
393657,
},
["Mago del Gelo, Set di Classe, 4 Pezzi"] = {
393658,
},
["Monaco Mastro Birraio, Set di Classe, 2 Pezzi"] = {
393659,
},
["Monaco Mastro Birraio, Set di Classe, 4 Pezzi"] = {
393660,
},
["Monaco del Misticismo, Set di Classe, 2 Pezzi"] = {
393661,
},
["Monaco del Misticismo, Set di Classe, 4 Pezzi"] = {
393663,
},
["Monaco dell'Impeto, Set di Classe, 2 Pezzi"] = {
393666,
},
["Perforazione Montagnosa"] = {
393667,
393669,
393671,
393676,
393680,
393687,
393694,
},
["Monaco dell'Impeto, Set di Classe, 4 Pezzi"] = {
393668,
},
["Paladino Sacro, Set di Classe, 2 Pezzi"] = {
393670,
},
["Paladino Sacro, Set di Classe, 4 Pezzi"] = {
393672,
},
["Paladino della Protezione, Set di Classe, 2 Pezzi"] = {
393673,
},
["Paladino della Protezione, Set di Classe, 4 Pezzi"] = {
393674,
},
["Paladino del Castigo, Set di Classe, 2 Pezzi"] = {
393675,
},
["Paladino del Castigo, Set di Classe, 4 Pezzi"] = {
393677,
},
["Sacerdote della Disciplina, Set di Classe, 2 Pezzi"] = {
393679,
},
["Sacerdote della Disciplina, Set di Classe, 4 Pezzi"] = {
393681,
},
["Sacerdote Sacro, Set di Classe, 2 Pezzi"] = {
393682,
},
["Sacerdote Sacro, Set di Classe, 4 Pezzi"] = {
393683,
},
["Sacerdote dell'Ombra, Set di Classe, 2 Pezzi"] = {
393684,
},
["Sacerdote dell'Ombra, Set di Classe, 4 Pezzi"] = {
393685,
},
["Frammento Infranto"] = {
393686,
1236704,
1236713,
},
["Sciamano Elementale, Set di Classe, 2 Pezzi"] = {
393688,
},
["Sciamano Elementale, Set di Classe, 4 Pezzi"] = {
393690,
},
["Sciamano del Potenziamento, Set di Classe, 2 Pezzi"] = {
393691,
},
["Sciamano del Potenziamento, Set di Classe, 4 Pezzi"] = {
393693,
},
["Sciamano della Rigenerazione, Set di Classe, 2 Pezzi"] = {
393695,
},
["Bollitore Evocato"] = {
393696,
394079,
394113,
},
["Sciamano della Rigenerazione, Set di Classe, 4 Pezzi"] = {
393697,
},
["Stregone dell'Afflizione, Set di Classe, 2 Pezzi"] = {
393698,
},
["Stregone dell'Afflizione, Set di Classe, 4 Pezzi"] = {
393699,
},
["Stregone della Demonologia, Set di Classe, 2 Pezzi"] = {
393701,
},
["Stregone della Demonologia, Set di Classe, 4 Pezzi"] = {
393702,
},
["Stregone della Distruzione, Set di Classe, 2 Pezzi"] = {
393703,
},
["Stregone della Distruzione, Set di Classe, 4 Pezzi"] = {
393704,
},
["Guerriero Armi, Set di Classe, 2 Pezzi"] = {
393705,
},
["Guerriero Armi, Set di Classe, 4 Pezzi"] = {
393706,
},
["Guerriero della Furia, Set di Classe, 2 Pezzi"] = {
393708,
},
["Guerriero della Furia, Set di Classe, 4 Pezzi"] = {
393709,
},
["Guerriero della Protezione, Set di Classe, 2 Pezzi"] = {
393710,
},
["Guerriero della Protezione, Set di Classe, 4 Pezzi"] = {
393711,
},
["Perforacuori"] = {
393718,
},
["Terra Scottata"] = {
393720,
393723,
},
["Picchiata di Burrasca"] = {
393722,
393772,
393773,
},
["Ladro dell'Assassinio, Set di Classe, 2 Pezzi"] = {
393724,
},
["Ladro dell'Assassinio, Set di Classe, 4 Pezzi"] = {
393725,
},
["Water Missile [DNT]"] = {
393726,
},
["Ladro Fuorilegge, Set di Classe, 2 Pezzi"] = {
393727,
},
["Ladro Fuorilegge, Set di Classe, 4 Pezzi"] = {
393728,
},
["Ladro della Scaltrezza, Set di Classe, 2 Pezzi"] = {
393729,
},
["Ladro della Scaltrezza, Set di Classe, 4 Pezzi"] = {
393730,
},
["Ululato da Battaglia"] = {
393731,
},
["Dracthyr: Azure Strike [DNT]"] = {
393733,
},
["Martello Rovente"] = {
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
["Espulsioni Fiammeggianti"] = {
393742,
393754,
},
["Bocciolo Languido"] = {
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
["Apparizioni della Montagna"] = {
393748,
},
["Fully Repair (DNT)"] = {
393757,
396604,
},
["Via del Valore Dimostrato"] = {
393764,
},
["Via della Gran Magistra"] = {
393766,
},
["Event if Expansion Live [DNT]"] = {
393770,
},
["Soffio di Magma"] = {
393783,
393784,
},
["Impeto del Chi"] = {
393786,
},
["Modalità Avventura"] = {
393788,
},
["Modifica: Correttori Vitali di Arciluce"] = {
393796,
},
["Sistemi di Difesa Attivati"] = {
393798,
},
["[DNT] Coulisa Flavor - Entrance"] = {
393805,
},
["Torrente di Terra"] = {
393806,
393808,
},
["Spruzzo Congelante"] = {
393810,
396738,
},
["Ragnatela Congelata"] = {
393813,
},
["Water Spout (DNT)"] = {
393814,
},
["Protocollo d'Osservazione"] = {
393816,
},
["Schegge Rinforzate"] = {
393817,
},
["Colpo di Corno"] = {
393820,
},
["Putting on Hot Springs Sunglasses [DNT]"] = {
393821,
},
["Sforzo Interno"] = {
393822,
},
["Ricarica Correttori Vitali di Arciluce"] = {
393829,
},
["Taglio Fuso"] = {
393830,
393842,
},
["Veleno Congelante"] = {
393835,
393843,
},
["Conchiglia Asfissiante"] = {
393836,
395652,
395655,
},
["[DNT] Force Mount into Ready Anim"] = {
393837,
},
["Straziapiume dei Qalashi"] = {
393839,
394390,
},
["Ira di Ashkaz"] = {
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
["Piattaforma di Salto dei Titani Disattivata"] = {
393854,
},
["Richiamo Sentinelle"] = {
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
["Piattaforma di Salto dei Titani - Dalla Terra al Fuoco"] = {
393863,
},
["Trappola di Denti"] = {
393864,
393865,
393867,
},
["Globo della Scaglia d'Ossidiana"] = {
393866,
393893,
393896,
},
["Cura Rapida Migliorata"] = {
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
["Morte Lesta"] = {
394309,
},
["Processione dei Centauri dell'Isola di Smeraldo"] = {
393874,
},
["Summon Reverse Polymorphic Rune [DNT]"] = {
393875,
},
["[DNT] Ruby Gardener - Digging Action"] = {
393877,
393878,
},
["Fiamme Spazzanti"] = {
393880,
393881,
393882,
},
["Piattaforma di Salto dei Titani - Dal Fuoco alla Terra"] = {
393883,
},
["Zeldis Flung [DNT]"] = {
393885,
},
["Disperazione Infuocata"] = {
393886,
393892,
},
["Piattaforma di Salto dei Titani - Dalla Terra al Gelo"] = {
393887,
},
["Piattaforma di Salto dei Titani - Dal Gelo alla Terra"] = {
393889,
},
["Danni della Carta Invertiti"] = {
393891,
},
["Elmo della Veglia"] = {
393900,
},
["Portale: Boss della Cripta Azzurra 01"] = {
393902,
},
["[DNT] All Whelpling Conditional Name Override"] = {
393904,
},
["Frammentazione Titanica"] = {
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
["Ordini di Guerra"] = {
393933,
},
["Barriera Malfunzionante"] = {
393937,
},
["Filastelle"] = {
393940,
},
["Ordito del Filastelle"] = {
393942,
},
["Trama del Filastelle"] = {
393944,
},
["Crepitio Stellare"] = {
393954,
},
["Crepuscolo Calante"] = {
393956,
393957,
},
["[DNT] Drakonid Sitting/Reading - Left Hand"] = {
393975,
},
["Slyvern Mount Bought [DNT]"] = {
393976,
},
["Sabbie Sfuggenti"] = {
393977,
},
["Senza Sabbia"] = {
393978,
},
["Sabbie d'Argentovivo"] = {
393979,
},
["Sabbie Trascinanti"] = {
393985,
},
["[DNT]Stealth"] = {
393986,
393990,
393996,
394099,
394105,
},
["Sabbie Chiuse dal Tempo"] = {
393989,
},
["[DNT] Hold Bomb"] = {
393992,
},
["Sabbie Sfinite"] = {
393994,
},
["Schianto del Circuito"] = {
393998,
},
["Finimenti di Cuoio Scolpiti"] = {
394001,
},
["Scintilla di Follia"] = {
394003,
},
["[DNT] Delayed Conditional Name"] = {
394004,
394020,
},
["Colori di un Coltivatore"] = {
394005,
},
["Equipaggiamento da Estrazione Roccheggiante"] = {
394006,
},
["Spettacolo Ingegneristico"] = {
394007,
},
["Fascino di un Osservatore"] = {
394008,
},
["Come Catturare l'Attenzione"] = {
394009,
1303610,
},
["Veicolo Aliante"] = {
394012,
},
["Occhio per i Luccichii"] = {
394015,
},
["Stracci d'Artista"] = {
394016,
},
["Tecniche d'Ombra Migliorate"] = {
394023,
},
["[DNT] Throw Bomb"] = {
394024,
},
["[DNT] Drop Bomb"] = {
394025,
},
["Tirata di Corna"] = {
394034,
},
["Divertimento Individuato"] = {
394040,
394042,
},
["Paracadute di Carne"] = {
394041,
},
["[DNT] Scalewatch Caverns - WQ 01 - Give Key"] = {
394051,
},
["DNT - Iskaara Tuskarr - Rank 02 Unlock Quest"] = {
394052,
},
["Braccatore delle Isole dei Draghi"] = {
394053,
394077,
},
["Benedizione d'Acqua Cadente"] = {
394054,
},
["Determinazione dell'Avanguardia"] = {
394056,
},
["DNT - Iskaara Tuskarr - Rank 15 Unlock Quest"] = {
394057,
},
["Conoscenza Anatomica"] = {
394059,
},
["Puntura d'Ape"] = {
394060,
},
["[DNT] Kill Credit - Cirrus Flower"] = {
394064,
},
["Abitante del Sogno"] = {
394065,
394076,
},
["DNT - Valdrakken Accord - Rank 02 Unlock Quest"] = {
394071,
},
["[DNT] Garden Flavor - B"] = {
394075,
},
["Amico dei Silfi"] = {
394081,
394083,
},
["Attesa del Vecchio Belfyr"] = {
394092,
},
["Polvere nel Vento"] = {
394093,
},
["Firmamento Frammentato"] = {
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
["Carica Aerea"] = {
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
["Eruzione della Forgia"] = {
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
["Zona Accettata"] = {
394163,
},
["[DNT] Cygenoth's True Form"] = {
394166,
},
["[DNT] Gelikyr Kids Flavor Convos"] = {
394169,
},
["Piantumazione Seme delle Isole dei Draghi"] = {
394170,
},
["Assalto alle Vulnerabilità"] = {
394173,
},
["Sanguinaccio di Bivigosa"] = {
394174,
},
["Tessitura di Telazzurra"] = {
394176,
394177,
394178,
},
["[DNT] Pick Hooves"] = {
394179,
},
["Tessitura del Tempo"] = {
394180,
394181,
394182,
},
["Boccale di Birra dell'Asilo"] = {
394184,
394185,
394196,
394197,
},
["Piantumazione Seme Decaduto delle Isole dei Draghi"] = {
394188,
},
["Verga Runica di Serevite"] = {
394189,
},
["Rigenerazione della Benedizione d'Acqua Cadente"] = {
394204,
},
["Tenacia di Tseg"] = {
394205,
},
["[DNT] Pickaxe Attack 1h Snow Poof"] = {
394206,
},
["Trasmutazione"] = {
394207,
},
["Piantumazione Seme Propagante delle Isole dei Draghi"] = {
394208,
},
["[DNT] Yeti Wear Hard Construction Hat"] = {
394210,
},
["[DNT] Yeti Hold hobo Sack"] = {
394211,
},
["Lancio Piantina Propagante"] = {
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
["Ispirazione Crudele"] = {
394215,
},
["Vorquin Cremisi"] = {
394216,
},
["Vorquin di Zaffiro"] = {
394218,
},
["Vorquin Bronzeo"] = {
394219,
},
["Vorquin d'Ossidiana"] = {
394220,
},
["[DNT] Gelikyr Flavor - Self Ping"] = {
394241,
},
["[DNT] Dracthyr Evoker Login RTC (Post-Movie) Room 01"] = {
394245,
},
["Epifania Crudele"] = {
394253,
},
["Tagliagole di Cobalto"] = {
394258,
394259,
},
["Lancio Trappola per Granchi"] = {
394261,
394266,
394270,
},
["Ira del Devastamondi"] = {
394262,
394267,
394268,
394269,
},
["[DNT] Ensnaring Trap"] = {
394271,
},
["Piantumazione Seme Agitato delle Isole dei Draghi"] = {
394273,
},
["Supporto del Golem"] = {
394274,
},
["Creazione Terra Stimolante"] = {
394276,
},
["Creazione Fuoco Stimolante"] = {
394277,
},
["Creazione Aria Stimolante"] = {
394278,
},
["[DNT] Dracthyr Evoker Login RTC (Post-Movie) Room 02"] = {
394279,
},
["Creazione Ordine Stimolante"] = {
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
["Creazione Gelo Stimolante"] = {
394284,
},
["Creazione Decadimento Stimolante"] = {
394285,
},
["Creazione Ira Stimolante"] = {
394286,
},
["Infilzatura Acquea"] = {
394288,
},
["Marchio della Mgrlrggrt"] = {
394291,
},
["Destabilizzazione Infuocata"] = {
394293,
394295,
},
["Bubbled [DNT]"] = {
394297,
406721,
},
["Comando Letale"] = {
394298,
},
["Ricordo di uno Schieramento Tormentato"] = {
394304,
394305,
},
["Oggetto Inamovibile"] = {
394307,
},
["Servizio da Tè d'Ossa di Balena"] = {
394317,
},
["Servizio da Tè dei Draghi"] = {
394318,
},
["Stratagemma Subdolo"] = {
394321,
},
["Esplosivi per la Spedizione"] = {
394322,
},
["Rimozione Carica"] = {
394323,
},
["Luminosità Tenue"] = {
394335,
},
["Spuntone Sapido"] = {
394336,
},
["Formazione Rocciosa Reattiva"] = {
394340,
394347,
},
["Prosciugamento Acqua"] = {
394345,
394348,
},
["Review Box Positive response [DNT]"] = {
394353,
},
["Artiglio di Brina"] = {
394355,
},
["[DNT] Alvin the Anvil is, in fact, an Anvil"] = {
394363,
394364,
},
["Trova il Marchio"] = {
394366,
},
["[DNT] 10FX Earth Beam"] = {
394370,
},
["Colpo al Marchio"] = {
394371,
},
["[DNT] Eating Dragonfruit"] = {
394372,
},
["Elegante, Ancora!"] = {
394379,
},
["Mira Focalizzante"] = {
394384,
},
["Zeldis Sunglasses stolen [DNT]"] = {
394387,
},
["Raffica Bestiale"] = {
394388,
},
["[DNT] Taivan has Stopped Self Version"] = {
394389,
},
["Melodie Dimenticate"] = {
394392,
},
["[DNT] Hold Watering Can"] = {
394396,
},
["Ruggito Vorace"] = {
394399,
},
["Potenziale Illimitato"] = {
394402,
},
["Annullamento Passeggero Secondario"] = {
394407,
},
["Mollare la Presa"] = {
394408,
},
["Adunata Stellare"] = {
394412,
},
["Temprato di Recente"] = {
394420,
},
["Irrigato!"] = {
394424,
},
["Carica Invertita"] = {
394425,
394549,
},
["Stabilizzazione Infuocata"] = {
394427,
394482,
},
["Rabbia Selvaggia dei Nokhud"] = {
394429,
},
["[DNT] Ping Gerithus"] = {
394445,
},
["Tossine Paralizzanti"] = {
394450,
},
["Fiammata della Custode della Progenie"] = {
394452,
394453,
},
["Barriera della Custode della Progenie"] = {
394455,
394456,
},
["Risonanza dei Glifi del Drago"] = {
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
["Ispirato dal Gelo e dal Fuoco"] = {
394460,
},
["Ispirato dal Fuoco e dalla Terra"] = {
394461,
},
["Ispirato dal Gelo e dalla Terra"] = {
394462,
},
["Ruggito Bruciante"] = {
394464,
395427,
398981,
},
["Life Pools Landing Timeline Scene Cancel [DNT]"] = {
394481,
},
["Review Box Used [DNT]"] = {
394484,
},
["Folata Roboante"] = {
394485,
394838,
454945,
454948,
},
["Devastazione Rovente"] = {
394487,
394488,
394489,
},
["Non la Barca che Cercavi"] = {
394490,
394491,
},
["Urto Eruttivo"] = {
394492,
394494,
394508,
394665,
},
["Sollevazione Vulcanica"] = {
394496,
394499,
394501,
394502,
394503,
462317,
462318,
462469,
},
["Cure Sanguinarie"] = {
394504,
},
["Codice Elementale della Potenza Suprema"] = {
394505,
},
["Magma Vorticante"] = {
394506,
394535,
},
["Piastra Rovente"] = {
394509,
},
["Eruzioni del Vuoto"] = {
394512,
394513,
394516,
394519,
394524,
417890,
417891,
417893,
},
["Fuoco Traboccante"] = {
394528,
394560,
394561,
394562,
},
["Piegatempo"] = {
394544,
},
["Forza Luminosa"] = {
394550,
},
["Sangue Vitale Vigoroso"] = {
394559,
394570,
},
["Ruggito Violento"] = {
394563,
},
["Crescita Critica"] = {
394565,
},
["Sangue Vitale Smisurato"] = {
394571,
},
["Furia del Gelo"] = {
394573,
394708,
},
["[DNT] Sit + Eat Cooked Meat"] = {
394586,
394587,
},
["Calma"] = {
394588,
394590,
394596,
439542,
446143,
467140,
1233868,
},
["Rianimazione Segugio"] = {
394591,
},
["Ruggito Atroce"] = {
394598,
},
["Raffica del Berserk"] = {
394604,
394606,
395612,
},
["Trama di Luce"] = {
394609,
},
["Sunglasses stolen slime pulse [DNT]"] = {
394613,
},
["Zeldis Ooze found [DNT]"] = {
394617,
},
["Girocollo del Tempo Passato"] = {
394621,
},
["Scudo dell'Assoluzione"] = {
394624,
},
["Carica Rapida"] = {
394639,
},
["Contusione Congelata"] = {
394641,
},
["Drospo Tossico"] = {
394642,
},
["Sbudellamento Spietato"] = {
394647,
},
["Spruzzo Marcescente"] = {
394649,
394654,
394659,
},
["Accumulo Sismico"] = {
394651,
},
["Malattia dei Visceri Grassi"] = {
394658,
},
["Raccolta Velenosa"] = {
394660,
},
["Force: Return to Deck [DNT]"] = {
394661,
394739,
},
["Sputo di Pancia"] = {
394662,
},
["Espulsione Melme"] = {
394663,
394666,
394668,
394690,
394691,
},
["Scintilla di Luce"] = {
394667,
},
["Maestria Elementale"] = {
394670,
},
["Force: Teleport to Docks [DNT]"] = {
394671,
394742,
398440,
},
["Scarica!"] = {
394675,
},
["Maelstrom degli Elementi"] = {
394677,
},
["[DNT] Inside The Tower"] = {
394678,
},
["Maelstrom Caotico"] = {
394679,
},
["Fuga del Fulmine del Globo"] = {
394682,
394684,
},
["Ondata Fusa"] = {
394685,
394688,
394694,
},
["Anima Risvegliata"] = {
394692,
},
["Storm Announcement [DNT]"] = {
394695,
},
["Ricordo di Tyr"] = {
394713,
},
["Alleato della Luce"] = {
394714,
394715,
},
["Rabbia del Fiume"] = {
394717,
},
["Encomio di Tutaqan"] = {
394718,
},
["Sfondadighe"] = {
394721,
},
["Luce Deviante"] = {
394727,
},
["Terra Traboccante"] = {
394728,
394732,
394734,
394735,
},
["Preghiera Concentrata"] = {
394729,
},
["Ispirazione Totemica"] = {
394733,
},
["Esp"] = {
394736,
},
["Tigre dai Denti a Sciabola Malvagia"] = {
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
["Cogli l'Attimo"] = {
394745,
},
["Tempesta Traboccante"] = {
394748,
394751,
394752,
394753,
},
["Detonazione Tempestosa"] = {
394749,
394750,
},
["Escursione Breve"] = {
394754,
},
["Servo di Khadgar"] = {
394759,
},
["Aura Nessuna Cavalcatura"] = {
394761,
400539,
},
["Scarica Fluida"] = {
394762,
394764,
},
["Taglio di Rovescio"] = {
394763,
},
["Tempesta Elettrificata"] = {
394768,
394769,
394773,
},
["[DNT] Move Boss to Cosmetic Phase"] = {
394772,
},
["Coltivazione"] = {
394774,
394798,
395015,
},
["Meteora Fiammeggiante"] = {
394776,
},
["Tifone di Ty'foon"] = {
394779,
394782,
},
["Come Addestrare un Dragoide"] = {
394788,
},
["Ritmo del Mastro Birraio"] = {
394797,
},
["Ciclone Furente"] = {
394807,
394814,
394817,
},
["Diretto di Fiamme"] = {
394811,
},
["Destabilizzazione Gelida"] = {
394818,
394825,
396898,
},
["Ruggito Riscaldato"] = {
394824,
396610,
},
["[DNT] Cancel Primalist RP"] = {
394830,
},
["Pericoloso!"] = {
394831,
},
["Notifica Glifi"] = {
394835,
},
["Kill Credit: Hunt Complete"] = {
394836,
},
["Destabilizzazione Terrestre"] = {
394837,
394841,
396903,
},
["Ferite Settiche"] = {
394845,
},
["Maddened By Storm [DNT]"] = {
394850,
},
["Kill Credit: Dragonbane Keep Complete"] = {
394851,
},
["Bonus Scontro Vittorioso"] = {
394852,
395044,
395046,
395047,
395048,
},
["Destabilizzazione Tempestosa"] = {
394856,
394859,
396905,
},
["Picchiata di Bronzo"] = {
394861,
},
["Stabilizzazione Gelida"] = {
394870,
394874,
},
["Mining Tool Equipped (DNT)"] = {
394872,
},
["Kill Credit: Feast Complete"] = {
394877,
},
["Stabilizzazione Terrestre"] = {
394878,
394880,
},
["Supplemento Malvagio"] = {
394879,
},
["Stabilizzazione Tempestosa"] = {
394881,
394883,
},
["Ping di Kalendormu"] = {
394882,
394945,
},
["Carica Fratturante"] = {
394887,
394891,
394897,
394901,
394905,
394907,
394911,
},
["Opportunista Brutale"] = {
394888,
},
["Salto Cittadella d'Ossidiana"] = {
394889,
},
["Phase: NEVER [DNT]"] = {
394892,
},
["Mazzata di Fiamme"] = {
394893,
394898,
},
["Lame Perfezionate"] = {
394894,
},
["Carica Inesorabile"] = {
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
["Infusione del Ghoul"] = {
394899,
},
["Contusione Bruciante"] = {
394903,
415408,
415409,
},
["Eruzione Raggelante"] = {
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
["Distruzione Sismica"] = {
394921,
394922,
396884,
396888,
},
["Luce della Creazione"] = {
394927,
395998,
},
["Nemesi del Paradiso"] = {
394928,
397118,
397119,
397478,
},
["Doppia Danza"] = {
394930,
},
["Ricerca del Brivido"] = {
394931,
},
["Caos Ribollente"] = {
394934,
},
["Eye of the Storm VFX"] = {
394939,
},
["Gracchio Miserabile"] = {
394940,
394941,
394942,
},
["Calci dell'Impeto Fluente"] = {
394944,
},
["Pugni dell'Impeto Fluente"] = {
394949,
394951,
},
["[DNT] Homeward Hound Vehicle Safety"] = {
394955,
},
["Dracthyr Stylish Hat [DNT]"] = {
394957,
},
["Anime Decrepite"] = {
394958,
},
["[DNT] Earth Dissolve In"] = {
394960,
413400,
},
["Adunata d'Ombra"] = {
394961,
},
["[DNT] Frost Dissolve In"] = {
394962,
},
["Fantasticherie Oscure"] = {
394963,
},
["Detonazione del Frammento di Ghiaccio"] = {
394977,
},
["Stalattiti Sbilancianti"] = {
394982,
394987,
394989,
},
["Stilettata Leggera"] = {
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
["Tocco del Ghiaccio"] = {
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
["Risoluzione Magistrale"] = {
395003,
},
["[DNT] Bud Check"] = {
395011,
},
["Spada dell'Avanguardia"] = {
395014,
},
["Dispersione di Lava"] = {
395016,
395017,
},
["Infusione della Tempesta"] = {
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
["Anima Consumata"] = {
395045,
},
["Dissuasione"] = {
395049,
},
["Spruzzo di Birra di Ghiaccio"] = {
395050,
},
["Keep Icicle Brew Handy [DND]"] = {
395051,
},
["Channel: Earth to Target (Stunned) (Between Hands) [DNT]"] = {
395053,
},
["[DNT] Conversation Aura"] = {
395055,
1303305,
},
["Cecità Totale d'Ossidiana"] = {
395058,
},
["Vincolo Terreno"] = {
395061,
},
["[DNT] Granyth Energy Drain"] = {
395070,
},
["conversation test [DNT]"] = {
395071,
},
["Infinito"] = {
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
["Chiodature per Scudo"] = {
395076,
395077,
},
["[DNT]Corrupt Soul"] = {
395083,
},
["[DNT] Khadgar Ready State"] = {
395089,
},
["Draghetto"] = {
395095,
},
["Artigli Fiammeggianti"] = {
395097,
},
["In attesa dell'Arvillo Perduto"] = {
395098,
},
["Cacciatore d'Affari"] = {
395099,
},
["Strappo Unico"] = {
395103,
395104,
395105,
395106,
395107,
},
["Mors Sola"] = {
395108,
},
["Digrignamento Tetro"] = {
395109,
},
["Cieli Spezzati"] = {
395110,
},
["Mascella Lavica"] = {
395112,
395113,
},
["Can Have Fallingwater Blessing Outside Misty Vale [DNT]"] = {
395120,
},
["Scossa Sismica Roboante"] = {
395121,
395125,
420149,
428140,
428143,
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
["Vigore d'Ebano"] = {
395152,
395296,
404269,
411349,
412707,
413654,
423803,
426404,
},
["Sacca Incontaminata di Tesori di Drospo"] = {
395155,
},
["Sacca Appesantita di Tesori di Drospo"] = {
395156,
},
["Pugno a Tradimento!"] = {
395161,
},
["Proto-Sisma"] = {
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
["Pinzata Bruciante"] = {
395173,
395177,
},
["Display Campaign (DNT)"] = {
395176,
},
["Squittio!"] = {
395179,
},
["Fama con la Spedizione delle Scaglie di Drago"] = {
395181,
},
["Abbandono Avventato"] = {
395183,
396749,
},
["Herbalism Tool Equipped (DNT)"] = {
395185,
},
["Scarica Tempestosa"] = {
395203,
395204,
395206,
},
["Fama con l'Accordo di Valdrakken"] = {
395209,
},
["Sanguinamento Incauto"] = {
395212,
},
["[DNT] Trapped Warden Cosmetic"] = {
395218,
},
["In Upper Seat of the Aspects [DNT]"] = {
395219,
},
["Fiamma Frantumante"] = {
395222,
395224,
395225,
395226,
395227,
395228,
},
["Ricomparsa Mercante"] = {
395223,
},
["[DNT] Kill Credit: Watched SotA IGC"] = {
395229,
},
["Tuskarr Weapon Ready [DNT]"] = {
395230,
},
["Carica dello Spirito"] = {
395231,
395234,
395237,
395238,
1288300,
},
["[DNT] Colossal Causality - Death Cosmetic"] = {
395232,
},
["[DNT] Bloodelf hurt"] = {
395233,
1257109,
},
["Competenza Professione: 100"] = {
395235,
450951,
1260024,
},
["Febbre di Enkine"] = {
395240,
},
["Dardo Verdeggiante"] = {
395244,
395245,
},
["Check Threat List for Wranglers [DNT]"] = {
395251,
},
["Tempesta Vorticosa"] = {
395254,
395259,
395262,
},
["Globi Tonanti"] = {
395256,
},
["Globo Tonante"] = {
395260,
426748,
426757,
436742,
436789,
436794,
},
["Potenziato dall'Aria"] = {
395264,
},
["Minerale Iridescente"] = {
395269,
},
["Massacro Arcano"] = {
395270,
395271,
395279,
395406,
395412,
395586,
395665,
395666,
395670,
395671,
395676,
395677,
395678,
395679,
},
["Intensità della Tempesta"] = {
395272,
395341,
},
["Impeto Elettrico"] = {
395273,
395278,
},
["Bocciolonirico"] = {
395275,
},
["Turn in Convo [DNT]"] = {
395276,
},
["[DNT] Player Storm Buff"] = {
395280,
},
["Pelle Strana"] = {
395282,
},
["Detonazione Elettrificata"] = {
395285,
},
["Effetto del Portale: Valdrakken"] = {
395287,
},
["Mantello del Fuoco Interiore"] = {
395290,
},
["Mantello della Vita Deformato"] = {
395293,
},
["Explorers Wagon Light Load [DNT]"] = {
395294,
},
["Contusione Titanica"] = {
395299,
395301,
},
["Catastrofe Azzurra"] = {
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
["[DNT] RP Bed Jump"] = {
395320,
},
["Skinning Tool Equipped (DNT)"] = {
395335,
},
["Cattura Proto-Drachi"] = {
395340,
},
["Remove Visible Aura [DNT]"] = {
395344,
},
["Trappole Esplosive"] = {
395346,
395347,
395359,
395361,
},
["Essere Frammentato"] = {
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
["Fama con i Centauri Maruuk"] = {
395358,
},
["Tuskarr Liberato"] = {
395360,
},
["Ferite Suppurate"] = {
395362,
395364,
},
["[DNT] Drop Toy"] = {
395365,
},
["Campo Elettrico"] = {
395366,
395367,
},
["Strenuo Difensore"] = {
395368,
395370,
},
["Fishing Tool Equipped (DNT)"] = {
395369,
},
["Boss Emote to Wranglers [DNT]"] = {
395371,
},
["Protezione di Flynn"] = {
395373,
},
["Burrasca Turbinante"] = {
395377,
395379,
395380,
395381,
395382,
395383,
},
["Rovina Turbinante"] = {
395385,
395386,
395387,
},
["Aggiunta Modificatore Chiave del Potere: Tuono"] = {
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
["Prelancio Soffio"] = {
395403,
},
["[DNT] Destroyer Death Ping"] = {
395405,
},
["Iridikron Imprigionato"] = {
395409,
},
["[DNT] Destroyer Spawn Ping"] = {
395410,
},
["Vyranoth Imprigionato"] = {
395411,
},
["Marchio di Giadafulgida"] = {
395413,
395414,
},
["Medicina di Contatto"] = {
395416,
395428,
},
["Scarica d'Adrenalina Migliorata"] = {
395422,
395424,
},
["Grand Theft Mammut"] = {
395425,
405751,
405752,
405759,
},
["[DNT] Cancel Trouble with Taivan Auras"] = {
395430,
},
["Plasmatura della Tempesta"] = {
395433,
395435,
},
["Stivali Sparapesci"] = {
395436,
},
["Esplosione degli Stivali Sparapesci"] = {
395438,
},
["Rospi Viscosi"] = {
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
["Sigilli dell'Anima"] = {
395446,
},
["Ruggito del Vortice"] = {
395448,
395450,
395453,
395454,
},
["Intercettore"] = {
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
["Detonazione della Spinta Aerea"] = {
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
["Venti Implacabili"] = {
395489,
395491,
395759,
},
["Celerità Sprezzante"] = {
395492,
395495,
395498,
},
["Fulmine Selvaggio"] = {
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
["Frullatore"] = {
395499,
},
["[DNT] Back to the Seat of the Aspects"] = {
395502,
},
["Caos Tonante"] = {
395504,
395509,
395511,
395513,
395514,
},
["Adorazione Fiacca"] = {
395505,
395516,
395517,
395518,
395532,
395535,
},
["Dardo del Tempo"] = {
395506,
395507,
},
["Set: Piastre del Pretendente Cosmico"] = {
395515,
},
["Set: Maglia del Pretendente Cosmico"] = {
395520,
},
["Set: Cuoio del Pretendente Cosmico"] = {
395522,
},
["Set: Stoffa del Pretendente Cosmico"] = {
395523,
},
["Set: Armatura da Guerriero del Gladiatore Cosmico"] = {
395524,
},
["Set: Armatura da Stregone del Gladiatore Cosmico"] = {
395525,
},
["Set: Armatura da Sciamano del Gladiatore Cosmico"] = {
395526,
},
["Set: Armatura da Ladro del Gladiatore Cosmico"] = {
395527,
},
["Set: Armatura da Sacerdote del Gladiatore Cosmico"] = {
395528,
},
["Set: Armatura da Paladino del Gladiatore Cosmico"] = {
395529,
},
["Set: Armatura da Monaco del Gladiatore Cosmico"] = {
395530,
},
["Set: Armatura da Mago del Gladiatore Cosmico"] = {
395533,
},
["Set: Armatura da Cacciatore del Gladiatore Cosmico"] = {
395534,
},
["Set: Armatura da Druido del Gladiatore Cosmico"] = {
395536,
},
["Set: Armatura da Cacciatore di Demoni del Gladiatore Cosmico"] = {
395537,
},
["Set: Armatura da Cavaliere della Morte del Gladiatore Cosmico"] = {
395538,
},
["Set: Piastre del Pretendente Liberato"] = {
395539,
},
["Mangiatempeste"] = {
395548,
395818,
395884,
395885,
395887,
395889,
},
["Inferno Vivente"] = {
395551,
395553,
395554,
395556,
},
["[DNT] Cosmetic Spawn State"] = {
395566,
},
["Set: Maglia del Pretendente Liberato"] = {
395575,
},
["Set: Cuoio del Pretendente Liberato"] = {
395576,
},
["Set: Stoffa del Pretendente Liberato"] = {
395577,
},
["Set: Piastre del Gladiatore Liberato"] = {
395579,
},
["Set: Maglia del Gladiatore Liberato"] = {
395580,
},
["Set: Cuoio del Gladiatore Liberato"] = {
395581,
},
["[DNT] Generic - 10s Fear"] = {
395582,
},
["Set: Stoffa del Gladiatore Liberato"] = {
395583,
},
["Fama con i Tuskarr di Iskaara"] = {
395584,
},
["Set: Piastre del Pretendente Peccatore"] = {
395585,
},
["Set: Maglia del Pretendente Peccatore"] = {
395587,
},
["Set: Cuoio del Pretendente Peccatore"] = {
395588,
},
["Set: Stoffa del Pretendente Peccatore"] = {
395589,
},
["Set: Piastre del Gladiatore Peccatore"] = {
395590,
},
["Set: Maglia del Gladiatore Peccatore"] = {
395591,
},
["Set: Cuoio del Gladiatore Peccatore"] = {
395592,
},
["Set: Stoffa del Gladiatore Peccatore"] = {
395593,
},
["Arsenale: Armi del Gladiatore Cosmico"] = {
395595,
},
["[DNT]Hunting Party - Zone 1 - Aura - Timer"] = {
395596,
},
["Tempo Predisposto"] = {
395601,
395602,
395603,
},
["[DNT] Rocdrop Ping"] = {
395604,
},
["Strillo di Puntagocce"] = {
395606,
},
["Arcane Energy [DNT]"] = {
395607,
},
["Chiusura Congelata"] = {
395608,
},
["Arsenale: Armi del Pretendente Cosmico"] = {
395614,
},
["Arsenale: Armi del Gladiatore Liberato"] = {
395615,
},
["Arsenale: Armi del Pretendente Liberato"] = {
395616,
},
["Arsenale: Armi del Pretendente Peccatore"] = {
395617,
},
["Arsenale: Armi di Revendreth del Gladiatore Peccatore"] = {
395618,
},
["Arsenale: Armi di Maldraxxus del Gladiatore Peccatore"] = {
395619,
},
["Arsenale: Armi del Bastione del Gladiatore Peccatore"] = {
395620,
},
["Arsenale: Armi di Selvarden del Gladiatore Peccatore"] = {
395621,
},
["Alleato Piumablu"] = {
395622,
395623,
},
["Lumaca Ingrossata"] = {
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
["Evocazione Orripilante"] = {
395639,
395640,
395641,
395642,
395643,
395645,
395649,
},
["Forgiato nel Gelo"] = {
395646,
},
["Detonazione Fradicia"] = {
395648,
},
["Rilascio Palla"] = {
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
["Preparazione alla Battaglia"] = {
395675,
},
["Testing [DNT]"] = {
395682,
400609,
},
["Animazione Nucleo Terrestre"] = {
395683,
395684,
},
["Brute Energize Aura [DNT]"] = {
395689,
},
["Fulmine Infuso"] = {
395691,
408387,
},
["Brutalità Selvaggia"] = {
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
["Boccone Spaventato"] = {
395695,
},
["Frantumazione delle Isole dei Draghi"] = {
395696,
},
["Pelle di Scaglie Lucide"] = {
395700,
},
["Arcanocristalli Assortiti"] = {
395705,
},
["Pelle Densa"] = {
395706,
},
["Ascesa Primordiale"] = {
395707,
395783,
},
["Inserimento Moneta"] = {
395716,
},
["Selezionato: Shadowlands"] = {
395719,
397733,
},
["Posizionamento Giocattolo 01 T1"] = {
395720,
},
["Giocattolo - Comparizione"] = {
395723,
},
["Cannone ad Arco"] = {
395724,
395729,
397885,
},
["Premio - Giocattolo 01"] = {
395726,
},
["Teletrasporto: Valle d'Alterac"] = {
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
["Ritorno dall'Atto Finale"] = {
395739,
},
["Disgregato"] = {
395751,
},
["Black Dragon's Challenge Dummy"] = {
395752,
},
["Raffica di Dardi di Magma"] = {
395756,
},
["Riforgiatura Fusa"] = {
395763,
395764,
395765,
},
["Meccanista"] = {
395769,
},
["Ingranaggio ad Arco"] = {
395770,
},
["Prospezione Nucleo Runico"] = {
395772,
},
["Rilascio Pesce dal Ghiaccio"] = {
395782,
},
["In Fishing Hole: Over Water [DNT]"] = {
395785,
},
["Pozze della Vita di Rubino"] = {
395786,
},
["[DNT]RP Player Range Check Area Trigger"] = {
395788,
},
["Tavola da Surf Tubulare"] = {
395789,
},
["Teletrasporto: Rocca dei Lupi Bianchi"] = {
395790,
},
["Tavola da Surf Contorta"] = {
395791,
},
["Pietra del Ritorno di Thrall"] = {
395792,
398099,
},
["Derubato!"] = {
395794,
395858,
},
["Channel: Hold Surfboard Overhead (Kid) [DNT]"] = {
395801,
},
["Lancio Scelta Personaggio"] = {
395806,
419532,
},
["Cappuccio Navigato dell'Ispettore"] = {
395807,
},
["Channel: Hold Surfboard On Side [DNT]"] = {
395808,
},
["Fascione Navigato dell'Ispettore"] = {
395809,
},
["Colpo Frantumaossa"] = {
395810,
395811,
},
["Guanti Navigati dell'Ispettore"] = {
395813,
},
["Pantaloni Navigati dell'Ispettore"] = {
395814,
},
["Spallacci Navigati dell'Ispettore"] = {
395815,
},
["Nucleo Magmatico"] = {
395816,
},
["Barriera di Gelo"] = {
395817,
395820,
396005,
},
["Rabbia Senzamorte"] = {
395819,
},
["Benedizione del Gelo"] = {
395821,
395898,
},
["[DNT] Show Menu"] = {
395822,
},
["[DNT] Contribution Made (10)"] = {
395823,
},
["Tagli Frastagliati"] = {
395824,
395832,
},
["onInteract with Toy (cap)"] = {
395825,
},
["Sbudellamento Squartante"] = {
395827,
},
["Bacio di Ohn'ahra"] = {
395830,
},
["Fulmine Saettante"] = {
395833,
},
["Camaglio Rinforzato dell'Apripista"] = {
395839,
},
["Channel: Surfboard On Back [DNT]"] = {
395840,
},
["Catena Rinforzata dell'Apripista"] = {
395844,
},
["Paramani Rinforzati dell'Apripista"] = {
395845,
},
["Gambali Foderati Rinforzati dell'Apripista"] = {
395847,
},
["Aculei Rinforzati dell'Apripista"] = {
395851,
},
["Caduta di Rocce"] = {
395854,
395856,
395857,
423912,
423915,
423916,
},
["Sferzata Vischiosa"] = {
395855,
},
["Cintura Provetta del Pioniere"] = {
395863,
},
["Copricapo Provetto del Pioniere"] = {
395864,
},
["Guanti Provetti del Pioniere"] = {
395865,
},
["Gambiere Provette del Pioniere"] = {
395867,
},
["Spallacci Foderati Provetti del Pioniere"] = {
395868,
},
["Soliloquio Assonnato"] = {
395872,
},
["Wakeboarding Rope [DNT]"] = {
395876,
},
["[DNT] Spirit of Thunder Ridge Wisp Visual"] = {
395877,
},
["Guanti Lunghi Esperti dell'Esploratore"] = {
395879,
},
["Guardaspalle Esperti dell'Esploratore"] = {
395880,
},
["Gambiere Rinforzate Esperte dell'Esploratore"] = {
395881,
},
["Elmo Esperto dell'Esploratore"] = {
395883,
},
["Corazza Foderata a Piastre dell'Esploratore"] = {
395886,
},
["Surf Exit [DNT]"] = {
395890,
},
["[DNT] Hornswog Chorus Event Timer - Sound Only"] = {
395891,
},
["Formazione Rocciosa Eruttante"] = {
395893,
395894,
395895,
395896,
398067,
},
["Urto Congelato"] = {
395899,
},
["Passo Fermo"] = {
395900,
},
["[DNT] Restrict Player Targeting"] = {
395901,
},
["Passo Raggelante"] = {
395902,
395903,
},
["Taglio Congelante"] = {
395924,
},
["Perfidia della Tempesta"] = {
395929,
395930,
},
["Risveglio Aria"] = {
395932,
},
["Auto-Grant Talent [DNT]"] = {
395933,
395945,
},
["Evocazione: Totem Necrotico"] = {
395934,
395935,
},
["Risveglio Gelo"] = {
395940,
},
["Dilaniamento Spazzante"] = {
395942,
},
["Muco Ustionante"] = {
395943,
},
["Aura Soverchiante"] = {
395944,
},
["Poltiglia Rovente"] = {
395948,
},
["Scoria di Lumacone"] = {
395951,
},
["Tessitura di Manatrama"] = {
395954,
395955,
395956,
395957,
},
["[DNT] Tuskarr Kid Wear Sunglasses"] = {
395958,
},
["[DNT] Cancel All Private Conversations"] = {
395966,
},
["Segatronchi d'Acciaio"] = {
395967,
},
["Ghiaccio Sgretolante"] = {
395969,
395970,
},
["Benedizione del Cronomante"] = {
395971,
},
["Scatto del Tempo"] = {
395972,
},
["Edge Highlight (Yellow) + Transparency [DNT]"] = {
395973,
},
["Occhiali da Neve Anti-Abbagliamento"] = {
395978,
},
["[DNT] Kill Credit - Harleen Cued"] = {
395979,
},
["Armamenti Surriscaldati"] = {
395982,
},
["Armamenti Purificanti della Scaglia"] = {
395983,
},
["Zuppervisione Appropriata"] = {
395985,
},
["James's Area Trigger Test"] = {
395986,
},
["Armamenti del Calore Rovente"] = {
395989,
},
["Schianto Torrenziale"] = {
395991,
},
["[DNT] Restricted Player Targeting"] = {
395995,
},
["Spettacolo Territoriale"] = {
396001,
396003,
},
["Beccata Malvagia"] = {
396007,
456147,
},
["Corrente Ascendente"] = {
396016,
},
["Impeto di Rabbia"] = {
396018,
},
["Barriera Dorata"] = {
396020,
396021,
396029,
},
["Spuntoni Fusi"] = {
396022,
},
["Ruggito Inceneritore"] = {
396023,
},
["Spuntone Fuso"] = {
396024,
396025,
396026,
396028,
},
["Fessure Fuse"] = {
396030,
},
["Fessura Fusa"] = {
396031,
},
["Fenditura di Fiamme Superiore"] = {
396033,
396094,
396099,
},
["Aura Calmante"] = {
396034,
},
["Raffica di Tempeste"] = {
396036,
},
["Detonazione Crescente"] = {
396037,
396038,
},
["Capitano Scagliafiamma"] = {
396039,
},
["Difesa Adamantina"] = {
396041,
1227345,
1240833,
},
["Compagni di Covata"] = {
396043,
},
["Scarica di Grandine"] = {
396044,
1307297,
},
["[DNT] Untargetable VFX"] = {
396048,
},
["[DNT] Play Movie - Dragonflight IKE"] = {
396049,
1240582,
},
["Esca per Tartaruga"] = {
396053,
396095,
},
["Risveglio Fuoco"] = {
396055,
},
["Bandiera della Vittoria della Demolizione"] = {
396058,
},
["Totem della Concentrazione dell'Acqua"] = {
396059,
},
["Totem della Concentrazione dell'Acqua - Disattivato"] = {
396060,
},
["Totem della Concentrazione Generico - Disattivato"] = {
396064,
},
["Totem Potenziato"] = {
396066,
},
["Aculei Terrestri"] = {
396069,
},
["Sonnellino Felino"] = {
396073,
},
["[DNT] Abandon Quest - Cancel Conversation"] = {
396080,
},
["Edema Elementale"] = {
396084,
},
["Unità di Trasporto della Kaja'Cola"] = {
396086,
396427,
466391,
471916,
471919,
471954,
},
["[DNT] Conversation - Avethyra"] = {
396090,
},
["Distributore di Kaja'Cola"] = {
396096,
396097,
},
["Kaja'Cola: Scatto"] = {
396100,
},
["Kaja'Cola: Danni"] = {
396103,
},
["Kaja'Cola: Difesa"] = {
396104,
},
["Fiamme Fameliche"] = {
396107,
},
["Update Phase Shift and Zone Auras (Demon Creator)"] = {
396110,
},
["Pioggia Fetida"] = {
396115,
396116,
396117,
},
["Sguardo del Vorquin Elusivo"] = {
396118,
},
["Duplicatore S.A.L.V.O. 76C"] = {
396119,
401312,
},
["[DNT] Generic Sound Squisher - RTC Audio Annihilator"] = {
396120,
},
["Teletrasporto: Grim Batol"] = {
396121,
},
["[DNT] Cancel RTC Sound Squisher Aura"] = {
396122,
},
["Teletrasporto: Offensiva dei Nokhud"] = {
396123,
},
["Teletrasporto: Cripta Azzurra"] = {
396125,
},
["Teletrasporto: Accademia di Algeth'ar"] = {
396126,
},
["Teletrasporto: Uldaman: Eredità di Tyr"] = {
396127,
},
["Teletrasporto: Neltharus"] = {
396128,
},
["Teletrasporto: Conca dei Felcepelle"] = {
396129,
},
["Teletrasporto: Sale dell'Infusione"] = {
396130,
},
["Razioni Autoriscaldanti"] = {
396133,
396404,
},
["Summon Predator (DND)"] = {
396134,
},
["Dispositivo di Deviazione Banane"] = {
396135,
},
["Pensieri Pericolosi"] = {
396136,
396137,
396138,
396139,
},
["Ispirazione Artistica"] = {
396140,
},
["Completamento Capolavoro"] = {
396141,
},
["Sentimento di Superiorità"] = {
396149,
396150,
396151,
396153,
396154,
},
["Sentimento d'Inferiorità"] = {
396152,
},
["Arma Affilata Primordiale"] = {
396155,
396156,
396157,
},
["[DNT] Clear Beaver Dam"] = {
396160,
},
["Khaz'gorite"] = {
396162,
},
["Dragon Isles Blacksmithing Knowledge (DNT)"] = {
396163,
},
["Spirit Totem Cosmetic Effect [DNT]"] = {
396165,
},
["Pietra Caricata dagli Elementi"] = {
396169,
},
["Cattura dei Raggi"] = {
396170,
},
["Polline Infuso"] = {
396171,
},
["Per Finta con Grinta"] = {
396172,
396210,
},
["Osso Saturato"] = {
396173,
},
["Sabbie della Perfezione Temporale"] = {
396176,
},
["Dispositivo Vigilante"] = {
396181,
466313,
466520,
},
["Banchetto di Rubino"] = {
396184,
},
["Evocatore Fortificazione"] = {
396186,
462074,
1256942,
},
["Tasca Temporale"] = {
396190,
},
["Dilazione Temporale"] = {
396194,
},
["Potenziamento Ingegneristico"] = {
396199,
},
["[DNT] Ruby Food Check"] = {
396202,
},
["Lancio Cibo!"] = {
396203,
},
["Stimolante Tossico"] = {
396208,
396218,
},
["Mucchio d'Oro Interessante"] = {
396213,
396214,
396215,
},
["Tempesta Inseguitrice"] = {
396219,
},
["[DNT] Beaver Stuck Tracker"] = {
396221,
},
["Controllo Presenza"] = {
396225,
},
["[DNT] Beaver Stuck Tracker - Set Five Stacks"] = {
396227,
},
["[DNT] Beaver Stuck Tracker - Remove One Stack"] = {
396229,
},
["Aquilone di Yennu"] = {
396236,
},
["Slip Away Land (DNT)"] = {
396237,
},
["Sintonia Primordiale"] = {
396241,
396242,
396243,
397532,
},
["Terra"] = {
396246,
396247,
396248,
405656,
405657,
},
["Stendardo dell'Esploratore"] = {
396255,
396256,
396257,
408319,
409870,
},
["Spaccapietra Detonante"] = {
396264,
},
["Detonazione Spaccapietra"] = {
396265,
},
["Sofferenza Mortale"] = {
396266,
},
["Spaccapietra Mortale"] = {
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
["Messaggio Clandestino"] = {
396296,
},
["Dragons Reunited Fade (DNT)"] = {
396297,
},
["Need Sparks of Life [DNT]"] = {
396298,
},
["Bomba di Polvere da Sparo"] = {
396307,
396308,
},
["Set della Guardia del Leone"] = {
396309,
},
["[DNT] Trigger Conversation + Ping Summon"] = {
396312,
1256082,
},
["Sventagliata di Bolas"] = {
396316,
},
["[DNT] Under Lion's Pride"] = {
396321,
},
["[DNT] Teleport to Outside Titan Facility"] = {
396324,
},
["Sepoltura del Gelo"] = {
396326,
396327,
396329,
396331,
396335,
396374,
},
["Colpo Tempestoso"] = {
396330,
},
["Periodic Test [DNT]"] = {
396334,
},
["Fabbrica Portatile"] = {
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
["Detonazione della Sentinella"] = {
396341,
},
["[DNT] Has Turtle Bait"] = {
396354,
},
["Dissoluzione Azzurra"] = {
396356,
396373,
},
["Migliore di Te"] = {
396358,
},
["Taglio Accecante"] = {
396360,
},
["Bomba di Semi"] = {
396362,
},
["Marchio del Vento"] = {
396364,
},
["Tormento Gelido"] = {
396366,
},
["Spruzzo Tossico"] = {
396367,
},
["Kalecgos's Aid (DNT)"] = {
396368,
},
["Marchio del Fulmine"] = {
396369,
},
["Distruzione Glaciale"] = {
396370,
399653,
},
["Semi Raccolti"] = {
396371,
},
["Potere Convocato"] = {
396375,
},
["[DNT]Root Creature for Seed Bomb"] = {
396378,
},
["Salmone Scivoloso"] = {
396381,
},
["Esca per Bakar"] = {
396383,
396387,
},
["Cristalli Induriti"] = {
396384,
},
["Schianto Glaciale"] = {
396388,
},
["Grandine Glaciale"] = {
396393,
396394,
},
["Rustling Bush (DNT)"] = {
396397,
396433,
396636,
396655,
},
["Tormenta Gelida"] = {
396399,
396400,
396401,
},
["[DNT] Scene 07 - Conversation"] = {
396405,
396408,
},
["Velocità Scivolosa"] = {
396407,
},
["Sovraccarico Primordiale"] = {
396411,
},
["Dolphins [DNT]"] = {
396413,
},
["Detonazione dell'Uragano"] = {
396415,
397109,
},
["Portale: Foresta di Giada"] = {
396416,
},
["Portale: Valle di Torvaluna"] = {
396417,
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
["Fiamme Primordiali"] = {
396432,
},
["Reclutamento Servitore"] = {
396436,
},
["Tecnologia da Scivolata"] = {
396437,
},
["[DNT] Test: Area Trigger Print"] = {
396440,
},
["Cappello dell'Esploratore Enorme"] = {
396443,
396444,
},
["Violatore Spaziale Personale"] = {
396446,
},
["Voraxian visits a boat [DNT]"] = {
396448,
},
["Flashy Rocks Aura"] = {
396449,
},
["Lanterna a Farfalla"] = {
396450,
},
["[DNT] Butterfly Lantern"] = {
396453,
396456,
396458,
},
["Spruzzo Cristallizzante"] = {
396454,
},
["Pozione della Velocità Smodata"] = {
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
["Sorgente Rinvigorente Scongelata"] = {
396466,
396472,
},
["Frattura Terrigena"] = {
396467,
396474,
396488,
396489,
396495,
396496,
396503,
},
["Breccia nella Barriera"] = {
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
["Brandelli di Benda Primordiale"] = {
396481,
},
["Selezione Bevanda"] = {
396482,
},
["Scoppio della Bolla"] = {
396486,
396492,
},
["Fuoco Convocato"] = {
396487,
},
["DNT - Valdrakken Accord - Rank 06 Unlock Quest"] = {
396490,
},
["Gelo Convocato"] = {
396494,
},
["DNT - Valdrakken Accord - Rank 07 Unlock Quest"] = {
396497,
},
["Highlight Check (DNT)"] = {
396499,
},
["Lancio del Cappello"] = {
396500,
421669,
},
["Runa Trivellapietra"] = {
396501,
},
["Terra Convocata"] = {
396502,
},
["Fulmine Convocato"] = {
396508,
},
["Esperienza Deossigenata"] = {
396509,
},
["Clear Highlights (DNT)"] = {
396510,
},
["Neve Accecante"] = {
396514,
},
["Dragonriding Debug Glyph Test [DNT]"] = {
396516,
},
["Tiro Lancia!"] = {
396528,
396531,
396838,
396841,
396842,
},
["Fili Esplosivi Elettrificati"] = {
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
["Balla, Balla fino alla Morte"] = {
396539,
},
["Spallacci Freddi"] = {
396540,
},
["[DNT] Near Raven Hill Mansion"] = {
396542,
},
["Borsellino Smarrito"] = {
396543,
},
["Terreno Carbonizzato"] = {
396544,
},
["Ipko Ghost Transform [DNT]"] = {
396547,
},
["[DNT] Send Event: Play ARTC"] = {
396554,
},
["Stendardo di Guerra dell'Ira"] = {
396555,
396594,
397186,
},
["Cieli Tonanti"] = {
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
["Tiro della Corda!"] = {
396569,
396570,
396572,
396574,
},
["Scaglie Temprate"] = {
396571,
},
["DNT - Valdrakken Accord - Rank 09 Unlock Quest"] = {
396573,
},
["Arcane Ice [DNT]"] = {
396576,
},
["Corno dell'Alacrità"] = {
396577,
396579,
396584,
396585,
396586,
396587,
},
["Pelle di Scisto"] = {
396578,
},
["[DNT] Crystallized Steelshard Cosmetic Desaturate"] = {
396583,
},
["Sorseggio Kafa"] = {
396589,
},
["Teletrasporto: Costa Ingioiellata"] = {
396591,
},
["Sogno con Wistera"] = {
396593,
},
["Gelo Stordente"] = {
396595,
},
["Echi della Tempesta"] = {
396597,
},
["DNT - Valdrakken Accord - Rank 10 Unlock Quest"] = {
396598,
},
["Strapparmatura"] = {
396599,
},
["[DNT]Leave Area, play RTC2"] = {
396602,
},
["Belato Stridente"] = {
396605,
},
["Cono di Scintille"] = {
396606,
396622,
},
["Sblocco a Livello di Account dei Talenti della Guarnigione"] = {
396612,
},
["Veleno di Pietra"] = {
396614,
1298417,
1298418,
},
["Squartamento della Tempesta"] = {
396617,
},
["Hold Fish (DNT)"] = {
396619,
397009,
},
["Tilapia Flaccida"] = {
396621,
},
["Metamorfosi: Sedia Stravagante"] = {
396623,
},
["Fenditura della Tempesta"] = {
396624,
396649,
396779,
396801,
},
["Spruzzo di Tossine"] = {
396625,
},
["[DNT] Apply Override Bag of Helpful Goods"] = {
396626,
},
["Ricerca nella Borsa di Oggetti Utili"] = {
396627,
456663,
},
["DNT - Valdrakken Accord - Rank 12 Unlock Quest"] = {
396628,
},
["Divoramento Putrido"] = {
396629,
1244931,
},
["DNT - Valdrakken Accord - Rank 13 Unlock Quest"] = {
396630,
},
["DNT - Valdrakken Accord - Rank 17 Unlock Quest"] = {
396632,
},
["Rustling Bush [DNT]"] = {
396634,
396662,
},
["DNT - Valdrakken Accord - Rank 18 Unlock Quest"] = {
396635,
},
["Agguato Sanguinario"] = {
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
["Richiamo Drospetti"] = {
396642,
},
["[DNT] Timeless Sight"] = {
396644,
},
["Istinto Selvaggio"] = {
396645,
},
["Sonnolenza di Smeraldo"] = {
396647,
},
["[DNT]Ice Bomb Area Trigger Spell Visual"] = {
396652,
},
["DNT - Valdrakken Accord - Rank 20 Unlock Quest"] = {
396656,
},
["DNT - Valdrakken Accord - Rank 15 Unlock Quest"] = {
396657,
},
["Dardi Tonanti"] = {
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
["Scivolare sul Bagnato"] = {
396666,
396668,
},
["Possesso di Molte Carte di Hearthstone"] = {
396669,
},
["[DNT] Tuskarr Wear Bling Glasses"] = {
396670,
},
["DNT - Valdrakken Accord - Rank 25 Unlock Quest"] = {
396673,
},
["Taglio Dirompente"] = {
396674,
404907,
},
["Squartamento Emorragico"] = {
396675,
},
["[DNT] ] Chargath Teleport"] = {
396677,
},
["Burrasca Finale"] = {
396681,
396691,
396929,
},
["Arvillo Perduto"] = {
396683,
},
["Tempesta di Insetti Rapida"] = {
396684,
396685,
},
["Nova del Magma"] = {
396689,
},
["Volo Incerto"] = {
396690,
},
["DNT - Valdrakken Accord - Rank 27 Unlock Quest"] = {
396692,
},
["Metamorfosi: Lampione"] = {
396693,
},
["Fire Infusion [DNT]"] = {
396694,
},
["Colpi Spaccaterra"] = {
396695,
396696,
396697,
},
["Capsula d'Alacrità Offensiva"] = {
396700,
},
["DNT - Valdrakken Accord - Rank 28 Unlock Quest"] = {
396701,
},
["DNT - Valdrakken Accord - Rank 29 Unlock Quest"] = {
396702,
},
["Offerta Barile"] = {
396703,
396994,
397736,
397739,
},
["DNT - Valdrakken Accord - Rank 30 Unlock Quest"] = {
396704,
},
["Quest Cleanup"] = {
396705,
},
["[DNT]Volcano Spawn"] = {
396707,
},
["Artiglio Glaciale"] = {
396708,
},
["[DNT]Random Arcane Effect Trigger Spell"] = {
396711,
},
["Spezzacortecce"] = {
396716,
},
["Flag Quest [DNT]"] = {
396726,
466227,
466228,
466229,
466230,
},
["Guardingo della Cripta"] = {
396728,
396730,
396732,
},
["Solcaonde di Iskaara"] = {
396729,
},
["Stanza del Tesoro"] = {
396731,
398173,
408073,
1318775,
},
["[DNT] Waterwalkers - Override Button"] = {
396733,
},
["Manto della Tempesta"] = {
396734,
},
["Cadavere Rigonfio"] = {
396735,
396745,
396750,
},
["[DNT]Volcanic Eruption"] = {
396736,
},
["Balzo Colossale"] = {
396739,
396740,
},
["Doppia Pinzata"] = {
396742,
},
["Taivan Test [DNT]"] = {
396744,
},
["[DNT] Reward Baby Turtle"] = {
396747,
},
["Zanne Glaciali"] = {
396751,
396759,
},
["Barlume di un Sogno"] = {
396753,
400736,
},
["Replay Conversation [DNT]"] = {
396754,
},
["Spezzatempo"] = {
396757,
415303,
},
["Dream Manifest [DNT]"] = {
396763,
},
["Solcaonde Equipaggiati"] = {
396764,
},
["Alianti Acquatici Equipaggiati"] = {
396766,
},
["Rimozione Modifica"] = {
396767,
},
["Scudo Sismico"] = {
396774,
},
["Brutalità Terrigena"] = {
396775,
},
["Tonico del Rinnovamento Potente"] = {
396776,
},
["Kit di Rimozione del Meccanista"] = {
396777,
},
["Breakable Standing Scrubbing (Actually Loops)"] = {
396778,
},
["Scudo Congelato"] = {
396780,
},
["Unità a Trasposizione Plenaria"] = {
396781,
},
["[DNT] Human Taking Notes"] = {
396785,
},
["Inseguimento Gelido"] = {
396786,
396797,
396810,
397088,
397089,
397090,
},
["Guardia Protettiva delle Fiamme"] = {
396787,
396803,
},
["Brina Ventosa"] = {
396788,
396789,
396792,
396794,
396795,
},
["Puntura Caustica"] = {
396796,
},
["Riflettore Arcano"] = {
396799,
},
["[DNT] Chasing the Wind Convo Started"] = {
396800,
},
["Sorgente Congelata"] = {
396804,
432775,
},
["Shape Earth"] = {
396806,
},
["Sbudellamento Selvaggio"] = {
396807,
},
["Volopattino Arcano"] = {
396808,
},
["Invisibilità Personale"] = {
396809,
},
["Detonazione Mistica"] = {
396812,
1278011,
1278012,
},
["Massacro Congelato"] = {
396814,
396820,
1227501,
1227503,
1227518,
},
["Metamorfosi: Proto-Draghetto"] = {
396815,
},
["Muco Congelante"] = {
396823,
396828,
396829,
},
["Dardo dell'Inverno"] = {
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
["Estrazione Conoscenza"] = {
396849,
},
["[DNT] Inside Raven Hill Mansion"] = {
396851,
},
["[DNT] Fire Cloud Area Trigger Spell Visual"] = {
396852,
},
["Strappo dell'Essenza"] = {
396854,
422559,
},
["Azureblade Leash Trigger"] = {
396855,
},
["Gas Caldo"] = {
396858,
},
["Spuntone Sismico"] = {
396859,
},
["Artigli Potenziati dallo Sha"] = {
396860,
396862,
},
["Detonazione Cristallina"] = {
396861,
},
["10.0.5 - Stormwind/Orgrimmar - A/H - Trading Post - Monthly - JZB [DND]"] = {
396864,
},
["Tè di Fiorceci Cerulei"] = {
396867,
},
["Scoppio Bolla d'Acqua"] = {
396874,
},
["Clessington Raven Hill Force Reaction (DNT)"] = {
396875,
},
["[DNT]Water Bubble Reduction"] = {
396880,
},
["Baluardo di Vapore"] = {
396881,
396882,
},
["Fuoco Piccolo (Cosmetico) (Medio)"] = {
396885,
},
["Suppress Transforms [DNT]"] = {
396886,
},
["Teletrasporto Cadaveri"] = {
396893,
},
["Flame Destabilization"] = {
396894,
},
["Armamenti Distruttivi della Scaglia"] = {
396896,
},
["Armamenti Fragili"] = {
396897,
},
["Cancel Blocker Aura [DNT]"] = {
396900,
1308845,
},
["Gestore Sblocco a Livello di Account dei Talenti della Guarnigione"] = {
396901,
},
["Soup Scene [DNT]"] = {
396902,
},
["Soffio di Fuoco di Giada"] = {
396907,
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
["Forniture da Caccia Abbandonate"] = {
396923,
},
["Venti Propizi"] = {
396927,
},
["Richiamo del Bakar!"] = {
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
["Fiala"] = {
396962,
431969,
},
["[DNT] In Bounds"] = {
396967,
400398,
},
["Detonazione Deterrente"] = {
396969,
396971,
396974,
},
["[DNT] In Bounds Heartbeat"] = {
396970,
396973,
},
["Pasto Condiviso"] = {
396972,
},
["Battle Ready"] = {
396976,
},
["Summon invis bunny [DNT]"] = {
396978,
},
["Event Skybox Master"] = {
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
["Compagno Scheggiola"] = {
397001,
397002,
},
["Lancio Rete!"] = {
397003,
397024,
},
["Despawn Summon [DNT]"] = {
397006,
},
["Spigola Rimbalzante"] = {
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
["Tempesta Glaciale Instabile"] = {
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
["Pressione del Vento"] = {
397027,
},
["Evocazione: Iena"] = {
397030,
397031,
465385,
},
["Lancio Cibo per Iene"] = {
397032,
397033,
397042,
},
["DNT - Iskaara Tuskarr - Rank 26 Unlock Quest"] = {
397034,
},
["Allineamento Materia"] = {
397035,
397036,
},
["Strappo Corporeo"] = {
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
["Controllo Mercante Ordini d'Artigianato"] = {
397053,
},
["[DNT] Freed the Tuskarr"] = {
397054,
},
["Tè di Rooibos di Rubino"] = {
397055,
},
["Tè d'Orzo Ambrato"] = {
397056,
},
["Spawn Ping Backup [DNT]"] = {
397057,
},
["Spell Ping Backup [DNT]"] = {
397058,
},
["Tè Verde in Foglie"] = {
397060,
},
["Caffè Nero"] = {
397061,
},
["DNT - Iskaara Tuskarr - Rank 05 Unlock Quest"] = {
397063,
},
["Lancia d'Osso di Balena"] = {
397065,
397066,
},
["Tè Ancestrale"] = {
397069,
},
["Fischietto del Cacciatore"] = {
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
["Corno Impalante"] = {
397092,
397094,
},
["Morsa d'Alga"] = {
397093,
397095,
},
["Teletrasporto: Adunanza di Cobalto"] = {
397097,
},
["Teletrasporto: Biblioteca di Cobalto"] = {
397098,
},
["Attesa del Giovane Belvo"] = {
397101,
},
["Egida del Difensore"] = {
397103,
},
["RP Scene Sundered Flame Intro"] = {
397106,
},
["RP Scena Sacco della Cripta"] = {
397107,
},
["Barriera Mareale"] = {
397108,
},
["Devastazione Primordiale"] = {
397112,
},
["[DNT] Teach Taxi Nodes"] = {
397116,
},
["Fiasca dei Tarasek"] = {
397120,
},
["Mistura delle Strillastormo"] = {
397121,
},
["Frutto Delizioso"] = {
397122,
},
["Primal Blizzard [DNT]"] = {
397124,
397127,
},
["[DNT] Boulder Vehicle Area Trigger Visual"] = {
397126,
},
["Gravitazione Sepolcrale"] = {
397128,
},
["[DNT] Boulder Roll"] = {
397136,
},
["Detonazione Macigno"] = {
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
["Fumo nell'Occhio"] = {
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
["Esplosione Stalagmite"] = {
397177,
},
["Taivan Fermato"] = {
397183,
397201,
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
["Vulnerabilità Sonica"] = {
397210,
},
["Clear Sonic Vulnerability (DNT)"] = {
397212,
},
["[DNT] Storm Bolt"] = {
397218,
},
["Potenziato dal Fuoco"] = {
397220,
},
["Potenziato dalla Terra"] = {
397221,
},
["Potenziato dall'Acqua"] = {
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
["Granborbotto"] = {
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
["Set: Ornamenti Rosei del Viandante"] = {
397368,
},
["Set: Fili Rosei del Vagabondo"] = {
397371,
},
["Draft"] = {
397372,
397373,
},
["[DNT] Clear Empower Cooldown"] = {
397374,
},
["Bersaglio di Fronte a Me"] = {
397375,
},
["Frantumazione Manto"] = {
397382,
},
["Manto Frantumato"] = {
397384,
},
["La Picchiata dell'Errante"] = {
397388,
},
["[DNT] Penalty Countdown"] = {
397389,
},
["Tuono Letale"] = {
397394,
},
["Gemma d'Ombra del Curavuoto"] = {
397399,
},
["Alluce di Fauci d'Ossa"] = {
397400,
},
["Battionde Straordinario"] = {
397406,
},
["Spawn FX [DNT]"] = {
397408,
},
["Dead FX [DNT]"] = {
397409,
},
["Set: Ornamenti Arancioni del Viandante"] = {
397413,
},
["Set: Fili Arancioni del Vagabondo"] = {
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
["Essenza di Fiamma"] = {
397428,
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
["Manifestazione d'Aria"] = {
397445,
},
["Manifestazione di Terra"] = {
397447,
},
["Manifestazione di Fuoco"] = {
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
["Influenza del Fuocodraco"] = {
397454,
398311,
},
["DEPRECATED"] = {
397456,
},
["(DNT) - Generic - Water Walk - No Visual"] = {
397459,
},
["Ruggito Fiammeggiante"] = {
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
["Entrata Rocca dei Lupi Bianchi"] = {
397489,
},
["Annullamento Oscurità dell'Isola Teschio di Drago"] = {
397490,
},
["Cosmetic - Taking Notes"] = {
397499,
424726,
},
["Cogitazione Fusa"] = {
397507,
},
["Taxi"] = {
397508,
},
["Rovina Fusa"] = {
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
["Immolazione Disperata"] = {
397514,
405473,
409359,
},
["Separazione Devastante"] = {
397515,
397534,
408109,
408967,
},
["Congelatore Perfido"] = {
397518,
397519,
397520,
397531,
},
["Serenità Adirata"] = {
397525,
400314,
},
["Channel: Fire Missiles 2. [DNT]"] = {
397529,
},
["Channel: Fire Missiles [DNT]"] = {
397530,
},
["Equipaggiamento di Base"] = {
397536,
},
["Detriti della Caverna"] = {
397537,
400450,
406452,
406522,
407927,
408107,
},
["Egida degli Elementi"] = {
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
["Melma Antica"] = {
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
["Evocazione: Soldato"] = {
397584,
397585,
},
["Evocazione: Ladro"] = {
397586,
397587,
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
["Elisir della Velocità di VanCleef"] = {
397607,
},
["[DNT] Good Students' Reward Chest"] = {
397615,
},
["Ossa Disturbate"] = {
397616,
397617,
},
["Intensità Leggendaria"] = {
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
["Transoculare Celestiale"] = {
397719,
398838,
398854,
},
["[DNT]Summon Servant"] = {
397724,
},
["Rimozione Guardiana Bracithal"] = {
397731,
398706,
},
["Parola di un degno alleato"] = {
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
["Intensità Epica"] = {
397748,
},
["Intensità Rara"] = {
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
["Manipolatore Caricato dalla Tempesta"] = {
397767,
},
["Macigno Riverberante"] = {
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
["Pozza di Onde"] = {
397784,
397787,
},
["Geyser Corrotto"] = {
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
["Nebbia Contaminata"] = {
397795,
},
["Vortice Corrotto"] = {
397796,
397797,
397798,
397799,
},
["Cancel [DNT]"] = {
397805,
},
["Contusione della Slavina"] = {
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
["Ordine: Aggressione"] = {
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
["Entrata Cassa"] = {
397822,
},
["Uscita Cripta"] = {
397823,
400692,
},
["Galleggianti Eccessivi"] = {
397827,
},
["[DNT] Cosmetic Building Effects"] = {
397831,
},
["Supplica di Ursoc"] = {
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
["Capitolo 1 Vastità Azzurra Completato"] = {
397851,
1291047,
},
["Essenza di Forgiacciaio Notevole"] = {
397853,
},
["[DNT] Aerial Buffet"] = {
397854,
},
["Essenza di Forgiacciaio Rimarchevole"] = {
397855,
},
["Essenza di Veracciaio Notevole"] = {
397856,
},
["Essenza di Veracciaio Rimarchevole"] = {
397857,
},
["Ingranaggio Oliosaldo Notevole"] = {
397858,
},
["Ingranaggio Oliosaldo Rimarchevole"] = {
397859,
},
["Grilletto di Puroferro Notevole"] = {
397860,
},
["Grilletto di Puroferro Rimarchevole"] = {
397861,
},
["Essenza Bruciata Notevole"] = {
397862,
},
["Essenza Bruciata Rimarchevole"] = {
397863,
},
["Essenza di Malastoffa Notevole"] = {
397864,
},
["Essenza di Malastoffa Rimarchevole"] = {
397865,
},
["Cristallo dell'Arma Notevole"] = {
397866,
},
["Cristallo dell'Arma Rimarchevole"] = {
397867,
},
["[DNT] Zephyr Slam"] = {
397868,
},
["Event Start Conversation [DNT]"] = {
397873,
},
["Cascata Glaciale"] = {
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
["Increspatura Contaminata"] = {
397878,
},
["[DNT] Storm Boss Cosmetic Channel - Pet - Earth"] = {
397879,
},
["Diluvio Crescente"] = {
397880,
397881,
},
["Visuale Chiave"] = {
397884,
},
["Accept"] = {
397890,
397894,
397902,
397905,
},
["Calcio del Sole Calante"] = {
397904,
},
["Clear Disabled (DNT)"] = {
397906,
},
["3 portals convo blocker [DNT]"] = {
397909,
},
["Nebbia della Profanazione"] = {
397914,
},
["Portal Reactivated convo blocker [DNT]"] = {
397915,
},
["Boss convo blocker [DNT]"] = {
397920,
},
["Tecnovisori"] = {
398013,
414539,
417726,
},
["Occhiali Gingillosi Strani"] = {
398014,
417727,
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
["Raggio Penetrante"] = {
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
["Potenziamento di Tempesta e di Fiamma"] = {
398065,
},
["Potenziamento di Terra e di Ghiaccio"] = {
398076,
},
["Vigore degli Elementi"] = {
398078,
},
["[DNT] Remove Frostwolf Buffs"] = {
398080,
},
["Fonte di Calore Spenta"] = {
398083,
},
["Implementazione"] = {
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
["Sorgente di Calore - Attivata"] = {
398090,
},
["Attivazione Suggerimento"] = {
398091,
},
["Informazioni"] = {
398108,
},
["[DNT] Test Object"] = {
398114,
},
["Fine Incantesimo"] = {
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
["Castone a Strati per Medaglione - Potenziamento"] = {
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
["Camminata"] = {
398149,
1220994,
1231458,
1247949,
1248469,
1249458,
1329899,
},
["Concentrazione Sinistra"] = {
398151,
},
["Grido d'Angoscia"] = {
398152,
398153,
398154,
},
["Forma di Mezzorso Mantogelido"] = {
398155,
398157,
398158,
398168,
},
["[DNT] Drakefire Torrent"] = {
398156,
},
["Piazzamento Tenda degli Gnoll"] = {
398159,
398162,
398308,
},
["Traccia Arcana"] = {
398161,
398171,
398172,
398174,
398177,
1303858,
},
["Istruzioni a Dionaessa"] = {
398167,
},
["Spiffero"] = {
398170,
},
["[DNT]The Raging Tempest Player Check"] = {
398175,
398176,
},
["Supplica di Ursol"] = {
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
["Barriera Congelata"] = {
398187,
},
["Frantumazione Granulo Primordiale"] = {
398188,
},
["[DNT]Cleansing Flames Mead Hall"] = {
398190,
398191,
398192,
},
["Voce del Padrone"] = {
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
["Richiamo delle Viverne dei Venti"] = {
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
["Utilizzo Viverna dei Venti"] = {
398230,
},
["Posizionamento Giocattolo 01 T2"] = {
398231,
},
["Posizionamento Giocattolo 01 T3"] = {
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
["Posizionamento Giocattolo 03 T1"] = {
398245,
},
["Posizionamento Giocattolo 02 T1"] = {
398246,
},
["[DNT] Fae Sign R Discovered"] = {
398247,
},
["Posizionamento Giocattolo 02 T2"] = {
398248,
},
["Posizionamento Giocattolo 02 T3"] = {
398249,
},
["Difensore dei Mantogelido"] = {
398250,
398252,
},
["Frantumazione Furiosa del Difensore Mantogelido"] = {
398254,
},
["Artigianato"] = {
398268,
1304125,
},
["[DNT] Remove Inert"] = {
398269,
},
["Giocattolo Vicino"] = {
398270,
},
["Colpo del Difensore Mantogelido"] = {
398271,
},
["Supremazia dell'Inverno"] = {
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
["Passi Controvento"] = {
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
["Totem dei Mantogelido"] = {
398292,
398322,
},
["Benedizione dei Mantogelido"] = {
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
["Signore del Vento Furente"] = {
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
["Furia dei Mantogelido"] = {
398320,
},
["Dovere del Guardiano"] = {
398324,
398666,
398668,
398672,
398673,
399785,
400741,
},
["Missili della Tempesta di Vento"] = {
398325,
},
["Piazzamento Tenda del Mercato"] = {
398327,
398328,
398329,
},
["[DNT] To Tomb of Tyr"] = {
398330,
},
["Piazzamento Tenda della Spedizione delle Scaglie di Drago"] = {
398332,
398333,
398334,
},
["Esplosione della Tempesta di Vento"] = {
398336,
},
["[DNT] Clessington Kill Credit"] = {
398340,
},
["Lancio Monete d'Oro"] = {
398341,
},
["Corrotto!"] = {
398343,
},
["Focusing Aura [DNT]"] = {
398348,
},
["Tornado Fiammeggiante"] = {
398366,
},
["Morso Pietrificante"] = {
398370,
398373,
},
["Gigaimpatto"] = {
398380,
},
["[DNT] Drakefire Control"] = {
398381,
},
["Guscio Cristallino"] = {
398391,
},
["Urto del Totem Curativo"] = {
398393,
},
["Carica con Incornata"] = {
398394,
398553,
},
["Artiglio Fiammeggiante"] = {
398397,
},
["Artiglio Solforoso"] = {
398398,
398399,
},
["Evocazione Furiosa"] = {
398400,
398401,
398412,
},
["Ride Wind of the Isles Kill Credit Giver [DNT]"] = {
398402,
},
["Inseguimento Furioso"] = {
398403,
},
["Ipercorretto"] = {
398404,
},
["Forza Furiosa"] = {
398406,
398410,
},
["+10 Scuoiatura Classica"] = {
398413,
},
["+10 Scuoiatura di Cataclysm"] = {
398414,
},
["+10 Scuoiatura di Draenor"] = {
398416,
},
["+5 Estrazione Classica"] = {
398424,
},
["+4 Estrazione di Pandaria"] = {
398426,
},
["+10 Raccolta di Nordania"] = {
398432,
},
["[DNT]Shatter Soul"] = {
398433,
398439,
398442,
},
["+10 Raccolta di Draenor"] = {
398434,
},
["+5 Erbalismo Classico"] = {
398436,
},
["Sorbetto all'Acquavite"] = {
398438,
},
["Passo Arcano"] = {
398446,
431517,
},
["[DNT] Amulet RP Kill Credit"] = {
398454,
},
["Alex and Kal Arrive (DNT)"] = {
398455,
},
["Rutto di Ciottolo"] = {
398464,
398465,
398467,
},
["[DNT] Clear Raszageth Auras on Players"] = {
398466,
},
["Legame Infranto"] = {
398468,
398469,
},
["Departing (DNT)"] = {
398472,
},
["Massacro Galvanico"] = {
398473,
398474,
398477,
398483,
},
["Trasporto Lanterna"] = {
398476,
408660,
},
["Rutto Sulfureo"] = {
398479,
398487,
},
["Conditional Emote - Ready [DNT]"] = {
398481,
1216615,
},
["Lancio Giocattolo 01 T1"] = {
398485,
},
["Presenza Opprimente"] = {
398486,
398511,
398518,
},
["Lancio Giocattolo 01 T2"] = {
398489,
},
["Lancio Giocattolo 01 T3"] = {
398490,
},
["Lancio Giocattolo 02 T1"] = {
398491,
},
["Lancio Giocattolo 02 T2"] = {
398492,
},
["Lancio Giocattolo 02 T3"] = {
398493,
},
["Ago di Magma"] = {
398494,
},
["Ago Sulfureo"] = {
398496,
},
["Ago di Roccia"] = {
398497,
456851,
1246773,
},
["Zanna di Lava"] = {
398500,
},
["Rusziona è Vicina"] = {
398502,
},
["Zanna Solforica"] = {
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
["Teletrasporto: Archivi Azzurri"] = {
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
["Polvere Animata"] = {
398523,
},
["[DNT] Kill Credit: Bluebill Waddler"] = {
398524,
398525,
},
["[DNT] Aura 3/FIN"] = {
398529,
},
["Magma Ribollente"] = {
398541,
398542,
398543,
401202,
401203,
401204,
411395,
417924,
417925,
417929,
},
["Aura Schiacciante"] = {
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
["Dono della Fossa del Tuono"] = {
398555,
},
["[DNT] Conversation 1"] = {
398556,
},
["Cosmetic - Alpha State 1% (SMART)"] = {
398557,
},
["Cattiveria Conduttiva"] = {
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
["Elementale all'Attacco"] = {
398563,
398566,
398571,
398587,
},
["Dispositivo dell'Apocalisse Difettoso"] = {
398572,
},
["Lancio Dispositivo dell'Apocalisse"] = {
398573,
398577,
},
["[DNT] Convo Increment"] = {
398574,
},
["Lancio Aura Missione"] = {
398575,
},
["Trasporto Dispositivo dell'Apocalisse"] = {
398576,
},
["Trigger Ambush (DNT)"] = {
398580,
},
["Raffica Amara"] = {
398581,
398582,
398583,
398584,
398586,
},
["Giorno dell'Apocalisse"] = {
398585,
},
["Portale: Foresta di Cristallo"] = {
398588,
},
["Ecolocalizzatore"] = {
398593,
},
["Trasporto Tartaruga"] = {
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
["Scoria d'Ombrofuoco"] = {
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
["Rottura Stasi"] = {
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
["Spaventato!"] = {
398627,
1233788,
},
["Mod Phase Shift [DNT]"] = {
398633,
443801,
1302318,
},
["Colpolesto Esplosivo"] = {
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
["Nuovo Giocattolo"] = {
398642,
},
["Creazione Libro"] = {
398645,
},
["Raccolta Anello con Sigillo"] = {
398661,
},
["[DND] Frozen Imbued Vision"] = {
398675,
},
["Daga Insanguinata"] = {
398677,
},
["Rescue Research [DNT]"] = {
398680,
},
["Stretta dell'Inverno"] = {
398681,
},
["Ritorno di Fiamma Congelato"] = {
398690,
},
["[DNT] Ball Lightning"] = {
398701,
},
["[DNT] Encounter - Despawn unit if the summoner leaves combat (alive)"] = {
398702,
},
["\"Pesca\""] = {
398703,
},
["Armi Affamate di Battaglia"] = {
398704,
},
["Arma Affamata di Battaglia"] = {
398705,
},
["Dispositivo ad Arco"] = {
398714,
398774,
},
["Balista Antica"] = {
398717,
398718,
},
["Birra Ristoratrice"] = {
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
["onInteract Toy 01 T1"] = {
398745,
},
["Onore della Guardia del Leone"] = {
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
["Catena Uncinata Sinistra"] = {
398758,
},
["onInteract Toy 01 T2"] = {
398761,
},
["onInteract Toy 01 T3"] = {
398762,
},
["+15 Pesca delle Isole dei Draghi"] = {
398763,
},
["onInteract Toy 02 T1"] = {
398764,
},
["onInteract Toy 02 T2"] = {
398765,
},
["Catena Uncinata Destra"] = {
398766,
},
["onInteract Toy 02 T3"] = {
398767,
},
["Costruzione Fuoco da Campo"] = {
398770,
},
["Ping Sondaggio Bersaglio"] = {
398775,
},
["Push Actionset [DNT]"] = {
398778,
},
["Dragonspawn Glasses [DNT]"] = {
398781,
},
["Intrappolamento Preda"] = {
398782,
},
["Cancel All Drakefire Influence (DNT)"] = {
398783,
},
["Campione degli Orchi"] = {
398785,
},
["[DNT] Inside Northshire Abbey"] = {
398802,
},
["Barriera Implacabile"] = {
398815,
398816,
},
["Aspetto Pittorico"] = {
398819,
},
["Boss Is Active [DNT]"] = {
398820,
},
["Boss Is Inactive [DNT]"] = {
398821,
},
["Ping Sondaggio Bersaglio di Prova"] = {
398823,
},
["[DNT] Karranisha Kill Credit"] = {
398824,
},
["[DNT] Raszageth Safe Fall"] = {
398825,
},
["Lancio Anatra"] = {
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
["Creazione Anatra Arrosto Deliziosa"] = {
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
["Sformato Triste"] = {
398848,
},
["[DNT] Bag of Cactus Apples Visual"] = {
398850,
},
["Cibo..."] = {
398851,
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
["[Raszageth Debug] Denergize Titan Prisons by 1%"] = {
398863,
},
["Evocazione: Proto-Draco"] = {
398864,
398865,
399002,
399003,
399011,
399012,
399026,
399027,
},
["Zalethgos è Vicino"] = {
398866,
},
["[DNT] Summon Zalethgos"] = {
398867,
},
["Nimbulatus Spawn Viz [DNT]"] = {
398869,
},
["Flux"] = {
398871,
},
["Tremblor"] = {
398873,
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
["Ritrovamento"] = {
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
["Annullamento Evocazione: Proto-Draco"] = {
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
["Portale: Isola Proibita"] = {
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
["Affondo Aggiuntivo"] = {
398900,
398959,
},
["[DNT] Kill Credit: Try on Glasses"] = {
398903,
},
["Prima Moneta"] = {
398906,
},
["Con Indosso Occhiali da Sole con Strass"] = {
398909,
},
["Invasore di Magma"] = {
398912,
398915,
410555,
},
["Pittura di Sangue"] = {
398917,
},
["[DNT] Blood Pool Visual"] = {
398918,
},
["Con Indosso Occhiali da Sole Blu"] = {
398927,
},
["Con Indosso Occhiali Accecanti"] = {
398928,
},
["[DNT] Timing Aura"] = {
398929,
398935,
},
["Gabbia Eterea"] = {
398930,
},
["Creazione Arcana"] = {
398931,
},
["Dadi di Lunacupa"] = {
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
["Furia di Fyrakk"] = {
398943,
409477,
409486,
409498,
409501,
410090,
410091,
410092,
},
["Fluido di Corruzione Aberrante"] = {
398948,
},
["Fluido di Raffreddamento Aberrante"] = {
398949,
},
["Fluido di Fusione Aberrante"] = {
398950,
},
["Fluido di Mescolatura Aberrante"] = {
398951,
},
["Fluido di Ventilazione Aberrante"] = {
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
["Zhusadormu è Vicino"] = {
398967,
},
["[DNT] Vault"] = {
398968,
409234,
},
["Vincoli Arcani"] = {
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
["Posidriss è Vicino"] = {
398993,
},
["[DNT] Summon Belastrasza"] = {
398994,
},
["Belastrasza è Vicina"] = {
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
["Teletrasporto: Ossario Velato"] = {
399008,
},
["Aggiornamento Fasi e Aure Zona"] = {
399009,
},
["Aggiornamento Fase - Ritardo 10 s"] = {
399010,
},
["Rituale dei Naga"] = {
399018,
},
["Rete Aggiuntiva - Foce del Fiume"] = {
399019,
},
["Rete Aggiuntiva - Zannatetra"] = {
399020,
},
["Rete Aggiuntiva - Forte di Tyr"] = {
399021,
},
["Rete Aggiuntiva - Salita Bruciante"] = {
399022,
},
["[DNT] Gathered Propoganda Kill Credit"] = {
399023,
},
["[DNT] Alex Maldra Conversation Kill Credit"] = {
399030,
},
["Ombrocenere"] = {
399031,
},
["Campo di Soffusione: Vento Cinereo"] = {
399032,
},
["Granchio al Cocco con Curry"] = {
399034,
},
["Bistecca di Talbuk Bruciata Piccante"] = {
399035,
},
["Salmone di Furialunga alla Griglia"] = {
399038,
},
["Banchetto per gli Antenati"] = {
399040,
},
["Bussola Perduta"] = {
399041,
},
["Remove Aura-Learn Special Recipes - Cooking Orc Heritage"] = {
399043,
},
["Gioco per Mascotte - Pesce di Gomma - Lancio Pallina"] = {
399046,
},
["Gioco per Mascotte - Pallina - Ha Pesce di Gomma"] = {
399048,
},
["Gioco per Mascotte - Pallina - Cambio Azione"] = {
399049,
},
["[DNT] Seeking Stormling"] = {
399055,
399056,
},
["Focus dell'Indomabile"] = {
399057,
},
["In Fishing Hole: Dragonskull Island [DNT]"] = {
399058,
},
["Loc 6 Net 1 Controller Aura [DNT]"] = {
399060,
},
["Presa del Granchio"] = {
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
["Rottura Conchiglia"] = {
399079,
399080,
},
["Carica Disintossicante"] = {
399084,
},
["Dardo d'Ombrolava"] = {
399086,
},
["[DNT] Catch Fish"] = {
399227,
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
["Traccia d'Odore 1"] = {
399288,
},
["[DNT] Cleansed Refti"] = {
399290,
},
["[DNT] - Unused Tyr Ability 4"] = {
399293,
},
["Luce di Tyr"] = {
399294,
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
["Segnale del Guaritore"] = {
399300,
399320,
399784,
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
["Evocazione: Imp Selvaggio"] = {
399319,
},
["Guaritore Dracthyr"] = {
399321,
399789,
},
["Create Mushroom Sample [DNT]"] = {
399323,
},
["Capture Aura [DNT]"] = {
399326,
},
["Potere del Polline!"] = {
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
["Combinazione Frantumante"] = {
399335,
399336,
399343,
},
["Ucci Ucci"] = {
399337,
},
["Scavo!"] = {
399339,
},
["Consapevolezza Insidiosa"] = {
399342,
},
["Lazo per Lumaca"] = {
399344,
399347,
},
["Maintain Summon - Kalecgos [DNT]"] = {
399345,
399350,
399490,
},
["[DNT]Summon Slime Object"] = {
399348,
},
["[DNT] To Tyrhold"] = {
399351,
},
["Zuppa Esplosiva"] = {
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
["Annusata Profonda"] = {
399500,
},
["Ricalibrato atomicamente."] = {
399502,
},
["Raffica Gelata"] = {
399504,
},
["Rinforzi Missione"] = {
399651,
},
["[DNT] Mid-quest Clan Removal"] = {
399652,
},
["Pittura Dappertutto!"] = {
399654,
},
["Onda d'Urto Fisica"] = {
399655,
},
["Raffica d'Ombrolava"] = {
399656,
},
["Costolette di Mammuceronte Abbondanti"] = {
399657,
},
["Consume Pollen [DNT]"] = {
399659,
},
["[DNT] Cancel Deep Sniff"] = {
399660,
},
["Bistecca di Talbuk alla Griglia"] = {
399661,
},
["Geyser d'Ombrolava"] = {
399662,
399663,
399664,
},
["Bee Pollen Accept Aura [DNT]"] = {
399665,
},
["Incantamento della Protezione"] = {
399666,
},
["Code di Gamberi dell'Oasi"] = {
399667,
},
["Braciole di Chimera con Formaggio"] = {
399669,
},
["Coscia di Zampalunga delle Pianure"] = {
399670,
},
["Aliante di Morqut"] = {
399675,
},
["Rimozione Aliante"] = {
399677,
399679,
},
["Esplosione d'Ombrolava"] = {
399678,
},
["Scambio d'Anima: Esalazione"] = {
399685,
},
["Magma Imbottigliato"] = {
399687,
399688,
399689,
},
["[DNT]Slime Trail"] = {
399694,
},
["Lancio Cibo per Pesci"] = {
399695,
399700,
},
["Trasformazione in Olie"] = {
399696,
399697,
},
["Aspetto Pittorico Elegante"] = {
399705,
},
["[DNT] Conversation - Q0 Accept"] = {
399706,
},
["Sintonia dei Giuramagie"] = {
399707,
},
["Salamantera Tuonofusa"] = {
399708,
},
["Maelstrom Arcano"] = {
399719,
},
["Vincolo Elementale Fallito"] = {
399720,
},
["Bombardamento Azzurro"] = {
399721,
399722,
399739,
},
["[DNT] Summon Healing Wing"] = {
399727,
399728,
},
["Retaggio del Leone"] = {
399729,
399730,
399731,
399752,
},
["Retaggio di Draenor"] = {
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
["Teletrasporto: Archivi"] = {
399740,
454773,
1288928,
},
["[DNT] Summon Tank Wing"] = {
399741,
399742,
},
["Evocazione: Cristallo della Distorsione"] = {
399744,
},
["Rinforzi Distorti"] = {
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
["[DNT] Summon Blue  Dracthyr"] = {
399757,
},
["Unione ad Alexstrasza"] = {
399760,
},
["Salto della Lumaca!"] = {
399761,
},
["Trattenuto"] = {
399763,
1297785,
},
["Bocciolo Vulcanico"] = {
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
["Evocazione: Pozzanghera di Lumache"] = {
399771,
},
["Evocazione: Pozzanghera di Melma"] = {
399772,
399776,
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
["Fiamme Totemiche"] = {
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
["Cesto di Pesci"] = {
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
["[DNT] Shaw Vanessa Stay awhile"] = {
400404,
},
["[DNT] Vehicle tells Climber to Abandon"] = {
399982,
},
["Rituale Invocafiamme"] = {
399987,
},
["Summon Slime Game Object (DNT)"] = {
399988,
},
["[DNT] Complete Clean-up"] = {
399993,
},
["Fiamma Energizzante"] = {
400006,
},
["Stordito dai Pesci"] = {
400007,
},
["Ursol's Wisdom [DNT]"] = {
400008,
},
["Scavo Rapido"] = {
400020,
},
["Scavo in Profondità"] = {
400025,
411041,
},
["Medaglione del Combattente Cremisi"] = {
400026,
},
["Fregio dell'Alacrità del Combattente Cremisi"] = {
400027,
},
["Emblema del Combattente Cremisi"] = {
400028,
},
["Senegos Goodbye (DNT)"] = {
400047,
},
["Assaggio di Birrinverno"] = {
400049,
},
["Bee Aggro Ping [DNT]"] = {
400051,
439529,
},
["Detonazione Dissonante"] = {
400052,
},
["Velo di Superbia"] = {
400053,
},
["Rapidità Cosmica"] = {
400059,
},
["Raccolta Penna"] = {
400061,
},
["Channel: Arcane to Target AoE [DNT]"] = {
400064,
},
["Polvere della Sonnolenza"] = {
400066,
},
["[DNT] Skull Cosmetic Aura"] = {
400072,
},
["Lame Falcianti"] = {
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
["Esito Diplomatico"] = {
400087,
},
["(DNT) Rolie Molie Olie: Cancel Everything"] = {
400088,
},
["Lezioni di Shaohao"] = {
400089,
},
["Lezione sul Dubbio"] = {
400097,
},
["Traccia d'Odore 1 Riempimento Area"] = {
400098,
},
["Lezione sulla Disperazione"] = {
400100,
400116,
400117,
},
["Lezione sulla Paura"] = {
400103,
},
["Lezione sulla Rabbia"] = {
400106,
400145,
400146,
},
["Successo Diplomatico - Possibilità di Pace"] = {
400107,
},
["Fallimento Diplomatico - Combattimento Eterno"] = {
400108,
},
["[DNT] Emote - Meditate Mists"] = {
400109,
},
["Per i Senzavolo"] = {
400110,
},
["Teleport to Theramore and kill credit [DNT]"] = {
400114,
},
["Discussione Diplomatica"] = {
400115,
},
["Furia delle Lumache!"] = {
400121,
},
["10.0.5 - Generic - Storm - Weapon Enchant - High"] = {
400122,
},
["[DNT] Silverpine"] = {
400123,
},
["Ping Controllore"] = {
400124,
408769,
},
["Calcaboschi"] = {
400126,
400129,
},
["Posizionamento di Myrrit"] = {
400130,
},
["Annusata"] = {
400131,
411068,
},
["Trasporto Myrrit"] = {
400133,
},
["Straziapiume"] = {
400135,
400138,
400144,
400159,
400161,
},
["[DNT] Storm Clickable Medium - Water"] = {
400136,
},
["Amico Niffen"] = {
400137,
},
["Tempesta Incessante"] = {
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
["Depredazione Selvaggia"] = {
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
["Dardo delle Ere"] = {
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
["Globo di Magma Instabile"] = {
400177,
400179,
400186,
400245,
400246,
400247,
},
["Raffica Corrosiva"] = {
400180,
413606,
413607,
},
["[DNT] Follow - Summon"] = {
400182,
},
["Vagando con Rupert"] = {
400189,
400302,
},
["[DNT] Push Keys"] = {
400195,
},
["Allucinazione della Paura"] = {
400196,
},
["[DNT] Drop Totem"] = {
400199,
},
["Fine Soverchiante"] = {
400205,
},
["Ursoc's Strength [DNT]"] = {
400217,
},
["Spine di Ferro"] = {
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
["Vagando con Rupert di Nuovo"] = {
400242,
401251,
409023,
409079,
409080,
409081,
},
["ClearAllDebuffs"] = {
400259,
},
["Polvere di Soppressione Draconica"] = {
400270,
400336,
},
["Notte Senza Luna"] = {
400278,
400360,
},
["Armatura di Scoria"] = {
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
["Frost Channel with small blue fireballs [DNT]"] = {
400285,
},
["Saggezza Infinita della Gentilmucca"] = {
400287,
},
["Tempo di Spaccare"] = {
400289,
},
["Raccolta Serpe d'Acqua"] = {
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
["Ossoomerang"] = {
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
["Vagando con Rupert e Arrivo"] = {
400304,
},
["Lingua: Mezzorso"] = {
400307,
},
["Vista dell'Ammazzadraghi"] = {
400308,
408167,
408173,
},
["RP Party Timeline Scene [DNT]"] = {
400311,
417311,
},
["Diapason Cristallino"] = {
400312,
400812,
},
["Borsello di Spezie Scintillante"] = {
400319,
400807,
},
["Pietra Sismica Amplificata"] = {
400323,
},
["Granchio Gracidante Elusivo"] = {
400325,
},
["Segnalibro di Cristallo Luminoso"] = {
400327,
400809,
},
["Cuoio Intatto Rinforzato"] = {
400328,
400814,
},
["Birra degli Orchi"] = {
400329,
},
["Valanga Risvegliata"] = {
400330,
400333,
400342,
},
["Trappole a Spuntoni"] = {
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
["Apertura Albero Tratti"] = {
400345,
400346,
400365,
400366,
},
["Creazione Configurazione Tratto"] = {
400347,
413218,
467301,
1213236,
1224708,
1248638,
1248719,
1248722,
1298481,
},
["Semi di Bocciolo di Vita Dormienti"] = {
400351,
},
["Teleport to Winterspring and kill credit [DNT]"] = {
400352,
},
["Runa Dissolvente Arcana"] = {
400353,
400811,
},
["Richiamo Segugio Infuocato"] = {
400356,
432691,
},
["Tridente Cerimoniale Antico"] = {
400357,
400808,
},
["Contusione Ossea"] = {
400358,
400362,
400371,
},
["Scatola Vocale Gnomesca"] = {
400359,
400810,
},
["Sparizione Prole Tempestosa"] = {
400361,
},
["Bracciale Amalgamato"] = {
400364,
},
["Prova Palla di Neve"] = {
400369,
},
["Protezione della Pietra"] = {
400372,
400373,
400374,
400375,
400376,
400378,
400443,
},
["Razioni Cronologicamente Ridistribuite"] = {
400379,
},
["Protezione della Tempesta"] = {
400380,
},
["Distorsore Posizionale"] = {
400383,
400384,
400419,
400425,
400434,
},
["Osso d'Animale Affilato"] = {
400388,
},
["[DNT] Raszageth - Corpse Transfer to Earth Platform"] = {
400389,
},
["[DNT] Elemental Release Snakes"] = {
400390,
},
["Aquilone di Morqut Tradizionale"] = {
400391,
400815,
},
["Baluardo di Voraxian"] = {
400396,
},
["Rottura Sigillo della Pergamena"] = {
400399,
400401,
400402,
400403,
},
["[DNT] Chat Bubble"] = {
400406,
435993,
435995,
443188,
470449,
1225777,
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
["Occhio Vigile di Voraxian"] = {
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
["Crescita Spiritica"] = {
400422,
},
["Riposizionamento Posizionale"] = {
400424,
408285,
},
["Raggio Infernale"] = {
400430,
400431,
400432,
402547,
404813,
},
["Corsa Cavalcadraghi"] = {
400433,
},
["Wild Scavenging Aura [DNT]"] = {
400437,
},
["Portatore d'acqua"] = {
400438,
},
["Ricerca di Umido"] = {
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
["Caldo Rovente"] = {
400441,
},
["Ricerca di Calore"] = {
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
["Portale Sperimentale"] = {
400448,
400451,
},
["[DNT] Call Climbers Center"] = {
400452,
409325,
},
["Test Veicolo Palla di Neve"] = {
400457,
400458,
},
["Furia dei Venti"] = {
400460,
},
["Furia Titanica"] = {
400462,
},
["Fine Osservazione"] = {
400464,
},
["Incantamento Cintura - Amplificatore Spaziale"] = {
400465,
},
["Zuppa Bomba Piccante"] = {
400466,
400467,
},
["Evocazione: Durak"] = {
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
["Ricarica Tattica"] = {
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
["Fendente della Frantumazione della Pietra"] = {
400481,
400482,
},
["[NYI] Start With Gold"] = {
400485,
},
["Fornace Fusa"] = {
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
["Piazzamento Stendardi"] = {
400489,
400491,
407453,
},
["Urlo dell'Ammazzadraghi"] = {
400492,
},
["Utilizzo Aliante"] = {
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
["Calore Impossibile"] = {
400512,
400514,
404372,
},
["Maintain Summon - Sindragosa [DNT]"] = {
400520,
400521,
400522,
},
["Passo delle Burrasche"] = {
400523,
},
["Annullamento Mappa"] = {
400526,
400527,
},
["Miglior Assassino"] = {
400530,
},
["Flusso della Foresta"] = {
400531,
470581,
},
["[DNT] Ping Birds G03"] = {
400532,
400548,
},
["Sintesi Selvaggia"] = {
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
["Pozione Purificante"] = {
400537,
400538,
},
["[DNT] Ping Birds G01"] = {
400546,
427902,
},
["Armatura del Draco"] = {
400549,
},
["Appunti della Spedizione della Fiamma Frammentata"] = {
400550,
},
["Summon Vile Spirits Visual Periodic [DNT]"] = {
400556,
},
["Permanent Feign Death (Small Dark Blood Pool, no anim)"] = {
400557,
442423,
442425,
442426,
},
["Immersione nella Caverna!"] = {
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
["Esplorazioni"] = {
400562,
},
["Eon Dummy [DNT]"] = {
400564,
},
["Ritorno alla Caverna!"] = {
400565,
},
["Fonte di Calore"] = {
400568,
},
["Event Trigger [DNT]"] = {
400570,
},
["Incense Burner Interacted [DNT]"] = {
400581,
},
["Evocazione Dilagante"] = {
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
["Annientamento Infinito"] = {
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
["Spirito dello Yak"] = {
400629,
},
["Dominio del Mare"] = {
400631,
400633,
400664,
400793,
},
["Ingresso Rottura del Terreno"] = {
400637,
},
["Abbandono Rottura del Terreno"] = {
400638,
},
["Termine Rottura del Terreno"] = {
400639,
},
["Assalto Divisorio"] = {
400641,
408239,
408242,
},
["Aspirazione della Pietra del Giuramento"] = {
400642,
402070,
408768,
408782,
410245,
},
["[DNT] Get Ingredients"] = {
400648,
},
["Scintilla di Tyr"] = {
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
["Lancio del Tormentatore"] = {
400662,
400663,
},
["Volo Draconico"] = {
400666,
},
["Entrata Cripta"] = {
400675,
400689,
},
["[DNT] Tied"] = {
400677,
},
["Pioggia di Devastazione"] = {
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
["Pesce Palla Pepato"] = {
400695,
400701,
400703,
},
["Affetto da Ombrofuoco"] = {
400697,
400753,
407867,
},
["Polvere d'Abbellimento Multiuso di Griftah"] = {
400698,
463429,
},
["[DNT] VanCleef's Elixir of Speed"] = {
400699,
},
["Vicinanza a Shaw nelle Marche Occidentali"] = {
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
["Scia di Magma"] = {
400712,
400713,
400714,
},
["Nube di Neve"] = {
400716,
},
["AI Need: Attack Friendly"] = {
400717,
},
["(DNT) Teleport to Zaralek Cavern"] = {
400718,
},
["(DNT) Falling"] = {
400720,
},
["Armamenti della Scaglia"] = {
400722,
},
["Razzo Tritatutto 9001"] = {
400733,
},
["[DNT] Fire Orb + Rocks Spinning"] = {
400738,
},
["Lumache al Lazo"] = {
400739,
},
["[DNT]Cancel Snail Lasso Override Aura"] = {
400740,
},
["[DNT] WQ Suppression"] = {
400742,
},
["Modifica di Sicurezza"] = {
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
["Tempesta di Stivali"] = {
400757,
404851,
404890,
404891,
404892,
404894,
},
["Raccolta Stivale Rotante"] = {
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
["Ricchezze Animate"] = {
400770,
400771,
400772,
},
["Giuramento Perpetuo"] = {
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
["Precisione Arteriosa"] = {
400783,
},
["Keep Funeral Active [DNT]"] = {
400784,
1281585,
},
["Entrata di Aberrus - Scena Conversazione RP 1"] = {
400785,
},
["[DNT] Spawn Spirits Event"] = {
400786,
400787,
},
["Corruzione d'Ossidiana"] = {
400790,
},
["[DNT] Conversation - Ancestor Spirits"] = {
400791,
},
["Spiriti in Visita"] = {
400792,
},
["Lancio IA: Apertura Portale Kalecgos"] = {
400794,
},
["Golem di Pietra Incompiuto"] = {
400797,
400798,
400799,
},
["Portale: Caverna di Zaralek"] = {
400802,
411122,
},
["Passo Inarrestabile"] = {
400804,
},
["Frizione del Tempo"] = {
400813,
},
["Funeral Pyre Fire VFX [DNT]"] = {
400817,
},
["Disgregazione Entropica"] = {
400818,
400819,
400824,
},
["[DNT] Summon Toxic Watersnakes"] = {
400821,
},
["Totem da Lancio"] = {
400823,
},
["Forma di Drago di Voraxian"] = {
400825,
},
["Lancio Nuclei"] = {
400826,
400827,
},
["Appiccamento"] = {
400829,
},
["KCtP: Lighting Pyre 2 [DNT]"] = {
400830,
},
["[DNT] Totem Activated"] = {
400831,
},
["Lancio Cosmetico"] = {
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
["Infuso di Piaga"] = {
400838,
404734,
},
["Arma di Fuocobrado"] = {
400842,
400843,
400844,
400845,
400846,
},
["Lava Torbida"] = {
400848,
400858,
400859,
400860,
428388,
},
["Raggio Invocafiamme"] = {
400850,
},
["Full [DNT]"] = {
400851,
},
["Espulsione di Potere"] = {
400852,
400853,
},
["Aiuto per Ebissian"] = {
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
["Scoppiabolla"] = {
400864,
400878,
400887,
400889,
},
["Missioni Secondarie"] = {
400865,
},
["Starnuto Potente"] = {
400866,
400939,
400944,
400952,
},
["[NYI] Rerroller"] = {
400867,
},
["Maestro dei Gadget"] = {
400868,
},
["[NYI] Resurrection Health Increase"] = {
400870,
},
["[DNT] Near Pringly"] = {
400871,
},
["Liberazione Serpi d'Acqua"] = {
400872,
400873,
},
["[NYI] Potion Cooldown Reduction"] = {
400874,
},
["Protezione Azzurra"] = {
400875,
},
["Morso Fratturante"] = {
400877,
},
["[NYI] Offensive Spell Slot"] = {
400880,
},
["[NYI] Utility Spell Slot"] = {
400881,
},
["Ombrolava Ribollente"] = {
400882,
400884,
400886,
},
["Aggressione Infuocata"] = {
400883,
400936,
},
["[DNT] Living Bomb"] = {
400888,
},
["Sollevamento Bolla"] = {
400895,
},
["Sollevazione Mareale"] = {
400896,
400906,
},
["Bolle Galleggianti"] = {
400898,
},
["Bolla Persistente"] = {
400900,
447024,
},
["[DNT] Whelp Race Clean Up"] = {
400904,
},
["Schiuma Soffocante"] = {
400908,
400946,
400947,
},
["Ti Prenderò!"] = {
400911,
400914,
},
["Orologio d'Argento"] = {
400913,
},
["Pozione dell'Invisibilità in Prestito"] = {
400915,
},
["[DNT] Return To Daycare"] = {
400917,
},
["Consapevolezza Fortuita"] = {
400919,
},
["Anello con Sigillo del Cacciatore di Tesori"] = {
400923,
},
["Gladiatore Sanguinario"] = {
400924,
},
["Mente Meccanica"] = {
400925,
},
["Potenziamento Arsenale"] = {
400927,
},
["Ombre Rinfrescanti"] = {
400930,
404137,
},
["Aspirazione Radiazione"] = {
400937,
},
["Death Message [DNT]"] = {
400949,
},
["Ancora del Caos degli Zaqali"] = {
400955,
},
["Ancora Impalante"] = {
400956,
406558,
},
["Impatto Furioso"] = {
400959,
},
["Bruciatura Instabile"] = {
400960,
400964,
},
["Piastre Oscure Resistenti"] = {
400962,
},
["[DNT] Titan Radiation"] = {
400967,
},
["Assalti Solforici"] = {
400971,
},
["Attack [DNT]"] = {
400973,
400983,
406769,
409172,
409189,
},
["Agonia Fusa"] = {
400974,
},
["Bestia Lunare Lucente"] = {
400976,
},
["Knockdown [DNT]"] = {
400981,
},
["Distruzione Bastone"] = {
400984,
},
["Energia Aspirata"] = {
400985,
},
["Rivestimento d'Inferacciaio"] = {
400986,
411919,
411920,
411922,
},
["Evocazione: Proiezione Elementale"] = {
400987,
},
["Traccia Eruttante"] = {
400991,
400992,
400993,
},
["Abbandono Corsa"] = {
400997,
},
["Spear [DNT]"] = {
400998,
},
["[DNT] Whelp Race Complete"] = {
401000,
},
["Segreto Distorto"] = {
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
["Ondata 3"] = {
401016,
},
["Assalto della Calamità"] = {
401022,
401998,
406222,
410848,
412277,
},
["Changing Anims [DNT]"] = {
401023,
},
["Vincoli di Cura"] = {
401026,
401027,
},
["Giustizia di Baine"] = {
401029,
413972,
},
["Help [DNT]"] = {
401031,
},
["Tiri a Raffica"] = {
401033,
1277571,
},
["Set: Armatura del Diavolo di Sabbia"] = {
401039,
},
["Set: Tenuta Feroce Ciclonica"] = {
401041,
},
["Set: Vessillo del Nubifragio"] = {
401042,
},
["Recupero Miracoloso"] = {
401043,
440674,
459151,
},
["Set: Armatura della Tempesta di Fuoco"] = {
401044,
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
["Energia Minore"] = {
401058,
},
["Energia Maggiore"] = {
401059,
},
["Occhio dell'Esploratore"] = {
401060,
},
["Ping Guardian [DNT]"] = {
401070,
},
["Spazzata Netta"] = {
401071,
401072,
},
["Ebyssian Mana [DNT]"] = {
401073,
},
["Allarm-Bot di Prossimità 3000"] = {
401075,
},
["Cancel Guardian [DNT]"] = {
401076,
1214071,
},
["Guardiano dell'Acqua"] = {
401081,
401082,
401083,
},
["Evocazione: Laser Sentinella"] = {
401086,
405427,
},
["Guardia Arcana Riflettente"] = {
401090,
401091,
},
["Dissolutore di Pietra"] = {
401093,
401094,
401196,
},
["Vortice d'Ombrofuoco"] = {
401096,
401098,
},
["Sussurri Sinistri"] = {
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
["Sovraccarico della Tempesta"] = {
401100,
443772,
443796,
443834,
463351,
1249380,
1289078,
1316422,
1316423,
},
["Sputo d'Ombrolava"] = {
401105,
401106,
401107,
401109,
},
["Scatto della Fenice"] = {
401108,
405876,
407681,
},
["[DNT] Kat Test Spell"] = {
401111,
444444,
},
["Morso Agonizzante"] = {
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
["Evocazione: Viscidone"] = {
401118,
1275699,
},
["[DNT] Snail Mount Speed 1"] = {
401120,
1279235,
},
["[DNT] Summon Enemies Objective 2"] = {
401121,
},
["Tempesta di Lame Selvaggia"] = {
401123,
401336,
401337,
},
["Esecuzione Zelante"] = {
401124,
404271,
404277,
404301,
408659,
},
["Bestie Corrotte"] = {
401125,
409161,
},
["Tradimento Selvaggio"] = {
401126,
},
["Urlo Disperato"] = {
401127,
404520,
404565,
},
["Presa Selvaggia"] = {
401128,
},
["Totem dell'Elementale dell'Ombra"] = {
401129,
402814,
409149,
},
["Spirito, Acqua e Decadimento"] = {
401132,
404788,
404801,
404808,
404809,
404814,
404827,
409121,
},
["Sfasamento Selvaggio"] = {
401133,
405171,
},
["Danza del Caos"] = {
401134,
405284,
405285,
},
["Soffio Selvaggio"] = {
401135,
404402,
404428,
404429,
404430,
},
["Giaccio Antico"] = {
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
["Portale Attivo"] = {
401144,
},
["Contemplazione Paesaggio e Inizio Conversazione"] = {
401146,
},
["Terra Asfissiante"] = {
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
["Bronze Drakonid LT Off Hand"] = {
401157,
},
["Evocazione: Matrice Titanica"] = {
401158,
},
["[DNT] Snail Yeah"] = {
401159,
},
["Comandante delle Scaglie Sarkareth"] = {
401164,
},
["Carica Massima"] = {
401169,
},
["Facce Familiari"] = {
401172,
405279,
407504,
419340,
419364,
},
["[DNT] Elemental Snakes Check"] = {
401174,
},
["Marchiato dal Vuoto"] = {
401179,
401180,
},
["Cuore Fuso di Rashok"] = {
401183,
402314,
426908,
},
["Radiosità Fusa"] = {
401186,
409898,
},
["Inondazione Fusa"] = {
401187,
},
["Cancel Quaking on Self"] = {
401188,
},
["Evento Fyrakk - Pianure di Ohn'ahra"] = {
401189,
401225,
},
["Guardiano del Vuoto"] = {
401190,
},
["Vortice di Ventofuria"] = {
401191,
401194,
},
["[DNT] Whelp Daycare - Whelp Racing - Launch Boost - Black"] = {
401195,
},
["Distributore di Bombe di Dragonfuoco"] = {
401201,
401208,
408667,
408671,
408675,
408682,
408694,
},
["Despawn Summoned Vehicle and Cancel Auras [DNT]"] = {
401210,
},
["Vuoto tra le Stelle"] = {
401215,
405833,
410667,
},
["Incenso Rinvigorente"] = {
401216,
},
["Scarto Aberrante"] = {
401220,
},
["Schioppo Troppo Complicato"] = {
401222,
},
["Elettricamente Carico"] = {
401223,
},
["[DNT] Objective 1"] = {
401224,
},
["Fiamme Aberranti"] = {
401228,
},
["Collera di Fyrakk"] = {
401229,
401234,
403034,
405227,
405231,
},
["Agilità Aberrante"] = {
401230,
},
["[DNT] Cameo Event Credit"] = {
401231,
},
["Distributrice Automatica"] = {
401235,
},
["Protezione Inquieta"] = {
401238,
},
["Protezione dell'Ira Senzavolto"] = {
401239,
},
["Melma Dorata"] = {
401240,
},
["Sferzata Fusa"] = {
401241,
},
["Corruzione Pulsante"] = {
401245,
401250,
},
["Oro Melmoso"] = {
401246,
},
["Non Sicuro"] = {
401247,
},
["Colpo Titanico"] = {
401248,
410240,
417339,
},
["Conversation: Ch05 Q02 Start [DNT]"] = {
401252,
},
["Stendardo Tonante degli Aspetti"] = {
401253,
401262,
},
["Collera Inquieta"] = {
401257,
},
["Mazza Pesante"] = {
401258,
408873,
},
["Blocco Roccioso"] = {
401260,
},
["Volontà della Terra"] = {
401261,
},
["Formula Sperimentale"] = {
401265,
},
["Emersione del Fulmine"] = {
401266,
},
["Evocazione Corrotta"] = {
401268,
409160,
},
["Ebyssian Transform: Visage to Dragon [DNT]"] = {
401269,
401276,
},
["Stufato di Vermi e Tuberi"] = {
401270,
},
["Rapidità dei Mantogelido"] = {
401271,
},
["Forza della Stirpe"] = {
401272,
},
["Quest Accepted [DNT]"] = {
401273,
404037,
444314,
},
["Mistura Strana"] = {
401277,
1294242,
},
["Erosione della Vita"] = {
401282,
},
["[DNT] Barrier Visual"] = {
401283,
},
["[DNT] Start Conditioned Event - Wave 4"] = {
401284,
},
["Ondata 4"] = {
401285,
},
["Rilascio!"] = {
401286,
401378,
},
["Fiamma Potenziata"] = {
401287,
401288,
401290,
418216,
},
["Essenza Senza Tempo"] = {
401291,
401298,
401302,
},
["Ebyssian Transform: Dragon -> Visage [DNT]"] = {
401294,
401295,
},
["Incudine da Tasca d'Elementio"] = {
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
["Combo Magistrale!"] = {
401307,
},
["Controcura"] = {
401310,
401311,
},
["Carneficina d'Inferacciaio"] = {
401316,
401318,
401319,
401328,
401331,
401335,
},
["Sequestro Balista"] = {
401320,
},
["Pistola dell'Assalto Infuocato"] = {
401321,
},
["Cosmetico - Pesce Colpisce Acqua"] = {
401323,
},
["Bengala Echeggiante"] = {
401324,
},
["Schiusa delle Viperine"] = {
401341,
},
["Fauci Inceneritrici"] = {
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
["Sputo Maledetto"] = {
401355,
1258159,
},
["Detonazione Comburente"] = {
401362,
},
["Recupero delle Ere"] = {
401365,
411821,
416141,
416241,
416252,
},
["Zaino dei Draghi Sperimentale"] = {
401367,
401375,
},
["Unione alla Squadra delle Scaglie di Drago"] = {
401369,
401371,
401372,
},
["Artigli delle Profondità"] = {
401370,
},
["Noccioline Tostate"] = {
401376,
},
["Fuoco con Balista"] = {
401379,
1227901,
},
["Focus Fiammeggiante"] = {
401381,
410789,
410791,
},
["Ululato Opprimente"] = {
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
["Ricettacolo delle Ombre Roventi"] = {
401395,
},
["Earth [DNT]"] = {
401396,
401424,
401434,
401437,
},
["Bagliore Robotico"] = {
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
["Condotto dell'Anziano"] = {
401419,
411709,
},
["Urto di Sabbia"] = {
401420,
401421,
405813,
405817,
412907,
},
["Pozza di Sabbia Avvizzita"] = {
401425,
401794,
412944,
418420,
},
["Occultamento Personaggio"] = {
401426,
},
["Ombrofuoco Vorace"] = {
401428,
},
["[DNT]Conduit Energy WS Check"] = {
401439,
},
["Kill Credit: Djaradin Supplies [DNT]"] = {
401442,
},
["Salute Pilone - Minore"] = {
401446,
},
["Aura Temporizzata Sentinella d'Ossidiana"] = {
401453,
},
["Torretta della Sentinella d'Ossidiana"] = {
401454,
},
["Detonazione d'Ossidiana"] = {
401455,
425264,
425489,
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
["Combattimento contro il Fuoco"] = {
401461,
406809,
},
["Volo Urlante"] = {
401468,
401469,
},
["Fiala delle Fiamme"] = {
401470,
401471,
},
["Passo Energizzato"] = {
401477,
},
["Salute Pilone - Maggiore"] = {
401478,
},
["Fire Fighting Cancel [DNT]"] = {
401479,
},
["Rete Catturalumache"] = {
401485,
401486,
},
["[DNT] Cannot use Sacrifice"] = {
401494,
},
["Ratto"] = {
401497,
},
["Difensore Perseverante"] = {
401498,
},
["Bomba Bruciante"] = {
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
["Perlustrato"] = {
401505,
},
["Fessure d'Ombrofuoco"] = {
401510,
404431,
408743,
409223,
},
["Globo Cromatico Luccicante"] = {
401513,
405620,
},
["Kill Credit: Primalist Portal [DNT]"] = {
401514,
},
["Risonanza Cromatica"] = {
401515,
},
["Risonanza di Rubino"] = {
401516,
},
["Risonanza di Bronzo"] = {
401518,
},
["Risonanza Azzurra"] = {
401519,
},
["Risonanza di Smeraldo"] = {
401521,
},
["Kill Credit if LQ07 Q05 Artifacts have been checked [DNT]"] = {
401529,
},
["Fire Shield [DNT]"] = {
401530,
},
["Sostituzione In Piedi con Sonno"] = {
401535,
},
["Razzo Assolutamente Sicuro"] = {
401537,
401538,
401564,
407854,
408778,
},
["Sepolto nella Neve"] = {
401540,
},
["[DNT] Abandon Quest - Let the Healing Begin"] = {
401542,
},
["Ripristino Bijou degli Hakkari"] = {
401544,
},
["Reliquie di un Impero Caduto"] = {
401546,
},
["[DNT] Return to Book"] = {
401548,
},
["Kit di Sopravvivenza"] = {
401557,
},
["Contatore Uccisioni Creature"] = {
401569,
},
["Contatore Uccisioni Controllore"] = {
401571,
},
["Aroma di Fanguzzola"] = {
401577,
},
["Spirito Vigile"] = {
401584,
},
["Vitalità Draconica"] = {
401614,
403267,
404576,
404577,
404637,
404638,
},
["Sostituiscimi"] = {
401626,
},
["Volume della Ricerca"] = {
401637,
401782,
401783,
401784,
401786,
},
["Chiavi del Girocottero"] = {
401654,
},
["Trappole Temporali"] = {
401665,
401666,
405920,
405923,
406180,
406479,
406481,
407666,
},
["Stasi Temporale"] = {
401667,
402618,
417544,
},
["Battito d'Ali Ascendente"] = {
401671,
},
["Braciere della Follia"] = {
401672,
401692,
},
["Pietra Scolpita dal Vento"] = {
401678,
403071,
},
["Disintegrato"] = {
401718,
401801,
},
["Soggezione alla Follia"] = {
401721,
},
["Glifo - Lama Prescelta"] = {
401756,
408277,
},
["Lama Prescelta"] = {
401758,
},
["Armamento Scagliato"] = {
401772,
},
["Glifo - Armamento Scagliato"] = {
401773,
408273,
},
["Sparizione Creatore Demoniaco"] = {
401781,
},
["Galleggiamento Verso l'Alto"] = {
401795,
1293119,
},
["Ombra Corrompente"] = {
401809,
401854,
406441,
406729,
407112,
},
["Impeto Splendente"] = {
401810,
401811,
401819,
401822,
403047,
},
["Scudo Vulcanico"] = {
401858,
401866,
401867,
402066,
},
["Roccia Infranta"] = {
401873,
401883,
},
["Corazza d'Acciaio Staccabile"] = {
401887,
},
["Artigli del Terrore"] = {
401898,
404743,
404744,
406597,
406601,
},
["Come Regolo"] = {
401909,
},
["Famiglio"] = {
401935,
},
["Famiglio Smarrito"] = {
401938,
},
["Melma Elastica"] = {
401979,
401983,
401985,
402295,
407165,
},
["Lozione Disgustosa"] = {
401989,
},
["Rovente"] = {
402052,
402053,
},
["Potenziamento Incantesimo"] = {
402060,
},
["Ricerca Vendicativa"] = {
402061,
},
["Ordine: Protezione"] = {
402086,
402088,
402089,
402095,
},
["Area Scoperta"] = {
402110,
},
["Fessura Echeggiante"] = {
402115,
402116,
402117,
402127,
403272,
403288,
411369,
},
["Copricapo a Piastre dei Gurubashi"] = {
402118,
},
["Terra Collassata"] = {
402120,
},
["Ascia Intagliatrice dei Gurubashi"] = {
402123,
},
["Pungolatore dei Gurubashi"] = {
402125,
},
["Tritacarne dei Gurubashi"] = {
402126,
},
["Mazza Maledetta dei Gurubashi"] = {
402128,
},
["Scettro del Maleficio"] = {
402129,
},
["Frantumatore dei Gurubashi"] = {
402130,
},
["Forcone del Mojo della Follia"] = {
402131,
},
["Razziaveleni"] = {
402133,
},
["Araldo del Sangue"] = {
402134,
},
["Razziatrice del Signore del Sangue"] = {
402135,
},
["Vendetta Ardente"] = {
402136,
},
["Lame Ostili degli Hakkari, Rinate"] = {
402137,
},
["Fendicarne dei Gurubashi"] = {
402138,
},
["Bacchetta della Schiavitù Mentale"] = {
402139,
},
["Bastone Vudù dei Gurubashi"] = {
402140,
},
["Giudizio dei Gurubashi"] = {
402141,
},
["Bastone Cerimoniale dei Gurubashi"] = {
402142,
},
["Calzari dell'Animista"] = {
402143,
},
["Gambali Foderati dell'Animista"] = {
402144,
},
["Guanti del Tormentatore"] = {
402146,
},
["Guanti Lunghi della Furia della Giungla"] = {
402147,
},
["Gambiere della Furia della Giungla"] = {
402148,
},
["Tirapugni dei Gurubashi"] = {
402150,
},
["Abbraccio del Signore del Sangue"] = {
402151,
},
["Mantello di Pelle di Tigre Gurubashi"] = {
402152,
},
["Esperimento Oleoso"] = {
402153,
},
["Copricapo dei Gurubashi"] = {
402155,
},
["Scaldagambe Rituali"] = {
402156,
},
["Torrente d'Ossidiana"] = {
402170,
402188,
402225,
},
["Raggio dell'Angoscia"] = {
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
["Pepita d'Oro"] = {
402202,
402218,
},
["Poltiglia Crescente"] = {
402209,
402212,
402214,
},
["Risonanza d'Ossidiana"] = {
402221,
},
["Urna della Conoscenza"] = {
402238,
402240,
402244,
},
["Sfregio Fuso"] = {
402420,
402421,
407517,
},
["Frammento d'Inferacciaio"] = {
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
["Difesa!"] = {
402482,
},
["Nuova Ondata"] = {
402504,
402530,
},
["Dichiarazione di Vittoria"] = {
402509,
},
["[DNT] The Remains of Tyr - Ping Aggro"] = {
402535,
},
["Consegna Posta \"Celere\""] = {
402557,
},
["[DNT] - Exit Scenario on Delay"] = {
402559,
},
["An'shuul, il Viandante Cosmico"] = {
402574,
402583,
},
["Tiara Energizzata"] = {
402584,
402595,
},
["Offerta: Bijou Blu degli Hakkari"] = {
402586,
},
["[DNT] Cancel Snail Mail"] = {
402587,
},
["Offerta: Bijou Giallo degli Hakkari"] = {
402588,
},
["Offerta: Bijou Verde degli Hakkari"] = {
402590,
},
["Offerta: Bijou Rosso degli Hakkari"] = {
402591,
},
["(DNT) Play Scene"] = {
402593,
},
["Fascione delle Teste Avvizzite"] = {
402615,
},
["Fiala di Essenza di Spore"] = {
402636,
},
["Set: Aruspice degli Zandalari"] = {
402640,
},
["Essenza di Spore"] = {
402642,
},
["Set: Predatore degli Zandalari"] = {
402650,
},
["Set: Illusionista degli Zandalari"] = {
402651,
},
["Set: Libero Pensatore degli Zandalari"] = {
402652,
},
["Set: Confessore degli Zandalari"] = {
402653,
},
["Set: Scriteriati degli Zandalari"] = {
402654,
},
["Set: Profeta degli Zandalari"] = {
402655,
},
["Set: Demoniaco degli Zandalari"] = {
402656,
},
["Set: Vendicatore degli Zandalari"] = {
402657,
},
["Set: Stoffa Tinta di Sangue"] = {
402658,
},
["Set: Cuoio Imbevuto di Sangue"] = {
402659,
},
["Set: Maglia Macchiata di Sangue"] = {
402660,
},
["Set: Piastre Inzuppate di Sangue"] = {
402661,
},
["Pesce Palla di Lava Infuocato"] = {
402666,
},
["Pirosi Vulcanica"] = {
402685,
},
["Fiamme Ribollenti dell'Odio"] = {
402727,
402734,
},
["Assalti Incendiari"] = {
402748,
},
["Rappresaglia Brutale"] = {
402766,
402767,
},
["Frantumazione dell'Eone"] = {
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
["Trama Paralizzante"] = {
402769,
},
["Colpi Frenetici"] = {
402775,
402776,
1222827,
1222828,
1311850,
},
["Assalti Esplosivi"] = {
402787,
402797,
},
["[DND] Increment Quests Completed Tracker"] = {
402788,
},
["Aculeo Frantumante"] = {
402800,
402805,
402807,
},
["Energia Corrosiva"] = {
402812,
402815,
},
["Pietra delle Maree Ignea"] = {
402813,
},
["Detonazione Vulcanica"] = {
402831,
465097,
465225,
465229,
465234,
},
["Sblocco Incarichi dell'Inviato della Spedizione delle Scaglie di Drago"] = {
402873,
},
["Sblocco Incarichi dell'Inviato dei Tuskarr di Iskaara"] = {
402874,
},
["Sblocco Incarichi dell'Inviato dei Centauri Maruuk"] = {
402875,
},
["Sblocco Incarichi dell'Inviato dell'Accordo di Valdrakken"] = {
402876,
},
["Runa 02 Attivata"] = {
402878,
},
["Runa 01 Attivata"] = {
402879,
},
["Runa 04 Attivata"] = {
402880,
},
["Runa 03 Attivata"] = {
402882,
},
["Ricerca del Vuoto"] = {
402883,
},
["Sollevazione Torrida"] = {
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
["Sentinella di Pietra"] = {
402889,
},
["Effetto Sparizione Oggetto di Gioco"] = {
402892,
469129,
470621,
},
["Riflusso Mareale Igneo"] = {
402894,
},
["Teletrasporto: Fuori dalla Cripta"] = {
402895,
},
["Bassa Marea Ignea"] = {
402896,
},
["Furia Ignea"] = {
402897,
},
["Flusso Mareale Igneo"] = {
402898,
},
["Alta Marea Ignea"] = {
402903,
},
["Causa Virtuosa"] = {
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
["Pietra Infusa di Tempesta"] = {
402928,
403087,
},
["Pietra del Tuono Echeggiante"] = {
402929,
403094,
},
["Pietra Leccata dalla Fiamma"] = {
402930,
403225,
},
["Pietra del Magma Furente"] = {
402931,
403232,
403253,
404741,
},
["Pietra del Fumo Rovente"] = {
402932,
403257,
},
["[DNT] 10.1 UG - Ch01 - D1 - Sabellian Found (JSS)"] = {
402933,
},
["Pietra del Vile Entropico"] = {
402934,
},
["Pietra della Terra Indomabile"] = {
402935,
403336,
},
["Pietra dell'Ossidiana Lucente"] = {
402936,
404941,
},
["Pietra del Ferro Lucente"] = {
402938,
403376,
405001,
},
["Pietra dell'Acqua Diluviante"] = {
402939,
403381,
},
["Pietra del Ghiaccio Congelante"] = {
402940,
403391,
},
["Pietra del Gelo Freddo"] = {
402941,
403392,
403393,
405273,
},
["Pietra del Flusso Emanante"] = {
402942,
403408,
405118,
},
["Pietra del Mana Scintillante"] = {
402943,
403503,
},
["Pietra del Mojo Turbinante"] = {
402944,
403519,
403523,
},
["Pietra dell'Arcano Ronzante"] = {
402947,
405206,
405209,
},
["Pietra della Musica Armonica"] = {
402948,
405236,
},
["Pietra dello Spirito Selvatico"] = {
402949,
405235,
},
["Pietra della Morte Necromantica"] = {
402951,
405255,
405256,
},
["Pietra della Piaga Pestilenziale"] = {
402952,
405220,
405221,
405271,
},
["Pietra della Tenuità Oscura"] = {
402955,
405257,
},
["Pietra del Sangue Desideroso"] = {
402957,
404911,
405272,
},
["Pietra del Crepuscolo Profetico"] = {
402959,
},
["Q06b - Quest Push"] = {
402960,
},
["[DNT] Play Onyxia RTC"] = {
402962,
},
["Catalizzatore della Tempesta"] = {
402963,
402965,
402967,
402970,
1291622,
1291677,
},
["Piastre Consacrate"] = {
402964,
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
["[DNT] End Quest"] = {
402990,
402991,
},
["[DNT] Dismount Windrider"] = {
403001,
},
["Stufato degli Zaqali"] = {
403006,
403007,
},
["Campione Benedetto"] = {
403010,
},
["Focus Cristallino"] = {
403011,
406518,
},
["Ricerca Dimenticata"] = {
403013,
403014,
403015,
},
["Uova Diabolicamente Piccanti"] = {
403018,
},
["Evocazione: Peldimiele"] = {
403019,
403022,
403058,
407457,
},
["Test Rock Wall Phase"] = {
403023,
},
["Crociata Infuocata"] = {
403026,
405289,
},
["Scudo Eruttante"] = {
403027,
403028,
},
["Corda del Bucaniere"] = {
403031,
403035,
403037,
468799,
},
["Tregua del Crociato"] = {
403042,
403044,
},
["Lancia Infusa"] = {
403048,
403051,
403056,
},
["Brynnsahce in Aiuto!"] = {
403050,
403053,
403060,
403062,
407263,
},
["[DNT] Listening to Conversation"] = {
403052,
},
["Resa alla Corruzione"] = {
403057,
405484,
406562,
407048,
409453,
},
["Package Dropped - Kill Credit"] = {
403065,
},
["Forma di Drago di Ebissian"] = {
403068,
},
["Meccarana Dorata"] = {
403072,
},
["Martello da Infusione"] = {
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
["Blocco Aereo"] = {
403092,
403216,
403596,
},
["Recupero Aereo"] = {
403093,
},
["Despawn Clones [DNT]"] = {
403104,
423101,
},
["Residuo dell'Eone"] = {
403106,
403255,
403486,
},
["Distruzione Fusa"] = {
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
["Evocazione: Argali Aurea Elusiva"] = {
403121,
},
["Evocazione: Ambramanto Frenetico Elusivo"] = {
403122,
},
["Evocazione: Argali Elusiva"] = {
403123,
},
["[DNT] Test Sound Infinite Dragon Bolt"] = {
403124,
405018,
405019,
},
["Evocazione: Argali Anziana Elusiva"] = {
403125,
},
["(DNT) Kill Credit - Djaradin Forces Defeated"] = {
403126,
},
["Stendardo del Clan"] = {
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
["Amuleto Ingioiellato del Combattente d'Ossidiana"] = {
403131,
},
["Anello con Sigillo Ingioiellato del Combattente d'Ossidiana"] = {
403132,
},
["Maschera Resiliente del Combattente d'Ossidiana"] = {
403133,
},
["Corazza Resiliente del Combattente d'Ossidiana"] = {
403134,
},
["Calzoni Resilienti del Combattente d'Ossidiana"] = {
403135,
},
["Spalletti Resilienti del Combattente d'Ossidiana"] = {
403136,
},
["Guanti Resilienti del Combattente d'Ossidiana"] = {
403137,
},
["Stivali Resilienti del Combattente d'Ossidiana"] = {
403138,
},
["Bracciali Leggeri Resilienti del Combattente d'Ossidiana"] = {
403139,
},
["Cintura Resiliente del Combattente d'Ossidiana"] = {
403140,
},
["Copricapo Adamantino del Combattente d'Ossidiana"] = {
403141,
},
["Cotta di Maglia Adamantina del Combattente d'Ossidiana"] = {
403142,
},
["Gambiere Adamantine del Combattente d'Ossidiana"] = {
403143,
},
["Spalline Adamantine del Combattente d'Ossidiana"] = {
403144,
},
["Guanti Lunghi Adamantini del Combattente d'Ossidiana"] = {
403145,
},
["Stivaletti Adamantini del Combattente d'Ossidiana"] = {
403146,
},
["Polsiere Adamantine del Combattente d'Ossidiana"] = {
403147,
},
["Cinturone Adamantino del Combattente d'Ossidiana"] = {
403148,
},
["Mantello di Stoffabrada del Combattente d'Ossidiana"] = {
403149,
},
["Tunica di Stoffabrada del Combattente d'Ossidiana"] = {
403150,
},
["Stivaletti di Stoffabrada del Combattente d'Ossidiana"] = {
403151,
},
["Guanti di Stoffabrada del Combattente d'Ossidiana"] = {
403152,
},
["Cappuccio di Stoffabrada del Combattente d'Ossidiana"] = {
403153,
},
["Gambiere di Stoffabrada del Combattente d'Ossidiana"] = {
403154,
},
["Spalletti di Stoffabrada del Combattente d'Ossidiana"] = {
403155,
},
["Fascia di Stoffabrada del Combattente d'Ossidiana"] = {
403156,
},
["Fasce di Stoffabrada del Combattente d'Ossidiana"] = {
403157,
},
["Bracciali Foderati di Draconium del Combattente d'Ossidiana"] = {
403158,
},
["Pettorale Corazzato di Draconium del Combattente d'Ossidiana"] = {
403159,
},
["Guanti Lunghi di Draconium del Combattente d'Ossidiana"] = {
403160,
},
["Gambiere Rinforzate di Draconium del Combattente d'Ossidiana"] = {
403161,
},
["Elmo di Draconium del Combattente d'Ossidiana"] = {
403162,
},
["Paraspalle di Draconium del Combattente d'Ossidiana"] = {
403163,
},
["Calzari di Draconium del Combattente d'Ossidiana"] = {
403164,
},
["Cintura Foderata di Draconium del Combattente d'Ossidiana"] = {
403165,
},
["Medaglione del Combattente d'Ossidiana"] = {
403166,
},
["Fregio dell'Alacrità del Combattente d'Ossidiana"] = {
403167,
},
["Emblema del Combattente d'Ossidiana"] = {
403168,
},
["Onda del Giudizio"] = {
403169,
},
["Contusione Profonda"] = {
403179,
},
["Water Phase Failure [DNT]"] = {
403180,
},
["Secchio di Lumaca"] = {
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
["Droni d'Espulsione"] = {
403201,
},
["Taglio di Fiamma"] = {
403203,
},
["Transform - Invisible [DNT] TO DEPRECATE"] = {
403204,
},
["Lava Opprimente"] = {
403206,
403229,
},
["Sintonie Draconiche"] = {
403208,
},
["Erosione Nucleo"] = {
403210,
},
["[DNT] Currency - DISABLED"] = {
403211,
},
["Valuta Bonus"] = {
403220,
},
["[DNT] Remove Guest of Honor & Booterang & Fade Back"] = {
403226,
},
["[DNT] Transition to Feast Self"] = {
403227,
},
["Canalizzazione Energia Sconosciuta"] = {
403234,
403236,
403237,
403238,
},
["Lava Potenziata"] = {
403235,
},
["Abandon [DNT]"] = {
403242,
1232271,
1257083,
1284467,
1301773,
},
["Cassetta degli Attrezzi Instabile a Guida Autonoma"] = {
403243,
},
["Applicazione Antiveleno"] = {
403254,
},
["Detonazione del Residuo"] = {
403259,
417480,
},
["Cristallo Piatto"] = {
403260,
403261,
403262,
403263,
},
["Sintonia Nera"] = {
403264,
403295,
},
["Sintonia di Bronzo"] = {
403265,
403296,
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
["Impeto Indomabile"] = {
403275,
},
["[DNT] Remove Aura Stack"] = {
403276,
},
["[DNT] 10.1 - Ch 01 - C1 - A - Start Boss RP"] = {
403278,
},
["Transizione Scenario - 1 - Teletrasporto"] = {
403280,
},
["[DNT] Summon Stone"] = {
403281,
},
["Trasporto Macigno"] = {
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
["Ripristino Emblema d'Ombrofuoco del Draghetto"] = {
403297,
},
["Riscatto Biglietti"] = {
403298,
},
["Magma Entropico"] = {
403311,
},
["Ripristino Emblema d'Ombrofuoco del Draco"] = {
403313,
},
["Ripristino Emblema d'Ombrofuoco del Dragone"] = {
403315,
},
["[DNT] 10.1 UG - Ch01 - C3 - A - Earth Key"] = {
403317,
},
["Ripristino Emblema d'Ombrofuoco dell'Aspetto"] = {
403318,
},
["[DNT] 10.1 UG - Ch01 - C3 - A - Fire Key"] = {
403320,
},
["Fumo Caotico"] = {
403321,
},
["Ali dello Sterminio"] = {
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
["Entrata di Aberrus - Scena Conversazione RP 2"] = {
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
["Artigli del Vuoto"] = {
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
["Richiamo del Caos di Neltharion"] = {
403366,
},
["Richiamo della Supremazia di Neltharion"] = {
403368,
},
["Dragon transform swirly, blue [DNT]"] = {
403370,
},
["[DNT] Update Phases and Despawn Clones"] = {
403375,
},
["Richiamo della Supremazia"] = {
403380,
408485,
},
["Richiamo della Sofferenza di Neltharion"] = {
403385,
},
["Richiamo della Sofferenza"] = {
403386,
408469,
},
["Bende, Bende, Bende"] = {
403390,
},
["[DNT] Get Flower"] = {
403394,
},
["Colpo di Ariok"] = {
403395,
},
["Acido!"] = {
403401,
403411,
411804,
},
["Basico!"] = {
403402,
403410,
411805,
},
["Teletrasporto Disperso"] = {
403406,
},
["Entrata di Aberrus - Scena Conversazione RP 3"] = {
403409,
},
["Potere Super Eccezionale"] = {
403414,
},
["[DNT] All Terrain Snail Area Trigger"] = {
403420,
},
["Condotto Vivente"] = {
403432,
405447,
},
["Pirate Time [DNT]"] = {
403438,
},
["[DNT]Elimination Protocol"] = {
403440,
},
["Barriera Concentrata"] = {
403441,
},
["[DNT] Ping Snail"] = {
403444,
},
["[DNT] Quest Push - D1"] = {
403447,
},
["Poltiglia Sperimentale"] = {
403449,
403682,
},
["Pettegolezzo"] = {
403451,
},
["Eruzione Catastrofica"] = {
403453,
408358,
408359,
411841,
},
["[DNT] Heritage Ceremony"] = {
403454,
403648,
},
["Cristalli di Fuga"] = {
403455,
403457,
403458,
404194,
411793,
412522,
},
["Benedizione Forgialuce"] = {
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
["Polverizzazione Primordiale"] = {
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
["Consapevolezza di Nasz'uro"] = {
403477,
403500,
403508,
405061,
405065,
411298,
},
["Annusata Magistrale di Peldimiele"] = {
403482,
403485,
},
["Elementio Instabile"] = {
403483,
},
["Formazione Astrale"] = {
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
["Volontà Incrollabile di Hraxian"] = {
403491,
},
["Aura: Use Grinding Wheel [DNT]"] = {
403494,
},
["Giudizio della Giustizia"] = {
403495,
408383,
},
["Ascensione Cosmica"] = {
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
["Fervore dello Zelota"] = {
403509,
403512,
},
["Eternità Ricercante"] = {
403513,
403618,
403625,
403626,
404205,
405591,
406538,
},
["Invisibilità della Fune"] = {
403514,
},
["Eruzione Astrale"] = {
403515,
},
["Abbraccio del Nulla"] = {
403517,
403520,
403522,
403524,
403525,
403526,
405340,
},
["Contusione Rovente"] = {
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
["Scheda Perforata Prismatica"] = {
403541,
},
["Siphon [DNT]"] = {
403544,
406458,
},
["Fiamma Anziana"] = {
403545,
408821,
},
["Drachira, Requie di Tarecgosa"] = {
403552,
},
["Riposo azzurro"] = {
403553,
},
["Inizio Rituale"] = {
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
427572,
},
["Maintain Summon: Emberthal [DNT]"] = {
403557,
407448,
},
["Aura: Emberthal in Trigger [DNT]"] = {
403558,
},
["Elementali del Bengala"] = {
403565,
},
["Rilascio Pirico"] = {
403566,
},
["Trappole di Stasi"] = {
403567,
403568,
403569,
},
["Mura del Fuoco Infernale"] = {
403571,
403574,
403989,
},
["Blocco Totale"] = {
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
["Costume"] = {
403597,
},
["Completo da Nobile"] = {
403599,
},
["Costume da Avventuriero"] = {
403609,
},
["Acquisizione Glifi"] = {
403610,
},
["Preparazione Calderone di Fiale Draconiche"] = {
403613,
406000,
406001,
},
["Costume da Meccanista"] = {
403614,
},
["Evocazione: Azshara Meccanica"] = {
403615,
403635,
},
["Finestra di Costruzione: Calderone di Fiale Draconiche"] = {
403616,
},
["Magia dell'Ombra del Sorbianime"] = {
403620,
403624,
},
["Costume da Avanguardia"] = {
403621,
},
["Costume da Survivalista"] = {
403622,
},
["Costume da Mietitore"] = {
403627,
},
["Soffio degli Eoni"] = {
403631,
403755,
403758,
409632,
409990,
442204,
},
["Costume da Portapiaga"] = {
403633,
},
["Magia dello Spirito del Sorbianime"] = {
403637,
},
["Ferocia Magica del Sorbianime"] = {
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
["Lingua: Mantogelido"] = {
403660,
404600,
},
["Conoscenza: Mantogelido"] = {
403661,
},
["[DNT] Cancel Heritage Ceremony"] = {
403663,
},
["Urto Soverchiante"] = {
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
["Mescolatore di Materia"] = {
403676,
403691,
404076,
},
["Ombra a Cascata"] = {
403684,
403690,
403723,
403737,
},
["Fluidità della Luce"] = {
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
["Raffica Sfrecciante"] = {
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
["La Regina Scarlatta"] = {
403711,
403712,
},
["[DNT] My Conversation 1 was public!"] = {
403715,
},
["[DNT] CANCEL:  My Conversation 1 was public!"] = {
403716,
},
["Supporto di Sabellian"] = {
403717,
403719,
403720,
},
["[DNT] Start Public or Private Conversation 2"] = {
403721,
},
["Protezione dello Stormo d'Ebano"] = {
403726,
},
["Strappo a Sinistra"] = {
403731,
405228,
},
["La Dama dei Sogni"] = {
403732,
403733,
},
["Forza di Irathion"] = {
403735,
403736,
403738,
},
["Ruggito d'Accensione"] = {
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
["Lama della Giustizia Migliorata"] = {
403745,
},
["Meteora Ardente"] = {
403748,
404732,
407253,
},
["Distruzione Pilone di Terra"] = {
403750,
403764,
},
["Distruzione Giocattolo"] = {
403751,
},
["Trasporto Cuore della Terra"] = {
403754,
},
["Distruzione Missile Giocattolo"] = {
403757,
},
["Distruzione Pilone di Fuoco"] = {
403759,
403763,
},
["KCtP: Brave 2 Saved [DNT]"] = {
403761,
},
["Trasporto Cuore del Fuoco"] = {
403762,
},
["Void Blossom - Test FX Max A"] = {
403768,
},
["L'Eterno"] = {
403770,
403773,
},
["Frantumazione Ombrale"] = {
403772,
403774,
},
["Fumi Acidi"] = {
403776,
},
["Darkmoon Deck Dance - Passive Aura (DNT)"] = {
403777,
},
["Fumi Basici"] = {
403780,
},
["Piuma Accesa"] = {
403786,
},
["Strappo a Destra"] = {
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
["Ricerca!"] = {
403811,
},
["Step 4 - First Pylon Destroyed Conversation"] = {
403812,
},
["Si Parte!"] = {
403813,
},
["Step 4C - Barrier Down Conversation"] = {
403817,
},
["Lama della Vendetta"] = {
403826,
},
["Urto d'Ombra Esasperante"] = {
403827,
},
["Step 5A - Boss Arena Entered Conversation"] = {
403829,
},
["Potenza Prosciugata"] = {
403838,
},
["[DNT] 10.1 UG - Ch01 - C4 - C1 - Pylons Destroyed"] = {
403849,
},
["[DNT] Fishing Boss Spawn Spell"] = {
403854,
},
["Pece Accesa"] = {
403855,
403856,
403857,
},
["Kill Credit: Ch05 Q05 End [DNT]"] = {
403865,
},
["Barra della Potenza Alternativa"] = {
403875,
},
["Facilmente Spaventato"] = {
403878,
403880,
403881,
411983,
},
["[DNT] Call Climbers at all Locations"] = {
403882,
},
["All'Erta"] = {
403883,
},
["Taivan al Salvataggio"] = {
403886,
403887,
403888,
},
["[DNT] Lap Marker Kill Credit"] = {
403889,
},
["Dispersione Tossica"] = {
403890,
403893,
},
["Altri Problemi!"] = {
403891,
403897,
403902,
404153,
},
["[DNT] Track Markers"] = {
403896,
},
["Frammentazione della Realtà"] = {
403903,
403908,
403964,
407936,
},
["Razzo Incendiario dei Grinfianera"] = {
403906,
403907,
},
["(DNT) Play RTC"] = {
403909,
442339,
},
["Decadimento Temporale"] = {
403910,
405672,
},
["[DNT] Enchanting Boss Spawn Spell"] = {
403911,
},
["Assorbimento Ricordi Temporali"] = {
403913,
},
["Estrazione Vena d'Oro"] = {
403914,
404003,
},
["[DNT] Arcane Missile Spawn"] = {
403915,
},
["Skip Scene (DNT)"] = {
403917,
},
["Rivelazione Ricordo"] = {
403923,
},
["Titan Vault Personal Phase 1"] = {
403928,
},
["Ciclone Violento"] = {
403940,
403947,
403948,
404317,
},
["Focus Galvanico"] = {
403941,
403943,
403950,
403959,
403974,
404004,
},
["Concentrazione Profonda"] = {
403949,
},
["[DNT] Leatherworking Boss Spawn Spell"] = {
403953,
},
["Martello e Incudine"] = {
403955,
433717,
433718,
433722,
},
["Powering Shield [DNT]"] = {
403957,
},
["Cercatore d'Oro"] = {
403958,
},
["Possesso Runa della Terra"] = {
403961,
403969,
403972,
403980,
},
["Fiala Alchemica"] = {
403965,
403990,
404020,
},
["Risveglio dei Marferreo"] = {
403966,
403967,
},
["Ira dell'Inquisitore"] = {
403975,
403976,
},
["Frammento di Mente"] = {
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
["Cibo da Campo"] = {
403996,
},
["Step 1C - Portal Destroy Clue Conversation"] = {
403998,
},
["Rottura della Tinozza"] = {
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
["Perso nello Spazio"] = {
404008,
},
["[DNT] Summon Scared Whelp"] = {
404009,
},
["(DNT) Start Conversation (Ignax)"] = {
404011,
1223257,
},
["Dolcetto per Draghetto di Rubino"] = {
404012,
},
["Check Artifacts [DNT]"] = {
404013,
},
["Evocazione: Aberrazioni"] = {
404016,
},
["Bakar Pelonero"] = {
404018,
},
["Voltamaree"] = {
404019,
404072,
},
["Possesso Runa del Fuoco"] = {
404026,
404028,
404029,
404030,
},
["Yellow Beam [DNT]"] = {
404034,
},
["Annientamento Ombrale"] = {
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
["Martelli Benedetti"] = {
404047,
404139,
404140,
410640,
},
["Uccisione del Custode del Portale Cindra"] = {
404049,
},
["[DNT] Spear Throw Random Location"] = {
404050,
},
["Possesso Chiave del Fuoco"] = {
404052,
404053,
404054,
},
["(DNT) Bomb Countdown"] = {
404058,
},
["Possesso Scheggia del Custode del Portale del Fuoco"] = {
404061,
404339,
},
["Possesso Chiave della Terra"] = {
404064,
404065,
404066,
},
["Uccisione del Custode del Portale Sassani"] = {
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
["Dono della Tempesta e della Fiamma"] = {
404074,
},
["Tinozza Spaccata"] = {
404075,
404082,
},
["[DNT] Blacksmithing Boss Spawn Spell"] = {
404077,
},
["Dono del Gelo e della Terra"] = {
404078,
},
["Apparizione Esperimento Fallito"] = {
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
["Q05 - Fine Scenario RTC"] = {
404088,
407538,
411844,
412426,
412616,
},
["Collare di Piranha Millemorsi"] = {
404089,
404113,
},
["Pezzettini di Colossale"] = {
404090,
404114,
},
["Olio di Fegato di Skrog"] = {
404091,
404115,
},
["Polvere di Pesce \"Multiuso\" di Norukk"] = {
404092,
404116,
},
["Colla di Sgombro Fermentato"] = {
404093,
404117,
},
["Inchiostro di Calamaro delle Profondità"] = {
404094,
404118,
},
["Carne Secca di Granchio Insulare"] = {
404095,
404119,
},
["Occhio di Spigola"] = {
404096,
404120,
},
["Bruffalo alle Sette Spezie"] = {
404097,
404121,
},
["Argali della Fiamma Draconica"] = {
404098,
404122,
},
["Costolette di Mammut Triplamente Carbonizzate"] = {
404099,
404123,
},
["Anatra \"Vulcano\""] = {
404100,
404124,
},
["Baccaverde"] = {
404101,
404125,
},
["Frutto del Drago Fresco"] = {
404102,
404126,
},
["Succo di Fruttafronda"] = {
404103,
404127,
},
["Sagittata Freddogelo Secca"] = {
404104,
404128,
},
["Patata di Ohn'ahra Eccellente"] = {
404105,
404129,
},
["Impasto per Pasta Sfoglia"] = {
404106,
404130,
},
["Polvere di Cacao Thaldrasziana Scura"] = {
404107,
404131,
},
["Miscela di Quattro Formaggi"] = {
404108,
404132,
},
["Razioni: Sformato di Scorpide"] = {
404109,
404133,
},
["Razioni: Guazzetto di Bivalve Piccante"] = {
404110,
404134,
},
["Razioni: Stufato delle Marche Occidentali"] = {
404111,
404135,
},
["Razioni: Chili alla Ruttafuoco"] = {
404112,
404136,
},
["Dissolvenza Temporale"] = {
404142,
404193,
405448,
},
["Lancia Rimossa"] = {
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
["Potenziamento Manufatto"] = {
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
["Carro Rimosso"] = {
404166,
405094,
},
["[DNT] Rescue Obstacle Removed - Double"] = {
404168,
},
["Sparizione del Vuoto"] = {
404169,
},
["[DNT] Rescue Obstacle Removed - Single"] = {
404170,
},
["Wagon Removed - No Stack Removal"] = {
404177,
},
["Evocazione Statica"] = {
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
["Rasoterra"] = {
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
["Ululato della Pelle di Pietra"] = {
404189,
},
["Sfida al Destino"] = {
404195,
404196,
404197,
404240,
404381,
},
["[DNT] Inscription Boss Spawn Spell"] = {
404198,
},
["Bombe? Nel Mio Zaino?!?"] = {
404201,
},
["[DNT] Herbalism Boss Spawn Spell"] = {
404202,
},
["Affondo Ionico"] = {
404209,
},
["[DNT] D2 - Neltharian Relic 03 Conversation"] = {
404212,
},
["Tempesta Magica"] = {
404216,
404266,
404619,
1241108,
1241113,
},
["Frattura del Vuoto"] = {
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
["Registrazione di Neltharion"] = {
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
["Lame Adombrate"] = {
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
["Trascinamento in Basso"] = {
404256,
404257,
404258,
},
["Presa Rovente"] = {
404259,
404267,
404279,
404282,
404284,
404298,
},
["Pacco Rilasciato"] = {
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
["Piccolo sulla Schiena"] = {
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
["Coercizione Infinita"] = {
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
["Sussurri Annegati"] = {
404293,
404294,
404297,
404305,
404393,
404394,
404395,
},
["Raggiungimento Interno"] = {
404295,
404466,
404649,
404662,
1253198,
},
["Tecnica della Mano dell'Infinito"] = {
404296,
410239,
},
["Poltiglia Dissolvente"] = {
404299,
404664,
},
["Affettabile"] = {
404302,
404304,
},
["Giudice Divino"] = {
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
["Rimozione Carne"] = {
404314,
},
["Essenza Temporale"] = {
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
["Lancio Runa della Terra"] = {
404326,
},
["Lancio Runa del Fuoco"] = {
404327,
},
["Possesso Pezzo di Terra"] = {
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
["Possesso Pezzo di Fuoco"] = {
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
["Possesso Scheggia del Custode del Portale della Terra"] = {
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
["Preghiera Guidata"] = {
404357,
},
["Presa Gemma"] = {
404359,
404362,
404397,
404699,
404700,
406938,
406939,
},
["Ondulamento Ravvicinante"] = {
404360,
},
["Troppo Lontano"] = {
404361,
},
["Clessidra Vuota"] = {
404369,
},
["Incantesimo della Poltiglia"] = {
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
["Aiuto degli Zaqali"] = {
404382,
408567,
410207,
411767,
412818,
412820,
},
["Bocciolo Desolato"] = {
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
["Schiusura Esplosiva"] = {
404388,
},
["Arpione dei Cacciatori"] = {
404389,
},
["Free Kidnapped Niffen [DNT]"] = {
404391,
},
["Sangue dello Spettro"] = {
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
["Incantesimi Casuali"] = {
404421,
},
["[DNT] 10FX Earth Energy Sphere"] = {
404432,
},
["[DNT] 10.1 UG - Ch01 - C1 - C - Grand Earth Portal Down - Bouldani Ping"] = {
404434,
},
["Luce della Giustizia"] = {
404436,
},
["[DNT] Teleport to Lower Platform"] = {
404438,
},
["Uscita Poltiglia"] = {
404441,
404447,
},
["[DNT] 10.1 UG - Ch01 - C2 - B - Grand Fire Portal Down - Cimbra Ping"] = {
404444,
},
["Ondata di Calore Bruciante"] = {
404445,
404448,
},
["Ripristino del Pilastro"] = {
404446,
407747,
},
["Camuffamento Odore"] = {
404450,
404495,
},
["[DNT] Starter Pirate Gear"] = {
404455,
},
["Soffio Abissale"] = {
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
["Arma Base"] = {
404459,
},
["Cuscino delle Domande"] = {
404460,
404462,
},
["S1 - Discuss The Plan Conversation"] = {
404463,
},
["Stile di Volo: Volo Dinamico"] = {
404464,
},
["Ruggito Provocatorio"] = {
404467,
423120,
},
["Stile di Volo: Statico"] = {
404468,
},
["Burrasca a Spirale"] = {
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
["Cambia Stile di Volo"] = {
404471,
},
["Ricerca sul Campo Ostile"] = {
404475,
},
["Spawn Ghosts [DNT]"] = {
404476,
404625,
},
["Step 1C - Grand Earth Portal Destroy Clue Conversation Cancel"] = {
404478,
},
["Assalto della Terra"] = {
404482,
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
["Chiusura Runica di Zaffiro"] = {
404498,
},
["Drop Crystal Aura [DNT]"] = {
404500,
},
["Ricordi Vuoti"] = {
404505,
404689,
},
["Barlume Nullo"] = {
404507,
404691,
},
["Pioggia di Cristalli"] = {
404509,
},
["Rimozione Immagine"] = {
404510,
411047,
},
["Revoca Odore di Niffen"] = {
404511,
},
["Ira del Gran Signore"] = {
404512,
},
["Eclissi Bruciante"] = {
404513,
404515,
404516,
404517,
},
["Pietre Primordiali"] = {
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
["Fiammata d'Ombrofuoco"] = {
404528,
},
["[DNT] Carry basket"] = {
404531,
},
["[DNT] Tyr Silver Hand"] = {
404532,
},
["Trappola Eruttiva"] = {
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
["Acque Risonanti"] = {
404539,
},
["Assalti del Crociato"] = {
404542,
406833,
406834,
408385,
1226662,
1307499,
},
["Frammenti del Tempo"] = {
404544,
404650,
405431,
},
["Sovraccarico Elementale"] = {
404546,
1239170,
},
["[DNT] Overcharged Squirrel Explosion"] = {
404549,
},
["Frammenti d'Inferacciaio"] = {
404553,
404593,
404595,
},
["Tracking Quest to Send Mailer [DNT]"] = {
404556,
},
["Chiusura Runica Musicale"] = {
404559,
407945,
},
["Spezzabarche"] = {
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
["Carne Secca di Dubbia Origine"] = {
404578,
},
["Create Jerky [DNT]"] = {
404580,
},
["Negoziazione"] = {
404583,
},
["Ritorno di Fiamma della Barriera"] = {
404585,
404687,
410876,
},
["Urto della Tempesta"] = {
404586,
404601,
404624,
},
["[DNT] Snowball Animation Controller Aura"] = {
404590,
},
["Unione Frammenti di Ricetta"] = {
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
["Equipaggiamento del Ratto della Ricetta"] = {
404614,
},
["Pietra Impenetrabile"] = {
404615,
404631,
},
["Vitalità Indebolita"] = {
404616,
},
["[DNT] Snowball - Critter Ride Vehicle"] = {
404618,
},
["Spawn Guard [DNT]"] = {
404623,
},
["Ciclone Tagliente"] = {
404626,
404627,
404629,
404630,
},
["Elementale del Vento"] = {
404628,
},
["Energizzazione d'Ombrofuoco"] = {
404632,
406719,
},
["[DNT] Move Sabellian to Endpoint"] = {
404633,
},
["[DNT] Wrathion Jump"] = {
404635,
},
["Burrasca Detonante"] = {
404639,
},
["Foglio Bottino, Esterno"] = {
404641,
},
["Aspirazione Potere Elementale"] = {
404642,
404696,
},
["Vigore di Gholna"] = {
404645,
},
["Pugno Mach"] = {
404648,
404659,
404665,
404678,
},
["Tutta a Babordo"] = {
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
["Srotolamento Foglio d'Argento"] = {
404670,
},
["Bomba Fumogena di Effervesta"] = {
404671,
},
["Cattura della Rondine"] = {
404674,
},
["Vigore di Vakan"] = {
404676,
},
["Alla Passerella"] = {
404677,
404679,
404685,
},
["Unione Poltiglia"] = {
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
["Rescissione"] = {
404705,
404711,
},
["Richiamo Famiglio Toccato dal Vuoto"] = {
404706,
},
["[DNT] Void Cosmetics"] = {
404714,
},
["Ebyssian Cleanup - Wrathion [DNT]"] = {
404716,
},
["Richiamo Famiglio Toccato dalla Rabbia"] = {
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
["Fiamma Evocata"] = {
404723,
},
["Knockback + 1 sec stun Self  [DNT]"] = {
404725,
},
["Assalti Azzurri"] = {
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
["Spinta Aerea Improvvisa"] = {
404737,
405215,
406025,
407255,
407256,
},
["Frantumazione Cataclismica"] = {
404740,
},
["Aura di Fyrakk"] = {
404749,
},
["Strumento del Castigo"] = {
404752,
},
["Urlo Detonante"] = {
404754,
},
["Raffica di Fiamme Viventi"] = {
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
["Motivazione Avida"] = {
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
["Fuochi di Irathion"] = {
404766,
404767,
},
["10.1 - Ch01 - D3 - Abandon Spell"] = {
404768,
},
["Assalto Vuoto"] = {
404769,
},
["Corso Intensivo"] = {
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
["Carica Giustiziera"] = {
404778,
404782,
404785,
405428,
},
["Protocollo di Ricostruzione"] = {
404779,
404799,
},
["Schiacciamento Terrestre"] = {
404780,
404938,
404962,
},
["Fyrakk in Avvicinamento"] = {
404790,
421621,
},
["[DNT] Cancel Release Snakes Button Aura"] = {
404791,
},
["[DNT] Invis Tyr"] = {
404810,
},
["[DNT] Ping Wrathion - Antechamber - First Hallway Conversation"] = {
404811,
},
["Canto del Terrore"] = {
404815,
},
["[DNT]Grant Effervesta Found Kill Credit"] = {
404816,
},
["[DNT] Ping Wrathion - Antechamber - Second Hallway Conversation"] = {
404817,
},
["Fluente come l'Acqua"] = {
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
["Congelamento Stagnante"] = {
404831,
},
["[DNT] Root Self Cancel (Sabellian)"] = {
404832,
},
["Annientamento Ardente"] = {
404833,
},
["Pozione Puzzolente Luminosa"] = {
404840,
405832,
},
["Gather Evidence [DNT]"] = {
404842,
},
["[DNT] Ping Wrathion -  Upper Platform Entrance Staircase Conversation"] = {
404850,
},
["Resistenza al Vento"] = {
404853,
},
["Damage Increases Speed Aura"] = {
404856,
},
["[DNT] Ping Wrathion - Lower Platform Staircase Conversation"] = {
404857,
},
["[DNT] Wind Resistance"] = {
404858,
},
["Cura di Spore"] = {
404859,
405727,
405728,
405729,
405734,
},
["Belligerent Dracthyr Ping [DNT]"] = {
404860,
},
["Stivale Rotante della Tempesta di Stivali"] = {
404862,
404888,
404893,
404895,
},
["[DNT] Updraft Trigger"] = {
404887,
},
["Specchio del Fato"] = {
404908,
412774,
413786,
},
["[DNT] Paint Pool"] = {
404918,
},
["Salva di Geyser"] = {
404919,
404924,
404928,
404934,
},
["Dovere del Capitano"] = {
404922,
},
["Captain's Duty [DNT]"] = {
404926,
},
["Captain's Lament [DNT]"] = {
404927,
},
["Ali d'Ebano"] = {
404930,
},
["Rabbia del Capitano"] = {
404932,
},
["Slancio in Alto"] = {
404933,
},
["Chiusura Runica d'Ametista"] = {
404937,
},
["[DNT]Conduit Stalker Visual Aura"] = {
404944,
},
["Scelta Talento Aggiuntivo"] = {
404946,
},
["Squartamento Devastante"] = {
404947,
404951,
404978,
404979,
404980,
404981,
404982,
},
["Evocazione: Capo Ricercatore Sytorian"] = {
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
["Cancel Quaking On All Players"] = {
404964,
},
["[DNT] Salute Cancel (Talonstalker Kavia)"] = {
404965,
},
["[DNT] Throw Rock Vehicle"] = {
404968,
},
["Lancio Scheggia Instillatrice"] = {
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
["Tempo di Recupero Ultraccelerato"] = {
404984,
},
["Segnale dei Guaritori"] = {
404990,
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
["Succhiafango 2000"] = {
405006,
405032,
405038,
405054,
405104,
405190,
405200,
405217,
},
["Evocazione: Voraxian"] = {
405007,
},
["Trascinamento Aquilone"] = {
405015,
},
["[DNT] Pull Kite Beam"] = {
405017,
},
["Ira dell'Ordine"] = {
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
["Ascesa Fiammeggiante"] = {
405040,
405041,
},
["Essenza Instabile"] = {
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
["Lancio Ombrofuoco"] = {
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
["Entrata di Aberrus - Scena Conversazione RP 5"] = {
405052,
},
["Test Spell - DJT"] = {
405053,
},
["Entrata di Aberrus - Scena Conversazione RP 6"] = {
405060,
},
["Nucleo Elementale Oscurato"] = {
405064,
},
["Nucleo di Globo Ronzante"] = {
405066,
405211,
},
["Potenza Traboccante"] = {
405069,
405189,
405191,
1223650,
1223651,
1223663,
1225204,
1232112,
1232473,
1251892,
1252936,
},
["Area Trigger: Player Placement [DNT]"] = {
405071,
},
["Viluppo d'Ombrofuoco"] = {
405076,
405764,
405765,
405766,
406753,
406764,
406770,
},
["Cappello Marcio"] = {
405081,
},
["Acque Rigenerative"] = {
405101,
},
["[DNT] Play Scene - Raid Finale"] = {
405106,
412925,
},
["Fortuna dell'Invocatore"] = {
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
["Scudo Cauterizzante"] = {
405109,
},
["Maleficio Crostaceo"] = {
405115,
405122,
405137,
405143,
405283,
406675,
},
["Traslazione Gelida"] = {
405117,
},
["[DNT] Raid Finale Rewatch Complete"] = {
405119,
},
["Deposito Metamorfico di Serevite"] = {
405120,
},
["Deposito Metamorfico di Draconium"] = {
405121,
},
["Altofiore Tremolante"] = {
405123,
},
["Papavero Bolla Tremolante"] = {
405124,
},
["Sassifraga Tremolante"] = {
405126,
},
["Scorzatorta Tremolante"] = {
405127,
},
["Sovraccarico Deposito Metamorfico"] = {
405131,
405140,
},
["Sovraccarico Erba Tremolante"] = {
405134,
},
["Sensi di Cane da Guerra"] = {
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
["Nucleo Elementale Tascabile"] = {
405165,
},
["Ossessione Fatale"] = {
405166,
},
["Esplosione del Nucleo Elementale Oscurato"] = {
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
["Portale: Seggio degli Aspetti"] = {
405193,
},
["[DNT] Unstable Eruption"] = {
405195,
},
["[DNT] Credit: Portal taken to the Seat of the Aspects"] = {
405196,
},
["Intensificazione del Ronzio"] = {
405197,
},
["Globo Attivato"] = {
405201,
405202,
},
["Orso di Pezza"] = {
405203,
405204,
},
["Supporti Quadrati"] = {
405205,
},
["Folgore Frantumante"] = {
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
["Adattabilità Sporadica"] = {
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
["Portale Antico: Isola Proibita"] = {
405260,
},
["Favore delle Scaglie di Drago"] = {
405261,
},
["Cancel Envoy Rep Buffs [DND]"] = {
405262,
},
["Favore di Iskaara"] = {
405263,
},
["Favore di Maruukai"] = {
405264,
},
["Favore di Valdrakken"] = {
405265,
},
["Kill Credit: Shadowflame Spark [DNT]"] = {
405270,
},
["Pesca dalla Tinozza Disgustosa"] = {
405274,
},
["Pesca dalla Tinozza"] = {
405275,
},
["Giuntatore Arcano"] = {
405281,
405306,
405315,
405341,
},
["Rilascio Sussurri"] = {
405282,
},
["Taglia, Taglia!"] = {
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
["Evocazione: Tinozza Disgustosa"] = {
405301,
},
["Patroclosa Dutiful Ping [DNT]"] = {
405302,
},
["s"] = {
405304,
},
["Erima si Unisce alla Conversazione"] = {
405308,
},
["Phase: Not in Combat [DNT]"] = {
405309,
1218437,
},
["Potenziamento Totemico"] = {
405313,
},
["Squishable Aura [DNT]"] = {
405318,
},
["Ping Passeggeri 1 e 2"] = {
405323,
},
["Virtù Oscura"] = {
405327,
},
["Conio Monete"] = {
405328,
},
["Malizia Infuocata"] = {
405330,
},
["Protezione del Mare"] = {
405331,
},
["Pietra Primordiale Rinforzata"] = {
405335,
},
["Hold Shield [DNT]"] = {
405338,
},
["Tauren Name Change [DNT]"] = {
405339,
},
["Vipera delle Rocce Aggressiva"] = {
405342,
405344,
},
["Centaur Name Change [DNT]"] = {
405343,
},
["Bastone di Azuregos"] = {
405346,
},
["Infusione di Smeraldo"] = {
405351,
405352,
},
["Drop Shield [DNT]"] = {
405354,
},
["Paramenti dello Stormo dei Draghi Neri"] = {
405356,
},
["Scout Ping [DNT]"] = {
405357,
},
["Volo in Alto!"] = {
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
["Segnalamento delle Missioni e Salto della Campagna"] = {
405374,
},
["[DNT] Ground Shadow Aura"] = {
405376,
},
["Catena d'Abbassamento"] = {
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
["Teletrasporto: Isola Proibita"] = {
405381,
},
["Patroclosa Guilty Ping [DNT]"] = {
405382,
},
["Contaminazione d'Ombrofuoco"] = {
405394,
406779,
406780,
},
["Bagliore Verde"] = {
405408,
},
["[DNT] Mushroom Visual"] = {
405411,
414597,
},
["Totem del Getto d'Acqua"] = {
405417,
405647,
406756,
406759,
},
["Spruzzo a Getto"] = {
405419,
},
["Infusione Cremisi"] = {
405420,
405421,
},
["Aspirazione Elementi"] = {
405424,
},
["Chapter Skip Prompt (DNT)"] = {
405429,
405585,
},
["Conflagrazione delle Tenebre"] = {
405437,
405458,
405630,
407293,
},
["Distruzione Tattica"] = {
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
["Teletrasporto: Portale"] = {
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
["Infusione Temporale"] = {
405444,
405446,
},
["Infusione Prismatica"] = {
405449,
405451,
},
["Infusione di Pietra"] = {
405454,
405455,
},
["Trappole di Dragonfuoco"] = {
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
["Salto 4"] = {
405465,
},
["Boccata d'Aria"] = {
405467,
},
["Bloccato in Battaglia"] = {
405468,
},
["Cucciolo di Verme delle Rocce"] = {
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
["Luce di Rubino"] = {
405477,
},
["[DNT] Ambergrease Visual"] = {
405479,
},
["Aiuto dello Stormo dei Draghi Verdi"] = {
405480,
405481,
405489,
405495,
},
["Stormo dei Draghi di Rubino"] = {
405487,
},
["[DNT]Deactivate All Dragonfire Traps"] = {
405488,
},
["Sputo Instabile"] = {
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
["Luce d'Ossidiana"] = {
405496,
},
["Stormo dei Draghi Neri"] = {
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
["Scelta: Rosy"] = {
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
["Totem del Focolare di Morqut"] = {
405521,
},
["Evoker Preservation 10.1 Class Set 4pc"] = {
405522,
},
["Scelta delle Poltiglie"] = {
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
["Scelta: Gregg"] = {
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
["Paladino del Castigo Set di Classe 10.1 2 Pezzi"] = {
405549,
},
["Paladino del Castigo Set di Classe 10.1 4 Pezzi"] = {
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
["Guerriero Armi Set di Classe 10.1 2 Pezzi"] = {
405577,
},
["Guerriero Armi Set di Classe 10.1 4 Pezzi"] = {
405578,
410191,
},
["Guerriero Furia Set di Classe 10.1 2 Pezzi"] = {
405579,
},
["Guerriero Furia Set di Classe 10.1 4 Pezzi"] = {
405580,
},
["Guerriero Protezione Set di Classe 10.1 2 Pezzi"] = {
405581,
},
["Guerriero Protezione Set di Classe 10.1 4 Pezzi"] = {
405582,
},
["Evocazione: Rosy"] = {
405583,
405584,
},
["Evocazione: Gregg"] = {
405587,
405588,
},
["Recupero Parti"] = {
405592,
408136,
},
["Luce Verdeggiante"] = {
405594,
},
["Sovraccarico di Magma"] = {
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
["Stormo dei Draghi Verdi"] = {
405598,
},
["Luce Azzurra"] = {
405604,
},
["[DNT] Start Taxi Path"] = {
405605,
},
["Stormo dei Draghi Blu"] = {
405606,
},
["Giudice, Giuria e Boia"] = {
405607,
406157,
453433,
1253174,
1253175,
},
["Risonanza di Smeraldo Minore"] = {
405608,
},
["Luce di Bronzo"] = {
405609,
},
["Stormo dei Draghi di Bronzo"] = {
405610,
},
["Risonanza Azzurra Minore"] = {
405611,
},
["Risonanza di Bronzo Minore"] = {
405612,
},
["Risonanza di Rubino Minore"] = {
405613,
},
["Bersaglio Moneta"] = {
405614,
},
["Risonanza d'Ossidiana Minore"] = {
405615,
},
["Furia di Vampara"] = {
405618,
406585,
},
["Black Dragonflight Cover [DNT]"] = {
405624,
},
["Urlacieli"] = {
405625,
},
["Cestino per Uova"] = {
405628,
406787,
},
["Schieramento Urlacieli"] = {
405629,
},
["Rabbia Tempestosa"] = {
405632,
},
["Uoveccellenza del Volo Draconico"] = {
405634,
},
["Pergamena della Percezione del Reliquiario"] = {
405637,
},
["Essenza della Divinazione"] = {
405638,
},
["Cristallo della Chiaroveggenza Azzurro"] = {
405639,
},
["Combustione delle Tenebre"] = {
405640,
},
["Crepuscolo Rovente"] = {
405641,
405642,
405643,
},
["Calore Avvolgente"] = {
405644,
405645,
},
["Ornamento Illusorio - Spore"] = {
405650,
405658,
},
["Oscurità Scatenata"] = {
405661,
},
["Segnalamento delle Missioni e Salto della Campagna - Un Asilo diviso"] = {
405662,
},
["Teletrasporto: Isola Proibita (Villaggio di Morqut)"] = {
405664,
},
["ICR - Canalizzazione Fuoco"] = {
405666,
},
["Create Test Ring Test"] = {
405667,
},
["Odio Immutabile"] = {
405670,
405681,
405685,
},
["Ordine: Eruzione"] = {
405693,
405694,
},
["Verifica Personaggi - 100 m - Canalizzazione Controlli"] = {
405700,
},
["Ombrofuoco Turbinante"] = {
405702,
405704,
405709,
},
["Oggetto Vicino"] = {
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
["Dono da To'no"] = {
405714,
},
["Possesso Polvere Estinguente"] = {
405715,
},
["Lancio Polvere Estinguente"] = {
405716,
},
["Vaso di Ghiaia"] = {
405718,
},
["Bomba Puzzolente dei Niffen"] = {
405719,
405724,
405749,
405762,
},
["Frantumazione Pietra Primordiale"] = {
405721,
405774,
405777,
405906,
408818,
},
["Basi del Movimento dell'Armadillo"] = {
405722,
},
["Offerta di Bijou Argento degli Hakkari"] = {
405730,
},
["Offerta di Bijou Dorati degli Hakkari"] = {
405732,
},
["Offerta di Bijou di Bronzo degli Hakkari"] = {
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
["Pietrificazione Inversa"] = {
405737,
},
["Offerta di Bijou Viola degli Hakkari"] = {
405738,
},
["Offerta di Bijou Arancioni degli Hakkari"] = {
405739,
},
["Uovo da Incantamento"] = {
405747,
},
["Uovo Schiudente"] = {
405750,
},
["[DNT] Alexstrasza Advice Script"] = {
405753,
},
["Spinta Rotolante"] = {
405754,
},
["Balzo Impulsivo"] = {
405755,
407755,
},
["Luce Intima"] = {
405757,
},
["Bordata di Banane"] = {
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
["Rettitudine del Guardiano dei Titani"] = {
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
["Invecchiamento Rapido"] = {
405783,
},
["Lancio!"] = {
405784,
405900,
405942,
405945,
409707,
413702,
436017,
436018,
436020,
436080,
440715,
440745,
440746,
450953,
450954,
},
["[DNT] Enable Umbral Annihilation"] = {
405785,
},
["4 Fuochi"] = {
405786,
},
["3 Fuochi"] = {
405787,
},
["2 Fuochi"] = {
405788,
},
["Puzzolente!"] = {
405789,
},
["Sparizione Ping"] = {
405791,
},
["Blue Dragonflight Cover [DNT]"] = {
405792,
},
["1 Fuoco"] = {
405793,
},
["Bronze Dragonflight Cover [DNT]"] = {
405794,
},
["Risveglio Mammut"] = {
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
["Bacchetta del Custode delle Spore"] = {
405803,
},
["Rimozione Pietra Primordiale"] = {
405805,
406002,
},
["Kaboom! (DNT)"] = {
405806,
},
["Lezione di Shaohao - Rabbia"] = {
405807,
},
["Lezione di Shaohao - Dubbio"] = {
405808,
},
["Lezioni di Shaohao - Paura"] = {
405809,
},
["Lezione di Shaohao - Disperazione"] = {
405810,
},
["[DNT] Disperse Shadowflame"] = {
405811,
405895,
},
["Sorte Oscura di Sayge"] = {
405815,
},
["[DNT] Ring Visual"] = {
405818,
},
["Taglio Caricato"] = {
405824,
1236348,
},
["Eruzione del Condotto"] = {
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
["Evocazione: Vaso di Ghiaia"] = {
405842,
411946,
411968,
411970,
411971,
},
["Evocazione: Vaso"] = {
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
["Trasmutazione - Dracotista"] = {
405847,
},
["[DNT] Whelp Daycare - Whelp Racing - Red - Launch (OJF)"] = {
405848,
},
["Primo Foglio"] = {
405852,
},
["Emblema Dono"] = {
405853,
},
["[DNT] Has Thrown Jar of Gravel Recently"] = {
405855,
},
["Complimenti"] = {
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
["Acqua di Fogna"] = {
405872,
},
["[DNT] Periodic Summon"] = {
405875,
},
["Calderone di Putrescenza Estratta"] = {
405879,
405892,
},
["Jump Aura [DNT]"] = {
405880,
405881,
},
["Abbandono Partita"] = {
405882,
},
["Attivazione Trappola di Dragonfuoco"] = {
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
["Turbinio di Marea"] = {
405893,
456320,
},
["Fiamme Inquiete"] = {
405894,
},
["Rolling Out End Callout (DNT)"] = {
405897,
},
["Evocazione: Agrul"] = {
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
["Porcheria Appiccicosa"] = {
405905,
},
["Vista del Vento"] = {
405907,
},
["Rooted (DNT)"] = {
405910,
},
["Vulnerabilità Avvizzente"] = {
405914,
413597,
},
["Create Phial of Elemental Chaos Q1 (DNT)"] = {
405916,
},
["Sbarramento dell'Oltretomba"] = {
405917,
405921,
405922,
},
["Implosione Ardente"] = {
405918,
},
["Cronotasca"] = {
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
["Inganno di Socrethar"] = {
405936,
},
["Matrice d'Addestramento dei Titani V"] = {
405937,
},
["Ombre Collassate"] = {
405939,
},
["Discesa Ribollente"] = {
405940,
405961,
406059,
},
["Recisione Temporale"] = {
405944,
406408,
},
["Cronocontraccolpo"] = {
405946,
},
["Discesa Urlante"] = {
405948,
},
["Distruzione Protezioni"] = {
405949,
},
["Tecnica dei Sargerei"] = {
405955,
},
["Disattivazione Trappola di Dragonfuoco"] = {
405956,
},
["Flame Trail [DNT]"] = {
405958,
},
["[DNT] Bronk ride cart"] = {
405959,
},
["Previdenza Ancestrale"] = {
405960,
},
["Soffiosporco"] = {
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
["Frammenti dell'Eone"] = {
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
["Salto Alato"] = {
405967,
},
["Blocco di Scaglie"] = {
405969,
},
["Allenamento con Amythora"] = {
405972,
},
["Borsa dei Reagenti di Pelle di Mantogelido"] = {
405974,
},
["Lancio Detriti"] = {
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
["Caduta dei Macigni"] = {
406031,
406035,
406667,
406683,
},
["Kit dell'Orefice Primordiale"] = {
406032,
},
["[DNT] Shell"] = {
406033,
},
["Incudine Primordiale"] = {
406034,
},
["Frantumazione dei Macigni"] = {
406036,
406038,
},
["Sabbie Nutritive"] = {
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
["Attacco Verme delle Rocce"] = {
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
["Evocazione: Oggetto Puzzolente"] = {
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
["Trovato nello Spazio"] = {
406076,
1288240,
},
["Corno da Battaglia d'Ossidiana"] = {
406077,
},
["Basi della Urlacieli"] = {
406079,
},
["Ascensione Rapida"] = {
406080,
},
["Mantenere la Posizione"] = {
406081,
},
["Dispiegamento Ali dell'Aliante"] = {
406082,
},
["[DNT] Launch Quest: Heritage Armors"] = {
406085,
},
["Calma del Lupo"] = {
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
["Potenziamento Penna"] = {
406094,
},
["Rune Lock Aura Set Up [DNT]"] = {
406097,
},
["[DNT] Consume Buff"] = {
406099,
},
["Contraccolpo Temporale"] = {
406100,
429363,
},
["Agrul Move to Location Ping"] = {
406103,
},
["Scavo Qui!"] = {
406104,
},
["Drogbar Servizievole"] = {
406105,
},
["Calderone di Fiale Draconiche"] = {
406106,
},
["Emblema d'Ombrofuoco del Draghetto Incantato"] = {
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
["Vigore dei Titani"] = {
406120,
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
["[DNT] Tracking Quest: Gnome Heritage"] = {
406126,
},
["[DNT] Tracking Quest: Blood Elf Heritage"] = {
406127,
},
["[DNT] Tracking Quest: Dwarf Heritage"] = {
406128,
},
["Illusione Orripilante"] = {
406133,
},
["[DNT] Loot Specialist Spawn Visual"] = {
406134,
},
["Canalizzazione Fuoco"] = {
406138,
},
["Bozzolo del Chi"] = {
406139,
406220,
432772,
451299,
1260681,
},
["Refurtiva!"] = {
406142,
473536,
},
["Ispezione Bottino"] = {
406143,
473535,
},
["Detonazione d'Ombrolava"] = {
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
["Cuore del Crociato"] = {
406154,
},
["Insegnamenti della Luce"] = {
406156,
},
["Ausilio Divino"] = {
406158,
408386,
},
["Vortice di Lava"] = {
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
["Fotocamera da Catalogazione delle Scaglie di Drago"] = {
406174,
406175,
406176,
},
["Potenziamento Primordiale"] = {
406177,
406208,
406240,
406336,
},
["Taglio Temporale"] = {
406183,
},
["[DNT] Talking Head Conversation Step 1"] = {
406184,
},
["Protezione d'Ombrofuoco"] = {
406201,
},
["[DNT] Air Storm Boss Cosmetic Idle"] = {
406203,
},
["[DNT] Talking Head Conversation Step 2"] = {
406204,
406216,
},
["Lancia del Vento"] = {
406209,
},
["[DNT] Talking Head Conversation Step 20"] = {
406211,
},
["Potenziamento d'Armatura Tremolante"] = {
406214,
},
["Scarica di Cure"] = {
406217,
},
["Pietrascaglie Adattive"] = {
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
["Spore del Decadimento Eterno"] = {
406244,
407087,
407090,
},
["S1 - Battle RP Starts, Boss Conversation"] = {
406249,
},
["Ombrofuoco Torbido"] = {
406251,
406254,
406889,
412547,
},
["Evidence Marker [DNT]"] = {
406256,
},
["Spallacci Foderati della Colonia delle Spore"] = {
406266,
},
["Bracciali Foderati di Dracotista Adattivi"] = {
406267,
},
["[DNT] Whelp Tag Aura"] = {
406270,
},
["[DNT] Tag Perimeter"] = {
406271,
},
["Fuga del Draghetto"] = {
406274,
406602,
},
["Toppa per Armatura Temprata d'Ombrofuoco"] = {
406275,
},
["[DNT] Summon Obsidian Hatchling"] = {
406277,
},
["Click Depredazione Oggetto sul Mondo"] = {
406278,
},
["[DNT] Feeding"] = {
406281,
407333,
407334,
407335,
407336,
},
["Scarica del Sogno"] = {
406282,
406288,
418095,
418113,
418114,
433832,
433850,
1246652,
},
["Pira della Rovina"] = {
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
["Piazzamento Torneo Ricevuto"] = {
406293,
},
["Applicazione Potenziamento d'Armatura Tremolante"] = {
406295,
406298,
406299,
},
["Create Circle [DNT]"] = {
406296,
},
["Potere di Dragonfuoco"] = {
406309,
},
["Prelibatezza alla Frutta dei Dracthyr"] = {
406312,
410188,
},
["[DNT] Djaradin Elder Energy Color Override"] = {
406316,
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
["Q04 - Ceneri in Fiamme"] = {
406335,
412518,
},
["[DNT] Earth Storm Boss Cosmetic Idle"] = {
406337,
},
["[DNT] Summon Azure Hatchling"] = {
406341,
},
["Fine Infausta"] = {
406346,
406347,
406352,
},
["Catene dei Dimenticati"] = {
406348,
406376,
},
["Cuore di Dragone"] = {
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
["[DNT] DEBUG - Ignara Flight Paths"] = {
406371,
},
["Vincolato al Suo Volere"] = {
406378,
},
["Maestria: Viaggi nel Tempo"] = {
406380,
},
["Creazione Scintilla d'Ombrofuoco"] = {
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
["Agilità di Spostamento"] = {
406392,
},
["[DNT] Elemental Projection Despawn Visual"] = {
406394,
},
["Individuatore Ricompensa Obiettivo Pubblico"] = {
406397,
406443,
406444,
406445,
406446,
406447,
},
["Zona del Vigore Azzurro"] = {
406399,
},
["[DNT] Ping Sabellian - First Djaradin Freed"] = {
406402,
},
["[DNT] Helped Moth"] = {
406403,
},
["Difese Olfattive"] = {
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
["Emblema d'Ombrofuoco del Dragone Incantato"] = {
406413,
},
["Vigore Azzurro"] = {
406414,
},
["Granuli dell'Oblio"] = {
406416,
406427,
406428,
},
["Remove Fruit Aura [DNT]"] = {
406417,
},
["Emblema d'Ombrofuoco dell'Aspetto Incantato"] = {
406418,
},
["Tomba delle Lacrime"] = {
406423,
406426,
},
["[DNT] Balloon Ride End"] = {
406437,
},
["Borsa di Spore Curative"] = {
406442,
406448,
406823,
},
["Razioni di Bistecca Affumicata"] = {
406450,
},
["Remove Meat Aura [DNT]"] = {
406451,
},
["Banchetto Notevole di Rommen"] = {
406453,
},
["Essenza Volatile"] = {
406454,
406455,
406460,
1248980,
},
["Remove Feast Aura [DNT]"] = {
406456,
},
["Amicizia Incensata"] = {
406459,
},
["Rimozione Intruso"] = {
406467,
406848,
},
["10.1 Campaign - Ch2 - Q1 - Kill Credit - Talk to Sabellian and Wrathion (YGR)"] = {
406469,
},
["Buco Nero Solare"] = {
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
["Armatura Scarlatta"] = {
406476,
},
["Incensiere dell'Amicizia"] = {
406477,
},
["Balzi Feroci"] = {
406478,
406493,
406499,
406500,
},
["Set Health 50%, No Regen - Self [DNT]"] = {
406483,
},
["Amico Incoraggiante"] = {
406485,
406542,
},
["Amico Amorevole"] = {
406487,
406496,
406553,
},
["Amico Infuriato"] = {
406488,
406584,
},
["Amico Buongustaio"] = {
406489,
406548,
},
["Bombardiere Banana"] = {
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
["Coalescenza Arcana"] = {
406510,
},
["Proiettili Rallentati"] = {
406513,
},
["[DNT] Have Stolen"] = {
406515,
},
["Fenditure del Terrore"] = {
406516,
407196,
407198,
407199,
407200,
},
["Fenditura del Terrore"] = {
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
["Baluardo Arcano di Khadgar"] = {
406524,
},
["Quella Grossa"] = {
406527,
406557,
406681,
406687,
406691,
407035,
411605,
411606,
1280946,
1280949,
},
["Combustione Fenditura"] = {
406530,
},
["Essenza del Tempo"] = {
406533,
},
["Azzurro Potenziato"] = {
406534,
},
["Lancio Macerie della Caverna"] = {
406535,
},
["S4 - Complete"] = {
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
["Stalagmite di Cristallo"] = {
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
["Miasma Ardente"] = {
406587,
},
["Annientamento delle Tenebre"] = {
406589,
},
["Richiamo di Vampara (Nord)"] = {
406590,
},
["Richiamo di Vampara"] = {
406591,
},
["Fusione Rovinosa"] = {
406592,
407608,
408070,
},
["Danni della Porta"] = {
406595,
},
["FX Testing - Aura State - Max A"] = {
406596,
},
["Rigenerazione Azzurra"] = {
406598,
},
["Protezione del Custode della Terra"] = {
406600,
410728,
410729,
410730,
},
["[DNT] Bronze Tag Perimeter"] = {
406603,
},
["Antichi Ricordi di Forgiatura"] = {
406604,
407191,
},
["Vie Aeree Ostili"] = {
406608,
},
["Tavolette della Vanteria dei Djaradin"] = {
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
["Coraceronte Infernale"] = {
406637,
},
["[DNT] Have Disguise"] = {
406638,
},
["Pozzo della Sofferenza"] = {
406640,
},
["Globo Purificante"] = {
406641,
406642,
406643,
406644,
},
["[DNT] Remove Disguise"] = {
406645,
442321,
},
["Assalti del Templare"] = {
406646,
406648,
406656,
406693,
408275,
1266331,
},
["Fendente del Templare"] = {
406647,
447142,
},
["[DNT] Give Disguise"] = {
406649,
},
["Ugga a Tutti"] = {
406652,
406666,
},
["[DNT] Ping Footsoldier"] = {
406655,
},
["Piroclasto Rimbalzante"] = {
406659,
},
["Spazzata del Templare"] = {
406661,
},
["Eradicazione del Nemico"] = {
406671,
457046,
457048,
},
["Forgiato nel Fuoco"] = {
406682,
406686,
406694,
},
["10.1 - Professions - Blacksmithing - Legendary - Unlearn Crafter Legendary Recipe"] = {
406684,
},
["Innescato per l'Estirpazione"] = {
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
["Verifica Personaggi - 100 m"] = {
406702,
406703,
1309566,
1309571,
},
["Construct (DNT)"] = {
406707,
},
["Evocazione: Attendente"] = {
406708,
},
["Spawn Boss [DNT]"] = {
406710,
},
["La Vincitrice"] = {
406713,
},
["Pergamena del Teletrasporto: Cripte di Zskera"] = {
406714,
},
["Crepa di Vapore"] = {
406724,
406727,
412979,
},
["Instabilità del Crogiolo"] = {
406730,
},
["Paradosso Spaziale"] = {
406732,
406789,
407497,
415305,
},
["Evocazione: Avventuriero"] = {
406733,
},
["Fuori dallo Spazio"] = {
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
["Rivelazione dell'Anima del Drago"] = {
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
["Goccia Solforica Sospesa"] = {
406743,
406747,
},
["Incendio Solforico"] = {
406744,
},
["[DNT] Despawn Djaradin Elder World Bosses"] = {
406751,
},
["Cono di Distruzione"] = {
406752,
},
["Magmapalla"] = {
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
["Evocazione: Demonio"] = {
406758,
406760,
},
["[DNT] Arcane Barrier"] = {
406763,
408695,
},
["Sottomissione Volontà"] = {
406771,
},
["Open Window: Cave Dive Root [DNT]"] = {
406773,
},
["Calcio dello Spirito Volante"] = {
406774,
406775,
406776,
},
["Aggressione Crescente"] = {
406778,
},
["[DNT] Arcane Spheres"] = {
406781,
1217230,
},
["Nube di Spore Rinvigorenti"] = {
406785,
},
["Canalizzazione Primalista della Terra"] = {
406786,
412167,
412590,
412605,
},
["Epilogue Scene (DNT)"] = {
406790,
},
["Ricordi Antichi"] = {
406791,
},
["Scarica Vulcanica"] = {
406792,
},
["Leggermente Pompato"] = {
406796,
},
["Focus Predatorio"] = {
406798,
406802,
448691,
448698,
},
["Test di Larry"] = {
406805,
},
["Palla di Magma"] = {
406807,
},
["Mediamente Pompato"] = {
406812,
},
["Estremamente Pompato"] = {
406816,
411222,
},
["Maree Fuse"] = {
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
["Ira Vendicativa"] = {
406835,
422969,
1241958,
},
["Handy Hook [DND]"] = {
406836,
407114,
408010,
},
["Marchio di un Campione"] = {
406837,
},
["Canalizzazione Primalista del Fuoco"] = {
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
["Risposta Negativa"] = {
406847,
410917,
410918,
410920,
410934,
},
["Campo di Battaglia"] = {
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
["Suffusion Camp WQ Conversation 02"] = {
406853,
},
["Suffusion Camp WQ Conversation 03"] = {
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
["Ping Passeggero 4"] = {
406867,
},
["Risposta d'Emergenza"] = {
406869,
},
["Spara Germani Reali"] = {
406870,
408230,
},
["Scatto Ondeggiante"] = {
406873,
406874,
406875,
406876,
406903,
},
["[DNT] Sniff - No Targets"] = {
406877,
},
["Infusione Corrosiva"] = {
406878,
406886,
407680,
408840,
},
["Presenza Infiammante"] = {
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
["Ombrofuoco Ridestato"] = {
406887,
},
["Accordo di Giadafulgida"] = {
406888,
},
["Eruzioni Selvagge"] = {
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
["Accordo dei Silfi"] = {
406896,
},
["Vulcanismo"] = {
406904,
},
["Bomba a Polarità"] = {
406905,
406906,
407005,
},
["Chitina Rigenerativa"] = {
406907,
},
["Fine Fusa"] = {
406908,
406909,
406910,
406926,
},
["Cauterizzazione Brutale"] = {
406911,
},
["[DNT] Rune Effect"] = {
406912,
},
["Event if LQ07 Q03b/04 Both Accepted [DNT]"] = {
406913,
},
["Incendio!"] = {
406914,
},
["[DNT] Kill Credit: Clue"] = {
406932,
},
["[DNT] Paint Pool Green"] = {
406948,
},
["Dipinto di Rosso"] = {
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
["Flussi Temporali"] = {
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
["Creazione Pozione Elementale Sfuggente della Potenza Suprema"] = {
406966,
406967,
406968,
},
["Fuoco dell'Arbalesta"] = {
406969,
406976,
411711,
411712,
411871,
},
["[DNT] Coalescing Soul"] = {
406987,
},
["Espulsione Corrosiva"] = {
406994,
406995,
406998,
407026,
407027,
},
["10.1 - Professions - Jewelcrafting - Legendary - Unlearn Crafter Legendary Recipe"] = {
406996,
},
["Evocazione: Globo di Difesa Automatica"] = {
407004,
},
["Bomba a Polarità Maneggevole"] = {
407006,
407019,
407020,
},
["Burrasca Vigorosa"] = {
407009,
407017,
},
["Non Commestibile"] = {
407013,
468482,
},
["Platessa Proibita"] = {
407018,
},
["Kill Credit to Tap List [DNT]"] = {
407021,
},
["[DNT] Play Scene - UEP"] = {
407022,
413090,
},
["Tempesta di Fuoco Fiammante"] = {
407024,
407219,
407223,
407226,
},
["Bomba di Pece Appiccicosa"] = {
407028,
407031,
407032,
407033,
},
["Furia degli Zaqali"] = {
407030,
},
["Evocazione: Grasso Ambrato"] = {
407034,
},
["Nascosto nel Vuoto"] = {
407036,
410200,
},
["Toccato dalla Realtà"] = {
407037,
411518,
},
["(DNT) Scouting Scope"] = {
407038,
},
["Potenziamento Ombre"] = {
407039,
},
["Preghiera Cauterizzante"] = {
407040,
407041,
407043,
},
["Tiro Gruggo"] = {
407045,
},
["[DNT] Summon Smelly Bag"] = {
407052,
414398,
},
["Puzza"] = {
407056,
1221268,
1276078,
},
["Fuoriuscita del Morbo"] = {
407057,
407073,
407099,
407147,
445988,
},
["Despawn All Clones, Cancel Aura, Cancel Conversation [DNT]"] = {
407059,
},
["Fiamme Riverenti"] = {
407060,
407061,
407062,
},
["Rocce con Ghiaccio"] = {
407063,
407066,
},
["Possesso Ingrediente"] = {
407064,
1276069,
},
["Scatto di Luce"] = {
407065,
407067,
1263800,
1263801,
1263802,
1263803,
1263804,
1263805,
},
["Raggi dell'Angoscia"] = {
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
["Sepoltura di Coraggioso Shikaar"] = {
407081,
},
["Ricordo di un Fabbro"] = {
407082,
},
["Formaggio di Beneficenza"] = {
407089,
407100,
407515,
},
["Inizio Imboscata 001"] = {
407091,
},
["Spore Decadenti Istantanee"] = {
407092,
},
["Fine Imboscata 001"] = {
407094,
},
["(DNT) Carrying Crate"] = {
407103,
},
["[DNT] Summon Rock Worm"] = {
407104,
},
["Scossa Sismica Violenta"] = {
407107,
407108,
407110,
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
["Armatura Forgiata dai Drachi"] = {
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
["Armamenti Forgiati dai Drachi"] = {
407143,
},
["Cucciolo di Ambramanto Vivace"] = {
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
["Recupero del Morbo"] = {
407159,
},
["Oscurità Impetuosa"] = {
407160,
407182,
407207,
407210,
407220,
407221,
410984,
413230,
},
["Dracotista Condensata Immacolata"] = {
407161,
},
["Inizio Imboscata 002"] = {
407162,
},
["Lancio Puzzobolla"] = {
407163,
407190,
407349,
407352,
407423,
407425,
407435,
407438,
},
["Fine Imboscata 002"] = {
407164,
},
["Ricalibratore dell'Ordine Ispirato"] = {
407170,
},
["10.1 - Professions - Engineering - Legendary - Unlearn Crafter Legendary Recipe"] = {
407171,
},
["[DNT] Ping Wave Controller (Start)"] = {
407172,
},
["Teletrasporto: Foresta di Cristallo"] = {
407175,
},
["Ricordo di un Orefice"] = {
407178,
},
["Ricordo di un Ingegnere"] = {
407179,
},
["Cattura Puzzobolla"] = {
407183,
407350,
407424,
407436,
},
["Lancio Copparugiada"] = {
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
["Antichi Ricordi di Oreficeria"] = {
407194,
},
["Antichi Ricordi di Ingegneria"] = {
407195,
},
["Mortaio Instabile"] = {
407204,
407205,
407312,
419637,
},
["Portacandele"] = {
407206,
},
["[DNT] Mushrooms in Box Visual"] = {
407209,
},
["Presa dell'Artiglio"] = {
407211,
407212,
407230,
},
["Perdita dell'Essenza"] = {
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
["Spore Sospette"] = {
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
["Favore degli Aspetti"] = {
407243,
},
["Favore dell'Aspetto di Bronzo"] = {
407244,
},
["Ira degli Anziani"] = {
407245,
407249,
407251,
407258,
},
["Turbinio di Banane"] = {
407250,
1240350,
},
["Kill Credit: Wave Complete [DNT]"] = {
407252,
},
["Favore dell'Aspetto Nero"] = {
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
["Amichevole con Baia del Bottino"] = {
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
["Raffica di Lame Selvagge"] = {
407289,
},
["Wrathion Walkaway - Kill Credit"] = {
407291,
},
["Scarica Tenebrosa"] = {
407292,
},
["Leave Vehicle Ping Summons [DNT]"] = {
407301,
},
["Esplosione Infusa"] = {
407302,
},
["Cosmetic - Void Elemental Spawn [DNT]"] = {
407305,
},
["Proiettile a Frammentazione"] = {
407316,
407317,
1224105,
1224132,
1224136,
1250020,
1326755,
1326859,
1326861,
1326893,
1326925,
1326951,
},
["Lucentezza di Zaralek"] = {
407319,
},
["[DNT] Pressure Plate Activated"] = {
407322,
},
["Polvere Lucente di Zaralek"] = {
407326,
},
["Polvere Stupefacente"] = {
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
["Urto del Magmagrinfia Giovane"] = {
407355,
},
["Aura Magmagrinfia Giovane"] = {
407356,
},
["Stasis [DNT]"] = {
407358,
},
["Esplosione di Magma"] = {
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
["S2-Portale della Terra 1-Apri"] = {
407361,
},
["S3-Portale del Fuoco 1-Apertura"] = {
407362,
},
["S3-Portale del Fuoco 2-Apertura"] = {
407363,
},
["Residuo Erratico"] = {
407364,
},
["S3-Portale del Fuoco 3-Apertura"] = {
407365,
},
["Servilismo"] = {
407366,
},
["[DNT] Debug Nelth Phase"] = {
407374,
},
["Kill Credit: Shield 1 [DNT]"] = {
407375,
},
["Conversazione con Voraxian"] = {
407376,
407384,
407386,
407387,
},
["Kill Credit: Shield 2 [DNT]"] = {
407377,
},
["Salto delle Fiamme"] = {
407381,
},
["Fine del Kosh'harg"] = {
407382,
},
["Salto della Terra"] = {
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
["Set: Vessillo del Diplomatico delle Onde"] = {
407401,
},
["Rituale Purificante"] = {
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
["Attrezzo per Estrazione dei Titani"] = {
407410,
},
["[DNT] Ping Kite Piece 004"] = {
407411,
},
["Scheda di Controllo Titanica"] = {
407418,
},
["Scossa Sismica Rotolante"] = {
407420,
},
["Disgregazione dei Macigni"] = {
407422,
},
["[DNT] 3 Current Bounces"] = {
407427,
},
["Frammento di Brace Instabile"] = {
407431,
},
["Attenuazione del Fuoco"] = {
407434,
},
["[DNT] 4 Current Bounces"] = {
407439,
},
["Anelli Vincolanti"] = {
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
["Frammento di Brace Temprata"] = {
407446,
},
["Honeypelt Hold Out Bait - Cosmetic"] = {
407447,
},
["Remove Visual [DNT]"] = {
407449,
},
["Raccolta Esca Odorosa"] = {
407451,
},
["[DNT] Award Credit 2"] = {
407454,
},
["[DNT] Ping Emberthal 5"] = {
407456,
},
["Q07a-Annullamento Nome Reliquia"] = {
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
["Orrori Spettrali"] = {
407469,
},
["Occhio della Mente"] = {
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
["Zaino Esplosivo"] = {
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
["Assalto del Cucciolo"] = {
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
["Sepoltura di Shikaar Caduto"] = {
407500,
},
["Campione di Bottino"] = {
407505,
407511,
411196,
411199,
},
["Disruption [DNT]"] = {
407506,
},
["Trasporto Campione di Minerale Strano"] = {
407510,
411213,
411214,
},
["Rilascio Botta di Calore"] = {
407512,
},
["Complete and Reset [DNT]"] = {
407513,
},
["Discesa Componente"] = {
407518,
407520,
407525,
407526,
},
["Trasporto Componente dei Titani"] = {
407519,
411176,
},
["Focus dell'Invocatore del Fuoco"] = {
407523,
407524,
407536,
},
["Dispiegamento Aliante"] = {
407527,
},
["Q05 - Finish Scenario - Kill Credit"] = {
407532,
},
["Party's Over [ DNT]"] = {
407533,
},
["Transizione Scenario - 2 - RTC"] = {
407534,
},
["Schieramento Genieri Goblin"] = {
407535,
407592,
},
["Esplosione dell'Invocatore del Fuoco"] = {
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
["Sfera Energetica Astrale"] = {
407562,
407564,
407576,
},
["Rivalità Potenziata"] = {
407563,
407567,
},
["[DNT] Mushrooms in Box Visual 7"] = {
407565,
},
["Impennata Fiammeggiante"] = {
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
["Fiamme Raggruppate"] = {
407589,
},
["[DNT]Scent Trail 1 Area Fill"] = {
407598,
},
["Struttura Forgiata nel Magma"] = {
407600,
},
["Finish Niffen Cave Dive Tutorial [DNT]"] = {
407603,
},
["Pressure Plate Niffen Cave Dive Tutorial Kill Credit [DNT]"] = {
407604,
},
["Convergenza d'Ombre"] = {
407605,
407611,
407640,
},
["Lava Schiumante"] = {
407606,
407607,
407609,
407622,
407629,
407633,
411825,
},
["Trasferimento Maligno"] = {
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
["Disattivazione di TUTTE le Cavalcature"] = {
407635,
421175,
421177,
1214501,
},
["Volo Libero"] = {
407638,
},
["[DNT] Drummer Cosmetic Aura"] = {
407639,
},
["Ira di Djaruun"] = {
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
["Prerogativa del Geniere"] = {
407651,
419639,
},
["Propagazione Spora"] = {
407659,
},
["[DNT] Myrrit Vehicle Test"] = {
407660,
},
["Phase 1 Detector"] = {
407661,
},
["Vittime del Mare"] = {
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
["Morte Apparente Permanente (Pozza di Sangue e Mosche)"] = {
407677,
},
["Infusione di Lava"] = {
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
["Parzialmente Evocato"] = {
407702,
},
["Pelle Ignea"] = {
407704,
407768,
407770,
},
["Protezione dall'Aberrus"] = {
407707,
},
["[DNT]Aurantia Guardian Summon"] = {
407709,
},
["[DNT]Aurantia Guardian Maintain Aura"] = {
407711,
},
["Trasporto Frammento del Pilastro"] = {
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
["Ombra Frammentata"] = {
407728,
407842,
},
["Caduta della Scheggia del Pilastro"] = {
407729,
408292,
},
["Caduta della Pietra dell'Altare"] = {
407730,
408189,
},
["Selezione Boss Djaradin"] = {
407732,
},
["Profum-o-Visione"] = {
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
["Leccamento Cristalli"] = {
407749,
},
["Selezione di Vakan per Energizzazione"] = {
407752,
},
["[DNT] Start rando convo"] = {
407753,
},
["Selezione di Gholna per Energizzazione"] = {
407759,
},
["Baleog Found credit [ DNT]"] = {
407761,
},
["Baleog Poked credit [DNT]"] = {
407762,
},
["Furia della Caldera"] = {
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
["Testa Ridente di Fyrakk"] = {
407785,
},
["Muro Magico"] = {
407789,
},
["Strazio d'Ombra"] = {
407790,
407793,
},
["Eccesso d'Ira Fiammeggiante"] = {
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
["Pupillo di Alexstrasza"] = {
407814,
},
["Baluardo Sciolto"] = {
407815,
407818,
},
["[DNT]Center Conduit Activate Visual"] = {
407824,
},
["Q06a-Zona 1 completata"] = {
407828,
},
["Q06a-Zona 2 completata"] = {
407829,
},
["Q06a-Punto 1-Ping Nemico"] = {
407833,
},
["Q06a-Punto 2-Ping Nemico"] = {
407834,
},
["(DNT) Start Conversation (Ebyssian Start)"] = {
407843,
},
["Wake up! [ DNT]"] = {
407844,
},
["Dedizione"] = {
407846,
},
["[DNT] Instant Cooldowns"] = {
407849,
},
["Ispirazione!"] = {
407850,
1264976,
},
["Channel: Carry Beastling [DNT]"] = {
407859,
},
["Macigno di Terra"] = {
407865,
407868,
},
["Programmare il Futuro"] = {
407866,
420358,
},
["Anacronismo"] = {
407869,
},
["Trascinamento dei Coboldi"] = {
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
["Fotocamera di Eric"] = {
407886,
407887,
407901,
},
["Rocce dei Drogbar"] = {
407895,
407896,
},
["[DNT]Effie Clues Kill Credit"] = {
407898,
},
["Pietre dei Drogbar"] = {
407903,
407904,
407907,
},
["[DEP]"] = {
407905,
},
["Consegna!"] = {
407908,
407910,
474768,
1256975,
1257007,
1257051,
1257060,
1257062,
},
["[DNT]Cancel Aurantia Guardian"] = {
407909,
},
["Vigore dei Drogbar"] = {
407913,
407914,
407939,
},
["Caos dei Coboldi"] = {
407916,
},
["Distruzione d'Ebano"] = {
407917,
408270,
408420,
},
["Blaise"] = {
407918,
},
["Realtà Frammentata"] = {
407919,
411575,
},
["Ambar"] = {
407921,
},
["Whelpling Shadowflame Crest Fragment Acquisition Kill Credit [DNT]"] = {
407922,
},
["Riflusso"] = {
407925,
1271740,
},
["Drospetto Azzurro"] = {
407926,
},
["[DNT] Kiln Tempering"] = {
407928,
},
["Drospetto di Smeraldo"] = {
407930,
},
["Annuna"] = {
407932,
414181,
},
["Drospetto Cremisi"] = {
407933,
},
["Drospetto Bronzeo"] = {
407935,
},
["(DNT) Kill Credit - Dragon Nests Cage Opened"] = {
407941,
},
["Enter Prototype (DNT)"] = {
407943,
},
["Lattughio"] = {
407946,
},
["Razzi d'Ombrofuoco"] = {
407949,
408011,
454750,
},
["Byrn"] = {
407955,
},
["Barra della Pozione"] = {
407970,
407971,
},
["Materiali Soffusi"] = {
407974,
},
["[DNT] Key in Mouth Visual"] = {
407976,
},
["Venti Necrotici"] = {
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
["Lava Bollente"] = {
407982,
},
["[DNT] Enable Sunder Shadow"] = {
407985,
},
["Krolusk Turbato"] = {
407987,
},
["Falena della Polvere Turbata"] = {
407997,
},
["Alaroccia Disturbato"] = {
407998,
},
["Statue Check [DNT]"] = {
407999,
},
["Schegge Contaminate"] = {
408000,
},
["Sassolini Contaminati"] = {
408001,
},
["Locus Tettonico"] = {
408002,
},
["Mutamento dell'Impeto"] = {
408004,
408005,
},
["Burning Eyes [DNT]"] = {
408012,
},
["Detonazione Razzo d'Ombrofuoco"] = {
408015,
},
["Burning Breath [DNT]"] = {
408016,
},
["Coleobellula di Giada"] = {
408023,
},
["Necrogelo"] = {
408026,
408029,
408038,
408044,
408051,
408084,
413605,
415448,
},
["Ser Stantley"] = {
408027,
},
["Aragoide Selvaggio"] = {
408032,
},
["[DNT]Final Aurantia Move Spell"] = {
408033,
},
["[DNT] Talking Head Conversation Step 2b"] = {
408037,
},
["Aragoide Divoratore"] = {
408039,
},
["[DNT] Talking Head Conversation Step 11"] = {
408040,
},
["[DNT] Talking Head Conversation Step 13"] = {
408041,
},
["Ombre Debilitanti"] = {
408042,
},
["Munto di Recente"] = {
408045,
},
["Guardingo Abissale"] = {
408048,
},
["Modifica: Razzi d'Ombrofuoco"] = {
408052,
},
["Q07b-Esca piazzata"] = {
408053,
},
["Posizionamento Esca Odorosa"] = {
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
["Djaradin al Lavoro"] = {
408060,
408159,
408178,
408179,
},
["[DNT] Update Interactions"] = {
408061,
420198,
420208,
420209,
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
["Guardingo Tartarabbia"] = {
408062,
},
["[DNT] Complete Treasure Mouse 2"] = {
408065,
},
["Pugno T.V.B."] = {
408067,
408231,
},
["[DNT] Complete Treasure Mouse 3"] = {
408068,
},
["[DNT] Complete Treasure Mouse 4"] = {
408069,
},
["Fervore del Mutaforma"] = {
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
["Coalescenza d'Ombrofuoco"] = {
408085,
},
["Presa della Chiave del Baule"] = {
408086,
},
["Parole Debilitanti"] = {
408087,
},
["Rango"] = {
408088,
},
["Sciame Debilitante"] = {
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
["Inizio Prova Rituale"] = {
408099,
},
["Miloh"] = {
408100,
},
["Aura Rotolante"] = {
408101,
},
["Amador"] = {
408108,
},
["Brul"] = {
408110,
},
["Entrata di Aberrus - Scena Conversazione RP 7"] = {
408111,
},
["Entrata di Aberrus - Scena Conversazione RP 8"] = {
408112,
},
["Entrata di Aberrus - Scena Conversazione RP 9"] = {
408113,
},
["[DNT] Inside Bubble Limiter"] = {
408114,
},
["Play Incense Music [DNT]"] = {
408115,
},
["Entrata di Aberrus - Scena Conversazione RP 10"] = {
408116,
},
["Giustizia Caotica"] = {
408123,
},
["Cancel Fixate [DNT]"] = {
408125,
},
["Arcano Caotico"] = {
408126,
},
["Rabbia del Drago Caotica"] = {
408127,
},
["Furia Caotica"] = {
408128,
},
["Jerrie"] = {
408130,
},
["Velo Infranto"] = {
408131,
410822,
},
["[DNT]Aura for POI Blob Condition A Bitter Pill to Swallow"] = {
408137,
},
["[DNT]Cancel Dead Swallow Aura"] = {
408138,
},
["Soffio Ammorbante Inceneritore"] = {
408139,
408140,
408141,
408177,
413596,
413616,
},
["Mostra Guadagno"] = {
408143,
},
["[DNT] Crystal Visual"] = {
408145,
466156,
},
["Fusione Infernale"] = {
408147,
},
["[DNT] Revert Tutorial status"] = {
408148,
},
["Diamanguscio"] = {
408150,
},
["Entrata di Aberrus - Scena Conversazione RP 11"] = {
408152,
},
["Ritrosia"] = {
408153,
},
["Entrata di Aberrus - Scena Conversazione RP 13"] = {
408154,
},
["07b - final credit"] = {
408155,
408156,
},
["Sbavaditale"] = {
408158,
},
["Scherzuccio"] = {
408161,
},
["Entrata di Aberrus - Scena Conversazione RP 14"] = {
408162,
},
["Rosaguscio"] = {
408163,
},
["Entrata di Aberrus - Scena Conversazione RP 15"] = {
408164,
},
["Brulee"] = {
408165,
},
["Entrata di Aberrus - Scena Conversazione RP 16"] = {
408166,
},
["[DNT] Snail Mount Speed 100"] = {
408168,
},
["Entrata di Aberrus - Scena Conversazione RP 17"] = {
408170,
},
["Crisi Esistenziale"] = {
408172,
},
["[DNT] Fight Credit"] = {
408175,
},
["[DNT] Cataloging Run Starting Point"] = {
408176,
},
["Bolla Sulfurea"] = {
408180,
},
["Q06a-Fermo Punto 3 Conversazione"] = {
408181,
},
["Eruzione Convergente"] = {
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
["Sassolini Turbati"] = {
408187,
},
["Trasporto Pietra Resiliente"] = {
408188,
408192,
408300,
408301,
},
["Elementale Adirato"] = {
408195,
408196,
408197,
},
["Rigenerazione dell'Altare"] = {
408198,
},
["Ping Clones [DNT]"] = {
408199,
},
["Entrata di Aberrus - Scena Conversazione RP 18"] = {
408205,
},
["Entrata di Aberrus - Scena Conversazione RP 19"] = {
408206,
},
["Entrata di Aberrus - Scena Conversazione RP 20"] = {
408207,
},
["Entrata di Aberrus - Scena Conversazione RP 21"] = {
408208,
},
["Entrata di Aberrus - Scena Conversazione RP 22"] = {
408209,
},
["Entrata di Aberrus - Scena Conversazione RP 23"] = {
408210,
},
["Entrata di Aberrus - Scena Conversazione RP 25"] = {
408211,
},
["Entrata di Aberrus - Scena Conversazione RP 26"] = {
408212,
},
["Entrata di Aberrus - Scena Conversazione RP 27"] = {
408213,
},
["Entrata di Aberrus - Scena Conversazione RP 28"] = {
408214,
},
["Distruzione Convergente"] = {
408216,
},
["Rimozione Danni Periodici"] = {
408217,
416134,
416136,
416675,
416706,
},
["Dracondoso Serpeggiante: Armatura Blu e Argento"] = {
408218,
},
["Dracondoso Serpeggiante: Armatura Giallo e Argento"] = {
408220,
},
["Dracondoso Serpeggiante: Pelo Bianco"] = {
408221,
},
["Dracondoso Serpeggiante: Corno Curvato sul Mento"] = {
408222,
},
["Dracondoso Serpeggiante: Gola Pinnata Piccola"] = {
408223,
},
["Globo Convergente"] = {
408224,
},
["10GFX_VoidCosmic_Shader"] = {
408232,
},
["Conferimento Pietra del Weyrn"] = {
408233,
410318,
410334,
410502,
410504,
410508,
410513,
},
["Attivazione Pietra del Weyrn"] = {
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
["Alaroccia Increspato"] = {
408251,
},
["Alaroccia Macchiato di Fuliggine"] = {
408252,
},
["Alaroccia Vorace"] = {
408253,
},
["Divoratore Alaroccia"] = {
408254,
},
["Demoni Dispotici"] = {
408256,
},
["Cartidis"] = {
408257,
411721,
411722,
},
["Elementi Dispotici"] = {
408259,
},
["Tecniche Dispotiche"] = {
408260,
},
["Bestie Dispotiche"] = {
408262,
},
["Skaarn"] = {
408264,
},
["Vipera delle Rupi di Giada"] = {
408265,
},
["Distruzione dell'Essenza"] = {
408268,
},
["Runa Sibilante"] = {
408271,
409654,
409659,
409660,
},
["Runa Vantus - Aberrus, il Crogiolo d'Ombra"] = {
408272,
409611,
410290,
410291,
},
["[DNT] Blue Crystal Visual"] = {
408274,
},
["Contratto - Niffen di Loamm"] = {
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
["Lega Adombrata"] = {
408282,
},
["Annichilitore Tagliente Adombrato"] = {
408283,
408711,
408753,
411024,
411594,
},
["[DNT] Water Bubble Channel Omni"] = {
408287,
},
["Fermaglio Adombrato"] = {
408288,
409669,
409671,
409672,
},
["[DNT] Spawn Cosmetic Aura"] = {
408293,
439188,
},
["Mescolatura..."] = {
408294,
},
["Anello di Salvataggio Resistente al Calore"] = {
408299,
},
["Paracadute di Riserva"] = {
408304,
409838,
},
["Acquapor"] = {
408308,
},
["Falena Centracuori"] = {
408311,
},
["Viscidone Cittadino"] = {
408313,
},
["Sottofalena"] = {
408314,
},
["Burning Ice Water Visual"] = {
408315,
},
["Bendaggio da Combattimento Infuso di Spore"] = {
408316,
},
["Falena a Goccia"] = {
408317,
},
["Mantello di Spore Ondeggiante"] = {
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
["Linea Temporale Sacra"] = {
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
["Brocchiero d'Impatto Adombrato"] = {
408326,
408392,
410227,
410228,
},
["Riavvolgimento della Buonanotte"] = {
408327,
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
["Ombre del Predatore"] = {
408340,
},
["Aura Abilità Rotolante"] = {
408346,
},
["[DNT] Marron sent home"] = {
408357,
},
["[DNT] Web Attachment"] = {
408366,
},
["Cuore Infernale"] = {
408367,
408370,
408372,
408373,
},
["Ira del Dragone del Gelo"] = {
408368,
},
["Camuffamento Odore Ritardato"] = {
408374,
},
["Rovina Esuberante"] = {
408377,
},
["Anteprima Cono di Fuoco"] = {
408378,
},
["In Posizione per il Rituale"] = {
408380,
},
["Coperto di Cristallo"] = {
408381,
},
["Missile del Rituale"] = {
408382,
},
["[DNT] Hellsteel Bunker Buster"] = {
408389,
408764,
408772,
408774,
},
["Statuetta del Potere Atteso"] = {
408397,
},
["Statuetta della Tempesta Crescente"] = {
408398,
},
["Cuordifuoco"] = {
408399,
408400,
408461,
},
["Cronotrasporto"] = {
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
["Traslazione Potenziante"] = {
408408,
},
["Piazzamento Pietrardente"] = {
408410,
},
["Accelerazione Arcana"] = {
408415,
},
["Rigenerazione Accelerata"] = {
408416,
},
["Ripristino Santuario"] = {
408417,
},
["Alert Security [DNT]"] = {
408418,
},
["Vento della Natura"] = {
408421,
},
["Nube di Brillantini"] = {
408445,
408463,
},
["Totem Curativo di Iskaara"] = {
408450,
408451,
},
["Marchio del Bersaglio"] = {
408452,
},
["Brillantini!"] = {
408460,
},
["[DNT] Glimmerfish Trigger Area"] = {
408465,
412007,
412008,
},
["Spostatore dei Niffen"] = {
408467,
},
["Predatore Rivelato"] = {
408468,
411344,
},
["Stato Onirico"] = {
408471,
424248,
450346,
},
["Scarica Erratica"] = {
408476,
},
["[DNT] Summon Yak Hide Stitcher"] = {
408489,
},
["Jump Forward [DNT]"] = {
408497,
},
["Fenmmrglte Mrrrglo"] = {
408499,
408502,
},
["[DNT] Summon Grummle Tanner"] = {
408500,
},
["Influenza"] = {
408503,
1228107,
},
["Totem di Minadoro"] = {
408512,
465080,
465101,
465182,
},
["[DNT] Water Float"] = {
408520,
},
["Guardiano Indomabile"] = {
408522,
},
["Chiamata all'Acqua"] = {
408526,
},
["Patroclosa Ending Ping [DNT]"] = {
408529,
},
["[DNT]General Trigger Periodic"] = {
408545,
},
["Fioritura Tenace"] = {
408546,
},
["Lucidatura Scheggiola"] = {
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
["[DNT]Stun"] = {
408566,
},
["[DNT] Add Vehicle"] = {
408569,
},
["Infusione Fiorente"] = {
408571,
},
["Anello di Salvataggio"] = {
408580,
408814,
409286,
413395,
},
["Punti Sfida"] = {
408590,
},
["Step 4 Combat Critical  (DNT)"] = {
408594,
},
["Combinazione Schegge di Dracotista"] = {
408595,
},
["Teletrasporto: Ombrofuoco Vivente"] = {
408596,
},
["Time of Day (DNT)"] = {
408597,
},
["Teletrasporto: Evoluzione dei Dracthyr"] = {
408598,
},
["Teletrasporto: Invasione degli Zaqali"] = {
408599,
},
["Teletrasporto: Rashok"] = {
408600,
},
["Teletrasporto: Zskarn"] = {
408601,
},
["Teletrasporto: Magmorax"] = {
408602,
},
["Teletrasporto: Neltharion"] = {
408603,
},
["Teletrasporto: Comandante delle Scaglie Sarkareth"] = {
408604,
},
["Detonazione della Fiamma Vivente"] = {
408605,
},
["10.1 Underground - Campaign - Ch 6 - Wrathion Seated COSMETIC (SMART)"] = {
408606,
},
["Globo di Sottoluce"] = {
408607,
408984,
},
["Scheggia di Cristallo Instabile"] = {
408609,
409002,
409003,
},
["[DNT] Spawn Booterang"] = {
408610,
},
["Squama di Fondovolo Robusto"] = {
408612,
},
["Partecipante alla Sfida"] = {
408615,
},
["10.1 Underground - Campaign - Ch 6 - Sabellian Seated COSMETIC (SMART)"] = {
408617,
},
["[DNT] Spawn Credit Trigger"] = {
408618,
411999,
},
["Ruggito Incandescente"] = {
408620,
408624,
},
["Spina di Vetraculeo Fratturata"] = {
408625,
408903,
},
["Venti della Vita"] = {
408626,
},
["Alaroccia Ignea"] = {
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
["Talismano di Magma Forgiato dai Drachi"] = {
408631,
409096,
},
["Controllo di Smeraldo"] = {
408632,
},
["Fenditure del Tempo"] = {
408633,
},
["Ritorno al Bacino"] = {
408634,
},
["-"] = {
408638,
},
["Brace Crepuscolare Vivace"] = {
408641,
408644,
409067,
},
["Aura Abilità di Spinta"] = {
408642,
},
["Riconciliatore"] = {
408645,
},
["(DNT) Stun, No Casting, No Fall Dmg"] = {
408646,
1312169,
},
["Alaroccia di Cobalto"] = {
408647,
},
["Alaroccia Coalescente"] = {
408648,
},
["Alaroccia d'Ombrofuoco"] = {
408649,
},
["Alaroccia Catalogato"] = {
408651,
},
["Ululato Infuocato"] = {
408652,
},
["Trasportamassi"] = {
408653,
},
["Alaroccia Sabbioso"] = {
408654,
},
["Bestia da Fiuto"] = {
408655,
},
["Sollevamento Peso di Roccia"] = {
408656,
},
["Q06a - Spot 3 - Despawn Clones"] = {
408657,
},
["Aura Abilità di Spostamento"] = {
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
["Braci Bruciacchianti"] = {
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
["Calefazione"] = {
408673,
408674,
},
["Guardia di Ferro"] = {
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
["Urto di Brul"] = {
408710,
},
["Fiamme Scisse"] = {
408712,
408713,
408714,
},
["Ombra Scheggiata"] = {
408715,
408716,
408717,
},
["[DNT] Open Treasure Chest"] = {
408722,
408733,
411563,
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
["Raccolta Carta"] = {
408735,
},
["Furia Ribollente"] = {
408737,
408757,
},
["Perché Saltare da Qui?"] = {
408739,
408741,
},
["Paradosso"] = {
408742,
413564,
414916,
417543,
417792,
},
["Assistente Archeologo"] = {
408745,
415914,
417676,
422161,
422694,
},
["Update Phases / Zone Auras - Nearby Units"] = {
408748,
},
["Grmmgldo Mrrrgle"] = {
408749,
},
["Potenziale Ribollente"] = {
408754,
},
["[DNT] Ignara Teleport to Kagni"] = {
408756,
},
["Volo Cremisi"] = {
408760,
},
["Sfinimento di Rubino"] = {
408761,
},
["Totem Vulcanico"] = {
408767,
408786,
1228141,
1228162,
1230340,
1242036,
1262041,
},
["Lampo d'Ispirazione"] = {
408770,
408773,
},
["Scorpioni di Caverna"] = {
408771,
408803,
408810,
},
["Scatto Innescante"] = {
408775,
},
["Interruzione Osservazione"] = {
408780,
},
["Q09/Q10 - Exit Clones - Event"] = {
408781,
},
["Ashkandur, Caduta della Fratellanza"] = {
408790,
408791,
},
["Scareloc Viz Aura [DNT]"] = {
408792,
},
["Spuntini per Lumache"] = {
408794,
},
["[DNT] Sarkareth's Oathbinder"] = {
408796,
},
["Lumache Ripiene!"] = {
408797,
415048,
},
["Impulso di Lava"] = {
408798,
408799,
},
["[DNT] Channel to Totem"] = {
408812,
},
["Djaruun, Pilastro della Fiamma degli Anziani"] = {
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
["Guida del Risciò"] = {
408827,
},
["[DNT] Near Spores"] = {
408829,
},
["Schianto nella Galleria"] = {
408830,
},
["[DNT] Summon Glowspore"] = {
408837,
},
["Nebbia del Mana di Mistie"] = {
408842,
},
["Cosmetico RP"] = {
408843,
},
["[DNT] Summon Drums"] = {
408844,
},
["[DNT] Spore Loc Kill Credit"] = {
408845,
},
["Q11 - Annullamento Incantesimi"] = {
408846,
},
["Polline Fungino"] = {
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
["Fede Assoluta"] = {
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
["Stazione di Raccolta"] = {
408867,
408868,
408943,
},
["Scansione..."] = {
408869,
},
["Voraxian Ping (DNT)"] = {
408870,
},
["[DNT] Aberrus - Sound Reducer - Sconce/Tank Volume Reduction"] = {
408871,
},
["Potenziamento Stimolante"] = {
408872,
},
["Missioni Mondiali della Caverna di Zaralek"] = {
408876,
},
["Campione di Tessuto"] = {
408886,
},
["Fiamma Concussiva"] = {
408901,
408904,
},
["[DNT] Drums Visual"] = {
408902,
},
["[DNT] Cast Summon Drums"] = {
408905,
},
["Guida della Diligenza di Messer Ombra"] = {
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
["Esca di Magma Anziana"] = {
408912,
408913,
408919,
},
["[DNT] Spore Loc Found"] = {
408914,
},
["Esca di Magma"] = {
408915,
},
["[DNT] Power Stack Test + Credit Tracker"] = {
408922,
},
["Fiamme Gemelle"] = {
408923,
408927,
409647,
409648,
},
["[DNT] Reverse Cast Ride Seat 1 - Wrathion"] = {
408925,
},
["Fiamme Corrotte"] = {
408929,
408931,
408933,
470226,
1216950,
1257542,
},
["Fiamme Inceneritrici"] = {
408930,
408932,
408934,
},
["[DNT] Random Event Cooldown"] = {
408935,
},
["Recupero del Custode della Terra"] = {
408937,
},
["Rapidità Misurata di Garram"] = {
408938,
},
["[DNT] Reverse Cast Ride Seat 1 - Sabellian"] = {
408941,
},
["Scansione Completa"] = {
408942,
},
["Enter Prototype 02 (DNT)"] = {
408945,
},
["Soffio Purificante"] = {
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
["Raccolta Candela"] = {
408963,
408965,
425110,
428568,
},
["Ispirazione Meravigliosa di Fanilla"] = {
408964,
},
["Sabellian Ch2 evento ponte al Ch3"] = {
408968,
},
["Dardo di Drago"] = {
408970,
},
["Q09 - Market Event"] = {
408974,
},
["Dracondoso del Gladiatore d'Ossidiana"] = {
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
["Armonia di Sottoluce"] = {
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
["Sbobba Infetta"] = {
409018,
409042,
},
["Terremoto Dissotterrato"] = {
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
["Emersione dei Niffen"] = {
409029,
},
["Immersione dei Niffen"] = {
409031,
},
["Lumaca da Guerra Malvagia"] = {
409032,
409034,
},
["[DNT]Worldstate checker"] = {
409033,
},
["Fiuto del Pericolo"] = {
409035,
},
["Dardo Dislocante"] = {
409036,
409037,
410737,
410776,
},
["Massa Coagulata"] = {
409041,
410357,
410360,
410361,
},
["Threat Ping [DNT]"] = {
409043,
1283315,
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
["Salvataggio di Irathion"] = {
409049,
},
["Q06a - Rescue Wrathion"] = {
409050,
},
["Aura di Utilizzo Veicolo"] = {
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
["Lava Colante"] = {
409058,
},
["[DNT] Invisibility Channel"] = {
409072,
},
["Preziosi dei Niffen di Loamm"] = {
409074,
},
["Fluidità del Crepuscolo"] = {
409077,
},
["[DNT] Whelp - Race - Black - Start - 001"] = {
409083,
},
["[DNT] Hold Up Shovel"] = {
409085,
},
["Calda Gratitudine del Signore della Fornace"] = {
409087,
},
["Q06a - Skip Ending RP"] = {
409088,
},
["Maestria: Imposizione della Luce"] = {
409089,
},
["Dissolvenza +/- (Fino alla Cancellazione)"] = {
409090,
461977,
},
["Ricordo dei Vincoli Ristabiliti"] = {
409092,
},
["Evocazioni Cristalline"] = {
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
["Candela Bruciante"] = {
409119,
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
["[DNT] Summon Muster"] = {
409122,
},
["[DNT] Cast Summon Muster"] = {
409124,
},
["Bussola dell'Esploratore Onorario"] = {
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
["Generosità Nobiliare di Rossmar"] = {
409136,
},
["Q06a - Player Opening Invis"] = {
409137,
},
["Pestilenza Selvaggia"] = {
409139,
409183,
},
["[DNT] Cancel Stun"] = {
409141,
},
["Play RTC: 10.1 - Campaign - C2 - RTC A (YGR) [DNT] - PH"] = {
409146,
},
["Mezziguanti da Scavo dei Niffen"] = {
409147,
},
["Play RTC: 10.1 - Campaign - C2 - RTC B (YGR) [DNT] - PH"] = {
409148,
},
["Prova Alex"] = {
409155,
},
["[DNT]Golem Clickable"] = {
409156,
},
["Q05 - Abandon Spell"] = {
409159,
},
["Dolcetti di Ritrosia"] = {
409167,
409176,
409181,
},
["Dolcetti per Scherzuccio"] = {
409168,
409203,
409204,
},
["Niffen Diggin' Mits [DNT]"] = {
409169,
},
["Dolcetti di Brulee"] = {
409171,
409200,
409201,
},
["Dolcetti per Roggy"] = {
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
["Iperattività Elementale"] = {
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
["Ping Lumaca"] = {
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
["Dardo Azzurro"] = {
409216,
},
["Prestanza Azzurra"] = {
409217,
},
["Dono dei Ricordi Antichi"] = {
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
["Telaio di Recupero per Guanti"] = {
409224,
},
["Ch04 - Everyone Go [DNT]"] = {
409225,
},
["Potere Prosciugante"] = {
409226,
},
["Cosmetic - Defender Spawn [DNT]"] = {
409227,
},
["Guida di Shalasar - Globi"] = {
409229,
},
["Impostazione Missione"] = {
409236,
1234872,
},
["[DNT] Near Deephollow Lake"] = {
409237,
},
["Recupero Testa"] = {
409244,
414972,
414980,
414981,
},
["Rilascio Testa"] = {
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
["Esca per Magmagrinfia"] = {
409257,
409265,
409269,
409296,
},
["Detonazione dello Sterminio"] = {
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
["Recupero Sfera"] = {
409264,
},
["Granuli di Possibilità"] = {
409267,
409274,
419934,
419954,
},
["Spine della Terra Squarcianti"] = {
409283,
409287,
409288,
409297,
409590,
410903,
},
["Ricercatori Sotto Attacco"] = {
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
["Ricarica Vigore"] = {
409295,
409302,
},
["Entrata di Aberrus - Scena Conversazione RP 12"] = {
409300,
},
["Rilascio Sfera"] = {
409301,
},
["Sphere Respawn Trigger[DNT]"] = {
409303,
},
["[DNT] Zaralek Cavern - Ambience Controller for Loamm"] = {
409305,
},
["Becco Fiammeggiante"] = {
409307,
},
["Esca per Fondovolo"] = {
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
["Spianaterra"] = {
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
["Modalità d'Osservazione"] = {
409319,
},
["Rilascio Braccio"] = {
409321,
},
["Recupero Braccio"] = {
409322,
},
["Arm Respawn Trigger[DNT]"] = {
409323,
},
["[DNT] Smelly Location Agrul Dig"] = {
409327,
},
["Ombrofuoco Instabile"] = {
409328,
},
["Pelle Reattiva"] = {
409329,
410256,
},
["Infuso di Natura"] = {
409332,
409334,
409384,
},
["Infuso d'Arcano"] = {
409338,
409339,
410678,
472965,
1226638,
1244355,
1245322,
},
["Infuso d'Ombra"] = {
409340,
409341,
410653,
},
["Infuso di Sacro"] = {
409342,
409343,
410680,
},
["Scareloc Spawn Viz [DNT]"] = {
409345,
},
["Tenacia del Fondovolo"] = {
409347,
},
["Reimpostazione Posizione"] = {
409350,
},
["Occhiali di Stoffa del Combattente d'Ossidiana"] = {
409351,
},
["Occhiali di Cuoio del Combattente d'Ossidiana"] = {
409353,
},
["Acquamaree"] = {
409354,
462424,
462425,
},
["Occhiali di Maglia del Combattente d'Ossidiana"] = {
409355,
},
["Occhiali a Piastre del Combattente d'Ossidiana"] = {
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
["Ripristinata"] = {
409369,
},
["Pronto a Sudare"] = {
409370,
},
["Controllo del Bordo"] = {
409371,
409586,
409588,
},
["Distruzione Terra"] = {
409373,
409415,
},
["Terra Collassante"] = {
409377,
},
["Ombra e Fiamma"] = {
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
["Sollevamento Pesi"] = {
409389,
431718,
},
["Pioggia Rigonfia"] = {
409391,
},
["Push Conversation [DNT]"] = {
409392,
},
["Pacca Sismica"] = {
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
["Frenesia Alimentata da Caramelle Dure"] = {
409410,
},
["Searching Through Myrrit Treasure (DNT)"] = {
409419,
409421,
409426,
},
["Searching Through Bag - Crystal Drop (DNT)"] = {
409425,
},
["Stella Silente"] = {
409434,
409600,
410762,
},
["Icore Rovente"] = {
409437,
},
["La Voce Chiama"] = {
409442,
},
["Voce della Stella Silente"] = {
409443,
411780,
},
["Frantumazione Piroclastica"] = {
409445,
},
["Inside Tank [DNT]"] = {
409446,
},
["Potere Oltre l'Immaginazione"] = {
409447,
},
["Usurpato dall'Aldilà"] = {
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
["Difese Rinforzate"] = {
409462,
},
["Spirito Maledetto"] = {
409465,
},
["DNT - Loamm Niffen - Rank 19 Unlock Quest"] = {
409466,
},
["Spirito Avvelenato"] = {
409470,
},
["Elmi di Draco"] = {
409471,
},
["Spirito Malato"] = {
409472,
},
["Epurazione di Lava"] = {
409473,
409474,
409476,
},
["Anima Afflitta"] = {
409475,
409489,
1306913,
},
["Parola Ispirata"] = {
409479,
},
["Convo [DNT]"] = {
409484,
409485,
447147,
447163,
},
["Fregio dei Niffen di Loamm"] = {
409490,
409643,
411580,
425591,
},
["Cosmetic - Sleep Zzz - Very Small Zs - Snail"] = {
409491,
},
["Grido Afflitto"] = {
409492,
},
["Dissipazione del Vuoto"] = {
409496,
409505,
},
["[DNT] Spellvis for Ruby Observer"] = {
409497,
},
["[DNT] Spellvis for Hood"] = {
409500,
},
["Braci di Fiammoscura"] = {
409502,
421622,
},
["[DNT] Spellvis for Shoulders"] = {
409506,
},
["[DNT] Aura: Combat Phase"] = {
409508,
409556,
},
["Posizionamento Candela"] = {
409509,
409548,
1289934,
},
["Utilizzo Dueruote"] = {
409511,
409795,
},
["Accesso al Reliquiario"] = {
409513,
},
["[DNT]Incense Herbs Aura"] = {
409514,
},
["Trasporto Parti di Pauraloc"] = {
409518,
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
["Tamburi di Scaglie Lucide"] = {
409555,
},
["Tamburi Vincolati di Pelle"] = {
409557,
},
["Massacro Devastante"] = {
409558,
414075,
},
["Ferita Temporale"] = {
409560,
409722,
409992,
409993,
409994,
},
["Boulder Visual"] = {
409577,
},
["Blocco Annullamento Precaricamento"] = {
409591,
},
["Raggio dell'Elementale del Fuoco"] = {
409594,
410331,
410339,
410343,
},
["Facciata Sgretolante"] = {
409595,
409596,
409597,
409598,
},
["Set: Completo da Laboratorio Decorato dei Draghi Neri"] = {
409603,
},
["Squarcio d'Anima"] = {
409604,
},
["Razzia d'Anime"] = {
409605,
409836,
},
["Squartatore d'Anime"] = {
409606,
},
["Teletrasporto: Azmerloth"] = {
409609,
},
["Teletrasporto: Bacino del Forte di Tyr"] = {
409610,
},
["Runa Vantus - Eco di Neltharion"] = {
409617,
409618,
411490,
411491,
411536,
411537,
},
["Runa Vantus - Kaztara, l'Infernale"] = {
409619,
409620,
411469,
411470,
411471,
411507,
411513,
},
["Runa Vantus - Elementale d'Ombrofuoco"] = {
409621,
409622,
411476,
411477,
411514,
411515,
},
["Runa Vantus - Gli Esperimenti Dimenticati"] = {
409623,
409624,
411478,
411479,
411516,
411517,
},
["Runa Vantus - Invasione degli Zaqali"] = {
409625,
409626,
411480,
411481,
411523,
411526,
},
["Runa Vantus - Rashok"] = {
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
["Esalazione Polverizzante"] = {
409633,
409634,
409635,
409642,
409667,
409875,
417484,
},
["Runa Vantus - Il Sovrintendente Vigile, Zskarn"] = {
409637,
409638,
411486,
411487,
411530,
411532,
},
["Runa Vantus - Magmorax"] = {
409639,
409640,
411488,
411489,
411534,
411535,
},
["Runa Vantus - Comandante delle Scaglie Sarkareth"] = {
409641,
409644,
411492,
411493,
411538,
411539,
},
["Fuochi di Vile"] = {
409645,
},
["Compensazione della Spedizione"] = {
409646,
},
["In fermentazione..."] = {
409650,
438979,
},
["Braci di Fuocombroso"] = {
409652,
},
["Sintonizzazione Tracciatore Oggetto"] = {
409653,
},
["Sintonizzazione Oggetto Attizzatoio"] = {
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
["Modalità Veggenza"] = {
409668,
431142,
},
["Ruggito del Drago Nero"] = {
409670,
409673,
409674,
},
["Cronoguardia"] = {
409676,
409678,
},
["Infusione Sacra"] = {
409681,
414214,
},
["Essenza del Gelo"] = {
409684,
},
["Congelamento d'Ombra"] = {
409685,
411579,
},
["Incantamento di Gelo"] = {
409686,
},
["Essenza dell'Ombra"] = {
409688,
},
["Incantamento d'Ombra"] = {
409690,
},
["Stratega Paziente"] = {
409692,
409729,
},
["Potenziamento Fuso"] = {
409696,
},
["[DNT]Incense Crystals"] = {
409700,
},
["[DNT]Incense Crystals Aura"] = {
409702,
},
["Soffio di Fuoco del Terrore"] = {
409703,
409704,
},
["Ping di Minaccia"] = {
409705,
},
["Furia di Ruvaraad"] = {
409708,
},
["Fire Cast [DNT]"] = {
409709,
},
["Tracker Ricompensa settimanale Ricercatori sotto attacco Tier 4"] = {
409710,
},
["Earth Cast [DNT]"] = {
409712,
},
["Tracker Ricompensa settimanale Ricercatori sotto attacco Tier 3"] = {
409714,
},
["Tracker Ricompensa settimanale Ricercatori sotto attacco Tier 2"] = {
409715,
},
["Tracker Ricompensa settimanale Ricercatori sotto attacco Tier 1"] = {
409716,
},
["Q09 - End Drogboxer Sparring"] = {
409717,
},
["[DNT] Spell Fizzle"] = {
409718,
},
["Aura di Minaccia"] = {
409719,
},
["[DNT] Enchant Hat"] = {
409720,
},
["Incanto della Libertà"] = {
409721,
},
["Sicurezza Magica del Vendipolvere"] = {
409723,
},
["Rito di Ruvaraad"] = {
409725,
},
["Evocazione: Fondovolo Elusivo"] = {
409726,
},
["Evocazione: Pietrartigli Elusivo"] = {
409727,
},
["Evocazione: Fendipietra di Scaglie Cristalline Elusivo"] = {
409728,
},
["Evocazione: Vipera Elusiva"] = {
409730,
409740,
},
["[DNT] Defender Aura"] = {
409732,
},
["Evocazione: Zannalava Elusivo"] = {
409733,
},
["Evocazione: Cobra del Magma Elusivo"] = {
409734,
},
["Difensore Bracithal"] = {
409735,
412541,
},
["Evocazione: Fondopasso Elusivo"] = {
409736,
},
["Evocazione: Fondopasso Colossale Elusivo"] = {
409739,
},
["Evocazione: Zannascisto Elusivo"] = {
409741,
},
["Evocazione: Zolfopasso Elusivo"] = {
409742,
},
["Evocazione: Zolfopasso Colossale Elusivo"] = {
409743,
},
["Parola d'Ombra: Perfidia"] = {
409746,
},
["Attacco Frenetico"] = {
409756,
},
["Attacco Frantumante"] = {
409757,
},
["Utilizzo Girocottero a Ricerca"] = {
409764,
409770,
},
["Infermità"] = {
409765,
458036,
458219,
},
["[DNT] Agrul Dig"] = {
409767,
},
["[DNT] Wearing Glasses"] = {
409771,
},
["Tempra Glaciale"] = {
409772,
411551,
},
["[DNT] Throw Seeds"] = {
409773,
},
["Frammenti d'Ossidiana"] = {
409776,
},
["[DNT] Book Visual"] = {
409777,
},
["[DNT] Hold Magnifying Glass"] = {
409790,
},
["Forza Vulcanica"] = {
409833,
},
["Istinti Maliziosi"] = {
409835,
},
["Corredo da Bendaggio Medico"] = {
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
["Schegge Fiammeggianti"] = {
409848,
},
["Campogelo"] = {
409850,
413440,
440747,
440759,
455090,
},
["Recriminazione"] = {
409877,
},
["Creazioni Polverizzanti"] = {
409879,
409882,
409883,
409884,
},
["Dispersione Litica"] = {
409881,
409969,
},
["Urto Squarciante"] = {
409885,
},
["[DNT] Smell-o-vision"] = {
409886,
},
["[DNT] Teleport for Vault failsafe 2"] = {
409887,
},
["Ingegno Puzzolente di Scridorsa"] = {
409888,
},
["Brace d'Ombrofuoco Fiammeggiante"] = {
409891,
},
["Raccolta d'Essenza"] = {
409896,
},
["Personaggio"] = {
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
["Acchiappacose"] = {
409912,
409926,
434664,
},
["Corredo da Bendaggio Medico - Primo Soccorso"] = {
409915,
},
["Attacco Stordente"] = {
409921,
},
["Perforazione Dimensionale"] = {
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
["Furia della Fiamma"] = {
409964,
},
["[DNT] Neltharion Stats"] = {
409970,
},
["Rabbia dell'Inferno"] = {
409973,
409975,
409980,
},
["Cavalcata verso Tal'gurub"] = {
409982,
409985,
409986,
413838,
},
["Vittoria Simbolica"] = {
409987,
457062,
457167,
},
["Abbandono Personaggio"] = {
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
["Infusione di Zannaspiritica"] = {
410007,
},
["Passione per i Viaggi di Skarabocc"] = {
410017,
},
["Frattura Primordiale"] = {
410018,
},
["Rapidità Naturale"] = {
410022,
},
["Incantamento Ombrale"] = {
410024,
411708,
},
["Replica"] = {
410026,
411659,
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
["Sfogo d'Ombrofuoco"] = {
410070,
},
["Sentiero del Filibustiere"] = {
410071,
},
["Energia dell'Ombrofuoco"] = {
410073,
410075,
410077,
410084,
},
["Sentiero del Marciume Putrescente"] = {
410074,
},
["Sentiero del Custode della Terra"] = {
410078,
},
["Sentiero del Dominio del Vento"] = {
410080,
},
["Vitalità di Zannaspiritica"] = {
410082,
},
["Dissonanza del Vuoto"] = {
410087,
410088,
},
["Tamburo di Dinn"] = {
410127,
},
["Bevanda dei Drogbar"] = {
410128,
},
["Mezzanotte alla Fiera"] = {
410129,
},
["Tom"] = {
410130,
},
["Carriola dei Ricercatori"] = {
410132,
},
["Lancio Tazza"] = {
410133,
},
["Protezione della Linea Temporale"] = {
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
["Stufato Ardente di Fiary"] = {
410135,
},
["Scaglia di Drago Perduta"] = {
410137,
410148,
},
["Avanzata Devastante"] = {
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
["Spirito d'Ombrofuoco"] = {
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
["Rituale Fuso"] = {
410172,
410177,
410178,
411205,
412264,
412287,
},
["Collasso Incombente"] = {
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
["Fuga dalla Caverna"] = {
410184,
},
["Eject Player [DNT]"] = {
410185,
},
["Cappello a Cilindro Strano"] = {
410186,
410192,
},
["[DNT] Oathbinder"] = {
410197,
},
["Raggio dell'Elementale del Ghiaccio"] = {
410198,
410337,
410340,
410341,
},
["Raggio Elementale della Terra"] = {
410203,
410329,
410330,
410336,
},
["Raggio Elementale dell'Aria"] = {
410204,
410335,
410338,
410342,
},
["Buono del Tempo Condiviso di Scintillogg"] = {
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
["Amico di Scavo di Myrrit"] = {
410214,
},
["Burrow with Player [DNT]"] = {
410215,
},
["Tenacia Terrestre"] = {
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
["Immolazione Adombrata"] = {
410226,
},
["Brocchiero d'Impatto d'Inferacciaio"] = {
410229,
455213,
},
["Crema di Ponzo"] = {
410242,
410281,
},
["Mente Infranta"] = {
410246,
410833,
410878,
},
["Maestro Pastore"] = {
410248,
410259,
},
["Barriera Radiosa"] = {
410249,
414493,
415828,
1248847,
1248865,
1249595,
1261023,
},
["Fato Pericoloso"] = {
410253,
439606,
},
["Rinfresco Agonizzante"] = {
410267,
468484,
},
["[DNT] Spellvis for Spectral State"] = {
410268,
},
["Manichino di Anatra Gigantesca"] = {
410269,
},
["Vuoto Rampicante"] = {
410270,
410271,
1257597,
1257599,
1257602,
1257604,
1257610,
},
["Evocazione: Aiutante Drogbar"] = {
410273,
410274,
410282,
410283,
},
["Grumo di Carne"] = {
410277,
410279,
410286,
1257612,
1257616,
1257720,
},
["Topo Annusante"] = {
410280,
},
["Per le Corna"] = {
410284,
},
["Chela Schioccante"] = {
410288,
465735,
},
["Costruisci"] = {
410293,
},
["Catene da Spinta"] = {
410299,
},
["Canalizzazione Alfa"] = {
410300,
410826,
},
["Armatura Forgiata nel Sangue"] = {
410301,
410305,
},
["Carico di Cristallo"] = {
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
["Guardiamagica"] = {
410320,
},
["Globo di Scaglialuce Appiccicosa"] = {
410322,
410323,
},
["Scaglialuce Appiccicosa"] = {
410324,
},
["Trasporto Piccolo Murloc"] = {
410325,
410378,
410384,
410744,
410796,
},
["[DNT] Personal Aura B"] = {
410326,
},
["Accelerazione della Linea Temporale"] = {
410327,
410332,
410394,
414496,
414600,
},
["Lancio Piccolo Murloc"] = {
410328,
410381,
410387,
410746,
410794,
410797,
410799,
},
["Bava Profonda"] = {
410333,
},
["Guadagni"] = {
410345,
},
["Rifiuto della Linea Temporale"] = {
410349,
410356,
410359,
413976,
},
["Mazzata Fiammeggiante"] = {
410351,
410353,
410365,
410369,
410371,
},
["Allungamento del Tempo"] = {
410352,
410355,
413924,
414356,
},
["Sintonia Selvatica"] = {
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
["Dono della Linea Temporale"] = {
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
["Area di Riposo"] = {
410499,
},
["Despawn All Personal Phases [DNT]"] = {
410505,
},
["Contusione Catastrofica"] = {
410506,
410516,
410535,
410540,
},
["Calore Esplosivo"] = {
410509,
451812,
},
["In Personal Phase (Waiting for Clean Up) [DNT]"] = {
410512,
},
["[DNT] Time Traps Stalker - Manage Despawn Aura"] = {
410514,
},
["Bacchetta di Fuoco"] = {
410519,
},
["Start Dig: Puzzle 07 [DNT]"] = {
410523,
410525,
410974,
410976,
},
["Fumi Fungini Infetti"] = {
410533,
},
["Braci Cadenti"] = {
410537,
410538,
410539,
421328,
421329,
421332,
421333,
421334,
427252,
1264562,
1264563,
},
["Introduzione di Kaztara"] = {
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
["Ricettacolo dell'Essenza"] = {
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
["Sacca di Lava Fusa"] = {
410610,
},
["Terminazione dell'Esistenza"] = {
410611,
410625,
},
["Indicatore Fumi Basici"] = {
410612,
},
["Indicatore Fumi Acidi"] = {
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
["Essenza di Galakrond"] = {
410622,
410624,
},
["[DNT] P2 Energy Color"] = {
410623,
},
["Slancio in Avanti sulla Barra delle Azioni"] = {
410627,
},
["Salita in Alto sulla Barra delle Azioni"] = {
410630,
},
["Impeto Turbinante sulla Barra delle Azioni"] = {
410632,
},
["Serratura Temporale Bronzea sulla Barra delle Azioni"] = {
410633,
},
["Blocco Aereo sulla Barra delle Azioni"] = {
410634,
},
["Frattura Temporale"] = {
410635,
},
["Incantesimi del Volo Draconico sulla Barra delle Azioni"] = {
410637,
},
["Provvidenza Radiosa"] = {
410638,
},
["Send prompt success [DNT]"] = {
410645,
},
["Send wrong prompt [DNT]"] = {
410646,
},
["Quanti Brillantini!"] = {
410652,
},
["Artigli Azzurri"] = {
410655,
},
["[DNT] P1 Energy Controller"] = {
410663,
},
["[DNT] P3 Energy Controller"] = {
410666,
},
["C'è Posta per Te!"] = {
410669,
},
["Maintain Aura: Newsy [DNT]"] = {
410670,
},
["[DNT] P1 Energy Color"] = {
410672,
},
["Tessitore di Fulmini"] = {
410673,
},
["Distruzione del Ricettacolo"] = {
410682,
},
["Bocciolo Simbiotico"] = {
410685,
410686,
},
["Prolungamento Vitale"] = {
410687,
},
["Condotto Frantumato"] = {
410690,
410883,
410889,
},
["Trepidazione Bruciante"] = {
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
["Evocazione: Anomalia del Flusso Temporale"] = {
410702,
},
["Generic - Cancel Private Conversations"] = {
410707,
},
["Fusione Incandescente"] = {
410713,
410734,
},
["Light Powered Right [DNT]"] = {
410716,
},
["Black Dragon Ready Spell Cosmetic"] = {
410723,
},
["Indicatore della Scorta"] = {
410727,
},
["Canalizzazione Beta"] = {
410733,
410824,
},
["Attacco Murloc"] = {
410735,
},
["Light Powered Left [DNT]"] = {
410736,
},
["Azzeramento Indicatori"] = {
410739,
},
["Cucciolo Rinnovato"] = {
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
["Azzeramento Totale"] = {
410772,
},
["Sfere Zen"] = {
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
["Congelamento Temporale"] = {
410783,
},
["Assalto Echeggiante"] = {
410784,
},
["Forza Trasporto Piccolo Murloc"] = {
410785,
410798,
},
["[DNT] Ignore Terrain Phase"] = {
410786,
},
["Geomanzia"] = {
410787,
},
["Profumato di Dolce"] = {
410788,
},
["Tremori della Terra"] = {
410792,
411152,
},
["Indicatore Bersaglio Murloc"] = {
410795,
},
["Puzzo Caotico"] = {
410800,
},
["Cancelli della Guarnigione"] = {
410801,
},
["[DNT] Garrison Defender Aura"] = {
410802,
},
["Egg Visual"] = {
410810,
},
["Lancio Uovo Gigante"] = {
410811,
410818,
},
["Dardo Temporale"] = {
410819,
},
["Canalizzazione Omega"] = {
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
["Movimento Uovo"] = {
410852,
},
["[DNT] Ollie cast visual"] = {
410866,
},
["Manto di Fiammoscura"] = {
410871,
},
["Cosmetic - Sleep Zzz - Canceled Upon Combat [DNT]"] = {
410874,
420385,
},
["Assalto Dislocante"] = {
410875,
410890,
},
["Ebyssian Transform: Dragon -> Visage - NO ROAR VERSION [DNT]"] = {
410877,
},
["Brivido Persistente"] = {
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
["Globo dell'Infinito"] = {
410904,
410905,
410906,
410907,
417403,
},
["Nova dell'Infinito"] = {
410908,
},
["Soldato Dislocato nel Tempo"] = {
410911,
},
["[DNT] Geyser"] = {
410916,
410938,
},
["Mucchio di Pesce"] = {
410919,
430335,
},
["P.U., Puzzolente"] = {
410930,
410932,
},
["Chela Schioccante Vibrante"] = {
410931,
},
["Pelle Melmosa"] = {
410933,
410936,
},
["Traslazione Eterea"] = {
410939,
410941,
},
["Pietra dell'Anima di Dama Ombra"] = {
410940,
411286,
412234,
413964,
413965,
},
["Invocazione della Saggezza di Senegos"] = {
410944,
},
["[DNT]Golem Dragonfire Power"] = {
410945,
},
["[DNT]Golem Power Bar Color"] = {
410946,
},
["Grimorio di Dama Ombra"] = {
410952,
},
["Cuore Vulcanico"] = {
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
["Totem di Prova del Gufoide"] = {
410961,
},
["10.1.5 Warlock Expansion - Madam Shadow Teleport [DNT]"] = {
410963,
},
["Battito del Cuore Vulcanico"] = {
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
["Entrata dell'Aberrus - Scena Conversazione RP 4"] = {
410990,
},
["Principe delle Nubi Effetto Grafico"] = {
410991,
},
["Dissoluzione Vento"] = {
410992,
},
["Turbine Turbolento"] = {
410993,
},
["Esplosione Pressurizzata"] = {
410999,
},
["Guardia della Nube"] = {
411000,
},
["Bomba Ciclonica"] = {
411004,
411005,
},
["Aggiunta Modificatore Chiave del Potere: Intrappolamento"] = {
411013,
},
["Aggiunta Modificatore Chiave del Potere: Afflizione"] = {
411014,
},
["Aggiunta Modificatore Chiave del Potere: Incorporeità"] = {
411015,
},
["Stella dal Cielo"] = {
411016,
},
["Introduzione Magma di Kaztara"] = {
411020,
},
["[DNT] Door"] = {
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
["[DNT] Verify Solution"] = {
411031,
},
["[DNT] Check GUIDS"] = {
411035,
},
["Sfera di Speranza"] = {
411036,
},
["[DNT] Eject Self"] = {
411037,
},
["Sfera di Disperazione"] = {
411038,
},
["Campo di Soffusione: Gelo Intenso"] = {
411039,
},
["[DNT] Language Immunity"] = {
411040,
},
["Oro Pesante"] = {
411045,
},
["Portale: Uldum"] = {
411046,
},
["Portale: Maleterre"] = {
411048,
},
["Portale: Baia di Tiragarde"] = {
411052,
462565,
},
["Prova Camera Stagna - Annullamento/Scarico"] = {
411053,
},
["Prova Camera Stagna - Precaricamento"] = {
411054,
},
["Prova Camera Stagna - Trasferimento"] = {
411056,
},
["[DNT] Sweetly Scented"] = {
411058,
},
["Portale: Nazmir"] = {
411059,
},
["Nuovo Tonico Antifiuto dei Niffen"] = {
411060,
},
["Viz Aura [DNT]"] = {
411061,
411175,
411202,
411206,
411208,
},
["[DNT] Chaotic Stench"] = {
411062,
},
["[DNT] Summon Buried Wealth"] = {
411064,
},
["[DNT] Overwhelming Odor"] = {
411066,
},
["[DNT] Bell Toll - Ping"] = {
411072,
},
["Cancel Auras [DNT]"] = {
411074,
411358,
411699,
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
["Teletrasporto: Azeranima"] = {
411080,
},
["Presenza di Malygos"] = {
411081,
411089,
},
["Aura Introduttiva Fase 2"] = {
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
["Manufatto Davvero Pesante"] = {
411087,
411088,
},
["DNT - Valdrakken Accord - Rank 26 - Winding Slitherdrake Armor Fixup"] = {
411090,
},
["Guardia Curativa del Piccolo Murloc"] = {
411095,
},
["Rilascio Manufatto"] = {
411096,
},
["Sacerdote Sacro Set di Classe 10.1 2 Pezzi"] = {
411097,
},
["Assalti dello Spirito della Tempesta"] = {
411098,
1250725,
},
["[DNT] Warnings"] = {
411099,
416228,
417363,
418428,
},
["Schegge di Manufatti"] = {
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
["Lingua Indigena"] = {
411108,
},
["[DNT] Levitating Prototype"] = {
411109,
},
["Notizy"] = {
411110,
},
["Rilascio Maleodorante"] = {
411111,
},
["Bomba Odorosa"] = {
411112,
411114,
},
["Phase: Guards During Fire [DNT]"] = {
411121,
},
["Phase: Guards NOT During Fire [DNT]"] = {
411123,
422571,
422575,
},
["Completamento Campo di Soffusione"] = {
411135,
},
["Esame Dispositivo"] = {
411137,
},
["Set: Abiti del Rinnovamento Azzurro"] = {
411139,
},
["[DNT] Summon Sovenir Bag (MDE)"] = {
411142,
},
["Bolle"] = {
411145,
411168,
411169,
421484,
452485,
},
["Magma Esplosivo"] = {
411149,
411182,
411848,
},
["Presenza di Neltharion"] = {
411155,
411156,
},
["Sputo di Sabbia"] = {
411158,
},
["Sputo della Natura"] = {
411160,
},
["Eruzione d'Oro"] = {
411161,
},
["Chiave Intagliata di Luce"] = {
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
["[DNT] Elemental Binding"] = {
411172,
411494,
},
["[DNT] Summon Skelethyr"] = {
411180,
},
["Rilascio Componente"] = {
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
["Carezza a Raidon"] = {
411198,
},
["[DNT] Ethereal"] = {
411201,
462758,
},
["Sali da Fiuto"] = {
411211,
},
["Braci Fuse"] = {
411219,
411221,
411223,
411303,
411305,
459725,
},
["Fiamma di Vampara"] = {
411230,
},
["Raggelato!"] = {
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
["Q06 - Accettazione Incantesimo"] = {
411247,
411248,
},
["Squadra di Casa"] = {
411250,
},
["Squadra Assente"] = {
411252,
},
["[DNT] Q06a - Despawn Clone"] = {
411255,
},
["Venti di Sanctuarium"] = {
411256,
},
["[DNT]Cancel Smell-o-vision Aura"] = {
411257,
},
["[DNT] Attack Me"] = {
411258,
},
["Evocazione: Spirito dei Djaradin"] = {
411260,
},
["[DNT] Remove Flag Aura"] = {
411268,
},
["[DNT] Neltharion Holo Recording"] = {
411271,
},
["[DNT] Warning"] = {
411273,
1247808,
},
["Trasformazione di Ebissian: da Sembianza a Drago"] = {
411274,
},
["Trasformazione di Ebissian"] = {
411275,
},
["[DNT]Cancel Aurantia Guardian Delay"] = {
411276,
},
["Lazo per Animali"] = {
411283,
411285,
411296,
411301,
411960,
},
["[DNT] Attackable Target"] = {
411287,
},
["Odore Bizzarro"] = {
411292,
},
["Evocazione: Matrice di Conoscenza dei Titani"] = {
411293,
},
["[DNT] Whimsical Whiff"] = {
411294,
},
["Raffica di Dardi Ittici"] = {
411300,
},
["Pipistrello Rumoroso e Arrabbiato"] = {
411304,
},
["Rigurgito Litico"] = {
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
["Bullone Esposto"] = {
411351,
},
["Forza di Tyr"] = {
411353,
411371,
},
["Galleria di Rintanamento dei Niffen"] = {
411356,
412369,
},
["Fungabbraccio"] = {
411357,
411403,
},
["Lancio Globo"] = {
411359,
412257,
453129,
453130,
473918,
473921,
473923,
473933,
},
["[DNT] Hugshroom"] = {
411361,
411362,
411363,
},
["[DNT] Summon Bolt 001"] = {
411365,
},
["Cancel All Private Conversations [DNT]"] = {
411366,
},
["Lumaca di Lava Piccante"] = {
411367,
413311,
},
["Nutrimento di Magmorax"] = {
411368,
},
["Evocazione: Spirito dei Djaradin Duo - A"] = {
411373,
},
["Monaco dell'Impeto Set di Classe 10.1 4 Pezzi"] = {
411375,
},
["Vulnerabilità all'Ombrofuoco"] = {
411376,
},
["Immagine di Neltharion"] = {
411388,
411389,
},
["Alga Avvolgente"] = {
411394,
411396,
},
["Vilcristallo Potenziato"] = {
411398,
411456,
},
["Scarica Brinosa"] = {
411399,
},
["Botta Spettrale"] = {
411404,
},
["Rabbia dello Spirito"] = {
411405,
},
["Incubo Concentrato"] = {
411408,
},
["Rilascio Vilcristallo"] = {
411410,
411420,
},
["[DNT] Shady Individual Kill Credit"] = {
411411,
},
["Tè del Signor Girasole"] = {
411412,
456854,
},
["Cristallo Incospicuo"] = {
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
["Recipiente"] = {
411422,
1213585,
1217284,
1217285,
1281743,
},
["Enter Delves (DNT)"] = {
411423,
},
["Evocazione: Spirito dei Djaradin Duo - B"] = {
411425,
},
["Urna degli Spiriti dei Djaradin"] = {
411427,
},
["Scansione dell'Ordine"] = {
411428,
},
["Cronotrama"] = {
411429,
411433,
411434,
},
["Porcheria di Lumaca"] = {
411431,
},
["Scansione Bersaglio"] = {
411435,
},
["Lacerazioni Brutali"] = {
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
["Ysergle"] = {
411448,
},
["[DNT] Peeved Despawn Bolts Ping"] = {
411450,
},
["Cosmetico - Scrittura Note, Drogbar"] = {
411451,
},
["Velocità di Lumaca"] = {
411454,
411564,
},
["[DNT] Exposed Bolt Despawn"] = {
411455,
},
["Passi Viscidi"] = {
411459,
},
["Melma di Azmerloth"] = {
411460,
},
["[DNT] Test Spell: Missile"] = {
411462,
},
["Assalti di Fyrakk: Precaricamento Fumo"] = {
411463,
},
["Debilitazione Lumacosa"] = {
411466,
},
["[DNT] Peeved Reboot Heal"] = {
411468,
},
["Disinnesco Elementi"] = {
411472,
},
["Scarto Ciottolo"] = {
411474,
},
["Annullamento Scansione Bersaglio"] = {
411475,
},
["Polvere di Ciottolo"] = {
411484,
},
["Trascinamento Bullone Esposto"] = {
411495,
},
["Preparazione Girocottero"] = {
411497,
467448,
1298055,
1320593,
},
["[DNT] Pull Exposed Bolt Beam"] = {
411498,
},
["Fuoco d'Artificio dello Stormo"] = {
411502,
},
["Galleria"] = {
411503,
420141,
420142,
420145,
420146,
429824,
429828,
429837,
451075,
451076,
451078,
451079,
},
["[DNT]Gold Spell Effect"] = {
411506,
},
["Globo dei Titani"] = {
411512,
474730,
},
["[DNT] Summon Smelly Object Trigger"] = {
411522,
},
["[DNT] Q07a - RP Finished Aura"] = {
411524,
},
["[DNT] Exit"] = {
411525,
448798,
},
["Aura del Suono"] = {
411529,
1246509,
},
["Circolo Rinvigorente"] = {
411541,
411544,
414599,
},
["[DNT] Q07xa - On Accept"] = {
411543,
},
["Portale Temporale: Lordaeron"] = {
411545,
},
["[DNT] Pressure Plate On"] = {
411546,
},
["[DNT] Pressure Plate Off"] = {
411548,
},
["Channel Interrupt Proxy [DNT]"] = {
411549,
},
["Dardo"] = {
411550,
},
["Spedizione Riuscita"] = {
411552,
},
["Mappa per Myrrit"] = {
411553,
414403,
},
["[DNT] Drogbar Weights"] = {
411554,
},
["Portale Temporale: Confine degli Eoni"] = {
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
["Scorpide di Vilcristallo"] = {
411565,
},
["Eye of Kilrogg Cancel [DNT]"] = {
411567,
},
["Lancio del Vilcristallo"] = {
411570,
411571,
},
["Buono della Caverna con Bandiera Acquistato"] = {
411572,
},
["Magnorax"] = {
411573,
},
["Altar of Storms Teleport [DNT]"] = {
411574,
},
["Allumacato"] = {
411581,
},
["Tempesta di Dinamite"] = {
411585,
411586,
411587,
},
["Trivedeka 3000"] = {
411588,
411589,
},
["Scansionato di Recente"] = {
411592,
},
["Evocazione: Luce"] = {
411595,
},
["[DNT] Stink Cloud"] = {
411598,
411963,
424554,
},
["[DNT] Kagni Visuals"] = {
411599,
},
["Odore Terribile"] = {
411600,
},
["Simbolo dell'Amicizia"] = {
411602,
},
["Beta Despawn [DNT]"] = {
411611,
},
["[DNT] Anvil Visual"] = {
411612,
},
["Impostazione Mappa Chiave del Potere: Pinnacolo del Vortice"] = {
411613,
},
["Impatto Elementale"] = {
411618,
},
["[DNT] Credit: Final Boss Room Entry Reached"] = {
411620,
},
["[DNT] Q08 - Wagon Entrance Scene"] = {
411621,
},
["Scarica di Faglia"] = {
411625,
},
["[DNT] Q08 - Wagon Entrance Scene - Abandon"] = {
411627,
},
["Catene Ardenti"] = {
411633,
},
["Scultore Vulcanico"] = {
411634,
},
["Uova Strapazzate"] = {
411638,
},
["Botta Fradicia"] = {
411644,
},
["Frost Orb [DNT]"] = {
411645,
},
["Fire Orb [DNT]"] = {
411646,
},
["Sintonia Ardente"] = {
411650,
},
["[DNT] Candle Visual"] = {
411651,
},
["Stendardo da Incubo"] = {
411653,
},
["Seated (Ground) Talk>Talk [DNT]"] = {
411654,
},
["Conversation Aura: Seated Talk - Niffen [DNT]"] = {
411655,
},
["Recupero Progetti"] = {
411656,
411662,
411663,
411665,
},
["Argomenti Pesanti"] = {
411658,
411667,
},
["Baa'lial"] = {
411660,
411791,
},
["Arroganza Dispotica"] = {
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
["Evocazione: Penna"] = {
411685,
},
["Cancel Frost [DNT]"] = {
411686,
},
["Cancel Fire [DNT]"] = {
411687,
},
["[DNT] Shortcut Switch FX"] = {
411689,
},
["[DNT] Djrumming"] = {
411690,
},
["Progresso dell'Obiettivo"] = {
411691,
},
["[DNT] Summon Crystal Worm"] = {
411694,
},
["Gelo Estinguente"] = {
411696,
411702,
411768,
},
["Fiamma Disgelante"] = {
411698,
411705,
},
["Morso Bavoso"] = {
411700,
},
["Formazione di Cartidis"] = {
411706,
412013,
},
["Sensi Primordiali"] = {
411710,
},
["[DNT] RP Conduit Visual Aura"] = {
411723,
},
["Rivestimento d'Ossidiana"] = {
411725,
},
["[DNT] Summon Hearthstone Card"] = {
411726,
},
["Set: Cappuccio e Mantello dell'Ostilità"] = {
411727,
},
["Evocazione: Djaruun"] = {
411740,
},
["[DNT] Disarm"] = {
411741,
413609,
420662,
420675,
},
["Visione Assoluta"] = {
411745,
420845,
421141,
},
["Specimen Vial Stalker RP Transform [DNT]"] = {
411746,
},
["Schegge d'Elementio"] = {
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
["Ministro dell'Aria"] = {
411753,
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
["Detonazione Infinita"] = {
411763,
},
["Mrrrrrrrrrrrrrrrggglll"] = {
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
["Abbandono Palla di Lava"] = {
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
["Pietra dell'Anima in Testa"] = {
411783,
},
["Abbordaggio!"] = {
411786,
411790,
},
["Evocazione di Prova"] = {
411788,
},
["[DNT] Cancel Invis"] = {
411789,
},
["Punizione del Pilone"] = {
411792,
},
["Anello dell'Appariscenza Fiammeggiante"] = {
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
["Melma Strisciante"] = {
411798,
411799,
},
["Granulo di Nasz'uro"] = {
411800,
412624,
412637,
},
["Scaglie Avvolgenti di Voraxian"] = {
411801,
},
["Controllo Personaggio"] = {
411806,
1310091,
1310093,
},
["Frenesia di Fyrakk"] = {
411807,
411810,
411812,
},
["Espulsione di Poltiglia"] = {
411808,
411811,
411813,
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
["Transizione a Zskarn Dracthyr Mutato VO"] = {
411819,
},
["Transizione a Zskarn Dracthyr VO"] = {
411820,
},
["[DNT] Q07xa - Clear Aura"] = {
411822,
},
["[DNT] Interact: Instigator Aura"] = {
411823,
},
["Cariche Neutralizzanti"] = {
411828,
411829,
},
["Ciottolo di Caverna"] = {
411834,
411835,
411836,
411840,
},
["Rovina Ardente"] = {
411837,
411839,
411842,
},
["Richiamo del Verme di Magma"] = {
411847,
},
["[DNT] Swimming in Lava"] = {
411857,
},
["Teletrasporto: Sarkareth"] = {
411861,
},
["Bile Acida"] = {
411862,
},
["Volume"] = {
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
["Ciottoli di Caverna"] = {
411870,
},
["Atterraggio del Terrore"] = {
411872,
411873,
411874,
411877,
},
["Bile Viscosa"] = {
411892,
411893,
},
["Applicazione Fermaglio Adombrato"] = {
411897,
411898,
411899,
},
["Fluido delle Tenebre"] = {
411900,
},
["Recipiente dell'Ombra"] = {
411901,
411902,
411903,
411904,
},
["Ebollizione Fiammeggiante"] = {
411905,
},
["Recipiente della Fiamma"] = {
411906,
411907,
411908,
411909,
},
["Consumo d'Ombrofuoco"] = {
411912,
},
["Scarico d'Ombrofuoco"] = {
411913,
},
["Grand Vizier Ertan VFX"] = {
411915,
},
["Affondo di Fuoco del Terrore"] = {
411916,
},
["Emissione di Fuoco del Terrore"] = {
411917,
411918,
},
["Inferacciaio Infranto"] = {
411921,
413141,
},
["Fauci Trivellanti"] = {
411923,
411924,
},
["Elevazione Cosmica"] = {
411927,
411928,
412599,
412600,
},
["Frappè Roccioso di Baccaradice"] = {
411931,
},
["Magnete della Disperazione da Campo"] = {
411933,
},
["Motilità Magnetica"] = {
411934,
},
["Sabbie Rinvigorenti"] = {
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
["Soccorso del Millennio"] = {
411949,
411952,
412029,
},
["Tessitura del Portale"] = {
411954,
},
["[DNT]Shadowflame Aura Visual"] = {
411962,
},
["[DNT]Stun Self 5s"] = {
411967,
},
["Difesa del Millennio"] = {
411969,
},
["Scaglie Recuperate"] = {
411984,
},
["[DNT] Field Despair Bot Knockback"] = {
411986,
},
["Cronofusione"] = {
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
["Guerriero da Mischia Tempotenziato"] = {
412011,
412017,
},
["Fendente Temporale"] = {
412012,
412044,
},
["[DNT] Mass Disintegration"] = {
412014,
412069,
},
["Vessillo d'Ossidiana"] = {
412015,
},
["Inseguimento della Preda"] = {
412021,
412022,
415954,
1282382,
},
["[DNT] Test Sound VO Mono with Stereo Sweetener"] = {
412026,
},
["Bruciatura Cronale"] = {
412027,
},
["Light Trigger - Player"] = {
412037,
},
["Ecco il Goblin Predone!"] = {
412038,
},
["Light Maintain Aura - Player"] = {
412048,
},
["Squarcio Temporale"] = {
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
1246796,
},
["Vincolo Infinito"] = {
412061,
},
["Analisi Termale"] = {
412062,
},
["Missile di Sangue"] = {
412068,
412071,
},
["[DNT]Deactivate Dragonfire Traps Aura"] = {
412070,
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
["Draco Alafatua della Grotta"] = {
412088,
},
["Sfera della Purificazione"] = {
412089,
412090,
412093,
412095,
},
["Calpestamento Creatura"] = {
412094,
},
["Soulstone Cancel [DNT]"] = {
412098,
413956,
},
["[DNT] Player Cast Robot Magnet Aura - Enter"] = {
412102,
},
["Rilevamento Sismico"] = {
412104,
412105,
412119,
412124,
},
["Resistenza Magnetica"] = {
412106,
},
["[DNT] Player Cast Robot Magnet Aura - Exit"] = {
412108,
},
["Panorama"] = {
412112,
412654,
},
["Globo della Contemplazione"] = {
412128,
412129,
412130,
412131,
418418,
418435,
},
["Assalto Temporale"] = {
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
["Aggiunta Modificatore Chiave del Potere: Scudo"] = {
412150,
},
["Radici Ghermenti Profonde"] = {
412151,
412155,
412157,
412162,
412163,
412173,
},
["Oscurità Adombrata"] = {
412152,
412154,
},
["Unmarred Lasher Visual"] = {
412153,
},
["Rimozione Oscurità"] = {
412158,
},
["Resilienza Luminosa"] = {
412168,
},
["Sgranocchiamento Incessante"] = {
412172,
},
["Deviazione Fusa"] = {
412176,
},
["Vomito di Ciottoli"] = {
412177,
412186,
412187,
412213,
},
["Gigabotto Elettrinfuso"] = {
412200,
412225,
},
["Tempesta di Sabbia Avvolgente"] = {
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
["Piazzamento Rocce"] = {
412216,
},
["Emberthal Ch2 Singed on accept Event"] = {
412217,
},
["Vantaggio Oscuro"] = {
412222,
},
["Guardia Curativa della Guardia Ferita"] = {
412229,
},
["Raffica di Dardi Razzo"] = {
412233,
412239,
},
["Lama Velenosa"] = {
412235,
412240,
451758,
1239775,
},
["Corsa della Cassa"] = {
412241,
},
["Dislocazione Arcana"] = {
412252,
412275,
412276,
},
["Pugno Statico"] = {
412262,
},
["[DNT] No Laughing Matter Guardian - Thomas"] = {
412266,
412267,
},
["Sollevazione Arcana"] = {
412284,
412289,
},
["Tempesta di Fiammoscura"] = {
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
["Esca per Creature Piazzata di Recente"] = {
412299,
},
["Raggio del Purificatore d'Impurità"] = {
412301,
},
["Penne di Fiammoscura"] = {
412312,
412313,
412332,
},
["Purificatore d'Impurità"] = {
412315,
},
["Vola Via!"] = {
412320,
},
["Forma"] = {
412321,
},
["Goffaggine"] = {
412323,
},
["[DNT]Zskarn Achievement Tracker"] = {
412327,
},
["Capitano dei Cieli Kragg"] = {
412329,
},
["Veleno Verde"] = {
412334,
},
["Luce Personale (5 Cariche)"] = {
412347,
},
["Ragnatela Temporale Potenziata"] = {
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
["Scarica Calcificante"] = {
412360,
412361,
},
["Luce di Attica"] = {
412363,
426361,
},
["Terra Dirompente"] = {
412366,
412370,
412372,
412394,
420476,
420477,
420481,
},
["Sottoluce Accecante"] = {
412368,
},
["Copertura di Polvere"] = {
412371,
},
["[DNT]Curse Kill Credit"] = {
412380,
},
["Lancio della Luce"] = {
412381,
412382,
},
["[DNT] Cancel Convo"] = {
412384,
412392,
412439,
},
["Blub"] = {
412389,
},
["Ululati Terrificanti"] = {
412402,
},
["Amalgama Instabile"] = {
412403,
413342,
},
["[DNT] Molten Vortex"] = {
412407,
},
["Respinta Orologica"] = {
412408,
},
["Alchimia Gastronomica"] = {
412414,
412415,
},
["Radula Cristallina"] = {
412420,
412459,
},
["Feccia Disgustosa"] = {
412431,
},
["Evacuazione Gastronomica"] = {
412436,
},
["Salto Ampio"] = {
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
["Artigli Scorticanti"] = {
412448,
412449,
},
["[DNT] Thomas Finds Stone Conversation"] = {
412451,
},
["Inosservato"] = {
412454,
},
["Subjugate Cancel [DNT]"] = {
412458,
},
["Risorto"] = {
412468,
},
["[DNT] Cover Death Transformation"] = {
412472,
},
["Sovraccarico Vulcanico"] = {
412474,
412476,
412482,
412490,
},
["Cappello da Criomante"] = {
412484,
},
["Lingue di Fiamma"] = {
412486,
},
["Cappello da Piromante"] = {
412487,
},
["Pesce Panciuto"] = {
412489,
},
["Cappello da Arcimago"] = {
412491,
},
["Apocalisse Muscolosa"] = {
412492,
412493,
412494,
},
["Gambe d'Acciaio"] = {
412495,
412496,
},
["Pozza Stagnante"] = {
412497,
412498,
},
["Aura: Profumo di Cannella"] = {
412512,
},
["[DNT] Summon Legion You"] = {
412515,
},
["Aura: Profumo Invisibile"] = {
412517,
},
["[DNT] Cancel Legion You Aura"] = {
412520,
},
["Vincitore - Impulso"] = {
412523,
},
["Vessillo della Leggenda d'Ossidiana"] = {
412530,
},
["Sentiero dei Naaru"] = {
412555,
},
["Vincitore - Posa"] = {
412561,
421062,
},
["Vincitore - Posa B"] = {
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
["Cappello da Druido"] = {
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
["Passo d'Ebano"] = {
412618,
},
["Dummy - Interact Spell on Creature Record [DNT]"] = {
412619,
},
["Schizzo d'Ombrofuoco"] = {
412622,
412627,
412628,
},
["Fuoriuscita d'Ombrofuoco"] = {
412625,
},
["Stendardo della Fiamma Frammentata"] = {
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
["Contributo Residuo Radioso"] = {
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
["Regolazione Dimensioni"] = {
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
["Trasmogrificatore Etereo"] = {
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
["Ondata Distruttiva"] = {
412661,
},
["[DNT] Flame Additive"] = {
412663,
},
["[DNT] Shadow Additive"] = {
412664,
},
["Ottenimento Oro"] = {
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
["Pinzata Piccola"] = {
412669,
},
["[DNT] Base Sword visual"] = {
412670,
},
["Pinzate Multiple"] = {
412672,
412674,
},
["[DNT] Sword Transform Trigger"] = {
412676,
},
["Accumulo Aura"] = {
412677,
442519,
},
["Pinzata Grossa"] = {
412678,
},
["Shandris Guardian [DNT]"] = {
412679,
412682,
412752,
412753,
},
["Timer Accumulo"] = {
412680,
442548,
},
["Salma Saldean Breadbasket Guild Name Override [DNT]"] = {
412683,
},
["Farmer Saldean Breadbasket Guild Name Override [DNT]"] = {
412684,
},
["Evocazione: Spada"] = {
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
["Fame Implacabile"] = {
412695,
412697,
412699,
412762,
},
["Quasi"] = {
412701,
},
["Azzeramento Vicinanza"] = {
412702,
},
["Atemporalità"] = {
412710,
412712,
1289631,
},
["Fili Intrecciati"] = {
412713,
},
["Mostrami la Tua Forza"] = {
412716,
417080,
},
["[DND] Quest Credit Check"] = {
412717,
},
["Domani, Oggi"] = {
412723,
},
["Manto della Sentinella"] = {
412731,
412766,
412804,
},
["Dominio Inflessibile"] = {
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
["Rimozione Carica della Luce"] = {
412746,
},
["Luce del Vincolo"] = {
412747,
415223,
},
["Cariche della Luce"] = {
412748,
},
["Trasporto Cucciolo Perduto nel Tempo"] = {
412760,
},
["[DNT] Spider Tank Death Explosion"] = {
412764,
},
["[DNT] AICast: Pings"] = {
412765,
},
["5 Emblemi d'Ombrofuoco del Draghetto"] = {
412767,
},
["Decadimento Anacronistico"] = {
412768,
412769,
},
["[DNT] Cancel Bear Cub Aura"] = {
412771,
},
["Dominio Corrotto"] = {
412772,
412777,
412794,
},
["10 Emblemi d'Ombrofuoco del Draghetto"] = {
412773,
},
["Assolo di Tamburo"] = {
412775,
412778,
412781,
},
["15 Emblemi d'Ombrofuoco del Draghetto"] = {
412776,
},
["10 Emblemi d'Ombrofuoco del Draco"] = {
412779,
},
["5 Emblemi d'Ombrofuoco del Draco"] = {
412780,
},
["15 Emblemi d'Ombrofuoco del Draco"] = {
412786,
},
["Artigli Più Affilati"] = {
412795,
},
["Riflessi Più Pronti"] = {
412796,
},
["Cervello Più Grande"] = {
412799,
},
["Giunture Più Veloci"] = {
412801,
},
["Pelle Più Spessa"] = {
412802,
},
["Vomito del Morbo"] = {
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
["[DNT] Pre-RP Transform"] = {
412812,
},
["[DNT] RP Transform"] = {
412813,
},
["Ammaliamento della Folla"] = {
412819,
},
["[DNT] On Platform"] = {
412821,
},
["Muscoli Più Grossi"] = {
412828,
},
["Pelliccia Sofficissima"] = {
412829,
},
["Glutei Più Forti"] = {
412832,
412847,
412848,
417637,
417638,
},
["Visione Più Acuta"] = {
412833,
},
["Cuore Più Vigoroso"] = {
412834,
},
["Rivelazione Bruciante"] = {
412837,
412838,
412927,
},
["Saluti ai Fan"] = {
412844,
417109,
},
["Globo Mutageno di Ulderoth"] = {
412846,
},
["Pete il Furtivo!"] = {
412853,
412854,
},
["Coda per Le Cripte Prosciuganti"] = {
412855,
},
["Coda per Reliquiario dell'Opulenza"] = {
412856,
},
["Coda per Sangue dalla Pietra"] = {
412857,
},
["Coda per Un Incontro con l'Arroganza"] = {
412858,
},
["Coda per L'Avanguardia del Carceriere"] = {
412859,
},
["Coda per Bastiglia Oscura"] = {
412860,
},
["Coda per Catene del Destino"] = {
412861,
},
["Coda per Resa dei Conti"] = {
412862,
},
["Coda per Cardine della Creazione"] = {
412863,
},
["Coda per Pianure Effimere"] = {
412864,
},
["Coda per Stretta del Dominio"] = {
412865,
},
["Coda per Grande Progetto"] = {
412866,
},
["Ritual [DNT]"] = {
412870,
},
["Umbral Detonation Achievement Aura [DNT]"] = {
412871,
},
["Macigno Cadente"] = {
412873,
412874,
},
["Fiery Meteor Achievement Aura [DNT]"] = {
412878,
},
["Sacco di Residuo d'Ombrofuoco"] = {
412880,
},
["Grosso Sacco di Residuo d'Ombrofuoco"] = {
412881,
},
["Fiamma Protettiva"] = {
412887,
},
["[DNT]Unstable Embers"] = {
412890,
413110,
},
["Eruzione Rovente"] = {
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
["Light Charging added (add 1 Charge) Pt2. (MDE)"] = {
412904,
},
["[DNT] Kill Credit: Cultist Appears"] = {
412908,
},
["Talismano dell'Intelligenza"] = {
412909,
1239887,
1239890,
},
["Analisi Calice"] = {
412910,
},
["Light Charging Missile (Visual) Pt1.  (MDE)"] = {
412911,
},
["Vessillo della Leggenda Cremisi"] = {
412912,
},
["[DNT] Q01 - Relic Visual"] = {
412913,
},
["[DNT] Evil Chromie - Track Player Clones Spawned"] = {
412915,
},
["Carne e Ossa"] = {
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
["Presa Vincolante"] = {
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
["Contusione Fusa"] = {
412928,
412963,
412995,
413011,
427432,
},
["[DNT] Timeport to Everywhere Inn"] = {
412929,
419247,
419449,
},
["Summon Shadowflame Remnant [DNT]"] = {
412932,
},
["Pieno di Conoscenza"] = {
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
["Terra Fusa"] = {
412943,
},
["Esame della Scena"] = {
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
["Acquisizione Indizio"] = {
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
["Set: Fili Solari del Vagabondo"] = {
412949,
},
["Set: Fili Acquatici del Vagabondo"] = {
412950,
},
["Set: Fili Color Prugna del Vagabondo"] = {
412951,
},
["Set: Fili Sbiaditi del Vagabondo"] = {
412952,
},
["Set: Fili Color Mattone del Vagabondo"] = {
412953,
},
["Set: Fili Mimetici del Vagabondo"] = {
412954,
},
["Set: Fili Profondi del Vagabondo"] = {
412955,
},
["Set: Fili Nebulosi del Vagabondo"] = {
412956,
},
["Set: Fili Erbosi del Vagabondo"] = {
412957,
},
["Set: Fili Vivaci del Vagabondo"] = {
412958,
},
["Set: Fili Color Seppia del Vagabondo"] = {
412960,
},
["Set: Ornamenti Solari del Viandante"] = {
412966,
},
["Set: Ornamenti Acquatici del Viandante"] = {
412967,
},
["Set: Ornamenti Color Prugna del Viandante"] = {
412968,
},
["Set: Ornamenti Sbiaditi del Viandante"] = {
412969,
},
["Set: Ornamenti Color Mattone del Viandante"] = {
412970,
},
["Set: Ornamenti Mimetici del Viandante"] = {
412971,
},
["Set: Ornamenti Profondi del Viandante"] = {
412973,
},
["Set: Ornamenti Nebulosi del Viandante"] = {
412974,
},
["Set: Ornamenti Erbosi del Viandante"] = {
412975,
},
["Set: Ornamenti Vivaci del Viandante"] = {
412976,
},
["Set: Ornamenti Color Seppia del Viandante"] = {
412977,
},
["Shadowflame Remnant Spawn Achievement Aura [DNT]"] = {
412978,
},
["Portale Temporale: Tempio dell'Ordine"] = {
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
["Portale Temporale: Forte di Tyr"] = {
412986,
413908,
418278,
},
["[DNT]Jump"] = {
412987,
413782,
413784,
},
["Piaga del Cadavere"] = {
412989,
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
["Globo della Protezione"] = {
412997,
412999,
},
["Light Maintain Aura - Biggest +"] = {
413006,
442518,
},
["Light Trigger - Biggest +"] = {
413007,
442593,
},
["Cronotaglio"] = {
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
["Radiosità Antica"] = {
413023,
},
["Talismano del Manichino"] = {
413025,
413036,
413038,
},
["Combinazione Fiamma"] = {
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
["Vita Recisa"] = {
413041,
416716,
},
["[DNT] Ghoul Kill and Eat"] = {
413042,
},
["Echi Oscuri"] = {
413044,
413047,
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
["Camuffamento con Cappello di Boralus"] = {
413057,
},
["[DNT] Cancel Hat Disguise Aura"] = {
413058,
},
["Fischietto della Sentinella"] = {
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
["Annullamento Azione Ciclica IA"] = {
413081,
},
["Potenziamento Essenza di Spettro"] = {
413086,
},
["[DNT] Jump to End Location"] = {
413087,
},
["[DNT] Dragon Isles - Sound Squisher - Wind Silencer"] = {
413101,
},
["[DNT] Trigger Despawn"] = {
413108,
},
["Trappola Temporale!"] = {
413111,
413112,
},
["Celebrazione Rituale"] = {
413113,
417799,
},
["Tempo agli Sgoccioli!"] = {
413115,
},
["Lumacone di Magma"] = {
413119,
},
["Mammut d'Assedio"] = {
413121,
},
["Lanciadardi Zaqali"] = {
413122,
},
["Urto Rovinoso"] = {
413123,
},
["Lumaca di Roccia"] = {
413125,
},
["Scarabeo delle Caverne"] = {
413126,
},
["Pugnale Turbinante"] = {
413127,
413131,
413136,
},
["Topo delle Braci"] = {
413128,
},
["Eruzione della Rovina"] = {
413129,
413130,
413137,
413138,
},
["Ruggito Rovente"] = {
413133,
467176,
467177,
},
["Affondo d'Ombrolava"] = {
413134,
413135,
},
["Frammento di Scudo Ciclonico"] = {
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
["Perso tra le Nuvole"] = {
413165,
413166,
413167,
},
["[DNT] Summon Aggro Helper"] = {
413173,
472749,
1213722,
},
["Raffica Temporale"] = {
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
["Creazione Equipaggiamento Tratto"] = {
413203,
},
["[DNT] Black Whelp Dailes Just Unlocked, Set Daily Flag for WDC"] = {
413204,
},
["Antifase"] = {
413205,
},
["[DNT]Neldris Vat Break Periodic"] = {
413206,
},
["Evocazione: Ragnetto Ombracieca"] = {
413207,
413216,
},
["Sferzata di Sabbia"] = {
413208,
},
["Allineamento di Fase"] = {
413209,
},
["[DNT] Cancel Temporal Conflux"] = {
413210,
},
["Toccato dal Tempo"] = {
413211,
},
["Caricamento Ragnatela Temporale"] = {
413212,
413225,
413233,
},
["[DNT]Thadrion Vat Break Periodic"] = {
413214,
},
["Cronoscarica"] = {
413219,
413315,
415554,
415769,
},
["Cromie Normale"] = {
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
["Accumulo Massimo"] = {
413239,
},
["Evocazione: l'Alfiere"] = {
413240,
},
["Posizione Conquistata"] = {
413241,
413398,
413437,
415442,
415473,
415486,
415511,
415540,
},
["Rimozione Aure Ricordi Antichi"] = {
413244,
},
["[DNT] Rotpaw event"] = {
413245,
},
["Portale Temporale: Dimora delle Ombre"] = {
413250,
},
["Riparazione Distintivo dell'Alba d'Argento"] = {
413253,
},
["Tempesta del Cielo"] = {
413262,
},
["Nova del Cielo"] = {
413263,
413264,
},
["Elettrico"] = {
413269,
413270,
413327,
},
["Impatto della Raffica Discendente"] = {
413271,
},
["Assalto Voltaico"] = {
413280,
413281,
413282,
413283,
413284,
413288,
413293,
413300,
},
["Pietre del Flagello"] = {
413285,
},
["Raffica Discendente"] = {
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
["Venti Mutevoli"] = {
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
["Calcio Riavviante"] = {
413322,
},
["Distruzione Guardia di Naxxramas"] = {
413328,
},
["[DNT] Stun Aura"] = {
413333,
},
["Fiamma Fasciaferite"] = {
413334,
},
["Meteora d'Ombrofuoco"] = {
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
["Segnale di Cura"] = {
413347,
},
["Calore Curativo"] = {
413348,
},
["Espulsione di Lava"] = {
413351,
413360,
413364,
413365,
413367,
413379,
446051,
447257,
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
["Angoscia Annientante"] = {
413363,
},
["Tracciatore giocatore Raszageth"] = {
413368,
413369,
},
["Send Event  [DNT]"] = {
413370,
461293,
},
["Pianto a Comando"] = {
413372,
417122,
},
["Più Ruggiti!"] = {
413373,
417126,
},
["Vediamo la Risata!"] = {
413374,
417127,
},
["Balla!"] = {
413375,
417128,
},
["[DNT]Tactical Destruction"] = {
413377,
},
["Face Player Area Trigger  [DNT]"] = {
413383,
},
["Campo Sovraccarico dell'Adescamento"] = {
413385,
413386,
413465,
},
["Intermission Missiles to Shadowflame Vial [DNT]"] = {
413391,
},
["Verosguardo"] = {
413394,
},
["Portale Temporale: Dalaran"] = {
413401,
},
["[DNT] Power Stack Test + Credit Tracker (Minor Finds)"] = {
413408,
},
["Draco dei Cavalieri di Azeroth"] = {
413409,
},
["[DNT] Ride Urantwo"] = {
413412,
},
["Glifo - Shath'yar"] = {
413413,
416125,
416137,
},
["[DNT] Conversation: Q02 Pre-Quest"] = {
413414,
},
["Smontaggio"] = {
413418,
},
["Cuore di Tuono"] = {
413419,
},
["Impulso Tonante"] = {
413423,
},
["Potenziamento Commissione"] = {
413424,
},
["Inno Increspato"] = {
413426,
},
["Raggio del Tempo"] = {
413427,
413428,
},
["[DNT] Exit Urantwo"] = {
413435,
},
["Anello Infinito"] = {
413436,
},
["Lancio dell'Evocatore - Terza Specializzazione"] = {
413441,
413484,
},
["Espulsione Sonnolenta"] = {
413442,
426851,
},
["Sabbie Sfasate nel Tempo"] = {
413444,
},
["Evocazione: Saltatore della Morte"] = {
413450,
413531,
},
["Individuazione Fauci di Drago"] = {
413452,
},
["Ritardo Orlo della Bufera"] = {
413455,
},
["Ondata Maledetta"] = {
413458,
413464,
},
["Portale Temporale: Dun Algaz"] = {
413459,
},
["Valunei Protetto"] = {
413461,
},
["Accumuli"] = {
413478,
442521,
},
["[DNT] Make it Bearable"] = {
413480,
},
["Mutazione Vitale"] = {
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
["Attacco Fiamma"] = {
413485,
},
["Legame Onirico"] = {
413486,
413534,
413539,
413540,
413572,
422074,
422076,
422097,
422143,
422147,
422167,
423854,
},
["Cappello Glaciale"] = {
413490,
},
["Spalline Glaciali"] = {
413491,
},
["Cintura Glaciale"] = {
413492,
},
["Gambiere Glaciali"] = {
413494,
},
["Scarpe Glaciali"] = {
413495,
},
["Elmo Polare"] = {
413496,
},
["Guardaspalle Polari"] = {
413497,
},
["Gambiere Polari"] = {
413499,
},
["Stivali Imbottiti Polari"] = {
413500,
},
["Corona di Scaglie Ghiacciate"] = {
413501,
},
["Spalletti di Scaglie Ghiacciate"] = {
413502,
},
["Fusciacca di Scaglie Ghiacciate"] = {
413503,
},
["Gambiere di Scaglie Ghiacciate"] = {
413504,
},
["Stivalacci di Scaglie Ghiacciate"] = {
413505,
},
["Camaglio della Rovina dei Ghiacci"] = {
413506,
},
["Coprispalle della Rovina dei Ghiacci"] = {
413507,
},
["Cintura Foderata della Rovina dei Ghiacci"] = {
413508,
},
["Gambiere della Rovina dei Ghiacci"] = {
413509,
},
["Stivalacci della Rovina dei Ghiacci"] = {
413510,
},
["Spada Ostile di Caer Darrow"] = {
413511,
},
["Dirk di Darrow"] = {
413512,
},
["Protettore del Borgo di Darrow"] = {
413513,
},
["Ninna Nanna di Mirah"] = {
413514,
},
["Argento Mutevole"] = {
413515,
},
["Elmo del Potere Persistente"] = {
413516,
},
["Copricapo della Furia Celeste"] = {
413517,
},
["Vigore dei Menethil"] = {
413518,
},
["Cerca-Anime"] = {
413519,
},
["Graffio di Mezzanotte"] = {
413520,
},
["Zanna della Tessitrice"] = {
413521,
},
["Pianto della Vedova"] = {
413522,
},
["Editto del Crociato Redento"] = {
413524,
},
["[DNT] Hot Potato Vehicle Aura"] = {
413526,
},
["Granata di Scarti Sovraccaricata"] = {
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
["Impeto della Tempesta"] = {
413552,
413592,
},
["Lancio Granata di Scarti Sovraccaricata"] = {
413553,
},
["[DNT] Demonic Eyes"] = {
413554,
413598,
413793,
},
["Attiramento Bersaglio"] = {
413556,
},
["Madre Esthra Appesa"] = {
413558,
},
["[DNT] Summon Grenade"] = {
413559,
421109,
},
["Entrata nel Gruppo"] = {
413568,
430678,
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
["Grosso Ragno Appeso"] = {
413581,
},
["Sfogo Cromatico"] = {
413585,
413767,
413768,
413769,
413776,
413777,
413781,
},
["Matrice Verdeggiante"] = {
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
["Espulsione Nociva"] = {
413588,
413590,
1217001,
1224634,
1227792,
1241248,
1273011,
1316807,
1316808,
},
["Riflessione sulla Pietra del Giuramento"] = {
413595,
},
["[DNT] Heat Wave"] = {
413599,
},
["Più Acqua"] = {
413601,
413707,
},
["Basta Acqua"] = {
413602,
},
["Connessione dell'Essenza"] = {
413608,
413610,
415184,
},
["Maledizione Eterna"] = {
413618,
413619,
413620,
413621,
},
["Restituzione Pagine"] = {
413625,
},
["Bracithal"] = {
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
["Effetto Schermata Fenditura del Tempo"] = {
413656,
},
["Cromiestasi"] = {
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
["Creazione Rampino"] = {
413666,
},
["Tic toc!"] = {
413667,
},
["Conservazione Rampino"] = {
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
["Colpo di Condensatore"] = {
413682,
},
["Create Smelly Cheese  [DNT]"] = {
413691,
},
["[DNT] Control Panel Stacks Down"] = {
413696,
},
["Intrappolamento Temporale!"] = {
413699,
413705,
413706,
417136,
},
["Q05 - Abbandono Incantesimo"] = {
413700,
},
["Ciclo Temporale"] = {
413701,
452924,
1237269,
},
["Lancio Giocattoli"] = {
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
["Frammento Imprevedibile di Seschenal"] = {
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
["Decadimento Vincolante"] = {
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
["Distribuzione Equipaggiamento"] = {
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
["Induzione Testimoniata"] = {
413731,
},
["[DNT]Lava Wave"] = {
413732,
},
["Rilascio Chiave Meccanica"] = {
413734,
},
["Confluenza Linea Temporale"] = {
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
["Persuasore Nerubiano"] = {
413738,
},
["Lama del Vigore Empio"] = {
413739,
},
["Ascia delle Ossa Spezzate"] = {
413740,
},
["Sputapiaga"] = {
413741,
},
["Bracciali della Vendetta"] = {
413742,
},
["Gemma dei Nerubiani"] = {
413743,
},
["Fine del Sogno"] = {
413744,
},
["Cassa Toracica a Piastre dell'Abominio"] = {
413745,
},
["Lama del Serafino Caduto"] = {
413746,
},
["Manette dell'Anima Mietuta"] = {
413747,
},
["Cuore Frigido Rivestito"] = {
413748,
},
["Volto della Rovina"] = {
413749,
},
["Sguardo Gelido del Dragone del Gelo"] = {
413751,
},
["Sguardo Frigido del Dragone del Gelo"] = {
413752,
},
["Alba della Sconfitta"] = {
413753,
},
["Abito Necrotico"] = {
413754,
},
["Guanti Lunghi dell'Inarrestabile"] = {
413755,
},
["Stivali della Dislocazione"] = {
413756,
},
["Azzardo della Morte"] = {
413757,
},
["Cintura del Mentore"] = {
413758,
},
["Braccio Meccanico Sostituito"] = {
413759,
},
["Suole Perdute di Lucien"] = {
413761,
},
["[DNT] Controller Aura"] = {
413762,
},
["Difensiva Passiva Generica - Piastre"] = {
413766,
463152,
1223210,
1226381,
},
["Incontro con Cromie"] = {
413770,
},
["Creazione Portale: Tempio dell'Ordine"] = {
413773,
},
["Creazione Portale: Fossa di Galakrond"] = {
413774,
},
["Creazione Portale: Impero Nero"] = {
413775,
},
["Manto della Magia Proibita"] = {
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
["Bolla Curativa"] = {
413804,
},
["Forma di Squalo Feroce"] = {
413805,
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
["Grano Infetto"] = {
413824,
},
["Pterrordattilo Scarlatto"] = {
413825,
},
["(DNT) Channel: Void Ray"] = {
413826,
},
["Grifone del Porto"] = {
413827,
},
["Schianto in Scivolata"] = {
413829,
417532,
},
["Conversione delle Fiamme"] = {
413840,
417840,
420056,
427135,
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
["Posizione Minacciata"] = {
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
["Morciestato"] = {
413859,
},
["Strofinamento Pozzanghera d'Olio"] = {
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
["Rivelazione Pergamena Antica"] = {
413869,
413906,
},
["(DNT) Eyes of N'zoth"] = {
413870,
},
["IA Rigenerazione/Critico"] = {
413873,
420130,
420181,
430779,
458019,
472912,
1232713,
},
["Pioggia Tossica"] = {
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
["Identificazione Elmetto"] = {
413876,
},
["Identificazione Spallacci"] = {
413877,
},
["Identificazione Corazza"] = {
413878,
},
["Identificazione Bracciali"] = {
413879,
},
["Identificazione Guanti"] = {
413880,
},
["Identificazione Cintura"] = {
413881,
},
["Identificazione Gambiere"] = {
413882,
},
["Identificazione Stivali"] = {
413883,
},
["Capogruppo"] = {
413899,
},
["Coprispalle Glaciali Peculiari"] = {
413903,
},
["Mietibot Animato"] = {
413907,
},
["Testata Ardita"] = {
413909,
},
["Party Imp Burning Rush [DNT]"] = {
413911,
},
["Imp Festaiolo"] = {
413912,
413913,
},
["Rapidità Bruciante di Dama Ombra"] = {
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
["Dono di Arditezza"] = {
413918,
},
["Estrazione Essenza"] = {
413919,
413925,
413927,
1268885,
},
["Estrazione Essenza Perduta nel Tempo"] = {
413920,
},
["Killed Fel Illidan [DNT]"] = {
413921,
414246,
},
["Arditezza"] = {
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
["Raffica Schiantapietre"] = {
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
["Attivazione Meccanica"] = {
413951,
},
["Annoiato a Morte"] = {
413958,
},
["Pacca Gentile"] = {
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
["Soul Despawn Visual"] = {
413980,
},
["[DNT] Kill Credit: First Black Empire Conversation"] = {
413985,
},
["Eye of Kilrogg Aura Cancel [DNT]"] = {
413988,
},
["Transazioni Mutualmente Benefiche"] = {
413989,
},
["Strappamento Erba Completo"] = {
413990,
},
["[DNT] Dummy Aura - Combat Phase"] = {
413998,
},
["Time Rift Opens [DNT]"] = {
414002,
},
["Pianta Trascinata"] = {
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
["Acquisizione Indizio Succoso"] = {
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
["Caffè Luttuoso"] = {
414024,
},
["Altar of Storms Teleport Return [DNT]"] = {
414025,
},
["Tempo Errante"] = {
414031,
414032,
414033,
421012,
},
["Risveglio della Terra"] = {
414035,
},
["Lancio Irathion"] = {
414043,
414054,
},
["Possesso Irathion Draghetto"] = {
414045,
},
["(DNT) Darkmoon Faire - Madam Shadow's Stagecoach (MA)"] = {
414048,
},
["Analisi dell'Indizio"] = {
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
["Alba Gloriosa"] = {
414065,
461246,
},
["Autosparizione"] = {
414068,
},
["Assenza Temporale"] = {
414069,
419450,
},
["[DNT] Valunei vs Iriska"] = {
414072,
},
["Convinzione della Luce"] = {
414073,
},
["Bengala Incandescente"] = {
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
["Dissacrazione con la Stoffa Maledetta"] = {
414097,
},
["Dissacrazione con il Cuoio Illanguidito"] = {
414098,
},
["Dissacrazione con le Scaglie del Flagello"] = {
414099,
},
["Dissacrazione con il Metallo della Non Morte"] = {
414100,
},
["Mucchio Fungino"] = {
414101,
},
["Massa Fungina"] = {
414102,
},
["Cappello Pensante Addobbato"] = {
414103,
},
["[DNT] Dowsing - Concord Observatory"] = {
414104,
},
["Purificazione Elmo"] = {
414105,
},
["Purificazione Spallacci"] = {
414106,
},
["Purificazione Corazza"] = {
414107,
},
["Purificazione Bracciali"] = {
414108,
},
["Purificazione Guanti"] = {
414109,
},
["Purificazione Cintura"] = {
414110,
},
["Purificazione Gambiere"] = {
414111,
},
["Purificazione Stivali"] = {
414112,
},
["Giudizio Virtuoso"] = {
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
["Luce Traboccante"] = {
414127,
414133,
461244,
461499,
},
["Acquisizione Bocconi Indiziari"] = {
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
["Danza del Vento"] = {
414132,
432180,
432181,
},
["Liberazione di Adamanthia"] = {
414134,
414137,
},
["Missile di Terra Rintanato"] = {
414135,
},
["Radiosità Splendente"] = {
414139,
461245,
1241805,
1241866,
},
["[DNT] TRAIN IF NEEDED"] = {
414142,
},
["Ombre Asfissianti"] = {
414144,
420472,
422806,
422811,
424728,
425581,
431293,
431294,
},
["Rapimento della Tempesta"] = {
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
["Radice Parassitica"] = {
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
["Lancio Irathion Draghetto"] = {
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
["Ira dell'Incarnazione"] = {
414167,
414171,
414172,
414174,
},
["Time Rift Despawn FX"] = {
414168,
},
["Chiarore dell'Alba"] = {
414170,
414176,
},
["Annientamento Cataclismico"] = {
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
["Trascendenza della Linea Temporale"] = {
414178,
414293,
417384,
417385,
},
["Sovronirico Crescente"] = {
414194,
418560,
421783,
422114,
},
["Rilascio Batteria Carica"] = {
414201,
},
["Spawn Titan Disc [DNT]"] = {
414202,
414209,
},
["Luce Solare Crescente"] = {
414204,
461250,
1277651,
},
["Protettore del Collettore"] = {
414210,
},
["Cuore della Montagna"] = {
414212,
414223,
},
["[DNT] Destroy Creature"] = {
414215,
},
["Confluenza dei Flussi Temporali"] = {
414216,
},
["[DNT] Explode - Missile"] = {
414218,
},
["Guanti della Radicombra"] = {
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
["Teletrasporto: Occhio di Ysera"] = {
414231,
414233,
414236,
},
["(DNT) Darkmoon Faire Teleport - Periodic Trigger - Org"] = {
414232,
},
["Sogni Cinerei"] = {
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
["Guanti di Cepposcuro"] = {
414250,
},
["Grappling Hook [DNT]"] = {
414251,
},
["Spawn Murloc alexstrasza [DNT]"] = {
414252,
},
["Dati Pessimisti - Apparizione Creatura Malata del Tempo"] = {
414258,
},
["Portale Temporale: Tanaris"] = {
414260,
414261,
},
["Rimozione Cromiestasi"] = {
414263,
},
["Sognatore Cinereo"] = {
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
["Mano della Divinità"] = {
414273,
1242008,
},
["[DNT] Tint Aura - Blue"] = {
414274,
},
["[DNT] Thomas Ghostly Cosmetic"] = {
414275,
},
["Fiamma Guida"] = {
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
["Radioso"] = {
414307,
414308,
414309,
1226805,
1226806,
},
["Evocazione: Mietitore di Remy - Abbandono Veicolo"] = {
414313,
},
["Leva d'Annullamento Bomba d'Emergenza"] = {
414314,
},
["Lupo da Guerra Bianco"] = {
414316,
},
["Bollitore per Insetti"] = {
414317,
414318,
},
["Idolo sulla Testa"] = {
414320,
},
["Direzione Idolo"] = {
414322,
},
["Grifone Nero Vorace"] = {
414323,
},
["Albatros dalle Zampe Dorate"] = {
414324,
418938,
},
["[DNT] Create Quest Item"] = {
414325,
},
["Drago della Viltempesta"] = {
414326,
418941,
},
["Segugio Sulfureo"] = {
414327,
},
["Mastodonte Perfetto"] = {
414328,
418890,
},
["Dominatore della Genia del Flagello"] = {
414334,
},
["Salto di Remy"] = {
414335,
414344,
},
["Lame Intrise"] = {
414336,
414339,
414340,
414342,
},
["Idolo di Ohn'ahra"] = {
414338,
459700,
},
["Rilascio Leva d'Annullamento Bomba d'Emergenza"] = {
414341,
},
["Interazione (Utilizzo Zaino a Reazione sul Ponte della Fuococeleste)"] = {
414345,
},
["Interazione (Utilizzo Zaino a Reazione sul Ponte della Nave dell'Orda)"] = {
414348,
},
["[DNT] Quest Credit"] = {
414352,
},
["Atterraggio del Salto di Remy"] = {
414354,
},
["[DNT] Doomsday Device - Control Aura"] = {
414355,
},
["Postura del Coltello a Spada"] = {
414357,
},
["[DNT] Doomsday Device Expoision Aura"] = {
414358,
},
["Elementale Sollevante"] = {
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
["Raccolta del Tormento"] = {
414367,
414371,
},
["[DNT] Despawn Family Clones"] = {
414373,
414471,
},
["Terreno Perforato"] = {
414375,
414376,
},
["Rusziona"] = {
414377,
},
["Pietra dello Stormo della Tempesta Echeggiante"] = {
414380,
},
["Oman Letter Quest Push [DNT]"] = {
414384,
},
["Grifone Corrotto"] = {
414386,
},
["Controllo a Distanza"] = {
414394,
459652,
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
["Ondata Rinfrescante"] = {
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
["Afferrazucche"] = {
414415,
414417,
},
["Cerbottana di Bolle"] = {
414419,
414636,
424612,
424636,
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
["Lancia Rovente"] = {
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
["Rettitudine Brillante"] = {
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
["Branchie Scheggiate"] = {
414466,
},
["Bomba di Inchiostro Verde"] = {
414468,
},
["Superficie di Distribuzione Botte"] = {
414473,
},
["Contrabbando della Fiamma Frammentata"] = {
414474,
},
["Modalità Fuochi d'Artificio del Dolore"] = {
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
["Fuochi d'Artificio del Dolore"] = {
414491,
},
["Esplosione Fuochi d'Artificio del Dolore"] = {
414492,
},
["[DNT] Kill Shade on Removal"] = {
414518,
},
["Marchio di Fyr'alath"] = {
414532,
417443,
417457,
417630,
422805,
},
["Esplodino"] = {
414533,
},
["Raffica Spaccapietra"] = {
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
["Ruggito di Dolore"] = {
414544,
414545,
},
["[DNT] Tracking Quest: Forsaken Heritage"] = {
414546,
},
["[DNT] Tracking Quest: Night Elf Heritage"] = {
414550,
},
["Metronografo di Melly"] = {
414551,
},
["Evocazioni Fiammeggianti"] = {
414558,
414561,
},
["Adamanthia - Conseguenze"] = {
414563,
416033,
},
["Stoffa Maledetta"] = {
414564,
},
["Cuoio Illanguidito"] = {
414565,
},
["Scaglie del Flagello"] = {
414566,
},
["Metallo della Non Morte"] = {
414567,
},
["Pulizia di Adamanthia"] = {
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
["Edera Velenosa"] = {
414579,
},
["Scia di Fiori"] = {
414584,
414587,
414588,
424618,
},
["Palla di Lava"] = {
414586,
},
["Assalti Carichi di Fulmini"] = {
414589,
414591,
},
["Calciasecchi"] = {
414590,
},
["Riverbed - Clear All + Despawn [DNT]"] = {
414594,
},
["Sbuffo di Veleno"] = {
414595,
},
["[DNT] Thorny Vine Visual"] = {
414596,
},
["Fiamme Sciogli-Ali"] = {
414603,
414606,
414608,
},
["Velocità di Recupero"] = {
414611,
},
["Bandiera di Guerra"] = {
414612,
},
["Apprendimento Iggy"] = {
414631,
},
["Interamente Coperto di Sporcizia"] = {
414633,
415022,
},
["Moderatamente Coperto di Sporcizia"] = {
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
["A Malapena Coperto di Sporcizia"] = {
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
["Freddo Come il Ghiaccio"] = {
414658,
414659,
},
["Barriera di Massa"] = {
414660,
},
["Frantumazione Ittica"] = {
414665,
},
["Rifornimenti Trovati"] = {
414667,
414682,
},
["Pozione di Mana di Arathor"] = {
414668,
},
["Equipaggiamento Spadone Campione di Verargento"] = {
414669,
414670,
},
["[DNT] Tint Aura - Frozen - Blue"] = {
414672,
},
["Evocazione: Zucca Gigante"] = {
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
["Strattonata Zucca Gigante"] = {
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
["Tutto Ingranaggi e Bulloni"] = {
414701,
},
["Focus Benedetto"] = {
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
["Zefiri Sovronirici"] = {
414731,
},
["Piattaforma di Salto Fungina"] = {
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
["Contusione di Scorie"] = {
414758,
414761,
414765,
},
["[DNT] Player Clone - Dracthyr"] = {
414759,
},
["Significativamente Coperto di Sporcizia"] = {
414767,
415088,
},
["Richiamo Infernali"] = {
414768,
},
["Tormento Rovente"] = {
414770,
},
["[DNT] Research Familiar - Transfer Info"] = {
414788,
414790,
},
["Scoriamite Fusa"] = {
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
["Soffio di Zucca"] = {
414817,
414820,
414839,
414841,
414842,
414843,
414844,
414851,
},
["Dono dell'Arboscello della Vita"] = {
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
["Aura della Torcia"] = {
414848,
424115,
},
["Valuta Finale"] = {
414849,
416275,
},
["Nascondi Nome"] = {
414853,
},
["Frammento Imprevedibile di Sulfuras"] = {
414856,
414857,
414858,
418894,
},
["Effetto"] = {
414859,
},
["Evocazione: Bullone"] = {
414861,
},
["Salto Fungino"] = {
414862,
422351,
},
["Boffins Following Player [DNT]"] = {
414863,
},
["Impatto di Sulfuras"] = {
414865,
},
["Detonazione di Sulfuras"] = {
414866,
},
["Torch Aura (beam)"] = {
414868,
},
["Pianta Sferzante Nascosta"] = {
414871,
},
["Frammento Imprevedibile di Val'anyr"] = {
414872,
418892,
},
["Benedizione dei Re Eterni"] = {
414873,
},
["Tocco del Frammento di Val'anyr"] = {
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
["Selettore"] = {
414880,
},
["Sguardo Ardente di Fyrakk"] = {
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
["Frammento Imprevedibile di Martelfato"] = {
414928,
418898,
},
["Q03 - Abbandono"] = {
414930,
},
["Conversazione - Missione di Ferrus 01"] = {
414931,
},
["Scarica di Sporcizia"] = {
414933,
1263871,
},
["Principessa Vorquistrasza"] = {
414934,
416679,
},
["Assalto della Rovina"] = {
414935,
},
["Assalti di Guerra"] = {
414936,
414951,
},
["Nato nel Fuoco"] = {
414937,
},
["Killed Mite Event [DNT]"] = {
414941,
},
["Ornamento Illusorio - Sogni"] = {
414946,
414947,
},
["[PH] Torch Area Trigger (locked object)"] = {
414948,
},
["Torch Aura (beam) Locked Object"] = {
414954,
},
["Assalto del Re"] = {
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
["Spine di Fiamma"] = {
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
["Nova Fungina"] = {
414965,
414987,
415298,
415366,
},
["Frammento Imprevedibile di Azzinoth"] = {
414968,
418899,
},
["Sogno di Primavera"] = {
414969,
},
["Increspatura Dislocata nel Tempo"] = {
414970,
},
["[DNT] Test Glide Events Relative to Max Velocity Mod"] = {
414971,
},
["Zalethgos"] = {
414973,
},
["Radici Brucianti"] = {
414974,
417660,
417662,
417663,
418654,
422276,
422320,
422321,
422322,
422614,
},
["Rabbia di Azzinoth"] = {
414976,
},
["Fuochi di Azzinoth"] = {
414977,
417468,
},
["Increspatura Invisibile Dislocata nel Tempo"] = {
414978,
},
["Killed Titan Boss [DNT]"] = {
414984,
},
["Emblema Onirico del Draghetto Incantato"] = {
414985,
},
["Brulicatore Reale"] = {
414986,
},
["Emblema Onirico del Dragone Incantato"] = {
414988,
},
["Emblema Onirico dell'Aspetto Incantato"] = {
414989,
},
["Posidriss"] = {
414991,
},
["Ira Bruciante"] = {
414992,
422696,
423259,
424771,
},
["Globo Fradicio"] = {
414998,
414999,
415000,
415017,
415145,
417269,
},
["Frammento Imprevedibile di Gelidanima"] = {
415006,
418897,
},
["Marcia del Viticcio"] = {
415009,
415011,
415047,
},
["Postura della Spada"] = {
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
["Forma di Lich"] = {
415033,
415133,
415170,
},
["Tregua Gelida"] = {
415035,
},
["Temi per la Tua Vita"] = {
415036,
415038,
},
["Eternus Explained [DNT]"] = {
415039,
},
["Tocco del Lich"] = {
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
["Scavo Iniziato!"] = {
415075,
},
["Postura dell'Ascia"] = {
415090,
},
["Postura del Coltello"] = {
415094,
},
["Ripristino Tempo"] = {
415095,
417816,
418758,
},
["Leggermente Coperto di Sporcizia"] = {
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
["Espulsione Maligna"] = {
415117,
415189,
},
["Morte Incarnata"] = {
415130,
415245,
},
["Gelo del Lich"] = {
415132,
},
["Raccolta Gelo"] = {
415136,
},
["[DNT] Torch Unlock"] = {
415137,
},
["Ammansimento del Piccolo Vorquin"] = {
415141,
},
["Time Signature - Q4/Q5 Complete Ping [DNT]"] = {
415146,
},
["Scompiglio dei Lunagufi"] = {
415147,
415151,
},
["[DNT] Moonkin Summon 1"] = {
415148,
},
["Cattura Svolazzina"] = {
415149,
},
["Cattura Cucciolo di Drospo Cornuto"] = {
415152,
},
["Occhiali da Sole Dorati Periodici"] = {
415163,
},
["Portale: Exoramas"] = {
415164,
},
["Protezioni Stabilizzanti"] = {
415166,
},
["Libro in \"Prestito\""] = {
415167,
},
["Step 04 Weeds [DNT]"] = {
415171,
},
["Generale del Flagello"] = {
415172,
415195,
},
["Sveglia!"] = {
415174,
415177,
},
["Metronografo di Melly ++"] = {
415175,
},
["Create Melly's Metronographer++ item [DNT]"] = {
415178,
},
["Comando della Non Morte"] = {
415180,
},
["Spawn Mantid Item [DNT]"] = {
415181,
415183,
},
["Salto dei Lunagufi"] = {
415185,
415186,
},
["Tsunami Primordiale"] = {
415187,
},
["Ombroluna"] = {
415188,
415190,
},
["Evocazione: Ondata"] = {
415191,
},
["Esaurimento Lunare"] = {
415192,
},
["Lame Putrescenti"] = {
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
["Ordine Diretto - Farla Finita"] = {
415200,
},
["Strappamento Erbaccia"] = {
415201,
1277321,
},
["Strappamento Erbaccia Completo"] = {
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
["Fili della Tessitura Eterna"] = {
415207,
418220,
418491,
420889,
},
["Fili della Vita"] = {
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
["Cadavere Toccato dal Vile Purificato"] = {
415212,
},
["Rituale dell'Incanto"] = {
415213,
},
["Cuorfiorito Sovronirico"] = {
415216,
415224,
415225,
415239,
},
["Set di Classe da 4 Pezzi 10.0 dell'Evocatore Fortificazione"] = {
415221,
},
["Set di Classe da 2 Pezzi 10.0 dell'Evocatore Fortificazione"] = {
415222,
},
["Vortice di Vento"] = {
415226,
415227,
415228,
415229,
},
["Palla di Cannone Sprecata"] = {
415234,
415235,
},
["Contatore di Ondate"] = {
415238,
},
["Segnale del Portale"] = {
415248,
},
["Bomb Lobber Visual"] = {
415255,
},
["Scudo Inestinguibile"] = {
415256,
},
["Shrapnel Spreader Visual"] = {
415258,
},
["[DNT] Test Inebriation (Movement Only)"] = {
415261,
},
["Risatina Subdola"] = {
415262,
415272,
418131,
418132,
418135,
422280,
},
["Fiamme Incombenti"] = {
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
["Ibernazione Sovronirica"] = {
415275,
415277,
},
["Chaingun Visual"] = {
415276,
},
["[DNT] Despawn Phase"] = {
415283,
},
["Frammento Imprevedibile di Pinnatonante, Lama Umida del Cercamaree"] = {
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
["Distribuzione Semi di Fuoco"] = {
415294,
415296,
415302,
},
["Testa Calda"] = {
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
["Germoglio Avvolgente"] = {
415307,
},
["Germinazione Bruciante"] = {
415310,
},
["[DNT] Dowsing - Igira's Watch"] = {
415317,
},
["Summon Murloc You [DNT]"] = {
415321,
415323,
},
["Evocazione: Tu da Murloc"] = {
415322,
415324,
},
["Kill Credit: Larodar [DNT]"] = {
415328,
},
["Cataclisma del Cercamaree"] = {
415339,
415395,
},
["Sogni Esauriti"] = {
415349,
},
["Tempo Caotico"] = {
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
["Più Scosse"] = {
415393,
415394,
},
["Basta Scosse"] = {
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
["Tempesta Fungina"] = {
415404,
415406,
425293,
},
["Tuono del Cercamaree"] = {
415412,
},
["Benevolenza"] = {
415416,
},
["History Viewed [DNT]"] = {
415417,
417249,
},
["Metasogno delle Fiamme"] = {
415419,
},
["Evocazione: Acaro"] = {
415432,
},
["Macchia di Pesce"] = {
415433,
415434,
},
["Dardo Infinito"] = {
415435,
},
["Sabbie Contaminate"] = {
415436,
},
["Canalizzazione Arcana con Portale"] = {
415440,
},
["[DNT] Kill Credit: Bear Cleansed"] = {
415443,
},
["[DNT] Escort: Talked with Maiev"] = {
415447,
},
["Lame Astrali"] = {
415455,
415458,
415463,
415464,
},
["Trasporto Palle di Cannone Pesanti"] = {
415461,
},
["Riavvolgimento!"] = {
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
["Divoratore d'Essenza"] = {
415479,
415673,
415676,
},
["Despawn De-Energize Objects [DNT]"] = {
415485,
},
["Scomparsa Portale della Fenditura"] = {
415490,
},
["Carica Fungina"] = {
415491,
415492,
415493,
415494,
415496,
},
["Fungo Gelatinoso"] = {
415495,
},
["Paramenti del Guariscifaglia"] = {
415497,
},
["Distruzione Bomba"] = {
415500,
415501,
415529,
},
["Medaglie"] = {
415504,
415655,
419953,
466687,
},
["[DNT] Kill Credit: Nolaki Freed"] = {
415505,
},
["Balzo Fungino"] = {
415508,
415509,
415510,
},
["Difesa dell'Albero"] = {
415512,
1287085,
1287101,
},
["[DNT] Tree Defender Aura"] = {
415514,
415542,
},
["Abbraccio del Vagasogni"] = {
415516,
415649,
415651,
},
["Guida Sovronirica"] = {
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
["Mina a Frammentazione"] = {
415521,
415522,
415523,
415524,
},
["Limite Ondate"] = {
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
["Uomo di Vimini delle Ombre"] = {
415536,
415547,
},
["Tempi della Corsa: Anello del Tempio della Vita di Rubino"] = {
415541,
},
["Veicolo Superfioritura"] = {
415546,
},
["Portal Visual [DNT]"] = {
415548,
},
["Bomba di Cenere"] = {
415555,
415556,
415557,
415559,
},
["Cuordilupo"] = {
415558,
},
["[DNT] Wickerman of Shadows Cosmetic"] = {
415563,
},
["Arrow Visual [DNT]"] = {
415565,
415572,
},
["Argento"] = {
415566,
},
["Pozione di Cura del Vagasogni"] = {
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
["Uomo di Vimini delle Fissazioni"] = {
415575,
415577,
},
["[DNT] Wickerman of Delusions Cosmetic"] = {
415578,
},
["[DNT] Skull of Guldan Aura"] = {
415579,
},
["Comunione con la Pietra"] = {
415582,
},
["Binding Visual [DNT]"] = {
415584,
415586,
},
["Vigilanza della Custode"] = {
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
["Destino Incapsulato"] = {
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
["Uomo Vimini delle Spine"] = {
415611,
415612,
},
["Destino Incapsulato Superiore"] = {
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
["Fermacuore"] = {
415623,
415624,
415636,
426420,
426447,
},
["Uomo di Vimini delle Braci"] = {
415629,
415630,
},
["[DNT] Wicker man of Embers Cosmetic"] = {
415631,
},
["[DNT] Felemental Boss Aura"] = {
415634,
},
["Tempi della Corsa: Slalom della Riserva Selvaggia"] = {
415638,
},
["Tempi della Corsa: Volo del Flusso Ardente"] = {
415639,
},
["Tempi della Corsa: Gara sul fiume della Giungla Apicale"] = {
415640,
},
["Tempi della Corsa: Ottovolante degli Uktulut"] = {
415641,
},
["Tempi della Corsa: Rondò di Riposo Alato"] = {
415642,
},
["Tempi della Corsa: Sorvolo dei Freddolesto"] = {
415643,
},
["Tempi della Corsa: Circuito della Riserva Selvaggia"] = {
415644,
},
["Come era Previsto"] = {
415646,
},
["Tempi della Corsa: Circuito del Boschetto Spargisole"] = {
415650,
},
["Tempi della Corsa: Volo nel Pantano"] = {
415652,
},
["Tempi della Corsa: Gara sul Fiume della Gola"] = {
415653,
},
["Tempi della Corsa: Ascesa dei Giardini di Smeraldo"] = {
415654,
},
["Tempi della Corsa: Scatto di Maruukai"] = {
415656,
},
["Tempi della Corsa: Scatto dello Specchio del Cielo"] = {
415657,
},
["Tempi della Corsa: Percorso per le Rapide"] = {
415658,
},
["Tempi della Corsa: Volata della Vastità Azzurra"] = {
415659,
},
["Tempi della Corsa: Slalom della Vastità Azzurra"] = {
415660,
},
["Tempi della Corsa: Ascesa di Vakthros"] = {
415661,
},
["Tempi della Corsa: Giro di Iskaara"] = {
415662,
},
["Tempi della Corsa: Sorvolo delle Terre Gelide"] = {
415663,
},
["Tempi della Corsa: Perimetro dell'Archivio"] = {
415664,
},
["Tempi della Corsa: Volo della Foresta Fluente"] = {
415665,
},
["Tempi della Corsa: Prova del Forte di Tyr"] = {
415666,
},
["Tremore della Terra"] = {
415667,
},
["Tempi della Corsa: Circuito delle Scogliere"] = {
415668,
},
["Tempi della Corsa: Ascesa dell'Accademia"] = {
415669,
},
["Tempi della Corsa: Passeggiata in Giardino"] = {
415670,
},
["Tempi della Corsa: Caverne Intersecanti"] = {
415671,
},
["Rastrelliera dell'Orda di Sangue"] = {
415686,
415687,
415688,
},
["Rastrelliera della Grande Alleanza Gloriosa"] = {
415689,
415690,
415691,
},
["Maiale del Fumo"] = {
415692,
},
["Lancio Bomba Gigante"] = {
415694,
415695,
469363,
471592,
1226597,
1226633,
1226634,
},
["Movimento Bomba"] = {
415696,
},
["Mina di Sangue"] = {
415698,
415700,
415701,
415702,
},
["Scudo Impenetrabile della Luce"] = {
415721,
415722,
},
["Raffica di Dardi dell'Infinito"] = {
415770,
},
["[DNT] Listener"] = {
415772,
},
["[DNT] Large Clue Line Ping"] = {
415779,
415977,
416311,
416471,
416663,
418374,
},
["Catene del Prigioniero di Guerra"] = {
415784,
415785,
},
["Tempi della Corsa: Circuito del Cratere Spezzatempesta"] = {
415789,
},
["Tempi della Corsa: Ascesa di Morqut"] = {
415790,
},
["Tempi della Corsa: Giro del Baratro delle Aquile"] = {
415791,
},
["Tempi della Corsa: Percorso dell'Isola Meridionale"] = {
415792,
},
["Tempi della Corsa: Ottovolante della Caldera"] = {
415793,
},
["Tempi della Corsa: Scatto dell'Isola Proibita"] = {
415794,
},
["Tempi della Corsa: Circuito di Cristallo"] = {
415795,
},
["Tempi della Corsa: Giro della Caldera"] = {
415796,
},
["Tempi della Corsa: Scatto di Zolfo"] = {
415797,
},
["Tempi della Corsa: Slalom Scintillante"] = {
415798,
},
["Tempi della Corsa: Tour di Loamm"] = {
415799,
},
["Tempi della Corsa: Allungo Sulfureo"] = {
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
["Pozione dei Sogni Avvizziti"] = {
415810,
423414,
423416,
},
["Armatura Cerimoniale di Valhalas"] = {
415811,
},
["Usbergo della Disciplina"] = {
415814,
},
["Vesti del Dono di Vita"] = {
415823,
},
["Indumenti Decorosi"] = {
415824,
},
["Incantesimo Apparizione del Capitano della Guardia"] = {
415825,
444462,
},
["Passo dei Sogni"] = {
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
["Armageddon Sacro"] = {
415847,
},
["Ecco a Te, Amico!"] = {
415849,
416105,
},
["Velenfuoco"] = {
415850,
},
["Maledizione delle Braci"] = {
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
["Fuori Sincronia"] = {
415863,
418619,
},
["Ombra dell'Uomo di Vimini"] = {
415864,
},
["Tempi della Corsa: Sorvolo di Vilbosco"] = {
415866,
},
["Tempi della Corsa: Passo Invernale"] = {
415867,
},
["Tempi della Corsa: Spirale di Nordrassil"] = {
415868,
},
["Tempi della Corsa: Passaggio di Hyjal"] = {
415869,
},
["Tempi della Corsa: Gara della Razzovia"] = {
415870,
},
["Tempi della Corsa: Circuito di Valtetra"] = {
415871,
},
["Tempi della Corsa: Giro di Durotar"] = {
415872,
},
["Tempi della Corsa: Tracciato di Torcitele"] = {
415873,
},
["Tempi della Corsa: Deriva di Desolanda"] = {
415874,
},
["Tempi della Corsa: Picchiata nella Grande Fenditura"] = {
415875,
},
["Tempi della Corsa: Rondò di Lamaspina"] = {
415876,
},
["Tempi della Corsa: Slalom di Millepicchi"] = {
415877,
},
["Tempi della Corsa: Sfrecciata delle Rovine di Feralas"] = {
415878,
},
["Tempi della Corsa: Circuito di Ahn'qiraj"] = {
415879,
},
["Tempi della Corsa: Giro di Uldum"] = {
415880,
},
["Tempi della Corsa: Circuito del Cratere di Un'Goro"] = {
415881,
},
["[DNT] Banshee Queen Aura"] = {
415882,
},
["Dono del Lupo da Guerra Bianco"] = {
415887,
},
["Remove 1 Out of Sync Stack [DNT]"] = {
415888,
},
["[DNT] Dragon Isles - Sound Enabler- WAR Machine"] = {
415889,
},
["Lanciabombe"] = {
415893,
415894,
415951,
416725,
417214,
417215,
},
["Spargischegge"] = {
415896,
416476,
416726,
417227,
},
["(DNT) Shadow Channelling"] = {
415897,
},
["Cannone a Rotaia"] = {
415900,
416556,
416728,
417243,
466574,
},
["Raschiacolpi"] = {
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
["Invisibilità di Massa Migliorata"] = {
415945,
},
["[DNT] Credit Event"] = {
415950,
},
["Time Slime Prime Combat Start Conversation [DNT]"] = {
415952,
},
["Barra Abilità Applicazione Tutto Ingranaggi e Bulloni"] = {
415964,
},
["[PH] Cogs  Area Trigger"] = {
415965,
},
["Birre Ribollenti"] = {
415967,
415968,
1220448,
1220492,
1220502,
1220503,
},
["Rimozione Bolle di Valdrakken"] = {
415969,
},
["Avvertimenti dell'Evocatore"] = {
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
["Ingresso Minispedizione"] = {
415983,
},
["Tè di Sbocciapace Dormiente"] = {
416001,
},
["[DNT] Kill Credit: Fel Portal Closed"] = {
416018,
},
["Segnalazione di Lysander"] = {
416036,
},
["Devozione Sognante"] = {
416047,
416120,
416122,
416123,
416127,
416132,
},
["Infilzatura Devastante"] = {
416052,
426765,
},
["Preoccupazione di Lysander"] = {
416061,
416070,
},
["Pozza Marcescente"] = {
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
["Alimentare il Fuoco"] = {
416094,
},
["Sovraccarico Eonico"] = {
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
["Caduta Sovronirica"] = {
416101,
416103,
},
["Dono del Grifone Nero Vorace"] = {
416104,
},
["Recupero Fungino"] = {
416108,
},
["(DNT) Channel: Amber"] = {
416109,
},
["[DNT] Centaur Site Marker Aura"] = {
416119,
},
["Richiamo dei Flussi Temporali"] = {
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
["Estrazione di Viticci di Vilpianta"] = {
416138,
},
["Soffio Temporale"] = {
416139,
},
["Mietitrice - Parla"] = {
416140,
},
["Esposizione della Piaga"] = {
416142,
},
["Piatto di Gruppo Portatile"] = {
416145,
416149,
},
["Red Eyes [DNT]"] = {
416146,
},
["[DNT] Bloodfeast Aura"] = {
416147,
},
["Evocazione: Guardiano dell'Infinito"] = {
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
["Radiosità Temporale"] = {
416182,
416184,
416185,
},
["Prestanza Demoniaca"] = {
416183,
},
["[DNT] Meat Missiles"] = {
416187,
},
["Disattivazione Bottini"] = {
416190,
},
["Trasporto Pezzo di Abominio"] = {
416191,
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
["Dislocato nel Tempo"] = {
416205,
},
["Lancio nella Fenditura"] = {
416208,
},
["[DNT] Meat Rift Impact"] = {
416211,
},
["Coperta di Disegni Irriverenti"] = {
416214,
},
["[DNT] Send Event: Conversation in Shadow Hold's Lower Floor"] = {
416218,
},
["Pietra dell'Anima di Sire Sacramorte"] = {
416219,
416229,
416694,
},
["[DNT] Bloody Time Rift Aura"] = {
416222,
},
["Medicina Nanica"] = {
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
["Proiezione Temporale"] = {
416231,
},
["Tower - Major Find - Clear All + Despawn [DNT]"] = {
416235,
},
["Guardare l'Evoluzione della Storia"] = {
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
["Fenditura del Tempo Collassante"] = {
416261,
},
["Corruzione Infinita"] = {
416263,
416264,
416265,
416266,
416290,
},
["Sfogo Necrotico"] = {
416267,
417404,
},
["Armatura Corrosa"] = {
416268,
418345,
},
["RAF2"] = {
416269,
},
["Onore dei Reietti"] = {
416270,
},
["Vigore dei Reietti"] = {
416272,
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
["Testa Calda Maledetta"] = {
416327,
416331,
416332,
416334,
416335,
},
["Rito del Vilimp di Fuoco Infernale"] = {
416330,
},
["Rito del Vilimp Toccato dal Vuoto"] = {
416336,
},
["Rito del Vilimp Ingannatore"] = {
416339,
},
["Impatto Malefico"] = {
416341,
},
["Rito dell'Imp Demoniaco"] = {
416344,
},
["Rito dell'Imp di Fuocoscuro"] = {
416352,
},
["[DNT] Book Storm"] = {
416353,
},
["Rito dell'Imp di Vilgelo"] = {
416360,
},
["Accolito d'Ombrofuoco"] = {
416361,
},
["[DNT] Book Aura"] = {
416362,
},
["[DNT]Cancel Blue Whelp Intro Conversation"] = {
416363,
},
["Rito dell'Imp Malofuoco"] = {
416364,
},
["[DNT]Cancel Green Whelp Intro Conversation"] = {
416365,
},
["Rito dell'Imp Vincolafatuo"] = {
416366,
},
["[DNT] Book Storm Area Trigger FX"] = {
416367,
},
["Rito dell'Imp di Vilfiamma"] = {
416368,
},
["Gelo Accecante"] = {
416369,
},
["Badile del Mazzuolatore"] = {
416370,
},
["De-Energize Self [DNT]"] = {
416371,
},
["[DNT] Delusion Curse Visual"] = {
416479,
},
["Inferno Scatenato"] = {
416506,
},
["[DNT] Delusion Clone Mirror"] = {
416555,
},
["[DNT] Area Trigger Ping"] = {
416559,
},
["Cuore del Sogno Infuocato"] = {
416560,
},
["Cuore del Sogno Cinereo"] = {
416561,
},
["Cuore del Sogno Fiammeggiante"] = {
416562,
},
["Cuore del Sogno Tormentato"] = {
416563,
},
["Cuore del Sogno Verdeggiante"] = {
416565,
},
["[DNT] Ride Book Vehicle"] = {
416566,
},
["Strappo Pagine"] = {
416592,
420230,
},
["Stratagemma di Xavius"] = {
416615,
},
["Evocazione: Nubetetra"] = {
416616,
},
["[DNT] Nest Interact"] = {
416617,
},
["Bocciolo della Rovina"] = {
416621,
416699,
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
["Apprendimento Principessa Vorquistrasza"] = {
416678,
},
["Spada Corta Intrepida"] = {
416682,
},
["Spada Corta Valorosa"] = {
416683,
},
["Nexus della Rovina Magica"] = {
416684,
},
["Sparafuoco di Smokey"] = {
416685,
},
["Guardiano Sacro"] = {
416687,
},
["Fendicore"] = {
416688,
},
["Mazzuola di Pietra Teschiata"] = {
416689,
},
["Guida del Viandante"] = {
416690,
},
["Purificatore Rinnovato"] = {
416691,
},
["Cappello di Cuoio Consacrato"] = {
416692,
},
["Apprendimento Annuna"] = {
416693,
},
["Apprendimento Pallibrius"] = {
416695,
},
["Apprendimento Somnius"] = {
416696,
},
["Oggetto Identificato"] = {
416697,
},
["Console della Legione Disattivata"] = {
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
["Essenza Necrotica"] = {
416713,
},
["Intensificazione Fiamma"] = {
416714,
419800,
},
["Zona di Detonazione"] = {
416719,
451755,
},
["[DNT] Slain"] = {
416723,
},
["Arma dell'Orda di Sangue"] = {
416731,
},
["Arma della Grande Alleanza Gloriosa"] = {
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
["Teletrasporto: Ulderoth"] = {
416736,
},
["Teletrasporto: Azerira"] = {
416737,
},
["Teletrasporto: Azq'roth"] = {
416738,
},
["Teletrasporto: Terre di Guerra"] = {
416739,
},
["Teletrasporto: A.Z.E.R.O.T.H."] = {
416740,
},
["Mandibole Velenose"] = {
416744,
},
["Veleno di Anub'ar"] = {
416745,
},
["Miasma della Piaga"] = {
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
["Dispetto dei Menethil"] = {
416766,
},
["Rissa Congelata"] = {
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
["Calcio al Cristallo Pulsante"] = {
416784,
},
["[DNT] Trigger Spot"] = {
416786,
},
["Piazzamento Torcia del Raccolto"] = {
416791,
416794,
},
["Lancia Riportata"] = {
416795,
416823,
416824,
},
["Torcia del Raccolto di Scorta"] = {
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
["Botta dello Pterrordattilo"] = {
416810,
},
["Creatura del Sogno"] = {
416811,
420351,
424811,
429610,
434250,
},
["Rimozione Vilpigne"] = {
416815,
},
["Decimazione Infernale"] = {
416817,
},
["Esplosione del Devastatore"] = {
416819,
},
["[DNT] Ice Block Eject All Passengers"] = {
416821,
},
["[DNT] Exit Ice Block"] = {
416822,
},
["Eclissi Lunare"] = {
416827,
416833,
416845,
416855,
1233272,
},
["Marchio del Caos - Copia"] = {
416829,
416830,
},
["Mostruosità Malleabile"] = {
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
["Tempi della Corsa: Manovre di Gilneas"] = {
416839,
},
["Tempi della Corsa: Anello di Loch Modan"] = {
416840,
},
["Tempi della Corsa: Slalom Ardente"] = {
416841,
},
["Tempi della Corsa: Terrore del Crepuscolo"] = {
416842,
},
["Tempi della Corsa: Derby di Ventomorto"] = {
416843,
},
["Tempi della Corsa: Scatto della Foresta di Elwynn"] = {
416844,
},
["Tempi della Corsa: Gala dei Gurubashi"] = {
416846,
},
["Tempi della Corsa: Intercettazione di Forgiardente"] = {
416847,
},
["Tempi della Corsa: Scatto nelle Terre Devastate"] = {
416848,
},
["Tempi della Corsa: Saette nelle Terre Infette"] = {
416849,
},
["Tempi della Corsa: Botte a Baia del Bottino"] = {
416850,
},
["Tempi della Corsa: Volo Notturno a Lanternia"] = {
416851,
},
["Tempi della Corsa: Kaos a Krazzopoli"] = {
416852,
},
["Tempi della Corsa: Rally di Crestarossa"] = {
416853,
},
["[DNT] Frost Giant Dissolve"] = {
416854,
},
["Maledizione d'Ombra"] = {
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
["[DNT] Shadow Fire Cosmetic"] = {
416860,
},
["Metamorfosi del Signore del Terrore"] = {
416862,
},
["Sedile Idolo - Ottieni Bersagli"] = {
416866,
},
["Benedizione della Forgia della Luce"] = {
416871,
},
["Ispirazione della Forgia della Luce"] = {
416872,
416873,
},
["Come Previsto"] = {
416874,
},
["Forgia della Luce"] = {
416876,
},
["Sintonia del Sogno"] = {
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
["Soffio della Terra"] = {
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
["Riparazione Flussi Temporali"] = {
416959,
},
["Val'kyr Intrappolata"] = {
416961,
},
["Rilascio Val'kyr Impura"] = {
416985,
},
["Lancio Val'kyr"] = {
416986,
},
["[DNT] Summon Unborn"] = {
416989,
420227,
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
["Fyr'alath, la Squarciasogni"] = {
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
["Trasmutazione Informazioni"] = {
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
["Lama Selvaggia"] = {
417033,
417121,
417125,
417129,
417248,
},
["Gioco dell'Ingrediente - Attivo"] = {
417034,
},
["AI Lancio Area d'Effetto"] = {
417035,
1308539,
1308565,
1308573,
1308744,
1308760,
1308761,
},
["Gioco dell'Ingrediente Attivo - Annullamento"] = {
417036,
},
["Evocazione: Committente Ingredienti"] = {
417037,
417070,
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
["[DNT] Bolvar Exit Vehicle"] = {
417038,
},
["Benedizione di Freya"] = {
417041,
},
["[DNT] Sentinel React"] = {
417047,
},
["Scagliapietra Profetico"] = {
417049,
417050,
417069,
417139,
417290,
417356,
},
["Un Uomo sul Suo Cavallo"] = {
417055,
},
["Clessidra Infusa"] = {
417124,
417140,
417144,
417153,
417154,
417156,
},
["Paramenti Toccati dalla Luna"] = {
417130,
},
["Rabbia di Fyr'alath"] = {
417131,
417132,
417134,
417138,
420564,
424094,
},
["Raccolta Clessidra"] = {
417133,
},
["Piazzamento Clessidra"] = {
417137,
},
["Aggiunta Ingrediente D"] = {
417143,
},
["Soffio Secco"] = {
417150,
417151,
},
["Sabbia di Clessidra Infusa"] = {
417160,
},
["Aggiunta Ingrediente C"] = {
417163,
},
["Aggiunta Ingrediente B"] = {
417167,
},
["Aggiunta Ingrediente A"] = {
417168,
},
["Tracciamento Progresso"] = {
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
["Più Vento"] = {
417180,
417181,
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
["Iniziazione all'Essere Sacerdoti"] = {
417191,
},
["Basta Vento"] = {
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
["Scatola di Realtà Manomessa"] = {
417205,
},
["Scatola di Realtà Instabile"] = {
417207,
},
["Scatola di Realtà Collassata"] = {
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
["Generazione Base Morte Nemico"] = {
417221,
},
["Despawn and Scene Cleanup [DNT]"] = {
417222,
},
["[DNT] Shadows Curse Visual"] = {
417232,
},
["Guardare l'Evoluzione degli Eventi"] = {
417235,
},
["Pesce di Pinn'dan"] = {
417237,
417241,
417242,
},
["Spawn Scourge Item [DNT]"] = {
417238,
417239,
},
["Creazione Glifo - Pietra dell'Anima di Sire Sacramorte"] = {
417240,
},
["Killed Death Knight You [DNT]"] = {
417244,
},
["Mammuceronte Ancestrale"] = {
417245,
},
["Griglia e Relax"] = {
417246,
},
["Scambio Ittico"] = {
417250,
},
["Evocazione: Frutta"] = {
417253,
417287,
417289,
417291,
422215,
422216,
},
["Poltiglia Perduta"] = {
417254,
417255,
417256,
417257,
417258,
417259,
},
["Riunito"] = {
417260,
},
["[DNT] Clearing the Skies Credit"] = {
417261,
},
["Incontro con Eternus"] = {
417268,
},
["[DNT] Dowsing - Academy Tutorial"] = {
417270,
},
["[DNT] Spellvis for Nirobin's Specs"] = {
417271,
},
["Pergamena della Forma Liquida"] = {
417273,
417277,
},
["Filatterio dello Zelota"] = {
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
["Vortice Acqueo"] = {
417292,
},
["[DNT] Kill Credit: Travard Eternus Chromie"] = {
417295,
},
["Guardare la Storia... di Nuovo"] = {
417296,
},
["[DNT] Flower Wave"] = {
417298,
417588,
},
["Impatto Acqueo"] = {
417301,
},
["[DNT] Dowsing - Tutorial - Zenata Specs Scene"] = {
417306,
},
["Pausa Temporale"] = {
417309,
419298,
},
["Turbinio Bagnato"] = {
417313,
417314,
},
["[DNT] Revive Ping"] = {
417317,
},
["Academy Tutorial Scene Complete [DNT]"] = {
417318,
},
["Gloria all'Alleanza"] = {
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
["Ripulitura Secchio d'Acqua"] = {
417331,
},
["[DNT] Damage Phylactery"] = {
417334,
},
["[DNT] Phylactery Destroyed"] = {
417340,
},
["Tremore della Terra 2"] = {
417344,
},
["Waking Dream Visual"] = {
417351,
},
["Loop Temporale"] = {
417352,
},
["Spirito Reciso"] = {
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
["Impareggiabile"] = {
417360,
},
["Fuga dello Spirito Reciso"] = {
417364,
417366,
},
["Cliffside - Major Find - Clear All + Despawn [DNT]"] = {
417369,
},
["Iniziazione all'Essere Sciamani"] = {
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
["Messaggio Testuale"] = {
417380,
},
["Iniziazione all'Essere Druidi"] = {
417382,
},
["Iniziazione all'Essere Paladini"] = {
417383,
},
["Lancio d'Ombra"] = {
417386,
417496,
1216967,
1243942,
},
["Distintivo dell'Alba d'Argento Potenziato"] = {
417391,
},
["Bordata Aerea"] = {
417393,
417394,
417395,
417396,
},
["[DNT] Cancel Scene"] = {
417398,
422946,
},
["Cosmetic - Sleep Zzz Breakable (Dead Anim)"] = {
417399,
},
["Aura di Attivazione dell'Impeto della Tempesta"] = {
417405,
},
["Veleno di Sangue"] = {
417406,
417409,
1284208,
1284210,
1284470,
1290178,
},
["Giving Farewell [DNT]"] = {
417408,
},
["Sfregio Temporale"] = {
417412,
417413,
417414,
},
["Pauraloc"] = {
417417,
417418,
},
["Pozza di Melma di Azmerloth"] = {
417420,
417421,
},
["[DNT] Dream Teleport"] = {
417422,
421619,
},
["Fontana Evolutiva"] = {
417423,
},
["[DNT] Peace Phase"] = {
417424,
421497,
},
["Forgia della Purificazione"] = {
417426,
417427,
},
["Morso di Fyr'alath"] = {
417431,
417445,
417446,
421506,
},
["Estrazione di Viticci di Vilpianta Grande"] = {
417435,
},
["Sorpresa Spinosa"] = {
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
["Clessidra Accelerante"] = {
417449,
417452,
417456,
417458,
},
["Squarcio del Sogno"] = {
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
["Vivolpy"] = {
417464,
},
["Indicator [DNT]"] = {
417465,
},
["Indicator Visible [DNT]"] = {
417466,
},
["Supporto di Loszkeleth"] = {
417469,
},
["Barriera di Dislocazione"] = {
417474,
417475,
},
["Dislocazione della Cronosequenza"] = {
417481,
},
["Potenziamento Frigido"] = {
417487,
417488,
},
["Detonazione Anestetizzante"] = {
417490,
},
["Criopatia"] = {
417491,
417492,
},
["Prontezza Ultragelida"] = {
417493,
},
["[DNT]Searing Slam Lockout Aura"] = {
417494,
},
["Macchia di Poltiglia"] = {
417497,
},
["Poltiglia Accesa"] = {
417498,
},
["Esame del Terreno"] = {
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
["Alla Polvere"] = {
417507,
1271098,
},
["Semonirico Gigante"] = {
417508,
417526,
417550,
417867,
425848,
},
["Skardyn"] = {
417509,
},
["Rituale del Vilsegugio Faucivuote"] = {
417510,
},
["To Dust (DNT)"] = {
417515,
},
["Checkpoint 5 Signpost [DNT]"] = {
417519,
},
["Visioni di N'zoth"] = {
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
["Rito del Vilsegugio Xorotiano"] = {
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
["Azzardo del Ladro di Tempo"] = {
417534,
417545,
},
["Ragno Schiacciato!"] = {
417535,
417536,
},
["Schiacciamento Ragno - Annullamento"] = {
417538,
},
["[DNT] Ground Check"] = {
417541,
},
["(DNT) Aqir Egg Breaking"] = {
417542,
},
["Rito del Vilsegugio Antoran"] = {
417546,
},
["Rito delle Vilfauci Voraci"] = {
417547,
},
["Proto-Draco dei Cavalieri di Azeroth"] = {
417548,
},
["[DNT] Flame Beam"] = {
417551,
421127,
},
["Velocidraco dei Cavalieri di Azeroth"] = {
417552,
},
["Dracobrado dei Cavalieri di Azeroth"] = {
417554,
},
["Dracondoso dei Cavalieri di Azeroth"] = {
417556,
},
["Kill Credit: Solve the Mystery"] = {
417558,
418438,
},
["Fire on Eye of Ysera [DNT]"] = {
417559,
},
["Scelta Cavalcatura"] = {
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
["Piedi Congelati"] = {
417568,
},
["Vilgurrbllluurrbbblluurrr"] = {
417570,
417573,
417574,
},
["Canalizzazione Dragobestia Verde Attacco di Fuoco"] = {
417572,
},
["Credit Aura [DNT]"] = {
417576,
},
["Kill Credit: Larodar (Aura) [DNT]"] = {
417580,
},
["10.1.5 Secrets - Day 1 - Tutorial - Create Mystery Box"] = {
417584,
},
["Scivolata, Spruzzo e Taglio"] = {
417586,
},
["Stendardo Ardente degli Aspetti"] = {
417591,
},
["Clessidra con Minutaggio"] = {
417592,
},
["Velo Dislocato nel Tempo"] = {
417593,
419566,
},
["Gancio Draconide"] = {
417594,
417597,
},
["Detonazione Esasperante"] = {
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
["Convincimento Primalista..."] = {
417607,
},
["Calice Riportato"] = {
417608,
},
["Apizzazione!"] = {
417609,
},
["[DNT] FX Test Spell"] = {
417613,
},
["Clessidra da Un Minuto"] = {
417618,
},
["Risucchio Blurrgggllbbluub"] = {
417619,
},
["Crescita Invadente"] = {
417622,
},
["Avvolto nell'Ombra"] = {
417623,
417651,
1308499,
1322131,
},
["Caccia all'Alleanza"] = {
417635,
},
["Caccia all'Orda"] = {
417636,
},
["Cimiero Quantico"] = {
417639,
},
["Semonirico Piccolo"] = {
417642,
417643,
417644,
417886,
425872,
},
["Semonirico Maturo"] = {
417645,
417646,
417647,
417885,
425871,
},
["Forza Ardente della Natura"] = {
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
["Treant Carbonizzato"] = {
417667,
1288354,
},
["Treant Rinnovato"] = {
417668,
},
["Tentacolo Enorme"] = {
417671,
417673,
417674,
},
["Menu Epico A"] = {
417672,
},
["Brillio Superiore"] = {
417675,
},
["M.O.D.A.L.I.T.À. Festa"] = {
417677,
},
["Ricombinatore Organico"] = {
417678,
},
["[DNT] Send Start Event"] = {
417679,
1263630,
},
["[DNT] Transform Cards"] = {
417681,
},
["Ingresso nell'Aberrus"] = {
417682,
},
["Richiamo Tentacoli"] = {
417683,
},
["Spargidolore Elettroaccelerato"] = {
417689,
},
["[DNT] Hearthstone Card Pile"] = {
417690,
},
["Uscita dall'Aberrus"] = {
417693,
},
["Evocazioni Teletrasportanti di Oman"] = {
417695,
417696,
},
["Giardino della Corruzione"] = {
417697,
417698,
417704,
417717,
418251,
418252,
418253,
418254,
},
["Voi Non Siete Riparati"] = {
417701,
417721,
},
["Nido di Spinatonante"] = {
417705,
},
["[DNT]DOES NOT WORK Closing Portal"] = {
417707,
},
["Grant Kill Credit"] = {
417708,
},
["Transazione Premurosa e Calorosa"] = {
417709,
},
["Canalizzazione del Potere"] = {
417711,
429116,
},
["Luce Nascente, Notte Calante"] = {
417712,
},
["Luce Nascente, Notte Calante - Giorno"] = {
417714,
},
["Luce Nascente, Notte Calante - Notte"] = {
417715,
},
["Squaaash!"] = {
417718,
},
["Mount, Flying - Proto-Dragon, fire [DNT]"] = {
417720,
},
["Lenti Oculari Cristalline"] = {
417722,
},
["Barra dei Tecnovisori"] = {
417728,
},
["Regolazione Automatica..."] = {
417729,
},
["Pistola ad Ambra 2000, In Attesa di Brevetto"] = {
417732,
},
["Contributo Semonirico Gigante"] = {
417734,
},
["Reticolo Miceliare"] = {
417735,
},
["Cura delle Ginocchia"] = {
417738,
},
["Conto Coperto"] = {
417739,
},
["Contributo Gocce di Smeraldo"] = {
417746,
422824,
},
["Castigo della Forgia della Luce"] = {
417747,
},
["Vento Sferzante"] = {
417748,
},
["Iper Giga-Folgoratore"] = {
417752,
417754,
417757,
},
["Occultamento A"] = {
417756,
},
["Scarnificatore 3000"] = {
417763,
417765,
417767,
417770,
},
["Morso del Terrore Potenziato"] = {
417764,
},
["[DNT]Vapor Lord Power Bar Color"] = {
417766,
},
["Rimozione Occhiali"] = {
417768,
417844,
},
["[DNT]Dreadstalker Power Bar"] = {
417769,
},
["Evocazione: Vilguardia Potenziata"] = {
417774,
},
["Salvatempo"] = {
417776,
417842,
418093,
418176,
419928,
420114,
},
["Base del Filamento"] = {
417779,
},
["Detonazione del Raggio"] = {
417780,
},
["Magnete Molto Grande"] = {
417781,
417813,
},
["Paura dello Schianto"] = {
417782,
},
["[DNT]Druid Portal Kill Credit"] = {
417783,
},
["Segnale Suolo - Minore"] = {
417787,
},
["Segnale Suolo - Maggiore"] = {
417788,
},
["Agonia Mietitrice"] = {
417791,
417794,
417797,
417798,
},
["Tenebre..."] = {
417796,
},
["Sotto al 20% della Salute"] = {
417801,
},
["NAK Test Spell 6 [DNT]"] = {
417804,
},
["Spirito della Cooperazione"] = {
417805,
},
["Scarica Biforcuta"] = {
417808,
},
["Cambiamento del Sogno"] = {
417809,
},
["Occultamento B"] = {
417810,
},
["Occultamento C"] = {
417811,
},
["Ingannatore Temporale"] = {
417814,
},
["Amicizia Prevedibile"] = {
417815,
},
["Item Push - Sundered Shackles Key [DNT]"] = {
417817,
},
["Rimozione Occultamento A"] = {
417818,
},
["Rimozione Occultamento B"] = {
417819,
},
["Rimozione Occultamento C"] = {
417820,
},
["Occultamento D"] = {
417821,
},
["Occultamento E"] = {
417822,
},
["Occultamento F"] = {
417823,
},
["Occultamento G"] = {
417824,
},
["Occultamento H"] = {
417825,
},
["Occultamento I"] = {
417826,
},
["Rimozione Occultamento J"] = {
417827,
417835,
},
["Rimozione Occultamento D"] = {
417828,
},
["Rimozione Occultamento E"] = {
417829,
},
["Rimozione Occultamento F"] = {
417830,
},
["Rimozione Occultamento G"] = {
417831,
},
["Rimozione Occultamento H"] = {
417832,
},
["Rimozione Occultamento I"] = {
417833,
},
["Riavvolgimento Interrotto"] = {
417834,
},
["Seguito di Irathion"] = {
417837,
417841,
},
["Ancoraggio del Filamento"] = {
417839,
},
["Carico di Polline"] = {
417846,
},
["Trasferimento Polline"] = {
417847,
},
["Sgomento"] = {
417855,
},
["Sogno Profondo"] = {
417861,
},
["Aiding the Accord - Time Rifts - Quest Complete [DNT]"] = {
417862,
},
["Cassa Attiva"] = {
417863,
},
["(DNT) Darkness"] = {
417864,
},
["Vellospino"] = {
417868,
},
["Rampicante Spontaneo"] = {
417872,
417873,
417881,
},
["Ripulitura A"] = {
417874,
432370,
},
["Scivolo"] = {
417876,
417895,
459316,
},
["Time Bubble Visual [DNT]"] = {
417878,
},
["Imp Demoniaci"] = {
417884,
},
["Compagno d'Armi"] = {
417887,
},
["Cavalcatempesta di Algar"] = {
417888,
},
["Artiglio Putrido"] = {
417899,
},
["Clessidra da Due Minuti"] = {
417902,
},
["Clessidra da Cinque Minuti"] = {
417903,
},
["Benedizione della Guardia di Tyr"] = {
417904,
},
["Clessidra da Dieci Minuti"] = {
417906,
},
["Clessidra da Trenta Minuti"] = {
417909,
},
["Clessidra da Sessanta Minuti"] = {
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
["Semonirico Attivo"] = {
417921,
},
["(DNT) Light"] = {
417923,
},
["Assalto Infuso d'Ordine"] = {
417926,
417932,
417933,
417936,
},
["Ripulitura B"] = {
417935,
432371,
},
["Sconfitta Cremisi"] = {
417937,
},
["Ira del Valore"] = {
417938,
418568,
418569,
418570,
418571,
418572,
},
["Pietra di Tyr Echeggiante"] = {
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
["Scatto del Gladiatore"] = {
417940,
417941,
},
["Gerithus channel on fire attack [DNT]"] = {
417942,
},
["[DNT] Change Bear Name"] = {
417943,
},
["Vicino a un Fiore"] = {
417946,
},
["Ripulitura C"] = {
417947,
432372,
},
["10.0.7 - promo - WAR Machine - TOY - Dissolve In"] = {
417951,
},
["Epurazione degli Estranei"] = {
417955,
418010,
},
["Green dragon channel, flight fly [DNT]"] = {
417956,
},
["Infuso di Lava"] = {
417958,
},
["Spallacci Quantici"] = {
417963,
},
["Guanti Quantici"] = {
417964,
},
["Corazza Quantica"] = {
417965,
},
["Gambiere Quantiche"] = {
417966,
},
["Spada Quantica"] = {
417968,
1286293,
},
["Mazza Quantica"] = {
417969,
1286292,
},
["Ascia Quantica"] = {
417973,
1286291,
},
["Granspada Quantica"] = {
417974,
1286290,
},
["Grandascia Quantica"] = {
417975,
1286289,
},
["Granmartello Quantico"] = {
417976,
1286288,
},
["Bastone Quantico"] = {
417978,
1286287,
},
["Arma ad Asta Quantica"] = {
417979,
1286277,
},
["Basta Calore"] = {
417980,
417981,
422656,
422659,
},
["Arco Quantico"] = {
417982,
1286286,
},
["Balestra Quantica"] = {
417983,
1286285,
},
["Arma da Fuoco Quantica"] = {
417984,
1286284,
},
["Coltello Quantico"] = {
417985,
1286283,
},
["Minor Find - Only Extra Action Area Triggers [DNT]"] = {
417986,
},
["Paranocche Quantici"] = {
417987,
1286282,
},
["Lame da Guerra Quantiche"] = {
417988,
1286281,
},
["Bacchetta Quantica"] = {
417989,
1286280,
},
["Focus Quantico"] = {
417990,
1286279,
},
["Scudo Quantico"] = {
417991,
1286278,
},
["Calore Delicato"] = {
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
["Frecce Seghettate"] = {
418009,
},
["Amplificazione Vitale"] = {
418011,
418012,
},
["Valutazione Acquisizioni"] = {
418013,
},
["Ceneri del Crepuscolo"] = {
418016,
},
["Dolcetto da Picnic"] = {
418023,
},
["Corruzione di Brandicenere"] = {
418024,
},
["Sigillo dei Corrotti"] = {
418025,
},
["Cucciolo di Cornospina"] = {
418029,
418955,
},
["Richiamo della Sentinella"] = {
418031,
},
["Kill Credit: Grapple Used [DNT]"] = {
418035,
},
["Pinn'dan"] = {
418036,
418939,
},
["Jeepers"] = {
418038,
418931,
},
["Pietrovina"] = {
418039,
418950,
},
["Evocazione: Albero"] = {
418040,
418044,
418048,
424045,
},
["Mortebot 9000"] = {
418041,
418905,
},
["Menu Raro A"] = {
418042,
},
["Menu Comune A"] = {
418043,
},
["Draghetto da Guerra d'Ossidiana"] = {
418045,
418902,
},
["PER L'ORDA!"] = {
418046,
},
["PER L'ALLEANZA!"] = {
418047,
},
["Rubi'no"] = {
418050,
418904,
},
["Attrattore Comune"] = {
418052,
},
["Attrattore Epico"] = {
418053,
},
["Attrattore Raro"] = {
418055,
},
["Menu Raro B"] = {
418064,
},
["Menu Epico B"] = {
418066,
},
["Menu Comune B"] = {
418067,
},
["Menu Raro C"] = {
418068,
},
["Calco della Tavoletta"] = {
418069,
},
["Menu Epico C"] = {
418070,
},
["Sensi di Battaglia"] = {
418071,
419609,
419611,
419616,
},
["Menu Comune C"] = {
418072,
},
["Specchio dei Domani Infranti"] = {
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
["Flussi Temporali Corrotti"] = {
418083,
418092,
},
["Palla di Cannone di Kul Tiras"] = {
418088,
},
["10.1.7 Prologue / 10.2.0 Intro Quest Launch"] = {
418090,
},
["Lancio dei Sogni"] = {
418096,
},
["Presa del Sogno"] = {
418097,
},
["Sogno Leggero"] = {
418098,
},
["Frullato"] = {
418099,
},
["Raccolta del Sogno"] = {
418100,
},
["Mana Potente"] = {
418101,
},
["Falla Temporale"] = {
418102,
418103,
418148,
},
["Contributo"] = {
418104,
418175,
418214,
418215,
418300,
},
["Nathanos Portal [DNT]"] = {
418106,
},
["Selezione dei Danni del Difensore"] = {
418116,
},
["Spinta Valuta"] = {
418117,
418118,
},
["Current Target - Reward World Text [DNT]"] = {
418130,
},
["Gloria all'Alleanza!"] = {
418137,
418152,
},
["Selezione Superiore"] = {
418141,
},
["Il Potere Sarà Mio"] = {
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
["Agguato Cauterizzante"] = {
418153,
418155,
},
["Tempesta di Lame Rotanti"] = {
418159,
418160,
418162,
418171,
},
["Tormenta Zelante"] = {
418161,
418163,
},
["Minor Find Tutorial Energize Area Trigger [DNT]"] = {
418165,
},
["Impeto Vitale"] = {
418166,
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
["Paura Fanatica"] = {
418178,
},
["Piastre del Vendicatore della Luce"] = {
418179,
},
["Armamenti del Vendicatore della Luce"] = {
418181,
},
["Segreti del Culto Senza Nome"] = {
418182,
},
["Lame d'Onice di Sangue"] = {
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
["Vile Gelido"] = {
418188,
},
["Epurazione Vile"] = {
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
["Vampata Infinita"] = {
418200,
},
["Bolla di Pioggia"] = {
418201,
},
["Caduta nel Sogno"] = {
418203,
},
["Cronosfasatura"] = {
418204,
},
["Summon Dream Creature 1 [DNT]"] = {
418205,
},
["Force Cast Summon [DNT]"] = {
418206,
429850,
429851,
},
["Summon Dream Creature 2 [DNT]"] = {
418207,
},
["Catcher 2 [DNT]"] = {
418219,
418221,
447434,
},
["Schianto delle Anime"] = {
418222,
418231,
},
["[DNT] Green Channel"] = {
418223,
},
["Combat Ready [DNT]"] = {
418224,
},
["Trancio del Flagello"] = {
418225,
},
["Protezione dell'Uomo di Vimini"] = {
418228,
418230,
},
["Sciame Amaro"] = {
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
["Vilmannaia"] = {
418257,
},
["We're Walking! [DNT]"] = {
418260,
418349,
},
["Stretta del Vuoto"] = {
418262,
1234560,
1242623,
},
["In Attesa di Chiomabete"] = {
418270,
},
["Aculeo Mietitore"] = {
418271,
418330,
418414,
418415,
419769,
419809,
419811,
419812,
},
["Superfioritura"] = {
418272,
430459,
},
["Override Aura DNT"] = {
418273,
466756,
467107,
467116,
},
["Marchiato dal Tormento"] = {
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
["Frantumazione Blocco Temporale"] = {
418276,
},
["Kill Credit: Time Lock DNT"] = {
418279,
},
["Assalto Supremo"] = {
418280,
},
["[DNT] Create Skip"] = {
418281,
},
["[DNT] Campaign Skip Check"] = {
418282,
},
["Arbodragone Propizio"] = {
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
["Ricordare Garrosh Malogrido"] = {
418306,
},
["Ordinazione!"] = {
418317,
1219198,
},
["Oscurità e Come Scagliarla"] = {
418319,
},
["Cronoraffica"] = {
418328,
418331,
418338,
},
["Trionfo di Gjalerbron"] = {
418329,
},
["Vigore del Re"] = {
418333,
},
["Rovina di Ymiron"] = {
418335,
},
["Polvere Sognante"] = {
418336,
425311,
},
["Martello Cronoforgiato"] = {
418340,
},
["Menu Epico D"] = {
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
["Sovronirico"] = {
418351,
},
["Menu Epico E"] = {
418352,
},
["Menu Raro D"] = {
418353,
},
["Menu Raro E"] = {
418354,
},
["Menu Comune D"] = {
418355,
},
["Menu Comune E"] = {
418356,
},
["Bullone"] = {
418357,
418416,
},
["Sfruttare il Vantaggio"] = {
418359,
418360,
418361,
},
["Fiore Magico"] = {
418397,
422945,
},
["Rain Bubble Spawn [DNT]"] = {
418398,
},
["Evocazione della Pioggia"] = {
418399,
422616,
},
["Summon Rain [DNT]"] = {
418400,
},
["Ripulitura D"] = {
418401,
432373,
},
["Dono delle Terre del Fuoco"] = {
418402,
418403,
423050,
423052,
},
["Cancel: Rain [DNT]"] = {
418404,
},
["Spruzzo di Bolla"] = {
418405,
},
["[DNT] Override Bubble Button"] = {
418407,
},
["[DNT] Final conversation complete"] = {
418409,
418994,
},
["Condotto Verdeggiante"] = {
418410,
418523,
418562,
418579,
},
["When Revenge Burns Green - Blocker Aura [DNT]"] = {
418413,
},
["Luce Bersaglio"] = {
418419,
},
["[DNT]Calamitous Strike"] = {
418421,
},
["Consegna Nota"] = {
418422,
419099,
},
["Evocazione: Imp Potenziato"] = {
418425,
},
["Evocazione: Vilsegugio Potenziato"] = {
418426,
},
["Tutorial - Major Find JUST Excavation Area Trigger [DNT]"] = {
418429,
},
["Ripulitura E"] = {
418432,
432374,
},
["Creazione Tavoletta"] = {
418446,
},
["Mazzuolo Meccanico"] = {
418448,
},
["Viltempesta Potenziata"] = {
418453,
418455,
1279575,
},
["Tradimento Lacerante"] = {
418454,
},
["Morso d'Ombra Potenziato"] = {
418467,
},
["Ululato Perturbante"] = {
418474,
},
["[DNT] Flame Dryad Aura"] = {
418475,
},
["Nutrimento del Sogno"] = {
418478,
418482,
418484,
},
["Rilascio Pezzo"] = {
418479,
},
["Fuoco della Biblioteca"] = {
418502,
},
["Tutorial - Major Find - Clear All + Despawn [DNT]"] = {
418504,
},
["Assign Kill Credit to Player Target ONLY - Points 0 [DNT]"] = {
418512,
},
["Puntamento Bersaglio dell'Idolo"] = {
418517,
465853,
},
["[DNT] Start Scene"] = {
418519,
1223954,
1233371,
1281513,
},
["Balzo del Caos"] = {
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
["Schiacciamento Viscere"] = {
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
["Corteccia Esplosiva"] = {
418534,
418535,
418536,
418537,
418538,
431579,
},
["Evocazione: Inseguitori Maligni"] = {
418540,
418543,
},
["Teletrasporto sulla Vindicaar"] = {
418549,
419500,
423208,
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
["19° Anniversario di WoW"] = {
418563,
},
["Semi della Corruzione"] = {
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
["Tempo Dimezzato"] = {
418573,
418577,
},
["Rogo del Caos"] = {
418578,
418582,
},
["Tempo in Quarti"] = {
418580,
418581,
},
["Metamorfosi Demoniaca - Copia Alex S"] = {
418583,
},
["Fendente di Sabbia"] = {
418588,
},
["Redini Quantiche"] = {
418593,
},
["[DNT] Gnolls Defeated"] = {
418594,
},
["Assign Kill Credit to Player and Group - Points 0 [DNT]"] = {
418596,
},
["Melma Temporale"] = {
418602,
418603,
},
["Fuochi Fatui Benevoli"] = {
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
["Fine Rovinosa"] = {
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
["Armatura Vile Potenziata"] = {
418616,
},
["Backup Vindicaar Teleport [DNT]"] = {
418618,
},
["[DNT] Rotpaw Engaged Credit"] = {
418620,
},
["Devozione Fanatica"] = {
418621,
},
["Raffica Mandibolare"] = {
418622,
418623,
},
["Ripulitura F"] = {
418626,
432375,
},
["Menu Epico F"] = {
418627,
},
["Menu Comune F"] = {
418628,
},
["Menu Raro F"] = {
418629,
},
["Saltatuono Sovronirico"] = {
418630,
418631,
418633,
418638,
},
["Contributo A"] = {
418634,
418646,
418648,
},
["Annullamento Lancio"] = {
418643,
},
["Malattia della Fenditura"] = {
418644,
1250953,
1252698,
1252699,
1252740,
1252908,
},
["Bocciolo dell'Ira Sovronirico"] = {
418652,
},
["Barriera di Rovi Rinnovati"] = {
418653,
},
["Rovi Carbonizzati"] = {
418655,
},
["Gazza Ladra Sovronirica"] = {
418656,
},
["Rovi Brucianti"] = {
418657,
},
["Contributo B"] = {
418660,
418661,
418662,
},
["Contributo C"] = {
418663,
418664,
418665,
},
["Contributo D"] = {
418666,
418669,
418672,
},
["Contributo E"] = {
418667,
418670,
418673,
},
["Contributo F"] = {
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
["Schieramento Bombardieri Nani"] = {
418684,
419634,
419643,
},
["Aiutanti Sovronirici"] = {
418694,
418699,
},
["Guida di R'owch"] = {
418715,
},
["Tempo in Pausa"] = {
418718,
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
["Ripulitura G"] = {
418724,
432376,
},
["Combat Phase - Cancel [DNT]"] = {
418725,
432507,
1227661,
},
["Pause Timer [DNT]"] = {
418726,
},
["Menu Comune G"] = {
418727,
},
["Contributo G"] = {
418728,
418734,
418737,
},
["Menu Raro G"] = {
418729,
},
["Menu Epico G"] = {
418730,
},
["Arzaal Guardian [DNT]"] = {
418731,
418732,
426049,
},
["Raggio Scheggiante"] = {
418733,
418735,
1281789,
},
["Salvataggio A"] = {
418741,
},
["Salvataggio B"] = {
418742,
},
["Salvataggio C"] = {
418743,
},
["Insegnamenti Sovronirici"] = {
418744,
},
["Salvataggio D"] = {
418745,
},
["Salvataggio E"] = {
418746,
},
["Salvataggio F"] = {
418747,
},
["Salvataggio G"] = {
418748,
},
["Salvataggio H"] = {
418749,
},
["Salvataggio I"] = {
418750,
},
["Salvataggio J"] = {
418752,
},
["Ninna Nanna Potente"] = {
418754,
418756,
418759,
424613,
424682,
424683,
},
["Blocco della Metamorfosi"] = {
418760,
},
["Calcaverde Sovronirico"] = {
418769,
418770,
418777,
418786,
419077,
},
["[DNT] Summon T0 - Aura"] = {
418771,
},
["Ripulitura H"] = {
418780,
432377,
},
["Ripulitura I"] = {
418781,
432378,
},
["Ripulitura J"] = {
418782,
432380,
},
["Menu Raro H"] = {
418785,
},
["Contributo H"] = {
418788,
418800,
418801,
},
["Menu Comune H"] = {
418789,
},
["Menu Epico H"] = {
418799,
},
["Difensore della Vera Linea Temporale"] = {
418806,
},
["Private Conversation and Send Event [DNT]"] = {
418809,
},
["Lupi Solitari Sovronirici"] = {
418810,
},
["[DNT] Play Whelp Racing Client Scene"] = {
418811,
},
["Manufatto Perduto nel Tempo"] = {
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
["Con gli Occhiali da Sole di Pedgi"] = {
418826,
},
["Menu Raro I"] = {
418839,
},
["Cacciatori in Branco Sovronirici"] = {
418842,
},
["Grant Pedgi's Sunglasses [DNT]"] = {
418845,
},
["Copritesta del Guerrafondaio"] = {
418848,
418866,
},
["Tonaca del Guerrafondaio"] = {
418849,
},
["Squartatore del Guerrafondaio"] = {
418850,
},
["Borsa di Attrezzature a Piastre del Guerrafondaio"] = {
418851,
},
["Borsa di Equipaggiamenti a Piastre del Guerrafondaio"] = {
418852,
},
["Borsa di Armature a Piastre del Guerrafondaio"] = {
418853,
},
["Pantaloni del Guerrafondaio"] = {
418854,
},
["Borsa di Attrezzature di Maglia del Guerrafondaio"] = {
418855,
},
["Borsa di Equipaggiamenti di Maglia del Guerrafondaio"] = {
418856,
},
["Borsa di Armature di Maglia del Guerrafondaio"] = {
418858,
},
["Gambali Corazzati del Guerrafondaio"] = {
418859,
},
["Gambali Foderati del Guerrafondaio"] = {
418860,
},
["Gambiere del Guerrafondaio"] = {
418861,
},
["Borsa di Completi di Cuoio del Guerrafondaio"] = {
418862,
},
["Borsa di Attrezzature di Cuoio del Guerrafondaio"] = {
418863,
},
["Borsa di Equipaggiamenti di Cuoio del Guerrafondaio"] = {
418864,
},
["Borsa di Armature di Cuoio del Guerrafondaio"] = {
418865,
},
["Grandelmo del Guerrafondaio"] = {
418867,
},
["Borsa di Attrezzature di Stoffa del Guerrafondaio"] = {
418868,
},
["Borsa di Equipaggiamenti di Stoffa del Guerrafondaio"] = {
418869,
},
["Borsa di Armature di Stoffa del Guerrafondaio"] = {
418870,
},
["Cotta di Maglia del Guerrafondaio"] = {
418871,
},
["Casco del Guerrafondaio"] = {
418872,
},
["Menu Epico I"] = {
418873,
},
["Pettorale Corazzato del Guerrafondaio"] = {
418874,
},
["Insegna del Flagello Vittorioso"] = {
418875,
},
["Pacificatore di Valhalas"] = {
418876,
},
["Perforacuori di Valhalas"] = {
418877,
},
["Insegna Utopica"] = {
418878,
},
["Lapide Sollevata"] = {
418879,
},
["Braccio dell'Orrore Sconosciuto"] = {
418880,
},
["Clessidra Titanica"] = {
418881,
},
["Spada Corta del Guardiano dei Titani"] = {
418882,
},
["Guinzaglio del Segugio Sulfureo"] = {
418883,
},
["Scudo del Soggiogatore"] = {
418884,
},
["Sistema di Blocco d'Acciaio"] = {
418885,
},
["Parassita Dentellato"] = {
418886,
},
["Redini del Dominatore della Genia del Flagello"] = {
418887,
},
["Redini del Grifone Nero Vorace"] = {
418888,
},
["Bastone Toccato dalla Piaga"] = {
418889,
},
["Paraspalle del Signore del Fuoco"] = {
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
["Frammento Imprevedibile di Shalamayne"] = {
418895,
},
["Fucile Velocizzato"] = {
418900,
},
["Meccanolama Potenziata dell'Ordine"] = {
418901,
},
["Balestra Settentrionale"] = {
418903,
},
["Fendicarne dello Sciovinista"] = {
418906,
},
["Tonaca dello Sciovinista"] = {
418907,
},
["Borsa di Attrezzature a Piastre dello Sciovinista"] = {
418908,
},
["Borsa di Equipaggiamenti a Piastre dello Sciovinista"] = {
418909,
},
["Borsa di Armature a Piastre dello Sciovinista"] = {
418910,
},
["Pantaloni dello Sciovinista"] = {
418911,
},
["Borsa di Completi di Maglia dello Sciovinista"] = {
418912,
},
["Borsa di Attrezzature di Maglia dello Sciovinista"] = {
418913,
},
["Borsa di Equipaggiamenti di Maglia dello Sciovinista"] = {
418914,
},
["Borsa di Armature di Maglia dello Sciovinista"] = {
418915,
},
["Gambali Corazzati dello Sciovinista"] = {
418916,
},
["Gambali Foderati dello Sciovinista"] = {
418917,
},
["Gambiere dello Sciovinista"] = {
418918,
},
["Borsa di Attrezzature di Cuoio dello Sciovinista"] = {
418919,
},
["Borsa di Equipaggiamenti di Cuoio dello Sciovinista"] = {
418920,
},
["Borsa di Armature di Cuoio dello Sciovinista"] = {
418921,
},
["Cappuccio dello Sciovinista"] = {
418922,
},
["Copritesta dello Sciovinista"] = {
418923,
},
["Grandelmo dello Sciovinista"] = {
418924,
},
["Corazza dello Sciovinista"] = {
418925,
},
["Borsa di Attrezzature di Stoffa dello Sciovinista"] = {
418926,
},
["Borsa di Equipaggiamenti di Stoffa dello Sciovinista"] = {
418927,
},
["Borsa di Armature di Stoffa dello Sciovinista"] = {
418928,
},
["Casco dello Sciovinista"] = {
418929,
},
["Pettorale Corazzato dello Sciovinista"] = {
418930,
},
["Verga Infernale"] = {
418933,
},
["Corno del Lupo da Guerra Bianco"] = {
418934,
},
["Martellaccio Eretico"] = {
418935,
},
["Fendicuore"] = {
418936,
},
["Mano dell'Ordine"] = {
418937,
},
["Spira del Gelo"] = {
418940,
},
["Ascia Divisoria Viloppressa"] = {
418942,
},
["Arma ad Asta Vilinfusa"] = {
418943,
},
["Set: Armatura Cerimoniale di Valhalas"] = {
418944,
},
["Set: Vesti del Dono di Vita"] = {
418945,
},
["Set: Usbergo della Disciplina"] = {
418946,
},
["Set: Indumenti Decorosi"] = {
418947,
},
["Regolatore di Proiezione Energetica"] = {
418948,
},
["Coltello Energetico"] = {
418949,
},
["Spaccaossa Demoniaco"] = {
418951,
},
["Strumento per la Rimozione dei Difetti"] = {
418952,
421659,
},
["Lama Maledetta del Flagello"] = {
418953,
},
["Artigli Logoranti"] = {
418954,
},
["Granmazza Marchiata"] = {
418956,
},
["Grandascia della Burrasca Ossea"] = {
418957,
},
["Grandarco Ammorbato"] = {
418958,
},
["Evocazione: Piantine Nocive"] = {
418960,
},
["Menu Comune I"] = {
418963,
},
["Time-Soaked Aura [DNT]"] = {
418964,
},
["Rilascio Manufatto Perduto nel Tempo"] = {
418965,
},
["Mentalità di Gruppo"] = {
418966,
418970,
},
["[DNT]Cancel All Whelp Daycare Fetch Finale Convos"] = {
418968,
},
["[DNT] Kill Credit - Delay"] = {
418971,
},
["Menu Raro J"] = {
418979,
},
["Menu Epico J"] = {
418982,
},
["Quest - Downbeat Data - Abandon or Complete [DNT]"] = {
418983,
},
["Menu Comune J"] = {
418984,
},
["Ping Owlbear Cub [DNT]"] = {
418987,
},
["Transform into Adult Owlbear [DNT]"] = {
418989,
},
["Maledizione dell'Uomo di Vimini"] = {
418990,
},
["[DNT] Q03 - Dummy Aura"] = {
418998,
},
["Scudo di Sabbia"] = {
418999,
},
["Vessillo del Corridore Bronzeo"] = {
419002,
},
["Amuleto Ingioiellato del Combattente Verdeggiante"] = {
419004,
},
["Anello con Sigillo Ingioiellato del Combattente Verdeggiante"] = {
419005,
},
["Maschera Resiliente del Combattente Verdeggiante"] = {
419006,
},
["Corazza Resiliente del Combattente Verdeggiante"] = {
419007,
},
["Calzoni Resilienti del Combattente Verdeggiante"] = {
419008,
},
["Spalletti Resilienti del Combattente Verdeggiante"] = {
419009,
},
["Guanti Resilienti del Combattente Verdeggiante"] = {
419010,
},
["Stivali Resilienti del Combattente Verdeggiante"] = {
419011,
},
["Bracciali Leggeri Resilienti del Combattente Verdeggiante"] = {
419012,
},
["Cintura Resiliente del Combattente Verdeggiante"] = {
419013,
},
["Copricapo Adamantino del Combattente Verdeggiante"] = {
419014,
},
["Cotta di Maglia Adamantina del Combattente Verdeggiante"] = {
419015,
},
["Gambiere Adamantine del Combattente Verdeggiante"] = {
419016,
},
["Spalline Adamantine del Combattente Verdeggiante"] = {
419017,
},
["Guanti Lunghi Adamantini del Combattente Verdeggiante"] = {
419018,
},
["Stivaletti Adamantini del Combattente Verdeggiante"] = {
419019,
},
["Polsiere Adamantine del Combattente Verdeggiante"] = {
419020,
},
["Cinturone Adamantino del Combattente Verdeggiante"] = {
419021,
},
["Mantello di Stoffabrada del Combattente Verdeggiante"] = {
419022,
},
["Tunica di Stoffabrada del Combattente Verdeggiante"] = {
419023,
},
["Stivaletti di Stoffabrada del Combattente Verdeggiante"] = {
419024,
},
["Guanti di Stoffabrada del Combattente Verdeggiante"] = {
419025,
},
["Cappuccio di Stoffabrada del Combattente Verdeggiante"] = {
419026,
},
["Gambiere di Stoffabrada del Combattente Verdeggiante"] = {
419027,
},
["Spalletti di Stoffabrada del Combattente Verdeggiante"] = {
419028,
},
["Cintura di Stoffabrada del Combattente Verdeggiante"] = {
419029,
},
["Fasce di Stoffabrada del Combattente Verdeggiante"] = {
419030,
},
["Bracciali Foderati di Draconium del Combattente Verdeggiante"] = {
419031,
},
["Pettorale Corazzato di Draconium del Combattente Verdeggiante"] = {
419032,
},
["Guanti Lunghi di Draconium del Combattente Verdeggiante"] = {
419033,
},
["Gambiere Rinforzate di Draconium del Combattente Verdeggiante"] = {
419034,
},
["Elmo di Draconium del Combattente Verdeggiante"] = {
419035,
},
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
["Fel Magic [DNT]"] = {
419049,
},
["Sabbie Rigenerative"] = {
419052,
420532,
},
["Veleno Fuso"] = {
419054,
419056,
427052,
},
["Ping di Oman di Sire Sacramorte"] = {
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
["Decreto del Primo Designato"] = {
419075,
},
["Difensori Sovronirici"] = {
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
["Annullamento Posa"] = {
419085,
},
["Consumo Temporale"] = {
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
["Vincitore - Posa C"] = {
419098,
},
["Winner - Pose 1h"] = {
419101,
},
["[DNT] Kill Credit: Lord Hel'nurath Slain"] = {
419108,
},
["Crescendo Serafico"] = {
419110,
},
["[DNT] RTC: Cinematic Canceled or Completed"] = {
419111,
},
["[DNT] Kill Credit: Lysander Protected"] = {
419112,
},
["Rallentamento Silenziante"] = {
419116,
},
["Play Scene TBB [DNT]"] = {
419120,
},
["Caduta Ardente"] = {
419123,
440473,
},
["Brew Barrel Cosmetic [DNT]"] = {
419131,
},
["Rolling Barrel Cosmetic [DNT]"] = {
419133,
},
["Contrazione del Flusso Temporale"] = {
419136,
},
["[DNT] Kill Credit: Portal Closed"] = {
419137,
},
["[DNT] Exit Boss Instance Aura"] = {
419138,
},
["Avanguardia Gloriosa - Solo Audio"] = {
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
["Parola del Potere: Mrglflurg"] = {
419150,
},
["Area Trigger Circle Visual [DNT]"] = {
419152,
},
["Vilfanatismo"] = {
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
["Urlo Ammonitore"] = {
419157,
},
["Schianto Planetario"] = {
419158,
419507,
419508,
},
["[DNT] Teleport: To Moonwell"] = {
419159,
},
["Creazione Scintilla dei Sogni"] = {
419168,
429179,
},
["Veleno Agonizzante"] = {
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
["Taglio Caotico"] = {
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
["Sete del Culto Senza Nome"] = {
419178,
},
["Ispirazione Coraggiosa"] = {
419179,
},
["[DNT] Quantum Teleport: Location 004"] = {
419180,
},
["[DNT] Summon T2 - Aura"] = {
419192,
},
["Play Scene TTT [DNT]"] = {
419193,
},
["Fuochi Fatui Sovronirici"] = {
419195,
},
["Mostrami"] = {
419197,
},
["Passo del Fuoco Fatuo"] = {
419198,
419222,
},
["Play Scene TPT [DNT]"] = {
419200,
},
["(DNT) Cancel Red Dragon Egg Carrying Aura (MA)"] = {
419208,
},
["Soffio Profanatore"] = {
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
["Sblocco dell'Asilo dei Draghetti"] = {
419215,
},
["[DNT] Fel Corrupted You"] = {
419218,
},
["Distruzione Pietra dell'Anima"] = {
419219,
419642,
419653,
419656,
419905,
420287,
420322,
420323,
},
["Uniforme d'Onice di Sangue"] = {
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
["Fuori Pausa!"] = {
419228,
419319,
},
["[DNT] EAB Spot Unpause"] = {
419233,
419318,
},
["Modalità Analisi"] = {
419234,
423560,
},
["Proliferazione Sovronirica"] = {
419236,
},
["Throw Forge Ember [DNT]"] = {
419238,
},
["Venti Sognanti"] = {
419239,
},
["Vilfalciata"] = {
419241,
},
["Archivi Azerothiani"] = {
419242,
},
["Ironus Reforges [DNT]"] = {
419243,
},
["Fish Guardian [DNT]"] = {
419245,
},
["Carpa Coraggiosa"] = {
419246,
},
["Vesti Arcane degli Alti Studiosi"] = {
419249,
},
["Sword Visual [DNT]"] = {
419250,
},
["Holding Tongs [DNT]"] = {
419251,
},
["Bolla Coraggiosa"] = {
419253,
419272,
419947,
419948,
419950,
419951,
420589,
},
["Protezione di Ysera"] = {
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
["Squartamento del Capoguerra"] = {
419261,
419262,
},
["Nova Orripilante"] = {
419263,
},
["Luce del Leone"] = {
419267,
419268,
},
["Rewinding Time [DNT]"] = {
419269,
},
["[DNT] Screen Effect: Blackout"] = {
419270,
},
["Cronostasi"] = {
419271,
},
["Immolazione Solare"] = {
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
["Breccia Caotica"] = {
419289,
419292,
419370,
},
["Tempofuria"] = {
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
["Attivazione Trivella di Fuoco"] = {
419295,
419296,
},
["Penitenza Definitiva"] = {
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
["Fornitura Elenco"] = {
419325,
},
["Scisma Infinito"] = {
419327,
419328,
},
["Esalazione Bruciante"] = {
419329,
},
["Baluardo del Disordine"] = {
419337,
419338,
},
["Scisma Radiante"] = {
419339,
},
["Urloatroce, Vigore del Capoguerra"] = {
419341,
},
["Scopa Spettrale della Veglia"] = {
419345,
},
["Esalazione di Bronzo"] = {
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
["Vilpietra Friabile"] = {
419355,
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
["Talismano del Curasogni"] = {
419368,
420740,
420750,
420751,
420754,
},
["[DNT]Make Portal Give Credit"] = {
419369,
},
["Bersaglio del Volo Draconico"] = {
419371,
1235384,
},
["Ping Treant [DNT]"] = {
419372,
},
["[DNT] Ping!: Gotcha Back"] = {
419375,
},
["Sostituzione Occhiali"] = {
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
["Supremazia Aerea"] = {
419385,
},
["[DNT] Aerial Supremacy Credit"] = {
419387,
},
["[DNT] Sky Battle Time"] = {
419389,
432310,
},
["Bruciatore Infernale"] = {
419390,
},
["Arcane Explosion Visual"] = {
419391,
455438,
1244362,
},
["Green Dragon Breath at Treant [DNT]"] = {
419392,
},
["Cast Grow at Treant [DNT]"] = {
419395,
},
["Occultamento K"] = {
419397,
},
["Occultamento L"] = {
419398,
},
["Occultamento M"] = {
419399,
},
["Occultamento N"] = {
419400,
},
["Occultamento O"] = {
419401,
},
["Occultamento P"] = {
419402,
},
["Occultamento Q"] = {
419403,
},
["Occultamento R"] = {
419404,
},
["Occultamento S"] = {
419406,
},
["Occultamento T"] = {
419407,
},
["Rimozione Occultamento K"] = {
419408,
},
["Nel Vivo della Battaglia"] = {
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
["Dominio dell'Infinito"] = {
419421,
419423,
},
["Plant Seeds - Firehawk Intercept [DNT]"] = {
419426,
},
["Rappresaglia Ardente"] = {
419429,
419437,
420337,
420420,
},
["[DNT]Lethka Leaves"] = {
419431,
},
["Fonte di Magma"] = {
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
["Radiosità Bronzea"] = {
419447,
},
["Radiosità Infinita"] = {
419448,
421057,
},
["Confronto con Odyn"] = {
419454,
419887,
},
["Trigger Spell and Cancel Auras, conditioned [DNT]"] = {
419456,
424358,
},
["Mortificazione della Carne"] = {
419457,
419462,
419465,
419468,
419469,
419470,
419472,
428596,
},
["Coalescenza Sovronirica"] = {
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
["Rappresaglia Demoniaca"] = {
419473,
},
["Ping Fyrakk [DNT]"] = {
419474,
},
["Cimiero a Piastre Quantico"] = {
419476,
},
["Cimiero di Maglia Quantico"] = {
419477,
},
["Cimiero di Cuoio Quantico"] = {
419478,
},
["Cimiero di Stoffa Quantico"] = {
419479,
},
["Spallacci a Piastre Quantici"] = {
419480,
},
["Spallacci di Maglia Quantici"] = {
419481,
},
["Spallacci di Cuoio Quantici"] = {
419482,
},
["Spallacci di Stoffa Quantici"] = {
419483,
},
["Dragon Breath at Gardener [DNT]"] = {
419484,
},
["Baluardo della Natura"] = {
419485,
420906,
420926,
420953,
432326,
},
["Guanti a Piastre Quantici"] = {
419486,
},
["Guanti di Maglia Quantici"] = {
419487,
},
["Guanti di Cuoio Quantici"] = {
419488,
},
["Guanti di Stoffa Quantici"] = {
419489,
},
["Corazza a Piastre Quantica"] = {
419490,
},
["Corazza di Maglia Quantica"] = {
419491,
},
["Corazza di Cuoio Quantica"] = {
419492,
},
["Corazza di Stoffa Quantica"] = {
419493,
},
["Gambiere a Piastre Quantiche"] = {
419494,
},
["[DNT] Play Scene 02"] = {
419495,
},
["Gambiere di Maglia Quantiche"] = {
419496,
},
["[DNT] Play Scene 03"] = {
419497,
},
["Gambiere di Cuoio Quantiche"] = {
419498,
},
["Gambiere di Stoffa Quantiche"] = {
419499,
},
["Ping Gardener - Firehawk Version [DNT]"] = {
419501,
},
["Bruciatura Infernale"] = {
419510,
},
["Collegamento Temporale"] = {
419511,
419512,
},
["Eruzione Cronale"] = {
419516,
419517,
},
["Introduzione SL"] = {
419518,
},
["Introduzione DF"] = {
419519,
},
["[DNT] Done"] = {
419522,
444463,
444992,
457884,
},
["Tempo Sciolto"] = {
419523,
419524,
419526,
419527,
},
["Intrico Purificante"] = {
419528,
419537,
419538,
419559,
419561,
},
["Mantello Spinoso Sovronirico"] = {
419530,
419535,
419563,
},
["[DNT]Vyranoth Breadcrumb Exit"] = {
419531,
},
["Sapore dell'Infinitè"] = {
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
["Guscio Fuso"] = {
419546,
},
["Metronografo di Melly +++"] = {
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
["Gattini!"] = {
419560,
419562,
},
["Smithing Aura [DNT]"] = {
419564,
1214770,
},
["Grrloc Grandissimo"] = {
419567,
},
["Aggiunta Avviso"] = {
419568,
419592,
427149,
},
["Bartender Blob visual aura [DNT]"] = {
419570,
},
["Borraccia"] = {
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
["Discussione"] = {
419587,
},
["Conversation Trigger"] = {
419593,
},
["Soldato di Magma"] = {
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
["Animazione Inattiva"] = {
419599,
},
["Evocazione: Vulcano"] = {
419601,
},
["Guanti Lunghi del Berserker"] = {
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
["Scudo d'Ombrofuoco"] = {
419626,
},
["[DNT] Show Energy UI"] = {
419628,
},
["Focus dello Scoppiomastro"] = {
419633,
419640,
},
["[DNT] Fire + Smoke Ground Pattern - Cosmetic Channel"] = {
419635,
},
["[DNT] Soulstone One Cooldown"] = {
419641,
},
["[DNT]Ping Suzska Return to Buri"] = {
419644,
},
["[DNT]Remove Peace Phase Aura"] = {
419645,
},
["Canalizzazione Raggio del Vuoto"] = {
419646,
},
["Dislocato Temporalmente"] = {
419648,
},
["Kill Credit - Small [DNT]"] = {
419650,
433414,
},
["Kill Credit - Big [DNT]"] = {
419651,
},
["Vecchio Monastero Scarlatto"] = {
419654,
},
["[DNT] Soulstone Three  Cooldown"] = {
419655,
},
["La Chiave Scarlatta"] = {
419657,
},
["Zampata Bruciante"] = {
419659,
},
["Tempesta di Scintille"] = {
419663,
419665,
419668,
419669,
419709,
},
["Costruzione Torre"] = {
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
["Manichini Meravigliosi"] = {
419682,
419683,
},
["Nutrimento della Fiamma"] = {
419684,
419688,
419693,
},
["Bomba a Onda d'Urto"] = {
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
["Trasformazione di Vyranoth"] = {
419703,
419705,
419712,
419713,
},
["Evocazione: Bruttabomba"] = {
419714,
419721,
},
["Posizione Sopraelevata"] = {
419715,
465420,
1256574,
},
["Set: Vesti Aggiuntive del Campione dei Reietti"] = {
419716,
},
["Scene Cleanup [DNT]"] = {
419718,
},
["Unpause and Cleanup [DNT]"] = {
419719,
},
["Portale Temporale: Rocca della Notte"] = {
419720,
},
["Anelli di Fumo"] = {
419723,
},
["Abbandono Scenario Rocca della Notte"] = {
419725,
},
["BruttaBUM!"] = {
419726,
},
["Default Stance"] = {
419729,
},
["Via di Qua"] = {
419730,
1257208,
1257777,
},
["Fine Scenario Rocca della Notte"] = {
419733,
},
["Anello Animoso"] = {
419734,
},
["Bocciolino"] = {
419736,
1256746,
},
["Amuleto dei San'layn"] = {
419738,
},
["Anello con Sigillo del Teurgo"] = {
419739,
},
["Evocazione: Elementali del Vapore"] = {
419740,
},
["Banana Mitica"] = {
419741,
419831,
},
["Nube di Vapore"] = {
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
["Anomalia Dimensionale"] = {
419751,
419993,
419994,
419998,
419999,
420192,
},
["Munizioni Sintonizzate"] = {
419755,
},
["Segnale di Nuo"] = {
419757,
},
["Spalle"] = {
419762,
419764,
419766,
419767,
420063,
420064,
420065,
420066,
},
["Barriera a Buccia"] = {
419763,
},
["[DNT] Soulstone Focus Cosmetic"] = {
419765,
},
["Tentolletico"] = {
419768,
419772,
419777,
1257187,
1257188,
1257189,
1257215,
1257232,
},
["Piccola Alazzurra"] = {
419773,
},
["[DNT] Slime Glob Looted Event"] = {
419776,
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
["Proiettili Rossi"] = {
419787,
419788,
},
["Turbine di Venti Impetuosi"] = {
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
["Controllo Completo!"] = {
419806,
420177,
},
["Disastro di Stile"] = {
419807,
},
["[DNT]Big Banana Missile Target Stalker"] = {
419808,
},
["[DNT] On Looted Send Event"] = {
419813,
419816,
},
["Set: Vessillo dell'Accolito dell'Infinito"] = {
419820,
421485,
421486,
421487,
},
["Falò Acceso"] = {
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
["Fiamma della Rovina"] = {
419836,
},
["[DNT] Give 1 Stack"] = {
419837,
},
["[DNT] Give 15 Stacks"] = {
419838,
},
["Assalto di Pietra"] = {
419846,
},
["Proiettili di Bronzo"] = {
419848,
419850,
},
["Tiro Infuso: Base"] = {
419853,
},
["[DNT] Moon Pool"] = {
419854,
},
["Bevanda Squisita"] = {
419855,
},
["Bomba del Teletrasporto"] = {
419856,
419857,
419862,
419864,
},
["Tiro Infuso: Rosso"] = {
419858,
},
["Tiro Infuso: Nero"] = {
419859,
},
["Riparazione Badile"] = {
419860,
419869,
},
["Slancio Fulminante"] = {
419870,
419871,
461590,
},
["Conficcamento Badile"] = {
419874,
419881,
},
["Aura Eco di Bronzo"] = {
419878,
},
["Tiro Infuso"] = {
419883,
},
["[DNT] Smoldering Bulb Visual"] = {
419884,
},
["Bomba Sciogli-Equipaggiamento"] = {
419885,
419901,
419912,
419913,
419917,
},
["[DNT] Extingiushed Bulb Visual"] = {
419886,
},
["Bucce di Banana"] = {
419893,
419896,
419898,
},
["Buccia di Banana"] = {
419899,
},
["[DNT] Update Interactions - Bulb"] = {
419904,
},
["Giocatore Veterano"] = {
419907,
419916,
},
["Giro!"] = {
419908,
419927,
},
["[DNT] Summon Rocks"] = {
419909,
419910,
419915,
},
["Trasporto Frammento di Macigno"] = {
419914,
},
["Lancio Frammento di Macigno"] = {
419918,
},
["Potenziamento Sovronirico"] = {
419919,
419921,
},
["La Tempesta"] = {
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
["Interruzione Azione"] = {
419925,
},
["[DNT] Time Rift Body Catcher Perimeter Area Trigger Visual"] = {
419932,
},
["[DNT] Chronoforged Hammer Ironus"] = {
419933,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
