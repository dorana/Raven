local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "itIT" then return end

local spells = {
["[DNT] Severum Corpse Visual"] = {
1264470,
},
["Quasi Esaurito"] = {
1264471,
},
["test (Hufton)"] = {
1264473,
},
["Fotocamera per Finali"] = {
1264476,
1264477,
1264726,
},
["Fauce Scattante"] = {
1264490,
1264491,
1264708,
1270395,
},
["Scambio Cercatore"] = {
1264493,
},
["Aspirazione della Potenza del Vuoto"] = {
1264495,
},
["Elusione..."] = {
1264500,
1264624,
},
["Scambio Cercatore (Immobilizzazione)"] = {
1264509,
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
["Sovraccarico..."] = {
1264537,
1264629,
},
["Scossa Tellurica"] = {
1264540,
},
["Veleno Divino"] = {
1264541,
},
["Maintain Summon - Wankani [DNT]"] = {
1264546,
1264547,
},
["[DNT] Level Up Houses - Cover"] = {
1264549,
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
["Pioggia Rancida"] = {
1264553,
1264559,
1264598,
1264723,
1264761,
},
["[DNT] Disappearing Platform Object Summon"] = {
1264558,
},
["[DNT] Disappearing Platform"] = {
1264560,
},
["Barriera d'Energia"] = {
1264564,
1264590,
1264594,
1291278,
},
["Ricettacolo dei Solealto"] = {
1264567,
},
["Aggiunta Cristallo Etercaricato Ambientale al Magazzino"] = {
1264573,
},
["Conditional Emote - Meditate [DNT]"] = {
1264577,
},
["Usa - Solo Corpo Superiore"] = {
1264580,
},
["Legends - Relic 07 - Ancient Visionstone - Dark Nights [DNT]"] = {
1264591,
},
["Barriera d'Ombrolaser"] = {
1264595,
},
["[DNT] Invisible Platform Nudge"] = {
1264596,
},
["[DNT] Platform Despawn Nudge Trigger"] = {
1264597,
},
["Riflesso Sfasato"] = {
1264603,
},
["Dragofalco Piccino"] = {
1264611,
},
["Eco della Maledizione Perenne"] = {
1264613,
1264626,
1264709,
},
["Richiamo Silvano"] = {
1264614,
1264618,
1264680,
},
["Guanti Spaccatutto della Sentinella"] = {
1264616,
1264620,
1264981,
},
["Bruno Battagliero"] = {
1264621,
},
["Flag [DNT]"] = {
1264622,
},
["Prescelto della Dea"] = {
1264633,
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
["Scattino di Pangolino"] = {
1264648,
1264656,
1264982,
},
["Falcetto di Forgiasole"] = {
1264651,
},
["[DNT] Twister Charge"] = {
1264654,
},
["Riattivazione Globo"] = {
1264668,
1270251,
},
["Lancio Inverso Copia Armi"] = {
1264669,
},
["Increase Blessing by 1 [DNT]"] = {
1264679,
},
["Vision VFX for Creatures in Vision [DNT]"] = {
1264682,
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
["Assalto Divorante"] = {
1264687,
},
["Cieli in Caduta"] = {
1264688,
},
["Pozione della Fase del Vuoto"] = {
1264689,
},
["Patto del Recesso"] = {
1264690,
},
["Dono Naturale"] = {
1264691,
},
["Criogelo"] = {
1264697,
},
["Shadow Phalanx Cosmetic"] = {
1264700,
1264701,
1264702,
1264703,
1264768,
},
["[DNT] Anim Replacement"] = {
1264706,
1265096,
1282568,
},
["[DNT] [TEST] Initial Decor Unlocked"] = {
1264707,
},
["[DNT] Remove Arcane Acrobatics"] = {
1264710,
},
["Tintura Ferroscuro"] = {
1264712,
1265112,
},
["Tintura Bianco Ossa"] = {
1264713,
},
["[DNT] Rescued Wankani Teleport in"] = {
1264714,
},
["Tintura Viola del Kirin Tor"] = {
1264715,
},
["Tintura Verde Acqua del Vortice"] = {
1264717,
},
["Ragazza Furbissima"] = {
1264718,
1264724,
1264978,
},
["Tintura Blu dell'Alleanza"] = {
1264719,
},
["Tintura Verde Lussureggiante"] = {
1264720,
},
["Tintura Oro"] = {
1264721,
1264760,
},
["Tintura Zucca di Elwynn"] = {
1264722,
},
["Tintura Rosso Sbocciafuoco"] = {
1264725,
},
["Croccantino"] = {
1264733,
},
["Pozzo della Tempesta"] = {
1264762,
},
["AI Brain - Devouring Host - Spell Visual: ChannelCastDirected (Hufton)"] = {
1264763,
},
["[DNT] Aggro LT"] = {
1264766,
},
["Murale Deturpato"] = {
1264767,
},
["Danza della Driade"] = {
1264776,
},
["Pietra Runica Antica"] = {
1264779,
},
["Punte Letali"] = {
1264781,
1264783,
},
["Murale Fatiscente"] = {
1264784,
},
["Flag Tracking Quest - 93560"] = {
1264785,
},
["Murale Dimenticato"] = {
1264786,
},
["Pergamena Consumata"] = {
1264789,
},
["Sguardo della Viverna"] = {
1264792,
},
["Zoccoli e Lame"] = {
1264797,
},
["Channel: Hold Amani Skewer [DNT]"] = {
1264798,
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
1269322,
},
["Death Knight Unholy 12.0 Class Set 2pc"] = {
1264803,
},
["Death Knight Unholy 12.0 Class Set 4pc"] = {
1264804,
1271195,
},
["Demon Hunter Havoc 12.0 Class Set 2pc"] = {
1264805,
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
["[DNT] Chest Looted Event"] = {
1264814,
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
["Demon Hunter Devourer 12.0 Class Set 4pc"] = {
1264882,
},
["Salvataggio di Ani"] = {
1264883,
1264884,
1264893,
},
["Tintura Nero Obsidio"] = {
1264885,
},
["Tintura Grigio Stromheim"] = {
1264886,
},
["Tintura Grigio Giglio del Vespro"] = {
1264889,
},
["Tintura Blu di Zephras"] = {
1264891,
},
["Tintura Blu Mezzanotte"] = {
1264894,
},
["Tintura Blu di Nazjatar"] = {
1264895,
},
["Possesso Giocattolo"] = {
1264896,
},
["Abbraccio del Dolore"] = {
1264897,
1264898,
1264900,
1264906,
1320933,
},
["Spirito del Boschetto"] = {
1264899,
1264905,
1264911,
},
["Chakram della Luce Lunare"] = {
1264902,
1264946,
1264949,
1266081,
1266082,
},
["Lama Radiosa"] = {
1264903,
},
["Requiem del Crepuscolo"] = {
1264904,
1266096,
},
["Ritorno al Villaggio con Ani"] = {
1264908,
},
["Clone (Evocazione)"] = {
1264910,
},
["Tintura Betulla Semplice"] = {
1264912,
1277205,
},
["Tintura Betulla delle Alture"] = {
1264913,
1277204,
},
["Tintura Marmo degli Alti Nobili"] = {
1264914,
},
["[DNT] Dead Scar Notes"] = {
1264915,
},
["Tintura Marrone Mesquite"] = {
1264916,
1277209,
},
["[DNT] Dath'Remar Plaque"] = {
1264917,
},
["[DNT] Profane Research"] = {
1264918,
},
["[DNT] Hawkstrider Husbandry"] = {
1264919,
},
["Tintura Boscoscuro"] = {
1264921,
1277215,
},
["[DNT]Void Gate"] = {
1264922,
},
["Tintura Terra d'Ombra Pallida"] = {
1264924,
1277208,
},
["Prop Hunt - Tutorial Chair Demo 01"] = {
1264925,
},
["Tintura Mogano"] = {
1264926,
1277206,
},
["Tintura Cuordilegno"] = {
1264928,
1277210,
},
["[DNT] House Purchased with Tocho"] = {
1264932,
},
["[DNT] House Purchased with Lyssabel"] = {
1264935,
},
["Tintura Oro Scuro"] = {
1264936,
1265111,
},
["Tintura Marrone dei Terrigeni"] = {
1264938,
},
["Tintura Marrone Pelle di Kodo"] = {
1264940,
},
["Tintura Tortora di Vol'dun"] = {
1264942,
},
["Tintura Ruggine di Porto Paranco"] = {
1264944,
},
["Tintura Marrone dei Mordilegno"] = {
1264945,
},
["Crescendo Cosmico"] = {
1264948,
},
["Tintura Bulboterro"] = {
1264950,
},
["Tintura Rame"] = {
1264952,
1265114,
},
["Prop Hunt - Tutorial Chair Demo 02"] = {
1264953,
},
["Tintura Bronzo"] = {
1264954,
1265115,
},
["Tintura Sabbia di Kalimdor"] = {
1264955,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy02.m2"] = {
1264956,
},
["Add Player Housing Reaction Dialog (DNT)"] = {
1264959,
1265023,
1270566,
1270575,
1270584,
1270596,
1270605,
1270607,
1270612,
1270613,
1270614,
1270615,
1274137,
1274143,
1274146,
1274149,
1274151,
1274154,
1274155,
1274157,
1274159,
1274162,
1275050,
1275538,
},
["Prop Hunt - Tutorial - Become a Chair 01"] = {
1264961,
},
["[DNT] Override Name"] = {
1264964,
1307591,
1320817,
1320818,
1320819,
1320820,
1320821,
1320822,
1320823,
},
["Comando Radioso"] = {
1264966,
1264969,
},
["Presenza Velata"] = {
1264974,
},
["12.0.5 Event - Prop Hunt - Prop - Clipboard"] = {
1264977,
},
["Cancello del Maleficio"] = {
1264979,
1264983,
1264984,
1264986,
1265316,
1265333,
1265335,
1265339,
},
["Miasma Avvizzente"] = {
1264987,
1264989,
},
["Predatore Mantolume Zampaneve"] = {
1264988,
},
["Coltello Flagellante"] = {
1264990,
1265591,
},
["Ingegno"] = {
1264992,
1265701,
1265702,
1265703,
1265704,
1265705,
1265706,
1265707,
1265708,
},
["Grinta dell'Artigiano"] = {
1264998,
1265812,
},
["Creazione Multipla"] = {
1265004,
1265594,
1265599,
1265601,
1265602,
1265603,
1265604,
1265606,
1265607,
1265608,
},
["Competenza"] = {
1265005,
1265006,
1265683,
1265684,
1265685,
1265686,
1265687,
1265688,
1265690,
1265691,
1265716,
1265717,
1265718,
1265719,
1265732,
},
["[DNT] Sheet Music"] = {
1265007,
},
["Passo Lampo"] = {
1265008,
},
["Prop Hunt - Tutorial - Become a Chair 02"] = {
1265010,
},
["Squarcio Esplosivo"] = {
1265012,
},
["Impostazione Interstiziale 02"] = {
1265017,
},
["Inno Cosmico"] = {
1265019,
},
["12.0.5 Event - Prop Hunt - Prop - Clipboard (Despawn)"] = {
1265022,
},
["Test Spell 5 [DNT]"] = {
1265024,
1328505,
},
["[DNT] Bridge Active"] = {
1265029,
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
["Affilatura Perfetta"] = {
1265052,
},
["Tintura Grinfiaferro"] = {
1265077,
1265113,
},
["Tintura Verde Ramargento"] = {
1265078,
},
["Tintura Verde Un'Goro"] = {
1265079,
},
["Tintura Verde di Acquemorte"] = {
1265080,
},
["Tintura Verde Muschio di Tomba"] = {
1265081,
},
["Tintura Verde Colli Bradi"] = {
1265082,
},
["Tintura Fucsia della Landa Fatua"] = {
1265084,
},
["Tintura Viola del Vuoto"] = {
1265085,
},
["Tintura Lilla Cantanotte"] = {
1265086,
},
["Tintura Arcavino"] = {
1265087,
},
["Tintura Ametista Baccaluna"] = {
1265088,
},
["Tintura Prugna dei Reietti"] = {
1265089,
},
["Tintura Rosso dell'Orda"] = {
1265091,
},
["Tintura Rosa Gilneano"] = {
1265092,
1265121,
},
["Tintura Rosso Magareale Profondo"] = {
1265093,
1265122,
},
["Tintura Noce delle Entroterre"] = {
1265094,
},
["Tintura Rosso Papavero"] = {
1265097,
},
["Tintura Sogno di Smeraldo"] = {
1265098,
},
["Tintura Tempestacciaio"] = {
1265099,
1265116,
},
["Tintura Acciaio di Kul Tiras"] = {
1265100,
1265117,
},
["Tintura Verde Acqua dei Saggi delle Maree"] = {
1265101,
},
["Tintura Legno di Pino"] = {
1265102,
1277200,
},
["Tintura Marrone Chiaro della Quercia Sacra"] = {
1265103,
1277201,
},
["Tintura Oro degli Zandalari"] = {
1265104,
1265119,
},
["Tintura Ottone"] = {
1265105,
1265120,
},
["Tintura Giallo Sabbiafurente"] = {
1265106,
},
["Tintura Giallo Erbasole"] = {
1265107,
},
["[DNT] Decimus Flight Transform"] = {
1265108,
1265110,
},
["Tintura Oro delle Savane"] = {
1265109,
},
["[DNT] Shadow Smoke Eyes"] = {
1265118,
},
["Decifrazione Saggezza Oscura"] = {
1265125,
1265158,
1267051,
1267052,
1267053,
1267061,
1267062,
},
["Ramo di Essenza Rigogliosa"] = {
1265127,
},
["Portamene un'Altra"] = {
1265129,
1265138,
1265141,
},
["Lince da Battaglia"] = {
1265130,
1265134,
},
["Colpo d'Ala di Vaelgor"] = {
1265131,
1265139,
1265143,
1265146,
1280434,
},
["Velocità Prosciugata"] = {
1265132,
},
["Barile Vuoto"] = {
1265133,
1265307,
1265351,
},
["Ritorno Sanguigno"] = {
1265135,
},
["12.0 Delves - TwilightsBlade02 - V02 - Lever: Door Interact (Hufton)"] = {
1265136,
},
["Visita dell'Alloggio"] = {
1265142,
1271410,
1271411,
1271640,
},
["Ani Mounts Lynx [DNT]"] = {
1265149,
},
["Guida Lince"] = {
1265226,
},
["Corno Cinereo del Custode Caduto"] = {
1265309,
1265311,
1265312,
1265313,
},
["Scarica Accecante"] = {
1265317,
1265320,
},
["[DNT] Cosmetic Stun"] = {
1265318,
},
["Stato dello Scintinucleo"] = {
1265321,
1265322,
1265324,
},
["Pantano della Disperazione"] = {
1265325,
1265369,
},
["Spina della Fioritura"] = {
1265326,
},
["Aura Dissacrata"] = {
1265327,
},
["[DNT] Cosmetic - Holding Drumstick"] = {
1265328,
},
["Pantano Dissacrato"] = {
1265329,
},
["Respiro di Halazzi"] = {
1265330,
},
["Scudo dell'Albero Guardiano"] = {
1265336,
1282103,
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
["Ritorsione dell'Albero Guardiano"] = {
1265342,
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
["Lancia di Russula"] = {
1265347,
},
["[DNT] Mages Arrive Vignette"] = {
1265348,
1265350,
},
["Indiscutibilmente Forte"] = {
1265353,
},
["Bevirabbia"] = {
1265356,
1265403,
},
["Rovina Sfrenata"] = {
1265357,
1299944,
},
["Uccidere o Morire"] = {
1265361,
1265598,
1265600,
1265641,
1265645,
1265646,
},
["Ruggito Oscuro"] = {
1265362,
},
["[DNT] Cosmetic - Rummaging Through Objects"] = {
1265366,
1265367,
},
["Pantano Consacrato"] = {
1265370,
},
["Aura Consacrata"] = {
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
["Anatema delle Fiamme"] = {
1265378,
},
["Aspirazione di Energia"] = {
1265380,
1265383,
1265404,
1265405,
1265407,
1265408,
1279965,
1279966,
1287476,
1287483,
1300736,
1300737,
1300738,
},
["Abilitato"] = {
1265393,
},
["Piccolo Cercaprede"] = {
1265397,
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
["Nota di Disperazione"] = {
1265418,
1265420,
1265469,
1265584,
},
["Note di Disperazione"] = {
1265419,
},
["Canto Funebre di Disperazione"] = {
1265421,
1265422,
1265424,
1265997,
1266638,
},
["Raggio Discordante"] = {
1265426,
1265427,
1265463,
1265464,
1265468,
1265585,
1266478,
1266481,
1266490,
1267142,
1281376,
},
["Catalogazione Veicolo"] = {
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
["Zampata di Lince"] = {
1265475,
},
["Lancio Frammento di Pietra del Giuramento"] = {
1265476,
},
["Furia di Halazzi"] = {
1265479,
1301600,
},
["[DNT] Talking Head: ZA Scenario C3 S1"] = {
1265480,
},
["Sete di Sangue della Natura"] = {
1265481,
1265485,
},
["[DNT] Cancel Vehicle Aura"] = {
1265483,
},
["[DNT] Add \"Go Home\" Need"] = {
1265486,
},
["Flagellazione Spirituale"] = {
1265488,
1265495,
1265496,
1265501,
},
["[DNT] Add \"Close Up Shop\" need / advert"] = {
1265489,
},
["Pietra del Giuramento Saltellante"] = {
1265494,
},
["[DNT] Cosmetic - Ball & Chain (Inherit Alpha/Visuals)"] = {
1265498,
},
["[DNT] Force Reaction - Murlocs are Ambient"] = {
1265502,
},
["Coro Tetro"] = {
1265504,
1265505,
1265512,
1265519,
1265589,
1265689,
1267064,
1271666,
},
["[DNT] Attack Aura"] = {
1265507,
},
["Barlume Maligno"] = {
1265511,
},
["Bolla di Permagelo"] = {
1265517,
},
["Supporto all'Evocazione"] = {
1265524,
},
["PH: Prop Hunt - 2 players"] = {
1265526,
},
["Consiglio Ingegnoso"] = {
1265528,
},
["Recupero Essenza"] = {
1265533,
1265535,
1267126,
1267135,
1309979,
},
["[DNT] Add Checker"] = {
1265536,
},
["Beccofiamma"] = {
1265539,
},
["Ferite Annerite"] = {
1265540,
},
["Miseria Interminabile"] = {
1265543,
},
["Scatto Predatorio"] = {
1265544,
},
["Portale: Ritorno a Lunargenta"] = {
1265546,
},
["Brivido del Sangue"] = {
1265547,
},
["KC: Summoning Complete [DNT]"] = {
1265548,
},
["Verso la Luce"] = {
1265549,
1265595,
},
["[DNT] Add Sit Advert"] = {
1265550,
},
["Furto della Scorta"] = {
1265562,
},
["[DNT]Arcane Hands"] = {
1265564,
},
["Coraggio del Razziatore di Reliquie"] = {
1265565,
},
["Anima Irrequieta"] = {
1265566,
1292744,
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
["Raccolta Maschera di Akil'zon, Loa della Vittoria"] = {
1265622,
},
["Fuochi Fatui"] = {
1265624,
1265885,
},
["Prescelto della Progenie del Gelo"] = {
1265630,
1265632,
1265633,
1265635,
1265637,
1265639,
1265640,
},
["[DNT] Void Portal Beam"] = {
1265638,
1265642,
1265643,
},
["Monologo Stordente"] = {
1265644,
},
["Potenziamento Altare"] = {
1265648,
1265853,
1266357,
1277676,
},
["Grinta da Alchimista Artigianale"] = {
1265667,
},
["Grinta da Fabbro Artigianale"] = {
1265668,
},
["Grinta da Incantatore Artigianale"] = {
1265669,
},
["Grinta da Ingegnere Artigianale"] = {
1265670,
},
["Grinta da Orefice Artigianale"] = {
1265671,
},
["Grinta da Conciatore Artigianale"] = {
1265672,
},
["Grinta da Runografo Artigianale"] = {
1265673,
},
["Grinta da Sarto Artigianale"] = {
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
["Abbandono Rituale"] = {
1265761,
},
["Credit Area Trigger Visual [DNT]"] = {
1265762,
},
["Passo Radicale"] = {
1265764,
},
["Braci di Nihilam"] = {
1265770,
1265772,
1265774,
},
["Un Po' di Giardinaggio della Fioritura di Luce"] = {
1265773,
},
["Occhi di Antenorian"] = {
1265777,
},
["Abbandono Sito Rituale"] = {
1265782,
},
["Editto del Santuario: Uccisione"] = {
1265783,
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
["Assalti Implacabili"] = {
1265787,
1265794,
1265795,
},
["Curse of Exhaustion [NYI]"] = {
1265797,
},
["Morbo della Debolezza"] = {
1265799,
1271748,
1271798,
1271803,
},
["Acciaio Temperato"] = {
1265800,
},
["Viaggiatore Abituale"] = {
1265801,
1271712,
},
["Stelle Frantumanti"] = {
1265802,
},
["Gorefiend's Avarice [NYI]"] = {
1265803,
},
["Piuma Ombrale"] = {
1265805,
1265808,
1265809,
},
["Beneficiario Infernale"] = {
1265810,
1272114,
},
["Bocca Fetida"] = {
1265813,
1307124,
},
["Grinta da Erbalista Artigianale"] = {
1265814,
},
["Grinta da Minatore Artigianale"] = {
1265815,
},
["Spira Letale Migliorata"] = {
1265816,
},
["Grinta da Scuoiatore Artigianale"] = {
1265817,
},
["Bestia Vendicativa"] = {
1265818,
},
["Decrease Blessing by 1 [DNT]"] = {
1265821,
},
["[DNT] Void Power Credit - T1"] = {
1265824,
1265837,
},
["Salva Stellare"] = {
1265826,
},
["[DNT] Void Essence Tracker"] = {
1265827,
},
["Arterie Arcana"] = {
1265829,
},
["[DNT] Void Power Credit - T2"] = {
1265838,
1265846,
},
["[DNT] Flower Bloom Trigger"] = {
1265845,
},
["[DNT] Summon Beach Chair"] = {
1265858,
},
["Risolutezza Frigida"] = {
1265859,
},
["Fame Frigida"] = {
1265860,
},
["Becchino"] = {
1265861,
1265862,
1265863,
1265935,
1279356,
},
["[DNT] Kill Credit: Fallow Altar"] = {
1265865,
},
["Spazzata Azzurra"] = {
1265867,
1265871,
1265872,
1279796,
},
["Infusione di Piaga"] = {
1265869,
},
["[DNT] Altar Name Override"] = {
1265870,
},
["[DNT] Hover Anim Replacement"] = {
1265874,
},
["Horizontal Beam Cosmetic [DNT]"] = {
1265879,
},
["Eco di Sargeras"] = {
1265884,
1277879,
},
["[DNT] Inside Area Emberdawn"] = {
1265898,
},
["Sospensione Demone"] = {
1265900,
},
["Pugnimagici"] = {
1265910,
1265912,
1265914,
},
["[dnt] Channel: Fire Beam to Target"] = {
1265917,
},
["Assalto Farabutto"] = {
1265918,
},
["Cosmetic - Attack1H (Target Hit)"] = {
1265923,
},
["Spirito Reclamato"] = {
1265928,
},
["Spirito Flagellato"] = {
1265929,
},
["Proiettili nel Palmo"] = {
1265931,
},
["[DNT] Combine"] = {
1265934,
},
["Incantamento Esca"] = {
1265936,
},
["[dnt] Shadow Stuns Nearby Trolls"] = {
1265937,
},
["Visione di Nihilam"] = {
1265939,
},
["Entropia del Fatuo"] = {
1265941,
},
["Passo Fiorente"] = {
1265942,
1265943,
},
["Telogrus Rift - Wrap Up [DNT]"] = {
1265944,
},
["Che Regni il Terrore"] = {
1265949,
},
["Stendardo della Storia"] = {
1265951,
},
["Polvere Potente"] = {
1265952,
},
["Spiriti Furenti"] = {
1265958,
1265962,
1266022,
1266023,
1266027,
},
["Corri o Muori!"] = {
1265959,
},
["Riprenditi!"] = {
1265965,
},
["Risveglio dell'Antico del Sapere"] = {
1265966,
},
["Ricordo Distorto"] = {
1265969,
},
["Armamenti Empi"] = {
1265971,
},
["Nalorakk Spacca"] = {
1265974,
1266053,
1266054,
},
["Rappresaglia Incantata"] = {
1265976,
},
["Distruzione del Buco"] = {
1265978,
},
["[DNT] Remove Need after 5 sec- Setup Shop"] = {
1265986,
},
["[DNT] Remove Need- Setup Shop"] = {
1265987,
},
["Conversazione Apertura Porta di L'ura V2"] = {
1265988,
},
["Totem del Vudù Rivitalizzante"] = {
1265990,
},
["Pozzo dell'Essenza"] = {
1265993,
},
["[DNT]L'ura's Shield"] = {
1265995,
},
["[DNT]Alleria Jump Charge"] = {
1265998,
},
["Sinfonia della Notte Eterna"] = {
1266003,
1266004,
1266005,
1266006,
},
["[DNT] Altars Empowered"] = {
1266010,
},
["Intrico di Spine"] = {
1266013,
},
["[DNT] Baby Grovecrawler Interact"] = {
1266018,
},
["Sciame di Falenaln"] = {
1266020,
1266025,
1266038,
1266074,
1266342,
1269347,
},
["[dnt] Missiles to targets"] = {
1266039,
1266264,
},
["Posizionamento Nucleo di Vildragone"] = {
1266040,
},
["[DNT] Void Jelly Ping"] = {
1266041,
},
["Infusione di Vilmagia"] = {
1266043,
1266052,
},
["Ondate Esplosive"] = {
1266048,
1266065,
1266067,
},
["12.0 Devourer - LLS - Q04a/Q04b - Start Event Send [DNT]"] = {
1266051,
},
["[DNT] Radooni - Spears"] = {
1266055,
},
["Bracca e Assalta"] = {
1266069,
},
["Radice di Guerra Distrutta"] = {
1266071,
},
["Modificatori di Cura"] = {
1266076,
},
["Piccolo Strisciabosco"] = {
1266080,
},
["Apparizione Bocciolo da Guerra"] = {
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
["Rassicurazione..."] = {
1266098,
},
["Stella il Drago Fortunato"] = {
1266115,
},
["Portale della Dislocazione"] = {
1266117,
},
["[dnt] On approach start convo"] = {
1266118,
},
["[DNT] Spectral Slash Immunity"] = {
1266120,
},
["Sfogo Corazzato"] = {
1266125,
},
["Comando di Mezzanotte"] = {
1266126,
},
["[DNT] Phase Extension"] = {
1266136,
},
["Velocità Rigenerativa"] = {
1266139,
},
["Cosmetic - Pandaren Drink PA Gourd - Sit Ground"] = {
1266140,
},
["Veleno della Vulnerabilità"] = {
1266142,
},
["Scorticatura d'Opportunità"] = {
1266143,
1280041,
},
["Consumo Zuppa NIENTE SUONO"] = {
1266144,
},
["Gummi il Dragone Luminoso"] = {
1266148,
},
["Maledizione dell'Inevitabilità"] = {
1266153,
1266154,
},
["[DNT] 20s to full Energy"] = {
1266157,
},
["Risveglio dell'Antico della Guerra"] = {
1266161,
},
["Resa alla Guerra"] = {
1266172,
1275807,
1275808,
1277229,
},
["Resa alla Fiamma"] = {
1266173,
1275820,
1275821,
1277224,
1284720,
},
["Resa alla Vittoria"] = {
1266174,
},
["[DNT] Loa Barrier Impact"] = {
1266177,
},
["Pangolino"] = {
1266184,
},
["[DNT] Lorewalking Teleport to Base - Elves End"] = {
1266187,
},
["Lince"] = {
1266197,
},
["Scelta Roccia"] = {
1266205,
},
["Guardialberi da Battaglia"] = {
1266206,
1266215,
1266239,
},
["Raccolta Libreria di Valdrakken"] = {
1266209,
},
["Sanguidraco del Gladiatore Velenoso"] = {
1266211,
},
["Richiamo del Crepuscolo"] = {
1266213,
},
["Evoluzione Forzata"] = {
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
["Germogli della Fioritura di Luce"] = {
1266230,
},
["[DNT] Flak Missile 01"] = {
1266233,
},
["Bastone del Mago Contraffatto"] = {
1266234,
},
["[DNT] Flak Missile 02"] = {
1266236,
},
["Cosmetic - Counterfeit Staff Spawn"] = {
1266237,
},
["Regno degli Spiriti"] = {
1266238,
},
["Esplosione Merce"] = {
1266241,
1266250,
1269261,
},
["[DNT] Flak Missile 03"] = {
1266242,
},
["Solbaffo Sfasato"] = {
1266243,
},
["[DNT] Third Area Complete"] = {
1266244,
},
["Fiorito"] = {
1266247,
},
["Tartaruga da Battaglia Cremisi Selvaggia"] = {
1266248,
},
["Gravità Indebolita"] = {
1266252,
},
["[DNT] Phantom Despawn Ping"] = {
1266256,
},
["Lama da Guerra del Cielo"] = {
1266257,
1266591,
1266592,
},
["[DNT] Stormarion Supplies Cosmetic"] = {
1266258,
},
["12.0 Devourer - LLS - Q06 - Leona Returns Conversation + Scene"] = {
1266259,
},
["[DNT] Bubbles Jr Jump"] = {
1266260,
},
["Risveglio del Protettore Antico"] = {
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
1266276,
1266277,
1266279,
},
["[DNT] Summon Picker"] = {
1266278,
},
["[DNT] Entity"] = {
1266284,
},
["Ira Concentrata"] = {
1266296,
},
["Rogue Power Bar (Cosmetic)"] = {
1266297,
},
["[DNT][have water visual]Water"] = {
1266298,
},
["Ispirazione Fanatica"] = {
1266299,
1266300,
},
["Squittio"] = {
1266305,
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
["[DNT]Alleria Blasts Door"] = {
1266317,
},
["Senza Restrizioni"] = {
1266318,
},
["Assalto Ferino"] = {
1266319,
1266321,
},
["Spine Respingenti"] = {
1266320,
1266322,
},
["Rung [DNT]"] = {
1266323,
},
["Cinismo"] = {
1266328,
},
["Scarica di Vuoto Riecheggiante"] = {
1266333,
1266338,
1266341,
},
["[DNT] Prop Hunt: Spellbreaker Outfit"] = {
1266335,
},
["Rivendicazione degli Spiriti"] = {
1266337,
1266848,
},
["Squarcio alla Caviglia"] = {
1266343,
},
["Mazzuolo Fungino"] = {
1266347,
},
["Spirito Rivendicato"] = {
1266350,
},
["Spire della Singolarità"] = {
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
["Aquila"] = {
1266371,
},
["[DNT] Prop Hunt: Arcane Ranger Aura"] = {
1266376,
},
["[DNT] Prop Hunt: Arcane Ranger Outfit"] = {
1266377,
},
["Venti dei Loa"] = {
1266379,
},
["[DNT] Bubbles Jr RP Event"] = {
1266384,
},
["Increase Ingredient Count by 1 + Roll Another Task [DNT]"] = {
1266385,
},
["Cacciateschi"] = {
1266390,
1266391,
1266396,
},
["AI Cast AoE 8 yd in front of caster"] = {
1266392,
},
["Morte Apparente Permanente (Desaturazione, Dissolvenza Necrotica)"] = {
1266393,
},
["Testo Sacro"] = {
1266394,
},
["Libro della Legge di Anasterian"] = {
1266400,
1266410,
},
["Afferrato!"] = {
1266402,
1266409,
1266466,
1266506,
1266519,
1266525,
1270656,
1277195,
1284127,
},
["Bruciatura da Vuoto"] = {
1266404,
1266413,
},
["Annullamento Giuramento"] = {
1266405,
},
["Come Passa il Tempo"] = {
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
["Testo Incendiario"] = {
1266407,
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
["Teletrasporto: dalla Torre d'Addestramento Ammantamento e Cattura"] = {
1266422,
},
["Visione del Libro della Legge di Anasterian"] = {
1266423,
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
["Teletrasporto: alla Torre d'Addestramento Ammantamento e Cattura"] = {
1266429,
},
["Increase Blessing by 5 [DNT]"] = {
1266434,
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
["Nova Test - KM"] = {
1266444,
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
["Vuoto Lacerante"] = {
1266449,
1266450,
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
["Presentazione della Corona"] = {
1266470,
},
["Lancia di Fiancheggiamento"] = {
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
["Trappola di Vento"] = {
1266491,
},
["Ali dell'Ira"] = {
1266493,
},
["Purificazione dell'Anima"] = {
1266496,
1266617,
},
["Primo a Entrare, Ultimo a Uscire"] = {
1266497,
1266619,
},
["Blessing Increase to Taplist [DNT]"] = {
1266504,
},
["Occhio di Mezzanotte"] = {
1266505,
},
["Uovo"] = {
1266507,
1290738,
},
["[dnt] Idago dressing"] = {
1266518,
},
["[DNT] Flag Decor Tracking"] = {
1266522,
},
["Bruciature del Loa"] = {
1266523,
},
["Velocità del Predatore"] = {
1266524,
},
["Dono della Vistanomala"] = {
1266536,
},
["[DNT] Sniper Scope Visual"] = {
1266539,
1266540,
},
["Assortimento del Predatore Kaheti"] = {
1266541,
},
["12.0.5 Prop Hunt - Silvermoon SW - LFG NPC - Battlefield - (Group Finder LFG)"] = {
1266547,
},
["Incoraggia Ani... Ancora!"] = {
1266551,
},
["Piatto di Kebab di Draco"] = {
1266555,
},
["Cheer Ani On - O2 - EAB - [DNT]"] = {
1266556,
},
["PH: Prop Hunt - ANY players"] = {
1266557,
},
["Piatto dell'Umano Affamato"] = {
1266560,
},
["Pila di Ravioli dei Mushan"] = {
1266563,
},
["[DNT] Summon Sparring Partner"] = {
1266564,
1266588,
},
["Fusione Mentale"] = {
1266566,
},
["[DNT] Clear Hole 1"] = {
1266567,
},
["[DNT] Ping Past Amani"] = {
1266569,
},
["Dispersione Nulla"] = {
1266570,
},
["[DNT] Clear Hole 2"] = {
1266575,
},
["[DNT] Clear Hole 3"] = {
1266576,
},
["Sostituzione Animazione - Forza Camminata Var 1"] = {
1266577,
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
["[DNT] Cancel Sparring Partner Aura"] = {
1266589,
},
["Linda la Fortunata"] = {
1266590,
},
["Prop Hunt - Tutorial - Become a Chair 00"] = {
1266594,
},
["Trasparenza dell'Anima del Mondo"] = {
1266596,
},
["[DNT] Zul'jan Speaks"] = {
1266601,
},
["Bruciature di Jan'alai"] = {
1266602,
},
["Danza di Vesprorosso"] = {
1266603,
1266607,
1266609,
},
["Housing - Camera (DNT)"] = {
1266605,
1266606,
},
["Serpente Volante"] = {
1266610,
},
["Aggiunta Frammenti"] = {
1266611,
},
["Non Benedetto"] = {
1266612,
},
["Aiuto di Akil'zon"] = {
1266613,
},
["Potenza a Ponte"] = {
1266614,
},
["Aiuto di Jan'alai"] = {
1266615,
},
["Possesso Pugnale"] = {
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
["[DNT] Ping Child"] = {
1266639,
},
["Tiro Frantumante"] = {
1266643,
1266649,
},
["[DNT] Brain Channel - Standing, Inspecting, Thinking"] = {
1266645,
},
["[DNT] Brain Channel - Standing, Inspecting, Thinking (Short)"] = {
1266646,
},
["Nucleo di Buferion di Maella"] = {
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
["Presa dell'Anima"] = {
1266673,
},
["Alimentazione del Rituale"] = {
1266674,
},
["Spirito Dimenticato"] = {
1266679,
1266688,
},
["Essenza Disprezzata da Aln"] = {
1266687,
},
["Prop Hunt - Quest Choice - Spellbreaker"] = {
1266689,
},
["Uovo del Pozzo Solare"] = {
1266695,
1266795,
1266798,
1266807,
1266880,
},
["[DNT] 11.2.7 Housing - Sound Squisher - Game Object - RTPC Aura"] = {
1266699,
1277476,
1282270,
},
["Straziatore Sanguigno"] = {
1266700,
},
["Manifestazione Disprezzata da Aln"] = {
1266701,
},
["Razza della Tempesta Vincolata dal Vuoto"] = {
1266702,
},
["Razza della Tempesta Allevata in Laboratorio"] = {
1266703,
},
["12.0 Delves - TwilightsBlade02 - V02 - Lever: Despawn Invis Wall (Hufton)"] = {
1266705,
},
["Resti Infestanti"] = {
1266706,
},
["Esca Incantata del Tutorial Stanata"] = {
1266707,
},
["Esca Incantata del Tutorial"] = {
1266708,
},
["Maschera Rituale Spaventosa"] = {
1266709,
1266710,
1266730,
1266731,
},
["Squartamento Speculare"] = {
1266713,
1269218,
1269220,
1271955,
1271956,
1282791,
},
["Santuario Silente"] = {
1266719,
1266720,
},
["Cieli Puliti"] = {
1266721,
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
["Spirale Inabilitante"] = {
1266733,
},
["Impeto Sereno"] = {
1266734,
1266735,
},
["Ritorno alla Sala d'Attesa (Immobilizzazione)"] = {
1266737,
},
["Lucidità Vitale"] = {
1266748,
},
["[DNT] Carry Box"] = {
1266750,
},
["Congratulazioni"] = {
1266755,
},
["Ruggiti"] = {
1266759,
},
["Malinconia"] = {
1266761,
},
["Assistente Botanico Foglioso"] = {
1266770,
},
["Spiritualmente Sfinito"] = {
1266775,
},
["Iconografia del Vuoto"] = {
1266776,
},
["Equip Glaive - Leona as Trainer [DNT]"] = {
1266788,
},
["Saprofagi del Vuoto"] = {
1266796,
},
["In Mezzo alla Vil Vite"] = {
1266799,
},
["Iniquità di Alzzin"] = {
1266803,
},
["Frutta del Diavolo"] = {
1266805,
},
["Aspirazione di Luce"] = {
1266808,
1266809,
1266810,
1266897,
},
["Invocatore della Nebbia"] = {
1266811,
},
["RP Chat Bubble on Liadrin [DNT]"] = {
1266813,
},
["Bottino Ricondizionato"] = {
1266815,
1266817,
},
["Ribellione alla Morte"] = {
1266818,
},
["Appunti sulla Morte"] = {
1266819,
},
["Raccolta di Luce"] = {
1266820,
1296952,
},
["Raccolta di Vuoto"] = {
1266823,
},
["Cinghiale Urticante"] = {
1266826,
},
["Chisel Work [DNT]"] = {
1266829,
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
["Infusione di Lucevuota"] = {
1266839,
},
["Rovina Sollecita"] = {
1266843,
1266844,
},
["Maledizione di Turbalingua"] = {
1266846,
},
["Decrease Blessing by 5 [DNT]"] = {
1266863,
},
["Apertura Nervosa..."] = {
1266864,
1266867,
},
["Raccolta Bancarella del Mercato dei Senza Corona"] = {
1266882,
},
["Ombre Travolgenti"] = {
1266883,
},
["Fiamme dei Loa"] = {
1266885,
1267031,
1267198,
1273042,
1273313,
1276197,
1276203,
},
["Raccolta Replica in Miniatura del Portale Oscuro"] = {
1266894,
},
["Rimozione Tesori"] = {
1266895,
},
["Implosione Stellare"] = {
1266898,
1266903,
},
["Cristalli dell'Alba"] = {
1266945,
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
["Dono delle Possibilità"] = {
1266962,
1279742,
},
["Dono del Critico"] = {
1266965,
},
["[DNT] Secret"] = {
1266968,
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
["Lancio Arcano"] = {
1266981,
},
["Urlo Spettrale"] = {
1266989,
},
["Pseudoguscio Arboreo"] = {
1266993,
},
["Salva di Recupero"] = {
1266994,
1266996,
1266999,
1267000,
},
["Pseudoguscio Cappuccino"] = {
1266997,
},
["Tentacoli Esplosivi"] = {
1267001,
1267013,
},
["Pseudoguscio Lavanda"] = {
1267002,
},
["Assalti di Precisione"] = {
1267003,
},
["Pseudoguscio Ornato"] = {
1267004,
},
["Effetto Visivo"] = {
1267005,
1268702,
1268715,
1268717,
1268720,
1268721,
1268723,
1268724,
1268726,
1268728,
1268732,
1268734,
1268736,
1268737,
1268738,
1268739,
1268743,
1268745,
1268746,
1268748,
1268751,
1268753,
1268754,
1268757,
1268758,
1268761,
1268762,
1268763,
1268765,
1268767,
1268768,
1268931,
1268934,
1268935,
1268937,
1268938,
1268940,
1268942,
1268943,
1268944,
1268945,
1285032,
1285155,
1291778,
1294468,
1294475,
1300789,
},
["[DNT] Razorgrin Hop"] = {
1267006,
},
["Set: Tenuta Feroce del Custode della Terra"] = {
1267011,
},
["Potion Tray [DNT]"] = {
1267015,
},
["Totem del Flusso della Tempesta"] = {
1267016,
1267068,
1267089,
1267093,
1267120,
1267745,
1267765,
},
["Benedizione di Decimus"] = {
1267017,
},
["Dardo Tranquillizzante"] = {
1267019,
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
["Richiamo del Bosco"] = {
1267029,
},
["Oscurità Accecante"] = {
1267033,
},
["Canalizzazione Cosmetica"] = {
1267034,
},
["Dono della Vitalità"] = {
1267036,
1279745,
1279748,
1279750,
},
["[DNT] Large traveler trigger controller"] = {
1267037,
},
["Dono della Fermezza"] = {
1267038,
1279744,
1279751,
},
["Arsenale: Chiavi del Bottino Perdute"] = {
1267040,
},
["Benedizione Cremisi"] = {
1267041,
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
["Conditional Emote - Wind Channel [DNT]"] = {
1267054,
},
["Benedizione della Sentinella"] = {
1267055,
1267063,
1268669,
1272713,
},
["Set: Druido dell'Ombrofuoco"] = {
1267056,
},
["[DNT] [No Visual]Murloc move to point 01"] = {
1267069,
},
["[DNT] [No Visual]Murloc move to point 02"] = {
1267072,
},
["[DNT] [No Visual]Murloc move to point 03"] = {
1267074,
},
["[DNT] Health Bar Aura A"] = {
1267083,
},
["[DNT] [No Visual]Murloc move to point 04"] = {
1267084,
},
["Ghigliottina del Vuoto"] = {
1267085,
1267086,
1267087,
},
["Faucertolino Allegro"] = {
1267090,
},
["[DNT] Health Bar Aura A, Stack Decrease"] = {
1267092,
},
["[DNT] Health Bar Aura B"] = {
1267101,
},
["[DNT] Health Bar Aura B, Stack Decrease"] = {
1267102,
},
["Pigmento per Tintura Marrone"] = {
1267108,
1269235,
},
["Conditional Emote - Loot [DNT]"] = {
1267116,
},
["Respiro di Jan'alai"] = {
1267123,
1269342,
1273039,
1273040,
1275803,
1275804,
1281692,
1281693,
1286857,
1288219,
1288314,
1306269,
1308728,
1308824,
1310951,
},
["Parassita di Dimensioni Insolite"] = {
1267125,
},
["Uplift Spirit - Ping Whirlwind [DNT]"] = {
1267128,
},
["Conforto dello Spirito"] = {
1267129,
},
["Spirito Confortante"] = {
1267131,
},
["Suppression [DNT]"] = {
1267132,
},
["Contusione della Rovina"] = {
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
1267156,
},
["Parcheggiato"] = {
1267149,
},
["[DNT] Summon Bunny"] = {
1267150,
},
["PLACEHOLDER"] = {
1267157,
},
["Assalti Necrotici"] = {
1267161,
1307112,
},
["Sporifero"] = {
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
["Ombra Inquieta"] = {
1267178,
1267180,
1267181,
1267184,
},
["[dnt] A Voice Inside: Voidcaster Ping Cosmo Corpses"] = {
1267179,
},
["Stiletto Tossico"] = {
1267182,
},
["[DNT] Randomizer: Set 3 DataElements"] = {
1267187,
},
["[DNT]Shock cosmic Anim"] = {
1267190,
},
["Furia dell'Artiglio del Vuoto"] = {
1267191,
1267195,
1267196,
},
["Gloria dell'Avanguardia"] = {
1267203,
1267211,
1267215,
1267228,
1269142,
1269175,
1307639,
},
["Azzoppato"] = {
1267205,
1267213,
1267226,
1300938,
},
["Attacco dall'Alto"] = {
1267206,
},
["Uplifted Spirit Apply Area Trigger [DNT]"] = {
1267214,
},
["Espulsione delle Anguille"] = {
1267217,
},
["Muro di Gusci"] = {
1267218,
},
["Spormiliano"] = {
1267219,
},
["Senso del Pericolo"] = {
1267220,
},
["Anguilla Stridente"] = {
1267221,
},
["[DNT]Shark eat the murloc"] = {
1267310,
},
["Raccolta Lampadario di Cristallo dei Draenei"] = {
1267636,
},
["Assalti Specchiati"] = {
1267744,
1267816,
},
["Tentazione Irresistibile"] = {
1268058,
},
["Clear all Tasks [DNT]"] = {
1268366,
},
["Increase Blessing by 10 [DNT]"] = {
1268404,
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
["Tiro di Scarica"] = {
1268660,
1269076,
1269078,
},
["Pigmento per Tintura Nera"] = {
1268662,
1269228,
},
["Rinnovamento Furioso"] = {
1268663,
},
["Proiettore di Pigmento"] = {
1268664,
1268675,
1268683,
},
["[DNT] Locked"] = {
1268665,
},
["Scivolata di Pigmento"] = {
1268668,
},
["Aureola della Sentinella"] = {
1268672,
},
["[DNT] Collision Sphere"] = {
1268676,
},
["Benedizione Velata"] = {
1268677,
1268680,
1268681,
1268682,
1272711,
},
["Ondata della Tempesta"] = {
1268684,
},
["[DNT] Wagon Seats"] = {
1268685,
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
["[DNT] Decay Ent Cosmetic Belch"] = {
1268692,
1268694,
},
["Inquie'zoyd"] = {
1268693,
},
["Scattazecca"] = {
1268696,
},
["[DNT] Double Charge Template"] = {
1268697,
1268714,
1268744,
1269080,
},
["Ziorg'pharon"] = {
1268698,
},
["Tempesta di Falenaln"] = {
1268699,
1268731,
1268741,
1268898,
1268933,
1268986,
1269338,
1279971,
1279972,
1279973,
1283713,
1283716,
1283717,
1283993,
},
["Aiuto di Zul'jarra"] = {
1268700,
},
["[DNT][No Visual]Check all adds die or not"] = {
1268701,
},
["Coniglio Maledetto"] = {
1268704,
},
["Richiamo Magistrale"] = {
1268705,
},
["[DNT] Enter Public Transit vehicle"] = {
1268706,
},
["Oculi Diabolici"] = {
1268709,
},
["Tenebre Insidiose"] = {
1268711,
},
["Sguardo che Uccide"] = {
1268713,
},
["Occhi della Mente"] = {
1268716,
1269879,
},
["Stella Perduta"] = {
1268718,
},
["[DNT] Cosmetic Rutaani BREATH Beam Channel"] = {
1268727,
},
["Task Complete - TT01 [DNT]"] = {
1268747,
},
["Pericoloso"] = {
1268749,
},
["Tutina da Coboldo Luce di Candela Rosa"] = {
1268750,
},
["Soul Power Begins to Accumulate [DNT]"] = {
1268752,
},
["Tutina da Coboldo Luce di Candela Blu"] = {
1268755,
},
["Tutina da Coboldo Luce di Candela Marrone"] = {
1268756,
},
["Spirit Explosion and Projectile Send [DNT]"] = {
1268760,
},
["Tutina da Coboldo Luce di Candela Marrone Chiaro"] = {
1268764,
},
["Spirit Missile - Cosmetic"] = {
1268766,
},
["Pigmento per Tintura Bianca"] = {
1268770,
1269227,
},
["[DNT] The Pale Eye VFX"] = {
1268771,
},
["Vincolato alle Ombre"] = {
1268772,
},
["Fungo Rimbalzante"] = {
1268773,
},
["Piattaforma di Salto Fungina Tascabile"] = {
1268782,
},
["[DNT] Void Supplies Cosmetic"] = {
1268783,
},
["Canalizzazione della Forza"] = {
1268784,
},
["Stop alle Uova"] = {
1268806,
},
["Elisir dell'Imperatore"] = {
1268807,
},
["Tagliaonde Fantastico dei Goblin"] = {
1268809,
},
["[DNT] Prop Hunt - Barker Transform - Chair"] = {
1268811,
},
["[dnt] Void Precast and Missiles"] = {
1268814,
},
["[DNT] Egg Shell"] = {
1268816,
},
["Aggregazione Nebbiosa"] = {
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
["Personalizzazione da Eredar"] = {
1268825,
},
["Razze Alleate"] = {
1268829,
},
["(DNT) Arcantina"] = {
1268830,
},
["Set: Sartoria dello Studioso Draconico Immacolata"] = {
1268831,
},
["Ballista Visual (DNT)"] = {
1268833,
},
["(DNT) Housing"] = {
1268834,
},
["Set: Abiti Onirici dell'Inverno"] = {
1268835,
},
["[DNT] Destroy Weapon Cosmetic"] = {
1268836,
},
["Repulsione dello Scudo del Vuoto"] = {
1268837,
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
1268846,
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
["Rallentamenti Migliorati"] = {
1268868,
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
["Sfida al Destino Migliorata"] = {
1268881,
},
["[DNT] Kill Credit - Recharging Totem"] = {
1268882,
},
["Set: Paraspalle di Scagliafusa"] = {
1268883,
},
["Avarizia Manifesta"] = {
1268884,
1269050,
},
["KCP: Collect Tools [DNT]"] = {
1268888,
},
["Ricettacolo Condiviso"] = {
1268889,
},
["Profumo del Vuoto"] = {
1268891,
},
["KCP: Collect Spare Wood [DNT]"] = {
1268893,
},
["Trascinamento Rifornimenti"] = {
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
["Golem Arcano dello Scorribandiere"] = {
1268919,
},
["Difensore Arcano di Lunargenta"] = {
1268924,
},
["Guardiano Arcano Elfico"] = {
1268926,
},
["Pilone del Vuoto"] = {
1268928,
},
["Strillo Cosmico"] = {
1268948,
1270341,
},
["Costrutto Arcanovuoto"] = {
1268949,
},
["Alla Luce del Crepuscolo"] = {
1268950,
},
["Aura Visuale della Crepa"] = {
1268951,
},
["Abbraccio dei Crepuscoli"] = {
1268956,
1268960,
},
["Trascinamento Rifornimenti Completato"] = {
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
["Pigmento per Tintura Blu"] = {
1268984,
1269226,
},
["Pigmento per Tintura Verde"] = {
1268985,
1269230,
},
["Pigmento per Tintura Gialla"] = {
1268989,
1269234,
},
["Set: Spallacci Foderati di Pietra di Drago"] = {
1268990,
},
["[DNT] Ping Big Mon"] = {
1268991,
},
["Pigmento per Tintura Arancione"] = {
1268993,
1269233,
},
["Nutrimento del Vuoto"] = {
1268996,
1279511,
1299724,
},
["Pigmento per Tintura Rossa"] = {
1268998,
1269229,
},
["Pigmento per Tintura Verde Acqua"] = {
1268999,
1269232,
},
["[DNT] Egg Aura"] = {
1269000,
},
["Sacca Senza Fondo di Catene Cantavuoto"] = {
1269001,
},
["[DNT] Kill Credit to Pilot"] = {
1269004,
},
["In Volo verso l'Isola delle Fauci"] = {
1269005,
1269051,
1269053,
1269065,
},
["[DNT] Put up the tent"] = {
1269006,
},
["Ingresso nelle Fiamme"] = {
1269007,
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
["Rigurgito di Piccoli"] = {
1269038,
1269040,
},
["Armamenti Infusi di Vuoto"] = {
1269041,
},
["Anima Demoniaca Manifesta"] = {
1269042,
},
["Raccolta Replica della Forgia della Montagna Ruggente"] = {
1269043,
},
["Kit \"Guardaboschi Arcano\""] = {
1269046,
},
["Stufato Abbondante dei Ramovile"] = {
1269056,
1269118,
},
["Pigmento per Tintura Viola"] = {
1269057,
1269231,
},
["[DNT] Glow FX"] = {
1269068,
},
["Benedizione della Seconda Possibilità"] = {
1269069,
1269073,
1269074,
1269291,
},
["[DNT] Village Aura"] = {
1269070,
},
["[DNT] Vulpera Squad Spawner Spell"] = {
1269075,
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
1269114,
},
["[DNT] Notes Aura"] = {
1269116,
},
["Raccolta Stanza NomeStanza"] = {
1269117,
},
["[dnt] Boss holds elves in stun during combat"] = {
1269122,
},
["Raccolta Stile dei Muri TemaCasa"] = {
1269124,
},
["Ematemesi"] = {
1269127,
},
["[DNT] Metal Orbit"] = {
1269130,
},
["[DNT] Teleport to Fall-Return"] = {
1269134,
},
["Artigli di Veleno"] = {
1269136,
},
["Raccolta Materiale per Muri AspettoComponenteStanza"] = {
1269149,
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
["Risentimento Naturale"] = {
1269158,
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
["Spettropode"] = {
1269181,
},
["[DNT] Prop Hunt - Barker Transform - Easel"] = {
1269182,
},
["[DNT] Prop Hunt - Barker Transform - Harp"] = {
1269184,
},
["Immutato"] = {
1269186,
},
["[DNT] Prop Hunt - Barker Transform - Stool"] = {
1269189,
},
["Tuffo Abissale"] = {
1269190,
1269193,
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
["[DNT] Shadow Portal"] = {
1269206,
},
["Consegna Missione della Campagna"] = {
1269208,
},
["[DNT] Shadow Portal - State"] = {
1269213,
},
["Unguento di Radice"] = {
1269219,
},
["Tocco Demoniaco"] = {
1269221,
},
["Raccolta Componente da Esterni"] = {
1269237,
},
["AI Brain - Twilights Blade - Spell Visual: ChannelCastDirected [both hands] (Hufton)"] = {
1269269,
},
["Scattafusto Brutale"] = {
1269273,
},
["Vilpassi"] = {
1269276,
1269284,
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
["Vuoto di Curiosità Divorante"] = {
1269281,
1269994,
},
["[DNT] In Proximity Trigger"] = {
1269288,
},
["PH: Prop Hunt - Battlefield - 2 players (1v1)"] = {
1269292,
},
["Assalti Potenziati"] = {
1269300,
},
["[DNT] Light Orb"] = {
1269303,
},
["Maestro della Guerra"] = {
1269306,
1269307,
1269314,
1269391,
1269394,
},
["Berserker Sfrenato"] = {
1269308,
1269309,
1269310,
},
["Rianimazione Vittime"] = {
1269317,
1269318,
1269319,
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
["[DNT] Glow"] = {
1269329,
},
["Kit \"Furtività\""] = {
1269331,
},
["Stai Qui"] = {
1269335,
},
["Mandragora Scontrosa"] = {
1269346,
},
["Anim Replacement - New Drunk (No Run)"] = {
1269348,
},
["Mandragora Paffuta"] = {
1269350,
},
["Mandragora Addormentata"] = {
1269356,
1300722,
},
["Protezione di Zul'jan"] = {
1269357,
},
["Mandragora Stridente"] = {
1269358,
},
["Caricato al Massimo"] = {
1269360,
},
["Gortham"] = {
1269361,
},
["[DNT] Cancel Flamethrower Aura"] = {
1269363,
},
["Via del Veggente"] = {
1269364,
},
["Rovo Impalante"] = {
1269369,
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
["Spirito del Cacciatore"] = {
1269377,
},
["Fine del Tempio"] = {
1269390,
},
["[DNT] Tutorial Seeker Statue with Quest Highlight"] = {
1269392,
},
["[DNT]Blood Pool Visual Aura"] = {
1269393,
},
["Frantumazione dei Cosmi"] = {
1269397,
1269398,
1269399,
1269405,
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
["Concentrazione Singola"] = {
1269406,
},
["Interrogatorio Negromantico"] = {
1269407,
1279241,
1300856,
},
["Tenacia degli Shul'ka"] = {
1269409,
},
["Vigore dell'Offensiva del Pozzo Solare"] = {
1269410,
},
["Stendardo Consacrato"] = {
1269411,
1269412,
1269416,
},
["[DNT] Paladin healing effort"] = {
1269414,
},
["Evocazione: Élite del Vuoto"] = {
1269415,
},
["[DNT]Boss 3 Caster LT RP Spell"] = {
1269418,
},
["Raccolta Lampada di Telogrus Piccola"] = {
1269419,
},
["Raccolta Panca di Bronzo Confortevole"] = {
1269420,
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
["Smistamento Parsimonioso"] = {
1269426,
},
["Collettore della Creazione Multipla"] = {
1269427,
},
["Identità Ingegnosa"] = {
1269429,
},
["Perforazione della Zanna"] = {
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
["Negromanzia Recente"] = {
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
["Tradimento Improvviso"] = {
1269442,
},
["Radici Soffocanti"] = {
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
["[DNT] Stop It"] = {
1269461,
},
["[DNT] Cancel Tokka  Aura"] = {
1269463,
},
["Lenza Maestosa da Pesca di Midnight"] = {
1269472,
1269474,
1269475,
},
["[DNT] Wagon Bot Aura (Razorwind Shores)"] = {
1269481,
},
["Canalizzazione: Raggio Necrotico su Bersaglio"] = {
1269482,
},
["Cleanup After Cutscene EKK ZAK [DNT]"] = {
1269483,
},
["Play Scene EKK ZAK [DNT]"] = {
1269484,
},
["Malconcio"] = {
1269486,
},
["Acqua Blu, Cielo Blu"] = {
1269487,
1275730,
},
["Post Teleport Actions [DNT]"] = {
1269490,
},
["KCP: Rootway Taken [DNT]"] = {
1269493,
1284457,
},
["Totem di Picco del Tuono"] = {
1269495,
},
["Lampadario di Cristallo dei Draenei"] = {
1269496,
},
["Totem Intimidatorio della Tribù di Nevealta"] = {
1269499,
},
["Recinzione Orchesca"] = {
1269500,
},
["Palo per Recinzione Orchesca"] = {
1269501,
},
["Lampada Fluttuante dei Kyrian"] = {
1269502,
},
["Tavoletta Runica di Maldraxxus"] = {
1269504,
},
["Pozione Verde Gilneana"] = {
1269506,
},
["[DNT] Malignant Portal"] = {
1269511,
1269513,
1269514,
1269515,
},
["Richiamo delle Anime Perdute"] = {
1269512,
},
["Trappola Congelante Enorme"] = {
1269519,
1269520,
},
["Mappa Gilneana"] = {
1269534,
},
["Piccolo Stellopode"] = {
1269535,
},
["Cassetta della Posta Gilneana"] = {
1269540,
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
["Esuritus"] = {
1269547,
},
["Mosaico del Crepuscolo a Scaglie"] = {
1269550,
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
["Pestatura di Midnight"] = {
1269575,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy01.m2"] = {
1269576,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy03.m2"] = {
1269578,
},
["Muco Instabile"] = {
1269591,
1269775,
},
["Dragonflight Timewalking Marker"] = {
1269594,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy06.m2"] = {
1269595,
},
["Mucapocalisse"] = {
1269597,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy08.m2"] = {
1269598,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy10.m2"] = {
1269599,
},
["Portal to Nagrand [DNT]"] = {
1269601,
},
["[DNT] Return Fixup"] = {
1269606,
},
["Raccolta Stendardo dell'Avanguardia Strappato"] = {
1269607,
},
["Send Q03 RP Event (DNT)"] = {
1269610,
},
["Scultura"] = {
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
["Guardiano Selvaggio"] = {
1269614,
1269616,
1269617,
1269619,
1269658,
1270277,
},
["Raccolta Sedia di Legno Intagliata"] = {
1269615,
},
["[DNT] Talking Head: ZA Scenario C2 S4"] = {
1269626,
},
["Roofus"] = {
1269627,
},
["Globo d'Entropia"] = {
1269631,
},
["[DNT] 12FX Void Beam, Cosmic -> STATE_OMNI - Beam (MDE)"] = {
1269635,
1284416,
},
["Oculi Demoniaci"] = {
1269643,
},
["Push Event [DNT]"] = {
1269644,
1269665,
1269666,
1269667,
},
["Pozione Rituale"] = {
1269646,
},
["Ping Boars [DNT]"] = {
1269672,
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
["Personal Phase - Cleanup [DNT]"] = {
1269688,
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
["[DNT] Charter Signature Credit"] = {
1269717,
},
["Sorgente della Linea di Faglia"] = {
1269766,
},
["Impulso della Linea di Faglia"] = {
1269768,
},
["Rotazione Interconnessione"] = {
1269769,
},
["AI Brain - Time To Go Home (DNT)"] = {
1269771,
1297428,
},
["Apply Key Trigger [DNT]"] = {
1269822,
},
["Interconnect Complete Beam [DNT]"] = {
1269863,
1269896,
1269925,
},
["Terrore Assalente"] = {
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
["Sollievo Abbondante"] = {
1269881,
},
["Sguardo Diabolico"] = {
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
["Luma"] = {
1269889,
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
["Apparizione Mostro Furtivo"] = {
1269895,
},
["Essenza Maligna"] = {
1269897,
},
["Asse Marcia"] = {
1269898,
},
["[DNT] Experience"] = {
1269928,
1318067,
},
["Raccolta Candeliere di Lumivite di Harandar"] = {
1269938,
},
["Indicatore di Anomalie"] = {
1269939,
},
["[DNT] Aelric Puppetshow conversation"] = {
1269941,
},
["Raccolta Lampione di Lumivite di Harandar"] = {
1269943,
},
["Raccolta Lampada di Lumivite di Harandar"] = {
1269944,
},
["Wind Channel [DNT]"] = {
1269946,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_11WE_WildElves_Special_Mural05.M2"] = {
1269948,
},
["[DNT] Creature - Self Ping"] = {
1269950,
},
["Raccolta Rastrelliera di Armi di Lunargenta"] = {
1269951,
},
["Raccolta Passatoia di Lunargenta Cremisi"] = {
1269953,
},
["Incantesimo d'Evocazione di Tehd"] = {
1269954,
},
["Raccolta Tappeto di Cantoeterno Color Prugna"] = {
1269956,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Decor_PlanterFloating01.m2"] = {
1269959,
},
["Fendente di Colore del Plasmamiti"] = {
1269961,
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
["Colpi di Akil'zon"] = {
1269969,
},
["[DNT] Dance Region 01"] = {
1269970,
},
["[DNT] Achievement: Blood Elf Transmog"] = {
1269971,
},
["Raccolta Drappeggio Azzurro Cielo Dorato"] = {
1269974,
},
["Rimorso Persistente"] = {
1269976,
1269977,
},
["Ponte d'Ossa"] = {
1269980,
1270093,
},
["Raccolta Vaso di Fiori Fluttuante Delicato"] = {
1269989,
},
["Cercatori del Nulla"] = {
1269990,
1271138,
},
["Patto dello Sfinimento"] = {
1269991,
},
["Raccolta Specchio di Vetro Soleggiato"] = {
1270008,
},
["[DNT] Dance Region 03"] = {
1270010,
},
["Stretta del Cosmo"] = {
1270011,
1270013,
},
["Patto delle Lingue"] = {
1270032,
},
["Impatto Vorpal"] = {
1270033,
},
["Dispelled Anomaly [DNT]"] = {
1270043,
},
["Discesa Barriera"] = {
1270063,
},
["Rovi Malvagi"] = {
1270065,
},
["12.0 Petalwing - Perch"] = {
1270074,
},
["Set: Stoffa del Pretendente Galattico"] = {
1270075,
},
["Straripamento di Vuoto"] = {
1270077,
1270078,
1270082,
1270084,
},
["Onda d'Urto Rivelante"] = {
1270088,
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
["Caduta Lenta di Umbric"] = {
1270095,
},
["Assistenza di Liadrin"] = {
1270096,
1270097,
},
["Arsenale: Armi del Pretendente Galattico"] = {
1270100,
},
["Monete dei Desideri"] = {
1270101,
1270103,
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
["Portale: Pericolo"] = {
1270126,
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
["Proiettili della Fontana Enigmatica"] = {
1270150,
},
["Evocazione: Fontana Enigmatica"] = {
1270151,
},
["Scintilla Arcana Instabile"] = {
1270166,
1285713,
},
["Caricato di Arcano"] = {
1270169,
},
["Vestito Stravagante"] = {
1270171,
},
["Clear and Finish Quest (DNT)"] = {
1270172,
},
["Stato Dormiente"] = {
1270180,
},
["Preferenza Azerothiana"] = {
1270181,
},
["Legame del Crepuscolo"] = {
1270189,
},
["Chiusura di Tehd e Marius"] = {
1270192,
},
["Ornamenti del Protettore Kaldorei"] = {
1270193,
},
["Missione all'Altura del Carnefice"] = {
1270194,
},
["Raccolta Stanza Quadrata Media"] = {
1270196,
},
["Raccolta Stanza Ottagonale Grande"] = {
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
["Berserk Primordiale"] = {
1270241,
},
["Risposta Affilata"] = {
1270244,
},
["Evocazione: Scintilla Arcana"] = {
1270247,
1285716,
},
["Perforazione Selvaggia"] = {
1270248,
},
["[DNT] Pylon Missle"] = {
1270256,
},
["AI Brain - Generic - NPCs Interact: Set Partner Variable + EmoteTalk (Hufton)"] = {
1270259,
},
["Paralisi Rovinosa"] = {
1270264,
},
["AI Brain - Generic - NPCs Interact: Initiator Behavior (Hufton)"] = {
1270266,
},
["Cosmetic - Haranir - WABarrelWalk Carry - 11WE_WILDELVES_STORAGE_SACK05 [DNT]"] = {
1270271,
},
["Rievocazione"] = {
1270273,
1286127,
1286323,
1287420,
1287471,
},
["Taglio Oculare"] = {
1270276,
},
["[DNT] Harandir Ghost Effect - Friendly"] = {
1270280,
},
["Rianimazione Morto"] = {
1270281,
1270282,
1270283,
},
["Cella Scelta per Funzione"] = {
1270285,
},
["Misdirection Missile by Function"] = {
1270286,
},
["Cosmic Void Shell [DNT]"] = {
1270288,
},
["Abundance test - aura"] = {
1270289,
},
["Scissione del Vuoto"] = {
1270290,
},
["Marchiatura Mistica"] = {
1270294,
},
["Misdirection Missile 01"] = {
1270295,
},
["Misdirection Missile 02"] = {
1270296,
},
["Misdirection Missile 03"] = {
1270297,
},
["Dispositivo di Recupero"] = {
1270298,
},
["Misdirection Missile 04"] = {
1270299,
},
["Misdirection Missile 05"] = {
1270300,
},
["Misdirection Missile 06"] = {
1270301,
},
["Misdirection Missile 07"] = {
1270302,
},
["Void Clone Despawn [DNT]"] = {
1270303,
},
["Misdirection Missile 08"] = {
1270304,
},
["Misdirection Missile 09"] = {
1270305,
},
["(DNT) Delves"] = {
1270307,
},
["(DNT) Prey"] = {
1270308,
},
["Retaggio dell'Isola Errante"] = {
1270310,
},
["Ritorno dalla Casa"] = {
1270311,
},
["Cell Chosen 01"] = {
1270316,
},
["Cell Chosen 02"] = {
1270317,
},
["Cell Chosen 03"] = {
1270318,
},
["Cell Chosen 04"] = {
1270319,
},
["Cell Chosen 05"] = {
1270320,
},
["Cell Chosen 06"] = {
1270322,
},
["Cell Chosen 07"] = {
1270323,
},
["Cell Chosen 08"] = {
1270324,
},
["Cell Chosen 09"] = {
1270326,
},
["Illusione di Monete Minore"] = {
1270333,
},
["Manacella Instabile Ricondizionata"] = {
1270337,
},
["Personalizzazione da Guardaboschi Oscuro"] = {
1270347,
},
["Vesti del Campione dei Reietti"] = {
1270348,
},
["Infusioni Istintive"] = {
1270350,
},
["Retaggio dei Lanciascura"] = {
1270355,
},
["Frantumazione Arcana"] = {
1270356,
},
["Globo Sigillante"] = {
1270357,
1270391,
1270392,
1270393,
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
["[DNT] Send Event Hannan Flies"] = {
1270379,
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
["Ozono Dirompente"] = {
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
["Lama Impareggiabile"] = {
1270413,
1270414,
1270416,
},
["Raccolta di \"Inchiostri\" del Vuoto di Leona"] = {
1270423,
},
["Raccolta Vita del Vuoto"] = {
1270424,
},
["12.0 Z3 - REUSE [DNT]"] = {
1270425,
},
["Corruzione Arteriosa"] = {
1270430,
},
["[DNT] Transition with Conv"] = {
1270437,
1270527,
1270558,
1271893,
},
["Rabbia Slegata"] = {
1270444,
1270448,
1270449,
1270476,
},
["Raccolta Bottiglia Tappata di Mistero Liquido"] = {
1270445,
},
["Influenza Ancestrale"] = {
1270446,
},
["Oratore del Vento"] = {
1270447,
},
["Conoscenza Mistica"] = {
1270450,
1270453,
},
["Spuntoni di Pietra"] = {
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
["[DNT]Ball Duration Visual Aura"] = {
1270458,
},
["Braciere Mistico del Maestro Oscuro"] = {
1270459,
},
["AI Brain - Nerubians - Spell Visual: ChannelCastDirected (Hufton)"] = {
1270472,
},
["[DNT] Akil'zon Name Change - If Player Hasn't complete Quest"] = {
1270477,
},
["Pozione Forte Assai"] = {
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
["Reazione Alchemica"] = {
1270506,
1270525,
1270526,
},
["[DNT] Spell Override Test"] = {
1270507,
},
["Supplica allo Spirito"] = {
1270510,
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
["Poltiglia Alchemica"] = {
1270524,
},
["Ombra Vendicativa"] = {
1270541,
1270542,
},
["Posizionamento Tributo"] = {
1270545,
},
["Ping Cauldron Bunny [DNT]"] = {
1270549,
},
["Willie"] = {
1270553,
},
["Scoppio di Zuppa"] = {
1270555,
},
["Maleficio Tossico"] = {
1270562,
},
["Marchiatura Vendicativa"] = {
1270564,
1270588,
},
["Apertura Camera di Stasi di Shaffar"] = {
1270569,
},
["[DNT] Prop Hunt - Match Quest - Warboard"] = {
1270570,
},
["Consunzione Controllata"] = {
1270580,
1270582,
},
["Post Quest [DNT]"] = {
1270581,
},
["Abbraccio dei Naaru"] = {
1270583,
},
["Sfrenatezza"] = {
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
["Custode Paziente"] = {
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
["[DNT]Cynosure Teleport"] = {
1270606,
},
["Nova di Fiamme"] = {
1270618,
1270620,
1282007,
1282011,
1286398,
},
["Tè della Tranquillità"] = {
1270621,
},
["[DNT] House Denied Repeat Suppression"] = {
1270622,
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
["Trasporto Specchio"] = {
1270637,
1270639,
1270640,
},
["Vilcontrabbando"] = {
1270638,
},
["Richiesta di Consegna del Pesce"] = {
1270649,
},
["Set: Abiti Proliferanti"] = {
1270653,
},
["AI Brain - Nerubians - Spell Visual: ChannelCastDirected, Right Hand (Hufton)"] = {
1270654,
},
["12.0.5 Event - Prop Hunt - Tagged Hider - Prev"] = {
1270662,
},
["12.0.5 Event - Prop Hunt - Tagged Hider - Next"] = {
1270663,
},
["Set: Completo di Osseomanto"] = {
1270664,
},
["Splendore dello Specchio"] = {
1270665,
},
["Soppressione della Gabbia"] = {
1270668,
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
["[DNT] PvP Match Participation"] = {
1270679,
},
["12.0.5 Event - Prop Hunt - Tagged Hider - Exit"] = {
1270682,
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
["Uccisione Passeggero 1"] = {
1270687,
},
["GENERIC - Adding a Curio to your collection"] = {
1270688,
},
["Patto del Nathrezim"] = {
1270690,
},
["Patto del Satiro"] = {
1270691,
},
["Conversation: Riverscale [DNT]"] = {
1270694,
},
["[DNT] Talent Tree - Create Trait Config"] = {
1270696,
},
["Barriera Deforme"] = {
1270697,
},
["Curse Surge - Immunity Aura Cancelled [DNT]"] = {
1270700,
1270775,
},
["Avarizia di Malacarne"] = {
1270701,
},
["Conclusione Celere"] = {
1270710,
1270843,
1270846,
},
["Euforia Violenta"] = {
1270717,
1270731,
},
["Concentrazione Letale"] = {
1270718,
},
["Raccolta Incudine degli Amani"] = {
1270720,
},
["Raccolta Banco da Lavoro del Mastro Forgiatore Amani"] = {
1270721,
1306490,
},
["[DNT] Prop Hunt - Match Quest - Warboard 2"] = {
1270726,
},
["Rilascio Specchio"] = {
1270732,
},
["Apertura Cassa della Corveria"] = {
1270733,
},
["Guinzaglio Sacro per Mascotte"] = {
1270734,
},
["Presa Cosmica"] = {
1270735,
1270739,
1271457,
1271470,
1271471,
},
["Chiave Rubata"] = {
1270736,
},
["Posizioni Avanzate"] = {
1270737,
},
["{DNT} cancel stolen key"] = {
1270738,
},
["Rete di Difesa"] = {
1270741,
},
["Plasmatura Velenosa"] = {
1270743,
1290345,
},
["Preda: Modalità Difficile"] = {
1270744,
},
["Preda: Modalità Incubo"] = {
1270745,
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
["Ululato Stordente"] = {
1270764,
},
["Inganno di Astalor"] = {
1270768,
},
["Scudo del Comando"] = {
1270776,
},
["Cascata Corporea"] = {
1270778,
1271378,
},
["Channel Necromancy [DNT]"] = {
1270780,
},
["[dnt] Void UseStanding"] = {
1270787,
},
["Marchio Selvaggio del Re Mrgl-Mrgl"] = {
1270788,
},
["[DNT] Misplaced Unit Despawn Timer (1 min)"] = {
1270792,
},
["[DNT] In Turn-in Area"] = {
1270793,
},
["Nexus dell'Ombra"] = {
1270801,
1270806,
1270807,
1276086,
1276092,
},
["Legagemma Radioso"] = {
1270804,
},
["Pietra del Ritorno del Cercaprede"] = {
1270814,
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
["Dardo Inerziale"] = {
1270819,
},
["[DNT] Cosmetic - Void Explosion Self"] = {
1270821,
},
["Ruba Incantesimo Migliorato"] = {
1270827,
},
["Intercession Player Check [DNT]"] = {
1270831,
},
["Programma Disattivato"] = {
1270833,
},
["Divano dell'Incontinental Ben Illuminato"] = {
1270836,
},
["Programma Fase 1"] = {
1270837,
},
["[DNT] Incapacitate Jaz'di"] = {
1270838,
},
["Raccolta Stanza Rotonda Diurna"] = {
1270839,
1290139,
},
["[DNT] Magnetic Re-pull Cooldown"] = {
1270844,
},
["Confluenza di Mana"] = {
1270845,
},
["Rimozione Maledizione Migliorata"] = {
1270847,
},
["Vibrazioni"] = {
1270849,
},
["[DNT] Consecutive Bounce Count"] = {
1270864,
},
["Pensieri Catturati"] = {
1270872,
},
["Arrivo a Lunargenta del Patto d'Argento"] = {
1270874,
1270880,
},
["Soldato Riluttante"] = {
1270876,
},
["12.0.5 Event - Prop Hunt - Achievements - Tag as Class - Spellbreaker"] = {
1270877,
},
["Campo di Emozioni v7"] = {
1270879,
},
["Spine di Veleno"] = {
1270882,
},
["Midnight: Fine del Viaggio (Stagione 1)"] = {
1270883,
},
["Espulsione del Veleno"] = {
1270885,
},
["Convergenza Collassante"] = {
1270887,
1270888,
1270908,
},
["Invasato dal Veleno"] = {
1270895,
1295657,
1311121,
1311122,
},
["Relic 04 - The Echoless Flame located - Cave Entrance POI Marker Controller [DNT]"] = {
1270897,
},
["Caccia Eterna"] = {
1270898,
1270900,
1270901,
1271092,
},
["Controllo Trascinamento"] = {
1270902,
},
["Pacchetto di Emblemi dell'Alba dell'Avventuriero"] = {
1270905,
},
["Decrease Blessing by 10 - Self-Resurrect [DNT]"] = {
1270909,
},
["Borsa Venerabile di Emblemi dell'Alba del Veterano"] = {
1270910,
},
["Lancio del Patto d'Argento"] = {
1270911,
},
["Aiuto di Dak'zor"] = {
1270917,
1270920,
},
["[DNT]Ignition"] = {
1270919,
},
["Impatto Fendistelle"] = {
1270921,
1283590,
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
["Portale: Arena Sfregiavuoto"] = {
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
["Difesa dell'Avamposto del Vuoto"] = {
1270959,
},
["Relic 04 - Containment Ward Beam from Bunny [DNT]"] = {
1270960,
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
["Ornamenti del Fuoco Solare"] = {
1270977,
},
["Divergenza del Crepuscolo"] = {
1270980,
1270981,
1270982,
1270983,
},
["Temerarietà del Fuoco Solare"] = {
1270985,
1285051,
},
["Segnale Sé per Q04A Opzioni Azioni"] = {
1270989,
},
["Q04A Collect Complete - Q04B Complete or Ready to Turn In"] = {
1270991,
},
["Difendere la Posizione!"] = {
1270994,
},
["Segnale Sé per Q04B Opzioni Azioni"] = {
1270996,
},
["Q04B Collect Complete - Q04A Complete or Ready to Turn In"] = {
1270997,
},
["Q04B Collect Complete - Q04A Not Complete"] = {
1270999,
},
["Segnalatore Arcano"] = {
1271003,
},
["Assalti di Ghiaccio"] = {
1271004,
1271009,
},
["Apparizione Focalizzatore della Linea di Faglia"] = {
1271005,
1271021,
},
["Relic 04 - Containment Ward Beam from Morta'ka Clone [DNT]"] = {
1271006,
},
["[DNT] Voidwalker Transform VFX"] = {
1271015,
},
["In Cerca di Redenzione"] = {
1271016,
},
["[DNT] Player Immune"] = {
1271018,
},
["[DNT] Player Immune Ends"] = {
1271022,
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
["Uscita dalla Forma di Straziatore"] = {
1271027,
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
["Cielo Vincolato dal Vuoto"] = {
1271041,
1271042,
1271043,
1271046,
1271052,
},
["Lancio Ritardo Hakkar"] = {
1271056,
},
["Lancio Hakkar"] = {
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
["Sovraccarico Divino"] = {
1271077,
},
["Schianto Esplosivo"] = {
1271079,
1271080,
1271083,
},
["Infusione del Vuoto 1"] = {
1271082,
},
["Infusione del Vuoto 2"] = {
1271085,
},
["Catturato?"] = {
1271086,
},
["Infusione del Vuoto 3"] = {
1271087,
},
["Infusione del Vuoto 4"] = {
1271088,
},
["[DNT] Catchable Fish - Invis Aura"] = {
1271089,
},
["Artigli Trituranti"] = {
1271099,
},
["Accordo della Terra"] = {
1271104,
},
["Focus Meditativo"] = {
1271105,
},
["Raggio per il Portale"] = {
1271107,
},
["[DNT] Quest Boss Kill Credit to Taplist"] = {
1271109,
},
["A Lui Ci Penso Io Leggendario: Nullaeus"] = {
1271114,
1284796,
},
["Ruggito Minuscolo"] = {
1271121,
},
["Viticcio Soffocante"] = {
1271136,
},
["[DNT] Cancel Auras - Fish Caught"] = {
1271139,
},
["Raggio Oculare Potenziato"] = {
1271144,
},
["Infestazione Fungina"] = {
1271151,
},
["Fusino Fungino"] = {
1271154,
1271156,
1271407,
1281351,
1285013,
},
["Chiazza di Rovi"] = {
1271158,
1271159,
1271160,
1271161,
1271307,
1271309,
},
["Passo Radicato"] = {
1271162,
1285427,
1321053,
},
["Impeto Regale"] = {
1271168,
},
["Stordimento del Vuoto"] = {
1271169,
},
["Emersione Adombrata"] = {
1271172,
1271202,
1271208,
},
["Apparizione Furioso Fuso dal Vuoto"] = {
1271184,
},
["Furioso Fuso dal Vuoto"] = {
1271189,
},
["Dono dell'Asceso dell'Acqua"] = {
1271192,
},
["Ingozzamento del Vuoto"] = {
1271193,
1271194,
1271197,
},
["Sangue Rinvigorente"] = {
1271198,
},
["[DNT] Chasing Kill Thief"] = {
1271203,
1271204,
},
["Strillo Isolante"] = {
1271209,
1271210,
},
["Catenina Cantavuoto Eterna"] = {
1271211,
},
["[DNT] Create Hawkstrider"] = {
1271212,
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
["Generatore di Energia Malfunzionante"] = {
1271231,
},
["Set: Armatura da Paladino del Gladiatore Galattico"] = {
1271232,
},
["Set: Armatura da Sacerdote del Gladiatore Galattico"] = {
1271235,
},
["Modulo Scudo Malfunzionante"] = {
1271237,
},
["[DNT] Ping Combat Leona"] = {
1271238,
},
["Set: Armatura da Ladro del Gladiatore Galattico"] = {
1271239,
},
["Unità di Riparazione Malfunzionante"] = {
1271240,
},
["Set: Armatura da Sciamano del Gladiatore Galattico"] = {
1271241,
},
["Inizio Impresa"] = {
1271242,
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
["[DNT] Teleport to Sunken Temple"] = {
1271889,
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
["Respinta Vigorosa"] = {
1271260,
},
["Ondata di Penombra"] = {
1271261,
},
["[DNT] Teleport to Facing"] = {
1271263,
},
["Metamorfosi Rapida: Pecora"] = {
1271265,
},
["Domanda Ritardata"] = {
1271267,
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
["Spaventato."] = {
1271282,
1271286,
},
["Ricerca Affamata"] = {
1271283,
1291444,
1291458,
},
["Risposta del Sacerdote"] = {
1271284,
},
["Generic  Response"] = {
1271285,
},
["Risposta dello Stregone + Cacciatore di Demoni"] = {
1271287,
},
["Cimeli di Atal'aman"] = {
1271291,
},
["[DNT] Unlearn"] = {
1271292,
},
["AI Brain - Generic - Spell Visual: Scavenge w/ EmoteEat (Hufton)"] = {
1271293,
},
["Risposta del Paladino"] = {
1271295,
},
["Risposta dell'Evocatore"] = {
1271296,
},
["Mistura Rituale"] = {
1271298,
1271300,
1271302,
},
["Chiamata Acquatica"] = {
1271303,
},
["Al Chiaro di Luna"] = {
1271305,
},
["Dimissioni"] = {
1271306,
1271990,
},
["Raggio per il Portale 2"] = {
1271310,
},
["Beam to Portal 3 [DNT]"] = {
1271311,
},
["Beam to Portal 4 [DNT]"] = {
1271313,
},
["Dono di Eternus: Protettore"] = {
1271318,
},
["Bagno di Sangue Primordiale"] = {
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
["Dono di Eternus: Carnefice"] = {
1271324,
},
["Dono di Eternus: Salvatore"] = {
1271325,
},
["[Do Not Translate ] Play Scene"] = {
1271333,
},
["Raccolta Uovo di Fenice Benedetto"] = {
1271354,
},
["Marchio del Vuoto"] = {
1271355,
1280015,
1280016,
1280023,
1280024,
1282399,
},
["[DNT] Wood Witch Cosmetic Channel"] = {
1271367,
},
["Force Hover and Loc Facing [DNT]"] = {
1271369,
},
["Intercessione Disponibile"] = {
1271374,
},
["Capolavoro: Baluardo"] = {
1271383,
},
["Illuminazione Resurrezione in Combattimento"] = {
1271390,
1271398,
1271400,
},
["[DNT] Dissolve Out Slow"] = {
1271392,
},
["[DNT] Channel: Arcane Beam to Target"] = {
1271401,
1286900,
},
["Faro di Speranza"] = {
1271402,
},
["[DNT] Arcantina Key"] = {
1271405,
},
["Inizio Viaggio di Arator"] = {
1271406,
},
["Martello del Vuoto"] = {
1271409,
},
["[DNT] Tutorial Quest Complete"] = {
1271415,
},
["Segnalatore Abbondante"] = {
1271425,
},
["Scatto Amplificato"] = {
1271431,
},
["Unlock Normal [DNT]"] = {
1271434,
},
["Capolavoro: Arma"] = {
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
["Visuale Combattimento Condizionato"] = {
1271448,
1271452,
1271462,
},
["Guardia Soffocante"] = {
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
["Riflesso di Radiosità"] = {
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
["Esposizione del Nucleo"] = {
1271511,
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
["Inganno di Xal'atath"] = {
1271525,
},
["TEST - Underwater Walking"] = {
1271536,
},
["AI Brain - TwilightsBlade - Spell Visual: ChannelCastOmniUp (Hufton)"] = {
1271539,
},
["Arto per Arto"] = {
1271540,
},
["Riserva di Fiato - 5%"] = {
1271541,
1271542,
1271544,
},
["Incenso Protettivo"] = {
1271545,
},
["[DNT] 12.0 Dungeon - Voidscar Arena - Sound Squisher"] = {
1271546,
},
["Falco delle Guglie Vile"] = {
1271549,
},
["20 Energy on Melee Hit [DNT]"] = {
1271550,
1271551,
},
["Raccolta Tetto di Cuccia di Durotar per l'Amico di Zampa"] = {
1271555,
},
["Raccolta Tetto di Cuccia di Cantoeterno per l'Amico di Zampa"] = {
1271556,
},
["Avanzamento Missione"] = {
1271557,
1271597,
1271708,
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
["Assalti Destabilizzanti"] = {
1271577,
1271579,
1284963,
},
["[DNT] Vendors Visited - Cover"] = {
1271578,
},
["Cadavere Disorientato dal Vuoto"] = {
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
["Scorticamento Tagliente"] = {
1271610,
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
["Credenza Fuori Fase"] = {
1271633,
},
["Artiglio Gemello"] = {
1271635,
1271636,
1271657,
},
["[DNT] Ribbon, Medium"] = {
1271651,
},
["Intrappolamento Separante"] = {
1271661,
1271662,
1271671,
1271692,
},
["Furia della Stella"] = {
1271663,
},
["Segnale Campagna di Decimus"] = {
1271669,
1271752,
},
["Modalità Guerra Controllata"] = {
1271673,
1271675,
},
["Cappello Rossomatto"] = {
1271680,
1287298,
},
["Fame Miserabile"] = {
1271681,
},
["Sganciare!"] = {
1271682,
},
["Logorato dalla Neve"] = {
1271683,
},
["Calmare lo Zampalesta"] = {
1271685,
},
["Risucchio di Vita Potenziato"] = {
1271689,
},
["Anima Fortificata"] = {
1271694,
},
["Dragone di Mana Svincolato"] = {
1271698,
},
["Cosmetic - Talk Set, Upper [DNT]"] = {
1271700,
1271701,
},
["12.0.5 Event - Prop Hunt - ADMIN"] = {
1271706,
},
["Decifrazione Rune"] = {
1271713,
1271714,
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
["Sputo Entropico"] = {
1271725,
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
["Runa dell'Ancoraggio"] = {
1271737,
},
["Dardo d'Angoscia"] = {
1271741,
},
["Fendente del Turbine"] = {
1271744,
},
["Agonia Vorace"] = {
1271745,
1271746,
},
["Pioggia Entropica"] = {
1271747,
1271750,
1271751,
1271756,
1281952,
1281955,
1281957,
},
["Affondo Cosmico"] = {
1271769,
},
["diver test"] = {
1271772,
},
["Trasporto Boccia del Granchio"] = {
1271776,
1271780,
},
["Cieli di Pa'ku"] = {
1271778,
},
["[DNT] Port to Dornogal"] = {
1271779,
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
["Morbo dello Sfinimento"] = {
1271800,
1272126,
1272127,
},
["Play RTC: CH 5 Q04 Zul'jarra Is Healed (LQM)"] = {
1271801,
},
["Morbo delle Lingue"] = {
1271802,
1272122,
1272123,
},
["Granchio Corrotto dal Vuoto"] = {
1271804,
},
["[DNT] Break Stun"] = {
1271805,
},
["Raccolta Paravento Dorato dei Pandaren"] = {
1271810,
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
["Luce nel Buio"] = {
1271817,
1271896,
1271934,
},
["Uscita Recupero"] = {
1271820,
},
["Altura del Carnefice"] = {
1271821,
1271822,
},
["Set Partner Var TEST (Hufton)"] = {
1271837,
},
["Ferite Esacerbate"] = {
1271839,
},
["Razeshi C."] = {
1271843,
},
["Spora del Ritorno del Micomante"] = {
1271852,
1286908,
1286909,
1286989,
1286990,
1286991,
1286993,
1299014,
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
["[DNT] Bench Delay 3 seconds"] = {
1271890,
},
["[DNT] Phase-Lost Furniture Drop-off Ping"] = {
1271899,
},
["Raccolta Folgoratic 3000"] = {
1271900,
},
["[DNT] Wrong Object Warning"] = {
1271902,
},
["Illuminazione Furia del Cielo"] = {
1271904,
},
["[DNT] Housing - Tutorials - Push Back to Adventure"] = {
1271905,
},
["[DNT] Remove Object Aura"] = {
1271906,
},
["Illuminazione Intelletto Arcano"] = {
1271907,
},
["Illuminazione Urlo di Battaglia"] = {
1271909,
},
["Illuminazione Marchio Selvaggio"] = {
1271910,
},
["Illuminazione Parola del Potere: Fermezza"] = {
1271911,
},
["Illuminazione Benedizione del Bronzo"] = {
1271912,
},
["Cleanup After Cutscene SFO [DNT]"] = {
1271916,
},
["Tocco Benedetto"] = {
1271918,
1271945,
},
["[DNT] Turn-in Trigger: Cradenza"] = {
1271922,
},
["New Warrior Talent [NYI]"] = {
1271924,
},
["Raccolta Zerbino Naturalmente Elegante"] = {
1271935,
},
["Raccolta Vaso con Decorazione Semplice e Fiori"] = {
1271936,
},
["Scudo Sacrificale"] = {
1271958,
1273829,
},
["Avvio Avamposto"] = {
1271965,
},
["Sputo di Tuorlo"] = {
1271966,
1271968,
1271969,
},
["Vittoria Assoluta"] = {
1271970,
1271973,
},
["Dominating Victory [DNT]"] = {
1271971,
},
["[DNT] Visibility"] = {
1271977,
1271979,
},
["Evocazione: Mercante delle Scorribande"] = {
1271978,
1271983,
1271984,
},
["Balzo del Campione"] = {
1271985,
},
["Proiezione dei Ren'dorei"] = {
1271986,
},
["Ombry"] = {
1271988,
},
["Uscita dall'Altura del Carnefice - Rimozione Prompt Modalità Guerra"] = {
1271989,
1278112,
},
["Cuscino Fuori Fase"] = {
1271991,
},
["Tagliere di Formaggi Fuori Fase"] = {
1271992,
},
["Fenicottero da Giardino Fuori Fase"] = {
1271993,
},
["Sedia Artigianale Fuori Fase"] = {
1271994,
},
["Pentola Fuori Fase"] = {
1271995,
},
["Candelabro Fuori Fase"] = {
1271996,
},
["Diari Fuori Fase"] = {
1271997,
},
["Marito Fuori Fase"] = {
1271998,
},
["[DNT] Turn-in Trigger: Pillow"] = {
1271999,
},
["Ritessitura degli Oggetti Slegati"] = {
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
["Impianto Idraulico Etereo"] = {
1272036,
},
["Tecnologia Eterea"] = {
1272037,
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
["Lama del Traditore"] = {
1272065,
1272080,
1273800,
},
["12.0 Z3 - Legends - Relic 07 - Course Client Scene - Delayed Boss Whisper to Mount Up [DNT]"] = {
1272070,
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
["Pelle del Guardiano"] = {
1272094,
1272097,
},
["Velocità Tonante"] = {
1272101,
},
["[DNT] Twilight Cultist Garb"] = {
1272103,
},
["Camuffamento Scaltro"] = {
1272108,
1273896,
},
["Ingannato"] = {
1272110,
},
["[DNT] Scale for Void Assaults"] = {
1272111,
},
["Curse Surge 05 - Scenario Aura"] = {
1272121,
},
["Pugnale Anestetizzante"] = {
1272125,
},
["Mistura Paralizzante"] = {
1272132,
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
["Dono della Velocità"] = {
1272148,
1279743,
1279747,
1279752,
},
["Arte della Lama"] = {
1272153,
},
["Spegnimento Candela"] = {
1272157,
},
["Borsello di Marne di Lucevuota dello Scorribandiere"] = {
1272164,
},
["Cucciolo di Alardente"] = {
1272165,
},
["Energia Universale"] = {
1272175,
},
["Raccolta Panca d'Ardesia degli Amani"] = {
1272177,
},
["Bandiera della Vittoria Galattica"] = {
1272178,
},
["Impulso Eccentromagico - Non Acquistato"] = {
1272179,
},
["Creazione Esca - Non Acquistata"] = {
1272180,
},
["Incantamento Esca - Non Acquistato"] = {
1272181,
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
["Travestimento Parziale da Cultista del Crepuscolo"] = {
1272225,
1272226,
},
["Finalizzazione Travestimento"] = {
1272227,
},
["Raccolta Copricapo"] = {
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
["Tieni Scoots"] = {
1272267,
},
["Dissangosciamento"] = {
1272269,
1272270,
1272272,
1272297,
},
["PH: Prop Hunt - Battlefield - 20 players (4v4)"] = {
1272276,
},
["[DNT] Spawn Stolen Red Present - Tutorial Version"] = {
1272278,
},
["Restituisci Scoots"] = {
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
["Sgranocchiato"] = {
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
["Scudo Benedetto dalla Luce"] = {
1272298,
},
["Benedizione della Potenza"] = {
1272300,
1272321,
},
["Har'kuai Flavor - Haranir Youngling Puddle Jump - 01 Jump Charge Dest Extended [DNT]"] = {
1272302,
},
["[DNT] Titanic Failsafe Scene"] = {
1272304,
},
["Rituale Cosmico"] = {
1272307,
},
["Conservazione dell'Energia"] = {
1272308,
},
["[DNT] Local Vehicle - Carrying on Back (Cradenza)"] = {
1272309,
},
["Volo Sospeso Necrotico"] = {
1272314,
},
["Har'kuai Flavor - Haranir Youngling Puddle Jump - 02 Splash Visual [DNT]"] = {
1272316,
},
["Negromanzia del Crepuscolo"] = {
1272319,
},
["Sfogo Concentrato"] = {
1272320,
},
["AI Brain - Generic - Spell Visual: Sleep, 2 min"] = {
1272323,
},
["Schiuma Primordiale"] = {
1272325,
1272344,
1280096,
},
["Potenziale Realizzato"] = {
1272326,
},
["test (hufton)"] = {
1272330,
},
["Vortice Stellare"] = {
1272337,
1272450,
1272603,
1275778,
1275780,
1279703,
1279706,
},
["12.0.5 Event - Prop Hunt - Achievements - Seeker - Team Gets All Hiders < 2min | Timer - 02:02"] = {
1272341,
},
["Poison Missile - Cosmetic"] = {
1272345,
1273400,
},
["[DNT] Cancel Convo and SAW In Progress Aura"] = {
1272348,
1272360,
},
["Benedizione dello Zelo"] = {
1272350,
1272353,
1272388,
},
["Benedizione di Ori'kassi"] = {
1272351,
},
["Parole di Saggezza"] = {
1272352,
},
["Raccolta Stanza Quadrata Grande"] = {
1272357,
},
["Consapevolezza del Profeta"] = {
1272359,
},
["[DNT] Run \"Time to Go Home\" after delay"] = {
1272361,
},
["[DNT] Time to Go Home"] = {
1272362,
},
["Visione in Corso"] = {
1272363,
},
["Concentrazione Cieca"] = {
1272364,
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
["Vigore Celestiale"] = {
1272376,
},
["Raccolta Mensola di Valdrakken"] = {
1272377,
},
["Spirito Zelante"] = {
1272380,
1272423,
1272425,
1276243,
1276476,
1276713,
1276719,
},
["Distorsione Stellare"] = {
1272384,
1272458,
1279704,
1279705,
},
["Curse Surge 04 - Scenario Aura"] = {
1272385,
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
["Tridente Folgorante"] = {
1272408,
1280255,
1280256,
1280257,
1280263,
1280285,
},
["[DNT] Local Vehicle - Carrying on Back (Husband)"] = {
1272414,
},
["Spirale del Fuoco Solare"] = {
1272415,
},
["Scrutare nell'Abisso"] = {
1272416,
},
["Corsa del Vuoto"] = {
1272422,
1272778,
},
["Avatar del Castigo"] = {
1272426,
},
["Avatar dell'Ira"] = {
1272427,
},
["Avatar della Protezione"] = {
1272428,
},
["Pezzi di Minerale"] = {
1272429,
1272433,
1275965,
1275967,
},
["Lame Forgiate dall'Anima"] = {
1272432,
},
["Preparazione Sali"] = {
1272438,
1273026,
},
["[DNT] Kill Credit: Helped Retrieve Objects"] = {
1272442,
},
["Autoimmobilizzazione e Invisibilità (Permanente)"] = {
1272445,
},
["Trasferimento del Chi"] = {
1272452,
1272454,
},
["Istinto Instabile"] = {
1272453,
1272462,
},
["Corazza di Ultradonte"] = {
1272460,
},
["Segnale del Pacchetto Interdimensionale"] = {
1272463,
},
["Calcio Aggiuntivo"] = {
1272464,
},
["Spirito della Guaritrice"] = {
1272471,
},
["Avatar Sacro"] = {
1272478,
1272489,
},
["Rintocco Cosmico"] = {
1272479,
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
["Spawn Orb [DNT]"] = {
1272537,
},
["Mensola di Valdrakken"] = {
1272572,
},
["[DNT] Destroy Summoning Pylon Cosmetic"] = {
1272573,
},
["[DNT] Ping Reinforcements"] = {
1272574,
},
["Stendardo del Cuore della Foresta"] = {
1272575,
},
["Brannocchiale 3000"] = {
1272576,
},
["Stendardo con Anello del Pretendente"] = {
1272578,
},
["Velo Ombrale"] = {
1272579,
},
["Sella di Scorta Gilneana"] = {
1272580,
},
["Nero Tempestoso"] = {
1272583,
},
["Tappeto con Scarabei Arrotolato"] = {
1272588,
},
["[dnt] Q03 - salt ai cast trigger"] = {
1272589,
},
["Tempeste della Veggenza"] = {
1272590,
1272592,
1280911,
1280912,
},
["Spruzzo Mostruoso"] = {
1272598,
},
["Fervore Sacro"] = {
1272609,
1272666,
},
["[DNT] Gossip Cooldown Aura"] = {
1272610,
},
["[dnt] 12.0 Z1 - Q03 - Extra Action Button Aura (DAS)"] = {
1272612,
},
["Candeliere Solare di Dalaran"] = {
1272614,
},
["Annulla Completo di Trasmogrificazione"] = {
1272615,
1283375,
},
["Canalizzazione Angoscia"] = {
1272616,
},
["Spinta al Volantino"] = {
1272650,
},
["Miasma della Fenditura"] = {
1272653,
},
["[DNT] Detect Invis - Quest Zone-Specific 1"] = {
1272661,
},
["Cancello delle Fogne di Dalaran"] = {
1272662,
},
["12.0.5 Event - Prop Hunt - Achievements - Hider - Untagged - Full Round [MARKER]"] = {
1272663,
},
["Muro di Trenini Gioioso di Belgioioso"] = {
1272676,
},
["Arma del Vento"] = {
1272678,
},
["Trascinamento d'Acqua"] = {
1272679,
},
["Spedizione: Pinnacolo dei Ventolesto"] = {
1272680,
},
["Scarimpatto"] = {
1272683,
},
["Agilità Marziale"] = {
1272685,
},
["Dispositivo da Difesa della Casa"] = {
1272688,
},
["Strappo Squarciante"] = {
1272689,
1272726,
},
["Agitatore dell'Angoscia di Astalor"] = {
1272690,
1272693,
1272720,
},
["Vista Ombrale"] = {
1272691,
},
["[DNT] Umbral Sight - Distract"] = {
1272692,
},
["Urto dello Zenith"] = {
1272694,
1272696,
1291484,
},
["FX Testing - Enchant Visual [DNT]"] = {
1272695,
},
["Angoscia Agitata"] = {
1272698,
},
["Spirito del Vendicativo"] = {
1272699,
},
["Spirito della Difenditrice"] = {
1272700,
},
["[DNT] Misplaced Unit Despawn Timer (30 sec)"] = {
1272706,
},
["Equipaggiamento Universale Adattabile"] = {
1272707,
},
["Channel: Shadow Necromancy Ball (With Pool) [DNT]"] = {
1272709,
},
["Fiala dei Sin'dorei Smaltata"] = {
1272712,
},
["Channel: Void Necro Hands [DNT]"] = {
1272714,
},
["Sacca di Algatorta"] = {
1272715,
},
["Rivelazione Nemici Ammantati"] = {
1272717,
},
["Spedizione: Traversa degli Intrighi"] = {
1272718,
},
["Teach Taxi Nodes - Founders Point - (POC)"] = {
1272721,
1272943,
1272944,
},
["Torcia del Concilio dell'Ombra"] = {
1272723,
},
["Teach Taxi Nodes - Razorwind Shores - (POC)"] = {
1272724,
},
["Spedizione: Terrazza dei Magistri"] = {
1272725,
},
["Spedizione: Caverne di Maisara"] = {
1272727,
},
["Teach Taxi Nodes - Both Neighborhoods - (POC)"] = {
1272728,
},
["Spedizione: Tana di Nalorakk"] = {
1272730,
},
["Spedizione: Valle Accecante"] = {
1272731,
},
["[DNT] Launch Threshold Breadcrumb"] = {
1272732,
},
["[DNT] To Launch or Not to Launch Breadcrumb"] = {
1272733,
},
["Spedizione: Arena Sfregiavuoto"] = {
1272734,
},
["Spedizione: Punta del Nexus Xenas"] = {
1272735,
},
["Aura Sistemazione Alloggi"] = {
1272741,
},
["<DNT> Quest Credit"] = {
1272751,
1272752,
1272835,
1272839,
},
["Protezione di Luce"] = {
1272756,
1272769,
},
["(DNT) Battlegrounds"] = {
1272757,
},
["[DNT] On Your Plot"] = {
1272762,
},
["Morte Apparente Permanente (No Stordimento, Non Tracciabile, Immune)"] = {
1272763,
},
["12.0.5 Event - Prop Hunt - Achievements - Hider - Unfound - 1.5 min | Timer - 01:30"] = {
1272764,
},
["Wall 4 Trigger"] = {
1272768,
},
["Assalti Singolari"] = {
1272770,
},
["Wall 1 Trigger"] = {
1272774,
},
["Cercatori del Crepuscolo"] = {
1272775,
},
["Evocazione 101"] = {
1272780,
1273875,
},
["Zanna della Tigre"] = {
1272781,
},
["Ascensione Velenosa"] = {
1272782,
1272784,
},
["[DNT] AoE Un-Phase"] = {
1272783,
},
["Prove del Cacciatore di Florafauna"] = {
1272785,
},
["[dnt] Anguish Channeling / Precast"] = {
1272786,
},
["[DNT] Talking Head: ZA Scenario C1 S3"] = {
1272788,
},
["Collezione di Aure"] = {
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
["Raccolta Mistura da Alchimista Arakkoa"] = {
1272805,
},
["Raccolta Bottiglia da Alchimista Arakkoa"] = {
1272806,
},
["[DNT] Talking Head: ZA Scenario C4 S2"] = {
1272807,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_7NE_Druid_StoneRune01.M2"] = {
1272808,
},
["+1.000 Aura"] = {
1272811,
},
["Scarica Abissale"] = {
1272815,
1272820,
},
["Vittima dell'Aura"] = {
1272816,
},
["Consumo Migliorato"] = {
1272817,
},
["Graffio Infettivo"] = {
1272824,
},
["Spirito Bruciato"] = {
1272832,
},
["+10.000 Aura"] = {
1272833,
},
["Aura Massima"] = {
1272834,
},
["-10.000 Aura"] = {
1272841,
},
["Lama Ombrale"] = {
1272842,
},
["Retaggio degli Haranir"] = {
1272845,
},
["Rabbia di Aln"] = {
1272846,
},
["Evocazione 404"] = {
1272848,
1273856,
},
["Vantaggio Iniziale"] = {
1272849,
1272850,
},
["Normal Prey Kill Cleanup [DNT]"] = {
1272851,
},
["Grifone dei Crestabianca"] = {
1272853,
},
["[dnt] Channel: Anguish Beam to Target"] = {
1272860,
},
["[DNT] Holding Arm Bone"] = {
1272865,
},
["Aura di Luce"] = {
1272867,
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
["[DNT] Destroy Summoning Pylon - Ping Bunny"] = {
1272898,
},
["[DNT] Niffen Loamm Wheelpot"] = {
1272901,
},
["Inganno Illusorio"] = {
1272903,
1272933,
1272935,
1272972,
1273098,
},
["Ferita del Vuoto"] = {
1272936,
},
["[dnt] Dispel Magic Visuals"] = {
1272938,
},
["Bocciolo di Faglia Tellurico"] = {
1272939,
1272942,
},
["[DNT] Niffen Loamm Wheelpot - Giant"] = {
1272940,
},
["[dnt] Summon Coalesced Anguish"] = {
1272945,
},
["Occhio di Antenorian"] = {
1272946,
1272948,
1273005,
1273121,
},
["Determinazione del Predapesci"] = {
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
["Cacciatore di Demoni Elfo del Vuoto"] = {
1272958,
},
["Curse Surge 02 - Scenario Aura"] = {
1272961,
},
["[DNT] Void Power - Update Stacks"] = {
1272969,
},
["Tentacoli Cosmici"] = {
1272971,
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
["Passaggio Tetro - Testa Parlante di Thalyssra - Fase 2"] = {
1272985,
},
["Passaggio Tetro - Testa Parlante di Thalyssra - Fase 3"] = {
1272986,
},
["Passaggio Tetro - Testa Parlante di Thalyssra - Fase 4"] = {
1272987,
},
["Assassino Preciso"] = {
1272989,
},
["12.0.0 [BEH] Holy Bolt Volley - IGC"] = {
1272992,
},
["Membrana di Muco Fresco"] = {
1272996,
},
["Viveri della Tempesta del Vuoto"] = {
1272997,
},
["Oggetti Essenziali di Livello Massimo"] = {
1272998,
},
["Raccolta Stanza Rotonda Serale"] = {
1273003,
1276735,
},
["Impatto di Espulsione Nociva"] = {
1273014,
},
["Quietus Celeris"] = {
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
["Strillo Gelasangue"] = {
1273034,
},
["Morte di Massa"] = {
1273035,
},
["Lancio Altro Braccio"] = {
1273037,
1291601,
},
["Raccolta Gioco da Tavolo \"Hol'da\""] = {
1273056,
},
["Rinforzi Sacri"] = {
1273058,
1273066,
},
["Bottiglia da Alchimista Arakkoa"] = {
1273064,
},
["Mistura da Alchimista Arakkoa"] = {
1273070,
},
["Esecuzione di Massa"] = {
1273075,
},
["Portale: Landa Fatua"] = {
1273076,
},
["Portale: Loamm"] = {
1273078,
},
["Mod Scale 90-110% + Illusion Cosmetic"] = {
1273079,
},
["[DNT] Blood Pool"] = {
1273080,
1277897,
},
["Sottomissione ad Astalor"] = {
1273088,
},
["[dnt] 12.0 Z1 - Q06 - Extra Action Button Aura (DAS)"] = {
1273090,
},
["Scudo di Nebbia d'Acqua"] = {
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
["Colpo del Guerriero di Luce"] = {
1273099,
},
["<DNT> Egg Warning"] = {
1273100,
1273111,
},
["Complete Ingredients Task - Blessing Increase Cover Spell (ERW)"] = {
1273101,
},
["Medaglione con Lince Fortunata"] = {
1273106,
},
["Set: Paramenti Cremisi del Cortigiano"] = {
1273109,
},
["[DNT] Event Complete - Push Loot"] = {
1273127,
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
["Blessing Visual - Soul Missile [DNT]"] = {
1273142,
},
["Consapevolezza Letale"] = {
1273147,
1277131,
1277134,
1277136,
},
["(DNT) Arcantina 08 - Nisha and Cyrus"] = {
1273151,
},
["Via della Stella Cadente"] = {
1273154,
},
["Spazzata del Raptor!"] = {
1273155,
1275630,
},
["Requiem della Morte"] = {
1273158,
1273375,
1286915,
},
["Presenza Necrotica"] = {
1273161,
},
["[DNT] Shoot - Recoil"] = {
1273162,
},
["Abbondante!"] = {
1273164,
},
["Potenziamento della Scheggia del Flagello"] = {
1273298,
},
["[dnt] Q06 Periodic Anguish Missiles Aura"] = {
1273299,
},
["[dnt] 12.0 Z1 - Prey Linear - Q06 - Periodic Anguish at Player"] = {
1273300,
},
["Velocità della Vittoria"] = {
1273301,
},
["[dnt] Player Channels Onto Crystal with Astalor"] = {
1273307,
1273310,
},
["Al Calduccio Vicino a un Fuoco Freddo"] = {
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
["Fiamma dell'Etere"] = {
1273322,
},
["[DNT] Make Offering Boss Emote"] = {
1273325,
},
["Persistenza!"] = {
1273331,
1283780,
},
["Ibernazione"] = {
1273333,
},
["Flusso Rilassante"] = {
1273337,
1286521,
},
["Momento di Semplicità"] = {
1273340,
},
["Blocco Leggero Illuminazione Beneficio d'Incursione"] = {
1273352,
},
["AI Brain - Generic - Spell Visual: Flight Touchdown [SitGroundDown] (Hufton)"] = {
1273355,
},
["Barriera Solare"] = {
1273356,
1273358,
},
["Granulo del Sole Lucente"] = {
1273357,
1294776,
},
["Doomsday Messenger Visual"] = {
1273363,
1273364,
},
["Cimeli di Atal'aman: Faretra"] = {
1273365,
},
["Tattica Vittoriosa"] = {
1273371,
},
["Filo di Lama Perfezionato"] = {
1273390,
},
["Fiamma Strisciante"] = {
1273394,
},
["Preparativi Comprovati"] = {
1273396,
},
["[DNT] Talking Head: Scenario C1 S1"] = {
1273397,
},
["Pietra del Ritorno del Custode del Nucleo"] = {
1273401,
1273403,
},
["Raccolta Angoscia"] = {
1273407,
1283553,
},
["Passo Glorioso!"] = {
1273418,
},
["Fase 5"] = {
1273452,
},
["Prosperità della Permanenza"] = {
1273481,
},
["Flussi di Lava"] = {
1273485,
},
["Apparizione Periodica"] = {
1273728,
1276347,
},
["Apparizione Serpeggiante"] = {
1273804,
1276351,
},
["Impatto dell'Apparizione Serpeggiante"] = {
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
["Cacciatore Paziente"] = {
1274316,
},
["Raccolta Statua dell'Orgoglio dei Lungopasso"] = {
1274824,
},
["Scudo del Nexus"] = {
1275056,
},
["Miasma Nero"] = {
1275059,
},
["[DNT] Arcane Dome - On Enter"] = {
1275121,
},
["Traslocatore del Santuario"] = {
1275541,
},
["Kill Credit - Reclaim Anguish (DNT)"] = {
1275547,
},
["Raccolta Ologiunzione dei Draenei"] = {
1275561,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_WaterWell01.M2"] = {
1275562,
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
["Rete Magica"] = {
1275638,
},
["[DNT] Generic - Update Interaction"] = {
1275652,
},
["[dnt] 12.0 Z1 - Prey Linear - Q02 - Periodic Anguish at Target"] = {
1275656,
},
["Area Movimento dello Schermo"] = {
1275686,
},
["Mastrolux 5000"] = {
1275698,
},
["[DNT] Generic Invis"] = {
1275702,
},
["Rimozione Scudi del Nexus"] = {
1275708,
},
["Lumaca da Corsa"] = {
1275717,
1275722,
1275726,
1275727,
},
["Arsenale: Lama del Crepuscolo"] = {
1275718,
},
["Evocazione: Delfino Affamato"] = {
1275731,
},
["[DNT] Has Helped Sniffenseeker 01"] = {
1276546,
},
["Raccolta Tendone degli Amani Rinforzato"] = {
1275754,
},
["Sparizione Veicolo Delfino"] = {
1275756,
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
["[DNT] Hovering, Wreath, Medium"] = {
1275770,
},
["Raccolta Grrgle Soffice Perla"] = {
1275771,
},
["[DNT] Lost Object Hint Visual - Distant Beacon"] = {
1275772,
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
["Evocazione: Add 05"] = {
1275783,
1275784,
},
["Infestazione Viscosa"] = {
1275800,
},
["Peso della Guerra"] = {
1275813,
1275814,
},
["Impeto Avventato"] = {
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
["Rimozione Scudo del Nexus Cosmetico"] = {
1275849,
},
["Protezione dei Cuccioli"] = {
1275854,
1275855,
},
["Resa al Vincitore"] = {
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
["[DNT] Snail Mail Cleanup"] = {
1275891,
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
["Conversazione Risveglio degli Antichi"] = {
1275959,
},
["Turbine Maledetto"] = {
1275961,
},
["Collegamento Dimensionale"] = {
1276062,
},
["[DNT] Endeavor Cover Aura"] = {
1276064,
},
["[DNT] Update Incense"] = {
1276065,
},
["Balzo Dentro l'Ignoto"] = {
1276075,
1311901,
},
["Rilascio Incenso"] = {
1276077,
},
["Raccolta Incenso"] = {
1276079,
},
["Presenza del Vincitore"] = {
1276084,
},
["Guadagno Garantito"] = {
1276087,
},
["Caduta Fuori dall'Ignoto"] = {
1276090,
1311902,
},
["Stregato dalla Fiamma"] = {
1276097,
},
["[DNT] Channel Visual"] = {
1276098,
},
["Segnato dalla Guerra"] = {
1276106,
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
["[DNT] Create Incense Aura"] = {
1276122,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Decor_DraperySet05.m2"] = {
1276124,
},
["Nutrimento per il Cucciolo"] = {
1276125,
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
["[DNT] Fake Quest Shader and Sparkles"] = {
1276154,
1281905,
1304228,
},
["Combinazione dei Pezzi"] = {
1276160,
},
["Esplosione del Vittorioso"] = {
1276175,
},
["Esplosione dell'Assalitore"] = {
1276176,
},
["Esplosione dell'Efficiente"] = {
1276178,
},
["Insensibilità agli Odori"] = {
1276179,
},
["Esplosione del Berserker"] = {
1276180,
},
["Dominio di Argus: Carceriere di Antoran"] = {
1276182,
},
["Armed [DNT]"] = {
1276187,
},
["Cambio della Guardia"] = {
1276227,
},
["Inizio Adunata degli Elfi"] = {
1276235,
},
["[DNT] Object of Interest Outline"] = {
1276236,
},
["Camuffamento da Orco dell'Arcantina"] = {
1276240,
1276253,
},
["Inizio Battaglia del Ponte"] = {
1276244,
},
["Inizio L'alba di un Nuovo Pozzo"] = {
1276246,
},
["Soffio di Albafuoco"] = {
1276247,
1276373,
},
["12.0 Local 13 Q03a Accept Hannan Leaves (JKP)"] = {
1276256,
1282413,
},
["Reintegrazione"] = {
1276276,
1276278,
1276369,
1276435,
1276440,
},
["Dominio di Argus: Dama della Rovina"] = {
1276282,
},
["Dominio di Argus: Inquisitore di Antoran"] = {
1276283,
},
["Sferzata della Lince Fortunata"] = {
1276284,
},
["12.0 [DNT] OLD (JKP)"] = {
1276290,
},
["Curse Surge 03 - Scenario Aura"] = {
1276295,
},
["Evocazione: Rana Nociva"] = {
1276331,
1276332,
1276740,
1276741,
1276742,
1277379,
1277381,
},
["Balzo Velenoso"] = {
1276335,
1276336,
1276338,
},
["Sonar"] = {
1276337,
},
["Vilebranch Totem [DNT]"] = {
1276352,
},
["Evocazione: Lupo degli Zannavile"] = {
1276353,
1276354,
1276781,
1276782,
1277395,
1277396,
},
["Cumuli d'Ossa"] = {
1276357,
},
["[DNT] Create Key Part"] = {
1276360,
1276431,
},
["Evocazione: Madre della Stirpe"] = {
1276384,
1276385,
1276387,
},
["Cumuli d'Ossa Infusi"] = {
1276391,
},
["Schiusa Sputazzine"] = {
1276392,
1276393,
1313540,
},
["Aureola Albafolle"] = {
1276399,
1276427,
1276436,
1276468,
1276470,
},
["Principessa della Carneficina"] = {
1276430,
},
["Mano Dominante"] = {
1276433,
},
["[DNT]Spawn visual"] = {
1276439,
},
["Rito del Servizio: Signore degli Imp"] = {
1276452,
},
["Rito del Servizio: Vildevastatore"] = {
1276467,
},
["Orario di Consegna"] = {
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
["Scintillardente"] = {
1276485,
},
["Raccolta Statua della Gloria dei Lungopasso"] = {
1276489,
},
["[DNT] Leyline Visual"] = {
1276513,
},
["Paradiso e Inferno"] = {
1276524,
1276525,
1276526,
1276527,
1287445,
},
["Breccia Dimensionale"] = {
1276529,
1276531,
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
["[DNT] Demo Shout"] = {
1276555,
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
["Benedizioni della Medicina"] = {
1276570,
},
["Benedizioni dei Bambini"] = {
1276571,
},
["Benedizioni delle Profondità"] = {
1276572,
},
["Benedizioni della Pestilenza"] = {
1276573,
},
["Benedizioni dei Viaggiatori"] = {
1276574,
},
["Benedizioni del Sotterfugio"] = {
1276575,
},
["Benedizioni dell'Abbondanza"] = {
1276576,
},
["Uscita dallo Spazio Slegato"] = {
1276577,
},
["Benedizioni del Pericolo"] = {
1276578,
},
["Benedizioni della Crescita"] = {
1276579,
},
["[DNT] Exit Phase Wading EAB"] = {
1276580,
},
["[DNT] Unit of Interest Gears (<20 yds)"] = {
1276582,
1313469,
},
["Impeto Roccioso"] = {
1276586,
},
["[DNT] Despawn Dolphin"] = {
1276589,
},
["[DNT] Scent Trail 1 Area Fill"] = {
1276590,
},
["Noia del Delfino"] = {
1276591,
},
["Evocazione Velenosa"] = {
1276603,
},
["Fregatura"] = {
1276626,
},
["Salto di Midnight al Livello 90"] = {
1276629,
},
["[DNT] Loa Blessings - Reset"] = {
1276633,
},
["Raccolta Tavolo del Magazzino Elegante"] = {
1276634,
},
["Raccolta Lavabo Elfico Elegante"] = {
1276636,
},
["[DNT] Loa Blessings - Unlock"] = {
1276637,
},
["Summon T1 - Soulcaller Spawn"] = {
1276643,
},
["Aspetto Innocente"] = {
1276649,
},
["Anu'shalla, Guida dell'Ombra"] = {
1276650,
},
["[DNT]Spirit Encounter Start"] = {
1276656,
},
["Portali Stabilizzati"] = {
1276661,
},
["Runa Vantus - Belo'ren, Prole di Al'ar"] = {
1276666,
1276669,
},
["[DNT] Test Aura Stacks"] = {
1276668,
},
["Fibra dell'Agonia Vivente"] = {
1276677,
1276678,
1276680,
},
["Combattente Scaltro"] = {
1276679,
},
["Runa Vantus - Scoccare della Mezzanotte"] = {
1276682,
},
["Runa Vantus - L'ura"] = {
1276683,
},
["Runa Vantus - Chimaerus il Dio Mai Sognato"] = {
1276685,
1276686,
},
["Runa Vantus - Imperatore Averzian"] = {
1276687,
1276688,
},
["Pausa Fiutatutto 01"] = {
1276690,
},
["Runa Vantus - Vorasius"] = {
1276691,
1276698,
},
["Consegna Viscida"] = {
1276694,
1276696,
1276697,
1276703,
},
["Pausa Fiutatutto 02"] = {
1276695,
},
["Pausa Fiutatutto 03"] = {
1276699,
},
["Runa Vantus - Re Caduto Salhadaar"] = {
1276704,
1276705,
},
["Runa Vantus - Vaelgor ed Ezzorak"] = {
1276708,
1276709,
},
["Runa Vantus - Avanguardia Lucecieca"] = {
1276711,
1276712,
},
["Runa Vantus - Corona del Cosmo"] = {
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
["Oblazione del Tiranno"] = {
1276746,
1276767,
},
["Raccolta Effige del Magistro del Cercaprede"] = {
1276749,
},
["Raccolta Effige del Meccanista del Cercaprede"] = {
1276751,
},
["Venti Rovinosi"] = {
1276752,
1276770,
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
["Ritorno dell'Aralda"] = {
1276771,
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
["Lore Object [DNT]"] = {
1276784,
1276949,
1276991,
1276992,
1276996,
1276997,
1276998,
},
["Raccolta Busto del Crepuscolo del Cercaprede"] = {
1276785,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Crafting_Tongs01.m2"] = {
1276786,
},
["Adeguamento Mondo"] = {
1276787,
},
["[DNT] Anu'shalla, Shadow's Guidance Unlocked"] = {
1276806,
},
["Conio dei Corvolesto"] = {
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
["Inondato dall'Angoscia"] = {
1276883,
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
["Trasmutazione: Nucleo del Vuoto Elementale"] = {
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
["Scudo Infuso"] = {
1276945,
},
["Curse Surge 01 - Scenario Aura"] = {
1276953,
},
["Fauce Ammorbata"] = {
1276956,
1276960,
},
["[DNT] Arcane Acrobatics - Vehicle Auras NOT USED"] = {
1276957,
},
["Raccolta Ape"] = {
1276965,
1276971,
},
["12.0 Delves - TwilightsBlade02 - V02 - Lil Loa: Summon Text (Hufton)"] = {
1276966,
},
["Icore Mutagenico"] = {
1276977,
},
["[DNT] Flower Area Trigger"] = {
1276979,
},
["Consacrazione Divina"] = {
1276981,
1276982,
1287730,
1287733,
1287734,
},
["Spruzzo di Tossina"] = {
1276988,
},
["Coperto di Tossine"] = {
1276995,
},
["Impatto dell'Icore Mutagenico"] = {
1277001,
},
["Evocazione: Coniglio della Linea di Faglia Malfunzionante"] = {
1277004,
},
["Zelo Mutagenico"] = {
1277014,
1277028,
1288266,
},
["Summon T1 - Spawn Young"] = {
1277017,
},
["Fortuna Altalenante"] = {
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
["Raccolta Stendardo"] = {
1277040,
},
["Stendardo Lacero"] = {
1277041,
},
["Squarcio Mutilato"] = {
1277051,
1285998,
},
["[DNT] Terminas Scry Blast Camera Effect"] = {
1277053,
},
["[dnt] Teleport and Kneel"] = {
1277056,
},
["Scelta Portatore dello Stendardo"] = {
1277076,
},
["Rete da Secche"] = {
1277090,
},
["Rete a Triplo Filo"] = {
1277091,
},
["[dnt] Self Kneel 3 seconds"] = {
1277110,
},
["Cella Stendardo Scelta per Funzione"] = {
1277111,
},
["Evocazione: Cella Stendardo"] = {
1277113,
},
["Vildardo Superiore"] = {
1277116,
},
["Morso Abissale"] = {
1277117,
},
["[dnt] Name Override Blood Knight"] = {
1277149,
},
["Strumento Divino"] = {
1277162,
},
["[DNT] Portal Closed"] = {
1277163,
},
["[DNT] Portal Open"] = {
1277164,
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
["Colpi Frantumanti"] = {
1277183,
},
["Stendardi delle Imprese"] = {
1277186,
},
["Stendardo Piazzato"] = {
1277188,
},
["Collezione di Scacchi di Sanctuarium"] = {
1277191,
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
["Vitalità Empia"] = {
1277235,
},
["Guardinghi di Resina"] = {
1277243,
},
["Cardine del Crepuscolo"] = {
1277264,
},
["Preda: Modalità Normale"] = {
1277272,
},
["[DNT] Set Facing"] = {
1277276,
},
["Riposizionatron di Meccagon Instabile"] = {
1277282,
},
["Brezza Mattutina"] = {
1277302,
},
["Unione Pagine di Sonetti"] = {
1277307,
},
["Occhiali del Tecnico"] = {
1277314,
1277316,
1277319,
},
["Reviviscenza del Vuoto"] = {
1277320,
},
["KCtP: Visionstone Activated [DNT]"] = {
1277322,
},
["[DNT]Boss 3 Initial Knockback"] = {
1277357,
},
["Varchi dell'Abisso"] = {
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
["Forgia del Vuoto"] = {
1277384,
},
["Vigore dell'Invocatrice dell'Onda"] = {
1277386,
},
["Portale: Guglie di Arakk"] = {
1277390,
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
["Scudo della Fioritura di Luce"] = {
1277404,
},
["Alapetalo di Orweyna"] = {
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
["Portale: Rocca della Corona di Ghiaccio"] = {
1277411,
},
["Portale: Accademia di Algeth'ar"] = {
1277414,
},
["Portale: Eredath"] = {
1277416,
},
["Ripristino Pagine"] = {
1277423,
},
["[DNT]12.0 Dungeon - Generic - Drop PC Combat"] = {
1277432,
},
["Borsa dell'Anima del Mondo"] = {
1277436,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Furniture_Table01.m2"] = {
1277437,
},
["<DNT> Direct"] = {
1277438,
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
["Armatura della Luce"] = {
1277443,
},
["Protezione del Chi"] = {
1277444,
1277446,
},
["Increase Blessing by 9 [DNT]"] = {
1277450,
},
["Cosmosi: Tenebre"] = {
1277470,
},
["Cosmosi: Raggio del Nulla"] = {
1277471,
},
["Cosmosi: Soffio di Terrore"] = {
1277472,
},
["Cosmosi: Ululato del Vuoto"] = {
1277473,
},
["Condotto Attivo"] = {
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
["Espulsione da Midnight"] = {
1277561,
1277562,
},
["Learned From You Scene (DNT)"] = {
1277563,
},
["Attraverso gli Occhi"] = {
1277565,
},
["12.0.5 Event - Prop Hunt - Scenario - Boot from Instance"] = {
1277568,
},
["12.0.5 Event - Prop Hunt - Scenario - Boot from Instance - Confirm"] = {
1277570,
},
["Precisione Critica"] = {
1277572,
},
["[dnt] 12.0 Z4 - Local 14 - Q08 - Cleanup Buffs"] = {
1277594,
},
["Lancio di Chiarolegno"] = {
1277649,
},
["Raccolta Poltrona Imbottita Elegante"] = {
1277650,
},
["Generic - Spawn Alpha (25%)"] = {
1277653,
},
["Orweyna Hates Amarakk Scene (DNT)"] = {
1277656,
},
["Infezione Contorcente"] = {
1277661,
},
["Ricaduta Velenosa"] = {
1277664,
1277665,
1277666,
},
["Orweyna Can Apologize Scene (DNT)"] = {
1277667,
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
["[DNT] Quest Tracking"] = {
1277680,
},
["Arcanergizzato!"] = {
1277682,
},
["Alfiere"] = {
1277683,
},
["Boss Beam Cosmetic [DNT]"] = {
1277688,
1277689,
},
["12.0.5 Prop Hunt - End of Game, after looting reward chest"] = {
1277695,
},
["Decisamente Non una Roccia"] = {
1277697,
},
["[DNT] Cosmetic Phase Aura - Eshaye 2"] = {
1277698,
},
["Controllo Tre Stendardi di Fila"] = {
1277699,
},
["Un Po' di Male"] = {
1277700,
},
["Lattina da Calciare"] = {
1277701,
},
["Roccia Ambigua"] = {
1277702,
},
["[DNT] Talking Head: ZA Scenario C1 S1"] = {
1277703,
},
["Il Tesoro di un Altro"] = {
1277704,
1277705,
},
["Fiamma Fluente"] = {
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
["Bestie di Alto Valore"] = {
1277733,
},
["[DNT] Dark Orb"] = {
1277735,
},
["Cercatore Mentale"] = {
1277744,
1278116,
1278123,
1278126,
1278127,
},
["Caricato di Spore"] = {
1277745,
1277747,
1277761,
},
["Fuoco di Copertura"] = {
1277749,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Lighting_LampPost01.m2"] = {
1277750,
},
["[DNT] [AUTOGEN] Collect - Anim doesn't play - Self-Pouring 590 Quel'Lithien Red"] = {
1277751,
},
["Distruzione Stendardi al Completamento"] = {
1277758,
},
["Raccolta Gazebo di Lunargenta Dorato"] = {
1277766,
},
["Scalfito"] = {
1277767,
},
["[DNT] Energy Portal"] = {
1277768,
},
["[DNT] Ethereal Energy Beam"] = {
1277771,
},
["Lancio Cassa Toracica"] = {
1277772,
1291596,
},
["Motivazione Rovente"] = {
1277776,
1277797,
1279157,
},
["Wind Beam - [DNT]"] = {
1277786,
},
["Conversazione sulla Scialuppa"] = {
1277789,
},
["Never Say Sorry Scene (DNT)"] = {
1277793,
},
["Taglio Netto Brutale"] = {
1277799,
},
["Thisalee And Zen'Tabra Scene (DNT)"] = {
1277800,
},
["Trasporto Batteria Eterea"] = {
1277801,
},
["[DNT] Toss Battery - Impact Damage"] = {
1277803,
},
["Demonic Portal <DNT>"] = {
1277805,
1277806,
},
["Return and Ceremony Scene (DNT)"] = {
1277807,
},
["Sferzate Feroci"] = {
1277809,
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
["Fuoco TOTALE!"] = {
1277863,
},
["Esaurimento Deflettori d'Energia"] = {
1277869,
},
["[DNT] Summon Ethereal Battery"] = {
1277871,
},
["[DNT] Place Battery on Mech's Back"] = {
1277873,
},
["Esaurimento Potenza"] = {
1277875,
},
["12.1 Delves - TwilightsBlade02 - V04 - Snake: Spawn Spell (Hufton)"] = {
1277878,
},
["12.1 Delves - TwilightsBlade02 - V04 - Snake: Instakill (Hufton)"] = {
1277884,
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
["Reindirizzamento Potenza"] = {
1277898,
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
["Ingresso..."] = {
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
["Tremolio Visuale"] = {
1277928,
1295013,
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
["Pescebranchia"] = {
1277952,
},
["Evocazione: Scintilla d'Ombra"] = {
1277954,
},
["12.0.5 Event - Prop Hunt - Prop - Basic Furniture - Exit"] = {
1277973,
},
["Glow [DNT]"] = {
1277974,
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
["Volteggio Lancia"] = {
1277993,
1278006,
1278008,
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
["Energizzazione Fractillus"] = {
1278007,
},
["Raccolta Lanterna da Locanda a Sospensione"] = {
1278013,
},
["Raccolta Lanterna da Locanda a Sospensione Lunga"] = {
1278014,
},
["[DNT] Has Helped Sniffenseeker - Always On"] = {
1278021,
},
["[DNT] Sniffenseeker Always On Cover"] = {
1278025,
},
["Segacarne"] = {
1278027,
},
["Are We the Baddies Scene (DNT)"] = {
1278036,
},
["Raccolta Altare degli Shul'ka"] = {
1278045,
},
["[DNT] Grant Kill Credit To Self - Good Neighbor [5] NO WORLD TEXT"] = {
1278046,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Crate02_Open.M2"] = {
1278050,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Rug03.M2"] = {
1278051,
},
["Deflettori Potenziati"] = {
1278057,
},
["[DNT] Channel: Read Floating Book, Troll Lich"] = {
1278058,
},
["Channel: Ethereal Arcane Beam to Target [DNT]"] = {
1278059,
},
["Raffica Eterna"] = {
1278063,
1278064,
1278065,
1278066,
},
["[DNT] Aln Visibility"] = {
1278069,
},
["[DNT] Dead, Random Pose"] = {
1278070,
},
["Effetto Grafico Arcano Casuale"] = {
1278071,
1278239,
},
["[DNT] Random Arcane Charge"] = {
1278072,
},
["Fenditura di Faglia Instabile"] = {
1278074,
},
["Serpenti Ammorbati"] = {
1278078,
},
["[DNT] Adjustment"] = {
1278081,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_Zandalari_Mask_01.M2"] = {
1278082,
},
["[dnt] 12.0 Z4 - Local 14 - Q10 - Necklace in hand (DAS)"] = {
1278087,
},
["[DNT] Restrain Ultradon"] = {
1278089,
},
["Metodo di Viaggio Abbondante di Dundun"] = {
1278093,
1278094,
1278095,
1278096,
1278097,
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
["Sonno ad Area (PROVA)"] = {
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
["Caduta Impetuosa"] = {
1278147,
},
["Fauce del Vuoto Caotica"] = {
1278151,
1278152,
},
["Abbinamento Carte"] = {
1278155,
},
["Guida di Lindormi"] = {
1278156,
1284818,
},
["Lance d'Ombra"] = {
1278157,
1278160,
1278161,
},
["Esposizione Linee di Faglia"] = {
1278211,
},
["Siphoning Visual"] = {
1278212,
},
["Progetti degli Studenti"] = {
1278216,
},
["[SOLE] Riproduzione Filmato"] = {
1278217,
},
["Fungomania"] = {
1278218,
},
["Sopravvissuti della Guardia dell'Ombra"] = {
1278219,
},
["Lancio Merende Spettrali"] = {
1278220,
},
["Cosmetic Healing Touch (Caster)"] = {
1278222,
},
["Cosmetic Healing Touch (Target)"] = {
1278224,
},
["Raccolta Sentiero Lungo di Ciottoli di Granito"] = {
1278237,
},
["Raccolta Sentiero di Ciottoli di Granito"] = {
1278238,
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
["Transito Singolare"] = {
1278244,
},
["[DNT] Credit: Three Jump"] = {
1278255,
},
["[dnt] 12.0 Z4 - Local 01 - Q04 - Player pings eggs on contact (DAS)"] = {
1278259,
},
["Accessori Rituali"] = {
1278260,
},
["[DNT] Fire Clean Ping"] = {
1278261,
},
["Explode TEST (Hufton)"] = {
1278262,
},
["[DNT] Oil Burn"] = {
1278266,
},
["Attivazione/Disattivazione Posizione Raggio Alto"] = {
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
["Salva Nullificatrice"] = {
1278278,
1278279,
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
["Raccolta Trofeo del Dominio sulla Marcia su Quel'Danas Lucente"] = {
1278755,
},
["Raccolta Trofeo del Dominio sulla Frattura del Sogno Lucente"] = {
1278756,
},
["Raccolta Trofeo del Dominio sul Pinnacolo del Vuoto Lucente"] = {
1278757,
},
["(DNT) Post Arcantina TLS Event"] = {
1278760,
},
["[DNT]Affix Cast"] = {
1278763,
1284788,
},
["Cuspide Scarlatta di Benthar"] = {
1278764,
1278765,
1287462,
1287463,
},
["[DNT] Skip Midnight Intro - Flag Campaign"] = {
1278767,
},
["Doni Malevoli"] = {
1278772,
1291098,
},
["Pericoli Periferici"] = {
1278774,
},
["Campane d'Allarme Magiche"] = {
1278775,
1291112,
},
["Tesori delle Profondità"] = {
1278776,
1279964,
},
["[dnt] 12.0 Z4 - Local 05 - Q03 - Boss Cave (DAS)"] = {
1278778,
},
["[DNT] Skip Midnight Intro - Teleport"] = {
1278779,
},
["Manifestazioni"] = {
1278786,
1291110,
},
["Resilienza Naturale"] = {
1278789,
1278800,
},
["[DNT] Door VFX, Z1 Unique"] = {
1278791,
},
["Amichevole"] = {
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
["Set: Paramenti del Sommozzatore"] = {
1278883,
},
["Set: Divisa Abbondante"] = {
1278884,
},
["[DNT] Chloe Test"] = {
1278885,
},
["Guida del Sogno"] = {
1278886,
1278914,
1292031,
},
["[PH] Hara'ti Set - Yellow"] = {
1278887,
},
["[PH] Hara'ti Set - Blue"] = {
1278888,
},
["[DNT] Chloe Test 2"] = {
1278889,
},
["Condotto d'Energia: Esplosione"] = {
1278890,
},
["Ostentazione di Lunargenta Abbondante"] = {
1278895,
},
["Banchetto Fiorente Abbondante"] = {
1278909,
},
["Teletrasporto Cosmetico Fuori dai Confini"] = {
1278911,
},
["Attivazione Fuori dai Confini"] = {
1278912,
},
["Assortimento dei Quel'dorei Abbondante"] = {
1278915,
},
["[DNT] Skip Eversong Intro - Flag Campaign"] = {
1278916,
},
["Celebrazione di Harandar Abbondante"] = {
1278929,
},
["Aspetto da Personaggio"] = {
1278961,
},
["[DNT] Reuse"] = {
1278962,
},
["Veicolo con Aspetto da Personaggio"] = {
1278966,
},
["Strillo Tremolante"] = {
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
["Impostazione Bersaglio Proxy"] = {
1278993,
1297518,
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
["Veggenza della Faglia"] = {
1279026,
},
["[DNT] Housing - Treasure Spawned - Alliance"] = {
1279027,
},
["[DNT] Housing - Treasure Spawned - Horde"] = {
1279048,
},
["Barile Energizzato"] = {
1279049,
},
["[DNT] Cancel Treasure Aura - Horde"] = {
1279060,
},
["Schegge di Dundun!"] = {
1279071,
},
["Stendardo dello Sciame Famelico"] = {
1279076,
},
["[DNT] Force Resurrection"] = {
1279077,
},
["[DNT] Attack Ethereal"] = {
1279101,
1279105,
},
["Evocazione: Ulan"] = {
1279107,
1280056,
1280072,
1280094,
1289574,
},
["Attivazione Tunnel"] = {
1279108,
},
["Null Zone Ramp - Sound Only"] = {
1279111,
},
["12.1 Delves - Fungarians03 - V04 - Intro NPC: Interact Spell"] = {
1279112,
},
["[DNT] Hookshot Landing"] = {
1279113,
},
["Salto di Ulan"] = {
1279114,
},
["[DNT] Altar Empowered"] = {
1279115,
1279116,
1279117,
1279119,
},
["Agonia Purificata"] = {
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
["Banchetto di Faglia"] = {
1279121,
},
["[DNT] Convert Accolade Fragments to Field Accolades"] = {
1279122,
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
["Oscurità Asfissiante"] = {
1279127,
1279130,
1279131,
1279133,
1279136,
1279137,
1279138,
},
["Copricapo dell'Erbalista Thalassiano"] = {
1279128,
},
["Fili del Sarto Thalassiano"] = {
1279129,
},
["Channel: Confused Sleep (With Aggro Change) - Breath"] = {
1279139,
},
["Maschera Compagna"] = {
1279144,
},
["Start Event + Cast Summon [DNT]"] = {
1279160,
},
["[DNT] Cancel Treasure Aura - Alliance"] = {
1279182,
},
["Carapace di Arenaria"] = {
1279185,
1279224,
1280163,
},
["Sadismo Delizioso"] = {
1279189,
1279208,
1279211,
1279216,
},
["Convo if Condition Met [DNT]"] = {
1279192,
},
["[DNT] Hookshot Landing Knockback and Parachute"] = {
1279199,
},
["Attivatore Area Rampa"] = {
1279201,
},
["[DNT] Force Abandon Breadcrumb"] = {
1279210,
},
["[DNT] Hookshot"] = {
1279217,
},
["[DNT] 1. Maintain Skiff Summon"] = {
1279220,
1290761,
},
["[DNT] 2. Skiff Summon"] = {
1279222,
1290762,
},
["Rilascio Cadavere"] = {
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
["Sfruttamento del Cosmo"] = {
1279247,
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
["Raccolta Stufa Elfica Adornata"] = {
1279319,
},
["Seguito dalla Malvagità"] = {
1279344,
},
["[DNT] Arcane Dome - Miniboss"] = {
1279349,
},
["Incubo Invocato"] = {
1279350,
},
["Sito Rituale"] = {
1279351,
},
["Sentinella Forgiata nella Pietra"] = {
1279352,
},
["Tentacoli Esasperanti"] = {
1279353,
},
["Vuoto Frantumante"] = {
1279354,
1279437,
},
["Vincolo Tossico"] = {
1279357,
1279991,
1286190,
1309344,
1318180,
1318181,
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
["Aura Generica"] = {
1279370,
},
["[DNT] Dead Add Visual Area Trigger"] = {
1279372,
1279373,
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
["12.1 Delves - Fungarians03 - V04 - Intro NPC: Spawn Spell"] = {
1279381,
},
["[DNT] Voidling Progress"] = {
1279385,
},
["Raccolta Lanterna con Luce di Candela di Ferro"] = {
1279396,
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
["Presenza Maledetta"] = {
1279409,
1282280,
1303790,
},
["Temporizzatore della Rabbia"] = {
1279411,
},
["[DNT]Start"] = {
1279415,
1279416,
},
["[DNT] FlyChannelCastOmni"] = {
1279421,
},
["Trasporto Farmacon Fungino"] = {
1279438,
},
["[DNT] Voidling Shader"] = {
1279439,
},
["Cosmetic - TRIBUTE - Jeff Liu - Jheff's Fel Soul Shards [DNT]"] = {
1279442,
},
["Farmacon Fungino"] = {
1279443,
},
["Tecnica Segreta Migliorata"] = {
1279444,
},
["[DNT] Teleport Conditional"] = {
1279445,
},
["[DNT] Landlord Shield Attach"] = {
1279457,
},
["Dinamismo dei Lanciascura"] = {
1279458,
},
["Iride dell'Oblio"] = {
1279463,
1280914,
1282016,
1282017,
1286407,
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
["Metodi di Niskara"] = {
1279510,
},
["Scheggiastelle"] = {
1279512,
1279581,
1281466,
1281473,
1282441,
1285510,
},
["[DNT] Flag Level Up Campaign"] = {
1279520,
1279948,
},
["Contratto Visivo"] = {
1279521,
},
["Post Arator"] = {
1279525,
},
["[DNT] Arcane Dome - Summoned Collision"] = {
1279583,
},
["8438"] = {
1279585,
},
["Biforcazione"] = {
1279590,
1279592,
1279624,
},
["[DNT] Arcane Dome - Miniboss - Summoned Collision"] = {
1279595,
},
["Runa dei Globi Toccati dal Vuoto"] = {
1279596,
1286690,
1286716,
1286721,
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
["Runa dell'Autoguarigione"] = {
1279603,
1287908,
},
["Runa del Guscio Corrotto dal Vuoto"] = {
1279604,
1287955,
},
["Runa dei Riflessi da Lince"] = {
1279605,
1287978,
},
["Runa della Potenza Critica"] = {
1279609,
1287772,
},
["Runa della Celerità Bruciante"] = {
1279610,
1287774,
},
["Runa della Scaltrezza Magistrale"] = {
1279612,
1287771,
},
["Runa del Guerriero Versatile"] = {
1279613,
1287770,
},
["Runa del Sovraccarico"] = {
1279614,
},
["Runa dell'Energia Residua"] = {
1279615,
},
["Runa degli Echi"] = {
1279616,
1289063,
1303048,
1303071,
},
["[DNT] Bounds"] = {
1279617,
},
["[DNT] Toss Battery - Impact Step Credit Check"] = {
1279618,
},
["Qualcosa da Dire"] = {
1279619,
},
["Cosmetic - Arcane Teleport In"] = {
1279621,
1295591,
},
["Riflesso Sanguinario"] = {
1279633,
1279656,
},
["Jin'dan Dice"] = {
1279658,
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
["Lanciere dell'Ombra"] = {
1279668,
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
["Trasporto Manacella Sovraccarica"] = {
1279687,
1279689,
1282371,
1283545,
},
["Idratato"] = {
1279691,
1280337,
},
["Generazione Portale"] = {
1279693,
},
["Portale: Terre Infette Occidentali"] = {
1279696,
},
["[DNT] Skip Midnight Intro - Flag Campaign - No Teleport"] = {
1279707,
},
["Morbo della Camera"] = {
1279708,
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
["Bersaglio delle Torrette della Tempesta del Vuoto"] = {
1279714,
1279716,
},
["Grof su Zul'jan"] = {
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
["Tokka sui Dispersi"] = {
1279759,
},
["[DNT] Grant Kill Credit To Self - Good Neighbor [1] NO WORLD TEXT"] = {
1279762,
},
["Maledizione della Zanna"] = {
1279766,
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
["[DNT] 12.0 Prey First Four Hunts Bonus Anguish"] = {
1279779,
},
["Maintain Aura: Farstrider Scout [DNT]"] = {
1279780,
},
["Messaggio Urgente dell'Esploratrice dei Lungopasso"] = {
1279788,
},
["Cosmetic - TRIBUTE - Jeff Liu - Fel Channel [DNT]"] = {
1279794,
},
["Paracadute con Arpione"] = {
1279801,
},
["Canalizzazione: Strangolamento"] = {
1279803,
},
["Necro Explosion - Destroyed [DNT]"] = {
1279804,
},
["Orweyna's Beam [DNT]"] = {
1279806,
},
["Liadrin's Beam [DNT]"] = {
1279807,
},
["KC: Scroll Collected (DNT)"] = {
1279808,
},
["Rocce in Caduta"] = {
1279809,
},
["Mara'kor Dice"] = {
1279814,
},
["Collect [DNT] [AUTOGEN] 12AL_ArmyofLight_Defense_Spear01.m2"] = {
1279815,
},
["Collect [DNT] [AUTOGEN] 12PH_Leg_6HU_Barracks_WoodBenchSmall.M2"] = {
1279816,
},
["[DNT]Player Check"] = {
1279817,
},
["[DNT]Player Check Ping"] = {
1279818,
},
["Aura Blocco Annullamento"] = {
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
["Tamburo"] = {
1279933,
},
["Ispirazione Ancestrale"] = {
1279935,
},
["Portale: Slancio dei Lanciascura"] = {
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
["Recupero Focalizzatori della Linea di Faglia da Attivare"] = {
1279951,
},
["Estrazione Gommosa"] = {
1279953,
1287683,
},
["[DNT] Create Cure"] = {
1279962,
},
["[DNT] Z4 Scouting Map Breadcrumb Complete"] = {
1279963,
},
["Intruglio Disintossicante"] = {
1279975,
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
["Colla della Chiave dello Scrigno"] = {
1280020,
},
["Player Checker [DNT]"] = {
1280025,
1280026,
},
["Guscio Cosmico"] = {
1280035,
},
["[DNT] Venom  Creation - Fire"] = {
1280037,
},
["Espulsione Emorragica"] = {
1280039,
1298582,
},
["Tradimento Mentore"] = {
1280042,
},
["Fessura Caotica"] = {
1280051,
1280054,
1280055,
1280224,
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
["Missili Divini"] = {
1280062,
},
["Slanciatore dei Lanciascura"] = {
1280078,
1280079,
},
["Carica Magnostatica"] = {
1280095,
},
["12.1 Delves - DevouringHost01 - V04 - Impenetrable Poison: Spawn Spell"] = {
1280097,
},
["Doni"] = {
1280098,
},
["Incoraggiamento Truppe"] = {
1280103,
},
["Frammento Gigantesco"] = {
1280106,
1280107,
1280113,
1280119,
1280125,
},
["[DNT] Fixate on Pit"] = {
1280108,
1280111,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - Stat - Stuns - Your Personal"] = {
1280110,
},
["Solo la Testa"] = {
1280114,
},
["[DNT] Talking Head: Scenario C2 S3"] = {
1280123,
},
["Scia dell'Arcobaleno"] = {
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
["Famiglio della Fiamma di Ofi"] = {
1280143,
},
["Evocazione: Famiglio della Fiamma di Ofi"] = {
1280144,
},
["Hover Bob [DNT]"] = {
1280145,
},
["[DNT] Magnostatic Charge Increase (vehicle target - 10  stacks)"] = {
1280148,
},
["Cura dello Sciamano Amani"] = {
1280151,
},
["[DNT] Magnostatic Charge Increase (vehicle target - 20  stacks)"] = {
1280152,
},
["Estrazione Gommosa (Versione Maschera)"] = {
1280153,
},
["Segnale della Maschera di Ofi"] = {
1280154,
},
["Ofi Mask Goes HAM [DNT]"] = {
1280156,
},
["[DNT] Cancel SAW In Progress Aura"] = {
1280157,
},
["Schiacciamento Caustico"] = {
1280161,
1280534,
},
["12.0.5 Prop Hunt - Reward Chest - Base"] = {
1280164,
},
["Lauto Presagio"] = {
1280165,
},
["Pergamena dei Troll della Capriola Arcobaleno"] = {
1280169,
},
["Capriola Arcobaleno"] = {
1280170,
},
["12.1 Delves - All - Ula'tek Poison Pool: Spawn Spell, Large"] = {
1280171,
},
["Pozza di Veleno di Ula'tek"] = {
1280182,
},
["Scarica Maligna"] = {
1280189,
1280199,
1286872,
},
["Prendila..."] = {
1280190,
},
["Zul'jan - Dopo il Filmato"] = {
1280200,
},
["[Test ] Death Visual"] = {
1280204,
},
["Grazia Acrobatica"] = {
1280206,
1280207,
1280208,
1280209,
1280210,
1284987,
1284989,
},
["Raccolta Specchio Elfico Purificato"] = {
1280260,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Bed_Small01.M2"] = {
1280261,
},
["[DNT] Have Bees"] = {
1280272,
},
["Scintille Floreali"] = {
1280273,
},
["[DNT] Need Bees"] = {
1280277,
},
["[DNT] Bee Hint"] = {
1280279,
},
["Inizio Trasporto"] = {
1280280,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman A: Periodic > Missile > Summon"] = {
1280283,
},
["[DNT] Magnostatic Charge Share (current target - 5 stacks)"] = {
1280284,
},
["Linea Mistica"] = {
1280297,
},
["[DNT] Build Hex Brazier"] = {
1280303,
},
["Sferzata Tetra"] = {
1280304,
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
["[DNT] Murloc Wave Mythic"] = {
1280321,
},
["[DNT]Summon 5 Mythic"] = {
1280323,
},
["[DNT]Summon mythic fish"] = {
1280324,
},
["Fama con la Tribù Amani"] = {
1280327,
},
["Fama con gli Hara'ti"] = {
1280328,
},
["Fama con la Singolarità"] = {
1280329,
},
["[DNT] Take Incense"] = {
1280334,
},
["Portale: Grande Gara di Gnomeregan"] = {
1280335,
},
["Test Item [DNT] - Apply Poison - DISPEL TYPE"] = {
1280385,
},
["[DNT] Bloodied Corpse"] = {
1280391,
},
["Test Item [DNT] - If X is poisoned"] = {
1280395,
},
["Spell Visual"] = {
1280396,
},
["Test Item [DNT] - While X is poisoned - Buff"] = {
1280397,
},
["Test Item [DNT] - While X is poisoned"] = {
1280398,
},
["Frantumazione dell'Alba"] = {
1280401,
},
["Test Item [DNT] - When X is poisoned - DISPEL TYPE and Label Script"] = {
1280402,
},
["Test Item [DNT] - Apply Poison - Label"] = {
1280403,
},
["Test Item [DNT] - When X is poisoned - Label"] = {
1280404,
},
["Test Item [DNT] - Dispelling a poison from X - DISPEL TYPE"] = {
1280416,
},
["Test Item [DNT] - Dispelling a poison from X - Label"] = {
1280417,
},
["Test Item [DNT] - When X has poison dispelled - Dummy Tracker"] = {
1280420,
},
["Test Item [DNT] - When X has poison dispelled"] = {
1280421,
},
["[DNT] Construction Placement Visual State with Requirement Calls"] = {
1280426,
},
["Silenziamento Neurale"] = {
1280436,
},
["Avviso Boss - Critico"] = {
1280439,
},
["Avviso Boss - Medio"] = {
1280440,
},
["Avviso Boss - Minore"] = {
1280441,
},
["[DNT] Charter Complete"] = {
1280446,
},
["Proiettore Gnomesco"] = {
1280448,
1280615,
},
["[DNT] Grant Kill Credit To Self - Turn in Hen"] = {
1280450,
},
["jktest1a"] = {
1280454,
},
["Apprendi Ritrovamento Legname"] = {
1280456,
},
["Fauce Artigliante"] = {
1280458,
1280459,
1280463,
1280464,
1283925,
1283971,
},
["Pronto a Rotolare"] = {
1280462,
},
["Capriola da Troll"] = {
1280465,
},
["[DNT] slip ping - current target"] = {
1280466,
},
["Mood - Inky Blackness [DNT]"] = {
1280480,
},
["Condotto di Xoroth"] = {
1280482,
},
["[DNT] Construction Area Trigger [Special Action Button]"] = {
1280489,
},
["Costruzione!"] = {
1280491,
1280869,
1280884,
},
["[DNT] Construction Special Action Aura"] = {
1280492,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_7NB_Nightborn_Fountain02.M2"] = {
1280493,
},
["Raccolta Candela dei Kaldorei Purificata"] = {
1280494,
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
["Mantello dei Contrabbandieri"] = {
1280541,
},
["Drappo dell'Agente di Lunargenta"] = {
1280542,
},
["Cappa dell'Esploratore"] = {
1280543,
},
["Copertura Ricamata dei Lungopasso"] = {
1280544,
},
["Cappa Temprata nel Sangue"] = {
1280545,
},
["Manto dello Spezzamagie"] = {
1280546,
},
["Lucidatura Arma"] = {
1280547,
},
["Avanguardia della Luce"] = {
1280554,
},
["Baule di Rifornimenti"] = {
1280556,
},
["Putristelo Deplorevole"] = {
1280560,
},
["Costruzione Improvvisata"] = {
1280562,
},
["Possesso Scoots"] = {
1280563,
},
["[DNT] BCT Lines"] = {
1280567,
},
["Prova Rimozione Guscio Cosmico"] = {
1280588,
},
["[DNT] Cosmetic - Anim Kit"] = {
1280589,
},
["Area Trigger + Spell Visual"] = {
1280593,
},
["Tazza della Locanda"] = {
1280595,
},
["[DNT] Endeavor Available - Alliance"] = {
1280596,
},
["[DNT] Endeavor Available - Horde"] = {
1280597,
},
["Salute Ridotta"] = {
1280600,
},
["Proiezione Gnomesca"] = {
1280607,
},
["[DNT] 12.0 - Housing - Endeavors - Available - Steward FX (RPS)"] = {
1280608,
},
["Vessillo del Patto dei Solargenteo"] = {
1280609,
},
["Teletrasporto del Mojo"] = {
1280612,
},
["[DNT] Gnome More Please"] = {
1280620,
},
["Alex Test Aura [DNT]"] = {
1280621,
},
["Boccale Semplice"] = {
1280627,
},
["[DNT] Fall"] = {
1280628,
},
["Sommozzatore - ANNULLA/RIPRISTINA Punti"] = {
1280630,
},
["Pronto a Esplodere!"] = {
1280640,
},
["Potenza Gnomesca!"] = {
1280642,
1283443,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_7SR_SteppingStone_B01.M2 - duplicate do not use"] = {
1280650,
},
["Inevitabile"] = {
1280658,
},
["Raffica Snervante"] = {
1280659,
},
["Presenza del Lumenero"] = {
1280663,
},
["Bloccato!"] = {
1280668,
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
["Rivestimento Fatuo"] = {
1280733,
1280940,
},
["Lacca Galattica del Conquistatore"] = {
1280759,
},
["Smalto Galattico del Conquistatore"] = {
1280764,
},
["Calma Glaciale"] = {
1280779,
},
["Frantumazione Glaciale"] = {
1280780,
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
["Furia della Madre dei Serpenti"] = {
1280852,
1282454,
},
["Formaggio Decorativo"] = {
1280855,
},
["Cadavere Infettato da Spore"] = {
1280864,
1280883,
},
["Tomo dello Storico"] = {
1280865,
},
["[DNT] Drowned"] = {
1280867,
},
["Rapimento Incantatore"] = {
1280870,
},
["Dilagazione Tossica"] = {
1280871,
1280881,
1286982,
1286984,
1289523,
1289543,
1289553,
1291497,
},
["Rigenerazione del Vuoto"] = {
1280880,
},
["Apparizione Fumo (Druido)"] = {
1280888,
},
["[DNT] Boss Defeated"] = {
1280890,
},
["[DNT]Remove trigger"] = {
1280894,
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
["[DNT] Vines"] = {
1280902,
1280903,
1280933,
1280944,
1280945,
},
["Azzardo del Predatore"] = {
1280905,
},
["Schiuma Salina Soffocante"] = {
1280907,
1281536,
1281537,
1281540,
1281542,
1281544,
1281663,
1293473,
},
["[DNT]Despicable Putristalk"] = {
1280909,
},
["Raccolta Trofeo del Dominio sulla Frattura del Sogno Argenteo"] = {
1280916,
},
["Raccolta Trofeo del Dominio sulla Marcia su Quel'Danas Argenteo"] = {
1280917,
},
["Ferita della Lama dell'Ombra"] = {
1280919,
},
["[DNT] On Complete"] = {
1280920,
},
["Update Zone Aura [DNT]"] = {
1280921,
},
["Dono del Vigore"] = {
1280923,
1280924,
1280925,
},
["[DNT] Build! Special Action Highlight"] = {
1280927,
},
["Manuale d'Addestramento dei Cavalieri del Sangue"] = {
1280929,
},
["Libram dello Scudiero della Mano d'Argento"] = {
1280930,
},
["Passo in Scivolata"] = {
1280936,
},
["[DNT] Construction Area Trigger [Empty]"] = {
1280937,
},
["[DNT] Bound"] = {
1280941,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12BE_BloodElf_Navigation_SecretDoor03.M2"] = {
1280942,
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
["Tazza Imperiale"] = {
1280950,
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
["[DNT] Vine Strangle"] = {
1280957,
},
["[DNT] Kill Self"] = {
1280959,
},
["Maestria nella Postura"] = {
1280961,
},
["Raccolta Guglia Robusta"] = {
1280962,
},
["Raccolta Guglia Elegante"] = {
1280964,
},
["Raccolta Comignolo Stravagante"] = {
1280965,
},
["Raccolta Comignolo con Campana"] = {
1280966,
},
["Raccolta Comignolo Robusto Alato"] = {
1280967,
},
["Raccolta Comignolo Regale"] = {
1280968,
},
["Raccolta Comignolo Alato"] = {
1280969,
},
["Raccolta Abbaino Bombato"] = {
1280970,
},
["Raccogli Abbaino Regale"] = {
1280971,
},
["Raccolta Finestra a Fenice Regale"] = {
1280972,
},
["Raccolta Finestra a Fenice Bombata"] = {
1280973,
},
["Raccolta Ingresso Sottile"] = {
1280974,
},
["Raccolta Ingresso Maestoso"] = {
1280975,
},
["Raccolta Ingresso Elegante"] = {
1280976,
},
["Raccolta Tetto Bombato"] = {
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
["Raccolta Intarsio"] = {
1280978,
1280989,
1280990,
},
["Raccolta Tetto Sfaccettato"] = {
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
["Raccolta Artigiano"] = {
1280980,
1280986,
1280995,
},
["Raccolta Archi"] = {
1280981,
1280987,
1280993,
},
["Raccolta Tetto a Strati"] = {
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
["Raccolta Finestra in Filigrana"] = {
1280996,
},
["Raccolta Finestra con Vaso di Fiori"] = {
1280997,
},
["Raccolta Finestra Alata"] = {
1280998,
},
["Raccolta Abbaino Elegante"] = {
1280999,
},
["Raccolta Guglia Semplice"] = {
1281000,
},
["Raccolta Guglia Sfaccettata"] = {
1281001,
},
["Raccolta Guglia ad Arco"] = {
1281002,
},
["Raccolta Finestra a Fenice Bombata - Prugna"] = {
1281004,
},
["Raccolta Finestra a Fenice Regale - Prugna"] = {
1281005,
},
["Raccolta Finestra a Fenice Bombata - Carbone"] = {
1281006,
},
["Raccolta Finestra a Fenice Regale - Carbone"] = {
1281007,
},
["Raccolta Finestra a Fenice Bombata - Smeraldo"] = {
1281008,
},
["Raccolta Finestra a Fenice Regale - Smeraldo"] = {
1281009,
},
["Raccolta Finestra a Fenice Bombata - Oceano"] = {
1281011,
},
["Raccolta Finestra a Fenice Regale - Oceano"] = {
1281012,
},
["Boccale Resistente"] = {
1281013,
},
["Raccolta Finestra a Fenice Bombata - Zaffiro"] = {
1281014,
},
["Raccolta Finestra a Fenice Regale - Zaffiro"] = {
1281015,
},
["Raccogli Abbaino Regale - Prugna"] = {
1281016,
},
["Raccolta Abbaino Regale - Carbone"] = {
1281017,
},
["Raccolta Abbaino Regale - Smeraldo"] = {
1281018,
},
["Raccolta Abbaino Regale - Oceano"] = {
1281019,
},
["Raccolta Abbaino Regale - Zaffiro"] = {
1281020,
},
["Raccolta Guglia ad Arco - Prugna"] = {
1281021,
},
["Raccolta Guglia ad Arco - Carbone"] = {
1281022,
},
["Raccolta Guglia ad Arco - Smeraldo"] = {
1281023,
},
["Raccolta Guglia ad Arco - Oceano"] = {
1281024,
},
["Raccolta Guglia ad Arco - Zaffiro"] = {
1281025,
},
["Raccolta Abbaino Elegante - Prugna"] = {
1281027,
},
["Raccolta Abbaino Bombato - Prugna"] = {
1281028,
},
["Raccolta Abbaino Elegante - Carbone"] = {
1281029,
},
["Raccolta Abbaino Bombato - Carbone"] = {
1281030,
},
["Raccolta Abbaino Elegante - Smeraldo"] = {
1281031,
},
["Raccolta Abbaino Bombato - Smeraldo"] = {
1281032,
},
["Raccolta Abbaino Elegante - Oceano"] = {
1281033,
},
["Raccolta Abbaino Bombato - Oceano"] = {
1281034,
},
["Raccolta Abbaino Elegante - Zaffiro"] = {
1281035,
},
["Raccolta Abbaino Bombato - Zaffiro"] = {
1281036,
},
["Raccolta Guglia Semplice - Prugna"] = {
1281038,
},
["Raccolta Guglia Sfaccettata - Prugna"] = {
1281039,
},
["Raccolta Guglia Robusta - Prugna"] = {
1281040,
},
["Raccolta Guglia Elegante - Prugna"] = {
1281041,
},
["Raccolta Guglia Semplice - Carbone"] = {
1281042,
},
["Raccolta Guglia Sfaccettata - Carbone"] = {
1281043,
},
["Raccolta Guglia Robusta - Carbone"] = {
1281044,
},
["Raccolta Guglia Elegante - Carbone"] = {
1281045,
},
["Raccolta Guglia Semplice - Smeraldo"] = {
1281046,
},
["Raccolta Guglia Sfaccettata - Smeraldo"] = {
1281047,
},
["Cucciolo di Alasole"] = {
1281048,
},
["Raccolta Guglia Robusta - Smeraldo"] = {
1281049,
},
["Raccolta Guglia Elegante - Smeraldo"] = {
1281050,
},
["Raccolta Guglia Semplice - Oceano"] = {
1281051,
},
["Raccolta Guglia Sfaccettata - Oceano"] = {
1281052,
},
["Raccolta Guglia Robusta - Oceano"] = {
1281053,
},
["Raccolta Guglia Elegante - Oceano"] = {
1281054,
},
["Raccolta Guglia Semplice - Zaffiro"] = {
1281056,
},
["Raccolta Guglia Sfaccettata - Zaffiro"] = {
1281057,
},
["Raccolta Guglia Robusta - Zaffiro"] = {
1281058,
},
["Raccolta Guglia Elegante - Zaffiro"] = {
1281060,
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
["Raccolta Ingresso Elegante - Prugna"] = {
1281112,
},
["Raccolta Ingresso Elegante - Carbone"] = {
1281113,
},
["Raccolta Ingresso Elegante - Smeraldo"] = {
1281114,
},
["Raccolta Ingresso Elegante - Oceano"] = {
1281115,
},
["Raccolta Ingresso Elegante - Zaffiro"] = {
1281116,
},
["Raccolta Ingresso Maestoso - Prugna"] = {
1281117,
},
["Raccolta Ingresso Maestoso - Carbone"] = {
1281118,
},
["Raccolta Ingresso Maestoso - Smeraldo"] = {
1281119,
},
["Raccolta Ingresso Maestoso - Oceano"] = {
1281120,
},
["Raccolta Ingresso Maestoso - Zaffiro"] = {
1281121,
},
["[DNT] Ping Ambush"] = {
1281122,
},
["Raccolta Comignolo in Pietra - Noce Moscata"] = {
1281125,
},
["Raccolta Comignolo in Pietra - Ruggine"] = {
1281126,
},
["Raccolta Comignolo in Pietra - Oceano"] = {
1281127,
},
["Raccolta Comignolo in Pietra - Senape"] = {
1281128,
},
["Raccolta Comignolo in Pietra - Foresta"] = {
1281129,
},
["Raccolta Ingresso con Rottami - Noce Moscata"] = {
1281130,
},
["Raccolta Ingresso con Rottami - Ruggine"] = {
1281132,
},
["Raccolta Ingresso con Rottami - Oceano"] = {
1281133,
},
["Raccolta Ingresso con Rottami - Senape"] = {
1281134,
},
["Raccolta Ingresso con Rottami - Foresta"] = {
1281135,
},
["Raccolta Ingresso con Ponte Levatoio - Ruggine"] = {
1281136,
},
["Raccolta Ingresso con Ponte Levatoio - Noce Moscata"] = {
1281137,
},
["Raccolta Ingresso con Ponte Levatoio - Oceano"] = {
1281138,
},
["Raccolta Ingresso con Ponte Levatoio - Senape"] = {
1281139,
},
["Raccolta Ingresso con Ponte Levatoio - Foresta"] = {
1281140,
},
["Raccolta Ingresso Coperto - Noce Moscata"] = {
1281141,
},
["Raccolta Ingresso Coperto - Ruggine"] = {
1281142,
},
["Raccolta Ingresso Coperto - Oceano"] = {
1281143,
},
["Raccolta Ingresso Coperto - Senape"] = {
1281144,
},
["Raccolta Ingresso Coperto - Foresta"] = {
1281145,
},
["Raccolta Boschivo"] = {
1281146,
1281149,
1281152,
},
["Raccolta Abbellito"] = {
1281147,
1281150,
1281153,
},
["Raccolta Pietra"] = {
1281148,
1281151,
1281154,
},
["Raccolta Comignolo Boschivo - Viola"] = {
1281155,
},
["Raccolta Comignolo Boschivo - Noce Moscata"] = {
1281156,
},
["Raccolta Comignolo Boschivo - Foresta"] = {
1281157,
},
["Raccolta Comignolo Boschivo - Prugna"] = {
1281158,
},
["Raccolta Comignolo Boschivo - Oceano"] = {
1281159,
},
["Raccolta Comignolo Boschivo - Ocra"] = {
1281160,
},
["Raccolta Comignolo con Reliquia Alto - Viola"] = {
1281161,
},
["Raccolta Comignolo con Reliquia Alto - Noce Moscata"] = {
1281162,
},
["Raccolta Comignolo con Reliquia Alto - Foresta"] = {
1281163,
},
["Raccolta Comignolo con Reliquia Alto - Prugna"] = {
1281164,
},
["Raccolta Comignolo con Reliquia Alto - Oceano"] = {
1281165,
},
["Raccolta Comignolo con Reliquia Alto - Ocra"] = {
1281166,
},
["Raccolta Comignolo Rustico - Viola"] = {
1281167,
},
["Raccolta Comignolo Rustico - Noce Moscata"] = {
1281168,
},
["Raccolta Comignolo Rustico - Foresta"] = {
1281169,
},
["Raccolta Comignolo Rustico - Prugna"] = {
1281170,
},
["Raccolta Comignolo Rustico - Oceano"] = {
1281171,
},
["Raccolta Comignolo Rustico - Ocra"] = {
1281172,
},
["Raccolta Comignolo Abbellito - Viola"] = {
1281173,
},
["Raccolta Comignolo Abbellito - Noce Moscata"] = {
1281174,
},
["Raccolta Comignolo Abbellito - Foresta"] = {
1281175,
},
["Raccolta Comignolo Abbellito - Prugna"] = {
1281176,
},
["Raccolta Comignolo Abbellito - Oceano"] = {
1281177,
},
["Raccolta Comignolo Abbellito - Ocra"] = {
1281179,
},
["Raccolta Comignolo con Reliquia Basso - Viola"] = {
1281180,
},
["Raccolta Comignolo con Reliquia Basso - Noce Moscata"] = {
1281181,
},
["Raccolta Comignolo con Reliquia Basso - Foresta"] = {
1281182,
},
["Raccolta Comignolo con Reliquia Basso - Prugna"] = {
1281183,
},
["Raccolta Comignolo con Reliquia Basso - Oceano"] = {
1281185,
},
["Raccolta Comignolo con Reliquia Basso - Ocra"] = {
1281186,
},
["Raccolta Ingresso Boschivo - Viola"] = {
1281187,
},
["Raccolta Ingresso Boschivo - Noce Moscata"] = {
1281188,
},
["Raccolta Ingresso Boschivo - Foresta"] = {
1281189,
},
["Raccolta Ingresso Boschivo - Ocra"] = {
1281190,
},
["Raccolta Ingresso Boschivo - Prugna"] = {
1281191,
},
["Raccolta Ingresso Boschivo - Oceano"] = {
1281192,
},
["Raccolta Ingresso Abbellito - Viola"] = {
1281193,
},
["Raccolta Ingresso Abbellito - Noce Moscata"] = {
1281195,
},
["Raccolta Ingresso Abbellito - Foresta"] = {
1281196,
},
["Raccolta Ingresso Abbellito - Ocra"] = {
1281197,
},
["Raccolta Ingresso Abbellito - Prugna"] = {
1281198,
},
["Raccolta Ingresso Abbellito - Oceano"] = {
1281199,
},
["Raccolta Ingresso Rustico - Viola"] = {
1281200,
},
["Raccolta Ingresso Rustico - Noce Moscata"] = {
1281201,
},
["Raccolta Ingresso Rustico - Foresta"] = {
1281202,
},
["Raccolta Ingresso Rustico - Ocra"] = {
1281203,
},
["Raccolta Ingresso Rustico - Prugna"] = {
1281204,
},
["Raccolta Ingresso Rustico - Oceano"] = {
1281205,
},
["Raccolta Tetto Boschivo"] = {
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
["Raccolta Tetto Abbellito"] = {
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
["Raccolta Tetto Rustico"] = {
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
["Raccolta Abbaino Boschivo - Viola"] = {
1281261,
},
["Raccolta Abbaino Boschivo - Noce Moscata"] = {
1281262,
},
["Raccolta Abbaino Boschivo - Foresta"] = {
1281263,
},
["Raccolta Abbaino Boschivo - Ocra"] = {
1281264,
},
["Raccolta Abbaino Boschivo - Prugna"] = {
1281265,
},
["Raccolta Abbaino Boschivo - Oceano"] = {
1281266,
},
["Raccolta Abbaino con Reliquia"] = {
1281267,
},
["Raccolta Abbaino Abbellito - Viola"] = {
1281268,
},
["Raccolta Abbaino Abbellito - Noce Moscata"] = {
1281269,
},
["Raccolta Abbaino Abbellito - Foresta"] = {
1281270,
},
["Raccolta Abbaino Abbellito - Ocra"] = {
1281271,
},
["Raccolta Abbaino Abbellito - Prugna"] = {
1281272,
},
["Raccolta Abbaino Abbellito - Oceano"] = {
1281273,
},
["Raccolta Torre Boschiva - Viola"] = {
1281274,
},
["Raccolta Torre Boschiva - Noce Moscata"] = {
1281275,
},
["Raccolta Torre Boschiva - Foresta"] = {
1281276,
},
["Raccolta Torre Boschiva - Ocra"] = {
1281277,
},
["Raccolta Torre Boschiva - Prugna"] = {
1281278,
},
["Raccolta Torre Boschiva - Oceano"] = {
1281279,
},
["Raccolta Torre di Legno Abbellita - Viola"] = {
1281280,
},
["Raccolta Torre di Legno Abbellita - Noce Moscata"] = {
1281281,
},
["Raccolta Torre di Legno Abbellita - Foresta"] = {
1281282,
},
["Raccolta Torre di Legno Abbellita - Ocra"] = {
1281283,
},
["Raccolta Torre di Legno Abbellita - Prugna"] = {
1281284,
},
["Raccolta Torre di Legno Abbellita - Oceano"] = {
1281285,
},
["Raccolta Torre di Pietra Rustica - Viola"] = {
1281286,
},
["Raccolta Torre di Pietra Rustica - Noce Moscata"] = {
1281287,
},
["Raccolta Torre di Pietra Rustica - Foresta"] = {
1281288,
},
["Raccolta Torre di Pietra Rustica - Ocra"] = {
1281289,
},
["Raccolta Torre di Pietra Rustica - Prugna"] = {
1281290,
},
["Raccolta Torre di Pietra Rustica - Oceano"] = {
1281291,
},
["Raccolta Torre di Legno Rustica - Viola"] = {
1281292,
},
["Raccolta Torre di Legno Rustica - Noce Moscata"] = {
1281293,
},
["Raccolta Torre di Legno Rustica - Foresta"] = {
1281294,
},
["Raccolta Torre di Legno Rustica - Ocra"] = {
1281295,
},
["Raccolta Torre di Legno Rustica - Prugna"] = {
1281296,
},
["Raccolta Torre di Legno Rustica - Oceano"] = {
1281297,
},
["Raccolta Torre di Pietra Abbellita - Viola"] = {
1281298,
},
["Raccolta Torre di Pietra Abbellita - Noce Moscata"] = {
1281299,
},
["Ringhio di Nalorakk"] = {
1281300,
},
["Raccolta Torre di Pietra Abbellita - Foresta"] = {
1281301,
},
["Raccolta Torre di Pietra Abbellita - Ocra"] = {
1281302,
},
["Raccolta Torre di Pietra Abbellita - Prugna"] = {
1281303,
},
["Raccolta Torre di Pietra Abbellita - Oceano"] = {
1281304,
},
["Raccolta Finestra Boschiva"] = {
1281305,
},
["Raccolta Finestra con Reliquia"] = {
1281306,
},
["Raccolta Finestra ad Arco"] = {
1281307,
},
["Raccolta Finestra Reticolata"] = {
1281308,
},
["Raccolta Finestra Abbellita"] = {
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
["[DNT] After Teleport - Maintain Summon"] = {
1281327,
1281497,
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
["Evocazione: Vello"] = {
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
["Codice Infinito della Luce Fiorente"] = {
1281342,
},
["[DNT] Play Scene + Send Event"] = {
1281344,
},
["[DNT] Despawn Decimus Clone"] = {
1281345,
},
["Codice Infinito della Grazia della Natura"] = {
1281348,
},
["Codice Infinito del Toccato dal Vuoto"] = {
1281349,
},
["[DNT] Cancel Convos + Cancel Cutscene Aura"] = {
1281350,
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
["Wave Event Convo B [DNT]"] = {
1281362,
},
["[DNT] Jungle Spore"] = {
1281366,
},
["[DNT] Tree B - Present Marker"] = {
1281370,
},
["Sommerso nel Vuoto"] = {
1281371,
1281375,
1287837,
},
["Annegamento nel Vuoto"] = {
1281379,
},
["Wave Event Convo C [DNT]"] = {
1281384,
},
["Wave Event Convo F [DNT]"] = {
1281385,
},
["Evento GdR Uccisione Boss"] = {
1281387,
},
["Raccolta Trofeo del Dominio sul Pinnacolo del Vuoto Argenteo"] = {
1281392,
},
["[DNT] Blue Armor"] = {
1281395,
},
["Antica Reliquia"] = {
1281397,
1281398,
},
["TESTING VFX [DNT]"] = {
1281400,
},
["Scorribande della Prestagione di Midnight"] = {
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
["Lance del Vuoto"] = {
1281420,
1281423,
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
["Bicchiere da Degustazione"] = {
1281452,
},
["Perforazioni del Vuoto"] = {
1281453,
},
["Lama Ombrosa"] = {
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
["Pezzo Cosmetico"] = {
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
["Scudo d'Emergenza"] = {
1281506,
},
["Rabbia del Protettore"] = {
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
["Andata e Ritorno dall'Inferno"] = {
1281511,
},
["[DNT] Give Ability - Command Lynx - Aura"] = {
1281514,
},
["Comando della Lince"] = {
1281515,
},
["Lancio d'Alga"] = {
1281521,
},
["Velo di Cenere"] = {
1281528,
},
["Scatto dell'Oblio"] = {
1281532,
1281533,
1281534,
},
["Zampata Feroce"] = {
1281543,
},
["Necro Light Chest [DNT]"] = {
1281571,
},
["Guida del Raccolto"] = {
1281572,
1281573,
},
["Vincoli di Lucevuota"] = {
1281574,
1281580,
1281581,
},
["Spazzata Gravitazionale"] = {
1281582,
},
["Assassino di Serpenti"] = {
1281600,
},
["Picchiata Improvvisa"] = {
1281602,
1281605,
},
["[DNT]On Enter Combat Jump Charge"] = {
1281654,
},
["Colpo Rovente"] = {
1281657,
},
["Ce l'Avevo Quasi"] = {
1281658,
},
["Aiuto a Noot"] = {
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
["Tagliere di Formaggi"] = {
1281667,
},
["[DNT] Cancel Flamethrower"] = {
1281668,
},
["Segnalatore Acceso"] = {
1281673,
1281674,
},
["Cristallo di Lunargenta Incantato"] = {
1281676,
},
["Cassa di Rifornimenti di Lunargenta"] = {
1281677,
},
["Lanterna Thalassiana Incantata"] = {
1281678,
},
["Tomo Thalassiano Incantato"] = {
1281679,
},
["Kit Stazionario Incantato"] = {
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
["Arricchimento"] = {
1281690,
},
["Brace di Jan'alai"] = {
1281691,
1287065,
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
["Ciambella Bruciata"] = {
1281702,
},
["Portale: Silfide"] = {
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
["Raggio Gelido"] = {
1281724,
1292229,
1293929,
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
["Terreno d'Osservazione"] = {
1281747,
},
["12.1 Delves - TwilightsBlade02 - V04 - Snake: Feign Death"] = {
1281752,
},
["[DNT] Mass Flower Sparkles"] = {
1281768,
},
["Pacco di Rifornimenti del Discente Avido"] = {
1281792,
},
["Scudo Torrenziale"] = {
1281803,
},
["Teletrasporta al Trespolo dei Maestri."] = {
1281818,
1281819,
},
["Bersaglio Piccolo di Frenesia Frantumante"] = {
1281850,
},
["Costellarium"] = {
1281855,
},
["Sopraffatto dal Vuoto"] = {
1281875,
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
["Schiuma della Piaga"] = {
1281907,
1281908,
1281910,
1281913,
1281925,
1282078,
1295672,
},
["Cancellatore Mentale"] = {
1281909,
},
["Vento Tenace"] = {
1281919,
},
["Antidoto A di Ula'tek"] = {
1281936,
},
["Antidoto B di Ula'tek"] = {
1281938,
},
["Antidoto C di Ula'tek"] = {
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
["Ricordato"] = {
1281998,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Bench - Interact"] = {
1282002,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Bench - onSpawn"] = {
1282003,
},
["Pozza Abissale"] = {
1282004,
1282006,
1282008,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Bench - Exit"] = {
1282015,
},
["Panca Animata"] = {
1282018,
1282100,
},
["Evocazione: Add 06"] = {
1282025,
1282026,
},
["Collare di Lampeggino"] = {
1282029,
},
["[DNT] Mask VFX"] = {
1282030,
},
["Flag Tracker [DNT]"] = {
1282033,
},
["Nel Pozzo Tetro"] = {
1282034,
1282035,
1282036,
1282037,
1282039,
1282040,
1282043,
1282047,
1282048,
1282049,
1282052,
1284589,
1286406,
1292420,
},
["Vorasius"] = {
1282041,
},
["Re Caduto Salhadaar"] = {
1282042,
},
["Macchina d'Assedio"] = {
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
["Sguardo di Ula'tek"] = {
1282070,
1282080,
1282084,
1282087,
1308812,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Bench - NOT WALKING"] = {
1282079,
},
["12.1 Delves - Mixed01 - V04 - Ingredients: Large"] = {
1282081,
},
["Sguardo Bruciante di Ula'tek"] = {
1282086,
1308810,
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
["Sguardo Bruciante"] = {
1282105,
1308818,
},
["[DNT] Revert Objective Test"] = {
1282107,
},
["Nettare di Bocciolo Antico"] = {
1282111,
},
["Infezione Adattiva"] = {
1282114,
1282116,
1282117,
1282159,
1282184,
1298788,
},
["Fiamme di Atal'utek"] = {
1282118,
1308806,
},
["[dnt] Quest Item Usable"] = {
1282121,
},
["Balzo Disperato"] = {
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
["Scarica Fiorente"] = {
1282160,
1282161,
1282162,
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
["Apocalisse del Vuoto"] = {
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
["Forza nelle Ombre"] = {
1282201,
1294288,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Hourglass - Subtract Minute"] = {
1282205,
},
["Lingua: Hara'ni"] = {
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
["Trafitto!"] = {
1282228,
},
["[DNT]Light Source"] = {
1282230,
},
["Nuclei del Vuoto"] = {
1282246,
},
["Fissione Cosmica"] = {
1282249,
1282372,
1282390,
},
["Detonazione Astrale"] = {
1282251,
1282252,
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
["Impatto dell'Anima"] = {
1282263,
},
["Destriero Gilneano di Ferro"] = {
1282268,
},
["Nucleo Carico"] = {
1282269,
1282373,
1282375,
},
["Secondo Taglio"] = {
1282271,
1282417,
},
["12.1 Delves - Mixed01 - V04 - Envenomed Denizen: Turn Evil"] = {
1282273,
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
["[DNT] Backup Tomb Time"] = {
1282277,
},
["Preda Afferrata"] = {
1282285,
},
["Inondazione della Fioritura di Luce"] = {
1282296,
},
["[DNT] No Tokka"] = {
1282297,
},
["Famiglio del Fulmine di Ofi"] = {
1282299,
},
["Evocazione: Famiglio del Fulmine di Ofi"] = {
1282310,
},
["Elettrocuzione di Atal'utek"] = {
1282313,
1308975,
},
["[DNT] Cosmetic - Light Explosion Self"] = {
1282341,
},
["Cosmetic - TRIBUTE - Chris Burnett - Hold Magnifying Glass [DNT]"] = {
1282342,
},
["Assistenza della Sentinella"] = {
1282344,
},
["[DNT] Charter Quest Relaunch"] = {
1282349,
},
["Housing - Area Trigger Visuals - Medium Plot"] = {
1282351,
},
["Maelstrom Implacabile"] = {
1282364,
1282365,
1282368,
},
["Enc 0 Immune (DNT)"] = {
1282370,
},
["[DNT] Toss Honeycomb - Aura"] = {
1282376,
},
["[DNT] Toss Honeycomb - Impact Damage"] = {
1282378,
},
["Oggetto Cosmetico - Stato Alfa 15% con Furtività"] = {
1282379,
},
["Lancio Favo"] = {
1282388,
},
["Scenario Transition - Apply [DNT]"] = {
1282391,
},
["Scenario Transition - Cancel [DNT]"] = {
1282392,
},
["Veleno Condensato"] = {
1282403,
1282408,
1299781,
},
["Raccolta del Nucleo"] = {
1282412,
1282423,
1282425,
1282428,
1284580,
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
["Fuoriuscita di Sangue"] = {
1282427,
1282480,
1282484,
1282499,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Trellis02.M2"] = {
1282432,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Opulent_WallRack02.M2"] = {
1282433,
},
["Creazione Manacella Sovraccarica"] = {
1282438,
1283540,
1289848,
},
["Segnale Silvar"] = {
1282439,
},
["[DNT] Event Bonus - Random Event Triggered"] = {
1282443,
1282445,
1282446,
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
["Intontito dalla Luce"] = {
1282462,
},
["Ape Spezzatrice"] = {
1282471,
},
["AI Brains - Talk, Question, Yes, No [STANDING] - Pt 01 - Breakable [DNT]"] = {
1282472,
},
["[dnt] Idago Freed Sound"] = {
1282479,
},
["Zanne dell'Altare Serpeggiante"] = {
1282487,
1282500,
1282512,
1282526,
1283242,
1289895,
1306584,
1306586,
},
["Dono della Persistenza"] = {
1282488,
1282490,
},
["Dono dell'Alacrità"] = {
1282491,
1282492,
},
["Dono della Prosperità"] = {
1282493,
1282494,
1286184,
1286218,
},
["Dono della Gloria"] = {
1282496,
1282497,
},
["Dominio di Argus: Dama Sacrolash"] = {
1282501,
},
["Dominio di Argus: Gran Strega Alythess"] = {
1282502,
},
["[DND] Throne - Enter - Summon Clone"] = {
1282514,
},
["Tossina delle Zanne Gemelle"] = {
1282520,
1283345,
1283356,
1300322,
},
["[DNT] Restored Coffer Key"] = {
1282521,
1282530,
},
["Annullamento Invisibilità"] = {
1282524,
},
["Oggetto Cosmetico - Utilizzo Brugola Rompibile"] = {
1282575,
},
["Suicidio Fantasma"] = {
1282578,
},
["Pietra da Zavorra"] = {
1282581,
},
["Progettazione del Disintegratore Gelido"] = {
1282583,
},
["[DNT] Cosmetic - Holy Meditation"] = {
1282584,
},
["Rilascio Disintegratore"] = {
1282586,
},
["Fonti di Follia"] = {
1282589,
1282596,
1282599,
1282613,
1282667,
1282673,
},
["Evocazione: Borsa"] = {
1282592,
},
["Tocco dell'Apatia"] = {
1282593,
},
["[DNT] Loot Summon to Threat List"] = {
1282594,
},
["Bile Catalitica"] = {
1282601,
1282602,
1282616,
1282622,
1282874,
1282931,
1287540,
},
["Mana Disgregato"] = {
1282604,
1282605,
1282610,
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
["Corvi Lunari"] = {
1282647,
1282762,
1282764,
1283965,
1284448,
},
["[DNT] Cosmetic - Holyfire Hand"] = {
1282652,
1312031,
},
["A Bruciapelo"] = {
1282658,
},
["12.1 Delves - Mixed01 - V04 - Ingredients: Small"] = {
1282661,
},
["12.0.1_[TAZ] Play Bartender Cameo Timeline Scene (DNT)"] = {
1282669,
},
["A Tempo"] = {
1282696,
},
["Pattuglie"] = {
1282714,
1291109,
},
["Cadavere Contaminato"] = {
1282716,
1290671,
},
["Cadaveri Contaminati"] = {
1282739,
},
["[DNT] Sanctum's Decree"] = {
1282741,
},
["Ectoplasmico"] = {
1282743,
},
["Cuore del Branco"] = {
1282747,
},
["Disprezzo del Guardiano"] = {
1282750,
1282751,
},
["[DNT] Encounter - Despawn unit if no active encounter"] = {
1282772,
},
["Nucleo del Vuoto Ascendente"] = {
1282778,
},
["Forgiato dal Vuoto Ascendente"] = {
1282784,
1282787,
1282876,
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
["Stivaloni di Gral"] = {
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
["Velocità Distorcente"] = {
1282875,
},
["Scarica della Linea di Faglia"] = {
1282880,
},
["Situazioni della Prova dello Stile"] = {
1282881,
},
["Equipaggiamento Completo di Trasmogrificazione della Prova dello Stile"] = {
1282882,
},
["12.1 Delves - TwilightsBlade01 - V04 - Bottomless Pit: Spawn Spell"] = {
1282884,
},
["Comunione Felina"] = {
1282885,
},
["Protezione della Polvere di Aln Sfuggente"] = {
1282888,
},
["Morso Nauseabondo"] = {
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
["Pesca da Seduti"] = {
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
["Indicatore Cancello"] = {
1282928,
1291124,
1291125,
1291126,
},
["Fontanima Tempestoso"] = {
1282932,
1282934,
1282942,
1282954,
1282955,
1282963,
1282965,
},
["[DNT] Ambush Alert"] = {
1282933,
},
["Zampalesta Corrotto dal Vuoto"] = {
1282936,
},
["Vortice di Lame Gelide"] = {
1282937,
1282945,
1282947,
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
["Debolezza Collettiva"] = {
1282944,
},
["Tesoro dell'Eroe"] = {
1282946,
},
["Apertura del Cancello"] = {
1282952,
1282958,
1291127,
1291128,
1291129,
},
["Guardiano del Cancello"] = {
1282959,
},
["Controllo Cancello"] = {
1282960,
1282961,
1282962,
},
["Globi Tempestosi"] = {
1282967,
1282968,
1282969,
1282970,
},
["[DNT] Throw Treat"] = {
1282988,
},
["[DNT] Bakar Snags Treat"] = {
1282989,
},
["Lancio Ghiandola di Ventrilampo"] = {
1282990,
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
["Set: Armatura del Campione del Sole Blu"] = {
1283002,
},
["Numero Massimo di Offerte Ottenute"] = {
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
["Cieli Strappafaglie"] = {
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
1286036,
},
["Dardo Malefico"] = {
1283079,
},
["Mostruosità Mutagenica"] = {
1283090,
},
["[DNT] Consumptor Summon On Matrean - Periodic Aura"] = {
1283091,
},
["Rigenerazione Mutante"] = {
1283094,
},
["12.1 Delves - TwilightsBlade01 - V04 - Intro NPC: Taxi Cast"] = {
1283099,
},
["12.1 Delves - TwilightsBlade01 - V04 - Intro NPC: Taxi Arrival"] = {
1283102,
},
["Zan"] = {
1283105,
},
["[DNT]Energize Whole"] = {
1283125,
},
["[DNT]Energize start"] = {
1283126,
},
["Presa Velenosa"] = {
1283131,
},
["Risacca Dragante"] = {
1283138,
1283303,
1283310,
},
["Schianto delle Profondità"] = {
1283139,
},
["Impeto Infradiciante"] = {
1283140,
1283149,
1283243,
},
["Assorbimento di Liquidi"] = {
1283164,
1284669,
1284670,
1284671,
1292137,
1292138,
1292143,
1292197,
1292201,
1292208,
1293172,
1308956,
},
["Combinazione Schegge del Vuoto Ascendenti"] = {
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
["Evocazione: Mago delle Tele"] = {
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
["Richiamo Dimensionale"] = {
1283277,
1283278,
1283280,
1283330,
1283331,
1283332,
},
["Suolo Nocivo"] = {
1283281,
1283283,
1283290,
1287125,
1287133,
1287165,
1312792,
1312796,
1312797,
1314193,
},
["Attaccare Questo Bersaglio"] = {
1283282,
},
["Coesione dello Spirito"] = {
1283291,
1283292,
1283294,
1283302,
1283309,
},
["Maree Infuriate"] = {
1283296,
1299530,
},
["Ragni Invernali"] = {
1283304,
1283305,
1283306,
1283307,
1283308,
1283363,
1284010,
},
["Protezione della Polvere di Aln Ridotta"] = {
1283314,
},
["Controllo Santuario"] = {
1283317,
},
["Perforazione delle Zanne Gemelle"] = {
1283359,
},
["Apatia di Luce"] = {
1283367,
},
["Subduer Cleanup [DNT]"] = {
1283369,
},
["Scheggia di Luce Frammentata"] = {
1283377,
1283379,
},
["Scheggia di Luce Benedetta"] = {
1283378,
},
["Reliquia della Cripta Enigmatica"] = {
1283380,
},
["Sovraccarico Reliquia"] = {
1283381,
},
["Set: Abiti da Battaglia Dipinti del Calcavespro"] = {
1283382,
},
["[DNT] Gate Visual"] = {
1283383,
1283384,
},
["Scarpe da Corsa Arcobaleno"] = {
1283386,
},
["[DNT] Gather Zapgut Glands"] = {
1283388,
},
["Rigurgito di Mana"] = {
1283392,
1283396,
1283397,
1283398,
},
["Raggio Dislocante"] = {
1283394,
1283411,
},
["12.1 Delves - TwilightsBlade01 - V04 - Placed T1s: Spawn [Periodic Missile]"] = {
1283408,
},
["AI Brain - Generic - Spell Visual: Sleep"] = {
1283415,
},
["Spostati Qui"] = {
1283417,
},
["Livello Massimo di Midnight"] = {
1283431,
},
["Percorso Tortuoso"] = {
1283435,
},
["12.1 Delves - TwilightsBlade01 - V04 - Intro Taxi: Convo"] = {
1283438,
},
["Finestra a Comparsa di Livello Massimo"] = {
1283440,
},
["12.1 Delves - TwilightsBlade01 - V04 - Intro Taxi: Go T3 Patrol"] = {
1283450,
},
["[DNT] Ping Stray for Flee"] = {
1283452,
},
["Corridore degli Gnomi"] = {
1283453,
1283454,
},
["[DNT] Flying Ethereal Ping"] = {
1283456,
},
["Pioggia di Polvere di Aln"] = {
1283468,
},
["Protezione della Polvere di Aln"] = {
1283469,
},
["[dnt] Channel: Anguish Beam to Target (reversed)"] = {
1283472,
},
["Fede Estinta"] = {
1283473,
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
["[DNT] Clone Stray"] = {
1283516,
},
["[DNT] Stray Befriended"] = {
1283518,
},
["Scialuppa del Nexus"] = {
1283519,
},
["Randagio"] = {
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
["Retroazione del Nexus"] = {
1283538,
},
["Barriera del Nexus"] = {
1283539,
1283543,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - Stat - Victory"] = {
1283548,
},
["Guida del Cucciolo"] = {
1283549,
1283550,
1310790,
1310791,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman A: Summon"] = {
1283551,
},
["Infiltrazione!"] = {
1283556,
},
["Trasporto \"Ingrediente\" Strano"] = {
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
["Trappola della Pozza di Veleno"] = {
1283609,
1283610,
1283611,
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
["Tocco della Vedova"] = {
1283631,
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
["Giocattolo Preferitissimo"] = {
1283661,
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
["Set: Abiti da Battaglia Dipinti del Braccaurora"] = {
1283673,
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
["Martello del Nulla Ascendente"] = {
1283706,
1283779,
},
["[DNT] Poison Missile Cosmetic"] = {
1283714,
},
["Kapara Spacca"] = {
1283722,
},
["Controllo Randagio"] = {
1283724,
},
["Portal [DNT]"] = {
1283728,
},
["Teletrasporto: Santuario di Astalor"] = {
1283730,
},
["Scelta Trappola della Caccia all'Oggetto: Sfera del Vuoto"] = {
1283748,
},
["[DNT] Ping Stray for Follow"] = {
1283752,
},
["Frutto della Vittoria"] = {
1283753,
},
["Prezzo della Vittoria"] = {
1283754,
},
["Scelta Trappola della Caccia all'Oggetto: Trappola di Sabbia"] = {
1283759,
},
["Scelta Trappola della Caccia all'Oggetto: Fumo e Specchi"] = {
1283760,
},
["Scelta Trappola della Caccia all'Oggetto: Uccello Canterino"] = {
1283762,
},
["[dnt] Health reduction no regen"] = {
1283764,
},
["[DNT] Script-Spawned Creature Monitor"] = {
1283766,
},
["Trasmutazione Oblio Famelico"] = {
1283781,
},
["12.0.5 Prop Hunt - Reward Chest - No Reward"] = {
1283789,
},
["Pergamena della Ricerca"] = {
1283790,
},
["Bolla di Branchiasbuffo"] = {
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
["Cucciolo al Guinzaglio"] = {
1283819,
1287395,
},
["[DNT] Ping Leasher"] = {
1283820,
},
["Controllo Azzeramento"] = {
1283824,
1283827,
},
["[DNT] Player Cred for Poop Pickup"] = {
1283826,
},
["Fontana del Serpente d'Ombra"] = {
1283829,
},
["Fontana del Serpente di Fuoco"] = {
1283830,
},
["Fontana del Serpenti di Sangue"] = {
1283831,
},
["Spaccasce"] = {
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
["Stazione dei Dolcetti Pronta"] = {
1283833,
},
["Cercacupo Alazoth"] = {
1283837,
},
["Cercafondo Alazoth"] = {
1283838,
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
["[DNT] Cancel Function Auras"] = {
1284351,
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
["Elementale della Terra Entusiasta Periodico"] = {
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
["Creazione Griglia"] = {
1283886,
},
["Eruzione di Roccia"] = {
1283887,
1283889,
},
["[DNT] Aura Never Secret Test Spell"] = {
1283888,
},
["Creazione Griglia - Pezzo di Muro"] = {
1283890,
},
["Roccia Molto Grande"] = {
1283891,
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
["Invasione della Nemesi"] = {
1283918,
},
["Uso Ingresso Posteriore Hotel"] = {
1283927,
},
["[DNT] Accept Treats"] = {
1283931,
},
["Magia Condensata"] = {
1283942,
},
["Potenziamento Purificatore"] = {
1283944,
},
["Abbondanza di Salute"] = {
1283946,
},
["Magie Rapide"] = {
1283947,
},
["In Sella e Via"] = {
1283948,
},
["Resilienza Rituale"] = {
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
["Set: Totem del Campione del Sole Blu"] = {
1283969,
},
["Grande Entrata di Nullaeus"] = {
1283973,
},
["Set: Totem del Campione del Sole Scuro"] = {
1283980,
},
["Potere del Rituale"] = {
1283983,
},
["Set: Totem del Campione del Sole Dorato"] = {
1283985,
},
["Set: Totem del Campione del Sole Bianco"] = {
1283986,
},
["Boss dello Sciame Famelico"] = {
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
["Trasporto Cesto"] = {
1284028,
},
["Pozzo Spiranima"] = {
1284032,
1285620,
1285623,
1290390,
1300735,
},
["Rito Spiranima"] = {
1284033,
1288772,
1288773,
1288780,
1290407,
},
["Rabbia Districata"] = {
1284034,
},
["Teletrasporto: Uldaman"] = {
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
["Ondata di Radiazione"] = {
1284059,
1284064,
1284067,
},
["[DNT] Push Loot: Zapgut Gland - Dummy Missile"] = {
1284065,
},
["Riflessi Dissonanti"] = {
1284080,
1284081,
1284085,
},
["Riflesso Dissonante"] = {
1284082,
1289906,
},
["Realtà Dissonanti"] = {
1284083,
},
["[DNT] Alliance Pup Guardian"] = {
1284088,
},
["Cucciolo a Spasso"] = {
1284089,
1284100,
1291661,
1306222,
1306223,
},
["Mount Fix Up (DNT)"] = {
1284090,
},
["Nebulosa Vincolante"] = {
1284097,
1284101,
1284102,
1284104,
1284105,
1284106,
1284107,
1284125,
},
["[DNT] Horde Pup Guardian"] = {
1284099,
},
["Raffica di Possessioni"] = {
1284103,
1292034,
1292036,
1292055,
1306988,
},
["Colpi Dissacranti"] = {
1284109,
1284110,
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
["Vuoto Interiore Parziale"] = {
1284120,
},
["Vuoto Interiore Totale"] = {
1284121,
},
["Vuoto Interiore ASSOLUTO"] = {
1284122,
},
["Presa del Tentacolo"] = {
1284130,
},
["Crescita Lenta"] = {
1284131,
},
["Cadaveri Rinsecchiti"] = {
1284132,
},
["Antitossine"] = {
1284133,
},
["Consegna Pergamena"] = {
1284134,
},
["Interferenza del Dono"] = {
1284137,
},
["Scambio di Beneficio"] = {
1284138,
},
["Protezione Opprimente"] = {
1284139,
},
["Versatilità Rituale"] = {
1284141,
},
["Sotto i Sorveglianti"] = {
1284144,
},
["Battaglia Generale"] = {
1284145,
},
["Farsi gli Affari Propri"] = {
1284146,
},
["Rimozione Pericolosa"] = {
1284147,
},
["Trasparenza Spirituale"] = {
1284151,
},
["Magie Inverse"] = {
1284152,
},
["Equilibrio dello Stendardo"] = {
1284153,
},
["Mettersi Contro un Esercito"] = {
1284154,
},
["Prestanza Rituale"] = {
1284155,
},
["Coscienza Mentale"] = {
1284160,
},
["Magie Meno Opprimenti"] = {
1284163,
},
["[DNT] Interstitial 02 - Complete"] = {
1284170,
},
["Intervalli Magici"] = {
1284171,
},
["Pericoli Aggiuntivi"] = {
1284172,
},
["Pericoli Ridotti"] = {
1284173,
},
["Caccia di Profondità al Tesoro"] = {
1284174,
},
["Tesoro Travolgente"] = {
1284175,
},
["[DNT] Arm Clue"] = {
1284184,
},
["[DNT] Collar Clue"] = {
1284185,
},
["Apparizione Fantasma"] = {
1284186,
},
["Aura: Possibile Cliccare Squame"] = {
1284187,
},
["Aura: Possibile Cliccare Interiora"] = {
1284188,
},
["Aura: Possibile Cliccare Perla"] = {
1284189,
},
["Mistura Acre"] = {
1284190,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron 3: Throw Ingredient"] = {
1284218,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron 5: Throw Ingredient"] = {
1284219,
},
["Benedizione del Potere Abissale"] = {
1284220,
},
["Scaglie Maligne"] = {
1284221,
1284353,
},
["Benedizione delle Tempeste della Veggenza"] = {
1284222,
},
["Potenza Abissale"] = {
1284226,
1284227,
1284228,
1284229,
1284246,
},
["[DNT] Flag Havoc Tracking Event"] = {
1284233,
},
["Coagulo Velenoso"] = {
1284251,
1284252,
1284429,
1284454,
},
["Intriso di Vuoto"] = {
1284260,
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
["Lancio sul Fuoco"] = {
1284304,
},
["Aggiunta Ingredienti"] = {
1284342,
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
["Preparazione Uovo"] = {
1284378,
},
["Pulcini"] = {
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
["Vigore degli Amani"] = {
1284399,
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
["Gocce Tossiche"] = {
1284434,
1284441,
1284443,
1284444,
1284447,
1284449,
1284451,
1285799,
},
["Giocattolo Preferito"] = {
1284438,
},
["Contusione Potenziante"] = {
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
["Sangue Ammorbato"] = {
1284471,
1284483,
1284484,
},
["Miasma Debilitante"] = {
1284477,
1284485,
1284486,
},
["Tutorial Nucleo del Vuoto Nebuloso Accettato"] = {
1284478,
},
["Iniezione di Sanguemarcio"] = {
1284487,
1284491,
1310126,
},
["Marchio dell'Acido"] = {
1284494,
1284499,
1284500,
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
["[DNT] Grant Field Accolade - Currency"] = {
1284514,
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
["Trasporto Melma Velenosa"] = {
1284546,
},
["Fumi Coalescenti"] = {
1284550,
},
["Scarica di Riposizionamento"] = {
1284552,
1284554,
1284592,
},
["Lancio Melma Velenosa"] = {
1284553,
},
["[DNT] Cancel Sniffenseeker Guardian"] = {
1284555,
},
["Vapore Tossico"] = {
1284561,
1284563,
},
["[DNT] Cosmetic Venom Missile"] = {
1284562,
1284565,
1284585,
},
["Arsenale: Armi dello Spezzadrachi"] = {
1284566,
},
["[DNT] Circle Visual"] = {
1284568,
1284603,
},
["Arsenale: Armi del Bocciolo Infernale"] = {
1284569,
},
["[DNT] Venomancer Cosmetic"] = {
1284570,
},
["[DNT] Reward Controller"] = {
1284571,
},
["Larva Morta"] = {
1284572,
},
["[DNT] Preyseeker's Prize"] = {
1284573,
},
["[DNT] Cancel Vehicle Auras"] = {
1284581,
},
["Trasporto Urna Spirituale"] = {
1284587,
},
["Stasi Vetriolica"] = {
1284588,
1284606,
1284610,
1284626,
1284635,
1284719,
1284721,
1284735,
1284736,
},
["Tossine Elicoidali"] = {
1284590,
1284799,
1284801,
1284802,
1284810,
1284813,
1284940,
1288336,
1288341,
1301774,
1301776,
1301777,
1301779,
1301781,
1301782,
1301853,
1301854,
1301899,
1311488,
},
["[DNT] Unlocking"] = {
1284593,
},
["Lancio Urna Spirituale"] = {
1284596,
1284657,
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
["Nuoto Rapido"] = {
1284614,
},
["Trasporto Uovo Pietrificato"] = {
1284624,
},
["Schegge Ombrali"] = {
1284627,
},
["Icore Stigio"] = {
1284628,
1284633,
},
["Lancio Uovo Pietrificato"] = {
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
["Cataclisma Cinereo Dorato"] = {
1284640,
1284656,
},
["Melma Velenosa"] = {
1284651,
},
["Bloodsoaked FX"] = {
1284653,
},
["Uovo Pietrificato"] = {
1284654,
},
["Lancio Melma"] = {
1284660,
},
["Morte Familiare"] = {
1284662,
},
["Abbeveramento"] = {
1284663,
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
["Lupo Cavalcabile Distorto dallo Sha"] = {
1284679,
},
["[DNT] Teleport inside Temple"] = {
1284693,
1284694,
1284695,
},
["Micelio del Signore delle Spore"] = {
1284696,
1284698,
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
["Bomba di Mana Rimbalzante"] = {
1284713,
1284714,
1284717,
1284718,
},
["Pozza di Mana"] = {
1284715,
1284716,
},
["Finta Magistrale"] = {
1284726,
1284730,
},
["Energia Vetriolica"] = {
1284729,
1285190,
},
["Condotto Instabile"] = {
1284738,
1285384,
1285402,
1285414,
1285417,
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
["Assalto Traslato"] = {
1284775,
},
["Espulsione Tetra"] = {
1284785,
1284795,
1298583,
},
["Ordine: Slancio Fasico"] = {
1284791,
},
["Zampacenere"] = {
1284800,
},
["Espulsione Conflagrante"] = {
1284814,
1284815,
1298587,
},
["[DNT]Route Messaging"] = {
1284820,
1284821,
1284990,
},
["Prisma di Soppressione"] = {
1284931,
},
["Matrice di Soppressione"] = {
1284933,
},
["Scarica Raffinata"] = {
1284941,
1284947,
1284948,
},
["[DNT]Lindormi Path Visual"] = {
1284944,
1284949,
},
["[DNT]Lindormi Path Visual (Missiles Version)"] = {
1284959,
1284960,
},
["Solcaspore Luminoso"] = {
1284973,
},
["[DNT] Conversation Start: Stage 02"] = {
1284974,
},
["[DNT] Conversation Start: Stage 02 -> Stage 03"] = {
1284975,
},
["Combinazione Spuntino di Spore Delizioso"] = {
1284976,
},
["Invio Gatto Perduto a Casa"] = {
1284979,
},
["Sinfonia Tetra"] = {
1284980,
1284984,
1284994,
1284995,
1284996,
1285707,
1285708,
1286294,
1294752,
},
["[DNT] Cancel Conversations"] = {
1284982,
},
["Attivazione Scarica di Stordimento"] = {
1284991,
},
["+20 Pesca di Midnight"] = {
1284998,
},
["Lumaca di Mare Spinosa"] = {
1284999,
},
["[DNT] Collected one lost animal"] = {
1285004,
},
["Endeavor Vendor [DNT]"] = {
1285005,
},
["[DNT] Collect lost animals"] = {
1285006,
},
["[DNT] Remove collected one lost animal aura"] = {
1285009,
},
["Rilascio Sfera dell'Anima"] = {
1285012,
1285597,
1285902,
1285946,
1291526,
1291527,
},
["Sfera dell'Anima"] = {
1285016,
1285029,
1285914,
1291523,
1291524,
1291572,
},
["Lancio di Jaina"] = {
1285045,
1285046,
1285048,
1285049,
},
["Evocazione: Volo Paranormale"] = {
1285050,
},
["Globo Gravitazionale"] = {
1285066,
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
["Initial Set Up Complete (DNT)"] = {
1286057,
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
["Anello Fiorito dell'Invocatore delle Spore"] = {
1285138,
},
["Cuore di Spore di Fangorrido"] = {
1285139,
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
["Pericolo Acqua"] = {
1285145,
},
["Lancio Coltelli"] = {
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
["Celerità Postale"] = {
1285160,
},
["Funghi Velenosi Protettivi"] = {
1285161,
},
["Funghi Velenosi Esplosivi"] = {
1285163,
},
["Nullify Guardian Attacks on Creature [DNT]"] = {
1285170,
},
["[DNT] Knife Visual"] = {
1285172,
},
["Punizione Divina"] = {
1285178,
1285186,
1285189,
1285376,
1318892,
1318936,
1318937,
1318939,
1318940,
1318941,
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
["Invio Raptor Perduti a Casa"] = {
1285373,
},
["[DNT] Gathering Credit"] = {
1285382,
},
["Cacciatore di Demoni Iniziale"] = {
1285383,
},
["[DNT] Movement Test"] = {
1285391,
},
["Velo del Domanaar"] = {
1285392,
1294419,
},
["[DNT] Smash Target Warning"] = {
1285399,
},
["Strappo del Velo"] = {
1285401,
1285404,
1297522,
},
["Consapevolezza del Domanaar"] = {
1285403,
},
["[DNT] Smash - Near Hit"] = {
1285406,
1293729,
},
["Preso dal Vuoto"] = {
1285418,
},
["Venti Trasversali Furiosi"] = {
1285419,
1285425,
1285443,
1285444,
1285453,
1285616,
1297096,
1297111,
1312219,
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
["Folate Turbolente"] = {
1285447,
1285587,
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
["Continua"] = {
1285473,
},
["Congelamento Totale"] = {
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
["Cascata Cosmica"] = {
1285493,
1285580,
1285581,
},
["Collare del Vuoto"] = {
1285496,
},
["Morsi Frenetici"] = {
1285499,
1286034,
},
["On Public Scenario 01 (DNT)"] = {
1285502,
},
["Fuoco Rovente"] = {
1285508,
1285509,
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
["[DNT] Ramp Boost - Air Control"] = {
1285568,
},
["Passo a Rottadicollo"] = {
1285571,
},
["A Tutta Velocità"] = {
1285572,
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
["[DNT] Speed Boost Charge"] = {
1285601,
},
["Faction Override - Horde to Alliance (DNT)"] = {
1285603,
},
["[DNT] Teleport to Base at End of Lorewalk"] = {
1285608,
},
["Ritorno alla Forma"] = {
1285609,
1285611,
1315104,
1315106,
},
["Sferzate Velenose"] = {
1285617,
1285618,
},
["Guglia del Nexus"] = {
1285621,
},
["Balzo al Suolo"] = {
1285628,
},
["Sforzo Potenziato"] = {
1285629,
},
["[DNT] Tick - Spawn Idle"] = {
1285632,
},
["[DNT]Show Icons On Map"] = {
1285638,
},
["Marcia del Terrore"] = {
1285640,
1285643,
1285647,
1285697,
1285711,
1285743,
1289900,
1297435,
1297437,
1297445,
1312865,
1312866,
},
["Scorta Cucciolo di Kapara"] = {
1285642,
},
["Play StayAwhile AKW - 2 [DNT]"] = {
1285648,
},
["Play StayAwhile AKW - 1 [DNT]"] = {
1285649,
},
["Borsa Sospettosamente Mobile"] = {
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
["Lancio di Tyr"] = {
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
["Corsa Potenziata"] = {
1285669,
1285686,
},
["Nascosto nella Borsa!"] = {
1285671,
},
["Annullamento Nascosto nella Borsa!"] = {
1285673,
},
["Esaminato"] = {
1285677,
},
["Accensione Spiranima"] = {
1285681,
1287301,
1290569,
1293660,
1293664,
},
["[DNT] Klaxid Idle"] = {
1285682,
},
["Manto Nero"] = {
1285685,
},
["[DNT] Arcane Aura"] = {
1285689,
},
["[DNT] Nexus Charged"] = {
1285690,
},
["[DNT] Siphoid Idle"] = {
1285694,
},
["Torio Abbagliante"] = {
1285705,
},
["[DNT] Ethereal Trail Aura"] = {
1285706,
},
["Mezzanotte Perpetua"] = {
1285722,
1285723,
1287447,
},
["[DNT] Whirlwind Hazard"] = {
1285730,
1285731,
},
["Maelstrom Ululante"] = {
1285732,
1285828,
1286215,
1287225,
1287243,
1287302,
1301549,
1309058,
},
["Raccolta Cestino da Picnic Propizio"] = {
1285734,
},
["Raccolta Portavivande Propizio"] = {
1285735,
},
["Caduta Lenta + Caduta Sicura"] = {
1285736,
},
["Agguato Famelico"] = {
1285744,
1285746,
1285791,
},
["Fuga Serpeggiante"] = {
1285752,
1285759,
},
["Impatto Fuga Serpeggiante"] = {
1285753,
1285760,
},
["Fuga dei Serpenti!"] = {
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
["Fotocamera Pin-o-Matic"] = {
1285766,
},
["[DNT] Highlight Sprint"] = {
1285767,
},
["Annulla Fotocamera Pin-o-Matic"] = {
1285768,
},
["RIUTILIZZO"] = {
1285773,
},
["[DNT] Arcane Spark Periodic"] = {
1285793,
},
["Rilascio Bestie"] = {
1285794,
},
["12.1 Ulatek -  Campaign - Ch 1 - Cosmetic - Poison Beam Channel (RRN)"] = {
1285803,
},
["[DO NOT USE]monk ring but 10 min"] = {
1285805,
},
["Pulizia Giocattolo"] = {
1285809,
},
["Evocazione Droni"] = {
1285810,
},
["[DNT][Not show]"] = {
1285822,
},
["[DNT]Summon 1 for ux test"] = {
1285826,
},
["Corrente Eccessiva"] = {
1285827,
},
["Raccolta Pentola Coperta dei Sin'dorei"] = {
1285829,
},
["Raccolta Pentola Aperta dei Sin'dorei"] = {
1285830,
},
["[DNT] Toss Battery - Pylon Self Damage"] = {
1285837,
},
["Manifestazione del Terrore"] = {
1285840,
1285842,
1285844,
1285846,
1290316,
1308729,
},
["Inattaccabile"] = {
1285847,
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
["[DNT] Race Start"] = {
1285880,
1285881,
1293777,
1293779,
1293795,
},
["Fine Corsa"] = {
1285882,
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
["Ritorno sul Percorso!"] = {
1285890,
},
["Event Send Test (DNT)"] = {
1285891,
},
["[DNT] Ping Sprint Charge Bunny"] = {
1285893,
},
["Gufo Distorto dallo Sha"] = {
1285897,
},
["[DNT] Speed Pickup Cosmetic"] = {
1285899,
},
["Fixate Trigger"] = {
1285906,
},
["Modalità Cornice Ritratto"] = {
1285910,
},
["Ossessione Snervante"] = {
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
["Modalità Cornice Quadrata"] = {
1285913,
},
["[DNT] Course Boundary 01"] = {
1285916,
},
["12.0.1 Devourer - Q07 - Override Name (SMART) [DNT]"] = {
1285917,
},
["Teletrasporto: Quel'Danas"] = {
1285921,
},
["Lancio Titani"] = {
1285927,
1285928,
1285929,
1285930,
},
["Teleport to Dalaran [DNT]"] = {
1285931,
},
["Void - Transform Invisible, Uninteractable on Periodic Trigger (DNT)"] = {
1285932,
},
["[DNT] Poison Orb Channeling"] = {
1285952,
},
["Presenza di Ula'tek"] = {
1285961,
1285965,
},
["Esplosione Scialuppa"] = {
1285966,
1297371,
},
["Evocazioni Spettrali"] = {
1285971,
1286136,
1288374,
},
["Evocazione: Spettri"] = {
1285972,
1285973,
},
["Impeto Caustico"] = {
1285979,
1285985,
},
["Missili di Veleno"] = {
1285980,
1285981,
1289232,
1289241,
1289242,
1289243,
1291587,
1291588,
1291668,
1295016,
1295021,
1295026,
1295027,
1295030,
},
["Tormento Cacofonico"] = {
1285986,
1292022,
},
["[DNT] Cosmetic - Shoot Bow and Set on Fire"] = {
1285993,
},
["Eruzione del Pilone"] = {
1286009,
},
["Rune Vantus Perfezionate"] = {
1286013,
},
["Missive Perfezionate"] = {
1286014,
},
["Pestatura Perfezionata"] = {
1286015,
},
["Inchiostri Perfezionati"] = {
1286016,
},
["Contratti Perfezionati"] = {
1286017,
},
["Cifrari Perfezionati"] = {
1286018,
},
["[DNT] Aura - Collision"] = {
1286019,
},
["[DNT] Summon - Collision"] = {
1286020,
},
["Riparo"] = {
1286033,
1296226,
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
["Teletrasporto: Tol Dagor O Base del Cammino della Storia"] = {
1286061,
},
["[DNT]Visual Improvement Aura"] = {
1286068,
},
["[DNT] Teleport to Uldaman"] = {
1286069,
},
["Mostra Meccanismo"] = {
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
1286104,
1286108,
1286122,
1286160,
1298000,
},
["Modifica Proporzioni Aspetto"] = {
1286105,
},
["[DNT] Old dont use"] = {
1286107,
},
["Teletrasporto: Arena Sfregiavuoto"] = {
1286119,
1289777,
},
["[DNT] Volitile Titan - Unstable Aura"] = {
1286129,
},
["[DNT] Fountain Type Visual Aura"] = {
1286130,
1286131,
1286132,
},
["Bocciolomarcio"] = {
1286135,
1286533,
},
["Ricordi di Alleria"] = {
1286142,
1286143,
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
["Decadimento Frenetico"] = {
1286161,
1286168,
},
["Di Pietra!"] = {
1286180,
},
["Portale per Lunargenta"] = {
1286187,
},
["Generator - Aqir Larva - Mature into Drone"] = {
1286191,
},
["Generator - Aqir Egg - Summon Larva - Larva Aura"] = {
1286193,
1286235,
},
["Di Pietra 2!"] = {
1286198,
},
["Generator - Aqir Larva - Mature into Scarab"] = {
1286202,
},
["Espulsione Involontaria"] = {
1286222,
},
["Invio Controllo"] = {
1286228,
},
["Generator - Aqir Larva - Mature Action Set"] = {
1286245,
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
["Attivazione Rilevamento Fantasmi"] = {
1286269,
},
["[DNT] Cosmetic battle roar"] = {
1286270,
},
["Scatola Dorata del Bottino a Sorpresa di Landro"] = {
1286271,
},
["Inseguimento Vendicativo"] = {
1286272,
1286274,
1286325,
},
["[DNT] Cam Shake"] = {
1286302,
},
["Cosmetic - On Fire - 3 seconds current target [DNT]"] = {
1286307,
},
["Zannascura"] = {
1286308,
1286310,
1286324,
1286326,
1286330,
},
["[DNT] Medium Event Selector"] = {
1286313,
},
["Ritardo Dissoluzione e Trasporto"] = {
1286314,
},
["Bastone delle Catene"] = {
1286315,
},
["Bocciolomarcio Virulento"] = {
1286316,
},
["Trasporto Bastone delle Catene"] = {
1286317,
1287067,
},
["[DNT Poison Breath"] = {
1286321,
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
["Conto alla Rovescia all'Uscita"] = {
1286331,
},
["Carry Staff of Shackles [DNT]"] = {
1286332,
},
["Sputazia Velenosa"] = {
1286333,
1286334,
1286339,
1286340,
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
["Reazione Sanguigna"] = {
1286354,
1286355,
1291544,
1291547,
},
["Trasporto Bastone del Veleno"] = {
1286359,
1286364,
},
["Bastone del Veleno"] = {
1286360,
},
["[DNT]  Fire + Blood Active Aura"] = {
1286365,
},
["Reazione Bruciante"] = {
1286368,
1286377,
},
["Gocciolio Vile"] = {
1286369,
1286775,
1294652,
},
["[DNT] Shadow Fountain Pool"] = {
1286384,
},
["Accesso Archivi"] = {
1286385,
1286387,
1292074,
},
["Medicato di Recente"] = {
1286395,
1286401,
},
["Lamento di Terrore"] = {
1286399,
1308011,
},
["Cosmic Void Poof [DNT]"] = {
1286405,
},
["Scintilla del Vuoto"] = {
1286408,
},
["Elusione del Fulmine"] = {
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
["Danzatore Fulminante"] = {
1286434,
},
["Ghigno Spettrale"] = {
1286441,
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
["Benedizione della Vittoria Tenace"] = {
1286499,
},
["Spiranima Perfido"] = {
1286503,
},
["[DNT] Cosmetic Area Necrotic"] = {
1286505,
},
["[DNT] Add to Ritual Event"] = {
1286524,
1286528,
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
["[DNT] Fake You Guardian"] = {
1286564,
},
["[DNT] Fake You Guardian Aura - Alliance"] = {
1286567,
},
["Fuoriuscita di Vuoto"] = {
1286571,
},
["Fenditura Spalancata"] = {
1286572,
},
["[DNT] Serpent-Caller Cosmetic"] = {
1286579,
},
["Toast Complete (DNT)"] = {
1286581,
1288515,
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
1296002,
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
["[DNT] March of Time"] = {
1286615,
1286616,
},
["Rabbia degli Aqir"] = {
1286619,
},
["Scissione del Grumo"] = {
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
["[DNT] Void Torch"] = {
1286633,
},
["Orsacchiotto"] = {
1286634,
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
["Potere Preso In Prestito Dal Cantastorie"] = {
1286661,
1286663,
},
["Termine Possessione"] = {
1286662,
1307883,
},
["Monete Illusorie"] = {
1286664,
},
["[DNT] Ping Memory Amani"] = {
1286666,
},
["Teletrasporto: Esterno del Cancello Occidentale"] = {
1286676,
},
["Teletrasporto: Interno del Cancello Occidentale"] = {
1286678,
},
["[DNT] Spirit Flame Dunk"] = {
1286679,
1289315,
},
["Vivificazione dello Spirito"] = {
1286681,
1289369,
},
["Infusione Spettrale"] = {
1286682,
1289373,
},
["[DNT] Add to Major01"] = {
1286684,
},
["Raccolta Banco di Pesci"] = {
1286691,
1286697,
1286698,
},
["Broken Amani Urn - Treasure Tracking"] = {
1286695,
},
["Pesca dei Pescatori dell'Abisso"] = {
1286703,
1286820,
1293613,
1293615,
1293618,
},
["Bolla dell'Abisso"] = {
1286704,
1289603,
},
["Evocazione: Bolla dell'Abisso"] = {
1286705,
},
["On Boss Finale Scenario 01 (DNT)"] = {
1286707,
},
["Rete Avvelenata"] = {
1286720,
},
["Rallentamento Tossico"] = {
1286728,
1286731,
},
["A Tarnished Amani Glaive - Quest Tracking"] = {
1286732,
},
["Marchiato per il Sacrificio"] = {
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
["Rituale Infuso d'Arcano"] = {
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
["Scorta del Carro di Provviste"] = {
1286783,
},
["Ice Block {DNT}"] = {
1286787,
},
["Trama Tremante"] = {
1286790,
1286794,
1286795,
1286843,
},
["[DNT] Spirit Flame - Bonfire Complete Aura"] = {
1286798,
},
["Sentiero della Natura Fiorente"] = {
1286801,
},
["Sentiero del Combattente Brutale"] = {
1286804,
},
["Sentiero dell'Aspirante Valoroso"] = {
1286807,
},
["Sentiero del Contrabbandiere Infido"] = {
1286809,
},
["Sentiero dell'Evoluzione Velenosa"] = {
1286812,
},
["[DNT] Necromantic Blight Aura"] = {
1286821,
},
["Raccolta Bolla dell'Abisso"] = {
1286822,
},
["Imboscata del Branco"] = {
1286825,
},
["Annullamento Bombardiere"] = {
1286826,
1293619,
},
["Sentiero del Tempio Sacro"] = {
1286828,
},
["Segnale Bolla di Pesca - Sparizione"] = {
1286830,
},
["Sentiero del Conquistatore Dormiente"] = {
1286831,
},
["Vapori Necrotici"] = {
1286834,
1286835,
},
["Jaktu's Cursed Blade - Quest Tracking"] = {
1286836,
},
["Vincolo Tombale"] = {
1286837,
1286840,
1297906,
1308330,
},
["[DNT] Fire Dunk"] = {
1286844,
1286845,
},
["Infestazione Frigida"] = {
1286847,
1286853,
1286854,
1286861,
1286888,
1286891,
},
["[DNT] Fire Dissolve + transform invis stalker"] = {
1286848,
},
["Serpenti Cadavere Esplosivi"] = {
1286849,
},
["Furia dell'Incatenata"] = {
1286860,
1286881,
1286884,
1294924,
1307367,
1312633,
1318311,
},
["[DNT] Score - Fish Points V2"] = {
1286862,
},
["Profilo di Squadra"] = {
1286865,
},
["Carro di Provviste in Pericolo"] = {
1286870,
},
["Impatto del Veleno"] = {
1286875,
1286876,
1286878,
},
["Risata di Jaktu - Evento"] = {
1286879,
},
["Cast Feign Death (Poison FX)"] = {
1286882,
},
["Bombatetra"] = {
1286895,
1286901,
1286902,
1310881,
1310882,
1310883,
},
["Trova Uovo Cosmetico"] = {
1286903,
1287935,
1310510,
1320142,
1320143,
1320159,
1320161,
},
["Aura Spettrale"] = {
1286911,
},
["Velo del Crepuscolo"] = {
1286912,
1290964,
1292572,
},
["Tramonto Eterno"] = {
1286918,
1310752,
1312339,
1313534,
},
["Boss Finale Toast Complete (DNT)"] = {
1286920,
},
["Fiamme Glaciali"] = {
1286921,
1286922,
1294562,
},
["Ritirata di Hal'hadar"] = {
1286938,
},
["Transfer into Scenario (DNT)"] = {
1286939,
1298359,
},
["Transfer back to Overworld (DNT)"] = {
1286941,
},
["Gancio dei Pescatori"] = {
1286943,
},
["Boa di Spore"] = {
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
["Marchio del Signore del Maleficio"] = {
1286971,
},
["Loa Trinket - Quest Tracking"] = {
1286976,
},
["School of Fish - Visual"] = {
1286981,
},
["Forniture per Riparazioni"] = {
1286983,
1287019,
1288212,
},
["Scarica Venefica"] = {
1286987,
1286992,
1286997,
1287003,
1287177,
1305959,
1305960,
1305962,
1305963,
1306120,
1312156,
},
["Corda d'Arpione - Carica a Salto"] = {
1286995,
1293633,
},
["Cisti Viscosa"] = {
1287008,
1287205,
1287460,
},
["[DNT] Remove Item - Loa Trinket"] = {
1287016,
},
["Marea Velenosa"] = {
1287023,
1287024,
1287034,
1288076,
1288078,
1288082,
1288083,
1288086,
1297613,
1297614,
1297615,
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
["Posizionamento Bastone del Veleno"] = {
1287040,
1287048,
},
["Cultista Latente"] = {
1287060,
1287198,
1287264,
1288554,
1289180,
1289182,
1289183,
1289184,
1289985,
1292899,
1307936,
},
["Posizionamento Bastone delle Catene"] = {
1287061,
1287062,
},
["Bastone dei Serpenti"] = {
1287066,
},
["Place Staff of Serpents [DNT]"] = {
1287068,
},
["Posizionamento Bastone dei Serpenti"] = {
1287069,
},
["Grazia del Loa"] = {
1287070,
1287081,
},
["Protezione Aggiuntiva"] = {
1287079,
},
["Muta Vile"] = {
1287082,
1287086,
1287113,
1287172,
1287173,
},
["Forgotten Mask - Quest Tracking"] = {
1287084,
},
["Cracked Skull - Quest Tracking"] = {
1287092,
},
["Annulla Teletrasporto in Salvo"] = {
1287093,
},
["[DNT] Damaged Loa Trinket - Quest Tracking"] = {
1287097,
},
["Trasporto Bastone dei Serpenti"] = {
1287098,
1287163,
},
["Barriera Elementale"] = {
1287117,
},
["Riempimento Vita"] = {
1287119,
},
["[DNT] Shadow Fountain Pool area trigger"] = {
1287144,
},
["Reazione Ombrosa"] = {
1287145,
1287146,
},
["Fiamme Turbinanti"] = {
1287147,
1292797,
1294018,
1294020,
},
["Ghiaccio Turbinante"] = {
1287148,
1292798,
1294073,
1294074,
},
["Rituale del Vigore"] = {
1287153,
},
["[DNT] Banners of Might - Reduce Stack"] = {
1287154,
1288084,
},
["Strappo dei Cavi"] = {
1287159,
1288140,
},
["[DNT] Snake Shoulders"] = {
1287164,
},
["Cavi Strappati"] = {
1287166,
1288139,
},
["[DNT] Speak to Dying Warrior"] = {
1287167,
},
["[DNT] Ping Amani at Battle Start"] = {
1287169,
},
["Cuore di Med'jai"] = {
1287170,
},
["[DNT] Speak to Vengeful Spirit"] = {
1287179,
1289526,
},
["[DNT] Frost Grub Spawn Aura"] = {
1287188,
},
["Rinnovo del Serpente"] = {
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
["Pioggia di Sputi Nociva"] = {
1287195,
1287223,
1287224,
},
["[DNT] Enrage"] = {
1287197,
1287212,
},
["Tossina Ammorbata"] = {
1287200,
1287222,
1287226,
1287227,
1287230,
},
["[DNT] Speak to Scout"] = {
1287202,
},
["Marchiato dalla Brace"] = {
1287209,
1289240,
1289252,
},
["[DNT] Venom Totem - Danger Zone"] = {
1287211,
},
["[DNT] Riding Yak - Summon 2"] = {
1287214,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Visual (Purple)"] = {
1287237,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Jump (Purple)"] = {
1287238,
},
["Spire Spettrali"] = {
1287250,
1287260,
1287265,
1299010,
1299033,
1299059,
1299063,
1299069,
1300012,
1300530,
1300531,
1302692,
1308927,
1316710,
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
["Santuario delle Catene"] = {
1287269,
},
["Lama di Zannavenefica"] = {
1287271,
},
["Estrazione Digrignante"] = {
1287278,
1287551,
1287553,
1287578,
1287878,
1287899,
1288052,
1288151,
1288268,
1288493,
1288784,
1289421,
},
["[DNT] Mauler Digging"] = {
1287281,
},
["[DNT] Void Cosmic Precast Base State"] = {
1287283,
},
["Possessione di Zul'jan"] = {
1287284,
1287290,
1287673,
},
["Forza di Sargeras"] = {
1287291,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Jump - Lasso"] = {
1287292,
},
["Lama Sferzavipere"] = {
1287295,
1287305,
},
["Slancio Venefico"] = {
1287312,
1287314,
1287315,
1287316,
1287320,
},
["Squarciamento dell'Essenza"] = {
1287322,
1287426,
1287427,
1287434,
1287983,
1287987,
},
["Detonazione di Gelo"] = {
1287324,
1287815,
},
["Fessura di Gelo"] = {
1287337,
1287343,
1287347,
1287351,
1306285,
},
["Creatura del Mana Sovraccaricata"] = {
1287339,
},
["Teleport Normal (DNT)"] = {
1287348,
1287349,
},
["Teleport Far Away (DNT)"] = {
1287352,
},
["Drago Carnivoro Toccato dal Vuoto"] = {
1287357,
},
["Lince Corrotta dal Vuoto"] = {
1287359,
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
["Drago Carnivoro Bagnato dal Vuoto"] = {
1287374,
},
["Pulcino Toccato dal Vuoto"] = {
1287376,
},
["Cucciolo di Lince Toccato dal Vuoto"] = {
1287380,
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
["Ricarica di Fiato"] = {
1287404,
1287408,
},
["Riserva di Fiato - Aumento di 30"] = {
1287405,
},
["[DNT] Breath Refill B"] = {
1287406,
},
["[DNT] Breath Refill C"] = {
1287407,
},
["Precaricamento Allenamento"] = {
1287409,
1287410,
1287411,
1287412,
},
["Mostro della Barriera B3"] = {
1287415,
1287432,
},
["Mostro della Barriera B"] = {
1287416,
1287441,
},
["Esplosione Macchina Rabbiosa"] = {
1287422,
},
["Mostro della Barriera C"] = {
1287423,
1287424,
},
["Globi Toccati dal Vuoto"] = {
1287425,
},
["Mostro della Barriera B2"] = {
1287429,
1287442,
},
["Scambiacalore"] = {
1287430,
1287440,
},
["Esplosione Macchina Rabbiosa Principale"] = {
1287431,
},
["Vuoto Infranto"] = {
1287451,
1287452,
},
["Gancio Leggero"] = {
1287466,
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
["Annientamento dell'Anima"] = {
1287486,
},
["Ping Soulcoiler Soul [DNT]"] = {
1287487,
},
["Piccolo Kruul"] = {
1287493,
},
["[DNT] Cancel Client Scene Aura"] = {
1287494,
},
["Scatto Aereo"] = {
1287500,
},
["[DNT] Destroying"] = {
1287501,
},
["Urto d'Uovo"] = {
1287505,
},
["send event (DNT)"] = {
1287510,
1287712,
},
["Ritirata della Mente Alveare"] = {
1287531,
},
["Spawn Feather [DNT]"] = {
1287532,
},
["Avanzata Tombale"] = {
1287533,
1287558,
1288792,
},
["Furiostrasza"] = {
1287534,
},
["Parassita Avvelenato"] = {
1287537,
},
["[DNT] Create Orange Swamp Leech"] = {
1287538,
},
["Set: Completo Adornato del Sire"] = {
1287542,
},
["Cosmetico - Esplosione del Vuoto"] = {
1287554,
},
["Runa della Persistenza"] = {
1287555,
1287663,
1287665,
},
["Destroy Repair Supplies Items [DNT]"] = {
1287556,
},
["Ondadifango"] = {
1287559,
},
["Evocazioni Oscure"] = {
1287562,
1287564,
},
["Richiamo della Schiusa"] = {
1287563,
1287567,
1287577,
},
["Immagine Residua Arcana"] = {
1287566,
1287658,
1287694,
},
["Assalti Fulminanti"] = {
1287568,
1287575,
1287576,
},
["Interruzione Possessione"] = {
1287572,
1287580,
},
["Bastone da Palude Nodoso"] = {
1287583,
},
["[DNT] Abandon Q3"] = {
1287589,
},
["[DNT] Abandon Q2"] = {
1287590,
},
["Rimbalzo Elastico"] = {
1287591,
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
["Raggiodifango"] = {
1287602,
1288361,
},
["Draghetto Carnivoro Autunnale"] = {
1287603,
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
["Lancia Rituale Perduta"] = {
1287611,
1287631,
1287703,
1288949,
},
["Telecinesi di Pietra"] = {
1287614,
1287615,
1287616,
1287633,
1287636,
1287640,
1288326,
1288330,
1288331,
1288349,
},
["[DNT] Time of Day - Midnight"] = {
1287630,
},
["Diffusione Corrosiva"] = {
1287641,
1287642,
1287644,
1287645,
1287660,
1287661,
},
["[DNT] Collar"] = {
1287646,
},
["Pioggia di Spore"] = {
1287652,
1287654,
},
["Mangiatore di Serpenti"] = {
1287653,
1287677,
},
["Colosso Scatenato"] = {
1287655,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Jump - Lasso Missle/Beam"] = {
1287657,
},
["Marchio dell'Inseguitore delle Profondità"] = {
1287659,
},
["Troppa Furia per Morire"] = {
1287666,
},
["[DNT] Jan'alai"] = {
1287668,
},
["Esalazione di Morte"] = {
1287670,
1287671,
},
["[DNT] Talking Head: Scenario C4 S3"] = {
1287674,
},
["Sete del Loa"] = {
1287675,
1287676,
1287678,
1287682,
},
["Cosmetic - Necro Teleport In"] = {
1287691,
},
["Drago Carnivoro Inseguitore delle Profondità"] = {
1287693,
},
["Nome Casuale"] = {
1287697,
1287698,
1287707,
1287757,
1287948,
},
["[DNT] Spellvis for Gal'fon's Bow"] = {
1287701,
},
["Impeto Reciso"] = {
1287702,
},
["[DNT]Paladins Door"] = {
1287710,
},
["Respiro Epurante"] = {
1287711,
1287715,
1287716,
1287724,
},
["[DNT]Paladins Door Visual"] = {
1287714,
},
["Essenza Ritrovata"] = {
1287718,
},
["Rimozione Spiritica"] = {
1287722,
1300665,
},
["Aspetto del Serpente"] = {
1287723,
1287732,
},
["Mandato del Vuoto"] = {
1287725,
},
["Mercante del Vicinato"] = {
1287726,
1287729,
1287783,
1288307,
},
["Abilità 1"] = {
1287736,
},
["Tomba della Terra"] = {
1287737,
1287741,
1287743,
1287745,
1287746,
1287769,
},
["[DNT] Outside"] = {
1287739,
1287740,
1291509,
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
["Amante del Divertimento"] = {
1287755,
},
["Fenditura Impetuosa"] = {
1287761,
1287763,
1287764,
1287766,
},
["Giocattolo Rustico"] = {
1287767,
},
["12.1 Ula'tek - LS5 - Q03b - Let'aka Honor Credit"] = {
1287775,
},
["[DNT] Memories of Alleria"] = {
1287778,
1287779,
},
["[DNT] Talking Head: Scenario C1 S5"] = {
1287782,
},
["Immunità Aura Germinante Tindral"] = {
1287784,
},
["Tavola da Surf delle Secche di Salzanna"] = {
1287788,
},
["Scheletro Perduto"] = {
1287789,
},
["Taglio di Lama Venefica"] = {
1287794,
1287861,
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
["[DND] Invis Clone"] = {
1287816,
},
["Carne Raggelata"] = {
1287819,
},
["Marchiato dal Rituale"] = {
1287820,
},
["Stella Luminosa"] = {
1287843,
},
["Punto Casuale della Circonferenza Spina Dorsale"] = {
1287844,
},
["Punto Casuale della Circonferenza Osso Oscuro"] = {
1287846,
},
["Punto Casuale della Circonferenza Osso HD"] = {
1287848,
},
["Pulcino di Dragofalco Soccorso"] = {
1287849,
},
["Punto Casuale della Circonferenza Teschio Negromantico"] = {
1287850,
},
["Punto Casuale della Circonferenza Braccio Scheletrico"] = {
1287851,
},
["Punto Casuale della Circonferenza Teschio HD"] = {
1287852,
},
["Abilità 2"] = {
1287853,
},
["Avannotto Spezzamente Infuso dal Vuoto"] = {
1287856,
},
["Attrazione Intergalattica"] = {
1287857,
1287858,
1287860,
1287862,
1287871,
1287887,
},
["Fetta di Torta di Carne Abbondante con Pane Croccante"] = {
1287864,
},
["Richiamo Serpenti"] = {
1287866,
1287868,
1287869,
},
["Miele Turbo"] = {
1287870,
},
["Veleno Assuefacente"] = {
1287874,
},
["12.0.7 Showdowns - Naigtal - Skiff Ride"] = {
1287875,
1302200,
},
["Composizione Fiorita di Succulente"] = {
1287877,
},
["Abilità 3"] = {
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
["Residuo Traslocazionale"] = {
1287890,
1287891,
},
["Nova Traslocazionale"] = {
1287892,
1287894,
1287933,
},
["12.0.7 Showdowns - Naigtal - Skiff - Rider - Ability 01"] = {
1287895,
},
["Abilità 4"] = {
1287898,
},
["Mojo'ito"] = {
1287902,
},
["12.0.7 Showdowns - Naigtal - Skiff - Start Route"] = {
1287903,
},
["Abilità 5"] = {
1287904,
},
["[DNT] Option - Overworked"] = {
1287906,
},
["[DNT] Option - Sad"] = {
1287907,
},
["Tappeto di Pelliccia di Lupo"] = {
1287909,
},
["Scarica di Colpi Cosmica"] = {
1287911,
1287912,
1287913,
},
["Evocazione: Visitatore Amani"] = {
1287914,
},
["Cosmetic - Titan Waygate Teleport [DNT]"] = {
1287916,
},
["Vuoto Assillante"] = {
1287917,
1287919,
},
["Doni dall'Aldilà"] = {
1287922,
1288221,
1288222,
1288223,
1288225,
1288226,
1288227,
1288230,
},
["Psicocinesi"] = {
1287923,
1287925,
},
["Cosmetic - Ofi Staff"] = {
1287928,
},
["Terremoto a Cascata"] = {
1287929,
1287930,
1287931,
1287932,
1288031,
1288032,
1288033,
1288034,
},
["Guscio Maligno"] = {
1287934,
1295360,
1297213,
1301504,
1305037,
},
["Tempesta di Gusci"] = {
1287936,
1290357,
},
["Balzo Fulminante"] = {
1287954,
1287970,
},
["Entusiasta del Legno"] = {
1287958,
},
["Curioso"] = {
1287959,
},
["Appassionato di Botanica"] = {
1287965,
},
["Fanatico di Mobili"] = {
1287971,
},
["Estenuante"] = {
1287972,
},
["Esilio del Crepuscolo"] = {
1287974,
},
["Marchio di Gral"] = {
1287977,
1288012,
1290337,
},
["Portale della Cripta"] = {
1287979,
1287981,
1287982,
1287984,
},
["[DNT] Survival Progress"] = {
1288009,
},
["Sopravvivenza allo Spazio del Nulla"] = {
1288010,
},
["Scultura di Cera"] = {
1288011,
1289472,
},
["Risucchio Necrotico"] = {
1288013,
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
["Transizione 1"] = {
1288042,
},
["[DNT] Ice Block - Mount"] = {
1288043,
1288109,
1288113,
1288114,
1288137,
},
["Transizione 2"] = {
1288044,
},
["Transizione 3"] = {
1288045,
},
["Gemelle"] = {
1288046,
1288401,
1288425,
1292593,
1294225,
1295128,
1295129,
},
["Carica Centrale"] = {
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
["Decriptazione Spirito"] = {
1288068,
},
["[DNT] Change Name - Wax Sculpture"] = {
1288070,
},
["[DNT] Wax Blank"] = {
1288073,
},
["Fonte di Energia"] = {
1288077,
},
["[DNT] Banners of Might - Dissipate"] = {
1288085,
},
["Stivali Incantati dalla Lava"] = {
1288095,
},
["The Boots are Lava (DNT)"] = {
1288096,
},
["Acchiappa l'Aqir"] = {
1288098,
},
["Scarab Missile Launch (DNT)"] = {
1288100,
1288107,
},
["Portale del Vuoto Attivo"] = {
1288101,
},
["Sermone di Ula'tek"] = {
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
["Portale del Vuoto Disattivo"] = {
1288106,
},
["Interruttore del Portale del Vuoto"] = {
1288108,
},
["What a Mole Summon (DNT)"] = {
1288110,
1288111,
1288112,
1288116,
},
["Lettura delle Ossa"] = {
1288122,
1288187,
},
["Eco di Ula'tek"] = {
1288125,
1298876,
},
["Ira di Ula'tek"] = {
1288126,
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
["Scudo di Corna"] = {
1288178,
1288180,
},
["Cancel Aqir Special Abilities (DNT)"] = {
1288186,
},
["12.0.7 Showdowns - Naigtal - Skiff - Gun"] = {
1288188,
},
["Carica allo Stato Brado"] = {
1288190,
},
["Forma da Amico di Filippa"] = {
1288207,
1290351,
},
["Apertura della Via"] = {
1288211,
1290758,
1290771,
1290986,
1290987,
1290988,
1293385,
1293386,
1293387,
1293388,
},
["[DNT] Diver - Fresh Start"] = {
1288215,
1288216,
1288220,
},
["Frenata Aerea"] = {
1288217,
},
["Verrucomanzia di Woldo"] = {
1288218,
},
["Pausa Aerea"] = {
1288224,
},
["Miasma Instabile"] = {
1288232,
1288260,
1288282,
},
["[DNT] Despawn Periodic"] = {
1288238,
},
["[DNT] Cursed Curios - Simulate NHS Choices"] = {
1288239,
},
["Fame di Boccalarga"] = {
1288241,
1290342,
},
["[DNT] NHS Controller Start"] = {
1288256,
},
["Fascia di Asteroidi"] = {
1288257,
},
["Impostazione Salute 25-45"] = {
1288258,
},
["Globo Maciullante di Mogor"] = {
1288262,
1288301,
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
["Buio Rampicante"] = {
1288297,
1303097,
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
["Giocattolo di Legno"] = {
1288310,
},
["Ciotola d'Insalata con Agnello Croccante"] = {
1288312,
},
["conversation {DNT}"] = {
1288313,
1289742,
1289959,
1290190,
1290495,
},
["Composizione Fiorita"] = {
1288315,
},
["Latch (DNT)"] = {
1288316,
},
["Sidro Kafainato"] = {
1288317,
},
["Cuscino da Seduta Incantevole"] = {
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
["Murlocalisse di Manalampo"] = {
1288323,
1288324,
1288337,
1290349,
},
["Biting Larvae Stomp [DNT]"] = {
1288329,
},
["Imbottitura in Pelle di Serpente"] = {
1288335,
1296550,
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
["Onda Fantasma"] = {
1288373,
},
["Evocazioni Sinistre"] = {
1288375,
},
["Interferenza Spettrale"] = {
1288376,
1288377,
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
["Set: Petalotrama Soleggiata"] = {
1288433,
},
["Final Leg Scaling Spawning 01 - Periodic Trigger [DNT]"] = {
1288436,
},
["Final Leg Scaling Spawning 02 - Check For Players and Enemies [DNT]"] = {
1288437,
},
["Set: Petalotrama Scarlatta"] = {
1288438,
},
["Final Leg Scaling Spawning 03a - Send Event to Spawn T1 [DNT]"] = {
1288439,
},
["Final Leg Scaling Spawning 03b - Send Event to Spawn T3 [DNT]"] = {
1288440,
},
["Set: Petalotrama Rosa"] = {
1288441,
},
["[DNT] Medium Event - PushLoot"] = {
1288442,
},
["Set: Petalotrama Azzurra"] = {
1288444,
},
["Carica Turbinante"] = {
1288452,
},
["[DNT] Thrall Vehicle"] = {
1288453,
1288642,
1290659,
1290668,
1322093,
},
["Equipaggiamento Pezzo"] = {
1288454,
},
["Lancio Equipaggiamento"] = {
1288458,
1288459,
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
["Genuflessione"] = {
1288473,
},
["Analisi in Corso"] = {
1288474,
},
["Assistenza Contrattualmente Vincolante di Niby"] = {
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
["Imp-losione Mimp-gliorata"] = {
1288487,
1288488,
1288491,
1288495,
1288497,
1288498,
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
["[DNT] Cast spells"] = {
1288516,
1289567,
1289571,
1289578,
},
["Invocazione della Pietra del Fuoco"] = {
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
["Astuzia del Monaco Tortolliano"] = {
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
["Tortini d'Emergenza"] = {
1288541,
1288544,
1288570,
},
["Oggetti Smarriti"] = {
1288543,
1288576,
1288579,
},
["[DNT] Void Assaults - Send Step 00 Credit"] = {
1288552,
},
["Vuoto Interiore"] = {
1288555,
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
["Cavalcata Tranquilla"] = {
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
["Evocazione: Melma Velenosa"] = {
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
["Coda per Baluardo Primordiale"] = {
1288699,
},
["Coda per Caverne dell'Infusione"] = {
1288706,
},
["Coda per Furia della Tempesta"] = {
1288707,
},
["[DNT] Aura Removals"] = {
1288708,
},
["Coda per Lavori Scartati"] = {
1288710,
},
["Coda per Furia dei Giganti"] = {
1288714,
},
["Coda per Ombra di Neltharion"] = {
1288715,
},
["Coda per Orlo del Vuoto"] = {
1288716,
},
["Coda per Scia dell'Incarnazione"] = {
1288717,
},
["Coda per Trama Verdastra"] = {
1288718,
},
["Annientamento Spirituale"] = {
1288719,
},
["Coda per Destino di Amirdrassil"] = {
1288720,
},
["Corruzione Contenuta"] = {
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
["Manufatto Rubato"] = {
1288723,
},
["[DNT] Ping Tank for Despawn"] = {
1288724,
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
["Oscurità Torbida"] = {
1288744,
1288746,
1288748,
},
["Raccolta Reliquiario Serpentino Aperto"] = {
1288745,
},
["Convo (DNT)"] = {
1288749,
1288756,
},
["Coda per Scorreria Fusa"] = {
1288750,
},
["[DNT] Reservation"] = {
1288754,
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
["Inspiration Banner 01 - Trigger Spell on Missile Impact [DNT]"] = {
1288770,
},
["Monocolo Pressurizzato"] = {
1288771,
},
["Bracelyn"] = {
1288774,
},
["Trappola d'Essenza"] = {
1288787,
1288788,
1288789,
1288790,
1288791,
1295913,
1295914,
1295921,
1295974,
1295975,
1295978,
1305614,
1305664,
1305665,
1305666,
1315062,
1315170,
},
["Idolo di Serpeventosa"] = {
1288794,
1288795,
1288796,
1288797,
1288798,
1308277,
1313649,
1314513,
1314541,
1314550,
1314564,
1314565,
1314566,
1314567,
1314568,
1314569,
1314570,
1314572,
1314573,
},
["Totem dei Loa Polveroso"] = {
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
["Indagine sul Frammento del Potere"] = {
1288808,
},
["Cripte"] = {
1288825,
},
["Corrosione dello Spirito"] = {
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
["Raccolta Obelisco del Crepuscolo"] = {
1288843,
},
["Guscio Esaurito"] = {
1288859,
1288861,
},
["[DNT] Use Shield"] = {
1288863,
},
["Venti Tempestosi"] = {
1288864,
1288869,
1288873,
1288874,
1288885,
1289754,
1289755,
1289756,
1289758,
1289761,
1310720,
1311805,
1311808,
},
["Fioritura Micellare"] = {
1288875,
},
["[DNT] Scenario: Cursed Keepsake"] = {
1288876,
},
["Granata d'Angoscia"] = {
1288878,
1288881,
},
["Combina Scheggia del Vuoto Galattico"] = {
1288884,
},
["(DNT) Void Assaults - Hostile Activity"] = {
1288886,
},
["Matrice del Vuoto Galattico"] = {
1288889,
1288902,
1296214,
},
["Sblocco Sfida: Tentacoli"] = {
1288893,
},
["Sblocco Sfida: Cadaveri Contaminati"] = {
1288895,
},
["Sblocco Sfida: Manifestazioni"] = {
1288900,
},
["[DNT] Summon Soulcoiler Elite - Summon"] = {
1288909,
},
["[DNT] Summon Soulcoiler Elite - Missile"] = {
1288911,
},
["Sblocco Sfida: Rinforzi"] = {
1288912,
},
["Ragnatela Appesa"] = {
1288913,
1288946,
},
["Ping Sarcophagus Bunny [DNT]"] = {
1288915,
},
["Sblocco Sfida: Campane d'Allarme Magiche"] = {
1288916,
},
["Sblocco Sfida: Pattuglie"] = {
1288917,
},
["Sblocco Sfide: Doni Malevoli"] = {
1288918,
},
["Sblocco Sfida: Braci"] = {
1288920,
},
["Ragnatela Angolare"] = {
1288922,
1288938,
},
["[DNT] Medium Event Scheduler - Lower"] = {
1288925,
},
["Cottura Pesce"] = {
1288927,
},
["Schizzo di Lava"] = {
1288929,
1288930,
},
["Snakeoid Brute Eating Animation [DNT]"] = {
1288940,
},
["Signore degli Imp"] = {
1288945,
},
["Vildevastatore"] = {
1288950,
},
["Pillar Emerge Effect [DNT]"] = {
1288958,
1289048,
1289054,
},
["Attivatore Area Grata dell'Ombra"] = {
1288960,
},
["Raccolta Covata di Ula'tek"] = {
1288966,
},
["Recently Demon Has Been Summoned [DNT]"] = {
1288970,
},
["[DNT] Venom  Creation - Shadow - Multi Summon- ENHANCED"] = {
1288997,
},
["Assemblamento Chiave"] = {
1289036,
},
["Ragno Stanco"] = {
1289038,
},
["[DNT] Venom  Creation - Blood - ENHANCED"] = {
1289047,
},
["[DNT] 12.0.7 Showdowns - Naigtal - Event - Floating Shrooms - Treasure - Got Loot"] = {
1289050,
},
["[DNT] Summon Thaze'ala - Annihilation Time"] = {
1289066,
},
["Visuale Sparizione Pilastro"] = {
1289070,
1289071,
},
["GENERALE Fontana Potenziata Attiva"] = {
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
["[DNT] Major Attack Completed Aura"] = {
1289083,
},
["Dono Malevolo"] = {
1289089,
1289102,
1289103,
1289105,
1289106,
1289107,
1291648,
1291737,
1291738,
1291739,
1291741,
1291742,
1291743,
1291744,
1291745,
1291746,
1291747,
1291750,
1291751,
1291752,
1291753,
1291754,
1291755,
1291756,
},
["Rituale dell'Idra"] = {
1289093,
1289251,
},
["Defense (DNT)"] = {
1289094,
1289095,
1289096,
1289097,
},
["Manto di Veleno"] = {
1289098,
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
["Sputo del Tuono"] = {
1289109,
1289587,
1289588,
1289602,
1291734,
1291735,
1298329,
},
["[DO NOT USE]Thunder Breathing"] = {
1289110,
},
["Tuono Sfondacielo"] = {
1289111,
},
["Raccolta Uovo di Ula'tek"] = {
1289113,
},
["Raccolta Covata di Ula'tek Distrutta"] = {
1289118,
},
["Void Old God Dissolve - Visual - KM"] = {
1289120,
},
["Studio Particelle Oscure"] = {
1289146,
1289150,
},
["Dono di Ula'tek"] = {
1289148,
1291581,
1299890,
1303477,
},
["Anim Replace - Stand -> Ready2HL"] = {
1289151,
},
["Aggiunta Modificatore Chiave del Potere: Guida di Lindormi"] = {
1289155,
},
["[DNT] Add to Vaults"] = {
1289156,
},
["[DNT] Health Aura - Deduct -1"] = {
1289158,
},
["Disvelamento Varco"] = {
1289160,
},
["[DNT]Charge"] = {
1289163,
1289167,
1289209,
1290244,
1290245,
},
["Crescita di Radici"] = {
1289166,
1289170,
},
["Espunzione del Dono"] = {
1289168,
},
["Monile 4 Attivato"] = {
1289172,
1295028,
},
["Monile 3 Attivato"] = {
1289173,
1295023,
},
["Monile 2 Attivato"] = {
1289174,
1295020,
},
["Monile 1 Attivato"] = {
1289175,
1295014,
},
["[DNT] Deactivate Trinkets"] = {
1289176,
1295017,
},
["Contraccolpo Velenoso"] = {
1289181,
},
["[DNT]RP Attack Area Trigger"] = {
1289189,
},
["Diluvio Caustico"] = {
1289192,
1289237,
1289994,
1290324,
},
["[DNT] Ping Taplist -> Missile -> Summon"] = {
1289193,
},
["Cova Uova"] = {
1289206,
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
["Zanna di Ula'tek"] = {
1289212,
1308794,
1308808,
},
["[DNT]Fire Pyre"] = {
1289219,
},
["Ricompensa del Guardiano della Luce"] = {
1289221,
},
["Ritorna a Lunargenta."] = {
1289222,
},
["[DNT]Blood Stain"] = {
1289233,
},
["[DNT]Bug Juice"] = {
1289235,
},
["Supplica Spirituale"] = {
1289239,
1289245,
},
["Visuale Sparizione Mostri"] = {
1289247,
},
["[DNT] I Don't Feel So Well..."] = {
1289257,
},
["[DNT] Void Creature Death"] = {
1289261,
},
["Ferita Avvelenata"] = {
1289262,
},
["Cascata Marcescente"] = {
1289267,
1289268,
1289269,
1289270,
},
["Residuo di Hakkar"] = {
1289281,
},
["Veleno Solidificato"] = {
1289282,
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
["[DNT]Summon Poison"] = {
1289289,
},
["[DNT]Summon Sand"] = {
1289291,
},
["Barriera Velenosa"] = {
1289294,
1298372,
},
["Stridente Spettrale del Sire"] = {
1289296,
},
["Passo Intrecciato"] = {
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
["Lancio Mantarapida"] = {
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
["A Caccia di Vendetta"] = {
1289350,
},
["Titolo: Volontario"] = {
1289351,
},
["Manifestazione d'Angoscia"] = {
1289354,
},
["Titolo: Cittadino Premuroso"] = {
1289357,
},
["Raccolta Elemento Fisso per Alloggi: Base della Casa sull'Albero del Giardino Lussureggiante"] = {
1289358,
},
["Raccolta Elemento Fisso per Alloggi: Porta della Casa sull'Albero del Giardino Lussureggiante"] = {
1289359,
1291538,
},
["Raccolta Elemento Fisso per Alloggi: Tetto della Casa sull'Albero del Giardino Lussureggiante"] = {
1289361,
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
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Jump - Lasso Spell Override"] = {
1289368,
},
["Titolo: Modello di un'Era"] = {
1289370,
},
["Titolo: Fratellone"] = {
1289371,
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
["Interruzione Lancio"] = {
1289398,
},
["[DNT] Conditional Visibility"] = {
1289399,
},
["Abisso Impetuoso"] = {
1289400,
1289521,
1290956,
1292806,
1292807,
1295175,
1295457,
},
["Locate Prey Cancel [DNT]"] = {
1289418,
1329160,
},
["Potenziamento Corrosivo"] = {
1289423,
1292295,
1293602,
},
["Disco di Sicurezza di Tyr"] = {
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
["Commissionata da:"] = {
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
["Donazione Cera della Comunità"] = {
1289475,
},
["Ricezione Cera della Comunità"] = {
1289476,
},
["Donazione di Cera Ricevuta di Recente"] = {
1289477,
},
["Cera Donata di Recente"] = {
1289478,
},
["[DNT] Wax Cauldron Bunny Donation Trigger"] = {
1289479,
},
["Nello Scaldacera!"] = {
1289480,
1291573,
},
["[DNT] Wax Cauldron Override"] = {
1289481,
},
["Più Luccicante!"] = {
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
["[DNT] Hot/Cold - Summon"] = {
1289509,
},
["Sicurezza Celere"] = {
1289513,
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
["Venom Sigil [DNT]"] = {
1289517,
1289542,
},
["Spoglie Rituali"] = {
1289518,
1289829,
1289830,
1289831,
1289832,
1289833,
},
["[DNT] Speak to Er'inye"] = {
1289524,
1289551,
1289857,
},
["[DNT] Aol'ggin to Tekkan - After Wave"] = {
1289525,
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
["Cammino della Presenza"] = {
1289558,
1320553,
},
["[DNT] Jump Attack"] = {
1289559,
},
["Teletrasporto Presenza"] = {
1289560,
1289568,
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
["Segnale di Thrall"] = {
1289576,
1289703,
},
["12.0.7 Showdowns - Naigtal - Skiff - Gun - Firing Burst"] = {
1289581,
},
["[DNT] Artifact Channel"] = {
1289582,
},
["Emersione dal Sottosuolo"] = {
1289585,
},
["Tempesta Persistente"] = {
1289589,
1293133,
},
["Soffio e Sangue"] = {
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
["Raccolta Tentacolo Velenoso"] = {
1289634,
},
["Raccolta Barricata di Sfregiovile Melmosa"] = {
1289635,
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
["Possesso Vaso di Cera"] = {
1289663,
},
["Giardino"] = {
1289667,
},
["Ornamento a Perla"] = {
1289685,
},
["Legame del Risveglio"] = {
1289696,
1295196,
1306178,
1312137,
},
["Richiamo Vacuità"] = {
1289700,
},
["[DNT] Empty Soul Spawn"] = {
1289701,
},
["Invio nel Nulla"] = {
1289702,
},
["[DNT] Death Spell"] = {
1289706,
1289708,
1289709,
},
["[DND] Firework - Red - Normal or Triburst"] = {
1289710,
},
["Progenie di Ula'tek"] = {
1289715,
1289770,
},
["[DND] Firework - Blue - Straight or Triburst"] = {
1289719,
},
["Aggiornamento Cambio Fasi e Aure Zona (Creatore Demone)"] = {
1289720,
},
["[DNT] Summon Large Rock Object"] = {
1289721,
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
["Imbracatura della Mamma Orsa da Guerra degli Scorzasecca"] = {
1289737,
1289799,
},
["Presa della Linfa di Ferro"] = {
1289743,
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
["[DNT] Large Rock Interact [4] Player is Carrying"] = {
1289748,
},
["Tiro Bonus Scrigno Fruttuoso"] = {
1289751,
},
["[DNT] Carry-Check Aura"] = {
1289763,
},
["12.0.7 Showdowns - Naigtal - Skiff - End Looping Route"] = {
1289765,
},
["Portale: Crocevia di Tokka"] = {
1289768,
},
["Teletrasporto: Altare delle Zanne"] = {
1289772,
},
["Teletrasporto: Tana di Nalorakk"] = {
1289773,
},
["Teletrasporto: Valle Accecante"] = {
1289776,
},
["Teletrasporto: Pozze della Vita di Rubino"] = {
1289780,
},
["Sembianza Battagliera"] = {
1289789,
1293563,
},
["Amani Endeavor [DNT]"] = {
1289790,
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
["Raccolta Tomo dei Re"] = {
1289826,
1302059,
},
["[DNT] Challenge Multiplier Tracker"] = {
1289827,
},
["[DNT] Small Repeatable Reset"] = {
1289834,
},
["[DNT] Add to medium06"] = {
1289850,
},
["Pira Famelica"] = {
1289855,
1294742,
1305399,
1305421,
1306666,
},
["Furia del Loa"] = {
1289870,
1289874,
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
["Scorta Segreta"] = {
1289883,
1289884,
1289885,
},
["[DNT] Balloon Scale - Periodic"] = {
1289887,
},
["Individuatore Distanza Scorta Segreta"] = {
1289893,
},
["[DNT] Toss Hot Wax"] = {
1289905,
1292677,
},
["Spaccatura"] = {
1289913,
},
["Incubo Eterno"] = {
1289915,
},
["Amani Irrequieto"] = {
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
["Chiamata della Devozione"] = {
1289923,
1289971,
1291558,
},
["Fetore dell'Invocaviticci"] = {
1289925,
1290166,
},
["[DNT] Demonic Language Comprehension"] = {
1289930,
},
["Determinazione Gelida"] = {
1289932,
},
["[DNT] Spilled Wax trigger visual"] = {
1289933,
},
["Cera Appiccicosa"] = {
1289935,
},
["[DNT] Toss Wax Miss Summon"] = {
1289936,
},
["[DNT] Wax Cauldron Active"] = {
1289952,
},
["[DNT] Speak to Quartermaster"] = {
1289956,
},
["Pergamena Accartocciata"] = {
1289960,
},
["Generic: Turn-in Circle, Dark Blue, 3x"] = {
1289961,
},
["Covata Squamainfetta"] = {
1289962,
1289970,
1289974,
1290409,
1301799,
1311061,
1315354,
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
["Anime Perdute"] = {
1289978,
1290272,
1290310,
},
["Ghermitore di Anime"] = {
1289986,
1290071,
1290327,
1290469,
1290627,
1290630,
},
["Lamento di Velen"] = {
1290000,
},
["Cera nel Vaso!"] = {
1290027,
},
["Stretta Necrotica"] = {
1290032,
},
["Globulo Velenoso"] = {
1290033,
},
["Torrente Velenoso"] = {
1290034,
1290179,
1290183,
},
["[DNT] Recording Start"] = {
1290048,
},
["Pozione Scartata"] = {
1290049,
},
["Reliquia Abusata"] = {
1290053,
},
["Fotocamera da Ricognizione"] = {
1290055,
},
["Avviso Fuori Portata"] = {
1290062,
},
["Nuovamente a Portata"] = {
1290064,
},
["Avviso Troppo Vicino"] = {
1290087,
},
["Libertà dello Spirito"] = {
1290093,
},
["Missile della Libertà dello Spirito"] = {
1290094,
},
["[DNT] Pot Pile Visuals"] = {
1290097,
},
["Nuovamente a Portata Ottimale"] = {
1290098,
},
["Vomito Proiettile Serpente"] = {
1290108,
},
["12.1 Ula'tek - LS5 - Name Override for Med'jai [DNT]"] = {
1290112,
},
["Esecuzione di \"SSuona Tutt'e Due\""] = {
1290141,
},
["Suona Tutt'e Due"] = {
1290142,
},
["Muoversi"] = {
1290143,
},
["Cuore Pieno di Musica"] = {
1290148,
1290204,
},
["In Attesa di Thromnil"] = {
1290158,
},
["Aggiornamento Cambio Fase e Interazioni"] = {
1290177,
},
["Start Conversation - Laborer 1"] = {
1290182,
},
["Supremazia di Ula'tek"] = {
1290189,
1290193,
},
["Raggio Evento Algalon"] = {
1290191,
1290309,
1290401,
},
["Climax Raggio Evento Algalon"] = {
1290192,
1290317,
1290402,
},
["Infusione di Tossina"] = {
1290198,
},
["Cosmetic - EmoteWave"] = {
1290200,
},
["Evento Accensione Faro"] = {
1290206,
},
["Grinta del Bocciolo di Viticci"] = {
1290208,
1290216,
1290217,
},
["Evento Climax"] = {
1290210,
},
["[DNT] Increment Soulcoil Rite"] = {
1290219,
},
["[DNT] Jump-Charge-Pull"] = {
1290220,
},
["Espulsione Tossica"] = {
1290224,
},
["[DNT] Candle Pot - Summon"] = {
1290233,
},
["[DNT] Wax Pot Cleanup"] = {
1290234,
},
["Vaso Pieno!"] = {
1290236,
1290247,
},
["[DNT] Major Event - PushLoot"] = {
1290237,
},
["Stoppino nel Vaso!"] = {
1290238,
},
["Cera Troppo Calda!"] = {
1290239,
},
["[DNT] Wick Pickup Visual"] = {
1290243,
},
["Vaso Spieno!"] = {
1290246,
},
["Vaso con Stoppino Caldo!"] = {
1290248,
},
["Vaso Raffreddato!"] = {
1290249,
},
["[DNT] Apply Wick in the Pot"] = {
1290251,
},
["[DNT] Add to Major02"] = {
1290252,
},
["Pelle del Vuoto"] = {
1290254,
},
["[DNT] Major Event Scheduler"] = {
1290255,
},
["12.1 Ulatek -  WQ Complex 28 - Cataloging - Cosmetic - Poison Beam Channel (RRN)"] = {
1290257,
},
["Ricerca tra le Alghe"] = {
1290262,
},
["Qualcosa di Brutto Dentro"] = {
1290266,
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
["Vaso, Non Caldo!"] = {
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
["Veleno Eterno"] = {
1290336,
1290480,
1292348,
1295670,
1303196,
1310470,
1319318,
},
["[DNT] Tick - Swim Idle"] = {
1290340,
},
["[DNT] Energy to 100 (80s)"] = {
1290341,
},
["Raccolta Casa sull'Albero del Giardino Lussureggiante"] = {
1290352,
},
["Spiranimato"] = {
1290358,
1290361,
1290368,
1290369,
1292751,
1292760,
1311760,
1311763,
1311788,
1313728,
},
["Ricerca Cespugli"] = {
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
["Consegna Regalo 02"] = {
1290377,
},
["Tracciatore Fantasma"] = {
1290382,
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
1290391,
1290411,
1290461,
1290465,
},
["Spegnimento Ombra Condensata"] = {
1290397,
},
["Aura Ombra Condensata"] = {
1290399,
},
["[DNT] Imperator Pertinax - Area Trigger - On Player Enter - Ping"] = {
1290404,
},
["Equipaggiamento Bellico della Manaforgia"] = {
1290406,
},
["Uova Esplosive"] = {
1290408,
},
["Carica Aqir"] = {
1290412,
},
["Aria Velenosa"] = {
1290415,
},
["Aiuto di Anduin e Faerin"] = {
1290416,
},
["Serata Nobiliare"] = {
1290417,
},
["Curiosità di Astalor"] = {
1290418,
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
["Egg Proc (DNT)"] = {
1290430,
},
["Collect Loot (DNT)"] = {
1290444,
},
["Sovraccarico Portale"] = {
1290452,
},
["Serpentello Velenoso"] = {
1290453,
1290456,
1290459,
1290521,
1307444,
1311917,
},
["Ricalibrazione Attenta"] = {
1290457,
},
["[DNT] Ger'Lok Cosmetic Idle"] = {
1290467,
},
["[DNT] Cosmetic Corpse"] = {
1290470,
},
["Districamento Filo Stoppino"] = {
1290474,
},
["Follia Eterna"] = {
1290475,
1290486,
1290489,
1290494,
},
["[DNT] Exit Combat Phase"] = {
1290477,
},
["Detonazione dei Viticci"] = {
1290485,
},
["[DNT] Portal - Summon - Voidwalker"] = {
1290488,
},
["[DNT] Countdown Timer"] = {
1290496,
},
["Ascolto Conversazione"] = {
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
["Ammollo Caustico"] = {
1290525,
1290534,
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
["[DNT]Cobra Birth"] = {
1290544,
1290546,
1290547,
},
["[DNT]Cobra Summon"] = {
1290545,
},
["Pioggia Mutagenica"] = {
1290548,
1290549,
1290551,
1290562,
},
["Ruggito Riverberante"] = {
1290552,
1290558,
},
["Scudo del Secondo"] = {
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
["Runa Vantus - Maree"] = {
1290561,
1303164,
1303166,
1303170,
1303171,
},
["Client Scene (DNT)"] = {
1290563,
1290731,
},
["Doppio Morso"] = {
1290570,
1290571,
1299067,
1299068,
},
["Residuo di Ambragomma"] = {
1290572,
},
["Districamento..."] = {
1290580,
},
["Districato!"] = {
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
["Morte Instabile"] = {
1290605,
1290632,
1290649,
1290658,
},
["Tocco della Carne Marcia"] = {
1290606,
1290625,
},
["[DNT] Ride Vehicle - SpawnGroup Only"] = {
1290607,
},
["Follia Brulicante"] = {
1290611,
},
["Pronto per Lavaggio Cuccioli"] = {
1290615,
},
["Fischietto d'Osso di Minzhi"] = {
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
["Materassino per Sonnellino"] = {
1290644,
},
["Misura del Campo d'Occultamento"] = {
1290653,
},
["Bolle di Veleno"] = {
1290655,
1300742,
1300743,
1309887,
1309889,
},
["Etichetta - Fase di Ricerca (con Ritardo)"] = {
1290657,
},
["Evocazione: Creatura Animale"] = {
1290660,
},
["Immersione -> Emersione"] = {
1290661,
},
["[DNT] Remove Agility Course Auras"] = {
1290664,
},
["Sputacovata"] = {
1290666,
1290672,
1290676,
1290723,
1290960,
},
["[DNT] Fake You Guardian Aura - Horde"] = {
1290670,
},
["Legame Misurato"] = {
1290677,
},
["Sibilo Vendicativo"] = {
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
["Invisibilità di Y'mera"] = {
1290707,
},
["Nova della Traslazione"] = {
1290711,
1290740,
1290742,
1290743,
1292793,
1292794,
1294334,
1296021,
1296025,
},
["Nucleo Energetico Instabile"] = {
1290715,
1290718,
1290730,
},
["Strappo Spaziale"] = {
1290720,
1290755,
1290756,
1290757,
1290979,
1293495,
1293496,
1324571,
},
["Inizio Missioni"] = {
1290739,
},
["Portale: Assalto dei Freddolesto"] = {
1290741,
},
["Manto Stigio"] = {
1290744,
},
["<DNT> Play Intro"] = {
1290745,
},
["Arator Combat (DNT)"] = {
1290746,
},
["Detonazione di Megaton"] = {
1290751,
1290775,
1290777,
},
["Halduron Combat (DNT)"] = {
1290752,
1290772,
},
["Apprendimento Raggio!"] = {
1290759,
},
["[DNT] Candlepot Despawn Ping"] = {
1290763,
},
["Dov'è il Portacandele?"] = {
1290764,
},
["Portale: Monte Mugamba"] = {
1290765,
},
["Invisibilità Legame Spezzata"] = {
1290768,
},
["Portale: Vol'dun"] = {
1290769,
},
["Raccolta Vaso di Cera"] = {
1290773,
},
["[DNT] Complete Conversation"] = {
1290776,
},
["[DNT] Void Creature Portal Pointer"] = {
1290781,
1290790,
},
["[DNT] Pot aura cleanup"] = {
1290784,
},
["Presa Gattino"] = {
1290795,
},
["Realizzazione Candele!"] = {
1290796,
},
["Morso Fulminante"] = {
1290797,
1308838,
},
["[DNT] candle making zone trigger visual"] = {
1290799,
},
["Deviazione Arcana"] = {
1290802,
1290806,
1290808,
},
["Nastro della Rovina"] = {
1290804,
1290931,
1291063,
},
["Sintonia Spettrale di Leona"] = {
1290807,
},
["Icore Avvolgente"] = {
1290809,
1290811,
1290814,
1290878,
1292445,
1292619,
},
["[DNT] Controller"] = {
1290813,
1291243,
1292030,
1306492,
1332652,
1332654,
},
["Risveglio della Stirpe"] = {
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
["Preparazione al Volo"] = {
1290874,
},
["[DNT] Spirit Eagle - Maintain"] = {
1290876,
},
["[DNT] Spirit Eagle - Summon"] = {
1290877,
},
["Sintonia Spettrale Ombrale"] = {
1290886,
1290971,
},
["Fato Inesorabile"] = {
1290890,
},
["Freddo Raggelante"] = {
1290892,
1290894,
},
["Gelo Perforante"] = {
1290934,
1295954,
1297952,
1310662,
},
["Increspatura del Sifoide"] = {
1290935,
1290949,
},
["Danza Davanti a Tutti"] = {
1290939,
1309902,
1309904,
},
["Set: Completo dei Draghi di Zaffiro di Varian"] = {
1290952,
},
["Stendardo Illustre del Campione Ombrale"] = {
1290957,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - Hub to Center [DNT]"] = {
1290958,
},
["Espulsione d'Inchiostro"] = {
1290962,
1291021,
1291022,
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
["Gestazione Contorcente"] = {
1290990,
1295201,
1295228,
1302950,
1313756,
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
["Proiezione di Decimus"] = {
1291025,
},
["Manifestazione Pergamena dei Ren'dorei"] = {
1291032,
},
["Imbracatura di Corda della Lince"] = {
1291046,
},
["Annullamento Mutaforma"] = {
1291062,
},
["[DNT] Player Controlling Vehicle"] = {
1291066,
1311992,
},
["[DNT] Player Controlling Lynx"] = {
1291070,
},
["[DNT] Domanaar Boss - Escape"] = {
1291073,
},
["[DNT] Player Inside WMO"] = {
1291074,
},
["Piazzamento Reliquia sull'Altare"] = {
1291079,
},
["Possesso Reliquia: Lama Fiammeggiante"] = {
1291090,
},
["[DNT] Cosmetic Cosmic Missile - Complete Scenario"] = {
1291091,
},
["12.0.5 Event - Prop Hunt - Tagged Hider onSpawn"] = {
1291092,
},
["Ispezione Reliquia"] = {
1291094,
},
["Rilascio Reliquia"] = {
1291095,
},
["[DNT] Buffer"] = {
1291108,
},
["Phase Transition Stage 01 -> Intermission 01"] = {
1291111,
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
["Fixup [DNT]"] = {
1291122,
},
["Spinta al Volatile"] = {
1291123,
},
["Manichino d'Interazione"] = {
1291131,
},
["Anelli Tempestosi"] = {
1291132,
1291133,
1291134,
1292898,
1319391,
1319392,
1319393,
},
["Forziere della Ricerca"] = {
1291155,
},
["Rituale Profano"] = {
1291157,
1291267,
1291491,
1291492,
},
["Sigillare i Boccaporti!"] = {
1291158,
},
["Lancio Zuppa!"] = {
1291159,
1291443,
},
["Bomba in Arrivo!"] = {
1291160,
1291161,
},
["Fire Powerup - Despawn [DNT]"] = {
1291740,
},
["12.1 Ula'tek - Temple Traversal - Eagle Cosmetic Signal Summon - 1. Maintain [DNT]"] = {
1291162,
},
["12.1 Ula'tek - Temple Traversal - Eagle Cosmetic Signal Summon - 2. Summon [DNT]"] = {
1291164,
},
["Segnale Aquile Invisibili"] = {
1291165,
},
["12.1 Ula'tek - Temple Traversal - Flightmaster Phase for Eagles [DNT]"] = {
1291166,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - Hub to East Entrance [DNT]"] = {
1291171,
},
["Ghermitore di Anime - Espulsione"] = {
1291174,
1291178,
},
["Rinforzi Abissali"] = {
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
["Intermezzo: Immersione"] = {
1291260,
},
["Posizionamento Ancora della Particella Oscura"] = {
1291263,
1291428,
},
["Raccolta Reliquia"] = {
1291265,
1291430,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - Center to East Entrance [DNT]"] = {
1291270,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - Center to Hub [DNT]"] = {
1291271,
},
["Possesso Reliquia: Pugnali"] = {
1291272,
},
["Cercasabbie"] = {
1291276,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - East Entrance to Hub [DNT]"] = {
1291279,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - East Entrance to Center [DNT]"] = {
1291288,
},
["Possesso Reliquia Grandascia"] = {
1291307,
},
["Possesso Reliquia: Lancia"] = {
1291314,
},
["Panda Primaverile"] = {
1291315,
},
["[DNT] Hour of Need"] = {
1291332,
},
["Attraverso la Fenditura"] = {
1291336,
1291337,
1291401,
1291402,
1292912,
1297837,
1297841,
1303679,
},
["Fuoco in Buca!"] = {
1291348,
},
["Mantello del Velo di Luce"] = {
1291349,
1296516,
1297319,
1298067,
1300495,
1302114,
1303910,
},
["Volafalena Soltremore"] = {
1291367,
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
["Invocazione Cataclismica"] = {
1291390,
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
["Emergenza Velenosa"] = {
1291397,
1291404,
1307764,
1308122,
1308123,
},
["Carica Serrata"] = {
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
["Raccolta Lama"] = {
1291426,
},
["[DNT] Blood Barrier"] = {
1291439,
},
["Sfogo Tossico"] = {
1291440,
},
["[DNT] Blood Elf Orphan Time Paradox"] = {
1291447,
1293506,
1293509,
},
["[DNT] Blood Elf Orphan Time Paradox 2"] = {
1291450,
},
["Raccolta Pugnali"] = {
1291453,
},
["Nubifragio Acido"] = {
1291454,
1291462,
1291469,
1291470,
1291476,
1292766,
1300504,
1300505,
1300506,
1300507,
1300511,
1300513,
},
["Inferno Vigoroso"] = {
1291457,
},
["Fumi Virulenti"] = {
1291461,
1291467,
},
["[DNT] Find Walkable Pup"] = {
1291486,
},
["Aspetto Cucciolo Clone"] = {
1291487,
},
["[DNT] Agility Course End - Cover"] = {
1291490,
},
["[DNT]Dead Players Check"] = {
1291493,
},
["Urto Abissale"] = {
1291508,
},
["Spore Vili"] = {
1291510,
1291512,
1291513,
1291607,
1291612,
},
["Dinamo Cronale"] = {
1291522,
},
["[DNT] Cancel Walkable Pup Only"] = {
1291528,
},
["Slime Encounter 2 Aura for Shadow Adds"] = {
1291529,
},
["Fermezza Sanguinosa"] = {
1291530,
},
["Slime Encounter 3 Aura for Fire Adds"] = {
1291531,
},
["Nuovo Profumo d'Anima"] = {
1291532,
1291533,
1291541,
1291550,
1297363,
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
["Ruggito Apicale"] = {
1291543,
},
["Collect Full_Layout_Human_Prefab_M01 room"] = {
1291546,
},
["Bile Nociva"] = {
1291555,
1294984,
1295043,
1298880,
1298882,
1298884,
1311673,
},
["Piumaggio Instabile"] = {
1291559,
1291603,
1291604,
1291605,
1291610,
},
["Anima Corrosiva"] = {
1291561,
1301467,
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
["Teletrasporto: Terrazza dei Magistri"] = {
1291578,
1312047,
},
["Fauce Ofidica"] = {
1291580,
1291657,
1303472,
},
["[DNT] Summon BBEG"] = {
1291582,
},
["Alterazione Corrosiva"] = {
1291585,
},
["[DNT] TEST May delete later"] = {
1291592,
},
["Corpse Extender [DNT]"] = {
1291606,
1292033,
},
["Esplosione Serpente"] = {
1291608,
},
["Kill Big Egg - Damage Spell [DNT]"] = {
1291609,
},
["Spora Vile"] = {
1291613,
},
["Ultimo Nascosto!"] = {
1291616,
},
["Spirito Vorticante"] = {
1291619,
1291620,
1291621,
1300239,
1300468,
1309288,
1309541,
},
["Trasporto Reliquiario"] = {
1291623,
1292285,
1292286,
},
["Barriera Temporale"] = {
1291636,
},
["[DNT] Resummon Walkable Pup"] = {
1291639,
},
["Aspetto Veicolo Cucciolo Clone"] = {
1291643,
},
["[DNT] Clone Pup Vehicle - Cover"] = {
1291645,
},
["Rilascio Vaso!"] = {
1291653,
},
["[UNUSE]Catalizzatore della Tempesta"] = {
1291654,
},
["Impostazione Velocità 2.5"] = {
1291655,
},
["Impostazione Velocità 10"] = {
1291656,
},
["Cerchio Verde"] = {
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
["Cucciolo di Ippogrifo Distorto dallo Sha"] = {
1291667,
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
["Sbilanciamento e Stordimento"] = {
1291674,
},
["[DNT] Soul Channel"] = {
1291679,
1291681,
},
["Lega Odiosa"] = {
1291682,
},
["Pietra Rituale del Cacciatore"] = {
1291683,
1295897,
1297382,
},
["[DNT] Blood Elf Orphan Time Paradox 3"] = {
1291684,
},
["Occhio di Serpente a Spirale"] = {
1291687,
1297384,
1297385,
},
["Ammolite Lucidata"] = {
1291690,
1296982,
1301037,
1301039,
},
["Zanna Adornata"] = {
1291691,
1296870,
1296881,
},
["Raduno della Spira"] = {
1291693,
},
["Incantamento Arma - Rito degli Hash'ey"] = {
1291694,
},
["Rimozione Candela!"] = {
1291695,
},
["Chiamata del Signore della Progenie"] = {
1291699,
1291703,
1291707,
1291708,
},
["Echi Malvagi"] = {
1291700,
1310762,
1310764,
},
["Occhio Corrosivo"] = {
1291701,
},
["Squama Corrosiva"] = {
1291702,
},
["Ala Corrosiva"] = {
1291705,
1291863,
},
["[DNT] Arcantina Portal Visuals"] = {
1291713,
},
["Assalto di Icaro"] = {
1291722,
1291765,
1291766,
1291774,
},
["Presa Viperina"] = {
1291723,
1291869,
1291878,
1291899,
1303471,
},
["Nube Mefitica"] = {
1291724,
1292064,
1302009,
1302014,
1302015,
1303470,
},
["Sguardo delle Gorgoni"] = {
1291725,
1292117,
1302040,
1302873,
1303469,
1303487,
1303502,
},
["Morso di Zul'jan"] = {
1291726,
},
["Nutrimento Pescelince"] = {
1291731,
},
["[DNT] Reset Key to Arcantina Cooldown"] = {
1291732,
},
["Scatto Corrotto"] = {
1291733,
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
["Scudo di Radiazione"] = {
1291772,
1291773,
1294857,
},
["Diluvio di Veleno"] = {
1291779,
1291780,
1292032,
},
["Minzhi"] = {
1291781,
},
["Raccolta Scrivania Fluttuante degli Elfi del Vuoto"] = {
1291783,
},
["Return to Location (DNT)"] = {
1291798,
},
["Raccolta Cartapecora Runica"] = {
1291799,
},
["Raccolta Calamaio di Vuoto"] = {
1291804,
},
["Judgment, NPC (DNT)"] = {
1291810,
},
["Farstrider Shot (DNT)"] = {
1291811,
},
["[DNT] PSU Dummy Phase"] = {
1291812,
},
["Campo d'Induzione"] = {
1291815,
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
["Zanna Corrosiva"] = {
1291832,
},
["Ping Minchi [DNT]"] = {
1291835,
},
["Sguardo Corrosivo"] = {
1291861,
},
["Squame Corrosive"] = {
1291862,
},
["Imposizione Purtrescente"] = {
1291865,
1292524,
},
["Tempesta Contaminata"] = {
1291867,
1291868,
},
["Raccolta Candela con Fiammavuota"] = {
1291871,
},
["[DNT] Create Gear"] = {
1291874,
},
["Raccolta Scrivania dello Scriba degli Elfi del Vuoto"] = {
1291875,
},
["Ricettacolo Rituale degli Spiranima"] = {
1291885,
1291894,
1307599,
},
["[DNT] Unlock Challenges"] = {
1291897,
},
["[DNT] Being Sacrificed"] = {
1291910,
1291912,
},
["Filamenti Appiccicosi"] = {
1291911,
1292002,
1292004,
},
["Scarica Fetida"] = {
1291913,
},
["Terra Contaminata"] = {
1291925,
1291926,
1291927,
},
["Assalti Incessanti"] = {
1291929,
1291930,
},
["Contatto Infettivo"] = {
1291931,
},
["[DNT] Workshop Ready Aura"] = {
1291936,
},
["Candela Bloccata!"] = {
1291937,
},
["Tu No Prende Candela!"] = {
1291938,
},
["Completamento Candela!"] = {
1291947,
},
["[DNT] Crafted Candle visual"] = {
1291948,
},
["[DNT] Candle Pull Success ping"] = {
1291956,
},
["Comunicazione"] = {
1291985,
1292496,
1292759,
},
["Filamento Appiccicoso"] = {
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
["Veleno Melmoso"] = {
1292007,
1292010,
1300603,
1300605,
},
["[DNT] Cancel the Cancel Aura"] = {
1292014,
},
["Dardi Vili"] = {
1292018,
1292020,
1292023,
},
["[DNT] Reward Treats - 5"] = {
1292026,
},
["[DNT] Reward Treats - 10"] = {
1292027,
},
["Raccolta Rilevatore"] = {
1292037,
},
["Inventario"] = {
1292038,
1292632,
},
["Posizionamento Faro Telemetrico"] = {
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
["Barriera Legata"] = {
1292051,
1296065,
},
["Slancio Corrosivo"] = {
1292053,
},
["Cuore Corrosivo"] = {
1292056,
},
["Vigore Eroico"] = {
1292058,
},
["Rimozione Inventario"] = {
1292061,
},
["Nucleo Ribollente del Custode"] = {
1292065,
},
["Esca di Veleno"] = {
1292067,
},
["12.0.7 Showdowns - Naigtal - WQ - Simple - 001 - bouncy mushrooms 1"] = {
1292075,
},
["Fiala di Limonata Intrepida"] = {
1292077,
},
["12.0.7 Showdowns - Naigtal - WQ - Simple - 001 - bouncy mushrooms 2"] = {
1292078,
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
["[DNT] Patrol Task Beacon"] = {
1292084,
},
["Resti Irrequieti"] = {
1292085,
},
["[DNT] cancel donation channel"] = {
1292090,
},
["Elementali dell'Acqua"] = {
1292093,
1292094,
1292095,
1292096,
},
["Rope [DNT]"] = {
1292097,
},
["Razzo d'Artificio X-TREMO degli Acquanera"] = {
1292102,
},
["[DNT] Shrine Cosmetic"] = {
1292103,
},
["Lancio del Fungo"] = {
1292104,
1292105,
1292147,
1300378,
},
["Omnium Anamnesis"] = {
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
["Presenza Corrosiva"] = {
1292112,
1292144,
},
["Scintilla dell'Omnium"] = {
1292113,
},
["Coda Corrosiva"] = {
1292114,
},
["Tempesta del Tormento"] = {
1292127,
1292128,
1292129,
1292130,
1292140,
1292141,
1292146,
1292178,
1292424,
1292659,
1292663,
1293125,
1293126,
},
["Soffocato"] = {
1292151,
},
["Hekte Corrosivo"] = {
1292153,
},
["Piumaggio Litico"] = {
1292159,
1292166,
1303467,
},
["Poison Cloud Obstacle - Area Trigger Visual [DNT]"] = {
1292161,
},
["Ritorno Devoto"] = {
1292162,
},
["Grant Kill Credit: Commission Sculpture [DNT]"] = {
1292187,
},
["Onde Caustiche"] = {
1292188,
1292196,
1292209,
1292211,
1292235,
1292403,
1298570,
1298616,
1298685,
1298687,
1303622,
1308459,
1308460,
1308973,
1309070,
1309074,
1310098,
1311801,
1311802,
1311807,
1313945,
1319282,
},
["Pergamene dei Tortolliani"] = {
1292189,
},
["12.0 Max Campaign - Ch 1 - Lightblood - Cosmetic Phase Add"] = {
1292192,
},
["Potere Furente"] = {
1292199,
},
["Colpi Infestanti"] = {
1292202,
1298972,
},
["Ferite Gravi"] = {
1292205,
1298984,
},
["Miasma Sgorgante"] = {
1292207,
},
["12.0.7 Showdowns - Naigtal - Transport Skiff - Portal Route"] = {
1292210,
},
["FX TEST - Wrath of the Shackled - DNT"] = {
1292212,
1292215,
},
["12.0.7 Showdowns - Naigtal - Transport Skiff - Portal Route - Start"] = {
1292216,
},
["Toccato dal Gelo"] = {
1292217,
1293536,
1293538,
},
["Totem del Risveglio"] = {
1292218,
1295150,
},
["Rete Miceliare"] = {
1292221,
},
["Scudi del Vuoto"] = {
1292224,
1293851,
},
["Catene di Gravità"] = {
1292225,
1293565,
1293567,
1293843,
},
["Sacrificio Arcano"] = {
1292227,
1295987,
},
["Pustola Corrosiva"] = {
1292230,
},
["Faucivuote"] = {
1292231,
1293947,
1294004,
},
["Legami Cosmici"] = {
1292232,
1294036,
1294037,
1294039,
1294040,
1294041,
},
["Fungomanzia"] = {
1292238,
},
["Ciclo Uroborico"] = {
1292247,
1292249,
1303468,
},
["Raccolta Globo d'Animum Condensato"] = {
1292255,
},
["[DNT] Relic Interact Blocker"] = {
1292259,
},
["Raccolta Ascia di Shadra'kor"] = {
1292269,
},
["Soffi di Vapore"] = {
1292271,
},
["Orrore Cosmico"] = {
1292272,
1294610,
1294611,
1294643,
},
["Quasar a Spirale"] = {
1292273,
1294681,
1294750,
1294751,
},
["Zolla di Primarfungo"] = {
1292275,
1297754,
1297755,
1297756,
1297757,
1297800,
},
["Sollevamento di Veleno"] = {
1292276,
1292544,
},
["Equilibrio d'Essenza"] = {
1292277,
1297829,
1297831,
},
["Fire Aura - Boss Emote [DNT]"] = {
1292283,
},
["Capsula Galleggiante"] = {
1292288,
},
["Bolla di Residuo"] = {
1292290,
},
["Sacca Senza Fondo di Gebbo"] = {
1292291,
},
["[DNT] Reacting"] = {
1292294,
},
["Conchiglia Davvero Tagliente"] = {
1292299,
1308341,
},
["Totem Fragile di Torga"] = {
1292300,
},
["Acquisizione Lazo del Controllo Mentale"] = {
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
["Eco di Jawae"] = {
1292313,
},
["Fiamma Indomabile"] = {
1292321,
1292322,
1292323,
1292325,
},
["Raccolta Bastone della Veglia dell'Aquila"] = {
1292337,
},
["[DNT] Wake Up"] = {
1292341,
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
["Raccolta Braciere della Fiamma Incustodita"] = {
1292347,
},
["Raccolta Corona delle Sette Pretese"] = {
1292351,
},
["Controllo Mentale Divoratore - Lazo"] = {
1292354,
1292355,
},
["Volafalena Solvampata"] = {
1292356,
},
["Raccolta Ossa del Trovavie"] = {
1292359,
},
["[DNT] Force Cast Tap List"] = {
1292362,
},
["Raccolta Lama del Riflesso di Zan'jali"] = {
1292364,
},
["Tok Tok, Chi Va Là?!?"] = {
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
["Occhi Malvagi"] = {
1292388,
1292752,
1292758,
1292761,
1292764,
1294682,
},
["[DNT] 12.1 Delves - Season 2 - Renown - 01 - Reward Rank 1 - Decor"] = {
1292393,
},
["Controllo Divoratore"] = {
1292408,
},
["Schiuma Tossica"] = {
1292427,
1292454,
1292457,
},
["Corsa della Morte"] = {
1292428,
1292429,
1292430,
1292431,
1292469,
1292529,
1292549,
1292550,
},
["[DNT] Boss Kill"] = {
1292438,
},
["Lancio del Pesce"] = {
1292439,
1292440,
1292470,
1292791,
1292792,
1295817,
1295819,
1295821,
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
["Set: Munizioni del Fromboliere"] = {
1292477,
},
["12.0.7 Showdowns - Naigtal - WQ - Simple - 002 - Ethereal Gun"] = {
1292478,
},
["Pioggia Finissima"] = {
1292480,
1292481,
1292484,
1292485,
},
["Arma da Fuoco"] = {
1292487,
},
["Pesce Disgustoso"] = {
1292490,
1296535,
1296872,
},
["[DNT] Erupt"] = {
1292492,
},
["Rilevatore di Pesce"] = {
1292494,
1295448,
},
["Lancia Antica"] = {
1292500,
1292501,
1292502,
1292504,
1292530,
},
["Viscere Rapprese"] = {
1292505,
1292552,
1306922,
1306925,
},
["Ruggito Vendicativo"] = {
1292507,
},
["Elica del Vuoto"] = {
1292509,
1292510,
1292511,
1292512,
},
["[DNT] Corpse Explosion - Countdown"] = {
1292513,
},
["Aura Scintillante Caotica"] = {
1292516,
},
["[DNT] Vehicle Entrance"] = {
1292520,
},
["[DNT] Create Acid Pool"] = {
1292527,
},
["Slancio Avvizzente"] = {
1292534,
1292537,
},
["Controllo Mucchio di Malefici"] = {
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
["Miasma dell'Alterazione Mentale"] = {
1292557,
},
["[DNT] Player Inside WMO - Corpse Catcher"] = {
1292559,
1292561,
},
["Spore di Naigtal"] = {
1292563,
},
["12.0.7 Showdowns - Naigtal - Skiff - Assault Skiff - Heavy Damage"] = {
1292565,
},
["Freccia dell'Eruzione Sabbiosa"] = {
1292582,
1292585,
1292623,
},
["Interruzione Controllo Mentale"] = {
1292584,
},
["[DNT] Template - Studying"] = {
1292586,
},
["[DNT] Hex Pile Knocked Over"] = {
1292589,
},
["Visuale Oggetto Cosmetico"] = {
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
["Caricamento Inventario"] = {
1292631,
},
["[DNT] Active Participant Check"] = {
1292640,
},
["[DNT] Is Active Participant"] = {
1292641,
},
["Vincolo Sacrificale"] = {
1292643,
},
["Protezione di Med'jai"] = {
1292645,
1292664,
},
["[DNT] Safe Zone"] = {
1292646,
1293535,
1309832,
},
["Pazienza."] = {
1292658,
},
["[DNT] Ping Shrine"] = {
1292660,
},
["Strattone Molto Forte"] = {
1292661,
},
["Teletrasportato!"] = {
1292662,
},
["Spazzata Necrotica"] = {
1292665,
1292666,
},
["[DNT] Heal Nearest Enemy - 2"] = {
1292667,
},
["Spirito di Tok'jara"] = {
1292668,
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
["[DNT] PushLoot + Cancel Participation Aura"] = {
1292676,
1299108,
},
["Teletrasporto Imminente"] = {
1292680,
},
["[DNT] Fear on Death"] = {
1292681,
},
["Fine Spaventosa"] = {
1292682,
},
["Provocatore di Rabbia"] = {
1292689,
},
["Shaja Gives Vial [DNT]"] = {
1292693,
},
["Baraonda Incantata"] = {
1292697,
},
["Propulsione Arcana"] = {
1292703,
},
["Pulsazione delle Professioni"] = {
1292704,
},
["Fiamma Incantata"] = {
1292740,
},
["Generic Blue - Transform Invisible, Uninteractable on Periodic Trigger (DNT)"] = {
1292741,
},
["Spazzata di Gelo"] = {
1292747,
},
["Tossina Schizzante"] = {
1292755,
1292757,
1292767,
1292770,
1292772,
},
["Pozza di Tossina"] = {
1292774,
},
["Influenza Corrompente"] = {
1292776,
},
["Trasformazione di Epu"] = {
1292784,
},
["Trasformazione di Nema"] = {
1292785,
},
["Trasformazione di Gebbo"] = {
1292786,
},
["Epu Sconfitta"] = {
1292787,
},
["Gebbo Sconfitto"] = {
1292789,
},
["Nema Sconfitto"] = {
1292790,
},
["Fiamma Glaciale"] = {
1292795,
},
["Fiamme Inquietanti"] = {
1292796,
},
["[DNT] 12.0.7 Event - Prop Hunt - Tutorial - Seeker"] = {
1292801,
},
["[DNT] Destroy Crab Tomalley"] = {
1292802,
},
["Benedizione di Shaja"] = {
1292803,
1302381,
},
["[DNT] Sky is Falling - 2"] = {
1292808,
},
["Cielo Caduto"] = {
1292809,
},
["Scarica di Ghiaccio Immersiva"] = {
1292816,
1292818,
1292826,
},
["[DNT] Sky is Falling - 1"] = {
1292819,
},
["[DNT] Sky is Falling - Aura"] = {
1292821,
},
["Guscio Antiveleno"] = {
1292822,
1292846,
},
["Sospeso"] = {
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
["Vortice della Fenditura"] = {
1292831,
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
["Bolas Appesantite"] = {
1292841,
1293095,
1293417,
1293419,
},
["Tossina Gelida"] = {
1292842,
1292843,
1292844,
},
["Posizionamento Ancora Focalizzante"] = {
1292845,
},
["Schioccatrappola Seghettata"] = {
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
["Evocazione: Alaspirito"] = {
1292852,
},
["Zanne Cristalline"] = {
1292853,
1292870,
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
["Connessione Ancora Focalizzante"] = {
1292860,
},
["[DNT] Rift Vortex - 2"] = {
1292861,
},
["[DNT] Rift Vortex - Aura"] = {
1292862,
},
["Caduta Spirituale"] = {
1292863,
1305692,
},
["Ectorallentato"] = {
1292867,
},
["Spirito Instabile"] = {
1292869,
},
["Connessione Ancorata"] = {
1292872,
1292877,
1292878,
1293037,
},
["12.0.7 Showdowns - Naigtal - Skiff - Assault Skiff - Camera Scene - Waiting to Launch"] = {
1292873,
},
["Impantanato"] = {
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
["Passaggio Ancorato"] = {
1292888,
},
["Trivella Bruciante"] = {
1292889,
1292890,
1293004,
},
["Controllo Veleno"] = {
1292892,
},
["Trappole per l'Anima"] = {
1292905,
1293042,
1293104,
},
["Krolusk Sciamanti"] = {
1292990,
},
["Sabbie Brulicanti"] = {
1292992,
1292993,
},
["Contratto Negoziabile"] = {
1292996,
},
["[DNT] Jump Back 4 yd"] = {
1293009,
},
["[DNT] Summon Decoy"] = {
1293016,
},
["Rivelazione del Vuoto"] = {
1293017,
},
["Pioggia Sssacrificale di Ula'tek"] = {
1293018,
1293322,
},
["Divoratore Sotto Controllo"] = {
1293019,
},
["Trappola di Cadaveri"] = {
1293025,
},
["Corpse Trap - Visual"] = {
1293026,
},
["Malefiportato"] = {
1293029,
},
["[DNT] Decoy You"] = {
1293032,
},
["Diluvio del Tormento"] = {
1293043,
1293191,
},
["[DNT] Corpse Trap - 1"] = {
1293047,
1293081,
},
["Bufera Serpentina"] = {
1293048,
1296887,
1296895,
1296897,
1296899,
},
["Spirito della Ribellione"] = {
1293052,
1293053,
1293055,
},
["Bomba Accelerante"] = {
1293054,
1293056,
1293060,
1293094,
1293099,
1293116,
},
["Anima Redenta"] = {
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
["Veggenza del Vuoto"] = {
1293066,
},
["[DNT] Channeling Wax Cauldron"] = {
1293086,
},
["Capsula di Residuo"] = {
1293097,
},
["Attivazione Trappole per l'Anima"] = {
1293114,
},
["Trasporto Lama del Riflesso di Zan'jali"] = {
1293120,
},
["Saltazione"] = {
1293122,
},
["Serpente a Sonagli Letale"] = {
1293123,
1298559,
1298726,
1298727,
1304527,
},
["[DNT] Clear Voidspire"] = {
1293124,
1294168,
1295592,
},
["Invocazione Tempestosa della Serpe"] = {
1293131,
1310396,
1310402,
},
["Fiala di Sangue"] = {
1293135,
1293138,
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
["12.0.7 Week 4 Timer Widget (DNT)"] = {
1293152,
},
["Soffusione Velenosa"] = {
1293170,
},
["Anima - Dissolvenza"] = {
1293186,
},
["Globi di Vilfuoco"] = {
1293187,
},
["[DNT] Push Out Visual"] = {
1293192,
},
["Trasporto Ascia di Shadra'kor"] = {
1293193,
},
["Trasporto Bastone della Veglia dell'Aquila"] = {
1293195,
},
["Legami del Risveglio"] = {
1293197,
1298715,
},
["Trasporto Braciere della Fiamma Incustodita"] = {
1293200,
},
["Trasporto Ossa del Trovavie"] = {
1293201,
},
["Trasporto Corona delle Sette Pretese"] = {
1293202,
},
["Caduta Lontana"] = {
1293203,
1293205,
},
["Profondità Ghermitrici"] = {
1293212,
1293214,
1300470,
1300508,
},
["Smantellamento Protezione Magica"] = {
1293215,
1293364,
1293367,
},
["Globi di Ula'tek"] = {
1293216,
},
["Vortice del Rapimento"] = {
1293217,
1293219,
1293220,
1293226,
1293328,
},
["Combinazione Ingredienti"] = {
1293231,
},
["[DNT] Kill Credit - Destroy Ethereal Tools"] = {
1293234,
},
["[DNT] Destroy Harvester Machine"] = {
1293237,
},
["Raffica Divorante"] = {
1293243,
},
["Ondata d'Angoscia"] = {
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
1293289,
1293291,
},
["12.1 Delves - TwilightsBlade01 - V04 - Boss: Ping"] = {
1293246,
},
["[DNT] Ula'tek Wind Serpents"] = {
1293272,
},
["Efflusso Rigenerativo"] = {
1293274,
1293280,
},
["[DNT] Candle Yank Warning"] = {
1293279,
},
["[DNT] Bonus Event Eligible Aura"] = {
1293290,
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
1295770,
},
["Neve Veloce"] = {
1293335,
},
["Esperimento Vile"] = {
1293338,
1293339,
1293391,
1299685,
},
["Rappresaglia Irrequieta"] = {
1293343,
},
["Contagio Residuo"] = {
1293344,
},
["Perforavuoto"] = {
1293348,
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
["Autouccisione Istantanea - Veleno"] = {
1293365,
},
["Vigore del Veleno"] = {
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
["Dentro Casa"] = {
1293382,
},
["[DNT] Visibility Booster"] = {
1293384,
},
["Trasferimento di Veleno"] = {
1293408,
},
["Override Display (DNT)"] = {
1293413,
},
["(DNT) Override"] = {
1293416,
},
["Rituale d'Evoluzione"] = {
1293420,
},
["[DNT] Evolution Ritual"] = {
1293428,
1316719,
1316721,
},
["Al Timone!"] = {
1293430,
},
["Evocazione: Tokka"] = {
1293431,
},
["Passo Impossibile"] = {
1293434,
1293452,
1319700,
},
["[DNT] Port to Cave"] = {
1293435,
1293436,
},
["Palla di Fuoco Contaminata"] = {
1293437,
},
["[DNT] Port to Transit Hub"] = {
1293438,
1293439,
},
["Balz'atath"] = {
1293456,
},
["Razzia del Carnefice"] = {
1293457,
},
["Rendere Omaggio"] = {
1293465,
1300043,
1300054,
},
["Calcio d'Inizio"] = {
1293466,
1293469,
},
["Dono dall'Aldilà"] = {
1293468,
},
["Compagnia di Thaze'ala"] = {
1293470,
1300158,
},
["Evocazione: Thaze'ala"] = {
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
["Infusione d'Essenza degli Hal'hadar"] = {
1293498,
},
["Ka'bubb"] = {
1293499,
1293503,
1293504,
},
["[DNT] Fused Vitality"] = {
1293502,
},
["Frattura Mistica"] = {
1293511,
},
["Raffica Caotica"] = {
1293519,
1293520,
1293528,
1293529,
},
["Arcane Beam Generic - [DNT]"] = {
1293531,
},
["Processione"] = {
1293533,
},
["Protezione dell'Oratore delle Fiamme"] = {
1293534,
},
["Calcio alla Pallateschio"] = {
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
["Spazzata Entropica"] = {
1293550,
1293551,
},
["Oscurità Traboccante"] = {
1293564,
},
["[DNT] Spawn Event"] = {
1293570,
},
["[DNT] Standing In Fishing Spot"] = {
1293572,
},
["Attivatore Marchio della Morte"] = {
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
["Raccolta Canoa Rinforzata di Codatinta"] = {
1293587,
1293590,
},
["[DNT] Abyss Angler - Reward - Scaling"] = {
1293593,
},
["[DNT] Ride Aura"] = {
1293596,
},
["Illuminazione Lancio Demolitore"] = {
1293603,
},
["Illuminazione Lancio Frantumante"] = {
1293610,
},
["Energia Sfrenata"] = {
1293612,
1293616,
},
["Espulsione Oscurità"] = {
1293614,
},
["[DNT] Fel Grub Spawn Aura"] = {
1293622,
},
["[DNT] Murloc Wave Normal"] = {
1293626,
},
["[DNT] Murloc Wave World"] = {
1293678,
},
["[DNT] Kill Credit: Find Hatchling"] = {
1293679,
},
["Raccolta Stoppino"] = {
1293680,
},
["[DNT] Freed Candle Channel"] = {
1293683,
},
["[DNT] Floating Candle Visuals"] = {
1293684,
},
["False Apparenze"] = {
1293691,
1293707,
},
["12.1 Delves - TwilightsBlade01 - V04 - Bottomless Pit: Change State"] = {
1293702,
},
["[DNT] Void Stone"] = {
1293703,
},
["Immunità a Rotazione"] = {
1293713,
1293715,
1293716,
1293717,
1293721,
1293723,
1293725,
},
["Ancora di Salvezza"] = {
1293731,
1293759,
},
["[DNT] Lifeline Connection"] = {
1293732,
},
["[DNT] Test Sound Massive - Large Stone"] = {
1293739,
},
["Ecco Un'Altra Storia"] = {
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
["Culla Velenosa"] = {
1293746,
},
["[DNT] Test Sound Massive - Medium Stone"] = {
1293747,
},
["[DNT] Test Sound Massive - Short Stone"] = {
1293748,
},
["Riflusso Vile"] = {
1293749,
1294293,
1294599,
1294605,
1302964,
1302966,
},
["[DNT] Test Sound Massive - Scifi Rattle - Large"] = {
1293750,
},
["[DNT] Test Sound Massive - Scifi Rattle - Medium"] = {
1293751,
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
["[DNT] Test Sound Massive - Medium Wood"] = {
1293774,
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
["Riparazione Scialuppa"] = {
1293797,
},
["Tossina del Vuoto"] = {
1293824,
1294983,
1295046,
},
["[DNT] Remove Lifeline Connection"] = {
1293832,
},
["Uovo Cullato dal Veleno"] = {
1293835,
},
["[DNT] Death World"] = {
1293837,
},
["Marciume Strisciante"] = {
1293839,
},
["Protetto dalla Vita"] = {
1293840,
},
["[DNT] Life Shielded Area Trigger"] = {
1293841,
},
["Rabbia Languida"] = {
1293863,
},
["Canoa Malridotta"] = {
1293869,
1294083,
},
["Lancio Larva"] = {
1293873,
},
["Pozza del Potenziamento"] = {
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
["Lancia da Guardia dello Spezzamagie"] = {
1293894,
},
["Modalità"] = {
1293896,
},
["Spinta Scelta Personaggio"] = {
1293897,
},
["Livello del Mondo - Eroico"] = {
1293898,
1295714,
},
["Livello del Mondo - Mitico"] = {
1293899,
1295715,
},
["12.1 Delves - Fungarians03 - V04 - Taxi: T3 Patrol A"] = {
1293903,
},
["Gemello Generato dal Veleno"] = {
1293910,
1293911,
1293925,
1294000,
},
["[DNT] Summon Canoe"] = {
1293912,
1294108,
1294113,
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
["Creazione Emetico di Dezi"] = {
1293933,
1293936,
},
["Acqua Purificatrice di Shaja"] = {
1293937,
},
["Epurazione Veleno"] = {
1293939,
1308203,
},
["Ricompensa Enigma"] = {
1293943,
},
["Balance Points Mini-Game 07 - Kill Credit to Player Only [DNT]"] = {
1293944,
},
["Aggiunta Veleno a Sinistra"] = {
1293951,
},
["Aggiunta Veleno al Centro"] = {
1293952,
},
["Aggiunta Veleno a Destra"] = {
1293953,
},
["Onda d'Urto Decimante"] = {
1293960,
},
["Convocazione del Vuoto"] = {
1293961,
1293963,
1293964,
},
["Cascata Avvizzente"] = {
1293974,
1293975,
1293976,
1293977,
},
["Tossina Sperimentale"] = {
1293983,
1293985,
1294197,
},
["[DNT] Candle Shutdown Ping"] = {
1293984,
},
["Furia di Ula'tek"] = {
1293992,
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
["Morti Rituali"] = {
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
["[DNT] Item Create"] = {
1294042,
},
["NPC Juggle Torch (Juggling) - until canceled"] = {
1294044,
},
["Esplosione del Processore Fungino"] = {
1294049,
},
["Onde del Lamento"] = {
1294050,
1294394,
1294467,
1294469,
},
["[DNT] Empowerment Tether - Summon"] = {
1294052,
},
["Passo Spirituale"] = {
1294059,
1294101,
1294123,
},
["Forziere dello Sha"] = {
1294060,
},
["[DNT] Sky is Falling - Delay"] = {
1294061,
},
["Sfogo Spirituale"] = {
1294062,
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
["Protezione dal Veleno"] = {
1294093,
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
["Baraat l'Infallibile"] = {
1294103,
},
["Draghetto del Nexus"] = {
1294114,
},
["Granchietto Strillaspine"] = {
1294115,
},
["Emetic Administered - Medic La'una Vomits [DNT]"] = {
1294118,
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
["[DNT] Brazier Aura 5 Count"] = {
1294139,
},
["Granchio Imperatore"] = {
1294141,
},
["[DNT] Brazier Aura 10 Count"] = {
1294142,
},
["Cucciolo del Kun-Lai"] = {
1294162,
},
["Sobering Elixir 02 - Kill Credit to Player Only [DNT]"] = {
1294166,
},
["Elisir Risanante"] = {
1294170,
},
["Alchimia Dimenticata"] = {
1294172,
},
["Rimozione Ragnatela"] = {
1294176,
},
["Salva d'Immolazione"] = {
1294179,
1294201,
1294202,
1294291,
1294345,
},
["[DNT] Brazier Aura Trigger"] = {
1294181,
},
["[DNT] Naigtal Fungal Spores VFX"] = {
1294193,
},
["Salva d'Immolazione Bruciante"] = {
1294205,
},
["Scintilla delle Maree"] = {
1294209,
1305974,
},
["Serpi Volanti"] = {
1294214,
1294215,
},
["Esorcismo della Corruzione"] = {
1294216,
},
["[DNT] Ghostly"] = {
1294224,
1310097,
},
["[DNT] Ghostly Slime Puddle"] = {
1294227,
},
["Sangue di Sszorak"] = {
1294235,
},
["Rabbia di Sszorak"] = {
1294237,
},
["Mistura di Vashnik"] = {
1294244,
1294250,
1294251,
},
["Spinta degli Alaspirito"] = {
1294245,
1305697,
},
["[DNT] Nascent Objectives Passed"] = {
1294249,
},
["[DNT] Exit Stairs Attained"] = {
1294257,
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
["Talismano della Guida dell'Anima"] = {
1294286,
1294287,
},
["Canalizzazione Cura Cosmetica"] = {
1294294,
},
["Bile di Sangue"] = {
1294296,
1294298,
1294304,
1294306,
1294318,
1294320,
1295951,
},
["[DNT] Collect Full_Layout_BloodElf_Prefab_S02 Room"] = {
1294317,
},
["Granulo della Ricerca Omniale"] = {
1294322,
},
["Innesto di Midollo Chirale"] = {
1294323,
1316938,
},
["[DNT]Arcane Rift Visual"] = {
1294325,
},
["Oculus del Cercatore d'Impulsi"] = {
1294326,
1296971,
},
["Fischietto d'Osso Ofidico"] = {
1294327,
1296883,
1296888,
1296890,
1306743,
1306744,
},
["Veleno Laceraspirito"] = {
1294328,
1297051,
1297099,
1297103,
1297145,
},
["Effige del Fedele di Ula'tek"] = {
1294329,
},
["Trasfusione Tossifera"] = {
1294333,
1296737,
1296742,
},
["[DNT]Void Infusion"] = {
1294337,
},
["Bile Annerita"] = {
1294346,
1294355,
1294359,
1294553,
1294555,
1295949,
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
["Attiva/Disattiva Punteggi"] = {
1294424,
},
["Spruzzo Settico"] = {
1294432,
1305637,
1305641,
1306129,
1306232,
1306235,
},
["Distruzione Piattaforma Centrale"] = {
1294433,
1294434,
1300532,
1301513,
1307268,
1307521,
1312399,
1312411,
},
["Attacco al Vaso!"] = {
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
["Tempesta di Spore"] = {
1294464,
},
["[DNT] Vehicle Exit Spell"] = {
1294473,
},
["Fledgling Corpseburster 01 - Summon [DNT]"] = {
1294474,
},
["Ordine di Epidemia"] = {
1294478,
1294480,
1300330,
},
["Tracciatore Corruzione Contenuta"] = {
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
["Erbe Medicinali"] = {
1294511,
},
["DNT 12.0.5 Event - Prop Hunt - Seeking - Ability - 2 - Dispel Magic - NEW TEST Impact"] = {
1294521,
1294627,
},
["[DNT] Kill Automaton"] = {
1294522,
},
["[PH] Spirit Vission"] = {
1294532,
},
["Potenziamento Fiammeggiante"] = {
1294539,
1294540,
1294542,
1294547,
},
["Rinascita Spirito"] = {
1294556,
1294558,
1294559,
1294560,
},
["Sibilo Penetrante"] = {
1294557,
},
["Creazione Pergamena Curativa"] = {
1294564,
},
["Tiri Paralizzanti"] = {
1294567,
1294568,
1294569,
1294570,
1307269,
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
["Cavitazione della Realtà"] = {
1294612,
},
["Ula'viscere"] = {
1294614,
},
["Mostruosità Indicibile"] = {
1294616,
},
["Rovina Travolgente"] = {
1294618,
1294621,
1294623,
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
["Annientamento Incombente"] = {
1294639,
1294641,
},
["[DNT]Arcane Rift"] = {
1294647,
},
["Scavastelle del Sacerdote del Vuoto"] = {
1294648,
},
["Ondata Velenosa"] = {
1294654,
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
["Corazza Nulla Fatuoforgiata"] = {
1294663,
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
["Vipera Squamainfetta"] = {
1294685,
1294686,
1294687,
1305907,
1306349,
1313154,
},
["Aura Manichino"] = {
1294691,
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
["Morbo Cadaverico"] = {
1294729,
1296439,
1296453,
1307939,
},
["Hal'hadar in Trappola"] = {
1294733,
},
["Creatura in Trappola"] = {
1294734,
},
["Personaggio in Trappola"] = {
1294735,
},
["Schierabile"] = {
1294741,
},
["Vento Inflessibile del Re"] = {
1294744,
1294745,
1295275,
},
["Maledizione della Ferita"] = {
1294746,
1294747,
1294941,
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
["Infuso di Veleno"] = {
1294756,
},
["Frenesia Venefica"] = {
1294762,
1294764,
},
["Condor delle Maleterre"] = {
1294767,
},
["Generic: Interact"] = {
1294772,
},
["Sciame Rombante"] = {
1294775,
},
["[DNT]Warlock Visual"] = {
1294781,
},
["12.1 Delves - Mixed01 - V04 - Book: Interact, Horizontal"] = {
1294783,
},
["Pietrificazione Cristallina"] = {
1294784,
1294805,
1294807,
1294821,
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
["Gas Venefico"] = {
1294797,
},
["Spore Concentrate"] = {
1294801,
},
["12.0.7 Showdowns - Naigtal - Skiff - Enter Phase DISABLED"] = {
1294814,
},
["Skiff Rider Aura - Gun / Repair"] = {
1294817,
},
["Contusione Profanata"] = {
1294824,
1294827,
1294834,
1294854,
},
["Purificazione Veleno"] = {
1294829,
1296183,
1296329,
1296336,
},
["Detonazione Profanata"] = {
1294836,
},
["Bolla della Trappola di Stasi"] = {
1294842,
},
["Zanne Corrosive"] = {
1294845,
},
["Echi Angosciati"] = {
1294846,
},
["Evocazione: Mutagenitore Minaccioso"] = {
1294847,
},
["Sonaglio"] = {
1294849,
1294859,
1294876,
1294920,
},
["Artiglio Frigido"] = {
1294850,
1294851,
1294852,
},
["Invocazione del Mutagenitore Minaccioso"] = {
1294853,
},
["Provocazione Umiliante"] = {
1294855,
1295117,
},
["Onda d'Urto Galattica"] = {
1294858,
1294951,
},
["Urlo Riverberante"] = {
1294861,
},
["Egg Kill Credit [DNT]"] = {
1294863,
},
["Cosmetic - Small Squish [DNT]"] = {
1294865,
},
["Maree Incessanti"] = {
1294867,
1294869,
1295086,
},
["Terra Vilsfregiata"] = {
1294868,
1294870,
},
["Tartaruga da Guerra"] = {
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
["[DNT] TEST - Quest Reward Treasure"] = {
1294879,
},
["Creazione Pergamena Curativa, Secondo Tentativo"] = {
1294885,
},
["Risveglio del Crepuscolo"] = {
1294886,
},
["Skiff Rider Aura - Bomb"] = {
1294891,
},
["Temple Collapse Cosmetic"] = {
1294899,
1294906,
1294919,
},
["Eradicatore d'Infestazione di Ruma"] = {
1294901,
1295253,
},
["Angoscia Arcana"] = {
1294902,
},
["Lanciatori di Gusci di Fuoco"] = {
1294904,
1294908,
1295182,
},
["Prestanza Impareggiabile"] = {
1294905,
},
["Macerie Collassanti"] = {
1294923,
},
["Foraggio Abbondante"] = {
1294926,
1297381,
},
["Fiamma Serpeggiante"] = {
1294933,
1295395,
1295700,
},
["Replica Impareggiabile"] = {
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
["Bombardamento di Conchiglie"] = {
1294953,
1294955,
1300349,
},
["[DNT] Ping Target"] = {
1294956,
},
["Azta'rec Spawn [DNT]"] = {
1294959,
},
["12.1 Delves - TwilightsBlade01 - V04 - T3 Taxi: Anim Replace"] = {
1294960,
},
["Annientamento della Tartaruga"] = {
1294962,
1294974,
},
["Estinzione dell'Anima"] = {
1294963,
1294981,
1295045,
},
["Kill Credit x30 (DNT)"] = {
1294970,
},
["Ora del Bagno"] = {
1294985,
},
["Arsenale Rivendicato"] = {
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
["[DNT]RP Fel Channel Fel Guard"] = {
1295007,
},
["Grafica Esplosione Batteria Arcana"] = {
1295018,
},
["Salva di Sferzate del Vuoto"] = {
1295019,
},
["Fardello Oneroso"] = {
1295024,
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
["Turbinio Virulento"] = {
1295055,
1295072,
1295073,
1295076,
},
["Rituale Ancorato"] = {
1295056,
},
["Consapevolezza Mareale"] = {
1295057,
},
["Pietra Marina dell'Invocatrice dell'Onda"] = {
1295058,
},
["Cristallo Agitato"] = {
1295061,
},
["[DNT] Summon Battery"] = {
1295075,
},
["Tossicità Crescente"] = {
1295077,
},
["Infezione Esplosiva"] = {
1295082,
1295166,
1295173,
1295174,
1298815,
1299949,
},
["Infezione Prosciugante"] = {
1295083,
1295214,
1295224,
1295231,
1295244,
1295380,
1295382,
1295584,
1298816,
1299941,
},
["Volo Fungino"] = {
1295087,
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
["Saliva Concentrata"] = {
1295099,
1295107,
},
["Gemelli"] = {
1295102,
1308193,
1308513,
},
["[DNT] Halduron Shoots Bow - Missile"] = {
1295108,
},
["Dardo Coagulato"] = {
1295113,
1295115,
},
["Anticamera Meridionale"] = {
1295118,
},
["Ripristino Essenza"] = {
1295134,
1295164,
},
["Scudo di Massa"] = {
1295136,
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
["Bagliore Lucente"] = {
1295147,
},
["Esplorazione Dimenticata"] = {
1295151,
},
["[DNT] Break Targeting + Uninteractible"] = {
1295154,
},
["Fendente d'Artiglio"] = {
1295158,
},
["[DNT] Library Hallway"] = {
1295160,
},
["Prey Ghostly Cosmetic"] = {
1295172,
},
["Controllo Spiriti"] = {
1295177,
1295178,
1295180,
},
["Fiala Vile di Veleno Instabile"] = {
1295179,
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
["Armatura di Stoffa"] = {
1295205,
},
["Ping Injured Soldiers [DNT]"] = {
1295206,
},
["Esplosione Caustica"] = {
1295209,
},
["Raccolta Sedia da Riposo Marina"] = {
1295210,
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
["Zanna della Malignità Ombrale"] = {
1295219,
},
["Armature di Cuoio"] = {
1295220,
},
["Armature di Maglia"] = {
1295221,
},
["Armatura a Piastre"] = {
1295222,
},
["Bendaggio Etereo"] = {
1295239,
},
["[DNT] Teleport to Siege"] = {
1295241,
},
["Vapore Iniettato di Gelo"] = {
1295248,
1295333,
1295564,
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
["Vapore del Famelico del Vuoto"] = {
1295256,
1295336,
1295575,
},
["Vapore di Spore Fungine"] = {
1295262,
1295335,
},
["Ricettacolo del Risveglio"] = {
1295263,
1297630,
1297631,
1297632,
1306060,
1313131,
},
["Neutralizzazione del Veleno"] = {
1295265,
},
["Vapore Spezza-Legame"] = {
1295266,
1295332,
1295536,
1295552,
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
["Escape Rope [DNT]"] = {
1295291,
1310526,
},
["Corda per Fuga"] = {
1295292,
1295294,
1310528,
1310529,
},
["Proiettore della Barriera di Mana"] = {
1295295,
1295337,
},
["Amplificatore di Onda d'Urto"] = {
1295296,
1295338,
},
["Piuma di Alaspirito"] = {
1295297,
},
["Pallateschio"] = {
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
["Resistenza!"] = {
1295310,
},
["Palla Irregolare"] = {
1295317,
1295320,
},
["[DNT]Pull-In Orb Immunity Aura"] = {
1295319,
},
["Paraguscio del Primo Ufficiale"] = {
1295323,
1295328,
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
["Stritolamento di Spora"] = {
1295372,
},
["Stridio Pestilenziale"] = {
1295388,
},
["[DNT] Spore Eject"] = {
1295391,
},
["[DNT] Exit Spore"] = {
1295394,
},
["Sbudellamento Settico"] = {
1295396,
},
["Frenesia Territoriale"] = {
1295399,
},
["Pinzata Definitiva!"] = {
1295402,
},
["Istinto Anormale"] = {
1295403,
},
["Ciprinodonte Maculato"] = {
1295404,
1295412,
},
["Tlhapi Tossico"] = {
1295405,
1295413,
},
["Cannide di Ula'tek"] = {
1295406,
1295414,
},
["Pescemelma Solforoso"] = {
1295407,
1295415,
},
["Divorastelle a Spirale"] = {
1295408,
1295416,
},
["Guizzante Sporco"] = {
1295409,
1295417,
},
["Pesce Palla Inquinato"] = {
1295410,
1295418,
},
["Sciamamorbo"] = {
1295411,
1295419,
},
["Isola Serpeggiante"] = {
1295420,
},
["Pesca di Veleno"] = {
1295421,
1306775,
},
["Pesca nel Tempio"] = {
1295422,
1306779,
},
["Bancoingordo Torrenziale"] = {
1295423,
},
["Stella Marina Dorata"] = {
1295424,
1295425,
},
["[DNT] Summon Wick"] = {
1295438,
},
["Trasmissione a Ingranaggi V2"] = {
1295443,
},
["Vilsangue Resiliente"] = {
1295444,
1295445,
},
["Veleno Klaxxide"] = {
1295446,
},
["Pungitore Klaxxide Gelato"] = {
1295447,
},
["Presenza Malevola"] = {
1295449,
1295450,
},
["Schiacciamento Infernale"] = {
1295452,
1295453,
1295454,
1295455,
},
["Trasporto di Mezza Estate"] = {
1295458,
1296289,
},
["Sollevazione Galattica"] = {
1295460,
1295468,
},
["[DNT] Where Do I Go"] = {
1295461,
},
["Residuo Galattico"] = {
1295465,
},
["Teletrasporto: Savane"] = {
1295466,
1297706,
},
["Accelerante del Vuoto"] = {
1295475,
1295476,
1295477,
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
["Gabbia del Vuoto"] = {
1295496,
1303942,
},
["Rivestimento di Poltiglia"] = {
1295513,
1300169,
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
["[DNT] Void Corruption Aura"] = {
1295547,
},
["Rancore Rosso Sangue di Vashnik"] = {
1295553,
},
["Prova Scudo del Cuore"] = {
1295557,
},
["Set Safe Loc"] = {
1295562,
1303210,
},
["Scavo di Radice Avvizzita"] = {
1295573,
},
["Concentrazione di Ula'tek"] = {
1295582,
},
["Eco Angosciata"] = {
1295585,
1295586,
1301407,
1301500,
},
["[DNT] No Take Candle! [OLD VERSION]"] = {
1295587,
},
["Propulsione a Razzo"] = {
1295593,
1295594,
},
["Intagliatore del Vuoto"] = {
1295599,
},
["Bombardamento Nebuloso"] = {
1295602,
1295642,
1295645,
1295646,
1295648,
1295652,
},
["Fibbia"] = {
1295604,
1295605,
1295607,
},
["Colpo Strisciante"] = {
1295610,
1295619,
1295635,
},
["Esplorazione del Labirinto Attiva"] = {
1295616,
},
["Ferocia di Sszorak"] = {
1295617,
1307356,
},
["Caduta del Vespro"] = {
1295618,
1295624,
1295627,
},
["Completamento Stanze del Labirinto"] = {
1295620,
},
["Perla del Giubilo"] = {
1295623,
},
["Calore 2"] = {
1295625,
},
["Passo della Distorsione"] = {
1295631,
1295634,
1295637,
},
["Idolo del Nexus Ululante"] = {
1295643,
},
["Sfregiatore Aqir"] = {
1295644,
},
["Marchio Velenoso"] = {
1295647,
},
["Burrasca di Rinforzo"] = {
1295649,
},
["Maschera Antifungina"] = {
1295660,
1295686,
},
["Incantamenti Confortante"] = {
1295662,
},
["Alarazzia degli Aqir"] = {
1295663,
},
["Zanna Oscura"] = {
1295673,
},
["Freccia Rampino"] = {
1295677,
},
["[DNT] Pot Retaliate"] = {
1295680,
},
["Portale di Azta'rec"] = {
1295693,
},
["Testata Aggressiva"] = {
1295699,
},
["Pozza Nociva"] = {
1295702,
},
["Grande Entrata di Azta'rec"] = {
1295708,
},
["Informazioni Codificate"] = {
1295709,
},
["Violazione Console"] = {
1295712,
},
["5 Minuti di Risucchio"] = {
1295726,
},
["Non Codardo"] = {
1295729,
},
["[DNT] Screen Effect - Legion"] = {
1295746,
},
["[DNT] Screen Effect - Scourge"] = {
1295747,
},
["Assalto Entropico"] = {
1295748,
},
["Attraversamento Distesa"] = {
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
["Sferzata Abissale"] = {
1295773,
1295781,
1295785,
},
["[DNT] Screen Effect - Titans"] = {
1295774,
},
["Antiveleno Sovrannaturale"] = {
1295775,
1305846,
1305921,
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
["12.1 Delves - TwilightsBlade02 - V04 - Relic B: Spawn"] = {
1295786,
},
["Apparizione Orrori"] = {
1295788,
1295789,
},
["Lancia di Veleno"] = {
1295790,
1295799,
1295800,
},
["Ondata Pestilenziale"] = {
1295796,
1295798,
1306875,
1312427,
},
["Dono Uroborico"] = {
1295803,
},
["Impatto della Lancia di Veleno"] = {
1295804,
},
["Fiamme Zampillanti"] = {
1295806,
},
["Tecnologia Traslocata"] = {
1295810,
},
["[DNT] Earthen Hammer Work"] = {
1295813,
},
["Finale di Pirro"] = {
1295814,
},
["Sguardo nell'Incubo"] = {
1295822,
},
["Fazione delle Tempeste"] = {
1295827,
},
["Sfera di Sperimentazione"] = {
1295828,
},
["Viticcio Elastico a Molla"] = {
1295830,
},
["Ghiandola Traboccante di Vexhul"] = {
1295832,
1295833,
1306785,
},
["[DNT] Desaturation"] = {
1295839,
1297634,
1303914,
1309620,
},
["[DNT] Vine Knockback"] = {
1295847,
1295849,
},
["[DNT] Vine Knockdown"] = {
1295850,
},
["Gas Soporifero"] = {
1295851,
1295877,
},
["Liberazione Viticcio a Molla"] = {
1295853,
},
["Schegge Tagliuzzanti"] = {
1295854,
1295858,
1310616,
},
["Torpore di Spore"] = {
1295855,
},
["Raccolta Gazebo di Tiki Marino"] = {
1295867,
},
["Presa Viticcio a Molla"] = {
1295871,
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
["Raffica di Fuocogelo"] = {
1295886,
1295891,
1295893,
1295895,
1295935,
1295945,
1295948,
1295985,
},
["Ping Hungry Soldiers [DNT]"] = {
1295890,
},
["[DNT]Despawn time"] = {
1295894,
},
["Missiva Incantata del Magistro"] = {
1295896,
1303933,
1309638,
},
["Rituale Versatile"] = {
1295898,
},
["Rituale Critico"] = {
1295899,
},
["Rituale Celere"] = {
1295900,
},
["Rituale Magistrale"] = {
1295901,
},
["Mappa Stellare Proiettata"] = {
1295915,
1300236,
1303893,
},
["Multiguardia di Tokka"] = {
1295922,
1305149,
1305857,
},
["Dardo Prismatico"] = {
1295923,
1295924,
1295939,
1295944,
1295946,
},
["Bagliore di Lindormi"] = {
1295927,
1295986,
},
["[DNT] Lindormi's Glow - Disable"] = {
1295932,
1295959,
},
["Elementale del Veleno"] = {
1295938,
},
["Dardo Prismatico!"] = {
1295942,
},
["12.1 Delves - DevouringHost01 - V04 - T1: Missile"] = {
1295943,
},
["Esplosione Elementale"] = {
1295952,
1309818,
},
["Nube di Tossine"] = {
1295955,
1295995,
1309108,
1314563,
},
["12.1 Delves - DevouringHost01 - V04 - Slime: Spawn"] = {
1295956,
},
["[DNT] Lindormi's Glow - Enable"] = {
1295957,
},
["Aquila Spettrale Rapida"] = {
1295958,
},
["[DNT] Pick Up Goober"] = {
1295982,
},
["Muori Per Me"] = {
1295991,
1298270,
},
["Teletrasporto: Tempesta del Vuoto"] = {
1295992,
1295993,
1297765,
1297766,
},
["Comando Tossico"] = {
1295996,
},
["12.0 - Housing - Jukebox - Play Song from Criteria"] = {
1295999,
1296038,
},
["Ordine alla Bestia"] = {
1296000,
},
["Missile di Spore"] = {
1296007,
1296008,
},
["Capibarriera"] = {
1296032,
},
["Riproduzione \"Leggende di Azeroth"] = {
1296033,
1296060,
},
["Maledizione degli Aqir"] = {
1296034,
1296548,
1296549,
1296669,
1296903,
1296910,
1297366,
1312692,
},
["Spegnimento Musicofono"] = {
1296044,
1296074,
},
["Conduzione Infusa"] = {
1296045,
1296052,
},
["Barriera Temporanea"] = {
1296064,
},
["Armamento Detonatore a Distanza"] = {
1296075,
},
["[DNT] Holy Hands"] = {
1296077,
1296078,
1302369,
},
["[DNT] Holy Arcane Hands"] = {
1296079,
},
["Riproduzione \"La Legione Infuocata"] = {
1296080,
1296081,
},
["Traslocazione Telemetrica"] = {
1296082,
},
["Protocollo di Salva"] = {
1296085,
1296086,
1296088,
},
["Nucleo del Vuoto Malfunzionante"] = {
1296087,
},
["Riproduzione \"L'Ira del Re dei Lich"] = {
1296090,
1296091,
},
["Riproduzione \"La Devastazione"] = {
1296096,
1296097,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: NE Stair, Periodic"] = {
1296098,
},
["Riproduzione \"Cuore di Pandaria"] = {
1296100,
1296101,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: NE Stair, Summon"] = {
1296102,
},
["Riproduzione \"Mondi assediati"] = {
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
["Riproduzione \"Angelico"] = {
1296122,
1296123,
},
["Riproduzione \"Fantasma"] = {
1296125,
1296126,
},
["Piazzamento Detonatore a Distanza"] = {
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
["Forza Equipaggiamento Lancia degli Amani"] = {
1296142,
},
["Battle-Ready Amani Name Override [DNT]"] = {
1296144,
},
["Illusione: Spiraveleno"] = {
1296158,
},
["Attivazione Detonatori"] = {
1296194,
1297375,
},
["Ferite Tossiche"] = {
1296203,
},
["Trasformazione Scelta"] = {
1296204,
},
["Orgoglio del Soldato"] = {
1296209,
},
["Scatto Necrotico"] = {
1296213,
1296229,
1296230,
1296385,
1296387,
1296392,
1296436,
},
["Recupero Risorssse"] = {
1296216,
1298220,
1298221,
1298223,
1298226,
1307801,
1309522,
},
["[DNT]Physical Cone RP Impact"] = {
1296218,
},
["Ruggito Fetido"] = {
1296219,
},
["[DNT]Nature Cone RP Impact"] = {
1296224,
},
["Intensificazione Implacabile"] = {
1296227,
1296228,
},
["Protezione della Vista Ombrale"] = {
1296231,
},
["[DNT] Throw Umbral Attuning Shard"] = {
1296232,
},
["Trasferimento Dati"] = {
1296233,
},
["[DNT] Kill Credit Unused"] = {
1296234,
},
["Sorpresa Esplosiva"] = {
1296235,
1296245,
1296249,
1297625,
},
["Assegnazioni"] = {
1296236,
},
["Elusione e Tempismo"] = {
1296237,
},
["Identificazione dei Consumabili"] = {
1296239,
},
["Salute, Barriera e Cure"] = {
1296240,
},
["Energia e Focus"] = {
1296241,
},
["Rinforzi Nemici"] = {
1296242,
},
["Difese ed Elusione dei Danni"] = {
1296246,
},
["Badile Frantumante"] = {
1296251,
1296252,
},
["Evocazione: Uova"] = {
1296281,
},
["[DNT] Tortollan Collectible Visual"] = {
1296287,
},
["Teletrasporto: Regni Orientali"] = {
1296288,
1297353,
},
["Evocazione: Protocollo di Protezione degli Hal'hadar"] = {
1296292,
},
["(DNT) Showdowns"] = {
1296293,
},
["Protocollo di Protezione degli Hal'hadar"] = {
1296294,
1296750,
1296755,
},
["Falciata Mefitica"] = {
1296301,
1302723,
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
["Artigli Corrosivi"] = {
1296310,
1297062,
1305891,
1305998,
},
["Libro di Ombrovincolo"] = {
1296315,
},
["Pilone di Cura"] = {
1296319,
1297058,
},
["Veleno Desquamante"] = {
1296335,
1296342,
1296343,
},
["Sfogo Infestato"] = {
1296352,
1296355,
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
["Preparazione all'Evacuazione"] = {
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
["Salma Eruttante"] = {
1296391,
},
["Lancia da Affondo"] = {
1296395,
1296411,
1296414,
1296417,
},
["12.0.7 Showdowns - Naigtal - Mushroom - Unlock - Kill Credit - Naigtal Spore"] = {
1296397,
},
["UNUSED 12.0.7 Showdowns - Naigtal - Event - Floating Shrooms - unlock - level 1"] = {
1296399,
},
["[DNT]Cancel Cast Down Targeting Aura"] = {
1296406,
},
["Poltiglia Desquamante"] = {
1296413,
1296415,
1296440,
1299149,
},
["Piatto di Pesce Palla"] = {
1296418,
},
["Spiedini Agrodolci"] = {
1296419,
},
["Anima Disfata"] = {
1296420,
},
["UNUSED 12.0.7 Showdowns - Naigtal - Event - Floating Shrooms - unlock - Grapple - level 1 (and 2)"] = {
1296421,
},
["Spruzzo di Veleno di Ersatz"] = {
1296429,
},
["Distruzione di Kith'ix"] = {
1296435,
1296437,
1296438,
},
["Mucchio di Malefici"] = {
1296441,
1296444,
},
["[DNT] Observation"] = {
1296442,
},
["Praticamente Maiale"] = {
1296449,
},
["Proteina Vegetale"] = {
1296450,
},
["Fungo del Mistero"] = {
1296454,
1296457,
1296517,
},
["Fissazione Irrequieta"] = {
1296458,
1296459,
},
["Angoscia di Astalor"] = {
1296460,
1296463,
1296470,
1308082,
},
["[DNT] Kill Credit: Hatch Single Egg"] = {
1296464,
},
["[DNT] Ritual Pole Destroyed"] = {
1296465,
},
["Grumo di Veleno Neutralizzato"] = {
1296471,
1296472,
},
["Marchio di Astalor"] = {
1296474,
},
["Rapidità Misteriosa"] = {
1296480,
},
["Precisione Misteriosa"] = {
1296485,
},
["Tossina Misteriosa"] = {
1296486,
},
["Torpore Misterioso"] = {
1296487,
},
["Salma Risorta"] = {
1296490,
},
["Potenziamento Rubanima"] = {
1296492,
1296552,
1296570,
1296587,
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
["Protezione Roboante"] = {
1296518,
1296519,
},
["Zampata Congelata"] = {
1296520,
},
["Distretto degli Alloggi"] = {
1296528,
1319119,
1319120,
},
["Portale: Nexus"] = {
1296530,
},
["Raccolta Musitron 6000"] = {
1296531,
},
["Acque Burrascose"] = {
1296538,
1296540,
},
["Sparizione Cloni delle Uova"] = {
1296547,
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
["12.1 Delves - Fungarians03 - V04 - Altar: Periodic > Random Missile"] = {
1296595,
},
["[DNT] Scenario Setup"] = {
1296600,
1297089,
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
["12.1 Delves - Fungarians03 - V04 - Altar: Missile, Random"] = {
1296623,
},
["Ritmo Sostenuto"] = {
1296624,
1297033,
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
["Hunter Survival 12.1 Class Set 4pc"] = {
1296636,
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
1297063,
1297087,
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
["[DNT] Add Gold"] = {
1296668,
1296685,
1296703,
1296707,
1296711,
1296712,
1296725,
},
["Cinghiale della Fioritura di Luce Malvagio"] = {
1296670,
1296672,
},
["Baluardo del Capitano"] = {
1296671,
},
["[DNT] Stage 01 Summoner"] = {
1296678,
},
["Evocazione: Risucchiatore Arcano"] = {
1296679,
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
["Fede in Ula'tek"] = {
1296714,
},
["Scopa da Strega Autunnale"] = {
1296724,
},
["Trappole Sanguinarie"] = {
1296727,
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
["Chiarolegno Rovente"] = {
1296735,
},
["Negazione Potenza"] = {
1296743,
1296745,
},
["Conto alla Rovescia!"] = {
1296744,
},
["[DNT] Stage 01 Summoner - 3. Override Name & Item Drop"] = {
1296746,
},
["Segatronchi Blu Contante"] = {
1296756,
},
["[DNT] Max Player Level"] = {
1296757,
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
["Canalizzatore di Chiarolegno Lucidato"] = {
1296874,
},
["Scoppio di Luce Rovente"] = {
1296876,
1296979,
},
["Protoveleno Mutevole"] = {
1296878,
1296880,
1296882,
1297011,
},
["Scatto di Zanne"] = {
1296884,
},
["Ombre Eteree"] = {
1296889,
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
["Potere Cumulativo"] = {
1296930,
},
["Furia dei Morti"] = {
1296934,
},
["Controllore Climatico dei Sacraonda"] = {
1296939,
},
["Nuvoloso"] = {
1296941,
},
["Freccia Radiosa"] = {
1296960,
1300187,
},
["Eruzione di Protoveleno"] = {
1296962,
1297052,
},
["Perforazione Ombrale"] = {
1296963,
},
["Fessura del Vuoto"] = {
1296966,
1296967,
},
["occhio"] = {
1296968,
},
["Comando di Mor'zahi"] = {
1296975,
1297022,
1297024,
},
["Dilatazione"] = {
1296976,
},
["Protoveleno"] = {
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
["Egida Distorta"] = {
1296997,
},
["[DNT] In-Phase Ch1 Q03"] = {
1296999,
},
["Assalto a Serpentina"] = {
1297016,
},
["Mal Equipaggiato!"] = {
1297020,
},
["Eruzione Velenosa Purificata"] = {
1297021,
1297215,
},
["Applicazione Traslocatore"] = {
1297023,
},
["Affamato!"] = {
1297032,
},
["Light - Transform Invisible, Uninteractable on Periodic Trigger (DNT)"] = {
1297039,
},
["[DNT] End Cutscene - Update Zone Auras and Phase Shift"] = {
1297040,
},
["Segnalatore Manuale del Velo di Luce"] = {
1297041,
},
["Torcia dell'Ombra Accesa"] = {
1297043,
},
["Torcia Oscura Accesa"] = {
1297044,
},
["Vapore Curativo"] = {
1297050,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Spell Visual, Hovering Orb"] = {
1297057,
},
["Dissoluzione Nova della Traslazione"] = {
1297059,
},
["Raccolta Candeliere della Spiranima"] = {
1297066,
},
["Raccolta Calderone di Ula'tek"] = {
1297069,
},
["[DNT]Arena Trigger Visual"] = {
1297072,
},
["Stretta Avvizzente"] = {
1297091,
},
["Serpentello Corrosivo"] = {
1297094,
},
["Zannavenefica Instabile"] = {
1297098,
},
["Contusione Gravitazionale"] = {
1297108,
1297112,
1297116,
1297117,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Missile Impact"] = {
1297113,
},
["Anime degli Amani"] = {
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
["Cate Test Damage"] = {
1297214,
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
["Tamburo di Guerra"] = {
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
["Espulsione di Veleno"] = {
1297313,
1297314,
},
["Preda: Tormenti"] = {
1297318,
1311952,
},
["Veleno di Ula'tek"] = {
1297336,
},
["Scarica Mistica"] = {
1297344,
1297345,
1297346,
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
["[DNT] 12.0.7 Showdowns - Ch1 Q03 - Final - Kill Credit"] = {
1297383,
},
["Occhio Versatile"] = {
1297386,
},
["Occhio Critico"] = {
1297387,
},
["Occhio Celere"] = {
1297388,
},
["Occhio Magistrale"] = {
1297389,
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
["[DNT] Midsummer Fire"] = {
1297409,
},
["Al Massacro"] = {
1297414,
1298343,
1298344,
1299540,
1299592,
1301227,
},
["Maximus Gelidus"] = {
1297417,
},
["Silento"] = {
1297418,
},
["Percorso Aereo - Punta della Fondazione"] = {
1297419,
},
["Percorso Aereo - Sponde Brezza Aguzza"] = {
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
["Divoratore Torturato"] = {
1297427,
},
["Sleepy Time (DNT)"] = {
1297438,
},
["Riflessione Arcana"] = {
1297440,
},
["In Founders Point (DNT)"] = {
1297444,
1297452,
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
["Protezione Stellare"] = {
1297521,
},
["P0LV3"] = {
1297523,
1297585,
1297638,
1297641,
1297642,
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
["[DNT] Spell Override - Infuse with Void"] = {
1297592,
},
["[DNT] Cancel Override - Infuse With Void (JTL)"] = {
1297593,
},
["[DNT] Dummy Cast"] = {
1297595,
},
["Botta d'Acqua"] = {
1297602,
},
["Santuario dell'Abbondanza"] = {
1297609,
1297610,
},
["Disfatta Ritardata"] = {
1297618,
},
["Lama di Veleno"] = {
1297620,
},
["Colpo Singolo"] = {
1297621,
},
["Batosta di Veleno"] = {
1297622,
1298894,
},
["Trama d'Anima"] = {
1297633,
1303916,
1309624,
},
["Gemma dell'Anima Annerita"] = {
1297635,
},
["[DNT] Climb Ladder override"] = {
1297640,
},
["Educazione sulle Scale"] = {
1297643,
},
["Difesa Unita"] = {
1297644,
1297645,
1297646,
1300175,
},
["M3LMY"] = {
1297647,
},
["Diffusione Fiamme"] = {
1297650,
1314061,
},
["Rito degli Hash'ey"] = {
1297651,
1297652,
1297654,
},
["Rito di Jan'alai"] = {
1297655,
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
["Rito di Halazzi"] = {
1297663,
},
["Rito di Akil'zon"] = {
1297664,
},
["Rito di Nalorakk"] = {
1297665,
},
["[DNT]Mirror Image Despawn Visual - ML"] = {
1297668,
},
["Affondo Punitivo"] = {
1297675,
1297677,
},
["Vigore Punitivo"] = {
1297676,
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
["[DNT]Cosmetic Fel Explosion"] = {
1297687,
1297688,
},
["Brezza Curativa"] = {
1297696,
},
["Rifornimenti Marci"] = {
1297698,
1297699,
},
["Suolo Marcio"] = {
1297700,
1297701,
},
["Guardiano Prismatico del Cacciatore di Prede"] = {
1297702,
},
["Spezzavarchi del Cacciatore di Prede"] = {
1297704,
},
["Virulenza"] = {
1297707,
1299899,
1300089,
1312189,
},
["Legagemma Miasmatico"] = {
1297709,
1309820,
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
["Ombre Occultanti"] = {
1297724,
1298968,
},
["Fato Amplificato"] = {
1297728,
},
["[DNT] Vibes Control"] = {
1297736,
},
["Immagini Arcane"] = {
1297741,
},
["12.1 Delves - Fungarians03 - V04 - Vignette Condition: Surface Aura"] = {
1297747,
},
["12.1 Delves - Fungarians03 - V04 - Vignette Condition: Underground Aura, D"] = {
1297750,
},
["Cuore Vorace di Ula'tek"] = {
1297760,
1297761,
},
["Berserk Bestiale"] = {
1297763,
},
["Totem dell'Ondata di Cura"] = {
1297764,
},
["[DNT] Abundance - Area Trigger"] = {
1297768,
},
["Abbondanza - Missile"] = {
1297770,
},
["[DNT] Abundance - Area Trigger Visual"] = {
1297771,
},
["Risveglio Guardiano dell'Anima"] = {
1297772,
},
["Perforazione Improvvisa"] = {
1297779,
1297780,
1297781,
},
["ABBONDANZA GLORIOSA!"] = {
1297788,
1299207,
},
["Risonanza degli Spiranima"] = {
1297789,
1297949,
1297950,
1298033,
1298061,
1298062,
1298063,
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
["Conoscenza Gancio"] = {
1297804,
},
["[DNT]Shield Visual"] = {
1297805,
},
["Calderone delle Frangicuore Vivente"] = {
1297808,
},
["Strana Forma di Dundun"] = {
1297815,
1297821,
},
["Immunità Protezione Famiglio"] = {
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
["Distruzione dell'Uovo"] = {
1297850,
},
["Tiro del Gancio del Velo di Luce"] = {
1297853,
1302777,
},
["[DNT] Interact Blocker"] = {
1297855,
},
["Scoppio Boa di Spore"] = {
1297857,
},
["Scoppio Boa di Spore Possibile"] = {
1297858,
},
["Disorientato dal Vuoto"] = {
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
["Abbondantemente Fruttuoso"] = {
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
["Fonte della Furia Venefica"] = {
1297908,
1297911,
},
["Sanguinamento Mortale"] = {
1297918,
},
["[DNT] Beach ball visual"] = {
1297927,
},
["Appetitoso"] = {
1297936,
},
["Sazia"] = {
1297945,
},
["Atterraggio Leggero"] = {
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
["Tossina di Rospo Esplosiva"] = {
1298001,
1305904,
1305906,
1306740,
},
["Play Conversation then launch scenario [DNT]"] = {
1298002,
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
["Veleno di Cuorgelo"] = {
1298011,
1298137,
1305912,
1305914,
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
["Tossina di Spora Ectoplasmica"] = {
1298052,
1298149,
1305920,
1305924,
},
["Evocazione: Scorribot 8002"] = {
1298053,
1298054,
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
["Jan'thrazet, la Zanna Spiritica"] = {
1298085,
1305366,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Periodic > Missile Targeting Aura"] = {
1298086,
},
["Trasporto Legno da Barricata degli Amani"] = {
1298088,
},
["Prova Distruzione Piattaforma Principale"] = {
1298096,
},
["Cercatori Putridi"] = {
1298097,
1298102,
1298104,
},
["[DNT] Generic Timer (30 sec)"] = {
1298098,
},
["Arruolamento nella Ciurma del Primo Ufficiale Nema"] = {
1298099,
},
["[DNT] Generic Timer Expired"] = {
1298100,
},
["Salute 10%"] = {
1298115,
},
["Kill Credit x1 (DNT)"] = {
1298129,
},
["[DNT] Generic Timer (3 mins)"] = {
1298136,
},
["Sovrintendenti d'Élite"] = {
1298148,
},
["Presenza d'Élite - Legione di Stellanera"] = {
1298150,
},
["Presenza d'Élite - Calcadistorsione"] = {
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
["Flauto dell'Araldo Vincolasquama"] = {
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
["Ritorno Torbido"] = {
1298228,
1313303,
},
["Missioni Mondiali di Val"] = {
1298232,
},
["Missioni Mondiali di Naigtal"] = {
1298233,
},
["[DNT] Quest Complete: World Boss Heroic - Val"] = {
1298234,
},
["[DNT] Quest Complete: World Boss Heroic - Naigtal"] = {
1298235,
},
["Presenza"] = {
1298244,
},
["Comando Glaciale"] = {
1298248,
},
["Comando Penetrante"] = {
1298249,
},
["Spirale Gelida"] = {
1298250,
1298251,
},
["Sciò"] = {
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
["Squarcio Ammorbato"] = {
1298293,
1307279,
1307285,
1307292,
1307295,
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
["Duplice Morso"] = {
1298361,
1301065,
},
["Profanazione dell'Altare Serpeggiante"] = {
1298381,
1298391,
1298393,
1298397,
1298399,
1298449,
1298452,
1298453,
1298594,
1298686,
1298690,
1298693,
1298701,
1298767,
1300893,
},
["Lettura della Tavoletta degli Amani"] = {
1298382,
1303897,
},
["Tossina Corrotta"] = {
1298395,
1298795,
},
["Baluardo del Protettore"] = {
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
["Vittoria Corrosiva"] = {
1298432,
1298433,
},
["Grifalco Dipinto del Festival del Sole"] = {
1298439,
},
["Set: Totem della Fiamma del Festival del Sole"] = {
1298441,
},
["Eruzione di Mojo"] = {
1298444,
1298577,
1298635,
1298637,
1300479,
1300480,
1300491,
1301288,
1301294,
1301303,
1301554,
},
["[DNT] Reset Appetizing Stacks"] = {
1298447,
},
["Rimbalzo 2"] = {
1298524,
},
["[DNT] Beach ball charge 2"] = {
1298525,
},
["Barca Respingente"] = {
1298526,
},
["Raccolta Simulacro dell'Omnium dei Solealto"] = {
1298527,
},
["[DNT] Beach Bird Spin"] = {
1298530,
},
["[DNT] Generic Timer (10 sec)"] = {
1298532,
},
["Bottini Rari"] = {
1298538,
1298540,
1298542,
},
["Oggetti Depredati"] = {
1298543,
},
["[DNT] Quest Complete: Treasure"] = {
1298545,
},
["Ira di Nalorakk"] = {
1298547,
1298548,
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
["[DNT] Void Boss Marker"] = {
1298573,
1298947,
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
["Folata Tossica"] = {
1298590,
1298592,
1298595,
},
["Destroy Shaja's Vial [DNT]"] = {
1298596,
},
["Soffio Biforcuto"] = {
1298603,
1298609,
1298610,
1302038,
},
["Loh e Lento"] = {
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
["Ordine dell'Hash'ey"] = {
1298647,
1298656,
},
["Dezi's Emetic Created - Push Loot [DNT]"] = {
1298652,
},
["Teletrasporto: Naigtal"] = {
1298653,
1298655,
},
["Teletrasporto: Val"] = {
1298657,
1298658,
},
["Emetico di Dezi"] = {
1298659,
},
["Raffica d'Asce"] = {
1298668,
1298669,
1298670,
1298762,
1298765,
},
["Idrassalto"] = {
1298675,
1298677,
1298683,
},
["Fardello Residuo"] = {
1298696,
1298697,
1298698,
1305993,
1306152,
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
["Morsa Gelida Digestiva"] = {
1298763,
1298764,
},
["Salvezza Tetra"] = {
1298779,
},
["[DNT] Dive splash"] = {
1298787,
},
["Spazzata Scagliante"] = {
1298789,
},
["Pergamena del Teletrasporto di Ruma"] = {
1298793,
1299297,
},
["Riposizionamento Code di Difensore"] = {
1298804,
},
["Frangianime Corroso"] = {
1298808,
},
["Carica della Falange"] = {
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
["Eruzione Corrotta"] = {
1298859,
1298860,
},
["Benedizione di Tok'jara"] = {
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
["Contusioni Brutali"] = {
1298900,
1298901,
},
["Prova della Maestria"] = {
1298902,
},
["Costrizione a Uscire"] = {
1298904,
},
["[DNT] Delete Item"] = {
1298918,
},
["Cannone Girevole"] = {
1298926,
},
["Sonaglio Sincronico"] = {
1298931,
1298935,
},
["12.1 Delves - HexTrolls01 - V04 - Intro NPC: Talk to Me + Area Trigger"] = {
1298937,
},
["Dundunato"] = {
1298943,
1299019,
},
["Rabbioso"] = {
1298948,
},
["Falce Caudale"] = {
1298949,
},
["Dundunamento"] = {
1298950,
},
["Artigliere 195"] = {
1298954,
},
["Mascherata"] = {
1298957,
},
["Convincimento di Rommath"] = {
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
["Runa del Passo Salterino"] = {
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
["Protocolli Induriti"] = {
1298989,
},
["Collare con Innesto d'Ombra Ricondizionato"] = {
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
["Supporto per Trofeo del Cacciatore di Prede"] = {
1299034,
},
["A Lui Ci Penso Io Leggendario: Azta'rec"] = {
1299041,
1299681,
},
["Baluardo di Ula'tek"] = {
1299043,
},
["Raccolta Pepe"] = {
1299046,
},
["Rantolo di Morte"] = {
1299053,
1299080,
},
["Getto ad Arco"] = {
1299073,
1299074,
},
["Schianto Caotico"] = {
1299077,
1299078,
1299079,
},
["Pugno Arcano"] = {
1299087,
},
["Zannavenefica Vivace"] = {
1299089,
},
["Cosmetico - CavalcaturaSpeciale (con Bersaglio)"] = {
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
["Balzo Feroce"] = {
1299125,
1299133,
},
["Seamless Test (DNT)"] = {
1299126,
1299131,
},
["Raccolta Stanza Granaio Autunnale delle Marche Occidentali"] = {
1299150,
},
["Raccolta Stanza Granaio Primaverile delle Marche Occidentali"] = {
1299151,
},
["12.1 Delves - HexTrolls01 - V04 - Rune Chest: Targeting"] = {
1299152,
},
["Veleno Sincronizzato"] = {
1299154,
1299155,
1299189,
1299998,
1299999,
},
["Bersaglio di Fiamma Purificatrice"] = {
1299183,
1299198,
1299229,
1299231,
},
["Sferzata Venefica"] = {
1299188,
},
["Mente Frammentata"] = {
1299190,
1299191,
1299192,
},
["Uccidi per Me!"] = {
1299193,
1299217,
},
["Schianto del Serpente a Sonagli"] = {
1299206,
},
["Decorazione di Pepe"] = {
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
["Tifone Furente"] = {
1299234,
1299240,
1299244,
},
["Presenza Indomabile"] = {
1299251,
1299252,
},
["[DNT] Abundance - Impact Only"] = {
1299253,
},
["Abbondanza - Ritorno Missile"] = {
1299254,
},
["Serp'zali"] = {
1299255,
},
["[DNT] Ritual Barrier Visual"] = {
1299263,
},
["Raccolta Stanza Cucina di Roccavento"] = {
1299265,
},
["Ghigliottina Cupa"] = {
1299266,
1299267,
1299296,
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
["Esecuzione Tetra"] = {
1299301,
},
["Visuale Q2"] = {
1299304,
},
["Quest Completion Clone Event Spell - Ruma's Satchel Teleport VFX [DNT]"] = {
1299305,
},
["Scarica di Colpi Arcana"] = {
1299307,
1299308,
1299309,
1299310,
},
["Vetrina di Mezza Estate"] = {
1299311,
1299912,
1299928,
},
["[DNT] Cleansing Progress in Scenario"] = {
1299312,
},
["Visualizzazione Porte Lancia"] = {
1299319,
},
["12.1 Delves - HexTrolls01 - V04 - Intro NPC: End Second Taxi"] = {
1299320,
},
["12.1 Delves - HexTrolls01 - V04 - Venom Vapor/Gauntlet: Firenado"] = {
1299324,
},
["Posizionamento Palla"] = {
1299336,
},
["Calcio alla Palla"] = {
1299338,
},
["Insegna dell'Alleanza Temporanea"] = {
1299384,
},
["Insegna dell'Orda Temporanea"] = {
1299385,
},
["Evocazione: Tesoro Abbondante"] = {
1299386,
1299387,
1299388,
},
["Zanna del Cobra"] = {
1299389,
},
["Trasporto Verga"] = {
1299394,
},
["Sussurro Mortale"] = {
1299401,
},
["Ondata Astrale"] = {
1299406,
},
["Fendente del Cobra"] = {
1299409,
},
["[DNT] Val - Impotus - Post-Questline Title Change"] = {
1299412,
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
["Riparazione Protezione"] = {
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
["Legame Vincolato al Reticolo"] = {
1299457,
1299458,
1299543,
},
["Contatore Ombrello"] = {
1299459,
},
["Effluvio Corrosivo"] = {
1299462,
1299463,
1303373,
},
["Angoscia Necrotica"] = {
1299466,
1299467,
},
["Controllo Fase"] = {
1299471,
},
["Rigenerazione Salute Boss tra Fasi"] = {
1299472,
},
["Fase Boss Zero Salute"] = {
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
["Modificatori Creature"] = {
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
["Frantumassalto"] = {
1299493,
1299494,
1299495,
},
["Dominio della Materia Oscura"] = {
1299496,
1299497,
1299498,
},
["Simulacro dell'Omnium dei Solealto"] = {
1299503,
1300727,
},
["Arsenale: Armamenti dei Forgialuce"] = {
1299505,
},
["Giudizio Antico"] = {
1299506,
},
["Fungalino"] = {
1299508,
},
["Segnalatore del Focolare del Velo di Luce"] = {
1299513,
1299514,
},
["Segnalatore di Richiamo del Velo di Luce"] = {
1299515,
1299516,
1299517,
1300188,
1300189,
},
["Leggirune del Velo di Luce"] = {
1299518,
},
["Matrice di Veggenza del Tecnomante"] = {
1299519,
},
["Essenza di Jan'alai"] = {
1299523,
},
["Cuore Velenoso"] = {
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
["Sottomoneta Abbondante"] = {
1299537,
},
["Armatura di Ghiaccio"] = {
1299546,
},
["ESP Compagno Abbondante"] = {
1299553,
},
["Decorazione Abbondante"] = {
1299554,
},
["Rifornimenti Abbondanti"] = {
1299555,
},
["Assalto della Distorsione"] = {
1299567,
1299568,
},
["Versamento Vitale"] = {
1299572,
},
["Terra e Acque Maledette"] = {
1299580,
},
["Assalti di Fase"] = {
1299593,
},
["[DNT] Kite Ping"] = {
1299599,
},
["Messaggio"] = {
1299603,
1299649,
1299652,
1299653,
1299654,
1299655,
},
["Veleni Ristagnanti"] = {
1299617,
1299618,
1299619,
},
["Raccolta Console Forgialuce del Gran Ingegnere"] = {
1299662,
},
["Raccolta Spezzassedio dei Forgialuce Disattivato"] = {
1299665,
},
["Invocazione"] = {
1299673,
1299722,
},
["Abbeveratoio"] = {
1299690,
},
["Rilascio Spirito Amani"] = {
1299704,
1299706,
1299708,
1299709,
1299712,
1299747,
1299748,
},
["Raccolta Candela da Adorazione degli Amani"] = {
1299718,
},
["Raccolta Candele Rituali degli Amani"] = {
1299720,
},
["Simulatore di Decodifica Dati"] = {
1299723,
},
["Ondata di Cura Superiore"] = {
1299745,
},
["Maledizione Spiranima"] = {
1299750,
1300238,
1303159,
1310021,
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
["Incubazione Tossica"] = {
1299757,
1299758,
1299759,
1299760,
1299761,
1299762,
1299763,
1299919,
1300011,
1311646,
1314845,
1314846,
},
["Dono della Madre"] = {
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
["Teletrasporto: Ritorno dal Pegno Maledetto"] = {
1299774,
},
["Nubi Tossiche"] = {
1299777,
},
["Devastazione Ursina"] = {
1299828,
1299955,
1299959,
1300045,
1300769,
1304641,
1305055,
},
["Perforazione Velenosa"] = {
1299838,
},
["[DNT] Fireball Puddle Impact, Small"] = {
1299857,
},
["Vortice di Scintille"] = {
1299860,
1310690,
},
["[DNT] Water Splash"] = {
1299864,
},
["[DNT] Player Wave Tracker Hack"] = {
1299868,
},
["Veleno Tortolliano"] = {
1299878,
1299892,
1299895,
},
["Quest Accept - Update Phase Shift if NOT in Tokka's Landing [DNT]"] = {
1299889,
},
["Quest Accept - Update Phase Shift if NOT in The Forum [DNT]"] = {
1299894,
},
["Lancio Disco"] = {
1299903,
},
["Eruzione Nulla"] = {
1299905,
1299913,
},
["Illusione - Bocciolo di Sole di Mezza Estate"] = {
1299923,
},
["Vilsegreti: Scelta Specializzazione Divoratore"] = {
1299931,
},
["Massacro Vendicativo"] = {
1299940,
1300326,
},
["Diluvio Tossico"] = {
1299960,
1299967,
1300126,
1300131,
1300137,
1300142,
1309275,
1309277,
1309279,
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
["Schianto di Veleno"] = {
1299966,
},
["Nucleo Bruciante"] = {
1299975,
},
["Immersione Testa di Ula'tek"] = {
1299977,
},
["Spira Immortale"] = {
1299988,
1300514,
1300521,
1300524,
1300976,
1301030,
1303157,
1308227,
1308239,
1308240,
1308241,
1308242,
1308243,
1308244,
1308248,
1308249,
1310020,
},
["Cosmetic - UseStanding Breakable (Holy)"] = {
1300007,
},
["Parola del Potere: Scudo (Visione in Corso)"] = {
1300008,
},
["Scudo del Vuoto (Visione in Corso)"] = {
1300009,
},
["Alcool Analcolico"] = {
1300021,
},
["Bile Strisciante"] = {
1300036,
1300090,
1300251,
1300252,
1300253,
1300254,
1300255,
1300256,
1300257,
1300258,
},
["Evocazione: Gal'fon"] = {
1300041,
},
["Protezione di Gal'fon"] = {
1300042,
1300159,
},
["Raccolta Barricata di Maruukai Ampia"] = {
1300051,
},
["Evocazione: Let'aka"] = {
1300056,
},
["Calore della Presenza di Let'aka"] = {
1300057,
1300160,
},
["Pergamena del Lungo Respiro"] = {
1300058,
},
["Basilischi di Ula'tek"] = {
1300061,
},
["Stratagemma dell'Ombra"] = {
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
["Pergamena del Pesce Vela"] = {
1300069,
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
["Inganno del Predatore"] = {
1300088,
1300101,
1300105,
1300120,
1300122,
1300198,
1300206,
1300218,
1300687,
1300765,
1301753,
1301761,
1301811,
1303625,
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
["Test Mantenimento Evocazione"] = {
1300113,
},
["Maintain Summon Test 2. Summoning"] = {
1300115,
},
["Folata Turbinante"] = {
1300116,
1300117,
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
["[DNT] Lost Arvillo Event"] = {
1300133,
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
["Rovina in Schiusura"] = {
1300146,
1300194,
1300195,
1300201,
1306862,
},
["Globo Venefico"] = {
1300150,
},
["Urto Melmoso"] = {
1300162,
1300166,
1300167,
},
["Runa Vantus - Fangorrido"] = {
1300173,
1300174,
},
["[DNT]Area Trigger visual"] = {
1300190,
},
["Nuvoletta GdR"] = {
1300208,
1302719,
1302722,
},
["[DNT] Talking Head Conversation Root of Survival"] = {
1300213,
},
["Elementi Fluenti"] = {
1300219,
},
["Sisma Rintanante"] = {
1300227,
1300228,
},
["Vigore Divorante"] = {
1300250,
},
["Bocciolo Oscuro"] = {
1300259,
1300260,
1300261,
1300262,
},
["Feromoni di Squamafunesta"] = {
1300264,
1300265,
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
["Ohn'ahran Plains Endeavor [DNT]"] = {
1300295,
},
["Guscio di Squamafunesta"] = {
1300310,
1300312,
1300314,
1305049,
},
["Rilascio Grosso Uovo"] = {
1300324,
1300444,
},
["Squamafunesta Vorace"] = {
1300325,
1303405,
},
["Sigillo di Akil'zon"] = {
1300348,
1313740,
1313723,
},
["[DNT] Send Soul"] = {
1300363,
},
["[DNT] Vine Grip Knockback"] = {
1300367,
},
["Forza del Cavalcatore Implacabile"] = {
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
["Tempesta Nascente"] = {
1300374,
1300376,
1301993,
1304644,
},
["Vigilante Vacante"] = {
1300386,
},
["Testamento"] = {
1300397,
},
["Sputo Energizzato"] = {
1300400,
1300408,
1300411,
1300420,
1301229,
1301552,
},
["[DNT] Vine Grip Movement Force"] = {
1300421,
},
["Lame Sferzanti"] = {
1300463,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Stake: Spawn, FX"] = {
1300476,
},
["Immersione di Spore"] = {
1300482,
},
["Poltiglia Melmosa"] = {
1300483,
1300486,
},
["[DNT] Showdowns - Val - Ch1 Q03 - On Abandon (JTL)"] = {
1300487,
},
["Uova di Squamafunesta"] = {
1300489,
},
["[DNT] Ping Soul Guardian"] = {
1300492,
},
["Caccia Perfida"] = {
1300503,
1308781,
},
["Teletrasporto: Fase 03 Punto d'Inizio"] = {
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
["Pergamena del Souvenir Salato"] = {
1300536,
1300538,
1300540,
},
["[SNT] Souvenir Salato"] = {
1300542,
},
["Attaccato"] = {
1300547,
1300555,
1300558,
1300574,
1300577,
1300651,
},
["Dono Offerto"] = {
1300559,
},
["Missile del Dono"] = {
1300572,
},
["Sbarramento Melmoso"] = {
1300596,
1300601,
},
["[DNT] Grant Feather"] = {
1300600,
},
["[DNT] Q01 Ch03 - Step 01 Credit"] = {
1300607,
},
["Districato"] = {
1300612,
},
["[DNT] Despawn Split Snakes"] = {
1300619,
},
["Annullamento Missione Associata"] = {
1300645,
},
["Editto Implacabile"] = {
1300662,
},
["Ira di Jan'alai"] = {
1300672,
},
["[DNT] Mosquito Cosmetic"] = {
1300673,
1303889,
},
["Fango Malefico"] = {
1300677,
1300684,
1302154,
},
["Sonaglio Tossico"] = {
1300679,
1300682,
},
["Scudo della Rivincita"] = {
1300681,
},
["[DNT] Reform Boss Cosmetic"] = {
1300683,
1305417,
},
["Stritolamento dell'Anima"] = {
1300685,
},
["Rimprovero Insanguinato"] = {
1300690,
},
["Poltiglia Malefica"] = {
1300695,
},
["Pronto al Tiro: Tiro Esplosivo"] = {
1300701,
},
["Sferzaombre"] = {
1300702,
},
["Prova Rimozione Uova"] = {
1300741,
},
["[DNT] Place Tomalley"] = {
1300745,
},
["Richiamo del Serpente"] = {
1300746,
1300747,
1300748,
1300749,
1300751,
1304012,
1304269,
1304270,
1304271,
1308371,
1308465,
1308466,
1311056,
1315270,
1315353,
1315541,
1315805,
},
["Evocazione: Dono Incombente"] = {
1300756,
},
["Segnale Dono Incombente"] = {
1300757,
},
["Mojo Erratico"] = {
1300767,
},
["Avvolgimento Preda"] = {
1300771,
1300772,
1300773,
1300774,
1300775,
1301510,
1301514,
1315341,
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
["[DNT] Self-Stacking Slow"] = {
1300788,
},
["[DNT] Self-Stacking Slow (vehicle hierarchy target)"] = {
1300790,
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
["Colpo Contaminato"] = {
1300803,
1303446,
},
["[DNT] Open Player Choice"] = {
1300826,
},
["Spegnimento Incenso"] = {
1300836,
},
["Prova Posizioni Spire Spettrali"] = {
1300845,
},
["[DNT] Scenario Paused"] = {
1300852,
},
["[DNT] Offered Escape"] = {
1300854,
},
["Forza Vitale Corrotta"] = {
1300869,
1300871,
1300879,
1301021,
1301025,
1301026,
1301027,
1301029,
},
["Rituale della Zanna"] = {
1300872,
1300876,
1300881,
1300885,
1300886,
1301063,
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
["Zanna Potenziata"] = {
1300888,
1300892,
},
["Riconfigurazione..."] = {
1300889,
},
["Veleno Rituale"] = {
1300894,
1300901,
},
["Forza Vitale Purificata"] = {
1300906,
1302857,
1302859,
1303134,
1303138,
1303148,
1314094,
1314095,
},
["Consumo Forza Vitale"] = {
1300907,
1300908,
1300944,
1302895,
1302897,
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
["Set: Abiti della Fenice di Albafuoco"] = {
1300978,
},
["Raccolta Trespolo della Fenice di Albafuoco"] = {
1300983,
},
["Maschera dell'Arena"] = {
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
["Getto di Ammolite"] = {
1301049,
},
["[DNT] Reapply Splash!"] = {
1301055,
},
["Impresa Tocco della Morte"] = {
1301056,
},
["Soffio del Morbo"] = {
1301070,
},
["Evocazione: Veleno di Serpente Solidificato"] = {
1301072,
},
["Soffio della Rovina"] = {
1301074,
},
["[DNT]Death Tracking Aura"] = {
1301082,
},
["Marchio dell'Osservatore: Rapidità di Tiro"] = {
1301098,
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
["[DNT]Visual Periodic"] = {
1301103,
},
["[DNT]Missiles"] = {
1301105,
},
["Eclissi Ottupla"] = {
1301108,
1301479,
1305870,
1305873,
1305874,
1305876,
1310731,
},
["[DNT]Impact Check"] = {
1301109,
},
["Ululato Stigio"] = {
1301110,
},
["Frenesia del Serpente"] = {
1301115,
},
["Zanne Ghermitrici"] = {
1301117,
1301118,
1311588,
1311589,
1311611,
1311612,
1311613,
},
["Distruzione..."] = {
1301132,
},
["[DNT] Jump Back 4 yd (high)"] = {
1301134,
},
["Simulacro"] = {
1301143,
1301144,
1301147,
1301152,
},
["Apoteosi Empia"] = {
1301148,
1301210,
1301295,
1329236,
},
["Congregazione Assetata di Sangue"] = {
1301149,
1301151,
1308476,
1308478,
},
["Spina Rampicante"] = {
1301157,
1310150,
1310213,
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
["Promotore della Taverna"] = {
1301172,
},
["[DNT] Capture Point Summon Stacks"] = {
1301173,
},
["Dardo d'Acqua Velenoso"] = {
1301182,
},
["Oscurità Instabile"] = {
1301184,
1301194,
},
["[DNT] Summon Spirit"] = {
1301186,
1301239,
},
["Muta d'Ombra"] = {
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
["Emissioni Tossiche"] = {
1301191,
1301193,
},
["Sacrificio Velenoso"] = {
1301192,
1301631,
1301646,
1301652,
},
["Macchia Profanatrice"] = {
1301199,
1301202,
},
["[DNT] Promoter Credit"] = {
1301238,
1319153,
},
["Agonia di Sethraliss"] = {
1301240,
1301245,
1301253,
1301254,
1301256,
},
["Arsenale: Armamenti dei Loa"] = {
1301243,
},
["Prescelta della Luce"] = {
1301244,
1313959,
1313960,
1313961,
1313962,
},
["[DNT] Miniboss Totem Interact"] = {
1301246,
},
["Acquisizione Informazioni"] = {
1301248,
},
["Doni Corrosivi"] = {
1301266,
1304849,
1306440,
1310675,
1311162,
1311607,
},
["Membrana Putrida"] = {
1301268,
1308275,
},
["Codice Corrosivo"] = {
1301269,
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
["Artigli Macchiati di Sangue"] = {
1301286,
},
["Spirito di Jan'alai"] = {
1301289,
1301300,
1301324,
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
["Serpenti"] = {
1301312,
1301368,
1301369,
1301370,
1301372,
1304263,
1304265,
1304266,
},
["Abbraccio del Re"] = {
1301314,
1301356,
1301357,
1301358,
1301359,
},
["Principe Malefico"] = {
1301316,
1301352,
1313396,
},
["Divoraluce"] = {
1301317,
1301333,
1301334,
1301336,
},
["Inseguitori Notturni"] = {
1301318,
},
["Inseguitore Notturno"] = {
1301319,
1301381,
},
["Brulicatore Corrotto"] = {
1301331,
},
["Gabbia Infuocata"] = {
1301332,
1301349,
1301371,
},
["Richiamo Creatura Arborea"] = {
1301337,
1301338,
1301339,
},
["Tagli Netti"] = {
1301350,
1301353,
},
["Evocazioni Mostruose"] = {
1301360,
1301363,
1301364,
1301365,
1322493,
},
["Egida Amani"] = {
1301376,
1301380,
1301394,
},
["[DNT] Free Miniboss"] = {
1301377,
},
["[DNT] Cheat Death"] = {
1301382,
},
["Alafina degli Aqir"] = {
1301393,
},
["[DNT] Bumper Blocker"] = {
1301399,
},
["Estirpazione Maledizione"] = {
1301408,
1301412,
},
["Fendiosso"] = {
1301413,
1301416,
1301507,
1301508,
1301509,
},
["Ravenous Doomscale Cosmetic Spawn"] = {
1301472,
},
["[DNT] Large Rock Interact [3]"] = {
1301473,
},
["Patata Bollente"] = {
1301477,
},
["Depositi Maledetti"] = {
1301480,
},
["Spiriti Vorticanti"] = {
1301485,
1301487,
},
["Argento Brillante Maledetto"] = {
1301486,
},
["Idolo di Ula'tek"] = {
1301489,
},
["Rame Rifulgente Maledetto"] = {
1301492,
},
["Stagno Ombrale Maledetto"] = {
1301494,
},
["Sovraccarico Depositi Maledetti"] = {
1301495,
},
["Tossigenesi"] = {
1301497,
1301498,
1301499,
},
["[DNT] Spawn Ignedus"] = {
1301502,
},
["Metamorfosi Oscura"] = {
1301520,
1301521,
1301522,
1301523,
1301568,
1301570,
1301589,
1301602,
1301605,
1301608,
1329562,
1329570,
},
["12.1 Delves - Ethereals02 - V04 - Waygate: Spawn [FX]"] = {
1301543,
},
["[DNT] Corruption Aura"] = {
1301553,
},
["Dardo di Veleno Ristagnante"] = {
1301564,
1301595,
1302140,
},
["Denti Traballanti"] = {
1301586,
},
["Inizio Rituale Spettrale"] = {
1301596,
1301597,
},
["12.1 Curse Surge - Ritual Pole 3 Active - 2. Aura"] = {
1301610,
},
["Raccolta Nido d'Uccello Accogliente"] = {
1301617,
},
["Erbe Maledette"] = {
1301643,
},
["Argentemo Maledetto"] = {
1301647,
},
["Azeradice Maledetta"] = {
1301649,
},
["Giglio di Mana Maledetto"] = {
1301651,
},
["Rovosangue Maledetto"] = {
1301654,
},
["Bocciolo Tranquillo Maledetto"] = {
1301655,
},
["Sovraccarico Erba Maledetta"] = {
1301657,
},
["[DNT] Pathway Rock Bumper FX"] = {
1301660,
},
["Portiere"] = {
1301666,
1301671,
1301687,
},
["Mietitura di Sangue"] = {
1301686,
1301689,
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
["Parola Benedetta"] = {
1301732,
1301739,
},
["Occhi Aerei"] = {
1301740,
},
["Impedimento Stordimento Attacco Automatico"] = {
1301772,
},
["Ceneri Ombrali"] = {
1301775,
},
["Piattaforma C Distrutta"] = {
1301795,
1311126,
},
["Piattaforma B Distrutta"] = {
1301796,
1311124,
},
["Piattaforma D Distrutta"] = {
1301797,
1311127,
},
["Piattaforma E Distrutta"] = {
1301798,
1311129,
},
["Scarica Acida"] = {
1301800,
},
["[DNT] Spawn Health Pickup - 3"] = {
1301801,
},
["Difesa del Cuore"] = {
1301816,
1301820,
1317688,
},
["Alaspinosa Piumato"] = {
1301817,
},
["12.1 Curse Surge - Ritual Pole 3 Active - 1. Area Trigger Create"] = {
1301819,
},
["12.1 Curse Surge - Ritual Pole 2 Active - 1. Area Trigger Create"] = {
1301822,
},
["12.1 Curse Surge - Ritual Pole 2 Active - 2. Aura"] = {
1301825,
},
["12.1 Curse Surge - Ritual Pole 1 Active - 1. Area Trigger Create"] = {
1301826,
},
["12.1 Curse Surge - Ritual Pole 1 Active - 2. Aura"] = {
1301827,
},
["Coda Liquida"] = {
1301829,
},
["Raffica di Dardi di Luce"] = {
1301834,
},
["Fine Ofidica"] = {
1301835,
},
["Ruggito del Campione"] = {
1301848,
},
["Apprendimento Libro"] = {
1301850,
},
["Squarcio Spiritico"] = {
1301863,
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
["Salvataggio Mascotte"] = {
1301889,
1323513,
},
["[DNT] Recently Dreadmarched Aura"] = {
1301895,
},
["Riottenimento Corruzione"] = {
1301908,
},
["[DNT] Spawn Uncontained Corruption"] = {
1301924,
},
["Famiglio Incantevole"] = {
1301935,
},
["[DNT] Grant Corruption Reward - Hack"] = {
1301936,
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
["Exit Object - Return to Ghost Vehicle [DNT]"] = {
1301960,
},
["Veleno Zannarapida"] = {
1301971,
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
["Veleno Zannafuria"] = {
1301984,
},
["[DND] Pet Mount"] = {
1301992,
1302002,
},
["Veleno Travolgente"] = {
1301995,
},
["Raccolta Rastrelliera delle Armi degli Sfregiovile"] = {
1302004,
},
["Famiglio dell'Arcimago"] = {
1302008,
},
["[DNT] Mephitic Cloud"] = {
1302016,
},
["Forza, Amani!"] = {
1302036,
},
["Apparizione Nodi"] = {
1302041,
},
["Test Thisalee And Zen'Tabra Scene (DNT)"] = {
1302044,
},
["Rigurgito Sanguinario"] = {
1302047,
},
["Presa Spiritica"] = {
1302052,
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
["Pronto a calciare..."] = {
1302080,
},
["Spirito Errante"] = {
1302081,
},
["Gatsramas"] = {
1302084,
},
["Gat'thuzad"] = {
1302088,
},
["Vehicle Casts: Wandering Spirit [DNT]"] = {
1302090,
1311125,
1311133,
},
["Rapido"] = {
1302091,
},
["Miaokahen"] = {
1302094,
},
["Amiaobisath"] = {
1302095,
},
["[DNT] Phase Shift - Val - Ch3 Q03"] = {
1302097,
},
["Raccolta Reliquiario Serpentino Sigillato"] = {
1302103,
},
["|cnIQ4:Nucleo del Vuoto Nebuloso|h|R"] = {
1302116,
},
["Reazione Viscerale"] = {
1302117,
},
["[DNT] Check Totals"] = {
1302125,
},
["[DNT] Cleanse Corruption"] = {
1302126,
},
["Diffidente!"] = {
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
["Merendine!"] = {
1302149,
1302150,
1302159,
1302163,
},
["Maleficio Latente"] = {
1302152,
1302153,
1311964,
1311979,
1311980,
1311981,
1311982,
},
["Via dagli Hash'ey"] = {
1302155,
1302156,
1305610,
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
["Presa..."] = {
1302187,
},
["12.1 Delves - Ethereals02 - V04 - Ula'tek Poison Pool, Summoned, Electrified: Spawn [FX]"] = {
1302188,
},
["Candela da Maleficio"] = {
1302216,
},
["Unguento delle Mosche"] = {
1302221,
},
["Posizionamento Esca per Idra"] = {
1302234,
},
["Key to the Arcantina - KM Test [DNT]"] = {
1302235,
},
["Foglio dell'Omnium"] = {
1302265,
},
["Impeto del Tormento"] = {
1302287,
1302289,
},
["Assorbimento dei Deboli"] = {
1302291,
1302292,
1302296,
1302298,
1302299,
1302300,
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
["Tessivuoto"] = {
1302333,
1302334,
1302335,
1302336,
},
["[DNT] Club Promoted"] = {
1302373,
},
["[DNT] Remove Auras from Vehicle"] = {
1302377,
},
["Visita la Taverna Sottomarina!"] = {
1302395,
1302396,
},
["Generic - Kneel (Dismount, breaks on movement/combat/damage, Channeled) [DNT]"] = {
1302483,
},
["Galleggiamento Collettivo"] = {
1302494,
},
["Mistura Schiumante"] = {
1302499,
},
["Vincolo di Ula'tek"] = {
1302504,
1302505,
1302516,
1303189,
1303347,
1303440,
},
["Racconto di Valeera"] = {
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
["Oscurità Eterea"] = {
1302519,
},
["Protezione dell'Onda della Schiuma della Piaga"] = {
1302520,
},
["[DNT] Corruption Stacks Hack Aura"] = {
1302523,
},
["12.1 Delves - HexTrolls01 - V04 - Rune, Intro: Interact [no cast]"] = {
1302531,
},
["Ottenimento Corruzione"] = {
1302546,
},
["<DNT> 100"] = {
1302575,
},
["Muco Virulento"] = {
1302577,
1302686,
1303473,
},
["<DNT> 200"] = {
1302579,
},
["Veleno Maledetto"] = {
1302580,
1302758,
1302763,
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
["Manto del Crepuscolo"] = {
1302590,
1302592,
},
["Geyser del Miasma"] = {
1302600,
1302831,
1302840,
1302844,
1302845,
1303476,
},
["Piaga della Corrosione"] = {
1302602,
1302776,
1303475,
},
["Carica Vile"] = {
1302616,
1302618,
1302619,
},
["Benedizione di Ula'tek"] = {
1302646,
},
["Uscita dalla Storia"] = {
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
["Infusione Velenosa"] = {
1302689,
1302693,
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
["Tiro Rabbioso"] = {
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
["Trappole Putride"] = {
1302794,
1302795,
1302796,
1302802,
},
["Spinta Aerea Ardente"] = {
1302804,
1302805,
},
["Spazzata Velenosa"] = {
1302813,
},
["Esca per Cannide di Ula'tek"] = {
1302819,
1302820,
},
["12.1 Delves - HexTrolls01 - V04 - Spellstorm Rift: FX"] = {
1302821,
},
["Blocco dei Loa"] = {
1302823,
},
["Scudo dell'Oscurità"] = {
1302825,
},
["[DNT] Visible"] = {
1302830,
},
["[DNT]Fire Venom Orbs"] = {
1302839,
},
["Bruciatura Tossica"] = {
1302842,
1312262,
},
["[DNT] Apply Small Magnet"] = {
1302851,
},
["Blocco dei Loa: Halazzi"] = {
1302860,
},
["Blocco dei Loa: Akil'zon"] = {
1302861,
},
["Blocco dei Loa: Jan'alai"] = {
1302862,
},
["Blocco dei Loa: Nalorakk"] = {
1302863,
},
["Breccia Impalante"] = {
1302872,
},
["Un Mulo!"] = {
1302879,
},
["Ruggito Velenoso"] = {
1302884,
1302914,
1302917,
},
["[DNT] Impotus Cage Despawn"] = {
1302889,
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
["[DNT] Swap Brazier Model to On"] = {
1302912,
},
["Accensione Braciere di Jan'alai"] = {
1302928,
1308381,
},
["Baluardo Rifulgente"] = {
1302952,
},
["Conteggio Grosse Uova Distrutte"] = {
1302954,
},
["Veditorsioni"] = {
1302965,
},
["<DNT> - In warning trigger"] = {
1302967,
},
["Prelievo di Veleno"] = {
1302969,
1302981,
1302984,
},
["Sputo Virulento"] = {
1302971,
1302972,
1302979,
1302982,
1307408,
1307409,
1307410,
1311997,
1311998,
1311999,
1315298,
},
["josh test"] = {
1302975,
},
["[DNT] Curse of the Isle - Cancel"] = {
1302977,
},
["Preda: Maledizione dell'Isola"] = {
1302988,
},
["[DNT] Cosmetic - Eat Meat"] = {
1303025,
},
["Partecipazione"] = {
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
["Discesa Venefica"] = {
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
["Lama Maledetta di Jaktu"] = {
1303056,
},
["Maledizione di Jaktu"] = {
1303058,
},
["Ingresso nell'Arena"] = {
1303061,
},
["[DNT]Emerge"] = {
1303064,
},
["[DNT]Writhe Ready"] = {
1303068,
},
["[DNT] Generic - Cosmic - Void Cosmic Shield"] = {
1303073,
1303074,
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
["Evocazione: Fianco di Ula'tek"] = {
1303096,
1303099,
1303100,
},
["Schianto Aereo"] = {
1303101,
1303105,
1303108,
1303111,
1303115,
1303120,
},
["Benedizione dell'Isola"] = {
1303107,
},
["Sparizione Lati Ula'tek"] = {
1303112,
1303123,
},
["[DNT]Pedestal Stalker Highlight Left"] = {
1303127,
},
["Attivazione Classe"] = {
1303137,
},
["[DNT]Pedestal Stalker Highlight Right"] = {
1303139,
},
["Stage 02 Ula'tek Rises"] = {
1303143,
},
["Contratto - Forze di Zul'jarra"] = {
1303144,
1303146,
1303151,
},
["[DNT]Sarcophagus Checker"] = {
1303147,
},
["Sparizione!"] = {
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
["Radiosità Divina"] = {
1303168,
1303169,
1303188,
1313963,
1314098,
1314099,
},
["Runa Vantus - Nek'zali la Spiranima"] = {
1303172,
1303180,
},
["Runa Vantus - Sentinelle Sepolte"] = {
1303173,
1303181,
},
["Runa Vantus - Esploratori Tortolliani"] = {
1303174,
1303182,
},
["Runa Vantus - Vashnik"] = {
1303175,
1303183,
},
["Runa Vantus - Sszorak"] = {
1303176,
1303184,
},
["Runa Vantus - Vexhul e Ithraz"] = {
1303177,
1303185,
},
["Runa Vantus - Zul'jan"] = {
1303178,
1303186,
},
["Runa Vantus - Ula'tek"] = {
1303179,
1303187,
},
["Cerca il Cercatore sulla riva!"] = {
1303203,
1303206,
},
["Incendio Offerta"] = {
1303221,
1303225,
},
["Lucas Test Gateway"] = {
1303231,
},
["Offerta Misteriosa"] = {
1303259,
},
["Distruzione Dorata"] = {
1303267,
1303268,
1303283,
1303288,
},
["[DNT] Time Remaining"] = {
1303277,
},
["Sentiero del Serpente"] = {
1303279,
},
["[DNT] Timer Removal"] = {
1303281,
},
["Flusso Accelerante"] = {
1303284,
},
["Nebbie Oscuranti"] = {
1303285,
},
["KC: Spoglie"] = {
1303287,
},
["Maschera degli Amani Antica"] = {
1303320,
},
["Serpentogenesi"] = {
1303330,
1311499,
1311500,
},
["Spezzateschio"] = {
1303337,
1303342,
},
["Venomborne Boss Despawn [DNT]"] = {
1303341,
},
["[DNT] Cosmetic - Fishing"] = {
1303343,
},
["Prigione dell'Anima Cosmetica"] = {
1303349,
},
["[DNT] Clear Buffs"] = {
1303352,
},
["Raccolta Spada Giocattolo degli Arathi"] = {
1303363,
},
["Raccolta Candele Sospese dei Coboldi"] = {
1303370,
},
["Oro Rovente"] = {
1303372,
1303374,
},
["Rigurgito di Veleno"] = {
1303375,
1303376,
},
["Baluardo Uncinato"] = {
1303378,
1307346,
1307363,
1307538,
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
["Record Personale"] = {
1303395,
},
["Egg Destroyed Cosmetic"] = {
1303398,
},
["Finestra di Costruzione: Banchetti"] = {
1303404,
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
["Difetto: Indebolimento"] = {
1303410,
},
["Testa Liquida"] = {
1303413,
1311817,
},
["Fitta Pietrificante"] = {
1303414,
1303415,
1303416,
1305162,
1305163,
},
["Ritorno agli Inizi"] = {
1303438,
},
["Fuoco da Campo Accogliente"] = {
1303439,
},
["Squarcio Velenoso"] = {
1303443,
1308546,
},
["Schegge Velenose"] = {
1303452,
1303453,
1303454,
},
["[DNT] Invisible Corruption Source - Spawn"] = {
1303462,
},
["[DNT] Test Transfer 01"] = {
1303463,
},
["[DNT] Test Transfer 02"] = {
1303464,
},
["[DNT] Test Transfer 03"] = {
1303465,
},
["[DNT] Invisible Corruption Source - Spread"] = {
1303466,
},
["Rancore Rosso Sangue"] = {
1303479,
},
["Bile Scarlatta"] = {
1303483,
},
["Pestone Caustico"] = {
1303486,
},
["Spettacolo Vergognoso"] = {
1303494,
},
["Pugnalata Brutale"] = {
1303496,
},
["Apparizione Pannelli"] = {
1303524,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Beam: Tower to Stake, Double Beam"] = {
1303527,
},
["Disgregazione dell'Essenza"] = {
1303535,
},
["Immunità alla Respinta"] = {
1303536,
},
["Funghi Rimbalzanti"] = {
1303546,
},
["Portale di Veleno"] = {
1303547,
},
["Lame Mutevoli"] = {
1303548,
},
["Aerospore"] = {
1303550,
},
["Rivestimento di Ula'tek"] = {
1303581,
1303582,
},
["Pelle di Muta"] = {
1303586,
1303601,
1303611,
1306480,
},
["Arpione della Forgia della Luce"] = {
1303597,
},
["Rete del Traslocatore della Manaforgia"] = {
1303600,
},
["Ponti del Portale"] = {
1303602,
},
["Saltafenditura"] = {
1303604,
},
["Merce dei Tecnomanti"] = {
1303605,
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
["Ventre Tossico"] = {
1303620,
1310718,
1310719,
1310736,
1310737,
1310738,
1311881,
},
["[DNT] Maintain Summon: Pamphlet Vehicle"] = {
1303628,
1303629,
},
["Celebrità Acquatica"] = {
1303630,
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
["Crescita e Luminosità Uovo"] = {
1303668,
},
["Venomous Birthling Cosmetic"] = {
1303675,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Beam: Stake to Boss, Double Beam"] = {
1303718,
},
["Pesce a Tre Occhi"] = {
1303722,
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
["Stanato!"] = {
1303808,
},
["[DNT] Fire Beam Channel"] = {
1303825,
},
["Possesso Coltello da Intaglio"] = {
1303828,
},
["Lancio Terra"] = {
1303831,
},
["Pulizia Pavimento (con spazzola + bolle) (Elfo)"] = {
1303850,
},
["[DNT] Frozen Anim Book Read, top only"] = {
1303855,
},
["Bambini Arathi"] = {
1303863,
},
["[DNT] Void Cosmic Shield"] = {
1303888,
},
["[DNT] Lamenting Spirit Phasing"] = {
1303919,
},
["Ombreggiatura Blu"] = {
1303937,
},
["[DNT] Ghostly Shader"] = {
1303949,
},
["Vincolo Agitato"] = {
1303955,
},
["Ombreggiatura Arcana"] = {
1303969,
},
["[DNT] Green Shader"] = {
1303970,
},
["Flag Fishing Daily Blocker [DNT"] = {
1303993,
},
["Tornado di Veleno"] = {
1303995,
},
["Flag Fishing Daily Blocker + Clear All Quests [DNT]"] = {
1304011,
},
["Guardiamorte"] = {
1304028,
1304030,
},
["Rigenerazione Spettrale"] = {
1304033,
1304498,
1311082,
1315264,
},
["Puntura della Mente"] = {
1304035,
1304040,
},
["Orrori Inenarrabili"] = {
1304044,
1304045,
},
["Paura Travolgente"] = {
1304046,
1304047,
1308669,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Stake: Energized FX"] = {
1304074,
},
["Anatra Meccanica Classica"] = {
1304105,
},
["Anatra Meccanica Acquatica"] = {
1304106,
},
["Pool Visual Aura"] = {
1304115,
},
["[DNT] Sit + Eat Fish"] = {
1304128,
},
["Riflesso di Scudo"] = {
1304135,
},
["[DNT] Keep Players In Combat"] = {
1304214,
},
["[dnt] gardener loop - spade dig"] = {
1304218,
},
["Arsenale: Armamenti Smarriti del Cercaprede"] = {
1304280,
},
["[DNT] Grid Test Spell"] = {
1304283,
},
["Raccolta Bara dell'Attendente Reale"] = {
1304312,
},
["Aura Visuale del Tumore Maligno"] = {
1304329,
},
["Stridio Nocivo"] = {
1304373,
1304374,
},
["Ripudio Incruento"] = {
1304378,
},
["Interruzione Trasmissione Fase di 01 -> Fase 02"] = {
1304385,
},
["Arsenale: Armamenti Smarriti del Cacciatore di Prede"] = {
1304394,
},
["Zannammorbata Ammaliante"] = {
1304469,
},
["[DNT] Reset Totem Interacts Worldstate"] = {
1304476,
},
["Tortollan Eating Fish [DNT]"] = {
1304482,
},
["[DNT]Serpent Ward Aura"] = {
1304486,
},
["[DNT]Blood Beam"] = {
1304501,
},
["Guarda Personaggio Casuale"] = {
1304503,
},
["Fioritura Imminente"] = {
1304543,
1304544,
1304545,
},
["Residuo Spiranima"] = {
1304581,
},
["Raggio Spirituale"] = {
1304586,
},
["Apparizione Blocchi"] = {
1304621,
1306001,
1307026,
},
["12.1 Delves - Ethereals02 - V04 - Boss: Step Begin"] = {
1304631,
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
["Leave Vehicle - Teleport - Cancel Aura [DNT]"] = {
1304728,
1318543,
},
["[DNT] Ancient Foe Slain"] = {
1304739,
},
["Urn Vehicle Visuals [DNT"] = {
1304742,
},
["Ninnolo Lugubre"] = {
1304752,
},
["Richiamo Pesce a Tre Occhi"] = {
1304786,
},
["Side 01"] = {
1304825,
1317236,
},
["Side 02"] = {
1304827,
},
["Urto Permeante"] = {
1304836,
1304838,
1304839,
},
["Arena Spettrale"] = {
1304852,
1306600,
},
["AI Brains - Attack 1H Breakable (DNT)"] = {
1304855,
},
["Gladiatori Spettrali"] = {
1304856,
},
["Immersione dell'Hash'ey"] = {
1304891,
},
["Nebbia Totemica"] = {
1304894,
},
["Emersione dell'Hash'ey"] = {
1304896,
},
["Invisibilità dell'Hash'ey"] = {
1304904,
},
["Possessione Urna"] = {
1304919,
},
["Sfregiavuoto"] = {
1304949,
1304950,
1304951,
},
["Follow Leaf Trail (DNT)"] = {
1304958,
},
["Spirito Corroso"] = {
1305004,
1310494,
},
["Controllo della Corrosione"] = {
1305026,
},
["[DNT] Miniboss Door Locked FX"] = {
1305060,
},
["[DNT] Miniboss Door Unlocked FX"] = {
1305062,
},
["Veleno Scagliato"] = {
1305066,
1305067,
1305068,
1307347,
1307364,
1307365,
},
["Convocazione della Corte Fatata"] = {
1305069,
1305073,
1307605,
1307606,
1307607,
1307608,
1307609,
1307610,
},
["Cardo"] = {
1305074,
1308709,
1308710,
1308712,
},
["Venti Spettrali"] = {
1305075,
},
["Fuoco dei Silfi"] = {
1305076,
1305078,
1305079,
1329030,
},
["Risveglio della Regina"] = {
1305082,
},
["Maestro della Progenie"] = {
1305084,
},
["Sorella del Viticcio"] = {
1305088,
1305089,
1307627,
1307628,
1307629,
},
["Percorso delle Segrete"] = {
1305107,
},
["Richiamo Limaccioso"] = {
1305120,
1305121,
1305124,
},
["Stella Dorata Appuntabile"] = {
1305146,
},
["Orgoglio Splendente"] = {
1305147,
},
["ACC3l3-Razzo"] = {
1305148,
},
["Salmastro"] = {
1305160,
},
["Benedizione Serpeggiante"] = {
1305165,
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
["Colpi Terraforgiati"] = {
1305215,
1305217,
},
["Ispirazione degli Amani"] = {
1305218,
},
["Set: Completo dell'Assassino di Corvolesto"] = {
1305221,
},
["Assalti Tettonici"] = {
1305223,
},
["Voltastomaco"] = {
1305224,
1305354,
1305378,
1305380,
},
["Assalto Tettonico"] = {
1305225,
},
["Set: Completo dell'Assassino Spinombra"] = {
1305229,
},
["Potere Divino"] = {
1305230,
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
["Set: Stoffa del Guerrafondaio Velenoso"] = {
1305268,
},
["Set: Cuoio del Guerrafondaio Velenoso"] = {
1305269,
},
["Set: Maglia del Guerrafondaio Velenoso"] = {
1305270,
},
["Set: Piastre del Guerrafondaio Velenoso"] = {
1305271,
},
["Arsenale: Armi del Guerrafondaio Velenoso"] = {
1305272,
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
["Dono del Veleno"] = {
1305348,
},
["12.1 Delves - TwilightsBlade02 - V02 - Crypt Door: Spawn [FX]"] = {
1305349,
},
["Alacrità della Zanna Spiritica"] = {
1305360,
},
["Veleno della Zanna Spiritica"] = {
1305361,
},
["Veleno Perfido"] = {
1305367,
1305368,
},
["Bambini Arathi Bersaglio 02"] = {
1305370,
},
["[DNT]Pedestal Stalker Highlight Intro"] = {
1305373,
},
["Divoramento Boccone"] = {
1305374,
},
["Forza Divorata"] = {
1305376,
},
["Tempesta Corrosiva"] = {
1305382,
1305383,
1305384,
1305385,
1305386,
1305387,
1305404,
1305407,
},
["Scavo Sotterraneo"] = {
1305390,
1305393,
},
["Squarcio Necrotico"] = {
1305391,
},
["Raccolta Braciere del Crepuscolo"] = {
1305401,
},
["[DNT]Poison Tornado"] = {
1305406,
},
["Raccolta Lanterna a Sospensione dei Triplo Malto"] = {
1305414,
},
["[DNT] Create Grant Vine Grip Trigger"] = {
1305423,
},
["Grazia Luminosa"] = {
1305428,
},
["Esilio dell'Oscurità"] = {
1305429,
1305430,
},
["Raccolta Boccale dei Dracthyr Purificato"] = {
1305431,
},
["Raccolta Coppa dei Goblin Purificata"] = {
1305436,
},
["Passo Avvelenato"] = {
1305440,
},
["Aviotrasporto degli Alaspirito"] = {
1305613,
},
["Attivazione Morte Nascosta"] = {
1305626,
},
["[DNT] Horizontal Jump Charge Vis"] = {
1305632,
},
["[DNT] Vertical Jump Charge Vis"] = {
1305636,
1305676,
},
["Grido Angosciato"] = {
1305650,
},
["[DNT]Defeated Marker"] = {
1305652,
},
["Richiesta di Assistenza"] = {
1305655,
1305716,
},
["Sacche di Veleno Instabile"] = {
1305678,
1305710,
1305714,
1305717,
1305720,
},
["Distruzione Cosmetica"] = {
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
["Teletrasporto Supporto Berserker V2"] = {
1305707,
},
["Collezione: Maschera dei Mogu"] = {
1305708,
},
["Contorsione Disperata"] = {
1305709,
},
["Marchio del Titano Oscuro"] = {
1305711,
},
["Collezione: Maschera della Strega"] = {
1305719,
},
["Angoscia Erratica"] = {
1305727,
},
["Collezione: Maschera dei Tol'vir"] = {
1305740,
},
["Piastrine Velenose"] = {
1305741,
1305744,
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
["[DNT] Squirrel Charge"] = {
1305750,
1305751,
1305760,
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
1305773,
1305830,
1305837,
1305838,
},
["[DNT] Carry Squirrel Aura"] = {
1305780,
1305807,
},
["Ripristino del Frammento d'Anima"] = {
1305798,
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
["Discesa Insanguinata"] = {
1305821,
1305822,
1305825,
},
["Doomscale Spawned Fail Stage 02"] = {
1305823,
},
["Dardo Coagulante"] = {
1305826,
1305832,
1305833,
1307614,
},
["Urto Serpentino"] = {
1305851,
1305852,
},
["Malignità Ombrale"] = {
1305853,
},
["Malignità Detonante"] = {
1305854,
},
["Epurazione Instabile"] = {
1305877,
1305878,
1306086,
1308464,
1312967,
1316355,
1316356,
1316357,
},
["Raccolta Vivaio con Uova Sibilanti"] = {
1305879,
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
["Sussurri dall'Aldilà"] = {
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
["Prole Assetata di Sangue"] = {
1305933,
},
["[DNT] Large Rock Interact [2]"] = {
1305935,
},
["Turbine d'Ombra"] = {
1305945,
},
["Ricordo Dimenticato"] = {
1305951,
},
["Set: Completo da Strega Invernale"] = {
1305953,
},
["Stendardo dei Figli di Ula'tek"] = {
1305961,
},
["[DNT] Out of Combat AreaTrigger Aura"] = {
1305970,
},
["[DNT] Out of Combat Boulder Toss Periodic Aura"] = {
1305971,
},
["Ghiozzo Melmoso"] = {
1305972,
1305984,
},
["Teschio Ridacchiante"] = {
1305973,
1305985,
1309188,
},
["Storione Grottesco"] = {
1305975,
1305986,
},
["Platessa Multiocchio"] = {
1305976,
1305987,
},
["Nuclei del Vuoto Nebulosi"] = {
1305977,
},
["Pesce Trombetta Bicefalo"] = {
1305978,
1305988,
},
["Rana Pescatrice Spregevole"] = {
1305979,
1305989,
},
["Simbolo degli Stormi dei Draghi"] = {
1305981,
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
["[DNT] Uncoiling"] = {
1306010,
},
["[DNT] Soul Transfer"] = {
1306012,
},
["Set: Completo da Strega Scarlatta"] = {
1306013,
},
["Attivazione Incantesimo Test"] = {
1306018,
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
["[DNT] Pathway Visual"] = {
1306066,
},
["Colpo d'Ala Selvaggio"] = {
1306074,
},
["Implosione Isolata"] = {
1306077,
1309532,
1309535,
},
["[DNT] Fairy Controller"] = {
1306091,
},
["Vigore Rinnovato"] = {
1306118,
},
["Cadavere Calcificato"] = {
1306119,
1318329,
},
["Titolo: Fedele della Luce"] = {
1306123,
1307647,
},
["Segnale Rimozione Sollevazione"] = {
1306130,
},
["Morsa"] = {
1306132,
1306134,
},
["Terreno Necrotico"] = {
1306135,
},
["[DNT] Orweyna Grant EAB"] = {
1306146,
1306148,
1306149,
},
["Potere Divino: Tempesta"] = {
1306159,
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
["[DNT] Trigger Orweyna VO Encounter Fail"] = {
1306196,
},
["Zanna Strisciante"] = {
1306197,
},
["[DNT] Trigger Orweyna VO Player Killed"] = {
1306198,
},
["[DNT] Sounding"] = {
1306215,
1306238,
},
["Adunata dell'Antenato"] = {
1306220,
},
["Mangiatrice Disordinata"] = {
1306226,
1306227,
1306307,
1306330,
1306345,
},
["Espulsione di Decadimento"] = {
1306231,
1306233,
1306244,
1306254,
1306261,
},
["Not USED"] = {
1306236,
},
["[DNT] Find Walkable Pup - Perm"] = {
1306255,
},
["Evocazione: Eco di Azta'rec"] = {
1306256,
},
["Grazia di Kulzi"] = {
1306259,
1306260,
},
["Portata Scala"] = {
1306263,
},
["Raccolta Pilastro dell'Altare Zannuto"] = {
1306276,
},
["Passi Pesanti"] = {
1306278,
1306279,
},
["Nuovi Veleni"] = {
1306290,
},
["Veleno Contorto"] = {
1306293,
1306295,
1306298,
1306306,
1306310,
},
["[DNT] Pong"] = {
1306296,
},
["[DNT] Doorway"] = {
1306302,
},
["[DNT] Bone Pile Boundary Trigger"] = {
1306313,
},
["Set: Divisa del Dragofalco Maledetto dal Veleno"] = {
1306321,
},
["Distruzione Uova della Piattaforma Centrale"] = {
1306334,
},
["[DNT] Talking - Stage 02"] = {
1306343,
},
["Detonazione Marcia"] = {
1306347,
},
["Nessun Supporto"] = {
1306348,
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
["Possessione Ciotola"] = {
1306365,
},
["Bowl Vehicle Visuals [DNT"] = {
1306367,
},
["Spill [UNUSED]"] = {
1306377,
},
["Fame Nascente"] = {
1306382,
1306383,
},
["Cucciolo Unto"] = {
1306387,
1306388,
},
["Uovo Unto"] = {
1306389,
1316950,
},
["Dita di Burro"] = {
1306393,
},
["Impresa Iniziata"] = {
1306395,
},
["Fuoco Discordante"] = {
1306413,
1306414,
1306415,
},
["Completamento Missione \"Potenziale prismatico\""] = {
1306427,
},
["[DNT] Ghostly Visage"] = {
1306435,
},
["Possessione Torcia"] = {
1306436,
},
["Torch Vehicle Visuals [DNT"] = {
1306439,
},
["Raccolta Pergamena dei Tortolliani Perduta"] = {
1306457,
},
["[DNT] Talking - Stage 03"] = {
1306479,
},
["[DNT] Talking - Stage 04"] = {
1306481,
},
["Maleficio: Dragofalco"] = {
1306489,
1306491,
1307029,
},
["Raccolta Pino di Zul'aman"] = {
1306493,
},
["Raccolta Lama del Mastro Forgiatore Amani"] = {
1306496,
},
["Raccolta Rastrelliera del Mastro Forgiatore Amani"] = {
1306497,
1306559,
},
["Raccolta Trota di Cantoeterno Incantata"] = {
1306500,
},
["Raccolta Arpione degli Amani a Spirale"] = {
1306501,
1306566,
},
["Raccolta Bottiglia del Buon Capitano"] = {
1306502,
},
["Raccolta Lampada da Campo di Eterlume"] = {
1306503,
1306570,
},
["Raccolta Lapislazzuli degli Amani Penetrante"] = {
1306504,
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
1306509,
1306587,
},
["Raccolta Bacheca Ittica"] = {
1306510,
1306589,
},
["Raccolta Lenzuola Arrotolate"] = {
1306511,
},
["Raccolta Sacca a Tracolla dei Tortolliani"] = {
1306512,
1306595,
},
["[DNT] Increase Drumming"] = {
1306548,
1306593,
},
["[DNT] Er'inye Quest Complete"] = {
1306552,
1306577,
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
["Ghigliottina Perfezionata"] = {
1306624,
},
["Tintura degli Alloggi Viola"] = {
1306629,
},
["Frammento Maledetto dal Veleno"] = {
1306630,
},
["12.1 Ulatek - L01 - Ground Pearl - Aura"] = {
1306633,
},
["Scarica di Zannavenefica"] = {
1306639,
},
["Tintura degli Alloggi Nera"] = {
1306642,
},
["Serpente Sconfitto"] = {
1306643,
},
["[DNT]Zul'jan Transform"] = {
1306649,
},
["[DNT]Zul'jan Transform Amani Nuke"] = {
1306652,
},
["Amuleto di Naj'kula"] = {
1306654,
1306655,
1306656,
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
["Richiamo dell'Onda"] = {
1306673,
1306674,
1309613,
},
["Rilevatore d'Urto"] = {
1306688,
1310034,
1311983,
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
["Registro dei Tortolliani"] = {
1306716,
},
["Combinazione Frammenti di Maschera dei Troll Malefica"] = {
1306733,
},
["Raccolta Murale \"Evocazione di Ula'tek\""] = {
1306738,
},
["[DNT]Mor'zahi Possession"] = {
1306741,
1306745,
},
["Totem Maligno"] = {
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
["Raccolta Tazza da Tè dei K'areshi"] = {
1306767,
},
["Raccolta Calice di Roccia dei Draenei"] = {
1306771,
},
["Portale per l'Ammasso"] = {
1306774,
},
["Carica con Salto sulla Destinazione"] = {
1306782,
},
["[DNT]Beams To Coffins"] = {
1306791,
},
["Tintura degli Alloggi Blu"] = {
1306796,
},
["Tintura degli Alloggi Marrone"] = {
1306797,
},
["Tintura degli Alloggi Verde"] = {
1306799,
},
["Tintura degli Alloggi Arancione"] = {
1306801,
},
["Tintura degli Alloggi Rossa"] = {
1306802,
},
["Tintura degli Alloggi Bianca"] = {
1306803,
},
["Tintura degli Alloggi Gialla"] = {
1306804,
},
["Sigillo di Halazzi"] = {
1306805,
1313741,
},
["Sigillo di Nalorakk"] = {
1306806,
1313739,
},
["[DNT] Punch Tree"] = {
1306807,
},
["Sigillo di Jan'alai"] = {
1306808,
1313724,
},
["[DNT]Mummy Spawning"] = {
1306809,
},
["Burrasca Imminente"] = {
1306822,
},
["Venti Rigeneranti"] = {
1306823,
},
["Scarica di Emersione"] = {
1306830,
1306831,
},
["Raccolta Murale \"Furia dell'Incatenata\""] = {
1306832,
},
["Energia del Vuoto Instabile"] = {
1306834,
1306842,
1306843,
1306867,
},
["Raccolta Murale \"La Fame Si Risveglia\""] = {
1306839,
},
["Rituale Totemico"] = {
1306844,
},
["Conchiglie Perforanti"] = {
1306848,
1306849,
1306850,
1306851,
},
["Impeto Tossico"] = {
1306852,
1306853,
},
["Raggio Tossico"] = {
1306854,
1306855,
1306856,
},
["Perdita di Controllo"] = {
1306861,
},
["Pozione del Ritorno Velenoso"] = {
1306865,
1307435,
},
["Infestato dal Vuoto"] = {
1306868,
},
["Infestazione del Vuoto"] = {
1306869,
1307016,
},
["Pergamena dei Tortolliani Lacera"] = {
1306870,
},
["Tempesta Sanguigna"] = {
1306872,
1306876,
1313532,
1313533,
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
["Borgodoro"] = {
1306886,
},
["[DNT]Zul'jan Sacrifice Nova"] = {
1306887,
},
["Fase 2 - Fine"] = {
1306904,
},
["Sepulcra"] = {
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
["Posizionamento Accampamento di Lunargenta"] = {
1306929,
},
["Ricordo del Passato di Lunargenta"] = {
1306938,
},
["Stendardo Illustre del Campione Velenoso"] = {
1306978,
},
["[DNT] Earth Empower Beam to Shaman"] = {
1306986,
},
["[DNT] Summon Secret Souvenir 26"] = {
1306995,
},
["Pesce Piccolo"] = {
1306999,
1307046,
},
["SCIAMI!"] = {
1307010,
},
["[DNT] Masked"] = {
1307012,
},
["Élite Aqir"] = {
1307015,
},
["Tessitela"] = {
1307017,
},
["[DNT]Orweyna Transform"] = {
1307034,
},
["Effetti Nascita dello Spirito"] = {
1307041,
},
["[DNT] Melee Damage Down"] = {
1307064,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman, Long Ramp, Right: Periodic"] = {
1307069,
},
["Condimento Piccante"] = {
1307078,
},
["Saccheggio delle Armi"] = {
1307085,
},
["Urto del Guardamorte"] = {
1307088,
},
["Peso della Bramosia"] = {
1307091,
},
["[DNT] Stir Pot"] = {
1307094,
},
["Cieli Devastanti"] = {
1307102,
1307108,
1307113,
1307142,
1307150,
},
["Infusione Velenosa Superiore"] = {
1307114,
1307115,
},
["Artiglio Marcescente"] = {
1307119,
1307120,
},
["Evocazione: Cobra"] = {
1307122,
1307147,
},
["Scarica Viscosa"] = {
1307134,
1307138,
1307146,
},
["Echi Spettrali"] = {
1307139,
1307143,
},
["Alacrità del Predatore"] = {
1307141,
},
["Imperturbabile"] = {
1307145,
},
["Jeytha Dummy 02 (DNT)"] = {
1307149,
},
["Labyrinth Seamless Transfer Screen Effect (DNT)"] = {
1307158,
},
["Testi Ampollosi"] = {
1307164,
1307180,
},
["Ventaglio di Zanne"] = {
1307169,
1307280,
},
["Quiete Magniloquente"] = {
1307194,
1307196,
},
["Impronta del Tellurico"] = {
1307202,
1307205,
},
["[DNT] Candle"] = {
1307219,
1307651,
},
["Cosmetic Holy Healing Touch Effect (Self)"] = {
1307249,
},
["Assalto Castigante"] = {
1307281,
},
["Annientamento del Velo del Vuoto"] = {
1307283,
1307323,
},
["Raggio Tagliafaglia"] = {
1307304,
1307422,
1307434,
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
["Faccia Avvolta da Ragnatele"] = {
1307353,
},
["Trigger Jeytha 02"] = {
1307355,
},
["TOGLIETEMELA!"] = {
1307357,
},
["Niente Più di un Grido"] = {
1307360,
},
["Istinti Omicidi"] = {
1307361,
},
["Tessitura Ragnatela"] = {
1307368,
},
["Gocciolamento"] = {
1307374,
1307378,
1307380,
1307381,
},
["[DNT] Ignited"] = {
1307377,
},
["Accensione torcia"] = {
1307379,
},
["Coda per il Cuore di Ula'tek"] = {
1307382,
},
["[DNT] Taplist Participant Ping"] = {
1307413,
},
["[DNT] Nearby Players are Active"] = {
1307414,
1307415,
},
["Tutto Pagato"] = {
1307424,
},
["[DNT] Fare Paid - Hub"] = {
1307429,
},
["Massacro Fervido"] = {
1307438,
1307539,
1307540,
1307542,
1307550,
1312370,
1312371,
1312372,
1312373,
1312374,
},
["Falange Militante"] = {
1307440,
1308807,
1320422,
1320468,
1320886,
},
["Inno degli Imperituri"] = {
1307441,
1307522,
1307523,
1307524,
1307525,
1307528,
},
["Pietra Velenosa Insidiosa"] = {
1307442,
},
["[DNT] Fare Paid - East"] = {
1307456,
},
["Abilita Impresa"] = {
1307458,
},
["[DNT] Fare Paid - Center"] = {
1307459,
},
["Raffinamento Vetro Cristallino |A:Professions-ChatIcon-Quality-12-Tier2:20:20|a"] = {
1307462,
},
["Raffinamento Pietra Ammantata di Vespro |A:Professions-ChatIcon-Quality-12-Tier2:20:20|a"] = {
1307466,
},
["Rovina del Signore del Maleficio"] = {
1307470,
},
["[DNT] Amani Windcaller Crouching"] = {
1307472,
},
["Pestatore Tonante"] = {
1307476,
},
["[DNT] Spiritwalk Cosmetic Ping"] = {
1307477,
},
["12.1.5 Labyrinth - Breakable - Ice Wall - ZGS"] = {
1307495,
},
["Rottura Muro di Ghiaccio"] = {
1307533,
},
["12.1 Delves - TwilightsBlade01 - V04 - Boss: Spawn [FX]"] = {
1307534,
},
["[DNT] Puck Root"] = {
1307541,
},
["Maschera Bruciante"] = {
1307545,
1307548,
},
["Colpi Spirituali"] = {
1307557,
1307563,
1307588,
1307595,
1307596,
},
["[DNT] Convert Water to Corruption"] = {
1307559,
},
["Avvelenamento di Massa"] = {
1307567,
},
["Barriera Spiranima"] = {
1307578,
1307650,
},
["Campana Piumata"] = {
1307581,
1307582,
},
["Rigurgito Bruciante"] = {
1307600,
1307603,
},
["Evoluto"] = {
1307602,
},
["Guscio Nocivo"] = {
1307612,
1307613,
1307617,
},
["Raccolta Trofeo del Cacciatore Aqir"] = {
1307620,
},
["Uova Frementi"] = {
1307633,
},
["[DNT]Kings' Rest Teleport To Entrance"] = {
1307634,
},
["Innocuo"] = {
1307636,
},
["Influenza della Nemesi"] = {
1307638,
},
["Purificatore Latente"] = {
1307640,
1307641,
1307767,
},
["[DNT] Energy Generation"] = {
1307642,
1307708,
},
["(DNT) Vaults of Atal'Utek"] = {
1307645,
},
["Lama della Matriarca dei Cavalieri del Sangue"] = {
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
["[DNT] Energy Nil"] = {
1307709,
},
["[DNT] Play Music"] = {
1307744,
1308015,
1308016,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Missile, Poison"] = {
1307756,
},
["Campi d'Addestramento dell'Arena"] = {
1307766,
},
["Push Actionset - Send Event [DNT"] = {
1307769,
},
["Fondina per Ascia Affilata"] = {
1307775,
1307776,
1307781,
},
["[DNT] Invisible Relocate"] = {
1307777,
1307783,
},
["Trasferimento Oscuro"] = {
1307795,
},
["Jeytha Dummy 03 (DNT)"] = {
1307821,
},
["Caccia Velenosa"] = {
1307823,
},
["Volatilità Traboccante"] = {
1307833,
},
["Scorzetta"] = {
1307843,
},
["Jeytha Dummy 04 (DNT)"] = {
1307844,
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
["Missioni Mondiali sull'Isola Serpeggiante"] = {
1307877,
},
["Errore del Rituale"] = {
1307878,
},
["Tortollan Endeavor [DNT]"] = {
1307884,
},
["Kobold Endeavor [DNT]"] = {
1307886,
},
["Urto Vorace"] = {
1307894,
1307899,
1307915,
1310413,
},
["[DNT] Uncoiling Energy - Rite Controller"] = {
1307898,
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
1307910,
1317036,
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
1307922,
1307923,
},
["Libro di Storie"] = {
1307925,
},
["Celerità Maledetta dal Veleno"] = {
1307927,
1307928,
},
["Murloc di Peluche"] = {
1307929,
},
["Passa il Peluche"] = {
1307930,
1307932,
},
["Gioia"] = {
1307933,
},
["Gioioso"] = {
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
["Encomio di Abdumati"] = {
1308010,
},
["Pietra di Gral Liscia e Viscida"] = {
1308012,
},
["Salmone di Mezzanotte da 22 Chili"] = {
1308013,
},
["Pinnavuota Marcescente"] = {
1308014,
},
["Gestazione di Massa"] = {
1308036,
1308037,
1308038,
},
["Covata Serpeggiante"] = {
1308039,
1308040,
1308391,
},
["[DNT] Cursed Curios - Scenario Entry - Scourge"] = {
1308062,
},
["Spinta di Massa"] = {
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
["Scavaterra Aqir"] = {
1308083,
},
["Summon Affixes (DNT)"] = {
1308086,
},
["Colpo Basso Avvelenato"] = {
1308100,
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
["Scelta Modificatore"] = {
1308126,
},
["Test Fire Dest Cone"] = {
1308134,
},
["Test Fire Target Cone"] = {
1308135,
},
["Demoni Tessitela"] = {
1308139,
},
["Citotossina"] = {
1308148,
},
["Jeytha Dummy 07 (DNT)"] = {
1308150,
},
["Condotto del Sogno"] = {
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
["Malizia di Rappresaglia"] = {
1308311,
1308321,
1308323,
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
["Incitazione della Stirpe"] = {
1308355,
1308356,
1308481,
1308482,
},
["Vescovo del Sangue"] = {
1308368,
1322480,
1329151,
},
["Scarica Viscerale"] = {
1308385,
1308386,
1308389,
},
["Zainorazzo di Bullonaccio Fuori Fase"] = {
1308395,
},
["Chiamata Risposta"] = {
1308399,
1308647,
},
["Jetpack (With Flames - Cast From Vehicle)"] = {
1308407,
},
["Annullamento: Zaino a Reazione"] = {
1308408,
},
["12.1.5 - Aqir Invasions - Set Player Data Element Account - Scenario 01 Complete"] = {
1308417,
},
["12.1.5 - Aqir Invasions - Set Player Data Element Account - Scenario 02 Complete"] = {
1308421,
},
["12.1.5 - Aqir Invasions - Set Player Data Element Account - Scenario 03 Complete"] = {
1308422,
},
["12.1.5 - Aqir Invasions - Set Player Data Element Account - Scenario 04 Complete"] = {
1308423,
},
["12.1.5 - Aqir Invasions - Set Player Data Element Account - Scenario 05 Complete"] = {
1308424,
},
["12.1.5 - Aqir Invasions - Set Player Data Element Account - Scenario 06 Complete"] = {
1308425,
},
["[DNT]Zul'jan Jump Charge"] = {
1308428,
1308431,
1308436,
},
["Missione dei Campi d'Addestramento"] = {
1308434,
1308654,
},
["[DNT]Malacrass Intro"] = {
1308443,
},
["[DNT]Malacrass Transform"] = {
1308444,
},
["Ascoltatore"] = {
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
["Filo di Lama Avvelenato"] = {
1308512,
1308518,
},
["Guardiano Selvaggio Spiritico"] = {
1308522,
},
["[DNT] Ral'kala Treasure Table Push"] = {
1308525,
},
["Maledizione Espulsa"] = {
1308538,
1308549,
1308566,
},
["[DNT] Push Action Set Check"] = {
1308541,
1308545,
},
["Fossa del Massacro"] = {
1308544,
},
["Assorbimento Maledizione"] = {
1308552,
},
["[DNT] Normal + Hard Unlock"] = {
1308554,
},
["Scaglia di Scheggia d'Ombra"] = {
1308559,
1308745,
},
["Anim Replace - State_Ready1H"] = {
1308575,
},
["[DNT] Boss 2 Trash Creatures Stop Fighting WS"] = {
1308579,
},
["Ira Districata"] = {
1308583,
1308711,
},
["Pozione della Non Morte Liquida"] = {
1308590,
1308593,
1308594,
},
["Gelo Antico"] = {
1308598,
},
["[DNT] Eat Heart"] = {
1308606,
},
["Apparizione Gioielli"] = {
1308613,
},
["Gelo Rinvigorente"] = {
1308624,
},
["Crescita Gigante - 300%"] = {
1308642,
},
["Radici Scavasangue"] = {
1308655,
},
["Sangue degli Dei Antichi"] = {
1308670,
1316679,
},
["Frammento dell'Eclissi"] = {
1308671,
1308672,
1308673,
1308674,
1314849,
},
["Fulgore Perduto"] = {
1308675,
},
["Distintivo Maledetto degli Spiranima"] = {
1308693,
},
["Gelo Snervante"] = {
1308699,
},
["Germogli Spirituali"] = {
1308717,
},
["Massacro Radicafuria"] = {
1308722,
1308737,
1308747,
},
["Immunità Boss dell'Incursione - Effetto d'Immunità all'Epurazione"] = {
1308723,
},
["Birra dell'Aldilà"] = {
1308734,
},
["Espulsione Maledizione"] = {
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
["Famiglio della Maschera Malefica Bruciante"] = {
1308804,
},
["Evocazione: Famiglio della Maschera Malefica Bruciante"] = {
1308805,
},
["Scudo di Radici"] = {
1308826,
},
["Sovraffaticamento"] = {
1308827,
},
["Esca Snervante"] = {
1308829,
},
["[DNT]Tortollans Spawn Checker"] = {
1308840,
},
["Exit Ghost Vehicle - Aura Check Cover Spell [DNT]"] = {
1308848,
},
["Annullamento Pioggia di Sangue"] = {
1308871,
},
["Portale del Nulla"] = {
1308872,
1308873,
1308874,
1308878,
1308879,
1310702,
},
["Schegge del Nulla"] = {
1308880,
1308881,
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
["Rimozione Sfinimento"] = {
1308938,
},
["[DNT] Decor Proxy"] = {
1308941,
},
["[DNT] Heart Beam"] = {
1308948,
1308950,
1308954,
},
["Sacchetto Corroso di Sottomonete delle Scorribande"] = {
1308957,
},
["Famiglio della Maschera Malefica Gelida"] = {
1308967,
1309122,
},
["Famiglio della Maschera Malefica Tonante"] = {
1308968,
},
["Evocazione: Famiglio della Maschera Malefica Tonante"] = {
1308972,
},
["Evocazione: Famiglio della Maschera Malefica Gelida"] = {
1308981,
1309121,
},
["Venti Gelidi di Atal'utek"] = {
1308984,
},
["Generic Spell"] = {
1308998,
1313420,
1313667,
1314381,
1314387,
1314394,
1314397,
1314434,
1314435,
1314451,
1314534,
1314535,
1314536,
1314537,
1314538,
1314539,
1314844,
1314909,
1315222,
1315223,
1315224,
1315225,
1315525,
1315786,
1315787,
1316706,
1316707,
1316739,
1316793,
1316795,
1316796,
1316798,
1317008,
1317009,
1317010,
1317287,
1317289,
1317568,
1318271,
1318272,
1318313,
1318382,
1319361,
1320151,
1320152,
1320167,
1320168,
},
["Stretta Inesorabile"] = {
1309006,
1309008,
},
["Poltiglia Persuasiva"] = {
1309022,
},
["Artigli Spruzzanti"] = {
1309040,
1309055,
1309056,
},
["Richiamo del Veleno"] = {
1309057,
},
["Interruzione Epurazione"] = {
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
["Candela Amante dei Colori"] = {
1309097,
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
["Castone dell'Orefice Velenoso"] = {
1309139,
1309156,
1309157,
1309160,
},
["[DNT] God Ray"] = {
1309155,
},
["Suggerimento"] = {
1309167,
},
["[DNT] Cursed Energy Deposited"] = {
1309173,
},
["Secrezione Caustica"] = {
1309174,
1309211,
1309218,
1309235,
},
["Piccolo Cumpà"] = {
1309175,
},
["Cisti Virulenta"] = {
1309255,
},
["Schianto Sismico"] = {
1309260,
1309264,
},
["Pietra Velenosa Ascendente"] = {
1309282,
},
["Guardia del Comandante"] = {
1309284,
1309285,
1318214,
1318215,
1318218,
},
["Velenforgiato Ascendente"] = {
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
["[DNT] [AUTOGEN] Collect 12PH_Leg_Book_Troll_03.M2"] = {
1309301,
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
["Talismano dell'Inversione"] = {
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
["Scopa da Strega Invernale"] = {
1309340,
},
["Tempesta dello Sciame"] = {
1309352,
1309361,
1309367,
1309383,
},
["[DNT]B'faloh Comforted"] = {
1309362,
},
["[DNT] Portal Part 1"] = {
1309363,
},
["12.1.5 - Aqir Invasions - Set Player Data Element Character - Final Boss Kill"] = {
1309365,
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
["Soffocamento Serpente"] = {
1309387,
},
["Inversione del Rituale"] = {
1309390,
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
["ESP dei Viaggi nel Labirinto"] = {
1309409,
},
["[DNT] Torch 2. Blue Flame"] = {
1309411,
},
["Tornado Virulento"] = {
1309415,
1309416,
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
["Frammento di Scudo del Portaluce"] = {
1309434,
1309441,
1309526,
1309682,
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
["Patina Nociva"] = {
1309471,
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
["Immagini Rifrattive"] = {
1309497,
},
["Pietre Velenose Ascendenti"] = {
1309508,
},
["[DNT] Naga Boss - Entrance Spell 01 - Landing"] = {
1309510,
},
["[DNT] Naga Boss - Entrance Spell 02"] = {
1309516,
},
["Peculiare"] = {
1309519,
},
["[DNT] Inverted Infusion Totem"] = {
1309528,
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
["Pacchetto Guerrafondaio di Emblemi della Nebbia dell'Eroe"] = {
1309600,
},
["Pacchetto Guerrafondaio di Emblemi della Nebbia del Veterano"] = {
1309609,
},
["[DNT] Necro Beam Sky Pillar"] = {
1309626,
},
["Furia degli Hash'ey"] = {
1309632,
},
["Pulizia Pesce"] = {
1309656,
},
["Raccolta Murale \"Sguardo Maledetto di Ula'tek\""] = {
1309657,
},
["Furia Corrotta"] = {
1309670,
},
["Raccolta Barricata del Difensore Velenoso"] = {
1309683,
},
["Evocazione: Mutagenitore Minaccioso - Solo Suono"] = {
1309707,
},
["[DNT] Binding Snare"] = {
1309716,
},
["Marchio di Halazzi"] = {
1309717,
},
["Mutazione Virulenta"] = {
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
["Inginocchiamento e Possesso Torcia"] = {
1309750,
},
["Veleno Mutagenico"] = {
1309758,
1309759,
1309953,
1309956,
1309959,
1310498,
1310691,
},
["Giustizia della Luce"] = {
1309762,
1309766,
1309782,
},
["Rifrazione"] = {
1309786,
1309787,
},
["Rifazione Amplificata"] = {
1309793,
},
["Tame Beast - DEBUG"] = {
1309800,
},
["Resti Disturbanti"] = {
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
["Vittoria Benedetta"] = {
1309826,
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
["Supporto per Pensierini"] = {
1309839,
},
["Rito della Fiamma di Jan'alai"] = {
1309844,
},
["Dardo Letale"] = {
1309845,
1315058,
},
["ESP dei Viaggi nelle Scorribande"] = {
1309854,
},
["Ping Er'inye [DNT]"] = {
1309859,
},
["Sigillo dell'Eclissi Incombente"] = {
1309868,
},
["Impedimento della Fine"] = {
1309909,
1309963,
},
["Reagente Rituale"] = {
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
["Ruggito Frigido"] = {
1309919,
},
["[DNT] [NYI] Consecutive Bounce Count"] = {
1309920,
},
["[DNT] Fungal Missile"] = {
1309921,
1309922,
},
["Applicazione Reagente"] = {
1309923,
},
["Raccolta Ammalianti Ricordi del Mare"] = {
1309929,
},
["Ghigliottinato"] = {
1309940,
1309944,
},
["Raccolta Custodia della Pergamena dei Tortolliani Protetta"] = {
1309942,
},
["Inverno Avverso"] = {
1309947,
1309951,
1309964,
},
["Raccolta Prima Bozza del Cercatore"] = {
1309948,
},
["[DNT] MawPowerTest"] = {
1309954,
},
["Ripulitura Fuoriuscite di Cera"] = {
1309960,
},
["Cera Ripulita"] = {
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
["Disturbo delle Ossa"] = {
1309983,
},
["[DNT] Summon Cursed Spirit"] = {
1309984,
},
["[DNT] Summon Uncursed Spirit"] = {
1309985,
},
["Elisir Mutante"] = {
1310012,
1310271,
},
["[DNT]Sarcophagus Room Door Open"] = {
1310016,
},
["Maledizione Distorta"] = {
1310017,
},
["Aiuto del Guardiano Antico"] = {
1310018,
},
["Inseguimento Impazzito"] = {
1310019,
},
["[DNT]Assign Left Doors With Entry String ID"] = {
1310024,
},
["Rottura della Reliquia"] = {
1310027,
1310028,
1310031,
1311587,
},
["Maschera Sinistra"] = {
1310032,
},
["Teletrasporto (Abbandono Combattimento)"] = {
1310035,
1310036,
1310037,
1310634,
},
["Teletrasporto (Successo in uno Scontro)"] = {
1310038,
1310039,
1310040,
},
["Esca Lugubre"] = {
1310061,
},
["[DNT] Necro Fade"] = {
1310065,
},
["Sciame di Stirpeacida"] = {
1310088,
},
["Daakajin Health Trigger"] = {
1310108,
},
["Barricata Settentrionale degli Amani"] = {
1310125,
},
["Bengala di Tracciamento"] = {
1310127,
1310130,
},
["Battaglia"] = {
1310134,
},
["[DNT] Book Channel"] = {
1310135,
},
["Avamposto Orientale degli Amani"] = {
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
["[DNT] Spirit Walk Cover"] = {
1310217,
},
["Altare della Corrosione"] = {
1310218,
},
["[DNT] Check Cursed Status"] = {
1310220,
},
["[DNT] Warm Hands"] = {
1310231,
},
["Pietra del Ritorno Alvearide"] = {
1310234,
},
["[DNT] Zul'jan Mod Scale"] = {
1310235,
},
["[DNT] Zul'jan Remove Mod Scale"] = {
1310237,
},
["Trasformazione Pietra del Ritorno Alvearide"] = {
1310241,
},
["[DNT] Read Book, Standing"] = {
1310246,
},
["Ricongelamento Rapido"] = {
1310248,
},
["Spada della Fenice Luminescente"] = {
1310252,
1310255,
1310258,
},
["Mistura Incompleta"] = {
1310259,
},
["[DNT] Herald Boss - Player Effects"] = {
1310273,
},
["[DNT] Herald Boss - Entrance Spell 01 - Boss Cast"] = {
1310279,
},
["Fiamme di Ula'tek"] = {
1310287,
},
["[DNT] Herald Boss - Entrance Spell 02 - Boss Void Visual"] = {
1310298,
},
["Apparizione Bottino"] = {
1310312,
},
["Vuoto Guaritore"] = {
1310324,
},
["Rimozione Scene"] = {
1310351,
},
["Atrofia Tossica"] = {
1310358,
1310547,
1310666,
1310974,
},
["Segrete di Atal'utek"] = {
1310359,
},
["Missioni Ripetibili"] = {
1310375,
},
["[DNT] 12.1 - Housing - Endeavor - The Ringing Deeps - Teleport (REM)"] = {
1310379,
1313457,
1313458,
1313464,
1313465,
},
["Modificatore Velocità 100%"] = {
1310383,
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
1310830,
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
["Potere Devastante"] = {
1310414,
},
["[DNT] Cleaning Supplies Acquired"] = {
1310419,
},
["Impostazione Amichevole"] = {
1310432,
},
["Runa Vantus: Invocatrice dell'Onda Nymrissa"] = {
1310437,
1310439,
},
["Ghost Visual Cosmetics"] = {
1310452,
},
["Spirit Burst [DNT]"] = {
1310464,
},
["[DNT] Channel Necromancy"] = {
1310465,
},
["Luce Minore di Jan'alai"] = {
1310471,
},
["[DNT] Enervating Chill Blocker"] = {
1310472,
},
["[DNT] Fear the Light"] = {
1310475,
},
["Frammenti Esplosivi"] = {
1310487,
1310488,
1310489,
},
["Cascata Tossica"] = {
1310511,
},
["[DNT] Cancel Jeytha Aura"] = {
1310537,
1310538,
1310539,
1310540,
1310541,
1310542,
},
["Azzeramento Scontro con Mannoroth"] = {
1310545,
},
["Richiamo dello Skardyn"] = {
1310549,
},
["Lacca Velenosa del Conquistatore"] = {
1310575,
},
["Smalto Velenoso del Conquistatore"] = {
1310578,
},
["[DNT] Cancel Eligible for Storytime"] = {
1310618,
},
["Arsenale: Armi della Squadra d'Esplorazione Sette"] = {
1310620,
},
["Send Event - Boon Missile"] = {
1310626,
},
["[DNT] Icy Ghost Aura"] = {
1310635,
},
["Campi d'Addestramento"] = {
1310637,
},
["[DNT] Spawn In Ice Block"] = {
1310664,
},
["Preparazione del Sangue"] = {
1310665,
},
["Preparazione del Fuoco"] = {
1310670,
},
["Preparazione dell'Ombra"] = {
1310672,
},
["Reclutamento Gelido"] = {
1310674,
1310682,
1310688,
},
["[DNT] Herald Boss - Entrance Spell 03 - Boss Essence Visual"] = {
1310685,
},
["Faretra della Squadra d'Esplorazione Sette"] = {
1310689,
},
["Folgori Statiche"] = {
1310692,
1310693,
},
["Risonanza Malevola"] = {
1310732,
1310733,
1310734,
1310744,
1312132,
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
["Colpi Pesanti"] = {
1310754,
1310755,
},
["Energia Necrotica"] = {
1310756,
1310757,
1310758,
},
["Raccolta Lacrima di Jan'alai"] = {
1310768,
},
["Trasporto Lacrima di Jan'alai"] = {
1310771,
1327707,
},
["Antipasto Croccante"] = {
1310824,
1310825,
},
["Pietra del Ritorno Maledetta dai Boschi"] = {
1310840,
},
["[DNT] Corrosive UI Test"] = {
1310896,
},
["Zuppa Splendida"] = {
1310952,
1310955,
},
["Ammasso Saporito"] = {
1310956,
1310957,
},
["Raccolta Tappeto di Pelle di Zevra"] = {
1310965,
},
["Completamento Missione - Sblocco Pietra Velenosa"] = {
1310970,
},
["[DNT] AI - Advert - Aura - Start Chase"] = {
1310972,
},
["Dolce Tremolante"] = {
1310977,
1310978,
},
["Anello della Morte"] = {
1310985,
1310986,
1310987,
1310988,
},
["Maschera del Loa Orso"] = {
1311005,
},
["Maschera del Loa Lince"] = {
1311006,
},
["Maschera del Loa Dragofalco"] = {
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
["Pesca Maledetta"] = {
1311030,
},
["[DNT] Malacrass Mask"] = {
1311036,
},
["Possessione di Hoji"] = {
1311066,
1311078,
},
["Raccolta Antico Tomo di Uldaman"] = {
1311069,
},
["Raccolta Statua Infranta di Uldaman"] = {
1311071,
},
["[DNT] I dropped you"] = {
1311076,
},
["Unghia Affilata"] = {
1311136,
},
["[DNT] I dropped you 2.0"] = {
1311188,
},
["[DNT] Energy To Zero"] = {
1311538,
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
["Zul'jan"] = {
1311566,
},
["[DNT] Credit Visual Cover"] = {
1311577,
},
["[DNT] Credit Visual"] = {
1311578,
},
["Vena di Morbo"] = {
1311600,
1311602,
1311609,
1317955,
},
["[DNT] AI Controller"] = {
1311636,
},
["Impeto Torrenziale"] = {
1311644,
1311679,
},
["Collect a Bunch of Rooms"] = {
1311707,
},
["Evocazione: Altare della Scorribanda"] = {
1311713,
},
["Globo del Disfacimento"] = {
1311726,
1311747,
1311750,
1311752,
},
["Detonazione del Disfacimento"] = {
1311730,
},
["Spolveratura Mani"] = {
1311761,
},
["Evocazione: Arciere Scheletrico"] = {
1311773,
},
["Eruzione di Ossa"] = {
1311774,
1311775,
},
["Maledizione della Cooperazione"] = {
1311795,
1311798,
1311800,
},
["Controllore del Collegamento della Maschera"] = {
1311796,
},
["Gestore della Battaglia"] = {
1311811,
1311813,
1311816,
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
["Circolo del Sangue"] = {
1311843,
1311861,
1311867,
1330825,
1330826,
1330827,
},
["Rianimazione Macellaio"] = {
1311846,
1311847,
},
["Colpo Laterale"] = {
1311848,
1311849,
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
["Rianimazione Non Morto"] = {
1311857,
1311860,
1314348,
1314357,
},
["Raccolta Pergamena Rituale da Parete Minacciosa"] = {
1311878,
},
["[DNT] THIS IS A TEST"] = {
1311905,
},
["Ondate Oscure"] = {
1311923,
1311933,
},
["Pietra del Ritorno del Tessiombre"] = {
1311934,
},
["Ingresso all'Incursione Abissi Velenosi in Modalità Storia"] = {
1311939,
},
["Raccolta Cassa Corrosiva"] = {
1311944,
},
["[DNT]Targeting CD"] = {
1311959,
},
["Abbuffata Edonista"] = {
1311969,
},
["Raccolta Racconto del Primo Capoguerra"] = {
1311970,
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
["Fase 2 Completata"] = {
1312000,
},
["Emote Casuale Schiacciata Uovo di Squamafunesta"] = {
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
["Luce di Jan'alai"] = {
1312018,
},
["[DNT] Shielded by Darkness"] = {
1312023,
},
["Ruggito dell'Anima"] = {
1312028,
},
["[DNT] Look At"] = {
1312029,
},
["Folgore della Fiamma"] = {
1312030,
},
["[DNT] Look At - AIAdvert - Social - Conversation Advertise"] = {
1312058,
},
["Prima Transizione"] = {
1312088,
1312094,
},
["[DNT] Wave Event bypass"] = {
1312100,
},
["Velo Spiritico"] = {
1312131,
},
["Annullamento Colore Barra del Mana - Sacro"] = {
1312135,
},
["[DNT] No More Spells"] = {
1312136,
},
["Acidi Esplosivi"] = {
1312138,
1312139,
1312140,
1312141,
1312142,
1312143,
},
["Contusione Risvegliante"] = {
1312146,
1312148,
},
["[DNT]Summon Half-Finished Mummy"] = {
1312147,
},
["Tuorlo Rancido"] = {
1312150,
},
["Raccolta Acchiappasogni Infuso d'Animum"] = {
1312186,
},
["[DNT] Shovel"] = {
1312239,
},
["[DNT] Lantern"] = {
1312247,
},
["Raccolta Pilone Forgialuce Schermato"] = {
1312254,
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
["Rivestimento Miasmatico"] = {
1312366,
},
["Lame Divine"] = {
1312377,
1312379,
1312382,
1312383,
},
["Postura d'Attacco"] = {
1312389,
},
["Purificazione delle segrete"] = {
1312393,
},
["Scudo Difettoso"] = {
1312409,
1317213,
1317215,
1317216,
},
["[DNT] Proximity Bubble"] = {
1312415,
},
["Sovraccarico Motore"] = {
1312418,
},
["Mascheramento Seguace"] = {
1312419,
1312422,
},
["Fuoco del Motore"] = {
1312420,
},
["[DNT] Shadow Tumor Lockout"] = {
1312421,
},
["Detonazione Sismica"] = {
1312423,
1312481,
1313027,
1313484,
},
["Infusione Finale [PH]"] = {
1312426,
},
["Preparazione Teletrasporto"] = {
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
["Ula'tek Death Cosmetic"] = {
1312638,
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
["Raccolta Oloschermo Decorativo dei Forgialuce"] = {
1312748,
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
["Rituale per Imbalsamazione"] = {
1312850,
},
["Raccolta Candela della Veglia delle Ombre Semplice"] = {
1312906,
},
["Varco dell'Anima"] = {
1312937,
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
["Osservazione Personaggio"] = {
1312989,
},
["Raccolta Cappello da Strega con Fibbia"] = {
1312990,
},
["Ira Impetuosa"] = {
1312998,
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
["Visuale Roccia"] = {
1313032,
1313485,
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
["[DNT] No Spells After Fight"] = {
1313122,
},
["Unità Oscura"] = {
1313123,
1313125,
1313126,
},
["Richiamo della Vindicaar"] = {
1313124,
},
["[DNT] Venom Channel"] = {
1313132,
1313133,
1313134,
},
["Sigillo Venefico"] = {
1313135,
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
["Marchio di Ula'tek"] = {
1313213,
},
["[DNT] Vignette - Anise Bromel"] = {
1313214,
},
["[DNT] Vignette - Katarina Ovinya"] = {
1313215,
},
["Raccolta Effige delle Frangicuore Minacciosa"] = {
1313216,
},
["[DNT] Cycle Scenario Propping"] = {
1313251,
},
["Frantumatore di Pietra"] = {
1313280,
},
["Saltatrice del Sogno Autunnale"] = {
1313284,
},
["[DNT] Teach Flightpaths"] = {
1313285,
},
["Kill Credit: Ula'tek Defeated"] = {
1313308,
},
["Bosco Cardoverde"] = {
1313323,
},
["Bosco della Corte Notturna"] = {
1313325,
},
["Lidoscuro"] = {
1313326,
1318344,
1318345,
},
["Spedizione di Sciagrigia"] = {
1313327,
},
["Tratti"] = {
1313331,
},
["Calderone di Squamafunesta"] = {
1313355,
},
["Guardiano dei Boschi Zampa Ombrosa"] = {
1313363,
},
["Grazia Sacra"] = {
1313377,
1313427,
1313430,
},
["Raccolta Pepe Spaventapasseri"] = {
1313383,
},
["Raccolta Testa del Cavaliere Raccapricciante"] = {
1313385,
},
["Gelo Raggelante"] = {
1313391,
1313393,
1313395,
},
["Sangue Assottigliato"] = {
1313422,
1314178,
1314273,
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
["[DNT] Fresh Meat Blood Decal"] = {
1313441,
},
["Manciata di Dolcetti"] = {
1313454,
},
["[DNT] Soloability Active"] = {
1313466,
},
["[DNT] VFX Ghost Gas Red"] = {
1313468,
},
["Squamainfetta Urlante"] = {
1313473,
},
["Carica Trivellante"] = {
1313492,
1313498,
1313501,
1313581,
1313631,
1313634,
1313637,
1320759,
},
["Ologiunzione dei Draenei"] = {
1313520,
},
["Forgia della Luce Splendente"] = {
1313521,
},
["Banco da Lavoro dell'Artigiano di Eredath"] = {
1313522,
},
["Rotolo Decorativo di Fontemagica"] = {
1313524,
},
["Recipiente dei Forgialuce Luccicante"] = {
1313525,
},
["Lampada di Argunite a Sospensione"] = {
1313526,
},
["Segnalatore di Richiamo dei Forgialuce"] = {
1313527,
},
["Veleno Ingerito"] = {
1313529,
},
["Incubi Vaganti"] = {
1313564,
1313565,
1313567,
},
["Demolizione Roccia"] = {
1313573,
},
["[DNT] Chop Wood"] = {
1313590,
},
["Raccolta Animafungo dei Silfi"] = {
1313595,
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
["[DNT] Bar Sweep"] = {
1313635,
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
["Gestazione Strisciante"] = {
1313754,
},
["Incantesimo Generico"] = {
1313755,
1313966,
},
["Veleno Ribollente"] = {
1313757,
1313758,
1315342,
1315343,
},
["Artigli di Akil'zon"] = {
1313759,
1313761,
1319080,
1319081,
},
["Piaga Atroce"] = {
1313769,
1316099,
},
["[DNT] Intro Sequence"] = {
1313780,
1313781,
1313782,
},
["Zampalesta Fungino Portaspore"] = {
1313788,
},
["Rifiuti Magici"] = {
1313800,
},
["Integrità della Barriera"] = {
1313802,
},
["Prosciugamento Barriera"] = {
1313803,
1313804,
},
["J'imothy"] = {
1313813,
},
["Apparizione: Borsa dell'Antico Custode di Chiavi"] = {
1313829,
1313830,
},
["Chiave e Lucchetto"] = {
1313845,
},
["Rapidità di Akil'zon"] = {
1313862,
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
["Ferocia di Nalorakk"] = {
1313875,
1313938,
},
["[DNT] Barrel Hold"] = {
1313877,
},
["[DNT] Dardo del Terrore"] = {
1313909,
},
["[DNT] set seat 1 - 01 AH"] = {
1313930,
},
["Sollievo dalla Fatica"] = {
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
["[DNT] Dissolving"] = {
1314284,
},
["Condotto del Vento Spirituale"] = {
1314332,
},
["Corda Vecchia"] = {
1314334,
1314360,
},
["Potenziamento Maligno"] = {
1314345,
},
["Condotto della Terra Spirituale"] = {
1314346,
},
["Condotto del Fuoco Spirituale"] = {
1314350,
1314351,
1327390,
1327392,
1327393,
1327394,
},
["Condotto della Nebbia Spirituale"] = {
1314353,
1314355,
},
["Rilascio Anima"] = {
1314358,
},
["Raccolta Lanterna da Muro d'Animum dei Silfi"] = {
1314361,
},
["Manto di Halazzi"] = {
1314367,
1314389,
1314390,
},
["[DNT] Bar Tend"] = {
1314385,
},
["Assalti del Falco"] = {
1314402,
1315100,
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
["[DNT] Fountain Channeling"] = {
1314518,
1314521,
},
["[DNT] Mod Max Health 99%"] = {
1314595,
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
["[DNT] Look At - AI - Advert - Kid - Social - Conversation Advertise"] = {
1314706,
},
["[DNT] Kid - Conversation Aura"] = {
1314710,
},
["[DNT] Wander"] = {
1314711,
},
["Set: Completo Leggendario di Rexxar"] = {
1314712,
},
["[DNT] Ritual Summon"] = {
1314714,
1314746,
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
["[DNT] Big Shield"] = {
1314740,
},
["Aggressione alla Deriva"] = {
1314745,
1314751,
},
["Armamenti dei Loa"] = {
1314756,
},
["[DNT] Den'Zara Death"] = {
1314757,
},
["Armamento Benedetto dei Loa"] = {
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
["Veleno Indurito"] = {
1314837,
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
["[DNT] Teach Taxi Node"] = {
1314843,
},
["Condotti dello Spirito Loa"] = {
1314910,
},
["Camere del Labirinto"] = {
1314915,
},
["Kindo'jan"] = {
1314916,
1318593,
},
["Furia Insanguinata"] = {
1314932,
},
["Potenza dei Loa"] = {
1314933,
},
["Grazia dei Loa"] = {
1314938,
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
["Manifestazione Maledetta"] = {
1315041,
},
["[DNT] Zzyg'ee"] = {
1315081,
},
["Pellegrama dell'Orso"] = {
1315082,
1315094,
1315096,
},
["Occhio della Lince"] = {
1315084,
1315099,
1315121,
},
["Assalto del Falco"] = {
1315111,
1315115,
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
["[DNT] Gloombomb"] = {
1315157,
},
["Consumato dal Risentimento"] = {
1315202,
},
["Libram della Matriarca"] = {
1315208,
},
["Ali della Matriarca"] = {
1315209,
},
["Glifo - Ali della Matriarca"] = {
1315210,
},
["Salto Doppio!"] = {
1315219,
},
["Attacchi Nemici Interrompibili"] = {
1315220,
},
["Lancio con Tieni Premuto"] = {
1315221,
},
["[DNT] Mansion Road - Shrine Storm"] = {
1315262,
},
["Nascosto nella Nebbia"] = {
1315266,
},
["[DNT] Shared Entrance Tooltip - Normal"] = {
1315274,
},
["Frenesia Caotica"] = {
1315278,
1315279,
1315293,
},
["Impatto Caotico"] = {
1315287,
},
["Incudine Potenziata dall'Animum"] = {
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
["Pergamena di Ramolunare dei Silfi"] = {
1315335,
},
["Raccolta Sottobosco di Verdeterno"] = {
1315337,
},
["Fantasma Vacillante"] = {
1315370,
1315371,
1315374,
},
["Zyg'ee"] = {
1315373,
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
["[DNT] Kindo Fanfare"] = {
1315424,
},
["Griglia per Fuoco da Campo del Nomade"] = {
1315426,
},
["[DNT] FlySleep"] = {
1315429,
},
["Sopraffazione!"] = {
1315430,
1315431,
1315432,
},
["Secchio da Pesca delle Mele"] = {
1315433,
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
["Cappello da Strega Ragnesco"] = {
1315440,
},
["[DNT] Clone Summoner, Ghostly"] = {
1315442,
},
["Cuscino Rotondo del Nomade"] = {
1315445,
},
["Pergamena dei Vulpera Chiusa"] = {
1315465,
},
["Forgia d'Acciaio del Nomade"] = {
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
["Devastato!"] = {
1315489,
},
["Raccolta Piranha Importato Misterioso"] = {
1315492,
},
["[DNT] Bomb Crate Lit"] = {
1315499,
},
["Mani dei Perduti"] = {
1315509,
},
["[DNT] Clear Cosmetic Auras"] = {
1315522,
},
["Raccolta Statua \"Orgoglio di Roccavento\""] = {
1315529,
},
["Spectral Coils"] = {
1315542,
1315543,
1315544,
1315545,
1315546,
1315547,
1315548,
1315549,
1315702,
1315705,
1315706,
},
["Potere dell'Anima"] = {
1315556,
},
["Passo Insanguinato"] = {
1315558,
1315559,
1315560,
},
["[DNT] Crucible - Void Shrine Death"] = {
1315658,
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
["Evocazione: Zah'ran"] = {
1315704,
},
["Lontruk di Peluche Adorata"] = {
1315719,
},
["Prova dell'Anima"] = {
1315721,
},
["Lontruuuuuuk di Peluche Adorata"] = {
1315728,
},
["Tempo di Recupero della Postazione Destra"] = {
1315743,
},
["Tempo di Recupero della Postazione Sinistra"] = {
1315745,
},
["Bambola di Peluche Adorata"] = {
1315757,
},
["[DNT] Periodic Eye Spawn"] = {
1315762,
},
["Murloc di Peluche Adorato"] = {
1315766,
},
["Raccolta Quadro \"La Gnomonda\""] = {
1315776,
},
["Nova Aracnidea"] = {
1315833,
},
["Introduzione Salto del Ragno"] = {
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
["Decreto di Shadra"] = {
1315949,
1316401,
1316411,
1316419,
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
["[DNT] Spawn Visuals - Murloc"] = {
1316060,
},
["Trasformazione del Famiglio di Rexxar"] = {
1316093,
},
["Moneta per i Rifornimenti di Valdrakken"] = {
1316100,
},
["Camuffamento da Misha"] = {
1316155,
},
["Camuffamento da Huffer"] = {
1316156,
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
["Raccolta Pozza di Lava d'Ossidiana"] = {
1316298,
},
["[DNT] Abandon Vehicle and Teleport (AOC)"] = {
1316300,
1316301,
},
["[DNT] Hidden Void Shrine"] = {
1316304,
},
["Biblioteca Levitante dei Lich"] = {
1316306,
},
["[DNT] Void Corpse"] = {
1316312,
},
["[DNT] Clear Interact Blocker"] = {
1316320,
},
["[DNT] Teleport to Lor'themar"] = {
1316321,
},
["Scaffale Alchemico dei Venthyr"] = {
1316323,
},
["[DNT] Play Drum"] = {
1316326,
},
["[DNT] Gnoll - Work"] = {
1316340,
},
["Aura d'Autorità"] = {
1316390,
1316391,
},
["Delibera di Shadra"] = {
1316461,
},
["Interaction Test"] = {
1316468,
},
["Instancabile"] = {
1316494,
},
["Giudizio di Shadra"] = {
1316499,
},
["[DNT] Decomposer Flier Channel"] = {
1316502,
},
["[DNT] Push Candy"] = {
1316525,
},
["Raccolta Totem Urlante dei Pinnavento"] = {
1316532,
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
["Raccolta Candillusioni di Ayada"] = {
1316562,
},
["Raccolta Pozza del Giudizio delle Custodi"] = {
1316572,
},
["[DNT] Dream Visuals"] = {
1316593,
},
["[DNT] Summon Mushroom Pad"] = {
1316627,
1316628,
1316630,
1316684,
},
["[DNT] Storm Channel"] = {
1316629,
1325203,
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
["[DNT] Knock Up"] = {
1316738,
},
["Filamenti della Disfatta"] = {
1316742,
1316747,
1316750,
1316784,
},
["Pozza di Veleno."] = {
1316768,
},
["Maledizione della Disperazione"] = {
1316782,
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
["Ondata di Convinzione"] = {
1316822,
1316823,
1316824,
1316854,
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
["[DNT] 12.1.5 Labyrinth - (1) Door - Final Boss Room - Chamber Counter - Visual - 1)"] = {
1316867,
},
["[DNT] Area Trigger Visual Tester"] = {
1316874,
},
["[DNT] 12.1.5 Labyrinth - (2) Door - Final Boss Room - Chamber Counter - Visual - 2)"] = {
1316882,
},
["[DNT] 12.1.5 Labyrinth - (3) Door - Final Boss Room - Chamber Counter - Visual - 3)"] = {
1316883,
},
["[DNT] 12.1.5 Labyrinth - (4) Door - Final Boss Room - Chamber Counter - Visual - 4)"] = {
1316884,
},
["[DNT] 12.1.5 Labyrinth - (5) Door - Final Boss Room - Chamber Counter - Visual - 5)"] = {
1316885,
},
["[DNT] 12.1.5 Labyrinth - (6) Door - Final Boss Room - Chamber Counter - Visual - 6)"] = {
1316886,
},
["[DNT] 12.1.5 Labyrinth - (7) Door - Final Boss Room - Chamber Counter - Visual - 7)"] = {
1316887,
},
["[DNT] 12.1.5 Labyrinth - (8) Door - Final Boss Room - Chamber Counter - Visual - 8)"] = {
1316888,
},
["[DNT] 12.1.5 Labyrinth - (9) Door - Final Boss Room - Chamber Counter - Visual - 9)"] = {
1316889,
},
["[DNT] Blood Rain"] = {
1316944,
},
["[DNT] AreaTrigger Spell"] = {
1316948,
},
["Apri Sarcofago"] = {
1316958,
1316960,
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
["Raccolta Gran Lampadario di Dalaran"] = {
1317203,
},
["Raccolta Pacco Premium, Spedizione Pagata"] = {
1317210,
},
["Mass Gestation"] = {
1317237,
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
["Armamento Venerato dei Loa"] = {
1317337,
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
["Tavola da Ricerca dell'Archivista"] = {
1317428,
},
["Frammento dell'Anima Mitico"] = {
1317439,
},
["Lancia dell'Inseguitore"] = {
1317449,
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
1317581,
1317582,
},
["[DNT] Death Checker"] = {
1317585,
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
["Toxic Incubation"] = {
1317723,
},
["Pungicuore"] = {
1317753,
1317754,
},
["Giustiziere Dispotico"] = {
1317764,
1328137,
},
["[DNT] Shoot Villager"] = {
1317872,
},
["[DNT] Cower"] = {
1317878,
},
["Preghiera Iraconda"] = {
1317884,
},
["[DNT] Die"] = {
1317886,
},
["[DNT] Guard - Kul Tiran - Male"] = {
1317891,
},
["Mina le Mine"] = {
1317917,
1317928,
1317935,
1317937,
1317939,
},
["Mine Fanno Bum"] = {
1317950,
},
["[DNT] Crier with Scroll"] = {
1317953,
},
["Sentiero Virtuoso"] = {
1318019,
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
["Grande Bum Bum"] = {
1318122,
1318138,
},
["[DNT] Void Shrine - On Enter"] = {
1318141,
1318170,
},
["[DNT] Beg - Looping"] = {
1318142,
},
["Canna da Bum"] = {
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
["Furtività Oscura"] = {
1318195,
1318197,
1318198,
},
["Manifestazione di Vimini"] = {
1318235,
1318239,
1318283,
1321033,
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
["Benedizione della Protezione di Liadrin"] = {
1318298,
},
["[DNT] Gargoyle Loop"] = {
1318354,
},
["[DNT] Ash Vampire Wall Cling"] = {
1318358,
},
["Contrassegnato"] = {
1318377,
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
["Creazione Equipaggiamento Fantasma"] = {
1318403,
},
["[DNT] Vampire Hover"] = {
1318405,
},
["Professions Sparks - Zone Aura: Data Cleanup [DNT]"] = {
1318413,
},
["Frammento dell'Anima Eroico"] = {
1318437,
},
["A lui ci penso io leggendario: Kindo'jan"] = {
1318449,
},
["[DNT] Invis Transform + Stun"] = {
1318451,
},
["[DNT] Jump Charge - Forward - Rat Explosion"] = {
1318452,
},
["Arcanista"] = {
1318454,
1331604,
},
["Stilista"] = {
1318455,
1331586,
},
["Ristabilizzazione Esplosiva"] = {
1318472,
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
["Antiquaria"] = {
1318564,
1331608,
},
["Scriba"] = {
1318577,
1331606,
},
["Raccolta Canonica di Ondacupa Infestata"] = {
1318594,
},
["Egida dei Cavalieri del Sangue"] = {
1318606,
1318612,
},
["Frantumazione Carapace"] = {
1318607,
1318613,
1318618,
},
["Personaggio Morto"] = {
1318717,
},
["[DNT] Start Storyteller Conversation"] = {
1318736,
1318739,
},
["Assalto Poderoso"] = {
1318796,
},
["[DNT] Wave Event - Ping Spawned Creature"] = {
1318809,
},
["Terra Spezzata"] = {
1318810,
1318817,
1318829,
1318831,
1318833,
1318834,
1318858,
},
["Apparizione Personalizzata - Rana"] = {
1318812,
1318845,
},
["Stanza del Tesoro del Labirinto"] = {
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
["Apparizione Personalizzata - Ragno"] = {
1318853,
1318854,
},
["[DNT] Conversation: Undead Defeated"] = {
1318862,
},
["Nebbia del Terrore"] = {
1318872,
1318873,
1318874,
1318876,
},
["Congrega"] = {
1318891,
1318962,
1318963,
1318964,
1318965,
1318967,
1318969,
1318972,
1318978,
1318979,
1318984,
1318989,
1318990,
1318992,
1318993,
1318996,
1318998,
1319007,
1319052,
1319055,
1319166,
1319167,
1320119,
},
["[DNT] Cleanse Beam"] = {
1318898,
},
["[DNT] Cosmetic Phase Workers"] = {
1318968,
},
["[DNT] Cosmetic Phase Boss"] = {
1318974,
},
["[DNT] Mask Cleansed"] = {
1318980,
},
["[DNT] Cancel Cosmetic Worker Aura"] = {
1318988,
},
["Coven's Spider"] = {
1318991,
},
["[DNT] Ping: Run to Door"] = {
1318997,
},
["Coven's Frogs"] = {
1318999,
},
["Coven's Storm"] = {
1319008,
},
["Recupero di Sangue"] = {
1319011,
1319015,
1319016,
},
["Hide sword [DNT]"] = {
1319018,
},
["Pepe Spaventapasseri"] = {
1319019,
},
["Coven's Raven"] = {
1319043,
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
["Vortice Ronzante"] = {
1319192,
},
["[DNT] OJF - Override Geoset Visibility Test"] = {
1319194,
},
["Porcheria Tossica"] = {
1319270,
},
["Runa Vantus - Kith'ix"] = {
1319284,
1319286,
},
["Artigli dell'Impero"] = {
1319285,
1319287,
},
["[DNT] Ghost Tank Interact"] = {
1319301,
},
["12.1.0 Acquisition Event - Winds of Mysterious Fortune - Daily Login"] = {
1319312,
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
["[DNT] Toad Sleep"] = {
1319372,
},
["Impostazione Luogo Sicuro"] = {
1319417,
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
["Chiave dello Scrigno Ripristinata d'Esempio"] = {
1319581,
},
["[DNT] 12.1.5 Labyrinth - Door - Final Boss Room - Kindo'jan Unlock"] = {
1319738,
},
["Frammenti dell'Anima del Labirinto"] = {
1319741,
},
["[DNT] Mass Death Touch"] = {
1319752,
},
["Segugio da Caccia"] = {
1319857,
},
["[DNT] Tortollan Souvenirs Cleanup"] = {
1319865,
},
["Chiave degli Amani Arcaica"] = {
1319902,
1319919,
},
["[DNT] Wave Event - Cam Shake"] = {
1319950,
},
["Ritorno a Fossalieve"] = {
1319976,
1327201,
},
["<REUSE>"] = {
1319978,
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
["Artigiani di Fossalieve"] = {
1320450,
},
["[DNT] Seasworn Lantern"] = {
1320456,
},
["Puntamento Nemici"] = {
1320481,
},
["Morte e Resurrezione"] = {
1320500,
},
["Esperienza e Livelli"] = {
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
["[DNT] Shared Entrance Tooltip - Veteran"] = {
1320663,
1320664,
1320665,
},
["Abilità Suprema"] = {
1320712,
},
["Buono della Singolarità"] = {
1320729,
},
["Drilling Charge [DNT]"] = {
1320740,
},
["Buono della Tribù Amani"] = {
1320744,
},
["Buono degli Hara'ti"] = {
1320745,
},
["Buono della Corte di Lunargenta"] = {
1320747,
},
["Buono delle Forze di Zul'jarra"] = {
1320749,
},
["[DNT] Prelit Visual"] = {
1320767,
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
["[DNT] Murloc Channel"] = {
1320838,
},
["Ghostly Spawn In [DNT]"] = {
1320841,
},
["Piuma Spirituale di Kinduru"] = {
1320854,
},
["(DNT) Unseelie Prince Controller"] = {
1320920,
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
["Cancel Convo and Exit Scenario [DNT]"] = {
1320964,
},
["Fiocco da Lancio"] = {
1320966,
},
["Amicuccio di Neve"] = {
1320982,
},
["Basta Fiocchi"] = {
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
["Mostro delle Terre dei Drust"] = {
1321035,
},
["Baccello"] = {
1321047,
1321048,
1321049,
1321050,
1321055,
1321061,
1322984,
},
["[DNT] Area Clear"] = {
1321129,
},
["Generatore"] = {
1321729,
1321793,
1321799,
},
["[DNT] Remove Soulcatcher"] = {
1321736,
},
["[DNT] Funny Death Touch"] = {
1321753,
},
["[DNT] Shoot"] = {
1321837,
1321839,
1321840,
},
["Mobog Spacca!"] = {
1321842,
1321872,
},
["Pino Roccioso"] = {
1321852,
1321853,
1321856,
},
["Afferramento Albero"] = {
1321858,
1321859,
1321925,
},
["[DNT] Thrall Personal Phase"] = {
1321939,
},
["Bastoncino di Zucchero Alimentato a Pini di Inverrrgl"] = {
1321944,
},
["[DNT] Wicker Man Channel"] = {
1321970,
},
["[DNT] Cancel Aura - Agitated Crystal"] = {
1321975,
},
["Raccolta Ornamento di Mezzanotte"] = {
1322033,
},
["Raccolta Letto della Baita Accogliente"] = {
1322035,
},
["Ebrezza di Sangue"] = {
1322042,
},
["[DNT] Bramble Cooldown"] = {
1322048,
},
["[DNT] Swipe Cooldown"] = {
1322098,
},
["Raccolta Boccale della Baita Accogliente"] = {
1322105,
},
["[DNT] Exit Labyrinth"] = {
1322117,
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
["[DNT] 12.1.5 Labyrinth - Door - Area Trigger - Dummy - ZGS"] = {
1322161,
},
["[DNT] Void Rings - 1. Aura Area Trigger"] = {
1322189,
},
["Evocazione: Invocamorte"] = {
1322193,
},
["[DNT] Head Mason's Tablet"] = {
1322323,
},
["[DNT] Void Rings - 3. Cancel"] = {
1322391,
},
["Torrente Odioso"] = {
1322494,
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
["Raccolta Stringa di Luci Bianche della Baita Accogliente"] = {
1322726,
},
["Raccolta Stringa di Luci Blu della Baita Accogliente"] = {
1322728,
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
["Eruzione Maligna"] = {
1322896,
1322906,
1322907,
1322910,
},
["[DNT] Nightmare King Shade"] = {
1322920,
},
["Taglio Netto d'Assedio"] = {
1322976,
},
["[DNT] Kneeling Corpse"] = {
1323040,
},
["Markeet dell'Infinito"] = {
1323203,
},
["[DNT] Sound - Test - RTPC - Alternate Power Bar"] = {
1323215,
},
["Raccolta Scale di Legno a Spirale Opposta"] = {
1323264,
},
["Raccolta Tende Legate a Sinistra Eleganti"] = {
1323279,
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
["Tumori Maligni"] = {
1323436,
},
["[DNT] Suppress Speed Limit"] = {
1323443,
},
["Eco Anemogena"] = {
1323444,
1324713,
},
["Vincolo Anemogeno"] = {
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
["[DNT] Boneguard Idle"] = {
1324052,
},
["Raccolta Replica dell'Antico di Pietra"] = {
1324053,
},
["[DNT] Reveal Boneguard"] = {
1324057,
1324076,
},
["Raccolta Statua del Montone Ammun'ari"] = {
1324065,
},
["Raccolta Statua del Falco Rajh'ari"] = {
1324067,
},
["[DNT] Swamp Beast Dissolve Out"] = {
1324086,
1324089,
},
["[DNT] Reverse Drust Missile"] = {
1324091,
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
["[DNT] Reverse Drust Missiles"] = {
1324132,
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
["[DNT] Boneguard Summons"] = {
1324589,
1324590,
1329122,
},
["12.1.5 Labyrinth - Chamber 2a - Scenario B - Drop Soul Jars - TSH"] = {
1324613,
},
["Raccolta Ceraluce delle Frangicuore"] = {
1324706,
},
["Raccolta Acchiappamali delle Frangicuore"] = {
1324709,
},
["Retroazione Anemogena"] = {
1324715,
},
["Exclusion {DNT}"] = {
1324800,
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
["Runa del Potenziamento"] = {
1324888,
},
["Raccolta Pacco Dono Nero Dorato"] = {
1324893,
},
["Raccolta Fiocco per Regalo Viola"] = {
1324901,
},
["Runa della Massa Critica"] = {
1324904,
1325089,
1325140,
1325335,
1325357,
1325402,
1325427,
1325431,
1325432,
1325478,
1325540,
1325553,
1325566,
},
["Raccolta Vischio di Grande Inverno"] = {
1324907,
},
["[DNT] Nightmare King Idle"] = {
1325098,
},
["Capitolo di Lidoscuro"] = {
1325157,
},
["[DNT] Cancel Tracker"] = {
1325175,
},
["Set: Kit del Cacciatore Nomade"] = {
1325206,
},
["Racconti del Cantastorie"] = {
1325221,
1325222,
1325223,
1325224,
},
["Raptor Scheletrico Rianimato"] = {
1325226,
},
["Capitolo di Cardoverde"] = {
1325242,
},
["Capitolo di Sciagrigia"] = {
1325247,
},
["[DNT] Sound Cast - Sad"] = {
1325303,
},
["Direzioni"] = {
1325378,
1325584,
},
["Scia"] = {
1325430,
1325551,
1325605,
},
["[DNT] Ambiance"] = {
1325437,
1325684,
1325702,
1326200,
1326219,
},
["Ricompensa Piena di Musica"] = {
1325472,
},
["[DNT] Wilds Witch Cosmetic - Crossroads Event - State"] = {
1325581,
},
["[DNT] Wilds Witch Cosmetic - Crossroads Event"] = {
1325591,
},
["Capitolo della Corte della Notte"] = {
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
["Caduta Neve"] = {
1325695,
},
["[DND] Parachute Delay"] = {
1325698,
},
["[DNT] Unnerving Fixation"] = {
1325706,
},
["Dono della Brigata"] = {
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
["Pozione della Barriera"] = {
1326211,
1326214,
1331901,
},
["[DNT] Woods Witch - Arena FX"] = {
1326246,
1326254,
},
["[DNT] Woods Witch - Spotlight - Disable Aura"] = {
1326255,
},
["Raccolta Candela Rossa Festiva"] = {
1326321,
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
["Set: Tuta Rossa e Greench"] = {
1326630,
},
["[DNT] Wilds Witch - Spawn"] = {
1326631,
1326913,
1326920,
},
["[DNT] Recovered Stolen Present - Canceled"] = {
1326759,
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
["Raccolta Pepe Piumaregale"] = {
1326956,
},
["Incantamento di Selvabrada"] = {
1327117,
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
["Piccolo Tomo Maledetto"] = {
1327156,
},
["Impeto di Saggezza Narrativa"] = {
1327239,
},
["[DNT] Hide Object"] = {
1327293,
},
["Destino di Fossalieve"] = {
1327486,
},
["[DNT] Teleport Finish"] = {
1327643,
},
["[DNT] Ignored By Targeting"] = {
1328378,
},
["[DND] Music"] = {
1328409,
1328410,
1328415,
1328416,
1328425,
},
["Raccolta Rifugio a Baita Gelido"] = {
1328437,
},
["Raccolta Rifugio a Baita Accogliente"] = {
1328439,
},
["[DNT] Crusader Boss Entrance FX"] = {
1328690,
},
["[DNT] Vampire Missile"] = {
1328743,
1330561,
},
["Miscuglio Torbido"] = {
1328985,
1332154,
1332166,
1332167,
},
["[DNT] Boneguard Spotlight"] = {
1329138,
},
["Raccolta Antro Vilanima"] = {
1329320,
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
["[DNT] Level Up - Player Choice - Spell Visual"] = {
1329428,
},
["Paura dei Ragni"] = {
1329771,
},
["Paura dei Denti Caduti"] = {
1329773,
},
["(PH) Template Maw Power"] = {
1330014,
},
["Fiasche Caricate"] = {
1330028,
},
["Mistura Fortificante"] = {
1330031,
},
["[DNT] Start Combat Music"] = {
1330088,
},
["[DNT] End Combat Music"] = {
1330089,
},
["Tracciatore di Pozioni"] = {
1330107,
},
["Difesa Motivante"] = {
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
["Focus Vampirico"] = {
1331078,
},
["Castigo Vampirico"] = {
1331080,
},
["Esecuzione di \"Suona Tutt'e Due\""] = {
1331085,
},
["Sangue Torrenziale"] = {
1331263,
1331266,
1331274,
},
["[DNT] Delayed Aura Cancel"] = {
1331281,
},
["Nebbia dei Silfi"] = {
1331313,
1331342,
1331371,
1331372,
},
["Libagioni dei Silfi"] = {
1331344,
},
["Portale per Z5"] = {
1331355,
},
["Protezione dei Silfi"] = {
1331361,
},
["Nebbia Dilagante"] = {
1331432,
},
["Perso nella Nebbia"] = {
1331468,
1331470,
},
["Vitalità Spettrale"] = {
1331589,
},
["Globo del Focus"] = {
1331600,
1331603,
},
["[DNT] Heart Beat Controller Aura"] = {
1331614,
},
["[DNT] Portal Controller - Selected Portals - Save as Points"] = {
1331626,
},
["Focus Spettrale"] = {
1331714,
},
["Contusione Frenetica"] = {
1331731,
1331732,
},
["Potenziale Sbloccato"] = {
1331772,
1333366,
},
["[DNT] Event Tutorial Black Out"] = {
1331784,
},
["Tremori del Terrore"] = {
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
["[DNT] Restore"] = {
1332251,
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
["Riposte"] = {
1333221,
1333222,
1333224,
},
["[DNT] The Heart - Supressed Aura"] = {
1333315,
},
["Raccolta Statuetta di Reietto in Cartone"] = {
1309251,
},
["Raccolta Statuetta di Umano in Cartone"] = {
1309253,
},
["12.1.5 Kithix - Campaign - Epilogue - Lor'themar Zul'jarra Convo (AS)"] = {
1301309,
},
["Comunione con l'Anima del Mondo"] = {
1302254,
},
["Lampo dell'Anima del Mondo"] = {
1302263,
},
["12.1.5 Kithix - Campaign - Epilogue - What the World Sees - Turn In (AS)"] = {
1302513,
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
["Collect Full_Layout_Rugged_Prn room"] = {
1294676,
},
["Collect Full_Layout_Prefab_S room"] = {
1294710,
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
["Evocazione: Runa del Potenziamento Consacrata alle Maree"] = {
1295330,
},
["[DND] Conjure Tidesworn Augment Rune"] = {
1295341,
},
["Palanchino del Sire"] = {
1266982,
},
["Set: Abbigliamento da Esterno dell'Avventuriero Veterano"] = {
1306128,
},
["Buco nel Ghiaccio"] = {
1294420,
1294446,
},
["Pesca nel Buco nel Ghiaccio"] = {
1294463,
},
["[DNT] Ice Fishing Ride Vehicle"] = {
1294465,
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
["[DNT] Shen'dorei Windwell"] = {
1313400,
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
["[DNT] Golly Chest Ride Vehicle"] = {
1315365,
},
["Coperto di Budella"] = {
1315935,
},
["Nutrito Bene"] = {
1320490,
1320491,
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
database:RegisterSpellData(database.spellDataParts)
database.spellDataParts = nil
