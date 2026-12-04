local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "itIT" then return end

local spells = {
["Evocazione: Piccolo Tortolliano"] = {
272629,
272630,
},
["Maglio a Percussione"] = {
272631,
},
["Teletrasporto: Tiragarde"] = {
272636,
274191,
},
["Evocazione: Kiro"] = {
272637,
317991,
},
["Cosmetic - Alpha State 20%"] = {
272638,
},
["Cosmetic - Alpha State 30%"] = {
272639,
},
["Cosmetic - Alpha State 35%"] = {
272640,
},
["Cosmetic - Alpha State 15%"] = {
272641,
275236,
},
["Calcio del Pollo"] = {
272645,
},
["Svolta alla Battaglia"] = {
272649,
272650,
},
["Ordine al Famiglio"] = {
272651,
},
["Bilge Rat Party Intro Conversation"] = {
272660,
281340,
},
["Warn Players of Soul Harvest"] = {
272661,
},
["Gancio di Ferro"] = {
272662,
454546,
},
["Blood Clone Cosmetic"] = {
272663,
340292,
},
["Burning Soul Cosmetic Visual"] = {
272666,
},
["Blood Clone Cosmetic Death"] = {
272667,
},
["Hemet Nesingwary"] = {
272671,
},
["Simulacro di Sangue"] = {
272672,
272674,
},
["Override Command Pet"] = {
272676,
},
["Fermezza dell'Orso"] = {
272679,
388035,
392956,
},
["Vapori di Sangue"] = {
272680,
},
["Tagli Profondi"] = {
272684,
272685,
1267216,
},
["Evocazione: Spirito di Rastakhan"] = {
272687,
},
["Ripristino Spirito"] = {
272688,
272694,
},
["Utilizzo Costrutto"] = {
272690,
},
["Abbandono Demolitore Cremisi"] = {
272691,
272692,
},
["[DNT] Flight to Leave Boost Scenario"] = {
272701,
},
["Cancel Aura: Rastakhan's Spirit"] = {
272702,
},
["Evocazione: Vendetta Vudù"] = {
272706,
},
["NOT USED"] = {
272714,
276704,
276706,
306207,
319936,
319939,
323410,
325023,
327888,
327890,
327892,
327894,
330020,
330061,
330074,
332167,
333908,
339972,
340112,
340116,
423037,
438768,
460616,
},
["Imbarco Krolusk"] = {
272715,
},
["Morsa Seghettata"] = {
272717,
272726,
},
["Cittadella Ghiacciata"] = {
272718,
272719,
272721,
272723,
},
["Start Conversation - Kiro Mount"] = {
272720,
},
["Picked Up Sharkbait's Dish"] = {
272722,
},
["Picked Up Sharkbait's Food"] = {
272725,
},
["Arrivo al Santuario di Vorrik"] = {
272727,
},
["Interact (Summon Battle Krolusk WAT)"] = {
272729,
},
["Ride WAT Battle Krolusk - Player (Reverse Cast)"] = {
272730,
},
["Rovina Putrescente"] = {
272738,
272739,
272741,
},
["Kill Credit: Kiro In Camp"] = {
272740,
},
["Fascio di Fuocobrado"] = {
272742,
272743,
272744,
272745,
272760,
336895,
336896,
336899,
336900,
},
["Punto di Carica del Salto"] = {
272747,
},
["Evocazione: Spine"] = {
272752,
},
["Boss Emote + Screen Shake"] = {
272754,
},
["Cuorsangue"] = {
272762,
272763,
272764,
},
["Evocazione: Bara"] = {
272765,
278170,
278171,
},
["Consumer Servant Ping"] = {
272768,
},
["Trigger Attack Me"] = {
272769,
272849,
},
["Destamorte"] = {
272770,
},
["Evocazione: Zampone"] = {
272771,
},
["Evocazione: Capitano Cracker"] = {
272772,
},
["8.0 Underrot Dungeon - Sporecaller Zancha -  Achievement Add Visual"] = {
272773,
},
["Momento di Quiete"] = {
272775,
272776,
},
["Totem del Sole"] = {
272779,
272784,
},
["Bagliore Penetrante"] = {
272780,
272782,
272783,
},
["Teletrasporto alle Spalle"] = {
272786,
},
["Dialogo Rovente"] = {
272788,
288371,
},
["Miscuglio Bollente"] = {
272792,
272797,
},
["Evocazione: Profanatori"] = {
272800,
272803,
},
["Essenza Fungina"] = {
272802,
272805,
272807,
},
["Pugni di Ferro"] = {
272804,
272806,
},
["Evocazione: Difensore di Arathor"] = {
272808,
},
["Evocazione: Balestriere di Arathor"] = {
272809,
},
["Evocazione: Fedele di Arathor"] = {
272810,
},
["AI Cast - Repairing"] = {
272812,
272814,
320085,
323767,
338877,
338888,
338890,
338891,
338892,
338893,
338894,
338895,
338896,
338897,
338898,
},
["Stufato di Mola"] = {
272816,
},
["Schianto Assordante"] = {
272824,
272825,
279006,
339415,
383613,
},
["Assalto dei Loa"] = {
272826,
},
["Sbobba Viscosa"] = {
272827,
272828,
272834,
},
["Send Event - Rhan'ka Runs Into Dead Man's Pass"] = {
272832,
},
["Send Event - Rhan'ka Runs into Dead Man's Pass"] = {
272835,
},
["Calpestamento dei Deboli"] = {
272836,
272837,
272838,
},
["Soul Count - First Check"] = {
272839,
},
["Evocazione: Arbalestriere Profanatore"] = {
272841,
},
["Evocazione: Fante Profanatore"] = {
272842,
},
["Evocazione: Sacerdote d'Ombra Profanatore"] = {
272843,
},
["Send Event - Rhan'ka Runs out of Dead Man's Pass"] = {
272845,
},
["Mistress of Lies Accept"] = {
272846,
},
["Trigger Prototype Shredder"] = {
272850,
},
["Utilizzo Segatronchi"] = {
272851,
283035,
288616,
},
["Richiamo del Sovrintendente"] = {
272852,
272854,
},
["Bomba della Maledizione"] = {
272853,
272856,
1317482,
},
["Liberazione Minatore"] = {
272855,
},
["Cosmetic Thin Man Begging"] = {
272860,
},
["Richiamo Compagni"] = {
272861,
},
["Migliaia di Lame"] = {
272864,
272865,
456790,
456791,
},
["Scia di Stelle"] = {
272871,
272872,
},
["Scia di Stella"] = {
272873,
},
["Instruction Display - Left"] = {
272876,
},
["Instruction Display - Forward"] = {
272878,
},
["Instruction Display - Right"] = {
272879,
},
["Instruction Display - Shoot"] = {
272882,
},
["Barile Chiuso"] = {
272884,
272900,
},
["Instruction Display - Clear"] = {
272886,
},
["Vicinanza di Gonk"] = {
272889,
},
["Acume Devastante"] = {
272891,
272892,
272893,
},
["Vigore del Vendicatore"] = {
272898,
272903,
272904,
},
["Predazione Archibugio"] = {
272907,
},
["Forza Condivisa"] = {
272908,
},
["Freni"] = {
272910,
372217,
},
["Set Post-Fight Phase"] = {
272912,
},
["Jungleweb Victim Freed (Reverse Cast)"] = {
272914,
},
["Credit - Alliance  Stuff  Destroyed"] = {
272918,
},
["Eruzione di Sangue"] = {
272924,
273038,
273666,
273668,
273678,
273776,
384361,
384362,
430549,
461553,
1254826,
},
["Fiamme dell'Alacrità"] = {
272932,
272933,
272934,
},
["Summon Stalker"] = {
272939,
},
["Coda per le Isole (PvP)"] = {
272946,
272947,
},
["Casa delle Provviste"] = {
272948,
272949,
},
["PvP"] = {
272950,
},
["Effect"] = {
272951,
},
["Zulsan's Skull (On Scorpid)"] = {
272953,
},
["Attivazione Bottino Puzzle"] = {
272954,
},
["Accelerante"] = {
272955,
272956,
272957,
},
["Pozza Virulenta"] = {
272958,
},
["Perforazione Virulenta"] = {
272959,
},
["Ghiaccio Carico"] = {
272968,
272969,
272970,
},
["Baluardo della Luce"] = {
272976,
272977,
272979,
},
["Fulmine Vulcanico"] = {
272978,
272980,
272981,
},
["Trappola di Bolle"] = {
272982,
354625,
},
["Piacere del Dolore"] = {
272983,
272985,
272986,
272987,
343011,
343013,
343014,
1265857,
},
["Send Sisters on their way"] = {
272984,
},
["Totem del Serpente Superiore"] = {
272988,
285172,
},
["Acque del Sollievo"] = {
272989,
273018,
273019,
344346,
400975,
404313,
404318,
},
["8.0 Carry Cannon Ball"] = {
272990,
},
["Creazione Portale"] = {
272991,
},
["Innesco Primario"] = {
272992,
273005,
273006,
},
["Doppia Dose"] = {
273007,
273009,
},
["Muro di Rune dei Mogu"] = {
273020,
},
["Azerite"] = {
273023,
273459,
273460,
275760,
275762,
295051,
296707,
302867,
},
["Respiro del Martire"] = {
273027,
273032,
273034,
273035,
},
["Runa dei Mogu Viola"] = {
273041,
},
["Annullamento Ultimo Comando"] = {
273042,
},
["Raccolta Carburante"] = {
273043,
273044,
},
["Trasfusione di Sangueoscuro"] = {
273046,
},
["Mantenimento Evocazione Segatronchi"] = {
273049,
},
["Headhunter Assist Visual"] = {
273052,
273053,
},
["Dissolvenza Boss Sconfitto"] = {
273054,
},
["Colazione Pronta"] = {
273057,
},
["Cliente di Zannadoro"] = {
273058,
},
["Incantesimo Rituale"] = {
273060,
},
["Evocazione: Zolani"] = {
273064,
},
["Evocazione: Rezan"] = {
273065,
},
["Cover: Summon All"] = {
273066,
},
["Rude Ping to Zallestrasza"] = {
273067,
},
["Ping Units 01"] = {
273069,
},
["Ping Units 02"] = {
273070,
},
["Evocazione: Cacciatore di Tesori"] = {
273071,
273072,
273079,
273080,
273091,
273092,
},
["Attenzione alla Coda"] = {
273073,
},
["Ritual Effects"] = {
273087,
},
["Brivido Latente"] = {
273093,
},
["Non DK Finale Ping to Zallestrasza"] = {
273094,
},
["Esperimento Orrido"] = {
273095,
273096,
},
["8.0 Carry Large Chest"] = {
273097,
},
["8.0 Carry Two Chest Stack"] = {
273098,
},
["Toothless Eddard comment"] = {
273099,
},
["Chopper Darry comment"] = {
273100,
},
["Big Find Balor comment"] = {
273101,
},
["Moxi Irontide Treasure comment"] = {
273102,
},
["Risveglio di Ferro"] = {
273103,
},
["Hidden Tracking Explosive Aura"] = {
273106,
},
["RowStand- Right  (DNT)"] = {
273107,
},
["RowStand- Left  (DNT)"] = {
273108,
},
["Energy Bar Costmetic"] = {
273111,
},
["Simulacro di Sangue Potenziato"] = {
273114,
273115,
273116,
274411,
},
["Totem della Depressione"] = {
273118,
},
["Voragine Profonda"] = {
273125,
1229329,
1229330,
},
["In Pace"] = {
273126,
},
["Faro Ispiratore"] = {
273130,
},
["Grazia Rinvigorente"] = {
273131,
},
["UINUSED"] = {
273132,
},
["Folgore d'Anguilla"] = {
273133,
},
["Aure Fortificanti"] = {
273134,
},
["Bomba di Casa"] = {
273135,
273155,
},
["Scudo del Re"] = {
273139,
},
["Martello Curativo"] = {
273142,
},
["Teletrasporto: Isola Inesplorata"] = {
273144,
273688,
},
["Lame Roventi"] = {
273145,
},
["Ira Furiosa"] = {
273148,
},
["Possessione del Sangue"] = {
273151,
},
["Furia di Rezan"] = {
273153,
273790,
273792,
273794,
281834,
429228,
429229,
429233,
},
["Ordine di Rezan"] = {
273154,
},
["Sfida di Jani Fallita"] = {
273156,
},
["Evocazione: Prole di Merektha"] = {
273159,
},
["Libero"] = {
273161,
279573,
285868,
},
["Balzo Benedetto"] = {
273164,
273170,
273173,
273174,
},
["Teletrasporto: Tavolo del Fronte di Guerra dell'Orda"] = {
273166,
},
["Autocompletamento"] = {
273169,
293929,
293995,
293997,
360711,
360712,
360715,
360722,
360724,
360744,
360748,
},
["Sangue Furioso"] = {
273172,
},
["Cosmetic - SitGround (With Shackles) Breakable"] = {
273175,
},
["Consacrazione Benedetta"] = {
273178,
},
["Fendente Benedetto"] = {
273181,
273182,
},
["In Sella all'Aquila"] = {
273183,
1258004,
},
["Evocazione: Melma Lurida"] = {
273184,
},
["Garona Sheathe"] = {
273190,
273201,
},
["Hanging Cosmetic"] = {
273194,
},
["Evocazione: Poda"] = {
273195,
},
["Evocazione: Aquila"] = {
273196,
},
["Sound Spell Template"] = {
273200,
},
["Wave Wall Creation"] = {
273202,
},
["Matrice Instabile"] = {
273203,
},
["Evocazione: Tenerone"] = {
273215,
},
["A Cielo Aperto"] = {
273216,
},
["Vigore Empatico"] = {
273217,
},
["Sangue Selvaggio"] = {
273220,
},
["Aura Impresa"] = {
273224,
},
["Scelta Zona Avamposto di Kul Tiras"] = {
273227,
},
["Scelta: Baia di Tiragarde"] = {
273228,
},
["Scelta: Drustvar"] = {
273229,
},
["Scelta: Valle dei Sacraonda"] = {
273230,
},
["Sguardo Furioso"] = {
273231,
273232,
343311,
343312,
},
["Armatura Infernale"] = {
273236,
273237,
273238,
273239,
320331,
320334,
},
["Muro di Scintille"] = {
273241,
273242,
273252,
},
["Claim Embassy - Cancel Scene"] = {
273246,
347126,
},
["Muri di Scintille"] = {
273249,
},
["Totem Ribollente"] = {
273256,
273358,
},
["Corno della Val'kyr"] = {
273258,
},
["Teletrasporto al Duello"] = {
273260,
273269,
274374,
277819,
277820,
277821,
},
["Aspetto da Gallina Morta"] = {
273261,
},
["Annebbiamento Rabbioso"] = {
273262,
273263,
273264,
},
["Baccelli Instabili"] = {
273271,
273285,
273300,
287928,
},
["Campo Polarizzato"] = {
273272,
273274,
1311792,
},
["Evocazione: Famiglio Animale"] = {
273277,
},
["Nazmir Melee Add Energy Controller"] = {
273281,
},
["Recisione Essenza"] = {
273282,
274693,
},
["Veleno Latente"] = {
273283,
273284,
273286,
273289,
378015,
378016,
},
["Impulso Vibrante"] = {
273288,
},
["Tecnica dell'Alba"] = {
273291,
273292,
273298,
273299,
275673,
},
["Olio di Pesce Aromatico"] = {
273293,
},
["Taking the Loa Road Abandon"] = {
273303,
},
["Seat 1 Bunny Bubble"] = {
273304,
},
["Ride Bubble Bunny"] = {
273305,
},
["Bubble Bunny"] = {
273306,
},
["Nel Bene e Nel Male"] = {
273307,
273308,
390786,
390787,
},
["Nel Bene"] = {
273310,
},
["Nel Male"] = {
273312,
},
["Activate Object - Custom0"] = {
273317,
},
["Activate Object - Custom1"] = {
273318,
},
["Raccoglitore di Pensieri"] = {
273319,
273320,
288340,
288342,
288343,
288365,
406788,
},
["Pensieri Raccolti"] = {
273321,
},
["Sovraccarico Scudo di Fulmini"] = {
273323,
},
["Colpo di Genio"] = {
273326,
273327,
273329,
273330,
288460,
288466,
461261,
461531,
},
["Nebbie Traboccanti"] = {
273328,
273334,
273348,
273354,
388511,
388512,
388513,
388514,
},
["No Siege Tower Target"] = {
273336,
},
["Ferocia Indomabile"] = {
273338,
273339,
},
["Ferocia Graffiante"] = {
273340,
},
["Remove ImmunePC"] = {
273342,
},
["Istinti Magistrali"] = {
273344,
273349,
},
["Rapidità dei Saggi delle Maree"] = {
273345,
},
["Presa dell'Inverno"] = {
273346,
273347,
},
["Scheggia di Sangue"] = {
273350,
},
["Attivazione Occhio Sinistro"] = {
273351,
},
["Attivazione Occhio Destro"] = {
273352,
},
["Rigenerazione Coordinata"] = {
273353,
273355,
},
["Intercettazione Arcana"] = {
273356,
},
["Potenza della Luna"] = {
273367,
273389,
273390,
288216,
},
["Totem Eruttante"] = {
273373,
273377,
},
["Jaina and Zul RTC"] = {
273374,
273375,
},
["Aggiustamento Cuore di Azeroth"] = {
273376,
},
["Claim Embassy - Thalyssra"] = {
273380,
},
["Trigger Goblins"] = {
273383,
},
["Anteprima di Zandalar"] = {
273387,
273603,
},
["Vincoli delle Ali di Draco"] = {
273392,
},
["Essenza Consumata"] = {
273397,
},
["Morbo del Terrore"] = {
273402,
273403,
273404,
},
["Teletrasporto: Sacraonda, Presidio Scrutamare"] = {
273408,
279495,
279579,
},
["Vendetta della Notte"] = {
273418,
273419,
273424,
},
["Raccolta Barili d'Olio"] = {
273427,
},
["Frattura sul Terreno"] = {
273439,
1235784,
1261412,
1261413,
1261416,
},
["Azerite Residue Credit"] = {
273441,
},
["Remove Troll Merchant's Hat"] = {
273447,
},
["Assalto Pacciamante"] = {
273450,
},
["Aspirazione Icore"] = {
273456,
273493,
},
["Scossa di Malfunzionamento"] = {
273457,
273462,
},
["Evocazione: Canoa"] = {
273458,
},
["Chiave Meccanica"] = {
273471,
413733,
1216845,
},
["Miniaturizzazione Casuale"] = {
273474,
},
["Evocazione: Rane"] = {
273478,
},
["Potenza del Vento"] = {
273484,
273535,
},
["Power of Wind (DNT)"] = {
273487,
},
["Distorsione del Coltello"] = {
273488,
285436,
},
["Evocazione: Strega Danzante"] = {
273491,
},
["Attivazione Essenza del Vuoto"] = {
273494,
},
["Detonazione dell'Annichilimento"] = {
273496,
273538,
273552,
273554,
273675,
},
["Cosmetic Candle Rune"] = {
273497,
},
["Spore Rinfrescanti"] = {
273498,
273500,
},
["Raging Tornado (DNT)"] = {
273503,
},
["Momento di Compassione"] = {
273513,
387786,
},
["Utilizzo Elementale"] = {
273518,
273519,
},
["Disfatta Inevitabile"] = {
273521,
273522,
273525,
334319,
334320,
334463,
363466,
364452,
364453,
},
["Fiammata Ombrosa"] = {
273523,
273524,
273526,
405798,
405802,
},
["Assalto Rintanato"] = {
273527,
273534,
273566,
376266,
376272,
376274,
457455,
457458,
457461,
1233144,
1233159,
1233184,
},
["Peone Orco: Circospezione"] = {
273528,
},
["Immersione dell'Assalto Rintanato"] = {
273531,
},
["Bacchetta Ardente"] = {
273533,
},
["Rilascio Oscuro"] = {
273537,
273539,
281007,
281008,
},
["Crog di Grottamarcia"] = {
273541,
},
["Giro in Cerchio"] = {
273542,
},
["Portale Abissale"] = {
273544,
273587,
277607,
277608,
314032,
314033,
},
["Divinità Intrepida"] = {
273553,
273555,
},
["Trasfusione d'Icore"] = {
273556,
},
["Grosso Sacco d'Azerite"] = {
273564,
},
["Potenziato dal Sangue"] = {
273568,
},
["Whacking"] = {
273569,
},
["Spazzate Frenetiche"] = {
273570,
273577,
},
["Standard Shot - Loaded"] = {
273571,
},
["Cluster Shot - Loaded"] = {
273573,
},
["Trasporto Azerite"] = {
273583,
},
["Flusso e Riflusso"] = {
273597,
},
["Evocazione: Cucciolo di Cobra Guardiano"] = {
273600,
273839,
},
["Danni del Lanciafiamme"] = {
273602,
274591,
},
["Scavatore d'Ossa"] = {
273605,
},
["Islands Scene - Horde Start"] = {
273613,
},
["Colpo Forgiante"] = {
273614,
},
["Raffica di Fuoco Sacro"] = {
273616,
439496,
439549,
439554,
1312162,
1312201,
1312202,
},
["Islands Scene - Horde End"] = {
273618,
},
["Rivendicazione del Potere"] = {
273625,
273690,
273691,
},
["Horde Intro Conversation"] = {
273629,
},
["Horde Outro Conversation"] = {
273631,
},
["Martello di Legno"] = {
273634,
},
["Guardian Self Ping"] = {
273635,
},
["Alliance Outro Conversation"] = {
273636,
},
["Alliance Intro Conversation"] = {
273637,
},
["Razzo per Poggiostretto"] = {
273645,
},
["Spruzzo di Spine"] = {
273650,
301940,
},
["Cadavere"] = {
273655,
273659,
388370,
},
["Disturbo Sismico"] = {
273665,
},
["Aderenza Parassitica"] = {
273667,
276784,
},
["Kill Credit: Tend Plants"] = {
273669,
},
["Evocazione: Crog"] = {
273670,
273687,
274790,
274791,
},
["AI Cast - Watering"] = {
273679,
},
["Intrigo Meticoloso"] = {
273682,
273684,
273685,
273702,
273703,
273705,
273709,
},
["Ragni Infuocati"] = {
273689,
273693,
273698,
},
["Bloodthirsty Crawg Spawn Vis"] = {
273692,
},
["Teletrasporto: Boralus"] = {
273695,
274093,
275056,
279520,
281354,
281355,
281356,
281403,
287200,
289284,
292017,
307320,
},
["Islands Scene - Alliance Start"] = {
273696,
},
["Islands Scene - Alliance End"] = {
273697,
},
["Lord Waycrest Dummy Absorb"] = {
273699,
},
["Summon Melee Add"] = {
273707,
273708,
},
["Nazmani Crusher Spawn Vis"] = {
273711,
},
["Cogli l'Attimo!"] = {
273714,
},
["Esplosione Cisterna"] = {
273725,
273726,
273729,
273730,
273737,
273738,
},
["Scorrerie sulle Isole"] = {
273741,
},
["Self Destruct Check"] = {
273744,
},
["Torbido Oleoso"] = {
273747,
},
["Update Player Phase/Auras After 3 Sec"] = {
273752,
},
["Drustvar Credit"] = {
273758,
},
["Tiragarde Credit"] = {
273759,
},
["Stormsong Credit"] = {
273760,
},
["Zuldazar Credit"] = {
273761,
},
["Nazmir Credit"] = {
273762,
},
["Vol'dun Credit"] = {
273763,
},
["Punte di Code di Saurolischi"] = {
273779,
},
["Sorgente del Vuoto"] = {
273780,
277591,
},
["Lacrime di Bwonsamdi"] = {
273781,
},
["Assorbimento del Vuoto"] = {
273783,
273784,
273785,
273786,
273787,
273788,
448580,
464188,
},
["Ping Nathanos"] = {
273795,
273796,
},
["Radice di Gnarl"] = {
273797,
},
["Intaglio di Maokka"] = {
273798,
273799,
},
["Teletrasporto fuori dall'Edificio"] = {
273804,
273805,
273806,
273807,
273808,
},
["Risveglio di Xalzaix"] = {
273810,
273811,
273831,
},
["Cerbottana dei Sethrak"] = {
273812,
},
["Seguace: Falstad Granmartello"] = {
273814,
},
["Brocca Gracidante"] = {
273815,
},
["Seguace: Arcanista Valtrois"] = {
273816,
},
["Cucciolo di Cornofurente Illeso"] = {
273817,
},
["Figlio di Rezan"] = {
273818,
273821,
273828,
},
["Totem Sanguinante"] = {
273819,
},
["Cancel Aura: Maintain Lost Farmer (CAM)"] = {
273820,
},
["Evocazione: Nathanos"] = {
273822,
277445,
289953,
},
["Infusione della Piaga Nascente"] = {
273823,
},
["Nathanos è Vicino"] = {
273824,
},
["Segreti del Profondo"] = {
273829,
273830,
273832,
273833,
273840,
273841,
273842,
273843,
273856,
273857,
},
["Trasfusione Sudicia"] = {
273834,
273835,
273836,
},
["Distruzione Carico"] = {
273837,
},
["Scrigno dell'Anima"] = {
273851,
},
["Danza dei Morti"] = {
273852,
},
["Spettro Ripristinato"] = {
273854,
},
["Feticcio della Mente Tormentata"] = {
273855,
},
["Nazmani Bloodhexer Spawn Vis"] = {
273861,
},
["Summon Caster Add"] = {
273862,
273863,
},
["Spira Caricata"] = {
273864,
},
["Evocazione: Pollo Vendicativo"] = {
273869,
},
["Artigli Tagliuzzanti"] = {
273871,
273892,
1238247,
1241217,
1257364,
1260191,
1264341,
1290568,
1294338,
},
["Evocazione: Pietra"] = {
273876,
},
["Rimozione Tracciamento Missioni"] = {
273885,
273886,
273888,
},
["Summon Nathanos and Trigger"] = {
273895,
},
["Dardo della Decomposizione"] = {
273896,
},
["Spazzata di Rovi"] = {
273900,
},
["Assalto della Luna"] = {
273901,
},
["Creazione Fiasca di Birra Abbandonata"] = {
273903,
},
["Trappole di Zannaferrea"] = {
273904,
},
["Trappola di Zannaferrea"] = {
273905,
273908,
273909,
},
["Water Visual 1"] = {
273912,
},
["Pirocombustione d'Ombra"] = {
273914,
368930,
368931,
},
["Bomba Sbudellante"] = {
273920,
273921,
273927,
277084,
277085,
277087,
277108,
},
["UNUSUED"] = {
273923,
277514,
},
["Cosmetic - Perched Pterrordax"] = {
273924,
},
["Taglio Intralciante"] = {
273930,
},
["Seguace: Cacciatore dell'Ombra Ty'jin"] = {
273931,
},
["Passaggio della Ricetta"] = {
273932,
},
["Glassatura"] = {
273934,
},
["Vero Nord"] = {
273935,
},
["Spiriti Incoraggiati"] = {
273942,
},
["Disarm Cosmetic"] = {
273943,
},
["Visioni di Follia"] = {
273949,
273950,
273951,
274004,
274016,
274052,
1282609,
},
["Presa del Morto"] = {
273952,
273977,
273980,
273984,
},
["Vista col Cannocchiale"] = {
273955,
},
["Tolleranza Alchemica"] = {
273956,
},
["Spruzzo di Budella"] = {
273958,
273959,
273961,
277089,
277090,
277091,
},
["Uova Sbattute"] = {
273960,
273962,
},
["Spruzzo di Vaniglia"] = {
273963,
},
["Nuvola di Farina"] = {
273967,
273968,
},
["Latte Turbinante"] = {
273969,
},
["Dolce Finale"] = {
273970,
},
["Seguace: Hobart Multivite"] = {
273971,
},
["Seguace: Magistro Umbric"] = {
273972,
},
["Seguace: John J. Keeshan"] = {
273973,
},
["Volontà del Loa"] = {
273974,
273975,
},
["Dardo di Supporto"] = {
273982,
},
["Distruzione di Cristallo"] = {
273986,
},
["Aggiunta Contrasto"] = {
273990,
},
["Velocità degli Spiriti"] = {
273991,
273992,
},
["I'm Going Fishing"] = {
273993,
},
["Sulla Spalla"] = {
273994,
},
["Detonazione Pirica"] = {
273995,
},
["Aura Cristallina"] = {
273998,
315145,
},
["Firestick Cosmetic"] = {
273999,
},
["Fiammata del Piromane"] = {
274000,
274001,
},
["Richiamo dei Marferreo"] = {
274002,
},
["Magnitudine Fusa"] = {
274003,
},
["Rimozione Maledizione di Jani"] = {
274010,
274011,
},
["Seguace: Kelsey Ferfavilla"] = {
274013,
},
["Seguace: Lilian Voss"] = {
274015,
},
["Ping Summons: End Rakjan WQ"] = {
274026,
},
["Raggio Riduttore di Colpochiaro"] = {
274031,
},
["Sangue di Midollo"] = {
274057,
},
["Evocazione: Fungariano Instabile"] = {
274058,
},
["Scossa Lacerante"] = {
274059,
},
["Azzardo del Re"] = {
274060,
},
["Profondità Crescenti"] = {
274063,
274064,
274080,
277601,
277602,
277603,
288697,
288698,
288699,
304848,
},
["Ruggito Mostruoso"] = {
274065,
303192,
399024,
1262497,
},
["The King's Gambit - Abandon"] = {
274066,
},
["Taloc Barrier Visual"] = {
274067,
},
["Contagio Glaciale"] = {
274070,
274071,
274074,
},
["Puntura di Cactus"] = {
274077,
},
["Nom to Nom Bump"] = {
274078,
},
["Morbo Putrido"] = {
274081,
274373,
},
["Sparizione Zecca del Sangue"] = {
274082,
},
["Anello di Faucighiotte"] = {
274086,
},
["Turbine Tagliente"] = {
274090,
391043,
391044,
},
["Mushroom Visual Aura"] = {
274091,
294496,
347529,
},
["Cosmetic Self - Roll -> Run"] = {
274096,
},
["Energia dei Loa"] = {
274097,
},
["Maledizione dell'Esaltato"] = {
274100,
},
["Piazzamento Macchina d'Assedio"] = {
274101,
},
["Dardo Oscuro"] = {
274102,
277189,
317956,
324141,
326712,
328411,
337616,
339904,
341131,
342159,
343287,
345552,
346843,
473715,
},
["Scelta dell'Orda"] = {
274107,
},
["Riparazione Macchina d'Assedio"] = {
274109,
279276,
279277,
},
["Globi Conduttivi"] = {
274110,
274111,
274112,
},
["Rilascio Aliante"] = {
274116,
274139,
274189,
},
["Bombardamento del Cannone d'Assedio"] = {
274117,
279478,
},
["Morte del Sacerdote del Mare"] = {
274130,
},
["Offerta: Sanguinello dei Dentineri"] = {
274131,
},
["Offerta: Birra Chiara di Selvabianca"] = {
274132,
},
["Offerta: Idromele dei Mildenhall"] = {
274133,
},
["Offerta: Bollicine del Presidio della Pesca"] = {
274134,
},
["Offerta: Brandy di Mele di Brennadam"] = {
274135,
},
["Offerta: Liquore Amaro di Cepposcuro"] = {
274136,
},
["Offerta: \"Aurora Boreale\""] = {
274137,
},
["Offerta: Caffè Forte del Maggiore"] = {
274138,
},
["Evocazione: Contadibecco"] = {
274145,
274146,
},
["Contadibecco"] = {
274150,
},
["Acqua Fangosa"] = {
274152,
},
["Frammento d'Energia"] = {
274153,
278894,
},
["Passo Acqueo"] = {
274154,
274157,
274159,
276907,
276908,
},
["Cintura Borchiata di Cornofurente"] = {
274155,
274162,
},
["Seat 1 Boat (Horde)"] = {
274160,
},
["Ride Boat (Horde)"] = {
274161,
},
["Controllo Acque"] = {
274163,
274164,
},
["Disattivazione Condotto"] = {
274166,
},
["Locus della Corruzione"] = {
274168,
},
["Oscurità Incombente"] = {
274169,
},
["Evocazione: Piuma di Tempesta"] = {
274176,
274178,
},
["Permanent Feign Death (Blood Pool)"] = {
274182,
},
["Ritorno all'Inizio"] = {
274187,
},
["Ritorno a Riva"] = {
274196,
274494,
286738,
},
["Rilascio Carica di Profondità"] = {
274197,
},
["Zul P1 Energy Controller"] = {
274198,
},
["Zul Override Display Power"] = {
274199,
},
["Summon Storm Feathers Spell U.I."] = {
274200,
},
["Summon Storm Feather, Reset"] = {
274204,
},
["Energia Esaurita"] = {
274205,
1283554,
},
["Ossa Rianimate"] = {
274210,
},
["Depth Charges (On Boat)"] = {
274211,
},
["Rivelazione Oscurità"] = {
274212,
},
["Depth Charges (On Land)"] = {
274214,
},
["Vessillo del Vento a Favore"] = {
274216,
},
["Scaltrezza delle Sorelle del Mare"] = {
274218,
},
["Abiti del Morso Velenoso"] = {
274219,
},
["Veleno del Predatore"] = {
274220,
},
["Loa Frammentato"] = {
274221,
},
["Validated Complete"] = {
274222,
274223,
},
["Uscita di Ranishu"] = {
274224,
},
["Armatura dell'Impatto del Tuono"] = {
274225,
},
["Dardo Statico"] = {
274226,
},
["Rastakhan Escort Controllo"] = {
274227,
},
["Focus sul Personaggio"] = {
274228,
274229,
},
["Velo dell'Oblio"] = {
274230,
274761,
},
["Dardo Abissale"] = {
274231,
},
["Piastre della Tempesta di Sabbia"] = {
274233,
},
["Sabbie Mutevoli"] = {
274234,
277440,
375655,
375657,
375664,
413984,
},
["Soffio Rancido"] = {
274237,
},
["In Sella al Ranishu"] = {
274238,
},
["Tenuta da Battaglia della Frenesia"] = {
274239,
},
["Frenesia Selvaggia"] = {
274240,
451276,
},
["The King's Gambit - Clean up"] = {
274241,
},
["Kill Credit: Vision of Sailor's Memory"] = {
274244,
},
["Vuoto Corrotto"] = {
274247,
274248,
},
["Storm Feather Return Home Remove Aura"] = {
274251,
},
["Nova Conduttiva"] = {
274257,
},
["Espulsione Statica"] = {
274258,
274259,
},
["Thorns Visual 1"] = {
274263,
},
["Essenza di Rakera"] = {
274266,
},
["Essenza di Kaja"] = {
274267,
},
["Essenza di Vorrik"] = {
274269,
},
["Ondate di Sangue"] = {
274270,
},
["Preghiera di Lilian"] = {
274273,
},
["In sella al Cinghiale"] = {
274275,
},
["Aggro Ping"] = {
274286,
373732,
373749,
373755,
373758,
},
["Protezione Sanguigna"] = {
274288,
274301,
},
["Annullamento Luna Nuova"] = {
274295,
373256,
},
["Forma d'Azerite"] = {
274300,
274319,
},
["Fulmine di Plasma"] = {
274302,
},
["Salterino"] = {
274306,
},
["8.0 Nazmir - Uldir Raid Exterior - Fog Creature - Cosmetic"] = {
274307,
},
["Evocazione: Coscritti"] = {
274308,
},
["Devastatore Insanguinato"] = {
274309,
274312,
274313,
274314,
},
["Evocazione: Fucilieri"] = {
274316,
},
["Evocazione: Sacerdote"] = {
274317,
},
["Scelta dell'Incantesimo"] = {
274318,
},
["Utilizzo Razzo"] = {
274332,
274510,
286860,
},
["Combattimento dei Loa"] = {
274335,
},
["Esplosione Cannone"] = {
274338,
276291,
286505,
},
["Ping Nest"] = {
274340,
},
["Mercante d'Anime"] = {
274344,
274345,
274346,
389711,
391234,
},
["Impatto del Vuoto dei Saggi delle Maree"] = {
274347,
},
["Prossimo!"] = {
274350,
390925,
},
["Rabbia di Rezan"] = {
274351,
274352,
},
["Evocazione: Caramellino"] = {
274353,
274427,
},
["Bersaglio del Cannone"] = {
274354,
},
["Rottura del Sangue"] = {
274358,
},
["Requiem dell'Abisso"] = {
274359,
274364,
274365,
274367,
},
["Scudo Salmastro"] = {
274360,
},
["Fear Trigger"] = {
274361,
},
["Sangue Infranto"] = {
274363,
},
["Biscotti Appena Sfornati di Marie"] = {
274375,
274376,
276214,
},
["Combattimento Scorretto"] = {
274377,
314599,
},
["Protezione Onirica"] = {
274379,
},
["Evocazione: Spettro Ripristinato"] = {
274380,
},
["Trappole per Ratti"] = {
274383,
274384,
274386,
274389,
295942,
295943,
295944,
295945,
},
["Protettore Solidale"] = {
274388,
274391,
274395,
},
["Fiammata Solare"] = {
274397,
274398,
274399,
420238,
420239,
420240,
428673,
},
["Scatto del Duellante"] = {
274400,
281074,
1214778,
1214779,
1214784,
},
["Evocazione: Halford"] = {
274402,
},
["Water Visual 2"] = {
274403,
},
["Water Visual 3"] = {
274405,
},
["Flame Cosmetic"] = {
274407,
},
["Sabbia Crescente"] = {
274410,
},
["Spirito Sereno"] = {
274412,
274416,
274823,
},
["Cast Spell - Return to Shore"] = {
274415,
274504,
},
["Furia della Giungla"] = {
274424,
274425,
274426,
},
["Idej Death"] = {
274428,
},
["Orologio del Ticchettio Incessante"] = {
274429,
},
["Toc"] = {
274431,
},
["Foglie Autunnali"] = {
274432,
274436,
287247,
},
["Recisione della Burrasca"] = {
274434,
},
["Fratture del Vuoto sul Terreno"] = {
274439,
},
["Visione Precisa"] = {
274444,
274445,
274446,
274447,
386876,
386877,
386878,
474738,
},
["Get Threat List and Gain Power"] = {
274449,
},
["Possesso Forbici"] = {
274457,
},
["Sala del Cuore"] = {
274461,
296042,
301770,
304236,
},
["Frenesia del Berserker"] = {
274472,
},
["Pests"] = {
274473,
},
["Pipistrello Cavalcabile"] = {
274474,
},
["Evocazione: Raptor Scheletrico"] = {
274477,
274478,
},
["Servants of the Darkness: Huln Highmountain Transform while in Vehicle for Voice"] = {
274479,
},
["Raptor Scheletrico"] = {
274480,
},
["Minions of the Darkness: Oenia Skyhorn Transform while in Vehicle for Voice"] = {
274481,
},
["Roll Dash UNUSED"] = {
274482,
},
["Banana Kajata"] = {
274484,
274573,
274575,
},
["Water Visual 4"] = {
274489,
},
["Seat 1 Boat (Alliance)"] = {
274491,
},
["Ride Boat (Alliance)"] = {
274492,
},
["Merenda della Pianta Sferzante"] = {
274498,
},
["Get In My Belly!"] = {
274499,
},
["Evocazione: Sergente Ermey"] = {
274506,
},
["Evocazione: Soldato James"] = {
274508,
},
["Seccatura"] = {
274514,
274515,
},
["Mutated Mass Cast Slow"] = {
274517,
},
["Warchief's Command: Thousand Needles!: Horde - Unlearned Taxi Orgrimmar --> Mudsprocket"] = {
274518,
},
["Corruption Pod Death Visual"] = {
274519,
},
["Cosmetic, Mining State"] = {
274524,
},
["Dynamite - Override Aura"] = {
274528,
},
["Flamethrower - Override Aura"] = {
274529,
},
["Dynamite - Cancel Override Aura"] = {
274531,
},
["Flamethrower - Cancel Override Aura"] = {
274532,
},
["Che Schifo!"] = {
274533,
},
["Eruzione della Matrice"] = {
274534,
274536,
},
["Warchief's Command: Tanaris!: Horde - Unlearned Taxi Orgrimmar --> Gadgetzan"] = {
274538,
},
["Lingua Antica"] = {
274540,
274542,
274543,
274544,
274545,
274546,
274549,
274551,
274552,
274553,
274676,
287588,
287591,
287592,
1213826,
1267080,
1267081,
},
["Piantesplosione!"] = {
274541,
},
["Soccombere al Vuoto"] = {
274554,
},
["Morso Scabroso"] = {
274555,
},
["BOT - 30 s Prosciugamento"] = {
274557,
},
["Nebbia Rivitalizzante"] = {
274569,
1331367,
1331368,
},
["Lancio della Folgore"] = {
274579,
},
["Dotted Circle Cosmetic"] = {
274580,
323745,
323747,
},
["Warchief's Command: Un'Goro Crater!: Horde - Unlearned Taxi Orgrimmar --> Marshal's Stand"] = {
274581,
},
["Slancio Rotolante"] = {
274584,
},
["Nebbie Rinvigorenti"] = {
274586,
425804,
},
["Warchief's Command: Silithus!: Horde - Unlearned Taxi Orgrimmar --> Cenarion Hold"] = {
274589,
},
["Distruzione Sferzante"] = {
274592,
},
["Pressione Arcana"] = {
274594,
},
["Esperto in Esplosioni"] = {
274596,
274597,
274598,
},
["Canoa dei Troll"] = {
274600,
274602,
279476,
290634,
290635,
292912,
},
["Evocazione: Valkyr"] = {
274601,
},
["Vengeance for Vol'jin - Wrap Up 01"] = {
274604,
},
["Taloc Blood Shield Knockback"] = {
274607,
283842,
},
["Ippogrifo di Teldrassil"] = {
274610,
},
["Vengeance for Vol'jin - Wrap Up 02a: Summon Talanji"] = {
274613,
},
["Vengeance for Vol'jin - Wrap Up 02b: Summon Rokhan"] = {
274614,
},
["Benedizione dell'Ufficiale Saggio delle Maree"] = {
274615,
274618,
},
["Protocollo di Disattivazione a Distanza"] = {
274616,
},
["Trasformazione Reietto"] = {
274626,
},
["Trasporto Cassa d'Azerite"] = {
274627,
},
["Benedizione Inferiore dei Corazzati"] = {
274631,
},
["Ricerca di Forgiatura"] = {
274637,
},
["Ispir-A-Genio"] = {
274644,
},
["Detonazione Furiosa"] = {
274645,
274648,
},
["Cosmetic Wind State"] = {
274649,
},
["Individuazione Personaggio"] = {
274651,
330005,
335911,
458456,
1216816,
1306371,
1322282,
},
["Raggio del Cavo Nero"] = {
274671,
},
["Teletrasporto: Uscita di Sicurezza"] = {
274682,
275024,
},
["Simbolo della Paura"] = {
274685,
},
["Pozione d'Azerite"] = {
274688,
},
["Cosmetic Swiftness Ward"] = {
274689,
},
["Cosmetic Reinforcing Ward"] = {
274690,
},
["Raccolta Argento della Tempesta Non Benedetto"] = {
274691,
},
["Passo Felpato"] = {
274692,
274694,
274695,
274696,
},
["Posizione Divinatoria"] = {
274699,
},
["Scia di Polvere"] = {
274702,
},
["Cosmetic - SitGround and Eat Breakable (Sethrak Kebab, Left Hand)"] = {
274705,
},
["Bastone di Vorrik"] = {
274706,
},
["Ping Summons: End Ranishu Control"] = {
274707,
},
["Bastone dell'Invocatore Celeste Rubato"] = {
274708,
},
["Assalto dell'Invocatore Celeste"] = {
274709,
},
["Vuoto Vorticoso"] = {
274712,
274714,
},
["Richiamo della Regina"] = {
274715,
},
["Cosmetic - Water Channel (Stormsage)"] = {
274717,
281119,
},
["Velo dei Segreti"] = {
274719,
},
["Spore Marce"] = {
274721,
},
["Lasciapassare del Traghetto"] = {
274724,
},
["Evocazione: Arthur Ventosaldo"] = {
274728,
},
["Blood Corruption Cosmetic"] = {
274732,
},
["Arrivo Oscuro"] = {
274733,
},
["Moxi Grogtok death comment"] = {
274736,
},
["Rito dei Teschio Ridente"] = {
274739,
},
["Zelo delle Lame Ardenti"] = {
274740,
},
["Ferocia dei Lupi Bianchi"] = {
274741,
},
["Vigore dei Roccianera"] = {
274742,
},
["Manda Earl-E a Casa"] = {
274745,
},
["Bomba Demolitrice"] = {
274754,
278654,
},
["Cancel Mind Vision"] = {
274759,
},
["Evocazione: Maschera Tiki Incantata"] = {
274760,
},
["Esplosione Bomba Demolitrice di Rum"] = {
274770,
},
["Artiglio Massiccio"] = {
274772,
330455,
},
["Evocazione: Mummia"] = {
274776,
},
["Punzecchiatura col Bastone"] = {
274779,
},
["8.0 Nazmir - Zone Finale - Blood Clone Threat"] = {
274781,
},
["Evocazione: Shandris"] = {
274783,
274931,
276790,
286084,
286085,
302530,
302531,
315381,
},
["Esplosivi di Nisha"] = {
274788,
},
["Dismiss Tradewind"] = {
274789,
},
["Uso del Fuoco"] = {
274793,
},
["Warchief's Command: Dustwallow Marsh!: Horde - Unlearned Taxi Orgrimmar --> Brackenwall Village"] = {
274808,
},
["Presa del Sollievo"] = {
274819,
},
["Trasporto Ceneri di Vol'jin"] = {
274821,
},
["Spirito della Libertà"] = {
274826,
},
["Richiamo dei Re"] = {
274831,
},
["Furia di Azurethos"] = {
274839,
274840,
274841,
},
["Visione: La Scommessa"] = {
274843,
},
["Visione: L'Orda"] = {
274844,
},
["Visione: La Capoguerra"] = {
274845,
},
["Ancorato - Ritorno al Teletrasporto"] = {
274846,
},
["Incoraggiamento alla Rapidità"] = {
274847,
},
["Warchief's Command: Southern Barrens!: Horde - Unlearned Taxi Orgrimmar --> Malaka'jin"] = {
274848,
},
["Processione di Vol'jin"] = {
274850,
283061,
283062,
},
["Maestro Gadrin"] = {
274851,
},
["Principessa Talanji"] = {
274852,
},
["Petrify Bomb Bunny Visual"] = {
274853,
},
["Vision: The Bargain - Clean Up"] = {
274855,
},
["Vision: The Horde - Clean Up"] = {
274856,
},
["Vision: The Warchief - Clean Up"] = {
274857,
},
["Pugni Ghiacciati"] = {
274888,
274889,
},
["Alito Glaciale"] = {
274891,
274892,
393417,
393443,
393451,
458168,
},
["Tempesta Congelante"] = {
274895,
336316,
336318,
336319,
336321,
336380,
374624,
374625,
},
["Spuntone di Permagelo"] = {
274896,
274900,
},
["Teletrasporto: Abisso"] = {
274897,
},
["Evocazione: Krag'wa"] = {
274898,
274899,
},
["Despawn Permafrost Spikes"] = {
274903,
},
["Toothless Eddard comment nedly"] = {
274915,
},
["Supporto dell'Alleanza"] = {
274919,
},
["Despawn Sheep"] = {
274927,
},
["Abisso Interminabile"] = {
274928,
274929,
274932,
},
["Kill Shredder Aura"] = {
274934,
274962,
281066,
},
["Evocazione: Casualizzatore"] = {
274935,
},
["Generatore di Minaccia"] = {
274938,
},
["Portale dell'Avamposto"] = {
274940,
},
["Cosmetic - Boat Target"] = {
274943,
},
["Aiuto di Krag'wa"] = {
274944,
},
["Chef's Hat - TEST"] = {
274945,
},
["Cavalca Krag'wa"] = {
274946,
},
["Lancio Operazione Reale"] = {
274947,
},
["Ping Night Elf Refugee RP"] = {
274959,
},
["In Arrivo!"] = {
274960,
},
["Permafrost Spike Visual"] = {
274961,
},
["Urto Furente"] = {
274965,
368376,
368377,
368379,
},
["Armatura dello Spirito"] = {
274969,
},
["Respiro dell'Oscurità"] = {
274972,
},
["Ornamento Magico Resiliente"] = {
274973,
279182,
},
["Trasferimento Divampante"] = {
274975,
},
["Globo della Salute"] = {
274978,
274980,
274982,
1240636,
1240640,
},
["Parassita Rigonfio"] = {
274983,
275053,
},
["Interruzione Combattimento"] = {
274985,
274987,
274988,
355207,
},
["Eruzione Terminale"] = {
274989,
},
["Lesioni Brucianti"] = {
274990,
274999,
},
["Acque Putride"] = {
274991,
275014,
275051,
},
["Potenziamento Sangue"] = {
274994,
},
["Evocazione: Katherine"] = {
274995,
274996,
277984,
277985,
},
["Armor Visual - Shaman - Rank 1"] = {
274997,
},
["Armor Visual - Shaman - Rank 2"] = {
275001,
},
["Kul Tiras Arena VO Cooldown Aura"] = {
275002,
},
["Vomito di Rum"] = {
275003,
},
["Armor Visual - Shaman - Rank 3"] = {
275005,
},
["Echi Loquaci"] = {
275008,
},
["Ping Gilnean Refugee RP"] = {
275016,
},
["Pozza di Budella"] = {
275017,
},
["Guida Grifone"] = {
275021,
298495,
298497,
326307,
373563,
421770,
},
["Carica Irruente"] = {
275022,
275023,
420946,
420947,
420948,
420951,
420956,
420958,
420967,
420979,
422052,
422055,
423420,
459776,
459779,
460965,
460966,
461998,
470015,
470022,
472781,
1215616,
1216692,
},
["Morsicatura Mostruosa"] = {
275026,
},
["Corruzione Coagulata"] = {
275027,
275057,
275061,
},
["Void Portal (Caster Summon)"] = {
275028,
},
["Activate Summon Swarm"] = {
275030,
},
["Deactivate Summon Swarm"] = {
275031,
},
["Amaraina di Zaffiro"] = {
275032,
},
["8.0 Carry Barrel - Hozen"] = {
275033,
},
["Ululato Bestiale"] = {
275034,
333929,
1223079,
},
["Zona di Pericolo"] = {
275039,
},
["Lancia delle Maree degli Zeth'jir"] = {
275041,
275042,
},
["Ira di Bwonsamdi"] = {
275046,
284663,
284666,
284673,
284687,
286672,
},
["Parola di Bwonsamdi"] = {
275047,
301757,
},
["Proselito dell'Abisso"] = {
275050,
275116,
},
["Redini Folgoranti"] = {
275052,
},
["Ira di Krag'wa"] = {
275054,
282633,
282635,
282636,
282683,
284709,
},
["Apparizione Parassita"] = {
275055,
},
["Teletrasporto: Porto del Saccheggio"] = {
275058,
293878,
},
["Sbocciapietra"] = {
275059,
},
["Lazo per Alpaca Elettrificato Supersicuro"] = {
275066,
275071,
275073,
},
["Essenza Curativa"] = {
275083,
},
["Gemma dell'Acquiescenza"] = {
275089,
},
["Supporto Sentinella"] = {
275093,
},
["Face Dest"] = {
275101,
},
["Generate Event"] = {
275104,
275106,
287332,
},
["Vugthuth Cosmetic Skirt"] = {
275108,
},
["Artiglio Marcio"] = {
275110,
},
["Falciata Malata"] = {
275112,
},
["General Trigger 66"] = {
275117,
},
["General Trigger 88"] = {
275119,
},
["Combinazione Frammenti Abissali"] = {
275121,
},
["Fiasca dell'Invisibilità"] = {
275122,
280850,
280863,
280864,
280871,
},
["Atterraggio Vampiro"] = {
275124,
275126,
},
["Really Go Fishin' Credit"] = {
275125,
},
["Invisibilità Vampirica"] = {
275127,
280355,
},
["Orso con Pesce"] = {
275128,
},
["Massa Corpulenta"] = {
275129,
},
["Decollo Vampiro"] = {
275130,
},
["Harli l'Agile"] = {
275131,
},
["Dialoghi"] = {
275133,
},
["General Trigger 89"] = {
275134,
},
["General Trigger 90"] = {
275136,
},
["P3 Transition Visual"] = {
275138,
},
["Evocazione: Flappy"] = {
275139,
275202,
280616,
},
["Pelle Runica"] = {
275140,
},
["Armor Visual - Footman - Rank 1"] = {
275141,
},
["Armor Visual - Footman - Rank 2"] = {
275142,
},
["Armor Visual - Footman - Rank 3"] = {
275143,
},
["Jaina Cutscene"] = {
275145,
275146,
281359,
281361,
},
["Scelta Alleanza"] = {
275150,
285975,
},
["Calma Silenziante"] = {
275154,
301952,
},
["Spruzzo d'Estrazione"] = {
275155,
275157,
},
["Richiamo di Zujothgul"] = {
275158,
275161,
275163,
275218,
275348,
275349,
},
["Arterie Indurite"] = {
275165,
275182,
275189,
275191,
275193,
},
["Ping Jaina"] = {
275167,
},
["Drill, Baby, Drill (Up)"] = {
275169,
},
["Corruzione Inarrestabile"] = {
275173,
275204,
},
["Grido Sonico"] = {
275175,
275177,
},
["Drill, Baby, Drill (Down)"] = {
275176,
},
["Sputo Ingioiellato"] = {
275179,
275181,
},
["Ritorno di Malfurion"] = {
275185,
},
["Ping Night Elf Refugee RP (Bank)"] = {
275187,
},
["Personal Phase"] = {
275195,
275198,
283674,
283694,
284681,
290300,
331052,
},
["Cuore Ingrossato"] = {
275203,
275205,
275209,
},
["Armor Visual - Knight - Rank 1"] = {
275206,
},
["Armor Visual - Knight - Rank 2"] = {
275207,
},
["Armor Visual - Knight - Rank 3"] = {
275208,
},
["Carry Crate"] = {
275211,
284050,
284903,
},
["Assalto Bisecante"] = {
275212,
},
["Offerta del Vuoto"] = {
275213,
1242042,
},
["Barriera Vampirica"] = {
275214,
},
["Detonazione Vampirica"] = {
275221,
275674,
280340,
},
["Soffio Fatato"] = {
275222,
280620,
280621,
280622,
},
["Cosmetic - SitHigh and Drink Breakable (Tankard)"] = {
275224,
},
["Armor Visual - Rifleman - Rank 1"] = {
275225,
},
["Armor Visual - Rifleman - Rank 2"] = {
275226,
},
["Armor Visual - Rifleman - Rank 3"] = {
275227,
},
["Liberazione Abitante"] = {
275237,
},
["Gabbia di Rovi"] = {
275241,
},
["Countdown to Despawn"] = {
275247,
},
["Summon Void Elf - Rogue"] = {
275250,
},
["Summon Void Elf - Hunter"] = {
275251,
},
["Summon Void Elf - Priest"] = {
275252,
},
["Death Visual"] = {
275253,
275380,
},
["Rilascio Azerite"] = {
275257,
},
["Armor Visual - Priest - Rank 1"] = {
275259,
},
["Armor Visual - Priest - Rank 2"] = {
275260,
},
["Armor Visual - Priest - Rank 3"] = {
275261,
},
["Propellente"] = {
275264,
},
["Lancio nel Vuoto"] = {
275265,
},
["Pesca al Volo"] = {
275266,
},
["Spore Credit"] = {
275272,
},
["Bunny - Void"] = {
275273,
},
["Ride Void Portal  Bunny"] = {
275274,
},
["Seat 1 Void Bunny"] = {
275275,
},
["Raccolta Azerite"] = {
275278,
},
["Portale del Vuoto Aperto"] = {
275282,
},
["Cosmetic - Void Hands + UseStanding"] = {
275283,
},
["Arrivo ad Atal'dazar"] = {
275288,
},
["Carry Treasure Chest (Zandalari, Gold) - Goblin"] = {
275293,
},
["Evocazione: Delaryn"] = {
275294,
},
["Teletrasporto: Palazzo dei Piaceri"] = {
275299,
},
["Gallywix Trovato"] = {
275303,
},
["Summon Gallywix's Hobgoblin (Wild)"] = {
275304,
},
["Summon Gallywix (Wild)"] = {
275305,
},
["Scioglimento..."] = {
275306,
281256,
281257,
},
["Try to Open Sweete's Chest"] = {
275309,
},
["Evocazione: Magistro Umbric"] = {
275312,
},
["Venti della Natura"] = {
275322,
275323,
},
["Rimozione Conchiglia"] = {
275331,
},
["Spinta Conchiglie di Mare"] = {
275332,
},
["Minaccioso"] = {
275338,
},
["Spruzzo Luminoso"] = {
275342,
},
["Spruzzo Notturno"] = {
275343,
},
["Detonazione Oscurata"] = {
275345,
},
["Carapace Rigido"] = {
275350,
275351,
275352,
275354,
},
["Pilastro Risonante"] = {
275360,
},
["Pilastro risonante"] = {
275362,
},
["Eccesso Tonante"] = {
275363,
275365,
},
["Piccola Maschera Vudù"] = {
275369,
},
["Calamità a Cascata"] = {
275372,
275376,
275378,
1261124,
1261125,
},
["Eco degli Elementali"] = {
275381,
462864,
},
["Elementale delle Braci"] = {
275385,
},
["Elementale delle Scintille"] = {
275386,
},
["Ping Night Elf Refugee RP (Tavern)"] = {
275392,
},
["Potenziale Esplosivo"] = {
275395,
275398,
388827,
1246030,
1246032,
},
["8.0 Raid World Boss Bonus Roll"] = {
275396,
275399,
275400,
275401,
275402,
275403,
275404,
275405,
},
["Aura Abissale"] = {
275397,
},
["8.0 Raid World Boss - Bonus Roll Prompt"] = {
275407,
275408,
275409,
275411,
275413,
275414,
275415,
275416,
},
["Punto di Rottura"] = {
275425,
275429,
387259,
387263,
428019,
431708,
},
["Ghoul Minore"] = {
275430,
1242998,
1254252,
1255830,
1277098,
1282535,
1294026,
1294029,
1294180,
},
["Aumento Probabilità di Blocco"] = {
275434,
},
["Lancia d'Azerite"] = {
275435,
275447,
},
["Carry Drink Tray"] = {
275437,
275444,
278078,
281012,
},
["Fauci Fuse"] = {
275442,
419374,
},
["Piccolo Casco da Immersione"] = {
275446,
},
["Ululato Vulcanico"] = {
275453,
275455,
275457,
},
["Evocazione: Elementale d'Azerite"] = {
275454,
},
["Morte Famelica"] = {
275460,
275461,
},
["Bomba Empia"] = {
275462,
},
["Rivelazioni Divine"] = {
275463,
275466,
275468,
275469,
387808,
387810,
387812,
},
["Trappola per Bestie di Carne"] = {
275464,
275465,
},
["Evocazione: Bestia di Carne"] = {
275467,
308209,
327207,
},
["Luce Interiore"] = {
275477,
275481,
275483,
342809,
342813,
344009,
355897,
386553,
386556,
386568,
451894,
1261111,
1261113,
1261159,
1261160,
},
["Troll Forest Cafe: Zandalari Mask Eyes"] = {
275482,
},
["Punto di Ancoraggio"] = {
275484,
309392,
324236,
352430,
404260,
413677,
439625,
441183,
441728,
1239130,
},
["Sorpresa!"] = {
275486,
318791,
318859,
318873,
320566,
},
["Putrefazione di G'huun"] = {
275487,
},
["Flusso in Crescita"] = {
275488,
275495,
275499,
275502,
},
["Sollevazione d'Azerite"] = {
275491,
275493,
275494,
},
["Ristabilizzazione Matrice Energetica"] = {
275492,
},
["Giustizia Indomabile"] = {
275496,
},
["Cosmetic - Water Splash on Landing Interrupt (Small)"] = {
275508,
},
["Precisione Orbitale"] = {
275509,
275514,
275517,
},
["World PvP - New Bounty Horde Sound Only"] = {
275512,
},
["World PvP - New Bounty Alliance Sound Only"] = {
275513,
},
["Post Blood Elemental"] = {
275515,
275516,
},
["Spawn Bwonsamdi"] = {
275522,
},
["Malfunzionamento Guardaroba"] = {
275524,
275565,
},
["Palco"] = {
275526,
1218622,
},
["Prova del Vigore"] = {
275529,
275531,
275532,
275540,
385008,
385009,
385012,
385013,
1298903,
},
["Resti di Costume"] = {
275530,
},
["Ping Night Elf Refugee RP (Auction House)"] = {
275535,
},
["Summon Gyrocopter Vehicle"] = {
275538,
},
["Profondità delle Ombre"] = {
275541,
275542,
275544,
451308,
},
["Calibrazione Canale di Comunicazione"] = {
275547,
},
["Conferma Orientamento Strumento"] = {
275548,
},
["Delfinamento"] = {
275550,
},
["General Trigger 3 to Vehicle"] = {
275551,
},
["Sussurri di G'huun"] = {
275556,
},
["Vol'dun Esplode Scene"] = {
275559,
},
["Adrenalina Fiammeggiante"] = {
275560,
},
["Pelliccia Ardente"] = {
275561,
275562,
},
["Mani Insensibili"] = {
275566,
},
["Folgore del Cristallo Vincolante"] = {
275567,
},
["Rivestimento Spesso"] = {
275573,
},
["Armato Fino ai Denti"] = {
275576,
},
["Void FX"] = {
275580,
275586,
},
["Ping Umbric - Ready To Leave"] = {
275582,
},
["Missile del Rospo"] = {
275585,
},
["Ingresso nel Vuoto"] = {
275587,
280944,
},
["Teletrasporto: Redenzione del Vento"] = {
275590,
},
["Cosmetic - Ready Rifle Upper (Breakable)"] = {
275595,
},
["Evocazione: Gebish Scambiabot"] = {
275599,
},
["Kill Credit: Kua'fon"] = {
275601,
},
["Litania Devota"] = {
275602,
391209,
},
["Terrore Puro"] = {
275607,
390919,
},
["Pascolo"] = {
275610,
},
["Fumo d'Azerite"] = {
275613,
275614,
275616,
},
["Lancio Bolla"] = {
275615,
},
["Troll Forest Cafe: Lightning & Thunder"] = {
275618,
},
["Deadliest Cache: Summon Finale"] = {
275622,
},
["Serpente del Sangue di Nazjatar"] = {
275623,
},
["Guzbert Return Scene"] = {
275625,
},
["Respiro del Santuario"] = {
275630,
275633,
275640,
275646,
275660,
275661,
275662,
275666,
},
["Colpi Polverizzanti"] = {
275632,
275670,
275672,
275689,
387951,
387952,
387953,
387954,
387996,
},
["Bruciapiedi"] = {
275636,
275638,
275639,
275644,
275650,
275653,
},
["Lancio Foglie"] = {
275641,
},
["Lancio Palla di Fuoco"] = {
275649,
},
["Cosmetic - Stand and Drink Breakable (Tankard)"] = {
275652,
},
["Lancio Roccioso"] = {
275665,
},
["Espulsione Gelida"] = {
275675,
304213,
},
["Inferno d'Azerite"] = {
275678,
},
["Cassa Rubata"] = {
275679,
},
["Furia Sfrenata"] = {
275681,
320770,
343006,
},
["Guadagno Punti Conquista"] = {
275682,
},
["Ping Night Elf Refugee RP (Landscaper Ed)"] = {
275683,
},
["Calcio del Caprone"] = {
275688,
},
["Sogni Esasperanti"] = {
275690,
275717,
275718,
},
["Evocazione: Trasporto Cuorventoso"] = {
275691,
278168,
},
["Evocazione: Flynn Ventofermo"] = {
275695,
283812,
283813,
430243,
430244,
},
["Pensieri Sovvertiti"] = {
275700,
},
["Crescita Zucca"] = {
275711,
275714,
275715,
},
["Arco di Fuoco"] = {
275719,
},
["Attivazione Teletrasporto"] = {
275721,
310196,
},
["Sussurri dei Dannati"] = {
275722,
275725,
275726,
},
["Play Scene: Arrival at Daelin's Gate"] = {
275723,
275728,
},
["Deadliest Cache: Desummon Finale"] = {
275730,
},
["Saltatori del Tecnostruzzo Corridore NX-01"] = {
275731,
},
["Possesso Zucca"] = {
275732,
},
["Canalizzazione Frontale"] = {
275736,
1226628,
},
["Evocazione: Cuorventoso"] = {
275741,
},
["Spruzzo Velenoso"] = {
275743,
276219,
434133,
434135,
434137,
461630,
1288228,
1288231,
1288236,
},
["Falcetto"] = {
275746,
},
["Zanna Paralizzante"] = {
275748,
},
["Check if Ingrid's quest is completed"] = {
275751,
},
["Oculare Rivelatore Portatile"] = {
275755,
},
["Rovi Graffianti"] = {
275776,
},
["Sethrak Missiles (Spiral Vortex - FINAL EXPLOSION)"] = {
275780,
},
["Liuto"] = {
275785,
},
["Bombe Giganti"] = {
275786,
275799,
275800,
275803,
},
["Ping Night Elf Refugee RP (Farmer Wollerton)"] = {
275787,
},
["Mojo di Krag'wa"] = {
275790,
},
["Cancel Krag'wa Mojo"] = {
275791,
},
["Assalto Immolante"] = {
275793,
},
["Aura Fusa"] = {
275797,
275798,
345521,
345522,
},
["Teletrasporto: Forte dei Marefiero"] = {
275801,
},
["Bomba Gigante"] = {
275805,
469359,
469361,
1218983,
1218984,
1226627,
},
["Urlo di Rinforzo"] = {
275826,
},
["Saltatori del Tecnostruzzo Corridore NX-02"] = {
275827,
},
["Cosmetic - Smoking Feet"] = {
275830,
},
["Mortar Protection Aura"] = {
275831,
275856,
},
["Copertura di Veleno Pungente"] = {
275835,
},
["Pterrordattilo Blu"] = {
275837,
},
["Predapalude Catturato"] = {
275838,
},
["Metro della Corruzione"] = {
275839,
},
["Graffiadune Voldunai"] = {
275840,
},
["Brulicasangue della Spedizione"] = {
275841,
},
["Cosmetic - SitHigh and Cheer/Applaud/Shout Breakable"] = {
275842,
},
["Scossa dell'Onda Rabbiosa"] = {
275843,
},
["Cosmetic - SitHigh and Cheer/Applaud/Shout Effect"] = {
275845,
},
["Mortaio di Ar'gorok"] = {
275852,
275870,
},
["Venti di Pa'ku"] = {
275857,
286408,
},
["Grifone Fosco dei Crestabianca"] = {
275859,
},
["Placche Rinforzate"] = {
275860,
275864,
275867,
1220894,
},
["Guardacoste dei Sacraonda"] = {
275866,
},
["Ricognitore Marittimo dei Marefiero"] = {
275868,
},
["Energy Bar Cosmetics"] = {
275872,
},
["Pelle Fulminante"] = {
275874,
},
["Stivali Razzo: Razzi di Coda"] = {
275875,
},
["Dispositivo Sconosciuto"] = {
275876,
},
["Zandalari Mask 01"] = {
275878,
},
["Vento Tagliente"] = {
275880,
328540,
},
["Sferzastrade Massiccio"] = {
275884,
275885,
},
["Ping Flynn, Reached Chest"] = {
275890,
},
["Resa nel Duello"] = {
275891,
},
["Pronto per Esplodere"] = {
275892,
275893,
275894,
},
["Squarcio di Kimbul"] = {
275895,
},
["Lame nell'Ombra"] = {
275896,
279752,
279754,
},
["Pelle Scintillante"] = {
275900,
},
["Tempra dell'Enorme"] = {
275901,
},
["Simon Affrontato"] = {
275902,
},
["Muso di Maiale"] = {
275903,
},
["Ritrovamento Cadavere"] = {
275904,
},
["Artigli Distorti"] = {
275906,
275908,
275909,
},
["Ping Flynn, Take Chest"] = {
275910,
},
["Tartufo Turbo"] = {
275911,
},
["Ping Undead Refugee RP"] = {
275912,
},
["Riavvio Guardiani"] = {
275913,
},
["Ripristino Disco di Rioriginazione"] = {
275914,
},
["Patto di Bwonsamdi"] = {
275915,
275916,
287840,
287841,
287849,
288375,
288383,
288385,
288389,
288684,
288685,
288686,
288692,
289876,
289877,
289878,
289879,
289880,
289881,
289882,
289883,
289884,
289913,
289914,
289917,
290024,
356391,
356959,
364915,
},
["Ululato Echeggiante"] = {
275917,
275918,
403319,
410247,
},
["Acqua Soffocante"] = {
275922,
},
["Abbraccio dei Caduti Oscuri"] = {
275924,
275926,
},
["Turbine di Giada"] = {
275927,
275993,
},
["Decadimento Straziante"] = {
275929,
275930,
275931,
},
["Potere Ribollente"] = {
275934,
275935,
275936,
},
["Bile Fusa"] = {
275940,
},
["Porto del Saccheggio per l'Ammiraglia"] = {
275954,
},
["Porto del Saccheggio per la Nave"] = {
275955,
},
["Ammiraglia per il Porto del Saccheggio"] = {
275956,
},
["Nave per il Porto del Saccheggio"] = {
275957,
},
["Nave per l'Ammiraglia"] = {
275958,
},
["Ammiraglia per la Nave"] = {
275959,
},
["Sputo d'Ossa"] = {
275960,
},
["Spawn Scaling"] = {
275961,
},
["Sputo di Terra"] = {
275962,
411162,
},
["Armor Visual - Raider - Rank 1"] = {
275963,
},
["Armor Visual - Raider - Rank 2"] = {
275964,
},
["Armor Visual - Raider - Rank 3"] = {
275965,
},
["Rutto Fumoso"] = {
275967,
},
["Traccia di Vapore"] = {
275971,
},
["Picchi Nebbiosi"] = {
275975,
276025,
280386,
388682,
},
["Evocazione: Murloc Morto"] = {
275977,
},
["Fumo Nocivo"] = {
275982,
275985,
},
["Auto-Complete"] = {
275988,
278037,
283830,
},
["Scarico Conflagrante"] = {
275990,
},
["Catalizzatore Zampillante"] = {
275992,
275994,
275999,
},
["Nova del Crepuscolo"] = {
275997,
},
["Nature Visual 3 - Grow Flowers Nearby"] = {
276001,
},
["Fulmine Abissale"] = {
276003,
},
["Nature Visual 4 - Flower Footsteps"] = {
276004,
},
["Escoriazione"] = {
276007,
276027,
433896,
439632,
},
["Geyser di Vapore"] = {
276008,
276011,
276015,
276019,
},
["Raffica Devastante"] = {
276010,
276016,
276017,
276035,
},
["Minion of Zul Autoattack Override"] = {
276013,
276032,
},
["Missile del Calamaro"] = {
276018,
},
["Fauci di Ferro"] = {
276021,
276026,
410973,
410978,
410980,
410981,
},
["Araldo della Rovina"] = {
276023,
},
["Tartufo Viola"] = {
276024,
},
["Affondi Selvaggi"] = {
276036,
283900,
283901,
395841,
395842,
1315567,
1315568,
},
["Fragore Scheletrico"] = {
276037,
276038,
},
["Tartufo Delizioso"] = {
276041,
},
["Evocazione: Fendimaree"] = {
276045,
},
["Tempesta Sacra"] = {
276050,
276060,
1316505,
1316506,
1316507,
1316510,
1316512,
1316816,
},
["Marchio del Delfino"] = {
276058,
},
["Glifo - Delfino"] = {
276059,
},
["Creazione Teschio"] = {
276065,
334787,
},
["Teschio di Troll"] = {
276066,
276089,
},
["Nature Visual 6 - Nature Missiles"] = {
276069,
},
["Teschio in Bocca"] = {
276071,
334812,
344717,
},
["Filo Avvelenato"] = {
276072,
276076,
276083,
},
["Evocazione: Teschio di Troll"] = {
276074,
},
["Trivellazione"] = {
276081,
276082,
},
["Arcane Visual - Moonkin"] = {
276085,
},
["Marchio del Saltaonde"] = {
276087,
},
["Glifo - Saltaonde"] = {
276088,
},
["Pietra della Rabdomanzia"] = {
276090,
276168,
276169,
276170,
281396,
281398,
},
["Mucchio di Neve"] = {
276092,
401541,
1237804,
},
["Presenza di Sangue"] = {
276093,
276094,
},
["Trappola Entropica"] = {
276095,
276097,
},
["Pugnali Taglienti"] = {
276099,
},
["Vero Capo di Zandalar"] = {
276119,
},
["Marchio del Volatile Umile"] = {
276120,
},
["Glifo - Volatile Umile"] = {
276121,
281323,
},
["Asso di Burrasche"] = {
276124,
},
["Due di Burrasche"] = {
276125,
},
["Tre di Burrasche"] = {
276126,
},
["Quattro di Burrasche"] = {
276127,
},
["Cinque di Burrasche"] = {
276128,
},
["Sei di Burrasche"] = {
276129,
},
["Sette di Burrasche"] = {
276130,
},
["Otto di Burrasche"] = {
276131,
},
["Irruenza Soffocante"] = {
276132,
},
["Area Trigger Suppression"] = {
276134,
},
["Asso di Maree"] = {
276136,
},
["Due di Maree"] = {
276137,
},
["Tre di Maree"] = {
276138,
},
["Quattro di Maree"] = {
276139,
},
["Cinque di Maree"] = {
276140,
},
["Sei di Maree"] = {
276141,
},
["Sette di Maree"] = {
276142,
},
["Otto di Maree"] = {
276143,
},
["Rejuvenating Tides (KILL THIS DNT)"] = {
276145,
},
["Maree Rinvigorenti"] = {
276146,
},
["Sole dell'Alba"] = {
276152,
276153,
276154,
},
["Corteccia Rocciosa"] = {
276155,
276156,
276157,
},
["Goggle Cosmetic"] = {
276158,
},
["Distance Triggers"] = {
276171,
},
["Carrying Rug"] = {
276172,
},
["Lontano"] = {
276173,
276174,
296988,
296992,
334819,
334820,
},
["Presa Teschio"] = {
276175,
334821,
},
["Applicazione Equipaggiamento"] = {
276177,
276178,
276179,
276180,
276181,
276182,
276183,
276184,
276185,
276186,
276228,
276230,
285840,
285842,
},
["Asso di Abissi"] = {
276187,
},
["Due di Abissi"] = {
276188,
},
["Tre di Abissi"] = {
276189,
},
["Quattro di Abissi"] = {
276190,
},
["Cinque di Abissi"] = {
276191,
},
["Sei di Abissi"] = {
276192,
},
["Sette di Abissi"] = {
276193,
},
["Otto di Abissi"] = {
276194,
},
["Caduta nelle Profondità"] = {
276196,
276199,
},
["Offerta Gelato"] = {
276201,
},
["Lancio Cavolo"] = {
276203,
277335,
331465,
331472,
429919,
},
["Asso di Barricate"] = {
276204,
},
["Due di Barricate"] = {
276205,
},
["Tre di Barricate"] = {
276206,
},
["Quattro di Barricate"] = {
276207,
},
["Cinque di Barricate"] = {
276208,
},
["Sei di Barricate"] = {
276209,
},
["Sette di Barricate"] = {
276210,
},
["Otto di Barricate"] = {
276211,
},
["Evocazione: B.O.O.M.B.A."] = {
276212,
},
["In Sella all'Alalesta"] = {
276220,
276221,
276761,
276906,
276909,
277173,
277175,
280789,
280790,
280791,
280792,
},
["Ride Swiftwing (DNT)"] = {
276222,
281079,
},
["Benedizione delle Acque"] = {
276226,
},
["Micromissili"] = {
276229,
276231,
276234,
1214800,
},
["Nave dell'Orda"] = {
276232,
},
["Can't See Kelsey"] = {
276235,
},
["Can't See Keeshan"] = {
276236,
},
["Carne di Bivalve di Fiume"] = {
276237,
},
["Cancel Can't See Kelsey"] = {
276238,
},
["Cancel Can't See Keeshan"] = {
276239,
},
["Rowing (Right, Undead Male)"] = {
276241,
},
["Rowing (Left, Undead Male)"] = {
276242,
},
["Env"] = {
276245,
},
["Event"] = {
276251,
281395,
298250,
},
["Cannon Shot - Aura"] = {
276254,
},
["Sacca di Pelli della Tempesta"] = {
276256,
},
["Presa in Giro"] = {
276257,
290797,
317509,
1304558,
},
["Squid Tentacle Beam"] = {
276261,
},
["Pozione di Ristoro"] = {
276263,
},
["Squid Splats"] = {
276264,
},
["Squid Pull Complete"] = {
276267,
},
["Scarica Parassitica"] = {
276276,
},
["Ping Flynn, Show Contract"] = {
276279,
276295,
276296,
},
["Crescita Parassita"] = {
276281,
},
["Uragano Tagliente"] = {
276282,
276286,
},
["Contusione Turbinante"] = {
276292,
},
["Lettura Contratto"] = {
276293,
276298,
},
["Scarica Rigonfia"] = {
276299,
},
["Salvataggio del Calamaro"] = {
276300,
},
["Una Monetina per i Tuoi Pensieri"] = {
276303,
276304,
},
["Lettura dei Dettagli"] = {
276305,
},
["Lettura del Contratto"] = {
276306,
},
["Lettura dei Titoli"] = {
276307,
},
["Ping Flynn, 03 Accepted"] = {
276310,
},
["Teleport to Jaina (Self)"] = {
276311,
294917,
},
["Carry Treasure Chest (TreasureChest01HD)"] = {
276320,
},
["Stivali da Salto di Kelsey"] = {
276421,
},
["Fiamma della Candela dei Coboldi"] = {
276422,
},
["Posizionamento Documenti Falsificati"] = {
276423,
},
["Sete Divorante"] = {
276424,
401443,
},
["Ping Nightborne"] = {
276430,
},
["Carne in Decomposizione"] = {
276432,
276434,
319831,
319998,
1261396,
},
["Despawn Loh"] = {
276437,
},
["Residuo Abissale"] = {
276440,
},
["Stivali da Acqua di Kelsey"] = {
276442,
},
["8.0 Islands - Questgiver - Royston - Volatile Cure-all"] = {
276443,
},
["8.0 Islands - Questgiver - Royston - Key"] = {
276444,
},
["8.0 Islands - Questgiver - Royston - Pickaxe"] = {
276445,
},
["8.0 Islands - Questgiver - Royston - Knife"] = {
276446,
},
["8.0 Islands - Questgiver - Royston - Runestone"] = {
276447,
},
["8.0 Islands - Questgiver - Royston - Shovel"] = {
276448,
},
["8.0 Islands - Questgiver - Royston - Torch"] = {
276449,
},
["8.0 Islands - Questgiver - Aerin - Volatile Cure-all"] = {
276450,
},
["8.0 Islands - Questgiver - Aerin - Generic Aid"] = {
276451,
},
["8.0 Islands - Questgiver - Aerin - Key"] = {
276452,
},
["8.0 Islands - Questgiver - Aerin - Pickaxe"] = {
276453,
},
["8.0 Islands - Questgiver - Aerin - Knife"] = {
276454,
},
["8.0 Islands - Questgiver - Aerin - Runestone"] = {
276455,
},
["8.0 Islands - Questgiver - Aerin - Shovel"] = {
276456,
},
["8.0 Islands - Questgiver - Aerin - Torch"] = {
276457,
},
["8.0 Islands - Questgiver - Arwan - Volatile Cure-all"] = {
276458,
},
["8.0 Islands - Questgiver - Arwan - Generic Aid"] = {
276459,
},
["8.0 Islands - Questgiver - Arwan - Key"] = {
276460,
},
["8.0 Islands - Questgiver - Arwan - Pickaxe"] = {
276461,
},
["8.0 Islands - Questgiver - Arwan - Knife"] = {
276462,
},
["8.0 Islands - Questgiver - Arwan - Runestone"] = {
276463,
},
["8.0 Islands - Questgiver - Arwan - Shovel"] = {
276464,
},
["8.0 Islands - Questgiver - Arwan - Torch"] = {
276465,
},
["8.0 Islands - Questgiver - Brunold - Volatile Cure-all"] = {
276466,
},
["8.0 Islands - Questgiver - Brunold - Generic Aid"] = {
276467,
},
["8.0 Islands - Questgiver - Brunold - Key"] = {
276468,
},
["8.0 Islands - Questgiver - Brunold - Pickaxe"] = {
276469,
},
["8.0 Islands - Questgiver - Brunold - Knife"] = {
276470,
},
["8.0 Islands - Questgiver - Brunold - Runestone"] = {
276471,
},
["8.0 Islands - Questgiver - Brunold - Shovel"] = {
276472,
},
["8.0 Islands - Questgiver - Brunold - Torch"] = {
276473,
},
["8.0 Islands - Questgiver - Burgle - Volatile Cure-all"] = {
276474,
},
["8.0 Islands - Questgiver - Burgle - Generic Aid"] = {
276475,
},
["8.0 Islands - Questgiver - Burgle - Key"] = {
276476,
},
["8.0 Islands - Questgiver - Burgle - Pickaxe"] = {
276477,
},
["8.0 Islands - Questgiver - Burgle - Knife"] = {
276478,
},
["8.0 Islands - Questgiver - Burgle - Runestone"] = {
276479,
},
["8.0 Islands - Questgiver - Burgle - Shovel"] = {
276480,
},
["8.0 Islands - Questgiver - Burgle - Torch"] = {
276481,
},
["8.0 Islands - Questgiver - Deshi - Volatile Cure-all"] = {
276482,
},
["8.0 Islands - Questgiver - Deshi - Generic Aid"] = {
276483,
},
["8.0 Islands - Questgiver - Deshi - Key"] = {
276484,
},
["8.0 Islands - Questgiver - Deshi - Pickaxe"] = {
276485,
},
["8.0 Islands - Questgiver - Deshi - Knife"] = {
276486,
},
["8.0 Islands - Questgiver - Deshi - Runestone"] = {
276487,
},
["8.0 Islands - Questgiver - Deshi - Shovel"] = {
276488,
},
["8.0 Islands - Questgiver - Deshi - Torch"] = {
276489,
},
["8.0 Islands - Questgiver - Flickerwick - Volatile Cure-all"] = {
276490,
},
["8.0 Islands - Questgiver - Flickerwick - Generic Aid"] = {
276491,
},
["8.0 Islands - Questgiver - Flickerwick - Key"] = {
276492,
},
["8.0 Islands - Questgiver - Flickerwick - Pickaxe"] = {
276493,
},
["8.0 Islands - Questgiver - Flickerwick - Knife"] = {
276494,
},
["8.0 Islands - Questgiver - Flickerwick - Runestone"] = {
276495,
},
["8.0 Islands - Questgiver - Flickerwick - Shovel"] = {
276496,
},
["8.0 Islands - Questgiver - Flickerwick - Torch"] = {
276497,
},
["8.0 Islands - Questgiver - Frankie - Volatile Cure-all"] = {
276498,
},
["8.0 Islands - Questgiver - Frankie - Generic Aid"] = {
276499,
},
["8.0 Islands - Questgiver - Frankie - Key"] = {
276500,
},
["8.0 Islands - Questgiver - Frankie - Pickaxe"] = {
276501,
},
["8.0 Islands - Questgiver - Frankie - Knife"] = {
276502,
},
["8.0 Islands - Questgiver - Frankie - Runestone"] = {
276503,
},
["8.0 Islands - Questgiver - Frankie - Shovel"] = {
276504,
},
["8.0 Islands - Questgiver - Frankie - Torch"] = {
276505,
},
["8.0 Islands - Questgiver - Gimzy - Volatile Cure-all"] = {
276506,
},
["8.0 Islands - Questgiver - Gimzy - Generic Aid"] = {
276507,
},
["8.0 Islands - Questgiver - Gimzy - Key"] = {
276508,
},
["8.0 Islands - Questgiver - Gimzy - Pickaxe"] = {
276509,
},
["8.0 Islands - Questgiver - Gimzy - Knife"] = {
276510,
},
["8.0 Islands - Questgiver - Gimzy - Runestone"] = {
276511,
},
["8.0 Islands - Questgiver - Gimzy - Shovel"] = {
276512,
},
["8.0 Islands - Questgiver - Gimzy - Torch"] = {
276513,
},
["8.0 Islands - Questgiver - Gregg - Volatile Cure-all"] = {
276514,
},
["8.0 Islands - Questgiver - Gregg - Generic Aid"] = {
276515,
},
["8.0 Islands - Questgiver - Gregg - Key"] = {
276516,
},
["8.0 Islands - Questgiver - Gregg - Pickaxe"] = {
276517,
},
["8.0 Islands - Questgiver - Gregg - Knife"] = {
276518,
},
["8.0 Islands - Questgiver - Gregg - Runestone"] = {
276519,
},
["8.0 Islands - Questgiver - Gregg - Shovel"] = {
276520,
},
["8.0 Islands - Questgiver - Gregg - Torch"] = {
276521,
},
["Pre-Bridge Visual"] = {
276522,
},
["8.0 Islands - Questgiver - Grubby - Volatile Cure-all"] = {
276523,
},
["8.0 Islands - Questgiver - Grubby - Generic Aid"] = {
276524,
},
["8.0 Islands - Questgiver - Grubby - Key"] = {
276525,
},
["8.0 Islands - Questgiver - Grubby - Pickaxe"] = {
276526,
},
["8.0 Islands - Questgiver - Grubby - Knife"] = {
276527,
},
["8.0 Islands - Questgiver - Grubby - Runestone"] = {
276528,
},
["8.0 Islands - Questgiver - Grubby - Shovel"] = {
276529,
},
["8.0 Islands - Questgiver - Grubby - Torch"] = {
276530,
},
["8.0 Islands - Questgiver - Karyn - Volatile Cure-all"] = {
276531,
},
["8.0 Islands - Questgiver - Karyn - Generic Aid"] = {
276532,
},
["8.0 Islands - Questgiver - Karyn - Key"] = {
276533,
},
["8.0 Islands - Questgiver - Karyn - Pickaxe"] = {
276534,
},
["8.0 Islands - Questgiver - Karyn - Knife"] = {
276535,
},
["8.0 Islands - Questgiver - Karyn - Runestone"] = {
276536,
},
["8.0 Islands - Questgiver - Karyn - Shovel"] = {
276537,
},
["8.0 Islands - Questgiver - Karyn - Torch"] = {
276538,
},
["8.0 Islands - Questgiver - Longpaws - Volatile Cure-all"] = {
276541,
},
["8.0 Islands - Questgiver - Longpaws - Generic Aid"] = {
276542,
},
["8.0 Islands - Questgiver - Longpaws - Key"] = {
276543,
},
["8.0 Islands - Questgiver - Longpaws - Pickaxe"] = {
276544,
},
["8.0 Islands - Questgiver - Longpaws - Knife"] = {
276545,
},
["8.0 Islands - Questgiver - Longpaws - Runestone"] = {
276546,
},
["8.0 Islands - Questgiver - Longpaws - Shovel"] = {
276547,
},
["8.0 Islands - Questgiver - Longpaws - Torch"] = {
276548,
},
["8.0 Islands - Questgiver - Manape - Volatile Cure-all"] = {
276549,
},
["8.0 Islands - Questgiver - Manape - Generic Aid"] = {
276550,
},
["8.0 Islands - Questgiver - Manape - Key"] = {
276551,
},
["8.0 Islands - Questgiver - Manape - Pickaxe"] = {
276552,
},
["8.0 Islands - Questgiver - Manape - Knife"] = {
276553,
},
["8.0 Islands - Questgiver - Manape - Runestone"] = {
276554,
},
["8.0 Islands - Questgiver - Manape - Shovel"] = {
276555,
},
["8.0 Islands - Questgiver - Manape - Torch"] = {
276556,
},
["8.0 Islands - Questgiver - Nizhoni - Volatile Cure-all"] = {
276557,
},
["8.0 Islands - Questgiver - Nizhoni - Generic Aid"] = {
276558,
},
["8.0 Islands - Questgiver - Nizhoni - Key"] = {
276559,
},
["8.0 Islands - Questgiver - Nizhoni - Pickaxe"] = {
276560,
},
["8.0 Islands - Questgiver - Nizhoni - Knife"] = {
276561,
},
["8.0 Islands - Questgiver - Nizhoni - Runestone"] = {
276562,
},
["8.0 Islands - Questgiver - Nizhoni - Shovel"] = {
276563,
},
["8.0 Islands - Questgiver - Nizhoni - Torch"] = {
276564,
},
["8.0 Islands - Questgiver - Old Li - Volatile Cure-all"] = {
276565,
},
["8.0 Islands - Questgiver - Old Li - Generic Aid"] = {
276566,
},
["8.0 Islands - Questgiver - Old Li - Key"] = {
276567,
},
["8.0 Islands - Questgiver - Old Li - Pickaxe"] = {
276570,
},
["8.0 Islands - Questgiver - Old Li - Knife"] = {
276571,
},
["8.0 Islands - Questgiver - Old Li - Runestone"] = {
276572,
},
["8.0 Islands - Questgiver - Old Li - Shovel"] = {
276573,
},
["8.0 Islands - Questgiver - Old Li - Torch"] = {
276574,
},
["8.0 Islands - Questgiver - Spooner - Volatile Cure-all"] = {
276575,
},
["8.0 Islands - Questgiver - Spooner - Generic Aid"] = {
276576,
},
["8.0 Islands - Questgiver - Spooner - Key"] = {
276577,
},
["8.0 Islands - Questgiver - Spooner - Pickaxe"] = {
276578,
},
["8.0 Islands - Questgiver - Spooner - Knife"] = {
276579,
},
["8.0 Islands - Questgiver - Spooner - Runestone"] = {
276580,
},
["8.0 Islands - Questgiver - Spooner - Shovel"] = {
276581,
},
["8.0 Islands - Questgiver - Spooner - Torch"] = {
276582,
},
["8.0 Islands - Questgiver - Sylvester - Volatile Cure-all"] = {
276583,
},
["8.0 Islands - Questgiver - Sylvester - Generic Aid"] = {
276584,
},
["8.0 Islands - Questgiver - Sylvester - Key"] = {
276585,
},
["8.0 Islands - Questgiver - Sylvester - Pickaxe"] = {
276586,
},
["8.0 Islands - Questgiver - Sylvester - Knife"] = {
276587,
},
["8.0 Islands - Questgiver - Sylvester - Runestone"] = {
276588,
},
["8.0 Islands - Questgiver - Sylvester - Shovel"] = {
276589,
},
["8.0 Islands - Questgiver - Sylvester - Torch"] = {
276590,
},
["8.0 Islands - Questgiver - Taz'anga - Volatile Cure-all"] = {
276591,
},
["8.0 Islands - Questgiver - Taz'anga - Generic Aid"] = {
276592,
},
["8.0 Islands - Questgiver - Taz'anga - Key"] = {
276593,
},
["8.0 Islands - Questgiver - Taz'anga - Pickaxe"] = {
276594,
},
["8.0 Islands - Questgiver - Taz'anga - Knife"] = {
276595,
},
["8.0 Islands - Questgiver - Taz'anga - Runestone"] = {
276596,
},
["8.0 Islands - Questgiver - Taz'anga - Shovel"] = {
276597,
},
["8.0 Islands - Questgiver - Taz'anga - Torch"] = {
276598,
},
["8.0 Islands - Questgiver - Tinny - Volatile Cure-all"] = {
276599,
},
["8.0 Islands - Questgiver - Tinny - Generic Aid"] = {
276600,
},
["8.0 Islands - Questgiver - Tinny - Key"] = {
276601,
},
["8.0 Islands - Questgiver - Tinny - Pickaxe"] = {
276602,
},
["8.0 Islands - Questgiver - Tinny - Knife"] = {
276603,
},
["8.0 Islands - Questgiver - Tinny - Runestone"] = {
276604,
},
["8.0 Islands - Questgiver - Tinny - Shovel"] = {
276605,
},
["8.0 Islands - Questgiver - Tinny - Torch"] = {
276606,
},
["8.0 Islands - Questgiver - Tweets - Volatile Cure-all"] = {
276607,
},
["8.0 Islands - Questgiver - Tweets - Generic Aid"] = {
276608,
},
["8.0 Islands - Questgiver - Tweets - Key"] = {
276609,
},
["8.0 Islands - Questgiver - Tweets - Pickaxe"] = {
276610,
},
["8.0 Islands - Questgiver - Tweets - Knife"] = {
276611,
},
["8.0 Islands - Questgiver - Tweets - Runestone"] = {
276612,
},
["8.0 Islands - Questgiver - Tweets - Shovel"] = {
276613,
},
["8.0 Islands - Questgiver - Tweets - Torch"] = {
276614,
},
["8.0 Islands - Questgiver - Two-Socks - Volatile Cure-all"] = {
276615,
},
["8.0 Islands - Questgiver - Two-Socks - Generic Aid"] = {
276616,
},
["8.0 Islands - Questgiver - Two-Socks - Key"] = {
276617,
},
["8.0 Islands - Questgiver - Two-Socks - Pickaxe"] = {
276618,
},
["8.0 Islands - Questgiver - Two-Socks - Knife"] = {
276619,
},
["8.0 Islands - Questgiver - Two-Socks - Runestone"] = {
276620,
},
["8.0 Islands - Questgiver - Two-Socks - Shovel"] = {
276621,
},
["8.0 Islands - Questgiver - Two-Socks - Torch"] = {
276622,
},
["8.0 Islands - Questgiver - Valero - Volatile Cure-all"] = {
276623,
},
["8.0 Islands - Questgiver - Valero - Generic Aid"] = {
276624,
},
["8.0 Islands - Questgiver - Valero - Key"] = {
276625,
},
["8.0 Islands - Questgiver - Valero - Pickaxe"] = {
276626,
},
["8.0 Islands - Questgiver - Valero - Knife"] = {
276627,
},
["8.0 Islands - Questgiver - Valero - Runestone"] = {
276628,
},
["8.0 Islands - Questgiver - Valero - Shovel"] = {
276629,
},
["8.0 Islands - Questgiver - Valero - Torch"] = {
276630,
},
["8.0 Islands - Questgiver - Vizio - Volatile Cure-all"] = {
276631,
},
["8.0 Islands - Questgiver - Vizio - Generic Aid"] = {
276632,
},
["8.0 Islands - Questgiver - Vizio - Key"] = {
276633,
},
["8.0 Islands - Questgiver - Vizio - Pickaxe"] = {
276634,
},
["8.0 Islands - Questgiver - Vizio - Knife"] = {
276635,
},
["8.0 Islands - Questgiver - Vizio - Runestone"] = {
276636,
},
["8.0 Islands - Questgiver - Vizio - Shovel"] = {
276637,
},
["8.0 Islands - Questgiver - Vizio - Torch"] = {
276638,
},
["Alliance Intro Convo"] = {
276639,
},
["8.0 Islands - Questgiver - Yuke - Volatile Cure-all"] = {
276640,
},
["8.0 Islands - Questgiver - Yuke - Generic Aid"] = {
276641,
},
["8.0 Islands - Questgiver - Yuke - Key"] = {
276642,
},
["8.0 Islands - Questgiver - Yuke - Pickaxe"] = {
276643,
},
["8.0 Islands - Questgiver - Yuke - Knife"] = {
276644,
},
["8.0 Islands - Questgiver - Yuke - Runestone"] = {
276645,
},
["8.0 Islands - Questgiver - Yuke - Shovel"] = {
276646,
},
["8.0 Islands - Questgiver - Yuke - Torch"] = {
276647,
},
["Test Override"] = {
276649,
},
["Alliance Boss 01 Defeated Convo"] = {
276650,
},
["Alliance Boss 02 Approach Convo"] = {
276651,
},
["Alliance Boss 02 Defeated Convo"] = {
276652,
},
["Rimozione Residuo Abissale"] = {
276654,
},
["Vincoli di Sangue"] = {
276655,
276667,
277162,
},
["Alliance Boss 03 Approach Convo"] = {
276656,
},
["Alliance Boss 03 Defeated Convo"] = {
276660,
281342,
281353,
},
["Alliance Boss 04 Approach Convo"] = {
276665,
},
["Alliance Boss 04 Defeated Convo 01"] = {
276666,
},
["Ombra Scatenata"] = {
276672,
332668,
332936,
337789,
341590,
},
["Possesso Sfogatempeste"] = {
276673,
281450,
281454,
},
["Adunata Tempesta"] = {
276674,
},
["Tonico dell'Invisibilità"] = {
276676,
276702,
279905,
},
["Squid on me Explodes"] = {
276678,
},
["Dissolvimento Furtività"] = {
276679,
},
["8.0 Missions - Troop Unlock - Destroy item Creator - Alliance"] = {
276681,
},
["8.0 Missions - Troop Unlock - Destroy item Creator - Horde"] = {
276682,
},
["Lama Insanguinata di Vol'jin"] = {
276686,
},
["Purificazione Cittadini di Malautunno"] = {
276687,
},
["Creazione Fenditura del Vuoto"] = {
276689,
},
["Kneel and Water Heal"] = {
276690,
},
["Ruggito Guastasangue"] = {
276691,
},
["Diradamento Nebbia"] = {
276693,
},
["Vincoli"] = {
276697,
1234576,
1234577,
1234578,
},
["Teletrasporto Fuori dall'Edificio"] = {
276698,
},
["Corsa dell'Alalesta"] = {
276700,
278321,
},
["Risate di Pa'ku"] = {
276703,
},
["Punti di controllo"] = {
276705,
},
["Ping Dark Iron"] = {
276708,
},
["Checkpoint"] = {
276709,
328615,
377625,
377626,
},
["Festeggiamento"] = {
276711,
423788,
423790,
},
["Cosmetic - Alpha State 15% With Stealth"] = {
276713,
279802,
},
["No Phase"] = {
276723,
},
["Horde Intro Convo"] = {
276730,
},
["Horde Boss 01 Approach Convo"] = {
276731,
},
["Horde Boss 01 Defeated Convo"] = {
276732,
},
["Horde Boss 02 Approach Convo"] = {
276733,
},
["Horde Boss 02 Defeated Convo"] = {
276734,
},
["Horde Boss 03 Approach Convo"] = {
276736,
},
["Horde Boss 03 Defeated Convo"] = {
276737,
},
["Horde Boss 04 Approach Convo"] = {
276738,
},
["Horde Boss 04 Defeated Convo"] = {
276739,
},
["Teletrasporto: Grande Mare"] = {
276740,
277510,
},
["Rabbia Titanica"] = {
276749,
394329,
},
["Evocazione: Alalesta"] = {
276752,
277452,
278338,
279726,
},
["Ping Self - 1. Intro"] = {
276753,
},
["Intrappolato!"] = {
276755,
441928,
1246301,
1246783,
1246979,
1248772,
1253155,
},
["Affondo della Scimmia"] = {
276757,
},
["Affondo delle Scimmie"] = {
276758,
},
["Tempesta di Lava"] = {
276762,
276763,
276765,
376768,
376774,
408492,
408493,
408494,
408495,
408562,
408581,
408583,
408585,
},
["Vuoto Consumato"] = {
276768,
472765,
1228003,
1322634,
1322635,
},
["Demolizione Barriera"] = {
276769,
},
["Parliamone"] = {
276770,
},
["Merciless Launch to Player"] = {
276778,
},
["Evocazione: Falstad"] = {
276782,
277504,
},
["Ride Vehicle"] = {
276783,
276788,
276789,
276796,
276799,
276801,
278445,
278448,
278449,
278450,
278452,
279846,
280415,
280472,
282828,
283406,
283807,
283851,
283852,
283853,
283854,
284609,
285832,
286660,
289080,
289085,
289086,
289087,
289331,
289332,
290169,
307344,
368031,
},
["Evocazione: Pirata Combattente"] = {
276786,
},
["Scarica Arcuata"] = {
276791,
276794,
276795,
276825,
276829,
276833,
276834,
276836,
455096,
455097,
470532,
},
["Summon Gryphon Rider 1"] = {
276792,
},
["Summon Gryphon Rider 2"] = {
276798,
},
["Summon Gryphon Rider 3"] = {
276800,
},
["Summon Gryphon Rider 4"] = {
276802,
},
["Boomerang Primitivo"] = {
276804,
276810,
},
["Fungo Sporatenebra"] = {
276805,
276814,
},
["Cardofermo"] = {
276806,
276813,
},
["Rete Primitiva"] = {
276807,
276811,
},
["Macigno Pesante"] = {
276808,
276812,
},
["Lancia Primitiva"] = {
276809,
276815,
},
["Spegnimento Luce Frontale"] = {
276819,
287239,
},
["Swiftwing Abilities - Empty"] = {
276820,
},
["Luce Frontale"] = {
276821,
287238,
},
["Kill Credit: Tap List"] = {
276823,
},
["Ritorno a Boralus"] = {
276830,
278273,
},
["A Cavallo di un'Aquila"] = {
276831,
276910,
},
["Ping Lordaeron Scenario RP (Child)"] = {
276832,
},
["Paracadute Furtivo Gnomesco"] = {
276835,
},
["Armi Argentate"] = {
276840,
276846,
276852,
},
["Alliance World Quest #2 Intro Convo"] = {
276845,
},
["Horde World Quest #2 Intro Convo"] = {
276847,
},
["Alliance World Quest #2 Outro Convo"] = {
276848,
},
["Horde World Quest #2 Outro Convo"] = {
276849,
},
["Difesa Robogoblin"] = {
276851,
},
["Ping Genn and Katherine, Suggest Flynn"] = {
276856,
},
["Trebbiaraccolto"] = {
276858,
281384,
},
["Tomo d'Argento e Cenere"] = {
276859,
276891,
},
["Megabomba"] = {
276860,
},
["Oblio Schiacciante"] = {
276863,
},
["Alliance World Quest #1 Intro Convo"] = {
276864,
},
["Alliance World Quest #1 Outro Convo"] = {
276865,
},
["Horde World Quest #1 Intro Convo"] = {
276866,
},
["Horde World Quest #1 Outro Convo"] = {
276867,
},
["Alliance World Quest #3 Intro Convo"] = {
276869,
},
["Alliance World Quest #3 Outro Convo"] = {
276870,
},
["Horde World Quest #3 Intro Convo"] = {
276872,
},
["Horde World Quest #3 Outro Convo"] = {
276874,
},
["Vigore dell'Inquisitore"] = {
276880,
277080,
},
["Add 2000 Rep"] = {
276881,
},
["Add 1000 Rep"] = {
276883,
},
["Add 100 Rep"] = {
276885,
},
["Add 200 Rep"] = {
276886,
},
["Dardo d'Ambra"] = {
276892,
304376,
313630,
313680,
},
["Evocazione: Zelling"] = {
276895,
284460,
},
["Zelling è Vicino"] = {
276897,
},
["Armi Viventi"] = {
276905,
276912,
276922,
},
["Sott'acqua"] = {
276916,
},
["Sto su una Nave, Io"] = {
276918,
},
["Barriera Velata"] = {
276924,
},
["Bumbombe Giganti"] = {
276928,
},
["Sadico"] = {
276939,
},
["Ride Swiftwing - Player (Reverse Cast)"] = {
276942,
},
["Causa Persa"] = {
276943,
},
["Divoramento Esistenza"] = {
276944,
},
["Creazione Borraccia"] = {
276947,
},
["Can't See Halford"] = {
276949,
},
["Cancel Can't See Halford"] = {
276951,
},
["Creazione Borraccia Vuota"] = {
276952,
},
["Congelato dal Terrore"] = {
276953,
},
["Cancellazione Borraccia"] = {
276956,
},
["Cannon Barrage w/ Shot FX"] = {
276960,
},
["Dissolvenza in Sangue"] = {
276962,
},
["Aliante d'Emergenza"] = {
276964,
276967,
},
["Sicurezza Crescente"] = {
276969,
},
["Tonico Mistico"] = {
276970,
},
["Calderone Mistico"] = {
276971,
276972,
276975,
276976,
276977,
},
["Ping Self - 2. Before Shandris Leaves"] = {
276978,
},
["Rituale di Sblocco"] = {
276980,
},
["Chest Exclusion Aura"] = {
276981,
},
["Chest Exclusion Aura Cancel"] = {
276987,
},
["Chest Exclusion Aura Cancel and Update"] = {
276990,
},
["Ebollizione Detonante"] = {
276994,
277005,
277007,
277092,
277094,
},
["Palco Pronto"] = {
277013,
},
["Swiftwing Abilities - Go To Banshee's Wail"] = {
277019,
},
["Boost 2.0 [Priest|Discipline] - On Atonement Heal"] = {
277024,
},
["Water Trail (Cosmetic)"] = {
277028,
},
["Boost 2.0 [All] - Pause Health Regen"] = {
277029,
},
["Cancel Chair Aura"] = {
277033,
},
["Sforzo"] = {
277034,
},
["Sguardo Corrompente"] = {
277047,
454006,
},
["See Dark Iron Dwarves Running In"] = {
277051,
},
["Ping Self - 3. Need Banshee's Wail"] = {
277052,
},
["Evocazione: Halford Sventradraghi"] = {
277053,
277054,
},
["Evocazione: Ebollizione Detonante"] = {
277057,
277071,
},
["Cancel Ping Halford Aura"] = {
277067,
},
["Can't See Halford at Lower Decks"] = {
277068,
},
["Speed Trail (Cosmetic)"] = {
277078,
277687,
},
["Ping Katherine, RP"] = {
277095,
},
["Urto Appiccicoso"] = {
277109,
387481,
},
["Carp Water Validate"] = {
277110,
},
["Assalto Spinale"] = {
277114,
},
["Infezione Vivente"] = {
277120,
277121,
277128,
277130,
277131,
277132,
277133,
277140,
},
["Offerta Essenza Ripugnante"] = {
277122,
},
["Portale: Rovotorto"] = {
277125,
},
["Portale: Fiordo Echeggiante"] = {
277126,
},
["Immersione nel Mare Profondo"] = {
277129,
279891,
},
["Descent Anim Replacement"] = {
277136,
},
["Putridume Colante"] = {
277147,
277148,
},
["Rapporto Esplorativo"] = {
277149,
277151,
277152,
277153,
277154,
277157,
277158,
278587,
278589,
278591,
278607,
278610,
278612,
},
["Oscurità Sussurrante"] = {
277150,
277165,
436257,
436985,
441345,
443971,
464995,
},
["Cosmetic - Corrupting the Waters"] = {
277156,
},
["Cancel Halford Summon"] = {
277159,
},
["Ping Zul Loyalist"] = {
277160,
284337,
},
["Nebbia Fetida"] = {
277167,
},
["Discesa e Teletrasporto"] = {
277168,
277172,
277174,
277184,
},
["Ride Old K'zlotech (Force Cast 05)"] = {
277178,
},
["Ping Flynn and Taelia, RP"] = {
277180,
},
["Fregio del Gladiatore"] = {
277181,
277182,
345229,
345230,
},
["Distintivo del Gladiatore"] = {
277185,
345228,
},
["Emblema del Gladiatore"] = {
277187,
345231,
357596,
},
["Martello Selvaggio"] = {
277188,
},
["Nova Radiosa"] = {
277195,
430218,
430224,
430226,
},
["Supporto per l'Archibugio"] = {
277198,
279937,
},
["Ping Orphan"] = {
277200,
},
["Cance Flask of Invisibility"] = {
277205,
},
["PNG del Fronte di Guerra"] = {
277207,
277209,
277210,
277211,
277214,
},
["Fiume Lettocurvo"] = {
277212,
},
["Mista Nice Abandon"] = {
277213,
},
["Impostazione Icona Vignetta"] = {
277217,
277222,
},
["Dardo di Geloincanto"] = {
277218,
},
["Living Infection Death Cosmetic"] = {
277219,
},
["Living Infection Self Damage"] = {
277220,
},
["Furiaincanto"] = {
277221,
},
["Fastidio Bioluminescente"] = {
277227,
},
["Reclamato dalla Corruzione"] = {
277232,
},
["Blood Orb Jump Charge"] = {
277240,
},
["Casco da Immersione Solido"] = {
277241,
279190,
},
["Simbionte di G'huun"] = {
277242,
277261,
277264,
277566,
},
["Summon Pursuit 2"] = {
277243,
},
["Tell Player to Summon Pursuit"] = {
277244,
},
["Nazmir Raid Blood Orb Cosmetic Visual"] = {
277246,
},
["Dardo Corrompente"] = {
277250,
364649,
404904,
404905,
},
["Proiettili d'Azerite"] = {
277251,
277252,
280610,
280611,
288142,
288143,
},
["Evocazione: Pike e Taelia"] = {
277256,
277257,
277263,
},
["Esplosione 1"] = {
277258,
},
["Esplosione 2"] = {
277262,
},
["Esplosione 3"] = {
277265,
},
["Conversazione Finale"] = {
277266,
339993,
},
["Esplosione 4"] = {
277267,
},
["Rimozione Sforzo"] = {
277268,
},
["Capitolo 2"] = {
277270,
},
["Distruzione d'Ombra"] = {
277274,
277275,
317545,
317546,
},
["Distruzione Naturale"] = {
277276,
277277,
},
["Distruzione Solare"] = {
277278,
277279,
},
["Distruzione Arcanetica"] = {
277280,
277281,
},
["Lean on Garden Scythe"] = {
277283,
},
["Stilettata Arrugginita"] = {
277301,
},
["Martello Rimbalzante"] = {
277305,
},
["Dardo del Sangue Magico"] = {
277308,
},
["Ping Undead Refugee RP (Bank)"] = {
277313,
},
["Blocker: Do Not Spawn Additional Deckhands For Me Yet"] = {
277314,
},
["Spawn Deckhand For Me"] = {
277316,
},
["Give Blocker Aura to Tap List"] = {
277330,
277928,
},
["Luminosità Gialla"] = {
277331,
},
["Ping Undead Refugee RP (Auction House)"] = {
277333,
},
["Dead Cosmetic"] = {
277337,
},
["Braccato dall'Equipaggio"] = {
277341,
},
["Sollievo"] = {
277343,
},
["Scarica d'Azerite Minore"] = {
277344,
},
["Ping Undead Refugee RP (Cleft of Shadows)"] = {
277346,
},
["Veleno Turbinante"] = {
277347,
},
["Esame Libri"] = {
277348,
},
["Ping Undead Refugee RP (Valley of Spirits)"] = {
277349,
},
["Evocazione: Poodad"] = {
277360,
},
["Soffio di Tuonoincanto"] = {
277361,
},
["Ancora Personale"] = {
277362,
277406,
277425,
},
["Soggiogamento Potenziato"] = {
277365,
},
["Trappola Attivata"] = {
277367,
317716,
317718,
317721,
317724,
317726,
317728,
},
["Outro Conversazione"] = {
277369,
277371,
},
["Trascinamento Polvere"] = {
277372,
},
["Ride Trap - Demon Creator (Reverse Cast)"] = {
277374,
},
["Trap - Ride"] = {
277377,
},
["Quest Cleared"] = {
277378,
277379,
277381,
277382,
},
["Bomba d'Azerite"] = {
277387,
277390,
277686,
277946,
281161,
},
["Evocazione: Geya'rah"] = {
277388,
277389,
},
["Schianto d'Incantesimo"] = {
277391,
},
["Frecce del Vincolo d'Ombra"] = {
277392,
},
["Carica a Ricerca"] = {
277397,
277403,
277404,
277405,
},
["Summon Pursuit 1"] = {
277398,
},
["Assorbimento Missile d'Azerite"] = {
277401,
277408,
277410,
277411,
278690,
278701,
278740,
278741,
278745,
278749,
278750,
278762,
278763,
280430,
280451,
287807,
},
["Spine Impalanti d'Azerite"] = {
277414,
277417,
},
["Nota di Zenbaro"] = {
277416,
},
["Ping Wartime Cities RP (Father/Son)"] = {
277420,
},
["Raffica di Rum Imprevedibile"] = {
277422,
277423,
277426,
},
["Tossina del Cacciatore"] = {
277424,
277431,
},
["Annullamento di Sicurezza"] = {
277439,
},
["Tiro d'Azerite"] = {
277441,
299723,
},
["Ombra di Gorak Tul"] = {
277443,
},
["Evocazione: Trappola Coniglio"] = {
277444,
},
["Ribellione"] = {
277447,
350650,
351773,
358053,
},
["Artiglieria d'Azerite"] = {
277450,
277465,
},
["Straordinari!"] = {
277451,
1213139,
1213656,
},
["Summon Bounty Object"] = {
277453,
277456,
},
["Baa'l"] = {
277461,
278060,
278061,
},
["Flagello dell'Eroe"] = {
277463,
},
["Produzione Aria"] = {
277467,
},
["Microgestione"] = {
277472,
},
["Frantumacarne"] = {
277475,
277477,
},
["Balzo Travolgente"] = {
277478,
277487,
277501,
277507,
1239651,
1239652,
1239653,
1239659,
},
["Runa dell'Accelerazione"] = {
277484,
277485,
},
["Crescita Instabile"] = {
277488,
277492,
277493,
277494,
277503,
277555,
},
["Credit - Speak to Ulfar"] = {
277489,
},
["Credit - Ulfar Defended"] = {
277490,
},
["Assalto Paralizzante"] = {
277491,
},
["Ping Self - 4. Rescue Trapped Player"] = {
277502,
},
["Scena Finale"] = {
277512,
322692,
322693,
},
["Colpo di Sorpresa"] = {
277515,
},
["Retaggio dei Crestabianca"] = {
277522,
},
["Tocco sulle Ali"] = {
277531,
},
["8.0 Raid - Uldir - Push Loot - Boss 02"] = {
277539,
},
["Conversation - Hammer Throw"] = {
277543,
},
["Accensione Miccia!"] = {
277544,
277549,
277550,
277552,
289587,
289588,
289591,
289592,
},
["Somministrazione Rimedio"] = {
277546,
},
["Set: Paramento dei Saggi delle Maree"] = {
277554,
311272,
},
["Large Add Warp In Cosmetic"] = {
277557,
},
["Sfinimento Alchemico"] = {
277558,
},
["Boss Warp In Cosmetic"] = {
277559,
},
["Ping Brother Pike to move"] = {
277561,
},
["Nave da Attracco"] = {
277563,
},
["Cosmetic - Stun Permanent (Freeze Anim - other, Do Not Face)"] = {
277565,
},
["Squartamento Sanguinario"] = {
277569,
453551,
},
["Scudo Vrykul"] = {
277570,
449827,
},
["Chili di Haw'li"] = {
277572,
},
["Raffica Assassina"] = {
277577,
277579,
},
["Scottatura del Chili"] = {
277583,
},
["Espulsione del Sangue"] = {
277589,
277590,
},
["Spinta Pietra Runica"] = {
277609,
},
["Sbarramento della Serpe"] = {
277611,
},
["Knock"] = {
277615,
},
["Detonazione di Multivite"] = {
277617,
},
["Kill Credit: Defend Spies"] = {
277619,
277620,
},
["Ascia che ti Spieghi"] = {
277622,
277627,
277629,
277707,
277709,
},
["Ping Brother Pike 09/10 Quest Accept RP"] = {
277624,
},
["Incendio Legna"] = {
277628,
},
["Nova del Sangue Magico"] = {
277633,
},
["Morso del Cobra"] = {
277634,
277635,
277916,
378750,
392296,
},
["Pronto all'Impatto"] = {
277636,
278122,
278124,
386029,
386030,
},
["Furia Infinita"] = {
277638,
278130,
278134,
413622,
413623,
},
["Onda Sismica"] = {
277639,
278495,
278497,
278506,
358970,
425027,
},
["Powerful Placeholder"] = {
277641,
},
["Caos Dirompente"] = {
277644,
277705,
277706,
387355,
387356,
417234,
417282,
},
["Mira Ferma"] = {
277651,
277957,
277959,
},
["Turbinio d'Artigli"] = {
277653,
277966,
277969,
},
["Traccia di Braci"] = {
277656,
277700,
277703,
},
["Spiagge Traboccanti"] = {
277658,
278077,
278095,
383222,
383223,
},
["Cancel Conversations"] = {
277662,
},
["Tunnel di Ghiaccio"] = {
277663,
277902,
277904,
},
["Benedizione di Niuzao"] = {
277665,
278535,
},
["Risonanza Ancestrale"] = {
277666,
277926,
277942,
277943,
},
["Cancel Conversation"] = {
277668,
278199,
278203,
278393,
279590,
280369,
280370,
280371,
280452,
280942,
281418,
299913,
318202,
320642,
335397,
337177,
339271,
339496,
345174,
353941,
},
["Calcio Rotante Rapido"] = {
277669,
278707,
278710,
},
["Rifugio nel Passato"] = {
277670,
277924,
281255,
},
["Folgore delle Sinapsi"] = {
277671,
277958,
277960,
},
["Summoned NPC for Ritual"] = {
277672,
},
["Incandescenza Irradiante"] = {
277674,
278138,
278142,
278145,
278147,
},
["Difesa Prudente"] = {
277675,
278573,
278574,
278642,
},
["Incursione del Brigante"] = {
277676,
277723,
277724,
277725,
},
["Void Tentacle Cosmetic Base"] = {
277677,
},
["Diritto Divino"] = {
277678,
278519,
278523,
},
["Dono del Perdono"] = {
277680,
},
["Luce Perpetua"] = {
277681,
1249233,
},
["Apparizioni Adirate"] = {
277682,
},
["MOTHER Trash Start"] = {
277688,
},
["Pedaggio"] = {
277689,
278483,
281716,
},
["MOTHER Trash End"] = {
277690,
},
["Pre Faceless Devourer"] = {
277691,
277693,
},
["Pre Zul"] = {
277692,
277694,
},
["Pre Disc Boss Intro"] = {
277696,
},
["Pre Disc Boss Cats Intro"] = {
277697,
},
["Pre Disc Boss Selfies"] = {
277698,
},
["Pre Blood Elemental"] = {
277699,
},
["Cercaluce di Ferro"] = {
277704,
},
["Swiftwing Abilities - Start Bombing Run"] = {
277710,
},
["Abito Rituale"] = {
277712,
},
["Waterskin"] = {
277713,
},
["Swiftwing Abilities - Bombing Run (Cancel Both)"] = {
277716,
},
["Ping Self - 5. Need Bombing Run"] = {
277718,
},
["Ping Self - 6. Do Default Path"] = {
277722,
},
["Lost Sailor Visual"] = {
277736,
},
["Cosmetic - Hold Tray"] = {
277738,
},
["Pietra del Ritorno di Roccavento"] = {
277745,
},
["Mother Override Display Power"] = {
277746,
306226,
},
["Manto dell'Arcanista"] = {
277748,
},
["Luce sulle Acque"] = {
277749,
278064,
},
["Non Così Male"] = {
277753,
},
["Volontà del Razziatore di Draghi"] = {
277755,
277756,
},
["Beneficio della Velocità"] = {
277757,
},
["Kill Credit: Crimson Gale Fire"] = {
277761,
},
["Large Fire (Cosmetic)"] = {
277763,
281157,
},
["Small Fire (Cosmetic)"] = {
277766,
},
["Volontà di G'huun"] = {
277768,
277770,
},
["Smoldering Fire (Cosmetic)"] = {
277771,
},
["Aspetto da Leone"] = {
277773,
},
["Melma Primordiale"] = {
277775,
},
["Aspetto da Accipitrino"] = {
277776,
},
["Aspetto da Teropode"] = {
277777,
},
["Spazzata di Zampa"] = {
277794,
},
["End Bombing Run - Go to Crimson Gale"] = {
277798,
},
["Ruggito dell'Orgoglio"] = {
277799,
},
["Piaga Coagulata"] = {
277808,
277809,
277810,
},
["Send Event - Shandris Runs Into Cabin"] = {
277815,
},
["Ricettacolo di G'huun"] = {
277816,
},
["Lame Feroci"] = {
277817,
277818,
},
["Globo Artico"] = {
277824,
277825,
},
["Pugnali Brinati"] = {
277829,
277862,
},
["Coltello"] = {
277866,
279413,
282785,
},
["Valero"] = {
277873,
},
["Brunold"] = {
277874,
},
["Aerin"] = {
277875,
},
["Spooner"] = {
277876,
},
["Royston"] = {
277877,
},
["Stagny"] = {
277878,
},
["Tweets"] = {
277879,
},
["Gimzy"] = {
277880,
},
["Frankie"] = {
277881,
},
["TwoSocks"] = {
277882,
},
["Karyn"] = {
277883,
},
["Grubby"] = {
277885,
},
["Sylvester"] = {
277886,
},
["Deshi"] = {
277887,
},
["Fremistoppino"] = {
277888,
},
["Rubettino"] = {
277889,
},
["Vinzio"] = {
277890,
},
["Gregg"] = {
277891,
},
["Vecchio Li"] = {
277892,
},
["Yuke"] = {
277893,
},
["Zampe Lunghe"] = {
277894,
},
["Nizhoni"] = {
277895,
},
["Taz'anga"] = {
277896,
},
["Manape"] = {
277897,
},
["Arwan"] = {
277898,
},
["Increased Auto Attack Crit"] = {
277903,
},
["Ricompensa della Clemenza"] = {
277906,
},
["Zona del Guinzaglio"] = {
277908,
277919,
},
["Evocazione: Macchina d'Assedio"] = {
277910,
279618,
303496,
},
["Fendente Fradicio"] = {
277917,
},
["Carry Azerite Chuck"] = {
277918,
279682,
},
["War Supply Chest Looted Credit"] = {
277923,
},
["Tornado di Shuriken"] = {
277925,
1264764,
},
["Blocker: Do Not Spawn Additional Vampires For Me Yet"] = {
277927,
},
["Medusa Incatenata"] = {
277930,
},
["Pentola di Zuppa di Tartaruga"] = {
277931,
},
["Tra le bollicine."] = {
277936,
390894,
},
["Bambole di Pezza"] = {
277940,
},
["Cuorventoso"] = {
277945,
},
["14° anniversario di WoW"] = {
277952,
},
["Terrore Notturno"] = {
277953,
},
["Set d'Armature Giocattolo"] = {
277955,
277956,
},
["Possesso Arpione"] = {
277962,
},
["Fardello Insostenibile"] = {
277971,
},
["Dardo Fosco"] = {
277974,
441730,
},
["Raffica di Dardi Foschi"] = {
277975,
},
["Scarica Virale"] = {
277977,
},
["Disc Boss Achievement Tester"] = {
277978,
277979,
},
["Maledizione Venefica"] = {
277981,
},
["Cosmetic - Blood Channel (Breakable)"] = {
277983,
},
["Summon Achievement Yogg-Saron Puzzle Box"] = {
277987,
},
["Sventagliata Velenosa"] = {
277991,
},
["Evocazione: San'layn"] = {
277993,
},
["Fendente Nocivo"] = {
277996,
289650,
323623,
343353,
},
["Sovraccarico di Potenza"] = {
277997,
278008,
389179,
},
["Attivazione Scatola Rompicapo di Yogg-Saron"] = {
278000,
278001,
},
["Award Fetid Devourer Achievement"] = {
278002,
},
["Fetid Devourer Achievement Checker"] = {
278003,
},
["Braccato dai San'layn"] = {
278004,
},
["Send Event: Galeheart Arrives"] = {
278005,
},
["Cosmetic - Combat Dummy Pirate Hat"] = {
278013,
},
["Cancel Aura: Hide Player Scene"] = {
278015,
},
["Annullamento Abito Rituale"] = {
278016,
},
["Braccio Meccanico Collegato via Cavo"] = {
278017,
278018,
},
["Override Display Power"] = {
278021,
279748,
279749,
310957,
310958,
317552,
324062,
324185,
327013,
391554,
394104,
407698,
},
["Rimozione Elmetto"] = {
278025,
},
["Rune 01 Activated"] = {
278030,
},
["Rune 02 Activated"] = {
278031,
},
["Cosmetic - Raider Dummy Pirate Hat"] = {
278032,
},
["Rune 03 Activated"] = {
278033,
},
["Rune 04 Activated"] = {
278034,
},
["8.0 Carry Cannonball New Anim"] = {
278036,
},
["Barca per Fine del Destino"] = {
278041,
},
["Arretramento di Magni"] = {
278042,
},
["Credit - Effigy Placed"] = {
278043,
},
["Arrivo del Vincolaluce"] = {
278046,
},
["Death Catch-All"] = {
278050,
278051,
},
["Plasmazione del Sangue"] = {
278053,
},
["Azioni"] = {
278054,
},
["Globo del Plasmasangue Caricato"] = {
278055,
},
["Esplosione di Sangue Instabile"] = {
278057,
451292,
},
["Stivali Razzo"] = {
278058,
278069,
291588,
292586,
456028,
457424,
},
["Sovraccarico Titanico"] = {
278070,
382822,
},
["Dreven Personal Phase"] = {
278071,
},
["Morso del Fulmine"] = {
278072,
},
["Rune 01 State Toggle"] = {
278073,
},
["Mal Comune"] = {
278075,
},
["Inoculazione Anticorpi Mutageni"] = {
278081,
},
["Rune 02 State Toggle"] = {
278083,
},
["Rune 03 State Toggle"] = {
278084,
},
["Rune 04 State Toggle"] = {
278085,
},
["Anticorpi Mutageni"] = {
278086,
278102,
},
["Anticorpo Mutageno"] = {
278088,
},
["Contraccolpo Runico"] = {
278094,
402884,
},
["Credit - Activated First Rune"] = {
278097,
},
["Credit - Puzzle Failed Lots"] = {
278098,
},
["Abilità Critica"] = {
278108,
278109,
},
["Siringa dell'Infermità del Sangue"] = {
278112,
},
["Rimozione Val'kyr"] = {
278114,
},
["Apprendimento Val'kyr"] = {
278116,
},
["Sala del Cuore Offuscata"] = {
278129,
283760,
},
["Sciabola di Tempestacciaio"] = {
278131,
278132,
278133,
},
["Colpo del Martello della Tempesta"] = {
278137,
278189,
278191,
},
["Corpuscolo Frenetico"] = {
278140,
},
["Personal Anchor Drag Dust"] = {
278141,
},
["Foga Frenetica"] = {
278144,
},
["Colpo Frenetico"] = {
278148,
},
["Zoccolata Pesante"] = {
278149,
},
["Regressione Sistematica"] = {
278152,
},
["Settori Invalidati"] = {
278153,
},
["Potere Persistente"] = {
278154,
345905,
},
["Potere Persistente di Xalzaix"] = {
278155,
},
["Potere Incontenibile"] = {
278156,
},
["Sguardo di Xalzaix"] = {
278158,
279924,
293822,
},
["Velo di Xalzaix"] = {
278159,
},
["Tentacolo Sconfitto di G'huun"] = {
278161,
278163,
279667,
},
["Barca da Fine del Destino"] = {
278165,
},
["Pelliccia Spinosa"] = {
278173,
278174,
},
["Artiglio di Rovi"] = {
278175,
},
["Barca per... Zeb'ahari"] = {
278187,
},
["Barca per... Ritorno ad Atal'gral"] = {
278197,
},
["Soffio Terrigeno"] = {
278198,
285200,
285231,
},
["Palla di Rovi"] = {
278200,
278202,
},
["Sguardo Obliterante"] = {
278201,
278764,
},
["Protezione dei San'layn"] = {
278208,
},
["Volo dei San'layn"] = {
278211,
},
["Attacco Pesante"] = {
278213,
},
["Redini"] = {
278216,
285621,
286334,
},
["Lead"] = {
278217,
},
["Trance del Vuoto"] = {
278220,
},
["Check Bobber"] = {
278221,
},
["Schegge di Corteccia"] = {
278227,
},
["Furia del Signore della Foresta"] = {
278231,
},
["Mela Amara"] = {
278234,
},
["Benedizione del Mare"] = {
278235,
},
["Ping Self - 7. Need Crimson Gale"] = {
278240,
},
["Capra Morta"] = {
278241,
},
["Pietra del Ritorno di Babbo Inverno"] = {
278244,
},
["Vento Cremisi"] = {
278245,
},
["Alliance Boss 04 Defeated Convo 02"] = {
278247,
},
["Tempesta di Fogliafina"] = {
278248,
278249,
},
["Event - Taelia Arrives"] = {
278250,
},
["Tempesta Rapace"] = {
278251,
},
["Benedizione della Luce Eterna"] = {
278254,
},
["Riproduzione Filmato"] = {
278255,
279138,
279140,
280063,
285576,
285578,
292716,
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
350393,
359204,
364196,
381709,
408936,
408987,
408988,
408989,
408991,
408993,
408994,
449530,
449531,
453777,
453779,
464991,
465250,
466106,
1214016,
1214017,
1214019,
1217772,
1217774,
1217778,
1225198,
1231650,
1240685,
1253711,
1253712,
1279524,
1279738,
1279761,
1282014,
1282414,
1282866,
1301058,
1301490,
1310042,
1310043,
1310044,
1314052,
1322552,
1322555,
1322572,
1322638,
},
["Ping Self - 8. Boss Is Dead"] = {
278256,
},
["Cavaliere Senza Testa Morto"] = {
278259,
},
["Potenziatore Vibrante"] = {
278260,
},
["Dummy Will of the Corruptor Expires"] = {
278262,
},
["Dead Pig to Villager - Cosmetic Explosion"] = {
278266,
},
["Saggezza del Signore della Foresta"] = {
278267,
},
["Fire Dissolve In"] = {
278268,
},
["Aereo di Tweets"] = {
278269,
},
["Civilian Jump into Water"] = {
278270,
},
["Civilian Gets Eaten by Shark"] = {
278274,
},
["Teleport to the Wind's Redemption (Fly In)"] = {
278277,
},
["Scelta: Bwonsamdi"] = {
278278,
},
["Scelta: Krag'wa"] = {
278282,
},
["Teletrasporto Fuori dall'Istanza"] = {
278283,
470968,
470969,
1217414,
1258907,
},
["Benedizione dell'Eternità"] = {
278285,
},
["Terrore degli Abissi"] = {
278286,
},
["Forza di Kraulok"] = {
278287,
278288,
},
["Evocazioni Abissali"] = {
278289,
278294,
},
["Sostituzione Camminata"] = {
278291,
},
["Grano Marcio"] = {
278292,
},
["Evocazione: Messaggero Terrigeno"] = {
278293,
278315,
},
["Teleport Horde Players Out of Dungeon"] = {
278298,
},
["Patata Marcia"] = {
278299,
},
["Mela Marcia"] = {
278300,
312264,
312310,
313135,
317252,
},
["Zucca Marcia"] = {
278301,
},
["Arancia Marcia"] = {
278302,
},
["Melone Marcio"] = {
278304,
},
["Aglio Marcio"] = {
278305,
},
["Rapa Marcia"] = {
278306,
},
["Zucchina Marcia"] = {
278307,
},
["Banana Marcia"] = {
278308,
},
["Morso Tombale"] = {
278316,
},
["Risveglio della Condanna"] = {
278317,
},
["Urlo del Capitano Goblin"] = {
278319,
},
["Coperto di Scimmie"] = {
278320,
},
["Taglio Vigoroso"] = {
278322,
400439,
},
["Lancia da Caccia"] = {
278323,
},
["Spinta del Vuoto"] = {
278332,
312712,
1221908,
},
["Incantesimo Stressante"] = {
278343,
},
["[DNT] Jen's Flavor Spell"] = {
278344,
278345,
278347,
278349,
278351,
278353,
278354,
278355,
278357,
278687,
278688,
278689,
278691,
278692,
278693,
278694,
278695,
278696,
},
["Contaminazione Vile"] = {
278350,
386931,
471316,
473602,
},
["Odio di Sangue"] = {
278356,
278359,
},
["Torcia Intrisa di Pece"] = {
278367,
},
["Luce Fioca"] = {
278369,
401503,
},
["Nero Come la Pece"] = {
278373,
},
["Rimolato"] = {
278376,
},
["Spietatezza Accresciuta"] = {
278377,
278831,
},
["Intensità Oscura"] = {
278378,
278379,
},
["Tempesta Marina"] = {
278381,
278382,
},
["Tempesta Increspante"] = {
278383,
},
["Istinti Senza Scrupoli"] = {
278388,
278389,
},
["Barca per... Xibala"] = {
278391,
},
["Barca per... Porto di Zuldazar"] = {
278395,
},
["Warlock - Demonology - Shadow Dissolve In FX"] = {
278398,
},
["Teletrasporto: Segatronchi all'Inizio"] = {
278399,
},
["Ping Luci to Move"] = {
278405,
},
["Espulsione Vendicativa"] = {
278406,
},
["Weather - Heavy Rain (Unique)"] = {
278408,
},
["Spazzata Evasiva"] = {
278409,
},
["Canti Discordanti"] = {
278410,
278412,
},
["Rivelatore d'Azerite Improvvisato"] = {
278411,
},
["Trovapesci di Monelite"] = {
278413,
},
["Lino Spruzzato di Mare all'Uncinetto"] = {
278414,
},
["Speroni di Argento della Tempesta"] = {
278415,
},
["Piccone da Minatore Magnetico"] = {
278416,
},
["Cote di Platino"] = {
278417,
},
["Verga del Disincantamento"] = {
278418,
},
["Lenti Caleidoscopiche"] = {
278419,
},
["Pozione del Tracciamento di Erbe"] = {
278420,
},
["Offerte Funebri Sbagliate"] = {
278421,
},
["Calamaio di Inchiostro Cremisi"] = {
278422,
},
["Corno da Adunata d'Ambra"] = {
278423,
},
["Ping Luci and Cleardawn"] = {
278424,
},
["Raccolta Folgorainsetti"] = {
278425,
},
["Ping Luci for Cleanup"] = {
278426,
},
["Appunti dell'Alchimista"] = {
278428,
},
["Parassitica"] = {
278431,
},
["Scelta: Kimbul"] = {
278446,
278797,
},
["Scelta: Akunda"] = {
278447,
278471,
},
["Lightning FX"] = {
278455,
},
["Canalizzazione Difesa"] = {
278457,
},
["Annullamento Partita"] = {
278472,
},
["Ricostruzione Effige"] = {
278474,
278476,
278602,
},
["Suddivisione"] = {
278478,
},
["Arma Runica Eterna"] = {
278479,
278534,
278543,
},
["Sicario del Gelo"] = {
278480,
278603,
},
["Ferite Ulcerose"] = {
278482,
},
["Ossa dei Dannati"] = {
278484,
279502,
279503,
},
["Ultima Sorpresa"] = {
278489,
279606,
},
["Portal Effect: Stormwind"] = {
278492,
},
["Lame Assetate"] = {
278493,
278729,
278736,
},
["Aliante della Tempesta"] = {
278499,
},
["Occhi della Rabbia"] = {
278500,
279442,
},
["Ciclo del Vincolo"] = {
278502,
278766,
278769,
389718,
},
["Rituale d'Ascensione"] = {
278503,
278504,
},
["Scheggia Lunare"] = {
278507,
279641,
415169,
},
["Mani da Chirurgo"] = {
278508,
},
["Lacerazioni Zampillanti"] = {
278509,
279468,
279471,
},
["Rigenerazione Sanguinaria"] = {
278510,
279536,
279537,
},
["Ira del Guardiano"] = {
278511,
279540,
279541,
},
["Salmone di Mezzanotte"] = {
278512,
278517,
},
["Cancrena"] = {
278514,
},
["Malaria"] = {
278516,
},
["Presa Kaja'Cola"] = {
278518,
},
["Kaja'Cola Ultraforte"] = {
278524,
},
["Lancio Kaja'Cola Ultraforte"] = {
278525,
278526,
},
["Alfa del Branco"] = {
278528,
},
["Ricarica Rapida"] = {
278530,
431156,
1272136,
},
["Sopravvivenza nella Selva"] = {
278532,
279589,
},
["Da Vicino e Personalmente"] = {
278533,
279591,
279593,
},
["Scintilla Galvanizzante"] = {
278536,
279080,
279081,
},
["Eco Esplosiva"] = {
278537,
},
["Incenerimento Duplicativo"] = {
278538,
279084,
},
["Mente Infuocata"] = {
278539,
279715,
383499,
383501,
},
["Bar delle Sabbie"] = {
278545,
},
["Feticcio dell'Anima"] = {
278551,
278556,
278561,
278563,
278567,
},
["Pietra del Ritorno del Cavaliere Senza Testa"] = {
278559,
},
["Addestramento di Niuzao"] = {
278569,
278767,
383714,
383733,
},
["Bolle e Piaghe"] = {
278570,
},
["Movimenti Inafferrabili"] = {
278571,
279605,
387046,
387047,
},
["Indebolimento Armi"] = {
278572,
},
["Stivali con Punta d'Acciaio"] = {
278575,
},
["Spiriti Sollevati"] = {
278576,
279603,
388551,
388555,
},
["Mazzetta di Caramelle"] = {
278578,
},
["Scivolata a Contrasto"] = {
278579,
278621,
278644,
},
["Assalti Meridiani"] = {
278580,
391330,
},
["Rampino di Abbordaggio"] = {
278592,
278601,
278604,
},
["Grazia del Giustiziere"] = {
278593,
278784,
278785,
},
["Distruzione dell'Alba"] = {
278594,
279406,
387879,
1253363,
1253364,
1253370,
},
["Scudo Crescente"] = {
278605,
278951,
278954,
378457,
},
["Ping Treasure Chest"] = {
278606,
},
["Transform - Druid Bear Form - Night Elf"] = {
278608,
},
["Avanguardia Motivante"] = {
278609,
279387,
279397,
393019,
393020,
393022,
},
["Cosmetic - Stand and Drink Breakable (Meat)"] = {
278613,
},
["Bubble Effect"] = {
278614,
},
["Personal Clone Desummon"] = {
278616,
280853,
},
["Inquisitore Implacabile"] = {
278617,
279201,
279204,
337297,
337315,
383388,
383389,
},
["Cosmetic - Eat Loop, Breakable"] = {
278620,
},
["[DNT] AOE Force Cast"] = {
278623,
278624,
278625,
278626,
278627,
278630,
278631,
278632,
278633,
278634,
278635,
278636,
278638,
278639,
321167,
},
["Sermone Sprezzante"] = {
278629,
278904,
313267,
},
["Luminescenza Persistente"] = {
278643,
279245,
390685,
},
["Taloc Override Display Power"] = {
278647,
},
["Dono di Jani"] = {
278650,
},
["Fiamma Sacra"] = {
278655,
279434,
425544,
444548,
451604,
451605,
451606,
},
["Fenice Spettrale"] = {
278656,
},
["Vassoio delle Bevande"] = {
278657,
279180,
},
["Cartellino Rosso"] = {
278660,
278669,
278673,
},
["Coro della Follia"] = {
278661,
279572,
},
["Soffocamento Silenzioso"] = {
278666,
279703,
385478,
394664,
},
["Massacro Leggero"] = {
278672,
278679,
331047,
331048,
},
["Cazzotto a Carentan"] = {
278674,
},
["Paradiso Perduto"] = {
278675,
278962,
},
["Asso nella Manica"] = {
278676,
279712,
279714,
381828,
394120,
1257886,
},
["Grog Balordo"] = {
278678,
},
["Prima Danza"] = {
278681,
278981,
382505,
470677,
470678,
},
["Scontro di Pressione"] = {
278682,
},
["Armonia Naturale"] = {
278697,
279027,
281823,
443442,
},
["Forza Profana"] = {
278698,
},
["Zandalar Arena VO Cooldown Aura"] = {
278700,
},
["Impeto Abissale"] = {
278704,
440615,
440617,
455978,
456052,
470587,
1227704,
1227710,
1227713,
},
["Chiamata di Wa'mundi"] = {
278712,
},
["Costituzione Ripugnante"] = {
278714,
},
["Spiriti Zampillanti"] = {
278715,
279504,
279505,
288384,
462383,
462384,
},
["Energizzazione Veloce"] = {
278716,
},
["Presa dello Sbudellamento"] = {
278717,
278724,
278742,
278746,
},
["Pressure Point (Passive)"] = {
278718,
},
["Inizio Improvviso"] = {
278721,
1260209,
},
["Richiamo Truce"] = {
278727,
279650,
},
["Annullamento Folgorainsetti"] = {
278728,
},
["Eco Sonica"] = {
278731,
},
["Meteora Demoniaca"] = {
278737,
387396,
},
["Conoscenza Proibita"] = {
278738,
279665,
279666,
300053,
300055,
324113,
324114,
355811,
356029,
359015,
371352,
371356,
371357,
371358,
389840,
389842,
394766,
1242158,
1242223,
1244516,
1256565,
1256566,
},
["Annullamento Bomba di Farina"] = {
278739,
},
["Coro delle Sirene"] = {
278743,
278744,
},
["Rovina Graduale"] = {
278747,
278931,
},
["Inferno Caotico"] = {
278748,
279672,
279673,
1244788,
1244860,
},
["Cuore di Azeroth Potenziato"] = {
278756,
},
["Raffica Avventata"] = {
278758,
279632,
283810,
293104,
293105,
1279954,
1279955,
},
["Annullamento Feromoni d'Ape"] = {
278759,
},
["Rappresaglia Spietata"] = {
278760,
278991,
278999,
},
["Fortezza di Ferro"] = {
278765,
279141,
279142,
},
["Ping Nigel to Appear"] = {
278768,
},
["Plasma della Devastazione"] = {
278772,
278773,
},
["Attivatore Reazione Arena - Salute Bassa"] = {
278775,
},
["Attivatore Reazione Arena"] = {
278776,
},
["Presenza Orripilante"] = {
278777,
},
["Esame Corallo"] = {
278778,
},
["Sorso Profondo"] = {
278779,
},
["Dispositivo Vorticante Gnomesco"] = {
278780,
279275,
},
["Sangue Gorgogliante"] = {
278781,
278783,
278787,
},
["Raccolta Feromoni d'Ape"] = {
278782,
},
["Raccolta Dinamite"] = {
278791,
},
["Uccisione Spina d'Anima"] = {
278792,
},
["Cancel All Azeroth Scene Spells"] = {
278793,
},
["Ping Amaki Trolls"] = {
278798,
},
["Ordine del Re dei Licheni"] = {
278799,
278802,
278805,
},
["Attivazione Proiettore"] = {
278800,
278801,
403791,
403815,
403819,
403821,
403823,
403824,
},
["Razza del Grande Mare"] = {
278803,
},
["Astuzia del Leone"] = {
278806,
},
["Acqua Avvelenata"] = {
278811,
},
["Grazia del Leone"] = {
278812,
278815,
},
["Pozza Paralizzante"] = {
278816,
},
["Intrappolamento nell'Ambra"] = {
278818,
279558,
},
["Rete Pesante"] = {
278822,
},
["Spira di Funghi"] = {
278825,
},
["Ricognizione di Battle for Azeroth"] = {
278833,
281576,
281577,
},
["Fame di Funganima"] = {
278837,
278847,
},
["Eruzione Sanguigna"] = {
278848,
278850,
278853,
278857,
278861,
},
["Teletrasporto: Roccavento, Porto"] = {
278851,
},
["Firma Libro"] = {
278858,
},
["Gelo delle Rune"] = {
278859,
278862,
},
["Reazione del Sangue di Marea"] = {
278863,
},
["Taglia e Strazia"] = {
278866,
},
["Pilone d'Utilità a Carica Manuale"] = {
278869,
},
["On the Eve - Kill Credit"] = {
278870,
281118,
},
["Lancio Bicchiere Tiki"] = {
278872,
278879,
},
["Velo Spettrale"] = {
278873,
},
["Antenna Conduttiva"] = {
278874,
278875,
},
["Tentacolo Venefico"] = {
278876,
278877,
},
["Rugiada Ronzante"] = {
278878,
},
["Petalo Aguzzo"] = {
278880,
278883,
},
["Emorragia Violenta"] = {
278881,
278884,
278886,
278890,
278893,
},
["Annullamento Secchio di Latte"] = {
278892,
},
["Trappola d'Erbalismo - Pruno di Sirena - Alleanza"] = {
278896,
},
["Burrasca Imbottigliata"] = {
278897,
278898,
},
["Evocazione: Insetti del Sangue"] = {
278899,
},
["Trappola d'Erbalismo - Pruno di Sirena - Orda"] = {
278900,
},
["Addome di Lucciola"] = {
278903,
},
["Bioluminescente"] = {
278905,
291113,
291115,
291118,
291120,
441340,
},
["Scaglia Spaccapietra"] = {
278907,
},
["Piumaggio di Verovolo"] = {
278908,
278930,
},
["Dente Finemente Seghettato"] = {
278909,
278911,
},
["Archeologia di Battle for Azeroth"] = {
278912,
},
["Lancio Pesce Palla Luminoso"] = {
278913,
291110,
291112,
291114,
291117,
291119,
},
["Prigione della Runa Fantasma"] = {
278914,
},
["Idolo Teschio Tetro"] = {
278915,
},
["Pietra del Ritorno di Heyman"] = {
278916,
278949,
},
["Polvere Luccicante"] = {
278917,
339517,
346438,
},
["Uova di Pesce in Gelatina"] = {
278918,
},
["Send Pike Event"] = {
278921,
},
["Offerta Trolgarita"] = {
278922,
},
["Offerta Sangria della Grotta"] = {
278923,
},
["Offerta Bwonzombi"] = {
278924,
},
["Offerta Zul'gin"] = {
278925,
},
["Kul Tiras Arena Crowd Boos (Sound Only)"] = {
278926,
},
["Offerta Mojo'ito"] = {
278928,
},
["Offerta Succo di Jani"] = {
278929,
},
["Offerta Amanata"] = {
278932,
},
["Impeto Esplosivo"] = {
278933,
278934,
},
["Kul Tiras Arena Crowd Cheers (Sound Only)"] = {
278937,
305253,
},
["Illusione Adirata"] = {
278938,
278995,
},
["Fungo Statico"] = {
278939,
},
["Esplosione della Mina di Terra"] = {
278944,
},
["Artigli Avventati"] = {
278948,
278950,
},
["Sradicato"] = {
278959,
287608,
},
["Mente Decadente"] = {
278961,
},
["Dissolvenza Fulmine"] = {
278965,
},
["Destriero di Hearthstone Ardente"] = {
278966,
},
["Carica Alata"] = {
278967,
},
["Sparizione di Jaina"] = {
278970,
278983,
278984,
},
["Fulmine della Tempesta"] = {
278977,
278978,
},
["Medusa Schiumosa"] = {
278979,
},
["Soffio nel Corno"] = {
278987,
280120,
},
["Rabbia Sputasangue"] = {
278990,
},
["Seguace: Shandris Piumaluna"] = {
278996,
},
["Tranciatura"] = {
279003,
306389,
319906,
328799,
1222853,
},
["Attacco di Cuore"] = {
279007,
341966,
382803,
},
["Collasso Cardiaco"] = {
279014,
279015,
279016,
},
["Poltiglia Infuocata"] = {
279017,
1301198,
},
["Teleport + Abandon"] = {
279018,
},
["Primo Frammento Trovato"] = {
279021,
},
["Secondo Frammento Trovato"] = {
279022,
},
["Terzo Frammento Trovato"] = {
279023,
},
["Quarto Frammento Trovato"] = {
279024,
},
["Evocazione: Incantatrice"] = {
279025,
280244,
280273,
280275,
},
["Armonia Naturale: Fuoco"] = {
279028,
},
["Armonia Naturale: Gelo"] = {
279029,
},
["Torrente di Carburante"] = {
279031,
279032,
292902,
},
["Armonia Naturale: Natura"] = {
279033,
},
["Bandiera della Canoa di Zem'lan"] = {
279038,
},
["Razzi G6!"] = {
279040,
279041,
},
["Droni di Riparazione Élite L3"] = {
279044,
},
["Attivazione Arena Salute Bassa"] = {
279047,
},
["Abbracciato dall'Oscurità"] = {
279048,
},
["Evocazione: Macao Cavalcabile"] = {
279049,
300175,
},
["Ship Enters Dungeon 2"] = {
279050,
},
["Rimozione Tonico dell'Invisibilità"] = {
279053,
},
["Greggio Eruttante"] = {
279055,
279064,
279068,
},
["Armamento Mistico Animato"] = {
279057,
279059,
},
["Visione Maledetta"] = {
279058,
},
["Colpo di Tazza"] = {
279060,
303467,
305027,
},
["Barile Bersaglio degli Gnoll"] = {
279063,
},
["Biscotto per Mascotte Spettrale"] = {
279065,
},
["Ritorno del Vincolo Spirituale Logoro"] = {
279066,
},
["Ascolto del Ritmo della Musica"] = {
279069,
279074,
279075,
281789,
291109,
291116,
},
["Evocazione: Totem di Gruppo"] = {
279072,
},
["Discomedusa"] = {
279073,
},
["Fossa Infuocata di Akunda"] = {
279076,
},
["Fuoco Scintillante di Akunda"] = {
279077,
},
["Affondo Purificante"] = {
279078,
},
["Teschio del Viaggiatore"] = {
279083,
281781,
281782,
281783,
281784,
281785,
281787,
281788,
},
["Allo Zocalo"] = {
279085,
},
["Loa Intrappolato"] = {
279086,
},
["Terrazza degli Artigiani"] = {
279088,
},
["Inizio della Fine"] = {
279089,
},
["Immersione in Profondità"] = {
279090,
},
["Combustione Animale"] = {
279092,
},
["Lancio Dispositivo Esplosivo"] = {
279100,
},
["Vorrik nella Caverna"] = {
279102,
},
["Salvataggio Pterrordattilo"] = {
279103,
},
["Interruzione Furtività"] = {
279104,
},
["Cancel/Start Conversation"] = {
279108,
},
["Despawn (with Delay)"] = {
279109,
},
["Evocazione: Mozzo"] = {
279111,
287763,
},
["Guida Elekk"] = {
279119,
},
["Evocazione: Dispositivo Esplosivo"] = {
279120,
},
["Dispositivo Esplosivo"] = {
279121,
},
["Skybox Aura"] = {
279122,
},
["Phasing"] = {
279123,
},
["Radicus"] = {
279129,
},
["Spruzzo di Grasso"] = {
279137,
402237,
},
["Barrito di Richiamo"] = {
279139,
279144,
},
["Evocazione: Elekk da Guerra"] = {
279148,
},
["Pozione da Battaglia dell'Intelletto"] = {
279151,
279162,
279163,
279164,
},
["Pozione da Battaglia dell'Agilità"] = {
279152,
279159,
279160,
279161,
},
["Pozione da Battaglia della Forza"] = {
279153,
279168,
279169,
279170,
},
["Pozione da Battaglia della Tempra"] = {
279154,
279165,
279166,
279167,
},
["Rifugio di Heyman"] = {
279158,
},
["Brutus"] = {
279171,
},
["Sport Mortale"] = {
279172,
279193,
279194,
},
["Spruzzo Lozione"] = {
279173,
},
["Assedio di Boralus"] = {
279174,
},
["Evocazione: Cassa di Ferro"] = {
279175,
279176,
},
["Avanti!"] = {
279177,
},
["Requie dei Re"] = {
279178,
},
["Esplosione di Dinamite"] = {
279186,
311818,
},
["Lasciar Morire il Passato"] = {
279198,
},
["Schiaffo Violento"] = {
279199,
},
["Anguilla Abissale"] = {
279205,
},
["Calabrone di Brezzamarina"] = {
279206,
},
["Falcone di Corlain"] = {
279207,
},
["Maialino di Drustvar"] = {
279208,
},
["Coniglio Frenetico"] = {
279209,
},
["Saltatore Zannabile"] = {
279210,
},
["Macao Alamaestosa"] = {
279211,
},
["Cane della Prateria Meccanico"] = {
279212,
},
["Cucciolo di Vimini"] = {
279213,
},
["Cornofurente in Miniatura"] = {
279214,
},
["Mordistinchi Zandalari"] = {
279215,
},
["Larva Mangiasangue"] = {
279216,
},
["Tragg il Curioso"] = {
279217,
},
["Piccolo Ben'fon"] = {
279218,
},
["Ranishu Piccolo"] = {
279219,
},
["Figlio di Jani"] = {
279220,
},
["Rana di Palude"] = {
279221,
},
["Malefico Maledetto"] = {
279224,
372390,
},
["Cucciolo di Saurolisco"] = {
279225,
},
["Pinzatore d'Acqua Dolce"] = {
279227,
},
["Rana Cremisi"] = {
279228,
},
["Locanda di Torga"] = {
279229,
},
["Paguro Eremita Incrostato"] = {
279230,
},
["Vespa Pungisabbia"] = {
279231,
},
["Cou'pa"] = {
279232,
},
["Pianta Sferzante Carnivora"] = {
279233,
},
["Azeriti"] = {
279234,
},
["Altre Esplosioni"] = {
279235,
},
["Flagello di Zem'lan"] = {
279237,
279324,
},
["Campione dei Vulpera"] = {
279238,
279327,
},
["Cavalcadune"] = {
279239,
279240,
279241,
279242,
279328,
},
["Muco Disgustoso"] = {
279244,
304297,
},
["Stordimento della Mente"] = {
279246,
},
["Per il Potere dei Loa!"] = {
279251,
280779,
},
["Calore Irradiante"] = {
279252,
356424,
},
["Carapace Calcificato"] = {
279254,
},
["The Coup, Replay"] = {
279255,
},
["Zandalar Forever - Closing Scene, Replay"] = {
279256,
},
["Storie dei Loa"] = {
279257,
280875,
280878,
280881,
280882,
280883,
280884,
280885,
280886,
280894,
280895,
280896,
280897,
280898,
280899,
280900,
},
["Giro di Bar dei Bassifondi"] = {
279258,
},
["Scisto Scintillante"] = {
279259,
},
["Blood Gate Cinematic, Replay"] = {
279261,
},
["Replay Blood Troll Threat"] = {
279263,
279493,
},
["Flag Rosaline Story"] = {
279265,
279798,
279799,
},
["Fianchi d'Argento"] = {
279266,
},
["Mascella"] = {
279268,
},
["Affascinante"] = {
279270,
},
["Apertura Porta di Ragnatela"] = {
279271,
},
["Dito Perforante"] = {
279272,
},
["Come Addestrare uno Pterrordattilo"] = {
279273,
},
["Paku'ai"] = {
279274,
},
["Mortalità Nota"] = {
279278,
},
["[DNT] Boralus Conversation"] = {
279281,
},
["[DNT]  Pride of Azshara Aura"] = {
279282,
284179,
},
["[DNT] Cosmetic - Falconer Aura"] = {
279283,
281023,
},
["[DNT] Cosmetic - Chimney Sweep"] = {
279284,
281055,
281056,
},
["[DNT] Kill Credit"] = {
279285,
289440,
294736,
294737,
294738,
294911,
294925,
295270,
300386,
307546,
308760,
312447,
315139,
315379,
315791,
316955,
317311,
320152,
320384,
321298,
321418,
321439,
321730,
321733,
324477,
324478,
324481,
325714,
328646,
328648,
328653,
328962,
329708,
332740,
335800,
335874,
347103,
347104,
347105,
347115,
347116,
347117,
347118,
347119,
347120,
347121,
347122,
347123,
347124,
347125,
348712,
349237,
349241,
349362,
349431,
349434,
349435,
349436,
349443,
349662,
351620,
355649,
355652,
359478,
359505,
359596,
359609,
359644,
360353,
361411,
361497,
362438,
363304,
365713,
365926,
365943,
365944,
366562,
369348,
369349,
369350,
369941,
370492,
372257,
372999,
373800,
373823,
373824,
374103,
374167,
374331,
374363,
374370,
374452,
374536,
374595,
375024,
375267,
375597,
375627,
376977,
377228,
377812,
381704,
383511,
383528,
383694,
385080,
385626,
385629,
386347,
390101,
390479,
390794,
395119,
395909,
400219,
402961,
405238,
405240,
405241,
405242,
405244,
405245,
405246,
405247,
405248,
405249,
405250,
405251,
405252,
405470,
405888,
406782,
407337,
407549,
407643,
407644,
407705,
408050,
408758,
409977,
411184,
413797,
413816,
414004,
414080,
414082,
414084,
414087,
414494,
414592,
415626,
417017,
417294,
417390,
418191,
419069,
419350,
419357,
419360,
419362,
419363,
419834,
420167,
421357,
422279,
422285,
422287,
422289,
422290,
422644,
423516,
423836,
424863,
425326,
425750,
427584,
430275,
430303,
430767,
431289,
431290,
432324,
432325,
432461,
433814,
433942,
433943,
434293,
434295,
434381,
434383,
434384,
434385,
434749,
434846,
435439,
436033,
436706,
437662,
439041,
439809,
441789,
443276,
443573,
444513,
444520,
444846,
446013,
446511,
447011,
449565,
450709,
451264,
455389,
455969,
456449,
459810,
459811,
459821,
459926,
459959,
460081,
460383,
460413,
462294,
462367,
462405,
462412,
463014,
463191,
463230,
463245,
463261,
463304,
463310,
463311,
463315,
464466,
464474,
464625,
464651,
464689,
464958,
465088,
465090,
465092,
465132,
465135,
465141,
465146,
465563,
465889,
465901,
467100,
468683,
468684,
468685,
468686,
468697,
468705,
468740,
468914,
468930,
469127,
469187,
469195,
469248,
470817,
470912,
470936,
471609,
471762,
472500,
473216,
473358,
474280,
1213844,
1215762,
1216144,
1217264,
1219175,
1219237,
1219719,
1220470,
1220697,
1220704,
1221760,
1221817,
1225566,
1229473,
1230617,
1231427,
1231429,
1235670,
1239449,
1241849,
1243841,
1246101,
1246148,
1247299,
1249486,
1249567,
1249635,
1249930,
1249952,
1250069,
1250277,
1250295,
1250296,
1250297,
1250298,
1250299,
1251588,
1251800,
1251864,
1252902,
1253967,
1254087,
1258079,
1258897,
1260758,
1260922,
1262412,
1262679,
1263934,
1264308,
1264323,
1266163,
1267099,
1267103,
1267106,
1270969,
1270970,
1271093,
1271095,
1271096,
1271097,
1272347,
1273041,
1276272,
1277690,
1278273,
1278792,
1279382,
1279383,
1279384,
1279410,
1279739,
1281710,
1282132,
1286023,
1286451,
1286647,
1287469,
1288589,
1289673,
1290460,
1291033,
1291093,
1291096,
1293296,
1293363,
1293368,
1294771,
1294773,
1295347,
1298509,
1299081,
1299082,
1299856,
1301515,
1301566,
1301925,
1301996,
1305785,
1305797,
1305817,
1305818,
1305820,
1310064,
1310071,
1311702,
1314386,
},
["[DNT] Cancel Aura"] = {
279286,
289656,
305424,
306240,
306446,
308093,
313760,
317597,
325581,
331534,
333661,
337608,
338028,
339488,
340367,
340370,
340795,
342775,
347714,
351873,
356478,
369000,
369001,
369002,
369003,
369004,
398537,
399990,
424525,
426549,
452275,
453891,
453907,
455513,
458883,
465472,
467483,
467982,
471614,
472048,
1216917,
1226695,
1226938,
1235598,
1239365,
1268740,
1270374,
1270388,
1270389,
1270390,
1272291,
1284812,
1288755,
1290663,
1290693,
1291711,
1291829,
1291864,
1293595,
1294047,
1295194,
1296171,
1300592,
1302387,
1315463,
1318911,
1325498,
1325752,
},
["[DNT] Cancel Thresher Aura"] = {
279288,
},
["[DNT] Set Proudmoore Admiralty to Friendly"] = {
279289,
},
["[DNT] Area Trigger 3"] = {
279290,
},
["[DNT] Flavor Spell"] = {
279291,
279292,
345037,
},
["[DNT] Cosmetic - Paintbrush in Mouth"] = {
279293,
},
["Rivelazione Disperazione"] = {
279301,
},
["Furia del Dragone del Gelo"] = {
279302,
279303,
279306,
279307,
371747,
410790,
1229418,
1229441,
1256635,
1256655,
1265384,
},
["Impostazione Torcanata"] = {
279304,
},
["Ranishu Affamato"] = {
279305,
279310,
},
["Torcibudella dei Cantaspine"] = {
279308,
},
["La Vita Vince Sempre... o Quasi!"] = {
279309,
},
["Controspionaggio della VII Legione"] = {
279311,
},
["Brutosauro Nutrito con Crostata"] = {
279312,
},
["Raccolta Fungo"] = {
279314,
},
["Controspionaggio degli Zandalari"] = {
279315,
279377,
279378,
279380,
},
["Inciso nella roccia, scritto con il sangue"] = {
279316,
},
["Situazione Sfuggita di Mano"] = {
279317,
279376,
},
["Revenge is Best Served Speedily"] = {
279318,
},
["A Most Efficient Apocalypse"] = {
279319,
},
["Momento di Riposo"] = {
279320,
},
["Inchinarsi ai Padroni"] = {
279321,
},
["Mangiar Sano"] = {
279322,
},
["Pescatore nella Sabbia Adepto"] = {
279323,
},
["Campione di Vorrik"] = {
279325,
},
["Flag Ancel Chat"] = {
279326,
},
["Sciacallo delle Sabbie"] = {
279329,
},
["Uso Intelligente degli Esplosivi Meccanici"] = {
279330,
},
["Canto delle Colline"] = {
279333,
},
["Un tartufo al giorno"] = {
279335,
},
["Sciame di Mosche"] = {
279336,
},
["Essenza Oscura delle Imprese"] = {
279337,
},
["Teletrasporto: Stromgarde"] = {
279340,
279518,
279519,
285403,
285404,
},
["Primo Rinforzo"] = {
279341,
},
["In Procinto di Rompersi"] = {
279342,
296921,
},
["+20 Competenza in Ingegneria di Kul Tiras"] = {
279347,
},
["+20 Competenza in Ingegneria di Zandalar"] = {
279349,
},
["Lungo Raggiro"] = {
279353,
},
["Pioggia Benedetta sul Covo della Libertà"] = {
279358,
},
["Assistente Digitale"] = {
279359,
},
["Leggende dei Saggi delle Maree"] = {
279360,
},
["Guantino Perfettino"] = {
279361,
},
["Bomba di Sporonite"] = {
279363,
279367,
},
["Congedo con Disonore"] = {
279364,
},
["Goccia di Azerite"] = {
279365,
},
["Rana Meccanizzata"] = {
279368,
},
["Scorta Estrema"] = {
279369,
},
["Tarantola Gigante"] = {
279371,
},
["Cobra Reale"] = {
279372,
},
["Tigrotron, aggancio totale!"] = {
279373,
},
["Apocalisse Efficiente"] = {
279374,
280267,
280268,
280269,
},
["La vendetta è un piatto che va servito rapidamente"] = {
279375,
},
["Luccichio!"] = {
279379,
284147,
284148,
},
["Sensazione Innaturale"] = {
279381,
},
["Teletrasporto: Ar'gorok"] = {
279382,
279499,
279500,
285379,
285380,
},
["NPC Ping"] = {
279383,
279384,
279385,
279386,
279571,
279599,
279698,
279710,
280759,
280760,
280761,
280762,
280763,
280764,
280765,
280766,
280767,
280768,
},
["Gorak Tul Exit [DNT]"] = {
279388,
},
["Backup Spell"] = {
279389,
279390,
279391,
279392,
279393,
279394,
279395,
280758,
},
["Backup Spell [DNT]"] = {
279396,
289658,
289659,
289660,
289661,
289875,
290835,
290864,
290871,
343462,
343463,
343464,
343465,
343466,
343467,
344621,
358665,
358666,
358667,
358668,
358669,
358670,
358671,
358672,
358673,
358674,
359066,
359067,
359068,
396940,
396941,
396942,
397028,
397029,
400068,
426816,
426861,
},
["Flag Icon Unlock"] = {
279398,
},
["Pelle Antica"] = {
279399,
279400,
},
["Lancio Granata!"] = {
279404,
279409,
},
["Armatura di Scarti dei Vulpera"] = {
279407,
},
["Stendardo da Battaglia dei Voldunai"] = {
279408,
},
["Melodia Curativa"] = {
279412,
},
["Fronte di Guerra: Battaglia per Stromgarde"] = {
279414,
279443,
},
["Frenesia della Piaga"] = {
279415,
1259132,
1259141,
1259143,
},
["Taglio del Macellaio"] = {
279416,
279426,
},
["Soldato Veterano"] = {
279423,
},
["Platisauro Perduto"] = {
279433,
},
["Cucciolo di Crog"] = {
279435,
},
["Quest Launch"] = {
279445,
279446,
279497,
285877,
285965,
410292,
},
["Considerare Responsabile"] = {
279448,
},
["Luce della Telecamera"] = {
279451,
},
["Tiro Strangolante"] = {
279452,
279453,
},
["Zampafalce del Conquistatore"] = {
279454,
},
["Mustang delle Alture"] = {
279456,
},
["Mustang delle Alture Addomesticato"] = {
279457,
},
["Flauto Perduto"] = {
279458,
},
["Visione Abbagliante"] = {
279462,
279463,
},
["Vendicatore del Crepuscolo"] = {
279466,
},
["Saltabaratri Cornosaldo"] = {
279467,
},
["Segugio Eterno di Qinsho"] = {
279469,
},
["Assalti Salati"] = {
279470,
279472,
},
["Cornofurente Pallido"] = {
279474,
},
["Ascia della Runa Oscura"] = {
279479,
},
["Disfacimento Temporale"] = {
279482,
},
["Rete-matica 5000"] = {
279490,
},
["Launch Unlock Scenario"] = {
279496,
},
["Una Strega!"] = {
279509,
279545,
},
["Nebbia del Sangue"] = {
279524,
279525,
1263729,
1263743,
1263752,
1263774,
},
["Genn"] = {
279530,
},
["Passeggiata Sommersa"] = {
279535,
381321,
},
["Tiro al Bersaglio"] = {
279538,
321293,
},
["Onda Brinosa"] = {
279539,
279542,
279543,
},
["Assalto Ancorante"] = {
279544,
},
["Shadow Visual State"] = {
279551,
},
["Manto a Strati"] = {
279552,
279555,
340605,
384721,
},
["Lama del Re"] = {
279554,
},
["Fuoco Vicino"] = {
279562,
},
["Raptor Albino Rapido"] = {
279569,
},
["Miasma Soffocante"] = {
279575,
},
["Zecca del Terrore Succhiasangue"] = {
279576,
},
["Blooming Star Moss Visual (DNT)"] = {
279583,
280159,
},
["Blooming Star Moss Credit (DNT)"] = {
279587,
},
["Asinello"] = {
279608,
},
["Strappateschi"] = {
279611,
},
["Bombardamento Ar'gorok"] = {
279612,
},
["Lune Gemelle"] = {
279620,
281847,
},
["Effetto del Portale: Astranaar"] = {
279623,
},
["Portale: Astranaar"] = {
279624,
},
["Ragnetto Peloso"] = {
279631,
},
["Linfina Aldrusiana"] = {
279638,
},
["Bar Tend Stand"] = {
279639,
},
["Spirito Vivace"] = {
279642,
279646,
279647,
279648,
289335,
},
["Ondulavuoto"] = {
279643,
},
["Nazmir Raid - Disc Boss - Temp Teleport"] = {
279644,
},
["Globo Titanico Piccino"] = {
279657,
},
["Pow"] = {
279658,
},
["Virus Endemico"] = {
279660,
279661,
279662,
},
["Diffusione Epidemia"] = {
279663,
},
["Bile Insanguinata"] = {
279664,
},
["Trasporto Pezzo d'Azerite"] = {
279668,
},
["Contagio Batterico"] = {
279669,
},
["Spezzettamento"] = {
279670,
420504,
},
["Blooming Siren's Sting Credit (DNT)"] = {
279676,
},
["Blooming Siren's Sting Visual (DNT)"] = {
279677,
280160,
},
["Winter's Kiss Cluster Credit (DNT)"] = {
279679,
},
["Winter's Kiss Cluster Visual (DNT)"] = {
279681,
},
["Crostino"] = {
279686,
},
["Nox"] = {
279695,
},
["Puntatore Laser"] = {
279704,
279711,
279713,
312050,
340811,
},
["Pigolafuria"] = {
279723,
},
["Pennamarcia"] = {
279724,
},
["Risuonamento"] = {
279725,
308582,
309575,
1266314,
},
["Teleport to the Wind's Redemption (Fly In Backup)"] = {
279727,
},
["Evocazione: Guardiano Elementale"] = {
279730,
279755,
279756,
279757,
},
["Prepararsi alla Battaglia!"] = {
279737,
290165,
},
["Essenza delle Evocazioni"] = {
279740,
279758,
279764,
279792,
},
["Pergamena del Richiamo Lussuoso"] = {
279741,
},
["Verità Interiore"] = {
279742,
},
["Energy Gain [DNT]"] = {
279747,
},
["Uscita dalla Trivella"] = {
279753,
288162,
},
["Topo Robot"] = {
279765,
},
["Dono di Ulfar"] = {
279766,
},
["Pelle di Vimini"] = {
279767,
},
["Bottino del Gladiatore Terrificante"] = {
279772,
},
["Bottino del Duellante Terrificante"] = {
279773,
281083,
281087,
281091,
281804,
},
["Bottino del Rivale Terrificante"] = {
279774,
281085,
281089,
281093,
281802,
},
["Bottino dello Sfidante Terrificante"] = {
279775,
281084,
281088,
281092,
281803,
},
["Cura della Selva"] = {
279778,
279779,
279793,
383193,
},
["Blocker [DNT]"] = {
279781,
279785,
397871,
397875,
399743,
411421,
419396,
},
["Accelerazione del Fato"] = {
279787,
279794,
279801,
279805,
},
["Spazzata di Lama"] = {
279788,
287926,
},
["Abandon Quest: Rig Robbing"] = {
279789,
},
["Bottino del Combattente Terrificante"] = {
279790,
281086,
281090,
281094,
281801,
},
["Speronata Superiore"] = {
279803,
},
["Incursore dei Granmartello"] = {
279817,
},
["Dentro Spud"] = {
279819,
},
["Evocazione: Spud"] = {
279820,
},
["Radici di Legnoduro"] = {
279821,
},
["Cavaliere di Grifoni"] = {
279823,
},
["Armatura di Elune"] = {
279828,
},
["Potenziale Igneo"] = {
279829,
279830,
},
["Dentro Donk"] = {
279832,
},
["Evocazione: Donk"] = {
279834,
},
["War Campaign Auto-Launch"] = {
279835,
279836,
279837,
279838,
279839,
279840,
279841,
279842,
279844,
},
["Balzo Dirompente"] = {
279847,
453585,
453586,
453589,
},
["Evocazione: Albero della Vita"] = {
279849,
281466,
281467,
281518,
281519,
},
["Impatto Anomalo"] = {
279867,
},
["Alafuriosa Scorzasecca"] = {
279868,
},
["Raggio di Prometeo"] = {
279870,
279871,
279932,
},
["Doccia di Luce"] = {
279872,
279873,
279874,
},
["Comandante Supremo"] = {
279878,
279879,
279884,
279885,
305599,
},
["Rapidità di Torga"] = {
279882,
},
["Birra di Trincaruote"] = {
279888,
},
["Ritorno sul Muro di Mare"] = {
279892,
},
["Launch Underwater Quests"] = {
279894,
},
["Possesso Chiavi"] = {
279898,
},
["Forma di Vimini"] = {
279903,
},
["8.0 Carry Small Turtle"] = {
279906,
},
["Bengala Detonante"] = {
279909,
279911,
279913,
},
["Atterraggio d'Emergenza"] = {
279912,
1281745,
},
["Colpo di Palmo Aperto"] = {
279918,
279921,
279922,
392970,
392972,
392973,
},
["Shut Down Scenario"] = {
279919,
279920,
},
["Legame Terrestre"] = {
279926,
279927,
279928,
},
["Fozrolino"] = {
279929,
},
["Squaccolo"] = {
279930,
},
["Sporonite Bomb Achievement Credit"] = {
279931,
},
["Discordant Cadenza Trigger Aura"] = {
279933,
},
["Copertura del Braciere"] = {
279934,
},
["Giusto"] = {
279935,
},
["Altezza dell'Ascensore"] = {
279936,
},
["Evocazione: Thane della Forgia"] = {
279938,
279939,
},
["Creazione Formula"] = {
279944,
},
["Piccolo Amico"] = {
279945,
},
["Offerta che Non si Può Rifiutare"] = {
279946,
},
["Possesso Martello"] = {
279952,
},
["Ventre Infetto"] = {
279963,
},
["Teletrasporto: Base dell'Ascensore"] = {
279964,
},
["Marciume Nocivo"] = {
279965,
279994,
},
["Potenziamento Cuore"] = {
279969,
279970,
279971,
279990,
280025,
280028,
280083,
280087,
280100,
280102,
280150,
280153,
280156,
280424,
280442,
280584,
295708,
304787,
},
["Maschera della Lega dei Tagliagole"] = {
279983,
},
["Sacco di Cibo Vuoto"] = {
279984,
},
["Lancio Sassolino Divertente Magico"] = {
279989,
279995,
},
["Potenziamento Cuore di Azeroth"] = {
279991,
280026,
280029,
284183,
},
["Potere di Ragnaros"] = {
279993,
},
["Maledizione delle Frangicuore"] = {
279997,
},
["Kul Tiras: Salta Introduzione"] = {
279998,
293943,
},
["Apertura Serratura - Bersaglio Attuale"] = {
280003,
},
["Rituale: Passo 1"] = {
280005,
},
["Rituale: Passo 2"] = {
280006,
},
["Ghermitore di Anime dei Drust"] = {
280007,
},
["Utilizzo Ghermitore di Anime"] = {
280008,
},
["Placcatura Temprata col Fuoco"] = {
280009,
},
["Marcia dei Dannati"] = {
280011,
280143,
280149,
363116,
363133,
363233,
364020,
1316728,
1316797,
},
["Calcio Spezzante"] = {
280016,
280182,
280184,
280187,
},
["Destriero Valoroso"] = {
280017,
280189,
280191,
280192,
},
["Magia Distorta"] = {
280018,
280198,
352027,
352033,
363239,
},
["Cancel Shredder Summon"] = {
280019,
},
["Manto Segreto"] = {
280020,
280199,
280200,
280201,
},
["Spirito del Branco"] = {
280021,
280203,
280205,
},
["Potere Disperato"] = {
280022,
280207,
280208,
},
["Momento di Gloria"] = {
280023,
280209,
280210,
311203,
311206,
311207,
311209,
311302,
311303,
327193,
393899,
},
["Aura Frollatura"] = {
280030,
},
["Remove Brutosaur Food and Grant Kill Credit"] = {
280038,
280054,
280055,
},
["Corda per Discese - Salita"] = {
280042,
},
["Raggio Corda per Discese"] = {
280043,
},
["Snake Statue [DNT]"] = {
280045,
},
["Brutosauro Nutrito con Anguria Primitiva"] = {
280050,
},
["Brutosauro Nutrito con Serpente su un Bastone"] = {
280051,
},
["Rinfrescante di Rabbiafredda"] = {
280053,
},
["Placcatura Forgiata nelle Profondità"] = {
280058,
},
["Placcatura dei Roccianera"] = {
280059,
},
["Arto Fetido"] = {
280061,
297575,
297580,
},
["Confusione di Massa"] = {
280062,
297421,
},
["Portabene di Peli di Ratto"] = {
280064,
},
["Talismano del Coniglio"] = {
280065,
},
["Aura Bloccante"] = {
280066,
351822,
362592,
362595,
362596,
362597,
368394,
375608,
409869,
418063,
418645,
426614,
432368,
451262,
1216154,
1219454,
1234032,
1271846,
1291420,
},
["Cola di Zampaflorida"] = {
280070,
},
["Barretta di Semi"] = {
280071,
},
["Gomma alla Menta"] = {
280073,
},
["Patatine \"Salutari\""] = {
280074,
},
["Pirostella Kor'kron"] = {
280075,
280076,
},
["Interruzione Pedaggio"] = {
280077,
},
["Interruzione Lanterna"] = {
280078,
},
["Interruzione Sangue"] = {
280079,
},
["Armatura Non Forgiata"] = {
280080,
},
["Sigillo Abbandonato"] = {
280081,
},
["Forma di Val'kyr"] = {
280082,
},
["Gong degli Scorzasecca"] = {
280084,
280086,
},
["Firelands Lava Visual DNT"] = {
280090,
},
["Cannocchiale Ingegneristico"] = {
280091,
},
["Aumento Livello Oggetto del Cuore di Azeroth"] = {
280094,
295717,
295720,
},
["Teletrasporto: Ritiro di Talanji"] = {
280096,
},
["Ping Vulpera Boss Fight Allies - Start Fight"] = {
280099,
},
["Arrivo di Kelsey"] = {
280103,
},
["Tracciamento Incantesimo"] = {
280105,
},
["Nebbia Vincolanima"] = {
280106,
281123,
297160,
},
["Missione"] = {
280108,
292255,
292256,
292257,
292258,
292259,
292699,
292710,
292858,
292859,
292866,
292867,
295597,
295632,
295633,
295635,
295636,
295924,
295925,
295926,
296487,
296488,
296489,
296490,
296491,
296606,
296607,
296608,
296609,
296610,
296699,
296703,
296710,
296711,
296906,
296907,
296908,
304858,
304874,
304892,
304958,
304960,
304961,
304962,
304963,
304964,
304965,
304990,
305077,
305078,
305079,
305080,
305081,
305589,
305910,
306647,
306649,
306650,
306651,
306658,
306669,
307246,
307247,
307248,
307249,
307841,
308399,
309565,
309663,
309735,
309788,
310027,
310384,
310460,
387574,
398564,
398565,
398567,
398568,
398569,
398570,
405128,
405129,
405130,
405132,
405133,
405135,
456530,
},
["Tracciamento Bandiera"] = {
280114,
371135,
371136,
371137,
371138,
401095,
404835,
404836,
455912,
456273,
456673,
456675,
456676,
457198,
457199,
457200,
457201,
457202,
457203,
457204,
457205,
457206,
457207,
457208,
457209,
457210,
457211,
457212,
457213,
457215,
457216,
457217,
457218,
457219,
457220,
457221,
457222,
457223,
457224,
457225,
457226,
457227,
457228,
457229,
457230,
457231,
457232,
457233,
457234,
457235,
457237,
457238,
457239,
457240,
457241,
457242,
457243,
457244,
457245,
457246,
457247,
457248,
457249,
457250,
457251,
457252,
457253,
457254,
457255,
458218,
458222,
458223,
458224,
458225,
473920,
473930,
473931,
473932,
1216727,
1216728,
1216730,
1216732,
1235183,
1248085,
1260255,
1270975,
1270979,
1271110,
1271113,
1271115,
1271118,
1271120,
1271122,
1271123,
1271133,
1271140,
1271143,
1271148,
1271157,
1271165,
1271166,
1271167,
1271170,
1271174,
1271175,
1271176,
1271178,
1271179,
1271181,
1271182,
1271183,
1271185,
1271186,
1271187,
1271188,
1297189,
1297212,
1297218,
1297219,
1297221,
1297222,
1298345,
1300059,
1313826,
1313831,
1313868,
1313873,
1313876,
1313878,
1313879,
1313880,
1313881,
1313882,
1313883,
1313884,
1313885,
1313886,
1313887,
1313888,
1313889,
1313890,
1313891,
1313893,
1313894,
1313895,
1313898,
1313899,
1313900,
1313901,
1313902,
1313903,
1313904,
1313905,
1313911,
1313913,
1313914,
1313915,
1313916,
1313917,
1313919,
1313920,
1313921,
1313922,
1313954,
1313955,
1313956,
1320592,
},
["Chiave della Cella Abbandonata"] = {
280118,
280124,
},
["Costume da Kovork"] = {
280121,
},
["Macchine da Guerra"] = {
280125,
},
["Sotterrare l'Ascia di Guerra"] = {
280128,
280211,
280212,
},
["8.0 Fishmonger - Fish and Scroll"] = {
280129,
},
["Falcone Addestrato"] = {
280130,
},
["Evocazione: Kelsey"] = {
280131,
311852,
},
["Maschera di Molok"] = {
280133,
},
["Birra di Vampafiamma"] = {
280134,
},
["Ali di Ferro"] = {
280135,
280136,
},
["Evocazione: Cannone dei Sethrak"] = {
280145,
},
["Zampalunga delle Dune"] = {
280151,
},
["Pergamena delle Frangicuore"] = {
280152,
280158,
},
["Bombo"] = {
280157,
},
["Council of Captains Intro Conversation"] = {
280162,
},
["Raffica di Molte Bombe"] = {
280163,
280662,
280663,
280984,
282825,
},
["Amuleto di Vimini"] = {
280164,
280171,
289319,
289320,
289327,
},
["Rimbalzante Ingombrante Pirosega"] = {
280168,
},
["Autocauterizzatore"] = {
280172,
},
["Condensatore di Scintille Sinaptico"] = {
280174,
},
["Ingranaggio Normalizzante Relazionale"] = {
280178,
},
["Apparizione Relitto"] = {
280179,
280180,
},
["Assorbitron Personale"] = {
280181,
280660,
280661,
},
["Piccola Torre d'Assedio"] = {
280185,
},
["Piccola Macchina da Guerra"] = {
280188,
},
["Torre d'Assedio Giocattolo"] = {
280190,
},
["Cosmetic - SitGround and Drink Breakable (Vulpera Gourd)"] = {
280194,
},
["Macchina da Guerra Giocattolo"] = {
280196,
},
["Teletrasporto: Chiamata di Gral"] = {
280215,
},
["Depredazione Azerite"] = {
280216,
},
["Respec Azerite Empowered Item"] = {
280220,
},
["Teletrasporto: Porto di Boralus"] = {
280222,
},
["Clean Bird Summon"] = {
280225,
},
["Teletrasporto: Porto di Zandalar"] = {
280228,
289902,
293685,
},
["Clean Bird"] = {
280239,
},
["Colpo Furente Migliorato"] = {
280270,
383854,
},
["Malowurstel delle Frangicuore"] = {
280271,
280276,
280282,
},
["Aura Rivitalizzazione"] = {
280279,
},
["Pugnalata alla Schiena"] = {
280284,
280285,
280286,
},
["Vendetta Rapida"] = {
280288,
280289,
280290,
280291,
},
["Interazione Marinaio"] = {
280300,
},
["Target Nearest Critter"] = {
281502,
},
["Send Event - Meerah + Kiro Leave Vorrik's Sanctum"] = {
280305,
},
["Tamburo Rituale di Trincabudella"] = {
280308,
},
["Disintegrazione Fuoco Fatuo"] = {
280309,
},
["Creazione Cucciolo di Vimini"] = {
280310,
},
["Morso Oscurato"] = {
280311,
},
["Council of Captains Outro Conversation"] = {
280314,
280341,
280342,
},
["Don't Stalk Me"] = {
280315,
280318,
280319,
280339,
280343,
280344,
},
["Esplosionator 5000"] = {
280327,
280328,
280329,
},
["Cucciolo di Squamalume"] = {
280331,
},
["Scavatore Pietrasangue"] = {
280332,
},
["Piccolo di Fiancomuschiato"] = {
280334,
},
["Cucciolo di Gusciosalmastro"] = {
280335,
},
["Cucciolo di Kunchong"] = {
280336,
},
["Sfrecciaonde Lucefredda"] = {
280337,
},
["Succhiasangue Voru'kar"] = {
280338,
},
["Vulpera Kid - Helmet"] = {
280349,
},
["Rovina dello Spirito"] = {
280358,
},
["Possessione Fantasma"] = {
280360,
},
["Rimozione Possessione Fantasma"] = {
280364,
},
["Camerati in Armi"] = {
280366,
280376,
},
["Kill Credit: Event Complete"] = {
280374,
},
["Akunda's Bite Cluster Credit (DNT)"] = {
280377,
},
["Akunda's Bite Cluster Visual (DNT)"] = {
280379,
},
["Aumento di Pressione"] = {
280385,
},
["Raggio della Possessione Fantasma"] = {
280388,
},
["Cosmetic - Void Tendrils"] = {
280390,
},
["Spassandosela a Kul Tiras"] = {
280401,
280535,
280537,
280538,
},
["Rito del Sangue"] = {
280407,
280408,
280409,
},
["Incitamento del Branco"] = {
280410,
280411,
280412,
280413,
},
["Retaggio dei Mag'har"] = {
280416,
},
["Retaggio dei Ferroscuro"] = {
280417,
},
["Salva d'Azerite"] = {
280418,
280437,
280612,
280613,
288144,
288145,
},
["Riparazione Incudine Nera"] = {
280420,
},
["Terrore Schiacciante"] = {
280422,
281439,
351117,
351118,
357886,
},
["Mostruosità Ghoul"] = {
280428,
},
["Sabbie Vorticanti"] = {
280429,
280432,
280433,
366091,
366092,
366097,
412378,
},
["Scatenamento Cuore di Azeroth"] = {
280431,
},
["Esilio del Re dei Drust"] = {
280434,
280435,
280445,
280446,
},
["Ping Cogbutton"] = {
280438,
},
["Nave all'Orizzonte"] = {
280448,
280449,
},
["Carica Esplosiva Mineraria"] = {
280454,
418807,
418808,
},
["Slittare con Stile"] = {
280456,
},
["Stile Ghiacciato"] = {
280457,
},
["Pendii Scivolosi"] = {
280458,
},
["Teleport to the Wind's Redemption (Deck)"] = {
280459,
},
["Globo dell'Armonia"] = {
280461,
280490,
},
["Onda Sacra"] = {
280462,
393811,
456100,
456940,
},
["Trasporto Lama"] = {
280464,
},
["Impostazione Energia"] = {
280465,
},
["Corsa di Prova"] = {
280466,
},
["Last Stand: Krennan Aranas Guardian Aura - Bug fix WOW8-28953"] = {
280468,
},
["Needs Banshee's Wail"] = {
280477,
},
["Impostazione Energia 0"] = {
280479,
},
["Quest RP"] = {
280480,
},
["Alzare il Mazzo"] = {
280487,
},
["Guisarma Penetrante"] = {
280488,
},
["Contatore Trasporti Eccezionali"] = {
280498,
},
["Drag Race Credit"] = {
280499,
},
["Apparenza di Umbric"] = {
280511,
},
["Serie di Schivate"] = {
280515,
},
["Spuntone Bieco"] = {
280521,
},
["Sigillo Tetro"] = {
280523,
},
["Terrore Imminente"] = {
280525,
280526,
},
["World - Generic (Cut to Black - 5 seconds)"] = {
280527,
},
["Possesso Tazza di Kul Tiras"] = {
280529,
},
["Teletrasporto: Umbric"] = {
280536,
},
["Suola del Passo Lieve"] = {
280542,
},
["Corazza d'Acciaio Ripiegata"] = {
280543,
},
["Spuntoni a Molla"] = {
280544,
280545,
},
["Rune Stregate"] = {
280546,
},
["Pendente Arcobaleno"] = {
280547,
},
["Attacco Nemico Vicino"] = {
280548,
},
["Pozione della Capacità"] = {
280549,
},
["Set Health (Random 30%-55%)"] = {
280552,
},
["Piastre Rinforzate Resistenti"] = {
280553,
},
["Archivio dei Titani"] = {
280555,
280708,
280709,
},
["Matrice Laser"] = {
280559,
280702,
280703,
280705,
280706,
280707,
},
["Abyssal Scepter Preview"] = {
280562,
},
["Energy Color Override"] = {
280563,
309605,
310178,
323466,
331569,
},
["Catena Alimentare"] = {
280564,
},
["Bottino di Sweete"] = {
280566,
281850,
281852,
281986,
},
["Matrice di Rioriginazione"] = {
280573,
281237,
},
["Morte dei Bruciacieli"] = {
280575,
280576,
280589,
},
["Gloria in Battaglia"] = {
280577,
280778,
280780,
},
["Credit - Bloodfly"] = {
280578,
},
["Furia di Rappresaglia"] = {
280579,
280785,
280787,
280788,
},
["Vigore Combinato"] = {
280580,
280848,
},
["Volontà Collettiva"] = {
280581,
280830,
280837,
},
["Focus del Campo di Battaglia"] = {
280582,
280816,
280817,
282724,
},
["Torce Accese"] = {
280592,
281061,
},
["Modifica Torcia"] = {
280593,
280594,
280595,
281039,
},
["Risolutezza di Sylvanas"] = {
280598,
280806,
280809,
280810,
},
["Evocazione: Saggio delle Maree"] = {
280599,
280600,
},
["Tortura del Fulmine"] = {
280601,
},
["Controllo Unicità"] = {
280608,
352230,
},
["Inondazione Lampo"] = {
280614,
280615,
390290,
},
["Ranocchia a Molla"] = {
280617,
},
["Trincasangue Rigonfio"] = {
280618,
},
["Sgusciolo"] = {
280619,
},
["Vigore del Liberatore"] = {
280623,
280851,
280852,
},
["Ultimo Dono"] = {
280624,
280860,
280861,
280862,
},
["Uniti si Vince"] = {
280625,
},
["Combattere Uniti"] = {
280626,
280856,
280858,
},
["Precisione del Campo di Battaglia"] = {
280627,
280854,
280855,
282720,
},
["Devozione di Anduin"] = {
280628,
280872,
280874,
280876,
},
["Candela di Cera per Baffi"] = {
280632,
},
["Pianta Nervosa"] = {
280635,
},
["Speciale di Pattumia"] = {
280639,
},
["Fermacuori Sputoverde"] = {
280640,
},
["Visione del Tempo"] = {
280641,
},
["Aumento Normalizzazione"] = {
280653,
},
["Riduzione Normalizzazione"] = {
280654,
},
["Spira di Scintille"] = {
280655,
280846,
280847,
},
["P.G.R."] = {
280656,
},
["9.0 Blacksmithing - Crafted Reagent 08"] = {
280657,
},
["D.A.E.M."] = {
280658,
},
["9.0 Blacksmithing - Crafted Reagent 07"] = {
280659,
},
["Canalizzazione Lunare"] = {
280664,
},
["Harbor Cannon Fire Cosmetic"] = {
280665,
280666,
280995,
},
["Harbor Azerite Cannon Fire Cosmetic"] = {
280667,
280668,
281013,
},
["Azerite Kill Credit"] = {
280669,
},
["Conoscenza Almanacco \"Addio Api\""] = {
280670,
},
["Usbergo di Ferro della Barbarie"] = {
280671,
},
["Occhio Critico di Landoi"] = {
280672,
},
["Guardia Attenta"] = {
280675,
},
["Dungeon Intro"] = {
280680,
280685,
},
["Boss 3 Defeated"] = {
280681,
280686,
},
["Boss 4 Intro"] = {
280682,
280687,
},
["Boss 3 Intro"] = {
280683,
280688,
},
["Boss 4 Defeated"] = {
280684,
280689,
},
["Shuriken Nascosti"] = {
280717,
},
["Tecnica Segreta"] = {
280719,
280720,
281786,
282438,
282439,
282440,
282448,
282449,
282480,
1269560,
1269663,
1305994,
},
["Pietrolino Fuori"] = {
280726,
},
["Secchiello"] = {
280727,
},
["Ser Taglietto"] = {
280728,
},
["Vilartiglio Furioso"] = {
280729,
},
["Corsiero Cuore Puro"] = {
280730,
},
["Teleport"] = {
280783,
280796,
280805,
280814,
280819,
280822,
282064,
283586,
283811,
284790,
286091,
286092,
286731,
299694,
305712,
344236,
},
["Invasion"] = {
280793,
280801,
280802,
280807,
280823,
280826,
280831,
280832,
280838,
280839,
},
["Ascensione Oscura"] = {
280800,
313264,
314312,
391109,
},
["Collegamento..."] = {
280825,
},
["Stendardo di Guerra dell'Eroe di Orgrimmar"] = {
280827,
},
["Stendardo di Guerra del Campione di Roccavento"] = {
280828,
},
["Sabotaggio..."] = {
280835,
},
["Vigore degli Orchi"] = {
280841,
},
["Vigore dei Troll"] = {
280842,
},
["Vigore dei Tauren"] = {
280843,
},
["Vigore dei Sin'dorei"] = {
280845,
},
["Spinning Dazar'alor Disk Scene"] = {
280857,
},
["Uniti si vince"] = {
280865,
},
["Forza degli Umani"] = {
280866,
},
["Forza degli Elfi della Notte"] = {
280867,
},
["Forza dei Nani"] = {
280868,
},
["Forza dei Draenei"] = {
280869,
},
["Forza degli Gnomi"] = {
280870,
},
["Inv"] = {
280903,
},
["Perimetro Minore"] = {
280904,
},
["Enter Mole Machine"] = {
280928,
},
["Ritorno al Picco di Rakjan"] = {
280980,
},
["Scusa Amico"] = {
280985,
281414,
},
["Strage"] = {
281001,
},
["Taloc Effects [DNT]"] = {
281003,
},
["Last Chance at Humanity: Despawn Personal Summons - Extended fix for WOW8-28953 [DNT]"] = {
281009,
},
["[DNT] Azerite Powder Keg"] = {
281011,
},
["[DNT] Keg Drop"] = {
281021,
281022,
},
["Placamento Rabbia"] = {
281038,
},
["Corsiero Prestigioso Forgiato nel Sangue"] = {
281044,
},
["Launch Quest (DNT)"] = {
281050,
1242034,
},
["[DNT] Fallhaven Scene"] = {
281051,
281070,
281071,
},
["[DNT] Raptari Rider"] = {
281054,
281060,
},
["Risveglio a Tol Dagor"] = {
281057,
281332,
},
["Despawn Personal Phase: Out Like Flynn"] = {
281062,
},
["Faro del Marinaio"] = {
281073,
281082,
281097,
},
["Talismano del Controllo Superiore"] = {
281095,
},
["Congegno Instabile"] = {
281104,
},
["[DNT] Return to Play Area"] = {
281111,
281112,
341769,
341772,
342199,
342200,
},
["[DNT] Reset Ping"] = {
281113,
281212,
328163,
387567,
},
["Controllo dell'Alleanza"] = {
281114,
281115,
},
["Controllo dell'Orda"] = {
281116,
281117,
},
["Mole Machine DNT"] = {
281124,
},
["Spirito dei Kaldorei"] = {
281126,
},
["[DNT] Revenant Inactive"] = {
281127,
},
["Pezzo da Otto"] = {
281128,
290479,
},
["Hezrel Message to Talanji (DNT)"] = {
281132,
},
["Foolish Endeavors: Quest Abandon [DNT]"] = {
281137,
},
["[DNT]Cancel Cannon Aura"] = {
281138,
},
["Breakable Playing Cards"] = {
281139,
},
["[DNT] Move Quest Abandoned"] = {
281142,
},
["[DNT] Shell Game Match Sound"] = {
281147,
},
["Ettin - Client Scene - DNT"] = {
281148,
},
["Esplosioni Nave"] = {
281155,
281156,
281163,
},
["PvP Supply Drop Open - Horde Wins"] = {
281158,
397378,
},
["PvP Supply Drop Open - Alliance Wins"] = {
281159,
397377,
},
["[DNT] Event - Winston Fly In - TSH"] = {
281162,
},
["8.0 PVP - End of Rated Match - Bonus Roll Prompt - Dread Gladiator's Gear"] = {
281164,
285666,
285668,
},
["8.0 PVP - End of Rated Match - Bonus Roll - Dread Gladiator's Gear"] = {
281166,
285665,
285667,
},
["Mission Improbable: Krokk Guardian Aura"] = {
281172,
},
["Evocazione: Cantaspine"] = {
281173,
},
["[DNT] Norwington Aura"] = {
281175,
},
["Evocazione: Protettore Alto Monte"] = {
281176,
},
["Tormento di G'huun"] = {
281181,
},
["Quest Complete: Loaded For Bear"] = {
281183,
},
["Azerite Wound Force Cast (DNT)"] = {
281185,
},
["Addestramento Cornofurente - Evocazione: Veicolo"] = {
281189,
},
["Vessillo Glorioso"] = {
281194,
281215,
281216,
412524,
},
["[DNT] Ping Witches"] = {
281198,
},
["Force Low LOD (Do Not Translate, No Display)"] = {
281206,
},
["Lil' Siege Tower Attack (DNT)"] = {
281220,
},
["Cosmetic - On Fire (DNT)"] = {
281226,
},
["Scorta di Banane"] = {
281227,
},
["Carrello di Sciabole"] = {
281228,
},
["Birra dei Dentineri"] = {
281229,
},
["Banchetto di Sweete"] = {
281230,
},
["Maestria delle Nebbie"] = {
281231,
},
["Lil' War Machine Attack (DNT)"] = {
281232,
},
["[DNT] Transition"] = {
281235,
432571,
444002,
},
["Lil' Siege Tower Pet Death (DNT)"] = {
281236,
},
["Atterraggio Rapido"] = {
281240,
281413,
},
["Sapore Esotico"] = {
281241,
},
["[DNT] Use Abilities Check"] = {
281244,
},
["[DNT] Use Abilities Allowed"] = {
281245,
},
["Sparizione Spiriti"] = {
281246,
340509,
},
["[DNT] Cancel Abilities Allowed Aura"] = {
281250,
},
["Can't See Falstad (DNT)"] = {
281251,
281252,
},
["Missione di Tracciamento"] = {
281261,
281267,
281268,
281269,
281270,
281271,
281272,
281273,
281274,
281275,
281276,
281277,
281278,
281279,
281280,
281281,
281282,
281283,
281284,
303424,
345776,
345777,
345778,
345779,
},
["Ambasciatore Ogre"] = {
281266,
},
["Stufa a Petrolio degli Yaungol"] = {
281286,
},
["Globo di Luce dei Jinyu"] = {
281288,
},
["Play Scene: Pirates Fall Back"] = {
281292,
},
["[DNT] The Secret Weapon"] = {
281294,
},
["Travestimento da Trogg"] = {
281298,
},
["Hozen Tutt'Intorno"] = {
281302,
},
["Maschera da Scimmia Scheletrica"] = {
281303,
},
["Banana Matura al Punto Giusto"] = {
281306,
},
["Preload Personal Phase"] = {
281307,
},
["Dissoluzione Portale Fatuo"] = {
281311,
},
["[DNT] Blood Gate Cinematic"] = {
281321,
},
["Cancel Client Scene (DNT)"] = {
281322,
},
["Vigore dei Venti del Commercio"] = {
281329,
},
["Deadliest Cache: Hide Sinker"] = {
281333,
},
["In Water"] = {
281334,
},
["Conversation: Post Movie (Tides of War)"] = {
281343,
},
["Trash Event Outro Conversation"] = {
281345,
281346,
},
["Evocazione: Ammiratore"] = {
281360,
281367,
281368,
},
["Achievement Complete [DNT]"] = {
281363,
315703,
315704,
315705,
315706,
315707,
315708,
316199,
316201,
316202,
316203,
316204,
316205,
316206,
316207,
316208,
316209,
316332,
316333,
317515,
317516,
317517,
317518,
317519,
1228445,
1228447,
1228452,
1228459,
1228466,
1229079,
1229080,
1229161,
1229163,
1229164,
1229398,
1229399,
1229400,
1229401,
1229404,
1229410,
1229411,
1229413,
1229415,
1229417,
1229419,
1229420,
1229428,
1229429,
1229431,
1229434,
1229435,
1229436,
1229438,
1229439,
1229440,
1229471,
1229701,
1229710,
1229712,
1230561,
1230562,
},
["Player Catcher: Teleport to Stormwind Keep"] = {
281364,
},
["Ammiratore"] = {
281372,
},
["On Jaina's Ship"] = {
281378,
},
["Cleanup: Loaded For Bear"] = {
281379,
},
["Farmhand Cleanup"] = {
281380,
},
["[DNT] Alpha State 0%"] = {
281387,
},
["In Mischia"] = {
281388,
281389,
},
["Tempi Disperati"] = {
281390,
},
["Eco dei Drust"] = {
281392,
},
["Portale: Dazar'alor"] = {
281402,
},
["Teletrasporto: Dazar'alor"] = {
281404,
289283,
},
["Portal Effect: Boralus"] = {
281405,
283145,
},
["Portal Effect: Dazar'alor"] = {
281406,
},
["Battleboar Cleanup"] = {
281408,
},
["Brug Check"] = {
281417,
},
["Salto sulla Destinazione"] = {
281430,
281431,
285890,
351891,
355946,
355952,
1245709,
},
["[DNT] Phase"] = {
281435,
410914,
410915,
411025,
411028,
411032,
411034,
411043,
411044,
411148,
411151,
465784,
1224557,
1245120,
1245138,
1253532,
1265126,
1265349,
1283800,
},
["[DNT] Area Trigger 2"] = {
281436,
},
["[DNT] Area Trigger 1"] = {
281437,
},
["[DNT] Cancel Aura - Phase"] = {
281443,
},
["Nothing"] = {
281447,
},
["Teletrasporto: Giù dalla Nave"] = {
281460,
},
["Spiriti Benevoli"] = {
281470,
},
["[DNT] Validated Quest Accept"] = {
281471,
},
["[DNT] Send Event Summon Boat"] = {
281477,
},
["Fade to Black INSTANT"] = {
281479,
},
["[DNT] Boat to Fate's End Exclusion Aura"] = {
281480,
},
["[DNT] Boat to Fate's End Exclusion Aura Cancel and Update"] = {
281481,
},
["Client Scene - DNT"] = {
281485,
281486,
281505,
},
["[DNT] Escape Fate's End"] = {
281487,
},
["[DNT] Clear Quest"] = {
281489,
1247659,
1251769,
1252221,
},
["Uldir Control Node - 01"] = {
281523,
},
["Uldir Control Node - 02"] = {
281524,
},
["Uldir Control Node - 03"] = {
281525,
},
["[DNT] Viq'Goth Attack Scene"] = {
281533,
},
["Testa Parlante"] = {
281535,
281536,
1232168,
1232306,
1232307,
1232308,
},
["[DNT] Trogg Attack Scene"] = {
281537,
},
["[DNT] Trogg Defeat Scene"] = {
281538,
},
["[DNT] Play RTC: SLC"] = {
281540,
281612,
},
["Miglioramento Processo"] = {
281543,
281797,
},
["Sguardo Indagatore di Landoi"] = {
281544,
281545,
},
["Epifania di Landoi"] = {
281546,
},
["Gran Collezione della Folgore di Faglia"] = {
281547,
},
["Carro dei Morti"] = {
281554,
},
["Incontestata"] = {
281561,
},
["Apparizione Zul"] = {
281562,
},
["[DNT] The Start of Something Good"] = {
281569,
},
["Elric Whalgrene Spawn (DNT)"] = {
281571,
},
["[DNT] Carrying Azerite"] = {
281572,
},
["[DNT] Interact"] = {
281575,
283855,
283857,
283858,
285447,
285449,
285450,
286153,
432693,
432862,
434322,
434325,
434327,
434330,
434627,
434628,
434630,
454561,
454562,
454563,
454565,
454566,
455218,
455355,
455358,
455365,
461454,
462497,
1307011,
1307260,
},
["Blood Screen Effect"] = {
281578,
},
["Start Shell Game [DNT]"] = {
281580,
},
["Aggiunta"] = {
281581,
336124,
417162,
417164,
417165,
417169,
456535,
456550,
456551,
456552,
456553,
456554,
456555,
456556,
456557,
456558,
456559,
456560,
456561,
456957,
456958,
456959,
456960,
456962,
456963,
456965,
456966,
456967,
456969,
456970,
456971,
456972,
456979,
456980,
456981,
456982,
456983,
456984,
456987,
456988,
456989,
456990,
456991,
456993,
456994,
456995,
456996,
456997,
456998,
456999,
457001,
457002,
457003,
457004,
457005,
457006,
457007,
457008,
464659,
464725,
464726,
464727,
474559,
474561,
474562,
474563,
474572,
474573,
474574,
474576,
474577,
474578,
474579,
474580,
474581,
474582,
474583,
474584,
474585,
474586,
474587,
474588,
474589,
474590,
474591,
474592,
474593,
474594,
474595,
474596,
474599,
474600,
474601,
474605,
474606,
474607,
474608,
474609,
474610,
474611,
474612,
474613,
474614,
474615,
474616,
474617,
474618,
474619,
474620,
474621,
474622,
474623,
474624,
474625,
474626,
474627,
474628,
474629,
1224959,
1224961,
1224962,
1224963,
1224964,
1224965,
1224967,
1224968,
1224970,
1224972,
1224973,
1224974,
1224978,
1224979,
1224981,
1224982,
1224983,
1224985,
1224988,
1224989,
1224990,
1224991,
1224993,
1224994,
1224995,
1224996,
1224998,
1225000,
1225001,
1225061,
1225062,
1225063,
1225064,
1225065,
1225066,
1225067,
1225068,
1225069,
1225070,
1225072,
1225073,
1225076,
1225077,
1225079,
1225080,
1225081,
1225082,
1225083,
1225084,
1225085,
1225087,
1225088,
1225089,
1225090,
1225091,
1225092,
1225093,
1248523,
1248525,
1248526,
1248527,
1248529,
1248531,
1248532,
1248551,
1248552,
1248553,
1248554,
1248555,
1248556,
1248557,
1248558,
1248559,
1248560,
1248561,
1248562,
1248564,
1248565,
1248566,
1248577,
1248578,
1248579,
1248580,
1248581,
1248582,
1248583,
1248584,
1248585,
1248586,
1248587,
1248588,
1248589,
1248590,
1248591,
1248592,
1248593,
1248594,
1256170,
1261812,
1261816,
1261817,
1261818,
1262069,
1262070,
1262071,
1262072,
1262113,
1262186,
1262188,
1262189,
1262268,
1262270,
1262271,
1262272,
1283695,
1288603,
1288604,
1288605,
1288606,
1288609,
1288610,
1288611,
1288612,
1288613,
1288614,
1288615,
1288616,
1288617,
1288618,
1288619,
1288620,
1314571,
1314982,
1315161,
1315163,
1315173,
1315184,
1315186,
1315188,
},
["Reclutamento Grunt"] = {
281582,
},
["Nazmir Stairs Scene"] = {
281583,
},
["BFA Launch Patch Magni Quest Launch"] = {
281585,
},
["Lanciatore d'Asce dell'Orda"] = {
281594,
281596,
},
["Spettacolo Finito!"] = {
281601,
281602,
281603,
},
["Grix all'Incudine"] = {
281608,
},
["Torre Senza Cima"] = {
281613,
},
["Ostacolo: Carro"] = {
281615,
},
["Ostacolo: Barile"] = {
281617,
},
["Ping Priscilla Outro"] = {
281622,
},
["Carry Goat (DNT)"] = {
281628,
},
["Drop Goat (DNT)"] = {
281630,
281631,
},
["Barista"] = {
281632,
},
["Anduin Throne Sit"] = {
281643,
},
["Essenza Battagliera"] = {
281648,
281727,
281728,
281729,
281730,
281737,
281740,
281741,
281742,
281743,
281750,
281751,
281752,
281753,
281754,
281765,
281766,
281767,
281768,
281769,
281770,
281771,
281772,
281773,
281774,
283435,
283436,
283437,
283438,
283439,
283446,
283447,
283448,
283449,
283450,
283479,
283480,
283481,
283482,
283483,
283484,
283485,
283486,
283487,
283488,
285997,
286066,
286067,
286068,
286069,
296822,
306009,
306014,
306016,
306017,
306018,
306029,
306030,
306031,
306032,
306033,
306039,
306040,
306041,
306042,
306043,
306049,
306050,
306051,
306052,
306053,
306059,
306060,
306061,
306062,
306063,
308248,
308269,
309909,
309910,
309911,
309912,
309913,
309919,
309920,
309921,
309922,
309923,
309940,
309941,
309942,
309943,
309944,
},
["[DNT] Send Event"] = {
281650,
287587,
289504,
299684,
299691,
305376,
311606,
315059,
318302,
318304,
320710,
320722,
320744,
321151,
321798,
330501,
330535,
332288,
333034,
333195,
333308,
333664,
333849,
334024,
335201,
335781,
340789,
343865,
343879,
343920,
344377,
346473,
359151,
373855,
385681,
404469,
405635,
405636,
417025,
418109,
419461,
420037,
424307,
424309,
430530,
430630,
430955,
431216,
432360,
432456,
432553,
434393,
434498,
434881,
434915,
435013,
436042,
436046,
443646,
443941,
446754,
448240,
455383,
461485,
461491,
464982,
466046,
468118,
469245,
470234,
472001,
472606,
472607,
472673,
472877,
473830,
473907,
474660,
474673,
1224550,
1225417,
1226812,
1227915,
1227933,
1228160,
1231369,
1231457,
1231461,
1231464,
1234327,
1234349,
1236930,
1237311,
1241824,
1242506,
1242667,
1242888,
1251333,
1252426,
1259080,
1259081,
1261269,
1261270,
1261271,
1261272,
1261273,
1261274,
1264119,
1264759,
1265124,
1265757,
1266769,
1270269,
1277660,
1277678,
1277746,
1277834,
1278234,
1281424,
1281425,
1281427,
1281428,
1281429,
1282222,
1282573,
1285920,
1289668,
1293761,
1293999,
1296488,
1296524,
1297410,
1318288,
1323977,
},
["Fante dell'Alleanza"] = {
281653,
281656,
},
["Archibugiere dell'Alleanza"] = {
281658,
281660,
},
["Sacerdote dell'Alleanza"] = {
281662,
281664,
},
["Cavaliere dell'Alleanza"] = {
281666,
281668,
},
["Reclutamento Truppe"] = {
281669,
},
["[DNT] Finale Summons"] = {
281674,
281675,
281676,
281678,
281679,
281682,
281684,
281685,
281686,
281688,
281805,
},
["Cosmetic Scene - Ships Attacking Daelin's Gate"] = {
281681,
},
["Silver Hand Dummy"] = {
281695,
},
["Fail Quest \"Cities in Dust\" [DNT]"] = {
281701,
},
["Scudo delle Tempeste Turbinose"] = {
281702,
},
["Zul Jump Pad Visual [DNT]"] = {
281703,
},
["Essenza Bellica"] = {
281708,
281731,
281732,
281733,
281734,
281745,
281746,
281747,
281748,
281749,
281755,
281756,
281757,
281758,
281759,
281760,
281761,
281762,
281763,
281764,
281775,
281776,
281777,
281778,
281779,
283452,
283453,
283454,
283456,
283457,
283463,
283464,
283465,
283466,
283467,
283468,
283469,
283470,
283471,
283472,
283473,
283474,
283475,
283477,
283478,
286022,
286024,
286070,
286071,
286072,
286073,
286074,
288770,
288771,
306013,
306019,
306021,
306022,
306023,
306034,
306035,
306036,
306037,
306038,
306044,
306045,
306046,
306047,
306048,
306054,
306055,
306056,
306057,
306058,
306064,
306065,
306066,
306067,
306068,
306104,
306105,
309914,
309915,
309916,
309917,
309918,
309924,
309925,
309926,
309927,
309928,
309945,
309946,
309947,
309948,
309949,
311093,
311094,
},
["Force Cast Fail State Spells [DNT]"] = {
281710,
},
["Taglio di Morte"] = {
281711,
281712,
},
["Ricompensa della Morte"] = {
281713,
},
["Bile Vile"] = {
281720,
281721,
},
["Bastone Brezzamarina"] = {
281723,
281724,
},
["Guanti Bianchi del Capitano"] = {
281725,
},
["Cinturone di Catena d'Ancora"] = {
281726,
},
["Irrequietezza"] = {
281735,
281736,
281738,
281739,
281744,
},
["Flask of Invisibility (DNT)"] = {
281790,
},
["Modulo di Precisione"] = {
281791,
},
["Iterazione Condensatore"] = {
281792,
},
["Play Music (DNT)"] = {
281793,
290710,
290713,
290715,
290716,
291105,
294681,
318226,
318229,
318230,
318231,
318232,
359038,
369013,
373278,
388457,
407783,
413384,
413389,
413390,
425238,
464260,
},
["Dispositivo d'Efficienza"] = {
281794,
},
["Circuito Flessibile"] = {
281795,
},
["\"Cities in Dust\" Quest Accept [DNT]"] = {
281811,
},
["Bancarella"] = {
281819,
},
["Under Cover of Darkness/The Imposter: Mod Stealth Level [DNT]"] = {
281836,
},
["Teleport out of building"] = {
281840,
},
["Ventisaldi"] = {
281841,
281842,
281843,
281844,
},
["Gran Giorno di Bwonsamdi"] = {
281848,
},
["Root & Ignore Gravity [DNT]"] = {
281855,
},
["Bounds"] = {
281859,
},
["Boulder"] = {
281860,
281861,
281862,
281863,
},
["[DNT] Death Trigger"] = {
281867,
281869,
},
["7.0 Artifacts - Warlock Order Formation - Start Scenario - Backup Area Trigger Teleport [DNT]"] = {
281868,
},
["Potenziamento Fischietto del Maestro di Volo: Fronti di Guerra"] = {
281872,
},
["Fiera da Guerra Malvagia Nera"] = {
281887,
},
["Fiera da Guerra Malvagia Bianca"] = {
281888,
},
["Destriero d'Ossa Malvagio Bianco"] = {
281889,
},
["Destriero d'Ossa Malvagio Nero"] = {
281890,
},
["Saltarazzo di Grizzek"] = {
281901,
281902,
281917,
281920,
281921,
281922,
},
["Carica d'Azerite"] = {
281906,
283371,
454437,
454438,
454439,
},
["Taunt Proc Aura"] = {
281908,
},
["Pesce Segreto"] = {
281910,
345099,
},
["Spazzate Assassine"] = {
281913,
281914,
},
["Coda per Rivafosca"] = {
281915,
},
["Ombre della Caccia"] = {
281919,
},
["Approdo Super Eroico"] = {
281923,
},
["Incenerimento Zeppelin"] = {
281924,
},
["Purificazione Clima"] = {
281929,
},
["Imboscata Fatale"] = {
281932,
},
["Scimmia Arrabbiata"] = {
281938,
},
["Trasporto Chibo"] = {
281941,
281945,
},
["Avventatezza Appropriata"] = {
281942,
},
["Disturbatore Robotico"] = {
281944,
281947,
286455,
290091,
},
["Rilascio Chibo"] = {
281946,
},
["Minnow Vac - Spawn Fish"] = {
281948,
},
["Proiettile Fiammeggiante"] = {
281949,
},
["Schiaffo Civile"] = {
281950,
},
["Esca delle Cento Profondità"] = {
281953,
293394,
},
["Picchiata dello Pterrordattilo"] = {
281954,
289674,
},
["FX - Test - Mind Blast + Stun (5 sec)"] = {
281958,
},
["Potenza Combinata"] = {
281959,
},
["Pesce Palla Velenoso"] = {
281964,
281976,
281977,
281988,
},
["Disarmo Mina"] = {
281966,
},
["Fiamme Tentatrici"] = {
281980,
281981,
281982,
281989,
281992,
281995,
},
["Piranhado"] = {
281983,
281984,
281985,
281990,
281996,
},
["Veleno di Pesce Palla"] = {
281993,
},
["Chibo Ferito"] = {
281994,
},
["Cura Dirompente"] = {
281998,
284505,
},
["Maree Guaritrici"] = {
281999,
1238147,
},
["Erics Test"] = {
282000,
},
["[DNT] Despawn and Slow Fall"] = {
282006,
282008,
},
["Infranto"] = {
282010,
339480,
344874,
},
["Ritorno in Battaglia"] = {
282015,
},
["Amore nell'Arco"] = {
282024,
282027,
},
["Assalto Secondario"] = {
282028,
},
["Zoccolo di Ferro di Niuzao"] = {
282029,
},
["Assalto Multidirezionale"] = {
282030,
284028,
284064,
284065,
284066,
284067,
284068,
284069,
284074,
285672,
285818,
286995,
287308,
287310,
287312,
287314,
287943,
290069,
290070,
},
["Fuoco nella Nebbia"] = {
282031,
288639,
},
["Anello dell'Ostilità"] = {
282032,
284146,
284656,
284668,
290308,
},
["Serpe di Giada"] = {
282033,
284155,
284157,
284159,
290721,
},
["Fenice Fiammeggiante"] = {
282040,
},
["Riflessi Spirituali"] = {
282048,
284173,
284174,
284425,
284426,
284427,
284428,
},
["Spogliatura"] = {
282050,
282085,
},
["Spogliato"] = {
282055,
282056,
282057,
282058,
282059,
282060,
282062,
282063,
},
["Non Spogliato"] = {
282070,
},
["Martello Virtuoso"] = {
282073,
},
["Maglio Divino"] = {
282074,
282077,
287439,
},
["Avatar della Luce"] = {
282078,
282091,
},
["Patto dei Loa"] = {
282079,
282080,
},
["Assalto Spogliante"] = {
282081,
},
["Combo Bestiale"] = {
282082,
289556,
},
["Schianto Bestiale"] = {
282083,
283078,
},
["Melma Putrida"] = {
282084,
306806,
306807,
326176,
},
["BOOM-O-MATIC 9000"] = {
282086,
282123,
282125,
286694,
377676,
377680,
383995,
383996,
},
["Brandello di Stoffa"] = {
282088,
},
["Martello della Vendetta"] = {
282092,
282096,
282097,
282108,
282127,
282132,
},
["Dono del Vento"] = {
282098,
288304,
288305,
290570,
},
["Tempesta Spogliante"] = {
282099,
282100,
282101,
282102,
282103,
},
["Danni da Fuoco Periodici"] = {
282106,
},
["Ira di Pa'ku"] = {
282107,
282109,
282118,
282827,
283690,
},
["Incarnazione Eroica: Cavaliere della Piaga"] = {
282111,
},
["Vendetta Duratura"] = {
282112,
},
["Aspetto Fantasma"] = {
282117,
336751,
425486,
431487,
1263251,
},
["Infiltrazione"] = {
282119,
303381,
303398,
327354,
360337,
360496,
360498,
360516,
360601,
360602,
360678,
360680,
360759,
361528,
363172,
365157,
365158,
440319,
},
["Ripristino Potere Alternativo"] = {
282120,
},
["Rabbia Abominevole"] = {
282122,
},
["Carry Sack (Peasant)"] = {
282130,
},
["Occhi Sopraffini"] = {
282133,
303372,
323554,
362738,
},
["Maleficio Strisciante"] = {
282135,
282136,
283193,
290572,
290573,
290610,
294530,
},
["Muschio Tentatore"] = {
282137,
},
["Offerta Allettante"] = {
282138,
},
["Flatu Lento"] = {
282141,
},
["Proposta Indecente"] = {
282145,
},
["Putrefazione della Piaga"] = {
282146,
322490,
322491,
322492,
329112,
329116,
341565,
},
["Evacuazione d'Emergenza"] = {
282150,
},
["Cannone Demolitore"] = {
282153,
282182,
283004,
287851,
287890,
288166,
289928,
290502,
290704,
},
["Spezzassedio Divino"] = {
282154,
},
["Ira di Gonk"] = {
282155,
282830,
290700,
},
["Pietra del Vuoto"] = {
282158,
283669,
284684,
284716,
285885,
286764,
286765,
286766,
287240,
},
["Bracciali di Raso del Combattente Sinistro"] = {
282164,
282165,
282166,
},
["Cintura di Raso del Combattente Sinistro"] = {
282168,
282169,
282170,
},
["Tridente dell'Oceano Profondo"] = {
282171,
283088,
284768,
284769,
285883,
286688,
286689,
286690,
287237,
},
["WA Carry Log Stack (Upper Body Anim Kit)"] = {
282172,
1230804,
},
["Sentinella Kaldorei"] = {
282173,
282274,
},
["Pantaloni di Raso del Combattente Sinistro"] = {
282175,
282176,
282177,
},
["Contusione Riverberante"] = {
282179,
282180,
289055,
311116,
372971,
372973,
},
["Eco Riverberante"] = {
282181,
},
["Sabotaggio Bombe Pestilenziali"] = {
282189,
},
["Missile a Ricerca Megatomico"] = {
282190,
282212,
282213,
282215,
},
["Mitene di Raso del Combattente Sinistro"] = {
282191,
282192,
282193,
},
["Stivali di Raso del Combattente Sinistro"] = {
282194,
282195,
282196,
},
["Trasporto Bomba Pestilenziale"] = {
282197,
282232,
313308,
},
["Pozione delle Maree"] = {
282198,
},
["Abomination In Combat Spells"] = {
282201,
},
["Mantello di Raso del Combattente Sinistro"] = {
282204,
282275,
282276,
},
["Pozione della Tempesta"] = {
282219,
},
["Pandaria Human Peasant Box Carry"] = {
282221,
},
["Pozione delle Tempeste"] = {
282224,
},
["Grant Abomination In Combat Spells"] = {
282226,
},
["Abomination Out of Combat Spells"] = {
282231,
},
["Arpione dei Foscamarea"] = {
282234,
282239,
282240,
},
["Scimmiottizzatore 3000"] = {
282236,
282247,
},
["WA Carry Bomb Thunder Hold New Peasant"] = {
282237,
},
["Lancio Bomba Pestilenziale"] = {
282238,
},
["Scimmiottizzazione"] = {
282243,
},
["Spinta Carrello Minerario"] = {
282244,
},
["Arciere Kaldorei"] = {
282251,
282267,
},
["Cacciatore Kaldorei"] = {
282253,
282273,
},
["Druido delle Fronde"] = {
282256,
282272,
},
["Alchimista Reietto"] = {
282258,
282279,
},
["Lanciere Reietto"] = {
282260,
282280,
},
["Guardiamorte Reietto"] = {
282262,
282282,
},
["Tiratore Scelto Reietto"] = {
282265,
282283,
},
["Keeper of the Grove Out of Combat Spells"] = {
282266,
},
["Keeper of the Grove In Combat Spells"] = {
282268,
},
["Arco del Combattente Sinistro"] = {
282277,
282278,
282281,
},
["Incarnazione Eroica: Custode del Boschetto"] = {
282284,
},
["Bracciali Foderati di Maglia del Combattente Sinistro"] = {
282287,
282288,
282289,
},
["Cintura Foderata di Maglia del Combattente Sinistro"] = {
282290,
282291,
282292,
},
["Globo dei Foscamarea"] = {
282294,
282295,
},
["Abominable Enrage Ready"] = {
282297,
},
["Evocazione: Chimera dei Kaldorei"] = {
282300,
},
["Chimera dei Kaldorei"] = {
282301,
282304,
},
["Gambiere di Maglia del Combattente Sinistro"] = {
282302,
282303,
282305,
},
["Guanti Lunghi di Maglia del Combattente Sinistro"] = {
282306,
282307,
282308,
},
["Stivaletti di Maglia del Combattente Sinistro"] = {
282309,
282310,
282311,
},
["Bracciali Foderati di Cuoio del Combattente Sinistro"] = {
282312,
282313,
282314,
},
["Cintura Foderata di Cuoio del Combattente Sinistro"] = {
282318,
282319,
282320,
},
["Gambiere di Cuoio del Combattente Sinistro"] = {
282321,
282322,
282323,
},
["Guanti Lunghi di Cuoio del Combattente Sinistro"] = {
282324,
282325,
282326,
},
["Stivaletti di Cuoio del Combattente Sinistro"] = {
282327,
282328,
282329,
},
["Borsa di Bombe Fumogene"] = {
282333,
282350,
},
["Rimozione Bombe Fumogene"] = {
282335,
},
["Forma di Gigante del Mare"] = {
282336,
287619,
},
["Bastone dell'Intuito del Combattente Sinistro"] = {
282343,
282344,
282345,
},
["Grunt Guardiano"] = {
282348,
},
["Abomination: Summon Vehicle"] = {
282355,
},
["Utilizzo Cannoni della Nave"] = {
282357,
},
["Rilascio Pressione"] = {
282362,
437129,
473245,
},
["Evocazione: Grifone dei Marefiero"] = {
282366,
282369,
},
["Elisir Meraviglioso di Mirjam"] = {
282368,
},
["Incarnazione Eroica: Abominio"] = {
282374,
},
["Cosmetic - Ice Bridge"] = {
282376,
},
["Scimmia Infuriata"] = {
282379,
},
["Scimmia Furiosa"] = {
282380,
},
["Trilama della Sentinella"] = {
282381,
284213,
290163,
290164,
290174,
},
["Forma di Strega Naga"] = {
282383,
},
["Forma di Makrura"] = {
282385,
287686,
},
["Detonazione Afotica"] = {
282386,
283524,
},
["Forma di Granchio Pirata"] = {
282387,
287613,
},
["Cacciatrice"] = {
282388,
},
["Servoartigli"] = {
282393,
282394,
},
["Contributo in Ferro"] = {
282396,
282455,
282457,
282461,
282492,
282501,
282529,
282971,
},
["Contributo in Legna"] = {
282397,
282456,
282458,
282462,
282496,
282503,
282531,
282972,
},
["Campana dei Morti"] = {
282399,
282412,
},
["Scudo di Forza Gnomesco"] = {
282401,
},
["Impulso della Scintilla"] = {
282406,
282408,
284283,
289226,
289228,
289232,
289233,
},
["Toccato dalla Morte"] = {
282415,
},
["Scaglie della Tempesta"] = {
282422,
282436,
283678,
283687,
},
["Cavolo Verde Maturo"] = {
282426,
},
["Verdure Appetitose"] = {
282429,
},
["Addestramento Truppe"] = {
282445,
284910,
},
["Ira di Kimbul"] = {
282446,
282447,
282597,
282834,
283500,
283508,
283691,
290617,
},
["Evocazione: Robobombe a Miccia Corta"] = {
282460,
282554,
282555,
282556,
},
["Shadowy Ghost Visual State, Purple"] = {
282464,
299145,
},
["Detonazione Vudù"] = {
282467,
282468,
282469,
282471,
},
["Evocazione: Grifone dei Crestonda"] = {
282470,
282600,
},
["Ora della Riparazione"] = {
282473,
},
["Provocato"] = {
282477,
},
["Altare degli Anziani"] = {
282478,
282849,
},
["Lance"] = {
282481,
1288800,
1293620,
},
["Accelerazione Cronale"] = {
282482,
},
["Spore del Boschetto"] = {
282483,
},
["Squarcio Paralizzante"] = {
282484,
284221,
},
["Evocazione: Manichino d'Allenamento Ultr4-Potenziato"] = {
282485,
},
["Requisizione Truppe"] = {
282494,
},
["Ping Assassin"] = {
282504,
},
["Richiamo Temporale"] = {
282505,
282506,
},
["Presa del Viticcio"] = {
282507,
},
["Portale Temporale"] = {
282513,
411957,
1220764,
},
["Apparizione dall'Aldilà"] = {
282515,
287817,
},
["Ultr4 Soffio"] = {
282516,
},
["Eco Terrificante"] = {
282517,
},
["Evocazione: Ultr4-S3nt1n3114 vX8.0"] = {
282519,
},
["Spettro della Morte"] = {
282523,
282526,
},
["Condensazione Vuoto"] = {
282524,
},
["Idea!"] = {
282525,
282539,
282591,
298196,
298221,
},
["Potenziamento della Morte"] = {
282533,
344625,
344626,
344629,
},
["Synchronous Thread - Mend Rift - Effect"] = {
282534,
294228,
},
["Agente di Disfatta"] = {
282540,
},
["REUSE ME (DNT)"] = {
282541,
282721,
283037,
283096,
290660,
},
["Contusione Letale"] = {
282543,
282544,
1285974,
},
["Eco Mortale"] = {
282545,
},
["Tremore del Vuoto"] = {
282552,
},
["Armeria"] = {
282557,
285157,
293950,
},
["Alfiere Oscuro"] = {
282561,
},
["Promesse di Potere"] = {
282562,
282566,
287770,
},
["Scorda Bendaggi di Primo Soccorso - Sartoria non Presente"] = {
282563,
},
["Scorda Antiveleni di Primo Soccorso - Alchimia non Presente"] = {
282564,
},
["Frenetico Lunare"] = {
282574,
},
["Evocazione: Cannone d'Assedio"] = {
282575,
318237,
},
["Wood Stores - Can Collect"] = {
282576,
},
["Risorse Immagazzinate"] = {
282577,
},
["Luminosità del Falò"] = {
282583,
},
["Lustrini di Delormi"] = {
282587,
},
["Assalto Cerebrale"] = {
282589,
285154,
},
["Ferite Sanguinanti"] = {
282592,
},
["Cosmetic - ChannelCastDirected Breakable (With Arcane)"] = {
282595,
},
["Altare"] = {
282598,
285156,
},
["Raffica di Bombe Pestilenziali"] = {
282602,
282612,
},
["Portale: Antica Via del Mercante"] = {
282603,
},
["Bengala Instabile d'Azerite"] = {
282604,
},
["Scorda Luffa Piumata - Sartoria non Presente"] = {
282606,
},
["Albero delle Ere"] = {
282607,
},
["Albero dell'Eternità"] = {
282608,
},
["Rivelazione Spettrale"] = {
282617,
282619,
282623,
},
["Testimonianza della Fine"] = {
282621,
283540,
291580,
291582,
},
["Detonazione d'Azerite Instabile"] = {
282624,
},
["Evocazione: Vampa"] = {
282626,
},
["Forma Incompleta"] = {
282630,
361934,
362020,
},
["Gufo Lucente"] = {
282662,
282663,
},
["Patto dell'Irrequieto"] = {
282675,
},
["Unlearn Inscription Recipes - Draenor Inscription Not Learned (DNT)"] = {
282677,
},
["Destriero di Kul Tiras"] = {
282682,
},
["Galoppo nel Boschetto"] = {
282687,
},
["Ripristino Tridente"] = {
282688,
},
["Incendio d'Azerite"] = {
282691,
},
["Synchronous Thread - Mend Rift - Visual"] = {
282697,
},
["Reliquia dell'Oceano"] = {
282698,
282712,
282714,
},
["Lancio Fulmine"] = {
282700,
282706,
},
["Arruolamento Soldato"] = {
282701,
282704,
},
["Void Stone Combat Area"] = {
282705,
},
["Breathe Deep Marker Buff"] = {
282707,
},
["Evocazione: Palloncino di Crepituono"] = {
282708,
},
["Covo dei Pirati"] = {
282711,
},
["Gas d'Impollinazione"] = {
282713,
},
["Nel Pugnale"] = {
282717,
},
["100% Riduzione Minaccia"] = {
282723,
},
["Taxi Path Test"] = {
282725,
},
["Accettato"] = {
282727,
},
["Possesso Stendardo di Guerra dell'Orda"] = {
282732,
299384,
},
["Breathe Deep Marker Periodic"] = {
282733,
},
["Coperto di Morbo"] = {
282735,
},
["Energy Tracker"] = {
282737,
282745,
282747,
282749,
282752,
286645,
},
["Zanchul Seance Phase"] = {
282739,
},
["Local Transportation - Boralus [DNT]"] = {
282740,
},
["Scudo Ombroso"] = {
282741,
284722,
286771,
295179,
295271,
1251586,
1258176,
1260199,
1291714,
},
["Tempesta dell'Annichilimento"] = {
282742,
282743,
284583,
284601,
286754,
286755,
},
["Local Transportation - Zuldazar [DNT]"] = {
282744,
},
["Tessuto del Tempo"] = {
282746,
},
["Verga Runica di Iwen"] = {
282748,
287494,
},
["Detenzione del Profondo"] = {
282750,
283066,
283070,
283075,
283092,
284772,
284801,
284803,
284804,
284806,
286696,
286698,
286701,
286704,
292650,
292653,
292675,
},
["Incantesimi Drago Fatato Non in Combattimento"] = {
282754,
},
["Incarnazione Eroica: Drago Fatato"] = {
282756,
},
["Incantesimi Drago Fatato in Combattimento"] = {
282757,
},
["Area di Combattimento dell'Altare"] = {
282758,
},
["Stendardo di Guerra dell'Orda (Piccolo)"] = {
282759,
},
["Bombe Pronte"] = {
282760,
},
["Bombe Disabilitate"] = {
282762,
},
["Fiotto Lunare"] = {
282763,
},
["Stordimento del Golem Inerte"] = {
282764,
},
["Ri-Incantamento Guardiano delle Maree"] = {
282765,
},
["Animazione Detriti"] = {
282767,
},
["Luna Mite"] = {
282768,
},
["Incantamento Guardiano delle Maree"] = {
282769,
},
["Abbraccio Oceanico"] = {
282770,
282777,
282788,
282940,
},
["Pelle di Naga"] = {
282771,
298441,
298442,
298461,
298466,
300789,
300797,
300800,
301076,
},
["Tiro del Carro"] = {
282776,
},
["Cover Spell"] = {
282783,
282791,
283571,
283763,
283879,
},
["Permanent Feign Death (Stun, Untrackable, Immune, Special Visual)"] = {
282787,
},
["Trigger Pa'ku's Wrath"] = {
282789,
},
["Rimozione Stendardo"] = {
282790,
},
["Loa Wrath Controller"] = {
282792,
},
["Trigger Akunda's Wrath"] = {
282793,
},
["Somministrazione Curatutto"] = {
282794,
},
["Curatutto Instabile"] = {
282796,
287420,
},
["Defender - Has Discovered Attacker's Portal Camp"] = {
282797,
},
["Luce Fatata"] = {
282798,
},
["Volo Fatato"] = {
282799,
},
["Placcatura in Platino"] = {
282801,
299869,
},
["Teschio Intagliato del Combattente Sinistro"] = {
282803,
282804,
282805,
},
["Ricombinatore del Combattente Sinistro"] = {
282806,
282807,
282808,
},
["Distruttore di Tempestacciaio del Combattente Sinistro"] = {
282809,
282810,
282811,
},
["Angoscia Recisa"] = {
282812,
282813,
282814,
282817,
},
["Divoramento Pensieri"] = {
282818,
282819,
318771,
},
["Evocazione: Pa'ku"] = {
282822,
},
["Grido del Caduto"] = {
282823,
286060,
286077,
286164,
286168,
286209,
286211,
286212,
286213,
},
["NasconDinamo 55 Rubato"] = {
282824,
},
["Protezione Folgorante dei Goblin"] = {
282826,
},
["Evocazione: Mina Strisciante"] = {
282829,
285728,
287343,
287349,
287350,
287373,
287374,
287375,
287376,
287433,
287434,
287435,
287436,
470541,
470547,
470558,
470559,
},
["Testardo"] = {
282831,
},
["Camminata Potente"] = {
282832,
},
["[REUSE ME] MTMM"] = {
282836,
},
["Costruzione Lancialame"] = {
282838,
},
["Fischietto dell'Orfano di Kul Tiras"] = {
282840,
},
["Armatura Artica"] = {
282841,
287282,
287284,
287418,
},
["Evocazione: Incantatore Akunda"] = {
282846,
},
["Harpoon Launcher - Naga Visual"] = {
282848,
},
["Attacker - Has Gone Through Portal"] = {
282850,
},
["Scettro Magico del Combattente Sinistro"] = {
282851,
282855,
282857,
},
["Darktide Cannon Death"] = {
282852,
},
["Summon Crawler Mine - Aura"] = {
282856,
},
["Arma ad Asta del Combattente Sinistro"] = {
282859,
282860,
282861,
},
["Daga del Combattente Sinistro"] = {
282862,
282863,
282864,
},
["Lama Incantata del Combattente Sinistro"] = {
282865,
282866,
282867,
},
["Sfondaponte del Combattente Sinistro"] = {
282868,
282869,
282870,
},
["Sciabola del Combattente Sinistro"] = {
282871,
282872,
282873,
},
["Bombardamento di Lame"] = {
282875,
282877,
282880,
282881,
282882,
282883,
282884,
282885,
282890,
282891,
282892,
283312,
284334,
288042,
288043,
288044,
},
["Scudo del Combattente Sinistro"] = {
282876,
282878,
282879,
},
["Collasso Abissale"] = {
282886,
284809,
},
["Interruzione Mina"] = {
282888,
},
["Bracciali Foderati a Piastre del Combattente Sinistro"] = {
282889,
283237,
283238,
},
["Lancio Pietra"] = {
282893,
369055,
394948,
450180,
1214711,
},
["Portale Disponibile"] = {
282899,
},
["Fracassatore"] = {
282900,
282942,
282943,
},
["Carry Stone"] = {
282906,
},
["Capture Point Credit"] = {
282911,
334875,
},
["Reliquia dell'Antichità"] = {
282912,
283157,
},
["Sintonizzazione della Tempesta"] = {
282915,
393359,
},
["Sintonizzazione Oceanica"] = {
282916,
},
["Pieno, Grazie!"] = {
282917,
},
["Evocazione: Dori'thur"] = {
282919,
282920,
},
["Trigger Gonk's  Wrath"] = {
282922,
},
["Non Toccare"] = {
282924,
},
["Annulla Dori'thur"] = {
282925,
},
["Flavor Spell"] = {
282928,
},
["Frantumazione Azerite"] = {
282929,
282933,
282956,
282958,
282959,
282960,
282961,
},
["Esempio"] = {
282930,
363587,
},
["Evocazione: Tessitempo Delormi"] = {
282931,
},
["Tessitempo Delormi è Vicina"] = {
282932,
},
["Trigger Kimbul's  Wrath"] = {
282937,
283523,
},
["Evocazione: Cassa d'Azerite"] = {
282941,
},
["Our War Continues Kill Credit"] = {
282948,
},
["Consegna Lettera"] = {
282950,
},
["Sabotatore Vicino"] = {
282951,
},
["Ispezione..."] = {
282953,
282954,
282955,
},
["Guarda-Che-Ti-Vedo 2000"] = {
282957,
},
["Rilevazione Spia Attivata"] = {
282967,
},
["Rilascio dell'Oceano"] = {
282968,
},
["Trasporto Casse"] = {
282973,
454194,
470659,
470660,
},
["Chiave ad Arco Ultr4"] = {
282975,
},
["Aura Cronale"] = {
282977,
},
["Always Fail Aura"] = {
282984,
},
["Evocazione: Sparginferno dei Goblin"] = {
282988,
},
["Evocazione: Pipistrello Cavalcabile"] = {
282990,
},
["Evocazione: Rusty Marcontento"] = {
282991,
282992,
},
["Evocazione: Russel il Bardo"] = {
282993,
282994,
},
["Raffica Melodica"] = {
282995,
282996,
},
["Evocazione: Erma Milforth"] = {
282997,
282998,
},
["Guinzaglio di Devasauro"] = {
283000,
},
["On Deck Cosmetic"] = {
283003,
},
["Evocazione: Sentinella Perimetrale Riconfigurata"] = {
283007,
},
["Urto nella Pozza"] = {
283017,
283018,
},
["Spruzzo Salmastro"] = {
283024,
283064,
},
["Trigger On Deck Cosmetic"] = {
283028,
283029,
283030,
283031,
284600,
284603,
},
["Store Combat Area"] = {
283034,
},
["Evocazione: Hades Prescott"] = {
283057,
283058,
},
["Phasing Aura"] = {
283068,
283937,
},
["Fuoco Megatomico"] = {
283069,
},
["Evocazione: Fenditura del Tempo"] = {
283074,
},
["Fascio Ricombinante"] = {
283076,
},
["Scudo di Sale Marino"] = {
283080,
},
["Ordini ai Cannonieri"] = {
283082,
283083,
},
["Attesa Cannonieri dell'Orda"] = {
283084,
},
["Modulo Ultr4 - Manichino d'Allenamento"] = {
283094,
},
["Increase Size - Cosmetic"] = {
283095,
426033,
449967,
},
["Modulo Ultr4 - Robobombe a Miccia Corta"] = {
283098,
283399,
},
["Canalizzazione Tessitempo Delormi"] = {
283099,
},
["Modulo Ultr4 - Ultr4-S3nt1n3114 vX8.0"] = {
283100,
283401,
},
["Testa di Tridente"] = {
283101,
284416,
},
["Impugnatura di Tridente"] = {
283102,
284417,
},
["Holding Treasure Sack + Pirate Flag (Vulpera Male)"] = {
283103,
},
["Meccanoesplosione"] = {
283113,
},
["Grigliatutto della S.P.R. & Co."] = {
283117,
283118,
},
["Incarnazione Eroica: Banshee"] = {
283121,
},
["Banshee Out of Combat Spells"] = {
283122,
},
["Banshee In Combat Spells"] = {
283123,
},
["Schianto della Tempesta"] = {
283124,
},
["Piazzamento Bomba d'Azerite"] = {
283128,
},
["Eruzione Tombale"] = {
283130,
},
["Incremento Portale Temporale"] = {
283131,
},
["Riduzione Portale Temporale"] = {
283132,
},
["Impulso degli Imperituri"] = {
283136,
},
["Potenziamento Reliquia"] = {
283139,
283141,
},
["Forza dei Malatomba"] = {
283140,
},
["Magnetobraccio"] = {
283143,
283146,
283534,
283551,
295699,
305278,
305281,
},
["Sul Ponte"] = {
283144,
},
["Momento d'Angoscia"] = {
283147,
},
["Evocazione: Girocottero dell'Alleanza"] = {
283148,
283162,
},
["Cavalcatura Chimera"] = {
283150,
},
["Marchio dei Malatomba"] = {
283151,
283152,
},
["Guida Cucciolo di Grifone"] = {
283160,
},
["Granchio Gigante"] = {
283161,
283164,
},
["Mitragliatrice da Battello"] = {
283165,
283166,
},
["Canalizzazione Tessitempo Delormi: Caverne del Tempo"] = {
283168,
},
["Ping Timeweaver Delormi - Activate Channel"] = {
283169,
},
["Utilizzo Misha"] = {
283171,
283172,
},
["Canalizzazione Tessitempo Delormi 3 s"] = {
283177,
},
["Ride Misha  (DNT)"] = {
283178,
},
["Balzo Arcuato"] = {
283182,
283183,
283184,
},
["Manciata di Asce"] = {
283186,
283203,
283205,
},
["Palata"] = {
283188,
},
["Grano Consumato"] = {
283192,
286161,
},
["Kill Credit: Declaration Witnessed"] = {
283194,
},
["Conversazione: Dichiarazione"] = {
283195,
},
["Rimozione Conversazione: Dichiarazione"] = {
283198,
},
["Schianto Gelido"] = {
283199,
286117,
286167,
},
["Corda del Carico"] = {
283200,
283201,
283204,
},
["Abbandona"] = {
283202,
457758,
},
["Azerite Missile Blast (DNT)"] = {
283210,
},
["Detonazione d'Azerite Direzionale"] = {
283213,
283214,
283220,
283221,
283224,
},
["Postura Protetta"] = {
283216,
},
["Possesso Fiamma Viola"] = {
283217,
284718,
},
["Incarnazione Eroica: Driade"] = {
283225,
},
["Incantesimi Driade Non in Combattimento"] = {
283226,
},
["Incantesimi Driade in Combattimento"] = {
283227,
},
["Conversazione: Istruzioni"] = {
283228,
},
["Infusione di Bwonsamdi"] = {
283232,
},
["Veleno della Foresta"] = {
283233,
},
["Lancia Verdeggiante"] = {
283234,
},
["Mano del Mare"] = {
283235,
284525,
},
["Cintura Foderata a Piastre del Combattente Sinistro"] = {
283239,
283240,
283241,
},
["Gambiere Rinforzate a Piastre del Combattente Sinistro"] = {
283242,
283243,
283244,
},
["Guanti Lunghi a Piastre del Combattente Sinistro"] = {
283245,
283247,
283248,
},
["Anims: Stand/Run/Fly/Swim/Walk/Sprint -> Hover"] = {
283246,
},
["Stivali a Piastre del Combattente Sinistro"] = {
283249,
283250,
283251,
},
["Conversazione: Sciopero"] = {
283253,
},
["Barca: Pontile di Pescagrossa"] = {
283254,
283607,
},
["Azerite - Bottino Scarso"] = {
283255,
},
["Canalizzazione Spiritista"] = {
283257,
},
["Viticci Digrignanti"] = {
283258,
},
["Granchio Inquietante"] = {
283261,
},
["Rp Credit"] = {
283263,
289993,
290041,
290098,
290202,
290252,
290306,
290309,
291568,
291955,
294591,
},
["Rp Event Trigger"] = {
283265,
287646,
},
["Uscita Pirostella (Teletrasporto)"] = {
283267,
},
["Incantesimi Pirostella"] = {
283268,
},
["Seance - Zanchul"] = {
283269,
283270,
},
["Potenziamento della Natura"] = {
283277,
},
["Richiamo della Natura"] = {
283278,
283279,
},
["Cosmetic - Sethrak Wear Radar Dish Helm"] = {
283281,
},
["Canalizzazione Sacerdotessa del Maleficio"] = {
283283,
},
["Evocazione: Consigliere Belgrum"] = {
283284,
283289,
},
["Taxi Nodes"] = {
283288,
},
["Throw Fight Credit"] = {
283292,
},
["Evocazione: Pterrordattilo Addestrato"] = {
283313,
283317,
},
["Granchio Incoronato"] = {
283316,
},
["Boatride Credit"] = {
283319,
},
["Utilizzo M.IM.MO.G."] = {
283322,
283325,
283334,
283335,
283340,
283360,
283361,
283881,
283882,
283886,
284694,
284695,
284755,
285182,
285183,
},
["Tempesta Quantica"] = {
283323,
283344,
},
["Su!"] = {
283327,
301912,
369954,
370397,
},
["Volo Acquatico"] = {
283328,
283346,
283357,
},
["Spinta Freccia"] = {
283329,
},
["Borsellino del Rissaiolo"] = {
283330,
},
["Volo: Drustvar"] = {
283331,
292469,
},
["Iron Star Area Trigger - Damage"] = {
283332,
},
["Favore dell'Ammiraglio Supremo"] = {
283339,
},
["Player Credit Aura"] = {
283343,
316670,
},
["Utilizzo Dragofalco"] = {
283348,
285614,
},
["Foglia Rapida"] = {
283349,
},
["Sbocciatura Gioiosa"] = {
283353,
},
["Borsellino del Combattente - Ingegneria GG"] = {
283354,
},
["Borsellino del Combattente - Sire Sylysthrel"] = {
283364,
},
["Borsellino del Combattente - Xan-Sallish"] = {
283365,
},
["Inquisitore Notley"] = {
283366,
},
["Cuore di Spine"] = {
283368,
283370,
284554,
},
["Void Monster Visual"] = {
283369,
},
["Carica di Misha"] = {
283373,
283641,
},
["Urto d'Azerite"] = {
283374,
283382,
283385,
},
["Evocazione: Augustus Falconi"] = {
283378,
283379,
},
["Enable Aura (DNT)"] = {
283387,
283389,
287789,
},
["Massacro d'Azerite"] = {
283395,
283396,
},
["Modulo Ultr4 - Manichino d'Allenamento Ultr4-Potenziato"] = {
283403,
},
["Detonazione di Gigavolt"] = {
283411,
288806,
288810,
},
["Teletrasporto: Studio di Madoran"] = {
283416,
},
["Teletrasporto: Vecchia Forgiardente"] = {
283418,
},
["Massima Spinta"] = {
283421,
283422,
283565,
283593,
},
["Send Trigger 42"] = {
283428,
},
["Esperienza in Ingegneria"] = {
283430,
},
["Evocazione: Cartello"] = {
283455,
291486,
354894,
},
["Vulnerabilità alla Piaga"] = {
283495,
},
["Chiave dei Goblin Sequestrata"] = {
283502,
},
["Spiriti Sofferenti"] = {
283504,
},
["Riparazione Veicolo d'Assedio"] = {
283506,
},
["Lancio Panino di Frutti di Ibisco"] = {
283511,
},
["Potenziamento Xal'atath"] = {
283517,
},
["Infinite Delormi Exit Visual"] = {
283519,
},
["Transizione Infinita dello Stormo dei Draghi"] = {
283531,
},
["Forma d'Alce"] = {
283536,
},
["Forma d'Uccello"] = {
283537,
},
["Forma di Foca"] = {
283539,
},
["Canalizzazione Infinita Delormi"] = {
283545,
},
["Sconfitta Definitiva"] = {
283548,
},
["Frontal Area Trigger"] = {
283549,
290295,
},
["Canalizzazione Infinita Delormi (3 s)"] = {
283550,
},
["Maledizione della Caduta"] = {
283552,
283554,
},
["Summon Vehicle"] = {
283563,
},
["Lama Sacra"] = {
283572,
283573,
383342,
},
["Frost Nova Credit"] = {
283575,
},
["Clone Jaina Passenger"] = {
283581,
},
["frost nova cosmetic"] = {
283591,
},
["Utilizzo Girocottero"] = {
283594,
283599,
386968,
},
["Evocazione: Jaina in Barca"] = {
283603,
},
["Rimozione Mantenimento Evocazioni"] = {
283605,
},
["Sparizione Cloni"] = {
283611,
334281,
339330,
339416,
341336,
341400,
341634,
344636,
384155,
425859,
448260,
458807,
464572,
472757,
1230703,
},
["Aquilone a Forma di Drago Volteggiante"] = {
283613,
},
["Check if part 4 quests have all been accepted"] = {
283615,
},
["Fischietto dell'Orfano dei Troll Zandalari"] = {
283620,
},
["Sparring Ping"] = {
283622,
283632,
},
["Scarica Divina"] = {
283626,
},
["Sbatacchiato"] = {
283640,
},
["Fede Accecante"] = {
283650,
283651,
},
["Pinna a Molla Meccanica"] = {
283653,
},
["Contusione a Molla"] = {
283654,
283657,
291327,
},
["Evocazione: Crociato Forgiabuio"] = {
283663,
},
["Evocazione: Discepola Consacrata"] = {
283664,
},
["Attacco di Tutte le Unità"] = {
283666,
},
["Tempesta Cremisi"] = {
283668,
1247227,
},
["Richiamo della Chimera"] = {
283683,
283684,
},
["Ira di Akunda"] = {
283685,
283692,
286811,
286821,
},
["Sigillo della Purezza"] = {
283686,
},
["Accelerazione Battito d'Ali"] = {
283688,
289072,
},
["Teleport Ulduar"] = {
283696,
},
["Risacca dei Makrura"] = {
283701,
},
["Peone di Secondo Grado"] = {
283705,
},
["Nome Speculare"] = {
283706,
378145,
389246,
},
["Sigillo della Protezione"] = {
283709,
283780,
},
["Peone Senior"] = {
283710,
},
["Guida Peone"] = {
283711,
},
["Morte Ardente (Respinta)"] = {
283722,
360037,
},
["Cavallo Gonfiabile"] = {
283740,
},
["Murloc Gonfiabile"] = {
283741,
},
["Lupo Gonfiabile"] = {
283744,
},
["Cosmetic - MountFlightIdle"] = {
283756,
},
["Nascondiglio dei Peoni"] = {
283761,
},
["Posizionamento Cannone"] = {
283765,
},
["Incatenato da Arthas"] = {
283767,
},
["Getto di Tempesta"] = {
283769,
283793,
283794,
},
["Kill Credit: Spirit of Vol'jin"] = {
283785,
},
["Spirito di Vol'jin"] = {
283791,
283797,
283902,
284773,
284774,
285366,
285368,
287950,
},
["Luce del Campione"] = {
283795,
},
["Evocazione: Righello"] = {
283796,
},
["Baine Zoccolo Sanguinario"] = {
283798,
},
["Ping Self - Explode"] = {
283800,
},
["Decrowned"] = {
283806,
},
["Radiazione del Corpo Nero"] = {
283809,
},
["Evocazione: Leeroy Jenkins"] = {
283814,
283815,
},
["[DNT] Catch-All Completion"] = {
283816,
},
["Visual Aura"] = {
283819,
283835,
},
["AzerMEK Prototype Out of Combat Spells"] = {
283823,
},
["Incarnazione Eroica: Prototipo di AzerMEK"] = {
283824,
},
["AzerMEK Prototype In Combat Spells"] = {
283825,
},
["Locomozione Sperimentale"] = {
283826,
},
["Risveglio Antico"] = {
283827,
},
["MEKdemolitore"] = {
283829,
},
["NanoMEK"] = {
283831,
},
["Nanocombustione"] = {
283837,
283838,
284762,
},
["Avvio Propulsori"] = {
283840,
},
["Reset Quest"] = {
283843,
},
["Lightning Dissolve Out"] = {
283844,
},
["Evocazione: Prigioniero dell'Alleanza"] = {
283847,
283848,
},
["General Trigger 1 to Dori'thur"] = {
283860,
},
["Cancel Maintain Summons"] = {
283861,
290071,
},
["Annichilimento Arboreo"] = {
283877,
288660,
},
["TRIVELLA ASSASSINA"] = {
283880,
},
["Evocazione: Meccatork"] = {
283885,
311853,
},
["Force Player Into Seat 3 (DNT)"] = {
283887,
283888,
},
["Cannone Vaporizzatore"] = {
283893,
},
["Interruzione Disincantamento"] = {
283896,
},
["Spirit of Vol'jin - Clean Up"] = {
283898,
},
["Xal Talk 01"] = {
283906,
},
["Richiamo di Xal"] = {
283908,
},
["Piano di Fuga di Rhan'ka"] = {
283910,
},
["Canto Infausto degli Scagliascura"] = {
283911,
},
["Potenziamento Fischietto del Maestro di Volo: Fronte di Guerra di Rivafosca"] = {
283919,
285261,
},
["Trasporto Ciotola"] = {
283920,
},
["Carica del Lanciere"] = {
283921,
},
["Xal Talk 02"] = {
283922,
},
["Xal Talk 03"] = {
283923,
},
["Xal Talk 04"] = {
283924,
},
["Xal Talk 05"] = {
283925,
},
["Xal Talk 06"] = {
283926,
},
["Summon Sef Iwen Escort (DNT)"] = {
283927,
},
["Difesa di Jaina Marefiero"] = {
283931,
},
["Giudizio: Rettitudine"] = {
283933,
},
["Benedizione Pura"] = {
283934,
283936,
},
["Benedizione Difesa"] = {
283940,
},
["Xal Talk 07"] = {
283943,
},
["Xal Talk 08"] = {
283944,
},
["Xal Talk 09"] = {
283945,
},
["Xal Talk 10"] = {
283946,
},
["Summon Exploding Magmite Dummy Spell"] = {
283954,
},
["Rilascio Sigillo"] = {
283955,
},
["Evocazione: Magmite Esplosivo"] = {
283956,
},
["Evocazione: Prigioniero dell'Orda"] = {
283963,
283964,
},
["Hold Disenchantable Item (DNT)"] = {
283967,
283968,
},
["Scenario Teleport"] = {
283975,
},
["Scommessa"] = {
283982,
},
["Cilindro Intriso di Sangue"] = {
283984,
},
["Triangolo d'Amore"] = {
283987,
291791,
},
["Debito Profondo"] = {
283989,
291793,
},
["Sire Sylysthrel"] = {
283990,
},
["Thrall"] = {
283991,
},
["Sacca Enorme di Anime"] = {
283993,
},
["Pergamena dell'Ombra"] = {
283994,
},
["Confessione Firmata"] = {
283995,
},
["Dissoluzione Talanji"] = {
283998,
},
["Miglior Offerente"] = {
284002,
},
["Re dei Lich"] = {
284003,
},
["Mostro d'Ombra Invisibile"] = {
284004,
},
["Spada Ingioiellata"] = {
284005,
},
["Panino di Frutti di Ibisco Smangiucchiato"] = {
284006,
},
["Fibre di Vestito Rosso"] = {
284007,
},
["Spia dell'Alleanza"] = {
284010,
},
["Annoiato"] = {
284012,
291800,
417892,
},
["Forma di Brutosauro"] = {
284013,
},
["Contraffazione"] = {
284014,
291801,
},
["Forma di Platisauro"] = {
284015,
},
["Fade to Black and Teleport"] = {
284016,
284019,
284450,
},
["Taccheggio"] = {
284017,
291802,
},
["Sputo dallo Zeppelin"] = {
284020,
},
["Boss della Fossa Buxdoggle"] = {
284022,
},
["Maestro dell'Ombra Skrizzik"] = {
284023,
},
["Libbiara Calcapiaga"] = {
284024,
},
["Non So"] = {
284026,
291807,
},
["Schieramento Scintillabot"] = {
284042,
284049,
287691,
288410,
},
["Lancio di Fuoco"] = {
284055,
284335,
},
["Play RTC: [TSW] Tyrande's Denial Credit"] = {
284056,
},
["Play RTC: [TSW] Tyrande's Denial"] = {
284057,
},
["Processo di Fuoco"] = {
284058,
},
["Ancient Drust Relic Visual (DNT)"] = {
284060,
},
["Passi nelle Ombre"] = {
284063,
},
["Radici della Natura"] = {
284071,
284109,
284110,
284122,
284123,
},
["Occultamento nel Barile"] = {
284080,
},
["Raggio di Rubino"] = {
284081,
284105,
284422,
},
["Raggio dell'AzerMEK"] = {
284082,
284127,
284128,
284133,
},
["Occultamento Esaurito"] = {
284085,
},
["Base Acquosa"] = {
284086,
},
["Difesa Riuscita"] = {
284089,
},
["Corruzione del Pozzo Solare"] = {
284090,
},
["Retaggio dei Troll Zandalari"] = {
284091,
294134,
},
["Send Event - Recruit Ignis"] = {
284092,
},
["Retaggio degli Umani di Kul Tiras"] = {
284093,
294135,
},
["Picchiata di Sicurezza"] = {
284095,
286123,
},
["Sguardo dei Loa"] = {
284098,
},
["Evocazione: Talanji"] = {
284104,
285363,
},
["Evocazione: Radici"] = {
284111,
},
["Conversazione: Comandante Mokor"] = {
284115,
},
["Conversazione: Guardia di Spade Sonji"] = {
284119,
},
["Ping Spell"] = {
284124,
},
["AzerMEK Beam Channeling"] = {
284129,
},
["Quest Credit: Bitterstone Quarry Captured"] = {
284130,
},
["Vagone"] = {
284132,
},
["Bottino dello Sfidante Sinistro"] = {
284134,
284136,
284137,
284138,
284139,
},
["Targeted by AzerMEK Beam"] = {
284140,
},
["Apertura Tesoro"] = {
284143,
},
["Propulsori Pesanti"] = {
284145,
},
["Evocazione: Ricordo Infranto"] = {
284150,
},
["Quest Credit: Gloomtide Strand Captured"] = {
284156,
},
["Fade Out + In (Until Canceled)"] = {
284160,
},
["Lampo Voltaico"] = {
284165,
284262,
284285,
287183,
287184,
288938,
288941,
288943,
288968,
},
["Genn Leaves War Room"] = {
284170,
},
["Scaricamento Ipercarica"] = {
284177,
},
["Esplosione Zeppelin"] = {
284178,
},
["Ping Kimbul"] = {
284181,
},
["Scossa!"] = {
284182,
295303,
366684,
391261,
456414,
1216805,
1294992,
1294995,
},
["Spazzata Scoraggiante"] = {
284185,
},
["Kill Credit: Roles Collect"] = {
284186,
},
["Rimozione Missioni"] = {
284187,
311763,
323458,
},
["Ratto di Sentina per un Giorno"] = {
284195,
},
["Stendardo dei Ratti di Sentina"] = {
284199,
284343,
459996,
},
["Sfasamento Temporale Instabile"] = {
284206,
},
["Bottino del Combattente Sinistro"] = {
284207,
284208,
284209,
284210,
284211,
},
["Passiva Generica Difensiva - Maglia - Cacciatore"] = {
284216,
},
["Dissolvenza in Nero e Teletrasporto"] = {
284222,
290451,
291608,
291660,
299934,
299938,
299941,
410216,
410409,
410422,
410425,
410428,
410431,
410434,
410437,
410441,
410443,
410446,
410449,
410452,
410455,
410458,
410461,
410464,
410467,
410470,
410473,
410476,
410479,
410482,
410485,
410488,
410491,
410494,
410524,
410975,
},
["Annullamento Colore Barra dell'Energia"] = {
284225,
284429,
290273,
290392,
290536,
292658,
299970,
301659,
301660,
301661,
321255,
341160,
360944,
388184,
},
["Aura Guardiana di Azala"] = {
284229,
},
["Aura Guardiana di Liam"] = {
284230,
},
["Gonk Event 01"] = {
284231,
},
["Gonk Event 02"] = {
284233,
},
["Gonk Event 03"] = {
284234,
},
["Arrampicata"] = {
284235,
365311,
388277,
417664,
417670,
431667,
435425,
440041,
1226763,
1293627,
1293642,
1293645,
1293648,
},
["Kill Credit: Wine Delivered"] = {
284237,
},
["Vino di Nomi"] = {
284238,
},
["Lancio di Cadavere"] = {
284241,
284242,
284246,
284247,
},
["Bicchiere di Vino"] = {
284243,
345895,
1264653,
},
["Opening Statements Conversation"] = {
284244,
291828,
},
["Accordo di Bwonsamdi"] = {
284245,
288186,
289422,
289424,
289918,
},
["Teleport LFG Dungeon"] = {
284249,
},
["[DNT] Capper RTC"] = {
284250,
284252,
289960,
289961,
292606,
292607,
293785,
293798,
294484,
},
["Evocazione: Brynja"] = {
284261,
284413,
286656,
},
["Reindirizzamento Magico"] = {
284264,
},
["Trasporto Piccolo Torga"] = {
284265,
},
["Cancel Summon Brynja"] = {
284272,
},
["Evocazione: Vorrik"] = {
284274,
},
["Contratto - VII Legione"] = {
284275,
284292,
284293,
284294,
},
["Vincolamento Anime"] = {
284276,
284280,
297020,
297021,
1231130,
},
["Contratto - Brigata dell'Onore"] = {
284277,
284295,
284296,
284297,
},
["Embody Hero Dummy Aura"] = {
284278,
},
["Conversazione: Benvenuto"] = {
284281,
},
["Evocazione: Secondo Famiglio"] = {
284284,
287972,
292140,
292142,
414256,
419167,
451888,
},
["On Ship A"] = {
284286,
},
["On Ship B"] = {
284287,
},
["Xal'atath, Lama dell'Impero Nero"] = {
284289,
},
["Evocazione: Sethraliss"] = {
284300,
},
["Sferzata di Tempesta"] = {
284302,
284305,
},
["Carica d'Ispirazione"] = {
284308,
286193,
287870,
460033,
},
["Frenesia dei Ratti di Sentina"] = {
284309,
},
["Nessun Danno da Caduta"] = {
284310,
},
["Etereità"] = {
284311,
},
["Cooking: Impossible Drop Flag When Stunned Trigger"] = {
284315,
},
["Raffica della Marea"] = {
284316,
},
["Rimozione Tempesta"] = {
284317,
},
["Bottino del Rivale Sinistro"] = {
284318,
284319,
284320,
284321,
284322,
},
["Bottino del Duellante Sinistro"] = {
284323,
284324,
284325,
284326,
284327,
},
["Bottino Élite Sinistro"] = {
284328,
},
["Heavy Ash + Embers"] = {
284331,
},
["Inspiring Charge - End"] = {
284336,
286203,
287875,
},
["Evocazione: Jani"] = {
284339,
},
["Purificazione Resti"] = {
284340,
},
["Occhi Rossi Luminosi"] = {
284344,
},
["Nessun Trascinamento"] = {
284348,
},
["Ordine a Brynja"] = {
284351,
286658,
286667,
},
["Rianimazione Guardaboschi Oscura"] = {
284353,
284386,
284387,
},
["Estrazione Murloc"] = {
284355,
284356,
},
["Parole di Akunda"] = {
284357,
284358,
289052,
289054,
289104,
289106,
289107,
289108,
289109,
289110,
289111,
289112,
289113,
289114,
289115,
289116,
289117,
289118,
289119,
289120,
289121,
289122,
289123,
289124,
289126,
299653,
},
["Tempesta del Mare"] = {
284360,
284361,
284362,
284365,
284367,
284369,
284370,
},
["Rianimazione Guardaboschi Oscuro"] = {
284364,
291133,
291135,
},
["Invisible Man Transform"] = {
284366,
},
["Invisible Man Transform Cancel"] = {
284368,
},
["Presenza della Morte"] = {
284376,
},
["Non Vivente"] = {
284377,
},
["Energizzazione di Bwonsamdi"] = {
284380,
},
["Night Warrior Skybox"] = {
284382,
290853,
},
["Tentazione del Mare"] = {
284383,
289160,
289178,
},
["Crescent Moon Skybox"] = {
284385,
291501,
},
["Canto Tentatore"] = {
284404,
284405,
284406,
284410,
284616,
286495,
286496,
},
["Disfatta del Mare"] = {
284407,
},
["Incantamento Nucleo Energetico Runico"] = {
284415,
},
["Terreno Rovente"] = {
284424,
328054,
328055,
328056,
424499,
425438,
425451,
},
["Folgore del Chi"] = {
284434,
},
["Evocazione: Globo Congelato"] = {
284435,
},
["Seal of Reckoning Generate Stack"] = {
284437,
},
["Barile in Fiamme"] = {
284442,
284759,
},
["Scena della Morte di Vol'jin"] = {
284444,
},
["Raccolta Anime"] = {
284447,
},
["Canto di Chi-Ji"] = {
284451,
284453,
286367,
286368,
286369,
286370,
},
["Teletrasporto: Loch Modan"] = {
284452,
},
["Regno della Morte"] = {
284455,
},
["Tre Cuori in Afflitto"] = {
284456,
},
["Elementi Scatenati"] = {
284463,
434271,
434272,
434276,
434282,
434287,
434290,
434297,
434305,
434306,
434307,
434308,
434309,
434331,
434332,
434333,
434334,
434335,
434336,
434342,
434343,
434344,
434345,
434346,
434347,
},
["Segnalatore"] = {
284464,
330889,
},
["Terra Scatenata"] = {
284465,
398883,
398941,
},
["Fuoco Scatenato"] = {
284467,
408094,
},
["Sigillo del Castigo"] = {
284469,
},
["Maleficio Mortale"] = {
284472,
},
["Giudizio: Regolamento dei Conti"] = {
284474,
},
["Vortice Spiritico"] = {
284475,
284478,
284479,
},
["Void Stone Combat Area End"] = {
284477,
},
["Liberazione Falciatore"] = {
284482,
},
["Gracchio"] = {
284483,
},
["Loa Wrath Controller (Mythic)"] = {
284484,
},
["Teletrasporto: Regno della Morte"] = {
284486,
},
["Scudo Verde"] = {
284487,
},
["Ondata del Castigo"] = {
284488,
},
["Trigger Krag'wa's Wrath"] = {
284490,
},
["Disattivazione Scudo Verde"] = {
284491,
},
["Trigger Bwonsamdi's Wrath"] = {
284492,
284690,
},
["Tossina Tachicardizzante"] = {
284493,
},
["Cancel Death Phase"] = {
284494,
},
["Apparizione Nugg/Jussho"] = {
284497,
},
["Mass Teleport Effect"] = {
284498,
},
["Cosmetic - Void Base"] = {
284499,
},
["Sputadardi"] = {
284501,
284502,
284503,
292691,
292692,
297952,
},
["Fine di Xal"] = {
284504,
},
["Protocollo di Riparazione"] = {
284507,
286309,
300171,
},
["Disattivazione Scudo Rosso"] = {
284509,
},
["8.1 Darkshore - Tyrande - H - \"Black Moon Rising\" - Lieutenant 2 - Ping"] = {
284510,
},
["8.1 Darkshore - Tyrande - H - \"Black Moon Rising\" - Lieutenant 1 - Ping"] = {
284515,
},
["Impulso Accelerato"] = {
284519,
1266845,
},
["8.1 Darkshore - Tyrande - H - \"Black Moon Rising\" - Lieutenant 3 - Ping"] = {
284520,
},
["Espulsione Spirito"] = {
284521,
},
["Woodland Poison Notify Caster"] = {
284523,
},
["End Multi-Sided Strike"] = {
284526,
},
["Diamante del Protettore Irremovibile"] = {
284527,
},
["Richiamo della Fede Cieca"] = {
284528,
},
["Scudo Viola"] = {
284532,
},
["Disattivazione Scudo Viola"] = {
284534,
},
["Evocazione: Fantasma del Castigo"] = {
284540,
},
["Evocazione: Fantasma della Rabbia"] = {
284542,
},
["Evocazione: Fantasma del Massacro"] = {
284543,
},
["Evocazione: Fantasma della Rovina"] = {
284544,
284545,
},
["Diamante Esaurito"] = {
284546,
},
["Barricata Solare"] = {
284547,
284548,
284552,
},
["8.1 Darkshore - Tyrande - H - \"Black Moon Rising\" - Lieutenant 1 - Ping for Last Question"] = {
284550,
},
["Scudo Giallo"] = {
284551,
},
["Disattivazione Scudo Giallo"] = {
284553,
},
["Scudo Blu"] = {
284555,
},
["Ametista del Re Ombra"] = {
284558,
},
["Disattivazione Scudo Blu"] = {
284560,
},
["8.1 Darkshore - Tyrande - H - \"Black Moon Rising\" - Lieutenant 2 - Ping for Last Question"] = {
284564,
},
["8.1 Darkshore - Tyrande - H - \"Black Moon Rising\" - Lieutenant 3 - Ping for Last Question"] = {
284566,
},
["Zaffiro del Vento a Favore"] = {
284567,
},
["Scudo Arancione"] = {
284570,
},
["Play Scene, Lightforged Support (DNT)"] = {
284571,
},
["Disattivazione Scudo Arancione"] = {
284572,
},
["Venti a Favore"] = {
284573,
},
["Per Anasterian!"] = {
284579,
},
["Trigger Aura"] = {
284580,
284581,
435417,
},
["Tiro d'Azerite Selvaggio"] = {
284589,
289994,
},
["Bombardamento d'Azerite"] = {
284590,
},
["Cessione di Potere"] = {
284598,
},
["Black-out"] = {
284602,
},
["Disincantamento Attento"] = {
284604,
},
["Black-out Conversation"] = {
284605,
},
["Ping Quest Complete (DNT)"] = {
284606,
},
["Rianimazione Spirito"] = {
284608,
},
["Rubino dell'Animus Concentrato"] = {
284611,
},
["Nativo del Regno della Morte"] = {
284613,
},
["Animus Concentrato"] = {
284614,
284624,
},
["Volo dalla Balconata"] = {
284615,
290410,
},
["Detriti Rumoreggianti"] = {
284623,
},
["Mano Libera"] = {
284626,
},
["Disincantamento Reliquia dei Drust"] = {
284627,
285279,
285506,
},
["Pugnale di Xal"] = {
284629,
},
["Piazzamento Tridente"] = {
284634,
},
["Piazzamento Corona"] = {
284635,
},
["Piazzamento Pietra"] = {
284636,
},
["Posizionamento Lancia Arpioni"] = {
284637,
},
["Fiamme di Al'ar"] = {
284638,
284639,
284640,
},
["Return with Bombs Credit"] = {
284641,
},
["Svuotamento Oceano"] = {
284642,
},
["Update Phases"] = {
284644,
296611,
308985,
308987,
368681,
370256,
},
["Topazio di Luce del Sole Brillante"] = {
284645,
},
["Pugnale Vuoto"] = {
284646,
},
["Evocazione: Al'ar"] = {
284648,
},
["Evocazione: Ash'alah"] = {
284649,
285209,
},
["Test Team Up 1"] = {
284651,
},
["Scontro Finale Aeronave"] = {
284652,
288147,
289607,
289889,
},
["Test Team Up 2"] = {
284653,
284654,
},
["Stand Aside Trigger"] = {
284659,
},
["COSMETIC - Bonfire W/ Smoke  (2.0, Low Performance) (DNT)"] = {
284660,
},
["Sigillo della Purificazione"] = {
284662,
284676,
286537,
290448,
290450,
},
["Incandescenza"] = {
284664,
385464,
385752,
385816,
456992,
},
["Summon Rideable Ship A Pterrordax"] = {
284665,
},
["Creazione Birra Scura Nanica"] = {
284667,
},
["Lampo delle Fenici"] = {
284669,
},
["Cancel Summon Wisp"] = {
284670,
},
["Balzo Meteorico"] = {
284686,
284688,
284691,
284715,
293439,
296039,
296047,
296049,
296051,
298307,
},
["Summon Rideable Ship B Pterrordax"] = {
284689,
},
["Random Explosions (DNT)"] = {
284692,
284693,
},
["Endless Tincture of Fractional Power (DNT)"] = {
284696,
},
["Surging Alchemist Stone (DNT)"] = {
284697,
},
["Stendardo dei Naga"] = {
284698,
},
["Forma di Pietra Potenziata"] = {
284699,
284913,
285650,
},
["Lancio Bombardamento"] = {
284714,
284717,
},
["Trappola con Ciocco di Legno Duro"] = {
284729,
},
["Crystal Aura"] = {
284731,
},
["Summon Lumberjack (DNT)"] = {
284732,
},
["Ascia Atroce"] = {
284740,
284781,
290955,
},
["Apparizione Ombra"] = {
284743,
284745,
},
["Inondazione Necrotica"] = {
284748,
284749,
284750,
285252,
},
["Apprendi Ricognizione di Battle for Azeroth"] = {
284751,
},
["Ultramagnetizzato"] = {
284753,
},
["Shade Small Spawn"] = {
284754,
},
["Cancel Personal Phase (DNT)"] = {
284757,
324428,
},
["Nanocombustion Notify Caster"] = {
284758,
},
["Maree Catastrofiche"] = {
284760,
288696,
},
["Potenziamento Mareale"] = {
284765,
286563,
288114,
},
["Aggro Convo"] = {
284771,
284777,
284778,
284779,
},
["Tempo di Recupero Convo"] = {
284775,
},
["Crackling Power Cosmetic Beam"] = {
284782,
},
["Spiriti Malinconici"] = {
284786,
},
["Altare delle Tempeste"] = {
284792,
},
["Tuono Ribollente"] = {
284793,
},
["Bagliore Tombale"] = {
284796,
},
["Cadenza dei Senzaossa"] = {
284797,
},
["Terribilmente Incandescente!"] = {
284798,
},
["Derek Proudmoore Revived (DNT)"] = {
284800,
},
["Aura Acuta"] = {
284802,
},
["Armatura Titanica Prototipo Ottimizzata a Strati"] = {
284811,
},
["Abbandono M.IM.MO.G."] = {
284813,
},
["Smeraldo delle Radici Terrigene"] = {
284814,
},
["Radici Terrigene"] = {
284817,
},
["Costruzione Lanciapiaga dei Reietti"] = {
284819,
},
["Death Convo"] = {
284821,
284822,
284823,
284824,
},
["Kills Player Convo 01"] = {
284825,
284827,
284832,
284834,
},
["Kills Player Convo 02"] = {
284826,
284828,
284833,
284835,
},
["Scorta di Sef Iwen"] = {
284829,
},
["Leaves Combat Convo"] = {
284836,
284838,
284839,
284841,
284845,
},
["Ability Callout Gift of Wind Convo 01"] = {
284847,
},
["Ability Callout Gift of Wind Convo 02"] = {
284848,
},
["Bombardamento del Morbo"] = {
284849,
284852,
284853,
284855,
284859,
284861,
284865,
284866,
285048,
285049,
288926,
},
["Ability Callout Gift of Wind Convo 03"] = {
284850,
},
["Tocco della Fine"] = {
284851,
295479,
},
["Ability Callout Lacerating Claws Convo 01"] = {
284854,
},
["Ability Callout Lacerating Claws Convo 02"] = {
284856,
},
["Ability Callout Lacerating Claws Convo 03"] = {
284857,
},
["Ability Callout Mark of Prey Convo 01"] = {
284862,
},
["Ability Callout Mark of Prey Convo 02"] = {
284863,
},
["Potenziamento Mareale Superiore"] = {
284864,
},
["Tidepriest Soul Visual"] = {
284867,
289247,
},
["Muro di Nebbia"] = {
284868,
1229233,
},
["Ability Callout Mark of Prey Convo 03"] = {
284869,
},
["Ability Callout Thundering Storm Convo 01"] = {
284870,
},
["Ability Callout Thundering Storm Convo 02"] = {
284872,
},
["Teleport To Jaina Fight"] = {
284876,
},
["Ability Callout Thundering Storm Convo 03"] = {
284878,
},
["Controllore Nave"] = {
284880,
},
["Opale della Rabbia Scatenata"] = {
284881,
},
["Siepe Autopotante"] = {
284885,
292332,
292333,
292985,
294954,
},
["Anello del Vuoto"] = {
284892,
},
["Sira Threat 1"] = {
284893,
},
["Sira Threat 2"] = {
284894,
},
["Sira Threat 3"] = {
284895,
},
["LLarry Rep Dude 1"] = {
284896,
},
["Sira's Glaive Swipe Visual"] = {
284899,
},
["Deep Horde - Rep Dude Reputation 1"] = {
284900,
},
["Avatar della Sofferenza"] = {
284901,
284902,
284909,
},
["Trasporto Metallo Antico"] = {
284908,
},
["Passo Meteoritico"] = {
284914,
284960,
},
["Nazjatar Rep Dude 1 - XP Bar"] = {
284916,
},
["Piaga di Rospi"] = {
284917,
284918,
284933,
285041,
291126,
291127,
291128,
291129,
291130,
},
["Reclamo Avamposto"] = {
284919,
284920,
284921,
284922,
284923,
284924,
284925,
284926,
284927,
284928,
284929,
284930,
284932,
},
["Translocation Pedestal Visual (Brackish Orb)"] = {
284931,
},
["Sofferenza di Massa"] = {
284935,
284936,
284939,
},
["Gemito di Bramosia"] = {
284941,
284942,
},
["Prigione della Custode"] = {
284946,
284947,
284948,
284949,
315383,
},
["Lama di Maiev"] = {
284951,
284952,
},
["Pappagallo Morto"] = {
284954,
},
["Trasporto Metallo Fuso"] = {
284955,
},
["Guida di Maiev"] = {
284956,
},
["Fine delle Sofferenze"] = {
284957,
},
["Abbandono Ombre"] = {
284962,
284963,
},
["Vol'jin Escorted"] = {
284964,
},
["Teletrasporto: Ascensore"] = {
284967,
},
["Kill Credit: Delaryn's Body Found"] = {
284969,
},
["Kill Credit: Level Up Training"] = {
284972,
285068,
},
["Nuovo Livello: Addestramento Completo"] = {
284974,
285067,
},
["Kill Credit: Training Skill - Normal Wildlife"] = {
284981,
},
["Blight Trigger"] = {
284985,
285011,
},
["Spostamento Laminaria in Posizione"] = {
284993,
},
["Polvere Zombificante"] = {
284994,
284995,
292269,
},
["LLarry Rep Dude 1 Is Near"] = {
284996,
},
["Pugni Avvolti d'Alghe"] = {
284997,
285378,
},
["Forgia!"] = {
284999,
285001,
},
["Avvolto d'Alghe"] = {
285000,
285002,
},
["Totem della Polvere Zombificante"] = {
285003,
},
["A Spasso tra i Ricordi"] = {
285004,
},
["Larry Rep Dude 1 - Interact Credit"] = {
285008,
},
["Veleno Melmoso di Rana"] = {
285010,
},
["Segnalazione Nathanos"] = {
285012,
285013,
},
["Doccia di Monete"] = {
285014,
285027,
285046,
405493,
405616,
405617,
},
["Cancel Signal Nathanos"] = {
285016,
},
["Collera del Profondo"] = {
285017,
285040,
285064,
285070,
285071,
285072,
288061,
288109,
288113,
288115,
},
["Larry Rep Dude 2 - Interact Credit"] = {
285033,
},
["Larry Rep Dude 2"] = {
285035,
},
["Larry Rep Dude 2 Is Near"] = {
285036,
},
["Tossina di Rospo"] = {
285044,
},
["Creazione Minerale di Argento della Tempesta Non Benedetto"] = {
285051,
},
["Silenzio, Mortale!"] = {
285057,
},
["Basito"] = {
285059,
},
["Dono di N'zoth"] = {
285061,
295689,
313334,
313609,
},
["Dono Regalato"] = {
285062,
},
["Nazjatar Rep Dude 2 - XP Bar"] = {
285065,
},
["10% Salute"] = {
285069,
386604,
},
["Pozzamarea Congelante"] = {
285075,
},
["Mantenimento Evocazione: Brann"] = {
285076,
},
["Brachette del Mare Profondo Potenziate"] = {
285077,
},
["Guanti del Mare Profondo Potenziati"] = {
285078,
},
["Stivali di Scaglianebbiosa Potenziati"] = {
285079,
},
["Gambiere Rinforzate di Scaglianebbiosa Potenziate"] = {
285080,
},
["Cinturone di Tempestacciaio Potenziato"] = {
285081,
},
["Gambali Foderati di Tempestacciaio Potenziati"] = {
285082,
},
["Stivali della Tempesta Potenziati"] = {
285083,
},
["Gambiere della Tempesta Potenziate"] = {
285084,
},
["Brachette del Mare Profondo Irrobustite"] = {
285085,
},
["Guanti del Mare Profondo Irrobustiti"] = {
285086,
},
["Stivali di Scaglianebbiosa Irrobustiti"] = {
285087,
},
["Gambiere Rinforzate di Scaglianebbiosa Irrobustite"] = {
285088,
},
["Cinturone di Tempestacciaio Irrobustito"] = {
285089,
},
["Gambali Foderati di Tempestacciaio Irrobustiti"] = {
285090,
},
["Stivali della Tempesta Irrobustiti"] = {
285091,
},
["Gambiere della Tempesta Irrobustite"] = {
285092,
},
["Brachette del Mare Profondo Temprate"] = {
285093,
},
["Guanti del Mare Profondo Temprati"] = {
285094,
},
["Stivali di Scaglianebbiosa Temprati"] = {
285095,
},
["Gambiere Rinforzate di Scaglianebbiosa Temprate"] = {
285096,
},
["Cinturone di Tempestacciaio Temprato"] = {
285097,
},
["Gambali Foderati di Tempestacciaio Temprati"] = {
285098,
},
["Stivali della Tempesta Temprati"] = {
285099,
},
["Gambiere della Tempesta Temprate"] = {
285100,
},
["Ondata di Mare"] = {
285118,
285125,
287900,
288258,
290692,
290693,
290694,
},
["Azzeramento Oscurità Inchiostrata"] = {
285137,
},
["Afflizione Instabile - Contagio"] = {
285149,
},
["Pinna Nemica"] = {
285150,
285152,
285153,
},
["Sala del Consiglio"] = {
285159,
},
["Roccaforte"] = {
285160,
},
["Bastione"] = {
285161,
},
["Tidal Empowerment Dummy"] = {
285164,
285174,
},
["Objective Complete - Incursions"] = {
285170,
},
["Squarcio dell'Oblio"] = {
285180,
285185,
285210,
285214,
285225,
285226,
},
["Ping Sira"] = {
285188,
286729,
},
["Sega Circolare Staccabile"] = {
285191,
},
["Rinsecchimento Letale"] = {
285195,
289926,
},
["Lancio Rovi Ghermitori"] = {
285198,
285218,
285219,
285220,
285870,
286148,
286149,
286172,
286571,
289329,
},
["Posamine"] = {
285199,
},
["Detonazione Fucile"] = {
285204,
290083,
},
["Vigore di un Capoclan"] = {
285208,
285216,
},
["Evocazione: Lyana"] = {
285211,
285238,
285262,
285337,
285338,
285935,
285936,
},
["Utilizzo Ash'alah"] = {
285217,
},
["Anima Raccolta"] = {
285222,
},
["Kill Credit: Training Skill - Large Wildlife"] = {
285235,
},
["Cleansing"] = {
285240,
},
["Contusione Separante"] = {
285250,
407125,
1291468,
},
["Evocazione: Elementale della Marea"] = {
285257,
},
["Possesso Testa di Orco"] = {
285260,
},
["Kill Credit: Training Skill - Normal Naga"] = {
285263,
},
["Kill Credit: Training Skill - Large  Naga"] = {
285264,
},
["Kill Credit: Training Skill - Normal Ghost"] = {
285265,
},
["Clean me!"] = {
285273,
},
["Dono Rimosso"] = {
285278,
297664,
},
["Ondate Roventi"] = {
285280,
285281,
},
["Throw Orc Head"] = {
285282,
},
["Zaino da Fuga di Gallywix"] = {
285283,
285284,
285286,
285287,
285288,
285289,
},
["Spawn Orc Head"] = {
285291,
},
["Maree Congelate"] = {
285292,
285302,
285305,
},
["Attivazione G.P.G."] = {
285293,
285294,
285312,
285313,
285314,
286180,
286181,
286182,
286183,
286184,
286185,
},
["Illuminare la Via"] = {
285295,
285486,
285937,
452895,
452903,
452905,
460269,
},
["Ready to Use the Lantern"] = {
285296,
},
["Dov'è Caduto"] = {
285298,
},
["Confronto con Bwonsamdi"] = {
285300,
},
["Embassy Credit"] = {
285303,
285317,
},
["Order Army (DNT)"] = {
285304,
288863,
289217,
},
["Order Fleet (DNT)"] = {
285306,
},
["Launch Next Quest"] = {
285308,
},
["Esercito di Rakera"] = {
285309,
},
["Manto dei Sussurri"] = {
285310,
292590,
292594,
},
["Cancel G.P.G. Aura"] = {
285315,
285316,
},
["Tempesta Folgorante"] = {
285319,
285321,
285322,
},
["Order Flyers (DNT)"] = {
285320,
},
["Esumazione Resti"] = {
285327,
},
["Kali - Test Channel"] = {
285328,
},
["Rigenerazione Innaturale"] = {
285333,
},
["Volatili degli Zandalari"] = {
285336,
},
["Nebbia Misteriosa"] = {
285341,
},
["Scia d'Energizzazione"] = {
285342,
285348,
},
["Pozione Umanizzante"] = {
285343,
285429,
287431,
290426,
290429,
290685,
},
["Occhi Esasperanti di N'zoth"] = {
285345,
285932,
285951,
286110,
295737,
},
["Piaga di Fuoco"] = {
285346,
285347,
285349,
285355,
290212,
},
["Lamento della Tempesta"] = {
285350,
285426,
287144,
},
["Play RTC: [TNW] Tyrande's Darkening Event"] = {
285352,
},
["Play RTC: [TNW] Tyrande's Darkening"] = {
285354,
291099,
},
["Fanatico delle Camicie"] = {
285357,
},
["Aiuto di Talanji"] = {
285358,
},
["Sguardo Penetrante di N'zoth"] = {
285359,
285367,
},
["Culmine della Dama Bianca"] = {
285360,
},
["Pietra del Ritorno dell'Anziano della Luna"] = {
285362,
},
["Talanji e Baine"] = {
285364,
287935,
},
["Summon Talanji Ride (DNT)"] = {
285365,
288354,
288668,
},
["Sbiancamento"] = {
285369,
},
["Electric Wake Freezing Tidepool Absorb Visual"] = {
285371,
},
["Occhi di N'zoth"] = {
285376,
},
["Mina da B.4.T.T.4.G.L.1.4."] = {
285377,
1215039,
1215072,
1216431,
1216432,
1216433,
},
["Ira Primordiale"] = {
285381,
468881,
},
["Avvolgimento d'Alga"] = {
285382,
},
["Congedo Baine e Talanji"] = {
285387,
},
["Getti degli Sfiati"] = {
285388,
285468,
318587,
1216282,
1216286,
1216397,
1216402,
},
["Rimozione Baine e Talanji"] = {
285389,
},
["Campo Elettromagnetico"] = {
285391,
285888,
291142,
291143,
291144,
291145,
303430,
303433,
303436,
},
["Confronto con le Val'kyr"] = {
285392,
285395,
},
["Rimozione Vol'jin"] = {
285396,
},
["Vincolo del Vudù"] = {
285397,
285401,
},
["Oblivion Sphere Exploit Stop"] = {
285398,
285399,
},
["Energized Remnant Visual"] = {
285419,
},
["Portale della Morte di Bwonsamdi"] = {
285421,
285422,
285439,
285480,
},
["Pietra del Ritorno Amorosa di Stupìdo"] = {
285424,
},
["Evocazione: Resti Energizzati"] = {
285425,
},
["Fuoco dalla Nebbia"] = {
285428,
},
["Monaco Modalità Eroica"] = {
285430,
},
["Cannone delle Fiamme \"Nascosto\""] = {
285437,
285440,
285443,
294977,
},
["Luce Stellare Pietrificante"] = {
285441,
285442,
},
["Dono di N'zoth: Oscurità"] = {
285446,
285453,
285457,
285461,
285462,
285465,
285467,
},
["Scom-BOMB-bussolatore"] = {
285454,
285460,
},
["Scossa Tonante"] = {
285469,
285470,
},
["Flusso Congelato"] = {
285471,
285472,
},
["Lanciacamicie"] = {
285473,
285474,
},
["Impeto di Kaja'mite"] = {
285475,
285476,
},
["Scossa Innervante"] = {
285478,
},
["Ferocia degli Skrog"] = {
285482,
285483,
},
["Pronto a Usare la Lanterna"] = {
285487,
285938,
},
["Vigore degli Zannanera"] = {
285489,
285490,
},
["Confronto con il Re dei Lich"] = {
285491,
285492,
287930,
},
["Lancio Missione Successiva"] = {
285493,
286592,
287178,
},
["Toccato dalla Luna"] = {
285495,
285496,
},
["Orgoglio dei Gurubashi"] = {
285499,
285500,
},
["Focusing Ruby Visual"] = {
285502,
},
["Arcane Amethyst Visual"] = {
285505,
},
["Barile di Munizioni"] = {
285507,
285508,
285566,
292899,
292900,
},
["Guinzaglio dell'Abominio"] = {
285510,
},
["Posizionamento Balista"] = {
285511,
},
["\"Dead of Night\" Begin"] = {
285517,
},
["\"The Dead of Night\" Text Cooldown"] = {
285518,
},
["Parte Anteriore del Costume da Drago Blu"] = {
285519,
},
["Parte Anteriore del Costume da Drago Verde"] = {
285520,
},
["Corpo del Costume da Drago Blu"] = {
285521,
},
["Corpo del Costume da Drago Verde"] = {
285522,
},
["Parte Posteriore del Costume da Drago Blu"] = {
285523,
},
["Parte Posteriore del Costume da Drago Verde"] = {
285524,
},
["Runa Vantus: Campionessa della Luce"] = {
285535,
285553,
},
["Runa Vantus - Grong"] = {
285536,
285554,
},
["Runa Vantus - Maestri Giadafulgida"] = {
285537,
285555,
289195,
289196,
},
["Runa Vantus - Opulenza"] = {
285538,
285556,
},
["Runa Vantus: Conclave dei Prescelti"] = {
285539,
285557,
},
["Runa Vantus: Re Rastakhan"] = {
285540,
285558,
},
["Runa Vantus: Gran Meccanista Meccatork"] = {
285541,
285559,
},
["Runa Vantus: Blocco Navale Frangitempeste"] = {
285542,
285560,
},
["Runa Vantus: Dama Jaina Marefiero"] = {
285543,
285561,
},
["Terrore Ignoto"] = {
285562,
285713,
},
["Initial talk at Rastakhan's body (DNT)"] = {
285563,
},
["Bile Corrosiva"] = {
285565,
388349,
460976,
470612,
1292185,
},
["Leproratto"] = {
285568,
286187,
},
["Postbruciatore"] = {
285569,
},
["Tiro Rinsecchente"] = {
285570,
285866,
},
["Inizio \"La notte dei vivi morenti\""] = {
285571,
},
["Dardo della Tomba"] = {
285572,
288693,
},
["Contorna Nemici"] = {
285573,
285574,
},
["Calcio della Botta Nascente"] = {
285579,
},
["Teletrasporto: Tesoreria degli Zandalari"] = {
285580,
},
["Scudo del Maschio Vargul"] = {
285589,
},
["Sigillo di Bwonsamdi"] = {
285590,
285592,
286664,
286669,
286671,
286695,
291156,
},
["Runa Vantus - Battaglia di Dazar'alor"] = {
285591,
285639,
285640,
285641,
},
["Furtività Trappola Fantasma"] = {
285593,
},
["Risveglio Oscuro"] = {
285599,
285807,
286784,
453271,
},
["Invis Self"] = {
285601,
},
["Legame Ombroso"] = {
285603,
285604,
285605,
285618,
285635,
285636,
286493,
286494,
286517,
},
["Radici Divoranti"] = {
285613,
286416,
286499,
286776,
},
["Ingrossato"] = {
285622,
285841,
285999,
286179,
286230,
287425,
287430,
307391,
309455,
314785,
},
["Rituale delle Val'kyr"] = {
285625,
},
["Rituale di Difesa delle Val'kyr"] = {
285626,
285627,
},
["Rimozione Rituale delle Val'kyr"] = {
285633,
},
["Dono di N'zoth: Isteria"] = {
285638,
285642,
},
["Strillo di Battaglia"] = {
285643,
},
["Maschera Tiki Incantata"] = {
285644,
},
["Spiriti di Xuen"] = {
285645,
285647,
286497,
287015,
287016,
},
["Cancel Auras Clean Up"] = {
285648,
291585,
},
["Tormento Insaziabile"] = {
285652,
295609,
},
["Consumo degli Indegni"] = {
285653,
285676,
},
["Disseppellimento"] = {
285655,
286242,
286244,
286245,
},
["Azzeramento Minaccia dell'Altra Barca"] = {
285656,
},
["Nucleo dello Scimmiottizzatore"] = {
285658,
285659,
285661,
},
["Scarica del Nucleo dello Scimmiottizzatore"] = {
285660,
},
["Kill Credit: Val'kyr Ritual Defended"] = {
285664,
},
["Lama da Potatura"] = {
285673,
},
["Quizla Sitting On Post (Goblin Female)"] = {
285675,
},
["Oscurità Epurativa"] = {
285677,
},
["Squaletto della Baia delle Daghe"] = {
285678,
},
["Riscaldamento!"] = {
285682,
},
["Calcio dello Squalo"] = {
285684,
},
["Dono di N'zoth: Pazzia"] = {
285685,
},
["Acido Esplosivo"] = {
285691,
},
["Periodic Energy Check"] = {
285692,
},
["Matrice d'Invisibilità Statica"] = {
285693,
285731,
},
["Incantesimi del Bombardiere d'Acido"] = {
285695,
},
["Ancient Drust Ash Visual (DNT)"] = {
285698,
},
["[DNT] Cosmetic Bruto Passengers"] = {
285705,
},
["Esca di Aringhe Rosse"] = {
285706,
285895,
},
["AI Buff Watcher"] = {
285707,
},
["[DNT] Crowd Scene"] = {
285710,
},
["Translocation Pedestal Visual (Arcane Orb)"] = {
285714,
},
["Cancel Acid Bomber Spells"] = {
285715,
},
["Grain Sack Visual"] = {
285723,
},
["Frammento di Vesara"] = {
285724,
285729,
285730,
287498,
},
["Cosmetic - Lava Geyser"] = {
285733,
},
["Cosmetic - Lava Bubble"] = {
285735,
},
["Eclisse Rovente"] = {
285738,
285812,
},
["Attivazione Piedistallo"] = {
285744,
},
["\"Dark Ranger Round-up\" Text Cooldown"] = {
285746,
},
["Shift Phase"] = {
285747,
287024,
287056,
292143,
309818,
350756,
417553,
},
["Congedo di Talanji"] = {
285749,
},
["Fire Ship to Ship Cannons Checker"] = {
285751,
},
["Play IGC: [TOD] Terror of Darkshore"] = {
285752,
286006,
},
["Fuga da Tol Dagor"] = {
285755,
},
["Stallo"] = {
285758,
},
["Lama della Custode"] = {
285765,
285766,
285791,
285794,
287048,
},
["8.0 Raid - Uldir - Reorigination Array - Boss Killed Credit"] = {
285767,
},
["Avviso: Rilascio Sigillo (Castigo) - Frida"] = {
285768,
},
["Avviso: Rilascio Sigillo (Regolamento di Conti) - Frida"] = {
285769,
},
["Avviso: Fede Accecante"] = {
285771,
},
["Evocazione: Usha Strappaocchi"] = {
285772,
285778,
},
["Conversation: Megs and Morton's Plan"] = {
285781,
},
["Trasformazione in Membro dei Marefiero"] = {
285783,
285796,
286083,
},
["Individuatore Goblin"] = {
285784,
},
["Rilevamento Squadra Gob"] = {
285786,
285787,
285788,
285789,
},
["Ordini d'Attacco"] = {
285790,
},
["Controllo di Velocità dell'Acqua"] = {
285797,
},
["Avatar Assassino"] = {
285798,
},
["Bandiera del Bersaglio"] = {
285800,
285801,
286098,
286099,
},
["Marker Flag Ping"] = {
285802,
},
["Estrattore d'Azerite"] = {
285806,
285848,
},
["Poker di Goblin"] = {
285809,
285824,
},
["Schieramento Estrattore"] = {
285811,
285850,
},
["Richiamo del Guardiano Imperituro"] = {
285820,
286165,
},
["Phase"] = {
285821,
},
["Real Big Power: Cosmetic Phase"] = {
285830,
},
["Estrazione Azerite"] = {
285836,
285837,
285854,
285856,
},
["Morale del Capo"] = {
285838,
},
["Tarantola di Crestarossa"] = {
285843,
},
["Inizio Salto"] = {
285845,
},
["Guardie Vicine"] = {
285847,
285849,
285851,
285852,
285872,
},
["Calcio Debilitante"] = {
285855,
286486,
},
["Calcio Alto"] = {
285857,
},
["Piazzamento Xal'atath"] = {
285862,
},
["Grotta di Grong"] = {
285863,
},
["Utilizzo M.IM.MO.LO."] = {
285864,
285865,
285914,
288468,
288471,
288476,
288583,
288584,
288585,
288586,
288591,
},
["Maiev's Melee Range"] = {
285869,
},
["Grong è Vicino"] = {
285876,
},
["Disfatta Mentale"] = {
285878,
285879,
286706,
286708,
287931,
},
["Potenziamento Avamposto"] = {
285881,
285962,
286355,
286412,
286668,
286756,
},
["Credit - Soul Absorbed"] = {
285886,
},
["Soul Energy Big Fill"] = {
285887,
},
["Nutrimento Xal'atath"] = {
285896,
},
["Runa Vantus - Cabala Occulta"] = {
285897,
285900,
},
["Runa Vantus - Araldo del Vuoto Uu'nat"] = {
285898,
285901,
},
["Hide Boat Ride NPCs"] = {
285899,
},
["Runa Vantus - Crogiolo delle Tempeste"] = {
285902,
285925,
285926,
285927,
},
["Teleport Pad"] = {
285905,
},
["[DNT] Ping"] = {
285906,
285908,
299183,
305775,
368423,
368561,
368562,
368873,
369027,
369315,
369430,
369464,
396946,
396947,
396949,
396950,
396951,
396952,
396953,
396955,
396956,
412039,
418511,
419080,
420352,
421477,
423553,
424971,
428989,
434746,
435212,
435463,
435542,
441719,
441787,
442203,
443647,
445953,
445954,
445956,
456615,
456917,
457350,
457647,
457649,
459661,
459862,
463757,
467845,
467846,
467847,
468505,
468533,
469581,
1214365,
1214366,
1214942,
1221924,
1222885,
1225659,
1227021,
1227067,
1237914,
1238927,
1250911,
1254045,
1254068,
1254069,
1254091,
1256538,
1256539,
1256797,
1258859,
1260238,
1266334,
1266672,
1279702,
1300522,
1300700,
1300726,
1302389,
1306078,
},
["Benedizione della Guerriera della Notte"] = {
285907,
290834,
},
["Blight Visual"] = {
285909,
},
["Kill Credit + Teleport"] = {
285912,
},
["Telaamon Duel"] = {
285913,
},
["Postura Stanca"] = {
285920,
285922,
},
["Palla Curva Alta"] = {
285921,
},
["Water Channel Omni"] = {
285934,
},
["Venti Acceleranti"] = {
285945,
},
["Air Channel Omni"] = {
285946,
},
["Soul Missile (DNT)"] = {
285947,
},
["Fire Channel Omni"] = {
285952,
288781,
},
["Bandiera di Segnalazione"] = {
285955,
},
["Segnale di Provocazione"] = {
285956,
},
["Horde Crate Visual"] = {
285957,
},
["Sapore Fiero"] = {
285958,
285959,
290186,
},
["Evocazione: Grong"] = {
285960,
287170,
},
["Vitalità Rinfrescante"] = {
285966,
},
["Dust Cloud Impact (Massive)"] = {
285967,
},
["WIP Trap Announce"] = {
285969,
},
["Esercito Zandalari"] = {
285970,
},
["Corteccia Frantumata"] = {
285971,
},
["Apparizione Cannone Demolitore"] = {
285972,
},
["Dono dei Loa"] = {
285974,
290263,
290264,
},
["Earth Channel Omni"] = {
285977,
},
["Kill Credit: Hopper Phase Survived"] = {
285983,
},
["Shared - Arena - On Match End - Both Teams"] = {
285984,
},
["Shared - Arena - On Match End - Winning Team"] = {
285985,
},
["Shared - Arena - On Match End - Losing Team"] = {
285986,
},
["Worship Cosmetic"] = {
285987,
285988,
},
["Grong"] = {
285990,
286216,
286365,
},
["Finish Ride (DNT)"] = {
285991,
},
["Exit (DNT)"] = {
285992,
},
["Spiriti dell'Oro"] = {
285995,
},
["Outpost Upgrade: Zul'jan Ruins"] = {
286005,
},
["Colpiscimi!"] = {
286023,
286553,
287398,
287406,
290477,
295586,
296337,
},
["Canalizzazione d'Oro"] = {
286026,
},
["Stun Bot Self Destruct Timer"] = {
286030,
286034,
},
["Pietra del Ritorno del Vero Gentiluovo"] = {
286031,
},
["Oro Esplosivo"] = {
286033,
286035,
286038,
286039,
},
["WIP Dire Bat Escape Emote"] = {
286036,
},
["Scarica d'Oro"] = {
286040,
},
["Stun Bot High Energy Warning Visual"] = {
286041,
},
["Sanguinated Feast Bunny Cosmetic"] = {
286049,
},
["Banchetto Insanguinato"] = {
286050,
287108,
287110,
287112,
},
["Dolorosa Quantità di Danni"] = {
286059,
},
["Discorso"] = {
286065,
286140,
286247,
286249,
286250,
308215,
},
["Mai Più Marefiero"] = {
286078,
286151,
},
["Collegamento di Scoppiamana: Gnomeregan"] = {
286079,
},
["Ingresso a Tol Dagor"] = {
286080,
},
["WIP Stand and Defend Emote"] = {
286088,
},
["Teleport Players"] = {
286090,
286114,
297567,
},
["Evocazione: Umbric"] = {
286093,
},
["Summon Kelsey in Tank"] = {
286095,
286097,
},
["Summon Umbric"] = {
286096,
},
["Talk to Warden"] = {
286100,
},
["Marker Reached"] = {
286101,
},
["In attesa"] = {
286102,
},
["Summons Dismount (DNT)"] = {
286112,
},
["Quest Credit: Lornesta Mine Captured"] = {
286113,
288234,
},
["Conversation: Reach the Marker"] = {
286115,
},
["Orange Visual"] = {
286116,
},
["Conversation: Test Intelligence"] = {
286118,
},
["Epurazione d'Ombra"] = {
286119,
},
["Ombre Replicanti"] = {
286121,
286130,
286131,
286175,
382506,
},
["Conversation: Test Strength"] = {
286128,
},
["Fine della Barriera"] = {
286132,
},
["Barrier Spawn Spell"] = {
286133,
286137,
287759,
},
["Tiro Bonus del Campo di Battaglia"] = {
286134,
},
["Trasformabile"] = {
286136,
290258,
},
["Aggiornamento Abilità"] = {
286141,
},
["Tocco di N'zoth"] = {
286146,
},
["Scintille Visibili"] = {
286150,
},
["Chiave ad Arco Arancione"] = {
286152,
},
["Conversation: Testing Complete"] = {
286155,
},
["Piattaforma di Teletrasporto"] = {
286160,
286162,
286200,
397264,
1213592,
1213609,
},
["Holding Treasure Sack + Pirate Flag (Kul Tiran Skinny Male)"] = {
286173,
},
["Stendardo dei Filibustieri Solcanebbia"] = {
286177,
},
["Calibrazione"] = {
286178,
440722,
440726,
440727,
458102,
460961,
1232058,
1232059,
1232060,
},
["Gallina Viola"] = {
286192,
},
["Megastordimento"] = {
286194,
},
["Purple Visual"] = {
286195,
},
["Frenesia dei Solcanebbia"] = {
286196,
},
["Aura dello Stendardo"] = {
286197,
},
["Use GPG Target Mirror Image"] = {
286198,
286205,
286238,
286240,
},
["Use GPG 1 Target Mirror Image"] = {
286199,
286239,
286243,
},
["Use GPG Target Visual"] = {
286201,
286237,
286241,
},
["Spirito Fluttuante"] = {
286202,
},
["Green Visual"] = {
286214,
},
["Molla Verde"] = {
286215,
},
["Yellow Visual"] = {
286217,
},
["Vite Gialla"] = {
286219,
},
["Ingrossamento"] = {
286220,
286228,
286248,
286559,
1307087,
1307092,
},
["Blue Visual"] = {
286223,
},
["Utilizzo Carovana"] = {
286224,
},
["Ingranaggio Blu"] = {
286226,
},
["Decreto della Luce"] = {
286229,
286231,
286232,
395605,
},
["Ghost Trap Activated (DNT)"] = {
286236,
},
["Conversation: Marker Reached"] = {
286246,
},
["Attesa: Azione Sconsigliata"] = {
286251,
},
["Conversation: Not Recommended"] = {
286252,
},
["Conversation: Noted"] = {
286253,
},
["Attesa: Nota Registrata"] = {
286254,
},
["Teletrasporto: Santuario di Sef Iwen"] = {
286255,
},
["Filibustiere Solcanebbia per un Giorno"] = {
286257,
},
["Evocazione: Filibustiere Solcanebbia"] = {
286258,
},
["Shield Generator Spawn Visual"] = {
286259,
},
["Lantern Target Visual Mirror Image"] = {
286261,
286264,
286286,
},
["Lantern Target Visual"] = {
286265,
286266,
286287,
286288,
},
["Capitano Cracker"] = {
286268,
},
["Conversation: He's Big!"] = {
286273,
},
["Mantella Consumata"] = {
286277,
},
["Radicamento"] = {
286278,
},
["Raffica dei Solcanebbia"] = {
286280,
},
["Gravemente Danneggiato"] = {
286289,
},
["Misuratore Salute del Guardiano"] = {
286291,
},
["AI Cast - Cannon Barrage"] = {
286293,
},
["Colpo Convincente"] = {
286305,
},
["Partenza di Sylvanas"] = {
286308,
},
["Summon Mole Machine 01"] = {
286311,
},
["Summon Mole Machine 02"] = {
286312,
},
["Guida Bombardiere Prototipo"] = {
286323,
},
["Evocazione: Guardia del Fuoco"] = {
286325,
286359,
},
["Pietra del Ritorno del Mangiatore di Fuoco"] = {
286331,
},
["Cannonieri di Segnalazione"] = {
286332,
},
["Salvaguardia del Gladiatore"] = {
286341,
286342,
288756,
293809,
},
["Maledizione del Gladiatore"] = {
286348,
286349,
294127,
302144,
305105,
305106,
305108,
305109,
305249,
305251,
305252,
358259,
360090,
363715,
},
["Attesa: Adesso Basta"] = {
286352,
},
["Pietra del Ritorno del Festaiolo della Festa della Birra"] = {
286353,
},
["Richiamo dal Vuoto"] = {
286371,
287124,
},
["Approdo"] = {
286372,
},
["Brivido della Morte"] = {
286373,
450331,
454371,
454379,
1252813,
1252816,
},
["Scroll Visual"] = {
286376,
},
["Picchiata con Lancia"] = {
286377,
286386,
286389,
286391,
},
["Sformato di Miele"] = {
286381,
},
["Potenza Empirea"] = {
286390,
286392,
286393,
326732,
326733,
},
["Evocazione: Mietitore"] = {
286398,
},
["Rovi Ghermitori"] = {
286404,
},
["Posseduto dal Mietitore"] = {
286406,
},
["Jaina 70% di Salute"] = {
286411,
287968,
},
["Ping Mortaio"] = {
286413,
},
["Squadra d'Assalto di Tribordo"] = {
286421,
},
["Driver Visual"] = {
286422,
},
["Dispersione dello Spirito"] = {
286430,
},
["Nucleo Necrotico"] = {
286431,
286433,
286434,
},
["Scarica del Nucleo Necrotico"] = {
286435,
},
["Tempesta di Giada Turbinante"] = {
286436,
286439,
},
["Portale Interdimensionale per Mascotte"] = {
286438,
},
["Oceano"] = {
286442,
286444,
},
["Chiamata della Natura"] = {
286445,
},
["Combo Necrotica"] = {
286450,
289568,
},
["Retroazione: Oceano"] = {
286457,
},
["Retroazione: Tempesta"] = {
286458,
},
["Retroazione: Vuoto"] = {
286459,
},
["Conversation: Abort!"] = {
286460,
},
["Energizzazione Robot"] = {
286462,
286463,
286720,
286722,
},
["Piazzamento Generatori dello Scudo"] = {
286465,
},
["Apparizione Squadra d'Assalto a Tribordo"] = {
286470,
},
["Meccanantola"] = {
286472,
286478,
286514,
},
["Assalto Energizzato"] = {
286473,
},
["Piumotto"] = {
286474,
302954,
},
["Folgore Anti-Manomissione"] = {
286480,
286516,
},
["Cucciolo di Sauro del Tuono"] = {
286482,
},
["Figlio di Pa'ku"] = {
286483,
},
["Prole di Krag'wa"] = {
286484,
},
["Conversation: Enough for Now"] = {
286485,
},
["Spiriti Armoniosi"] = {
286487,
286488,
},
["Fiammata Insidiosa"] = {
286501,
},
["Evocazione: Colpo di Cannone"] = {
286506,
},
["Raffica d'Ascia Atroce"] = {
286509,
},
["Missione Accettata"] = {
286515,
},
["Teletrasporto: Meccatork"] = {
286519,
},
["Fase Assassinio del Forte Daelin"] = {
286522,
},
["Colpi di Cannone"] = {
286527,
442347,
},
["Check if quests accepted (DNT)"] = {
286530,
286933,
305995,
306109,
325586,
},
["Servizi Segreti"] = {
286533,
},
["Conversation: My Choice"] = {
286535,
},
["Evocazione: Ancella Nera della Birra"] = {
286542,
286555,
},
["Evocazione: Anima del Sacerdote delle Maree"] = {
286544,
},
["Evocazione: Anima della Sacerdotessa delle Maree"] = {
286545,
},
["Morso Tagliente"] = {
286546,
},
["Trasmutazione: Erbe in Ancore"] = {
286547,
},
["Manto Mareale"] = {
286558,
},
["Zefiro di Talanji"] = {
286564,
286566,
},
["Ombre del Disfacimento"] = {
286567,
},
["Esilio di Talanji"] = {
286568,
},
["Musica dell'Orda della Forra dei Cantaguerra"] = {
286572,
},
["Niente di Personale"] = {
286573,
286579,
286581,
289467,
},
["Scarafaggio Meccanico"] = {
286574,
},
["Musica dell'Alleanza della Forra dei Cantaguerra"] = {
286575,
},
["Ratto Contaminato"] = {
286576,
},
["Evocazione: Ancella della Birra"] = {
286577,
},
["Scepter Swapped Credit"] = {
286578,
},
["Allarm-o-Cane"] = {
286582,
},
["Corsa per la Vita!"] = {
286583,
},
["Preparazione Musica"] = {
286584,
},
["Danza di Chi-Ji"] = {
286585,
286586,
286587,
325201,
325202,
438439,
438443,
},
["Punto d'Ancoraggio"] = {
286593,
},
["Zuldazar Attack (DNT)"] = {
286594,
},
["Carica di Gigavolt"] = {
286597,
286646,
287757,
},
["AI Cast - Gyrocopter Bomb"] = {
286598,
},
["Piloti di Girocotteri di Segnalazione"] = {
286599,
},
["Hide Rakera (DNT)"] = {
286600,
288673,
},
["Hide Talanji (DNT)"] = {
286601,
},
["Hide Rokhan (DNT)"] = {
286602,
288670,
},
["Grappling Hook Rope Effect"] = {
286604,
286620,
},
["Ondata Torrenziale"] = {
286606,
286618,
286619,
286626,
286627,
286629,
286633,
287571,
},
["Trigger Raal"] = {
286611,
},
["Mole Machine Cosmetics"] = {
286614,
},
["Ride Raal's Pterrordax (DNT)"] = {
286628,
286632,
},
["Diluizione Insanguinata"] = {
286630,
},
["Ricostruzione Insanguinata"] = {
286631,
},
["Canalizzazione Portale di Exodar"] = {
286636,
},
["Reliquie del Potere"] = {
286638,
286639,
286642,
286643,
},
["Send Event: Flying Machine Arrives"] = {
286640,
},
["Play Blood Moon Cinematic"] = {
286641,
},
["Invocazione Insanguinata"] = {
286644,
},
["Termodegradazione Insanguinata"] = {
286647,
},
["Spinta Avanti"] = {
286648,
},
["Cromatografia Insanguinata"] = {
286649,
},
["Ricalibrazione Insanguinata"] = {
286651,
},
["Riscuoiatura Insanguinata"] = {
286652,
},
["Alterazione Insanguinata"] = {
286654,
},
["Wipe Teleport"] = {
286663,
288396,
288397,
},
["Espulsione Insanguinata"] = {
286665,
},
["Lancio Zucchina"] = {
286683,
},
["Invocazione di Elune"] = {
286687,
286691,
},
["Sguardo di Bwonsamdi"] = {
286699,
},
["Apparizione Nucleo d'Energia"] = {
286702,
286712,
},
["Canalizzazione della Natura"] = {
286705,
},
["Canalizzazione Portale di Pandaria"] = {
286709,
},
["Delevitatore X-52"] = {
286710,
286711,
286713,
},
["Ruby Visual"] = {
286715,
},
["Opal Visual"] = {
286716,
},
["Cosmetic - Gnome w/ Gun"] = {
286717,
},
["Emerald Visual"] = {
286721,
},
["Topaz Visual"] = {
286723,
},
["Spirito Risorto"] = {
286724,
1247992,
1247995,
1247996,
1248005,
},
["Mekkatorque Phase Token Dummy"] = {
286728,
},
["Attacco Finto"] = {
286734,
},
["Protocollo Anti-Manomissione"] = {
286735,
},
["Furia delle Braci"] = {
286737,
},
["Benedizione dell'Ordine delle Braci"] = {
286739,
},
["Colpo Necrotico"] = {
286742,
},
["Canalizzazione della Luna"] = {
286743,
},
["Ping Dissenter: Reason"] = {
286759,
},
["Ping Dissenter: Threaten"] = {
286760,
},
["Ping Dissenter: Attack"] = {
286761,
},
["Kill Credit: Zocalo Dissenter"] = {
286762,
},
["Ira della Guerriera della Notte"] = {
286777,
289156,
289157,
289159,
},
["Disfatta Concentrata"] = {
286779,
},
["Bau Terrificante"] = {
286780,
},
["Lancio Scatola Periodico"] = {
286781,
},
["Ordine a Bwefya"] = {
286782,
},
["Munizioni d'Azerite"] = {
286783,
286800,
286801,
286890,
286918,
},
["Minicarroragno Gnomesco"] = {
286790,
},
["Fil di Lama Ammorbato"] = {
286802,
286803,
286805,
},
["Cura di Zampabruna"] = {
286804,
},
["Diamond Visual"] = {
286806,
},
["Coda per Ramonero"] = {
286808,
},
["Sapphire Visual"] = {
286812,
},
["Coda per Guardiani Tormentati"] = {
286813,
},
["Coda per Fenditura di Aln"] = {
286814,
},
["Coda per Acquedotti Arcuati"] = {
286815,
},
["Coda per Ateneo Reale"] = {
286816,
},
["Coda per Guglia della Notte"] = {
286817,
},
["Coda per Ascesa del Traditore"] = {
286818,
},
["Coda per Prova del Valore"] = {
286819,
},
["Coda per Cancelli dell'Inferno"] = {
286820,
},
["Coda per Sale dei Lamenti"] = {
286822,
},
["Coda per Sala dell'Avatar"] = {
286823,
},
["Coda per Caduta dell'Ingannatore"] = {
286824,
},
["Coda per Breccia della Luce"] = {
286826,
},
["Coda per Discesa Proibita"] = {
286827,
},
["Coda per Fine della Speranza"] = {
286828,
},
["Coda per Seggio del Pantheon"] = {
286829,
},
["Amethyst Visual"] = {
286831,
},
["Catene Infernali"] = {
286832,
286834,
286835,
286836,
286954,
286978,
286979,
287142,
290813,
290814,
},
["Spettro di Vimini"] = {
286837,
},
["Conversazione: Lamentela"] = {
286839,
},
["Scarica Risonante"] = {
286842,
286843,
1237117,
1237125,
},
["Focus Risonante"] = {
286844,
286848,
374543,
1237122,
1237123,
},
["Scettro Potenziante"] = {
286849,
},
["Coda per Battaglia per Rivafosca"] = {
286850,
},
["Viaggio: Rivafosca"] = {
286852,
},
["Interazione (Evocazione: Buonviaggio 6000)"] = {
286853,
286891,
},
["Portale: Porto di Zandalar"] = {
286854,
},
["Razzo dei Goblin - Personaggio (Lancio Inverso)"] = {
286858,
},
["Rimozione Conversazione: Lamentela"] = {
286859,
},
["Cascata Risonante"] = {
286861,
286862,
286888,
},
["Lancio Bombardiere"] = {
286863,
},
["Bifocali Bioniche Crescenti"] = {
286864,
},
["Bifocali Bioniche SP1-R1-71CH3"] = {
286865,
},
["Bifocali Bioniche SP1-R1-71CH3 Caricate"] = {
286866,
},
["Visori Meccanici Crescenti"] = {
286867,
},
["Visori Meccanici SP1-R1-71C1"] = {
286868,
},
["Visori Meccanici SP1-R1-71C1 Caricati"] = {
286869,
},
["Lenti Ortogonali Crescenti"] = {
286870,
},
["Lenti Ortogonali SP1-R1-71CH3"] = {
286871,
},
["Lenti Ortogonali SP1-R1-71CH3 Caricate"] = {
286872,
},
["Occhiali Sintetici Crescenti"] = {
286873,
},
["Occhiali Sintetici SP1-R1-71C1"] = {
286874,
},
["Occhiali Sintetici SP1-R1-71C1 Caricati"] = {
286875,
},
["Cannoneggiamento"] = {
286876,
286885,
286892,
},
["Reazione Forzata: Terrazza dei Prescelti"] = {
286879,
},
["Kill Credit: Prelate Kaj'ra"] = {
286893,
},
["Kill Credit: Terrace Priest"] = {
286895,
},
["Kill Credit: Terrace Dissenter"] = {
286896,
},
["Fiala di Fiamme"] = {
286898,
},
["Focus Elementale"] = {
286899,
395694,
},
["Scudo Risonante"] = {
286900,
},
["Contraccolpo Risonante"] = {
286901,
},
["Geyser Instabile"] = {
286902,
286903,
298106,
},
["Attivazione Arma"] = {
286908,
},
["Omnicanalizzazione del Vuoto"] = {
286909,
286910,
},
["Interazione (Evocazione: Bombardiere Sperimentale di Pozzik)"] = {
286912,
},
["Pietra Alchemica Mareale"] = {
286921,
},
["Pietra Alchemica Spiritica"] = {
286922,
},
["Pietra Alchemica Eterna"] = {
286923,
},
["Capitano Hartford"] = {
286924,
},
["Bombardiere di Pozzik - Personaggio (Lancio Inverso)"] = {
286925,
},
["Utilizzo Bombardiere di Pozzik"] = {
286926,
},
["Dominio dell'Elementale"] = {
286927,
290658,
},
["Raro"] = {
286928,
396396,
},
["Volo Pterrordattilo"] = {
286929,
},
["Ricordo Perduto"] = {
286930,
286937,
286939,
286941,
287003,
},
["Élite Raro"] = {
286931,
},
["Avviso: Rilascio Sigillo (Castigo) - Ra'wani"] = {
286934,
},
["Avviso: Rilascio Sigillo (Regolamento di Conti) - Ra'wani"] = {
286935,
},
["Paladin Dummy Retribution Warning"] = {
286936,
},
["Paladin Dummy Reckoning Warning"] = {
286938,
},
["Warmachine Cosmetics"] = {
286940,
},
["Esplosione Media"] = {
286942,
},
["Letargia Entropica"] = {
286944,
},
["Retaggio dei Barbabronzea"] = {
286946,
290845,
},
["Retaggio dei Sin'dorei"] = {
286948,
290839,
},
["Tuono Tettonico"] = {
286949,
286967,
286976,
},
["Rp Start Credit"] = {
286950,
290135,
},
["Rp Done Credit"] = {
286951,
297056,
298340,
},
["Teletrasporto: Velivolo"] = {
286952,
},
["Spuntoni Spinati"] = {
286953,
290480,
},
["Murloc Titanico"] = {
286955,
},
["Rigenerazione Elementale"] = {
286956,
},
["Teleport to Darkshore"] = {
286957,
286958,
286959,
286960,
286961,
286962,
},
["Pilota Automatico"] = {
286964,
313079,
},
["Out of Bounds! (Teleport)"] = {
286966,
},
["Out of Bounds (Warning)"] = {
286968,
},
["Out of Bounds! (Periodic - Warning)"] = {
286969,
344602,
344631,
344649,
},
["Comando Elementale dell'Acqua"] = {
286970,
},
["Cancel: On Autopilot"] = {
286972,
},
["Vento Violento"] = {
286973,
306289,
307041,
307047,
310205,
323777,
1259804,
},
["Lost Memory 1"] = {
286977,
},
["Omnibot Aura"] = {
286982,
},
["Water Gun Aura"] = {
286983,
},
["Lost Memory 2"] = {
286984,
},
["Lost Memory 3"] = {
286985,
},
["Lost Memory 4"] = {
286986,
},
["Brace Scatenata"] = {
286989,
},
["Army Leaves (DNT)"] = {
286990,
},
["Pugno Mareale"] = {
286997,
296546,
296566,
},
["Cargo Bot Aura"] = {
287001,
},
["Pozzik's Bomber Visuals"] = {
287002,
},
["Successo!"] = {
287004,
},
["Fallimento!"] = {
287005,
},
["Finish Water Fight (DNT)"] = {
287006,
},
["Cancel: Ready To Fight"] = {
287011,
},
["Spawn Shield Visual"] = {
287025,
},
["Sensazione Spiacevole"] = {
287027,
},
["Contrabbandiere"] = {
287028,
287113,
},
["Gyrocopter Pilot - Male 01"] = {
287035,
305608,
},
["Spazzata di Monete"] = {
287037,
405491,
},
["Guida del Vuoto"] = {
287050,
},
["Clima di Tempestion"] = {
287051,
},
["Ri-Ricombinatore"] = {
287052,
},
["Furia di Xuen"] = {
287055,
287062,
287063,
396166,
396167,
396168,
440833,
440837,
},
["Invocazione Bieca"] = {
287059,
287060,
},
["Utilizzo Grong"] = {
287061,
287393,
287394,
287395,
287396,
287397,
},
["Frecce Nere"] = {
287064,
287066,
287067,
287068,
287069,
287075,
289968,
290023,
},
["Partenza da Tol Dagor"] = {
287065,
1216229,
1217895,
},
["Accumulo Potenza"] = {
287070,
},
["Potenza Accumulata"] = {
287071,
375796,
},
["Oro Liquido"] = {
287072,
287073,
1218152,
1218155,
1218156,
1303396,
1303397,
1303399,
},
["Ordine di Xal'atath"] = {
287076,
},
["Membro della Brigata di Cittadini"] = {
287079,
},
["Fischietto della Brigata di Cittadini"] = {
287080,
},
["Fenditura Congelata"] = {
287082,
287083,
287084,
},
["Posizionamento Legna"] = {
287085,
},
["Ricerca Periodica Trappola Fantasma"] = {
287086,
},
["Posizionamento Seta"] = {
287088,
},
["Posizionamento Nucleo Energetico Runico"] = {
287089,
},
["Controllo Bestia da Guerra"] = {
287090,
287091,
305069,
},
["Ispirazione Fuoco Fatuo"] = {
287092,
},
["Conseguenze Infauste"] = {
287093,
287097,
},
["Rete del Cacciatore"] = {
287094,
},
["Addomesticamento Orso"] = {
287095,
},
["Generatore di Tunnel Spaziotemporali"] = {
287098,
287226,
287952,
288232,
},
["Vincoli del Cuore"] = {
287104,
287105,
287106,
},
["Warn Players of Ire of the Deep - Laminaria"] = {
287107,
},
["Mietitura del Terrore"] = {
287109,
287116,
287147,
},
["Teletrasporto Calcolato Male"] = {
287114,
},
["Riparazioni d'Emergenza"] = {
287118,
291077,
305129,
362308,
432837,
1218295,
},
["[DNT] Visibility Aura - Talanji"] = {
287121,
},
["Convinzione Virtuosa"] = {
287126,
},
["[DNT] Cancel Vis + Send eVent"] = {
287128,
},
["[DNT] Kill Credit, Despawn Clones, Cancel Conversation"] = {
287131,
},
["Vehicle Riding Aura"] = {
287132,
},
["Casco da Immersione Sostitutivo"] = {
287137,
356076,
},
["Combattimento Mortale"] = {
287143,
},
["Diritto di Passaggio Sicuro"] = {
287146,
},
["[DNT] Pa'ku Priest Blessing"] = {
287149,
},
["Bombardiere Prototipo"] = {
287150,
287152,
287157,
287164,
287204,
287207,
288830,
438302,
438441,
},
["[DNT] Akunda Priest Blessing"] = {
287153,
},
["[DNT] Bwonsamdi Priest Blessing"] = {
287154,
},
["[DNT] Krag'wa Priest Blessing"] = {
287155,
},
["[DNT] Kimbul Priest Blessing"] = {
287156,
},
["[DNT] Gonk Priest Blessing"] = {
287158,
},
["Evocazione: Nemici Aggiuntivi"] = {
287161,
287440,
},
["King Rastakhan P1 -> P2 Conversation"] = {
287165,
},
["Esplosione Rastrelliera delle Munizioni"] = {
287168,
},
["Raffica Scioccante"] = {
287169,
},
["Infusione Vudù"] = {
287173,
287182,
},
["Finish Blood Gate Fight (DNT)"] = {
287176,
},
["Comunione col Vento"] = {
287177,
451576,
},
["Interact (Summon Pozzik's Experimental Bomber)"] = {
287186,
},
["Canalizzazione Portale di Shattrath"] = {
287187,
288540,
},
["Teletrasporto Squadra d'Assalto"] = {
287188,
},
["Canalizzazione Portale di Azsuna"] = {
287193,
288451,
},
["Assoluzione Area di Combattimento"] = {
287195,
},
["Generic Pointer Arrow"] = {
287196,
},
["Fante Guardiano"] = {
287197,
},
["Lancio Siluro"] = {
287201,
},
["Credit - Highborne Relic Destroyed"] = {
287206,
},
["Golem Assembled Event (DNT)"] = {
287211,
},
["Pollen-Coated Swarm Cosmetic"] = {
287212,
},
["The Hunt for Sylvanas: Tobias Mistmantle Guardian Aura"] = {
287217,
},
["Forza Incantesimo Gemello Malvagio"] = {
287222,
},
["Fuoco d'Artiglieria del M.IM.MO."] = {
287227,
287228,
},
["Raggio Rituale (Blu/Nero)"] = {
287230,
},
["Elmetto del Dominio"] = {
287231,
},
["Diluizione Acquea"] = {
287234,
},
["Ricostruzione Acquea"] = {
287235,
},
["Esplosione Gas del Morbo"] = {
287236,
},
["Raccolta Anticipata"] = {
287251,
287253,
287255,
},
["Yeti Vincolato"] = {
287252,
},
["Colpo Esplosivo"] = {
287256,
},
["Fonte di Mana"] = {
287259,
287260,
287261,
},
["Barlume di Luce"] = {
287268,
287269,
287280,
287285,
287286,
325966,
325983,
325984,
414593,
416618,
416619,
418339,
},
["Invocazione Acquea"] = {
287270,
},
["Cromatografia Acquea"] = {
287271,
},
["Ricalibrazione Acquea"] = {
287272,
},
["Riscuoiatura Acquea"] = {
287273,
},
["Alterazione Acquea"] = {
287274,
},
["Sgancio Bombe"] = {
287277,
287281,
},
["Cosmetic - Gnomish Mind Control Cap"] = {
287278,
},
["Termodegradazione Acquea"] = {
287279,
},
["Indignazione di Alagelida"] = {
287283,
287303,
287320,
287321,
287331,
287334,
287338,
377251,
},
["Cristallo di Mana Recuperato"] = {
287287,
},
["Fiala dell'Offuscamento"] = {
287288,
},
["Clone Ping Nearby Clones - Cancel Ritual Beams"] = {
287290,
},
["Brama della Fine"] = {
287291,
287292,
},
["Reame di N'zoth"] = {
287298,
},
["Cambio della Marea"] = {
287300,
287302,
},
["Luna di Sangue"] = {
287304,
287339,
355995,
360258,
},
["Clone Ping Nearby Clones - Despawn Bunny"] = {
287306,
},
["Twilight Reagent Visual"] = {
287311,
},
["Monitoraggio Personaggio Assedio"] = {
287315,
},
["Ascolto della Brama di Sangue"] = {
287323,
287324,
1246381,
1246383,
1246465,
1246467,
},
["Tiki Army - Ride Aura (Ritual)"] = {
287326,
},
["Tiki Army - Reverse Cast Ride Aura (Ritual)"] = {
287327,
},
["Razzo di Difesa"] = {
287329,
287335,
287341,
},
["Fine Inevitabile"] = {
287333,
288576,
454434,
1261409,
},
["Promessa di Salvezza"] = {
287336,
287337,
287340,
},
["Teletrasporto: Evocatore"] = {
287344,
},
["Mina Strisciante - Abbandono Veicolo"] = {
287345,
},
["Armata Tiki"] = {
287346,
},
["Cancel Vehicle Auras + Teleport"] = {
287351,
290147,
},
["Evocazione: Esercito Tiki (Maschera degli Spiriti)"] = {
287352,
},
["Rivelazione Improvvisa"] = {
287355,
287356,
287360,
360513,
},
["Grunt Infestato"] = {
287358,
},
["Evocazione: Esercito Tiki (Maschera delle Ombre)"] = {
287359,
},
["Evocazione: Esercito Tiki (Maschera del Potere)"] = {
287361,
},
["Catrame Rovente"] = {
287363,
287365,
287896,
287921,
290889,
},
["Supervisore"] = {
287364,
287366,
287367,
287495,
288317,
288323,
1261696,
},
["Potere Opprimente"] = {
287370,
287478,
},
["Spiriti della Follia"] = {
287371,
287453,
},
["Bastione del Vigore"] = {
287377,
287378,
287379,
},
["Evocazione: Risorse"] = {
287382,
287532,
287533,
287534,
},
["Evocazione: Ferro"] = {
287387,
287388,
287389,
287390,
},
["Runa Vile"] = {
287391,
},
["Placeholder RTC Announce"] = {
287399,
287407,
287416,
352290,
352291,
355478,
},
["AI - High Value Target"] = {
287400,
},
["Comando Peone"] = {
287401,
287403,
},
["Razzo Penetrarmatura"] = {
287404,
},
["Lanciarazzo Penetrarmatura"] = {
287408,
},
["Maschera delle Ombre"] = {
287409,
},
["Interruzione"] = {
287410,
324694,
},
["Canalizzazione Portale di Boralus"] = {
287413,
},
["Runa Purificante"] = {
287414,
},
["Fallen Soldier Visual"] = {
287415,
},
["Rinnovo Angelico"] = {
287419,
},
["Rifornimenti"] = {
287421,
},
["Tunnel del Vuoto"] = {
287423,
},
["Flagello del Ladro"] = {
287424,
},
["Maschera degli Spiriti"] = {
287429,
},
["Canalizzazione Portale di Lunargenta"] = {
287432,
},
["Raggio Congelato"] = {
287437,
375401,
375573,
391825,
},
["Dislocazione Caotica"] = {
287438,
289383,
290369,
291146,
},
["Pozione dell'Occhio Rivelatore"] = {
287443,
287447,
287448,
287449,
},
["Change Seats (DNT)"] = {
287451,
},
["Maschera del Potere"] = {
287462,
},
["Maintain Phase"] = {
287463,
},
["Comando Mine"] = {
287464,
},
["Ombra di Elune"] = {
287467,
287468,
287471,
},
["Preghiera per i Caduti"] = {
287469,
},
["Canalizzazione Portale di Zandalar"] = {
287470,
},
["Horde Cannoneers Firing (DNT)"] = {
287488,
},
["Rifornimenti 1"] = {
287491,
},
["Rifornimenti 2"] = {
287492,
},
["Formula: Verga Runica di Iwen"] = {
287499,
},
["Rifornimenti 3"] = {
287500,
},
["Rifornimenti 4"] = {
287501,
},
["Rifornimenti 5"] = {
287502,
},
["Tigre Alfa"] = {
287503,
287504,
},
["Destavento"] = {
287506,
290500,
290501,
357633,
},
["Chilling Touch Exclusion Aura"] = {
287508,
},
["Impeto Innaturale"] = {
287511,
},
["Corteccia Bruciata"] = {
287520,
},
["Ka-boom!"] = {
287525,
287526,
},
["Inseguitore delle Tempeste"] = {
287527,
287528,
},
["Pacco di Esplosivi"] = {
287530,
290190,
},
["Evocazione: Furia Mareale"] = {
287536,
},
["Pantano Appestato"] = {
287538,
287539,
288483,
},
["Evocazione: Piagolino"] = {
287551,
287552,
287553,
},
["Protezione Avvolgente"] = {
287566,
287568,
287603,
},
["Water FX"] = {
287567,
},
["[DNT] Despawn Personal Phase"] = {
287569,
321872,
350823,
362570,
397728,
},
["Atterraggio Goblin"] = {
287574,
},
["Congedo Peone"] = {
287578,
289253,
289275,
},
["Spinta Pagine"] = {
287579,
},
["[DNT] Preload Personal Phase"] = {
287583,
},
["Evocazione: Sentinella V-1337"] = {
287595,
},
["Comando Mozzo"] = {
287596,
287597,
},
["Catene del Girocottero"] = {
287598,
},
["Punti di Pressione"] = {
287599,
450432,
457389,
},
["Guida Carroragno"] = {
287600,
},
["Autodistruzione Lanciarazzo"] = {
287601,
},
["Baluardo degli Antichi"] = {
287604,
287605,
},
["Pugni della Furia Folle"] = {
287606,
},
["Selezione Bersaglio Autodistruzione Lanciarazzo"] = {
287607,
},
["Ingegneria degli Gnomi Superiore"] = {
287614,
},
["Sentiero di Niuzao"] = {
287615,
287616,
287623,
},
["Attesa di Niuzao"] = {
287617,
},
["Commento di Xal'atath"] = {
287620,
},
["Evocazione: Devasauro Addomesticato"] = {
287621,
},
["Presa di Ghiaccio"] = {
287626,
1292206,
1297953,
},
["Tree Regrowth Phase One"] = {
287627,
},
["Aspirizzatore d'Azerite"] = {
287630,
287634,
287635,
287636,
287682,
287690,
},
["Misture dello Speziale"] = {
287631,
287633,
},
["Tiro Dritto"] = {
287632,
287666,
},
["Schegge del Caos"] = {
287637,
287656,
287658,
287660,
387386,
387387,
387390,
},
["Morbo dello Speziale"] = {
287638,
},
["Balsamo dello Speziale"] = {
287639,
},
["Ping Jaina to Start RP Leaving Docks"] = {
287641,
},
["Rp Depart Event Trigger for Okri and Taelia"] = {
287647,
},
["Lame Echeggianti"] = {
287649,
287650,
287653,
},
["Ingresso nella Visione di N'zoth"] = {
287655,
287991,
294620,
294651,
302608,
305200,
},
["Turbopugni"] = {
287681,
},
["Forma di Naga"] = {
287684,
},
["Per il Dio del Sangue!"] = {
287688,
},
["Vincolo Cieco"] = {
287692,
287693,
},
["Evocazione: Zekhan"] = {
287694,
287698,
},
["Credit - Fuel Full"] = {
287695,
},
["Riparazioni Rapide"] = {
287697,
},
["Stratagemma Superiore"] = {
287699,
287700,
287701,
},
["Pioggia Pesante"] = {
287702,
338343,
338344,
},
["A Bordo della Barca del Contrabbandiere"] = {
287704,
},
["Tiri Crescenti"] = {
287707,
287711,
287715,
336867,
336869,
391559,
391561,
},
["Cattura Corsa"] = {
287709,
},
["[DNT] Clear All"] = {
287716,
287726,
287728,
287738,
287753,
292340,
294506,
295562,
310671,
421184,
422663,
429470,
435279,
},
["Morte Rifiutata"] = {
287717,
287719,
287722,
287723,
352950,
352951,
352952,
354527,
},
["[DNT] Summon Prey of Krag'wa"] = {
287725,
},
["[DNT] Summon Talanji"] = {
287727,
},
["Protezione Empirea"] = {
287729,
287730,
287731,
387791,
387792,
},
["[DNT] Summon Spawn 01"] = {
287734,
},
["[DNT] Summon Spawn 02"] = {
287735,
},
["[DNT] Summon Spawn 03"] = {
287736,
},
["[DNT] Summon Spawn 04"] = {
287737,
},
["Cosmetic - Lamp Post Aura"] = {
287741,
287743,
287746,
},
["Sanità Mentale - Barra"] = {
287742,
319942,
321135,
321140,
321398,
},
["[DNT] Frog Tracker"] = {
287744,
},
["Globo di Forza"] = {
287747,
},
["[DNT] Completion Ping"] = {
287748,
287936,
294399,
339764,
1284362,
},
["[DNT] Summon Controller"] = {
287752,
1318237,
1318242,
1318252,
1318253,
1318254,
1318273,
1318274,
1318275,
},
["[DNT] Summon Start"] = {
287754,
},
["Rider Visual"] = {
287755,
},
["Trasformazione in Trogg"] = {
287756,
287758,
290530,
},
["Furia di Tuonelaar"] = {
287768,
287801,
287802,
},
["Coscienza di N'zoth"] = {
287769,
301125,
},
["Dolore Inverso"] = {
287771,
290461,
342928,
372163,
372204,
372215,
},
["Fuori dai Piedi!"] = {
287772,
},
["Pulsazione Arcanica"] = {
287773,
287784,
287790,
305179,
},
["Talismano dell'Ankh Antico"] = {
287774,
287775,
287777,
287778,
287786,
},
["Cosmetic Sparks"] = {
287776,
288139,
288154,
292560,
339898,
},
["Rituale del Fulmine"] = {
287779,
287783,
},
["Attraversamento Ponte di Ghiaccio"] = {
287782,
},
["Objective Complete - Incursions (Update Auras/Phase)"] = {
287785,
},
["Pompa di Carburante dei Goblin"] = {
287787,
},
["Pistola Goblin"] = {
287791,
466973,
466974,
},
["Infestazione Trivella"] = {
287812,
},
["Utilizzo Sparafuoco Improvvisato"] = {
287816,
},
["Combattimento o Fuga"] = {
287818,
287821,
287827,
},
["Volontà di Krag'wa"] = {
287819,
},
["[DNT] Periodic Decrease Scale"] = {
287820,
},
["Terrore della Mente"] = {
287822,
287828,
},
["[DNT] Transition Visual"] = {
287823,
287892,
287893,
287894,
312423,
},
["[DNT] Fade From Black"] = {
287824,
300473,
},
["[DNT] Mod Scale -10% Stacking"] = {
287826,
},
["Infusione Segreta"] = {
287829,
287830,
287831,
287835,
287836,
287837,
388491,
388496,
388497,
388498,
388499,
388500,
},
["Sparafuoco Improvvisato"] = {
287838,
287868,
},
["Razzi dei Goblin"] = {
287847,
289280,
},
["Carica Sovraccaricata"] = {
287850,
},
["Meccacannone"] = {
287854,
287855,
287881,
},
["Accettazione"] = {
287861,
290380,
290381,
290383,
290385,
290387,
290389,
306519,
1258861,
},
["Gesti di Valtrois"] = {
287865,
287866,
},
["Santuario delle Ombre"] = {
287869,
},
["Stendardo dei Voldunai"] = {
287871,
},
["Fenditura della Morte"] = {
287872,
288048,
289893,
318999,
319091,
319126,
},
["Frenesia dei Voldunai"] = {
287873,
},
["Esplosione Animale"] = {
287877,
287885,
},
["Assedio!"] = {
287878,
},
["[DNT] Combat Ping"] = {
287879,
305676,
},
["[DNT] Dummy Ping Periodic"] = {
287880,
},
["Storm's Empowerment Dummy"] = {
287883,
287884,
},
["GMOD Damaged - (STM)"] = {
287886,
287888,
},
["Potenziamento della Tempesta"] = {
287887,
363783,
},
["Potenziamento della Tempesta Superiore"] = {
287889,
},
["Schegge di Pecora"] = {
287891,
},
["Bruciate!"] = {
287895,
287922,
},
["Pressione di un Pulsante"] = {
287897,
287899,
287918,
287919,
},
["V.I.G.O.R.E. Ingaggiato"] = {
287915,
287916,
290042,
290051,
290052,
},
["Sovraccarico Oscillante"] = {
287917,
},
["Segnalazione Pecora Esplodente"] = {
287929,
},
["Vulpera Per Un Giorno"] = {
287932,
},
["Evocazione: Vulpera"] = {
287933,
},
["Balsamo della Natura"] = {
287938,
287940,
},
["Venti Possenti"] = {
287939,
},
["Potenza dei Venti"] = {
287941,
287946,
},
["[DNT] Talanji Force Cast"] = {
287944,
},
["Luccicante"] = {
287945,
1253031,
1254398,
},
["Castigo Supremo"] = {
287947,
290786,
355614,
355718,
355772,
},
["[DNT] Credit Delay"] = {
287949,
},
["[DNT] Kill Credit + Ping Talanji"] = {
287951,
},
["Tempo di Recupero V.I.G.O.R.E."] = {
287967,
},
["[DNT] Windwrap State"] = {
287969,
},
["Evocazione: Diavolo di Sabbia"] = {
287971,
457434,
},
["Rimozione Veicolo"] = {
287975,
},
["AI Cast - Dousing Totem"] = {
287977,
},
["Totem Infradiciante"] = {
287979,
},
["Ping Rosaline to Start RP Leaving landing"] = {
287980,
},
["Rp Depart Event Trigger for NPCs by Rosaline"] = {
287981,
},
["Radici di Onu"] = {
287983,
},
["Flussi Infradicianti"] = {
287984,
},
["Crescita Placida"] = {
287986,
},
["Warn Players of Catastrophic Tides- Laminaria"] = {
287987,
},
["Attacco del Compagno"] = {
287988,
},
["Evocazione: Segugio Virulento"] = {
287990,
},
["Tambureggiamento"] = {
287992,
1301398,
1301402,
1315981,
},
["Nebbia Orripilante"] = {
287994,
},
["Manto Elettrico"] = {
287995,
},
["Cucciolo di Raptor degli Zandalari"] = {
287996,
},
["Scattino"] = {
287997,
},
["Specchio del Destino Intrecciato"] = {
287999,
291170,
},
["Ping Plumeria Freed"] = {
288001,
},
["Sussurro di N'zoth"] = {
288002,
288005,
300022,
300023,
315395,
315396,
315520,
315521,
315645,
315647,
316737,
317375,
317377,
317380,
},
["Aviah - Uscita"] = {
288007,
},
["Tanzil"] = {
288009,
},
["Raccoglitore Corsaro"] = {
288013,
},
["Maledizione"] = {
288023,
373221,
453087,
},
["Barriera di Diamanti"] = {
288024,
288034,
295643,
},
["Ingresso nella Spedizione"] = {
288025,
},
["Pane Dolce Selvaggio"] = {
288027,
288028,
288029,
},
["Bistecca Marinata e Patate"] = {
288030,
288032,
288033,
},
["A Frozen Path Through Time: On Aura Removed Start Quest"] = {
288031,
},
["Lancio Servitore: Divora Magie"] = {
288035,
},
["Cosmetic - Chef's Hat visual for Ghoul"] = {
288036,
},
["Dardo Mareale"] = {
288040,
},
["Elementale Eruttante"] = {
288045,
288046,
288083,
},
["Lancio Servitore: Blocca Incantesimo"] = {
288047,
},
["Goccia di Acque Crescenti"] = {
288052,
},
["Scarica Feroce"] = {
288053,
367503,
367504,
367705,
},
["Pappagallo Appropriato"] = {
288054,
},
["Ferocia Sfrenata"] = {
288056,
288060,
389603,
391709,
391710,
},
["Ire of the Deep Targeting Aura (No Players)"] = {
288069,
},
["Acciaio Freddo, Sangue Caldo"] = {
288080,
288084,
288085,
288087,
383959,
383978,
},
["Meteora del Caos"] = {
288081,
288082,
},
["Scarica Crescente"] = {
288086,
},
["Stanza di Rastakhan Illuminata"] = {
288088,
},
["Stanza di Rastakhan Buia"] = {
288092,
},
["Evocazione: Elementale della Tempesta di Sabbia"] = {
288093,
},
["Perforazione del Morbo"] = {
288094,
289163,
},
["Traslazione sul Punto d'Intermezzo"] = {
288096,
},
["Braci Infuocate"] = {
288101,
288102,
},
["Maledizione della Fiacchezza"] = {
288103,
},
["Maledizione della Labilità"] = {
288105,
},
["COSMETIC - Bonfire W/ Smoke  (1.0, Low Performance) (DNT)"] = {
288107,
},
["Radici Vincolanti"] = {
288108,
1246582,
1246728,
},
["Ire of the Deep Orb Visual"] = {
288110,
},
["Icecrown Arrival Aura"] = {
288112,
},
["Beccata Rovente"] = {
288116,
288120,
426951,
429580,
429599,
466064,
466091,
1283541,
1283544,
1307095,
},
["Rapidità di Pensiero"] = {
288121,
288125,
288126,
},
["Cosmetic - ChannelCastOmni Breakable (Mage - Fire)"] = {
288130,
},
["Disattivazione Stordibot"] = {
288132,
},
["Cosmetic - ChannelCastOmni Breakable (Warlock - Fire)"] = {
288134,
},
["Carceriere dei Dannati - Abbandono"] = {
288135,
},
["Cosmetic - ChannelCastOmni Breakable (Shaman - Lightning)"] = {
288136,
},
["On the Strider (DNT)"] = {
288137,
},
["A Burning Path Through Time: On Aura Removed Start Quest"] = {
288138,
},
["Pterrordattilo - Uscita"] = {
288140,
},
["Artigli di Drago"] = {
288149,
},
["Messo alla Prova"] = {
288151,
342264,
},
["Chiamata Draghetto"] = {
288153,
},
["R.A.B.B.I.A."] = {
288156,
288173,
288286,
288295,
290048,
290722,
290723,
},
["Debolezza d'Azerite"] = {
288159,
},
["Passivo"] = {
288161,
288177,
288178,
288179,
288180,
288181,
302612,
302793,
428569,
},
["Abandon Quest (DNT)"] = {
288163,
339501,
343773,
344209,
},
["Cannoni Equipaggiati"] = {
288168,
},
["Ondata Frigida"] = {
288170,
},
["Pozione degli Stati Mutevoli"] = {
288176,
},
["Pozione dell'Integrità"] = {
288182,
},
["Sostituzione Mani Nude con Attacco Monaco"] = {
288185,
},
["Raffica di Scintille"] = {
288188,
302060,
302088,
302103,
302125,
302128,
383917,
383935,
384351,
},
["Marchio della Tempesta"] = {
288190,
288192,
377771,
},
["Marchio dei Mari"] = {
288191,
288195,
},
["Dovere di Bwonsamdi"] = {
288193,
},
["Accordo di Bwonsamdi Rispettato"] = {
288194,
},
["Kill Credit Exit Not via Quest Transport"] = {
288200,
},
["Annullamento Posizionamento Cannone"] = {
288208,
},
["Ghiaccio Rifrattivo"] = {
288219,
},
["A Shattered Path Through Time: On Aura Removed Start Quest"] = {
288222,
},
["Talk to Jaina Credit"] = {
288224,
},
["A Shrouded Path Through Time: On Aura Removed Start Quest"] = {
288225,
},
["Impostazione Livello Chiave del Potere: 14"] = {
288227,
},
["Impostazione Livello Chiave del Potere: 13"] = {
288228,
},
["Impostazione Livello Chiave del Potere: 12"] = {
288229,
},
["Impostazione Livello Chiave del Potere: 11"] = {
288230,
},
["Impostazione Livello Chiave del Potere: 10"] = {
288231,
},
["Impostazione Mappa Chiave del Potere: Atal'dazar"] = {
288235,
},
["Rifornimento Esplosivi"] = {
288236,
},
["Impostazione Mappa Chiave del Potere: Covo della Libertà"] = {
288237,
},
["Impostazione Mappa Chiave del Potere: Requie dei Re"] = {
288239,
},
["Impostazione Mappa Chiave del Potere: Santuario della Tempesta"] = {
288241,
},
["Impostazione Mappa Chiave del Potere: Assedio di Boralus"] = {
288242,
},
["Impostazione Mappa Chiave del Potere: Tempio di Sethraliss"] = {
288243,
},
["Impostazione Mappa Chiave del Potere: Vena Madre"] = {
288244,
},
["Controllo Prole di Laminaria"] = {
288245,
},
["Impostazione Mappa Chiave del Potere: Grottamarcia"] = {
288246,
},
["Impostazione Mappa Chiave del Potere: Tol Dagor"] = {
288247,
},
["Impostazione Mappa Chiave del Potere: Maniero dei Crestabianca"] = {
288248,
},
["Aggiunta Modificatore Chiave del Potere: Infestazione"] = {
288250,
},
["Perforazione di Fiamma"] = {
288256,
},
["Speciale di Dadicorti"] = {
288270,
288272,
},
["Perdita di Vapore"] = {
288271,
288334,
},
["Arcimago del Ghiaccio"] = {
288274,
},
["Spoglie di Guerra"] = {
288275,
},
["Avanti Tutta"] = {
288279,
},
["Furia di Yu'lon"] = {
288282,
},
["Invocazione: Yu'lon"] = {
288283,
289521,
296783,
},
["Terreno Artico"] = {
288297,
288408,
288409,
288510,
},
["Pannello Allentato"] = {
288299,
},
["Oscurità della Luna"] = {
288301,
288302,
288303,
1249382,
1316435,
1316437,
1316438,
1329044,
1329112,
1329114,
1329115,
1329136,
1329140,
1329162,
},
["Ossa Esplosive"] = {
288306,
288316,
288318,
288359,
},
["Obbligo di Guida del Demone Creatore"] = {
288310,
430386,
1287920,
},
["Spargipiaga"] = {
288314,
},
["Prova Schegge Glaciali"] = {
288322,
},
["Schegge Glaciali"] = {
288324,
288325,
303779,
303781,
303782,
},
["Riparazione Teletrasporto"] = {
288326,
354878,
356547,
},
["Artiglio Affilato di Kimbul"] = {
288328,
288330,
288332,
288333,
},
["Attrattore Goren Arrugginito di Kaz"] = {
288335,
},
["Evocazione: Goren"] = {
288336,
},
["Sfiato di Calore"] = {
288337,
288338,
288366,
357321,
466751,
466752,
1216775,
1228032,
},
["Raggio Glaciale"] = {
288345,
288347,
288363,
288400,
298269,
300083,
303575,
303576,
303577,
340769,
340770,
1280958,
},
["Pila di Goren!"] = {
288346,
},
["Play Scene - Shen-zin Su"] = {
288353,
},
["Circuiti Energizzati"] = {
288356,
},
["Evocazione: Mascotte Mina Strisciante"] = {
288357,
},
["Impulso Energizzato"] = {
288360,
},
["WQ05 Aura: Is In Quest Area"] = {
288361,
},
["Speciale di Dadicorti Pronto"] = {
288362,
},
["Rovina Ombrosa"] = {
288381,
288382,
},
["Mari Vendicativi"] = {
288392,
289905,
},
["Magia Arcana"] = {
288398,
288399,
},
["Richiamo Corsaro a Babordo"] = {
288401,
},
["Citizen Brigade - Orc Mask"] = {
288402,
},
["Pompa di Carburante Gnomesca"] = {
288404,
},
["Ability Callout Corsair on the Port Side"] = {
288405,
},
["Ability Callout Corsair on the Starboard Side"] = {
288406,
288407,
},
["Jump Starting (DNT)"] = {
288413,
},
["Magus dei Morti"] = {
288417,
288544,
290187,
390196,
},
["Ice Wall Sound Bunny [DNT]"] = {
288418,
291183,
},
["Cosmetic - ChannelCastOmni Breakable (Shaman - Shadow Spirits)"] = {
288427,
},
["Evocazione: Anima della Rovina"] = {
288435,
},
["Play Zandalari Transport IGC"] = {
288436,
},
["Rakera's Army (DNT)"] = {
288437,
},
["Zampanera"] = {
288438,
},
["Impostazione Sanità Mentale"] = {
288439,
},
["Cascata Ghiacciata"] = {
288441,
288475,
288479,
288484,
288507,
303569,
303571,
},
["Doomsoul - Reverse Cast Ride Aura"] = {
288442,
},
["Doomsoul - Ride Aura"] = {
288446,
},
["Jaina RP Intro"] = {
288447,
},
["Evocazione: Kelsey nel Carro"] = {
288448,
},
["Doomsoul Spells (Launch)"] = {
288453,
},
["Doomsoul Spells (In Air)"] = {
288454,
},
["Follia: Terrorizzato"] = {
288457,
},
["Player Proxy"] = {
288458,
288465,
},
["Canalizzazione Portale di Ashran"] = {
288462,
},
["Evocazione: Spirito Alto Nobile"] = {
288463,
288464,
},
["Proxy Giocatore"] = {
288467,
290414,
290420,
291596,
291597,
307275,
},
["Ping Teammate"] = {
288469,
},
["Despawn Player Proxy"] = {
288470,
},
["Chiave del Controllo"] = {
288472,
},
["Aura della Resistenza all'Ombra"] = {
288477,
288509,
295668,
295669,
},
["Liberazione Anima della Rovina!"] = {
288478,
},
["Doomsoul Visuals"] = {
288480,
},
["Sentinella di Rivafosca"] = {
288486,
},
["Doomsoul Visuals (Ritual)"] = {
288489,
},
["Fornitura Legna"] = {
288490,
},
["Espulsione della Fiamma"] = {
288491,
},
["Corpo Ustionato"] = {
288492,
},
["Chimera di Valtetra"] = {
288495,
},
["Quintin Cosmetic Cast"] = {
288498,
},
["Kodo Spaventato"] = {
288499,
},
["Fiera della Notte Ombrosa"] = {
288503,
},
["Fiera della Notte dei Kaldorei"] = {
288505,
},
["Fiera della Notte Sabbiosa"] = {
288506,
},
["Doomsoul Area Trigger"] = {
288508,
},
["Cancel: Doomsoul Spells (Launch)"] = {
288514,
},
["Cibo per Devasauri"] = {
288515,
288528,
288680,
},
["Esplosione Anima della Rovina"] = {
288519,
288547,
288678,
},
["Nucleo Fuso di Goblin"] = {
288520,
},
["Tornado Rovente"] = {
288526,
288534,
},
["Death FX"] = {
288542,
288556,
},
["Dominazione del Vuoto"] = {
288550,
},
["Vita Magica"] = {
288555,
},
["Follia: Confuso"] = {
288559,
},
["Affetto dalla Follia"] = {
288566,
},
["Fine Rituale"] = {
288567,
323946,
323947,
324050,
},
["Cancel: Doomsoul Spells (In Air)"] = {
288568,
},
["Intuizione Primeva"] = {
288570,
288571,
288573,
},
["Talanji Talks (DNT)"] = {
288577,
},
["Summon Storm Feather Gyrphon - Exit"] = {
288578,
},
["Favore di Jani"] = {
288579,
288614,
},
["Ritrovamento Tributo"] = {
288580,
288593,
},
["Raffica di Ciclarus"] = {
288582,
},
["Saltatore del Pantano Blu"] = {
288587,
},
["Saltatore del Pantano Giallo"] = {
288589,
},
["Investigatore Ray"] = {
288592,
},
["Cuori"] = {
288594,
288607,
},
["Goccia d'Acqua di Idrath"] = {
288595,
},
["Arcane Harpoon Visual Effect [DNT]"] = {
288596,
},
["Treant Inestinguibile"] = {
288597,
},
["Medusa del Vuoto"] = {
288598,
},
["Rallentamento Superiore"] = {
288599,
},
["Zur'aj l'Esaurito"] = {
288600,
},
["Mappa d'Esplorazione della VII Legione"] = {
288601,
288605,
},
["Mappa d'Esplorazione della Brigata dell'Onore"] = {
288602,
288608,
},
["Esumazione Magia"] = {
288606,
},
["Aspetto di Jani"] = {
288610,
288632,
},
["Risata di Jani"] = {
288611,
},
["Accettazione Tributo per Jani"] = {
288612,
},
["Trasporto Munizioni Pronte al Lancio"] = {
288615,
},
["Tribute Received Tracker"] = {
288620,
},
["Carrying Munitions Status"] = {
288622,
},
["Lancio Tributo"] = {
288625,
},
["Trasporto Tributo"] = {
288626,
},
["Teletrasporto: Jaina"] = {
288627,
},
["Furto Cose Preziose"] = {
288630,
1259737,
},
["Gloria dell'Alba"] = {
288634,
288636,
392958,
392959,
},
["Parte Due"] = {
288643,
},
["Stun Bot No Rider Visual"] = {
288646,
},
["Doomsoul Restart (Teleport)"] = {
288648,
},
["Costrutto del Vuoto"] = {
288649,
},
["Epurazione dei Loa"] = {
288650,
},
["Interruzione Uso Lancia Arpioni"] = {
288655,
},
["Jaina Skybox"] = {
288662,
},
["Spruzzo Nebulizzato"] = {
288669,
},
["Mekkatorque Death Effects"] = {
288672,
},
["[DNT] Carry Barrel"] = {
288674,
344821,
},
["Sbucciamento Patata"] = {
288679,
},
["Grifone per Ventosaldo"] = {
288683,
},
["Create Conversation: Ask about Shipwright"] = {
288687,
},
["Compagnia del Vuoto"] = {
288689,
},
["Evocazione: Devasauro del Vuoto"] = {
288690,
},
["\"Componenti per l'incantesimo\" Completati"] = {
288691,
},
["Morte Apparente di Meccatork"] = {
288708,
},
["Cavalca Pipistrello"] = {
288709,
},
["Cavalluccio Marino d'Acqua Salata"] = {
288711,
},
["Grancorno Pellesalda"] = {
288712,
},
["Blink to Intermission Spot Center"] = {
288713,
},
["Alatorva Sanguinario"] = {
288714,
},
["Immagine Prismatica"] = {
288715,
288734,
288747,
289589,
},
["Cascata di Fuoco"] = {
288716,
288717,
288718,
1312068,
1312072,
1312073,
1312075,
1312076,
1312077,
},
["Cacciatore Rigonfio di Sangue"] = {
288720,
},
["Scagliatonante delle Isole"] = {
288721,
},
["Giumenta Risorta"] = {
288722,
},
["Army Moving (DNT)"] = {
288730,
},
["Dissoluzione alla Morte"] = {
288732,
},
["Intangibilità"] = {
288733,
},
["Krolusk dal Guscio Rosso"] = {
288735,
},
["Krolusk dal Guscio Azzurro"] = {
288736,
},
["Evocazione: Fuoco Fatuo Arrabbiato"] = {
288737,
288738,
},
["Masso Saltellante"] = {
288739,
288741,
},
["Fiera della Luna della Sacerdotessa"] = {
288740,
},
["Protezione della Natura"] = {
288744,
290056,
454027,
454029,
},
["Zandalari Army in Nazmir (DNT)"] = {
288746,
},
["Potere della Seduzione"] = {
288749,
288757,
288777,
288784,
289190,
290519,
290522,
290523,
},
["Alliance Fleet in Nazmir (DNT)"] = {
288751,
},
["Trasformazione Caotica"] = {
288754,
388112,
},
["Tavola di Legnocurvo"] = {
288758,
288818,
},
["Kill Credit: Fog Ward"] = {
288759,
292015,
},
["[DNT] Cosmetic - Fog Stalker Aura"] = {
288760,
288763,
288764,
},
["Scudo Occultante"] = {
288761,
},
["Tecnologia di Occultamento Gnomesco"] = {
288767,
288768,
},
["Anim Replacement - Mount Ride - Ready Joust"] = {
288772,
},
["Anim Replacement"] = {
288773,
441716,
},
["Summon Dark Iron Support (DNT)"] = {
288776,
288785,
},
["Lama dei Kaldorei"] = {
288778,
288779,
288782,
},
["Anima Volenterosa"] = {
288783,
350137,
},
["Possesso Borsa"] = {
288787,
1247153,
},
["Zona di Radiazione di Gigavolt"] = {
288792,
},
["Dark Ranger Ready"] = {
288794,
},
["Liberazione Bracescura"] = {
288797,
},
["Cancel Conversation: Approach Mask"] = {
288817,
},
["Trucco del Teletrasporto di Rastakhan"] = {
288820,
},
["Incantesimi della Chimera"] = {
288821,
},
["Cancellazione Incantesimi della Chimera"] = {
288823,
},
["Bombardiere Standard"] = {
288824,
288825,
292542,
},
["Ruggito Impetuoso Migliorato"] = {
288826,
},
["Muco Elettrificato"] = {
288827,
288877,
},
["Richiamo Raptor"] = {
288828,
},
["Assistenza Vitale"] = {
288831,
},
["Cannone Demolitore v2"] = {
288832,
},
["Trucco del Teletrasporto del Prelato"] = {
288833,
},
["Trucco del Teletrasporto del Cacciatore di Teste"] = {
288834,
},
["Grosso Morso del Cumpà Infame"] = {
288835,
},
["Sguardo Predatorio"] = {
288836,
},
["Trucco del Teletrasporto dello Spezzassedio"] = {
288837,
},
["Trucco del Teletrasporto di Bwonsamdi"] = {
288838,
},
["Lancio Beni"] = {
288840,
288842,
290355,
356706,
},
["Abbraccio Demoniaco"] = {
288843,
},
["Anima Risorta"] = {
288844,
},
["Lama Runica Insanguinata"] = {
288845,
288846,
288847,
289339,
289347,
289348,
289349,
},
["Scaltrezza del Necromante"] = {
288848,
1278154,
},
["Maestro delle Suture"] = {
288849,
1281529,
},
["Musicofono di Meerah"] = {
288851,
288862,
288865,
290701,
},
["Rianimazione Abominio"] = {
288853,
1237676,
1242608,
},
["Alliance in Zalamar (DNT)"] = {
288861,
290082,
},
["Cucciolo di Pellesalda"] = {
288867,
},
["Stridente Alacuoio"] = {
288868,
},
["On Death Aura"] = {
288869,
},
["Ghoul Marcescente"] = {
288870,
},
["Raccolta Legna"] = {
288871,
288881,
},
["Dono della Val'kyr"] = {
288872,
},
["Alliance Outside Zul'jan (DNT)"] = {
288873,
},
["Cucciolo di Dorsospino"] = {
288875,
},
["Alliance Army Charges (DNT)"] = {
288876,
},
["Ora della Mietitura"] = {
288878,
288880,
288882,
},
["Cucciolo di Ombropiuma"] = {
288889,
},
["Guardia del Vespro Albina"] = {
288890,
},
["Assalto dell'Eclissi"] = {
288891,
},
["Vespa Pungifuoco"] = {
288895,
},
["Scelta Bersaglio Schianto d'Ombra"] = {
288899,
288911,
},
["Scimmia Non Morta"] = {
288900,
},
["Ser Bauington"] = {
288901,
},
["Scimmia Necrotica"] = {
288902,
},
["Scimmia Mortale"] = {
288905,
},
["Sferzalingua"] = {
288910,
},
["Furbola"] = {
288914,
},
["Orripilante"] = {
288915,
},
["Cucciolo di Scagliatonante"] = {
288916,
},
["Piovra Cremisi"] = {
288919,
},
["Richiamo Meteora"] = {
288920,
288921,
288922,
288925,
},
["Toc Toc"] = {
288923,
},
["Detonazione Necrotica"] = {
288927,
305073,
334805,
334806,
345132,
345133,
345135,
345136,
345137,
363024,
470602,
},
["[DNT] Carry Toolbox"] = {
288929,
},
["Decadimento Ribollente"] = {
288930,
},
["Toc Toc... Toc"] = {
288931,
},
["Sanità Mentale - Riduzione in Area Negativa"] = {
288932,
},
["Safety Aura (DNT)"] = {
288934,
288935,
288936,
},
["8.1 Incursions - Drustvar - Holy Beam Channel 1 - Cosmetic (JRC)"] = {
288937,
},
["Radiazione di Gigavolt"] = {
288939,
288940,
288982,
},
["Accensione Fuoco da Campo"] = {
288945,
},
["Ripristino Sanità Mentale"] = {
288946,
289298,
294167,
316459,
1226774,
},
["Schianto Annientante"] = {
288949,
288950,
},
["Patto Infido"] = {
288953,
288964,
288981,
288989,
289007,
289014,
},
["Tomo Insanguinato dei Sussurri Oscuri"] = {
288956,
},
["Ritorno Vitale Arcano"] = {
288957,
1295980,
},
["Sussurri Crescenti"] = {
288958,
},
["Resilienza Mentale"] = {
288961,
},
["Emersione Non Morti"] = {
288965,
},
["Districamento Radici"] = {
288967,
},
["[DNT] Lumber Interact"] = {
288971,
289053,
},
["Radici Districanti"] = {
288972,
},
["Sopravvivenza nel Caos"] = {
288973,
288997,
288999,
},
["[DNT] Create Conversation: To Drop-Off Point"] = {
288974,
},
["Occhi Aperti"] = {
288979,
288985,
288988,
},
["[DNT] Maintain Summons"] = {
288984,
321720,
325732,
368516,
368771,
368779,
368781,
368783,
368787,
368871,
369170,
375096,
375478,
399782,
399980,
417263,
419514,
434230,
435651,
435718,
436014,
436026,
437180,
437212,
437214,
437218,
441727,
444448,
456795,
1231783,
1258740,
1279054,
1279387,
1279392,
1279417,
},
["Gigavolt Charge Dummy"] = {
288986,
},
["[DNT] Summon Units"] = {
288987,
288990,
288991,
288992,
288993,
292171,
},
["Evocazione: Stridente Vile"] = {
288994,
},
["[DNT] Area Trigger"] = {
288995,
342660,
343763,
419199,
434482,
434484,
434678,
440079,
448418,
1214495,
1215145,
1223855,
1237656,
1250412,
1250912,
1250958,
1255740,
},
["Legna Pesante"] = {
289000,
},
["Legna Molto Pesante"] = {
289001,
},
["Legna Più Pesante"] = {
289003,
},
["Scream Sound FX"] = {
289006,
},
["Maledizione della Bramosia"] = {
289009,
289011,
289016,
},
["For the Queen"] = {
289013,
},
["Not My Table"] = {
289015,
},
["Stridente Vile"] = {
289017,
289018,
},
["Forma di Missile"] = {
289031,
},
["Award Conquest 500"] = {
289035,
},
["Prima Offerta per Jani"] = {
289039,
},
["Legna Estremamente Pesante"] = {
289040,
},
["Castigo della Bramosia"] = {
289041,
289042,
},
["A Call to Battle: On Aura Removed Start Quest"] = {
289044,
},
["[DNT] Log Carry"] = {
289057,
289903,
296055,
296056,
},
["Scelta di Jani"] = {
289059,
},
["Evocazione: Scimmia"] = {
289060,
},
["Soffio di Akunda"] = {
289064,
289860,
},
["Paura della Scimmia"] = {
289065,
},
["Richiamo del Cavaliere di Pipistrelli"] = {
289074,
289075,
},
["Evocazione: Balista"] = {
289076,
},
["Jaina Transition to Iceberg"] = {
289077,
290346,
},
["The Arena Calls: On Aura Removed Start Quest"] = {
289081,
},
["M.IM.MO.G."] = {
289083,
},
["Jaina RP Alliance Embellish Intro"] = {
289089,
},
["Kill All Tidepriests"] = {
289091,
},
["Despawn Ballista"] = {
289096,
},
["Jaina RP Alliance Embellish Phase Change"] = {
289100,
},
["Razziatore del Vento di Dazar'alor"] = {
289101,
},
["Abbandono Bestia da Guerra"] = {
289102,
},
["Anello dell'Occhio del Kraken"] = {
289105,
},
["Corno da Guerra dei Cantaguerra"] = {
289133,
},
["Corno da Guerra dei Reietti"] = {
289134,
},
["Canalizzazione Portale di Dalaran"] = {
289141,
},
["Controllore dell'Ira dei Loa (Eroico)"] = {
289152,
},
["Eruzione dell'Oro"] = {
289155,
},
["Xal'atath Risvegliata"] = {
289161,
},
["Implacabilità Imperitura"] = {
289162,
},
["Dono della Guerriera della Notte"] = {
289164,
},
["Summon Free Cheat Glaive Thrower"] = {
289166,
},
["Sottomissione Fuoco Fatuo"] = {
289167,
},
["Sparpagliamento"] = {
289170,
321233,
},
["Summon Free Cheat Catapult"] = {
289171,
},
["[DNT] Ping Dorian"] = {
289172,
289189,
296073,
},
["Anello dell'Occhio del Kraken Infuso"] = {
289174,
},
["Anello dell'Occhio del Kraken Blasonato"] = {
289175,
},
["Anello dell'Occhio del Kraken Mareale"] = {
289179,
},
["Anello dell'Occhio del Kraken Spiritico"] = {
289180,
},
["Anello dell'Occhio del Kraken Eterno"] = {
289181,
},
["Jaina RP Phase Change 01"] = {
289183,
290915,
},
["Copricapo Abbandonato della Guardaboschi Oscura"] = {
289184,
291147,
291148,
},
["Controllore dell'Anima Mitica"] = {
289187,
},
["[DNT] Stage 2"] = {
289191,
289192,
},
["Runa Vantus: Grong il Rianimato"] = {
289193,
289194,
},
["Birra Disorientante"] = {
289197,
},
["Ritorno a Bashal'aran."] = {
289198,
289201,
},
["Sbarramento di Ghiaccio"] = {
289199,
289208,
375716,
375717,
375718,
1276948,
1276959,
1276967,
1276973,
},
["Ferocia Senza Vita"] = {
289200,
289213,
},
["Lama Oscura"] = {
289202,
289204,
289205,
289206,
289207,
289295,
304404,
304460,
1233992,
},
["Liberazione Abominio"] = {
289203,
},
["Gas di Alg'thar"] = {
289209,
},
["Alliance in Fallen Outpost (DNT)"] = {
289216,
},
["All Weekly Bonus Quests: Controller Aura"] = {
289234,
},
["Fulmine Elettrostatico"] = {
289236,
289238,
289239,
1227639,
1227641,
1227642,
1227778,
1227793,
1234699,
1242310,
},
["Nave Volante Bombardante"] = {
289246,
},
["Armatura P.L.O.T"] = {
289248,
},
["Clear up Dissonance"] = {
289250,
},
["Immagini Prismatiche"] = {
289254,
},
["Battling Sira Moonwarden"] = {
289268,
},
["\"Where Hope Dies\" - Sira Fight Begun"] = {
289270,
},
["\"Where Hope Dies\" - Sira Fight Done"] = {
289272,
},
["Evocazione: Antico"] = {
289273,
},
["Despawn Ancient"] = {
289276,
},
["Spirito Guaritore: Brynja"] = {
289277,
},
["Gol'Bolar Mine Aura"] = {
289278,
},
["RPPM Debug 1"] = {
289281,
},
["RPPM Debug 2"] = {
289285,
},
["RPPM Debug 3"] = {
289287,
},
["RPPM Debug 4"] = {
289289,
},
["Lancio Bestiale"] = {
289292,
289294,
289305,
289317,
289401,
289403,
289406,
},
["Jaina RP Phase Change 02"] = {
289293,
},
["Generic Quest Invisibility - No Standing - RMV"] = {
289296,
},
["Ossessione Scintillabot"] = {
289297,
},
["Avatar della Vendetta Infuocata"] = {
289299,
},
["Vendetta Infuocata"] = {
289304,
289306,
311979,
},
["Glifo - Maree"] = {
289311,
289312,
289313,
},
["Scarica della Ferocia"] = {
289314,
289315,
},
["Strategia di Fuga"] = {
289322,
289323,
289324,
},
["Trasformazione in Elementale della Marea"] = {
289326,
},
["Unbound Water Elemental Transform"] = {
289328,
},
["Granchio Irritato"] = {
289330,
},
["Volo di Frizzapistone"] = {
289333,
289460,
},
["Residuo di Mana"] = {
289336,
289338,
},
["Arma ad Ancora"] = {
289337,
},
["Death of Rastakhan"] = {
289344,
},
["Richiamo di Akunda"] = {
289350,
},
["Glifo - Destatempesta"] = {
289351,
289356,
},
["Trasformazione Elementale dell'Acqua dei Sacraonda"] = {
289358,
},
["Guardiano Avvolto dalla Notte"] = {
289359,
},
["Richiamo di Kimbul"] = {
289360,
},
["Despawn Shredder"] = {
289361,
},
["Invocazione della Pandemia"] = {
289364,
289367,
289368,
386759,
386760,
386762,
},
["Vendetta di Teldrassil"] = {
289371,
289374,
289375,
},
["Mekkatorque Achievement Tester"] = {
289376,
289377,
},
["Raccolta Tormenta"] = {
289379,
289425,
},
["[DNT] Cosmetic Wicker Channel"] = {
289380,
},
["Spedizioni Mitiche: Avvio Missione alla Rimozione dell'Aura"] = {
289381,
},
["Cumpà di Neve"] = {
289382,
289413,
},
["Graffio dell'Anima"] = {
289385,
},
["Congelamento del Sangue"] = {
289387,
440470,
441298,
441433,
},
["Muro della Sofferenza"] = {
289389,
289390,
289397,
289399,
289407,
289414,
},
["Validazione Accettazione Missione"] = {
289392,
298984,
325309,
329079,
330507,
352591,
},
["Morte di Rastakhan"] = {
289394,
314558,
},
["Cassa del Tesoro Nascosta"] = {
289395,
289396,
289398,
289402,
},
["Armatura Frigida"] = {
289400,
},
["Validazione Completamento Missione"] = {
289404,
},
["Impatto Bestiale"] = {
289412,
},
["Istinto del Branco"] = {
289415,
289416,
},
["Richiamo di Gonk"] = {
289417,
},
["Maleficio di Massa"] = {
289419,
},
["Richiamo di Pa'ku"] = {
289420,
},
["Furia di Pa'ku"] = {
289421,
},
["Fardello della Morte"] = {
289423,
},
["Immunità al Calpestamento"] = {
289426,
},
["Fendente Infetto"] = {
289430,
},
["Cavalcare con Stile"] = {
289433,
1213951,
},
["Ride Unamed Wat - Generic"] = {
289434,
384151,
},
["Ricettacolo dei Drust"] = {
289435,
},
["Interazione (Evocazione: Krolusk Rubato)"] = {
289436,
},
["Riempimento Ricettacolo"] = {
289438,
289450,
289451,
289452,
289453,
},
["Ricettacolo dei Drust 1"] = {
289441,
},
["Ricettacolo dei Drust 2"] = {
289442,
},
["Ricettacolo dei Drust 3"] = {
289443,
},
["Coraggio e Contusione"] = {
289444,
290394,
},
["Ricettacolo dei Drust Pieno"] = {
289446,
},
["Interazione (Evocazione: Ariete Corazzato)"] = {
289454,
},
["Mucchio di Neve Genitore"] = {
289456,
},
["Interazione (Evocazione: Cavallo da Guerra Robusto)"] = {
289457,
},
["Visione Bicromatica"] = {
289458,
},
["Prova Lancio"] = {
289462,
},
["Effetto Visivo Piramide"] = {
289463,
},
["Mucchio di Neve Figlio"] = {
289464,
},
["Intro Horn and Rumble - Sound"] = {
289466,
},
["Aspetto \"'O Mostro delli Abissi\""] = {
289468,
},
["[DNT] Summon Arthur"] = {
289470,
},
["[DNT] Cosmetic Transform"] = {
289473,
312464,
},
["Eco di Elune"] = {
289474,
},
["Interazione (Evocazione: Lupo da Guerra della Brigata dell'Onore)"] = {
289477,
},
["Soffio Avvolgente"] = {
289480,
},
["Controllo Famiglio"] = {
289481,
},
["Vendetta di Massa"] = {
289483,
289485,
289486,
289492,
314745,
},
["Assedio Gelido"] = {
289488,
289853,
289855,
},
["Scarica Bruciante"] = {
289493,
},
["Cosmetic - ShaReadyCast Breakable (Shaman - Wind)"] = {
289499,
},
["Totem del Grido Sabbioso"] = {
289503,
289505,
},
["Totem del Grido Sabbioso (Apparizione)"] = {
289506,
},
["Ping to Waves At Dock"] = {
289508,
},
["Balzo Polverizzante"] = {
289509,
289510,
},
["Bomba di Magma"] = {
289516,
289517,
289518,
358482,
358484,
358486,
358488,
369538,
370780,
370803,
370806,
370807,
372926,
373438,
376259,
388601,
389104,
},
["Lustro Incandescente"] = {
289522,
289523,
289590,
},
["Acume Incandescente"] = {
289524,
},
["Brivido Eterno"] = {
289525,
289526,
},
["8.1 Warfront - World Boss - Bonus Roll"] = {
289527,
289529,
},
["8.1 Warfront - World Boss - Bonus Roll Prompt"] = {
289528,
289530,
},
["Carillon dei Marefiero"] = {
289531,
289532,
},
["Colazione Smodata di Zannadoro"] = {
289533,
289534,
290762,
},
["Scodella di Pesce Palla Luminoso"] = {
289536,
291106,
291121,
291122,
},
["Drago Nascosto"] = {
289542,
},
["Passaggio"] = {
289552,
1290873,
},
["Tempesta Mareale Glaciale"] = {
289555,
},
["Interact  (Summon Rocket Ride WAT)"] = {
289557,
},
["Introduzione Vignette"] = {
289558,
289559,
289561,
289562,
289564,
289565,
289566,
289608,
289609,
289610,
289611,
289612,
289613,
289614,
289615,
},
["Finale Vignette"] = {
289563,
},
["Interact  (Summon Forsaken War Charger WAT)"] = {
289569,
},
["Goblin Ping (DNT)"] = {
289579,
289582,
289583,
289584,
},
["Set Scale to Master's Scale"] = {
289580,
},
["Per il Re!"] = {
289596,
290352,
418180,
418184,
},
["Profondità Brulicante"] = {
289600,
289617,
289618,
289619,
289621,
},
["Gorilla Robot Ricostruito"] = {
289604,
},
["Ragno Meccanico Ricostruito"] = {
289605,
},
["Cucciolo di Albatross"] = {
289606,
},
["Uscita d'Emergenza"] = {
289616,
1221540,
1222883,
1222887,
1271709,
1279785,
},
["Cucciolo di Pipistrello Cremisi"] = {
289622,
},
["Spirito Guardiano"] = {
289623,
289626,
},
["Cattura dell'Immenso"] = {
289624,
},
["Finish Airship Showdown (DNT)"] = {
289628,
},
["Corvo di Cobalto"] = {
289629,
},
["Stun Bot Victory Immunity"] = {
289630,
},
["[DNT] Drust Vessel FX"] = {
289631,
},
["Abandon Vehicle (DNT)"] = {
289632,
289634,
},
["Anguilla Abissale Violetta"] = {
289633,
},
["Affondo di Spada"] = {
289636,
},
["Bruce"] = {
289639,
},
["[DNT] Bar Fill Aura"] = {
289643,
},
["Scudo di Scintille"] = {
289644,
289648,
},
["Lurker Attack Controller"] = {
289646,
},
["Contusione Gracidante"] = {
289649,
289672,
},
["[DNT] Tree Grow 01"] = {
289651,
},
["[DNT] Deplete Energy Slow"] = {
289652,
},
["Boss Emerge Cutscene [DNT]"] = {
289653,
},
["8.1 Alliance Finale Cutscene [DNT]"] = {
289654,
},
["[DNT] Tree Die"] = {
289664,
},
["[DNT] Fill Energy Slow"] = {
289665,
},
["Power"] = {
289667,
343868,
344613,
344687,
344831,
344871,
344902,
345279,
345280,
346061,
346418,
346514,
347675,
347725,
347979,
},
["[DNT] Deplete Energy Fast"] = {
289688,
},
["[DNT] Tree Grow 02"] = {
289689,
},
["[DNT] Deplete Energy Wonky"] = {
289691,
},
["[DNT] Deplete Energy Wonky Cover"] = {
289692,
},
["[DNT] Fill Energy Wonky"] = {
289693,
},
["[DNT] - Flavor Spell 1"] = {
289694,
},
["[DNT] - Flavor Spell 2"] = {
289695,
},
["Assalti dell'Elettroshock"] = {
289696,
},
["[DNT] - Flavor Spell 3"] = {
289697,
},
["Amplificazione dell'Elettroshock"] = {
289699,
},
["[DNT] - Flavor Spell 6"] = {
289701,
305197,
305198,
},
["[DNT] - Flavor Spell 7"] = {
289702,
},
["[DNT] - Flavor Spell 9"] = {
289704,
303146,
303147,
},
["Assalto dell'Elettroshock"] = {
289705,
},
["Interact  (Summon Sky Screamer WAT)"] = {
289706,
},
["[DNT] - Flavor Spell 11"] = {
289708,
},
["[DNT] - Flavor Spell 12"] = {
289709,
},
["[DNT] - Flavor Spell 16"] = {
289713,
},
["[DNT] - Flavor Spell 18"] = {
289715,
},
["[DNT] - Flavor Spell 19"] = {
289716,
},
["[DNT] Tree Grow/Die"] = {
289719,
},
["[DNT] Deplete All Energy"] = {
289723,
},
["Paracadute Goblin"] = {
289724,
},
["Jump Charge Point 1"] = {
289726,
289729,
},
["Richiamo di Krag'wa"] = {
289730,
289733,
},
["Cosmetic Effects - Clever Kumali"] = {
289731,
289734,
},
["Jump Charge Point 3"] = {
289732,
},
["Clever Kumali Spawn (DNT)"] = {
289735,
},
["Ispirazione della Bordata"] = {
289736,
289770,
289775,
},
["Generatore del Campo di Difesa"] = {
289737,
},
["Campo di Difesa"] = {
289742,
},
["[DNT] Ulfar 01"] = {
289746,
},
["Blocco della Luce"] = {
289747,
290093,
290096,
290100,
290101,
290102,
290103,
290107,
},
["[DNT] Ulfar 02"] = {
289765,
},
["[DNT] Ulfar 03"] = {
289766,
},
["[DNT] Ulfar 04"] = {
289767,
},
["Sfregio Caricato"] = {
289768,
289771,
466296,
466298,
},
["Peone Vivo"] = {
289773,
},
["Chiaro di Luna Rovente"] = {
289774,
},
["Radiosità Dorata"] = {
289776,
},
["Campo di Forza Difensivo"] = {
289778,
},
["Tree Regrowth Phase Two"] = {
289781,
},
["Tree Regrowth Phase Three"] = {
289782,
},
["Blight the Forest Phase One"] = {
289786,
},
["Blight the Forest Phase Two"] = {
289788,
},
["Zuldazar Reuse Spell 01"] = {
289789,
},
["Blight the Forest Phase Three"] = {
289790,
},
["Zuldazar Reuse Spell 02"] = {
289791,
},
["Zuldazar Reuse Spell 03"] = {
289792,
},
["Zuldazar Reuse Spell 04"] = {
289793,
},
["Zuldazar Reuse Spell 05"] = {
289794,
},
["Zuldazar Reuse Spell 07"] = {
289796,
},
["Zuldazar Reuse Spell 08"] = {
289798,
},
["Zuldazar Reuse Spell 09"] = {
289799,
},
["Zuldazar Reuse Spell 10"] = {
289800,
},
["Zuldazar Reuse Spell 11"] = {
289801,
},
["Zuldazar Reuse Spell 12"] = {
289802,
},
["Zuldazar Reuse Spell 13"] = {
289803,
},
["Zuldazar Reuse Spell 14"] = {
289804,
},
["Zuldazar Reuse Spell 15"] = {
289805,
},
["Zuldazar Reuse Spell 16"] = {
289806,
},
["Zuldazar Reuse Spell 17"] = {
289807,
},
["Zuldazar Reuse Spell 18"] = {
289808,
},
["Zuldazar Reuse Spell 19"] = {
289810,
},
["Creazione Ragno Meccanico"] = {
289815,
},
["Creazione Gorilla Meccanico"] = {
289816,
},
["Protocollo di Protezione"] = {
289817,
},
["Grong in Corsa"] = {
289819,
},
["Assalto Calante"] = {
289822,
},
["Ira Notturna"] = {
289823,
},
["Morte della Barriera"] = {
289834,
},
["Malace Fogliafosca"] = {
289842,
},
["Rapidità di Tiro!"] = {
289845,
},
["Passeggiata dello Spirito"] = {
289849,
},
["Crawler Mine Mission Area"] = {
289851,
},
["Fiammata della Trappola di Fuoco"] = {
289854,
289856,
289857,
},
["Carico e Pronto a Colpire"] = {
289859,
461805,
},
["Achievement: One Shot, One Kill"] = {
289863,
289873,
},
["Tempesta di Sfarzo"] = {
289864,
289867,
},
["Maestro Ramponiere"] = {
289869,
},
["Catena di Fulmini d'Oro"] = {
289870,
},
["Tecnica Raffinata"] = {
289872,
},
["Blink to Intermission Spot"] = {
289886,
},
["Bombardiere della Piaga"] = {
289887,
},
["Scaglialame"] = {
289888,
},
["Morte Totalizzante"] = {
289890,
289892,
},
["[DNT] Thornspeaker Channel"] = {
289899,
},
["Wind Up Periodic (Do Not Translate)"] = {
289900,
},
["[DNT] Credit - Buzzbox Destroyed"] = {
289901,
},
["Arrivo al Portale"] = {
289907,
453728,
},
["8.2 Nazjatar - PVP"] = {
289908,
},
["Partenza dal Portale"] = {
289909,
453730,
},
["[DNT] Death Countdown"] = {
289919,
},
["Leave Warfront [DNT]"] = {
289921,
},
["Enter Tol Dagor"] = {
289923,
},
["Gigavolt Charge Tank Cover (DNT)"] = {
289930,
},
["Gigavolt Charge Tank Secondary Cover (DNT)"] = {
289934,
},
["Gigavolt Charge Raid Cover (DNT)"] = {
289935,
},
["Cancel Battling Sira Moonwarden [DNT]"] = {
289939,
},
["Polvere Cristallina"] = {
289940,
400063,
472146,
1292553,
1298109,
},
["Player Test"] = {
289942,
},
["Ballista Barrel Safety Check"] = {
289949,
289950,
},
["[DNT] Kill Credit: Anduin's Wrath"] = {
289955,
},
["[DNT] Kill Credit: Dawnsailor"] = {
289956,
},
["[DNT] Kill Credit: Tiffin's Melody"] = {
289957,
},
["[DNT] Kill Credit: The Lionheart"] = {
289958,
},
["[DNT] Abandon"] = {
289962,
397481,
416282,
417206,
420651,
435444,
473058,
1265095,
},
["Raggio dell'Elementale della Marea"] = {
289966,
},
["Teletrasporto: Terrazza"] = {
289977,
},
["[DNT] Teleport to Stormwind Harbor"] = {
289979,
289990,
},
["Turbine Caricato"] = {
289980,
289981,
289983,
289988,
289989,
},
["Fiasca delle Dieci Terre"] = {
289982,
},
["Teletrasporto: Reame degli Spiriti"] = {
289992,
},
["Sanità Mentale - Perdita Ogni Secondo"] = {
289995,
},
["Bulbo Instabile"] = {
289997,
289999,
290004,
290012,
290013,
},
["Regole del Combattimento"] = {
290008,
290009,
290010,
},
["Combustione Bulbo Instabile"] = {
290016,
290017,
},
["Turbato"] = {
290019,
387248,
441224,
460927,
},
["Decreto della Regina: Sovraccarico"] = {
290026,
290027,
},
["Incantamento Primordiale"] = {
290028,
},
["Polvere Crepuscolare"] = {
290031,
},
["Inno dello Zelo"] = {
290032,
},
["Grido Incoraggiante"] = {
290033,
298719,
},
["Annullamento Volo di Frizzapistone"] = {
290034,
},
["Riserva di Gnomeregan"] = {
290039,
},
["Omni Arcano"] = {
290040,
},
["Spazzata di Lancia"] = {
290045,
393426,
},
["Zandalar per sempre!"] = {
290047,
},
["Evocazione: Immagine Prismatica"] = {
290050,
},
["[DNT] Summon Glaive Thrower"] = {
290054,
},
["[DNT] Despawn Glaive Thrower"] = {
290055,
},
["[DNT] Ballista Bolt"] = {
290059,
},
["End All Scenes"] = {
290065,
},
["Stomaco Pieno"] = {
290068,
302936,
},
["Trasformazione della Paura"] = {
290072,
290074,
},
["Cosmetic Spell [Do Not Translate]"] = {
290073,
290191,
290562,
290563,
290653,
290844,
290849,
290850,
290851,
290856,
},
["Frantumazione dell'Iceberg"] = {
290075,
},
["Close Door"] = {
290076,
},
["Move to Zul'jan (DNT)"] = {
290086,
},
["Gelo Lacerante"] = {
290087,
290166,
},
["Recitazione Incantesimo"] = {
290094,
1284779,
},
["Libri Volanti"] = {
290095,
1259827,
1259833,
1303812,
},
["Laser di Difesa"] = {
290104,
},
["Nucleo Purificato"] = {
290113,
361489,
},
["Eject Passenger 3"] = {
290115,
},
["Eject Passenger 4"] = {
290116,
},
["Eject Passenger 5"] = {
290117,
},
["Aspirazione Inchiostro"] = {
290118,
},
["Estrazione Gioiello"] = {
290119,
},
["Concentrazione Luce"] = {
290120,
292371,
292373,
292387,
292389,
292391,
292392,
292393,
292394,
292395,
292396,
292414,
292415,
},
["Ultr4-Costruzione"] = {
290121,
},
["Progetto: Martello da Forgiatore Khaz'goriano"] = {
290124,
},
["Sognatore Silveriano"] = {
290132,
},
["Famiglio Volpino"] = {
290133,
},
["Porcus, Suino della Buona Sorte"] = {
290134,
},
["Boss Emote Passed Points 0 @ Zone [DNT]"] = {
290137,
},
["Fuoco d'Artificio Potente dell'Orda"] = {
290151,
},
["Fuoco d'Artificio del Fiero Leone"] = {
290152,
300368,
307956,
},
["Abandon Quest (No Teleport)"] = {
290153,
},
["Trasmutante Etereo"] = {
290154,
290215,
},
["Cancel Vehicle Auras + No Teleport"] = {
290155,
},
["Area di Tiro"] = {
290162,
},
["Boat Kill Credit"] = {
290168,
290171,
},
["[DNT] Summon Hippogryph"] = {
290170,
},
["Mindwarper Control Visual"] = {
290184,
},
["Camminata di Polpetta"] = {
290185,
},
["Cosmetic - UseStanding Breakable"] = {
290188,
},
["Play RTC: [TDF] Tyrande's Ascension Credit"] = {
290194,
},
["Play RTC: [TDF] Tyrande's Ascension"] = {
290195,
},
["[DNT] Ready Rifle"] = {
290196,
},
["[DNT] Work w/ Wrench"] = {
290197,
},
["Acclamazioni Periodiche"] = {
290198,
290199,
},
["Rimozione Radici Divoranti"] = {
290200,
},
["Fioritura"] = {
290209,
290210,
290211,
413544,
413545,
413547,
413617,
418227,
423710,
423714,
423717,
426692,
428398,
429860,
1246343,
1261171,
1265852,
},
["Fioritura Completa"] = {
290213,
421419,
426775,
426855,
429673,
},
["Benedizione delle Guglie"] = {
290216,
},
["Benedizione Superiore delle Guglie"] = {
290217,
},
["Benedizione Possente delle Guglie"] = {
290220,
},
["Escape from Tol Dagor"] = {
290221,
},
["Azerite Flare Quest Complete"] = {
290222,
},
["Granata di Morbo Atossico"] = {
290225,
},
["Gira!"] = {
290226,
290251,
290262,
290265,
},
["Fronte di Guerra: Battaglia per Rivafosca"] = {
290228,
290253,
},
["Conio"] = {
290234,
290235,
},
["Perizia del Gran Meccanista"] = {
290240,
},
["Sentiero Dorato"] = {
290243,
290244,
},
["Luce del Mare"] = {
290249,
},
["Dono Ancestrale"] = {
290254,
290641,
},
["Meccafantino"] = {
290255,
290256,
},
["Zaino da Fuga Danneggiato"] = {
290259,
},
["Ordigno Inesploso"] = {
290260,
},
["Possesso Elmo"] = {
290261,
359486,
},
["Visuale Jaina"] = {
290269,
},
["Energia Massima"] = {
290275,
1249332,
1249339,
1249340,
1249341,
1249342,
1249343,
1249344,
1249345,
1249347,
1249348,
},
["Ricordo degli Alti Nobili"] = {
290279,
290280,
290283,
},
["Furia della Guerriera della Notte"] = {
290285,
319712,
338295,
},
["Cheering Orcs Retreat (DNT)"] = {
290298,
},
["Horde Cheerers (DNT)"] = {
290299,
},
["[DNT] Vignette Area Triggers"] = {
290301,
290302,
290303,
290304,
290305,
290307,
290310,
290311,
290312,
290313,
290314,
290315,
290316,
290317,
290318,
290319,
290320,
290321,
290860,
290861,
},
["Dispersion Cosmetic"] = {
290325,
},
["Magicala 2.0"] = {
290328,
},
["Estrazione Gemma"] = {
290333,
433397,
436521,
1223467,
},
["Corona dell'Opulenza"] = {
290334,
},
["Sapore della Vittoria"] = {
290337,
290340,
292137,
},
["Wear Winter Veil Hat, Red, Citizens Brigade [DNT]"] = {
290344,
},
["Prova Visuale Scena"] = {
290348,
294056,
},
["Mekkatorque Army (DNT)"] = {
290350,
},
["Frantumazione Ombrosa"] = {
290360,
},
["Frantumazione Velata"] = {
290361,
},
["Ricordi Preziosi del Comandante Risoluto"] = {
290362,
},
["Freno dello Scintillabot"] = {
290363,
},
["Ambra del Tramonto"] = {
290364,
290397,
},
["Zaffiro dell'Acume"] = {
290365,
},
["Venti Gelidi del Comandante"] = {
290366,
},
["Smeraldo del Vigore"] = {
290367,
},
["Diamante del Sostentamento"] = {
290370,
},
["Topazio Stellare"] = {
290371,
},
["Tormalina Crepitante"] = {
290372,
},
["Melma Antimagia"] = {
290374,
},
["[DNT]  Test Aura"] = {
290375,
},
["Benedizione dei Boccioli"] = {
290376,
},
["Rabbia Avventata"] = {
290377,
365187,
369806,
369807,
370094,
},
["Roccia della Vita"] = {
290378,
},
["Teletrasporto: Nuotatore"] = {
290399,
290401,
},
["Teletrasporto: Trasporto"] = {
290419,
},
["AzerMEK Prototype Powerful Spell Ready to Use [DNT]"] = {
290436,
},
["Aura Guardiana di Zekhan"] = {
290440,
},
["Remove Powerful Spell Ready to Use [DNT]"] = {
290442,
},
["Dryad Powerful Spell Ready to Use [DNT]"] = {
290444,
},
["Teletrasporto: Mesa Sguardo Lungo"] = {
290452,
},
["Praise the Sunflower Tracker"] = {
290453,
},
["Keeper of the Grove Powerful Spell Ready to Use [DNT]"] = {
290454,
},
["Slurp Marker Buff [DNT]"] = {
290456,
290458,
},
["Abomination Powerful Spell Ready to Use [DNT]"] = {
290459,
},
["Campione Guerrabot"] = {
290460,
},
["Cazzotto Potente"] = {
290462,
},
["Pergamena Energizzata"] = {
290463,
},
["Disturbatore Guerrabot"] = {
290465,
},
["Retaggio degli Shu'halo"] = {
290470,
291621,
},
["Sanguinaccio d'Orso di Boralus"] = {
290471,
290472,
290473,
},
["Modificatore Blocco"] = {
290475,
},
["Azerite Flare Quest Abandon"] = {
290481,
},
["Azerite Flare Quest Inactive"] = {
290482,
},
["Servizio da Tè Incantevole"] = {
290483,
290790,
291140,
291141,
},
["Imposizione del Protettore"] = {
290492,
315924,
},
["Ancient Shrine Summon Trigger"] = {
290499,
},
["Evocazioni del Santuario Antico"] = {
290503,
},
["Teletrasporto: Volo del Bombardiere"] = {
290509,
},
["Targeting Aura"] = {
290511,
},
["Sfidato di Recente"] = {
290512,
},
["Granulo Antico del Potere"] = {
290513,
290516,
290517,
290518,
},
["Flag Quest - Battletorn Blue"] = {
290520,
},
["Fulminatore 5000"] = {
290524,
290525,
290529,
290560,
290592,
290628,
296296,
},
["Vapore"] = {
290554,
391237,
391238,
},
["[DNT] Summoning"] = {
290559,
},
["Death Knight AI Passives"] = {
290561,
},
["Pezzi Mancanti"] = {
290576,
},
["Coltello di Bwonsamdi"] = {
290578,
},
["Intima Ossessione"] = {
290585,
290589,
1217657,
},
["Fulminatore Instabile"] = {
290587,
290642,
290643,
290651,
293083,
300892,
},
["Kneel + Use"] = {
290590,
},
["Ricaricabot"] = {
290594,
290600,
291809,
298667,
},
["Transmorphed"] = {
290597,
290598,
290883,
290884,
290906,
290907,
290909,
290910,
290916,
290917,
290919,
290920,
290922,
290923,
290925,
290926,
290928,
290929,
290931,
290932,
290934,
290935,
290937,
290938,
290940,
290941,
290943,
290944,
290946,
290947,
290949,
290950,
290952,
290953,
290956,
290957,
290959,
290960,
290962,
290963,
290965,
290966,
290968,
290969,
290974,
290975,
290977,
290978,
290980,
290981,
290983,
290984,
290986,
290987,
290989,
290990,
290992,
290993,
290995,
290996,
290998,
290999,
291001,
291002,
291004,
291005,
291007,
291008,
291010,
291011,
291013,
291014,
291016,
291017,
291019,
291020,
291022,
291023,
291025,
291026,
291028,
291029,
291031,
291032,
291034,
291035,
291037,
291038,
291040,
291041,
291043,
291044,
291046,
291047,
291049,
291050,
291052,
291053,
291055,
291056,
291680,
291681,
291682,
291683,
291684,
291685,
291686,
291687,
291688,
291689,
291690,
291691,
291692,
291693,
291694,
291695,
291696,
291697,
291698,
291699,
291700,
291701,
291702,
291703,
291704,
291705,
291706,
291707,
291708,
291709,
291710,
291711,
291712,
291713,
291714,
291715,
291716,
291717,
291718,
291719,
291720,
291721,
291722,
291723,
291724,
291725,
291726,
291727,
291728,
291729,
291730,
291731,
291732,
291733,
291734,
291735,
291736,
291737,
291738,
291739,
291740,
291741,
291742,
291743,
291744,
291745,
291746,
291747,
291748,
291749,
291750,
291751,
291752,
291753,
291754,
291755,
291756,
291757,
291758,
291759,
291760,
291762,
291763,
291764,
291765,
291766,
291767,
291772,
291773,
291774,
291775,
291776,
291777,
291778,
},
["[DNT] Quest Highlight"] = {
290607,
292026,
},
["Cornofurente del Crociato"] = {
290608,
},
["Gioco dei Gusci di Kojo"] = {
290618,
},
["[DNT] Highlight Me"] = {
290619,
292025,
453948,
},
["Cuori Galleggianti"] = {
290620,
333622,
382291,
},
["Clean Up"] = {
290622,
290708,
344667,
},
["Prigione di Pietra"] = {
290623,
353983,
1304171,
},
["Paralisi Necrotica"] = {
290624,
308511,
},
["Decadenza Strisciante"] = {
290625,
332125,
},
["Ululato Debilitante"] = {
290626,
},
["Mortaio per Fuochi d'Artificio d'Azerite"] = {
290627,
291134,
},
["Storm"] = {
290629,
},
["Earth"] = {
290630,
},
["Fire"] = {
290631,
},
["Choose Weapon (DNT)"] = {
290632,
},
["Ricezione Spada"] = {
290633,
292237,
},
["Stendardo di Guerra dell'Adunata"] = {
290636,
291080,
291082,
291083,
291087,
291098,
291101,
291138,
291139,
},
["Shadow FX"] = {
290639,
},
["Grafica Pioggia Curativa"] = {
290646,
},
["Trigger Player Mirroring"] = {
290647,
},
["Conoscenza Oscura"] = {
290648,
},
["Spawn Jaina Iceberg Client Trigger"] = {
290649,
},
["Mirror Player Appearance"] = {
290652,
},
["Validated Completion Conversation"] = {
290659,
},
["Componenti Sciolti"] = {
290661,
},
["Impatto Scintilla"] = {
290668,
},
["Orgrimmar - Portarle dell'Orda: Zuldazar"] = {
290670,
},
["Cosmetic - Painting Strider"] = {
290672,
},
["Transition Visual 1"] = {
290681,
},
["Affondamento Nave"] = {
290682,
},
["Attivazione Meccanismo di Soccorso"] = {
290683,
},
["Vittoria Cucina Impossibile"] = {
290687,
},
["Luminosità Dorata"] = {
290688,
455486,
},
["Sheep Mod Scale (DNT)"] = {
290689,
},
["Control Stalker Trigger"] = {
290690,
290691,
},
["Channel Gold Visual"] = {
290696,
},
["Mosca Marina Dorata"] = {
290697,
290703,
290707,
},
["Accettazione Smaschera il Falso Boss"] = {
290702,
},
["Potenziatore Mentale Goblin"] = {
290711,
},
["Ghost Visual Spawn Spell"] = {
290717,
355045,
1257709,
1257772,
1262575,
},
["Unità Aerea R-21/X"] = {
290718,
},
["Anello di Fidanzamento d'Azerite"] = {
290719,
},
["Ululato Tonante"] = {
290720,
},
["Mosca Marina Germinante"] = {
290727,
290748,
290750,
},
["Mosca Marina Radiosa"] = {
290728,
290746,
290751,
},
["Ricezione Bastone"] = {
290729,
292698,
},
["No Abilities (DNT)"] = {
290734,
},
["[DNT] Summon Baine"] = {
290735,
291507,
327521,
},
["Permanent Feign Death (Stun, Untrackable, Immune, Special Visual, no movement)"] = {
290736,
},
["Menteschiava"] = {
290743,
298069,
298267,
300054,
},
["Luminosità d'Azerite"] = {
290745,
},
["Luminosità d'Erba"] = {
290747,
},
["Mosca Marina Rigonfia"] = {
290752,
290753,
294199,
294200,
},
["Set Up Fight (DNT)"] = {
290756,
},
["Attacco Orco"] = {
290757,
},
["Summon Orc (DNT)"] = {
290758,
290759,
},
["Cosmetic - Player Wear Radar Dish Helm"] = {
290760,
},
["Evocazione: Costrutto 2"] = {
290765,
},
["Evocazione: Costrutto 3"] = {
290766,
},
["Modalità di Combattimento"] = {
290772,
},
["Modalità di Viaggio"] = {
290775,
},
["Sword Abilities (DNT)"] = {
290780,
},
["Cosmetic - Holo Image"] = {
290781,
},
["Quest Credit: Meet Magni in Nazmir"] = {
290795,
},
["AI Cast Quest Credit: Meet Magni in Nazmir"] = {
290796,
},
["Tutorial - Camera (DNT)"] = {
290798,
290800,
},
["Tutorial - Player Controls (DNT)"] = {
290799,
},
["King Rastakhan P2 -> P3 Conversation [DO NOT TRANSLATE]"] = {
290801,
},
["Tutorial - Objects  (DNT)"] = {
290803,
},
["Tutorial - Turn In Quest  (DNT)"] = {
290804,
},
["Tutorial - Minimap (DNT)"] = {
290805,
},
["Tutorial - Select an Enemy (DNT)"] = {
290806,
},
["Tutorial - Attack an Enemy (DNT)"] = {
290807,
},
["Harbor Ship"] = {
290810,
},
["Hidden Timer Cast [DO NOT TRANSLATE]"] = {
290811,
},
["Harbor Ship Arrive"] = {
290812,
},
["Delirio Cacofonico"] = {
290815,
},
["Evento trigger"] = {
290816,
},
["Ingresso nella Cripta"] = {
290821,
},
["Construction - Gears Visual - Drill Rig"] = {
290823,
},
["Finestra di Costruzione: Torretta delle Fiamme 1"] = {
290824,
},
["Teleport to Anglepoint Finale Loc"] = {
290826,
},
["World State"] = {
290830,
},
["Near Boat"] = {
290836,
},
["AI Cast: Teleport to Uldir"] = {
290840,
},
["Salva/Congeda Famiglio"] = {
290841,
},
["Valuta Contributo (100) - Torretta delle Fiamme 1"] = {
290846,
},
["King Rastakhan P3 -> P4 Conversation [DO NOT TRANSLATE]"] = {
290852,
},
["Creazione Minerale Caldo"] = {
290855,
},
["Ricerca Tesoro"] = {
290857,
290892,
409420,
409422,
409427,
},
["Update Phases / Zone Auras - Demon Creator - Long Range"] = {
290859,
398698,
},
["Schema: Chiave ad Arco Ultr4"] = {
290863,
},
["Incudine da Creazione"] = {
290870,
},
["Sagomatura Metallo"] = {
290874,
291238,
291248,
291251,
},
["Troll Canoe"] = {
290876,
},
["Applica 1 Parti < 10"] = {
290877,
},
["Fuga Glaciale"] = {
290878,
},
["Spark Bot Complete (DNT)"] = {
290882,
},
["Potere Limitato"] = {
290888,
},
["Seduta di Prova"] = {
290891,
},
["Applica 10 Parti (Apparizione)"] = {
290893,
},
["Applica 10 Parti (Rifornitura)"] = {
290894,
},
["Incisione"] = {
290896,
296625,
296646,
296647,
296663,
1237166,
1237167,
1237267,
},
["Corda del Dinosauro"] = {
290897,
},
["Potere dell'Oceano"] = {
290898,
291107,
291108,
297063,
297064,
297065,
297066,
},
["Attenzione!"] = {
290901,
290904,
330552,
330554,
338151,
1301228,
1302370,
},
["DEBUG - Look Right"] = {
290903,
},
["Summon Jenkins (DNT)"] = {
290912,
290913,
},
["Selezione dello Spirito"] = {
290973,
},
["Evocazione: Muro di Collisione"] = {
291059,
291219,
},
["Corrosione della Morte"] = {
291060,
291061,
},
["Annullamento Meccanico"] = {
291065,
291180,
},
["Spirit Event Sender Aura"] = {
291069,
},
["Spirit Event - Kodo"] = {
291070,
},
["Spirit Event - Swoop"] = {
291071,
},
["Spirit Event - Plainstrider"] = {
291072,
},
["Spirit Event - Gazelle"] = {
291073,
},
["[DNT] Dial Visual"] = {
291079,
},
["[DNT] Button Visual"] = {
291081,
},
["Pietra Alchemica Insanguinata"] = {
291084,
},
["Pietra Alchemica Infusa"] = {
291085,
},
["Pietra Alchemica Incisa"] = {
291086,
},
["Occhiali Sintetici Infusi"] = {
291089,
},
["Occhiali Sintetici Incisi"] = {
291090,
},
["Visori Meccanici Infusi"] = {
291091,
},
["Visori Meccanici Incisi"] = {
291092,
},
["Bifocali Bioniche Infuse"] = {
291093,
},
["Bifocali Bioniche Incise"] = {
291094,
},
["Lenti Ortogonali Infuse"] = {
291095,
},
["Lenti Ortogonali Incise"] = {
291096,
},
["[DNT] Cancel Vehicle"] = {
291097,
422607,
1225020,
},
["Impedimento Gigantosauro"] = {
291124,
},
["Visualizzazione Filmato"] = {
291125,
},
["\"Necessity is the MOTHER\" On Abandon"] = {
291131,
},
["Riproduzione Musica"] = {
291152,
291157,
291158,
291159,
291160,
291161,
356122,
},
["Armata"] = {
291154,
453441,
1294843,
},
["Avvio Aggiornamento v2"] = {
291155,
},
["Spawn Loot Rush Pile"] = {
291172,
291173,
291174,
291467,
291471,
},
["Robochiave a Ripetizione Energizzata"] = {
291178,
},
["Chiave Equipaggiata"] = {
291179,
303142,
473144,
},
["Pronto a Trivellare"] = {
291181,
},
["Scrapper Zap Visual"] = {
291187,
},
["Scossa del Riciclatore"] = {
291188,
291190,
292481,
},
["Evocazione: Serradadi Arrugginito"] = {
291189,
},
["Esame Robot"] = {
291192,
},
["Azione di Svolta"] = {
291194,
},
["Creazione 3 Pezzi di Ricambio"] = {
291195,
},
["Caricato con l'Elettricità"] = {
291196,
},
["Finestra di Costruzione: Stazione di Ricarica 1"] = {
291197,
},
["Cosmetic - Raven with Scroll"] = {
291201,
},
["Signor Paguro"] = {
291203,
},
["Lupo Meccanico Ucciso"] = {
291204,
291205,
},
["Attivazioni Console del Portale di Traslocazione"] = {
291209,
},
["Folgoratore al Caffè"] = {
291210,
},
["\"One-Way Ticket to the Heart\" On Abandon"] = {
291211,
},
["Contributo Pezzi di Ricambio (250) - Stazione di Ricarica 1"] = {
291213,
},
["Beccbert"] = {
291214,
},
["Ranetta"] = {
291215,
},
["Contributo Cella d'Energia (1) - Stazione di Ricarica 1"] = {
291216,
},
["Kill Credit: Power/West Console Activated"] = {
291218,
},
["Kill Credit: Targeting/East Console Activated"] = {
291220,
},
["Tè di Miscela d'Azerite"] = {
291221,
},
["Scagliola"] = {
291223,
},
["temp"] = {
291225,
},
["Bombardamento Arcano Selvaggio"] = {
291228,
291229,
},
["Annullamento Reame degli Spiriti"] = {
291232,
},
["Carica Cella d'Energia"] = {
291234,
294527,
},
["\"One-Way Ticket to the Heart\" Wrap Up"] = {
291235,
292384,
292386,
},
["\"One-Way Ticket to the Heart\" Wrap Up, Old Chamber"] = {
291236,
},
["Titanic Forging - Channel Cosmetic"] = {
291240,
},
["Titanic Forging - Bunny Channeler - Periodic Missile Trigger"] = {
291241,
291243,
},
["Trigger Event: Quest \"Tooling Around Vol'dun\""] = {
291242,
},
["Camuffamento di Grizzek"] = {
291244,
},
["Evocazione: Trogg"] = {
291245,
291473,
},
["Force Cast: Self and Summons 1"] = {
291246,
},
["Recuperato"] = {
291254,
},
["Evocazione: Boss Trogg"] = {
291255,
},
["Trogg Caster Passive Visual"] = {
291264,
},
["Dissoluzione Metallo Riscaldato"] = {
291265,
},
["Apparizione Metallo Riscaldato"] = {
291266,
},
["Inseguimento Capo"] = {
291269,
},
["Dissoluzione Incudine Khaz'goriana"] = {
291270,
},
["Effetto Melma Scheletro"] = {
291271,
},
["Attivazione Console"] = {
291272,
444901,
1231394,
},
["Evocazione: Girocottero della Spedizione"] = {
291274,
},
["Verdure Infestate"] = {
291275,
},
["Zucca dei Mogu Infestata"] = {
291277,
},
["Summon NPC"] = {
291279,
294053,
299503,
299897,
300115,
334461,
},
["Cacciatore Akana"] = {
291281,
294052,
},
["Incudine Creata"] = {
291282,
},
["Oily Visual"] = {
291290,
429330,
},
["Raggio della Protezione"] = {
291291,
},
["Evocazione: Metallo Caldo"] = {
291292,
},
["Rinforzato"] = {
291293,
293709,
303952,
409463,
410951,
1278773,
1291104,
1309499,
},
["Decrittazione"] = {
291294,
},
["Mente Protetta"] = {
291295,
},
["Clone Ormhun and Anvil - Therazane's Choice"] = {
291297,
},
["Salmastrite Ardente"] = {
291301,
},
["Therazane Capture Cosmetic"] = {
291302,
},
["Anvil and Ormhun Captured - Quest Complete"] = {
291303,
},
["Salmastrite Ambrata"] = {
291304,
},
["Salmastrite di Giada"] = {
291305,
},
["Salmastrite Azzurra"] = {
291309,
},
["Salmastrite Viola"] = {
291310,
},
["Fornitura Incudine"] = {
291312,
},
["Liberazione Ormhun"] = {
291313,
},
["Free Ormhun - Give Anvil"] = {
291314,
},
["Parti di Robot"] = {
291315,
291333,
291379,
291393,
291997,
},
["Follia: Mormorio Incontrollato"] = {
291317,
},
["Uscita dalla Visione"] = {
291330,
291611,
295020,
295021,
295250,
299193,
470890,
1235231,
1277447,
},
["Follia: Sospettoso"] = {
291337,
},
["Cosmetic - Falconer Aura"] = {
291340,
},
["Follia: Succhiasangue"] = {
291341,
},
["Cosmetic - Altar Aura"] = {
291346,
},
["Staff Abilities (DNT)"] = {
291347,
},
["Cristallo Piazzato"] = {
291350,
},
["Healer Abilities (DNT)"] = {
291352,
},
["Rogue Abilities (DNT)"] = {
291357,
},
["Stealth Rogue Abilities (DNT)"] = {
291358,
},
["Estrazione Salmastrite"] = {
291360,
},
["Politrasmogrificato"] = {
291362,
},
["Incensiere Benedetto dello Spiritista"] = {
291371,
},
["Luce Chiarificatrice"] = {
291374,
},
["Finestra di Costruzione: Trivella 1"] = {
291375,
},
["Contributo Pezzi di Ricambio (25) - Trivella 1"] = {
291377,
},
["Warlords Timewalking Marker"] = {
291378,
295950,
},
["Vomito Scuro"] = {
291382,
},
["[DNT] Boss Emote"] = {
291383,
},
["Contributo Cella d'Energia (1) - Trivella 1"] = {
291385,
},
["Hunter Abilities (DNT)"] = {
291388,
},
["Evocazione: Darius"] = {
291389,
291390,
292331,
},
["Fuoriuscita Scura"] = {
291394,
291400,
},
["Estrazione Cavo Alfa"] = {
291395,
294916,
},
["Raggio Cavo Energizzato"] = {
291397,
291404,
291456,
291459,
292921,
292922,
294960,
294962,
304484,
304486,
304490,
304491,
311328,
},
["Estrazione Cavo Energizzato Completa"] = {
291398,
},
["Detonazione Sinistra"] = {
291406,
},
["[DNT] Cosmetic - Falconer Take Off"] = {
291407,
},
["Aura Detonazione Sinistra"] = {
291408,
},
["Selettore Scuro/Sinistro"] = {
291409,
},
["Meccalberiano"] = {
291410,
},
["Meccalabroniano"] = {
291414,
},
["Meccuccioliano"] = {
291415,
291418,
},
["Scarico Scuro"] = {
291416,
},
["Sbrinata del Vecchio Marinaio"] = {
291417,
},
["Come da Manuale - Annullamento Incantesimo"] = {
291419,
},
["Torrente Ombroso"] = {
291420,
291422,
291423,
291428,
291438,
409612,
409613,
409614,
409615,
409616,
1294023,
},
["Evocazione: Corgi"] = {
291424,
},
["Evocazione: Visuale Banchetto"] = {
291425,
},
["Evocazione: Gallina"] = {
291426,
},
["Evocazione: Vespa"] = {
291427,
},
["Evocazione: Tartaruga"] = {
291429,
},
["Evocazione: Medusa"] = {
291431,
},
["Evocazione: Rospo"] = {
291432,
},
["Collegamento Cavo Alfa"] = {
291433,
},
["Selezione Indizio"] = {
291439,
},
["Tuttologo"] = {
291442,
333910,
},
["Razza Alleata: Troll Zandalari"] = {
291443,
},
["Sicurezza"] = {
291444,
291445,
},
["Annullamento Cavo Energizzato"] = {
291446,
},
["Scintille Cavo Energizzato"] = {
291448,
},
["Scavo Esplorativo"] = {
291454,
297332,
300938,
},
["Missili Cavo Energizzato"] = {
291455,
291457,
292923,
294982,
304485,
304487,
304492,
304493,
311329,
},
["Estrazione Cavo Beta"] = {
291458,
},
["Collegamento Cavo Beta"] = {
291461,
},
["Creazione Sella Malvagia"] = {
291466,
},
["Potion of Concealment (DNT)"] = {
291472,
},
["Vampata Arcana"] = {
291474,
291475,
291476,
291477,
291479,
291480,
1222202,
},
["Colpo Maestro"] = {
291481,
},
["Trappola di Gas"] = {
291482,
},
["[DNT] Summon Zelling's Boat"] = {
291487,
},
["[DNT] Cancel Exclusion Aura"] = {
291488,
},
["[DNT] Exclusion Aura"] = {
291489,
432096,
},
["Meccaracnide Arrugginito"] = {
291492,
},
["Ping - Kill Constructed Object (With Visuals)"] = {
291494,
},
["Start RTC - Gnome Vault"] = {
291496,
296696,
},
["Death Event Manager"] = {
291497,
},
["Resurrect Sanity Energize"] = {
291498,
291499,
},
["[DNT] Ping Baine"] = {
291503,
291840,
291850,
291862,
291889,
292119,
},
["Azione Aggiuntiva: Scarica"] = {
291505,
},
["Guida dell'Antenato"] = {
291508,
305138,
305140,
},
["Cosmetic - Bonfire Aura"] = {
291509,
},
["Perla di Sangue"] = {
291510,
},
["Kill Credit - RTC Finished"] = {
291511,
},
["Zampadura"] = {
291513,
},
["Cometor"] = {
291517,
},
["Difesa M.A.D.R.E."] = {
291518,
},
["Rimozione Difesa M.A.D.R.E."] = {
291519,
},
["Trappola di Scarti"] = {
291524,
291552,
291554,
378041,
396650,
},
["Arancione"] = {
291528,
466242,
},
["Cosmetic - Wave Spawn"] = {
291529,
291539,
291612,
},
["Baoh-Xi"] = {
291533,
},
["Cercaventi di Zaffiro"] = {
291537,
},
["Manta delle Onde dei Liberti"] = {
291538,
},
["Client Scene - Introduzione - Dissolvenza"] = {
291541,
},
["Spirit Sky Visual"] = {
291542,
},
["Zone Aura - Leave the Book"] = {
291546,
},
["Spirito della Primavera"] = {
291547,
},
["Cucciolo di Brulicatore Kor'thik"] = {
291548,
},
["Pungitore del Bagliore d'Ambra"] = {
291549,
},
["Add Key (DNT)"] = {
291550,
},
["Prole di Garalon"] = {
291553,
},
["Esplosione Trappola di Scarti"] = {
291559,
396658,
},
["Cucciolo dell'Orgoglio Vorace"] = {
291560,
},
["Cosmetic - Throw Flowers"] = {
291562,
},
["Evocazione: Terra Schiavizzata"] = {
291563,
},
["Completo di Roadtrogg"] = {
291564,
},
["Balzo nel Riciclatore"] = {
291569,
},
["Cassaforte Chiusa"] = {
291572,
},
["Frantumato dalla Tempesta"] = {
291576,
},
["Esplosione d'Oro"] = {
291578,
},
["Catene dei Makrura"] = {
291581,
},
["Confronting Bwonsamdi"] = {
291583,
},
["Liberato!"] = {
291584,
},
["Mucchio d'Oro"] = {
291586,
434613,
434732,
434771,
434772,
434857,
434871,
437365,
437366,
447105,
451886,
452963,
452965,
452966,
452967,
452968,
452969,
452970,
452971,
457256,
457258,
457259,
1216297,
1227528,
1247249,
1282108,
},
["Servologrammi"] = {
291589,
},
["Rinascita di Hati"] = {
291590,
292689,
},
["Vittima del Riciclatorbot"] = {
291591,
},
["Legame Tonante"] = {
291592,
292690,
},
["Maschera Vudù Incantata"] = {
291593,
},
["Ping Spirit"] = {
291594,
},
["Cancellazione Ricordo"] = {
291595,
},
["Nucleo Energetico 500S-Cibergenico"] = {
291598,
},
["Batteria d'Emergenza"] = {
291600,
},
["Cambiamento di Fase"] = {
291604,
292496,
303037,
305177,
305178,
305410,
305411,
306300,
306632,
313648,
317939,
321775,
413095,
1275542,
1275543,
},
["Cosmetic Look Spell"] = {
291605,
},
["Abbandono del Reame degli Spiriti"] = {
291607,
},
["Purificazione Ricordi"] = {
291610,
471034,
},
["Client Scene - Blood Bolt 01"] = {
291614,
},
["[DNT] Credit - Report to Nathanos"] = {
291616,
},
["Stanza Esplosiva di Bizmo"] = {
291617,
},
["[DNT] Credit - Don't Report to Nathanos"] = {
291618,
},
["Ri-Incantamento"] = {
291620,
},
["Figli del Mare"] = {
291622,
},
["Sciame di Anguille"] = {
291623,
291811,
291830,
291831,
},
["Modificato per Velocità"] = {
291625,
},
["Prototype Dummy Spell"] = {
291627,
},
["Solo un Graffio"] = {
291628,
291843,
342463,
},
["Client Scene - Introduzione - Teletrasporto nella Spedizione"] = {
291641,
},
["Contributo Valuta (100) - Dispositivo di Recupero"] = {
291761,
},
["Pilone di Difesa"] = {
291768,
},
["Finestra di Costruzione: Dispositivo di Recupero Inattivo"] = {
291769,
},
["Processo"] = {
291770,
},
["[DNT] Credit - Clue Found"] = {
291779,
},
["Ri-Incantamento Maschera Vudù Ululante"] = {
291781,
},
["Controllato dalla Visione"] = {
291782,
300686,
300689,
},
["Shift Phase Remove"] = {
291787,
292144,
},
["Chiave della Robobanca"] = {
291788,
},
["Grammofono di Bullonaccio"] = {
291789,
},
["Fibre di Giacca di un Completo Nero"] = {
291797,
},
["Spia dell'Orda"] = {
291798,
},
["Sputo nel Privé"] = {
291803,
},
["Ser Winifred Browne"] = {
291804,
},
["Maestro dell'Ombra O'Flannerty"] = {
291805,
},
["Grant Lazarby"] = {
291806,
},
["Invia"] = {
291808,
464985,
464986,
},
["Timer Evento"] = {
291810,
304938,
},
["Meccanico (Può Essere Riparato)"] = {
291834,
},
["Globo di Plasma"] = {
291835,
291915,
},
["Evocazione: Globo di Plasma"] = {
291837,
},
["Scudo Impenetrabile Organico Arcano"] = {
291838,
},
["[DNT] Horn"] = {
291841,
},
["[DNT] Event - Spawn Zelling"] = {
291842,
},
["Rimozione Vincolamente"] = {
291844,
},
["[DNT] Event - Set Sail"] = {
291846,
},
["Sha Battle Pet AoE Dummy"] = {
291847,
},
["[DNT] Set Sail"] = {
291848,
291849,
},
["Liberazione dalle Catene"] = {
291851,
1287647,
1292525,
1292543,
},
["Sbattere la Porta"] = {
291852,
},
["Necessità di Potere"] = {
291853,
},
["Sostituzione Cella d'Energia"] = {
291854,
300431,
},
["Accettazione \"Svelare il mistero\""] = {
291857,
},
["[DNT] Create Letter"] = {
291858,
},
["[DNT] Holding Letter"] = {
291860,
1285063,
},
["Lancio Meccadolcetto"] = {
291863,
},
["Estrazione dei Makrura"] = {
291866,
},
["Meccadolcetto"] = {
291869,
},
["Evocazione: Mastro Meccanista Granfavilla"] = {
291870,
291871,
298181,
},
["Sporcizia Compattata"] = {
291872,
},
["Calibrazione Propulsori di Volo"] = {
291873,
},
["Evocazione: Gila Intrecciacavi"] = {
291876,
291877,
},
["Detonazione a Impulso"] = {
291878,
},
["Evocazione: Meccarcheologa"] = {
291882,
291883,
291884,
291885,
291911,
291912,
291932,
291933,
291934,
292630,
},
["Invio Cripta Pt3"] = {
291886,
},
["Fuoco a Sinistra"] = {
291887,
},
["[DNT] Create Key"] = {
291888,
},
["[DNT] Carry Derek"] = {
291890,
},
["Destroying"] = {
291891,
},
["By the Book - Story Event - Intro Scene Finale 01"] = {
291894,
},
["By the Book - Story Event - Intro Scene Finale 02"] = {
291895,
},
["By the Book - Story Event - Intro Scene Finale 03"] = {
291896,
},
["Consumo Sanità Mentale"] = {
291897,
291898,
295957,
306358,
307255,
},
["Kill Credit: Find Dorian's Location"] = {
291899,
},
["[DNT] Kill Credit Delay"] = {
291900,
291901,
},
["[DNT] Rumor Conversation"] = {
291902,
},
["[DNT] Hold Crate"] = {
291903,
322437,
365260,
1216276,
1231826,
1254814,
},
["8.2 Junkyard Dungeon - Lieutenant Bot Comsetics"] = {
291904,
},
["Fuoco Frontale"] = {
291905,
},
["Fuoco a Destra"] = {
291906,
},
["By the Book - Story Event - Locked Door Tried"] = {
291913,
},
["By the Book - Story Event - Big Room Entered"] = {
291923,
},
["Minerale d'Azerite"] = {
291924,
},
["Benedizione di Goldrinn"] = {
291927,
},
["Mega-Scossa"] = {
291928,
291939,
292064,
292264,
292267,
},
["Nascosto dalle Cianfrusaglie"] = {
291931,
291937,
291940,
},
["Base della Nuvola di Polvere Terrestre di Uroboro"] = {
291935,
},
["Base della Nuvola di Polvere Arcana di Uroboro"] = {
291936,
},
["Traccia"] = {
291938,
},
["Traccia Questo"] = {
291942,
},
["Apertura Primo Cancello"] = {
291945,
},
["Fiamme degli Sfiati"] = {
291946,
291949,
1219086,
1219087,
},
["Patata al Forno"] = {
291947,
},
["Essenza della Disperazione"] = {
291948,
},
["Eccesso d'Ira Crescente"] = {
291950,
},
["Danneggiamento Cubi"] = {
291951,
295497,
296095,
},
["Distruzione Cubi"] = {
291952,
296096,
},
["Bomba di Cianfrusaglie"] = {
291953,
419926,
419929,
419930,
419931,
},
["Completo di Tuonarocce"] = {
291956,
},
["Teletrasporto: Meccagon (In Salvo)"] = {
291957,
},
["Rumblerocks Spinner Outfit"] = {
291958,
},
["Set Sail Credit"] = {
291960,
},
["Detonazione EMP"] = {
291961,
},
["RP Credit"] = {
291962,
291963,
},
["Tecnologia Furtiva"] = {
291964,
},
["By the Book - Story Event - Viscous Sludges Slain"] = {
291965,
},
["Balzo Esplosivo"] = {
291967,
291972,
291973,
292020,
292022,
292031,
292035,
306001,
306004,
306010,
430687,
},
["Monologo Ripugnante"] = {
291974,
},
["Membrana Ricca di Ossigeno"] = {
291977,
},
["Sellatura"] = {
291979,
291980,
291984,
291990,
297193,
443898,
443899,
},
["Teletrasporto Ultrasicuro: Meccagon"] = {
291981,
291987,
},
["Teletrasporto: Meccagon (Aliante)"] = {
291983,
},
["Aliante d'Emergenza Ultrasicuro"] = {
291985,
},
["Teletrasporto: Meccagon (Cima della Montagna)"] = {
291986,
},
["[DNT] Rope Lead"] = {
291988,
},
["Trasporto Cassetta"] = {
291989,
},
["[DNT] Neigh, You Shall Not Touch"] = {
291991,
},
["The Prison of Ink - Dungeon Controller"] = {
291992,
},
["The Prison of Ink - Dungeon Controller - Rune 01 Activated"] = {
291993,
},
["The Prison of Ink - Dungeon Controller - Rune 02 Activated"] = {
291994,
},
["The Prison of Ink - Dungeon Controller - Rune 03 Activated"] = {
291995,
},
["The Prison of Ink - Dungeon Controller - Rune 04 Activated"] = {
291996,
},
["Indicatore della Partenza"] = {
291998,
},
["The Prison of Ink - Dungeon Controller - Spawn Red Slimes"] = {
292000,
},
["Sentiero Reale"] = {
292002,
},
["Fontana d'acqua"] = {
292003,
},
["Kill Credit - Wrench Bot"] = {
292004,
292007,
},
["By the Book - Story Event - Skeleton Observed"] = {
292005,
},
["By the Book - Story Event - Ink Collected Progression"] = {
292006,
},
["By the Book - Story Event - Ink Collected"] = {
292008,
},
["By the Book - Story Event - Final Room Entered"] = {
292009,
},
["Contratto di Sangue: Carneficina"] = {
292012,
292013,
},
["Kill Credit: Fog Ward 02"] = {
292014,
},
["Client Scene - Introduzione - Nascondi Giocatore"] = {
292016,
},
["Dissolvenza Fantasma"] = {
292019,
},
["Follia: Piedi di Piombo"] = {
292021,
306579,
},
["[DNT] Ping Spectator"] = {
292023,
292024,
292036,
292037,
},
["By the Book - Story Event - Food Eaten"] = {
292028,
},
["Elogio"] = {
292044,
337842,
},
["AOE Kill Credit: Flame Turrets"] = {
292045,
},
["Contribuito alle Torrette delle Fiamme"] = {
292046,
},
["Retaggio di Gilneas"] = {
292047,
313601,
},
["Play 8.1.5 IGC"] = {
292048,
},
["Contribuito alle Stazioni di Ricarica"] = {
292049,
},
["Contribuito alle Trivelle"] = {
292050,
},
["AOE Kill Credit: Charging Stations"] = {
292051,
},
["AOE Kill Credit: Drill Rigs"] = {
292052,
},
["Evocazione: Mascotte del Tecnico della Discarica"] = {
292053,
},
["Equipaggiamento da Guerriero"] = {
292059,
},
["Trappola di Grasso"] = {
292061,
},
["Phase: Robot Pests"] = {
292062,
},
["Avamposto"] = {
292067,
},
["Mulino"] = {
292068,
},
["Fonditore"] = {
292069,
},
["Fucina"] = {
292070,
},
["Launch Buddy Cop"] = {
292071,
},
["Injured Operative Credit"] = {
292073,
},
["Apparizione Tartarughe"] = {
292075,
},
["Cosmetic - Carry Body"] = {
292076,
},
["Grease Trap Ping"] = {
292077,
},
["Controllore Ciarpabot"] = {
292078,
},
["Cavitazione"] = {
292079,
292083,
292084,
416154,
416157,
},
["Globo di Grasso"] = {
292085,
},
["Summon Creature 01 (DNT)"] = {
292086,
},
["Center Rune Bunny - Cosmetic 01"] = {
292087,
},
["Summon Creature 02 (DNT)"] = {
292088,
},
["Summon Creature 03 (DNT)"] = {
292089,
},
["Summon Creature 04 (DNT)"] = {
292090,
},
["Center Rune Bunny - Cosmetic 02"] = {
292092,
},
["Center Rune Bunny - Cosmetic 03"] = {
292093,
},
["Center Rune Bunny - Cosmetic 04"] = {
292094,
},
["Choose Your Class (DNT)"] = {
292097,
},
["Cosmetic - Holy Channel"] = {
292098,
},
["Unable to Choose (DNT)"] = {
292099,
},
["[DNT] Credit - Device Destroyed"] = {
292101,
},
["Pietra del Ritorno dell'Avamposto"] = {
292103,
},
["Cannone del Cacciatore Assassino"] = {
292104,
310444,
},
["Arthur Ventosaldo"] = {
292105,
},
["[DNT] See Meeting"] = {
292107,
296247,
},
["Collect Buff"] = {
292108,
},
["[DNT] Ping Spies"] = {
292110,
},
["Teletrasporto: Torgast"] = {
292112,
},
["In Arrivo"] = {
292113,
292580,
1259001,
1264258,
1264973,
},
["Cassa Luccicante"] = {
292114,
300337,
300344,
300345,
306850,
306851,
306852,
306853,
306854,
},
["No Sinistra"] = {
292122,
},
["No Destra"] = {
292123,
},
["Azerite Individuata"] = {
292124,
},
["Cosmetic - Sacred Flames"] = {
292129,
},
["Biomassa Radiante"] = {
292138,
295412,
},
["Follow Shaw"] = {
292145,
},
["Creazione Clone di Nola"] = {
292147,
},
["Class Bombastic Move (DNT)"] = {
292157,
292160,
292161,
292163,
292165,
292168,
},
["Spina Tossica"] = {
292159,
292162,
292167,
298052,
},
["[DNT] Log Stalker Aura"] = {
292170,
292175,
292185,
},
["Naga Ping"] = {
292184,
},
["Follia: Fuga della Mente Debole"] = {
292186,
},
["Alga Tigre"] = {
292187,
},
["Ping Tempestion"] = {
292188,
},
["Camuffamento di Junkmatt"] = {
292189,
},
["Sludge Boss Cosmetic"] = {
292195,
},
["Class Appearance (DNT)"] = {
292196,
},
["Fermo sul Posto"] = {
292198,
},
["Ripristino Scorta"] = {
292203,
},
["Evocazione: Scoiattolo Curioso"] = {
292204,
},
["Nube Bioluminescente"] = {
292205,
302135,
},
["Laser d'Azerite"] = {
292206,
},
["Laser d'Azerite: Grado 4"] = {
292207,
},
["Condotta Impropria"] = {
292208,
292209,
292210,
292211,
},
["[DNT] Carrying Lumber"] = {
292212,
},
["Escort Trigger"] = {
292213,
},
["Non Svegliare Naralex"] = {
292214,
},
["Reclutamento Seguaci"] = {
292215,
299495,
300117,
},
["Impostazione Salute (Casuale 15%-25%)"] = {
292219,
},
["Richiesta Cure"] = {
292220,
},
["[DNT] Dorian Randomizer"] = {
292221,
},
["Tempo di Taco"] = {
292228,
},
["[DNT] Complete"] = {
292231,
292233,
292456,
297460,
297461,
418275,
420656,
467524,
1258849,
},
["Antenne Bioelettriche"] = {
292232,
292247,
297932,
305330,
305405,
305406,
},
["Esplosione Litoranea"] = {
292234,
},
["Client Scene - Outro - Apparizione Avatar"] = {
292236,
},
["Boss 1 Pietra"] = {
292239,
},
["Entomofobia"] = {
292240,
},
["Apparizione Cosmetica"] = {
292241,
},
["Follia: Trucco dell'Occhio"] = {
292244,
},
["Impulso Bioelettrico"] = {
292245,
292246,
},
["Play RTC: Magni Meets MOTHER"] = {
292249,
292250,
292262,
295216,
295217,
},
["Rimozione Incoscienza"] = {
292251,
},
["Power Drain [DNT]"] = {
292252,
296385,
},
["Pronto per Mangiare"] = {
292253,
440177,
},
["Apparizione Ragno del Sangue"] = {
292254,
},
["Eccesso Oscuro"] = {
292260,
292261,
},
["Lancio Guscio di Tartaruga"] = {
292263,
292287,
},
["Reazione all'Attivazione della Console"] = {
292265,
},
["Incoscienza"] = {
292268,
322694,
385634,
393433,
395118,
413959,
1269489,
1270354,
},
["Fase 0 - Selezione Acqua"] = {
292271,
305285,
},
["Fase 0 - Selezione Fuoco"] = {
292272,
},
["Fase 0 - Selezione Terra"] = {
292273,
},
["Rescue Ping"] = {
292281,
292289,
},
["Fase 1 - Selezione Acqua"] = {
292283,
},
["Fase 1 - Selezione Fuoco"] = {
292284,
},
["Fase 1 - Selezione Terra"] = {
292285,
},
["Fase 1 - Nessuna Selezione"] = {
292286,
},
["[DNT] Chatty Arthur 01"] = {
292288,
},
["Protocollo: Novantanove"] = {
292290,
},
["No Melee"] = {
292291,
},
["Damage Self 1%"] = {
292292,
},
["Ping Mylune"] = {
292296,
},
["Fase 2 - Reimpostazione Selezioni"] = {
292298,
},
["[DNT] Chatty Arthur Force Cast 01"] = {
292299,
},
["[DNT] Chatty Arthur 02"] = {
292302,
},
["[DNT] Chatty Arthur Force Cast 02"] = {
292303,
},
["[DNT] Chatty Arthur 03"] = {
292304,
},
["[DNT] Chatty Arthur Force Cast 03"] = {
292305,
},
["Sguardo dalle Profondità"] = {
292307,
305403,
},
["A Test of Quills - Rune 01 Active Cosmetic (DNT)"] = {
292308,
},
["Morte dalle Profondità"] = {
292310,
293001,
453916,
},
["Tutorial (DNT)"] = {
292311,
292312,
292313,
292383,
292482,
292556,
292562,
296195,
299142,
300260,
303214,
303236,
303237,
303238,
316377,
316454,
316505,
316809,
},
["Evocazione: Capo Tribù"] = {
292314,
},
["Capo Tribù è Vicino"] = {
292315,
},
["Dissoluzione nel Sangue"] = {
292316,
324504,
},
["By the Book - Outro - Trigger Roar"] = {
292318,
},
["By the Book - Outro - Avatar Formed"] = {
292319,
},
["Contratto di Sangue: Guardia del Sangue"] = {
292320,
292321,
},
["Contratto di Sangue: Oblio"] = {
292322,
292323,
},
["Piccolo Folgoratore del Riciclatore"] = {
292325,
},
["Scrapper Zap Small Visual"] = {
292326,
},
["A Test of Quills - Miju Trial Cosmetic"] = {
292328,
},
["A Test of Quills - Blood Cosmetic"] = {
292329,
},
["Piazzamento Ricettacolo dei Drust Pieno"] = {
292338,
},
["Richiamo Stanley"] = {
292339,
},
["Niente Aereo"] = {
292341,
},
["[DNT] Summon Ulfar"] = {
292346,
},
["[DNT] Maintain Summon"] = {
292347,
292411,
292434,
294871,
324142,
463040,
1300724,
1300725,
},
["Amalgamazione"] = {
292351,
305291,
308407,
359977,
},
["Supercollisore"] = {
292352,
292353,
292366,
292367,
297944,
},
["[DNT] Completion Visuals"] = {
292354,
292379,
},
["Attivazione Portale di Traslocazione"] = {
292355,
302470,
},
["[DNT] Credit - Mission Started"] = {
292356,
},
["[DNT] Deplete Energy One-Shot"] = {
292357,
},
["[DNT] Positive Area Trigger"] = {
292358,
},
["Abbraccio di Akunda"] = {
292359,
292474,
},
["Abbraccio di Bwonsamdi"] = {
292360,
292380,
},
["Abbraccio di Pa'ku"] = {
292361,
292463,
},
["Abbraccio di Gonk"] = {
292362,
},
["Abbraccio di Kimbul"] = {
292363,
292473,
},
["Abbraccio di Krag'wa"] = {
292364,
292486,
},
["Sigillatura dell'Incubo"] = {
292365,
},
["Battle Ring Gang Defeated Credit"] = {
292369,
},
["Ingranaggio Meccanico Brevettato di Pascal-R3"] = {
292372,
},
["[DNT] Grant Energy, Summon Critter"] = {
292376,
},
["[DNT] Negative Area Trigger"] = {
292377,
},
["[DNT] Pretty Plant"] = {
292381,
},
["Rimozione dallo Scenario"] = {
292382,
306688,
315326,
346586,
},
["[DNT] Credit - Mission Completed"] = {
292390,
},
["[DNT] Upside-Down Web"] = {
292397,
},
["[DNT] Upside-Down Bang"] = {
292398,
},
["[DNT] Upside-Down Turn In"] = {
292399,
},
["[DNT] Upside-Down Incomplete"] = {
292400,
},
["Nello Scenario"] = {
292401,
401255,
},
["[DNT] Bang Keys"] = {
292403,
},
["Kill Credit: Waygate Activated"] = {
292405,
},
["Manta delle Onde degli Ankoan"] = {
292407,
},
["Bocciolo di Roccia"] = {
292408,
},
["Bacio del Serpente"] = {
292409,
},
["Bocciolo del Re"] = {
292410,
},
["[DNT] Summon Wicker Beast"] = {
292412,
292435,
},
["8.1.5 Brawler's Guild - Boss - Spymaster - Clue Spawn 1. Cast"] = {
292413,
},
["[DNT] Ping Doggo"] = {
292416,
292452,
292453,
292454,
292455,
},
["Manta Rigonfia Azshariana"] = {
292419,
},
["[DNT] Area Trigger Aura"] = {
292420,
292430,
312900,
411778,
414049,
416558,
416813,
},
["[DNT] Enter Ping"] = {
292421,
},
["[DNT] Leave Ping"] = {
292422,
},
["Radice di Fango"] = {
292423,
},
["Foglia di Mare"] = {
292424,
},
["Fiormarea"] = {
292425,
},
["[DNT] Start Ping"] = {
292428,
},
["Aggiunta allo Scenario"] = {
292429,
1286248,
},
["Anims: Run/Fly/Swim/Walk/Sprint -> Stand"] = {
292432,
},
["Fallimento Scenario"] = {
292436,
},
["Chiusura Scenario"] = {
292438,
},
["Kill Credit: Find a Recipe"] = {
292440,
},
["Ricoperto di Grasso"] = {
292443,
},
["Blue - Base"] = {
292447,
},
["Increment Jaina Flying Ship Stalkers [DNT]"] = {
292448,
},
["Ispirazione Virtuosa"] = {
292460,
},
["Finestra di Costruzione: Missione Trivella"] = {
292464,
},
["Cappello da Mago"] = {
292466,
},
["[DNT] Boat Stops"] = {
292471,
},
["Finestra di Costruzione: Pista"] = {
292476,
},
["Contribuito alla Pista"] = {
292477,
},
["Contributo Pezzi di Ricambio (25) - Pista"] = {
292478,
},
["Contributo Cella d'Energia (1) - Pista"] = {
292479,
},
["Evocazione: Segugio di Scarti Energizzato"] = {
292480,
294016,
},
["Construction - Gears Visual - Charging Station"] = {
292484,
},
["Kill Credit and Clone Events"] = {
292487,
293975,
},
["AOE Kill Credit: Racetrack Generator"] = {
292488,
},
["Abbraccio del Loa"] = {
292492,
292751,
292752,
296451,
},
["Defeated Knockback"] = {
292499,
292506,
},
["Crate Defense Ring"] = {
292502,
},
["Crate Defense Ring Sanctuary"] = {
292504,
},
["Fluido per Pulizie"] = {
292507,
},
["Quest Ping [DNT]"] = {
292508,
},
["8.0 Carry Goblin Battery"] = {
292509,
},
["Evocazione: Aviatore"] = {
292511,
292512,
},
["Mechagon - Weaponbuilder Minigame Tracking Aura"] = {
292513,
},
["Trigger Remove Batteries"] = {
292514,
},
["Trigger Remove Explosives"] = {
292515,
},
["Trigger Remove Cogs and Springs"] = {
292516,
},
["Trigger Remove Volatile Liquid"] = {
292517,
},
["Remove a Stack of Mechagon- Weaponbuilder Minigame Tracking Aura"] = {
292518,
},
["Trigger Cogs and Springs Visual"] = {
292519,
},
["Lancio Pignoni e Molle"] = {
292520,
},
["Trigger Explosives Visual"] = {
292521,
},
["Trigger Batteries Visual"] = {
292522,
},
["Trigger Volatile Liquid Visual"] = {
292523,
},
["Lancio Batterie"] = {
292524,
},
["Lancio Liquido Instabile"] = {
292525,
},
["Weapon Table Visual 1"] = {
292527,
},
["Weapon Table Visual 2"] = {
292528,
},
["Weapon Table Visual 3"] = {
292529,
},
["Mechagon - Weaponbuilder Minigame Skaggit - Comment Aura"] = {
292530,
},
["Necessario Ingrediente C"] = {
292531,
},
["Necessario Ingrediente B"] = {
292532,
},
["Necessario Ingrediente A"] = {
292533,
},
["Necessario Ingrediente D"] = {
292534,
},
["Retaggio di Gnomeregan"] = {
292536,
296926,
},
["Correspondence Collected Credit"] = {
292537,
292564,
},
["Mount Construction Tracking Quest 1"] = {
292538,
300599,
},
["Alliance Intro (DNT)"] = {
292539,
292798,
292831,
},
["[DNT] Elemental Channel Wind"] = {
292540,
},
["[DNT] Elemental Channel Log Carry"] = {
292541,
},
["Lanterna della Festa del Nomade"] = {
292544,
},
["[DNT] Carry Metal Bars"] = {
292545,
},
["[DNT] Throw Barrel"] = {
292547,
300991,
},
["[DNT] Picked Anduin's Wrath"] = {
292550,
},
["[DNT] Picked Dawnsailor"] = {
292551,
},
["[DNT] Picked Tiffin's Melody"] = {
292552,
},
["[DNT] Picked The Lionheart"] = {
292553,
},
["Turno di Arthur"] = {
292559,
292561,
292583,
},
["Stretta Devastante"] = {
292563,
292565,
292566,
292570,
292571,
292572,
301141,
},
["Tragico Lamento"] = {
292574,
},
["Punto di Vista Diverso"] = {
292577,
},
["Particelle Energizzate"] = {
292585,
},
["Cosmetic Energized"] = {
292588,
},
["Cosmetic Hologram Energized"] = {
292591,
},
["Guscio di Ferro"] = {
292592,
343062,
},
["Energia Rubata"] = {
292597,
292605,
},
["[DNT] Name Ship Convo"] = {
292602,
},
["Ping Tess"] = {
292603,
296498,
296500,
296501,
296505,
},
["Follia: Annegamento"] = {
292612,
},
["Contributo Valuta (20) - Tutorial Trivella"] = {
292614,
},
["[DNT] Placeholder RTC"] = {
292615,
292616,
298475,
321981,
372733,
},
["On Second Quest Backup"] = {
292617,
},
["Contributo Valuta (1) - Tutorial Trivella"] = {
292618,
},
["Reform FX"] = {
292619,
},
["Trivella Completata"] = {
292620,
},
["Razza Alleata: Umani di Kul Tiras"] = {
292621,
},
["Play RTC: [HIR] Hati's Rebirth Credit"] = {
292622,
},
["Play RTC: [HIR] Hati's Rebirth"] = {
292623,
},
["Evocazione: Alaria"] = {
292631,
292632,
},
["Ping Alarian"] = {
292634,
},
["Missili Fulminanti"] = {
292637,
292638,
},
["Riformazione Hati"] = {
292639,
292660,
},
["Trasformazione Spirito di Hati"] = {
292642,
},
["Tempesta dei Nembi"] = {
292648,
295157,
295812,
},
["Rinforzo Addomesticamento Hati"] = {
292651,
},
["Pioggia dei Nembi"] = {
292652,
},
["Destroy Items (DNT)"] = {
292656,
},
["Formazione"] = {
292661,
359199,
436997,
},
["Leaky Gunpowder Barrel (DNT)"] = {
292662,
292674,
},
["Formato"] = {
292665,
},
["Follia: Esposto"] = {
292667,
},
["Consegna Speciale di Ricket"] = {
292671,
292672,
293066,
293069,
466453,
467787,
467788,
471522,
471530,
},
["Contributo Valuta (75) - Tutorial Trivella"] = {
292676,
},
["Martello delle Pelli Tonanti"] = {
292677,
292686,
293073,
293076,
},
["Cancel Leaky Gunpowder Barrel (DNT)"] = {
292678,
},
["Delormi Teleport Cosmetic 01"] = {
292679,
},
["Delormi Teleport Cosmetic - Spawn Point"] = {
292680,
},
["Sanità Mentale Perduta"] = {
292681,
420067,
},
["Delormi Teleport Cosmetic 02"] = {
292682,
},
["Delormi - Shadowy Ghost Visual 01 (DNT)"] = {
292683,
},
["Delormi - Shadowy Ghost Visual 02 (DNT)"] = {
292684,
},
["Delormi - Shadowy Ghost Visual 03 (DNT)"] = {
292685,
},
["Delormi - Shadowy Ghost Visual 04 (DNT)"] = {
292687,
},
["Forza Missione"] = {
292688,
},
["Campo di Annullamento"] = {
292693,
292695,
292719,
303141,
303848,
303850,
304374,
1256010,
1269640,
},
["Evocazione: Microbot Protettore"] = {
292694,
292697,
},
["Lama della Furia"] = {
292705,
},
["Blue - V1"] = {
292706,
},
["Blue - V2"] = {
292707,
},
["Blue - V3"] = {
292708,
},
["Two Handed Mace Abilities (DNT)"] = {
292709,
},
["Raffica d'Energia"] = {
292713,
368076,
368077,
368243,
404807,
},
["Indagine druidica"] = {
292715,
292940,
},
["Giallo - Base"] = {
292723,
},
["Giallo - V1"] = {
292724,
},
["Giallo - V2"] = {
292725,
},
["Giallo - V3"] = {
292726,
},
["Rosso - Base"] = {
292727,
},
["Rosso - V1"] = {
292728,
},
["Rosso - V2"] = {
292729,
},
["Rosso - V3"] = {
292730,
},
["Essenza di Titanassalto"] = {
292731,
},
["Evocazione: Essenza di Hati"] = {
292732,
292762,
292787,
292789,
292791,
292793,
},
["Delormi Right Herself (DNT)"] = {
292735,
},
["[DNT] Brewing Storm"] = {
292737,
},
["Modalità D.I.F.F.I.C.I.L.E."] = {
292741,
292744,
292745,
292746,
292747,
292750,
292781,
292782,
292783,
292784,
292805,
292806,
296468,
296469,
297139,
297140,
},
["Maintained Summon Guardian - Delormi (DNT)"] = {
292743,
},
["Summon Guardian - Delormi (DNT)"] = {
292749,
},
["Ricezione Mazza a Due Mani"] = {
292753,
},
["Annullamento Evocazione Hati"] = {
292754,
},
["Ricezione Archibugio da Caccia"] = {
292755,
},
["Spedizione Scontri tra Mascotte: Stratholme"] = {
292759,
302082,
},
["Essenza di Veglia dell'Aquila"] = {
292761,
},
["Delormi Close Portal (DNT)"] = {
292765,
},
["Ricucire il tempo: Riparazione Fenditura di Delitha"] = {
292766,
},
["Ricucire il tempo: Filo Sincronico di Delormi"] = {
292767,
},
["Create Delormi's Thread - (DNT)"] = {
292768,
},
["A Stitch in Time - Delormi's Synchronous Thread - Effect (DNT)"] = {
292770,
},
["Essenza di Tuono dell'Elekk"] = {
292786,
},
["Essenza di Cannone Anticinghiale"] = {
292788,
},
["Essenza di Morso del Serpente"] = {
292790,
},
["Essenza di Sacrificio di Hati"] = {
292792,
},
["Risveglio dei Granchi"] = {
292795,
},
["Delormi Cast Teleport Spell (DNT)"] = {
292796,
},
["Teleport to Caverns of Time - Cosmetic"] = {
292797,
},
["Ritardo Tutorial Movimento"] = {
292799,
},
["TUTORIAL (DNT)"] = {
292802,
292803,
299429,
},
["Occultamento Altri Personaggi"] = {
292804,
447535,
1323026,
1323028,
1328516,
},
["Cancel Skull Aura"] = {
292807,
},
["Meccanoriginatore"] = {
292808,
303155,
},
["Azzeramento Timer"] = {
292809,
},
["Migrazione Granchio"] = {
292811,
},
["Ripulitura Migrazione"] = {
292812,
},
["Delormi - Cosmetic Aura (DNT)"] = {
292814,
},
["Volo con Piumotto"] = {
292819,
292827,
},
["Time Rift Cast - Beam"] = {
292820,
},
["Confusione Mentale"] = {
292826,
1216901,
},
["Infusione delle Ombre"] = {
292828,
},
["End"] = {
292829,
293109,
},
["[DNT] Failsafe Rowboat"] = {
292830,
},
["[DNT] Rowboat Failsafe"] = {
292832,
292833,
},
["Teletrasporto: Piano A"] = {
292835,
298271,
},
["Teletrasporto: Piano B"] = {
292836,
},
["Teletrasporto: Piano C"] = {
292837,
},
["Teletrasporto: Piano D"] = {
292838,
},
["Teletrasporto: Piano E"] = {
292839,
},
["Teletrasporto: Piano F"] = {
292840,
},
["Teletrasporto: Boss Piano A"] = {
292842,
},
["Teletrasporto: Boss Piano B"] = {
292843,
},
["[DNT] Ship Blessing"] = {
292845,
},
["Seam Stress - Delormi Freed (DNT)"] = {
292851,
},
["Aiuto!"] = {
292853,
292854,
434379,
434386,
},
["Reprogramming Complete Credit"] = {
292855,
},
["Seam Stress - Trigger Portal Rift"] = {
292861,
},
["[DNT] Phasing Dummy Aura"] = {
292864,
},
["Evocazione: Neri"] = {
292865,
301804,
301805,
},
["Scudo Cronale"] = {
292868,
},
["Home Sweet Home Ping"] = {
292869,
},
["Trasformazione Infinita"] = {
292871,
},
["Neri Ping"] = {
292872,
},
["Attacco Melma"] = {
292873,
},
["Individuazione Bersaglio Melma"] = {
292874,
},
["Passivo Melma"] = {
292876,
},
["Evocazione: Lumaca Blu"] = {
292877,
},
["Return to Main"] = {
292879,
},
["Debugging Complete"] = {
292881,
},
["Debugging Feathers"] = {
292882,
},
["Morso dello Squalo Balena"] = {
292883,
},
["Equipaggiamento"] = {
292885,
315271,
419696,
419717,
},
["In Attesa di Comandi"] = {
292886,
},
["Evocazione: Melma Affamata"] = {
292887,
},
["Portal Effect: Zuldazar"] = {
292890,
},
["Strizzatura"] = {
292897,
297272,
317175,
},
["Estrazione Cavo Delta"] = {
292905,
},
["N-RG1A 100"] = {
292906,
},
["Tocco del Vuoto Gelido"] = {
292908,
},
["Sovraccarico del Sistema!"] = {
292915,
474437,
},
["Errore 37"] = {
292916,
},
["Premere un Tasto Qualsiasi"] = {
292917,
294076,
},
["Collegamento Cavo Delta"] = {
292918,
},
["Svuotamento Cache"] = {
292919,
},
["Riavvio Sistema"] = {
292920,
},
["Cosmetic Spirit Hold"] = {
292928,
},
["[DNT] Teleport: Stranglethorn Vale"] = {
292929,
},
["[DNT] Teleport: Un'goro"] = {
292933,
},
["[DNT] Kill Credit: Follow the Spirit"] = {
292934,
},
["Delormi - Teleport Player Home (DNT)"] = {
292936,
},
["Terreno d'Ombrogelo"] = {
292939,
},
["Cosmetic Spirit Hold - Giant"] = {
292941,
},
["Filo Sincronico"] = {
292946,
},
["Modello: Filo Sincronico"] = {
292948,
},
["Cosmetic - Channel Arcane"] = {
292949,
397427,
},
["[DNT] Teleport: Val'sharah"] = {
292953,
},
["Illusione: Coniglio"] = {
292954,
},
["[DNT] Teleport: Zuldazar"] = {
292955,
},
["Illusione: Fuochi d'artificio"] = {
292956,
},
["[DNT] Flag Tracking Quest"] = {
292967,
302859,
302863,
308236,
327078,
327079,
344139,
344141,
348442,
362556,
367037,
386172,
387546,
387958,
390535,
390536,
390538,
390539,
390544,
390545,
390547,
390549,
390551,
390553,
390595,
390598,
390600,
390601,
390603,
390604,
390605,
390606,
390607,
390608,
399693,
406027,
412509,
418513,
427188,
427305,
427317,
427463,
427466,
427482,
427483,
427650,
431630,
432323,
432825,
432827,
434965,
434966,
434967,
434968,
442539,
442800,
442906,
442910,
443731,
443748,
443749,
443751,
443752,
443753,
443754,
448395,
448396,
448397,
474659,
474662,
1218009,
1221192,
1240887,
1276764,
1278247,
1278248,
1282580,
1285939,
1285940,
1285941,
1285942,
1289835,
1289836,
1289837,
1289838,
1289839,
1289840,
1289841,
1289842,
1289843,
1289844,
1289845,
1289846,
1291675,
1302382,
1302383,
1306397,
1306398,
1306399,
1306400,
1306401,
1306402,
1306403,
1306404,
1306405,
1306406,
1306407,
1306408,
},
["Acqua Bollente"] = {
292970,
},
["Manifestazione Vile - Emersione"] = {
292973,
},
["Hysteria Exclusion Aura"] = {
292976,
},
["Scarico della Stanza"] = {
292978,
},
["Individuatore Potenza"] = {
292979,
325852,
331565,
},
["Discepolo di N'zoth"] = {
292981,
292982,
307234,
307235,
},
["[DNT] Feed Direhorn"] = {
292983,
292988,
295503,
295598,
},
["In viaggio con Piumotto"] = {
292984,
},
["[DNT] Add 250 Rep"] = {
292986,
},
["[DNT] Add 500 Rep"] = {
292987,
},
["Creazione Razze Primordiali"] = {
292989,
},
["[DNT] Intro Complete"] = {
292992,
},
["Creazione Codice di Dungard"] = {
292995,
},
["Eruzione Dissennante"] = {
292996,
294957,
294963,
295076,
295079,
295414,
295416,
302145,
316307,
316308,
},
["Richiamo Neri"] = {
292997,
292998,
292999,
295268,
295269,
305307,
306847,
},
["Level 1 Aura"] = {
293002,
},
["Level 2 Aura"] = {
293003,
},
["Level 3 Aura"] = {
293004,
},
["Level 4 Aura"] = {
293005,
},
["Level 5 Aura"] = {
293006,
},
["Naso sul Terreno"] = {
293009,
},
["Tap List: Force Cast Aura"] = {
293010,
341835,
351514,
352905,
360924,
},
["I Can Drain This Scraphound [DNT]"] = {
293011,
},
["Portale: Ambasciata di Roccavento"] = {
293013,
1242136,
},
["Cassa dell'Armeria"] = {
293018,
},
["Dono Imperituro di Azeroth"] = {
293019,
294650,
294653,
294655,
294951,
295872,
298080,
298081,
298278,
298279,
298280,
},
["Essenza di Cuorfiamma"] = {
293020,
},
["Richiamo Vim"] = {
293021,
293213,
293243,
},
["Richiamo Poen"] = {
293022,
293212,
293234,
},
["Selezione Amico"] = {
293023,
},
["Resistenza di Obleron"] = {
293025,
298370,
298383,
303846,
308205,
347943,
352100,
},
["Resistenza di Obleron x2"] = {
293026,
},
["Resistenza di Obleron x3"] = {
293027,
},
["Protezione Incrollabile"] = {
293030,
296003,
296004,
296031,
296032,
299538,
299539,
299540,
299541,
299544,
310422,
310426,
},
["Impulso di Soppressione"] = {
293031,
296203,
300009,
300010,
},
["Invocazione della Protettrice della Vita"] = {
293032,
296213,
296214,
296220,
296221,
299510,
299511,
299512,
299513,
299520,
299521,
299943,
299944,
},
["Giudizio di Meccagon"] = {
293033,
301013,
301014,
301017,
301018,
301019,
301057,
301074,
},
["Trascinamento della Melma"] = {
293034,
293497,
},
["Divoramento Bersaglio"] = {
293035,
},
["N-RG1A 100 - Bobina Elettromagnetica"] = {
293038,
},
["Consumato dalla Lumaca"] = {
293040,
},
["Dragon Flying (DNT)"] = {
293043,
},
["Bastone Rotto"] = {
293045,
},
["Shrines - Fixed Cosmetic Transition"] = {
293046,
},
["[DNT] Hatchling Growth Bar"] = {
293047,
},
["Consegna Pelli al Giocatore"] = {
293049,
},
["Scoiattolo Terrorizzato"] = {
293051,
},
["Falciata Irrequieta"] = {
293052,
},
["Spina Tagliente"] = {
293053,
374619,
},
["Individuazione Algoritmo"] = {
293056,
294313,
},
["[DNT] Kill Credit: Play"] = {
293059,
},
["Swap Auras on Corpse"] = {
293060,
352912,
},
["Detonazione d'Energia"] = {
293062,
360644,
385959,
448219,
1224809,
1242273,
},
["Mura Sgretolate"] = {
293063,
293064,
293065,
},
["Modello: Martello delle Pelli Tonanti"] = {
293067,
},
["Cella d'Energia Caricata"] = {
293070,
},
["Impronta di Zampa Sospetta"] = {
293071,
368125,
},
["PNG Benevoli"] = {
293077,
},
["SQUEAK!"] = {
293078,
},
["[DNT] Create Fruit"] = {
293079,
},
["[DNT] Kill Credit: Treat"] = {
293080,
},
["[DNT] AICast Pet"] = {
293082,
},
["In Sella al Grifone"] = {
293087,
293092,
},
["In Sella ad Aviash"] = {
293096,
},
["Ingresso alla Gara"] = {
293103,
293324,
293374,
293375,
293376,
293377,
293378,
293379,
},
["Altri Veicoli"] = {
293114,
293182,
293183,
293185,
},
["Build-a-pet - Summon unit 1"] = {
293120,
},
["Racetrack: Console 1 - Ride Aura"] = {
293122,
},
["Racetrack: Console 1 - Reverse Cast Ride Aura"] = {
293124,
},
["Tamburo della Forza Primordiale"] = {
293135,
},
["Sottoprocedura: Velocizzazione"] = {
293136,
},
["Velocizzato"] = {
293142,
},
["Karr il Terribile"] = {
293150,
},
["Remove Aura-Learn Special Recipes - Make Some Noise"] = {
293161,
},
["Racetrack: Summoned Vehicle - Reverse Cast Ride Aura"] = {
293162,
},
["Racetrack: Vehicle - Ride Aura"] = {
293163,
},
["Aspiratinche"] = {
293171,
293172,
293178,
293303,
293547,
293556,
293773,
},
["Rimozione Potenziamenti Armatura"] = {
293188,
},
["Start Tracing"] = {
293224,
},
["Raggio Oculare 2.0"] = {
293227,
293230,
293335,
293371,
},
["Exit Vehicle (Ping Summons)"] = {
293228,
},
["Uscita Veicolo (Console 1 - Teletrasporto)"] = {
293235,
},
["Uscita Veicolo (Console 1 - Azzeramento Mondo di Gioco)"] = {
293236,
},
["Evocazione: Cisterna di Tinche"] = {
293249,
},
["Una Tartaruga Ha Raggiunto l'Acqua!"] = {
293252,
},
["Inizio Gara"] = {
293258,
322251,
374088,
374091,
374143,
374144,
374182,
374183,
374244,
374246,
374412,
374414,
374592,
374593,
374825,
375236,
375261,
375262,
375356,
375358,
375477,
375479,
375810,
376062,
376195,
376366,
},
["Conduttura di Selezione delle Tinche"] = {
293260,
},
["Personaggio Delegato (Console 1)"] = {
293265,
343957,
},
["Selezione Veicolo in Corso"] = {
293318,
},
["Personaggio Delegato (Console 2)"] = {
293327,
},
["Personaggio Delegato (Console 3)"] = {
293328,
},
["Personaggio Delegato (Console 4)"] = {
293329,
},
["Personaggio Delegato (Console 5)"] = {
293330,
},
["Personaggio Delegato (Console 6)"] = {
293333,
},
["Personaggio Delegato (Console 7)"] = {
293334,
},
["Personaggio Delegato (Console 8)"] = {
293336,
},
["Racetrack: Console 2 - Ride Aura"] = {
293337,
},
["Racetrack: Console 3 - Ride Aura"] = {
293338,
},
["Racetrack: Console 4 - Ride Aura"] = {
293340,
},
["Racetrack: Console 5 - Ride Aura"] = {
293341,
},
["Racetrack: Console 6 - Ride Aura"] = {
293342,
},
["Racetrack: Console 7 - Ride Aura"] = {
293343,
},
["Racetrack: Console 8 - Ride Aura"] = {
293344,
},
["Racetrack: Console 2 - Reverse Cast Ride Aura"] = {
293345,
},
["Racetrack: Console 3 - Reverse Cast Ride Aura"] = {
293346,
},
["Racetrack: Console 4 - Reverse Cast Ride Aura"] = {
293347,
},
["Racetrack: Console 5 - Reverse Cast Ride Aura"] = {
293348,
},
["Racetrack: Console 6 - Reverse Cast Ride Aura"] = {
293349,
},
["Racetrack: Console 7 - Reverse Cast Ride Aura"] = {
293350,
},
["Racetrack: Console 8 - Reverse Cast Ride Aura"] = {
293351,
},
["Uscita Veicolo (Console 2 - Teletrasporto)"] = {
293353,
},
["Uscita Veicolo (Console 3 - Teletrasporto)"] = {
293355,
},
["Uscita Veicolo (Console 4 - Teletrasporto)"] = {
293356,
},
["Uscita Veicolo (Console 5 - Teletrasporto)"] = {
293357,
},
["Uscita Veicolo (Console 6 - Teletrasporto)"] = {
293358,
},
["Uscita Veicolo (Console 7 - Teletrasporto)"] = {
293359,
},
["Uscita Veicolo (Console 8 - Teletrasporto)"] = {
293360,
},
["Uscita Veicolo (Console 2 - Azzeramento Mondo di Gioco)"] = {
293363,
},
["Uscita Veicolo (Console 3 - Azzeramento Mondo di Gioco)"] = {
293364,
},
["Uscita Veicolo (Console 4 - Azzeramento Mondo di Gioco)"] = {
293365,
},
["Uscita Veicolo (Console 5 - Azzeramento Mondo di Gioco)"] = {
293367,
},
["Uscita Veicolo (Console 6 - Azzeramento Mondo di Gioco)"] = {
293368,
},
["Uscita Veicolo (Console 7 - Azzeramento Mondo di Gioco)"] = {
293369,
},
["Uscita Veicolo (Console 8 - Azzeramento Mondo di Gioco)"] = {
293370,
},
["Fine Gara (Mondo di Gioco)"] = {
293388,
},
["Ipnosi Prismatica"] = {
293404,
},
["Livello 1"] = {
293406,
},
["Livello 2"] = {
293407,
},
["Livello 3"] = {
293408,
},
["Livello 4"] = {
293409,
},
["Livello 5"] = {
293410,
},
["Cancel Level Selection Auras"] = {
293411,
},
["Bobina Elettromagnetica 1 Blu - Area"] = {
293415,
},
["Carica 1"] = {
293417,
},
["A Savage Path Through Time: On Aura Removed Start Quest"] = {
293440,
},
["Essenza dell'Oceano"] = {
293455,
293459,
293464,
293465,
293468,
293475,
293478,
293488,
293489,
},
["Bobina Elettromagnetica 2 - Area"] = {
293457,
},
["Carica 2"] = {
293460,
},
["Bobina Elettromagnetica 3 - Area"] = {
293466,
},
["Carica 3"] = {
293471,
},
["Bobina Elettromagnetica 4 - Area"] = {
293476,
},
["Racetrack: Finish (Area Trigger)"] = {
293481,
},
["Vilscatto Potenziato Razzo"] = {
293482,
293595,
},
["Pista: Traguardo (Controllo Risultati)"] = {
293484,
},
["Stordito!"] = {
293485,
316298,
316326,
},
["Pista: Traguardo (Posto 1)"] = {
293486,
},
["Detonazione Ciclonica"] = {
293491,
},
["Fanatismo Neonato"] = {
293503,
},
["Livello 6"] = {
293508,
},
["Manifestazione degli Incubi"] = {
293509,
293517,
293701,
303585,
303609,
303610,
303612,
},
["Puzza di Pesce"] = {
293511,
},
["Dematerializzatore Armonico"] = {
293512,
306393,
312058,
},
["Pista: Traguardo (Posto 2)"] = {
293515,
},
["Pista: Traguardo (Posto 3)"] = {
293518,
},
["Pista: Traguardo (Posto 4)"] = {
293520,
},
["Pista: Traguardo (Posto 5)"] = {
293521,
},
["Pista: Traguardo (Posto 6)"] = {
293522,
},
["Pista: Traguardo (Posto 7)"] = {
293523,
},
["Pista: Traguardo (Posto 8)"] = {
293524,
},
["Rubino Infranto"] = {
293527,
},
["Sparizione Veicoli dalla Pista"] = {
293530,
},
["Friend Aura"] = {
293532,
},
["Lampreda Aspirante Catturabile"] = {
293537,
},
["Ricarica della Corsa Bruciasfalto"] = {
293548,
},
["Giovane Tortolliano - Salve"] = {
293552,
},
["Carica Karr"] = {
293574,
},
["Affondo Selvaggio"] = {
293580,
341349,
},
["Scia di Fuoco"] = {
293594,
},
["Comunione con Elune"] = {
293603,
},
["Essenza della Rabbia"] = {
293614,
293615,
},
["Ossigenazione Automatica"] = {
293620,
},
["Pietra del Trasporto di Silas"] = {
293642,
},
["Acque Turbinanti"] = {
293656,
},
["Tentacoli Elettrici"] = {
293657,
293659,
452868,
452883,
452887,
},
["Risonanza Instabile: Tempesta"] = {
293661,
},
["Risonanza Instabile: Oceano"] = {
293662,
},
["Risonanza Instabile: Vuoto"] = {
293663,
},
["Autonomia Neurale"] = {
293664,
},
["Scintilla Invadente"] = {
293666,
293830,
293835,
293839,
293841,
},
["Sparizione Oculus"] = {
293668,
},
["Esplosione Mina della Rovina"] = {
293669,
},
["Lamacatena"] = {
293670,
},
["Occhiali dei Pesci Segreti"] = {
293671,
293698,
293713,
293715,
293719,
293740,
293768,
293769,
293770,
293772,
303719,
303728,
},
["Teletrasporto: Accampamento dei Naufraghi"] = {
293675,
},
["Teletrasporto: Xibala (Alleanza)"] = {
293676,
},
["Teletrasporto: Emporio degli Scambiascaglie"] = {
293679,
},
["Teletrasporto: Percorso di Nesingwary"] = {
293681,
},
["Teletrasporto: Giardino dei Loa"] = {
293682,
},
["Teletrasporto: Isola delle Fauci"] = {
293684,
},
["Teletrasporto: Tempio del Profeta"] = {
293686,
},
["Teletrasporto: Gran Sigillo"] = {
293687,
},
["Teletrasporto: Mugambala"] = {
293688,
},
["Teletrasporto: Kraal delle Bestie da Guerra"] = {
293689,
},
["Teletrasporto: Xibala (Orda)"] = {
293690,
},
["Teletrasporto: Zeb'ahari"] = {
293693,
},
["Rinfodero Lame Rotanti"] = {
293706,
},
["Struzzi Meccanici Inarrestabili"] = {
293711,
},
["Presa Pesce"] = {
293714,
293771,
300924,
345056,
391129,
1295441,
1310280,
1310292,
},
["Generatore Interno"] = {
293717,
293718,
},
["Chiazza di Olio"] = {
293723,
},
["Messa a Punto"] = {
293729,
293926,
301714,
460116,
465953,
},
["Individuatore Nutrimento Mucofago"] = {
293775,
},
["Anodized Coilbearer Visual"] = {
293782,
304275,
},
["Ping for Collection"] = {
293783,
},
["[DNT] Turn Statue"] = {
293786,
},
["Scala -15%"] = {
293787,
},
["Suono dell'Ottovolante - Lento"] = {
293788,
},
["Suono dell'Ottovolante - Medio"] = {
293789,
},
["Suono dell'Ottovolante - Veloce"] = {
293790,
},
["Suono dell'Ottovolante - Molto Veloce"] = {
293791,
},
["Suono dell'Ottovolante - Ascesa"] = {
293792,
},
["Suono dell'Ottovolante - Freno"] = {
293793,
},
["Suono dell'Ottovolante - Inizio"] = {
293794,
},
["Fiala delle Cure Continue di Silas"] = {
293795,
},
["Corruzione oscura"] = {
293796,
293924,
},
["Suono dell'Ottovolante - Azzeramento Totale"] = {
293797,
},
["Teletrasporto: Forte Vittoria"] = {
293799,
},
["Teletrasporto: Presidio di Camporosso"] = {
293800,
},
["Glifo - Acume di Dalaran"] = {
293801,
},
["Teletrasporto: Rovine di Zul'jan"] = {
293802,
},
["Teletrasporto: Rovine di Zo'bal"] = {
293803,
},
["Teletrasporto: Conca Nera"] = {
293804,
},
["Cancel Theramore Time Travelling [DNT]"] = {
293806,
},
["Testimonianza della Distruzione di Theramore"] = {
293807,
398925,
},
["Detonazione dell'Essenza"] = {
293808,
293923,
359565,
359618,
361519,
369297,
369299,
392268,
396187,
417402,
430835,
},
["Teletrasporto: Baia dei Legnomorto"] = {
293811,
},
["Teletrasporto: Santuario dei Devoti"] = {
293812,
},
["Teletrasporto: Avamposto delle Sabbie Arse"] = {
293813,
},
["Teletrasporto: Porto di Frangipietra"] = {
293815,
},
["Teletrasporto: Santuario di Vorrik"] = {
293816,
},
["Teletrasporto: Rifugio dei Tortaka"] = {
293817,
},
["Teletrasporto: Rifugio dei Vulpera"] = {
293818,
},
["Teletrasporto: Tempio di Akunda"] = {
293820,
},
["Teletrasporto: Ogniporto"] = {
293821,
},
["Suono dell'Ottovolante - Discesa Ripida"] = {
293823,
},
["Gnomebot Coil Visual"] = {
293824,
},
["Overengineered Coilbot Visual"] = {
293825,
},
["Cancel Viewing Destruction [DNT]"] = {
293826,
398926,
},
["Giga-Batosta"] = {
293827,
},
["Nutrimento Mucofago 1"] = {
293828,
},
["Toa Spell Ping"] = {
293829,
},
["Double Vision Aura"] = {
293831,
294990,
294991,
},
["Lightning Orb Visual"] = {
293832,
},
["Scudo ad Arco"] = {
293833,
},
["Locus della Tempesta"] = {
293834,
293855,
},
["Locus dell'Oceano"] = {
293836,
293857,
},
["Locus del Vuoto"] = {
293837,
293860,
},
["Teletrasporto: Avamposto di Krazzfrazz"] = {
293842,
},
["Teletrasporto: Baia dei Pescafango"] = {
293843,
},
["Teletrasporto: Avamposto degli Arialesta"] = {
293844,
},
["Teletrasporto: Riva Boscosa"] = {
293845,
},
["Teletrasporto: Presidio dell'Impiccato"] = {
293846,
},
["Teletrasporto: Accampamento del Mercante"] = {
293847,
},
["Teletrasporto: Presidio di Arom"] = {
293849,
},
["Teletrasporto: Collefalco"] = {
293850,
},
["Roller Coaster Sound - Dummy"] = {
293851,
},
["Attivazione Scoiattolo Anti-Uomo"] = {
293854,
},
["Teletrasporto: Altura del Sorvegliante"] = {
293856,
},
["Scoiattolo Anti-Uomo"] = {
293861,
},
["Aumento!"] = {
293862,
},
["Leaving Spell Ping"] = {
293863,
},
["Comunione con la Madre Terra"] = {
293864,
},
["Mina della Rovina"] = {
293867,
},
["Evocazione: Microbot Potenziatore"] = {
293868,
293869,
},
["Teletrasporto: Portoponte"] = {
293870,
},
["Teletrasporto: Punto del Naufrago"] = {
293872,
},
["Teletrasporto: Guadobasso"] = {
293873,
},
["Campo di Potenziamento"] = {
293874,
293886,
},
["Teletrasporto: Rifugio dei Kennings"] = {
293875,
},
["Teletrasporto: Tenuta dei Norwington"] = {
293876,
},
["Teletrasporto: Rifugio dei Chigliatori"] = {
293877,
},
["Teletrasporto: Presidio di Pugnosaldo"] = {
293879,
},
["Teletrasporto: Avamposto di Troncosecco"] = {
293880,
},
["Teletrasporto: Mercato di Ventosaldo"] = {
293881,
},
["Teletrasporto: Colle Vigile"] = {
293882,
},
["Teletrasporto: Ghiacciaio Calante"] = {
293883,
},
["Teletrasporto: Tana del Lupo"] = {
293885,
},
["Sequestrato"] = {
293892,
},
["Suono dell'Ottovolante - Discesa"] = {
293897,
},
["Slime Cosmetic"] = {
293898,
},
["Clear EdgeGlow"] = {
293901,
},
["Spada e Scudo Ereditari"] = {
293902,
},
["Sword and Shield Abilities (DNT)"] = {
293903,
},
["Teletrasporto: Presidio degli Zannapietra"] = {
293904,
},
["Teletrasporto: Pascolo di Crestacolle"] = {
293905,
},
["Teletrasporto: Promontorio dei Maglioferreo"] = {
293906,
},
["Teletrasporto: Caverna della Bonaccia"] = {
293907,
},
["Teletrasporto: Forte di Zannaguerra"] = {
293908,
},
["Teletrasporto: Radura degli Zannafuriosa"] = {
293909,
},
["Teletrasporto: Veduta dei Cercatori"] = {
293910,
},
["Teletrasporto: Forte Daelin"] = {
293912,
},
["Teletrasporto: Borgo della Macina"] = {
293913,
293918,
},
["Teletrasporto: Flussomorto"] = {
293914,
},
["Teletrasporto: Distilleria dei Mildenhall"] = {
293916,
},
["Teletrasporto: Varcamarea"] = {
293917,
},
["Perdita d'Energia"] = {
293921,
1219227,
1228079,
},
["Re degli Scarti"] = {
293922,
},
["[DNT] Auto-Complete"] = {
293927,
},
["Velocizzazione"] = {
293930,
293938,
299588,
367561,
434415,
446764,
450453,
453617,
468246,
472457,
1260647,
},
["Inanis Spell Ping"] = {
293942,
},
["Pozione della Prosperità di Silas"] = {
293945,
293946,
},
["Scorticamento del Vuoto"] = {
293954,
350159,
451435,
},
["Immobilizzato dall'Ombra"] = {
293955,
},
["Pietrafauce"] = {
293956,
294113,
294114,
},
["Vitalità Aumentata"] = {
293958,
},
["Prosciugamento Vitalità"] = {
293960,
293961,
293962,
293963,
293964,
293966,
294008,
294010,
},
["Evocazione: Scartobot Energizzato"] = {
293972,
},
["Garrosh: Evocazione Veicolo"] = {
293973,
},
["Base Choice (DNT)"] = {
293974,
},
["Evento dello Spirito - Gazzella"] = {
293976,
},
["Evento dello Spirito - Zampalunga delle Pianure"] = {
293977,
},
["Evento dello Spirito - Avvoltoio"] = {
293983,
},
["Evento dello Spirito - Kodo"] = {
293984,
},
["Magia Arcana Ereditaria"] = {
293987,
},
["Arcane Abilities (DNT)"] = {
293989,
},
["Rifle Abilities (DNT)"] = {
293993,
},
["Razzo Altamente Esplosivo"] = {
293996,
303157,
},
["Carillon del Cercatore"] = {
294001,
},
["Creazione Tamburi"] = {
294002,
},
["Partenza Favorevole"] = {
294004,
},
["Maschera Antigas dei Trogg"] = {
294006,
},
["Lancio Razzi Altamente Esplosivi"] = {
294015,
},
["Vitalità Destabilizzata"] = {
294017,
},
["Elmetto da Trogg 1"] = {
294019,
300624,
},
["Evocazione: Roboanimale Energizzato (Meno)"] = {
294021,
},
["Evocazione: Scartobot Energizzato (Meno)"] = {
294023,
},
["Evocazione: Microbot Energizzato (Meno)"] = {
294024,
},
["Ricoperto di Olio"] = {
294025,
},
["Soffio d'Olio"] = {
294026,
},
["Impostazione Salute (Casuale 75%-100%)"] = {
294030,
},
["Testa di Scintille"] = {
294033,
},
["Arrabbiato!"] = {
294036,
472335,
},
["Capovolta Ondeggiante"] = {
294037,
},
["Drago Carnivoro Reale"] = {
294038,
},
["Granchio Vilschiocco"] = {
294039,
},
["Teletrasporto: Antro di Neltharion (Scenario CdA)"] = {
294040,
295056,
295069,
},
["Rimozione Spada e Scudo"] = {
294045,
},
["Reset Player (DNT)"] = {
294046,
},
["Evocazione: Guardiano Corna Nere"] = {
294048,
},
["Cosmetic - Stunned Breakable"] = {
294049,
},
["Cosmetic - Stunned Breakable (Lower Visual)"] = {
294050,
},
["Carrosplosione"] = {
294051,
},
["Robot Morto"] = {
294054,
},
["Teletrasporto: Fuori dal Metasogno di Smeraldo"] = {
294057,
},
["Razzi Altamente Esplosivi"] = {
294058,
294098,
304319,
396183,
466314,
473436,
473438,
473440,
},
["Evocazione: Segugio di Scarti Energizzato (Meno)"] = {
294059,
},
["Sussurri di N'zoth"] = {
294060,
300734,
300736,
321426,
},
["Beccata in Volo"] = {
294061,
294064,
294073,
},
["Evocazione: Scartobot Energizzato (Élite - Testa di Scintille)"] = {
294062,
},
["Carrot Daggers Visual Aura"] = {
294067,
},
["Rigurgito di Carote Nocivo"] = {
294070,
},
["Magia in Mischia Ereditaria"] = {
294074,
},
["Magical Melee Abilities (DNT)"] = {
294075,
},
["Second Choice (DNT)"] = {
294077,
},
["Svuotamento Cache!"] = {
294078,
},
["PvP Supply Drop Open - Horde Wins (Nazmir)"] = {
294079,
},
["Riavvio del Sistema!"] = {
294080,
},
["PvP Supply Drop Open - Horde Wins (Stormsong)"] = {
294081,
},
["PvP Supply Drop Open - Horde Wins (Tiragarde)"] = {
294082,
},
["PvP Supply Drop Open - Horde Wins (Vol'dun)"] = {
294083,
},
["PvP Supply Drop Open - Horde Wins (Zuldazar)"] = {
294084,
},
["PvP Supply Drop Open - Alliance Wins (Nazmir)"] = {
294085,
},
["PvP Supply Drop Open - Alliance Wins (Stormsong)"] = {
294086,
},
["PvP Supply Drop Open - Alliance Wins (Tiragarde)"] = {
294087,
},
["PvP Supply Drop Open - Alliance Wins (Vol'dun)"] = {
294088,
},
["PvP Supply Drop Open - Alliance Wins (Zuldazar)"] = {
294089,
},
["Rimozione Magia in Mischia"] = {
294090,
},
["Occhio non vede, tentacolo non duole"] = {
294092,
},
["Paladin Abilities (DNT)"] = {
294093,
294149,
},
["Missili di Carote"] = {
294094,
294095,
294099,
294102,
},
["Energia in Eccesso"] = {
294096,
1292280,
1297959,
1297960,
1297965,
},
["N-RG1A 100 - Danni Periodici"] = {
294097,
},
["Dissanguato"] = {
294100,
328897,
356372,
1300794,
1300797,
},
["[DNT] Communing with Jani Clean-up"] = {
294106,
},
["Fauci Metalliche"] = {
294107,
298894,
331548,
},
["Lamazooka"] = {
294108,
},
["Sigillo Fessura"] = {
294116,
294118,
294125,
294132,
294595,
},
["Pietra degli Elementi"] = {
294117,
},
["Visore della Primogenita"] = {
294130,
},
["Squadra Rossa"] = {
294136,
295934,
295935,
},
["Armamenti di Obleron"] = {
294138,
362182,
},
["Tamburi Artigianali"] = {
294139,
294344,
},
["Abbraccio della Follia"] = {
294140,
294141,
295026,
},
["Forza Primordiale: Rapidità del Felino"] = {
294142,
},
["Meccafelino X-995"] = {
294143,
},
["Abilità del Paladino Ereditarie"] = {
294144,
},
["Third Choice (DNT)"] = {
294145,
},
["Rimozione Abilità del Paladino"] = {
294146,
},
["Commento Robochiave"] = {
294147,
},
["Final Reset Player (DNT)"] = {
294150,
},
["Sparizione ed Evocazioni"] = {
294153,
},
["Forza Primordiale: Furia della Bestia"] = {
294155,
},
["Vacuità Soverchiante"] = {
294157,
294158,
},
["Forza Primordiale: Resistenza della Tartaruga"] = {
294161,
},
["Forza Primordiale: Brutalità del Pipistrello"] = {
294163,
},
["Anims: Run/Fly/Swim -> Walk"] = {
294164,
},
["Forza Maledetta"] = {
294165,
355062,
358260,
},
["Portale per la Realtà"] = {
294166,
},
["Forza Primordiale"] = {
294168,
371577,
},
["Tiro Critico"] = {
294171,
336048,
355069,
},
["Meatball - Howl"] = {
294172,
},
["Carica Colossale"] = {
294173,
295932,
295933,
468884,
468904,
468912,
468926,
468929,
},
["Risveglio dal Vuoto"] = {
294176,
294191,
294196,
},
["Rifiuto Fiammeggiante"] = {
294180,
294227,
},
["Controllo Melma Affamata"] = {
294182,
},
["Slot Barra 01"] = {
294184,
},
["Cortocircuito"] = {
294185,
297127,
297128,
},
["Jury - Swear In"] = {
294186,
294487,
},
["Teletrasporto del Crepuscolo"] = {
294188,
},
["Slot Barra 02"] = {
294189,
},
["Slot Barra 03"] = {
294190,
},
["Apprendimento Incantesimo Slot 02"] = {
294192,
295573,
},
["Puntatore Laser per Meccafelino"] = {
294193,
},
["Abilità col Bastone"] = {
294194,
295658,
},
["Scossa Elettrostatica"] = {
294195,
1229510,
},
["Spezzamondi d'Ossidiana"] = {
294197,
},
["Soffio di Vapore Nascosto"] = {
294198,
294201,
294212,
294215,
294267,
294270,
294272,
},
["Fiala Disintossicante"] = {
294202,
},
["Fuoriuscita di Pittura"] = {
294205,
295370,
},
["Piccolo Nefarian"] = {
294206,
},
["Tintinno"] = {
294211,
},
["Sogno del Vuoto"] = {
294218,
},
["Energy Cell Drained [NOT USED]"] = {
294223,
},
["Urto del Crogiolo"] = {
294226,
294232,
294657,
},
["Portal Cosmetic"] = {
294229,
},
["Dottie"] = {
294231,
},
["Controllo Scarico Batteria"] = {
294233,
},
["Attivazione Torre di Sicurezza"] = {
294235,
},
["Intreccio Oscuro"] = {
294236,
},
["Dipinto d'Arancione"] = {
294248,
},
["Dipinto di Blu"] = {
294249,
406953,
},
["Dipinto di Verde"] = {
294250,
318198,
406954,
},
["Parti Rubate Depredate"] = {
294251,
},
["Crescita dell'Albero"] = {
294252,
},
["Carne Essiccata Elettrificata"] = {
294253,
},
["Pietra Scintillante Carica"] = {
294254,
},
["Protocollo dei Ferrospina"] = {
294255,
294936,
294939,
294940,
294941,
294942,
294943,
294944,
295522,
},
["Palla di Gomma"] = {
294256,
294710,
294712,
295535,
295538,
},
["Fez Elettrotessuto"] = {
294257,
},
["Successful Remove Aura Visual [DNT]"] = {
294258,
294259,
294260,
294261,
296620,
},
["Esposizione Frigida"] = {
294265,
296570,
300549,
},
["[DNT] Working"] = {
294268,
294269,
294528,
},
["Pedata"] = {
294271,
},
["Lumaca di Mare Viscida"] = {
294274,
},
["Lontra Viscida"] = {
294275,
},
["Piovra Viscida"] = {
294276,
},
["Aringa Viscida"] = {
294277,
},
["Anguilla Viscida"] = {
294278,
},
["Cacciacupa Viscido"] = {
294279,
},
["Paguro Eremita Viscido"] = {
294280,
},
["Trasporto Cassa (Gnomo)"] = {
294281,
},
["Balzo Artigliato"] = {
294283,
294284,
294286,
},
["Reazione della Giuria"] = {
294285,
},
["[DNT] Suntouched"] = {
294287,
},
["Scarto di Processo"] = {
294290,
294291,
1213148,
1213149,
},
["Ottenimento Vitalità"] = {
294295,
},
["Spezie Segrete"] = {
294296,
295694,
298397,
313174,
},
["Furto Pantaloni"] = {
294300,
},
["Furto Armatura"] = {
294301,
301067,
301069,
472906,
1219443,
},
["Passo dell'Ombra"] = {
294302,
294303,
294304,
294353,
294541,
294993,
295002,
297100,
363976,
},
["Furto Guanti"] = {
294306,
},
["Furto Scarpe"] = {
294307,
},
["Armatura Rubata"] = {
294308,
},
["Generic Pet Trigger - 120s"] = {
294309,
},
["Battle Pet - Generic - Jump Charge"] = {
294310,
},
["Cernia Luminescente"] = {
294314,
},
["Anguilla Luminescente"] = {
294318,
},
["Medusa Luminescente"] = {
294319,
},
["Teletrasporto: Antico Riposo"] = {
294321,
},
["Enchants - Weapon - Gun - LIA"] = {
294322,
},
["Ritrovamento Thisalee"] = {
294323,
},
["Mega Trivella"] = {
294324,
1215409,
1215410,
},
["Spinta Petulante"] = {
294325,
},
["Essenza della Vivacità"] = {
294331,
},
["Arpione Scheggiato"] = {
294338,
295188,
295189,
295241,
295295,
295405,
},
["Essenza del Vigore"] = {
294340,
},
["Immersione Frammenti"] = {
294348,
},
["Rifiuti Instabili"] = {
294349,
},
["Immersione Schegge"] = {
294350,
},
["Evocazione: Antenato Capo Tribù"] = {
294352,
294357,
294358,
294359,
},
["Jury - Reaction - Interruption"] = {
294355,
},
["Tinche in Scatola"] = {
294360,
},
["Ondata della Sofferenza"] = {
294362,
336262,
},
["Seguire le Tracce"] = {
294364,
294382,
294452,
294457,
},
["Clacson Strombazzante"] = {
294367,
294374,
},
["Melone"] = {
294368,
294370,
294379,
294419,
},
["Enchants - Weapon - Knife - Swords - LIA"] = {
294372,
},
["Fiamma Spiritica"] = {
294375,
},
["Tossina della Vedova"] = {
294376,
},
["Talismano Antico dei Tauren"] = {
294378,
},
["Guida a Casa"] = {
294381,
295555,
},
["Aliante dell'Alleanza"] = {
294383,
},
["Aliante dell'Orda"] = {
294384,
},
["Turno di Thisalee"] = {
294385,
294386,
294390,
},
["Appunti di Ricerca Luminosi"] = {
294387,
},
["[DNT] Ping Direhorn - Place Bribe"] = {
294388,
},
["Bomba Ragnatela"] = {
294391,
294398,
294403,
439838,
439990,
439992,
449804,
451609,
451610,
454316,
1219640,
},
["Grix Cosmetic Roar"] = {
294392,
},
["Zak'aal Cosmetic Roar"] = {
294394,
},
["[DNT] Dummy Periodic Self Ping - Check for Grass"] = {
294395,
},
["Idrofilia"] = {
294396,
},
["[DNT] Dummy Periodic"] = {
294397,
},
["Enchants - Weapon - Fist - LIA"] = {
294400,
},
["Raffica Discordante"] = {
294401,
294402,
294405,
},
["Globo di Terminus"] = {
294410,
},
["Bombasqualo G99.99"] = {
294420,
302861,
},
["Enchants - Weapon - Axe - LIA"] = {
294421,
},
["Carne Rigonfia"] = {
294422,
298372,
},
["Esplosione Carne Rigonfia"] = {
294423,
},
["Trascinamento Occhitruci"] = {
294425,
294474,
},
["Evocazione: Worgen"] = {
294426,
301798,
},
["Kill Credit: Ma'haat Arm Open"] = {
294427,
},
["Enchants - Weapon - Mace - LIA"] = {
294428,
},
["Regrowing - Visual"] = {
294429,
},
["NPC Interact Aura"] = {
294433,
425841,
},
["Jury - Mumble Loop - Aura - Sound Only"] = {
294435,
},
["Burning Cosmetic"] = {
294436,
},
["Rutto di Fiamma"] = {
294438,
},
["Malvagio Assassino"] = {
294440,
},
["Nutrimento Mucofago 2"] = {
294442,
},
["Nutrimento Mucofago 3"] = {
294443,
},
["Nutrimento Mucofago 4"] = {
294445,
},
["Judge - Gavel"] = {
294446,
},
["Avvicinamento Lupo"] = {
294450,
},
["Minaccia Rilevata"] = {
294455,
294739,
294740,
401078,
},
["Rete Uncinata"] = {
294456,
},
["Desincronizzazione"] = {
294458,
294478,
362313,
},
["Trascinato"] = {
294461,
317436,
352684,
353255,
},
["Deterioramento da Immersione"] = {
294462,
},
["Bottino 1"] = {
294463,
},
["Bottino 2"] = {
294464,
},
["Bottino 3"] = {
294465,
},
["Bottino 4"] = {
294466,
},
["Allontanamento di Rupert"] = {
294476,
},
["Pensiero Distaccato"] = {
294477,
294483,
},
["Lama Rotante Equipaggiata"] = {
294486,
294703,
},
["Bersaglio Disponibile"] = {
294489,
294490,
344516,
},
["Sabbia in Fase"] = {
294493,
},
["Fight Start - Sound Only"] = {
294494,
},
["Tumulto"] = {
294497,
294498,
391572,
},
["Furto del Tempo"] = {
294499,
294500,
294502,
},
["Evocazione: Cuccioli di Leproratto"] = {
294501,
},
["Corruzione Stagnante"] = {
294503,
294504,
},
["Fiamme della Natura"] = {
294509,
294581,
294583,
294866,
},
["Lancio Meloni"] = {
294511,
},
["Evocazione: Mercante"] = {
294512,
},
["Cancel NRG-100 Auras"] = {
294513,
},
["Squarcio Oscuro"] = {
294515,
299615,
473023,
473629,
473631,
},
["Incubo Eruttante"] = {
294516,
},
["Ruggito Fasico"] = {
294517,
},
["[DNT] Chained"] = {
294520,
294521,
326527,
326529,
342630,
},
["Set: Abiti dei Combattenti"] = {
294522,
294523,
},
["[DNT] Ball Visual"] = {
294524,
},
["Rinforzi d'Ossidiana"] = {
294525,
},
["Cavallo dell'Alleanza"] = {
294529,
296275,
},
["Nova della Detonazione d'Anima"] = {
294533,
},
["PvP Rune Rejuv Visual"] = {
294534,
},
["Essenza Riforgiata"] = {
294536,
},
["Movement Aura - Cancelled When Player Moves"] = {
294538,
},
["Movement Aura - Cancelled When Player STOPS Moving"] = {
294539,
},
["Lubrificante \"Atossico\""] = {
294540,
},
["Inseguimento!"] = {
294543,
},
["Forza!"] = {
294544,
},
["Frenesia!"] = {
294546,
375359,
},
["Inizio Promemoria Movimento"] = {
294547,
},
["Fiamme della Fornace"] = {
294549,
294557,
297854,
301299,
301876,
},
["Chiave ad Arco Tempestosa"] = {
294554,
294556,
294558,
294559,
},
["Mantenimento: Corna Nere"] = {
294555,
},
["[DNT] Hatchling Daily Tracking Quest"] = {
294560,
},
["Verga da Rabdomante"] = {
294562,
344590,
348708,
},
["Potenziamento Mentale"] = {
294565,
},
["PvP Rune Cooldown Reset Visual"] = {
294566,
},
["Presenza Rinvigorente di Mylune"] = {
294567,
},
["Zannaferrea del Signore delle Bestie"] = {
294568,
},
["Lupo da Guerra del Signore delle Bestie"] = {
294569,
},
["Primo Giorno"] = {
294570,
},
["Spruzzo Consumante"] = {
294573,
},
["Controllore della Stanza dei Portali"] = {
294574,
},
["Passavarchi"] = {
294575,
294596,
294612,
294614,
344157,
347617,
347618,
347619,
347620,
350397,
360808,
360810,
1256011,
1269641,
},
["Aculei di Obleron"] = {
294578,
298363,
298379,
303842,
347944,
352102,
},
["Salto di Hati"] = {
294580,
},
["Leccata Caricata"] = {
294582,
},
["Ritorno di Fiamma!"] = {
294585,
321458,
330695,
1222639,
},
["Aculei di Obleron x2"] = {
294587,
},
["Aculei di Obleron x3"] = {
294588,
},
["Boiling Cauldron Cosmetic - Zandalar"] = {
294589,
},
["Venti di Obleron"] = {
294592,
298368,
298381,
303844,
347945,
358020,
},
["Venti di Obleron x2"] = {
294593,
},
["Venti di Obleron x3"] = {
294594,
},
["Talismano di Obleron"] = {
294597,
298369,
298382,
303845,
347946,
},
["Fuoco Elettrico"] = {
294599,
294613,
298355,
},
["Talismano di Obleron x2"] = {
294600,
},
["Talismano di Obleron x3"] = {
294601,
},
["Effimero di Obleron"] = {
294602,
298371,
298384,
303847,
347947,
},
["Effimero di Obleron x2"] = {
294603,
},
["Effimero di Obleron x3"] = {
294604,
},
["[DNT] Hold Spear"] = {
294605,
},
["Alterazione"] = {
294606,
},
["Pozza della Morte"] = {
294607,
294608,
294618,
294647,
295007,
298681,
308159,
},
["Veleno di Obleron"] = {
294609,
298365,
298380,
303843,
347948,
358015,
},
["Veleno di Obleron x2"] = {
294610,
},
["Veleno di Obleron x3"] = {
294611,
},
["Blood Cosmetic"] = {
294615,
327480,
},
["Teletrasporto: dall'Antro di Neltharion (Scenario CdA)"] = {
294621,
295059,
},
["Pozione Costiera di Cura dei Combattenti"] = {
294622,
},
["Creazione Consumabile"] = {
294624,
},
["Pozione da Battaglia dell'Agilità dei Combattenti"] = {
294625,
},
["Pozione da Battaglia della Forza dei Combattenti"] = {
294626,
},
["Pozione da Battaglia dell'Intelletto dei Combattenti"] = {
294627,
},
["Evocazione: Guardiano - Avatar della Carneficina"] = {
294628,
},
["Evocazione: Guardiano - Avatar della Guardia del Sangue"] = {
294629,
},
["Evocazione: Guardiano - Avatar dell'Oblio"] = {
294630,
},
["Avatar della Carneficina"] = {
294632,
},
["Avatar dell'Oblio"] = {
294633,
},
["Avatar della Guardia del Sangue"] = {
294634,
},
["Phase: Guards Pre-Rescue"] = {
294635,
},
["Phase: Guards Post-Rescue"] = {
294636,
},
["Schiacciamento Cremisi"] = {
294637,
},
["Cosmetic - Custom Spell 01 Loop Aura"] = {
294641,
},
["Evocazione: Saprofago Dragarifiuti"] = {
294644,
},
["Bruto Preparato"] = {
294646,
},
["Artigli Vibranti"] = {
294652,
},
["Raccoglitore Aracnoide - Provocazione"] = {
294654,
},
["[DNT] Completion Conversation"] = {
294656,
},
["Ragno Folgorato"] = {
294661,
},
["Folgorazione Ragno"] = {
294664,
294679,
},
["Encomio degli Esiliati Arakkoa"] = {
294666,
},
["Azerite Indurita"] = {
294668,
294685,
294687,
294688,
294689,
295883,
298082,
298083,
},
["Encomio dell'Ordine dei Risvegliati"] = {
294671,
},
["Addomesticamento Hati"] = {
294672,
},
["Encomio della Società di Preservazione degli Spargifumo"] = {
294675,
},
["Encomio dei Bracconieri Selvaggi"] = {
294678,
},
["Encomio degli Orchi Lupi Bianchi"] = {
294680,
},
["Boiling Cauldron Cosmetic - Kul Tiras"] = {
294682,
},
["Crescita Radiante"] = {
294683,
},
["Cosmetic - Cauldron Fixed - Kul Tiras"] = {
294684,
},
["Forza Incantesimo Oggetto"] = {
294690,
},
["Creazione Calzino di Murloc Pulito"] = {
294692,
},
["Santuario di Gonk"] = {
294694,
},
["Benedizione della Nomade"] = {
294695,
},
["Santuario di Akunda"] = {
294696,
},
["Santuario di Bwonsamdi"] = {
294697,
},
["Santuario di Kimbul"] = {
294698,
},
["Santuario di Krag'wa"] = {
294699,
},
["Santuario di Pa'ku"] = {
294700,
},
["Encomio del Concilio degli Esarchi"] = {
294702,
},
["Encomio degli Orchi Teschio Ridente"] = {
294704,
},
["Encomio dei Protettori Sha'tari"] = {
294705,
},
["Egida Vitale"] = {
294706,
},
["Conchiglia Affascinante"] = {
294708,
},
["Marchio Gelido"] = {
294711,
295284,
302588,
},
["8.2 Junkyard Dungeon - Damaged Bot Comsetics"] = {
294713,
},
["Pesce Aerofago"] = {
294714,
295297,
},
["Marchio Tossico"] = {
294715,
295285,
302589,
},
["Nido"] = {
294716,
366625,
367446,
},
["Scoreggia"] = {
294717,
},
["Infusione Cuore di Azeroth"] = {
294718,
300948,
},
["Enigma in Bottiglia"] = {
294719,
294720,
356916,
356917,
},
["Possibilità di Usare Guscio di Tartaruga"] = {
294721,
},
["Arma Aggiuntiva Scintillante"] = {
294722,
},
["Moneta Contraffatta"] = {
294723,
},
["[DNT] Empowering"] = {
294725,
315648,
315658,
315732,
},
["Marchi della Chimera"] = {
294726,
294733,
294734,
294735,
},
["Interazione (Evocazione: Veicolo Mano di Navarrogg)"] = {
294727,
},
["Conversione del Degno"] = {
294728,
},
["Mano di Navarrogg"] = {
294729,
},
["Ride Vehicle - Hand of Navarrogg"] = {
294730,
},
["Coda per la Battaglia di Stromgarde Eroica"] = {
294731,
300241,
},
["Roccia Particolarmente Densa"] = {
294732,
},
["Potere della Batteria"] = {
294744,
},
["Taglio Paralizzante"] = {
294745,
},
["Maw - Override Spell Power by AP"] = {
294747,
297099,
},
["Stivali a Piastre del Combattente Famigerato"] = {
294748,
294749,
294750,
},
["Guanti Lunghi a Piastre del Combattente Famigerato"] = {
294751,
294752,
294753,
},
["Gambiere Rinforzate a Piastre del Combattente Famigerato"] = {
294754,
294755,
294756,
},
["Scudo del Combattente Famigerato"] = {
294757,
294758,
294759,
},
["Cintura Foderata a Piastre del Combattente Famigerato"] = {
294760,
294761,
294762,
},
["Bracciali Foderati a Piastre del Combattente Famigerato"] = {
294763,
294764,
294765,
},
["Sciabola del Combattente Famigerato"] = {
294766,
294767,
294768,
},
["Sfondaponte del Combattente Famigerato"] = {
294769,
294770,
294771,
},
["Lama Incantata del Combattente Famigerato"] = {
294772,
294773,
294774,
},
["Daga del Combattente Famigerato"] = {
294775,
294776,
294777,
},
["Arma ad Asta del Combattente Famigerato"] = {
294778,
294779,
294780,
},
["Scettro Magico del Combattente Famigerato"] = {
294781,
294782,
294783,
},
["Ricombinatore del Combattente Famigerato"] = {
294784,
294785,
294786,
},
["Distruttore di Tempestacciaio del Combattente Famigerato"] = {
294787,
294788,
294789,
},
["Teschio Intagliato del Combattente Famigerato"] = {
294790,
294791,
294792,
},
["Bastone dell'Intuito del Combattente Famigerato"] = {
294793,
294794,
294795,
},
["Stivaletti di Cuoio del Combattente Famigerato"] = {
294796,
294797,
294798,
},
["Guanti Lunghi di Cuoio del Combattente Famigerato"] = {
294799,
294800,
294801,
},
["Gambiere di Cuoio del Combattente Famigerato"] = {
294802,
294803,
294804,
},
["Cintura Foderata di Cuoio del Combattente Famigerato"] = {
294805,
294806,
294807,
},
["Bracciali Foderati di Cuoio del Combattente Famigerato"] = {
294808,
294809,
294810,
},
["Stivaletti di Maglia del Combattente Famigerato"] = {
294811,
294812,
294813,
},
["Guanti Lunghi di Maglia del Combattente Famigerato"] = {
294814,
294815,
294816,
},
["Gambiere di Maglia del Combattente Famigerato"] = {
294817,
294818,
294819,
},
["Cintura Foderata di Maglia del Combattente Famigerato"] = {
294820,
294821,
294822,
},
["Bracciali Foderati di Maglia del Combattente Famigerato"] = {
294823,
294824,
294825,
},
["Arco del Combattente Famigerato"] = {
294826,
294827,
294828,
},
["Mantello di Raso del Combattente Famigerato"] = {
294829,
294830,
294831,
},
["Stivali di Raso del Combattente Famigerato"] = {
294832,
294833,
294834,
},
["Mitene di Raso del Combattente Famigerato"] = {
294835,
294836,
294837,
},
["Pantaloni di Raso del Combattente Famigerato"] = {
294838,
294839,
294840,
},
["Cintura di Raso del Combattente Famigerato"] = {
294841,
294842,
294843,
},
["Bracciali di Raso del Combattente Famigerato"] = {
294844,
294845,
294846,
},
["Miscela Instabile"] = {
294847,
294856,
461756,
461760,
1246605,
},
["Guscio Terrestre"] = {
294849,
403681,
},
["Pianta Incospicua"] = {
294850,
},
["Alleati Richiamati"] = {
294851,
},
["Silenziatore"] = {
294852,
},
["Attivazione Pianta"] = {
294853,
},
["Esplosione Floreale"] = {
294855,
294860,
},
["Calligrafia Avanzata - Cerchio"] = {
294857,
},
["Calligrafia Avanzata - Quadrato"] = {
294858,
},
["Calligrafia Avanzata - Triangolo"] = {
294859,
},
["Fontana d'Olio"] = {
294863,
340274,
340275,
340277,
340278,
396451,
},
["Proiettile da 20 Grammi"] = {
294864,
},
["Mistura Rovente"] = {
294872,
},
["[DNT] Summon Hatchling"] = {
294873,
317621,
},
["Lumber Mill Area Aura"] = {
294874,
},
["Tussel Tonks Arena Intro Conversation"] = {
294877,
301347,
306587,
},
["[DNT] Ping Direhorn: North"] = {
294878,
},
["Reset Last Aura Variable"] = {
294879,
},
["[DNT] Ping Direhorn: Central"] = {
294880,
},
["[DNT] Ping Direhorn: South"] = {
294881,
},
["[DNT] Digging"] = {
294883,
294885,
374521,
398733,
441900,
1304194,
},
["Giro-Scarto"] = {
294884,
294890,
300159,
300160,
},
["Corno di Murloc Assordante"] = {
294886,
},
["Bavaglino del Mangione"] = {
294887,
294888,
294889,
294891,
},
["Scintille di Malfunzionamento"] = {
294892,
294894,
294896,
300156,
},
["Scaricatore di Forza"] = {
294897,
},
["Contributo Pezzi di Ricambio (25) - Trivella 2"] = {
294898,
},
["Contributo Cella d'Energia (1) - Trivella 2"] = {
294899,
},
["Finestra di Costruzione: Trivella 2"] = {
294900,
},
["Lame Serrate"] = {
294901,
},
["Attivazione Siepe"] = {
294905,
},
["Sfera della Soppressione"] = {
294906,
294907,
294908,
294909,
294910,
294912,
294919,
294920,
294922,
298292,
298418,
298419,
298420,
300012,
300013,
},
["[DNT] Interact Aura"] = {
294921,
},
["Hati"] = {
294923,
},
["Enchants - Weapon - Glaive - LIA"] = {
294924,
},
["Anima della Morte"] = {
294926,
294945,
294946,
295306,
295307,
300002,
300003,
},
["Colpo Ponderato"] = {
294927,
},
["Perla di Mana Instabile"] = {
294930,
294935,
294965,
294979,
295003,
295004,
},
["Kvaldir"] = {
294937,
294973,
},
["[DNT] Ping Direhorn: Flower Nearby"] = {
294938,
},
["Rilascio Cella d'Energia"] = {
294950,
294952,
},
["Aggro Radius Aura"] = {
294953,
},
["Senza Eguali"] = {
294955,
},
["Collegamento Cavo Gamma"] = {
294958,
},
["Estrazione Cavo Gamma"] = {
294959,
},
["Anima della Vita"] = {
294964,
294966,
294969,
294970,
294972,
300004,
300005,
302847,
},
["Mucchio di Muco Puzzolente"] = {
294967,
},
["Enchants - Weapon - Polearm - LIA"] = {
294968,
},
["[DNT] Validated Event Send"] = {
294971,
295096,
302818,
321027,
321030,
},
["In Fuga"] = {
294974,
388103,
465224,
},
["Blocco della Fuga"] = {
294975,
},
["Vicinanza alla Melma"] = {
294976,
},
["Tutto Tuo"] = {
294978,
},
["Rilascio Cella d'Energia Scarica"] = {
294981,
294983,
},
["Dispositivo di Propulsione Sommergibile"] = {
294985,
},
["Gelatina Gelatinosa"] = {
294986,
294994,
},
["Scarty"] = {
294989,
},
["Enchants - Weapon - Staff  - LIA"] = {
294992,
},
["Crogiolo"] = {
294996,
367706,
},
["Fine del Crogiolo"] = {
294997,
},
["Mannaia Insanguinata"] = {
295008,
295009,
},
["Anims: Fly -> Swim"] = {
295010,
},
["Macinatura Carne"] = {
295013,
},
["Camuffamento da Testa di Metallo"] = {
295014,
},
["Scheggia di Focus Apexis"] = {
295017,
},
["Sali Odorosi"] = {
295018,
},
["Sovraccaricato d'Azerite"] = {
295019,
299990,
302922,
},
["Bruciatore di Cespugli 9000"] = {
295028,
295030,
},
["Naga"] = {
295031,
},
["Spruzzo di Gasolio"] = {
295032,
295034,
295035,
},
["Copertura del Fabbro"] = {
295033,
},
["[DNT] Pilot Boat"] = {
295036,
},
["Evocazione: Grancorsiero Energizzato"] = {
295039,
},
["Piano Successivo"] = {
295040,
305481,
305494,
305626,
321251,
321274,
321673,
321678,
323473,
326313,
326322,
326360,
326362,
326367,
326368,
326369,
326370,
326371,
326372,
326373,
326374,
326412,
326413,
326420,
326421,
326422,
326423,
326424,
326425,
326427,
326428,
326650,
326651,
327128,
327129,
327632,
327633,
327634,
327635,
327636,
327637,
327638,
327639,
327640,
327641,
327642,
327643,
327644,
327645,
327665,
327666,
327667,
327668,
327669,
327670,
327671,
327672,
327678,
327679,
327681,
327682,
327684,
327685,
327686,
327687,
327688,
327689,
327690,
327691,
329186,
329188,
329190,
329191,
329194,
329195,
329196,
329198,
329199,
331222,
333006,
333007,
333008,
341213,
341231,
341234,
341703,
341704,
341705,
341706,
341707,
341708,
342673,
344019,
344020,
344237,
344238,
344250,
344251,
344252,
344253,
344254,
344255,
344258,
344259,
344260,
344261,
344262,
344263,
344264,
344265,
344268,
344269,
344270,
344271,
344272,
344273,
344274,
344275,
344276,
344277,
344278,
344279,
344280,
344281,
344282,
344283,
344284,
344285,
344286,
344287,
344288,
344289,
344290,
344291,
344293,
344294,
344295,
344296,
344297,
344298,
344299,
344300,
344367,
344368,
344369,
344370,
344371,
344372,
344373,
344374,
344605,
344728,
344842,
348341,
348342,
348343,
348344,
348345,
348346,
348347,
348348,
348690,
348951,
348952,
350338,
350660,
352019,
352021,
352022,
352023,
352025,
352026,
352028,
352029,
352030,
352031,
352032,
352034,
352035,
352036,
352038,
352039,
352040,
352041,
352042,
352043,
352044,
352045,
352046,
352048,
357742,
359580,
359630,
359631,
359632,
359633,
359634,
359635,
361867,
361870,
361871,
361872,
361874,
361875,
361876,
361877,
362232,
362236,
362237,
362238,
362239,
362240,
362241,
362242,
362243,
362244,
362245,
362246,
362247,
362248,
362249,
362250,
362251,
362252,
362253,
362254,
362255,
362256,
362257,
362258,
363788,
367372,
},
["Riparazione Segnalatore di Teletrasporto"] = {
295041,
},
["Ricettacolo Vilcorrotto"] = {
295042,
},
["Arma 2"] = {
295043,
},
["Evocazione: Oceano Ultra Compresso"] = {
295044,
296238,
424067,
424071,
},
["Oceano Ultra Compresso"] = {
295045,
},
["Tocco dell'Eterno"] = {
295046,
295047,
295048,
295098,
295119,
295129,
295308,
298412,
298414,
298415,
298416,
299984,
299988,
},
["Cura Ferita"] = {
295052,
296708,
302868,
391310,
},
["Deep in the Core - Deepholm Arrival Credit"] = {
295060,
295061,
},
["Dadi Magici"] = {
295062,
},
["Cervello Galattico"] = {
295064,
},
["Guadagno di Risorse Periodico"] = {
295065,
299956,
306936,
319661,
322803,
},
["Fantaplasma Massiccio"] = {
295067,
},
["Abbondanza di Fantaplasma"] = {
295068,
},
["Fantaplasma Aumentato"] = {
295070,
},
["Fantaplasma Significativo"] = {
295071,
},
["Sacchetto di Fantaplasma"] = {
295072,
},
["Borsa di Fantaplasma"] = {
295073,
},
["Smash Pillar (DNT)"] = {
295074,
},
["Tesla Coil Visuals"] = {
295075,
},
["Nuvola Fantaplasmica"] = {
295080,
295081,
295083,
295085,
295095,
},
["Pozione della Visione Oscurata"] = {
295084,
},
["Detenzione Definitiva"] = {
295086,
295089,
295100,
},
["[DNT] Ping Direhorn"] = {
295088,
295617,
},
["Schiacciamento di Schiena"] = {
295090,
},
["[DNT] Ping Direhorn: Thrash Spine"] = {
295091,
},
["Pensieri Annebbiati"] = {
295092,
},
["Poen"] = {
295097,
295549,
},
["Oscurità Perforata"] = {
295099,
},
["Encomio dei Cacciatori di Teste di Vol'jin"] = {
295101,
},
["Encomio della Mano del Profeta"] = {
295102,
},
["Rallentamento Rototamento"] = {
295109,
295150,
},
["Evasione Astuta"] = {
295110,
},
["[DNT] Flower"] = {
295111,
},
["Premi Scintillanti"] = {
295112,
},
["Lama Scintillante"] = {
295113,
},
["Scheggia di Sangue Vitale"] = {
295114,
309562,
},
["Botta del Pestatore - Mostro Grande"] = {
295115,
},
["Evocazione: Verme Grande"] = {
295116,
},
["Teletrasporto: Fortezza Sotterranea di Orgrimmar"] = {
295121,
295122,
295300,
},
["Mrrl è Vicino"] = {
295124,
},
["Evocazione: Mrrl"] = {
295125,
},
["Riduzione e Ricrescita (5 s)"] = {
295126,
},
["Nervi Saldi"] = {
295127,
},
["Neutralizzazione Minaccia"] = {
295128,
295130,
350496,
350498,
350502,
356090,
356092,
356098,
356101,
356103,
},
["Vitalità Riesumata"] = {
295131,
295134,
},
["Scia Setacciante"] = {
295133,
295141,
},
["[DNT] Fire Bow at Target"] = {
295135,
},
["Raffica Soverchiante"] = {
295138,
295144,
295159,
296551,
298122,
298484,
},
["Effige d'Ossidiana"] = {
295139,
},
["Stato di Corruzione"] = {
295140,
},
["Braccialetto dello Scudo"] = {
295145,
},
["Potenziamento del Rituale d'Incantamento del Golem"] = {
295146,
},
["Armatura Riflettente"] = {
295147,
},
["Riparazione Ripetitore di Trasporto"] = {
295148,
},
["Oltre la Morte"] = {
295149,
},
["Mercante Aiutato"] = {
295152,
},
["Espulsione d'Olio"] = {
295153,
295172,
},
["Passo del Profondo"] = {
295154,
295167,
295221,
},
["Risonanza della Vena del Mondo"] = {
295160,
295186,
295206,
295208,
295209,
295210,
298606,
298607,
298609,
298611,
298628,
299334,
313310,
},
["Folgore Penetrante"] = {
295161,
},
["Regno della Paura"] = {
295173,
},
["Vincolo dell'Ira"] = {
295175,
295178,
},
["Contraccolpo del Vuoto"] = {
295176,
432805,
1254248,
1255700,
},
["Pozza d'Olio"] = {
295177,
},
["Rimozione Arpione"] = {
295180,
},
["Incendio Olio"] = {
295181,
},
["Violazione Ripetitore Nullificante"] = {
295184,
},
["Bardatura del Rattofauce"] = {
295185,
295187,
295190,
342780,
},
["Finestra di Costruzione: Torretta delle Fiamme 2"] = {
295191,
},
["Finestra di Costruzione: Torretta delle Fiamme 3"] = {
295192,
},
["Patto Imperituro"] = {
295193,
295198,
295199,
295245,
295608,
295638,
},
["Finestra di Costruzione: Torretta delle Fiamme 4"] = {
295194,
},
["Finestra di Costruzione: Torretta delle Fiamme 5"] = {
295195,
},
["Finestra di Costruzione: Torretta delle Fiamme 6"] = {
295196,
},
["Finestra di Costruzione: Torretta delle Fiamme 7"] = {
295197,
},
["Valuta Contributo (100) - Torretta delle Fiamme 2"] = {
295200,
},
["Valuta Contributo (100) - Torretta delle Fiamme 3"] = {
295201,
},
["Valuta Contributo (100) - Torretta delle Fiamme 4"] = {
295202,
},
["Valuta Contributo (100) - Torretta delle Fiamme 5"] = {
295203,
},
["Contribute Currency (100) - Flame Turret 6 [DNT]"] = {
295204,
},
["Contribute Currency (100) - Flame Turret 7 [DNT]"] = {
295205,
},
["Ripetitore di Trasporto dell'Abolitore"] = {
295207,
},
["Murloc Terrorizzante"] = {
295218,
},
["Attraversamento Barriera"] = {
295224,
295237,
},
["Spider Tank Tesla Coil Visuals"] = {
295230,
},
["Ferita Paralizzante"] = {
295242,
},
["Conchiglia"] = {
295247,
},
["Regno del Delirio"] = {
295249,
},
["Essenza dell'Iride Focalizzante"] = {
295253,
298618,
298620,
298621,
298623,
},
["Marea Soffocante"] = {
295254,
295257,
295279,
295280,
},
["[DNT] Training"] = {
295255,
295256,
342539,
342542,
382105,
382107,
},
["Raggio Focalizzato d'Azerite"] = {
295258,
295261,
295262,
295263,
295264,
295272,
295273,
299336,
299338,
299564,
},
["Robobestia Disattivata"] = {
295259,
},
["Attivazione Robobestia"] = {
295265,
295266,
298600,
},
["Beneficio"] = {
295267,
},
["Fluido Amniotico"] = {
295274,
},
["[DNT] Ping Direhorn: Accept"] = {
295275,
},
["Eruzione Amniotica"] = {
295276,
298459,
},
["Dono di Torcali"] = {
295286,
},
["Manifestazione Vile"] = {
295287,
},
["Frigo per Birre di Bullonaccio"] = {
295288,
},
["Granata di Scarti"] = {
295290,
295294,
295302,
298094,
298095,
299109,
299525,
299534,
},
["Rilascio Conchiglia"] = {
295292,
},
["Annullamento Filmato"] = {
295314,
449532,
453781,
1214020,
1217776,
1310045,
},
["Fiamma del Vuoto"] = {
295318,
},
["Kill Credit: Brinestone Shards collected"] = {
295322,
},
["Psiche Infranta"] = {
295327,
308340,
344662,
344663,
344664,
391090,
391092,
},
["[DNT] Ascension"] = {
295329,
},
["Teletrasporto: Sale Scarlatte"] = {
295330,
449426,
473445,
473560,
},
["Book and Pen Visual"] = {
295331,
},
["Riverbero Frantumante"] = {
295332,
300817,
304829,
469340,
},
["Grande Oscurità"] = {
295335,
298192,
},
["Small Tesla Coil Cosmetic Zap"] = {
295340,
},
["Evocazione: Guardiano - Registratore della Carneficina"] = {
295344,
},
["Mantenimento Evocazione: Guardiano - Registratore della Carneficina"] = {
295345,
},
["Gelo Traboccante"] = {
295348,
295415,
394686,
394710,
394711,
394712,
},
["Lancio Spazzatura"] = {
295359,
298485,
298491,
300525,
300547,
300560,
303221,
316690,
324127,
324129,
324147,
324150,
465406,
472555,
472576,
472578,
},
["Cancel All Phases (Encounter Reset)"] = {
295361,
},
["Batteria di Robobestia"] = {
295362,
},
["Fiamma Concentrata"] = {
295368,
295373,
295374,
295375,
295376,
295377,
295378,
295379,
295380,
295384,
299349,
299353,
302564,
},
["Gelartigli Scorzaferrea"] = {
295386,
},
["Gran Destriero Fianchirossi"] = {
295387,
},
["[DNT] Ritual Participation"] = {
295388,
295406,
296717,
},
["[DNT] Credit - Ritual of Ascension"] = {
295389,
},
["Lancia dell'Oblio"] = {
295391,
295392,
295393,
295394,
295395,
},
["Brush With Death - Scene Complete/Canceled (DNT)"] = {
295400,
},
["Spiedino di Unagi"] = {
295402,
303788,
},
["Impatto Scudo di Terra"] = {
295407,
},
["Dono Insidioso"] = {
295408,
295501,
295504,
295505,
295508,
295513,
297572,
},
["Protezione del Marinaio"] = {
295411,
295423,
296456,
},
["Veleno Traboccante"] = {
295417,
295421,
},
["Teletrasporto: Gol Koval"] = {
295424,
},
["Comparsa d'Inchiostro"] = {
295426,
295448,
295581,
295591,
296249,
296298,
296318,
296319,
296332,
296333,
296343,
296345,
296346,
296347,
296349,
296358,
296359,
296361,
296362,
296363,
296364,
296366,
296367,
296368,
296369,
296373,
296860,
},
["Angoscia Smodata"] = {
295427,
295428,
295866,
},
["Vigore Effimero"] = {
295430,
295431,
},
["Rilevatore Robochiave"] = {
295434,
},
["Recupero Arpione"] = {
295435,
},
["Consunzione Indiscriminata"] = {
295440,
295962,
297668,
},
["Legame Mentale"] = {
295444,
295480,
295495,
295498,
295537,
295539,
295550,
295642,
},
["Dolore Immaginario"] = {
295446,
295450,
295527,
296154,
467941,
468019,
},
["Set: Armatura del Sentiero Amaranto"] = {
295447,
},
["Forma del Branco"] = {
295449,
},
["Miju - Blood Bolt Cosmetic - Rune 01 (DNT)"] = {
295451,
},
["Miju - Blood Bolt Cosmetic - Rune 02 (DNT)"] = {
295452,
},
["Miju - Blood Bolt Cosmetic - Rune 03 (DNT)"] = {
295453,
},
["Miju - Blood Bolt Cosmetic - Rune 04 (DNT)"] = {
295454,
},
["PNG Benevoli Parte 2"] = {
295455,
},
["Contributo Cella d'Energia (1) - Dispositivo di Recupero"] = {
295456,
},
["Damage Self 25%"] = {
295457,
},
["A Test of Quills - Rune 02 Active Cosmetic (DNT)"] = {
295460,
},
["A Test of Quills - Rune 03 Active Cosmetic (DNT)"] = {
295461,
},
["A Test of Quills - Rune 04 Active Cosmetic (DNT)"] = {
295462,
},
["[DNT] Ping Direhorn: Milestone Complete"] = {
295463,
},
["Set: Maglia della Caccia Senza Tempo"] = {
295464,
},
["[DNT] Grant Rep + Flag Tracking Quest"] = {
295466,
},
["Tarragrue Cosmetic"] = {
295467,
},
["Re della Montagna"] = {
295470,
},
["Set: Tenuta Feroce del Vincolasogni Irrequieto"] = {
295471,
},
["Scala 40%"] = {
295472,
},
["Scala -30%"] = {
295473,
295565,
},
["A Test of Quills - Kill Credit Aura - Rune Cosmetics (DNT)"] = {
295474,
295476,
},
["Scala 35%"] = {
295475,
295564,
},
["[DNT] Juvenile Growth Bar"] = {
295477,
},
["Rimozione Tempo di Recupero Pietra del Ritorno"] = {
295478,
},
["A Test of Quills - Boss Kill Credit"] = {
295481,
},
["Golem Destroyed (DNT)"] = {
295483,
},
["A Test of Quills - Spawn Avatar of the Bloodguard (DNT)"] = {
295485,
},
["A Test of Quills - Spawn Avatar of Oblivion (DNT)"] = {
295489,
},
["A Test of Quills - Spawn Avatar of Bloodshed (DNT)"] = {
295490,
},
["A Test of Quills - Spawn Avatar of Sacrifice (DNT)"] = {
295491,
},
["Summon Avatar - Bloodguard (DNT)"] = {
295494,
},
["Golem Turns Evil (DNT)"] = {
295502,
},
["Cura Mak"] = {
295514,
},
["Scalata alla Torre"] = {
295518,
305167,
320688,
320967,
},
["Coperta di Hati"] = {
295523,
},
["Scavare nel passato - Piazzamento Libro Zooey Sporcaruote"] = {
295551,
},
["Stallone dello Spirito"] = {
295556,
},
["Scala 10%"] = {
295563,
},
["Scala -20%"] = {
295566,
},
["Zona Sicura"] = {
295569,
353117,
370481,
370482,
},
["Abilità Spada e Scudo"] = {
295572,
},
["Uova Elettrificate"] = {
295578,
295585,
},
["Stage 2 Area Trigger End [DNT]"] = {
295588,
},
["Set: Vessillo del Vincolaspiriti Quieto"] = {
295589,
},
["Stage 2 Area Trigger End Cancel [DNT]"] = {
295590,
},
["[DNT] Facing Straight"] = {
295592,
},
["[DNT] Facing Right"] = {
295593,
},
["[DNT] Facing Rear"] = {
295594,
},
["[DNT] Facing Left"] = {
295595,
},
["Folgoratore d'Uova Automatico"] = {
295596,
},
["[DNT] Solar Beam at Beacon"] = {
295599,
},
["Begin Tutorial (DNT)"] = {
295600,
},
["Dardi di Gelofolgore"] = {
295601,
},
["[DNT] Ping Statues"] = {
295603,
},
["Scena Osservata"] = {
295605,
},
["Baccello di Corallo delle Profondità"] = {
295610,
},
["Gas di Corallo delle Profondità"] = {
295612,
},
["Bocciolo di Corallo delle Profondità"] = {
295614,
},
["Dardo di Gelofolgore"] = {
295616,
295619,
295731,
},
["Rabbia dei Pinnarossa"] = {
295625,
296415,
},
["Cassa della Fauce"] = {
295627,
295628,
295629,
295630,
},
["Debug Chests"] = {
295631,
},
["Equipaggiamento Scudo"] = {
295646,
390587,
426047,
},
["Periodic - Update Zone Aura on Level Change"] = {
295648,
},
["Equipaggiamento Cintura"] = {
295649,
},
["Annullamento Accumulo di Rabbia"] = {
295650,
295651,
},
["Incremento"] = {
295652,
1216195,
1246103,
1309596,
1309597,
},
["Choose Sword or Staff (DNT)"] = {
295653,
},
["Aura della Pietà"] = {
295654,
295655,
},
["Ricezione Mazza"] = {
295656,
},
["Ricezione Bastone Magico"] = {
295657,
295659,
},
["Ritorno nell'Area"] = {
295660,
},
["Equipaggiamento Insegna"] = {
295661,
},
["Equipaggiamento Guanti"] = {
295662,
},
["Create Haste Rune Buff Area Trigger"] = {
295663,
},
["Scegli 3 Armi"] = {
295665,
},
["Visione Bruciante di N'zoth"] = {
295666,
300261,
305075,
},
["Ricezione Bastone Arcano Ritardata"] = {
295673,
},
["Ricezione Bastone Arcano"] = {
295674,
},
["Creazione Saccheggio"] = {
295683,
},
["Ricezione Archibugio Ritardata"] = {
295684,
},
["Ricezione Archibugio"] = {
295685,
},
["Ricezione Bacchetta Ritardata"] = {
295686,
},
["Ricezione Bacchetta"] = {
295687,
},
["Abilità di Supporto"] = {
295688,
},
["Ricezione Ascia Ritardata"] = {
295691,
},
["Ricezione Ascia"] = {
295692,
},
["Shadowy Ghost Visual (Red)"] = {
295713,
},
["Acciaio Bullonato"] = {
295716,
},
["Restringimento Portale di Spostamento"] = {
295721,
},
["Forgia Sbloccata"] = {
295726,
297321,
},
["Pesca nell'Oceano Compresso"] = {
295727,
},
["Forgia del Cuore"] = {
295728,
305161,
305229,
305230,
305231,
305232,
305233,
316858,
},
["Creazione Cassa"] = {
295729,
295823,
296159,
296313,
302790,
310973,
326782,
326785,
},
["Idolo d'Oro"] = {
295732,
},
["Cambio di Stile di Combattimento"] = {
295739,
},
["Scambio Ruoli"] = {
295740,
},
["Potenziamento Barriera Nulla"] = {
295746,
300015,
300016,
},
["Dinamo Nulla"] = {
295747,
295748,
295844,
295845,
295846,
296000,
},
["Barriera Nulla"] = {
295749,
295750,
295842,
296061,
300018,
300020,
},
["Idrofobia di Scogliera"] = {
295752,
},
["Tracciamento Missione Giornaliera"] = {
295753,
},
["Fiamma del Purificatore"] = {
295754,
295755,
300707,
316599,
},
["Congegno del Progresso Perpetuo"] = {
295756,
295783,
295785,
295787,
295788,
295828,
295898,
295899,
295900,
295901,
295927,
299359,
299360,
299361,
299364,
},
["Flag Quest Complete: Jewel of the Tides (H) (55578) (DNT)"] = {
295757,
},
["Flag Quest Complete: Cracking the Surface (H) (55579) (DNT)"] = {
295758,
},
["Flag Quest Complete: High Prospect (H) (55580) (DNT)"] = {
295759,
},
["Flag Quest Complete: Sun-Speckled Dunes (A) (55581) (DNT)"] = {
295760,
},
["Flag Quest Complete: Not All That Glitters (A) (55582) (DNT)"] = {
295761,
},
["Congegno della Celerità"] = {
295762,
},
["Flag Quest Complete: Out With the Old (A) (55583) (DNT)"] = {
295763,
},
["Congegno del Colpo Critico"] = {
295764,
},
["Flag Quest Block: Shrine of Storms Block (A) (DNT)"] = {
295765,
},
["Congegno della Maestria"] = {
295767,
},
["Flag Quest Block: Shrine of the Eventide Block (A) (DNT)"] = {
295768,
},
["Flag Quest Block: Shrine of the Sea Block (A) (DNT)"] = {
295770,
},
["Flag Quest Block: Shrine of the Dawning Block (H) (DNT)"] = {
295771,
},
["Flag Quest Block: Shrine of the Sands Block (H) (DNT)"] = {
295772,
},
["Flag Quest Block: Shrine of Nature Block (H) (DNT)"] = {
295774,
},
["Lancia d'Acqua"] = {
295779,
295799,
295808,
},
["Inizio Evento Duello"] = {
295780,
},
["Kyrian Prisoner - Visibility and Conversation"] = {
295782,
305478,
},
["[DNT] Beam Tracker"] = {
295789,
},
["[DNT] Beam Tracker Cancel"] = {
295790,
},
["Inversione"] = {
295791,
304872,
394584,
396011,
},
["Alliance Introduction (DNT)"] = {
295792,
},
["Lancio Esca"] = {
295793,
},
["[DNT] Beacon Participation"] = {
295797,
295798,
},
["Frozen Blood Energize"] = {
295800,
},
["Pre-Hide UI"] = {
295801,
},
["[DNT] Credit - Beacon 01"] = {
295802,
},
["Frozen Blood Power Burn"] = {
295803,
},
["Energizzazione del Sangue Velenoso"] = {
295804,
},
["Combustione del Sangue Velenoso"] = {
295805,
},
["Cancelled Cutscene, Trigger Everything"] = {
295806,
},
["Pozza dei Nembi"] = {
295809,
},
["Corroded Coilbearer Visual"] = {
295813,
},
["Scissione Psicotica"] = {
295814,
295815,
295817,
295819,
295821,
295829,
295831,
295908,
295909,
301068,
301106,
301112,
301113,
},
["Fulmine Scioccante"] = {
295818,
396313,
},
["Corroded Coilbot Visual"] = {
295820,
},
["Impulso Conduttivo"] = {
295822,
},
["Corrente Elettrostatica"] = {
295825,
298413,
298421,
303440,
303441,
305048,
305857,
307167,
307224,
448249,
456027,
},
["Forza Vitale Condensata"] = {
295834,
295836,
295837,
295838,
295839,
295892,
299312,
299313,
299314,
299315,
299354,
299357,
302352,
},
["Spuntone d'Azerite"] = {
295835,
295856,
302555,
},
["Guardiano di Azeroth"] = {
295840,
295841,
295843,
295855,
299355,
299358,
300091,
300566,
302335,
302337,
303347,
303349,
},
["[DNT] Credit - Beacon 02"] = {
295848,
},
["[DNT] Credit - Beacon"] = {
295849,
},
["Post Iggy Conversation"] = {
295853,
},
["Carapace di Muta"] = {
295858,
305066,
},
["Velocità del Demolitore"] = {
295859,
296979,
},
["Catene Fantasma"] = {
295864,
},
["Armi del Demolitore"] = {
295865,
304865,
},
["Esplosivo d'Azerite"] = {
295867,
295869,
295870,
},
["A Test of Quills - Update Interactions"] = {
295868,
},
["Scorta Guardia"] = {
295876,
},
["Risen Ghoul Self Dummy Passive"] = {
295881,
},
["Totem dell'Occultamento"] = {
295885,
},
["Kyrian Escort - Visibility and Conversation"] = {
295886,
},
["Intro - Neri Go Home"] = {
295890,
},
["Termine Neri"] = {
295891,
},
["[DNT] Push Scarab Loot"] = {
295905,
},
["Tempesta Antica"] = {
295907,
295916,
295920,
295921,
296341,
296342,
300307,
},
["Play Scene Meet Other Faction (Horde)"] = {
295910,
},
["Scene Witnessed"] = {
295911,
296286,
},
["Ping Chromie"] = {
295913,
},
["[DNT] Emerge"] = {
295917,
296603,
315358,
317432,
410131,
455650,
1213245,
1314959,
1314992,
},
["Ratti!"] = {
295929,
295930,
},
["Cancel Conversationl [DNT]"] = {
295936,
295937,
296494,
296496,
298342,
298464,
303676,
},
["Raggio Annientante"] = {
295939,
296043,
303246,
},
["Lezione del Chiaroveggente"] = {
295948,
},
["Fluido di Brillaguscio"] = {
295949,
},
["[DNT] Wave Event Participation"] = {
295955,
295956,
},
["[DNT] Credit - Seal the Tomb"] = {
295958,
},
["Purificazione Area"] = {
295960,
386635,
412601,
},
["Twilight Credit"] = {
295961,
296242,
},
["Egida Sgretolata"] = {
295963,
298391,
308204,
},
["Miasma Strano"] = {
295965,
295967,
298393,
308201,
},
["Killing Time - Begin Boss Fight (DNT)"] = {
295968,
},
["Fantaplasma Protettivo"] = {
295969,
295971,
},
["Piercing Gaze of N'Zoth [DNT]"] = {
295975,
},
["Brush With Death - Scene Begin Setup (DNT)"] = {
295977,
},
["Eco di Azeroth"] = {
295978,
295980,
},
["Brush With Death - Client Scene Cover Spell (DNT)"] = {
295979,
},
["Remove Summon Aura [DNT]"] = {
295981,
},
["Schiacciamento a Terra"] = {
295985,
295988,
335549,
},
["Remove Taxi Aura [DNT]"] = {
295986,
},
["Viti del Carro"] = {
295989,
295990,
},
["Vigore Sgraziato"] = {
295991,
355802,
},
["Starting [DNT]"] = {
295993,
},
["Corona dell'Ostinazione"] = {
295997,
308203,
},
["Delirio Caustico"] = {
295999,
296014,
296015,
},
["Benedizione dello Stormo dei Draghi Rossi"] = {
296008,
297204,
},
["[DNT] Fire Effect"] = {
296010,
313235,
},
["Terrore Folle"] = {
296012,
296018,
296021,
296022,
302504,
},
["[DNT] Fire Tracker"] = {
296013,
},
["[DNT] Ship Burned"] = {
296016,
296058,
},
["Seam Stress - Delormi Freed Phase Aura (DNT)"] = {
296020,
},
["Impulso d'Annientamento"] = {
296025,
},
["Clima Piovoso"] = {
296026,
},
["Ricarica Cristallo"] = {
296027,
},
["Blitz del Conquistatore"] = {
296033,
296438,
},
["Arconte della Giustizia"] = {
296034,
296441,
},
["Armamenti dell'Invocazione"] = {
296035,
296440,
},
["Guscio Guardiano"] = {
296036,
296038,
296104,
299542,
310425,
310442,
310443,
312130,
313001,
},
["Spazzata Sbaragliante"] = {
296040,
296437,
},
["Step 1 Move 1 (grudging)"] = {
296041,
},
["Step 1 Move 1 (Diplomatic) [DNT]"] = {
296044,
},
["Step 1 Move 1 (Prideful) [DNT]"] = {
296045,
},
["Step 1 Move 1 (Warning) [DNT]"] = {
296046,
},
["Khaz'gorian Hammer - Aura (DNT)"] = {
296048,
},
["Marea Infinita"] = {
296050,
296059,
296062,
296065,
296067,
299514,
299515,
299516,
299517,
299523,
299878,
299879,
},
["Fondamenta della Giustizia"] = {
296053,
},
["Canzone del Cercatore"] = {
296057,
},
["Impulso Oscuro"] = {
296078,
296085,
303971,
303972,
303978,
328137,
437025,
437476,
437489,
437533,
441395,
441885,
},
["Ali della Giustizia"] = {
296079,
},
["Artificio del Tempo"] = {
296081,
296089,
296091,
296102,
296103,
299506,
299507,
299508,
299509,
299518,
299519,
299885,
299887,
},
["Spazzata Rinfrescante"] = {
296082,
},
["[DNT] Speed Up"] = {
296083,
},
["Frattura Mentale"] = {
296084,
},
["Apprendimento Combattimento con Due Armi"] = {
296088,
},
["[DNT] Summon Adds 01"] = {
296090,
},
["Risonanza: Perseveranza del Giudice"] = {
296092,
},
["Cosmetic - Nightmare Aura"] = {
296093,
},
["Immobilità"] = {
296094,
299882,
299883,
351865,
1256188,
1284069,
},
["Redenzione Spirito"] = {
296097,
},
["Evocazione: Spirito Torturato"] = {
296099,
},
["Completo di Elise Cercastelle"] = {
296100,
},
["Ricezione Scudo Torre Ritardata"] = {
296107,
},
["Ricezione Scudo Torre"] = {
296108,
},
["Mucchio di Rottami"] = {
296110,
},
["Teletrasporto: Meccagon (Baia del Prospetto)"] = {
296111,
},
["Vecchio Scarpone Pesante"] = {
296112,
296113,
},
["Schiaffo allo Scarpone"] = {
296114,
},
["Sanità Mentale a Rischio"] = {
296115,
},
["Completo di Reno Jackson"] = {
296116,
},
["Powerful Foe - Visibility and Conversation"] = {
296117,
305479,
},
["Shade Boss 01 - Visibility and Conversation"] = {
296118,
},
["Teletrasporto: Porto di Zandalar (Meccagon Sotterranea)"] = {
296119,
},
["Incantesimo Natura (Omni)"] = {
296121,
420836,
},
["Rete da Pesca Aggrovigliata"] = {
296122,
296123,
},
["Potenziamento di Smeraldo"] = {
296126,
298161,
},
["Risonanza: Copertura del Giudice"] = {
296127,
},
["Spazzata Duratura"] = {
296129,
},
["Risonanza: Maestria del Giudice"] = {
296132,
},
["Ali Devastanti"] = {
296133,
},
["Boss Spawn - Sound Only"] = {
296134,
319486,
319958,
319959,
319960,
344970,
},
["Pozzo dell'Esistenza"] = {
296136,
296138,
296184,
296192,
296193,
298305,
298346,
298348,
298349,
299524,
299526,
299527,
299528,
299530,
299935,
299936,
},
["Raccoglitore di Metalli Rari"] = {
296137,
},
["Raggio di Difesa"] = {
296139,
},
["Cuore di Trematerra"] = {
296140,
347975,
},
["Conoscenza della Mortalità"] = {
296141,
},
["Vena di Osmenite"] = {
296143,
296144,
296145,
},
["Comprensione della Mortalità"] = {
296146,
},
["Deposito di Osmenite"] = {
296147,
296148,
296149,
},
["Detonazione dello Sfiato"] = {
296150,
299957,
299960,
299961,
299962,
299994,
301079,
301083,
301084,
301087,
301094,
301096,
301098,
301099,
301104,
301107,
301110,
301115,
301116,
301118,
301120,
},
["Lancia Vendicativa"] = {
296151,
},
["Risonanza: Volontà dell'Imperatore"] = {
296152,
},
["Lancia Rapida"] = {
296156,
},
["Lancia in Carica"] = {
296157,
},
["Risonanza: Perfidia dell'Imperatore"] = {
296160,
},
["Lancia Curativa"] = {
296161,
},
["Estrazione Alga Marina"] = {
296164,
},
["Missile Metallo Raro 3"] = {
296165,
},
["Tutorial Tempo di Recupero della Pietra del Ritorno"] = {
296166,
},
["Raggio di Alga Marina"] = {
296167,
},
["kramer test spell2 - crit buff"] = {
296168,
},
["Lancia dell'Anima"] = {
296170,
},
["Missile Metallo Raro 1 (Pezzi di Ricambio)"] = {
296171,
},
["General Trigger 17 to Dogs [DNT]"] = {
296173,
},
["Lancio Bacca"] = {
296174,
1249627,
1255235,
},
["Trasporto Barile (Azerite) in Ginocchio"] = {
296175,
},
["Carica di Fuoco"] = {
296177,
445209,
445210,
445211,
445214,
},
["Carica Elusiva"] = {
296179,
},
["Trasporto Azerite in Ginocchio"] = {
296180,
},
["Carica Scintillante"] = {
296181,
},
["Risonanza: Sentiero del Conquistatore"] = {
296183,
},
["Carica del Vaglio"] = {
296185,
},
["Ferocia dell'Esecutore"] = {
296186,
},
["Missile Metallo Raro 1"] = {
296187,
296311,
},
["Trasporto Mucchio di Bombe in Ginocchio"] = {
296188,
},
["Vitalità Bisecata"] = {
296190,
},
["Trasporto Kaja Cola in Ginocchio"] = {
296191,
},
["Trasporto Motore (Orda di Ferro) in Ginocchio"] = {
296194,
},
["Zaino a Reazione (Senza Fiamme)"] = {
296196,
},
["Zaino a Reazione (Solo Fiamme)"] = {
296198,
},
["Cancel All Carry Auras"] = {
296205,
},
["Luccichio Scaglia d'Angelo"] = {
296206,
},
["Seme di Eonar"] = {
296207,
296211,
296212,
299939,
299940,
305500,
},
["Essenza del Cuore"] = {
296208,
298554,
},
["Avvistabot"] = {
296215,
296218,
296219,
296227,
296443,
296445,
296446,
},
["Attivazione Avvistabot"] = {
296216,
296444,
},
["Esplosione Arancione"] = {
296222,
},
["Condotto della Vitalità"] = {
296223,
296225,
296228,
296229,
296230,
296231,
296232,
296233,
299550,
299551,
299552,
299554,
299559,
299560,
299951,
299954,
299955,
299958,
299959,
303460,
303463,
303472,
304722,
314008,
314018,
314022,
},
["Esplosione Verde"] = {
296224,
},
["Spremuta"] = {
296226,
},
["Color Hater Attack Player"] = {
296237,
},
["Non Compresso"] = {
296239,
},
["Schianto del Cacciatore Assassino"] = {
296244,
},
["Runa Tonante"] = {
296245,
},
["Tamburo (Zandalari)"] = {
296248,
},
["Torcia della Luce Profonda"] = {
296252,
},
["Severed Thread - Conversation 01 (DNT)"] = {
296253,
},
["Tossina del Drago Carnivoro"] = {
296254,
296897,
},
["L'aiuto di un fratello - Avvio"] = {
296256,
},
["Apertura del Regno della Paura"] = {
296257,
},
["Large Tesla Coils Area Trigger and Periodic"] = {
296258,
},
["Totem della Purificazione"] = {
296265,
},
["Severed Thread - Conversation 02 (DNT)"] = {
296268,
},
["Severed Thread - Conversation 03 (DNT)"] = {
296269,
},
["Malia dello Specchio"] = {
296271,
296273,
},
["Folgore del Boss"] = {
296272,
},
["Evocazione: Pronk"] = {
296274,
},
["Risonanza: Versatilità dell'Arconte"] = {
296277,
},
["Teletrasporto Anti-Sconfinamento"] = {
296279,
},
["Arconte Infinito"] = {
296280,
},
["Arconte Fiammeggiante"] = {
296282,
},
["Evocazione: Elementali Corrotti"] = {
296283,
296293,
296312,
},
["Arconte Durevole"] = {
296284,
},
["Evocazione: Pulsante"] = {
296285,
},
["Play Scene To Announce Boss Fight Start"] = {
296287,
},
["Arconte Furioso"] = {
296288,
},
["Accumulo Rabbia"] = {
296289,
306635,
},
["Risonanza: Combattimento dell'Arconte"] = {
296290,
},
["Abbraccio della Giustizia"] = {
296291,
},
["Pestato"] = {
296297,
},
["Cappello Meraviglioso di Murloco"] = {
296301,
296435,
},
["Apprendimento Bacchette"] = {
296302,
},
["Hunter-Killer Arena Visual"] = {
296304,
},
["Sassolino Prismatico"] = {
296307,
},
["Anima Prismatica"] = {
296309,
},
["Cella d'Animum Saccheggiata"] = {
296316,
},
["Ricerca della Perfezione"] = {
296320,
296321,
296322,
296324,
296330,
299367,
299369,
309447,
},
["Attivazione Demolitore Omega"] = {
296323,
},
["Visione della Perfezione"] = {
296325,
296326,
296327,
296328,
297736,
297737,
297738,
297739,
297745,
297866,
297868,
297869,
298084,
298130,
299296,
299297,
299298,
299299,
299368,
299370,
302585,
302656,
302657,
303342,
303344,
303345,
304185,
},
["Annullamento Rabbia"] = {
296329,
},
["Lucidità Lunare"] = {
296334,
296475,
},
["Attivatore Aura"] = {
296335,
296352,
},
["Allerta e Prudente"] = {
296336,
},
["Large Tesla Coil - Nearby Player Visual"] = {
296339,
},
["Spostamento Forzato sul Sedile 2"] = {
296351,
},
["Soggiogamento Spirito"] = {
296355,
},
["Ululato di Furia"] = {
296356,
},
["Maintain Summon Guardian - Avatar of Sacrifice (DNT)"] = {
296357,
},
["Perlustrazione Palazzo"] = {
296360,
300994,
303749,
305280,
},
["Soggiogamento Essenza"] = {
296365,
},
["Totem of Concealment Trigger [DNT]"] = {
296370,
},
["Soggiogamento Anima"] = {
296372,
296374,
},
["Maintain Summon Guardian - Avatar of Oblivion (DNT)"] = {
296376,
},
["Maintain Summon Guardian - Avatar of Bloodshed (DNT)"] = {
296377,
},
["Post Duel Conversation [DNT]"] = {
296378,
296689,
},
["Maintain Summon Guardian - Avatar of Bloodguard (DNT)"] = {
296379,
},
["Barra dell'Energia della Bobina Elettromagnetica Grande"] = {
296382,
},
["Carica Barra dell'Energia della Bobina Elettromagnetica Grande"] = {
296384,
},
["Ricevitore della Radio Criptata"] = {
296386,
},
["Radio Usa e Getta"] = {
296387,
},
["Potenziamento Elettrostordente"] = {
296390,
},
["Play Exit RTC (horde) [DNT]"] = {
296394,
},
["Aspirazione del Portale"] = {
296395,
296402,
296406,
},
["[DNT] Ship Burned Tracker"] = {
296397,
},
["[DNT] Check Ships"] = {
296403,
},
["[DNT] Raider Ships Participation"] = {
296404,
296405,
},
["[DNT] Credit - Raider Ships Burned"] = {
296407,
},
["Spettrotempesta"] = {
296408,
},
["Kill Credit - Visitor 3 - Clue"] = {
296409,
296519,
296520,
296521,
},
["Evocazione: Ser Pinnus Mrrgglton"] = {
296410,
296411,
},
["Aura della Doppia Visione"] = {
296412,
},
["Evocazione: Sentinella Pinnarossa"] = {
296416,
},
["Arcanado"] = {
296419,
296421,
304068,
304070,
},
["Evocazione: Idromante Pinnarossa"] = {
296425,
},
["Scarica di Arcanado"] = {
296428,
296430,
296449,
304065,
304066,
304067,
},
["Falci"] = {
296436,
},
["Bagno di Vuoto"] = {
296439,
},
["Inseguimento Vorace"] = {
296452,
402914,
403039,
426662,
426663,
},
["Sparizione nel Nulla"] = {
296454,
341907,
341918,
},
["Devastante"] = {
296458,
},
["Trappola della Burrasca"] = {
296459,
296460,
296462,
296506,
296508,
296509,
300098,
},
["Greasemonkey Skysneaker - Player (Reverse Cast)"] = {
296461,
},
["Utilizzo Intrufolacieli degli Svalvolatori"] = {
296463,
},
["Ripetitore di Rinforzo"] = {
296464,
299937,
301351,
302165,
302166,
302169,
302272,
303552,
303553,
303554,
},
["Teletrasporto: Porto di Zuldazar (Con Veicolo)"] = {
296466,
},
["Interazione (Evocazione: Intrufolacieli degli Svalvolatori)"] = {
296467,
},
["Frantumazione Corallo"] = {
296470,
296471,
},
["[DNT] Growth Stages"] = {
296472,
},
["Potenziamento del Cuore"] = {
296483,
296764,
302907,
},
["Retaggio del Gran Sacerdote"] = {
296485,
313892,
},
["Alterazione Meteorologica Binaria"] = {
296486,
296574,
},
["Selezionatore Definitivo"] = {
296493,
},
["Retaggio di Lama dell'Ombra"] = {
296499,
},
["Retaggio del Gran Signore"] = {
296502,
313843,
},
["Retaggio del Signore della Battaglia"] = {
296503,
313857,
},
["Retaggio dell'Assassino"] = {
296504,
},
["Retaggio del Signore della Morte"] = {
296507,
313850,
},
["Strisciante Inquietante"] = {
296510,
},
["Bobina Elettromagnetica"] = {
296511,
305038,
305040,
305041,
454912,
},
["Super Bomba 9000"] = {
296513,
},
["Breccia Mentale"] = {
296515,
},
["[DNT] Reality Boss FX"] = {
296516,
},
["Negazione ad Area Vita Batteria del Robot"] = {
296517,
},
["Artigli Famelici"] = {
296525,
296593,
},
["Attacco dell'Arpia"] = {
296526,
},
["[DNT] Credit - Sun Prophet Epaphos"] = {
296527,
},
["Teletrasporto Attacco dell'Arpia"] = {
296528,
},
["[DNT] Credit - Menepthah the Warbringer"] = {
296529,
},
["[DNT] Credit - Kames, Blade of the Dawn"] = {
296530,
},
["Riduzione Salute"] = {
296531,
},
["Detonazione A.T.O.M.I.C.A. v2"] = {
296533,
296541,
304719,
},
["Crescita Corallina"] = {
296534,
296554,
296555,
296556,
296569,
299584,
299689,
302858,
440424,
},
["[DNT] Credit - Minor Interact"] = {
296535,
316413,
},
["[DNT] Credit - Major Interact"] = {
296536,
316434,
},
["Standard Ghost Visual + FX"] = {
296538,
},
["Veleno della Foglia a Spirale"] = {
296539,
},
["Consumo Mentale"] = {
296540,
},
["[DNT] Credit - Small Treasure"] = {
296542,
319591,
},
["[DNT] Credit - Large Treasure"] = {
296543,
},
["Armatura di Gusci Conici"] = {
296547,
},
["Sparizione Imp"] = {
296557,
},
["Stasi Rampicante"] = {
296560,
},
["Contaminazione Terreno"] = {
296561,
},
["Scudo di Potenza"] = {
296571,
},
["PvP Rune Rejuv Visual (New)"] = {
296579,
},
["Evocazione: Potenziamento Rigenerazione"] = {
296580,
},
["PvP Rune Berserking Visual (New)"] = {
296582,
},
["PvP Rune Speed Visual (New)"] = {
296583,
},
["Evocazione: Potenziamento Berserker"] = {
296584,
},
["Evocazione: Potenziamento Velocità"] = {
296585,
},
["PvP Rune Haste Visual (New)"] = {
296588,
},
["PvP Rune Defense Visual (New)"] = {
296589,
},
["Pronta a partire"] = {
296590,
},
["Evocazione: Potenziamento Celerità"] = {
296591,
},
["Evocazione: Potenziamento Difesa"] = {
296592,
},
["Espresso dello Squalo Balena"] = {
296594,
305379,
},
["GIULIACC-371"] = {
296595,
296597,
},
["[DNT] Rumbling Earth"] = {
296604,
296619,
},
["Tamburo (Hobgoblin)"] = {
296605,
},
["Purificazione Schegge"] = {
296615,
},
["[DNT] Check Scorplings"] = {
296616,
},
["Cosmetic - Stand and Drink Breakable (Zandalari Bottle)"] = {
296617,
},
["Ingresso di Gral"] = {
296621,
},
["Amo delle Profondità"] = {
296623,
},
["Perforato"] = {
296624,
},
["[DNT] Ping Device"] = {
296628,
},
["Teletrasporto: Meccagon (Sottomarino dell'Orda)"] = {
296630,
},
["Enforcer Aura"] = {
296634,
},
["Assemblamento"] = {
296635,
298060,
299619,
307281,
358278,
359607,
359716,
360521,
366956,
370297,
370298,
370299,
401085,
405896,
417775,
471342,
1213755,
1213756,
1214328,
1214329,
1272083,
1272104,
},
["Destroying Statue Credit"] = {
296638,
},
["Estrazione Viticcio"] = {
296639,
381850,
412032,
413970,
414125,
414226,
1288383,
},
["Missile della Pietra Runica"] = {
296640,
},
["Raggio del Viticcio Sferzante"] = {
296642,
413987,
429600,
441534,
},
["Tonfi Sferzanti"] = {
296643,
414141,
430012,
1270904,
1271190,
},
["Dislocazione Temporale"] = {
296644,
299137,
299138,
299139,
299894,
411023,
418085,
418086,
418091,
},
["Area di Negazione Dispiegamento Robot"] = {
296645,
302167,
304805,
304859,
304861,
},
["Galleggiamento"] = {
296648,
},
["Controllo Guardiano"] = {
296649,
296652,
},
["Potenziamento (Veloce)"] = {
296655,
},
["Potenziamento (Lento)"] = {
296656,
},
["Interazione (Utilizzo Zaino a Reazione sulla Spiaggia)"] = {
296657,
297451,
},
["Zaino a Reazione (Con Fiamme)"] = {
296658,
},
["Rimozione: Zaino a Reazione (Con Fiamme)"] = {
296659,
},
["Onda Increspata"] = {
296662,
296671,
296688,
296913,
404819,
404821,
404829,
404830,
},
["Spostamento Barra"] = {
296666,
},
["Legalità"] = {
296667,
},
["Appendice Guardinga"] = {
296669,
296670,
296674,
},
["Loyalist Post Duel Conversation [DNT]"] = {
296672,
},
["Stage 5 Area Trigger [DNT]"] = {
296675,
},
["Stage 5 Area Trigger Cancel [DNT]"] = {
296676,
},
["Teletrasporto: Fuori dal Maelstrom"] = {
296682,
},
["Risonanza: Passo Frantumante"] = {
296683,
},
["Giudizio Ardente"] = {
296684,
},
["Zaino a Reazione (Con Fiamme - Dal Veicolo)"] = {
296685,
},
["Cancel: Jetpack (With Flames - Cast From Vehicle)"] = {
296686,
},
["Interazione (Utilizzo Zaino a Reazione al Sottomarino)"] = {
296690,
},
["Jailer Boss 02 - Visibility and Conversation"] = {
296694,
},
["Shade Boss 02 - Visibility and Conversation"] = {
296695,
},
["Tremore Riverberante"] = {
296698,
},
["Folata della Burrasca"] = {
296701,
304098,
387504,
454687,
},
["Conflagrazione Sacra"] = {
296702,
},
["Separazione dei Poteri"] = {
296704,
296716,
},
["8.2 Junkyard Dungeon - Teleport Effect"] = {
296719,
},
["Interazione (Evocazione: Disco dei Guardiani)"] = {
296720,
},
["Disco dei Guardiani"] = {
296721,
},
["Utilizzo Veicolo - Disco dei Guardiani"] = {
296722,
},
["[DNT] Solar Channel Omni"] = {
296723,
},
["Telonis' Prized Leather - Aggressive Faction (DNT)"] = {
296724,
},
["Urto del Cirripede"] = {
296725,
},
["Corallo Tagliente"] = {
296726,
296752,
302534,
303564,
303565,
303568,
303570,
303572,
303573,
304877,
},
["[DNT] Solar Channel Directed"] = {
296727,
},
["Sheza's Prized Leather - Aggressive Faction (DNT)"] = {
296728,
},
["Eruzione Velenosa"] = {
296729,
296732,
1294656,
1294965,
1294968,
1294997,
},
["Teletrasporto: Picco della Guglia"] = {
296730,
297103,
},
["Sistema di Difesa Bobina Elettromagnetica"] = {
296731,
},
["Cura Geomante"] = {
296749,
},
["Disassemblamento Pesce"] = {
296750,
},
["Oltre i Limiti"] = {
296755,
},
["Frantumatore della Sanità Mentale"] = {
296756,
},
["Falco dei Toccasole"] = {
296759,
},
["Canalizzazione Cuore"] = {
296760,
296761,
296763,
296765,
296766,
296776,
298076,
},
["Balance of Power"] = {
296767,
296768,
},
["Tentacoli Piombati"] = {
296769,
296854,
296857,
296873,
},
["Play RTC: MOTHER, Magni and the Dragons"] = {
296771,
296772,
305261,
305262,
},
["Play RTC: Magni Celebration"] = {
296773,
296775,
305263,
305264,
},
["Condotto Arcano"] = {
296774,
297938,
301647,
301648,
},
["Ira del Re del Sole"] = {
296778,
321866,
},
["Prescelto dal Re del Sole"] = {
296779,
},
["Summon Mechaspider - Test Drive"] = {
296787,
},
["Meccaciclo Modello W"] = {
296788,
304162,
},
["Cancel Mechaspider - Test Drive"] = {
296789,
},
["Calzature Gonfiabili per Cavalcature"] = {
296790,
296863,
299971,
301413,
},
["Favore di Chi-Ji"] = {
296793,
299726,
},
["Fiamma della Speranza"] = {
296794,
426958,
429604,
429633,
436975,
},
["Follia: Paura del Buio"] = {
296798,
},
["Occhio dello Zelante"] = {
296799,
},
["Modulo d'Intrappolamento A.T.O.M.I.C.A."] = {
296801,
296803,
},
["Evocazione: Chi-Ji"] = {
296802,
},
["Stendardo da Battaglia dei Ramkahen"] = {
296804,
296806,
296808,
},
["Tossine Territoriali"] = {
296807,
296812,
296836,
296853,
},
["Follia: Paura della Morte"] = {
296809,
},
["Titanic Forging - Check Demon Creator Range (DNT)"] = {
296811,
},
["Titanic Forging - Periodic Demon Creator Range Check (DNT)"] = {
296813,
},
["Benedizione della Gru"] = {
296814,
},
["Titanic Forging - Ping Despawn (DNT)"] = {
296816,
},
["Invocazione: Niuzao"] = {
296818,
296819,
296820,
},
["Freno d'Emergenza"] = {
296825,
296826,
},
["[DNT] Sealing Tomb"] = {
296828,
},
["Reclamation Device Threat Aura"] = {
296830,
},
["Autouccisione Istantanea"] = {
296832,
326096,
455323,
1253906,
1255709,
},
["Dogma Delirante"] = {
296833,
296834,
},
["Animamorta"] = {
296835,
},
["Bardatura Confortevole per Cavaliere"] = {
296837,
299293,
300027,
301411,
324735,
},
["Check Repair Cost (DNT)"] = {
296843,
},
["Equipaggiamento Riparato"] = {
296845,
},
["Aura Opprimente"] = {
296846,
296847,
},
["Verdetto Fanatico"] = {
296850,
296851,
296852,
},
["Remove a Stack of Mechagon- Mechaspider Tracking Aura"] = {
296859,
},
["Lettura Testo"] = {
296862,
},
["Nascondiglio di Sparachiodi"] = {
296867,
},
["Kill Credit - Brake"] = {
296869,
},
["Eruzione della Crescita Eccessiva"] = {
296870,
},
["Stasi del Crepuscolo"] = {
296871,
300648,
},
["Start Move Event [DNT]"] = {
296872,
},
["Evocazione: Skaggit"] = {
296878,
296917,
299857,
},
["Evocazione: Jack il Martello"] = {
296879,
297554,
299859,
},
["Evocazione: Ingegnere Svalvolatore 1"] = {
296880,
},
["Evocazione: Ingegnere Svalvolatore 2"] = {
296881,
},
["Evocazione: Ingegnere Svalvolatore 3"] = {
296882,
},
["Cripta Violata"] = {
296883,
},
["Personal Clone Desummon (DNT)"] = {
296889,
},
["Generic Ping Current Target (Same Creator)"] = {
296891,
},
["Generic Ping Current Target (Same Creator) - Throw Dynamite"] = {
296893,
},
["Potere Scatenato"] = {
296894,
302465,
349918,
},
["Shell Game Chest Aura"] = {
296899,
},
["Portale per Azsuna"] = {
296901,
},
["Place Wood Cover (DNT)"] = {
296919,
},
["Cosmetic - Reading Blueprint Breakable"] = {
296922,
},
["Apertura Camere della Crescita"] = {
296923,
},
["Cosmetic - Using Microscope Breakable (Goblin Female)"] = {
296924,
},
["A.T.O.M.I.C.A. Stravagante"] = {
296925,
296927,
296928,
},
["Azerite Elettrostatica"] = {
296930,
296938,
296939,
296940,
296941,
296942,
296943,
296944,
297229,
},
["[DNT] Test Set - Alliance Banner"] = {
296932,
},
["[DNT] Dragon Flight"] = {
296934,
},
["[DNT] Test Set - Alliance Accessory Right"] = {
296936,
},
["[DNT] Test Set - Alliance Accessory Left"] = {
296937,
},
["Generic Ping AOE 100 (Same Creator)"] = {
296945,
},
["Ologramma Materializzato"] = {
296946,
},
["[DNT] Test Set - Alliance Accessory Back"] = {
296948,
},
["[DNT] Test Set - Horde  Banner"] = {
296949,
},
["[DNT] Test Set - Horde Accessory Right"] = {
296950,
},
["[DNT] Test Set - Horde Accessory Left"] = {
296951,
},
["[DNT] Test Set - Horde Accessory Back"] = {
296953,
},
["[DNT] Test Set - Rogue Accessory Right"] = {
296960,
},
["Arcana Latente"] = {
296962,
296971,
305190,
},
["Inchiostro Conduttivo"] = {
296963,
296964,
302491,
302565,
302597,
},
["Clear Shell Aura"] = {
296965,
},
["Potenziamento Forgia"] = {
296966,
296968,
296998,
296999,
297009,
300966,
301199,
301200,
304967,
304968,
422939,
},
["Dolore d'Anima"] = {
296978,
},
["[DNT] Test Set - Rogue Accessory Back"] = {
296980,
},
["Giocattolo"] = {
296982,
296989,
},
["Creazione Giocattolo"] = {
296984,
},
["Giocattolo in Bocca"] = {
296985,
300563,
},
["Evocazione: Giocattolo"] = {
296986,
},
["Sparizione Totale"] = {
296987,
445908,
},
["Recupero Giocattolo"] = {
296991,
},
["[DNT] Ping Kirin Tor 1"] = {
296993,
},
["[DNT] Ping Kirin Tor 2"] = {
296994,
},
["[DNT] Ping Kirin Tor 3"] = {
296995,
},
["[DNT] Ping Kirin Tor BOSS"] = {
296996,
},
["[DNT] Test Set - Rogue  Banner"] = {
296997,
},
["[DNT] Test Set - Fishing Banner"] = {
297004,
},
["[DNT] Ping Sparring Targets"] = {
297005,
},
["Ricerca dei Civili"] = {
297006,
},
["[DNT] Ping Kalec 1"] = {
297008,
},
["Altrove"] = {
297011,
},
["Devastato"] = {
297012,
313985,
1299405,
},
["Legatura alla Realtà"] = {
297013,
},
["Grido del Padre del Branco"] = {
297016,
},
["Catena Spezzata della Sofferenza"] = {
297022,
},
["Catena della Sofferenza"] = {
297023,
297036,
297038,
297104,
305188,
},
["Occhio Penetrante"] = {
297027,
},
["Battle Ring Robot Defeated Credit"] = {
297029,
297030,
},
["Globo della Morte"] = {
297041,
297046,
297047,
297111,
},
["BAsta Non CHiedere E Trangugiare Tutte le Ordinazioni"] = {
297048,
297105,
297106,
297107,
},
["Evocazione: Prole Tempestosa"] = {
297049,
297052,
297062,
304193,
389877,
},
["Start RP Event [DNT]"] = {
297055,
298338,
298344,
},
["Statua d'Avorio"] = {
297060,
},
["Occhio di Theras"] = {
297061,
},
["Elisir di Slen"] = {
297067,
},
["Creazione Schemi del Nucleo Energetico"] = {
297068,
},
["[DNT] Test Set - Fishing Accessory Back"] = {
297069,
},
["[DNT] Test Set - Fishing Accessory Right"] = {
297071,
},
["Soppressione del Debole"] = {
297072,
297073,
297076,
},
["Kakavia Fragrante"] = {
297074,
297075,
297077,
},
["Meccaburger di Mek Dowel"] = {
297078,
297079,
297080,
},
["Patata Cotta col Teletrasporto"] = {
297081,
297082,
297083,
},
["Crocchetta Fritta degli Abissi"] = {
297084,
297085,
297086,
},
["Bil'tong"] = {
297087,
297088,
297089,
},
["Paracadute da Sella"] = {
297090,
300031,
301409,
},
["[DNT] Test Set - Fishing Accessory Left"] = {
297094,
},
["[DNT] Test Set - Rogue Accessory Left"] = {
297101,
},
["[DNT] Blue Dragon"] = {
297102,
},
["[DNT] Phase Shift"] = {
297109,
297112,
1239683,
1297368,
},
["Automovimento dello Schermo"] = {
297110,
368230,
1275674,
1304446,
},
["Difesa del Potere"] = {
297113,
297306,
299178,
300551,
300828,
300829,
},
["[DNT] Green Dragon"] = {
297123,
},
["[DNT] Purple Dragon"] = {
297124,
},
["[DNT] Red Dragon"] = {
297125,
},
["[DNT] Ping Kalec 2"] = {
297129,
},
["Frenesia Vendicativa"] = {
297131,
297138,
},
["Contromisura Difensiva"] = {
297133,
299428,
300996,
303941,
},
["[DNT] Ping Kalec 3"] = {
297136,
},
["[DNT] Test Set - No Banner"] = {
297141,
},
["[DNT] Test Set - No Accessory Back"] = {
297142,
},
["[DNT] Test Set - No Accessory Right"] = {
297143,
},
["[DNT] Test Set - No Accessory Left"] = {
297144,
},
["Spettatore"] = {
297145,
299996,
299998,
299999,
300000,
},
["Richiamo della Madre del Branco"] = {
297149,
297151,
},
["Potenziamento delle Luci"] = {
297150,
},
["Assalto dell'Oblio"] = {
297153,
},
["Talismano Abbandonato"] = {
297154,
},
["Bacchetta del Vuoto"] = {
297155,
},
["Motoruota delle Discariche"] = {
297157,
},
["Bestie delle Profondità"] = {
297158,
},
["Finestra di Costruzione: Trivella 3"] = {
297167,
},
["Fase della Morte"] = {
297169,
},
["Effetto di Transizione del Pavimento"] = {
297170,
},
["Mente Quasi Perduta"] = {
297173,
},
["Globo dell'Inversione"] = {
297175,
297180,
297182,
297183,
297186,
297188,
297189,
297191,
},
["Mente Perduta"] = {
297176,
302896,
316864,
316865,
319927,
322092,
337068,
474309,
},
["Contributo Pezzi di Ricambio (25) - Trivella 3"] = {
297179,
},
["Schiaffo Umido"] = {
297194,
430149,
},
["Fiamma di Smeraldo"] = {
297195,
},
["Scorta Reale"] = {
297196,
},
["Cameriera"] = {
297197,
},
["Azerite Esposta"] = {
297201,
297203,
297206,
},
["Incenerimento Instabile"] = {
297202,
297213,
297245,
313271,
},
["Vincolo dei Senzafede"] = {
297207,
297211,
297214,
297221,
297223,
297232,
297233,
},
["Raccoglimento Mentale"] = {
297209,
},
["Evocazione: Elementale Minore del Vuoto"] = {
297215,
},
["Contributo Cella d'Energia (1) - Trivella 3"] = {
297216,
},
["Predilezione della Forza"] = {
297217,
},
["Predilezione della Magia"] = {
297218,
},
["Mente Raccolta"] = {
297219,
},
["Fulmine Distorto"] = {
297220,
},
["Impeto Mareale"] = {
297228,
297231,
297234,
297594,
},
["Scarica Gassosa"] = {
297230,
},
["[DNT] Charge Barrier"] = {
297235,
},
["Bacio Oscuro"] = {
297236,
297268,
297271,
},
["Totem della Fame Eterna"] = {
297237,
},
["Rigenerazione Corallina"] = {
297238,
302836,
302844,
302851,
302855,
},
["[DNT] Ping Barricade"] = {
297239,
},
["Mente Ristabilita"] = {
297241,
305074,
313478,
},
["Affondo del Corno"] = {
297242,
297418,
},
["Gas Residuali"] = {
297244,
297252,
},
["Mente Perduta Ritrovata"] = {
297247,
},
["[DNT] AI Cast Ping"] = {
297253,
},
["Volto della Mente Perduta"] = {
297258,
297260,
},
["Abiura Acquatica"] = {
297267,
},
["Fluido Luminescente"] = {
297273,
},
["Evocazione: Fluido Luminescente"] = {
297274,
},
["Rituale di Alexstrasza"] = {
297275,
},
["Rituale di Merithra"] = {
297276,
},
["Rituale di Kalecgos"] = {
297277,
},
["Rituale di Corna Nere"] = {
297278,
},
["Rimozione Aura Rituale"] = {
297279,
},
["Poen Liberato"] = {
297280,
},
["Rituale di Cromie"] = {
297281,
},
["Alga Marina Appiccicosa"] = {
297282,
},
["Richiamo del Draco Nero"] = {
297285,
},
["Protocollo d'Evacuazione"] = {
297286,
302460,
302493,
304218,
306465,
306466,
306552,
306553,
311020,
311036,
311042,
311043,
312522,
314000,
314916,
314917,
319828,
320174,
470828,
470830,
},
["Sintonizzazione della Forgia"] = {
297289,
},
["Vista della Mente Perduta"] = {
297291,
},
["Guscio Spinoso"] = {
297292,
297304,
401209,
},
["Summon Admiral Garrick Guardian (DNT)"] = {
297295,
305596,
305660,
305661,
305749,
344382,
344383,
},
["Evocazione: Guardiano di Rupert"] = {
297296,
298935,
},
["Evocazione: Guardiano di Brok"] = {
297297,
297298,
},
["Dardo Rinfrescante"] = {
297303,
},
["Corruzione Mareale"] = {
297307,
},
["Furto Vitalità"] = {
297310,
1301641,
1301644,
},
["Folata di Vuoto"] = {
297315,
},
["Push Conversation"] = {
297317,
},
["Sfogo Zelante"] = {
297319,
297320,
297323,
},
["Sfogo Violento"] = {
297325,
386477,
386478,
},
["[DNT] Flying Barriers"] = {
297328,
},
["Evocazione: Avvistatori"] = {
297331,
},
["Inferno Oleoso"] = {
297339,
},
["Lancio Pietra Massiccia"] = {
297340,
297341,
},
["[DNT] Summoned Vehicle"] = {
297342,
},
["Aura Livello 6"] = {
297343,
297474,
297507,
297604,
297634,
297675,
},
["Aura Livello 7"] = {
297344,
297475,
297508,
297605,
297635,
297676,
},
["Aura Livello 8"] = {
297345,
297476,
297509,
297606,
297636,
297677,
},
["Aura Livello 9"] = {
297346,
297478,
297510,
297607,
297637,
297678,
},
["Aura Livello 10"] = {
297347,
297479,
297511,
297608,
297638,
297679,
},
["Aura Livello 11"] = {
297348,
297480,
297513,
297609,
297639,
297680,
},
["Aura Livello 12"] = {
297349,
297481,
297514,
297610,
297640,
297681,
},
["Aura Livello 13"] = {
297350,
297482,
297515,
297611,
297641,
297682,
},
["Aura Livello 14"] = {
297351,
297483,
297520,
297612,
297642,
297683,
},
["Aura Livello 15"] = {
297352,
297484,
297521,
297613,
297643,
297684,
},
["Aura Livello 16"] = {
297353,
297485,
297522,
297614,
297644,
297685,
},
["[DNT] N'Zoth Effect"] = {
297354,
},
["Aura Livello 17"] = {
297355,
297486,
297523,
297615,
297645,
297686,
},
["Aura Livello 18"] = {
297356,
297487,
297524,
297616,
297646,
297687,
},
["Aura Livello 19"] = {
297357,
297488,
297525,
297617,
297647,
297688,
},
["Aura Livello 20"] = {
297359,
297489,
297526,
297618,
297649,
297690,
},
["Aura Livello 21"] = {
297360,
297490,
297527,
297619,
297650,
297691,
},
["Aura Livello 22"] = {
297361,
297491,
297528,
297620,
297651,
297692,
},
["Aura Livello 23"] = {
297362,
297492,
297529,
297621,
297652,
297693,
},
["Aura Livello 24"] = {
297363,
297493,
297530,
297622,
297653,
297694,
},
["Aura Livello 25"] = {
297364,
297494,
297531,
297623,
297654,
297695,
},
["Anima della Vita e della Morte"] = {
297365,
298286,
298287,
298288,
},
["Aura Livello 26"] = {
297366,
297495,
297532,
297624,
297655,
297696,
},
["Aura Livello 27"] = {
297367,
297496,
297533,
297625,
297657,
297697,
},
["Aura Livello 28"] = {
297368,
297497,
297534,
297626,
297658,
297698,
},
["Aura Livello 29"] = {
297369,
297498,
297535,
297627,
297659,
297699,
},
["Aura Livello 30"] = {
297370,
297499,
297536,
297628,
297660,
297700,
},
["Rovesciamento della Fortuna"] = {
297371,
339495,
339498,
},
["Rovesciamento della Fortuna Superiore"] = {
297372,
},
["Ranghi Serrati"] = {
297373,
297377,
298022,
298050,
303123,
303179,
303180,
303182,
303199,
303203,
303227,
303245,
303247,
408811,
408813,
408838,
},
["Infusione della Forgia del Cuore"] = {
297374,
},
["Spirito della Conservazione"] = {
297375,
297546,
297547,
297935,
297961,
297964,
297965,
298184,
298309,
298312,
299149,
},
["Risolutezza della Fortuna"] = {
297376,
},
["Birra Rinfrescante"] = {
297379,
298012,
303241,
},
["Evocazione: Stirpe"] = {
297381,
297400,
420028,
1307133,
1307135,
},
["Dinamo della Nullificazione"] = {
297384,
298281,
298282,
298284,
467233,
467286,
467287,
467289,
467291,
},
["Rottura dei Ranghi"] = {
297385,
298070,
471645,
471648,
471650,
1216488,
1216489,
1216490,
},
["Impostazioni Protezione Iniziale"] = {
297386,
},
["Mente Rilasciata"] = {
297387,
},
["Pozza di Grasso"] = {
297389,
},
["Nella Visione"] = {
297394,
297408,
307783,
},
["Respinta e Morte di Trogg"] = {
297395,
},
["Lancio Selvaggio di Granate"] = {
297399,
297401,
298874,
298875,
},
["Bruciatore 5000"] = {
297405,
},
["Spirito Devoto"] = {
297411,
297412,
297542,
297544,
298185,
298302,
298304,
310530,
316007,
319919,
},
["Chiavi delle Catene"] = {
297413,
},
["Non in Formazione"] = {
297419,
},
["Furia di Torcali"] = {
297420,
297422,
},
["Carica a Salto Trogg"] = {
297424,
},
["Visione di Roccavento"] = {
297427,
},
["Nuoto"] = {
297428,
303487,
333688,
403075,
},
["Giavellotto di Suramar"] = {
297432,
297434,
301995,
303748,
},
["Spell Visual [DNT]"] = {
297433,
},
["[DNT] Barrier Trigger"] = {
297435,
297436,
},
["Selezionatore Incantesimo Dama Bracescura"] = {
297437,
},
["Vis Conchiglia"] = {
297438,
},
["No Vis Conchiglia"] = {
297439,
},
["Cosmetic - Fence Aura"] = {
297441,
},
["Esca su un Bastone"] = {
297445,
},
["Essenza del Soffio del Drago"] = {
297446,
},
["Denti Succhianti"] = {
297447,
},
["[DNT] Phase Aura"] = {
297448,
428304,
429756,
429761,
1230336,
1230357,
1237216,
1243329,
1243330,
1248081,
1281703,
1281704,
},
["[DNT] Voluntary Dismount"] = {
297449,
297450,
297452,
297453,
},
["Spinoso"] = {
297454,
},
["Detonazione del Tuono"] = {
297455,
297457,
297466,
},
["[DNT] Despawn All"] = {
297462,
},
["Individuazione Saldatore"] = {
297463,
297467,
},
["Zaino a Reazione (Con Fiamme + Animazione - Hobgoblin)"] = {
297464,
},
["Addosso!"] = {
297465,
301827,
},
["[DNT] Abandon Ping"] = {
297468,
},
["Aura Livello 1"] = {
297469,
297501,
297599,
297629,
297661,
},
["Aura Livello 2"] = {
297470,
297503,
297600,
297630,
297669,
},
["Aura Livello 3"] = {
297471,
297504,
297601,
297631,
297670,
},
["Aura Livello 4"] = {
297472,
297505,
297602,
297632,
297671,
},
["Aura Livello 5"] = {
297473,
297506,
297603,
297633,
297674,
},
["Nelu Ritrovato"] = {
297502,
},
["Salsiccia Deliziosa"] = {
297517,
},
["Principe Erazmin Ritrovato"] = {
297518,
298190,
},
["Fiamme Intense"] = {
297537,
297539,
390530,
458775,
458778,
},
["Verga del Re del Tuono"] = {
297545,
},
["Alfiere Morto"] = {
297549,
},
["Poen Ritrovato"] = {
297550,
},
["Sandel Ritrovato"] = {
297552,
},
["Raccolta di Veleno"] = {
297559,
},
["Figlia di Torcali"] = {
297560,
},
["Conchiglia Esterna Nascosta"] = {
297561,
},
["Consumo Salsiccia"] = {
297563,
297963,
303240,
},
["Sentenza Rinviata"] = {
297564,
297566,
297578,
302645,
302651,
302674,
303117,
304128,
},
["Ring of Hostility"] = {
297568,
},
["Ethereal Transmorpher"] = {
297571,
},
["Lavoro dei Murloc"] = {
297573,
},
["Zanna di Trematerra"] = {
297576,
297577,
297579,
300318,
},
["Stato Meccagnomo"] = {
297581,
},
["Cast Ice [DNT]"] = {
297583,
},
["Obbedienza o Sofferenza"] = {
297585,
303124,
},
["Armi di Azerite"] = {
297587,
},
["Scorta Riquadro Unità"] = {
297589,
},
["Totem d'Ambra"] = {
297590,
},
["Ping Stolen Tech"] = {
297596,
297597,
},
["Autonomia"] = {
297648,
297656,
297672,
297673,
303121,
312811,
312824,
312826,
},
["Pinzatina"] = {
297662,
},
["\"Smelly's Luckydo\" Phase"] = {
297667,
},
["Barra dell'Energia di Frantumazione Caricata"] = {
297689,
297701,
},
["Contribuito alla Piattaforma di Lancio"] = {
297702,
},
["AOE Kill Credit: Launch Pads"] = {
297703,
},
["Contributo Pezzi di Ricambio (20) - Piattaforma di Lancio 1"] = {
297704,
},
["Finestra di Costruzione: Piattaforma di Lancio 1"] = {
297705,
},
["Contributo Pezzi di Ricambio (20) - Piattaforma di Lancio 2"] = {
297707,
},
["Contributo Pezzi di Ricambio (20) - Piattaforma di Lancio 3"] = {
297708,
},
["Contributo Pezzi di Ricambio (20) - Piattaforma di Lancio 4"] = {
297709,
},
["Contributo Pezzi di Ricambio (20) - Piattaforma di Lancio 5"] = {
297710,
},
["Contributo Pezzi di Ricambio (20) - Piattaforma di Lancio 6"] = {
297711,
},
["Contributo Pezzi di Ricambio (20) - Piattaforma di Lancio 7"] = {
297712,
},
["Finestra di Costruzione: Piattaforma di Lancio 2"] = {
297714,
},
["Finestra di Costruzione: Piattaforma di Lancio 3"] = {
297715,
},
["Finestra di Costruzione: Piattaforma di Lancio 4"] = {
297716,
},
["Finestra di Costruzione: Piattaforma di Lancio 5"] = {
297717,
},
["Finestra di Costruzione: Piattaforma di Lancio 6"] = {
297718,
},
["Finestra di Costruzione: Piattaforma di Lancio 7"] = {
297719,
},
["Manette del Soggiogatore"] = {
297721,
297722,
},
["Parazoccoli del Passo Leggero"] = {
297729,
299712,
301412,
},
["Zainorazzo di Bullonaccio"] = {
297735,
1299345,
},
["Gerridi dei Lancialenza"] = {
297744,
297871,
299583,
},
["Richiamo di Kritch"] = {
297802,
},
["Incremento Punteggio"] = {
297815,
},
["Geyser del Vuoto"] = {
297819,
},
["Viscidume Tossico"] = {
297821,
297913,
298223,
},
["Void Crash [DNT]"] = {
297824,
297827,
297828,
297830,
},
["Frantumazione Molleggiata"] = {
297825,
297826,
},
["Scintilla Potente"] = {
297831,
297832,
297836,
297851,
301947,
301949,
304047,
},
["Strumenti dei Ladri Incantati"] = {
297833,
},
["Ondata Tossica"] = {
297834,
},
["Pulitura Carne"] = {
297837,
297839,
388952,
388953,
},
["Confronto con la Pazzia"] = {
297838,
297845,
},
["Sintonizzato col Vuoto"] = {
297840,
},
["Comando Solenne"] = {
297842,
297848,
298672,
299213,
299918,
299919,
300466,
301755,
301756,
302034,
302283,
302297,
303166,
},
["Evocazione: P.O.G.O."] = {
297847,
},
["Orbis di Cristallo"] = {
297849,
},
["Tiro di Scarti Fusi"] = {
297853,
297855,
},
["Evocazione: Cannone di Scarti"] = {
297856,
},
["Dardo di Scarti"] = {
297858,
},
["Bombone di Mordichiappe"] = {
297860,
297974,
},
["Circolo Punteggiato"] = {
297864,
297865,
},
["Prendimi!"] = {
297867,
297881,
},
["Evocazione: Ultr4-Bobina"] = {
297870,
},
["Pronto alla Caccia"] = {
297874,
},
["Sgorbio di Mobius"] = {
297876,
297877,
297878,
298838,
},
["Evocazione: Bestie di Carne"] = {
297879,
},
["Energia Effervescente"] = {
297882,
297883,
297899,
},
["Aura della Fase della Strada"] = {
297888,
},
["Addestramento Cucciolo"] = {
297889,
},
["Getto Natatorio"] = {
297890,
297891,
},
["Lancio Spugna"] = {
297894,
},
["Cuore Maledetto"] = {
297898,
297900,
297907,
342239,
342252,
343416,
343421,
},
["Spruzzo Sanitizzante"] = {
297901,
297904,
298133,
},
["Final Decree Visual"] = {
297905,
},
["Naga Nascosto"] = {
297906,
},
["Testimonianza Attacco"] = {
297908,
},
["Stand Alone Decree Visual"] = {
297915,
},
["Obey or Suffer Decree Visual"] = {
297916,
},
["Deferred Sentence Decree Visual"] = {
297917,
},
["Form Ranks Decree Visual"] = {
297918,
},
["Repeat Performance Decree Visual"] = {
297919,
},
["Ricordo delle Val'kyr"] = {
297921,
},
["Barriera di Cirripedi"] = {
297923,
},
["Desiderio"] = {
297934,
304260,
331972,
},
["Ricordi Dolorosi"] = {
297937,
304267,
324831,
326824,
326833,
327432,
},
["Saturazione del Vuoto"] = {
297939,
},
["Preparazione Arpione"] = {
297940,
},
["Derivazione Circuito Remoto"] = {
297941,
},
["[DNT] Ping Bee"] = {
297943,
298015,
},
["Uscita dalla Spedizione"] = {
297946,
330865,
330866,
},
["[DNT] Send Event: Fly In"] = {
297948,
297949,
},
["Alleato Trasportato"] = {
297950,
},
["Lancio Punitivo"] = {
297953,
297955,
297956,
297957,
297958,
306071,
},
["Annullamento Viscidume Tossico"] = {
297954,
},
["Proiezione del Vuoto"] = {
297959,
1299284,
},
["Evocazione: Decreti"] = {
297960,
},
["Infestazione Folle"] = {
297962,
},
["Divoramento Armamenti di Obleron"] = {
297966,
},
["Evocazione: Scorta dei Kyrian"] = {
297967,
297968,
},
["Eye of Fire Scene (DNT)"] = {
297973,
},
["Bacchetta della Diluvione"] = {
297977,
},
["[DNT] Seat Preparation"] = {
297978,
},
["8.2 - Mission - Darkmoon Faire - Contest - Cooldown"] = {
297979,
},
["Indicatore di Soffocamento"] = {
297980,
303051,
303232,
},
["Decreto: Ultima Parola"] = {
297984,
},
["Divoratore di Obleron"] = {
297988,
},
["Accordo della Celerità"] = {
297989,
297994,
298016,
},
["Accordo della Versatilità"] = {
297991,
297993,
297999,
},
["Accordo della Maestria"] = {
297995,
298001,
298002,
},
["Posizione del Giocatore"] = {
297996,
297997,
},
["Ping Rupert and Brok"] = {
297998,
},
["Kill Credit - Brok"] = {
298004,
},
["Lavori a Olio del Comune di Meccagon"] = {
298007,
},
["Accordo del Colpo Critico"] = {
298009,
298010,
298011,
},
["Detonazione di Freddo"] = {
298014,
},
["Ping Passenger 1"] = {
298019,
322439,
},
["Reverse Cast Ride Seat 3"] = {
298023,
},
["Ping Passenger 3"] = {
298024,
},
["Preda del Colpo Possente"] = {
298026,
},
["Pinzata della Chela"] = {
298029,
},
["Velo della Regina"] = {
298030,
},
["Guadagno di Potenza"] = {
298031,
305475,
309606,
310179,
319016,
319311,
353701,
386219,
},
["Tocco dell'Abisso"] = {
298033,
299243,
},
["Trigger Tracking Quest"] = {
298035,
},
["8.2 Missions - Horde - Troops Unlocked"] = {
298041,
},
["8.2 Missions - Alliance - Troops Unlocked"] = {
298042,
},
["Chiusura di Faglia Arcana"] = {
298047,
298565,
298654,
298657,
298659,
},
["Chiusura Runica Arcana"] = {
298048,
298598,
298661,
298663,
298665,
300496,
300857,
300927,
302286,
304095,
},
["Teletrasporto: Ultimo Piano"] = {
298058,
},
["Disenchanting (DNT)"] = {
298065,
},
["Proiezione Olografica"] = {
298067,
339778,
438103,
1226711,
1237355,
},
["Pietra del Ritorno Digitale Olografica"] = {
298068,
299411,
},
["Potere Risplendente"] = {
298072,
},
["Icore Sgocciolante"] = {
298077,
298087,
298100,
298102,
298103,
299095,
305225,
305227,
},
["Raggio del Caos"] = {
298079,
},
["Evocazione: Shaw"] = {
298089,
},
["Aura Nascosta Ranghi Serrati"] = {
298090,
},
["Annullamento Mantenimento Evocazioni"] = {
298091,
298406,
298498,
305506,
305921,
318912,
347828,
347832,
347834,
347835,
},
["Nuovo Piatto"] = {
298096,
298129,
303242,
},
["Frantumazione di Scartobot"] = {
298098,
},
["Small Fire (Cosmetic) (Smaller)"] = {
298099,
},
["Getto Antifiamma"] = {
298101,
298118,
},
["Taglio Ombroso"] = {
298104,
298105,
418294,
418295,
418296,
427022,
427025,
427100,
427102,
1226945,
1315573,
},
["Bunny Kill"] = {
298108,
},
["Isolante Bentico"] = {
298109,
},
["Giavellotto"] = {
298110,
298113,
298114,
},
["Globo di Marea"] = {
298111,
298115,
298116,
},
["Globi Fulminanti"] = {
298119,
298120,
298121,
298132,
},
["Viscidato"] = {
298124,
298125,
298259,
303530,
1304935,
},
["Teletrasporto Personale Appiccicoso"] = {
298126,
},
["Copertura Robot Appiccicoso"] = {
298127,
},
["Aura Dardi di Gelofolgore"] = {
298128,
},
["Dispositivo di Trasferimento Protocollo"] = {
298134,
},
["Gallina a Reazione d'Emergenza"] = {
298136,
299099,
374206,
374207,
},
["Scatola da Battaglia"] = {
298137,
},
["Fregio della Resistenza di Bullonaccio"] = {
298138,
298151,
420222,
},
["Requisizioni di Bullonaccio"] = {
298140,
},
["Sottoprocedura: Ottimizzazione"] = {
298141,
299464,
306242,
},
["Zin'anthid"] = {
298142,
298143,
298144,
},
["Ping Squirt Bot"] = {
298145,
298216,
},
["Pozione da Battaglia Superiore dell'Agilità"] = {
298146,
298729,
298730,
298731,
},
["Pozione da Battaglia Superiore dell'Intelletto"] = {
298152,
298741,
298742,
298743,
},
["Pozione da Battaglia Superiore della Tempra"] = {
298153,
298747,
298748,
298749,
},
["Pozione da Battaglia Superiore della Forza"] = {
298154,
298750,
298751,
298752,
},
["Pozione Superiore della Scorza d'Acciaio"] = {
298155,
298734,
298735,
298736,
},
["Puntura Desensibilizzante"] = {
298156,
},
["Pozione della Ricostruzione"] = {
298157,
298737,
298738,
298740,
},
["Fuga di Energie"] = {
298159,
298171,
298214,
298236,
298322,
298323,
},
["[DNT] Sausage Tracking"] = {
298162,
303207,
},
["Paralisi Cardiaca"] = {
298164,
},
["Annullamento Parziale Potenziamento di Smeraldo"] = {
298165,
},
["Annullamento Totale Potenziamento di Smeraldo"] = {
298166,
},
["Egida del Profondo"] = {
298168,
298169,
298174,
298186,
298353,
298503,
299237,
299238,
299239,
299240,
299273,
299275,
304693,
},
["Dispositivo Esplosivo Echeggiante"] = {
298175,
},
["Conversazione: Forze dei Naga"] = {
298177,
},
["Dati dell'Eco Esplosiva"] = {
298179,
298203,
},
["Modulo Ultr4: P.O.G.O."] = {
298188,
298255,
},
["Modulo Ultr4: Ultr4-Bobina"] = {
298189,
298257,
},
["Modulo Ultr4: Cannone di Scarti"] = {
298191,
298256,
},
["Spazio di Lotta"] = {
298194,
298195,
354030,
},
["Inversione Mentale"] = {
298201,
},
["Corsa dei Murloc!"] = {
298206,
},
["Trasferimento Protocollo"] = {
298208,
},
["Compressione Veleno"] = {
298210,
},
["Coperto di Carte"] = {
298211,
},
["Dardo di Liquame"] = {
298212,
338011,
},
["Amico Gigante"] = {
298217,
298361,
},
["Controllore del Decreto"] = {
298218,
},
["Pozione della Prossimità Potenziata"] = {
298225,
298726,
298727,
298728,
},
["Effetto Congelamento della Visione"] = {
298226,
},
["Vision Arc Area Trigger"] = {
298227,
},
["Eye Stalker Cosmetic"] = {
298230,
},
["Summon Prisoners (DNT)"] = {
298232,
326231,
},
["Evocazione: Ammiraglio Garrick"] = {
298233,
},
["Evocazione: Guardiano di Cork"] = {
298234,
},
["Summon Henry Garrick (DNT)"] = {
298235,
},
["Partenza Gigante"] = {
298237,
303827,
},
["Interazione (Evocazione: Simmetria)"] = {
298239,
},
["Travestimento da Ogre"] = {
298241,
},
["Fluido d'Incubazione"] = {
298242,
298306,
298314,
},
["Incursione Senza Talenti"] = {
298243,
},
["Guida di Simmetria"] = {
298248,
},
["Symmetry - Player (Reverse Cast)"] = {
298249,
},
["Potenziamento!"] = {
298253,
457276,
464168,
467063,
},
["Terra Calma"] = {
298254,
},
["Trasporto Cubo di Immondizia"] = {
298258,
310961,
},
["Decreto: Sentenza Rinviata"] = {
298260,
},
["Decreto: Ranghi Serrati"] = {
298261,
},
["Decreto: Autonomia"] = {
298262,
},
["Decreto: Obbedienza o Sofferenza"] = {
298263,
},
["Immunità al Viscidume Tossico"] = {
298264,
},
["Sogni Lucidi"] = {
298268,
298318,
298321,
298324,
298325,
298327,
298328,
298329,
298330,
298331,
298332,
298333,
298334,
298337,
298339,
298343,
298373,
298404,
298405,
299058,
299371,
299373,
304501,
304632,
304633,
},
["Pietra Massiccia"] = {
298272,
},
["Tridente Pronto"] = {
298276,
},
["Squalificato"] = {
298293,
326160,
328807,
392728,
},
["Collegamento della Pietra delle Maree"] = {
298294,
},
["Small Fire (Cosmetic) (Smaller) (Duration Short)"] = {
298299,
},
["Piastrella di Fiamme"] = {
298301,
},
["Armi d'Azerite"] = {
298310,
299734,
299738,
299739,
299740,
299741,
303450,
},
["Pozione della Risolutezza Concentrata"] = {
298317,
298744,
298745,
298746,
},
["Lancia Caricata"] = {
298320,
298422,
298425,
300605,
301078,
321009,
321034,
321088,
322137,
324663,
328462,
328463,
328466,
333887,
334207,
342652,
},
["KRISPYR"] = {
298326,
},
["[DNT] Chowdown Vision"] = {
298335,
},
["Fanghiglia Bioluminescente"] = {
298336,
},
["Schiacciamento Robot"] = {
298345,
},
["Detonazione Mareale"] = {
298356,
},
["Memoria dei Sogni Lucidi"] = {
298357,
298376,
298377,
299300,
299302,
299304,
299305,
299372,
299374,
300120,
303399,
303412,
},
["Luce Bioluminescente"] = {
298358,
298494,
299332,
},
["Ping Followers to Finish"] = {
298359,
},
["Guida Gigante"] = {
298362,
},
["Lancio Guscio"] = {
298364,
367329,
},
["Impatto dello Spirito"] = {
298366,
},
["Mollie"] = {
298367,
},
["Send Event - Group Splits Up"] = {
298374,
},
["Aggiunta Modificatore Chiave del Potere: Mietitura"] = {
298378,
},
["[DNT] Reset Chowdown"] = {
298392,
},
["Indulgenza Oscura"] = {
298394,
372972,
},
["Evocazione: Principe Erazmin"] = {
298395,
},
["Avviso: Emanazione dei Decreti"] = {
298401,
},
["Avviso: Sfogo Fanatico"] = {
298402,
},
["Arrivo del Supporto"] = {
298403,
},
["Forza Sprezzante"] = {
298407,
298409,
298444,
298445,
298448,
298449,
298450,
299375,
299377,
302917,
302932,
304038,
},
["Potere dell'Essenza"] = {
298423,
},
["Rompimento Uova"] = {
298426,
},
["Linfa Vivente"] = {
298429,
302659,
},
["Spruzzo Amniotico"] = {
298430,
298435,
298443,
298458,
298465,
302049,
305246,
305248,
307253,
},
["Acume del Macchinista"] = {
298431,
298433,
300693,
300718,
300761,
300762,
300769,
300770,
},
["Barra dell'Energia dell'Ondata Tossica"] = {
298432,
298434,
},
["Rigenerazione Oceanica"] = {
298437,
298438,
298512,
298515,
300786,
},
["Moltiplicatore di Forza"] = {
298439,
298440,
300690,
300691,
300788,
300795,
300801,
300802,
300809,
300893,
355782,
1244443,
1244446,
},
["Protetto da Sparachiodi"] = {
298451,
},
["Forza Indomabile"] = {
298452,
298453,
298455,
298456,
298457,
299321,
299322,
299323,
299324,
299376,
299378,
},
["Protetto da Mastro Meccanista Granfavilla"] = {
298454,
},
["Assalto Aereo di Sparachiodi"] = {
298460,
},
["Pittura a Spruzzo - Arancione"] = {
298469,
},
["Pittura a Spruzzo - Blu"] = {
298471,
},
["Apparizione Cucciolo di Spirafonda"] = {
298472,
},
["Goccia di Cascata"] = {
298474,
},
["Remove Gossip from Self [DNT]"] = {
298476,
},
["Elmetto Trogg 2"] = {
298478,
300625,
},
["Arma Spazzatura Trogg 1"] = {
298479,
},
["Arma Spazzatura Trogg 2"] = {
298480,
},
["Arma Spazzatura Trogg 3"] = {
298481,
},
["Elmetto Trogg 3"] = {
298482,
},
["Impatto Lancio Spazzatura"] = {
298483,
},
["Assalto Aereo di Granfavilla"] = {
298487,
},
["Evocazione: Genn"] = {
298489,
302562,
302563,
},
["Mantenimento Evocazione: Assalto Pietra delle Maree"] = {
298492,
},
["Scatto Difesa Antica"] = {
298496,
},
["Pietra delle Maree al Sicuro"] = {
298500,
303750,
},
["Distruzione Catapulta"] = {
298501,
},
["Manichino"] = {
298505,
300167,
306283,
314065,
314184,
317127,
317251,
319084,
319097,
319335,
320598,
332149,
333718,
342516,
344899,
345732,
346731,
348550,
348670,
348671,
359260,
365628,
368526,
415057,
467422,
474364,
1219647,
1219650,
1220598,
1220612,
1220613,
1222029,
1243085,
1243459,
1289924,
1299200,
},
["[DNT] Ping Kalec 4"] = {
298507,
},
["Sfinimento Eterno"] = {
298508,
298509,
},
["Tossina Mentale Aqiri"] = {
298510,
298514,
315973,
},
["Stage 2 Area Trigger Loc 1 [DNT]"] = {
298517,
},
["Stage 2 Area Trigger Loc 1 Cancel [DNT]"] = {
298518,
},
["Dono dello Stormo Azzurro"] = {
298519,
},
["Stage 2 Area Trigger Loc 2 [DNT]"] = {
298520,
},
["Stage 2 Area Trigger Loc 2 Cancel [DNT]"] = {
298521,
},
["Muta dell'Anfratto delle Uova"] = {
298522,
298525,
298526,
},
["Stage 2 Area Trigger Loc 3 [DNT]"] = {
298523,
},
["Stage 2 Area Trigger Loc 3 Cancel [DNT]"] = {
298524,
},
["Boiling Cauldron Phase Aura (DNT)"] = {
298530,
},
["Capo dello Sciame"] = {
298532,
},
["Per lo Sciame!"] = {
298533,
},
["Trasformazione: Kalecgos"] = {
298537,
},
["Risucchio Difesa Antica"] = {
298539,
300205,
300334,
300365,
300491,
302031,
302032,
302497,
303456,
303692,
},
["Nemici sconfitti"] = {
298540,
},
["[DNT] Ping Ebonhorn"] = {
298546,
},
["Incubatore Massiccio"] = {
298548,
304347,
305347,
},
["Prison Cell Visuals"] = {
298549,
},
["Abbraccio del Drago"] = {
298556,
},
["Riverberi Persistenti"] = {
298561,
},
["Fessura Frammentata"] = {
298562,
},
["Tremori Violenti"] = {
298563,
},
["Forza dello Spezzamondi"] = {
298564,
298568,
},
["Energizzazione Difesa Antica"] = {
298567,
},
["Anima Prosciugata"] = {
298569,
339251,
},
["Arma Spazzatura Trogg 4"] = {
298570,
},
["Tempesta Tettonica"] = {
298572,
},
["Lancia Gelida"] = {
298574,
299222,
299235,
299414,
356414,
},
["Risonanza Terrigena"] = {
298576,
298578,
},
["Risucchio Protezione"] = {
298577,
},
["Termine Scavi"] = {
298579,
},
["Scossa delle Fondamenta"] = {
298581,
298582,
338252,
338266,
385513,
385514,
},
["Arretramento"] = {
298584,
298585,
384904,
386547,
},
["Burnout Visuals"] = {
298586,
},
["Mount Construction Tracking Quest 1 (no Phase Shift)"] = {
298589,
},
["Contusione Totemica"] = {
298590,
},
["Aculeo Luminoso"] = {
298594,
298595,
305337,
305404,
},
["Sguardo di Zharessa"] = {
298599,
299413,
},
["Crogiolo delle Fiamme"] = {
298601,
298603,
298604,
298605,
},
["Arcane Ritual (DNT)"] = {
298608,
},
["RIUSAMI"] = {
298610,
},
["Aura Elettrica"] = {
298612,
},
["Risolutezza Concentrata"] = {
298614,
},
["Runa Vantus - Comandante Abissale Sivara"] = {
298622,
298629,
},
["Runa Vantus - Palazzo Eterno"] = {
298625,
298639,
298647,
298648,
},
["Runa Vantus - Radiosità di Azshara"] = {
298631,
298640,
},
["Runa Vantus - Behemoth Acquanera"] = {
298632,
298642,
},
["Runa Vantus - Dama Bracescura"] = {
298633,
298643,
},
["Runa Vantus: Orgozoa"] = {
298635,
298644,
},
["Runa Vantus - Corte della Regina"] = {
298636,
298645,
},
["Runa Vantus: Za'qul, Araldo di Ny'alotha"] = {
298637,
298646,
},
["Marea Rigenerativa"] = {
298641,
305451,
},
["Pozza Corrotta"] = {
298649,
},
["Kill Credit: Attrition"] = {
298652,
298653,
298673,
},
["Ridirezionamento Energia"] = {
298655,
},
["Posizione Difensiva"] = {
298670,
420508,
1235831,
},
["Pezzi di Ricambio Gratuiti"] = {
298678,
},
["[DNT] Channel Necro Directed"] = {
298679,
},
["Creazione Granchio"] = {
298684,
},
["Armonia Termale"] = {
298685,
},
["Assorbimento Fluidi"] = {
298689,
},
["Benedizione di Ahune"] = {
298692,
},
["Scossa del Portabobine"] = {
298695,
},
["Coilbearer Zap Visual"] = {
298696,
},
["Elementale Corrotto"] = {
298697,
299447,
},
["Rilevatore di Metalli"] = {
298700,
},
["Generatore di Corrente Ascensionale"] = {
298703,
},
["Credit Counter"] = {
298708,
},
["Cacciatore Assassino Sconfitto"] = {
298709,
},
["Dispositivo di Ossigenazione Supplementare"] = {
298710,
},
["Pronto con Secchio"] = {
298711,
},
["[DNT] Unearthing"] = {
298714,
},
["Kill Credit - Ritual Complete"] = {
298715,
},
["Inno di Battaglia"] = {
298717,
},
["Megatormento"] = {
298718,
302681,
302682,
302687,
304452,
304465,
},
["[DNT] Skeleton Break"] = {
298720,
},
["Polvere del Crepuscolo"] = {
298721,
342886,
},
["Incantamento Mareale"] = {
298722,
},
["Aggiornamento Interazioni Personaggio Dopo 1 Sec"] = {
298724,
},
["Evocazione: Theronar"] = {
298733,
},
["Drago Attaccato"] = {
298753,
},
["Attacco del Drago"] = {
298755,
},
["Sovraccarico Terremoto"] = {
298765,
},
["Montagne Malferme"] = {
298767,
381726,
},
["Urto Predominante"] = {
298774,
},
["General Trigger 50 to Theronar"] = {
298779,
},
["Protezione d'Azerite"] = {
298785,
298802,
298805,
299681,
299682,
299683,
300065,
300066,
300067,
302929,
302930,
302931,
},
["Globi Arcani"] = {
298787,
385971,
385974,
386544,
387691,
396817,
},
["Fantaplasma Astrale"] = {
298789,
},
["Opale Oscuro Versatile"] = {
298794,
},
["[DNT] Drowned Spirit"] = {
298795,
},
["Spinello Sabbioso Rapido"] = {
298796,
},
["Ribes di Mare Magistrale"] = {
298797,
},
["Lapislazzuli di Lava Mortale"] = {
298798,
},
["Occhio della Forza del Leviatano"] = {
298799,
},
["Occhio dell'Agilità del Leviatano"] = {
298800,
},
["Occhio dell'Intelletto del Leviatano"] = {
298801,
},
["Segreto della Fiamma Vivente"] = {
298803,
},
["Evocazione: Mucchi di Carne"] = {
298804,
298809,
298817,
},
["Consumato dalla Fiamma"] = {
298806,
298810,
298811,
298813,
422641,
},
["Morte Apparente con Animazioni Speciali"] = {
298807,
328382,
},
["Teletrasporto Attacco del Drago"] = {
298808,
},
["[DNT] Objective 01 Participation"] = {
298812,
298814,
},
["[DNT] Ping Spirits"] = {
298815,
},
["[DNT] Credit - Objective 01"] = {
298818,
},
["Profanazione Protezione"] = {
298822,
298824,
298825,
298868,
},
["Dispositivo d'Emergenza Antigravità"] = {
298823,
},
["Conferimento Animus a Krelun"] = {
298827,
},
["Krelun"] = {
298828,
},
["Conversione del Vuoto"] = {
298829,
},
["Completamento Attacco del Drago"] = {
298830,
},
["Scivolata Elettrica"] = {
298833,
298849,
298881,
298882,
298888,
298889,
298890,
},
["Fine del Giro"] = {
298834,
298944,
299125,
},
["Tonico Superiore delle Correnti"] = {
298836,
298842,
298843,
298845,
},
["Tonico Superiore degli Abissi Infiniti"] = {
298837,
298846,
298847,
298848,
},
["Tonico Superiore dell'Orizzonte Vasto"] = {
298839,
298850,
298851,
298852,
},
["Tonico Superiore della Risacca"] = {
298841,
298853,
298854,
298855,
},
["Tentacoli Sferzanti"] = {
298856,
298857,
298866,
312258,
},
["Protezione Profanata"] = {
298858,
},
["Tonico Superiore Mistico"] = {
298859,
},
["Calderone Superiore Mistico"] = {
298860,
298861,
298862,
298863,
298864,
},
["Simulatore Oceanico"] = {
298869,
},
["Squartamento Tempestoso"] = {
298870,
},
["Vincolo dello Sciamano"] = {
298871,
306322,
306323,
306324,
306325,
},
["Grido Lamentoso"] = {
298872,
298876,
},
["BfA 8.2 Patch Quest Launch"] = {
298879,
},
["Gila Intrecciacavi - Scrittura Note"] = {
298880,
},
["Codice del Chiaroveggente"] = {
298883,
},
["Dono del Chiaroveggente"] = {
298884,
},
["Invocazione del Chiaroveggente"] = {
298885,
},
["Mito del Chiaroveggente"] = {
298886,
},
["Ultimatum del Chiaroveggente"] = {
298887,
},
["Fiamma Pervasiva"] = {
298891,
298905,
298963,
},
["Fauce Crepitante"] = {
298893,
},
["Temp Scene (DNT)"] = {
298896,
},
["Caricamento Batteria"] = {
298897,
299112,
},
["Partenza!"] = {
298898,
298900,
},
["Light Fog (DNT)"] = {
298899,
},
["Camuffamento Necrotico"] = {
298906,
306095,
},
["Venti della Resistenza"] = {
298910,
},
["Folgore Ardente"] = {
298911,
},
["Cacciatore di Demoni: Incantesimo Iniziale"] = {
298915,
},
["Ritorno al Tempio Nero: Riproduzione Filmato"] = {
298916,
},
["Incantesimo Manichino"] = {
298923,
304040,
332850,
},
["Filmato di Suramar"] = {
298925,
},
["Orotron 7000"] = {
298926,
298930,
},
["Granpestatura di Zin'anthid"] = {
298927,
},
["Identificazione Amico/Nemico"] = {
298928,
},
["Inchiostro Granata"] = {
298929,
},
["Attivazione Forgia del Cuore di Azeroth"] = {
298931,
},
["Ingrandimento Bolla"] = {
298932,
298949,
298953,
},
["Tappo"] = {
298933,
},
["Camuffamento Elementale"] = {
298934,
378814,
378887,
},
["Evocazione: Guardiano di Ralia"] = {
298937,
},
["Sigillatura della Barriera di Fuoco"] = {
298939,
},
["Spaccadardi"] = {
298940,
298942,
},
["Ping Rupert and Ralia"] = {
298941,
},
["Gettafumo"] = {
298943,
},
["Chela Devastante"] = {
298945,
},
["Investimento"] = {
298946,
298947,
298957,
},
["Camuffamento Economico da K'thir"] = {
298948,
},
["Resistori Elettromagnetici"] = {
298950,
},
["Burrasca Avvolgente"] = {
298951,
},
["Oblazione Ignan"] = {
298952,
},
["Frenesia Bestiale"] = {
298954,
},
["Riserva d'Aria"] = {
298955,
},
["Eruzione Caustica"] = {
298956,
358058,
358059,
358060,
372045,
373927,
395363,
449033,
449034,
449037,
1290154,
},
["Spunta Tracciamento Missione"] = {
298959,
299135,
300760,
302637,
302967,
302968,
302969,
302970,
303635,
303637,
303638,
303639,
303640,
303641,
303642,
303643,
303645,
303646,
303647,
303648,
303649,
303650,
303652,
303653,
303654,
303655,
303656,
303658,
303659,
303660,
303661,
303662,
303663,
303664,
303665,
303666,
303667,
303668,
303669,
303670,
303671,
346867,
1292545,
1294673,
1298241,
1298242,
},
["Reclamo..."] = {
298962,
298967,
298987,
300844,
300845,
300846,
},
["Pristy - Advice - Polite (JDA)"] = {
298964,
},
["Guscio da Guerra Indurito"] = {
298966,
298968,
},
["Pristy - Advice - Angry (JDA)"] = {
298970,
},
["Filmato Introduttivo di Nazjatar"] = {
298972,
298976,
299078,
299079,
299081,
},
["Possesso Richter"] = {
298973,
},
["Christy - Advice - Polite (JDA)"] = {
298980,
},
["Christy - Advice - Angry (JDA)"] = {
298981,
},
["Prince - Advice - Polite (JDA)"] = {
298982,
},
["Prince - Advice - Angry (JDA)"] = {
298983,
},
["UseStanding"] = {
298986,
},
["Cielo Annegato"] = {
298988,
},
["Profondità Richiamanti"] = {
298989,
298990,
},
["Pietra Alchemica Abissale"] = {
298995,
},
["Pietra Alchemica Devastante"] = {
298996,
},
["Pietra Alchemica Ascesa"] = {
298997,
},
["Gambali Foderati di Osmenite"] = {
298998,
},
["Gambali Foderati Rinforzati di Osmenite"] = {
298999,
},
["Gambali Foderati a Bande di Osmenite"] = {
299000,
},
["Cinturone di Osmenite"] = {
299001,
},
["Cinturone Rinforzato di Osmenite"] = {
299002,
},
["Cinturone a Bande di Osmenite"] = {
299003,
},
["Occhiali Sintetici Abissali"] = {
299004,
},
["Occhiali Sintetici A5C-35-1"] = {
299005,
},
["Occhiali Sintetici A5C-35-1 Caricati"] = {
299006,
},
["Visori Meccanici Abissali"] = {
299007,
},
["Visori Meccanici A5C-35-1"] = {
299008,
},
["Visori Meccanici A5C-35-1 Caricati"] = {
299009,
},
["Bifocali Bioniche Abissali"] = {
299010,
},
["Bifocali Bioniche A5C-35-3"] = {
299011,
},
["Bifocali Bioniche A5C-35-3 Caricate"] = {
299012,
},
["Lenti Ortogonali Abissali"] = {
299013,
},
["Lenti Ortogonali A5C-35-3"] = {
299014,
},
["Lenti Ortogonali A5C-35-3 Caricate"] = {
299015,
},
["Anello dell'Occhio del Leviatano"] = {
299016,
},
["Anello dell'Occhio del Leviatano Devastante"] = {
299017,
},
["Anello dell'Occhio del Leviatano Asceso"] = {
299018,
},
["Stivali di Cuoio Riesumato"] = {
299019,
},
["Stivali Rinforzati di Cuoio Riesumato"] = {
299020,
},
["Stivali a Bande Riesumati"] = {
299021,
},
["Gambiere di Cuoio Riesumato"] = {
299022,
},
["Gambiere Rinforzate di Cuoio Riesumato"] = {
299023,
},
["Gambiere a Bande Riesumate"] = {
299024,
},
["Stivali di Scagliarupe"] = {
299025,
},
["Stivali Rinforzati di Scagliarupe"] = {
299026,
},
["Stivali a Bande di Scagliarupe"] = {
299027,
},
["Gambali di Scagliarupe"] = {
299028,
},
["Gambali Rinforzati di Scagliarupe"] = {
299029,
},
["Gambali a Bande di Scagliarupe"] = {
299030,
},
["Guanti di Tessuto Mareale Dorato"] = {
299031,
},
["Guanti Rinforzati di Tessuto Mareale Dorato"] = {
299032,
},
["Guanti a Bande di Tessuto Mareale Dorato"] = {
299033,
},
["Brache di Tessuto Mareale Dorato"] = {
299034,
},
["Brache Rinforzate di Tessuto Mareale Dorato"] = {
299035,
},
["Brache a Bande di Tessuto Mareale Dorato"] = {
299036,
},
["Srotolamento"] = {
299037,
299043,
1261693,
},
["Annullamento Circuito Sinaptico"] = {
299042,
},
["Construction - Gears Visual - Flame Turret"] = {
299044,
},
["Construction - Gears Visual - Launch Pad"] = {
299045,
},
["Sottoprocedura: Deframmentazione"] = {
299047,
},
["Cuore della Forgia"] = {
299049,
299050,
},
["Scene Linger (DNT)"] = {
299052,
305665,
306153,
306288,
344301,
344303,
344385,
344934,
354006,
357533,
361474,
},
["Analisi Traiettoria"] = {
299053,
299054,
},
["Sottoprocedura: Ricalibrazione"] = {
299062,
299064,
},
["Incantamento Acque"] = {
299068,
299069,
299272,
},
["Ritardo Scena"] = {
299070,
},
["Abbandono Missione: 56043"] = {
299071,
299073,
299074,
},
["[DNT] 8.1.5 Outland Shadowmoon Valley Hotfix for Kul Tiran Netherwing Rep Bug WOW8-91333 (ELM)"] = {
299082,
},
["Fulmine Aracnoide"] = {
299086,
},
["Efficacia Scioccante"] = {
299087,
},
["Controllo Territoriale"] = {
299090,
},
["Volo: Revendreth"] = {
299092,
344599,
},
["Schioccatore Strillaspine"] = {
299100,
},
["Spinta a Sinistra"] = {
299103,
},
["Generatore di Tunnel Spaziotemporali: Kul Tiras"] = {
299105,
},
["Generatore di Tunnel Spaziotemporali: Zandalar"] = {
299106,
},
["Globo dell'Annientamento"] = {
299108,
299110,
299111,
},
["Spinta a Destra"] = {
299113,
},
["Abbandono Missione: 56044"] = {
299116,
299117,
299118,
},
[" Volo: Bastione"] = {
299119,
344595,
},
["Volo: Maldraxxus"] = {
299120,
334503,
344589,
},
["Volo: Selvarden"] = {
299121,
344600,
},
["20% Wrapper - Rustbolt Rebellion"] = {
299123,
301803,
},
["5% Wrapper - Rustbolt Rebellion"] = {
299124,
},
["Camuffamento da Robot del Mercato Nero"] = {
299126,
},
["Radio Criptata del Mercato Nero"] = {
299127,
299128,
300275,
},
["Futuro Alternativo"] = {
299129,
},
["NRG-100 Interact Creature Visuals"] = {
299130,
},
["Evocazione: Monoruota di Izira"] = {
299132,
},
["Guida Modello W"] = {
299134,
},
["Anim Replacement - Gnome Bar"] = {
299136,
},
["Scansione Banche Dati"] = {
299140,
299143,
},
["GLOBAL - Hide Players (DNT)"] = {
299141,
322722,
},
["Immune"] = {
299144,
348970,
1310611,
},
["Scenario Complete"] = {
299154,
},
["Pacificatore di Meccagon"] = {
299158,
},
["Meccaragno di Scarti"] = {
299159,
},
["Esclusione Punto Nuvola di Fumo"] = {
299160,
299162,
},
["[DNT] Conversation: Ebonhorn"] = {
299161,
},
["Condition Aura - The Dragon's Spine"] = {
299163,
},
["Arcano Instabile"] = {
299165,
299166,
382055,
1232900,
},
["Impulso al Plasma"] = {
299167,
},
["Frantumazione di Sabbia"] = {
299169,
},
["Resistore di Bullonaccio"] = {
299170,
},
["Unione Porzioni di Pappa"] = {
299176,
299177,
},
["Visione di N'zoth"] = {
299184,
306114,
307237,
307254,
308880,
318448,
1243106,
1243114,
},
["Esclusione Punto di Carica del Meccaciclo"] = {
299185,
299187,
},
["Potenziamento Avventuriero Sperimentale"] = {
299186,
299536,
299537,
},
["Impervio"] = {
299189,
331036,
},
["Carica del Campione"] = {
299190,
299191,
299195,
299197,
},
["Lama Falciante"] = {
299192,
1296318,
1296366,
1296388,
},
["Potenza della Nebbia"] = {
299196,
},
["Detonazione del Condensatore"] = {
299198,
},
["Calibrazione Modalità di Volo"] = {
299199,
},
["Saldatore al Plasma"] = {
299201,
299210,
},
["Congrega dei Kyrian"] = {
299204,
299294,
},
["Congrega dei Venthyr"] = {
299205,
299295,
},
["Congrega dei Silfi della Notte"] = {
299206,
299351,
},
["Congrega dei Necrosignori"] = {
299207,
},
["Giocattoli Rissaioli"] = {
299208,
299209,
299211,
},
["[DNT] Objective 02 Participation"] = {
299228,
299229,
},
["[DNT] Rune Tracker"] = {
299230,
299233,
},
["[DNT] Check Runes"] = {
299231,
},
["[DNT] Credit - Objective 02"] = {
299232,
},
["Cosmetic - Void Conduit Influence"] = {
299244,
},
["Rimozione Aure Pulizia"] = {
299245,
},
["[DNT] Carry Weapons"] = {
299247,
},
["Consumo Bevanda"] = {
299248,
303243,
303634,
303680,
312093,
314646,
324528,
347861,
362995,
367178,
369161,
369162,
393042,
394315,
394316,
394350,
397125,
400193,
410943,
428659,
439050,
441244,
443300,
1214459,
1214520,
1214521,
1214522,
1233339,
},
["Soffri!"] = {
299249,
},
["Obbedisci!"] = {
299251,
},
["Marcia!"] = {
299252,
303480,
305387,
305399,
},
["Fermati!"] = {
299253,
305488,
305499,
},
["Aggregati!"] = {
299254,
},
["Isolati!"] = {
299255,
305365,
},
["Cosmetic - SitGround and Drink Breakable (Kaja Cola)"] = {
299262,
},
["Aura Guida del Veicolo"] = {
299263,
},
["Sanzione"] = {
299276,
},
["Arrosto"] = {
299284,
401533,
},
["Dissolvenza in Nero Dislocazione Temporale"] = {
299285,
},
["Parazoccoli Alleggeriti di Monelite"] = {
299291,
},
["Increspatura Spaziale"] = {
299306,
299307,
299309,
299310,
302731,
302732,
302770,
302778,
302780,
302864,
302910,
302982,
302983,
},
["[DNT] Keg Tapping"] = {
299339,
},
["Congrega dei Signori della Morte"] = {
299352,
},
["Presa Ottuplice"] = {
299379,
},
["Victory Scene (DNT)"] = {
299380,
},
["E uno Squalo!"] = {
299381,
},
["Nimbus Galvanizzante"] = {
299388,
299389,
},
["Fog Cloud [DNT]"] = {
299390,
},
["Abbraccio Infuocato"] = {
299396,
},
["[DNT] Hivemother Rep Turn-In"] = {
299397,
299398,
299399,
303685,
},
["[DNT] Drone Rep Turn-In"] = {
299402,
299403,
299404,
303704,
},
["[DNT] Honey Bee Rep Turn-In"] = {
299405,
299406,
299407,
303709,
},
["[DNT] Queen Rep Turn-In"] = {
299408,
299409,
299410,
303707,
},
["Ombre Pulsanti"] = {
299412,
299435,
},
["Bobina Caricata"] = {
299415,
299416,
299417,
301689,
301691,
301692,
456617,
456619,
},
["Richiamo dell'Oceano"] = {
299418,
299421,
299427,
299555,
},
["Salto Fuori dal Fumo"] = {
299420,
},
["Scivolata Elettrica dal Fumo"] = {
299422,
},
["Raffica Congelata"] = {
299423,
299424,
299425,
299426,
299532,
327325,
327326,
327338,
392493,
392496,
392498,
1223020,
1223021,
1223024,
},
["Malfunzionamento: Guasto Meccanico!"] = {
299431,
},
["Malfunzionamento: Guasto Inibitore!"] = {
299432,
},
["Urto Rabbioso"] = {
299434,
299806,
299807,
440448,
},
["Malfunzionamento: Guasto Critico!"] = {
299437,
},
["Decreto Protetto"] = {
299440,
},
["Cosmetic - Chef's Hat visual for Ogres"] = {
299441,
},
["Totem Of Concealment Area Trigger Cancel [DNT]"] = {
299442,
},
["Scudo Respingente"] = {
299443,
396964,
},
["Occhiali per Apivedenti"] = {
299445,
},
["[DNT] Despawn Stalker"] = {
299446,
},
["Riciclatore"] = {
299449,
299450,
1220752,
1220757,
1221313,
},
["Sottoprocedura: Riparazioni d'Emergenza"] = {
299453,
},
["Potenziamenti al Terremoto"] = {
299454,
},
["Protocollo di Replicazione"] = {
299455,
},
["Disassemblamento Protocollo"] = {
299457,
301990,
},
["Statua dei Mogu"] = {
299461,
},
["Condensatori Rigenerativi"] = {
299467,
},
["Lame Arcane"] = {
299468,
299470,
},
["Sferzata Straziante"] = {
299474,
},
["B.L.O.C.C.O."] = {
299475,
299477,
299479,
},
["Piazzamento Carne di Mollusco"] = {
299478,
},
["Ping Green Drakes"] = {
299480,
},
["Carica Titanica"] = {
299481,
299493,
299614,
},
["Ingresso Non Autorizzato"] = {
299482,
},
["Around Front Door (DNT)"] = {
299483,
},
["Around Cooking Area (DNT)"] = {
299486,
},
["Tecnica d'Erbalismo: Zin'anthid (Grado 3)"] = {
299487,
306371,
306372,
},
["Pistole in Spalla"] = {
299496,
299497,
299500,
},
["Tecnogita"] = {
299498,
},
["Spadaccino Inowari"] = {
299501,
299896,
},
["Nanosquarcio"] = {
299502,
},
["[DNT] Ping Stalker"] = {
299505,
325615,
335824,
},
["Detonazione di Scarti"] = {
299535,
302178,
},
["Tecnica d'Estrazione: Deposito di Osmenite (Grado 3)"] = {
299543,
306361,
306362,
},
["Ping Kalec"] = {
299547,
300213,
},
["Teletrasporto: Piano I"] = {
299548,
},
["Spostamento Statua"] = {
299549,
299553,
},
["Prima Posizione"] = {
299556,
},
["Seconda Posizione"] = {
299558,
},
["Terza Posizione"] = {
299561,
},
["Granate di Scarti"] = {
299562,
},
["Furia del Comandante"] = {
299563,
299575,
},
["Arcane Beam A to B [DNT]"] = {
299567,
},
["Pergamena del Potere Esplosivo"] = {
299569,
299576,
299577,
299589,
299693,
300366,
300384,
},
["Teletrasporto Arcano"] = {
299570,
1254582,
1254588,
1254589,
1254590,
1261168,
1261169,
1261175,
1276119,
},
["Arcane Beam B to C [DNT]"] = {
299571,
},
["Arcane Beam C to D [DNT]"] = {
299573,
},
["Arcane Beam D to A [DNT]"] = {
299574,
},
["Residuo Antico"] = {
299585,
301759,
301764,
},
["Rimbalzo Gelatinoso"] = {
299586,
299592,
},
["Nebbia Necrotica"] = {
299590,
},
["Manto della Paura"] = {
299591,
299616,
},
["Varco della Paura"] = {
299617,
299708,
299709,
299720,
299721,
299722,
300364,
301426,
301427,
301433,
},
["Coccodrillo"] = {
299618,
},
["Evocazione: Mostro Orrorifico nel Regno della Paura"] = {
299621,
},
["Uccisione Corruzione"] = {
299622,
},
["Controllore Sgranastelle"] = {
299623,
},
["Solletichino"] = {
299626,
},
["Prismatic Barrier, Cosmetic [DNT]"] = {
299627,
},
["Vittoria nella Battaglia per Nazjatar"] = {
299631,
299632,
},
["Musica Introduttiva Evento PvP Nazjatar dell'Alleanza"] = {
299645,
},
["Musica Introduttiva Evento PvP Nazjatar dell'Orda"] = {
299646,
},
["Sconfitta nella Battaglia per Nazjatar"] = {
299647,
299648,
},
["Schizzo d'Olio"] = {
299650,
331422,
473910,
},
["Tiro Selvaggio Granate"] = {
299654,
299655,
},
["[DNT] Lantern Tracker"] = {
299656,
},
["[DNT] Check Lanterns"] = {
299657,
},
["[DNT] Credit - Objective 03 Complete"] = {
299658,
},
["Tecnica d'Estrazione: Vena di Osmenite (Grado 3)"] = {
299659,
306363,
306364,
},
["Nefarian"] = {
299660,
},
["Contratto - Ankoan"] = {
299661,
299665,
299666,
299667,
},
["Contratto - Liberti"] = {
299662,
299668,
299669,
299670,
},
["Nutrimento d'Acqua"] = {
299663,
},
["Contratto - Resistenza di Bullonaccio"] = {
299664,
299671,
},
["Contratto - Rajani"] = {
299672,
308188,
},
["Contratto - Coalizione di Uldum"] = {
299673,
308189,
},
["xxxDummy Visual Spell"] = {
299690,
},
["Zaino a Reazione (Con Fiamme + Animazione)"] = {
299692,
},
["Permanent Feign Death (Drowned 0%)"] = {
299700,
},
["Passaggio Oscuro"] = {
299702,
299703,
299705,
299706,
},
["Scelta Portale"] = {
299711,
},
["Order Jack"] = {
299715,
},
["Favore di Yu'lon"] = {
299725,
299810,
},
["Favore di Xuen"] = {
299727,
299853,
},
["Favore di Niuzao"] = {
299728,
299812,
},
["Animazione Personalizzazione"] = {
299729,
},
["Cosmetic - Hold Salute (Gnome)"] = {
299730,
},
["Scelta Celestiale"] = {
299732,
},
["Evocazione: Preda"] = {
299733,
},
["Evocazione: Simmetria"] = {
299735,
299736,
299737,
},
["Lamaonda"] = {
299743,
},
["Canto Ankoan"] = {
299744,
},
["Richiamo alla Battaglia"] = {
299745,
304224,
},
["Pugnalata Profonda"] = {
299750,
},
["Lancia Agganciata"] = {
299751,
299799,
},
["Trappola d'Anguille"] = {
299752,
299802,
304211,
},
["Trappola d'Anguille Superiore"] = {
299753,
299803,
},
["Aura Predaprofondità"] = {
299754,
304212,
},
["Vortice del Tifone"] = {
299755,
299804,
304222,
},
["Danza Ondeggiante"] = {
299756,
299826,
304225,
},
["Intruglio Curativo"] = {
299757,
},
["Bozzolo del Rinvigorimento"] = {
299758,
},
["Camuffamento da Corallo Gonfio"] = {
299759,
},
["Scudo Evasivo degli Zanj'ir"] = {
299762,
},
["Cristallo della Marea"] = {
299764,
},
["Artiglio di Drago Carnivoro Portafortuna"] = {
299766,
},
["Percezione Strategica"] = {
299767,
299872,
},
["Colpo dal Basso"] = {
299769,
299871,
},
["Pinne del Profondo"] = {
299770,
},
["Zanne Profonde"] = {
299771,
},
["Contusione dello Tsunami"] = {
299772,
299904,
},
["Frantumazione Conchiglia"] = {
299773,
},
["Malia del Cirripede"] = {
299776,
},
["Pioggia Mareale"] = {
299779,
299880,
299899,
},
["Grosso Spruzzo"] = {
299780,
387719,
458166,
},
["Guscio Pietroso"] = {
299783,
},
["Forza dell'Alchimista"] = {
299788,
},
["Agilità dell'Alchimista"] = {
299789,
},
["Intelletto dell'Alchimista"] = {
299790,
},
["Ritardo Segreto"] = {
299793,
},
["Possesso Dati"] = {
299794,
299795,
299797,
368221,
},
["Banche Dati Vuote"] = {
299796,
},
["Favore di Azshara"] = {
299808,
},
["Soffio Sedimentario"] = {
299809,
299811,
},
["Trasporto Murloc"] = {
299814,
1287350,
},
["[DNT] Teleport - Halls of Origination"] = {
299816,
306696,
},
["Pilone Finale"] = {
299817,
299916,
},
["Zanne Corrose"] = {
299821,
},
["Rilascio Rete"] = {
299827,
},
["Scarica Glaciale"] = {
299828,
299844,
299854,
},
["[DNT] Flag Tracking Quest: Talked to Barry"] = {
299829,
},
["Test (DNT)"] = {
299840,
310966,
374325,
1285448,
},
["Motoragno Replicante"] = {
299841,
299842,
299847,
301499,
},
["Stendardo di Bullonaccio"] = {
299846,
},
["Lucidità Celestiale"] = {
299849,
},
["Barbiglio Congelato"] = {
299850,
},
["[DNT] Credit - Objective Complete"] = {
299851,
313446,
315449,
},
["Invocazione: Xuen"] = {
299852,
},
["Magnete di Pappa"] = {
299858,
},
["Campo Visivo"] = {
299860,
299862,
447227,
},
["Potenziamento Avventuriero Avanzato"] = {
299864,
},
["Trappola Mentale"] = {
299865,
299866,
299867,
299870,
304342,
304343,
304346,
304350,
},
["Play Exit RTC Alliance [DNT]"] = {
299868,
},
["Portale: Nazjatar"] = {
299873,
300292,
},
["Effetto del Portale: Nazjatar"] = {
299874,
300293,
},
["Attracco al Porto"] = {
299877,
},
["Scatto Difesa del Potere"] = {
299886,
},
["Protezione di N'zoth"] = {
299898,
301799,
},
["Applicazione Riposo"] = {
299902,
344344,
384058,
1283251,
},
["Bruciatura di Fusione"] = {
299905,
299906,
},
["Fake Rock - Player (Reverse Cast)"] = {
299907,
},
["Origliare"] = {
299908,
306000,
1227171,
1227199,
1236789,
1236790,
1236791,
1236793,
1236794,
1236795,
},
["Anello Logico della Manutenzione"] = {
299909,
},
["Vera del Riavvio del Programma"] = {
299910,
301861,
},
["Kill Credit - Mechanized Chest"] = {
299912,
},
["Evocazione: Sega Taglionetto Energizzata"] = {
299920,
},
["Vicinanza alla Forgia del Cuore"] = {
299921,
},
["Evocazione: Ossidabot Energizzato"] = {
299924,
},
["Evocazione: Motoragno Energizzato"] = {
299926,
299927,
},
["Alchimia Abissale"] = {
299928,
},
["Barriera dello Yak"] = {
299929,
},
["Interruttore"] = {
299945,
311809,
},
["Macerie del Re"] = {
299950,
},
["Potenziamento Avventuriero Straordinario"] = {
299952,
},
["Interazione (Utilizzo Zaino a Reazione al Ponte del Sottomarino)"] = {
299953,
},
["Inchino alla Regina"] = {
299963,
299964,
},
["Detonazione Salmastra"] = {
299965,
},
["Adunata dei Pinnarossa"] = {
299967,
299972,
299976,
299978,
},
["Tussel Tonks Boss Spawn Conversation"] = {
299969,
305551,
},
["Selezione Terrore"] = {
299974,
},
["Lama Ronzante"] = {
299979,
299983,
},
["Tussel Tonks Boss Defeated Conversation"] = {
299980,
},
["Vescica Piena d'Aria"] = {
299997,
303326,
},
["Oreficeria Abissale"] = {
300006,
},
["Incantamento Abissale"] = {
300007,
},
["Runografia Abissale"] = {
300008,
300014,
},
["Evocazione: Globo del Picco Energetico"] = {
300017,
300059,
},
["Sovraccarico Sfera"] = {
300019,
300069,
},
["Mount Construction Tracking Quest 1 (no Phase Shift) (Right Bot Job)"] = {
300021,
},
["Resistenza Acida"] = {
300025,
304105,
},
["Evocazione: Arpia"] = {
300026,
300035,
300821,
},
["Prince Area Trigger"] = {
300029,
},
["Arpia Colpisce Brok"] = {
300030,
},
["Passiva di Krelun"] = {
300033,
},
["Cucina Abissale"] = {
300034,
300036,
},
["KUJO Intro Conversation"] = {
300042,
305684,
},
["Forgiatura Abissale"] = {
300044,
},
["Conveyor Gauntlet Conversation"] = {
300045,
},
["Mantello Colorato del Ciarlatano"] = {
300047,
},
["Conciatura Abissale"] = {
300048,
},
["Sartoria Abissale"] = {
300051,
},
["Ingegneria Abissale"] = {
300056,
},
["Quest Boss Hunter Killer - Player Tester"] = {
300060,
300084,
},
["Pesca Abissale"] = {
300068,
},
["Erbalismo Abissale"] = {
300070,
},
["Dono della Vena del Mondo"] = {
300071,
300843,
300851,
324052,
},
["Scuoiatura Abissale"] = {
300072,
},
["Estrazione Abissale"] = {
300073,
},
["Impeto di Pressione"] = {
300074,
302208,
},
["Fallimento Catastrofico"] = {
300076,
385572,
},
["Apparizione Tentacoli"] = {
300090,
},
["Esplosione Meccanica"] = {
300092,
403636,
},
["Candelabro"] = {
300093,
},
["Senno Temporaneo"] = {
300100,
},
["Ability Callout: All Realms Open"] = {
300103,
300808,
},
["Stendardo di Guerra dell'Alleanza"] = {
300104,
300922,
},
["Supporto di Kee-La"] = {
300107,
},
["Vessillo di Guerra dell'Alleanza"] = {
300108,
300314,
},
["Flusso d'Animum"] = {
300112,
300113,
},
["Chiaroveggente Ori"] = {
300116,
},
["Caricamento: Fiamma Ossidrica del Signore degli Scarti"] = {
300121,
},
["Fiamma Ossidrica del Signore degli Scarti"] = {
300122,
},
["Anello Logico della Sinergia"] = {
300123,
},
["Anello Logico della Divisione"] = {
300124,
},
["Anello Logico della Ripetizione"] = {
300125,
},
["Vera delle Modifiche al Programma"] = {
300126,
301886,
},
["Vera della Riduzione del Programma"] = {
300127,
301887,
},
["Vera delle Protezioni del Programma"] = {
300128,
301884,
},
["Protocollo di Autodistruzione"] = {
300129,
},
["Elmetto Trogg 4 (Occhiali)"] = {
300130,
},
["Signore della Spazzatura"] = {
300134,
},
["Pietra Rivelatrice"] = {
300135,
300328,
300539,
},
["Scarica d'Uovo"] = {
300137,
},
["Torretta Meccaracnide"] = {
300138,
},
["Acque di Sorgente"] = {
300139,
300157,
},
["Deflettori Anodizzati"] = {
300140,
},
["Vessillo di Guerra dell'Orda"] = {
300141,
300925,
},
["Bracciali Leggeri di Iperfilo"] = {
300142,
301564,
},
["Superconduttori Dorati"] = {
300143,
},
["Stendardo di Guerra dell'Orda"] = {
300144,
300923,
},
["Induzione Elettrostatica"] = {
300145,
},
["Drago Carnivoro Cacciatore d'Alghe"] = {
300146,
},
["Drago Carnivoro dei Coralli delle Profondità"] = {
300147,
},
["Planafosse Silente"] = {
300149,
},
["Favolus"] = {
300150,
},
["Cercafondo Scaglianera"] = {
300151,
},
["Destriero Mareale"] = {
300152,
},
["Destriero Mareale Cremisi"] = {
300153,
},
["Destriero Mareale Argentato"] = {
300154,
},
["[DNT] Chowdown Organizer"] = {
300158,
},
["Interfaccia Computer Personale"] = {
300168,
},
["Controllo Tesoro"] = {
300169,
319968,
},
["Cuore a Orologeria"] = {
300170,
300173,
300174,
300210,
},
["Caricamento: Potenziamento Avventuriero Sperimentale"] = {
300176,
},
["Caricamento: Batteria di Robobestia"] = {
300178,
},
["Caricamento: Puntatore Laser per Meccafelino"] = {
300179,
},
["Caricamento: Bombasqualo G99.99"] = {
300181,
},
["Caricamento: Gallina a Reazione d'Emergenza"] = {
300182,
},
["Caricamento: Trappola di Scarti"] = {
300183,
},
["Caricamento: Fregio della Resistenza di Bullonaccio"] = {
300184,
},
["Caricamento: Requisizioni di Bullonaccio"] = {
300185,
},
["Caricamento: Frigo per Birre di Bullonaccio"] = {
300186,
},
["Caricamento: Grammofono di Bullonaccio"] = {
300187,
},
["Cannone di Scarti"] = {
300188,
},
["Caricamento: Dispositivo di Trasferimento Protocollo"] = {
300189,
},
["Caricamento: Meccadolcetto"] = {
300190,
},
["Caricamento: Ripetitore Digitale Olografico"] = {
300191,
},
["Caricamento: Kit per Riparazioni d'Emergenza"] = {
300192,
},
["Caricamento: Batteria d'Emergenza"] = {
300193,
},
["Caricamento: Tinche in Scatola"] = {
300194,
},
["Scrap Cannon Cosmetic"] = {
300195,
},
["Caricamento: GIULIACC-371"] = {
300196,
},
["Caricamento: Scatola da Battaglia"] = {
300197,
},
["Caricamento: Potenziamento Avventuriero Straordinario"] = {
300198,
},
["Caricamento: Potenziamento Avventuriero Avanzato"] = {
300199,
},
["Spira della Folgore"] = {
300207,
},
["Caricamento: Distorsore Temporale Personale"] = {
300208,
},
["Caricamento: Spruzzabot Arancione"] = {
300209,
},
["Bloccato Fuori"] = {
300212,
},
["Volo Sbloccato: Kua'fon"] = {
300214,
},
["Caricamento: Spruzzabot Verde"] = {
300215,
},
["Caricamento: Spruzzabot Blu"] = {
300216,
},
["Caricamento: Meccartiglio Funzionale."] = {
300217,
},
["Caricamento: Microbot XD"] = {
300218,
},
["Caricamento: Differenziale Perfettamente a Tempo"] = {
300219,
},
["Caricamento: Zaino Antigravità"] = {
300220,
},
["Caricamento: Torretta Tascabile di Bullonaccio"] = {
300221,
},
["Caricamento: Squadra di Fastidiobot"] = {
300222,
},
["Muro di Sanità Mentale"] = {
300223,
300264,
305934,
},
["Caricamento: Radio Criptata del Mercato Nero"] = {
300224,
},
["Caricamento: Scheda Perforata Generata Riproceduralmente"] = {
300225,
},
["Caricamento: TK32"] = {
300226,
},
["Caricamento: TK33"] = {
300227,
},
["Caricamento: TK34"] = {
300228,
},
["Caricamento: TK35"] = {
300229,
},
["Caricamento: TK36"] = {
300230,
},
["Caricamento: TK37"] = {
300231,
},
["Caricamento: TK38"] = {
300232,
},
["Caricamento: TK39"] = {
300233,
},
["Caricamento: TK40"] = {
300234,
},
["Caricamento: TK41"] = {
300235,
},
["Caricamento: TK42"] = {
300236,
},
["Caricamento: TK43"] = {
300237,
},
["[DNT] Client Scene"] = {
300238,
},
["Caricamento: TK44"] = {
300239,
},
["Ascolto"] = {
300243,
300247,
300248,
300249,
300250,
300252,
300253,
300254,
300255,
300256,
300262,
300263,
363968,
374669,
374953,
375008,
1290502,
},
["Rapide Furenti"] = {
300244,
},
["Segui Percorso Trasporto"] = {
300246,
301203,
},
["Disattivazione Difesa Antica"] = {
300258,
300298,
300299,
300301,
300303,
300304,
300305,
300306,
300311,
300327,
300329,
300330,
300339,
300340,
300341,
300343,
300350,
300891,
},
["Distorsore Temporale Personale"] = {
300265,
},
["Spruzzabot Arancione"] = {
300266,
},
["Spruzzabot Verde"] = {
300267,
},
["Spruzzabot Blu"] = {
300268,
},
["Meccartiglio Funzionale"] = {
300269,
301054,
},
["Microbot XD"] = {
300270,
301055,
},
["Differenziale Perfettamente a Tempo"] = {
300271,
},
["Zaino Antigravità"] = {
300272,
302677,
303841,
},
["Torretta Tascabile di Bullonaccio"] = {
300273,
302841,
302843,
},
["Squadra di Fastidiobot"] = {
300274,
302882,
302883,
378032,
},
["Uovo dell'Anfratto delle Uova"] = {
300276,
},
["Scheda Perforata Generata Riproceduralmente"] = {
300277,
},
["Oscillatore Galvanico"] = {
300278,
},
["Bobine d'Innesco a Catena"] = {
300279,
},
["TK34"] = {
300280,
},
["TK35"] = {
300281,
},
["TK36"] = {
300282,
},
["TK37"] = {
300283,
},
["TK38"] = {
300284,
},
["TK39"] = {
300285,
},
["TK40"] = {
300286,
},
["TK41"] = {
300287,
},
["TK42"] = {
300288,
},
["TK43"] = {
300289,
},
["TK44"] = {
300290,
},
["Cassa di Pezzi di Ricambio"] = {
300291,
334545,
},
["[DNT] Chowdown Winner"] = {
300295,
},
["Espluovosione"] = {
300308,
1268802,
1268961,
1270611,
1286972,
1290432,
},
["Acqua Sospesa"] = {
300313,
},
["Ping Alexstrasza"] = {
300315,
300316,
300317,
306353,
306354,
306355,
},
["Shadowy Ghost Pet Visual"] = {
300319,
},
["Idee - Sparachiodi - Orda"] = {
300320,
},
["Idee - Sparachiodi - Alleanza"] = {
300321,
},
["Idee - Principe Erazmin"] = {
300322,
},
["Idee - Granfavilla - Alleanza"] = {
300323,
},
["Idee - Granfavilla - Orda"] = {
300324,
},
["Grillo Dorato"] = {
300325,
},
["Idee - Waren Cuordentato"] = {
300326,
},
["Idee - Christy Pestaviti"] = {
300331,
},
["Ideae - Grizzek"] = {
300333,
},
["Idee - Saffy"] = {
300336,
},
["Idee - Kerpezz il Riciclatore"] = {
300338,
},
["Adepto dell'Orso"] = {
300346,
},
["Teletrasporto di Merithra"] = {
300348,
},
["Adepto del Felino"] = {
300349,
},
["Pugno Crescente"] = {
300351,
300353,
300354,
300355,
320759,
},
["Idee - Flip Caricalesta"] = {
300356,
},
["Idee - Pristy Caricalesta"] = {
300357,
},
["Idee - Ricket"] = {
300358,
},
["Idee - Cork Guardiagoffa"] = {
300360,
},
["Idee - Bullon Balzascintille"] = {
300361,
},
["Final Word Visual"] = {
300362,
},
["Draghetto Spettrale"] = {
300367,
},
["Viaggio alla Baia di Tiragarde"] = {
300372,
},
["Rimozione Penalità Volo"] = {
300376,
},
["Guida Alaceleste Azzurro"] = {
300377,
},
["[DNT] Remove Item"] = {
300380,
381600,
381895,
381941,
382462,
414389,
414435,
415966,
440796,
449346,
454946,
1247692,
1278995,
1284595,
1289570,
1289577,
},
["Controllore Modificatori"] = {
300383,
},
["Decimatore"] = {
300385,
300388,
300411,
300412,
300426,
360561,
360562,
360565,
360858,
364488,
364493,
364942,
364943,
1270704,
},
["Minimante"] = {
300387,
},
["[DNT] Cosmetic - Hozen Squid Hat"] = {
300389,
},
["Insegna Christy Pestaviti"] = {
300390,
},
["Avvolgimento 10% - Resistenza di Bullonaccio"] = {
300391,
},
["Evocazione: Izira Giurabulloni"] = {
300392,
300393,
},
["Dardo Fervente"] = {
300395,
},
["Ping Dragons"] = {
300397,
},
["Teletrasporto di Alexstrasza"] = {
300398,
},
["[DNT] Ping Huxzar 1"] = {
300399,
},
["[DNT] Ping Elryna 1"] = {
300400,
},
["[DNT] Ping Snapdragon 1"] = {
300401,
},
["Scena Rituale"] = {
300402,
},
["Pugni Tonanti"] = {
300403,
300404,
},
["[DNT] Cosmetic - Hozen Squid Head"] = {
300405,
},
["[DNT] Brew Channel"] = {
300406,
},
["Colosso Zelante"] = {
300408,
},
["Cosmetic - Hozen Idol"] = {
300413,
},
["Eccesso"] = {
300417,
},
["[DNT] Brew Omni"] = {
300422,
},
["[DNT] Brew Explosion"] = {
300425,
},
["Entrata nel Palazzo"] = {
300430,
305611,
305613,
},
["Teletrasporto: Operazione: Meccagon"] = {
300433,
},
["Maleficio di Stritolatura"] = {
300436,
},
["Rimozione Cuore Corrotto"] = {
300437,
},
["Velocità di Movimento Minore+"] = {
300438,
},
["Bolla Reattiva"] = {
300440,
300493,
},
["[DNT] Brewfest Reveler"] = {
300441,
300442,
300443,
300444,
300445,
300446,
300447,
300448,
300449,
300450,
300451,
300452,
300453,
300454,
300455,
300456,
300457,
300458,
300459,
300460,
300461,
300462,
},
["[DNT] Laser Eyes"] = {
300463,
},
["Dispositivo di Calcolo Tascabile"] = {
300465,
},
["Mostra Tutte le Ricette"] = {
300467,
},
["[DNT] Kua Kill Credit"] = {
300468,
},
["[DNT] Event Creatures Alive"] = {
300469,
},
["Manto della Risolutezza"] = {
300470,
317388,
317389,
317407,
317408,
317409,
317410,
317411,
317412,
317413,
317414,
317415,
317416,
317417,
317418,
317419,
318389,
391823,
},
["Evocazione: Fornaio"] = {
300475,
},
["Jump Trigger Visual"] = {
300477,
332479,
338297,
},
["Divide et Impera"] = {
300478,
300480,
305415,
307331,
307332,
384689,
384691,
403516,
403549,
403727,
},
["Teletrasporto: Uscita Spedizione di Meccagon"] = {
300481,
},
["Boss 01 Sconfitto"] = {
300482,
305618,
305619,
},
["Provocazioni della Regina Azshara"] = {
300483,
},
["Committente Finto"] = {
300484,
},
["Energizzazione Difesa del Potere"] = {
300490,
303175,
303697,
},
["Tempo di Recupero del Salto"] = {
300495,
},
["Eruzione Zelante"] = {
300500,
301807,
301808,
},
["Avviso: Dogma Delirante"] = {
300501,
},
["Maestria Arcana"] = {
300502,
385441,
1236712,
1236721,
1241729,
},
["[DNT] Unpowered"] = {
300505,
},
["[DNT] Maintain Summon: Kelya"] = {
300506,
300509,
},
["Nuove Invenzioni"] = {
300507,
},
["Maleficio d'Indebolimento"] = {
300508,
},
["Suicidio Placido (Fuoco)"] = {
300510,
},
["Occultamento Ricette Bloccate"] = {
300511,
},
["[DNT] Ping Kelya 1"] = {
300513,
},
["[DNT] Power Beam"] = {
300516,
300767,
300776,
300778,
300779,
300780,
300781,
300782,
300783,
1230797,
},
["Evento Creature Sconfitte"] = {
300517,
},
["Canto di Azshara"] = {
300524,
303706,
303712,
303717,
},
["Scavacervelli"] = {
300526,
300529,
300530,
},
["Dissonanza Cognitiva"] = {
300527,
},
["Distruzione Cognitiva"] = {
300528,
},
["Compere!"] = {
300533,
300534,
300535,
300536,
300537,
300538,
},
["[DNT] Place Blessing"] = {
300540,
},
["Posizionamento Benedizione"] = {
300541,
},
["Canto della Speranza"] = {
300543,
300544,
},
["Spaccatura Vigorosa"] = {
300545,
300546,
},
["Sbarramento Glaciale"] = {
300552,
300553,
300554,
300555,
300556,
304403,
304406,
304476,
1239736,
1239743,
1239746,
1241412,
1297730,
},
["PvP Supply Drop Open - Horde Wins (Nazjatar)"] = {
300558,
},
["PvP Supply Drop Open - Alliance Wins (Nazjatar)"] = {
300559,
},
["[DNT] Summon Magni"] = {
300564,
300565,
311104,
311105,
},
["Stanza Centrale Rivelata"] = {
300567,
},
["Avvicinamento Boss Anguilla"] = {
300568,
},
["Sovraccarico dell'Archivio"] = {
300569,
300572,
},
["Prima Fonte del Potere Distrutta"] = {
300570,
},
["Statua del Personaggio"] = {
300571,
300583,
300589,
},
["Perseveranza"] = {
300573,
300575,
300576,
300577,
308443,
312927,
312928,
362479,
},
["Evocazione: Statua del Personaggio"] = {
300574,
300588,
},
["Avvicinamento Boss Rabbia"] = {
300578,
300992,
},
["Volontà della Regina dei Naga"] = {
300579,
},
["Ultima Fonte del Potere Distrutta"] = {
300580,
},
["Presenza Oscura nel Palazzo"] = {
300581,
},
["Bracescura Tradita"] = {
300582,
},
["Portale della Realtà"] = {
300584,
302198,
302200,
302202,
302219,
303297,
},
["Bracescura Sconfitta"] = {
300585,
},
["Avvicinamento all'Anfratto delle Uova"] = {
300586,
},
["Geyser Zampillante"] = {
300590,
300593,
300595,
427702,
466823,
},
["Avvicinamento al Concilio dei Naga"] = {
300591,
},
["Concilio dei Naga Sconfitto"] = {
300594,
},
["Avvicinamento Alfiere di N'zoth"] = {
300597,
},
["Corruzione dell'Archivio"] = {
300598,
},
["Lancia Penetrante"] = {
300600,
300601,
300602,
300604,
300607,
302709,
314153,
314158,
314160,
454352,
454357,
},
["[DNT] Summon Alemental Keg"] = {
300603,
302811,
},
["Alfiere di N'zoth Sconfitto"] = {
300608,
},
["Morso Affilato"] = {
300610,
357953,
},
["Alga Vincolante"] = {
300611,
300614,
300653,
300684,
},
["Potenziamento Sinapsi"] = {
300612,
},
["Controllo Equipaggiamento Cavalcatura"] = {
300617,
},
["Prospezione di Massa dell'Osmenite"] = {
300619,
},
["Accesso: Stazione di Ricarica"] = {
300623,
300627,
300765,
300794,
},
["Scudo Infranto"] = {
300626,
},
["Ciclone del Vuoto"] = {
300629,
300630,
},
["Evocazione: Shandris Piumaluna"] = {
300632,
301420,
},
["Shandris Piumaluna è Vicina"] = {
300633,
301415,
},
["Incubo Assembrante"] = {
300635,
300636,
300732,
},
["Corvo - Uccidimi"] = {
300637,
},
["Annullamento + Inizio Conversazione"] = {
300639,
},
["Prima Arcanista Thalyssra è Vicina"] = {
300641,
302227,
},
["Forzatura Permesso Cavalcature Terrestri"] = {
300644,
},
["[DNT] Conversation - First Pack Death"] = {
300649,
},
["Caligine Soffocante"] = {
300650,
446328,
446332,
458430,
},
["Avvolgimento 20% - Ribellione di Bullonaccio"] = {
300652,
300654,
},
["Evocazione: Scaglia"] = {
300655,
300823,
},
["[DNT] Ping - Trap Room RP"] = {
300658,
},
["Melma Consumante"] = {
300659,
},
["Reclute"] = {
300662,
300666,
300680,
},
["Evocazione: Guardiano di Lindie"] = {
300664,
},
["[DNT] Ping Direhorn - Near Grass"] = {
300673,
},
["Evocazione: Guardiano di Alaria"] = {
300677,
},
["[DNT] Update Phases"] = {
300679,
301744,
359620,
368213,
418843,
440618,
440623,
453079,
1288753,
},
["Creazione Fior di Gloria"] = {
300692,
},
["Anima Resiliente"] = {
300695,
316911,
340843,
457427,
},
["Folgoramatico Turbinante"] = {
300696,
300708,
},
["Evocazione: Guardiano di Bjorn"] = {
300697,
300700,
},
["Punta di Geloveleno"] = {
300698,
300699,
},
["Brina Gelata"] = {
300701,
},
["[DNT] Conversation - First Trap Deactivated"] = {
300703,
},
["[DNT] Conversation - Last Trap Deactivated"] = {
300704,
},
["Corruzione Settica"] = {
300705,
},
["Tentacoli Tossici"] = {
300706,
},
["Teletrasporto: Radiosità di Azshara"] = {
300710,
},
["Teletrasporto: Behemoth Acquanera"] = {
300711,
},
["Teletrasporto: Dama Bracescura"] = {
300712,
},
["Teletrasporto: Anfratto delle Uova"] = {
300713,
},
["Pozione della Furia Sfrenata"] = {
300714,
300717,
300749,
300750,
300751,
},
["Terreno Settico"] = {
300719,
300962,
},
["Teletrasporto: Concilio dei Naga"] = {
300720,
},
["Raggio del Folgoramatico Turbinante"] = {
300721,
},
["Teletrasporto: Za'qul"] = {
300723,
},
["Teletrasporto: Azshara"] = {
300724,
},
["Cancel NRG-100 Auras + Flag Tracking Quest"] = {
300726,
},
["Evocazione: Guardiano di Kee-La"] = {
300727,
},
["Porta delle Ombre"] = {
300728,
319284,
320706,
320853,
323951,
323952,
328248,
329104,
329106,
330957,
337252,
337254,
340570,
341749,
341796,
341820,
345375,
345376,
346422,
346466,
346479,
346482,
346512,
347023,
362198,
374133,
441569,
441570,
441571,
},
["Ghigliottina della Vitalità"] = {
300730,
300731,
},
["Ghigliottina Sazia"] = {
300733,
},
["[DNT] Ping - Watcher Boss Defeated"] = {
300737,
},
["Scalata Elettrica"] = {
300739,
300740,
},
["Pozione della Cura Selvaggia"] = {
300741,
300744,
300752,
300753,
300754,
},
["Insatiable Torment [DNT]"] = {
300742,
},
["Scudo del Corruttore"] = {
300746,
},
["Artiglio Celestiale"] = {
300747,
},
["Creazione Ombranotte"] = {
300748,
},
["Detonazione del Folgoratore"] = {
300755,
},
["Agata Saggia della Corsa"] = {
300756,
},
["Stato del Mondo di Gioco"] = {
300757,
300935,
},
["[DNT] Console Visual"] = {
300758,
359941,
},
["[DNT] Powered"] = {
300763,
},
["Melmetallo"] = {
300764,
},
["Possesso Pollo"] = {
300766,
},
["Lama del Privavita"] = {
300771,
300772,
347976,
347977,
},
["Melmimpulso"] = {
300774,
300777,
300787,
300816,
},
["Teletrasporto: Incursione di Nazjatar"] = {
300775,
},
["Accesso Acquistato"] = {
300790,
},
["[DNT] Cooldown"] = {
300792,
397482,
},
["Tocco dello Sconosciuto"] = {
300796,
300803,
},
["Creazione Bulbosso"] = {
300798,
},
["[DNT] Wayshrine Vehicle"] = {
300799,
},
["Maree Turbinanti"] = {
300805,
300806,
},
["Baluardo Mistico"] = {
300813,
300814,
},
["Flux - Complain (JDA)"] = {
300815,
},
["Arpia Colpisce Orda"] = {
300819,
},
["Compendio degli Alti Nobili sulla Separazione"] = {
300830,
302188,
},
["Kill Credit: Heart Forge"] = {
300831,
},
["Pressione Vulcanica"] = {
300832,
},
["Kill Credit: Major Interact"] = {
300833,
},
["[DNT] Summon Dark Iron Cog"] = {
300834,
302812,
},
["Potenza Melmosa"] = {
300835,
},
["Ping Alliance to Summon Harpy (DNT)"] = {
300836,
},
["Guizzabot Intrappolato"] = {
300838,
},
["Fanghiglia Infuocata"] = {
300840,
300841,
},
["Prigione Liquida"] = {
300842,
},
["Residuo del Vuoto"] = {
300847,
329575,
329577,
1276978,
1277015,
1277029,
},
["Rilascio Controllato"] = {
300848,
},
["Ping Rupert to Summon Harpy (DNT)"] = {
300849,
},
["Console dei Titani"] = {
300850,
301632,
},
["Cover Spell - Trigger Explosives"] = {
300854,
},
["Raffica Straziante"] = {
300855,
304870,
304875,
},
["Morso Doloroso"] = {
300856,
},
["Viscidume Appiccicoso"] = {
300859,
},
["[DNT] Cosmetic - Shield Visual"] = {
300862,
},
["Ping Rupert to Cancel Summon (STM)"] = {
300863,
},
["Essenza di Azeroth"] = {
300866,
301483,
},
["Set Player as Loyalist [DNT]"] = {
300871,
},
["Kill Credit: Minor Interact"] = {
300881,
309491,
},
["Infermità da Inversione"] = {
300882,
300883,
300888,
300889,
300957,
},
["Distruzione Fonte del Potere"] = {
300884,
},
["Nova Putrida"] = {
300885,
},
["Timer Sentiero Guizzabot"] = {
300886,
300950,
},
["Capsula degli Aqir"] = {
300887,
},
["[DNT] Knockback"] = {
300890,
315182,
316366,
397451,
449122,
452330,
1222792,
1231114,
1237239,
1289972,
1308204,
},
["Spruzzo di Purificazione"] = {
300894,
},
["Armatura Forgiata dal Fatuo"] = {
300896,
},
["[DNT] Direhorn Transfer"] = {
300897,
},
["Nucleo d'Anima Crescente"] = {
300898,
300908,
300909,
300945,
},
["Sentinella Vigile"] = {
300905,
300911,
300912,
},
["Ritardo Attivazione"] = {
300906,
301870,
},
["Compendio degli Alti Nobili sulle Tempeste"] = {
300913,
300919,
302189,
},
["Globo degli Annegati"] = {
300914,
300916,
300926,
300931,
},
["Annullamento Regno della Bizzarria"] = {
300915,
},
["Regolamento di Conti delle Tempeste"] = {
300917,
},
["Salmastrite"] = {
300918,
},
["Acquafilia"] = {
300921,
},
["Erbalismo di Shadowlands"] = {
300932,
},
["Leproratto Avventuroso"] = {
300934,
},
["Avvolgimento 5% - Ribellione di Bullonaccio"] = {
300936,
},
["Perla di Mana Verde Luminosa"] = {
300939,
},
["Perla di Mana Rossa Luminosa"] = {
300940,
},
["Cosmetic - Ranishu Eat Trash Cube - Breakable"] = {
300941,
},
["Che Cosa c'è nella Scatola?"] = {
300942,
},
["Rapito"] = {
300947,
346176,
346882,
1307160,
},
["Sblocco Scomparto Cuore di Azeroth"] = {
300949,
},
["[DNT] Credit - Step 5 Complete"] = {
300951,
},
["Caustico"] = {
300954,
},
["Ruggy"] = {
300955,
408106,
},
["[DNT] Faceless Whisper"] = {
300958,
},
["[DNT] Conversation - Faceless Boss Defeated"] = {
300959,
},
["[DNT] Void Base"] = {
300964,
},
["Batteria di Mana Ingegnosa"] = {
300969,
300970,
300971,
300989,
307216,
},
["Visuale Apparizione"] = {
300973,
},
["Perla di Mana Gialla Luminosa"] = {
300974,
},
["Aculeo Terrestre"] = {
300975,
},
["Not Ready For Quest Credit"] = {
300977,
300981,
},
["[DNT] Emerald Dragonscale"] = {
300979,
},
["Residuo Ribollente"] = {
300982,
300983,
},
["[DNT] Hold Barrel"] = {
300988,
322471,
370110,
370798,
},
["[DNT] Ping - Lift Taken"] = {
300995,
},
["Furia di Azshara"] = {
300997,
303944,
},
["Folgore di Scintilla"] = {
300999,
301002,
301004,
301005,
301006,
314682,
},
["Nova Ribollente"] = {
301000,
301003,
},
["Icore Oscuro"] = {
301008,
301147,
301154,
323461,
323462,
323464,
},
["Pungolatore Zanj'ir"] = {
301015,
},
["Algapinna"] = {
301020,
},
["Diamanguscio Splendente"] = {
301021,
},
["Cercareti Sferzasabbia"] = {
301022,
},
["Brillaguscio Perlescente"] = {
301023,
},
["Brillaguscio Lucente"] = {
301024,
},
["Brillaguscio Splendente"] = {
301025,
},
["Pungitore Strillaspine"] = {
301026,
},
["Incubo di Cavatetra"] = {
301027,
},
["Divoratore Strillaspine"] = {
301028,
},
["Aggressore Senzaluce"] = {
301029,
},
["Prole di Nalaada"] = {
301030,
},
["Sangueduro Senzamente"] = {
301031,
},
["Frenetico Zannaguzza"] = {
301032,
},
["Piovra Senza Nome"] = {
301033,
},
["Gusciomolle di Ametista"] = {
301034,
},
["Gusciomolle Prismatico"] = {
301035,
},
["Lumacone di Lucefioca"] = {
301036,
},
["Lumacos"] = {
301037,
},
["Furia Marina"] = {
301038,
},
["Ira della Tempesta"] = {
301039,
392352,
1236289,
1236323,
},
["Bramasabbia"] = {
301040,
},
["Idra Prolescaglia"] = {
301041,
},
["Murgle"] = {
301042,
},
["Girino Malapinna"] = {
301043,
},
["Algan di Salmastrite"] = {
301044,
},
["Algan Germogliante"] = {
301045,
},
["Fiorellino Corallino"] = {
301046,
},
["Anguilla Brulicante"] = {
301047,
},
["Cucciolo Annegato"] = {
301048,
},
["Cucciolo Dorato"] = {
301049,
},
["Mordicchio Nevesoffice"] = {
301050,
},
["Annusatore Pelostantio"] = {
301051,
},
["OOX-35/MG"] = {
301052,
302102,
302148,
},
["Robomano Perduta"] = {
301053,
},
["Microbot 8D"] = {
301056,
},
["Ping Watcher"] = {
301060,
},
["[DNT] Hold Barrel Run"] = {
301066,
},
["[DNT] Credit - Scenario Complete"] = {
301070,
304268,
316230,
},
["Teletrasporto: Sala del Cuore"] = {
301072,
301979,
315926,
},
["[DNT] Summon Interrogator's Whisper"] = {
301077,
},
["Raccolta Bottino"] = {
301080,
301085,
301086,
301090,
},
["Update Phases - Black Winged Shadow"] = {
301082,
},
["Pesca Anguilla Termale"] = {
301092,
},
["Entrata nelle Catacombe"] = {
301097,
314429,
},
["Ping Companion"] = {
301103,
301235,
},
["[DNT] Summon Hozen Totem"] = {
301105,
302813,
},
["Rotolo Caricato"] = {
301119,
301123,
},
["Morso Nero"] = {
301121,
301124,
},
["Bolla del Vuoto"] = {
301126,
301247,
1234321,
1256022,
1256043,
1256044,
},
["Mordiossa"] = {
301136,
},
["Ragnobot Aracnoide"] = {
301137,
},
["Preparazione Grifone"] = {
301139,
},
["Seguace: Capitano"] = {
301140,
},
["Zefiro della Sommità"] = {
301157,
},
["Fanghiglietta Echeggiante"] = {
301162,
},
["Gryphon Ride Complete (DNT)"] = {
301165,
},
["Ripetizione Prestazione"] = {
301169,
301244,
303126,
304409,
304410,
},
["Linee Elettriche"] = {
301171,
301172,
301173,
},
["Selezione Mossa Definitiva"] = {
301179,
},
["Morte del Robot"] = {
301181,
},
["Cosmetic Crash"] = {
301183,
},
["Esame Ferite"] = {
301186,
},
["Console"] = {
301188,
1232540,
},
["Patto Letale"] = {
301192,
340662,
340670,
},
["Play Scene - Waterfall Ship"] = {
301198,
},
["Pozione di Cura Abissale"] = {
301308,
301310,
301311,
301312,
},
["Evocazione: Senzafiato"] = {
301309,
304377,
},
["Circuito Lungo"] = {
301330,
301349,
301381,
301388,
},
["[DNT] Timer Aura"] = {
301334,
395459,
395627,
395628,
395629,
436082,
},
["[DNT] Event Complete"] = {
301339,
},
["Meccavitamine Arrugginite Scheggiate"] = {
301358,
},
["Coperta da Sella dei Brezzamarina"] = {
301367,
301378,
301403,
},
["Nova di Melma"] = {
301372,
},
["[DNT] All Waves Complete"] = {
301390,
},
["[DNT] Wave Counter"] = {
301391,
301464,
},
["Meccabocconcini"] = {
301392,
},
["Vescica di Cuoio Riesumato"] = {
301405,
},
["Decreto: Ripetizione Prestazione"] = {
301408,
},
["Ingranaggi Migliori"] = {
301418,
301423,
301473,
},
["Scarica Controllata"] = {
301424,
301425,
305787,
},
["Tussel Tonks Boss Aggro Conversation"] = {
301429,
},
["Evocazione: Muro d'Acqua"] = {
301432,
},
["Campo di Forza Temporaneo"] = {
301434,
301561,
},
["Tracciamento Nathanos"] = {
301463,
301720,
301746,
301747,
},
["Aggressività della Pappa"] = {
301465,
},
["Cosmetic - Hold Toolbox"] = {
301466,
},
["Kill Credit - Ritual Incremented"] = {
301471,
},
["Uscita dalle Catacombe"] = {
301472,
},
["Acqua Potenziata"] = {
301474,
301481,
},
["Disattivazione Acqua"] = {
301475,
301482,
301763,
},
["Canalizzazione Energia"] = {
301476,
301478,
301749,
301752,
1293867,
1303967,
},
["Barbiglio Penetrante"] = {
301477,
301492,
301494,
301725,
301929,
301930,
305187,
322735,
322736,
379983,
379986,
},
["Liberazione Cella d'Energia"] = {
301479,
},
["Revival Vehicle Record"] = {
301480,
},
["Ritual Complete - Trigger Attack (DNT)"] = {
301485,
},
["Pollizzato"] = {
301487,
},
["Circuito della Ferocia"] = {
301490,
},
["Potenziamento Mantello"] = {
301500,
301579,
301589,
301600,
301601,
301602,
301603,
301604,
301605,
301606,
301608,
301609,
301610,
301613,
319707,
},
["Collegamento Valvola di Sfogo della Pressione"] = {
301505,
301555,
301566,
},
["[DNT] Tier 1 Chest"] = {
301507,
},
["[DNT] Tier 2 Chest"] = {
301508,
},
["[DNT] Tier 7 Chest"] = {
301509,
},
["[DNT] Tier 6 Chest"] = {
301510,
},
["[DNT] Tier 5 Chest"] = {
301511,
},
["[DNT] Tier 4 Chest"] = {
301512,
},
["[DNT] Tier 3 Chest"] = {
301513,
},
["Out of Bounds Tester"] = {
301514,
301515,
},
["Nebbia Inquietante"] = {
301516,
},
["Picco di Energia Massiccia"] = {
301518,
},
["Fuoco Potenziato"] = {
301519,
301563,
},
["Disattivazione Fuoco"] = {
301520,
301568,
},
["Reclamo Scaglia Carica"] = {
301522,
},
["Bioelettrificazione"] = {
301524,
304183,
},
["Potenziamento Scaglia Dormiente"] = {
301527,
},
["Rimozione Potenziamento Scaglia Dormiente"] = {
301529,
},
["Superconduttivo"] = {
301531,
},
["Terra Potenziata"] = {
301546,
301571,
},
["Disattivazione Terra"] = {
301547,
301573,
},
["[DNT] Participation Credit"] = {
301551,
308295,
312842,
313000,
313004,
313027,
313150,
313510,
313544,
313596,
314011,
314098,
314189,
315620,
317379,
},
["Riduzione Pressione"] = {
301552,
301556,
301569,
},
["Maestro di Volo: Kelya Ombraluna"] = {
301553,
},
["Deviazione Anodizzata"] = {
301554,
},
["Cosmetic - Smoking"] = {
301560,
301565,
301567,
},
["Pressione del Grosso Pulsante Rosso"] = {
301572,
},
["Brividi Velenosi"] = {
301576,
301624,
301834,
305290,
},
["Congedo Shandris"] = {
301577,
},
["Pozione di Cura Spirituale"] = {
301578,
307192,
},
["Pulizia Blocchi nelle Vicinanze"] = {
301582,
},
["Lacerazione Selezionata"] = {
301583,
},
["Porte del Clone"] = {
301584,
301593,
301595,
},
["Azshara Provocazione 01"] = {
301585,
},
["Grido Prelancio Ondata Tossica"] = {
301586,
},
["Trasporto Libri dei Naga"] = {
301588,
},
["Machine Trap - Player (Reverse Cast)"] = {
301594,
},
["Immagine di Azshara"] = {
301597,
},
["Statue (DNT)"] = {
301614,
},
["Cliente del Bar"] = {
301615,
},
["Rimozione: Propagazione"] = {
301617,
},
["Azshara Provocazione 02"] = {
301618,
},
["[DNT] Mug Offhand"] = {
301619,
},
["Scarto Robospazzatura"] = {
301623,
301872,
},
["Eruzione Elementale"] = {
301625,
},
["Reliquia dell'Impero Nero"] = {
301628,
301699,
},
["[DNT] Flower Patch + Sunshaft"] = {
301630,
},
["Jake Test Interactible Conditions"] = {
301631,
},
["[DNT] Flower Patch"] = {
301635,
},
["Incremento Stato del Mondo di Gioco"] = {
301636,
348834,
348835,
},
["Morte del Clone"] = {
301637,
},
["Invisibilità Missione 6"] = {
301639,
},
["Pila di Cadaveri di Strillaspine"] = {
301640,
},
["Echi Gladiatoriali"] = {
301641,
},
["Autorespinta 5"] = {
301642,
399938,
},
["Potenza del Vuoto"] = {
301643,
301644,
432225,
432226,
},
["Walton Conversation"] = {
301645,
},
["Contributo: Valore Risorsa (40%)"] = {
301646,
},
["Contributo: Valore Risorsa (16%)"] = {
301649,
},
["Contributo: Valore Risorsa (80%)"] = {
301650,
},
["Scala 120%"] = {
301651,
},
["Contributo: Valore Risorsa (6%)"] = {
301652,
},
["Destino Infausto"] = {
301653,
301665,
},
["Claim Charged Scale"] = {
301654,
},
["[DNT] Scale of the Blue Aspect"] = {
301655,
},
["Collasso Mentale"] = {
301656,
301771,
301773,
301774,
301795,
316771,
},
["Legame d'Anima"] = {
301657,
301937,
301944,
444665,
444666,
444667,
444670,
444677,
1225859,
1242867,
1242882,
1242883,
1242900,
1243162,
1245948,
1245978,
},
["Carica Unità"] = {
301664,
337376,
},
["Scarica della Natura"] = {
301666,
301668,
},
["Teletrasporto di Kalecgos"] = {
301669,
},
["PTR ONLY Set 8.1.5 Loyalist Choice [DNT]"] = {
301672,
},
["PTR ONLY Set 8.1.5 Non-Loyalist Choice [DNT]"] = {
301673,
},
["[DNT] Ellen Shadow State"] = {
301675,
},
["Kill Credit: Doppel Gate Event"] = {
301678,
},
["Rapid Fire Dummy"] = {
301682,
},
["Pozione di Mana Spirituale"] = {
301683,
307193,
},
["Catene dell'Anima"] = {
301684,
301710,
342153,
353531,
353532,
354081,
354082,
1297379,
1307800,
1307803,
},
["Controllo Salute"] = {
301685,
474287,
},
["Drill Rig Tutorial: Send Event"] = {
301688,
},
["Raffica dei Lungopasso"] = {
301690,
301694,
301721,
},
["Occhio dei Lungopasso"] = {
301693,
},
["PH Nazjatar Upgrade"] = {
301695,
301696,
301697,
301698,
301700,
301702,
301703,
301704,
301705,
301706,
},
["Seen Horde (DNT)"] = {
301707,
},
["Rovina Infinita"] = {
301709,
301716,
301717,
301729,
301748,
},
["Memoria Arcana"] = {
301713,
},
["Kill Credit: Threat List"] = {
301718,
302154,
344116,
344119,
344201,
344319,
},
["Sbarramento dei Lungopasso"] = {
301723,
},
["Ricordo del Patto"] = {
301727,
314461,
},
["[DNT] Tankard Main Hand"] = {
301728,
},
["Distruzione Infinita"] = {
301730,
},
["Aggiornamento Discorso di Baine"] = {
301731,
},
["Schiacciamento Pneumatico"] = {
301734,
},
["Arcanocristallo Bentico - Attivazione"] = {
301736,
301761,
305204,
},
["Tempesta Glaciale"] = {
301737,
301742,
376657,
376658,
376659,
389158,
389159,
389287,
389289,
393914,
393915,
393917,
397023,
},
["Arcanocristallo Bentico - Disattivazione"] = {
301738,
301762,
},
["Arcanocristallo Bentico"] = {
301739,
301758,
},
["Pieno di Rifiuti"] = {
301740,
},
["Autoimpostazione Fase"] = {
301743,
},
["Concentrazione su Tess"] = {
301750,
},
["Rifiuto Bottino"] = {
301751,
},
["Fulmine a Incastro"] = {
301753,
301754,
},
["Arcanocristallo Piroclasmico"] = {
301765,
301900,
},
["Arcanocristallo Piroclasmico - Attivazione"] = {
301766,
301898,
305205,
},
["Arcanocristallo Piroclasmico - Disattivazione"] = {
301767,
301899,
},
["Cuore Verdeggiante"] = {
301768,
},
["Tormento Oscuro"] = {
301769,
},
["Tracciamento Tess"] = {
301775,
},
["Riproduzione Scena - Visuale dell'Esercito"] = {
301776,
},
["Vuoto - Base"] = {
301777,
},
["Construction - Gears Visual - Reclamation Rig"] = {
301782,
},
["Evocazione: Guerriero Umano"] = {
301783,
},
["Contribuito al Macchinario di Recupero"] = {
301784,
},
["AOE Kill Credit: Reclamation Rig"] = {
301785,
},
["Ping Alliance to Capture Horde (DNT)"] = {
301787,
},
["Holographic Visual"] = {
301789,
301806,
},
["Arcanocristallo Litico"] = {
301791,
301859,
},
["[DNT] Check for Toy"] = {
301792,
},
["Arcanocristallo Litico - Attivazione"] = {
301793,
301896,
305207,
},
["Arcanocristallo Litico - Disattivazione"] = {
301794,
301897,
},
["Evocazione: Guerriero Elfo della Notte"] = {
301797,
},
["Dissoluzione Avvizzita"] = {
301810,
},
["Missione Boss Cacciatore Assassino - Aggiunta Personaggi a Elenco Minaccia"] = {
301811,
301812,
301813,
},
["Summon Cosmetic"] = {
301814,
},
["Sputo di Poltiglia"] = {
301816,
302196,
332723,
332725,
332735,
332747,
470277,
},
["Danza nel Vuoto"] = {
301819,
301821,
301835,
301837,
301838,
301839,
301840,
301842,
301847,
301933,
},
["Contributo: Valore Risorsa (60%)"] = {
301824,
},
["Tocco di Silivaz"] = {
301825,
301828,
},
["Tocco di Pashmar"] = {
301829,
301830,
},
["Nutrito"] = {
301831,
338349,
},
["Zelo Fanatico"] = {
301832,
314383,
},
["Eruzione Potenziata"] = {
301836,
301849,
301851,
301862,
},
["Colpo di Pistone"] = {
301844,
451128,
456611,
},
["Evocazione: Norbit"] = {
301845,
301848,
302310,
},
["Rimozione Interagibilità Mente Perduta"] = {
301846,
},
["Salto del Robot Pirata"] = {
301860,
},
["Raccolta Armata"] = {
301863,
},
["Megatramortimento"] = {
301866,
},
["Ritrovamento Personaggio"] = {
301868,
},
["Grammofono: Gnomeregan"] = {
301873,
},
["Scelta Musica: Muto"] = {
301874,
},
["Acquefonde"] = {
301875,
301877,
301879,
301882,
},
["Scelta Musica: Gnomeregan"] = {
301878,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
